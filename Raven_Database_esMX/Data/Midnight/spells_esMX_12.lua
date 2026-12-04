local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "esMX" then return end

local spells = {
["Vapor de sangre"] = {
272680,
},
["Cortes profundos"] = {
272684,
272685,
1267216,
},
["Invocar espíritu de Rastakhan"] = {
272687,
},
["Restaurar espíritu"] = {
272688,
272694,
},
["Abandonar demoledor carmesí"] = {
272691,
272692,
},
["[DNT] Flight to Leave Boost Scenario"] = {
272701,
},
["Cancel Aura: Rastakhan's Spirit"] = {
272702,
},
["Invocar venganza vudú"] = {
272706,
},
["Abordar krolusko"] = {
272715,
},
["Fantasmal"] = {
272716,
375581,
381311,
389163,
1238099,
1238132,
1238134,
1282743,
1289376,
1289397,
1290682,
1290683,
},
["Mandíbulas serradas"] = {
272717,
272726,
},
["Ciudadela gélida"] = {
272718,
272719,
272721,
272723,
},
["Start Conversation - Kiro Mount"] = {
272720,
},
["Plato de ceburón elegido"] = {
272722,
},
["Comida de ceburón elegida"] = {
272725,
},
["Llegada al Sagrario de Vorrik"] = {
272727,
},
["Interact (Summon Battle Krolusk WAT)"] = {
272729,
},
["Ride WAT Battle Krolusk - Player (Reverse Cast)"] = {
272730,
},
["Fatalidad purulenta"] = {
272738,
272739,
272741,
},
["Kill Credit: Kiro In Camp"] = {
272740,
},
["Cúmulo de fuego salvaje"] = {
272742,
272743,
272744,
272745,
272760,
336895,
336896,
336899,
336900,
},
["Ira primordial"] = {
272748,
272749,
272753,
},
["Invocar espinas"] = {
272752,
},
["Boss Emote + Screen Shake"] = {
272754,
},
["Latesangre"] = {
272762,
272763,
272764,
},
["Invocar ataúd"] = {
272765,
278170,
278171,
},
["Consumer Servant Ping"] = {
272768,
},
["Trigger Attack Me"] = {
272769,
272849,
},
["Medrana"] = {
272770,
},
["Invocar a Tropecín"] = {
272771,
},
["Invocar a Capitán Galleta."] = {
272772,
},
["8.0 Underrot Dungeon - Sporecaller Zancha -  Achievement Add Visual"] = {
272773,
},
["Arenga"] = {
272774,
272972,
272973,
272974,
273004,
},
["Momento de reposo"] = {
272775,
272776,
},
["Tótem solar"] = {
272779,
272784,
},
["Destello impregnado"] = {
272780,
272782,
272783,
},
["Bendición del sol"] = {
272785,
},
["Teletransporte detrás de ti"] = {
272786,
},
["Diálogo abrasador"] = {
272788,
288371,
},
["Loot Bag"] = {
272789,
},
["Brebaje ardiente"] = {
272792,
272797,
},
["Invocar profanadores"] = {
272800,
272803,
},
["Esencia fúngica"] = {
272802,
272805,
272807,
},
["Puños de hierro"] = {
272804,
272806,
},
["Invocar defensor de Arathor"] = {
272808,
},
["Invocar ballestero de Arathor"] = {
272809,
},
["Invocar fiel de Arathor"] = {
272810,
},
["AI Cast - Repairing"] = {
272812,
272814,
320085,
338877,
338888,
338890,
338891,
338892,
338893,
338894,
338895,
338896,
338897,
338898,
},
["Revuelto de piedra de molino"] = {
272816,
},
["Colisión ensordecedora"] = {
272824,
272825,
279006,
339415,
383613,
},
["Golpe de los loa"] = {
272826,
},
["Saliva viscosa"] = {
272827,
272828,
272834,
},
["Send Event - Rhan'ka Runs Into Dead Man's Pass"] = {
272832,
},
["Send Event - Rhan'ka Runs into Dead Man's Pass"] = {
272835,
},
["Aplastar a los débiles"] = {
272836,
272837,
272838,
},
["Soul Count - First Check"] = {
272839,
},
["Invocar ballestero profanador"] = {
272841,
},
["Invocar lacayo profanador"] = {
272842,
},
["Invocar sacerdote de las sombras profanador"] = {
272843,
},
["Send Event - Rhan'ka Runs out of Dead Man's Pass"] = {
272845,
},
["La dama de las mentiras - Aceptar"] = {
272846,
},
["Trigger Prototype Shredder"] = {
272850,
},
["Montar trituradora"] = {
272851,
283035,
288616,
},
["Llamar a sobrestante"] = {
272852,
272854,
},
["Bomba de maleficio"] = {
272853,
272856,
1317482,
},
["Liberar minero"] = {
272855,
},
["Cosmetic Thin Man Begging"] = {
272860,
},
["Llamar amigos"] = {
272861,
},
["Hoja de los mil filos"] = {
272864,
272865,
456790,
456791,
},
["Estrellas en caída"] = {
272871,
272872,
},
["Estrella en caída"] = {
272873,
},
["Pantalla de instrucción - Izquierda"] = {
272876,
},
["Pantalla de instrucción - Adelante"] = {
272878,
},
["Pantalla de instrucción - Derecha"] = {
272879,
},
["Pantalla de instrucción - Disparo"] = {
272882,
},
["Barril personal"] = {
272884,
272900,
},
["Pantalla de instrucción - Borrar"] = {
272886,
},
["Anders Test Spell 2"] = {
272887,
},
["Gonk se acerca"] = {
272889,
},
["Luminosidad desgarradora"] = {
272891,
272892,
272893,
},
["Fuerza vengativa"] = {
272898,
272903,
272904,
},
["Amortiguación de fuego"] = {
272901,
},
["Disparo en cadena"] = {
272902,
272905,
},
["Tomar rifle"] = {
272907,
},
["Fuerza compartida"] = {
272908,
},
["Frenos"] = {
272910,
372217,
},
["Set Post-Fight Phase"] = {
272912,
},
["Jungleweb Victim Freed (Reverse Cast)"] = {
272914,
},
["Aceptación de misión validada"] = {
272917,
273440,
289392,
298984,
325309,
329079,
330507,
352591,
},
["Credit - Alliance  Stuff  Destroyed"] = {
272918,
},
["Blob Deployer (DNT)"] = {
272920,
},
["Slow Fall + Safe Fall"] = {
272921,
310963,
323459,
},
["Eructo de sangre"] = {
272924,
273038,
273666,
273668,
273678,
273776,
430549,
},
["Ping Slain Hunter"] = {
272926,
},
["Llamas de prontitud"] = {
272932,
272933,
272934,
},
["Summon Stalker"] = {
272939,
},
["Cola para islas (JcJ)"] = {
272946,
272947,
},
["Casa abastecida"] = {
272948,
272949,
},
["JcJ"] = {
272950,
},
["Effect"] = {
272951,
},
["Zulsan's Skull (On Scorpid)"] = {
272953,
},
["Activar acertijo de tesoro"] = {
272954,
},
["Acelerante"] = {
272955,
272956,
272957,
},
["Charco virulento"] = {
272958,
336057,
336134,
345630,
},
["Ruptura virulenta"] = {
272959,
},
["Hielo filoso"] = {
272968,
272969,
272970,
},
["Baluarte de luz"] = {
272976,
272977,
272979,
},
["Relámpago volcánico"] = {
272978,
272980,
272981,
},
["Trampa de burbuja"] = {
272982,
354625,
},
["Regocijo en el dolor"] = {
272983,
272985,
272986,
272987,
343011,
343013,
343014,
1265857,
},
["Ahuyenta a las hermanas"] = {
272984,
},
["Tótem serpiente superior"] = {
272988,
285172,
},
["Aguas calmantes"] = {
272989,
273018,
273019,
344346,
400975,
404313,
404318,
},
["8.0 Carry Cannon Ball"] = {
272990,
},
["Creación de portales"] = {
272991,
},
["Piro primigenio"] = {
272992,
273005,
273006,
},
["Dosis doble"] = {
273007,
273009,
},
["Muro de runas mogu"] = {
273020,
},
["Doug Test - Akunda"] = {
273021,
},
["Azerita"] = {
273023,
273459,
273460,
275760,
275762,
295051,
296707,
302867,
},
["Aliento del mártir"] = {
273027,
273032,
273034,
273035,
},
["Runa mogu púrpura"] = {
273041,
},
["Eliminar última orden"] = {
273042,
},
["Recolectar combustible"] = {
273043,
273044,
},
["Transfusión de sangreoscura"] = {
273046,
},
["Mantener invocación de trituradora"] = {
273049,
},
["Teletransporte de asistencia de Rabioso"] = {
273051,
},
["Headhunter Assist Visual"] = {
273052,
273053,
},
["Disolución de jefe derrotado"] = {
273054,
},
["Bufet de desayuno"] = {
273057,
},
["Invitado Colmilloáureo"] = {
273058,
},
["Hechizo ritual"] = {
273060,
},
["Caminata espiritual"] = {
273062,
289849,
296637,
441574,
441576,
441577,
441578,
1288761,
1288764,
1292540,
1310216,
1316746,
},
["Invocar a Zolani"] = {
273064,
},
["Invocar a Rezan"] = {
273065,
},
["Refugio: Invocar a todos"] = {
273066,
},
["Rude Ping to Zallestrasza"] = {
273067,
},
["Zallestrasza Stuns Rude DK"] = {
273068,
},
["Ping Units 01"] = {
273069,
},
["Ping Units 02"] = {
273070,
},
["Invocar cazatesoros"] = {
273071,
273072,
273079,
273080,
273091,
273092,
},
["Cuidado con la cola"] = {
273073,
},
["Ritual Effects"] = {
273087,
},
["Escalofrío latente"] = {
273093,
},
["Non DK Finale Ping to Zallestrasza"] = {
273094,
},
["Experimentación horrorosa"] = {
273095,
273096,
},
["8.0 Carry Large Chest"] = {
273097,
},
["8.0 Carry Two Chest Stack"] = {
273098,
},
["Comentario de Eddard Sindientes"] = {
273099,
},
["Comentario de Picadora Darry"] = {
273100,
},
["Comentario de Balor Gran Hallazgo"] = {
273101,
},
["Comentario de tesoro mareaférrea de Moxi"] = {
273102,
},
["Despertar férreo"] = {
273103,
},
["Hidden Tracking Explosive Aura"] = {
273106,
},
["RowStand- Right  (DNT)"] = {
273107,
},
["RowStand- Left  (DNT)"] = {
273108,
},
["Cosmético de barra de energía"] = {
273111,
},
["Simulacro de sangre potenciado"] = {
273114,
273115,
273116,
274411,
},
["Distance Test"] = {
273117,
},
["Tótem de sumidero"] = {
273118,
},
["En paz"] = {
273126,
},
["Abandon Q:51696"] = {
273127,
273128,
},
["Señal inspiradora"] = {
273130,
},
["Gracia rejuvenecedora"] = {
273131,
},
["UINUSED"] = {
273132,
},
["Electrocución de anguila"] = {
273133,
},
["Auras fortificantes"] = {
273134,
},
["Bomba de hogar"] = {
273135,
273155,
},
["Escudo del rey"] = {
273139,
},
["Martillo de sanación"] = {
273142,
},
["Teletransporte: Isla Inexplorada"] = {
273144,
},
["Hojas abrasadoras"] = {
273145,
},
["Cólera furiosa"] = {
273148,
},
["Posesión sangrienta"] = {
273151,
},
["Furia de Rezan"] = {
273153,
273790,
273792,
273794,
281834,
429228,
429229,
429233,
},
["Orden de Rezan"] = {
273154,
},
["Desafío de Jani fallado"] = {
273156,
},
["Invocar engendro de Merektha"] = {
273159,
},
["Archaeology Test FX"] = {
273162,
},
["Salto bendito"] = {
273164,
273170,
273173,
273174,
},
["Teletransporte: Mesa de cola de Frente de batalla de la Horda"] = {
273166,
},
["Rescue NOT USED"] = {
273168,
},
["Autocompletar"] = {
273169,
283830,
293929,
293995,
293997,
360711,
360712,
360715,
360722,
360724,
360744,
360748,
},
["Sangre iracunda"] = {
273172,
1331260,
},
["Cosmetic - SitGround (With Shackles) Breakable"] = {
273175,
},
["Consagración bendita"] = {
273178,
},
["Descamar"] = {
273179,
273197,
275686,
278882,
},
["Rajadura bendita"] = {
273181,
273182,
},
["Invocar babosa mugrienta"] = {
273184,
},
["Garona Sheathe"] = {
273190,
273201,
},
["Hanging Cosmetic"] = {
273194,
},
["Invocar a Poda"] = {
273195,
},
["Sangre fusionada"] = {
273198,
},
["Sound Spell Template"] = {
273200,
},
["Wave Wall Creation"] = {
273202,
},
["Matriz inestable"] = {
273203,
},
["Invocar a Besitos"] = {
273215,
},
["Cielos abiertos"] = {
273216,
},
["Vigor solidario"] = {
273217,
},
["Liberación de burbuja"] = {
273219,
},
["Sangre salvaje"] = {
273220,
},
["Aura de logro"] = {
273224,
},
["Kul Tiras - Elección de zona de base"] = {
273227,
},
["Elección: Canal de Tiragarde"] = {
273228,
},
["Elección: Drustvar"] = {
273229,
},
["Elección: Valle Canto Tormenta"] = {
273230,
},
["Mirada furiosa"] = {
273231,
273232,
343311,
343312,
},
["Armadura infernal"] = {
273236,
273237,
273238,
273239,
320331,
320334,
},
["Muro de chispas"] = {
273241,
273242,
273252,
},
["Claim Embassy - Cancel Scene"] = {
273246,
347126,
},
["Muros de chispas"] = {
273249,
},
["Fauces hambrientas"] = {
273254,
273255,
},
["Tótem burbujeante"] = {
273256,
273358,
},
["Analizando"] = {
273257,
1288474,
},
["Cuerno de val'kyr"] = {
273258,
},
["Teletransporte de duelo"] = {
273260,
273269,
274374,
277819,
277820,
277821,
},
["Ojos de pollo muerto"] = {
273261,
},
["Neblina de ira"] = {
273262,
273263,
273264,
},
["Aluvión arcano"] = {
273265,
273266,
273267,
1284739,
1284740,
1284741,
},
["Vainas volátiles"] = {
273271,
273285,
273300,
287928,
},
["Campo polarizado"] = {
273272,
273274,
1311792,
},
["Summon Animal Companion"] = {
273277,
},
["Nazmir Melee Add Energy Controller"] = {
273281,
},
["Cicatriz de esencia"] = {
273282,
274693,
},
["Veneno latente"] = {
273283,
273284,
273286,
273289,
378015,
378016,
},
["Aproximación"] = {
273287,
355114,
},
["Pulso batiente"] = {
273288,
},
["Técnica del amanecer"] = {
273291,
273292,
273298,
273299,
275673,
},
["Aceite de pescado aromático"] = {
273293,
},
["Desloa al loa - Abandonar"] = {
273303,
},
["Seat 1 Bunny Bubble"] = {
273304,
},
["Ride Bubble Bunny"] = {
273305,
},
["Bubble Bunny"] = {
273306,
},
["Bienestar e infortunio"] = {
273307,
273308,
390786,
390787,
},
["Bienestar"] = {
273310,
},
["Infortunio"] = {
273312,
356651,
356652,
},
["Santuario bendito"] = {
273313,
},
["Activate Object - Custom0"] = {
273317,
},
["Activate Object - Custom1"] = {
273318,
},
["Cosechador de pensamientos"] = {
273319,
273320,
288340,
288342,
288343,
288365,
406788,
},
["Pensamientos cosechados"] = {
273321,
},
["Sobrecarga de Escudo de relámpagos"] = {
273323,
},
["Tormenta cerebral"] = {
273326,
273327,
273329,
273330,
288460,
288466,
},
["Nieblas rebosantes"] = {
273328,
273334,
273348,
273354,
388511,
388512,
388513,
388514,
},
["No Siege Tower Target"] = {
273336,
},
["Ferocidad indómita"] = {
273338,
273339,
},
["Ferocidad arrasadora"] = {
273340,
},
["Remove ImmunePC"] = {
273342,
},
["Instintos maestros"] = {
273344,
273349,
},
["Presteza del maresabio"] = {
273345,
},
["Alcance del invierno"] = {
273346,
273347,
},
["Fragmento sangriento"] = {
273350,
},
["Activar ojo izquierdo"] = {
273351,
},
["Activar ojo derecho"] = {
273352,
},
["Restauración coordinada"] = {
273353,
273355,
},
["Interceptación arcana"] = {
273356,
},
["Poder lunar"] = {
273367,
273389,
273390,
288216,
},
["Tótem en erupción"] = {
273373,
273377,
},
["Jaina and Zul RTC"] = {
273374,
273375,
},
["Arreglar el Corazón de Azeroth"] = {
273376,
},
["Claim Embassy - Thalyssra"] = {
273380,
},
["Trigger Goblins"] = {
273383,
},
["Vista previa de Zandalar"] = {
273387,
},
["Lazos ala de draco"] = {
273392,
},
["Esencia consumida"] = {
273397,
},
["Añublo atroz"] = {
273402,
273403,
273404,
},
["Teletransporte a Canto Tormenta, Fuerte Vigíamar"] = {
273408,
279495,
279579,
},
["La tormenta se cierne"] = {
273409,
273412,
273414,
273415,
},
["Venganza de la noche"] = {
273418,
273419,
273424,
},
["Recolección de bidones de aceite"] = {
273427,
},
["Grieta terrestre"] = {
273439,
277310,
277311,
289585,
289586,
1235784,
1261412,
1261413,
1261416,
},
["Azerite Residue Credit"] = {
273441,
},
["Quitar sombrero de mercader trol"] = {
273447,
},
["Golpe de abono"] = {
273450,
},
["Coagular sangre"] = {
273451,
278548,
278550,
278553,
278557,
},
["Tormenta de acero"] = {
273452,
273454,
273455,
382953,
},
["Icor de succión"] = {
273456,
273493,
},
["Invocar canoa"] = {
273458,
},
["Golpes impactantes"] = {
273464,
273468,
273469,
387624,
387625,
389975,
},
["Llave inglesa"] = {
273471,
413733,
1216845,
},
["Expurgación"] = {
273473,
273476,
273481,
339371,
344067,
383344,
383346,
},
["Reducción aleatoria"] = {
273474,
},
["Invocar sapos"] = {
273478,
},
["Poder del viento"] = {
273484,
273535,
},
["Power of Wind (DNT)"] = {
273487,
},
["Torcer la daga"] = {
273488,
},
["Invocar bruja bailarina"] = {
273491,
},
["Activar esencia del Vacío"] = {
273494,
},
["Explosión desintegradora"] = {
273496,
273538,
273552,
273554,
273675,
},
["Cosmetic Candle Rune"] = {
273497,
},
["Esporas refrescantes"] = {
273498,
273500,
},
["Raging Tornado (DNT)"] = {
273503,
},
["Momento de compasión"] = {
273513,
387786,
},
["Montar elemental"] = {
273518,
273519,
},
["Óbito inevitable"] = {
273521,
273522,
273525,
334319,
334320,
334463,
363466,
364452,
364453,
},
["Llamarada umbría"] = {
273523,
273524,
273526,
405798,
405802,
},
["Golpe subterráneo"] = {
273527,
273534,
273566,
1233144,
1233159,
1233184,
},
["Peón orco: Escabullirse"] = {
273528,
},
["Golpe subterráneo - Sumergir"] = {
273531,
},
["Esencia del viento"] = {
273532,
397421,
},
["Resguardo ardiente"] = {
273533,
},
["Liberación oscura"] = {
273537,
273539,
281007,
281008,
},
["Crustájeo de Bardoma"] = {
273541,
},
["Giro en círculos"] = {
273542,
},
["Portal abismal"] = {
273544,
273587,
277607,
277608,
314032,
314033,
},
["Divinidad intrépida"] = {
273553,
273555,
},
["Transfusión de icor"] = {
273556,
},
["Colección aceitosa"] = {
273562,
},
["Saco grande de azerita"] = {
273564,
},
["Golpazo"] = {
273569,
},
["Flagelos frenéticos"] = {
273570,
273577,
},
["Standard Shot - Loaded"] = {
273571,
},
["Cluster Shot - Loaded"] = {
273573,
},
["Llevar azerita"] = {
273583,
},
["Flujo y reflujo"] = {
273597,
},
["Invocar prole de cobra guardiana"] = {
273600,
},
["Daño de Lanzallamas"] = {
273602,
274591,
},
["Previsualización de Zandalar"] = {
273603,
},
["Cavador óseo"] = {
273605,
},
["Golpe del centinela"] = {
273610,
},
["Niebla cerebral"] = {
273612,
},
["Islands Scene - Horde Start"] = {
273613,
},
["Golpe de la forja"] = {
273614,
},
["Salva de fuego sagrado"] = {
273616,
},
["Teletransporte: Zuldazar"] = {
273617,
274051,
278127,
281344,
281350,
281352,
},
["Islands Scene - Horde End"] = {
273618,
},
["Rotmaw Cosmetic Spawn in Burrow"] = {
273620,
},
["Rotmaw Cosmetic Spawn in Burrow Cancel"] = {
273621,
},
["¡Recupera el poder!"] = {
273625,
273690,
273691,
},
["Consumir energía"] = {
273628,
},
["Horde Intro Conversation"] = {
273629,
},
["Horde Outro Conversation"] = {
273631,
},
["Marra de madera"] = {
273634,
},
["Guardian Self Ping"] = {
273635,
},
["Alliance Outro Conversation"] = {
273636,
},
["Alliance Intro Conversation"] = {
273637,
},
["Cohete a Tremulante"] = {
273645,
},
["Pulverizador de espinas"] = {
273650,
301940,
},
["Cadáver"] = {
273655,
273659,
388370,
},
["Perturbación sísmica"] = {
273665,
},
["Anexo parasitario"] = {
273667,
276784,
},
["Kill Credit: Tend Plants"] = {
273669,
},
["Invocar crustájeo"] = {
273670,
273687,
274790,
274791,
},
["AI Cast - Watering"] = {
273679,
},
["Confabulación meticulosa"] = {
273682,
273684,
273685,
273702,
273703,
273705,
273709,
},
["Teletransporte: Isla inexplorada"] = {
273688,
},
["Arañas ardientes"] = {
273689,
273693,
273698,
},
["Bloodthirsty Crawg Spawn Vis"] = {
273692,
},
["Teletransporte: Boralus"] = {
273695,
274093,
275056,
281354,
281355,
281356,
281403,
287200,
289284,
292017,
307320,
},
["Islands Scene - Alliance Start"] = {
273696,
},
["Islands Scene - Alliance End"] = {
273697,
},
["Lord Waycrest Dummy Absorb"] = {
273699,
},
["Riego"] = {
273700,
274500,
428316,
1242776,
},
["Summon Melee Add"] = {
273707,
273708,
},
["Nazmani Crusher Spawn Vis"] = {
273711,
},
["¡Aprovecha el momento!"] = {
273714,
},
["Explosión de cisterna"] = {
273725,
273726,
273729,
273730,
273737,
273738,
},
["Expediciones insulares"] = {
273741,
},
["Fuego de retirada"] = {
273742,
273755,
405931,
},
["Self Destruct Check"] = {
273744,
},
["Tumultuoso y aceitoso"] = {
273747,
},
["Update Player Phase/Auras After 3 Sec"] = {
273752,
},
["Drustvar Credit"] = {
273758,
},
["Tiragarde Credit"] = {
273759,
},
["Stormsong Credit"] = {
273760,
},
["Zuldazar Credit"] = {
273761,
},
["Nazmir Credit"] = {
273762,
},
["Vol'dun Credit"] = {
273763,
},
["Punción sombría"] = {
273775,
},
["Plumillas de cola de saurolisco"] = {
273779,
},
["Fuente del Vacío"] = {
273780,
277591,
},
["Lágrimas de Bwonsamdi"] = {
273781,
},
["Absorción del Vacío"] = {
273783,
273784,
273785,
273786,
273787,
273788,
448580,
464188,
},
["Ping Nathanos"] = {
273795,
273796,
285189,
285245,
289249,
},
["Raíz nudosa"] = {
273797,
},
["Tallado de Maokka"] = {
273798,
273799,
},
["Teletransportarse fuera del edificio"] = {
273804,
273805,
273806,
273807,
273808,
276698,
},
["Despertar de Xalzaix"] = {
273810,
273811,
273831,
},
["Cerbatana de los sethrak"] = {
273812,
},
["Seguidor: Falstad Martillo Salvaje"] = {
273814,
},
["Vasija rana"] = {
273815,
},
["Seguidor: Arcanista Valtrois"] = {
273816,
},
["Cría de Rezan"] = {
273818,
273821,
273828,
},
["Tótem sanguinario"] = {
273819,
},
["Cancel Aura: Maintain Lost Farmer (CAM)"] = {
273820,
},
["Invocar a Nathanos"] = {
273822,
277445,
289953,
},
["Infusión de Vástago de añublo"] = {
273823,
},
["Nathanos está cerca"] = {
273824,
},
["Secretos de lo profundo"] = {
273829,
273830,
273832,
273833,
273840,
273841,
273842,
273843,
273856,
273857,
},
["Transfusión inmunda"] = {
273834,
273835,
273836,
},
["Destruir cargamento"] = {
273837,
},
["Invocar Prole de cobra guardiana"] = {
273839,
},
["Arca de almas"] = {
273851,
},
["Baile de los muertos"] = {
273852,
},
["Aparecido restaurado"] = {
273854,
},
["Fetiche de la mente atormentada"] = {
273855,
},
["Nazmani Bloodhexer Spawn Vis"] = {
273861,
},
["Summon Caster Add"] = {
273862,
273863,
},
["Pináculo cargado"] = {
273864,
},
["Invocar Pollito vengativo"] = {
273869,
},
["Garras devastadoras"] = {
273871,
273892,
1238247,
1241217,
1257364,
1260191,
1264341,
1290568,
1294338,
},
["Invocar piedra"] = {
273876,
},
["Borrar misiones de seguimiento"] = {
273885,
273886,
273888,
273938,
273939,
273940,
},
["Llamado sangriento"] = {
273889,
273893,
274098,
274099,
274119,
274122,
},
["Summon Nathanos and Trigger"] = {
273895,
},
["Saeta de podredumbre"] = {
273896,
},
["Flagelo de zarzas"] = {
273900,
},
["Golpe de la luna"] = {
273901,
},
["Crea un frasco de brebaje abandonado"] = {
273903,
},
["Trampas garra de acero"] = {
273904,
},
["Trampa garra de acero"] = {
273905,
273908,
273909,
},
["Lightning Visual 1"] = {
273906,
},
["Water Visual 1"] = {
273912,
},
["Conflagración sombría"] = {
273914,
},
["El otro lado"] = {
273917,
},
["Bomba de crúor"] = {
273920,
273921,
273927,
277084,
277085,
277087,
277108,
},
["Exit Jamboya Boat Early"] = {
273923,
277514,
},
["Cosmético - Pterrordáctilo posado"] = {
273924,
},
["Corte dificultante"] = {
273930,
},
["Seguidor: Cazador de las sombras Ty'jin"] = {
273931,
},
["Paso de receta"] = {
273932,
},
["Encremado"] = {
273934,
},
["Norte verdadero"] = {
273935,
},
["Espíritus reforzados"] = {
273942,
},
["Desarmar - Cosmético"] = {
273943,
},
["Salva del Vacío"] = {
273944,
273945,
276894,
283903,
432959,
1230903,
1236425,
1236426,
1240401,
1242171,
1242173,
1242189,
1269563,
},
["Hemostasis"] = {
273946,
273947,
},
["Yugo de los muertos"] = {
273952,
273977,
273980,
273984,
},
["Visión de catalejo"] = {
273955,
},
["Tolerancia alquímica"] = {
273956,
},
["Salpicadura de crúor"] = {
273958,
273959,
273961,
277089,
277090,
277091,
},
["Batir huevos"] = {
273960,
273962,
},
["Pulverización de vainilla"] = {
273963,
},
["Nube de harina"] = {
273967,
273968,
},
["Remolino de leche"] = {
273969,
},
["Otro golpe de horno"] = {
273970,
},
["Seguidor: Hobart Martillazos"] = {
273971,
},
["Seguidor: Magíster Umbric"] = {
273972,
},
["Seguidor: John J. Keeshan"] = {
273973,
},
["Voluntad de los loa"] = {
273974,
273975,
},
["Saeta horneada"] = {
273982,
},
["Ruptura cristalina"] = {
273986,
315146,
352836,
},
["_JKL - Stamp Test"] = {
273989,
},
["Agregar contador"] = {
273990,
},
["Velocidad de los espíritus"] = {
273991,
273992,
},
["De pesca"] = {
273993,
428420,
},
["Explosión pírrica"] = {
273995,
},
["Aura cristalina"] = {
273998,
315145,
},
["Firestick Cosmetic"] = {
273999,
},
["Llamarada del encendedor"] = {
274000,
274001,
},
["Llamar a los Mareaférrea"] = {
274002,
},
["Magnitud de magma"] = {
274003,
},
["Curse of Jani Clean-up"] = {
274010,
274011,
},
["Seguidora: Kelsey Chispacero"] = {
274013,
},
["Seguidora: Lilian Voss"] = {
274015,
},
["Ping Summons: End Rakjan WQ"] = {
274026,
},
["Rayo reductor certero"] = {
274031,
},
["Trigger Blood Wave"] = {
274033,
274039,
},
["Cosmetic - Tidesage Book"] = {
274046,
},
["Sangremédula"] = {
274057,
},
["Lady's Fate Reset on Abandon"] = {
274058,
},
["Madurar electrocución"] = {
274059,
},
["La estrategia del rey"] = {
274060,
},
["Profundidades impetuosas"] = {
274063,
274064,
274080,
277601,
277602,
277603,
288697,
288698,
288699,
304848,
},
["Rugido monstruoso"] = {
274065,
303192,
399024,
1262497,
},
["The King's Gambit - Abandon"] = {
274066,
},
["Taloc Barrier Visual"] = {
274067,
},
["Contagio glacial"] = {
274070,
274071,
274074,
},
["Picadura de cactus"] = {
274077,
},
["Comer hasta explotar"] = {
274078,
},
["Pestefuerte"] = {
274081,
274373,
},
["Desaparecer garrapata de sangre"] = {
274082,
},
["Anillo de Bocagrande"] = {
274086,
},
["Torbellino filoso"] = {
274090,
},
["Mushroom Visual Aura"] = {
274091,
294496,
},
["Cosmetic Self - Roll -> Run"] = {
274096,
},
["Energía loa"] = {
274097,
},
["Maldición del exaltado"] = {
274100,
},
["Configuración de máquina de asedio"] = {
274101,
},
["Consumir por completo"] = {
274105,
274106,
303895,
},
["Elección de la Horda"] = {
274107,
},
["Reparar máquina de asedio"] = {
274109,
279276,
279277,
},
["Orbes conductivos"] = {
274110,
274111,
274112,
},
["Siege Trigger"] = {
274114,
279613,
},
["Soltar deslizador"] = {
274116,
274139,
274189,
},
["Bombardeo de cañón de asedio"] = {
274117,
279478,
},
["Minando"] = {
274126,
274127,
274128,
274129,
291257,
291280,
1215464,
1239872,
1239893,
1239934,
1240160,
1240205,
1242418,
},
["Muerte de sacerdote marino"] = {
274130,
},
["Ofrecer vino sangriento dientenegro"] = {
274131,
},
["Ofrecer cerveza rubia de Bosquealbo"] = {
274132,
},
["Ofrecer hidromiel de Mildenhall"] = {
274133,
},
["Ofrecer schnapps de Punta Garfio"] = {
274134,
},
["Ofrecer coñac de manzana de Presabrenna"] = {
274135,
},
["Ofrecer vodka de raizoscura amarga"] = {
274136,
},
["Ofrecer \"Aurora Borealis\""] = {
274137,
},
["Ofrecer café espumoso del mayor"] = {
274138,
},
["Invocar picodulce"] = {
274145,
274146,
},
["Picodulce"] = {
274150,
},
["Agua turbia"] = {
274152,
1245333,
1245382,
},
["Fragmento de energía"] = {
274153,
278894,
},
["Acuapaso"] = {
274154,
274157,
274159,
276907,
276908,
},
["Cinturón con tachuelas de cuernoatroz"] = {
274155,
274162,
},
["Seat 1 Boat (Horde)"] = {
274160,
},
["Ride Boat (Horde)"] = {
274161,
},
["Control de aguas"] = {
274163,
274164,
},
["Apunten"] = {
274165,
},
["Desactivar conducto"] = {
274166,
},
["Locus de corrupción"] = {
274168,
},
["Oscuridad inminente"] = {
274169,
},
["Earth Visual 1"] = {
274171,
},
["Earth Visual 2"] = {
274173,
},
["Invocar a Plumatormenta"] = {
274176,
274178,
},
["Nature Visual 1"] = {
274177,
},
["Permanent Feign Death (Blood Pool)"] = {
274182,
},
["Nature Visual 2"] = {
274188,
},
["Teletransporte a Tiragarde"] = {
274191,
},
["World Quest Boat (Horde)"] = {
274193,
},
["Boat Ride (Exit)"] = {
274194,
274497,
},
["Regreso a la costa"] = {
274196,
274494,
},
["Liberar cargas de profundidad"] = {
274197,
},
["Zul P1 Energy Controller"] = {
274198,
},
["Zul Override Display Power"] = {
274199,
},
["Invocar IU de hechizo de Plumatormenta"] = {
274200,
},
["Invocar a Plumatormenta, restablecer"] = {
274204,
},
["Energía vacía"] = {
274205,
},
["Huesos reanimados"] = {
274210,
},
["Depth Charges (On Boat)"] = {
274211,
},
["Revelar oscuridad"] = {
274212,
},
["Depth Charges (On Land)"] = {
274214,
},
["Atavío viento de cola"] = {
274216,
},
["Astucia de las hermanas marinas"] = {
274218,
},
["Atuendo venenonte"] = {
274219,
},
["Veneno de depredador"] = {
274220,
},
["Loa herido"] = {
274221,
},
["Validación completa"] = {
274222,
274223,
},
["Salida de Ranishu"] = {
274224,
},
["Armadura chocatrueno"] = {
274225,
},
["Saeta estática"] = {
274226,
},
["Control de escolta de Rastakhan"] = {
274227,
},
["Velo del olvido"] = {
274230,
274761,
},
["Saeta abisal"] = {
274231,
},
["Mortamuro"] = {
274232,
290686,
1299379,
},
["Placa de Tormenta de arena"] = {
274233,
},
["Arenas cambiantes"] = {
274234,
277440,
375655,
375657,
375664,
413984,
},
["Aliento rancio"] = {
274237,
},
["Montar al ranishu"] = {
274238,
},
["Placa de batalla frenética"] = {
274239,
},
["The King's Gambit - Clean up"] = {
274241,
},
["Kill Credit: Vision of Sailor's Memory"] = {
274244,
},
["Vacío corrupto"] = {
274247,
274248,
},
["Storm Feather Return Home Aura"] = {
274250,
1290943,
},
["Storm Feather Return Home Remove Aura"] = {
274251,
1250377,
1290944,
},
["Golpe oportuno"] = {
274254,
316322,
1217999,
},
["Nova conductiva"] = {
274257,
},
["Expulsión estática"] = {
274258,
274259,
},
["Thorns Visual 1"] = {
274263,
},
["Esencia de Rakera"] = {
274266,
},
["Esencia de Kaja"] = {
274267,
},
["Thorns Visual 1 Target"] = {
274268,
},
["Esencia de Vorrik"] = {
274269,
},
["Oleadas sangrientas"] = {
274270,
},
["Presa de Lilian"] = {
274273,
},
["Jabalí de montar"] = {
274275,
},
["Aggro Ping"] = {
274286,
373732,
373749,
373755,
373758,
},
["Resguardo sanguinario"] = {
274288,
274301,
},
["Moldear azerita"] = {
274300,
274319,
},
["Plasma eléctrico"] = {
274302,
},
["Fire Visual Pygmy 1"] = {
274303,
},
["Fire Visual Pygmy 2"] = {
274304,
},
["Saltarines"] = {
274306,
},
["8.0 Nazmir - Uldir Raid Exterior - Fog Creature - Cosmetic"] = {
274307,
},
["Invocar lacayos"] = {
274308,
356106,
},
["Devastador sangriento"] = {
274309,
274312,
274313,
274314,
},
["Invocar fusileros"] = {
274316,
},
["Invocar sacerdote"] = {
274317,
},
["Selección de hechizo"] = {
274318,
},
["Pulverizador de sangre"] = {
274321,
274324,
420061,
465856,
465859,
465860,
},
["Cohete de montar"] = {
274332,
274510,
},
["Combate loa"] = {
274335,
},
["Explosión de cañón"] = {
274338,
276291,
286505,
},
["Ping Nest"] = {
274340,
},
["Traficante de almas"] = {
274344,
274345,
274346,
389711,
391234,
},
["Impacto del vacío maresabio"] = {
274347,
},
["¡Tú sigues!"] = {
274350,
390925,
},
["Ira de Rezan"] = {
274351,
274352,
},
["Invocar a Taptaf"] = {
274353,
274427,
},
["Objetivo de cañón"] = {
274354,
},
["Sangre de ruptura"] = {
274358,
},
["Réquiem del abismo"] = {
274359,
274364,
274365,
274367,
},
["Escudo de salmuera"] = {
274360,
},
["Fear Trigger"] = {
274361,
},
["Sangre rota"] = {
274363,
},
["Sagrario"] = {
274366,
274368,
274369,
},
["Disparo de bala de cañón"] = {
274372,
},
["Galletas recién horneadas de Marie"] = {
274375,
274376,
276214,
},
["Lucha sucia"] = {
274377,
314599,
},
["Amparo tétrico"] = {
274379,
},
["Invocar aparecido restaurado"] = {
274380,
},
["Trampas de ratas"] = {
274383,
274384,
274386,
274389,
295942,
295943,
295944,
295945,
},
["Protector robusto"] = {
274388,
274391,
274395,
},
["Sangre goteante"] = {
274396,
},
["Llamarada solar"] = {
274397,
274398,
274399,
},
["Carrerilla del duelista"] = {
274400,
281074,
1214778,
1214779,
1214784,
},
["Zul Phase Transition DJ Entry"] = {
274401,
},
["Invocar a Halford"] = {
274402,
},
["Water Visual 2"] = {
274403,
},
["Water Visual 2 Target"] = {
274404,
},
["Water Visual 3"] = {
274405,
},
["Flame Cosmetic"] = {
274407,
},
["Arena resucitada"] = {
274410,
},
["Espíritu sereno"] = {
274412,
274416,
274823,
},
["Cast Spell - Return to Shore"] = {
274415,
274504,
},
["Furia selvática"] = {
274424,
274425,
274426,
},
["Muerte de Idej"] = {
274428,
},
["Reloj incesante"] = {
274429,
},
["Tic"] = {
274430,
},
["Tac"] = {
274431,
},
["Hojas otoñales"] = {
274432,
274436,
287247,
},
["Corte ventoso"] = {
274434,
},
["Grietas terrestres del Vacío"] = {
274439,
},
["Visión infalible"] = {
274444,
274445,
274446,
274447,
386876,
386877,
386878,
474738,
},
["Get Threat List and Gain Power"] = {
274449,
},
["Beber en abundancia"] = {
274451,
274469,
},
["Sostener tijeras"] = {
274457,
},
["Cámara del Corazón"] = {
274461,
296042,
301770,
304236,
},
["Zul Test Aura"] = {
274468,
},
["Trash Chute Visual State"] = {
274470,
},
["Frenesí de rabioso"] = {
274472,
},
["Plagas"] = {
274473,
},
["Murciélago de montar"] = {
274474,
},
["Invocar raptor esquelético"] = {
274477,
274478,
},
["Servants of the Darkness: Huln Highmountain Transform while in Vehicle for Voice"] = {
274479,
},
["Raptor esquelético"] = {
274480,
},
["Minions of the Darkness: Oenia Skyhorn Transform while in Vehicle for Voice"] = {
274481,
},
["Roll Dash UNUSED"] = {
274482,
},
["Plátano kajaficado"] = {
274484,
274573,
274575,
},
["Water Visual 4"] = {
274489,
},
["Seat 1 Boat (Alliance)"] = {
274491,
},
["Ride Boat (Alliance)"] = {
274492,
},
["World Quest Boat (Alliance)"] = {
274495,
},
["Blood Channeling"] = {
274496,
},
["Bocadillo de azotador"] = {
274498,
},
["¡Métete en la panza!"] = {
274499,
},
["Regador oxidado"] = {
274501,
},
["Arrojar red"] = {
274502,
298559,
299827,
343565,
373484,
374860,
385850,
385851,
390883,
390888,
399228,
401380,
},
["Fin del servicio"] = {
274503,
},
["Invocar al sargento Ermey"] = {
274506,
},
["Invocar al soldado James"] = {
274508,
},
["Lanzamiento de misión"] = {
274509,
275199,
275431,
275648,
275697,
276227,
276927,
277228,
277455,
277684,
277998,
278264,
278481,
278945,
279019,
279026,
279179,
279248,
279267,
279477,
279521,
280217,
286356,
286414,
286670,
286757,
287033,
287115,
318308,
325642,
339093,
345483,
345488,
345734,
345735,
348733,
349867,
360028,
362891,
365454,
389706,
394401,
398560,
439987,
},
["Mutated Mass Cast Slow"] = {
274517,
},
["Warchief's Command: Thousand Needles!: Horde - Unlearned Taxi Orgrimmar --> Mudsprocket"] = {
274518,
},
["Corruption Pod Death Visual"] = {
274519,
},
["Cosmetic, Mining State"] = {
274524,
},
["Dynamite - Override Aura"] = {
274528,
},
["Flamethrower - Override Aura"] = {
274529,
},
["Dynamite - Cancel Override Aura"] = {
274531,
},
["Flamethrower - Cancel Override Aura"] = {
274532,
},
["¡Sabes horrible!"] = {
274533,
},
["Explosión de matriz"] = {
274534,
274536,
},
["Warchief's Command: Tanaris!: Horde - Unlearned Taxi Orgrimmar --> Gadgetzan"] = {
274538,
},
["Lengua antigua"] = {
274540,
274542,
274543,
274544,
274545,
274546,
274549,
274551,
274552,
274553,
274676,
287588,
287591,
287592,
1213826,
1267080,
1267081,
},
["¡Ecoplosión!"] = {
274541,
},
["Sucumbir al Vacío"] = {
274554,
},
["Mordida escabrosa"] = {
274555,
},
["INTERNAL BOT - 30 Sec Drain"] = {
274557,
},
["Niebla revitalizante"] = {
274569,
1331367,
1331368,
},
["Crecimiento maligno"] = {
274576,
274577,
274582,
274664,
322304,
1322739,
1322745,
1322788,
1323021,
1323041,
},
["Lanzamiento de choque"] = {
274579,
},
["Dotted Circle Cosmetic"] = {
274580,
},
["Warchief's Command: Un'Goro Crater!: Horde - Unlearned Taxi Orgrimmar --> Marshal's Stand"] = {
274581,
},
["Golpe tempestuoso"] = {
274583,
274585,
276899,
276902,
458075,
458076,
471200,
},
["Arremetida giratoria"] = {
274584,
},
["Nieblas vigorizantes"] = {
274586,
425804,
},
["Anulación de choque"] = {
274587,
274588,
288949,
288950,
},
["Warchief's Command: Silithus!: Horde - Unlearned Taxi Orgrimmar --> Cenarion Hold"] = {
274589,
},
["Destrucción de azotador"] = {
274592,
},
["Presión arcana"] = {
274594,
},
["Honrando"] = {
274595,
381256,
},
["Maestría en explosiones"] = {
274596,
274597,
274598,
},
["Invocar val'kyr"] = {
274599,
355051,
459155,
459156,
459157,
459179,
},
["Canoa trol"] = {
274600,
274602,
279476,
290634,
290635,
292912,
},
["Invocar a Valkyr"] = {
274601,
},
["Vengeance for Vol'jin - Wrap Up 01"] = {
274604,
},
["Repulsión de escudo de sangre de Taloc"] = {
274607,
283842,
},
["Hipogrifo de Teldrassil"] = {
274610,
},
["Vínculo mortal"] = {
274611,
},
["Vengeance for Vol'jin - Wrap Up 02a: Summon Talanji"] = {
274613,
},
["Vengeance for Vol'jin - Wrap Up 02b: Summon Rokhan"] = {
274614,
},
["Bendición de oficial maresabio"] = {
274615,
274618,
},
["Protocolo de desactivación remota"] = {
274616,
},
["Transformación de Renegado"] = {
274626,
},
["Llevar cajón de azerita"] = {
274627,
},
["Bendición menor de ladoférreo"] = {
274631,
},
["Investigación de herrero"] = {
274637,
},
["Inspiraingenieros"] = {
274644,
},
["Explosión enfurecida"] = {
274645,
},
["Bestia enfurecida"] = {
274648,
},
["Cosmetic Wind State"] = {
274649,
},
["Detección de jugador"] = {
274651,
330005,
335911,
458456,
1216816,
1306371,
1322282,
},
["Haz de cable negro"] = {
274671,
},
["Muro de hierro - Abandonar"] = {
274684,
},
["Símbolo de temor"] = {
274685,
},
["Poción de azerita"] = {
274688,
},
["Cosmetic Swiftness Ward"] = {
274689,
},
["Cosmetic Reinforcing Ward"] = {
274690,
},
["Recolectar plata de tormenta sin santificar"] = {
274691,
},
["Paso presuroso"] = {
274692,
274694,
274695,
274696,
},
["Zona de adivinación"] = {
274699,
},
["Senda de polvo"] = {
274702,
},
["Carga léctrica"] = {
274704,
},
["Cosmetic - SitGround and Eat Breakable (Sethrak Kebab, Left Hand)"] = {
274705,
},
["Bastón de Vorrik (mano derecha)"] = {
274706,
},
["Ping Summons: End Ranishu Control"] = {
274707,
},
["Bastón de los clamacielos robado"] = {
274708,
},
["Golpe de los clamacielos"] = {
274709,
},
["Liberar Vacío"] = {
274710,
},
["Liberar vacío"] = {
274711,
},
["Vacío tortuoso"] = {
274712,
274714,
},
["Llamado de la reina"] = {
274715,
444829,
444833,
444907,
444908,
444910,
444911,
444940,
444965,
445037,
445045,
445047,
445049,
445050,
455288,
},
["Cosmetic - Water Channel (Stormsage)"] = {
274717,
},
["Breaking Chains (VISUAL)"] = {
274718,
},
["Velo de secretos"] = {
274719,
},
["Esporas pútridas"] = {
274721,
},
["Boleto de ferry"] = {
274724,
},
["Invocar a Arthur Vientos Alisios"] = {
274728,
},
["Blood Corruption Cosmetic"] = {
274732,
},
["Llegada oscura"] = {
274733,
},
["Moxi Grogtok death comment"] = {
274736,
},
["Rictus de los Riecráneos"] = {
274739,
},
["Fervor de los Filo Ardiente"] = {
274740,
},
["Ferocidad de los Lobo Gélido"] = {
274741,
},
["Poderío de los Roca Negra"] = {
274742,
},
["Send Earl-E Home"] = {
274745,
},
["Bomba rompebarriles"] = {
274754,
278654,
},
["Cancelar visión mental"] = {
274759,
},
["Invocar máscara tiki encantada"] = {
274760,
},
["Explosión destructora de ron"] = {
274770,
},
["Garra gigante"] = {
274772,
330455,
},
["Invocar momia"] = {
274776,
},
["Golpear con vara"] = {
274779,
},
["8.0 Nazmir - Zone Finale - Blood Clone Threat"] = {
274781,
},
["Invocar a Shandris"] = {
274783,
274931,
276790,
286084,
286085,
302530,
302531,
},
["Explosivos de Nisha"] = {
274788,
},
["Retirar a Vientos Alisios"] = {
274789,
},
["Usar fuego"] = {
274793,
},
["Atención"] = {
274800,
353845,
},
["Sangretormenta"] = {
274802,
274804,
304584,
1299025,
},
["Warchief's Command: Dustwallow Marsh!: Horde - Unlearned Taxi Orgrimmar --> Brackenwall Village"] = {
274808,
},
["Resucitación"] = {
274813,
274814,
311518,
},
["Agarre calmante"] = {
274819,
},
["Transportando las cenizas de Vol'jin"] = {
274821,
},
["Espíritu de libertad"] = {
274826,
},
["Llamado de los reyes"] = {
274831,
},
["Furia de Azurethos"] = {
274839,
274840,
274841,
},
["Nova del Vacío"] = {
274842,
302319,
329740,
446858,
446859,
1233962,
1234195,
},
["Visión: El Pacto"] = {
274843,
},
["Visión: La Horda"] = {
274844,
},
["Visión: La jefa de guerra"] = {
274845,
},
["Anclado - Teletransporte de regreso"] = {
274846,
},
["Presteza de convocación"] = {
274847,
},
["Warchief's Command: Southern Barrens!: Horde - Unlearned Taxi Orgrimmar --> Malaka'jin"] = {
274848,
},
["Procesión de Vol'jin"] = {
274850,
283061,
283062,
},
["Maestro Gadrin"] = {
274851,
},
["Princesa Talanji"] = {
274852,
},
["Petrify Bomb Bunny Visual"] = {
274853,
},
["Vision: The Bargain - Clean Up"] = {
274855,
},
["Vision: The Horde - Clean Up"] = {
274856,
},
["Vision: The Warchief - Clean Up"] = {
274857,
},
["Lanzamiento devastador"] = {
274860,
274861,
274862,
274890,
},
["Puños cubiertos de escarcha"] = {
274888,
},
["Puños escarchados"] = {
274889,
},
["Aliento glacial"] = {
274891,
274892,
393417,
393443,
393451,
458168,
},
["Tempestad congelante"] = {
274895,
374624,
374625,
1297365,
},
["Púa de permaescarcha"] = {
274896,
274900,
},
["Teletransporte: Abismo"] = {
274897,
},
["Invocar a Krag'wa"] = {
274898,
274899,
},
["Despawn Permafrost Spikes"] = {
274903,
},
["Niebla creciente"] = {
274909,
274912,
},
["Toothless Eddard comment nedly"] = {
274915,
},
["Apoyo de la Alianza"] = {
274919,
},
["Sostener una manzana"] = {
274923,
},
["Despawn Sheep"] = {
274927,
},
["Abismo interminable"] = {
274928,
274929,
274932,
},
["Bomba - Polimorfia"] = {
274930,
},
["Invocar centinela"] = {
274933,
275634,
275655,
292402,
302473,
},
["Kill Shredder Aura"] = {
274934,
274962,
281066,
},
["Invocar aleatoriedad"] = {
274935,
},
["Generador de amenaza"] = {
274938,
},
["Portal de avanzada"] = {
274940,
},
["Cosmetic - Boat Target"] = {
274943,
},
["La ayuda de Krag'wa"] = {
274944,
},
["Chef's Hat - TEST"] = {
274945,
},
["Montar sobre Krag'wa"] = {
274946,
},
["Lanzar Operación realeza"] = {
274947,
},
["Ping Night Elf Refugee RP"] = {
274959,
},
["¡Próximamente!"] = {
274960,
},
["Permafrost Spike Visual"] = {
274961,
},
["Pisotón de furia"] = {
274965,
368376,
368377,
368379,
},
["Armadura espiritual"] = {
274969,
},
["Aliento de oscuridad"] = {
274972,
},
["Hilo de hechizo resistente"] = {
274973,
279182,
},
["Transferencia conflagrante"] = {
274975,
},
["Globo de salud"] = {
274978,
274980,
274982,
1240636,
1240640,
},
["Parásito atiborrado"] = {
274983,
275053,
},
["Interrupción de combate"] = {
274985,
274987,
274988,
},
["Erupción terminal"] = {
274989,
},
["Lesiones llameantes"] = {
274990,
274999,
},
["Aguas pútridas"] = {
274991,
275014,
275051,
},
["Potenciar sangre"] = {
274994,
},
["Invocar a Katherine"] = {
274995,
274996,
277984,
277985,
},
["Armor Visual - Shaman - Rank 1"] = {
274997,
},
["Armor Visual - Shaman - Rank 2"] = {
275001,
},
["Kul Tiras Arena VO Cooldown Aura"] = {
275002,
},
["Vómito de ron"] = {
275003,
},
["Armor Visual - Shaman - Rank 3"] = {
275005,
},
["Ecos de parloteo"] = {
275008,
},
["Ping Gilnean Refugee RP"] = {
275016,
},
["Charco de crúor"] = {
275017,
},
["Shadow Channelling V2"] = {
275020,
},
["Montar grifo"] = {
275021,
293087,
293092,
298495,
298497,
326307,
373563,
421770,
},
["Carga de barril"] = {
275022,
275023,
423420,
},
["Dentellada monstruosa"] = {
275026,
},
["Corrupción coagulada"] = {
275027,
275057,
275061,
},
["Void Portal (Caster Summon)"] = {
275028,
},
["Activate Summon Swarm"] = {
275030,
},
["Deactivate Summon Swarm"] = {
275031,
},
["Amaraina zafiro"] = {
275032,
},
["8.0 Carry Barrel - Hozen"] = {
275033,
},
["Aullido bestial"] = {
275034,
333929,
1223079,
},
["Gran mención de los Klaxxi"] = {
275036,
},
["Mordedura gélida"] = {
275037,
},
["Zarpa gélida"] = {
275038,
1223078,
},
["Área de peligro"] = {
275039,
},
["Lanzamareas zeth'jir"] = {
275041,
275042,
},
["Cólera de Bwonsamdi"] = {
275046,
284663,
284666,
284673,
284687,
286672,
},
["Palabra de Bwonsamdi"] = {
275047,
301757,
},
["Partidario del abismo"] = {
275050,
275116,
},
["Riendas electrizantes"] = {
275052,
},
["Cólera de Krag'wa"] = {
275054,
282633,
282635,
282636,
282683,
284709,
},
["Engendrar parásito"] = {
275055,
},
["Teletransporte: Puerto Saqueo"] = {
275058,
},
["Cetraria"] = {
275059,
},
["Marejada de sangre"] = {
275064,
275065,
},
["Lazo de alpaca electrificado ultraseguro"] = {
275066,
275071,
275073,
},
["Esencia de sanación"] = {
275083,
},
["Gema de consentimiento"] = {
275089,
},
["Apoyo de las centinelas"] = {
275093,
},
["Ubicación de rostro"] = {
275101,
},
["Generate Event"] = {
275104,
275106,
287332,
},
["Vugthuth Cosmetic Skirt"] = {
275108,
},
["Zarpa podrida"] = {
275110,
417899,
},
["Vapuleo enfermizo"] = {
275112,
},
["General Trigger 66"] = {
275117,
},
["General Trigger 88"] = {
275119,
},
["Combinar fragmentos abisales"] = {
275121,
},
["Frasco de invisibilidad"] = {
275122,
276676,
276702,
280850,
280863,
280864,
280871,
},
["Aterrizaje vampírico"] = {
275124,
275126,
},
["Really Go Fishin' Credit"] = {
275125,
},
["Invisibilidad vampírica"] = {
275127,
280355,
},
["Oso con pez"] = {
275128,
},
["Masa corpulenta"] = {
275129,
},
["Despegue vampírico"] = {
275130,
},
["Harli el Raudo"] = {
275131,
},
["General Trigger 89"] = {
275134,
},
["General Trigger 90"] = {
275136,
},
["P3 Transition Visual"] = {
275138,
275151,
275152,
275153,
},
["Invocar a Flicka"] = {
275139,
275202,
280616,
},
["Cuero rúnico"] = {
275140,
},
["Armor Visual - Footman - Rank 1"] = {
275141,
},
["Armor Visual - Footman - Rank 2"] = {
275142,
},
["Armor Visual - Footman - Rank 3"] = {
275143,
},
["Escena de Jaina"] = {
275145,
275146,
281359,
281361,
},
["Elección de la Alianza"] = {
275150,
285975,
},
["Calma silenciosa"] = {
275154,
301952,
},
["Pulverizador de fracturación"] = {
275155,
275157,
},
["Llamada de Zujothgul"] = {
275158,
275161,
275163,
275218,
275348,
275349,
},
["Arterias endurecidas"] = {
275165,
275182,
275189,
275191,
275193,
},
["Ping Jaina"] = {
275167,
},
["¡Taladra, bebé, taladra! (arriba)"] = {
275169,
},
["Corrupción imparable"] = {
275173,
275204,
},
["Golpe de erupción"] = {
275174,
},
["Bramido sónico"] = {
275175,
275177,
},
["¡Taladra, bebé, taladra! (abajo)"] = {
275176,
},
["Escupitajo enjoyado"] = {
275179,
275181,
},
["Escupitajo arenoso"] = {
275183,
},
["El regreso de Malfurion"] = {
275185,
},
["Ping Night Elf Refugee RP (Bank)"] = {
275187,
},
["Personal Phase"] = {
275195,
275198,
283674,
283694,
284681,
290300,
331052,
},
["Corazón agrandado"] = {
275203,
},
["Corazón ampliado"] = {
275205,
275209,
},
["Armor Visual - Knight - Rank 1"] = {
275206,
},
["Armor Visual - Knight - Rank 2"] = {
275207,
},
["Armor Visual - Knight - Rank 3"] = {
275208,
},
["Carry Crate"] = {
275211,
284903,
},
["Golpe de bisección"] = {
275212,
},
["Ofrenda del vacío"] = {
275213,
},
["Barrera vampírica"] = {
275214,
},
["Explosión vampírica"] = {
275221,
275674,
280340,
},
["Aliento feérico"] = {
275222,
280620,
280621,
280622,
},
["Cosmetic - SitHigh and Drink Breakable (Tankard)"] = {
275224,
},
["Armor Visual - Rifleman - Rank 1"] = {
275225,
},
["Armor Visual - Rifleman - Rank 2"] = {
275226,
},
["Armor Visual - Rifleman - Rank 3"] = {
275227,
},
["Cosmetic - Eel Submerged"] = {
275229,
},
["Liberar aldeano"] = {
275237,
},
["Jaula de zarzas"] = {
275241,
},
["Countdown to Despawn"] = {
275247,
},
["Fire Visual Yaungol 1"] = {
275249,
},
["Summon Void Elf - Rogue"] = {
275250,
},
["Summon Void Elf - Hunter"] = {
275251,
},
["Summon Void Elf - Priest"] = {
275252,
},
["Death Visual"] = {
275253,
275380,
},
["Soltar azerita"] = {
275257,
},
["Armor Visual - Priest - Rank 1"] = {
275259,
},
["Armor Visual - Priest - Rank 2"] = {
275260,
},
["Armor Visual - Priest - Rank 3"] = {
275261,
},
["Trofeo más preciado: Desinvocar sedal"] = {
275262,
},
["Propelente"] = {
275264,
},
["Lanzar al vacío"] = {
275265,
},
["Pesca con mosca"] = {
275266,
},
["Fire Visual Yaungol 2"] = {
275267,
},
["Shadow Visual Mogu 1"] = {
275268,
},
["Disolución"] = {
275271,
279492,
312518,
312520,
471246,
1266147,
},
["Spore Credit"] = {
275272,
},
["Bunny - Void"] = {
275273,
},
["Ride Void Portal  Bunny"] = {
275274,
},
["Seat 1 Void Bunny"] = {
275275,
},
["Recolectando azerita"] = {
275278,
},
["Recolectando..."] = {
275279,
275280,
},
["Portal del vacío abierto"] = {
275282,
},
["Cosmetic - Void Hands + UseStanding"] = {
275283,
},
["Llegada de Atal'Dazar"] = {
275288,
},
["Carry Treasure Chest (Zandalari, Gold) - Goblin"] = {
275293,
},
["Invocar a Delaryn"] = {
275294,
},
["Pólvora durmiente"] = {
275296,
275301,
},
["Teletransporte a Palacete"] = {
275299,
},
["Gallywix encontrado"] = {
275303,
},
["Summon Gallywix's Hobgoblin (Wild)"] = {
275304,
},
["Summon Gallywix (Wild)"] = {
275305,
},
["Desatando..."] = {
275306,
281256,
281257,
},
["Tratar de abrir el cofre de Sweete"] = {
275309,
},
["Invocar a Magíster Umbric"] = {
275312,
},
["Vientos de la naturaleza"] = {
275322,
275323,
},
["Quitando caparazón"] = {
275331,
},
["Empujar caparazones marinos"] = {
275332,
},
["Dummy Interact"] = {
275333,
},
["Pulverizador brillante"] = {
275342,
},
["Pulverizador nocturno"] = {
275343,
},
["Explosión oscurecida"] = {
275345,
},
["Caparazón rígido"] = {
275350,
275351,
275352,
275354,
},
["Convocar ataque aéreo"] = {
275356,
275357,
275387,
275426,
275427,
275438,
275449,
},
["Pilar resonante"] = {
275360,
275362,
},
["Rabieta atronadora"] = {
275363,
275365,
},
["Máscara vudú diminuta"] = {
275369,
},
["Tronavapuleus"] = {
275371,
},
["Calamidad torrencial"] = {
275372,
275376,
275378,
1261124,
1261125,
},
["Eco de los elementales"] = {
275381,
462864,
},
["Elemental de ascuas"] = {
275385,
},
["Elemental de chispas"] = {
275386,
},
["Ping Night Elf Refugee RP (Tavern)"] = {
275392,
},
["Potencial explosivo"] = {
275395,
275398,
388827,
1246030,
1246032,
},
["8.0 Raid World Boss Bonus Roll"] = {
275396,
275399,
275400,
275401,
275402,
275403,
275404,
275405,
},
["Aura del abismo"] = {
275397,
},
["8.0 Raid World Boss - Bonus Roll Prompt"] = {
275407,
275408,
275409,
275411,
275413,
275414,
275415,
275416,
},
["Catálisis"] = {
275425,
275429,
387259,
387263,
428019,
431708,
448928,
1240814,
},
["Necrófago menor"] = {
275430,
1242998,
1254252,
1255830,
1277098,
1282535,
1294026,
1294029,
1294180,
},
["Probabilidad de bloqueo aumentada"] = {
275434,
},
["Lanza de azerita"] = {
275435,
275447,
},
["Carry Drink Tray"] = {
275437,
275444,
278078,
281012,
},
["Mandíbulas de magma"] = {
275442,
419374,
},
["Escafandra diminuta"] = {
275446,
},
["Aullido volcánico"] = {
275453,
275455,
275457,
},
["Invocar elemental de azerita"] = {
275454,
},
["Muerto voraz"] = {
275460,
275461,
},
["Bomba profana"] = {
275462,
},
["Revelaciones divinas"] = {
275463,
275466,
275468,
275469,
387808,
387810,
387812,
},
["Trampa de bestia de carne"] = {
275464,
275465,
},
["Invocar bestia de carne"] = {
275467,
308209,
327207,
},
["Arcane Visual"] = {
275470,
275472,
275475,
},
["Luz interna"] = {
275477,
275481,
275483,
342809,
342813,
344009,
355897,
386553,
386556,
386568,
451894,
},
["Café del bosque trol: Ojos de máscara zandalari"] = {
275482,
},
["¡Sorpresa!"] = {
275486,
318791,
318859,
318873,
320566,
},
["Podredumbre de G'huun"] = {
275487,
},
["Torrente creciente"] = {
275488,
275495,
275499,
275502,
},
["Levantamiento de azerita"] = {
275491,
275493,
275494,
},
["Restablecer matriz energética"] = {
275492,
},
["Justicia indomable"] = {
275496,
},
["Cosmetic - Water Splash on Landing Interrupt (Small)"] = {
275508,
},
["Precisión orbital"] = {
275509,
275514,
275517,
},
["World PvP - New Bounty Horde Sound Only"] = {
275512,
},
["World PvP - New Bounty Alliance Sound Only"] = {
275513,
},
["Post elemental de sangre"] = {
275515,
275516,
},
["Spawn Bwonsamdi"] = {
275522,
},
["Corriente de azerita"] = {
275523,
},
["Fallo de guardarropas"] = {
275524,
275565,
},
["Restos de disfraz"] = {
275530,
},
["Ping Night Elf Refugee RP (Auction House)"] = {
275535,
},
["Summon Gyrocopter Vehicle"] = {
275538,
},
["Profundidad de las sombras"] = {
275541,
275542,
275544,
451308,
},
["Calibrar canal de comunicación"] = {
275547,
},
["Confirmar orientación de instrumento"] = {
275548,
},
["Moverse con marsopa"] = {
275550,
},
["General Trigger 3 to Vehicle"] = {
275551,
},
["Llamado espiritual"] = {
275555,
},
["Susurros de G'huun"] = {
275556,
},
["Escena de explosión de Vol'dun"] = {
275559,
},
["Adrenalina abrasadora"] = {
275560,
},
["Pelaje ígneo"] = {
275561,
275562,
},
["Manos dormidas"] = {
275566,
},
["Electrocución cristalina vinculante"] = {
275567,
},
["Abrigo pesado"] = {
275573,
},
["Keeshan - Hold  Rifle"] = {
275575,
},
["Armado hasta los dientes"] = {
275576,
384124,
},
["Earth Visual 3"] = {
275578,
},
["Fire Visual Ogre 1"] = {
275579,
},
["Void FX"] = {
275580,
275586,
},
["Ping Umbric - Ready To Leave"] = {
275582,
},
["Misil de sapo"] = {
275585,
},
["Ingresar al vacío"] = {
275587,
280944,
},
["Teletransporte a Redención del Viento"] = {
275590,
},
["Cosmetic - Ready Rifle Upper (Breakable)"] = {
275595,
},
["\"Ascendido\""] = {
275598,
},
["Invocar a Gebish Apagabots"] = {
275599,
},
["Trigger Whale Shark Attack"] = {
275600,
},
["Kill Credit: Kua'fon"] = {
275601,
},
["Letanía piadosa"] = {
275602,
391209,
},
["Terror puro"] = {
275607,
390919,
},
["Pastar"] = {
275610,
},
["Humo de azerita"] = {
275613,
275614,
275616,
},
["Arrojar burbuja"] = {
275615,
},
["Troll Forest Cafe: Lightning & Thunder"] = {
275618,
},
["Deadliest Cache: Summon Finale"] = {
275622,
},
["Serpiente sangrienta de Nazjatar"] = {
275623,
},
["Escena de regreso de Guzbert"] = {
275625,
},
["Aliento del santuario"] = {
275630,
275633,
275640,
275646,
275660,
275661,
275662,
275666,
},
["Arrojar bola de nieve"] = {
275631,
},
["Golpes pulverizantes"] = {
275632,
275670,
275672,
275689,
387951,
387952,
387953,
387954,
387996,
},
["_JKL - Scaling Test"] = {
275635,
},
["Agostapies"] = {
275636,
275638,
275639,
275644,
275650,
275653,
},
["El Grande"] = {
275637,
406527,
406557,
406681,
406687,
406691,
407035,
411605,
411606,
1280946,
1280949,
},
["Arrojar hojas"] = {
275641,
},
["Arrojar bola de fuego"] = {
275649,
},
["Cosmetic - Stand and Drink Breakable (Tankard)"] = {
275652,
},
["Lanzamiento gélido"] = {
275659,
},
["Lanzamiento rocoso"] = {
275665,
},
["Rugido tremendo"] = {
275671,
},
["Expulsión gélida"] = {
275675,
304213,
1214015,
},
["Lever Test"] = {
275676,
},
["Infierno de azerita"] = {
275678,
},
["Cofre robado"] = {
275679,
},
["Machaque rocoso"] = {
275680,
},
["Furia desbocada"] = {
275681,
},
["Otorgar conquista"] = {
275682,
},
["Ping Night Elf Refugee RP (Landscaper Ed)"] = {
275683,
},
["Patada de cabra"] = {
275688,
},
["Sueños enloquecedores"] = {
275690,
275717,
275718,
},
["Invocar taxi de Corazón de vendaval"] = {
275691,
278168,
},
["Invocar a Flynn Céfiro"] = {
275695,
283812,
283813,
430243,
430244,
},
["Pensamientos subvertidos"] = {
275700,
},
["Bendición de las mareas"] = {
275702,
},
["Cultivar calabaza"] = {
275711,
275714,
275715,
},
["Arco de fuego"] = {
275719,
},
["Activar teletransportador"] = {
275721,
310196,
},
["Susurros de los condenados"] = {
275722,
275725,
275726,
},
["Play Scene: Arrival at Daelin's Gate"] = {
275723,
275728,
},
["Deadliest Cache: Desummon Finale"] = {
275730,
},
["Saltadoras altas Cohetero NX-01"] = {
275731,
},
["Sostener calabaza"] = {
275732,
},
["Cosmetic - House Smoke"] = {
275734,
},
["Facing Channel"] = {
275736,
},
["Invocar a Corazón de vendaval"] = {
275741,
},
["Pulverizador venenoso"] = {
275743,
276219,
434133,
434135,
434137,
461630,
},
["Siseo"] = {
275745,
},
["Hoz"] = {
275746,
},
["Colmillos paralizantes"] = {
275748,
},
["Verificar si la misión de Ingrid se ha completado."] = {
275751,
},
["Test Dummy Aura - BJI"] = {
275754,
},
["Ocular revelador portátil"] = {
275755,
},
["Rocket Boots: Smoke & Ground Effect"] = {
275763,
},
["Enjambre reptante"] = {
275772,
},
["Zarzas de Uñitas"] = {
275776,
},
["Sethrak Missiles (Spiral Vortex - FINAL EXPLOSION)"] = {
275780,
},
["Grandes bombas"] = {
275786,
275799,
275800,
275803,
},
["Ping Night Elf Refugee RP (Farmer Wollerton)"] = {
275787,
},
["Boon of Gonk: Hearbeat Ping"] = {
275788,
},
["Mojo de Krag'wa"] = {
275790,
},
["Cancelar mojo de Krag'wa"] = {
275791,
},
["Golpe inmolador"] = {
275793,
},
["Aura de magma"] = {
275797,
275798,
345521,
345522,
},
["Teletransporte: Fortaleza Valiente"] = {
275801,
},
["Gran bomba"] = {
275805,
},
["Derretir"] = {
275810,
466695,
466703,
466710,
},
["Grito de refuerzo"] = {
275826,
},
["Saltadoras altas Cohetero NX-02"] = {
275827,
},
["Cosmetic - Smoking Feet"] = {
275830,
},
["Mortar Protection Aura"] = {
275831,
275856,
},
["Ping Questgivers"] = {
275833,
},
["Capa de veneno punzante"] = {
275835,
},
["Pterrordáctilo de cobalto"] = {
275837,
},
["Acechapantanos capturado"] = {
275838,
},
["Medidor de corrupción"] = {
275839,
},
["Raspadunas voldunai"] = {
275840,
},
["Enjambrista de sangre expedicionario"] = {
275841,
},
["Cosmetic - SitHigh and Cheer/Applaud/Shout Breakable"] = {
275842,
},
["Electrocución de furiamarea"] = {
275843,
},
["Cosmetic - SitHigh and Cheer/Applaud/Shout Effect"] = {
275845,
},
["Summon Spirit Vehicle"] = {
275851,
},
["Mortero de Ar'gorok"] = {
275852,
275870,
},
["Vientos de Pa'ku"] = {
275857,
286408,
},
["Grifo de Tarjasenda oscuro"] = {
275859,
},
["Blindaje reforzado"] = {
275860,
275864,
275867,
330526,
357295,
1220894,
},
["Vigía costero de Canto Tormenta"] = {
275866,
},
["Explorador marino Valiente"] = {
275868,
},
["Energy Bar Cosmetics"] = {
275872,
},
["Piel de relámpago"] = {
275874,
},
["Botas cohete: Cohetes de Coda"] = {
275875,
},
["Dispositivo desconocido"] = {
275876,
},
["Zandalari Mask 01"] = {
275878,
},
["Sit + Hold Sign"] = {
275879,
},
["Viento cortante"] = {
275880,
328540,
},
["Barrendero gigante"] = {
275884,
275885,
},
["Ping Flynn, Reached Chest"] = {
275890,
},
["Rendición de duelo"] = {
275891,
},
["Desgarro de Kimbul"] = {
275895,
},
["Filo en las sombras"] = {
275896,
279752,
279754,
},
["Piel de chispas"] = {
275900,
},
["Aguante de los gigantes"] = {
275901,
},
["Simón confrontado"] = {
275902,
},
["Hocico de cerdo"] = {
275903,
},
["Cadáver encontrado"] = {
275904,
},
["Zarpas retorcidas"] = {
275906,
275908,
275909,
},
["Ping Flynn, Take Chest"] = {
275910,
},
["Turbotrufa"] = {
275911,
},
["Ping Undead Refugee RP"] = {
275912,
},
["Reiniciar salvaguardas"] = {
275913,
},
["Restablecer Motor de reoriginación"] = {
275914,
},
["Pacto de Bwonsamdi"] = {
275915,
275916,
287840,
287841,
287849,
288375,
288383,
288385,
288389,
288684,
288685,
288686,
288692,
289876,
289877,
289878,
289879,
289880,
289881,
289882,
289883,
289884,
289913,
289914,
289917,
290024,
356391,
356959,
364915,
},
["Aullido resonante"] = {
275917,
275918,
403319,
410247,
},
["Door Click Prevention"] = {
275920,
},
["Agua asfixiante"] = {
275922,
},
["Pulverización gélida"] = {
275923,
},
["Abrazo del Caído oscuro"] = {
275924,
275926,
},
["Torbellino dentado"] = {
275927,
275993,
},
["Descomposición desgarradora"] = {
275929,
275930,
275931,
},
["Poder bullente"] = {
275934,
275935,
275936,
},
["Hidroexplosión"] = {
275937,
289472,
289478,
289479,
289482,
},
["Bilis de magma"] = {
275940,
},
["De Puerto Saqueo a nave insignia"] = {
275954,
},
["De Puerto Saqueo a nave"] = {
275955,
},
["De nave insignia a Puerto Saqueo"] = {
275956,
},
["De nave a Puerto Saqueo"] = {
275957,
},
["De nave a nave insignia"] = {
275958,
},
["De nave insignia a nave"] = {
275959,
},
["Escupitajo óseo"] = {
275960,
},
["Spawn Scaling"] = {
275961,
},
["Escupitajo terráneo"] = {
275962,
},
["Armor Visual - Raider - Rank 1"] = {
275963,
},
["Armor Visual - Raider - Rank 2"] = {
275964,
},
["Armor Visual - Raider - Rank 3"] = {
275965,
},
["Eructo ahumado"] = {
275967,
},
["Senda de vapor"] = {
275971,
},
["Cumbres brumosas"] = {
275975,
276025,
280386,
388682,
},
["Invocar múrloc muerto"] = {
275977,
},
["Ráfaga rúnica"] = {
275980,
},
["Humo nocivo"] = {
275982,
275985,
},
["Explosión alada"] = {
275987,
335853,
396350,
399047,
},
["Auto-Complete"] = {
275988,
278037,
},
["Sumidero de conflagración"] = {
275990,
},
["Catalizador sangrante"] = {
275992,
275994,
275999,
},
["Aliento crepuscular"] = {
275995,
295681,
296480,
296481,
302363,
307020,
307297,
316588,
1237905,
},
["Nova crepuscular"] = {
275997,
},
["Nature Visual 3 - Grow Flowers Nearby"] = {
276001,
},
["Nature Visual 3 - Target"] = {
276002,
},
["Relámpago abisal"] = {
276003,
},
["Nature Visual 4 - Flower Footsteps"] = {
276004,
},
["Nature Visual 5 - Petals"] = {
276005,
},
["Excoriar"] = {
276007,
276027,
},
["Géiser de vapor"] = {
276008,
276011,
276015,
276019,
},
["Salva devastadora"] = {
276010,
276016,
276017,
276035,
},
["Minion of Zul Autoattack Override"] = {
276013,
},
["Misil de calamar"] = {
276018,
},
["Mandíbulas férreas"] = {
276021,
276026,
410973,
410978,
410980,
410981,
},
["Give Kill Credit"] = {
276022,
},
["Presagista de la fatalidad"] = {
276023,
},
["Trufa violeta"] = {
276024,
},
["Anulación de ataque automático de esbirro de Zul"] = {
276032,
},
["Templar's Verdict - DO NOT USE"] = {
276033,
},
["Zarpazos salvajes"] = {
276036,
283900,
283901,
},
["Escombros esqueléticos"] = {
276037,
276038,
},
["Decadencia"] = {
276040,
296840,
},
["Trufa deliciosa"] = {
276041,
},
["Invocar rompemareas"] = {
276045,
},
["Gran sacudida"] = {
276046,
276053,
276055,
},
["Arrebato venenoso"] = {
276048,
276054,
276159,
},
["Sacrotormenta"] = {
276050,
276060,
},
["Marca del delfín"] = {
276058,
},
["Glifo del delfín"] = {
276059,
},
["Crear calavera"] = {
276065,
334787,
},
["Calavera trol"] = {
276066,
276089,
},
["Nature Visual 6 - Nature Missiles"] = {
276069,
},
["Nature Visual 6 - Target"] = {
276070,
},
["Calavera en boca"] = {
276071,
334812,
344717,
},
["Cable envenenado"] = {
276072,
276076,
276083,
},
["Invocar calavera trol"] = {
276074,
},
["Invocar a pterrordáctilo joven"] = {
276078,
},
["Alcance de la muerte"] = {
276079,
},
["Taladrando"] = {
276081,
276082,
},
["Arcane Visual - Moonkin"] = {
276085,
276086,
276101,
},
["Marca del saltamareas"] = {
276087,
},
["Glifo del saltamareas"] = {
276088,
},
["Piedra de radiestesia"] = {
276090,
276168,
276169,
276170,
281396,
281398,
},
["Montículo de nieve"] = {
276092,
1237804,
},
["Presencia sanguina"] = {
276093,
276094,
},
["Trampa entrópica"] = {
276095,
276097,
},
["Dagas fulminantes"] = {
276099,
},
["Will of the Corruptor Cosmetic"] = {
276115,
},
["Llamar a la tormenta"] = {
276118,
277630,
},
["La verdadera líder de Zandalar"] = {
276119,
},
["Marca del volador humilde"] = {
276120,
},
["Glifo del volador humilde"] = {
276121,
281323,
},
["As de borrascas"] = {
276124,
},
["Dos de borrascas"] = {
276125,
},
["Tres de borrascas"] = {
276126,
},
["Cuatro de borrascas"] = {
276127,
},
["Cinco de borrascas"] = {
276128,
},
["Seis de borrascas"] = {
276129,
},
["Siete de borrascas"] = {
276130,
},
["Ocho de borrascas"] = {
276131,
},
["Borrasca sofocante"] = {
276132,
},
["Ping Taelia for Ride"] = {
276133,
},
["Area Trigger Suppression"] = {
276134,
},
["As de mareas"] = {
276136,
},
["Dos de mareas"] = {
276137,
},
["Tres de mareas"] = {
276138,
},
["Cuatro de mareas"] = {
276139,
},
["Cinco de mareas"] = {
276140,
},
["Seis de mareas"] = {
276141,
},
["Siete de mareas"] = {
276142,
},
["Ocho de mareas"] = {
276143,
},
["Rejuvenating Tides (KILL THIS DNT)"] = {
276145,
},
["Mareas rejuvenecedoras"] = {
276146,
},
["Sol del alba"] = {
276152,
276153,
276154,
},
["Corteza escarpada"] = {
276155,
276156,
276157,
},
["Goggle Cosmetic"] = {
276158,
},
["Distance Triggers"] = {
276171,
},
["Carrying Rug"] = {
276172,
},
["Mantener alejado"] = {
276173,
276174,
296988,
296992,
334819,
334820,
},
["Tomar calavera"] = {
276175,
334821,
},
["Aplicar equipo"] = {
276177,
276178,
276179,
276180,
276181,
276182,
276183,
276184,
276185,
276186,
276228,
276230,
285840,
},
["As de profundidades"] = {
276187,
},
["Dos de profundidades"] = {
276188,
},
["Tres de profundidades"] = {
276189,
},
["Cuatro de profundidades"] = {
276190,
},
["Cinco de profundidades"] = {
276191,
},
["Seis de profundidades"] = {
276192,
},
["Siete de profundidades"] = {
276193,
},
["Ocho de profundidades"] = {
276194,
},
["Caída de las profundidades"] = {
276196,
276199,
},
["Poder sacro"] = {
276197,
},
["Ofrecer helado"] = {
276201,
},
["Arrojar repollo"] = {
276203,
277335,
331465,
331472,
429919,
},
["As de los bloqueos"] = {
276204,
},
["Dos de bloqueos"] = {
276205,
},
["Tres de bloqueos"] = {
276206,
},
["Cuatro de bloqueos"] = {
276207,
},
["Cinco de bloqueos"] = {
276208,
},
["Seis de bloqueos"] = {
276209,
},
["Siete de bloqueos"] = {
276210,
},
["Ocho de bloqueos"] = {
276211,
},
["Invocar a B.O.M.B.A."] = {
276212,
},
["Arrojar brebaje"] = {
276213,
},
["Montar a Alapresta"] = {
276220,
276221,
276761,
276906,
276909,
277173,
277175,
280789,
280790,
280791,
280792,
},
["Ride Swiftwing (DNT)"] = {
276222,
281079,
},
["Bendición de las aguas"] = {
276226,
},
["Micromisiles"] = {
276229,
276231,
276234,
1214800,
},
["Bote de la Horda"] = {
276232,
},
["No se ve a Kelsey"] = {
276235,
},
["No se ve a Keeshan"] = {
276236,
},
["Carne de almeja de río"] = {
276237,
},
["Cancelar No se ve a Kelsey"] = {
276238,
},
["Cancelar No se ve a Keeshan"] = {
276239,
},
["Rowing (Right, Undead Male)"] = {
276241,
},
["Rowing (Left, Undead Male)"] = {
276242,
},
["Event"] = {
276251,
298250,
},
["TESTING"] = {
276253,
},
["Cannon Shot - Aura"] = {
276254,
},
["Faltriquera de cuero de la tempestad"] = {
276256,
},
["Arrancatronco"] = {
276257,
},
["Haz de tentáculo de calamar"] = {
276261,
},
["Poción de restauración"] = {
276263,
},
["Salpicaduras de calamar"] = {
276264,
},
["Squid Pull Complete"] = {
276267,
},
["Golpe agitado"] = {
276268,
312884,
},
["Search offices credit"] = {
276275,
},
["Descarga parasitaria"] = {
276276,
},
["Ping Flynn, Show Contract"] = {
276279,
276295,
276296,
},
["Huracán cortante"] = {
276282,
276286,
},
["Embate giratorio"] = {
276292,
},
["Leer contrato"] = {
276293,
276298,
},
["Ráfaga atiborrada"] = {
276299,
},
["Rescate de calamar"] = {
276300,
},
["La fuente de los deseos"] = {
276303,
276304,
},
["Leyendo el contrato al pie de la letra"] = {
276305,
},
["Hojeando el contrato"] = {
276306,
},
["Leyendo lo más destacado"] = {
276307,
},
["Ping Flynn, 03 Accepted"] = {
276310,
},
["Teleport to Jaina (Self)"] = {
276311,
294917,
},
["Carry Treasure Chest (TreasureChest01HD)"] = {
276320,
},
["Botas de salto de Kelsey"] = {
276421,
},
["Colocar documentos falsos"] = {
276423,
},
["Sed devoradora"] = {
276424,
401443,
},
["Ping Nightborne"] = {
276430,
},
["Carne descompuesta"] = {
276432,
276434,
319831,
319998,
1261396,
},
["Despawn Loh"] = {
276437,
},
["Residuo abisal"] = {
276440,
},
["Botas para caminar sobre el agua de Kelsey"] = {
276442,
},
["8.0 Islands - Questgiver - Royston - Volatile Cure-all"] = {
276443,
},
["8.0 Islands - Questgiver - Royston - Key"] = {
276444,
},
["8.0 Islands - Questgiver - Royston - Pickaxe"] = {
276445,
},
["8.0 Islands - Questgiver - Royston - Knife"] = {
276446,
},
["8.0 Islands - Questgiver - Royston - Runestone"] = {
276447,
},
["8.0 Islands - Questgiver - Royston - Shovel"] = {
276448,
},
["8.0 Islands - Questgiver - Royston - Torch"] = {
276449,
},
["8.0 Islands - Questgiver - Aerin - Volatile Cure-all"] = {
276450,
},
["8.0 Islands - Questgiver - Aerin - Generic Aid"] = {
276451,
},
["8.0 Islands - Questgiver - Aerin - Key"] = {
276452,
},
["8.0 Islands - Questgiver - Aerin - Pickaxe"] = {
276453,
},
["8.0 Islands - Questgiver - Aerin - Knife"] = {
276454,
},
["8.0 Islands - Questgiver - Aerin - Runestone"] = {
276455,
},
["8.0 Islands - Questgiver - Aerin - Shovel"] = {
276456,
},
["8.0 Islands - Questgiver - Aerin - Torch"] = {
276457,
},
["8.0 Islands - Questgiver - Arwan - Volatile Cure-all"] = {
276458,
},
["8.0 Islands - Questgiver - Arwan - Generic Aid"] = {
276459,
},
["8.0 Islands - Questgiver - Arwan - Key"] = {
276460,
},
["8.0 Islands - Questgiver - Arwan - Pickaxe"] = {
276461,
},
["8.0 Islands - Questgiver - Arwan - Knife"] = {
276462,
},
["8.0 Islands - Questgiver - Arwan - Runestone"] = {
276463,
},
["8.0 Islands - Questgiver - Arwan - Shovel"] = {
276464,
},
["8.0 Islands - Questgiver - Arwan - Torch"] = {
276465,
},
["8.0 Islands - Questgiver - Brunold - Volatile Cure-all"] = {
276466,
},
["8.0 Islands - Questgiver - Brunold - Generic Aid"] = {
276467,
},
["8.0 Islands - Questgiver - Brunold - Key"] = {
276468,
},
["8.0 Islands - Questgiver - Brunold - Pickaxe"] = {
276469,
},
["8.0 Islands - Questgiver - Brunold - Knife"] = {
276470,
},
["8.0 Islands - Questgiver - Brunold - Runestone"] = {
276471,
},
["8.0 Islands - Questgiver - Brunold - Shovel"] = {
276472,
},
["8.0 Islands - Questgiver - Brunold - Torch"] = {
276473,
},
["8.0 Islands - Questgiver - Burgle - Volatile Cure-all"] = {
276474,
},
["8.0 Islands - Questgiver - Burgle - Generic Aid"] = {
276475,
},
["8.0 Islands - Questgiver - Burgle - Key"] = {
276476,
},
["8.0 Islands - Questgiver - Burgle - Pickaxe"] = {
276477,
},
["8.0 Islands - Questgiver - Burgle - Knife"] = {
276478,
},
["8.0 Islands - Questgiver - Burgle - Runestone"] = {
276479,
},
["8.0 Islands - Questgiver - Burgle - Shovel"] = {
276480,
},
["8.0 Islands - Questgiver - Burgle - Torch"] = {
276481,
},
["8.0 Islands - Questgiver - Deshi - Volatile Cure-all"] = {
276482,
},
["8.0 Islands - Questgiver - Deshi - Generic Aid"] = {
276483,
},
["8.0 Islands - Questgiver - Deshi - Key"] = {
276484,
},
["8.0 Islands - Questgiver - Deshi - Pickaxe"] = {
276485,
},
["8.0 Islands - Questgiver - Deshi - Knife"] = {
276486,
},
["8.0 Islands - Questgiver - Deshi - Runestone"] = {
276487,
},
["8.0 Islands - Questgiver - Deshi - Shovel"] = {
276488,
},
["8.0 Islands - Questgiver - Deshi - Torch"] = {
276489,
},
["8.0 Islands - Questgiver - Flickerwick - Volatile Cure-all"] = {
276490,
},
["8.0 Islands - Questgiver - Flickerwick - Generic Aid"] = {
276491,
},
["8.0 Islands - Questgiver - Flickerwick - Key"] = {
276492,
},
["8.0 Islands - Questgiver - Flickerwick - Pickaxe"] = {
276493,
},
["8.0 Islands - Questgiver - Flickerwick - Knife"] = {
276494,
},
["8.0 Islands - Questgiver - Flickerwick - Runestone"] = {
276495,
},
["8.0 Islands - Questgiver - Flickerwick - Shovel"] = {
276496,
},
["8.0 Islands - Questgiver - Flickerwick - Torch"] = {
276497,
},
["8.0 Islands - Questgiver - Frankie - Volatile Cure-all"] = {
276498,
},
["8.0 Islands - Questgiver - Frankie - Generic Aid"] = {
276499,
},
["8.0 Islands - Questgiver - Frankie - Key"] = {
276500,
},
["8.0 Islands - Questgiver - Frankie - Pickaxe"] = {
276501,
},
["8.0 Islands - Questgiver - Frankie - Knife"] = {
276502,
},
["8.0 Islands - Questgiver - Frankie - Runestone"] = {
276503,
},
["8.0 Islands - Questgiver - Frankie - Shovel"] = {
276504,
},
["8.0 Islands - Questgiver - Frankie - Torch"] = {
276505,
},
["8.0 Islands - Questgiver - Gimzy - Volatile Cure-all"] = {
276506,
},
["8.0 Islands - Questgiver - Gimzy - Generic Aid"] = {
276507,
},
["8.0 Islands - Questgiver - Gimzy - Key"] = {
276508,
},
["8.0 Islands - Questgiver - Gimzy - Pickaxe"] = {
276509,
},
["8.0 Islands - Questgiver - Gimzy - Knife"] = {
276510,
},
["8.0 Islands - Questgiver - Gimzy - Runestone"] = {
276511,
},
["8.0 Islands - Questgiver - Gimzy - Shovel"] = {
276512,
},
["8.0 Islands - Questgiver - Gimzy - Torch"] = {
276513,
},
["8.0 Islands - Questgiver - Gregg - Volatile Cure-all"] = {
276514,
},
["8.0 Islands - Questgiver - Gregg - Generic Aid"] = {
276515,
},
["8.0 Islands - Questgiver - Gregg - Key"] = {
276516,
},
["8.0 Islands - Questgiver - Gregg - Pickaxe"] = {
276517,
},
["8.0 Islands - Questgiver - Gregg - Knife"] = {
276518,
},
["8.0 Islands - Questgiver - Gregg - Runestone"] = {
276519,
},
["8.0 Islands - Questgiver - Gregg - Shovel"] = {
276520,
},
["8.0 Islands - Questgiver - Gregg - Torch"] = {
276521,
},
["Pre-Bridge Visual"] = {
276522,
},
["8.0 Islands - Questgiver - Grubby - Volatile Cure-all"] = {
276523,
},
["8.0 Islands - Questgiver - Grubby - Generic Aid"] = {
276524,
},
["8.0 Islands - Questgiver - Grubby - Key"] = {
276525,
},
["8.0 Islands - Questgiver - Grubby - Pickaxe"] = {
276526,
},
["8.0 Islands - Questgiver - Grubby - Knife"] = {
276527,
},
["8.0 Islands - Questgiver - Grubby - Runestone"] = {
276528,
},
["8.0 Islands - Questgiver - Grubby - Shovel"] = {
276529,
},
["8.0 Islands - Questgiver - Grubby - Torch"] = {
276530,
},
["8.0 Islands - Questgiver - Karyn - Volatile Cure-all"] = {
276531,
},
["8.0 Islands - Questgiver - Karyn - Generic Aid"] = {
276532,
},
["8.0 Islands - Questgiver - Karyn - Key"] = {
276533,
},
["8.0 Islands - Questgiver - Karyn - Pickaxe"] = {
276534,
},
["8.0 Islands - Questgiver - Karyn - Knife"] = {
276535,
},
["8.0 Islands - Questgiver - Karyn - Runestone"] = {
276536,
},
["8.0 Islands - Questgiver - Karyn - Shovel"] = {
276537,
},
["8.0 Islands - Questgiver - Karyn - Torch"] = {
276538,
},
["8.0 Islands - Questgiver - Longpaws - Volatile Cure-all"] = {
276541,
},
["8.0 Islands - Questgiver - Longpaws - Generic Aid"] = {
276542,
},
["8.0 Islands - Questgiver - Longpaws - Key"] = {
276543,
},
["8.0 Islands - Questgiver - Longpaws - Pickaxe"] = {
276544,
},
["8.0 Islands - Questgiver - Longpaws - Knife"] = {
276545,
},
["8.0 Islands - Questgiver - Longpaws - Runestone"] = {
276546,
},
["8.0 Islands - Questgiver - Longpaws - Shovel"] = {
276547,
},
["8.0 Islands - Questgiver - Longpaws - Torch"] = {
276548,
},
["8.0 Islands - Questgiver - Manape - Volatile Cure-all"] = {
276549,
},
["8.0 Islands - Questgiver - Manape - Generic Aid"] = {
276550,
},
["8.0 Islands - Questgiver - Manape - Key"] = {
276551,
},
["8.0 Islands - Questgiver - Manape - Pickaxe"] = {
276552,
},
["8.0 Islands - Questgiver - Manape - Knife"] = {
276553,
},
["8.0 Islands - Questgiver - Manape - Runestone"] = {
276554,
},
["8.0 Islands - Questgiver - Manape - Shovel"] = {
276555,
},
["8.0 Islands - Questgiver - Manape - Torch"] = {
276556,
},
["8.0 Islands - Questgiver - Nizhoni - Volatile Cure-all"] = {
276557,
},
["8.0 Islands - Questgiver - Nizhoni - Generic Aid"] = {
276558,
},
["8.0 Islands - Questgiver - Nizhoni - Key"] = {
276559,
},
["8.0 Islands - Questgiver - Nizhoni - Pickaxe"] = {
276560,
},
["8.0 Islands - Questgiver - Nizhoni - Knife"] = {
276561,
},
["8.0 Islands - Questgiver - Nizhoni - Runestone"] = {
276562,
},
["8.0 Islands - Questgiver - Nizhoni - Shovel"] = {
276563,
},
["8.0 Islands - Questgiver - Nizhoni - Torch"] = {
276564,
},
["8.0 Islands - Questgiver - Old Li - Volatile Cure-all"] = {
276565,
},
["8.0 Islands - Questgiver - Old Li - Generic Aid"] = {
276566,
},
["8.0 Islands - Questgiver - Old Li - Key"] = {
276567,
},
["8.0 Islands - Questgiver - Old Li - Pickaxe"] = {
276570,
},
["8.0 Islands - Questgiver - Old Li - Knife"] = {
276571,
},
["8.0 Islands - Questgiver - Old Li - Runestone"] = {
276572,
},
["8.0 Islands - Questgiver - Old Li - Shovel"] = {
276573,
},
["8.0 Islands - Questgiver - Old Li - Torch"] = {
276574,
},
["8.0 Islands - Questgiver - Spooner - Volatile Cure-all"] = {
276575,
},
["8.0 Islands - Questgiver - Spooner - Generic Aid"] = {
276576,
},
["8.0 Islands - Questgiver - Spooner - Key"] = {
276577,
},
["8.0 Islands - Questgiver - Spooner - Pickaxe"] = {
276578,
},
["8.0 Islands - Questgiver - Spooner - Knife"] = {
276579,
},
["8.0 Islands - Questgiver - Spooner - Runestone"] = {
276580,
},
["8.0 Islands - Questgiver - Spooner - Shovel"] = {
276581,
},
["8.0 Islands - Questgiver - Spooner - Torch"] = {
276582,
},
["8.0 Islands - Questgiver - Sylvester - Volatile Cure-all"] = {
276583,
},
["8.0 Islands - Questgiver - Sylvester - Generic Aid"] = {
276584,
},
["8.0 Islands - Questgiver - Sylvester - Key"] = {
276585,
},
["8.0 Islands - Questgiver - Sylvester - Pickaxe"] = {
276586,
},
["8.0 Islands - Questgiver - Sylvester - Knife"] = {
276587,
},
["8.0 Islands - Questgiver - Sylvester - Runestone"] = {
276588,
},
["8.0 Islands - Questgiver - Sylvester - Shovel"] = {
276589,
},
["8.0 Islands - Questgiver - Sylvester - Torch"] = {
276590,
},
["8.0 Islands - Questgiver - Taz'anga - Volatile Cure-all"] = {
276591,
},
["8.0 Islands - Questgiver - Taz'anga - Generic Aid"] = {
276592,
},
["8.0 Islands - Questgiver - Taz'anga - Key"] = {
276593,
},
["8.0 Islands - Questgiver - Taz'anga - Pickaxe"] = {
276594,
},
["8.0 Islands - Questgiver - Taz'anga - Knife"] = {
276595,
},
["8.0 Islands - Questgiver - Taz'anga - Runestone"] = {
276596,
},
["8.0 Islands - Questgiver - Taz'anga - Shovel"] = {
276597,
},
["8.0 Islands - Questgiver - Taz'anga - Torch"] = {
276598,
},
["8.0 Islands - Questgiver - Tinny - Volatile Cure-all"] = {
276599,
},
["8.0 Islands - Questgiver - Tinny - Generic Aid"] = {
276600,
},
["8.0 Islands - Questgiver - Tinny - Key"] = {
276601,
},
["8.0 Islands - Questgiver - Tinny - Pickaxe"] = {
276602,
},
["8.0 Islands - Questgiver - Tinny - Knife"] = {
276603,
},
["8.0 Islands - Questgiver - Tinny - Runestone"] = {
276604,
},
["8.0 Islands - Questgiver - Tinny - Shovel"] = {
276605,
},
["8.0 Islands - Questgiver - Tinny - Torch"] = {
276606,
},
["8.0 Islands - Questgiver - Tweets - Volatile Cure-all"] = {
276607,
},
["8.0 Islands - Questgiver - Tweets - Generic Aid"] = {
276608,
},
["8.0 Islands - Questgiver - Tweets - Key"] = {
276609,
},
["8.0 Islands - Questgiver - Tweets - Pickaxe"] = {
276610,
},
["8.0 Islands - Questgiver - Tweets - Knife"] = {
276611,
},
["8.0 Islands - Questgiver - Tweets - Runestone"] = {
276612,
},
["8.0 Islands - Questgiver - Tweets - Shovel"] = {
276613,
},
["8.0 Islands - Questgiver - Tweets - Torch"] = {
276614,
},
["8.0 Islands - Questgiver - Two-Socks - Volatile Cure-all"] = {
276615,
},
["8.0 Islands - Questgiver - Two-Socks - Generic Aid"] = {
276616,
},
["8.0 Islands - Questgiver - Two-Socks - Key"] = {
276617,
},
["8.0 Islands - Questgiver - Two-Socks - Pickaxe"] = {
276618,
},
["8.0 Islands - Questgiver - Two-Socks - Knife"] = {
276619,
},
["8.0 Islands - Questgiver - Two-Socks - Runestone"] = {
276620,
},
["8.0 Islands - Questgiver - Two-Socks - Shovel"] = {
276621,
},
["8.0 Islands - Questgiver - Two-Socks - Torch"] = {
276622,
},
["8.0 Islands - Questgiver - Valero - Volatile Cure-all"] = {
276623,
},
["8.0 Islands - Questgiver - Valero - Generic Aid"] = {
276624,
},
["8.0 Islands - Questgiver - Valero - Key"] = {
276625,
},
["8.0 Islands - Questgiver - Valero - Pickaxe"] = {
276626,
},
["8.0 Islands - Questgiver - Valero - Knife"] = {
276627,
},
["8.0 Islands - Questgiver - Valero - Runestone"] = {
276628,
},
["8.0 Islands - Questgiver - Valero - Shovel"] = {
276629,
},
["8.0 Islands - Questgiver - Valero - Torch"] = {
276630,
},
["8.0 Islands - Questgiver - Vizio - Volatile Cure-all"] = {
276631,
},
["8.0 Islands - Questgiver - Vizio - Generic Aid"] = {
276632,
},
["8.0 Islands - Questgiver - Vizio - Key"] = {
276633,
},
["8.0 Islands - Questgiver - Vizio - Pickaxe"] = {
276634,
},
["8.0 Islands - Questgiver - Vizio - Knife"] = {
276635,
},
["8.0 Islands - Questgiver - Vizio - Runestone"] = {
276636,
},
["8.0 Islands - Questgiver - Vizio - Shovel"] = {
276637,
},
["8.0 Islands - Questgiver - Vizio - Torch"] = {
276638,
},
["Alliance Intro Convo"] = {
276639,
},
["8.0 Islands - Questgiver - Yuke - Volatile Cure-all"] = {
276640,
},
["8.0 Islands - Questgiver - Yuke - Generic Aid"] = {
276641,
},
["8.0 Islands - Questgiver - Yuke - Key"] = {
276642,
},
["8.0 Islands - Questgiver - Yuke - Pickaxe"] = {
276643,
},
["8.0 Islands - Questgiver - Yuke - Knife"] = {
276644,
},
["8.0 Islands - Questgiver - Yuke - Runestone"] = {
276645,
},
["8.0 Islands - Questgiver - Yuke - Shovel"] = {
276646,
},
["8.0 Islands - Questgiver - Yuke - Torch"] = {
276647,
},
["Test Override"] = {
276649,
},
["Alliance Boss 01 Defeated Convo"] = {
276650,
},
["Alliance Boss 02 Approach Convo"] = {
276651,
},
["Alliance Boss 02 Defeated Convo"] = {
276652,
},
["Quitar residuo abisal"] = {
276654,
},
["Lazos sanguíneos"] = {
276655,
276667,
277162,
},
["Alliance Boss 03 Approach Convo"] = {
276656,
},
["Bombardeo de Stromgarde"] = {
276658,
276715,
276718,
},
["Llamamiento sangriento"] = {
276659,
},
["Alliance Boss 03 Defeated Convo"] = {
276660,
281342,
281353,
},
["Alliance Boss 04 Approach Convo"] = {
276665,
},
["Alliance Boss 04 Defeated Convo 01"] = {
276666,
},
["Sombra desatada"] = {
276672,
332668,
332936,
337789,
341590,
},
["Tiene Forzatormenta"] = {
276673,
281450,
281454,
},
["Concentrar tormenta"] = {
276674,
},
["Explota un calamar sobre mí"] = {
276678,
},
["Disipar sigilo"] = {
276679,
},
["8.0 Missions - Troop Unlock - Destroy item Creator - Alliance"] = {
276681,
},
["8.0 Missions - Troop Unlock - Destroy item Creator - Horde"] = {
276682,
},
["La guja ensangrentada de Vol'jin"] = {
276686,
},
["Purificar ciudadanos de Amparo del Ocaso"] = {
276687,
},
["Creando falla del Vacío"] = {
276689,
},
["Arrodillarse y sanar con agua"] = {
276690,
},
["Rugido que hiela la sangre"] = {
276691,
},
["Despejando dudas"] = {
276693,
},
["Límites"] = {
276697,
},
["Viaje sobre Alapresta"] = {
276700,
278321,
},
["Pa'ku ríe"] = {
276703,
},
["Puntos de control"] = {
276705,
},
["Ping Dark Iron"] = {
276708,
},
["Checkpoint"] = {
276709,
377625,
377626,
},
["Celebrar"] = {
276711,
423788,
423790,
},
["Cosmetic - Alpha State 15% With Stealth"] = {
276713,
279802,
},
["Swiftwing - Exit Vehicle"] = {
276714,
},
["No Phase"] = {
276723,
},
["Puyazo de sombra"] = {
276729,
},
["Horde Intro Convo"] = {
276730,
},
["Horde Boss 01 Approach Convo"] = {
276731,
},
["Horde Boss 01 Defeated Convo"] = {
276732,
},
["Horde Boss 02 Approach Convo"] = {
276733,
},
["Horde Boss 02 Defeated Convo"] = {
276734,
},
["Horde Boss 03 Approach Convo"] = {
276736,
},
["Horde Boss 03 Defeated Convo"] = {
276737,
},
["Horde Boss 04 Approach Convo"] = {
276738,
},
["Horde Boss 04 Defeated Convo"] = {
276739,
},
["Teletransporte al Mare Magnum"] = {
276740,
277510,
},
["Ira titánica"] = {
276749,
394329,
},
["Invocar a Alapresta"] = {
276752,
277452,
278338,
279726,
},
["Ping Self - 1. Intro"] = {
276753,
},
["Golpe al mono"] = {
276757,
},
["Golpe a monos"] = {
276758,
},
["A la libertad"] = {
276760,
},
["Tormenta de lava"] = {
276762,
276763,
276765,
376768,
376774,
408492,
408493,
408494,
408495,
408562,
408581,
408583,
408585,
422606,
422608,
},
["Vacío incontenible"] = {
276767,
306645,
1231327,
1245068,
},
["Vacío consumido"] = {
276768,
472765,
1228003,
1322634,
1322635,
},
["Demoler barrera"] = {
276769,
},
["Hablemos"] = {
276770,
},
["Merciless Launch to Player"] = {
276778,
},
["Invocar a Falstad"] = {
276782,
},
["Explosión de cavitación"] = {
276785,
},
["Invocar combatiente pirata"] = {
276786,
},
["Descarga de arcos"] = {
276791,
276794,
276795,
276825,
276829,
276833,
276834,
276836,
},
["Summon Gryphon Rider 1"] = {
276792,
},
["Por la borda"] = {
276797,
},
["Summon Gryphon Rider 2"] = {
276798,
},
["Summon Gryphon Rider 3"] = {
276800,
},
["Summon Gryphon Rider 4"] = {
276802,
},
["Búmeran rudimentario"] = {
276804,
276810,
},
["Seta esporaumbría"] = {
276805,
276814,
},
["Cardobusto"] = {
276806,
276813,
},
["Red rudimentaria"] = {
276807,
276811,
},
["Roca pesada"] = {
276808,
276812,
},
["Lanza rudimentaria"] = {
276809,
276815,
},
["Generic Ping to Self"] = {
276818,
336798,
342313,
372251,
372252,
372253,
372255,
1244495,
},
["Sin faro"] = {
276819,
287239,
},
["Swiftwing Abilities - Empty"] = {
276820,
},
["Faro"] = {
276821,
284464,
287238,
330889,
440621,
},
["Hasta la meta"] = {
276822,
},
["Kill Credit: Tap List"] = {
276823,
},
["POW-R Amp Platform Visual Passive"] = {
276828,
},
["Regreso a Boralus"] = {
276830,
278273,
},
["Montando águila"] = {
276831,
276910,
},
["Ping Lordaeron Scenario RP (Child)"] = {
276832,
},
["Paracaídas sigiloso gnómico"] = {
276835,
},
["Ejército de los malditos"] = {
276837,
317776,
1242294,
},
["Armas de plata"] = {
276840,
276846,
276852,
},
["Habilidades de Alapresta - Ir al Borrasca Carmesí"] = {
276841,
},
["Swiftwing Abilities - Return + Drops"] = {
276842,
},
["Swiftwing Abilities - Bombing Run"] = {
276844,
},
["Alliance World Quest #2 Intro Convo"] = {
276845,
},
["Horde World Quest #2 Intro Convo"] = {
276847,
},
["Alliance World Quest #2 Outro Convo"] = {
276848,
},
["Horde World Quest #2 Outro Convo"] = {
276849,
},
["Defensa de robogoblin"] = {
276851,
},
["Ping Genn and Katherine, Suggest Flynn"] = {
276856,
},
["Trillador de la cosecha"] = {
276858,
281384,
},
["Tomo de plata y cenizas"] = {
276859,
276891,
},
["Megabomba"] = {
276860,
},
["Olvido aplastante"] = {
276863,
},
["Alliance World Quest #1 Intro Convo"] = {
276864,
},
["Alliance World Quest #1 Outro Convo"] = {
276865,
},
["Horde World Quest #1 Intro Convo"] = {
276866,
},
["Horde World Quest #1 Outro Convo"] = {
276867,
},
["Alliance World Quest #3 Intro Convo"] = {
276869,
},
["Alliance World Quest #3 Outro Convo"] = {
276870,
},
["Horde World Quest #3 Intro Convo"] = {
276872,
},
["Horde World Quest #3 Outro Convo"] = {
276874,
},
["Vigor del inquisidor"] = {
276880,
277080,
},
["Add 2000 Rep"] = {
276881,
},
["Sonido impactante"] = {
276882,
},
["Add 1000 Rep"] = {
276883,
},
["Add 100 Rep"] = {
276885,
},
["Add 200 Rep"] = {
276886,
},
["Tajo violento"] = {
276887,
},
["Descarga de ámbar"] = {
276892,
304376,
313630,
313680,
},
["Invocar a Zelling"] = {
276895,
284460,
},
["Zelling está cerca"] = {
276897,
},
["Tajo eólico"] = {
276901,
304167,
385315,
385711,
385716,
385719,
},
["Emboscada alaflota"] = {
276903,
276904,
},
["Arma viviente"] = {
276905,
276912,
276922,
},
["Está bajo el agua"] = {
276916,
},
["Está en un bote"] = {
276918,
},
["Summon Swiftwing - Extra Action Button"] = {
276920,
},
["Barrera velada"] = {
276924,
},
["Bombas de insectos enormes"] = {
276928,
},
["Hacer señal a Falstad"] = {
276935,
},
["Ráfaga sanguina"] = {
276936,
276938,
276958,
},
["Ride Swiftwing - Player (Reverse Cast)"] = {
276942,
},
["Causa perdida"] = {
276943,
},
["Devorar existencia"] = {
276944,
},
["Crear cantimplora"] = {
276947,
},
["Temor"] = {
276948,
389099,
},
["No se puede ver a Halford"] = {
276949,
},
["Cancelar No se puede ver a Halford"] = {
276951,
},
["Crear cantimplora vacía"] = {
276952,
},
["Congelado por el terror"] = {
276953,
},
["Borrar cantimplora"] = {
276956,
},
["Cannon Barrage w/ Shot FX"] = {
276960,
},
["Fundido a sangre"] = {
276962,
},
["Deslizador de emergencia"] = {
276964,
276967,
},
["Confianza impetuosa"] = {
276969,
},
["Frasco místico"] = {
276970,
},
["Caldero místico"] = {
276971,
276972,
276975,
276976,
276977,
},
["Ping Self - 2. Before Shandris Leaves"] = {
276978,
},
["Ritual de desbloqueo"] = {
276980,
},
["Chest Exclusion Aura"] = {
276981,
},
["Swiftwing Abilities - Empty (Cancel)"] = {
276982,
},
["Chest Exclusion Aura Cancel"] = {
276987,
},
["Claridad"] = {
276989,
349029,
1216178,
},
["Chest Exclusion Aura Cancel and Update"] = {
276990,
},
["Patada de pie grande"] = {
276992,
},
["Hervor explosivo"] = {
276994,
277005,
277007,
277092,
277094,
},
["Indicator Aura"] = {
277002,
},
["El escenario está listo"] = {
277013,
},
["Gran maza sangrienta"] = {
277014,
},
["Devastación arcana"] = {
277017,
277020,
277022,
},
["El Lamento del Alma en Pena"] = {
277018,
},
["Habilidades de Alapresta - Ir al Lamento del Alma en Pena"] = {
277019,
},
["Swiftwing Abilities - Escort (Cancel)"] = {
277021,
},
["Boost 2.0 [Priest|Discipline] - On Atonement Heal"] = {
277024,
},
["Water Trail (Cosmetic)"] = {
277028,
},
["Boost 2.0 [All] - Pause Health Regen"] = {
277029,
},
["Cancel Chair Aura"] = {
277033,
},
["Salva salobre"] = {
277042,
},
["Mirada de corrupción"] = {
277047,
454006,
},
["See Dark Iron Dwarves Running In"] = {
277051,
},
["Ping Self - 3. Need Banshee's Wail"] = {
277052,
},
["Invocar a Halford Aterravermis"] = {
277053,
277054,
},
["Vientos abisales"] = {
277055,
381585,
},
["Invocar Hervor explosivo"] = {
277057,
277071,
},
["Cancel Ping Halford Aura"] = {
277067,
},
["No se puede ver a Halford en las cubiertas inferiores"] = {
277068,
},
["Speed Trail (Cosmetic)"] = {
277078,
277687,
},
["Cosecha"] = {
277079,
377514,
1235261,
1242654,
1244519,
},
["Ping Katherine, RP"] = {
277095,
},
["Cosmetic - Reciting a Spell"] = {
277096,
433541,
},
["Pisotón pegajoso"] = {
277109,
387481,
},
["Validar carpa acuática"] = {
277110,
},
["Suero de tormento"] = {
277111,
},
["Golpe vertebral"] = {
277114,
},
["Rot Slime Cosmetic"] = {
277117,
},
["Infección viva"] = {
277120,
277121,
277128,
277130,
277131,
277132,
277133,
277140,
},
["Ofrenda de esencia aberrante"] = {
277122,
},
["Portal: Tuercespina"] = {
277125,
},
["Portal: Fiordo Aquilonal"] = {
277126,
},
["Buceo en lo profundo"] = {
277129,
279891,
},
["Reemplazo de animación de descenso"] = {
277136,
},
["Podredumbre penetrante"] = {
277147,
277148,
},
["Informe de exploración"] = {
277149,
277151,
277152,
277153,
277154,
277157,
277158,
278587,
278589,
278591,
278607,
278610,
278612,
},
["Oscuridad susurrante"] = {
277150,
277165,
436257,
436985,
441345,
443971,
464995,
},
["Cosmetic - Corrupting the Waters"] = {
277156,
},
["Cancelar invocación de Halford"] = {
277159,
},
["Marcar partidario de Zul"] = {
277160,
284337,
},
["Niebla fétida"] = {
277167,
},
["Desmontar y teletransportarse"] = {
277168,
277172,
277174,
277184,
},
["Corrompiendo"] = {
277169,
277170,
294262,
294263,
294273,
299674,
},
["Ride Old K'zlotech (Force Cast 05)"] = {
277178,
},
["Marcar a Flynn y a Taelia, JR"] = {
277180,
},
["Insignia de Gladiador"] = {
277181,
277182,
345229,
345230,
},
["Distintivo de Gladiador"] = {
277185,
345228,
},
["Emblema de Gladiador"] = {
277187,
345231,
357596,
},
["Martillo Salvaje"] = {
277188,
},
["Escalonado"] = {
277190,
277191,
277192,
277197,
},
["Nova radiante"] = {
277195,
430218,
430224,
430226,
},
["Ping Orphan"] = {
277200,
},
["Cancelar Frasco de invisibilidad"] = {
277205,
},
["Río Culebra"] = {
277212,
},
["Abandono de Sr. Sonrisa"] = {
277213,
},
["Establecer ícono de viñeta"] = {
277217,
277222,
},
["Saeta frioarcana"] = {
277218,
},
["Living Infection Death Cosmetic"] = {
277219,
},
["Living Infection Self Damage"] = {
277220,
},
["Golpe de hechizo"] = {
277221,
},
["Muñeco propio"] = {
277226,
},
["Biolumimolestia"] = {
277227,
},
["Devorado por la corrupción"] = {
277232,
},
["Carga de salto de Orbe de sangre"] = {
277240,
},
["Escafandra resistente"] = {
277241,
279190,
},
["Parásito de G'huun"] = {
277242,
277261,
277264,
277566,
},
["Summon Pursuit 2"] = {
277243,
},
["Tell Player to Summon Pursuit"] = {
277244,
},
["Salpicadura de corrupción"] = {
277245,
},
["Nazmir Raid Blood Orb Cosmetic Visual"] = {
277246,
},
["Balas de azerita"] = {
277251,
277252,
280610,
280611,
288142,
288143,
},
["Invocar a Pike y a Taelia"] = {
277256,
277257,
277263,
},
["Explosión 1"] = {
277258,
},
["Explosión 2"] = {
277262,
},
["Explosión 3"] = {
277265,
},
["Explosión 4"] = {
277267,
},
["Quitar sufrimiento"] = {
277268,
},
["Destrucción sombría"] = {
277274,
277275,
317545,
317546,
},
["Destrucción natural"] = {
277276,
277277,
},
["Destrucción solar"] = {
277278,
277279,
},
["Destrucción arcanética"] = {
277280,
277281,
},
["Apoyarse en guadaña de jardín"] = {
277283,
},
["Explosivo improvisado"] = {
277289,
},
["Puyazo oxidado"] = {
277301,
},
["Martillo rebotador"] = {
277305,
},
["Saeta de arcanosangre"] = {
277308,
},
["Ping Undead Refugee RP (Bank)"] = {
277313,
},
["Blocker: Do Not Spawn Additional Deckhands For Me Yet"] = {
277314,
},
["Spawn Deckhand For Me"] = {
277316,
},
["Give Blocker Aura to Tap List"] = {
277330,
277928,
},
["Resplandor amarillo"] = {
277331,
},
["Ping Undead Refugee RP (Auction House)"] = {
277333,
},
["Cosmético de muerte"] = {
277337,
},
["Arrojar manzana"] = {
277339,
277938,
1284615,
},
["Perseguido por la tripulación"] = {
277341,
},
["Alivio"] = {
277343,
},
["Estallido de azerita menor"] = {
277344,
},
["Ping Undead Refugee RP (Cleft of Shadows)"] = {
277346,
},
["Veneno giratorio"] = {
277347,
},
["Examinar los libros"] = {
277348,
},
["Ping Undead Refugee RP (Valley of Spirits)"] = {
277349,
},
["Invocar a Poodad"] = {
277360,
},
["Aliento de geoarcano"] = {
277361,
},
["Ancla personal"] = {
277362,
277406,
277425,
},
["Subyugación potenciada"] = {
277365,
},
["Trap Triggered"] = {
277367,
319446,
354273,
},
["Polvo de arrastre"] = {
277372,
},
["Montar trampa - Creador demoníaco (Lanzamiento al revés)"] = {
277374,
},
["Trampa - Montar"] = {
277377,
},
["Quest Cleared"] = {
277378,
277379,
277381,
277382,
},
["Bomba de azerita"] = {
277387,
277390,
277686,
277946,
281161,
},
["Invocar a Geya'rah"] = {
277388,
277389,
},
["Choque de hechizo"] = {
277391,
},
["Flechas de vinculación lóbrega"] = {
277392,
},
["Buscando carga"] = {
277397,
277403,
277404,
277405,
},
["Summon Pursuit 1"] = {
277398,
},
["Absorber misil de azerita"] = {
277401,
278690,
278701,
},
["Absorción de misil de azerita"] = {
277408,
277410,
277411,
278740,
278741,
278745,
278749,
278750,
278762,
278763,
280430,
280451,
287807,
},
["Púas de azerita empaladoras"] = {
277414,
277417,
},
["Nota de Zenbaro"] = {
277416,
},
["Ping Wartime Cities RP (Father/Son)"] = {
277420,
},
["¡Atrapado! (Cancelar)"] = {
277421,
},
["Salva de ron volátil"] = {
277422,
277423,
277426,
},
["Toxina de cazador"] = {
277424,
277431,
},
["Anulación de seguridad"] = {
277439,
367984,
},
["Disparo de azerita"] = {
277441,
299723,
},
["Sombra de Gorak Tul"] = {
277443,
},
["Invocar trampa de conejito"] = {
277444,
},
["Rebelión"] = {
277447,
},
["Artillería de azerita"] = {
277450,
277465,
},
["¡Tiempo extra!"] = {
277451,
},
["Invocar objeto de conejito"] = {
277453,
277456,
},
["Baa'l"] = {
277461,
278060,
278061,
},
["Azote del héroe"] = {
277463,
},
["Producir aire"] = {
277467,
},
["Microgestión"] = {
277472,
},
["Machaque de carne"] = {
277475,
277477,
},
["Cercenamiento"] = {
277476,
1266946,
1274455,
1275057,
1275429,
1275539,
1276173,
1276202,
1286897,
},
["Salto vapuleador"] = {
277478,
277487,
1239651,
1239652,
},
["Ritual del rabioso"] = {
277480,
},
["Runa de aceleración"] = {
277484,
277485,
},
["Crecimiento inestable"] = {
277488,
277492,
277493,
277494,
277503,
277555,
},
["Credit - Speak to Ulfar"] = {
277489,
},
["Credit - Ulfar Defended"] = {
277490,
},
["Golpe incapacitante"] = {
277491,
},
["Vapuleando"] = {
277501,
277507,
},
["Ping Self - 4. Rescue Trapped Player"] = {
277502,
},
["Invocar a Falstad (rescate)"] = {
277504,
},
["Machaque sorpresivo"] = {
277515,
},
["Legado de Tarjasenda"] = {
277522,
},
["Tocando alas"] = {
277531,
},
["Cólera de Vig'Goth"] = {
277537,
},
["8.0 Raid - Uldir - Push Loot - Boss 02"] = {
277539,
},
["Conversation - Hammer Throw"] = {
277543,
},
["¡Enciende la mecha!"] = {
277544,
277549,
277550,
277552,
289587,
289588,
289591,
289592,
},
["Administrar remedio"] = {
277546,
},
["Conjunto: Vestimentas de los maresabios"] = {
277554,
311272,
},
["Large Add Warp In Cosmetic"] = {
277557,
},
["Agotamiento alquímico"] = {
277558,
},
["Boss Warp In Cosmetic"] = {
277559,
},
["Ping Brother Pike to move"] = {
277561,
},
["Esquife"] = {
277563,
1236952,
},
["Cosmetic - Stun Permanent (Freeze Anim - other, Do Not Face)"] = {
277565,
},
["Desgarro sanguinario"] = {
277569,
},
["Escudo de varón vrykul"] = {
277570,
449827,
},
["Chili de Haw'li"] = {
277572,
},
["Salva asesina"] = {
277577,
277579,
},
["Mezcla mental"] = {
277582,
},
["Chili ardiente"] = {
277583,
},
["Expulsión sanguina"] = {
277589,
277590,
},
["Pisotón tembloroso"] = {
277599,
277734,
295741,
295742,
365961,
},
["Desenterrando"] = {
277606,
294479,
},
["Empujar piedra rúnica"] = {
277609,
},
["Tromba de serpientes"] = {
277611,
},
["Muro de agua (solo taumaturgo)"] = {
277612,
},
["Explosión de Martillazos"] = {
277617,
},
["Kill Credit: Defend Spies"] = {
277619,
277620,
},
["Pregunta filosa"] = {
277622,
277627,
277629,
277707,
277709,
},
["Ping Brother Pike 09/10 Quest Accept RP"] = {
277624,
},
["Quemar madera"] = {
277628,
},
["Nova de arcanosangre"] = {
277633,
},
["Mordedura de cobra"] = {
277634,
277635,
277916,
},
["Prepárate para el impacto"] = {
277636,
278122,
278124,
},
["Furia infinita"] = {
277638,
278130,
278134,
413622,
413623,
},
["Oleada sísmica"] = {
277639,
278495,
278497,
278506,
358970,
425027,
},
["Gran marcador"] = {
277641,
},
["Caos aplastante"] = {
277644,
277705,
277706,
387355,
387356,
417234,
417282,
},
["Puntería firme"] = {
277651,
277957,
277959,
},
["Tentáculo del Vacío"] = {
277652,
277654,
277655,
312720,
453395,
473288,
},
["Remolino de garfas"] = {
277653,
277966,
277969,
},
["Ascuas persistentes"] = {
277656,
277700,
277703,
326430,
461145,
},
["Costas rebosantes"] = {
277658,
278077,
278095,
383222,
383223,
},
["Cancel Conversations"] = {
277662,
},
["Túnel gélido"] = {
277663,
277902,
277904,
},
["Bendición de Niuzao"] = {
277665,
278535,
},
["Resonancia ancestral"] = {
277666,
277926,
277942,
277943,
},
["Cancel Conversation"] = {
277668,
278199,
278203,
278393,
279590,
280942,
299913,
335397,
337177,
339271,
339496,
345174,
353941,
},
["Patada circular presta"] = {
277669,
278707,
278710,
},
["Ahogar el pasado"] = {
277670,
277924,
281255,
},
["Choque sináptico"] = {
277671,
277958,
277960,
},
["Summoned NPC for Ritual"] = {
277672,
},
["Incandescencia radiante"] = {
277674,
278138,
278142,
278145,
278147,
},
["Defensa prudente"] = {
277675,
278573,
278574,
278642,
},
["Ataque relámpago de salteador"] = {
277676,
277723,
277724,
277725,
},
["Void Tentacle Cosmetic Base"] = {
277677,
},
["Derecho divino"] = {
277678,
278519,
278523,
},
["Obsequio del perdón"] = {
277680,
},
["Luz eterna"] = {
277681,
1249233,
},
["Apariciones maliciosas"] = {
277682,
},
["MOTHER Trash Start"] = {
277688,
},
["Tañido de campana"] = {
277689,
281716,
},
["MOTHER Trash End"] = {
277690,
},
["Pre Faceless Devourer"] = {
277691,
},
["Pre Zul"] = {
277692,
277694,
},
["Devorador preignoto"] = {
277693,
},
["Preintroducción de jefe de disco"] = {
277696,
},
["Preintroducción - Gatos -Jefe de disco"] = {
277697,
},
["Selfies previas de jefe de disco"] = {
277698,
},
["Elemental de sangre previo"] = {
277699,
},
["Buscaluz de hierro"] = {
277704,
},
["Habilidades de Alapresta - Comenzar bombardeo"] = {
277710,
},
["Atuendo ritualístico"] = {
277712,
},
["Bota de agua"] = {
277713,
},
["Habilidades de Alapresta - Bombardeo (cancelar ambos)"] = {
277716,
},
["Ping Self - 5. Need Bombing Run"] = {
277718,
},
["Ping Self - 6. Do Default Path"] = {
277722,
},
["Lost Sailor Visual"] = {
277736,
},
["Cosmetic - Hold Tray"] = {
277738,
},
["Piedra de hogar de Ventormenta"] = {
277745,
},
["Madre - Anulación - Mostrar poder"] = {
277746,
306226,
},
["Sudario del arcanista"] = {
277748,
},
["Luz en las aguas"] = {
277749,
278064,
},
["No tan mal después de todo"] = {
277753,
},
["Tocado por el Vacío"] = {
277754,
281184,
299171,
300743,
303898,
313198,
313228,
407430,
426298,
1226720,
1264167,
1264426,
1312027,
},
["Voluntad del Atracadragones"] = {
277755,
277756,
},
["Beneficio de velocidad"] = {
277757,
},
["Kill Credit: Crimson Gale Fire"] = {
277761,
},
["Large Fire (Cosmetic)"] = {
277763,
281157,
},
["Small Fire (Cosmetic)"] = {
277766,
},
["Voluntad de G'huun"] = {
277768,
277770,
},
["Smoldering Fire (Cosmetic)"] = {
277771,
},
["Aspecto leonino"] = {
277773,
},
["Moco primordial"] = {
277775,
},
["Aspecto accipitrino"] = {
277776,
},
["Aspecto terópodo"] = {
277777,
},
["Flagelo de zarpas"] = {
277794,
},
["End Bombing Run - Go to Crimson Gale"] = {
277798,
},
["Rugido del orgullo"] = {
277799,
},
["Plaga coagulada"] = {
277808,
277809,
277810,
},
["Send Event - Shandris Runs Into Cabin"] = {
277815,
},
["Portador de G'huun"] = {
277816,
},
["Hojas salvajes"] = {
277817,
277818,
},
["Orbe ártico"] = {
277824,
277825,
},
["Dagas escarchadas"] = {
277829,
277862,
},
["Antídoto"] = {
277863,
},
["Key"] = {
277864,
334269,
367715,
},
["Cuchillo"] = {
277866,
279413,
282785,
},
["Veneno gélido"] = {
277870,
388304,
},
["Valero"] = {
277873,
},
["Brunold"] = {
277874,
},
["Aerin"] = {
277875,
},
["Cucharotas"] = {
277876,
},
["Royston"] = {
277877,
},
["Tinny"] = {
277878,
},
["Pía"] = {
277879,
},
["Gimzy"] = {
277880,
},
["Frankie"] = {
277881,
},
["TwoSocks"] = {
277882,
},
["Karyn"] = {
277883,
},
["Barbamugre"] = {
277885,
},
["Sylvester"] = {
277886,
},
["Deshi"] = {
277887,
},
["Mechaturba"] = {
277888,
},
["Birlo"] = {
277889,
},
["Vizio"] = {
277890,
},
["Gregg"] = {
277891,
},
["Viejo Li"] = {
277892,
},
["Yuke"] = {
277893,
},
["Lontagarra"] = {
277894,
},
["Nizhoni"] = {
277895,
},
["Taz'anga"] = {
277896,
},
["Manape"] = {
277897,
},
["Arwan"] = {
277898,
},
["Más probabilidad de golpe crítico con ataques automáticos"] = {
277903,
},
["Don de la indulgencia"] = {
277906,
},
["Zona de cadenas"] = {
277908,
277919,
},
["Invocar máquina de asedio"] = {
277910,
279618,
303496,
},
["Rajadura torrencial"] = {
277917,
},
["Carry Azerite Chuck"] = {
277918,
},
["War Supply Chest Looted Credit"] = {
277923,
},
["Tornado de shurikens"] = {
277925,
1264764,
},
["Blocker: Do Not Spawn Additional Vampires For Me Yet"] = {
277927,
},
["8.0 Stormsong - Aura [DNT] - 00 - (MDE)"] = {
277929,
},
["Fettered Sea Jelly"] = {
277930,
},
["Tazón de sopa de tortuga"] = {
277931,
},
["8.0 Stormsong - Aura [DNT] - 03 - (MDE)"] = {
277932,
},
["8.0 Carry Two Rag Dolls"] = {
277933,
},
["Sabertron Activate"] = {
277934,
},
["8.0 Stormsong - AOE Effect [DNT] - 01- (MDE)"] = {
277935,
},
["Soap Bubbles"] = {
277936,
},
["8.0 Stormsong - AOE Effect [DNT] - 03- (MDE)"] = {
277937,
},
["Muñecas harapientas"] = {
277940,
},
["8.0 Carry Crab Trap"] = {
277941,
},
["Corazón de vendaval"] = {
277945,
},
["14. º aniversario de WoW"] = {
277952,
},
["Conjunto de armadura de juguete"] = {
277955,
277956,
},
["Sosteniendo un arpón"] = {
277962,
},
["Carga insoportable"] = {
277971,
},
["Saeta de fango"] = {
277974,
},
["Salva de saetas de fango"] = {
277975,
},
["Ráfaga viral"] = {
277977,
},
["Disc Boss Achievement Tester"] = {
277978,
277979,
277988,
},
["Maldición venenosa"] = {
277981,
},
["Cosmetic - Blood Channel (Breakable)"] = {
277983,
},
["Invocar la caja enigmática de logro de Yogg-Saron"] = {
277987,
},
["Dagas envenenadas"] = {
277989,
277990,
},
["Abanico venenoso"] = {
277991,
},
["Invocar a san'layn"] = {
277993,
},
["Rajadura nociva"] = {
277996,
289650,
323623,
343353,
},
["Sobrecarga de poder"] = {
277997,
278008,
302197,
302201,
302204,
389179,
},
["Activar la caja de acertijo de Yogg-Saron"] = {
278000,
278001,
},
["Otorgar logro de Devorador fétido"] = {
278002,
},
["Fetid Devourer Achievement Checker"] = {
278003,
},
["Perseguido por los san'layn"] = {
278004,
},
["Send Event: Galeheart Arrives"] = {
278005,
},
["Escena de jugador oculto"] = {
278009,
291516,
},
["Light on the Waters, ping RP"] = {
278011,
},
["Cosmetic - Combat Dummy Pirate Hat"] = {
278013,
},
["Cancel Aura: Hide Player Scene"] = {
278015,
},
["Cancelar atuendo ritualístico"] = {
278016,
},
["Servobrazo con cables vivientes"] = {
278017,
278018,
},
["Override Display Power"] = {
278021,
279748,
279749,
},
["Quitar casco"] = {
278025,
},
["Misión de rastreo de bandera"] = {
278028,
298959,
299135,
300760,
302637,
302967,
302968,
302969,
302970,
346867,
},
["Rune 01 Activated"] = {
278030,
},
["Rune 02 Activated"] = {
278031,
},
["Cosmetic - Raider Dummy Pirate Hat"] = {
278032,
},
["Rune 03 Activated"] = {
278033,
},
["Rune 04 Activated"] = {
278034,
},
["8.0 Carry Cannonball New Anim"] = {
278036,
},
["Bote a Límite del Destino"] = {
278041,
},
["Repulsión de Magni"] = {
278042,
435178,
},
["Credit - Effigy Placed"] = {
278043,
},
["Llegada de los Lazoluz"] = {
278046,
},
["Death Catch-All"] = {
278050,
278051,
},
["Molde de sangre"] = {
278053,
},
["Conjunto de acciones"] = {
278054,
},
["Orbe de modelasangre cargado"] = {
278055,
},
["Explosión de sangre volátil"] = {
278057,
451292,
},
["Botas cohete"] = {
278058,
278069,
291588,
292586,
456028,
457424,
},
["Ímpetu titánico"] = {
278067,
},
["Sobrecarga titánica"] = {
278070,
382822,
},
["Dreven Personal Phase"] = {
278071,
},
["Mordedura eléctrica"] = {
278072,
1290797,
1308838,
},
["Rune 01 State Toggle"] = {
278073,
},
["Compartir el peso"] = {
278075,
},
["Inoculación de anticuerpos mutantes"] = {
278081,
},
["Rune 02 State Toggle"] = {
278083,
},
["Rune 03 State Toggle"] = {
278084,
},
["Rune 04 State Toggle"] = {
278085,
},
["Anticuerpos mutantes"] = {
278086,
278102,
},
["Anticuerpo mutante"] = {
278088,
},
["TEST - Always Clear Sky - Debug Mode"] = {
278091,
},
["Contragolpe rúnico"] = {
278094,
402884,
},
["Credit - Activated First Rune"] = {
278097,
},
["Credit - Puzzle Failed Lots"] = {
278098,
},
["TEST - Always Storm Sky - Debug Mode"] = {
278099,
},
["Val'kyr"] = {
278107,
},
["Destreza crítica"] = {
278108,
278109,
},
["Infección putrefacta"] = {
278110,
},
["Jeringa de la dolencia natosangre"] = {
278112,
},
["Quitar val'kyr"] = {
278114,
},
["Aprender val'kyr"] = {
278116,
},
["Cámara del Corazón sombría"] = {
278129,
283760,
},
["Sable de aceromenta"] = {
278131,
278132,
278133,
},
["Golpe de Martillo de tormenta"] = {
278137,
278189,
278191,
},
["Pico afilado"] = {
278139,
},
["Corpúsculo frenético"] = {
278140,
},
["Ancla personal - Polvo de arrastre"] = {
278141,
},
["Frenesí frenético"] = {
278144,
1243807,
1243995,
1243996,
1244004,
1244023,
1244079,
1278969,
},
["Golpe frenético"] = {
278148,
},
["Pezuña pesada"] = {
278149,
},
["Regresión sistemática"] = {
278152,
},
["Sectores del Vacío"] = {
278153,
},
["Poder persistente"] = {
278154,
345905,
},
["Poder persistente de Xalzaix"] = {
278155,
},
["Poder desencadenado"] = {
278156,
296894,
302465,
349918,
},
["Mirada de Xalzaix"] = {
278158,
279924,
293822,
},
["Velo de Xalzaix"] = {
278159,
},
["Tentáculo de G'huun desterrado"] = {
278161,
278163,
279667,
},
["Search Area Credit"] = {
278162,
},
["Bote de Límite del Destino"] = {
278165,
},
["Pelaje espinoso"] = {
278173,
278174,
},
["Zarpa de zarzas"] = {
278175,
},
["Vides envolventes"] = {
278180,
278181,
358170,
358171,
},
["Obsequio de la naturaleza"] = {
278182,
1263879,
1264376,
},
["Llamando a... Zeb'ahari."] = {
278187,
},
["Llamando a... Regreso a Atal'Gral."] = {
278197,
},
["Aliento terráneo"] = {
278198,
285200,
285231,
},
["Esfera de zarzas"] = {
278200,
278202,
},
["Mirada desintegradora"] = {
278201,
278764,
},
["Protección de los San'layn"] = {
278208,
},
["Vuelo san'layn"] = {
278211,
},
["Golpe pesado"] = {
278213,
429108,
429180,
429576,
},
["Riendas"] = {
278216,
285621,
286334,
},
["Plomo"] = {
278217,
},
["Llamado del Vacío"] = {
278218,
307376,
},
["Trance del Vacío"] = {
278220,
},
["Check Bobber"] = {
278221,
},
["Espinas de corteza"] = {
278227,
},
["Furia del señor del bosque"] = {
278231,
},
["La manzana mordida"] = {
278234,
},
["Ping Self - 7. Need Crimson Gale"] = {
278240,
},
["Cabra muerta"] = {
278241,
},
["Piedra de hogar de Gran Padre Invierno"] = {
278244,
},
["El Borrasca Carmesí"] = {
278245,
},
["Alliance Boss 04 Defeated Convo 02"] = {
278247,
},
["Tempestad hojafaca"] = {
278248,
278249,
},
["Event - Taelia Arrives"] = {
278250,
},
["Tempestad aviar"] = {
278251,
},
["Bendición de la Luz Eterna"] = {
278254,
},
["Ping Self - 8. Boss Is Dead"] = {
278256,
},
["Jinete muerto"] = {
278259,
},
["Vibromejora"] = {
278260,
},
["Dummy Will of the Corruptor Expires"] = {
278262,
},
["Despawn Clones"] = {
278263,
283981,
},
["Dead Pig to Villager - Cosmetic Explosion"] = {
278266,
},
["Sabiduría del señor del bosque"] = {
278267,
},
["Fire Dissolve In"] = {
278268,
},
["Avión de Pía"] = {
278269,
},
["Civilian Jump into Water"] = {
278270,
},
["Civilian Gets Eaten by Shark"] = {
278274,
},
["Teleport to the Wind's Redemption (Fly In)"] = {
278277,
},
["Elegir a Bwonsamdi"] = {
278278,
},
["Elegir a Krag'wa"] = {
278282,
},
["Teletransportar a los jugadores fuera del calabozo"] = {
278283,
470968,
470969,
1217414,
1258907,
},
["Bendición de eternidad"] = {
278285,
},
["Fuerza de Kraulok"] = {
278287,
278288,
},
["Invocaciones abisales"] = {
278289,
278294,
457438,
},
["Cascorveza"] = {
278290,
},
["Walk Replacement"] = {
278291,
},
["Maíz podrido"] = {
278292,
},
["Invocar mensajero terráneo"] = {
278293,
278315,
},
["Teleport Horde Players Out of Dungeon"] = {
278298,
},
["Papa podrida"] = {
278299,
},
["Manzana podrida"] = {
278300,
312264,
312310,
313135,
317252,
},
["Calabaza podrida"] = {
278301,
},
["Naranja podrida"] = {
278302,
},
["Melón podrido"] = {
278304,
},
["Ajo podrido"] = {
278305,
},
["Nabo podrido"] = {
278306,
},
["Calabacín podrido"] = {
278307,
},
["Plátano podrido"] = {
278308,
},
["Mordedura tumularia"] = {
278316,
},
["Estela de fatalidad"] = {
278317,
},
["Grito de capitán goblin"] = {
278319,
},
["Cubierto con monos"] = {
278320,
},
["Tajo potente"] = {
278322,
400439,
},
["Lanza de caza"] = {
278323,
},
["Empuje del Vacío"] = {
278332,
312712,
},
["Himno estresante"] = {
278343,
},
["[DNT] Jen's Flavor Spell"] = {
278344,
278345,
278346,
278347,
278349,
278351,
278353,
278354,
278355,
278357,
278686,
278687,
278688,
278689,
278691,
278692,
278693,
278694,
278695,
278696,
},
["Odio por la sangre"] = {
278356,
278359,
},
["Furia rebosante"] = {
278364,
},
["Antorcha empapada en brea"] = {
278367,
},
["Luz tenue"] = {
278369,
401503,
},
["Negro como el azabache"] = {
278373,
},
["Reafilado"] = {
278376,
},
["Crueldad aumentada"] = {
278377,
278831,
},
["Intensidad oscura"] = {
278378,
278379,
},
["Tempestad del marenato"] = {
278381,
278382,
},
["Tempestad creciente"] = {
278383,
470183,
1242203,
},
["Llamado del vendaval"] = {
278385,
},
["Instintos desalmados"] = {
278388,
278389,
},
["Llamando a... Xibala."] = {
278391,
},
["Llamando a... Puerto de Zuldazar."] = {
278395,
},
["Cercenar arteria"] = {
278396,
},
["Warlock - Demonology - Shadow Dissolve In FX"] = {
278398,
},
["Teletransporte de trituradora al comienzo"] = {
278399,
},
["Viento impetuoso"] = {
278400,
278403,
410873,
410997,
},
["Teleport to the Great Sea (Backup)"] = {
278404,
},
["Ping Luci to Move"] = {
278405,
},
["Expulsión vengativa"] = {
278406,
},
["Weather - Heavy Rain (Unique)"] = {
278408,
},
["Flagelo evasivo"] = {
278409,
},
["Saloma discordante"] = {
278410,
278412,
},
["Detector de azerita improvisado"] = {
278411,
},
["Buscapeces de monalita"] = {
278413,
},
["Lino de pulverización marina con ganchos"] = {
278414,
},
["Espuelas de plata de tormenta"] = {
278415,
},
["Pico de minero magnético"] = {
278416,
},
["Piedra de afilar de platino"] = {
278417,
},
["Vara de desencantamiento"] = {
278418,
},
["Lente caleidoscópico"] = {
278419,
},
["Poción de rastreo de hierbas"] = {
278420,
},
["Ofrenda funeraria mal colocada"] = {
278421,
},
["Tintero con tinta carmesí"] = {
278422,
},
["Cuerno de llamada ámbar"] = {
278423,
},
["Ping Luci and Cleardawn"] = {
278424,
},
["Recoger matainsectos"] = {
278425,
},
["Ping Luci for Cleanup"] = {
278426,
},
["Notas del alquimista"] = {
278428,
},
["Parasitario"] = {
278431,
},
["Vacío infinito"] = {
278442,
278473,
278477,
},
["Elegir a Kimbul"] = {
278446,
278797,
},
["Elegir a Akunda"] = {
278447,
278471,
},
["Lightning FX"] = {
278455,
},
["Canalización de resguardo"] = {
278457,
},
["Invocar burbujas"] = {
278459,
278460,
},
["Cancelar juego"] = {
278472,
},
["Reconstrucción de efigie"] = {
278474,
278476,
278602,
},
["Arma de runa eterna"] = {
278479,
278534,
278543,
},
["Escarcha asesina"] = {
278480,
278603,
},
["Heridas ulcerosas"] = {
278482,
},
["Peaje"] = {
278483,
},
["Huesos del condenado"] = {
278484,
279502,
279503,
},
["Última sorpresa"] = {
278489,
279606,
},
["Portal Effect: Stormwind"] = {
278492,
},
["Hojas sedientas"] = {
278493,
278729,
278736,
},
["Portal Effect: Orgrimmar"] = {
278496,
},
["Cosmetic - Sit (WASit01) - Kmart"] = {
278498,
},
["Deslizador tormentoso"] = {
278499,
},
["Ojos de ira"] = {
278500,
279442,
},
["Ciclo de vinculación"] = {
278502,
278766,
278769,
389718,
},
["Metralla lunar"] = {
278507,
279641,
415169,
},
["Manos de cirujano"] = {
278508,
},
["Laceraciones sangrantes"] = {
278509,
279468,
279471,
},
["Regeneración cruenta"] = {
278510,
279536,
279537,
},
["Cólera del guardián"] = {
278511,
279540,
279541,
},
["Salmón de medianoche"] = {
278512,
278517,
},
["Gangrena"] = {
278514,
},
["Malaria"] = {
278516,
},
["Recoger Kaja'Cola"] = {
278518,
},
["Trofeo más preciado: Invocar anzuelo"] = {
278520,
},
["Trofeo más preciado: Invocar sedal"] = {
278521,
},
["Kaja'Cola reforzada"] = {
278524,
},
["Arroja Kaja'Cola reforzada"] = {
278525,
278526,
},
["Alfa de la manada"] = {
278528,
},
["Recarga rápida"] = {
278530,
431156,
},
["Supervivencia en la jungla"] = {
278532,
279589,
},
["Frente a frente"] = {
278533,
279591,
279593,
},
["Chispa galvanizada"] = {
278536,
279080,
279081,
},
["Eco explosivo"] = {
278537,
},
["Incineración duplicada"] = {
278538,
279084,
},
["Mente ígnea"] = {
278539,
279715,
383499,
383501,
},
["El Bar de Arena"] = {
278545,
},
["Carrying War Trike Battery"] = {
278547,
},
["Fetiche de alma"] = {
278551,
278556,
278561,
278563,
278567,
},
["Piedra de hogar del Jinete decapitado"] = {
278559,
},
["Entrenamiento de Niuzao"] = {
278569,
278767,
383714,
383733,
},
["Forúnculos y llagas"] = {
278570,
},
["Pies esquivos"] = {
278571,
279605,
387046,
387047,
},
["Brazos débiles"] = {
278572,
},
["Botas de acero"] = {
278575,
},
["Espíritus animados"] = {
278576,
279603,
388551,
388555,
},
["Sobornar con dulces"] = {
278578,
},
["Placaje deslizante"] = {
278579,
278621,
278644,
},
["Golpes meridionales"] = {
278580,
391330,
},
["Tooltip Test"] = {
278588,
},
["Anclaje submarino"] = {
278592,
278601,
278604,
},
["Gracia del justicar"] = {
278593,
278784,
278785,
},
["Alba incipiente"] = {
278594,
279406,
387879,
1253363,
1253364,
1253370,
},
["Escudo planeador"] = {
278605,
278951,
278954,
378457,
},
["Ping Treasure Chest"] = {
278606,
},
["Transformar - Forma de oso de Druida - Elfo de la noche"] = {
278608,
},
["Vanguardia inspiradora"] = {
278609,
279387,
279397,
393019,
393020,
393022,
},
["Cosmetic - Stand and Drink Breakable (Meat)"] = {
278613,
},
["Personal Clone Desummon"] = {
278616,
280853,
},
["Inquisidor incansable"] = {
278617,
279201,
279204,
337297,
337315,
383388,
383389,
},
["Cosmetic - Eat Loop, Breakable"] = {
278620,
},
["[DNT] AOE Force Cast"] = {
278623,
278624,
278625,
278626,
278627,
278630,
278631,
278632,
278633,
278634,
278635,
278636,
278638,
278639,
321167,
},
["Homilía despectiva"] = {
278629,
278904,
313267,
},
["Luminiscencia duradera"] = {
278643,
279245,
390685,
},
["Mensaje de alivio"] = {
278645,
},
["Taloc - Anulación - Mostrar poder"] = {
278647,
},
["Favor de Jani"] = {
278650,
288579,
288614,
},
["Llama sagrada"] = {
278655,
279434,
444548,
451604,
451605,
451606,
},
["Fénix espectral"] = {
278656,
},
["Tarjeta roja"] = {
278660,
278669,
278673,
},
["Coro demencial"] = {
278661,
279572,
},
["Sofocación camuflada"] = {
278666,
279703,
385478,
394664,
},
["Embate plumífero"] = {
278672,
278679,
331047,
331048,
},
["Dar un puñetazo a Carentan"] = {
278674,
},
["Paraíso perdido"] = {
278675,
278962,
},
["As bajo la manga"] = {
278676,
279712,
279714,
381828,
394120,
1257886,
},
["Grogui regurgitante"] = {
278678,
},
["La primera danza"] = {
278681,
278981,
382505,
470677,
470678,
},
["Presión de mar profundo"] = {
278682,
},
["Armonía natural"] = {
278697,
279027,
281823,
443442,
},
["Fortaleza profana"] = {
278698,
},
["Lanzamiento de grog"] = {
278699,
278702,
278706,
},
["Zandalar Arena VO Cooldown Aura"] = {
278700,
},
["Embate saltarín"] = {
278703,
278705,
1257840,
1257841,
},
["Oleada abisal"] = {
278704,
440615,
440617,
455978,
456052,
470587,
1227704,
1227710,
1227713,
},
["Temblores resonadores"] = {
278709,
279522,
279523,
279553,
279556,
},
["Llamado de Wa'mundi"] = {
278712,
},
["Constitución aberrante"] = {
278714,
},
["Espíritus benéficos"] = {
278715,
279504,
279505,
288384,
462383,
462384,
},
["Energización rápida"] = {
278716,
},
["Yugo cruento"] = {
278717,
278724,
278742,
278746,
},
["Punto de presión (pasivo)"] = {
278718,
},
["Inicio repentino"] = {
278721,
1260209,
},
["Logro fallido"] = {
278726,
1306394,
},
["Llamado perturbador"] = {
278727,
279650,
},
["Anular Matainsectos"] = {
278728,
},
["Hacer una ofrenda"] = {
278730,
},
["Eco sónico"] = {
278731,
},
["Meteoro demoníaco"] = {
278737,
387396,
},
["Conocimiento prohibido"] = {
278738,
279665,
279666,
300053,
300055,
324113,
324114,
355811,
356029,
359015,
371352,
371356,
371357,
371358,
389840,
389842,
394766,
1242158,
1242223,
1244516,
1256565,
1256566,
},
["Anular Bomba de harina"] = {
278739,
},
["Coro de sirenas"] = {
278743,
278744,
},
["Estragos desoladores"] = {
278747,
278931,
387569,
387570,
},
["Infierno caótico"] = {
278748,
279672,
279673,
1244788,
1244860,
},
["Señor de la guerra"] = {
278752,
279202,
279203,
},
["Desespero desgarrador"] = {
278755,
},
["Corazón de Azeroth potenciado"] = {
278756,
},
["Ira hirviente"] = {
278757,
278840,
278841,
},
["Aluvión temerario"] = {
278758,
279632,
283810,
293104,
293105,
1279954,
1279955,
},
["Anular Feromonas de abejas"] = {
278759,
},
["Represalia despiadada"] = {
278760,
278991,
278999,
},
["Fortaleza férrea"] = {
278765,
279141,
279142,
},
["Ping Nigel to Appear"] = {
278768,
},
["Zandalar Arena Reaction Trigger - Low Health"] = {
278770,
},
["Zandalar Arena Reaction Trigger"] = {
278771,
},
["Devastar plasma"] = {
278772,
278773,
},
["Arena Reaction Trigger - Low Health"] = {
278775,
},
["Arena Reaction Trigger"] = {
278776,
},
["Presencia horripilante"] = {
278777,
},
["Examinar el coral"] = {
278778,
},
["Beber un gran sorbo"] = {
278779,
},
["Dispositivo giratorio gnómico"] = {
278780,
279275,
},
["Sangre borboteante"] = {
278781,
278783,
278787,
},
["Recoger Feromonas de abejas"] = {
278782,
},
["Recoger dinamita"] = {
278791,
},
["Matar espina de alma"] = {
278792,
},
["Cancelar todos los hechizos de las escenas de Azeroth"] = {
278793,
},
["Looted Treasure"] = {
278794,
},
["Ping Amaki Trolls"] = {
278798,
},
["Orden del rey liquen"] = {
278799,
278802,
278805,
},
["Activar proyector"] = {
278800,
278801,
403791,
403815,
403819,
403821,
403823,
403824,
},
["Raya de Mare Magnum"] = {
278803,
},
["Sagacidad del León"] = {
278806,
},
["Agua envenenada"] = {
278811,
},
["Gracia del León"] = {
278812,
278815,
},
["Charco paralizante"] = {
278816,
},
["Fuerza del León"] = {
278819,
391972,
},
["Red pesada"] = {
278822,
},
["Espiral de colmenilla"] = {
278825,
},
["Abrecaminos de Battle for Azeroth"] = {
278833,
281576,
},
["Agonía de hongos está hambrienta"] = {
278837,
278847,
},
["Erupción sanguina"] = {
278848,
278850,
278853,
278857,
278861,
},
["Portal: Ventormenta, muelles"] = {
278851,
},
["Firma de libro"] = {
278858,
},
["Escalofrío de las runas"] = {
278859,
278862,
},
["Reacción de mareasangre"] = {
278863,
},
["Turbocargado"] = {
278864,
278865,
1220413,
1220871,
},
["Corte y escupitajo"] = {
278866,
},
["Bote"] = {
278867,
279481,
},
["Pilón de utilidad a cuerda"] = {
278869,
},
["On the Eve - Kill Credit"] = {
278870,
},
["Arrojar vaso tiki"] = {
278872,
278879,
},
["Velo espectral"] = {
278873,
},
["Antenas conductivas"] = {
278874,
278875,
},
["Tentáculo venenoso"] = {
278876,
278877,
},
["Rocío resonante"] = {
278878,
},
["Pétalo espinoso"] = {
278880,
278883,
},
["Hemorragia violenta"] = {
278881,
278884,
278886,
278890,
278893,
},
["Anular Cubeta para leche"] = {
278892,
},
["Trampa herbácea - Aguijón de sirena - Alianza"] = {
278896,
},
["Borrasca embotellada"] = {
278897,
278898,
},
["Invocar Insectos sangrientos"] = {
278899,
},
["Trampa herbácea - Aguijón de sirena - Horda"] = {
278900,
},
["Abdomen de alebrilla"] = {
278903,
},
["Bioluminiscente"] = {
278905,
291111,
291113,
291115,
291118,
291120,
441340,
},
["Escama de Rompepiedras"] = {
278907,
},
["Remates certeros"] = {
278908,
278930,
},
["Diente finamente aserrado"] = {
278909,
278911,
},
["Arqueología de Battle for Azeroth"] = {
278912,
},
["Arrojar pez globo brillante"] = {
278913,
291110,
291112,
291114,
291117,
291119,
},
["Prisión de runas fantasmal"] = {
278914,
},
["Fetiche de cráneo lúgubre"] = {
278915,
},
["Piedra de hogar de Heyman"] = {
278916,
278949,
},
["Polvo resplandeciente"] = {
278917,
},
["Hueva gelatinosa"] = {
278918,
},
["Send Pike Event"] = {
278921,
},
["Ofrecer Azotatrols"] = {
278922,
},
["Ofrecer Puñetazo de las grutas"] = {
278923,
},
["Ofrecer Bwonzombi"] = {
278924,
},
["Ofrecer gin de Zul"] = {
278925,
},
["Abucheos de la tribuna de la Arena de Kul Tiras (solo sonido)"] = {
278926,
},
["Desarmando"] = {
278927,
285763,
374590,
1248851,
1255147,
},
["Ofrecer mojo'ito"] = {
278928,
},
["Ofrecer jugo de Jani"] = {
278929,
},
["Ofrecer mula amani"] = {
278932,
},
["Oleada explosiva"] = {
278933,
278934,
},
["Vítores de la tribuna de la Arena de Kul Tiras (solo sonido)"] = {
278937,
305253,
},
["Ilusión maliciosa"] = {
278938,
278995,
},
["Champiñón estático"] = {
278939,
},
["Flagelo pesado"] = {
278947,
},
["Zarpas precipitantes"] = {
278948,
278950,
},
["Erradicado"] = {
278959,
},
["Mente descompuesta"] = {
278961,
},
["Lightning Dissolve Out"] = {
278965,
},
["Pegaso ardiente"] = {
278966,
},
["Carga alada"] = {
278967,
},
["Desaparición de Jaina"] = {
278970,
278983,
278984,
},
["Presencia abrumadora"] = {
278972,
278974,
},
["No te caigas"] = {
278975,
},
["Rayo de tormenta"] = {
278977,
278978,
},
["Medusa navegante"] = {
278979,
},
["Soplar el cuerno"] = {
278987,
280120,
},
["Ira sanguinolenta"] = {
278990,
},
["Seguidora: Shandris Plumaluna"] = {
278996,
},
["Ataque al corazón"] = {
279007,
341966,
382803,
},
["Destrozo de esencia"] = {
279013,
},
["Choque cardíaco"] = {
279014,
279015,
279016,
},
["Fango ardiente"] = {
279017,
1301198,
},
["Teleport + Abandon"] = {
279018,
},
["Primer fragmento encontrado"] = {
279021,
},
["Segundo fragmento encontrado"] = {
279022,
},
["Tercer fragmento encontrado"] = {
279023,
},
["Cuarto fragmento encontrado"] = {
279024,
},
["Invocar hechicera"] = {
279025,
280244,
280273,
280275,
},
["Armonía natural: Fuego"] = {
279028,
},
["Armonía natural: Escarcha"] = {
279029,
},
["Torrente de combustible"] = {
279031,
279032,
292902,
},
["Armonía natural: Naturaleza"] = {
279033,
},
["Bandera de Canoa de Zem'lan"] = {
279038,
},
["¡Cohetes G6!"] = {
279040,
279041,
},
["Drones de reparación de élite L3"] = {
279044,
},
["Bote de misión de mundo (vacío)"] = {
279046,
},
["Arena Low Health Dying Trigger"] = {
279047,
},
["Rodeado por la oscuridad"] = {
279048,
},
["Invocar Papagayo de montar"] = {
279049,
300175,
},
["Ship Enters Dungeon 2"] = {
279050,
},
["Quitar frasco de invisibilidad"] = {
279053,
},
["Descarga de petróleo"] = {
279055,
279064,
279068,
},
["Armamento místico animado"] = {
279057,
279059,
},
["Visión maldita"] = {
279058,
},
["Azote con jarra"] = {
279060,
303467,
305027,
},
["Barril de práctica gnoll"] = {
279063,
},
["Galleta de mascota fantasmal"] = {
279065,
},
["Weary Spirit Binding Return"] = {
279066,
},
["Acelerar el tiempo"] = {
279067,
},
["Al ritmo de la música"] = {
279069,
279074,
279075,
281789,
291109,
291116,
},
["Invocar tótem festivo"] = {
279072,
},
["Medusa disco"] = {
279073,
},
["Pozo ígneo de Akunda"] = {
279076,
},
["Fuego encendido por Akunda"] = {
279077,
},
["Blandido purificador"] = {
279078,
},
["Calavera del viajero"] = {
279083,
281781,
281782,
281783,
281784,
281785,
281787,
281788,
},
["En el Zócalo"] = {
279085,
},
["Loa atrapada"] = {
279086,
},
["Bancal de los Artesanos"] = {
279088,
},
["Comienzo del fin"] = {
279089,
},
["Combustión de alimañas"] = {
279092,
},
["Es Alianza"] = {
279099,
},
["Arrojar dispositivo explosivo"] = {
279100,
},
["Mostrar a Vorrik en cueva"] = {
279102,
},
["Rescatar pterrordáctilo"] = {
279103,
},
["Romper el sigilo"] = {
279104,
},
["Cancel/Start Conversation"] = {
279108,
},
["Despawn (with Delay)"] = {
279109,
},
["Invocar Marinero de cubierta"] = {
279111,
287763,
},
["End Conversation"] = {
279115,
279117,
},
["Montar Elekk"] = {
279119,
},
["Invocar dispositivo explosivo"] = {
279120,
},
["Dispositivo explosivo"] = {
279121,
},
["Aura de caja celeste"] = {
279122,
},
["Phasing"] = {
279123,
279124,
279125,
279126,
279127,
279128,
},
["Comerraíces"] = {
279129,
},
["Montar submarino"] = {
279130,
279131,
},
["Pulverizador grasiento"] = {
279137,
402237,
},
["Bramido feroz"] = {
279139,
279144,
},
["Invocar suministros"] = {
279143,
},
["Invocar elekk de guerra"] = {
279148,
},
["Deadliest Cache: Desummon Vehicle"] = {
279149,
},
["Poción de batalla de intelecto"] = {
279151,
279162,
279163,
279164,
},
["Poción de batalla de agilidad"] = {
279152,
279159,
279160,
279161,
},
["Poción de batalla de fuerza"] = {
279153,
279168,
279169,
279170,
},
["Poción de batalla de aguante"] = {
279154,
279165,
279166,
279167,
},
["Crustájeo comiendo"] = {
279156,
},
["Escondite de Heyman"] = {
279158,
},
["Brutus"] = {
279171,
},
["Contacto sangriento"] = {
279172,
279193,
279194,
},
["Rociador de loción"] = {
279173,
},
["Asedio de Boralus"] = {
279174,
},
["Invocar cajón de hierro"] = {
279175,
279176,
},
["¡Bola!"] = {
279177,
},
["Reposo de los Reyes"] = {
279178,
},
["Canalización de corrupción"] = {
279189,
},
["Pasado sepultado"] = {
279198,
},
["Golpe con llave"] = {
279199,
},
["Anguila abisal"] = {
279205,
},
["Abejorro brisamarina"] = {
279206,
},
["Halcón de Corlain"] = {
279207,
},
["Cochinillo de Drustvar"] = {
279208,
},
["Cola de algodón demente"] = {
279209,
},
["Arácnido dentebilis"] = {
279210,
},
["Papagayo alamagna"] = {
279211,
},
["Perro de pradera mecánico"] = {
279212,
},
["Cachorro de mimbre"] = {
279213,
},
["Cuernoatroz diminuto"] = {
279214,
},
["Muerdespinillas zandalari"] = {
279215,
},
["Larva tragasangre"] = {
279216,
},
["Tragg el Curioso"] = {
279217,
},
["Pequeño Ben'fon"] = {
279218,
},
["Cachorro ranishu"] = {
279219,
},
["Cría de Jani"] = {
279220,
},
["Sapo de pantano"] = {
279221,
},
["Aojador maldito"] = {
279224,
372390,
},
["Cría de saurolisco"] = {
279225,
},
["Aleteador azul"] = {
279226,
},
["Punzador de agua fresca"] = {
279227,
},
["Rana carmesí"] = {
279228,
},
["Taberna de Torga"] = {
279229,
},
["Cangrejo ermitaño con percebes"] = {
279230,
},
["Avispa aguijarénica"] = {
279231,
},
["Cou'pa"] = {
279232,
},
["Azotador carnívoro"] = {
279233,
},
["Azeriti"] = {
279234,
},
["Más explosión"] = {
279235,
},
["Plaga de Zem'lan"] = {
279237,
279324,
},
["Campeón de los vulperas"] = {
279238,
279327,
},
["Montadunas"] = {
279239,
279240,
279241,
279242,
279328,
},
["Flema asquerosa"] = {
279244,
},
["Aturdimiento mental"] = {
279246,
},
["¡Por el poder de los loa!"] = {
279251,
280779,
},
["Calor irradiante"] = {
279252,
356424,
},
["Caparazón calcificado"] = {
279254,
},
["The Coup, Replay"] = {
279255,
},
["Zandalar Forever - Closing Scene, Replay"] = {
279256,
},
["Un loa de cuento"] = {
279257,
},
["De bar en bar"] = {
279258,
},
["Esquisto resplandeciente"] = {
279259,
},
["Blood Gate Cinematic, Replay"] = {
279261,
},
["Replay Blood Troll Threat"] = {
279263,
},
["Marcar historia de Rosalina"] = {
279265,
},
["Laterales plateados"] = {
279266,
},
["Entre mandíbulas"] = {
279268,
},
["Encantador"] = {
279270,
},
["Abrir puerta de telarañas"] = {
279271,
},
["Dedo perforante"] = {
279272,
},
["Cómo entrenar a tu pterrordáctilo"] = {
279273,
},
["Paku'ai"] = {
279274,
},
["Mortalidad conocida"] = {
279278,
296146,
},
["[DNT] Boralus Conversation"] = {
279281,
},
["[DNT]  Pride of Azshara Aura"] = {
279282,
284179,
},
["[DNT] Cosmetic - Falconer Aura"] = {
279283,
281023,
},
["[DNT] Cosmetic - Chimney Sweep"] = {
279284,
281055,
281056,
},
["[DNT] Kill Credit"] = {
279285,
289440,
294736,
294737,
294738,
294911,
294925,
295270,
300386,
307546,
308760,
312447,
315139,
315379,
315791,
316955,
317311,
320152,
320384,
321298,
321418,
321439,
321730,
321733,
324477,
324478,
324481,
325714,
328646,
328648,
328653,
328962,
329708,
332740,
335800,
335874,
347103,
347104,
347105,
347115,
347116,
347117,
347118,
347119,
347120,
347121,
347122,
347123,
347124,
347125,
348712,
349237,
349241,
349362,
349431,
349434,
349435,
349436,
349443,
349662,
351620,
355649,
355652,
359478,
359505,
359596,
359609,
359644,
360353,
361411,
361497,
362438,
363304,
365713,
365926,
365943,
365944,
366562,
369348,
369349,
369350,
369941,
370492,
372257,
372999,
373800,
373823,
373824,
374103,
374167,
374331,
374363,
374370,
374452,
374536,
374595,
375024,
375267,
375597,
375627,
376977,
377228,
377812,
381704,
383511,
383528,
383694,
385080,
385626,
385629,
386347,
390101,
390479,
390794,
395119,
395909,
400219,
402961,
405238,
405240,
405241,
405242,
405244,
405245,
405246,
405247,
405248,
405249,
405250,
405251,
405252,
405470,
405888,
406782,
407337,
407549,
407643,
407644,
407705,
408050,
408758,
409977,
411184,
413797,
413816,
414004,
414080,
414082,
414084,
414087,
414494,
414592,
415626,
417017,
417294,
417390,
418191,
419069,
419350,
419357,
419360,
419362,
419363,
419834,
420167,
421357,
422279,
422285,
422287,
422289,
422290,
422644,
423516,
423836,
424863,
425326,
425750,
427584,
430275,
430303,
430767,
431289,
431290,
432324,
432325,
432461,
433814,
433942,
433943,
434293,
434295,
434381,
434383,
434384,
434385,
434749,
434846,
435439,
436033,
436706,
437662,
439041,
439809,
441789,
443276,
443573,
444513,
444520,
444846,
446013,
446511,
447011,
449565,
450709,
451264,
455389,
455969,
456449,
459810,
459811,
459821,
459926,
459959,
460081,
460383,
460413,
462294,
462367,
462405,
462412,
463014,
463191,
463230,
463245,
463261,
463304,
463310,
463311,
463315,
464466,
464474,
464625,
464651,
464689,
464958,
465088,
465090,
465092,
465132,
465135,
465141,
465146,
465563,
465889,
465901,
467100,
468683,
468684,
468685,
468686,
468697,
468705,
468740,
468914,
468930,
469127,
469187,
469195,
469248,
470817,
470912,
470936,
471609,
471762,
472500,
473216,
473358,
474280,
1213844,
1215762,
1216144,
1217264,
1219175,
1219237,
1219719,
1220470,
1220697,
1220704,
1221760,
1221817,
1225566,
1229473,
1230617,
1231427,
1231429,
1235670,
1239449,
1241849,
1243841,
1246101,
1246148,
1247299,
1249486,
1249567,
1249635,
1249930,
1249952,
1250069,
1250277,
1250295,
1250296,
1250297,
1250298,
1250299,
1251588,
1251800,
1251864,
1252902,
1253967,
1254087,
1258079,
1258897,
1260758,
1260922,
1262412,
1262679,
1263934,
1264308,
1264323,
1266163,
1267099,
1267103,
1267106,
1270969,
1270970,
1271093,
1271095,
1271096,
1271097,
1272347,
1273041,
1276272,
1277690,
1278273,
1278792,
1279382,
1279383,
1279384,
1279410,
1279739,
1281710,
1282132,
1286023,
1286451,
1286647,
1287469,
1288589,
1289673,
1290460,
1291033,
1291093,
1291096,
1293296,
1293363,
1293368,
1294771,
1294773,
1295347,
1298509,
1299081,
1299082,
1299856,
1301515,
1301566,
1301925,
1301996,
1305785,
1305797,
1305817,
1305818,
1305820,
1310064,
1310071,
1311702,
1314386,
},
["[DNT] Cancel Aura"] = {
279286,
289656,
305424,
306240,
306446,
308093,
313760,
317597,
325581,
331534,
333661,
337608,
338028,
339488,
340367,
340370,
340795,
342775,
347714,
351873,
356478,
369000,
369001,
369002,
369003,
369004,
398537,
399990,
424525,
426549,
452275,
453891,
453907,
455513,
458883,
465472,
467483,
467982,
471614,
472048,
1216917,
1226695,
1226938,
1235598,
1239365,
1268740,
1270374,
1270388,
1270389,
1270390,
1272291,
1284812,
1288755,
1290663,
1290693,
1291711,
1291829,
1291864,
1293595,
1294047,
1295194,
1296171,
1300592,
1302387,
1315463,
1318911,
1325498,
1325752,
},
["[DNT] Large Boat Jump"] = {
279287,
281560,
},
["[DNT] Cancel Thresher Aura"] = {
279288,
},
["[DNT] Set Proudmoore Admiralty to Friendly"] = {
279289,
},
["[DNT] Area Trigger 3"] = {
279290,
},
["[DNT] Flavor Spell"] = {
279291,
279292,
279295,
279296,
279297,
279298,
345037,
},
["[DNT] Cosmetic - Paintbrush in Mouth"] = {
279293,
},
["[DNT] Aura Test"] = {
279300,
},
["Revelar desesperanza"] = {
279301,
},
["Furia de vermis de escarcha"] = {
279302,
279303,
279306,
279307,
371747,
410790,
1229418,
1229441,
1256635,
1256655,
1265384,
},
["Preparación de Torcanata"] = {
279304,
},
["Ranishu famélico"] = {
279305,
279310,
},
["Licor de orador de espinas"] = {
279308,
},
["La vida se abre camino... ¡hacia la muerte!"] = {
279309,
},
["Cazaespías de la Séptima Legión"] = {
279311,
},
["Torta de frutas para brutosaurio"] = {
279312,
},
["Cosecha de champiñones"] = {
279314,
},
["Cazaespías zandalari"] = {
279315,
279377,
279378,
279380,
},
["Tallado en piedra, firmado con sangre"] = {
279316,
},
["Se nos va de las manos"] = {
279317,
279376,
},
["La venganza es un plato que se sirve rápido"] = {
279318,
279375,
},
["Un apocalipsis sumamente eficiente"] = {
279319,
279374,
},
["Un momento de descanso"] = {
279320,
},
["Inclínate ante tus maestros"] = {
279321,
},
["Come tus vegetales"] = {
279322,
},
["Adepto de la pesca en arena"] = {
279323,
},
["Campeón de Vorrik"] = {
279325,
},
["Marcar conversación con Ancel"] = {
279326,
},
["Carroñero de las arenas"] = {
279329,
},
["Uso astuto de explosivos mecánicos"] = {
279330,
},
["These Hills Sing"] = {
279333,
},
["Trufanómano"] = {
279335,
},
["Enjambre de moscas"] = {
279336,
},
["La esencia de la oscuridad de los logros"] = {
279337,
},
["Teletransporte a Stromgarde"] = {
279340,
279518,
279519,
},
["Primer interviniente"] = {
279341,
},
["A punto de quebrarte"] = {
279342,
},
["+20 de ingeniería kultirana"] = {
279347,
},
["+20 de ingeniería zandalari"] = {
279349,
},
["La gran estafa"] = {
279353,
},
["Una lluvia asquerosa en Puerto Libre"] = {
279358,
},
["Asistente digitalizado"] = {
279359,
},
["Leyendas de los maresabios"] = {
279360,
},
["Guantelete ornamentado"] = {
279361,
},
["Bomba esporonita"] = {
279363,
279367,
},
["Descarga deshonorable"] = {
279364,
},
["Gota de azerita"] = {
279365,
},
["Cautivador"] = {
279366,
281875,
},
["Tragón mecanizado"] = {
279368,
},
["Trofeo más preciado"] = {
279369,
},
["Tarántula gigan"] = {
279371,
},
["Cobra reina"] = {
279372,
},
["¡Al ataque, fuerza Sabletrón!"] = {
279373,
},
["¡Brillante!"] = {
279379,
},
["Sensación aterradora"] = {
279381,
},
["Teletransporte a Ar'gorok"] = {
279382,
279499,
279500,
},
["NPC Ping"] = {
279383,
279384,
279385,
279386,
279571,
279599,
280759,
280760,
280761,
280762,
280763,
280764,
280765,
280766,
280767,
280768,
},
["Gorak Tul Exit [DNT]"] = {
279388,
},
["Hechizo de respaldo"] = {
279389,
279390,
279391,
279392,
279393,
279394,
279395,
},
["Backup Spell [DNT]"] = {
279396,
289658,
289659,
289660,
289661,
289875,
290835,
290864,
290871,
343462,
343463,
343464,
343465,
343466,
343467,
344621,
358665,
358666,
358667,
358668,
358669,
358670,
358671,
358672,
358673,
358674,
359066,
359067,
359068,
396940,
396941,
396942,
397028,
397029,
400068,
426816,
426861,
},
["Marcar desbloqueo de ícono"] = {
279398,
},
["Cuero antiguo"] = {
279399,
279400,
},
["¡Lanzar granada!"] = {
279404,
279409,
},
["Armadura de peleón vulpera"] = {
279407,
},
["Estandarte de batalla voldunai"] = {
279408,
},
["Fortalecer"] = {
279411,
},
["Melodía tranquilizadora"] = {
279412,
},
["Frente de batalla: La Batalla por Stromgarde"] = {
279414,
279443,
},
["Frenesí de peste"] = {
279415,
1259132,
1259141,
1259143,
},
["Corte de carnicero"] = {
279416,
279426,
},
["Soldado experto"] = {
279423,
},
["Ornitosaurio perdido"] = {
279433,
},
["Crustájeo bebé"] = {
279435,
},
["Machaque sacudetierra"] = {
279438,
279439,
},
["Quest Launch"] = {
279445,
279446,
279497,
285877,
285965,
410292,
},
["Traspasar"] = {
279447,
},
["Hacer responsable"] = {
279448,
},
["Destello de cámara"] = {
279451,
},
["Disparo estrangulador"] = {
279452,
279453,
},
["Faucegador de conquistador"] = {
279454,
},
["Caballo mesteño de las Tierras Altas"] = {
279456,
},
["Caballo mesteño corrupto de las Tierras Altas"] = {
279457,
},
["Flauta perdida"] = {
279458,
},
["Rostro deslumbrante"] = {
279462,
279463,
},
["Vengador crepuscular"] = {
279466,
},
["Cornarrisco brincabismos"] = {
279467,
},
["Sabueso eterno de Qinsho"] = {
279469,
},
["Golpes salados"] = {
279470,
279472,
},
["Cuernoatroz cueropálido"] = {
279474,
},
["Hacha de runas oscuras"] = {
279479,
},
["Perturbación temporal"] = {
279482,
},
["Redemática 5000"] = {
279490,
},
["Repetir La amenaza de los trols de sangre"] = {
279493,
},
["Launch Unlock Scenario"] = {
279496,
},
["Disparo estruendoso"] = {
279507,
280473,
280476,
},
["¡Una bruja!"] = {
279509,
279545,
},
["Barriga"] = {
279511,
279512,
},
["Teletransporte a Boralus"] = {
279520,
},
["Bruma sangrienta"] = {
279524,
279525,
},
["Desgarramiento de carne salvaje"] = {
279527,
},
["Genn"] = {
279530,
},
["Paseo por las profundidades"] = {
279535,
381321,
},
["Tirador de primera"] = {
279538,
321293,
},
["Marejada de salmuera"] = {
279539,
279542,
279543,
},
["Golpe sujetador"] = {
279544,
},
["Shadow Visual State"] = {
279551,
},
["Melena escalonada"] = {
279552,
279555,
340605,
384721,
},
["Sable del rey"] = {
279554,
},
["Fuego cercano"] = {
279562,
},
["Raptor albino presto"] = {
279569,
},
["Libre"] = {
279573,
},
["Miasma asfixiante"] = {
279575,
},
["Parasitador espantácaro"] = {
279576,
},
["Hojas arremolinadas"] = {
279581,
279582,
279584,
},
["Blooming Star Moss Visual (DNT)"] = {
279583,
280159,
},
["Blooming Star Moss Credit (DNT)"] = {
279587,
},
["Curación"] = {
279596,
313124,
313125,
},
["Burrito"] = {
279608,
},
["Desvaneciéndose"] = {
279609,
1251061,
1265530,
1286858,
},
["Partecráneos"] = {
279611,
1303337,
1303342,
},
["Bombardeo de Ar'gorok"] = {
279612,
},
["Lunas gemelas"] = {
279620,
281847,
},
["Efecto de portal: Astranaar"] = {
279623,
},
["Portal: Astranaar"] = {
279624,
},
["Reptezno rizado"] = {
279631,
},
["Retoño aldrusiano"] = {
279638,
},
["Puesto de mesero"] = {
279639,
281819,
},
["Espíritu alegre"] = {
279642,
279646,
279647,
279648,
289335,
},
["Lombriz del Vacío"] = {
279643,
},
["Nazmir Raid - Disc Boss - Temp Teleport"] = {
279644,
},
["Orbe joven titán"] = {
279657,
},
["Pum"] = {
279658,
},
["Virus endémico"] = {
279660,
279661,
279662,
},
["Epidemia propagadora"] = {
279663,
},
["Bilis sangrienta"] = {
279664,
},
["Cargar trozo de azerita"] = {
279668,
279682,
},
["Brote bacteriano"] = {
279669,
},
["Triturando"] = {
279670,
},
["Blooming Siren's Sting Credit (DNT)"] = {
279676,
},
["Blooming Siren's Sting Visual (DNT)"] = {
279677,
280160,
},
["Winter's Kiss Cluster Credit (DNT)"] = {
279679,
},
["Winter's Kiss Cluster Visual (DNT)"] = {
279681,
},
["Adorado - Mascota"] = {
279683,
},
["Costrita"] = {
279686,
},
["Nox"] = {
279695,
},
["Marcar PNJ"] = {
279698,
279710,
},
["Puntero láser"] = {
279704,
279711,
279713,
312050,
340811,
},
["Furiave"] = {
279723,
},
["Nefastala"] = {
279724,
},
["Teletransporte a Redención del Viento (Alternativa a vuelo)"] = {
279727,
},
["Teletransporte al Mare Magnum (Alternativa)"] = {
279728,
},
["Invocar guardián elemental"] = {
279730,
279755,
279756,
279757,
},
["¡Prepárate para la batalla!"] = {
279737,
290165,
},
["Esencia de invocación"] = {
279740,
279758,
279764,
279792,
},
["Pergamino de regreso de lujo"] = {
279741,
},
["Verdad interior"] = {
279742,
},
["Energy Gain [DNT]"] = {
279747,
},
["Ingresar a máquina topo"] = {
279750,
280906,
280907,
280908,
280909,
280910,
280911,
280912,
280913,
280914,
280915,
280916,
280917,
280918,
280919,
280920,
280921,
280922,
280923,
280924,
281049,
281586,
281698,
288150,
398460,
438396,
438397,
438398,
438399,
438400,
438401,
438402,
438403,
438404,
438405,
438406,
470848,
470850,
1281026,
},
["Abandonar máquina topo"] = {
279753,
288162,
},
["Ratón robótico"] = {
279765,
},
["Regalo de Ulfar"] = {
279766,
},
["Piel de mimbre"] = {
279767,
},
["Recompensa de Gladiador siniestro"] = {
279772,
},
["Recompensa de Duelista siniestro"] = {
279773,
281083,
281087,
281091,
281804,
},
["Recompensa de Rival siniestro"] = {
279774,
281085,
281089,
281093,
281802,
},
["Recompensa de Contendiente siniestro"] = {
279775,
279790,
281084,
281086,
281088,
281090,
281092,
281094,
281801,
281803,
},
["Cuidado de la arboleda"] = {
279778,
279779,
279793,
383193,
},
["Blocker [DNT]"] = {
279781,
279785,
397871,
397875,
399743,
411421,
419396,
},
["Lanzamiento óseo"] = {
279786,
279791,
},
["Destino acelerado"] = {
279787,
279794,
279801,
279805,
},
["Barrido de guja"] = {
279788,
},
["Abandonar misión: Un enredo"] = {
279789,
},
["Flag Rosaline Story"] = {
279798,
279799,
},
["Embestida dura"] = {
279803,
},
["Enfrentarse a jugador"] = {
279804,
},
["Asaltante Martillo Salvaje"] = {
279817,
},
["Crecimiento nutritivo"] = {
279818,
},
["Dentro de Spud"] = {
279819,
},
["Invocar a Spud"] = {
279820,
},
["Raíces cortezaférrea"] = {
279821,
},
["Jinete de grifos"] = {
279823,
},
["Armadura de Elune"] = {
279828,
},
["Potencial ígneo"] = {
279829,
279830,
},
["En la mano de Donk"] = {
279832,
},
["Invocar a Donk"] = {
279834,
},
["War Campaign Auto-Launch"] = {
279835,
279836,
279837,
279838,
279839,
279840,
279841,
279842,
279844,
},
["Haciéndose la muerta"] = {
279843,
},
["Invocar Árbol de la vida"] = {
279849,
281466,
281467,
281518,
281519,
},
["Impacto anómalo"] = {
279867,
},
["Alanefasta secacorteza"] = {
279868,
},
["Rayo de Prometeo"] = {
279870,
279871,
279932,
},
["Llovizna de luz"] = {
279872,
},
["Comandante supremo"] = {
279878,
279879,
279884,
279885,
305599,
},
["Presteza de Torga"] = {
279882,
},
["Brebaje de Crankchug"] = {
279888,
},
["Regreso al Muro del mar"] = {
279892,
},
["Launch Underwater Quests"] = {
279894,
},
["Llaves guardadas"] = {
279898,
},
["Forma de mimbre"] = {
279903,
},
["Otorgar frasco de invisibilidad"] = {
279905,
},
["8.0 Carry Small Turtle"] = {
279906,
},
["Llamarada explosiva"] = {
279909,
279911,
279913,
},
["Aterrizaje forzoso"] = {
279912,
305464,
325136,
1281745,
},
["Percha"] = {
279916,
},
["Golpes de palma abierta"] = {
279918,
392970,
392972,
392973,
},
["Desactivar gesta"] = {
279919,
279920,
},
["Golpes con la palma abierta"] = {
279921,
279922,
},
["Vínculo térreo"] = {
279926,
279927,
279928,
},
["Fozín"] = {
279929,
},
["Cruaquiz"] = {
279930,
},
["Sporonite Bomb Achievement Credit"] = {
279931,
},
["Discordant Cadenza Trigger Aura"] = {
279933,
},
["Gorro de brasero"] = {
279934,
},
["Mejor imposible"] = {
279935,
},
["Altura de elevador"] = {
279936,
},
["Invocar al señor feudal del yunque"] = {
279938,
},
["Invocar señor feudal del yunque"] = {
279939,
},
["Acechador de tundra"] = {
279941,
279942,
},
["Crear fórmula"] = {
279944,
},
["Amiguito"] = {
279945,
},
["Oferta irrechazable"] = {
279946,
},
["Estómago hediondo"] = {
279963,
},
["Teletransporte al fondo del elevador"] = {
279964,
},
["Podredumbre nociva"] = {
279965,
279994,
},
["Potenciar el Corazón"] = {
279969,
279970,
279971,
280028,
280102,
280442,
280584,
295708,
304787,
},
["Semblante espectral"] = {
279977,
},
["Máscara de la Hermandad"] = {
279983,
},
["Saco de alimentos vacío"] = {
279984,
},
["Lanzar roca mágica divertida"] = {
279989,
279995,
},
["Potenciando el Corazón"] = {
279990,
280025,
280083,
280100,
280150,
280153,
280156,
280424,
},
["Potenciando el Corazón de Azeroth"] = {
279991,
280026,
280029,
284183,
},
["Maldición de Hiel de corazón"] = {
279997,
},
["Kul Tiras: Omitir introducción"] = {
279998,
293943,
},
["Abrir cerradura - Objetivo actual"] = {
280003,
},
["Realizando ritual"] = {
280004,
280067,
280068,
},
["Realizando ritual: paso 1"] = {
280005,
},
["Realizando ritual: paso 2"] = {
280006,
},
["Atrapador de almas drust"] = {
280007,
},
["Usar Atrapador de almas"] = {
280008,
},
["Blindaje templado por las llamas"] = {
280009,
},
["Pierna deslizante"] = {
280016,
280182,
280184,
280187,
},
["Corcel gallardo"] = {
280017,
280189,
280191,
280192,
},
["Torcer magia"] = {
280018,
280198,
},
["Cancelar invocación de trituradora"] = {
280019,
},
["Manto etéreo"] = {
280020,
280199,
280200,
280201,
},
["Espíritu de la manada"] = {
280021,
280203,
280205,
},
["Poder desesperado"] = {
280022,
280207,
280208,
},
["Momento de gloria"] = {
280023,
280209,
280210,
311203,
311206,
311207,
311209,
311302,
311303,
327193,
393899,
},
["Aura de Ablandar"] = {
280030,
},
["Remove Brutosaur Food and Grant Kill Credit"] = {
280038,
280054,
280055,
},
["Cuerda de rapel - Arriba"] = {
280042,
},
["Haz de cuerda de rapel"] = {
280043,
},
["Snake Statue [DNT]"] = {
280045,
},
["Alimenta al brutosaurio con una sandía primitiva"] = {
280050,
},
["Alimenta al brutosaurio con una brocheta de serpiente"] = {
280051,
},
["Frescura de Ira Helada"] = {
280053,
},
["Eco del tiempo"] = {
280057,
281224,
281225,
281629,
},
["Blindaje de Forjahonda"] = {
280058,
},
["Blindaje de Roca Negra"] = {
280059,
},
["Extremidad fétida"] = {
280061,
297575,
297580,
},
["Confusión masiva"] = {
280062,
297421,
},
["Grisgrís de bigote de rata"] = {
280064,
},
["Talismán de conejo"] = {
280065,
},
["Cola brincosaltos"] = {
280070,
},
["Barra de granoforte"] = {
280071,
},
["Goma de mascar mentolanza"] = {
280073,
},
["Papas \"saludables\""] = {
280074,
},
["Estrella de hierro kor'kron"] = {
280075,
280076,
},
["Detener repique"] = {
280077,
},
["Detener farol"] = {
280078,
},
["Detener sangre"] = {
280079,
},
["Armadura sin forjar"] = {
280080,
},
["Sello abandonado"] = {
280081,
},
["Forma de Val'kyr"] = {
280082,
},
["Gong secacorteza"] = {
280084,
280086,
},
["Potenciamiento del Corazón"] = {
280087,
},
["Firelands Lava Visual DNT"] = {
280090,
},
["Catalejo de ingeniería"] = {
280091,
},
["Aumento de nivel de objeto del Corazón de Azeroth"] = {
280094,
295717,
295720,
},
["Teletransporte a Reprimenda de Talanji"] = {
280096,
},
["Ping Vulpera Boss Fight Allies - Start Fight"] = {
280099,
},
["Llega Kelsey"] = {
280103,
},
["Hechizo de seguimiento"] = {
280105,
},
["Niebla de vinculación de almas"] = {
280106,
281123,
297160,
},
["Misión"] = {
280108,
292255,
292256,
292257,
292258,
292259,
292699,
292710,
292858,
292859,
292866,
292867,
295597,
295632,
295633,
295635,
295636,
295924,
295925,
295926,
296487,
296488,
296489,
296490,
296491,
296606,
296607,
296608,
296609,
296610,
296699,
296703,
296710,
296711,
296906,
296907,
296908,
304858,
304874,
304892,
304958,
304960,
304961,
304962,
304963,
304964,
304965,
304990,
305077,
305078,
305079,
305080,
305081,
305589,
305910,
306647,
306649,
306650,
306651,
306658,
306669,
307246,
307247,
307248,
307249,
307841,
308399,
309565,
309663,
309735,
309788,
310027,
310384,
310460,
387574,
398564,
398565,
398567,
398568,
398569,
398570,
405128,
405129,
405130,
405132,
405133,
405135,
456530,
},
["Ventilaciones de llamas"] = {
280113,
},
["Bandera de rastreo"] = {
280114,
1260255,
},
["Equipo de alta calidad"] = {
280115,
},
["Llave de celda desechada"] = {
280118,
280124,
},
["Disfraz de Kovork"] = {
280121,
},
["Máquinas de guerra"] = {
280125,
},
["Hachuela enterrada"] = {
280128,
280211,
280212,
},
["8.0 Fishmonger - Fish and Scroll"] = {
280129,
},
["Halcón entrenado"] = {
280130,
},
["Invocar a Kelsey"] = {
280131,
311852,
},
["Morrión de Molok"] = {
280133,
},
["Brebaje de fuego rápido"] = {
280134,
},
["Alas férreas"] = {
280135,
280136,
},
["Invocar cañón sethrak"] = {
280145,
},
["Zancudo de las dunas"] = {
280151,
},
["Pergamino de Hiel de corazón"] = {
280152,
280158,
},
["Aguijón"] = {
280157,
},
["Council of Captains Intro Conversation"] = {
280162,
},
["Tromba de muchas bombas"] = {
280163,
280662,
280663,
280984,
282825,
},
["Talismán de mimbre"] = {
280164,
280171,
289319,
289320,
289327,
},
["Pirosierra inflable rebotadora asesina"] = {
280168,
},
["Autocauterizador"] = {
280172,
},
["Capacitador de chispas sináptico"] = {
280174,
},
["Artilugio de normalización relacional"] = {
280178,
},
["Engendrar restos"] = {
280179,
280180,
},
["Absorbetrón personal"] = {
280181,
280660,
280661,
},
["Torrecita de asedio"] = {
280185,
},
["Maquinita de guerra"] = {
280188,
},
["Torre de asedio de juguete"] = {
280190,
},
["Cosmetic - SitGround and Drink Breakable (Vulpera Gourd)"] = {
280194,
},
["Máquina de guerra de juguete"] = {
280196,
},
["Teletransporte al Llamado de Gral"] = {
280215,
},
["Tomar azerita"] = {
280216,
},
["Reasignar objeto potenciado con azerita"] = {
280220,
},
["Teletransporte a Puerto Boralus"] = {
280222,
},
["Invocación de ave de limpieza"] = {
280225,
},
["Teletransporte al Puerto de Zandalar"] = {
280228,
289902,
293685,
},
["Ave de limpieza"] = {
280239,
},
["Apocalipsis eficiente"] = {
280267,
280268,
280269,
},
["Arremetida enfurecida mejorada"] = {
280270,
383854,
},
["Salchicha aojada"] = {
280271,
280276,
},
["Disparo de fuegos de artificios"] = {
280277,
280278,
},
["Aura revitalizante"] = {
280279,
},
["Salchicha aojada de Hiel de corazón"] = {
280282,
},
["Daga por la espalda"] = {
280284,
280285,
280286,
},
["Venganza rápida"] = {
280288,
280289,
280290,
280291,
},
["Interacción con marinero"] = {
280300,
},
["Extinguiendo"] = {
280301,
282068,
282188,
313149,
},
["Send Event - Meerah + Kiro Leave Vorrik's Sanctum"] = {
280305,
},
["Tambor de ritual omgut"] = {
280308,
},
["Asolar fuego fatuo"] = {
280309,
},
["Fabricar cachorro de mimbre"] = {
280310,
},
["Mordedura oscurecida"] = {
280311,
},
["Council of Captains Outro Conversation"] = {
280314,
},
["Déjame en paz"] = {
280315,
280318,
280319,
280339,
280343,
280344,
},
["Nathaniel Test FullScreen FX"] = {
280316,
},
["Explotanator 5000"] = {
280327,
280328,
280329,
},
["Cría solescama"] = {
280331,
},
["Tunelador sangrita"] = {
280332,
},
["Cría almizclera"] = {
280334,
},
["Caparasal joven"] = {
280335,
},
["Prole de kunchong"] = {
280336,
},
["Correolas luz fría"] = {
280337,
},
["Parasitador voru'kar"] = {
280338,
},
["Conversación de cierre de consejo de capitanes"] = {
280341,
280342,
},
["Lanzamiento de IA - AdE"] = {
280347,
280356,
280363,
280803,
417035,
453175,
472214,
1233799,
1233818,
1233820,
1233878,
1308539,
1308565,
1308573,
1308744,
1308760,
1308761,
1312043,
1315320,
1315321,
1315397,
1315398,
1315400,
1315403,
1315416,
1315452,
1315461,
1315476,
1315597,
1315603,
1315606,
1315608,
1315610,
1315613,
1315616,
1315617,
1315621,
1315624,
1315625,
1315679,
1315729,
1315734,
1316519,
1316787,
1317572,
1320647,
},
["Niño vulpera - Casco"] = {
280349,
},
["Ruina espiritual"] = {
280358,
},
["Posesión fantasmal"] = {
280360,
},
["Eliminar posesión fantasmal"] = {
280364,
},
["Camarada en armas"] = {
280366,
280376,
417887,
},
["Cancelar conversación"] = {
280369,
280370,
280371,
280452,
281418,
316827,
318202,
320642,
348222,
349051,
349205,
367242,
411291,
411295,
414472,
419702,
428462,
428463,
428602,
464608,
466104,
1241469,
1246842,
1265379,
},
["Crédito de muerte: Evento completado"] = {
280374,
},
["Akunda's Bite Cluster Credit (DNT)"] = {
280377,
},
["Akunda's Bite Cluster Visual (DNT)"] = {
280379,
},
["Explosión atronante"] = {
280380,
280383,
280384,
386410,
389313,
390745,
},
["Presión en aumento"] = {
280385,
},
["Haz de posesión fantasmal"] = {
280388,
},
["Cosmético - Tentáculos del Vacío"] = {
280390,
},
["Cuchilla de carne"] = {
280392,
},
["Así bailan los kultiranos"] = {
280401,
280535,
280537,
280538,
},
["Poseyendo"] = {
280406,
},
["Rito sangriento"] = {
280407,
280408,
280409,
},
["Incitar a la manada"] = {
280410,
280411,
280412,
280413,
},
["Legado de los Mag'har"] = {
280416,
},
["Legado de los Hierro Negro"] = {
280417,
},
["Salva de azerita"] = {
280418,
280437,
280612,
280613,
288144,
288145,
},
["Reparar Yunquenegro"] = {
280420,
},
["Pavor aplastante"] = {
280422,
281439,
351117,
351118,
357886,
},
["Monstruosidad macabra"] = {
280428,
},
["Arenas Arremolinadas"] = {
280429,
280432,
280433,
},
["Desatar el Corazón de Azeroth"] = {
280431,
},
["Azote del rey drust"] = {
280434,
280435,
280445,
280446,
},
["Marcar botón de engranaje"] = {
280438,
},
["Nave en el horizonte"] = {
280448,
280449,
},
["Deslizarse con estilo"] = {
280456,
},
["Estilo libre congelado"] = {
280457,
},
["Laderas resbaladizas"] = {
280458,
},
["Teletransporte al Redención del Viento (cubierta)"] = {
280459,
},
["Orbe de armonía"] = {
280461,
280490,
},
["Oleada sagrada"] = {
280462,
},
["Llevando guja"] = {
280464,
},
["Fijar energía"] = {
280465,
},
["Carrera de práctica"] = {
280466,
},
["Last Stand: Krennan Aranas Guardian Aura - Bug fix WOW8-28953"] = {
280468,
},
["Necesita Lamento del Alma en Pena"] = {
280477,
},
["Fijar energía en 0"] = {
280479,
},
["Misión - JR"] = {
280480,
},
["Corte al mazo"] = {
280487,
},
["Guja perforadora"] = {
280488,
},
["Contador de Carrera arrastrada"] = {
280498,
},
["Drag Race Credit"] = {
280499,
},
["Apariencia de Umbric"] = {
280511,
},
["Fintas"] = {
280515,
},
["Púa torva"] = {
280521,
},
["Sello siniestro"] = {
280523,
},
["Pavor inminente"] = {
280525,
280526,
},
["World - Generic (Cut to Black - 5 seconds)"] = {
280527,
},
["Sostener copa kultirana"] = {
280529,
},
["Teletransporte de Umbric"] = {
280536,
},
["Cuero reforzado"] = {
280541,
},
["Plantilla de paso ligero"] = {
280542,
},
["Blindaje de acero plegado"] = {
280543,
},
["Púas con resortes"] = {
280544,
280545,
},
["Runas embrujadas"] = {
280546,
},
["Colgante de caparazones arcoíris"] = {
280547,
},
["Atacar enemigo cercano"] = {
280548,
},
["Dosis de capacidad"] = {
280549,
},
["Establecer salud (aleatorio 30%-55%)"] = {
280552,
},
["Coraza de armadura resistente"] = {
280553,
},
["Archivo de los titanes"] = {
280555,
280708,
280709,
},
["Matriz láser"] = {
280559,
280702,
280703,
280705,
280706,
280707,
},
["Abyssal Scepter Preview"] = {
280562,
},
["Anular color de energía"] = {
280563,
},
["¡Gracias por la comida!"] = {
280564,
},
["Botín botado"] = {
280566,
281850,
281852,
281986,
},
["Matriz de reoriginación"] = {
280573,
281237,
},
["Muerte de agostador de los cielos"] = {
280575,
280576,
280589,
},
["Gloria en la batalla"] = {
280577,
280778,
280780,
},
["Credit - Bloodfly"] = {
280578,
},
["Furia vengativa"] = {
280579,
280785,
280787,
280788,
},
["Fuerza combinada"] = {
280580,
280848,
},
["Voluntad colectiva"] = {
280581,
280830,
280837,
},
["Enfoque bélico"] = {
280582,
280816,
280817,
282724,
},
["Lanzar botellas"] = {
280585,
280586,
},
["Todas las antorchas encendidas"] = {
280592,
281061,
},
["Ajustando antorcha"] = {
280593,
280594,
280595,
281039,
},
["Determinación de Sylvanas"] = {
280598,
280806,
280809,
280810,
},
["Invocar maresabio"] = {
280599,
280600,
},
["Tortura de relámpagos"] = {
280601,
},
["Comprobar originalidad"] = {
280608,
352230,
},
["Inundación fugaz"] = {
280614,
280615,
390290,
},
["Saltarín mecánico"] = {
280617,
},
["Tragasangre hinchado"] = {
280618,
},
["Fuerza del libertador"] = {
280623,
280851,
280852,
},
["Último regalo"] = {
280624,
280860,
280861,
280862,
},
["La unión hace la fuerza"] = {
280625,
280865,
424626,
424627,
424628,
},
["Resistimos unidos"] = {
280626,
280856,
280858,
},
["Precisión bélica"] = {
280627,
280854,
280855,
282720,
},
["Dedicación de Anduin"] = {
280628,
280872,
280874,
280876,
},
["Vela de cera para bigotes"] = {
280632,
},
["Planta nerviosa"] = {
280635,
},
["Especial de Chatarrópolis"] = {
280639,
},
["Paracorazones del goblin verde"] = {
280640,
},
["Visión en el tiempo"] = {
280641,
},
["Aumento de normalización"] = {
280653,
},
["Reducción de normalización"] = {
280654,
},
["Espiral de chispas"] = {
280655,
280846,
280847,
},
["P.I.R.A."] = {
280656,
},
["9.0 Blacksmithing - Crafted Reagent 08"] = {
280657,
},
["C.U.R.A."] = {
280658,
},
["9.0 Blacksmithing - Crafted Reagent 07"] = {
280659,
},
["Canal lunar"] = {
280664,
},
["Harbor Cannon Fire Cosmetic"] = {
280665,
280666,
280995,
},
["Harbor Azerite Cannon Fire Cosmetic"] = {
280667,
280668,
281013,
},
["Azerite Kill Credit"] = {
280669,
},
["Conocimiento de almanaque de abejas desaparecidas"] = {
280670,
},
["Camisote de hierro barbárico"] = {
280671,
},
["Ojo crítico de Landoi"] = {
280672,
},
["Guardia cuidadosa"] = {
280675,
},
["Dungeon Intro"] = {
280680,
280685,
},
["Boss 3 Defeated"] = {
280681,
280686,
},
["Boss 4 Intro"] = {
280682,
280687,
},
["Boss 3 Intro"] = {
280683,
280688,
},
["Boss 4 Defeated"] = {
280684,
280689,
},
["INTERNAL BOT - 2 Minute Drain"] = {
280701,
},
["Shurikens ocultos"] = {
280717,
},
["Técnica secreta"] = {
280719,
280720,
281786,
282438,
282439,
282440,
282448,
282449,
282480,
1269560,
1269663,
1305994,
},
["Sacar a Petrhogar"] = {
280726,
},
["Caparacubo"] = {
280727,
},
["Sr. Tijeras"] = {
280728,
},
["Garfa vil frenética"] = {
280729,
},
["Corcel corazón noble"] = {
280730,
},
["Legion Legendary - Increase Damage Done"] = {
280737,
},
["Legion Legendary - Reduces Damage Taken"] = {
280738,
},
["Legion Legendary - Increase Healing Done"] = {
280739,
},
["Legion Legendary - Increase Healing Done and Damage Done"] = {
280740,
},
["Legion Legendary - Reduce Damage Taken and Increase Damage Done"] = {
280741,
},
["Atropello demoníaco"] = {
280744,
},
["Energización"] = {
280751,
1219680,
},
["Backup Spell"] = {
280758,
},
["Riding Transport"] = {
280781,
},
["Acoplando..."] = {
280825,
},
["Estandarte de guerra de héroe de Orgrimmar"] = {
280827,
},
["Estandarte de guerra de campeón de Ventormenta"] = {
280828,
},
["Recuperando..."] = {
280834,
409487,
409516,
409517,
414438,
414510,
414519,
415332,
415333,
415334,
417278,
419129,
427545,
428174,
428228,
428235,
428237,
},
["Saboteando..."] = {
280835,
},
["Marcar invocaciones: Abandonar Bomba va"] = {
280836,
},
["Poderío de los orcos"] = {
280841,
},
["Poderío de los trols"] = {
280842,
},
["Poderío de los tauren"] = {
280843,
},
["Poderío de los Renegados"] = {
280844,
416272,
},
["Poderío de los sin'dorei"] = {
280845,
},
["Spinning Dazar'alor Disk Scene"] = {
280857,
},
["Fuerza de los humanos"] = {
280866,
},
["Fuerza de los elfos de la noche"] = {
280867,
},
["Fuerza de los enanos"] = {
280868,
},
["Fuerza de los draenei"] = {
280869,
},
["Fuerza de los gnomos"] = {
280870,
},
["Historias de los loa"] = {
280875,
280878,
280881,
280882,
280883,
280884,
280885,
280886,
280894,
280895,
280896,
280897,
280898,
280899,
280900,
},
["Inv"] = {
280903,
},
["Enter Mole Machine"] = {
280928,
},
["Barrage Of Many Bombs - Random (DNT)"] = {
280983,
},
["Lo siento, colega"] = {
280985,
281414,
},
["[DNT] Gryphon Ride"] = {
280989,
},
["Taloc Effects [DNT]"] = {
281003,
},
["Last Chance at Humanity: Despawn Personal Summons - Extended fix for WOW8-28953 [DNT]"] = {
281009,
},
["[DNT] Azerite Powder Keg"] = {
281011,
},
["[DNT] Keg Drop"] = {
281021,
281022,
},
["La ira se apacigua"] = {
281038,
},
["Trotador forjado con sangre prestigioso"] = {
281044,
},
["Launch Quest (DNT)"] = {
281050,
1242034,
},
["[DNT] Fallhaven Scene"] = {
281051,
281070,
281071,
},
["Omitir"] = {
281052,
281550,
281553,
},
["[DNT] Raptari Rider"] = {
281054,
281060,
},
["Despawn Personal Phase: Out Like Flynn"] = {
281062,
},
["[DNT] Brannon is Near"] = {
281072,
},
["Faro del marinero"] = {
281073,
281082,
281097,
},
["Usa el talismán de control superior"] = {
281095,
},
["Artilugio inestable"] = {
281104,
},
["Corazón de amor - Genérico"] = {
281108,
},
["[DNT] Return to Play Area"] = {
281111,
281112,
341769,
341772,
342199,
342200,
},
["[DNT] Reset Ping"] = {
281113,
281212,
328163,
387567,
},
["Control de la Alianza"] = {
281114,
281115,
},
["Control de la Horda"] = {
281116,
281117,
},
["En la víspera - Crédito de muerte"] = {
281118,
},
["Cosmético - Canal de agua (maresabio)"] = {
281119,
},
["Mole Machine DNT"] = {
281124,
},
["Espíritu de los kaldorei"] = {
281126,
},
["[DNT] Revenant Inactive"] = {
281127,
},
["Peso de ocho"] = {
281128,
290479,
},
["Hezrel Message to Talanji (DNT)"] = {
281132,
},
["Azerite Wound (DNT)"] = {
281136,
},
["Foolish Endeavors: Quest Abandon [DNT]"] = {
281137,
},
["[DNT]Cancel Cannon Aura"] = {
281138,
},
["Breakable Playing Cards"] = {
281139,
},
["[DNT] Move Quest Abandoned"] = {
281142,
},
["[DNT] Shell Game Match Sound"] = {
281147,
},
["Ettin - Client Scene - DNT"] = {
281148,
},
["Akunda liberado"] = {
281152,
},
["Play Client Scene"] = {
281154,
},
["Ship Explosions"] = {
281155,
281156,
281163,
},
["PvP Supply Drop Open - Horde Wins"] = {
281158,
},
["PvP Supply Drop Open - Alliance Wins"] = {
281159,
397377,
397378,
440545,
440547,
},
["[DNT] Event - Winston Fly In - TSH"] = {
281162,
},
["8.0 PVP - End of Rated Match - Bonus Roll Prompt - Dread Gladiator's Gear"] = {
281164,
285666,
285668,
},
["8.0 PVP - End of Rated Match - Bonus Roll - Dread Gladiator's Gear"] = {
281166,
285665,
285667,
},
["Throw Paper Zeppelin"] = {
281169,
},
["Repulsión hacia adelante"] = {
281171,
},
["Misión improbable: Aura de guardián Krokk"] = {
281172,
},
["Invocar orador de espinas"] = {
281173,
},
["[DNT] Norwington Aura"] = {
281175,
},
["Invocar protector de Altamontaña"] = {
281176,
},
["Tormento de G'huun"] = {
281181,
},
["Quest Complete: Loaded For Bear"] = {
281183,
},
["Azerite Wound Force Cast (DNT)"] = {
281185,
},
["Direhorn Training - Summon Vehicle"] = {
281189,
},
["Shadow Barrage"] = {
281190,
281191,
},
["Grímpola gloriosa"] = {
281194,
281215,
281216,
412524,
},
["[DNT] Ping Witches"] = {
281198,
},
["Force Low LOD (Do Not Translate, No Display)"] = {
281206,
},
["Pilar de escarcha"] = {
281214,
316849,
},
["Lil' Siege Tower Attack (DNT)"] = {
281220,
},
["Lil' Siege Tower Focus (DNT)"] = {
281221,
},
["Lil' Siege Tower (DNT)"] = {
281222,
},
["Cosmetic - On Fire (DNT)"] = {
281226,
},
["Tesoro de bananas"] = {
281227,
},
["Cart o' Cutlasses"] = {
281228,
},
["Blacktooth Brew"] = {
281229,
},
["Sweete's Feast"] = {
281230,
},
["Dominio de la niebla"] = {
281231,
},
["Lil' War Machine Attack (DNT)"] = {
281232,
},
["Lil' War Machine Focus (DNT)"] = {
281233,
},
["Lil' War Machine (DNT)"] = {
281234,
},
["[DNT] Transition"] = {
281235,
432571,
444002,
},
["Lil' Siege Tower Pet Death (DNT)"] = {
281236,
},
["Aterrizaje rápido"] = {
281240,
281413,
},
["Sabor exótico"] = {
281241,
},
["Suicide (DNT)"] = {
281243,
},
["[DNT] Use Abilities Check"] = {
281244,
},
["[DNT] Use Abilities Allowed"] = {
281245,
},
["Despawn Spirits"] = {
281246,
},
["[DNT] Cancel Abilities Allowed Aura"] = {
281250,
},
["Can't See Falstad (DNT)"] = {
281251,
281252,
},
["Test Spell Token - Enchantment (DNT)"] = {
281260,
},
["Ogro embajador"] = {
281266,
},
["Estufa de aceite yaungol"] = {
281286,
},
["Globo de luz jinyu"] = {
281288,
},
["Reproducir escena: Huida de piratas"] = {
281292,
},
["[DNT] The Secret Weapon"] = {
281294,
},
["Destrero de la Mano de plata"] = {
281296,
},
["Hozenizador"] = {
281302,
},
["Máscara de mono esquelética"] = {
281303,
},
["Crear plátano perfectamente maduro"] = {
281306,
},
["Desaparición de fase personal"] = {
281308,
284079,
},
["Puerto"] = {
281309,
281310,
281313,
281498,
},
["Doug Test - Rampage"] = {
281316,
},
["[DNT] Blood Gate Cinematic"] = {
281321,
},
["Cancel Client Scene (DNT)"] = {
281322,
},
["Vigor de vientos alisios"] = {
281329,
},
["Escena: Bote de escape - Similar a fuga de Flynn"] = {
281331,
},
["Trofeo más preciado: Ocultar a Cebo"] = {
281333,
},
["In Water"] = {
281334,
},
["Deadliest Cache: Desummon Sinker"] = {
281336,
},
["Conversation: Post Movie (Tides of War)"] = {
281343,
},
["Trash Event Outro Conversation"] = {
281345,
281346,
},
["Summon Admirer"] = {
281360,
281367,
281368,
},
["Achievement Complete [DNT]"] = {
281363,
315703,
315704,
315705,
315706,
315707,
315708,
316199,
316201,
316202,
316203,
316204,
316205,
316206,
316207,
316208,
316209,
316332,
316333,
317515,
317516,
317517,
317518,
317519,
1228445,
1228447,
1228452,
1228459,
1228466,
1229079,
1229080,
1229161,
1229163,
1229164,
1229398,
1229399,
1229400,
1229401,
1229404,
1229410,
1229411,
1229413,
1229415,
1229417,
1229419,
1229420,
1229428,
1229429,
1229431,
1229434,
1229435,
1229436,
1229438,
1229439,
1229440,
1229471,
1229701,
1229710,
1229712,
1230561,
1230562,
},
["Player Catcher: Teleport to Stormwind Keep"] = {
281364,
},
["Admirador"] = {
281372,
},
["On Jaina's Ship"] = {
281378,
},
["Cleanup: Loaded For Bear"] = {
281379,
},
["Farmhand Cleanup"] = {
281380,
},
["Larry Test Polymorph Morag Brute"] = {
281383,
},
["[DNT] Alpha State 0%"] = {
281387,
},
["Esperanza recuperada"] = {
281390,
},
["Eco de los drust"] = {
281392,
},
["Dread Volley"] = {
281393,
},
["Evento"] = {
281395,
308214,
442739,
1230108,
},
["Earth Burrow"] = {
281397,
},
["Portal: Dazar'alor"] = {
281402,
},
["Teletransporte: Dazar'alor"] = {
281404,
289283,
},
["Efecto de portal: Boralus"] = {
281405,
},
["Efecto de portal: Dazar'alor"] = {
281406,
},
["Battleboar Cleanup"] = {
281408,
},
["Brug Check"] = {
281417,
},
["Vinculación"] = {
281423,
312168,
318408,
318410,
321413,
321920,
326568,
},
["Vehículo - Cambiar a asiento 1"] = {
281427,
},
["Loose Sparks"] = {
281428,
},
["Destino de carga de salto"] = {
281430,
281431,
285890,
351891,
355946,
355952,
1245709,
},
["[DNT] Phase"] = {
281435,
410914,
410915,
411025,
411028,
411032,
411034,
411043,
411044,
411148,
411151,
465784,
1224557,
1245120,
1245138,
1253532,
1265126,
1265349,
1283800,
},
["[DNT] Area Trigger 2"] = {
281436,
},
["[DNT] Area Trigger 1"] = {
281437,
},
["[DNT] Cancel Aura - Phase"] = {
281443,
},
["Nothing"] = {
281447,
},
["Espíritus benevolentes"] = {
281470,
},
["[DNT] Validated Quest Accept"] = {
281471,
},
["Cosmetic Spawn - Shadow Portal In"] = {
281474,
},
["[DNT] Send Event Summon Boat"] = {
281477,
},
["[DNT] Malfurion Arrival"] = {
281478,
},
["[DNT] Boat to Fate's End Exclusion Aura"] = {
281480,
},
["[DNT] Boat to Fate's End Exclusion Aura Cancel and Update"] = {
281481,
},
["Reverberar"] = {
281482,
},
["Client Scene - DNT"] = {
281485,
281486,
281505,
},
["[DNT] Escape Fate's End"] = {
281487,
},
["[DNT] Clear Quest"] = {
281489,
1247659,
1251769,
1252221,
},
["Target Nearest Critter"] = {
281502,
},
["¡Detonación!"] = {
281510,
},
["Catalizador inestable"] = {
281514,
281515,
281516,
281517,
},
["Uldir Control Node - 01"] = {
281523,
},
["Uldir Control Node - 02"] = {
281524,
},
["Uldir Control Node - 03"] = {
281525,
},
["[DNT] Viq'Goth Attack Scene"] = {
281533,
},
["Cabeza parlante"] = {
281535,
281536,
1232168,
1232306,
1232307,
1232308,
},
["[DNT] Trogg Attack Scene"] = {
281537,
},
["[DNT] Trogg Defeat Scene"] = {
281538,
},
["[DNT] Play RTC: SLC"] = {
281540,
281612,
},
["Mejora de procesos"] = {
281543,
281797,
},
["Escrutinio de Landoi"] = {
281544,
281545,
},
["Epifanía de Landoi"] = {
281546,
},
["Gran compilación de trauma Ley"] = {
281547,
},
["Carro de despojos"] = {
281554,
},
["Indisputada"] = {
281561,
},
["Zul Spawn"] = {
281562,
},
["Training Dummy - Troll Female Mask"] = {
281565,
},
["[DNT] The Start of Something Good"] = {
281569,
},
["Elric Whalgrene Spawn (DNT)"] = {
281571,
},
["[DNT] Carrying Azerite"] = {
281572,
},
["[DNT] Interact"] = {
281575,
283855,
283856,
283857,
283858,
283859,
285447,
285449,
285450,
285456,
285458,
286153,
432693,
432862,
434322,
434325,
434327,
434330,
434627,
434628,
434630,
454561,
454562,
454563,
454565,
454566,
455218,
455355,
455358,
455365,
461454,
462497,
1307011,
1307260,
},
["Aprende Abrecaminos de Battle for Azeroth"] = {
281577,
284751,
},
["Blood Screen Effect"] = {
281578,
},
["Clear the Deck"] = {
281579,
},
["Start Shell Game [DNT]"] = {
281580,
},
["Agregando"] = {
281581,
336124,
417162,
417164,
417165,
417169,
456535,
456550,
456551,
456552,
456553,
456554,
456555,
456556,
456557,
456558,
456559,
456560,
456561,
456957,
456958,
456959,
456960,
456962,
456963,
456965,
456966,
456967,
456969,
456970,
456971,
456972,
456979,
456980,
456981,
456982,
456983,
456984,
456987,
456988,
456989,
456990,
456991,
456993,
456994,
456995,
456996,
456997,
456998,
456999,
457001,
457002,
457003,
457004,
457005,
457006,
457007,
457008,
464659,
464725,
464726,
464727,
474559,
474561,
474562,
474563,
474572,
474573,
474574,
474576,
474577,
474578,
474579,
474580,
474581,
474582,
474583,
474584,
474585,
474586,
474587,
474588,
474589,
474590,
474591,
474592,
474593,
474594,
474595,
474596,
474599,
474600,
474601,
474605,
474606,
474607,
474608,
474609,
474610,
474611,
474612,
474613,
474614,
474615,
474616,
474617,
474618,
474619,
474620,
474621,
474622,
474623,
474624,
474625,
474626,
474627,
474628,
474629,
1224959,
1224961,
1224962,
1224963,
1224964,
1224965,
1224967,
1224968,
1224970,
1224972,
1224973,
1224974,
1224978,
1224979,
1224981,
1224982,
1224983,
1224985,
1224988,
1224989,
1224990,
1224991,
1224993,
1224994,
1224995,
1224996,
1224998,
1225000,
1225001,
1225061,
1225062,
1225063,
1225064,
1225065,
1225066,
1225067,
1225068,
1225069,
1225070,
1225072,
1225073,
1225076,
1225077,
1225079,
1225080,
1225081,
1225082,
1225083,
1225084,
1225085,
1225087,
1225088,
1225089,
1225090,
1225091,
1225092,
1225093,
1248523,
1248525,
1248526,
1248527,
1248529,
1248531,
1248532,
1248551,
1248552,
1248553,
1248554,
1248555,
1248556,
1248557,
1248558,
1248559,
1248560,
1248561,
1248562,
1248564,
1248565,
1248566,
1248577,
1248578,
1248579,
1248580,
1248581,
1248582,
1248583,
1248584,
1248585,
1248586,
1248587,
1248588,
1248589,
1248590,
1248591,
1248592,
1248593,
1248594,
1256170,
1261812,
1261816,
1261817,
1261818,
1262069,
1262070,
1262071,
1262072,
1262113,
1262186,
1262188,
1262189,
1262268,
1262270,
1262271,
1262272,
1283695,
1288603,
1288604,
1288605,
1288606,
1288609,
1288610,
1288611,
1288612,
1288613,
1288614,
1288615,
1288616,
1288617,
1288618,
1288619,
1288620,
1315161,
1315163,
1315173,
1315184,
1315186,
1315188,
},
["Reclutar brutos"] = {
281582,
},
["Nazmir Stairs Scene"] = {
281583,
},
["BFA Launch Patch Magni Quest Launch"] = {
281585,
},
["Lanzahachas de la Horda"] = {
281594,
281596,
},
["¡Fin del espectáculo!"] = {
281601,
281602,
281603,
},
["Despejado"] = {
281604,
},
["La torre sin fin"] = {
281613,
},
["Ping Priscilla Outro"] = {
281622,
},
["Carry Goat (DNT)"] = {
281628,
},
["Drop Goat (DNT)"] = {
281630,
281631,
},
["Camarero"] = {
281632,
1218465,
},
["Anduin Throne Sit"] = {
281643,
},
["Esencia de batallador"] = {
281648,
281727,
281728,
281729,
281730,
281737,
281740,
281741,
281742,
281743,
281750,
281751,
281752,
281753,
281754,
281765,
281766,
281767,
281768,
281769,
281770,
281771,
281772,
281773,
281774,
283435,
283436,
283437,
283438,
283439,
283446,
283447,
283448,
283449,
283450,
283479,
283480,
283481,
283482,
283483,
283484,
283485,
283486,
283487,
283488,
285997,
286066,
286067,
286068,
286069,
296822,
306009,
306014,
306016,
306017,
306018,
306029,
306030,
306031,
306032,
306033,
306039,
306040,
306041,
306042,
306043,
306049,
306050,
306051,
306052,
306053,
306059,
306060,
306061,
306062,
306063,
308248,
308269,
309909,
309910,
309911,
309912,
309913,
309919,
309920,
309921,
309922,
309923,
309940,
309941,
309942,
309943,
309944,
},
["[DNT] Send Event"] = {
281650,
287587,
289504,
299684,
299691,
305376,
311606,
315059,
318302,
318304,
320710,
320722,
320744,
321151,
321798,
330501,
330535,
332288,
333034,
333195,
333308,
333664,
333849,
334024,
335201,
335781,
340789,
343865,
343879,
343920,
344377,
346473,
359151,
373855,
385681,
404469,
405635,
405636,
417025,
418109,
419461,
420037,
424307,
424309,
430530,
430630,
430955,
431216,
432360,
432456,
432553,
434393,
434498,
434881,
434915,
435013,
436042,
436046,
443646,
443941,
446754,
448240,
455383,
461485,
461491,
464982,
466046,
468118,
469245,
470234,
472001,
472606,
472607,
472673,
472877,
473830,
473907,
474660,
474673,
1224550,
1225417,
1226812,
1227915,
1227933,
1228160,
1231369,
1231457,
1231461,
1231464,
1234327,
1234349,
1236930,
1237311,
1241824,
1242506,
1242667,
1242888,
1251333,
1252426,
1259080,
1259081,
1261269,
1261270,
1261271,
1261272,
1261273,
1261274,
1264119,
1264759,
1265124,
1265757,
1266769,
1270269,
1277660,
1277678,
1277746,
1277834,
1278234,
1281424,
1281425,
1281427,
1281428,
1281429,
1282222,
1282573,
1285920,
1289668,
1293761,
1293999,
1296488,
1296524,
1297410,
1318288,
1323977,
},
["Lacayo de la Alianza"] = {
281653,
281656,
},
["Fusilero de la Alianza"] = {
281658,
281660,
},
["Sacerdote de la Alianza"] = {
281662,
281664,
},
["Caballero de la Alianza"] = {
281666,
281668,
},
["Reclutar tropas"] = {
281669,
},
["[DNT] Finale Summons"] = {
281673,
281674,
281675,
281676,
281677,
281678,
281679,
281680,
281682,
281683,
281684,
281685,
281686,
281687,
281688,
281805,
},
["Cosmetic Scene - Ships Attacking Daelin's Gate"] = {
281681,
},
["Silver Hand Dummy"] = {
281695,
},
["Fail Quest \"Cities in Dust\" [DNT]"] = {
281701,
},
["Escudo de Tormentas espiraladas"] = {
281702,
},
["Zul Jump Pad Visual [DNT]"] = {
281703,
},
["Esencia de devastación bélica"] = {
281708,
281731,
281732,
281733,
281734,
281745,
281746,
281747,
281748,
281749,
281755,
281756,
281757,
281758,
281759,
281760,
281761,
281762,
281763,
281764,
281775,
281776,
281777,
281778,
281779,
283452,
283453,
283454,
283456,
283457,
283463,
283464,
283465,
283466,
283467,
283468,
283469,
283470,
283471,
283472,
283473,
283474,
283475,
283477,
283478,
286022,
286024,
286070,
286071,
286072,
286073,
286074,
288770,
288771,
306013,
306019,
306021,
306022,
306023,
306034,
306035,
306036,
306037,
306038,
306044,
306045,
306046,
306047,
306048,
306054,
306055,
306056,
306057,
306058,
306064,
306065,
306066,
306067,
306068,
306104,
306105,
309914,
309915,
309916,
309917,
309918,
309924,
309925,
309926,
309927,
309928,
309945,
309946,
309947,
309948,
309949,
311093,
311094,
},
["Rastreador mortal de la geoda de trillium"] = {
281709,
},
["Force Cast Fail State Spells [DNT]"] = {
281710,
},
["Tajo Mortal"] = {
281711,
281712,
},
["Recompensa mortal"] = {
281713,
},
["Bilis repugnante"] = {
281720,
281721,
},
["Brisamarina"] = {
281723,
281724,
},
["Buscapolvos del capitán"] = {
281725,
},
["Faja de cadena de ancla"] = {
281726,
},
["Inquietud"] = {
281735,
281736,
281738,
281739,
281744,
},
["Flask of Invisibility (DNT)"] = {
281790,
},
["Módulo de precisión"] = {
281791,
},
["Capacitador de repetición"] = {
281792,
},
["Play Music (DNT)"] = {
281793,
290710,
290713,
290715,
290716,
291105,
294681,
318226,
318229,
318230,
318231,
318232,
359038,
369013,
373278,
388457,
407783,
413384,
413389,
413390,
425238,
464260,
},
["Artilugio de eficacia"] = {
281794,
},
["Circuito adaptador"] = {
281795,
},
["\"Cities in Dust\" Quest Accept [DNT]"] = {
281811,
},
["Under Cover of Darkness/The Imposter: Mod Stealth Level [DNT]"] = {
281836,
},
["Teleport out of building"] = {
281840,
},
["Vientos alisios"] = {
281841,
281842,
281843,
281844,
},
["El gran día de Bwonsamdi"] = {
281848,
},
["Root & Ignore Gravity [DNT]"] = {
281855,
},
["Bounds"] = {
281859,
},
["Boulder"] = {
281860,
281861,
281862,
281863,
},
["[DNT] Death Trigger"] = {
281867,
281869,
},
["7.0 Artifacts - Warlock Order Formation - Start Scenario - Backup Area Trigger Teleport [DNT]"] = {
281868,
},
["Mejora de silbato del maestro de vuelo: Frentes de batalla"] = {
281872,
},
["Soy un maestro de vuelo falso"] = {
281877,
291836,
},
["Test Pet"] = {
281878,
},
["Blood Troll Cannibalize (DNT)"] = {
281885,
},
["Sable de guerra negro sañoso"] = {
281887,
},
["Sable de guerra blanco sañoso"] = {
281888,
},
["Corcel óseo blanco sañoso"] = {
281889,
},
["Corcel óseo negro sañoso"] = {
281890,
},
["_JKL - Mod Stat Test [DNL]"] = {
281896,
},
["Salto a propulsión de Grizzek"] = {
281901,
281902,
281917,
281920,
281921,
281922,
},
["Carga de azerita"] = {
281906,
283371,
454437,
454438,
454439,
},
["Taunt Proc Aura"] = {
281908,
},
["Pez secreto"] = {
281910,
345099,
},
["Flagelos asesinos"] = {
281913,
281914,
},
["Cola para Costa Oscura"] = {
281915,
},
["Sombras de la cacería"] = {
281919,
},
["Aterrizaje superheroico"] = {
281923,
},
["Zepelín en llamas"] = {
281924,
},
["Ráfaga de fuego"] = {
281925,
298902,
298903,
299281,
338439,
368983,
377365,
377366,
377934,
422960,
424615,
428521,
1295681,
},
["Clima despejado"] = {
281929,
},
["Emboscada fatal"] = {
281932,
},
["Simio enfadado"] = {
281938,
},
["Cargando a Chibo"] = {
281941,
281945,
},
["Temeridad auténtica"] = {
281942,
},
["Rompebots"] = {
281944,
281947,
286455,
290091,
},
["Dejar a Chibo"] = {
281946,
},
["Minnow Vac - Spawn Fish"] = {
281948,
},
["Bala llameante"] = {
281949,
},
["Bofetada civilizada"] = {
281950,
},
["Cebo de cien brazas"] = {
281953,
293394,
},
["Descenso de pterrordáctilo"] = {
281954,
289674,
},
["FX - Test - Mind Blast + Stun"] = {
281957,
},
["FX - Test - Mind Blast + Stun (5 sec)"] = {
281958,
},
["Poder combinado"] = {
281959,
},
["Pez globo venenoso"] = {
281964,
281976,
281977,
281988,
},
["Desactivar mina terrestre"] = {
281966,
},
["Llamas tentadoras"] = {
281980,
281981,
281982,
281989,
281992,
281995,
},
["Pirañado"] = {
281983,
281984,
281985,
281990,
281996,
},
["Veneno de pez globo"] = {
281993,
},
["Chibo herido"] = {
281994,
},
["Player Cover Aura - Heal Ping"] = {
281997,
},
["Colisión curativa"] = {
281998,
284505,
},
["Mareas del alivio"] = {
281999,
1238147,
},
["Erics Test"] = {
282000,
},
["[DNT] Despawn and Slow Fall"] = {
282006,
282008,
},
["Volver a la pelea"] = {
282015,
},
["Flecha de amor"] = {
282024,
282027,
},
["Golpe de siniestra"] = {
282028,
},
["Pezuña férrea de Niuzao"] = {
282029,
},
["Golpe multidireccional"] = {
282030,
284028,
284064,
284065,
284066,
284067,
284068,
284069,
284074,
285672,
285818,
286995,
287308,
287310,
287312,
287314,
287943,
290069,
290070,
},
["Fuego en la niebla"] = {
282031,
288639,
},
["Círculo de hostilidad"] = {
282032,
284146,
284656,
284668,
290308,
},
["Dragón de jade"] = {
282033,
284155,
284157,
284159,
290721,
},
["Lanzafuego"] = {
282034,
},
["Fénix llameante"] = {
282040,
},
["Reflejos espirituales"] = {
282048,
284173,
284174,
284425,
284426,
284427,
284428,
},
["Exponer"] = {
282050,
282085,
432965,
435401,
438845,
1262501,
},
["No expuesto"] = {
282070,
},
["Martillo honrado"] = {
282073,
},
["Mazo divino"] = {
282074,
282077,
287439,
},
["Philip Carter Tracey - Send Event"] = {
282075,
},
["Avatar de la Luz"] = {
282078,
282091,
},
["Pacto de los loa"] = {
282079,
282080,
},
["Golpe desvestidor"] = {
282081,
},
["Combo bestial"] = {
282082,
289556,
},
["Machaque bestial"] = {
282083,
283078,
},
["Viscosidad pútrida"] = {
282084,
306806,
306807,
326176,
},
["BUMOMÁTICO 9000"] = {
282086,
282123,
282125,
286694,
377676,
377680,
383995,
383996,
},
["Sorbo"] = {
282087,
290290,
},
["Retazo de tela"] = {
282088,
},
["Martillo de venganza"] = {
282092,
282096,
282097,
282108,
282127,
282132,
},
["Dádiva del viento"] = {
282098,
288304,
288305,
290570,
},
["Tormenta despojante"] = {
282099,
282100,
282101,
282102,
282103,
},
["Daño de fuego periódico"] = {
282106,
},
["Cólera de Pa'ku"] = {
282107,
282109,
282118,
282827,
283690,
},
["Personificar héroe: Caballero de peste"] = {
282111,
},
["Venganza duradera"] = {
282112,
},
["Infiltrándose"] = {
282119,
303381,
303398,
327354,
},
["Restablecer poder alternativo"] = {
282120,
},
["Enfurecimiento abominable"] = {
282122,
},
["Carry Sack (Peasant)"] = {
282130,
},
["Ojos de lince"] = {
282133,
},
["Maleficio reptante"] = {
282135,
282136,
283193,
290572,
290573,
290610,
},
["Almizcle tentador"] = {
282137,
},
["Oferta atractiva"] = {
282138,
},
["A todo gas"] = {
282141,
},
["Propuesta titilante"] = {
282145,
},
["Podredumbre apestosa"] = {
282146,
322490,
322491,
322492,
329112,
329116,
341565,
},
["Evacuación de emergencia"] = {
282150,
},
["Rompedor de asedio divino"] = {
282154,
},
["Cólera de Gonk"] = {
282155,
282830,
290700,
},
["Piedra del Vacío"] = {
282158,
284684,
284716,
285885,
286764,
286765,
286766,
287240,
},
["Clamatempestades"] = {
282162,
284569,
284597,
285884,
286748,
286749,
286750,
287233,
291370,
291376,
291441,
291453,
},
["Brazales de satén de Combatiente atroz"] = {
282164,
282165,
282166,
},
["Cinturón de satén de Combatiente atroz"] = {
282168,
282169,
282170,
},
["Tridente del océano profundo"] = {
282171,
283088,
284768,
284769,
285883,
286688,
286689,
286690,
287237,
},
["WA Carry Log Stack (Upper Body Anim Kit)"] = {
282172,
1230804,
},
["Centinela kaldorei"] = {
282173,
282274,
},
["Pantalones de satén de Combatiente atroz"] = {
282175,
282176,
282177,
},
["Eco resonante"] = {
282181,
364690,
466505,
},
["Sabotear bombas de peste"] = {
282189,
},
["Misil rastreador megatómico"] = {
282190,
282212,
282213,
282215,
},
["Mitones de satén de Combatiente atroz"] = {
282191,
282192,
282193,
},
["Botas de satén de Combatiente atroz"] = {
282194,
282195,
282196,
},
["Llevar Bomba de peste"] = {
282197,
282232,
},
["Poción de las mareas"] = {
282198,
},
["Invocar a Spikey"] = {
282200,
},
["Abomination In Combat Spells"] = {
282201,
},
["Capa de satén de Combatiente atroz"] = {
282204,
282275,
282276,
},
["Exhausto"] = {
282207,
1244215,
1271205,
},
["Poción de la tempestad"] = {
282219,
},
["Pandaria Human Peasant Box Carry"] = {
282221,
},
["Poción de las tormentas"] = {
282224,
},
["Grant Abomination In Combat Spells"] = {
282226,
},
["Abomination Out of Combat Spells"] = {
282231,
},
["Arpón mareaoscura"] = {
282234,
282239,
282240,
},
["Simiagonizante 3000"] = {
282236,
282247,
},
["WA Carry Bomb Thunder Hold New Peasant"] = {
282237,
},
["Lanzamiento de Bomba de peste"] = {
282238,
},
["Simiagonizar"] = {
282243,
},
["Empujar vagoneta"] = {
282244,
459047,
459048,
},
["Aterrizaje forzado"] = {
282245,
283394,
287796,
287797,
321035,
321036,
321090,
428775,
435457,
435513,
435514,
435737,
435742,
435761,
435763,
},
["Drew's Test Spell"] = {
282246,
},
["Arquero kaldorei"] = {
282251,
282267,
},
["Cazador kaldorei"] = {
282253,
282273,
},
["Druida de la rama"] = {
282256,
282272,
},
["Alquimista Renegado"] = {
282258,
282279,
},
["Lancero Renegado"] = {
282260,
282280,
},
["Guardia de la muerte de los Renegados"] = {
282262,
282282,
},
["Tiromortal Renegado"] = {
282265,
282283,
},
["Keeper of the Grove Out of Combat Spells"] = {
282266,
},
["Keeper of the Grove In Combat Spells"] = {
282268,
},
["Arco de Combatiente atroz"] = {
282277,
282278,
282281,
},
["Personificar héroe: Protector de la arboleda"] = {
282284,
},
["Guardabrazos de malla de Combatiente atroz"] = {
282287,
282288,
282289,
},
["Guardarrenes de malla de Combatiente atroz"] = {
282290,
282291,
282292,
},
["Orbe mareaoscura"] = {
282294,
282295,
},
["Abominable Enrage Ready"] = {
282297,
},
["Árbol de la Vida"] = {
282298,
},
["Invocar Quimera kaldorei"] = {
282300,
},
["Quimera kaldorei"] = {
282301,
282304,
},
["Leotardos de malla de Combatiente atroz"] = {
282302,
282303,
282305,
},
["Guanteletes de malla de Combatiente atroz"] = {
282306,
282307,
282308,
},
["Botines de malla de Combatiente atroz"] = {
282309,
282310,
282311,
},
["Guardabrazos de cuero de Combatiente atroz"] = {
282312,
282313,
282314,
},
["Guardarrenes de cuero de Combatiente atroz"] = {
282318,
282319,
282320,
},
["Leotardos de cuero de Combatiente atroz"] = {
282321,
282322,
282323,
},
["Guanteletes de cuero de Combatiente atroz"] = {
282324,
282325,
282326,
},
["Botines de cuero de Combatiente atroz"] = {
282327,
282328,
282329,
},
["Raíces asfixiantes"] = {
282332,
},
["Bolsa de bombas de humo"] = {
282333,
282350,
},
["Limpieza de bombas de humo"] = {
282335,
},
["Forma de gigante de mar"] = {
282336,
287619,
},
["Cuadrilátero del botín - Ronda 1 - Introducción"] = {
282337,
282338,
282339,
282340,
282341,
282342,
},
["Bastón intuitivo de Combatiente atroz"] = {
282343,
282344,
282345,
},
["Guardián de infantería"] = {
282348,
},
["Transform Visual"] = {
282352,
298529,
},
["Abomination: Summon Vehicle"] = {
282355,
},
["Usar armas de la nave"] = {
282357,
},
["Liberación de presión"] = {
282362,
473245,
},
["Invocar grifo de Valiente"] = {
282366,
282369,
},
["Proudmore Gryphon - Exit at Ship"] = {
282367,
},
["Tónico maravilloso de Miriam"] = {
282368,
},
["Personificar héroe: Abominación"] = {
282374,
},
["Proudmore Gryphon - Exit at Target"] = {
282375,
},
["Cosmetic - Ice Bridge"] = {
282376,
},
["Simio enfurecido"] = {
282379,
},
["Simio furioso"] = {
282380,
},
["Guja de centinela"] = {
282381,
284213,
290163,
290164,
290174,
},
["Forma de bruja naga"] = {
282383,
},
["Tajo mental"] = {
282384,
},
["Forma de makrura"] = {
282385,
287686,
},
["Explosión afótica"] = {
282386,
283524,
},
["Forma de pirata cangrejo"] = {
282387,
287613,
},
["Cazadora"] = {
282388,
},
["Servogarras"] = {
282393,
282394,
},
["Colisión del Vacío"] = {
282395,
282398,
282403,
282405,
282407,
282409,
282413,
282416,
282417,
282418,
282419,
285408,
285409,
285410,
285411,
285412,
285413,
285414,
285415,
285416,
285417,
285418,
292962,
292965,
293967,
293968,
293969,
418318,
418350,
1251754,
1258838,
1260207,
},
["Aportar hierro"] = {
282396,
282455,
282457,
282461,
282492,
282501,
282529,
282971,
},
["Proclama fúnebre"] = {
282399,
282412,
},
["Escudo de fuerza gnómico"] = {
282401,
},
["Pulso de chispas"] = {
282406,
282408,
284283,
289226,
289228,
289232,
289233,
},
["Tocado por la muerte"] = {
282415,
},
["Combat Phase Aura"] = {
282421,
353039,
},
["Escamas de tormenta"] = {
282422,
282436,
283678,
283687,
},
["Repollo verde maduro"] = {
282426,
},
["Vegetales sabrosos"] = {
282429,
},
["Garras punzantes"] = {
282444,
289560,
1244632,
},
["Entrenar tropas"] = {
282445,
284910,
},
["Cólera de Kimbul"] = {
282446,
282447,
282597,
282834,
283500,
283508,
283691,
290617,
},
["Invocar bombabots de mecha corta"] = {
282460,
282554,
282555,
282556,
},
["Shadowy Ghost Visual State, Purple"] = {
282464,
299145,
},
["Synchronous Thread - Aura"] = {
282465,
},
["Estallido vudú"] = {
282467,
282468,
282469,
282471,
},
["Invocar grifo del Cresta de la Ola"] = {
282470,
282600,
},
["Wavecrest Gryphon - Exit at Target"] = {
282472,
282601,
290064,
},
["Reparación del tiempo"] = {
282473,
},
["Altar de Ancianos"] = {
282478,
282849,
},
["Lanzas"] = {
282481,
1288800,
1293620,
},
["Aceleración cronal"] = {
282482,
},
["Esporas de arboleda"] = {
282483,
},
["Tajo incapacitante"] = {
282484,
284221,
},
["Muñeco de práctica Ub3r-mejorado"] = {
282485,
},
["Solicitar tropas"] = {
282494,
},
["Efecto de portal: Exodar"] = {
282497,
},
["Portal: Exodar"] = {
282498,
},
["Ping Assassin"] = {
282504,
},
["Regreso temporal"] = {
282505,
282506,
},
["Sujeción de vid"] = {
282507,
},
["CK Test Heartbeat Buff"] = {
282510,
},
["Miranda's Test Aura"] = {
282512,
},
["Portal temporal"] = {
282513,
411957,
1220764,
},
["Semblante del más allá"] = {
282515,
287817,
},
["Ub3r aliento"] = {
282516,
},
["Eco aterrador"] = {
282517,
},
["Invocar Ub3r C3ntinela MK X8.0"] = {
282519,
},
["Espectro mortal"] = {
282523,
282526,
},
["Convergencia del Vacío"] = {
282524,
},
["¡Invención!"] = {
282525,
282539,
282591,
298196,
298221,
},
["Potenciación de la muerte"] = {
282533,
344625,
344626,
344629,
},
["Synchronous Thread - Mend Rift - Effect"] = {
282534,
294228,
},
["Agente de aniquilación"] = {
282540,
},
["Embate letal"] = {
282543,
282544,
},
["Eco mortal"] = {
282545,
},
["Iron Stores - Can Collect"] = {
282550,
},
["Temblor del Vacío"] = {
282552,
},
["Armería"] = {
282557,
285157,
},
["Heraldo oscuro"] = {
282561,
},
["Promesas de poder"] = {
282562,
282566,
287770,
},
["Olvidar vendas de primeros auxilios - Falta sastrería"] = {
282563,
},
["Olvidar antídotos de primeros auxilios - Falta alquimia"] = {
282564,
},
["Demencia lunar"] = {
282574,
},
["Invocar cañón de asedio"] = {
282575,
318237,
},
["Wood Stores - Can Collect"] = {
282576,
},
["Depósitos de recursos"] = {
282577,
},
["Error - Too Much Wood"] = {
282579,
},
["Summon Siege Cannon - Aura"] = {
282580,
},
["Error - No Wood to Collect"] = {
282581,
},
["Resplandor de fogata"] = {
282583,
},
["Trampa de las sombras"] = {
282584,
},
["Resplandor de Delormi"] = {
282587,
},
["Asalto cerebral"] = {
282589,
285154,
},
["Summon Siege Cannon - Aura - Cancel"] = {
282593,
},
["Cosmetic - ChannelCastDirected Breakable (With Arcane)"] = {
282595,
},
["Altar"] = {
282598,
285156,
},
["Tromba de bombas de peste"] = {
282602,
282612,
},
["Portal: Camino Antiguo de Mercaderes"] = {
282603,
},
["Bengala de azerita inestable"] = {
282604,
},
["Olvidar lufa emplumada - Falta sastrería"] = {
282606,
},
["Árbol de las Edades"] = {
282607,
},
["Árbol de la Eternidad"] = {
282608,
},
["Revelación tétrica"] = {
282617,
282619,
282623,
},
["Testigo del final"] = {
282621,
283540,
291580,
291582,
},
["Explosión de azerita inestable"] = {
282624,
},
["Invocar a Llamarada"] = {
282626,
},
["Forma incompleta"] = {
282630,
361934,
362020,
},
["Búho brillante"] = {
282662,
282663,
},
["Gear Pile Effect"] = {
282665,
},
["Pacto de los inquietos"] = {
282675,
},
["Unlearn Inscription Recipes - Draenor Inscription Not Learned (DNT)"] = {
282677,
},
["Destrero kultirano"] = {
282682,
},
["Galope de la arboleda"] = {
282687,
},
["Restaurar el tridente"] = {
282688,
},
["Quemadura de azerita"] = {
282691,
},
["Armadura de escarcha"] = {
282692,
287392,
303400,
431771,
433212,
433213,
433214,
436528,
},
["Synchronous Thread - Mend Rift - Visual"] = {
282697,
},
["Encuentra la reliquia del océano"] = {
282698,
282712,
282714,
},
["Lanzar relámpago"] = {
282700,
282706,
},
["Enlistar soldado"] = {
282701,
282704,
},
["Void Stone Combat Area"] = {
282705,
},
["Breathe Deep Marker Buff"] = {
282707,
},
["Invocar globo de Crujebum"] = {
282708,
},
["Guarida pirata"] = {
282711,
},
["Gas de polinización"] = {
282713,
},
["Hacia la daga"] = {
282717,
},
["Portal de las sombras"] = {
282718,
297663,
1301482,
1302195,
1303497,
},
["Usar el portal"] = {
282722,
282987,
},
["Taxi Path Test"] = {
282725,
},
["Portando un estandarte de guerra de la Horda"] = {
282732,
299384,
},
["Breathe Deep Marker Periodic"] = {
282733,
},
["Breathe Deep Marker Search"] = {
282734,
},
["Revestimiento de añublo"] = {
282735,
},
["Cólera de los loa"] = {
282736,
},
["Energy Tracker"] = {
282737,
282745,
282747,
282749,
282752,
},
["Zanchul Seance Phase"] = {
282739,
},
["Local Transportation - Boralus [DNT]"] = {
282740,
},
["Coraza umbría"] = {
282741,
284722,
286771,
295179,
295271,
1251586,
1258176,
1260199,
1291714,
},
["Tormenta de aniquilación"] = {
282742,
282743,
284583,
284601,
286754,
286755,
},
["Local Transportation - Zuldazar [DNT]"] = {
282744,
},
["El entramado del tiempo"] = {
282746,
},
["Vara de encantamiento de Iwen"] = {
282748,
287494,
},
["Custodia de las profundidades"] = {
282750,
283066,
283070,
283075,
283092,
284772,
284801,
284803,
284804,
284806,
286696,
286698,
286701,
286704,
292650,
292653,
292675,
},
["Hechizos fuera de combate de dragón feérico"] = {
282754,
},
["Personificar héroe: Dragón feérico"] = {
282756,
},
["Hechizos en combate de dragón feérico"] = {
282757,
},
["Altar Combat Area"] = {
282758,
},
["Estandarte de guerra de la Horda (pequeño)"] = {
282759,
},
["Bombas listas"] = {
282760,
},
["Bombas esfumadas"] = {
282761,
282762,
},
["Escupitajo lunar"] = {
282763,
},
["Aturdimiento de gólem inerte"] = {
282764,
},
["Reencantamiento de vigía de las mareas"] = {
282765,
},
["Animar escombros"] = {
282767,
},
["Luz lunar calma"] = {
282768,
},
["Encantar vigía de las mareas"] = {
282769,
},
["Abrazo oceánico"] = {
282770,
282777,
282788,
282940,
},
["Pellejo de naga"] = {
282771,
298441,
298442,
298461,
298466,
300789,
300797,
300800,
301076,
},
["Disparo de tanque"] = {
282776,
},
["Cover Spell"] = {
282783,
282791,
283571,
283763,
},
["Cortando"] = {
282784,
327194,
},
["Permanent Feign Death (Stun, Untrackable, Immune, Special Visual)"] = {
282787,
},
["Activar Cólera de Pa'ku"] = {
282789,
},
["Quitar estandarte"] = {
282790,
},
["Loa Wrath Controller"] = {
282792,
},
["Trigger Akunda's Wrath"] = {
282793,
},
["Administrar curatodo"] = {
282794,
},
["Curatodo volátil"] = {
282796,
287420,
},
["Defender - Has Discovered Attacker's Portal Camp"] = {
282797,
},
["Luz feérica"] = {
282798,
},
["Vuelo de los feéricos"] = {
282799,
},
["Blindaje de platino"] = {
282801,
299869,
},
["Vasija grabada de Combatiente atroz"] = {
282803,
282804,
282805,
},
["Descombobulador de Combatiente atroz"] = {
282806,
282807,
282808,
},
["Destructor de aceromenta de Combatiente atroz"] = {
282809,
282810,
282811,
},
["Angustia cercenada"] = {
282812,
282813,
282814,
282817,
},
["Devorar pensamientos"] = {
282818,
282819,
318771,
},
["Fuego - Cosmético grande"] = {
282821,
},
["Invocar a Pa'ku"] = {
282822,
},
["Grito de los caídos"] = {
282823,
286060,
286077,
286164,
286168,
286209,
286211,
286212,
286213,
},
["Hombre sigiloso 55 robado"] = {
282824,
},
["Resguardo de electrochoque goblin"] = {
282826,
},
["Invocar mina reptante"] = {
282829,
285728,
287343,
287349,
287350,
287373,
287374,
287375,
287376,
287433,
287434,
287435,
287436,
470541,
470547,
470558,
470559,
},
["Caminata vigorizante"] = {
282832,
},
["[REUSE ME] MTMM"] = {
282836,
},
["Crawler Mine - Abandon Vehicle"] = {
282837,
285734,
},
["Construir lanzagujas"] = {
282838,
},
["Silbato de huérfano kultirano"] = {
282840,
},
["Armadura ártica"] = {
282841,
287282,
287284,
287418,
},
["Invocar taumaturgo de Akunda"] = {
282846,
},
["Harpoon Launcher - Naga Visual"] = {
282848,
},
["Attacker - Has Gone Through Portal"] = {
282850,
},
["Cetro de hechicería de Combatiente atroz"] = {
282851,
282855,
282857,
},
["Darktide Cannon Death"] = {
282852,
},
["Summon Crawler Mine - Aura"] = {
282856,
},
["Arma de asta de Combatiente atroz"] = {
282859,
282860,
282861,
},
["Faca de Combatiente atroz"] = {
282862,
282863,
282864,
},
["Hoja de hechizo de Combatiente atroz"] = {
282865,
282866,
282867,
},
["Azotacubiertas de Combatiente atroz"] = {
282868,
282869,
282870,
},
["Alfanje de Combatiente atroz"] = {
282871,
282872,
282873,
},
["Bombardeo de gujas"] = {
282875,
282877,
282880,
282881,
282882,
282883,
282884,
282885,
282890,
282891,
282892,
283312,
284334,
288042,
288043,
288044,
},
["Escudo de Combatiente atroz"] = {
282876,
282878,
282879,
},
["Colapso abisal"] = {
282886,
284809,
},
["Bloqueador de minas"] = {
282888,
},
["Guardabrazos de placas de Combatiente atroz"] = {
282889,
283237,
283238,
},
["Arrojar piedra"] = {
282893,
408888,
424328,
465337,
465338,
1214711,
},
["Summon Crawler Mine - Aura - Bridge Approach"] = {
282897,
},
["Portal disponible"] = {
282899,
},
["Destrozador de pistones"] = {
282900,
282942,
282943,
},
["Carry Stone"] = {
282906,
},
["Capture Point Credit"] = {
282911,
334875,
},
["Reliquia de antigüedad"] = {
282912,
283157,
},
["Armonía de la tormenta"] = {
282915,
393359,
},
["Armonía oceánica"] = {
282916,
},
["¡Hasta el borde!"] = {
282917,
},
["Invocar a Dori'thur"] = {
282919,
282920,
},
["Trigger Gonk's  Wrath"] = {
282922,
},
["No se toca"] = {
282924,
},
["Cancelar Dori'thur"] = {
282925,
},
["Emoción de rugido"] = {
282927,
},
["Flavor Spell"] = {
282928,
},
["Destrozar azerita"] = {
282929,
282933,
282956,
282958,
282959,
282960,
282961,
},
["Ejemplo"] = {
282930,
363587,
},
["Invocar a la tejedora de tiempo Delormi"] = {
282931,
},
["La tejedora de tiempo Delormi está cerca"] = {
282932,
},
["Trigger Kimbul's  Wrath"] = {
282937,
283523,
},
["Llamas de castigo"] = {
282939,
283063,
287513,
287659,
},
["Invocar cofre de azerita"] = {
282941,
},
["Our War Continues Kill Credit"] = {
282948,
},
["Dar carta"] = {
282950,
},
["Saboteador cerca"] = {
282951,
},
["Inspeccionando..."] = {
282953,
282954,
282955,
},
["Noteocultes 2000"] = {
282957,
},
["Revelar espías: activado"] = {
282967,
},
["Liberación del océano"] = {
282968,
},
["Llevar cajones"] = {
282973,
454194,
470659,
470660,
},
["La Ub3r-Llave"] = {
282975,
},
["Aura cronal"] = {
282977,
},
["Always Fail Aura"] = {
282984,
},
["Invocar vándalo goblin"] = {
282988,
},
["Goblin Hellion - Exit at Target"] = {
282989,
},
["Invocar murciélago de montar"] = {
282990,
},
["Invocar a Oxi Pinzamar"] = {
282991,
282992,
},
["Invocar a Russell, el bardo"] = {
282993,
282994,
},
["Tromba melódica"] = {
282995,
282996,
},
["Invocar a Erma Milforth"] = {
282997,
282998,
},
["Anim Replacement - New Drunk"] = {
282999,
},
["Correa de ravasaurio"] = {
283000,
},
["Portal Effect: Suramar Jeweled Estate"] = {
283001,
},
["On Deck Cosmetic"] = {
283003,
},
["Invocar centinela de perímetro reconfigurado"] = {
283007,
},
["Chapoteo"] = {
283017,
283018,
1217496,
},
["Rocío de salmuera"] = {
283024,
283064,
},
["Trigger On Deck Cosmetic"] = {
283028,
283029,
283030,
283031,
284600,
284603,
},
["Store Combat Area"] = {
283034,
},
["Eyección a cohete"] = {
283038,
1217190,
},
["Activador de salida de sombra infinita de Delormi"] = {
283047,
},
["Invocar a Hades Prescott"] = {
283057,
283058,
},
["Unholy Aura"] = {
283060,
},
["Frenesí de tenazas"] = {
283067,
283072,
467021,
},
["Phasing Aura"] = {
283068,
},
["Fuego megatómico"] = {
283069,
},
["Invocar falla temporal"] = {
283074,
},
["Haz descombobulador"] = {
283076,
},
["Serruchando madera"] = {
283079,
},
["Escudo de sal marina"] = {
283080,
},
["Portal Effect: Northrend Bronze Dragonshrine"] = {
283081,
},
["Orden a cañoneros"] = {
283082,
283083,
},
["Cañoneros de la Horda en espera"] = {
283084,
},
["Ub3r-Módulo: Muñeco de entrenamiento"] = {
283094,
},
["Increase Size - Cosmetic"] = {
283095,
426033,
449967,
},
["Ub3r-Módulo: Bombabots de mecha corta"] = {
283098,
283399,
},
["Canalización de tejedora de tiempo Delormi"] = {
283099,
},
["Ub3r-Módulo: C3ntinela MK X8.0"] = {
283100,
},
["Cabeza de tridente"] = {
283101,
284416,
},
["Asta de tridente"] = {
283102,
284417,
},
["Sosteniendo saco del tesoro + bandera pirata (vulpera macho)"] = {
283103,
},
["Explosión de meca"] = {
283113,
},
["Pistola rostizadora de Ventura y Cía."] = {
283117,
283118,
},
["Personificar héroe: Alma en pena"] = {
283121,
},
["Banshee Out of Combat Spells"] = {
283122,
},
["Banshee In Combat Spells"] = {
283123,
},
["Tormenta ensordecedora"] = {
283124,
},
["Arrojar grog"] = {
283125,
283138,
},
["Gemido letal"] = {
283127,
283129,
286919,
286920,
286947,
287101,
287102,
},
["Plantando bomba de azerita"] = {
283128,
},
["Erupción sepulcral"] = {
283130,
},
["Aumento de portal temporal"] = {
283131,
},
["Reducción de portal temporal"] = {
283132,
},
["Pulso de los inmortales"] = {
283136,
},
["Potenciar reliquia"] = {
283139,
283141,
},
["Fuerza de los Nacetumbas"] = {
283140,
},
["Brazo magnético"] = {
283143,
283146,
283534,
283551,
295699,
305278,
305281,
},
["En cubierta"] = {
283144,
},
["Portal Effect: Boralus"] = {
283145,
},
["Ímpetu angustioso"] = {
283147,
},
["Invocar girocóptero de la Alianza"] = {
283148,
283162,
},
["Montar Quimera"] = {
283150,
},
["Marca de los Nacetumbas"] = {
283151,
283152,
},
["Alliance Gyro Copter - Exit at Target"] = {
283158,
},
["Montar prole de grifo"] = {
283160,
},
["Cangrejo gigante"] = {
283161,
283164,
},
["Ametralladora de bote fluvial"] = {
283165,
283166,
},
["Canalización de preportal de tejedora de tiempo Delormi: Cavernas del Tiempo"] = {
283168,
},
["Marcar a tejedora de tiempo Delormi - Activar canal"] = {
283169,
},
["Marcar a tejedora de tiempo Delormi - Desactivar canal"] = {
283170,
},
["Montar a Misha"] = {
283171,
283172,
},
["Summon Rexxar  (DNT)"] = {
283175,
},
["Summon Zelling   (DNT)"] = {
283176,
},
["Canalización de 3 segundos de tejedora de tiempo Delormi"] = {
283177,
},
["Ride Misha  (DNT)"] = {
283178,
},
["Salto relámpago"] = {
283182,
283183,
283184,
1287954,
1287970,
},
["Puñado de hachas"] = {
283186,
283203,
283205,
},
["Golpe de molienda"] = {
283188,
},
["Leyendo pergamino"] = {
283191,
430024,
},
["Granos utilizados"] = {
283192,
286161,
},
["Kill Credit: Declaration Witnessed"] = {
283194,
},
["Conversación: Declaración"] = {
283195,
},
["Demora"] = {
283197,
332778,
345449,
415243,
439107,
461613,
469599,
},
["Cancelar conversación: Declaración"] = {
283198,
},
["Fermentación"] = {
283199,
286117,
286167,
},
["Cuerda marinera"] = {
283200,
283201,
283204,
},
["Salir"] = {
283202,
284794,
284795,
287486,
302724,
363652,
363653,
370684,
370685,
392327,
404786,
404798,
423793,
469212,
1226554,
1239286,
1249798,
1252129,
1253288,
1262407,
1262617,
1285790,
1285792,
},
["Azerite Missile Blast (DNT)"] = {
283210,
},
["Explosión de azerita dirigida"] = {
283213,
283214,
283220,
283221,
283224,
},
["Posición de defensa"] = {
283216,
1235831,
},
["Sostener llama morada"] = {
283217,
284718,
},
["¡Berrido de convocación!"] = {
283222,
283223,
305509,
305510,
},
["Personificar héroe: Dríade"] = {
283225,
},
["Hechizos fuera de combate de la Dríade"] = {
283226,
},
["Hechizos en combate de la Dríade"] = {
283227,
},
["Conversación: Instrucciones"] = {
283228,
},
["Infusión de Bwonsamdi"] = {
283232,
},
["Veneno de los bosques"] = {
283233,
},
["Lanza glauca"] = {
283234,
},
["La mano del mar"] = {
283235,
284525,
},
["Guardarrenes de placas de Combatiente atroz"] = {
283239,
283240,
283241,
},
["Grebas de placas de Combatiente atroz"] = {
283242,
283243,
283244,
},
["Guanteletes de placas de Combatiente atroz"] = {
283245,
283247,
283248,
},
["Anims: Stand/Run/Fly/Swim/Walk/Sprint -> Hover"] = {
283246,
},
["Botas de placas de Combatiente atroz"] = {
283249,
283250,
283251,
},
["Conversación: De huelga"] = {
283253,
},
["Bote a Muelle Puntanzuelo"] = {
283254,
283607,
},
["Azerita - Botín pobre"] = {
283255,
},
["Canalización de médico brujo"] = {
283256,
},
["Canalización de caminaespíritus"] = {
283257,
},
["Vides machacadoras"] = {
283258,
},
["Cangrejo espeluznante"] = {
283261,
},
["Rp Credit"] = {
283263,
289993,
290041,
290098,
290202,
290252,
290306,
290309,
291568,
291955,
294591,
},
["Rp Event Trigger"] = {
283265,
},
["Exit Iron Star (Teleport)"] = {
283267,
},
["Hechizos de estrella de hierro"] = {
283268,
},
["Seance - Zanchul"] = {
283269,
283270,
},
["Apply Phase"] = {
283273,
283533,
290887,
293978,
293979,
293981,
356700,
},
["Poderío de la naturaleza"] = {
283277,
},
["Llamado de la naturaleza"] = {
283278,
283279,
359844,
361582,
361641,
361709,
361712,
362753,
362754,
},
["Cosmetic - Sethrak Wear Radar Dish Helm"] = {
283281,
},
["Canalización de sacerdotisa maléfica"] = {
283283,
},
["Invocar al consejero Belgrum"] = {
283284,
},
["Taxi Nodes"] = {
283288,
},
["Mantener invocación de consejero Belgrum"] = {
283289,
},
["Throw Fight Credit"] = {
283292,
},
["Enable Aura (DNT)"] = {
283295,
283296,
283297,
283387,
283389,
287789,
},
["Invocar pterrordáctilo entrenado"] = {
283313,
283317,
},
["Bien equipado"] = {
283315,
},
["Cangrejo coronado"] = {
283316,
},
["Boatride Credit"] = {
283319,
},
["Montar M.I.D.A.S.-G"] = {
283322,
283325,
283334,
283335,
283340,
283360,
283361,
283881,
283882,
283886,
284694,
284695,
284755,
285182,
285183,
},
["Tormenta cuántica"] = {
283323,
283344,
},
["Vuelo acuático"] = {
283328,
283346,
283357,
},
["Empujar flecha"] = {
283329,
},
["Bolso de reyerta"] = {
283330,
},
["Volando a Drustvar"] = {
283331,
292469,
},
["Iron Star Area Trigger - Damage"] = {
283332,
},
["Favor de la Lady almirante"] = {
283339,
},
["Player Credit Aura"] = {
283343,
316670,
},
["Vendando"] = {
283345,
285202,
343928,
344309,
354656,
361386,
390292,
440056,
441147,
},
["Viaje en dracohalcón"] = {
283348,
285614,
},
["Hoja ligera"] = {
283349,
},
["Brinco vivaz"] = {
283353,
},
["Bolso de luchador - Ingeniería GG"] = {
283354,
},
["Bolso de luchador - Lord Sylysthrel"] = {
283364,
},
["Bolso de luchador - Xan-Sallish"] = {
283365,
},
["Inquisidor Notley"] = {
283366,
},
["Corazón de espinas"] = {
283368,
283370,
284554,
},
["Void Monster Visual"] = {
283369,
},
["Visión de las sombras"] = {
283372,
323342,
422392,
1291081,
},
["Arremetida de Misha"] = {
283373,
283641,
},
["Pisotón de azerita"] = {
283374,
283382,
283385,
},
["Invocar a Augustus Hawks"] = {
283378,
283379,
},
["Masacre de azerita"] = {
283395,
283396,
},
["Ub3r-Módulo: Ub3r C3ntinela MK X8.0"] = {
283401,
},
["Ub3r-Módulo: Muñeco de práctica Ub3r-mejorado"] = {
283403,
},
["Explosión de gigavoltios"] = {
283411,
288806,
288810,
},
["Aviash - Exit at Target"] = {
283415,
290088,
},
["Teletransporte al Estudio de Madoran"] = {
283416,
},
["Teletransporte a Antigua Forjaz"] = {
283418,
},
["Máximo impulso"] = {
283421,
283422,
283565,
283593,
},
["Send Trigger 42"] = {
283428,
},
["Pericia en ingeniería"] = {
283430,
},
["Invocar cartel"] = {
283455,
291486,
354894,
},
["Vulnerabilidad a la plaga"] = {
283495,
},
["Fiebre de escarcha"] = {
283499,
292493,
314859,
1235371,
},
["Llave inglesa goblin robada"] = {
283502,
},
["Espíritus afligidos"] = {
283504,
},
["Reparar vehículo de asedio"] = {
283506,
},
["Arrojar bollo de grano ámbar."] = {
283511,
},
["Potenciar a Xal'atath"] = {
283517,
},
["Visual de salida de Delormi infinita"] = {
283519,
},
["Asolar de mano izquierda"] = {
283522,
1264083,
},
["Golpe de escarcha de mano izquierda"] = {
283530,
},
["Transición del Vuelo Infinito"] = {
283531,
},
["Forma de alce"] = {
283536,
425281,
1303884,
},
["Forma de ave"] = {
283537,
},
["Forma de foca"] = {
283539,
},
["Canalización de Delormi infinita"] = {
283545,
},
["Portal Effect: Dazar'alor"] = {
283546,
},
["Muerte definitiva"] = {
283548,
},
["Frontal Area Trigger"] = {
283549,
290295,
},
["Canalización de Delormi infinita (3 S)"] = {
283550,
},
["Eyección"] = {
283553,
283592,
283601,
283624,
284704,
284706,
284708,
284710,
284711,
285037,
},
["Guadaña de escarcha"] = {
283556,
372331,
1230930,
1230933,
1237388,
1237652,
},
["Sable sagrado"] = {
283572,
283573,
},
["Frost Nova Credit"] = {
283575,
},
["Time Portal Despawn"] = {
283577,
},
["Clone Jaina Passenger"] = {
283581,
},
["frost nova cosmetic"] = {
283589,
283591,
},
["Montar Girocóptero"] = {
283594,
283599,
},
["Invocar a Jaina para viajar en bote"] = {
283603,
},
["Eliminar mantener invocaciones"] = {
283605,
},
["Cometa de dragón planeador"] = {
283613,
},
["Check if part 4 quests have all been accepted"] = {
283615,
},
["Martillo de justicia"] = {
283618,
361625,
389270,
1219295,
},
["Silbato de huérfano zandalari"] = {
283620,
},
["Sparring Ping"] = {
283622,
283632,
},
["Ráfaga divina"] = {
283626,
},
["Desconcertado"] = {
283640,
441224,
460927,
},
["Fe cegadora"] = {
283650,
283651,
},
["Volteador accionado por resortes"] = {
283653,
},
["Salto arrollador"] = {
283654,
283657,
291327,
},
["_JKL - SQL Helper 2"] = {
283656,
},
["Invocar cruzado forjaoscura"] = {
283663,
},
["Invocar discípulo consagrado"] = {
283664,
},
["Ataque de todas las unidades"] = {
283666,
},
["Tempestad carmesí"] = {
283668,
1247227,
},
["Piedra del Vacío encontrada"] = {
283669,
},
["Sello de rectitud"] = {
283682,
343110,
343111,
},
["Bramido de la Quimera"] = {
283683,
283684,
},
["Cólera de Akunda"] = {
283685,
283692,
286811,
286821,
},
["Sello de pureza"] = {
283686,
},
["Aleteo veloz"] = {
283688,
289072,
},
["Teleport Ulduar"] = {
283696,
},
["Resaca makariana"] = {
283701,
},
["Summon Targets"] = {
283704,
283707,
283725,
283758,
},
["Peón de rango 2"] = {
283705,
},
["Sello de amparo"] = {
283709,
283780,
},
["Peón sénior"] = {
283710,
},
["Peón jefe"] = {
283711,
},
["Muerte ígnea (repulsión)"] = {
283722,
360037,
},
["Globo de caballo"] = {
283740,
},
["Globo de múrloc"] = {
283741,
},
["Globo de lobo"] = {
283744,
},
["Cosmetic - MountFlightIdle"] = {
283756,
},
["Guarida de Peones"] = {
283761,
},
["Controlando un cañón"] = {
283765,
},
["Ping Arthas"] = {
283766,
},
["Encadenado por Arthas"] = {
283767,
},
["Borbotón de tormenta"] = {
283769,
283793,
283794,
},
["Invocación de alma en pena"] = {
283782,
},
["Kill Credit: Spirit of Vol'jin"] = {
283785,
},
["Black-out"] = {
283786,
284602,
},
["Espíritu de Vol'jin"] = {
283791,
283797,
283902,
284773,
284774,
285366,
285368,
287950,
},
["Luz del campeón"] = {
283795,
},
["Invocar regla"] = {
283796,
},
["Baine Pezuña de Sangre"] = {
283798,
},
["Vacío consumidor"] = {
283799,
284890,
},
["Ping Self - Explode"] = {
283800,
},
["Cosmetic Time Bubble"] = {
283801,
},
["Ping Time Bubble - Deactivate"] = {
283802,
},
["Decrowned"] = {
283806,
},
["Radiación de cuerpo negro"] = {
283809,
},
["Invocar a Leeroy Jenkins"] = {
283814,
283815,
},
["[DNT] Catch-All Completion"] = {
283816,
},
["Aura visual"] = {
283819,
283835,
},
["AzerMEK Prototype Out of Combat Spells"] = {
283823,
},
["Personificar héroe: Prototipo de MEKarita"] = {
283824,
},
["AzerMEK Prototype In Combat Spells"] = {
283825,
},
["Locomoción experimental"] = {
283826,
},
["Despertar anciano"] = {
283827,
},
["Cañón MEKA"] = {
283829,
},
["NanoMEK"] = {
283831,
},
["Nanocombustión"] = {
283837,
283838,
284762,
},
["Activar propulsores"] = {
283840,
},
["Disolución de relámpago"] = {
283844,
},
["Invocar prisionero de la Alianza"] = {
283847,
283848,
},
["Lithia Mech [DNT]"] = {
283849,
283850,
},
["General Trigger 1 to Dori'thur"] = {
283860,
},
["Cancel Maintain Summons"] = {
283861,
290071,
},
["Aniquilación arbórea"] = {
283877,
288660,
},
["MUERTE CON TALADRO"] = {
283880,
},
["Invocar a Mekkatorque"] = {
283885,
311853,
},
["Force Player Into Seat 3 (DNT)"] = {
283887,
283888,
},
["Púa de escarcha"] = {
283889,
283891,
283892,
372314,
372315,
},
["Vaporizar cañón"] = {
283893,
},
["Desencantamiento interrumpido"] = {
283896,
},
["Espíritu de Vol'jin - Limpieza"] = {
283898,
},
["Charla con Xal 01"] = {
283906,
},
["Invocar a Xal"] = {
283908,
},
["Plan de escape de Rhan'ka"] = {
283910,
},
["Canción temible de los Escama Oscura"] = {
283911,
},
["Mejora de silbato del maestro de vuelo: Frente de batalla de Costa Oscura"] = {
283919,
285261,
},
["Llevar cuenco"] = {
283920,
},
["Carga de lancero"] = {
283921,
},
["Charla con Xal 02"] = {
283922,
},
["Charla con Xal 03"] = {
283923,
},
["Charla con Xal 04"] = {
283924,
},
["Charla con Xal 05"] = {
283925,
},
["Charla con Xal 06"] = {
283926,
},
["Summon Sef Iwen Escort (DNT)"] = {
283927,
},
["Defendiendo a Jaina Valiente"] = {
283931,
283932,
},
["Sentencia: Rectitud"] = {
283933,
},
["Bendición de pureza"] = {
283934,
283936,
},
["Bendición de resguardo"] = {
283940,
},
["Charla con Xal 07"] = {
283943,
},
["Charla con Xal 08"] = {
283944,
},
["Charla con Xal 09"] = {
283945,
},
["Charla con Xal 10"] = {
283946,
},
["Invocar hechizo de prueba de magmita detonante"] = {
283954,
},
["Liberar sello"] = {
283955,
},
["Invocar Magmita detonante"] = {
283956,
},
["Invocar prisionero de la Horda"] = {
283963,
283964,
},
["Hold Disenchantable Item (DNT)"] = {
283967,
283968,
},
["Teletransporte: Dúo de la Horda"] = {
283971,
},
["Teletransporte: Dúo de la Alianza"] = {
283972,
},
["Teletransporte: Jefe mono"] = {
283973,
283974,
},
["Teletransporte de gesta"] = {
283975,
294631,
},
["Boleto de apuesta"] = {
283982,
},
["Suministros robados"] = {
283983,
},
["Galera empapada de sangre"] = {
283984,
},
["Triángulo amoroso"] = {
283987,
291791,
},
["Encubrimiento"] = {
283988,
291792,
},
["Endeudado"] = {
283989,
291793,
},
["Lord Sylysthrel"] = {
283990,
},
["Thrall"] = {
283991,
},
["Bolsa enorme de almas"] = {
283993,
},
["Pergamino sombrío"] = {
283994,
},
["Confesión firmada"] = {
283995,
},
["Disipación de Talanji"] = {
283998,
},
["Corazón"] = {
284000,
291795,
},
["Sombrero"] = {
284001,
291796,
421635,
},
["Mejor postor"] = {
284002,
},
["Rey Exánime"] = {
284003,
},
["Monstruo de las sombras invisible"] = {
284004,
},
["Espada enjoyada"] = {
284005,
},
["Bollo de grano ámbar a medio comer"] = {
284006,
},
["Fibras de vestido rojo"] = {
284007,
},
["Espía de la Alianza"] = {
284010,
},
["Aburrimiento"] = {
284012,
},
["Forma de brutosaurio"] = {
284013,
},
["Falsificación"] = {
284014,
291801,
},
["Forma de ornitosaurio"] = {
284015,
},
["Fundido a negro y teletransportación"] = {
284016,
284019,
284222,
284450,
290451,
291608,
291660,
299934,
299938,
299941,
410216,
},
["Robo"] = {
284017,
291802,
},
["Escupitajo desde el zepelín"] = {
284020,
},
["Jefe del foso Husmopasta"] = {
284022,
},
["Maestro de las sombras Skrizzik"] = {
284023,
},
["Libbiara Hongoveloz"] = {
284024,
},
["Testimonio"] = {
284025,
284029,
284030,
284031,
284032,
284033,
284034,
284035,
284036,
284037,
284038,
284039,
284040,
284041,
284047,
284048,
291812,
291813,
291814,
291815,
291816,
291817,
291818,
291819,
291820,
291821,
291822,
291823,
291824,
291825,
291826,
291827,
},
["No sé"] = {
284026,
291807,
},
["Desplegar chispabot"] = {
284042,
284049,
287691,
288410,
},
["Aura de globo de fuego"] = {
284054,
},
["Globo de fuego"] = {
284055,
284335,
},
["Play RTC: [TSW] Tyrande's Denial Credit"] = {
284056,
},
["Play RTC: [TSW] Tyrande's Denial"] = {
284057,
},
["Prueba de fuego"] = {
284058,
},
["Ancient Drust Relic Visual (DNT)"] = {
284060,
},
["Caminar en las sombras"] = {
284063,
},
["Raíces de la naturaleza"] = {
284071,
284109,
284110,
284122,
284123,
},
["Oculto en barril"] = {
284080,
},
["Haz de rubí"] = {
284081,
284105,
284422,
},
["Haz de MEKarita"] = {
284082,
284127,
284128,
284133,
},
["Fuera del barril"] = {
284085,
},
["Base acuosa"] = {
284086,
},
["Defensa exitosa"] = {
284089,
},
["Corrupción de la Fuente del Sol"] = {
284090,
},
["Legado de los zandalari"] = {
284091,
294134,
},
["Enviar evento - Reclutar a Ignis"] = {
284092,
},
["Legado de Kul Tiras"] = {
284093,
294135,
},
["Bucear a un lugar seguro"] = {
284095,
286123,
},
["La mirada de los loa"] = {
284098,
},
["Área de láser AzerMEK"] = {
284100,
284102,
},
["Invocar a Talanji"] = {
284104,
285363,
},
["Invocar raíces"] = {
284111,
},
["Lithia Respawn Event [DNT]"] = {
284114,
},
["Conversación: Comandante Mokor"] = {
284115,
},
["Conversación: Guardia de espadas Sonji"] = {
284119,
},
["Estruendo atronador"] = {
284120,
284121,
},
["Ping Spell"] = {
284124,
},
["Lithia Clear Mechs [DNT]"] = {
284125,
},
["Canalización de haz de MEKarita"] = {
284129,
},
["Crédito de misión: Cantera Petroglacial capturada"] = {
284130,
},
["Vehículo"] = {
284132,
361163,
361984,
361985,
363315,
369094,
377171,
383367,
383743,
392590,
401565,
401639,
441276,
462520,
1237910,
},
["Recompensa de Contendiente atroz"] = {
284134,
284136,
284137,
284138,
284139,
284207,
284208,
284209,
284210,
284211,
},
["Objetivo del haz de MEKarita"] = {
284140,
},
["Kali - Hechizo de prueba de área de cono"] = {
284142,
},
["Abrir tesoro"] = {
284143,
},
["Propulsores potentes"] = {
284145,
},
["¡Brillantes!"] = {
284147,
284148,
},
["Invocar Recuerdo fragmentado"] = {
284150,
},
["Crédito de misión: Playa Marea Penumbral capturada"] = {
284156,
},
["Sierra giratoria"] = {
284158,
},
["Desaparecer + Aparecer (Hasta cancelarlo)"] = {
284160,
409090,
461977,
},
["Voltaic Flash Visual"] = {
284161,
},
["Destello voltaico"] = {
284165,
284262,
284285,
287183,
287184,
288938,
288941,
288943,
288968,
},
["Genn abandona la Sala de Mandos"] = {
284170,
},
["Kill AzerMEK Beam Endpoint"] = {
284172,
},
["Descarga de hiperpropulsión"] = {
284177,
},
["Explosión de zepelín"] = {
284178,
},
["Ping Kimbul"] = {
284181,
},
["Flagelo desalentador"] = {
284185,
},
["Kill Credit: Roles Collect"] = {
284186,
},
["Completar misiones"] = {
284187,
311763,
323458,
},
["Rata de sentina por un día"] = {
284195,
},
["Estandarte de las Ratas de sentina"] = {
284199,
284343,
},
["Alteración temporal inestable"] = {
284206,
},
["Aura de protector de Azala"] = {
284229,
},
["Aura de protector de Liam"] = {
284230,
},
["Gonk Event 01"] = {
284231,
},
["Gonk Event 02"] = {
284233,
},
["Gonk Event 03"] = {
284234,
},
["Escalar"] = {
284235,
342190,
440041,
},
["Kill Credit: Wine Delivered"] = {
284237,
},
["Vino de Nomi"] = {
284238,
},
["Lanzamiento de cadáver"] = {
284241,
284242,
284246,
284247,
321331,
321863,
324443,
},
["Copa de vino"] = {
284243,
345895,
1264653,
},
["Opening Statements Conversation"] = {
284244,
291828,
},
["Trato de Bwonsamdi"] = {
284245,
288186,
289422,
289424,
289918,
},
["Paint Sprayers - Green"] = {
284248,
},
["[DNT] Capper RTC"] = {
284250,
284252,
289960,
289961,
292606,
292607,
293785,
293798,
294484,
},
["Invocar a Brynja"] = {
284261,
284413,
286656,
},
["Hoja voladora"] = {
284263,
285028,
285047,
285050,
285055,
285056,
285058,
285134,
},
["Redireccionamiento mágico"] = {
284264,
},
["Cargando a Torga bebé"] = {
284265,
},
["Cancelar invocar a Brynja"] = {
284272,
},
["Invocar a Vorrik"] = {
284274,
},
["Contrato: La Séptima Legión"] = {
284275,
284292,
284293,
284294,
},
["Vinculación de almas"] = {
284276,
284280,
297020,
297021,
},
["Contrato: Los Honorables"] = {
284277,
284295,
284296,
284297,
},
["Embody Hero Dummy Aura"] = {
284278,
},
["Conversación: Bienvenida"] = {
284281,
},
["Invocar segunda mascota"] = {
284284,
287972,
292140,
292142,
414256,
419167,
451888,
},
["En la nave A"] = {
284286,
},
["En la nave B"] = {
284287,
},
["Xal'atath, Daga del Imperio Negro"] = {
284289,
},
["Invocar a Sethraliss"] = {
284300,
},
["Azote de tormenta"] = {
284302,
284305,
},
["Arremetida inspiradora"] = {
284308,
286193,
287870,
460033,
},
["Frenesí de sentina"] = {
284309,
},
["Kill Credit - Body Exhumed (DNT)"] = {
284314,
},
["Cooking: Impossible Drop Flag When Stunned Trigger"] = {
284315,
},
["Salva de las mareas"] = {
284316,
},
["Despejar tormenta"] = {
284317,
},
["Recompensa de Rival atroz"] = {
284318,
284319,
284320,
284321,
284322,
},
["Recompensa de Duelista atroz"] = {
284323,
284324,
284325,
284326,
284327,
},
["Recompensa élite atroz"] = {
284328,
},
["Evento de muerte"] = {
284329,
},
["Ceniza intensa y ascuas"] = {
284331,
},
["Arremetida inspiradora - Fin"] = {
284336,
286203,
},
["Invocar a Jani"] = {
284339,
},
["Limpiar restos"] = {
284340,
},
["Ojos rojos resplandecientes"] = {
284344,
},
["Sin atracción"] = {
284348,
},
["Ordenar a Brynja"] = {
284351,
286658,
286667,
},
["Revivir Forestal oscuro"] = {
284353,
284364,
284386,
284387,
291133,
291135,
},
["Minería múrloc"] = {
284355,
284356,
},
["Palabras de Akunda"] = {
284357,
284358,
289052,
289054,
289104,
289106,
289107,
289108,
289109,
289110,
289111,
289112,
289113,
289114,
289115,
289116,
289117,
289118,
289119,
289120,
289121,
289122,
289123,
289124,
289126,
299653,
},
["Tormenta marina"] = {
284360,
284361,
284362,
284365,
284367,
284369,
284370,
},
["Invisible Man Transform Cancel"] = {
284368,
},
["Dust Puff (DNT)"] = {
284372,
},
["Presencia de la muerte"] = {
284376,
},
["No-vivo"] = {
284377,
},
["Energización de Bwonsamdi"] = {
284380,
},
["Night Warrior Skybox"] = {
284382,
290853,
},
["Tentación marina"] = {
284383,
289160,
289178,
},
["Crescent Moon Skybox"] = {
284385,
291501,
},
["Canción tentadora"] = {
284404,
284405,
284406,
284410,
284616,
286495,
286496,
},
["Óbito marino"] = {
284407,
},
["Encantar núcleo de poder rúnico"] = {
284415,
},
["Suelo agostado"] = {
284424,
424499,
425438,
425451,
},
["Golpe de chi"] = {
284434,
},
["Invocar orbe de escarcha"] = {
284435,
},
["Sello de expiación - Generar acumulación"] = {
284437,
},
["Barril ígneo"] = {
284442,
284759,
},
["Escena de la muerte de Vol'jin"] = {
284444,
},
["Canto de Chi-Ji"] = {
284451,
284453,
286367,
286368,
286369,
286370,
},
["Teletransporte a Loch Modan"] = {
284452,
},
["Reino de la muerte"] = {
284455,
},
["Tres son multitud"] = {
284456,
},
["Elementos desatados"] = {
284463,
434271,
434272,
434276,
434282,
434287,
434290,
434297,
434305,
434306,
434307,
434308,
434309,
434331,
434332,
434333,
434334,
434335,
434336,
434342,
434343,
434344,
434345,
434346,
434347,
},
["Tierra liberada"] = {
284465,
398883,
398941,
},
["Fuego liberado"] = {
284467,
},
["Sello de reprensión"] = {
284469,
},
["Maleficio mortal"] = {
284472,
},
["Sentencia: Expiación"] = {
284474,
},
["Vórtice de espíritus"] = {
284475,
284478,
284479,
},
["Fin de área de combate de piedra del Vacío"] = {
284477,
},
["Liberar cosechador"] = {
284482,
},
["Bullicio"] = {
284483,
},
["Controlador de Cólera de loa (Mítico)"] = {
284484,
},
["Teletransporte al Reino de la muerte"] = {
284486,
},
["Escudo verde"] = {
284487,
},
["Ola de reprensión"] = {
284488,
},
["Activar Cólera de Krag'wa"] = {
284490,
},
["Desactivar Escudo verde"] = {
284491,
},
["Activar Cólera de Bwonsamdi"] = {
284492,
},
["Toxina de pulso acelerado"] = {
284493,
},
["Cancelar fase de muerte"] = {
284494,
},
["Spawn Nugg/Jussho"] = {
284497,
},
["Efecto de teletransporte masivo"] = {
284498,
},
["Cosmético - Base del Vacío"] = {
284499,
},
["Lanzatornillos"] = {
284501,
284502,
284503,
292691,
292692,
297952,
},
["Fin de Xal"] = {
284504,
},
["Protocolo de reparación"] = {
284507,
286309,
300171,
},
["Desactivar Escudo rojo"] = {
284509,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 2 - Ping"] = {
284510,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 1 - Ping"] = {
284515,
},
["Pulso acelerado"] = {
284519,
1266845,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 3 - Ping"] = {
284520,
},
["Expulsión de espíritu"] = {
284521,
},
["Woodland Poison Notify Caster"] = {
284523,
},
["End Multi-Sided Strike"] = {
284526,
},
["Diamante del protector inalterable"] = {
284527,
},
["Llamado de Fe cegadora"] = {
284528,
},
["Escudo púrpura"] = {
284532,
},
["Desactivar Escudo púrpura"] = {
284534,
},
["Invocar Fantasma de reprensión"] = {
284540,
},
["Invocar Fantasma de ira"] = {
284542,
},
["Invocar Fantasma de masacre"] = {
284543,
},
["Invocar Fantasma de ruina"] = {
284544,
284545,
},
["Diamante agotado"] = {
284546,
},
["Baluarte solar"] = {
284547,
284548,
284552,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 1 - Ping for Last Question"] = {
284550,
},
["Escudo amarillo"] = {
284551,
},
["Desactivar Escudo amarillo"] = {
284553,
},
["Escudo azul"] = {
284555,
},
["Amatista del Rey de las Sombras"] = {
284558,
},
["Desactivar Escudo azul"] = {
284560,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 2 - Ping for Last Question"] = {
284564,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 3 - Ping for Last Question"] = {
284566,
},
["Zafiro de viento de cola"] = {
284567,
},
["Escudo naranja"] = {
284570,
},
["Play Scene, Lightforged Support (DNT)"] = {
284571,
},
["Desactivar Escudo naranja"] = {
284572,
},
["¡Por Anasterian!"] = {
284579,
},
["Activar aura"] = {
284580,
284581,
296335,
296352,
},
["Reina roja - Segundo cuarto"] = {
284587,
},
["Disparo de azerita salvaje"] = {
284589,
289994,
},
["Bombardeo de azerita"] = {
284590,
},
["Desencantamiento cuidadoso"] = {
284604,
},
["Black-out Conversation"] = {
284605,
},
["Ping Quest Complete (DNT)"] = {
284606,
},
["Resucitar espíritu"] = {
284608,
},
["Rubí de animosidad concentrada"] = {
284611,
},
["Arcane Teleport Beacon"] = {
284612,
284617,
284619,
},
["Nativo del Reino de la muerte"] = {
284613,
},
["Animosidad concentrada"] = {
284614,
284624,
},
["Vuelo del balcón"] = {
284615,
290410,
},
["Derrumbe de tierra"] = {
284623,
},
["Mano libre"] = {
284626,
},
["Desencantar reliquia drust"] = {
284627,
285279,
285506,
},
["Xal abandona la daga"] = {
284629,
},
["Uldir Defensive Beam"] = {
284631,
284632,
284633,
},
["Colocando tridente"] = {
284634,
},
["Colocando corona"] = {
284635,
},
["Colocando piedra"] = {
284636,
},
["A cargo de un cañón de arpón"] = {
284637,
},
["Llamas de A'lar"] = {
284638,
284639,
284640,
},
["Return with Bombs Credit"] = {
284641,
},
["Océano vacío"] = {
284642,
},
["Topacio de luz solar brillante"] = {
284645,
},
["Daga vacía"] = {
284646,
},
["Aura of Krag'wa"] = {
284647,
284650,
284655,
},
["Invocar a A'lar"] = {
284648,
},
["Invocar a Ash'alah"] = {
284649,
285209,
},
["Test Team Up 1"] = {
284651,
},
["Enfrentamiento de naves de guerra"] = {
284652,
288147,
289607,
289889,
},
["Test Team Up 2"] = {
284653,
284654,
},
["Stand Aside Trigger"] = {
284659,
},
["COSMETIC - Bonfire W/ Smoke  (2.0, Low Performance) (DNT)"] = {
284660,
},
["Sello de purificación"] = {
284662,
284676,
286537,
290448,
290450,
},
["Incandescencia"] = {
284664,
385464,
385752,
385816,
456992,
},
["Summon Rideable Ship A Pterrordax"] = {
284665,
},
["Crear cerveza de enanos"] = {
284667,
},
["Destello de fénix"] = {
284669,
},
["Cancelar invocación de fuego fatuo"] = {
284670,
},
["Ping Sira"] = {
284677,
285188,
286729,
},
["Salto meteórico"] = {
284686,
284688,
284691,
284715,
293439,
296039,
296047,
296049,
296051,
298307,
},
["Summon Rideable Ship B Pterrordax"] = {
284689,
},
["Trigger Bwonsamdi's Wrath"] = {
284690,
},
["Random Explosions (DNT)"] = {
284692,
284693,
},
["Endless Tincture of Fractional Power (DNT)"] = {
284696,
},
["Surging Alchemist Stone (DNT)"] = {
284697,
},
["Estandarte naga"] = {
284698,
},
["Forma de piedra potenciada"] = {
284699,
284913,
285650,
},
["Controlador de bombardeo"] = {
284714,
284717,
},
["Bundle of Hard Wood Trap (DNT)"] = {
284729,
},
["Crystal Aura"] = {
284731,
},
["Summon Lumberjack (DNT)"] = {
284732,
},
["Hacha dolorosa"] = {
284740,
284781,
290955,
},
["Exceso necrótico"] = {
284748,
284749,
284750,
285252,
},
["Descarga de ébano"] = {
284752,
284815,
},
["Ultramagnetizado"] = {
284753,
},
["Shade Small Spawn"] = {
284754,
},
["Cancel Personal Phase (DNT)"] = {
284757,
324428,
},
["Nanocombustión - Notificar taumaturgo"] = {
284758,
},
["Mareas catastróficas"] = {
284760,
288696,
},
["Poderío de las mareas"] = {
284765,
286563,
288114,
},
["Aggro Convo"] = {
284771,
284777,
284778,
284779,
},
["Convo Cooldown"] = {
284775,
},
["Crackling Power Cosmetic Beam"] = {
284782,
},
["Invocar catapulta"] = {
284783,
},
["Espíritus melancólicos"] = {
284786,
},
["Spawn Wave 1"] = {
284791,
},
["Altar de Tormentas"] = {
284792,
},
["Trueno furibundo"] = {
284793,
},
["Fulgor de la tumba"] = {
284796,
},
["Cadencia de los deshuesados"] = {
284797,
},
["¡Incandescencia enardecida!"] = {
284798,
},
["Derek Proudmoore Revived (DNT)"] = {
284800,
},
["Aura brillante"] = {
284802,
},
["Encendiendo"] = {
284805,
284808,
284810,
285455,
376963,
396954,
414138,
416271,
416273,
418485,
418488,
427552,
1218313,
1248807,
1248820,
1248822,
1248900,
1248948,
1248990,
1248995,
1248998,
1249004,
1249007,
1269492,
1287865,
1303345,
1315946,
},
["Protoarmadura titánica en capas optimizada"] = {
284811,
},
["Abandonar M.I.D.A.S.-G"] = {
284813,
},
["Esmeralda de raíces terráneas"] = {
284814,
},
["Raíces terráneas"] = {
284817,
},
["Construir lanzañublo renegado"] = {
284819,
},
["Death Convo"] = {
284821,
284822,
284823,
284824,
},
["Kills Player Convo 01"] = {
284825,
284827,
284832,
284834,
},
["Kills Player Convo 02"] = {
284826,
284828,
284833,
284835,
},
["Escoltando a Sef Iwen"] = {
284829,
},
["Detonación abrasadora"] = {
284831,
284846,
289915,
289916,
376200,
401525,
401628,
},
["Leaves Combat Convo"] = {
284836,
284838,
284839,
284841,
284845,
},
["Activation Area Aura"] = {
284842,
},
["Ability Callout Gift of Wind Convo 01"] = {
284847,
},
["Ability Callout Gift of Wind Convo 02"] = {
284848,
},
["Bombardeo de añublo"] = {
284849,
284852,
284853,
284855,
284859,
284861,
284865,
284866,
285048,
285049,
288926,
},
["Ability Callout Gift of Wind Convo 03"] = {
284850,
},
["Toque del final"] = {
284851,
295479,
},
["Ability Callout Lacerating Claws Convo 01"] = {
284854,
},
["Ability Callout Lacerating Claws Convo 02"] = {
284856,
},
["Ability Callout Lacerating Claws Convo 03"] = {
284857,
},
["Ability Callout Mark of Prey Convo 01"] = {
284862,
},
["Ability Callout Mark of Prey Convo 02"] = {
284863,
},
["Poderío de las mareas superior"] = {
284864,
},
["Tidepriest Soul Visual"] = {
284867,
289247,
},
["Muro de niebla"] = {
284868,
1229233,
},
["Ability Callout Mark of Prey Convo 03"] = {
284869,
},
["Ability Callout Thundering Storm Convo 01"] = {
284870,
},
["Ability Callout Thundering Storm Convo 02"] = {
284872,
},
["Teleport To Jaina Fight"] = {
284876,
},
["Ability Callout Thundering Storm Convo 03"] = {
284878,
},
["Controlador de nave"] = {
284880,
},
["Ópalo de ira desatada"] = {
284881,
},
["Visión fantasmagórica"] = {
284884,
},
["Cerca autocortante"] = {
284885,
294954,
},
["Anillo del Vacío"] = {
284892,
},
["Sira Threat 1"] = {
284893,
},
["Sira Threat 2"] = {
284894,
},
["Sira Threat 3"] = {
284895,
},
["Larry Buena Reputación 1"] = {
284896,
},
["Sira's Glaive Swipe Visual"] = {
284899,
},
["Deep Horde - Rep Dude Reputation 1"] = {
284900,
},
["Avatar de sufrimiento"] = {
284901,
284902,
284909,
},
["Aura Test"] = {
284904,
346687,
370268,
},
["Parche para ojo"] = {
284907,
},
["Cargar metal ancestral"] = {
284908,
},
["Paso de meteoro"] = {
284914,
284960,
},
["Nazjatar Rep Dude 1 - XP Bar"] = {
284916,
},
["Plaga de sapos"] = {
284917,
284918,
284933,
285041,
291126,
291127,
291128,
291129,
291130,
},
["Reclamar puesto de avanzada"] = {
284919,
284920,
284921,
284922,
284923,
284924,
284925,
284926,
284927,
284928,
284929,
284930,
284932,
},
["Translocation Pedestal Visual (Brackish Orb)"] = {
284931,
},
["Sufrimiento en masa"] = {
284935,
284936,
284939,
},
["Gemido de codicia"] = {
284941,
284942,
},
["Prisión de la celadora"] = {
284946,
284947,
284948,
284949,
315383,
},
["Guja de Maiev"] = {
284951,
284952,
},
["Loro muerto"] = {
284954,
},
["Cargar metal fundido"] = {
284955,
},
["Guía de Maiev"] = {
284956,
},
["El fin del sufrimiento"] = {
284957,
},
["Abandonar las sombras"] = {
284962,
284963,
},
["Vol'jin escoltado"] = {
284964,
},
["Teletransporte a elevador"] = {
284967,
},
["Kill Credit: Delaryn's Body Found"] = {
284969,
},
["Lantern Aura"] = {
284970,
284980,
},
["Purified Shard of the Scale - Equip Effect - New Version 8.1"] = {
284971,
},
["Kill Credit: Level Up Training"] = {
284972,
285068,
},
["Nuevo nivel: Entrenamiento completo"] = {
284974,
285067,
},
["Kill Credit: Training Skill - Normal Wildlife"] = {
284981,
},
["Blight Trigger"] = {
284985,
},
["Manifestarse"] = {
284986,
285246,
},
["Mover a Laminaria a posición"] = {
284993,
},
["Polvo zombi"] = {
284994,
284995,
292269,
},
["Larry Buena Reputación 1 está cerca"] = {
284996,
},
["Puños envueltos en algas"] = {
284997,
285378,
},
["¡Forja!"] = {
284999,
285001,
},
["Envuelto en algas"] = {
285000,
285002,
},
["Tótem de polvo zombi"] = {
285003,
},
["Recorriendo recuerdos"] = {
285004,
},
["Larry Rep Dude 1 - Interact Credit"] = {
285008,
},
["Baba de sapo venenosa"] = {
285010,
},
["Activador de añublo"] = {
285011,
},
["Avisar a Nathanos"] = {
285012,
285013,
},
["Cancelar aviso a Nathanos"] = {
285016,
},
["Ira de las profundidades"] = {
285017,
285040,
285064,
285070,
285071,
285072,
288061,
288109,
288113,
288115,
},
["Sierra sinfín"] = {
285020,
},
["Shiny Shard of the Scale - Equip Effect - New Version 8.1"] = {
285023,
},
["Larry Rep Dude 2 - Interact Credit"] = {
285033,
},
["Larry Buena Reputación 2"] = {
285035,
},
["Larry Buena Reputación 2 está cerca"] = {
285036,
},
["Cancel Auras (DNT)"] = {
285043,
353496,
354014,
354301,
363285,
},
["Toxina de sapo"] = {
285044,
},
["Crear mena de plata de tormenta sin santificar"] = {
285051,
},
["¡Silencio, mortal!"] = {
285057,
},
["Don de N'Zoth"] = {
285061,
295689,
313334,
313609,
},
["Don otorgado"] = {
285062,
},
["Nazjatar Rep Dude 2 - XP Bar"] = {
285065,
},
["10% de salud"] = {
285069,
386604,
},
["Charco agitado congelante"] = {
285075,
},
["Mantener invocación de Brann"] = {
285076,
},
["Calzones de las profundidades mejorados"] = {
285077,
},
["Guantes de las profundidades mejorados"] = {
285078,
},
["Botas de brumaescama mejoradas"] = {
285079,
},
["Grebas de brumaescama mejoradas"] = {
285080,
},
["Faja de aceromenta mejorada"] = {
285081,
},
["Musleras de aceromenta mejoradas"] = {
285082,
},
["Botas de la tempestad mejoradas"] = {
285083,
},
["Leotardos de la tempestad mejorados"] = {
285084,
},
["Calzones de las profundidades fortalecidos"] = {
285085,
},
["Guantes de las profundidades fortalecidos"] = {
285086,
},
["Botas de brumaescama fortalecidas"] = {
285087,
},
["Grebas de brumaescama fortalecidas"] = {
285088,
},
["Faja de aceromenta fortalecida"] = {
285089,
},
["Musleras de aceromenta fortalecidas"] = {
285090,
},
["Botas de la tempestad fortalecidas"] = {
285091,
},
["Leotardos de la tempestad fortalecidos"] = {
285092,
},
["Calzones de las profundidades templados"] = {
285093,
},
["Guantes de las profundidades templados"] = {
285094,
},
["Botas de brumaescama templadas"] = {
285095,
},
["Grebas de brumaescama templadas"] = {
285096,
},
["Faja de aceromenta templada"] = {
285097,
},
["Musleras de aceromenta templadas"] = {
285098,
},
["Botas de la tempestad templadas"] = {
285099,
},
["Leotardos de la tempestad templados"] = {
285100,
},
["Mar de fondo"] = {
285118,
285125,
287900,
288258,
290692,
290693,
290694,
},
["Negrura tintórea - Restablecer"] = {
285137,
},
["GreenReset"] = {
285138,
},
["Lanzar aura de misión"] = {
285139,
398575,
},
["Volteador de enemigos"] = {
285150,
285152,
285153,
},
["Gran salón"] = {
285159,
},
["Bastión"] = {
285160,
},
["Fortaleza"] = {
285161,
316605,
},
["Tidal Empowerment Dummy"] = {
285164,
285174,
},
["Objective Complete - Incursions"] = {
285170,
},
["Desgarro del olvido"] = {
285180,
285185,
285210,
285214,
285225,
285226,
},
["Aura de muerte"] = {
285190,
289924,
338662,
},
["Hojas serradas desmontables"] = {
285191,
},
["AI Grant Healthstone Charges"] = {
285192,
},
["Marchitamiento letal"] = {
285195,
289926,
},
["Arrojar zarza sujetadora"] = {
285198,
285218,
285219,
285220,
285870,
286148,
286149,
286172,
286571,
289329,
},
["Lanzaminas"] = {
285199,
},
["Poderío del jefe"] = {
285208,
285216,
},
["Invocar a Lyana"] = {
285211,
285238,
285262,
285337,
285338,
285935,
285936,
},
["Montar a Ash'alah"] = {
285217,
},
["Kill Credit: Training Skill - Large Wildlife"] = {
285235,
},
["Cleansing"] = {
285240,
},
["Embate lacerante"] = {
285250,
407125,
1291468,
},
["Invocar elemental de las mareas"] = {
285257,
},
["Xal'atath Consumes"] = {
285258,
},
["Sosteniendo cabeza de orco"] = {
285260,
},
["Kill Credit: Training Skill - Normal Naga"] = {
285263,
},
["Kill Credit: Training Skill - Large  Naga"] = {
285264,
},
["Kill Credit: Training Skill - Normal Ghost"] = {
285265,
},
["Clean me!"] = {
285273,
},
["Don eliminado"] = {
285278,
297664,
},
["Olas abrasadoras"] = {
285280,
285281,
},
["Throw Orc Head"] = {
285282,
},
["Paquete de huida de Gallywix"] = {
285283,
285284,
285286,
285287,
285288,
285289,
},
["Spawn Orc Head"] = {
285291,
},
["Mareas gélidas"] = {
285292,
285302,
285305,
},
["Activando A.P.G."] = {
285293,
285294,
285312,
285313,
285314,
286180,
286181,
286182,
286183,
286184,
286185,
},
["Ilumina el camino"] = {
285295,
285486,
285937,
452895,
452903,
452905,
460269,
},
["Ready to Use the Lantern"] = {
285296,
},
["El lugar donde cayó"] = {
285298,
},
["Confrontación con Bwonsamdi"] = {
285300,
291583,
},
["Embassy Credit"] = {
285303,
285317,
},
["Order Army (DNT)"] = {
285304,
288863,
289217,
},
["Order Fleet (DNT)"] = {
285306,
},
["Launch Next Quest"] = {
285308,
},
["Ejército de Rakera"] = {
285309,
},
["Velo de susurros"] = {
285310,
292590,
292594,
},
["Cancel G.P.G. Aura"] = {
285315,
285316,
},
["Tormenta fulminante"] = {
285319,
285321,
285322,
},
["Order Flyers (DNT)"] = {
285320,
},
["Exhumando restos"] = {
285327,
},
["Kali - Test Channel"] = {
285328,
},
["Regeneración sobrenatural"] = {
285333,
},
["Voladores zandalari"] = {
285336,
},
["Niebla misteriosa"] = {
285341,
},
["Despertar energizante"] = {
285342,
285348,
},
["Poción humanizadora"] = {
285343,
285429,
287431,
290426,
290429,
290685,
},
["Colocar mina"] = {
285344,
285351,
},
["Ojos enloquecedores de N'Zoth"] = {
285345,
285932,
285951,
286110,
295737,
},
["Plaga de fuego"] = {
285346,
285347,
285349,
285355,
290212,
},
["Lamento de la tormenta"] = {
285350,
285426,
287144,
},
["Play RTC: [TNW] Tyrande's Darkening Event"] = {
285352,
},
["Play RTC: [TNW] Tyrande's Darkening"] = {
285354,
291099,
},
["Lanzamiento de mina"] = {
285356,
},
["Entusiasta de camisetas"] = {
285357,
},
["Ayuda de Talanji"] = {
285358,
},
["Mirada penetrante de N'Zoth"] = {
285359,
285367,
},
["Cénit de la Dama Blanca"] = {
285360,
},
["Piedra de hogar de ancestro lunar"] = {
285362,
},
["Talanji y Baine"] = {
285364,
287935,
},
["Summon Talanji Ride (DNT)"] = {
285365,
288348,
288354,
288668,
},
["Electric Wake Freezing Tidepool Absorb Visual"] = {
285371,
},
["Ojos de N'Zoth"] = {
285376,
},
["Mina B.4.T.4.L.L.4"] = {
285377,
1215039,
1215072,
1216431,
1216432,
1216433,
},
["Teleport to Ar'gorok"] = {
285379,
285380,
},
["Cólera primigenia"] = {
285381,
468881,
},
["Envoltura de algas"] = {
285382,
},
["Retirar a Baine y Talanji"] = {
285387,
},
["Ráfagas de ventilación"] = {
285388,
285468,
318587,
1216282,
1216286,
1216397,
1216402,
},
["Cancelar a Baine y Talanji"] = {
285389,
},
["Campo electromagnético"] = {
285391,
285888,
291142,
291143,
291144,
291145,
},
["Confronta a la Val'kyr"] = {
285392,
285395,
},
["Cancelar a Vol'jin"] = {
285396,
},
["Enlace vudú"] = {
285397,
285401,
},
["Oblivion Sphere Exploit Stop"] = {
285398,
285399,
},
["[DNT] GY's test spell"] = {
285400,
},
["Teleport to Stromgarde"] = {
285403,
285404,
},
["Energized Remnant Visual"] = {
285419,
},
["Portón de la muerte de Bwondsamdi"] = {
285421,
285422,
285439,
285480,
},
["Piedra de hogar encantadora de Pies rápidos"] = {
285424,
},
["Invocar restos energizados"] = {
285425,
},
["Niebla ígnea"] = {
285428,
},
["Heroico solo monje"] = {
285430,
},
["Torcer el puñal"] = {
285436,
},
["Cañón de llamas \"escondido\""] = {
285437,
285440,
285443,
294977,
},
["Luz estelar petrificante"] = {
285441,
285442,
},
["Don de N'zoth: Obscuridad"] = {
285446,
285453,
285457,
285461,
285462,
285465,
285467,
},
["Descom-BOMBA-bulador"] = {
285454,
285460,
},
["Anillo de hielo"] = {
285459,
287198,
287199,
288213,
290036,
305501,
},
["The Dead of Night Wrap Up"] = {
285463,
},
["Dead of Night Wrap Up"] = {
285464,
},
["Electrosacudida"] = {
285469,
285470,
},
["Fluir congelado"] = {
285471,
285472,
},
["Lanzacamisetas"] = {
285473,
285474,
},
["Oleada de kaja'mita"] = {
285475,
285476,
},
["Obscuridad"] = {
285477,
},
["Descarga enervante"] = {
285478,
},
["Ferocidad de los skrog"] = {
285482,
285483,
},
["Listo para usar el farol"] = {
285487,
285938,
},
["Raíces envolventes"] = {
285488,
285613,
286416,
286499,
286776,
},
["Poderío de los Faucenegra"] = {
285489,
285490,
},
["Enfrentamiento con el Rey Exánime."] = {
285491,
285492,
287930,
},
["Lanzar siguiente misión"] = {
285493,
286592,
287178,
},
["Seleno"] = {
285495,
285496,
},
["Orgullo gurubashi"] = {
285499,
285500,
},
["Focusing Ruby Visual"] = {
285502,
},
["Arcane Amethyst Visual"] = {
285505,
},
["Barril de municiones"] = {
285507,
285508,
285566,
292899,
292900,
},
["Correa de abominación"] = {
285510,
},
["Controlando una balista"] = {
285511,
1234739,
1237386,
1238884,
1238885,
},
["\"Dead of Night\" Begin"] = {
285517,
},
["\"The Dead of Night\" Text Cooldown"] = {
285518,
},
["Disfraz de cabeza de dragón azul"] = {
285519,
},
["Disfraz de cabeza de dragón verde"] = {
285520,
},
["Disfraz de cuerpo de dragón azul"] = {
285521,
},
["Disfraz de cuerpo de dragón verde"] = {
285522,
},
["Disfraz de cola de dragón azul"] = {
285523,
},
["Disfraz de cola de dragón verde"] = {
285524,
},
["Runa vantus: Campeona de la Luz"] = {
285535,
285553,
},
["Runa vantus: Grong"] = {
285536,
285554,
},
["Runa vantus: Maestros del fuego de jade"] = {
285537,
285555,
289195,
289196,
},
["Runa vantus: Opulencia"] = {
285538,
285556,
},
["Runa vantus: Cónclave de los elegidos"] = {
285539,
285557,
},
["Runa vantus: Rey Rastakhan"] = {
285540,
285558,
},
["Runa vantus: Manitas Mayor Mekkatorque"] = {
285541,
285559,
},
["Runa vantus: Bloqueo de Murotormenta"] = {
285542,
285560,
},
["Runa vantus: Lady Jaina Valiente"] = {
285543,
285561,
},
["Terror incierto"] = {
285562,
285713,
},
["Initial talk at Rastakhan's body (DNT)"] = {
285563,
291575,
},
["Bilis corrosiva"] = {
285565,
388349,
460976,
470612,
1292185,
},
["Mur"] = {
285568,
286187,
},
["Postquemador"] = {
285569,
},
["Disparo fulminante"] = {
285570,
285866,
},
["\"The Dead of Night\" Start"] = {
285571,
},
["Descarga mortífera"] = {
285572,
288693,
},
["Delinear enemigos"] = {
285573,
285574,
},
["Patada de pisada ascendente"] = {
285579,
},
["Teletransporte a la Tesorería Zandalari"] = {
285580,
},
["Brinco heroico"] = {
285581,
},
["_JKL - Test Confirmation Prompt"] = {
285583,
},
["Escudo de varón vargul"] = {
285589,
},
["Sello de Bwonsamdi"] = {
285590,
285592,
286664,
286669,
286671,
286695,
291156,
},
["Runa vantus: Batalla por Dazar'alor"] = {
285591,
285639,
285640,
285641,
},
["Ghost Trap Stealth (DNT)"] = {
285593,
},
["Despertar oscuro"] = {
285599,
285807,
286784,
453271,
},
["Invis Self"] = {
285601,
},
["Vinculación umbría"] = {
285603,
285604,
285605,
285618,
285635,
285636,
286493,
286494,
286517,
},
["Engrandecido"] = {
285622,
285841,
285999,
286179,
286230,
287425,
287430,
},
["Ritual de las val'kyr"] = {
285625,
},
["Defendiendo el ritual de las val'kyr"] = {
285626,
285627,
},
["_JKL - Item Targeting Test"] = {
285631,
},
["Cancelar todo el ritual de las val'kyr"] = {
285633,
},
["Pata de tigre"] = {
285634,
},
["Don de N'zoth: Histeria"] = {
285638,
285642,
},
["Chirrido de batalla"] = {
285643,
},
["Máscara tiki encantada"] = {
285644,
},
["Espíritus de Xuen"] = {
285645,
285647,
286497,
287015,
287016,
},
["Cancel Auras Clean Up"] = {
285648,
291585,
},
["Tormenta insaciable"] = {
285652,
295609,
},
["Alimentarse de los indignos"] = {
285653,
285676,
},
["Detonación de relámpagos"] = {
285654,
},
["Elimina la amenaza del otro bote"] = {
285656,
},
["Núcleo del Simiagonizante"] = {
285658,
285659,
285661,
},
["Descarga de Núcleo del Simiagonizante"] = {
285660,
},
["Kill Credit: Val'kyr Ritual Defended"] = {
285664,
},
["Hoja podadora"] = {
285673,
},
["Quizla Sitting On Post (Goblin Female)"] = {
285675,
},
["Purgar la oscuridad"] = {
285677,
},
["Tiburón cubredaga juvenil"] = {
285678,
},
["¡Calentamiento!"] = {
285682,
},
["Patear tiburón"] = {
285684,
},
["Don de N'zoth: Demencia"] = {
285685,
},
["Ácido explosivo"] = {
285691,
},
["Periodic Energy Check"] = {
285692,
},
["Matriz de invisibilidad estática"] = {
285693,
285731,
},
["Hechizos de bombardera ácida"] = {
285695,
},
["Ancient Drust Ash Visual (DNT)"] = {
285698,
},
["[DNT] Cosmetic Bruto Passengers"] = {
285705,
},
["Cebo de arenque escarlata"] = {
285706,
285895,
},
["AI Buff Watcher"] = {
285707,
},
["Frozen Solid Summon"] = {
285709,
},
["[DNT] Crowd Scene"] = {
285710,
},
["Translocation Pedestal Visual (Arcane Orb)"] = {
285714,
},
["Cancel Acid Bomber Spells"] = {
285715,
},
["Grain Sack Visual"] = {
285723,
},
["Fragmento de Vesara"] = {
285724,
285729,
285730,
287498,
},
["Cosmetic - Lava Geyser"] = {
285733,
},
["Cosmetic - Lava Bubble"] = {
285735,
},
["Eclipse abrasador"] = {
285738,
285812,
},
["Exit Iron Star (No Teleport)"] = {
285740,
},
["Activar pedestal"] = {
285744,
},
["\"Dark Ranger Round-up\" Text Cooldown"] = {
285746,
},
["Shift Phase"] = {
285747,
287056,
292143,
309818,
350756,
417553,
},
["Desmonte de Talanji"] = {
285749,
},
["Fire Ship to Ship Cannons Checker"] = {
285751,
285754,
},
["Play IGC: [TOD] Terror of Darkshore"] = {
285752,
286006,
},
["Cosmetic - Boss Submerged"] = {
285753,
},
["Escape de Tol Dagor"] = {
285755,
},
["Guja de celadora"] = {
285765,
285766,
285791,
285794,
287048,
},
["8.0 Raid - Uldir - Reorigination Array - Boss Killed Credit"] = {
285767,
},
["Warn Players of Release Seal (Retribution) - Frida"] = {
285768,
},
["Warn Players of Release Seal (Reckoning) - Frida"] = {
285769,
},
["Warn Players of Blinding Faith"] = {
285771,
},
["Invocar a Usha Ojo de Gubia"] = {
285772,
285778,
},
["Conversation: Megs and Morton's Plan"] = {
285781,
},
["Convirtiéndose en Valiente"] = {
285783,
285796,
286083,
},
["Rastreador goblin"] = {
285784,
},
["Temp Kill Credit"] = {
285785,
},
["Detección del escuadrón goblin"] = {
285786,
285787,
285788,
285789,
},
["Órdenes de ataque"] = {
285790,
},
["Control de velocidad del agua"] = {
285797,
},
["Asesino de avatares"] = {
285798,
},
["Bandera objetivo"] = {
285800,
285801,
286098,
286099,
},
["Marker Flag Ping"] = {
285802,
},
["Extractor de azerita"] = {
285806,
285848,
},
["Hincador goblin"] = {
285809,
285824,
},
["Revelando"] = {
285810,
331998,
331999,
1220772,
},
["Desplegar extractor"] = {
285811,
285850,
},
["Invocar Guardián imperecedero"] = {
285820,
286165,
},
["Phase"] = {
285821,
},
["Real Big Power: Cosmetic Phase"] = {
285830,
},
["Extraer azerita"] = {
285836,
285837,
285856,
},
["Moral del líder"] = {
285838,
},
["Jump Starting"] = {
285839,
},
["Apply Equipment"] = {
285842,
},
["Tarántula de Crestagrana"] = {
285843,
},
["Encendiendo el motor"] = {
285845,
},
["Guardias cerca"] = {
285847,
285849,
285851,
285852,
285872,
},
["Extrayendo azerita"] = {
285854,
},
["Patada debilitante"] = {
285855,
286486,
},
["Patada alta"] = {
285857,
},
["Colocar a Xal'atath"] = {
285862,
},
["Gruta de Grong"] = {
285863,
},
["Manejar el M.I.D.A.S.-M"] = {
285864,
285865,
285914,
288468,
288471,
288476,
288583,
288584,
288585,
288586,
288591,
},
["Maiev's Melee Range"] = {
285869,
},
["Grong está cerca"] = {
285876,
},
["Borrar mente"] = {
285878,
285879,
286706,
286708,
287931,
},
["Mejora de avanzada"] = {
285881,
285962,
286355,
286412,
286668,
286756,
},
["Credit - Soul Absorbed"] = {
285886,
},
["Soul Energy Big Fill"] = {
285887,
},
["Gran maza salvaje"] = {
285893,
285894,
289489,
},
["Alimento para Xal'atath"] = {
285896,
},
["Runa vantus: El conciliábulo inquieto"] = {
285897,
285900,
},
["Runa vantus: Uu'nat, Presagista del Vacío"] = {
285898,
285901,
},
["Hide Boat Ride NPCs"] = {
285899,
},
["Runa vantus: Crisol de Tormentas"] = {
285902,
285925,
285926,
285927,
},
["Trigger Conversation"] = {
285903,
307424,
307425,
316658,
316660,
326681,
326691,
383957,
441654,
450810,
450812,
463695,
},
["Teleport Pad"] = {
285905,
},
["[DNT] Ping"] = {
285906,
285908,
299183,
305775,
368423,
368561,
368562,
368873,
369027,
369315,
369430,
369464,
396946,
396947,
396949,
396950,
396951,
396952,
396953,
396955,
396956,
412039,
418511,
419080,
420352,
421477,
423553,
424971,
428989,
434746,
435212,
435463,
435542,
441719,
441787,
442203,
443647,
445953,
445954,
445956,
456615,
456917,
457350,
457647,
457649,
459661,
459862,
463757,
467845,
467846,
467847,
468505,
468533,
469581,
1214365,
1214366,
1214942,
1221924,
1222885,
1225659,
1227021,
1227067,
1237914,
1238927,
1250911,
1254045,
1254068,
1254069,
1254091,
1256538,
1256539,
1256797,
1258859,
1260238,
1266334,
1266672,
1279702,
1300522,
1300700,
1300726,
1302389,
1306078,
},
["Bendición de la guerrera nocturna"] = {
285907,
290834,
},
["Blight Visual"] = {
285909,
},
["Kill Credit + Teleport"] = {
285912,
},
["Telaamon Duel"] = {
285913,
},
["Postura cansada"] = {
285920,
285922,
},
["Bola curva aérea"] = {
285921,
},
["Teleport: Dwarf Paladin"] = {
285930,
},
["Teleport: Zandalari Paladin"] = {
285931,
},
["Water Channel Omni"] = {
285934,
},
["Esclavizando"] = {
285939,
285954,
},
["Vientos céleres"] = {
285945,
},
["Air Channel Omni"] = {
285946,
},
["Soul Missile (DNT)"] = {
285947,
},
["Fire Channel Omni"] = {
285952,
288781,
},
["Marker Flag"] = {
285955,
},
["Flag Taunt"] = {
285956,
},
["Horde Crate Visual"] = {
285957,
},
["Puro, sin aditivos"] = {
285958,
285959,
290186,
},
["Invocar a Grong"] = {
285960,
287170,
},
["Exit (DNT)"] = {
285961,
285992,
290204,
290205,
290206,
},
["Vitalidad renovadora"] = {
285966,
},
["Dust Cloud Impact (Massive)"] = {
285967,
},
["Enviar activador general 2"] = {
285968,
},
["WIP Trap Announce"] = {
285969,
},
["Ejército zandalari"] = {
285970,
},
["Corteza devastada"] = {
285971,
},
["Crear cañón destructor"] = {
285972,
},
["Earth Channel Omni"] = {
285977,
},
["Kill Credit: Hopper Phase Survived"] = {
285983,
},
["Shared - Arena - On Match End - Both Teams"] = {
285984,
},
["Shared - Arena - On Match End - Winning Team"] = {
285985,
},
["Shared - Arena - On Match End - Losing Team"] = {
285986,
},
["Worship Cosmetic"] = {
285987,
285988,
},
["Grong"] = {
285990,
286216,
286365,
},
["Finish Ride (DNT)"] = {
285991,
},
["Espíritus áureos"] = {
285995,
},
["Outpost Upgrade: Zul'jan Ruins"] = {
286005,
},
["¡Golpéame!"] = {
286023,
286553,
287398,
287406,
290477,
295586,
296337,
},
["Canalización áurea"] = {
286026,
},
["Stun Bot Self Destruct Timer"] = {
286030,
286034,
},
["Piedra de hogar del jardinero noble"] = {
286031,
},
["Ráfaga de oro"] = {
286033,
286035,
286038,
286039,
},
["WIP Dire Bat Escape Emote"] = {
286036,
},
["Ráfaga áurea"] = {
286040,
},
["Stun Bot High Energy Warning Visual"] = {
286041,
},
["Teleport: Treasure Guardian"] = {
286043,
},
["Teleport: Loa Council"] = {
286044,
},
["Teleport: King Rastakhan"] = {
286045,
},
["Teleport: Mekkatorque"] = {
286048,
},
["Sanguinated Feast Bunny Cosmetic"] = {
286049,
},
["Festín sanguíneo"] = {
286050,
287108,
287110,
287112,
},
["Hiperpropulsión"] = {
286051,
},
["Teleport: Sea Priest Harbor"] = {
286052,
},
["Teleport: Jaina"] = {
286053,
},
["Una cantidad dolorosa de daño"] = {
286059,
},
["Heroes Active Aura"] = {
286076,
},
["Valiente a un lado"] = {
286078,
286151,
},
["Vínculo de Manapuf: Gnomeregan"] = {
286079,
},
["Entrar a Tol Dagor"] = {
286080,
},
["WIP Stand and Defend Emote"] = {
286088,
},
["Teleport Players"] = {
286090,
286114,
297567,
},
["Invocar a Umbric"] = {
286093,
},
["Summon Kelsey in Tank"] = {
286095,
286097,
},
["Summon Umbric"] = {
286096,
},
["Talk to Warden"] = {
286100,
},
["Marker Reached"] = {
286101,
},
["Waiting"] = {
286102,
},
["¡Manipulación!"] = {
286105,
},
["Summons Dismount (DNT)"] = {
286112,
},
["Quest Credit: Lornesta Mine Captured"] = {
286113,
288234,
},
["Conversation: Reach the Marker"] = {
286115,
},
["Orange Visual"] = {
286116,
},
["Conversation: Test Intelligence"] = {
286118,
},
["Purgar sombra"] = {
286119,
},
["Kill Credit: Marker Reached"] = {
286120,
},
["Sombras replicantes"] = {
286121,
286130,
286131,
286175,
382506,
},
["Conversation: Test Strength"] = {
286128,
},
["Finalizar barrera"] = {
286132,
},
["Barrier Spawn Spell"] = {
286133,
286137,
287759,
},
["Tirada bonificada de campo de batalla"] = {
286134,
},
["Puede transformarse"] = {
286136,
290258,
},
["Actualizar habilidades"] = {
286141,
},
["Toque de N'Zoth"] = {
286146,
},
["Haz de luz"] = {
286147,
334360,
1224345,
1233876,
},
["Marcador de visualización"] = {
286150,
},
["Llave naranja"] = {
286152,
},
["Conversation: Testing Complete"] = {
286155,
},
["Plataforma de teletransporte"] = {
286160,
286162,
286200,
397264,
1213592,
1213609,
},
["Sosteniendo saco del tesoro + Bandera pirata (Guerrero kultirano flacucho)"] = {
286173,
},
["Estandarte de filibustero velaniebla"] = {
286177,
},
["Calibrando"] = {
286178,
440722,
440726,
440727,
458102,
1232058,
1232059,
1232060,
},
["Crédito de muerte: Núcleo calibrado"] = {
286188,
},
["Gallina morada"] = {
286192,
},
["Mega aturdimiento"] = {
286194,
},
["Visual púrpura"] = {
286195,
},
["Frenesí velaniebla"] = {
286196,
},
["Aura de estandarte"] = {
286197,
},
["Usa el reflejo exacto del objetivo del APG"] = {
286198,
286205,
286238,
286240,
},
["Usa el reflejo exacto del objetivo del APG 1"] = {
286199,
286239,
286243,
},
["Usa el objetivo visual del APG"] = {
286201,
286237,
286241,
},
["Espíritu flotador"] = {
286202,
},
["Teletransporte visual"] = {
286210,
},
["Visual verde"] = {
286214,
},
["Primavera verde"] = {
286215,
},
["Visual amarilla"] = {
286217,
},
["Tornillo amarillo"] = {
286219,
},
["Engrandecer"] = {
286220,
286228,
286248,
},
["Visual azul"] = {
286223,
},
["Viajando en caravana"] = {
286224,
},
["Engranaje azul"] = {
286226,
},
["Decreto de la Luz"] = {
286229,
286231,
286232,
395605,
},
["Bandera JcJ - Cosmético de la Alianza"] = {
286233,
},
["Bandera JcJ - Cosmético de la Horda"] = {
286234,
},
["Ghost Trap Activated (DNT)"] = {
286236,
},
["Conversación: Marcador alcanzado"] = {
286246,
},
["Waiting: Not Recommended"] = {
286251,
},
["Conversación: no recomendada"] = {
286252,
},
["Conversación: notada"] = {
286253,
},
["Waiting: Noted"] = {
286254,
},
["Repeler hacia adelante"] = {
286648,
},
["Teletransporte: Sagrario de Sef Iwen"] = {
286255,
},
["Filibustero velaniebla por un día"] = {
286257,
},
["Invocar filibustero velaniebla"] = {
286258,
},
["Visual de engendración de generador de escudo"] = {
286259,
},
["Reflejo exacto de visual de objetivo de farol"] = {
286261,
286264,
286286,
},
["Visual de objetivo de farol"] = {
286265,
286266,
286287,
286288,
},
["Capitán Galleta"] = {
286268,
},
["Conversación: ¡Es grande!"] = {
286273,
},
["Capa gastada"] = {
286277,
},
["Echar raíces"] = {
286278,
},
["Tromba velaniebla"] = {
286280,
},
["Perjuicio de generador de escudo destruido"] = {
286282,
},
["Prueba de perjuicio de generador de escudo destruido"] = {
286283,
},
["Destrucción de generador de escudo"] = {
286285,
},
["Daño severo"] = {
286289,
},
["Rastreador de salud del guardián"] = {
286291,
},
["Lanzamiento de IA - Tromba de cañón"] = {
286293,
},
["Salva de cohetes"] = {
286295,
},
["Golpe convincente"] = {
286305,
},
["Sylvanas parte"] = {
286308,
},
["Escudo del Vacío"] = {
286310,
302322,
314035,
316785,
443254,
457969,
1213562,
1215567,
1220595,
1252511,
1253593,
1253828,
1265994,
1293007,
},
["Invocar máquina topo 01"] = {
286311,
},
["Invocar máquina topo 02"] = {
286312,
},
["Montando un prototipo de bombardero"] = {
286323,
},
["Invocar guardia de fuego"] = {
286325,
286359,
},
["Piedra de hogar del tragafuegos"] = {
286331,
},
["Enviando señal a cañoneros"] = {
286332,
},
["Salvaguarda de Gladiador"] = {
286341,
286342,
288756,
293809,
},
["Imprecación de Gladiador"] = {
286348,
286349,
294127,
302144,
305105,
305106,
305108,
305109,
305249,
305251,
305252,
358259,
360090,
363715,
},
["Waiting: Enough for Now"] = {
286352,
},
["Piedra de hogar del juerguista de la Fiesta de la Cerveza"] = {
286353,
},
["¡Atemorizado!"] = {
286363,
},
["Llamada desde el Vacío"] = {
286371,
287124,
},
["Aterrizando"] = {
286372,
350452,
},
["Frío de la muerte"] = {
286373,
1252813,
1252816,
},
["Scroll Visual"] = {
286376,
},
["Zambullida de lanza"] = {
286377,
286386,
286389,
286391,
},
["Sedado"] = {
286380,
465184,
},
["Pastel de carne y miel"] = {
286381,
},
["Poder empíreo"] = {
286390,
286392,
286393,
326732,
326733,
},
["Invocar Cosechador"] = {
286398,
},
["Zarza sujetadora"] = {
286404,
},
["Sujetado por el Cosechador"] = {
286406,
},
["Jaina con el 70% de salud"] = {
286411,
287968,
},
["Ping Mortar"] = {
286413,
},
["Kill Shield Generator Instakill and Visual"] = {
286417,
},
["Cancel Personal Phase"] = {
286419,
286456,
},
["Grupo de abordaje de estribor"] = {
286421,
},
["Driver Visual"] = {
286422,
},
["Dispersión espiritual"] = {
286430,
},
["Núcleo necrótico"] = {
286431,
286433,
286434,
},
["Descargar núcleo necrótico"] = {
286435,
},
["Tormenta de jade en remolino"] = {
286436,
286439,
},
["Portal para mascotas interdimensional"] = {
286438,
},
["Océano"] = {
286442,
286444,
},
["Llamada de la naturaleza"] = {
286445,
},
["Ira de la Luz"] = {
286447,
286740,
415731,
415732,
415735,
415736,
},
["Combo necrótico"] = {
286450,
289568,
},
["Retroalimentación: Océano"] = {
286457,
},
["Retroalimentación: Tormenta"] = {
286458,
},
["Retroalimentación: Vacío"] = {
286459,
},
["Conversación: ¡Abortar!"] = {
286460,
},
["Energizar robot"] = {
286462,
286463,
286720,
286722,
},
["Desplegar generadores de escudo"] = {
286465,
},
["Starboard Boarding Party Spawn"] = {
286470,
},
["Mecántula"] = {
286472,
286478,
286514,
},
["Golpe energizado"] = {
286473,
},
["Stun Bot Death Visual"] = {
286479,
},
["Choque antimanipulación"] = {
286480,
286516,
},
["Cachorro de truenagarto"] = {
286482,
},
["Cría de Pa'ku"] = {
286483,
},
["Engendro de Krag'wa"] = {
286484,
},
["Conversación: Ya fue suficiente"] = {
286485,
},
["Espíritus en armonía"] = {
286487,
286488,
},
["Llamarada insidiosa"] = {
286501,
},
["Invocar disparo de cañón"] = {
286506,
},
["Aluvión con hachas doloroso"] = {
286509,
},
["Misión aceptada"] = {
286515,
},
["Teletransporte: Mekkatorque"] = {
286519,
},
["Fort Daelin Assassination Phasing"] = {
286522,
},
["Disparando cañón"] = {
286527,
},
["Check if quests accepted (DNT)"] = {
286530,
286933,
305995,
306109,
325586,
},
["Inteligencia"] = {
286533,
},
["Conversation: My Choice"] = {
286535,
},
["Invoca a La Camarera Negra"] = {
286542,
286555,
},
["Invocar alma de sacerdote mareal"] = {
286544,
},
["Invocar alma de sacerdotisa mareal"] = {
286545,
},
["Mordida afilada"] = {
286546,
},
["Transmutar: hierbas a anclas"] = {
286547,
},
["Light's Judgment (DNT)"] = {
286557,
},
["Velo de las mareas"] = {
286558,
},
["Engrandeciendo"] = {
286559,
},
["Céfiro de Talanji"] = {
286564,
286566,
},
["Desvanecimiento de Talanji"] = {
286568,
},
["Música de la Horda de Garganta Grito de Guerra"] = {
286572,
},
["Nada personal"] = {
286573,
286579,
286581,
289467,
},
["Cucaracha mecánica"] = {
286574,
},
["Música de la Alianza de Garganta Grito de Guerra"] = {
286575,
},
["Rata leprosa"] = {
286576,
},
["Invoca a La Camarera"] = {
286577,
},
["Crédito de reemplazo de cetro"] = {
286578,
},
["Perr-O-Alarma"] = {
286582,
},
["¡Corre por tu vida!"] = {
286583,
},
["Música de preparación"] = {
286584,
},
["Danza de Chi-Ji"] = {
286585,
286586,
286587,
325201,
325202,
438439,
438443,
},
["Sostener lanza"] = {
286590,
},
["Cancel Fog (DNT)"] = {
286591,
},
["Zuldazar Attack (DNT)"] = {
286594,
},
["Carga de gigavoltios"] = {
286597,
286646,
287757,
},
["Lanzamiento de IA - Bomba de girocóptero"] = {
286598,
},
["Señalando pilotos de girocóptero"] = {
286599,
},
["Hide Rakera (DNT)"] = {
286600,
288673,
},
["Hide Talanji (DNT)"] = {
286601,
},
["Hide Rokhan (DNT)"] = {
286602,
288670,
},
["Efecto de cuerda del gancho de agarre"] = {
286604,
286620,
414440,
},
["Marejada torrencial"] = {
286606,
286618,
286619,
286626,
286627,
286629,
286633,
287571,
},
["Cancel Hide Rakera (DNT)"] = {
286607,
},
["Cancel Hide Talanji (DNT)"] = {
286608,
},
["Cancel Hide Rokhan (DNT)"] = {
286609,
},
["Cancel Raptor Summon (DNT)"] = {
286610,
},
["Activar Raal"] = {
286611,
},
["Cosméticos de máquina topo"] = {
286614,
},
["Ride Raal's Pterrordax (DNT)"] = {
286628,
286632,
},
["Dilución sanguínea"] = {
286630,
},
["Reconstrucción sanguínea"] = {
286631,
},
["Cancel Pterrordax Summon (DNT)"] = {
286634,
},
["Teletransporte: banda de Zuldazar"] = {
286635,
},
["Canalización de portal al Exodar"] = {
286636,
},
["Teletransporte: Crisol de Tormentas"] = {
286637,
},
["Reliquias de poder"] = {
286638,
286639,
286642,
286643,
},
["Enviar evento: Llegada de máquina voladora"] = {
286640,
},
["Reproducir cinemática de luna de sangre"] = {
286641,
},
["Invocación sanguínea"] = {
286644,
},
["Termodegradación sanguínea"] = {
286647,
},
["Cromatografía sanguínea"] = {
286649,
},
["Recalibración sanguínea"] = {
286651,
},
["Desuello doble sanguíneo"] = {
286652,
},
["Alteración sanguínea"] = {
286654,
},
["Pterrordáctilo entrenado - Salir en el objetivo"] = {
286655,
},
["Arrojar calabaza"] = {
286661,
286681,
},
["Teletransporte de eliminación"] = {
286663,
288948,
369233,
369234,
369235,
},
["Expulsión sanguínea"] = {
286665,
},
["Arrojar nabo"] = {
286682,
},
["Arrojar calabacín"] = {
286683,
},
["Arrojar zanahoria"] = {
286684,
},
["Invocación de Elune"] = {
286687,
286691,
},
["Summon Sentry Bunny"] = {
286697,
286707,
310983,
311297,
},
["Mirada de Bwonsamdi"] = {
286699,
},
["Generar núcleo de energía"] = {
286702,
286712,
},
["Omnicanalización de naturaleza"] = {
286705,
},
["Canalización de portal a Pandaria"] = {
286709,
},
["Deslevitador X-52"] = {
286710,
286711,
286713,
},
["Ruby Visual"] = {
286715,
},
["Opal Visual"] = {
286716,
},
["Cosmetic - Gnome w/ Gun"] = {
286717,
},
["Emerald Visual"] = {
286721,
},
["Topaz Visual"] = {
286723,
},
["Espíritu resucitado"] = {
286724,
1247992,
1247995,
1247996,
1248005,
},
["Mekkatorque Phase Token Dummy"] = {
286728,
},
["Cosmetic - Black Smoke + Fire"] = {
286730,
},
["Ataque falso"] = {
286734,
},
["Protocolo antimanipulación"] = {
286735,
},
["Furia de ascuas"] = {
286737,
},
["Montar hasta la costa"] = {
286738,
},
["Bendición de la Orden de las Ascuas"] = {
286739,
},
["Machaque necrótico"] = {
286742,
},
["Canalización lunar"] = {
286743,
},
["Always Hit Effect Flag Test"] = {
286745,
},
["Always Hit Effect Flag Test (Heartbeat Resist)"] = {
286746,
},
["Ping Dissenter: Reason"] = {
286759,
},
["Ping Dissenter: Threaten"] = {
286760,
},
["Ping Dissenter: Attack"] = {
286761,
},
["Kill Credit: Zocalo Dissenter"] = {
286762,
},
["Cólera de la guerrera nocturna"] = {
286777,
289156,
289157,
289159,
},
["Óbito concentrado"] = {
286779,
},
["Ladrido aterrador"] = {
286780,
},
["Lanzamiento de caja periódico"] = {
286781,
},
["Comandar a Bwefya"] = {
286782,
},
["Municiones de azerita"] = {
286783,
286800,
286801,
286890,
286918,
},
["Cancel Conversation (DNT)"] = {
286787,
287458,
287479,
},
["Tanque miniaraña"] = {
286790,
},
["Filo apestado"] = {
286802,
286803,
286805,
},
["Sanación Zarpamarrón"] = {
286804,
},
["Diamond Visual"] = {
286806,
},
["Cola para Rama oscura"] = {
286808,
},
["Sapphire Visual"] = {
286812,
},
["Cola para Guardianes atormentados"] = {
286813,
},
["Cola para Falla de Aln"] = {
286814,
},
["Cola para Acueductos arqueados"] = {
286815,
},
["Cola para El Athenaeum real"] = {
286816,
},
["Cola para Aguja de la noche"] = {
286817,
},
["Cola para El alza del traidor"] = {
286818,
},
["Cola para Prueba de valor"] = {
286819,
},
["Cola para Las puertas del infierno"] = {
286820,
},
["Cola para Salones de los lamentos"] = {
286822,
},
["Cola para Cámara del Avatar"] = {
286823,
},
["Cola para La caída del Falsario"] = {
286824,
},
["Cosmetic - Blue Smoke"] = {
286825,
},
["Cola para Brecha de la Luz"] = {
286826,
},
["Cola para Descenso Prohibido"] = {
286827,
},
["Cola para El Fin de la Esperanza"] = {
286828,
},
["Cola para Trono del Panteón"] = {
286829,
},
["Amethyst Visual"] = {
286831,
},
["Cadenas infernales"] = {
286832,
286834,
286835,
286836,
286954,
286978,
286979,
287142,
290813,
290814,
},
["Ánima de mimbre"] = {
286837,
},
["Conversación: Queja"] = {
286839,
},
["Pulso resonante"] = {
286840,
},
["Ráfaga resonante"] = {
286842,
286843,
1237117,
1237125,
},
["Enfoque resonante"] = {
286844,
286848,
374543,
1237122,
1237123,
},
["Cetro de potenciamiento"] = {
286849,
},
["Cola para la Batalla por Costa Oscura"] = {
286850,
},
["Viaje a Costa Oscura"] = {
286852,
},
["Interactuar (Invocar a Bon Voyage 6000)"] = {
286853,
286891,
},
["Portal: Puerto de Zandalar"] = {
286854,
},
["Cohete goblin - Jugador (Lanzamiento al revés)"] = {
286858,
},
["Cancelar conversación: Queja"] = {
286859,
},
["Vuelta en cohete"] = {
286860,
},
["Catarata resonante"] = {
286861,
286862,
286888,
},
["Lanzamiento de bombardero"] = {
286863,
},
["Bifocales biónicos emergentes"] = {
286864,
},
["Bifocales biónicos 4N1-M4-D0S"] = {
286865,
},
["Bifocales biónicos 4N1-M4-D0S cargados"] = {
286866,
},
["Gafas girapiñones emergentes"] = {
286867,
},
["Gafas girapiñones 4N1-M4-D4S"] = {
286868,
},
["Gafas girapiñones 4N1-M4-D4S cargadas"] = {
286869,
},
["Ópticas ortogonales emergentes"] = {
286870,
},
["Ópticas ortogonales 4N1-M4-D4S"] = {
286871,
},
["Ópticas ortogonales 4N1-M4-D4S cargadas"] = {
286872,
},
["Anteojos sintéticos emergentes"] = {
286873,
},
["Anteojos sintéticos 4N1-M4-D0S"] = {
286874,
},
["Anteojos sintéticos 4N1-M4-D0S cargados"] = {
286875,
},
["Cañonada"] = {
286876,
286885,
286892,
},
["Reacción forzada: Bancal de los Elegidos"] = {
286879,
},
["Kill Credit: Prelate Kaj'ra"] = {
286893,
},
["Kill Credit: Terrace Priest"] = {
286895,
},
["Kill Credit: Terrace Dissenter"] = {
286896,
},
["Vial de llamas"] = {
286898,
401470,
401471,
},
["Enfoque elemental"] = {
286899,
395694,
},
["Escudo resonante"] = {
286900,
},
["Contragolpe resonante"] = {
286901,
},
["Géiser volátil"] = {
286902,
286903,
},
["Activar arma"] = {
286908,
},
["Omnicanalización del Vacío"] = {
286909,
286910,
},
["Freno volátil"] = {
286911,
},
["Interactuar (Invocar Bombardero experimental de Pozzik)"] = {
286912,
},
["Drew Test"] = {
286914,
358608,
},
["Piedra de alquimista de mareas"] = {
286921,
},
["Piedra de alquimista animada"] = {
286922,
},
["Piedra de alquimista eterna"] = {
286923,
},
["Capitán Hartford"] = {
286924,
},
["Bombardero de Pozzik - Jugador (Lanzamiento al revés)"] = {
286925,
},
["Vuelta en Bombardero de Pozzik"] = {
286926,
},
["Dominar elemental"] = {
286927,
290658,
},
["Poco común"] = {
286928,
},
["Pterrordáctilo - Vuelo - Punto de identificación de cadena de caracteres"] = {
286929,
},
["Recuerdo perdido"] = {
286930,
286937,
286939,
286941,
287003,
},
["Élite poco común"] = {
286931,
},
["Advertencia a los jugadores de liberación de sello (Reprensión) - Ra'wani"] = {
286934,
},
["Advertencia a los jugadores de liberación de sello (Expiación) - Ra'wani"] = {
286935,
},
["Paladin Dummy Retribution Warning"] = {
286936,
},
["Paladin Dummy Reckoning Warning"] = {
286938,
},
["Warmachine Cosmetics"] = {
286940,
},
["Explosión media"] = {
286942,
},
["Letargo entrópico"] = {
286944,
},
["Legado de los Barbabronce"] = {
286946,
290845,
},
["Legado de los sin'dorei"] = {
286948,
290839,
},
["Trueno tectónico"] = {
286949,
286967,
286976,
},
["Crédito de inicio de JR"] = {
286950,
},
["Crédito de JR completado"] = {
286951,
},
["Teletransporte al portanaves"] = {
286952,
},
["Púa de pluma"] = {
286953,
290480,
},
["Múrloc titán"] = {
286955,
},
["Regeneración elemental"] = {
286956,
},
["Teleport to Darkshore"] = {
286957,
286958,
286959,
286960,
286961,
286962,
},
["En piloto automático"] = {
286964,
313079,
},
["¡Fuera de control! (Teletransporte)"] = {
286966,
},
["Fuera de control (Advertencia)"] = {
286968,
344601,
344652,
428935,
449230,
},
["¡Fuera de control! (Periódico - Advertencia)"] = {
286969,
},
["Dar órdenes al elemental de agua"] = {
286970,
},
["Cancelar: En piloto automático"] = {
286972,
},
["Explosión de vendaval"] = {
286973,
306289,
307041,
307047,
310205,
323777,
1259804,
},
["Recuerdo perdido 1"] = {
286977,
},
["Omnibot Aura"] = {
286982,
},
["Water Gun Aura"] = {
286983,
},
["Recuerdo perdido 2"] = {
286984,
},
["Recuerdo perdido 3"] = {
286985,
},
["Recuerdo perdido 4"] = {
286986,
},
["Ascuas abrasadoras"] = {
286987,
286988,
},
["Ascua desatada"] = {
286989,
},
["Army Leaves (DNT)"] = {
286990,
},
["Puño de las mareas"] = {
286997,
},
["Cargo Bot Aura"] = {
287001,
},
["Visuales de Bombardero de Pozzik"] = {
287002,
},
["¡Lo logramos!"] = {
287004,
},
["¡Fracaso!"] = {
287005,
},
["Finish Water Fight (DNT)"] = {
287006,
},
["Cancel Water Elemental Summon (DNT)"] = {
287007,
287219,
288903,
288912,
289946,
289947,
},
["Cancelar: Listo para luchar"] = {
287011,
},
["Fase de cambio"] = {
287024,
},
["Crear visual de escudo"] = {
287025,
},
["Contrabandista"] = {
287028,
287113,
},
["Piloto de girocóptero - Hombre 01"] = {
287035,
305608,
},
["Guía al Vacío"] = {
287050,
},
["Clima de Tempestión"] = {
287051,
},
["Re-descombobulador"] = {
287052,
},
["Furia de Xuen"] = {
287055,
287062,
287063,
396166,
396167,
396168,
440833,
440837,
},
["Invocación torva"] = {
287059,
287060,
},
["Montar a Grong"] = {
287061,
287393,
287394,
287395,
287396,
287397,
},
["Flechas negras"] = {
287064,
287066,
287067,
287068,
287069,
287075,
289968,
290023,
},
["Partida de Tol Dagor"] = {
287065,
1216229,
1217895,
},
["Acumular poder"] = {
287070,
},
["Oro líquido"] = {
287072,
287073,
1218152,
1218155,
1218156,
1303396,
1303397,
1303399,
},
["Orden de Xal'atath"] = {
287076,
},
["Miembro de la brigada de ciudadanos"] = {
287079,
},
["Silbato de la brigada de ciudadanos"] = {
287080,
},
["Fisura congelada"] = {
287082,
287083,
287084,
},
["Colocando madera"] = {
287085,
},
["Ghost Trap Periodic Search (DNT)"] = {
287086,
},
["Colocando seda"] = {
287088,
},
["Colocando núcleo de poder rúnico"] = {
287089,
},
["Controlar a la bestia de batalla"] = {
287090,
287091,
305069,
},
["Inspirar a los fuegos fatuos"] = {
287092,
},
["Consecuencias temibles"] = {
287093,
287097,
},
["Red de cazador"] = {
287094,
},
["Domar al oso"] = {
287095,
},
["Generador de agujeros de gusano"] = {
287098,
287226,
287952,
288232,
},
["Lazo cardíaco"] = {
287104,
287105,
287106,
},
["Warn Players of Ire of the Deep - Laminaria"] = {
287107,
},
["Cosecha pavorosa"] = {
287109,
287116,
287147,
},
["Teletransportación equivocada"] = {
287114,
},
["Reparaciones de emergencia"] = {
287118,
291077,
305129,
362308,
432837,
1218295,
},
["[DNT] Visibility Aura - Talanji"] = {
287121,
},
["Golem Assembly FX (DNT)"] = {
287123,
},
["Convicción de rectitud"] = {
287126,
},
["[DNT] Cancel Vis + Send eVent"] = {
287128,
},
["[DNT] Kill Credit, Despawn Clones, Cancel Conversation"] = {
287131,
},
["Vehicle Riding Aura"] = {
287132,
},
["Llamando refuerzos"] = {
287133,
332076,
},
["Alquiler de escafandras"] = {
287137,
356076,
},
["Cannon Aura"] = {
287138,
},
["Combate mortal"] = {
287143,
},
["Derecho de salvoconducto"] = {
287146,
},
["[DNT] Pa'ku Priest Blessing"] = {
287149,
},
["Prototipo de arma de bombardero"] = {
287150,
287152,
287157,
287164,
287204,
287207,
288830,
438302,
438441,
},
["Pilotear submarino"] = {
287151,
},
["[DNT] Akunda Priest Blessing"] = {
287153,
},
["[DNT] Bwonsamdi Priest Blessing"] = {
287154,
},
["[DNT] Krag'wa Priest Blessing"] = {
287155,
},
["[DNT] Kimbul Priest Blessing"] = {
287156,
},
["[DNT] Gonk Priest Blessing"] = {
287158,
},
["King Rastakhan P1 -> P2 Conversation"] = {
287165,
},
["Proudmore Gryphon - Exit at End"] = {
287166,
},
["Descombobulación"] = {
287167,
},
["Explosión de expositor de municiones"] = {
287168,
},
["Salva electrizante"] = {
287169,
},
["Infundir el vudú"] = {
287173,
287182,
},
["Finish Blood Gate Fight (DNT)"] = {
287176,
},
["Comunión con el viento"] = {
287177,
451576,
},
["Cancel Battlebeast (DNT)"] = {
287180,
},
["Interact (Summon Pozzik's Experimental Bomber)"] = {
287186,
},
["Canalización de portal a Shattrath"] = {
287187,
288540,
},
["Grupo de abordaje de babor"] = {
287188,
},
["Port Boarding Party Spawn"] = {
287189,
},
["Canalización de portal a Azsuna"] = {
287193,
288451,
},
["Área de combate de absolución"] = {
287195,
},
["Generic Pointer Arrow"] = {
287196,
},
["Lacayo guardián"] = {
287197,
},
["Lanzar torpedo"] = {
287201,
},
["Credit - Highborne Relic Destroyed"] = {
287206,
},
["Golem Assembled Event (DNT)"] = {
287211,
},
["Pollen-Coated Swarm Cosmetic"] = {
287212,
},
["The Hunt for Sylvanas: Tobias Mistmantle Guardian Aura"] = {
287217,
},
["Evil Twin Force Cast"] = {
287222,
},
["Fuego de artillería del M.I.D.A.S."] = {
287227,
287228,
},
["Haz ritual (azul/negro)"] = {
287230,
},
["Casco de dominación"] = {
287231,
},
["Dilución acuosa"] = {
287234,
},
["Reconstrucción acuosa"] = {
287235,
},
["Explosión de gas de añublo"] = {
287236,
},
["Ritual Beam (Yellow/Black)"] = {
287241,
},
["Ritual Beam (Red/Black)"] = {
287242,
},
["Prototipo de armamento"] = {
287246,
},
["Wavecrest Gryphon - Exit at End"] = {
287249,
},
["Cosecha temprana"] = {
287251,
287253,
287255,
},
["Yeti atado"] = {
287252,
},
["Manantial de maná"] = {
287259,
287260,
287261,
},
["Resplandor de Luz"] = {
287268,
287269,
287280,
287285,
287286,
325966,
325983,
325984,
414593,
416618,
416619,
418339,
},
["Invocación acuosa"] = {
287270,
},
["Cromatografía acuosa"] = {
287271,
},
["Recalibración acuosa"] = {
287272,
},
["Desuello doble acuoso"] = {
287273,
},
["Alteración acuosa"] = {
287274,
},
["Fuera bombas"] = {
287277,
287281,
472627,
472628,
472629,
1231792,
},
["Cosmetic - Gnomish Mind Control Cap"] = {
287278,
},
["Termodegradación acuosa"] = {
287279,
},
["Indignación de criafría"] = {
287283,
287303,
287320,
287321,
287331,
287334,
287338,
377251,
},
["Cristal de maná recogido"] = {
287287,
},
["Vial ofuscador"] = {
287288,
},
["Clone Ping Nearby Clones - Cancel Ritual Beams"] = {
287290,
},
["Ansia del fin"] = {
287291,
287292,
},
["Poner a punto"] = {
287293,
290338,
469675,
},
["Puesto a punto"] = {
287297,
289186,
},
["Reino de N'Zoth"] = {
287298,
},
["Cambio de mareas"] = {
287300,
287302,
},
["Reproducir luna de sangre"] = {
287304,
},
["Clone Ping Nearby Clones - Despawn Bunny"] = {
287306,
},
["Iluminada"] = {
287307,
},
["Twilight Reagent Visual"] = {
287311,
},
["Monitor de jugador de asedio"] = {
287315,
},
["Cancel Horde cannoneers (DNT)"] = {
287317,
},
["Summon: Tiki Army (Bunny)"] = {
287318,
},
["Escuchar Ansia de sangre"] = {
287323,
287324,
1246381,
1246383,
1246465,
1246467,
},
["Tiki Army - Ride Aura (Ritual)"] = {
287326,
},
["Tiki Army - Reverse Cast Ride Aura (Ritual)"] = {
287327,
},
["Cohete defensivo"] = {
287329,
287335,
287341,
},
["Fin inevitable"] = {
287333,
288576,
454434,
1261409,
},
["Promesa de liberación"] = {
287336,
287337,
287340,
},
["Teletransporte a invocador"] = {
287344,
},
["Mina reptante - Abandonar vehículo"] = {
287345,
},
["Ejército tiki"] = {
287346,
},
["Cancel Vehicle Auras + Teleport"] = {
287351,
290147,
},
["Invocar: Ejército tiki (Máscara de espíritus)"] = {
287352,
},
["Examinar"] = {
287354,
301174,
301187,
316350,
323998,
327321,
347872,
355104,
355105,
386618,
386644,
1214928,
1214936,
1229750,
1229753,
1233145,
1233358,
1233359,
1233486,
1233653,
1233864,
1235083,
1235089,
1235092,
1235094,
1260750,
},
["Revelación repentina"] = {
287355,
287356,
287360,
360513,
},
["Bruto infestado"] = {
287358,
},
["Invocar: Ejército tiki (Máscara de sombras)"] = {
287359,
},
["Invocar: Ejército tiki (Máscara de poder)"] = {
287361,
},
["Brea abrasadora"] = {
287363,
287365,
287896,
287921,
290889,
},
["Supervisor"] = {
287364,
287366,
287367,
287495,
288317,
288323,
},
["Tajo de las sombras"] = {
287369,
296447,
361057,
362653,
362654,
},
["Poder opresivo"] = {
287370,
287478,
},
["Espíritus de locura"] = {
287371,
287453,
},
["Invocar recursos"] = {
287382,
287532,
287533,
287534,
},
["Invocar hierro"] = {
287387,
287388,
287389,
287390,
},
["Placeholder RTC Announce"] = {
287399,
287407,
287416,
352290,
352291,
355478,
},
["AI - High Value Target"] = {
287400,
},
["Orden al peón"] = {
287401,
287403,
},
["Cohete antiarmadura"] = {
287404,
},
["Lanzacohetes antiarmadura"] = {
287408,
},
["Máscara de sombras"] = {
287409,
},
["Canalización de portal a Boralus"] = {
287413,
},
["Runa purificadora"] = {
287414,
},
["Fallen Soldier Visual"] = {
287415,
},
["Renovación angelical"] = {
287419,
},
["Túnel del Vacío"] = {
287423,
},
["Ruina de ladrones"] = {
287424,
},
["Subir"] = {
287428,
288445,
291200,
299545,
311726,
311727,
311731,
334234,
334242,
337589,
347549,
398273,
417664,
417670,
449796,
449802,
465806,
465814,
466610,
466611,
466613,
468800,
1215418,
1293627,
1293642,
1293645,
1293648,
1297639,
},
["Máscara de espíritus"] = {
287429,
},
["Canalización de portal a Lunargenta"] = {
287432,
},
["Haz congelado"] = {
287437,
375401,
375573,
391825,
},
["Desplazamiento caótico"] = {
287438,
289383,
290369,
291146,
},
["Poción del ojo revelador"] = {
287443,
287447,
287448,
287449,
},
["Change Seats (DNT)"] = {
287451,
},
["Máscara de poder"] = {
287462,
},
["Maintain Phase"] = {
287463,
},
["Dar órdenes a las minas"] = {
287464,
},
["Sombra de Elune"] = {
287467,
287468,
287471,
},
["Oración por los caídos"] = {
287469,
},
["Canalización de portal a Zandalar"] = {
287470,
},
["Explosión vital"] = {
287472,
399226,
399230,
},
["Ping Captive"] = {
287473,
320264,
345401,
},
["Suministros entregados"] = {
287474,
287572,
},
["Suministros caídos"] = {
287475,
287477,
287483,
},
["Horde Cannoneers Firing (DNT)"] = {
287488,
},
["Suministros 1"] = {
287491,
},
["Suministros 2"] = {
287492,
},
["Receta: Vara de encantamiento de Iwen"] = {
287499,
},
["Suministros 3"] = {
287500,
},
["Suministros 4"] = {
287501,
},
["Suministros 5"] = {
287502,
},
["Tigre alfa"] = {
287503,
287504,
},
["Toxinas venenosas"] = {
287505,
},
["Alzavientos"] = {
287506,
290500,
290501,
357633,
},
["Rugido destrozamentes"] = {
287507,
},
["Chilling Touch Exclusion Aura"] = {
287508,
},
["Oleada antinatural"] = {
287511,
},
["Corteza agostada"] = {
287520,
},
["¡Ka-buuum!"] = {
287525,
287526,
},
["Trotatormentas"] = {
287527,
287528,
},
["Paquete de explosivos"] = {
287530,
290190,
},
["Invocar furia de la marea"] = {
287536,
},
["Aliento apestoso"] = {
287537,
288482,
315077,
315081,
385186,
388060,
},
["Ciénaga apestada"] = {
287538,
287539,
288483,
},
["Arrojar añublo"] = {
287540,
287541,
287542,
},
["Invocar pestezno"] = {
287551,
287552,
287553,
341790,
},
["Protección envolvente"] = {
287566,
287568,
287603,
},
["Water FX"] = {
287567,
},
["[DNT] Despawn Personal Phase"] = {
287569,
321872,
350823,
362570,
397728,
},
["Test Reputation"] = {
287570,
},
["Aterrizaje goblin"] = {
287574,
},
["Retirar peón"] = {
287578,
289253,
289275,
},
["Pasar páginas"] = {
287579,
},
["[DNT] Preload Personal Phase"] = {
287583,
},
["Orbe de sangre"] = {
287593,
},
["Invocar al Centinela V-1337"] = {
287595,
},
["Dar órdenes a marinero de cubierta"] = {
287596,
287597,
},
["Cadenas de girocóptero"] = {
287598,
},
["Puntos de presión"] = {
287599,
450432,
457389,
},
["Conduciendo un tanque araña"] = {
287600,
},
["Autodestrucción de lanzacohetes"] = {
287601,
},
["Usar catalejo"] = {
287602,
},
["Baluarte de los ancianos"] = {
287604,
287605,
},
["Puños de furia demencial"] = {
287606,
},
["Seleccionando objetivo de autodestrucción de lanzacohetes"] = {
287607,
},
["Desarraigado"] = {
287608,
},
["Ingeniería gnómica superior"] = {
287614,
},
["Camino de Niuzao"] = {
287615,
287616,
287623,
},
["Esperando a Niuzao"] = {
287617,
},
["Comentario de Xal'atath"] = {
287620,
},
["Invocar ravasaurio domado"] = {
287621,
},
["Yugo de escarcha"] = {
287626,
1292206,
1297953,
},
["Fase uno de recrecimiento de árbol"] = {
287627,
},
["Aspiradora de azerita"] = {
287630,
287634,
287635,
287636,
287682,
287690,
},
["Brebajes del boticario"] = {
287631,
287633,
},
["Disparo lineal"] = {
287632,
287666,
},
["Fragmentos de caos"] = {
287637,
287656,
287658,
287660,
320412,
387386,
387387,
387390,
},
["Añublo del boticario"] = {
287638,
},
["Bálsamo del boticario"] = {
287639,
},
["Marcar a Jaina para que empiece el JR de abandonar muelles"] = {
287641,
},
["Activador de evento de JR"] = {
287646,
},
["JR - Activador de evento de partida para Okri y Taelia"] = {
287647,
},
["Hojas resonantes"] = {
287649,
287650,
287653,
},
["Entrar a la Visión de N'Zoth"] = {
287655,
287991,
294620,
294651,
302608,
305200,
},
["Hambre sin fin"] = {
287662,
287664,
287665,
287668,
287669,
287674,
297255,
297294,
297302,
362576,
362581,
362582,
1303124,
},
["Turbopuños"] = {
287681,
},
["Forma de naga"] = {
287684,
},
["¡Por el dio' de la sangre!"] = {
287688,
},
["Vínculo intangible"] = {
287692,
287693,
},
["Invocar a Zekhan"] = {
287694,
287698,
},
["Crédito - Combustible completo"] = {
287695,
},
["Reparaciones rápidas"] = {
287697,
},
["Estratagema superior"] = {
287699,
287700,
287701,
},
["Subir al bote de contrabandistas."] = {
287704,
},
["Disparos a mansalva"] = {
287707,
287711,
287715,
336867,
336869,
391559,
391561,
},
["Buen paseo"] = {
287709,
},
["Mazazo"] = {
287712,
295992,
361399,
368662,
386532,
418566,
1313630,
},
["Fuera de los límites"] = {
287713,
287714,
287901,
296303,
297458,
330262,
332967,
339747,
377810,
377868,
382607,
382609,
382612,
382613,
431390,
442297,
460058,
1226971,
1226974,
1235107,
1235109,
1240191,
1240196,
1248155,
1254406,
1254407,
1277739,
1278913,
},
["[DNT] Clear All"] = {
287716,
287726,
287728,
287738,
287753,
292340,
294506,
295562,
310671,
421184,
422663,
429470,
435279,
},
["Muerte negada"] = {
287717,
287719,
287722,
287723,
352950,
352951,
352952,
354527,
},
["[DNT] Summon Prey of Krag'wa"] = {
287725,
},
["[DNT] Summon Talanji"] = {
287727,
},
["Resguardo empíreo"] = {
287729,
287730,
287731,
387791,
387792,
},
["Explosión de peste"] = {
287732,
},
["[DNT] Summon Spawn 01"] = {
287734,
},
["[DNT] Summon Spawn 02"] = {
287735,
},
["[DNT] Summon Spawn 03"] = {
287736,
},
["[DNT] Summon Spawn 04"] = {
287737,
},
["Cosmetic - Lamp Post Aura"] = {
287741,
287743,
287746,
},
["Cordura - Barra de poder"] = {
287742,
319942,
321135,
321140,
321398,
},
["[DNT] Frog Tracker"] = {
287744,
},
["Orbe de fuerza"] = {
287747,
},
["[DNT] Completion Ping"] = {
287748,
287936,
294399,
339764,
1284362,
},
["¡Maniobras evasivas!"] = {
287751,
},
["[DNT] Summon Controller"] = {
287752,
1318237,
1318242,
1318252,
1318253,
1318254,
1318273,
1318274,
1318275,
},
["[DNT] Summon Start"] = {
287754,
},
["Visual de jinete"] = {
287755,
},
["Transformación de trogg"] = {
287756,
287758,
290530,
},
["Activador general 01"] = {
287761,
},
["Furia de Thunderaan"] = {
287768,
287801,
287802,
},
["Conciencia de N'Zoth"] = {
287769,
301125,
},
["Daño inverso"] = {
287771,
290461,
342928,
372163,
372204,
372215,
},
["¡Largo!"] = {
287772,
},
["Púlsar arcano"] = {
287773,
287784,
287790,
305179,
},
["Talismán ankh antiguo"] = {
287774,
287775,
287777,
287778,
287786,
},
["Cosmetic Sparks"] = {
287776,
288139,
288154,
292560,
339898,
},
["Ritual de relámpagos"] = {
287779,
287783,
},
["Cruce de puente de hielo"] = {
287782,
},
["Objetivo completado - Incursiones (Actualizar auras/fase)"] = {
287785,
},
["Bomba de combustible goblin"] = {
287787,
},
["Pistola goblin"] = {
287791,
466973,
466974,
},
["Bombeando"] = {
287799,
287860,
310107,
},
["Bombear"] = {
287800,
310110,
},
["Ambidextro"] = {
287803,
287805,
287808,
287809,
287810,
287811,
},
["Infestar máquina topo"] = {
287812,
},
["Romper el casco"] = {
287814,
288268,
},
["Usar cañón de mano improvisado"] = {
287816,
},
["Lucha o fuga"] = {
287818,
287821,
287827,
},
["Voluntad de Krag'wa"] = {
287819,
},
["[DNT] Periodic Decrease Scale"] = {
287820,
},
["Terror de la mente"] = {
287822,
287828,
},
["[DNT] Transition Visual"] = {
287823,
287892,
287893,
287894,
312423,
},
["[DNT] Fade From Black"] = {
287824,
300473,
},
["[DNT] Mod Scale -10% Stacking"] = {
287826,
},
["Infusión secreta"] = {
287829,
287830,
287831,
287835,
287836,
287837,
388491,
388496,
388497,
388498,
388499,
388500,
},
["Cañón de mano improvisado"] = {
287838,
287868,
},
["Visual de bandera marcadora"] = {
287839,
288474,
},
["Lanzamiento al revés de Reflejo exacto"] = {
287844,
310783,
},
["Canalizar"] = {
287846,
290825,
324469,
325631,
326013,
326080,
326639,
327172,
327173,
327524,
328526,
328702,
328717,
331173,
331182,
331235,
334268,
337380,
337382,
337386,
337394,
337451,
339464,
339492,
341389,
344146,
344637,
},
["Cohetes goblin"] = {
287847,
289280,
},
["Ultrasobrecarga"] = {
287850,
},
["Megacañón"] = {
287854,
287855,
287881,
},
["Gestos de Valtrois"] = {
287865,
287866,
},
["Santuario de Sombras"] = {
287869,
},
["Estandarte voldunai"] = {
287871,
},
["Falla mortal"] = {
287872,
288048,
289893,
318999,
319091,
319126,
},
["Frenesí voldunai"] = {
287873,
},
["Inspiring Charge - End"] = {
287875,
},
["Explosión de alimaña"] = {
287877,
287885,
},
["¡Asedio!"] = {
287878,
},
["[DNT] Combat Ping"] = {
287879,
305676,
},
["[DNT] Dummy Ping Periodic"] = {
287880,
},
["Storm's Empowerment Dummy"] = {
287883,
287884,
},
["GMOD Damaged - (STM)"] = {
287886,
287888,
},
["Poderío de la tormenta"] = {
287887,
},
["Poderío de la gran tormenta"] = {
287889,
},
["Metralla de ovejas"] = {
287891,
},
["¡Quemazón!"] = {
287895,
287922,
},
["Pulsando un botón"] = {
287897,
287899,
287918,
287919,
},
["V.I.G.O.R. activado"] = {
287915,
287916,
290042,
290051,
290052,
},
["Sobrecarga oscilante"] = {
287917,
},
["Flagelo filoso"] = {
287926,
},
["Vinculación de agua"] = {
287927,
},
["Marcar oveja detonante"] = {
287929,
},
["Vulpera por un día"] = {
287932,
},
["Invocar vulpera"] = {
287933,
},
["Bálsamo de la naturaleza"] = {
287938,
287940,
},
["Vientos raudos"] = {
287939,
287941,
287946,
},
["[DNT] Talanji Force Cast"] = {
287944,
},
["Objeto brillante"] = {
287945,
},
["Reprensión final"] = {
287947,
290786,
355614,
355718,
355772,
},
["[DNT] Credit Delay"] = {
287949,
},
["[DNT] Kill Credit + Ping Talanji"] = {
287951,
},
["Tiempo de reutilización del V.I.G.O.R."] = {
287967,
},
["[DNT] Windwrap State"] = {
287969,
},
["Invocar diablo de polvo"] = {
287971,
},
["Cancelar vehículo"] = {
287975,
},
["Lanzamiento de IA - Tótem extintor"] = {
287977,
},
["Tótem extintor"] = {
287979,
},
["Ping Rosaline to Start RP Leaving landing"] = {
287980,
},
["Rp Depart Event Trigger for NPCs by Rosaline"] = {
287981,
},
["Raíces de Onus"] = {
287983,
},
["Corrientes extintoras"] = {
287984,
},
["Crecimiento tranquilo"] = {
287986,
},
["Warn Players of Catastrophic Tides- Laminaria"] = {
287987,
},
["Ataque de mascota"] = {
287988,
},
["Invocar can de añublo"] = {
287990,
},
["Niebla horrorosa"] = {
287994,
},
["Embozo eléctrico"] = {
287995,
},
["Raptor zandalari bebé"] = {
287996,
},
["Corredor"] = {
287997,
},
["Ascendido"] = {
287998,
296484,
336695,
340344,
},
["Espejo de destino entrelazado"] = {
287999,
291170,
},
["Marcar Plumeria liberada"] = {
288001,
},
["Susurro de N'Zoth"] = {
288002,
288005,
300022,
300023,
315395,
315396,
315520,
315521,
315645,
315647,
316737,
317375,
317377,
317380,
},
["Trecker"] = {
288006,
},
["Aviah - Exit at End"] = {
288007,
},
["Tanzil"] = {
288009,
},
["Buscacorsarios"] = {
288013,
},
["Mortal"] = {
288017,
},
["Hechicero"] = {
288018,
},
["Quejumbroso"] = {
288019,
},
["Caótico"] = {
288020,
},
["Barrera diamantina"] = {
288024,
288034,
295643,
},
["El jugador entra al calabozo"] = {
288025,
},
["Pan de bayas silvestres"] = {
288027,
288028,
288029,
},
["Filete y patatas condimentados"] = {
288030,
288032,
288033,
},
["A Frozen Path Through Time: On Aura Removed Start Quest"] = {
288031,
},
["Lanzamiento de mascota de Devorar magia"] = {
288035,
},
["Cosmetic - Chef's Hat visual for Ghoul"] = {
288036,
},
["Objetivo marcado"] = {
288037,
288038,
},
["Descarga mareal"] = {
288040,
},
["Elemental impetuoso"] = {
288045,
288046,
288083,
},
["Lanzamiento de mascota de Bloqueo de hechizo"] = {
288047,
},
["Gota de agua volátil"] = {
288052,
},
["Ráfaga marchitante"] = {
288053,
367503,
367504,
367705,
},
["Loro de ley"] = {
288054,
},
["Ferocidad desbocada"] = {
288056,
288060,
389603,
},
["Encadenada"] = {
288063,
288064,
344210,
},
["Aura de objetivo de Ira de las profundidades (Sin jugadores)"] = {
288069,
},
["Al acecho"] = {
288079,
288146,
288158,
288202,
302331,
346998,
358696,
},
["Acero frío, sangre caliente"] = {
288080,
288084,
288085,
288087,
383959,
383978,
},
["Meteoro de caos"] = {
288081,
288082,
},
["Ráfaga impetuosa"] = {
288086,
1271431,
},
["Luz de la habitación de Rastkhan"] = {
288088,
},
["Ocultarme"] = {
288089,
},
["Oscuridad de habitación de Rastkhan"] = {
288092,
},
["Invocar elemental de tormenta de arena"] = {
288093,
},
["Ruptura de añublo"] = {
288094,
289163,
},
["Traslación a sitio de intervalo"] = {
288096,
},
["Tallado rúnico"] = {
288097,
469379,
},
["Ascuas humeantes"] = {
288101,
288102,
},
["Maldición de languidez"] = {
288103,
},
["Teletransporte a Cámaras de Piedra"] = {
288106,
},
["COSMETIC - Bonfire W/ Smoke  (1.0, Low Performance) (DNT)"] = {
288107,
},
["Raíces inmovilizadoras"] = {
288108,
336777,
},
["Visual de orbe de Ira de las profundidades"] = {
288110,
},
["Aura de llegada a Corona de Hielo"] = {
288112,
},
["Picotazo abrasador"] = {
288116,
1307095,
},
["Pico abrasador"] = {
288120,
369925,
426951,
429580,
429599,
466064,
466091,
1283541,
1283544,
},
["Pensamiento raudo"] = {
288121,
288125,
288126,
},
["Cosmetic - ChannelCastOmni Breakable (Mage - Fire)"] = {
288130,
},
["Tormenta inminente"] = {
288131,
376098,
376117,
376118,
376144,
376151,
376154,
377705,
385312,
394864,
454907,
1251356,
1251357,
1251366,
1251367,
1254864,
1254867,
1254869,
1254870,
1264790,
1264791,
1264796,
},
["Incapacitar aturdebot"] = {
288132,
},
["Cosmetic - ChannelCastOmni Breakable (Warlock - Fire)"] = {
288134,
},
["Jailor of the Damned - Abandon"] = {
288135,
},
["Cosmetic - ChannelCastOmni Breakable (Shaman - Lightning)"] = {
288136,
},
["On the Strider (DNT)"] = {
288137,
},
["A Burning Path Through Time: On Aura Removed Start Quest"] = {
288138,
},
["Pterrordáctilo - Salir al final"] = {
288140,
},
["Garras de dragón"] = {
288149,
},
["Puesto a prueba"] = {
288151,
342264,
},
["¡Vástago, ayúdame!"] = {
288153,
},
["Colocar farol"] = {
288155,
288157,
288512,
},
["F.U.R.I.A."] = {
288156,
288173,
288286,
288295,
290048,
290722,
290723,
},
["Debilidad de azerita"] = {
288159,
},
["Remove All Visuals"] = {
288160,
},
["Pasivo"] = {
288161,
288177,
288178,
288179,
288180,
288181,
302612,
302793,
428569,
},
["Abandon Quest (DNT)"] = {
288163,
339501,
343773,
344209,
},
["Cañones equipados"] = {
288168,
},
["Estela gélida"] = {
288170,
},
["Poción de estados alternos"] = {
288176,
},
["Poción de durabilidad"] = {
288182,
},
["Reemplazar desarmado con ofensa de monje"] = {
288185,
},
["Salva de chispas"] = {
288188,
302060,
302088,
302103,
302125,
302128,
383917,
383935,
384351,
},
["Marca de la tormenta"] = {
288190,
288192,
},
["Marca de los mares"] = {
288191,
288195,
},
["Deuda de Bwonsamdi"] = {
288193,
},
["Trato de Bwonsamdi completado"] = {
288194,
},
["Kill Credit Exit Not via Quest Transport"] = {
288200,
},
["Dejar de controlar un cañón"] = {
288208,
},
["Resucitar esqueleto"] = {
288215,
},
["Ritual de extremaunción"] = {
288217,
288290,
328362,
328363,
},
["Hielo refractivo"] = {
288219,
},
["A Shattered Path Through Time: On Aura Removed Start Quest"] = {
288222,
},
["Talk to Jaina Credit"] = {
288224,
},
["A Shrouded Path Through Time: On Aura Removed Start Quest"] = {
288225,
},
["Establecer nivel de piedra angular: 14"] = {
288227,
},
["Establecer nivel de piedra angular: 13"] = {
288228,
},
["Establecer nivel de piedra angular: 12"] = {
288229,
},
["Establecer nivel de piedra angular: 11"] = {
288230,
},
["Establecer nivel de piedra angular: 10"] = {
288231,
},
["Establecer mapa de piedra angular: Atal'Dazar"] = {
288235,
},
["Provisión de explosivos"] = {
288236,
},
["Establecer mapa de piedra angular: Puerto Libre"] = {
288237,
},
["Establecer mapa de piedra angular: Reposo de los Reyes"] = {
288239,
},
["Establecer mapa de piedra angular: Santuario de la Tormenta"] = {
288241,
},
["Establecer mapa de piedra angular: Asedio de Boralus"] = {
288242,
},
["Establecer mapa de piedra angular: Templo de Sethraliss"] = {
288243,
},
["Establecer mapa de piedra angular: ¡¡El FILÓN!!"] = {
288244,
},
["Controlador de engendro de Laminaria"] = {
288245,
},
["Establecer mapa de piedra angular: Bardoma"] = {
288246,
},
["Establecer mapa de piedra angular: Tol Dagor"] = {
288247,
},
["Establecer mapa de piedra angular: Mansión Tarjasenda"] = {
288248,
},
["Agregar afijo de piedra angular: Infestado"] = {
288250,
},
["Ruptura flamígera"] = {
288256,
},
["Especial de Pernolatón"] = {
288270,
288272,
},
["Fuga de vapor"] = {
288271,
288334,
},
["Archimaga de hielo"] = {
288274,
},
["Botín de guerra"] = {
288275,
},
["A toda velocidad"] = {
288279,
307335,
332598,
1283948,
},
["Furia de Yu'lon"] = {
288282,
},
["Invocación de Yu'lon"] = {
288283,
289521,
},
["Línea de llamas"] = {
288288,
288291,
},
["Suelo ártico"] = {
288297,
288408,
288409,
288510,
},
["Panel suelto"] = {
288299,
},
["Salva necrótica"] = {
288300,
317367,
451268,
},
["Oscuridad de la luna"] = {
288301,
288302,
288303,
},
["Huesos llameantes"] = {
288306,
288316,
288318,
288359,
},
["Propagador de peste"] = {
288314,
},
["Esquirlas glaciales de prueba"] = {
288322,
},
["Esquirlas glaciales"] = {
288324,
288325,
303779,
303781,
303782,
},
["Arreglando teletransportador"] = {
288326,
},
["Zarpa afilada de Kimbul"] = {
288328,
288330,
288332,
288333,
},
["Atractor de goren oxidado de Kaz"] = {
288335,
},
["Invocar goren"] = {
288336,
},
["Ventilar calor"] = {
288337,
288338,
288366,
},
["Rayo glacial"] = {
288345,
288347,
288363,
288400,
298269,
300083,
303575,
303576,
303577,
340769,
340770,
1280958,
},
["¡Pila de goren!"] = {
288346,
},
["Summon Rokhan  Ride (DNT)"] = {
288349,
},
["Cancel Hide Talanji  (DNT)"] = {
288350,
},
["Cancel Hide Rokhan  (DNT)"] = {
288351,
},
["Play Scene - Shen-zin Su"] = {
288353,
},
["Circuitos energizados"] = {
288356,
},
["Invocar mascota mina reptante"] = {
288357,
},
["Pulso energizado"] = {
288360,
},
["WQ05 Aura: Is In Quest Area"] = {
288361,
},
["Especial de Pernolatón listo"] = {
288362,
},
["Water Check"] = {
288369,
288370,
},
["Estragos umbríos"] = {
288381,
288382,
},
["Mares vengativos"] = {
288392,
289905,
},
["Wipe Teleport"] = {
288396,
288397,
},
["Magia arcana"] = {
288398,
288399,
},
["Ability Callout Corsair on the Port Side"] = {
288401,
288405,
},
["Citizen Brigade - Orc Mask"] = {
288402,
},
["Bomba de combustible gnómica"] = {
288404,
},
["Ability Callout Corsair on the Starboard Side"] = {
288406,
288407,
},
["Mano de escarcha"] = {
288412,
288414,
288416,
288419,
288434,
288569,
288676,
1262769,
1262935,
1262981,
1263249,
1263263,
},
["Jump Starting (DNT)"] = {
288413,
},
["Mago de los muertos"] = {
288417,
288544,
290187,
390196,
},
["Ice Wall Sound Bunny [DNT]"] = {
288418,
291183,
},
["Cosmetic - ChannelCastOmni Breakable (Shaman - Shadow Spirits)"] = {
288427,
},
["Invocar Alma de Fatalidad"] = {
288435,
},
["Play Zandalari Transport IGC"] = {
288436,
},
["Rakera's Army (DNT)"] = {
288437,
},
["Zarpabruna"] = {
288438,
},
["Establecer cordura"] = {
288439,
},
["Caída de hielo"] = {
288441,
288475,
288479,
288484,
288507,
303569,
303571,
},
["Doomsoul - Reverse Cast Ride Aura"] = {
288442,
},
["Doomsoul - Ride Aura"] = {
288446,
},
["Jaina RP Intro"] = {
288447,
},
["Invocar a Kelsey en tanque"] = {
288448,
},
["Puerta de la muerte"] = {
288449,
451063,
},
["Exit Doomsoul (Teleport)"] = {
288450,
},
["Yunque y martillo"] = {
288452,
288455,
},
["Doomsoul Spells (Launch)"] = {
288453,
},
["Doomsoul Spells (In Air)"] = {
288454,
},
["Locura: Terror"] = {
288457,
},
["Player Proxy"] = {
288458,
288461,
288465,
},
["Canalización de portal a Ashran"] = {
288462,
},
["Invocar Espíritu altonato"] = {
288463,
288464,
},
["Proxy de jugador"] = {
288467,
290414,
290420,
291596,
291597,
307275,
312085,
312086,
},
["Ping Teammate"] = {
288469,
},
["Desvanecer proxy de jugador"] = {
288470,
},
["Tecla remota"] = {
288472,
},
["Aura de resistencia a las sombras"] = {
288477,
288509,
295668,
295669,
},
["¡Liberar el Alma de Fatalidad!"] = {
288478,
},
["Visuales del Alma de Fatalidad"] = {
288480,
},
["Centinela de Costa Oscura"] = {
288486,
},
["Visuales de Alma de Fatalidad (Ritual)"] = {
288489,
},
["Entregar madera"] = {
288490,
},
["Expulsión de llamas"] = {
288491,
467519,
1250223,
},
["Cadáver chamuscado"] = {
288492,
},
["Quimera de Vallefresno"] = {
288495,
},
["Quintin Cosmetic Cast"] = {
288498,
},
["Kodo aterrorizado"] = {
288499,
},
["Sable de la noche umbrío"] = {
288503,
},
["Sable de la noche kaldorei"] = {
288505,
},
["Sable de la noche arenoso"] = {
288506,
},
["Activador de área de Alma de Fatalidad"] = {
288508,
},
["Empujar botín"] = {
288513,
291208,
297222,
297226,
297263,
319986,
319988,
319989,
327197,
348047,
357674,
357675,
357681,
368570,
368575,
368589,
374076,
377468,
377515,
377571,
377721,
377757,
377905,
456076,
1232106,
},
["Cancel: Doomsoul Spells (Launch)"] = {
288514,
},
["Comida de ravasaurio"] = {
288515,
288528,
288680,
},
["Explosión de Alma de Fatalidad"] = {
288519,
288547,
288678,
},
["Núcleo de magma goblin"] = {
288520,
},
["Tornado sofocante"] = {
288526,
288534,
},
["Derretido"] = {
288527,
},
["Dominado por el Vacío"] = {
288550,
},
["Vida mágica"] = {
288555,
},
["Locura: Confusión"] = {
288559,
},
["Afligido por la Locura"] = {
288566,
},
["Finalizar ritual"] = {
288567,
323946,
323947,
324050,
},
["Cancel: Doomsoul Spells (In Air)"] = {
288568,
},
["Intuición primitiva"] = {
288570,
288571,
288573,
},
["Marcar a los actores de \"Donde muere la esperanza\""] = {
288574,
},
["Talanji Talks (DNT)"] = {
288577,
},
["Invocar grifo Plumatormenta - Salida"] = {
288578,
},
["Busca un tributo"] = {
288580,
288593,
},
["Ráfaga de Cyclarus"] = {
288582,
},
["Brincador de marisma azul"] = {
288587,
},
["Brincador de marisma amarillo"] = {
288589,
},
["Detective Ray"] = {
288592,
},
["Corazones"] = {
288594,
288607,
},
["Gota de agua de Hydrath"] = {
288595,
},
["Arcane Harpoon Visual Effect [DNT]"] = {
288596,
},
["Antárbol siempreardiente"] = {
288597,
},
["Medusa del Vacío"] = {
288598,
},
["Ralentización superior"] = {
288599,
},
["Zur'aj el Agotado"] = {
288600,
},
["Mapa de exploración de la Séptima Legión"] = {
288601,
288605,
},
["Mapa de exploración de los Honorables"] = {
288602,
288608,
},
["Exhumar magia"] = {
288606,
},
["Aspecto de Jani"] = {
288610,
288632,
},
["Jani Laugh"] = {
288611,
},
["Jani accept tribute"] = {
288612,
},
["Carrying Munitions  Ready to Toss"] = {
288615,
},
["Tribute Received Tracker"] = {
288620,
},
["Carrying Munitions Status"] = {
288622,
},
["Lanzar tributo"] = {
288625,
},
["Llevando un tributo"] = {
288626,
},
["Robar brillante"] = {
288630,
1259737,
},
["Gloria del alba"] = {
288634,
288636,
392958,
392959,
},
["Segunda parte"] = {
288643,
},
["Stun Bot No Rider Visual"] = {
288646,
},
["Doomsoul Restart (Teleport)"] = {
288648,
},
["Ensamblaje del Vórtice"] = {
288649,
},
["Purga de los loa"] = {
288650,
},
["Dejar de estar a cargo de un cañón de arpón"] = {
288655,
},
["Jaina Skybox"] = {
288662,
},
["Lanza devastadora"] = {
288665,
288666,
288671,
288799,
298270,
337120,
337124,
337126,
339724,
},
["Rocío neblinoso"] = {
288669,
},
["Mekkatorque Death Effects"] = {
288672,
},
["[DNT] Carry Barrel"] = {
288674,
344821,
},
["Burbujas limpiadoras"] = {
288677,
},
["Pelar papa"] = {
288679,
},
["Grifo a Vientos Alisios"] = {
288683,
},
["Create Conversation: Ask about Shipwright"] = {
288687,
},
["Compañía del Vacío"] = {
288689,
},
["Invocar ravasaurio creado por el Vacío"] = {
288690,
},
["\"Spell Components\" Complete"] = {
288691,
},
["Goblin Hellion - Exit during Flight"] = {
288695,
},
["Fingir muerte de Mekkatorque"] = {
288708,
},
["Montar murciélago"] = {
288709,
},
["Caballito de mar de agua salada"] = {
288711,
},
["Vetecuerno petrapiel"] = {
288712,
},
["Blink to Intermission Spot Center"] = {
288713,
},
["Alatemible sanguinario"] = {
288714,
},
["Imagen prismática"] = {
288715,
288734,
288747,
289589,
},
["Caída flamígera"] = {
288716,
288717,
288718,
},
["Cazador brotasangre"] = {
288720,
},
["Tronaescamas isleño"] = {
288721,
},
["Yegua resucitada"] = {
288722,
},
["Army Moving (DNT)"] = {
288730,
},
["Dissolve On Death"] = {
288732,
},
["Intangibilidad"] = {
288733,
},
["Krolusko caparazón de rubíes"] = {
288735,
},
["Krolusko caparazón azur"] = {
288736,
},
["Invocar fuego fatuo enojado"] = {
288737,
288738,
},
["Roca de rebote"] = {
288739,
288741,
},
["Sable de la luna de la sacerdotisa"] = {
288740,
},
["Cancel All Scenes (DNT)"] = {
288743,
288866,
288879,
289218,
},
["Protección de la naturaleza"] = {
288744,
290056,
454027,
454029,
},
["Zandalari Army in Nazmir (DNT)"] = {
288746,
},
["Poder seductor"] = {
288749,
288757,
288777,
288784,
289190,
290519,
290522,
290523,
},
["Alliance Fleet in Nazmir (DNT)"] = {
288751,
},
["Transformación caótica"] = {
288754,
388112,
},
["Tabla de maderatorcida"] = {
288758,
288818,
},
["Kill Credit: Fog Ward"] = {
288759,
292015,
},
["[DNT] Cosmetic - Fog Stalker Aura"] = {
288760,
288763,
288764,
},
["Escudo de camuflaje"] = {
288761,
},
["Tecnología de camuflaje gnómica"] = {
288767,
288768,
},
["Anim Replacement - Mount Ride - Ready Joust"] = {
288772,
},
["Anim Replacement"] = {
288773,
441716,
},
["Ride Stun Bot Final Stage"] = {
288775,
},
["Summon Dark Iron Support (DNT)"] = {
288776,
288785,
},
["Guja kaldorei"] = {
288778,
288779,
288782,
},
["Alma dispuesta"] = {
288783,
350137,
},
["Sostener bolsa"] = {
288787,
1247153,
},
["Zona de radiación de gigavoltios"] = {
288792,
},
["Dark Ranger Ready"] = {
288794,
},
["Liberar a Aspafresno"] = {
288797,
},
["Almas vinculadas"] = {
288802,
288804,
288839,
288841,
1295909,
1295910,
1295911,
},
["Cancel Conversation: Approach Mask"] = {
288817,
},
["Rastakhan Teleport Cheat"] = {
288820,
},
["Hechizos de quimera"] = {
288821,
},
["Cancelar hechizos de quimera"] = {
288823,
},
["Arma de bombardero estándar"] = {
288824,
288825,
292542,
},
["Rugido de estampida mejorado"] = {
288826,
},
["Flema electrificada"] = {
288827,
288877,
},
["Llamar raptor"] = {
288828,
},
["Soporte vital"] = {
288831,
},
["Cañón destructor Mk. II"] = {
288832,
},
["Prelate Teleport Cheat"] = {
288833,
},
["Headhunter Teleport Cheat"] = {
288834,
},
["Colega bocón"] = {
288835,
},
["Mirada depredadora"] = {
288836,
},
["Siegebreaker Teleport Cheat"] = {
288837,
},
["Bwonsamdi Teleport Cheat"] = {
288838,
},
["Lanzar pertrechos"] = {
288840,
288842,
290355,
356706,
},
["Abrazo demoníaco"] = {
288843,
},
["Alma resucitada"] = {
288844,
},
["Hojarruna sangrienta"] = {
288845,
288846,
288847,
289339,
289347,
289348,
289349,
},
["Astucia del nigromante"] = {
288848,
1278154,
},
["Maestro de puntadas"] = {
288849,
1281529,
},
["Fregando"] = {
288850,
},
["Rocola de Meerah"] = {
288851,
288865,
},
["Resucitar abominación"] = {
288853,
1237676,
1242608,
},
["Alliance in Zalamar (DNT)"] = {
288861,
290082,
},
["Caja musical de Meera"] = {
288862,
},
["Petrapiel bebé"] = {
288867,
},
["Estridador alacuero"] = {
288868,
},
["On Death Aura"] = {
288869,
},
["Necrófago en podredumbre"] = {
288870,
},
["Madera de Leñoscuro recolectada"] = {
288871,
288881,
},
["Favor de la val'kyr"] = {
288872,
},
["Alliance Outside Zul'jan (DNT)"] = {
288873,
},
["Cachorro lomopincho"] = {
288875,
},
["Alliance Army Charges (DNT)"] = {
288876,
},
["Hora de segar"] = {
288878,
288880,
288882,
},
["Cría de plumisombra"] = {
288889,
},
["Vigilaalba albino"] = {
288890,
},
["Golpe de eclipse"] = {
288891,
},
["Remando"] = {
288893,
288908,
},
["Zumbador aguijígneo"] = {
288895,
},
["Simio no-muerto"] = {
288900,
},
["Lord Canington"] = {
288901,
},
["Simio necrótico"] = {
288902,
},
["Simio letal"] = {
288905,
},
["Lenguazote"] = {
288910,
},
["Cariñitos"] = {
288914,
},
["Horroroso"] = {
288915,
},
["Vástago tronaescamas"] = {
288916,
},
["Octópodo carmesí"] = {
288919,
},
["Invocar meteoro"] = {
288920,
288921,
288922,
288925,
},
["Toca madera"] = {
288923,
},
["Estallido necrótico"] = {
288927,
305073,
334805,
334806,
345132,
345133,
345135,
345136,
345137,
470602,
},
["[DNT] Carry Toolbox"] = {
288929,
},
["Descomposición bullente"] = {
288930,
},
["Toc... toc... toc"] = {
288931,
},
["Cordura - Reducir cordura en el área negativa"] = {
288932,
},
["Safety Aura (DNT)"] = {
288934,
288935,
288936,
},
["8.1 Incursions - Drustvar - Holy Beam Channel 1 - Cosmetic (JRC)"] = {
288937,
},
["Radiación de gigavoltios"] = {
288939,
288940,
288982,
},
["Encender hoguera"] = {
288945,
},
["Restaurar cordura"] = {
288946,
316459,
1226774,
},
["Pacto traicionero"] = {
288953,
288964,
288981,
288989,
289007,
289014,
},
["Tomo empapado de sangre de susurros oscuros"] = {
288956,
},
["Susurros crecientes"] = {
288958,
},
["Temple mental"] = {
288961,
},
["Surgimiento de no-muerto"] = {
288965,
},
["Raíces desenredantes"] = {
288967,
288972,
},
["[DNT] Lumber Interact"] = {
288971,
289053,
},
["Prosperar en el caos"] = {
288973,
288997,
288999,
},
["[DNT] Create Conversation: To Drop-Off Point"] = {
288974,
},
["Sentidos en alerta"] = {
288979,
288985,
288988,
333490,
},
["[DNT] Maintain Summons"] = {
288984,
321720,
325732,
368516,
368771,
368779,
368781,
368783,
368787,
368871,
369170,
375096,
375478,
399782,
399980,
417263,
419514,
434230,
435651,
435718,
436014,
436026,
437180,
437212,
437214,
437218,
441727,
444448,
456795,
1231783,
1258740,
1279054,
1279387,
1279392,
1279417,
},
["Gigavolt Charge Dummy"] = {
288986,
},
["[DNT] Summon Units"] = {
288987,
288990,
288991,
288992,
288993,
292171,
},
["Invocar estridador vil"] = {
288994,
},
["[DNT] Area Trigger"] = {
288995,
342660,
343763,
419199,
434482,
434484,
434678,
440079,
448418,
1214495,
1215145,
1223855,
1237656,
1250412,
1250912,
1250958,
1255740,
},
["Madera pesada"] = {
289000,
},
["Más madera pesada"] = {
289001,
},
["Madera extrapesada"] = {
289003,
},
["Exit Doomsoul (End - No Teleport)"] = {
289005,
},
["Scream Sound FX"] = {
289006,
},
["Maldición de codicia"] = {
289009,
289011,
289016,
},
["For the Queen"] = {
289013,
},
["Not My Table"] = {
289015,
},
["Estridador vil"] = {
289017,
289018,
},
["Enorme"] = {
289023,
},
["Forma de misil"] = {
289031,
},
["Award Conquest 500"] = {
289035,
},
["Primera ofrenda de Jani"] = {
289039,
},
["Madera extremadamente pesada"] = {
289040,
},
["Reprensión de codicia"] = {
289041,
289042,
},
["A Call to Battle: On Aura Removed Start Quest"] = {
289044,
},
["[DNT] Log Carry"] = {
289057,
289903,
296055,
296056,
},
["Elegir a Jani"] = {
289059,
},
["Invocar mono"] = {
289060,
},
["Aliento de Akunda"] = {
289064,
289860,
},
["Miedo del macaco"] = {
289065,
},
["Safe Path [DNT]"] = {
289066,
},
["Llamado del jinete de murciélagos"] = {
289074,
289075,
},
["Invocar balista"] = {
289076,
},
["Jaina Transition to Iceberg"] = {
289077,
290346,
},
["The Arena Calls: On Aura Removed Start Quest"] = {
289081,
},
["M.I.D.A.S.-G"] = {
289083,
},
["Jaina RP Alliance Embellish Intro"] = {
289089,
},
["Kill All Tidepriests"] = {
289091,
},
["Despawn Ballista"] = {
289096,
},
["Jaina RP Alliance Embellish Phase Change"] = {
289100,
},
["Atracavientos de Dazar'alor"] = {
289101,
},
["Abandonar bestia de batalla"] = {
289102,
},
["Aro de ojo de kraken"] = {
289105,
},
["Mano de muerte"] = {
289131,
289137,
289140,
},
["Cuerno de guerra Grito de Guerra"] = {
289133,
},
["Cuerno de guerra Renegado"] = {
289134,
},
["Exit Doomsoul (Abandon - No Teleport)"] = {
289135,
},
["Canalización de portal a Dalaran"] = {
289141,
},
["Loa Wrath Controller (Heroic)"] = {
289152,
},
["Oro a borbotones"] = {
289155,
},
["Xal'atath despierta"] = {
289161,
},
["Implacabilidad imperecedera"] = {
289162,
},
["Favor de la guerrera nocturna"] = {
289164,
},
["Summon Free Cheat Glaive Thrower"] = {
289166,
},
["Subyugar fuego fatuo"] = {
289167,
},
["Propagar"] = {
289170,
},
["Summon Free Cheat Catapult"] = {
289171,
},
["[DNT] Ping Dorian"] = {
289172,
289189,
296073,
},
["Aro de ojo de kraken infundido"] = {
289174,
},
["Aro de ojo de kraken ornamentado"] = {
289175,
},
["Aro de ojo de kraken de las mareas"] = {
289179,
},
["Aro de ojo de kraken enérgico"] = {
289180,
},
["Aro de ojo de kraken eterno"] = {
289181,
},
["Jaina RP Phase Change 01"] = {
289183,
290915,
},
["Capucha de sobra de forestal oscuro"] = {
289184,
291147,
291148,
},
["Mythic Soul Controller"] = {
289187,
},
["[DNT] Stage 2"] = {
289191,
289192,
},
["Runa vantus: Grong el Aparecido"] = {
289193,
289194,
},
["Cerveza desorientadora"] = {
289197,
},
["Regresar a Bashal'Aran."] = {
289198,
289201,
},
["Tromba de hielo"] = {
289199,
289208,
375716,
375717,
375718,
1276948,
1276959,
1276967,
1276973,
},
["Ferocidad sin vida"] = {
289200,
289213,
},
["Guja oscura"] = {
289202,
289204,
289205,
289206,
289207,
289295,
304404,
304460,
},
["Liberar abominación"] = {
289203,
},
["Gas de Kelp'thar"] = {
289209,
},
["Alliance in Fallen Outpost (DNT)"] = {
289216,
},
["All Weekly Bonus Quests: Controller Aura"] = {
289234,
},
["Relámpago estático"] = {
289236,
289238,
289239,
1227639,
1227641,
1227642,
1227778,
1227793,
1234699,
1242310,
},
["Jaina Iceberg Transition"] = {
289244,
},
["Nave bombardera voladora"] = {
289246,
},
["Armadura COMPLOT"] = {
289248,
},
["Clear up Dissonance"] = {
289250,
},
["Update Phases - To Kill a Warden"] = {
289251,
},
["Imágenes prismáticas"] = {
289254,
},
["Battling Sira Moonwarden"] = {
289268,
},
["\"Where Hope Dies\" - Sira Fight Begun"] = {
289270,
},
["\"Where Hope Dies\" - Sira Fight Done"] = {
289272,
},
["Invocar anciano"] = {
289273,
},
["Remove Fighting Aura - To Kill a Warden"] = {
289274,
},
["Despawn Ancient"] = {
289276,
},
["Ángel de la resurrección: Brynja"] = {
289277,
},
["Gol'Bolar Mine Aura"] = {
289278,
},
["RPPM Debug 1"] = {
289281,
289282,
},
["RPPM Debug 2"] = {
289285,
289286,
},
["RPPM Debug 3"] = {
289287,
289288,
},
["RPPM Debug 4"] = {
289289,
289290,
},
["Lanzamiento bestial"] = {
289292,
289294,
289305,
289317,
289401,
289403,
289406,
},
["Jaina RP Phase Change 02"] = {
289293,
},
["Generic Quest Invisibility - No Standing - RMV"] = {
289296,
},
["Fijación de chispabot"] = {
289297,
},
["Restaurando cordura"] = {
289298,
294167,
},
["Avatar de la venganza humeante"] = {
289299,
},
["Venganza humeante"] = {
289304,
289306,
311979,
},
["Bestial Throw Target"] = {
289307,
},
["Glifo de las mareas"] = {
289311,
289312,
289313,
},
["Ráfaga de salvajismo"] = {
289314,
289315,
},
["Estrategia de salida"] = {
289322,
289323,
289324,
},
["Transformación de elemental de las mareas"] = {
289326,
},
["Unbound Water Elemental Transform"] = {
289328,
},
["Cangrejo gruñón"] = {
289330,
},
["Vuelo de Palanqueta"] = {
289333,
289460,
},
["Residuo de maná"] = {
289336,
289338,
},
["Ancla de mano"] = {
289337,
},
["Death of Rastakhan"] = {
289344,
},
["Llamado de Akunda"] = {
289350,
},
["Glifo de Estela de la Tormenta"] = {
289351,
289356,
},
["Transformación de elemental de agua de Canto Tormenta"] = {
289358,
},
["Vigía velonoche"] = {
289359,
},
["Llamado de Kimbul"] = {
289360,
},
["Despawn Shredder"] = {
289361,
},
["Invocación pandémica"] = {
289364,
289367,
289368,
386759,
386760,
386762,
},
["Raid Buff and Debuff applications [DNT]"] = {
289369,
},
["Venganza de Teldrassil"] = {
289371,
289374,
289375,
},
["Salto lacerante"] = {
289372,
289373,
},
["Mekkatorque Achievement Tester"] = {
289376,
289377,
289378,
},
["Ventisca en ciernes"] = {
289379,
289425,
},
["[DNT] Cosmetic Wicker Channel"] = {
289380,
},
["Mythic Dungeons: On Aura Removed Start Quest"] = {
289381,
},
["Colega nevado"] = {
289382,
289413,
},
["Arañazo de alma"] = {
289385,
},
["Muro de sufrimiento"] = {
289389,
289390,
289397,
289399,
289407,
289414,
},
["Ráfaga caótica"] = {
289393,
290358,
1214959,
},
["Muerte de Rastakhan"] = {
289394,
314558,
},
["Cofre del tesoro escondido"] = {
289395,
289396,
289398,
289402,
},
["Finalización de misión validada"] = {
289404,
},
["Nieve recolectada"] = {
289405,
289408,
289411,
},
["Impacto bestial"] = {
289412,
},
["Llamado de Gonk"] = {
289417,
},
["Maleficio masivo"] = {
289419,
},
["Llamado de Pa'ku"] = {
289420,
},
["Furia de Pa'ku"] = {
289421,
},
["El peso de la muerte"] = {
289423,
},
["Inmunidad a Pisotear"] = {
289426,
},
["Descarga mortal"] = {
289429,
324589,
330926,
340678,
340773,
340783,
344938,
361215,
387613,
430168,
440195,
453179,
1278893,
1278894,
},
["Rajadura infecciosa"] = {
289430,
},
["Montar con estilo"] = {
289433,
1213951,
},
["Ride Unamed Wat - Generic"] = {
289434,
384151,
},
["Vasija drust"] = {
289435,
},
["Interact  (Summon Stolen Krolusk WAT)"] = {
289436,
},
["Canalizar tormenta"] = {
289437,
470205,
},
["Llenar vasija"] = {
289438,
289450,
289451,
289452,
289453,
},
["Vasija drust 1"] = {
289441,
},
["Vasija drust 2"] = {
289442,
},
["Vasija drust 3"] = {
289443,
},
["Que la marea te purifique"] = {
289444,
290394,
},
["Vasija drust llena"] = {
289446,
},
["Bullente"] = {
289449,
},
["Interact  (Summon Armored Ram WAT)"] = {
289454,
},
["Montículo de nieve padre"] = {
289456,
},
["Interact  (Summon Sturdy Warhorse WAT)"] = {
289457,
},
["Visión bicromática"] = {
289458,
},
["Abanico de gujas"] = {
289459,
},
["Lanzamiento de prueba"] = {
289462,
},
["Pyramid Screen Effect"] = {
289463,
},
["Montículo de nieve hijo"] = {
289464,
},
["Intro Horn and Rumble - Sound"] = {
289466,
},
["Aparición de merodeador de las profundidade'"] = {
289468,
},
["[DNT] Summon Arthur"] = {
289470,
},
["[DNT] Cosmetic Transform"] = {
289473,
312464,
},
["Eco de Elune"] = {
289474,
},
["Interact  (Summon Honorbound War Wolf WAT)"] = {
289477,
},
["Aliento envolvente"] = {
289480,
325209,
358560,
},
["Verificación de mascota"] = {
289481,
},
["Venganza masiva"] = {
289483,
289485,
289486,
289492,
314745,
},
["Asedio congelado"] = {
289488,
289853,
289855,
},
["Ráfaga ardiente"] = {
289493,
},
["Cosmetic - ShaReadyCast Breakable (Shaman - Wind)"] = {
289499,
},
["Tótem aterrarenas"] = {
289503,
289505,
},
["Tótem aterrarenas (aparición)"] = {
289506,
},
["Ping to Waves At Dock"] = {
289508,
},
["Salto pulverizador"] = {
289509,
289510,
},
["Lustre incandescente"] = {
289522,
289523,
289590,
},
["Luminosidad incandescente"] = {
289524,
},
["Escalofrío perpetuo"] = {
289525,
289526,
},
["8.1 Warfront - World Boss - Bonus Roll"] = {
289527,
289529,
},
["8.1 Warfront - World Boss - Bonus Roll Prompt"] = {
289528,
289530,
},
["Caja de música Valiente"] = {
289531,
289532,
},
["Bufet de desayuno Colmilloáureo"] = {
289533,
289534,
290762,
},
["Cuenco de pez globo resplandeciente"] = {
289536,
291106,
291121,
291122,
},
["Dragón oculto"] = {
289542,
},
["Suave pero con firmeza"] = {
289547,
},
["Soltado"] = {
289548,
},
["Paso"] = {
289552,
},
["Mareatormenta glacial"] = {
289555,
},
["Interact  (Summon Rocket Ride WAT)"] = {
289557,
},
["Intro de viñeta"] = {
289558,
289559,
289561,
289562,
289564,
289565,
289566,
289608,
289609,
289610,
289611,
289612,
289613,
289614,
289615,
},
["Cierre de viñeta"] = {
289563,
},
["Interact  (Summon Forsaken War Charger WAT)"] = {
289569,
},
["Desminiaturizando"] = {
289571,
},
["Transferir esencia"] = {
289573,
},
["Goblin Ping (DNT)"] = {
289579,
289582,
289583,
289584,
},
["Ajustar escala a escala de maestro"] = {
289580,
},
["¡Por el rey!"] = {
289596,
290352,
418180,
418184,
},
["Profundidades agitadas"] = {
289600,
289617,
289618,
289619,
289621,
},
["Gorilabot reconstruido"] = {
289604,
},
["Araña mecánica reconstruida"] = {
289605,
},
["Cría de albatros"] = {
289606,
},
["Salida de emergencia"] = {
289616,
1221540,
1222883,
1222887,
1271709,
1279785,
},
["Cría de murciélago carmesí"] = {
289622,
},
["Pescando al grande"] = {
289624,
},
["Finish Airship Showdown (DNT)"] = {
289628,
},
["Cuervo de cobalto"] = {
289629,
},
["Inmunidad de victoria de aturdebot"] = {
289630,
},
["[DNT] Drust Vessel FX"] = {
289631,
},
["Abandon Vehicle (DNT)"] = {
289632,
289634,
},
["Anguila abisal violeta"] = {
289633,
},
["Estocada de espada"] = {
289636,
},
["Bruce"] = {
289639,
},
["[DNT] Bar Fill Aura"] = {
289643,
},
["Escudo de chispas"] = {
289644,
289648,
},
["Lurker Attack Controller"] = {
289646,
},
["Embate anfibio"] = {
289649,
289672,
},
["[DNT] Tree Grow 01"] = {
289651,
},
["[DNT] Deplete Energy Slow"] = {
289652,
},
["Boss Emerge Cutscene [DNT]"] = {
289653,
},
["8.1 Alliance Finale Cutscene [DNT]"] = {
289654,
},
["[DNT] Tree Die"] = {
289664,
},
["[DNT] Fill Energy Slow"] = {
289665,
},
["Power"] = {
289667,
289668,
289669,
289676,
289677,
289678,
289679,
289680,
289681,
289682,
289683,
289684,
289685,
289686,
289687,
343868,
344613,
344687,
344831,
344871,
344902,
345279,
345280,
346061,
346514,
347675,
347979,
},
["[DNT] Deplete Energy Fast"] = {
289688,
},
["[DNT] Tree Grow 02"] = {
289689,
},
["[DNT] Deplete Energy Wonky"] = {
289691,
},
["[DNT] Deplete Energy Wonky Cover"] = {
289692,
},
["[DNT] Fill Energy Wonky"] = {
289693,
},
["[DNT] - Flavor Spell 1"] = {
289694,
},
["[DNT] - Flavor Spell 2"] = {
289695,
},
["Golpes de electrochoque"] = {
289696,
},
["[DNT] - Flavor Spell 3"] = {
289697,
},
["[DNT] - Flavor Spell 4"] = {
289698,
},
["Amplificación de electrochoque"] = {
289699,
},
["[DNT] - Flavor Spell 6"] = {
289701,
305197,
305198,
},
["[DNT] - Flavor Spell 7"] = {
289702,
},
["[DNT] - Flavor Spell 8"] = {
289703,
},
["[DNT] - Flavor Spell 9"] = {
289704,
303146,
303147,
303148,
303149,
303150,
},
["Golpe de electrochoque"] = {
289705,
},
["Interact  (Summon Sky Screamer WAT)"] = {
289706,
},
["[DNT] - Flavor Spell 11"] = {
289708,
},
["[DNT] - Flavor Spell 12"] = {
289709,
},
["[DNT] - Flavor Spell 13"] = {
289710,
},
["[DNT] - Flavor Spell 14"] = {
289711,
},
["[DNT] - Flavor Spell 15"] = {
289712,
},
["[DNT] - Flavor Spell 16"] = {
289713,
},
["[DNT] - Flavor Spell 17"] = {
289714,
},
["[DNT] - Flavor Spell 18"] = {
289715,
},
["[DNT] - Flavor Spell 19"] = {
289716,
},
["[DNT] - Flavor Spell 20"] = {
289717,
289904,
},
["[DNT] Tree Grow/Die"] = {
289719,
},
["[DNT] Deplete All Energy"] = {
289723,
},
["Paracaídas goblin"] = {
289724,
},
["Jump Charge Point 1"] = {
289726,
289729,
},
["Llamado de Krag'wa"] = {
289730,
289733,
},
["Cosmetic Effects - Clever Kumali"] = {
289731,
289734,
},
["Jump Charge Point 3"] = {
289732,
},
["Clever Kumali Spawn (DNT)"] = {
289735,
},
["Inspiración de Andanada"] = {
289736,
289770,
289775,
},
["Generador de campo de defensa"] = {
289737,
},
["Crawler Mine: Leaving Area Warning"] = {
289740,
289769,
289787,
},
["Campo de defensa"] = {
289742,
},
["[DNT] Ulfar 01"] = {
289746,
},
["Prisión lumínica"] = {
289747,
},
["[DNT] Ulfar 02"] = {
289765,
},
["[DNT] Ulfar 03"] = {
289766,
},
["[DNT] Ulfar 04"] = {
289767,
},
["Zarpa cargada"] = {
289768,
289771,
466296,
466298,
},
["Peón vivo"] = {
289773,
},
["Luz de luna abrasadora"] = {
289774,
},
["Radiancia dorada"] = {
289776,
},
["Nitropropulsores"] = {
289777,
},
["Campo de fuerza defensivo"] = {
289778,
},
["Tree Regrowth Phase Two"] = {
289781,
},
["Tree Regrowth Phase Three"] = {
289782,
},
["Blight the Forest Phase One"] = {
289786,
},
["Blight the Forest Phase Two"] = {
289788,
},
["Zuldazar Reuse Spell 01"] = {
289789,
},
["Blight the Forest Phase Three"] = {
289790,
},
["Zuldazar Reuse Spell 02"] = {
289791,
},
["Zuldazar Reuse Spell 03"] = {
289792,
},
["Zuldazar Reuse Spell 04"] = {
289793,
},
["Zuldazar Reuse Spell 05"] = {
289794,
},
["Zuldazar Reuse Spell 06"] = {
289795,
},
["Zuldazar Reuse Spell 07"] = {
289796,
},
["Zuldazar Reuse Spell 08"] = {
289798,
},
["Zuldazar Reuse Spell 09"] = {
289799,
},
["Zuldazar Reuse Spell 10"] = {
289800,
},
["Zuldazar Reuse Spell 11"] = {
289801,
},
["Zuldazar Reuse Spell 12"] = {
289802,
},
["Zuldazar Reuse Spell 13"] = {
289803,
},
["Zuldazar Reuse Spell 14"] = {
289804,
},
["Zuldazar Reuse Spell 15"] = {
289805,
},
["Zuldazar Reuse Spell 16"] = {
289806,
},
["Zuldazar Reuse Spell 17"] = {
289807,
},
["Zuldazar Reuse Spell 18"] = {
289808,
},
["Zuldazar Reuse Spell 19"] = {
289810,
},
["Crear araña mecánica"] = {
289815,
},
["Crear gorila mecánico"] = {
289816,
},
["Protocolo protector"] = {
289817,
},
["Carrera de Grong"] = {
289819,
},
["Golpe menguante"] = {
289822,
},
["Cólera nocturna"] = {
289823,
},
["Barrera letal"] = {
289834,
},
["Malace Sombra"] = {
289842,
},
["¡Fuego rápido!"] = {
289845,
},
["Crawler Mine Mission Area"] = {
289851,
},
["Llamarada de trampa de fuego"] = {
289854,
289856,
289857,
},
["Achievement: One Shot, One Kill"] = {
289863,
289873,
},
["Tormenta reluciente"] = {
289864,
289867,
},
["Lancero maestro"] = {
289869,
},
["Cadena de relámpagos dorados"] = {
289870,
},
["Técnica refinada"] = {
289872,
},
["Blink to Intermission Spot"] = {
289886,
},
["Bombardero de añublo"] = {
289887,
},
["Avientagujas"] = {
289888,
},
["Muerte omnipresente"] = {
289890,
289892,
},
["Reverse General Trigger 9"] = {
289891,
},
["[DNT] Thornspeaker Channel"] = {
289899,
},
["Wind Up Periodic (Do Not Translate)"] = {
289900,
},
["[DNT] Credit - Buzzbox Destroyed"] = {
289901,
},
["Llegada a portal"] = {
289907,
453728,
},
["8.2 Nazjatar - PVP"] = {
289908,
},
["Partida de portal"] = {
289909,
453730,
},
["[DNT] Death Countdown"] = {
289919,
},
["Leave Warfront [DNT]"] = {
289921,
},
["Enter Tol Dagor"] = {
289923,
},
["Gigavolt Charge Tank Cover (DNT)"] = {
289930,
},
["Gigavolt Charge Tank Secondary Cover (DNT)"] = {
289934,
},
["Gigavolt Charge Raid Cover (DNT)"] = {
289935,
},
["Cancel Battling Sira Moonwarden [DNT]"] = {
289939,
},
["Polvo cristalino"] = {
289940,
400063,
472146,
1292553,
1298109,
},
["Player Test"] = {
289942,
},
["Ballista Barrel Safety Check"] = {
289949,
289950,
},
["[DNT] Kill Credit: Anduin's Wrath"] = {
289955,
},
["[DNT] Kill Credit: Dawnsailor"] = {
289956,
},
["[DNT] Kill Credit: Tiffin's Melody"] = {
289957,
},
["[DNT] Kill Credit: The Lionheart"] = {
289958,
},
["[DNT] Abandon"] = {
289962,
397481,
416282,
417206,
420651,
435444,
473058,
1265095,
},
["Haz de elemental de las mareas"] = {
289966,
},
["Teletransporte a bancal"] = {
289977,
},
["[DNT] Teleport to Stormwind Harbor"] = {
289979,
289990,
},
["Remolino cargado"] = {
289980,
289981,
289983,
289988,
289989,
},
["Jarabe de las diez tierras"] = {
289982,
},
["Desencantando"] = {
289991,
291239,
370357,
1242447,
1242448,
1242449,
1242540,
1242541,
1254594,
1254598,
1254599,
1258267,
1258268,
},
["Teletransporte al reino espiritual"] = {
289992,
},
["Cordura - Pérdida por segundo"] = {
289995,
},
["Bulbo volátil"] = {
289997,
289999,
290004,
290012,
290013,
},
["Reglas de combate"] = {
290008,
290009,
290010,
},
["Rasgadura arcana"] = {
290014,
},
["Combustión de bulbo volátil"] = {
290016,
290017,
},
["Agitado"] = {
290019,
329610,
364439,
},
["Decreto de la reina: Retorno"] = {
290026,
290027,
},
["Encantamiento primigenio"] = {
290028,
},
["Pólvora crepuscular"] = {
290031,
},
["Himno de fervor"] = {
290032,
},
["Bramido fortalecedor"] = {
290033,
},
["Cancelación de vuelo de Palanqueta"] = {
290034,
},
["El mejor de Gnomeregan"] = {
290039,
},
["Omni arcano"] = {
290040,
},
["Barrida de lanza"] = {
290045,
393426,
},
["¡Zandalar por siempre!"] = {
290047,
},
["Invocar imagen prismática"] = {
290050,
},
["[DNT] Summon Glaive Thrower"] = {
290054,
},
["[DNT] Despawn Glaive Thrower"] = {
290055,
},
["¡Wiii!"] = {
290058,
290167,
423942,
},
["[DNT] Ballista Bolt"] = {
290059,
},
["End All Scenes"] = {
290065,
},
["Estómago lleno"] = {
290068,
302936,
},
["Transformación de miedo"] = {
290072,
290074,
},
["Cosmetic Spell [Do Not Translate]"] = {
290073,
290191,
290562,
290563,
290653,
290844,
290849,
290850,
290851,
290856,
},
["Choque con iceberg"] = {
290075,
},
["Close Door"] = {
290076,
},
["Trainned Pterrordax - Exit at Target"] = {
290081,
},
["Move to Zul'jan (DNT)"] = {
290086,
},
["Escarcha replicante"] = {
290087,
290166,
},
["Bloqueo lumínico"] = {
290093,
290096,
290100,
290101,
290102,
290103,
290107,
},
["Recitar hechizo"] = {
290094,
},
["Libros voladores"] = {
290095,
1259827,
1259833,
1303812,
},
["Láser de defensa"] = {
290104,
},
["Palabra sagrada: Condena"] = {
290110,
},
["Núcleo purificado"] = {
290113,
361489,
},
["Eject Passenger 3"] = {
290115,
},
["Eject Passenger 4"] = {
290116,
},
["Eject Passenger 5"] = {
290117,
},
["Succión de tinta"] = {
290118,
},
["Extraer joya"] = {
290119,
},
["Proyectar luz"] = {
290120,
292371,
292373,
292387,
292389,
292391,
292392,
292393,
292394,
292395,
292396,
292414,
292415,
},
["Ub3r-Ensamblaje"] = {
290121,
},
["Summon Mount (DNT)"] = {
290122,
},
["Golpea ese tambor"] = {
290123,
},
["Receta: Martillo de herrería khaz'goriano"] = {
290124,
},
["Cancel Explosives Pack"] = {
290127,
},
["Soñador silvano"] = {
290132,
},
["Familiar vulpino"] = {
290133,
},
["Hogrus, puerco de la buena suerte"] = {
290134,
},
["Rp Start Credit"] = {
290135,
},
["Boss Emote Passed Points 0 @ Zone [DNT]"] = {
290137,
},
["Fuegos artificiales del poderío de la Horda"] = {
290151,
},
["Fuegos artificiales de Orgullo de León"] = {
290152,
300368,
307956,
},
["Abandon Quest (No Teleport)"] = {
290153,
},
["Transmorfador etéreo"] = {
290154,
290215,
},
["Cancel Vehicle Auras + No Teleport"] = {
290155,
},
["Área de disparo"] = {
290162,
},
["Boat Kill Credit"] = {
290168,
290171,
},
["[DNT] Summon Hippogryph"] = {
290170,
},
["Training Dummy - Night Elf Mask"] = {
290181,
},
["Training Dummy - Troll Male Mask"] = {
290182,
},
["Mindwarper Control Visual"] = {
290184,
},
["Caminata de Albóndiga"] = {
290185,
},
["Cosmetic - UseStanding Breakable"] = {
290188,
},
["Play RTC: [TDF] Tyrande's Ascension Credit"] = {
290194,
},
["Play RTC: [TDF] Tyrande's Ascension"] = {
290195,
},
["[DNT] Ready Rifle"] = {
290196,
},
["[DNT] Work w/ Wrench"] = {
290197,
},
["Aclamaciones periódicas"] = {
290198,
290199,
},
["Cancelar Raíces envolventes"] = {
290200,
},
["Capturando alma"] = {
290207,
290208,
290214,
290219,
},
["Plena floración"] = {
290213,
421419,
426775,
426855,
429673,
},
["Bendición de las espiras"] = {
290216,
},
["Bendición mayor de las espiras"] = {
290217,
},
["Bendición poderosa de las espiras"] = {
290220,
},
["Escape from Tol Dagor"] = {
290221,
},
["Azerite Flare Quest Complete"] = {
290222,
},
["Granada de añublo desintoxicado"] = {
290225,
},
["¡A girar!"] = {
290226,
290251,
290262,
290265,
},
["Frente de batalla: La Batalla por Costa Oscura"] = {
290228,
290253,
},
["Sello de moneda"] = {
290234,
290235,
},
["Pericia del manitas mayor"] = {
290240,
},
["Camino áureo"] = {
290243,
290244,
},
["Giratorio"] = {
290247,
290267,
308596,
},
["Luz del Mar"] = {
290249,
},
["Regalo ancestral"] = {
290254,
290641,
},
["Meca-Jockey"] = {
290255,
290256,
},
["Abandon Teleport"] = {
290257,
},
["Paquete de huida dañado"] = {
290259,
},
["Artillería sin explotar"] = {
290260,
},
["Sujetar yelmo"] = {
290261,
359486,
},
["Dádiva de los loa"] = {
290263,
290264,
},
["Caja celeste de Jaina"] = {
290269,
},
["Demon Blades and other AI Passives"] = {
290271,
},
["Espadas demoníacas"] = {
290272,
},
["Energía máxima"] = {
290275,
1249332,
1249339,
1249340,
1249341,
1249342,
1249343,
1249344,
1249345,
1249347,
1249348,
},
["Recuerdo de altonato"] = {
290279,
290280,
290283,
},
["Furia de la guerrera nocturna"] = {
290285,
319712,
338295,
},
["Cheering Orcs Retreat (DNT)"] = {
290298,
},
["Horde Cheerers (DNT)"] = {
290299,
},
["[DNT] Vignette Area Triggers"] = {
290301,
290302,
290303,
290304,
290305,
290307,
290310,
290311,
290312,
290313,
290314,
290315,
290316,
290317,
290318,
290319,
290320,
290321,
290860,
290861,
},
["Dispersion Cosmetic"] = {
290325,
},
["Maravilla alada 2.0"] = {
290328,
},
["Examinar gema"] = {
290333,
},
["Corona de Opulencia"] = {
290334,
},
["Sabor de la victoria"] = {
290337,
290340,
292137,
},
["Wear Winter Veil Hat, Red, Citizens Brigade [DNT]"] = {
290344,
},
["Escena de cámaras del juicio"] = {
290348,
294056,
},
["Mekkatorque Army (DNT)"] = {
290350,
},
["Fragmentación umbría"] = {
290360,
},
["Fragmentación velada"] = {
290361,
},
["Recuerdos de la comandante decidida"] = {
290362,
},
["Spark Bot Ride Blocker"] = {
290363,
},
["Ámbar de ocaso"] = {
290364,
290397,
},
["Zafiro de luminosidad"] = {
290365,
},
["Vientos frígidos de la comandante"] = {
290366,
},
["Esmeralda de vigor"] = {
290367,
},
["Love Heart [DNT]"] = {
290368,
},
["Diamante de sustento"] = {
290370,
},
["Topacio estelar"] = {
290371,
},
["Turmalina crepitante"] = {
290372,
},
["Jarra antimagia"] = {
290374,
},
["[DNT]  Test Aura"] = {
290375,
},
["Bendición de florecimiento"] = {
290376,
},
["Ira imprudente"] = {
290377,
365187,
369806,
369807,
370094,
},
["Roca de vida"] = {
290378,
},
["Efecto ralentizador"] = {
290409,
},
["Teletransporte a transporte"] = {
290419,
},
["AzerMEK Prototype Powerful Spell Ready to Use [DNT]"] = {
290436,
},
["Aura de guardián de Zekhan"] = {
290440,
},
["Remove Powerful Spell Ready to Use [DNT]"] = {
290442,
},
["Dryad Powerful Spell Ready to Use [DNT]"] = {
290444,
},
["Teletransporte a Colina de Vistalonga"] = {
290452,
},
["Praise the Sunflower Tracker"] = {
290453,
},
["Keeper of the Grove Powerful Spell Ready to Use [DNT]"] = {
290454,
},
["Slurp Marker Buff [DNT]"] = {
290456,
290457,
290458,
},
["Abomination Powerful Spell Ready to Use [DNT]"] = {
290459,
},
["Robot de batalla campeón"] = {
290460,
},
["Puñetazo violento"] = {
290462,
},
["Caminata energizada"] = {
290463,
401477,
},
["Rompebot de batalla"] = {
290465,
},
["Legado de los shu'halo"] = {
290470,
291621,
},
["Morcilla de Boralus"] = {
290471,
290472,
290473,
},
["Modificador de bloqueo"] = {
290475,
},
["Azerite Flare Quest Abandon"] = {
290481,
},
["Azerite Flare Quest Inactive"] = {
290482,
},
["Juego de té cautivador"] = {
290483,
290790,
291140,
291141,
},
["Mano del protector"] = {
290492,
315924,
},
["Ancient Shrine Summon Trigger"] = {
290499,
},
["Invocaciones de santuario ancestral"] = {
290503,
},
["Teletransporte de vuelo de bombardero"] = {
290509,
},
["Barrera de destrucción"] = {
290510,
},
["Targeting Aura"] = {
290511,
},
["Recientemente desafiado"] = {
290512,
},
["Mota de poder antiguo"] = {
290513,
290516,
290517,
290518,
},
["Flag Quest - Battletorn Blue"] = {
290520,
},
["Electrozap 5000"] = {
290524,
290525,
290529,
290560,
290592,
290628,
296296,
},
["Transform"] = {
290526,
347329,
},
["[DNT] Summoning"] = {
290559,
},
["Death Knight AI Passives"] = {
290561,
},
["[DNT] Soggoth Aggro Whisper"] = {
290569,
},
["Piezas faltantes"] = {
290576,
},
["Cuchillo de Bwonsamdi"] = {
290578,
},
["Fijación cercana"] = {
290585,
290589,
1217657,
},
["Cañón volátil"] = {
290587,
290642,
290643,
290651,
293083,
300892,
},
["Arma 4"] = {
290588,
290611,
290612,
290638,
},
["Kneel + Use"] = {
290590,
},
["Reenergizante de robots"] = {
290594,
290600,
291809,
298667,
},
["Transmorphed"] = {
290597,
290598,
290883,
290884,
290906,
290907,
290909,
290910,
290916,
290917,
290919,
290920,
290922,
290923,
290925,
290926,
290928,
290929,
290931,
290932,
290934,
290935,
290937,
290938,
290940,
290941,
290943,
290944,
290946,
290947,
290949,
290950,
290952,
290953,
290956,
290957,
290959,
290960,
290962,
290963,
290965,
290966,
290968,
290969,
290974,
290975,
290977,
290978,
290980,
290981,
290983,
290984,
290986,
290987,
290989,
290990,
290992,
290993,
290995,
290996,
290998,
290999,
291001,
291002,
291004,
291005,
291007,
291008,
291010,
291011,
291013,
291014,
291016,
291017,
291019,
291020,
291022,
291023,
291025,
291026,
291028,
291029,
291031,
291032,
291034,
291035,
291037,
291038,
291040,
291041,
291043,
291044,
291046,
291047,
291049,
291050,
291052,
291053,
291055,
291056,
291680,
291681,
291682,
291683,
291684,
291685,
291686,
291687,
291688,
291689,
291690,
291691,
291692,
291693,
291694,
291695,
291696,
291697,
291698,
291699,
291700,
291701,
291702,
291703,
291704,
291705,
291706,
291707,
291708,
291709,
291710,
291711,
291712,
291713,
291714,
291715,
291716,
291717,
291718,
291719,
291720,
291721,
291722,
291723,
291724,
291725,
291726,
291727,
291728,
291729,
291730,
291731,
291732,
291733,
291734,
291735,
291736,
291737,
291738,
291739,
291740,
291741,
291742,
291743,
291744,
291745,
291746,
291747,
291748,
291749,
291750,
291751,
291752,
291753,
291754,
291755,
291756,
291757,
291758,
291759,
291760,
291762,
291763,
291764,
291765,
291766,
291767,
291772,
291773,
291774,
291775,
291776,
291777,
291778,
},
["[DNT] Quest Highlight"] = {
290607,
292026,
},
["Cuernoatroz de cruzado"] = {
290608,
},
["Teleport [DNT]"] = {
290613,
290614,
290615,
290616,
304999,
305419,
325122,
332558,
332600,
332601,
333648,
336970,
337935,
342355,
343568,
343571,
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
["Juego de caparazones maestro"] = {
290618,
},
["[DNT] Highlight Me"] = {
290619,
292025,
453948,
},
["Corazones flotantes"] = {
290620,
333622,
382291,
},
["Clean Up"] = {
290622,
290708,
344667,
},
["Prisión de piedra"] = {
290623,
353983,
1304171,
},
["Parálisis necrótica"] = {
290624,
308511,
},
["Descomposición latente"] = {
290625,
332125,
},
["Aullido debilitante"] = {
290626,
},
["Lanzador de fuegos artificiales de azerita"] = {
290627,
291134,
},
["Storm"] = {
290629,
},
["Earth"] = {
290630,
},
["Choose Weapon (DNT)"] = {
290632,
},
["Recibir espada"] = {
290633,
292237,
},
["Estandarte de guerra de convocación"] = {
290636,
291080,
291082,
291083,
291087,
291098,
291101,
291138,
291139,
},
["Shadow FX"] = {
290639,
},
["Visual de Lluvia de sanación"] = {
290646,
},
["Trigger Player Mirroring"] = {
290647,
},
["Conocimiento oscuro"] = {
290648,
},
["Spawn Jaina Iceberg Client Trigger"] = {
290649,
},
["Mirror Player Appearance"] = {
290652,
},
["Validated Completion Conversation"] = {
290659,
},
["Partes sueltas"] = {
290661,
},
["Portal a Zuldazar"] = {
290662,
290669,
429298,
464560,
1230162,
1230163,
},
["Impacto de chispa"] = {
290668,
},
["Orgrimmar: Portal de la Horda a Zuldazar"] = {
290670,
},
["Cosmetic - Painting Strider"] = {
290672,
},
["Transition Visual 1"] = {
290681,
},
["Derribo de nave"] = {
290682,
},
["Activando mecanismo de emergencia"] = {
290683,
},
["Victoria de Cocción Imposible"] = {
290687,
},
["Resplandor dorado"] = {
290688,
455486,
},
["Sheep Mod Scale (DNT)"] = {
290689,
},
["Control Stalker Trigger"] = {
290690,
290691,
},
["Channel Gold Visual"] = {
290696,
},
["Moscamarina dorada"] = {
290697,
290703,
290707,
},
["Teletransporte a Uldir"] = {
290698,
290842,
},
["Caja musical de Meerah"] = {
290701,
},
["Aceptación de Desenmascaramiento de la jefa falsa"] = {
290702,
},
["Despawn Mechs"] = {
290706,
},
["Invocar meca"] = {
290709,
},
["\"Mejorador intelectual\" goblin"] = {
290711,
},
["Maintain Mech Aura 2"] = {
290712,
},
["Maintain Mech Aura 3"] = {
290714,
},
["Ghost Visual Spawn Spell"] = {
290717,
355045,
1257709,
1257772,
1262575,
},
["Unidad aérea R-21/X"] = {
290718,
},
["Anillo de compromiso de azerita"] = {
290719,
},
["Aullido atronador"] = {
290720,
},
["Moscamarina germinadora"] = {
290727,
290748,
290750,
},
["Moscamarina radiante"] = {
290728,
290746,
290751,
},
["Recibir bastón"] = {
290729,
292698,
},
["Cooldown: Creature Special 1 (5s)"] = {
290733,
},
["No Abilities (DNT)"] = {
290734,
},
["[DNT] Summon Baine"] = {
290735,
291507,
327521,
},
["Permanent Feign Death (Stun, Untrackable, Immune, Special Visual, no movement)"] = {
290736,
},
["Resplandor de azerita"] = {
290745,
},
["Resplandor de hierba"] = {
290747,
},
["Moscamarina hinchada"] = {
290752,
290753,
294199,
294200,
},
["Set Up Fight (DNT)"] = {
290756,
},
["Ataque de orco"] = {
290757,
},
["Summon Orc (DNT)"] = {
290758,
290759,
},
["Cosmetic - Player Wear Radar Dish Helm"] = {
290760,
},
["Kill Credit - Goblin Mind Enhancer"] = {
290761,
},
["Invocar meca 2"] = {
290765,
},
["Invocar meca 3"] = {
290766,
},
["Despawn Mechs 2"] = {
290767,
},
["[DNT] Vignette Intro"] = {
290769,
},
["Modo de combate"] = {
290772,
},
["Modo de viaje"] = {
290775,
},
["Sword Abilities (DNT)"] = {
290780,
},
["Cosmetic - Holo Image"] = {
290781,
},
["Restablecer lucha con orco"] = {
290782,
},
["Quest Credit: Meet Magni in Nazmir"] = {
290795,
},
["AI Cast Quest Credit: Meet Magni in Nazmir"] = {
290796,
},
["Tutorial - Camera (DNT)"] = {
290798,
290800,
},
["Tutorial - Player Controls (DNT)"] = {
290799,
},
["King Rastakhan P2 -> P3 Conversation [DO NOT TRANSLATE]"] = {
290801,
},
["Tutorial - Objects  (DNT)"] = {
290803,
},
["Tutorial - Turn In Quest  (DNT)"] = {
290804,
},
["Tutorial - Minimap (DNT)"] = {
290805,
},
["Tutorial - Select an Enemy (DNT)"] = {
290806,
},
["Tutorial - Attack an Enemy (DNT)"] = {
290807,
},
["Harbor Ship"] = {
290810,
},
["Hidden Timer Cast [DO NOT TRANSLATE]"] = {
290811,
},
["Harbor Ship Arrive"] = {
290812,
},
["Delirio cacofónico"] = {
290815,
},
["Trigger Event"] = {
290816,
468875,
},
["Ingresar a bóveda"] = {
290821,
},
["Construction - Gears Visual - Drill Rig"] = {
290823,
},
["Ventana de construcción: Torreta de llamas 1"] = {
290824,
},
["Teleport to Anglepoint Finale Loc"] = {
290826,
},
["Estado del mundo"] = {
290830,
300757,
300935,
},
["Near Boat"] = {
290836,
},
["On Accept Conversation"] = {
290837,
},
["AI Cast: Teleport to Uldir"] = {
290840,
},
["Aportar monedas (100) - Torreta de llamas 1"] = {
290846,
},
["King Rastakhan P3 -> P4 Conversation [DO NOT TRANSLATE]"] = {
290852,
},
["Crear mena caliente"] = {
290855,
},
["Update Phases / Zone Auras - Demon Creator - Long Range"] = {
290859,
398698,
},
["Esquema: la Ub3r-Llave"] = {
290863,
},
["Dust Puff Aura (DNT)"] = {
290868,
},
["Creando yunque"] = {
290870,
},
["Forjando metal"] = {
290874,
291238,
291248,
291251,
},
["Troll Canoe"] = {
290876,
},
["Aplicar 1 piezas < 10"] = {
290877,
},
["Escape ligado al hielo"] = {
290878,
},
["Spark Bot Complete (DNT)"] = {
290882,
},
["Energía limitada"] = {
290888,
},
["Asiento del juicio"] = {
290891,
},
["Aplicar 10 piezas (engendrar)"] = {
290893,
},
["Aplicar 10 piezas (reposición)"] = {
290894,
},
["Tallando"] = {
290896,
296625,
296646,
296647,
296663,
324155,
324157,
338716,
431762,
453120,
458980,
1231428,
1266789,
},
["Enlazar dinosaurio"] = {
290897,
},
["Poder oceánico"] = {
290898,
291107,
291108,
297063,
297064,
297065,
297066,
},
["Glow OLD DELETE"] = {
290899,
},
["¡Atención!"] = {
290901,
290904,
1301228,
1302370,
},
["DEBUG - Look Right"] = {
290903,
},
["Summon Jenkins (DNT)"] = {
290912,
290913,
},
["Restablecer lucha con Jenkins"] = {
290914,
},
["Teleport Player"] = {
290972,
},
["Selección espiritual"] = {
290973,
},
["Invocar muro de colisión"] = {
291059,
291219,
},
["Corrosión de la muerte"] = {
291060,
291061,
},
["Summon Microbot OLD DELETE"] = {
291063,
},
["Anulación mecánica"] = {
291065,
291180,
},
["Spirit Event Sender Aura"] = {
291069,
},
["Spirit Event - Kodo"] = {
291070,
},
["Spirit Event - Swoop"] = {
291071,
},
["Spirit Event - Plainstrider"] = {
291072,
},
["Spirit Event - Gazelle"] = {
291073,
},
["[DNT] Dial Visual"] = {
291079,
},
["[DNT] Button Visual"] = {
291081,
},
["Piedra de alquimista sanguínea"] = {
291084,
},
["Piedra de alquimista infundida"] = {
291085,
},
["Piedra de alquimista ornamentada"] = {
291086,
},
["[DNT] Solving"] = {
291088,
},
["Anteojos sintéticos infundidos"] = {
291089,
},
["Anteojos sintéticos ornamentados"] = {
291090,
},
["Gafas girapiñones infundidas"] = {
291091,
},
["Gafas girapiñones ornamentadas"] = {
291092,
},
["Bifocales biónicos infundidos"] = {
291093,
},
["Bifocales biónicos ornamentados"] = {
291094,
},
["Ópticas ortogonales infundidas"] = {
291095,
},
["Ópticas ortogonales ornamentadas"] = {
291096,
},
["[DNT] Cancel Vehicle"] = {
291097,
422607,
1225020,
},
["Refrenar demosaurio"] = {
291124,
},
["Reproducir cinemática"] = {
291125,
},
["\"Necessity is the MOTHER\" On Abandon"] = {
291131,
},
["_JKL - Pogo test - 1. Cover"] = {
291136,
},
["_JKL - Pogo test - 2. Launch"] = {
291137,
},
["Summon Pestbot OLD DELETE"] = {
291149,
},
["Reproducir música"] = {
291152,
291157,
291158,
291159,
291160,
291161,
},
["Goblin Land Mine"] = {
291153,
291168,
},
["Actualizador de estadísticas v2"] = {
291155,
},
["Close"] = {
291164,
},
["Open"] = {
291165,
},
["_JKL - Pogo test - 3. Counter"] = {
291171,
},
["Spawn Loot Rush Pile"] = {
291172,
291173,
291174,
291467,
291471,
},
["Tuercabot repetidor energizado"] = {
291178,
},
["Equipado con llave"] = {
291179,
303142,
473144,
},
["Listo para taladrar"] = {
291181,
},
["Summon Ambidextrous Drillbot OLD DELETE"] = {
291182,
},
["Turn In Circle - UNUSED"] = {
291186,
},
["Scrapper Zap Visual"] = {
291187,
},
["Electrocución de desguazador"] = {
291188,
291190,
292481,
},
["Invocar giratornillos oxidado"] = {
291189,
},
["Spare Parts (Visual)"] = {
291191,
},
["Examinar robot"] = {
291192,
},
["Acción de giro"] = {
291194,
},
["Crear 3 piezas de repuesto"] = {
291195,
},
["Cargado con electricidad"] = {
291196,
},
["Ventana de construcción: Estación de carga 1"] = {
291197,
},
["8.1.5 Magni - Open Sesame"] = {
291199,
},
["Cosmético - Cuervo con pergamino"] = {
291201,
},
["Don Cangrejo"] = {
291203,
},
["Lobo mecánico asesinado"] = {
291204,
291205,
},
["8.1.5 Magni - Activate Consoles"] = {
291206,
},
["Desguazando"] = {
291207,
},
["Activaciones de consola de la puerta"] = {
291209,
},
["Electrocutador de café"] = {
291210,
},
["\"One-Way Ticket to the Heart\" On Abandon"] = {
291211,
},
["Contribuir piezas de repuesto (250) - Estación de carga 1"] = {
291213,
},
["Caparaberto"] = {
291214,
},
["Ranita"] = {
291215,
},
["Aportar celda de energía (1) - Estación de carga 1"] = {
291216,
},
["Actualizar fases"] = {
291217,
301081,
305888,
305889,
306183,
308363,
308985,
308987,
314835,
314836,
320693,
339484,
},
["Kill Credit: Power/West Console Activated"] = {
291218,
},
["Kill Credit: Targeting/East Console Activated"] = {
291220,
},
["Té con azerita"] = {
291221,
},
["Escamoso"] = {
291223,
},
["Arcoíris"] = {
291224,
1280007,
1280077,
1280149,
},
["temp"] = {
291225,
},
["Bombardeo arcano salvaje"] = {
291228,
291229,
},
["Cancelar reino espiritual"] = {
291232,
},
["Corrupción abrumadora"] = {
291233,
},
["Cargando celda de energía"] = {
291234,
},
["\"One-Way Ticket to the Heart\" Wrap Up"] = {
291235,
292384,
292386,
},
["\"Un boleto de ida al corazón\" Wrap Up, Old Chamber"] = {
291236,
},
["Titanic Forging - Channel Cosmetic"] = {
291240,
},
["Titanic Forging - Bunny Channeler - Periodic Missile Trigger"] = {
291241,
291243,
},
["Trigger Event: Quest \"Tooling Around Vol'dun\""] = {
291242,
},
["Disfraz de Grizzek"] = {
291244,
},
["Invocar trogg"] = {
291245,
291473,
},
["Force Cast: Self and Summons 1"] = {
291246,
},
["Desguazado"] = {
291254,
},
["Invocar jefe trogg"] = {
291255,
},
["Trogg Caster Passive Visual"] = {
291264,
},
["Metal candente - Disolver"] = {
291265,
},
["Spawn Heated Metal"] = {
291266,
},
["Siguiendo al líder"] = {
291269,
},
["Yunque khaz'goriano - Disolver"] = {
291270,
},
["Efectos de baba esquelética"] = {
291271,
},
["Activar consola"] = {
291272,
1231394,
},
["Invocar girocóptero de expedición"] = {
291274,
},
["Vegetales infestados"] = {
291275,
},
["Calabaza mogu infestada"] = {
291277,
},
["Summon NPC"] = {
291279,
294053,
299503,
299897,
300115,
334461,
},
["Cazador Akana"] = {
291281,
294052,
},
["Yunque creado"] = {
291282,
},
["Test Summon Tank"] = {
291283,
},
["Test Summon DPS"] = {
291284,
291285,
291287,
},
["Test Summon Healer"] = {
291286,
},
["Oily Visual"] = {
291290,
429330,
},
["Haz de resguardo"] = {
291291,
},
["Invocar metal caliente"] = {
291292,
},
["Code Breaker"] = {
291294,
},
["Protección mental"] = {
291295,
},
["Clone Ormhun and Anvil - Therazane's Choice"] = {
291297,
},
["_JKL - Periodic Test - 1"] = {
291298,
},
["_JKL - Periodic Test - 2A"] = {
291299,
},
["_JKL - Periodic Test - 2B"] = {
291300,
},
["Petrosalmuera ígnea"] = {
291301,
},
["Therazane Capture Cosmetic"] = {
291302,
},
["Anvil and Ormhun Captured - Quest Complete"] = {
291303,
},
["Petrosalmuera ámbar"] = {
291304,
},
["Petrosalmuera de jade"] = {
291305,
},
["Petrosalmuera azur"] = {
291309,
},
["Petrosalmuera violeta"] = {
291310,
},
["Otorgar yunque"] = {
291312,
},
["Liberar a Ormhun"] = {
291313,
},
["Free Ormhun - Give Anvil"] = {
291314,
},
["Partes de robot"] = {
291315,
291333,
291379,
291393,
291997,
},
["Locura: Murmullos incontrolables"] = {
291317,
},
["Salir de Visión"] = {
291330,
291611,
295020,
295021,
295250,
299193,
470890,
1235231,
1277447,
},
["Locura: Desconfianza"] = {
291337,
},
["Cosmético - Aura de halconero"] = {
291340,
},
["Locura: Bebedor de sangre"] = {
291341,
},
["Cosmético - Aura de altar"] = {
291346,
},
["Staff Abilities (DNT)"] = {
291347,
},
["Cristal colocado"] = {
291350,
},
["Healer Abilities (DNT)"] = {
291352,
},
["Rogue Abilities (DNT)"] = {
291357,
},
["Stealth Rogue Abilities (DNT)"] = {
291358,
},
["Eliminar sigilo"] = {
291359,
},
["Minería de petrosalmuera"] = {
291360,
},
["Politransfigurado"] = {
291362,
},
["Vasija sacra de caminaespíritus"] = {
291371,
},
["Iluminación"] = {
291372,
306589,
307868,
320162,
387993,
414378,
427062,
1226758,
1226761,
1228430,
},
["Luz aclaradora"] = {
291374,
},
["Ventana de construcción: Plataforma de excavación 1"] = {
291375,
},
["Aportar piezas de repuesto (25) - Plataforma de excavación 1"] = {
291377,
},
["Warlords Timewalking Marker"] = {
291378,
1214658,
},
["Arcadas oscuras"] = {
291382,
},
["[DNT] Boss Emote"] = {
291383,
},
["Aportar celda de energía (1) - Plataforma de excavación 1"] = {
291385,
},
["Hunter Abilities (DNT)"] = {
291388,
},
["Invocar a Darius"] = {
291389,
291390,
292331,
},
["Tirando del cable alfa"] = {
291395,
294916,
},
["Haz de cable energizado"] = {
291397,
291404,
291456,
291459,
292921,
292922,
294960,
294962,
304484,
304486,
304490,
304491,
311328,
},
["Extracción de cable energizado completa"] = {
291398,
},
["Explosión fantasmal"] = {
291406,
},
["[DNT] Cosmetic - Falconer Take Off"] = {
291407,
},
["Aura de Explosión fantasmal"] = {
291408,
},
["Seleccionador oscuro/fantasmal"] = {
291409,
},
["Mecagaviota árbol"] = {
291410,
},
["Mecagaviota abeja"] = {
291414,
},
["Mecagaviotita"] = {
291415,
291418,
},
["Escape oscuro"] = {
291416,
},
["La balada del viejo marinero"] = {
291417,
},
["Al pie de la letra - Abandonar hechizo"] = {
291419,
},
["Torrente umbrío"] = {
291420,
291422,
291423,
291428,
291438,
409612,
409613,
409614,
409615,
409616,
1294023,
},
["Invocar corgi"] = {
291424,
},
["Invocar festín"] = {
291425,
},
["Invocar gallina"] = {
291426,
},
["Invocar avispón"] = {
291427,
},
["Invocar tortuga"] = {
291429,
},
["Invocar medusa"] = {
291431,
},
["Invocar sapo"] = {
291432,
},
["Conectar cable alfa"] = {
291433,
},
["Restos umbríos"] = {
291434,
},
["Charco de cordura"] = {
291435,
293072,
},
["Seleccionar pista"] = {
291439,
},
["Aprendiz de todo"] = {
291442,
},
["Raza aliada: Trol zandalari"] = {
291443,
},
["Cancelación de cable energizado"] = {
291446,
},
["Chispas de cable energizado"] = {
291448,
},
["Excavación exploratoria"] = {
291454,
297332,
300938,
},
["Misiles de cable energizado"] = {
291455,
291457,
292923,
294982,
304485,
304487,
304492,
304493,
311329,
},
["Tirando del cable beta"] = {
291458,
},
["Conectar cable beta"] = {
291461,
},
["Crear Silla de montar sañosa"] = {
291466,
},
["Potion of Concealment (DNT)"] = {
291472,
},
["Quemadura arcana"] = {
291474,
291475,
291476,
291477,
291479,
291480,
1222202,
},
["Gas Trap"] = {
291482,
},
["Extrayendo..."] = {
291485,
},
["[DNT] Summon Zelling's Boat"] = {
291487,
},
["[DNT] Cancel Exclusion Aura"] = {
291488,
},
["[DNT] Exclusion Aura"] = {
291489,
432096,
},
["Mecarreptador oxidado"] = {
291492,
},
["Ping - Kill Constructed Object (With Visuals)"] = {
291494,
},
["_JKL - Rez Trigger Test"] = {
291495,
},
["Start RTC - Gnome Vault"] = {
291496,
296696,
},
["Death Event Manager"] = {
291497,
},
["Resurrect Sanity Energize"] = {
291498,
291499,
},
["[DNT] Ping Baine"] = {
291503,
291840,
291850,
291862,
291889,
292119,
},
["Acción extra: Descargar"] = {
291505,
},
["Consejo de los ancestros"] = {
291508,
305138,
305140,
},
["Cosmético - Aura de fogata"] = {
291509,
},
["Perla sangrienta"] = {
291510,
},
["Kill Credit - RTC Finished"] = {
291511,
},
["Garrapétrea"] = {
291513,
},
["Arrojando"] = {
291514,
291624,
298979,
307894,
307895,
308175,
324059,
324070,
324357,
},
["Espíritu díscolo"] = {
291515,
},
["Cometa"] = {
291517,
},
["Defensa de MADRE"] = {
291518,
},
["Cancelar Defensa de MADRE"] = {
291519,
},
["Blue"] = {
291522,
},
["[DNT] Phase Prereq"] = {
291523,
},
["Trampa de chatarra"] = {
291524,
291552,
291554,
378041,
396650,
},
["Purple"] = {
291525,
},
["Green"] = {
291526,
},
["Yellow"] = {
291527,
},
["Orange"] = {
291528,
},
["Cosmético - Engendrar ola"] = {
291529,
291539,
291612,
},
["Exit"] = {
291531,
},
["Baoh-Xi"] = {
291533,
},
["Remove Aura-Learn Special Recipes - The Beat Goes On (DNT)"] = {
291536,
},
["Hijo del viento azur"] = {
291537,
},
["Mantarraya de ondas desencadenada"] = {
291538,
},
["Escena de cliente - Introducción - Fundir"] = {
291541,
},
["Spirit Sky Visual"] = {
291542,
},
["Abandonar el libro"] = {
291543,
},
["Zone Aura - Leave the Book"] = {
291546,
},
["Espíritu del manantial"] = {
291547,
},
["Cría del enjambre kor'thik"] = {
291548,
},
["Aguijonero del Resplandor Ámbar"] = {
291549,
},
["Add Key (DNT)"] = {
291550,
},
["Engendro de Garalon"] = {
291553,
},
["Inicio de tormenta"] = {
291558,
},
["Explosión de trampa de chatarra"] = {
291559,
396658,
},
["Lechigado voraz"] = {
291560,
},
["Cosmético - Arrojar flores"] = {
291562,
},
["Invocar tierra esclavizada"] = {
291563,
},
["Traje de Roadtrogg"] = {
291564,
},
["Saltar al desguazador"] = {
291569,
},
["Caja fuerte cerrada"] = {
291572,
},
["Explosión de oro"] = {
291578,
},
["Cadenas makrura"] = {
291581,
},
["Montón de oro"] = {
291586,
434613,
434732,
434771,
434772,
434857,
434871,
437365,
437366,
447105,
451886,
452963,
452965,
452966,
452967,
452968,
452969,
452970,
452971,
457256,
457258,
457259,
1216297,
1227528,
1247249,
1282108,
},
["Inert Voodoo Mask Aura"] = {
291587,
},
["Servos de hologramificación"] = {
291589,
},
["Hati renacido"] = {
291590,
292689,
},
["Robot desguazado"] = {
291591,
},
["Vínculo atronador"] = {
291592,
292690,
},
["Encantar máscara vudú"] = {
291593,
},
["Ping Spirit"] = {
291594,
},
["Eliminar recuerdo"] = {
291595,
},
["Núcleo de poder de Cibergénico 500S"] = {
291598,
},
["Client Scene - Dissolve Spell"] = {
291599,
},
["Pack de energía de emergencia"] = {
291600,
},
["Cosmetic Look Spell"] = {
291605,
},
["Abandonar reino espiritual"] = {
291607,
},
["Teletransporte a Cima del Trueno"] = {
291609,
},
["Purificar recuerdos"] = {
291610,
471034,
},
["Client Scene - Blood Bolt 01"] = {
291614,
},
["[DNT] Credit - Report to Nathanos"] = {
291616,
},
["Salón Bum de Bizmo"] = {
291617,
},
["[DNT] Credit - Don't Report to Nathanos"] = {
291618,
},
["Reencantando"] = {
291620,
},
["Hijo del mar"] = {
291622,
},
["Banco de anguilas"] = {
291623,
291811,
291830,
291831,
},
["Modificado para velocidad"] = {
291625,
},
["Prototype Dummy Spell"] = {
291627,
},
["No duele"] = {
291628,
291843,
},
["Kill Credit to Player Only"] = {
291630,
298975,
326565,
328769,
335529,
335983,
337373,
340504,
342715,
342723,
344992,
345047,
345220,
345526,
346915,
346916,
346919,
346920,
346921,
346922,
346923,
346924,
346925,
346926,
346927,
346928,
346929,
346930,
346931,
348955,
394358,
},
["Escena del cliente - Introducción - Teletransporte de jugador a calabozo de libro"] = {
291641,
},
["Aportar monedas (100) - Dispositivo de reclamación"] = {
291761,
},
["Defensa de pilón"] = {
291768,
},
["Ventana de construcción: Dispositivo de reclamación inactivo"] = {
291769,
},
["[DNT] Credit - Clue Found"] = {
291779,
},
["Reencantando máscara vudú"] = {
291781,
},
["Controlado por la Visión"] = {
291782,
300686,
300689,
},
["Shift Phase Remove"] = {
291787,
292144,
},
["Llave de robobóveda"] = {
291788,
},
["Fonógrafo de Pernoxidado"] = {
291789,
},
["Fibras de chaqueta negra"] = {
291797,
},
["Espía de la Horda"] = {
291798,
},
["Aburrido"] = {
291800,
},
["Escupitajo del salón VIP"] = {
291803,
},
["Lord Winifred Browne"] = {
291804,
},
["Maestro de las sombras O'Flannerty"] = {
291805,
},
["Grant Lazarby"] = {
291806,
},
["Submit"] = {
291808,
},
["Temporizador del evento"] = {
291810,
304938,
},
["Mecánico (Puede repararse)"] = {
291834,
},
["Orbe de plasma"] = {
291835,
291915,
},
["Invocar orbe de plasma"] = {
291837,
},
["Medio de Obstrucción Letal y Escudo de Seguridad Transversal Atómico"] = {
291838,
},
["Recalibrar"] = {
291839,
291845,
291856,
291865,
296243,
302377,
302378,
363152,
},
["[DNT] Horn"] = {
291841,
},
["[DNT] Event - Spawn Zelling"] = {
291842,
},
["Quitar dominamentes"] = {
291844,
},
["[DNT] Event - Set Sail"] = {
291846,
},
["Sha Battle Pet AoE Dummy"] = {
291847,
},
["[DNT] Set Sail"] = {
291848,
291849,
},
["Abrir grilletes"] = {
291851,
},
["Puerta que golpea"] = {
291852,
},
["Necesita energía"] = {
291853,
},
["Reemplazando celda de energía"] = {
291854,
300431,
},
["Aceptar Resolución del misterio"] = {
291857,
},
["[DNT] Create Letter"] = {
291858,
},
["Trazado"] = {
291859,
291929,
291971,
291978,
453592,
},
["[DNT] Holding Letter"] = {
291860,
1285063,
},
["Lanzar mecanobocado"] = {
291863,
},
["Minería de makrura"] = {
291866,
},
["Mecanobocado"] = {
291869,
},
["Invocar al maestro manitas Sobrechispa"] = {
291870,
291871,
},
["Desorden cúbico"] = {
291872,
},
["Calibrar propulsor de vuelo"] = {
291873,
},
["Invocar a Gina Cableado"] = {
291876,
291877,
},
["Explosión de pulso"] = {
291878,
},
["Invocar arqueorreparólogo"] = {
291882,
291883,
291884,
291885,
291911,
291912,
291932,
291933,
291934,
292630,
},
["Entrar a la bóveda - Pt 3"] = {
291886,
},
["Disparo siniestro"] = {
291887,
334567,
},
["[DNT] Create Key"] = {
291888,
},
["[DNT] Carry Derek"] = {
291890,
},
["Destroying"] = {
291891,
},
["Cosmetic: Point Mount Special"] = {
291892,
},
["By the Book - Story Event - Intro Scene Finale 01"] = {
291894,
},
["By the Book - Story Event - Intro Scene Finale 02"] = {
291895,
},
["By the Book - Story Event - Intro Scene Finale 03"] = {
291896,
},
["Drenar cordura"] = {
291897,
291898,
295957,
306358,
},
["Kill Credit: Find Dorian's Location"] = {
291899,
},
["[DNT] Kill Credit Delay"] = {
291900,
291901,
},
["[DNT] Rumor Conversation"] = {
291902,
},
["[DNT] Hold Crate"] = {
291903,
322437,
365260,
1216276,
1231826,
1254814,
},
["8.2 Junkyard Dungeon - Lieutenant Bot Comsetics"] = {
291904,
},
["Disparo frontal"] = {
291905,
},
["Disparo diestro"] = {
291906,
},
["By the Book - Story Event - Locked Door Tried"] = {
291913,
},
["By the Book - Story Event - Big Room Entered"] = {
291923,
},
["Mena de azerita"] = {
291924,
},
["Descarriado"] = {
291926,
298473,
},
["Bendición de Goldrinn"] = {
291927,
},
["Megaelectrocución"] = {
291928,
291939,
292064,
292264,
292267,
298718,
302681,
302682,
302687,
304452,
304465,
},
["Oculto detrás de la chatarra"] = {
291931,
291937,
291940,
},
["Base de nube de polvo terrestre de Uróboros"] = {
291935,
},
["Base de nube de polvo arcano de Uróboros"] = {
291936,
},
["Senda"] = {
291938,
1325430,
1325551,
1325605,
},
["Traza esto"] = {
291942,
},
["Abre la primera puerta"] = {
291945,
},
["Llamas aireadas"] = {
291946,
291949,
1219086,
1219087,
},
["Papa cocida"] = {
291947,
},
["Esencia de desesperación"] = {
291948,
},
["Rabieta creciente"] = {
291950,
},
["Dañar cubos"] = {
291951,
295497,
296095,
},
["Destruir cubos"] = {
291952,
296096,
},
["Bomba de chatarra"] = {
291953,
302183,
302195,
302199,
419926,
419929,
419930,
419931,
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
1286942,
},
["Disfraz de Tronarrocas"] = {
291956,
},
["Teletransporte a Mecalópolis (Seguro)"] = {
291957,
},
["Rumblerocks Spinner Outfit"] = {
291958,
},
["Set Sail Credit"] = {
291960,
},
["Explosión PEM"] = {
291961,
},
["RP Credit"] = {
291962,
291963,
},
["Tecnología de sigilo"] = {
291964,
},
["By the Book - Story Event - Viscous Sludges Slain"] = {
291965,
},
["Salto explosivo"] = {
291967,
291972,
291973,
292020,
292022,
292031,
292035,
306001,
306004,
306010,
},
["Monólogo insoportable"] = {
291974,
},
["Membrana rica en oxígeno"] = {
291977,
},
["Colocando la silla de montar"] = {
291979,
291980,
291984,
291990,
},
["Transportador ultraseguro: Mecalópolis"] = {
291981,
291987,
},
["Teletransporte a Mecalópolis (Deslizador)"] = {
291983,
},
["Deslizador de emergencia ultraseguro"] = {
291985,
},
["Teletransporte a Mecalópolis (Cima)"] = {
291986,
},
["[DNT] Rope Lead"] = {
291988,
},
["Llevando la caja de herramientas"] = {
291989,
},
["[DNT] Neigh, You Shall Not Touch"] = {
291991,
},
["The Prison of Ink - Dungeon Controller"] = {
291992,
},
["The Prison of Ink - Dungeon Controller - Rune 01 Activated"] = {
291993,
},
["The Prison of Ink - Dungeon Controller - Rune 02 Activated"] = {
291994,
},
["The Prison of Ink - Dungeon Controller - Rune 03 Activated"] = {
291995,
},
["The Prison of Ink - Dungeon Controller - Rune 04 Activated"] = {
291996,
},
["Marcador de inicio"] = {
291998,
},
["The Prison of Ink - Dungeon Controller - Spawn Red Slimes"] = {
292000,
},
["Verdadero camino"] = {
292002,
},
["Fuente de agua"] = {
292003,
},
["Kill Credit - Wrench Bot"] = {
292004,
292007,
},
["By the Book - Story Event - Skeleton Observed"] = {
292005,
},
["By the Book - Story Event - Ink Collected Progression"] = {
292006,
},
["By the Book - Story Event - Ink Collected"] = {
292008,
},
["By the Book - Story Event - Final Room Entered"] = {
292009,
},
["Contrato de sangre: Derramamiento de sangre"] = {
292012,
292013,
},
["Kill Credit: Fog Ward 02"] = {
292014,
},
["Escena del cliente - Introducción - Ocultar al jugador"] = {
292016,
},
["Teletransporte: Theramore"] = {
292018,
},
["Disolución de fantasma"] = {
292019,
},
["Locura: Pies de plomo"] = {
292021,
306579,
},
["[DNT] Ping Spectator"] = {
292023,
292024,
292036,
292037,
},
["By the Book - Story Event - Food Eaten"] = {
292028,
},
["Alabar"] = {
292044,
337842,
},
["AOE Kill Credit: Flame Turrets"] = {
292045,
},
["Ha aportado para las torretas de llamas"] = {
292046,
},
["Legado de Gilneas"] = {
292047,
313601,
},
["Play 8.1.5 IGC"] = {
292048,
},
["Ha aportado para las estaciones de carga"] = {
292049,
},
["Ha aportado para las plataformas de excavación"] = {
292050,
},
["AOE Kill Credit: Charging Stations"] = {
292051,
},
["AOE Kill Credit: Drill Rigs"] = {
292052,
},
["Invocar mascota de técnico chatarrero"] = {
292053,
},
["Moverse a la izquierda"] = {
292057,
346940,
},
["Moverse a la derecha"] = {
292058,
346938,
},
["Equipo de guerrero"] = {
292059,
},
["Trampa de grasa"] = {
292061,
},
["Phase: Robot Pests"] = {
292062,
},
["Molino"] = {
292068,
},
["Fundidor"] = {
292069,
},
["Lanzar Amigos policías"] = {
292071,
},
["Injured Operative Credit"] = {
292073,
},
["Cosmético - Llevar cuerpo"] = {
292076,
},
["Grease Trap Ping"] = {
292077,
},
["Controlador de robot de chatarra"] = {
292078,
},
["Detectando"] = {
292082,
300335,
},
["Pegote de grasa"] = {
292085,
},
["Summon Creature 01 (DNT)"] = {
292086,
},
["Center Rune Bunny - Cosmetic 01"] = {
292087,
},
["Summon Creature 02 (DNT)"] = {
292088,
},
["Summon Creature 03 (DNT)"] = {
292089,
},
["Summon Creature 04 (DNT)"] = {
292090,
},
["Center Rune Bunny - Cosmetic 02"] = {
292092,
},
["Center Rune Bunny - Cosmetic 03"] = {
292093,
},
["Center Rune Bunny - Cosmetic 04"] = {
292094,
},
["Choose Your Class (DNT)"] = {
292097,
},
["Cosmético - Canal sagrado"] = {
292098,
},
["Unable to Choose (DNT)"] = {
292099,
},
["[DNT] Credit - Device Destroyed"] = {
292101,
},
["Piedra de hogar de avanzada"] = {
292103,
},
["Cañón de asesino cazador"] = {
292104,
310444,
},
["Arthur Vientos Alisios"] = {
292105,
},
["[DNT] See Meeting"] = {
292107,
296247,
},
["Collect Buff"] = {
292108,
},
["[DNT] Ping Spies"] = {
292110,
},
["Teletransporte: Torghast"] = {
292112,
},
["Cofre resplandeciente"] = {
292114,
300337,
300344,
300345,
306850,
306851,
306852,
306853,
306854,
},
["Despawn Animkit"] = {
292118,
},
["Izquierda no"] = {
292122,
},
["Derecha no"] = {
292123,
},
["Azerita detectada"] = {
292124,
},
["Las Profundidades Más Oscuras"] = {
292127,
},
["Cosmético - Llamas sagradas"] = {
292129,
},
["Biomasa radiante"] = {
292138,
295412,
},
["Follow Shaw"] = {
292145,
},
["Crear clon de Nola"] = {
292147,
},
["RPlay Scene ZDB"] = {
292153,
},
["Class Bombastic Move (DNT)"] = {
292157,
292160,
292161,
292163,
292165,
292168,
},
["Espina tóxica"] = {
292159,
292162,
292167,
298052,
},
["[DNT] Log Stalker Aura"] = {
292170,
292175,
292185,
},
["Turn In Circle Visual"] = {
292177,
354034,
355781,
359724,
378100,
408515,
431853,
473554,
1219337,
1257776,
1257779,
1284549,
},
["Naga Ping"] = {
292184,
},
["Locura: Avance de la mente débil"] = {
292186,
},
["Alga tigre"] = {
292187,
},
["Ping Tempestion"] = {
292188,
},
["Disfraz de Junkbrat"] = {
292189,
},
["Sludge Boss Cosmetic"] = {
292195,
},
["Class Appearance (DNT)"] = {
292196,
},
["Mantener en posición"] = {
292198,
},
["Invocar ardilla curiosa"] = {
292204,
},
["Nube bioluminiscente"] = {
292205,
302135,
},
["Láser de azerita"] = {
292206,
},
["Láser de azerita: Rango 4"] = {
292207,
},
["Conducta indebida"] = {
292208,
292209,
292210,
292211,
},
["[DNT] Carrying Lumber"] = {
292212,
},
["Escort Trigger"] = {
292213,
},
["No despiertes a Naralex"] = {
292214,
},
["Reclutar seguidor"] = {
292215,
299495,
300117,
},
["Establecer salud (Aleatorio 15%-25%)"] = {
292219,
},
["Pedido de sanación"] = {
292220,
},
["[DNT] Dorian Randomizer"] = {
292221,
},
["Furia de tempestad"] = {
292225,
388424,
388425,
},
["Hora de tacos"] = {
292228,
},
["[DNT] Complete"] = {
292231,
292233,
292456,
297460,
297461,
418275,
420656,
467524,
1258849,
},
["Apéndices bioeléctricos"] = {
292232,
292247,
297932,
305330,
305405,
305406,
},
["Explosión litoral"] = {
292234,
},
["Escena del cliente - Cierre - Engendración de avatar"] = {
292236,
},
["Piedra de jefe 1"] = {
292239,
},
["Entomofobia"] = {
292240,
},
["Cosmético de invocación de avatar"] = {
292241,
},
["Nada de experiencia"] = {
292242,
},
["Locura: Engaño visual"] = {
292244,
},
["Pulso bioeléctrico"] = {
292245,
292246,
},
["Play RTC: Magni Meets MOTHER"] = {
292249,
292250,
292262,
295216,
295217,
},
["Cancelar inconsciente"] = {
292251,
},
["Power Drain [DNT]"] = {
292252,
296385,
},
["Listo para comer"] = {
292253,
440177,
},
["Engendro de sangrador"] = {
292254,
},
["Exceso oscuro"] = {
292260,
292261,
},
["Arrojar caparazón de tortuga"] = {
292263,
292287,
},
["Reacción de activación de consola"] = {
292265,
},
["Fase 0 - Elegir agua"] = {
292271,
305285,
},
["Fase 0 - Elegir fuego"] = {
292272,
},
["Fase 0 - Elegir tierra"] = {
292273,
},
["Frost Bolt - Sound Test - (TEMP)"] = {
292275,
},
["Brush With Death - Trial Canceled"] = {
292276,
},
["Rescue Ping"] = {
292281,
292289,
},
["Fase 1 - Elegir agua"] = {
292283,
},
["Fase 1 - Elegir fuego"] = {
292284,
},
["Fase 1 - Elegir tierra"] = {
292285,
},
["Fase 1 - Elegir ninguno"] = {
292286,
},
["[DNT] Chatty Arthur 01"] = {
292288,
},
["Protocolo: Noventa y nueve"] = {
292290,
},
["No Melee"] = {
292291,
},
["Se daña a sí mismo un 1%."] = {
292292,
},
["Marcar a Mylune"] = {
292296,
},
["Fase 2 - Restablecer selecciones"] = {
292298,
},
["[DNT] Chatty Arthur Force Cast 01"] = {
292299,
},
["[DNT] Chatty Arthur 02"] = {
292302,
},
["[DNT] Chatty Arthur Force Cast 02"] = {
292303,
},
["[DNT] Chatty Arthur 03"] = {
292304,
},
["[DNT] Chatty Arthur Force Cast 03"] = {
292305,
},
["Mirada de las profundidades"] = {
292307,
305403,
},
["A Test of Quills - Rune 01 Active Cosmetic (DNT)"] = {
292308,
},
["Muerte de las profundidades"] = {
292310,
},
["Tutorial (DNT)"] = {
292311,
292312,
292313,
292383,
292482,
292556,
292562,
296195,
299142,
300260,
303214,
303236,
303237,
303238,
316377,
316454,
316505,
316809,
},
["El jefe está cerca"] = {
292315,
},
["Sangre - Disolver"] = {
292316,
324504,
},
["Client Scene - Outro - Setup"] = {
292317,
},
["By the Book - Outro - Trigger Roar"] = {
292318,
},
["By the Book - Outro - Avatar Formed"] = {
292319,
},
["Contrato de sangre: Guardia de sangre"] = {
292320,
292321,
},
["Contrato de sangre: Olvido"] = {
292322,
292323,
},
["Electrocutador de desguazador pequeño"] = {
292325,
},
["Scrapper Zap Small Visual"] = {
292326,
},
["A Test of Quills - Miju Trial Cosmetic"] = {
292328,
},
["A Test of Quills - Blood Cosmetic"] = {
292329,
},
["Cercas autocortantes"] = {
292332,
292333,
292985,
},
["Colocando vasija drust"] = {
292338,
},
["Llamar a Stanley"] = {
292339,
},
["Aún sin avión"] = {
292341,
},
["[DNT] Summon Ulfar"] = {
292346,
},
["[DNT] Maintain Summon"] = {
292347,
292411,
292434,
294871,
324142,
463040,
1300724,
1300725,
},
["Amalgamar"] = {
292351,
},
["Supercolisionador"] = {
292352,
292353,
292366,
292367,
297944,
},
["[DNT] Completion Visuals"] = {
292354,
292379,
},
["Activación de la puerta"] = {
292355,
302470,
344617,
344996,
344997,
344998,
},
["[DNT] Credit - Mission Started"] = {
292356,
},
["[DNT] Deplete Energy One-Shot"] = {
292357,
},
["[DNT] Positive Area Trigger"] = {
292358,
},
["Abrazo de Akunda"] = {
292359,
292474,
},
["Abrazo de Bwonsamdi"] = {
292360,
292380,
},
["Abrazo de Pa'ku"] = {
292361,
292463,
},
["Abrazo de Gonk"] = {
292362,
},
["Abrazo de Kimbul"] = {
292363,
292473,
},
["Abrazo de Krag'wa"] = {
292364,
292486,
},
["Sellar pesadilla"] = {
292365,
},
["Battle Ring Gang Defeated Credit"] = {
292369,
},
["Lanzamiento forzado de repulsión de derrota"] = {
292370,
292498,
292505,
},
["Chatarramático patentado de Pascal-R3Y"] = {
292372,
},
["[DNT] Grant Energy, Summon Critter"] = {
292376,
},
["[DNT] Negative Area Trigger"] = {
292377,
},
["[DNT] Pretty Plant"] = {
292381,
},
["Quitar del escenario"] = {
292382,
306688,
315326,
},
["[DNT] Credit - Mission Completed"] = {
292390,
},
["[DNT] Upside-Down Web"] = {
292397,
},
["[DNT] Upside-Down Bang"] = {
292398,
},
["[DNT] Upside-Down Turn In"] = {
292399,
},
["[DNT] Upside-Down Incomplete"] = {
292400,
},
["[DNT] Bang Keys"] = {
292403,
},
["Kill Credit: Waygate Activated"] = {
292405,
},
["Mantarraya de ondas ankoana"] = {
292407,
},
["Rocaflor"] = {
292408,
},
["Beso de serpiente"] = {
292409,
},
["Regiflor"] = {
292410,
},
["[DNT] Summon Wicker Beast"] = {
292412,
292435,
},
["8.1.5 Brawler's Guild - Boss - Spymaster - Clue Spawn 1. Cast"] = {
292413,
},
["[DNT] Ping Doggo"] = {
292416,
292452,
292453,
292454,
292455,
},
["Rayo entumecido azshari"] = {
292419,
},
["[DNT] Area Trigger Aura"] = {
292420,
292430,
312900,
411778,
414049,
416558,
416813,
},
["[DNT] Enter Ping"] = {
292421,
},
["[DNT] Leave Ping"] = {
292422,
},
["Raíz de fango"] = {
292423,
},
["Hoja marina"] = {
292424,
},
["Flor de las mareas"] = {
292425,
},
["[DNT] Start Ping"] = {
292428,
},
["Agregar a escenario"] = {
292429,
},
["Anims: Run/Fly/Swim/Walk/Sprint -> Stand"] = {
292432,
},
["Escenario fallido"] = {
292436,
},
["Cerrar escenario"] = {
292438,
},
["Kill Credit: Find a Recipe"] = {
292440,
},
["Aroma a sangre"] = {
292441,
292442,
},
["Cubierto en grasa"] = {
292443,
},
["Lanzando vial"] = {
292446,
},
["Blue - Base"] = {
292447,
},
["Increment Jaina Flying Ship Stalkers [DNT]"] = {
292448,
},
["Inspiración justa"] = {
292460,
},
["Ventana de construcción: Misión de plataforma de excavación"] = {
292464,
},
["Santuario de ring de batalla"] = {
292465,
420518,
},
["Sombrero de mago"] = {
292466,
342851,
},
["[DNT] Boat Stops"] = {
292471,
},
["Ventana de construcción: Pista de carreras"] = {
292476,
},
["Ha aportado para la pista de carreras"] = {
292477,
},
["Aportar piezas de repuesto (25) - Pista de carreras"] = {
292478,
},
["Aportar celda de energía (1) - Pista de carreras"] = {
292479,
},
["Invocar chataperro energizado"] = {
292480,
294016,
},
["Construction - Gears Visual - Charging Station"] = {
292484,
},
["Kill Credit and Clone Events"] = {
292487,
293975,
},
["AOE Kill Credit: Racetrack Generator"] = {
292488,
},
["Abrazo de los loa"] = {
292492,
292751,
292752,
296451,
},
["Repulsión de derrota"] = {
292499,
292506,
},
["Leap to Target - UNUIUSED"] = {
292500,
},
["Crear anillo de defensa"] = {
292502,
},
["Crate Defense Attacker Ping"] = {
292503,
},
["Crear santuario de anillo de defensa"] = {
292504,
},
["Líquido de limpieza"] = {
292507,
},
["Quest Ping [DNT]"] = {
292508,
},
["8.0 Carry Goblin Battery"] = {
292509,
},
["Invocar jefe de cohetes"] = {
292511,
292512,
},
["Mechagon - Weaponbuilder Minigame Tracking Aura"] = {
292513,
},
["Trigger Remove Batteries"] = {
292514,
},
["Trigger Remove Explosives"] = {
292515,
},
["Trigger Remove Cogs and Springs"] = {
292516,
},
["Trigger Remove Volatile Liquid"] = {
292517,
},
["Remove a Stack of Mechagon- Weaponbuilder Minigame Tracking Aura"] = {
292518,
},
["Trigger Cogs and Springs Visual"] = {
292519,
},
["Lanzar resortes y engranajes"] = {
292520,
},
["Trigger Explosives Visual"] = {
292521,
},
["Trigger Batteries Visual"] = {
292522,
},
["Trigger Volatile Liquid Visual"] = {
292523,
},
["Arrojar baterías"] = {
292524,
},
["Lanzar líquido volátil"] = {
292525,
},
["Weapon Table Visual 1"] = {
292527,
},
["Weapon Table Visual 2"] = {
292528,
},
["Weapon Table Visual 3"] = {
292529,
},
["Mechagon - Weaponbuilder Minigame Skaggit - Comment Aura"] = {
292530,
},
["Se necesita el ingrediente C"] = {
292531,
},
["Se necesita el ingrediente B"] = {
292532,
},
["Se necesita el ingrediente A"] = {
292533,
},
["Se necesita el ingrediente D"] = {
292534,
},
["Start Conversation: Zandalari Start Accept"] = {
292535,
},
["Legado de Gnomeregan"] = {
292536,
296926,
},
["Correspondence Collected Credit"] = {
292537,
292564,
},
["Mount Construction Tracking Quest 1"] = {
292538,
300599,
},
["Alliance Intro (DNT)"] = {
292539,
292798,
292831,
},
["[DNT] Elemental Channel Wind"] = {
292540,
},
["[DNT] Elemental Channel Log Carry"] = {
292541,
},
["Máscara de orco"] = {
292543,
},
["Farol del Festival del Errante"] = {
292544,
},
["[DNT] Carry Metal Bars"] = {
292545,
},
["[DNT] Throw Barrel"] = {
292547,
300991,
},
["[DNT] Picked Anduin's Wrath"] = {
292550,
},
["[DNT] Picked Dawnsailor"] = {
292551,
},
["[DNT] Picked Tiffin's Melody"] = {
292552,
},
["[DNT] Picked The Lionheart"] = {
292553,
},
["Reemplazo de Arthur"] = {
292559,
292561,
292583,
},
["Un gemido trágico"] = {
292574,
},
["Otro punto de vista"] = {
292577,
},
["Hoguera cercana"] = {
292579,
},
["Partículas energizadas"] = {
292585,
},
["Cosmetic Energized"] = {
292588,
},
["Cosmetic Hologram Energized"] = {
292591,
},
["Caparazón férreo"] = {
292592,
},
["Energía robada"] = {
292597,
292605,
},
["[DNT] Name Ship Convo"] = {
292602,
},
["Ping Tess"] = {
292603,
296498,
296500,
296501,
296505,
},
["Locura: Ahogo"] = {
292612,
},
["Aportar monedas (20) - Tutorial de plataforma de excavación"] = {
292614,
},
["[DNT] Placeholder RTC"] = {
292615,
292616,
298475,
321981,
372733,
},
["On Second Quest Backup"] = {
292617,
},
["Aportar monedas (1) - Tutorial de plataforma de excavación"] = {
292618,
},
["Reform FX"] = {
292619,
},
["Plataforma de excavación terminada"] = {
292620,
},
["Raza aliada: Kultiranos"] = {
292621,
},
["Play RTC: [HIR] Hati's Rebirth Credit"] = {
292622,
},
["Play RTC: [HIR] Hati's Rebirth"] = {
292623,
},
["Invocar a Alarian"] = {
292631,
292632,
},
["Marcar a Alarian"] = {
292634,
},
["Misiles relámpago"] = {
292637,
292638,
},
["Reforma a Hati"] = {
292639,
292660,
},
["Transformación de espíritu de Hati"] = {
292642,
},
["BM Spec Confirmation Dialogue"] = {
292645,
},
["Nimbo de tormenta"] = {
292648,
295157,
295812,
},
["Domesticar respaldo de Hati"] = {
292651,
},
["Lluvia de nimbo"] = {
292652,
},
["Destroy Items (DNT)"] = {
292656,
},
["Formando"] = {
292661,
359199,
360227,
362005,
366628,
},
["Leaky Gunpowder Barrel (DNT)"] = {
292662,
292674,
},
["Formado"] = {
292665,
},
["Locura: Expuesto"] = {
292667,
},
["Entrega especial de Ricket"] = {
292671,
292672,
293066,
293069,
466453,
467787,
467788,
471522,
471530,
},
["Aportar monedas (75) - Tutorial de plataforma de excavación"] = {
292676,
},
["Mazo de pieles atronadoras"] = {
292677,
292686,
293076,
},
["Cancel Leaky Gunpowder Barrel (DNT)"] = {
292678,
},
["Cosmético de teletransportación de Delormi 01"] = {
292679,
},
["Cosmético de teletransportación de Delormi - Punto de engendración"] = {
292680,
},
["Cordura perdida"] = {
292681,
420067,
},
["Cosmético de teletransportación de Delormi 02"] = {
292682,
},
["Delormi - Shadowy Ghost Visual 01 (DNT)"] = {
292683,
},
["Delormi - Shadowy Ghost Visual 02 (DNT)"] = {
292684,
},
["Delormi - Shadowy Ghost Visual 03 (DNT)"] = {
292685,
},
["Delormi - Shadowy Ghost Visual 04 (DNT)"] = {
292687,
},
["Empujar misión"] = {
292688,
},
["Campo nulificador"] = {
292693,
292695,
292719,
303141,
303848,
303850,
304374,
1256010,
1269640,
},
["Invocar protector microbot"] = {
292694,
292697,
},
["Summon Microbot Shielder - Aura - Cancel"] = {
292696,
},
["Hoja de furia"] = {
292705,
},
["Blue - V1"] = {
292706,
},
["Blue - V2"] = {
292707,
},
["Blue - V3"] = {
292708,
},
["Two Handed Mace Abilities (DNT)"] = {
292709,
},
["Tromba energética"] = {
292713,
368076,
368077,
368243,
},
["Investigación druídica"] = {
292715,
292940,
},
["Amarillo - Básico"] = {
292723,
},
["Amarillo - V1"] = {
292724,
},
["Amarillo - V2"] = {
292725,
},
["Amarillo - V3"] = {
292726,
},
["Rojo - Básico"] = {
292727,
},
["Rojo - V1"] = {
292728,
},
["Rojo - V2"] = {
292729,
},
["Rojo - V3"] = {
292730,
},
["Esencia de Titánica"] = {
292731,
},
["Invocar esencia de Hati"] = {
292732,
292762,
292787,
292789,
292791,
292793,
},
["Delormi Right Herself (DNT)"] = {
292735,
},
["[DNT] Brewing Storm"] = {
292737,
292738,
292739,
},
["M.O.D.O.D.I.F.Í.C.I.L."] = {
292741,
292744,
292745,
292746,
292747,
292750,
292781,
292782,
292783,
292784,
292805,
292806,
296468,
296469,
297139,
297140,
},
["Maintained Summon Guardian - Delormi (DNT)"] = {
292743,
},
["Summon Guardian - Delormi (DNT)"] = {
292749,
},
["Recibir maza de dos manos"] = {
292753,
},
["Desinvocar a Hati"] = {
292754,
},
["Recibir rifle de caza"] = {
292755,
},
["Calabozo de duelo de mascotas: Stratholme"] = {
292759,
302082,
},
["Esencia de Águila vigía"] = {
292761,
},
["Delormi Close Portal (DNT)"] = {
292765,
},
["A Stitch in Time - Delormi Mend Rift (DNT)"] = {
292766,
},
["Una puntada a tiempo - Hilo síncrono de Delormi"] = {
292767,
},
["Create Delormi's Thread - (DNT)"] = {
292768,
},
["A Stitch in Time - Delormi's Synchronous Thread - Effect (DNT)"] = {
292770,
},
["Esencia de Trueno de elekk"] = {
292786,
},
["Esencia de Cañón antijabalí"] = {
292788,
},
["Esencia de Mordedura de serpiente"] = {
292790,
},
["Esencia de Sacrificio de Hati"] = {
292792,
},
["Despertar a los cangrejos"] = {
292795,
},
["Delormi Cast Teleport Spell (DNT)"] = {
292796,
},
["Teletransporte a las Cavernas del Tiempo - Cosmético"] = {
292797,
},
["Demora de tutorial de movimiento"] = {
292799,
},
["TUTORIAL (DNT)"] = {
292802,
292803,
299429,
},
["Ocultar otros jugadores"] = {
292804,
447535,
1323026,
1323028,
1328516,
},
["Cancel Skull Aura"] = {
292807,
},
["El mecaoriginador"] = {
292808,
},
["Restablecimiento de temporizador"] = {
292809,
},
["Migración de cangrejos"] = {
292811,
},
["Limpiar migración"] = {
292812,
},
["Sarah's Test 9.0 Missile"] = {
292813,
},
["Delormi - Cosmetic Aura (DNT)"] = {
292814,
},
["Vuela con Plumas"] = {
292819,
292827,
},
["Time Rift Cast - Beam"] = {
292820,
},
["Confusión mental"] = {
292826,
1216901,
},
["Infusión de las sombras"] = {
292828,
},
["[DNT] Failsafe Rowboat"] = {
292830,
},
["[DNT] Rowboat Failsafe"] = {
292832,
292833,
},
["Efecto de portal: Límite del Destino"] = {
292834,
},
["Teletransporte: Piso A"] = {
292835,
298271,
},
["Teletransporte: Piso B"] = {
292836,
},
["Teletransporte: Piso C"] = {
292837,
},
["Teletransporte: Piso D"] = {
292838,
},
["Teletransporte: Piso E"] = {
292839,
},
["Teletransporte: Piso F"] = {
292840,
},
["Teletransporte: Piso de jefe A"] = {
292842,
},
["Teletransporte: Piso de jefe B"] = {
292843,
},
["[DNT] Ship Blessing"] = {
292845,
},
["Seam Stress - Delormi Freed (DNT)"] = {
292851,
},
["¡Ayuda!"] = {
292853,
292854,
434379,
434386,
},
["Reprogramming Complete Credit"] = {
292855,
},
["Reprogramming Step Credit"] = {
292856,
},
["Cubierto de aceite"] = {
292860,
294025,
},
["Puntos y puntadas - Activación de falla de portal"] = {
292861,
},
["Puntos y puntadas - Abandonar hechizo"] = {
292862,
},
["[DNT] Phasing Dummy Aura"] = {
292864,
},
["Invocar a Neri"] = {
292865,
301804,
301805,
},
["Protección cronal"] = {
292868,
},
["Home Sweet Home Ping"] = {
292869,
},
["Transformación infinita"] = {
292871,
},
["Neri Ping"] = {
292872,
},
["Ataque de baba"] = {
292873,
},
["Encontrar objetivo de baba"] = {
292874,
},
["Pasiva de baba"] = {
292876,
},
["Invocar caracol azul"] = {
292877,
},
["Return to Main"] = {
292879,
},
["Depuración completa"] = {
292881,
},
["Depuración de Plumas"] = {
292882,
},
["Mordedura de tiburón ballena"] = {
292883,
},
["Equipando"] = {
292885,
315271,
},
["Aguardando entrada"] = {
292886,
},
["Invocar baba hambrienta"] = {
292887,
},
["Tirando del cable delta"] = {
292905,
},
["NRG-100"] = {
292906,
},
["Fragmento de hielo corrupto"] = {
292907,
},
["Toque frío del Vacío"] = {
292908,
},
["Grilletes"] = {
292910,
294160,
308228,
308229,
316081,
318024,
318192,
330877,
344207,
},
["¡Sobrecarga de sistema!"] = {
292915,
474437,
},
["Error 37"] = {
292916,
},
["Presiona la tecla cualquiera"] = {
292917,
294076,
},
["Unir cable delta"] = {
292918,
},
["Limpiar caché"] = {
292919,
},
["Reiniciar sistema"] = {
292920,
},
["Tormento eterno"] = {
292926,
295777,
318449,
318450,
318451,
318464,
350075,
355790,
358962,
},
["Cosmetic Spirit Hold"] = {
292928,
},
["[DNT] Teleport: Stranglethorn Vale"] = {
292929,
},
["[DNT] Teleport: Un'goro"] = {
292933,
},
["[DNT] Kill Credit: Follow the Spirit"] = {
292934,
},
["Delormi - Teleport Player Home (DNT)"] = {
292936,
},
["Piso de friosombra"] = {
292939,
},
["Cosmetic Spirit Hold - Giant"] = {
292941,
},
["Hilo síncrono"] = {
292946,
},
["Receta: Hilo síncrono"] = {
292948,
},
["Cosmetic - Channel Arcane"] = {
292949,
397427,
},
["Chris Test Repair"] = {
292951,
},
["[DNT] Teleport: Val'sharah"] = {
292953,
},
["Ilusión de conejo"] = {
292954,
},
["[DNT] Teleport: Zuldazar"] = {
292955,
},
["Ilusión de fuegos artificiales"] = {
292956,
},
["Kill Credit - Drum of the Maelstrom"] = {
292959,
},
["Pavor"] = {
292963,
299966,
302503,
303619,
341492,
404300,
404307,
404310,
450097,
1301354,
1320915,
1329781,
1329859,
},
["[DNT] Flag Tracking Quest"] = {
292967,
302859,
302863,
308236,
327078,
327079,
344139,
344141,
348442,
362556,
367037,
386172,
387546,
387958,
390535,
390536,
390538,
390539,
390544,
390545,
390547,
390549,
390551,
390553,
390595,
390598,
390600,
390601,
390603,
390604,
390605,
390606,
390607,
390608,
399693,
406027,
412509,
418513,
427188,
427305,
427317,
427463,
427466,
427482,
427483,
427650,
431630,
432323,
432825,
432827,
434965,
434966,
434967,
434968,
442539,
442800,
442906,
442910,
443731,
443748,
443749,
443751,
443752,
443753,
443754,
448395,
448396,
448397,
474659,
474662,
1218009,
1221192,
1240887,
1276764,
1278247,
1278248,
1282580,
1285939,
1285940,
1285941,
1285942,
1289835,
1289836,
1289837,
1289838,
1289839,
1289840,
1289841,
1289842,
1289843,
1289844,
1289845,
1289846,
1291675,
1302382,
1302383,
1306397,
1306398,
1306399,
1306400,
1306401,
1306402,
1306403,
1306404,
1306405,
1306406,
1306407,
1306408,
},
["Re-Energized OLD DELETE"] = {
292969,
},
["Manifestación inmunda - Emerger"] = {
292973,
},
["Hysteria Exclusion Aura"] = {
292976,
},
["Inundación de habitación"] = {
292978,
},
["Discípulo de N'zoth"] = {
292981,
292982,
307234,
307235,
},
["[DNT] Feed Direhorn"] = {
292983,
292988,
295503,
295598,
},
["Taxi de Plumas"] = {
292984,
},
["[DNT] Add 250 Rep"] = {
292986,
},
["[DNT] Add 500 Rep"] = {
292987,
},
["Crear Razas primordiales"] = {
292989,
},
["[DNT] Intro Complete"] = {
292992,
},
["Crear códice de Dungard"] = {
292995,
},
["Erupción enloquecedora"] = {
292996,
294957,
294963,
295076,
295079,
295414,
295416,
302145,
316307,
316308,
},
["Llamar a Neri"] = {
292997,
292998,
292999,
295268,
295269,
305307,
306847,
},
["Muerte desde las profundidades"] = {
293001,
453916,
},
["Level 1 Aura"] = {
293002,
293533,
},
["Level 2 Aura"] = {
293003,
293538,
},
["Level 3 Aura"] = {
293004,
293539,
},
["Level 4 Aura"] = {
293005,
293540,
},
["Level 5 Aura"] = {
293006,
293541,
},
["Sigue tu olfato"] = {
293009,
},
["Tap List: Force Cast Aura"] = {
293010,
341835,
351514,
352905,
360924,
},
["I Can Drain This Scraphound [DNT]"] = {
293011,
},
["Portal: Embajada de Ventormenta"] = {
293013,
1242136,
},
["Teletransporte: Orgrimmar"] = {
293017,
307287,
307803,
453339,
1221356,
1221357,
1242025,
1289678,
},
["Pechera de la Armería"] = {
293018,
},
["Dádiva imperecedera de Azeroth"] = {
293019,
294650,
294653,
294655,
294951,
295872,
298080,
298081,
298278,
298279,
298280,
},
["Esencia de corazón de llamas"] = {
293020,
},
["Llamar a Vim"] = {
293021,
293213,
293243,
},
["Llamar a Poen"] = {
293022,
293212,
293234,
},
["Elegir un amigo"] = {
293023,
},
["Robustez de Obleron"] = {
293025,
298370,
298383,
303846,
308205,
347943,
352100,
},
["Robustez de Obleron x2"] = {
293026,
},
["Robustez de Obleron x3"] = {
293027,
},
["Resguardo inquebrantable"] = {
293030,
296003,
296004,
296031,
296032,
299538,
299539,
299540,
299541,
299544,
310422,
310426,
},
["Pulso de supresión"] = {
293031,
296203,
300009,
300010,
},
["Invocación de la Protectora"] = {
293032,
296213,
296214,
296220,
296221,
299510,
299511,
299512,
299513,
299520,
299521,
299943,
299944,
},
["Sentencia de Mecalo"] = {
293033,
301013,
301014,
301017,
301018,
301019,
301057,
301074,
},
["Atracción de baba"] = {
293034,
293497,
},
["Comer objetivo"] = {
293035,
},
["Succión de esencia"] = {
293037,
},
["NRG-100 - Espiral Tesla"] = {
293038,
},
["Caracol consumido"] = {
293040,
},
["Dragon Flying (DNT)"] = {
293043,
},
["Palo roto"] = {
293045,
},
["Shrines - Fixed Cosmetic Transition"] = {
293046,
},
["[DNT] Hatchling Growth Bar"] = {
293047,
},
["Dar pellejos al jugador"] = {
293049,
},
["Ardilla amedrentada"] = {
293051,
},
["Azote frenético"] = {
293052,
},
["Espina afilada"] = {
293053,
374619,
},
["Aguijón venenoso"] = {
293054,
298528,
313105,
313616,
313622,
366419,
1296003,
},
["Escupitajo congelado"] = {
293055,
},
["Algoritmo de detección"] = {
293056,
294313,
},
["[DNT] Kill Credit: Play"] = {
293059,
},
["Swap Auras on Corpse"] = {
293060,
352912,
},
["Muros derruidos"] = {
293063,
293064,
293065,
},
["Receta: Mazo de pieles atronadoras"] = {
293067,
},
["Celda de energía cargada"] = {
293070,
},
["Huella sospechosa"] = {
293071,
368125,
},
["PNJs bondadosos"] = {
293077,
},
["¡SKRIIIII!"] = {
293078,
},
["[DNT] Create Fruit"] = {
293079,
},
["[DNT] Kill Credit: Treat"] = {
293080,
},
["Acariciando"] = {
293081,
312368,
321337,
327075,
333610,
333902,
337459,
339596,
340628,
346145,
359138,
366286,
366763,
366812,
366979,
367319,
382727,
389154,
391472,
410732,
431876,
1213580,
1260584,
1276762,
},
["[DNT] AICast Pet"] = {
293082,
},
["Montar a Aviash"] = {
293096,
},
["Ingresando en la carrera"] = {
293103,
293324,
293374,
293375,
293376,
293377,
293378,
293379,
},
["End"] = {
293109,
},
["Más vehículos"] = {
293114,
293182,
293183,
293185,
},
["Build-a-pet - Summon unit 1"] = {
293120,
},
["Racetrack: Console 1 - Ride Aura"] = {
293122,
},
["Racetrack: Console 1 - Reverse Cast Ride Aura"] = {
293124,
},
["Tambor de poder primigenio"] = {
293135,
},
["Subrutina: Revolucionar"] = {
293136,
},
["Revolucionado"] = {
293142,
},
["Tonque el Terrible"] = {
293150,
},
["Remove Aura-Learn Special Recipes - Make Some Noise (DNT)"] = {
293161,
},
["Racetrack: Summoned Vehicle - Reverse Cast Ride Aura"] = {
293162,
},
["Racetrack: Vehicle - Ride Aura"] = {
293163,
},
["Sardinera"] = {
293171,
293172,
293178,
293303,
293547,
293556,
293773,
},
["Eliminar mejoras de Armería"] = {
293188,
},
["Start Tracing"] = {
293224,
},
["Haz ocular 2.0"] = {
293227,
293230,
293335,
293371,
},
["Exit Vehicle (Ping Summons)"] = {
293228,
},
["Abandonar vehículo (Consola 1 - Teletransporte)"] = {
293235,
},
["Abandonar vehículo (Consola 1 - Borrar estado de mundo)"] = {
293236,
},
["Invocar tanque sardinero"] = {
293249,
},
["Una tortuga llegó al agua"] = {
293252,
},
["Tubo clasificador de sardinillas"] = {
293260,
},
["Proxy de jugador (Consola 1)"] = {
293265,
343957,
},
["Selección de vehículo en curso"] = {
293318,
},
["Proxy de jugador (Consola 2)"] = {
293327,
},
["Proxy de jugador (Consola 3)"] = {
293328,
},
["Proxy de jugador (Consola 4)"] = {
293329,
},
["Proxy de jugador (Consola 5)"] = {
293330,
},
["Proxy de jugador (Consola 6)"] = {
293333,
},
["Proxy de jugador (Consola 7)"] = {
293334,
},
["Proxy de jugador (Consola 8)"] = {
293336,
},
["Racetrack: Console 2 - Ride Aura"] = {
293337,
},
["Racetrack: Console 3 - Ride Aura"] = {
293338,
},
["Racetrack: Console 4 - Ride Aura"] = {
293340,
},
["Racetrack: Console 5 - Ride Aura"] = {
293341,
},
["Racetrack: Console 6 - Ride Aura"] = {
293342,
},
["Racetrack: Console 7 - Ride Aura"] = {
293343,
},
["Racetrack: Console 8 - Ride Aura"] = {
293344,
},
["Racetrack: Console 2 - Reverse Cast Ride Aura"] = {
293345,
},
["Racetrack: Console 3 - Reverse Cast Ride Aura"] = {
293346,
},
["Racetrack: Console 4 - Reverse Cast Ride Aura"] = {
293347,
},
["Racetrack: Console 5 - Reverse Cast Ride Aura"] = {
293348,
},
["Racetrack: Console 6 - Reverse Cast Ride Aura"] = {
293349,
},
["Racetrack: Console 7 - Reverse Cast Ride Aura"] = {
293350,
},
["Racetrack: Console 8 - Reverse Cast Ride Aura"] = {
293351,
},
["Abandonar vehículo (Consola 2 - Teletransporte)"] = {
293353,
},
["Abandonar vehículo (Consola 3 - Teletransporte)"] = {
293355,
},
["Abandonar vehículo (Consola 4 - Teletransporte)"] = {
293356,
},
["Abandonar vehículo (Consola 5 - Teletransporte)"] = {
293357,
},
["Abandonar vehículo (Consola 6 - Teletransporte)"] = {
293358,
},
["Abandonar vehículo (Consola 7 - Teletransporte)"] = {
293359,
},
["Abandonar vehículo (Consola 8 - Teletransporte)"] = {
293360,
},
["Abandonar vehículo (Consola 2 - Borrar estado de mundo)"] = {
293363,
},
["Abandonar vehículo (Consola 3 - Borrar estado de mundo)"] = {
293364,
},
["Abandonar vehículo (Consola 4 - Borrar estado de mundo)"] = {
293365,
},
["Abandonar vehículo (Consola 5 - Borrar estado de mundo)"] = {
293367,
},
["Abandonar vehículo (Consola 6 - Borrar estado de mundo)"] = {
293368,
},
["Abandonar vehículo (Consola 7 - Borrar estado de mundo)"] = {
293369,
},
["Abandonar vehículo (Consola 8 - Borrar estado de mundo)"] = {
293370,
},
["Terminar carrera (Estado de mundo)"] = {
293388,
},
["Hipnosis prismática"] = {
293404,
},
["Nivel 1"] = {
293406,
430319,
448921,
461219,
1260938,
1260939,
1260940,
1286722,
},
["Nivel 2"] = {
293407,
424519,
448922,
461220,
1260942,
1260943,
1260944,
1286723,
1321496,
1321497,
},
["Nivel 3"] = {
293408,
430320,
448923,
461221,
1260946,
1260947,
1260948,
1286967,
},
["Nivel 4"] = {
293409,
430321,
448925,
457771,
1260950,
1260951,
1260952,
1287584,
},
["Nivel 5"] = {
293410,
430322,
448926,
1260954,
1260955,
1287585,
},
["Cancel Level Selection Auras"] = {
293411,
},
["Espiral Tesla 1 Azul - Área"] = {
293415,
},
["Carga 1"] = {
293417,
},
["Un camino salvaje por el tiempo: Iniciar misión cuando se elimina el aura"] = {
293440,
},
["Esencia del Vacío"] = {
293454,
293461,
293514,
423686,
423689,
463767,
1233445,
1233475,
1266008,
},
["Esencia oceánica"] = {
293455,
293459,
293464,
293465,
293468,
293475,
293478,
293488,
293489,
},
["Espiral Tesla 2 - Área"] = {
293457,
},
["Carga 2"] = {
293460,
},
["Espiral Tesla 3 - Área"] = {
293466,
},
["Carga 3"] = {
293471,
},
["Espiral Tesla 4 - Área"] = {
293476,
},
["Racetrack: Finish (Area Trigger)"] = {
293481,
},
["Acometida vil a cohete"] = {
293482,
293595,
},
["Pista de carreras: Final (Ver resultados)"] = {
293484,
},
["¡Aturdido!"] = {
293485,
316298,
316326,
},
["Pista de carreras: Final (Primer lugar)"] = {
293486,
},
["Explosión ciclotrónica"] = {
293491,
},
["Fanatismo incipiente"] = {
293503,
},
["Nivel 6"] = {
293508,
430323,
448927,
1260957,
1260958,
},
["Pesadillas manifiestas"] = {
293509,
293517,
293701,
303585,
303609,
303610,
303612,
},
["Hedor a pescado"] = {
293511,
},
["Desmaterializador armónico"] = {
293512,
306393,
312058,
},
["Pista de carreras: Final (Segundo lugar)"] = {
293515,
},
["Pista de carreras: Final (Tercer lugar)"] = {
293518,
},
["Pista de carreras: Final (Cuarto lugar)"] = {
293520,
},
["Pista de carreras: Final (Quinto lugar)"] = {
293521,
},
["Pista de carreras: Final (Sexto lugar)"] = {
293522,
},
["Pista de carreras: Final (Séptimo lugar)"] = {
293523,
},
["Pista de carreras: Final (Octavo lugar)"] = {
293524,
},
["Rubí destrozado"] = {
293527,
},
["Velocidad de gato"] = {
293529,
},
["Hacer desaparecer todos los vehículos de la pista de carreras"] = {
293530,
},
["Friend Aura"] = {
293532,
},
["Tubo de succión atrapable"] = {
293537,
},
["Recarga de Carrera de raspones"] = {
293548,
},
["Joven tortollano - Hola"] = {
293552,
},
["Oleada eléctrica"] = {
293573,
293577,
293578,
293579,
},
["Arremetida de tonque"] = {
293574,
},
["Zarpazo salvaje"] = {
293580,
341349,
},
["¡Ardiente!"] = {
293593,
312466,
},
["Rastro de fuego"] = {
293594,
},
["En comunión con Elune"] = {
293603,
},
["Chispa titánica"] = {
293613,
},
["Esencia de ira"] = {
293614,
293615,
},
["Oxigenación automática"] = {
293620,
},
["Colocando cebo"] = {
293637,
355131,
355181,
1221334,
},
["Piedra de transporte de Silas"] = {
293642,
},
["Resonancia inestable"] = {
293653,
293665,
},
["Resonancia inestable: Tormenta"] = {
293661,
},
["Resonancia inestable: Océano"] = {
293662,
},
["Resonancia inestable: Vacío"] = {
293663,
},
["Autonomía neuronal"] = {
293664,
},
["Chispa invasora"] = {
293666,
293830,
293835,
293839,
293841,
},
["Oculus de desaparición"] = {
293668,
},
["Explosión de placas malditas"] = {
293669,
},
["Sierraespada"] = {
293670,
},
["Gafas de peces secretos"] = {
293671,
293698,
293713,
293715,
293719,
293740,
293768,
293769,
293770,
293772,
303719,
303728,
},
["Teletransporte a Atal'gral"] = {
293674,
},
["Teletransporte a Campamento Náufrago"] = {
293675,
},
["Teletransporte a Xibala - Alianza"] = {
293676,
},
["Teletransporte a Avanzada de los Buscadores"] = {
293678,
},
["Teletransporte a Puesto Vendescamas"] = {
293679,
},
["Gujas sierraespada"] = {
293680,
},
["Teletransporte a Sendero de Nesingwary"] = {
293681,
},
["Teletransporte a Jardín de los Loa"] = {
293682,
},
["Teletransporte a Isla de Colmillos"] = {
293684,
},
["Teletransporte a Templo del Profeta"] = {
293686,
},
["Teletransporte a El Gran Sello"] = {
293687,
},
["Teletransporte a La Mugambala"] = {
293688,
},
["Teletransporte a Redil de Bestias de Guerra"] = {
293689,
},
["Teletransporte a Xibala - Horda"] = {
293690,
},
["Teletransporte a Zeb'ahari"] = {
293693,
},
["Play Movie"] = {
293695,
382634,
382711,
382714,
382715,
},
["Perspicacia arcana"] = {
293705,
},
["Enfundar gujas sierraespada"] = {
293706,
},
["Remove Gem Test"] = {
293707,
},
["Mirón imparable"] = {
293711,
},
["Zancalarga"] = {
293712,
},
["Capturar pez"] = {
293714,
293771,
300924,
345056,
391129,
1295441,
1310280,
1310292,
},
["Generador interno"] = {
293717,
293718,
},
["Rastreador de alimentación de schleimphage"] = {
293775,
},
["Mejorar"] = {
293779,
293780,
296653,
345966,
345970,
345971,
356612,
361234,
361235,
370354,
385392,
385394,
385395,
385396,
387544,
397769,
397770,
397771,
404501,
404504,
411637,
411641,
411642,
459244,
459245,
459255,
459272,
459278,
470063,
470065,
470066,
470067,
470107,
1221089,
1221090,
1221094,
1221104,
1247097,
1247104,
1247116,
1247132,
1247133,
1257670,
1257671,
1257678,
1257679,
1271356,
1271360,
1271365,
1271368,
1271370,
1280766,
1280767,
1280768,
1280770,
1282785,
1282786,
1297712,
1297713,
1297714,
1297715,
1297716,
1309287,
1309289,
1309819,
1309821,
1309822,
1310580,
1310581,
1310585,
1310586,
},
["Anodized Coilbearer Visual"] = {
293782,
304275,
},
["Ping for Collection"] = {
293783,
},
["[DNT] Turn Statue"] = {
293786,
},
["Escala de modificación -15%"] = {
293787,
},
["Sonido de montaña rusa - Lento"] = {
293788,
},
["Sonido de montaña rusa - Medio [NO SE CANCELA]"] = {
293789,
},
["Sonido de montaña rusa - Rápido"] = {
293790,
},
["Sonido de montaña rusa - Muy rápido"] = {
293791,
},
["Sonido de montaña rusa - Subiendo"] = {
293792,
},
["Sonido de montaña rusa - Freno - Una toma"] = {
293793,
},
["Sonido de montaña rusa - Inicio - Una toma"] = {
293794,
},
["Vial de curación continua de Silas"] = {
293795,
},
["Corrupción oscura"] = {
293796,
293924,
295155,
300709,
307516,
},
["Sonido de montaña rusa - Borrar todo"] = {
293797,
},
["Teletransporte a Fuerte Victoria"] = {
293799,
},
["Teletransporte a Avanzada Camporrojo"] = {
293800,
},
["Glifo de luminosidad de Dalaran"] = {
293801,
},
["Teletransporte a Ruinas de Zul'jan"] = {
293802,
},
["Teletransporte a Ruinas de Zo'bal"] = {
293803,
},
["Teletransporte a Hondonada Penumbrosa"] = {
293804,
},
["Cancel Theramore Time Travelling [DNT]"] = {
293806,
},
["Observando destrucción de Theramore."] = {
293807,
},
["Ráfaga esencial"] = {
293808,
293923,
359565,
359618,
361519,
369297,
369299,
392268,
396187,
417402,
430835,
},
["Teletransporte a Cala de Muertobosque"] = {
293811,
},
["Teletransporte a Santuario de los Devotos"] = {
293812,
},
["Teletransporte a Avanzada de Arenas Agostadas"] = {
293813,
},
["Teletransporte a Puerto Ruina Pétrea"] = {
293815,
},
["Teletransporte a Sagrario de Vorrik"] = {
293816,
},
["Teletransporte a Refugio Tortaka"] = {
293817,
},
["Teletransporte a Escondite Vulpera"] = {
293818,
},
["Teletransporte a Templo de Akunda"] = {
293820,
},
["Teletransporte a Puertucho"] = {
293821,
},
["Sonido de montaña rusa - Descenso pronunciado - Una toma"] = {
293823,
},
["Gnomebot Coil Visual"] = {
293824,
},
["Overengineered Coilbot Visual"] = {
293825,
},
["Cancel Viewing Destruction [DNT]"] = {
293826,
398926,
},
["Gigapaliza"] = {
293827,
},
["Schleimphage 1 alimentado"] = {
293828,
},
["Toa Spell Ping"] = {
293829,
},
["Double Vision Aura"] = {
293831,
294990,
294991,
},
["Lightning Orb Visual"] = {
293832,
},
["Escudo arqueado"] = {
293833,
},
["Intersticio de tormenta"] = {
293834,
293855,
},
["Intersticio del océano"] = {
293836,
293857,
},
["Intersticio del Vacío"] = {
293837,
293860,
},
["Teletransporte a Avanzada de Krazzlefrazz"] = {
293842,
},
["Teletransporte a Cala del Pescador de Barro"] = {
293843,
},
["Teletransporte a Puesto Vientorraudo"] = {
293844,
},
["Teletransporte a Playa Leñadera"] = {
293845,
},
["Teletransporte a Punto del Ahorcado"] = {
293846,
},
["Teletransporte a Campamento de Comerciante"] = {
293847,
},
["Teletransporte a Amparo del Ocaso"] = {
293848,
},
["Teletransporte a Alto de Arom"] = {
293849,
},
["Teletransporte a Halcónida"] = {
293850,
},
["Roller Coaster Sound - Dummy"] = {
293851,
},
["Activar ardilla antipersonal"] = {
293854,
},
["Teletransporte a Alto del Vigía"] = {
293856,
},
["Ardilla antipersonal"] = {
293861,
},
["¡Más escala!"] = {
293862,
},
["Leaving Spell Ping"] = {
293863,
},
["En comunión con la Madre Tierra"] = {
293864,
},
["Aguas calmas"] = {
293865,
293911,
},
["Placas malditas"] = {
293867,
},
["Invocar mejorador microbot"] = {
293868,
293869,
},
["Teletransporte a Puerto del Puente"] = {
293870,
},
["Summon Microbot Enhancer - Aura - Cancel"] = {
293871,
},
["Teletransporte a Punto del Naufragio"] = {
293872,
},
["Teletransporte a Vadoarlén"] = {
293873,
},
["Campo mejorador"] = {
293874,
293886,
},
["Teletransporte a Recinto de Kennings"] = {
293875,
},
["Teletransporte a Finca Norwington"] = {
293876,
},
["Teletransporte a Puesto Firmemar"] = {
293877,
},
["Teletransporte a Puerto Saqueo"] = {
293878,
},
["Teletransporte a Avanzada Petropuño"] = {
293879,
},
["Teletransporte a Avanzada de Maderalia"] = {
293880,
},
["Teletransporte a Mercado Vientos Alisios"] = {
293881,
},
["Teletransporte a Colina de la Vigilia"] = {
293882,
},
["Teletransporte a Glaciar Menguante"] = {
293883,
},
["Teletransporte a Guarida del Lobo"] = {
293885,
},
["Listo para conducir"] = {
293893,
},
["Sonido de montaña rusa - Descenso"] = {
293897,
},
["Slime Cosmetic"] = {
293898,
},
["Eliminar brillo de filo"] = {
293901,
},
["Heredar espada y escudo"] = {
293902,
},
["Sword and Shield Abilities (DNT)"] = {
293903,
},
["Teletransporte a Vigía Colmipétreo"] = {
293904,
},
["Teletransporte a Pradera Crestalina"] = {
293905,
},
["Teletransporte a Mirador Mazo Férreo"] = {
293906,
},
["Teletransporte a Caverna Viento Caído"] = {
293907,
},
["Teletransporte a Fuerte Guerracolmillo"] = {
293908,
},
["Teletransporte a Hondonada Colmillo Temible"] = {
293909,
},
["Teletransporte a Vista de los Buscadores"] = {
293910,
},
["Teletransporte a Fuerte Daelin"] = {
293912,
},
["Teletransporte a Poblado Molino"] = {
293913,
293918,
},
["Teletransporte a La Rivera Muerta"] = {
293914,
},
["Teletransporte a Presabrenna"] = {
293915,
},
["Teletransporte a Hidromielería de Mildenhall"] = {
293916,
},
["Teletransporte a Cruce Mareal"] = {
293917,
},
["Pérdida de energía"] = {
293921,
1219227,
1228079,
},
["El rey de la chatarra"] = {
293922,
},
["[DNT] Auto-Complete"] = {
293927,
},
["Inanis Spell Ping"] = {
293942,
},
["Poción de prosperidad de Silas"] = {
293945,
293946,
},
["En la Armería"] = {
293950,
},
["Vapuleo del Vacío"] = {
293954,
350159,
451435,
},
["Enraizado por las sombras"] = {
293955,
},
["Piedra de las fauces"] = {
293956,
294113,
294114,
},
["Vitalidad aumentada"] = {
293958,
},
["Drenar vitalidad"] = {
293960,
293961,
293962,
293963,
293964,
293966,
294008,
294010,
},
["Usando un disfraz"] = {
293965,
294042,
294043,
294047,
306920,
308079,
349098,
373011,
},
["Invocar robot chatarra energizado"] = {
293972,
},
["Garrosh: Invocar vehículo"] = {
293973,
},
["Base Choice (DNT)"] = {
293974,
},
["Evento de espíritus - Gacela"] = {
293976,
},
["Evento de espíritus - Zancudo de llanura"] = {
293977,
},
["Evento de espíritus - Rapaz"] = {
293983,
},
["Evento de espíritus - Kodo"] = {
293984,
},
["Heredar magia arcana"] = {
293987,
},
["Arcane Abilities (DNT)"] = {
293989,
},
["Rifle Abilities (DNT)"] = {
293993,
},
["Cohete altamente explosivo"] = {
293996,
303157,
},
["Caja de música del buscador"] = {
294001,
},
["Creando tambores"] = {
294002,
},
["Canción del buscador"] = {
294003,
296057,
},
["Partida amena"] = {
294004,
},
["Máscara de gas trogg"] = {
294006,
},
["Lanzar cohete altamente explosivo"] = {
294015,
},
["Vitalidad desestabilizada"] = {
294017,
},
["Casco trogg 1"] = {
294019,
300624,
},
["Invocar pestebot energizado (Menor)"] = {
294021,
},
["Invocar robot chatarra energizado (Menor)"] = {
294023,
},
["Invocar microbot energizado (Menor)"] = {
294024,
},
["Aliento a aceite"] = {
294026,
},
["Ataques frenéticos"] = {
294029,
1217377,
},
["Establecer salud (aleatorio 75%-100%)"] = {
294030,
},
["Cabeza con chispas"] = {
294033,
},
["¡Enfadado!"] = {
294036,
472335,
},
["Reviro"] = {
294037,
},
["Boca de dragón real"] = {
294038,
},
["Hundidor veloz"] = {
294039,
},
["Teletransporte a Guarida de Neltharion (Gesta HoA)"] = {
294040,
295056,
295069,
},
["Teletransporte a Senda del Sueño Esmeralda"] = {
294044,
},
["Eliminar espada y escudo"] = {
294045,
},
["Reset Player (DNT)"] = {
294046,
},
["Invocar al caminaespíritus Ebacuerno"] = {
294048,
},
["Cosmetic - Stunned Breakable"] = {
294049,
},
["Cosmetic - Stunned Breakable (Lower Visual)"] = {
294050,
},
["Tonquexplosión"] = {
294051,
},
["Robot muerto"] = {
294054,
},
["Cohetes altamente explosivos"] = {
294058,
294098,
304319,
396183,
466314,
473436,
473438,
473440,
},
["Invocar chataperro energizado (Menor)"] = {
294059,
},
["Susurros de N'Zoth"] = {
294060,
300734,
300736,
321426,
},
["Picoteo volador"] = {
294061,
294064,
294073,
},
["Invocar robot chatarra energizado (Élite - Cabeza con chispas)"] = {
294062,
},
["Enchants - Weapon - Bow - LIA"] = {
294066,
},
["Carrot Daggers Visual Aura"] = {
294067,
},
["Teletransporte a Tierras Altas Crepusculares"] = {
294068,
300131,
302182,
},
["Aliento a zanahoria terrible"] = {
294070,
},
["Heredar cuerpo a cuerpo mágico"] = {
294074,
},
["Magical Melee Abilities (DNT)"] = {
294075,
},
["Second Choice (DNT)"] = {
294077,
},
["¡Limpiar caché!"] = {
294078,
},
["PvP Supply Drop Open - Horde Wins (Nazmir)"] = {
294079,
},
["¡Reiniciar sistema!"] = {
294080,
},
["PvP Supply Drop Open - Horde Wins (Stormsong)"] = {
294081,
},
["PvP Supply Drop Open - Horde Wins (Tiragarde)"] = {
294082,
},
["PvP Supply Drop Open - Horde Wins (Vol'dun)"] = {
294083,
},
["PvP Supply Drop Open - Horde Wins (Zuldazar)"] = {
294084,
},
["PvP Supply Drop Open - Alliance Wins (Nazmir)"] = {
294085,
},
["PvP Supply Drop Open - Alliance Wins (Stormsong)"] = {
294086,
},
["PvP Supply Drop Open - Alliance Wins (Tiragarde)"] = {
294087,
},
["PvP Supply Drop Open - Alliance Wins (Vol'dun)"] = {
294088,
},
["PvP Supply Drop Open - Alliance Wins (Zuldazar)"] = {
294089,
},
["Eliminar magia de cuerpo a cuerpo"] = {
294090,
},
["Lo esencial es invisible a los ojos... de N'zoth"] = {
294092,
},
["Paladin Abilities (DNT)"] = {
294093,
294149,
},
["Misiles zanahoria"] = {
294094,
294095,
294099,
294102,
},
["NRG-100 - Daño periódico"] = {
294097,
},
["Desangrado"] = {
294100,
328897,
356372,
1300794,
1300797,
},
["[DNT] Communing with Jani Clean-up"] = {
294106,
},
["Mandíbulas metálicas"] = {
294107,
298894,
331548,
},
["Gujazuka"] = {
294108,
},
["Salto electrizante"] = {
294110,
294115,
},
["Sellar fisura"] = {
294116,
294118,
294125,
294132,
294595,
},
["Piedra de los elementos"] = {
294117,
},
["Succión de las sombras"] = {
294119,
295312,
},
["Visor del primogénito"] = {
294130,
},
["Equipo rojo"] = {
294136,
295934,
295935,
},
["Armamentos de Obleron"] = {
294138,
362182,
},
["Tambores creados"] = {
294139,
294344,
},
["Sumisión a la locura"] = {
294140,
294141,
295026,
},
["Poderío primigenio: velocidad felina"] = {
294142,
},
["Mecanogato X-995"] = {
294143,
},
["Heredar habilidades de paladín"] = {
294144,
},
["Third Choice (DNT)"] = {
294145,
},
["Eliminar habilidades de paladín"] = {
294146,
},
["Comentario de tuercabot"] = {
294147,
},
["Final Reset Player (DNT)"] = {
294150,
},
["Demorar aparición propia y de las invocaciones 1"] = {
294153,
},
["Poderío primigenio: furia de la bestia"] = {
294155,
},
["Vacío abrumador"] = {
294157,
294158,
1223416,
1231613,
1231679,
1232957,
1242134,
1284468,
},
["Poderío primigenio: robustez de tortuga"] = {
294161,
},
["Enchant Test Aura"] = {
294163,
},
["Anims: Run/Fly/Swim -> Walk"] = {
294164,
},
["Fuerza maldita"] = {
294165,
355062,
358260,
},
["Portal a la realidad"] = {
294166,
},
["Poderío primigenio"] = {
294168,
},
["Disparo crítico"] = {
294171,
336048,
355069,
},
["Meatball - Howl"] = {
294172,
},
["Arremetida descomunal"] = {
294173,
295932,
295933,
468884,
468904,
468912,
468926,
468929,
},
["Desechos llameantes"] = {
294180,
294227,
},
["Spark - Visual Only"] = {
294181,
382460,
403653,
},
["Control de baba hambrienta"] = {
294182,
},
["Ranura de barra de acción 01"] = {
294184,
},
["Jury - Swear In"] = {
294186,
294487,
},
["Teletransporte crepuscular"] = {
294188,
},
["Ranura de barra de acción 02"] = {
294189,
},
["Ranura de barra de acción 03"] = {
294190,
},
["Aprender ranura de hechizo 02"] = {
294192,
295573,
},
["Puntero láser de mecanogato"] = {
294193,
},
["Habilidades de bastón"] = {
294194,
295658,
},
["Electrocución arqueada"] = {
294195,
1229510,
},
["Rompemundos de obsidiana"] = {
294197,
},
["Escape de vapor sigiloso"] = {
294198,
294201,
294212,
294215,
294267,
294270,
294272,
},
["Vial desintoxicante"] = {
294202,
},
["Derrame de pintura"] = {
294205,
295370,
},
["Mini Nefarian"] = {
294206,
},
["Cascabeles"] = {
294211,
},
["Dummy Aura Spell"] = {
294217,
},
["Sueño del Vacío"] = {
294218,
},
["Bola de fuego crepuscular"] = {
294222,
},
["Energy Cell Drained [NOT USED]"] = {
294223,
},
["Pisotón del crisol"] = {
294226,
294232,
294657,
},
["Portal Cosmetic"] = {
294229,
},
["Doti"] = {
294231,
},
["Revisar batería gastada"] = {
294233,
},
["Activar torre de seguridad"] = {
294235,
},
["Pintado de anaranjado"] = {
294248,
},
["Pintado de azul"] = {
294249,
406953,
},
["Pintado de verde"] = {
294250,
318198,
406954,
},
["Piezas robadas despojadas"] = {
294251,
},
["Crecimiento de árbol"] = {
294252,
},
["Cecina eléctrica"] = {
294253,
},
["Chispiedra cargada"] = {
294254,
},
["Protocolo Dorsacerado"] = {
294255,
294936,
294939,
294940,
294941,
294942,
294943,
294944,
295522,
},
["Balón de goma"] = {
294256,
294710,
294712,
295535,
295538,
},
["Fez voltejido"] = {
294257,
},
["Successful Remove Aura Visual [DNT]"] = {
294258,
294259,
294260,
294261,
296620,
},
["Exposición gélida"] = {
294265,
296570,
300549,
},
["[DNT] Working"] = {
294268,
294269,
294528,
},
["Pisotonazo"] = {
294271,
},
["Babosa marina limosa"] = {
294274,
},
["Nutria limosa"] = {
294275,
},
["Octópodo limoso"] = {
294276,
},
["Colmillo limoso"] = {
294277,
},
["Anguila limosa"] = {
294278,
},
["Cazasombras limoso"] = {
294279,
},
["Cangrejo ermitaño limoso"] = {
294280,
},
["Llevar cajón (gnomo)"] = {
294281,
},
["Salto con garras"] = {
294283,
294284,
294286,
},
["Jurado - Reacción"] = {
294285,
},
["[DNT] Suntouched"] = {
294287,
},
["Tormenta de garras"] = {
294288,
294289,
},
["Procesamiento de residuos"] = {
294290,
294291,
1213148,
1213149,
},
["Adquisición de vitalidad"] = {
294295,
},
["Especias secretas"] = {
294296,
295694,
298397,
313174,
},
["Reformando"] = {
294297,
},
["VFX Test"] = {
294299,
1244408,
1246507,
},
["Robar pantalones"] = {
294300,
},
["Paso oscuro"] = {
294302,
294303,
294304,
294353,
294541,
294993,
295002,
297100,
363976,
},
["Robar guantes"] = {
294306,
},
["Robar zapatos"] = {
294307,
},
["Armadura robada"] = {
294308,
},
["Generic Pet Trigger - 120s"] = {
294309,
},
["Battle Pet - Generic - Jump Charge"] = {
294310,
},
["Mero luminiscente"] = {
294314,
},
["Anguila luminiscente"] = {
294318,
},
["Medusa luminiscente"] = {
294319,
},
["Teletransporte a El reposo ancestral"] = {
294321,
},
["Enchants - Weapon - Gun - LIA"] = {
294322,
},
["Busca a Thisalee"] = {
294323,
},
["Megataladro"] = {
294324,
1215409,
1215410,
},
["Empujón petulante"] = {
294325,
},
["Esencia de vitalidad"] = {
294331,
},
["Arpón dentado"] = {
294338,
295188,
295189,
295241,
295295,
295405,
},
["Esencia de vigor"] = {
294340,
},
["Sumergir fragmentos"] = {
294348,
},
["Desechos volátiles"] = {
294349,
},
["Sumergir esquirlas"] = {
294350,
},
["Invocar ancestro jefe"] = {
294352,
294357,
294358,
294359,
},
["Restricción"] = {
294354,
370656,
395466,
395482,
1259245,
},
["Jury - Reaction - Interruption"] = {
294355,
},
["Sardinillas enlatadas"] = {
294360,
},
["Ola de sufrimiento"] = {
294362,
336262,
},
["Siguiendo el rastro"] = {
294364,
294382,
294452,
294457,
327514,
},
["Bocina ruidosa"] = {
294367,
294374,
},
["Melón"] = {
294368,
294370,
294379,
294419,
},
["Enchants - Weapon - Knife - Swords - LIA"] = {
294372,
},
["Llama espiritual"] = {
294375,
},
["Toxina de la viuda"] = {
294376,
},
["Talismán tauren ancestral"] = {
294378,
},
["Guiar a casa"] = {
294381,
},
["Parapente de la Alianza"] = {
294383,
},
["Parapente de la Horda"] = {
294384,
},
["Dejar que Thisalee se encargue"] = {
294385,
294386,
294390,
},
["Notas de investigación luminiscente"] = {
294387,
},
["[DNT] Ping Direhorn - Place Bribe"] = {
294388,
},
["Bomba de telaraña"] = {
294391,
294398,
294403,
439838,
439990,
439992,
449804,
451609,
451610,
454316,
1219640,
},
["Grix Cosmetic Roar"] = {
294392,
},
["Zak'aal Cosmetic Roar"] = {
294394,
},
["[DNT] Dummy Periodic Self Ping - Check for Grass"] = {
294395,
},
["Hidrófilo"] = {
294396,
},
["[DNT] Dummy Periodic"] = {
294397,
},
["Enchants - Weapon - Fist - LIA"] = {
294400,
},
["Tromba discordante"] = {
294401,
294402,
294405,
},
["Orbe de terminus"] = {
294410,
},
["Terraburón G99.99"] = {
294420,
302861,
},
["Enchants - Weapon - Axe - LIA"] = {
294421,
},
["Pienso ensanchador"] = {
294422,
298372,
},
["Ráfaga de pienso ensanchador"] = {
294423,
},
["Arrastrando a Irisangre"] = {
294425,
294474,
},
["Invocar huargen"] = {
294426,
301798,
},
["Kill Credit: Ma'haat Arm Open"] = {
294427,
},
["Enchants - Weapon - Mace - LIA"] = {
294428,
},
["Regrowing - Visual"] = {
294429,
},
["NPC Interact Aura"] = {
294433,
425841,
},
["Arrojar arpón"] = {
294434,
354032,
354039,
},
["Jury - Mumble Loop - Aura - Sound Only"] = {
294435,
},
["Burning Cosmetic"] = {
294436,
},
["Eructo ígneo"] = {
294438,
},
["El asesino sañoso"] = {
294440,
},
["Schleimphage 2 alimentado"] = {
294442,
},
["Schleimphage 3 alimentado"] = {
294443,
},
["Schleimphage 4 alimentado"] = {
294445,
},
["Judge - Gavel"] = {
294446,
},
["Aproximación de lobo"] = {
294450,
},
["Llamar arañas"] = {
294454,
294460,
},
["Amenaza detectada"] = {
294455,
294739,
294740,
401078,
},
["Redes con púas"] = {
294456,
},
["Desincronizar"] = {
294458,
294478,
362313,
},
["Adornar"] = {
294459,
294467,
},
["Está siendo arrastrado."] = {
294461,
},
["Deterioro de buceo"] = {
294462,
},
["Botín 1"] = {
294463,
},
["Botín 2"] = {
294464,
},
["Botín 3"] = {
294465,
},
["Botín 4"] = {
294466,
},
["Rupert parte"] = {
294476,
},
["Pensamiento desconectado"] = {
294477,
294483,
},
["Hoja de sierra equipada"] = {
294486,
294703,
},
["Objetivo disponible"] = {
294489,
294490,
344516,
},
["Arena en fase"] = {
294493,
},
["Fight Start - Sound Only"] = {
294494,
},
["Griterío"] = {
294497,
294498,
391572,
},
["Robo temporal"] = {
294499,
294500,
294502,
},
["Invocar a Brinquitos"] = {
294501,
},
["Corrupción estancada"] = {
294503,
294504,
},
["Llamas de la naturaleza"] = {
294509,
294581,
294583,
294866,
},
["Lanzar melones"] = {
294511,
},
["Invocar vendedor"] = {
294512,
},
["Cancel NRG-100 Auras"] = {
294513,
},
["Desgarro oscuro"] = {
294515,
299615,
473023,
473629,
473631,
},
["Pesadilla en erupción"] = {
294516,
},
["Rugido en fase"] = {
294517,
},
["[DNT] Chained"] = {
294520,
294521,
326527,
326529,
342630,
},
["Conjunto: Atuendo de luchador"] = {
294522,
294523,
},
["[DNT] Ball Visual"] = {
294524,
},
["Refuerzo de obsidiana"] = {
294525,
},
["Carga de celda de energía"] = {
294527,
},
["Caballo de la Alianza"] = {
294529,
296275,
},
["Maleficio espeluznante"] = {
294530,
},
["Nova explosiva de almas"] = {
294533,
},
["PvP Rune Rejuv Visual"] = {
294534,
},
["Esencia reforjada"] = {
294536,
},
["Aura de movimiento - Se cancela cuando el jugador se mueve"] = {
294538,
},
["Aura de movimiento - Se cancela cuando el jugador se DETIENE"] = {
294539,
},
["Lubricante \"inocuo\""] = {
294540,
},
["¡A perseguir!"] = {
294543,
},
["¡Fuerte!"] = {
294544,
},
["¡Frenesí!"] = {
294546,
375359,
},
["Comenzar recordatorios de movimiento"] = {
294547,
},
["Llamas de caldera"] = {
294549,
294557,
297854,
301299,
301876,
},
["Tormenta de llaves"] = {
294554,
294556,
294558,
294559,
},
["Mantener: Ebacuerno"] = {
294555,
},
["[DNT] Hatchling Daily Tracking Quest"] = {
294560,
},
["Vara de radiestesia"] = {
294562,
344590,
348708,
},
["Mejora mental"] = {
294565,
},
["PvP Rune Cooldown Reset Visual"] = {
294566,
},
["Presencia rejuvenecedora de Mylune"] = {
294567,
},
["Colmihierro del señor de las bestias"] = {
294568,
},
["Lobo de guerra del señor de las bestias"] = {
294569,
},
["Día uno"] = {
294570,
},
["Salpicadura consumidora"] = {
294573,
},
["Controlador de Sala de Portales"] = {
294574,
},
["Zancafallas"] = {
294575,
294596,
294612,
294614,
344157,
347617,
347618,
347619,
347620,
350397,
360808,
360810,
1256011,
1269641,
},
["Púas de Obleron"] = {
294578,
298363,
298379,
303842,
347944,
352102,
},
["Salto de Hati+"] = {
294580,
},
["Lamida cargada"] = {
294582,
},
["¡Recibiste el impacto!"] = {
294585,
},
["\"The Stuff Dreams Are Made Of\" Clean Up"] = {
294586,
},
["Púas de Obleron x2"] = {
294587,
},
["Púas de Obleron x3"] = {
294588,
},
["Boiling Cauldron Cosmetic - Zandalar"] = {
294589,
},
["Vientos de Obleron"] = {
294592,
298368,
298381,
303844,
347945,
358020,
},
["Vientos de Obleron x2"] = {
294593,
},
["Vientos de Obleron x3"] = {
294594,
},
["Dije de Obleron"] = {
294597,
298369,
298382,
303845,
347946,
},
["Fuego eléctrico"] = {
294599,
294613,
298355,
},
["Dije de Obleron x2"] = {
294600,
},
["Dije de Obleron x3"] = {
294601,
},
["Efimeria de Obleron"] = {
294602,
298371,
298384,
303847,
347947,
},
["Efimeria de Obleron x2"] = {
294603,
},
["Efimeria de Obleron x3"] = {
294604,
},
["[DNT] Hold Spear"] = {
294605,
},
["Alteración"] = {
294606,
},
["Charco de la muerte"] = {
294607,
294608,
294618,
294647,
295007,
298681,
308159,
},
["Veneno de Obleron"] = {
294609,
298365,
298380,
303843,
347948,
358015,
},
["Veneno de Obleron x2"] = {
294610,
},
["Veneno de Obleron x3"] = {
294611,
},
["Blood Cosmetic"] = {
294615,
327480,
},
["Altering - TEST SPELL"] = {
294616,
},
["Teletransporte desde Guarida de Neltharion (Gesta HoA)"] = {
294621,
295059,
},
["Poción de sanación costera de luchador"] = {
294622,
},
["Crear objeto consumible"] = {
294624,
},
["Poción de batalla de agilidad de luchador"] = {
294625,
},
["Poción de batalla de fuerza de luchador"] = {
294626,
},
["Poción de batalla de intelecto de luchador"] = {
294627,
},
["Invocar guardián - Avatar de masacre"] = {
294628,
},
["Invocar guardián - Avatar del guardia de sangre"] = {
294629,
},
["Invocar guardián - Avatar de olvido"] = {
294630,
},
["Avatar de masacre"] = {
294632,
},
["Avatar de olvido"] = {
294633,
},
["Avatar del guardia de sangre"] = {
294634,
},
["Phase: Guards Pre-Rescue"] = {
294635,
},
["Phase: Guards Post-Rescue"] = {
294636,
},
["Aplastamiento carmesí"] = {
294637,
},
["Cosmetic - Custom Spell 01 Loop Aura"] = {
294641,
},
["Descarga sanguínea"] = {
294643,
},
["Invocar carroñero dragachatarra"] = {
294644,
},
["Bruto preparado"] = {
294646,
},
["Garras temblorosas"] = {
294652,
},
["Cosechador aracnoide - Provocación"] = {
294654,
},
["[DNT] Completion Conversation"] = {
294656,
},
["Araña electrocutada"] = {
294661,
},
["Electrocución arácnida"] = {
294664,
294679,
},
["Mención de los Desterrados Arakkoa"] = {
294666,
},
["Azerita endurecida"] = {
294668,
294685,
294687,
294688,
294689,
295883,
298082,
298083,
},
["Mención de la Orden de los despertados"] = {
294671,
},
["Domar a Hati"] = {
294672,
},
["Mención de la Sociedad de preservación de Bonvapor"] = {
294675,
},
["Mención de los Acechadores de sable"] = {
294678,
},
["Mención de los Orcos Lobo Gélido"] = {
294680,
},
["Boiling Cauldron Cosmetic - Kul Tiras"] = {
294682,
},
["Crecimiento radiante"] = {
294683,
},
["Cosmetic - Cauldron Fixed - Kul Tiras"] = {
294684,
},
["Game Object Force Cast"] = {
294690,
},
["Invocación de Goldrinn"] = {
294691,
},
["Limpiar calcetín de múrloc"] = {
294692,
},
["Santuario de Gonk"] = {
294694,
},
["Bendición de la errante"] = {
294695,
},
["Santuario de Akunda"] = {
294696,
},
["Santuario de Bwonsamdi"] = {
294697,
},
["Santuario de Kimbul"] = {
294698,
},
["Santuario de Krag'wa"] = {
294699,
},
["Santuario de Pa'ku"] = {
294700,
},
["Mención del Consejo de Exarcas"] = {
294702,
},
["Mención de los Riecráneos"] = {
294704,
},
["Mención de la Defensa Sha'tari"] = {
294705,
},
["Égida vital"] = {
294706,
},
["Explosión crepuscular"] = {
294707,
295667,
295738,
295895,
295896,
300657,
300681,
302386,
},
["Caracola fascinante"] = {
294708,
},
["8.2 Junkyard Dungeon - Damaged Bot Comsetics"] = {
294713,
},
["Pez flatulento"] = {
294714,
295297,
},
["Marca tóxica"] = {
294715,
295285,
302589,
},
["Nido"] = {
294716,
366625,
367446,
},
["Flatulencia"] = {
294717,
1230575,
},
["Infundir Corazón de Azeroth"] = {
294718,
300948,
},
["Enigma embotellado"] = {
294719,
294720,
356916,
356917,
},
["Puede usar caparazón de tortuga"] = {
294721,
},
["Arma pequeña reluciente"] = {
294722,
},
["Moneda falsa"] = {
294723,
},
["[DNT] Empowering"] = {
294725,
315648,
315658,
315732,
374283,
},
["Marcas quiméricas"] = {
294726,
294733,
294734,
294735,
},
["Interactuar (Invocar vehículo Mano de Navarrogg)"] = {
294727,
},
["Conversión de los dignos"] = {
294728,
},
["Mano de Navarrogg"] = {
294729,
},
["Ride Vehicle - Hand of Navarrogg"] = {
294730,
},
["Cola para la Batalla de Stromgarde heroica"] = {
294731,
300241,
},
["Roca particularmente densa"] = {
294732,
},
["Energía de la batería"] = {
294744,
},
["Golpe paralizante"] = {
294745,
},
["Maw - Override Spell Power by AP"] = {
294747,
297099,
},
["Botas de placas de Combatiente infame"] = {
294748,
294749,
294750,
},
["Guanteletes de placas de Combatiente infame"] = {
294751,
294752,
294753,
},
["Grebas de placas de Combatiente infame"] = {
294754,
294755,
294756,
},
["Escudo de Combatiente infame"] = {
294757,
294758,
294759,
},
["Guardarrenes de placas de Combatiente infame"] = {
294760,
294761,
294762,
},
["Guardabrazos de placas de Combatiente infame"] = {
294763,
294764,
294765,
},
["Alfanje de Combatiente infame"] = {
294766,
294767,
294768,
},
["Azotacubiertas de Combatiente infame"] = {
294769,
294770,
294771,
},
["Hoja de hechizo de Combatiente infame"] = {
294772,
294773,
294774,
},
["Faca de Combatiente infame"] = {
294775,
294776,
294777,
},
["Arma de asta de Combatiente infame"] = {
294778,
294779,
294780,
},
["Cetro de hechicería de Combatiente infame"] = {
294781,
294782,
294783,
},
["Descombobulador de Combatiente infame"] = {
294784,
294785,
294786,
},
["Destructor de aceromenta de Combatiente infame"] = {
294787,
294788,
294789,
},
["Vasija grabada de Combatiente infame"] = {
294790,
294791,
294792,
},
["Bastón intuitivo de Combatiente infame"] = {
294793,
294794,
294795,
},
["Botines de cuero de Combatiente infame"] = {
294796,
294797,
294798,
},
["Guanteletes de cuero de Combatiente infame"] = {
294799,
294800,
294801,
},
["Leotardos de cuero de Combatiente infame"] = {
294802,
294803,
294804,
},
["Guardarrenes de cuero de Combatiente infame"] = {
294805,
294806,
294807,
},
["Guardabrazos de cuero de Combatiente infame"] = {
294808,
294809,
294810,
},
["Botines de malla de Combatiente infame"] = {
294811,
294812,
294813,
},
["Guanteletes de malla de Combatiente infame"] = {
294814,
294815,
294816,
},
["Leotardos de malla de Combatiente infame"] = {
294817,
294818,
294819,
},
["Guardarrenes de malla de Combatiente infame"] = {
294820,
294821,
294822,
},
["Guardabrazos de malla de Combatiente infame"] = {
294823,
294824,
294825,
},
["Arco de Combatiente infame"] = {
294826,
294827,
294828,
},
["Capa de satén de Combatiente infame"] = {
294829,
294830,
294831,
},
["Botas de satén de Combatiente infame"] = {
294832,
294833,
294834,
},
["Mitones de satén de Combatiente infame"] = {
294835,
294836,
294837,
},
["Pantalones de satén de Combatiente infame"] = {
294838,
294839,
294840,
},
["Cinturón de satén de Combatiente infame"] = {
294841,
294842,
294843,
},
["Brazales de satén de Combatiente infame"] = {
294844,
294845,
294846,
},
["Shadowy Ghost Visual State, Blue"] = {
294848,
},
["Caparazón terráneo"] = {
294849,
403681,
},
["Planta discreta"] = {
294850,
},
["Aliados convocados"] = {
294851,
},
["Silenciador"] = {
294852,
},
["Activar planta"] = {
294853,
},
["Explosión de florecimiento"] = {
294855,
294860,
},
["Maestro de la caligrafía - Círculo"] = {
294857,
},
["Maestro de la caligrafía - Cuadrado"] = {
294858,
},
["Maestro de la caligrafía - Triángulo"] = {
294859,
},
["Kill Credit: Keep feeding!"] = {
294861,
},
["Fuente de petróleo"] = {
294863,
340274,
340275,
340277,
340278,
396451,
},
["Babosa de una onza"] = {
294864,
},
["Poción despiadada"] = {
294872,
},
["[DNT] Summon Hatchling"] = {
294873,
317621,
},
["Lumber Mill Area Aura"] = {
294874,
},
["Tussel Tonks Arena Intro Conversation"] = {
294877,
301347,
306587,
},
["[DNT] Ping Direhorn: North"] = {
294878,
},
["Reset Last Aura Variable"] = {
294879,
},
["[DNT] Ping Direhorn: Central"] = {
294880,
},
["[DNT] Ping Direhorn: South"] = {
294881,
},
["[DNT] Digging"] = {
294883,
294885,
374521,
398733,
441900,
1304194,
},
["Girochatarra"] = {
294884,
294890,
300159,
300160,
},
["Cuerno de múrloc ruidoso e irritante"] = {
294886,
},
["Pañuelo del Glotón"] = {
294887,
294888,
294889,
294891,
},
["Chispas de falla"] = {
294892,
294894,
294896,
300156,
},
["Lanzafuerza"] = {
294897,
},
["Contribuir piezas de repuesto (25) - Plataforma de excavación 2"] = {
294898,
},
["Contribuir celda de energía (1) - Plataforma de excavación 2"] = {
294899,
},
["Ventana de construcción: Plataforma de excavación 2"] = {
294900,
},
["Espadas dentadas"] = {
294901,
1246225,
},
["Activar seto"] = {
294905,
},
["Esfera de supresión"] = {
294906,
294907,
294908,
294909,
294910,
294912,
294919,
294920,
294922,
298292,
298418,
298419,
298420,
300012,
300013,
},
["[DNT] Interact Aura"] = {
294921,
},
["Hati"] = {
294923,
},
["Enchants - Weapon - Glaive - LIA"] = {
294924,
},
["Ánima de muerte"] = {
294926,
294945,
294946,
295306,
295307,
300002,
300003,
},
["Disparo pesado"] = {
294927,
},
["Dentellada ardiente"] = {
294929,
294961,
},
["Perla de maná inestable"] = {
294930,
294935,
294965,
294979,
295003,
295004,
},
["Atemorizado"] = {
294931,
294933,
1246711,
1271282,
1271286,
},
["Kvaldir"] = {
294937,
294973,
},
["[DNT] Ping Direhorn: Flower Nearby"] = {
294938,
},
["TEST - Altering (DNT)"] = {
294948,
},
["Soltar celda de energía"] = {
294950,
294952,
},
["Aggro Radius Aura"] = {
294953,
},
["Sin pares"] = {
294955,
},
["Conectar cable gamma"] = {
294958,
},
["Tirando de cable gamma"] = {
294959,
},
["Ánima de vida"] = {
294964,
294966,
294969,
294970,
294972,
300004,
300005,
302847,
},
["Pila olorosa de viscosidad"] = {
294967,
},
["Enchants - Weapon - Polearm - LIA"] = {
294968,
},
["[DNT] Validated Event Send"] = {
294971,
295096,
302818,
321027,
321030,
},
["Bloqueador en huida"] = {
294975,
},
["Baba cercana"] = {
294976,
},
["Toma mis cosas"] = {
294978,
},
["Soltar celda de energía agotada"] = {
294981,
294983,
},
["Dispositivo de propulsión sumergible"] = {
294985,
},
["Mermelada de medusa"] = {
294986,
294994,
},
["Soltar piezas de repuesto"] = {
294987,
294988,
},
["Latón"] = {
294989,
459533,
},
["Enchants - Weapon - Staff  - LIA"] = {
294992,
},
["El Crisol"] = {
294996,
},
["Fin del Crisol"] = {
294997,
},
["Comer carne"] = {
294998,
},
["Cuchilla sangrienta"] = {
295008,
295009,
},
["Anims: Fly -> Swim"] = {
295010,
},
["Picar carne"] = {
295013,
},
["Disfraz de cabeza de metal"] = {
295014,
},
["Fragmento de enfoque de ápices"] = {
295017,
},
["Sales aromáticas"] = {
295018,
},
["Sobrecarga de azerita"] = {
295019,
299990,
},
["Quemarbustos 9000"] = {
295028,
295030,
},
["Naga"] = {
295031,
},
["Pulverizador de diésel"] = {
295032,
295034,
295035,
},
["Agazapado de herrero"] = {
295033,
},
["[DNT] Pilot Boat"] = {
295036,
},
["Estandarte de los Filo Ardiente"] = {
295037,
},
["Invocar pataveloz energizado"] = {
295039,
},
["Siguiente piso"] = {
295040,
305481,
305494,
305626,
321251,
321274,
321673,
321678,
323473,
326313,
326322,
326360,
326362,
326367,
326368,
326369,
326370,
326371,
326372,
326373,
326374,
326412,
326413,
326420,
326421,
326422,
326423,
326424,
326425,
326427,
326428,
326650,
326651,
327128,
327129,
327632,
327633,
327634,
327635,
327636,
327637,
327638,
327639,
327640,
327641,
327642,
327643,
327644,
327645,
327665,
327666,
327667,
327668,
327669,
327670,
327671,
327672,
327678,
327679,
327681,
327682,
327684,
327685,
327686,
327687,
327688,
327689,
327690,
327691,
329186,
329188,
329190,
329191,
329194,
329195,
329196,
329198,
329199,
331222,
333006,
333007,
333008,
341213,
341231,
341234,
341703,
341704,
341705,
341706,
341707,
341708,
342673,
344019,
344020,
344237,
344238,
344250,
344251,
344252,
344253,
344254,
344255,
344258,
344259,
344260,
344261,
344262,
344263,
344264,
344265,
344268,
344269,
344270,
344271,
344272,
344273,
344274,
344275,
344276,
344277,
344278,
344279,
344280,
344281,
344282,
344283,
344284,
344285,
344286,
344287,
344288,
344289,
344290,
344291,
344293,
344294,
344295,
344296,
344297,
344298,
344299,
344300,
344367,
344368,
344369,
344370,
344371,
344372,
344373,
344374,
344605,
344728,
344842,
348341,
348342,
348343,
348344,
348345,
348346,
348347,
348348,
348690,
348951,
348952,
350338,
352019,
352021,
352022,
352023,
352025,
352026,
352028,
352029,
352030,
352031,
352032,
352034,
352035,
352036,
352038,
352039,
352040,
352041,
352042,
352043,
352044,
352045,
352046,
352048,
357742,
359580,
359630,
359631,
359632,
359633,
359634,
359635,
361867,
361870,
361871,
361872,
361874,
361875,
361876,
361877,
362232,
362236,
362237,
362238,
362239,
362240,
362241,
362242,
362243,
362244,
362245,
362246,
362247,
362248,
362249,
362250,
362251,
362252,
362253,
362254,
362255,
362256,
362257,
362258,
363788,
367372,
},
["Reparar faro de transporte"] = {
295041,
},
["Recipiente contaminado de vileza"] = {
295042,
},
["Arma 2"] = {
295043,
},
["Invocar Océano hipercomprimido"] = {
295044,
296238,
424067,
424071,
},
["Océano hipercomprimido"] = {
295045,
},
["Toque de la eternidad"] = {
295046,
295047,
295048,
295098,
295119,
295129,
295308,
298412,
298414,
298415,
298416,
299984,
299988,
},
["Sanar herida"] = {
295052,
296708,
302868,
391310,
},
["En las profundidades del núcleo - Crédito de llegada a Infralar"] = {
295060,
295061,
},
["Dados encantados"] = {
295062,
},
["Cerebro galáctico"] = {
295064,
},
["Acumulación de energía periódica"] = {
295065,
299956,
306936,
319661,
322803,
},
["Phantasma descomunal"] = {
295067,
},
["Abundancia de phantasma"] = {
295068,
},
["Phantasma aumentado"] = {
295070,
},
["Phantasma considerable"] = {
295071,
},
["Faltriquera de phantasma"] = {
295072,
},
["Bolsa de phantasma"] = {
295073,
},
["Smash Pillar (DNT)"] = {
295074,
},
["Tesla Coil Visuals"] = {
295075,
},
["Nube de phantasma"] = {
295080,
295081,
295083,
295085,
295095,
},
["Poción de visión sombría"] = {
295084,
},
["Detención máxima"] = {
295086,
295089,
295100,
},
["[DNT] Ping Direhorn"] = {
295088,
295617,
},
["Vapuleo de columna"] = {
295090,
},
["[DNT] Ping Direhorn: Thrash Spine"] = {
295091,
},
["Mente nublada"] = {
295092,
},
["Poen"] = {
295097,
},
["Oscuridad perforada"] = {
295099,
},
["Mención de los Rebanacabezas de Vol'jin"] = {
295101,
},
["Mención de la Mano del Profeta"] = {
295102,
},
["Tirada lenta"] = {
295109,
295150,
},
["Esquivo maestro"] = {
295110,
},
["[DNT] Flower"] = {
295111,
},
["Premios relucientes"] = {
295112,
},
["Sable reluciente"] = {
295113,
},
["Fragmento de sangrevida"] = {
295114,
309562,
},
["Sacudida de sacudidor - Adición grande"] = {
295115,
},
["Invocar Gusano grande"] = {
295116,
},
["Teletransporte a Búnker de Orgrimmar"] = {
295121,
295122,
295300,
},
["Mrrl está cerca"] = {
295124,
},
["Invocar a Mrrl"] = {
295125,
},
["Contracción y resurgimiento (5 segundos)"] = {
295126,
},
["Temple de acero"] = {
295127,
},
["Neutralizar amenaza"] = {
295128,
295130,
},
["Vitalidad dragada"] = {
295131,
295134,
},
["Estela asoladora"] = {
295133,
295141,
},
["[DNT] Fire Bow at Target"] = {
295135,
},
["Tromba abrumadora"] = {
295138,
295144,
295159,
296551,
298122,
298484,
},
["Efigie de obsidiana"] = {
295139,
},
["Estado de corrupción"] = {
295140,
},
["Pulsera escudo"] = {
295145,
},
["Enchant Golem Ritual Buff (DNT)"] = {
295146,
},
["Armadura reflectante"] = {
295147,
},
["Reparar relé de transporte"] = {
295148,
},
["Más allá de la muerte"] = {
295149,
},
["Comerciante asistido"] = {
295152,
},
["Escupitajo de petróleo"] = {
295153,
295172,
},
["Zancos"] = {
295154,
295167,
295221,
},
["Resonancia de veta del mundo"] = {
295160,
295186,
295206,
295208,
295209,
295210,
298606,
298607,
298609,
298611,
298628,
299334,
313310,
},
["Choque penetrante"] = {
295161,
},
["Reino del Miedo"] = {
295173,
},
["Yugo del Vacío"] = {
295174,
418262,
1234560,
1242623,
1253234,
1253238,
},
["Vinculación maliciosa"] = {
295175,
295178,
},
["Contragolpe del Vacío"] = {
295176,
432805,
},
["Quitando arpón"] = {
295180,
},
["Encender petróleo"] = {
295181,
},
["Hackeo de relé nulificador"] = {
295184,
},
["Arnés de faucerrata"] = {
295185,
295187,
295190,
342780,
},
["Ventana de construcción: Torreta de llamas 2"] = {
295191,
},
["Ventana de construcción: Torreta de llamas 3"] = {
295192,
},
["Pacto eterno"] = {
295193,
295198,
295199,
295245,
295608,
295638,
},
["Ventana de construcción: Torreta de llamas 4"] = {
295194,
},
["Ventana de construcción: Torreta de llamas 5"] = {
295195,
},
["Ventana de construcción: Torreta de llamas 6"] = {
295196,
},
["Ventana de construcción: Torreta de llamas 7"] = {
295197,
},
["Contribute Currency (100) - Flame Turret 2"] = {
295200,
},
["Contribute Currency (100) - Flame Turret 3"] = {
295201,
},
["Contribute Currency (100) - Flame Turret 4"] = {
295202,
},
["Contribute Currency (100) - Flame Turret 5"] = {
295203,
},
["Contribute Currency (100) - Flame Turret 6 [DNT]"] = {
295204,
},
["Contribute Currency (100) - Flame Turret 7 [DNT]"] = {
295205,
},
["Relé de transporte nulificador"] = {
295207,
},
["Terror de múrlocs"] = {
295218,
},
["Atravesar barrera"] = {
295224,
295237,
},
["_JKL - Aura Stacking Test"] = {
295227,
},
["Spider Tank Tesla Coil Visuals"] = {
295230,
},
["_JKL - Aura Stacking Test - Summon"] = {
295232,
},
["_JKL - Aura Stacking Test - Button"] = {
295233,
},
["Herida incapacitante"] = {
295242,
},
["Soy una caracola"] = {
295247,
},
["Reino de los Delirios"] = {
295249,
},
["Esencia de Iris de enfoque"] = {
295253,
298618,
298620,
298621,
298623,
},
["Marea ahogante"] = {
295254,
295257,
295279,
295280,
},
["[DNT] Training"] = {
295255,
295256,
342539,
342542,
382105,
382107,
},
["Rayo de azerita concentrado"] = {
295258,
295261,
295262,
295263,
295264,
295272,
295273,
299336,
299338,
299564,
},
["Bestiabot desactivada"] = {
295259,
},
["Activar bestiabot"] = {
295265,
295266,
298600,
},
["Líquido amniótico"] = {
295274,
},
["[DNT] Ping Direhorn: Accept"] = {
295275,
},
["Erupción amniótica"] = {
295276,
298459,
},
["Favor de Torcali"] = {
295286,
},
["Manifestación inmunda"] = {
295287,
},
["Refribarril de Pernoxidado"] = {
295288,
},
["Granada de chatarra"] = {
295290,
295294,
295302,
298094,
298095,
299109,
299525,
299534,
},
["Botín de caracola"] = {
295292,
},
["¡Electrocución!"] = {
295303,
366684,
391261,
1216805,
},
["Cancelar película"] = {
295314,
449532,
453781,
1214020,
1217776,
1310045,
},
["Tesla Coil Beam Cosmetic (C to A)"] = {
295316,
295326,
},
["Llama del Vacío"] = {
295318,
},
["Ascendiendo"] = {
295319,
468245,
468248,
},
["Tesla Coil Beam Cosmetic (A to B)"] = {
295321,
},
["Kill Credit: Brinestone Shards collected"] = {
295322,
},
["Mente devastada"] = {
295327,
308340,
344662,
344663,
344664,
391090,
391092,
},
["[DNT] Ascension"] = {
295329,
},
["Teletransporte a las Cámaras Escarlata"] = {
295330,
449426,
},
["Book and Pen Visual"] = {
295331,
},
["Reverberación aplastante"] = {
295332,
300817,
304829,
},
["Oscuridad del más allá"] = {
295335,
298192,
},
["Small Tesla Coil Cosmetic Zap"] = {
295340,
},
["Invocar guardián - Recopilación de sangre"] = {
295344,
},
["Mantener invocación de guardián - Recopilación de sangre"] = {
295345,
},
["Petróleo ardiente"] = {
295347,
},
["Helada rebosante"] = {
295348,
295415,
},
["Moliendo"] = {
295356,
},
["Cancel All Phases (Encounter Reset)"] = {
295361,
},
["Pack de energía de bestiabot"] = {
295362,
},
["Llama concentrada"] = {
295368,
295373,
295374,
295375,
295376,
295377,
295378,
295379,
295380,
295384,
299349,
299353,
302564,
},
["Garrascarcha acorazado"] = {
295386,
},
["Destrero sangrario"] = {
295387,
},
["[DNT] Ritual Participation"] = {
295388,
295406,
296717,
},
["[DNT] Credit - Ritual of Ascension"] = {
295389,
},
["Lanza del olvido"] = {
295391,
295392,
295393,
295394,
295395,
},
["Brush With Death - Scene Complete/Canceled (DNT)"] = {
295400,
},
["Brocheta de unagi"] = {
295402,
303788,
},
["Impacto de escudo de tierra"] = {
295407,
},
["Don insidioso"] = {
295408,
295501,
295504,
295505,
295508,
295513,
297572,
},
["Resguardo del marinero"] = {
295411,
295423,
296456,
},
["Veneno rebosante"] = {
295417,
295421,
},
["Teletransporte: Gol Koval"] = {
295424,
},
["Aparición entintada"] = {
295426,
295448,
295581,
295591,
296249,
296298,
296318,
296319,
296332,
296333,
296343,
296345,
296346,
296347,
296349,
296358,
296359,
296361,
296362,
296363,
296364,
296366,
296367,
296368,
296369,
296373,
296860,
},
["Vigor efímero"] = {
295430,
295431,
},
["Detector de tuercabot"] = {
295434,
},
["Recuperando arpón"] = {
295435,
},
["Atadura mental"] = {
295444,
295480,
295495,
295498,
295537,
295539,
295550,
295642,
},
["Dolor fantasma"] = {
295446,
295450,
295527,
296154,
467941,
468019,
},
["Conjunto: Armadura del sendero amarantino"] = {
295447,
},
["Forma de manada"] = {
295449,
},
["Miju - Blood Bolt Cosmetic - Rune 01 (DNT)"] = {
295451,
},
["Miju - Blood Bolt Cosmetic - Rune 02 (DNT)"] = {
295452,
},
["Miju - Blood Bolt Cosmetic - Rune 03 (DNT)"] = {
295453,
},
["Miju - Blood Bolt Cosmetic - Rune 04 (DNT)"] = {
295454,
},
["PNJs bondadosos parte 2"] = {
295455,
},
["Contribuir celda de energía (1) - Dispositivo de reclamación"] = {
295456,
},
["Autodaño de 25%"] = {
295457,
},
["A Test of Quills - Rune 02 Active Cosmetic (DNT)"] = {
295460,
},
["A Test of Quills - Rune 03 Active Cosmetic (DNT)"] = {
295461,
},
["A Test of Quills - Rune 04 Active Cosmetic (DNT)"] = {
295462,
},
["[DNT] Ping Direhorn: Milestone Complete"] = {
295463,
},
["Conjunto: Malla de anillas de la cacería atemporal"] = {
295464,
},
["[DNT] Grant Rep + Flag Tracking Quest"] = {
295466,
},
["Tarragrue Cosmetic"] = {
295467,
},
["Cancel Golem Ritual Aura (DNT)"] = {
295468,
},
["Rey de la montaña"] = {
295470,
},
["Conjunto: Equipo de batalla onírico inquieto"] = {
295471,
},
["Escala de modificación 40%"] = {
295472,
},
["Escala de modificación 30%"] = {
295473,
295565,
465575,
},
["A Test of Quills - Kill Credit Aura - Rune Cosmetics (DNT)"] = {
295474,
295476,
},
["Escala de modificación 35%"] = {
295475,
295564,
},
["[DNT] Juvenile Growth Bar"] = {
295477,
},
["Borrar tiempo de reutilización de Piedra de hogar"] = {
295478,
},
["A Test of Quills - Boss Kill Credit"] = {
295481,
},
["Golem Destroyed (DNT)"] = {
295483,
},
["A Test of Quills - Spawn Avatar of the Bloodguard (DNT)"] = {
295485,
},
["A Test of Quills - Spawn Avatar of Oblivion (DNT)"] = {
295489,
},
["A Test of Quills - Spawn Avatar of Bloodshed (DNT)"] = {
295490,
},
["A Test of Quills - Spawn Avatar of Sacrifice (DNT)"] = {
295491,
},
["Summon Avatar - Bloodguard (DNT)"] = {
295494,
},
["Golem Turns Evil (DNT)"] = {
295502,
},
["Sanar a Mak"] = {
295514,
},
["Relearn Engineering Quests - Tool of the Trade (DNT)"] = {
295515,
},
["Relearn Inscription Quests - Tool of the Trade (DNT)"] = {
295516,
},
["Subiendo la torre"] = {
295518,
305167,
320688,
320967,
},
["Limpieza de Hati"] = {
295523,
},
["Lengua de fuego"] = {
295541,
295543,
},
["Bumba"] = {
295549,
},
["Excavaciones del pasado - Zooey Tintengranaje - Colocar libro"] = {
295551,
},
["Llevar a casa"] = {
295555,
},
["Semental espiritual"] = {
295556,
},
["Escala de modificación 10%"] = {
295563,
},
["Escala de modificación -20%"] = {
295566,
},
["Escala de modificación -10%"] = {
295567,
},
["Zona segura"] = {
295569,
353117,
370481,
370482,
},
["Habilidades de espada y escudo"] = {
295572,
},
["Estigma de escarcha"] = {
295576,
295577,
},
["Huevos electrificados"] = {
295578,
295585,
},
["Stage 2 Area Trigger End [DNT]"] = {
295588,
},
["Conjunto: Atavío de espíritu sosegado"] = {
295589,
},
["Stage 2 Area Trigger End Cancel [DNT]"] = {
295590,
},
["[DNT] Facing Straight"] = {
295592,
},
["[DNT] Facing Right"] = {
295593,
},
["[DNT] Facing Rear"] = {
295594,
},
["[DNT] Facing Left"] = {
295595,
},
["Mototender Egg Zap"] = {
295596,
},
["[DNT] Solar Beam at Beacon"] = {
295599,
},
["Begin Tutorial (DNT)"] = {
295600,
},
["Saetas tronaescarcha"] = {
295601,
},
["[DNT] Ping Statues"] = {
295603,
},
["Obliterate"] = {
295604,
},
["Scene Witnessed"] = {
295605,
295911,
296286,
},
["Saeta de escarcha"] = {
295606,
295621,
295702,
295704,
295718,
303401,
},
["Saeta tóxica"] = {
295607,
295622,
295703,
295705,
295719,
303369,
304828,
1215660,
},
["Vaina de hondocoral"] = {
295610,
},
["Gas de hondocoral"] = {
295612,
},
["Flor de hondocoral"] = {
295614,
},
["Saeta tronaescarcha"] = {
295616,
295619,
295731,
},
["Viento furioso"] = {
295623,
420259,
466440,
466442,
466443,
469302,
},
["Ira de los sangraleta"] = {
295625,
296415,
},
["Cofre de Fauces"] = {
295627,
295628,
295629,
295630,
},
["Debug Chests"] = {
295631,
},
["Equipar escudo"] = {
295646,
390587,
426047,
},
["Periódico - Actualizar auras de zona al cambiar de nivel"] = {
295648,
},
["Equipar cinturón"] = {
295649,
},
["Cancelar acumulaciones de ira"] = {
295650,
295651,
},
["Incremento"] = {
295652,
365981,
},
["Choose Sword or Staff (DNT)"] = {
295653,
},
["Aura de piedad"] = {
295654,
295655,
},
["Recibir maza"] = {
295656,
},
["Recibir bastón mágico"] = {
295657,
295659,
},
["Regresar al área"] = {
295660,
},
["Equipar tabardo"] = {
295661,
},
["Equipar guantes"] = {
295662,
},
["Activador de creación de área de potenciación de runa de celeridad"] = {
295663,
},
["Elige 3 armas"] = {
295665,
},
["Visión ardiente de N'Zoth"] = {
295666,
300261,
305075,
},
["Drenando alma"] = {
295672,
300312,
307589,
},
["Recibir bastón arcano demorado"] = {
295673,
},
["Recibir bastón arcano"] = {
295674,
},
["Crear botín"] = {
295683,
302978,
},
["Recibir rifle demorado"] = {
295684,
},
["Recibir rifle"] = {
295685,
},
["Recibir varita demorado"] = {
295686,
},
["Recibir varita"] = {
295687,
},
["Habilidades de apoyo"] = {
295688,
},
["Recibir hacha demorado"] = {
295691,
},
["Recibir hacha"] = {
295692,
},
["Shadowy Ghost Visual (Red)"] = {
295713,
},
["Acero remachado"] = {
295716,
},
["Restringir viaje por portales"] = {
295721,
},
["Señal de fe"] = {
295722,
},
["Forja desbloqueada"] = {
295726,
297321,
},
["Pesca de Océano comprimido"] = {
295727,
},
["Forja del Corazón"] = {
295728,
305161,
305229,
305230,
305231,
305232,
305233,
316858,
},
["Llevando cofre"] = {
295730,
296158,
310856,
326780,
326784,
},
["Ídolo dorado"] = {
295732,
},
["Quitando lanza"] = {
295734,
295735,
404144,
},
["Cambiar estilo de pelea"] = {
295739,
},
["Cambio de rol"] = {
295740,
},
["Barrera nulificadora potenciada"] = {
295746,
300015,
300016,
},
["Dínamo agotado"] = {
295747,
295748,
295844,
295845,
295846,
296000,
},
["Barrera nulificadora"] = {
295749,
295750,
295842,
296061,
300018,
300020,
},
["Rabia del arrecife"] = {
295752,
},
["Misión de seguimiento de cierre diario"] = {
295753,
},
["Llama del purificador"] = {
295754,
295755,
300707,
316599,
},
["Motor de progreso incesante"] = {
295756,
295783,
295785,
295787,
295788,
295828,
295898,
295899,
295900,
295901,
295927,
299359,
299360,
299361,
299364,
},
["Flag Quest Complete: Jewel of the Tides (H) (55578) (DNT)"] = {
295757,
},
["Flag Quest Complete: Cracking the Surface (H) (55579) (DNT)"] = {
295758,
},
["Flag Quest Complete: High Prospect (H) (55580) (DNT)"] = {
295759,
},
["Flag Quest Complete: Sun-Speckled Dunes (A) (55581) (DNT)"] = {
295760,
},
["Flag Quest Complete: Not All That Glitters (A) (55582) (DNT)"] = {
295761,
},
["Motor de celeridad"] = {
295762,
},
["Flag Quest Complete: Out With the Old (A) (55583) (DNT)"] = {
295763,
},
["Motor de golpe crítico"] = {
295764,
},
["Flag Quest Block: Shrine of Storms Block (A) (DNT)"] = {
295765,
},
["Motor de maestría"] = {
295767,
},
["Flag Quest Block: Shrine of the Eventide Block (A) (DNT)"] = {
295768,
},
["Flag Quest Block: Shrine of the Sea Block (A) (DNT)"] = {
295770,
},
["Flag Quest Block: Shrine of the Dawning Block (H) (DNT)"] = {
295771,
},
["Flag Quest Block: Shrine of the Sands Block (H) (DNT)"] = {
295772,
},
["Flag Quest Block: Shrine of Nature Block (H) (DNT)"] = {
295774,
},
["Lanza acuática"] = {
295779,
295799,
295808,
},
["Iniciar evento de duelo"] = {
295780,
},
["Kyrian Prisoner - Visibility and Conversation"] = {
295782,
305478,
},
["Post TRC Conversation"] = {
295784,
},
["[DNT] Beam Tracker"] = {
295789,
},
["[DNT] Beam Tracker Cancel"] = {
295790,
},
["Inversión"] = {
295791,
304872,
394584,
396011,
1296195,
},
["Alliance Introduction (DNT)"] = {
295792,
},
["Arrojar carnada"] = {
295793,
},
["Sangre venenosa"] = {
295796,
},
["[DNT] Beacon Participation"] = {
295797,
295798,
},
["Frozen Blood Energize"] = {
295800,
},
["Preocultar interfaz"] = {
295801,
},
["[DNT] Credit - Beacon 01"] = {
295802,
},
["Frozen Blood Power Burn"] = {
295803,
},
["Energización de Sangre venenosa"] = {
295804,
},
["Quemadura de poder de Sangre venenosa"] = {
295805,
},
["Cancelled Cutscene, Trigger Everything"] = {
295806,
},
["Charco de nimbo"] = {
295809,
},
["Corroded Coilbearer Visual"] = {
295813,
},
["Dispersión psicótica"] = {
295814,
295815,
295817,
295819,
295821,
295829,
295831,
295908,
295909,
301068,
301106,
301112,
301113,
},
["Relámpago electrizante"] = {
295818,
396313,
},
["Corroded Coilbot Visual"] = {
295820,
},
["Pulso conductor"] = {
295822,
},
["Post Intro Conversation"] = {
295824,
},
["Corriente de arco"] = {
295825,
298413,
298421,
303440,
303441,
305048,
305857,
307167,
307224,
448249,
456027,
},
["Cambio de fase: control de la Alianza"] = {
295830,
},
["Cambio de fase: control de la Horda"] = {
295832,
},
["Brasero de luz"] = {
295833,
338707,
338709,
339327,
1302887,
},
["Fuerza vital condensada"] = {
295834,
295836,
295837,
295838,
295839,
295892,
299312,
299313,
299314,
299315,
299354,
299357,
302352,
},
["Púa de azerita"] = {
295835,
295856,
302555,
},
["Guardián de Azeroth"] = {
295840,
295841,
295843,
295855,
299355,
299358,
300091,
300566,
302335,
302337,
303347,
303349,
},
["Post Grizzek Conversation"] = {
295847,
},
["[DNT] Credit - Beacon 02"] = {
295848,
},
["[DNT] Credit - Beacon"] = {
295849,
},
["Post Iggy Conversation"] = {
295853,
},
["Vórtice de almas"] = {
295857,
},
["Caparazón decolorado"] = {
295858,
305066,
},
["Velocidad de demoledor"] = {
295859,
},
["Ghost Chains (DNT)"] = {
295864,
},
["Armas de demoledor"] = {
295865,
304865,
},
["Explosivo de azerita"] = {
295867,
295869,
295870,
},
["Prueba de plumas - Interacciones actualizadas"] = {
295868,
},
["Escoltar guardia"] = {
295876,
},
["Summon Bag of Cloth (DNT)"] = {
295880,
},
["Pasivo de automuñeco de necrófago resucitado"] = {
295881,
},
["Tótem de ocultamiento"] = {
295885,
},
["Kyrian Escort - Visibility and Conversation"] = {
295886,
},
["Intro - Neri Go Home"] = {
295890,
},
["Fin de Neri"] = {
295891,
},
["[DNT] Push Scarab Loot"] = {
295905,
},
["Tempestad ancestral"] = {
295907,
295916,
295920,
295921,
296341,
296342,
300307,
},
["Play Scene Meet Other Faction (Horde)"] = {
295910,
},
["Ping Chromie"] = {
295913,
},
["[DNT] Emerge"] = {
295917,
296603,
315358,
317432,
410131,
455650,
1213245,
1314959,
1314992,
},
["Laughing Skull Mask Visual"] = {
295918,
},
["¡Ratas!"] = {
295929,
295930,
},
["Cancel Conversationl [DNT]"] = {
295936,
295937,
296494,
296496,
298342,
298464,
303676,
},
["Rayo de aniquilación"] = {
295939,
296043,
303246,
},
["Lección del clarividente"] = {
295948,
},
["Líquido de caparazón titilante"] = {
295949,
},
["Marcador de cronoviaje de Warlords"] = {
295950,
},
["[DNT] Wave Event Participation"] = {
295955,
295956,
},
["[DNT] Credit - Seal the Tomb"] = {
295958,
},
["Purificar área"] = {
295960,
386635,
412601,
},
["Twilight Credit"] = {
295961,
296242,
},
["Égida derruida"] = {
295963,
298391,
308204,
},
["Miasma curioso"] = {
295965,
295967,
298393,
308201,
},
["Killing Time - Begin Boss Fight (DNT)"] = {
295968,
},
["Phantasma protector"] = {
295969,
295971,
},
["Destruir tomo"] = {
295970,
},
["Expedition Gyrocopter - Exit at Start"] = {
295972,
},
["Piercing Gaze of N'Zoth [DNT]"] = {
295975,
},
["Brush With Death - Scene Begin Setup (DNT)"] = {
295977,
},
["Eco de Azeroth"] = {
295978,
295980,
},
["Brush With Death - Client Scene Cover Spell (DNT)"] = {
295979,
},
["Remove Summon Aura [DNT]"] = {
295981,
},
["Soldadura"] = {
295982,
295984,
},
["Aplastamiento de terreno"] = {
295985,
295988,
335549,
},
["Remove Taxi Aura [DNT]"] = {
295986,
},
["Tornillos de tonques"] = {
295989,
295990,
},
["Poder pesado"] = {
295991,
355802,
},
["Starting [DNT]"] = {
295993,
},
["Kill Credit: Chum collected"] = {
295996,
},
["Corona de obstinación"] = {
295997,
308203,
},
["Obstinación"] = {
295998,
385427,
},
["Delirio cáustico"] = {
295999,
296014,
296015,
},
["Expedition Gyro Copter - Exit at End"] = {
296002,
},
["Bendición del Vuelo Rojo"] = {
296008,
297204,
},
["Viaje en taxi"] = {
296009,
447077,
463681,
463697,
},
["[DNT] Fire Effect"] = {
296010,
313235,
},
["Pavor maníaco"] = {
296012,
296018,
296021,
296022,
302504,
},
["[DNT] Fire Tracker"] = {
296013,
},
["[DNT] Ship Burned"] = {
296016,
296058,
},
["Seam Stress - Delormi Freed Phase Aura (DNT)"] = {
296020,
},
["Pulso de aniquilación"] = {
296025,
},
["Clima lluvioso"] = {
296026,
},
["Recargar cristal"] = {
296027,
},
["Arremetida del conquistador"] = {
296033,
296438,
},
["Arconte de justicia"] = {
296034,
296441,
},
["Invocar armamentos"] = {
296035,
296440,
},
["Caparazón de guardián"] = {
296036,
296038,
296104,
299542,
310425,
310442,
310443,
312130,
313001,
},
["Barrida vencedora"] = {
296040,
296437,
},
["Step 1 Move 1 (grudging)"] = {
296041,
},
["Step 1 Move 1 (Diplomatic) [DNT]"] = {
296044,
},
["Step 1 Move 1 (Prideful) [DNT]"] = {
296045,
},
["Step 1 Move 1 (Warning) [DNT]"] = {
296046,
},
["La marea eternamente creciente"] = {
296050,
296059,
296062,
296065,
296067,
299514,
299515,
299516,
299517,
299523,
299878,
299879,
},
["Reuse"] = {
296052,
349124,
394533,
395149,
396240,
408169,
414369,
473970,
474567,
},
["Cimientos de la justicia"] = {
296053,
},
["Pulso oscuro"] = {
296078,
296085,
303971,
303972,
303978,
328137,
437025,
437476,
437489,
437533,
441395,
441885,
},
["Alas de justicia"] = {
296079,
},
["Artificio del tiempo"] = {
296081,
296089,
296091,
296102,
296103,
299506,
299507,
299508,
299509,
299518,
299519,
299885,
299887,
},
["Barrida revitalizante"] = {
296082,
},
["[DNT] Speed Up"] = {
296083,
},
["Fractura mental"] = {
296084,
},
["Aprender doble empuñadura"] = {
296088,
},
["[DNT] Summon Adds 01"] = {
296090,
},
["Resonancia: Perseverancia de la Judicar"] = {
296092,
},
["Cosmético - Aura de pesadilla"] = {
296093,
},
["Redimir espíritu"] = {
296097,
},
["Atuendo de Elisa Buscaestelar"] = {
296100,
},
["Recibir escudo pavés demorado"] = {
296107,
},
["Recibir escudo pavés"] = {
296108,
},
["Pila de restos"] = {
296110,
},
["Teletransporte a Mecalópolis (Bahía de Prospectus)"] = {
296111,
},
["Bota vieja y pesada"] = {
296112,
296113,
},
["Botazo"] = {
296114,
},
["Cordura en riesgo"] = {
296115,
},
["Atuendo de Reno Jackson"] = {
296116,
},
["Enemigo poderoso - Visibilidad y conversación"] = {
296117,
},
["Shade Boss 01 - Visibility and Conversation"] = {
296118,
},
["Teletransporte al Puerto de Zandalar (Submarino de Mecalo)"] = {
296119,
},
["Lanzamiento de naturaleza (Omni)"] = {
296121,
420836,
},
["Red de pesca enredada"] = {
296122,
296123,
},
["Poderío esmeralda"] = {
296126,
298161,
},
["Resonancia: Envoltura de la Judicar"] = {
296127,
},
["Barrido resistente"] = {
296129,
},
["Resonancia: Maestría de la Judicar"] = {
296132,
},
["Alas aplastantes"] = {
296133,
},
["Boss Spawn - Sound Only"] = {
296134,
319958,
319959,
319960,
344970,
},
["Pozo de la existencia"] = {
296136,
296138,
296184,
296192,
296193,
298305,
298346,
298348,
298349,
299524,
299526,
299527,
299528,
299530,
299935,
299936,
},
["Recolector de metales raros"] = {
296137,
},
["Haz de defensa"] = {
296139,
},
["Corazón de bestia sísmica"] = {
296140,
347975,
},
["Conciencia de mortalidad"] = {
296141,
},
["Veta de osmenita"] = {
296143,
296144,
296145,
},
["Depósito de osmenita"] = {
296147,
296148,
296149,
},
["Explosión de respiradero"] = {
296150,
299957,
299960,
299961,
299962,
299994,
301079,
301083,
301084,
301087,
301094,
301096,
301098,
301099,
301104,
301107,
301110,
301115,
301116,
301118,
301120,
},
["Lanza vengativa"] = {
296151,
},
["Resonancia: Voluntad del Imperator"] = {
296152,
},
["Circle Test"] = {
296153,
},
["Lanza veloz"] = {
296156,
},
["Lanza potenciadora"] = {
296157,
},
["Resonancia: Rencor del Imperator"] = {
296160,
},
["Lanza de sanación"] = {
296161,
},
["Extracción de alga"] = {
296164,
},
["Misil de metal raro 3"] = {
296165,
},
["Tiempo de reutilización del tutorial de Piedra de hogar"] = {
296166,
},
["Haz de algas"] = {
296167,
},
["kramer test spell2 - crit buff"] = {
296168,
},
["Lanza de alma"] = {
296170,
},
["Misil de metal raro (piezas de repuesto) 1"] = {
296171,
},
["General Trigger 17 to Dogs [DNT]"] = {
296173,
},
["Arrojar baya"] = {
296174,
1249627,
1255235,
},
["Cargar barril (azerita) de rodillas"] = {
296175,
},
["Interrumpir barrera"] = {
296176,
},
["Arremetida de fuego"] = {
296177,
445209,
445210,
445211,
445214,
},
["Carga esquiva"] = {
296179,
},
["Cargar barril de rodillas"] = {
296180,
},
["Carga resplandeciente"] = {
296181,
},
["Resonancia: Senda del Conquistador"] = {
296183,
},
["Carga de Aventador"] = {
296185,
},
["Ferocidad del ejecutor"] = {
296186,
},
["Misil de metal raro 1"] = {
296187,
296311,
},
["Cargar pila de bombas de rodillas"] = {
296188,
},
["Vitalidad partida"] = {
296190,
},
["Cargar kaja colas de rodillas"] = {
296191,
},
["Cargar motor (Horda de Hierro) de rodillas"] = {
296194,
},
["Propulsor (sin llamas)"] = {
296196,
},
["Propulsor (solo llamas)"] = {
296198,
},
["Cancel All Carry Auras"] = {
296205,
},
["Resplandor de escamas angelicales"] = {
296206,
},
["Semilla de Eonar"] = {
296207,
296211,
296212,
299939,
299940,
305500,
},
["Esencia del Corazón"] = {
296208,
298554,
},
["Explosión azul"] = {
296209,
},
["Avizor-bot"] = {
296215,
296218,
296219,
296227,
296443,
296445,
296446,
},
["Activar Avizor-bot"] = {
296216,
296444,
},
["Explosión naranja"] = {
296222,
},
["Conducto de vitalidad"] = {
296223,
296225,
296228,
296229,
296230,
296232,
296233,
299550,
299551,
299552,
299554,
299559,
299560,
299951,
299954,
299955,
299958,
299959,
303460,
303463,
303472,
304722,
314008,
314018,
314022,
},
["Explosión verde"] = {
296224,
},
["Jugo"] = {
296226,
},
["Conducto de vitalidad (sin usar)"] = {
296231,
},
["Color Hater Attacker Ping"] = {
296236,
},
["Odiador de colores - Atacar jugador"] = {
296237,
},
["Descomprimido"] = {
296239,
},
["Choque de Cazador-asesino"] = {
296244,
},
["Runa de tormenta"] = {
296245,
},
["Tambor (zandalari)"] = {
296248,
},
["Antorcha de luz profunda"] = {
296252,
},
["Severed Thread - Conversation 01 (DNT)"] = {
296253,
},
["Toxina de boca de dragón"] = {
296254,
296897,
},
["Invocar familiar arcano"] = {
296255,
},
["Empuje de ayuda de un hermano"] = {
296256,
},
["Abriendo el Reino del Miedo"] = {
296257,
},
["Large Tesla Coils Area Trigger and Periodic"] = {
296258,
},
["Hackear"] = {
296260,
},
["Garras sanguinarias"] = {
296261,
296263,
385737,
},
["Purificar tótem"] = {
296265,
},
["Severed Thread - Conversation 02 (DNT)"] = {
296268,
},
["Severed Thread - Conversation 03 (DNT)"] = {
296269,
},
["Talismán con espejo"] = {
296271,
296273,
},
["Electrocución de jefe"] = {
296272,
},
["Invocar a Pronk"] = {
296274,
},
["Resonancia: Versatilidad del Arconte"] = {
296277,
},
["Teletransporte de antiintrusos"] = {
296279,
},
["Arconte infinita"] = {
296280,
},
["Arconte abrasador"] = {
296282,
},
["Invocar elementales corrompidos"] = {
296283,
296293,
296312,
},
["Arconte durable"] = {
296284,
},
["Invocar botón"] = {
296285,
},
["Play Scene To Announce Boss Fight Start"] = {
296287,
},
["Arconte furiosa"] = {
296288,
},
["Acumulación de ira"] = {
296289,
},
["Resonancia: Vuelo del Arconte"] = {
296290,
},
["Abrazo de la justicia"] = {
296291,
},
["Hecho polvo"] = {
296297,
},
["Regreso a la realidad"] = {
296300,
},
["Sombrero maravilloso de Murloco"] = {
296301,
296435,
},
["Aprender Varitas"] = {
296302,
},
["Hunter-Killer Arena Visual"] = {
296304,
},
["Fragmento prismático"] = {
296307,
},
["¡¡Eyectar!!"] = {
296308,
},
["Alma prismática"] = {
296309,
},
["Celda de ánima saqueada"] = {
296316,
},
["Lucha por la perfección"] = {
296320,
296321,
296322,
296324,
296330,
299367,
299369,
309447,
},
["Activar Pulverizador omega"] = {
296323,
},
["Visión de perfección"] = {
296325,
296326,
296327,
296328,
297736,
297737,
297738,
297739,
297745,
297866,
297868,
297869,
298084,
298130,
299296,
299297,
299298,
299299,
299368,
299370,
302585,
302656,
302657,
303342,
303344,
303345,
304185,
},
["Cancelar ira"] = {
296329,
},
["Claridad lunar"] = {
296334,
296475,
},
["Alerta y cauteloso"] = {
296336,
},
["Large Tesla Coil - Nearby Player Visual"] = {
296339,
},
["Subyugar espíritu"] = {
296355,
386170,
},
["Aullido de furia"] = {
296356,
},
["Maintain Summon Guardian - Avatar of Sacrifice (DNT)"] = {
296357,
},
["Explorando el Palacio"] = {
296360,
300994,
303749,
305280,
},
["Subyugar esencia"] = {
296365,
},
["Totem of Concealment Trigger [DNT]"] = {
296370,
},
["Subyugar alma"] = {
296372,
296374,
},
["Maintain Summon Guardian - Avatar of Oblivion (DNT)"] = {
296376,
},
["Maintain Summon Guardian - Avatar of Bloodshed (DNT)"] = {
296377,
},
["Post Duel Conversation [DNT]"] = {
296378,
296689,
},
["Maintain Summon Guardian - Avatar of Bloodguard (DNT)"] = {
296379,
},
["Award PvP Participation Currency 500"] = {
296381,
},
["Barra de energía de espiral Tesla grande"] = {
296382,
},
["Carga de barra de energía de espiral Tesla grande"] = {
296384,
},
["Receptor de radio encriptado"] = {
296386,
},
["Radio desechable"] = {
296387,
},
["Aumento de electroaturdimiento"] = {
296390,
},
["Play Exit RTC (horde) [DNT]"] = {
296394,
},
["Extracción de portal"] = {
296395,
296402,
296406,
},
["[DNT] Ship Burned Tracker"] = {
296397,
},
["[DNT] Check Ships"] = {
296403,
},
["[DNT] Raider Ships Participation"] = {
296404,
296405,
},
["[DNT] Credit - Raider Ships Burned"] = {
296407,
},
["Ánima de tormenta"] = {
296408,
},
["Kill Credit - Visitor 3 - Clue"] = {
296409,
296519,
296520,
296521,
},
["Invocar a Sir Aletardo Mrrgglton"] = {
296410,
296411,
},
["Aura de visión doble"] = {
296412,
},
["Invocar centinela sangraleta"] = {
296416,
},
["Arcanado"] = {
296419,
296421,
304068,
304070,
},
["Invocar hidromántico sangraleta"] = {
296425,
},
["Explosión de arcanado"] = {
296428,
296430,
296449,
304065,
304066,
304067,
},
["Apariencia engañosa"] = {
296429,
},
["Invocar cangrejo"] = {
296431,
361043,
373504,
},
["Hoces"] = {
296436,
},
["Baño de Vacío"] = {
296439,
},
["Atadura de energía"] = {
296450,
330884,
330894,
},
["Persecución voraz"] = {
296452,
402914,
403039,
426662,
426663,
},
["Acecho invisible"] = {
296454,
341907,
341918,
},
["Trampa de borrasca"] = {
296459,
296460,
296462,
296506,
296508,
296509,
300098,
},
["Greasemonkey Skysneaker - Player (Reverse Cast)"] = {
296461,
},
["Aventón de espiacielos mecánico"] = {
296463,
},
["Relevo de refuerzos"] = {
296464,
299937,
301351,
302165,
302166,
302169,
302272,
303552,
303553,
303554,
},
["Teletransporte a Puerto de Zuldazar (con vehículo)"] = {
296466,
},
["Interacción (Invocar espiacielos mecánico)"] = {
296467,
},
["Destrozar coral"] = {
296470,
296471,
},
["[DNT] Growth Stages"] = {
296472,
},
["Potenciación del corazón"] = {
296483,
296764,
302907,
},
["Legado del sumo sacerdote"] = {
296485,
313892,
},
["Manipulación climática binaria"] = {
296486,
296574,
},
["Erupción del Vacío"] = {
296492,
309819,
310003,
310004,
310005,
310011,
310012,
310015,
426315,
458153,
458158,
458160,
467998,
468008,
1228248,
1228250,
1228263,
1243854,
1250212,
1250214,
1250215,
1250427,
1252102,
1252104,
1252105,
1252107,
1264806,
1264931,
1264941,
1264943,
1264951,
1281524,
1282415,
1290937,
1310208,
1310209,
},
["Selector máximo"] = {
296493,
},
["Legado de la Hoja de las Sombras"] = {
296499,
313836,
},
["Legado del alto señor"] = {
296502,
313843,
},
["Legado del señor de la batalla"] = {
296503,
313857,
},
["Legado del destripador"] = {
296504,
313821,
},
["Legado del señor de la muerte"] = {
296507,
313850,
},
["Reptador espeluznante"] = {
296510,
},
["Espiral Tesla"] = {
296511,
454912,
},
["Superbomba 9000"] = {
296513,
},
["Invasión mental"] = {
296515,
},
["[DNT] Reality Boss FX"] = {
296516,
},
["Vida útil de batería de robot de restricción de acceso"] = {
296517,
},
["Garras voraces"] = {
296525,
296593,
},
["Ataque de arpía"] = {
296526,
},
["[DNT] Credit - Sun Prophet Epaphos"] = {
296527,
},
["Ataque de arpía - Teletransporte"] = {
296528,
},
["[DNT] Credit - Menepthah the Warbringer"] = {
296529,
},
["[DNT] Credit - Kames, Blade of the Dawn"] = {
296530,
},
["Disminución de la salud"] = {
296531,
},
["Detonación de N.U.K.L.E.A.R. Mk. II"] = {
296533,
296541,
304719,
},
["Crecimiento coralino"] = {
296534,
296554,
296555,
296556,
296569,
299584,
299689,
302858,
440424,
},
["[DNT] Credit - Minor Interact"] = {
296535,
316413,
},
["[DNT] Credit - Major Interact"] = {
296536,
316434,
},
["Standard Ghost Visual + FX"] = {
296538,
},
["Veneno de hojas espirales"] = {
296539,
},
["Consumir mente"] = {
296540,
},
["[DNT] Credit - Small Treasure"] = {
296542,
319591,
},
["[DNT] Credit - Large Treasure"] = {
296543,
},
["Puño mareal"] = {
296546,
296566,
},
["Armadura de caracol marino"] = {
296547,
},
["Imp Despawn"] = {
296557,
},
["Engendro de diablillo"] = {
296558,
},
["Estática aferrada"] = {
296560,
},
["Contaminar el suelo"] = {
296561,
},
["Destroying Tumor Credit"] = {
296572,
},
["PvP Rune Rejuv Visual (New)"] = {
296579,
},
["Summon Rejuv Power Up"] = {
296580,
},
["PvP Rune Berserking Visual (New)"] = {
296582,
},
["PvP Rune Speed Visual (New)"] = {
296583,
},
["Summon Berserking Power Up"] = {
296584,
},
["Summon Speed Power Up"] = {
296585,
},
["PvP Rune Haste Visual (New)"] = {
296588,
},
["PvP Rune Defense Visual (New)"] = {
296589,
},
["Listo para partir"] = {
296590,
},
["Summon Haste Power Up"] = {
296591,
},
["Summon Defense Power Up"] = {
296592,
},
["Expreso tiburón ballena"] = {
296594,
305379,
},
["DUCAB-371"] = {
296595,
296597,
},
["Llave maestra"] = {
296601,
1223075,
1237238,
},
["[DNT] Rumbling Earth"] = {
296604,
296619,
},
["Tambor (hobgoblin)"] = {
296605,
},
["Update Phases - The Stuff Dreams Are Made Of"] = {
296612,
297205,
303386,
313503,
},
["Purificando fragmentos"] = {
296615,
},
["[DNT] Check Scorplings"] = {
296616,
},
["Cosmetic - Stand and Drink Breakable (Zandalari Bottle)"] = {
296617,
},
["Cancel Cleansing Shards Aura"] = {
296618,
},
["Gral entra"] = {
296621,
},
["Anzuelo sondeador"] = {
296623,
},
["Perforado"] = {
296624,
},
["[DNT] Ping Device"] = {
296628,
},
["Teletransporte a Mecalópolis (Submarino de la Horda)"] = {
296630,
},
["Enforcer Aura"] = {
296634,
},
["Ensamblando"] = {
296635,
298060,
299619,
307281,
358278,
359607,
359716,
360521,
366956,
370297,
370298,
370299,
401085,
405896,
},
["Destroying Statue Credit"] = {
296638,
},
["Extracción de vid"] = {
296639,
},
["Misil de piedra rúnica"] = {
296640,
},
["Haz de vid azotadora"] = {
296642,
413987,
429600,
441534,
},
["Manchas azotadoras"] = {
296643,
414141,
430012,
1270904,
1271190,
},
["Despliegue de robot de restricción de acceso"] = {
296645,
302167,
304805,
304859,
304861,
},
["Flotabilidad"] = {
296648,
},
["Controlando vigía"] = {
296649,
296652,
},
["Mejora rápida"] = {
296655,
},
["Mejora lenta"] = {
296656,
},
["Interacción (Traslado a la playa en propulsor)"] = {
296657,
},
["Propulsor (con llamas)"] = {
296658,
},
["Cancelar: Propulsor (con llamas)"] = {
296659,
},
["Onda expansiva"] = {
296662,
296671,
296688,
296913,
404819,
404821,
404829,
404830,
},
["Mover barra"] = {
296666,
},
["Hacia Ley"] = {
296667,
},
["Apéndice al acecho"] = {
296669,
296670,
296674,
},
["Loyalist Post Duel Conversation [DNT]"] = {
296672,
},
["Stage 5 Area Trigger [DNT]"] = {
296675,
},
["Stage 5 Area Trigger Cancel [DNT]"] = {
296676,
},
["Teletransporte a la Vorágine"] = {
296681,
},
["Teletransporte fuera de la Vorágine"] = {
296682,
},
["Resonancia: Paso devastador"] = {
296683,
},
["Juicio ígneo"] = {
296684,
},
["Propulsor (con llamas, lanzado desde vehículo)"] = {
296685,
},
["Cancel: Jetpack (With Flames - Cast From Vehicle)"] = {
296686,
},
["Interacción (Traslado al submarino en propulsor)"] = {
296690,
},
["Pisotón potente"] = {
296691,
},
["Jailer Boss 02 - Visibility and Conversation"] = {
296694,
},
["Shade Boss 02 - Visibility and Conversation"] = {
296695,
},
["Temblor resonante"] = {
296698,
},
["Ventarrón"] = {
296701,
304098,
},
["Conflagración sagrada"] = {
296702,
},
["Separación de poder"] = {
296704,
296716,
},
["8.2 Junkyard Dungeon - Teleport Effect"] = {
296719,
},
["Interacción (Invocar Disco de guardián)"] = {
296720,
},
["Disco de guardián"] = {
296721,
},
["Montar vehículo - Disco de guardián"] = {
296722,
},
["[DNT] Solar Channel Omni"] = {
296723,
},
["Telonis' Prized Leather - Aggressive Faction (DNT)"] = {
296724,
},
["Percebes dolorosos"] = {
296725,
},
["Coral filoso"] = {
296726,
296752,
302534,
},
["[DNT] Solar Channel Directed"] = {
296727,
},
["Sheza's Prized Leather - Aggressive Faction (DNT)"] = {
296728,
},
["Erupción venenosa"] = {
296729,
296732,
1294656,
1294965,
1294968,
1294997,
},
["Teletransporte: Pico del Pináculo"] = {
296730,
297103,
},
["Sistema de defensa de espiral Tesla"] = {
296731,
},
["Sanar a geomante"] = {
296749,
},
["Desarmar pescado"] = {
296750,
},
["Supera tus límites"] = {
296755,
},
["Destructor de cordura"] = {
296756,
},
["Mejora de objeto"] = {
296758,
297032,
306008,
306011,
306012,
},
["Halcón Toquesol"] = {
296759,
},
["Canalizar Corazón"] = {
296760,
296761,
296763,
296765,
296766,
296776,
298076,
},
["Balance of Power"] = {
296767,
296768,
},
["Tentáculos pesados"] = {
296769,
296854,
296857,
296873,
},
["Play RTC: MOTHER, Magni and the Dragons"] = {
296771,
296772,
},
["Reproducir RTC: Celebración de Magni"] = {
296773,
296775,
305263,
305264,
},
["Conducto arcano"] = {
296774,
297938,
301647,
301648,
},
["Furia del Rey del Sol"] = {
296778,
321866,
383883,
},
["Elegido del Rey del Sol"] = {
296779,
},
["Invocar a Yu'lon"] = {
296783,
},
["Summon Mechaspider - Test Drive"] = {
296787,
},
["Mecaciclo modelo W"] = {
296788,
304162,
},
["Cancel Mechaspider - Test Drive"] = {
296789,
},
["Zapatos para montura inflables"] = {
296790,
296863,
299971,
301413,
},
["Favor de Chi-Ji"] = {
296793,
299726,
},
["Llama de la esperanza"] = {
296794,
426958,
429604,
429633,
436975,
},
["Cola"] = {
296796,
306470,
306471,
306473,
1305941,
1305942,
},
["Locura: Temor a la oscuridad"] = {
296798,
},
["Mirada del fervoroso"] = {
296799,
},
["Módulo de aprisionamiento N.U.K.L.E.A.R."] = {
296801,
296803,
},
["Invocar a Chi-Ji"] = {
296802,
},
["Confalón de batalla ramkahen"] = {
296804,
296806,
296808,
},
["Toxinas territoriales"] = {
296807,
296812,
296836,
296853,
},
["Locura: Temor a morir"] = {
296809,
},
["Titanic Forging - Check Demon Creator Range (DNT)"] = {
296811,
},
["Titanic Forging - Periodic Demon Creator Range Check (DNT)"] = {
296813,
},
["Bendición de la Grulla"] = {
296814,
},
["Titanic Forging - Ping Despawn (DNT)"] = {
296816,
},
["Invocar a Niuzao"] = {
296818,
296819,
296820,
},
["Deshacer"] = {
296823,
364525,
364582,
364583,
1252047,
1252054,
1252130,
},
["Freno de emergencia"] = {
296825,
296826,
},
["[DNT] Sealing Tomb"] = {
296828,
},
["Reclamation Device Threat Aura"] = {
296830,
},
["Amenaza periódica"] = {
296831,
},
["Dogma maníaco"] = {
296833,
296834,
},
["Almamuerta"] = {
296835,
},
["Gualdrapa de jinete cómoda"] = {
296837,
299293,
300027,
301411,
324735,
},
["Check Repair Cost (DNT)"] = {
296843,
},
["Equipo reparado"] = {
296845,
},
["Aura opresiva"] = {
296846,
296847,
},
["Veredicto fanático"] = {
296850,
296851,
296852,
},
["Mechagon - Mechaspider Tracking Aura"] = {
296858,
},
["Remove a Stack of Mechagon- Mechaspider Tracking Aura"] = {
296859,
},
["Leer texto"] = {
296862,
},
["Guarida de Gazlowe"] = {
296867,
},
["Crecimiento acelerado"] = {
296868,
369920,
},
["Kill Credit - Brake"] = {
296869,
},
["Erupción desmesurada"] = {
296870,
},
["Estasis crepuscular"] = {
296871,
300648,
},
["Start Move Event [DNT]"] = {
296872,
},
["Invocar a Skaggit"] = {
296878,
296917,
299857,
},
["Invocar a Jack el Martillo"] = {
296879,
297554,
299859,
},
["Invocar ingeniero mecánico 1"] = {
296880,
},
["Invocar ingeniero mecánico 2"] = {
296881,
},
["Invocar ingeniero mecánico 3"] = {
296882,
},
["Bóveda explorada"] = {
296883,
},
["Cosmetic - Attack1H (Target Parry)"] = {
296885,
1213247,
1253041,
},
["Jump"] = {
296887,
296888,
},
["Personal Clone Desummon (DNT)"] = {
296889,
},
["Generic Ping Current Target (Same Creator)"] = {
296891,
},
["Generic Ping Current Target (Same Creator) - Throw Dynamite"] = {
296893,
},
["Ignored"] = {
296896,
},
["Shell Game Chest Aura"] = {
296899,
},
["Place Wood Cover (DNT)"] = {
296919,
},
["A punto de enloquecer"] = {
296921,
},
["Cosmetic - Reading Blueprint Breakable"] = {
296922,
},
["Abrir Cámaras de crecimiento"] = {
296923,
},
["Cosmetic - Using Microscope Breakable (Goblin Female)"] = {
296924,
},
["Estrambótico N.U.K.L.E.A.R."] = {
296925,
296927,
296928,
},
["Vínculo de azerita"] = {
296930,
296938,
296939,
296940,
296941,
296942,
296943,
296944,
297229,
},
["[DNT] Test Set - Alliance Banner"] = {
296932,
},
["[DNT] Dragon Flight"] = {
296934,
},
["[DNT] Test Set - Alliance Accessory Right"] = {
296936,
},
["[DNT] Test Set - Alliance Accessory Left"] = {
296937,
},
["Generic Ping AOE 100 (Same Creator)"] = {
296945,
},
["Holograma materializado"] = {
296946,
},
["[DNT] Test Set - Alliance Accessory Back"] = {
296948,
},
["[DNT] Test Set - Horde  Banner"] = {
296949,
},
["[DNT] Test Set - Horde Accessory Right"] = {
296950,
},
["[DNT] Test Set - Horde Accessory Left"] = {
296951,
},
["[DNT] Test Set - Horde Accessory Back"] = {
296953,
},
["[DNT] Test Set - Rogue Accessory Right"] = {
296960,
},
["Arcana latente"] = {
296962,
296971,
305190,
},
["Tinta conductora"] = {
296963,
296964,
302491,
302565,
302597,
},
["Clear Shell Aura"] = {
296965,
},
["Potenciar forja"] = {
296966,
296968,
296998,
296999,
297009,
300966,
301199,
301200,
304967,
304968,
422939,
},
["Warning"] = {
296969,
},
["Dañar alma"] = {
296978,
},
["Velocidad demoledora"] = {
296979,
},
["[DNT] Test Set - Rogue Accessory Back"] = {
296980,
},
["Juguete"] = {
296982,
296989,
},
["Crear juguete"] = {
296984,
},
["Juguete en boca"] = {
296985,
300563,
},
["Invocar juguete"] = {
296986,
},
["Desaparición masiva"] = {
296987,
445908,
},
["Tomar juguete"] = {
296991,
},
["[DNT] Ping Kirin Tor 1"] = {
296993,
},
["[DNT] Ping Kirin Tor 2"] = {
296994,
},
["[DNT] Ping Kirin Tor 3"] = {
296995,
},
["[DNT] Ping Kirin Tor BOSS"] = {
296996,
},
["[DNT] Test Set - Rogue  Banner"] = {
296997,
},
["[DNT] Test Set - Fishing Banner"] = {
297004,
},
["[DNT] Ping Sparring Targets"] = {
297005,
},
["Buscando civiles"] = {
297006,
},
["[DNT] Ping Kalec 1"] = {
297008,
},
["Teletransporte a Silithus"] = {
297010,
297269,
297270,
301590,
301591,
460271,
},
["Ir a otra parte"] = {
297011,
},
["Atar a la realidad"] = {
297013,
},
["Grito del padre de la manada"] = {
297016,
},
["Cadena rota del sufrimiento"] = {
297022,
},
["Cadena de sufrimiento"] = {
297023,
297036,
297038,
297104,
305188,
},
["Eco de alma"] = {
297024,
297025,
297026,
297028,
297031,
},
["Ojo perforador"] = {
297027,
},
["Battle Ring Robot Defeated Credit"] = {
297029,
297030,
},
["Orbe de la muerte"] = {
297041,
297046,
297047,
297111,
},
["Festín Especial Sabroso con Todos los Ingredientes Nutritivos"] = {
297048,
297105,
297106,
297107,
},
["Invocar tormentillas"] = {
297049,
297062,
},
["Invocar tormentilla"] = {
297052,
304193,
389877,
},
["Start RP Event [DNT]"] = {
297055,
298338,
298344,
},
["Rp Done Credit"] = {
297056,
298340,
},
["Estatua de marfil"] = {
297060,
},
["Ojo de Theras"] = {
297061,
},
["Elíxir de Slen"] = {
297067,
},
["Crear esquema de núcleo de poder"] = {
297068,
},
["[DNT] Test Set - Fishing Accessory Back"] = {
297069,
},
["[DNT] Test Set - Fishing Accessory Right"] = {
297071,
},
["Reprimir a los débiles"] = {
297072,
297073,
297076,
},
["Kakavia fragante"] = {
297074,
297075,
297077,
},
["\"Gran meca\" de Meca-Dowel"] = {
297078,
297079,
297080,
},
["Papa portuaria horneada"] = {
297081,
297082,
297083,
},
["Rissole abisal frito"] = {
297084,
297085,
297086,
},
["Bil'tong"] = {
297087,
297088,
297089,
},
["Paracantura"] = {
297090,
300031,
301409,
},
["[DNT] Test Set - Fishing Accessory Left"] = {
297094,
},
["[DNT] Test Set - Rogue Accessory Left"] = {
297101,
},
["[DNT] Blue Dragon"] = {
297102,
},
["Sangre del enemigo"] = {
297108,
297120,
297122,
297969,
297970,
297971,
298182,
298183,
298273,
298277,
299039,
},
["[DNT] Phase Shift"] = {
297109,
297112,
1239683,
1297368,
},
["Vibración de pantalla propia"] = {
297110,
368230,
1275674,
1304446,
},
["Resguardo de poder"] = {
297113,
297306,
299178,
300551,
300828,
300829,
},
["[DNT] Green Dragon"] = {
297123,
},
["[DNT] Purple Dragon"] = {
297124,
},
["[DNT] Red Dragon"] = {
297125,
},
["[DNT] Ping Kalec 2"] = {
297129,
},
["Frenesí vengativo"] = {
297131,
297138,
},
["Contramedida defensiva"] = {
297133,
299428,
300996,
303941,
},
["[DNT] Ping Kalec 3"] = {
297136,
},
["[DNT] Test Set - No Banner"] = {
297141,
},
["[DNT] Test Set - No Accessory Back"] = {
297142,
},
["[DNT] Test Set - No Accessory Right"] = {
297143,
},
["[DNT] Test Set - No Accessory Left"] = {
297144,
},
["Espectador"] = {
297145,
299996,
299998,
299999,
300000,
},
["Llamado de la madre de la manada"] = {
297149,
297151,
},
["Poderío de la Luz"] = {
297150,
},
["Golpe del olvido"] = {
297153,
},
["Talismán abandonado"] = {
297154,
},
["Varita del Vacío"] = {
297155,
},
["Surcabasurales"] = {
297157,
},
["Bestias de las profundidades"] = {
297158,
},
["Ventana de construcción: Plataforma de excavación 3"] = {
297167,
},
["Efecto de transición de pisos"] = {
297170,
},
["Arrojar muestra"] = {
297171,
407505,
407511,
411196,
411199,
},
["Mente casi perdida"] = {
297173,
},
["Orbe de inversión"] = {
297175,
297180,
297182,
297183,
297186,
297188,
297189,
297191,
},
["Mente perdida"] = {
297176,
302896,
316864,
316865,
319927,
322092,
337068,
474309,
},
["Contribuir piezas de repuesto (25) - Plataforma de excavación 3"] = {
297179,
},
["Ensillando"] = {
297193,
443898,
443899,
},
["Aletazo húmedo"] = {
297194,
430149,
},
["Llama esmeralda"] = {
297195,
},
["Comitiva real"] = {
297196,
},
["Camarera"] = {
297197,
},
["Azerita expuesta"] = {
297201,
297203,
297206,
},
["Incineración volátil"] = {
297202,
297213,
297245,
313271,
},
["Atar a los infieles"] = {
297207,
297211,
297214,
297221,
297223,
297232,
297233,
},
["Recoger mente"] = {
297209,
},
["Invocar elemental del Vacío inferior"] = {
297215,
},
["Contribuir celda de energía (1) - Plataforma de excavación 3"] = {
297216,
},
["Predilección por el poder"] = {
297217,
},
["Predilección por la magia"] = {
297218,
},
["Mente serena"] = {
297219,
},
["Relámpago retorcido"] = {
297220,
},
["Marejada implacable"] = {
297228,
297231,
297234,
297594,
},
["Descarga gaseosa"] = {
297230,
},
["[DNT] Charge Barrier"] = {
297235,
},
["Beso oscuro"] = {
297236,
297268,
297271,
},
["Tótem de Hambre sin fin"] = {
297237,
},
["Coral regenerativo"] = {
297238,
302836,
302844,
302851,
302855,
},
["[DNT] Ping Barricade"] = {
297239,
},
["Mente restaurada"] = {
297241,
305074,
313478,
},
["Impacto de cuerno"] = {
297242,
},
["Mente perdida recuperada"] = {
297247,
},
["[DNT] AI Cast Ping"] = {
297253,
},
["Semblante de mente perdida"] = {
297258,
297260,
},
["Retumbar"] = {
297261,
297262,
411601,
415474,
415475,
456249,
456250,
470186,
},
["Abjuración acuática"] = {
297267,
},
["Fluido luminiscente"] = {
297273,
},
["Invocar fluido luminiscente"] = {
297274,
},
["Ritual de Alexstrasza"] = {
297275,
},
["Ritual de Merithra"] = {
297276,
},
["Ritual de Kalecgos"] = {
297277,
},
["Ritual de Ebacuerno"] = {
297278,
},
["Cancelar aura de ritual"] = {
297279,
},
["Bumba liberado"] = {
297280,
},
["Ritual de Cromi"] = {
297281,
},
["Algas pegajosas"] = {
297282,
},
["Llamada del draco negro"] = {
297285,
},
["Protocolo de evacuación"] = {
297286,
302460,
302493,
304218,
306465,
306466,
306552,
306553,
311020,
311036,
311042,
311043,
312522,
314000,
314916,
314917,
319828,
320174,
470828,
470830,
},
["Armonización con la forja"] = {
297289,
},
["Vista de mente perdida"] = {
297291,
},
["Caparazón espinado"] = {
297292,
297304,
},
["Summon Admiral Garrick Guardian (DNT)"] = {
297295,
305596,
305660,
305661,
305749,
344382,
344383,
},
["Invocar guardián Rupert"] = {
297296,
298935,
},
["Invocar guardián de Brok"] = {
297297,
297298,
},
["Descarga refrescante"] = {
297303,
},
["Corrupción de las mareas"] = {
297307,
},
["Robar vitalidad"] = {
297310,
1301641,
1301644,
},
["Ventarrón del Vacío"] = {
297315,
},
["Push Conversation"] = {
297317,
},
["Arrebato ferviente"] = {
297319,
297320,
297323,
},
["Arrebato de violencia"] = {
297325,
386477,
386478,
},
["[DNT] Flying Barriers"] = {
297328,
297329,
},
["Disolver Vacío"] = {
297330,
328572,
404172,
1221942,
1227907,
1236915,
1237943,
},
["Invocar avizores"] = {
297331,
},
["Infierno aceitoso"] = {
297339,
},
["Lanzar piedra gigante"] = {
297340,
297341,
},
["[DNT] Summoned Vehicle"] = {
297342,
},
["Aura de nivel 6"] = {
297343,
297474,
297507,
297604,
297634,
297675,
},
["Aura de nivel 7"] = {
297344,
297475,
297508,
297605,
297635,
297676,
},
["Aura de nivel 8"] = {
297345,
297476,
297509,
297606,
297636,
297677,
},
["Aura de nivel 9"] = {
297346,
297478,
297510,
297607,
297637,
297678,
},
["Aura de nivel 10"] = {
297347,
297479,
297511,
297608,
297638,
297679,
},
["Aura de nivel 11"] = {
297348,
297480,
297513,
297609,
297639,
297680,
},
["Aura de nivel 12"] = {
297349,
297481,
297514,
297610,
297640,
297681,
},
["Aura de nivel 13"] = {
297350,
297482,
297515,
297611,
297641,
297682,
},
["Aura de nivel 14"] = {
297351,
297483,
297520,
297612,
297642,
297683,
},
["Aura de nivel 15"] = {
297352,
297484,
297521,
297613,
297643,
297684,
},
["Aura de nivel 16"] = {
297353,
297485,
297522,
297614,
297644,
297685,
},
["[DNT] N'Zoth Effect"] = {
297354,
},
["Aura de nivel 17"] = {
297355,
297486,
297523,
297615,
297645,
297686,
},
["Aura de nivel 18"] = {
297356,
297487,
297524,
297616,
297646,
297687,
},
["Aura de nivel 19"] = {
297357,
297488,
297525,
297617,
297647,
297688,
},
["Aura de nivel 20"] = {
297359,
297489,
297526,
297618,
297649,
297690,
},
["Aura de nivel 21"] = {
297360,
297490,
297527,
297619,
297650,
297691,
},
["Aura de nivel 22"] = {
297361,
297491,
297528,
297620,
297651,
297692,
},
["Aura de nivel 23"] = {
297362,
297492,
297529,
297621,
297652,
297693,
},
["Aura de nivel 24"] = {
297363,
297493,
297530,
297622,
297653,
297694,
},
["Aura de nivel 25"] = {
297364,
297494,
297531,
297623,
297654,
297695,
},
["Ánima de vida y muerte"] = {
297365,
298286,
298287,
298288,
},
["Aura de nivel 26"] = {
297366,
297495,
297532,
297624,
297655,
297696,
},
["Aura de nivel 27"] = {
297367,
297496,
297533,
297625,
297657,
297697,
},
["Aura de nivel 28"] = {
297368,
297497,
297534,
297626,
297658,
297698,
},
["Aura de nivel 29"] = {
297369,
297498,
297535,
297627,
297659,
297699,
},
["Aura de nivel 30"] = {
297370,
297499,
297536,
297628,
297660,
297700,
},
["Cambio de suerte"] = {
297371,
339495,
339498,
},
["Cambio de suerte mayor"] = {
297372,
},
["Formar filas"] = {
297373,
297377,
298022,
298050,
},
["Infundir Forja del Corazón"] = {
297374,
},
["Espíritu de preservación"] = {
297375,
297546,
297547,
297935,
297961,
297964,
297965,
298184,
298309,
298312,
299149,
},
["Determinación de la fortuna"] = {
297376,
},
["Invocar linaje"] = {
297381,
297400,
420028,
1307133,
1307135,
},
["Dínamo de anulación"] = {
297384,
298281,
298282,
298284,
467233,
467286,
467287,
467289,
467291,
},
["Romper filas"] = {
297385,
298070,
471645,
471648,
471650,
1216488,
1216489,
1216490,
},
["Configuración de resguardo inicial"] = {
297386,
},
["Charco de grasa"] = {
297389,
},
["Entrada a la Visión"] = {
297394,
297408,
307783,
},
["Repulsión y muerte de trogg"] = {
297395,
},
["Lanzar granadas salvajemente"] = {
297399,
297401,
298874,
298875,
},
["Quemador 5000"] = {
297405,
},
["Espíritu devoto"] = {
297411,
297412,
297542,
297544,
298185,
298302,
298304,
310530,
316007,
319919,
},
["Llaves de grilletes"] = {
297413,
},
["Estocada de cuerno"] = {
297418,
},
["No en formación"] = {
297419,
},
["Furia de Torcali"] = {
297420,
297422,
},
["Carga de salto de trogg"] = {
297424,
},
["Visión de Ventormenta"] = {
297427,
},
["Nadar"] = {
297428,
303487,
333688,
},
["Jabalina de Suramar"] = {
297432,
297434,
301995,
303748,
},
["Spell Visual [DNT]"] = {
297433,
},
["[DNT] Barrier Trigger"] = {
297435,
297436,
},
["Selección de hechizo de Lady Aspafresno"] = {
297437,
},
["Caracola Vis"] = {
297438,
},
["Caracola No Vis"] = {
297439,
304380,
},
["Cosmético - Aura de cerca"] = {
297441,
},
["Palo con carnada"] = {
297445,
},
["Esencia de aliento de dragón"] = {
297446,
},
["Dentellada succionante"] = {
297447,
},
["[DNT] Phase Aura"] = {
297448,
428304,
429756,
429761,
429852,
1230336,
1230357,
1237216,
1243329,
1243330,
1248081,
1281703,
1281704,
},
["[DNT] Voluntary Dismount"] = {
297449,
297450,
297452,
297453,
},
["Interactuar (Ir en propulsor hasta la playa)"] = {
297451,
},
["Con pinchos"] = {
297454,
},
["Estallido atronador"] = {
297455,
297457,
297466,
},
["[DNT] Despawn All"] = {
297462,
},
["Soldadora de punto"] = {
297463,
297467,
},
["Jetpack (With Flames + Anims - Hobgoblin)"] = {
297464,
},
["¡A ellos!"] = {
297465,
},
["[DNT] Abandon Ping"] = {
297468,
},
["Aura de nivel 1"] = {
297469,
297501,
297599,
297629,
297661,
},
["Aura de nivel 2"] = {
297470,
297503,
297600,
297630,
297669,
},
["Aura de nivel 3"] = {
297471,
297504,
297601,
297631,
297670,
},
["Aura de nivel 4"] = {
297472,
297505,
297602,
297632,
297671,
},
["Aura de nivel 5"] = {
297473,
297506,
297603,
297633,
297674,
},
["Nelu encontrada"] = {
297502,
},
["Salchicha deliciosa"] = {
297517,
},
["Príncipe Erazmin encontrado"] = {
297518,
},
["Llamas intensas"] = {
297537,
297539,
390530,
458775,
458778,
},
["Toxina cáustica"] = {
297538,
},
["Vara del Rey del Trueno"] = {
297545,
},
["Heraldo muerto"] = {
297549,
},
["Bumba encontrado"] = {
297550,
},
["Sandel encontrado"] = {
297552,
},
["Recolección de veneno"] = {
297559,
},
["Cría de Torcali"] = {
297560,
},
["Caracola externa oculta"] = {
297561,
},
["Comer salchicha"] = {
297563,
297963,
303240,
},
["Sentencia suspendida"] = {
297564,
297566,
297578,
302645,
302651,
302674,
303117,
304128,
},
["Ring of Hostility"] = {
297568,
},
["Ethereal Transmorpher"] = {
297571,
},
["Trabajo de múrloc"] = {
297573,
},
["Colmillo de bestia sísmica"] = {
297576,
297577,
297579,
300318,
},
["Estado de mecagnomo"] = {
297581,
},
["Cast Ice [DNT]"] = {
297583,
},
["Obedezcan o sufran"] = {
297585,
303124,
},
["Armamentos de azerita"] = {
297587,
298310,
299734,
299738,
299739,
299740,
299741,
303450,
},
["Escoltar marco de unidad"] = {
297589,
},
["Tótem ámbar"] = {
297590,
},
["Ping Stolen Tech"] = {
297596,
297597,
},
["En soledad"] = {
297648,
297656,
297672,
297673,
303121,
312811,
312824,
312826,
},
["Pellizco insignificante"] = {
297662,
},
["Pellizco aplastante"] = {
297665,
1214246,
},
["\"Smelly's Luckydo\" Phase"] = {
297667,
},
["Barra de energía de Machaque cargado"] = {
297689,
297701,
},
["Ha aportado a la plataforma de lanzamiento"] = {
297702,
},
["AOE Kill Credit: Launch Pads"] = {
297703,
},
["Aportar piezas de repuesto (20) - Plataforma de lanzamiento 1"] = {
297704,
},
["Ventana de construcción: Plataforma de lanzamiento 1"] = {
297705,
},
["Aportar piezas de repuesto (20) - Plataforma de lanzamiento 2"] = {
297707,
},
["Aportar piezas de repuesto (20) - Plataforma de lanzamiento 3"] = {
297708,
},
["Aportar piezas de repuesto (20) - Plataforma de lanzamiento 4"] = {
297709,
},
["Aportar piezas de repuesto (20) - Plataforma de lanzamiento 5"] = {
297710,
},
["Aportar piezas de repuesto (20) - Plataforma de lanzamiento 6"] = {
297711,
},
["Aportar piezas de repuesto (20) - Plataforma de lanzamiento 7"] = {
297712,
},
["Ventana de construcción: Plataforma de lanzamiento 2"] = {
297714,
},
["Ventana de construcción: Plataforma de lanzamiento 3"] = {
297715,
},
["Ventana de construcción: Plataforma de lanzamiento 4"] = {
297716,
},
["Ventana de construcción: Plataforma de lanzamiento 5"] = {
297717,
},
["Ventana de construcción: Plataforma de lanzamiento 6"] = {
297718,
},
["Ventana de construcción: Plataforma de lanzamiento 7"] = {
297719,
},
["Esposas del subyugador"] = {
297721,
297722,
},
["Placas para pezuñas de paso ligero"] = {
297729,
299712,
301412,
},
["Mochila cohete de Pernoxidado"] = {
297735,
1299345,
},
["Zancos acuáticos de pescador"] = {
297744,
297871,
299583,
},
["Llamado del kritch"] = {
297802,
},
["Disparar arma tecnológica"] = {
297805,
},
["Ahogándose"] = {
297806,
298037,
370021,
},
["Aumentar puntuación"] = {
297815,
},
["Géiser del Vacío"] = {
297819,
},
["Pegote tóxico"] = {
297821,
297913,
298223,
1319270,
},
["Void Crash [DNT]"] = {
297824,
297827,
297828,
297830,
},
["Machaque enrollado"] = {
297825,
297826,
},
["Chispa potente"] = {
297831,
297832,
297836,
297851,
301947,
301949,
304047,
},
["Herramientas de ladrones encantadas"] = {
297833,
},
["Ola tóxica"] = {
297834,
},
["Carne limpia"] = {
297837,
297839,
388952,
388953,
},
["Confrontando la locura"] = {
297838,
},
["Armonizado con el Vacío"] = {
297840,
},
["Ordenamiento"] = {
297842,
297848,
303166,
},
["Confronta la locura"] = {
297845,
},
["Invocar P.O.G.O"] = {
297847,
},
["Orbes de cristalium"] = {
297849,
},
["Disparo de chatarra fundida"] = {
297853,
297855,
},
["Invocar cañón de chatarra"] = {
297856,
},
["Saeta de chatarra"] = {
297858,
},
["Explotador de Apaleanalgas"] = {
297860,
297974,
},
["Ráfaga de adrenalina"] = {
297863,
},
["Círculo punteado"] = {
297864,
297865,
},
["¡Atrápame!"] = {
297867,
297881,
},
["Invocar Ub3r-Espiral"] = {
297870,
},
["Listo para atrapar"] = {
297874,
},
["Injerto de Mobius"] = {
297876,
297877,
297878,
298838,
},
["Invocar bestias de carne"] = {
297879,
},
["Energía efervescente"] = {
297882,
297883,
297899,
},
["Aura de fase de camino"] = {
297888,
},
["Entrenamiento de cachorro"] = {
297889,
},
["Propulsor de nado"] = {
297890,
297891,
},
["Lanzamiento de esponja"] = {
297894,
},
["Corazón maldito"] = {
297898,
297900,
297907,
342239,
342252,
343416,
343421,
},
["Pulverizador desinfectante"] = {
297901,
297904,
298133,
},
["Final Decree Visual"] = {
297905,
},
["Naga oculto"] = {
297906,
},
["Contemplar ataque"] = {
297908,
},
["Stand Alone Decree Visual"] = {
297915,
},
["Obey or Suffer Decree Visual"] = {
297916,
},
["Deferred Sentence Decree Visual"] = {
297917,
},
["Form Ranks Decree Visual"] = {
297918,
},
["Repeat Performance Decree Visual"] = {
297919,
},
["Recuerdo de las val'kyr"] = {
297921,
},
["Barrera de percebes"] = {
297923,
},
["Anhelo"] = {
297934,
304260,
},
["Recuerdos dolorosos"] = {
297937,
304267,
324831,
326824,
326833,
327432,
},
["Saturación del Vacío"] = {
297939,
},
["Preparar arpón"] = {
297940,
},
["Anulador de circuitos remoto"] = {
297941,
},
["[DNT] Ping Bee"] = {
297943,
298015,
},
["El jugador sale del calabozo"] = {
297946,
},
["[DNT] Send Event: Fly In"] = {
297948,
297949,
},
["Aliado perezoso"] = {
297950,
},
["Lanzamiento castigador"] = {
297953,
297955,
297956,
297957,
297958,
306071,
},
["Cancelar pegote tóxico"] = {
297954,
},
["Proyección del Vacío"] = {
297959,
1299284,
},
["Invocar decretos"] = {
297960,
},
["Infestación de locura"] = {
297962,
},
["Devorar armamentos de Obleron"] = {
297966,
},
["Invocar escolta kyriano"] = {
297967,
297968,
},
["Eye of Fire Scene (DNT)"] = {
297973,
},
["Varita de inundación"] = {
297977,
},
["[DNT] Seat Preparation"] = {
297978,
},
["8.2 - Mission - Darkmoon Faire - Contest - Cooldown"] = {
297979,
},
["Medidor de ahogo"] = {
297980,
303051,
303232,
},
["Ataque de arcadas"] = {
297982,
},
["Decreto: Palabra final"] = {
297984,
},
["Devorador de Obleron"] = {
297988,
},
["Acuerdo de celeridad"] = {
297989,
297994,
298016,
},
["Aplastamiento devastador"] = {
297990,
297992,
},
["Acuerdo de versatilidad"] = {
297991,
297993,
297999,
},
["Acuerdo de maestría"] = {
297995,
298001,
298002,
},
["Posición del jugador"] = {
297996,
297997,
},
["Marcar a Rupert y a Brok"] = {
297998,
},
["Kill Credit - Brok"] = {
298004,
},
["Petrolera Municipal de la Ciudad de Mecalópolis"] = {
298007,
},
["Acuerdo de golpe crítico"] = {
298009,
298010,
298011,
},
["Explosión fría"] = {
298014,
},
["Ping Passenger 1"] = {
298019,
322439,
},
["Lanzamiento inverso de silla de montar 3"] = {
298023,
},
["Ping Passenger 3"] = {
298024,
},
["Apalear presa"] = {
298026,
},
["Cierre de tenazas"] = {
298029,
},
["Velo de la reina"] = {
298030,
},
["Tracking Quest Complete - Weapon - Special Delivery"] = {
298032,
},
["Toque del Abismo"] = {
298033,
299243,
},
["Trigger Tracking Quest"] = {
298035,
},
["Tracking Quest Complete - Weapon - Double Barrel"] = {
298036,
},
["Tracking Quest Complete - Weapon - Lightning Zap"] = {
298038,
},
["Tracking Quest Complete - Weapon - Super Collider"] = {
298039,
},
["Tracking Quest Complete - Weapon - Bolt Thrower"] = {
298040,
},
["8.2 Missions - Horde - Troops Unlocked"] = {
298041,
},
["8.2 Missions - Alliance - Troops Unlocked"] = {
298042,
},
["Candado ley arcano"] = {
298047,
298565,
298654,
298657,
298659,
},
["Runibloque arcano"] = {
298048,
298598,
298661,
298663,
298665,
300496,
300857,
300927,
302286,
304095,
},
["Aumento de corriente"] = {
298054,
298055,
298056,
298057,
},
["Teletransporte al último piso"] = {
298058,
},
["Disenchanting (DNT)"] = {
298065,
},
["Jeff Test"] = {
298066,
},
["Proyección holográfica"] = {
298067,
339778,
438103,
1226711,
1237355,
},
["Piedra de hogar de digitalización holográfica"] = {
298068,
299411,
},
["Poder resplandeciente"] = {
298072,
},
["Mirada del depredador"] = {
298073,
298075,
},
["Icor goteante"] = {
298077,
298087,
298100,
298102,
298103,
299095,
305225,
305227,
},
["Rayo caótico"] = {
298079,
},
["Invocar a Shaw"] = {
298089,
},
["Formar filas - Aura de seguridad oculta"] = {
298090,
},
["Cancelar Mantener invocaciones"] = {
298091,
298406,
298498,
305506,
305921,
},
["Plato nuevo"] = {
298096,
},
["Machaque de robot chatarra"] = {
298098,
},
["Small Fire (Cosmetic) (Smaller)"] = {
298099,
},
["Combatiendo incendios"] = {
298101,
},
["Géiser inestable"] = {
298106,
},
["Bunny Kill"] = {
298108,
},
["Sellador bentónico"] = {
298109,
},
["Jabalina"] = {
298110,
298113,
298114,
},
["Orbe mareal"] = {
298111,
298115,
298116,
},
["Apagando incendios"] = {
298118,
},
["Orbes de relámpagos"] = {
298119,
298120,
298121,
298132,
},
["Autoteletransporte de pringue"] = {
298126,
},
["Refugio de pringuebot"] = {
298127,
},
["Aura de saetas tronaescarcha"] = {
298128,
},
["Nuevo plato"] = {
298129,
303242,
},
["Dispositivo de transferencia de protocolo"] = {
298134,
},
["Gallina cohete de emergencia"] = {
298136,
299099,
374206,
374207,
},
["Caja de batalla"] = {
298137,
},
["Insignia de la Resistencia de Pernoxidado"] = {
298138,
298151,
420222,
},
["Requisas de Pernoxidado"] = {
298140,
},
["Subrutina: Optimización"] = {
298141,
299464,
306242,
},
["Zin'antida"] = {
298142,
298143,
298144,
},
["Ping Squirt Bot"] = {
298145,
298216,
},
["Poción de batalla de agilidad superior"] = {
298146,
298729,
298730,
298731,
},
["Poción de batalla de intelecto superior"] = {
298152,
298741,
298742,
298743,
},
["Poción de batalla de aguante superior"] = {
298153,
298747,
298748,
298749,
},
["Poción de batalla de fuerza superior"] = {
298154,
298750,
298751,
298752,
},
["Poción de piel de acero superior"] = {
298155,
298734,
298735,
298736,
},
["Tentáculo insensibilizador"] = {
298156,
},
["Poción de reconstitución"] = {
298157,
298737,
298738,
298740,
},
["Energías en fuga"] = {
298159,
298171,
298214,
298236,
298322,
298323,
},
["[DNT] Sausage Tracking"] = {
298162,
303207,
},
["Parálisis paracorazones"] = {
298164,
},
["Cancelar Poderío esmeralda parcial"] = {
298165,
},
["Cancelar Poderío esmeralda completo"] = {
298166,
},
["Égida de las profundidades"] = {
298168,
298169,
298174,
298186,
298353,
298503,
299237,
299238,
299239,
299240,
299273,
299275,
304693,
},
["Dispositivo de generación de eco explosivo"] = {
298175,
},
["On Abandon, Clean up RP"] = {
298176,
},
["Conversación: Fuerzas naga"] = {
298177,
},
["Datos de eco explosivo"] = {
298179,
298203,
},
["Invocar a Maestro manitas Sobrechispa"] = {
298181,
},
["Ub3r-Módulo: P.O.G.O."] = {
298188,
298255,
},
["Ub3r-Módulo: Ub3r-Espiral"] = {
298189,
298257,
},
["Encontraste al príncipe Erazmin"] = {
298190,
},
["Ub3r-Módulo: Cañón de chatarra"] = {
298191,
298256,
},
["Espacio de lucha"] = {
298194,
298195,
354030,
},
["Invertir mente"] = {
298201,
},
["¡Corran, múrlocs!"] = {
298206,
},
["Protocolo de transferencia"] = {
298208,
},
["Arrojar veneno"] = {
298209,
331842,
},
["Comprimir veneno"] = {
298210,
},
["Cubierto de cartas"] = {
298211,
},
["Descarga fangosa"] = {
298212,
338011,
339925,
},
["Un amigo enorme"] = {
298217,
298361,
},
["Controlador de decretos"] = {
298218,
},
["Volando"] = {
298219,
309444,
309467,
315352,
315411,
333872,
355544,
356465,
434138,
434140,
434910,
446870,
455561,
455566,
455570,
455575,
455581,
455603,
455605,
455607,
},
["8.2 Professions - REUSE ME"] = {
298224,
},
["Poción de proximidad potenciada"] = {
298225,
298726,
298727,
298728,
},
["Efecto de congelación de visión"] = {
298226,
},
["Vision Arc Area Trigger"] = {
298227,
},
["Eye Stalker Cosmetic"] = {
298230,
},
["Summon Prisoners (DNT)"] = {
298232,
326231,
},
["Invocar a la almirante Garrick"] = {
298233,
},
["Invocar guardián de Cork"] = {
298234,
},
["Summon Henry Garrick (DNT)"] = {
298235,
},
["Partida gigante"] = {
298237,
303827,
},
["Interactuar (Invocar simetría)"] = {
298239,
},
["Disfraz de ogro"] = {
298241,
},
["Líquido de incubación"] = {
298242,
298306,
298314,
},
["Untalent Raid"] = {
298243,
},
["Viaje de Simetría"] = {
298248,
},
["Symmetry - Player (Reverse Cast)"] = {
298249,
},
["¡Mejora!"] = {
298253,
},
["Tierra calma"] = {
298254,
},
["Llevar un cubo de basura"] = {
298258,
310961,
},
["Decreto: Sentencia suspendida"] = {
298260,
},
["Decreto: Formen filas"] = {
298261,
},
["Decreto: En soledad"] = {
298262,
},
["Decreto: Obedezcan o sufran"] = {
298263,
},
["Inmunidad a pegote tóxico"] = {
298264,
},
["Aguas tranquilizadoras"] = {
298265,
},
["Sueños lúcidos"] = {
298268,
298318,
298321,
298324,
298325,
298327,
298328,
298329,
298330,
298331,
298332,
298333,
298334,
298337,
298339,
298343,
298373,
298404,
298405,
299058,
299371,
299373,
304501,
304632,
304633,
352779,
353477,
358122,
},
["Piedra gigante"] = {
298272,
},
["Preparar tridente"] = {
298276,
},
["Mirmidón naga"] = {
298291,
},
["Descalificado"] = {
298293,
326160,
328807,
392728,
},
["Vínculo de Maretista"] = {
298294,
},
["Small Fire (Cosmetic) (Smaller) (Duration Short)"] = {
298299,
},
["Corrientes prestas"] = {
298311,
304910,
},
["Cancel Auras"] = {
298313,
298315,
330759,
},
["Poción de determinación focalizada"] = {
298317,
298744,
298745,
298746,
},
["Lanza cargada"] = {
298320,
298422,
298425,
300605,
301078,
321009,
321034,
321088,
322137,
324663,
328462,
328463,
328466,
333887,
334207,
342652,
},
["KRISPYR"] = {
298326,
},
["[DNT] Chowdown Vision"] = {
298335,
},
["Moco bioluminiscente"] = {
298336,
},
["Corrientes raudas"] = {
298341,
},
["Aplastar robot"] = {
298345,
},
["Explosión de las mareas"] = {
298356,
},
["Recuerdos de sueños lúcidos"] = {
298357,
298376,
298377,
299300,
299302,
299304,
299305,
299372,
299374,
300120,
303399,
303412,
},
["Luz bioluminiscente"] = {
298358,
298494,
299332,
},
["Ping Followers to Finish"] = {
298359,
},
["Conducir gigante"] = {
298362,
},
["Arrojar caparazón"] = {
298364,
},
["Impacto de espíritu"] = {
298366,
},
["Mollie"] = {
298367,
},
["Send Event - Group Splits Up"] = {
298374,
},
["Agregar afijo de piedra angular: Segador"] = {
298378,
},
["[DNT] Reset Chowdown"] = {
298392,
},
["Indulgencia oscura"] = {
298394,
372972,
},
["Invocar al príncipe Erazmin"] = {
298395,
},
["Advertir a los jugadores sobre Ejecutar decretos"] = {
298401,
},
["Advertir a los jugadores sobre Arrebato fanático"] = {
298402,
},
["Llegada del apoyo"] = {
298403,
},
["Fuerza imprudente"] = {
298407,
298409,
298444,
298445,
298448,
298449,
298450,
299375,
299377,
302917,
302932,
304038,
},
["Choose to be Disloyal [DNT]"] = {
298408,
},
["Speak with Thrall Kill Credit [DNT]"] = {
298410,
},
["Poder de la esencia"] = {
298423,
},
["Huevo estallado"] = {
298426,
},
["Savia viva"] = {
298429,
302659,
},
["Salpicadura amniótica"] = {
298430,
298435,
298443,
298458,
298465,
302049,
305246,
305248,
307253,
},
["Genialidad del maquinista"] = {
298431,
298433,
300693,
300718,
300761,
300762,
300769,
300770,
},
["Barra de energía de Ola tóxica"] = {
298432,
298434,
},
["Restauración oceánica"] = {
298437,
298438,
298512,
298515,
300786,
},
["Multiplicador de fuerzas"] = {
298439,
298440,
300690,
300691,
300788,
300795,
300801,
300802,
300809,
300893,
355782,
1244443,
1244446,
},
["Protegido por Gazlowe"] = {
298451,
},
["Fuerza desatada"] = {
298452,
298453,
298455,
298456,
298457,
299321,
299322,
299323,
299324,
299376,
299378,
},
["Protegido por el Maestro manitas Sobrechispa"] = {
298454,
},
["Ataque aéreo de Gazlowe"] = {
298460,
},
["Ataque aéreo"] = {
298467,
1239831,
1269682,
},
["Pulverizador de pintura: Naranja"] = {
298469,
},
["[DNT] Arcane State"] = {
298470,
},
["Pulverizador de pintura: Azul"] = {
298471,
},
["Engendración de crías de Espiral Profundo"] = {
298472,
},
["Gota de cascada"] = {
298474,
},
["Remove Gossip from Self [DNT]"] = {
298476,
},
["Casco trogg 2"] = {
298478,
300625,
},
["Arma chatarra trogg 1"] = {
298479,
},
["Arma chatarra trogg 2"] = {
298480,
},
["Arma chatarra trogg 3"] = {
298481,
},
["Casco trogg 3"] = {
298482,
},
["Thrown Trash Impact(MDE)"] = {
298483,
},
["Ataque aéreo de Sobrechispa"] = {
298487,
},
["Invocar a Genn"] = {
298489,
302562,
302563,
},
["Mantener invocación: Asalto de Maretista"] = {
298492,
},
["Apresurar resguardo ancestral"] = {
298496,
},
["Maretista asegurada"] = {
298500,
303750,
},
["Destruyendo catapulta"] = {
298501,
},
["[DNT] Ping Kalec 4"] = {
298507,
},
["Agotamiento eterno"] = {
298508,
298509,
},
["Toxina mental aqiri"] = {
298510,
298514,
315973,
},
["Stage 2 Area Trigger Loc 1 [DNT]"] = {
298517,
},
["Stage 2 Area Trigger Loc 1 Cancel [DNT]"] = {
298518,
},
["Bendición del Vuelo Azur"] = {
298519,
},
["Stage 2 Area Trigger Loc 2 [DNT]"] = {
298520,
},
["Stage 2 Area Trigger Loc 2 Cancel [DNT]"] = {
298521,
},
["Descamación del criadero"] = {
298522,
298525,
298526,
},
["Stage 2 Area Trigger Loc 3 [DNT]"] = {
298523,
},
["Stage 2 Area Trigger Loc 3 Cancel [DNT]"] = {
298524,
},
["Boiling Cauldron Phase Aura (DNT)"] = {
298530,
},
["Líder del enjambre"] = {
298532,
},
["¡Por el enjambre!"] = {
298533,
},
["Transformar: Kalecgos"] = {
298537,
},
["Drenar resguardo ancestral"] = {
298539,
300205,
300334,
300365,
300491,
302031,
302032,
302497,
303456,
303692,
},
["Enemigos derrotados"] = {
298540,
},
["[DNT] Ping Ebonhorn"] = {
298546,
},
["Incubadora masiva"] = {
298548,
304347,
305347,
},
["Prison Cell Visuals"] = {
298549,
},
["Abrazo del dragón"] = {
298556,
},
["Reverberaciones persistentes"] = {
298561,
},
["Fisura rajante"] = {
298562,
},
["Temblores violentos"] = {
298563,
},
["Poder del dividemundos"] = {
298564,
298568,
},
["Energizar resguardo ancestral"] = {
298567,
},
["Alma drenada"] = {
298569,
335550,
339251,
},
["Arma chatarra trogg 4"] = {
298570,
},
["Sobrecalentamiento"] = {
298571,
299085,
},
["Tormenta tectónica"] = {
298572,
},
["Lanza congelada"] = {
298574,
299222,
299235,
299414,
356414,
},
["Larry Test Polymorph Centaur"] = {
298575,
},
["Resonancia térrea"] = {
298576,
298578,
},
["Drenar resguardo"] = {
298577,
},
["Finalizar excavación"] = {
298579,
},
["Sacudir los cimientos"] = {
298581,
298582,
338252,
338266,
385513,
385514,
},
["Burnout Visuals"] = {
298586,
},
["Mount Construction Tracking Quest 1 (no Phase Shift)"] = {
298589,
},
["Embate totémico"] = {
298590,
},
["Aguijonero resplandeciente"] = {
298594,
298595,
305337,
305404,
},
["Mirada de Zharessa"] = {
298599,
299413,
},
["El Crisol de Llamas"] = {
298601,
298603,
298604,
298605,
},
["Arcane Ritual (DNT)"] = {
298608,
},
["Aura eléctrica"] = {
298612,
},
["Determinación focalizada"] = {
298614,
},
["Runa vantus: Comandante abisal Sivara"] = {
298622,
298629,
},
["Runa vantus: El Palacio Eterno"] = {
298625,
298639,
298647,
298648,
},
["Runa vantus: Radiancia de Azshara"] = {
298631,
298640,
},
["Runa vantus: Behemoth de Aguasnegras"] = {
298632,
298642,
},
["Runa vantus: Lady Aspafresno"] = {
298633,
298643,
},
["Runa vantus: Orgozoa"] = {
298635,
298644,
},
["Runa vantus: La corte de la reina"] = {
298636,
298645,
},
["Runa vantus: Za'qul, Presagista de Ny'alotha"] = {
298637,
298646,
},
["Save Baine Credit [DNT]"] = {
298638,
},
["Marea de restauración"] = {
298641,
305451,
},
["Charco corrupto"] = {
298649,
},
["Kill Credit: Attrition"] = {
298652,
298653,
298673,
},
["Redirigiendo energía"] = {
298655,
1277898,
},
["Posición defensiva"] = {
298670,
420508,
},
["Piezas de repuesto gratis"] = {
298678,
},
["[DNT] Channel Necro Directed"] = {
298679,
},
["Crear cangrejo"] = {
298684,
},
["Armonía termal"] = {
298685,
},
["Absorber fluidos"] = {
298689,
},
["Cadenas de servidumbre"] = {
298691,
298701,
298704,
298770,
},
["Bendición de Ahune"] = {
298692,
},
["Hackeo"] = {
298693,
304630,
},
["Electrocución de espiralero"] = {
298695,
},
["Coilbearer Zap Visual"] = {
298696,
},
["Elemental corrupto"] = {
298697,
299447,
},
["Vision of Perfection - DPS/Tank Test"] = {
298698,
},
["Vision of Perfection - healer Test"] = {
298699,
},
["Detector de metales"] = {
298700,
},
["Generador arrastracorrientes"] = {
298703,
},
["Credit Counter"] = {
298708,
},
["Asesino cazador derrotado"] = {
298709,
},
["Dispositivo de oxigenación complementario"] = {
298710,
},
["Listo con cubo"] = {
298711,
},
["[DNT] Unearthing"] = {
298714,
},
["Kill Credit - Ritual Complete"] = {
298715,
},
["Bramido vigorizante"] = {
298719,
},
["[DNT] Skeleton Break"] = {
298720,
},
["Polvo crepuscular"] = {
298721,
342886,
},
["Encantamiento de las mareas"] = {
298722,
},
["Actualiza las interacciones del jugador después de 1 s"] = {
298724,
},
["Invocar a Theronar"] = {
298733,
},
["Dragón atacado"] = {
298753,
},
["Ataque de dragón"] = {
298755,
},
["Sobrecarga de Terremoto"] = {
298765,
},
["Invocar enemigo"] = {
298766,
301790,
},
["Derrumbe de montañas"] = {
298767,
381726,
},
["Pisotón dominador"] = {
298774,
},
["General Trigger 50 to Theronar"] = {
298779,
},
["Target Dummy"] = {
298784,
},
["Resguardo de azerita"] = {
298785,
298802,
298805,
299681,
299682,
299683,
300065,
300066,
300067,
302929,
302930,
302931,
},
["Orbes arcanos"] = {
298787,
385971,
385974,
386544,
387691,
396817,
},
["Phantasma astral"] = {
298789,
},
["Ópalo oscuro versátil"] = {
298794,
},
["[DNT] Drowned Spirit"] = {
298795,
},
["Espinela de arenas movedizas"] = {
298796,
},
["Pasa marina magistral"] = {
298797,
},
["Lapislázuli de lava mortal"] = {
298798,
},
["Ojo de leviatán de fuerza"] = {
298799,
},
["Ojo de leviatán de agilidad"] = {
298800,
},
["Ojo de leviatán de intelecto"] = {
298801,
},
["Secreto de la llama viva"] = {
298803,
},
["Invocar montones de carne"] = {
298804,
298809,
298817,
},
["Consumido por la llama"] = {
298806,
298810,
298811,
298813,
422641,
},
["Fingir muerte con animaciones especiales"] = {
298807,
328382,
},
["Ataque de dragón - Teletransporte"] = {
298808,
},
["[DNT] Objective 01 Participation"] = {
298812,
298814,
},
["[DNT] Ping Spirits"] = {
298815,
},
["[DNT] Credit - Objective 01"] = {
298818,
},
["Profanar resguardo"] = {
298822,
298824,
298825,
298868,
},
["Dispositivo de antigravedad de emergencia"] = {
298823,
},
["Otorga ánima a Krelun"] = {
298827,
},
["Krelun"] = {
298828,
},
["Conversión del Vacío"] = {
298829,
},
["Ataque de dragón - completo"] = {
298830,
},
["Deslizamiento eléctrico"] = {
298833,
298849,
298881,
298882,
298888,
298889,
298890,
},
["Finalizar recorrido"] = {
298834,
298944,
299125,
},
["Frasco de las mareas superior"] = {
298836,
298842,
298843,
298845,
},
["Frasco de las profundidades insondables superior"] = {
298837,
298846,
298847,
298848,
},
["Frasco del horizonte vasto superior"] = {
298839,
298850,
298851,
298852,
},
["Frasco de la resaca superior"] = {
298841,
298853,
298854,
298855,
},
["Tentáculos azotadores"] = {
298856,
298857,
298866,
312258,
},
["Resguardo profanado"] = {
298858,
},
["Frasco místico superior"] = {
298859,
},
["Caldero místico superior"] = {
298860,
298861,
298862,
298863,
298864,
},
["Simulador oceánico"] = {
298869,
},
["Rasgatormentas"] = {
298870,
},
["Sujetando chamán"] = {
298871,
306322,
306323,
306324,
306325,
},
["Llanto quejumbroso"] = {
298872,
298876,
},
["BfA 8.2 Patch Quest Launch"] = {
298879,
},
["Gina Cableado - Tomando notas"] = {
298880,
},
["Clave del clarividente"] = {
298883,
},
["Regalo del clarividente"] = {
298884,
},
["Invocación del clarividente"] = {
298885,
},
["Mythos del clarividente"] = {
298886,
},
["Ultimátum del clarividente"] = {
298887,
},
["Llamarada consumidora"] = {
298891,
298905,
298963,
},
["Fauces crepitantes"] = {
298893,
},
["Temp Scene (DNT)"] = {
298896,
},
["Arranque forzado"] = {
298897,
299112,
},
["¡A rodar!"] = {
298898,
298900,
465611,
},
["Light Fog (DNT)"] = {
298899,
},
["Aspecto necrótico"] = {
298906,
306095,
},
["Vientos de la resistencia"] = {
298910,
},
["Choque fundido"] = {
298911,
},
["Regreso al Templo Oscuro: Reproducir película"] = {
298916,
},
["Joyatrón 7000"] = {
298926,
298930,
},
["Molienda de zin'antida en masa"] = {
298927,
},
["Identificar amigo/enemigo"] = {
298928,
},
["Tinta bermellón"] = {
298929,
},
["Activar la Forja del Corazón de Azeroth"] = {
298931,
},
["Enchufando"] = {
298933,
},
["Aspecto elemental"] = {
298934,
},
["Invocar guardián de Ralia"] = {
298937,
},
["Sellar barrera de fuego"] = {
298939,
},
["Lanzadescargas"] = {
298940,
298942,
},
["Marcar a Rupert y a Ralia"] = {
298941,
},
["Chasquido de garras"] = {
298945,
},
["Atropellamiento"] = {
298946,
298947,
298957,
},
["Disfraz de K'thir económico"] = {
298948,
},
["Resistencias electromagnéticas"] = {
298950,
},
["Vendaval envolvente"] = {
298951,
},
["Oblación ígnea"] = {
298952,
},
["Frenesí de bestias"] = {
298954,
},
["Buceador de fallas"] = {
298955,
},
["Erupción cáustica"] = {
298956,
358058,
358059,
358060,
372045,
373927,
395363,
449033,
449034,
449037,
1290154,
},
["Recolectando…"] = {
298962,
298967,
298987,
300844,
300845,
300846,
},
["Pristy - Advice - Polite (JDA)"] = {
298964,
},
["Caparabélico endurecido"] = {
298966,
298968,
},
["Pristy - Advice - Angry (JDA)"] = {
298970,
},
["Cinemática de introducción de Nazjatar"] = {
298972,
298976,
299078,
299079,
299081,
},
["Sostener a Richter"] = {
298973,
},
["Speak with Nathanos Kill Credit [DNT]"] = {
298977,
},
["Christy - Advice - Polite (JDA)"] = {
298980,
},
["Christy - Advice - Angry (JDA)"] = {
298981,
},
["Prince - Advice - Polite (JDA)"] = {
298982,
},
["Prince - Advice - Angry (JDA)"] = {
298983,
},
["UsarParado"] = {
298986,
},
["Cielo ahogado"] = {
298988,
},
["Profundidades clamantes"] = {
298989,
298990,
},
["Piedra de alquimista abisal"] = {
298995,
},
["Piedra de alquimista aplastante"] = {
298996,
},
["Piedra de alquimista ascendido"] = {
298997,
},
["Musleras de osmenita"] = {
298998,
},
["Musleras de osmenita reforzadas"] = {
298999,
},
["Musleras de osmenita a rayas"] = {
299000,
},
["Faja de osmenita"] = {
299001,
},
["Faja de osmenita reforzada"] = {
299002,
},
["Faja de osmenita a rayas"] = {
299003,
},
["Anteojos sintéticos abisales"] = {
299004,
},
["Anteojos sintéticos A5C-3N-D1D0"] = {
299005,
},
["Anteojos sintéticos A5C-3N-D1D0 cargados"] = {
299006,
},
["Gafas girapiñones abisales"] = {
299007,
},
["Gafas girapiñones A5C-3N-D1D0"] = {
299008,
},
["Gafas girapiñones A5C-3N-D1D0 cargadas"] = {
299009,
},
["Bifocales biónicos abisales"] = {
299010,
},
["Bifocales biónicos A5C-3N-D1D0"] = {
299011,
},
["Bifocales biónicos A5C-3N-D1D0 cargados"] = {
299012,
},
["Ópticas ortogonales abisales"] = {
299013,
},
["Ópticas ortogonales A5C-3N-D1D0"] = {
299014,
},
["Ópticas ortogonales A5C-3N-D1D0 cargadas"] = {
299015,
},
["Aro de ojo de leviatán"] = {
299016,
},
["Aro de ojo de leviatán aplastante"] = {
299017,
},
["Aro de ojo de leviatán ascendido"] = {
299018,
},
["Botas de cuero dragadas"] = {
299019,
},
["Botas dragadas reforzadas."] = {
299020,
},
["Botas dragadas a rayas"] = {
299021,
},
["Leotardos de cuero dragados"] = {
299022,
},
["Leotardos dragados reforzados."] = {
299023,
},
["Leotardos dragados a rayas"] = {
299024,
},
["Botas de petrascamas"] = {
299025,
},
["Botas de petrascamas reforzadas"] = {
299026,
},
["Botas de petrascamas a rayas"] = {
299027,
},
["Grebas de petrascamas"] = {
299028,
},
["Grebas de petrascamas reforzadas"] = {
299029,
},
["Grebas de petrascamas a rayas"] = {
299030,
},
["Guantes de tejido marino dorado"] = {
299031,
},
["Guantes de tejido marino reforzados"] = {
299032,
},
["Guantes de tejido marino a rayas"] = {
299033,
},
["Calzones de tejido marino dorado"] = {
299034,
},
["Calzones de tejido marino reforzados"] = {
299035,
},
["Calzones de tejido marino a rayas"] = {
299036,
},
["A rodar"] = {
299037,
299043,
337294,
388810,
405950,
},
["Reset Choice Quest [DNT]"] = {
299040,
},
["Anulación de circuito sináptico"] = {
299042,
},
["Construction - Gears Visual - Flame Turret"] = {
299044,
},
["Construction - Gears Visual - Launch Pad"] = {
299045,
},
["Chorro de fuego"] = {
299046,
299048,
325512,
325513,
325514,
327800,
328060,
328061,
328139,
328140,
328142,
328143,
328148,
328149,
328150,
328152,
328154,
328155,
328251,
328300,
328303,
328304,
328307,
375898,
375899,
375934,
376248,
378130,
378131,
378132,
396769,
396770,
396771,
414154,
450399,
473054,
1217030,
},
["Subrutina: Desfragmentación"] = {
299047,
},
["Corazón de la Forja"] = {
299049,
299050,
},
["Scene Linger (DNT)"] = {
299052,
305665,
306153,
306288,
344301,
344303,
344385,
344934,
354006,
357533,
361474,
},
["Análisis de trayectoria"] = {
299053,
299054,
},
["Subrutina: Recalibración"] = {
299062,
299064,
},
["Ojo observador"] = {
299066,
},
["Encantar aguas"] = {
299068,
299069,
299272,
},
["Demora de escena"] = {
299070,
},
["Abandonar M:56043"] = {
299071,
299073,
299074,
},
["Adelantarse"] = {
299077,
},
["[DNT] 8.1.5 Outland Shadowmoon Valley Hotfix for Kul Tiran Netherwing Rep Bug WOW8-91333 (ELM)"] = {
299082,
},
["Relámpago arácnido"] = {
299086,
},
["Sorprendentemente efectivo"] = {
299087,
},
["Llamar"] = {
299089,
299094,
302141,
303223,
303224,
303759,
303797,
303799,
303801,
342166,
342167,
342187,
342196,
343417,
343420,
343422,
343423,
448010,
468399,
1223627,
1232309,
1261697,
1261702,
},
["Control territorial"] = {
299090,
},
["Vuelo a Revendreth"] = {
299092,
344599,
},
["Cortador cantaespín"] = {
299100,
},
["Varita de absorción"] = {
299101,
},
["Avance hacia la izquierda"] = {
299103,
},
["Generador de agujero de gusano: Kul Tiras"] = {
299105,
},
["Generador de agujero de gusano: Zandalar"] = {
299106,
},
["Avance hacia la derecha"] = {
299113,
},
["Avance hacia adelante"] = {
299114,
473844,
},
["Abandonar M:56044"] = {
299116,
299117,
299118,
},
["Vuelo a Bastión"] = {
299119,
344595,
},
["Vuelo a Maldraxxus"] = {
299120,
334503,
344589,
},
["Vuelo a Ardenweald"] = {
299121,
344600,
},
["Speak with Lor'themar Credit [DNT]"] = {
299122,
},
["20% Wrapper - Rustbolt Rebellion"] = {
299123,
},
["5% Wrapper - Rustbolt Rebellion"] = {
299124,
},
["Disfraz de robot del mercado negro"] = {
299126,
},
["Radio del mercado negro encriptada"] = {
299127,
299128,
300275,
},
["Futuro alternativo"] = {
299129,
},
["NRG-100 Interact Creature Visuals"] = {
299130,
},
["Invocar monociclo de Iziar"] = {
299132,
},
["Conducir modelo W"] = {
299134,
},
["Anim Replacement - Gnome Bar"] = {
299136,
},
["Escanear bancos de datos"] = {
299140,
299143,
},
["GLOBAL - Hide Players (DNT)"] = {
299141,
322722,
},
["Inmune"] = {
299144,
327177,
347865,
1310611,
},
["Scenario Complete"] = {
299154,
},
["Pacificador de Mecalópolis"] = {
299158,
},
["Mecanoaraña chataforjada"] = {
299159,
},
["Excluir punto de nube de humo"] = {
299160,
299162,
},
["[DNT] Conversation: Ebonhorn"] = {
299161,
},
["Condition Aura - The Dragon's Spine"] = {
299163,
},
["Arcana inestable"] = {
299165,
299166,
382055,
1232900,
},
["Pulso de plasma"] = {
299167,
},
["Machaque de arena"] = {
299169,
},
["Resistor de Pernoxidado"] = {
299170,
},
["Combinar jaleas"] = {
299176,
299177,
},
["Conducto del Vacío"] = {
299180,
299181,
299215,
299216,
299217,
299226,
299265,
299266,
},
["Visión de N'Zoth"] = {
299184,
306114,
307237,
307254,
308880,
1243106,
1243114,
},
["Excluir punto de carga de mecaciclo"] = {
299185,
299187,
},
["Aumento de aventurero experimental"] = {
299186,
299536,
299537,
},
["Impasible"] = {
299189,
331036,
},
["Arremetida del campeón"] = {
299190,
299191,
299195,
299197,
},
["Hoja pulverizadora"] = {
299192,
},
["Poder de la neblina"] = {
299196,
},
["Explosión de capacitador"] = {
299198,
},
["Calibrar modo de vuelo"] = {
299199,
},
["Soldador de plasma"] = {
299201,
299210,
},
["_JKL - ChangeVehicleTest - Ride"] = {
299202,
},
["Pacto de los Kyrian"] = {
299204,
299294,
},
["Pacto de los Venthyr"] = {
299205,
299295,
},
["Pacto de los Noctifeéricos"] = {
299206,
299351,
},
["Pacto de los Necroseñores"] = {
299207,
},
["Tonqueluchas"] = {
299208,
299209,
299211,
},
["Visión del Vacío"] = {
299218,
299225,
299227,
299234,
299278,
302419,
1220978,
1221016,
1231432,
1233380,
},
["[DNT] Objective 02 Participation"] = {
299228,
299229,
},
["[DNT] Rune Tracker"] = {
299230,
299233,
},
["[DNT] Check Runes"] = {
299231,
},
["[DNT] Credit - Objective 02"] = {
299232,
},
["Cosmético - Influencia del conducto del vacío"] = {
299244,
},
["Limpieza de Cancelar auras"] = {
299245,
},
["[DNT] Carry Weapons"] = {
299247,
},
["¡Obedezcan!"] = {
299251,
},
["¡Marchen!"] = {
299252,
303480,
305387,
305399,
},
["¡En compañía!"] = {
299254,
},
["¡En soledad!"] = {
299255,
305365,
},
["Poción de acción viva draénica"] = {
299260,
},
["Cosmetic - SitGround and Drink Breakable (Kaja Cola)"] = {
299262,
},
["Aura de montar vehículo"] = {
299263,
},
["Sanción"] = {
299276,
},
["Rostizado"] = {
299284,
401533,
},
["Fundido a negro de desplazamiento temporal"] = {
299285,
},
["Placas para pezuñas alivianadas con monel"] = {
299291,
},
["Desgarro espacial."] = {
299306,
299307,
299309,
299310,
302731,
302732,
302770,
302778,
302780,
302864,
302910,
302982,
302983,
},
["Trozo del Vacío"] = {
299327,
299394,
299395,
299401,
},
["[DNT] Keg Tapping"] = {
299339,
},
["Pacto de los Señores de la muerte"] = {
299352,
},
["Octoagarre"] = {
299379,
},
["Victory Scene (DNT)"] = {
299380,
},
["¡… y un tiburón también!"] = {
299381,
},
["Nimbo galvanizado"] = {
299388,
299389,
},
["Fog Cloud [DNT]"] = {
299390,
},
["Llamado del fuego"] = {
299391,
338303,
378255,
1259712,
},
["Llamado de los relámpagos"] = {
299392,
},
["Llamado de la tierra"] = {
299393,
},
["Burning Embrace"] = {
299396,
},
["[DNT] Hivemother Rep Turn-In"] = {
299397,
299398,
299399,
303685,
},
["[DNT] Drone Rep Turn-In"] = {
299402,
299403,
299404,
303704,
},
["[DNT] Honey Bee Rep Turn-In"] = {
299405,
299406,
299407,
303709,
},
["[DNT] Queen Rep Turn-In"] = {
299408,
299409,
299410,
303707,
},
["Sombras resonantes"] = {
299412,
299435,
},
["Espiral cargada"] = {
299415,
299416,
299417,
301689,
301691,
301692,
456617,
456619,
},
["Llamado del océano"] = {
299418,
299421,
299427,
299555,
},
["Salir del humo"] = {
299420,
},
["Deslizamiento eléctrico desde el humo"] = {
299422,
},
["Tromba gélida"] = {
299423,
299424,
299425,
299426,
299532,
300552,
300553,
300554,
300555,
300556,
392493,
392496,
392498,
1223020,
1223021,
1223024,
},
["Fallo: ¡Error de servo!"] = {
299431,
},
["Fallo: ¡Error de inhibidor!"] = {
299432,
},
["Pisotón furioso"] = {
299434,
299806,
299807,
440448,
},
["Fallo: ¡Error crítico!"] = {
299437,
},
["Decreto protegido"] = {
299440,
},
["Cosmetic - Chef's Hat visual for Ogres"] = {
299441,
},
["Totem Of Concealment Area Trigger Cancel [DNT]"] = {
299442,
},
["Escudo repulsor"] = {
299443,
396964,
},
["Gafas de ezzzpectador"] = {
299445,
},
["[DNT] Despawn Stalker"] = {
299446,
},
["Desguazador"] = {
299449,
299450,
},
["Subrutina: Reparaciones de emergencia"] = {
299453,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
