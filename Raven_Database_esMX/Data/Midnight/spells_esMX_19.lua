local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "esMX" then return end

local spells = {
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
["Entrada grandiosa del Capo de Minahonda"] = {
1216937,
},
["Fractal explosivo"] = {
1216941,
},
["Llamado de arenga"] = {
1216948,
1217093,
},
["Fuegovil"] = {
1216949,
},
["Llamas impías"] = {
1216950,
},
["Colocando cristal"] = {
1216952,
},
["Orbes del Vacío"] = {
1216964,
},
["Estallido de polarización"] = {
1216965,
1216989,
},
["Tiro sombrío"] = {
1216967,
1243942,
},
["[DNT] Amp Interact Toggle"] = {
1216969,
},
["¡De vuelta al trabajo!"] = {
1216970,
},
["Dormir (Zs más grandes)"] = {
1216972,
1224672,
},
["DNT - Edge Glow Visual"] = {
1216975,
},
["Vataje (versión basura)"] = {
1216977,
},
["Mordida perforante"] = {
1216985,
1271749,
},
["Recientemente dañado por Ventisca"] = {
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
["Salto feroz"] = {
1216996,
1217004,
1217010,
1217014,
1217021,
1253775,
1265305,
1265306,
1265308,
1299125,
1299133,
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
["Aullido invasor"] = {
1217327,
1217330,
1217331,
1231850,
},
["Restablecimiento de especialización de alquimia de Khaz Algar"] = {
1217009,
},
["Pacto de Xal'atath: Púlsar"] = {
1217015,
1217019,
1272894,
},
["Restablecimiento de especialización de encantamiento de Khaz Algar"] = {
1217020,
},
["Restablecimiento de especialización de ingeniería de Khaz Algar"] = {
1217022,
},
["Restablecimiento de especialización de herboristería de Khaz Algar"] = {
1217023,
},
["Restablecimiento de especialización de inscripción de Khaz Algar"] = {
1217024,
},
["Restablecimiento de especialización de joyería de Khaz Algar"] = {
1217025,
},
["Restablecimiento de especialización de peletería de Khaz Algar"] = {
1217026,
},
["Restablecimiento de especialización de minería de Khaz Algar"] = {
1217027,
},
["Restablecimiento de especialización de desuello de Khaz Algar"] = {
1217028,
},
["Restablecimiento de especialización de sastrería de Khaz Algar"] = {
1217029,
},
["Restablecimiento de especialización de herrería de Midnight"] = {
1217033,
1306101,
},
["Restablecimiento de especialización de alquimia de Midnight"] = {
1217034,
1306100,
},
["Restablecimiento de especialización de encantamiento de Midnight"] = {
1217035,
1306102,
},
["Restablecimiento de especialización de ingeniería de Midnight"] = {
1217036,
1292554,
1306103,
},
["Restablecimiento de especialización de herboristería de Midnight"] = {
1217037,
1306104,
},
["Restablecimiento de especialización de inscripción de Midnight"] = {
1217038,
1306105,
},
["Restablecimiento de especialización de joyería de Midnight"] = {
1217039,
1306106,
},
["Restablecimiento de especialización de peletería de Midnight"] = {
1217040,
1306107,
},
["Restablecimiento de especialización de minería de Midnight"] = {
1217041,
1306108,
},
["Restablecimiento de especialización de desuello de Midnight"] = {
1217042,
1306109,
},
["Restablecimiento de especialización de sastrería de Midnight"] = {
1217043,
1306110,
},
["Restablecimiento de especialización de herrería de las Islas Dragón"] = {
1217044,
},
["Restablecimiento de especialización de alquimia de las Islas Dragón"] = {
1217045,
},
["Restablecimiento de especialización de encantamiento de las Islas Dragón"] = {
1217046,
},
["Restablecimiento de especialización de ingeniería de las Islas Dragón"] = {
1217047,
},
["Restablecimiento de especialización de herboristería de las Islas Dragón"] = {
1217048,
},
["Restablecimiento de especialización de inscripción de las Islas Dragón"] = {
1217049,
},
["Restablecimiento de especialización de joyería de las Islas Dragón"] = {
1217050,
},
["Restablecimiento de especialización de peletería de las Islas Dragón"] = {
1217051,
},
["Restablecimiento de especialización de minería de las Islas Dragón"] = {
1217052,
},
["Restablecimiento de especialización de desuello de las Islas Dragón"] = {
1217053,
},
["Restablecimiento de especialización de sastrería de las Islas Dragón"] = {
1217054,
},
["Estallapies"] = {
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
["Protección etérea"] = {
1217096,
1251553,
},
["Maleficio consumidor"] = {
1217097,
},
["Cosecha etérea"] = {
1217101,
1223417,
1223419,
1251545,
},
["Ventaja de francotirador"] = {
1217102,
1217104,
},
["Reconstrucción etérea"] = {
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
["Caída eólica"] = {
1217136,
},
["Grímpola de leyenda premiada"] = {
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
["Recoger silla de madera sólida"] = {
1217181,
},
["Area Limit [DNT]"] = {
1217183,
},
["[DNT]Underpin Player Entrance Conversation"] = {
1217187,
1217188,
},
["Patear lata"] = {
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
["Conducto del abismo"] = {
1217199,
},
["[DNT] RP Chat Bubble on Aethas"] = {
1217208,
},
["Rollos primaverales"] = {
1217209,
},
["[DNT] Domesticated"] = {
1217210,
},
["[DNT] Eat or Drink - Boar"] = {
1217211,
},
["Baos abundantes"] = {
1217212,
},
["Cangrejo con salsa"] = {
1217213,
},
["Lista de T.A.R.E.A.S."] = {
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
["Banquete abundante"] = {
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
["Tanque triturador goblin"] = {
1217235,
},
["[DNT] RP Chat Bubble on Khadgar"] = {
1217238,
},
["Recogiendo P.I.U.P.I.U. de Keeza"] = {
1217243,
},
["[DNT] Gun Visual"] = {
1217244,
},
["¡¡¡Gran ganador!!!"] = {
1217245,
},
["P.I.U.P.I.U. de Keeza"] = {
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
["Apuntando..."] = {
1217251,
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
["¡Taladrado!"] = {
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
["Otro en la bolsa"] = {
1217290,
1217837,
},
["Chisporroteo cronometrado"] = {
1217292,
1217293,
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
["Desanclado"] = {
1217321,
1217616,
1217623,
1313487,
},
["Set Element to see Random Hats (DNT)"] = {
1217323,
},
["Set Element to not see Random Hats (DNT)"] = {
1217324,
},
["¡Toma una selfie!"] = {
1217326,
},
["Invocar a Arator el Redentor"] = {
1217332,
1217334,
},
["Paint - Green [DNT]"] = {
1217338,
},
["Yegua perdida de la feria enloquecida"] = {
1217340,
},
["Destrero de Luna Negra vivaz"] = {
1217341,
},
["Destrero de Luna Negra violeta"] = {
1217342,
},
["Destrero de Luna Negra níveo"] = {
1217343,
},
["Muerdetobillos"] = {
1217344,
},
["Oleada maléfica"] = {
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
["Elegir filtro"] = {
1217354,
},
["Línea directa de matones de On"] = {
1217356,
1217829,
},
["Ráfaga de ignición"] = {
1217359,
},
["Adoraciones sin valor"] = {
1217361,
1217362,
1217368,
1217369,
},
["Bobina protectora de reservas"] = {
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
["Invocar a Jack Paf"] = {
1217427,
},
["Sacrificio de la manada"] = {
1217429,
1217430,
},
["Invocar As de bolsillo"] = {
1217431,
},
["Invocar Ojos de serpiente"] = {
1217432,
},
["Nacido para matar"] = {
1217434,
},
["Llamar a mi corredor"] = {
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
["Órdenes del Capitán"] = {
1217461,
1217463,
},
["Ruptura espaciotemporal"] = {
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
["Insultar"] = {
1217479,
},
["Teletransporte del recuerdo de Eitrigg"] = {
1217483,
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
["Marcado rápido"] = {
1217510,
},
["Cohete festivo"] = {
1217512,
1217561,
1223122,
1223123,
1230349,
},
["Cohete invadefiestas"] = {
1217513,
1217514,
1223124,
1223126,
},
["Atuendo enlodado de morador del bosque"] = {
1217517,
},
["[DNT] Trolltides Active"] = {
1217519,
},
["Eitrigg's Memories - Teleport"] = {
1217521,
},
["Rajadura temible"] = {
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
["Activando prueba gratis"] = {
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
["Relato de Turalyon"] = {
1217585,
1217586,
1217599,
},
["Atuendo mariposa de morador del bosque"] = {
1217591,
},
["Atuendo florecido de morador del bosque"] = {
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
["Fatalidad de Lothar"] = {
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
["Dúos indómitos"] = {
1217613,
1240336,
},
["Movedor veloz de refinería"] = {
1217614,
},
["Invocar acechador nefasto superior"] = {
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
["Resiliencia de Therazane"] = {
1217622,
},
["[DNT] Unmoored"] = {
1217624,
},
["RP Scene Tribute Convo"] = {
1217628,
},
["[DNT] Gun Held"] = {
1217630,
},
["Dracohalcón fugitivo"] = {
1217631,
},
["Descarga de frenesí"] = {
1217634,
},
["Festín carnívoro"] = {
1217635,
1217643,
},
["Repeatable Event - Dastardly Duos - Animatronic - Gear Grabbed"] = {
1217637,
1234245,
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
["Dragonflight - Iridikron y el Corazón Oscuro"] = {
1217645,
},
["Atomizador de arcanomatriz"] = {
1217649,
1226331,
1231803,
1232268,
1235178,
1235822,
},
["Pegajosidad coagulante"] = {
1217658,
1217659,
},
["Pegajosidad coagulada"] = {
1217660,
},
["¡Paf! ¡Paf! ¡Paf!"] = {
1217665,
},
["Desviar energía a escudos"] = {
1217667,
},
["Transformación de raptor de fuego elemental"] = {
1217668,
},
["Transformación de raptor de escarcha elemental"] = {
1217669,
},
["Transformación de raptor de relámpago elemental"] = {
1217670,
},
["Hobgoblin KajaCola Hold, Sit Ground [DNT]"] = {
1217671,
},
["Puñalada en el abdomen"] = {
1217675,
},
["Abanico de puñaladas"] = {
1217676,
},
["Herida superficial"] = {
1217677,
},
["Add Decor 378 To Storage"] = {
1217678,
},
["TEMP BLOCKOUT PHASE AURA - npcs at amani pass end [DNT]"] = {
1217681,
},
["Arruinado"] = {
1217685,
},
["[DNT] Snowball Orb Transform - Broker"] = {
1217690,
},
["Colocar vela encantada"] = {
1217691,
},
["Llevando velas"] = {
1217692,
},
["¡Es hora de aporrear!"] = {
1217695,
},
["[DNT] Hazard Missile"] = {
1217697,
},
["¡Es hora de apuñalar!"] = {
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
["Recoger montón de velas"] = {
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
["¡Es hora de acribillar!"] = {
1217721,
},
["Disparo con truco"] = {
1217723,
},
["[DNT] Water Cannon"] = {
1217726,
1217800,
},
["Cortando pastel"] = {
1217730,
},
["Aluvión de fuego demoníaco"] = {
1217731,
},
["Bazuca halcón"] = {
1217732,
},
["Pastel"] = {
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
["El Gran G"] = {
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
["Modificar velocidad de -5% a 5%"] = {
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
["Lesión severa"] = {
1217789,
},
["Sosteniendo tótems"] = {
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
["¡Escuadrón de matones, en marcha!"] = {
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
["Conjunto: Plantilla"] = {
1217839,
},
["[DNT] Ground Slam - Force Summoner Cast"] = {
1217840,
},
["Crear partes"] = {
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
["Suplemento Goblinade experimental"] = {
1217891,
1218267,
1218268,
1218269,
1218270,
1218272,
},
["Recoger alfombra de lana circular"] = {
1217904,
},
["Repeatable Event - Dastardly Duos - Powerup - Cheery Bomb onInteract"] = {
1217908,
},
["Add Decor 520 To Storage"] = {
1217909,
},
["[NOT USED] Open Mysterious Satchel"] = {
1217910,
},
["Abrir cartera misteriosa"] = {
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
["Recolectar contrabando"] = {
1217916,
},
["Red grande"] = {
1217917,
1217919,
1217920,
1217921,
1217922,
},
["Estadísticas de puntaje"] = {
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
1258659,
1258662,
},
["Pasos de vida"] = {
1217941,
},
["Comienzo"] = {
1217943,
},
["Lean [DNT]"] = {
1217957,
},
["Pistola cargada"] = {
1217960,
1217963,
1217983,
},
["Pistola oculta"] = {
1217961,
},
["Corredor libre brillobruma"] = {
1217965,
},
["Look Here Visual [DNT]"] = {
1217967,
},
["Mortexplotado"] = {
1217975,
},
["Slime Pool [DNT]"] = {
1217976,
},
["¡Furia al volante!"] = {
1217985,
},
["[DNT] Conditional CTR Aura"] = {
1217986,
},
["Latas de combinación"] = {
1217987,
},
["¡Gracia del azar!"] = {
1217990,
1218114,
1218115,
1218163,
1218553,
1218601,
1219012,
1226058,
},
["Arrojar cargamento"] = {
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
["Mutagén potente"] = {
1218003,
1218004,
},
["Detector de herejes"] = {
1218005,
},
["[DNT] Void Cosmetic"] = {
1218006,
},
["Tromba de bombangrejo"] = {
1218008,
1218017,
1218021,
1218024,
1218029,
},
["Repeatable Event - Dastardly Duos - Spotlight, Large"] = {
1218011,
},
["Mariposa rubí"] = {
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
["Caja de seguridad de bisoño"] = {
1218030,
},
["Ping Golem - Cancel Crates [DNT]"] = {
1218032,
},
["Paga-Y-Respira"] = {
1218034,
1218037,
1230773,
1230775,
},
["Throw 11XP_Special_JunkYard_Bomb01 [DNT]"] = {
1218035,
},
["Deflagración de escape de bombangrejo"] = {
1218036,
},
["Granadas integradas"] = {
1218039,
1218041,
1218042,
1218043,
},
["KC: Flight Target [DNT]"] = {
1218040,
},
["Tormenta primordial"] = {
1218047,
1218090,
1218125,
},
["Fuerza del escuadrón de matones"] = {
1218049,
},
["Gold [DNT]"] = {
1218058,
1218059,
},
["Mecha de oro"] = {
1218061,
},
["Estallido de larva enfermiza"] = {
1218063,
},
["Caracol esmeralda"] = {
1218069,
},
["Bala"] = {
1218076,
1218077,
},
["Conjunto: Kit de máscaras al reverso"] = {
1218079,
},
["Módulo refractario"] = {
1218084,
},
["Tempestad liberada"] = {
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
["Agregar afijo de piedra angular: Pacto de Xal'atath: Púlsar"] = {
1218110,
},
["Fuego primordial"] = {
1218113,
},
["Escarcha primordial"] = {
1218116,
},
["Relámpago primordial"] = {
1218118,
},
["KC: Portal Controller [DNT]"] = {
1218126,
},
["Sierras de chatarra"] = {
1218127,
1218140,
},
["Velas ardientes"] = {
1218130,
1218131,
1218132,
1218133,
1218135,
},
["Traslación fásica"] = {
1218142,
1218148,
1220674,
1220679,
1228169,
1235054,
1235101,
1235102,
},
["Pólvora explosiva"] = {
1218150,
1218151,
},
["Restos flameantes"] = {
1218153,
1219470,
},
["Estandarte del cártel Pantoque"] = {
1218159,
},
["Estandarte del cártel Bonvapor"] = {
1218160,
},
["Estandarte del cártel Aguasnegras"] = {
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
["Recoger candelabro de hierro forjado con tres velas"] = {
1218167,
},
["Add Decor 379 To Storage"] = {
1218168,
},
["Recoger lámpara de piso de hierro forjado"] = {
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
["Recolección de \"basura\""] = {
1218173,
1218174,
},
["Día de pago"] = {
1218175,
1225559,
},
["Disparo de basura"] = {
1218177,
},
["Detonación quemapiras infundida con Vacío"] = {
1218186,
1218190,
},
["[DNT] Cannister Cosmetics"] = {
1218188,
},
["Incrementing Account Data"] = {
1218192,
},
["Incrementing Character Data"] = {
1218193,
},
["Aceite quemapiras infundido con Vacío"] = {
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
["Crujido metálico"] = {
1218202,
},
["Invocar terror del Vacío ligado"] = {
1218206,
},
["[DNT] Summon Random Void Pet"] = {
1218207,
},
["Invocar acechador del Vacío ligado"] = {
1218208,
},
["Ajustar escala 1"] = {
1218213,
},
["Ajustar escala 2"] = {
1218214,
},
["Ajustar escala 3"] = {
1218215,
},
["Canalización de lata"] = {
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
["Fractura de nexo"] = {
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
["Vataje caótico"] = {
1218250,
},
["Estornudo desagradable"] = {
1218252,
1218261,
1218263,
1218265,
},
["Descarga de juguete ardiente"] = {
1218257,
},
["Puñetazo gigante"] = {
1218258,
},
["Desplegar mecachatarrero"] = {
1218259,
},
["Descarga de juguete eléctrico"] = {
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
["Infestación mental"] = {
1218293,
},
["Efectos secundarios adversos"] = {
1218294,
1218298,
},
["Agrandante selecto de Tragonublo"] = {
1218297,
},
["Achicante selecto de Tragonublo"] = {
1218300,
},
["Prototipo de autoanunciante"] = {
1218301,
1218304,
},
["Semental forjado por el Vacío"] = {
1218305,
},
["Madre de manada marcada por el Vacío"] = {
1218306,
},
["Jinete del viento marcado por el Vacío"] = {
1218307,
},
["Modelo de prueba de electropunción"] = {
1218310,
1218315,
},
["FRESCO selecto de Tragonublo"] = {
1218311,
},
["[DNT] Incense Cosmetic"] = {
1218312,
},
["Gusano sombrío ny'alothano"] = {
1218314,
},
["Corrupción de los Aspectos"] = {
1218316,
},
["Pantera de cristal del Vacío"] = {
1218317,
1226650,
},
["Vaciestallido"] = {
1218319,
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
["Shadow Chains [DNT]"] = {
1218331,
},
["Gigaelectrocución"] = {
1218332,
},
["Ultraje atronador"] = {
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
["Tecnología de sangre mejorada"] = {
1218344,
},
["RTC [DNT]"] = {
1218346,
},
["Divisor de multitudes"] = {
1218353,
1218354,
1218355,
1218356,
},
["Conjunto: Capa de potencial infinito"] = {
1218357,
},
["Andy Test Checklist Player Choice"] = {
1218359,
},
["Cleanup After Cutscene ERD [DNT]"] = {
1218362,
},
["Taller fuera de control"] = {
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
["Titileo temporal"] = {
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
["Polluelo de zancaalta marcado por el Vacío"] = {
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
["Bazuca mechaoscura"] = {
1218392,
1218398,
},
["Vara eléctrica mechaoscura"] = {
1218393,
1218399,
},
["Petardos mechaoscura"] = {
1218394,
1218400,
},
["Potentiro mechaoscura"] = {
1218395,
1218401,
},
["Rebanacuellos mechaoscura"] = {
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
["Protección de ritual"] = {
1218407,
1259928,
},
["Repeatable Event - Dastardly Duos - Score - Kill Score, Bonus (after the fight)"] = {
1218408,
},
["[DNT] Xal'atath - Skiff"] = {
1218410,
1218475,
1218481,
},
["Hoja de sierra arrojadiza"] = {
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
["Tienda en una caja"] = {
1218435,
1218436,
},
["Mascar chatarra"] = {
1218438,
},
["D.I.S.C.O."] = {
1218440,
1218446,
},
["Sonrisa de hierro de goblimáquina"] = {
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
["Hipo de goblimáquina"] = {
1218463,
},
["Lleno de basura"] = {
1218464,
},
["Animador"] = {
1218467,
},
["Personal de seguridad"] = {
1218468,
1219499,
1254486,
},
["Gran sonrisa de goblimáquina"] = {
1218469,
},
["Machine Gob's Iron Bonk"] = {
1218470,
},
["Risa estruendosa de goblimáquina"] = {
1218471,
},
["Profundidades de la presa"] = {
1218472,
1218473,
},
["Geya'rah Name Change [DNT]"] = {
1218486,
},
["Latas de bombas de dispersión"] = {
1218488,
1218489,
1218490,
1218491,
1218492,
1218493,
1220445,
1220446,
},
["Gigabomba descargada"] = {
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
["Gigacarga"] = {
1218519,
},
["[DNT] Flute!"] = {
1218520,
},
["Puede recibir la bonificación diaria"] = {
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
["Vara variable pesada"] = {
1218526,
1218529,
1219455,
},
["Recolección de viscosidad"] = {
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
["Estadísticas de puntaje, bonificación"] = {
1218536,
},
["Cartas marcadas"] = {
1218537,
1219158,
},
["Muro de guardias"] = {
1218539,
},
["Cuenco"] = {
1218540,
},
["Invocación de zona"] = {
1218541,
},
["No puede recibir una bonificación misteriosa diaria"] = {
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
["Tazón de comida"] = {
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
["Soltar vara variable pesada"] = {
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
["Prototipo de maxibobina"] = {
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
["Vara de variables pesadas"] = {
1218607,
},
["Alma desfalleciente"] = {
1218614,
},
["Cañón antiaéreo sombrío"] = {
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
["Alma desecha"] = {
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
["Nunca dejes de explotar"] = {
1218712,
},
["Adrenalina explosiva"] = {
1218713,
},
["Marcapasos de seforio improvisado"] = {
1218714,
},
["Quizás deberías dejar de explotar"] = {
1218715,
},
["Respiraderos de llamas de K.U.-J.O."] = {
1218716,
1219410,
},
["Ventilando"] = {
1218717,
},
["Conjunto: Atavío del Muerto Elegido"] = {
1218718,
1218719,
1218720,
1218721,
},
["Conjunto: Traje del Muerto Elegido"] = {
1218722,
1218723,
1218724,
1218725,
},
["Conjunto: Cadenas del Muerto Elegido"] = {
1218726,
1218727,
1218728,
1218729,
},
["Conjunto: Placa funeraria del Muerto Elegido"] = {
1218730,
1218731,
1218732,
1218733,
},
["Conjunto: Cadenas de Karazhan extraviadas"] = {
1218734,
},
["Conjunto: Vestimenta de sabiduría eterna"] = {
1218739,
1218740,
1218741,
1218742,
},
["Conjunto: Vestimentas del Purificador"] = {
1218743,
1218744,
1218745,
1218746,
},
["Conjunto: Legado de Azj'Aqir"] = {
1218747,
1218748,
1218749,
1218750,
},
["Conjunto: Uniforme de clarividencia"] = {
1218751,
1218752,
1218753,
1218754,
},
["Conjunto: Atuendo del Guardia astral"] = {
1218755,
1218756,
1218757,
1218758,
},
["Conjunto: Uniformes de la disonancia envuelta"] = {
1218759,
1218760,
1218761,
1218762,
},
["Conjunto: Equipo de batalla de espada apocalíptica"] = {
1218763,
1218764,
1218765,
1218766,
},
["Conjunto: Equipo de batalla de Garra de Águila"] = {
1218767,
1218768,
1218769,
1218770,
},
["Conjunto: Atavío de elementos encadenados"] = {
1218771,
1218772,
1218773,
1218774,
1218775,
},
["Conjunto: Placa de batalla de vermis terrorífico"] = {
1218776,
1218777,
1218778,
1218779,
},
["Conjunto: Placa de batalla del Señor supremo"] = {
1218780,
1218781,
1218782,
1218783,
},
["Conjunto: Placa de guerra del aspecto de obsidiana"] = {
1218784,
1218785,
1218786,
1218787,
},
["Conjunto: Atavío de la tempestad arcana"] = {
1218788,
1218789,
1218790,
1218791,
},
["Conjunto: Vestimentas de absolución ciega"] = {
1218792,
1218793,
1218794,
1218795,
},
["Conjunto: Vestiduras diabólicas"] = {
1218796,
1218797,
1218798,
1218799,
},
["Conjunto: Armadura de demonicidio"] = {
1218800,
1218801,
1218802,
1218803,
},
["Conjunto: Vestiduras cuoretormenta"] = {
1218804,
1218805,
1218806,
1218807,
},
["Conjunto: Equipo de batalla de Xuen"] = {
1218808,
1218809,
1218810,
1218811,
},
["Conjunto: Armadura del destripador dentado"] = {
1218812,
1218813,
1218814,
1218815,
},
["Conjunto: Armadura acechafieras"] = {
1218816,
1218817,
1218818,
1218819,
},
["Conjunto: Atavío del Rompecielos"] = {
1218820,
1218821,
1218822,
1218823,
},
["Conjunto: Armamentos del guardián de la tumba"] = {
1218824,
1218825,
1218826,
1218827,
},
["Conjunto: Armadura del iluminado radiante"] = {
1218828,
1218829,
1218830,
1218831,
},
["Conjunto: Armadura de acometida titánica"] = {
1218832,
1218833,
1218834,
1218835,
},
["Conjunto: Atavío con vínculo rúnico"] = {
1218836,
1218837,
1218838,
1218839,
},
["Conjunto: Vestiduras del serafín dorado"] = {
1218840,
1218841,
1218842,
1218843,
},
["Conjunto: Atavío de inquisidor siniestro"] = {
1218844,
1218845,
1218846,
1218847,
},
["Conjunto: Vestimentas segaviles"] = {
1218848,
1218849,
1218850,
1218851,
},
["Conjunto: Equipo de batalla de Manto de Oso"] = {
1218852,
1218853,
1218854,
1218855,
},
["Conjunto: Equipo de batalla de Chi-Ji"] = {
1218856,
1218857,
1218858,
1218859,
},
["Conjunto: Atavío del ladronzuelo presto"] = {
1218860,
1218861,
1218862,
1218863,
},
["Conjunto: Aspecto de acechaserpientes"] = {
1218864,
1218865,
1218866,
1218867,
},
["Conjunto: Atuendo de espíritus venerados"] = {
1218868,
1218869,
1218870,
1218871,
},
["Conjunto: Armadura de Medrana"] = {
1218872,
1218873,
1218874,
1218875,
},
["Conjunto: Placa de batalla de vanguardia de la Luz"] = {
1218876,
1218877,
1218878,
1218879,
},
["Conjunto: Equipo de batalla de gigante"] = {
1218880,
1218881,
1218882,
1218883,
},
["Conjunto: Vestimentas de costura vil"] = {
1218884,
},
["Conjunto: Equipo de batalla de maligno abisal"] = {
1218885,
},
["Conjunto: Malla de escamas de ered'ruin"] = {
1218886,
},
["Conjunto: Armadura de placas xorothiana"] = {
1218887,
},
["Conjunto: Vestimentas de los manachamuscados"] = {
1218888,
},
["Conjunto: Telas de terror de bruja de mar"] = {
1218889,
},
["Conjunto: Prendas puestaluna"] = {
1218890,
},
["Conjunto: Equipo de batalla de acechador pielterrible"] = {
1218891,
},
["Conjunto: Abrigo de noctimarea"] = {
1218892,
},
["Conjunto: Cuero óseo del Valle Ámbar"] = {
1218893,
},
["Conjunto: Cadenas de abrazo de la pesadilla"] = {
1218894,
},
["Conjunto: Cadenas de Helheim"] = {
1218895,
},
["Conjunto: Ataduras de vigía oscuro"] = {
1218896,
},
["Conjunto: Placas de plata de Suramar"] = {
1218897,
},
["Conjunto: Metal de explorador de Jandvik"] = {
1218898,
},
["Conjunto: Armadura de placas solares de defensor de línea ley"] = {
1218899,
},
["Conjunto: Vestiduras de almas prestadas"] = {
1218900,
},
["Conjunto: Vestimentas de juramento sanguino"] = {
1218901,
},
["Conjunto: Vestiduras de la eterna noche"] = {
1218902,
},
["Conjunto: Ataduras de carne hambrienta"] = {
1218903,
},
["Conjunto: Pellejos sedientos"] = {
1218904,
},
["Conjunto: Disfraz de acechador nocturno"] = {
1218905,
},
["Conjunto: Armadura del elegido del Padre Cielo"] = {
1218906,
},
["Conjunto: Malla corviacero"] = {
1218907,
},
["Conjunto: Malla de escamas de la noche devoradora"] = {
1218908,
},
["Conjunto: Placa de valor forjada en el honor"] = {
1218909,
},
["Conjunto: Placa de batalla forjada con sangre"] = {
1218910,
},
["Conjunto: Placa vil noctiforjada"] = {
1218911,
},
["Conjunto: Prendas con inscripciones oníricas glaucas"] = {
1218912,
},
["Conjunto: Prendas con inscripciones oníricas abrasadoras"] = {
1218913,
},
["Conjunto: Vestimentas de vigía de los sueños"] = {
1218914,
},
["Conjunto: Vestimentas de buscasueños"] = {
1218915,
},
["Conjunto: Prendas noctirruna"] = {
1218916,
},
["Conjunto: Prendas terraruna"] = {
1218917,
},
["Conjunto: Prendas cielorruna"] = {
1218918,
},
["Conjunto: Protectores de cicatrices dorados de asesino"] = {
1218919,
},
["Conjunto: Protectores de cicatrices plateados de asesino"] = {
1218920,
},
["Conjunto: Equipo de batalla vilensangrentado"] = {
1218921,
},
["Conjunto: Atuendo de batalla de invasor de mares"] = {
1218922,
},
["Conjunto: Atuendo de batalla de invasor de claros"] = {
1218923,
},
["Conjunto: Brigandina cielonato"] = {
1218926,
},
["Conjunto: Brigandina marenato"] = {
1218928,
},
["Conjunto: Escamas de batalla de Jarl"] = {
1218929,
},
["Conjunto: Equipo de cazador de dracos esmeralda"] = {
1218930,
},
["Conjunto: Equipo de cazador de dracos rubí"] = {
1218931,
},
["Conjunto: Escamas marcadas por la vileza"] = {
1218932,
},
["Conjunto: Runimallas nacidas del sol"] = {
1218933,
},
["Conjunto: Dragontina de cumbre alta"] = {
1218934,
},
["Conjunto: Dragontina de la foresta onírica"] = {
1218935,
},
["Conjunto: Dragontina rompetierra"] = {
1218936,
},
["Conjunto: Dragontina de pirodragón"] = {
1218937,
},
["Conjunto: Cuernos de batalla de Jarl"] = {
1218939,
},
["Conjunto: Arnés de guerra de campeón de la tormenta"] = {
1218940,
},
["Conjunto: Arnés de guerra de val'kyr"] = {
1218941,
},
["Conjunto: Placas de guardia esmeralda de defensor del sueño"] = {
1218942,
},
["Conjunto: Placas aladas del campeón de Valhalas"] = {
1218943,
},
["Conjunto: Armadura de aterrademonios argusiana"] = {
1218944,
},
["Conjunto: Cueros estigianos"] = {
1218945,
},
["Conjunto: Vestimentas de sacrificio eredathiano"] = {
1218946,
},
["Conjunto: Placa de batalla dorada de guardia antoriano"] = {
1218947,
},
["Conjunto: Legado de los Templeluz - Oro sagrado"] = {
1218949,
},
["Conjunto: Legado de los Templeluz - Hologemas"] = {
1218950,
},
["Conjunto: Legado de los Templeluz - Venganza carmesí"] = {
1218951,
},
["Conjunto: Legado de los shal'dorei - Rojo viñedo"] = {
1218952,
},
["Conjunto: Atavío de hablarrunas de Hrydshal"] = {
1218953,
},
["Conjunto: Vestiduras del Valle Creciente"] = {
1218954,
},
["Conjunto: Togas reales vino oscuro"] = {
1218955,
},
["Conjunto: Atavío de erudito de línea ley"] = {
1218956,
},
["Conjunto: Pieles de Altamontaña"] = {
1218957,
},
["Conjunto: Cueros Haustvelt"] = {
1218958,
},
["Conjunto: Vestimentas de cuero de marta cibelina"] = {
1218959,
},
["Conjunto: Equipo de Merodeador Llothien"] = {
1218960,
},
["Conjunto: Equipo de batalla de espinas pavorosas"] = {
1218961,
},
["Conjunto: Escamas de eternidad recordada"] = {
1218962,
},
["Conjunto: Armadura de láminas natormento"] = {
1218963,
},
["Conjunto: Escamas de río de Altamontaña"] = {
1218964,
},
["Conjunto: Guardahuesos de Picotrueno"] = {
1218965,
},
["Conjunto: Atuendo de graduado de Nar'thalas"] = {
1218966,
},
["Conjunto: Placa de batalla de Kal'delar"] = {
1218967,
},
["Conjunto: Atavío funerario vrykul"] = {
1218968,
},
["Conjunto: Armadura de tela ariafatal"] = {
1218969,
},
["Conjunto: Armadura de cuero del guardián de Arinor"] = {
1218970,
},
["Conjunto: Armadura de malla del discípulo de Oronaar"] = {
1218971,
},
["Conjunto: Armadura de placas del guardia del pretorio"] = {
1218972,
},
["Conjunto: Atavío del sacerdote quebrado"] = {
1218973,
},
["Conjunto: Cuero pestelunar"] = {
1218974,
},
["Conjunto: Equipo de batalla del destructor de santuarios"] = {
1218975,
},
["Conjunto: Placa de guerra quiebralunar"] = {
1218976,
},
["Conjunto: Sedas estigianas"] = {
1218977,
},
["Conjunto: Placa de batalla garothi"] = {
1218978,
},
["Positivizado"] = {
1218999,
},
["[DNT] Pick Up Missile"] = {
1219001,
},
["Viajando en un transportador arcano"] = {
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
["Pasajero de Rompenucas G-99"] = {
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
["Controlador de movimiento de Tamiz arcano"] = {
1219032,
1219033,
},
["Racha caliente"] = {
1219035,
},
["Electrocución estática"] = {
1219041,
},
["Estallido catastrófico polarizado"] = {
1219047,
},
["[Do not use]Soul Energy"] = {
1219049,
},
["Extracción completada"] = {
1219050,
},
["Reinicio de circuito"] = {
1219062,
1226890,
1226891,
},
["[DNT] Prelaunch 02 Rift Event"] = {
1219064,
},
["[DNT] Prelaunch Skybox Changer"] = {
1219065,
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
["Invocación de cortador"] = {
1219084,
},
["Mordedura abrasadora"] = {
1219088,
1219089,
},
["[Do not use]Follow my command"] = {
1219091,
},
["Explosión de planta"] = {
1219092,
},
["Arrojar basurero"] = {
1219094,
1219096,
1219097,
1219116,
1219117,
},
["Barronato"] = {
1219102,
},
["Electrocaja de Gigazap"] = {
1219103,
},
["Medicóptero mechaoscura"] = {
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
["Chinche"] = {
1219126,
},
["Ping Striders (DNT)"] = {
1219154,
},
["Bug"] = {
1219157,
},
["Golpe eviscerador"] = {
1219163,
},
["Invocar residuo del Vacío"] = {
1219167,
},
["Abismo implacable"] = {
1219171,
},
["<DNT> area trigger summon maintain"] = {
1219177,
},
["Acérquense"] = {
1219180,
1219181,
},
["[DNT] Ping Unit"] = {
1219186,
},
["Anunciante del Oasis"] = {
1219196,
},
["Azote de Mi Koo"] = {
1219197,
},
["¡Miren lo linda que es!"] = {
1219202,
1219203,
},
["Brecha de alma"] = {
1219212,
},
["¡Adopten una chinche!"] = {
1219213,
1219214,
},
["¡Donen!"] = {
1219215,
},
["¡Donen al Oasis!"] = {
1219216,
},
["Vengan al Oasis"] = {
1219218,
},
["¡Vengan al Oasis!"] = {
1219219,
},
["Venture Acts Up Timeline Scene"] = {
1219220,
},
["Atomizar"] = {
1219223,
1221110,
1226334,
1246120,
1260890,
},
["Llevar letrero"] = {
1219240,
},
["Radiación arcana"] = {
1219248,
},
["Bloqueador de Mi Koo"] = {
1219251,
},
["Q4 Complete [DNT]"] = {
1219259,
},
["Cañón arcano de desintegración"] = {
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
["Eliminador de plagas de gallyfichas"] = {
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
["Llamar compinches"] = {
1219284,
},
["DEBUG Attack Speed"] = {
1219285,
},
["Gigacontroles cargados"] = {
1219287,
},
["CoT Stratholme Skip [DNT]"] = {
1219292,
},
["Último recurso de residuomante"] = {
1219294,
1219296,
1219301,
1219314,
},
["Llevar barril de combustible"] = {
1219297,
},
["Contrato de doble paga"] = {
1219298,
},
["Basuragedón"] = {
1219299,
},
["Nacido de las llamas"] = {
1219307,
},
["Tuercas sobrecargadas"] = {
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
["Evento: Aparición de Arthas"] = {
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
["Inversión de destino"] = {
1219323,
},
["Quest Push: Ascent of the Lich King [DNT]"] = {
1219324,
},
["Pompous Mage Add Name Override [DNT]"] = {
1219327,
},
["Invocar masa de Vacío"] = {
1219328,
},
["Identificación de facción: Alianza"] = {
1219330,
},
["Final explosivo de gallyfichas"] = {
1219331,
1219333,
},
["Swimming [DNT]"] = {
1219332,
},
["Pompous Mage Add Name Override Refresh [DNT]"] = {
1219335,
},
["Nulobomba - Invertida"] = {
1219336,
},
["Disfraz de comerciante"] = {
1219339,
},
["[DNT] Sylvanas Shoots Bow - Missile"] = {
1219341,
},
["Marca para asesino"] = {
1219349,
},
["Proyectil de chatarra"] = {
1219350,
},
["Residuo de maná potente"] = {
1219354,
1223313,
},
["Aterrizaje en llamas"] = {
1219366,
1252548,
},
["Recoger chimenea de piedra ornamentada"] = {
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
["Venganza del pez"] = {
1219391,
1219398,
},
["Coletazo de pez"] = {
1219393,
1219395,
},
["Baba viscosa"] = {
1219405,
},
["Vínculo del maestro de bestias"] = {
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
["Resaltar evidencia"] = {
1219435,
},
["Add Decor 386 To Storage"] = {
1219437,
},
["Incendiadores"] = {
1219438,
1219442,
1219445,
1219446,
1219447,
1219448,
},
["Manifestación de matrices"] = {
1219449,
1219450,
1219459,
1226752,
},
["[DNT] Diruj Void Glass Explode"] = {
1219451,
},
["Holding Potion [DNT]"] = {
1219453,
},
["[DNT] Dismount Jump Charge"] = {
1219456,
},
["Especial del chef"] = {
1219458,
},
["KCtP: Arrive at Arathi [DNT]"] = {
1219460,
},
["Cosmetic - Sleep Zzz (Breath)"] = {
1219463,
},
["Repeatable Event - Dastardly Duos - Zeppelin Sign"] = {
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
["Garras fásicas"] = {
1219482,
1219535,
},
["[DNT]Disapproval of the Crowd"] = {
1219489,
1219490,
},
["Beber fango"] = {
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
["Cancelar conversación de recorrido"] = {
1219502,
},
["Forma de sombra"] = {
1219514,
},
["Revolution Waiver [DNT]"] = {
1219525,
},
["Impresionado"] = {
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
["Jabalina vinculante"] = {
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
["ReverseCast: Challenge"] = {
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
["Corporalizar"] = {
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
["Bocina"] = {
1219600,
1219601,
1219602,
1219603,
1219604,
},
["Agrandado por Ve'nari"] = {
1219606,
1219610,
1219615,
1219625,
},
["Botón de salida de emergencia"] = {
1219608,
},
["Tirón de gancho"] = {
1219612,
1251320,
},
["11.2.9 - Housing Endeavors - Gather Dragon Isles - (JKM)"] = {
1219619,
},
["Patasuave cinéreo"] = {
1219626,
},
["Compañero de libro de hechizos"] = {
1219629,
1303857,
},
["[DNT] Summon Broodlings"] = {
1219635,
},
["[DNT] Send Event: Q04a+b Accepted"] = {
1219644,
},
["Objetivo del revés"] = {
1219645,
1219649,
},
["[DNT] Cosmetic - Chair Missile"] = {
1219651,
},
["Weather Test"] = {
1219653,
1257561,
},
["[DNT] Cosmetic - Lightning Strike"] = {
1219654,
},
["Ponche \"antifuego\""] = {
1219656,
},
["Abandon Accept - Flying Segment"] = {
1219659,
},
["[DNT] NI Underway"] = {
1219660,
},
["Refresco \"antitemblores\""] = {
1219665,
},
["Teletransportar a campamento"] = {
1219666,
},
["[DNT] AICast - Stabilizing"] = {
1219668,
},
["¡Fuera de la pista!"] = {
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
[" Autómata potenciado"] = {
1219687,
},
["Leyenda de piedra angular obtenida"] = {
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
["Comenzar Arthas"] = {
1219709,
1285801,
},
["Relámpagos cargados"] = {
1219712,
},
["Repeatable Event - Dastardly Duos - Port to Camp (prompt)"] = {
1219714,
},
["Colisión de frente"] = {
1219717,
},
["Celeridad azur"] = {
1219723,
},
["Buscando..."] = {
1219725,
},
["Custodio de Om"] = {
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
["Caída al Vacío"] = {
1219746,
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
["Chocolaté caliente"] = {
1220391,
},
["Revés destrozador"] = {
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
["Basura pútrida de Chatamaestro"] = {
1220481,
1220483,
},
["Asalto sobrecargado"] = {
1220482,
1220485,
},
["Protocolo: Purga"] = {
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
["Saqueador del cártel Xy"] = {
1220493,
},
["Edificio emergente"] = {
1220494,
1220500,
},
["Cancelar burbujas de Forjaz"] = {
1220495,
},
["Teletransporte imperfecto"] = {
1220498,
},
["Cancelar burbujas de Orgrimmar"] = {
1220504,
},
["Brutalidad vociferante"] = {
1220506,
},
["¡Desprecio abisal!"] = {
1220508,
1220644,
},
["Spellbook Death Replacement (DNT)"] = {
1220509,
},
["[DNT] Quest - Delay Aura"] = {
1220522,
},
["Recoger pared estrecha interior de Orgrimmar"] = {
1220524,
},
["Recoger puerta interior de Orgrimmar"] = {
1220525,
},
["Recoger pared interior de Orgrimmar"] = {
1220526,
},
["More Black Blood Timeline Scene"] = {
1220527,
},
["[DNT] Z2 Quest Accept"] = {
1220528,
},
["[DNT] Timer - Pause Aura"] = {
1220530,
},
["Uno de más"] = {
1220531,
1220590,
},
["Bomba dispersiva inestable"] = {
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
["Atiborrado de discordia"] = {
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
["Recoger pilar interior redondo de Orgrimmar"] = {
1220575,
},
["Recoger pilar interior cuadrado de Orgrimmar"] = {
1220576,
},
["Desafío a Torentia"] = {
1220583,
},
["Instalación"] = {
1220584,
1220586,
1220588,
1220591,
},
["A Las Estepas Ardientes"] = {
1220587,
},
["[DNT] Debug - Empty Amp Power"] = {
1220593,
},
["Cancel Activation Auras [DNT]"] = {
1220597,
},
["Recoger pilar interior de Ventormenta"] = {
1220599,
},
["Recoger pared estrecha interior de Ventormenta"] = {
1220600,
},
["Recoger pared interior de Ventormenta"] = {
1220601,
},
["Recoger puerta interior de Ventormenta"] = {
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
["Poción recogida"] = {
1220616,
},
["[DNT] Torentia Key Cosmetic"] = {
1220619,
},
["Lata de impulsos"] = {
1220620,
},
["Botella de invisibilidad"] = {
1220621,
1234058,
},
["Consumir sigilo de Torentia"] = {
1220622,
},
["Vial sanador"] = {
1220625,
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
["Vacío exaltado"] = {
1220640,
},
["Piedras angulares resilientes"] = {
1220643,
},
["Marcado para \"reciclar\""] = {
1220648,
},
["Arena del tiempo horrible"] = {
1220660,
},
["Arenas del tiempo horribles"] = {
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
["Comida pedida recibida"] = {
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
["Piedra de hogar estética"] = {
1220723,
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
["Revitalización misteriosa"] = {
1220736,
},
["[DNT] Singed"] = {
1220737,
},
["Barrera superpoderosa"] = {
1220739,
1220755,
1220758,
1221107,
},
["El reciclador"] = {
1220752,
1220757,
1221313,
},
["Oso equipado"] = {
1220753,
},
["Torq portátil"] = {
1220759,
1220760,
},
["Latas de mecaingeniero"] = {
1220761,
},
["[DNT] Cool Move"] = {
1220762,
1232022,
},
["Genio explosivo"] = {
1220763,
},
["Fogorrex portátil"] = {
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
["Brazaletes sujetadores y explosivos"] = {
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
["Cofre de propina socialmente esperable"] = {
1220786,
},
["Cofre de propina generosa"] = {
1220787,
},
["Cofre de propina extravagante"] = {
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
["Tarifa de buscador"] = {
1220833,
1220837,
1220838,
1220839,
},
["Cangrebum"] = {
1220834,
},
["Redireccionador de tuberías del Gallagio"] = {
1220840,
},
["Pérdida de control"] = {
1220846,
},
["Empurpurado"] = {
1220849,
},
["Enverdecido"] = {
1220851,
},
["Act 2 - Q08 - Cancel Resisting Vesheen's Power - Player Version 02 - Apply to Arator [DNT]"] = {
1220852,
},
["Basurácaro hambriento"] = {
1220857,
},
["Clear Player Appearance"] = {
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
["T.A.R.E.A.S."] = {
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
["Salto cortante"] = {
1220889,
},
["Choque del sistema misterioso"] = {
1220895,
},
["Choque del sistema"] = {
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
["Piedra bum de gran jugador del Gallagio"] = {
1220989,
},
["Escarchina misteriosa"] = {
1220992,
},
["Lazoescarcha"] = {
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
["Tembloresquirlas misteriosas"] = {
1221007,
},
["Tembloresquirlas"] = {
1221008,
},
["Soul-Scribe Stay Awhile Heard [DNT]"] = {
1221011,
},
["Tembloresquirla"] = {
1221014,
},
["Canalizar: Haz arcano al objetivo"] = {
1221015,
1252706,
1270441,
},
["Canalizar: Capturar sombra con arcano"] = {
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
["Canalizar: Infundir área con arcano"] = {
1221023,
},
["Prisión etérea capturada"] = {
1221024,
},
["Act 2 - Q10 - Maw Gateway used 04 - Clone Arator in the Maw [DNT]"] = {
1221025,
},
["Marca de tormenta de fuego"] = {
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
["Paquetes de 6 Kaja' en falta"] = {
1221059,
},
["Act 2 - Q08 - Arator - Spawn E - Ready2H State w/Observer Condition [DNT]"] = {
1221062,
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
["Gossip Confirm Conversation"] = {
1221077,
},
["Sistema de tránsito eXtremo"] = {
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
["Lintel Sprocket Dismount"] = {
1221112,
},
["Hamburguesa potente"] = {
1221113,
},
["Trucha temeraria \"difícil de pasar\""] = {
1221114,
},
["11.1.5 Repeatable Event - Dastardly Duos - Eat Food 3 (Hot Dog)"] = {
1221115,
},
["Anca suculenta"] = {
1221116,
},
["Pastel de un admirador"] = {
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
["K'arroc resplandeciente"] = {
1221132,
},
["[DNT] Food Destroyed Credit"] = {
1221140,
},
["Lodo ritual espiralado"] = {
1221145,
},
["Eco de barro"] = {
1221146,
1221151,
},
["[DNT] Captive Freed"] = {
1221148,
},
["Tomar herradura"] = {
1221153,
1221157,
1221158,
1221159,
},
["Prototipo A.S.M.R."] = {
1221155,
},
["Arena arremolinada"] = {
1221161,
1221164,
1221165,
},
["Metamorphosis Duration"] = {
1221169,
},
["Lintel Sprocket Callouts"] = {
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
["Escupitajo oscuro"] = {
1221186,
},
["Calabozo de temporada"] = {
1221188,
},
["Repeatable Event - Dastardly Duos - Score - During Fight"] = {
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
["Activando al Sr. ABISMAL"] = {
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
["Eres un monstruo..."] = {
1221232,
},
["La Tejedora"] = {
1221233,
1238123,
1259730,
},
["El General"] = {
1221234,
1238125,
1259734,
},
["El Visir"] = {
1221235,
1238126,
1259735,
},
["Mención de Los Hilos Cortados"] = {
1221237,
1238127,
1259728,
},
["Misión de mundo de Minahonda"] = {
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
["Forjar escudo"] = {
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
["Excursionista de Minahonda"] = {
1221265,
},
["Jefes de mundo"] = {
1221269,
},
["Recoger fruta zo'kita"] = {
1221279,
},
["Repeatable Event - Dastardly Duos - Score - After Fight, Bonus"] = {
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
["Tobilleras flotantes"] = {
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
["Bioimpresión I"] = {
1221350,
1221397,
1221398,
},
["Electric Missile [DNT]"] = {
1221351,
},
["Canal: Haz del Vacío al objetivo"] = {
1221352,
1237344,
1245876,
1253987,
1258135,
},
["Conjunto: El más listo del condado"] = {
1221358,
},
["Lavado recientemente"] = {
1221374,
},
["Ficha con licencia del Gallagio"] = {
1221381,
},
["Cajón de suministros de Minahonda"] = {
1221382,
},
["[DNT] Undermine Countdown Widget"] = {
1221387,
},
["Clamor del Vacío"] = {
1221391,
1221395,
1221396,
},
["Bioimpresión II"] = {
1221399,
1221400,
},
["Lazo de clamavacío"] = {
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
["Sensación suertuda"] = {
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
["Conjunto: El más astuto del condado"] = {
1221443,
},
["Conjunto: El más habilidoso del condado"] = {
1221444,
},
["Conjunto: El más rudo del condado"] = {
1221445,
},
["[DNT] Player is Drifting"] = {
1221447,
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
["Queso-rpresa"] = {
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
["Chamuscado por la vileza"] = {
1221490,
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
["Aura de jugador de Relatos"] = {
1221512,
},
["[DNT] Drop Loot"] = {
1221513,
1235849,
},
["¡A beber!"] = {
1221516,
},
["Fluidez de género"] = {
1221521,
},
["Renovación extrema"] = {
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
["[DNT] Create Shirt"] = {
1221538,
},
["Scrubbing Floor (w/ brush + bubbles) (Elf)"] = {
1221539,
},
["Fango perjudicial"] = {
1221543,
},
["Despawn Timer [DNT]"] = {
1221545,
},
["Ofensiva de alma"] = {
1221556,
1221558,
1221559,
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
["Honguizo"] = {
1221639,
},
["Presentando evidencia"] = {
1221643,
},
["Alleria Shoot [DNT]"] = {
1221663,
},
["[DNT] Spawn FX"] = {
1221673,
},
["Lanza espiraluz"] = {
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
["Presentar evidencia"] = {
1221683,
},
["Tanque triturador dinámico"] = {
1221694,
},
["Ping Ethereals [DNT]"] = {
1221711,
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
["Cámara de catalogador"] = {
1221728,
1221734,
1248154,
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
["Cuchurrumín"] = {
1221768,
},
["Crate Drop Down"] = {
1221775,
},
["Puño pútrido"] = {
1221781,
1222289,
},
["Ballesta de bendición solar"] = {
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
["Repeatable Event - Dastardly Duos - Confirm Start Countdown"] = {
1221842,
},
["Repeatable Event - Dastardly Duos - Start Countdown"] = {
1221846,
},
["Tomar silla de montar"] = {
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
["Tomar bolsa"] = {
1221879,
},
["Equipo de jinete de lobos andrajoso"] = {
1221899,
},
["Impulso del Vacío"] = {
1221908,
},
["Investigar alfombra"] = {
1221920,
},
["Rob'on"] = {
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
["Y condenar"] = {
1221973,
},
["Invocaseta"] = {
1221990,
},
["Brincaespora"] = {
1222006,
1222011,
1222037,
1222124,
1222272,
},
["Self Ultra-Slow"] = {
1222022,
},
["Atuendo del mapache forestal"] = {
1222040,
},
["Atuendo forestal del lobo gris"] = {
1222041,
},
["Atuendo del zorro veloz"] = {
1222043,
},
["Atuendo del zorro de Gilneas"] = {
1222045,
},
["Pincho cósmico"] = {
1222085,
},
["Vides infecciosas"] = {
1222088,
1222091,
1222122,
1222125,
},
["Ligar"] = {
1222095,
1222096,
1226697,
1231053,
1231156,
1242400,
1242422,
1242431,
},
["Desplazamiento abisal"] = {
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
["Vides retorcidas"] = {
1222129,
},
["Horde Housing District Wildlife Sleep"] = {
1222146,
},
["Lógica"] = {
1222154,
},
["Horde Housing District Wildlife Eat"] = {
1222156,
},
["Horde Housing District Wildlife Work"] = {
1222157,
},
["Test Vignette Flash"] = {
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
["Probando comida gratis"] = {
1222178,
},
["Check Bind (DNT)"] = {
1222186,
},
["Ira de devorador"] = {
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
["¡Bocinazo!"] = {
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
["Cohete planeador renovado"] = {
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
["Provocar trepador"] = {
1222371,
1222382,
1222519,
},
["¡Toma un respiro!"] = {
1222380,
1222381,
1222745,
},
["Idle: Ready1H"] = {
1222384,
},
["Envíos y Manipulación: Contrarreloj"] = {
1222388,
},
["Envíos y Manipulación: Racha de trabajos"] = {
1222389,
},
["Cabecilla supremo: Rob'on"] = {
1222408,
1225932,
},
["Hongo"] = {
1222409,
},
["Flema infectada"] = {
1222470,
},
["Success Heal [DNT]"] = {
1222489,
},
["Seta fatal explosiva"] = {
1222495,
},
["Pérdida de fluidos"] = {
1222510,
1222514,
1222515,
},
["Pintura reflejante"] = {
1222534,
},
["Golpe de zarcillos"] = {
1222539,
},
["Cosmetic - Chef Hat (Cockroach) [DNT]"] = {
1222544,
},
["Setas bum"] = {
1222566,
1222586,
1222594,
},
["NUEVA patata caliente goblin"] = {
1222622,
1222637,
},
["¡Mal lanzamiento!"] = {
1222639,
},
["Zarpazo descomunal"] = {
1222642,
},
["Seta bum"] = {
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
["Postura de combate desarmada"] = {
1222727,
},
["Postura de combate armada"] = {
1222733,
},
["Postura de combate mágica"] = {
1222740,
},
["Start Random Private Conversation [DNT]"] = {
1222742,
},
["Postura de combate de llaves"] = {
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
["Tanteador"] = {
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
["Sumar punto"] = {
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
["Taza coleccionable de piñatini"] = {
1222839,
},
["Comida para llevar a medio comer"] = {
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
["Goblin Hold KajaCola + Sit [DNT]"] = {
1222866,
},
["RP Scene 0013 War Tank Destroyed"] = {
1222869,
},
["Corcho cohete de edición limitada"] = {
1222880,
},
["RP Scene 0013 War Tank Jump"] = {
1222881,
},
["Autómata potenciado"] = {
1223364,
},
["Corcho de cáliz de bebida artesanal"] = {
1222884,
},
["Corcho Wellington de origen orgánico"] = {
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
["Botín del mar"] = {
1222913,
1227082,
},
["Lujuria del Vacío agotada"] = {
1222915,
},
["Rata atrapada"] = {
1222916,
1222917,
1222918,
1222919,
1222920,
},
["Lujuria del Vacío inefable"] = {
1222921,
},
["Lujuria del Vacío fortalecida"] = {
1222926,
},
["Fragmento de éter"] = {
1222947,
},
["Sueños de Freya"] = {
1222954,
},
["Zumcohetes de Mimiron"] = {
1222955,
},
["[DNT] Go Home"] = {
1222956,
1224953,
},
["Pascal, el Cachorro maravilla"] = {
1222968,
},
["Visualizador óptico sintonizado con alimañas"] = {
1222969,
},
["Colocar yelmo 01"] = {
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
["Teletransportar a campamento (desde domo)"] = {
1223011,
},
["Sobrecargar hierba infundida"] = {
1223014,
},
["Idle: ReadyFL"] = {
1223015,
},
["Generic: Dest Knockback - Heavy"] = {
1223017,
},
["Pistón de salto sísmico de carga única"] = {
1223018,
},
["Conjunto: Colección de Cerveza de Trueno"] = {
1223019,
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
["Tarjeta de recompensas por fidelidad del Gallagio"] = {
1223041,
},
["K'arroc protegido por el Vacío"] = {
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
["Sentarse en el cajón"] = {
1223054,
1244066,
1244080,
1281675,
},
["Esquemas detallados"] = {
1223055,
},
["Turbina arcana"] = {
1223056,
1232673,
},
["[DNT] Terminas Void Grab"] = {
1223057,
},
["Farol de calle"] = {
1223058,
},
["[DNT] Arena Phase Transition - IN - Alleria"] = {
1223059,
},
["Putter de bolabomba"] = {
1223060,
},
["[DNT] Arena Phase Transition - IN - Alleria - Jump Charge 02"] = {
1223061,
},
["[DNT] Phase Transition - Pt 04 - Knockback from Vehicle"] = {
1223063,
},
["Marcar salida"] = {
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
["Invocar Némesis"] = {
1223092,
1223094,
1223107,
},
["Carrera con bomba"] = {
1223093,
},
["Rabieta devastadora"] = {
1223096,
1225203,
},
["Flor de tranquilidad"] = {
1223099,
1223101,
},
["Sangrespina"] = {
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
["Hierbas frondosas"] = {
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
["Sangrespina exuberante"] = {
1223151,
},
["Miasma entrópico"] = {
1223160,
1225327,
},
["Ira divina"] = {
1223161,
1223163,
},
["Ram Racing Vehicle [DNT]"] = {
1223162,
},
["Máscara ignota de némesis"] = {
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
["Cables dañados"] = {
1223188,
},
["Terror de la noche"] = {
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
["Impulso de energía por cortocircuito"] = {
1223219,
},
["Tajo arcano"] = {
1223222,
1231222,
1231224,
1235368,
1235408,
},
["Combo Event Push [DNT]"] = {
1223230,
1223625,
1223708,
1235613,
1258678,
1258679,
},
["Lodo arcano"] = {
1223234,
1223235,
},
["Explosión por cortocircuito"] = {
1223238,
},
["Gran explosión de torreta"] = {
1223239,
},
["Plantar semilla de Midnight"] = {
1223244,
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
["Corrupción proliferante"] = {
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
["Fuerte y claro"] = {
1223292,
},
["Orbes gravitacionales"] = {
1223298,
1263982,
1310025,
},
["Romper tubería"] = {
1223302,
},
["¡Un momento!"] = {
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
["Vínculo inquebrantable"] = {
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
["[DNT] Q04b - Ping Captive"] = {
1223338,
},
["En un halcón zancudo"] = {
1223345,
},
["Cancelar halcón zancudo"] = {
1223346,
},
["[DNT] Terminas Trap - Jump - NPCs"] = {
1223356,
},
["Seguimiento de robot"] = {
1223359,
},
["Override Hemet's Look [DNT]"] = {
1223361,
},
["Infalible"] = {
1223362,
},
["[DNT] Goo Aura"] = {
1223365,
1266295,
},
["Aplicando Infalible"] = {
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
["Activación de floraluz"] = {
1223400,
1282188,
},
["Entrar en la Batalla del Puente"] = {
1223409,
},
["Arrebato radiante"] = {
1223414,
1225621,
},
["Alivio radiante"] = {
1223415,
},
["Llevar cargamento"] = {
1223428,
},
["Q02a/b - Quest Accept Conversation [DNT]"] = {
1223429,
1235812,
},
["Abandonar la Batalla del Puente"] = {
1223434,
},
["Buscando chatarra"] = {
1223435,
1223438,
},
["La naturaleza se alza"] = {
1223436,
1223441,
1223444,
},
["Terminar la Batalla del Puente"] = {
1223439,
},
["[DNT] Light Orb Visual"] = {
1223447,
},
["Guardia etérea"] = {
1223453,
},
["Tratado de la sabiduría del Concejo"] = {
1223471,
1223472,
1223473,
},
["Column A Aura"] = {
1223483,
},
["Column B Aura"] = {
1223484,
},
["Column C Aura"] = {
1223485,
},
["Column D Aura"] = {
1223486,
},
["Column E Aura"] = {
1223489,
},
["Column F Aura"] = {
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
["Revelador de francotiradores \"inofensivo\" XL"] = {
1223510,
1223511,
},
["[DNT] Scrying Creature Visual"] = {
1223512,
},
["Portantorcha"] = {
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
["Piedramácula"] = {
1223534,
1223536,
1223537,
},
["Contaminante de vaciocristal"] = {
1223542,
},
["Agente vinculante"] = {
1223543,
},
["Vaso de precipitado ominoso"] = {
1223544,
},
["Ofrenda de seda"] = {
1223545,
},
["Marca maldita del anhelo"] = {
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
["¡Shh!"] = {
1223557,
1270750,
1270762,
1270763,
},
["Daga paracorazones"] = {
1223562,
1223563,
},
["Huevo de vermis vil"] = {
1223569,
1223570,
1223571,
},
["Portal al Atrio"] = {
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
["Invocación de la luz"] = {
1223610,
},
["Agotamiento etéreo"] = {
1223611,
},
["Barril etéreo"] = {
1223612,
1226567,
1226569,
},
["Barricada etérea"] = {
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
["Prueba de canalización de fuego"] = {
1223632,
},
["Círculo de invocación"] = {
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
["Amado y escapado"] = {
1223693,
},
["Estallido solar forzado"] = {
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
["Salpicadura fulminante"] = {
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
["Consola utilizada"] = {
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
["Problemas goblin"] = {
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
["Atraer serpientes"] = {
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
["Reto salvaje"] = {
1223856,
1225756,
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
["Tomo sacralizado del abad"] = {
1223886,
1223887,
},
["[DNT] Quest - Push Quest/Scenario"] = {
1223895,
1242697,
1242874,
1243537,
},
["Características"] = {
1223896,
},
["Tomo sacralizado del zelote"] = {
1223898,
1223899,
},
["[DNT] Rumble Precast"] = {
1223900,
},
["Tomo sacralizado del cruzado"] = {
1223901,
1223902,
},
["Tomo sacralizado del clérigo"] = {
1223903,
1223904,
},
["[DNT] Creature - OnDeath T3"] = {
1223912,
},
["Sin desperdicio"] = {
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
["Llevando remanentes radiantes"] = {
1223938,
},
["Canalizar vida"] = {
1223940,
1225832,
},
["Cosmetic Aura: Necromancy [DNT]"] = {
1223941,
},
["Festín fásico"] = {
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
["Repeatable Event - Dastardly Duos - Vinnie Option - Famous"] = {
1223947,
},
["Channel: Show-Off (Necromancy) [DNT]"] = {
1223951,
},
["Devoto"] = {
1223952,
},
["[DNT] The Apothecary Area Trigger Visuals"] = {
1223956,
},
["Aguijón cósmico"] = {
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
["Coalescencia de esencia"] = {
1223967,
},
["Rociar serpiente sedienta"] = {
1223969,
},
["Rociada"] = {
1223971,
},
["Q09a/b - Quest Accept Conversation [DNT]"] = {
1223972,
},
["Acritud"] = {
1223976,
},
["Repeatable Event - Dastardly Duos - Powerup - Cheery Bomb - Near Famous"] = {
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
["[DNT] Force Teleport"] = {
1223996,
1227928,
1246472,
},
["[DNT] Force Hearthstone"] = {
1223998,
},
["Repeatable Event - Dastardly Duos - Vinnie Option - Duo Darling"] = {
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
["Repeatable Event - Dastardly Duos - Vinnie Option - Duo Darling, Underdog"] = {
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
["Conjunto: Placas de atrachatarra"] = {
1224030,
},
["Advert (DNT)"] = {
1224031,
1282577,
},
["Conjunto: Armamento natoexplosivo"] = {
1224035,
},
["Conjunto: Selección nitrada"] = {
1224038,
},
["Conjunto: Arnés de inyección nociva"] = {
1224040,
},
["Arsenal: Armamento de Minahonda"] = {
1224041,
},
["[Do not use]Mega Soul Eruption"] = {
1224042,
1224044,
},
["Regadera mágica"] = {
1224045,
},
["Magic Watering"] = {
1224047,
1303849,
},
["Deslizador de maná de surcabismos"] = {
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
["Glifo del strix"] = {
1224066,
1234336,
1234337,
1234338,
},
["BFA Timewalking Marker"] = {
1224077,
1224084,
},
["Conjunto: Colección transmutada por el sha de Cerveza de Trueno"] = {
1224080,
},
["Repeatable Event - Dastardly Duos - Achievement Progress - Connections"] = {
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
["Repeatable Event - Dastardly Duos - Prop - Connections Gift"] = {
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
["Aeronave etérea: Alas 01 - Lata"] = {
1224293,
},
["Aeronave etérea: Atrás 01 - Propulsores de energía"] = {
1224294,
},
["Aeronave etérea: Frente 01 - Emisor"] = {
1224295,
},
["[DNT] Target Num"] = {
1224297,
},
["Aeronave etérea: Parte alta 01 - Cuadriplaneador"] = {
1224298,
},
["Q11a - Quest Interaction Teleport Visual - Comfy Snake Bed [DNT]"] = {
1224308,
},
["Performance Special"] = {
1224309,
},
["Q11a - Quest Interaction Teleport Visual - Extra Cushiony Moss [DNT]"] = {
1224310,
},
["Q11a - Quest Interaction Teleport Visual - Cozy Heat Lamp [DNT]"] = {
1224311,
},
["Entretenido"] = {
1224312,
},
["[DNT] Dungeon Complete"] = {
1224318,
},
["Aeronave etérea: Color de carrocería 01 - Vacío"] = {
1224319,
},
["Historias de valentía"] = {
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
["Filopiedra refulgente"] = {
1224334,
1224335,
1230760,
},
["Martillo de reparación refulgente"] = {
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
["Tranquilizar serpientes agitadas"] = {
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
["Trampa sobrecargada"] = {
1224386,
},
["Trampa eléctrica"] = {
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
1283270,
1283275,
1283328,
1283329,
},
["Lluvia de pirotecnia"] = {
1224399,
1224450,
},
["Fase 2"] = {
1224404,
1224405,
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
["Anclaje de realidad"] = {
1224413,
1224417,
1225521,
1225522,
},
["0.0 - Onboarding Training Spell - Spell Visuals - Book in hand (DAS)"] = {
1224418,
},
["Civil rescatado"] = {
1224423,
},
["Limpiando escombros"] = {
1224424,
1224425,
1224426,
},
["Arrojar bomba de gravedad"] = {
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
["Parroquiano de Lunargenta"] = {
1224441,
1224442,
},
["Barra"] = {
1224448,
1224461,
},
["Corte del armamaldita"] = {
1224456,
},
["Terremoto de las sombras"] = {
1224457,
1228149,
},
["Égida del caminante de sombras"] = {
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
["Repeatable Event - Dastardly Duos - Sky Dive"] = {
1224491,
},
["Repeatable Event - Dastardly Duos - Sky Dive, Launch"] = {
1224493,
},
["Golpe de choque"] = {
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
["Repeatable Event - Dastardly Duos - Sky Dive, Land"] = {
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
["Máscara ignota de venganza"] = {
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
["Festín de garrapatas"] = {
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
["Raíces floraluz infecciosas"] = {
1224562,
},
["Estético"] = {
1224564,
1224566,
1290719,
},
["Tictac, el Perrolex"] = {
1224569,
},
["[DNT] Conversation: The Dragon Isles Awaits"] = {
1224573,
},
["[DNT] Deadly Lunge"] = {
1224582,
1224601,
},
["Encierro fásico"] = {
1224584,
1242978,
},
["Kill Credit Rescue"] = {
1224587,
},
["Emisión arcana"] = {
1224595,
1224677,
1224690,
1224698,
1224704,
1224718,
1240181,
1240226,
1240391,
},
["Estrangulación de la Luz"] = {
1224603,
},
["[DNT] Housing - On or Near Road"] = {
1224654,
},
["[DNT]9.0 Dungeon - Theater of Pain - Lich Boss - Door Visual - ML"] = {
1224655,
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
["Invocar dracohalcón de la Fuente del Sol"] = {
1224696,
1224705,
},
["Medidor de aire"] = {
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
["Sombreador del Vacío"] = {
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
["Machaque purgador"] = {
1224719,
1224733,
},
["Destrozar muro"] = {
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
["Decreto: Atado al juramento"] = {
1224731,
1224734,
},
["Núcleo protegido"] = {
1224736,
1224749,
1231234,
},
["Atado al juramento"] = {
1224737,
1239997,
},
["Plantar semilla resistente brillante"] = {
1224738,
},
["[DNT] Fishkeeping"] = {
1224739,
},
["Dracohalcón de la Fuente del Sol"] = {
1224751,
},
["Plantar semilla resistente primigenia"] = {
1224758,
},
["Plantar semilla resistente salvaje"] = {
1224759,
},
["Ráfagas arcanas"] = {
1224762,
1224763,
1224765,
},
["Rompejuramentos"] = {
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
["Pesca en agujero del Vacío"] = {
1224771,
},
["Vórtice oceánico"] = {
1224773,
1303632,
},
["Luz espiralada"] = {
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
["Summon Clone Ping"] = {
1224786,
},
["Conquistar"] = {
1224787,
1224791,
1224794,
1224795,
1232503,
1233491,
1247142,
1247150,
},
["Vigilia del Rey del Nexo"] = {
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
["Tomando pedido"] = {
1224805,
},
["Doblegar"] = {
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
["¡Reseña de cinco estrellas!"] = {
1224863,
},
["Ligado al destino"] = {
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
["Sigilo de rompealmas"] = {
1224870,
1225149,
1225151,
},
["Carry Wood VFX [TEMP]"] = {
1224871,
1224873,
},
["Permanent Feign Death (Stun, Untrackable, Immune, WADead06)"] = {
1224872,
},
["Phase Diving Puzzle - Start"] = {
1224875,
},
["Hierbas fundiluz"] = {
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
["Hojargenta fundiluz"] = {
1224882,
},
["Flor de tranquilidad fundiluz"] = {
1224883,
},
["Lirio de maná fundiluz"] = {
1224884,
},
["Azerraíz fundiluz"] = {
1224885,
},
["Sangrespina fundiluz"] = {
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
["Sangrespina primigenia"] = {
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
["Sangrespina salvaje"] = {
1224896,
},
["Hojargenta unida al Vacío"] = {
1224897,
},
["Flor de tranquilidad unida al Vacío"] = {
1224898,
},
["Lirio de maná unido al Vacío"] = {
1224899,
},
["Azerraíz unida al Vacío"] = {
1224900,
},
["Sangrespina unida al Vacío"] = {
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
["Invocar el juramento"] = {
1224906,
},
["Chopping Wood VFX [TEMP]"] = {
1224908,
1224909,
},
["Descansando"] = {
1224911,
1273314,
1285174,
},
["Carry Crate [DNT]"] = {
1224912,
1253477,
},
["Maná arqueado"] = {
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
["Café prémium"] = {
1224976,
},
["Q11a - Quest Interaction Teleport Visual - Fragrant Dreaming Glory [DNT]"] = {
1224997,
},
["Ordenar draco"] = {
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
["Orden: Asediar"] = {
1225016,
},
["Espalda heroica"] = {
1225018,
},
["[DNT] Severum's Hunger"] = {
1225019,
1225021,
},
["Presa"] = {
1225022,
1225026,
1225030,
1225157,
1225160,
1225173,
1225701,
1227885,
1228279,
1228302,
1228315,
1228337,
1228340,
1230918,
1230922,
1231131,
1231134,
1256727,
},
["Luz purgante"] = {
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
["Portal al Oasis"] = {
1225104,
},
["DNT  Podium Vehicle Rec"] = {
1225111,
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
["Fragmento maléfico"] = {
1225126,
1226727,
1226728,
1226729,
1227578,
1227584,
1227585,
},
["Sobrecargar hierba fundiluz"] = {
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
["Lanzamiento sanador"] = {
1225138,
},
["Sobrecargar hierba unida al Vacío"] = {
1225144,
},
["Sobrecargar hierba salvaje"] = {
1225150,
},
["Pisotear vial"] = {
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
["Emisión anómala"] = {
1225163,
1225166,
1225167,
1225172,
},
["Repeatable Event - Dastardly Duos - Podium - bunny"] = {
1225165,
},
["[DNT] Res Spell"] = {
1225178,
},
["Ala de fénix thalassiana"] = {
1225182,
},
["Misión repetible de Fundación 6 completada"] = {
1225188,
},
["Misión repetible de Fundación 2 completada"] = {
1225189,
},
["Misión repetible de Fundación 3 completada"] = {
1225190,
},
["Misión repetible de Fundación 4 completada"] = {
1225191,
},
["Misión repetible de Fundación 1 completada"] = {
1225192,
},
["Oleada de silencio"] = {
1225193,
1225201,
1225205,
1244569,
1244570,
},
["Misión repetible de Fundación 5 completada"] = {
1225194,
},
["[DNT] Heal Injured Arathi"] = {
1225195,
},
["Misión repetible de Fundación 7 completada"] = {
1225197,
},
["[DNT] Player AreaTrigger"] = {
1225202,
},
["Ventilación de maná"] = {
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
["Rabieta furiosa"] = {
1225210,
},
["Miedo a lo desconocido"] = {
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
["Phase 3 Gate"] = {
1225224,
},
["Prey [DNT]"] = {
1225229,
1229225,
1231697,
},
["Fragmento de invocaciones oscuras"] = {
1225232,
},
["Fragmento de rituales de sacrificio"] = {
1225233,
1227565,
},
["Fragmento de la muerte profética"] = {
1225234,
1227551,
},
["Equipo de batalla llama fría"] = {
1225236,
},
["Atuendo esmeralda natolava"] = {
1225238,
},
["Placa de batalla natolava"] = {
1225239,
},
["Atuendo citrino natolava"] = {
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
["Pez de la Fuente del Sol"] = {
1225248,
1225278,
},
["Loa de la suerte"] = {
1225249,
1225284,
},
["Mero vacío"] = {
1225250,
1225267,
},
["Lumialeta tierno"] = {
1225251,
1225281,
},
["Sabio de transposición"] = {
1225252,
1225279,
1235207,
1235208,
1235210,
},
["Lucio pielfúngica"] = {
1225253,
1225276,
},
["Pezvacío nulo"] = {
1225254,
1225268,
},
["Pez espinoso brillante"] = {
1225255,
1225272,
},
["Pez globo inquieto"] = {
1225256,
},
["Pez cantor restaurado"] = {
1225257,
1225277,
},
["Pulpo ominoso"] = {
1225258,
1225273,
},
["Pescardo colaflor"] = {
1225260,
1225266,
},
["Sirenabrillante"] = {
1225261,
1225271,
},
["Lebistes cruento"] = {
1225262,
1225275,
},
["Pezlince"] = {
1225263,
1225270,
},
["Trucha Canción Eterna"] = {
1225264,
1225283,
},
["Cangrejo raíz"] = {
1225269,
},
["Vermipez arcano"] = {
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
["Lujuria del Vacío concentrada"] = {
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
1248128,
1248132,
1248210,
},
["Volatilidad reforzada"] = {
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
["Cobre refulgente fundiluz"] = {
1225351,
},
["Cobre refulgente unido al Vacío"] = {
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
["Plata brillante fundiluz"] = {
1225359,
},
["Plata brillante primigenia"] = {
1225361,
},
["Plata brillante unida al Vacío"] = {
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
["Estaño umbrío fundiluz"] = {
1225367,
},
["Estaño umbrío salvaje"] = {
1225368,
},
["Estaño umbrío primigenio"] = {
1225369,
},
["Estaño umbrío unido al Vacío"] = {
1225370,
},
["Agarrando red"] = {
1225375,
},
["Proyección emanasombras"] = {
1225380,
},
["Vigilancia de Arator"] = {
1225383,
},
["Arator Proc Aura"] = {
1225384,
},
["En reparación"] = {
1225386,
},
["[DNT] Kill Arena Combatant"] = {
1225388,
},
["Exploit Area Trigger Damage"] = {
1225391,
},
["Sobrecargar depósito infundido"] = {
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
["Desplazamiento de fase"] = {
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
["Repulsión de falda de jefe"] = {
1225441,
},
["RP Chat Bubble on Alleria [DNT]"] = {
1225463,
},
["Fuego sagrado ardiente"] = {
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
["Abrir estatuto de vecindario"] = {
1225512,
},
["Interact  (Summon Saddle Ready Hawkstrider)"] = {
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
["Tótem de Nalorakk consumidor"] = {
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
["Abeja botánica en la cabeza"] = {
1225564,
},
["Vacío cercenado"] = {
1225570,
},
["[DNT] Empower Arator Visual"] = {
1225571,
},
["Recorrido visual"] = {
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
["Regalo de Aln'hara"] = {
1225578,
1225579,
1225580,
1225664,
1238438,
1238445,
},
["Llamado de alma"] = {
1225582,
1235213,
},
["Imagen corporal"] = {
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
["Pescador abisal"] = {
1225598,
1253064,
1256189,
1281946,
1294525,
1294534,
},
["Desaparecer cuerpo"] = {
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
["Medidor de aire - Pérdida pasiva"] = {
1225603,
},
["Corrupción de floraluz"] = {
1225605,
},
["Medidor de aire - 0%"] = {
1225610,
},
["[DNT] Slash Combo One - Range Check"] = {
1225612,
},
["Haz de escape"] = {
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
["Mundo en crepúsculo"] = {
1225634,
1249203,
1249213,
1249216,
1249217,
1249234,
1249235,
},
["Visual de pira"] = {
1225637,
1225661,
1225746,
1225747,
1225749,
},
["Oscuridad soberana"] = {
1225642,
},
["Listo para la pelea"] = {
1225643,
1225653,
},
["Púas crepusculares"] = {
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
["Vides primigenias"] = {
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
["Temporalmente perplejo"] = {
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
["Iniciar buceo"] = {
1225742,
1225743,
1256208,
},
["Teleport Back to Play Area [prototype]"] = {
1225748,
},
["Abrir Ojo de Sethraliss"] = {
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
["Motor: Control de velocidad"] = {
1225753,
},
["[DNT] Player Close Ping"] = {
1225755,
},
["Skinning - Despawn Ping"] = {
1225757,
},
["[DNT] Delete Neighborhood Charter"] = {
1225765,
},
["Chihuahua Summon - Set Display"] = {
1225768,
},
["Locus de las sombras"] = {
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
["Retiro de efectivo"] = {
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
["Sobrecargar depósitos fundiluz"] = {
1225818,
},
["Sobrecargar depósitos salvajes"] = {
1225819,
},
["Sobrecargar depósitos unidos al Vacío"] = {
1225820,
},
["Kill Credit - puzzle solved [DNT]"] = {
1225824,
},
["Visual cosmética"] = {
1225828,
},
["Energía floraluz"] = {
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
["Realizando extremaunción"] = {
1225869,
},
["[DNT] Phase Transition Darkness"] = {
1225872,
},
["Runa del Vacío resonante superior"] = {
1225873,
},
["Disfraz de múrloc púrpura"] = {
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
["Exterminio de los débiles"] = {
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
["Cuero templado por el Vacío refinado"] = {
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
["Tecnomancia arcana"] = {
1225918,
},
["[DNT] 12.0 Z4 - Local 01 - Matrean eats meat (DAS)"] = {
1225936,
},
["Batería agotada"] = {
1225937,
1225973,
},
["Difusor de floraluz"] = {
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
["Cebo majestuoso de Canción Eterna"] = {
1225943,
1226226,
},
["Cebo majestuoso de Zul'Aman"] = {
1225944,
1226227,
},
["Cebo majestuoso de Harandar"] = {
1225945,
1226228,
},
["Cebo majestuoso de Tormenta del Vacío"] = {
1225946,
1226229,
},
["Lanzamiento de misión: Canción Eterna"] = {
1225947,
},
["Cebo de gran bestia"] = {
1225948,
1226230,
},
["Cólera virtuosa"] = {
1225949,
1253060,
},
["Lanzamiento de misión: Zul'Aman"] = {
1225957,
},
["Lanzamiento de misión: Harandar"] = {
1225958,
},
["[DNT] Kid Reading Map"] = {
1225959,
},
["Lanzamiento de misión : Tormenta del Vacío"] = {
1225963,
},
["Lanzamiento de misión: Arator"] = {
1225964,
},
["Traslado en arco"] = {
1225966,
},
["Pegote devorador"] = {
1225974,
1252058,
1303526,
},
["[DNT] Teleport: Dalaran"] = {
1225977,
},
["Protección de bronce"] = {
1225990,
},
["Sutura"] = {
1225992,
1232549,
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
["Desaparición de manarrayas enlazadas"] = {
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
["Mordisco de distorsión"] = {
1226064,
},
["Depósitos abundantes"] = {
1226065,
},
["Depósitos de vetas"] = {
1226066,
},
["Invite Menu [DNT]"] = {
1226067,
},
["Depósitos fundiluz"] = {
1226068,
},
["Depósitos salvajes"] = {
1226069,
},
["Depósitos primigenios"] = {
1226070,
},
["Depósitos unidos al Vacío"] = {
1226072,
},
["Reloj arcano"] = {
1226081,
},
["Nexo de cristales volátil"] = {
1226088,
},
["Nexo de cristales"] = {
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
["Dádiva de Sethraliss"] = {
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
["Restablecer recolector y forja de maná"] = {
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
["Resguardo de pescador amani"] = {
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
["Bento de adalid"] = {
1226170,
},
["Asado real"] = {
1226171,
},
["Cazador de sangre cocido"] = {
1226172,
},
["Calamares carmesí"] = {
1226173,
},
["Tetra ahumado sabroso"] = {
1226174,
},
["Celebración de Harandar"] = {
1226175,
},
["Cangrejo raíz a la mantequilla"] = {
1226176,
},
["Brochetas brillantes"] = {
1226177,
},
["Plato de nulidad y Vacío"] = {
1226178,
},
["Lumialeta abrasado por el sol"] = {
1226179,
},
["Rollitos de pescado con leves notas de Vacío"] = {
1226180,
},
["Alas de sabio transposicionado"] = {
1226181,
},
["Filete besado por la vileza"] = {
1226182,
},
["Chuletas arcanas"] = {
1226183,
},
["Mezcla de pescador crepuscular"] = {
1226184,
},
["Filete piroarcano"] = {
1226185,
},
["Colas de sabio"] = {
1226186,
},
["Colaflor frito"] = {
1226187,
},
["Pudín Canción Eterna"] = {
1226188,
},
["Delicia de Fuente del Sol"] = {
1226189,
},
["Higos bayavil"] = {
1226190,
},
["Bocado de llamahogar"] = {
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
["Té de sangrespina"] = {
1226195,
},
["Té de flor de tranquilidad"] = {
1226196,
},
["Té de azerraíz"] = {
1226197,
},
["Brochetas de flor"] = {
1226198,
},
["Estofado imbuido de maná"] = {
1226199,
},
["Bizcochos especiados"] = {
1226200,
},
["Estándar de Lunargenta"] = {
1226201,
},
["Mezcla de recolector"] = {
1226202,
},
["Sandwich rápido"] = {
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
["Runas del despertar"] = {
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
["Cormera llama fría"] = {
1226740,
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
["Fervor de Luz"] = {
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
["Entrar al portal"] = {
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
["Cría devoradora"] = {
1226298,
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
["Icor arcano"] = {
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
["Armonía titánica"] = {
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
1231701,
1241326,
1241328,
1241335,
1241341,
1258935,
},
["Mención de la Orden de las Ascuas"] = {
1226352,
},
["Mención del Almirantazgo Valiente"] = {
1226353,
},
["Mención de Estela de la Tormenta"] = {
1226356,
},
["Mención de La Séptima Legión"] = {
1226361,
},
["Cicatriz crepuscular"] = {
1226362,
1226363,
},
["[DNT] Create Arena"] = {
1226370,
},
["Tether Break Trigger [DNT]"] = {
1226376,
},
["Mención de los Ankoanos Cuchilla marina"] = {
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
["Mención de los Honorables"] = {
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
["Mención del Imperio zandalari"] = {
1226399,
},
["Mención de los Desencadenados"] = {
1226400,
},
["Ligado en masa"] = {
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
["Mención de los Buscadores tortollanos"] = {
1226405,
},
["Mención de la Resistencia de Pernoxidado"] = {
1226410,
},
["[DNT]Cancel Astral Timepiece Aura"] = {
1226411,
},
["Ada, la más dulce"] = {
1226412,
},
["Astrodestrozado"] = {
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
["Ruptura nula"] = {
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
["Aspecto de las escamas"] = {
1226448,
},
["Aspecto de los colmillos"] = {
1226450,
},
["Potenciación maléfica"] = {
1226469,
},
["Recoger cajón de almacenamiento bendecido por la luna"] = {
1226470,
},
["Add Decor 674 To Storage"] = {
1226471,
},
["Recoger biombo de privacidad de Cenarion"] = {
1226472,
},
["Recoger cama de Val'sharah de lujo"] = {
1226473,
},
["Recoger alfombra rectangular de Cenarion"] = {
1226474,
},
["[DNT] [AUTOGEN] Collect Cenarion Round Rug - do not use - new asset"] = {
1226475,
},
["Recoger escritorio kaldorei"] = {
1226476,
},
["Reunión de alma"] = {
1226478,
1235769,
1243479,
1245957,
},
["El camino del juego"] = {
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
["Segaerizo primaveral"] = {
1226511,
},
["Zona de potenciación sagrada"] = {
1226512,
},
["Minas Repterráneas"] = {
1226516,
1226573,
},
["Errante del bosque encantado"] = {
1226531,
},
["Segaerizo invernal"] = {
1226532,
},
["Segaerizo otoñal"] = {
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
["La Fosa Siniestra"] = {
1226542,
1226579,
},
["Grieta Arácnida"] = {
1226543,
1226577,
},
["Tejido Descendente"] = {
1226544,
1226583,
},
["La Subfortaleza"] = {
1226545,
1226570,
},
["Extravagancia Fúngica"] = {
1226546,
1226571,
},
["Cavernas Micománticas"] = {
1226547,
1226575,
},
["Descanso de Kriegval"] = {
1226548,
1226572,
},
["Las Vías Acuáticas"] = {
1226549,
1226578,
},
["El Sumidero"] = {
1226550,
1226576,
},
["Tak-Rethan"] = {
1226551,
1226582,
},
["Sagrario del Ocaso"] = {
1226552,
1226568,
},
["Canales Cloacales"] = {
1226553,
1226588,
},
["Sitio de Excavación 9"] = {
1226555,
1226584,
},
["Ocultarse en la hierba"] = {
1226556,
},
["Asalto al Archivo"] = {
1226558,
1226599,
},
["Modo de fotografía etérea"] = {
1226559,
},
["S.E.L.F.I.E. etérea"] = {
1226561,
},
["Oculto en la hierba"] = {
1226564,
},
["Cancel Aura: Phase Diving"] = {
1226581,
},
["[DNT] Send Event - 12.0 Z4 - Local 01 - Q6 Complete"] = {
1226592,
},
["Soplo de humo de shul'ka"] = {
1226604,
},
["Reacción de detector"] = {
1226622,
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
["Cables de arranque del cártel"] = {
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
["Mantener la Fuente del Sol"] = {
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
["Invocar a Talloluz"] = {
1226714,
},
["Misil de las sombras periódico"] = {
1226717,
},
["[DNT] Void Bait Boss Emote"] = {
1226723,
},
["Anulación arcana"] = {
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
["Tomo sacralizado"] = {
1226749,
1226754,
1226755,
1226756,
1226757,
},
["Calor de la llama"] = {
1226753,
},
["Repeatable Events - Dastardly Duos - Reward Chest - Already Opened"] = {
1226759,
},
["Gran cuervo del profeta"] = {
1226760,
},
["Subir el muro"] = {
1226763,
},
["Repeatable Event - Dastardly Duos - Port to Camp - from Dome (prompt)"] = {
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
["Tocado por la Falla"] = {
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
["Partir astilla de luximadera"] = {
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
["Repeatable Event - Dastardly Duos - Rideable Vehicle - UNUSED"] = {
1226847,
},
["Nuclimera vilnato"] = {
1226851,
},
["Nuclimera fundida"] = {
1226855,
},
["Nuclimera natolava"] = {
1226856,
},
["Retroceso del nexo"] = {
1226859,
},
["Repeatable Event - Dastardly Duos - Rideable Vehicle - Drive (Master Key)"] = {
1226860,
},
["Tormenta de hechizos primigenia"] = {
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
["Magia evanescente"] = {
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
["Recoger telescopio relicario"] = {
1226898,
},
["Cubo de seda"] = {
1226900,
},
["Corte segador"] = {
1226903,
},
["Send Event - Quests Accepted"] = {
1226904,
},
["Espacio Desatado"] = {
1226906,
},
["Rotura dimensional"] = {
1226909,
1227005,
1227020,
},
["Vela protectora de Rapidina"] = {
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
["Nivel 1 + Transferencia"] = {
1226925,
},
["Nivel 2 + Transferencia"] = {
1226926,
},
["Nivel 3 + Transferencia"] = {
1226927,
},
["Nivel 4 + Transferencia"] = {
1226928,
},
["Nivel 5 + Transferencia"] = {
1226929,
},
["Nivel 6 + Transferencia"] = {
1226930,
},
["Nivel 7 + Transferencia"] = {
1226932,
},
["Nivel 8 + Transferencia"] = {
1226933,
},
["Nivel 9 + Transferencia"] = {
1226934,
},
["Nivel 10 + Transferencia"] = {
1226935,
},
["Nivel 11 + Transferencia"] = {
1226936,
},
["Reacción al polvo de Aln"] = {
1226939,
},
["Leyendas perdidas - Volver a aceptar"] = {
1226940,
},
["Señor Mans"] = {
1226942,
},
["Oscuridad implacable"] = {
1226943,
},
["<En fase de combate>"] = {
1226944,
},
["Locura ciega"] = {
1226946,
},
["Oscuridad opresiva"] = {
1226947,
},
["Escudo de penumbra"] = {
1226948,
},
["<DNT> Channel Beam"] = {
1226953,
},
["Mordeduras arcanas"] = {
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
["Rabia del Vacío"] = {
1226976,
1226990,
1227018,
1227730,
1227783,
1231581,
1232154,
1232435,
1232436,
1232450,
1232519,
1232838,
1232885,
1237127,
1237129,
1237255,
1244976,
1244979,
1266991,
1266992,
1283772,
},
["Conversation: Setup [DNT]"] = {
1226980,
1277273,
},
["Gran cuervo del archimago"] = {
1226983,
},
["La cubierta de la oscuridad"] = {
1226995,
},
["Detener la cruzada"] = {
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
["Arenas kareshi"] = {
1227013,
},
["Arenas k'areshi"] = {
1227014,
},
["Cepo del Vacío"] = {
1227026,
},
["[DNT] Q02ab Turn In Event"] = {
1227027,
},
["Invocar cepo"] = {
1227028,
},
["Estandarte despiadado"] = {
1227030,
},
["Cultivo arcano"] = {
1227031,
1231542,
1231699,
1231702,
},
["Shul'ka Event [DNT]"] = {
1227034,
},
["Canalización de trenza verde"] = {
1227041,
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
["Mordiendo"] = {
1227061,
},
["Podio de ganadores"] = {
1227063,
},
["Abrumación del Vacío"] = {
1227065,
1232179,
},
["Malbóndiga"] = {
1227066,
},
["[DNT] Devourer Vortex"] = {
1227068,
},
["Cubierto de yema"] = {
1227069,
1271972,
},
["En compañía de Zul'jarra"] = {
1227071,
},
["Podio de ganadores, mejor puntaje"] = {
1227073,
},
["Obtén medición: Nivel de objeto promedio"] = {
1227074,
},
["<DNT> Zul'jarra Summon"] = {
1227075,
},
["Tortirano"] = {
1227076,
},
["Natovacío"] = {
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
["Lanzar desde el cuaderno saqueado"] = {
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
["Resguardo de la Llama Sagrada"] = {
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
["Oleada asfixiante"] = {
1227140,
1227163,
1227226,
1227227,
},
["Incremento de evento de piedras rúnicas"] = {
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
["Escuchando a hurtadillas"] = {
1227171,
1227199,
},
["[DNT] Void Tug of War"] = {
1227173,
},
["Recoger candelabro de hierro forjado"] = {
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
["Runa de Estrellas infinitas superiores"] = {
1227206,
},
["Escudo de Senn"] = {
1227208,
1232974,
},
["Portal al centro amani"] = {
1227213,
},
["Levantamiento violento"] = {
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
["Paso fásico"] = {
1227250,
},
["Bendecido de Sa'bak"] = {
1227251,
},
["Proyección mágica"] = {
1227253,
},
["[DNT] Restart Quest"] = {
1227255,
1227260,
},
["Escupitajo volátil"] = {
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
["Aniquilación crispaalma"] = {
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
["Infusión de runa arcana"] = {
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
["Runa de la extremidad retorcida superior"] = {
1227294,
},
["Llamado al Vacío"] = {
1227304,
},
["Repeatable Event - Dastardly Duos - Spotlight, Angled"] = {
1227307,
},
["Runa de Ritual del Vacío superior"] = {
1227311,
},
["Fase 4"] = {
1227318,
1239420,
},
["Phase 4 Broken Sun"] = {
1227320,
},
["Arcane Projector - Aura Required [DNT]"] = {
1227321,
},
["Proyector arcano"] = {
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
["Haz de frenesí"] = {
1227344,
},
["Cataclismo astral"] = {
1227347,
1227348,
1237131,
1237134,
},
["Invocar a Leona Pasoscuro"] = {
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
["Caparazón frágil"] = {
1227367,
1227373,
},
["Resonancia arcana"] = {
1227377,
1227379,
},
["Encierro de cristal"] = {
1227378,
},
["Estandarte del Fulgor de la Llama"] = {
1227383,
},
["[DNT] Summon Rare - Camp 002 - Rare 001"] = {
1227389,
},
["[DNT] Summon Rare - Camp 004 - Rare 002"] = {
1227396,
},
["Teleport Phase 1"] = {
1227398,
},
["[DNT] Stack of aura visual"] = {
1227399,
1227402,
1227403,
1227404,
1227405,
},
["Restablecimiento de provocación"] = {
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
["Potenciación fugaz"] = {
1227413,
1235627,
1235629,
},
["Perturbador arcano"] = {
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
["Mirada desde el cielo"] = {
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
["Muerte desde el cielo"] = {
1227426,
1227430,
1250732,
1253310,
1277696,
},
["Rastreador de runa del despertar"] = {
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
["Expendedor de runas en bancarrota"] = {
1227451,
},
["¡Ganaste a lo grande!"] = {
1227453,
},
["¡Ganaste aún más!"] = {
1227454,
},
["¡Perdiste a lo grande!"] = {
1227456,
},
["Transformación en torturador"] = {
1227461,
},
["Salto torturador"] = {
1227465,
1227467,
},
["Repeatable Event - Dastardly Duos - Firework Tank Dismount"] = {
1227473,
},
["11.2 Faction Feature - Set Level and Gear Level Boss Whisper Warning [DNT]"] = {
1227474,
},
["Tornado del Vacío"] = {
1227482,
},
["Preparación de elixir"] = {
1227497,
1232845,
},
["Invocar huérfano de Khaz Algar"] = {
1227498,
},
["Chillido de torturador"] = {
1227500,
},
["Play RTC: Shaladrassil Overrun [DNT]"] = {
1227505,
},
["Play RTC: Haranir Elders Refuse [DNT]"] = {
1227507,
},
["Feromonas fortalecedoras"] = {
1227511,
},
["Transportando luximadera"] = {
1227519,
},
["Púas shul'ka"] = {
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
["Muerte voladora"] = {
1227533,
1275631,
},
["Invocación de atacante en ring de batalla"] = {
1227536,
},
["Jabalina de luximadera"] = {
1227538,
1227539,
1227588,
},
["[DNT] Arcane Ritual"] = {
1227544,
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
["Escarcha marchitante"] = {
1227560,
},
["Repeatable Event - Dastardly Duos - Toy - Banner - In Dome - Threat"] = {
1227561,
1233838,
},
["Ira implacable"] = {
1227563,
},
["Carry Crate Naga (Swim)"] = {
1227569,
},
["Ping Leona - Ramon'ta defeated"] = {
1227575,
},
["Pisotón de planta"] = {
1227577,
},
["Golpes de gemas"] = {
1227582,
},
["Golpe de gema"] = {
1227586,
},
["Aullido invernal"] = {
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
["Distribuidor de diversión de Conjunción entrópica"] = {
1227604,
},
["Energy Bar [DNT]"] = {
1227605,
1309059,
},
["Distribuidor de diversión de Endurecimiento abisal"] = {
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
["Modificar escala 200-300%"] = {
1227630,
},
["[DNT] Exclude Summon"] = {
1227634,
},
["Ahuyentar a halcones zancudos"] = {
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
["Comenzar fase de ritual"] = {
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
["Embate de fragmentos"] = {
1227676,
},
["Carry Crate Naga (Stand)"] = {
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
["Corte hambriento"] = {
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
["Bloqueador de embate de fragmentos"] = {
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
["Agresión sedosa"] = {
1227689,
},
["Entangling Roots Casting [DNT]"] = {
1227693,
},
["Acechador de objetivo del revés"] = {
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
["El llamado de la Llama"] = {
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
["Invocación de la Luz"] = {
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
["Reforjar máscara de némesis"] = {
1227781,
},
["Invasiones del más allá"] = {
1227786,
},
["Ningún desafío"] = {
1227787,
},
["[DNT] Void Debuffed"] = {
1227788,
},
["Luximadera potenciada"] = {
1227797,
},
["Player Adverts (DNT)"] = {
1227801,
},
["[DNT] Material Collection - TEST POINTS"] = {
1227802,
},
["Mandíbulas de las sombras"] = {
1227814,
},
["Vengativo"] = {
1227821,
},
["Detenerse y evaluar"] = {
1227822,
},
["[DNT] [AUTOGEN] Add Decor 749 To Storage"] = {
1227824,
},
["[DNT] [AUTOGEN] Add Decor 750 To Storage"] = {
1227825,
},
["Recoger jarra de madera"] = {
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
["Recoger bandeja de minas y queso de Dornic"] = {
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
["Recoger tomo de nihilismo crepuscular abierto"] = {
1227842,
},
["[DNT] [AUTOGEN] Add Decor 767 To Storage"] = {
1227843,
},
["Recoger tomo de nihilismo crepuscular"] = {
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
["Velocidad de la luz"] = {
1227878,
},
["Ola de choque entrópica"] = {
1227881,
},
["Haz de reliquias"] = {
1227893,
1228101,
1228102,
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
["Muerte del Vacío"] = {
1227913,
},
["Procesador de comida 3000"] = {
1227923,
1227925,
1227932,
1227936,
},
["[DNT] Bronze Teleport Visual"] = {
1227924,
},
["Madeja de tejido arcano"] = {
1227926,
},
["Cuerda de agarre"] = {
1227927,
1227934,
},
["Marinero de a bordo sobreviviente"] = {
1227929,
},
["Surcarraíces"] = {
1227930,
1227931,
1228145,
1238686,
1260226,
1260227,
1260715,
1266797,
1307042,
1307043,
},
["Tejido arcano"] = {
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
["Emboscada de Machaque de pescado"] = {
1227945,
},
["Lluvia posritual"] = {
1227946,
1227951,
1227952,
1227953,
},
["Matrean Name Override [DNT]"] = {
1227949,
},
["Invocar montura haranir"] = {
1227957,
1227960,
},
["Estado enmascarado"] = {
1227959,
},
["Lazamiento de polvo de Aln"] = {
1227965,
},
["IU de Bomba va"] = {
1227966,
},
["Restablecer montura haranir"] = {
1227968,
1286534,
},
["Llevar un fragmento del Vacío"] = {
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
["Buena pinta"] = {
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
["Recoger sofá de dos plazas del Incontinental bien iluminado"] = {
1227997,
},
["Recoger sillón del Incontinental bien iluminado"] = {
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
["Agregar polvo - Izquierda"] = {
1228013,
},
["Agregar polvo a la izquierda"] = {
1228014,
},
["Agregar más"] = {
1228015,
1228018,
1228022,
},
["Agregar mucho"] = {
1228016,
1228019,
1228023,
},
["Agregar polvo en el medio"] = {
1228017,
},
["Agregar polvo - Medio"] = {
1228020,
},
["Agregar polvo a la derecha"] = {
1228021,
},
["Agregar polvo - Derecha"] = {
1228024,
},
["Energía de recolector"] = {
1228027,
},
["Parado en una runa"] = {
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
["Madeja de seda de fuego solar"] = {
1228060,
},
["Tejido de seda de fuego solar"] = {
1228062,
1228064,
},
["Convocar a la Guardia de las Sombras"] = {
1228065,
1230568,
},
["Príncipe del Nexo"] = {
1228067,
},
["Invite Rep Script [DNT]"] = {
1228071,
},
["Void Confluence [DNT]"] = {
1228073,
},
["Rayos del nexo"] = {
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
["Ritual final"] = {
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
["Sifón arcano"] = {
1228100,
1228103,
1231540,
1231543,
1269151,
1269162,
},
["Bonus Token [DNT]"] = {
1228104,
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
["Tormenta de mazas"] = {
1228126,
1228127,
1261645,
1261652,
1310309,
},
["Cuerno de guerra rúnico"] = {
1228128,
},
["Trampa de forestal oscura"] = {
1228135,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - High Score"] = {
1228137,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Last Score"] = {
1228138,
},
["Reinsertar crocolisco"] = {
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
["Aliento dimensional"] = {
1228163,
1228164,
1228196,
1228197,
1236872,
1236874,
1237068,
},
["Electrocución cósmica"] = {
1228167,
},
["Alimaña enjambradora"] = {
1228172,
},
["[DNT] Dummy Aura - Brew Obtained"] = {
1228175,
1240301,
},
["Campana antigua de tañidos incesantes"] = {
1228177,
1228183,
},
["Campana maldita de tañidos interminables"] = {
1228199,
1228200,
},
["Petapúrpura"] = {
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
["Manifestación arcana"] = {
1228211,
1229160,
},
["Exterminación arcana"] = {
1228215,
1228216,
1228217,
1228218,
1232775,
},
["Marca Astral"] = {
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
["Abrir cofre etéreo"] = {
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
["Hambre de rey"] = {
1228265,
1228280,
1228293,
1228317,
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
["Protección real"] = {
1228284,
},
["Piedra de camino"] = {
1228297,
},
["Conjunto: Atuendo de portaespíritus"] = {
1228299,
},
["Pezexplosión"] = {
1228301,
},
["Oculto de la vista"] = {
1228305,
},
["Rearmonización"] = {
1228306,
},
["Llamar a un águila gigante"] = {
1228313,
},
["Conjunto: Atuendo de portaalmas"] = {
1228320,
},
["Void Cosmetic - Stage 1"] = {
1228322,
},
["Conjunto: Atuendo de espirirruna"] = {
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
["Conjunto: Atuendo de runalma"] = {
1228326,
},
["Gesta del Ocaso"] = {
1228329,
},
["Arsenal: Colección tocada por los espíritus"] = {
1228332,
},
["Adivinación líquida"] = {
1228333,
1229230,
},
["Arsenal: Colección tocada por las almas"] = {
1228334,
},
["Fibra energizante pura"] = {
1228338,
},
["Fibra precisa pura"] = {
1228342,
},
["Fibra diestra pura"] = {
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
["Golpes insondable"] = {
1228351,
},
["Medidor de cacería de presas"] = {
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
["Puño de elementium"] = {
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
["Paquete de Vesto"] = {
1228383,
},
["Bolsa de Om'sto"] = {
1228384,
},
["(WIP) Channel: Ogre, Cosmic Void Hands [DNT]"] = {
1228432,
},
["Marca de poder"] = {
1228450,
1228454,
},
["Vulnerabilidad resonante"] = {
1228458,
},
["Medidor de presas"] = {
1228461,
1231638,
},
["Void Cosmetic - Stage 2"] = {
1228464,
},
["Detonación resonante"] = {
1228465,
},
["Void Cosmetic - Stage 3"] = {
1228469,
},
["Equipar guja"] = {
1228474,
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
["Teletransportador oeste"] = {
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
["Ubicar presa"] = {
1228498,
1228499,
1289356,
},
["Disparo de tormenta titánica"] = {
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
["Teletransportador este"] = {
1228530,
},
["Ping Adarus - Kicked!"] = {
1228731,
},
["Repeatable Event - Dastardly Duos - Mob - Widget - Survival Bonus (on player)"] = {
1228797,
},
["Lince marcado por el Vacío"] = {
1228865,
},
["Madeja de lino brillante"] = {
1228939,
},
["Madeja de lino brillante imbuido"] = {
1228940,
},
["Vendaje de lino brillante"] = {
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
["Sudario de seda de partidario"] = {
1228950,
},
["Yelmo cortesano"] = {
1228951,
},
["Guantes cortesanos"] = {
1228952,
},
["Cinturón cortesano"] = {
1228953,
},
["Muñequeras cortesanas"] = {
1228954,
},
["Togas cortesanas"] = {
1228955,
},
["Pantalones cortesanos"] = {
1228956,
},
["Zapatillas cortesanas"] = {
1228957,
},
["Capa cortesana"] = {
1228958,
},
["Sobrehombros cortesanos"] = {
1228959,
},
["Revestimiento de seda de fuego solar"] = {
1228960,
1230364,
1241711,
1286623,
},
["Revestimiento de tejido arcano"] = {
1228961,
1229511,
1230205,
1283697,
},
["Overol de alquimia de artesano elegante"] = {
1228962,
},
["Gorro de cocinero de artesano elegante"] = {
1228963,
},
["Gorro encantador de artesano elegante"] = {
1228964,
},
["Gorro de pesca de artesano elegante"] = {
1228965,
},
["Gorro de herboristería de artesano elegante"] = {
1228966,
},
["Toga de sastrería de artesano elegante"] = {
1228967,
},
["Delantal de alquimia de lino brillante"] = {
1228968,
},
["Gorro de cocinero de lino brillante de chef"] = {
1228969,
},
["Gorro encantador de lino brillante"] = {
1228970,
},
["Gorro de pesca de lino brillante"] = {
1228971,
},
["Gorro de herboristería de lino brillante"] = {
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
["Hilo de hechizo de tejido arcano"] = {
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
["Mochila de componentes de tejido arcano"] = {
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
["Brazales de tejido arcano"] = {
1228984,
},
["Capa de tejido arcano"] = {
1228985,
},
["Botines de tejido arcano"] = {
1228986,
},
["Fajín de fuego solar"] = {
1228987,
1241503,
1241522,
},
["Cordón de tejido arcano"] = {
1228988,
1241529,
},
["Braciles de tela de Competidor thalassiano"] = {
1228989,
},
["Capa de tela de Competidor thalassiano"] = {
1228990,
},
["Guantes de tela de Competidor thalassiano"] = {
1228991,
},
["Caperuza de tela de Competidor thalassiano"] = {
1228992,
},
["Leotardos de tela de Competidor thalassiano"] = {
1228993,
},
["Fajín de tela de Competidor thalassiano"] = {
1228994,
},
["Hombreras de tela de Competidor thalassiano"] = {
1228995,
},
["Botines de tela de Competidor thalassiano"] = {
1228996,
},
["Túnica de tela de Competidor thalassiano"] = {
1228997,
},
["Cortinas de Lunargenta"] = {
1229000,
},
["Alfombra de Telogrus frondosa"] = {
1229001,
},
["Cojín del salón de Lunargenta lujoso"] = {
1229002,
},
["Cama de Lunargenta de peluche"] = {
1229003,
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
["Rompiendo resguardo"] = {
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
["¡Splat!"] = {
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
["Recoger alfombra redonda renegada"] = {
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
["Ofreciendo daga de ritual"] = {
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
["Teletransportador listo"] = {
1229178,
},
["[DNT] Void Teleport Out"] = {
1229179,
1250252,
},
["Transformación de teletransporte"] = {
1229183,
},
["Conversor de energía etérea"] = {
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
["Gafas teñidas de maná"] = {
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
["Dispositivo curioso"] = {
1229193,
1229194,
1229195,
1229196,
1231109,
1233898,
1233938,
1233948,
},
["Sombrerang"] = {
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
["Matriz de superposición abisal"] = {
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
["Cristal de audioamplificación"] = {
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
["Ping Leona - Q02 - Quest Accept Conversation 2. Ping"] = {
1229231,
},
["Ping Leona - Q02 - Quest Accept Conversation 1. Delay Cover"] = {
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
["Preglutido"] = {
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
["Vendaval etéreo"] = {
1229262,
},
["[DNT] RESET - Points, Public Contribution Trackers"] = {
1229263,
1243538,
},
["Murciélago vil guardasangre"] = {
1229264,
},
["Bendición de abundancia"] = {
1229266,
1229501,
1229681,
1289575,
},
["[DNT] Apply large traveler triggers"] = {
1229267,
},
["Céfiro etéreo"] = {
1229270,
},
["Murciélago vil cazador de sangre"] = {
1229276,
},
["Murciélago vil resucitado"] = {
1229278,
},
["Murciélago vil pesteniza"] = {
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
["Murciélago vil maldito"] = {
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
["Recompensa del Fulgor de la Llama"] = {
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
["En busca de una presa"] = {
1229363,
},
["Olor a presa"] = {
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
["Asistente de un botón"] = {
1229376,
},
["Círculo de luz"] = {
1229377,
1256029,
},
["Pequeñín"] = {
1229381,
},
["Canalizar: Comida aturdidora"] = {
1229386,
},
["Prey Teleport - Zul Aman - Bear Loa Shrine [DNT]"] = {
1229388,
},
["Brann"] = {
1229390,
},
["Estabilización de absorción"] = {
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
["Centro de atención (nivel 2)"] = {
1229422,
},
["Centro de atención (nivel 3)"] = {
1229424,
},
["[DNT] 12.0 Blacksmithing Recipe Spell Template"] = {
1229427,
},
["Enloquecido por vileza"] = {
1229433,
},
["Se hace camino al andar"] = {
1229445,
},
["Se hace camino al andar (nivel 2)"] = {
1229447,
},
["Se hace camino al andar (nivel 3)"] = {
1229448,
},
["Se hace camino al andar (nivel 4)"] = {
1229449,
},
["Invencible (2 veces)"] = {
1229458,
},
["Invencible (3 veces)"] = {
1229459,
},
["Rayo de fragmento de cueva"] = {
1229460,
},
["Travelling Merchant [DNT]"] = {
1229464,
},
["¡Esfuérzate!"] = {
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
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Highest Survival Length"] = {
1229492,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Highest Time in Spotlight"] = {
1229493,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Highest Yards"] = {
1229494,
},
["[DNT] Remix Credit - Turn In Wrapper"] = {
1229495,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Latest - Time in Spotlight"] = {
1229496,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Latest Yards"] = {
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
["Engendración acelerada"] = {
1229502,
1230088,
1230094,
},
["Huevo de araña explosivo"] = {
1229507,
},
["Abundance Buff - Controller"] = {
1229514,
},
["Martillo de herrero de bendición solar"] = {
1229598,
},
["Cuchillo de peletero de bendición solar"] = {
1229599,
},
["Cuchillo para desollar de bendición solar"] = {
1229600,
},
["Piqueta de bendición solar"] = {
1229601,
},
["Hoz de bendición solar"] = {
1229602,
},
["Caja de herramientas de herrero de bendición solar"] = {
1229603,
},
["Juego de herramientas de peletero de bendición solar"] = {
1229604,
},
["Conjunto de agujas de bendición solar"] = {
1229605,
},
["Martillo de herrero thalassiano"] = {
1229606,
},
["Cuchillo de peletero thalassiano"] = {
1229607,
},
["Cuchillo para desollar thalassiano"] = {
1229608,
},
["Piqueta thalassiana"] = {
1229609,
},
["Hoz thalassiana"] = {
1229610,
},
["Caja de herramientas de herrero thalassiano"] = {
1229611,
},
["Juego de herramientas de peletero thalassiano"] = {
1229612,
},
["Conjunto de agujas thalassiano"] = {
1229613,
},
["Hacha pesada forjaprimus"] = {
1229614,
},
["Machacadora forjalba"] = {
1229615,
},
["Maza de guerra forjalba"] = {
1229616,
},
["Nudillos forjaprimus"] = {
1229617,
},
["Sable largo forjalba"] = {
1229618,
},
["Filo forjalba"] = {
1229619,
},
["Cuchillo ritual forjalba"] = {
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
["Espada de Competidor thalassiano"] = {
1229630,
},
["Espada magna de Competidor thalassiano"] = {
1229631,
},
["Ensartador de Competidor thalassiano"] = {
1229632,
},
["Machacador de Competidor thalassiano"] = {
1229633,
},
["Baluarte de Competidor thalassiano"] = {
1229634,
},
["Máxima de Competidor thalassiano"] = {
1229635,
},
["Cuchillo de Competidor thalassiano"] = {
1229636,
},
["Piqueta de Competidor thalassiano"] = {
1229637,
},
["Guardabrazos de placas de Competidor thalassiano"] = {
1229638,
},
["Guardarrenes de placas de Competidor thalassiano"] = {
1229639,
},
["Espaldares de placas de Competidor thalassiano"] = {
1229640,
},
["Yelmo de placas de Competidor thalassiano"] = {
1229641,
},
["Guanteletes de placas de Competidor thalassiano"] = {
1229642,
},
["Escarpes de placas de Competidor thalassiano"] = {
1229643,
},
["Grebas de placas de Competidor thalassiano"] = {
1229644,
},
["Coraza de placas de Competidor thalassiano"] = {
1229645,
},
["Trozadora de errante"] = {
1229646,
},
["Despedida de magíster"] = {
1229647,
},
["Guja de guerra de caballero de sangre"] = {
1229648,
},
["Garra forjaflor"] = {
1229649,
},
["Cuchillo ritual de magíster"] = {
1229650,
},
["Espada de maná de magíster"] = {
1229651,
},
["Piedad de caballero de sangre"] = {
1229652,
},
["Ímpetu de caballero de sangre"] = {
1229653,
},
["Cuchilla de magíster"] = {
1229654,
},
["Gran hacha forjaflor"] = {
1229655,
},
["Ultimátum de rompechizos"] = {
1229656,
},
["Guja de guerra de rompechizos"] = {
1229657,
},
["Sable de rompechizos"] = {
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
["Cubierta de rompechizos"] = {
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
["Ruedas de llamas del Vacío"] = {
1229679,
},
["Asiento de mortecicleta de piel de jabalí"] = {
1229680,
},
["Manubrios de guadaña calavera"] = {
1229682,
},
["[DNT] Debug Out Of Intermission"] = {
1229687,
},
["Cristal del Vacío pulsante"] = {
1229690,
},
["Motor de cuatro cilindros en línea forjado por el Vacío"] = {
1229691,
},
["Sistema de escape de mortecicleta"] = {
1229702,
},
["[DNT] Arena Phase Transition - IN - Active"] = {
1229703,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Latest - ilvl"] = {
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
["Infestación de floraluz"] = {
1229735,
1229943,
1253826,
1254038,
},
["Block [DNT]"] = {
1229740,
},
["Perspicacia de tejido arcano"] = {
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
["Mantenimiento de portal temporal"] = {
1229751,
},
["[DNT] 12.0 Inscription Recipe Spell Template"] = {
1229752,
},
["Equipamiento de canción"] = {
1229755,
},
["Piñón de alma"] = {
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
["Sudariopresto de sempinúcleo"] = {
1229862,
},
["Sombra de sempinúcleo"] = {
1229863,
},
["Reconocimiento de sempinúcleo"] = {
1229864,
},
["Guarda de visión de sempinúcleo"] = {
1229865,
},
["Prendedor de muñecas de sempinúcleo"] = {
1229866,
},
["Ataduras de sempinúcleo"] = {
1229867,
},
["Guardacadenas de sempinúcleo"] = {
1229868,
},
["Equipo pesado de sempinúcleo"] = {
1229869,
},
["Venda de ojo de eterlumo"] = {
1229870,
},
["Ópticas de eterlumo"] = {
1229871,
},
["Sudario de visión de eterlumo"] = {
1229872,
},
["Guardia solar de eterlumo"] = {
1229873,
},
["Puños de seda de eterlumo"] = {
1229874,
},
["Braciles de eterlumo"] = {
1229875,
},
["Pulseras de eterlumo"] = {
1229876,
},
["Guardias de eterlumo"] = {
1229877,
},
["Piesuaves de eterlumo"] = {
1229878,
},
["Corredores de eterlumo"] = {
1229879,
},
["Clanqueadores de eterlumo"] = {
1229880,
},
["Apisonadoras de eterlumo"] = {
1229881,
},
["Gafas de tela quel'dorei"] = {
1229882,
},
["Ópticas de cuero quel'dorei"] = {
1229883,
},
["Sudario de malla quel'dorei"] = {
1229884,
},
["Visor quel'dorei"] = {
1229885,
},
["Puños de seda quel'dorei"] = {
1229886,
},
["Braciles quel'dorei"] = {
1229887,
},
["Pulseras quel'dorei"] = {
1229888,
},
["Guardias quel'dorei"] = {
1229889,
},
["Piesuaves quel'dorei"] = {
1229890,
},
["Corredores quel'dorei"] = {
1229891,
},
["Clanqueadores quel'dorei"] = {
1229892,
},
["Apisonadoras quel'dorei"] = {
1229893,
},
["Faro sin'dorei"] = {
1229894,
},
["Vara de aficionado de errante"] = {
1229895,
},
["Multiherramienta de chatarrero"] = {
1229896,
},
["Casco dorado sin'dorei"] = {
1229897,
},
["Abrazaderas de errante"] = {
1229898,
},
["Mochila de roca de errante"] = {
1229899,
},
["Cortadores de tela de errante"] = {
1229900,
},
["Visor chatarra de chatarrero"] = {
1229901,
},
["Caña de pescador sin'dorei"] = {
1229902,
},
["Multiherramienta de turbochatarrero"] = {
1229903,
},
["Casco de errante"] = {
1229904,
},
["Abrazaderas sin'dorei"] = {
1229905,
},
["Bolsa grande de chatarrero"] = {
1229906,
},
["Pincitas sin'dorei"] = {
1229907,
},
["Gafas de tela de Competidor thalassiano"] = {
1229908,
},
["Ópticas de cuero de Competidor thalassiano"] = {
1229909,
},
["Visor de malla de Competidor thalassiano"] = {
1229910,
},
["Guardia de placas de Competidor thalassiano"] = {
1229911,
},
["Puños de tela de Competidor thalassiano"] = {
1229912,
},
["Braciles de cuero de Competidor thalassiano"] = {
1229913,
},
["Ligas de malla de Competidor thalassiano"] = {
1229914,
},
["Ataduras de placas de Competidor thalassiano"] = {
1229915,
},
["Llavero de la suerte"] = {
1229916,
1246298,
1246299,
},
["M3DDY de bolsillo"] = {
1229917,
},
["Propulsores cinéticos para tobillos"] = {
1229919,
1246302,
1246303,
1246304,
1246305,
1246306,
1246307,
1246308,
},
["5HU5H, cachorro despreocupado"] = {
1229921,
1259648,
},
["B1P, Agostador de Almas"] = {
1229922,
1246309,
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
["P3RR0 GU4RD14N"] = {
1229926,
1259647,
},
["Botón rojo curioso"] = {
1229927,
},
["Generador de agujeros de gusano: Quel'Thalas"] = {
1229928,
},
["Reciclaje"] = {
1229930,
},
["[DNT] 12.0 Engineering Recipe Spell Template"] = {
1229931,
},
["Piesveloces de sempinúcleo"] = {
1229935,
},
["Coserenvolturas de sempinúcleo"] = {
1229936,
},
["Turbocadenas de sempinúcleo"] = {
1229937,
},
["Placas de grasa de sempinúcleo"] = {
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
["Clave de alma"] = {
1230019,
},
["Rodillo de aficionado"] = {
1230020,
},
["Vara mezcladora de alquimista aficionado"] = {
1230021,
},
["Pluma de escriba aficionado"] = {
1230022,
},
["Rodillo sin'dorei"] = {
1230023,
},
["Vara mezcladora de alquimista sin'dorei"] = {
1230024,
},
["Pluma sin'dorei"] = {
1230025,
},
["Tratado thalassiano sobre herrería"] = {
1230026,
},
["Tratado thalassiano sobre minería"] = {
1230027,
},
["Tratado thalassiano sobre herboristería"] = {
1230028,
},
["Tratado thalassiano sobre joyería"] = {
1230029,
},
["Tratado thalassiano sobre encantamiento"] = {
1230030,
},
["Tratado thalassiano sobre peletería"] = {
1230031,
},
["Tratado thalassiano sobre inscripción"] = {
1230032,
},
["Tratado thalassiano sobre sastrería"] = {
1230033,
},
["Tratado thalassiano sobre alquimia"] = {
1230034,
},
["Tratado thalassiano sobre desuello"] = {
1230035,
},
["Tratado thalassiano sobre ingeniería"] = {
1230036,
},
["Misiva thalassiana de la hoja rauda"] = {
1230037,
},
["Misiva thalassiana del incomparable"] = {
1230038,
},
["Misiva thalassiana del armónico"] = {
1230039,
},
["Misiva thalassiana del fuego rápido"] = {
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
["Misiva thalassiana de delicadeza"] = {
1230045,
},
["Misiva thalassiana de velocidad de fabricación"] = {
1230046,
},
["Misiva thalassiana de fabricación múltiple"] = {
1230047,
},
["Misiva thalassiana de inventiva"] = {
1230048,
},
["Misiva thalassiana de ingenio"] = {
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
["Contrato: La tribu Amani"] = {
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
["Batuta de cuidafauna"] = {
1230055,
},
["Muleta de cuidaflora"] = {
1230056,
},
["Farol de guardarraíces"] = {
1230057,
},
["Confianza de cuidafauna"] = {
1230058,
},
["Bastón de pica de Aln'hara"] = {
1230059,
},
["Bastón de Aln'hara"] = {
1230060,
},
["Farol de Aln'hara"] = {
1230061,
},
["Tallo fulminante de Aln'hara"] = {
1230062,
},
["Lámpara de Competidor thalassiano"] = {
1230064,
},
["Bastón de Competidor thalassiano"] = {
1230065,
},
["Pilar de Competidor thalassiano"] = {
1230066,
},
["Emblema de Competidor thalassiano"] = {
1230067,
},
["Insignia de prontitud de Competidor thalassiano"] = {
1230068,
},
["Medallón de Competidor thalassiano"] = {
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
["Sigilo Luna Negra: Sangre"] = {
1230074,
},
["Sigilo Luna Negra: Podredumbre"] = {
1230075,
},
["Sigilo Luna Negra: Caza"] = {
1230076,
},
["Sigilo Luna Negra: Vacío"] = {
1230077,
},
["Transcribir: Vacío"] = {
1230078,
},
["Inscribir: Vacío"] = {
1230079,
},
["Transcribir: Podredumbre"] = {
1230080,
},
["Inscribir: Podredumbre"] = {
1230081,
},
["Transcribir: Caza"] = {
1230082,
},
["Inscribir: Caza"] = {
1230083,
},
["Transcribir: Sangre"] = {
1230084,
},
["Inscribir: Sangre"] = {
1230085,
},
["Lanzar desde el cuaderno restaurado"] = {
1230096,
1240764,
},
["11.1.7 Lorewalking - Elves - Mind Flay"] = {
1230101,
},
["[DNT] Hold Loop High Priority"] = {
1230103,
},
["Ratápida ladrona"] = {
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
["Obtén medición: Más peleador"] = {
1230131,
},
["Invocar anomalía arcana"] = {
1230132,
},
["Obtén medición: Mayor racha de supervivencia"] = {
1230133,
},
["Obtén medición: Mayor tiempo en el centro de atención"] = {
1230134,
},
["Obtén medición: Mayor cantidad de metros recorridos"] = {
1230135,
},
["Obtén medición: Peleador"] = {
1230136,
},
["Obtén medición: Racha de supervivencia actual"] = {
1230138,
},
["Obtén medición: Tiempo en el centro de atención"] = {
1230139,
},
["Obtén medición: Metros recorridos en la última partida"] = {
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
["Racha mortal"] = {
1230153,
1230916,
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
["Aura de guardián de Hilaris"] = {
1230176,
},
["Aura de guardián de Skibbles"] = {
1230177,
},
["Aura de guardián de Kitzy"] = {
1230178,
},
["Invocar a Hilaris"] = {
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
["Invocar Cazador goblin"] = {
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
["Obteniendo información"] = {
1230233,
},
["Transición de fase F2 -> F1B"] = {
1230234,
},
["[DNT] Kill Arena Combatant - Periodic"] = {
1230235,
},
["[Do not use]Soulflare Sacrifice"] = {
1230236,
},
["Sacrificio de fulgor de alma"] = {
1230237,
1230240,
},
["Traslocador de forja de maná"] = {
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
["Alineación de resguardos"] = {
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
["Invocar Evocador dracthyr"] = {
1230260,
},
["[DNT] Torentia Phase Aura"] = {
1230262,
},
["[Do not use]Mega Arcane Transformation"] = {
1230265,
1230369,
},
["Acometida helada"] = {
1230272,
1230273,
},
["Grilletes del alma del observador"] = {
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
["Civiles en fuga"] = {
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
["Peridoto presto"] = {
1230437,
},
["Peridoto letal"] = {
1230439,
},
["Peridoto magistral"] = {
1230440,
},
["Peridoto versátil"] = {
1230441,
},
["Peridoto presto perfecto"] = {
1230442,
},
["Peridoto letal perfecto"] = {
1230443,
},
["Peridoto magistral perfecto"] = {
1230444,
},
["Peridoto versátil perfecto"] = {
1230445,
},
["Lapis presto"] = {
1230446,
},
["Lapis letal"] = {
1230447,
},
["Lapis magistral"] = {
1230448,
},
["Lapis versátil"] = {
1230449,
},
["Lapis presto perfecto"] = {
1230450,
},
["Lapis letal perfecto"] = {
1230451,
},
["Lapis magistral perfecto"] = {
1230452,
},
["Lapis versátil perfecto"] = {
1230453,
},
["Amatista presta"] = {
1230454,
},
["Amatista letal"] = {
1230455,
},
["Amatista magistral"] = {
1230456,
},
["Amatista versátil"] = {
1230457,
},
["Amatista presta perfecta"] = {
1230458,
},
["Amatista letal perfecta"] = {
1230459,
},
["Amatista magistral perfecta"] = {
1230460,
},
["Amatista versátil perfecta"] = {
1230461,
},
["Granate presto"] = {
1230462,
},
["Granate letal"] = {
1230463,
},
["Granate magistral"] = {
1230464,
},
["Granate versátil"] = {
1230465,
},
["Granate presto perfecto"] = {
1230466,
},
["Granate letal perfecto"] = {
1230467,
},
["Granate magistral perfecto"] = {
1230468,
},
["Granate versátil perfecto"] = {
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
["Vial de reloj solar"] = {
1230476,
},
["Iris de enfoque prismático"] = {
1230477,
1251906,
1252383,
1252389,
1252411,
},
["Bandolera de gemas de estabilización"] = {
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
["Prisma de lapislázuli amani"] = {
1230482,
},
["Prisma de amatista tenebrosa"] = {
1230483,
},
["Prisma de granate sanguíneo"] = {
1230484,
},
["Sortija de obra maestra sin'dorei"] = {
1230485,
},
["Amuleto de obra maestra sin'dorei"] = {
1230486,
},
["Sello de bendiciones azerothianas"] = {
1230487,
1251902,
},
["Torques de fénix thalassiano"] = {
1230488,
1251815,
},
["Sortija de cobre resplandeciente"] = {
1230489,
},
["Talismán nocturno"] = {
1230490,
},
["Fragmento de enfoque de Lunargenta"] = {
1230491,
},
["Lupas de Lunargenta"] = {
1230492,
},
["Enfocador de fuente fantástico"] = {
1230493,
},
["Bifocales de biógrafo audaz"] = {
1230494,
},
["Cristal de encantador sin'dorei"] = {
1230495,
},
["Lupas de joyero sin'dorei"] = {
1230496,
},
["Lupa para diestros mejorada"] = {
1230497,
},
["Gafas de escriba sin'dorei"] = {
1230498,
},
["Cáliz del monologuista"] = {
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
["Heliotropo duradero"] = {
1230502,
},
["Arganeo de Competidor thalassiano"] = {
1230503,
},
["Amuleto de Competidor thalassiano"] = {
1230504,
},
["[DNT] Pseudopod Eject"] = {
1230508,
},
["Sacrificio de maná"] = {
1230513,
1230529,
},
["11.1.5 Repeatable Event - Dastardly Duos - Tracking - Boss Defeated - Glubtok"] = {
1230514,
},
["11.1.5 Repeatable Event - Dastardly Duos - Tracking - Boss Defeated - Walden"] = {
1230516,
},
["11.1.5 Repeatable Event - Dastardly Duos - Tracking - Boss Defeated - Silverlaine"] = {
1230518,
},
["11.1.5 Repeatable Event - Dastardly Duos - Tracking - Boss Defeated - Gargolmar"] = {
1230519,
},
["11.1.5 Repeatable Event - Dastardly Duos - Tracking - Boss Defeated - Thespia"] = {
1230520,
},
["11.1.5 Repeatable Event - Dastardly Duos - Tracking - Boss Defeated - Steamrigger"] = {
1230521,
},
["11.1.5 Repeatable Event - Dastardly Duos - Tracking - Boss Defeated - Foe Reaper"] = {
1230522,
},
["11.1.5 Repeatable Event - Dastardly Duos - Tracking - Boss Defeated - Chrono-Lord"] = {
1230523,
},
["11.1.5 Repeatable Event - Dastardly Duos - Tracking - Boss Defeated - Broggok"] = {
1230524,
},
["11.1.5 Repeatable Event - Dastardly Duos - Tracking - Boss Defeated - Rattlegore"] = {
1230525,
},
["Increment Quest Objective (DNT)"] = {
1230528,
},
["Rommath Anim [DNT]"] = {
1230540,
},
["Contra la Horda Oscura"] = {
1230541,
1230542,
},
["Tomar proyector"] = {
1230543,
},
["Cobertura de esporas"] = {
1230544,
},
["[DNT] Fungal Feast"] = {
1230546,
},
["[DNT] Void Gate Destroyed"] = {
1230547,
},
["Niblet"] = {
1230550,
1230555,
},
["Carne del Vacío"] = {
1230553,
1230556,
},
["Salchicha \"difícil de pasar\""] = {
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
["Tiempos de la carrera: Ultravelocidad del Oasis"] = {
1230599,
},
["Núcleo etéreo"] = {
1230600,
1230648,
},
["Portal Set [DNT]"] = {
1230602,
},
["Libro en boca de perro"] = {
1230607,
},
["Guantelete aturdidor"] = {
1230608,
},
["Assign Portal World States [DNT]"] = {
1230618,
},
["Nulobomba - Anulación"] = {
1230622,
1230627,
},
["Tracking Aura - Cooking [DNT]"] = {
1230629,
1240295,
},
["Infección inusual"] = {
1230631,
},
["[DNT] Frayed Thread Acquired Aura"] = {
1230644,
},
["Paquete de emblemas etéreos rúnicos"] = {
1230660,
},
["Cartera de emblemas etéreos tallados"] = {
1230662,
1245639,
},
["Bolsa de emblemas etéreos deteriorados"] = {
1230663,
},
["Conjunto glorioso de emblemas etéreos dorados"] = {
1230665,
},
["Paquete de celebración de emblemas etéreos rúnicos"] = {
1230667,
},
["Cartera triunfante de emblemas etéreos tallados"] = {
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
["Fe recta"] = {
1230685,
},
["Regresemos"] = {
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
["Aplastamiento cósmico"] = {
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
["Distribuir montones de panfletos"] = {
1230718,
},
["Lingote de cobre refulgente"] = {
1230761,
},
["Aleación crepuscular"] = {
1230762,
},
["Aleación de plata fina"] = {
1230763,
},
["Martillo de reparación de maestro thalassiano"] = {
1230765,
},
["Pies veloces del Frontal"] = {
1230766,
1237361,
1237362,
},
["Palizada del caballero comandante"] = {
1230767,
1237608,
1239399,
},
["Anzuelo del Frontal"] = {
1230768,
1237874,
1237882,
1250528,
1250529,
},
["Martillo de herrero forjado con sol"] = {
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
["[DNT] Lothraxion Fire Fists"] = {
1230803,
},
["Camberon explica su caldero"] = {
1230805,
},
["Armamentos sagrados"] = {
1230810,
1230813,
1289728,
1289890,
1289892,
},
["Extracto entrópico"] = {
1230854,
},
["Flora compuesta"] = {
1230855,
1248781,
},
["Sinergista maravilloso"] = {
1230856,
},
["Caldero para pociones de vacioluz"] = {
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
["Jarabe de abandono desenfrenado"] = {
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
["Extracto amani"] = {
1230864,
1263074,
},
["Poción de maná fundiluz"] = {
1230865,
1236648,
1244942,
},
["Poción de salud de Lunargenta"] = {
1230866,
1234768,
},
["Tintura sumida en el Vacío"] = {
1230867,
1248839,
},
["Suero revitalizante"] = {
1230868,
},
["Potencial de luz"] = {
1230869,
1243219,
},
["Ampolla de delicadeza haranir"] = {
1230870,
1236767,
},
["Ampolla de ingenio haranir"] = {
1230872,
1239755,
1248848,
},
["Ampolla de percepción haranir"] = {
1230873,
1236763,
1248849,
},
["Caldero para frascos sin'dorei"] = {
1230874,
},
["Frasco de resistencia thalassiana"] = {
1230875,
1235057,
},
["Frasco de los Magísteres"] = {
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
["Frasco thalassiano sañoso de honor"] = {
1230883,
1239355,
},
["Piedra de alquimista de magíster"] = {
1230885,
1280591,
},
["Tónico de esclarecimiento"] = {
1230886,
},
["Transmutar: Mota de magia salvaje"] = {
1230887,
},
["Transmutar: Mota de Vacío puro"] = {
1230888,
},
["Transmutar: Mota de energía primigenia"] = {
1230889,
},
["Transmutar: Mota de luz"] = {
1230890,
},
["Caja de rocas"] = {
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
["Llama sagrada de Lothraxion"] = {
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
["Ingresar GM3"] = {
1230920,
},
["Nova de éter"] = {
1230921,
1233699,
1233700,
1233701,
},
["Detonación del nexo"] = {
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
["Estado \"En curso\""] = {
1230928,
},
["Onda de éter"] = {
1230929,
},
["Explosión del nexo"] = {
1230932,
},
["Fortaleza domanaar"] = {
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
["Recoger barril de Elodor"] = {
1230952,
},
["Recoger cajón argusiano"] = {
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
["Recoger alfombra rectangular de Lordaeron"] = {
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
["Recoger brasero con pinchos renegado"] = {
1230976,
},
["Recoger brasero con pinchos renegado grande"] = {
1230977,
},
["Instalando motor"] = {
1230981,
},
["Instalando escape"] = {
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
["Instalando manubrios"] = {
1230986,
},
["Aprender hechizo: Mortecicleta de pirovacío"] = {
1230987,
1231019,
},
["Manifestación genérica"] = {
1230993,
1230994,
1230995,
},
["Invocar manifestación arcana"] = {
1231006,
1231007,
1231008,
},
["Aluvión astral"] = {
1231009,
1236207,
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
["Explosión de motor del Vacío"] = {
1231033,
},
["Tracking Aura - Gathering [DNT]"] = {
1231034,
1240296,
},
["Modificar escala 105-130%"] = {
1231038,
},
["[DNT] Phase Rampager"] = {
1231039,
},
["¿Mover?"] = {
1231041,
},
["¡Armas!"] = {
1231042,
},
["Ofrecer juguete hecho a mano"] = {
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
["Voltereta de cola"] = {
1231061,
},
["Comienzo abundante"] = {
1231062,
},
["Etiquetado para extracción"] = {
1231063,
},
["¡Vuelve a la pelea!"] = {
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
["Cebo de devoraestrellas enrollado"] = {
1231090,
},
["HOUSING WOODCUTTER ANIM TEST - ZGS"] = {
1231096,
},
["Rasgadura cósmica"] = {
1231097,
},
["Batería k'areshi descargada"] = {
1231099,
1231104,
1231107,
},
["Hambre del rey"] = {
1231101,
1231142,
1231150,
},
["Zarpaveloz"] = {
1231110,
},
["Ayuda curiosa"] = {
1231115,
},
["Invocar ejército"] = {
1231116,
},
["Vida curiosa"] = {
1231117,
},
["Potenciación curiosa"] = {
1231118,
},
["[DNT] Interact Buffer"] = {
1231125,
},
["Prospección de Midnight"] = {
1231127,
},
["Ligar almas"] = {
1231130,
},
["Pulverización de Midnight"] = {
1231132,
},
["Aliento nulo"] = {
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
["Lanzador de sangre negra"] = {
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
["¡Pulsar el botón!"] = {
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
["Invocando visor del Vacío"] = {
1231300,
},
["Asesino de la Guardia de las Sombras"] = {
1231307,
},
["Equipar arma desatada"] = {
1231308,
1231354,
},
["Yugo del viento"] = {
1231318,
1231319,
},
["Pull Down Statue Creature Effect [DNT]"] = {
1231325,
},
["Ima Bird"] = {
1231331,
},
["Reunir a la manada"] = {
1231333,
1241599,
},
["Reliquia de poder"] = {
1231340,
1232265,
},
["Pulso de las sombras"] = {
1231341,
},
["Invocar reliquia"] = {
1231344,
1231345,
},
["Locura ancestral"] = {
1231346,
1304485,
},
["[DNT] Node and Wires Visibility"] = {
1231348,
},
["Atracón de maná"] = {
1231352,
1231363,
},
["Cámara S.E.L.F.I.E. apropiada"] = {
1231357,
},
["Festín de maná"] = {
1231360,
1231361,
1242628,
1242629,
1244644,
},
["Follow Periodic"] = {
1231364,
},
["Dar señal a Kuri"] = {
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
["Copiar forma humanoide"] = {
1231374,
},
["Ir a la consola"] = {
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
["Estallido de seda"] = {
1231403,
},
["[DNT] 11.2 - Karesh - Eco Dome - Sound Squisher"] = {
1231410,
},
["Vacío turbulento"] = {
1231412,
},
["Mina terrestre desechada"] = {
1231413,
},
["[DNT] Gomphusta Decay"] = {
1231415,
},
["Devoción abrasadora"] = {
1231437,
},
["Desecho de explosivos"] = {
1231440,
1231627,
},
["Sin escabullirse"] = {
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
["Obtener cabeza de Zarat"] = {
1231454,
},
["Soplo del Vacío"] = {
1231468,
1231470,
1241864,
1241880,
1242353,
1242376,
1242814,
1242816,
1242819,
1242820,
1242821,
1243775,
1243850,
1243853,
1256762,
1256855,
1257607,
1257629,
1259921,
1259923,
1283430,
1286266,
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
["Explosión por sobrealimentación"] = {
1231494,
},
["Cancel Scry Highlight [DNT]"] = {
1231495,
},
["Sobrealimentado"] = {
1231497,
},
["Electrocutador de electrocutador"] = {
1231499,
1238945,
},
["Cólera vengadora"] = {
1231506,
},
["[DNT] Dummy Ping - Entered Trigger"] = {
1231522,
},
["Recoger silla acolchada elegante"] = {
1231527,
},
["Recoger apoyapiés acolchado elegante"] = {
1231528,
},
["[DNT] [AUTOGEN] Add Decor 986 To Storage"] = {
1231529,
},
["Recoger cómoda de madera elegante"] = {
1231531,
},
["Recoger rinconera pequeña elegante"] = {
1231532,
},
["Recoger expositor de armas ornamentado"] = {
1231533,
},
["Recoger barril élfico elegante"] = {
1231534,
},
["[DNT] [AUTOGEN] Add Decor 991 To Storage"] = {
1231535,
},
["Recoger cajón de madera élfico abierto"] = {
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
["Encender consola"] = {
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
["Cancel Tether [DNT]"] = {
1231619,
},
["Esporado"] = {
1231626,
},
["¡Contemplen!"] = {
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
["Bomba pateable"] = {
1231631,
1231749,
},
["[DNT] Maintain Scry Highlight Aura"] = {
1231640,
},
["Arenas inquietas"] = {
1231664,
},
["Jardín de arena miniatura reshi"] = {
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
["Estallido de hiperluz"] = {
1231674,
},
["[DNT] Hammer Throw"] = {
1231684,
},
["Recuperación calculada"] = {
1231690,
},
["Prey Teleport - Eversong - Suncrown [DNT]"] = {
1231693,
},
["Extinguir las estrellas"] = {
1231716,
1231717,
1232391,
},
["Activate Manaforge 01"] = {
1231718,
},
["Invocar recolector"] = {
1231719,
1231720,
1254321,
},
["Consola de activación de recolector"] = {
1231721,
1231722,
1231723,
},
["Energización de jefe"] = {
1231724,
1254022,
},
["Defeated Aura"] = {
1231725,
},
["[DNT] Maella Backflip"] = {
1231727,
},
["Conjunto: Sobrevestes de hablarrunas"] = {
1231729,
},
["Conjunto: Envolturas natormento"] = {
1231730,
},
["Conjunto: Esclavinas de cazador de la Legión"] = {
1231731,
},
["Conjunto: Capas del combatiente perdido"] = {
1231732,
},
["Conjunto: Capas del gladiador perdido"] = {
1231733,
},
["Conjunto: Sudarios de Azj'Aqir"] = {
1231734,
},
["Conjunto: Mantones de pelaje druídico"] = {
1231735,
},
["Conjunto: Sudarios de los mortavermis perdidos"] = {
1231736,
},
["Conjunto: Capas del luchador vil"] = {
1231737,
},
["Conjunto: Capas del gladiador piel de hierro"] = {
1231738,
},
["Conjunto: Capas de conocimiento sedoso"] = {
1231739,
},
["Conjunto: Capas de la seda más delicada de Dalaran"] = {
1231740,
},
["Conjunto: Mantones de noche devoradora"] = {
1231741,
},
["Conjunto: Mantones de galas de eredar"] = {
1231742,
},
["Conjunto: Capas de aterrademonios argusianas"] = {
1231743,
},
["Conjunto: Capas del guardia antoriano"] = {
1231744,
},
["Conjunto: Esclavinas de batalla eredar"] = {
1231745,
},
["Conjunto: Capas de las montañas verdes"] = {
1231746,
},
["Probando"] = {
1231747,
1266884,
},
["[DNT] Anims: AdvFly Replacements to Fly"] = {
1231756,
},
["La madre de todos los bums"] = {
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
["Repeatable Event - Dastardly Duos - Achievement Created enough tombstones"] = {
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
["[DNT] Ping Stalker Clone - Objective"] = {
1231800,
},
["Prontitud oscura"] = {
1231804,
},
["Luz del redentor"] = {
1231808,
},
["Sin control"] = {
1231811,
},
["Vehicle Destroyed- Teleport"] = {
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
["Llamar a los malvados"] = {
1231828,
},
["Llamar a los malvados 2"] = {
1231829,
},
["[DNT] Lamplighter's Torch"] = {
1231830,
},
["Llamar a los malvados 3"] = {
1231831,
},
["Colocando celda de maná"] = {
1231846,
},
["Mirada devoradora"] = {
1231847,
},
["[DNT] Hold Chest"] = {
1231848,
},
["Corte fantasmal"] = {
1231849,
},
["Piedra angular fragmentada"] = {
1231856,
},
["Ping Ethereal Game Object [DNT]"] = {
1231861,
},
["Armonizando romperresguardos"] = {
1231862,
1231864,
},
["Maldición petrificante"] = {
1231867,
},
["Absorb Test"] = {
1231870,
},
["Embate de ola de choque"] = {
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
["Volver al futuro"] = {
1231881,
},
["[DNT] Cave Condition"] = {
1231889,
},
["Recoger alfombra de salón de Ventormenta"] = {
1231895,
},
["Empalamiento de nucleochispa"] = {
1231915,
1231917,
1231919,
1231923,
1257112,
1257113,
1257114,
1257115,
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
["Pulverizador de Vacío"] = {
1231935,
1239677,
1278983,
},
["Arsenal: Conjunto de armas de guardia de Ventormenta para niños"] = {
1231936,
},
["Arsenal: Conjunto de armas de guardia de Orgrimmar para niños"] = {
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
["Cambio de barrera"] = {
1231949,
},
["Armonizar vendas"] = {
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
["Robot de Hilaris"] = {
1231965,
},
["Foto del taladro cohete de Hilaris"] = {
1231966,
},
["Telaraña lanzada por Hilaris"] = {
1231967,
},
["Portapapeles de seguridad"] = {
1231968,
1263159,
},
["¡Envolviendo la comida!"] = {
1231970,
},
["Tejido de seda nerubiano"] = {
1231971,
},
["Complete Wonderous Weave Puzzle [DNT]"] = {
1231972,
},
["Eliminar aura de guardián de Destien"] = {
1231974,
},
["Eliminar aura de guardián de Hilaris"] = {
1231975,
},
["Eliminar Aura de guardián de Kitzy"] = {
1231976,
1234241,
},
["Cúmulo de arcanocristal versátil"] = {
1231978,
},
["Mareas vivas de Azshara"] = {
1231979,
1231980,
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
["Sleep While Sitting Chair"] = {
1231996,
},
["Xy'bucha desatada"] = {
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
["Puños serrados"] = {
1232012,
},
["[DNT] Water Pool"] = {
1232016,
},
["Cinta favorita de Chowdar"] = {
1232024,
},
["Afijo de Presa: ¡A pie!"] = {
1232035,
},
["[DNT] Astre Void Transform"] = {
1232042,
},
["Pergamino en boca de gato"] = {
1232061,
},
["Ropajes antiborrasca"] = {
1232072,
},
["Ropajes antiniebla"] = {
1232075,
},
["Ropajes de día lluvioso"] = {
1232081,
},
["Ropajes impermeables"] = {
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
["Crimen contra la moda"] = {
1232110,
},
["Escala la Aguja"] = {
1232123,
1232124,
1232174,
},
["Metralla del nexo"] = {
1232130,
},
["Combat Phase Aura [DNT]"] = {
1232131,
},
["Lanzamiento infalible"] = {
1232147,
},
["Vinculación con la tormenta"] = {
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
["Despertando manifestaciones"] = {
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
["Eco de paso pesado"] = {
1232223,
},
["[DNT] Bubble Attack Target Finder"] = {
1232224,
},
["[DNT] Bubble Attack Periodic Aura"] = {
1232226,
},
["Importación Umbramercado"] = {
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
["Importaciones Umbramercado"] = {
1232231,
1232652,
1232659,
1232665,
},
["[DNT] Override Aura - Bear"] = {
1232233,
},
["Té para beber"] = {
1232236,
1232264,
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
["Robo de vida sanadora"] = {
1232290,
1232298,
},
["[DNT] Repeatable Event - Dastardly Duos - Push Key"] = {
1232292,
},
["Fuego aliado"] = {
1232294,
},
["[DNT] Summon Arator"] = {
1232296,
1232297,
1232347,
},
["Juega bien, juega justo"] = {
1232299,
1234016,
},
["Combat Anim [DNT]"] = {
1232304,
},
["Enviar a lista clave"] = {
1232314,
},
["Manto nulo"] = {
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
["Eliminar energía de recolector"] = {
1232342,
},
["Chirrido del Vacío"] = {
1232343,
1232348,
1232359,
},
["Dracohalcón de Lady Liadrin"] = {
1232344,
},
["Mancillar"] = {
1232346,
1234559,
1234689,
1234698,
},
["[DNT] Cancell All"] = {
1232350,
},
["Aparición de un pícaro"] = {
1232357,
},
["Vacío sofocante"] = {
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
["Conjunto: Equipo deportivo de medianoche"] = {
1232362,
},
["Lounge + Wine [DNT]"] = {
1232363,
},
["Lounge + Wine (Blended) [DNT]"] = {
1232365,
},
["Conjunto: Equipo deportivo azur"] = {
1232368,
},
["Conjunto: Equipo deportivo sepia"] = {
1232370,
},
["Conjunto: Equipo deportivo grasoso"] = {
1232371,
},
["Conjunto: Equipo deportivo nuboso"] = {
1232372,
},
["Conjunto: Equipo deportivo profundo"] = {
1232373,
},
["Conjunto: Equipo deportivo camuflado"] = {
1232374,
},
["Conjunto: Equipo deportivo terracota"] = {
1232375,
},
["Mortero de terror"] = {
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
["Cúmulo de arcanocristal crítico"] = {
1232416,
},
["[DNT] Umbric Create Portal"] = {
1232417,
},
["Cúmulo de arcanocristal letal"] = {
1232418,
},
["Cúmulo de arcanocristal maestro"] = {
1232419,
},
["Fragmento hambriento de maná ancestral"] = {
1232420,
},
["Cristal ley energizado"] = {
1232421,
},
["Floración del Sueño Esmeralda"] = {
1232422,
},
["Gema de maná del Kirin Tor"] = {
1232423,
},
["Argunita bendecida"] = {
1232424,
},
["Fragmento de arcanocristal fortificado"] = {
1232425,
},
["Fragmento de arcanocristal poderoso"] = {
1232426,
},
["Transposición temporal"] = {
1232427,
1236723,
},
["Push Action Set to Guard"] = {
1232428,
},
["[PH] Placeholder"] = {
1232430,
},
["[DNT] Torentia Death Cosmetic"] = {
1232431,
},
["Agotamiento por la batalla"] = {
1232434,
},
["Depositar recursos"] = {
1232437,
1235665,
1240498,
1240499,
},
["Conjunto: Equipo deportivo colorido"] = {
1232439,
},
["Conjunto: Equipo deportivo desgastado"] = {
1232440,
},
["Conjunto: Equipo deportivo zanahoria"] = {
1232441,
},
["Deposit Resources [DNT]"] = {
1232442,
1235666,
1240497,
1240500,
},
["Conjunto: Equipo deportivo rosado"] = {
1232443,
},
["Conjunto: Equipo deportivo ciruela"] = {
1232444,
},
["Conjunto: Equipo deportivo carmesí"] = {
1232445,
},
["Conjunto: Equipo deportivo violeta"] = {
1232446,
},
["Conjunto: Equipo deportivo acuático"] = {
1232447,
},
["Conjunto: Equipo deportivo nevado"] = {
1232448,
},
["Conjunto: Equipo deportivo soleado"] = {
1232449,
},
["Aparición de una gaviota de cala"] = {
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
["Yugo de vacuidad"] = {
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
["Desactivar forja de maná"] = {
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
["Desdeñoso"] = {
1232506,
},
["Desdeño"] = {
1232507,
},
["[DNT] Cancel Q07 Spells"] = {
1232511,
},
["Brewgarden - Cooking aura - Pretzels [DNT]"] = {
1232512,
},
["Recolector arcano"] = {
1232518,
},
["[DNT] Summon Lothraxion"] = {
1232523,
1232530,
},
["[DNT] Lorewalker Cho Reading"] = {
1232526,
},
["Indicar a Arator que apoye a los elfos del Vacío"] = {
1232531,
},
["Colocar globo aerostático del festival"] = {
1232532,
1232535,
},
["Indicar a Arator que DEJE de apoyar a los elfos del Vacío"] = {
1232537,
},
["Consola"] = {
1232540,
},
["Poder irradiante"] = {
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
["Activador de rechazo"] = {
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
["Pilares de luz"] = {
1232616,
},
["Pilar de luces"] = {
1232617,
},
["Sufrimiento doble"] = {
1232618,
},
["Fundido"] = {
1232630,
1239191,
},
["Wierd summon test thing [DNT]"] = {
1232631,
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
["Esquife del mar azur"] = {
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
["Desvío de Luz"] = {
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
["Globo aerostático del festival"] = {
1232700,
1232729,
},
["Égida arcana"] = {
1232707,
1232711,
1232720,
1234422,
1234423,
1234424,
1234425,
1234426,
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
["Seda viviente de Tel'arión"] = {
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
["Portavoz de lo salvaje"] = {
1232739,
},
["12.0 Z4 - Bladeburrows - Void Touched Creature (DAS)"] = {
1232746,
},
["[DNT] [AUTOGEN] Add Decor 1080 To Storage"] = {
1232747,
},
["Ethereal Barrel Carry"] = {
1232748,
1246884,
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
["Llamado siniestro de la estirpe"] = {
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
["Orden del Rey del Nexo"] = {
1232776,
},
["Ocultando aliados"] = {
1232777,
},
["Llamado umbrío"] = {
1232778,
1232779,
1232780,
1232787,
1232789,
1232790,
},
["Picadura oscura"] = {
1232781,
1244874,
1244879,
1244902,
},
["Vacuidad llameante"] = {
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
["[DNT] Meditation Orb"] = {
1232786,
},
["[DNT] Meditation Missile"] = {
1232788,
},
["Sobrecarga de infusión"] = {
1232792,
},
["[IGC] La caída"] = {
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
["Portal de Obliterum"] = {
1232812,
1232813,
},
["[DNT]Flaming Wreckage"] = {
1232821,
},
["Arma artefacto \"prestada\""] = {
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
["Cortavendas"] = {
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
["Precisión inigualable"] = {
1232955,
},
["[DNT] Quest Cancelled"] = {
1232956,
},
["Purificación de tropa"] = {
1232960,
1232961,
},
["Escudo de Montepuño"] = {
1232962,
},
["Imagen fásica"] = {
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
["Contaminación de oleadas del Vacío"] = {
1233030,
},
["Phase Transition P2 -> P3"] = {
1233072,
1258965,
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
["Montar cuervo"] = {
1233082,
},
["[DNT] I'm Busy (Moving Cancels)"] = {
1233090,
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
["Fase final de desactivación de forja de maná"] = {
1233102,
},
["[DNT] Ping Alleria Gossip 1"] = {
1233106,
},
["Haz del Vacío"] = {
1233108,
1233156,
1233157,
1233158,
1233173,
1233174,
1233204,
1233207,
1277826,
1284672,
1299686,
1300138,
1300156,
},
["Relámpago purgador"] = {
1233110,
},
["11.2 Delves - Fungarians01 - V04 - Pickup and Carry Object: Summon (Hufton)"] = {
1233114,
},
["Llevando tuercas y tornillos"] = {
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
["Tanque raizatado"] = {
1233133,
},
["Incensario humosol"] = {
1233135,
},
["Piedra de falla"] = {
1233136,
},
["Agentes de preservación haranir"] = {
1233137,
},
["Fuente de torre de Lunargenta"] = {
1233138,
},
["[DNT] Void Debuff"] = {
1233140,
},
["Grímpola de leyenda astral"] = {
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
["Sobrevuelo fásico"] = {
1233167,
},
["[DNT] Pull Fighters Visual and Ping"] = {
1233172,
},
["[DNT] Decimus Yanked"] = {
1233176,
},
["Restricciones sagradas"] = {
1233178,
1233269,
},
["Ira tempestuosa"] = {
1233179,
1233181,
1233196,
1242225,
1310784,
},
["[DNT] Show Torentia Attention Widget"] = {
1233183,
},
["Suspensión del Resguardo de amortiguación"] = {
1233189,
},
["Resguardo de amortiguación"] = {
1233190,
1233193,
},
["11.2 Ka'resh - Quest \"Stealing What is Ours\" - Packed Blue Berry (MDE)"] = {
1233192,
},
["Ira persistente"] = {
1233194,
},
["[DNT] Send Event - 12.0 Z4 - Local 01 - Q2Q3 Accepted (DAS)"] = {
1233200,
},
["Sinergia sintetizadora"] = {
1233201,
1233203,
1233205,
1233206,
},
["Invocar a Azulón"] = {
1233210,
1233211,
},
["Atuendo común"] = {
1233212,
},
["Atuendo inusual"] = {
1233213,
},
["Bruja común"] = {
1233215,
},
["Ocultista raro"] = {
1233216,
},
["Bruja inusual"] = {
1233217,
},
["Ocultista épico"] = {
1233219,
},
["Ocultista legendario"] = {
1233221,
},
["Runa de Devastación crepuscular superior"] = {
1233223,
},
["Destripador raro"] = {
1233228,
},
["Destripador inusual"] = {
1233229,
},
["Destripador legendario"] = {
1233234,
},
["Destripador épico"] = {
1233235,
},
["Destripador común"] = {
1233236,
},
["Amortiguado"] = {
1233239,
},
["Invocar importación en fuga"] = {
1233240,
1233241,
1233244,
1233245,
},
["Un druida elfo de la noche aparece"] = {
1233242,
},
["[DNT] Send Event - 12.0 Z4 - Local 01 - Q4Q5 Accepted (DAS)"] = {
1233246,
},
["[DNT] Claim Mantle Cosmetic Explosion"] = {
1233251,
},
["Un paladín elfo de sangre aparece"] = {
1233252,
},
["[DNT] Reveal Decimus with Alleria"] = {
1233254,
},
["Explosión calcinante"] = {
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
["Arremetida explosiva"] = {
1233259,
},
["Activate Manaforge 02"] = {
1233260,
},
["Dispositivo de Información Segura, Contenida y Organizada"] = {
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
["Disco de crecimiento"] = {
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
["Desgarrar vendas"] = {
1233352,
},
["Anulación de Eclipse lunar"] = {
1233353,
},
["Runa del Vacío resonante inferior"] = {
1233355,
},
["[DNT] Name and Weapon Override: Seething Ultradon"] = {
1233356,
},
["Cerveza curativa"] = {
1233357,
},
["Encendedor alcoholizado"] = {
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
["Runa de Estrellas infinitas inferiores"] = {
1233375,
},
["Arcanonúcleo erradicador"] = {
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
["Suerte"] = {
1233389,
1233573,
1296680,
},
["Runa de la extremidad retorcida inferior"] = {
1233392,
},
["Runa de Ritual del Vacío inferior"] = {
1233394,
},
["Chillido de locura"] = {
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
["Con un ratón"] = {
1233446,
1233449,
1234003,
},
["Esencia arcana"] = {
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
["Desgarrar y cortar"] = {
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
["Corazón oscuro"] = {
1233494,
1233498,
1233503,
1234332,
1234339,
1234340,
1234341,
1234342,
1234439,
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
["K'arroc lavanda"] = {
1233518,
},
["[DNT] Cosmetic Relic Aura"] = {
1233522,
},
["[DNT] Relic Channel"] = {
1233524,
},
["Esencia corruptora"] = {
1233526,
1241520,
1242262,
1242264,
1261531,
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
["El Hielahuesos"] = {
1233542,
},
["Invocar alfombra de historias"] = {
1233544,
},
["Trepador del Vacío rubí"] = {
1233546,
},
["Trepador del Vacío acídico"] = {
1233547,
},
["Quitar alfombra de historias"] = {
1233548,
},
["Prisma abisal implacable"] = {
1233553,
1233556,
1239674,
},
["Robar suministros"] = {
1233555,
},
["Densidad"] = {
1233557,
},
["Azulón"] = {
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
["Procesamiento de madera"] = {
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
["Flecha de golpeargento"] = {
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
["Audiencia de historias"] = {
1233604,
},
["Crear zona de historias"] = {
1233611,
},
["Comerciar bayas"] = {
1233612,
},
["Protección de Xe'ra"] = {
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
["Aparición de madera"] = {
1233635,
1233638,
},
["Teletransporte a casa"] = {
1233637,
},
["Sopa de champiñón sabrosa"] = {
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
["Atuendo legendario"] = {
1233686,
},
["Atuendo raro"] = {
1233687,
},
["[DNT] Collector Channel"] = {
1233688,
},
["Residuo de plata"] = {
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
["Eterdisco de Naran"] = {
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
["Ojo atento de Nadia"] = {
1233779,
},
["Wall Visual Stalker 6 Beam"] = {
1233780,
},
["Indica a Nadia que te sane"] = {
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
["Restos del Vacío"] = {
1233825,
1242553,
},
["Caminata de falla"] = {
1233833,
1233843,
1248003,
1248004,
},
["[DNT] Override Name: Ravenous Predator"] = {
1233836,
},
["Void Beam to Ward Focus [DNT]"] = {
1233845,
},
["11.2 Delves - Fungarians01 - V04 - Scenario: Set Step (Hufton)"] = {
1233856,
},
["Distorsionar mente"] = {
1233857,
1233862,
},
["[DNT] Burning Spectator"] = {
1233858,
},
["[DNT] Summon Legion Portal"] = {
1233859,
},
["Corona nula"] = {
1233865,
1233867,
1233887,
1238183,
1242567,
},
["Indicar a Nadia que use Caída lenta"] = {
1233874,
},
["Wind Visual"] = {
1233875,
},
["12.0 Max Campagn - Ch 1 - Q07 - COSMETIC - Void Ambiance"] = {
1233879,
},
["Indica a Nadia el punto final junto a Alleria"] = {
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
["Surcar"] = {
1233916,
},
["[DNT] Remix Artifact Weapon"] = {
1233922,
1250213,
},
["Cascada carmesí de Lana'thel"] = {
1233925,
},
["El Vacío enfurecido"] = {
1233929,
},
["Vacío enfurecido"] = {
1233931,
1233941,
},
["Del futuro"] = {
1233932,
},
["Marcar elfo del Vacío libre"] = {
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
["Marcar carroña etérea"] = {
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
["Rayo estabilizador"] = {
1234009,
},
["Embestida sagrada"] = {
1234010,
},
["WA Carry Hay (Upper Body Anim Kit)"] = {
1234013,
},
["Backfire"] = {
1234014,
1234027,
1234029,
},
["[DNT] Coin"] = {
1234017,
1248481,
1273125,
1317324,
1328246,
1328688,
},
["Embate rompeterra"] = {
1234021,
1235123,
1253268,
1270428,
},
["Environment Test"] = {
1234023,
},
["Portal: Volver a Dalaran"] = {
1234038,
},
["DNT Repeatable Event - Dastardly Duos - Firework Tank (Pyro Machine) Death"] = {
1234043,
},
["[DNT] Beam Origin"] = {
1234045,
},
["Temblor de las sombras"] = {
1234053,
1234054,
},
["Revitalización de maná"] = {
1234059,
1234311,
},
["Azote cervecero"] = {
1234060,
},
["Engendro de cerveza"] = {
1234064,
1234065,
},
["Montón de huesos"] = {
1234068,
1276319,
1276498,
1276502,
1276504,
1276506,
1276510,
1278748,
1278749,
1278994,
},
["Montón de carne"] = {
1234070,
},
["Coax Pet Cover"] = {
1234072,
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
["Recoger alfombra de piel de oso de Loch Modan"] = {
1234094,
},
["[DNT] [AUTOGEN] Add Decor 1120 To Storage"] = {
1234095,
},
["[DNT] [AUTOGEN] Add Decor 1121 To Storage"] = {
1234096,
},
["Recoger banco de madera sólido"] = {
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
["Llevando una vela inusual"] = {
1234107,
},
["Vela inusual"] = {
1234108,
},
["[DNT] Scry Outline Hostile"] = {
1234111,
},
["[DNT] Scrying Outline Target - Hostile"] = {
1234112,
},
["Aparece el guerrero huargen"] = {
1234115,
},
["Domo de la Vanguardia (pequeño)"] = {
1234122,
},
["Invocaciones del Vacío"] = {
1234124,
},
["Domo de la Vanguardia (grande)"] = {
1234125,
},
["Recolección de manarrayas completada"] = {
1234190,
},
["Abandonar recolección de manarrayas"] = {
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
["Aparece el mago enano"] = {
1234222,
},
["Sacos traseros"] = {
1234223,
},
["Suministros estropeados"] = {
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
["Bonificación de jefes múltiples"] = {
1234250,
},
["Manteniendo portal"] = {
1234257,
1241593,
},
["Ritual natonocturno"] = {
1234258,
1234259,
1234260,
1247803,
},
["Marcador de objetivo"] = {
1234262,
1234302,
},
["Fragilidad cósmica"] = {
1234266,
},
["Tranquilizando"] = {
1234267,
1251519,
1287985,
},
["Descubrir ilusión"] = {
1234272,
1248257,
},
["Zarpar a Bel'ameth"] = {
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
["Ofrenda de poza de la luna"] = {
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
["Entereza de Altamontaña"] = {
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
["Explosión fotónica"] = {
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
["Inspiración arcana"] = {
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
["Proliferación tormentosa"] = {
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
["Astillas drogbar"] = {
1234377,
1234378,
1234379,
1234380,
1234381,
},
["Llamas de Valhallas"] = {
1234387,
1234388,
1234389,
1234390,
1234391,
},
["Ira de Azshara"] = {
1234392,
1234393,
1234394,
1234395,
1234396,
},
["Mrrmgmrl Grmmlmglrg"] = {
1234407,
1234408,
1234409,
1234410,
1234411,
},
["Magias volátiles"] = {
1234412,
1234413,
1234414,
1234415,
1234416,
1234774,
1234775,
},
["Almas del graznido"] = {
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
["Barrido sombrío"] = {
1234524,
1234534,
},
["Puerta etérea ligada al maná"] = {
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
["Salto al Vacío"] = {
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
["Catástrofe hiendeargenta"] = {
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
["Ardor de llama"] = {
1234558,
},
["Salva de golpeargento"] = {
1234564,
1235553,
1235617,
1243981,
1243982,
1276210,
1276211,
},
["Comestrellas desligado"] = {
1234573,
},
["Ataduras"] = {
1234576,
1234577,
1234578,
},
["Alafé"] = {
1234588,
},
["Plumipenumbra"] = {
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
["Entusiasmada"] = {
1234618,
},
["[DNT] [AUTOGEN] Add Decor 1153 To Storage"] = {
1234619,
},
["[DNT] [AUTOGEN] Add Decor 1154 To Storage"] = {
1234620,
},
["Recoger expositor de armas de pie ornamentado"] = {
1234621,
},
["[DNT] [AUTOGEN] Add Decor 1156 To Storage"] = {
1234622,
},
["Recoger silla haranir sólida"] = {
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
["Recoger alfombra de Dazar'alor roja"] = {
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
["Recoger farol de Canción Eterna con gemas"] = {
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
["Recoger alfombra de Dazar'alor azul"] = {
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
["Recoger expositor de armas zandalari"] = {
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
["Pilar de ataque etéreo"] = {
1234674,
1235599,
},
["[DNT] Alleria + Lothraxion Arrive - Conditional Event"] = {
1234676,
},
["Pilar de defensa etéreo"] = {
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
["Bramido voraz"] = {
1234681,
1235118,
},
["Fureza pétrea"] = {
1234685,
},
["Fragmentos de cristal reshii"] = {
1234687,
},
["Lanza de vinculación lóbrega"] = {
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
["Machacador de granos"] = {
1234697,
1240481,
},
["Cielos adversos"] = {
1234707,
1320787,
},
["Pugna ren'dorei"] = {
1234710,
},
["Limpiar la cámara"] = {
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
["Ósmosis de Vacío"] = {
1234735,
},
["Champiñón podrido"] = {
1234740,
1245569,
},
["Lanzar descarga de luximadera"] = {
1234742,
1238911,
1277655,
1277765,
},
["Aparición de una cesta de peces"] = {
1234748,
},
["Golpe de cimientos"] = {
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
["Especialización en armaduras"] = {
1234769,
},
["Colisión oleadaprofunda"] = {
1234771,
1234783,
1234787,
},
["[DNT] Teleport To Ethereal"] = {
1234776,
},
["Cancel All EABs by Label"] = {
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
["Con poder ante la adversidad"] = {
1234791,
},
["[DNT] Phase Transition - Pt 02a - Screen Fade + Teleport"] = {
1234794,
},
["[DNT] summon grain"] = {
1234795,
1240482,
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
["Furia de ciénaga"] = {
1234810,
},
["Trepador del Vacío sañoso"] = {
1234820,
1234821,
},
["Ixthal, el Observizno"] = {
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
["Arremetida siembraluz"] = {
1234850,
1234851,
1234858,
1235373,
1235542,
1235546,
},
["Succión de gravedad"] = {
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
["Devolver luz"] = {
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
["Colapso del nexo"] = {
1234906,
},
["Fragmentación dimensional"] = {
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
["El Vacío: Creación"] = {
1234921,
1234925,
},
["Se busca"] = {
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
["Fagocitar esencia"] = {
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
["Aumento etéreo"] = {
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
["Núcleo del Vacío diamantino"] = {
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
["Agregar pizca de lúpulo"] = {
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
["Medidas prácticas"] = {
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
["Actitud implacable"] = {
1235047,
},
["Complete Q08 (DNT)"] = {
1235051,
},
["Filo bañado con ánima"] = {
1235055,
},
["Armadura contaminada con ánima"] = {
1235060,
},
["[DNT] Shatter Fates"] = {
1235069,
},
["Naval"] = {
1235081,
},
["Esperar al acecho"] = {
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
["Reshii ascendente"] = {
1235114,
1238981,
1238982,
},
["Bramido vigoroso"] = {
1235125,
1235127,
},
["Embate huesopúa"] = {
1235129,
1235192,
},
["Terraizmoto"] = {
1235131,
1235135,
1235142,
},
["Raíces en erupción"] = {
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
["Manipulación de olvido"] = {
1235149,
},
["Glasses Test [DNT]"] = {
1235160,
},
["Start Conversation: Ch 2 Q01 Innkeeper [DNT]"] = {
1235166,
},
["Invocar cangrejos tierraíz"] = {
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
["Crecimiento antiguo"] = {
1235171,
1235175,
},
["Cangrerraíz"] = {
1235172,
},
["[DNT] Light Barrier Aura"] = {
1235174,
},
["Estado etéreo"] = {
1235176,
},
["Parálisis del Vacío"] = {
1235182,
},
["Abandonar vehículo (0.3 s)"] = {
1235184,
},
["<DNT> Fire Particles"] = {
1235185,
},
["Consumo de maná"] = {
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
["Recoger alfombra circular de piso élfica"] = {
1235196,
},
["Recoger alfombra rectangular de piso élfica"] = {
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
["Transfusión de las sombras"] = {
1235211,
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
["Abrazo de la vinculadora de almas"] = {
1235218,
1235425,
1235633,
},
["[DNT] Landing Slowfall"] = {
1235220,
},
["Filamento anómalo"] = {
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
["Cosmic Void Dissolve In"] = {
1235229,
},
["Sorpresa del paquete de Aventurero de Khaz Algar"] = {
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
["Tormenta de gujas"] = {
1235255,
1235257,
},
["Acometida fásica"] = {
1235256,
1235259,
1235260,
1235267,
1235268,
1235269,
1235281,
},
["Conjunto: Atuendo profético de gran maestro"] = {
1235265,
},
["Gritos de un cielo olvidado"] = {
1235272,
},
["[DNT] Falling"] = {
1235274,
1235275,
1320228,
},
["Conjunto: Ropajes profundos de gran maestro"] = {
1235277,
},
["Conjunto: Ropajes reales de gran maestro"] = {
1235280,
},
["Conjunto: Ropajes humeantes de gran maestro"] = {
1235282,
},
["Cancel All Scenario Auras [DNT]"] = {
1235285,
},
["[DNT] [AUTOGEN] Add Decor 1251 To Storage"] = {
1235287,
},
["Recoger molino de agua tauren"] = {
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
["Espinas drust"] = {
1235297,
1235298,
1242781,
1242791,
},
["Purga de Dalaran"] = {
1235300,
},
["Carga de culpa"] = {
1235301,
1269937,
},
["Puerta umbría"] = {
1235302,
1235463,
1235466,
1235467,
},
["Esencia de la Emisaria"] = {
1235303,
1235468,
1243348,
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
["Chirrido paralizante"] = {
1235326,
},
["Flor acuario"] = {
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
["Sigilo de la cacería cósmica"] = {
1235360,
},
["Prisión cósmica"] = {
1235370,
},
["Llevando un fragmento de Beladar"] = {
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
["La paciencia rindió sus frutos"] = {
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
["Efectos visuales de desatado"] = {
1235398,
},
["Muñeco de nieve jubiloso"] = {
1235401,
},
["Derretimiento"] = {
1235402,
1269376,
},
["Púa ósea perforante"] = {
1235405,
},
["Invocar presente"] = {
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
["Colocar polaris"] = {
1235412,
},
["Invocar presente travieso"] = {
1235417,
},
["Silkworm Body Anim Override [DNT]"] = {
1235418,
},
["Fuente Oscura"] = {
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
["Recoger mesa rectangular de Minahonda"] = {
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
["Recoger escritorio elegante de líder de cártel"] = {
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
["Recoger alfombra con patrón de zhevra"] = {
1235446,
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
["Recoger cofre de madera reforzado"] = {
1235453,
},
["Recoger alfombra de Cima del Trueno tauren"] = {
1235454,
},
["Recoger alfombra del Alto de los Ancestros"] = {
1235455,
},
["Recoger cortinas de Lunargenta corridas a la izquierda"] = {
1235456,
},
["Recoger cortinas de Lunargenta corridas a la derecha"] = {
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
["Lingüista arcano"] = {
1235476,
1257704,
1302361,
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
["Adorno florecido"] = {
1235484,
},
["Brewgarden Completed [DNT]"] = {
1235489,
1239873,
},
["Ráfaga astrofísica"] = {
1235490,
1235491,
1237089,
1237097,
1237098,
},
["[DNT] Remix Intro Complete"] = {
1235495,
},
["Ocultarse en el arbusto"] = {
1235496,
},
["Núcleo devoratodo"] = {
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
["Copa espesa"] = {
1235509,
1265395,
},
["Águila de Altamontaña nevada"] = {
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
["Recoger molino tauren"] = {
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
["Marca de cólera"] = {
1235527,
},
["Agregando lúpulos"] = {
1235528,
1235547,
1240483,
1240488,
},
["Fauces del Vacío"] = {
1235531,
1237929,
1238128,
},
["Dejar de agregar lúpulos"] = {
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
["Agregar una pizca de lúpulos"] = {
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
["Haz de broteluz"] = {
1235564,
1235574,
1235577,
},
["Phase Conduit - Phase"] = {
1235569,
},
["Portal a Distrito de viviendas de la Horda"] = {
1235590,
1288632,
},
["Portal a Distrito de viviendas de la Alianza"] = {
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
["Canalizando el poder de Akil'zon"] = {
1235609,
},
["[DNT] Broker Glow"] = {
1235612,
},
["Cacería implacable"] = {
1235614,
},
["Saeta de luz"] = {
1235616,
1238063,
1263697,
},
["Canalizando el poder de Halazzi"] = {
1235618,
},
["Canalizando el poder de Jan'alai"] = {
1235619,
},
["Erupción de singularidad"] = {
1235622,
1235624,
1235631,
},
["Ráfaga arrasadora"] = {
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
["Espada espinada"] = {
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
["Fervor enceguecedor"] = {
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
["Mundo destruido"] = {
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
["Gloria de la cacería eterna"] = {
1235683,
1235685,
},
["Presencia de domanaar"] = {
1235686,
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
["Presencia domanaar"] = {
1235691,
},
["Conjunto: Colección de plumas del archimago"] = {
1235693,
},
["[DNT] Ccsmetic Fire"] = {
1235695,
},
["Conjunto: Colección de plumas del profeta"] = {
1235696,
},
["Fijar energía en 10%"] = {
1235701,
},
["Anuncio de carga"] = {
1235709,
},
["Amasar la masa"] = {
1235710,
1235846,
1240507,
},
["Deja de amasar la masa"] = {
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
["La vacuidad"] = {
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
["Recoger diván acolchado elegante"] = {
1235725,
},
["Campo del Vacío"] = {
1235726,
},
["Adding Hops [DNT]"] = {
1235727,
},
["Atiborrado de luz"] = {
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
["Sobrecrecimiento de floraluz"] = {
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
["Pilar etéreo"] = {
1235778,
1235780,
1235821,
1235835,
},
["Agregar un puñado de lúpulos"] = {
1235781,
1240494,
},
["Puagélida devastadora"] = {
1235783,
1235786,
1235792,
1235795,
},
["Injerto sombrío"] = {
1235785,
1250729,
1258365,
1259176,
1264202,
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
["Vitalidad arcana"] = {
1235801,
1235804,
},
["Tablero real de gran maestro"] = {
1235803,
},
["Tablero humeante de gran maestro"] = {
1235806,
},
["Tierra agostada por la luz"] = {
1235814,
1235828,
},
["Destrero grotesco de Renegado"] = {
1235817,
},
["Destrero de alma en pena gemebunda"] = {
1235819,
},
["Corcel maculafé"] = {
1235820,
},
["Add Load Need [DNT]"] = {
1235824,
},
["Runa de polimorfia"] = {
1235825,
1235830,
},
["Sudario del invierno"] = {
1235829,
},
["Dirigir escuadrón"] = {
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
["[DNT] Dummy Aura - Kneading complete"] = {
1235847,
1240506,
},
["Antorcha de trotapáramos"] = {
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
["Agregar sal"] = {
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
["Revolviendo la olla"] = {
1235866,
1235867,
1240525,
1240529,
},
["Dejar de revolver"] = {
1235868,
1240535,
},
["Caos supurante"] = {
1235872,
1235874,
1235876,
},
["Stacks of Stirs [DNT]"] = {
1235873,
1240524,
},
["Revolver en sentido antihorario"] = {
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
["Revolver en sentido horario"] = {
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
["Barricada ligera"] = {
1235968,
1244096,
},
["Barrera del Vacío vengativa"] = {
1235973,
},
["Perro en cesta"] = {
1235978,
},
["Vibración de pantalla (todos en un radio de 40 m)"] = {
1235979,
},
["[DNT] 11.2 - Dungeon - Eco Dome Al'dani - Dome - Sound Squisher"] = {
1235984,
1329330,
1329371,
1329377,
},
["Contrato: Fundación de K'aresh"] = {
1235985,
1235987,
1235988,
1236170,
},
["Encantar pechera: Marca de Nalorakk"] = {
1236054,
},
["Encantar yelmo: Maleficio chupasangre"] = {
1236055,
},
["Encantar yelmo: Maleficio chupasangre potenciado"] = {
1236056,
},
["Encantar botas: Destreza de lince"] = {
1236057,
},
["Encantar anillo: Maestría amani"] = {
1236058,
},
["Encantar anillo: Ojos del águila"] = {
1236059,
},
["Encantar anillo: Maestría de Zul'jin"] = {
1236060,
},
["Encantar sobrehombros: Vuelo del águila"] = {
1236061,
},
["Encantar sobrehombros: Presteza de Akil'zon"] = {
1236062,
},
["Encantar herramienta: Percepción amani"] = {
1236063,
},
["Encantar herramienta - Inventiva amani"] = {
1236064,
},
["Encantar arma: Fuerza de Halazzi"] = {
1236065,
},
["Encantar arma: Precisión de Jan'alai"] = {
1236066,
},
["Encantar arma: Ira del rabioso"] = {
1236067,
},
["Encantar pechera: Marca del guardarraíces"] = {
1236068,
},
["Encantar pechera: Marca del alma del mundo"] = {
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
["Encantar anillo: Ira de la naturaleza"] = {
1236073,
},
["Encantar anillo: Furia de la naturaleza"] = {
1236074,
},
["Encantar sobrehombros: Gracia de la Naturaleza"] = {
1236075,
},
["Encantar sobrehombros: Gracia de Amirdrassil"] = {
1236076,
},
["Encantar herramienta: Delicadeza haranir"] = {
1236077,
},
["Encantar herramienta: Fabricación múltiple haranir"] = {
1236078,
},
["Encantar arma: Cuna del alma del mundo"] = {
1236079,
},
["Encantar arma: Égida del alma del mundo"] = {
1236080,
},
["Encantar arma: Tenacidad del alma del mundo"] = {
1236081,
},
["Encantar pechera: Marca del magíster"] = {
1236082,
},
["Encantar yelmo: Runa de evasión"] = {
1236083,
},
["Encantar yelmo: Runa de evasión potenciada"] = {
1236084,
},
["Encantar botas: Cacería del errante"] = {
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
["Encantar sobrehombros: Recuperación thalassiana"] = {
1236090,
},
["Encantar sobrehombros: Curación de Lunargenta"] = {
1236091,
},
["Encantar herramienta: Destreza sin'dorei"] = {
1236092,
},
["Encantar herramienta: Ingenio ren'dorei"] = {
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
["Encantar arma: Maestría arcana"] = {
1236097,
},
["Adorno ilusorio - Luz floreciente"] = {
1236098,
},
["Adorno ilusorio - Abrazo de la naturaleza"] = {
1236099,
},
["Adorno ilusorio - Tocado por el Vacío"] = {
1236100,
},
["Rayos cargados"] = {
1236108,
1236109,
1236110,
1241244,
},
["Rayos cauterizantes"] = {
1236115,
1236118,
1236122,
1241245,
},
["Rayo cauterizante"] = {
1236116,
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
["Chispa aceleradora"] = {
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
["Matando"] = {
1236150,
},
["Light Portal Visual [DNT]"] = {
1236171,
},
["Aplastamiento galáctico"] = {
1236178,
1236184,
1236187,
1236199,
1236202,
1236203,
1236206,
},
["Entregando semilla"] = {
1236180,
},
["Runa de fuerza explosiva"] = {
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
["Repulsor arcano"] = {
1236228,
1236229,
},
["Distorsión temporal inferior"] = {
1236231,
1260277,
},
["Salto arruinadunas"] = {
1236244,
1236247,
1236251,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Rowboat01.m2"] = {
1236248,
},
["Recoger mesa rectangular elegante"] = {
1236249,
},
["Death Knight Deathbringer 11.2 Class Set 2pc"] = {
1236253,
},
["Death Knight Deathbringer 11.2 Class Set 4pc"] = {
1236254,
1236992,
},
["Hendidura vorpal"] = {
1236256,
},
["Death Knight San'layn 11.2 Class Set 2pc"] = {
1236259,
},
["Death Knight San'layn 11.2 Class Set 4pc"] = {
1236260,
},
["Dragón sabio de Shaohao"] = {
1236262,
},
["Resbalones y patinadas"] = {
1236274,
},
["Step 3 Cancel Auras for Boss Fight [DNT]"] = {
1236288,
1252660,
},
["Cólera de ventisca"] = {
1236289,
1236323,
},
["Soltar sopa"] = {
1236301,
},
["Kill Credit - puzzle 1 - solved [DNT]"] = {
1236303,
},
["Conjunto: Ropajes de contrabandista de Aspafresno"] = {
1236309,
},
["Apply RPE Walking (DNT)"] = {
1236321,
},
["Runa de estasis"] = {
1236322,
1236575,
},
["Canalizando el poder de Nalorakk"] = {
1236325,
},
["Ver próxima aventura"] = {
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
["Preparándose para atacar"] = {
1236342,
},
["Port Detective Grapple"] = {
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
["Ofensiva del alma"] = {
1236385,
},
["Renovar aliado"] = {
1236386,
},
["Barrera de protección"] = {
1236388,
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
["Sortilegio jubiloso - Haranir"] = {
1236464,
},
["Vara de cobre refulgente rúnica"] = {
1236486,
},
["Vara de plata brillante rúnica"] = {
1236487,
},
["Vara de torio deslumbrante rúnica"] = {
1236488,
},
["Varita de tejehechizos thalassiano"] = {
1236489,
},
["Gran enfoque de magíster"] = {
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
["Aliento cósmico"] = {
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
["Recoger mesa almendrada elegante"] = {
1236505,
},
["Port Detective Grapple 2"] = {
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
["Sumido en el Vacío"] = {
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
["Cosmic Void Dissolve In + Poof"] = {
1236555,
1247918,
},
["Protección de barrera"] = {
1236561,
},
["<DNT> Explosion Visual"] = {
1236562,
},
["Piel gris"] = {
1236564,
},
["Pezuñas con prisa"] = {
1236565,
},
["Hold Anim"] = {
1236569,
},
["Baluarte arcano"] = {
1236572,
1260783,
1293661,
1293677,
},
["Q04a - Area - Rift of Aln - Summon En'liahn [DNT]"] = {
1236577,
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
["Sortilegio jubiloso - Terráneo"] = {
1236594,
},
["Aparición de armario pequeño 1"] = {
1236595,
1236596,
},
["Restauración arcana"] = {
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
["Potencial de la Luz"] = {
1236616,
},
["Summon Bruvk (DNT)"] = {
1236619,
1236620,
},
["Mini C4Z4B0T1N3S"] = {
1236623,
1236625,
},
["Disipación arcana"] = {
1236627,
},
["Arrojar calabazas"] = {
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
["Don de Elune"] = {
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
["Raíces espinosangrientas"] = {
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
["Conjunto: Ropajes de contrabandista Velasangre"] = {
1236651,
},
["[DNT] Health Tracker Aura"] = {
1236653,
},
["Colapso de la grieta"] = {
1236657,
},
["Enviado a casa"] = {
1236659,
},
["Conjunto: Colección escalofriante de alma en pena"] = {
1236660,
},
["Conjunto: Colección grotesca de Renegado"] = {
1236661,
},
["Conjunto: Colección de alma en pena gemebunda"] = {
1236662,
},
["Conjunto: Vestimentas maculafé"] = {
1236663,
},
["Horde Wagon Decoration [DNT]"] = {
1236664,
},
["Summon Pumpkin (DNT)"] = {
1236666,
},
["Desenfreno devastador"] = {
1236671,
},
["[DNT]Erupting Torment"] = {
1236674,
},
["Conjunto: Atuendo de pescador de Aguaserena"] = {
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
["Disolución sombría"] = {
1236693,
1237677,
},
["Sombras estabilizadas"] = {
1236694,
},
["Pieza destrozada"] = {
1236699,
},
["Tejido eterno"] = {
1236703,
1236705,
1236710,
1236910,
},
["Marca del magíster"] = {
1236707,
1236708,
},
["Rugido clamaespinas"] = {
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
["Núcleo potenciado"] = {
1236720,
1266014,
1272071,
},
["Precisión de Jan'alai"] = {
1236724,
1236725,
1241722,
},
["Tenacidad del alma del mundo"] = {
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
["Cuna del alma del mundo"] = {
1236735,
1236736,
1241724,
1242003,
},
["Égida del alma del mundo"] = {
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
["Adorno ilusorio: Luz floreciente"] = {
1236743,
1291455,
1291459,
},
["Adorno ilusorio: Abrazo de la naturaleza"] = {
1236744,
1291464,
1291466,
},
["Adorno ilusorio: Tocado por el Vacío"] = {
1236745,
1291460,
1291465,
},
["Pisotón verde"] = {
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
["Géiser arcano"] = {
1236770,
1236774,
1236778,
1236779,
1236780,
1236782,
},
["Llama interior"] = {
1236776,
1242745,
1242747,
},
["Nexo frágil"] = {
1236784,
},
["Nexo imbuido por el Vacío"] = {
1236785,
},
["Erupción de orbe del Vacío"] = {
1236788,
},
["Escuchar a hurtadillas"] = {
1236789,
1236790,
1236791,
1236793,
1236794,
1236795,
},
["Furia del Vacío"] = {
1236802,
1236953,
},
["Poder de los domanaar"] = {
1236804,
},
["Ingenio de los domanaar"] = {
1236805,
},
["Favor de dríade"] = {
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
["Núcleo alimentado"] = {
1236824,
},
["Conjunto: Atuendo náutico de la Flota Dorada"] = {
1236826,
},
["Preparándose para saltar"] = {
1236829,
},
["¡Saltemos!"] = {
1236831,
1238951,
1239382,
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
["Tarjeta de memoria del Depósito de Información Segura, Contenida y Organizada"] = {
1236836,
},
["Golpe practicado"] = {
1236849,
},
["Recoger cerca orca"] = {
1236854,
},
["Recoger mesa de arquitecto de Muro de Escarcha"] = {
1236855,
},
["Recoger mesa de planificación orca de señor de la guerra"] = {
1236856,
},
["Recoger Banco de trabajo Grito de Guerra"] = {
1236857,
},
["Recoger barril con anillos orco"] = {
1236858,
},
["Recoger barril de vino"] = {
1236859,
},
["Recoger cajón de embalaje de madera"] = {
1236860,
},
["Recoger corceles de juguete de joven"] = {
1236861,
},
["Recoger taburete de leñador orco"] = {
1236862,
},
["Recoger taburete rayado Lobo Gélido"] = {
1236863,
},
["Recoger catre orco"] = {
1236864,
},
["Recoger cubo de trabajo de peón"] = {
1236865,
},
["Recoger plancha de cocinero de Zuldazar"] = {
1236866,
},
["Recoger estante de pared zandalari"] = {
1236867,
},
["Conjunto: Ropa del mercader del Zócalo"] = {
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
["Runa vantus: Centinela plexo"] = {
1236892,
1236900,
},
["Runa vantus: Tel'arión"] = {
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
["Runa vantus: Los cazadores de almas"] = {
1236896,
1236904,
},
["Runa vantus: Fractilus"] = {
1236897,
1236905,
},
["Runa vantus: Rey del Nexo Salhadaar"] = {
1236898,
1236906,
},
["Runa vantus: Dimensius, el Devoratodo"] = {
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
["Prender fuego a los caídos"] = {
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
["Escupitajo devorador"] = {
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
["Carcaj de añublo"] = {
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
["Cría de halcón zancudo"] = {
1236986,
},
["Luz de luna creciente"] = {
1236989,
},
["Infusión de luz de luna"] = {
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
["Protección del alba"] = {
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
["Recoger receptáculo del osario aullante"] = {
1237022,
},
["Recoger polterurna mística de Griftah"] = {
1237023,
},
["Recoger urna amani olvidada"] = {
1237024,
},
["Recoger urna de ritual amani rota"] = {
1237025,
},
["[DNT] Test Sound Void Channel Omni"] = {
1237026,
},
["Recoger urna trol purificada"] = {
1237028,
},
["Recoger urna funeraria amani agrietada"] = {
1237029,
},
["Recoger urna de ritual amani arruinada"] = {
1237030,
},
["Recoger urna de ritual amani destrozada"] = {
1237031,
},
["Rayo cargado"] = {
1237033,
},
["Herida acechavacío"] = {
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
["En declive"] = {
1237069,
},
["Frenesí de la luz"] = {
1237073,
1237075,
1263420,
},
["Embate voraz"] = {
1237079,
1331742,
},
["Potenciación etérea"] = {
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
["Llevar arma de luximadera"] = {
1237087,
1263750,
},
["Oleada de vistanula"] = {
1237088,
1237226,
},
["Mirada sanguinaria"] = {
1237090,
1237091,
1237092,
1253410,
1253418,
1257310,
1317906,
},
["Pisadas aplastantes"] = {
1237093,
},
["Energía fásica"] = {
1237094,
1237095,
1237096,
1238017,
},
["Absorción de alma de mundo"] = {
1237102,
1237111,
},
["Barrera crepuscular"] = {
1237105,
1252788,
1266578,
1287957,
},
["[DNT] Ping Roots"] = {
1237112,
},
["Detonación liberada"] = {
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
["ídolo de oso"] = {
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
["Tomando núcleo"] = {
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
["El precio del Vacío"] = {
1237157,
1263342,
},
["Estallido de fanatismo"] = {
1237158,
},
["Simulacro de falla"] = {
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
["Sed abrumadora"] = {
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
["Camino del ecodomo"] = {
1237215,
},
["Fungilentitud"] = {
1237219,
},
["Tormenta de arena punzante"] = {
1237220,
1237224,
},
["[DNT] Ain't No Rest..."] = {
1237222,
},
["Restauración del río"] = {
1237225,
},
["Fungirapidez"] = {
1237227,
},
["[DNT] Cast Random Aura"] = {
1237228,
},
["[dnt] Eth Barrel applies extra action aura"] = {
1237230,
},
["Fungibrillo"] = {
1237231,
},
["Used Skyward Ascent (DNT)"] = {
1237234,
},
["Fungiencogimiento"] = {
1237237,
},
["Inspiración dracónica"] = {
1237241,
},
["Corrosión de baba"] = {
1237245,
},
["Fuerza torrencial"] = {
1237246,
},
["Exploración de mundos"] = {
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
["Corrosión de charco"] = {
1237257,
1237258,
},
["Potenciar zona"] = {
1237259,
},
["Retiro desatado"] = {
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
["Tejido de guarida"] = {
1237272,
1237285,
1237286,
1237307,
1237309,
1237310,
1237339,
1237903,
},
["Eyección en corona"] = {
1237287,
1237345,
1237352,
1238176,
},
["Used Skyward Ascent For Real  (DNT)"] = {
1237290,
},
["Used Surge Forward  (DNT)"] = {
1237292,
},
["Estallido gamma"] = {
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
["Agregar afijo de piedra angular: Arenas del tiempo"] = {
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
["Fingir muerte permanente (floraluz, lince)"] = {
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
["Fingir muerte permanente (floraluz, dracohalcón)"] = {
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
["Engendrar champiñones"] = {
1237371,
},
["Baby Karesh Fox - Orange"] = {
1237372,
},
["Alliance Turn In Visual [DNT]"] = {
1237373,
},
["Tangle Cosmetic Despawn [DNT]"] = {
1237374,
},
["Colaespinas veridiano"] = {
1237377,
},
["Horde Turn In Visual [DNT]"] = {
1237378,
},
["Colaespinas peleador"] = {
1237379,
},
["Salva de arcanoensamblaje"] = {
1237381,
1237598,
1237600,
},
["[DNT] Exit - Countdown Timer"] = {
1237382,
1251340,
1247298,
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
["Deflectores de patibulario"] = {
1237486,
},
["Seguro de patibulario"] = {
1237487,
},
["Mandiletes ágiles de patibulario"] = {
1237488,
},
["Hilo malditejido"] = {
1237489,
},
["Botas de cuero de Competidor thalassiano"] = {
1237490,
},
["Pechera de cuero de Competidor thalassiano"] = {
1237491,
},
["Guantes de cuero de Competidor thalassiano"] = {
1237492,
},
["Máscara de cuero de Competidor thalassiano"] = {
1237493,
},
["Calzas de cuero de Competidor thalassiano"] = {
1237494,
},
["Hombreras de cuero de Competidor thalassiano"] = {
1237495,
},
["Cinturón de cuero de Competidor thalassiano"] = {
1237496,
},
["Cubremuñecas de cuero de Competidor thalassiano"] = {
1237497,
},
["Cubrerraíces del Árbol del Mundo"] = {
1237498,
},
["Túnica de cuero de contrabandista"] = {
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
["Guardahombros reforzados de contrabandista"] = {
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
["Zapatillas de agente de Lunargenta"] = {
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
["Cinturón multiusos de agente de Lunargenta"] = {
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
["Placa para tronco de cuidador del mundo"] = {
1237517,
},
["Zapatillas para raíces de cuidador del mundo"] = {
1237518,
},
["Broche para corteza de cuidador del mundo"] = {
1237519,
},
["Túnica de anillas de Competidor thalassiano"] = {
1237520,
},
["Apisonadoras de anillas de Competidor thalassiano"] = {
1237521,
},
["Mandiletes de anillas de Competidor thalassiano"] = {
1237522,
},
["Capucha de anillas de Competidor thalassiano"] = {
1237523,
},
["Leotardos de anillas de Competidor thalassiano"] = {
1237524,
},
["Cubrehombros de anillas de Competidor thalassiano"] = {
1237525,
},
["Faja de anillas de Competidor thalassiano"] = {
1237526,
},
["Puños de anillas de Competidor thalassiano"] = {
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
["Sobreveste pulida de explorador"] = {
1237534,
},
["Brazales escamados de explorador"] = {
1237535,
},
["Jubón explorador de errante"] = {
1237536,
},
["Garras de cuchilla de errante"] = {
1237537,
},
["Garras afiladas de errante"] = {
1237538,
},
["Semblante inquebrantable de errante"] = {
1237539,
},
["Cinto reforzado de errante"] = {
1237540,
},
["Plumas brillantes de errante"] = {
1237541,
},
["Cinturón de trofeo de errante"] = {
1237542,
},
["Brazales de placas de errante"] = {
1237543,
},
["Refuerzo para armadura de cazador del bosque"] = {
1237544,
},
["Refuerzo para armadura de caballero de sangre"] = {
1237545,
},
["Refuerzo para armadura de explorador thalassiano"] = {
1237546,
},
["Tambores tocados por el Vacío"] = {
1237547,
},
["Almete de químico"] = {
1237548,
},
["Sombrero de alquimista sin'dorei"] = {
1237549,
},
["Gorro mezclador de alquimista thalassiano"] = {
1237550,
},
["Delantal de herrero aprendiz"] = {
1237551,
},
["Casquete de maestro de forja sin'dorei"] = {
1237552,
},
["Atavío de controlahierro thalassiano"] = {
1237553,
},
["Manopla de manitas"] = {
1237554,
},
["Guantes de ingeniero sin'dorei"] = {
1237555,
},
["Guanteletes de desguazador thalassiano"] = {
1237556,
},
["Bolsón de botánico de Canción Eterna"] = {
1237557,
},
["Mochila de herborista sin'dorei"] = {
1237558,
},
["Cesta de herbolario thalassiano"] = {
1237559,
},
["Delantal de aprendiz de joyería"] = {
1237560,
},
["Cobertor de joyero sin'dorei"] = {
1237561,
},
["Gran cobertor de lapidario thalassiano"] = {
1237562,
},
["Protector de marroquinero"] = {
1237563,
},
["Guardapolvo de artesano de cuero sin'dorei"] = {
1237564,
},
["Atavío de artesano de pellejos thalassiano"] = {
1237565,
},
["Mochila de desollador"] = {
1237566,
},
["Paquete de cazador sin'dorei"] = {
1237567,
},
["Bolsa de trabajo de buscaforesta thalassiano"] = {
1237568,
},
["Cimera de cazador de Canción Eterna"] = {
1237570,
},
["Gorro de caminata de buscaforesta thalassiano"] = {
1237571,
},
["Pellejo tejescamado"] = {
1237572,
},
["Pellejo tejescamado infundido"] = {
1237573,
},
["Banda de armadura sin'dorei"] = {
1237574,
},
["Cubierta de arma de Lunargenta"] = {
1237575,
},
["Amuleto de pango bendecido"] = {
1237577,
1244243,
1259060,
},
["Lazo de esporas primigenias"] = {
1237578,
1244276,
1259124,
1259127,
},
["Banda devoradora"] = {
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
["Ligado a la realidad"] = {
1237610,
1237620,
},
["Palizada protectora"] = {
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
["Vacío rebosante"] = {
1237615,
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
["Sable de la noche selénico"] = {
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
["Pisoteando"] = {
1237659,
},
["Teletransporte a la Fuente Oscura"] = {
1237675,
},
["Recoger estante de pared sólido"] = {
1237678,
},
["Recoger chimenea sólida"] = {
1237679,
},
["Recoger taburete rústico"] = {
1237680,
},
["Recoger candelabro de cadenas de hierro"] = {
1237681,
},
["Recoger puerta reforzada con hierro"] = {
1237682,
},
["Recoger glorieta con colmillos"] = {
1237683,
},
["Recoger chimenea natonocturna"] = {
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
["Recoger reloj de sol de Lunargenta"] = {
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
["Crinferoz de marfil"] = {
1237703,
},
["[DNT] Put on a raincloak (random color)"] = {
1237709,
},
["Cruzada corrompida"] = {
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
["Rebote golpeargento"] = {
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
["Reino del caos"] = {
1237721,
1240126,
},
["[PH] Pitlord AoE"] = {
1237722,
},
["¡Trabajo en equipo!"] = {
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
["Penitencia de la palizada"] = {
1237736,
},
["Rupturas nulas"] = {
1237737,
},
["Salir del Vacío Abisal"] = {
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
["Tensión poderosa"] = {
1237772,
},
["Frenesí de linces"] = {
1237774,
},
["Sortija del alma destrozada"] = {
1237777,
},
["Recoger mesa de dibujo de escriba orca"] = {
1237782,
},
["Recoger cojín de Suramar púrpura pequeño"] = {
1237783,
},
["Recoger alfombra circular gilneana"] = {
1237784,
},
["Recoger cojín de pintor de Lunargenta"] = {
1237785,
},
["Recoger cojín de Lunargenta pequeño"] = {
1237786,
},
["Recoger cojín de Lunargenta triangular"] = {
1237788,
},
["Recoger cojín de Lunargenta circular"] = {
1237789,
},
["Recoger almohada cilíndrica de Lunargenta"] = {
1237790,
},
["Recoger cortinas de cuero atadas a la izquierda"] = {
1237791,
},
["Recoger cortinas de cuero cerradas"] = {
1237792,
},
["Recoger cenefa de cuero"] = {
1237793,
},
["Recoger cortinas campestres abiertas"] = {
1237794,
},
["Recoger cortinas campestres cerradas"] = {
1237795,
},
["Recoger cenefa campestre resistente"] = {
1237796,
},
["Recoger banco de madera cómodo"] = {
1237797,
},
["Recoger fuente imbuida de luz"] = {
1237798,
},
["Recoger guirnalda diminuta de luces goblin elegantes"] = {
1237799,
},
["Recoger guirnalda pequeña de luces goblin elegantes"] = {
1237800,
},
["Recoger guirnalda colgante de luces goblin elegantes"] = {
1237801,
},
["Recoger guirnalda muy larga de luces goblin elegantes"] = {
1237802,
},
["Recoger guirnalda larga de luces goblin elegantes"] = {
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
["Recoger cojín de Suramar verde azulado"] = {
1237809,
},
["Recoger cojín de Suramar púrpura"] = {
1237810,
},
["Recoger cojín de Suramar rojo pequeño"] = {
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
["Escudo de drenaje"] = {
1237842,
1251306,
1254246,
},
["El hambre"] = {
1237847,
},
["Debo asegurarme"] = {
1237851,
},
["Mostrar Cinosura"] = {
1237852,
},
["Golpe rajatierra"] = {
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
["Andar de las sombras"] = {
1237880,
},
["Sobrecarga remota"] = {
1237881,
},
["[DNT] Phased Enraged Lapbug"] = {
1237883,
},
["Excavando..."] = {
1237884,
},
["Florecimiento espinoso"] = {
1237885,
1238467,
1238474,
},
["[DNT] Phased Creatures"] = {
1237890,
1237892,
},
["Rugido rompevelos"] = {
1237893,
1238078,
1238079,
},
["Recoger carreta de vendedor ambulante de Mechasur"] = {
1237895,
},
["Recoger almohada de sacerdote de Sethraliss"] = {
1237896,
},
["Recoger almohada cilíndrica sethrak"] = {
1237897,
},
["Recoger mesa circular élfica"] = {
1237898,
},
["Recoger cortina de pared elegante"] = {
1237899,
},
["Recoger ventana floral élfica"] = {
1237900,
},
["Recoger mesa de luximadera majestuosa"] = {
1237901,
},
["Llevar cajón amani"] = {
1237908,
},
["Lanzamiento al revés de Reflejo exacto invocado"] = {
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
["Brannmorfo etérico"] = {
1237944,
1237975,
1240273,
},
["Disfraz de Brann Barbabronce"] = {
1237945,
},
["Conjunto: Atavío de viento cinéreo"] = {
1237957,
},
["Conjunto: Armadura de cronoacecho"] = {
1237958,
},
["Conjunto: Armadura de la Protectora"] = {
1237959,
},
["Conjunto: Armadura de Corzocelada"] = {
1237960,
},
["Conjunto: Armadura de tormento"] = {
1237961,
},
["Conjunto: Armadura forjasiniestra"] = {
1237962,
},
["Cebo de cangrejo tierraíz"] = {
1237963,
},
["Conjunto: Equipo de batalla afilado del verdugo"] = {
1237966,
},
["Conjunto: Atuendo de fuego infernal"] = {
1237967,
},
["Conjunto: Armadura de latigazo de llamas"] = {
1237968,
},
["Conjunto: Armadura de matasombras"] = {
1237969,
},
["Conjunto: Vestimentas de radiancia abrasadora"] = {
1237970,
},
["Enfoque arcano"] = {
1237971,
1237977,
1242051,
1242083,
1248492,
1248493,
},
["Conjunto: Armadura del vindicador sangriento"] = {
1237972,
},
["Conjunto: Equipo de batalla ungido por la muerte"] = {
1237973,
},
["Acumulación temporal"] = {
1237978,
},
["Engendrar flores"] = {
1237981,
},
["Brannmorfo etéreo"] = {
1237983,
1237984,
},
["Brannmorfado"] = {
1237986,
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
["Fuga arcana"] = {
1238002,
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
["Hoja de hechizo abrasadora"] = {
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
["¡De vuelta al ruedo!"] = {
1238028,
},
["¡Resiste!"] = {
1238034,
1295310,
},
["No sé si... podré..."] = {
1238035,
},
["Me encargaré de lo que te aflige."] = {
1238036,
},
["[DNT] Snack"] = {
1238037,
},
["¡Ey! Ten cuidado."] = {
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
["¡Eso estuvo demasiado cerca!"] = {
1238046,
},
["¡Es hora de darlo todo!"] = {
1238048,
},
["¡Cuentas con el viejo Brann!"] = {
1238049,
},
["Cosmetic - Submerged/Emerge"] = {
1238051,
},
["Cólera de madre"] = {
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
["Ritual cercenante"] = {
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
["Q01 - See En'liahn's Rift Madness Aura [DNT]"] = {
1238093,
},
["Bestial"] = {
1238100,
},
["Convocador"] = {
1238101,
},
["Atrapante"] = {
1238102,
},
["Lanzar objeto"] = {
1238113,
},
["[DNT] Affix Placard"] = {
1238136,
},
["Espiral de energía"] = {
1238137,
},
["Push Loot Arcane Transfer Staff (DNT)"] = {
1238138,
},
["Polinización floraluz"] = {
1238158,
},
["Recoger cabeza de la madre del linaje"] = {
1238162,
},
["Piromaestría"] = {
1238171,
1238187,
},
["Polen potenciador"] = {
1238173,
},
["Evento de recolección/despojo"] = {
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
["El Surcabismos interior"] = {
1238213,
},
["Llevando toneles de arcan'dor"] = {
1238227,
},
["Lanzamiento de semilla"] = {
1238232,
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
["Salto de zarpaespina"] = {
1238261,
1238262,
1238263,
1269123,
1269126,
},
["Horrorezno del pavor"] = {
1238270,
},
["Vigía imparcial"] = {
1238271,
},
["Terror penumbral"] = {
1238272,
},
["Rhay'Dahr"] = {
1238273,
},
["Observador, bebé (azul) - sin ícono"] = {
1238274,
},
["Vigía Gaz'Kreth Jr."] = {
1238275,
},
["Sabiduría ancestral"] = {
1238279,
},
["Arma con runas talladas"] = {
1238281,
1238673,
},
["Succionácaro xanto"] = {
1238282,
},
["Jimmy"] = {
1238283,
},
["Succionácaro celeste"] = {
1238284,
},
["Llevar cuenco vacío"] = {
1238288,
1249993,
},
["Intención mortal"] = {
1238295,
},
["Lentilombriz mordaz"] = {
1238328,
},
["Worm, Cosmic - Critter (Red)"] = {
1238329,
},
["Palek'ti, la Boca de la inexistencia"] = {
1238330,
},
["Lentilombriz resplandeciente"] = {
1238331,
},
["Cría de raya cósmica grácil"] = {
1238332,
},
["Sao'rhon"] = {
1238334,
},
["Cría de raya cósmica inquisitiva"] = {
1238335,
},
["Ocasoladrón"] = {
1238336,
},
["Sr. Pataslargas"] = {
1238337,
},
["Heka'Tarnos, Heraldo de la discordia"] = {
1238338,
},
["Recoger biblioteca de Val'sharah"] = {
1238339,
},
["Recoger biblioteca de Val'sharah pequeña"] = {
1238340,
},
["Chinche cobriza"] = {
1238341,
},
["Recoger mesa de chef kaldorei"] = {
1238342,
},
["Recoger palangana kaldorei"] = {
1238343,
},
["[DNT] [AUTOGEN] Add Decor 1696 To Storage"] = {
1238344,
},
["Recoger bebidas de Zócalo"] = {
1238345,
},
["Chinche cerúlea"] = {
1238346,
},
["Recoger cojín cosido redondo"] = {
1238347,
},
["Recoger almohada cilíndrica cosida"] = {
1238348,
},
["Recoger ventana de madera con remaches de hierro"] = {
1238349,
},
["Recoger cojín encantador"] = {
1238350,
},
["Recoger cojín encantador a cuadros"] = {
1238351,
},
["Recoger fogón de Tótem del Trueno"] = {
1238352,
},
["Recoger chimenea de viejo lobo de mar"] = {
1238353,
},
["Recoger pergamino enrollado"] = {
1238355,
},
["Furia barrilnata"] = {
1238362,
},
["Agregar cuadro \"Aspectos en las nubes\""] = {
1238364,
},
["[DNT] Cosmetic - Use (flying compat)"] = {
1238365,
},
["Haces fauceluz"] = {
1238368,
1238463,
},
["Agregar cuadro \"Cascadas hogareñas\""] = {
1238371,
},
["Recoger biblioteca de Lunargenta pequeña"] = {
1238372,
},
["Recoger vitrina sin'dorei"] = {
1238374,
1285933,
},
["Recoger estantería de biblioteca de Lunargenta"] = {
1238375,
},
["Recoger candelabro de elfo de sangre"] = {
1238377,
},
["Recoger silla de madera de Lunargenta"] = {
1238378,
},
["Recoger cajón de almacenamiento relicario"] = {
1238379,
},
["Recoger alfombra sin'dorei rectangular"] = {
1238380,
},
["Recoger alfombra sin'dorei larga"] = {
1238381,
},
["Recoger alfombra sin'dorei circular"] = {
1238382,
},
["[DNT] Put on a raincloak (neighborhood watch)"] = {
1238383,
},
["Recoger mesa de Lunargenta circular"] = {
1238385,
},
["Recoger mesa de Lunargenta larga"] = {
1238388,
},
["Recoger réplica de máquina topo Hierro Negro"] = {
1238389,
},
["Recoger árbol del Festival de Invierno"] = {
1238390,
},
["Recoger colección de escrituras arathi"] = {
1238391,
},
["Recoger cáliz con joyas del consejo"] = {
1238393,
},
["Recoger literatura de Dornogal"] = {
1238394,
},
["Recoger literatura de Taelloch"] = {
1238395,
},
["Recoger literatura de Gundargaz"] = {
1238396,
},
["Recoger campanillas violetas silvestres"] = {
1238397,
},
["Recoger campanillas violetas crecidas"] = {
1238398,
},
["Recoger campanillas violetas en arco"] = {
1238399,
},
["Recoger planta de lechuga algari"] = {
1238400,
},
["Recoger ruleta de S.U.E.R.T.E. del Gallagio"] = {
1238401,
},
["Recoger cohete sin propulsión"] = {
1238402,
},
["[DNT] [AUTOGEN] Collect Relaxing Goblin Beach Chair with Cup Gripper - DO NOT USE - new asset"] = {
1238403,
},
["Recoger sillón puf de Minahonda"] = {
1238404,
},
["Recoger cama de cuatro tubos cómoda"] = {
1238405,
},
["Recoger biblioteca de Minahonda"] = {
1238406,
},
["Recoger flamenco de patio \"elegante\""] = {
1238407,
},
["Recoger bañera de retazos oxidada"] = {
1238408,
},
["Recoger sombrilla goblin reforzada"] = {
1238409,
},
["Recoger estante de pared de Minahonda"] = {
1238410,
},
["Recoger banco atornillado oxidado"] = {
1238411,
},
["Recoger silla de Minahonda propulsada por resortes"] = {
1238412,
},
["Recoger mesa redonda de Minahonda"] = {
1238413,
},
["Recoger barril de quema de basura"] = {
1238414,
},
["Almacenar guirnalda de luces goblin elegantes"] = {
1238415,
},
["Collect [DNT] Spring-Powered Pointer - DO NOT USE - new asset coming"] = {
1238416,
},
["Recoger cerca de Minahonda"] = {
1238417,
},
["Recoger poste de cerca de Minahonda"] = {
1238418,
},
["Recoger farola de Minahonda muy confiable"] = {
1238419,
},
["Recoger barril de almacenamiento con placas oxidadas"] = {
1238420,
},
["Recoger cajón de almacenamiento con placas oxidadas"] = {
1238422,
},
["Recoger cofre de almacenamiento de rueda trituradora"] = {
1238423,
},
["Recoger fuente potenciada con cohetes"] = {
1238424,
},
["Recoger puesto de mercado de Minahonda"] = {
1238425,
},
["Recoger surtido de depredador kaheti"] = {
1238426,
},
["Recoger hiedra de rincón acechante"] = {
1238427,
},
["Recoger arbusto boj pequeño"] = {
1238428,
},
["Recoger ramo de amapolas pequeño"] = {
1238429,
},
["Recoger candelabro de elfo de sangre encantado"] = {
1238430,
},
["Agregar cuadro \"Límites de Val'sharah\""] = {
1238431,
},
["Recoger tomo de intriga de Lunargenta"] = {
1238432,
},
["Recoger caja de madera de Forjatiniebla"] = {
1238433,
},
["Recoger cesta de mimbre"] = {
1238434,
},
["Recoger cesta de mimbre vacía"] = {
1238435,
},
["Recoger cama de madera sólida"] = {
1238437,
},
["Zambullida afilada"] = {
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
["Golpes rasgados"] = {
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
["Recoger ataúd de madera sólido"] = {
1238473,
},
["Recoger ataúd de madera abierto"] = {
1238475,
},
["Recoger tapa de ataúd de madera"] = {
1238476,
},
["Recoger puerta interior de madera sólida"] = {
1238477,
},
["Recoger ventana de Villadorada"] = {
1238478,
},
["Recoger percha de grifo"] = {
1238479,
},
["Recoger bandeja de frutas pequeña"] = {
1238480,
},
["Recoger fuente de piedra grande"] = {
1238481,
},
["Recoger fuente de piedra pequeña"] = {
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
["Recoger puesto de mercado de Ventormenta vacío"] = {
1238487,
},
["Momento de antojo"] = {
1238488,
1238495,
},
["Recoger puesto de vendedor de frijoles de Ventormenta"] = {
1238489,
},
["Recoger puesto de vendedor de productos de Ventormenta"] = {
1238490,
},
["Recoger puesto de mercader de especias de Ventormenta"] = {
1238491,
},
["Recoger regalo de Gilneas"] = {
1238492,
},
["Recoger pared de biblioteca secreta"] = {
1238493,
},
["Recoger árbol de laurel encantador"] = {
1238494,
},
["Recoger mesa de madera cubierta"] = {
1238496,
},
["Collect [DNT] Sturdy Wooden Table - DO NOT USE"] = {
1238497,
},
["Recoger mesa de madera sólida"] = {
1238498,
},
["Atormentar"] = {
1238499,
1238607,
1238767,
1238768,
1238918,
1239196,
},
["Recoger biblioteca de madera sólida"] = {
1238500,
},
["Recoger biblioteca de madera sólida alta"] = {
1238501,
},
["Resguardo entramado"] = {
1238502,
},
["Recoger tienda sólida para la intemperie"] = {
1238503,
},
["Recoger tienda de refugio sólida"] = {
1238504,
},
["Recoger carreta con techo sólida"] = {
1238505,
},
["Recoger carreta descubierta sólida"] = {
1238506,
},
["Recoger carreta cubierta sólida"] = {
1238507,
},
["Agregar cuadro \"Cañón del amanecer\""] = {
1238508,
},
["Recoger estante de madera sólido"] = {
1238509,
},
["Recoger pozo de construcción sólida"] = {
1238510,
},
["Recoger carretilla de madera sólida"] = {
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
["Recoger pilar interior de madera sólido"] = {
1238516,
},
["Recoger pared interior simple"] = {
1238517,
},
["Recoger puerta interior simple"] = {
1238519,
},
["Recoger pared estrecha interior simple"] = {
1238520,
},
["Recoger cómoda de Suramar"] = {
1238521,
},
["Recoger escritorio sin'dorei para estudiar"] = {
1238522,
},
["Recoger chimenea con colmillos"] = {
1238523,
},
["[DNT] [AUTOGEN] Collect Orgrimmar Interior Wall - DO NOT USE"] = {
1238524,
},
["Recoger telaraña de techo"] = {
1238525,
},
["Recoger telaraña con forma de tienda"] = {
1238526,
},
["Recoger telaraña colgante pequeña"] = {
1238527,
},
["Recoger telaraña colgante grande"] = {
1238528,
},
["Recoger telaraña de pilar"] = {
1238529,
},
["Recoger tambor de Altamontaña grande"] = {
1238530,
},
["Recoger cerca de cuero tauren"] = {
1238531,
},
["Recoger poste de cerca tauren"] = {
1238532,
},
["Recoger olla de sopa tauren"] = {
1238533,
},
["Recoger maíz blanqueado seco"] = {
1238534,
},
["Recoger biblioteca abandonada"] = {
1238535,
},
["Inoculando polvo de Aln"] = {
1238538,
1239029,
1285991,
},
["Recoger farol de nave oscura"] = {
1238539,
},
["Recoger tambor ritual zandalari"] = {
1238542,
},
["Recoger aplique zandalari"] = {
1238543,
},
["Recoger lámpara de fuego craneal zandalari"] = {
1238544,
},
["Recoger cerca de Zuldazar"] = {
1238545,
},
["Recoger poste de cerca de Zuldazar"] = {
1238546,
},
["Recoger Akunda el Tapiz"] = {
1238547,
},
["Recoger tapiz zanchuli"] = {
1238548,
},
["[DNT] [AUTOGEN] Collect Partition Doorway (WMO) - DO NOT USE"] = {
1238549,
},
["[DNT] [AUTOGEN] Collect Partition Pillar (WMO) - DO NOT USE"] = {
1238550,
},
["Recoger cama de Karabor"] = {
1238551,
},
["Recoger biblioteca draénica"] = {
1238552,
},
["Recoger topiaria esférica draénica"] = {
1238553,
},
["Recoger cofre de almacenamiento draénico"] = {
1238556,
},
["Recoger luz draenetista colgante"] = {
1238557,
},
["Recoger brasero Hierro Negro"] = {
1238558,
},
["Recoger tienda de expedición Hierro Negro"] = {
1238559,
},
["Recoger bandeja de humano hambriento"] = {
1238560,
},
["Recoger libro de Tirisgarde \"Tempestad\""] = {
1238561,
},
["Recoger banco de madera orco"] = {
1238562,
},
["Recoger olla de Draenor"] = {
1238563,
},
["Recoger litera Roca Negra"] = {
1238564,
},
["Recoger caja fuerte Roca Negra"] = {
1238565,
},
["Recoger aplique de Orgrimmar"] = {
1238566,
},
["Recoger emblema de batalla de la Horda"] = {
1238567,
},
["Recoger expositor de armas Roca Negra"] = {
1238568,
},
["Recoger armamento forjado por orcos"] = {
1238569,
},
["Recoger biblioteca Lobo Gélido"] = {
1238570,
},
["Recoger brasero de señal de Durotar"] = {
1238571,
},
["Recoger brasero colgante de Durotar"] = {
1238573,
},
["Recoger poste de cerca orco"] = {
1238574,
},
["Recoger reposapiés Grito de Guerra"] = {
1238575,
},
["Recoger mesa redonda Lobo Gélido"] = {
1238576,
},
["Recoger estufa comunal orca"] = {
1238577,
},
["Recoger tablero de dardos hacha Lobo Gélido"] = {
1238578,
},
["Agregar cuadro \"El archimago caído\""] = {
1238579,
},
["Agregar cuadro \"El estudio final\""] = {
1238580,
},
["Escudo espinoso"] = {
1238581,
1238588,
},
["Agregar cuadro \"Una noche en el Dominio Enjoyado\""] = {
1238582,
},
["Recoger silla de respaldo alto élfica antigua"] = {
1238585,
},
["Recoger tótem de Altamontaña"] = {
1238586,
},
["Recoger brasero de Tótem del Trueno"] = {
1238587,
},
["Recoger canoa de Toro de Piedra"] = {
1238589,
},
["Recoger cesta de río blanqueada"] = {
1238590,
},
["Recoger tambor de Altamontaña pequeño"] = {
1238591,
},
["Collect [DNT] Tauren Hanging Brazier - DO NOT USE - new asset"] = {
1238592,
},
["Recoger brasero de adalid"] = {
1238593,
},
["Recoger red de Cuenca del Río"] = {
1238594,
},
["Recoger tarro de Cuenca del Río"] = {
1238595,
},
["Recoger cofre de almacenamiento tauren"] = {
1238596,
},
["Recoger cofre de almacenamiento Cuerno del Cielo"] = {
1238597,
},
["Recoger molino vertical tauren"] = {
1238598,
},
["Recoger estandarte de la Reina alma en pena"] = {
1238599,
},
["Recoger barril con anillos de Lordaeron"] = {
1238600,
},
["Recoger bote de añublo inerte"] = {
1238601,
},
["Recoger silla de madera de Tirisfal"] = {
1238602,
},
["Recoger silla con pinchos renegada"] = {
1238603,
},
["Recoger cajón rayado de Lordaeron"] = {
1238604,
},
["Recoger cajón rayado de Lordaeron abierto"] = {
1238605,
},
["Recoger farol de Lordaeron"] = {
1238606,
},
["Recoger farol colgante de Lordaeron"] = {
1238608,
},
["Recoger farol de fuego maldito"] = {
1238609,
},
["Recoger farol colgante de fuego maldito"] = {
1238610,
},
["Recoger mesa con tachuelas renegada"] = {
1238612,
},
["Recoger mesa de planificación de guerra renegada"] = {
1238613,
},
["Recoger mesa larga renegada"] = {
1238614,
},
["Recoger tienda de guerra renegada grande"] = {
1238615,
},
["Recoger tienda de guerra renegada pequeña"] = {
1238616,
},
["Recoger aplique de Lordaeron"] = {
1238618,
},
["Recoger aplique de fuego maldito"] = {
1238619,
},
["Recoger antorcha de Lordaeron"] = {
1238620,
},
["Recoger antorcha de fuego maldito"] = {
1238621,
},
["Recoger cofre con pinchos de Entrañas"] = {
1238622,
},
["Recoger expositor de armas con pinchos de Lordaeron"] = {
1238624,
},
["Recoger bandeja de langostas al estilo de Boralus"] = {
1238625,
},
["Balas de semilla"] = {
1238626,
1238630,
1238638,
1238642,
},
["Recoger cama zandalari dorada"] = {
1238627,
},
["Recoger banco de trol cansado"] = {
1238628,
},
["Recoger biblioteca de Gonk"] = {
1238629,
},
["Recoger palanquín zandalari"] = {
1238631,
},
["Recoger taburete de Zuldazar"] = {
1238632,
},
["Recoger forja de Dazar'alor"] = {
1238633,
},
["Recoger gong dorado de Bwonsamdi"] = {
1238634,
},
["Collect [DNT] Zuldazar Cook's Griddle - DO NOT USE"] = {
1238635,
1250577,
},
["Recoger ídolo de Rezan, loa de reyes"] = {
1238637,
},
["Recoger ídolo de Pa'ku, maestra de los vientos"] = {
1238639,
},
["Recoger tienda de mercado de Dazar'alor"] = {
1238641,
},
["Recoger máscara pequeña de Bwonsamdi, loa de las tumbas"] = {
1238643,
},
["Recoger altar de loa dorado"] = {
1238645,
},
["Collect [DNT] Zandalari Wall Shelf - DO NOT USE"] = {
1238646,
},
["Recoger mesa zandalari dorada"] = {
1238647,
},
["Unión con la naturaleza"] = {
1238648,
},
["Recoger tienda de Dazar'alor roja"] = {
1238649,
},
["Recoger tomo venthyriano de pecados imperdonables"] = {
1238650,
},
["Recoger ataúd de Rémol"] = {
1238651,
},
["Recoger tapa de ataúd de Rémol"] = {
1238652,
},
["Recoger cerca de Lordaeron"] = {
1238653,
},
["Recoger poste de cerca de Lordaeron"] = {
1238654,
},
["[DNT] [AUTOGEN] Collect Green Book of Runes - DO NOT USE"] = {
1238655,
},
["Recoger silla de madera con tachuelas"] = {
1238657,
},
["Recoger mesa de cocina pandaren"] = {
1238658,
},
["Recoger pared de piedra pandaren"] = {
1238659,
},
["Recoger taburete de cuna pandaren"] = {
1238661,
},
["Recoger mesa pandaren cuadrada"] = {
1238662,
},
["Recoger mesa de madera pandaren"] = {
1238663,
},
["Recoger cama de madera gilneana"] = {
1238664,
},
["Recoger banco gilneano"] = {
1238665,
},
["Recoger caldero gilneano"] = {
1238666,
},
["Recoger gallinero huargen"] = {
1238667,
},
["[DNT] [AUTOGEN] Collect Gilnean Problem Solver - Do Not Use - Updated Asset Available"] = {
1238668,
},
["Recoger barril de celebración gilneano"] = {
1238669,
},
["Recoger lámpara zandalari de piedra"] = {
1238670,
},
["Recoger máscara grande de Bwonsamdi, loa de las tumbas"] = {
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
["Voluntad lazoescarcha"] = {
1238680,
},
["Paso de éter"] = {
1238684,
},
["Festín de miseria"] = {
1238687,
1238725,
1249737,
},
["Esquirlas de vaciocristal"] = {
1238693,
},
["Surcarraíces: regreso"] = {
1238695,
},
["Barra de vaciocristal"] = {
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
["Inquisidor raro"] = {
1238718,
},
["Inquisidor legendario"] = {
1238722,
},
["Atuendo épico"] = {
1238723,
},
["Inquisidor común"] = {
1238724,
},
["Basilisco de escoria"] = {
1238729,
},
["Recoger silla de Orgrimmar"] = {
1238730,
},
["Recoger brasero rústico"] = {
1238731,
},
["Rajadura de esencia"] = {
1238737,
},
["[DNT] Vote To Abandon Stun Visual - LSH"] = {
1238738,
},
["Moldeaalmas"] = {
1238739,
},
["Danza de éter"] = {
1238741,
1238745,
1238748,
},
["Corte al tobillo"] = {
1238744,
},
["[DNT] Cosmetic Rutaani Holy Missile"] = {
1238746,
},
["Punzada al riñón"] = {
1238747,
},
["Puñalada al hígado"] = {
1238749,
},
["Recoger brasero elevado de Muro de Escarcha"] = {
1238752,
},
["Recoger carrito haranir sólido"] = {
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
["Recoger tocador encantado elegante"] = {
1238757,
},
["Efigie de hambruna"] = {
1238760,
},
["Emisión succionante"] = {
1238761,
1238762,
1238763,
},
["Lanza rajatierra"] = {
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
["Caldero de ecos"] = {
1238789,
},
["Abismos sobrecargados"] = {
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
["GRAN reloj descartable"] = {
1238804,
},
["[DNT] Sound - Sound Bus Override - Open World Player Sound Reduction"] = {
1238806,
},
["[DNT] Cosmetic Rutaani Use With Channel Hands Aura"] = {
1238808,
},
["Oculus demoníaco"] = {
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
["Tromba de ecos"] = {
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
["[DNT] Cosmetic Grovecrawler Spit Missile Dest"] = {
1238877,
},
["Rocío de niebla concentrado"] = {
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
["Bendición de la Dragona de Jade"] = {
1238901,
},
["Obra maestra"] = {
1238903,
1271387,
},
["[DNT] Emote WorkNoSheathe + Cloud"] = {
1238905,
},
["Devastación umbría"] = {
1238909,
},
["Cosechadora de restos"] = {
1238913,
},
["Botón rojo pequeño"] = {
1238914,
1238939,
1238940,
1246977,
},
["Compañero níveo diminuto"] = {
1238915,
},
["[DNT] Flying Enabled"] = {
1238916,
},
["Recoger mesa de noche de Orgrimmar"] = {
1238933,
},
["Recoger cofre de madera resistente"] = {
1238935,
},
["Recoger sillón encantador amplio"] = {
1238936,
},
["Recoger alacena reforzada con hierro"] = {
1238937,
},
["Recoger chimenea de Recinto del Disparo Certero"] = {
1238938,
},
["Invocar trampa goblin"] = {
1238941,
},
["Misil trampa"] = {
1238942,
1238952,
1238953,
},
["Cólera de Aln'hara"] = {
1238946,
1239054,
},
["Recoger piedra lunar de tejesueños rúnica"] = {
1238948,
},
["Recoger escritorio de madera de trabajador"] = {
1238949,
},
["[DNT] [AUTOGEN] Collect Cornerstone 02 - DO NOT USE"] = {
1238950,
},
["Derritehuesos"] = {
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
},
["DNT Rally Portal"] = {
1238965,
},
["Juramento vengativo"] = {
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
["Recoger bayas"] = {
1239001,
1247920,
1247941,
},
["[dnt] Cosmetic - Fly and Use"] = {
1239005,
},
["Recoger cama con colmillos de Orgrimmar"] = {
1239012,
},
["Recoger espejo de pie reforzado con hierro"] = {
1239013,
},
["Recoger ventana opaca de Suramar"] = {
1239014,
},
["Recoger ventana de Suramar elaborada"] = {
1239015,
},
["Recoger ventana ocre octagonal"] = {
1239016,
},
["Recoger ventana ocre de hidromielería"] = {
1239017,
},
["Recoger ventana ocre ornamentada"] = {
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
["Radiación del Vacío"] = {
1239036,
1239037,
1239039,
},
["Channeling (DNT)"] = {
1239042,
1239043,
},
["Estanque de salmones"] = {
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
["Ramo delicioso"] = {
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
["Aspecto del final"] = {
1239080,
1239111,
1239112,
1239119,
1239128,
1239129,
1239167,
1239183,
},
["Arma inferior"] = {
1239091,
1239276,
1239282,
},
["Traslocador de la Guardia de las Sombras"] = {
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
["Algo no anda bien"] = {
1239126,
},
["Tranquilización cósmica"] = {
1239134,
},
["Quemadura cósmica"] = {
1239137,
},
["Oleada vacioluz"] = {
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
["Pequeño Daz'ti"] = {
1239142,
},
["Conclusión crítica"] = {
1239144,
},
["¿Saco el hacha?"] = {
1239145,
1239147,
},
["Invitado de Zul'Aman"] = {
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
["Bendición: Astucia de Halazzi"] = {
1239158,
1239217,
1239293,
},
["Recoger pared interior de Bel'ameth"] = {
1239159,
},
["Recoger pilar interior redondo de Bel'ameth"] = {
1239160,
},
["Recoger puerta interior de Bel'ameth"] = {
1239161,
},
["Recoger pared estrecha interior de Bel'ameth"] = {
1239162,
},
["Bendición: Vendaval de Akil'zon"] = {
1239164,
1239215,
1239292,
},
["Derrame elemental"] = {
1239170,
},
["Bendición: Permaardor de Jan'alai"] = {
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
["Bendición: Permaardor"] = {
1239178,
},
["Tempestuoso"] = {
1239182,
},
["Recoger pilar interior redondo de Lunargenta"] = {
1239185,
},
["Teleport Clone Behind (DNT)"] = {
1239189,
},
["Recoger pared estrecha interior de Lunargenta"] = {
1239192,
},
["Recoger pared interior de Lunargenta"] = {
1239193,
},
["Pintar"] = {
1239195,
1257125,
},
["<DNT> Learn 1st and 2nd Durable Information Storage Container Abilities"] = {
1239198,
},
["Atadura cósmica"] = {
1239211,
1239213,
},
["Resguardo frenético"] = {
1239216,
},
["Desafiar la gravedad"] = {
1239219,
},
["Tormenta frenética"] = {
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
["Cruz del conquistador"] = {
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
["Celo del Vacío"] = {
1239268,
1239270,
1249246,
1258074,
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
["Recoger manzanas"] = {
1239300,
},
["Aroma cautivador"] = {
1239302,
1239349,
},
["Recoger suministros"] = {
1239303,
},
["Repartir suministros"] = {
1239304,
},
["Lanzar elixir"] = {
1239306,
},
["Lanzar elixir (impacto)"] = {
1239308,
},
["Ruptura entrópica"] = {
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
["Sangre de Aspore"] = {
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
["Recoger forja de Muro de Escarcha"] = {
1239337,
},
["Recoger brasero de señal ancestral"] = {
1239338,
},
["Recoger solucionador de problemas gilneano"] = {
1239339,
},
["Recoger enrejado de noble gilneano"] = {
1239340,
},
["Recoger enrejado rosa en arco"] = {
1239342,
},
["Recoger pared de piedra gilneana"] = {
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
["Céfiro gravitacional"] = {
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
["Montar bola de nieve"] = {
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
["Recoger farol de humo de Bradensbrook"] = {
1239402,
},
["Recoger pozo espinoso de Bradensbrook"] = {
1239404,
},
["Hold Sack [DNT]"] = {
1239411,
},
["Teleport Phase 4"] = {
1239417,
},
["Sobrecargar extractor..."] = {
1239418,
1239419,
},
["¡Aplástenlo!"] = {
1239426,
1239427,
},
["Recoger cepo gilneano"] = {
1239430,
},
["Recoger tienda de expedición de Mechasur"] = {
1239431,
},
["Collect [DNT] Smoke Sconce - DO NOT USE - new asset"] = {
1239432,
},
["Recoger baño de lobitos"] = {
1239433,
},
["Recoger mesa de madera gilneana"] = {
1239434,
},
["Recoger estante de pared gilneano"] = {
1239435,
},
["Recoger mecedora gilneana"] = {
1239436,
},
["Recoger cerca de madera en declive"] = {
1239437,
},
["Recoger banco de Bel'ameth"] = {
1239438,
},
["[DNT] [AUTOGEN] Collect Ornamental Kaldorei Glaive - DO NOT USE - new asset coming"] = {
1239439,
},
["Recoger brasero de templo élfico"] = {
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
["Partida ígnea"] = {
1239447,
1248467,
1248468,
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
["Faz real"] = {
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
["Cromi aparece"] = {
1239496,
},
["Lira abandonada"] = {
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
["Phase 1,2,3 Corpses"] = {
1239501,
},
["Disparo de plata"] = {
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
["Dibujar la esencia"] = {
1239513,
},
["Embate de éter"] = {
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
["Recoger puerta interior de Lunargenta"] = {
1239527,
},
["¡Un portal aparece!"] = {
1239530,
1239712,
},
["Niebla tenue"] = {
1239531,
1239532,
1247638,
1247639,
},
["Desperdicio cósmico"] = {
1239533,
},
["Cromi se va"] = {
1239534,
},
["Segunda cosecha"] = {
1239537,
},
["Devorar: Sello de llamas"] = {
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
["Aplastar cráneos"] = {
1239575,
},
["Marchitamiento sostenido"] = {
1239577,
},
["Inamovible"] = {
1239581,
},
["Frostmourne RP Credit [DNT]"] = {
1239584,
},
["[DNT] Fire: Line Wall"] = {
1239600,
},
["Llevar cuenco de pescado"] = {
1239605,
1250000,
},
["[DNT] Cosmetic Bonfire Aura"] = {
1239607,
1257705,
},
["Prognosis rápida"] = {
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
["Recoger lámpara lunar de filigrana"] = {
1239613,
},
["Recoger glorieta de madera"] = {
1239614,
},
["Recoger fuente de piedra"] = {
1239615,
},
["Recoger adoquín redondo de Elwynn"] = {
1239616,
},
["Recoger adoquín de Elwynn"] = {
1239617,
},
["Recoger par de adoquines de Elwynn"] = {
1239618,
},
["Recoger conjunto de adoquines de Elwynn"] = {
1239619,
},
["Combat Phase - Void Decal 02 [DNT]"] = {
1239621,
},
["Imbuida de luz"] = {
1239622,
},
["Recoger mesa de bar de madera tallada"] = {
1239623,
},
["Quitar suministros"] = {
1239642,
},
["Locura de luz"] = {
1239648,
1242550,
1243188,
},
["Besos impetuosos"] = {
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
["Recoger escritorio de burócrata de Orgrimmar"] = {
1239679,
},
["Recoger chimenea de maresabio"] = {
1239680,
},
["Partir en dos"] = {
1239681,
},
["Machacadora de luximadera"] = {
1239684,
},
["Lanzar machacadora de luximadera"] = {
1239685,
},
["Alma demoníaca desenfrenada"] = {
1239689,
},
["¡Otro portal aparece!"] = {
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
["Flagelo de alma"] = {
1239714,
1269049,
},
["Cristal de recuerdos k'areshi"] = {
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
["Portal titilante"] = {
1239725,
1239752,
1256937,
},
["Poseer muebles"] = {
1239730,
1239734,
1239968,
1247401,
1247402,
},
["Vórtice de floraluz"] = {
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
["Invocar portal titilante"] = {
1239749,
},
["¡TORMENTA DE PORTALES!"] = {
1239753,
},
["Alma horadada"] = {
1239754,
1239757,
1239758,
1239761,
},
["Paso del alma"] = {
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
["Barrido arcano"] = {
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
["Saludar a un jugador"] = {
1239781,
},
["[DNT] Teleport to Oribos"] = {
1239784,
1239785,
},
["Recuerdo destrozado de los naaru"] = {
1239790,
},
["Machaque místico"] = {
1239792,
},
["Alentar a un jugador"] = {
1239801,
},
["Tierra terraformada"] = {
1239802,
1239804,
},
["Vórtice quemaluz"] = {
1239806,
},
["Recoger cama de plumas de Shala'nir"] = {
1239813,
},
["Recoger cerca de piedra kaldorei"] = {
1239814,
},
["Recoger poste de cerca de piedra kaldorei"] = {
1239815,
},
["Recoger asiento acolchado kaldorei"] = {
1239816,
},
["Recoger mesa redonda élfica"] = {
1239817,
},
["Recoger estante de pared kaldorei"] = {
1239818,
},
["Recoger tesoro kaldorei"] = {
1239819,
},
["Recoger barril de Bel'ameth"] = {
1239820,
},
["Cólera del celador"] = {
1239821,
1260581,
},
["Fuegoluz"] = {
1239824,
1239825,
1256260,
},
["Recoger farola de luna creciente"] = {
1239827,
},
["Rayos de fuegoluz"] = {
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
["Golpe aéreo"] = {
1239855,
1239856,
1282766,
},
["Crioleada"] = {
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
["[DNT] Nature Casting"] = {
1239898,
},
["Talismán de destreza"] = {
1239930,
1239931,
},
["Talismán de salvajismo"] = {
1239932,
1239933,
},
["Talismán de adaptabilidad"] = {
1239935,
1239936,
},
["Gran talismán de murciélago"] = {
1239937,
1239938,
},
["Gran talismán de mangosta"] = {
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
["Ráfaga desatada"] = {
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
["Foco desatado"] = {
1239973,
1239974,
},
["Torreta del Vacío"] = {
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
["Bendición del juramentado"] = {
1240000,
1240578,
},
["[Do not use]Check melee or Enforcer"] = {
1240001,
},
["Barrera del juramentado"] = {
1240002,
},
["Jabalí vil Colmillo de la muerte desguarnecido"] = {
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
["Preparar caldero para frascos de Midnight"] = {
1240019,
1240195,
},
["Palabra de sanación: gloria"] = {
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
["Recoger enrejado arathi sobrecrecido"] = {
1240035,
},
["Recoger fuente corrompida por el Vacío"] = {
1240036,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Special_TeleportPad01.m2"] = {
1240037,
},
["Recoger enfoque de sagrario de Lunargenta"] = {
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
["[DNT]Solution Display Filter Aura"] = {
1241034,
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
["Ventana de construcción: Caldero para frascos de Midnight"] = {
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
["Lluvia de luz"] = {
1240098,
1240100,
1240152,
1260602,
1260603,
1260612,
},
["Bombas de tiempo"] = {
1240102,
},
["Mención de los Rajani"] = {
1240103,
},
["Llama la atención"] = {
1240110,
},
["Redirección arcana"] = {
1240115,
},
["11.2 Delves - Ethereals01 - V04 - Stuck in Pit Guidance (Hufton)"] = {
1240117,
},
["Invocar botín"] = {
1240118,
},
["Invocar clon de las sombras"] = {
1240119,
},
["Drenar polaris"] = {
1240123,
},
["[DNT] Faerin and Eitrig [FAE] [TLS] temp convo"] = {
1240125,
},
["Self Screen Shake - Strong + Chat Emote + Boss Spawn"] = {
1240128,
},
["Enchant Visual - Test - RONQ"] = {
1240130,
},
["Self Screen Shake - Weak"] = {
1240132,
},
["Self Screen Shake - Weak + ChatEmote"] = {
1240133,
},
["Combinación de fragmentos titánicos"] = {
1240134,
1245245,
1245252,
1245271,
},
["Self Screen Shake - Medium + ChatEmote"] = {
1240135,
},
["Self Screen Shake - Medium"] = {
1240136,
},
["Influenciado por el Vacío"] = {
1240138,
},
["[DNT] Heroic Spirit Healer Visual"] = {
1240147,
},
["Jarabe de destripador"] = {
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
["Sangrepétrea"] = {
1240171,
1240227,
1332071,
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
["Tallado estelar"] = {
1240188,
},
["Presencia en descomposición"] = {
1240190,
1240232,
},
["Soul Shear - NYI"] = {
1240192,
},
["Estallido volátil"] = {
1240199,
1263816,
},
["Mordisco de devorador"] = {
1240201,
1241532,
1241534,
},
["Bendición de visión del Vacío"] = {
1240202,
1241922,
},
["Rayo concentrado"] = {
1240203,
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
["[DNT] Heroic Spirit Healer"] = {
1240207,
},
["Golpes pulverizadores"] = {
1240210,
1240222,
1240257,
},
["Llama efímera"] = {
1240217,
},
["Piedra de hogar de Jefe de C.A.R.T.A. exprés"] = {
1240219,
},
["Preparar caldero para pociones de Midnight"] = {
1240225,
1240267,
},
["Enjambristas natovacío"] = {
1240229,
1240231,
1240321,
1240322,
1241525,
1241526,
1241942,
1241943,
},
["Ventisca despiadada"] = {
1240235,
},
["Rocío vigorizante"] = {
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
["Teletransporte de torturador"] = {
1240254,
},
["Feign Death [DNT]"] = {
1240256,
1250209,
},
["Midnight Potion Cauldron Tracker (DNT)"] = {
1240258,
},
["Recoger ventana de Fortesabio"] = {
1240268,
},
["Recoger farol azur flotante"] = {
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
["Recoger vela sin'dorei purificada"] = {
1240276,
},
["Recoger candelabro ornamentado de Lunargenta"] = {
1240277,
},
["Recoger farol flotante purificado"] = {
1240278,
},
["Desafío de Elune"] = {
1240283,
1240285,
},
["Desenfreno tembloroso"] = {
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
["Construir portal"] = {
1240320,
1248062,
},
["Visiones horribles"] = {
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
["Recoger cojín de Suramar naranja"] = {
1240354,
},
["Recoger cojín de Suramar rojo"] = {
1240355,
},
["Entropía refractada (rota)"] = {
1240356,
},
["Rayo de cristal de energía"] = {
1240362,
},
["Ping - Velen"] = {
1240369,
},
["Cosmetic Cosmic Missile"] = {
1240370,
},
["Cosmetic Cosmic Missile (Missile)"] = {
1240371,
1291100,
},
["Toque apestado"] = {
1240373,
},
["Arcane Missile On Bunny"] = {
1240374,
},
["Explosión por atracón"] = {
1240376,
},
["Imperiosidad"] = {
1240379,
},
["Potenciación imperiosa"] = {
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
["Tejido de locura"] = {
1240394,
},
["Aliento hediondo"] = {
1240395,
1240397,
},
["Cancel Elemental Auras [DNT]"] = {
1240402,
},
["Mirada de la Madre Relámpago"] = {
1240406,
},
["Oración de la Madre Relámpago"] = {
1240407,
},
["Espira bendecida por el relámpago"] = {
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
["Aparición de clon de las sombras"] = {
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
["Invocar sala de desafíos"] = {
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
["Recoger silla de Orgrimmar con respaldo alto"] = {
1240463,
},
["Recoger estante de madera reforzado con hierro"] = {
1240464,
},
["Recoger alfombra de cuero cosida"] = {
1240465,
},
["Ni un paso atrás"] = {
1240533,
},
["Niebli"] = {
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
["Recoger guirnalda de luces goblin elegantes"] = {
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
["Krolusco perlescente"] = {
1240632,
},
["[DNT-TEST] Happy Balloon Day! (LSH COPY)"] = {
1240644,
},
["Destrucción de pilar"] = {
1240693,
},
["Aguja arcana de sastre de maná"] = {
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
["Placa etérea"] = {
1240725,
1241382,
},
["[DNT] Prelaunch 03 Boss Event"] = {
1240740,
},
["Recoger mesa de madera de Bel'ameth"] = {
1240743,
},
["[DNT] [AUTOGEN] Collect Amirdrassil Stool - DO NOT USE - new asset"] = {
1240744,
},
["Recoger tienda de fabricante de Bel'ameth"] = {
1240746,
},
["Void Shard Visual [DNT]"] = {
1240747,
},
["Ride (DNT)"] = {
1240753,
},
["Quemadura de magia"] = {
1240754,
1240756,
1240763,
1240765,
},
["[Do not use]Breath Noose"] = {
1240766,
},
["Tirón de vid de planta marchita"] = {
1240769,
},
["Eliminar hongos"] = {
1240775,
},
["Agitador de la vileza"] = {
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
["Recoger tienda pequeña de Bel'ameth"] = {
1240787,
},
["Recoger taburete de madera pequeño"] = {
1240788,
},
["Recoger mesa de madera cubierta grande"] = {
1240789,
},
["Recoger mesa de noche de madera pequeña"] = {
1240790,
},
["Recoger cajón de madera tallado"] = {
1240791,
},
["Recoger expositor de armas sólido"] = {
1240792,
},
["Recoger portavelas de madera"] = {
1240793,
},
["Recoger mesa de madera sólida grande"] = {
1240794,
},
["Recoger tomo enano ornamentado"] = {
1240795,
},
["Recoger cajón de madera tallado abierto"] = {
1240796,
},
["Recoger aplique lunar de filigrana"] = {
1240797,
},
["Recoger aplique de Forjatiniebla"] = {
1240798,
},
["Channel: Cosmic Void Books Flying [DNT]"] = {
1240799,
},
["Zarpas pútridas"] = {
1240802,
},
["Embate energizado"] = {
1240811,
1240820,
1240821,
1240837,
},
["Chillido abisal"] = {
1240828,
},
["Dummy Ping, conditioned [DNT]"] = {
1240829,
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
["Invocación de fase"] = {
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
["Portal intermitente"] = {
1240991,
1240995,
},
["Mareo arcano"] = {
1240993,
},
["Poder gratuito"] = {
1240999,
},
["Create Item - Outsider's Gear [DNT]"] = {
1241001,
},
["Snowball Despawn Effect"] = {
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
["Levantar caído"] = {
1241033,
},
["Vida extendida"] = {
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
["¡Se acercan refuerzos!"] = {
1241048,
},
["[DNT] Prelaunch 04 Boss Event"] = {
1241052,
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
["Atiborrador transportado"] = {
1241070,
},
["Acariciar animal"] = {
1241073,
},
["Último almuerzo de Sthaarbs"] = {
1241076,
},
["Ofrenda del asesinato"] = {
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
["Resolución del Niuzao"] = {
1241097,
1241109,
},
["Destreza asesina"] = {
1241101,
},
["You Can Leave [DNT]"] = {
1241110,
1289288,
},
["Advertencia de abandono"] = {
1241111,
},
["Flickering Waygate Teleport"] = {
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
["Una época más segura"] = {
1241138,
},
["Gore Burst [DNT]"] = {
1241145,
},
["Covered in Gore [DNT]"] = {
1241146,
},
["Acometida rancia"] = {
1241155,
1241176,
1241249,
},
["Interrogation (DNT)"] = {
1241156,
1241158,
},
["Gritos de los malditos"] = {
1241157,
1241160,
1241161,
1241177,
},
["Pluma de Luz"] = {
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
["Uso de fuerza"] = {
1241164,
},
["Depósito del Vacío: Pergaminos del Vacío"] = {
1241165,
1241166,
},
["Peste virulenta (erupción)"] = {
1241167,
},
["Peste aterradora (erupción)"] = {
1241171,
},
["Recoger farola en brote"] = {
1241181,
},
["Recoger banco corto de Orgrimmar"] = {
1241183,
},
["Recoger cajón reforzado con hierro"] = {
1241184,
},
["Recoger mesa de madera resistente al clima"] = {
1241185,
},
["Recoger banco de madera revestido de cuero"] = {
1241186,
},
["Ofrenda de restauración"] = {
1241187,
},
["Reshii fortificada"] = {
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
["Recoger guirnalda de luces de Boralus"] = {
1241202,
},
["Recoger banco de cuero acogedor"] = {
1241203,
},
["Recoger biblioteca grande de Orgrimmar"] = {
1241204,
},
["Recoger alfombra de cuero pequeña"] = {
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
["Hongoxplosión"] = {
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
["Inoculación explosiva"] = {
1241220,
},
["[DNT] Summon Vision of Self"] = {
1241222,
},
["Asalto supurante"] = {
1241223,
},
["Frenesí sanguinario"] = {
1241226,
},
["Ajuar de tejido arcano"] = {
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
["Bastón de señor aojador"] = {
1241235,
},
["[DNT] Two Stacks"] = {
1241236,
},
["[DNT] One Stacks"] = {
1241237,
},
["12.0 Delves - DevouringHost01 - V01 - Carry Object: Summon (Hufton)"] = {
1241256,
},
["[DNT] Brain Channel - Leaning forward/down, Inspecting"] = {
1241259,
},
["[DNT] Grab"] = {
1241261,
},
["Cuadriga OC91"] = {
1241263,
},
["[DNT] Prelaunch 15 Boss Event"] = {
1241264,
},
["[DNT] Prelaunch 16 Boss Event"] = {
1241266,
},
["Cólera vacioluz"] = {
1241267,
1241268,
},
["Escamas espinadas"] = {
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
["Brasas de Belo'ren"] = {
1241282,
},
["Pick Aura [DNT]"] = {
1241284,
},
["Filovacío"] = {
1241285,
1245412,
1245414,
},
["Audacia de tejido arcano"] = {
1241289,
1241467,
},
["[DNT] Maintain Advert - Converse with Me"] = {
1241290,
},
["Luz en caída"] = {
1241291,
1241292,
1241293,
},
["Excavación arcana"] = {
1241294,
1241297,
1241307,
1241310,
1241312,
1241330,
},
["Visión de la verdadera vocación"] = {
1241295,
},
["Rajadura arremetedora"] = {
1241298,
1241299,
1241308,
1241309,
},
["Escudoarcano"] = {
1241303,
1255450,
},
["Cápsula de energía devorada"] = {
1241314,
},
["[DNT] OC Delve Belt Initial Setting"] = {
1241315,
},
["Vacío en caída"] = {
1241317,
1241339,
1241340,
1241834,
1250982,
1250993,
1250994,
},
["Recoger barril con anillos pinchudo"] = {
1241323,
},
["Piedra de legado de la verdadera vocación - Visión"] = {
1241327,
},
["[DNT] Prelaunch 05 Boss Event"] = {
1241332,
},
["Caída mortal"] = {
1241333,
1241875,
1246709,
},
["Enterramiento sacudepolvo"] = {
1241334,
1241336,
1241337,
1241342,
1241343,
1241344,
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
["Visión de la guía de la diosa"] = {
1241353,
},
["[DNT] Prelaunch 18 Boss Event"] = {
1241364,
},
["Recoger plataforma de vigas de Ventormenta"] = {
1241365,
},
["Legion Invasion Spawn"] = {
1241366,
},
["Piedra de hogar demoníaca"] = {
1241367,
},
["Faro del caos"] = {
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
["Recoger plataforma redonda de Ventormenta"] = {
1241383,
},
["Recoger plataforma grande de Ventormenta"] = {
1241384,
},
["Recoger plataforma pequeña de Ventormenta"] = {
1241385,
},
["Recoger plataforma en ángulo de Ventormenta"] = {
1241386,
},
["Recoger plataforma de vigas de Lunargenta"] = {
1241387,
},
["Recoger plataforma grande de Lunargenta"] = {
1241388,
},
["Recoger plataforma pequeña de Lunargenta"] = {
1241389,
},
["Recoger plataforma en ángulo de Lunargenta"] = {
1241390,
},
["Recoger plataforma redonda de Lunargenta"] = {
1241391,
},
["Recoger plataforma de vigas de Bel'ameth"] = {
1241392,
},
["Recoger plataforma grande de Bel'ameth"] = {
1241393,
},
["Recoger plataforma pequeña de Bel'ameth"] = {
1241394,
},
["Recoger plataforma en ángulo de Bel'ameth"] = {
1241395,
},
["Recoger plataforma redonda de Bel'ameth"] = {
1241396,
},
["Recoger plataforma de vigas de Orgrimmar"] = {
1241397,
},
["Recoger plataforma redonda de Orgrimmar"] = {
1241398,
},
["Recoger plataforma grande de Orgrimmar"] = {
1241399,
},
["Recoger plataforma pequeña de Orgrimmar"] = {
1241400,
},
["Recoger plataforma en ángulo de Orgrimmar"] = {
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
["Atributos"] = {
1241417,
1313331,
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
["Golpe de luto"] = {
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
["No Highlight Exclusion Aura [DNT]"] = {
1241516,
},
["Vacío de la Fuente Oscura"] = {
1241518,
},
["Abriendo portales a ciudades capitales"] = {
1241527,
},
["Intuición aguda"] = {
1241530,
},
["Fe ardiente"] = {
1241531,
},
["Sueño encantado"] = {
1241536,
1241539,
},
["Tañido celestial"] = {
1241542,
},
["Bendiciones de la Fuente del Sol"] = {
1241545,
1241552,
1241653,
},
["Entrenamiento estratégico de la Daga Crepuscular"] = {
1241557,
1249102,
},
["Active Ambush [DNT]"] = {
1241561,
},
["El Baluarte Crepuscular"] = {
1241564,
},
["Oleada de nochemarchita"] = {
1241565,
1241568,
1241572,
},
["Ambush Blocker [DNT]"] = {
1241566,
},
["Golpe espiritual"] = {
1241575,
1241578,
1241587,
},
["Blood Elf - Hold Void Crystal [DNT]"] = {
1241579,
},
["Emboscada ensañada"] = {
1241591,
},
["Escupitajo arcano"] = {
1241596,
},
["Mordeduras infecciosas"] = {
1241598,
1241628,
},
["Determinación vindicativa"] = {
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
["Listo para entrar a Tazavesh, el Mercado Velado"] = {
1241604,
1241859,
1241861,
},
["Barrera maldita"] = {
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
["Edicto de vacioluz"] = {
1241640,
1241678,
},
["Salto arrasador"] = {
1241641,
1241644,
1241647,
},
["Edicto de Luz"] = {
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
["Conjunto: Costura carmesí de Lana'thel"] = {
1241657,
},
["Irritación de sombra"] = {
1241658,
},
["11.2 - Renown - Renown UI Unlock"] = {
1241660,
},
["12.0 Delves - DevouringHost01 - V01 - Injured Solider: Spawn Spell (Hufton)"] = {
1241673,
},
["Sermones sobre sabiduría"] = {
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
["Embate de garrasombría"] = {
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
["Alas de la libertad"] = {
1241704,
},
["Marcha de la locura"] = {
1241707,
1244158,
},
["Corpses Phase 4"] = {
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
["Hocicote vil oxitallo"] = {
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
["Hocicote vil crepusculino"] = {
1241756,
},
["Ofrenda del pacto"] = {
1241757,
},
["Perspicacia ingeniosa"] = {
1241759,
},
["Hocicote vil pelorrancio"] = {
1241760,
},
["Precisión del dracohalcón"] = {
1241761,
},
["Enfoque frenético"] = {
1241762,
},
["Hocicote vil cuernosucio"] = {
1241763,
},
["Tenacidad de la naturaleza"] = {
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
["Garra bendecida por la luz"] = {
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
["Obelisco cronodistorsionado de presteza"] = {
1241820,
},
["Esfera de mar"] = {
1241823,
},
["Obelisco cronodistorsionado de restauración"] = {
1241825,
},
["Obelisco cronodistorsionado del asesinato"] = {
1241826,
},
["[DNT] Give me your buff!"] = {
1241827,
},
["Zancadas marítimas"] = {
1241830,
},
["Entrenamiento de reacción de la Daga Crepuscular"] = {
1241835,
},
["Área de Luz"] = {
1241838,
1241840,
},
["\"Ardiendo\""] = {
1241839,
},
["Área de Vacío"] = {
1241841,
1241845,
},
["Esencia de Aln'hara"] = {
1241846,
1259755,
1259762,
},
["Reflejos rápidos"] = {
1241851,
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
["Forma de Luz"] = {
1241878,
1244536,
},
["Atrapado por sorpresa"] = {
1241884,
},
["[DNT] Kobyss Movement Speed Boost - Cosmetic"] = {
1241885,
},
["Reflejos demorados"] = {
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
["Llevando una saeta de balista"] = {
1241928,
},
["Vista del Vacío"] = {
1241929,
},
["Problemas en el portal"] = {
1241931,
},
["Convergencia de vacioluz"] = {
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
["Buscar aliados"] = {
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
["Bendición reponedora"] = {
1241952,
},
["Q04b - First Aln'haran Tear collapsed - Kill Credit with Label to Player Only [DNT]"] = {
1241953,
},
["Orbe reponedor"] = {
1241956,
},
["Ofrenda de brutalidad"] = {
1241957,
},
["Jump Down [DNT]"] = {
1241960,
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
["Credit: Injured Allies Observed [DNT]"] = {
1241970,
},
["Buscar enemigos"] = {
1241971,
},
["Buscar a los capturados"] = {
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
["Bomba de tiempo kareshi"] = {
1241991,
1242024,
1242033,
},
["Péndola de Luz"] = {
1241992,
1242093,
1242232,
1263430,
},
["Ofrenda del contendiente"] = {
1241993,
},
["Detección de línea"] = {
1241994,
},
["Ecos del sino"] = {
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
["Conflagración repentina"] = {
1242009,
},
["Brasa explosiva"] = {
1242010,
1246574,
},
["Carne calcinada"] = {
1242011,
},
["Alardiente invocado"] = {
1242012,
},
["[DNT] Fade"] = {
1242014,
1244256,
},
["[DNT] 11.1.7 Diablo Promo Treasure Goblin - Affix - Health Globes - Bunny"] = {
1242015,
},
["Estréllame"] = {
1242017,
},
["Lanza de explosombras"] = {
1242028,
1242041,
1242045,
1242048,
1242070,
},
["Estremecimientos ominosos"] = {
1242030,
},
["Ecos gemelos"] = {
1242031,
1242759,
},
["[DNT] Inscribed Oar"] = {
1242037,
},
["Ofrenda del Vacío"] = {
1242042,
},
["Frenesí de oro de tontos"] = {
1242043,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_Gourd01.m2"] = {
1242052,
},
["Recoger calabazas huecas de Harandar"] = {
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
["Recoger calabacino de agua de manantial con tapón"] = {
1242058,
},
["Recoger estante de hierbas haranir"] = {
1242059,
},
["Recoger rueda para moler de Forjatiniebla"] = {
1242063,
},
["Recoger sierra de mesa de los Hierro Negro"] = {
1242064,
},
["Recoger biblioteca de Forjaz"] = {
1242065,
},
["Recoger biblioteca pequeña de Forjaz"] = {
1242066,
},
["Recoger farola de Roca Negra"] = {
1242067,
},
["Recoger rotonda imbuida de luz"] = {
1242068,
},
["Agresión intensificadora"] = {
1242072,
1242074,
},
["Recoger cuenco de pigmentos haranir rojizo"] = {
1242079,
},
["Recoger cuenco de pigmentos haranir anegado"] = {
1242080,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_PaintBowl03.m2"] = {
1242081,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_PaintBowl04.m2"] = {
1242082,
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
["Recoger biblioteca de Kharanos"] = {
1242104,
},
["Recoger asiento de Forjaz robado"] = {
1242105,
},
["Recoger farol colgante de Thelsamar"] = {
1242106,
},
["Recoger mesa de madera de Forjaz"] = {
1242107,
},
["Recoger mesa cuadrada de Pico Tormenta"] = {
1242108,
},
["Recoger mesa enana redonda"] = {
1242109,
},
["Recoger mesa ornamentada de Forjaz"] = {
1242110,
},
["Recoger pozo Martillo Salvaje deteriorado"] = {
1242111,
},
["Recoger fuente Martillo Salvaje sobrecrecida"] = {
1242112,
},
["[DNT] Speed Boost - Fake - Warning"] = {
1242113,
},
["Tejido de sueños"] = {
1242114,
1242115,
1242116,
},
["Recoger candelabro de los Hierro Negro"] = {
1242117,
},
["Marea galvánica"] = {
1242118,
},
["Frenesí del despertar"] = {
1242119,
1242122,
1242125,
},
["Fuego de fénix"] = {
1242127,
1242129,
},
["Goal Area Trigger (DNT)"] = {
1242132,
},
["Devoración de alma"] = {
1242133,
},
["Tajo severo"] = {
1242135,
},
["[TEMP] Abundance - Enchanting - Combat Phase"] = {
1242141,
},
["Rayo de baño solar"] = {
1242149,
},
["[DNT] M loop 1 pre"] = {
1242150,
},
["[DNT] LT Shine before spawn"] = {
1242155,
},
["Secuelas de la Fuente del Alba"] = {
1242160,
},
["[dnt] Ethereal missile"] = {
1242166,
},
["Llevando auxilio"] = {
1242168,
},
["Bucle necrótico"] = {
1242172,
1242174,
1242175,
1242178,
1256194,
},
["Recoger cortina elegante recogida del lado derecho"] = {
1242176,
},
["Peste del celador de la luz"] = {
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
["Levantamiento salvaje"] = {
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
["Secuelas ardientes"] = {
1242208,
1242212,
1242222,
},
["Celaescarcha"] = {
1242228,
},
["Náuseas de teletransportación"] = {
1242233,
},
["Impaciencia de Nostwin"] = {
1242240,
},
["Propagación de la peste"] = {
1242244,
},
["Cronotravesía"] = {
1242245,
1243496,
},
["Vínculo potenciador"] = {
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
["Péndolas infundidas"] = {
1242260,
1282768,
1282776,
},
["Exploración de visión"] = {
1242263,
},
["Pielsombría robabrebaje"] = {
1242265,
},
["Alavacío real"] = {
1242272,
},
["Desaparecer necrófago menor"] = {
1242274,
},
["[DNT] No Flirting"] = {
1242275,
},
["Llamada de la Legión: Inquisidor infernal"] = {
1242276,
},
["[DNT] Air Tank Cosmetic"] = {
1242277,
},
["Ventilación sangrienta"] = {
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
["Recoger cristal etercargado grande"] = {
1242300,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Ritual_Crystal02_Floating.m2"] = {
1242301,
},
["Recoger cristal ambiental etercargado"] = {
1242302,
},
["Envoltura retorcida"] = {
1242303,
},
["Custom Hunt [DNT]"] = {
1242305,
},
["Disfraz de cultista crepuscular"] = {
1242307,
1246263,
},
["Oleada continua"] = {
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
["Recoger H.E.R.R.A.M.I.E.N.T.A.S. gnómicas"] = {
1242327,
},
["Recoger guardia gnomo autómata"] = {
1242328,
},
["Recoger pescagnomos industrial discontinuado"] = {
1242329,
},
["Recoger farola mecánica gnómica"] = {
1242330,
},
["Recoger plataforma de reclamación redundante"] = {
1242331,
},
["Recoger reflector colgante de Mecalópolis"] = {
1242332,
},
["Recoger distribuidor de sustento mecagnomo"] = {
1242333,
},
["Recoger megabobina de Tesla gnómica"] = {
1242334,
},
["Recoger bobina de Tesla gnómica"] = {
1242335,
},
["Recoger candelabro de Forjaz"] = {
1242336,
},
["Recoger emblema de acero de Forjaz"] = {
1242337,
},
["Recoger poste de cerca de Forjaz"] = {
1242338,
},
["Recoger cerca de Forjaz"] = {
1242339,
},
["Succionador de velocidad"] = {
1242340,
1242341,
1242342,
},
["Aumento atiborrado de almas"] = {
1242347,
},
["[DNT] Ping Compressed Air"] = {
1242348,
},
["Tsunami arcano"] = {
1242357,
1245422,
},
["Portal: Voidstorm Muster Point [DNT]"] = {
1242359,
1285019,
},
["Recoger lámpara de emergencia pequeña"] = {
1242361,
},
["Recoger lámpara de emergencia"] = {
1242362,
},
["Recoger lámpara de ojoluz de Mecalópolis"] = {
1242363,
},
["Recoger miniatura de sol artificial de Mecalópolis"] = {
1242364,
},
["Recoger lanzallamas de seguridad gnómica"] = {
1242365,
},
["Recoger sillón encantador"] = {
1242366,
},
["Recoger engranaje de C.A.S.A. grande"] = {
1242367,
},
["Llamada de la Legión: Despellejador infernal"] = {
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
["Robo de alma infernal"] = {
1242390,
},
["Llamada de la Legión: Carcelero infernal"] = {
1242391,
},
["Sean's Blocking Aura (DNT)"] = {
1242392,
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
["Quest Accept Conversation from Arator Guardian"] = {
1242435,
},
["Arremetida iracunda"] = {
1242453,
1242543,
},
["Lupas de precisión Ojo de mago"] = {
1242461,
},
["Lente cristalino de escriba thalassiano"] = {
1242462,
},
["Escrutinadores de texto impecables"] = {
1242463,
},
["Prisma rúnico thalassiano armonizado"] = {
1242464,
},
["Filo cubierto de Vacío"] = {
1242465,
1242466,
},
["Fascinando"] = {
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
["Vacuidad"] = {
1242492,
1242504,
1281403,
1281404,
1281408,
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
["Lanzar putrefacción"] = {
1242499,
1242501,
1314991,
},
["KristyTest"] = {
1242505,
},
["Piedra de hogar cósmica"] = {
1242509,
1261068,
},
["Fuera de la página"] = {
1242510,
1252945,
1252959,
1279802,
1286887,
1304315,
},
["Llamar al vueladunas"] = {
1242521,
1244891,
},
["Es una escoba"] = {
1242527,
},
["Invocación de acechador de distorsión"] = {
1242534,
},
["Ping Arator to Return from Quests"] = {
1242544,
},
["Garras fantasma"] = {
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
["Frenesí fauceoscura"] = {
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
["Plagueo"] = {
1242604,
},
["Obelisco cronodistorsionado de brutalidad"] = {
1242607,
},
["Obelisco cronodistorsionado del Vacío"] = {
1242609,
},
["Obelisco cronodistorsionado del contendiente"] = {
1242610,
},
["Obelisco cronodistorsionado del pacto"] = {
1242611,
},
["Añublo enfermizo"] = {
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
["Buscadores glaucos"] = {
1242648,
1258588,
},
["Aliento floraluz"] = {
1242664,
},
["AI Brain - Generic - NPCs Interact - Ad on Aura: ChannelCastDirected and Cower (Hufton)"] = {
1242665,
},
["Oscuridad descendente"] = {
1242666,
},
["Hojas sombrías"] = {
1242678,
1242681,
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
["Sincronizar armónicos"] = {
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
["Blood Elf Guard Shield Force Equip"] = {
1242746,
},
["Maleficio chupasangre potenciado"] = {
1242751,
1242754,
1242755,
1242760,
},
["Conducto indigno"] = {
1242752,
},
["Oleada de inundación"] = {
1242757,
1242761,
1242767,
1242785,
},
["Moldeaalmas mejorado"] = {
1242763,
},
["Latigazo cortante"] = {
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
["Paso del errante"] = {
1242775,
},
["Etéreo consumido"] = {
1242777,
1242780,
},
["Amenaza fantasma"] = {
1242779,
},
["Latigazo arcano"] = {
1242784,
},
["Atrio Umbrío - Día 1"] = {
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
["Llamas de Luz"] = {
1242803,
},
["Vientofuego efímero"] = {
1242804,
1242812,
},
["Recoger biblioteca baja de Orgrimmar"] = {
1242811,
},
["Recoger enrejado de madera sólido"] = {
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
["Imbuir energía reshii"] = {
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
["Jinete de esquifes"] = {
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
["[DNT] Siphon Energy"] = {
1242851,
},
["Flor de Aln'hara"] = {
1242855,
},
["Magulladura resonante"] = {
1242860,
1242868,
1242869,
1242887,
1242976,
1256331,
},
["Duda sembrada"] = {
1242862,
},
["Scritches and Scratches On Me (DNT)"] = {
1242863,
},
["AI Brains - DruidCatRake"] = {
1242870,
},
["Gritos de un cielo olvidado: An'xoth"] = {
1242875,
},
["Gravedad abisal"] = {
1242881,
},
["Sobrecargando extractor..."] = {
1242886,
},
["Pétalos crujientes"] = {
1242889,
1242890,
},
["[DNT] Take Fish"] = {
1242891,
1242892,
1242893,
1242894,
},
["Gritos de un cielo olvidado: An'zuq"] = {
1242895,
},
["Echo Spawn FX [DNT]"] = {
1242896,
},
["Gritos de un cielo olvidado: An'shuul"] = {
1242897,
},
["Implosión abisal"] = {
1242901,
},
["Maintain Summon [DNT]"] = {
1242902,
1302324,
},
["Nova de almas"] = {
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
["Bendición del capellán"] = {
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
["Expulsión sombría"] = {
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
["Mecatraje forjado con Luz"] = {
1243003,
},
["Perseverancia del ímpetu"] = {
1243005,
1243008,
},
["Aguijón desatado"] = {
1243010,
1243019,
1243023,
1243027,
},
["Velocidad depredadora"] = {
1243012,
},
["Choque de arena"] = {
1243017,
},
["Garfas gemelas"] = {
1243020,
},
["Furia de los dioses de la guerra"] = {
1243025,
},
["Recoger poste de cerca gnómico"] = {
1243031,
},
["Recoger cerca gnómica"] = {
1243032,
},
["Recoger cajón de movimiento perpetuo"] = {
1243033,
},
["Recoger barrilraíz atornillado"] = {
1243034,
},
["Recoger barrilraíz de autocierre"] = {
1243035,
},
["Recoger cajón mecánico pequeño"] = {
1243036,
},
["Recoger silla de tuercas"] = {
1243037,
},
["Recoger engranaje de C.A.S.A. pequeño"] = {
1243038,
},
["Recoger pila de engranajes gnómicos"] = {
1243039,
},
["Recoger recalibrador atómico desactivado "] = {
1243040,
},
["Recoger mecacofre de mecaalmacenamiento"] = {
1243041,
},
["Recoger expositor de armamento de Mecalópolis"] = {
1243042,
},
["Recoger hexamesa resistente"] = {
1243043,
},
["Recoger mesa larga revestida de cuero"] = {
1243044,
},
["Recoger cómoda de Orgrimmar abierta"] = {
1243045,
},
["Recoger espejo de pie del Ventajo"] = {
1243046,
},
["Recoger fuente del Ventajo"] = {
1243047,
},
["Recoger mesa de picnic de leñador"] = {
1243048,
},
["Recoger mesa larga resistente"] = {
1243049,
},
["Recoger mesa de bar del Ventajo"] = {
1243050,
},
["Recoger barril con anillos pinchudo abierto"] = {
1243051,
},
["Recoger cajón reforzado con hierro abierto"] = {
1243052,
},
["Reliquia colgada"] = {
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
["Espíritu fluido"] = {
1243104,
},
["Visión horrible"] = {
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
["Distorsiogarra incorpórea"] = {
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
["Zarpas radiantes"] = {
1243131,
},
["[DNT] Brain Channel - SitGround and Talk Breakable"] = {
1243132,
},
["Distorsiogolpe incorpóreo"] = {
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
["Zurra vengativa"] = {
1243140,
1243141,
1243142,
1243340,
},
["Cancelar aura: Fasenáutica"] = {
1243146,
},
["Caída en picada floreciente"] = {
1243149,
},
["Arrebato volátil"] = {
1243151,
1243351,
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
["Acompañado por Chana e Iz'ken"] = {
1243163,
},
["Falla de contención"] = {
1243165,
1243272,
},
["<DNT> Summon Chana"] = {
1243168,
},
["Bendición: Victoria de relajación"] = {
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
["Bendición: Transportabolsos de la victoria"] = {
1243175,
1273359,
},
["Bendición: Victoria del subterfugio"] = {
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
["Bendición: Caza de la simplicidad"] = {
1243185,
1273339,
},
["Bendición: Adaptación devota"] = {
1243186,
1277714,
},
["Bendición: Rendimiento asegurado"] = {
1243187,
},
["Bendición: Transportabolsos de la cacería"] = {
1243189,
},
["Bendición: La caza astuta"] = {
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
["Bendición: Llama optimista"] = {
1243196,
1273353,
},
["Bendición: Llama embelesadora"] = {
1243197,
1276099,
},
["Bendición: Transportabolsos de fuego"] = {
1243198,
1273361,
},
["Bendición: Llama crepitante"] = {
1243200,
1273395,
},
["Bendición: Cosecha célere"] = {
1243201,
1273405,
},
["Bendición: Cristal hambriento"] = {
1243202,
1273696,
},
["Bendición: Llama del progreso eterno"] = {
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
["Bendición: Guerra en las corrientes"] = {
1243206,
1273354,
},
["Bendición: Despojos de guerra"] = {
1243207,
1276107,
},
["Bendición: Transportabolsos de la guerra"] = {
1243208,
1273362,
},
["Bendición: Preparativos para la guerra"] = {
1243209,
1273399,
},
["Bendición: Abundancia permanente"] = {
1243210,
1273457,
1273519,
1273535,
},
["Bendición: Festín alocado"] = {
1243211,
1274138,
},
["Bendición: Experiencia de mandato"] = {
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
["Pegote oscuro"] = {
1243220,
1243270,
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
["Buscadores floraluz"] = {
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
["Explorar área"] = {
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
["Vereesa está cerca (Limpieza)"] = {
1243279,
},
["Entropía inestable"] = {
1243282,
},
["[DNT] Collect"] = {
1243303,
},
["Explosión de tormenta nula"] = {
1243304,
1243305,
},
["Bombing Run ClientScene"] = {
1243313,
},
["Aethas está cerca"] = {
1243321,
1243324,
},
["Introducción de K'aresh"] = {
1243322,
},
["Aethas está cerca (Limpieza)"] = {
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
["Pacto Solargenta"] = {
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
["Fasemiauta"] = {
1243343,
},
["Sacudida rompevelo"] = {
1243346,
1243347,
1243508,
1250171,
1250173,
},
["Fenómenos florales"] = {
1243352,
},
["Recoger estandarte del Distrito de los Enanos"] = {
1243353,
},
["Recoger bolsa de dormir grúmel"] = {
1243354,
},
["Recoger candelero con colmillos"] = {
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
["Recoger gran cortina de pared élfica"] = {
1243360,
},
["Recoger decantador de vino del Frontal de la Muerte"] = {
1243361,
},
["Recoger vinosolar thalassiano de autoservicio"] = {
1243362,
},
["[DNT] Solentino go home"] = {
1243363,
},
["[DNT] Phase Lost Creeper"] = {
1243364,
},
["Hackeo de lacayos I"] = {
1243365,
},
["Hackeo de lacayos II"] = {
1243366,
},
["Hackeo de lacayos III"] = {
1243367,
},
["[DNT] Excite Crowd Location Marker"] = {
1243378,
},
["[DNT] Targeting Trigger"] = {
1243382,
},
["¡Abono!"] = {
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
["Espiar al señor de las sombras Vesheen"] = {
1243399,
},
["[DNT] Ethereal Challenge Room - Initialization"] = {
1243401,
1252804,
},
["Furia resonante"] = {
1243405,
1243408,
1243447,
1255485,
1261976,
1262063,
1265855,
},
["Pasar a fase 02"] = {
1243406,
},
["Embestida devoradora"] = {
1243409,
1243470,
1243473,
},
["Pasar a fase 03"] = {
1243410,
},
["Golpe de lanza distorsionada"] = {
1243411,
},
["Pasar a fase final"] = {
1243420,
},
["Recoger cama de vapor gnómica"] = {
1243422,
},
["Recoger mesa con piñones gnómica"] = {
1243423,
},
["Recoger mesa de doble pilón"] = {
1243424,
},
["Recoger plato de fideos con menta y caramelo"] = {
1243425,
},
["Recoger taza de té de dracthyr elegante"] = {
1243426,
},
["Recoger frasco de cenizamiel decorativo"] = {
1243427,
},
["Recoger hogaza mineral cortada dórnica"] = {
1243428,
},
["Recoger ladrillo símil queso de hospitalidad terránea"] = {
1243429,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Food_CheeseBoard01.m2 - DO NOT USE - duplicate"] = {
1243430,
},
["Recoger almohada cilíndrica elegante"] = {
1243431,
},
["Teletransportación fásica"] = {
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
["Maestría en orbes"] = {
1243435,
1272960,
},
["Páginas explosivas"] = {
1243443,
1243446,
},
["Juramento de venganza"] = {
1243448,
},
["Convergencia de Vacío"] = {
1243453,
1247738,
1252112,
1270009,
1270263,
},
["[DNT] Piloting Warframe Creature - Maintain"] = {
1243465,
},
["[DNT] Piloting Warframe Creature - Summon"] = {
1243466,
},
["Manejando engranaje bélico"] = {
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
["Puré de papasapo"] = {
1243501,
1243521,
},
["Técnica de Aegwynn"] = {
1243507,
},
["Carga terminal"] = {
1243536,
1243541,
1243546,
1243614,
},
["Perspicacia rebosante"] = {
1243542,
},
["El Pacto Solargenta - Limpiar"] = {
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
["Agresión abrumadora"] = {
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
["Gravedad inversa"] = {
1243571,
1243577,
1243580,
1243581,
},
["Sombrolince del ocaso"] = {
1243582,
},
["Sobrestante forjado en el Vacío"] = {
1243589,
},
["Sombrolince feroz"] = {
1243593,
},
["Sombrolince acecharraíces"] = {
1243597,
},
["Sombrolince de marfil"] = {
1243598,
},
["Por el aire"] = {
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
["Recoger saco de dormir grúmel"] = {
1243650,
},
["Recoger silla de madera sólida alta"] = {
1243651,
},
["(DNT) NPC Ride Vehicle"] = {
1243652,
},
["Golpes ágiles"] = {
1243658,
},
["Voz resonante"] = {
1243660,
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
["Cazarrecompensas: Los cazadores de almas"] = {
1243675,
},
["Cazarrecompensas: Rey del Nexo Salhadaar"] = {
1243676,
},
["Cazarrecompensas: Tejeforjas Araz"] = {
1243677,
},
["Cazarrecompensas: Horrores de la forja"] = {
1243678,
},
["Cazarrecompensas: Dimensius, el Devoratodo"] = {
1243679,
},
["Cartera triunfante de crestalboradas de campeón"] = {
1243680,
},
["Paquete de celebración de crestalboradas de héroe"] = {
1243682,
},
["Conjunto glorioso de crestalboradas míticas"] = {
1243683,
},
["Cazarrecompensas: Tel'arión"] = {
1243684,
},
["Faltriquera de crestalboradas de veterano."] = {
1243685,
1272085,
},
["Cartera de crestalboradas de campeón"] = {
1243686,
},
["Paquete de crestalboradas de héroe"] = {
1243687,
},
["Espacio devastado"] = {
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
["Esporanado"] = {
1243728,
1243737,
},
["Dardo ligero"] = {
1243733,
},
["Título: \"Definitivamente no cultista\""] = {
1243738,
},
["Temblor interruptor"] = {
1243743,
},
["Permanent Feign Death (Desaturate, Void Dissolve)"] = {
1243745,
},
["Mancha gélida"] = {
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
["Recoger brasero de maná colgante"] = {
1243761,
},
["Visión de Halazzi"] = {
1243762,
1243764,
},
["Buscaesporas"] = {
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
["Farola mecánica gnómica"] = {
1243788,
},
["Cajón de movimiento perpetuo"] = {
1243793,
},
["Expositor de armamento de Mecalópolis"] = {
1243801,
},
["Distribuidor de sustento mecagnomo"] = {
1243803,
},
["Polen de revigorización"] = {
1243806,
},
["Bañándose en las aguas de Har'kuai"] = {
1243809,
},
["Gritos de angustia"] = {
1243811,
1243813,
1243819,
1255898,
},
["Abandonar engranaje bélico"] = {
1243816,
},
["Parapodio azhiccarano"] = {
1243818,
},
["Hablar con Halazzi"] = {
1243826,
1243827,
},
["Ácaro azhiccarano"] = {
1243828,
1243839,
1243849,
},
["(DNT) Kill Credit: Boat Destroyed (MA)"] = {
1243834,
},
["Festín acaroso"] = {
1243843,
},
["Erupción de Luz"] = {
1243852,
1282416,
},
["Construyendo fogata"] = {
1243855,
},
["Aggro Boss [DNT]"] = {
1243858,
},
["Immune to Daze [DNT]"] = {
1243865,
},
["Ruptura de vacioluz"] = {
1243866,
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
["Llamado de general forestal"] = {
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
["Tejido maléfico necrótico"] = {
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
["Tormenta de plumas fétidas"] = {
1243900,
1249474,
1249475,
1256157,
1256247,
},
["Poder azerothiano"] = {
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
["Temporal de invasión del Vacío"] = {
1243923,
},
["Jarabe de poder"] = {
1243926,
},
["Recoger cultivo de hongos de Zangar"] = {
1243930,
},
["Recoger banco de madera arqueado"] = {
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
["Vil Tallodumbre"] = {
1243961,
},
["Surco radiante"] = {
1243963,
1243967,
},
["Mojar la pluma"] = {
1243971,
},
["Tambores tocados por el vacío"] = {
1243972,
},
["Aplicar refuerzo para armadura de cazador del bosque"] = {
1243975,
1243976,
},
["Aplicar refuerzo para armadura de explorador thalassiano"] = {
1243977,
1243978,
},
["Aplicar refuerzo para armadura de caballero de sangre"] = {
1243979,
1243980,
},
["Fisura radiante"] = {
1243987,
},
["Fisura cegadora"] = {
1243988,
},
["Reflejo exacto de parpadeo de clon"] = {
1243990,
},
["Pluma de escritor inspirada"] = {
1243994,
},
["Singularidad arcana"] = {
1244001,
},
["Materiales del Frontal de la Muerte"] = {
1244005,
1259297,
},
["Cosechadora retorcida de la Guardia de las Sombras"] = {
1244007,
1246543,
1246544,
1246545,
1246868,
},
["Chaotic Nethergate"] = {
1244008,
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
["Brasas imperecederas"] = {
1244019,
1244022,
1272405,
},
["[DNT] Raid Warning - It Could Be Anything"] = {
1244020,
},
["Atavío de guardarraíces"] = {
1244021,
},
["Conjuro mejorado"] = {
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
["Parpadeo de clon"] = {
1244038,
1244046,
1244050,
},
["Cajón de suministros de negociante"] = {
1244065,
},
["Bandeja con muestras de elíxires"] = {
1244067,
},
["Manifiesto de maestro de embarcadero"] = {
1244068,
},
["Barrera de hielo mejorada"] = {
1244069,
},
["Luz solar abrasadora"] = {
1244070,
},
["Lámpara de aduana tazaveshi"] = {
1244071,
},
["Mercancía de contrabando"] = {
1244073,
},
["Quandrix del cártel Xy"] = {
1244074,
},
["Consola locus"] = {
1244076,
},
["Ola de choque arrolladora"] = {
1244077,
},
["Modelo de ecodomo"] = {
1244081,
},
["Jaula de energía de mano"] = {
1244082,
},
["Jarrón de energía k'areshi"] = {
1244083,
},
["Misiva rúnica k'areshi"] = {
1244084,
},
["Puesto etéreo"] = {
1244085,
1248030,
},
["Caminata temporal"] = {
1244087,
},
["Interponerse"] = {
1244088,
1244091,
},
["[DNT] Ethereal Beam Crawler"] = {
1244089,
},
["Realineación temporal"] = {
1244090,
1244092,
1244093,
},
["Gafas k'areshi superlujosas"] = {
1244099,
},
["¿Tinta?"] = {
1244103,
},
["Recoger prensa de kafa"] = {
1244104,
},
["Talismán de Aegwynn"] = {
1244105,
},
["Hilando seda de maná"] = {
1244106,
},
["Talismán de Medivh"] = {
1244107,
},
["Baluarte glacial"] = {
1244110,
},
["[DNT] Magic Paintbrush 1"] = {
1244111,
},
["Senda oculta de acechador invisible"] = {
1244113,
},
["Recoger tomo de astucia de Forjatiniebla"] = {
1244117,
},
["Recoger tomo de sabiduría pandaren"] = {
1244118,
},
["Recoger tomo de fe draenei"] = {
1244119,
},
["Recoger notas de trabajo del escriba"] = {
1244120,
},
["Agregar cuadro \"Despensa acogedora\""] = {
1244121,
},
["Agregar cuadro \"Fruta de los Arcan'dor\""] = {
1244122,
},
["Agregar cuadro \"Ojos al cielo\""] = {
1244123,
},
["Agregar cuadro \"Conjuración saludable\""] = {
1244124,
},
["Agregar cuadro \"Los lirios\""] = {
1244125,
},
["Agregar cuadro \"Escalones rotos\""] = {
1244126,
},
["Agregar cuadro \"A través del portal\""] = {
1244127,
},
["Agregar cuadro \"Soles sonrientes\""] = {
1244128,
},
["Agregar cuadro \"Perspectiva shu'halo\""] = {
1244129,
},
["Agregar cuadro \"Presagio de maresabio\""] = {
1244130,
},
["Agregar cuadro \"El destino de toda vida\""] = {
1244131,
},
["Recoger tomo de temple de los Renegados"] = {
1244132,
},
["Agregar cuadro \"Té y pecado\""] = {
1244133,
},
["Agregar cuadro \"Venganza de la Luz\""] = {
1244134,
},
["Recoger tomo abierto de la dedicación del dragón"] = {
1244135,
},
["Recoger tomo del dragón perdido"] = {
1244136,
},
["Recoger tomo de creencias del relicario"] = {
1244137,
},
["Recoger registros del escriba kaheti"] = {
1244138,
},
["Recoger tomo de directivas terráneas"] = {
1244139,
},
["Recoger banco de cuero ancho"] = {
1244140,
},
["Recoger espejo de pared del Ventajo"] = {
1244141,
},
["Recoger abrevadero de agua de agricultor"] = {
1244142,
},
["Recoger comedero sólido lleno de heno"] = {
1244143,
},
["Recoger banco de piedra tallado"] = {
1244144,
},
["[DNT] [AUTOGEN] Collect Plush Cushioned Chair - DO NOT USE - new asset coming"] = {
1244145,
},
["Recoger brasero resistente"] = {
1244146,
},
["Recoger poste de luz de Punto del Fundador"] = {
1244147,
},
["Recoger farola de Punto del Fundador"] = {
1244148,
},
["Recoger comedero sólido"] = {
1244149,
},
["Collect [DNT] Unlit Tusked Sconce - DO NOT USE"] = {
1244150,
},
["Recoger aplique colgante con colmillos"] = {
1244151,
},
["Recoger barril con anillos astado"] = {
1244152,
},
["Recoger barril con anillos astado abierto"] = {
1244153,
},
["Recoger banco largo de Orgrimmar"] = {
1244154,
},
["Recoger cajón rayado burdo"] = {
1244155,
},
["Recoger cajón rayado burdo abierto"] = {
1244156,
},
["Play Movie (DNT)"] = {
1244159,
},
["Ojo gigante"] = {
1244164,
1310469,
},
["Erupción del nexo"] = {
1244165,
1244170,
},
["Levantamiento entrópico"] = {
1244171,
},
["Sincronización de poder infinito"] = {
1244172,
},
["[DNT] Quest Completed"] = {
1244173,
},
["Ascenso de investigación"] = {
1244174,
1248762,
1248763,
1248764,
},
["Aspecto de fasenauta"] = {
1244178,
},
["[DNT] Orange on Head"] = {
1244180,
},
["Kristy Test"] = {
1244185,
},
["Mercenario de Umbramercado"] = {
1244194,
1244195,
1244199,
1252800,
1252801,
1272902,
},
["Atuendo: Traje de baño ligado al Vacío"] = {
1244197,
},
["Dimensius, el Devoratodo - Modo historia"] = {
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
["Purga del Vacío"] = {
1244220,
},
["Aliento pavoroso"] = {
1244221,
1244225,
1255595,
1255612,
1255979,
1257842,
1280242,
},
["Filo del devorador"] = {
1244222,
},
["Golpe de silla"] = {
1244227,
},
["Ultimátum oscuro"] = {
1244229,
},
["Tormento ondulante"] = {
1244235,
1244237,
1277769,
},
["[DNT] Magic Paint"] = {
1244242,
},
["Elekk con crestas de trueno"] = {
1244247,
},
["Explosión de asedio arcana"] = {
1244251,
1244255,
},
["Contención de congelamiento"] = {
1244257,
1244294,
},
["Elekk chamuscado por cenizas"] = {
1244259,
},
["Elekk arrasado por el Vacío"] = {
1244260,
},
["Elekk forjado por la Legión"] = {
1244261,
},
["Foso de voracidad"] = {
1244262,
1244263,
},
["Investigación xorothiana"] = {
1244266,
},
["Mordedura punzante"] = {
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
["Provocar a la multitud"] = {
1244274,
},
["[DNT] In Ethereal Challenge Room"] = {
1244279,
},
["Arsenal: Armamento etéreo"] = {
1244280,
},
["Estragos practicados"] = {
1244284,
},
["Controlador de Dentellada"] = {
1244292,
},
["Dulce sufrimiento"] = {
1244295,
},
["Montar esquife"] = {
1244304,
},
["Conducto fásico"] = {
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
["Quemadura de Luz"] = {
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
["Puertas malditas"] = {
1244353,
1244501,
1244541,
},
["Sacudida maldisombra"] = {
1244356,
1244357,
1244359,
},
["[DNT] Test Sound Water Nova Large"] = {
1244361,
},
["Recoger mesa de madera cubierta pequeña"] = {
1244372,
},
["Recoger mesa de madera sólida pequeña"] = {
1244373,
},
["Pipe Test Repro"] = {
1244375,
},
["Nulizona"] = {
1244380,
1244390,
1244672,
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
["Recuerdo de época perfeccionado"] = {
1244388,
},
["[DNT] Digging - Enemy Spawn Warning"] = {
1244391,
},
["[DNT] Dig Bunny Aura"] = {
1244392,
},
["Habilitador de Dentellada"] = {
1244393,
},
["Deshabilitador de Dentellada"] = {
1244394,
},
["Amenaza inminente"] = {
1244395,
},
["[DNT] Arcane Right Hand"] = {
1244399,
},
["Saeta de balista"] = {
1244400,
1244616,
1254318,
1254320,
1254322,
},
["Impacto de balista"] = {
1244401,
},
["Catalejo de cazador de esencia"] = {
1244402,
},
["Célula etérea forjada con maná"] = {
1244405,
1245397,
},
["Symbiotic Ethergauze"] = {
1244406,
},
["Incorporeal Essence-Gorger"] = {
1244410,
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
["Nulirrasgadura"] = {
1244413,
},
["Twisted Mana Sprite"] = {
1244417,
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
["Recoger maceta en fila fúngica magnífica"] = {
1244426,
},
["Recoger jarro fúngico sellado"] = {
1244427,
},
["Recoger jarro fúngico abierto"] = {
1244428,
},
["Recoger cojín elegante"] = {
1244429,
},
["[DNT] Temp Lower Aggro Radius"] = {
1244430,
},
["Conjunto: Atuendo azur de jinete vil"] = {
1244438,
},
["Conjunto: Atuendo a la moda del motociclista vil fanático"] = {
1244440,
},
["Conjunto: Atuendo de fuego infernal de atracador vil"] = {
1244442,
},
["Conjunto: Atuendo arcano de atracador vil"] = {
1244445,
},
["¡Guardia de las Sombras, a mí!"] = {
1244448,
},
["eject (hufton)"] = {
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
["Estragos mejorado"] = {
1244460,
},
["Invocar a las sombras"] = {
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
["Las sombras"] = {
1244472,
1250052,
1250943,
},
["Astucia de pantera"] = {
1244475,
1280316,
1280352,
},
["Baba nociva"] = {
1244478,
1301104,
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
["Rabia de la naturaleza"] = {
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
["Colmillo de zarza"] = {
1244538,
},
["[DNT] Test Sound Water Bubbling Channel Beam"] = {
1244539,
},
["[DNT] Market Adds Ping"] = {
1244540,
1244542,
},
["Ansia de batalla"] = {
1244547,
1244550,
1244553,
},
["Ofrecer fragmentos de cielo"] = {
1244548,
1244549,
1269912,
},
["Escupitajo del Vacío"] = {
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
["Recoger pila de dumplings de mushan"] = {
1244573,
},
["Recoger silla de Orgrimmar pequeña"] = {
1244574,
},
["Recoger bandeja con kebab de draco"] = {
1244575,
},
["Recoger bandeja con bestia de río asada"] = {
1244576,
},
["Recoger bandeja con fruta floral de Valdrakken"] = {
1244577,
},
["Recoger bandeja con costillas de brúfalo"] = {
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
["Recoger maceta rústica de Harandar"] = {
1244588,
},
["Recoger putreseta luminosa"] = {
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
["Regreso a las sombras"] = {
1244601,
1250857,
},
["Esporas prometedoras"] = {
1244614,
},
["Vidrio del Vacío"] = {
1244617,
},
["¡Diezmar!"] = {
1244620,
},
["Fractura rúnica"] = {
1244623,
},
["Cosecha cuidadosa"] = {
1244624,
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
["Huella del Vacío"] = {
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
["Montar Halcón zancudo ensillado"] = {
1244807,
},
["Aliento maloliente"] = {
1244834,
1258594,
},
["Vuelta victoriosa"] = {
1244862,
},
["Estabilizador del Vacío"] = {
1244869,
},
["Mucosa del Vacío"] = {
1244870,
1244888,
},
["Lago de fuego"] = {
1244877,
1244885,
1244890,
1244918,
},
["Faro del salvador"] = {
1244878,
1244893,
1245367,
1245368,
1245369,
1270083,
1270102,
1280173,
},
["Tenazas de moldeainjertos"] = {
1244880,
1277820,
},
["Martillo de moldeainjertos"] = {
1244881,
1277821,
},
["Cincel de moldeainjertos"] = {
1244884,
1277822,
},
["Laureles etéreos"] = {
1244887,
},
["Llamar al acechador de distorsión"] = {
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
["Desgarro de moldeainjertos"] = {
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
["Asustaestudiantes"] = {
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
["Recoger puerta tallada elegante"] = {
1244954,
},
["Recoger enrejado de vides élfico"] = {
1244955,
},
["Shadra [DNT]"] = {
1244961,
},
["[DNT] Luke Test AT Create"] = {
1244968,
},
["Recolector de anomalía"] = {
1244969,
1244971,
1244973,
},
["Embate de ciénaga aterradora"] = {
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
["Solicitar un Martillo de tormenta"] = {
1244991,
},
["Recoger brasero de señal pandaren"] = {
1245016,
},
["Recoger atril de erudito pandaren"] = {
1245017,
},
["Recoger biblioteca de erudito pandaren"] = {
1245019,
},
["Recoger quemador de incienso del Templo de Jade"] = {
1245020,
},
["Recoger puerta de ápices"] = {
1245021,
},
["Recoger pedestal de Dalaran"] = {
1245023,
},
["Recoger brasero titánico de MADRE"] = {
1245024,
},
["Astucia de errante"] = {
1245025,
},
["Recoger ojo capturado de N'Zoth"] = {
1245026,
},
["Recoger biblioteca de eremita"] = {
1245027,
},
["Recoger despensa pandaren"] = {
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
["Tentáculos apestados"] = {
1245044,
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
["Discordancia de manifestación"] = {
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
["Paint Pool"] = {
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
["Dispositivo arcano improvisado"] = {
1245134,
1245136,
1245137,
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
["Devastación del Vacío"] = {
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
["Podredumbre abrumadora"] = {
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
["Destrero sagrado del Jinete decapitado"] = {
1245205,
},
["[DNT] Bonus Collection - Player Choice"] = {
1245209,
},
["Recoger puerta Faucedraco de hierro"] = {
1245211,
},
["Recoger poste de piedra pandaren"] = {
1245212,
},
["Recoger farola de piedra pandaren"] = {
1245213,
},
["Recoger cometa de la Grulla Roja"] = {
1245214,
},
["Recoger faroles de papel colgantes"] = {
1245215,
},
["Recoger farol colgante de la suerte"] = {
1245216,
},
["Recoger olla de El Alcor"] = {
1245217,
},
["Recoger pozo de Zarpa'don"] = {
1245218,
},
["Recoger banco de viajero de la suerte"] = {
1245220,
},
["Recoger fuente de dragón del Templo de Jade"] = {
1245221,
},
["Recoger barril de brebaje de Cerveza de Trueno"] = {
1245222,
},
["Recoger alfombra de meandro pandaren"] = {
1245223,
},
["[DNT] [AUTOGEN] Collect Kun-Lai Lacquered Rickshaw - do not use - new asset"] = {
1245224,
},
["Recoger pedestal de Kotmogu"] = {
1245225,
},
["Recoger orbe de poder de Kotmogu"] = {
1245226,
},
["Recoger carreta de dumplings intemporal"] = {
1245227,
},
["[DNT] [AUTOGEN] Collect Hanging Paper Lanterns - do not use - duplicate"] = {
1245228,
},
["Recoger bandera de duelo de la Alianza"] = {
1245229,
},
["Recoger bandera de duelo de la Horda"] = {
1245230,
},
["Recoger bandera de centinelas Ala de Plata"] = {
1245231,
},
["Recoger bandera de escoltas Grito de Guerra"] = {
1245232,
},
["[DNT] [AUTOGEN] Collect Kyrian Spirit Healer - DO NOT USE - NPC tech not ready yet"] = {
1245233,
},
["Recoger vagón de Minas Repterráneas"] = {
1245234,
},
["Recoger cristal de Infrabundancia"] = {
1245235,
},
["Recoger cañón distorsionado k'areshi desactivado"] = {
1245236,
},
["Recoger chimenea pandaren"] = {
1245237,
},
["Recoger bandera de duelo de contendiente"] = {
1245253,
},
["Recoger estandarte de campo de batalla de la Alianza"] = {
1245254,
},
["Recoger estandarte de la Alianza fortificado"] = {
1245255,
},
["Recoger estandarte de campo de batalla de la Horda"] = {
1245256,
},
["Recoger estandarte de la Horda fortificado"] = {
1245257,
},
["Recoger estandarte de campo de batalla sin disputar"] = {
1245258,
},
["Recoger bandera de campo de batalla de la Tormenta Abisal"] = {
1245259,
},
["Recoger potenciación de rabioso"] = {
1245260,
},
["Recoger cristal púrpura enigmático"] = {
1245261,
},
["Recoger potenciación de sanador"] = {
1245262,
},
["Recoger potenciación de corredor"] = {
1245263,
},
["Recoger cama de pandaren sabio"] = {
1245264,
},
["Recoger potenciación de guardián"] = {
1245265,
},
["Recoger potenciación caótica"] = {
1245266,
},
["Recoger potenciación misteriosa"] = {
1245267,
},
["Recoger farola de la Marisma de Zangar"] = {
1245268,
},
["Recoger pequeño cultivo de hongos de Zangar"] = {
1245269,
},
["Recoger estante robusto de Zangar"] = {
1245270,
},
["Recoger árbol naranja de la Marisma de Zangar"] = {
1245272,
},
["Recoger cuenco resplandeciente de hongos de Zangar"] = {
1245273,
},
["Recoger taza resplandeciente de hongos de Zangar"] = {
1245274,
},
["Recoger árbol azul de la Marisma de Zangar"] = {
1245275,
},
["Recoger árbol verde de la Marisma de Zangar"] = {
1245276,
},
["Recoger árbol púrpura de la Marisma de Zangar"] = {
1245277,
},
["Recoger árbol marchito de la Marisma de Zangar"] = {
1245278,
},
["Recoger árbol marchito de la Marisma de Zangar resplandeciente"] = {
1245279,
},
["Recoger hongo de Zangar pulsante"] = {
1245281,
},
["[DNT] [AUTOGEN] Collect Orange Spore Light - endeavor canceled (inside only)"] = {
1245282,
},
["[DNT] [AUTOGEN] Collect Spore Light - endeavor canceled (inside only)"] = {
1245283,
},
["Recoger estandarte marcado por el Vacío galáctico"] = {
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
["Olvido abrumador"] = {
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
["Aguas turbias"] = {
1245323,
1245328,
},
["Track Pets"] = {
1245325,
1245326,
},
["Widget Activator"] = {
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
["Grifo norteño adornado"] = {
1245357,
},
["Grifo nidal de alto chamán"] = {
1245358,
},
["Grifo de las Tierras Altas ceniplumas"] = {
1245359,
},
["Guía celestial alascuas"] = {
1245361,
},
["Perforación primigenia"] = {
1245362,
},
["Retando a un \"duelo\""] = {
1245366,
},
["Zancabrisa irascible"] = {
1245370,
},
["[DNT] Override Spells"] = {
1245373,
},
["Cazador arcano"] = {
1245376,
},
["[DNT]Portal Teleport"] = {
1245379,
},
["[DNT]DespawnRelocators"] = {
1245380,
},
["Trampa floraluz"] = {
1245387,
},
["Tajo infernal"] = {
1245388,
1245389,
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
["Grow +30% [DNT]"] = {
1245407,
},
["Grow +60% [DNT]"] = {
1245408,
},
["Grow +90% [DNT]"] = {
1245409,
},
["Reverse Cast Ride Seat 1 (Kidnap Target String ID)"] = {
1245415,
},
["[DNT] Roamer Noise"] = {
1245419,
},
["Campo de penumbra"] = {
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
["Gasaetérea simbiótica"] = {
1245429,
1245431,
},
["Spawn in VFX"] = {
1245432,
},
["[DNT] K'aresh Fox Noise"] = {
1245435,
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
["Marcar vagabundo celestial"] = {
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
["Sacrificar"] = {
1245453,
1245455,
},
["[PH] Shieldbloom"] = {
1245454,
},
["Estallido de añubloesporas"] = {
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
["Espora explosiva"] = {
1245466,
1245468,
1245665,
1248033,
1248057,
1248067,
1248068,
},
["Ruina de la parca"] = {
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
["Mugre feculenta"] = {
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
["Corriente abisal"] = {
1245498,
},
["Cosmetic - Alpha State 0% - W/Sound"] = {
1245501,
},
["Revisión de Patada del sol naciente"] = {
1245502,
},
["Revisión de Patada giratoria de la grulla"] = {
1245503,
},
["Revisión de Patada oscura"] = {
1245504,
},
["Revisión de Palma del tigre"] = {
1245506,
},
["Poción de celeridad de Wenalo"] = {
1245507,
},
["Potenciación de maestría"] = {
1245513,
},
["Elíxir de delicadeza de Ilomai"] = {
1245515,
},
["Ungüento crítico de Nayeli"] = {
1245516,
},
["Volador escarlata del Vacío"] = {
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
["Putremente fúngico"] = {
1245537,
},
["Move Right (DNT)"] = {
1245540,
},
["TIme to Move (DNT)"] = {
1245545,
},
["Restablecer energía"] = {
1245546,
1292777,
},
["Move Aura (DNT)"] = {
1245547,
},
["Tocado por penumbra"] = {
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
["Garfas destripadoras"] = {
1245565,
},
["[dnt] Meat to Cauldron"] = {
1245571,
},
["Cancelar armas"] = {
1245589,
},
["Extracto tortuoso"] = {
1245592,
1252451,
},
["[dnt] Signal Meat to Cauldron"] = {
1245600,
},
["Recoger puesto de mercader natonocturno"] = {
1245601,
},
["Recoger camarote de Suramar de lujo"] = {
1245603,
},
["Uros astrales"] = {
1245604,
},
["Recoger biblioteca de Suramar"] = {
1245605,
},
["Recoger banco natonocturno"] = {
1245606,
},
["Recoger barra de arcavino"] = {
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
["Vendaval sangrespina"] = {
1245635,
},
["Ráfaga de lirio de maná"] = {
1245636,
},
["Vientos argenta"] = {
1245642,
},
["Demencia arcana"] = {
1245643,
},
["Colmirak"] = {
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
["Recoger cajón laqueado pandaren"] = {
1245655,
},
["Recoger tienda de Cumbre Serenidad"] = {
1245656,
},
["Recoger campana ceremonial de Shaohao"] = {
1245657,
},
["Ímpetu de cacería"] = {
1245658,
},
["Hawkstrider Vehicle - Ping Self and Summons [DNT]"] = {
1245661,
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
["Fractilus"] = {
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
["Velo de Aln"] = {
1245727,
1270820,
1276114,
},
["Plumas corrompidas"] = {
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
["Carne fangosa"] = {
1245746,
},
["Energía de polvo de Aln"] = {
1245748,
},
["Azote gorropeste"] = {
1245749,
},
["Lente de singularidad"] = {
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
["Quiebre de pesterraíces"] = {
1245772,
1245780,
1245790,
1245791,
},
["Putrefacción del Vacío"] = {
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
["Fichar"] = {
1245825,
1245826,
1247670,
},
["Orbe cósmico"] = {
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
["Derrumbe de escombros"] = {
1245846,
1294923,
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
["Atrapar (Parte 1)"] = {
1245865,
1303834,
},
["Atrapar (Parte 2)"] = {
1245866,
},
["Colocando estandarte"] = {
1245868,
},
["Materia en órbita"] = {
1245874,
1245925,
1246001,
},
["Siendo invocado"] = {
1245875,
},
["Catch Part 1 (Reverse Cast 2) (DNT)"] = {
1245878,
},
["Catch Part 2 (Reverse Cast 1) (DNT)"] = {
1245879,
},
["Conjunto: Colección escalofriante del Jinete"] = {
1245880,
},
["Bendición menor de Halazzi"] = {
1245881,
},
["Bendición menor de Jan'alai"] = {
1245884,
},
["Bendición mayor de Halazzi"] = {
1245885,
},
["Consuelo"] = {
1245891,
1245923,
},
["Recoger farol natonocturno"] = {
1245894,
},
["Recoger poste de cerca de Suramar"] = {
1245895,
},
["Recoger aplique de Suramar"] = {
1245896,
},
["Recoger asiento shal'dorei"] = {
1245897,
},
["Recoger alfombra shal'dorei grande tradicional"] = {
1245898,
},
["Recoger mesa de Suramar ornamentada"] = {
1245899,
},
["Recoger mesa de Suramar ornamentada con mantel"] = {
1245900,
},
["Recoger mesa de Suramar cuadrada"] = {
1245901,
},
["Recoger mesa de Suramar cuadrada con mantel"] = {
1245902,
},
["Recoger mesa de Suramar pequeña con mantel"] = {
1245903,
},
["Recoger mesa de joyero natonocturna"] = {
1245904,
},
["Recoger alfombra shal'dorei tradicional"] = {
1245905,
},
["Recoger alfombra circular shal'dorei"] = {
1245906,
},
["Recoger estante de pared natonocturno"] = {
1245907,
},
["Recoger cerca de Suramar"] = {
1245908,
},
["Recoger celda de contención de Suramar"] = {
1245909,
},
["Recoger poste de luz de Suramar"] = {
1245910,
},
["Recoger cajón de almacenamiento de Suramar"] = {
1245912,
},
["Arrojar fragmentos de cielo"] = {
1245915,
},
["Poder de Rasganoche"] = {
1245916,
1254007,
},
["Vaina de armonización"] = {
1245927,
1245936,
1245942,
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
["Límites exorbitantes"] = {
1245947,
},
["Bendición efímera"] = {
1245950,
},
["Montar a Kalgorg"] = {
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
["Bandeja de minas y queso de Dornic"] = {
1245993,
},
["Ladrillo símil queso de hospitalidad terránea"] = {
1245994,
},
["Hogaza mineral cortada dórnica"] = {
1245995,
},
["Ecos"] = {
1245996,
},
["Furia fúngica"] = {
1245998,
},
["Abrir tesoro oculto"] = {
1246003,
},
["Arcane Portal [DNT]"] = {
1246004,
},
["Follow the Echo [DNT]"] = {
1246005,
},
["Brasa de Luz"] = {
1246008,
},
["Brasa del Vacío"] = {
1246009,
},
["[DNT] Kill Manifestations"] = {
1246013,
},
["[DNT] Inside House Interior"] = {
1246018,
},
["Pérdida de masa"] = {
1246020,
},
["Pérdida de poder"] = {
1246021,
},
["Derrame armonizado"] = {
1246022,
},
["Engendro devastado"] = {
1246025,
},
["Push Loot Farstrider Rec (DNT)"] = {
1246034,
},
["Conjunto: Colección macabra del Jinete"] = {
1246036,
},
["Desgarro purulento"] = {
1246038,
},
["Conjunto: Colección ardiente del Jinete"] = {
1246039,
},
["Conjunto: Colección sagrada del Jinete"] = {
1246041,
},
["Carga de combustible"] = {
1246044,
1246048,
},
["Combustible omega"] = {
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
["Orden: Ejercer dominio"] = {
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
["Recoger ventana de Suramar"] = {
1246069,
},
["Recoger tienda abierta shal'dorei"] = {
1246070,
},
["Forzar equipamiento"] = {
1246071,
},
["[DNT] Moldering Fighter Aura"] = {
1246073,
},
["Recoger cabeza de dragón esquelético de disparo certero"] = {
1246075,
},
["Crackuelin"] = {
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
["Cuartel de Surcabismos"] = {
1246082,
1251977,
},
["Push Loot Magister Rec (DNT)"] = {
1246083,
},
["Triple Cast Rec Loot (DNT)"] = {
1246084,
},
["[DNT] Summon Chunks"] = {
1246090,
},
["Cosmetic - Void Teleport Away"] = {
1246091,
},
["Lealtad"] = {
1246099,
1247773,
},
["Portal Advert (DNT)"] = {
1246107,
1246109,
},
["Dar señal a Vereesa"] = {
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
["La llama sin eco"] = {
1246116,
1246220,
1246251,
1255177,
},
["Reprimenda de la Luz"] = {
1246117,
1246121,
},
["Administrador de eventos de muerte"] = {
1246119,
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
["Llamado de Ohn'ahra"] = {
1246126,
},
["[DNT] Call for Help"] = {
1246127,
},
["Llamado de la floración"] = {
1246128,
},
["12.0 Delves - Lightbloom - NPCs Interact - Ad on Aura: Talk & Talk (Hufton)"] = {
1246129,
},
["Perjuicio de clon de las sombras"] = {
1246130,
},
["Llamado de Al'Akir"] = {
1246131,
},
["Velo de falla"] = {
1246132,
},
["Ataque florecido"] = {
1246141,
},
["Toque del olvido"] = {
1246143,
1246145,
},
["Quitar vínculo"] = {
1246144,
},
["Armadura de espinas"] = {
1246146,
1246147,
1260798,
1260799,
},
["Levantamiento de polvo de Aln"] = {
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
["Embargo"] = {
1246159,
},
["[dnt] Local 05 - Q02 - Extra action button aura - Elves"] = {
1246163,
},
["Valor ardiente"] = {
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
["Deshilvanado entrópico"] = {
1246175,
1247907,
1254018,
1254019,
},
["Eco de recuerdo"] = {
1246176,
},
["Eco de recuerdo - Mantener"] = {
1246178,
},
["Play Ship Cannons Scene (DNT)"] = {
1246180,
},
["Recoger muñeco de práctica pandaren"] = {
1246181,
},
["Aura sanadora"] = {
1246184,
1246221,
},
["Portal titilante activado"] = {
1246187,
},
["Relic 04 - Attune to the Echoless Flame (CHANGE TO START MINI-GAME!) [DNT]"] = {
1246189,
},
["Cosmetic Belf Wine Glass"] = {
1246205,
},
["Cierre brutal"] = {
1246209,
},
["Latigazo de raíces"] = {
1246212,
},
["Destrozo congelado"] = {
1246216,
},
["Chisporroteo de maná"] = {
1246217,
},
["Terror repentino"] = {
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
["Enredaderas lacerantes"] = {
1246228,
},
["Helada desgarradora"] = {
1246232,
},
["Drenaje arcano"] = {
1246233,
},
["Aflicción putrefacta"] = {
1246234,
},
["Sombra ardiente"] = {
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
["Zancarboleda invocado"] = {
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
["Saltadrust invocado"] = {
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
["Recoger jarra de la Fiesta de la Cerveza tradicional"] = {
1246265,
},
["Recoger muñeco de práctica de venthyr"] = {
1246266,
},
["Recoger mesa de piedra dracónica"] = {
1246267,
},
["Recoger mesa de piedra pentagonal"] = {
1246268,
},
["Recoger aplique de Valdrakken"] = {
1246269,
},
["Recoger barril con anillos de Valdrakken"] = {
1246270,
},
["Recoger cajón de almacenamiento de Valdrakken"] = {
1246271,
},
["Recoger cajón de almacenamiento de Valdrakken largo"] = {
1246272,
},
["Recoger cerca de Valdrakken"] = {
1246273,
},
["Recoger poste de cerca de Valdrakken"] = {
1246274,
},
["Recoger jarrón de Valdrakken glauco"] = {
1246275,
},
["Recoger fuente de jardín de Valdrakken"] = {
1246276,
},
["Recoger telescopio de Thaldraszus"] = {
1246277,
},
["Recoger cama de nido dracónico"] = {
1246278,
},
["Collect [DNT] Valdrakken Bookcase - DO NOT USE - newer asset in place"] = {
1246279,
},
["Recoger candelabro de Valdrakken"] = {
1246280,
},
["Recoger tomos de dracthyr estudioso"] = {
1246281,
},
["Recoger literatura del Vuelo Azul"] = {
1246282,
},
["Recoger literatura del Vuelo Verde"] = {
1246283,
},
["Recoger literatura del Vuelo Rojo"] = {
1246284,
},
["Recoger alfombra circular dracónica"] = {
1246285,
},
["Recoger bandido manco no letal"] = {
1246286,
},
["[DNT] [AUTOGEN] Collect DuelingFlag_HousingProp.m2 - DO NOT USE - tester asset"] = {
1246287,
},
["Recoger el gran botín"] = {
1246288,
},
["Recoger portal a la Condenación"] = {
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
["Ligadura de sombras"] = {
1246300,
},
["AI Advert - Endeavor - Mechagon -  Mechagnome Teleport"] = {
1246310,
},
["Push Action Set to Mechagnome Visitor"] = {
1246311,
},
["M3ddy de bolsillo"] = {
1246312,
},
["Invocar equipo médico miniatura"] = {
1246313,
},
["[dnt] Fear"] = {
1246314,
1277156,
},
["[dnt] Despawn (with Delay)"] = {
1246315,
},
["Medicalizar"] = {
1246316,
1246319,
},
["Meddy Dialogue (DNT)"] = {
1246317,
},
["Equipo médico miniatura"] = {
1246320,
1246321,
},
["Spotlight (Scaled to Creature)(50% Alpha)"] = {
1246322,
},
["Cortafases"] = {
1246323,
1246324,
1246328,
1247713,
},
["Sondeador de fase"] = {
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
["Botón presionado"] = {
1246336,
},
["[DNT] 11.2.7 - Neighborhood - Intiaitive - Mechagon - Phase Aura - (JKM)"] = {
1246337,
},
["Abismo de la Horda"] = {
1246340,
},
["Abismo de la Alianza"] = {
1246341,
},
["Dejar que se escondan"] = {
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
["Cacería fásica"] = {
1246369,
1246371,
},
["Morta'ka contenido"] = {
1246370,
},
["Despertar de la floraluz"] = {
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
["Seekers 01 (DNT)"] = {
1246420,
},
["Contaminado con floraluz"] = {
1246443,
},
["Update Interaction [DNT]"] = {
1246444,
},
["Reacción nula"] = {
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
["Veredicto arrasador"] = {
1246488,
},
["Arcanomatrix Sieve Sound Stalker"] = {
1246489,
1246511,
},
["Paso de zarzas"] = {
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
["Borrar"] = {
1246506,
},
["{DNT} Remove Extras"] = {
1246510,
},
["Serenidad máxima"] = {
1246517,
1250548,
1250581,
},
["Despertar de las raíces"] = {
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
["Sigilos arcanos"] = {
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
["Ligadura nula"] = {
1246541,
1246542,
},
["[DNT] Object Cosmetic"] = {
1246546,
1246548,
},
["Chocador empíreo"] = {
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
["Deber eterno"] = {
1246562,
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
["Raíces enraizadoras"] = {
1246582,
1246728,
},
["Erupción de la Luz"] = {
1246583,
1246729,
},
["Fragmento de cristal de vacío"] = {
1246585,
1246731,
},
["Congelación repentina"] = {
1246586,
1246732,
},
["Maná salvaje"] = {
1246587,
1246733,
},
["[DNT]Empowered Broker Qualifying Aura"] = {
1246590,
},
["[DNT]Aura Checks"] = {
1246606,
},
["Rayo de luz concentrada"] = {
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
["Precisión arcana"] = {
1246611,
1246757,
},
["Astillador de energía"] = {
1246612,
1246754,
},
["Orden glauca"] = {
1246617,
1246618,
1255371,
1255372,
1280661,
},
["Arsenal: Armamento de Martillo Crepuscular desgastado"] = {
1246619,
},
["Flema cáustica"] = {
1246621,
1246653,
},
["Sobrecargando extractor de maná"] = {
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
["Puertabisal caótica"] = {
1246637,
1246649,
1246837,
1246851,
},
["[DNT] Free Captive"] = {
1246638,
},
["Activación de adivinación"] = {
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
["Afectado"] = {
1246651,
},
["Elíxir de Yu'relen"] = {
1246655,
},
["Frasco de sanación"] = {
1246659,
},
["Savialuz"] = {
1246660,
1246753,
},
["Rend [DNT]"] = {
1246662,
},
["Alas infectadas"] = {
1246666,
},
["Hammer of Justice [DNT]"] = {
1246667,
},
["Holding Letter [DNT]"] = {
1246668,
},
["Catalizador sanguíneo"] = {
1246674,
},
["Tintura hechicera"] = {
1246676,
},
["Poción de sabio"] = {
1246679,
1296729,
1331902,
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
["Floating Teapot [DNT]"] = {
1246750,
},
["Maestría: Congelamiento y Destrozar"] = {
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
1263540,
1263541,
},
["Medir corrupción"] = {
1246762,
},
["Fel Dampening Ward - Apply Shader Aura"] = {
1246766,
},
["Análisis reciente"] = {
1246770,
},
["¡Corrompido!"] = {
1246771,
},
["[DNT]hit by soul orb(current target)"] = {
1246772,
},
["Quiebrapulso"] = {
1246775,
1250008,
},
["Té de florespectral"] = {
1246776,
1247739,
},
["Recoger mueble de guardado del Ventajo"] = {
1246777,
},
["Volador azur del Vacío"] = {
1246781,
},
["Ping Corrupted Creature [DNT]"] = {
1246782,
},
["Vestiduras de zancaluces"] = {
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
["[DNT] Infernal Spawn"] = {
1246800,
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
["Destrozar mejorado"] = {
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
["Flecha antirrodillas"] = {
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
["Botas de ofuscamiento veloz"] = {
1246841,
1246844,
},
["Sobrecargar barrera arcana"] = {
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
["Baraja de muchas cosas"] = {
1246850,
1246853,
1246854,
1246859,
},
["Fijación falsa"] = {
1246857,
1246880,
},
["Esencia de floraluz"] = {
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
["Choque del Vacío"] = {
1246862,
},
["Void Elf Destroy Cannon [DNT]"] = {
1246864,
},
["Tirón de planta marchita"] = {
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
["Impacto de pena"] = {
1246887,
},
["Armilar ren'dorei tenebrosa"] = {
1246889,
},
["Lira sin'dorei enjoyada"] = {
1246891,
},
["Estatua altonata resplandeciente"] = {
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
["Repositorio de envíos ren'dorei"] = {
1246903,
},
["Escoba embrujada"] = {
1246904,
},
["Fuente de agua resplandeciente"] = {
1246905,
},
["Martillo sin'dorei animado"] = {
1246906,
},
["Tomo vinculahechizos de magias thalassianas"] = {
1246907,
},
["Fogata llamarraíz"] = {
1246908,
},
["Vinosolar thalassiano de autoservicio"] = {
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
["Almohada de Lunargenta chic"] = {
1246919,
},
["Fade from Black - Loaded Into Wandering Isle zone [DNT]"] = {
1246920,
},
["Pilares de infusión"] = {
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
["Estado fluido"] = {
1246922,
},
["Conjunto: Colección ceremonial de Barbabronce"] = {
1246924,
},
["Conjunto: Colección ceremonial del Portavoz"] = {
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
["Pahk, loa de las profundidades"] = {
1246936,
},
["Alfombra de piel sin'dorei estampada"] = {
1246937,
},
["Estante de pared haranir forrado de cuero"] = {
1246938,
},
["Cama con dosel haranir"] = {
1246939,
},
["Mesa haranir simple"] = {
1246940,
},
["Alfombra haranir cosida"] = {
1246941,
},
["Silla haranir sólida"] = {
1246942,
},
["Almohada de cuero haranir mullida"] = {
1246943,
},
["Mot'amra, loa de la pestilencia"] = {
1246944,
},
["Armar arcanoemisor"] = {
1246945,
},
["Conjunto: Colección ceremonial de Martillo Salvaje"] = {
1246946,
},
["Arcanooleada"] = {
1246947,
},
["Conjunto: Colección ceremonial de Hierro Negro"] = {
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
["Grasa abisal"] = {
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
["Ping - Slime Combine"] = {
1246962,
},
["Velo psíquico"] = {
1246965,
1246968,
},
["Esencia umbría"] = {
1246966,
},
["Recoger baúl de Ventormenta"] = {
1246969,
},
["Recoger mesa de madera grande de Ventormenta"] = {
1246970,
},
["Recoger banco de madera de Ventormenta"] = {
1246971,
},
["Recoger taburete de madera de Ventormenta"] = {
1246972,
},
["Recoger mesa de madera de Ventormenta"] = {
1246973,
},
["Recoger roca de superficie redonda"] = {
1246974,
},
["Recoger roca chata"] = {
1246975,
},
["Recoger roca de Cima de la Colina"] = {
1246976,
},
["Baba del Vacío"] = {
1246983,
1246985,
},
["Salva de lanzas envenenadas"] = {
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
["Heraldo del fin de los días"] = {
1247010,
},
["[DNT] Rescue Bark - Void Elf"] = {
1247017,
},
["Vacío fusionante"] = {
1247018,
},
["Llamada"] = {
1247019,
},
["[DNT] Bonfire - HWT"] = {
1247020,
},
["Destrozar profundo"] = {
1247025,
},
["Nova en exceso"] = {
1247029,
},
["Cuerda de arrastre"] = {
1247034,
},
["Explosión fluorescente"] = {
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
["Escudo fluorescente"] = {
1247050,
},
["Poder de floraluz"] = {
1247052,
},
["Concentración frígida"] = {
1247055,
},
["Zarcillos eléctricos"] = {
1247056,
1247057,
},
["Fileteando"] = {
1247064,
},
["Traslocador"] = {
1247065,
1247079,
},
["Recoger letrero de Punto del Fundador"] = {
1247068,
},
["Recoger guja kaldorei ornamental"] = {
1247069,
},
["Recoger refinería de kafa grúmel"] = {
1247070,
1262463,
},
["Recoger tienda grúmel"] = {
1247071,
},
["Recoger pila de tazas de kafa"] = {
1247072,
},
["Recoger leche kafa"] = {
1247073,
1262469,
},
["Recoger cartel del Salón Juego de Manos"] = {
1247074,
1262470,
},
["Recoger mesa kafa de Dalaran"] = {
1247075,
1262474,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Statue02.m2"] = {
1247076,
},
["Duende de maná retorcido"] = {
1247081,
1247297,
1247500,
1247511,
},
["Pilón de estasis"] = {
1247083,
},
["Torbellino del Vacío"] = {
1247085,
},
["[DNT] Siphon Stave Trail - West"] = {
1247088,
},
["Cono de escarcha"] = {
1247090,
},
["Sumido en sombras"] = {
1247091,
},
["[DNT] Siphon Stave Trail - Central"] = {
1247092,
},
["Regalo de tecnomante"] = {
1247093,
},
["[DNT] Siphon Stave Trail - Eastern"] = {
1247096,
},
["Pintar mural"] = {
1247108,
},
["¿Tierno?"] = {
1247128,
},
["¿Aterrador?"] = {
1247129,
},
["Plegarias eficientes"] = {
1247131,
},
["Ritual de transformación"] = {
1247134,
},
["¡Entrega presurosa en raíces!"] = {
1247135,
},
["Someter raíces a la voluntad de Ruilla"] = {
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
["Regreso de pena"] = {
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
["Rejuvenecimiento de azotador quemado"] = {
1247185,
},
["Flecha desgarradora"] = {
1247196,
1247197,
},
["Apaciguamiento de la tierra"] = {
1247203,
},
["[DNT] Brew Tea"] = {
1247204,
},
["Devoraesencias incorpóreo"] = {
1247205,
1247207,
},
["Garra fractal"] = {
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
["Experiencia del jugador"] = {
1247234,
1260881,
1261502,
},
["[DNT] Bonfire - Horde"] = {
1247235,
},
["[DNT] Bonfire - Alliance"] = {
1247236,
},
["Saciar"] = {
1247244,
1247247,
1247251,
1247514,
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
["Socorro de Russula"] = {
1247270,
},
["Raíz del mundo"] = {
1247271,
},
["Llamado de On'ohia"] = {
1247272,
},
["[DNT] Bonfire - Silly"] = {
1247273,
},
["Esperanza del cielo"] = {
1247274,
},
["[DNT] Bonfire - Nothing"] = {
1247276,
},
["Rayo purificador"] = {
1247282,
},
["Caos de cronoaventurero"] = {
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
["Tambor de vínculos renovados"] = {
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
["Recoger puesto de barriles de Ventormenta"] = {
1247323,
},
["Recoger cesta tejida de Páramos de Poniente"] = {
1247324,
},
["Recoger glorieta de Ventormenta"] = {
1247325,
},
["Recoger enrejado y fuente de Ventormenta"] = {
1247326,
},
["Recoger enrejado arqueado de Ventormenta"] = {
1247327,
},
["Recoger letrina de madera"] = {
1247328,
},
["Recoger estante de escriba kaldorei"] = {
1247329,
},
["Recoger hoguera para barbacoa"] = {
1247331,
},
["Recoger palmera suculenta del Ventajo"] = {
1247332,
},
["Recoger cactus peleón del Ventajo"] = {
1247333,
},
["Recoger planta rodadora del Ventajo"] = {
1247334,
},
["Recoger palmera del Ventajo"] = {
1247335,
},
["Recoger arbusto de arándanos de Nagrand"] = {
1247336,
},
["Recoger arbusto de hosta de Los Baldíos"] = {
1247337,
},
["Recoger árbol lanzardiente de Azshara"] = {
1247338,
},
["Recoger parche de césped del Ventajo robusto"] = {
1247339,
},
["Recoger cactus de Durotar en flor"] = {
1247340,
},
["Recoger árbol de acacia del Ventajo"] = {
1247341,
},
["Recoger aloysia de Elwynn"] = {
1247342,
},
["Recoger gobárbol del Ventajo"] = {
1247343,
},
["Recoger flores aster del atardecer"] = {
1247344,
},
["Recoger brocha rosa del Ventajo"] = {
1247345,
},
["Recoger penumbrosa"] = {
1247346,
},
["Recoger arbusto de crepuscubayas"] = {
1247347,
},
["Recoger sombrarbusto del Bosque del Ocaso"] = {
1247348,
},
["Recoger enrejado con hiedra trepadora"] = {
1247349,
},
["Recoger arbusto de sicómoro del Bosque del Ocaso"] = {
1247350,
},
["Recoger flor de Brote de espíritu"] = {
1247351,
},
["Recoger rosa gilneana rosa"] = {
1247352,
},
["Recoger arbusto de amanecer de Lunargenta"] = {
1247353,
},
["Recoger parche de césped floreciente de Punto del Fundador"] = {
1247354,
},
["Recoger montón de hojas otoñales"] = {
1247355,
},
["Recoger castaño joven"] = {
1247356,
},
["Recoger pirobrocha del Ventajo"] = {
1247357,
},
["Recoger piedra conmemorativa dracónica"] = {
1247358,
},
["Recoger gran espejo de dragón"] = {
1247359,
},
["Recoger taburete de madera de Valdrakken"] = {
1247360,
},
["Recoger trono dorado de Valdrakken"] = {
1247361,
},
["Recoger juego de té elegante de dracthyr"] = {
1247362,
},
["Recoger cofre de Tesoro del Dragón"] = {
1247363,
},
["Recoger tienda de mercado de Valdrakken"] = {
1247364,
},
["Recoger cajón de madera élfico"] = {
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
["Xilema supurante"] = {
1247377,
1247644,
},
["Relic 06 - Root Path Client-Side Scenes [DNT]"] = {
1247380,
},
["Relic 06 - PC BattleRoar Animkit to Chase away Poison from Above [DNT]"] = {
1247388,
},
["Recoger banco de trabajo de Ventormenta"] = {
1247389,
},
["Recoger escritorio de escriba de Villanorte"] = {
1247390,
},
["Recoger tienda de joyero"] = {
1247391,
},
["Recoger caseta de perro de madera"] = {
1247392,
},
["Recoger cama de soldado de la Alianza"] = {
1247393,
},
["Recoger carrito de vendedor ambulante de Ventormenta"] = {
1247394,
},
["Misión de mundo de K'aresh"] = {
1247398,
},
["[DNT]So'leah Great Vault Credit Aura"] = {
1247399,
},
["Portal a Bosque Canción Eterna"] = {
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
["Podredumbre de raíz"] = {
1247411,
},
["[DNT] Brain Channel - Nature Beam"] = {
1247414,
},
["Presa debilitada"] = {
1247415,
},
["Velo rojo, mano lista"] = {
1247421,
},
["Valor abrasador"] = {
1247422,
},
["Consumo nulo"] = {
1247424,
},
["Frío acero afilado"] = {
1247492,
},
["Orador del sino"] = {
1247499,
1253676,
1264087,
1265768,
},
["Fase de orador del sino"] = {
1247502,
},
["Haz floraluz"] = {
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
["Trozos de alma grandes"] = {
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
["Ráfaga floraluz"] = {
1247536,
},
["Instinto demoníaco"] = {
1247538,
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
["Calor de Jan'alai"] = {
1247579,
1308662,
},
["Resolución de Nalorakk"] = {
1247580,
},
["Sonido descendente de arcanomatriz"] = {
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
["Oleada de gravedad"] = {
1247611,
1247612,
1250836,
1250838,
},
["Equipar atuendo de transfiguración"] = {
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
["Don de Shadra"] = {
1247624,
1248161,
},
["Estrella en frasco"] = {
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
["Recoger silla de playa goblin relajante con sujetador de vaso"] = {
1247660,
},
["Recoger taburete de Amirdrassil"] = {
1247661,
},
["Bombardero de la Fiesta de la Cerveza"] = {
1247662,
},
["Recoger estante élfico encantador"] = {
1247666,
},
["Disparo de esporaluz"] = {
1247669,
},
["No veo... absolutamente nada"] = {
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
["Proteger y sanar a Harandar"] = {
1247696,
},
["Ahuyentado"] = {
1247701,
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
["Completar recapitulación"] = {
1247718,
},
["Iniciar recapitulación de The War Within"] = {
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
["Invocaheladas"] = {
1247743,
},
["Clima inclemente"] = {
1247744,
},
["Conjunto: Placa de capitán marcado por el Vacío"] = {
1247748,
},
["Conjunto: Equipo de batalla de asediador marcado por el Vacío"] = {
1247749,
},
["Conjunto: Ropajes de hoja marcada por el Vacío"] = {
1247750,
},
["Conjunto: Envolturas de vidente marcado por el Vacío"] = {
1247751,
},
["Prueba de Eternus: Portales del tiempo manifestados"] = {
1247752,
1247755,
},
["Locura lumínica"] = {
1247753,
1247960,
1247981,
1253902,
1253903,
1255708,
1255710,
},
["Portales del tiempo manifestados"] = {
1247757,
1247758,
1247760,
1247761,
1255767,
},
["Armonización glacial"] = {
1247759,
},
["Desestabilizar portales del tiempo"] = {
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
["Raja"] = {
1247770,
1249804,
},
["Conjunto: Montón de capas etéreas"] = {
1247772,
},
["Fin del invierno"] = {
1247775,
1280757,
},
["Conjunto: Alijo de cintas k'areshi"] = {
1247776,
},
["¡Tormenta de cometas!"] = {
1247778,
},
["Conjunto: Alijo de fajín etéreo"] = {
1247779,
},
["Recoger cerca de Elwynn"] = {
1247780,
},
["Recoger poste de cerca de Elwynn"] = {
1247781,
},
["Recoger carro de comida de Villadorada"] = {
1247782,
},
["Recoger candelero de errante urbano"] = {
1247783,
},
["Recoger barril de Villanorte"] = {
1247784,
},
["Recoger cajón de almacenamiento de madera"] = {
1247785,
},
["Recoger mesa de dibujo de arquitecto"] = {
1247786,
},
["Recoger expositor de armas de Ventormenta"] = {
1247787,
},
["Recoger parche de césped de Elwynn"] = {
1247788,
},
["Recoger plancha de césped de Elwynn"] = {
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
["Recoger cabeza de colmipala montada de Nesingwary"] = {
1247793,
},
["Recoger cabeza de alce montada de Nesingwary"] = {
1247794,
},
["Recoger rotonda corrompida por el Vacío"] = {
1247795,
},
["Recoger silla de madera áspera"] = {
1247796,
},
["Recoger parche de césped pequeño de Elwynn"] = {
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
["Invocar mercenario hambriento"] = {
1247811,
1247813,
1247821,
1247824,
1247866,
1247868,
},
["Escuplosión"] = {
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
["Quitar transfiguraciones actuales"] = {
1247917,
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
["Peso de la pérdida"] = {
1247957,
},
["Regreso de pérdida"] = {
1247958,
},
["Orador del sino: opción 1"] = {
1247961,
},
["12.0 Max Campaign - Ch 1 - Technicians Servicing Warframe"] = {
1247962,
},
["[DNT] Ping Steward - Cover"] = {
1247964,
},
["Orador del sino: opción 2"] = {
1247968,
},
["Orador del sino: opción 3"] = {
1247969,
},
["[DNT] Healing Wave"] = {
1247970,
},
["Deflagración luzmarcada"] = {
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
["Prueba de Eternus: Ocaso del infinito"] = {
1247979,
1247980,
},
["Sobrecelo"] = {
1247982,
},
["Ocaso del infinito"] = {
1247983,
},
["Asesino motivado"] = {
1247993,
},
["Prueba de Eternus: Reflejos crepusculares"] = {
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
["Terminus oscuro"] = {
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
["Patadas viscosas"] = {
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
["Recoger cofre del tesoro de dragón nimbo dorado"] = {
1248037,
},
["Elección de recapitulación"] = {
1248038,
},
["Recoger expositor de armas de los Cinco Albores"] = {
1248039,
},
["Recoger santuario de los Cinco Albores del Pez Humeante"] = {
1248040,
},
["Recoger carrito de estofado Zarpa Férrea"] = {
1248041,
},
["Recoger farol de hierro oculto"] = {
1248042,
},
["Recoger farola de Ventormenta"] = {
1248043,
},
["Recoger réplica del Altar de Sangre vil"] = {
1248044,
},
["[DNT] [AUTOGEN] Collect Dreadscar Battle Planning Map - do not use - new asset"] = {
1248045,
},
["Recoger mesa de planificación de los Cinco Albores"] = {
1248046,
},
["Recoger estandarte de Cosecha Oscura"] = {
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
["Reflejos crepusculares"] = {
1248053,
1248054,
1249912,
},
["[DNT] Massive Damage"] = {
1248056,
},
["Esencia combinada"] = {
1248064,
},
["Potenciación de traslado"] = {
1248066,
},
["Portal a Aguja del Pesar"] = {
1248069,
1248075,
},
["[DNT] Bomb Spore Cosmetic"] = {
1248072,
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
["Ropa de gala de corsario salobenque"] = {
1248104,
},
["Esqueje deformado por el vacío"] = {
1248105,
1248107,
1248307,
},
["Extracción de fibra"] = {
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
["Portal a Foso del Resentimiento (Calabozo: Arena Rajavacío)"] = {
1248113,
1248117,
},
["Espía crepuscular"] = {
1248114,
1266712,
},
["Iniciar Emisaria"] = {
1248118,
},
["[DNT] Cosmetic Attack"] = {
1248124,
1248125,
},
["Pago con sangre"] = {
1248126,
},
["Holy Dissolve In + Poof"] = {
1248127,
},
["Quedarte un rato - Drama familiar"] = {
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
["Arrojar señal"] = {
1248157,
},
["Carrera de Luz"] = {
1248158,
},
["Entorpecer presa"] = {
1248159,
},
["¿Qué hay para almorzar?"] = {
1248164,
},
["Recoger gong de monasterio"] = {
1248166,
},
["Recoger biblioteca de Cicatriz Aterradora"] = {
1248167,
},
["Recoger estrado de Cicatriz Aterradora"] = {
1248168,
},
["[PH] Trigger Minigame"] = {
1248170,
},
["Daga al cuello"] = {
1248172,
1249933,
},
["Recoger máscara tiki furiosa"] = {
1248176,
1306499,
},
["Recoger máscara vudú misteriosa"] = {
1248177,
},
["Recoger máscara amani tocada por los espíritus"] = {
1248178,
},
["Recoger mesa del Vacío cósmico"] = {
1248179,
},
["Recoger estatua altonata resplandeciente"] = {
1248180,
},
["[DNT] Slow Aura"] = {
1248183,
1295373,
},
["[DNT]anim swap overwrite"] = {
1248185,
},
["Teletransporte: Frontal de la Muerte"] = {
1248186,
1253942,
1289775,
},
["Invocar secacorteza"] = {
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
["Corte fásico"] = {
1248209,
1248211,
},
["Teleport to Entrance (DNT)"] = {
1248212,
},
["Jurasangre"] = {
1248214,
},
["Conjunto: Mantón alado de centinela vacuo"] = {
1248215,
},
["[DNT]Littler machine on"] = {
1248216,
},
["Conjunto: Capa vil sañosa de sabueso calcinado"] = {
1248220,
},
["Conjunto: Plumas de la madre águila"] = {
1248221,
},
["As de los cielos"] = {
1248222,
1248731,
},
["Conjunto: Capas rúnicas inmaculadas de tejehechizos"] = {
1248223,
},
["Conjunto: Sudarios del heraldo de medianoche"] = {
1248224,
},
["Conjunto: Luminosidad efímera de augur"] = {
1248225,
},
["Conjunto: Brisa de tormentas caídas"] = {
1248226,
},
["Invocar a Astre"] = {
1248227,
1248732,
},
["Conjunto: Capas doradas del batallón luminoso"] = {
1248228,
},
["Conjunto: Recuerdos de una estrella moribunda"] = {
1248230,
},
["Conjunto: Esclavinas del eclipse súbito"] = {
1248231,
},
["Conjunto: Chales de furia canalizada"] = {
1248232,
},
["Conjunto: Demencia omnividente del inquisidor"] = {
1248233,
},
["Conjunto: Capas del arma viviente"] = {
1248234,
},
["Vestiduras de zancavacío"] = {
1248235,
},
["Ira de la vinculadora de almas"] = {
1248236,
},
["Recoger brasero colgante tauren"] = {
1248238,
},
["Posibilidades infinitas"] = {
1248240,
1248244,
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
1271557,
1271597,
1271708,
},
["Aggro Nearby"] = {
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
["Zarpar a Lunargenta"] = {
1248297,
},
["[DNT] House Purchased"] = {
1248306,
1265354,
},
["Crestacuerno kalu'ak"] = {
1248309,
},
["Conjunto: Vestimenta de vidente desatado"] = {
1248310,
},
["Conjunto: Atuendo de hoja desatada"] = {
1248311,
},
["Conjunto: Equipo de asediador desatado"] = {
1248312,
},
["Conjunto: Placa completa de capitán desatado"] = {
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
["Recoger planetario de Cosecha Oscura"] = {
1248330,
},
["Barrotes de prisión"] = {
1248332,
},
["Loom'ithar[DNT]"] = {
1248336,
},
["Dispensador de bombalones automático dañado"] = {
1248340,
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
["Mala impresión tridimensional"] = {
1248428,
1248429,
},
["Propulsor a biocombustible dañado"] = {
1248431,
},
["[DNT] 11.2 Raid - Manaforge - Electric Pipe - Sound Squisher"] = {
1248441,
},
["Recoger candelero de humo"] = {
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
["Dar señal a Astre"] = {
1248496,
},
["[DNT]Tank Teleport"] = {
1248499,
1248502,
1248506,
},
["Veneno del amo olvidado"] = {
1248501,
1248517,
1249934,
},
["[DNT] Shotgun Visual"] = {
1248503,
},
["Resplandor de arma"] = {
1248504,
1248653,
},
["Bolsa sin fondo de entropía"] = {
1248507,
},
["RPE Intro Scene Done (DNT)"] = {
1248512,
},
["Gancho arrancavuelos"] = {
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
["Nada de testigos"] = {
1248595,
1249946,
},
["[DNT] Spores"] = {
1248596,
},
["[DNT] Spore Fog"] = {
1248600,
},
["Activación de Nada de testigos"] = {
1248601,
},
["Moliendo hierbas de pantano"] = {
1248608,
1248609,
1281519,
1281520,
},
["Proyector de Vacío ren'dorei"] = {
1248610,
},
["Poste de luz ren'dorei"] = {
1248611,
},
["Cristal ambiental etercargado"] = {
1248612,
},
["Miraastros ren'dorei"] = {
1248613,
},
["Lámpara de Telogrus pequeña"] = {
1248614,
},
["Marco de fabricación ren'dorei"] = {
1248615,
},
["Orbe de distorsión ren'dorei"] = {
1248616,
},
["Tonel ren'dorei sólido"] = {
1248619,
},
["Banco de bronce cómodo"] = {
1248620,
},
["Tomo flotante tocado por el Vacío"] = {
1248621,
},
["Estante sin'dorei casero"] = {
1248622,
},
["Pluma de compositor vivaz"] = {
1248623,
},
["Pergamino sin'dorei abierto"] = {
1248624,
},
["Libro dorado de Canción Eterna"] = {
1248625,
},
["Pluma de fénix sin'dorei"] = {
1248626,
},
["Estantes de pared caseros"] = {
1248627,
},
["Pergamino colgante salvaje"] = {
1248628,
},
["Letrero de Harandar"] = {
1248630,
},
["Biblioteca alta y magnífica"] = {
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
["Ensamblar ornato"] = {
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
["Colocar runa"] = {
1248670,
},
["Verter mezcla de rito de muerte"] = {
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
["Talón de fuego aéreo"] = {
1248704,
1248705,
1248712,
},
["Fauces robavida"] = {
1248706,
1248708,
},
["Llevando vino"] = {
1248707,
},
["Activar la alarma"] = {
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
["Pila de cronoconsultas"] = {
1248769,
},
["Impulso imperturbable"] = {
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
["Eliminar a los testigos"] = {
1248793,
},
["Personal Phase - Aura [DNT]"] = {
1248794,
},
["Fragmento de arcanocristal expeditivo"] = {
1248795,
},
["Innegociable"] = {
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
["Eco forjado por el Vacío"] = {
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
["Bóveda del huracán"] = {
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
["Descomposición espectral"] = {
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
["Receptáculo atiborrado"] = {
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
["Puyabilis corrosiva"] = {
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
["Nulamarea de quietud"] = {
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
["Mandato de muerte sagrada"] = {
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
["Corona de subyugación de ébano"] = {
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
["Atrapasueños quiebraalmas"] = {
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
["Calles despejadas de Dalaran"] = {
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
["Florecimiento incipiente"] = {
1248982,
1260797,
},
["Trabajo ininterrumpido"] = {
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
["Conjunto: Ropajes de cultista crepuscular muy desgastados"] = {
1248993,
},
["[dnt] A Voice Inside: Voidcaster Ping"] = {
1248997,
},
["Varita de proporciones diminutas"] = {
1248999,
},
["Deflagración floral"] = {
1249002,
1260785,
},
["Descarga interrumpible"] = {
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
["Quejido aterrador"] = {
1249017,
1255156,
1265940,
},
["Bolita de furia"] = {
1249018,
},
["Juerguista musical"] = {
1249023,
},
["Saeta floreciente"] = {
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
["Golpe izquierdo"] = {
1249036,
},
["[DNT] Skyriding Area Trigger"] = {
1249038,
},
["Golpe derecho"] = {
1249039,
},
["Reset Interrupt (DNT)"] = {
1249042,
},
["Ahora toca \"Golpe izquierdo\""] = {
1249045,
1331083,
},
["Ahora toca \"Golpe derecho\""] = {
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
["Recoger réplica de la Forja maldita de los Nathrezim"] = {
1249083,
},
["Recoger réplica de la Forja de Odyn"] = {
1249084,
},
["Recoger posagujas illidari"] = {
1249085,
},
["Recoger brasero de Bastión del Cielo"] = {
1249086,
},
["Recoger mesa de guerra de Bastión del Cielo"] = {
1249087,
},
["Recoger estandarte illidari"] = {
1249088,
},
["Recoger centinela calavera illidari"] = {
1249089,
},
["Recoger estandarte valarjar"] = {
1249090,
},
["Recoger barril de celebración valarjar"] = {
1249091,
},
["Recoger escudo de pared valarjar"] = {
1249092,
},
["Lanzamientos de monedas sinoatadas"] = {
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
["¡Electrocutado!"] = {
1249104,
},
["Make Interactible - Targeted"] = {
1249109,
},
["Recibir sobrevestes"] = {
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
["Quitar yelmo de Nanea"] = {
1249132,
},
["[DNT] Turn Snapdragons"] = {
1249137,
},
["Aura de bomba de humo de arena"] = {
1249139,
},
["Canal: Haz del Vacío sobre sí"] = {
1249153,
},
["Haz de Canal ley"] = {
1249158,
},
["Sordo"] = {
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
["Zarza floraluz"] = {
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
["Jurapacto"] = {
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
["Fatalidad entregada"] = {
1249194,
},
["Echo Death Cosmetic"] = {
1249199,
1249200,
},
["Jolgorio de los elegidos"] = {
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
["Recoger mapa de exploración del Martillo Vil"] = {
1249218,
},
["Submerge (DNT)"] = {
1249222,
},
["Corte cruento"] = {
1249223,
},
["Dirt Credit [DNT]"] = {
1249224,
},
["Recoger incensario de preservador"] = {
1249225,
},
["Recoger expositor de armas dracthyr"] = {
1249226,
},
["Recoger alfombra elegante de evocador"] = {
1249227,
},
["Recoger estandarte ópalo de aumentador"] = {
1249228,
},
["Recoger mesa de fabricante dracónico"] = {
1249229,
},
["Recoger nidal de los Jinetes del Viento"] = {
1249231,
},
["Recoger expositor de lanzas del Bastión del Cielo"] = {
1249232,
},
["Recoger espejo de pie élfico"] = {
1249242,
},
["Recoger estatua sin'dorei reverente"] = {
1249243,
},
["[DNT] Cloak Currency"] = {
1249244,
1249245,
},
["Levantamiento oscuro"] = {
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
["Misiles arcanos potenciados"] = {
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
["Ardid final"] = {
1249281,
1326511,
1326512,
1326529,
},
["Cirugía infernal"] = {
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
["Danza con el demonio"] = {
1249288,
1332628,
1332630,
1332631,
1332640,
},
["Estética de marcha"] = {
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
["Demonio convocado"] = {
1249362,
1249366,
},
["Fatiga de entrenamiento"] = {
1249363,
},
["Stay Awhile Push [DNT]"] = {
1249364,
},
["Cierre de Argus"] = {
1249365,
1287397,
},
["Recoger réplica del Escrito de secretos viles"] = {
1249367,
},
["[DNT] Mor'duun Cosmetic Aura"] = {
1249368,
},
["Sal y sulfuro"] = {
1249370,
1327008,
},
["Minas de araña"] = {
1249371,
1327024,
},
["Saludar a vanguardia"] = {
1249375,
},
["Maleficio de zarza"] = {
1249378,
1328400,
1328403,
1328405,
1328413,
1328436,
1328443,
1328444,
},
["Espinas agonizantes"] = {
1249379,
1329613,
},
["Oscuridad lunar"] = {
1249382,
1316435,
1316437,
1316438,
1329044,
1329112,
1329114,
1329115,
1329136,
1329140,
1329162,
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
["Augurio nocturno"] = {
1249389,
1316428,
1316429,
1328480,
1328500,
},
["Oraciones del cruzado"] = {
1249392,
},
["Relicario sanguino"] = {
1249393,
},
["Caja enigmática de heraldo"] = {
1249394,
},
["[DNT] Skip Credit"] = {
1249397,
1278088,
},
["Daño de golpe crítico"] = {
1249411,
1249412,
1249413,
1249414,
1249415,
1249416,
1249569,
1331373,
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
["Familiar de la vieja bruja"] = {
1249429,
},
["Brote de gigante"] = {
1249431,
1332124,
},
["Marcha aliviada"] = {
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
["Ensueño de florespectral"] = {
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
["Sortilegio jubiloso - Etéreo"] = {
1249469,
},
["Botín secreto Zo"] = {
1249470,
},
["Botín secreto Ba"] = {
1249471,
},
["Botín secreto Om"] = {
1249472,
},
["Transmorfador de cártel"] = {
1249473,
},
["Descenso en picada carroñero"] = {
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
["Recuerdo de fuego"] = {
1249484,
},
["Siguiendo el camino de Awe'ohna"] = {
1249499,
},
["{DNT} Teleport to Halls of Awakening"] = {
1249527,
},
["Herramientas de la profesión"] = {
1249528,
1251603,
},
["Asalto llameante"] = {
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
["Carga de evasión"] = {
1249556,
1249557,
1249559,
},
["Cargas de evasión"] = {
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
["Conjunto: Colección de invierno de noble"] = {
1249608,
},
["Toque del Lago Elrendar"] = {
1249610,
},
["Conjunto: Colección de invierno de navegante"] = {
1249611,
},
["Conjunto: Colección de invierno de Drustvar"] = {
1249614,
},
["Relic 07 - Awe'ohna's Flight Path Completed [DNT]"] = {
1249616,
},
["Arena violenta"] = {
1249621,
},
["Conjunto: Colección de invierno tocada por el Vacío"] = {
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
["Hendimiento nulo"] = {
1249645,
1282745,
},
["Invocar a Cerul"] = {
1249647,
},
["Favor de los reshii"] = {
1249651,
},
["Tajo nulo"] = {
1249652,
},
["Recoger saco de suministros amani"] = {
1249653,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_Tool03.m2"] = {
1249654,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Storage_Barrel01.m2"] = {
1249655,
},
["Recoger barril fungálido"] = {
1249656,
},
["En comunión con el fuego"] = {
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
["Fibras receptoras"] = {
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
["Plumas infundidas"] = {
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
["Golpes de combo: Pisotón cenital"] = {
1249763,
},
["Golpes de combo: Relámpago crepitante de jade"] = {
1249764,
},
["Golpes de combo: Puñetazo de dragón giratorio"] = {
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
["Flecha glauca"] = {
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
["Telaraña redondeada"] = {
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
["Brigada de Cara Melo"] = {
1249811,
1330937,
},
["Ritual de la cacería"] = {
1249812,
},
["Traer a la brigada"] = {
1249813,
1330988,
},
["Entrada de Taz'Rah"] = {
1249814,
1249835,
1249992,
},
["Salpicón corrosivo"] = {
1249820,
},
["Regalador del vecindario"] = {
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
["Recoger cartel de calle de Punto del Fundador"] = {
1249842,
},
["Recoger cartel de navegación de Punto del Fundador"] = {
1249843,
},
["Recoger brasero de devastador"] = {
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
["Bendición de los fungálidos"] = {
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
["Escoba de envíos"] = {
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
["Cosecha vampírica"] = {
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
["Recogiendo carga arcana"] = {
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
["Golpe de ruina sombría"] = {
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
["Protección caparazonada"] = {
1250021,
},
["Torbellino tempestuoso"] = {
1250024,
},
["{DNT} Teleport to Shadow Point"] = {
1250025,
},
["Drink Wine [DNT]"] = {
1250028,
},
["Temporizador de resurrección"] = {
1250031,
},
["[DNT] Dummy Ping - Ogre"] = {
1250035,
},
["Golpe inspirador"] = {
1250036,
},
["Paquete médico"] = {
1250037,
},
["Combo armónico"] = {
1250041,
},
["Técnica del eco"] = {
1250042,
},
["Broom Ride [DNT]"] = {
1250057,
},
["Cazar fantasma"] = {
1250058,
},
["[DNT] Grant Kill Credit in Radius: Good Neighbor [1]"] = {
1250066,
},
["Fantasmas recolectados"] = {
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
["Conjunto: Atuendo forestal de aldeano"] = {
1250083,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_Lantern01.m2"] = {
1250086,
},
["Recoger bienvenida dorada sin'dorei"] = {
1250092,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_Lantern01_Unlit.m2"] = {
1250093,
},
["[DNT] Skybox Test"] = {
1250097,
},
["[DNT] Rare FX"] = {
1250107,
},
["[DNT] Decor Tutorial Choice"] = {
1250108,
},
["Conjunto: Atuendo costero de aldeano"] = {
1250109,
},
["Conjunto: Atuendo campestre de aldeano"] = {
1250112,
},
["Conjunto: Atuendo urbano de aldeano"] = {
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
["Gases de Vial carmesí"] = {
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
["[DNT]Energize Binder"] = {
1250174,
},
["[DNT]Energize Binder start"] = {
1250176,
},
["[DNT]Energize Binder Whole"] = {
1250177,
},
["Agilidad liberadora"] = {
1250187,
},
["Rabia ancestral"] = {
1250190,
},
["Wine Tray [DNT]"] = {
1250192,
},
["Reproducción de sapos"] = {
1250199,
1250200,
},
["[dnt] 12.0 - Silvermoon - Jet Says A - Sig Roth B"] = {
1250202,
},
["[dnt] 12.0 - Silvermoon - Roth Says B - Sig Jet C"] = {
1250205,
},
["Matar a Burbujas"] = {
1250210,
},
["Colocando trampas"] = {
1250211,
},
["Sit + Hold Wine [DNT]"] = {
1250217,
},
["Recoger apoyapiés de madera pequeño"] = {
1250219,
},
["Recoger expositor de armas con colmillos"] = {
1250220,
},
["Recoger bañera de Orgrimmar vacía"] = {
1250221,
},
["Recoger letrero de piedra con runas"] = {
1250222,
},
["Taxinodo: Fasenáutica"] = {
1250235,
1255779,
},
["Runa vil de protección"] = {
1250244,
1250251,
1250258,
},
["Abandonar la fasenáutica"] = {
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
["Carga resiliente"] = {
1250270,
},
["Maestría en diablillos"] = {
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
["Crestacuerno antiballenas"] = {
1250285,
},
["Crestacuerno zancatémpanos"] = {
1250287,
},
["Crestacuerno pisarriscos"] = {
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
["Summon Storm Feathers Spell U.I."] = {
1250311,
1290940,
},
["Summon Storm Feather, Reset"] = {
1250312,
1290942,
},
["Flor fantasma"] = {
1250314,
},
["Condicionamiento congelado"] = {
1250315,
},
["Flor fantasma exuberante"] = {
1250317,
},
["Instinto de envenenador"] = {
1250318,
1250319,
},
["Recompensa de regicidio"] = {
1250325,
1250331,
},
["Recoger expositor de armas del Recinto del Disparo Certero"] = {
1250326,
},
["Recoger réplica del Tomo de los ancianos"] = {
1250327,
},
["Recoger mapa de planificación de la Espada de Ébano"] = {
1250328,
},
["Recoger tomo de la Espada de Ébano"] = {
1250329,
},
["Recoger mesa de trabajo de Acherus"] = {
1250330,
},
["Recoger expositor de armas de la Espada de Ébano"] = {
1250332,
},
["Agregar cuadro \"Dicha otoñal eterna\""] = {
1250343,
},
["Agregar cuadro \"Corazón de Quel'Thalas\""] = {
1250344,
},
["Agregar cuadro \"Ciudadela de Vacío interminable\""] = {
1250345,
},
["Agregar cuadro \"Baluarte forestal\""] = {
1250346,
},
["Agregar cuadro \"La infranaturaleza glauca\""] = {
1250347,
},
["Recoger réplica de la Forja de almas de Acherus"] = {
1250348,
},
["Recoger estandarte de la Espada de Ébano"] = {
1250349,
1256817,
},
["Depósito desolado"] = {
1250351,
},
["Recoger réplica del Altar de la Caza Eterna"] = {
1250352,
},
["Recoger galería de arquero de la Senda oculta"] = {
1250353,
},
["Recoger réplica de Relatos de la caza"] = {
1250354,
},
["Recoger estandarte de la Senda oculta"] = {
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
["Alimallaguina"] = {
1250360,
},
["Reptasedas"] = {
1250361,
},
["Sapenumbroso"] = {
1250362,
},
["Pangolil"] = {
1250363,
},
["Tempo elemental"] = {
1250364,
},
["Dracohalcón bebé verde"] = {
1250365,
},
["Esporiélago azur"] = {
1250366,
},
["Sanguijuela de pantano púrpura"] = {
1250367,
1267222,
},
["Sanguijuela de pantano verde"] = {
1250368,
},
["Lagarto mordedor bebé negro"] = {
1250369,
},
["Papacuajo tostado"] = {
1250371,
},
["Intelecto vil"] = {
1250372,
},
["Zancarboleda tostado"] = {
1250373,
},
["Volantón akil"] = {
1250374,
},
["Rituales practicados"] = {
1250375,
},
["Aura de Regreso a casa de Plumatormenta"] = {
1250376,
},
["Ilusión espectral"] = {
1250378,
1250385,
},
["Implosión mejorada"] = {
1250384,
},
["Recoger vela de Tirisgarde"] = {
1250389,
},
["Recoger mapa de guerra de Tirisgarde"] = {
1250390,
},
["Recoger brasero de Tirisgarde"] = {
1250391,
},
["Recoger estandarte de los Tejesueños"] = {
1250392,
},
["Recoger recorte de la Semilla de los tiempos"] = {
1250393,
},
["Ranged Sheath [DNT]"] = {
1250397,
1252713,
},
["Generic - Freeze Animation (Combat Wound)"] = {
1250398,
},
["Asesino revelado"] = {
1250399,
},
["Hold Sword [DNT]"] = {
1250400,
1254383,
},
["Light [DNT]"] = {
1250401,
},
["Lleno de anguilas eléctricas"] = {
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
["Montura fásica"] = {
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
["Ur'zul de bilis"] = {
1250481,
},
["Ur'zul fantasmal"] = {
1250482,
},
["Montura de fasenáutica"] = {
1250484,
1250635,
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
["Ola de calor alascuas"] = {
1250508,
},
["Explorafases doméstico"] = {
1250517,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Tocho - 02 - Guardian"] = {
1250522,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Lyssabel - 01 - Guardian"] = {
1250525,
},
["Décimo revelado"] = {
1250827,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Lyssabel - 02 - Guardian"] = {
1250526,
},
["Núcleo espiraluz"] = {
1250527,
},
["Frasco de correcargamentos"] = {
1250533,
},
["Eco de la maldición ineludible"] = {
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
["Gancho torcido de Remache"] = {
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
["Brecha del núcleo"] = {
1250568,
1257692,
},
["Usar casco"] = {
1250569,
},
["Recoger réplica del Altar de los antiguos reyes"] = {
1250570,
},
["Recoger estandarte de la Mano de Plata"] = {
1250571,
},
["Recoger alfombra de pasillo del Santuario de la Luz"] = {
1250572,
},
["Recoger réplica del Tratado de los antiguos reyes"] = {
1250573,
},
["Recoger candelabro del Santuario de la Luz"] = {
1250574,
},
["Recoger tributo a los caídos de la Mano de Plata"] = {
1250575,
},
["Recoger expositor de armas de la Mano de Plata"] = {
1250576,
},
["Lomopizarra perdido entre fases"] = {
1250578,
},
["Recoger estandarte de Tirisgarde"] = {
1250579,
},
["Semilla de la naturaleza devoradora"] = {
1250580,
1259351,
1259352,
},
["Replicador de gelatina"] = {
1250584,
},
["Listo para tomar represalias"] = {
1250586,
},
["Llama vinculante"] = {
1250587,
1283373,
},
["Reserva de permaescarcha"] = {
1250588,
1260321,
},
["Plaga reptante"] = {
1250589,
1264146,
1264156,
},
["Medicina micólica"] = {
1250591,
1264293,
},
["Recoger lápida de Punto del Fundador"] = {
1250592,
},
["Recoger lápida de Punto del Fundador pequeña"] = {
1250593,
},
["Recoger lápida de Punto del Fundador alta"] = {
1250594,
},
["Recoger lápida de Punto del Fundador grande"] = {
1250595,
},
["Susurro de la crepusculánima"] = {
1250596,
},
["Corazón de viento"] = {
1250599,
},
["Relámpago del Vacío"] = {
1250600,
},
["Ojo del Vacío asfixiante"] = {
1250601,
1255476,
},
["Receptáculo de almas"] = {
1250602,
1265513,
},
["Retoño del albarraíz"] = {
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
["Energía de la consola"] = {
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
["Hambre grupal"] = {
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
["Tamiz de arcanomatriz"] = {
1250671,
},
["[DNT] Channel Up Arcane Energy - Left Hand - No Anim"] = {
1250673,
},
["[DNT] Channel Up Arcane Energy - Right Hand - No Anim"] = {
1250674,
},
["Recoger pozo del Vacío del Cónclave de Luz Abisal"] = {
1250677,
},
["Recoger pedestal del cónclave"] = {
1250678,
},
["Recoger pozo de Luz Abisal"] = {
1250679,
},
["Recoger altar del guardián conjurado"] = {
1250680,
},
["Recoger tomo del corrupto"] = {
1250681,
},
["Tesoros de coleccionista"] = {
1250683,
},
["Súplica radiante"] = {
1250684,
},
["Emisario avaro"] = {
1250685,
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
["[DNT] Housing - Tutorials - 03 - Decorating Started"] = {
1250703,
},
["[DNT] Housing - Tutorials - 03 - Decorating Midpoint"] = {
1250704,
},
["[DNT] Housing - Tutorials - 03 - Decorating Complete"] = {
1250705,
},
["Ritual arcano"] = {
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
["Reserva de arcavino de Lady Marilin"] = {
1250711,
1257810,
1257884,
},
["Reparando cerca"] = {
1250714,
},
["Kill Credit: Hieron Approached (DNT)"] = {
1250716,
},
["Restringido... por ahora"] = {
1250720,
},
["Tentempié eterno"] = {
1250721,
},
["Tromba de descarga de fuego"] = {
1250722,
},
["Disfruta de un bocadillo"] = {
1250723,
},
["Truenos"] = {
1250726,
},
["[DNT] Summon Hunter"] = {
1250730,
},
["Injerto de Luz"] = {
1250731,
},
["Farol apagado"] = {
1250734,
},
["Angustia mental"] = {
1250735,
1250737,
},
["Farol encendido"] = {
1250736,
},
["Draco thorignir"] = {
1250740,
},
["FX - Helpers - Dawnwell - 01 - Pool - Aura - EZ"] = {
1250743,
},
["Aura de agudeza"] = {
1250745,
1250746,
},
["Summon Storm Feather, Reset (SELF)"] = {
1250749,
1290953,
},
["Abrazo de la noche"] = {
1250761,
},
["Asesina del dolor"] = {
1250763,
1250823,
},
["Rare 08 - Solo - Blooming Lattice - Fish, Deep Sea - Speed Increase +Custom Spell 01 Animation [DNT]"] = {
1250771,
},
["Gamescom 2025 [DNT]"] = {
1250774,
},
["Crepúsculo devastador"] = {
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
["Autonomía falsa"] = {
1250806,
},
["Ejecución inapelable"] = {
1250807,
},
["Veneno de sed de alma"] = {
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
["Fuerza de convicción"] = {
1250820,
},
["Rajadura odiosa"] = {
1250824,
},
["Exposición al Vacío"] = {
1250828,
1250832,
1273001,
},
["Papacuajo saltarín"] = {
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
["Recoger trono de señor vrykul"] = {
1250856,
},
["Recoger holocomunicador de la Legión"] = {
1250858,
},
["Recoger cadena colgante de acero vil"] = {
1250859,
},
["Recoger antorcha vil de la Legión"] = {
1250860,
},
["Recoger foso de corrupción"] = {
1250861,
},
["Recoger brasero vil de la Legión"] = {
1250862,
},
["Agregar afijo de piedra angular: Ocaso del infinito"] = {
1250864,
},
["Agregar afijo de piedra angular: Portales del tiempo manifestados"] = {
1250865,
},
["Agregar afijo de piedra angular: Reflejos crepusculares"] = {
1250866,
},
["Piedra de hogar de cronoaventurero"] = {
1250878,
},
["Basilisco piedra ley"] = {
1250879,
},
["Basilisco de laja vil"] = {
1250880,
},
["Basilisco aguamarina"] = {
1250881,
},
["Acechador nefasto illidari"] = {
1250882,
},
["Acechador de añublo illidari"] = {
1250884,
},
["Vetecuerno de las Tierras Altas"] = {
1250886,
},
["Conjunto: Guardahombros del vidente trotapáramos"] = {
1250890,
},
["Conjunto: Capas antiguas de los reshii"] = {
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
["Lanzamiento de volante"] = {
1250893,
1250895,
},
["Comandante diablesco"] = {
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
["Esencia cronodistorsionada de lenguavermis"] = {
1250908,
},
["[PH] Void Ritual"] = {
1250909,
},
["Clarividente"] = {
1250914,
},
["Lenguavermis cronodistorsionado"] = {
1250915,
},
["Guardián del Bosque"] = {
1250923,
},
["Red de columpio"] = {
1250929,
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
["Frenesí de bronce"] = {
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
["Grilletes de guerra"] = {
1250983,
},
["Golpes de combo: Patada de viento impetuoso"] = {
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
["Blandito"] = {
1251020,
},
["Emergencia de la falla"] = {
1251021,
1258610,
1258611,
1258622,
},
["Destruyendo altar"] = {
1251022,
},
["Gravemente herida"] = {
1251027,
},
["Perforación mental"] = {
1251029,
},
["Invocación dolorosa"] = {
1251030,
},
["Recoger cadena vertical de acero vil"] = {
1251031,
},
["Falla crepuscular"] = {
1251033,
1251034,
1251082,
1253649,
1253652,
1253726,
1254427,
1254428,
1272387,
1272395,
1272406,
1272413,
1272421,
1272424,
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
["Sentencia del Vindicador"] = {
1251045,
1251046,
1251049,
1251408,
1251427,
},
["Recoger trinche prohibido"] = {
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
["Vínculo tormentoso"] = {
1251059,
1251069,
},
["[DNT] Val'Sharah Nightmare Fog"] = {
1251060,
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
["Golpes hemorrágicos"] = {
1251091,
1251683,
},
["[DNT] Witness"] = {
1251094,
},
["Lynx Visual [DNT]"] = {
1251095,
},
["Sudario de lince"] = {
1251096,
},
["Ataque de las sombras"] = {
1251101,
1251102,
1251121,
},
["Toxina de cripta sangrienta"] = {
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
["Gloria concedida"] = {
1251143,
},
["Esencia corrosiva"] = {
1251145,
1289258,
1289260,
1289265,
},
["Recolección de artesano"] = {
1251147,
1251148,
1251150,
1251151,
},
["Desencantamiento de artesano"] = {
1251152,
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
},
["[DNT] Event Bonus - Random Reward"] = {
1251171,
},
["Chirrido temible"] = {
1251172,
1254566,
1254569,
1270857,
},
["Recoger cama de tortura de la Legión"] = {
1251177,
},
["Recoger antorcha vil de señor eredar"] = {
1251178,
},
["Recoger tapiz de cuero con colmillos"] = {
1251179,
},
["Recoger estandarte de cuero del Ventajo"] = {
1251180,
},
["Recoger altar de las llamas corruptas"] = {
1251181,
},
["Recoger yunque dracónico de formametales"] = {
1251182,
},
["Entramado de línea ley"] = {
1251183,
1251558,
1251579,
1251626,
1251804,
1251832,
1255817,
1265841,
},
["Recoger réplica de martillo de Grathardormu"] = {
1251184,
},
["Recoger regadera de jardinería"] = {
1251185,
1262485,
},
["Recoger atril de subastador dracónico"] = {
1251186,
1262487,
},
["Recoger grímpola de depositario obsidiana"] = {
1251187,
1262488,
},
["Recoger grímpola garfa oscura"] = {
1251188,
},
["Recoger pata de carnero asada"] = {
1251189,
1262489,
},
["Recoger carrito de comerciante draconiano"] = {
1251190,
1262490,
},
["Recoger balanza de medición de artesano"] = {
1251191,
},
["Recoger cristal de enseñanza del Nidal de Guerra"] = {
1251192,
1262491,
},
["Recoger dispositivo antiguo de weyrn"] = {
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
["Salidos del Vacío"] = {
1251199,
},
["Lucha fantasmal"] = {
1251201,
1251204,
},
["Apertura de portal al Vacío"] = {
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
["Águila de Altamontaña copárbol"] = {
1251255,
},
["Sable de maná leygélido"] = {
1251257,
},
["Abrir cofre abundante"] = {
1251258,
},
["Agregar afijo de piedra angular: Fortificación tiránica"] = {
1251259,
},
["Wave 1 Conversation"] = {
1251261,
},
["Wave 2 Conversation"] = {
1251262,
},
["Wave 3 Conversation"] = {
1251263,
},
["Sable de maná de la Fuente de la Noche"] = {
1251264,
},
["Sable de maná de arcabaya"] = {
1251265,
},
["Manarraya cicatrizvil"] = {
1251279,
},
["[DNT] Kill Credit Prep Defense"] = {
1251280,
1276150,
},
["Manarraya dientesangre"] = {
1251281,
},
["Manarraya albina"] = {
1251283,
},
["Manarraya luminosa"] = {
1251284,
},
["Corcel del crepúsculo"] = {
1251295,
},
["Trotasol dorado"] = {
1251297,
},
["Corcel turquesa"] = {
1251298,
},
["Pesadilla pesadumbría"] = {
1251300,
},
["[DNT] Explode + Dissolve"] = {
1251301,
},
["Listo para la extracción"] = {
1251303,
},
["Event Prep Start Conversation"] = {
1251304,
},
["Corcel óseo del triunfo"] = {
1251305,
},
["Corcel óseo de masacre"] = {
1251307,
},
["[DNT] Abundance Tutorial - Q02 - Abandon Spell"] = {
1251308,
1251722,
},
["Corcel óseo de plaga"] = {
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
["Armadura de trama"] = {
1251328,
1332067,
1332068,
},
["[dnt] tracking buff for Heals on Hand"] = {
1251330,
},
["Teletransportación del Vacío"] = {
1251332,
1293823,
1300994,
},
["Venda élfica"] = {
1251336,
},
["Rayo de Fuente Oscura"] = {
1251337,
},
["ABUNDANCIA GLORIOSA"] = {
1251339,
},
["Muestras de defensas"] = {
1251344,
},
["Resina apestada"] = {
1251345,
},
["[DNT] Kill Cred: Stage 1"] = {
1251349,
},
["Almohada de la reina de las Hadas"] = {
1251352,
},
["Recoger biombo de privacidad de Lunargenta"] = {
1251353,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_Screen02.m2"] = {
1251354,
},
["Recoger biombo de privacidad de luximadera carmesí"] = {
1251355,
},
["Avance de las sombras"] = {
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
["Sanación a mano"] = {
1251363,
},
["Particularmente rápida"] = {
1251371,
},
["Bola de fuego calcinante"] = {
1251372,
},
["Sobrecarga suprarrenal"] = {
1251373,
},
["Cosecha lúgubre"] = {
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
["Parejas de runas"] = {
1251382,
},
["Chowdown Seats Empty [DNT]"] = {
1251383,
},
["Prisma de salvaguarda"] = {
1251386,
1266508,
},
["Rayo de Fuente del Sol"] = {
1251387,
},
["Matriz de salvaguarda"] = {
1251388,
1251389,
1294321,
},
["Derrumbe celestial tormentoso"] = {
1251391,
1264788,
},
["Talbuk azabache cuernolargo"] = {
1251396,
},
["Zancarruinas granate"] = {
1251397,
},
["Talbuk pezuñaumbría cuernolargo"] = {
1251398,
},
["Talbuk argusiano cuernolargo"] = {
1251399,
},
["Talbuk berilo cuernolargo"] = {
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
["Activar posiciones defensivas"] = {
1251411,
},
["<DNT> Bear Mount"] = {
1251421,
},
["Armas guardadas"] = {
1251423,
1295929,
},
["Tomar armas"] = {
1251424,
1295930,
},
["<DNT> Instakill"] = {
1251430,
},
["Flores ardientes"] = {
1251432,
},
["Plumasol amani"] = {
1251433,
},
["Fotoprotección"] = {
1251435,
},
["Agente entumecedor"] = {
1251441,
1332065,
},
["Recoger armario de boticario de los Descoronados"] = {
1251442,
},
["Recoger suministros de boticario de los Descoronados"] = {
1251443,
},
["Recoger estandarte de los Descoronados"] = {
1251444,
},
["Recoger mesa de planificación de los Descoronados"] = {
1251445,
},
["Recoger réplica de crisol de los Descoronados"] = {
1251446,
},
["Recoger copia robada de Registro de sangre"] = {
1251447,
},
["Recoger estandarte del Cónclave de Luz Abisal"] = {
1251449,
},
["Recoger réplica de Altar de luz y sombra"] = {
1251450,
},
["Recoger réplica de Palabra del Cónclave"] = {
1251451,
},
["Recoger pergamino del Cónclave"] = {
1251452,
},
["Recoger enrejado de jardín frondoso"] = {
1251453,
},
["Recoger huevo fúngico colorido"] = {
1251454,
},
["Recoger huevo a lunares colorido"] = {
1251455,
},
["Recoger huevo a rayas colorido"] = {
1251456,
},
["Recoger luz de techo de flores de primavera"] = {
1251457,
},
["Recoger estante de flores de primavera"] = {
1251458,
},
["Paralizador"] = {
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
["Morderdura maligna"] = {
1251537,
},
["Invocar pilar de choque etéreo"] = {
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
["Púas venenosas"] = {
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
["Marcha de los eternos"] = {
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
["Marcador de poca salud"] = {
1251584,
1264116,
},
["[DNT] Abundance Tutorial - Q02 - Quest Complete"] = {
1251587,
},
["[UNUSE]Torbellino"] = {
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
["Iluminación arcana"] = {
1251594,
1284782,
},
["Reuniones infinitas con Moratari"] = {
1251596,
1251602,
},
["Embozo de muerte"] = {
1251598,
},
["Recoger columna de cristal carmesí"] = {
1251604,
},
["Recoger núcleo de cristal carmesí"] = {
1251605,
},
["Recoger fragmento de cristal carmesí"] = {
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
["[DNT] Abundant Tether"] = {
1251625,
1251710,
1251711,
1251712,
},
["Cosmetic - Sleep Zzz - Very Small Zs - Breakable [DNT]"] = {
1251628,
},
["Clamavientos amani"] = {
1251630,
},
["Conjunto: Colección forestal de aldeano"] = {
1251631,
},
["Piroexplosión cronoanómala"] = {
1251632,
},
["Conjunto: Colección costera de aldeano"] = {
1251633,
},
["[DNT] Active Conduit"] = {
1251634,
1265868,
},
["Conjunto: Colección campestre de aldeano"] = {
1251635,
},
["Conjunto: Colección urbana de aldeano"] = {
1251636,
},
["Recoger forja de fabricante dracónico"] = {
1251637,
},
["Recoger mesa de bar del Ventajo pequeña"] = {
1251638,
},
["Recoger altar elemental de la Vorágine"] = {
1251639,
},
["Recoger réplica de Palabras de viento y tierra"] = {
1251640,
},
["Recoger pedestal de sabiduría de la Vorágine"] = {
1251641,
},
["Recoger pieles de clarividente"] = {
1251642,
},
["Recoger estandarte de la Vorágine"] = {
1251643,
},
["Machaque de las sombras"] = {
1251645,
1260200,
},
["Ping Wyrm [DNT]"] = {
1251646,
},
["Extraer seda"] = {
1251647,
},
["Cristal de medianoche"] = {
1251650,
1251651,
1251652,
},
["Cristal del ocaso"] = {
1251653,
1251654,
1251655,
},
["Recoger aplique colgante con cuernos"] = {
1251656,
},
["Vinculación de ecos"] = {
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
["Engullidor de Tierras Altas"] = {
1251680,
},
["[dnt] Hold Crystal"] = {
1251681,
},
["Golpe nulo"] = {
1251682,
},
["Pavo peculiar"] = {
1251685,
},
["Sombra desligada"] = {
1251686,
1251701,
},
["[DNT] - Fire"] = {
1251687,
},
["Pavo de guerra morado"] = {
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
["Planeabosques escarchizo"] = {
1251697,
},
["Mareo de invocación"] = {
1251709,
},
["Ira embotellada"] = {
1251715,
1332058,
},
["Golpe en unidad"] = {
1251717,
1251779,
},
["Dos contra todos"] = {
1251718,
},
["[DNT] Fix Fence"] = {
1251719,
},
["[dnt] Hand Crystal"] = {
1251720,
},
["Vermis de maná púrpura"] = {
1251746,
},
["Renacuasalto"] = {
1251761,
},
["Planeabosques penachocinéreo"] = {
1251762,
},
["Planeabosques tallosombrío"] = {
1251764,
},
["Planeabosques ramaflor"] = {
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
["Vermis de maná colérico"] = {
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
["Presentando cristal"] = {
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
["Tierra consumidora"] = {
1251799,
},
["[DNT] Create Purple Hawkstrider"] = {
1251816,
},
["Guion de la compañía de la Luz"] = {
1251817,
1262496,
},
["Corazón de hambre ancestral"] = {
1251822,
1262753,
},
["Corriente de Akil'zon"] = {
1251827,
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
["Manifestar oscuridad"] = {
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
["Don de Guardián ancestral"] = {
1251876,
1251877,
},
["Recoger restos de madera pintada"] = {
1251879,
},
["Recoger montón de restos de madera pintada"] = {
1251880,
},
["Recoger arco Cenarion"] = {
1251881,
},
["Recoger mapa de exploración del Anillo de la Tierra"] = {
1251882,
},
["Recoger campanas de la Vorágine"] = {
1251884,
},
["Conjunto: Armadura de tela de Belicista forjado"] = {
1251895,
},
["Conjunto: Armadura de cuero de Belicista forjado"] = {
1251896,
},
["Conjunto: Armadura de malla de Belicista forjado"] = {
1251897,
},
["Conjunto: Armadura de placas de Belicista forjado"] = {
1251898,
},
["Arsenal: Armas de Belicista forjado"] = {
1251899,
},
["Recoger bolsa de viaje de Bel'ameth"] = {
1251901,
},
["Barrera de piedra del Vacío"] = {
1251903,
},
["Llamas del fénix"] = {
1251907,
1251908,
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
["Terrores del ocaso"] = {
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
["Templeluz"] = {
1251920,
},
["Emerrrgl"] = {
1251934,
},
["Abismorraíz"] = {
1251939,
},
["Brindar"] = {
1251943,
},
["Ciclón de hacha"] = {
1251953,
1251982,
},
["Dissolve Away"] = {
1251980,
},
["Arreglo protector de piedra del Vacío"] = {
1251983,
1252022,
},
["[DNT] Grapple Point"] = {
1251985,
},
["[DNT] Valeera Bark - Charge"] = {
1251988,
},
["Salva de descarga de fatalidad"] = {
1251989,
},
["Examinando girasol..."] = {
1251999,
},
["[DNT] Dummy Sound Aura"] = {
1252001,
},
["Diablillos antiguos"] = {
1252002,
},
["Diablillo antiguo"] = {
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
["¿Embrujada?"] = {
1252029,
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
["Conjunto: Armadura de tela de Belicista premiado"] = {
1252052,
},
["Conjunto: Armadura de cuero de Belicista premiado"] = {
1252055,
},
["Conjunto: Armadura de malla de Belicista premiado"] = {
1252056,
},
["Conjunto: Armadura de placas de Belicista premiado"] = {
1252057,
},
["Arsenal: Armas de Belicista premiado"] = {
1252059,
},
["Cosmetic Portal"] = {
1252060,
},
["Robo de vida entrópico"] = {
1252062,
},
["Generic: Hammering w/ Hammer, Inherit Alpha (Hufton)"] = {
1252063,
},
["Conjunto: Armadura de tela de Belicista astral"] = {
1252066,
},
["Chillido explosivo"] = {
1252067,
1277773,
1277774,
},
["Conjunto: Armadura de cuero de Belicista astral"] = {
1252068,
},
["Conjunto: Armadura de malla de Belicista astral"] = {
1252069,
},
["Conjunto: Armadura de placas de Belicista astral"] = {
1252070,
},
["Arsenal: Armas de Belicista astral"] = {
1252071,
},
["Llamado oscuro"] = {
1252072,
1252074,
1252076,
1252134,
1280168,
},
["Brillando de abundancia"] = {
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
["Desenredar circuitos"] = {
1252086,
},
["Retirar tomo"] = {
1252088,
},
["Conjunto: Equipo de batalla de rocío marítimo"] = {
1252090,
},
["Maldición de pavor"] = {
1252095,
1260197,
},
["Trueno severo"] = {
1252096,
},
["Podando vides"] = {
1252109,
},
["Ping RP (DNT)"] = {
1252113,
1269293,
1269295,
1269299,
1271670,
},
["Marca de consumo"] = {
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
["Piedra libre"] = {
1252124,
},
["Revincular"] = {
1252125,
},
["Nueva partida"] = {
1252128,
},
["Fénix en alza"] = {
1252136,
1252143,
1252144,
},
["Find Crystals Ping (DNT)"] = {
1252142,
},
["Cacería de cristales"] = {
1252145,
},
["[DNT] Throw Head"] = {
1252146,
1258977,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Statue01_Mirrored.m2"] = {
1252150,
},
["Implosión de nulizona"] = {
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
["Trapeador"] = {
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
["Favor de bendiciones azerothianas"] = {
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
["Abrumado por la angustia"] = {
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
["Enfoque de las sombras"] = {
1252226,
},
["Adiestrador de mascotas mágico"] = {
1252228,
},
["Entrance [DNT]"] = {
1252379,
1293663,
},
["Recoger cobertizo de exteriores sombraluna"] = {
1252380,
},
["Recoger poste de cerca draénico"] = {
1252381,
},
["Recoger otomana draénica"] = {
1252382,
},
["Recoger carro de madera pandaren"] = {
1252384,
},
["Recoger taza de kafa del comandante"] = {
1252385,
1262467,
},
["Recoger taza de kafa de cerámica"] = {
1252386,
},
["Recoger molinillo de kafa de Dalaran"] = {
1252387,
1262471,
},
["Golpe sometedor"] = {
1252390,
},
["Espíritu de K'aresh"] = {
1252394,
},
["Recoger tienda embaari bordada"] = {
1252395,
},
["Recoger mesa de madera draénica"] = {
1252396,
},
["Recoger mesa draénica cuadrada"] = {
1252397,
},
["Recoger invernadero sombraluna"] = {
1252398,
},
["Recoger estante de pared de madera draénico"] = {
1252399,
},
["Recoger expositor de armamento elodor"] = {
1252400,
},
["Recoger telescopio de astrónomo draenei"] = {
1252401,
},
["Recoger farol draenetista"] = {
1252402,
},
["Recoger mosaico \"Esperanza del alba\""] = {
1252403,
},
["Bramido aterrador"] = {
1252406,
},
["Descarga explosiva"] = {
1252409,
},
["Explosión de megaanulación"] = {
1252414,
1252417,
1252425,
1252429,
},
["Nova de prodigio"] = {
1252416,
},
["Marcador de tumba"] = {
1252420,
1263823,
1263831,
1263834,
1263837,
1263841,
1263865,
1306419,
1306423,
},
["Relámpago estruendoso (desatado)"] = {
1252431,
},
["Recoger fuente de Karabor pequeña"] = {
1252441,
},
["Recoger barril bendecido por la luna"] = {
1252442,
},
["Recoger fuente draénica"] = {
1252443,
},
["Tormenta de mayales"] = {
1252450,
1252621,
1252622,
1252628,
1282676,
1282677,
1282678,
1282679,
},
["Spinner (Vehicle)"] = {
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
["Liberar de las telarañas"] = {
1252478,
},
["Vid trepadora"] = {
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
["Caza precipitada"] = {
1252486,
},
["Caza concentrada"] = {
1252487,
},
["Caza magistral"] = {
1252488,
},
["Caza versátil"] = {
1252489,
},
["Limpiar derrame de aceite"] = {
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
["Estallido orbital"] = {
1252522,
1252701,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 04: Interact, Tripped (Hufton)"] = {
1252523,
},
["Bendición del capibara"] = {
1252524,
},
["Cosmetic Orb"] = {
1252528,
},
["Ingredientes recogidos"] = {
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
["Alma del mundo"] = {
1252540,
},
["Disociado"] = {
1252541,
},
["¡Carnicería!"] = {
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
["[dnt] Silvermoon gardener loop - spade dig"] = {
1252556,
},
["12.0 Z1 - Silvermoon Spawning - Cosmetic - Fire Beam Channel (RRN)"] = {
1252557,
},
["Hacia el sueño"] = {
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
["Enrollar carrete"] = {
1252574,
},
["Tormenta de falla del Vacío"] = {
1252577,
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
["Hurgando en barril"] = {
1252603,
1252619,
1252620,
},
["Muerte concentrada"] = {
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
["Fuego de draco azur"] = {
1252638,
},
["Recoger tumbona de Telredor"] = {
1252639,
},
["Recoger parrilla de Ventajo"] = {
1252640,
},
["Sobreponerse"] = {
1252645,
1252695,
},
["Recoger alfombra circular argusiana"] = {
1252647,
},
["Recoger enrejado de granjero draenei"] = {
1252648,
},
["Recoger cerca draénica"] = {
1252649,
},
["Recoger emblema de bendición de los naaru"] = {
1252651,
},
["Recoger aplique draenetista"] = {
1252652,
},
["Recoger lámpara grande draenetista"] = {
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
["Tomo de instrucción de combate"] = {
1252671,
1253373,
},
["Aplastar almas"] = {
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
["Hacia la batalla"] = {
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
["Vanguardia nula"] = {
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
["Armonización micelial"] = {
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
["Camino de la mangosta"] = {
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
["Ruptura orbital"] = {
1252757,
1252758,
},
["Pasaje de lazoluz"] = {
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
["Pantalla de temporizador"] = {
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
["Que vuelva a casa"] = {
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
["[DNT] Pathing Aura"] = {
1252812,
},
["Llamas de Jan'alai"] = {
1252817,
},
["Grito de victoria de Akil'zon"] = {
1252818,
},
["Paquete rebosante de botín"] = {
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
["Choque desgarrador"] = {
1252829,
},
["Dust Cloud (DNT)"] = {
1252830,
},
["Llamado a la guerra de Nalorakk"] = {
1252832,
1257183,
},
["[DNT] Ghost VFX"] = {
1252833,
},
["Recoger mapa del comando de Luz Abisal"] = {
1252835,
},
["Recoger mostrador de armas con colmillos"] = {
1252836,
},
["Cosmetic - Void Beam [DNT]"] = {
1252837,
1253102,
1265050,
1266272,
},
["Recoger enrejado dentado de Orgrimmar"] = {
1252839,
},
["Recoger banco de cuero"] = {
1252840,
},
["Agua calmas"] = {
1252841,
},
["[DNT] Green Spirit VFX"] = {
1252842,
},
["Eco de luz"] = {
1252844,
1252850,
1252851,
1252854,
1252855,
1252899,
1252907,
1256319,
1256320,
},
["12.0.5 Event - Prop Hunt - Label Bunny - New Round"] = {
1252845,
},
["Aprender mascotas argentas"] = {
1252847,
},
["Rugido desgarraalmas"] = {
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
["Energía dominante"] = {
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
["Multirrayo reductor"] = {
1252868,
},
["Recoger forja draénica"] = {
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
["Aguas abundantes"] = {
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
["Raíces forestales"] = {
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
["Hoja arcana"] = {
1252909,
1252910,
1265561,
},
["[dnt] Carrying Crate 12BE_BloodElf_Storage_Crate01"] = {
1252913,
},
["Recoger farola draenetista"] = {
1252915,
},
["Recoger fuente de Karabor grande"] = {
1252916,
},
["Recoger guirnalda de luces draenetista"] = {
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
["Desborde rebosante"] = {
1252925,
},
["Haz de celda"] = {
1252932,
},
["Quiebre de realidad"] = {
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
["Portal al Santuario de la Luz"] = {
1253355,
},
["Treasure - Unique, Simple 05 - Harandar - Flavor - Ongoing Love from Spawned Rescued Baby Potadpole"] = {
1252938,
},
["Portal a Refugio Claroargento"] = {
1252940,
},
["Orbe absorbido"] = {
1252941,
1252944,
},
["Imbuimiento de fuego salvaje"] = {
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
["Línea de celda vertical"] = {
1252973,
},
["Atrapando volantón halcón zancudo"] = {
1253011,
1253012,
},
["[dnt] Carrying Hay Stack Bale 11EA_Earthen_Storage_HayStack01"] = {
1253013,
},
["Expulsión de agua"] = {
1253014,
},
["Regando"] = {
1253015,
},
["Pescadores abisales: vehículo"] = {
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
["Trinidad de zarzal"] = {
1253028,
},
["Centelleante"] = {
1253031,
1254398,
},
["[dnt] Grooming Livestock"] = {
1253034,
},
["Ira canalizada"] = {
1253035,
},
["Saeta de roca"] = {
1253037,
},
["Nu'lan"] = {
1253038,
1253039,
},
["Cajón de reliquias vacío"] = {
1253042,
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
["Golpe triturador"] = {
1253065,
1253074,
1253161,
1253166,
1256931,
},
["Falange de las sombras"] = {
1253076,
1264237,
1264322,
1264326,
1264754,
1265586,
1284786,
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
["Add Ingredient 3 (DNT)"] = {
1253088,
},
["Add Ingrediant 4 (DNT)"] = {
1253091,
},
["Control de marea"] = {
1253093,
},
["Recoger mirada de Centinela Alaluna"] = {
1253095,
},
["Recoger fuente vil"] = {
1253096,
},
["Corriente veloz"] = {
1253099,
},
["Barrera albaluz"] = {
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
["Pata de saptor marchita"] = {
1253110,
1255226,
},
["Ídolo perdido de los hash'ey"] = {
1253111,
1282913,
},
["Wakrapuku silvano"] = {
1253112,
},
["Tratado de la parca del Vacío"] = {
1253113,
},
["Fisura del Vacío de eterno colapso"] = {
1253114,
},
["Urna de caos sellada"] = {
1253115,
1259442,
1259443,
},
["Ofrenda de luz"] = {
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
["Orden de castigador sagrado"] = {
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
["Gris-gris de seguridad"] = {
1253122,
},
["Corcel castaño"] = {
1253129,
},
["Corcel de azufre"] = {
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
["¡Dentellada!"] = {
1253148,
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
["Explosión de generación de orbe"] = {
1253188,
},
["Hurgando adentro"] = {
1253198,
},
["[DNT] Sporbit Despawn - Cosmetic"] = {
1253215,
},
["Chispa de flor de sol"] = {
1253226,
},
["Misiles de magia nula"] = {
1253227,
1253228,
1253229,
1253230,
1253237,
},
["[DNT] Door VFX"] = {
1253235,
},
["Corrupción del atracón"] = {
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
["Arremetida de flor de sol"] = {
1253252,
},
["Embate vorpal"] = {
1253254,
1281756,
},
["Habilidad de embate elegida"] = {
1253258,
},
["Cell State 03"] = {
1253266,
1273135,
},
["Estallido de raíz"] = {
1253267,
},
["Tajo vorpal"] = {
1253269,
},
["Recoger decoración de prueba"] = {
1253273,
},
["Vino tinto de Elrendar de Areyn"] = {
1253282,
1257808,
1257863,
},
["Vino clarete crepuscular de Zalene"] = {
1253287,
1257830,
1257894,
},
["Abandonar / Darse por vencido"] = {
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
["Miniaplastadora 9000"] = {
1253296,
1253301,
},
["Aprender Carrera"] = {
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
["Agente de la alegría"] = {
1253319,
1253323,
},
["Recrecimiento vicioso"] = {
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
["Infusión arcana de Limien"] = {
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
["Despertarse"] = {
1253341,
1308121,
},
["Hold Poisoned Weapon [DNT]"] = {
1253342,
},
["Cupcake Tray [DNT]"] = {
1253343,
},
["Jarabe de melón de Landraelanis"] = {
1253344,
1253345,
1257811,
1257885,
},
["Visión flotanubes de Heron"] = {
1253347,
1256593,
1257801,
},
["Esencia de mariposa de Nara"] = {
1253350,
1257824,
1257889,
},
["Merlot danzarín de Ocaso Marchito"] = {
1253352,
1257823,
1257888,
},
["Arcane Cupcake [DNT]"] = {
1253353,
},
["Vino blanco velofulgente de Vehn"] = {
1253354,
1257829,
1257893,
},
["Sable abisal"] = {
1253357,
1265822,
},
["Dualidad del tormento"] = {
1253358,
},
["Relicario de maná inestable"] = {
1253360,
},
["Cuestión de sangre de Quarelestra"] = {
1253361,
1257826,
1257891,
},
["Surgimiento meteórico"] = {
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
["Camino al olvido"] = {
1253399,
},
["[DNT] Lightbloom Arrival Cosmetic"] = {
1253401,
},
["Estado de la materia"] = {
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
["Aprender escudo"] = {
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
["Inmunidad de rebaño"] = {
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
["Cargando un papasapo"] = {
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
["Círculo marchitante"] = {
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
["Eco temible"] = {
1253489,
},
["Pergamino de logística"] = {
1253492,
},
["Supercorrupción"] = {
1253493,
1261203,
},
["Recoger bandeja de fiesta de Canción Eterna"] = {
1253494,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Food_LargePlatter02.m2"] = {
1253495,
},
["Recoger bandeja de postre de Canción Eterna"] = {
1253496,
},
["Recoger uvas de Bruma Dorada"] = {
1253498,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Food_Meat01.m2"] = {
1253499,
},
["Recoger tarta de bayas suntuosa"] = {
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
["Despuntar solar"] = {
1253510,
},
["[DNT] Airborne"] = {
1253512,
},
["Juicio de la vieja bruja"] = {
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
["Lanza larga santificada"] = {
1253548,
},
["Brazo justiciero de la Luz"] = {
1253549,
},
["Lanza larga nulificada"] = {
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
["El Valle Enceguecedor"] = {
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
["Cólera lunar"] = {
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
["Diluvio arcano"] = {
1253614,
1291020,
1293598,
},
["Compañero de equipo Brakko"] = {
1253615,
},
["Momento de compra de casa"] = {
1253617,
1260705,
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
["Compañero de equipo Tuktuk"] = {
1253632,
},
["Compañero de equipo Ziny"] = {
1253634,
},
["Cacería sombría"] = {
1253647,
},
["Balasombría"] = {
1253650,
},
["[DNT] Flag House Purchased"] = {
1253658,
},
["Desmalezador anticrecimiento"] = {
1253664,
1253666,
1253667,
1254708,
1254709,
},
["Eliminación veloz"] = {
1253668,
},
["Puñalada del Vacío"] = {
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
["Diario de Estelagris"] = {
1253678,
},
["Void Add Spawn"] = {
1253679,
},
["[DNT] AADC Spell Override Aura"] = {
1253682,
},
["Protección de guardia de hechizos"] = {
1253683,
1253686,
1278049,
1284466,
},
["Recoger estandarte fungálido"] = {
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
["Enlace neuronal"] = {
1253705,
1253707,
1253709,
1253710,
1253773,
1271429,
1280215,
},
["Recoger estante de pared con cuero"] = {
1253706,
},
["[DNT] Talking Head: Scenario C2 S1"] = {
1253708,
},
["Recoger candelabro con colmillos"] = {
1253713,
},
["Recoger aplique con colmillos"] = {
1253714,
},
["Recoger alfombra de piel de lobo"] = {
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
["Recoger saco fungálido"] = {
1253719,
},
["Recoger candelabro élfico elegante"] = {
1253720,
},
["Recoger candelabro de Lunargenta dorado"] = {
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
["[DNT] Force React - All Friendly"] = {
1253742,
},
["Vulnerabilidad de la falla"] = {
1253744,
},
["Has Learned Artifact Ability"] = {
1253747,
},
["Miraastros"] = {
1253750,
1253751,
},
["Ir a la batalla"] = {
1253752,
},
["[DNT] Roll"] = {
1253758,
},
["Tomar enfocador de línea ley"] = {
1253762,
},
["Rompimiento cósmico"] = {
1253764,
},
["Permitir combate en vehículo"] = {
1253766,
},
["Reparar conducto de línea ley"] = {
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
["Lumiflor"] = {
1253801,
1253865,
},
["[DNT] Arcane Charge Pickup - Summoned"] = {
1253802,
},
["[DNT] Summon Arcane Charge - Missile"] = {
1253806,
},
["Abran fuego"] = {
1253807,
},
["[DNT] Summon Arcane Charge"] = {
1253808,
},
["[DNT] Summon Arcane Charge - Multi"] = {
1253810,
},
["Gafas de técnico de línea ley"] = {
1253816,
1269720,
1277790,
},
["Enfoque sobrenatural"] = {
1253817,
},
["Cosmético de Estrella oscura"] = {
1253818,
},
["Realinear líneas ley"] = {
1253819,
},
["Exit Visual [DNT]"] = {
1253821,
},
["Recoger chaise-longue alada sin'dorei"] = {
1253829,
},
["Precisión sin fallas"] = {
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
["Garfas arcanas"] = {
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
["Flor cadavérica"] = {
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
["Lanza del cielo"] = {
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
["Condicionamiento"] = {
1253887,
},
["Vigilia de explorador"] = {
1253892,
1286400,
},
["Consumidor de energía"] = {
1253893,
},
["Recoger maceta de madera"] = {
1253894,
},
["Recoger hilera de macetas de madera"] = {
1253895,
},
["Recoger cerca de Punto del Fundador"] = {
1253896,
},
["Recoger cerca de Punto del Fundador extensa"] = {
1253897,
},
["Recoger carretilla del Ventajo"] = {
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
["Gujas del cielo"] = {
1253915,
1253984,
1254076,
1254077,
},
["Gloria del Imperator"] = {
1253917,
1253918,
1266255,
},
["[DNT] Dunk Charge - Complete"] = {
1253920,
},
["[DNT] Dunk Charge - Transform Cover"] = {
1253921,
},
["Recoger banco de Forjaz ornamentado"] = {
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
["Flotaesporas cerúleo"] = {
1253929,
},
["¡Pero me niego!"] = {
1253930,
},
["Incompleto"] = {
1253935,
},
["Flotaesporas rojizo"] = {
1253938,
},
["Balas de mangosta"] = {
1253945,
},
["Channel: Arcane Hands [DNT]"] = {
1253948,
},
["12.0.5 Event - Prop Hunt - Prop - Pick up Furniture (Drop)"] = {
1253949,
},
["Fauces de yak"] = {
1253957,
},
["Arcane Hands [DNT]"] = {
1253963,
},
["Herida por la Luz"] = {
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
["Sufrimiento eterno"] = {
1254010,
1254016,
1254025,
1254043,
},
["¡Bombardeo de bananas!"] = {
1254013,
1254050,
},
["Alas del Vacío"] = {
1254020,
1270742,
},
["Escupitajo sanguinoliento"] = {
1254023,
},
["Felinos fugaces"] = {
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
["Trampa de bananas"] = {
1254052,
},
["[DNT] Override Name: Kalgorg"] = {
1254055,
},
["Hondazo de lodo"] = {
1254058,
1254060,
1254062,
1254063,
1254067,
},
["Heredero del Celo de medianoche"] = {
1254061,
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
["Invocar señor del Vacío"] = {
1254080,
},
["Proyección fracturada"] = {
1254081,
1254086,
},
["Salpicadura de lodo"] = {
1254084,
},
["Fractura sombría"] = {
1254088,
1254299,
},
["Armonización abisal"] = {
1254092,
},
["Laceración del Vacío"] = {
1254093,
},
["Abandonar esencia"] = {
1254096,
1257268,
1284797,
},
["Recoger barril de Boralus"] = {
1254099,
},
["Recoger biblioteca de maresabio"] = {
1254100,
},
["Recoger escritorio de madera cubierto"] = {
1254101,
},
["Recoger escritorio de madera sólido"] = {
1254102,
},
["Recoger saco abierto de kafa tostado"] = {
1254104,
},
["Recoger saco sellado de kafa tostado"] = {
1254105,
},
["Recoger máquina de espresso de Dalaran"] = {
1254106,
},
["Recoger jarro trol purificado"] = {
1254107,
},
["Recoger vaso de cuerno amani"] = {
1254108,
},
["Recoger taza de cuerno amani"] = {
1254109,
},
["Recoger pérgola fúngica"] = {
1254110,
},
["Faro de fase templeluz"] = {
1254117,
1254118,
},
["Colapso de singularidad"] = {
1254159,
1254410,
1254411,
},
["Minimasca"] = {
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
["Lucha sombría"] = {
1254191,
1254204,
},
["Saúl resbaladizo"] = {
1254201,
},
["Retirada estable"] = {
1254202,
},
["May pescadera"] = {
1254207,
},
["Keith paletas de pescado"] = {
1254208,
},
["[DNT] Scale +50%"] = {
1254209,
},
["Tejetierra"] = {
1254210,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
