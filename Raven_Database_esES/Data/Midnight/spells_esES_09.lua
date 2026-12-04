local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "esES" then return end

local spells = {
["Magia de línea Ley"] = {
181056,
},
["Falla de línea Ley"] = {
181057,
224760,
224761,
224762,
233023,
233091,
233092,
},
["Entrenamiento de duelo definitivo"] = {
181062,
},
["Llamar a esbirros"] = {
181063,
199817,
},
["Cloaked Shadowraider Visual"] = {
181064,
},
["Ver asaltantes de las sombras"] = {
181065,
181066,
},
["Drenando"] = {
181068,
314021,
325737,
326971,
326975,
333584,
352909,
360930,
365614,
469376,
},
["Cubil de los Durmientes"] = {
181069,
},
["Brebaje volátil de Reshad"] = {
181070,
181071,
},
["Corazón de roble"] = {
181072,
},
["Defensa de los antiguos reyes"] = {
181074,
},
["Invocar a Koda"] = {
181076,
},
["Drenar Luna sangrienta"] = {
181077,
},
["Poza sombría"] = {
181079,
181082,
},
["Poza ígnea"] = {
181080,
186559,
},
["Poza infecta"] = {
181081,
186560,
254463,
},
["Gran piedra con runas"] = {
181083,
},
["Estandarte de la Horda de Hierro ensangrentado"] = {
181084,
},
["Calaverete"] = {
181086,
},
["Salud de la Luna sangrienta"] = {
181087,
},
["Baliza de la Legión"] = {
181088,
254757,
},
["Encounter Event"] = {
181089,
},
["Reliquia de Ogrópolis Arcana"] = {
181095,
},
["Salud del jefe de la Luna sangrienta"] = {
181097,
},
["Marca de fatalidad"] = {
181099,
184073,
423583,
423584,
427216,
},
["Tracking Quest - Ruins of Kra'nak"] = {
181101,
181117,
},
["Erupción de la marca"] = {
181102,
190477,
},
["Encounter Spawn"] = {
181113,
},
["Pulso de choque de conducción"] = {
181114,
185806,
186762,
187052,
},
["Púa de fatalidad"] = {
181116,
181119,
181122,
189717,
},
["Ataque"] = {
181120,
187082,
336774,
364089,
},
["6.1 - Garrison - Jukebox - Jukebox Build Completion World State Set"] = {
181124,
183082,
},
["Teluur Spawn In Visual"] = {
181130,
},
["Traslación de fase"] = {
181138,
1218142,
1218148,
1220674,
1220679,
1228169,
1235054,
1235101,
1235102,
},
["Gaur Spawn In Visual"] = {
181139,
},
["Poder arco iris"] = {
181140,
},
["Invocar a Ribalimpia"] = {
181142,
},
["Trampa infecta"] = {
181152,
181153,
239663,
239665,
},
["Erupción de arena"] = {
181157,
},
["Tras la pista de la Piedramar: conversación con ciudadano A"] = {
181164,
},
["Arenas resonantes"] = {
181167,
},
["Gogg'nathog Spawn In Visual"] = {
181169,
},
["Arenas inestables"] = {
181177,
393043,
},
["Fleshsear Spawn In Visual"] = {
181181,
},
["Fleshsear Spawn in Finished"] = {
181182,
},
["Salpicadura de arena"] = {
181183,
},
["Fel Streak Targeting Periodic Trigger"] = {
181184,
},
["Fel Streak Targeting"] = {
181185,
183420,
},
["Annihilon Spawn In Visual"] = {
181186,
},
["Llamas infernales viles"] = {
181191,
181192,
},
["Reconquista Faronaar: explosión del portal de la Legión"] = {
181199,
},
["Arúspice oscuro"] = {
181207,
},
["Claro de residuos"] = {
181209,
},
["Cable de gancho"] = {
181211,
},
["Pedido rápido: búnker enano"] = {
181215,
},
["Taxi: Lion's Watch to Aktar's Post"] = {
181216,
},
["Pedido rápido: molino de guerra"] = {
181217,
},
["Portal a Azsuna"] = {
181218,
241132,
296901,
},
["Pedido rápido: envío del jardín"] = {
181219,
181220,
},
["Pedido rápido: envío de la mina"] = {
181221,
181222,
},
["Portal de la Legión"] = {
181223,
183212,
184696,
191891,
201133,
201137,
201144,
236679,
236709,
236791,
238669,
239569,
245234,
},
["Taxi: Vol'mar to Aktar's Post"] = {
181225,
},
["Colisión atronadora"] = {
181227,
187030,
211083,
},
["Pedido rápido: laboratorio de alquimia"] = {
181228,
181229,
181507,
},
["Pedido rápido: forja"] = {
181230,
181231,
181520,
},
["Pedido rápido: estudio de encantamiento"] = {
181232,
181233,
181524,
},
["Pedido rápido: taller de ingeniería"] = {
181234,
181235,
181525,
},
["Pedido rápido: dependencias del escriba"] = {
181236,
181237,
181519,
},
["Pedido rápido: tenderete de gemas"] = {
181238,
181239,
181522,
},
["Pedido rápido: peletería"] = {
181240,
181241,
181518,
},
["Pedido rápido: emporio de sastrería"] = {
181242,
181243,
181521,
},
["Pedido rápido: sagrario del gladiador"] = {
181244,
},
["Pedido rápido: puesto comercial"] = {
181245,
181246,
},
["Tras la pista de la Piedramar: conversación al llegar Farondis"] = {
181247,
},
["Nar'thalas ha caído: conversación sobre el tormento de Farondis"] = {
181248,
},
["Pedido rápido: taller gnómico"] = {
181249,
},
["Pedido rápido: taller goblin"] = {
181250,
},
["Órdenes de completar misión"] = {
181253,
},
["Implosión de diablillo vil"] = {
181255,
229051,
229054,
237716,
},
["Fuego fatuo del túmulo"] = {
181258,
181259,
},
["Spirit Aura"] = {
181260,
},
["TARGETING - Has Soul Link Aura"] = {
181262,
},
["Salpicadura de marea"] = {
181265,
181267,
181450,
181452,
},
["Crear piedra del conocimiento"] = {
181271,
},
["Aparición de Reshad"] = {
181272,
181279,
},
["Aparición de Percy"] = {
181273,
181278,
},
["Desbloquear \"Wrath of the Lich King\""] = {
181277,
},
["Desbloquear \"The Shattering\""] = {
181280,
},
["Furia vil"] = {
181282,
182601,
1235034,
1235048,
1235049,
},
["Reventar el tren"] = {
181287,
183148,
},
["Summon Ariok 1"] = {
181289,
},
["Crisol abisal"] = {
181290,
},
["Flujo vil"] = {
181292,
},
["Flujo vil potenciado"] = {
181293,
},
["Deglutir"] = {
181295,
189862,
},
["Runas explosivas potenciadas"] = {
181297,
},
["Manos oprimentes"] = {
181299,
319558,
319567,
319585,
319589,
319639,
333710,
333712,
333713,
333714,
342691,
},
["Manos arrastrantes"] = {
181300,
},
["Hearthstone Flavor"] = {
181304,
},
["Ráfaga explosiva"] = {
181306,
181324,
256101,
256105,
256128,
},
["Machaque infecto"] = {
181307,
181345,
},
["Spirit Form - Targeting Aura"] = {
181309,
},
["Abisalmente vacío: teletransporte de repuesto para PJ de Kayn Furia de las Sombras"] = {
181318,
},
["Weather Test"] = {
181319,
181320,
1219653,
1257561,
},
["Fuerza recta"] = {
181328,
181337,
181352,
181911,
},
["Mundos pasados: aura de guardián de Illidan Tempestira"] = {
181329,
},
["Mundos pasados: invocar a Illidan Tempestira"] = {
181330,
},
["Invocar aceite añejo"] = {
181332,
181333,
181334,
},
["Summon Ariok 2"] = {
181336,
},
["Invocar corrupción rezumante"] = {
181342,
},
["Proyectado astralmente"] = {
181343,
},
["Test - Clear Spirit Targeting Aura"] = {
181344,
},
["Flagelo lacerante"] = {
181346,
288516,
308938,
311748,
},
["Pistola lanzaganchos"] = {
181347,
},
["Mordisco hambriento"] = {
181348,
},
["BH Ambush!"] = {
181350,
},
["Combo de guja"] = {
181354,
},
["Puño energizado"] = {
181355,
},
["Estocada de guja"] = {
181358,
183377,
},
["Estallido masivo"] = {
181359,
183376,
263345,
365680,
365681,
365682,
369184,
369268,
},
["Invocar a emboscador"] = {
181360,
291396,
},
["Reacción volátil"] = {
181365,
181370,
181371,
240884,
252172,
252174,
252185,
},
["Nota encontrada"] = {
181373,
},
["Ruina encontrada"] = {
181376,
},
["Santuario encontrado"] = {
181377,
},
["Abalanzamiento inestable"] = {
181378,
181379,
181380,
},
["Sudario de Kil'jaeden"] = {
181381,
181754,
},
["Luz reveladora"] = {
181382,
181387,
181707,
},
["Colmillo de maná"] = {
181383,
209515,
209516,
},
["Escrito encontrado"] = {
181384,
},
["Pellizco en la pierna"] = {
181386,
},
["Luz de revelación"] = {
181388,
181389,
181764,
181766,
182506,
182508,
215385,
215386,
433919,
},
["Infusión de línea Ley"] = {
181392,
},
["Pulverizador de sal"] = {
181393,
228890,
},
["Llamada del Alto Señor"] = {
181395,
},
["Furia de la Piedramar"] = {
181402,
197936,
},
["La cabeza de la serpiente: conversación final de Farondis"] = {
181404,
},
["6.1 Pet Battles - Pet Supplies (Traveler's)"] = {
181405,
},
["Esencia bruñida poderosa"] = {
181415,
},
["Esencia de acero forjado poderosa"] = {
181416,
},
["Esencia de veracero poderosa"] = {
181417,
},
["Esencia de tejido de maleficio poderosa"] = {
181418,
},
["Amplificador de taladita poderoso"] = {
181419,
},
["Cristal de arma poderoso"] = {
181420,
187494,
},
["Tarot embrujado poderoso"] = {
181421,
187495,
},
["Kit ajustador de alcance de precisión"] = {
181422,
},
["Lentes octogonales de Oglethorpe"] = {
181423,
},
["Gemido desconcertante"] = {
181426,
},
["Ha recibido daño"] = {
181432,
},
["Tormenta del infierno vil"] = {
181434,
181557,
181563,
181566,
181567,
181571,
181572,
181961,
},
["Tajo de barrido"] = {
181437,
181548,
181549,
181550,
181554,
181890,
197002,
208582,
334329,
334614,
334615,
334618,
392734,
404945,
},
["Exceso de maná"] = {
181438,
181439,
},
["¡Ariok está aquí!"] = {
181440,
181441,
},
["Toque resonante"] = {
181442,
},
["Tempestad lunar"] = {
181445,
181446,
181448,
181449,
298992,
298993,
},
["Invocar aliado antárbol"] = {
181447,
},
["Darkmoon Tonk Achievement Spell"] = {
181451,
},
["Tridente de almas"] = {
181454,
},
["Retirar tridente"] = {
181456,
210231,
},
["Desaparición de la visión de Azshara"] = {
181460,
},
["Cavitación"] = {
181461,
189009,
189964,
247415,
247416,
247417,
292079,
292083,
292084,
416154,
416157,
},
["Flagelo vil"] = {
181462,
181463,
238618,
250701,
250703,
},
["Gemido espantoso"] = {
181466,
215693,
221117,
221120,
329430,
329862,
455012,
},
["Lágrimas congeladas"] = {
181468,
181469,
},
["Confundir"] = {
181470,
},
["Kill Credit: Spoke with BH Ghost Chief"] = {
181472,
},
["Maldecir alma"] = {
181473,
},
["Núcleo expuesto"] = {
181477,
181479,
219102,
219104,
269898,
269899,
360409,
360412,
366514,
366556,
366608,
366609,
367224,
1224760,
1246761,
},
["Invocar a Malfurion"] = {
181481,
181853,
185825,
189996,
191653,
202555,
},
["Conversation - Reshad Ruin"] = {
181482,
},
["10 Ring Toss Win Spell"] = {
181484,
},
["La aflicción de Cenarius: conversación"] = {
181485,
},
["Aflicción maldita"] = {
181486,
},
["Conversation - Reshad Note"] = {
181487,
187297,
},
["Conversation - Reshad Shrine"] = {
181489,
},
["A vueltas con la Piedramar: conversación"] = {
181490,
},
["Eye Spawn Spell"] = {
181493,
},
["Botón de pistola de gancho"] = {
181497,
},
["Estela de destrucción"] = {
181498,
181499,
183876,
184578,
184617,
184687,
210913,
210916,
234807,
234808,
247419,
247432,
247440,
254201,
},
["Semilla de destrucción"] = {
181501,
181508,
181515,
210879,
210896,
247437,
247438,
},
["Aumento de oscuridad"] = {
181504,
181509,
231817,
247915,
},
["Test - Inflict Shadow Damage"] = {
181514,
},
["Asalto furioso"] = {
181516,
},
["Aprender Colega ogro"] = {
181523,
},
["Seguidor: Fen Tao"] = {
181526,
},
["Desafiar a la muerte"] = {
181528,
187034,
},
["Aprender Ornitólogo"] = {
181529,
},
["Aprender Bestezuela"] = {
181530,
},
["Aprender Mecanoaficionado"] = {
181531,
},
["Aplastamiento de marea"] = {
181535,
},
["Rocketeer, Basic Aura"] = {
181537,
},
["Wanderluster, Basic Aura"] = {
181538,
},
["Powermonger, Basic Aura"] = {
181539,
},
["Khadgar Intro Convo"] = {
181544,
187989,
},
["Escudo de caos"] = {
181545,
},
["Fase 3: puerto"] = {
181546,
224997,
},
["Soltar"] = {
181547,
186672,
198413,
198420,
285498,
285683,
285711,
290293,
330923,
330924,
346202,
356358,
361520,
361527,
363134,
363158,
377135,
426657,
426814,
},
["¡Glorioso encantamiento!"] = {
181551,
},
["Influenciado por el sha"] = {
181552,
},
["Invocar emperatriz"] = {
181556,
},
["Invocar goblin confundido por las esporas"] = {
181558,
},
["Mirada de Sargeras"] = {
181559,
233457,
258068,
},
["Crear envío: Torre de magos"] = {
181564,
181565,
181677,
},
["Desbloquear \"Heart of Pandaria\""] = {
181570,
},
["Arrastre de ancla"] = {
181573,
},
["Desbloquear \"A Siege of Worlds\""] = {
181575,
},
["Desbloquear \"Stormwind\""] = {
181576,
},
["Desbloquear \"High Seas\""] = {
181577,
},
["Desbloquear \"Ironforge\""] = {
181578,
},
["Desbloquear \"Cold Mountain\""] = {
181579,
},
["Desbloquear \"Night Song\""] = {
181580,
},
["Desbloquear \"Gnomeregan\""] = {
181581,
},
["Grito bramante"] = {
181582,
},
["Desbloquear \"Tinkertown\""] = {
181583,
},
["Desbloquear \"Exodar\""] = {
181584,
},
["Desbloquear \"Curse of the Worgen\""] = {
181585,
},
["Desbloquear \"Orgrimmar\""] = {
181586,
},
["Desbloquear \"War March\""] = {
181587,
},
["Desbloquear \"Undercity\""] = {
181588,
},
["Desbloquear \"Thunder Bluff\""] = {
181589,
},
["Desbloquear \"Mulgore Plains\""] = {
181590,
},
["Desbloquear \"Zul'Gurub Voodoo\""] = {
181591,
},
["Desbloquear \"The Zandalari\""] = {
181592,
},
["Remove Players from Death Phase"] = {
181595,
},
["Desbloquear \"Silvermoon\""] = {
181596,
},
["Mirada de Mannoroth"] = {
181597,
181617,
},
["Desbloquear \"Rescue the Warchief\""] = {
181598,
},
["Desbloquear \"Way of the Monk\""] = {
181599,
},
["Desbloquear \"Song of Liu Lang\""] = {
181600,
},
["Desbloquear \"Angelic\""] = {
181601,
},
["Desbloquear \"Ghost\""] = {
181602,
},
["Desbloquear \"Mountains\""] = {
181603,
},
["Desbloquear \"Magic\""] = {
181604,
},
["Desbloquear \"The Black Temple\""] = {
181605,
},
["Desbloquear \"Invincible\""] = {
181607,
},
["Desbloquear \"Karazhan Opera House\""] = {
181609,
},
["Desbloquear \"The Argent Tournament\""] = {
181611,
},
["Vigor de la Luz"] = {
181618,
181619,
181620,
},
["Sanador legítimo"] = {
181621,
181622,
181623,
},
["Transmutar: fuego hechicero en tierra hechicera"] = {
181625,
},
["Invocar espíritu de sangre"] = {
181626,
},
["Transmutar: fuego hechicero en aire hechicero"] = {
181627,
},
["Transmutar: fuego hechicero en agua hechicera"] = {
181628,
},
["Transmutar: agua hechicera en tierra hechicera"] = {
181629,
},
["Transmutar: agua hechicera en aire hechicero"] = {
181630,
},
["Transmutar: tierra hechicera en aire hechicero"] = {
181631,
},
["Transmutar: tierra hechicera en fuego hechicero"] = {
181632,
},
["Transmutar: aire hechicero en fuego hechicero"] = {
181633,
},
["Transmutar: agua hechicera en fuego hechicero"] = {
181634,
},
["Transmutar: tierra hechicera en agua hechicera"] = {
181635,
},
["Transmutar: aire hechicero en agua hechicera"] = {
181636,
},
["Transmutar: aire hechicero en tierra hechicera"] = {
181637,
},
["Escrito sobre elementos hechiceros"] = {
181638,
},
["Transmutar: sangre salvaje"] = {
181643,
},
["Piedra del viento"] = {
181647,
},
["Piedra de la tierra"] = {
181648,
},
["Piedra de las aguas"] = {
181649,
},
["Piedra del fuego"] = {
181650,
},
["Escrito de las piedras elementales"] = {
181651,
},
["Misión de exploración"] = {
181652,
456918,
},
["Desbloquear \"Lament of the Highborne\""] = {
181654,
},
["Desbloquear \"Faerie Dragon\""] = {
181655,
},
["Desbloquear \"Totems of the Grizzlemaw\""] = {
181656,
},
["Desbloquear \"Mountains of Thunder\""] = {
181657,
},
["Desbloquear \"Darkmoon Carousel\""] = {
181658,
},
["Desbloquear \"Shalandis Isle\""] = {
181659,
},
["Aparición de desterrado ilusorio"] = {
181660,
},
["Pydarter - Costume Scale"] = {
181661,
},
["Conversation - BH Chief Ghost On Enter"] = {
181664,
},
["Abalanzamiento vil"] = {
181670,
181674,
181675,
239780,
239783,
},
["Visiones de Kilrogg"] = {
181672,
181673,
181680,
181681,
181682,
184282,
188440,
189037,
},
["Conversation - Visions of Kilrogg"] = {
181676,
},
["Lanzador infernal"] = {
181678,
},
["Cancel Kilrogg Scene"] = {
181685,
},
["Invocar explorador"] = {
181686,
183448,
205485,
205487,
248474,
},
["Teletransporte a escaleras"] = {
181687,
244451,
},
["Kill Credit and Cleanup - Ally"] = {
181691,
},
["Residuo ígneo"] = {
181694,
185686,
191452,
},
["Residuo infecto"] = {
181695,
185687,
191451,
},
["Ritual del Despertar"] = {
181703,
181850,
},
["Liberar cría"] = {
181704,
},
["Disfraz de Kvaldir"] = {
181705,
193226,
},
["Entereza salvaje"] = {
181706,
},
["Mirada de Helira"] = {
181709,
},
["Event - Ariok To Guard Eye Cave"] = {
181713,
},
["Desbloquear gramola de la ciudadela"] = {
181715,
},
["Cancelar guardaespaldas de Ariok"] = {
181716,
},
["Summon Ariok 4"] = {
181727,
},
["Buscador vil"] = {
181735,
181736,
181738,
181792,
181793,
427688,
434404,
438973,
},
["Item - Monk WoD PvP Windwalker 4P Bonus"] = {
181742,
},
["Entereza de Xuen"] = {
181744,
},
["Copa de Gul'dan"] = {
181745,
181761,
181763,
},
["Detonación vil"] = {
181748,
183353,
184537,
193610,
200619,
202473,
211464,
212551,
250169,
1216538,
1290812,
},
["Event - Ariok Sees Ritual Site"] = {
181755,
},
["Rescatar cachorro sable de la noche"] = {
181756,
},
["Aparición de glóbulo de sangre vil"] = {
181757,
},
["Huella demoníaca"] = {
181760,
},
["Larry Test Polymorph - Iskar - Outcast"] = {
181762,
},
["Cámara SELFI"] = {
181765,
286166,
},
["Filtro de boceto"] = {
181767,
},
["Iskar Transform FX"] = {
181768,
},
["Conversation - Ariok and Angry Spirits"] = {
181771,
},
["Filtro blanco y negro"] = {
181773,
},
["Botín: pista \"Ghost\""] = {
181774,
},
["Cancelar cámara SELFI"] = {
181775,
257752,
262340,
355384,
385092,
1226562,
1231661,
},
["Angry Spirit Visual"] = {
181776,
},
["Furia de la Crematoria2"] = {
181777,
},
["Filtro de muerte"] = {
181779,
},
["Tanaan Wave Event: Summon Scene 3"] = {
181780,
},
["Cosmetic - Reshad's Vision"] = {
181784,
},
["Recicla, por favor"] = {
181786,
181787,
},
["Farol de Helira"] = {
181790,
},
["Transformación - guerrero digno"] = {
181794,
},
["Escena de vídeo final de Azsuna"] = {
181797,
181798,
},
["Fuerza de las Sombras"] = {
181799,
181838,
181839,
181841,
181847,
181849,
182112,
213503,
213506,
261659,
308914,
},
["Responder"] = {
181800,
},
["Radiancia fantasmal"] = {
181823,
},
["Corrupción fantasmal"] = {
181824,
187990,
},
["Conducto vil"] = {
181827,
181864,
184452,
185297,
185298,
187998,
188438,
190426,
190429,
190430,
},
["Cadena de relámpagos viles"] = {
181832,
241198,
},
["Hacerte una foto"] = {
181842,
257754,
262332,
385090,
1226560,
1231358,
},
["Invocar draco Alazur"] = {
181843,
},
["Invocar a Elothir"] = {
181855,
},
["Invocar a Koda Zarpacerada"] = {
181856,
},
["Destruyendo armamento"] = {
181858,
181859,
},
["Botín: pista \"Totems of the Grizzlemaw\""] = {
181866,
},
["Devorar energía"] = {
181868,
186575,
186577,
},
["Ilusión: Infusión Sagrada"] = {
181870,
},
["_JKL Transform Suppression Test"] = {
181872,
},
["Escape de las Sombras"] = {
181873,
},
["Hablar con Elalrea"] = {
181877,
},
["Invocar a Nyandra"] = {
181879,
},
["Marcha de Reshad"] = {
181882,
},
["Juego de mejora de objetivos SELFI"] = {
181883,
},
["Cámara SELFI Mk. II"] = {
181884,
},
["Cañones gronns montados desactivados"] = {
181891,
},
["Tromba de bombas viles"] = {
181892,
181893,
181894,
},
["Inquisición oscura"] = {
181899,
181900,
181901,
181902,
181903,
181904,
},
["General Trigger 1 to DPS Add"] = {
181916,
},
["General Trigger 1 to Healer Add"] = {
181919,
},
["General Trigger 1 to Tank Add"] = {
181920,
},
["Deflagración infecta"] = {
181921,
},
["Fase de suelo"] = {
181923,
},
["Veta de combustible"] = {
181931,
181932,
182003,
182668,
185283,
},
["Sagrario santo"] = {
181933,
181944,
},
["Explosión de escoria vil"] = {
181945,
181947,
202590,
},
["Canalizar Drenaje de alma"] = {
181946,
},
["Tormenta del infierno vil potenciada"] = {
181948,
181951,
181954,
189279,
189280,
189281,
},
["Vigilia del guardián"] = {
181949,
181950,
347680,
},
["Vientos fantasmales"] = {
181953,
181956,
181957,
182017,
182082,
182691,
185752,
185757,
187037,
187038,
187041,
},
["Abrazo de Sargeras"] = {
181958,
181960,
},
["Tajo corruptor"] = {
181962,
},
["Objetivo de Haz de alma"] = {
181967,
},
["Reanimación oscura"] = {
181969,
331605,
331607,
},
["Unidad de contención"] = {
181970,
182151,
},
["Destruir icor"] = {
181971,
181972,
},
["Eliminar energía del alma"] = {
181976,
},
["Torre destruida 1"] = {
181978,
218618,
224901,
224902,
},
["Nave de desenlace VFX"] = {
181979,
},
["Aumento"] = {
181981,
182144,
413420,
},
["Restos oscuros"] = {
181982,
},
["En la arena"] = {
181983,
203793,
301501,
340413,
},
["Reprensión duradera"] = {
181984,
182034,
182035,
},
["Guardián duradero"] = {
181986,
},
["GJC"] = {
181995,
},
["Iniciar misión: Nueva mercancía"] = {
181996,
182175,
},
["Bomba de fuego"] = {
181999,
182005,
182281,
182516,
183821,
188697,
188698,
188699,
190377,
245316,
256375,
256377,
256381,
257006,
257008,
263167,
263176,
263177,
263178,
263179,
263378,
},
["Orbe inestable"] = {
182001,
185248,
185250,
187172,
303118,
303132,
},
["Mirada de Mannoroth potenciada"] = {
182006,
182011,
},
["Bomba de fuego volátil"] = {
182010,
182523,
182534,
},
["Aumento de salud máxima"] = {
182012,
},
["Saltar al charco"] = {
182013,
},
["Aparición de musicófono portátil"] = {
182015,
},
["Eye of Anzu Hidden Movement force canceling aura"] = {
182016,
},
["Limpieza de vientos fantasmales"] = {
182019,
},
["Aumentando"] = {
182021,
182139,
},
["Invocar al Jarl vagabundo"] = {
182023,
},
["Desaparición de explorador"] = {
182029,
},
["Sombras observadoras"] = {
182031,
185072,
185092,
189425,
},
["Invocar a Senegos"] = {
182037,
},
["Defensas desarmadas"] = {
182038,
209574,
209706,
248580,
248625,
266238,
321312,
427360,
},
["Sorprendido por un proyectil"] = {
182039,
},
["Buscador vil potenciado"] = {
182040,
182076,
182077,
182336,
},
["Destruir ataduras"] = {
182046,
193480,
193637,
},
["Sombras emergentes"] = {
182049,
182052,
299471,
299485,
},
["Carga de llamarada vil"] = {
182051,
182997,
184247,
190161,
},
["Carga completa"] = {
182055,
},
["Bola de escoria de fuego vil"] = {
182056,
},
["Calentamiento de final de Azsuna"] = {
182064,
},
["Embate descendente"] = {
182066,
182348,
182362,
182370,
186445,
186449,
187377,
},
["Explosión del intercambiador"] = {
182081,
},
["Fuerza de las Sombras potenciada"] = {
182084,
182085,
182086,
182088,
185080,
},
["¡Mano de Gul'dan lista!"] = {
182087,
},
["Protección de fuerza de las Sombras"] = {
182090,
},
["Canalizar corrupción vil"] = {
182091,
},
["Nova de corrupción"] = {
182092,
187638,
},
["Garras con costras"] = {
182096,
},
["Hechizo de prueba"] = {
182100,
199342,
242495,
263441,
291861,
292994,
342465,
},
["Lanzar Montar en dragón"] = {
182101,
},
["Test 422094"] = {
182102,
182103,
},
["Destruir farol de Helira"] = {
182107,
},
["Infiltrarse en Garm: eliminar disfraz de Kvaldir"] = {
182109,
},
["Tajo de la Legión"] = {
182110,
182136,
182146,
},
["Bendición de Elothir"] = {
182111,
},
["Fuerza persistente"] = {
182113,
},
["Obtener energía"] = {
182114,
185538,
193245,
200086,
201444,
223304,
},
["Secreto del veracero"] = {
182116,
},
["Frenesí vil"] = {
182118,
217975,
227913,
237307,
254293,
417641,
},
["Soldadura primigenia"] = {
182120,
},
["Peletería espiritual"] = {
182121,
},
["Tejeduría primigenia"] = {
182123,
},
["Explosión de cristal"] = {
182124,
396861,
},
["Espíritu bélico"] = {
182125,
},
["Cristal de enfoque infeccioso"] = {
182126,
},
["Talla de gemas primigenia"] = {
182127,
},
["Vínculo temporal"] = {
182129,
},
["Escupitajo de bilis"] = {
182132,
182134,
},
["Desdichado"] = {
182142,
},
["Golpe enfermizo"] = {
182145,
},
["Nube de inmundicia"] = {
182147,
},
["Descargas de peste"] = {
182150,
},
["Garras viles"] = {
182153,
183678,
184419,
190679,
190680,
213575,
239931,
239932,
245509,
259519,
420668,
420669,
432789,
472327,
1262015,
},
["Conversation - Eredar and Teron on Enter"] = {
182163,
},
["Scene: Teron Defeated"] = {
182164,
},
["Scene: Teron Defeated - Gorefiend Summon"] = {
182165,
},
["Scene: Teron Defeated - Liadrin Summon"] = {
182166,
},
["Scene: Teron Defeated - Yrel Summon"] = {
182167,
},
["Sangre de Mannoroth"] = {
182168,
182171,
420083,
},
["Descarga de Pirosombra"] = {
182172,
311622,
},
["Chakram vil"] = {
182173,
182178,
182198,
182200,
182202,
182216,
182244,
184874,
184941,
},
["Palabra - Sin zapatos"] = {
182176,
},
["Robar botas"] = {
182177,
},
["Escudo de Sanguino"] = {
182181,
},
["Paso de distorsión"] = {
182184,
1295631,
1295634,
1295637,
},
["Cuchilla de distorsión"] = {
182185,
},
["Conversation - Gorefiend Defeated"] = {
182186,
},
["Cachorro vil"] = {
182188,
184480,
},
["Cancel Gorefiend Scene"] = {
182190,
},
["Llamarada de fuego infernal"] = {
182191,
182192,
},
["Please Recycle!"] = {
182201,
},
["Demon Portal Visual"] = {
182206,
},
["Salto vil"] = {
182207,
182208,
182210,
183308,
233812,
},
["Siendo alcanzado por láseres"] = {
182211,
},
["Aura de prevención de Convocar"] = {
182213,
},
["Huida de Teron"] = {
182214,
},
["Test Grid"] = {
182215,
},
["Residuo de llamarada vil"] = {
182218,
},
["Interrumpir borrasca"] = {
182219,
},
["Portal a Vol'mar"] = {
182220,
},
["Spawn Gul'dan Visual"] = {
182221,
},
["Scene: Fel Cannon Explodes - Fel Cannon"] = {
182222,
},
["Scene: Fel Cannon Explodes"] = {
182223,
},
["Gul'dan Spire Cosmetic Channel Visual"] = {
182224,
},
["Gancho filohueso"] = {
182226,
},
["Portal a la Avanzada del León"] = {
182228,
},
["Please Recycle"] = {
182229,
182326,
},
["Manos imbuidas"] = {
182238,
182239,
182240,
},
["Luz entregadora"] = {
182241,
182242,
182243,
182479,
200294,
},
["Repeler las Sombras"] = {
182245,
182246,
182247,
},
["Alcance de la hoja noble"] = {
182248,
183306,
},
["Rompemaldiciones"] = {
182249,
},
["Encolerizador"] = {
182250,
},
["Reclamar justicia (en gran parte funciona)"] = {
182251,
},
["Activar portal"] = {
182252,
182253,
182256,
182260,
182261,
253909,
315118,
315119,
318094,
318095,
318096,
318097,
318098,
358845,
472482,
},
["Misión de rastreo - W1 - Iniciar ataque demoníaco"] = {
182254,
},
["Zap Mannoroth Visual"] = {
182258,
182259,
186648,
},
["P3 Transform"] = {
182263,
182264,
},
["Detección de trampas de cohete"] = {
182265,
},
["Retirar a Garona"] = {
182267,
},
["Destripar pez"] = {
182268,
},
["Quest Abandon Cleanup"] = {
182269,
},
["Scene Cancelled"] = {
182270,
},
["Power Color"] = {
182274,
},
["Sleeping Sleep - Leviathan Hatchling"] = {
182277,
},
["Poder liberado al establecer contacto"] = {
182282,
},
["Kill Credit: Destroyed Mortar"] = {
182283,
},
["Múrloc de las profundidades"] = {
182284,
},
["Hendida vil"] = {
182285,
188909,
387399,
387402,
387417,
},
["Transportar tablón"] = {
182286,
182301,
262418,
},
["Morgan Test 5"] = {
182288,
},
["Machaque abisal"] = {
182289,
185764,
206886,
206887,
238648,
238649,
251969,
251971,
314943,
1293959,
1293981,
},
["Gran deflagración vil"] = {
182291,
189069,
},
["Furia de la hoja"] = {
182294,
182296,
182505,
182507,
},
["Agarre preparado"] = {
182299,
182300,
182602,
182637,
182638,
182655,
215262,
245477,
347381,
},
["Item - Rogue WoD PvP Combat 4P Bonus"] = {
182303,
},
["Transportar barril de peste"] = {
182305,
327657,
},
["Supresión de Transformar JcJ puntuado"] = {
182306,
},
["A contraviento"] = {
182308,
},
["Disparo de Fuego Infernal"] = {
182309,
183813,
183919,
183920,
183947,
183955,
183957,
229997,
230005,
233881,
233882,
233952,
},
["Embestida voraz"] = {
182314,
182315,
},
["Ritual oscuro"] = {
182316,
253240,
306456,
306457,
306458,
308579,
309511,
309537,
309582,
309656,
309657,
322171,
322411,
322414,
455619,
455803,
455808,
1269285,
},
["6.2 - Tanaan Invasion - Boat Scene - Teleport Units"] = {
182317,
},
["Ayuda de Yrel"] = {
182318,
182319,
182320,
},
["Conversation - Yrel Off Bridge"] = {
182321,
},
["Conversation - Yrel Near Bleeding Hollow"] = {
182322,
},
["Heridas fantasmales"] = {
182323,
182324,
182325,
},
["¡Mrgggrrrll!"] = {
182327,
},
["Tormenta localizada"] = {
182333,
182334,
392400,
392917,
392918,
392919,
392920,
392921,
392922,
427404,
427439,
427455,
},
["Presencia demoníaca"] = {
182335,
200382,
},
["Mordisco infeccioso"] = {
182338,
195303,
337945,
373581,
},
["Tracking Quest - The Fel Forge"] = {
182339,
182340,
},
["Caparazón espinoso"] = {
182341,
182342,
195103,
195104,
219171,
219174,
298909,
298938,
369823,
369826,
457872,
457873,
},
["Flautín de la llama flameante"] = {
182346,
259875,
259892,
},
["Coral empalador"] = {
182347,
},
["Conversation - Yrel - Death of Rulkrik"] = {
182349,
},
["Conversation - Yrel - Death of Magril"] = {
182350,
},
["Conversation - Yrel Near Cultists"] = {
182351,
},
["Conversation - Yrel at the Gates"] = {
182353,
},
["_JKL Test Anim State Kit"] = {
182361,
},
["Aplicar aura: Alma atrapada"] = {
182364,
},
["Poder temerario"] = {
182367,
},
["Summon Naielle To Run To Hub"] = {
182368,
},
["Conversation - Naielle Attracts Player"] = {
182371,
},
["Vulnerabilidad a las llamas"] = {
182373,
376784,
},
["Conversation - Naielle At Hub"] = {
182374,
},
["Invocar a Crin de Noche - 1"] = {
182377,
},
["Invocar a Oldrin"] = {
182378,
},
["Invocar a Elalrea"] = {
182379,
},
["Palabra de angustia"] = {
182384,
},
["Forzar lanzamiento: Invocación"] = {
182385,
},
["Taxi: A - From Lion's Watch to Iron Front - JMC"] = {
182388,
},
["Nathanos abandona la isla"] = {
182411,
},
["Cosmetic - Shadowy Construct Death"] = {
182414,
},
["Equipo de entrenamiento"] = {
182422,
},
["Nathanos llega a la playa"] = {
182426,
},
["Training Gear Area Trigger"] = {
182432,
},
["Haz a portal"] = {
182435,
206576,
1271107,
},
["Transportado por Valk"] = {
182460,
},
["Flecha de peste"] = {
182463,
182465,
182466,
},
["Portal a la ciudadela"] = {
182464,
},
["Contaminar"] = {
182472,
203401,
223441,
1284257,
1284258,
1294930,
1294931,
1294932,
},
["Descarga de almas"] = {
182473,
182498,
260698,
260699,
264024,
329322,
357086,
426596,
1239732,
1247403,
1247404,
1294971,
1294972,
1311494,
1314108,
},
["Punto de agarre"] = {
182476,
182484,
222312,
275484,
286593,
309392,
324236,
347379,
352430,
404260,
413677,
439625,
441183,
441728,
1239130,
},
["Invocar a Oldrin (Caverna Alzaluna)"] = {
182482,
},
["Ralentizar glóbulo de sangre"] = {
182500,
},
["Llamada de la Legión"] = {
182510,
182511,
196977,
1237707,
1237710,
1242433,
1249771,
},
["Foto B.O.M.B.A."] = {
182512,
182563,
290843,
},
["Tormento retorcido"] = {
182513,
},
["Disfraz de oso corvino"] = {
182517,
192999,
},
["Úlcera rebosante"] = {
182524,
182525,
182528,
183532,
183533,
186847,
186853,
},
["Invocar a lady Liadrin"] = {
182527,
182538,
185877,
186059,
186076,
186141,
186249,
186280,
187343,
222622,
},
["Cadena con pinchos"] = {
182529,
},
["Digest Warning Aura"] = {
182530,
},
["Delirios oscuros"] = {
182535,
},
["Corrupción de Gul'dan"] = {
182537,
},
["Invocar a Sangrevalor"] = {
182539,
185878,
186060,
186077,
186250,
},
["Invocar a Sangre Colérica"] = {
182540,
185879,
186062,
186079,
186251,
},
["Invocar a Kelerun"] = {
182541,
},
["Haz de corrupción de Gul'dan"] = {
182542,
},
["Invocar a Mehlar"] = {
182543,
},
["Heridas contaminadas"] = {
182544,
182545,
},
["Saltar al objetivo actual"] = {
182558,
237347,
},
["Llamada de afligido"] = {
182561,
},
["Intro Convo"] = {
182564,
},
["Mordedura Arcana"] = {
182566,
232971,
},
["Llamada de Odyn"] = {
182568,
},
["Nube vaporosa"] = {
182571,
182579,
},
["Barrera elemental vil"] = {
182573,
},
["Fel Meteor"] = {
182577,
187129,
},
["Prisión lúcida"] = {
182578,
182581,
},
["Incineración vil"] = {
182582,
182588,
182595,
184630,
184839,
219395,
230333,
233798,
236608,
238985,
},
["La capitana Velapastrosa parte"] = {
182584,
},
["En busca del alma perdida: Forzar lanzamiento - Clonar objetivo"] = {
182586,
},
["Mantener invocación: Jarl vagabundo"] = {
182587,
},
["Incineración fijada"] = {
182589,
},
["Rastro de polvo de montura"] = {
182590,
270973,
},
["Firmar contrato"] = {
182592,
182593,
},
["Invocar acechador oscuro"] = {
182596,
184417,
},
["Invocar Caminasol"] = {
182598,
182613,
182614,
182615,
182616,
182617,
182624,
182683,
182684,
182685,
182686,
182687,
182688,
186159,
186161,
186162,
186163,
186177,
186178,
186179,
186180,
},
["Arrodillarse ante Helira"] = {
182599,
},
["Marcador de agarre"] = {
182612,
},
["Periódico de Calaverete"] = {
182625,
182626,
},
["Ayuda de Cenarion"] = {
182628,
},
["Kill Credit: Oronok at Hub"] = {
182630,
191457,
},
["Furia vil potenciada"] = {
182641,
},
["Destino oscuro"] = {
182644,
182659,
182664,
},
["Bala de cañón vil"] = {
182647,
199993,
200009,
203701,
203702,
234463,
234523,
234527,
234546,
234549,
241320,
241325,
242051,
},
["Consumo de magia"] = {
182657,
186562,
189215,
229714,
245000,
278326,
338834,
},
["Visión de invocación de barcos"] = {
182662,
},
["Aspecto de Ursol"] = {
182665,
},
["REUSE ME"] = {
182669,
298610,
356884,
},
["Inevitable"] = {
182670,
328934,
328935,
328936,
330182,
330217,
337783,
1280658,
},
["Invocar paladines"] = {
182673,
182674,
184627,
184705,
186152,
186172,
},
["Conversation - Flightmaster Shouts At Player"] = {
182676,
},
["Destruir cristal"] = {
182678,
},
["Una extraña cerveza"] = {
182681,
},
["Cadena demoníaca"] = {
182690,
182765,
201237,
201242,
201266,
226150,
226174,
226183,
226198,
226200,
},
["Núcleo infernal"] = {
182692,
188989,
363744,
363812,
363814,
},
["Detección de uso de plumas"] = {
182695,
},
["El cierraportales existe"] = {
182696,
},
["Desactivar el portal"] = {
182698,
183102,
},
["Golpe de pescado"] = {
182701,
},
["Infundir muerte"] = {
182710,
189736,
189738,
},
["Scene: Gul'dan Steals Cipher"] = {
182715,
},
["Scene: Gul'dan Steals Cipher - Gul'dan"] = {
182716,
},
["Omnibus fantasma"] = {
182718,
},
["Tierra de agarre"] = {
182719,
218238,
347374,
470173,
1294161,
1295675,
},
["Aspecto de Shakama"] = {
182723,
},
["Aspecto de Elune"] = {
182724,
},
["Embate de tripa"] = {
182728,
212878,
222239,
385531,
385691,
},
["Canalización de fuego de Gul'dan"] = {
182729,
},
["Cordón de cuerda rizado"] = {
182730,
226390,
},
["Invocar murciélagos carroñeros"] = {
182731,
},
["Carga primigenia"] = {
182732,
},
["Aturdimiento primigenio"] = {
182733,
},
["Tensar cuerda"] = {
182737,
226396,
},
["Scene: Gul'dan After Cyrukh Killed"] = {
182738,
},
["Rencor"] = {
182739,
224005,
226787,
335872,
335873,
384979,
384980,
384981,
},
["Flagelo primigenio"] = {
182741,
},
["Visión de invocación"] = {
182742,
},
["Agarrarse a búnker"] = {
182745,
},
["Soy una cuerda enrollada"] = {
182746,
},
["Cuerda hasta el suelo"] = {
182748,
184301,
},
["Conversación al llegar Picofiero"] = {
182751,
},
["Scene: Oronok Destroys Wall - H"] = {
182752,
},
["Scene: Oronok Destroys Wall - Oronok"] = {
182753,
190936,
190937,
190938,
},
["Escoltando a Roark"] = {
182755,
189973,
},
["Iluminar"] = {
182756,
287299,
292878,
294468,
294469,
294470,
382657,
417970,
417971,
431423,
},
["Tell Roark to Despawn"] = {
182757,
},
["Scene: Gul'dan At Finale"] = {
182766,
},
["Scene: Gul'dan At Finale - Gul'dan"] = {
182767,
},
["Fijación espantosa"] = {
182769,
},
["Ping Roark: Docks Flavor"] = {
182771,
},
["Ping Roark: Grapple Flavor"] = {
182772,
},
["Armamento pesado"] = {
182773,
},
["Vanguardia de Wrynn"] = {
182775,
},
["Prototipo de Sentencia"] = {
182776,
},
["Perdiendo vapor"] = {
182777,
},
["Delirios"] = {
182778,
182780,
245050,
},
["Perder vapor"] = {
182779,
},
["Luz"] = {
182782,
446065,
1265531,
1270211,
1284936,
1313973,
218349,
218358,
234294,
234783,
234929,
237246,
243893,
279610,
299685,
419658,
426766,
444346,
444419,
445876,
446053,
},
["Infernal drenado"] = {
182784,
},
["Cuerda de Roark"] = {
182785,
},
["Ping Roark: Use the Grapple"] = {
182786,
},
["Rugido primigenio"] = {
182789,
305894,
355417,
355418,
397096,
},
["Invocar a víctima de Roark"] = {
182790,
},
["Crédito de Sentencia"] = {
182792,
182793,
182796,
},
["Salpicadura de espíritus"] = {
182794,
},
["Destrozo primigenio"] = {
182795,
},
["Teletransporte a la montaña"] = {
182799,
182800,
},
["Puerta abisal"] = {
182802,
},
["_JKL Test Item In Spell Cast"] = {
182810,
},
["Cata de espíritus"] = {
182811,
},
["Envejecer espíritus"] = {
182812,
},
["Veneno de sangrepiedra"] = {
182815,
},
["RESUE_182816"] = {
182816,
},
["Haz purificador Hojancino"] = {
182821,
},
["Transmutar núcleo infernal"] = {
182825,
},
["Soltar huevo"] = {
182834,
1298273,
1298282,
1306390,
1306391,
1306392,
1312181,
1312195,
1316952,
},
["Acometida de sangrepiedra"] = {
182836,
},
["Extraer maná"] = {
182837,
},
["Géiser de sangrepiedra"] = {
182844,
182847,
},
["Invocar a Brimbil: mantener invocación"] = {
182850,
},
["Invocar corruptor sátiro"] = {
182851,
},
["Sirviente Infernal inestable"] = {
182852,
},
["Invocar castor"] = {
182858,
374884,
},
["La ira de sangre"] = {
182860,
},
["Esencia vil cristalizada"] = {
182863,
182865,
},
["Seguidor: Oronok Corazón Roto"] = {
182864,
},
["Ímpetu eólico"] = {
182869,
},
["Bendición de la arboleda"] = {
182870,
},
["Carga de sangrepiedra"] = {
182871,
},
["Lanzar objetivo de bonificación"] = {
182873,
192414,
220051,
220065,
},
["Fijar Fuego apocalíptico"] = {
182879,
},
["Invocar larvas infecciosas"] = {
182884,
182897,
183086,
183087,
},
["Capirotazo"] = {
182885,
},
["Infusión de reliquia"] = {
182886,
},
["Larva apestada"] = {
182893,
},
["Adentrarse en el Vacío"] = {
182895,
182896,
241796,
275587,
280944,
},
["Aparición virulenta"] = {
182900,
182901,
182925,
},
["Launch 6.2 Quest Aura - Alliance"] = {
182902,
},
["Vomitar pesadilla"] = {
182906,
},
["Tratado sobre conocimiento"] = {
182910,
},
["Explosión nefaria"] = {
182911,
},
["Aniquilador de acero vil"] = {
182912,
},
["Alto Señor de la Mano de Plata"] = {
182913,
},
["Montar en Vethir"] = {
182921,
209076,
215846,
232855,
},
["Engendrar diablillo"] = {
182922,
},
["Aparición ilusoria"] = {
182923,
182927,
184413,
},
["Iluminar mapa de la Alianza"] = {
182924,
},
["Guardabrazos de piedra Ley"] = {
182928,
182962,
182970,
},
["Guardarrenes de piedra Ley"] = {
182929,
182963,
182971,
},
["Espaldares de piedra Ley"] = {
182930,
182964,
182972,
},
["Grebas de piedra Ley"] = {
182931,
182965,
191931,
},
["Yelmo de piedra Ley"] = {
182932,
182966,
191929,
},
["Guanteletes de piedra Ley"] = {
182933,
182967,
191930,
},
["Botas de piedra Ley"] = {
182934,
182968,
191928,
},
["Coraza de piedra Ley"] = {
182935,
182969,
182973,
},
["Test Glowing Eye"] = {
182936,
},
["Marcar atacante"] = {
182937,
},
["Marcar conejo atacante"] = {
182940,
},
["Summon Ariok 3"] = {
182942,
},
["Guardabrazos de acero demoníaco"] = {
182944,
182974,
182982,
235159,
},
["Guardarrenes de acero demoníaco"] = {
182945,
182975,
182983,
235160,
},
["Espaldares de acero demoníaco"] = {
182946,
182976,
182984,
235161,
},
["Grebas de acero demoníaco"] = {
182947,
182977,
182985,
235162,
},
["Yelmo de acero demoníaco"] = {
182948,
182978,
182986,
235163,
},
["Guanteletes de acero demoníaco"] = {
182949,
182979,
182987,
235164,
},
["Botas de acero demoníaco"] = {
182950,
182980,
182988,
235165,
},
["Coraza de acero demoníaco"] = {
182951,
182981,
182989,
235166,
},
["Duras lecciones"] = {
182952,
},
["Invocar ilusión de las Sombras"] = {
182953,
183011,
183028,
183029,
183030,
183031,
183032,
183033,
183034,
183035,
183036,
183037,
183038,
183039,
183040,
183041,
183043,
183044,
183045,
183046,
183047,
183048,
183049,
183972,
},
["Hender alma"] = {
182954,
189247,
247957,
452436,
},
["_JKL Shadowy Red"] = {
182955,
},
["_JKL Shadowy Blue"] = {
182956,
},
["Tesoros de Tormenheim"] = {
182957,
},
["Tesoros de Azsuna"] = {
182958,
},
["Disciplina estricta"] = {
182960,
},
["Prelanzar Montar en dragón"] = {
182961,
},
["Placas de piedra Ley para pezuñas"] = {
182993,
182999,
233044,
},
["Filo vil"] = {
183016,
183019,
183210,
183226,
183370,
183641,
183643,
187015,
240945,
241197,
},
["Radiestesia"] = {
183018,
260498,
265357,
},
["Encarcelamiento vil"] = {
183020,
226382,
},
["Eyectar alma"] = {
183022,
183023,
},
["Latigazo desgarrador"] = {
183025,
},
["Maldición de fragilidad"] = {
183026,
288104,
},
["Desatar furia de la tormenta"] = {
183042,
},
["Repulsión vil"] = {
183050,
184241,
},
["Localizar debilidad"] = {
183052,
},
["Scene: Oronok and Allies Inside Refuge"] = {
183053,
},
["Scene: Oronok and Allies Inside Refuge - Oronok"] = {
183055,
},
["Event - Cipher Collected"] = {
183056,
},
["Máquina voladora gnómica"] = {
183057,
},
["Mordedura del trueno"] = {
183058,
193338,
},
["Garra de arrabio"] = {
183059,
},
["Cancel Stuff At Finale"] = {
183063,
},
["James Shadowy Test"] = {
183071,
},
["Daño de tempestad"] = {
183072,
},
["Crédito de tempestad"] = {
183084,
},
["Corrupted Priest Spawn Cosmetic"] = {
183085,
},
["Llamarada abrasadora"] = {
183089,
183090,
185502,
185503,
},
["Arcanum de fuerza"] = {
183098,
183099,
},
["Templando"] = {
183104,
308468,
453118,
},
["Pateando diablillos"] = {
183105,
183106,
},
["Las propiedades de la piedra Ley: reproducir escena - Explosión"] = {
183107,
},
["Alatemible corrupto"] = {
183117,
},
["Marcar vehículo"] = {
183118,
267295,
339176,
},
["Corrupción de la Pesadilla"] = {
183119,
208931,
212886,
217427,
224942,
226451,
},
["Vigor de Augur"] = {
183120,
},
["Launch 6.2 Quest Aura - Horde"] = {
183121,
},
["Llamada demoníaca"] = {
183122,
205145,
205146,
1276947,
},
["Inscribiendo tu nombre"] = {
183124,
183125,
183133,
183134,
191440,
191539,
191544,
},
["Caída del titán"] = {
183143,
},
["Flema apestada"] = {
183145,
183146,
183151,
183155,
184842,
},
["Utilizar forja"] = {
183149,
},
["Llamada de la arpía"] = {
183150,
},
["Kill Credit and Cleanup - Horde"] = {
183152,
},
["Invocar remanente de Cindral"] = {
183154,
},
["Engendrar guardia vil"] = {
183157,
},
["Descarga de sangrepiedra"] = {
183160,
188660,
},
["Drenaje de filo abisal"] = {
183168,
183169,
},
["Aceite de filo abisal"] = {
183170,
},
["_JKL Test Possess"] = {
183171,
},
["Abrir botella"] = {
183172,
},
["Brebaje de sangre de dragón"] = {
183180,
},
["Prelanzar bebiendo"] = {
183181,
210005,
215285,
},
["JKL - ABA - Swift Dodge <Passive>"] = {
183182,
},
["JKL - ABA - Swift Dodge <Effect>"] = {
183183,
},
["Barril hacia la izquierda"] = {
183187,
},
["Barril hacia el centro"] = {
183188,
},
["Barril hacia la derecha"] = {
183189,
},
["Iluminar mapa de la Horda"] = {
183190,
},
["Tracking Quest - Throne of Kil'jaeden"] = {
183200,
183203,
},
["Tajo descendente"] = {
183202,
},
["Pacto de agonía"] = {
183205,
},
["Golpe dañino"] = {
183209,
},
["Viaje en barril"] = {
183213,
},
["Embate de fuego vil"] = {
183214,
254292,
},
["Establecer estado del mundo tipo invasión"] = {
183215,
},
["Invocar portal de la Legión"] = {
183217,
183340,
},
["Mano de impedimento"] = {
183218,
},
["Engendro de la Legión"] = {
183219,
230280,
},
["Explosión vrykul"] = {
183228,
},
["Destruir conducto vil"] = {
183229,
183230,
183231,
},
["Flagelo de las Sombras"] = {
183233,
239558,
330437,
1235497,
1235584,
1235585,
1235586,
1265352,
},
["Baba ámbar"] = {
183234,
183235,
183238,
},
["Cámara tutorial"] = {
183236,
183237,
183450,
183451,
},
["Impacto de agarre"] = {
183240,
},
["Luz estimulante"] = {
183242,
183244,
183338,
184769,
},
["Prole liberada"] = {
183245,
},
["Ráfaga de peste"] = {
183246,
183252,
236150,
327439,
},
["Tifón Aguablanca cosmético"] = {
183247,
},
["Torrente enfurecido"] = {
183249,
},
["Agro de verbeneros"] = {
183250,
183253,
},
["Atracción de las llamas"] = {
183254,
183591,
190048,
190119,
},
["Scene: Aerial Diagnostic System"] = {
183258,
183259,
},
["Asiento en el regazo"] = {
183260,
183261,
183310,
183311,
183312,
183313,
},
["Inspiración divina"] = {
183262,
432964,
},
["Arma poderosa"] = {
183264,
},
["Señal de socorro"] = {
183266,
183267,
470354,
},
["Mordisco cáustico"] = {
183275,
},
["Escoria de piedra Ley"] = {
183278,
184181,
184308,
},
["Barra de piedra Ley"] = {
183279,
},
["Barra de piedra Ley candente"] = {
183280,
},
["Placa de piedra Ley para muñecas"] = {
183281,
},
["Aullido feroz"] = {
183282,
286810,
290605,
471287,
473533,
},
["Protector de piedra Ley para dedos"] = {
183283,
},
["Latigazo de sombras"] = {
183288,
243509,
312908,
430717,
},
["Minimecha especial"] = {
183289,
183293,
183299,
282359,
282360,
},
["Invocar a Tiza Forjabatalla"] = {
183294,
183295,
},
["Escena del Rey dios"] = {
183296,
183300,
183301,
},
["Invocar al hermano Sammuel"] = {
183297,
183298,
},
["Deflagración de minimecha"] = {
183302,
252166,
282684,
},
["Herrando"] = {
183315,
},
["Colocar sensor"] = {
183320,
190825,
},
["Reclamar justicia"] = {
183321,
183403,
},
["Super Fel Casting"] = {
183322,
},
["Ejercer dominancia"] = {
183331,
},
["Aura de Fuego de alma"] = {
183334,
},
["Nature Cosmetic Channel"] = {
183343,
},
["Puñalada en el alma"] = {
183347,
},
["Blackfang Visual"] = {
183351,
},
["Salto rápido"] = {
183355,
1281788,
},
["Transformación de cadáver dinámico"] = {
183358,
183360,
},
["Conjunto de armadura de piedra Ley"] = {
183359,
},
["Ofrenda vil"] = {
183361,
183362,
183371,
183372,
},
["Lanzamiento inverso de dejar de montar en alatemible"] = {
183364,
},
["Torrente de Sombras"] = {
183378,
207673,
217169,
217176,
233306,
277060,
277061,
},
["Colisión fisuradora"] = {
183379,
},
["Viaje de titán"] = {
183381,
},
["Hojas trituradoras"] = {
183390,
400073,
400206,
},
["Conocimiento tribal: conversación"] = {
183392,
},
["Forzar herrería"] = {
183400,
},
["Teletransporte a: Capilla de la Esperanza de la Luz"] = {
183405,
},
["Invocar a magus del Kirin Tor"] = {
183406,
},
["Protección Arcana"] = {
183409,
197868,
},
["Tremores viles"] = {
183410,
183412,
183413,
183414,
183419,
},
["Auras clementes"] = {
183415,
210291,
},
["Bendición del alba"] = {
183416,
210372,
210380,
210383,
333122,
337747,
385127,
462807,
463422,
1241948,
1266116,
},
["¡Eh, Muirn!"] = {
183421,
},
["Recolocador personal B-T"] = {
183422,
},
["Vorágine estática"] = {
183423,
183424,
183427,
183434,
183453,
183469,
183478,
259997,
260006,
260007,
260013,
260014,
260020,
},
["Pesadilla desatada"] = {
183428,
211433,
211437,
306654,
312909,
313114,
},
["Tierra del gran jefe"] = {
183429,
200460,
},
["Bilis viscosa"] = {
183430,
183443,
183465,
},
["Montar en el cohete"] = {
183431,
},
["Obliterum"] = {
183440,
183441,
183442,
183484,
193027,
193028,
193029,
193030,
193031,
193032,
193033,
193034,
193035,
193036,
193037,
193038,
193039,
193040,
193041,
193042,
193043,
207520,
},
["Invocar acechador vil"] = {
183444,
202869,
202870,
202871,
202963,
202964,
202966,
205820,
205821,
205822,
223648,
224499,
224500,
224501,
233317,
233318,
233319,
234247,
},
["Quemándose"] = {
183445,
183446,
473756,
473757,
},
["Velo de ilusión"] = {
183447,
},
["Piernas flojas"] = {
183456,
},
["Machaque poderoso"] = {
183457,
184424,
188147,
202328,
202339,
202340,
202343,
452545,
466835,
466836,
466837,
472215,
1215741,
},
["Modificar daño infligido -25%"] = {
183467,
},
["Terminar vuelo"] = {
183471,
191803,
191804,
},
["Espada"] = {
183472,
246038,
},
["Oración divina"] = {
183474,
},
["Casco de control mental"] = {
183481,
},
["Con retraso"] = {
183485,
},
["Al borde de la muerte"] = {
183486,
191056,
312356,
1250012,
1253905,
},
["A destajo"] = {
183494,
1282696,
},
["Poder de irritación"] = {
183497,
},
["Orbe de destrucción"] = {
183498,
183499,
188057,
188061,
205343,
205344,
205347,
205348,
205361,
221107,
225133,
229700,
},
["Reunir campesinos"] = {
183500,
},
["Tónico de misterio burbujeante"] = {
183501,
183503,
183505,
},
["Despejar ataque de odio más cercano"] = {
183504,
},
["Infusión elemental"] = {
183508,
218295,
288315,
304727,
},
["Imbuir energía vil: Hender"] = {
183509,
},
["Invocar comandante guardia vil"] = {
183511,
},
["Disipando"] = {
183513,
237134,
239806,
256361,
265007,
307746,
307771,
372187,
398121,
411006,
411007,
417524,
429890,
439848,
462808,
1245869,
1292531,
1297637,
},
["Manipulación vil"] = {
183515,
},
["Imbuir energía vil: Nova"] = {
183516,
},
["Escudo de muerte cristalina"] = {
183518,
},
["Disparo de fuego apocalíptico"] = {
183529,
},
["Larry Test Polymorph Fel Siege Cannon"] = {
183530,
},
["Maza"] = {
183534,
},
["Lengua con púas"] = {
183538,
183539,
183540,
194846,
194851,
194852,
204136,
},
["Teleport to Dest"] = {
183544,
},
["Tender trampa al alafunesta alfa"] = {
183546,
},
["Llamada de gusano"] = {
183548,
183554,
183573,
},
["Controlador de Sobrechispa"] = {
183557,
},
["Poza rancia"] = {
183560,
183566,
193605,
},
["Guanteletes de piedra Ley hechos a mano"] = {
183562,
},
["Tanaan 6.2 - Fel Forge - Engineer Carrying Crate"] = {
183563,
},
["Tanaan 6.2 - Fel Forge - Engineer Drop Crate"] = {
183564,
},
["Tormento atroz"] = {
183568,
335685,
338665,
},
["Fuego aterrador"] = {
183571,
},
["Destruir cajón reforzado con hierro"] = {
183572,
184470,
},
["Blindaje infernoforjado"] = {
183574,
184322,
},
["Ofrenda de sombras"] = {
183575,
183577,
},
["Intenciones oscuras"] = {
183582,
},
["Haz de vid"] = {
183587,
183588,
317760,
},
["Colisión devastadora"] = {
183605,
183606,
183618,
183619,
183620,
183628,
186369,
203777,
203778,
203780,
},
["Condenado"] = {
183610,
259793,
317491,
},
["Marca del vagante nocturno"] = {
183612,
192618,
},
["Ver vagante nocturno"] = {
183613,
},
["Pergamino rúnico"] = {
183614,
},
["Ira de eredar"] = {
183617,
183636,
},
["Descargamáster 9000"] = {
183621,
},
["Inferno Alma Vil"] = {
183623,
183673,
},
["Llamas corruptoras"] = {
183625,
419903,
},
["Disco dentado"] = {
183633,
},
["Llevar montón"] = {
183635,
},
["Rearmar"] = {
183639,
184058,
184074,
256489,
256490,
256494,
256588,
256706,
348124,
348372,
},
["Notificación de alma inquietante"] = {
183644,
},
["Resguardo de Sargeras"] = {
183650,
},
["Imbuir efectos viles"] = {
183659,
},
["Invocar al vagante nocturno"] = {
183664,
},
["Martillo de llamas viles"] = {
183665,
183671,
},
["Invocar - Ashildir - Misión Derrotar a Barbasangre"] = {
183689,
},
["Fuerza del pantano"] = {
183693,
},
["Fruta de pantano misteriosa"] = {
183694,
},
["1000 p. de amenaza al objetivo actual"] = {
183697,
},
["Rugido motivador"] = {
183698,
217470,
},
["Embate emergente"] = {
183707,
218684,
218686,
218687,
316517,
316518,
316520,
1306017,
1306049,
1306056,
},
["Invocar a Tirion"] = {
183717,
183738,
},
["Invocar jinete de grifos"] = {
183727,
},
["Corrupción demoníaca"] = {
183728,
183729,
184431,
189235,
189986,
},
["Luz de los Elegidos"] = {
183730,
250384,
},
["Portal de cazamanadas"] = {
183733,
183735,
183739,
},
["Disparar esqueleto"] = {
183736,
},
["La legión perdida: Completar"] = {
183741,
},
["Abalanzamiento de las Sombras"] = {
183742,
183758,
189187,
245738,
245741,
245742,
254143,
254144,
254151,
254585,
254586,
254587,
387673,
387680,
387693,
387698,
1234231,
1234232,
1234235,
},
["Nube de polen"] = {
183744,
183747,
326703,
367180,
},
["Lluvia de aerolitos"] = {
183745,
211285,
211286,
},
["Láser del espacio"] = {
183746,
},
["Ver a Rhodes atrapado"] = {
183750,
},
["Destruir fragmento vil"] = {
183753,
},
["_JKL No Items Test"] = {
183754,
},
["Protección contra el polen"] = {
183756,
},
["Brotevil"] = {
183759,
},
["Cobertura de beneficio A"] = {
183761,
},
["Zarzasombría"] = {
183764,
},
["Hierbaluna"] = {
183765,
},
["Trébol del caos"] = {
183766,
},
["Seta de calamidad"] = {
183767,
270152,
270153,
270156,
327552,
327995,
328000,
330513,
415560,
415561,
1221975,
1221980,
},
["Invocar demonio de invasión al azar (pequeño)"] = {
183770,
},
["Invocar diablillo Llama Infernal"] = {
183771,
},
["Invocar familia 1 - Maestro"] = {
183772,
},
["Invocar familia 1 - Niño"] = {
183773,
},
["Insignia de Sombraluna profanada"] = {
183775,
},
["Furia perturbadora"] = {
183782,
},
["Antimateria"] = {
183786,
183799,
364885,
364904,
1243700,
1243701,
1243702,
1243703,
1243704,
1250051,
},
["Soltar proyectil de Fuego Infernal"] = {
183792,
},
["Llevando proyectil de Fuego Infernal"] = {
183793,
},
["Invocar capitán guardia vil"] = {
183796,
},
["Pacto de las Sombras"] = {
183797,
202623,
207421,
249700,
314867,
322105,
},
["Invocar a eredar"] = {
183798,
184418,
210085,
},
["Invocar familia 2 - Esposa"] = {
183807,
},
["Espíritu de reprensión"] = {
183809,
},
["Rugido acelerador"] = {
183814,
185221,
},
["Moldeador vil"] = {
183815,
},
["Destruir portal de demonios"] = {
183816,
226984,
},
["Invocar a Penélope"] = {
183818,
186926,
},
["Fauces ardientes"] = {
183820,
210173,
251448,
254747,
},
["Aluvión Sagrado"] = {
183823,
183824,
183825,
184959,
184960,
185016,
},
["1 p. de daño"] = {
183826,
},
["Mano del Alto Señor"] = {
183827,
185269,
},
["Enseña de la muerte"] = {
183828,
187622,
189003,
190120,
},
["Muerte de tanque de asedio de Fuego Infernal"] = {
183829,
},
["Teletransporte terracechador"] = {
183830,
186661,
},
["Golpes santificados"] = {
183831,
183832,
183833,
},
["Llamas de la Legión"] = {
183834,
213382,
225268,
225269,
225270,
},
["Senda del templario"] = {
183835,
},
["Desvalijando"] = {
183838,
431680,
432526,
432527,
432528,
437470,
437639,
437682,
437683,
},
["Desaparición de portal"] = {
183842,
},
["Voz de los naaru"] = {
183844,
184756,
184757,
},
["Venganza de Alexandros"] = {
183845,
},
["Escudo de llamas viles"] = {
183847,
183849,
205826,
205827,
214716,
214717,
217805,
217806,
240376,
240377,
},
["Sed apagada"] = {
183848,
},
["Transición de hoja sedienta de sangre"] = {
183850,
},
["Toxina volátil"] = {
183852,
},
["Detonación de fuego vil"] = {
183853,
183856,
183860,
},
["Cambiar nombre"] = {
183855,
466245,
466247,
466249,
},
["Vial de sangre de demonio"] = {
183863,
},
["Estragos demoníacos"] = {
183865,
183908,
},
["Vínculo demoníaco"] = {
183866,
183884,
183891,
183892,
},
["Máscara Riecráneos sobre la cabeza"] = {
183867,
},
["Objetivo de Jubei"] = {
183869,
183877,
},
["Poison Debuff Spam Test"] = {
183871,
},
["Curse  Debuff Spam Test"] = {
183873,
},
["Disease Debuff Spam Test"] = {
183874,
},
["Cosmetic - Big Fire Explosion and Nova"] = {
183880,
},
["Tajo virulento"] = {
183881,
},
["Cosmetic - Blacksmith Water Steam Impact - In Front of You"] = {
183882,
},
["Aullido de ira"] = {
183883,
},
["Vitalidad corrupta"] = {
183886,
},
["Mecazancudo de guerra sañoso"] = {
183889,
},
["Asuntos sangrientos"] = {
183893,
},
["Fuerza robada"] = {
183901,
},
["Maldición de letargo"] = {
183902,
351451,
351939,
351941,
420486,
},
["Velocidad robada"] = {
183904,
},
["Maldición de apatía"] = {
183905,
},
["Fervor robado"] = {
183907,
},
["Invocar al Rey sin nombre"] = {
183911,
},
["Aullido desgarrador"] = {
183917,
186919,
189612,
216843,
},
["¡Desafiando al Colmillo Negro!"] = {
183918,
183973,
183975,
},
["Señal de la Estrella Oscura"] = {
183924,
},
["Avance de grieta"] = {
183925,
},
["Semblante de Tiranía"] = {
183926,
},
["Incensario malicioso"] = {
183927,
},
["Intuición repentina"] = {
183929,
337518,
},
["Vuelo de Anzu"] = {
183931,
},
["Pluma maldita de Anzu"] = {
183932,
},
["Sus números son legión: Rey Voras muere 02 - Conversación TH"] = {
183937,
},
["Machaque infernal"] = {
183938,
192142,
192709,
245866,
251470,
},
["Mochila cosmética"] = {
183939,
},
["Golpes hambrientos"] = {
183941,
},
["Apetito inagotable"] = {
183942,
242536,
1222310,
},
["Combustible limitado"] = {
183945,
250001,
},
["Rayo luzoscura"] = {
183950,
},
["Mirada penetrante de Sethe"] = {
183951,
},
["Mod Scale -17 to -23%"] = {
183953,
},
["Invocar infernal Llamarada Vil"] = {
183956,
184044,
},
["Shadow Channeler Notification"] = {
183971,
},
["Inmunidad vil"] = {
183974,
},
["TEMP - DEBUG - Creature Area Trigger Test"] = {
183976,
},
["Engendrar vástago"] = {
183986,
},
["Ira ciega de la matriarca"] = {
183987,
},
["Maestría: Iluminado"] = {
183997,
},
["Luz del mártir"] = {
183998,
196917,
219562,
447985,
447988,
447998,
448005,
},
["Presentando sus respetos"] = {
183999,
184000,
223415,
},
["Colocar flores: lanzamiento de la IA"] = {
184002,
},
["Invocar esqueleto: lanzamiento de la IA"] = {
184004,
},
["Desaparición de imágenes"] = {
184008,
420053,
},
["Entrar en la fase de combate pesadilla"] = {
184011,
},
["Heridas llameantes"] = {
184013,
184014,
184015,
184016,
},
["Trato vil"] = {
184017,
},
["Leave Combat Check"] = {
184019,
184020,
},
["Detonación cronometrada"] = {
184022,
256137,
},
["Stomach Spirit Cosmetics"] = {
184024,
},
["Deflagración de la Pesadilla"] = {
184029,
209471,
210048,
},
["Desactivar bomba"] = {
184033,
470522,
470525,
470526,
470527,
470528,
470529,
},
["Furia protectora"] = {
184039,
},
["Activate Stomach Add"] = {
184040,
184041,
184042,
},
["Filo cortante"] = {
184046,
184050,
316422,
1272138,
},
["Vomitar corrupción"] = {
184049,
184928,
208928,
208929,
212850,
218755,
218756,
218757,
218758,
},
["_JKL GetVehiclePassengersTargetingTest"] = {
184051,
},
["Invocar a Maxwell Neófitus"] = {
184052,
204822,
},
["Hacha"] = {
184055,
281075,
351314,
356904,
},
["Destruir tótem"] = {
184060,
191525,
211828,
},
["Tierra resonadora"] = {
184064,
270494,
270498,
275339,
308971,
309031,
309318,
318122,
375384,
408388,
411593,
412644,
448948,
448953,
459120,
459152,
},
["Profecía de miedo"] = {
184066,
},
["Restringir selección de objetivos"] = {
184068,
271242,
313020,
},
["Montar en zarcillo"] = {
184070,
},
["Nova de fatalidad"] = {
184075,
},
["Machaque ardiente"] = {
184077,
198597,
204982,
},
["Lanzamiento de zarcillo"] = {
184078,
184079,
},
["Alerta de objeto interactivo"] = {
184080,
},
["Runa de protección"] = {
184081,
184260,
},
["Volar a Dalaran"] = {
184082,
184083,
184084,
184213,
191715,
191718,
191720,
191723,
195171,
195270,
197572,
199693,
201016,
202105,
208341,
212060,
212065,
212073,
212077,
217082,
217083,
217088,
217089,
224109,
},
["Invocar a Tirion y a Neófitus"] = {
184085,
184086,
184087,
},
["Arco sangriento"] = {
184090,
},
["Rescate de talismán"] = {
184093,
189904,
199813,
199815,
204414,
204421,
206639,
233128,
245475,
245478,
},
["Energía residual"] = {
184096,
184101,
186534,
298220,
},
["Acecho primigenio"] = {
184097,
},
["Tracking Quest - The Iron Front"] = {
184099,
184106,
},
["Abalanzamiento primigenio"] = {
184105,
184109,
},
["Electrorred"] = {
184110,
184111,
},
["Raciones del campo de batalla"] = {
184112,
184115,
},
["Inyectores de nitro"] = {
184114,
},
["Ofrenda de los man'ari"] = {
184124,
184125,
},
["Teletransporte propio - Arboleda de Cenarius"] = {
184131,
},
["Seguidor: Ariok"] = {
184133,
},
["Corriente descendiente vil"] = {
184162,
184165,
},
["Gronn de guerra insuflado"] = {
184163,
184192,
},
["Invocar a Glaciela"] = {
184169,
},
["Alma fragmentada"] = {
184170,
184186,
},
["Imagen del alma"] = {
184173,
303616,
303786,
307373,
307390,
313240,
329309,
},
["Destripar alma"] = {
184174,
189547,
334797,
},
["Arañazo primigenio"] = {
184175,
},
["Mordisco primigenio"] = {
184180,
},
["Barra de piedra Ley dura"] = {
184182,
184309,
},
["Barra de piedra Ley dura y candente"] = {
184183,
},
["Guardabrazos de piedra Ley duros y mates"] = {
184184,
},
["Guardabrazos de piedra Ley duros"] = {
184185,
},
["Refrigerio pegajoso"] = {
184187,
},
["THE IRON FRONT TEST"] = {
184191,
},
["Fuego lunar primigenio"] = {
184196,
},
["Barrera atormentada"] = {
184198,
186786,
189683,
},
["Misiles de corto alcance"] = {
184202,
},
["Summon Cosmetic Spirit"] = {
184203,
184685,
},
["Fuego estelar primigenio"] = {
184204,
},
["Vendaval de llamas viles"] = {
184206,
184209,
},
["Estrella fugaz primigenia"] = {
184207,
},
["Chatarra candente pequeña"] = {
184214,
},
["Chatarra candente mediana"] = {
184215,
},
["Chatarra candente grande"] = {
184216,
},
["Placas de chatarra para dedos"] = {
184217,
},
["Placas de chatarra para palmas"] = {
184218,
},
["Manopla de chatarra"] = {
184219,
},
["Placas de chatarra para muñecas"] = {
184220,
},
["Bandera neutral"] = {
184221,
},
["Liberar a los cautivos del torturador"] = {
184224,
},
["Abrasamiento vil"] = {
184228,
184233,
217803,
217804,
240378,
240379,
251975,
},
["Notificación de dominador Sargerei"] = {
184230,
},
["Vial sanguinolento"] = {
184231,
},
["Hoja de caos"] = {
184236,
},
["Agazaparse"] = {
184238,
190739,
},
["Palabra de las Sombras: Agonía"] = {
184239,
},
["Paleta simple de herborista"] = {
184240,
},
["Hacer cola para Fauces de Nashal"] = {
184245,
228712,
},
["Locura aullante"] = {
184249,
},
["Cólera de Ysera"] = {
184253,
184254,
184255,
185887,
185893,
187586,
187587,
187588,
187589,
187599,
187600,
187601,
187602,
193185,
193186,
193189,
193205,
193206,
193207,
193208,
193487,
193488,
},
["Pulverizador de sangre del Señor del Foso"] = {
184257,
},
["Invocar al lord caballero Sangrevalor"] = {
184261,
},
["Invocar a Mehlar Hojalba"] = {
184262,
},
["Provocar caos"] = {
184265,
186123,
186124,
},
["Desenfreno de victoria"] = {
184267,
},
["Toggle Finale"] = {
184269,
},
["Espejo ardiente"] = {
184270,
184271,
184272,
184273,
184274,
},
["Ímpetu de llamarada vil"] = {
184277,
184283,
184295,
185049,
193658,
193659,
193660,
222035,
222036,
},
["Rompiendo vínculo"] = {
184285,
},
["Condensador de almas"] = {
184291,
},
["Quemando"] = {
184296,
251029,
253011,
258303,
258304,
266963,
266964,
267053,
274593,
279759,
369921,
369924,
424836,
424838,
1227580,
1227581,
1289372,
},
["Soy un mapa goblin"] = {
184299,
},
["Aliento torturado"] = {
184302,
},
["Implosión de caos"] = {
184303,
184305,
184318,
184321,
},
["Ayuda de Ysera"] = {
184304,
},
["¡Agárrate!"] = {
184307,
351401,
351402,
352474,
352475,
352496,
352531,
354211,
},
["Fragmentos de piedra Ley"] = {
184310,
},
["Liberar a Maiev"] = {
184311,
},
["Trozos de escoria de piedra Ley"] = {
184312,
},
["Lingotes de piedra Ley duros"] = {
184313,
},
["Lingote de piedra Ley duro y candente"] = {
184314,
},
["Clavo de piedra Ley duro"] = {
184315,
},
["Ojo muerto"] = {
184324,
},
["Invocar visión de muerte"] = {
184326,
184594,
},
["Descenso al delirio"] = {
184327,
296262,
302468,
304726,
304728,
304731,
304733,
304735,
304792,
304794,
304797,
304812,
304814,
},
["Plantando Semilla del Mundo"] = {
184332,
},
["Capture Point Kill Credit"] = {
184333,
},
["Barra de piedra Ley al rojo vivo"] = {
184336,
},
["Placa de piedra Ley para espinillas"] = {
184337,
},
["Protector de piedra Ley para talones"] = {
184338,
},
["Protector de piedra Ley para pies"] = {
184339,
},
["Placa de piedra Ley para suelas"] = {
184340,
},
["Visera de piedra Ley"] = {
184341,
},
["Domo de piedra Ley"] = {
184342,
},
["Placa de piedra Ley para cuello"] = {
184343,
},
["Botas de piedra Ley hechas a mano"] = {
184344,
},
["Yelmo de piedra Ley hecho a mano"] = {
184345,
},
["Hacha aulladora"] = {
184350,
184369,
184370,
184379,
184392,
},
["Regeneración enfurecida"] = {
184364,
316474,
397410,
397411,
397412,
},
["Salto demoledor"] = {
184365,
184366,
185379,
185384,
185584,
188562,
},
["Spirit Cosmetics"] = {
184375,
184451,
},
["Pico de minero simple"] = {
184376,
},
["Consumo de espíritu"] = {
184378,
422527,
1226303,
1226306,
1226355,
1226436,
1248698,
1248699,
1248701,
},
["Interrumpir embate"] = {
184381,
},
["Puñalada sanguinaria"] = {
184399,
184411,
184415,
},
["Objetivo de bonificación: Hueso"] = {
184400,
},
["Guardabrazos de piedra Ley grabados"] = {
184403,
},
["Guardabrazos cubiertos de azufre"] = {
184405,
},
["Guardabrazos encostrados de azufre"] = {
184407,
},
["Guardabrazos de piedra Ley magistrales"] = {
184408,
},
["Coacción"] = {
184409,
348095,
348096,
},
["Semilla de peste"] = {
184416,
1233900,
},
["Explosión antiaérea"] = {
184420,
184427,
186304,
},
["Guerrero crispado: caja torácica"] = {
184423,
},
["Llevando lanzas"] = {
184426,
},
["Makrura Water Cosmetic Channel"] = {
184432,
},
["Lanzando red"] = {
184433,
382762,
},
["Eliminar cobertura"] = {
184434,
},
["Summon Missile"] = {
184435,
},
["Alma inestable"] = {
184437,
186634,
201521,
235117,
235125,
235133,
235138,
240170,
240209,
243275,
243276,
249912,
254062,
272248,
318893,
318894,
339639,
1249198,
1281512,
},
["Barra de acero demoníaco"] = {
184442,
},
["Titán de piedra"] = {
184443,
},
["Patear papel"] = {
184446,
},
["Marca del nigromante"] = {
184449,
184450,
184676,
185065,
185066,
185074,
187183,
},
["Depósito de piedra Ley"] = {
184454,
184456,
184457,
},
["Treasure Trap Explosion Spawn"] = {
184462,
},
["Invocar - Orbe de alma"] = {
184466,
},
["Atrapar elemental de agua"] = {
184467,
},
["Haz titánico"] = {
184468,
184523,
},
["Espíritu reforzado"] = {
184469,
210544,
210549,
},
["Neblina del Vacío"] = {
184471,
184472,
184473,
184475,
},
["Teletransporte eredar"] = {
184474,
},
["Cachorro abisal perdido"] = {
184481,
},
["Cachorro de ceniza"] = {
184482,
},
["Jump to Ground Cosmetic"] = {
184483,
184768,
},
["Veta de piedra Ley"] = {
184484,
184485,
184486,
},
["Piedra Ley viviente"] = {
184488,
184489,
184490,
},
["Depósito de pizarra vil"] = {
184492,
184493,
184494,
},
["Veta de pizarra vil"] = {
184496,
184497,
184498,
},
["Pizarra vil viviente"] = {
184500,
184501,
184502,
},
["Azufre infernal"] = {
184504,
184505,
191970,
},
["Pet Sit/Sleep/Dance/Use/Special"] = {
184506,
},
["Soy un transportador de la Horda de Hierro"] = {
184512,
},
["Baile de mascota"] = {
184513,
},
["Pet Use"] = {
184514,
},
["Pet Special"] = {
184515,
},
["Cooldown: Creature Special 1 (3s)"] = {
184517,
},
["Invocar a Maiev"] = {
184518,
239995,
},
["Explosión de transportador"] = {
184522,
},
["Caída de meteorito"] = {
184524,
},
["Escudo vil"] = {
184538,
184949,
191170,
199103,
202311,
206638,
231831,
244909,
244910,
245218,
248623,
249131,
253277,
253278,
254364,
256055,
1217415,
1217989,
},
["Invocar espíritu de la bruja"] = {
184539,
184541,
},
["Hundiendo"] = {
184544,
234214,
306149,
},
["El velo"] = {
184546,
},
["Limpieza del velo"] = {
184547,
},
["Canalización de dríade aguaoscura"] = {
184548,
},
["¡Pánico!"] = {
184549,
243881,
247279,
269278,
411635,
442436,
},
["Restos profanados"] = {
184550,
},
["Égida profana"] = {
184552,
184554,
},
["Portal de la Pesadilla"] = {
184555,
204617,
208573,
208725,
208738,
312722,
},
["Erupción de espíritus"] = {
184559,
},
["Lanzamiento inverso de dejar de montar en grifo esquelético"] = {
184569,
},
["Nova de asedio enorme"] = {
184571,
},
["Ilusión de Aktar"] = {
184572,
184581,
},
["Imbuir de sombras"] = {
184573,
},
["Capa de luz refractante"] = {
184574,
},
["Hoja de justicia"] = {
184575,
283580,
294072,
327981,
357784,
357786,
363971,
404358,
},
["Girar piedra rúnica"] = {
184579,
},
["Cancel Cosmetic Aura"] = {
184580,
},
["Invocar piedra rúnica"] = {
184582,
184792,
184794,
192155,
192156,
192157,
},
["Piedra rúnica activada"] = {
184585,
},
["Toque de mortalidad"] = {
184586,
184587,
},
["Comenzar a activar pilares"] = {
184588,
},
["Desaparición de piedra rúnica"] = {
184589,
184796,
184797,
},
["Fisura de almas"] = {
184591,
184606,
184611,
184619,
184628,
184631,
188288,
239001,
239004,
336806,
336807,
336809,
338599,
338601,
342328,
344864,
},
["Plantando"] = {
184593,
184604,
184605,
219448,
223210,
223213,
226504,
226505,
268950,
290794,
293884,
319376,
370892,
406701,
430927,
430930,
},
["Light Bomb Placement Hints"] = {
184598,
},
["Explosión de Fuego Infernal"] = {
184607,
184608,
184621,
},
["Eliminar todas las auras"] = {
184609,
},
["Esclavizar mente"] = {
184614,
184615,
},
["Darkmoon Gnoll Achievement Spell"] = {
184616,
},
["Unión de espíritus"] = {
184618,
},
["Detonación de Fuego Infernal"] = {
184623,
},
["Bendición de los Reyes Caídos"] = {
184624,
},
["Invocar Mano de Argus"] = {
184625,
184661,
184663,
184664,
184667,
184668,
184706,
184708,
184711,
184712,
184713,
184715,
186153,
186154,
186156,
186157,
186173,
186174,
186175,
186176,
},
["Luz contaminada"] = {
184629,
},
["Calmar mascota"] = {
184634,
},
["Muerte de Ariok"] = {
184642,
},
["Val'sharah - Fall of the Awakened Stub - twh"] = {
184643,
},
["Disparo letal"] = {
184647,
221113,
221114,
},
["Instigador demoníaco"] = {
184648,
},
["Rostro de pesadilla"] = {
184657,
184673,
184677,
184678,
203025,
203909,
204084,
},
["Barrera demoníaca"] = {
184658,
184660,
229900,
235139,
},
["Cosmetic Water Explosion Toss (Large)"] = {
184659,
},
["Forma ilusoria"] = {
184669,
},
["Emisión de sombra vil"] = {
184670,
},
["Infusión de sombra vil"] = {
184671,
},
["Horror gemebundo"] = {
184679,
184680,
184681,
184683,
184684,
},
["Anillo de destrucción"] = {
184690,
184697,
185426,
},
["Congelación de Glaciela"] = {
184691,
},
["Copiar nombre y apariencia"] = {
184694,
},
["Player Death Ping"] = {
184695,
184702,
},
["Clone Player Appearance"] = {
184701,
},
["Manos ardientes"] = {
184703,
221502,
221504,
260573,
260575,
},
["Interrogatorio del demonio Allari: Haz de guadaña"] = {
184710,
},
["Dummy Nuke"] = {
184714,
},
["Canalización de guarda aguaoscura"] = {
184716,
},
["Especial"] = {
184717,
184718,
184719,
184786,
},
["Mythic Add Death"] = {
184722,
},
["Vial de purificación vil"] = {
184727,
},
["Barrica"] = {
184728,
184741,
184751,
184752,
186818,
186821,
210265,
211063,
271182,
271183,
},
["Cargar barril"] = {
184732,
184733,
},
["Tajo de Fuego Infernal"] = {
184734,
},
["Piedra del firmamento"] = {
184735,
184737,
184738,
184758,
},
["Invocar guardián de portal"] = {
184739,
190402,
190403,
190404,
190405,
},
["Invocar diablillo del portal"] = {
184742,
},
["Invocar can del portal"] = {
184743,
},
["Invasor guardia de cólera inmovilizado: Fingir muerte permanente con saludo en marco congelado"] = {
184744,
},
["El arte del acero demoníaco: reproducir escena - Triple golpe"] = {
184749,
},
["Llenar barrica"] = {
184755,
396616,
396698,
396699,
},
["Filo aguzado"] = {
184759,
1273390,
},
["Ojo muerto de Kilrogg"] = {
184762,
},
["Decreto de tirano"] = {
184767,
},
["Inmortalidad de tirano"] = {
184770,
},
["Vitalidad del vindicador"] = {
184771,
},
["A la refriega: invocar al archimago Khadgar"] = {
184775,
},
["Rejuvenecimiento de Ysera"] = {
184781,
},
["Fuga de Ariok"] = {
184791,
184795,
},
["Agitar"] = {
184793,
184807,
184808,
184811,
184814,
184815,
184816,
255615,
299067,
299107,
391187,
391188,
391190,
},
["Cancelar activar pilares"] = {
184798,
},
["Invocar defensor elemental"] = {
184803,
},
["Seguidora: lady Liadrin"] = {
184818,
},
["Seguidora: Aponi Crin Brillante"] = {
184819,
},
["Vulnerabilidad temeraria"] = {
184824,
},
["Seguidor: Vindicador Boros"] = {
184825,
},
["Irradiar"] = {
184832,
},
["Cinéreo"] = {
184833,
186015,
316820,
355559,
356198,
393785,
},
["Manos resplandecientes"] = {
184834,
335359,
},
["Sustitución de animación flotante"] = {
184840,
},
["_JKL Hotfix Test - New Spell + Visual"] = {
184841,
},
["Hoja justa"] = {
184843,
251628,
},
["Hoja santificada"] = {
184848,
184849,
184850,
},
["Radiactivo"] = {
184852,
184853,
184854,
},
["Exposición: Sombras"] = {
184858,
},
["Dolencia de radiación"] = {
184861,
184888,
184889,
304802,
304803,
469076,
},
["Canalizando runa"] = {
184862,
},
["Mod Damage % Done +100% (All Magic Schools)"] = {
184868,
},
["Almas retorcidas"] = {
184870,
184871,
},
["Calavera vociferante"] = {
184872,
184873,
},
["Celeridad de gato montés"] = {
184877,
},
["Guardián incondicional"] = {
184878,
185321,
334993,
1225672,
},
["Aktar Conversation"] = {
184882,
},
["Exposición: Fuego"] = {
184884,
},
["Exposición: Naturaleza"] = {
184885,
},
["Engendro de estructura de la Legión cosmético"] = {
184892,
},
["Espiral profana"] = {
184897,
184968,
},
["Desintegración congelada"] = {
184898,
184982,
},
["Señor de las bestias"] = {
184900,
},
["Visión aguda"] = {
184901,
},
["Negrura"] = {
184902,
},
["Arcanista salvaje"] = {
184903,
},
["Piroleada"] = {
184904,
},
["Partelanzas"] = {
184905,
185058,
},
["Movimientos de elusión"] = {
184906,
},
["Sol furioso"] = {
184908,
},
["Luz aumentadora"] = {
184909,
185100,
},
["Favor del salvador"] = {
184910,
185101,
},
["Enfoque de venganza"] = {
184911,
185102,
},
["Disciplina de los naaru"] = {
184912,
185103,
},
["Completar sanación"] = {
184914,
},
["Fatiga mental"] = {
184915,
185104,
},
["Mutilador tóxico"] = {
184916,
},
["Hoja evisceradora"] = {
184917,
},
["Marea baja"] = {
184921,
185201,
429045,
1242662,
},
["Epidemia"] = {
184922,
207317,
212739,
215969,
1237172,
},
["Enjambre de Gul'dan"] = {
184923,
},
["Rozado por las llamas"] = {
184924,
185229,
},
["Oleada táctica"] = {
184925,
186604,
},
["Furia de rabioso"] = {
184926,
185230,
},
["Tormento encadenado"] = {
184931,
184942,
184943,
184964,
185005,
},
["Protección rúnica"] = {
184932,
454788,
},
["Percepción de muerte"] = {
184934,
469642,
},
["Controlar serviterra"] = {
184935,
},
["Invocar magos del Kirin Tor"] = {
184950,
},
["Invocar caballeros de Ventormenta"] = {
184951,
},
["Marca de rastreador"] = {
184969,
},
["Orbe del caos"] = {
184972,
184974,
185001,
185024,
185028,
195050,
195052,
},
["Engendro de acechador vil"] = {
184973,
},
["Luz de Nethaera periódica"] = {
184977,
},
["Engendro de guardia de cólera"] = {
184981,
},
["Cadena superior derecha"] = {
184988,
264563,
},
["Cadena superior izquierda"] = {
184992,
264564,
},
["Cadena inferior derecha"] = {
184993,
264565,
},
["Romper espíritu"] = {
184994,
185006,
305366,
305368,
305369,
1270278,
},
["Cadena inferior izquierda"] = {
184995,
264566,
},
["Heal Detection"] = {
184998,
},
["Cañón de Fuego Infernal"] = {
185007,
},
["Scene: Velhari/Gorefiend Talk - Summon Velhari"] = {
185009,
},
["Pose de sacrificio"] = {
185010,
},
["Catapulta A"] = {
185012,
},
["Caos enfocado"] = {
185014,
328438,
},
["¡Llamamiento a las armas!"] = {
185020,
185021,
185023,
185025,
},
["Catapulta B"] = {
185022,
},
["Invocando"] = {
185030,
199966,
199967,
199971,
208042,
208058,
212241,
212424,
212434,
234316,
237713,
238532,
292733,
295482,
295486,
295487,
295488,
307730,
317656,
317666,
350572,
371417,
435227,
1224126,
1250163,
1252782,
1265556,
1266479,
1287720,
},
["Vidente de runas enfrentado"] = {
185032,
},
["Teletransporte a Helheim"] = {
185033,
185037,
},
["Tiro de Fuego Infernal"] = {
185042,
185044,
185067,
},
["Un favor al Sr. Shackle: invocar a Seska Colmillo de Mar"] = {
185045,
},
["Iniciar evento"] = {
185051,
240961,
241025,
313103,
323514,
343000,
414211,
},
["Kodo de guerra sañoso"] = {
185052,
},
["Un favor al Sr. Shackle: invocar a Cleave Lomatrueno"] = {
185054,
},
["Campana de pesadilla"] = {
185055,
},
["Un favor al Sr. Shackle: invocar a Rosh el Gentil"] = {
185056,
},
["Deterioro"] = {
185057,
},
["Invocar espíritu de guerrero"] = {
185060,
253532,
},
["Romper lanza"] = {
185061,
398998,
},
["Invocar espíritu místico"] = {
185063,
},
["Invocar espíritu de jinete de dragones"] = {
185064,
},
["Crematoria purificada"] = {
185068,
198754,
199685,
},
["Parras de Hojacardo"] = {
185069,
},
["Invocar la Crematoria"] = {
185070,
185078,
},
["Liberar alalunar"] = {
185071,
225082,
234146,
},
["Un favor al Sr. Shackle: invocar a Graciela la Glauca"] = {
185073,
},
["Invocar alalunar liberado"] = {
185076,
},
["Invocar ilusión Furiarena"] = {
185079,
185081,
185082,
185084,
185085,
},
["Resolución infinita"] = {
185086,
},
["Bendición del vigía anciano"] = {
185088,
},
["Presencia de inspiración"] = {
185089,
185090,
192944,
320973,
320980,
327808,
327812,
335034,
343502,
382310,
1264923,
},
["Puñetazo inesperado"] = {
185096,
277375,
},
["Antorcha encendida"] = {
185109,
277541,
280588,
280590,
280591,
289578,
1281488,
1281490,
1281518,
1299520,
1299521,
},
["Marcar invasores de la Legión"] = {
185111,
},
["Montar Crin de Noche"] = {
185112,
},
["Lanzar zarzas"] = {
185113,
186638,
},
["Completamente congelado"] = {
185114,
185115,
185116,
206603,
207074,
276748,
285704,
285708,
287159,
287490,
288004,
289963,
289964,
290089,
290090,
314884,
372517,
373022,
373593,
373933,
374401,
389203,
391446,
397912,
458741,
1235682,
1255497,
1285777,
1287413,
1303635,
},
["Tajo de hoja mácula"] = {
185119,
212950,
212951,
},
["Invocar guardias Reales gilneanos"] = {
185122,
},
["Aberración"] = {
185124,
},
["Invocar manitas de Gnomeregan"] = {
185125,
},
["Item - Monk T18 Mistweaver 2P Bonus"] = {
185126,
},
["Llevar trapo"] = {
185132,
},
["Frenesí rúnico"] = {
185151,
},
["Vinculación de llamas"] = {
185152,
},
["Vida postergada"] = {
185158,
185208,
},
["Invocar sable pesadilla"] = {
185161,
},
["Maestría: Presencia demoníaca"] = {
185164,
},
["Sanado por completo"] = {
185176,
},
["Golpe con hacha"] = {
185177,
},
["Forzar lanzamiento - Drenar alma"] = {
185179,
},
["Torreta de la Horda de Hierro"] = {
185184,
},
["Transformación de señor de la fatalidad"] = {
185192,
185193,
185194,
185196,
185198,
},
["Interacción con rumores"] = {
185195,
209897,
245551,
},
["Afinidad de las bestias"] = {
185202,
},
["Caída Ley: reproducir escena - El dragón levanta un cristal enorme"] = {
185203,
},
["Activación de Bestia temible"] = {
185204,
},
["Sanación clemente"] = {
185207,
},
["Forzar lanzamiento - Arrodillarse ante Helira"] = {
185211,
},
["Crear objeto para los hombros"] = {
185215,
187905,
187917,
187925,
187933,
189834,
240416,
242863,
252893,
254637,
254638,
254639,
254773,
289027,
289090,
289092,
289142,
289143,
289144,
454412,
469456,
},
["Actualización de fase cronometrada: 7 s"] = {
185225,
},
["Radiancia de Anzu"] = {
185239,
},
["Phantasmal Resonance Spawn"] = {
185243,
},
["Invocar resonancia fantasmal"] = {
185251,
},
["Espabilando"] = {
185252,
210035,
221582,
295432,
295506,
295507,
295509,
295510,
295511,
295512,
325543,
379695,
381472,
381473,
381474,
},
["Scene: Oronok Destroys Wall - Yrel"] = {
185253,
},
["Scene: Oronok Destroys Wall - Drek'thar"] = {
185254,
},
["Empower Spire Visual"] = {
185256,
185257,
186633,
},
["Item - Monk T18 Mistweaver 4P Bonus"] = {
185258,
},
["Grommash"] = {
185263,
185578,
190734,
},
["Invocar a Crin de Noche - 2"] = {
185264,
},
["¡Por la Alianza!"] = {
185265,
279533,
289062,
425720,
460680,
},
["Invocar a Crin de Noche - 3"] = {
185266,
},
["Aura del vehículo"] = {
185270,
257384,
326720,
346154,
350341,
},
["Earth Channeling Level 2"] = {
185272,
},
["Fel Wall Prop Breaking - Earth"] = {
185273,
},
["Tormenta de caos"] = {
185277,
185278,
185279,
},
["Resucitar a Elindya"] = {
185285,
},
["Scene: Oronok Destroys Wall - A"] = {
185286,
},
["Extraer espíritu"] = {
185287,
185722,
},
["Marcador de senda de guía vertical"] = {
185290,
},
["Marcador de senda de guía horizontal"] = {
185292,
},
["Item - Druid T18 Restoration 2P Bonus"] = {
185294,
},
["Invocar maligno oscuro sátiro"] = {
185305,
},
["Vial carmesí"] = {
185311,
212198,
224557,
248774,
283672,
354494,
1293149,
},
["Conversation - Finale Gul'dan Shouts at Player"] = {
185316,
},
["Scene: Gul'dan After Cyrukh Killed - Gul'dan"] = {
185317,
},
["Cadena vil"] = {
185322,
202825,
202826,
214625,
216819,
216821,
230875,
},
["Golpe engañoso"] = {
185325,
199232,
199235,
199250,
},
["Scene: Oronok and Allies Inside Refuge - Yrel"] = {
185332,
},
["Establecer salud a 1 y el estado a muerto"] = {
185333,
},
["Scene: Oronok and Allies Inside Refuge - Drek'thar"] = {
185336,
},
["Establecer salud al 50% y el estado a muerto"] = {
185341,
},
["Invocar a mariscal del aire Petratrenza"] = {
185342,
},
["Contestación de las Sombras"] = {
185343,
185345,
185348,
185349,
},
["Recién potenciado."] = {
185344,
},
["Doug Test - Phase Shift Spell"] = {
185346,
},
["Scene: Oronok and Allies Inside Refuge - Shamans"] = {
185351,
},
["Aura - Shards Gathered"] = {
185352,
},
["Embrujado"] = {
185354,
292111,
292115,
292116,
},
["Reventar tierra"] = {
185357,
185367,
185372,
270959,
},
["En El Abrasacielos"] = {
185359,
},
["Poderío del templario"] = {
185368,
},
["Mareas de sombra"] = {
185376,
185377,
185382,
185383,
185386,
},
["Aventurero de la Luna Negra"] = {
185381,
185387,
185391,
},
["Señuelo de las Sombras"] = {
185385,
201885,
201892,
},
["Furia ensangrentada"] = {
185388,
},
["Pisotón triturador"] = {
185389,
185395,
257767,
257768,
},
["Negrura de tinta"] = {
185394,
},
["Contador de imágenes"] = {
185396,
186956,
},
["Item - Druid T18 Restoration 4P Bonus"] = {
185397,
},
["Item - Monk T18 Brewmaster 2P Bonus"] = {
185398,
},
["Item - Monk T18 Brewmaster 4P Bonus"] = {
185399,
},
["Veneno de sangrepiedra oculto"] = {
185403,
},
["Vendaval de tormenta vil"] = {
185405,
185406,
185407,
185408,
185410,
},
["Imagen de recompensa - Osezno Bocafresno tembloroso"] = {
185412,
},
["Holy Channeling Level 2"] = {
185414,
190933,
},
["Fel Wall Prop Breaking - Holy"] = {
185418,
190929,
},
["TEST LOL"] = {
185423,
},
["Erupción volátil"] = {
185429,
286907,
307582,
307583,
307587,
307593,
308178,
314583,
314584,
331026,
453044,
453046,
453057,
453066,
455156,
460036,
462251,
462252,
462253,
462254,
462255,
464989,
465941,
474007,
1261067,
1261069,
1261070,
1277946,
1316812,
},
["Embate de las Sombras"] = {
185438,
202821,
231718,
235845,
245623,
312845,
313928,
345121,
429003,
429006,
429008,
1269336,
1269676,
},
["Permitir misión Cachorro de oso tembloroso"] = {
185439,
},
["Amenaza para los invasores de la Legión"] = {
185441,
},
["Sacudida nitroeléctrica"] = {
185443,
185572,
185573,
},
["Teletransportarse abajo"] = {
185453,
187745,
},
["Teletransportarse al medio"] = {
185454,
187744,
},
["Cadenas de desesperación"] = {
185456,
},
["Invocación de brujo"] = {
185463,
},
["Jarabe de supremacía"] = {
185464,
},
["Tintura de supremacía"] = {
185470,
},
["Jarabe de flexibilidad"] = {
185471,
},
["Tintura de flexibilidad"] = {
185472,
},
["Jarabe de desvío"] = {
185474,
},
["Tintura de desvío"] = {
185475,
},
["Tintura de ardid"] = {
185476,
},
["Jarabe de ardid"] = {
185477,
},
["Jarabe de defensa"] = {
185478,
},
["Tintura de defensa"] = {
185479,
},
["Jarabe de divergencia"] = {
185480,
},
["Tintura de divergencia"] = {
185481,
},
["Jarabe de prontitud"] = {
185482,
},
["Tintura de prontitud"] = {
185483,
},
["Jarabe de precisión"] = {
185484,
},
["Tintura de precisión"] = {
185485,
},
["Custom 01 Loop"] = {
185486,
},
["Custom 02 Loop"] = {
185487,
},
["Custom 03 Loop"] = {
185488,
},
["Tónico sanador de la Luna Negra"] = {
185490,
},
["Poción de sanación de Gladiador"] = {
185491,
},
["Trampa de minería: depósito de piedra Ley"] = {
185496,
},
["Embate ígneo"] = {
185500,
185501,
185819,
185823,
227097,
},
["Pesadilla engullidora"] = {
185504,
},
["Invocar a Rethu A"] = {
185505,
},
["Crear ciudadela: artefacto"] = {
185506,
192190,
192191,
309389,
309390,
393759,
462901,
},
["Zona grande de activación de agro de PNJ"] = {
185507,
},
["Ataduras oscuras"] = {
185510,
409576,
409578,
409581,
409585,
413785,
413787,
},
["Fuego vil pequeño"] = {
185511,
},
["Fuego vil mediano"] = {
185514,
},
["Chains of Despair Vehicle Detector"] = {
185516,
},
["Chains of Despair Targetting Aura A"] = {
185517,
185526,
185527,
185537,
},
["Llamarada vil caótica"] = {
185518,
186082,
},
["Glóbulo ígneo"] = {
185519,
},
["Glóbulo infecto"] = {
185521,
},
["Trampa de minería: veta de piedra Ley"] = {
185528,
},
["Trampa de minería: piedra Ley viviente"] = {
185529,
},
["Invocar a Rethu B"] = {
185530,
},
["Invocar a Rethu C"] = {
185531,
},
["Cancelar misión: Máquinas de guerra"] = {
185532,
},
["Ruptura rápida"] = {
185539,
197952,
},
["Suplente y bar"] = {
185540,
},
["Presencia impresionante"] = {
185541,
185544,
185610,
},
["Item - Monk T18 Windwalker 2P Bonus"] = {
185542,
},
["Item - Monk T18 Windwalker 4P Bonus"] = {
185543,
},
["Item - Paladin T18 Holy 2P Bonus"] = {
185545,
},
["Chains of Despair Targetting Aura B"] = {
185546,
185547,
185548,
185549,
},
["Chains of Despair Targetting Aura C"] = {
185550,
185551,
185552,
185553,
},
["Frenesí ensangrentado"] = {
185554,
265633,
},
["Pico desgarrador"] = {
185557,
},
["Zarpazo poderoso"] = {
185559,
326997,
},
["Salvación imperecedera"] = {
185563,
185577,
},
["Dar arrancador nitroeléctrico"] = {
185564,
},
["Cuchillo envenenado"] = {
185565,
291355,
},
["Conversation A"] = {
185566,
},
["Conversation B"] = {
185567,
},
["Conversation C"] = {
185568,
},
["Conversation D"] = {
185569,
},
["Conversation E"] = {
185570,
},
["Item - Paladin T18 Holy 4P Bonus"] = {
185571,
},
["Tributo del faro"] = {
185576,
},
["Item - Paladin T18 Retribution 2P Bonus"] = {
185581,
},
["UnPause"] = {
185583,
},
["Moler a palos"] = {
185586,
},
["Rosquilla de la Luna Negra del día anterior"] = {
185587,
},
["Vapuleado"] = {
185588,
},
["Cangrejo de caparazón fantasmal"] = {
185591,
},
["Cañones de Fuego Infernal"] = {
185596,
185597,
200461,
200463,
224955,
224957,
224959,
},
["Erupción violenta"] = {
185598,
185599,
185600,
185602,
185608,
185612,
185617,
219913,
405375,
405383,
407507,
407775,
408992,
409004,
},
["Blup"] = {
185601,
},
["Construir destructor"] = {
185603,
189658,
},
["Bomba de pantoque"] = {
185606,
},
["Teletransporte: restos de El Abrasacielos"] = {
185613,
},
["Teletransporte: restos de la flota de los Renegados"] = {
185615,
},
["Muerte a Valhallas"] = {
185620,
185622,
},
["Beneficiar a la Horda"] = {
185621,
228742,
},
["Beneficiar a la Alianza"] = {
185623,
228741,
228836,
},
["Disipar cadenas de desesperación"] = {
185624,
185629,
},
["Fingir muerte del guerrero"] = {
185627,
},
["Bombas de Malwick"] = {
185628,
186126,
},
["Esperanza abandonada"] = {
185630,
},
["Vacío espeluznante"] = {
185635,
207384,
314598,
314600,
314601,
1281635,
1281636,
},
["Golpe de empuñadura de lanza"] = {
185641,
},
["Wings of Liberty"] = {
185647,
},
["Item - Paladin T18 Retribution 4P Bonus"] = {
185648,
},
["Ignorar ataque"] = {
185654,
},
["Wings of Liberty Driver"] = {
185655,
},
["Aniquilación de sombra vil"] = {
185656,
},
["Item - Paladin T18 Protection 2P Bonus"] = {
185675,
},
["Indulto de vengador"] = {
185676,
},
["Item - Paladin T18 Protection 4P Bonus"] = {
185677,
},
["Golpe de barrido"] = {
185684,
221354,
221356,
},
["Picoteo furioso"] = {
185685,
188894,
},
["Fallo de hardware"] = {
185688,
},
["P4 Transform"] = {
185690,
},
["Imbuir brazo"] = {
185691,
},
["Estafa sangrienta"] = {
185698,
},
["Filete con hierbas y limón"] = {
185703,
185704,
},
["Festín lujoso de la Luna Negra"] = {
185705,
185706,
185707,
347524,
},
["Festín de pescado recubierto de azúcar"] = {
185708,
185709,
185710,
347184,
},
["Flauta de émbolo de navegante"] = {
185712,
},
["Energizamiento vil"] = {
185713,
},
["Garfas desgarradoras"] = {
185715,
186319,
259836,
286313,
311811,
},
["¡Más potencia!"] = {
185717,
},
["Tesoros de Val'sharah"] = {
185719,
},
["Deflagración vil realmente grande"] = {
185725,
},
["Inercia"] = {
185729,
185741,
198099,
198108,
201362,
261515,
261518,
261519,
261522,
261523,
322331,
375541,
1290695,
1290696,
},
["Dispositivo de teletransporte improvisado"] = {
185730,
185731,
},
["Bombarderos señaladores"] = {
185740,
185745,
185756,
},
["Event - Close to Gul'Dan"] = {
185744,
},
["Fijar Haz vil"] = {
185747,
},
["Invocar a Skald"] = {
185749,
},
["Tank Add Exploit Protection"] = {
185753,
185754,
},
["Estornudo Arcano"] = {
185755,
},
["Machaque de maná"] = {
185761,
},
["Disparo de pistola"] = {
185763,
207820,
214779,
223933,
240073,
255966,
267241,
267452,
268229,
274253,
275000,
285167,
294934,
450550,
472566,
473199,
1257324,
},
["Maná imbuido"] = {
185765,
},
["Trampa de minería: depósito de pizarra vil"] = {
185768,
},
["Trampa de minería: veta de pizarra vil"] = {
185769,
},
["Trampa de minería: pizarra vil viviente"] = {
185770,
},
["Invocar a Rin'thissa"] = {
185772,
},
["Invocar a Lyrelle"] = {
185774,
},
["Invocar a Ondri"] = {
185775,
},
["Crear envío - Astillero - Destructor"] = {
185781,
189246,
},
["Puñetazo flameante"] = {
185782,
},
["Barrera runavil"] = {
185783,
185784,
241082,
241083,
245939,
245940,
},
["Usar aura permanente"] = {
185787,
},
["Llamada salvaje"] = {
185789,
185791,
},
["Item - Warrior T18 Protection 2P Bonus"] = {
185796,
},
["Item - Warrior T18 Protection 4P Bonus"] = {
185797,
},
["Item - Warrior T18 Fury 2P Bonus"] = {
185798,
},
["Item - Warrior T18 Fury 4P Bonus"] = {
185799,
},
["Item - Warrior T18 Arms 2P Bonus"] = {
185800,
},
["Nova fantasmal"] = {
185803,
187991,
},
["Item - Warrior T18 Arms 4P Bonus"] = {
185804,
},
["Item - Druid T18 Feral 2P Bonus"] = {
185805,
},
["Fase estomacal"] = {
185807,
},
["Item - Druid T18 Feral 4P Bonus"] = {
185811,
},
["Item - Druid T18 Guardian 2P Bonus"] = {
185813,
},
["Item - Druid T18 Guardian 4P Bonus"] = {
185814,
},
["Comensal elegante"] = {
185815,
185833,
185834,
185837,
},
["Estallido masivo potenciado"] = {
185821,
185826,
185830,
191581,
},
["Inmolado"] = {
185822,
202662,
},
["Arco llameante"] = {
185827,
},
["Agostador"] = {
185829,
225813,
},
["Estocada de guja potenciada"] = {
185831,
185847,
},
["Construir submarino"] = {
185842,
189660,
},
["Armadura de marea"] = {
185843,
},
["Crear envío - Astillero - Submarino"] = {
185844,
189226,
},
["Transformar: venado de Malfurion"] = {
185846,
},
["Machaque de ola"] = {
185850,
185851,
185853,
212113,
212195,
212197,
212199,
212200,
},
["Bomba de pesadilla"] = {
185854,
194450,
194456,
},
["Rechazo explosivo"] = {
185859,
381991,
387654,
},
["Explosión de ciudadela demoníaca"] = {
185860,
188746,
},
["Hambre de maná"] = {
185862,
185863,
185864,
},
["Sed de maná"] = {
185868,
},
["Teletransporte al Trono"] = {
185869,
},
["Rugido confuso"] = {
185870,
},
["Item - Shaman T18 Enhancement 2P Bonus"] = {
185871,
},
["Item - Shaman T18 Enhancement 4P Bonus"] = {
185872,
},
["Item - Shaman T18 Restoration 2P Bonus"] = {
185873,
},
["Item - Shaman T18 Restoration 4P Bonus"] = {
185874,
},
["Item - Shaman T18 Elemental 2P Bonus"] = {
185880,
},
["Item - Shaman T18 Elemental 4P Bonus"] = {
185881,
},
["Item - Warlock T18 Affliction 2P Bonus"] = {
185882,
},
["Item - Warlock T18 Affliction 4P Bonus"] = {
185883,
},
["Item - Warlock T18 Demonology 2P Bonus"] = {
185884,
},
["Orden de Sanguino"] = {
185898,
185899,
},
["Maldición decreciente"] = {
185900,
},
["Inutilizando"] = {
185904,
201919,
203297,
206722,
235820,
240933,
285353,
298538,
298555,
298557,
439889,
440034,
},
["Estado de mundo quemado"] = {
185906,
},
["Misión completada"] = {
185907,
186143,
186169,
187300,
187316,
187317,
188386,
188490,
188753,
191660,
191692,
191693,
191694,
192238,
192689,
192692,
192693,
192697,
192698,
192700,
192704,
192707,
192712,
193689,
197896,
198172,
200877,
200968,
201168,
201170,
201281,
202733,
203855,
204099,
204101,
204549,
204553,
206864,
221245,
221253,
221255,
221262,
221265,
232623,
247289,
255197,
261514,
295484,
302646,
320815,
321033,
342884,
344543,
344972,
345266,
347486,
347487,
348033,
348034,
348035,
348036,
348037,
348038,
},
["Demencia 1"] = {
185908,
},
["Demencia 2"] = {
185909,
},
["Demencia 3"] = {
185910,
},
["Demencia 4"] = {
185911,
},
["Astillero de la ciudadela"] = {
185915,
186007,
},
["Brazales de filoseda"] = {
185918,
185934,
185942,
},
["Cincho de filoseda"] = {
185919,
185935,
185943,
},
["Cubrehombros de filoseda"] = {
185920,
185936,
185944,
},
["Bombachos de filoseda"] = {
185921,
185937,
186020,
208353,
},
["Caperuza de filoseda"] = {
185922,
185938,
186023,
208351,
},
["Guantes de filoseda"] = {
185923,
185939,
186022,
208350,
},
["Zapatillas de filoseda"] = {
185924,
185940,
186021,
208352,
},
["Toga de filoseda"] = {
185925,
185941,
185945,
},
["Brazales de filoseda imbuida"] = {
185926,
185946,
185954,
186029,
},
["Cincho de filoseda imbuida"] = {
185927,
185947,
185955,
186031,
},
["Cubrehombros de filoseda imbuida"] = {
185928,
185948,
185956,
186032,
},
["Bombachos de filoseda imbuida"] = {
185929,
185949,
185957,
186033,
186611,
},
["Caperuza de filoseda imbuida"] = {
185930,
185950,
185958,
186034,
},
["Guantes de filoseda imbuida"] = {
185931,
185951,
185959,
186035,
186603,
},
["Zapatillas de filoseda imbuida"] = {
185932,
185952,
185960,
186036,
},
["Toga de filoseda imbuida"] = {
185933,
185953,
185961,
186037,
186623,
},
["Filoseda imbuida"] = {
185962,
},
["Item - Warlock T18 Demonology 4P Bonus"] = {
185964,
},
["Item - Warlock T18 Destruction 2P Bonus"] = {
185965,
},
["Item - Warlock T18 Destruction 4P Bonus"] = {
185967,
},
["Flecha de Luz"] = {
185968,
185975,
186345,
232605,
},
["Item - Mage T18 Frost 2P Bonus"] = {
185969,
},
["Cadenas subyugantes"] = {
185970,
185972,
},
["Item - Mage T18 Frost 4P Bonus"] = {
185971,
},
["Relámpago de orbe de defensa titánico"] = {
185974,
},
["Vulnerabilidad de Bomba de fuego"] = {
185978,
},
["Égida de la Pesadilla"] = {
185981,
},
["Entereza Vinculasangre"] = {
185982,
449701,
},
["Tremores cavernosos"] = {
185985,
185986,
},
["Embate desintegrador"] = {
185990,
185992,
235927,
235956,
238627,
322936,
1235214,
1245784,
1245788,
1245789,
},
["Delusiones fantasmales"] = {
185993,
},
["Docks Conversation (Horde)"] = {
185994,
},
["Arco bendito"] = {
185998,
},
["Digest Screen Effect"] = {
186004,
},
["Flechas de fuego"] = {
186006,
186008,
186012,
},
["Expurgar debilidades"] = {
186009,
},
["Desechar explosivo volátil"] = {
186010,
},
["Docks Conversation (Ally)"] = {
186011,
},
["Caos súbito"] = {
186013,
},
["Introducción a la filoseda"] = {
186017,
},
["Filoseda para principiantes"] = {
186018,
},
["Filoseda de nivel medio"] = {
186019,
186351,
},
["Filoseda de nivel avanzado"] = {
186025,
},
["Introducción a la filoseda imbuida"] = {
186028,
186587,
},
["Grito de introducción de Arganoth"] = {
186030,
},
["Filoseda imbuida de nivel avanzado"] = {
186038,
},
["Puerta de Corona de Hielo"] = {
186039,
191275,
},
["Chakram solar"] = {
186044,
186045,
186046,
309059,
309060,
401140,
},
["Advertencia de flecha de peste"] = {
186047,
},
["Vacío extenuante"] = {
186051,
186063,
186896,
},
["Señalando objetivo"] = {
186052,
300618,
416112,
},
["Chasquido de garra"] = {
186054,
186055,
271482,
271483,
276165,
276771,
445704,
445705,
445745,
445746,
},
["Gárgola - Mátame"] = {
186058,
},
["Carne de punto de circunferencia aleatorio"] = {
186066,
},
["Aliento de Senegos"] = {
186071,
186074,
186078,
186120,
},
["Carbonización vil"] = {
186073,
221912,
1221490,
},
["Invocar representantes"] = {
186075,
},
["Quemar vida"] = {
186081,
},
["Campeón de Senegos"] = {
186083,
},
["Rama de Nordrassil"] = {
186087,
},
["Sombra de filoseda"] = {
186091,
},
["Ornamento de filoseda"] = {
186094,
},
["Capote de filoseda"] = {
186097,
},
["Mantón de filoseda"] = {
186100,
},
["Sombra de filoseda imbuida"] = {
186106,
186107,
186108,
},
["Ornamento de filoseda imbuida"] = {
186109,
186110,
186111,
},
["Capote de filoseda imbuida"] = {
186112,
186113,
186114,
},
["Mantón de filoseda imbuida"] = {
186115,
186116,
186117,
},
["Orden: ¡matar!"] = {
186122,
186125,
274121,
},
["Damage Tracker Aura"] = {
186133,
},
["Influencia vil"] = {
186134,
217009,
236622,
},
["Orden: ¡cargar!"] = {
186136,
186137,
186140,
216158,
216245,
216253,
216254,
216276,
},
["Purga de almas"] = {
186158,
},
["Invocar murciélago carroñero"] = {
186164,
},
["Item - Mage T18 Arcane 2P Bonus"] = {
186165,
},
["Item - Mage T18 Arcane 4P Bonus"] = {
186166,
},
["Item - Mage T18 Fire 2P Bonus"] = {
186167,
},
["Item - Mage T18 Fire 4P Bonus"] = {
186168,
},
["Alzamiento de Ícaro"] = {
186170,
},
["Invocar fénix"] = {
186181,
361535,
361536,
370787,
1249779,
},
["Item - Rogue T18 Assassination 2P Bonus"] = {
186182,
},
["Sacrificio demoníaco"] = {
186185,
186187,
186188,
186197,
},
["Gesta de calentamiento del Templo de Elune"] = {
186186,
},
["Mordisco crujiente"] = {
186189,
195105,
312542,
},
["Chirrido interruptor"] = {
186190,
471643,
},
["Tajo sanguinario"] = {
186191,
210013,
},
["Aura de visión"] = {
186196,
186425,
188521,
188709,
191575,
191576,
},
["Glifo de Ascensión"] = {
186199,
186200,
186201,
},
["Las Hojas del Príncipe Caído"] = {
186202,
190435,
190789,
201217,
},
["Recuperar las Hojas Gemelas de Agonía de Escarcha"] = {
186203,
186209,
},
["Qué pasará ahora: conversación"] = {
186210,
},
["Diablillo sujetando gema"] = {
186213,
},
["Crear envío - Astillero - Portanaves"] = {
186219,
},
["Crear envío - Astillero - Transportador"] = {
186220,
},
["Crear envío - Astillero - Buque de combate"] = {
186221,
189228,
},
["Construir buque de combate"] = {
186222,
189659,
},
["Construir transportador"] = {
186223,
},
["Construir portanaves"] = {
186225,
},
["Fuego embravecido"] = {
186227,
186237,
258785,
260873,
},
["Hipercarga"] = {
186229,
},
["Evento: Marcas apexis"] = {
186255,
},
["Enlace oscuro"] = {
186262,
186273,
},
["Aspecto de la tortuga"] = {
186265,
210761,
437461,
},
["Fel Drill Beam"] = {
186266,
},
["Rescatando"] = {
186268,
189686,
193939,
194116,
208125,
208126,
210119,
210328,
220835,
220844,
220845,
230375,
230475,
233663,
235185,
239487,
242632,
243720,
244682,
245423,
245673,
252077,
254276,
255799,
258695,
259492,
263220,
264816,
265300,
265906,
266943,
267051,
268296,
270377,
272373,
272477,
272734,
272883,
273129,
273138,
273186,
273619,
278796,
278828,
278829,
278832,
278839,
278843,
278845,
278846,
278852,
278854,
278855,
278856,
283839,
283939,
284021,
284672,
286382,
288657,
297706,
310141,
310591,
311331,
327057,
334646,
337763,
350281,
354450,
354852,
355997,
358089,
358094,
359909,
363254,
367877,
370237,
371595,
374756,
374777,
383502,
386239,
387512,
389563,
400634,
415156,
415161,
418157,
421148,
429234,
431277,
431281,
431282,
431538,
435208,
439831,
443523,
448793,
452189,
459352,
464657,
468627,
471537,
473584,
474449,
1214622,
1216691,
1226248,
1227849,
1257535,
1257944,
1285812,
1286608,
1288510,
1288924,
1291579,
1309764,
},
["Item - Rogue T18 Assassination 4P Bonus"] = {
186277,
},
["Item - Rogue T18 Subtlety 2P Bonus"] = {
186278,
},
["Item - Rogue T18 Subtlety 4P Bonus"] = {
186279,
},
["Item - Rogue T18 Combat 2P Bonus"] = {
186285,
},
["Item - Rogue T18 Combat 4P Bonus"] = {
186288,
},
["Aspecto del águila"] = {
186289,
},
["El sastre díscolo: conversación"] = {
186291,
},
["El sastre díscolo: conversación de finalización"] = {
186297,
},
["Item - Priest T18 Holy 2P Bonus"] = {
186298,
},
["Protestón"] = {
186299,
},
["Aluvión de plumas"] = {
186301,
186303,
186306,
186307,
186308,
263916,
286315,
286316,
286317,
286319,
286320,
311812,
311813,
311814,
311815,
311816,
},
["Mordisco putrefacto"] = {
186302,
228571,
260138,
277037,
},
["Lobo temible infernal"] = {
186305,
},
["Ve a Tiffany Cartier trabajando"] = {
186311,
},
["Marca de redención apexis"] = {
186312,
189899,
},
["Testcast Felfire"] = {
186315,
186317,
},
["Gran maestro de arena"] = {
186318,
},
["Caminarboledas"] = {
186320,
},
["Entereza de campeón"] = {
186323,
},
["Toque de la Naturaleza"] = {
186324,
186329,
186330,
186331,
},
["Diligencia de campeón"] = {
186325,
},
["Descarga salobre"] = {
186327,
228373,
228868,
257063,
272016,
278433,
299781,
356843,
},
["Chirrido furioso"] = {
186332,
311810,
},
["Oleada de Vacío"] = {
186333,
250801,
250802,
250803,
250804,
404152,
404154,
404231,
410644,
410710,
438625,
438629,
438633,
438634,
438636,
438637,
438638,
438639,
438641,
438643,
438644,
438645,
438646,
438688,
438689,
438690,
438691,
438692,
438693,
438694,
438695,
438697,
438698,
438700,
438701,
450077,
450078,
450079,
450080,
450081,
465438,
465439,
465440,
1221889,
1243637,
1243641,
1246160,
1246161,
},
["Campeón honorable"] = {
186334,
},
["Invocar a Lyndras"] = {
186335,
186359,
186392,
186405,
},
["Espíritu profano"] = {
186337,
},
["Ashran Mine Event Turnin Spell"] = {
186340,
},
["Event - Enter Combat with Gorefiend"] = {
186341,
189903,
},
["Alfanje oxidado"] = {
186343,
},
["Machaque de marea"] = {
186344,
286992,
286994,
388540,
455277,
464761,
471181,
},
["Cadena del ancla"] = {
186346,
},
["Cólera de Gul'dan"] = {
186348,
186362,
186374,
},
["Tome of Chaos Visual"] = {
186349,
},
["Create Turnin Area Trigger"] = {
186353,
},
["Ashran Mine Event Turnin NPC Cast"] = {
186354,
},
["Explosión de El Abrasacielos"] = {
186355,
},
["Opresión infecta"] = {
186357,
},
["Hoja barredora"] = {
186365,
},
["Represalias de los rezos"] = {
186367,
},
["Marca de lo cambiante"] = {
186370,
186372,
224392,
},
["Item - Priest T18 Holy 4P Bonus"] = {
186378,
},
["Summoner Encounter Grid Fill"] = {
186379,
},
["Toxina aletargante"] = {
186380,
196058,
},
["Toxina entumecedora"] = {
186381,
196060,
275081,
},
["Restaurar equilibrio"] = {
186385,
442719,
},
["Disparo de ráfaga"] = {
186387,
205439,
224729,
238559,
250205,
250206,
250207,
256707,
1268660,
1269076,
1269078,
},
["Cartera de filoseda"] = {
186388,
186390,
186391,
},
["Hojas del Príncipe Caído"] = {
186389,
192436,
192437,
197962,
},
["Flores de G'Hanir"] = {
186393,
},
["Haz de pentagrama vil"] = {
186394,
},
["Perseverancia"] = {
186396,
300573,
300575,
300576,
300577,
308443,
312927,
312928,
362479,
395134,
1251406,
1251407,
},
["Señal de apexis"] = {
186400,
},
["Señal de la escaramuza"] = {
186401,
},
["Semillas de vida"] = {
186402,
},
["Señal de batalla"] = {
186403,
},
["Señal del emisario"] = {
186404,
225788,
415451,
},
["Señal de la alimaña"] = {
186406,
},
["Wrath of Gul'dan Visual"] = {
186408,
},
["Golpe amputador"] = {
186409,
},
["Mordisco inmovilizador"] = {
186410,
186647,
},
["Mantener portal"] = {
186411,
},
["Llamarada giratoria"] = {
186414,
186415,
186416,
},
["Llamada del Rey sin nombre"] = {
186417,
186418,
186419,
186420,
186421,
},
["Orden de la Legión: ¡Matar!"] = {
186423,
},
["Invocar a escudero Argenta"] = {
186424,
},
["Teletransportar a los jugadores tras la victoria"] = {
186426,
},
["Invulnerabilidad caótica"] = {
186427,
},
["Eliminar acumulación de escudo"] = {
186428,
},
["Indicador de salto"] = {
186430,
186431,
186432,
186434,
186435,
186436,
},
["Maldición sin nombre"] = {
186437,
},
["Fase de aire"] = {
186443,
331409,
},
["Arcadas repugnantes"] = {
186446,
},
["Aluvión de llamarada vil"] = {
186448,
186453,
},
["Cordana's Glaive Visual"] = {
186451,
},
["Deflagración de fase"] = {
186458,
},
["Energize Visual"] = {
186465,
},
["Tinta pegajosa"] = {
186468,
},
["Tromba de cañón de El Abrasacielos derecha"] = {
186473,
},
["Criatura invocada - Introducción del Rey dios"] = {
186475,
},
["Item - Priest T18 Discipline 2P Bonus"] = {
186477,
},
["Reparación"] = {
186478,
313599,
314204,
316364,
316372,
316373,
316374,
316375,
317723,
320080,
323768,
333306,
336034,
338876,
338878,
338879,
338880,
338881,
338882,
338883,
338884,
338885,
338886,
338887,
},
["Ceguera vil"] = {
186481,
},
["Fallo de tromba de cañón de El Abrasacielos izquierda"] = {
186483,
},
["Check Quest Progress"] = {
186487,
},
["Tajo aéreo"] = {
186488,
247181,
277481,
277922,
320866,
320959,
320960,
320966,
385812,
},
["Cadenas de efecto vil"] = {
186490,
186491,
186500,
186504,
},
["Item - Priest T18 Discipline 4P Bonus"] = {
186492,
},
["Lanzagujas"] = {
186495,
289888,
294108,
},
["Tromba de cañón de El Abrasacielos izquierda"] = {
186502,
},
["Fallo de tromba de cañón de El Abrasacielos derecha"] = {
186503,
},
["Detonar carga"] = {
186513,
203706,
241984,
},
["Conjunto de filoseda"] = {
186514,
},
["Placaje con hombro"] = {
186516,
217030,
294337,
294339,
},
["Disparo de balista"] = {
186519,
186520,
197012,
197025,
205754,
205767,
225910,
225913,
225955,
434294,
434296,
434364,
434365,
434366,
445458,
1266332,
1266387,
},
["Tótem petrificante"] = {
186522,
202108,
226371,
},
["Proveer a la multitud draenei"] = {
186525,
},
["Púa de fatalidad explosiva"] = {
186526,
},
["Introducción de Alianza de Fauces de Nashal"] = {
186528,
},
["Marejada salobre"] = {
186529,
186531,
186536,
},
["Planeador destartalado"] = {
186530,
},
["Orbe vil"] = {
186532,
189951,
208275,
226219,
226220,
245266,
},
["Nube petrificante"] = {
186533,
186576,
470556,
},
["Hoja envenenada de vileza"] = {
186541,
},
["Escupir llamas"] = {
186545,
186883,
186887,
188101,
188103,
188888,
},
["Montar en dragón del duende Hojacardo"] = {
186548,
},
["Mantener invocación de Sylvanas"] = {
186552,
},
["Alma de niebla"] = {
186553,
188271,
217140,
277040,
},
["Desenterrar reliquia"] = {
186556,
},
["Cancelar invocación de Sylvanas"] = {
186557,
},
["Imbuimiento aterrador"] = {
186558,
},
["Crédito de telar"] = {
186564,
},
["Alma vrykul"] = {
186565,
186567,
186568,
},
["Arrodillarse"] = {
186566,
186804,
311758,
312008,
313220,
317228,
317229,
325061,
343497,
343499,
350625,
350627,
1264544,
1279134,
},
["Permanent Feign Death (Burned, Fel)"] = {
186571,
236130,
239512,
241337,
},
["Aturdir (arrodillarse)"] = {
186573,
},
["Liberar superviviente"] = {
186585,
},
["El telar de gracia de la reina: conversación de finalización"] = {
186586,
},
["Lanzar arena encantada"] = {
186592,
},
["Laceración"] = {
186594,
205437,
459552,
459555,
459560,
1327340,
},
["Saltar a la mitad"] = {
186597,
},
["Explosión putrefacta"] = {
186599,
186600,
186601,
186602,
332431,
},
["Canalizar"] = {
186605,
186606,
186607,
186613,
186614,
186615,
186617,
186618,
186619,
187839,
187840,
187841,
187842,
187843,
187844,
187845,
187846,
187847,
187848,
187849,
187850,
187851,
187852,
187853,
187854,
187855,
187856,
187960,
187961,
187963,
252628,
261393,
271070,
274175,
274638,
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
338617,
339464,
339492,
341389,
344146,
344637,
},
["Piedra hendiente"] = {
186608,
215350,
},
["Carroña putrefacta"] = {
186609,
186610,
186612,
},
["Penumbra entorpecedora"] = {
186620,
186622,
},
["Dominio en Ashran semanal"] = {
186626,
186829,
190538,
190539,
},
["Abriendo la piedra del depositario"] = {
186628,
},
["Drain Summoners Visual"] = {
186632,
},
["¡Mrrgrl!"] = {
186636,
},
["Grrlmmggr..."] = {
186637,
},
["Dientes grandes, afilados y repugnantes"] = {
186639,
277077,
},
["Bomba de fuego de mecha rápida"] = {
186652,
186660,
},
["Mythic Add Timer"] = {
186659,
},
["Corazón de Argus"] = {
186662,
},
["Llamas de Argus"] = {
186663,
216465,
216685,
218507,
248652,
253097,
},
["Infección de añublo"] = {
186665,
},
["Bomba de fuego ardiente"] = {
186666,
186667,
},
["Transportar"] = {
186669,
186677,
186678,
360356,
368497,
369324,
1303023,
1303507,
},
["Volar al Bastión Alma Vil"] = {
186671,
186709,
227214,
227218,
},
["Test Teleport"] = {
186673,
},
["Impacto sacudetierra"] = {
186674,
454875,
454889,
454891,
},
["Bomba de fuego reactiva"] = {
186676,
186684,
},
["Salto reactivo"] = {
186680,
},
["Destrucción reactiva"] = {
186681,
},
["Gujas de guerra"] = {
186685,
195304,
},
["Debilitamiento superior"] = {
186687,
},
["Pájaro comepesadillas"] = {
186690,
},
["Tanaan Wave Event: Summon Scene 1"] = {
186698,
},
["Cristal claro"] = {
186703,
},
["Paquete de peste"] = {
186725,
204400,
342850,
},
["Heridas expuestas"] = {
186730,
197381,
},
["Forzar sastrería"] = {
186732,
},
["Toga de filoseda hecha a mano"] = {
186738,
},
["Sentencia de la Crematoria"] = {
186742,
186743,
186744,
186753,
186759,
},
["Quemando alijo de peste"] = {
186745,
186746,
186747,
186748,
},
["Potenciación elemental"] = {
186756,
263487,
303320,
303322,
},
["Reproducir escena de cliente: Explosión de campamento de CD"] = {
186760,
},
["Toga de filoseda cosida con runas"] = {
186763,
},
["Brazales de filoseda cosida con runas"] = {
186764,
},
["Dominio en Ashran repetible"] = {
186765,
186830,
190540,
190541,
},
["Poza de almas"] = {
186770,
},
["Influencia demoníaca"] = {
186772,
186774,
186891,
187696,
187783,
192174,
},
["Tempestad divina"] = {
186773,
186775,
1272324,
},
["Gorebound Spirit Cosmetics"] = {
186776,
},
["Proveer a la multitud orca"] = {
186782,
},
["Mirada devastadora"] = {
186783,
186785,
384993,
},
["Eco del Alto Señor"] = {
186788,
186800,
186802,
186811,
186825,
186878,
186902,
},
["Ashran Kill Quest"] = {
186789,
186806,
190536,
190537,
},
["Toga de filoseda básica"] = {
186799,
},
["Toga de filoseda bordada"] = {
186801,
},
["Bolsa de filoseda hecha a mano"] = {
186803,
},
["Bendición de Draenor"] = {
186809,
},
["Puñetazo doble"] = {
186814,
324779,
324781,
351972,
351975,
},
["Target Filter Aura"] = {
186817,
},
["Recolección de almas"] = {
186819,
186910,
186913,
},
["Conversación"] = {
186822,
186823,
186824,
186832,
186834,
195173,
195174,
195180,
195190,
195192,
195193,
195194,
195195,
195196,
195198,
195199,
195200,
195201,
195202,
195203,
195204,
195205,
195206,
195207,
195210,
195211,
195229,
195261,
195262,
195274,
195275,
195276,
195277,
195278,
195280,
195281,
195414,
195466,
195469,
195496,
195522,
195524,
195563,
195565,
195569,
195629,
195788,
195887,
195889,
195890,
195891,
195892,
195946,
195951,
195952,
195953,
195954,
195955,
195956,
195957,
195958,
195960,
195961,
195963,
195964,
195965,
195966,
195967,
195968,
195969,
195971,
195972,
195973,
195976,
195977,
195979,
195980,
195981,
195982,
196109,
196110,
196112,
196113,
196119,
196124,
196139,
196140,
196141,
196165,
196377,
196378,
197402,
197580,
197583,
197592,
197658,
197659,
197660,
197661,
197662,
197663,
197664,
197668,
197675,
197837,
197838,
197840,
197841,
197842,
199066,
199068,
199069,
199070,
199071,
199072,
199073,
199074,
199076,
199077,
199078,
199079,
199080,
199211,
199218,
199222,
199225,
199244,
199320,
199321,
199322,
199323,
199493,
199588,
199611,
199628,
199633,
199634,
199636,
199647,
199648,
199669,
199670,
199729,
199730,
199731,
199732,
199733,
199774,
199924,
199925,
199926,
199927,
199928,
199929,
199930,
199931,
199933,
199934,
199936,
199937,
199938,
199939,
199940,
199941,
199943,
199945,
199946,
199947,
199949,
199950,
200012,
200118,
200119,
200120,
200121,
200123,
200124,
200125,
200130,
200131,
200132,
200133,
200140,
200142,
200233,
200234,
200235,
200455,
200519,
201650,
203291,
203989,
204941,
205328,
209578,
209822,
209823,
213487,
213493,
213514,
214091,
214094,
214100,
214296,
214300,
214703,
214710,
216382,
216383,
216386,
216388,
216390,
216392,
216393,
216394,
216395,
216396,
216398,
216399,
216400,
216401,
216402,
220325,
220327,
220328,
220329,
220330,
220331,
220337,
220338,
220339,
220341,
220342,
220343,
220344,
220346,
220347,
220348,
220349,
220350,
223706,
223788,
223789,
223790,
223791,
223792,
223793,
223794,
223795,
223796,
223797,
223798,
223987,
224010,
224193,
224217,
224287,
224294,
224296,
226428,
226429,
226430,
226431,
226432,
226433,
226434,
226435,
226436,
226437,
226438,
226439,
226462,
226463,
226464,
226466,
226468,
226470,
226472,
226473,
226474,
226475,
226476,
226477,
226517,
226518,
226519,
226520,
226521,
226522,
226532,
226534,
226537,
226539,
226541,
226542,
226543,
226544,
226546,
226547,
226548,
226549,
226551,
226554,
226556,
226559,
226561,
226563,
226597,
226598,
226602,
226604,
226606,
226609,
226612,
226614,
226616,
226617,
226620,
226623,
226628,
226630,
226631,
226632,
226664,
226665,
226671,
226672,
226673,
226674,
226675,
226676,
227746,
228496,
229494,
229671,
230012,
231195,
231253,
231496,
232264,
233529,
233992,
234447,
234448,
234692,
234697,
235835,
236125,
236552,
236554,
236557,
236620,
236625,
236785,
236787,
236789,
237193,
237212,
237213,
237697,
237698,
237699,
237700,
237958,
237959,
237960,
237961,
237962,
237963,
237964,
237965,
237966,
237967,
237968,
237969,
237970,
237971,
237972,
237973,
237975,
237977,
237978,
237979,
237980,
237981,
237982,
237983,
237984,
237985,
237986,
237987,
237988,
237989,
237990,
237991,
238010,
238011,
238487,
238488,
239064,
239065,
239074,
239075,
240021,
240024,
240044,
240049,
240053,
240056,
240057,
240058,
240060,
241439,
242336,
242337,
242338,
242339,
242340,
242342,
242349,
242354,
243494,
244109,
244116,
244889,
245043,
245116,
245117,
246802,
246987,
246988,
246990,
247822,
247823,
247824,
248282,
248283,
248284,
248285,
248286,
248287,
248431,
248432,
248433,
248434,
248994,
250094,
250129,
250180,
250181,
250518,
250561,
250562,
250563,
250564,
250565,
250566,
250667,
250668,
250920,
250972,
251066,
251099,
251194,
251214,
251250,
251252,
251255,
251256,
251343,
251348,
251950,
251951,
252058,
252059,
252069,
252079,
252081,
252160,
252161,
252218,
252223,
252224,
252225,
252226,
252227,
252228,
252229,
252332,
252333,
252466,
252467,
252491,
252492,
252604,
252805,
252806,
252807,
252808,
252809,
252810,
252811,
252812,
252813,
252814,
252815,
252816,
252817,
252818,
252819,
252820,
252821,
252822,
252823,
252824,
252825,
252826,
252898,
252899,
252900,
252901,
252999,
253225,
253315,
253316,
253388,
253389,
253392,
253393,
253637,
253638,
253792,
253800,
253811,
253812,
253835,
253836,
254520,
254522,
254524,
254525,
254526,
254527,
254528,
254529,
254530,
254531,
255003,
255766,
255823,
255962,
256541,
256839,
256840,
256844,
256904,
256905,
256906,
256907,
256908,
258350,
258542,
259238,
259636,
259637,
259638,
259639,
259640,
259641,
259642,
259643,
259644,
259645,
259646,
259647,
259648,
259649,
259650,
259651,
259652,
259653,
259987,
260423,
260429,
260435,
260436,
260437,
260438,
260637,
260862,
260863,
261408,
261449,
261450,
261451,
261452,
261453,
261454,
261455,
261456,
261493,
261494,
261495,
262179,
262180,
262181,
263044,
263045,
263047,
263048,
263061,
263062,
263131,
263132,
263161,
263162,
263230,
263233,
263298,
263300,
263387,
263388,
263456,
263457,
263507,
263508,
263602,
263605,
263650,
263651,
263689,
263693,
263694,
263695,
263711,
263712,
263727,
263728,
263731,
263732,
263735,
263736,
263737,
263738,
263756,
263757,
263787,
263788,
263836,
263837,
264041,
264042,
264196,
264197,
264269,
264272,
264291,
264292,
264293,
264371,
264372,
264424,
264425,
264553,
264601,
264602,
264695,
264696,
264707,
264716,
264717,
264718,
264719,
264721,
264722,
264723,
264724,
264726,
264727,
264728,
264729,
264781,
264782,
264808,
264809,
264822,
264824,
264850,
264851,
264932,
264933,
264934,
264935,
265058,
265059,
265406,
265603,
265619,
265696,
265697,
265795,
265796,
267123,
267124,
267125,
267126,
267151,
267352,
267353,
267363,
267365,
267698,
267708,
267709,
267710,
267711,
267712,
267713,
267714,
267715,
267716,
267717,
267718,
267719,
267720,
267721,
267722,
267723,
267724,
267726,
267727,
267728,
267729,
267730,
267731,
267732,
267733,
267734,
267735,
267736,
267737,
267738,
267739,
267740,
267741,
267742,
267743,
267744,
267745,
267746,
267747,
267748,
267749,
267750,
267751,
267752,
267753,
267754,
267755,
267756,
267757,
267767,
267829,
267946,
268090,
268092,
268093,
268097,
268098,
268100,
268102,
268104,
268105,
268106,
268107,
268108,
268109,
268110,
268111,
268112,
268113,
268114,
268115,
268116,
268117,
268118,
268119,
268120,
268121,
268123,
268124,
268132,
268133,
268134,
268135,
268136,
268137,
268138,
268139,
268141,
268142,
268143,
268145,
268146,
268147,
268149,
268150,
268151,
268152,
268154,
268155,
268156,
268157,
268159,
268160,
268161,
268162,
268163,
268164,
268181,
268182,
268189,
268190,
268318,
268319,
268320,
268321,
268323,
268324,
268325,
268326,
268327,
268328,
268367,
268368,
268379,
268380,
268404,
268406,
268445,
268449,
268453,
268454,
268455,
268456,
268487,
268488,
268588,
268601,
268606,
268614,
268628,
268630,
268633,
268635,
268687,
268688,
268821,
268822,
269012,
269014,
269158,
269159,
269488,
269489,
270712,
270715,
270716,
270725,
270726,
270728,
270729,
270730,
270731,
270732,
270733,
270735,
270736,
270737,
270738,
270739,
270740,
270741,
270743,
270744,
270745,
270746,
270747,
270748,
270749,
270750,
270751,
270752,
270753,
270754,
270755,
270761,
270762,
270763,
270764,
270765,
270766,
270768,
270769,
270770,
270771,
270772,
270773,
270774,
270775,
270776,
270777,
270778,
270779,
270780,
270781,
270782,
270783,
270784,
270786,
270787,
270788,
270789,
270790,
270791,
270792,
270793,
270794,
270795,
270796,
270797,
270798,
270799,
270800,
270801,
270802,
270803,
270805,
270806,
270807,
270821,
270822,
270840,
270847,
270848,
270849,
270850,
270851,
270852,
270853,
270854,
270855,
270856,
270857,
270858,
270859,
270860,
270861,
270862,
270863,
270864,
270880,
270883,
270884,
270906,
270907,
270909,
270911,
270912,
270913,
270914,
270915,
270916,
270917,
270918,
270919,
271081,
271082,
271085,
271086,
271088,
271089,
271090,
271091,
271235,
271236,
271469,
271470,
271471,
271472,
271473,
271474,
271475,
271476,
271477,
271478,
271506,
271507,
271512,
271513,
271514,
271515,
271516,
271517,
271521,
271522,
271523,
271524,
271525,
272198,
272199,
273442,
273582,
273584,
273585,
273586,
273588,
273589,
273590,
273591,
273592,
273593,
273594,
273595,
273596,
273648,
273649,
273722,
273723,
273879,
273880,
273881,
273882,
273894,
273925,
273926,
273928,
273929,
274622,
274640,
274641,
274666,
274667,
274668,
274669,
274670,
274672,
274673,
274674,
274675,
274677,
274678,
274679,
274681,
274863,
274864,
274865,
274866,
274867,
274868,
274869,
274870,
274871,
274872,
274873,
274874,
274875,
274876,
274877,
274878,
274879,
274880,
274881,
274882,
274883,
274884,
275075,
275938,
275939,
275941,
275942,
275943,
275944,
275945,
275946,
275947,
275948,
275949,
275950,
275951,
275952,
278238,
278451,
278453,
278586,
278590,
279188,
279192,
279279,
279280,
279625,
279627,
281500,
281645,
281646,
281647,
281649,
281693,
281697,
281967,
281972,
282639,
282640,
282641,
282643,
282644,
282645,
282646,
282647,
282648,
282649,
282650,
282651,
282652,
282653,
282654,
282655,
282656,
282657,
282658,
282659,
282660,
282661,
283115,
283116,
283119,
283120,
283154,
283155,
283355,
283356,
283568,
283569,
283702,
283703,
283820,
283821,
283822,
283872,
283873,
283874,
283875,
284303,
284304,
284531,
284533,
284535,
284536,
284537,
284538,
284539,
284541,
284574,
284575,
285102,
285103,
285104,
285105,
285106,
285107,
285108,
285109,
285110,
285111,
285112,
285113,
285114,
285115,
285116,
285117,
285119,
285121,
285122,
285123,
285129,
285130,
285131,
285132,
285133,
286013,
286014,
286303,
286507,
286513,
286678,
286679,
287008,
287010,
287012,
287013,
287014,
287018,
287019,
287022,
287023,
287029,
287031,
287032,
287077,
287078,
287148,
287248,
287422,
287426,
287489,
287555,
287577,
287584,
287618,
287628,
287842,
287856,
287857,
287858,
287985,
288003,
288367,
288762,
288805,
288886,
289008,
289010,
289020,
289029,
289046,
289049,
289056,
289227,
289231,
289309,
292546,
292548,
292549,
292554,
295103,
295104,
295105,
295106,
297884,
297885,
297886,
297887,
298506,
298773,
298775,
298778,
298780,
299633,
299634,
299635,
299636,
299637,
299638,
299639,
299640,
299641,
299642,
299643,
299644,
300089,
300094,
300592,
300725,
303066,
304050,
304052,
304053,
304054,
304057,
304058,
304059,
304060,
304061,
304069,
304071,
304072,
304073,
304078,
304080,
304082,
304084,
304085,
304090,
304091,
304092,
304920,
305624,
306156,
306188,
306205,
306231,
306438,
306550,
306555,
306780,
307035,
307820,
308254,
308255,
308256,
308440,
308465,
308564,
310680,
315251,
315354,
316681,
316682,
316819,
316876,
319488,
319489,
323082,
323083,
323084,
323085,
323086,
325071,
325287,
327033,
327034,
327035,
327036,
327333,
331184,
331720,
331724,
333025,
333026,
333169,
338440,
339592,
344514,
363492,
391860,
391861,
396546,
407832,
407835,
407929,
407931,
407940,
407944,
407948,
407950,
407952,
407953,
407954,
407956,
407959,
407960,
407962,
407963,
407966,
407967,
407968,
407969,
433220,
435027,
435036,
435037,
435038,
435039,
435040,
435042,
435043,
435045,
435046,
435047,
435048,
435049,
435050,
435051,
435052,
435053,
435054,
435056,
435057,
435058,
435059,
435060,
435061,
435062,
435063,
435064,
435065,
435066,
435067,
435068,
435069,
435070,
435071,
435072,
435073,
435074,
435075,
435076,
435077,
435078,
435079,
454221,
455677,
1251302,
1251431,
1251460,
1251463,
1251468,
1251469,
1251471,
1251473,
1251483,
1251484,
1251485,
1251486,
1251487,
1251488,
1251489,
1251490,
1251491,
1251492,
1264967,
1266131,
1266132,
1266135,
1266137,
1266162,
1266166,
1266167,
1266171,
1266176,
1277753,
1286383,
1299936,
1307000,
},
["Gronnito sangrevil de Gladiador primigenio"] = {
186828,
},
["Intrusión"] = {
186839,
244350,
262334,
},
["Refinando cristal"] = {
186840,
},
["Disfraz de vainete"] = {
186842,
},
["Línea de veneno"] = {
186844,
},
["Señalar objetivo"] = {
186849,
186851,
186852,
186858,
186860,
186867,
186868,
252103,
333543,
432171,
},
["Aturdido en combate"] = {
186850,
186862,
186869,
},
["Maldición de fatalidad persistente"] = {
186861,
},
["Someter demonio"] = {
186870,
},
["Invocar Golpe de relámpagos"] = {
186871,
},
["Transición de Agonía de Escarcha"] = {
186888,
},
["Aura de Agonía de Escarcha"] = {
186892,
},
["Conversación al llegar a Arroyo Braden"] = {
186894,
},
["Salpicadura poderosa"] = {
186897,
},
["Teletransporte a la Antecámara"] = {
186903,
},
["Voz del Rey Exánime"] = {
186904,
},
["Invocar tirolina"] = {
186906,
187364,
},
["Celeridad inquieta"] = {
186907,
},
["Corrupted Soul Energy Periodic"] = {
186908,
},
["Teletransporte a El Nexo"] = {
186909,
},
["Teletransporte a Mannoroth"] = {
186911,
},
["Teletransporte al Portal Oscuro"] = {
186912,
},
["Tirolina"] = {
186915,
191711,
363650,
363673,
363926,
377862,
378064,
},
["Crédito del 1%"] = {
186916,
},
["Fragmento de Agonía de Escarcha"] = {
186921,
},
["Construct Teleport"] = {
186922,
},
["Entregar justicia"] = {
186927,
},
["Gracia de la Luz"] = {
186930,
216327,
216328,
249891,
250290,
295706,
},
["Luz acogedora"] = {
186934,
},
["Una audiencia con el rey"] = {
186935,
200023,
},
["Libertad de la Crematoria"] = {
186938,
186939,
186940,
},
["Sentencia del Alto Señor"] = {
186941,
231738,
231790,
383271,
383921,
449198,
},
["Protector de la hoja cinérea"] = {
186944,
},
["Docks Built Kill Credit"] = {
186948,
191501,
},
["Comprobar si los muelles ya están construidos"] = {
186949,
191500,
},
["Golpe maligno"] = {
186950,
186979,
186993,
187969,
188180,
190605,
},
["Destierro abisal"] = {
186952,
186961,
186978,
},
["Plano de la muerte abisal"] = {
186954,
190798,
190799,
190802,
},
["La Gracia de Ashildir"] = {
186962,
187785,
},
["Forma onírica"] = {
186963,
189483,
},
["Vigor del aspirante"] = {
186964,
},
["Sabiduría del aspirante"] = {
186965,
},
["P2 Transform"] = {
186966,
},
["Valía del aspirante"] = {
186972,
},
["Sentencia de Eyir"] = {
186973,
},
["Item - Priest T18 Shadow 2P Bonus"] = {
186980,
},
["Item - Priest T18 Shadow 4P Bonus"] = {
186981,
},
["Entrando en comunión"] = {
186982,
199767,
199768,
200655,
253767,
253814,
253817,
261758,
261759,
261763,
290201,
312443,
312448,
319538,
327932,
327934,
327935,
327937,
327943,
327944,
327945,
327946,
327947,
327948,
336322,
336323,
343370,
343374,
343375,
357016,
361760,
407528,
456579,
1258333,
1289336,
},
["Filos viles"] = {
186984,
},
["Poderío Sagrado"] = {
186986,
186987,
215970,
},
["Abanico de hojas máculas"] = {
186988,
186990,
186991,
186992,
},
["Muerte por flecha envenenada"] = {
186989,
},
["Exclusión"] = {
186995,
},
["Captura de dragón del duende Hojacardo"] = {
186996,
},
["Invocar captura de Hojacardo"] = {
186997,
},
["Hacer cola para Fauces de Nashal Horda"] = {
186998,
228560,
},
["Luces antiniebla de alta intensidad"] = {
187001,
},
["Tanque de tiburones adiestrados"] = {
187002,
},
["Activar portal vil"] = {
187003,
190306,
},
["Activar portal del Vacío"] = {
187006,
190307,
1288108,
},
["Encarar objetivo"] = {
187007,
433280,
},
["Mantener invocación de Crowley"] = {
187009,
},
["Cancelar invocación de Crowley"] = {
187010,
},
["Portal vil activo"] = {
187012,
},
["Portal del Vacío activo"] = {
187013,
},
["[REUSEME]"] = {
187018,
187968,
191722,
},
["Explosión de huesos"] = {
187021,
1287854,
},
["Despawn Image"] = {
187024,
},
["Machaque terráneo"] = {
187032,
187035,
188160,
410219,
},
["Big Fel Add Summon Projectile"] = {
187033,
},
["Big Fel Add Summon"] = {
187036,
},
["Big Void Add Summon"] = {
187039,
},
["Big Void Add Summon Projectile"] = {
187040,
},
["Devorar vida"] = {
187047,
},
["Peso del Vacío"] = {
187048,
187049,
},
["Marca de la Legión"] = {
187050,
187051,
188514,
190399,
211632,
250551,
1231981,
1234402,
1234403,
1234404,
1234405,
1234406,
},
["Tintar tejido"] = {
187055,
187061,
},
["Tinte ámbar"] = {
187056,
},
["Forro de caperuza de filoseda"] = {
187058,
},
["Caperuza de filoseda: capa externa"] = {
187059,
},
["Caperuza de filoseda hecha a mano"] = {
187060,
},
["Tinte verde imbuido de azufre"] = {
187062,
},
["Forro de brazal de filoseda"] = {
187064,
},
["Brazal de filoseda: capa externa"] = {
187065,
},
["Brazales de filoseda magistral"] = {
187066,
},
["Conseguir limaduras"] = {
187067,
},
["Mythic Add Mana Periodic"] = {
187070,
},
["Item - LFR T18 Cloth DPS 2P Bonus"] = {
187075,
},
["Mente alterada"] = {
187076,
304246,
307785,
},
["Item - LFR T18 Cloth DPS 4P Bonus"] = {
187079,
},
["Teletransporte a: Azsuna"] = {
187087,
},
["TEST Salvación imperecedera TEST"] = {
187088,
},
["Aura purificadora"] = {
187089,
239814,
},
["Borrasca de Espadas cosmética"] = {
187097,
},
["Sombras residuales"] = {
187099,
187100,
187103,
},
["Foco abisal destruido"] = {
187102,
},
["Clear Assault Base Tracking Quests"] = {
187109,
},
["Engendro de portador de fatalidad infernal"] = {
187111,
},
["Invocar elemental de agua de pesadilla"] = {
187116,
},
["Limpiando calderas"] = {
187118,
},
["Teletransporte a Tótem del Trueno"] = {
187119,
207954,
207955,
},
["Teletransporte a Base Tótem del Trueno"] = {
187120,
},
["Energías primigenias"] = {
187122,
187123,
187130,
1223479,
1223491,
},
["Purgar marisma muerta"] = {
187125,
},
["Levantar barrera"] = {
187128,
},
["Item - LFR T18 Cloth Healer 2P Bonus"] = {
187132,
},
["Item - LFR T18 Leather Caster DPS 2P Bonus"] = {
187133,
},
["Item - LFR T18 Leather Healer 2P Bonus"] = {
187134,
},
["Item - LFR T18 Leather Melee DPS 2P Bonus"] = {
187135,
},
["Item - LFR T18 Leather Tank 2P Bonus"] = {
187136,
},
["Item - LFR T18 Mail Agility 2P Bonus"] = {
187137,
},
["Item - LFR T18 Mail Caster 2P Bonus"] = {
187138,
},
["Item - LFR T18 Mail Healer 2P Bonus"] = {
187139,
},
["Item - LFR T18 Plate Healer 2P Bonus"] = {
187140,
},
["Item - LFR T18 Plate Melee 2P Bonus"] = {
187141,
},
["Item - LFR T18 Plate Tank 2P Bonus"] = {
187142,
},
["Item - LFR T18 Plate Tank 4P Bonus"] = {
187143,
},
["Baluarte vil"] = {
187145,
254342,
254356,
456193,
456204,
},
["Escrito de secretos"] = {
187146,
},
["Vientos viles"] = {
187147,
193906,
193907,
193908,
193909,
193910,
216681,
},
["Joya de Fuego Infernal"] = {
187150,
187174,
},
["Item - LFR T18 Plate Melee 4P Bonus"] = {
187151,
},
["Conversación entre el alcalde y Penélope"] = {
187152,
},
["Item - LFR T18 Plate Healer 4P Bonus"] = {
187155,
},
["Little Fel Add Summon"] = {
187156,
},
["Little Fel Add Summon Projectile"] = {
187157,
},
["Item - LFR T18 Mail Healer 4P Bonus"] = {
187158,
},
["Little Void Add Summon"] = {
187161,
},
["Little Void Add Summon Projectile"] = {
187163,
},
["Honor de sangre"] = {
187175,
187177,
},
["Honor de sangre: satisfecho"] = {
187178,
},
["Demonio sangriento"] = {
187179,
},
["Reacción demoníaca"] = {
187180,
187182,
189203,
},
["Luz de Argus / Alba naciente"] = {
187184,
},
["Luz de Argus"] = {
187185,
187186,
},
["Luz de Argus: desvanecida"] = {
187187,
},
["Niebla de marisma muerta"] = {
187189,
},
["Mano de sacrificio"] = {
187190,
},
["Tajo brutal"] = {
187191,
202028,
218613,
236973,
274252,
283720,
292625,
431639,
451238,
451239,
},
["Tajo entorpecedor"] = {
187194,
194584,
212755,
267899,
277479,
381519,
455865,
},
["Retroalimentación vil"] = {
187196,
235051,
},
["Alba naciente"] = {
187198,
187199,
},
["Alba naciente: nacida"] = {
187200,
},
["Protección devota"] = {
187202,
187215,
},
["Caos sobrecogedor"] = {
187204,
187209,
},
["Descarga de Thorim"] = {
187207,
},
["Mente impaciente"] = {
187213,
},
["Protección devota: juramentado"] = {
187214,
},
["Impaciencia"] = {
187216,
},
["Mordisqueo de tiburón ballena"] = {
187224,
297429,
},
["Modo morado"] = {
187225,
},
["Invocar vehículo de jugador invisible"] = {
187227,
187280,
},
["Asesinado por lanza"] = {
187234,
300998,
301170,
304956,
},
["Magnetita"] = {
187235,
187273,
},
["TEST Vision of Death"] = {
187246,
},
["Entereza del Archimago"] = {
187247,
},
["Tormenta Abisal"] = {
187250,
187254,
187255,
188537,
188551,
188558,
188561,
189893,
239969,
240763,
240782,
240784,
240790,
258515,
258583,
260324,
260325,
260326,
260327,
},
["Despertar de amatista"] = {
187251,
},
["Vara explosiva"] = {
187258,
},
["Imperativo de Aegwynn"] = {
187264,
},
["Luz cenital"] = {
187267,
187268,
},
["Fuente sangrevil - impacto"] = {
187270,
},
["Wicked Strike Test"] = {
187271,
},
["Sensibilidad etérea"] = {
187276,
},
["Invocar a Theryssia"] = {
187279,
},
["Furia de Aegwynn"] = {
187287,
},
["Regla de tres"] = {
187292,
215463,
264354,
264774,
},
["Invocar a Roblin"] = {
187296,
},
["Jale Crin de Río está cerca"] = {
187298,
},
["En todas partes a la vez"] = {
187301,
},
["Tromba torrencial"] = {
187304,
},
["Energía crepitante"] = {
187310,
224549,
246224,
321752,
391281,
391282,
1221071,
},
["Purificación Arcana"] = {
187313,
},
["Poderío de los guardianes"] = {
187318,
},
["Cólera de Aegwynn"] = {
187321,
},
["Invocar ancianos - Resolución"] = {
187324,
},
["Lazo de Luz"] = {
187326,
187407,
187428,
},
["Teletransporte a: Ciudadela del Fuego Infernal"] = {
187328,
},
["Teletransporte a: Selva de Tanaan (Alianza)"] = {
187329,
},
["Teletransporte a: Selva de Tanaan (Horda)"] = {
187330,
},
["Catabum"] = {
187331,
187333,
424907,
},
["Electrocutar ánima"] = {
187334,
},
["Cremación fantasmal"] = {
187344,
},
["Combo de guja potenciado"] = {
187347,
},
["Poder de la Crematoria"] = {
187348,
187350,
192716,
192717,
192718,
192719,
192720,
192721,
},
["Embozo espiritual"] = {
187349,
},
["Patear tentempié Hojacardo"] = {
187351,
},
["Cañones señaladores"] = {
187352,
187353,
187354,
},
["Reflejo místico"] = {
187356,
187358,
},
["Fisura inestable"] = {
187370,
219290,
387979,
387983,
},
["Esporiélago resplandeciente"] = {
187376,
},
["Comienza la invasión: Aceptar misión"] = {
187379,
},
["Comienza la invasión: Invocar a guerrero de cólera"] = {
187382,
},
["Esporala polvoriento"] = {
187383,
},
["Prole Sangrespina"] = {
187384,
},
["Tromba de caos"] = {
187385,
187394,
187412,
387984,
387985,
387986,
1230298,
},
["Invocar a Sangraviento"] = {
187387,
},
["Disparar el gancho"] = {
187388,
187390,
187391,
},
["Estructura de ataque"] = {
187389,
},
["Portal de aparición de atracador vil"] = {
187392,
},
["Hueso indestructible"] = {
187399,
},
["Energías de almas"] = {
187400,
187402,
188452,
},
["Arroyo Braden - Conversación del halcón muerto"] = {
187401,
},
["6.2 - Tanaan Invasion - Boat Scene - A - Play Scene Leaving"] = {
187403,
},
["Invocar a Dargrul"] = {
187405,
},
["La llamada de Corona de Hielo"] = {
187409,
},
["Salto descomunal"] = {
187411,
187414,
},
["Comenzar segunda invasión de Tanaan"] = {
187413,
},
["Impacto de atracador"] = {
187420,
187421,
},
["Exterminador de ánimas"] = {
187422,
},
["Fusión de grifo"] = {
187423,
187424,
},
["Duelo aéreo"] = {
187425,
},
["Poder corrupto"] = {
187427,
},
["Cuerno de Hrydshal"] = {
187429,
},
["Item - LFR T18 Cloth Healer 4P Bonus"] = {
187430,
},
["Oleada Hojacardo"] = {
187432,
},
["Item - LFR T18 Leather Caster DPS 4P Bonus"] = {
187435,
},
["Caos vil"] = {
187436,
},
["Lanzar aura de bomba de pesadilla"] = {
187437,
},
["Lanzamiento inverso de Invocar a Nyandra"] = {
187438,
},
["Imagen de Aegwynn"] = {
187443,
},
["Poder de artefacto ranurado"] = {
187446,
187447,
191787,
191790,
},
["Cráneo del jefe loco"] = {
187451,
},
["Ecos de Aegwynn"] = {
187452,
},
["Fatalidad suprema"] = {
187466,
187471,
},
["Invocar a Drago Piedranegra"] = {
187467,
},
["Portal de verdugo"] = {
187478,
},
["6.2 - Tanaan Invasion - Boat Scene - H - Play Scene"] = {
187479,
},
["Portal de alma"] = {
187480,
241646,
},
["Perder alma"] = {
187481,
},
["Destrozar cráneo"] = {
187486,
},
["Patear champiñón"] = {
187487,
},
["Esencia bruñida potente"] = {
187489,
},
["Esencia de acero forjado potente"] = {
187490,
},
["Esencia de veracero potente"] = {
187491,
},
["Esencia de tejido de maleficio potente"] = {
187492,
},
["Amplificador de taladita potente"] = {
187493,
},
["Rodahocico avanzado"] = {
187496,
},
["Reductor de silbidos bidireccional"] = {
187497,
},
["Arco cargado"] = {
187510,
},
["PE"] = {
187511,
187512,
},
["Esencia bruñida salvaje"] = {
187513,
},
["Esencia de acero forjado salvaje"] = {
187514,
},
["Esencia de veracero salvaje"] = {
187515,
},
["Esencia de tejido de maleficio salvaje"] = {
187516,
},
["Amplificador de taladita salvaje"] = {
187517,
},
["Cristal de arma salvaje"] = {
187518,
},
["Tarot embrujado salvaje"] = {
187519,
},
["Clavija de disparo de taladita"] = {
187520,
},
["Lentes bloqueadoras de rayos infraazules"] = {
187521,
},
["Descubrimiento"] = {
187531,
256799,
256800,
317965,
317966,
317967,
317968,
317969,
317970,
317973,
317974,
317975,
318013,
318014,
318039,
318040,
319244,
319246,
319247,
},
["Guardián del nido corrupto"] = {
187532,
},
["Vehículo y jinete comparten salud"] = {
187533,
},
["Suministros para mascotas vilificados"] = {
187534,
},
["Forma de ardilla mecánica"] = {
187542,
},
["Colocando explosivos"] = {
187547,
208365,
208366,
261765,
273176,
273177,
285943,
1264533,
1264627,
},
["Víctima siguiente"] = {
187549,
187739,
188013,
188014,
},
["Cría violácea"] = {
187555,
},
["Desafiante"] = {
187556,
354055,
1245827,
},
["Black Hole Beam Visual"] = {
187557,
},
["Rescatar"] = {
187558,
188842,
190238,
200385,
210250,
239447,
273168,
273712,
286773,
308075,
308076,
321938,
328166,
355169,
367294,
370409,
370412,
370665,
370666,
370667,
374286,
383420,
383739,
397277,
411226,
420217,
425654,
455967,
1237051,
1257553,
},
["Portal de invocación"] = {
187563,
208041,
239357,
331162,
},
["Explosión de la Pesadilla"] = {
187565,
203147,
203151,
203153,
213162,
214711,
277588,
},
["Restaurar estabilidad"] = {
187566,
187568,
187569,
187570,
187571,
187572,
187573,
187574,
187575,
187576,
187577,
187578,
187579,
187580,
187581,
187582,
187583,
187584,
188595,
188596,
188597,
188598,
188599,
188601,
188602,
188603,
188604,
},
["Piedra de entrenamiento de duelo vilificada"] = {
187567,
},
["Aura de Recoger muestra"] = {
187597,
187662,
},
["Item - LFR T18 Leather Healer 4P Bonus"] = {
187604,
},
["Maalus"] = {
187605,
187615,
187620,
187623,
187626,
187806,
},
["Nithramus"] = {
187607,
187611,
187616,
187625,
},
["Thorasus"] = {
187608,
187614,
187619,
187624,
},
["Sanctus"] = {
187609,
187613,
187617,
187720,
187808,
},
["Etheralus"] = {
187610,
187612,
187618,
187805,
187807,
},
["Jugar al juego del tótem"] = {
187627,
},
["Influencia totémica"] = {
187628,
},
["Disparo vil"] = {
187630,
},
["Fauces fuego vil"] = {
187631,
},
["Fatalidad explosiva"] = {
187632,
},
["Taladita de golpe crítico inmaculada"] = {
187634,
187750,
},
["Taladita de celeridad inmaculada"] = {
187635,
187637,
187754,
187756,
},
["Taladita de maestría inmaculada"] = {
187636,
187755,
},
["Taladita de versatilidad inmaculada"] = {
187639,
},
["Taladita de aguante inmaculada"] = {
187640,
187757,
},
["Creación ilusoria"] = {
187643,
187644,
187669,
187670,
187672,
187674,
},
["Abalanzamiento sanguinario"] = {
187645,
187647,
},
["Alivio vil"] = {
187649,
},
["Cuchilla de llamarada vil"] = {
187653,
},
["Ignición de hoja mácula"] = {
187656,
187661,
233563,
},
["Crédito de bomba recogido"] = {
187657,
},
["Runa explosiva potenciada"] = {
187658,
},
["Crédito de cristal apexis"] = {
187666,
},
["Enfoque de fuego"] = {
187673,
},
["La flor perfecta"] = {
187676,
},
["Ascensión de Aegwynn"] = {
187677,
187680,
210847,
},
["Invocar ensamblaje tallador de gemas"] = {
187679,
},
["Pétalo vil"] = {
187681,
},
["Cajón de llamas viles"] = {
187682,
187683,
187692,
187721,
187722,
},
["Muñeco propio"] = {
187686,
277226,
294870,
},
["Aura periódica"] = {
187687,
240788,
},
["Item - LFR T18 Mail Agility 4P Bonus"] = {
187688,
},
["Runa eliminada"] = {
187693,
},
["Radiancia sin control"] = {
187694,
},
["Poder sin control"] = {
187701,
},
["Amordazar"] = {
187707,
282220,
},
["Trinchar"] = {
187708,
205435,
220913,
231006,
270544,
277483,
285681,
315910,
315913,
321334,
},
["NLC Fight Pacing Tester"] = {
187712,
},
["Maldición de las arpías"] = {
187713,
},
["Sed febril"] = {
187715,
},
["Invocar Valkyra"] = {
187735,
},
["Vinculando a Eyir"] = {
187740,
},
["Llama caótica"] = {
187741,
187773,
},
["Invocar Val'kyr oscura"] = {
187746,
187747,
},
["Blandón de Despertar"] = {
187748,
187759,
187761,
},
["Trash Event Visual"] = {
187752,
},
["Trash Event Stalker Grow"] = {
187758,
},
["Soltar vela"] = {
187765,
},
["Visiones de tormento"] = {
187767,
218533,
218534,
218543,
218546,
},
["Invocar fantasma vrykul"] = {
187771,
},
["Corazón de cazador: misión completada"] = {
187774,
},
["Misil de tormento"] = {
187775,
352632,
353045,
},
["Volver a despertar"] = {
187777,
212051,
},
["Item - LFR T18 Mail Caster 4P Bonus"] = {
187778,
},
["_JKL Guardian Death Bug"] = {
187779,
},
["Convicción del aspirante"] = {
187780,
},
["Cancel Aura - Area Trigger Cosmetics"] = {
187784,
},
["Neutral con los Kurenai"] = {
187786,
},
["Ciudadela: Astillero, nivel 2"] = {
187787,
},
["Ciudadela: Astillero, nivel 3"] = {
187788,
},
["Nova de Pirofrío"] = {
187789,
},
["Haz de prisión"] = {
187790,
187796,
},
["Sosteniendo una lanza"] = {
187792,
205449,
},
["Descongelar catapultas"] = {
187794,
},
["Saltar a gesta prototipo"] = {
187803,
191216,
},
["Visión del elegido"] = {
187804,
225330,
},
["Carga enfurecida"] = {
187814,
187815,
},
["Cordón de anillas rizado"] = {
187817,
},
["Tensar cadena"] = {
187818,
},
["Romper recipiente de la Poza de la Luna"] = {
187820,
},
["Tregua"] = {
187825,
199743,
471798,
473459,
},
["Bendición de Ashildir"] = {
187826,
},
["Invocar a Ashildir"] = {
187829,
187830,
187831,
187832,
187858,
192298,
192470,
},
["Aparición visual de Xhul'horac"] = {
187836,
},
["Destino compartido - Eliminar auras"] = {
187861,
},
["Item - LFR T18 Leather Tank 4P Bonus"] = {
187862,
},
["Item - LFR T18 Leather Melee DPS 4P Bonus"] = {
187863,
},
["Objeto - Caballero de la Muerte T18 Profano 2P Bonificación"] = {
187865,
},
["Objeto - Caballero de la Muerte T18 Profano 4P Bonificación"] = {
187866,
},
["Objeto - Caballero de la Muerte T18 Escarcha 2P Bonificación"] = {
187868,
},
["Ruta de vuelo cosmética"] = {
187869,
},
["Objeto - Caballero de la Muerte T18 Escarcha 4P Bonificación"] = {
187870,
},
["Objeto - Caballero de la Muerte T18 Sangre 2P Bonificación"] = {
187872,
},
["Objeto - Caballero de la Muerte T18 Sangre 4P Bonificación"] = {
187873,
},
["Estallido de relámpagos"] = {
187874,
187878,
193730,
195592,
217856,
333964,
420301,
451456,
1252415,
1252433,
},
["Objeto - Druida T18 Equilibrio 2P Bonificación"] = {
187875,
},
["Objeto - Druida T18 Equilibrio 4P Bonificación"] = {
187877,
},
["Mirada al Vacío"] = {
187879,
310390,
310393,
310396,
310404,
310406,
1223666,
1223667,
1223671,
1223715,
},
["Descarga deslumbrante"] = {
187892,
432989,
},
["Despertar congelado"] = {
187894,
201142,
},
["Derrumbamiento catastrófico"] = {
187896,
187897,
337336,
337337,
},
["Vara deslumbrante"] = {
187935,
188095,
},
["Monstruosidad enloquecida"] = {
187970,
187981,
},
["Deslumbrado"] = {
187973,
187982,
321192,
364863,
401905,
403202,
1271299,
},
["Puntuación de la vara deslumbrante"] = {
187974,
},
["Tamaño de la vara deslumbrante"] = {
187980,
},
["Magnetita cargada"] = {
187985,
187987,
187988,
280633,
280634,
404669,
},
["Portal destructor"] = {
187993,
},
["Destruir vela"] = {
188001,
},
["Grito brutal"] = {
188004,
188012,
},
["Aura de vela de pesadilla"] = {
188005,
},
["Rebote Arcano"] = {
188006,
196028,
210817,
371666,
1223800,
1223801,
},
["Explosión de celador de las runas"] = {
188009,
},
["Poción de sanación antigua"] = {
188016,
188297,
188299,
188300,
},
["Poción de maná antigua"] = {
188017,
188301,
188302,
188303,
},
["Poción de rejuvenecimiento antigua"] = {
188018,
188304,
188305,
188306,
},
["Jarabe de magia pura"] = {
188019,
188151,
188152,
188153,
188155,
188178,
188227,
188307,
188308,
188309,
188854,
188856,
},
["Elixir nemoroso"] = {
188020,
188310,
188311,
188312,
},
["Elixir de avalancha"] = {
188021,
188313,
188314,
188315,
188414,
188416,
},
["Reino de los espíritus"] = {
188023,
235621,
239003,
1266238,
},
["Poción de soplo aéreo"] = {
188024,
188319,
188320,
188321,
},
["Piedra de alquimista infernal"] = {
188026,
188322,
188323,
188324,
237235,
},
["Poción de gracia letal"] = {
188027,
188325,
188326,
188327,
208646,
208653,
},
["Poción de la vieja guerra"] = {
188028,
188328,
188329,
188330,
233150,
},
["Poción inalterable"] = {
188029,
188331,
188332,
188333,
},
["Poción de torrente Ley"] = {
188030,
188334,
188335,
188336,
},
["Frasco del pacto murmurado"] = {
188031,
188337,
188338,
188339,
},
["Frasco del séptimo demonio"] = {
188033,
188340,
188341,
188342,
},
["Frasco del sinfín de ejércitos"] = {
188034,
188343,
188344,
188345,
},
["Frasco de las diez mil cicatrices"] = {
188035,
188346,
188347,
188348,
},
["Caldera de espíritus"] = {
188036,
188115,
188349,
188350,
188351,
},
["Invocar a Taldath"] = {
188037,
189977,
},
["Brillo estelar"] = {
188038,
},
["Tarro pútrido"] = {
188039,
188040,
223799,
},
["Bendición de Sondaluz"] = {
188042,
188051,
201948,
},
["Empapado en agualuna"] = {
188044,
188066,
},
["Misil de hada"] = {
188046,
},
["Mordiendo el polvo"] = {
188047,
},
["Latigazo abrasador"] = {
188059,
188060,
188076,
188100,
189981,
190006,
190007,
190013,
190301,
},
["Tormenta de caos permitida"] = {
188062,
},
["Completar prueba"] = {
188064,
},
["Tomando armas"] = {
188067,
188068,
188074,
},
["Orb of Destruction Visual"] = {
188069,
},
["Destrucción vil"] = {
188072,
204452,
204453,
204876,
204878,
220501,
},
["Arrebato dimensional"] = {
188073,
},
["Recolectar médula"] = {
188077,
},
["Mano oprimente"] = {
188078,
188082,
188088,
229022,
229023,
236751,
},
["Alaluna hada"] = {
188083,
},
["Tiburón de la izquierda"] = {
188084,
188094,
188096,
},
["Tejeduría infernal"] = {
188085,
188087,
},
["Bendición feérica"] = {
188086,
},
["Gracia letal"] = {
188091,
},
["Golpe vil potenciado"] = {
188092,
418464,
},
["Impacto de salto con escudo"] = {
188093,
},
["Salto con escudo"] = {
188097,
188098,
},
["Heridas fatales"] = {
188099,
287672,
},
["Engendrar: explosión de Naturaleza"] = {
188102,
},
["Explosión localizada"] = {
188104,
188106,
},
["Forja profana"] = {
188108,
},
["Rareza dimensional"] = {
188109,
},
["Cementerio Cresta Cuervo"] = {
188110,
},
["Frasco de espíritu"] = {
188116,
},
["Tyrande Susurravientos"] = {
188117,
},
["Interrogatorio de demonios: resultado 1"] = {
188118,
},
["Interrogatorio de demonios: resultado 2"] = {
188119,
},
["Interrogatorio de demonios: resultado 3"] = {
188120,
},
["Interrogatorio de demonios: resultado 4"] = {
188122,
},
["Llamas de los caídos"] = {
188154,
188161,
188167,
188170,
188171,
},
["Latigazo abrasador bloqueado"] = {
188157,
},
["Patada de mula"] = {
188165,
188166,
},
["Ascua repentina"] = {
188168,
},
["Fragmentos de cuchilla"] = {
188169,
188207,
197920,
209718,
},
["Foco personal"] = {
188172,
188175,
},
["Interacción con Señor del Terror sangrante"] = {
188174,
},
["Dominar voluntad"] = {
188177,
},
["Barra de tempestad"] = {
188179,
},
["Reducción de controlador de tempestad"] = {
188186,
},
["Reducción de poder de tempestad"] = {
188187,
},
["Aumento de poder de tempestad"] = {
188188,
},
["Item - Hunter T18 Marksmanship 2P Bonus"] = {
188190,
},
["Item - Hunter T18 Marksmanship 4P Bonus"] = {
188191,
},
["Leyendo"] = {
188192,
188872,
210401,
215272,
215278,
215298,
228937,
243876,
243878,
243880,
243930,
243936,
243947,
243954,
245653,
290602,
290603,
303993,
310659,
312393,
317901,
352486,
353824,
354222,
356203,
356208,
356214,
356215,
356216,
356258,
356373,
356615,
371883,
376362,
377712,
383901,
383902,
383903,
383904,
383905,
383906,
383907,
383908,
383909,
383910,
383911,
389743,
395613,
396727,
426210,
427693,
450934,
450935,
450936,
450937,
450938,
450940,
450942,
450943,
450944,
450945,
450947,
470494,
1228282,
1254495,
1255692,
1259300,
1259301,
1259302,
1259303,
1259305,
1259306,
1259307,
1259308,
1259309,
1259310,
1259313,
1303861,
},
["Pista 3"] = {
188193,
228939,
},
["Silla de champiñón de cueva"] = {
188194,
},
["Envío de cuero 3"] = {
188197,
},
["Item - Hunter T18 Survival 2P Bonus"] = {
188198,
},
["Item - Hunter T18 Survival 4P Bonus"] = {
188199,
},
["Item - Hunter T18 Beast Mastery 2P Bonus"] = {
188200,
},
["Item - Hunter T18 Beast Mastery 4P Bonus"] = {
188201,
},
["Prender llamas"] = {
188208,
279489,
279491,
279494,
279501,
},
["Médula recolectada"] = {
188209,
},
["Cauterización vil"] = {
188213,
},
["Choque de tormenta"] = {
188214,
381530,
396206,
1246210,
1262602,
1278253,
},
["Jaina Valiente"] = {
188217,
283992,
},
["Lanzamiento de médula"] = {
188218,
188219,
},
["Lanzar cajón de explosivos"] = {
188221,
},
["_JKL Mushroom Test"] = {
188222,
},
["Impacto de cajón de explosivos"] = {
188223,
},
["Haz de lava vil"] = {
188225,
205118,
},
["Pequeño casco de vikingo"] = {
188226,
},
["Sombrero de Barbaférrea"] = {
188228,
},
["Pequeño embozo de ninja"] = {
188230,
},
["Residuo vil"] = {
188231,
221676,
221680,
1214079,
},
["Espada de la verdad"] = {
188232,
188233,
188377,
},
["Foco suave"] = {
188234,
},
["Canalización de haz vil"] = {
188237,
},
["Pequeño yelmo de placas"] = {
188239,
},
["Pequeño sombrero de pirata"] = {
188241,
},
["Ovación de Diablo"] = {
188243,
},
["Destrucción de Fuego Infernal"] = {
188248,
},
["Seguidor: Altruis el Sufridor"] = {
188249,
},
["Reservas de munición"] = {
188250,
},
["Escáner aéreo automatizado"] = {
188251,
},
["Horno de fundición"] = {
188252,
192039,
194487,
194522,
375510,
},
["Dependencias adicionales"] = {
188253,
},
["Lanzador de humo vil"] = {
188254,
},
["Zona de almacenaje de comida"] = {
188255,
},
["Catalejo fantasmal"] = {
188256,
},
["Estabilizador interno giroscópico"] = {
188257,
},
["Rompehielos"] = {
188258,
377105,
392950,
1285778,
},
["Tanques de nitrocombustible"] = {
188259,
},
["Minas ruidosas Q-43"] = {
188260,
},
["Tripulación de lobos de mar"] = {
188261,
},
["Campo de amplificación sónica"] = {
188262,
},
["Timón de verahierro"] = {
188263,
},
["Red de pesca colmillarr"] = {
188264,
},
["Insumergible"] = {
188265,
},
["Módulo de recuperación de restos"] = {
188266,
},
["Golpe de carga"] = {
188269,
},
["Chirrido intenso"] = {
188270,
},
["Usado para que la Rangari vil Anaara no vuelva a entrar en sigilo"] = {
188274,
},
["Disparo espectral"] = {
188279,
},
["Sylvanas Brisaveloz"] = {
188280,
},
["Sanación de sacerdotisa"] = {
188285,
1307233,
},
["Príncipe Arthas Menethil"] = {
188289,
},
["Estocada etérea"] = {
188291,
},
["Bomba de fuego reforzada"] = {
188293,
188294,
},
["Chorro de marisma muerta"] = {
188295,
},
["Llamar a Sangraviento"] = {
188296,
},
["Brebajeskaggl"] = {
188316,
188317,
188318,
},
["Haz Putrileña"] = {
188354,
},
["Revelaciones oscuras: invocar montura Nethrandamus"] = {
188357,
},
["Objetivo de Cauterización vil"] = {
188359,
},
["Aura de las Sombras"] = {
188360,
351470,
363191,
363228,
},
["Crear envío - Astillero - Transportador - Ambos - Tutorial"] = {
188361,
},
["Shhhhhh..."] = {
188363,
},
["Trampa de escoria"] = {
188364,
188367,
188373,
188376,
},
["Fuego de las Sombras"] = {
188366,
},
["Energizar tempestad"] = {
188372,
},
["Durotan habla"] = {
188374,
},
["Aumento de controlador de tempestad"] = {
188379,
},
["Aura de la verdad"] = {
188381,
},
["Maladaar habla"] = {
188382,
},
["Charco de la verdad"] = {
188383,
},
["Invocar a Altruis el Sufridor"] = {
188388,
188415,
222927,
},
["Pelota"] = {
188390,
393253,
},
["Invocar a Nethrandamus"] = {
188392,
188420,
188459,
188525,
188707,
188717,
188824,
},
["Desenfreno trastornado"] = {
188394,
188396,
188399,
},
["Hoguera de llama vil"] = {
188401,
188409,
},
["Aliento tormentoso"] = {
188404,
192959,
192961,
192984,
192992,
192993,
212513,
212852,
213058,
231009,
237913,
311163,
311168,
311173,
371951,
376134,
391726,
391727,
392701,
394988,
394993,
},
["Provocar a la doncella escudera"] = {
188407,
},
["Invocar holograma de Cresta Cuervo"] = {
188412,
},
["Montar sobre grifo de asalto"] = {
188417,
},
["Invocar a Altruis"] = {
188418,
188419,
188458,
188460,
188472,
188522,
188710,
188825,
222350,
},
["Cofre de Fuego Infernal"] = {
188421,
},
["Guantes de Fuego Infernal"] = {
188422,
},
["Yelmo de Fuego Infernal"] = {
188423,
},
["Pantalones de Fuego Infernal"] = {
188425,
},
["Sobrehombros de Fuego Infernal"] = {
188426,
},
["Distintivo de Fuego Infernal"] = {
188427,
},
["Liberar águila"] = {
188432,
},
["Agujero de vórtice de sombras"] = {
188433,
},
["Águila atrapada"] = {
188434,
},
["Allari la Devoraalmas: Haz de la Guadaña de Almas"] = {
188437,
},
["Perturbación de la realidad"] = {
188441,
},
["Beber con rifle"] = {
188442,
},
["Tenazario enorme"] = {
188446,
},
["Patear carpa"] = {
188447,
196798,
296563,
},
["Toque vil abrasador"] = {
188448,
188450,
},
["Explosión infernal"] = {
188449,
202661,
215354,
239330,
394426,
438447,
},
["Controlador abisal"] = {
188451,
},
["Distracción aleteadora"] = {
188453,
},
["11.º aniversario de WoW"] = {
188454,
},
["Caparazón punzante"] = {
188456,
},
["Muerte de fragmento"] = {
188457,
},
["Liberar prisionero 3"] = {
188463,
},
["Criatura: Forma de vuelo épica (elfo de la noche)"] = {
188464,
235571,
},
["Pulverizador de insectos"] = {
188465,
188466,
190419,
190420,
204484,
},
["Poder de la Luna sangrienta"] = {
188467,
},
["Nether Control Ping"] = {
188468,
},
["Tormenta de espinas"] = {
188470,
188471,
},
["Infección vil"] = {
188479,
188482,
188483,
235438,
235504,
235517,
},
["Invocar larvas enemigas"] = {
188481,
188487,
190421,
},
["Dolencia vil"] = {
188484,
},
["Canalización vil"] = {
188485,
195898,
214820,
215282,
228243,
229992,
230001,
230860,
232325,
232501,
233324,
234145,
234149,
236484,
237587,
237692,
237706,
237888,
240638,
241024,
242061,
242679,
243513,
244481,
245270,
245915,
247596,
248541,
249157,
249172,
249179,
251154,
253390,
255246,
418037,
},
["Explosión vil enorme"] = {
188488,
},
["Cántico de furia"] = {
188489,
188491,
389275,
389276,
},
["Fauces rancias"] = {
188492,
188493,
188494,
205549,
205609,
215404,
215405,
},
["Visión espectral"] = {
188501,
199461,
199490,
202688,
215725,
220239,
220243,
233028,
320379,
1251417,
1251707,
1268900,
},
["Invocar a Allari"] = {
188502,
188518,
188688,
188689,
188708,
188814,
189978,
189979,
189980,
},
["Jabalí vil"] = {
188507,
},
["Aura de invocación de disipar a Jarod"] = {
188509,
232600,
},
["Machaque de Graggra"] = {
188510,
188511,
188516,
},
["Añublo explosivo"] = {
188515,
188574,
},
["Mirada espeluznante"] = {
188519,
},
["Tótem de terremoto pasivo"] = {
188524,
},
["Invocar a Illidari"] = {
188527,
188528,
188529,
188690,
188691,
224838,
},
["Aojos de arpía: explosión de bolsa de maleficio"] = {
188535,
},
["Encuentro con la Reina: Ritual completado"] = {
188539,
},
["NPC Smasher"] = {
188549,
},
["Invocador eredar: Omnicanal vil"] = {
188560,
},
["Prisión de alma"] = {
188567,
188568,
188573,
188609,
188873,
193125,
193166,
241207,
241208,
},
["¡Se vuelca!"] = {
188570,
},
["Locura desatada"] = {
188571,
188578,
188605,
188612,
188619,
},
["NPC Threat Passive Effect"] = {
188581,
},
["NPC Threat Passive"] = {
188582,
},
["Invocar a Jale Crin de Río"] = {
188583,
},
["Antracito"] = {
188587,
},
["Elemental de Fuego"] = {
188592,
198067,
263819,
},
["Descarga de cumbre vil a Mannoroth"] = {
188611,
},
["Elemental de Tierra"] = {
188616,
198103,
235429,
},
["Protección de objetivo"] = {
188617,
},
["Nacimiento de visión de pesadilla"] = {
188620,
},
["Vengeance Cosmetic"] = {
188621,
},
["Corromper lo salvaje"] = {
188622,
},
["Velhari Cosmetic"] = {
188623,
},
["Tajo pesado"] = {
188625,
189869,
257287,
257288,
257289,
257292,
279760,
279761,
279762,
279763,
1213140,
1213141,
},
["Entrenamiento de escudo vrykul"] = {
188635,
},
["Destrozar los huesos"] = {
188639,
},
["Colisión de truenos"] = {
188644,
},
["Fuerza del Aspecto de la Tierra"] = {
188647,
},
["Oleada de Fuego del tótem de tempestad"] = {
188650,
188653,
},
["Voz resonante"] = {
188651,
1243660,
},
["Fixate Periodic"] = {
188654,
},
["Encontrar a Maiev"] = {
188657,
188684,
},
["Antes de que nos superen en número: Teletransporte de la Reina de la Progenia Tyranna"] = {
188658,
},
["Seguidora: Allari la Devoraalmas"] = {
188659,
},
["6.2 - Tanaan Invasion - Boat Scene - Taxi"] = {
188661,
},
["Hambre eterna"] = {
188666,
203462,
208985,
216758,
270212,
270361,
337381,
1268903,
},
["Flagelo atormentador"] = {
188671,
205595,
224649,
},
["Blindaje reflectante"] = {
188672,
203234,
},
["Tormento de pesadilla"] = {
188673,
189958,
189960,
189966,
189967,
189975,
226227,
},
["Espesagua"] = {
188674,
},
["Destilado de elemental"] = {
188676,
},
["Generic - 1s Fade In"] = {
188678,
},
["Tenacidad imparable"] = {
188692,
},
["Ráfaga vil apocalíptica"] = {
188693,
188703,
190651,
},
["Con la recompensa en mente: Alma de erradicador apocalíptico"] = {
188695,
},
["Almizcle de murciélago"] = {
188696,
},
["Sombras sepulcrales"] = {
188700,
340092,
341202,
350964,
},
["Bebé tauren flotante"] = {
188702,
},
["Invocar protector de hierbas de Tanaan"] = {
188705,
},
["Forzar Invocar protector de hierbas de Tanaan"] = {
188706,
},
["6.2 - Tanaan Invasion - Boat Scene - A - Play Scene Arriving"] = {
188712,
},
["Guardaespaldas Mechanegra"] = {
188713,
188716,
},
["Invocar a Addie"] = {
188720,
194936,
194964,
194977,
},
["Addie está cerca"] = {
188723,
194937,
194963,
194978,
},
["Carpa"] = {
188729,
188740,
281597,
304618,
},
["Cohetes temerarios"] = {
188732,
188733,
460587,
},
["Mecatraje"] = {
188739,
},
["Tesoros de Monte Alto"] = {
188741,
},
["Test Black Out Screen"] = {
188743,
},
["Cosmético: explosión estructural"] = {
188744,
216994,
},
["Bombas locas"] = {
188747,
188765,
},
["Comprobación de área de carpa"] = {
188748,
262756,
},
["Esencia destilada de Zanzil"] = {
188755,
188756,
},
["Cosmético: nova de explosión estructural"] = {
188760,
},
["Quiebravoluntades"] = {
188763,
237585,
253624,
322823,
323024,
323026,
1264367,
1296733,
},
["Rastreador ensangrentado"] = {
188767,
},
["Descarga de relámpagos de tempestad"] = {
188768,
},
["Portador de vela"] = {
188769,
},
["Bonificación de Tanaan"] = {
188772,
},
["Lanzabombas sumergido"] = {
188773,
188777,
},
["Poderío de los vrykuls"] = {
188778,
188783,
189041,
189046,
},
["Premonición"] = {
188779,
428924,
443056,
450796,
},
["P4 Skybox"] = {
188781,
},
["Invocar gárgolas perseguidoras"] = {
188785,
188786,
},
["Cancelar marcas de vagante nocturno"] = {
188797,
188798,
},
["Forzar alquimia"] = {
188799,
},
["Transmutación salvaje"] = {
188800,
188801,
188802,
224505,
224506,
},
["Visión de Syndrelle"] = {
188817,
},
["Grilletes de las Sombras"] = {
188818,
237584,
253625,
},
["Invocar mascota de cazador"] = {
188819,
189436,
193916,
},
["Rugido de depredador"] = {
188833,
},
["Efectos secundarios del brebaje de champiñones"] = {
188840,
192489,
},
["Potenciar objeto"] = {
188845,
189832,
189833,
301708,
},
["Engendro de salpicadura de sangre"] = {
188847,
},
["Lamento angustioso"] = {
188851,
},
["Sombras devoradoras"] = {
188858,
},
["Guarida de Neltharion"] = {
188860,
219727,
},
["Portal al mundo de la Legión"] = {
188861,
},
["6.2 - Tanaan Invasion - Boat Scene - H - Play Scene Leaving"] = {
188862,
},
["Aura fantasmal"] = {
188874,
227526,
230196,
236752,
1286911,
},
["Invocar a Theryssia: lanzamiento de la IA"] = {
188877,
},
["Invocar acechador de almas voraz"] = {
188890,
188891,
},
["Descarga explosiva"] = {
188892,
1252409,
},
["Invocar mecanopío"] = {
188897,
},
["Nave de la Legión cosmética"] = {
188899,
201057,
207004,
213496,
217825,
235782,
},
["Artillería vil"] = {
188901,
188902,
192942,
192946,
192964,
207540,
207541,
212437,
223951,
225717,
225718,
228701,
232425,
232435,
233944,
233945,
241973,
},
["Remodelar"] = {
188903,
},
["Cebo para frenesís bocaviles"] = {
188904,
},
["Golpe aterrador"] = {
188907,
252027,
},
["Invocar vigías de la cosecha"] = {
188910,
},
["Fuego de los Cuerno del Cielo"] = {
188911,
188914,
},
["Eliminar visión de Syndrelle"] = {
188915,
},
["Invocar vigía de la cosecha"] = {
188916,
188917,
},
["Sujetar arma de fuego"] = {
188921,
188943,
},
["Teletransporte al Bastión Alma Vil"] = {
188922,
210920,
},
["Mordisco inmolador"] = {
188924,
},
["Descarga de tormento"] = {
188927,
},
["Catalizador de caldera"] = {
188932,
188956,
188990,
188991,
188994,
189007,
},
["Paso del Vacío volátil"] = {
188939,
224179,
},
["Bomba de caos"] = {
188944,
188945,
189054,
189119,
189120,
189122,
189642,
189643,
189644,
189702,
189703,
189704,
189712,
189716,
189719,
190205,
190234,
190263,
200819,
200820,
205726,
216812,
},
["Misión Reunión Cantosombrío Invocar a Maiev"] = {
188954,
},
["Misión Reunión Cantosombrío Invocar a Jarod"] = {
188955,
},
["6.2 Raid Bonus Roll Loot - Boss 01"] = {
188958,
},
["6.2 Raid Bonus Roll Loot - Boss 02"] = {
188959,
},
["6.2 Raid Bonus Roll Loot - Boss 03"] = {
188960,
},
["6.2 Raid Bonus Roll Loot - Boss 04"] = {
188961,
},
["6.2 Raid Bonus Roll Loot - Boss 05"] = {
188962,
},
["6.2 Raid Bonus Roll Loot - Boss 06"] = {
188963,
},
["6.2 Raid Bonus Roll Loot - Boss 07"] = {
188964,
},
["6.2 Raid Bonus Roll Loot - Boss 08"] = {
188965,
},
["6.2 Raid Bonus Roll Loot - Boss 09"] = {
188966,
},
["6.2 Raid Bonus Roll Loot - Boss 10"] = {
188967,
},
["6.2 Raid Bonus Roll Loot - Boss 11"] = {
188968,
},
["6.2 Raid Bonus Roll Loot - Boss 12"] = {
188969,
},
["6.2 Raid Bonus Roll Loot - Boss 13"] = {
188970,
},
["6.2 Raid Bonus Roll Loot - World Boss 01"] = {
188971,
},
["6.2 Raid Bonus Roll Prompt - Boss 01"] = {
188972,
},
["6.2 Raid Bonus Roll Prompt - Boss 02"] = {
188973,
},
["6.2 Raid Bonus Roll Prompt - Boss 03"] = {
188974,
},
["6.2 Raid Bonus Roll Prompt - Boss 04"] = {
188975,
},
["6.2 Raid Bonus Roll Prompt - Boss 05"] = {
188976,
},
["6.2 Raid Bonus Roll Prompt - Boss 06"] = {
188977,
},
["6.2 Raid Bonus Roll Prompt - Boss 07"] = {
188978,
},
["6.2 Raid Bonus Roll Prompt - Boss 08"] = {
188979,
},
["6.2 Raid Bonus Roll Prompt - Boss 09"] = {
188980,
},
["6.2 Raid Bonus Roll Prompt - Boss 10"] = {
188981,
},
["6.2 Raid Bonus Roll Prompt - Boss 11"] = {
188982,
},
["6.2 Raid Bonus Roll Prompt - Boss 12"] = {
188983,
},
["6.2 Raid Bonus Roll Prompt - Boss 13"] = {
188984,
},
["6.2 Raid Bonus Roll Prompt - World Boss 01"] = {
188985,
},
["Aura infalible ocular"] = {
188988,
},
["Actualizar pistas sobre las bombas"] = {
188992,
},
["Alma agotada"] = {
188998,
},
["Explosión de campamento de CD"] = {
189002,
},
["Teletransportar a Eyir"] = {
189005,
},
["Descarga de trabuco"] = {
189011,
189021,
},
["Comprobar Cringrís"] = {
189014,
},
["Comprobar Sylvanas"] = {
189015,
},
["El secreto del moco"] = {
189016,
},
["Mano derecha cosmético"] = {
189028,
},
["Combate con Cringrís"] = {
189033,
},
["Potenciar Agonía de Escarcha de Ner'zhul"] = {
189034,
},
["Alfanje con púas"] = {
189035,
},
["Setas lunares purificadas"] = {
189036,
},
["Trampa sigilosa"] = {
189039,
189050,
},
["Maldición de los profanados"] = {
189040,
},
["Gronnito sangrevil de Gladiador salvaje"] = {
189043,
},
["Gronnito sangrevil de Gladiador belicista"] = {
189044,
},
["Fase de sombra vil"] = {
189047,
},
["Muerte de Cringrís"] = {
189051,
},
["Golpe desvanecedor"] = {
189052,
},
["Disparar a Cringrís"] = {
189058,
190054,
},
["Escamas de la tierra"] = {
189059,
189064,
203559,
},
["Lujuria vil"] = {
189061,
},
["Grito de los olvidados"] = {
189068,
219108,
},
["Oscuridad vinculante"] = {
189071,
189072,
189073,
},
["Vórtice inminente"] = {
189078,
},
["Machaque y azote"] = {
189079,
189282,
189284,
189788,
189791,
189793,
189798,
189801,
1263444,
},
["Frío como el hielo"] = {
189080,
241554,
242100,
242151,
245025,
245026,
},
["Radio de explosión"] = {
189086,
1248016,
},
["Golpe de céfiro"] = {
189089,
},
["Ambidexteridad"] = {
189092,
284135,
341542,
381822,
},
["Sobrepotenciado"] = {
189097,
},
["Otorgar puntos de invasión por salud máxima"] = {
189103,
},
["Tajo intenso"] = {
189108,
},
["Almas"] = {
189113,
189115,
},
["Golpe acrobático"] = {
189116,
189121,
},
["Alma flechada"] = {
189117,
},
["Teletransportar guerrero a la Pesadilla"] = {
189125,
},
["Pesadilla de amuleto"] = {
189126,
},
["Teletransportar guerrero de vuelta al amuleto"] = {
189130,
},
["Resistiendo"] = {
189131,
},
["Aura activa de fuente de poder de la Legión"] = {
189136,
},
["Solo las botas"] = {
189144,
},
["Malo hasta la médula"] = {
189147,
},
["Crear detonador"] = {
189152,
},
["Lanzamiento de la IA: leyendo"] = {
189153,
},
["Hielo en las venas"] = {
189154,
},
["Lamento de muerte"] = {
189157,
194684,
},
["Muros"] = {
189161,
},
["Invierno mortal"] = {
189164,
287250,
287254,
289959,
},
["Desaparición de estructura"] = {
189167,
},
["Viento de supresión"] = {
189168,
},
["El sonido de lo inevitable"] = {
189173,
},
["Barril de peste en llamas"] = {
189176,
},
["Barra de muertes de la Legión"] = {
189177,
},
["Sujetar barril de peste"] = {
189178,
217948,
},
["Bola espejada"] = {
189180,
204917,
},
["Álzate y sirve"] = {
189181,
},
["Tótem de los vientos"] = {
189182,
},
["Alma gélida"] = {
189184,
204957,
204959,
},
["Espadas cristalinas"] = {
189186,
205159,
205160,
205164,
205165,
214838,
243122,
},
["Logística mejorada"] = {
189189,
},
["Ver trabajar al profesor Palin"] = {
189191,
},
["¡PRONTO DISPONIBLE!"] = {
189196,
189220,
},
["Hachas de rebote"] = {
189200,
189216,
},
["Haz de resguardo"] = {
189204,
189206,
189299,
189645,
200975,
291291,
},
["Acuerdo comercial: Arakkoa desterrados"] = {
189205,
},
["Error en el portal"] = {
189207,
},
["BOT - Stat Test"] = {
189208,
190695,
},
["Portal to Draenor Visual"] = {
189211,
},
["Invocar portal a Draenor"] = {
189212,
},
["Teletransporte al exterior"] = {
189221,
308695,
311199,
448440,
},
["Fase del Valle Pluma Oscura"] = {
189224,
},
["Pájaro de fuego"] = {
189227,
},
["Visión de alma"] = {
189229,
},
["Armadura fantasmagórica"] = {
189231,
},
["Disparo de ballesta"] = {
189241,
194155,
},
["Cuerno de Havi"] = {
189244,
},
["Reinicio de trampas"] = {
189249,
189253,
},
["Destruyendo"] = {
189251,
190350,
192511,
194107,
194308,
195216,
195481,
196968,
198739,
198740,
198741,
209778,
209779,
210329,
210330,
217794,
217795,
219041,
219058,
219970,
220087,
221586,
228208,
229717,
229864,
229880,
230493,
231204,
231458,
232668,
232677,
232678,
232680,
232682,
232683,
233643,
233644,
233965,
234038,
234076,
234077,
234078,
234528,
235714,
235817,
236562,
236719,
237142,
237548,
239431,
240091,
240774,
246188,
246276,
247868,
247869,
247873,
248308,
248311,
248314,
248478,
248483,
250484,
250491,
251290,
251805,
252470,
252662,
253071,
253090,
253514,
253515,
254279,
254380,
258780,
259064,
259486,
260602,
263347,
264369,
266506,
268505,
272460,
272632,
272633,
274044,
274326,
274349,
275044,
277912,
278167,
278226,
282184,
282365,
282565,
282719,
284905,
287689,
291891,
294724,
295296,
297265,
298865,
298867,
300057,
301671,
306394,
307631,
308099,
309013,
311262,
312039,
312040,
312044,
313200,
313201,
313203,
315618,
316625,
319397,
320647,
321523,
322750,
330544,
330598,
330600,
330602,
353974,
354733,
360200,
360216,
364084,
364189,
366204,
367661,
369260,
369607,
370683,
371378,
371784,
373153,
373287,
373699,
375268,
375297,
375302,
375337,
376008,
376066,
376980,
377611,
398740,
398742,
400139,
401171,
407379,
407486,
408589,
410868,
412224,
412268,
412438,
412559,
417539,
417611,
418298,
419544,
426472,
428224,
428452,
430919,
433835,
438327,
438472,
442385,
443795,
444481,
444482,
452511,
453284,
458912,
459345,
461229,
463207,
1213200,
1219026,
1221139,
1223358,
1223360,
1226057,
1226819,
1226820,
1233177,
1233920,
1236850,
1237359,
1242167,
1242170,
1244179,
1246720,
1247988,
1250939,
1252430,
1253092,
1254741,
1258815,
1261372,
1262699,
1265897,
1271947,
1272315,
1279786,
1286543,
1286601,
1289573,
1291665,
1292548,
1294650,
1295766,
1295791,
1296740,
1297019,
1302053,
},
["Merodeador de montaña"] = {
189252,
235519,
239577,
},
["Babas necróticas"] = {
189255,
332902,
332952,
332953,
332954,
332956,
343050,
},
["Epílogo"] = {
189256,
210742,
},
["Esencia torturada cosmética"] = {
189257,
},
["Mayal de barrido"] = {
189259,
189262,
},
["Alma rajada"] = {
189260,
247444,
434424,
},
["Inhalación masiva"] = {
189264,
},
["Obelisco primigenio corrupto"] = {
189269,
189428,
},
["Frenesí de Cringrís"] = {
189270,
189271,
189630,
},
["Lanzar gesta del Legado de Rompehielo"] = {
189274,
},
["La caída de El Abrasacielos"] = {
189275,
},
["NPC Control Aura"] = {
189283,
},
["Escombros infernales"] = {
189285,
189286,
},
["Furia de la Legión"] = {
189291,
},
["Príncipe Malchezaar"] = {
189296,
},
["Sátiro Illidari"] = {
189297,
},
["Can del averno sañoso"] = {
189298,
},
["Rey de la selva"] = {
189325,
189326,
203052,
203059,
203080,
429075,
},
["Fragmento de Cyrukh"] = {
189357,
},
["Gronnito puñocarbón"] = {
189364,
},
["Mente rápida"] = {
189375,
},
["Medallón de la Legión"] = {
189389,
},
["Convertir en petróleo"] = {
189419,
},
["Convertir en conquista"] = {
189420,
190471,
},
["Invocar tentáculo del Vacío"] = {
189422,
312729,
312730,
},
["[DND] Launch"] = {
189423,
},
["Ola de Estallido masivo potenciado"] = {
189424,
},
["Marcador de la mina de la ciudadela"] = {
189437,
},
["Velas"] = {
189438,
},
["Invocar chalupa del capitán"] = {
189439,
},
["Golpe guardián"] = {
189441,
},
["Actual"] = {
189443,
189458,
},
["Hielo cortante"] = {
189445,
189487,
189510,
211067,
232659,
232660,
232661,
},
["Fuente de sueño"] = {
189446,
210743,
210832,
},
["Reverberaciones de la Pesadilla"] = {
189448,
},
["Absorción de clon soñador"] = {
189449,
},
["Dardo de cerbatana"] = {
189453,
246146,
},
["Lanzamiento de red"] = {
189459,
399933,
399935,
},
["Tesoro pequeño"] = {
189461,
},
["Invocar tesoro pequeño"] = {
189462,
189485,
},
["En la zona de juegos de Sanguino"] = {
189465,
},
["Patada con giro"] = {
189469,
197250,
},
["Revelación de Varedis Alma Vil"] = {
189475,
189501,
},
["Sueños retorcidos"] = {
189479,
189625,
},
["Oso Pelerizo"] = {
189481,
201285,
},
["Invocar infernal impresionante"] = {
189491,
189494,
189495,
},
["Ola enorme"] = {
189492,
},
["No será el objetivo de Lanza explosiva"] = {
189496,
189765,
},
["Addie habla: cueva"] = {
189499,
},
["Machaque ogron"] = {
189500,
},
["Fuego ardiente"] = {
189518,
260294,
260305,
280932,
417252,
457552,
1304362,
},
["Las Hojas Gemelas del Impostor"] = {
189523,
189524,
189525,
189916,
201010,
201012,
},
["Cólera del Impostor"] = {
189527,
},
["Perdición del alma"] = {
189531,
},
["Fuego del alma"] = {
189536,
189944,
189945,
},
["Campo de semillas"] = {
189542,
},
["Banner Visual"] = {
189543,
},
["Erupción de almas"] = {
189545,
189546,
205101,
205102,
236158,
236160,
266187,
270617,
340683,
},
["Espíritu devorador"] = {
189551,
},
["Caparazón inestable"] = {
189552,
426351,
},
["Cuchilla vampírica"] = {
189557,
198894,
204947,
217134,
222165,
224008,
249226,
},
["Bolsa de comida para ardillas de Skoller"] = {
189561,
189656,
189837,
},
["Potenciar ensamblaje"] = {
189566,
},
["Tortura"] = {
189572,
353682,
356955,
},
["Invocar plataforma del Kirin Tor"] = {
189574,
},
["Construcción del astillero aliado"] = {
189575,
189576,
},
["Construcción del astillero de la Horda"] = {
189577,
189579,
},
["Invocar pilar del Kirin Tor"] = {
189578,
},
["Construcción del centro de la Horda en Tanaan"] = {
189580,
189581,
},
["Construcción del centro de la Alianza en Tanaan"] = {
189582,
189583,
},
["Invasión de la Alianza de Tanaan"] = {
189584,
189585,
},
["Invasión de la Horda de Tanaan"] = {
189586,
189587,
},
["Banda: introducción de Archimonde"] = {
189588,
189589,
189672,
},
["Banda: vídeo final de Archimonde"] = {
189590,
189591,
189790,
},
["Protocolo: pacificador"] = {
189592,
189593,
},
["Protocolo: destrucción"] = {
189594,
},
["Protocolo: control de masas"] = {
189595,
189596,
},
["Llamas de la forja"] = {
189601,
246645,
246646,
},
["Entrada -> Antecámara"] = {
189610,
},
["Colisión celestial"] = {
189613,
224632,
224638,
},
["BOT - Stat Test 2"] = {
189615,
},
["BUG - effect redorder bug"] = {
189619,
},
["Entrada -> Cámaras de Sangre"] = {
189620,
},
["Escena A del quemador de llama Ley"] = {
189621,
},
["Escena B del quemador de llama Ley"] = {
189622,
},
["Escena C del quemador de llama Ley"] = {
189623,
},
["Quemador de llama Ley"] = {
189624,
},
["Sanguino -> Nexo"] = {
189638,
},
["Abrazo del Impostor"] = {
189640,
},
["Entrada -> Nexo"] = {
189647,
},
["Echado a la arena"] = {
189648,
},
["Nexo -> Mannoroth"] = {
189652,
},
["Canalización de Khadgar"] = {
189654,
},
["Teletransporte a: Avanzada Illidari"] = {
189662,
},
["Bellota mágica"] = {
189664,
},
["Entrada -> Mannoroth"] = {
189665,
},
["Entrada -> Puerta Negra"] = {
189666,
},
["Llamas vrykuls"] = {
189667,
},
["Mannoroth -> Puerta Negra"] = {
189669,
},
["Celda de contención"] = {
189670,
324281,
345763,
345764,
345765,
345990,
348006,
348031,
348032,
},
["Aguardiente Torracuero"] = {
189671,
},
["Teletransporte a zona de entrada"] = {
189676,
},
["Boleadora de arpía"] = {
189689,
189700,
},
["A la tribu Cuerno del Cielo"] = {
189692,
},
["Bosque Torracuero: forzar reacción"] = {
189693,
},
["Catapulta de guerrero: iniciar"] = {
189695,
},
["Muro de zarza"] = {
189696,
},
["Carga llameante demoníaca"] = {
189698,
},
["Deflagración llameante"] = {
189699,
},
["Eructo estragado"] = {
189707,
197735,
323501,
323503,
},
["Punición espectral"] = {
189708,
189709,
},
["Descarga de tierra"] = {
189720,
257181,
270453,
275820,
288729,
302275,
321188,
378155,
382249,
385166,
385171,
385652,
395594,
451261,
452888,
1226991,
1241214,
1278990,
1297935,
},
["Tormenta espectral"] = {
189725,
189726,
},
["Tanque cazador de demonios"] = {
189728,
},
["Abandonar La llamada de Corona de Hielo"] = {
189732,
189733,
192442,
},
["Interacción"] = {
189734,
204510,
},
["Bendición del Árbol del Mundo"] = {
189744,
},
["Alivio natural"] = {
189749,
260386,
260387,
270581,
},
["Absorber tótems"] = {
189751,
},
["Armadura de los ancianos"] = {
189754,
},
["Infusión de la Naturaleza"] = {
189757,
222020,
242199,
397356,
},
["Esencia de Nordrassil"] = {
189760,
},
["Rugido de Ysera"] = {
189763,
},
["Semillas del Árbol del Mundo"] = {
189768,
},
["Sabiduría de los ancianos"] = {
189772,
},
["Cadenas de efecto vil potenciadas"] = {
189775,
189776,
189777,
189778,
},
["Agujero negro potenciado"] = {
189779,
189780,
},
["Singularidad potenciada"] = {
189781,
},
["Fragmento vil"] = {
189783,
},
["Akkelion Defeated Tracker [DO NOT TRANSLATE]"] = {
189784,
},
["Invocar draco al combate"] = {
189785,
},
["Esencia de la Naturaleza"] = {
189787,
189800,
},
["Omnus Defeated Tracker [DO NOT TRANSLATE]"] = {
189789,
},
["Rastro de llamas"] = {
189799,
227778,
393833,
393838,
},
["Catapultándose"] = {
189802,
},
["Bendición de Malorne"] = {
189803,
213178,
},
["Lanzamiento de vela"] = {
189805,
261179,
407201,
407202,
456746,
461836,
},
["Realimentación del Vacío"] = {
189806,
},
["Tú llevarte vela"] = {
189807,
},
["Hidden Mythic Copydamage [DO NOT TRANSLATE]"] = {
189808,
},
["Marca de Mal'Ganis"] = {
189812,
},
["Invasión"] = {
189818,
277614,
279483,
280771,
280774,
280793,
280801,
280802,
280807,
280823,
280826,
280831,
280832,
280838,
280839,
291261,
291262,
291629,
295055,
295057,
},
["Visión de la Legión"] = {
189822,
},
["Otorgar 1 punto de invasión"] = {
189824,
},
["Traba del nigromante"] = {
189829,
},
["Bombero"] = {
189830,
},
["Invocar murciélago vil estridente"] = {
189831,
201296,
},
["Llamada aullante"] = {
189835,
},
["Marcar desaparición de murciélago vil estridente"] = {
189836,
},
["Teletransporte al astillero"] = {
189838,
189842,
189843,
},
["Diálogo de Elothir"] = {
189839,
189840,
189841,
},
["Ritual de muerte"] = {
189844,
},
["Pesas drógbar: Flexiones de bíceps"] = {
189845,
225363,
235911,
},
["Aura de exclusión de selección de objetivos"] = {
189846,
},
["Aliado objetivo"] = {
189848,
},
["Pesas drógbar: Flexiones de bíceps andando"] = {
189850,
},
["Detención de demonios: finalizada"] = {
189851,
},
["Cubierto de flechas"] = {
189852,
190076,
},
["Mente tranquila"] = {
189857,
194850,
403521,
},
["Start Socrethar Ejection Convo [DO NOT TRANSLATE]"] = {
189861,
},
["Mochila de bombero de Ventura y Cía."] = {
189863,
},
["Acuabomba"] = {
189865,
257880,
374332,
374342,
378943,
378949,
},
["Beneficio recibido: imagen (Reunir a los salvajes)"] = {
189866,
},
["Colocar carne"] = {
189867,
},
["Carne comida"] = {
189868,
},
["Poder del Archidruida"] = {
189870,
213121,
392302,
},
["Construct Detonation [DO NOT TRANSLATE]"] = {
189871,
},
["Recuerdo del Árbol Madre"] = {
189877,
339064,
},
["Clear All Auras"] = {
189878,
},
["Yrel VO Delay"] = {
189879,
},
["Estrella del Vacío"] = {
189894,
1231909,
1231921,
1231925,
1232397,
1253759,
1253761,
1253763,
1254000,
},
["Fijación de estrella del Vacío"] = {
189895,
190806,
190807,
190808,
},
["Detonación del Vacío"] = {
189896,
1282899,
},
["Invocar a Deucus"] = {
189900,
},
["Invocar a Svena y escena"] = {
189901,
},
["Lanzamiento inverso de Embelesar"] = {
189905,
190239,
197215,
},
["Pesas drógbar"] = {
189910,
},
["Envenenado y vulnerable"] = {
189911,
},
["Llevar pesas"] = {
189912,
189915,
191382,
},
["Tajo de Crin de Noche"] = {
189913,
},
["Prisión de pesadilla"] = {
189914,
},
["Ritual de vinculación de almas"] = {
189919,
189927,
},
["Trituradora de rocas"] = {
189920,
189929,
189983,
189988,
189989,
},
["Toque druídico"] = {
189923,
189924,
195823,
195893,
195896,
195899,
203206,
},
["Amenaza aumentada"] = {
189926,
},
["Invocaciones de ritualista"] = {
189930,
},
["Mirada del Sufridor: evitada"] = {
189932,
},
["Mirada del Sufridor"] = {
189933,
189934,
},
["Mirada del Sufridor: marca de latido"] = {
189935,
},
["Lazo del Devoraalmas: cercenado"] = {
189936,
},
["Lazo del Devoraalmas"] = {
189937,
189938,
},
["Abrazo de Tejeoscuro"] = {
189939,
189942,
},
["Abrazo de Tejeoscuro: marca de latido"] = {
189940,
},
["Abrazo de Tejeoscuro: liberado"] = {
189941,
},
["Standing Beside Train [INTERNAL ONLY]"] = {
189954,
},
["Invocar arpía vengativa"] = {
189955,
},
["Impacto de llama vil"] = {
189956,
},
["Explosión de meteorito vil"] = {
189959,
189961,
},
["Pedido rápido: astillero"] = {
189962,
191353,
191358,
191359,
191360,
191361,
191362,
191363,
191364,
191365,
191366,
191367,
191368,
191373,
},
["Marcar objetivo de ritualista"] = {
189976,
},
["Descarga de la Pesadilla"] = {
189984,
200185,
204808,
206920,
212834,
222110,
225899,
247009,
425873,
},
["Invocar a Xavius"] = {
189993,
190934,
193120,
},
["Escena de invocación"] = {
189997,
207598,
207657,
437149,
},
["Acechador vil Illidari"] = {
189998,
},
["Celador de arboleda"] = {
189999,
},
["Create Shipment - Shipyard - Destroyer - Tutorial"] = {
190000,
190001,
},
["Remolino parasitante"] = {
190017,
},
["Persecución oscura"] = {
190018,
1267121,
1267122,
1267124,
},
["Dentellón"] = {
190020,
},
["Establecer salud a 1 con animación de muerte"] = {
190023,
},
["Invocar a zarpa de Luz"] = {
190035,
},
["Invocar a Murkidan"] = {
190036,
},
["Golpe de sangrevil"] = {
190043,
},
["Corrupción de sangrevil"] = {
190044,
190045,
},
["Cosmetic Trash Fel Beam [DO NOT TRANSLATE]"] = {
190046,
},
["Cosmetic Trash Void Beam [DO NOT TRANSLATE]"] = {
190047,
},
["Corrupción abisal"] = {
190049,
190341,
448057,
448064,
},
["Armas imbuidas de lava"] = {
190057,
190058,
},
["Disparado por Sylvanas"] = {
190059,
190061,
},
["Ira crédula"] = {
190060,
},
["Erupción de la Pesadilla"] = {
190063,
190066,
200686,
},
["Engendrar jefe elemental de fuego vil"] = {
190065,
},
["Energía vil rebosante"] = {
190068,
190070,
190071,
190077,
239754,
239755,
239761,
239762,
239788,
239789,
239791,
239792,
239793,
239794,
246655,
246663,
246676,
249968,
249969,
249970,
250910,
},
["Llamar a un ciclón de los Cuerno del Cielo"] = {
190069,
},
["Aojar"] = {
190074,
197905,
211470,
},
["Limpieza de Zephyrus"] = {
190075,
},
["Escena de cierre de Zephyrus"] = {
190079,
},
["Vínculo incompleto"] = {
190087,
190466,
326534,
326557,
326561,
326564,
},
["Invocar Portón de la Muerte"] = {
190089,
357781,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll - Boss 01"] = {
190093,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll - Boss 02"] = {
190095,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll - Boss 03"] = {
190096,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll - Boss 04"] = {
190097,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll - Boss 01"] = {
190098,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll - Boss 02"] = {
190099,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll - Boss 03"] = {
190100,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll - Boss 04"] = {
190101,
},
["6.2 Mythic Dungeon - Grimrail - Bonus Roll - Boss 01"] = {
190102,
},
["6.2 Mythic Dungeon - Grimrail - Bonus Roll - Boss 02"] = {
190103,
},
["6.2 Mythic Dungeon - Grimrail - Bonus Roll - Boss 03"] = {
190104,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll - Boss 01"] = {
190105,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll - Boss 02"] = {
190106,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll - Boss 03"] = {
190107,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll - Boss 04"] = {
190108,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll - Boss 01"] = {
190109,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll - Boss 02"] = {
190111,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll - Boss 03"] = {
190112,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll - Boss 04"] = {
190113,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll - Boss 01"] = {
190114,
},
["Arroyo Braden - Conversación de Thornton"] = {
190116,
},
["Allow Phase 2 Spells"] = {
190117,
},
["Allow Phase 3 Spells"] = {
190118,
},
["Ataque de guardia del Terror"] = {
190121,
},
["Flecha envenenada"] = {
190122,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll - Boss 02"] = {
190123,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll - Boss 03"] = {
190124,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll - Boss 04"] = {
190125,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll - Boss 05"] = {
190126,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll - Boss 01"] = {
190127,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll - Boss 02"] = {
190128,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll - Boss 03"] = {
190129,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll - Boss 04"] = {
190130,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll - Boss 01"] = {
190131,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll - Boss 02"] = {
190134,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll - Boss 03"] = {
190135,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll - Boss 04"] = {
190136,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll - Boss 05"] = {
190137,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll Prompt - Boss 01"] = {
190138,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll Prompt - Boss 02"] = {
190139,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll Prompt - Boss 03"] = {
190140,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll Prompt - Boss 04"] = {
190141,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll Prompt - Boss 01"] = {
190142,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll Prompt - Boss 02"] = {
190143,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll Prompt - Boss 03"] = {
190144,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll Prompt - Boss 04"] = {
190146,
},
["6.2 Mythic Dungeon - Grimrail - Bonus Roll Prompt - Boss 01"] = {
190147,
},
["6.2 Mythic Dungeon - Grimrail - Bonus Roll Prompt - Boss 02"] = {
190148,
},
["6.2 Mythic Dungeon - Grimrail - Bonus Roll Prompt - Boss 03"] = {
190149,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll Prompt - Boss 01"] = {
190150,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll Prompt - Boss 02"] = {
190151,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll Prompt - Boss 03"] = {
190152,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll Prompt - Boss 04"] = {
190153,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll Prompt - Boss 01"] = {
190154,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll Prompt - Boss 02"] = {
190155,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll Prompt - Boss 03"] = {
190156,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll Prompt - Boss 04"] = {
190157,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll Prompt - Boss 01"] = {
190158,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll Prompt - Boss 02"] = {
190159,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll Prompt - Boss 03"] = {
190160,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll Prompt - Boss 04"] = {
190162,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll Prompt - Boss 05"] = {
190163,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll Prompt - Boss 01"] = {
190164,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll Prompt - Boss 02"] = {
190165,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll Prompt - Boss 03"] = {
190166,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll Prompt - Boss 04"] = {
190167,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll Prompt - Boss 01"] = {
190168,
},
["Carga de seforio volátil"] = {
190169,
190174,
190175,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll Prompt - Boss 02"] = {
190170,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll Prompt - Boss 03"] = {
190171,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll Prompt - Boss 04"] = {
190172,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll Prompt - Boss 05"] = {
190173,
},
["Havi se transforma en Odyn"] = {
190176,
},
["Adquirir mapa del tesoro: Selva de Tanaan"] = {
190180,
},
["Savia mágica"] = {
190182,
},
["Invocar cofre de recompensa"] = {
190189,
195706,
},
["Llave inglesa pesada"] = {
190190,
},
["Escudo de repulsión gnómico"] = {
190192,
},
["Aliento de la Pesadilla"] = {
190193,
190197,
190206,
192754,
197049,
197056,
197503,
204667,
208291,
208292,
215821,
218824,
315440,
412888,
},
["Contraofensiva vil"] = {
190194,
},
["Canalizar tótem"] = {
190199,
},
["Atrapar sable"] = {
190200,
},
["Transformar: furia de cristal"] = {
190208,
},
["Aura de tótem de la Pesadilla"] = {
190209,
},
["Hacerse amigo de tortuga"] = {
190210,
},
["Aura de Zarpaluna corrupto"] = {
190211,
},
["Marcar jinete de grifos"] = {
190216,
190217,
190221,
190222,
},
["Protección de Fuego apocalíptico"] = {
190227,
},
["¡Solicitar bombardeo!"] = {
190228,
},
["Retirada vengativa"] = {
190229,
195327,
198793,
198795,
198813,
200899,
218205,
232709,
290291,
290292,
344866,
1227875,
1227882,
1227892,
},
["Alzar el vuelo"] = {
190236,
196617,
},
["Proyectiles explosivos"] = {
190240,
190242,
190243,
190249,
},
["6.2 Shipyard - Replace Destroyer Blueprint"] = {
190241,
},
["La hora de la verdad: Addie habla"] = {
190245,
},
["6.2 Shipyard - Replace Blast Furnace Blueprint"] = {
190247,
},
["Ataque en picado"] = {
190250,
190254,
196618,
196655,
268715,
268717,
272046,
272055,
324407,
324408,
347228,
1216463,
1216464,
1216683,
1216684,
1216685,
1216733,
1218081,
1218094,
1279233,
1294655,
},
["Corazón del dragón de tormenta"] = {
190276,
},
["Posarse"] = {
190279,
},
["Rescatar prole"] = {
190286,
},
["Invocar prole rescatada"] = {
190288,
192608,
},
["Periódico de prole rescatada"] = {
190290,
},
["Test carga"] = {
190293,
},
["Invocar acechador"] = {
190294,
223867,
272939,
},
["Barrido con salto"] = {
190297,
190298,
194881,
207876,
1251569,
},
["Saludo de la celadora"] = {
190299,
190318,
},
["Zum"] = {
190302,
190304,
},
["Zarpa de Luz"] = {
190303,
},
["Canalización de combate en fase mítica"] = {
190310,
},
["Shalis Cazasombras"] = {
190311,
},
["Ascensión abisal"] = {
190313,
190314,
190327,
},
["Disparo de quemadura de las Sombras"] = {
190315,
278027,
284051,
330062,
330063,
331254,
331416,
},
["Knockback [Do Not Translate]"] = {
190322,
},
["Arrancando"] = {
190324,
262751,
},
["Decir al jugador que me arranque el corazón"] = {
190328,
},
["Especial de Helbrim"] = {
190337,
},
["Portal a Tanaan"] = {
190343,
},
["Estandarte Argenta"] = {
190349,
},
["Flechas apestadas"] = {
190351,
190353,
190354,
190364,
208027,
208050,
208054,
208055,
289718,
289720,
289721,
289722,
304523,
},
["Cuerno de guerra Argenta"] = {
190359,
190360,
},
["Invocar a Jale"] = {
190369,
190370,
},
["Moler verbesina a granel"] = {
190381,
},
["Moler adelfilla a granel"] = {
190382,
},
["Moler atrapamoscas de Gorgrond a granel"] = {
190383,
},
["Moler estelaria a granel"] = {
190384,
},
["Moler saeta de Nagrand a granel"] = {
190385,
},
["Moler orquídea de Talador a granel"] = {
190386,
},
["Invocador -> Mannoroth"] = {
190393,
},
["Conducto oscuro"] = {
190394,
190395,
190396,
190397,
},
["Sombra enfocada"] = {
190398,
},
["Toque de la Legión"] = {
190400,
},
["Transformación de F4"] = {
190401,
},
["Lamentos de locura"] = {
190406,
190407,
},
["Chakram volando: derecha"] = {
190409,
},
["Guja giratoria"] = {
190410,
203482,
203639,
290066,
290067,
314491,
},
["Chakram volando: izquierda"] = {
190412,
},
["Regeneración de alma"] = {
190413,
},
["Conducto de alma"] = {
190418,
190423,
190424,
215941,
215942,
362298,
362428,
362436,
362437,
},
["Establecer salud a 1 y el estado a muerto del engendro"] = {
190425,
},
["Llegada de chakram: mano derecha"] = {
190431,
},
["Llegada de chakram: mano izquierda"] = {
190432,
},
["Neblina de ambrosía"] = {
190434,
},
["Lanzamiento de alimaña"] = {
190436,
},
["Activador de área"] = {
190437,
190438,
197825,
212757,
233540,
250444,
256048,
287902,
287903,
287904,
287905,
287906,
287907,
287908,
287909,
287910,
287911,
287912,
287913,
287953,
287954,
287955,
287956,
287957,
287958,
287959,
287960,
287961,
287962,
287963,
287964,
287965,
287966,
306441,
306442,
306937,
306938,
312089,
326959,
327954,
344233,
366492,
},
["Succionar reliquia"] = {
190442,
},
["Chakram protector"] = {
190443,
},
["Desatar maná"] = {
190450,
},
["Ignorar dolor"] = {
190456,
316778,
1277297,
},
["Guía de Brisaveloz"] = {
190457,
378905,
424571,
},
["La puerta trasera"] = {
190465,
},
["Disparo anunciado"] = {
190467,
324984,
352501,
352865,
1231995,
},
["Oculus"] = {
190476,
},
["Fragmento flotante"] = {
190483,
},
["Mugi"] = {
190491,
191226,
},
["Fulminación"] = {
190493,
193777,
260111,
},
["Work"] = {
190496,
},
["Caparazón de sanación"] = {
190503,
203924,
},
["Corrupción hirviente"] = {
190506,
190508,
190510,
190511,
190512,
190513,
190518,
190519,
190521,
190524,
190525,
190530,
190589,
190590,
223490,
224114,
224115,
224116,
316036,
316056,
316062,
},
["Potenciar lava con tótem de tempestad"] = {
190507,
},
["Supervivencia del más fuerte"] = {
190514,
190515,
203965,
264735,
281195,
400926,
},
["Invocar portal abisal"] = {
190517,
},
["Guardián de almas"] = {
190531,
317361,
317984,
318346,
318424,
321415,
324466,
324467,
324470,
327192,
330521,
335791,
335792,
339505,
339506,
343511,
343640,
343977,
343978,
344832,
346784,
350136,
350170,
},
["Poción de pústulas burbujeantes"] = {
190532,
},
["Invocar bebé"] = {
190545,
},
["Recolectar huevos"] = {
190547,
},
["Recolectar partes de múrloc"] = {
190548,
},
["Bilis"] = {
190551,
190552,
316258,
316259,
},
["Recolectando sacos de arañas"] = {
190554,
},
["Holograma del jugador"] = {
190556,
},
["Tarro de arañas"] = {
190559,
239943,
},
["Invocar al rey guerrero"] = {
190560,
},
["Invocar rey místico"] = {
190561,
},
["Invocar al rey jinete de dragones"] = {
190562,
},
["Invocar a la reina doncella escudera"] = {
190563,
},
["Desmoralizado"] = {
190570,
228466,
1217530,
1264094,
1264795,
},
["Pallas"] = {
190583,
},
["Zahorí Pozobueno"] = {
190584,
},
["Sacerdote solar Vayx"] = {
190585,
},
["Activación total de Magnar"] = {
190588,
},
["Redención de Ysera"] = {
190595,
},
["Invocar bestia de pesadilla"] = {
190597,
},
["Acechador vil consumido cosmético"] = {
190600,
},
["Extracto vil experimental"] = {
190603,
},
["Orbe de llamarada vil"] = {
190604,
190620,
239320,
239323,
239326,
},
["Construir torre petrolífera"] = {
190606,
},
["Purificando"] = {
190608,
211897,
211907,
211948,
216384,
225790,
251657,
271691,
272097,
285240,
288850,
294449,
296278,
296292,
296315,
300203,
306608,
307733,
307885,
308210,
319184,
361487,
406549,
427848,
444171,
1294872,
},
["Asalto a Mardum: Explosión del portal de la Legión"] = {
190610,
},
["Tela de araña imbuida de vileza"] = {
190611,
190612,
190613,
192573,
},
["Veneno vil corrosivo"] = {
190616,
},
["Brote corrupto"] = {
190617,
190624,
192562,
192702,
},
["Poder temporal"] = {
190623,
},
["Sanación de enlace de alma"] = {
190625,
},
["Creando un fardo"] = {
190626,
},
["Zahorí Chispagrande"] = {
190631,
},
["Quemasendas"] = {
190632,
199921,
231390,
261678,
441347,
441348,
441352,
441355,
441357,
444849,
},
["Enseñanzas de los sablerones: Quemasendas"] = {
190633,
},
["Confalón de los Rebanacabezas de Vol'jin"] = {
190634,
},
["Confalón de la Mano del Profeta"] = {
190639,
},
["Confalón de los Acechasablerones"] = {
190640,
},
["Confalón de la Orden de los Despiertos"] = {
190641,
},
["Armas mejoradas por la tormenta"] = {
190648,
},
["Armas mejoradas por el fuego"] = {
190649,
},
["Marca del Rey Exánime"] = {
190652,
191295,
},
["Atavío ceremonial de Karabor"] = {
190653,
190657,
},
["Equipo de batalla de bruto Lobo Gélido"] = {
190655,
190660,
},
["Lanzamiento de \"pesca\" drógbar"] = {
190671,
196121,
},
["Machaque de \"pesca\" drógbar"] = {
190672,
},
["Atiborrado de almas"] = {
190674,
254341,
254347,
},
["Lanzamiento de boca de \"pesca\" drógbar"] = {
190675,
196123,
},
["Escrito kaldorei"] = {
190677,
},
["Halcón de fuego llameante"] = {
190681,
},
["Cachorro salvaje"] = {
190682,
},
["Canalizar rey místico"] = {
190685,
},
["Invocar fuente de caos"] = {
190686,
190726,
},
["Jabinfierno erizado"] = {
190690,
},
["Vórtice de almas"] = {
190693,
204462,
204465,
204493,
204499,
206757,
206765,
206883,
206884,
206885,
208581,
295857,
},
["Colisión vil"] = {
190697,
190700,
190702,
200538,
200541,
200552,
200559,
251999,
252000,
},
["Fuente de caos"] = {
190698,
190703,
190706,
190721,
},
["Invocar controlador de dragones"] = {
190707,
},
["Pollo encantado"] = {
190710,
},
["Furia mejorada"] = {
190712,
},
["Invocar a tauren Tótem Sangriento"] = {
190716,
},
["Trineo inestable"] = {
190720,
},
["Invocar a Baine Pezuña de Sangre"] = {
190729,
326294,
326295,
},
["Invocar al caminaespíritus Cuerno de Ébano"] = {
190730,
191562,
},
["Mayla está cerca"] = {
190731,
191564,
},
["Maestría: Sabio"] = {
190740,
},
["Voluntad indomable"] = {
190751,
208380,
323775,
324650,
324928,
},
["Aceite para armas Trizavil"] = {
190755,
},
["Energizar runa de muerte"] = {
190759,
192559,
},
["Zeradar Spawn Visual"] = {
190760,
},
["Zeradar Focus"] = {
190761,
},
["Zeradar"] = {
190762,
},
["Onda de choque psiónica"] = {
190764,
},
["Pasiva de Murkidan"] = {
190766,
190767,
},
["Volando"] = {
190771,
235892,
251698,
251942,
309444,
309467,
315352,
315411,
355544,
356465,
434138,
434140,
434910,
455561,
455566,
455570,
455575,
455581,
455603,
455605,
455607,
1257584,
},
["Activar holograma"] = {
190773,
},
["Extraer bálsamo"] = {
190775,
},
["Contingencia de Socrethar"] = {
190776,
},
["Corcel divino"] = {
190784,
220509,
221883,
221885,
221886,
221887,
254471,
254472,
254473,
254474,
276111,
276112,
294133,
317911,
348489,
353094,
363608,
433693,
453804,
1253723,
1253874,
1253881,
1272854,
1289616,
1289617,
},
["Huevos viles con jamón"] = {
190788,
190829,
190834,
},
["Cancelar Desmayo"] = {
190790,
},
["Recolector de cadáveres"] = {
190805,
1264787,
1275454,
},
["Buscar presa"] = {
190809,
190810,
190811,
299843,
},
["Visión de runa"] = {
190814,
223037,
320438,
320440,
320441,
320442,
},
["Explosión carroñera"] = {
190816,
},
["Trampa abisal"] = {
190820,
435475,
440771,
441228,
441229,
},
["Oscuridad retorcida"] = {
190821,
},
["Traje de gnoll"] = {
190826,
},
["Trueno Furioso hinchable"] = {
190831,
},
["Traje de VanCleef exquisito"] = {
190837,
},
["Crédito del 3%"] = {
190839,
},
["Crédito del 2%"] = {
190840,
193190,
},
["Legado de los Brisaveloz"] = {
190852,
190854,
406425,
406449,
},
["Reunión con Wrathion"] = {
190864,
},
["Palabra de golpe crítico"] = {
190866,
190992,
191009,
},
["Palabra de celeridad"] = {
190867,
190993,
191010,
},
["Palabra de maestría"] = {
190868,
190994,
191011,
},
["Palabra de versatilidad"] = {
190869,
190995,
191012,
211546,
},
["Vínculo de golpe crítico"] = {
190870,
190996,
191013,
},
["Vínculo de celeridad"] = {
190871,
190997,
191014,
},
["Vínculo de maestría"] = {
190872,
190998,
191015,
},
["Vínculo de versatilidad"] = {
190873,
190999,
191016,
},
["Palabra de fuerza"] = {
190874,
191000,
191017,
},
["Palabra de agilidad"] = {
190875,
191001,
191018,
},
["Palabra de intelecto"] = {
190876,
191002,
191019,
},
["Vínculo de fuerza"] = {
190877,
191003,
191020,
207819,
207850,
},
["Vínculo de agilidad"] = {
190878,
191004,
191021,
},
["Vínculo de intelecto"] = {
190879,
191005,
191022,
},
["Transformación de Wrathion"] = {
190882,
372334,
373043,
373342,
373397,
373399,
373400,
},
["Invocar a lord Maxwell Neófitus"] = {
190886,
216037,
216261,
},
["Marca de la Zarpa"] = {
190888,
190892,
190909,
191006,
191023,
},
["Marca del ejército lejano"] = {
190889,
190893,
191007,
191024,
191380,
},
["Marca del sátiro oculto"] = {
190890,
190894,
191008,
191025,
191080,
191259,
},
["Cuerno de Helheim"] = {
190895,
190896,
190906,
190911,
190916,
190920,
},
["Disparo de pesadilla"] = {
190897,
},
["Hoja arrojadiza"] = {
190898,
191026,
191029,
},
["Invocar a Roblin Asta Férrea"] = {
190902,
190903,
},
["Bendición de Yotnar"] = {
190904,
190905,
},
["Crédito de la Prueba del Poder"] = {
190908,
},
["Ver a Lalla Hilargénteo teletransportarse"] = {
190912,
},
["Engendrar espíritu vrykul cosmético"] = {
190918,
},
["Orbes guardianes"] = {
190919,
190921,
190940,
190942,
},
["Poder desenfrenado"] = {
190922,
190923,
386735,
},
["Aura sombría roja"] = {
190924,
},
["Invocar mascota araña"] = {
190926,
},
["Muerte de defensor titánico"] = {
190930,
},
["Sujetar cabeza de Yotnar"] = {
190939,
},
["Tirar cabeza de Yotnar"] = {
190941,
},
["Rastreador de escena"] = {
190944,
190964,
},
["Invocar al Rey dios"] = {
190947,
},
["Portal del Rey dios"] = {
190948,
},
["Favor del carroñero"] = {
190949,
190954,
},
["Favor del buscagemas"] = {
190950,
190955,
},
["Favor del cosechador"] = {
190951,
190956,
},
["Favor del carnicero"] = {
190952,
190957,
},
["Teletransporte a cueva pequeña desde cueva de prueba"] = {
190967,
190983,
196790,
},
["Brebaje misterioso"] = {
190968,
},
["Brebaje misterioso eliminado"] = {
190969,
},
["Herboristería veloz"] = {
190970,
255034,
},
["Minería veloz"] = {
190971,
255037,
},
["Guadaña de Almas"] = {
190972,
190975,
205350,
},
["Desuello veloz"] = {
190973,
255038,
},
["Reconocimiento veloz"] = {
190974,
255039,
},
["Jabalí vil Colmimuerte"] = {
190977,
},
["Actualizar fases"] = {
190978,
284644,
291217,
294488,
295441,
295442,
296611,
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
["Saludo drógbar"] = {
190980,
},
["Herboristería de Legion"] = {
190988,
265832,
},
["Minería de Legion"] = {
190989,
265850,
},
["Desuello de Legion"] = {
190990,
265868,
},
["Topografía de Legion"] = {
190991,
},
["Activar Halloween"] = {
191036,
},
["Activar Festival de Invierno"] = {
191040,
},
["Desactivar fiestas"] = {
191041,
},
["Flecha de viento"] = {
191043,
},
["Controlador de poder lunar"] = {
191046,
},
["Llamada del cazador"] = {
191048,
191070,
191323,
210642,
301722,
},
["Nadar deprisa"] = {
191049,
},
["Estatua durmiente"] = {
191054,
191821,
},
["Llamada del cazador periódica"] = {
191060,
},
["Tromba de flechas de viento"] = {
191061,
},
["Tamborilero tauren"] = {
191069,
},
["Caldera encantada"] = {
191071,
191074,
},
["Antorcha encantada"] = {
191072,
191075,
},
["Pluma encantada"] = {
191073,
191076,
},
["Traumatizador Ley"] = {
191077,
222924,
},
["Blandón de luz Ley"] = {
191078,
223297,
},
["Presentar armas"] = {
191084,
191090,
},
["BOT: drenaje de 10 minutos"] = {
191085,
191482,
},
["Goteando"] = {
191087,
},
["Desterrar a Infralar"] = {
191088,
},
["¡Hora de divertirse!"] = {
191093,
191094,
361790,
},
["Aluvión de lanzamientos"] = {
191102,
},
["Eco de los titanes"] = {
191103,
},
["Tirana Velhari del Festival de Invierno"] = {
191105,
},
["Eco de Helheim"] = {
191106,
},
["El atracador alegre"] = {
191107,
},
["Eco de la tormenta"] = {
191108,
},
["Invocar a Navarrogg"] = {
191109,
191110,
192536,
192537,
206897,
206898,
233558,
233559,
},
["Tormenta turbulenta"] = {
191127,
191149,
191160,
191162,
210845,
},
["Déspota ancestral del Festival de Invierno"] = {
191128,
},
["Presagista ancestral del Festival de Invierno"] = {
191129,
},
["Soberano ancestral del Festival de Invierno"] = {
191130,
},
["Manada de lobos al ataque: provocación de alimaña 01"] = {
191133,
},
["Bola de nieve violenta"] = {
191135,
},
["Conversación en recinto de los espíritus"] = {
191142,
195622,
},
["Invisibilidad mágica genérica"] = {
191143,
},
["Rescatar a niños"] = {
191145,
},
["Manada de lobos al ataque: provocación de alimaña 02"] = {
191147,
},
["Invocar a Mayla Monte Alto"] = {
191148,
206461,
207991,
},
["Ofrenda de sacrificio"] = {
191151,
},
["Espíritu de Morashu"] = {
191152,
},
["Control de escolta de Cuerno de Ébano"] = {
191155,
191156,
},
["Drenar luz de orbe"] = {
191159,
191166,
191169,
191171,
},
["Invocar orbe vil"] = {
191161,
},
["Dispersión de alimañas"] = {
191163,
196973,
},
["Esfera de nieve"] = {
191165,
219626,
219643,
219644,
219645,
},
["Limpieza de escolta de Cuerno de Ébano"] = {
191172,
},
["Pesas drógbar: Prensa por encima de la cabeza"] = {
191173,
235912,
},
["Invisibilidad vil"] = {
191174,
191175,
},
["Acribillador endotérmico"] = {
191176,
},
["Reglas del torneo activas"] = {
191180,
},
["Explosión de nieve"] = {
191181,
},
["Propagación vil: Descenso del canal de telarañas del techo"] = {
191183,
},
["Nova de tormenta"] = {
191186,
191187,
382434,
382449,
385120,
390463,
390464,
390465,
},
["Núcleo llameante"] = {
191192,
191193,
},
["Traje de Alamuerte exquisito"] = {
191194,
},
["Traje de gárgola"] = {
191204,
191210,
},
["Traje de nerubiano"] = {
191205,
191211,
},
["Traje de esperpento"] = {
191206,
191208,
},
["Barrido llameante"] = {
191207,
233048,
252005,
288368,
},
["Zumo de manzana con burbujas"] = {
191212,
},
["Bola de nieve amarilla"] = {
191214,
},
["Ilusión: Yugo del invierno"] = {
191215,
217452,
},
["Arrancando el corazón"] = {
191217,
},
["Limpieza de escolta del jefe"] = {
191218,
},
["\"Munchkin feliz\""] = {
191219,
},
["Introducción a la herrería de piedra Ley"] = {
191237,
},
["Cosmetic - Emote - Eat Cookie"] = {
191242,
},
["Herrería de piedra Ley para principiantes"] = {
191243,
},
["Velocidad de las Val'kyr"] = {
191245,
},
["Destierro de Alamuerte"] = {
191254,
194994,
},
["Crear envío - Astillero - Destructor - Tutorial 2"] = {
191256,
191372,
},
["Limpiar botones de acción de Valgrin"] = {
191257,
},
["Engendro de diablillo de la Pesadilla"] = {
191262,
},
["Cosmetic - Bomb in Disguise"] = {
191277,
},
["Cosmetic - Dynamite Robot"] = {
191280,
},
["Hierro nitroso"] = {
191282,
},
["Cuerno del valor"] = {
191284,
228012,
228871,
228874,
},
["Regalo extraño"] = {
191285,
191291,
191298,
191299,
},
["Mortero llameante"] = {
191289,
191290,
},
["Activar luchadores festivos"] = {
191300,
},
["Activar luces de Halloween"] = {
191301,
},
["Activar huéspedes espectrales"] = {
191302,
},
["Activar brebaje de bruja"] = {
191303,
},
["Activar reptadores espeluznantes"] = {
191304,
},
["Paquete festivo Luces para todos"] = {
191305,
},
["Árboles y regalos"] = {
191306,
},
["Trineo y combatientes de nieve"] = {
191307,
},
["Guardas y Criswold"] = {
191308,
},
["Muérdago y calcetines de chimenea"] = {
191309,
},
["Esbirro de Gruñoncio"] = {
191314,
},
["Cuerno de Valhallas"] = {
191318,
191322,
191327,
},
["Receta: coraza de piedra Ley"] = {
191324,
},
["Aliento de corrupción"] = {
191325,
191326,
199329,
199332,
337741,
339393,
339397,
339398,
},
["Receta: guanteletes de piedra Ley"] = {
191330,
},
["Receta: placas de piedra Ley para pezuñas"] = {
191331,
},
["Maestría: Compañero de caza"] = {
191334,
},
["Compañero de caza"] = {
191335,
191336,
201096,
376280,
},
["Lista de recetas: herrería de piedras Ley avanzada"] = {
191338,
},
["Matanza rápida"] = {
191339,
191342,
},
["Spirit Bomb Effect"] = {
191340,
},
["Explosión de energía Arcana"] = {
191343,
},
["Crédito de la cámara"] = {
191346,
},
["Receta: guardabrazos de piedra Ley"] = {
191348,
},
["Cólera de cristal"] = {
191350,
},
["Estado de vuelo de Señor del Terror"] = {
191351,
},
["Receta: grebas de piedra Ley"] = {
191354,
},
["Lamer heridas"] = {
191379,
235060,
},
["Fragmentos perforadores"] = {
191395,
191396,
191417,
191418,
191422,
226291,
226296,
226303,
226304,
226305,
259959,
259960,
370764,
370765,
},
["Astucia de las bestias"] = {
191397,
},
["Reproducir escena: Discurso del funeral de Gryan Tirion"] = {
191398,
191399,
},
["Disparo chasqueante"] = {
191401,
},
["Estruendo vil"] = {
191403,
},
["Comprobación de Lanzar pelota"] = {
191404,
},
["Edicto real"] = {
191405,
191467,
},
["Ferocidad de las bestias"] = {
191413,
},
["Tenacidad de las bestias"] = {
191414,
},
["Antes la muerte que perder la vida"] = {
191415,
},
["Haz de tormento"] = {
191416,
431333,
},
["Espiral mortífera"] = {
191419,
334949,
},
["Chisporroteo vil"] = {
191423,
},
["Osezno Bocafresno"] = {
191425,
},
["Invocar a Svena"] = {
191431,
},
["Toque podrido"] = {
191442,
390275,
390276,
},
["Clones de limpieza"] = {
191445,
},
["¡Bang, bang, bang!"] = {
191447,
191448,
191468,
},
["Detén el bombardeo: Fuego de devastador de la Legión"] = {
191454,
},
["Herrería de piedras Ley de los Cuerno Férreo"] = {
191462,
},
["Engendrar bailarina de hojas"] = {
191463,
},
["Runa vantus: Ursoc"] = {
191464,
192808,
192860,
192891,
208843,
},
["Vista aérea"] = {
191465,
},
["Refuerzos Illidari"] = {
191466,
236780,
237196,
238015,
},
["Catapultarse a Dalaran"] = {
191473,
191474,
},
["Catapulta de guerrero: impacto visual"] = {
191477,
},
["Liberando al señor de la batalla Gaardoun"] = {
191481,
},
["Portador de la peste"] = {
191485,
},
["La cruzada más oscura"] = {
191488,
},
["Plaga al impío"] = {
191492,
191494,
265147,
269357,
},
["Llamar a la tormenta"] = {
191493,
224839,
224842,
224846,
224847,
224848,
224856,
224857,
224858,
224859,
246243,
260897,
276118,
277630,
381305,
},
["El suelo tiembla"] = {
191499,
},
["Imbuido de lava"] = {
191504,
417958,
},
["Elementalista"] = {
191512,
1260667,
},
["Cosmetic - Emote - Eat Snowball"] = {
191518,
},
["Seguidor: Alto señor Darion Mograine"] = {
191521,
},
["Maestría: Compañeros unidos"] = {
191528,
191529,
},
["Desactivar cuerpo a cuerpo"] = {
191541,
191585,
230045,
296344,
301621,
},
["Helheim"] = {
191542,
191543,
191558,
191559,
191560,
191806,
191835,
191849,
194496,
196024,
196025,
201147,
203081,
203154,
},
["As de Dominio"] = {
191545,
},
["Fertilizante del terror"] = {
191546,
},
["Dos de Dominio"] = {
191548,
},
["Tres de Dominio"] = {
191549,
},
["Cuatro de Dominio"] = {
191550,
},
["Cinco de Dominio"] = {
191551,
},
["Seis de Dominio"] = {
191552,
},
["Siete de Dominio"] = {
191553,
},
["Ocho de Dominio"] = {
191554,
},
["Baraja de Dominio"] = {
191563,
191654,
},
["Durabilidad mortal"] = {
191565,
},
["Detén el bombardeo: Estado de Escarcha de devastador"] = {
191568,
},
["Protección de los elementos"] = {
191569,
},
["Sanación chamanística"] = {
191580,
191582,
191591,
},
["Engendrar Saris malvado"] = {
191583,
},
["Robustez profana"] = {
191584,
389682,
},
["Peste virulenta"] = {
191587,
263691,
441277,
},
["Tatuajes rúnicos"] = {
191592,
191593,
191594,
224466,
224467,
224468,
239106,
239107,
},
["Pesadilla atrapada"] = {
191596,
},
["Armonización terránea"] = {
191598,
},
["Destruir raíces"] = {
191601,
},
["As de Fuego Infernal"] = {
191603,
},
["Dos de Fuego Infernal"] = {
191604,
},
["Tres de Fuego Infernal"] = {
191605,
},
["Cuatro de Fuego Infernal"] = {
191606,
},
["Cinco de Fuego Infernal"] = {
191607,
},
["Seis de Fuego Infernal"] = {
191608,
},
["Siete de Fuego Infernal"] = {
191609,
},
["Ocho de Fuego Infernal"] = {
191610,
},
["Baraja de Fuego Infernal"] = {
191611,
191655,
},
["Jarrazo"] = {
191614,
434773,
},
["As de Promesas"] = {
191615,
},
["Dos de Promesas"] = {
191616,
},
["Tres de Promesas"] = {
191617,
},
["Cuatro de Promesas"] = {
191618,
},
["Cinco de Promesas"] = {
191619,
},
["Seis de Promesas"] = {
191620,
},
["Siete de Promesas"] = {
191621,
},
["Ocho de Promesas"] = {
191622,
},
["Baraja de Promesas"] = {
191623,
191656,
},
["As de Inmortalidad"] = {
191624,
},
["Dos de Inmortalidad"] = {
191625,
},
["Tres de Inmortalidad"] = {
191626,
},
["Cuatro de Inmortalidad"] = {
191627,
},
["Cinco de Inmortalidad"] = {
191628,
},
["Seis de Inmortalidad"] = {
191629,
},
["Siete de Inmortalidad"] = {
191630,
},
["Ocho de Inmortalidad"] = {
191631,
},
["Baraja de Inmortalidad"] = {
191632,
191657,
},
["Aterracielos volador"] = {
191633,
},
["Guardia de la Tormenta"] = {
191634,
205495,
214864,
320137,
350247,
383009,
392714,
392763,
},
["Portal al inframundo"] = {
191636,
191637,
},
["Abrecaminos de Draenor"] = {
191645,
329284,
},
["Aprender Abrecaminos de Draenor"] = {
191646,
},
["Inicio de los cazadores de demonios"] = {
191649,
193284,
223536,
},
["Invocar a Adaira Forjagenio"] = {
191658,
},
["Naipe de la Luna Negra de la Legión"] = {
191659,
192859,
192890,
},
["Aura de barajar"] = {
191661,
},
["Conoce a los Illidari: Invocar acechador Lengua de Ceniza"] = {
191662,
},
["Bombardeo de devastador"] = {
191667,
243699,
243700,
245035,
245036,
246223,
246231,
250915,
250916,
251186,
251205,
1238442,
},
["Conoce a los Illidari: Invocar clamamares Cicatriz Espiral"] = {
191668,
},
["Evento del guantelete: Bombardeo de devastador a jugador"] = {
191669,
},
["Conoce a los Illidari: Invocar destructora shivarra"] = {
191671,
},
["Hedor"] = {
191672,
191673,
},
["Receta: guardarrenes de piedra Ley"] = {
191674,
},
["Aura de huevo de arpía en eclosión"] = {
191679,
},
["Pisotear huevo de arpía en eclosión"] = {
191681,
},
["Erupción virulenta"] = {
191685,
},
["Lanzar anillo de piedra"] = {
191689,
},
["Receta: botas de piedra Ley"] = {
191690,
},
["Llama de vela morada"] = {
191695,
197784,
},
["Piedralumen: Abandonar"] = {
191699,
205642,
},
["Lista de recetas: herrería de piedras Ley para grandes maestros"] = {
191704,
},
["Montar en canoa"] = {
191714,
},
["Furia de las tormentas"] = {
191717,
},
["Atracción gravitacional"] = {
191719,
191721,
205984,
214167,
214335,
1263403,
1263449,
1278245,
},
["Hambruna"] = {
191727,
327092,
1301385,
1301386,
1301387,
1301388,
1330111,
},
["Guerra"] = {
191728,
327096,
},
["Pestilencia"] = {
191729,
233614,
233631,
277234,
316278,
316279,
327093,
333413,
344716,
},
["Ejércitos de los malditos"] = {
191731,
},
["Centelleo"] = {
191738,
212653,
227423,
228521,
228524,
236645,
370821,
1294067,
},
["Fatalidad doble"] = {
191741,
},
["Plaga de mundos"] = {
191747,
191748,
},
["Necrobomba"] = {
191758,
},
["El Arrastrapiés"] = {
191760,
},
["Marcar explorador"] = {
191763,
324529,
},
["A sotavento"] = {
191769,
191770,
390865,
},
["A barlovento"] = {
191771,
191772,
},
["Rebuscar"] = {
191778,
228929,
233827,
233828,
473996,
473997,
},
["Vethir Convo"] = {
191780,
},
["Invocar a Arator"] = {
191782,
1232071,
1232073,
},
["Guardián herido"] = {
191788,
},
["Ídolos de peste"] = {
191795,
191810,
},
["Espíritus viles"] = {
191800,
191892,
201173,
207971,
234152,
240327,
240329,
240340,
},
["Elegido de Azsuna"] = {
191808,
},
["Elegido de Val'sharah"] = {
191809,
},
["Elegido de Tormenheim"] = {
191812,
},
["Elegido de Monte Alto"] = {
191813,
},
["Activar tribuna de lluvia"] = {
191815,
},
["Activar tribuna de relámpagos"] = {
191816,
},
["Estado de hambre de Silgryn"] = {
191817,
},
["Puente explosivo"] = {
191819,
},
["Fantasma durmiente"] = {
191820,
},
["Explosión furiosa"] = {
191823,
202765,
216833,
},
["Cráneo de marimandón"] = {
191824,
201095,
},
["Estado de hambre de Thalyssra"] = {
191825,
},
["Ataque relámpago de piedra"] = {
191826,
191834,
191836,
191852,
191854,
},
["Destruyendo propagador vil"] = {
191827,
207501,
},
["¡Más espíritu!"] = {
191830,
},
["Comprobar si hay tanque"] = {
191842,
},
["Flor conmemorativa"] = {
191846,
},
["Llamas furiosas"] = {
191853,
202919,
394044,
394045,
394073,
},
["Herida tóxica"] = {
191855,
},
["Poder de la vorágine"] = {
191861,
191877,
},
["Sin cráneo"] = {
191872,
},
["Invocar a Rosalyn"] = {
191874,
},
["Rosalyn está cerca"] = {
191875,
},
["Detención de demonios: debilitar demonio 02"] = {
191879,
},
["Detención de demonios: debilitar demonio 01"] = {
191880,
},
["Pentagolpe"] = {
191883,
191884,
191885,
},
["Tormenta de espadas"] = {
191893,
238075,
241954,
241955,
241956,
261581,
261583,
385512,
388903,
439601,
},
["Racha de niebla"] = {
191894,
328748,
343819,
347647,
},
["Caparazón dentado"] = {
191904,
311121,
456124,
},
["Detención"] = {
191905,
191925,
205596,
},
["Pico de Ronos"] = {
191910,
},
["Rotando"] = {
191917,
},
["Caña de caramelo"] = {
191920,
},
["Caballero de la Muerte - Formación de la orden"] = {
191921,
218548,
},
["Transformar: taladora de tierra"] = {
191923,
},
["Potenciación mística: Sagrado"] = {
191924,
192133,
192152,
},
["Efecto rúnico"] = {
191926,
},
["Saludo de Amal'thazad"] = {
191936,
191984,
},
["Domesticar a Arru"] = {
191937,
},
["Saludo de lady Alistra"] = {
191939,
191986,
},
["Saludo de lord Thorval"] = {
191940,
191985,
},
["Golpes oscuros"] = {
191941,
204151,
215658,
215659,
363073,
457166,
457168,
},
["Técnica de minería: Depósito de piedra Ley"] = {
191943,
191947,
191950,
},
["Técnica de minería: Veta de piedra Ley"] = {
191944,
191951,
191952,
},
["Técnica de minería: Piedra Ley viviente"] = {
191945,
191953,
191954,
},
["Explosión hedionda"] = {
191955,
191974,
194242,
201714,
214720,
214721,
215589,
215590,
215591,
215592,
215593,
342182,
342184,
342185,
342186,
},
["Técnica de minería: Depósito de pizarra vil"] = {
191956,
191957,
191958,
},
["Técnica de minería: Veta de pizarra vil"] = {
191959,
191961,
191963,
},
["Lanza con púas"] = {
191960,
191972,
191980,
192024,
194673,
194674,
198927,
201238,
215400,
265376,
},
["Fragmento de asedio"] = {
191962,
},
["Técnica de minería: Pizarra vil viviente"] = {
191964,
191965,
191966,
},
["Gruñoncito"] = {
191967,
},
["Técnica de minería: Azufre infernal"] = {
191968,
191969,
191971,
},
["Arco voltaico"] = {
191976,
191978,
218531,
},
["Falsa muerte e invocación del guerrero"] = {
191979,
205720,
},
["Explosión congelante"] = {
191982,
191988,
191990,
285173,
285177,
285179,
285181,
285184,
336046,
336047,
336148,
336149,
336282,
336313,
352378,
352379,
352380,
352381,
356249,
},
["Salto a teletransporte de guerrero"] = {
191983,
193446,
},
["Devolviendo espíritu"] = {
191993,
191996,
},
["Energías oscuras"] = {
191999,
204153,
204154,
},
["Potenciación mística: Trueno"] = {
192008,
192132,
192150,
},
["La hora de los aficionados: invisibilidad de cazador"] = {
192009,
},
["Invocar engendro de hidra"] = {
192010,
},
["Apostar seguidor: Lord Maxwell Neófitus"] = {
192011,
},
["Apostar seguidor: Vindicador Boros"] = {
192012,
},
["Apostar seguidora: Aponi Crin Brillante"] = {
192013,
},
["Farol de oscuridad"] = {
192015,
192019,
195460,
199825,
228619,
228621,
},
["Embozo de concentración"] = {
192016,
},
["Lanza de Luz"] = {
192017,
198058,
198059,
198060,
198072,
198284,
198285,
198396,
200988,
202054,
202055,
202058,
214203,
221872,
227697,
227712,
227785,
228870,
233270,
406977,
406978,
406979,
406980,
423111,
423113,
423115,
423116,
441717,
},
["Comprobación del combate de Ysera"] = {
192025,
192026,
},
["Almas arremolinadas"] = {
192032,
241118,
241645,
242898,
},
["Apostar seguidora: lady Liadrin"] = {
192036,
},
["Expulsar Luz"] = {
192044,
192048,
192067,
192070,
192095,
192102,
214198,
214200,
228028,
228029,
228030,
},
["Engendrar Garfasombría"] = {
192045,
},
["Aura ritual"] = {
192051,
231328,
231333,
},
["Lamentos de desesperación"] = {
192061,
},
["Efecto hueso"] = {
192062,
},
["Raudo como el viento"] = {
192066,
195599,
195605,
197166,
362510,
},
["Invocar efecto hueso"] = {
192069,
},
["Tótem de Carga de viento"] = {
192077,
192078,
243002,
243003,
},
["Pelaje férreo"] = {
192081,
201629,
231070,
292601,
389157,
426512,
},
["Saltar al Bastión Celestial"] = {
192084,
192085,
216016,
},
["Estrangulación de bestia de pesadilla"] = {
192086,
},
["Asalto abrasador"] = {
192087,
268429,
},
["Espíritu grácil"] = {
192088,
},
["Trituradora inactiva"] = {
192093,
},
["Elemental inestable"] = {
192101,
},
["Recuperar guja"] = {
192105,
192107,
},
["Destrozar ritual"] = {
192110,
197731,
},
["Grito devastador"] = {
192115,
192116,
235969,
236515,
236772,
238418,
255776,
},
["Cebo potente"] = {
192117,
},
["¡Arriba!"] = {
192118,
283327,
301912,
369954,
370397,
},
["Comer raciones"] = {
192119,
},
["Bendición del sable de la noche"] = {
192122,
},
["Bendición del oso"] = {
192127,
},
["Rastreador de potenciación mística"] = {
192130,
},
["Vuelta al Templo Oscuro: Completar misión"] = {
192140,
},
["Vuelta al Templo Oscuro: Teletransporte"] = {
192141,
},
["Seguidor: Nazgrel"] = {
192144,
},
["Revelación de Balnazzar"] = {
192145,
192146,
},
["Seguidora: Lynore Golpevento"] = {
192151,
},
["ABRIR POR FAVOR"] = {
192154,
193272,
},
["Cancelar invocación de piedra rúnica"] = {
192159,
192160,
192161,
},
["Hiladora espectral"] = {
192162,
},
["Saco de arañas"] = {
192164,
192165,
},
["Saco de arañas espectrales"] = {
192166,
192167,
},
["Conversación con Havi"] = {
192170,
},
["Descuartizando"] = {
192171,
1234313,
1234317,
},
["Removiendo"] = {
192172,
192175,
251713,
256523,
257808,
259900,
311655,
412711,
425836,
},
["Tormenta sañosa"] = {
192173,
},
["Remover estofado"] = {
192176,
},
["Ciclón triturador"] = {
192177,
192179,
192180,
192181,
192182,
192183,
192184,
},
["Teletransporte de Navarrogg"] = {
192186,
246961,
},
["Cerebro de IA - Necesidad de IA - Eliminar necesidad (Desactivar puntos)"] = {
192187,
},
["Liberar a Altruis: Maestro"] = {
192192,
},
["Fragmento de voluntad"] = {
192197,
192207,
},
["Verificar contenidos"] = {
192199,
},
["Teletransporte a: Monte Alto"] = {
192201,
},
["Alma desdichada"] = {
192209,
192212,
},
["Aura de prevención de clon personal"] = {
192210,
192213,
239981,
239982,
},
["Invocar fragmento"] = {
192211,
192487,
192490,
},
["Mantener invocación de fragmento"] = {
192216,
192488,
192491,
},
["Sin guardias"] = {
192221,
223202,
},
["Tótem de Magma líquido"] = {
192222,
192223,
192226,
},
["Moneda de muchas caras"] = {
192225,
},
["Guardias de cloaca"] = {
192229,
223203,
},
["Poción de protección vil"] = {
192233,
},
["Fusión elemental"] = {
192235,
},
["Receta: barra de acero demoníaco"] = {
192236,
},
["Receta: guardabrazos de acero demoníaco"] = {
192239,
},
["Activar JcJ"] = {
192243,
},
["Desactivar JcJ"] = {
192244,
},
["Tormenta aplastante"] = {
192246,
210797,
372524,
372526,
},
["Furia encadenada"] = {
192247,
},
["Evento A 1 de clon personal"] = {
192248,
},
["Destruyendo cosechador"] = {
192252,
201623,
231491,
},
["Sus números son legión: Cosechador de almas destruido 02 - Misil"] = {
192256,
},
["Sus números son legión: Trozo de alma, variante demoníaca"] = {
192258,
},
["Enterrarse de prueba"] = {
192259,
192301,
},
["Marca de acechador"] = {
192260,
193548,
193564,
195696,
},
["Convocando"] = {
192262,
229270,
233844,
243486,
},
["Illidari moribundo"] = {
192264,
},
["Convocatoria del maestro"] = {
192265,
},
["Avanzada Recodo del Río"] = {
192268,
197459,
202106,
},
["Robo"] = {
192272,
210216,
210217,
323622,
323691,
323698,
1216621,
},
["Coleccionar partes de tortuga"] = {
192273,
},
["Conoce a los Illidari: Lengua de Ceniza - Misión completada"] = {
192275,
},
["Recoger muestras de sangre"] = {
192276,
},
["Finalizar prueba de Enterrarse"] = {
192277,
},
["Invocar a Koltira"] = {
192285,
192286,
192290,
},
["Festín de ojos"] = {
192287,
192333,
},
["Invocar seguidor caballero de la Muerte"] = {
192292,
},
["Teletransporte a: Sala de los Retratos"] = {
192293,
},
["Explosión estructural en todos los conejos"] = {
192296,
},
["Mantener invocación de Ashildir"] = {
192299,
192471,
},
["Desaparición de Ashildir"] = {
192308,
},
["Hojas tóxicas"] = {
192310,
269298,
269302,
1307348,
},
["Entregar muestras"] = {
192313,
192314,
},
["Desvanecerse en las sombras"] = {
192323,
},
["Hojas equilibradas"] = {
192326,
201470,
},
["Seguidor: Nazgrim"] = {
192332,
},
["Extraer toxinas"] = {
192334,
},
["Seguidor: Thassarian"] = {
192341,
},
["Atraer a Alarrabia: Alarrabia muere"] = {
192343,
},
["Caminante de las Sombras"] = {
192345,
},
["Maestro asesino"] = {
192349,
255989,
256735,
470676,
},
["Sus números son legión: Cosechador de almas - Succión de alma"] = {
192352,
},
["Invocar a Evan O'Shivers"] = {
192356,
},
["Semilla corrupta"] = {
192361,
192371,
192383,
430046,
430047,
430048,
430050,
430426,
430430,
430431,
432845,
},
["Aproximación a la Mesa"] = {
192363,
213725,
},
["Teletransporte de llegada de Navarrogg"] = {
192369,
},
["Arrastrar objeto"] = {
192374,
},
["Marca de explosión"] = {
192375,
222056,
},
["Cuchillos venenosos"] = {
192376,
192380,
},
["Barra de experiencia de Addie"] = {
192381,
195742,
197877,
},
["Ímpetu asesino"] = {
192384,
242164,
},
["Seguidor obtenido"] = {
192385,
192386,
},
["Maldición de las profundidades"] = {
192388,
217146,
220565,
220570,
440622,
470588,
},
["Dominancia de Helya"] = {
192395,
},
["Transformación a oficial de Addie"] = {
192397,
},
["Enlace demoníaco"] = {
192399,
},
["Recoger muestras de añublo"] = {
192408,
},
["Pilla-pilla"] = {
192409,
192411,
},
["Has perdido"] = {
192413,
},
["Presteza de las Sombras"] = {
192422,
},
["Oleada de toxinas"] = {
192424,
192425,
},
["Pillar a jugador"] = {
192430,
},
["Desaparición de llave de Caronte"] = {
192435,
},
["Invocar a contendiente belicista"] = {
192443,
192466,
},
["Daga contaminada"] = {
192445,
192469,
},
["Teletransporte a: Val'sharah"] = {
192446,
},
["Perseverancia lúgubre"] = {
192447,
},
["Escudo de carne"] = {
192453,
319289,
319290,
319357,
323190,
323249,
338435,
338438,
341977,
341983,
356240,
},
["Quitando hoja contaminada"] = {
192456,
},
["Desgarrador de venas"] = {
192457,
},
["Coagulopatía"] = {
192460,
391477,
391481,
},
["Putrefacción voraz"] = {
192464,
},
["Teletransporte a: El Abrasacielos"] = {
192465,
},
["Escolta de guerrero bravo Oro"] = {
192467,
192727,
205051,
},
["Huida de Dargrul"] = {
192468,
},
["Traje de espantapájaros diminuto"] = {
192472,
},
["Costillar podrido"] = {
192475,
},
["Teletransporte a: la flota de la Dama Oscura"] = {
192477,
},
["Preparación para el ritual"] = {
192482,
},
["Transición vil"] = {
192484,
},
["Recolectar extracto destilado"] = {
192494,
},
["Portar extracto destilado"] = {
192496,
},
["Sujetando Orbe de Odyn"] = {
192498,
},
["Lanzar extracto"] = {
192499,
},
["Marcar conejos de cadenas"] = {
192500,
},
["Cancelar fragmento de voluntad"] = {
192509,
},
["Cancelar fragmento de poder"] = {
192510,
},
["Cancelar fragmento de valor"] = {
192512,
},
["Apestado"] = {
192513,
203315,
343652,
400163,
},
["Danza de la oscuridad"] = {
192514,
},
["Cancelar mantenimiento de invocación de Ashildir"] = {
192518,
192684,
},
["Conversación de Aktar"] = {
192524,
192525,
192527,
},
["Reutilizando basura"] = {
192528,
},
["Nacimiento de larva"] = {
192532,
192534,
},
["Arreglando"] = {
192535,
290637,
445540,
473148,
},
["Rompehuesos"] = {
192538,
211936,
211941,
269188,
1220869,
},
["Montar en Val'kyr"] = {
192541,
},
["Colmillos vampíricos"] = {
192542,
192543,
192544,
208793,
208794,
208795,
238686,
238687,
},
["Festín sangriento"] = {
192548,
219711,
263235,
263236,
263295,
263803,
280426,
391386,
391389,
433537,
433825,
433827,
433828,
465275,
1308607,
1308610,
1308698,
},
["Trampa fija"] = {
192554,
192555,
},
["Devastación esquelética"] = {
192558,
225062,
},
["Liberar a Altruis: Comprobar"] = {
192560,
},
["¡Ilumínate!"] = {
192561,
},
["Marcar carcelero en podredumbre"] = {
192564,
},
["Sed infinita"] = {
192567,
210081,
210083,
216019,
326982,
333119,
341383,
},
["Boca del infierno"] = {
192570,
},
["Poder de Aegwynn"] = {
192581,
193779,
211002,
},
["Haz de inquisidor"] = {
192596,
192597,
},
["Bomba de ampollas"] = {
192598,
},
["Volver a aplicar el extracto"] = {
192599,
},
["Púa de la aflicción"] = {
192603,
},
["Val'kyr periódico"] = {
192616,
},
["Inundación masiva"] = {
192617,
192619,
192620,
},
["Piroclasto"] = {
192621,
248604,
},
["Furia de Ra Den"] = {
192623,
192624,
192625,
210167,
},
["Infierno volcánico"] = {
192630,
205532,
205533,
},
["Aguas impetuosas"] = {
192632,
192633,
216197,
288068,
289885,
314150,
314152,
314154,
314162,
},
["Bifrost"] = {
192635,
215634,
},
["Machaque tormentoso"] = {
192636,
},
["Capturar cresa"] = {
192638,
},
["Cresa capturada"] = {
192639,
},
["Lanzapestes"] = {
192641,
},
["Deflagración de brazales"] = {
192655,
},
["Bolsa de secretos"] = {
192657,
192661,
},
["Tajo potenciado"] = {
192658,
194528,
},
["Antes de que nos superen en número: Haz vil"] = {
192664,
196652,
196653,
196654,
},
["Égida de la Legión"] = {
192665,
221754,
},
["Invocar conejo de levitar"] = {
192666,
192667,
},
["Efecto de abandonar Helheim"] = {
192668,
},
["Teletransporte de salida de Helheim"] = {
192669,
192670,
192671,
192672,
},
["Tornado místico"] = {
192673,
192675,
192679,
192680,
192681,
193014,
304170,
304171,
304172,
304175,
304176,
},
["Algo vil"] = {
192674,
},
["Portal de Señor del Foso"] = {
192682,
},
["Bomba destructora de la Legión"] = {
192686,
192687,
},
["Interactuar: Uriah"] = {
192690,
},
["Tormentas enfurecidas"] = {
192696,
198361,
},
["Visión de mosca Valkyra"] = {
192699,
},
["Torrente de almas"] = {
192714,
199514,
199515,
199516,
199519,
},
["Sus números son legión: Haz de Torrente de almas"] = {
192715,
},
["¡RECHAZAR!"] = {
192724,
192725,
},
["Golpes de relámpagos"] = {
192728,
192732,
192736,
192737,
192741,
192796,
192989,
192990,
376126,
384450,
384451,
388629,
391402,
397577,
434969,
473333,
1223916,
},
["Pergamino de conocimiento olvidado"] = {
192729,
192730,
192731,
192748,
192749,
192802,
},
["Ataque de catapulta lanzado"] = {
192733,
},
["Cierre de catapulta"] = {
192734,
},
["Conversación: broma del gnomo piloto"] = {
192738,
},
["Poza del juicio: Reproducir el vídeo \"Presagistas\""] = {
192739,
},
["Disfraz de alimaña convincente"] = {
192744,
194690,
194691,
194692,
194693,
195427,
},
["Bastión de Helya"] = {
192747,
},
["Velado en Sombras"] = {
192750,
204461,
},
["Bengala de señalización (Horda)"] = {
192755,
},
["Perdición de Reyes"] = {
192759,
192760,
192853,
214320,
214905,
222062,
385627,
394095,
},
["Runa vantus: Nythendra"] = {
192761,
192809,
192861,
192892,
208844,
},
["Runa vantus: Il'gynoth, el Corazón de la Corrupción"] = {
192762,
192810,
192862,
192893,
208845,
},
["Runa vantus: Dragones de la Pesadilla"] = {
192763,
192811,
192863,
192894,
208846,
},
["Runa vantus: Xavius"] = {
192764,
192812,
192864,
192895,
208847,
},
["Runa vantus: Elerethe Renferal"] = {
192765,
192813,
192865,
192896,
208848,
},
["Runa vantus: Cenarius"] = {
192766,
192814,
192866,
192897,
208849,
},
["Runa vantus: Skorpyron"] = {
192767,
192815,
192867,
192898,
208850,
},
["Runa vantus: Anomalía cronomática"] = {
192768,
192816,
192868,
192899,
208851,
},
["Runa vantus: Trilliax"] = {
192769,
192817,
192869,
192900,
208852,
},
["Runa vantus: Hoja de hechizo Aluriel"] = {
192770,
192818,
192870,
192901,
208853,
},
["Runa vantus: Tichondrius"] = {
192771,
192819,
192871,
192902,
208854,
},
["Runa vantus: Gran botánico Tel'arn"] = {
192772,
192820,
192872,
192903,
208855,
},
["Runa vantus: Krosus"] = {
192773,
192821,
192873,
192904,
208856,
},
["Runa vantus: Augur estelar Etraeus"] = {
192774,
192822,
192874,
192905,
208857,
},
["Runa vantus: Gran magistrix Elisande"] = {
192775,
192823,
192875,
192906,
208858,
},
["Runa vantus: Gul'dan"] = {
192776,
192824,
192876,
192907,
208859,
235167,
},
["Kit de novela romántica tórrida"] = {
192804,
211981,
},
["Glifo de Desvanecimiento fantasmal"] = {
192838,
219669,
},
["Grimorio de diablillo vil"] = {
192839,
219425,
},
["Glifo de Chispas"] = {
192840,
219573,
},
["Glifo de Desmayo"] = {
192841,
219693,
},
["Glifo de Centinela"] = {
192842,
},
["Glifo de Relámpago crepitante de la grulla"] = {
192843,
219513,
},
["Glifo de Raptor espectral"] = {
192844,
212631,
},
["Glifo de Centella estelar"] = {
192845,
212462,
},
["Glifo de la Reina"] = {
192846,
212642,
},
["Glifo de Almas vilificadas"] = {
192849,
219713,
},
["Glifo de Llamas crepitantes"] = {
192850,
219831,
},
["Glifo de Alas baldías"] = {
192851,
220083,
220179,
},
["Glifo de Alas andrajosas"] = {
192852,
220221,
220226,
},
["Tarot de profecía"] = {
192854,
192855,
192856,
},
["Consumible Arcano pequeño"] = {
192857,
},
["Representante de Thalyssra - Pequeño"] = {
192858,
},
["10 p. de maná antiguo"] = {
192922,
},
["Sangre de los asesinados"] = {
192923,
192925,
},
["Firma el contrato"] = {
192924,
},
["Consumible Arcano grande"] = {
192926,
},
["Consumible Arcano enorme"] = {
192927,
},
["Teletransporte al Recuerdo de Huln"] = {
192934,
193751,
},
["Yugo de Dargrul"] = {
192936,
195593,
195596,
195602,
},
["Maestría vil"] = {
192939,
234244,
},
["Carga carroñera"] = {
192949,
192950,
192951,
},
["Receta: glifo de clase"] = {
192962,
},
["Golpes de relámpagos seleccionados"] = {
192966,
},
["Patada maestra"] = {
192967,
},
["Lanzar disco"] = {
192968,
1299903,
},
["Devolver disco"] = {
192982,
},
["Añadir moneda"] = {
192983,
},
["Grito de cólera"] = {
192985,
},
["Sustraer monedas"] = {
192994,
},
["Recuerdo de Huln: invocar vehículo"] = {
192995,
193750,
194244,
},
["Corte salvaje"] = {
192997,
193237,
321818,
321819,
},
["Sediento de sangre"] = {
193001,
214458,
1254689,
1254690,
1254691,
},
["Receta: tarot de profecía"] = {
193005,
193386,
193527,
},
["La prisión del carcelero"] = {
193006,
193009,
193010,
193057,
193059,
203923,
},
["Profanador de la arboleda"] = {
193007,
},
["Pisotón de arpón"] = {
193008,
193718,
193719,
193722,
225478,
},
["Actitud de combate"] = {
193011,
463906,
464877,
465221,
467598,
467600,
1272844,
},
["Carga corneante"] = {
193016,
193091,
194564,
452828,
452830,
454726,
},
["Obliterar"] = {
193019,
193023,
193024,
350733,
355352,
355357,
356292,
358619,
358622,
358640,
358965,
358966,
358982,
},
["Armonización de obliterum"] = {
193020,
},
["Canalizar poder de artefacto"] = {
193025,
},
["Alimentar a Thalyssra"] = {
193044,
193123,
223434,
},
["Potenciar a Thalyssra"] = {
193045,
193126,
},
["Explosión gaseosa"] = {
193047,
214972,
},
["Receta: Glifo de Alas baldías"] = {
193049,
},
["Receta: Glifo de Almas vilificadas"] = {
193050,
},
["Invocar los mares"] = {
193051,
193054,
193055,
},
["Invocar dracos de tormenta"] = {
193052,
},
["Tormenta sanadora"] = {
193058,
215257,
},
["Duna de arena"] = {
193060,
193061,
193064,
193066,
},
["Luz protectora"] = {
193063,
193065,
198745,
1258877,
1258878,
},
["Aura de zona de vuelo genérica para desmontar"] = {
193068,
},
["Canal de cámara de Vacío"] = {
193071,
193084,
193087,
},
["Hechicero Rocafundida"] = {
193072,
},
["La tormenta inminente"] = {
193073,
},
["Lugar seguro de teletransporte genérico"] = {
193074,
},
["Cubrir heridas"] = {
193077,
},
["30 p. de maná antiguo"] = {
193080,
},
["70 p. de maná antiguo"] = {
193081,
},
["Barrido sanguinario"] = {
193083,
193092,
},
["Ritual de Baric - Ver runas"] = {
193086,
},
["Dejar caer el martillo"] = {
193100,
},
["Marcador de eventos de misión de nivel máximo"] = {
193103,
},
["Marcador de misiones de evento de mazmorra"] = {
193105,
},
["Pilar de La Vorágine potenciado"] = {
193114,
},
["Hoja de Luz"] = {
193115,
214081,
288791,
},
["En busca de la Luz"] = {
193116,
193117,
},
["Invocar Darahir"] = {
193122,
},
["Destruir resguardo"] = {
193124,
},
["Alimentar a Silgryn"] = {
193129,
193130,
},
["Engendrar sobrestante Vilorax"] = {
193131,
},
["Potenciar a Silgryn"] = {
193132,
193133,
},
["Escarmiento"] = {
193134,
227854,
319212,
319215,
319221,
},
["Invocar a Mograine"] = {
193136,
193137,
312788,
312789,
325912,
444248,
454393,
},
["Tauren petrificado"] = {
193139,
},
["Apostar seguidor: Alto señor Darion Mograine"] = {
193140,
},
["Apostar seguidor: Thassarian"] = {
193141,
},
["Apostar seguidor: Koltira Tejemuerte"] = {
193142,
},
["Ídolo de ira"] = {
193143,
193144,
200933,
273809,
},
["Envalentonar"] = {
193145,
193146,
193151,
},
["Resurgimiento de la Luz"] = {
193157,
},
["Guardián de jauría de lobos"] = {
193170,
},
["Explosión elemental potenciada por la vorágine"] = {
193172,
193197,
},
["Manía"] = {
193173,
195290,
},
["¿En qué número de hechizo estamos?"] = {
193181,
},
["Turbocarga"] = {
193187,
193188,
278864,
278865,
465456,
465462,
465463,
465497,
465503,
465506,
465507,
466124,
},
["Crédito del 5%"] = {
193191,
197885,
},
["Patear copa"] = {
193194,
193203,
},
["Fortaleza mental"] = {
193195,
},
["Conducto de tormenta"] = {
193196,
329530,
1217092,
1223529,
},
["Teletransporte a: fuera del Vacío de sacerdote"] = {
193198,
},
["Teletransporte a: Vacío de sacerdote"] = {
193199,
},
["Decir a jugador que lance Explosión elemental"] = {
193200,
},
["Texto de cuartel destruido"] = {
193201,
193204,
},
["Umbilicus eternus"] = {
193213,
193249,
193320,
391517,
391519,
391527,
},
["Hoja danzante"] = {
193214,
193233,
193234,
193235,
228003,
228004,
228006,
228007,
229115,
241859,
241860,
241861,
241862,
247261,
247262,
247264,
247269,
247270,
423082,
423086,
423089,
423092,
423100,
423103,
423106,
423107,
},
["Jaula Kvaldir"] = {
193215,
204001,
204002,
204003,
204005,
204057,
204058,
204059,
204060,
},
["Copa de sangrevil"] = {
193217,
},
["Muñeco de Eche'ro"] = {
193220,
},
["Equipar gujas de guerra"] = {
193228,
193780,
},
["Nuestra última esperanza: Abandonada"] = {
193230,
},
["Vientos deflectores de la grulla"] = {
193231,
193232,
},
["Conversación con refugiado"] = {
193246,
},
["Pergaminos de grulla"] = {
193248,
193250,
},
["A terreno elevado - Abandonar"] = {
193251,
},
["Presa localizada"] = {
193252,
251987,
},
["Sangrar profusamente"] = {
193261,
},
["Recuerdo de la Naturaleza"] = {
193264,
},
["Transformar: Lancero maldecido por el mar"] = {
193266,
},
["Machaque agarrador"] = {
193268,
193276,
209824,
},
["Activar poza de esencia"] = {
193269,
193277,
193278,
},
["Contra el muro"] = {
193275,
209827,
},
["Hijo de Cocosangre"] = {
193279,
},
["Vigor vrykul"] = {
193283,
},
["Cancelar carga de Huln"] = {
193286,
},
["Semblante de los vrykuls"] = {
193287,
},
["Repulsión de brumas"] = {
193289,
},
["Diario de herboristería"] = {
193290,
},
["Aethril"] = {
193292,
193293,
193294,
211262,
211268,
},
["Frondasueño"] = {
193295,
193296,
193297,
211263,
211269,
},
["Flor de raposa"] = {
193298,
193299,
193300,
211085,
211264,
},
["Fjarnskaggl"] = {
193301,
193302,
193303,
211098,
211266,
},
["Rosa luz estelar"] = {
193304,
193305,
193306,
211100,
211267,
},
["Matojo vil"] = {
193307,
193308,
193309,
211090,
211265,
},
["Lanzar barco de juguete vrykul"] = {
193310,
},
["Ofrenda de Aviana"] = {
193313,
296240,
},
["A suertes"] = {
193316,
208244,
315508,
1214909,
},
["Lanzar el Martillo Maldito"] = {
193319,
205527,
},
["Invocar a Vethir"] = {
193327,
193328,
193329,
193330,
193336,
193341,
193342,
},
["Memoria del espíritu de Helheim"] = {
193333,
},
["Saltar a gesta Furia"] = {
193334,
193335,
232639,
232731,
232825,
},
["Mordedura de Fenri"] = {
193339,
193340,
},
["Gema incrustada con percebes"] = {
193345,
},
["Precisión implacable"] = {
193357,
},
["Gran refriega"] = {
193358,
315997,
1259469,
},
["Rumbo verdadero"] = {
193359,
},
["Marcar a Vethir"] = {
193362,
},
["Receta: pergamino de conocimiento olvidado"] = {
193363,
},
["Maná anclado"] = {
193366,
},
["Crispin"] = {
193368,
},
["Adoctrinando renacuajos"] = {
193370,
194133,
},
["Llamada al Vacío"] = {
193371,
247795,
281032,
281033,
316826,
1227304,
},
["Bramido de las profundidades"] = {
193375,
193376,
},
["Portal astral"] = {
193377,
204688,
206486,
210252,
},
["Trampa de herboristería: aethril"] = {
193378,
},
["Trampa de herboristería: frondasueño (saludable)"] = {
193379,
},
["Trampa de herboristería: frondasueño (Pesadilla)"] = {
193380,
},
["Trampa de herboristería: flor de raposa"] = {
193381,
},
["Trampa de herboristería: fjarnskaggl"] = {
193382,
},
["Trampa de herboristería: rosa luz estelar"] = {
193383,
},
["Trampa de herboristería: matojo vil"] = {
193384,
},
["¡Blanco!"] = {
193385,
},
["Emmigosa"] = {
193388,
},
["Despejar espejos"] = {
193389,
},
["Iniciado giro a la izquierda"] = {
193390,
},
["Iniciado giro a la derecha"] = {
193391,
},
["Fuego diminuto"] = {
193401,
},
["Activar objeto: personalizado"] = {
193405,
},
["Atadura del jugador"] = {
193407,
},
["Invocar ancestro inquieto"] = {
193410,
},
["Técnica de herboristería: aethril (Rango 1)"] = {
193415,
},
["Técnica de herboristería: aethril (Rango 2)"] = {
193416,
},
["Técnica de herboristería: aethril (Rango 3)"] = {
193417,
},
["Técnica de herboristería: frondasueño (Rango 1)"] = {
193418,
},
["Técnica de herboristería: frondasueño (Rango 2)"] = {
193419,
},
["Técnica de herboristería: frondasueño (Rango 3)"] = {
193420,
},
["Técnica de herboristería: flor de raposa (Rango 1)"] = {
193421,
},
["Técnica de herboristería: flor de raposa (Rango 2)"] = {
193422,
},
["Técnica de herboristería: flor de raposa (Rango 3)"] = {
193423,
},
["Técnica de herboristería: fjarnskaggl (Rango 1)"] = {
193424,
},
["Técnica de herboristería: fjarnskaggl (Rango 2)"] = {
193425,
},
["Técnica de herboristería: fjarnskaggl (Rango 3)"] = {
193426,
},
["Técnica de herboristería: rosa luz estelar (Rango 1)"] = {
193427,
},
["Técnica de herboristería: rosa luz estelar (Rango 2)"] = {
193428,
},
["Técnica de herboristería: rosa luz estelar (Rango 3)"] = {
193429,
},
["Técnica de herboristería: matojo vil (Rango 1)"] = {
193430,
},
["Técnica de herboristería: matojo vil (Rango 2)"] = {
193431,
},
["Técnica de herboristería: matojo vil (Rango 3)"] = {
193432,
},
["Medusa Aguacruda"] = {
193434,
},
["Invocación de Eche'ro"] = {
193436,
193437,
},
["Mirada de la Legión"] = {
193456,
224804,
224805,
230150,
230152,
},
["Enredo de Eche'ro"] = {
193464,
},
["Maestría: Entrenamiento de francotirador"] = {
193468,
},
["Llamada eterna al Vacío"] = {
193470,
336214,
336216,
344751,
344753,
},
["Contrato de mercenario"] = {
193472,
193475,
1246360,
1246361,
1248320,
},
["Soy EL MARTILLO MALDITO"] = {
193474,
},
["Rayo luminoso"] = {
193476,
},
["Receta: naipe de la Luna Negra de la Legión"] = {
193479,
},
["Desafiar al rey Tor"] = {
193481,
},
["Desafiar al rey Ranulf"] = {
193482,
},
["Desafiar al rey Bjorn"] = {
193483,
},
["Desafiar al rey Haldor"] = {
193484,
},
["Armonización de tempestad"] = {
193491,
197150,
197153,
211882,
},
["Venganza de Fathnyr"] = {
193495,
},
["Marea creciente"] = {
193497,
201977,
201981,
264820,
264825,
268690,
268691,
270892,
287519,
371425,
},
["Proc de venganza de Fathnyr"] = {
193498,
},
["Ponerse en cola para Ashran como la facción opuesta"] = {
193499,
},
["Regresar a Valhallas"] = {
193501,
},
["Bombardeo vil"] = {
193506,
193507,
194689,
221129,
221130,
221133,
221134,
221135,
234067,
234068,
235083,
235084,
235085,
235982,
235998,
242723,
242728,
242729,
244150,
244532,
244533,
244536,
245219,
246220,
251092,
251093,
337775,
337849,
345604,
360850,
360852,
360854,
360855,
371764,
389969,
389972,
389973,
},
["Fragmentos punzantes"] = {
193508,
193509,
193511,
193512,
193999,
},
["Vástago de la Tormenta"] = {
193514,
},
["Invocar a Torgus"] = {
193516,
193699,
},
["Transformación de Havi"] = {
193518,
230410,
},
["Invocar a Tharillon"] = {
193528,
},
["Madera podrida"] = {
193529,
},
["Aspecto de lo salvaje"] = {
193530,
},
["Estratagema de profundidad"] = {
193531,
},
["Rastro de sangre"] = {
193532,
196801,
196828,
196838,
198800,
210663,
210664,
213887,
213888,
270588,
277679,
277731,
285564,
285646,
322871,
342794,
374030,
381799,
394080,
1265355,
1265399,
1310378,
1310428,
1310433,
1310434,
},
["Enfoque firme"] = {
193533,
193534,
},
["Receta: novela romántica tórrida"] = {
193542,
},
["Aura de aproximación del Martillo Maldito"] = {
193544,
},
["Infusión de cristal vil"] = {
193547,
},
["Invocar Caído de la Noche"] = {
193560,
193561,
},
["Invocar trepador de la Pesadilla"] = {
193562,
},
["Pez pesado"] = {
193563,
},
["Alzaos, caídos"] = {
193566,
193594,
203775,
},
["Trozos de flor de raposa"] = {
193567,
193568,
193569,
193570,
},
["¡Provocado!"] = {
193571,
463742,
},
["Maligno de maná energizado"] = {
193572,
},
["Invocar zorro demenciado"] = {
193573,
},
["Retirar guja"] = {
193575,
211068,
},
["Ensartando"] = {
193576,
193577,
227837,
},
["Vínculo de alma"] = {
193582,
212107,
212108,
212110,
212112,
212129,
212130,
215259,
},
["Mareas aplastantes"] = {
193584,
},
["Instrucciones de Francis Serbacon"] = {
193586,
},
["Maligno de maná potenciado"] = {
193588,
},
["Maligno de maná empíreo"] = {
193589,
},
["Teletransporte a: introducción de Suramar"] = {
193590,
},
["Marcar a Havi"] = {
193593,
},
["Nova estática"] = {
193597,
220079,
},
["Girar tentáculo"] = {
193598,
193599,
},
["Descarga de tinta"] = {
193603,
},
["Golpe doble"] = {
193607,
257464,
257465,
270219,
270220,
270697,
271310,
277291,
277907,
317904,
317905,
329744,
329745,
389247,
413473,
413474,
470296,
470316,
1294571,
1294572,
1302194,
},
["Semilla vil"] = {
193612,
193613,
193615,
},
["Catalizando secuencia Arcana"] = {
193618,
},
["Instrucciones de Bill Spearshaker"] = {
193621,
},
["Martillo de Khaz'goroth"] = {
193622,
194984,
194985,
},
["Juego de las Sombras"] = {
193623,
},
["Exceso de relámpagos"] = {
193624,
193625,
},
["Teletransporte a: Bastión Escudo de Tormenta (zona JcJ)"] = {
193626,
},
["Teletransporte a: Avanzada Lanza de Guerra (zona JcJ)"] = {
193627,
},
["Carga lúgubre"] = {
193628,
193630,
193634,
},
["Cólera de dragón"] = {
193638,
193692,
193693,
193791,
193792,
193793,
193794,
193819,
250251,
},
["Dentehueso"] = {
193639,
},
["Planificación elaborada"] = {
193640,
193641,
},
["Desde las Sombras"] = {
193642,
320003,
},
["Devastación mental"] = {
193643,
},
["Hacia el dolor"] = {
193644,
},
["Pensamientos de demencia"] = {
193647,
},
["Llama de aflicción"] = {
193661,
193662,
193706,
193708,
201149,
207509,
207510,
},
["Maldecir águila"] = {
193666,
},
["Remando"] = {
193667,
202034,
217888,
274493,
288893,
288908,
},
["Hoja salvaje"] = {
193668,
},
["Fallas dimensionales básicas"] = {
193669,
193671,
193672,
193673,
193674,
193675,
193676,
193677,
},
["Roc maldito"] = {
193670,
},
["Tsunami Aguablanca"] = {
193679,
},
["Polluelo Cuerno del Cielo"] = {
193680,
},
["Atraer tormenta"] = {
193682,
193683,
},
["Niebla de los Vigías"] = {
193684,
},
["Reproducir escena de la fase 2 a la 3 de la Caída de Ysera"] = {
193685,
},
["Tajo confuso"] = {
193686,
400941,
},
["Invocar zarapito"] = {
193687,
},
["Aura de teletransporte genérico de jugador en vuelo/caída a zona de lugar seguro (Draenor)"] = {
193690,
},
["Lugar seguro de teletransporte genérico (Draenor)"] = {
193691,
},
["Corcel de guerra prestigioso"] = {
193695,
},
["¡Batacazo!"] = {
193697,
},
["Maldición de la bruja"] = {
193698,
193700,
193712,
193716,
193717,
193720,
194197,
},
["Oración Sagrada"] = {
193703,
193715,
193725,
193734,
193741,
193823,
193835,
193836,
193855,
193858,
193881,
193882,
193961,
193962,
193994,
193995,
196600,
},
["A punto para partir"] = {
193707,
293893,
},
["Núcleo infernal humeante"] = {
193713,
193714,
241200,
241201,
},
["Traslado zen"] = {
193721,
},
["Viaje zen"] = {
193724,
193733,
},
["Cólera de Aggramar"] = {
193735,
193736,
},
["Égida de Aggramar"] = {
193743,
193765,
193769,
193781,
193783,
193940,
193983,
193988,
193991,
194001,
194043,
194126,
194214,
202709,
202711,
234083,
234104,
234114,
234125,
235062,
235065,
235072,
235469,
235485,
235486,
235550,
235552,
238406,
238410,
239349,
239350,
241387,
},
["Recuperando el Martillo Maldito"] = {
193745,
193746,
193747,
193749,
},
["Receta: Glifo de Alas andrajosas"] = {
193748,
},
["Portal al Martillo Vil"] = {
193752,
203582,
},
["Camino de los sueños"] = {
193753,
204874,
208746,
293887,
},
["Llamar a espíritu del águila"] = {
193756,
194058,
194059,
194060,
205362,
},
["Relevo de la Luz naaru"] = {
193757,
205041,
},
["Ritual de regreso"] = {
193758,
205573,
},
["Teletransporte a: Salón del Guardián"] = {
193759,
204287,
214991,
216920,
},
["Hoja contaminada"] = {
193760,
},
["Punto de recogida"] = {
193761,
202535,
},
["Cólera gastada"] = {
193763,
},
["Mirada de la Magna"] = {
193764,
},
["Explosión de chispas"] = {
193766,
193770,
},
["Conmocionado"] = {
193772,
194902,
244748,
250224,
291534,
1235615,
1240378,
1261905,
},
["Recoger muestras de raíces"] = {
193775,
},
["Extrayendo muestras"] = {
193776,
201044,
},
["Destruir estructura de la Legión"] = {
193782,
},
["Cultivar aethril"] = {
193784,
193809,
},
["Cultivar frondasueño"] = {
193785,
193810,
},
["Cultivar flor de raposa"] = {
193787,
193811,
},
["Cultivar fjarnskaggl"] = {
193788,
193812,
},
["Cultivar rosa luz estelar"] = {
193789,
193813,
},
["Cultivar matojo vil"] = {
193790,
193814,
},
["Plantar aethril"] = {
193795,
},
["Plantar frondasueño"] = {
193797,
},
["Plantar flor de raposa"] = {
193798,
},
["Plantar fjarnskaggl"] = {
193799,
},
["Plantar rosa luz estelar"] = {
193800,
},
["Plantar matojo vil"] = {
193801,
},
["Plantar semilla"] = {
193802,
394172,
394183,
394186,
394187,
394190,
394191,
394192,
394193,
442847,
442849,
442851,
442852,
442853,
442870,
442871,
442872,
442873,
442874,
442875,
442877,
442878,
442879,
442880,
442882,
442883,
442884,
442885,
442886,
1223248,
1223249,
1223250,
1223251,
1223252,
1224740,
1224741,
1224742,
1224743,
1224744,
1224745,
1224746,
1224747,
1224748,
1224750,
1224753,
1224754,
1224755,
1224756,
1224757,
},
["Teletransporte a: vendedores de JcJ de Escudo de Tormenta"] = {
193807,
},
["Teletransporte a: vendedores de JcJ de Lanza de Guerra"] = {
193808,
},
["Actualizar auras de zona y cambio de fase"] = {
193815,
225956,
},
["Marcha reciente de Ashran"] = {
193816,
},
["Desatar furia"] = {
193817,
196799,
},
["Ragnarok"] = {
193826,
193827,
193828,
193845,
202494,
},
["Botarang con pinchos en la punta"] = {
193832,
},
["Arma de múrloc"] = {
193834,
},
["Bendición del Gran Padre"] = {
193837,
},
["Perdido en el tiempo"] = {
193838,
203935,
1246797,
},
["Tatuando"] = {
193839,
},
["Sensación extraña"] = {
193841,
},
["Frenesí descorazonado"] = {
193843,
},
["Pulverizar brebaje"] = {
193851,
},
["Dividir"] = {
193852,
347249,
347414,
1245634,
},
["Tinta de orador de huesos"] = {
193854,
},
["Patear cuenco"] = {
193856,
209991,
},
["Gracia de Eonar"] = {
193857,
193859,
193871,
193873,
},
["Gracia divina de Elune"] = {
193860,
},
["Gracia desvanecida"] = {
193867,
},
["Teletransporte dentro"] = {
193869,
},
["Tatuajes inscritos con runas"] = {
193872,
},
["Suprimir magia"] = {
193874,
196297,
196352,
196360,
},
["Presura mental"] = {
193877,
195305,
213540,
213546,
213549,
213552,
213555,
},
["Iniciación"] = {
193878,
213539,
213541,
213547,
213550,
213553,
213556,
225596,
},
["Hilo de pensamientos"] = {
193879,
195637,
195640,
213542,
213545,
213548,
213551,
213554,
228775,
},
["Disco de Norgannon"] = {
193880,
},
["Fuga zen"] = {
193889,
194151,
},
["Destrucción de piedra vil"] = {
193890,
},
["Clon de las Sombras"] = {
193892,
193893,
193894,
193895,
197701,
209233,
209234,
209235,
219083,
219085,
227652,
227653,
227654,
249072,
249073,
},
["Resurgimiento de demonio"] = {
193897,
},
["Invocar mascota de cazador: zancudo de llanura"] = {
193917,
},
["Fragmento empalador"] = {
193941,
},
["Charco de moco"] = {
193942,
194006,
},
["Broot"] = {
193943,
},
["Crear trampa de campo estático"] = {
193945,
},
["Recuerdo de Huln: Eche'ro encontrado"] = {
193946,
},
["Múrloc vikingo"] = {
193947,
193948,
193949,
193950,
},
["Flema con púas"] = {
193951,
275113,
},
["Tela dentada"] = {
193953,
193956,
215023,
260044,
},
["Oso"] = {
193954,
1266182,
},
["Impacto de lanzar barco de juguete vrykul"] = {
193957,
},
["Trampa para osos Kvaldir"] = {
193958,
},
["Historia olvidada"] = {
193959,
},
["Furia de Golganneth"] = {
193960,
245933,
246488,
246489,
246739,
246763,
246769,
246770,
246772,
258065,
260806,
},
["Armamento vrykul"] = {
193965,
193971,
193974,
},
["Cuchillas"] = {
193967,
193968,
193969,
193973,
207174,
},
["Cambio de forma de mercenario"] = {
193970,
},
["Agotamiento titánico"] = {
193972,
},
["Conversación de introducción de Skovald"] = {
193975,
201938,
},
["Invocar a Da-Nel"] = {
193978,
224344,
},
["Efecto de fuego"] = {
193981,
392736,
},
["La tormenta inminente 1"] = {
193982,
},
["Baluarte de Khaz'goroth"] = {
193993,
194012,
},
["Poderío de rescisión"] = {
193996,
},
["Tirar"] = {
193997,
193998,
324361,
324363,
345892,
345964,
351060,
351320,
351328,
351330,
430193,
430197,
1258010,
1287372,
1287373,
1287377,
1287378,
1287389,
1287390,
1287549,
1287550,
1289550,
1289552,
1289562,
1289563,
1309239,
1309240,
},
["Sombras espeluznantes"] = {
194002,
232664,
232672,
234369,
234370,
234382,
},
["Tiembla de miedo"] = {
194005,
},
["Manual de acechador"] = {
194013,
},
["Yo tuve la égida"] = {
194015,
},
["Corrupción de Vacío"] = {
194016,
307019,
313283,
316821,
316822,
427329,
427433,
427461,
430511,
449292,
464919,
471002,
471024,
1237906,
1239052,
1256268,
1262937,
},
["Entereza mental"] = {
194018,
194022,
377065,
377066,
},
["Auge en las Sombras"] = {
194024,
194025,
},
["Pensamientos siniestros"] = {
194026,
},
["Liberar a Kayn: Maestro"] = {
194029,
},
["Rylak espectral presto"] = {
194046,
},
["Descarga de Thalyssra"] = {
194047,
},
["Abrasamiento Arcano"] = {
194049,
237253,
},
["Succión de maná"] = {
194050,
194617,
},
["Frenesí de la muerte"] = {
194053,
},
["Visión de acechador"] = {
194054,
},
["Tromba de descargas de Thalyssra"] = {
194055,
195220,
195235,
},
["Ráfaga de piedra"] = {
194056,
},
["Empaquetar pertenencias"] = {
194057,
},
["Invocar venado"] = {
194062,
423806,
},
["Amor de madre"] = {
194064,
194070,
194071,
216319,
216320,
239859,
239860,
239863,
},
["Cadáver quemado"] = {
194072,
251596,
},
["Propagación vil"] = {
194073,
194091,
203527,
211833,
216689,
218157,
232128,
232129,
232130,
247267,
},
["Gravedad"] = {
194074,
194081,
213038,
213039,
213040,
314341,
1227548,
1228525,
1261173,
1261174,
1273103,
1273105,
},
["Poción de huida cobarde"] = {
194076,
},
["Ráfaga de la Pesadilla"] = {
194080,
},
["Atormentar sueños"] = {
194085,
},
["Montón de cadáveres de Huln"] = {
194094,
},
["Ráfaga infernal"] = {
194098,
194100,
},
["Aliento de bilis"] = {
194099,
},
["Lodo venenoso"] = {
194101,
194102,
},
["Embate venenoso"] = {
194106,
},
["Ofrenda de la tormenta"] = {
194110,
},
["¡A por la égida!"] = {
194112,
},
["Fase Brujeniza"] = {
194117,
},
["Cornada frenética"] = {
194118,
199108,
},
["Autorralentizarse"] = {
194125,
},
["Clamatormentas Mylra"] = {
194134,
194212,
218153,
},
["Aura de comprobación de Escudo de tierra y montura de Mylra"] = {
194135,
},
["Pisotón desorientador"] = {
194136,
194138,
194139,
},
["Lanzar cuerda de agarre"] = {
194137,
},
["Evento de destrucción de piedra vil"] = {
194141,
},
["Holograma de la Legión"] = {
194150,
},
["Desvanecimiento de fuga zen"] = {
194152,
},
["Aparición ancestral"] = {
194159,
},
["Cuero de Petrapiel"] = {
194161,
194162,
194163,
},
["Escama tormentosa"] = {
194164,
194165,
194166,
},
["Pellejo vil"] = {
194167,
194168,
194169,
},
["Diente sin romper"] = {
194170,
},
["Garra sin romper"] = {
194171,
},
["Horror de la Pesadilla"] = {
194172,
},
["Carnicería de la Legión"] = {
194173,
},
["Diario de desuello"] = {
194174,
},
["Invocar holograma"] = {
194177,
231698,
},
["Invocar anciano protector"] = {
194178,
},
["Esfera de demencia"] = {
194179,
194182,
194200,
194225,
194230,
194238,
},
["Antes de la tormenta - Abandonar"] = {
194181,
197174,
197175,
},
["Tótem de magma de Mylra"] = {
194183,
194188,
},
["Mordedura espantosa"] = {
194184,
},
["Tótem de magma de Mylra pasivo"] = {
194187,
},
["Sorpresa de araña"] = {
194189,
},
["Sorpresa, eres tú"] = {
194195,
},
["Hacerse con las Espadas de Guerra"] = {
194198,
194199,
194201,
},
["Destripamiento de la Legión"] = {
194203,
},
["Frío de Corona de Hielo"] = {
194206,
},
["Púas viles"] = {
194208,
194211,
194217,
194219,
194297,
199094,
199096,
199099,
199188,
199447,
238523,
238524,
},
["Caída de Ysera"] = {
194213,
232602,
298921,
},
["Guadaña cósmica"] = {
194216,
194218,
194666,
194667,
198580,
205330,
227038,
},
["Fragmento penetrante"] = {
194220,
194221,
1216204,
},
["Fuego a discreción"] = {
194224,
1253807,
},
["Cantomortal"] = {
194228,
194241,
215588,
},
["Invocar servidor encadenado"] = {
194231,
},
["Destripe abisal"] = {
194232,
194235,
194668,
198724,
198726,
198727,
199457,
200304,
219057,
},
["Espejo perdido en el tiempo"] = {
194233,
194812,
},
["Sobrecarga de reignición"] = {
194234,
},
["Espejo interdimensional"] = {
194236,
194292,
194334,
194335,
194342,
194343,
194351,
194368,
194371,
194372,
194373,
194374,
194388,
194389,
194395,
194396,
194399,
194400,
194404,
194405,
194409,
194410,
194411,
194412,
194416,
194420,
194491,
194492,
194518,
194520,
195307,
195308,
195818,
195819,
},
["Paranoia piroclásmica"] = {
194239,
},
["Aura hedionda"] = {
194243,
},
["Canto de la muerte"] = {
194245,
},
["Invocar a Aviash"] = {
194255,
194256,
194359,
198214,
198216,
283259,
283264,
},
["Invocar a Lasan Cuerno del Cielo"] = {
194258,
},
["Servidor encadenado"] = {
194259,
194260,
},
["La Reina Bruja - Limpiar"] = {
194263,
},
["Capturar kodo"] = {
194264,
194271,
},
["Mordisco del Vacío"] = {
194266,
},
["Palo explosivo de seforio"] = {
194267,
194268,
194270,
194299,
194302,
194303,
194304,
194307,
194336,
194337,
},
["Dolor avieso"] = {
194273,
194274,
},
["Lanzamiento de hachuela de dracoleón"] = {
194275,
},
["Abrojos"] = {
194278,
352936,
353071,
357306,
453458,
453459,
453460,
453461,
453462,
453464,
453465,
453466,
453467,
453468,
453469,
459998,
460004,
460005,
460006,
1294900,
1294910,
1294916,
1294917,
1294925,
1309846,
1309850,
1309856,
1315057,
},
["Invocar a sacerdotisa Driana"] = {
194285,
},
["Reactivar ensamblaje Arcano"] = {
194290,
},
["Jabato vil"] = {
194294,
},
["Marcado para sufrir"] = {
194296,
},
["Impacto de hacha"] = {
194300,
},
["Furia de las bestias"] = {
194306,
256971,
256986,
},
["Grandes bolas de Fuego"] = {
194313,
},
["Consunción de llama perpetua"] = {
194314,
},
["Traslación cauterizante"] = {
194316,
194318,
280015,
280173,
280177,
},
["Aliento horrible"] = {
194317,
231340,
231351,
231353,
231354,
231356,
231359,
},
["Conjuro pirético"] = {
194329,
194331,
},
["Medusa rolliza"] = {
194330,
},
["Toma haz"] = {
194333,
},
["La tormenta inminente 2"] = {
194339,
},
["La tormenta inminente 3"] = {
194340,
},
["La tormenta inminente 4"] = {
194341,
},
["Desmontando"] = {
194349,
237243,
239190,
239194,
248566,
248593,
248594,
248595,
251834,
303378,
304000,
1245653,
},
["Quitar foco"] = {
194350,
},
["Aura de Testallama"] = {
194354,
},
["Suerte oscura"] = {
194356,
},
["Araña del cuarto de los niños"] = {
194357,
},
["Cuidar"] = {
194361,
194370,
342614,
},
["¡Descubiertos!: Misión abandonada"] = {
194376,
},
["Neblina onírica"] = {
194377,
},
["Eco perdido en el tiempo"] = {
194380,
194391,
194671,
},
["Afinidad Ley"] = {
194383,
},
["Picada vigía de la noche"] = {
194393,
},
["Comienzo de la baba de Murky"] = {
194394,
},
["Senda de la cobra"] = {
194397,
},
["Raíces putrefactas"] = {
194401,
373897,
373899,
},
["Cobra escupidora"] = {
194407,
237838,
257891,
},
["Prisión de almas"] = {
194414,
194426,
200063,
304276,
304279,
307845,
307846,
324457,
324458,
327651,
},
["Escena de Suramar"] = {
194415,
298925,
},
["Infusión de Saylanna"] = {
194417,
194418,
194419,
},
["Eliminar infusión de Saylanna"] = {
194422,
},
["Puñalada apestada"] = {
194436,
},
["¡Cubierto de babas!"] = {
194440,
257707,
433068,
433647,
453243,
453254,
453426,
},
["Barril de tres kilos"] = {
194442,
194443,
},
["Lanza de Eyir"] = {
194444,
194454,
},
["Ráfaga de Luz"] = {
194445,
197716,
251580,
427601,
427603,
1227876,
},
["Visión de escamas"] = {
194448,
},
["Pulverizador vil"] = {
194452,
418034,
1253811,
1253813,
},
["Bomba de dispersión"] = {
194457,
194458,
},
["Voluntad de la hoja noble"] = {
194462,
},
["Dracohalcón del eclipse"] = {
194464,
},
["Convalecencia"] = {
194465,
194507,
},
["Transferencia de puerta"] = {
194471,
194474,
194477,
194479,
},
["Teletransporte desde el Recuerdo de Huln"] = {
194472,
194587,
231726,
},
["Cuchilla infernal"] = {
194473,
219020,
239166,
252007,
},
["Runa sagrada"] = {
194475,
194476,
},
["Lanzar venda"] = {
194478,
},
["Marca de los Lengua de Ceniza"] = {
194481,
},
["Invocar bandidos de Belamy"] = {
194483,
},
["Forzar a jugadores a invocar a Mylra"] = {
194485,
},
["Vientos circulantes"] = {
194486,
194493,
},
["Salto de lanza"] = {
194489,
194490,
277495,
277496,
1277993,
1278006,
1278008,
},
["Arrojar llave inglesa"] = {
194498,
},
["Doncella escudera capturada"] = {
194499,
},
["Pisotón devastador"] = {
194500,
225249,
313967,
1257502,
1264344,
},
["Aliento atormentador"] = {
194501,
},
["Golpe de embozo"] = {
194506,
202174,
202434,
226245,
226493,
277046,
},
["Palabra de poder: radiancia"] = {
194509,
218589,
},
["Luz concentrada"] = {
194513,
339984,
1238436,
1238705,
1238712,
1241688,
1280061,
1281669,
},
["Salto del aspirante"] = {
194515,
194516,
},
["Voluntad de los vrykul"] = {
194524,
},
["Voluntad de los Enanos de Hierro"] = {
194525,
},
["Voluntad de Los taunka"] = {
194526,
},
["Incitar a la locura"] = {
194529,
194533,
},
["Grabador de runas capturado"] = {
194532,
},
["Palabra sagrada: santuario"] = {
194536,
194537,
},
["Invocar inundación salobre"] = {
194540,
},
["Eliminar afinidad Ley"] = {
194542,
},
["Voluntad de Rasganorte"] = {
194544,
},
["Atadura vil"] = {
194546,
226203,
233757,
233795,
235009,
236632,
1266762,
},
["Moverse hacia la izquierda"] = {
194549,
},
["Moverse hacia la derecha"] = {
194550,
},
["Establecerse en la fase de la muerte del Señor del Foso"] = {
194551,
},
["Marca del Kirin Tor"] = {
194553,
},
["Ovoexplosión"] = {
194555,
},
["Invocar huevo de fénix"] = {
194556,
194567,
},
["Marca de la Espada de Ébano"] = {
194558,
},
["Marca de La Cruzada Argenta"] = {
194559,
},
["Marca de Los Hijos de Hodir"] = {
194561,
},
["Marca del Acuerdo del Reposo del Dragón"] = {
194562,
},
["Invocar cabezazo de belicista"] = {
194563,
},
["Asiento del amor"] = {
194565,
194582,
194623,
},
["Conversación: guardias de la entrada"] = {
194566,
},
["Marca de El Consorcio"] = {
194568,
},
["Marca de Los Sha'tar"] = {
194569,
},
["Marca de Thrallmar"] = {
194570,
},
["Crédito de infusión"] = {
194572,
217196,
},
["Llamas de vida"] = {
194573,
},
["Marca del Bastión del Honor"] = {
194574,
},
["Marca de la Expedición Cenarion"] = {
194575,
},
["Marca de los Vigilantes del Tiempo"] = {
194576,
},
["Item - Hourglass of Eternity Mirror Image"] = {
194577,
},
["Mención del Bajo Arrabal"] = {
194578,
},
["Item - Hourglass of Eternity Summon"] = {
194579,
},
["Reemplazar Desarmado por 1M"] = {
194580,
},
["Item - Hourglass of Eternity Force Player Cast"] = {
194581,
},
["Martillo de hueso"] = {
194583,
},
["Bloquear y cargar"] = {
194594,
194595,
371952,
474190,
},
["Locura de Morphael"] = {
194596,
},
["Tormento primigenio"] = {
194598,
},
["La hora de los aficionados: enfrentarse al cazador"] = {
194600,
},
["Mancha del mar"] = {
194602,
197262,
197264,
197517,
198110,
215670,
215672,
215695,
227937,
228054,
228088,
228102,
228515,
230268,
231329,
231459,
232375,
},
["Alarido desalmado"] = {
194603,
194841,
},
["Lanza de angustia"] = {
194604,
235923,
235924,
235932,
235933,
238442,
242605,
242606,
242607,
242608,
242796,
243644,
246708,
332251,
},
["Mención de la Expedición de la Horda"] = {
194609,
},
["Descarga de embozo"] = {
194610,
},
["Flagelo agonizante"] = {
194612,
},
["Mención de la Vanguardia de la Alianza"] = {
194613,
},
["Disparo salvaje"] = {
194614,
},
["Soltura en alta mar"] = {
194615,
},
["Grito de arpía"] = {
194616,
},
["Conjurar ojo torvo"] = {
194620,
194621,
},
["Expurgar"] = {
194629,
194630,
194631,
244994,
245525,
329719,
329725,
329742,
329758,
365585,
432601,
},
["Reducción de succión de maná"] = {
194634,
},
["Item - Hourglass of Eternity - Spawn Whisper"] = {
194635,
},
["Desgarro maldito"] = {
194636,
},
["Maldición de esperanza"] = {
194640,
},
["Item - Hourglass of Eternity - Despawn Whisper"] = {
194652,
},
["Longevidad rúnica"] = {
194653,
},
["Acumulación de reducción de succión de maná"] = {
194654,
},
["Descomposición rápida"] = {
194662,
250241,
250694,
250696,
250697,
255203,
},
["Ira fantasmal"] = {
194663,
228611,
},
["Viaje espiritual"] = {
194669,
208158,
214147,
214170,
214530,
256697,
368054,
368071,
368793,
368812,
378106,
378107,
},
["Fisura temporal"] = {
194670,
194672,
},
["Entre fuego y llama"] = {
194676,
194677,
},
["Fuego y llama"] = {
194678,
194680,
},
["Bilis hedionda"] = {
194686,
194687,
194688,
208044,
},
["Ataduras de pellejo de guerra"] = {
194695,
194703,
194711,
},
["Cinturón de pellejo de guerra"] = {
194696,
194704,
194716,
},
["Guardahombros de pellejo de guerra"] = {
194697,
194705,
194717,
},
["Pantalones de pellejo de guerra"] = {
194698,
194706,
194712,
},
["Máscara de pellejo de guerra"] = {
194699,
194707,
194713,
},
["Guantes de pellejo de guerra"] = {
194700,
194708,
194714,
},
["Escarpines de pellejo de guerra"] = {
194701,
194709,
194715,
},
["Chaleco de pellejo de guerra"] = {
194702,
194710,
194718,
},
["Ataduras de terrocuero"] = {
194719,
194727,
194787,
},
["Cinturón de terrocuero"] = {
194720,
194728,
194788,
},
["Guardahombros de terrocuero"] = {
194721,
194729,
194789,
},
["Pantalones de terrocuero"] = {
194722,
194730,
194786,
},
["Máscara de terrocuero"] = {
194723,
194731,
194784,
},
["Guantes de terrocuero"] = {
194724,
194732,
194790,
},
["Escarpines de terrocuero"] = {
194725,
194733,
194785,
},
["Chaleco de terrocuero"] = {
194726,
194734,
194791,
},
["Bandas de vínculo bélico"] = {
194735,
194743,
194751,
},
["Faja de vínculo bélico"] = {
194736,
194744,
194756,
},
["Bufas de vínculo bélico"] = {
194737,
194745,
194757,
},
["Leotardos de vínculo bélico"] = {
194738,
194746,
194752,
},
["Yelmo de guerra de vínculo bélico"] = {
194739,
194747,
194753,
},
["Mandiletes de vínculo bélico"] = {
194740,
194748,
194754,
},
["Botines de vínculo bélico"] = {
194741,
194749,
194755,
},
["Camisote de vínculo bélico"] = {
194742,
194750,
194758,
},
["Bandas de escamas grabadas"] = {
194759,
194767,
194796,
},
["Faja de escamas grabadas"] = {
194760,
194768,
194797,
},
["Bufas de escamas grabadas"] = {
194761,
194769,
194798,
},
["Leotardos de escamas grabadas"] = {
194762,
194770,
194792,
},
["Yelmo de guerra de escamas grabadas"] = {
194763,
194771,
194794,
},
["Mandiletes de escamas grabadas"] = {
194764,
194772,
194799,
},
["Botines de escamas grabadas"] = {
194765,
194773,
194793,
},
["Camisote de escamas grabadas"] = {
194766,
194774,
194795,
},
["Aro en llamas"] = {
194775,
213325,
},
["Cama de cuero para mascotas"] = {
194776,
},
["Correa de cuero para mascotas"] = {
194778,
213314,
445569,
},
["Confidente de cuero"] = {
194779,
},
["Arnés para montar cuernoviejos"] = {
194780,
},
["Madre de diablillos"] = {
194806,
},
["Colmillo de Hocicogris"] = {
194807,
},
["Lista de recetas: botas de las Islas Abruptas"] = {
194813,
},
["Drelanim Susurravientos"] = {
194814,
194816,
205733,
205737,
205738,
},
["Técnica de desuello: cuero de Petrapiel (Rango 1)"] = {
194817,
},
["Técnica de desuello: cuero de Petrapiel (Rango 2)"] = {
194818,
},
["Técnica de desuello: cuero de Petrapiel (Rango 3)"] = {
194819,
},
["Técnica de desuello: escama tormentosa (Rango 1)"] = {
194820,
},
["Técnica de desuello: escama tormentosa (Rango 2)"] = {
194821,
},
["Técnica de desuello: escama tormentosa (Rango 3)"] = {
194822,
},
["Técnica de desuello: pellejo vil (Rango 1)"] = {
194823,
},
["Técnica de desuello: pellejo vil (Rango 2)"] = {
194824,
},
["Técnica de desuello: pellejo vil (Rango 3)"] = {
194825,
},
["Técnica de desuello: diente sin romper"] = {
194826,
},
["Técnica de desuello: garra sin romper"] = {
194827,
},
["Técnica de desuello: carnicería de la Legión"] = {
194828,
},
["Técnica de desuello: destripamiento de la Legión"] = {
194829,
},
["Receta: chaleco de pellejo de guerra"] = {
194830,
},
["Exhumar"] = {
194837,
},
["Tormenta de huesos"] = {
194844,
196528,
196545,
264700,
273384,
285267,
285268,
285269,
300667,
315178,
315180,
315543,
320196,
320197,
331223,
331224,
332567,
357480,
400413,
1256874,
1256876,
1305698,
1305699,
1305764,
1305765,
},
["Trampa de energía"] = {
194845,
194848,
194863,
194867,
},
["Iniciar gesta"] = {
194854,
195504,
199359,
199362,
200171,
200172,
200213,
200224,
200574,
201617,
201618,
202500,
202501,
203241,
203243,
215653,
218015,
232169,
233202,
292027,
389597,
389621,
397735,
401289,
405490,
412898,
1293798,
},
["Granada de fuego de dragón"] = {
194855,
194858,
},
["Conflagración de fuego de dragón"] = {
194859,
},
["Lista de recetas: armadura de pellejo de guerra"] = {
194862,
},
["¡Saltar!"] = {
194864,
194874,
194908,
194934,
194944,
194950,
207917,
207923,
207925,
207926,
},
["Flecha tóxica"] = {
194868,
},
["Controlador de succión de maná"] = {
194869,
194870,
},
["Conversación con Ritssyn 01"] = {
194876,
},
["Garfas heladas"] = {
194878,
194879,
241267,
},
["Invocar drógbar para la misión del tambor"] = {
194889,
},
["Receta: armadura de vínculo bélico"] = {
194891,
},
["Receta: camisote de vínculo bélico"] = {
194892,
},
["Gestar muñeco"] = {
194894,
},
["Aullido entorpecedor"] = {
194896,
},
["Receta: yelmos de las Islas Abruptas"] = {
194898,
},
["A ras de suelo"] = {
194899,
},
["Flecha oscura"] = {
194900,
194943,
443605,
443617,
448569,
448571,
},
["Nivel aumentado: aprendiz"] = {
194901,
},
["Poseer bestia vil"] = {
194903,
},
["Aura de tambor 3"] = {
194906,
},
["Sin remordimientos"] = {
194910,
1266328,
},
["Vientos cortantes"] = {
194911,
289625,
314132,
314134,
328541,
389874,
391113,
391114,
391116,
391731,
391741,
397037,
433082,
433084,
433088,
433089,
433102,
433104,
433105,
433184,
433185,
433186,
435232,
435233,
435234,
435235,
435237,
435241,
435243,
435244,
435245,
435246,
435247,
435248,
435249,
435250,
435251,
435252,
435253,
435254,
1217407,
1217408,
1217409,
1217410,
1217411,
1217412,
1217413,
1248946,
},
["Tormenta inminente"] = {
194912,
211805,
260084,
260086,
260090,
273409,
273412,
273414,
273415,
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
1258587,
1258589,
1258591,
1258592,
1258593,
1258767,
1258768,
1258769,
1258770,
1258771,
1258892,
1264790,
1264791,
1264796,
1284022,
1284023,
1284024,
1284025,
1284026,
1284027,
1284029,
1284030,
1284098,
1288778,
1289077,
1289204,
1289299,
1289333,
},
["Avance glacial"] = {
194913,
195975,
232752,
281491,
391892,
394500,
},
["Todos servirán"] = {
194916,
},
["Pústulas pestilentes"] = {
194917,
220211,
},
["Armarruna contagiada"] = {
194918,
195758,
},
["Entereza ligada al hielo mejorada"] = {
194920,
},
["Provocar a los guardias"] = {
194923,
194967,
194968,
},
["Más allá de las puertas"] = {
194926,
},
["Secretos viles: Elección - Devastación/Venganza"] = {
194938,
},
["Secretos viles: Especialización Devastación elegida"] = {
194939,
},
["Secretos viles: Especialización Venganza elegida"] = {
194940,
},
["Dominancia desencadenada"] = {
194947,
245058,
245061,
},
["Receta: guardahombros de pellejo de guerra"] = {
194948,
},
["Lista de recetas: peletería de Monte Alto"] = {
194952,
},
["Genn provoca al guardia del Terror 04"] = {
194954,
},
["Genn provoca al guardia del Terror 01"] = {
194955,
},
["Nivel aumentado: oficial"] = {
194957,
},
["Traidor"] = {
194958,
},
["Lista de recetas: peletería de Azsuna"] = {
194959,
},
["Ecos de almas"] = {
194960,
194966,
194969,
194981,
330462,
},
["Camino del deber de Ashran"] = {
194961,
},
["Nivel aumentado: experto"] = {
194962,
},
["Receta: bufas de vínculo bélico"] = {
194965,
},
["Receta: chaleco de pellejo de guerra (Rango 2)"] = {
194976,
},
["Vrykul caído"] = {
194988,
203038,
203058,
},
["Trampa vil"] = {
194990,
194991,
214735,
214806,
254943,
},
["¡Grita \"devastación\" y suelta a los Illidari!: Allari instruida"] = {
194996,
},
["Lista de recetas: peletería avanzada de Monte Alto"] = {
194997,
},
["Lista de recetas: peletería avanzada de Azsuna"] = {
195003,
},
["Teletransporte a segundo"] = {
195009,
},
["Chi - Teletransporte a primero"] = {
195010,
},
["Teletransporte a tercero"] = {
195012,
},
["¡Grita \"devastación\" y suelta a los Illidari!: Cyana instruida"] = {
195019,
},
["¡Grita \"devastación\" y suelta a los Illidari!: Kayn instruido"] = {
195020,
},
["¡Grita \"devastación\" y suelta a los Illidari!: Kor'vas instruida"] = {
195021,
},
["¡Grita \"devastación\" y suelta a los Illidari!: Mannethrel instruido"] = {
195022,
},
["Sello temporal"] = {
195023,
},
["Ascensión de Mayla"] = {
195026,
},
["Nube de humo vaporosa"] = {
195027,
},
["Piloto de trituradora"] = {
195029,
},
["Golpe desafiante"] = {
195031,
195033,
195035,
195036,
195038,
224473,
260040,
},
["Nivel de radiación"] = {
195034,
},
["Aguas rejuvenecedoras"] = {
195043,
195046,
195060,
267602,
267606,
300557,
},
["Invocar a Zinnin"] = {
195044,
195045,
},
["Arañazo aterrador"] = {
195047,
},
["Teletransporte de salida de Navarrogg"] = {
195048,
},
["Larvas cavadoras"] = {
195049,
},
["Mirada flamante"] = {
195051,
195054,
195058,
195061,
210156,
210157,
210160,
210161,
235826,
235828,
235829,
235831,
253990,
253991,
253993,
253994,
},
["Acitvador de babahierba"] = {
195053,
206943,
},
["Marcar babahierba"] = {
195055,
},
["Llamada de las Hojas de Guerra"] = {
195057,
195151,
195154,
208338,
208464,
},
["Invocar a Jubeka"] = {
195065,
195066,
},
["Invocar a Shinfel"] = {
195067,
195068,
},
["Asumir liderazgo del Anillo de la Tierra"] = {
195070,
},
["Liberar a Kayn y a Altruis"] = {
195075,
},
["Orden del Anillo de la Tierra"] = {
195078,
},
["Transformación de gnomo"] = {
195086,
},
["Tromba de putrefacción"] = {
195087,
195088,
},
["Saludo de la enfermera Yang"] = {
195089,
195090,
},
["Destruir cosechador de almas"] = {
195091,
},
["Crear receta de peletería"] = {
195093,
},
["Tajo de coral"] = {
195094,
},
["Lista de recetas: peletería artesana de Monte Alto"] = {
195098,
},
["De vigilancia: de vuelta al campamento"] = {
195100,
},
["Lista de recetas: peletería artesana de Azsuna"] = {
195101,
},
["Colocar alijo de defensor"] = {
195102,
},
["Sombra de Xavius"] = {
195106,
208728,
209014,
},
["Visión del martillo"] = {
195111,
},
["Visión de esperanza"] = {
195117,
},
["Reparar núcleo"] = {
195130,
},
["Marca de los Aldrachi"] = {
195131,
},
["Invocar espíritus de la tierra"] = {
195132,
195134,
},
["La invasión de Niskara: abandonar misión"] = {
195133,
},
["Conversación de Wrathion"] = {
195135,
195766,
},
["Invocar nube roja"] = {
195136,
},
["Llamar a los Piedra Lóbrega"] = {
195144,
195145,
},
["Llamar a los Cuerno del Cielo"] = {
195146,
195148,
},
["Llamar a los Crin de Río"] = {
195149,
195150,
},
["Detén el bombardeo: Misil de defensa de resguardo demoníaco 01"] = {
195153,
},
["Crear objeto - Pellejo de Aullahielo"] = {
195157,
},
["Crear objeto - Pellejo de Occu'thar"] = {
195158,
},
["Crear objeto - Pellejo de Horridonte"] = {
195159,
},
["Crear objeto - Pellejo de Fenryr"] = {
195160,
},
["Crear objeto - Escama de Drakol'nir"] = {
195161,
},
["Crear objeto - Escama de Rencor Abisal"] = {
195162,
},
["Crear objeto - Escama de Sartharion"] = {
195163,
},
["Crear objeto - Escama de Garalon"] = {
195164,
},
["Crear objeto - Escama de Serpentrix"] = {
195165,
},
["Crear objeto - Escama de hipogrifo enorme"] = {
195166,
},
["Poza arremolinada"] = {
195167,
},
["Secuelas"] = {
195170,
202145,
1239041,
1239044,
},
["Sombrero de pirata"] = {
195175,
195184,
195208,
195209,
240354,
252046,
257086,
258160,
272859,
283236,
344769,
},
["Tridente Sashj'tar"] = {
195179,
195186,
},
["Rasgamédulas"] = {
195182,
290541,
290558,
316746,
},
["Hablar con cautivo naufragado"] = {
195183,
},
["Contramedida"] = {
195189,
1298988,
},
["Chorro acuático"] = {
195212,
195217,
196027,
254172,
254173,
254175,
},
["Activar contramedidas"] = {
195213,
196169,
200364,
},
["Parche ocular"] = {
195219,
},
["Látigo de tormenta"] = {
195222,
207835,
213430,
},
["Congelar sala"] = {
195227,
198229,
},
["Fingir muerte permanente (quemado, aturdir, imposible de rastrear, no interactuable, inmune)"] = {
195230,
},
["Aparece Helya"] = {
195231,
},
["Almas consumidas"] = {
195233,
},
["Invocar aguas"] = {
195234,
},
["Agallas afiladas"] = {
195240,
},
["Receta: aro en llamas"] = {
195241,
},
["Almas reunidas"] = {
195242,
254974,
},
["Pies livianos"] = {
195244,
199401,
199407,
},
["Burbuja aprisionadora"] = {
195253,
},
["Guadaña espiral"] = {
195254,
196517,
},
["Cuchillo de desuello de madre"] = {
195258,
195260,
},
["Invocaciones de la archimaga Modera"] = {
195264,
},
["Cielos oscuros"] = {
195265,
},
["Arte de muerte"] = {
195266,
},
["Poder de las mil grullas"] = {
195269,
},
["Entrar en remolino"] = {
195271,
196756,
},
["Armadura reforzada"] = {
195282,
212277,
232046,
232244,
253084,
267279,
},
["Buena racha"] = {
195283,
1224108,
1224110,
},
["Invocar a Kor'vas Sangrespina"] = {
195286,
},
["Invocar a Kayn Furia del Sol"] = {
195287,
222951,
},
["Puños del viento"] = {
195291,
},
["Caricia de la Muerte"] = {
195292,
282128,
290540,
290557,
391877,
391885,
},
["Grito debilitante"] = {
195293,
219053,
258128,
},
["Buen karma"] = {
195295,
195312,
195318,
280195,
285594,
},
["Entrar en remolino superior"] = {
195296,
},
["Foco espiritual"] = {
195298,
280197,
},
["Transferir poder"] = {
195300,
195321,
395342,
},
["Proyección Arcana"] = {
195301,
225212,
303674,
1303983,
},
["Remolino de agua"] = {
195309,
},
["Salto de Erasmus"] = {
195310,
},
["Receta: arnés para montar de cuero"] = {
195314,
},
["Caricia helada"] = {
195315,
},
["Edad de hielo"] = {
195317,
},
["Suéltalo"] = {
195322,
212378,
212416,
},
["Purgar Marchitos"] = {
195325,
197242,
},
["Lista de recetas: peletería vil"] = {
195326,
},
["Defensor de los débiles"] = {
195329,
195330,
},
["Forjado por demonios"] = {
195333,
},
["Llamada del artefacto"] = {
195343,
},
["Llamada de cristal"] = {
195344,
},
["Venas congeladas"] = {
195345,
},
["Ampolla"] = {
195346,
396962,
431969,
},
["Claridad de pensamiento"] = {
195351,
},
["La tormenta arrecia"] = {
195352,
},
["Escudo de Alodi"] = {
195354,
},
["Formación de orden de magos"] = {
195356,
},
["Juramento del Clarividente"] = {
195359,
381785,
381786,
},
["Pilotar avión"] = {
195361,
},
["Energía de la Fuente de la Noche"] = {
195362,
214571,
214572,
214577,
},
["Furia iracunda"] = {
195363,
197156,
222266,
391078,
451327,
463457,
},
["Cancelar Pilotar avión"] = {
195364,
},
["Ondín fétido"] = {
195368,
},
["Aventurero Hojacardo"] = {
195369,
},
["Gatito de sable resucitado"] = {
195370,
},
["Burbuja periódica"] = {
195375,
},
["Hablar con los espíritus de agua"] = {
195376,
},
["Vinculador de luz Ley"] = {
195379,
},
["Murky es amistoso con los múrlocs"] = {
195382,
},
["Vinculador de luz Ley - Rojo"] = {
195384,
},
["Vinculador de luz Ley - Naranja"] = {
195385,
},
["Favor de torneo"] = {
195386,
},
["Golpes amortiguados"] = {
195389,
},
["Engendrar demonios"] = {
195390,
},
["Ajustador"] = {
195391,
214626,
},
["Ráfaga huracanada"] = {
195399,
195403,
356335,
},
["Retirada de las Sombras"] = {
195402,
196625,
},
["Abalorio JcJ de mercenario"] = {
195405,
},
["Alardear en el torneo"] = {
195407,
},
["Canalizar magia"] = {
195417,
195421,
196658,
196660,
196676,
196706,
196711,
196715,
200274,
200447,
},
["Negación de servicio"] = {
195431,
195437,
},
["Prisión rúnica"] = {
195442,
195464,
},
["Helado hasta la médula"] = {
195446,
195448,
288980,
338325,
},
["Disiparse"] = {
195450,
198589,
202818,
202819,
212800,
292222,
},
["Hoja de la noche"] = {
195452,
203867,
222018,
224991,
},
["Efectos de vara de Secstosentido"] = {
195461,
},
["Crédito del comienzo del ladrón Hojacardo"] = {
195468,
},
["Desplegar cofre atrapado"] = {
195470,
},
["Baba abrasiva"] = {
195473,
},
["Runa destrozada"] = {
195474,
195493,
198962,
228391,
277486,
},
["Soy un arpón"] = {
195476,
},
["Abandonar vehículo de Murky"] = {
195477,
231127,
},
["Condición para abandonar el vehículo de Murky"] = {
195478,
231161,
},
["Energía y vigor"] = {
195483,
195488,
195497,
},
["Una arqueta no tan inocente"] = {
195484,
},
["Trampa de arqueta desarmada"] = {
195492,
},
["Invocar arañas"] = {
195494,
197408,
},
["Broche de plata gilneano"] = {
195498,
},
["Pantoque especial"] = {
195499,
195500,
195502,
},
["Bloquear cámara"] = {
195501,
},
["Mecha corta"] = {
195505,
196326,
473115,
473117,
473119,
},
["Hacha de hoja afilada"] = {
195506,
195508,
},
["Heridas corruptas"] = {
195507,
205631,
},
["Disfraz de Hojacardo"] = {
195509,
},
["¡EYECTAR!"] = {
195510,
},
["Comienza la invasión: Lanzar gujas"] = {
195514,
},
["Desgarre oscuro"] = {
195520,
},
["Montar en caballito de mar Sashj'tar"] = {
195527,
},
["Tormenta huracanada"] = {
195531,
195538,
},
["El sol congelado"] = {
195532,
195533,
195536,
},
["Invocar murciélago vil vampírico"] = {
195537,
},
["Hachazo salvaje"] = {
195540,
},
["Minitótem de la Pesadilla"] = {
195545,
},
["Teletransporte a Corona de Hielo"] = {
195549,
},
["Desaparición del Consejo"] = {
195550,
196044,
},
["Reaparición del Consejo"] = {
195551,
196045,
},
["Nobundo está en movimiento"] = {
195552,
},
["Invocar portal de mago"] = {
195555,
},
["Un débil miedo"] = {
195556,
},
["Prerrequisito de fase"] = {
195557,
196043,
199195,
199876,
200488,
219076,
228629,
255080,
259785,
261016,
261927,
263954,
},
["Martillo de justicia suprema"] = {
195558,
195583,
},
["Renovación interior"] = {
195559,
195606,
},
["Nube de fuego"] = {
195560,
195566,
},
["Picoteo cegador"] = {
195561,
233400,
258822,
291399,
394746,
},
["Crema de cacahuete y mermelada"] = {
195562,
},
["Desterrado"] = {
195564,
},
["Cerrando portal"] = {
195570,
195572,
342311,
418521,
},
["Machaque hediondo"] = {
195571,
253987,
},
["Machaque asfixiante"] = {
195575,
},
["Remolino de bruma"] = {
195576,
195577,
},
["Lanza fantasma"] = {
195579,
},
["Lanza de los Malditos"] = {
195580,
},
["Mordisco infernal"] = {
195581,
198603,
},
["Embestida fantasma"] = {
195582,
},
["Barril incandescente"] = {
195586,
195598,
195603,
},
["Traslación ígnea"] = {
195590,
195631,
195632,
195669,
},
["Carámbano negro"] = {
195600,
195609,
195611,
},
["Abrir portal de la Legión"] = {
195604,
},
["Forzar medallón de mercenario"] = {
195607,
},
["Crear cajón de armaduras de malla"] = {
195614,
},
["Hielo negro"] = {
195615,
},
["Montura de mercenario"] = {
195616,
195714,
195715,
195716,
195717,
195718,
195719,
195721,
195722,
195723,
195725,
195729,
195730,
261409,
261410,
261411,
261412,
281140,
281141,
},
["Conversación 01 del recuerdo"] = {
195623,
},
["Cancelar viaje espiritual"] = {
195624,
256704,
},
["Portal de la Pesadilla de bolsillo periódico"] = {
195626,
},
["Oportunidad"] = {
195627,
279876,
473192,
1254567,
},
["Púgil esquivo"] = {
195630,
},
["Tesoro trucado"] = {
195633,
},
["Fuegos artificiales para trampa de tesoro"] = {
195634,
},
["Historia de una ida y una vuelta"] = {
195639,
},
["Arqueta desarmada"] = {
195641,
},
["Aparición de polvo"] = {
195642,
242050,
246559,
262758,
262845,
319737,
322346,
322910,
},
["Cancelar aura de Nobundo"] = {
195648,
},
["Tesoro sin fin"] = {
195649,
},
["Viento cruzado"] = {
195650,
195651,
195653,
196061,
196062,
209867,
209868,
216748,
216749,
388369,
388398,
388401,
388407,
388410,
388988,
},
["Siguiente arqueta"] = {
195654,
195664,
195665,
195666,
195667,
195668,
195671,
195674,
195675,
},
["Memoria de convergencia"] = {
195655,
},
["Final del tesoro"] = {
195663,
},
["Activador de portal"] = {
195670,
},
["Tambor alto"] = {
195672,
206155,
206159,
},
["Cuernos afilados"] = {
195673,
},
["Invocar Oculus Vistallama cosmético"] = {
195678,
},
["Gusanos de sangre"] = {
195679,
197531,
198494,
282157,
},
["Última arqueta"] = {
195680,
},
["Tambor medio"] = {
195681,
206156,
},
["Resplandor ardiente"] = {
195682,
195688,
195703,
},
["Tambor bajo"] = {
195685,
},
["Tambor inferior"] = {
195686,
},
["Aura de tambor inferior"] = {
195687,
},
["Aura de tambor bajo"] = {
195689,
},
["Aura de tambor medio"] = {
195690,
},
["Aura de tambor alto"] = {
195691,
},
["Desplegar tesoro sin fin"] = {
195692,
},
["Aura de salto de tambor"] = {
195695,
195698,
},
["Ascensión vil"] = {
195697,
195705,
},
["¡En pie!"] = {
195699,
},
["Invocar manifestación de furia"] = {
195700,
},
["Encontrar alimaña"] = {
195702,
},
["Alimaña encontrada"] = {
195704,
},
["Visión del aspecto verde"] = {
195708,
},
["Medallón honorable"] = {
195710,
},
["Invocar a Lohfal Pellejo de Río"] = {
195711,
},
["Garras salvajes"] = {
195720,
253984,
369157,
369160,
},
["Magulladura salvaje"] = {
195724,
270121,
275086,
1303481,
1303488,
1303490,
},
["Elegido de Sargeras"] = {
195734,
195735,
197436,
},
["Niebla volumétrica de las Sombras"] = {
195741,
},
["Haz rosa"] = {
195743,
},
["Invocar a Halewa Brisela"] = {
195749,
},
["Invocar muñeca desgastada"] = {
195753,
},
["Invocar a Garuu Cola de Piedra"] = {
195754,
},
["Vínculo eterno"] = {
195755,
1297317,
1297320,
1297326,
1303519,
1303523,
},
["Examinando cuerpo"] = {
195759,
},
["Discos titánicos"] = {
195762,
195763,
},
["Explosión de purificación"] = {
195764,
195770,
218842,
},
["Activar orbe guardián"] = {
195765,
},
["Orbe titánico cosmético"] = {
195768,
},
["Reducción de poder de vorágine"] = {
195769,
},
["Vínculos viles"] = {
195772,
195773,
226351,
},
["Presencia Plumalunar"] = {
195775,
},
["Fiebre Plumalunar"] = {
195776,
},
["Invocar estatua Plumalunar"] = {
195782,
},
["Lágrimas desconsoladas"] = {
195784,
195786,
195787,
},
["Tajo ardiente"] = {
195789,
204669,
204694,
270368,
},
["Cuarentena"] = {
195791,
195804,
195808,
195820,
195846,
},
["Vientos susurrantes hablan al jugador"] = {
195798,
},
["Matriz de defensa forjada con luz"] = {
195799,
195807,
195811,
195824,
},
["Pluma de lechúcico lunar"] = {
195802,
},
["Invocar a Torgrul"] = {
195803,
},
["Muda de plumas de lechúcico lunar"] = {
195805,
},
["Favor de oteador"] = {
195806,
},
["Ganzúa con joyas"] = {
195809,
195881,
},
["Me siento lechúcico"] = {
195810,
},
["Cristal corpus"] = {
195814,
},
["Lechuzado por la fiebre"] = {
195816,
},
["Centinela forjado con luz"] = {
195822,
},
["Romper Cuarentena"] = {
195826,
},
["Contagio de fiebre Plumalunar"] = {
195837,
},
["Riendas de portal"] = {
195847,
},
["Ámbar intenso mortal"] = {
195848,
},
["Azsunita rápida"] = {
195849,
},
["Piedra celestial versátil"] = {
195850,
},
["Ópalo de reina maestro"] = {
195851,
},
["Ojo de la profecía mortal"] = {
195852,
},
["Albaluz rápido"] = {
195853,
},
["Zafiro versátil de La Vorágine"] = {
195854,
},
["Rubí sombrío maestro"] = {
195855,
},
["Anillo de ámbar intenso"] = {
195856,
195902,
195923,
},
["Aro de piedra celestial"] = {
195857,
195903,
195924,
},
["Aro de azsunita"] = {
195858,
195904,
195925,
},
["Colgante de ámbar intenso"] = {
195859,
195905,
195926,
},
["Colgante de piedra celestial"] = {
195860,
195906,
195927,
},
["Colgante de azsunita"] = {
195861,
195907,
195928,
},
["Sortija profética"] = {
195862,
195908,
195929,
},
["Sortija de La Vorágine"] = {
195863,
195909,
195930,
},
["Sortija de albaluz"] = {
195864,
195910,
195931,
},
["Colgante de rubí sombrío hechicero"] = {
195865,
195911,
195932,
},
["Medallón de albaluz bendito"] = {
195866,
195912,
195933,
},
["Gargantilla de pandemonita retorcida"] = {
195867,
195913,
195934,
},
["Colgante de rubí sombrío sutil"] = {
195868,
195914,
195935,
},
["Collar tranquilo de profecía"] = {
195869,
195915,
195936,
},
["Gargantilla de pandemonita vengativa"] = {
195870,
195916,
195937,
},
["Amuleto de La Vorágine nemoroso"] = {
195871,
195917,
195938,
},
["Collar intrépido de profecía"] = {
195872,
195918,
195939,
},
["Amuleto de La Vorágine antiguo"] = {
195873,
195919,
195940,
},
["Medallón de albaluz recto"] = {
195874,
195920,
195941,
},
["Gorjal de piedra furia enfurecida"] = {
195875,
195921,
195942,
},
["Gorjal de piedra furia macabro"] = {
195876,
195922,
195943,
},
["Ojo del sable"] = {
195877,
},
["Ojo del sable de fuerza"] = {
195878,
},
["Ojo del sable de agilidad"] = {
195879,
},
["Ojo del sable de intelecto"] = {
195880,
},
["JewelCraft"] = {
195882,
196067,
},
["Piedra parlante"] = {
195883,
},
["Niebla mística"] = {
195886,
196026,
},
["Aura de guardián de transición de Thalyssra"] = {
195888,
228954,
},
["Mapa de misión"] = {
195894,
},
["Adaptado"] = {
195901,
336139,
},
["Llamada de sangre"] = {
195947,
195959,
203381,
203405,
203452,
},
["Camino de las hojas de Elothir"] = {
195948,
},
["Camino de Elothir"] = {
195949,
},
["Bloque de Escarcha"] = {
195962,
},
["Vulpes de la niebla pasivo"] = {
195974,
},
["Martillo de herrero"] = {
195978,
389594,
},
["Hielo frágil"] = {
195983,
201155,
},
["Carga espectral"] = {
195986,
195996,
197852,
197853,
227365,
227367,
227587,
227645,
288959,
288960,
306818,
306822,
306823,
329753,
329757,
},
["Amigo de los bolsillos"] = {
195991,
},
["Correctivo para amigos de los bolsillos"] = {
195994,
},
["Pícaro auténtico"] = {
196000,
196001,
},
["Cazador de demonios: hechizo inicial"] = {
196002,
228520,
298915,
},
["La invasión de Niskara: Ver MO de fase del Martillo Vil"] = {
196003,
},
["Choque de roca de llamas"] = {
196011,
},
["Coger a Felo'melorn"] = {
196020,
196021,
196022,
},
["Felo'melorn"] = {
196023,
},
["Elixir de Cantapluma"] = {
196046,
},
["Protocolo de supresión"] = {
196047,
196068,
196070,
196072,
196074,
196213,
245276,
},
["Interactuar: Fjolrik"] = {
196048,
203190,
},
["Interactuar: Stokalfr"] = {
196049,
203198,
},
["Reflejo exacto de PDF"] = {
196050,
},
["Crear escama de dragón azul"] = {
196054,
},
["Salto doble"] = {
196055,
205354,
371587,
396850,
396853,
404605,
404606,
},
["Recuerdo de Huln: desmayo prolongado"] = {
196056,
},
["Receta: camisote de vínculo bélico (Rango 2)"] = {
196065,
},
["Reuniendo riscoespinas"] = {
196069,
},
["Acechador vil"] = {
196075,
196077,
},
["Llamar almas"] = {
196078,
196925,
},
["Patadas de tornado"] = {
196082,
261683,
},
["Descender a Infralar"] = {
196083,
207282,
},
["Explosión de portal"] = {
196084,
231916,
235046,
},
["Fuerza purificadora"] = {
196088,
196115,
268286,
},
["Consumir amigo de los bolsillo"] = {
196089,
},
["Nota de Kel'danath 01-02"] = {
196091,
},
["Nota de Kel'danath 03"] = {
196092,
},
["Teletransporte a Gruta Piedra Lóbrega"] = {
196094,
196095,
},
["Sujetando caldera drógbar"] = {
196096,
},
["Retorcerse de agonía"] = {
196102,
},
["Corrupción absoluta"] = {
196103,
260997,
},
["Contagio"] = {
196105,
267242,
337959,
337961,
453096,
},
["¡Mrrglrr!"] = {
196107,
196108,
},
["Pinzas dentadas"] = {
196111,
286673,
286674,
},
["Inspeccionando el diario"] = {
196117,
},
["Barrido mutilador"] = {
196122,
275090,
},
["Garras ardientes"] = {
196126,
401325,
401327,
401330,
401339,
403120,
417928,
424646,
1253519,
1253520,
1253521,
},
["Pulverizar arena"] = {
196127,
196129,
},
["Azote de Ogrópolis"] = {
196130,
},
["Montón de tambores del trueno"] = {
196131,
},
["Crédito de círculo de tambores del trueno"] = {
196132,
},
["Aluvión de la marea"] = {
196133,
196135,
},
["Asalto a la Fundición"] = {
196134,
},
["Creación de runas inestable"] = {
196136,
},
["Rompedor Roca Negra"] = {
196138,
},
["Arenas cegadoras"] = {
196154,
},
["Reconocimiento de la Crematoria"] = {
196163,
196168,
196193,
196212,
196323,
196324,
},
["Agazapamiento canalizado"] = {
196167,
},
["Nota de Kel'danath 04"] = {
196172,
},
["Nota de Kel'danath 07"] = {
196173,
},
["Caparazón blindado"] = {
196175,
},
["Invocar guardián - Taldranis"] = {
196176,
},
["Mantener invocación de guardián - Taldranis"] = {
196177,
},
["Metralla de caparazón blindado"] = {
196183,
},
["Tomando el control"] = {
196184,
203269,
203438,
203442,
203459,
1220421,
1231305,
1232586,
},
["Hechizo de cobertura de nota de Kel'danath"] = {
196185,
},
["Garfas ensangrentadas"] = {
196189,
239543,
239545,
},
["Saltar desde el puente"] = {
196191,
},
["Destierro fingido"] = {
196192,
},
["Suspiro atronador"] = {
196198,
},
["Garras apaleadoras"] = {
196201,
196203,
},
["Rasgar el espacio-tiempo"] = {
196204,
},
["Volver a invocar al Consejo"] = {
196205,
},
["Maestro del desastre"] = {
196211,
},
["Inestabilidad caótica"] = {
196217,
},
["Conversación: refugiados Crin de Río 001"] = {
196219,
},
["Hoja impetuosa"] = {
196220,
196221,
},
["Siembra de semillas"] = {
196226,
},
["Llamas residuales"] = {
196227,
411894,
411895,
411896,
},
["Efecto invocado"] = {
196229,
199249,
238424,
},
["Robo de almas"] = {
196234,
196236,
},
["Trono de mando"] = {
196235,
196288,
196404,
},
["Cura de la Naturaleza mejorada"] = {
196240,
392378,
},
["Conversación: civiles Tótem Sangriento 001"] = {
196241,
},
["Limpiar mejorado"] = {
196248,
393024,
},
["Purificar espíritu mejorado"] = {
196250,
383016,
},
["Invocar maestra de la miseria"] = {
196251,
202726,
},
["Invocar guardia lúgubre"] = {
196252,
202728,
},
["Limpiar alma"] = {
196257,
},
["Fuego desde el cielo"] = {
196258,
},
["Cura natural"] = {
196259,
},
["Depuración doble"] = {
196260,
},
["Depuración rápida"] = {
196261,
},
["Vigor profano"] = {
196263,
428921,
},
["Reconocimiento de G'Hanir"] = {
196265,
196266,
},
["Lanzamiento de manzana"] = {
196267,
196268,
},
["Inspiración sombría"] = {
196269,
196606,
},
["Terracechadores mejorados"] = {
196272,
196275,
},
["Mano de fatalidad"] = {
196283,
},
["Tajo torpe"] = {
196289,
},
["Tempestad caótica"] = {
196290,
196292,
196293,
196294,
196295,
},
["Tormenta enturbiada"] = {
196296,
196298,
196299,
278719,
279513,
279515,
},
["Descarga de demonio"] = {
196300,
264178,
280127,
280381,
403090,
464915,
},
["Devorador de vida"] = {
196301,
215165,
},
["Poder de la tierra"] = {
196302,
},
["Patrón de ojo avizor"] = {
196303,
},
["Lucha eterna"] = {
196304,
196305,
},
["Tajo de cono medio"] = {
196310,
},
["Tajo de cono medio lejano"] = {
196311,
},
["Tajo de cono lejano"] = {
196312,
},
["Garfas lacerantes"] = {
196313,
203578,
},
["Invocar recolector"] = {
196315,
196405,
1231719,
1231720,
1254321,
},
["Cosechar cultivos"] = {
196317,
},
["Colisión en picado"] = {
196319,
},
["Explosión de fénix"] = {
196325,
},
["Fénix renacido"] = {
196327,
205393,
205409,
215773,
215775,
328736,
453123,
1219304,
1219305,
},
["Manjar Vendaval Azur"] = {
196328,
},
["Invocar basilisco muerto del asesino"] = {
196330,
},
["Visita de Magni"] = {
196333,
},
["Rugido del draco"] = {
196335,
},
["Invocar al tipo de la vela"] = {
196337,
},
["Jarabe de Caminamar"] = {
196338,
196344,
206905,
},
["Salir de teletransporte"] = {
196340,
290763,
292712,
362201,
364414,
},
["Abrazo de Zanzil"] = {
196342,
},
["Abrazo doloroso de Zanzil"] = {
196343,
},
["Salto doloroso"] = {
196346,
196348,
196354,
197709,
198095,
198269,
203600,
},
["Hechizo de vinculación"] = {
196347,
264390,
},
["Una visita especial"] = {
196350,
},
["Visita de Eitrigg"] = {
196351,
},
["Confianza en la Luz"] = {
196355,
196356,
},
["Hora de rezar"] = {
196358,
391186,
},
["Depuración desintoxicante"] = {
196365,
196369,
},
["Invocar al tipo de la mina"] = {
196367,
},
["Canal vil"] = {
196368,
213626,
233436,
233446,
234798,
234859,
468600,
},
["Subida de experiencia de santuario de artefactos"] = {
196374,
},
["Pelambre de Petrapiel afeitada"] = {
196375,
},
["Lágrima dolorosa"] = {
196376,
},
["Cuero curtido de Petrapiel"] = {
196379,
},
["Cuerda para arrastrar basilisco"] = {
196380,
},
["Contragolpe Arcano"] = {
196381,
211773,
},
["Forro de cuero de Petrapiel"] = {
196382,
},
["Empeine de cuero de Petrapiel"] = {
196383,
},
["Exterior de bota de Petrapiel"] = {
196384,
},
["Tira de cuero de Petrapiel"] = {
196385,
208615,
},
["Marcar a jugador"] = {
196386,
196389,
220707,
223936,
234666,
235024,
235203,
235577,
241599,
244648,
247496,
250017,
317232,
},
["Pellejo vil afeitado"] = {
196387,
},
["Cuero vil curtido"] = {
196388,
},
["Polvo de basilisco"] = {
196390,
},
["Fingir muerte permanente (no se puede aturdir, imposible de rastrear, inmune)"] = {
196391,
208348,
245302,
246970,
248748,
294598,
311106,
321120,
407682,
413028,
1272763,
},
["Sobrecargar maná"] = {
196392,
296072,
296074,
296075,
299522,
299624,
299875,
299876,
},
["Correa de cuero vil"] = {
196395,
},
["Barda de cuero de Petrapiel"] = {
196397,
196648,
208705,
},
["Sabiduría de las olas"] = {
196398,
196915,
},
["Invocar a Calydus"] = {
196400,
196401,
215979,
},
["Disco de piedra"] = {
196402,
197483,
},
["Milagro divino"] = {
196409,
226277,
},
["Erradicación"] = {
196412,
196414,
224943,
244969,
246408,
249114,
269456,
269484,
1281727,
},
["Luz en la oscuridad"] = {
196415,
471668,
1271817,
1271896,
1271934,
},
["Serenidad inmediata"] = {
196416,
},
["Eliminar rastreo"] = {
196417,
396773,
397589,
397591,
397614,
},
["Reverencia"] = {
196418,
219874,
},
["Concentración en la Luz"] = {
196419,
210979,
210980,
},
["Camino del Sol"] = {
196420,
},
["Comprobando el pulso"] = {
196421,
244630,
287942,
},
["Sacrificio eterno"] = {
196423,
},
["La batalla de Mesa Velonieve"] = {
196424,
},
["Base de bota de Petrapiel"] = {
196425,
},
["Crédito posterior del tío de la vela"] = {
196426,
},
["Botas de Petrapiel robustas"] = {
196427,
},
["Máscara de pellejo de guerra férrea"] = {
196428,
},
["Palabras de sanación"] = {
196430,
},
["Eliminar escritos"] = {
196431,
196433,
196435,
196436,
},
["Guía Sagrada"] = {
196434,
},
["Guardianes de la Luz"] = {
196437,
196463,
},
["Furia de las llamas"] = {
196438,
},
["Cama de cuero de Petrapiel"] = {
196442,
},
["Receta: cama de mascotas"] = {
196443,
},
["Receta: correa de mascotas"] = {
196445,
},
["Garrafilada"] = {
196446,
},
["Canalizar fuego demoníaco"] = {
196447,
196448,
196449,
224322,
281362,
409889,
409890,
1217771,
1217786,
1217787,
},
["Helya"] = {
196450,
196522,
197022,
197067,
197088,
197710,
197717,
197734,
198180,
201126,
228546,
228772,
228778,
228847,
231269,
232229,
232230,
234204,
234205,
243200,
},
["Cuerno de escudero de plata"] = {
196454,
},
["Brazales de pellejo vil"] = {
196456,
},
["Puño de cuero vil"] = {
196457,
},
["Presteza del viento"] = {
196458,
},
["Lanzamiento de asedio"] = {
196459,
196465,
},
["Poder latente"] = {
196461,
196541,
196573,
197284,
197285,
197286,
197287,
197288,
197289,
197290,
197291,
197292,
197293,
197294,
197295,
197296,
197297,
197298,
197299,
197300,
197301,
197302,
197303,
197304,
197305,
197306,
197307,
197308,
197309,
197310,
197311,
197312,
197313,
197314,
197315,
197316,
197317,
197318,
197319,
},
["Testera de Petrapiel"] = {
196467,
},
["Capizana de Petrapiel"] = {
196468,
},
["Jirel de Petrapiel"] = {
196469,
},
["Vasija de cristal violeta"] = {
196470,
},
["Talismán de piedra Ley inerte"] = {
196471,
},
["Vial de vinomudo"] = {
196472,
},
["Tapiz de los Altonato anterior a la guerra"] = {
196473,
},
["Abridor de cartas de noble"] = {
196474,
},
["Tambor de senda"] = {
196475,
},
["Anzuelo de hueso de alce"] = {
196476,
},
["Piropiedra alisada a mano"] = {
196477,
},
["Pulegemas drógbar"] = {
196478,
},
["Arco de madera de piedra"] = {
196479,
},
["Taza de diablillo"] = {
196480,
},
["Crónica de piel despellejada"] = {
196481,
},
["Abisal deforme"] = {
196482,
},
["Orbe de caos interior"] = {
196483,
},
["Camisote Dientejauría"] = {
196484,
},
["Forzar peletería"] = {
196485,
},
["Renovación purificada"] = {
196487,
196488,
},
["Plegarias santificadas"] = {
196489,
196490,
},
["Burbuja Sashj'tar"] = {
196491,
},
["Renovar la fe"] = {
196492,
196529,
196532,
210994,
},
["Perforar burbuja Sashj'tar"] = {
196494,
},
["Salto voraz"] = {
196495,
196496,
196497,
197549,
197556,
197558,
197560,
200115,
215662,
221324,
221325,
253605,
459751,
459753,
462027,
1285744,
1285746,
1285791,
},
["Tierra inquieta"] = {
196498,
366102,
366104,
366111,
366114,
366115,
395559,
395560,
395561,
395562,
395563,
395565,
},
["Comunión con la tierra"] = {
196505,
},
["Obligar al jugador a entrar en comunión con la tierra"] = {
196507,
},
["Frenesí de garras"] = {
196512,
213735,
213736,
283067,
283072,
467021,
},
["Vinculación mágica"] = {
196515,
},
["Invocar enfoque de luz estelar"] = {
196521,
},
["Detención de demonios: misión completada"] = {
196523,
},
["Baliza de luz estelar"] = {
196525,
196531,
196535,
196554,
196572,
},
["Trampa del celador"] = {
196533,
196544,
196579,
196580,
196584,
196585,
226093,
226098,
226099,
227215,
227216,
228624,
},
["Salvar a los caídos"] = {
196537,
196539,
196547,
196548,
196551,
},
["Aprecio de los Sargerei"] = {
196540,
},
["Fe en el Único"] = {
196542,
},
["Conflagración de caos"] = {
196546,
219195,
387108,
},
["Consumo marchitador"] = {
196549,
215884,
},
["Camino abisal"] = {
196555,
362749,
1225754,
1246100,
1255881,
},
["Curando..."] = {
196556,
},
["Invocar tierra enfurecida"] = {
196557,
},
["Alivio rápido"] = {
196559,
},
["Sonido de gusano"] = {
196560,
196564,
},
["Magia volátil"] = {
196562,
196570,
196764,
215857,
215859,
444966,
444967,
1234412,
1234413,
1234414,
1234415,
1234416,
1234774,
1234775,
},
["Engendro abisal"] = {
196565,
196568,
},
["Receta: barda de Petrapiel"] = {
196574,
},
["Haz reconfortante"] = {
196577,
},
["Bendición de T'uure"] = {
196578,
196644,
},
["Ojo cristalino de Undravius"] = {
196583,
},
["Falla dimensional"] = {
196586,
214869,
387976,
1280868,
},
["Ráfaga de almas"] = {
196587,
239409,
250669,
257395,
270160,
270161,
275243,
307023,
1226091,
1226093,
1226095,
1226112,
1226115,
1226117,
1236578,
1239727,
1239728,
1239729,
1297432,
1297433,
},
["Mirada letal"] = {
196591,
237236,
},
["Desliz temporal"] = {
196592,
},
["Sanación generosa"] = {
196596,
},
["Fe renovada"] = {
196601,
341997,
},
["Auxiliar divino"] = {
196602,
},
["Impulso de poder"] = {
196605,
216125,
},
["Ojo del tigre"] = {
196607,
196608,
282716,
284678,
},
["Monzón"] = {
196609,
196610,
196613,
196614,
196622,
196624,
196629,
196630,
196632,
196634,
196635,
},
["Librado del mal"] = {
196611,
},
["Nota de Kel'danath 06"] = {
196631,
},
["Nota de Kel'danath 05"] = {
196636,
},
["Embestiiii-daaa"] = {
196637,
196638,
},
["Fisura enigmática"] = {
196639,
219107,
394235,
440208,
},
["Invocar tierra pacificada"] = {
196640,
},
["Carnero de batalla"] = {
196641,
},
["Kodo de batalla"] = {
196642,
},
["Marcador de misiones de evento de duelos de mascotas"] = {
196645,
},
["Machacaaaar"] = {
196647,
},
["Alineación estelar"] = {
196649,
196663,
},
["Nueva dirección: Kayn elegido"] = {
196661,
},
["Nueva dirección: Altruis elegido"] = {
196662,
},
["Resonancia mágica"] = {
196665,
},
["Resonancia de Escarcha"] = {
196666,
},
["Materia del universo"] = {
196667,
},
["Purgar corrupción"] = {
196669,
262558,
269373,
269406,
269418,
},
["Desplumar"] = {
196672,
220599,
370150,
388594,
},
["Garfas de cuchilla"] = {
196673,
196682,
256261,
},
["Caminante de planos"] = {
196674,
196675,
},
["[UNUSED]"] = {
196678,
282847,
283036,
283037,
},
["Espíritu de Eche'ro"] = {
196681,
},
["Invocar a los naaru"] = {
196684,
196685,
196687,
},
["Voz psíquica"] = {
196704,
},
["Imagen divina"] = {
196705,
336400,
336401,
392988,
392990,
405216,
405963,
409387,
409395,
},
["Más allá"] = {
196707,
322719,
},
["Aethas"] = {
196708,
},
["Señor de las llamas"] = {
196710,
215320,
224103,
224105,
226802,
226804,
},
["Lanzar 50 p."] = {
196712,
},
["Antorcha de 50 puntos (atrapar)"] = {
196713,
},
["Antorcha de malabarismos (otros, lento)"] = {
196714,
},
["Antorcha de malabarismos (otros, medio)"] = {
196716,
},
["Antorcha de malabarismos (otros, rápido)"] = {
196717,
},
["¡Embate con barril!"] = {
196720,
},
["Baja fermentación"] = {
196721,
325093,
},
["Sacrificando alma de místico"] = {
196724,
},
["Entrega especial"] = {
196730,
196732,
196733,
196734,
287049,
287054,
1217874,
},
["Sacrificando a Sevis Llamaviva"] = {
196731,
},
["Sacrifícame, Sevis"] = {
196735,
},
["Combo impactante"] = {
196736,
228563,
},
["Alta tolerancia"] = {
196737,
},
["Combo de golpes"] = {
196740,
196741,
},
["Órbita de chi"] = {
196743,
196744,
196745,
196746,
196747,
196748,
},
["Diablillo enfadado"] = {
196753,
},
["Invocar el Bradley"] = {
196754,
},
["Fabricar cometa de los Cuerno del Cielo"] = {
196757,
},
["Cometa de los Cuerno del Cielo abandonada"] = {
196759,
},
["Portal de diablillos"] = {
196760,
},
["Enfoque interno"] = {
196762,
196773,
390693,
},
["Aura de portal generador de diablillos"] = {
196763,
},
["Diablillos enfadados"] = {
196765,
},
["Invocar: Brandolf"] = {
196766,
},
["Mantener invocación: Brandolf"] = {
196767,
},
["Cometa de los Cuerno del Cielo de pluma de roc"] = {
196768,
},
["Generador de diablillos"] = {
196777,
},
["Anillo de hueso de águila esculpido"] = {
196784,
},
["Manos de relámpagos"] = {
196786,
220062,
},
["Enlace abisal"] = {
196789,
196804,
196805,
196806,
196824,
196835,
203583,
203584,
203585,
203586,
203587,
203588,
203589,
203590,
},
["Desplazamiento pétreo"] = {
196791,
246935,
},
["Colocar carpa"] = {
196792,
},
["Mirada vil"] = {
196796,
196797,
200594,
213198,
224982,
224984,
239201,
248486,
248542,
},
["Llevar barricada drógbar"] = {
196803,
},
["Desolación Arcana"] = {
196807,
217986,
217995,
218000,
},
["Embate Mo'arg"] = {
196808,
},
["Erupción de Luz"] = {
196812,
220285,
235510,
235511,
235512,
235518,
235520,
464047,
1243852,
1282416,
},
["Luz bendita"] = {
196813,
},
["Aliento de muerte"] = {
196814,
331098,
346244,
346247,
},
["Desplegar barricada drógbar"] = {
196815,
},
["Luz tranquila"] = {
196816,
},
["Validar agua de juguete de carpa"] = {
196820,
},
["Abrir prisiones"] = {
196821,
196992,
196993,
197009,
197010,
},
["Corazón de cazador: ocultar trampa"] = {
196823,
},
["Barril inestable"] = {
196827,
},
["Guja arremolinada"] = {
196829,
196830,
},
["Cámara de almas"] = {
196833,
},
["Desaparición de la carpa de juguete"] = {
196837,
},
["Lanzar cámara de almas"] = {
196841,
},
["Lanzar barricada drógbar"] = {
196842,
196843,
},
["Alma destrozada"] = {
196844,
196845,
218886,
321127,
1226493,
1296107,
},
["Majestuosidad de cuernoviejo"] = {
196847,
},
["Barril flotante"] = {
196848,
},
["Marchito empalado"] = {
196849,
},
["Reproducir escena de invocación de Ysera"] = {
196850,
},
["Hilo de hierro"] = {
196861,
256148,
},
["Maestro envenenador"] = {
196864,
378436,
},
["Marcar a Roblin Asta Férrea"] = {
196865,
},
["Concentración Sagrada"] = {
196874,
221660,
221661,
},
["Rezos solemnes"] = {
196879,
},
["Invocar a Desguazador"] = {
196880,
},
["Embestida feral"] = {
196881,
196884,
202498,
202505,
215802,
1262328,
1263592,
1263594,
},
["Explosión espiritual"] = {
196883,
274817,
},
["Sin cuartel"] = {
196885,
198324,
198330,
228631,
228632,
228633,
},
["Bruma del Señor del Terror"] = {
196890,
196891,
196934,
},
["Mar revuelto"] = {
196900,
},
["Aura de piedra demoníaca"] = {
196904,
},
["Radio de detección de tiburones"] = {
196906,
},
["Invocar a Plumanívea"] = {
196908,
219906,
224263,
},
["Levantar a vagador"] = {
196910,
198832,
198837,
248312,
},
["Técnicas de las Sombras"] = {
196911,
196912,
426595,
},
["Locura o genialidad"] = {
196920,
},
["Ataque fugaz"] = {
196922,
462784,
462797,
1213890,
1219716,
},
["Mártir ferviente"] = {
196923,
223316,
225833,
},
["Poderío del cruzado"] = {
196926,
},
["Grupo de abordaje"] = {
196927,
209752,
209754,
},
["Atracón de almas"] = {
196930,
212746,
213003,
},
["Y tan ancho"] = {
196931,
},
["Tótem vudú"] = {
196932,
196935,
268984,
268990,
269050,
297423,
},
["Explosivos de calidad"] = {
196933,
246111,
},
["Mano rápida"] = {
196938,
},
["Destino lúgubre"] = {
196943,
327393,
327396,
327397,
367932,
},
["Amo de las Sombras"] = {
196945,
},
["Fuga de las Sombras"] = {
196948,
196949,
},
["Varita de Khadgar"] = {
196952,
197024,
},
["Tromba ardiente"] = {
196956,
196967,
},
["Disparo de alimañas"] = {
196974,
},
["Maestro de las Sombras"] = {
196976,
196980,
238500,
252091,
},
["Lanzamiento Arcano dirigido"] = {
196978,
},
["Engendro de diablillo de las Sombras"] = {
196981,
},
["Energía vil violenta"] = {
196987,
196988,
196989,
197184,
204762,
204763,
},
["Agua viviente"] = {
196994,
},
["Caballero de la Muerte Escarcha - Trono 1"] = {
196999,
},
["Maniobrabilidad"] = {
197000,
197003,
201188,
433871,
442254,
442255,
},
["Aura sombría verde"] = {
197005,
},
["Entrar en balista Sashj'tar"] = {
197006,
},
["Impulso homicida"] = {
197007,
381630,
},
["¡Dispara los láseres!"] = {
197008,
197043,
},
["Mordisco parasitante"] = {
197013,
256475,
262589,
265725,
265735,
314451,
361313,
},
["Fetidez"] = {
197019,
197028,
},
["Mecazancada"] = {
197021,
},
["Acortando"] = {
197023,
},
["Eco Arcano imperceptible"] = {
197027,
},
["Marca de eco"] = {
197029,
197094,
197095,
},
["Tentáculo de sangre"] = {
197035,
},
["Activar objetos de prisión"] = {
197037,
},
["Experto en tierras salvajes"] = {
197038,
},
["Baño en sangre"] = {
197039,
474001,
},
["Dispara los láseres"] = {
197041,
},
["Barridos furiosos"] = {
197047,
225593,
225682,
225810,
329121,
329136,
},
["Cargar puerta"] = {
197048,
},
["Ocultar a Neófitus"] = {
197057,
197058,
},
["Cortezapiedra"] = {
197061,
},
["Caballero de la Muerte Escarcha - Completo 3"] = {
197065,
},
["Carga de guerrero bravo"] = {
197066,
197508,
},
["Crédito de Recogiendo espíritus"] = {
197068,
},
["Destruir incubadora"] = {
197069,
},
["Tromba de rocas"] = {
197070,
197074,
197077,
},
["Descifrando eco"] = {
197071,
},
["Tentáculo de sangre periódico"] = {
197072,
},
["Iniciar conversación dividida"] = {
197075,
},
["Brecha de piedra"] = {
197081,
197082,
},
["Festín del alma"] = {
197083,
205310,
205311,
},
["Bah'ta"] = {
197087,
},
["Eco arcano parpadeante"] = {
197089,
},
["Eco Arcano pulsante"] = {
197090,
},
["Neurotoxina"] = {
197091,
206328,
273563,
280032,
},
["Susurro de los muertos"] = {
197096,
197097,
228417,
228570,
228587,
228589,
228591,
},
["Polimorfia: pez"] = {
197105,
197106,
197109,
197110,
197113,
254177,
},
["Daño de la batalla"] = {
197108,
286932,
},
["Tentáculo perforador"] = {
197112,
197117,
197186,
197596,
197597,
},
["Propagación"] = {
197114,
214825,
214827,
217349,
301616,
1260358,
},
["Iniciar gesta de Mardum"] = {
197118,
},
["Travesura persistente"] = {
197126,
},
["Sagrado"] = {
197128,
199701,
222872,
223840,
226350,
226633,
},
["Lanzamiento de cuchillos - Puntos +1"] = {
197132,
},
["Lanzamiento de cuchillos - Puntos +5"] = {
197133,
},
["Reflejos naturales"] = {
197138,
},
["Enfoque de los titanes"] = {
197139,
},
["Cobras escupidoras"] = {
197140,
},
["Machaque tectónico"] = {
197145,
275905,
275907,
1307110,
},
["Golpe con la mano derecha"] = {
197148,
315414,
},
["Engendro de espejo"] = {
197151,
225816,
},
["Caparazón de Mimiron"] = {
197160,
197161,
},
["Mandíbulas del trueno"] = {
197162,
197163,
},
["Arenas tumultuosas"] = {
197164,
197165,
},
["Subyugar tierra"] = {
197169,
197223,
},
["Revelar torturadores"] = {
197176,
},
["Ventaja del cazador"] = {
197178,
211138,
},
["Visión fantasmal"] = {
197182,
197183,
},
["Taladro vil"] = {
197185,
199105,
224081,
},
["Festín de gusanos"] = {
197196,
197212,
},
["Iniciar misión de introducción de los Muelles"] = {
197203,
197204,
},
["Furia de aire"] = {
197211,
400972,
},
["Hendimiento"] = {
197214,
197619,
216170,
417447,
451385,
451386,
457531,
467283,
},
["Portal de Ysera"] = {
197216,
},
["Me caigo"] = {
197225,
},
["Cuchillo silencioso"] = {
197231,
},
["Corriente asfixiante"] = {
197232,
},
["Beso demoníaco"] = {
197233,
},
["Arrancatripas"] = {
197234,
222491,
257790,
266937,
269031,
270668,
},
["Puñalada vigorosa"] = {
197237,
197239,
},
["Aliento gaseoso"] = {
197240,
197247,
197360,
219254,
219255,
},
["Reflejos felinos"] = {
197241,
202624,
202627,
210144,
210145,
210146,
210147,
210148,
239290,
239291,
263892,
1258404,
},
["Nube gaseosa"] = {
197243,
197245,
219257,
220044,
},
["Armadura fantasma"] = {
197244,
},
["Engendrar diablillos"] = {
197246,
219258,
},
["Maestro de bestias"] = {
197248,
215779,
223727,
378007,
},
["Rastreador de PS de Hati"] = {
197249,
},
["Lengua ganchuda"] = {
197252,
197253,
},
["Sombras parpadeantes"] = {
197256,
220136,
},
["Palanca"] = {
197257,
320475,
320477,
324356,
324373,
418471,
418472,
418473,
1283775,
1283776,
},
["Guja vil"] = {
197258,
197263,
197327,
197328,
197333,
197334,
},
["Rayo de esperanza"] = {
197268,
197336,
197341,
232707,
232708,
},
["Haz de Malfurion"] = {
197269,
},
["Nieblas parasitantes de espíritus"] = {
197273,
},
["Disparo de la tormenta"] = {
197278,
197370,
197371,
},
["Arena de relámpagos"] = {
197325,
},
["Cancelar escena de cliente: flashback pre-Huln"] = {
197331,
},
["Barril errante"] = {
197332,
197362,
212045,
212046,
212083,
},
["Bendición de Eche'ro"] = {
197342,
},
["Abrecaminos"] = {
197343,
228350,
},
["Vínculo de Hati"] = {
197344,
197401,
282143,
},
["Escala según nivel de objeto"] = {
197345,
197352,
197378,
202569,
202571,
202592,
},
["Chen con barril y bastón"] = {
197347,
},
["Trampa cruel"] = {
197348,
197349,
197379,
197757,
204348,
204384,
204435,
204436,
204440,
395834,
395835,
395836,
395837,
},
["Pinza"] = {
197350,
},
["Invocar dragón nimbo"] = {
197353,
211870,
},
["Oleada del dios de la tormenta"] = {
197354,
197465,
197466,
},
["Muñeco de área de efecto"] = {
197357,
212111,
222994,
273517,
},
["Unirse a Ventormenta"] = {
197364,
},
["Profundidades aplastantes"] = {
197365,
292227,
303825,
303828,
428542,
1280155,
1280858,
1280860,
1280861,
1280863,
},
["Unirse a Orgrimmar"] = {
197366,
},
["Desactivar poder de furia"] = {
197367,
},
["Mordedura de fortuna"] = {
197369,
},
["Especial de trueno"] = {
197373,
},
["Armamento perfeccionado"] = {
197382,
},
["Grito de pesadilla"] = {
197384,
},
["Detalles de la faltriquera"] = {
197387,
},
["Vinculado a la tormenta"] = {
197388,
211145,
211146,
211147,
211148,
215771,
255028,
255127,
258300,
},
["Crear conversación TH"] = {
197389,
197404,
197405,
198671,
198701,
198705,
198707,
198710,
198711,
199122,
199123,
199124,
199125,
199583,
199608,
200668,
200670,
200673,
200690,
200792,
200801,
200893,
200894,
200895,
200971,
201029,
201034,
201103,
201104,
201105,
201106,
201107,
201254,
201282,
201338,
201339,
201341,
201851,
201878,
201912,
201914,
201916,
201955,
202050,
202185,
202738,
203799,
204096,
204097,
204098,
204103,
204104,
204105,
204106,
204107,
204108,
204111,
204112,
204113,
204115,
204116,
204117,
204187,
204188,
204189,
204296,
204297,
204298,
206571,
206713,
206772,
206773,
206990,
207008,
207153,
207464,
207468,
207470,
207474,
207475,
207476,
207478,
207521,
207522,
207530,
207539,
207585,
207660,
207661,
208241,
208356,
208358,
208360,
208374,
208389,
208390,
208393,
208395,
208404,
208455,
208456,
208476,
208477,
209147,
209295,
209299,
209319,
209320,
209345,
209362,
209372,
209382,
209383,
209384,
209392,
209445,
209451,
209535,
210459,
210473,
210497,
210640,
210668,
210717,
211216,
211420,
211456,
211463,
211560,
211564,
211688,
211690,
211694,
211728,
211730,
211731,
211738,
211753,
211820,
211823,
211824,
211826,
211827,
211960,
212050,
214080,
215162,
215163,
215379,
215408,
215609,
216237,
218937,
218939,
228475,
228498,
228680,
228681,
231307,
232540,
232570,
232571,
246077,
246079,
246226,
246227,
247047,
247052,
247053,
247055,
250200,
250202,
251632,
251633,
251848,
251850,
251886,
251887,
262068,
262866,
268661,
275716,
309810,
},
["Irrevocable: Eviscerar"] = {
197393,
197496,
340600,
385949,
},
["Obteniendo energía"] = {
197394,
},
["Irrevocable: Hoja de la noche"] = {
197395,
197498,
},
["Descarga de maná"] = {
197397,
211169,
214394,
389583,
},
["Brebaje sanador"] = {
197403,
198339,
202519,
204341,
305959,
},
["Irrevocable"] = {
197406,
340089,
382525,
395717,
395718,
395721,
395722,
},
["Escena de funeral"] = {
197410,
},
["Visión escalar"] = {
197412,
},
["Succión Ley"] = {
197413,
197417,
1285923,
1285925,
},
["Recodo del Río fase Nixxer"] = {
197416,
},
["Corte vengativo"] = {
197418,
197429,
},
["Tiempo tormentoso"] = {
197420,
200699,
398498,
398512,
398515,
398520,
398521,
398522,
398589,
398590,
404503,
404506,
404566,
404568,
404570,
404572,
404581,
404582,
},
["Acometida mortal"] = {
197425,
197426,
},
["Tajo vil"] = {
197427,
203637,
203641,
205046,
217939,
219047,
226730,
240202,
241212,
248509,
1293415,
1293418,
1294763,
},
["Aproximación a la Mesa - Limpiar"] = {
197435,
},
["Avatar de la venganza"] = {
197438,
197796,
197802,
204984,
},
["Activación de emergencia"] = {
197440,
197441,
},
["Ingravidez"] = {
197443,
},
["Haz de Koda"] = {
197445,
},
["Señal del Iluminado"] = {
197446,
},
["Cuchilla demoníaca"] = {
197450,
},
["Haz de Elothir"] = {
197452,
},
["Viento cegador"] = {
197455,
},
["Protección de guardián"] = {
197456,
},
["Al frente"] = {
197457,
},
["Aproximación a la Mesa - Teletransporte 04"] = {
197460,
},
["Aproximación a la Mesa - Teletransporte 05"] = {
197461,
},
["Aproximación a la Mesa - Teletransporte 06"] = {
197462,
},
["Profundidades sin fondo"] = {
197467,
},
["Esperanza renovada"] = {
197469,
},
["Fuerza del alma"] = {
197470,
197535,
197548,
309525,
},
["Ael'Yith - Introducción"] = {
197472,
197522,
},
["Invocar fantasma de niebla"] = {
197473,
},
["Ael'yith - Tyndrissen"] = {
197474,
},
["Ael'Yith - Ishkaneth"] = {
197475,
},
["Ael'Yith - Poniéndose como una furia"] = {
197476,
},
["Ael'Yith - Succión destruida"] = {
197477,
},
["Carga oscura"] = {
197478,
197484,
212740,
212741,
212742,
1227558,
1238708,
1238709,
1255625,
1255626,
},
["Mordedura de la Reina"] = {
197486,
197493,
},
["Afinidad con Equilibrio"] = {
197488,
197632,
},
["Plantar trampa"] = {
197489,
},
["Afinidad con Feral"] = {
197490,
202155,
202157,
},
["Afinidad con Guardián"] = {
197491,
217615,
},
["Afinidad con Restauración"] = {
197492,
},
["Sangre enfurecida"] = {
197500,
},
["Ashran: activar habilitación de monturas voladuras"] = {
197510,
},
["Guja lunar detonante"] = {
197513,
},
["Influencia astral"] = {
197524,
},
["Mordedura fulminante"] = {
197525,
197534,
},
["Succión destruida"] = {
197544,
},
["Guja brutal"] = {
197546,
},
["Matanza de demonios 500"] = {
197557,
},
["Mirador de Oro: comienzo del evento"] = {
197559,
},
["Valor de vengador"] = {
197561,
290495,
},
["Torrente oscuro"] = {
197562,
197564,
197565,
250318,
250319,
250324,
254046,
254047,
254049,
260216,
1289595,
1289597,
1289598,
1289600,
},
["Teletransporte a los terrenos de caza"] = {
197575,
},
["Teletransporte a la Sala de hidromiel"] = {
197577,
},
["Disparo de bilis"] = {
197582,
197594,
},
["Las 3 tribus de Mayla completada"] = {
197585,
197588,
},
["Marcado por gusanos"] = {
197591,
},
["Llega Malgalor"] = {
197593,
197685,
},
["Abrazo de la oscuridad"] = {
197603,
197604,
},
["Muchedumbre"] = {
197607,
225288,
},
["Sangre de demonio"] = {
197608,
197609,
},
["Segundo shuriken"] = {
197610,
197611,
},
["Enjambre del linaje"] = {
197627,
},
["Enseñar puntos de vuelo"] = {
197631,
197633,
197634,
244467,
244468,
244469,
244470,
},
["Rayo de preservación"] = {
197642,
},
["Ejército de uno"] = {
197643,
333672,
},
["Sombras explosivas"] = {
197645,
201025,
201028,
229160,
229161,
},
["Hacerse con la lanza"] = {
197649,
197650,
197651,
},
["Conversación con cazador aficionado"] = {
197652,
},
["Conversación: cazadores aficionados"] = {
197655,
},
["Forzar reacción 1 = Enemigo"] = {
197656,
},
["Evento aéreo Cuerno de Ébano"] = {
197657,
},
["Impacto de portal de Koda"] = {
197667,
},
["Hoja de fatalidad"] = {
197670,
},
["Manos de Naturaleza de Elothir"] = {
197671,
},
["Haces oculares"] = {
197674,
197687,
197696,
197703,
},
["Forzar joyería"] = {
197676,
},
["Eliminar Heridas corruptas"] = {
197679,
},
["Terror implacable"] = {
197681,
},
["Fase"] = {
197683,
277711,
279699,
279700,
280644,
285821,
327483,
330724,
331910,
1230315,
1230941,
1231865,
1285715,
1290577,
1292887,
1293658,
},
["Invocar cristal de Esquirla Oscura"] = {
197686,
},
["Feral sobrescribe a Pasivo"] = {
197692,
},
["Conversación: despertar engendros"] = {
197693,
},
["Vela de mando: completada"] = {
197698,
},
["Envenenado de vileza"] = {
197702,
237887,
},
["Prueba de Jared"] = {
197705,
},
["Vestimentas de disciplina"] = {
197711,
216135,
},
["El dolor es mental"] = {
197713,
},
["Carga ancestral"] = {
197714,
197718,
197719,
197720,
},
["Ventaja de la Luz y la Oscuridad"] = {
197715,
},
["Aura de prevención"] = {
197723,
197725,
214658,
227084,
231603,
236783,
246117,
258370,
258732,
258733,
258734,
305265,
},
["Forzar Haz ocular"] = {
197726,
197732,
},
["Orador del Sino"] = {
197727,
205755,
1247499,
1253676,
1264087,
1265768,
},
["Escudo de fe"] = {
197729,
368424,
368861,
},
["Gancho brutal"] = {
197733,
198245,
214168,
214169,
228780,
228784,
},
["Mirada de depredador"] = {
197736,
197737,
197738,
289418,
298073,
298075,
},
["Disolver cristal"] = {
197741,
},
["Ardedura vil"] = {
197747,
216829,
},
["Zona vil"] = {
197748,
241190,
241191,
},
["Aguas turbulentas"] = {
197752,
197753,
197858,
358298,
394493,
394495,
394497,
394507,
},
["Plantilla de hechizo"] = {
197761,
237625,
},
["Tiempo prestado"] = {
197762,
197763,
221723,
390691,
390692,
392663,
},
["Velocidad del piadoso"] = {
197766,
197767,
},
["Trampa de cristal"] = {
197769,
197771,
197773,
},
["Elegido por la Luz"] = {
197772,
197775,
},
["Tentáculo"] = {
197778,
201178,
201300,
269430,
277141,
285205,
306259,
},
["Doma de las Sombras"] = {
197779,
},
["Compartir en la Luz"] = {
197781,
210027,
},
["Piel nocturna"] = {
197782,
},
["Sálvate tú: teletransporte, punto intermedio"] = {
197790,
},
["Sálvate tú: invocar vehículo de Farondis, punto intermedio"] = {
197791,
},
["Arremetida aniquiladora"] = {
197807,
197829,
},
["Prelanzamiento de Manos de Naturaleza de Malfurion"] = {
197808,
},
["Manos de Naturaleza de Malfurion"] = {
197809,
},
["Embate perverso"] = {
197810,
},
["Barrera para los devotos"] = {
197815,
},
["Extinguir llama"] = {
197819,
},
["Oscuridad envolvente: aura periódica"] = {
197820,
},
["Suelo de llamarada vil"] = {
197821,
},
["Oscuridad envolvente: activación periódica"] = {
197822,
},
["Fe retorcida"] = {
197831,
197832,
},
["Tormenta de shuriken"] = {
197835,
203869,
212743,
224990,
235847,
1269340,
1269678,
1279401,
},
["Ira de los vientos"] = {
197839,
198213,
},
["La Luz más clara y la Sombra más oscura"] = {
197846,
},
["Machaque asfixiante potenciado"] = {
197854,
},
["Vapuleo infernal"] = {
197856,
197857,
},
["Viajar a Pandaria"] = {
197869,
201202,
206575,
220623,
220907,
},
["Moco ulceroso"] = {
197870,
200422,
},
["Hacha con runas grabadas"] = {
197880,
197882,
},
["Deflagración de babahierba"] = {
197887,
},
["Trueno enfocado"] = {
197895,
},
["Establecerse en la fase Tenazasius"] = {
197898,
},
["Silueta"] = {
197899,
},
["Envoltura en la niebla"] = {
197900,
},
["Paz mental"] = {
197903,
},
["Bota polvorienta"] = {
197906,
},
["Misiones kóbold: abandonar trono"] = {
197907,
},
["Poder Astral"] = {
197911,
},
["Contrahechizo enfocado"] = {
197913,
},
["La Sombra más oscura"] = {
197914,
197917,
216212,
},
["Ciclos de vida"] = {
197915,
197916,
197919,
},
["La Luz más clara"] = {
197918,
},
["Tallar"] = {
197924,
215025,
},
["Calavera maldita"] = {
197926,
201841,
201861,
1299730,
1299732,
1299733,
1299736,
1303876,
1303886,
1305344,
1305352,
1305353,
},
["Ira de la Tormenta"] = {
197929,
197930,
},
["Boceto: piedra celestial versátil"] = {
197931,
},
["Vientos sacudidores"] = {
197932,
197933,
251884,
251889,
},
["Desafiar a reyes vrykuls"] = {
197940,
},
["Drenar voluntad"] = {
197950,
},
["Compasión"] = {
197951,
336674,
363566,
},
["Interactuar: firmeza de Fjolrik"] = {
197955,
},
["Cauteloso"] = {
197957,
},
["Interactuar: toque de Fjolrik"] = {
197958,
},
["Imagen de la Pesadilla"] = {
197960,
204969,
204971,
207637,
209647,
},
["Marca rúnica"] = {
197961,
197963,
197964,
197965,
197966,
197967,
197968,
197971,
197972,
197975,
197977,
198381,
198391,
227483,
227484,
227485,
227487,
227488,
227602,
227610,
229197,
229198,
229199,
229200,
229201,
229601,
229602,
229603,
229604,
229605,
229612,
229613,
229614,
229615,
229616,
231297,
231311,
231342,
231344,
231345,
231346,
231384,
1224801,
1224842,
1224845,
1225787,
1225792,
1225796,
1268925,
},
["Cacofonía rugidora"] = {
197969,
197982,
197984,
197986,
197988,
197989,
208642,
},
["Bloquear escena"] = {
197970,
},
["Rosalyn habla: puente"] = {
197973,
},
["Golpe machacahuesos"] = {
197974,
},
["Iniciar escolta"] = {
197978,
205692,
235171,
285370,
},
["Invocar a Revil"] = {
197979,
197981,
198266,
198267,
198481,
198482,
199625,
199626,
199657,
},
["Cacofonía de tormento"] = {
197980,
},
["Fuera de alcance"] = {
197983,
205697,
212822,
235173,
243749,
1290061,
},
["Tornado de mando"] = {
197987,
},
["Mamporro perforador"] = {
197991,
},
["Sombrero de Jackie"] = {
197993,
},
["Invocar a guardián de los titanes"] = {
197998,
},
["Reanudar escolta"] = {
198001,
205700,
235176,
292203,
},
["Inercia arrolladora"] = {
198002,
198003,
198004,
198007,
198009,
198093,
198102,
204881,
},
["Amigos para siempre (bueno, neutrales)"] = {
198005,
},
["Armas"] = {
198008,
223045,
223048,
223049,
226692,
226693,
247917,
247922,
247928,
},
["Reanudar escolta baja"] = {
198012,
205699,
235172,
},
["Volver las tornas"] = {
198020,
198023,
198027,
},
["Teletransporte fuera"] = {
198022,
},
["Suelo cristalino"] = {
198024,
198028,
215898,
216470,
216488,
470381,
},
["Martillo divino"] = {
198034,
198137,
432929,
1236942,
1249047,
},
["Golpe del templario"] = {
198036,
},
["Fase 1 JR"] = {
198043,
},
["Fase 2 JR"] = {
198044,
},
["Fase 3 JR"] = {
198045,
},
["Fase 4 JR"] = {
198046,
},
["Fase 5 JR"] = {
198047,
},
["Fase 6 JR"] = {
198048,
},
["Armadura de viento abisal"] = {
198062,
},
["Determinación ardiente"] = {
198063,
221404,
233973,
},
["Capa centelleante"] = {
198064,
198065,
},
["Poder del lado oscuro"] = {
198068,
198069,
225795,
277905,
},
["Pecados de la multitud"] = {
198074,
198076,
280391,
280398,
},
["Trizar lanzas"] = {
198077,
231013,
231019,
},
["Fragmento brillante"] = {
198078,
198088,
205807,
227781,
227782,
315671,
315674,
315685,
315690,
315691,
315848,
315894,
},
["Mirada odiosa"] = {
198079,
331209,
339057,
},
["Carga odiosa"] = {
198080,
198250,
224188,
},
["Boceto: ámbar intenso mortal"] = {
198085,
},
["Invocar jinete oscuro"] = {
198089,
198090,
198091,
198191,
198192,
198193,
198195,
198205,
198206,
198210,
},
["Veneno acechante"] = {
198092,
198097,
354895,
354896,
},
["Hielo denso"] = {
198096,
},
["Retirar seguidor"] = {
198098,
},
["Despojar guja de guerra"] = {
198101,
},
["Impacto arrollador"] = {
198109,
},
["Escudo temporal"] = {
198111,
401280,
1244673,
},
["Caída Ley: escena vista - El dragón levanta un cristal enorme"] = {
198113,
},
["Ondas temporales"] = {
198116,
},
["Fragmentación profunda"] = {
198123,
198124,
},
["Dagas voladoras"] = {
198128,
381631,
},
["Boceto: azsunita rápida"] = {
198129,
},
["Boceto: ópalo de reina maestro"] = {
198130,
},
["Vientos arrasadores"] = {
198133,
384637,
386849,
401178,
401217,
401227,
},
["Forma de hielo"] = {
198144,
},
["Chorros aplastantes"] = {
198146,
},
["Frescor concentrado"] = {
198148,
},
["Tormento a los débiles"] = {
198151,
252906,
252907,
},
["Poder concentrado"] = {
198155,
228790,
414379,
1261448,
},
["Invisibilidad en masa"] = {
198158,
327659,
327872,
327876,
328503,
333103,
414664,
},
["Vuelta al Templo Oscuro: Haz de piedra angular activado"] = {
198159,
},
["Ruta de vuelo: Tótem del Trueno"] = {
198160,
},
["Invocar arañas parasitantes"] = {
198164,
},
["Cerrar baldosa"] = {
198165,
},
["Abrir baldosa"] = {
198167,
},
["El veterano"] = {
198173,
},
["Teletransporte al Fuerte Grommash"] = {
198174,
198175,
},
["Teletransporte de viajero del viento"] = {
198176,
},
["Retrasar escolta"] = {
198181,
205701,
235170,
},
["Seguidor: Eitrigg"] = {
198182,
},
["Volar al Muro Celeste"] = {
198183,
199305,
199309,
199310,
199506,
},
["Despertar relámpagos"] = {
198186,
},
["Moralmente obligado"] = {
198187,
198188,
468809,
},
["Indigno"] = {
198189,
198190,
231755,
334016,
355951,
414022,
1312424,
},
["Restaurar valía"] = {
198198,
},
["Araña parasitante"] = {
198204,
},
["Montar grifo gilneano"] = {
198209,
},
["Retirar a Revil"] = {
198215,
198268,
199627,
},
["Ha hablado recientemente"] = {
198223,
366817,
},
["Comenzar pelea en equipo"] = {
198224,
},
["Recién desmayado"] = {
198225,
},
["Conversación de introducción"] = {
198226,
198227,
204004,
204161,
204168,
204173,
204177,
204670,
204673,
204675,
204997,
205010,
205529,
205859,
206322,
206324,
206325,
206437,
206501,
206511,
206518,
206521,
206522,
206582,
206691,
206692,
206693,
206703,
206736,
207015,
207019,
207021,
207024,
207026,
207031,
207211,
207482,
208251,
208254,
208259,
208261,
208263,
208265,
208267,
208303,
208305,
208310,
208441,
208449,
208457,
208484,
208502,
208603,
208632,
208711,
208745,
208750,
208754,
208787,
208810,
208933,
208976,
209051,
209053,
209074,
209077,
209143,
209265,
209305,
209327,
209361,
209397,
209550,
209588,
209710,
209736,
209750,
209759,
209761,
209763,
209770,
209772,
209774,
209776,
209899,
209922,
209995,
210192,
210407,
210440,
210561,
210627,
210709,
210869,
211323,
211351,
211355,
211358,
211360,
211363,
211373,
211518,
211595,
211604,
211608,
211620,
211651,
211889,
212249,
212344,
212345,
212346,
212347,
212417,
212446,
213067,
213069,
213071,
213073,
213346,
213926,
213928,
214387,
214981,
214983,
215340,
215360,
215371,
215473,
215610,
215612,
215614,
215616,
215676,
215823,
215894,
215958,
215989,
216049,
216052,
216061,
216081,
216083,
216102,
216148,
216737,
217405,
217406,
217407,
217408,
217409,
217775,
217797,
218030,
218031,
218032,
218033,
218034,
218037,
218044,
218045,
218046,
218047,
218048,
218049,
218050,
218066,
218067,
218068,
218069,
218070,
218071,
218074,
218364,
218978,
218980,
218981,
218982,
218984,
218985,
219850,
220798,
220800,
220804,
220806,
220809,
220811,
220813,
220818,
220820,
220822,
220824,
220826,
220828,
220830,
220833,
220837,
220858,
220863,
220866,
221066,
221072,
221073,
221074,
221077,
221125,
221644,
221712,
221716,
221717,
221850,
221852,
221854,
221870,
221879,
221888,
221892,
221894,
222107,
222263,
222496,
222698,
222700,
222708,
222718,
222721,
222723,
222729,
222732,
222736,
222739,
222742,
222745,
222750,
222753,
222757,
222765,
222817,
222940,
223072,
223073,
223139,
223293,
223319,
223349,
223367,
223680,
223859,
223877,
223879,
223881,
223883,
223888,
223890,
223906,
223909,
223950,
224493,
224644,
224645,
226485,
226488,
226490,
226981,
226985,
226986,
227831,
227835,
227863,
228892,
229047,
229068,
229078,
229364,
229446,
229472,
229482,
229552,
229668,
229672,
229801,
229814,
229891,
229896,
229901,
230019,
230127,
230128,
230129,
230130,
230131,
230151,
230278,
230279,
230393,
230402,
230426,
230427,
230485,
230494,
230856,
230876,
230895,
230938,
231011,
231128,
231274,
231365,
231366,
231471,
231472,
231473,
231474,
231475,
231476,
231477,
231478,
231703,
231712,
231883,
232064,
232288,
232333,
232410,
232420,
232614,
232625,
232970,
233042,
233825,
233889,
234116,
234118,
234465,
234467,
234470,
234471,
234484,
234486,
234601,
234695,
234708,
234961,
234963,
234981,
234982,
234988,
235000,
235066,
235093,
235145,
235147,
235149,
235233,
235244,
235290,
235428,
235481,
235546,
235548,
235549,
235593,
235632,
235634,
235636,
235643,
235668,
235671,
235717,
235771,
235865,
236080,
236083,
236084,
236085,
236090,
236091,
236092,
236096,
236097,
236098,
236099,
236100,
236250,
236266,
236270,
236331,
236342,
236533,
236580,
236759,
237224,
237334,
237556,
237694,
237717,
237877,
238248,
239025,
239028,
239030,
239032,
239034,
239036,
239062,
239332,
239347,
239801,
239839,
239841,
239844,
239848,
239850,
239853,
239857,
239861,
239864,
239866,
239868,
239869,
239872,
239889,
239894,
240282,
240320,
240407,
240489,
240587,
240597,
240615,
240617,
240619,
240714,
240722,
240756,
241029,
241037,
241051,
241054,
241073,
241075,
241080,
241086,
241126,
242095,
245641,
245896,
247657,
247658,
247659,
247662,
247664,
247665,
248569,
250967,
250968,
250969,
250970,
250973,
250974,
250975,
250976,
250977,
250978,
250979,
250980,
250981,
250982,
250983,
250984,
250986,
250987,
250988,
250989,
250990,
250991,
250992,
250993,
251003,
251004,
251005,
251006,
251010,
251011,
251012,
251013,
251014,
251015,
251016,
251424,
251426,
251428,
251430,
251432,
251434,
251436,
251438,
251440,
253017,
254319,
257080,
257081,
257082,
257083,
258268,
258894,
258934,
259118,
262386,
262565,
263000,
263491,
263530,
263804,
263879,
263888,
264043,
264182,
264842,
266302,
267130,
267284,
267392,
267438,
267505,
268289,
269190,
269209,
269211,
270245,
270253,
270255,
270937,
270940,
270943,
270944,
270947,
270948,
271060,
271065,
271067,
271118,
271119,
271122,
271123,
271124,
271125,
271126,
271127,
271128,
271129,
271130,
271131,
271150,
271151,
271153,
271155,
271159,
271161,
272158,
272159,
272160,
272963,
272964,
272965,
272966,
272967,
273158,
273163,
273187,
273205,
273207,
273210,
273212,
273399,
273407,
273425,
273575,
273579,
273638,
273789,
273801,
273877,
273883,
273965,
274028,
274035,
274422,
274950,
274966,
275048,
275114,
275115,
275285,
275286,
275289,
275290,
275501,
275503,
275505,
275519,
275520,
275521,
275533,
275534,
275536,
275626,
275643,
276043,
276044,
276052,
276062,
276063,
276064,
276073,
276075,
276077,
276269,
276271,
276284,
276288,
276843,
276875,
276877,
277368,
277370,
277640,
281337,
281339,
281856,
281857,
305610,
305614,
306966,
306993,
306997,
318284,
324674,
324675,
324711,
324712,
324799,
326850,
327537,
327969,
327971,
328810,
329055,
329179,
329356,
329897,
330949,
331358,
331373,
331466,
331625,
332138,
332219,
332348,
332587,
333324,
333822,
335666,
336018,
},
["Martillo de tormentas"] = {
198228,
},
["Ver tesoro"] = {
198230,
},
["Envoltura de huevos"] = {
198231,
},
["Invocar trampero de demonios"] = {
198232,
},
["Huevos de araña"] = {
198235,
198237,
214799,
},
["Forjado en lava"] = {
198236,
},
["Espíritu de la vorágine"] = {
198238,
198240,
204880,
},
["Eclosionando"] = {
198239,
219533,
237751,
240319,
241560,
241561,
246850,
254135,
256610,
435006,
1257110,
1298363,
1298585,
1298586,
},
["Oleada de viento"] = {
198247,
},
["Sanación elemental"] = {
198248,
198249,
},
["Tempestad radiante"] = {
198263,
201006,
201008,
},
["Sacar tajada"] = {
198265,
198368,
},
["Carga pirata"] = {
198270,
198272,
198336,
228638,
},
["Boceto: aro de piedra celestial"] = {
198280,
},
["Boceto: anillo de ámbar intenso"] = {
198281,
},
["Boceto: aro de azsunita"] = {
198282,
},
["Narrador de introducción"] = {
198289,
},
["Escarabajo enjoyado de Li Li"] = {
198291,
},
["Golpes de viento"] = {
198292,
198293,
262112,
262114,
385559,
385560,
},
["Destruyendo baliza"] = {
198295,
},
["Sanación espiritual"] = {
198296,
},
["Tormentas convergentes"] = {
198300,
384363,
420305,
},
["Construyendo pira de Throndyr"] = {
198301,
},
["Introducción de Cordana"] = {
198309,
198312,
},
["Filo de cuchilla"] = {
198313,
},
["Iniciar Viento cegador de Li Li"] = {
198326,
},
["Ajustar la brújula"] = {
198333,
198335,
198424,
198425,
198444,
198445,
},
["Engendro Flamaescama"] = {
198338,
},
["Vigor de Brandolf"] = {
198346,
},
["Vorágine concentrada"] = {
198349,
},
["Arrastre espiritual"] = {
198354,
},
["Desenfreno primigenio"] = {
198360,
198376,
198379,
198386,
198387,
},
["Aluvión tormentoso"] = {
198367,
344357,
429038,
},
["Montar en Vorgos"] = {
198373,
},
["Puñobrul Piedra Lóbrega"] = {
198380,
},
["Lanzar cristal Piedra Lóbrega"] = {
198382,
198383,
213924,
},
["Discordia resonante"] = {
198392,
},
["Botón de finalización provisional"] = {
198403,
},
["Grito espeluznante"] = {
198405,
228609,
},
["Descarga necrótica"] = {
198407,
259602,
259771,
288210,
304244,
304258,
312674,
318243,
318822,
320170,
320171,
320462,
323724,
325386,
327188,
327532,
329041,
330784,
332650,
333544,
337647,
340365,
348017,
433053,
1216475,
1216476,
1217138,
1250666,
1250668,
1250672,
1250676,
1260738,
1261326,
1297055,
1297086,
},
["Infusión necrótica"] = {
198410,
},
["Tromba necrótica"] = {
198414,
328445,
328446,
339129,
350583,
350588,
361571,
361613,
},
["Muerte de alma"] = {
198426,
},
["Festín con los vivos"] = {
198427,
},
["Golpe de la montaña"] = {
198428,
198475,
216290,
216292,
},
["Bestias"] = {
198433,
226324,
},
["Lobo alfa"] = {
198434,
198453,
198455,
198486,
234994,
},
["Supervivencia"] = {
198435,
208031,
223729,
226331,
},
["Puntería"] = {
198436,
223728,
226328,
},
["Paria"] = {
198437,
198438,
198926,
},
["Estadísticas de JcJ - Plantilla de estadísticas de especialización - Todas las especializaciones"] = {
198439,
},
["Lamento"] = {
198442,
239668,
338468,
344438,
1252796,
},
["Hacha de runas"] = {
198451,
212342,
212368,
},
["Portal de la Legión: teletransportador activado"] = {
198452,
},
["Pasiva de arma Sagrada equipada"] = {
198456,
},
["Pasiva de arma vil equipada"] = {
198457,
},
["Pasiva de arma de las Sombras equipada"] = {
198458,
},
["Pasiva de arma de sangre equipada"] = {
198459,
},
["Pasiva de arma de fuego equipada"] = {
198460,
},
["Pasiva de arma de alma equipada"] = {
198461,
},
["Pasiva de Armas de relámpagos equipada"] = {
198463,
},
["Pasiva de arma de agua equipada"] = {
198465,
},
["Pasiva de arma de viento equipada"] = {
198466,
},
["Pasiva de arma Arcana equipada"] = {
198467,
},
["Pasiva de arma de hielo equipada"] = {
198468,
},
["Pasiva de arma de brebaje equipada"] = {
198469,
},
["Pasiva de arma de niebla equipada"] = {
198471,
},
["Pasiva de arma de naturaleza equipada"] = {
198472,
},
["Poder infernal"] = {
198479,
198488,
228792,
228793,
},
["Mordisco del trueno"] = {
198485,
},
["Empinar el codo"] = {
198489,
198491,
212210,
354425,
},
["Corredor de la muerte"] = {
198490,
217959,
},
["Caza de sangre"] = {
198492,
198498,
198708,
},
["Vomitona vil"] = {
198501,
},
["Alcance del muerto"] = {
198504,
},
["Lobos de fatalidad"] = {
198505,
226015,
},
["Forma de la montaña"] = {
198509,
198510,
198564,
198565,
198569,
198616,
198617,
198619,
198630,
198631,
198713,
214423,
216249,
216250,
225928,
},
["Pisotón machacahuesos"] = {
198511,
},
["Impacto brutal"] = {
198512,
199553,
221144,
},
["Encendiendo hoguera"] = {
198513,
},
["Señal de murciélago vil"] = {
198515,
},
["Los muertos no cuentan cuentos"] = {
198517,
},
["Activar Val'kyr"] = {
198522,
198523,
198536,
198539,
198540,
198542,
},
["Armadura de saqueo"] = {
198529,
208535,
},
["Marca de las Valkyras"] = {
198535,
},
["Ritual de ascensión"] = {
198546,
},
["Talladora mutiladora"] = {
198553,
},
["Machacacolumnas"] = {
198559,
198563,
},
["Attack Ping"] = {
198566,
234050,
},
["Teletransporte fantasma"] = {
198570,
},
["Ablandador"] = {
198571,
198572,
},
["Equipar espada"] = {
198573,
},
["Ataque de conmoción"] = {
198576,
},
["Puñetazo salvaje"] = {
198577,
214575,
468750,
},
["Base de trampa para espíritus"] = {
198592,
},
["Ysera en cueva: busto parlante"] = {
198593,
},
["Descarga atronadora"] = {
198595,
452445,
},
["Matar a Vorgos"] = {
198596,
},
["Tronadora"] = {
198599,
198605,
215429,
215430,
215553,
387125,
},
["Canalización de trampa para espíritus"] = {
198601,
},
["Desaparición de Azoran"] = {
198602,
},
["Examinar cadáver de elfo noble"] = {
198606,
},
["Temporizador de bombardeo"] = {
198609,
},
["Máquina de ira"] = {
198613,
198614,
},
["Ráfaga de truenos"] = {
198618,
198625,
198626,
198627,
198629,
198632,
198633,
198634,
198636,
198637,
198655,
198656,
198657,
198659,
198660,
198662,
198663,
198667,
198668,
198669,
198672,
198673,
198676,
198677,
198678,
198679,
198680,
198681,
198682,
198683,
198684,
198685,
198686,
198687,
198689,
198690,
198691,
198693,
198694,
198695,
198696,
198697,
198698,
198699,
198700,
393206,
},
["Listo para el combate"] = {
198621,
253900,
272184,
},
["Valhallas: al terreno de caza"] = {
198624,
},
["Corte infalible"] = {
198635,
},
["Gran festín de Valhallas"] = {
198643,
},
["Invocar guardián - Jabrul"] = {
198645,
},
["Mantener invocación de guardián - Jabrul"] = {
198646,
},
["Marrullerías"] = {
198652,
198653,
},
["Espíritus enredadores"] = {
198654,
199568,
199576,
224680,
224733,
},
["Espíritus de huesos"] = {
198661,
},
["Caricia de las Sombras"] = {
198665,
209427,
209708,
},
["Una Daga en la Oscuridad"] = {
198675,
198688,
},
["Invocar arpías"] = {
198692,
},
["Espíritu torturado"] = {
198702,
267226,
267227,
},
["Potenciación espectral"] = {
198704,
},
["Golpe de Val'kyr"] = {
198715,
},
["Huida a saltos"] = {
198722,
198792,
278079,
},
["Arma nuclear de prueba"] = {
198728,
203000,
205189,
209840,
216288,
216420,
225397,
226947,
241704,
242018,
243599,
251336,
263527,
263617,
300669,
},
["Cólera desbocada"] = {
198731,
198732,
262226,
262227,
},
["Imbuir los elementos"] = {
198735,
},
["Desatar fatalidad"] = {
198736,
199055,
},
["Orbe de tormentas destruido"] = {
198742,
},
["Luz del valeroso"] = {
198743,
},
["Bendición de Odyn"] = {
198747,
202160,
231410,
},
["Zaurac"] = {
198749,
198840,
},
["Espíritus"] = {
198753,
263222,
},
["Objetivo de huida saltarín"] = {
198759,
},
["Boceto: zafiro versátil de La Vorágine"] = {
198797,
},
["Champiñón repugnante"] = {
198799,
198910,
198915,
198937,
198953,
220369,
},
["Equipo de demolición"] = {
198802,
212991,
},
["Aura de cancelación de Carga brutal"] = {
198805,
221142,
},
["Sombra del coloso"] = {
198807,
429635,
},
["Canalizar resguardo de runa"] = {
198816,
},
["Embate retumbante"] = {
198821,
198827,
223420,
420128,
428130,
},
["Colocar apariencia"] = {
198829,
199694,
},
["Tótem Muro de tierra"] = {
198838,
},
["Muro de tierra"] = {
198839,
201633,
201657,
},
["Ira duradera"] = {
198877,
411764,
412591,
412595,
412598,
},
["Heridas muy corruptas"] = {
198880,
},
["Eliminar Heridas muy corruptas"] = {
198882,
},
["Nieblas peligrosas"] = {
198883,
},
["Superbarrido"] = {
198884,
},
["Bajar de Zaurac"] = {
198887,
},
["Tormenta crepitante"] = {
198892,
198895,
198899,
198900,
198901,
198903,
},
["Teletransporte a funeral en Durotar"] = {
198896,
198897,
200282,
},
["Canción de Chi-Ji"] = {
198898,
198909,
284451,
284453,
286367,
286368,
286369,
286370,
},
["Lanza venenosa"] = {
198904,
205736,
273671,
303562,
1287628,
},
["Viajero del viento"] = {
198905,
223242,
226728,
},
["Activación de champiñón repugnante"] = {
198907,
},
["Detén el bombardeo: Repeler de devastador"] = {
198908,
},
["Ráfaga repugnante"] = {
198916,
},
["Maestro cervecero"] = {
198921,
223240,
226726,
},
["Tormenta de ceniza"] = {
198928,
198929,
1254024,
1254054,
1254865,
},
["¡Vamos a la aventura!"] = {
198932,
},
["Neutral con Jandvik"] = {
198938,
},
["Armatesta de activación por parpadeo"] = {
198939,
198991,
199005,
},
["Agarrar a Shinfel"] = {
198940,
198942,
198949,
198951,
199175,
},
["Volar a Miraespíritus"] = {
198941,
218564,
},
["Infusión oscura"] = {
198943,
265397,
265401,
269006,
269007,
271059,
274456,
274908,
276167,
277074,
277135,
278312,
280596,
1229523,
1229524,
1229526,
},
["Teletransportar cazador a gesta"] = {
198946,
},
["Tormenta carroñera"] = {
198947,
199032,
199035,
213890,
213902,
213903,
213904,
},
["Volar a Tormenheim"] = {
198950,
199020,
207807,
209884,
209907,
209908,
210411,
210433,
210450,
224107,
},
["Velo de la medianoche"] = {
198952,
199027,
},
["Grabar"] = {
198959,
263943,
},
["Cielos pútridos"] = {
198963,
},
["Grulla"] = {
198964,
},
["Armatesta táctica"] = {
198965,
198992,
199006,
},
["Armatesta de cerrojo"] = {
198966,
198993,
199007,
},
["Armatesta reforzada"] = {
198967,
198994,
199008,
},
["Cañón craneal semiautomágico"] = {
198968,
198995,
199009,
},
["Cañón craneal recortado"] = {
198969,
198996,
199010,
},
["Doble cañón craneal"] = {
198970,
198997,
199011,
},
["Cañón craneal Vistaferro"] = {
198971,
198998,
199012,
},
["Dispensador de balas desplegable"] = {
198972,
198999,
199013,
200271,
200297,
200341,
},
["Carga de pólvora"] = {
198973,
199000,
199014,
200285,
200299,
202039,
},
["Pistola de vendas de pistón"] = {
198974,
199001,
199015,
200287,
200300,
},
["Pack de armas"] = {
198975,
199002,
199016,
199056,
199059,
199084,
200301,
},
["Martillo automático"] = {
198976,
199003,
199017,
199109,
},
["Pilón detector de errores"] = {
198977,
199004,
199018,
199115,
199117,
199923,
},
["Pistobotas"] = {
198978,
202844,
},
["Generador de agujeros de gusano en Dalaran"] = {
198979,
},
["Tutorial de diseño de circuitos de Joyatrón"] = {
198980,
200015,
},
["Activador"] = {
198981,
203723,
210696,
262078,
281335,
312650,
364257,
},
["Batería de Atraquito"] = {
198982,
},
["Módulo de Atraquito: modo de generador de agujeros de gusano"] = {
198983,
200149,
200161,
},
["Módulo de Atraquito: modo de reparación"] = {
198984,
200087,
200158,
},
["Módulo de Atraquito: modo de detección de fallos"] = {
198985,
200106,
200159,
},
["Módulo de Atraquito: modo de fuegos artificiales"] = {
198987,
200144,
200160,
},
["Módulo de Atraquito: modo de distribución de tentempiés"] = {
198988,
200145,
200157,
},
["Módulo de Atraquito: modo de alhajas"] = {
198989,
200146,
200155,
},
["Módulo de Atraquito: modo de combate pilotado"] = {
198990,
200148,
200162,
},
["Poder terráneo"] = {
199019,
199022,
409689,
452472,
},
["Moralicida"] = {
199023,
},
["Raíces estranguladoras"] = {
199024,
199025,
199040,
199041,
199043,
199051,
199060,
199063,
199067,
204574,
204599,
1233651,
1269443,
},
["Avance de Valkyra"] = {
199033,
199034,
241840,
358411,
358412,
358423,
358574,
358575,
364967,
},
["Nadie se queda atrás"] = {
199037,
199038,
},
["Talladora mortal"] = {
199050,
},
["Desatar lava"] = {
199053,
},
["Desatar relámpago"] = {
199054,
267205,
},
["Tallar alma"] = {
199061,
228363,
},
["Invocar a Apata voladora"] = {
199065,
},
["Rostro vil"] = {
199075,
199081,
199082,
224079,
224080,
},
["Armígero"] = {
199085,
199086,
199088,
},
["Pisotón resonante"] = {
199090,
260275,
289511,
289515,
289519,
358475,
358477,
},
["Nube de hipnosis"] = {
199092,
199097,
199101,
199141,
199143,
204954,
},
["Cosechando cristales"] = {
199098,
},
["Hacha devastadora"] = {
199102,
199169,
},
["Vórtice de fatalidad"] = {
199107,
199116,
199121,
},
["Agonía inimitable"] = {
199111,
},
["Corrupción espantosa"] = {
199112,
},
["Aura de detección de errores"] = {
199118,
199119,
},
["Drenado hasta los huesos"] = {
199120,
},
["Escudo y espada"] = {
199127,
273444,
273445,
392533,
397843,
397844,
},
["Sombra pura"] = {
199131,
},
["Carga con corcovo"] = {
199146,
},
["Bárbaro"] = {
199148,
280745,
280746,
},
["Machaque de Jagganoth"] = {
199150,
199154,
199156,
199162,
199166,
199170,
199189,
199190,
199191,
199192,
},
["Inestabilidad inherente"] = {
199152,
},
["Semillas de fatalidad"] = {
199153,
},
["Enjambre punzante"] = {
199155,
199157,
201733,
291421,
313988,
313989,
438677,
438687,
438708,
441641,
448663,
448672,
448673,
450728,
452230,
452231,
452233,
456252,
460041,
},
["Lanza ácida"] = {
199159,
199161,
199164,
},
["Conjuros sombríos"] = {
199163,
},
["¡Pica!"] = {
199168,
},
["Lengua con pinchos"] = {
199176,
199178,
199187,
199335,
199392,
205417,
205418,
216910,
276314,
},
["A por la garganta"] = {
199179,
199182,
},
["Energizamiento de enlace de alma"] = {
199183,
},
["Argucia de Señor del Terror"] = {
199193,
},
["Destrozado"] = {
199194,
282010,
339480,
344874,
447513,
},
["Cetro de Toryl"] = {
199200,
},
["Controla ese genio"] = {
199201,
},
["Sed de batalla"] = {
199202,
199203,
200847,
410311,
419602,
419603,
419604,
},
["Matadero"] = {
199204,
280747,
352998,
354788,
},
["Sombras de la carne"] = {
199212,
},
["Noche oscura del alma"] = {
199214,
},
["Invocación infernal"] = {
199215,
199216,
234206,
234210,
235029,
},
["Vrykul ahogado"] = {
199217,
},
["Dulces almas"] = {
199220,
199221,
386620,
386621,
},
["Retirar a Zinnin"] = {
199223,
},
["Retirar a Jubeka"] = {
199224,
},
["Muro de fuego vil"] = {
199229,
199231,
199234,
},
["Conversación de Señor del Terror"] = {
199239,
},
["Lanzando rocas"] = {
199245,
217010,
217011,
372908,
383057,
},
["Voraz"] = {
199246,
273953,
274009,
276000,
290705,
294187,
428750,
428751,
447412,
1306308,
},
["Salto a salvo"] = {
199247,
199248,
},
["Ecos fatales"] = {
199257,
1260229,
},
["Llevado a la locura"] = {
199259,
199260,
},
["Deseo de muerte"] = {
199261,
274271,
274272,
274274,
274315,
275433,
275991,
331510,
},
["Invocar al profeta Velen"] = {
199263,
},
["Armonizar: de inicio a núcleo 1"] = {
199264,
},
["Armonizar: de núcleo 1 a 1-1a"] = {
199265,
},
["Armonizar: de núcleo 1 a 1-2"] = {
199266,
},
["Armonizar: de núcleo 1 a núcleo 2"] = {
199267,
},
["Armonizar: de núcleo 2 a núcleo 1"] = {
199268,
},
["Armonizar: de núcleo 2 a 2-2"] = {
199269,
},
["Armonizar: de núcleo 2 a 2-3"] = {
199270,
},
["Armonizar: de 1-1a a 1-1b"] = {
199271,
},
["Armonizar: de 1-1b a núcleo 1"] = {
199272,
},
["Armonizar: de 1-2 a inicio"] = {
199273,
},
["Armonizar: de 2-1 a núcleo 2"] = {
199274,
},
["Armonizar: de 2-2 a núcleo 2"] = {
199275,
},
["Armonizar: de 2-3 a núcleo 1"] = {
199276,
},
["Invocar al archidruida Hamuul Tótem de Runa"] = {
199277,
224335,
},
["Teletransporte a: 1-1a"] = {
199278,
},
["Brebaje renovador"] = {
199279,
},
["Escupitajo vil"] = {
199280,
},
["Combinación letal"] = {
199281,
199282,
231489,
},
["Teletransporte a: 1-1b"] = {
199283,
},
["Teletransporte a: 1-2"] = {
199285,
},
["Teletransporte a: núcleo 2"] = {
199286,
},
["Teletransporte a: 2-1"] = {
199288,
},
["Activador general"] = {
199289,
200206,
201232,
204950,
206527,
208624,
208872,
208948,
208949,
208950,
216522,
224248,
224334,
224345,
224351,
226545,
232588,
262221,
263335,
324873,
345012,
345016,
345017,
345018,
345101,
},
["Armonizar haz: amarillo"] = {
199291,
},
["Armonizar haz: verde"] = {
199293,
},
["Armonizar haz: morado"] = {
199294,
},
["Teletransporte a: inicio"] = {
199295,
},
["Piedra lunar superior"] = {
199296,
},
["Portal de hechizo: naturaleza"] = {
199298,
},
["Crear piedra portal de la Legión superior"] = {
199300,
},
["Activar portal superior"] = {
199301,
222032,
},
["Estado de planeo de cazador de demonios"] = {
199303,
},
["Nacimiento de vástago"] = {
199304,
},
["¡Tiburón!"] = {
199306,
199308,
199314,
199315,
262541,
262542,
262543,
262544,
},
["Invocar Torbellino"] = {
199307,
211461,
},
["Orden: ¡atacar!"] = {
199311,
},
["Eclosionar vástago"] = {
199313,
},
["Archivar muerte de jefe"] = {
199317,
},
["Retirar al Consejo"] = {
199319,
},
["Visión divina"] = {
199324,
},
["Libertad sin límites"] = {
199325,
305394,
},
["Golpe muy siniestro"] = {
199327,
},
["Purificación de los débiles"] = {
199330,
199360,
199427,
228473,
236184,
},
["Esclavizar a Beshtal"] = {
199336,
},
["Conversación de introducción 2"] = {
199353,
225432,
},
["Conversación de introducción 3"] = {
199354,
225433,
},
["Fase 1: puerto"] = {
199358,
225152,
},
["Hachazo rápido"] = {
199361,
},
["Agarrando conejo"] = {
199363,
},
["Nieblas de fusión"] = {
199364,
},
["Embozo de niebla"] = {
199365,
214478,
},
["Senda del tejedor de niebla"] = {
199366,
},
["Protección de Shaohao"] = {
199367,
},
["Legado de los Cresta Cuervo"] = {
199368,
},
["Almas de los malditos"] = {
199369,
216463,
216721,
216722,
216724,
244840,
},
["Sanación ampliada"] = {
199372,
},
["Remedios reconfortantes"] = {
199377,
},
["Conductor de almas de los malditos"] = {
199378,
231100,
},
["Invocar guardián de forestal Orestes"] = {
199381,
},
["Rugido enfurecedor"] = {
199382,
},
["Atadura espiritual"] = {
199384,
199387,
199391,
},
["Transformación de doliente"] = {
199386,
},
["Abrazo efímero"] = {
199388,
},
["Rastro de nieve"] = {
199390,
},
["Aplastamiento machacante"] = {
199394,
199410,
199414,
199462,
199467,
199504,
199505,
},
["Mylra"] = {
199395,
},
["Marcha del progreso"] = {
199398,
},
["Horno vil"] = {
199402,
254402,
},
["Absorber carga"] = {
199404,
},
["Aflicción"] = {
199405,
223296,
226494,
278860,
},
["Demonología"] = {
199406,
223301,
226497,
},
["Tesoros de Suramar"] = {
199416,
},
["Boceto: ojo de la profecía mortal"] = {
199417,
},
["Boceto: albaluz rápido"] = {
199418,
},
["Boceto: rubí sombrío maestro"] = {
199419,
},
["Ritual Sagrado"] = {
199422,
199423,
},
["Puro de corazón"] = {
199424,
210540,
},
["Ritual vil"] = {
199426,
199438,
252496,
},
["Luminiscencia"] = {
199428,
199435,
355575,
556606,
},
["Teletransporte a: 2-2"] = {
199436,
},
["Teletransporte a: 2-3"] = {
199437,
},
["Falce del Paso de la Muerte"] = {
199440,
216708,
},
["Luz vengadora"] = {
199441,
199443,
},
["Disonancia temporal"] = {
199442,
},
["Trauma mental"] = {
199445,
247776,
247777,
},
["Sacrificio definitivo"] = {
199450,
199452,
},
["Paseo a la deriva"] = {
199451,
},
["Salto a la deriva"] = {
199453,
},
["Almas benditas"] = {
199454,
},
["Bendición de gloria"] = {
199455,
1282496,
1282497,
},
["Difundir la palabra"] = {
199456,
},
["Ayudante de hoguera de Throndyr"] = {
199459,
},
["Cometa de Li Li"] = {
199463,
199464,
202474,
202475,
311877,
},
["Volar a casa de viajero del viento"] = {
199468,
},
["Retirada con salto"] = {
199470,
199474,
199551,
373946,
},
["Cólera de consumo"] = {
199472,
199646,
337128,
337130,
387065,
387066,
},
["Llama de pira de Throndyr"] = {
199473,
},
["Vínculo psíquico"] = {
199484,
199486,
},
["Esencia de la niebla"] = {
199485,
},
["Tejido onírico"] = {
199488,
},
["Iniciar Los demonios en nuestro seno"] = {
199491,
},
["Coger los Puños de los Cielos"] = {
199499,
199500,
199501,
200107,
},
["Al'burq"] = {
199502,
224657,
},
["Carga a la deriva"] = {
199503,
},
["Difundir la palabra: Protección"] = {
199507,
},
["Difundir la palabra: Libertad"] = {
199508,
},
["Trampas mejoradas"] = {
199518,
343247,
},
["Cólera del caballero"] = {
199521,
},
["Errante"] = {
199523,
199564,
},
["Valor de caballero"] = {
199524,
213613,
},
["Boceto: piedra parlante"] = {
199526,
},
["Puntería fina"] = {
199527,
199803,
338652,
},
["Uno con la manada"] = {
199528,
},
["Cobra asesina"] = {
199532,
201422,
},
["Carga del cruzado"] = {
199540,
},
["Corcel de gloria"] = {
199542,
199544,
199545,
},
["Teletransporte a: Arboleda de los Sueños"] = {
199549,
204983,
},
["Nova cargada"] = {
199554,
},
["Escena de cliente de ataque demoníaco"] = {
199555,
225500,
225644,
226700,
226847,
},
["Ataques brutales"] = {
199556,
199557,
},
["Completar Separación"] = {
199558,
},
["Invocar cometa"] = {
199559,
266200,
267038,
},
["Sentido de la injusticia"] = {
199561,
199566,
},
["Iniciar gesta de Karazhan"] = {
199562,
},
["Nieblas de vida"] = {
199563,
199565,
388548,
},
["Obliteración oscura"] = {
199567,
241672,
},
["Protocolo de devastación"] = {
199571,
199580,
},
["Nieblas danzantes"] = {
199573,
388701,
},
["Alucinaciones"] = {
199579,
203152,
203382,
203515,
203516,
280752,
},
["Cazando demonios"] = {
199585,
},
["Remolino de almas"] = {
199589,
199594,
199595,
199596,
},
["Poder del Asedio Brutal"] = {
199590,
},
["Poder de los Acantilados Rocosos"] = {
199591,
},
["Poder de la Tormenta Negra"] = {
199592,
},
["Poder del Abismo Aullante"] = {
199593,
},
["Boceto: ojo del sable"] = {
199597,
},
["Tesoro enterrado"] = {
199600,
},
["Calavera y tibias cruzadas"] = {
199603,
},
["Visiones fantasmales"] = {
199612,
199616,
200885,
},
["Materialización"] = {
199613,
241195,
453970,
},
["Vínculo de reyes"] = {
199614,
199620,
199621,
199622,
},
["Asalto a Mardum: Deflagración vil de propagador vil"] = {
199617,
},
["Transformación de guarda demonio"] = {
199623,
199635,
199637,
199639,
222311,
},
["Devorando"] = {
199629,
199705,
330854,
},
["Caja celeste"] = {
199644,
239453,
239944,
243347,
244538,
297309,
},
["Feral"] = {
199649,
201403,
223258,
226747,
226774,
287224,
347840,
},
["Armas de leyenda: elección del jugador"] = {
199653,
},
["Crear fragmentos de piedra superior"] = {
199659,
},
["Bendición de Yu'lon"] = {
199665,
199668,
199671,
210110,
},
["Abrásalos"] = {
199666,
},
["Daga maligna"] = {
199674,
},
["Torre destruida 2"] = {
199675,
218619,
224903,
224904,
},
["Torre destruida 3"] = {
199676,
224905,
},
["Furia del trueno"] = {
199681,
},
["Crematoria destrozada"] = {
199684,
},
["Forzar añadir anuncio"] = {
199688,
199692,
199716,
219968,
219971,
219972,
219973,
219974,
224898,
224961,
224962,
224963,
224964,
224965,
224966,
237860,
},
["Seguidora: Li Li Cerveza de Trueno"] = {
199697,
},
["Trampero aturde a jugador"] = {
199698,
},
["Trampero activa aturdimiento"] = {
199702,
},
["Disciplina"] = {
199704,
419835,
419839,
419852,
420561,
},
["Sus números son legión: Haz vil"] = {
199707,
},
["Teletransporte a: Templo del Reposo del Dragón"] = {
199711,
},
["Pasiva de arma de lava equipada"] = {
199715,
},
["Forzar añadir cerebro"] = {
199717,
224949,
250785,
},
["Embozo de invierno"] = {
199719,
214975,
228579,
359011,
372114,
372115,
},
["Aura de descomposición"] = {
199720,
199721,
228581,
232352,
},
["Fiebre de la cripta"] = {
199722,
},
["Vida y muerte"] = {
199723,
288855,
},
["Pandemia"] = {
199724,
199799,
},
["Grito indómito"] = {
199726,
},
["Cogiendo..."] = {
199728,
203480,
213015,
257831,
318682,
409680,
},
["Asfixiar a Revil"] = {
199735,
},
["Piedra de resguardo rúnica"] = {
199739,
199769,
},
["Llamar a ancestro"] = {
199741,
200969,
},
["Poder del ancestro"] = {
199747,
},
["Ataduras de la Pesadilla"] = {
199752,
222687,
},
["Ulthalesh soltada"] = {
199756,
199771,
},
["Fervor vil"] = {
199758,
199760,
199761,
199773,
221632,
221633,
222902,
},
["Examinar tomo"] = {
199759,
},
["Reunir flores"] = {
199763,
},
["Atrapar alma"] = {
199764,
199766,
},
["Ataque contundente"] = {
199772,
},
["Base de Drenar alma"] = {
199781,
},
["Volar a los Claros de Tirisfal"] = {
199782,
199793,
199794,
},
["Boceto: sortija de albaluz"] = {
199783,
},
["Boceto: sortija profética"] = {
199784,
},
["Boceto: sortija de La Vorágine"] = {
199785,
},
["Conducto"] = {
199787,
272450,
272451,
1214153,
1214154,
1214219,
1253625,
1253637,
1253654,
1253656,
1266599,
1270600,
1292463,
1302550,
},
["Desvanecerse en el Sueño Esmeralda"] = {
199790,
199791,
200640,
206552,
206553,
},
["Runa Arcana"] = {
199792,
200480,
200483,
200629,
221769,
228518,
254082,
386493,
},
["Soy las armas de la tormenta"] = {
199795,
},
["Orbe protector"] = {
199797,
},
["Barra de energía"] = {
199800,
338726,
429974,
442274,
470364,
1310147,
},
["Niebla de sabiduría de Shaohao"] = {
199806,
199875,
199877,
199878,
199879,
199880,
199881,
199882,
},
["Golpes de traslación"] = {
199809,
199810,
199811,
199812,
199864,
},
["Maligno psíquico"] = {
199824,
211522,
},
["Espíritu vil"] = {
199829,
199831,
199836,
},
["Siempre sin envainar"] = {
199832,
},
["Runa de activación"] = {
199840,
},
["Interactuar de prueba"] = {
199841,
275333,
},
["Lanzamiento inverso"] = {
199843,
200467,
391336,
412385,
},
["¡Púa glacial!"] = {
199844,
},
["Tortura psíquica"] = {
199845,
400572,
},
["Cancelar a Da-Nel"] = {
199846,
},
["Zurra monumental"] = {
199848,
},
["Demencia persistente"] = {
199849,
},
["San'layn"] = {
199855,
},
["Recuperando las armas de la tormenta"] = {
199859,
199860,
199862,
199863,
},
["Fortificación Arcana"] = {
199861,
199865,
},
["Casco"] = {
199867,
246839,
266932,
},
["Crédito - Gesta completada"] = {
199868,
200229,
},
["Absorción rúnica"] = {
199871,
},
["Gesta de calentamiento de adquisición de sacerdote Sombra"] = {
199874,
},
["Relámpago desatado"] = {
199884,
199886,
},
["Niebla de Sheilun"] = {
199887,
199888,
199894,
},
["Selección de objetivo de Fragor de las Sombras"] = {
199919,
288899,
288911,
312685,
},
["Dominancia de la Naturaleza"] = {
199922,
},
["Ojo de Azshara"] = {
199944,
},
["Recuperar las Garras de Ursoc"] = {
199953,
199960,
199963,
},
["Terror de fragilidad"] = {
199954,
},
["Conversación - Khadgar sube escaleras"] = {
199955,
},
["Veneno abisal"] = {
199956,
200024,
200036,
200040,
},
["Cartel"] = {
199958,
199959,
},
["Otorgar boceto: colgante de rubí sombrío hechicero"] = {
199968,
},
["Otorgar boceto: medallón de albaluz bendito"] = {
199970,
},
["Cauce de salud mejorado"] = {
199973,
199998,
},
["Otorgar boceto: gargantilla de pandemonita retorcida"] = {
199974,
},
["Otorgar boceto: colgante de rubí sombrío sutil"] = {
199975,
},
["Otorgar boceto: collar tranquilo de profecía"] = {
199976,
},
["Otorgar boceto: gargantilla de pandemonita vengativa"] = {
199977,
},
["Agujero de gusano en Dalaran"] = {
199978,
199981,
209230,
},
["Otorgar boceto: amuleto de La Vorágine nemoroso"] = {
199979,
},
["Manejar cañón"] = {
199980,
},
["Otorgar boceto: collar intrépido de profecía"] = {
199982,
},
["Otorgar boceto: amuleto de La Vorágine antiguo"] = {
199983,
},
["Otorgar boceto: medallón de albaluz recto"] = {
199984,
},
["Otorgar boceto: gorjal de piedra furia sanguinaria"] = {
199987,
},
["Otorgar boceto: gorjal de piedra furia macabro"] = {
199988,
},
["Dejar de canalizar"] = {
199989,
199990,
},
["Boceto: collar de clase"] = {
199991,
},
["Fallo de portal"] = {
199994,
234815,
},
["Temporal de Larry"] = {
199995,
},
["Sombras borrosas"] = {
200002,
200003,
},
["Sobrecarga del portal"] = {
200005,
200104,
200353,
},
["Aniquilación vil"] = {
200006,
200007,
200008,
},
["Agarrar a Zelifrax"] = {
200016,
200017,
200018,
},
["Invocar a Panzagusano"] = {
200022,
},
["Señal de virtud"] = {
200025,
},
["Rastro corrosivo"] = {
200031,
200034,
200037,
200042,
200043,
},
["Invocar carcelero"] = {
200032,
200038,
200039,
202115,
209260,
},
["Encarcelado"] = {
200033,
353446,
361880,
1224572,
1237836,
1237838,
1237843,
},
["Campo de atenuación de Sagrado"] = {
200035,
},
["Cancelar Panzagusano"] = {
200044,
},
["Movilizarse para la guerra - Abandonar"] = {
200045,
},
["Autoaturdimiento perpetuo"] = {
200046,
336176,
1294541,
},
["Activación de piedra de resguardo"] = {
200047,
},
["Pesadilla apocalíptica"] = {
200050,
200067,
204502,
221062,
221063,
221068,
221267,
221268,
431587,
431588,
},
["Ojo de Azzorok"] = {
200060,
},
["Invocar a Atraquito"] = {
200061,
200246,
},
["Sangre"] = {
200079,
223175,
226514,
412067,
412073,
1245001,
1245012,
1245053,
1245965,
1245969,
1245971,
1253221,
},
["Profano"] = {
200080,
223193,
226516,
},
["Teletransporte a: Camino del Sueño"] = {
200083,
200085,
204960,
205045,
206989,
213309,
433913,
},
["Muertos y malditos"] = {
200094,
202243,
},
["Extraer corazón"] = {
200095,
},
["Sacrificar alma"] = {
200099,
200105,
},
["Mordisco monumental"] = {
200100,
},
["Almas prestadas"] = {
200101,
},
["Jugador escuchando a líderes"] = {
200102,
202552,
228893,
},
["Herida sangrienta"] = {
200103,
231999,
},
["Red de forestal"] = {
200108,
206755,
},
["Libro misterioso"] = {
200109,
231937,
},
["Fuego del apocalipsis"] = {
200111,
},
["Teletransporte a la costa"] = {
200112,
234325,
234328,
},
["Coger la Fauce del Maldito"] = {
200114,
200134,
200136,
200143,
201206,
},
["Teletransporte a: El Cubil de Ursoc"] = {
200117,
},
["Estela de Luz"] = {
200128,
234946,
},
["Invocar protector infernal"] = {
200129,
},
["Boceto: ganzúa con joyas"] = {
200151,
},
["Fauce del Maldito"] = {
200152,
205138,
},
["Teletransporte a: Santuario de Ursoc"] = {
200164,
},
["Caída de escombros 01"] = {
200169,
203006,
},
["Prenda de la Primera Arcanista"] = {
200170,
},
["Sable vil"] = {
200175,
200176,
},
["Muro de las Sombras"] = {
200181,
241598,
241937,
},
["Destripe degenerativo"] = {
200182,
440084,
},
["Apoteosis"] = {
200183,
},
["Asignar crédito, desaparición de objetivo"] = {
200184,
},
["Icor de la Pesadilla"] = {
200188,
200190,
200191,
212854,
222015,
222023,
222025,
222027,
},
["Reciclar"] = {
200193,
200355,
205775,
209157,
},
["Nova aterradora"] = {
200194,
},
["Invocar mensajero"] = {
200197,
},
["Censura"] = {
200199,
},
["Modo de martillo automático"] = {
200204,
200205,
},
["Colocar ramo"] = {
200207,
},
["Explosión de agua estancada"] = {
200208,
201397,
},
["Ángel guardián"] = {
200209,
345108,
345201,
440151,
},
["Modo de detección de fallos"] = {
200210,
200211,
414476,
},
["Modo de fuegos artificiales"] = {
200212,
200214,
367411,
},
["Modo de distribución de tentempiés"] = {
200215,
200216,
367415,
},
["Modo de alhajas"] = {
200217,
200218,
367412,
},
["Modo de combate pilotado"] = {
200219,
200220,
203465,
203466,
},
["Modo de generador de agujeros de gusano"] = {
200221,
200222,
414477,
},
["Modo de yunque térmico"] = {
200223,
200225,
},
["La llamada a la guerra"] = {
200226,
},
["Telaraña enredada"] = {
200227,
200230,
200237,
200251,
200284,
200288,
248588,
248590,
248591,
248592,
},
["Invocar oculus"] = {
200228,
},
["Alimentarse de los débiles"] = {
200238,
214224,
214229,
},
["Sigilo superior"] = {
200244,
200544,
217930,
},
["Invocación de guardia vil del barón Tajada"] = {
200245,
},
["Fuego descontrolado"] = {
200249,
200250,
},
["Aceptando sable vil"] = {
200255,
},
["Deflagración en fase"] = {
200256,
219534,
235836,
},
["Próximamente"] = {
200259,
205599,
205623,
205624,
264186,
265949,
268044,
270559,
271464,
275459,
279622,
319674,
322117,
432645,
1259001,
1264258,
},
["Invocar esbirro Arcano"] = {
200260,
230931,
231261,
235834,
},
["Golpe rompehuesos"] = {
200261,
},
["Coger a Thas'dorah"] = {
200262,
200264,
200267,
200269,
},
["Aura canalizadora de torreta"] = {
200266,
203193,
},
["Disparo de torreta"] = {
200268,
203192,
},
["Meter a Jabrul en cajón"] = {
200270,
},
["Desenredo"] = {
200272,
233673,
253505,
},
["Efecto de Desenredo"] = {
200277,
233674,
},
["Thas'dorah"] = {
200279,
},
["Enviar a Jabrul por correo"] = {
200280,
},
["Armonizar: de inicio a final"] = {
200281,
},
["Teletransporte: de inicio a final"] = {
200283,
},
["Paranoia creciente"] = {
200289,
},
["Amplificar aflicciones"] = {
200290,
},
["Baile de cuchillos"] = {
200291,
200325,
235823,
235824,
241064,
241065,
},
["Toque diestro"] = {
200293,
},
["Aflicción duradera"] = {
200295,
},
["Expulsar oscuridad"] = {
200296,
1293614,
},
["Bendiciones de la Mano de Plata"] = {
200298,
},
["Caballero de la Mano de Plata"] = {
200302,
211422,
218735,
218736,
218737,
},
["Ensalmador de formas"] = {
200308,
236245,
236248,
236303,
236310,
236311,
236312,
},
["Efecto de Ensalmador de formas"] = {
200310,
},
["Templario de la Luz"] = {
200311,
},
["Tratamiento de choque"] = {
200315,
},
["Justicia con sacrificio"] = {
200316,
},
["Antracito de magma"] = {
200318,
},
["Sanación enfocada"] = {
200326,
},
["Terror sobrecogedor"] = {
200329,
241021,
241030,
},
["Trampa de telemántico"] = {
200330,
296202,
296204,
301204,
301209,
},
["Desaparición felina"] = {
200334,
},
["Siempre sin envainar, solo mano derecha"] = {
200336,
},
["Potenciación demoníaca mejorada"] = {
200339,
},
["Temple demoníaco"] = {
200340,
389590,
1266307,
},
["Morir 10 segundos"] = {
200342,
},
["Jabrul en tienda"] = {
200346,
},
["Llama bramante"] = {
200350,
},
["Carga demoníaca"] = {
200352,
253036,
253037,
253040,
},
["Paranoia inducida"] = {
200359,
},
["Rotar arriba"] = {
200360,
},
["Rotar abajo"] = {
200361,
},
["Rotar a la izquierda"] = {
200362,
},
["Rotar a la derecha"] = {
200363,
},
["Salir del dispositivo de joyería"] = {
200365,
},
["Bloqueador de cristal"] = {
200367,
},
["Temblor de cámara tras terremoto 10s"] = {
200368,
208447,
227997,
242604,
},
["Látigo del infierno"] = {
200371,
},
["Endiablado"] = {
200372,
},
["Vindicador"] = {
200373,
200376,
},
["Misión de rastreo - W1 - Introducción de Illidari completa"] = {
200377,
228347,
},
["Prosperidad"] = {
200383,
},
["Lluvia de diablillos"] = {
200393,
200394,
200398,
},
["Pelaje reforzado"] = {
200395,
280541,
393618,
},
["Robustez de Ursoc"] = {
200399,
280013,
280161,
280165,
393611,
},
["Carne salvaje"] = {
200400,
},
["Cabezón"] = {
200401,
},
["Primavera perpetua"] = {
200402,
},
["Borrar registro de vendedor"] = {
200403,
},
["Protección de la Luz"] = {
200407,
220073,
220103,
220108,
250893,
250895,
414382,
414397,
414399,
416799,
416806,
461243,
},
["Garras dentadas"] = {
200409,
273624,
334971,
},
["Boceto: JewelCraft"] = {
200410,
},
["Entereza bestial"] = {
200414,
},
["Instintos agudizados"] = {
200415,
},
["Oleada de tótem"] = {
200416,
},
["Energía vil infecta"] = {
200417,
200420,
250302,
250303,
},
["Luz salvadora"] = {
200421,
200423,
211426,
},
["Protección de Tyr"] = {
200430,
211210,
},
["Regalo de lechúcico lunar"] = {
200433,
},
["Pisotón salvaje"] = {
200436,
200437,
203916,
203917,
204562,
204563,
220959,
220961,
247106,
1258288,
},
["Mordeduras sañosas"] = {
200440,
},
["Tormento corruptor"] = {
200448,
},
["Armas osadas"] = {
200450,
},
["Piedra de hechizo"] = {
200451,
212225,
},
["Piedra de salud de la Legión"] = {
200452,
},
["Destripar liebre"] = {
200454,
},
["Capturar liebre"] = {
200457,
},
["Cañones de Fuego Infernal periódico 2"] = {
200462,
224958,
},
["Cañones de Fuego Infernal periódico 3"] = {
200464,
224960,
},
["Grieta vil"] = {
200465,
224907,
},
["Potenciador de entorno sónico"] = {
200466,
210413,
210437,
210563,
210624,
225005,
225006,
},
["Recalibrado"] = {
200468,
200469,
300759,
},
["Runa activadora"] = {
200471,
259788,
259800,
259801,
259802,
},
["Alasombra"] = {
200472,
218451,
},
["Poder de la Mano de Plata"] = {
200474,
200656,
200657,
},
["Modificar escala 25%"] = {
200477,
},
["Segundo amanecer"] = {
200482,
278074,
431474,
456766,
},
["Esperar aquí"] = {
200484,
200593,
},
["Crear ámbar intenso mortal de imitación"] = {
200485,
},
["Crear azsunita rápida de imitación"] = {
200486,
},
["Crear ópalo de reina maestro de imitación"] = {
200487,
},
["Frenesí de terracechador"] = {
200489,
},
["Aullido del abismo"] = {
200498,
},
["Descarga de caos mejorada"] = {
200501,
456951,
},
["Alma angustiada"] = {
200502,
200510,
204455,
204456,
208102,
253628,
},
["Aliento de pantano"] = {
200507,
},
["Conversación: Historia de Kipp"] = {
200508,
},
["Almas angustiadas"] = {
200511,
202606,
202607,
202608,
202609,
203697,
203698,
203699,
203700,
203789,
203792,
203918,
204457,
242034,
242035,
242036,
253627,
253629,
1259235,
},
["Zarpas ensangrentadas"] = {
200515,
214995,
},
["Cañón de iones"] = {
200520,
},
["Hacha inferno"] = {
200525,
},
["Conversación: guardias kóbold"] = {
200534,
},
["Ofrecer guadaña"] = {
200537,
},
["Impacto de sangre"] = {
200539,
200553,
267231,
317935,
},
["Apuñalar a Valorn"] = {
200543,
},
["Terror de caos"] = {
200546,
200548,
461917,
},
["Activar señal"] = {
200547,
200556,
229400,
307953,
},
["Muerte de Valorn"] = {
200558,
},
["Lamiendo heridas"] = {
200561,
},
["Quemadura de la media luna"] = {
200567,
},
["Invocar criaturas de vuelo"] = {
200569,
},
["Hoja llameante"] = {
200570,
200573,
403594,
},
["Rugido enloquecedor"] = {
200580,
304101,
357503,
},
["Habla con Ardonu"] = {
200581,
},
["Teletransporte: inicio (desde la deriva)"] = {
200584,
},
["Barrido degenerativo"] = {
200589,
357505,
},
["Introducción de título: Guarida de Ursoc"] = {
200590,
},
["Abrir portal vil"] = {
200597,
},
["Cosmético de cámara"] = {
200613,
215855,
},
["Resonancia vil"] = {
200615,
234464,
234476,
241654,
},
["Destripe frenético"] = {
200620,
357827,
},
["Vuelo a la zona - Maestro"] = {
200624,
},
["Mordisco enorme"] = {
200626,
},
["Energía vil potenciadora"] = {
200627,
200634,
},
["Atraer luciérnagas"] = {
200628,
},
["Chirrido desconcertante"] = {
200630,
200631,
},
["Ira oscura"] = {
200632,
},
["Valhallas: desde el terreno de caza"] = {
200633,
},
["Escultor de magma"] = {
200637,
200641,
},
["Aroma de amapola"] = {
200645,
},
["Mutación profana"] = {
200646,
201934,
222372,
222393,
},
["Adam's Hunter's Mark Aura Random"] = {
200650,
},
["Liberación de Tyr"] = {
200652,
200653,
200654,
214855,
1241275,
},
["Lluvia estelar"] = {
200658,
204383,
204402,
204407,
213629,
213631,
213632,
213635,
278117,
278118,
278120,
278121,
327374,
417790,
417793,
417795,
424617,
424679,
424680,
440440,
440445,
1299372,
1299375,
1299376,
},
["Flema babosa"] = {
200661,
},
["Forma de araña"] = {
200666,
},
["Cristal rajado"] = {
200672,
227168,
},
["Girar cancela fallo"] = {
200676,
},
["Toxina de la Pesadilla"] = {
200684,
},
["Semblante destrozado"] = {
200689,
200691,
200692,
200696,
200701,
200702,
},
["Mención de los Vengadores de Hyjal"] = {
200706,
},
["Mención de los Celadores de Baradin"] = {
200707,
},
["Mención del Clan Faucedraco"] = {
200708,
},
["Mención de los Guardianes de Hyjal"] = {
200709,
},
["Mención del Mando Grito Infernal"] = {
200710,
},
["Mención de los Ramkahen"] = {
200711,
},
["Mención del Anillo de la Tierra"] = {
200712,
},
["Mención de Therazane"] = {
200713,
},
["Mención del Clan Martillo Salvaje"] = {
200714,
},
["Paso del Vacío"] = {
200718,
200719,
236993,
236994,
287275,
473215,
473293,
473294,
473295,
1223157,
1227299,
1227355,
1227359,
1227361,
1237205,
1239520,
1239526,
},
["Chaparrón celestial"] = {
200726,
},
["Marca de Mama'zula"] = {
200730,
},
["Invocar a cazador de Mama'zula"] = {
200731,
},
["Molestia aérea"] = {
200733,
},
["Escena de las arañas"] = {
200735,
},
["Elegir especial"] = {
200736,
},
["Tejedura vil"] = {
200748,
200750,
},
["Activar especialización"] = {
200749,
218386,
300166,
},
["Arrojar veneno"] = {
200751,
224453,
},
["Esbirro volátil"] = {
200756,
},
["Esbirro explosivo"] = {
200757,
},
["Hoja de la penumbra"] = {
200758,
246332,
1269214,
1269669,
},
["Oscuridad reconfortante"] = {
200759,
393970,
393971,
},
["Raíces terrestres"] = {
200760,
},
["Desactivación"] = {
200763,
200774,
},
["Polinización vil"] = {
200764,
200766,
},
["Desafiar a Odyn"] = {
200765,
227299,
},
["Carga propulsora"] = {
200768,
200769,
200770,
200771,
},
["Escudo de maná robado"] = {
200773,
},
["Hoja de hechizo Nocheterna"] = {
200777,
200779,
},
["Sombra enredada"] = {
200778,
},
["Técnica expandida"] = {
200780,
},
["Flema de demonio"] = {
200782,
200783,
},
["\"Beber\" poción antigua"] = {
200784,
},
["Zombificar"] = {
200787,
202888,
210128,
},
["Activación Arcana"] = {
200790,
},
["Bastón Nocheterna"] = {
200794,
200795,
},
["Escudo Nocheterna"] = {
200796,
200797,
200823,
},
["Volar a La Isla Errante"] = {
200799,
217818,
217819,
217820,
},
["De madera"] = {
200807,
},
["Marcador de Paseo en el tiempo de Cataclysm"] = {
200811,
200812,
201001,
1214533,
},
["Zarpas sangrientas"] = {
200814,
200815,
296261,
296263,
385737,
},
["Tierra podrida"] = {
200817,
200822,
1297700,
1297701,
},
["Fuego lunar doble"] = {
200818,
372567,
},
["Agarre de parra"] = {
200826,
},
["Almas torturadas"] = {
200827,
200828,
200830,
},
["Súplica"] = {
200829,
},
["Imágenes de la Pesadilla"] = {
200833,
200834,
},
["Efecto de ángel sollozante"] = {
200837,
},
["Comida para el basilisco"] = {
200842,
},
["Ira de los Valarjar"] = {
200845,
},
["Orestes Torvis"] = {
200848,
},
["Cólera y furia"] = {
200849,
386045,
392936,
392937,
},
["Pelaje adaptable"] = {
200850,
200940,
200941,
200942,
200943,
200944,
200945,
},
["Ira del durmiente"] = {
200851,
214844,
219432,
},
["Pelaje sangriento"] = {
200854,
201671,
1307881,
},
["Abrazo de la Pesadilla"] = {
200855,
},
["Ira descontrolada"] = {
200856,
231854,
231881,
231896,
247403,
1286945,
1286946,
1301000,
1301007,
},
["Cicatrices de guerra"] = {
200857,
200954,
},
["Sobrecargar escudo"] = {
200858,
},
["Afán de sangre"] = {
200859,
273420,
273423,
273428,
393950,
393951,
},
["Fuerza sin par"] = {
200860,
200977,
},
["Rabioso enfurecido"] = {
200861,
},
["Consola sobrecargada"] = {
200862,
},
["Sentir muerte"] = {
200863,
200979,
},
["Invocar a guardián de Oculeth"] = {
200864,
},
["Mantener invocación: guardián de Oculeth"] = {
200865,
},
["Maestro de la tríada"] = {
200868,
},
["Cólera de Helya"] = {
200870,
200980,
},
["Caos encauzado"] = {
200871,
200876,
383485,
383486,
},
["Campeón de Odyn"] = {
200872,
200986,
},
["Fuegos de Odyn"] = {
200874,
200996,
},
["Fuerza irresistible"] = {
200875,
201009,
280731,
383290,
383292,
393967,
393968,
},
["Visual"] = {
200882,
292930,
306443,
306939,
306950,
306951,
331034,
341569,
341939,
341942,
341964,
345131,
345264,
345678,
347559,
349330,
350437,
353076,
354329,
354640,
354679,
354683,
354728,
354729,
354730,
359929,
361486,
361575,
361623,
369907,
369917,
369962,
369963,
369978,
370269,
370331,
370446,
370569,
370869,
371101,
371291,
371734,
371933,
372000,
373591,
376874,
377054,
377055,
377059,
382611,
384198,
384378,
384403,
384674,
384675,
384678,
384680,
385038,
385044,
385045,
385133,
385138,
385140,
385144,
385146,
385148,
385155,
385160,
385163,
385164,
385198,
385199,
385200,
385202,
385203,
385204,
385205,
385206,
385208,
385209,
385246,
385247,
385248,
385249,
385250,
385251,
385252,
385254,
385255,
385257,
393888,
393890,
393906,
393918,
393929,
393932,
393934,
393936,
397366,
403244,
403245,
403246,
403247,
403248,
403249,
403250,
403251,
404995,
405008,
405009,
405010,
405011,
405012,
405013,
405014,
405909,
420620,
425969,
425971,
425972,
425975,
425977,
425978,
425982,
425983,
436657,
443004,
448990,
453931,
453935,
454220,
454282,
454288,
458527,
458528,
458529,
458530,
458531,
458532,
458533,
458534,
458535,
458536,
458537,
458539,
458540,
458541,
458542,
458544,
458547,
458548,
458550,
458551,
458552,
458553,
458554,
458555,
458556,
458557,
458558,
458559,
458560,
458561,
458563,
458564,
458565,
458566,
458567,
458568,
458569,
458570,
458571,
1219737,
1238039,
1238041,
1238043,
1238044,
1238083,
1238172,
1238854,
1239096,
1240234,
1244323,
1244352,
1244358,
1244363,
1244368,
1244369,
1244370,
1244371,
1286823,
1291361,
1300798,
1302773,
1302827,
1302832,
1302837,
1302864,
1302877,
1302883,
1302886,
1302896,
1302973,
1303045,
1304388,
1305911,
1306016,
1306019,
1306020,
1306021,
1306023,
1306026,
1306047,
1306051,
1306053,
1306054,
1306057,
1306971,
1307028,
1307031,
1307033,
1307200,
1307201,
1307203,
1307206,
1307214,
1307215,
1307216,
1307218,
1307270,
1307512,
1307513,
1307584,
1308354,
1308617,
1308618,
1308619,
1308622,
1308623,
1308626,
1308628,
1308629,
1308942,
1308943,
1308994,
1308996,
1308997,
1308999,
1309004,
1309019,
1309731,
1309732,
1309733,
1309735,
1309751,
1309778,
1309779,
1309780,
1309781,
1309783,
1310207,
1312207,
1312218,
1316858,
1316860,
1316861,
1316862,
1316863,
1316924,
1316925,
1316929,
1316930,
1317182,
},
["Vínculo de imagen"] = {
200887,
},
["Alas de cazador de demonios"] = {
200888,
},
["Invocar a Jace Tejeoscuro"] = {
200891,
},
["Efecto de estatua de elfo de la noche"] = {
200917,
},
["Explosión de Escudo vil"] = {
200918,
200919,
205080,
205081,
},
["Luz del amanecer"] = {
200920,
},
["Atenuar la Luz"] = {
200923,
},
["Solsticio de verano"] = {
200928,
},
["Tajo de caos"] = {
200930,
222623,
},
["Piedra de muerte"] = {
200932,
200957,
201248,
324346,
324365,
},
["Crear gema"] = {
200934,
212125,
212134,
212137,
398430,
},
["Baluarte con pinchos"] = {
200936,
200938,
200939,
200950,
},
["Objetivo de Piedra de muerte"] = {
200952,
201036,
},
["Apostar seguidora: Li Li"] = {
200955,
},
["Natormento"] = {
200960,
200961,
200966,
212020,
212021,
212024,
212025,
},
["Ídolo de alivio"] = {
200962,
200964,
200965,
},
["Invocar: Dorion"] = {
200973,
},
["Oculeth lucha contra Thwen"] = {
200983,
},
["Campo de defensa contra las Sombras"] = {
200984,
},
["Ojos explosivos de Kethrazor"] = {
200987,
200998,
200999,
},
["Potenciación periódica"] = {
200991,
},
["Asalto cruel"] = {
200992,
200994,
444687,
444694,
444696,
},
["Ojos verdes"] = {
200995,
},
["Toque estelar"] = {
200997,
201000,
},
["¡Martillo de Escoria está contigo!"] = {
201002,
201004,
201005,
},
["Armadura de distorsión"] = {
201011,
},
["Electrocución Arcana"] = {
201021,
420138,
1215977,
1236263,
1249818,
1250550,
1250553,
1250555,
1277451,
1278882,
},
["Hoja aterradora"] = {
201026,
233403,
},
["Ojo acuoso de Kethrazor"] = {
201033,
201035,
},
["Pozo de locura"] = {
201040,
},
["Arcanoinfusión"] = {
201053,
201059,
},
["Thwen lucha contra Oculeth"] = {
201054,
},
["Transición a encuentro de Thwen"] = {
201058,
},
["Poción de frenesí"] = {
201061,
},
["¡Abatido!"] = {
201062,
},
["Hiperactivo"] = {
201063,
201064,
},
["Pisotón profanador"] = {
201065,
},
["Limpieza de batería forjada con luz"] = {
201069,
},
["Adorno reluciente de Guraturdido"] = {
201072,
201323,
},
["Cazador de serpientes (reemplazar)"] = {
201078,
},
["Tácticas Mok'Nathal"] = {
201081,
},
["Senda de los Mok'Nathal"] = {
201082,
},
["Unirse al grupo"] = {
201087,
201317,
207411,
207770,
210283,
212162,
212218,
235937,
235938,
235939,
},
["Pisotón de dragón"] = {
201088,
470967,
},
["Esclavizado"] = {
201089,
204831,
211680,
222424,
268192,
299156,
303622,
323961,
},
["Atracador del Tiempo Infinito"] = {
201098,
},
["Reactivar los resguardos: misil de resguardo de cazador de demonios"] = {
201109,
},
["Destruyendo estabilizador"] = {
201112,
},
["Encuentro con la Reina: Aceptar misión"] = {
201114,
},
["Órdenes para los capitanes: Aceptar misión"] = {
201115,
},
["Tempestad enfurecida"] = {
201119,
224865,
224866,
224867,
224868,
227804,
227811,
228674,
367797,
367798,
367801,
375066,
375082,
375424,
376637,
},
["Explosión de raíces"] = {
201123,
201129,
201145,
},
["Marca de explosión 02"] = {
201130,
},
["Muerte de Thwen"] = {
201131,
},
["Teletransportarse fuera del encuentro de Thwen"] = {
201156,
},
["Alquitrán muy pegajoso"] = {
201158,
236699,
},
["Láser de dedo delta X-tremo"] = {
201159,
},
["Reaccionar: más de 11 p. de salud"] = {
201161,
},
["Seguidor: Ritssyn Testallama"] = {
201163,
},
["Reaccionar: más de 99 p. de salud"] = {
201164,
},
["Seguidora: Lulubelle Chispobang"] = {
201166,
207253,
},
["Un maestro invocador"] = {
201169,
204551,
},
["Simulador de Alamuerte"] = {
201179,
201184,
},
["Vida desenfrenada"] = {
201180,
201181,
201182,
201183,
},
["Florecimiento degenerativo"] = {
201185,
201186,
},
["Invocar sacudidor"] = {
201187,
},
["Espíritus gemelos"] = {
201190,
},
["Explosión aterradora"] = {
201191,
},
["Llevando a Oculeth"] = {
201194,
225473,
},
["Llevar a Oculeth"] = {
201195,
},
["Atadura de las Sombras"] = {
201196,
252875,
252879,
270954,
},
["Experto en trampas de acero"] = {
201199,
},
["Recoger a Oculeth"] = {
201200,
},
["Doble golpe"] = {
201203,
201225,
},
["Transición de la sede"] = {
201205,
205574,
},
["Mensajera de Ravenholdt"] = {
201208,
},
["Invocar Tronaforjado"] = {
201209,
201221,
},
["No mates al mensajero"] = {
201212,
},
["Invocar obliterador Tronaforjado"] = {
201215,
},
["Crecimiento hibernante"] = {
201216,
},
["Zarpa aplastante"] = {
201219,
427670,
472544,
},
["Ataque de sangre"] = {
201226,
201227,
201229,
201231,
436209,
},
["Abrir..."] = {
201228,
210480,
},
["Temporizador de Crecimiento hibernante"] = {
201230,
},
["Patadas rotatorias"] = {
201233,
},
["Entregar mensaje"] = {
201234,
323382,
},
["Don de la Naturaleza"] = {
201236,
424997,
425397,
426983,
426984,
426985,
},
["Bomba de ardillas de elementium"] = {
201240,
201241,
201243,
},
["Yelmo antiguo de los elfos de la noche"] = {
201244,
},
["Descarga acuática fétida"] = {
201245,
},
["Chorro hediondo"] = {
201246,
201247,
},
["Azote brul"] = {
201249,
201873,
},
["Explosión de jaula"] = {
201252,
210482,
},
["Carta lacrada"] = {
201253,
201264,
214082,
},
["Sombras en colapso"] = {
201255,
201256,
201287,
303517,
303519,
},
["Guardia de cólera encadenado"] = {
201258,
},
["Guardia vil encadenado"] = {
201260,
},
["Señor vil encadenado"] = {
201262,
},
["Desactivando..."] = {
201265,
320140,
1257119,
1264640,
1264642,
},
["Escudo acuoso"] = {
201268,
298826,
},
["Esputo vil"] = {
201269,
201299,
211310,
211311,
213594,
213595,
213596,
213597,
213598,
213599,
230063,
230065,
250776,
250777,
253387,
1214545,
},
["Bomba de sangre"] = {
201272,
201273,
254153,
254154,
1275964,
1302085,
1308982,
},
["Carta destruida"] = {
201275,
201292,
},
["Nunca dejes atrás a un caballero"] = {
201277,
},
["Venado Cuerno Pétreo"] = {
201284,
},
["¡Deflagración!"] = {
201291,
423629,
462877,
464682,
},
["Misil de Rompenieblas"] = {
201294,
},
["Bomba de bomba de ardillas"] = {
201302,
201303,
201305,
201311,
201313,
201443,
},
["Invocar fragmento de rogg"] = {
201307,
},
["Aullido de las profundidades"] = {
201309,
},
["Dignificado"] = {
201314,
},
["Transformar: merodeador de montaña"] = {
201316,
},
["Activar puerta secreta"] = {
201324,
209893,
},
["Beneficio de bonus de Tormento"] = {
201327,
},
["Combate"] = {
201346,
212700,
212702,
223586,
226393,
227005,
227006,
319729,
},
["Punta de la espada de Brutarg"] = {
201348,
},
["Festín suculento"] = {
201351,
201515,
201542,
201562,
206835,
206838,
207502,
207503,
207505,
462857,
1232247,
},
["Festín copioso de Suramar"] = {
201352,
201516,
201543,
201563,
},
["Plantando semilla"] = {
201353,
205446,
205447,
206787,
208537,
251904,
},
["Cohetes de enjambre de gallina"] = {
201356,
201384,
201385,
201386,
201387,
},
["Doble dragón"] = {
201357,
},
["Portal Nocheterna"] = {
201358,
210559,
},
["Mordedura de alma negra"] = {
201361,
},
["Drenaje de alma negra"] = {
201365,
},
["Transformar: venado Cuerno Pétreo"] = {
201366,
},
["Transformar: oso Pelerizo"] = {
201367,
},
["Cohete de la gallina cohete"] = {
201369,
201377,
},
["Sentencia divina"] = {
201371,
201378,
271581,
448515,
},
["Portal de Invocación - Maga Miraluz"] = {
201373,
},
["Comida para basiliscos"] = {
201383,
},
["Gallina cohete de torio"] = {
201392,
201393,
},
["Inferno aterrador"] = {
201399,
201400,
315252,
315258,
316913,
},
["Azote demoníaco"] = {
201404,
201405,
201407,
473355,
},
["Visión del Vacío"] = {
201409,
201410,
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
["Soltar a Oculeth"] = {
201412,
},
["Corvo con sal y pimienta"] = {
201413,
201524,
201544,
},
["Baluarte de pureza"] = {
201414,
202052,
},
["Prototipo X"] = {
201415,
},
["Energía excesiva"] = {
201416,
1254596,
},
["Rendición de ángel sollozante"] = {
201417,
},
["Vendaval sollozante"] = {
201419,
},
["Recolector de almas"] = {
201424,
218615,
},
["Desgarro de demonio"] = {
201429,
},
["Bomba de ardillas de elementium sobrecargada"] = {
201432,
201433,
},
["Pluma desgarradora"] = {
201437,
},
["Gallina cohete de torio reforzado"] = {
201438,
201439,
},
["Toxina anodina"] = {
201440,
201445,
1227799,
1227800,
},
["Blindaje de torio"] = {
201441,
},
["Estado de hambre de Oculeth"] = {
201446,
},
["Alimentar a Oculeth"] = {
201448,
201449,
1270658,
},
["Potenciar a Oculeth"] = {
201450,
201451,
},
["Furia contenida"] = {
201454,
},
["Caos crítico"] = {
201455,
320413,
},
["Visión de caos"] = {
201456,
},
["Gujas afiladas"] = {
201457,
},
["Ira de demonio"] = {
201458,
},
["Conocimiento Illidari"] = {
201459,
389696,
},
["Demonio desatado"] = {
201460,
},
["Saludos de pirata"] = {
201461,
201462,
},
["Furia del Impostor"] = {
201463,
202120,
},
["Furia de los Illidari"] = {
201467,
201627,
201628,
201789,
202796,
202799,
202809,
},
["Velocidad de demonio"] = {
201469,
},
["Rabia de los Illidari"] = {
201472,
217060,
217070,
226948,
},
["Angustia del Impostor"] = {
201473,
},
["Zarpar"] = {
201474,
201475,
202180,
206911,
206917,
},
["Hedor fétido"] = {
201476,
201477,
},
["Toxina parasitaria"] = {
201485,
201487,
},
["Conquista parasitaria"] = {
201486,
},
["Cuchilla sollozante"] = {
201490,
316621,
},
["Ira de Malífica"] = {
201491,
208114,
},
["Coagulando de nuevo"] = {
201495,
202265,
},
["Branquimusgo bien frito"] = {
201496,
201525,
201545,
},
["Rayatormenta en conserva"] = {
201497,
201526,
201546,
},
["Bebida espumosa de Faronaar"] = {
201498,
201527,
201547,
},
["Asado de costilla especiado"] = {
201499,
201528,
201548,
},
["Costillas a la barbacoa Ley"] = {
201500,
201529,
201549,
},
["Cocido de Suramar"] = {
201501,
201530,
201550,
},
["Mrglgagh de barracuda"] = {
201502,
201531,
201551,
},
["Rayatormenta con aroma a koi"] = {
201503,
201532,
201552,
},
["Salmón al estilo drógbar"] = {
201504,
201533,
201553,
},
["Magister hambriento"] = {
201505,
201534,
201554,
},
["Ensalada azsh'ari"] = {
201506,
201535,
201555,
},
["Fuente de manjares de los Nocheterna"] = {
201507,
201536,
201556,
},
["Plato de pescado rebozado con semillas"] = {
201508,
201537,
201557,
},
["Efecto de fuego fatuo"] = {
201510,
},
["Especial de pescabrul"] = {
201511,
201538,
201558,
},
["Tiras de caballa seca"] = {
201512,
201539,
201559,
},
["Tartar de oso"] = {
201513,
201540,
201560,
},
["Expandir"] = {
201518,
},
["Asalto aniquilador"] = {
201519,
},
["Madre del cubil"] = {
201522,
236180,
236181,
},
["Lodo arremolinado"] = {
201566,
201567,
},
["Vómito coagulante"] = {
201569,
201571,
201592,
201598,
201624,
},
["Cólera de Malífica"] = {
201572,
},
["Aliento de pimienta"] = {
201573,
201580,
225621,
225622,
225623,
225624,
},
["Tajo cáustico"] = {
201574,
},
["Corrupción Arcana"] = {
201579,
},
["Turborrayo de megaminiaturización"] = {
201581,
},
["Aplicando bálsamo de Hojabrisa"] = {
201583,
},
["Esquema: martillo automático"] = {
201584,
},
["Esquema: armatestas"] = {
201585,
},
["Esquema: dispensador de balas desplegable"] = {
201587,
},
["Esquema: carga de pólvora"] = {
201588,
},
["Esquema: batería de Atraquito"] = {
201590,
},
["Esquema: módulo de Atraquito: modo de reparación"] = {
201593,
},
["Esquema: potenciador de entorno sónico"] = {
201596,
},
["Esquema: generador de agujeros de gusano en Dalaran"] = {
201602,
},
["Esquema: pistola de vendas de pistón"] = {
201603,
},
["Efecto de objetivo de Madre del cubil"] = {
201604,
},
["Esquema: módulo de Atraquito: modo de fuegos artificiales"] = {
201605,
},
["Esquema: pistobotas"] = {
201606,
},
["Esquema: pack de armas"] = {
201607,
},
["Esquema: pilón detector de errores"] = {
201608,
},
["Aliento fantasmal"] = {
201609,
201620,
204825,
},
["Esquema: armatestas mejores"] = {
201611,
},
["Esquema: activador"] = {
201612,
},
["Esquema: módulo de Atraquito: modo de detección de fallos"] = {
201613,
},
["Esquema: módulo de Atraquito: modo de combate pilotado"] = {
201614,
},
["Esquema: tutorial de diseño de circuitos de Joyatrón"] = {
201615,
},
["Esquema: módulo de Atraquito: modo de alhajas"] = {
201616,
},
["Registrando cadáver"] = {
201621,
},
["Embate de Escarcha"] = {
201625,
1249695,
},
["Destruir sigilos de la Guardia Lunar"] = {
201630,
},
["Cayada de Luz"] = {
201645,
},
["Arrebato corrupto"] = {
201646,
201654,
201655,
201656,
201662,
},
["Nieve"] = {
201649,
252260,
1259783,
},
["Golpe maldito"] = {
201651,
271283,
293458,
},
["Teletransporte a Niskara"] = {
201674,
201678,
210180,
},
["Beicon"] = {
201676,
},
["Caracoles en venta"] = {
201682,
},
["Beicon crujiente"] = {
201683,
201684,
201685,
},
["Caracoles carnívoros"] = {
201687,
201688,
201689,
},
["Lanzar concha de caracol"] = {
201691,
},
["Volver a aprender misiones de minería"] = {
201696,
280519,
},
["Alquimista de la Legión"] = {
201697,
},
["Encantamiento de Legion"] = {
201698,
264471,
264472,
},
["Herrero de la Legión"] = {
201699,
},
["Ingeniero de la Legión"] = {
201700,
},
["Primeros auxilios de la Legión"] = {
201701,
},
["Herborista de la Legión"] = {
201702,
},
["Escriba de la Legión"] = {
201703,
},
["Joyero de la Legión"] = {
201704,
},
["Peletero de la Legión"] = {
201705,
},
["Minero de la Legión"] = {
201706,
},
["Desollador de la Legión"] = {
201707,
},
["Sastre de la Legión"] = {
201708,
},
["Arqueología de la Legión"] = {
201709,
},
["Cocinero de la Legión"] = {
201710,
},
["Llaves de la Academia"] = {
201711,
201712,
},
["Champiñones en venta"] = {
201713,
},
["¡Ñam!"] = {
201715,
372502,
392007,
1216823,
1253148,
},
["Moco explosivo"] = {
201716,
201949,
201950,
320113,
320115,
334579,
341593,
341595,
343999,
344000,
},
["Invocar maligno de maná Puestaluna"] = {
201717,
227375,
},
["Sanando a vigía verdeante"] = {
201718,
},
["Invocar montón maldito"] = {
201719,
},
["Equipo de expedicionario submarino"] = {
201720,
201721,
},
["Inmunidad a los venenos"] = {
201723,
},
["Sanación de banda"] = {
201725,
},
["Alivio glauco"] = {
201726,
},
["Martillo de Khaz'goroth activado"] = {
201727,
},
["Lágrimas de Elune activada"] = {
201728,
},
["Oh, oh..."] = {
201729,
201751,
},
["Égida de Aggramar activada"] = {
201730,
},
["Piedramar de Golganneth activada"] = {
201731,
},
["Grito de huracán"] = {
201736,
201954,
},
["Trampa para almas"] = {
201737,
201739,
1293100,
},
["Corcho remolcador"] = {
201741,
231338,
},
["Ritual escupehuesos"] = {
201743,
201744,
},
["Mira de arma"] = {
201746,
},
["Miedo ciego"] = {
201747,
},
["Calavera de ritual"] = {
201748,
},
["Canalización con hoja"] = {
201750,
},
["Hipnoseta"] = {
201755,
},
["Gusano acechador"] = {
201757,
},
["Marca de los jinetes oscuros"] = {
201763,
},
["Seta mental"] = {
201766,
},
["Sombrerete verde"] = {
201767,
},
["Coleccionista de huesos"] = {
201768,
458572,
},
["Alcance incapacitante"] = {
201769,
},
["Coger la hoja"] = {
201775,
201776,
201777,
201778,
},
["Daga del Imperio Negro"] = {
201780,
205774,
285297,
291288,
},
["¡Champiñón!"] = {
201781,
201782,
},
["¡Alerta! ¡Intruso!"] = {
201785,
201786,
282974,
},
["Golpes de mano pesados"] = {
201787,
205003,
232054,
},
["Aparición de almirante aterradora Eliza"] = {
201794,
},
["Champiñón de pedúnculo corto"] = {
201798,
},
["Champiñón de sombrerete gigante"] = {
201799,
},
["Seta de piedra"] = {
201800,
},
["Champiñón de gusano acechador"] = {
201801,
201802,
},
["Hongo flotante"] = {
201803,
},
["Uña del pie de skrog"] = {
201804,
202047,
},
["Babosa múrloc aromática"] = {
201805,
},
["Caracola perlescente"] = {
201806,
},
["Broche de pez reina oxidado"] = {
201807,
},
["Raspa podrida"] = {
201808,
202082,
},
["Pez gato"] = {
201809,
},
["Reptanoches de pesadilla"] = {
201810,
},
["Hojacardo ahogado"] = {
201811,
},
["Caracol marino hediondo"] = {
201812,
202078,
},
["Cebo de salmón"] = {
201813,
},
["Huevo de múrloc hinchado"] = {
201814,
},
["Gusano de escarcha"] = {
201815,
},
["Anzuelo de cuerno de alce"] = {
201816,
},
["Pezqueñín escamaplata"] = {
201817,
},
["Anillo vrykul antiguo"] = {
201818,
},
["Escama de draco empapada"] = {
201819,
},
["Cebo encantado"] = {
201820,
},
["Abofetear múrloc dormido"] = {
201821,
},
["Detritus demoníacos"] = {
201822,
},
["Cebo de pez hacha"] = {
201823,
},
["Tiburón aturdido y enfadado"] = {
201824,
},
["Grasa de ballena podrida"] = {
201825,
},
["Hacha encantada"] = {
201827,
},
["Hoja oscura maldita"] = {
201830,
},
["Guadaña fantasma"] = {
201831,
201833,
201947,
201984,
224724,
},
["Cólera oscura"] = {
201834,
202074,
},
["Maldición de aislamiento"] = {
201839,
201842,
225568,
},
["Esqueleto en bolsa"] = {
201840,
201843,
},
["Gestación de progenie rápida"] = {
201844,
},
["Insecticida"] = {
201854,
201857,
204482,
},
["Bombardeo Velasangre"] = {
201856,
201860,
201871,
201906,
201907,
201908,
},
["Visión de portal de teletransporte"] = {
201859,
},
["Alma oscurecida"] = {
201862,
},
["Llamada del enjambre"] = {
201863,
201866,
201868,
438249,
438801,
},
["Mente maldita"] = {
201870,
215840,
},
["Inercia de las mareas"] = {
201874,
201876,
},
["Pescar peces reina malditos"] = {
201880,
201921,
201927,
},
["Pescar percas branquimusgo"] = {
201881,
201922,
201928,
},
["Pescar salmones de Monte Alto"] = {
201882,
201923,
201929,
},
["Pescar rayatormentas"] = {
201883,
201924,
201930,
},
["Pescar koi de escamas rúnicas"] = {
201884,
201925,
201931,
},
["Pescar barracudas negras"] = {
201887,
201926,
201932,
},
["Estado de Señuelo de las Sombras"] = {
201888,
},
["Esporas de algas"] = {
201890,
},
["Corriente submarina"] = {
201891,
216426,
216438,
382194,
383235,
427727,
427728,
1298212,
},
["Canal salobre"] = {
201893,
},
["Esporas de alga"] = {
201895,
},
["Llamada de las profundidades"] = {
201896,
266494,
270183,
270184,
270185,
270186,
270187,
270483,
270484,
271028,
278313,
290183,
298989,
298990,
369605,
},
["Mano caliente"] = {
201900,
215785,
},
["Disparo agostador"] = {
201902,
203948,
220080,
220086,
220088,
383670,
383671,
393974,
},
["Drenaje oscuro"] = {
201904,
202747,
245442,
},
["¡Localizado!"] = {
201935,
213044,
225488,
},
["Basilisco curador"] = {
201936,
},
["Carne de basilisco"] = {
201937,
},
["Rugido del protector"] = {
201939,
201940,
},
["Más suerte la próxima vez"] = {
201943,
},
["Tensión superficial"] = {
201944,
216441,
1303626,
},
["Pesca de sangre"] = {
201945,
},
["Maestro del cebo"] = {
201946,
},
["Arte de la solla"] = {
201952,
216425,
},
["Montón de carne fresca"] = {
201958,
},
["Prototipo de armatesta de Cierrasílex"] = {
201963,
},
["Reactivación"] = {
201976,
397702,
},
["Gafas armatesta"] = {
201979,
},
["Tarro lleno de moco"] = {
201980,
201999,
},
["Palidez cadavérica"] = {
201995,
213726,
},
["Llamar a observador"] = {
201996,
},
["Obsequio de los malditos"] = {
201997,
201998,
},
["Manos corruptas"] = {
202001,
},
["Equipo arácnido"] = {
202008,
202009,
202010,
},
["Depredador"] = {
202021,
260257,
421693,
422137,
430664,
449864,
},
["Tarro de arañas grande"] = {
202027,
},
["Habilidad en pesca"] = {
202030,
456078,
1258847,
1258989,
1269417,
1290196,
},
["Diente de sable"] = {
202031,
391722,
},
["Heridas dentadas"] = {
202032,
1265044,
},
["Establecer salud al 10%"] = {
202035,
1224715,
},
["Iniciar conversación de gesta de Cámaras del Valor"] = {
202036,
},
["Destruyendo tomo"] = {
202038,
},
["Hojas Pérfidas"] = {
202040,
202049,
202182,
202183,
224571,
224582,
232684,
343142,
343143,
343145,
},
["Protector de la manada"] = {
202043,
378986,
378987,
395336,
400202,
400204,
},
["Invocar mensajero sacerdote"] = {
202051,
226409,
226412,
},
["Bendición de los múrlocs"] = {
202056,
},
["Guía de Elune"] = {
202060,
273609,
393991,
},
["Arma ósea"] = {
202061,
255265,
},
["Vientos gélidos"] = {
202062,
235224,
},
["Destruyendo portal de la Legión"] = {
202064,
221472,
224094,
224095,
224096,
233170,
},
["Bendición de los Hojacardo"] = {
202067,
},
["Gestar huevos"] = {
202069,
},
["Laceraciones profundas"] = {
202070,
},
["Ataque óseo"] = {
202071,
208139,
},
["Tibia"] = {
202072,
208140,
},
["Destrozo iracundo"] = {
202076,
202085,
},
["Tromba de agua estancada"] = {
202088,
202098,
},
["Druida de Lorlathil"] = {
202091,
},
["Disfraz 02"] = {
202096,
},
["Microbrebaje"] = {
202107,
},
["Invocar a Faol en Tirisfal"] = {
202109,
202112,
},
["Destripamiento vil"] = {
202111,
202114,
202610,
216950,
},
["Carga de Nube de hipnosis"] = {
202121,
},
["Turbios"] = {
202126,
202127,
202274,
410346,
410364,
},
["Escindir alma"] = {
202128,
202177,
232706,
},
["Disfraz de drógbar"] = {
202129,
},
["Mosca voraz"] = {
202130,
202132,
},
["Pesca con mosca voraz"] = {
202131,
},
["Metamorfosis temible"] = {
202135,
220841,
},
["Sigilo de silencio"] = {
202137,
204490,
207682,
208709,
320417,
389809,
},
["Sigilo de cadenas"] = {
202138,
204834,
204843,
207665,
208673,
208674,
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
["Sigilo de desgracia"] = {
202140,
207684,
207685,
208714,
389813,
1223443,
1223451,
1223452,
1225303,
},
["Candelizos fundidos"] = {
202141,
},
["Gracia de los Nocheterna"] = {
202148,
},
["Invocar: Brandolf a jarl"] = {
202151,
},
["Conversación de Hymdall derrotado"] = {
202152,
},
["VO de Odyn: intro del terreno de caza"] = {
202153,
},
["Llenar energía vil"] = {
202154,
},
["Corrosivo"] = {
202158,
1289611,
},
["Evitar daño"] = {
202162,
},
["Zancada rebotadora"] = {
202163,
202164,
},
["Victoria inminente"] = {
202166,
202168,
283429,
296920,
458055,
1217880,
1235382,
},
["Enardecimiento"] = {
202169,
215478,
371875,
372450,
},
["Perdición de Goliat"] = {
202173,
202323,
},
["Hoja de Apocalipsis"] = {
202179,
},
["Lanza doblegagigantes"] = {
202187,
202189,
202190,
202191,
202194,
202201,
202259,
203117,
},
["Tótem de resonancia"] = {
202188,
202192,
262417,
262419,
},
["Meditación guiada"] = {
202200,
202248,
},
["Invocación de basilisco de cazador"] = {
202203,
},
["Bombardeo aterrador"] = {
202210,
202211,
202215,
},
["Cielo"] = {
202216,
207069,
280528,
281433,
},
["Golpe de mandíbula"] = {
202217,
221380,
258222,
450718,
},
["Transformación de Toryl"] = {
202221,
202865,
},
["Garras enredadoras"] = {
202226,
},
["Caracol de carreras preciado"] = {
202241,
},
["Mordedura ponzoñosa"] = {
202245,
1295535,
},
["Vivificado"] = {
202251,
},
["Cólera del matagigantes"] = {
202258,
},
["Daga de distorsión"] = {
202260,
},
["Rastro de polvo de estrellas"] = {
202263,
},
["Baba pringosa"] = {
202266,
},
["Aliento incendiario"] = {
202272,
},
["Eliminar aura de Calder"] = {
202276,
},
["Rastro de fuego fatuo"] = {
202279,
202280,
},
["Invocar a Eynar"] = {
202281,
202549,
},
["Eliminar aura de Eynar"] = {
202282,
},
["Jarra de hidromiel"] = {
202284,
202285,
202287,
202298,
},
["Pasiva de envaine de bastón de maestro cervecero"] = {
202286,
},
["Furia renovada"] = {
202288,
202289,
},
["Intrepidez"] = {
202297,
},
["Plumas cortantes"] = {
202302,
},
["Matanza reptadora"] = {
202306,
202309,
227585,
},
["Prisionero de la Legión"] = {
202308,
},
["Hiperdescargamático definitivo versión III"] = {
202310,
},
["Destrucción de escudo"] = {
202312,
},
["Pluma congelada"] = {
202313,
},
["Fervor de la batalla"] = {
202316,
316045,
},
["Malgotamiento"] = {
202318,
},
["Alzamiento de los muertos"] = {
202319,
202326,
202330,
202333,
202413,
227659,
228620,
},
["Teletransporte a: Sede de los sacerdotes"] = {
202324,
},
["Divertimento de Molino"] = {
202329,
},
["Barril doble"] = {
202335,
202346,
},
["Espinas enterradas"] = {
202337,
},
["Estrellas fugaces"] = {
202342,
202497,
1272339,
1282909,
1283436,
},
["Dominio astral"] = {
202345,
279709,
},
["Centella estelar"] = {
202347,
212463,
366653,
1223418,
1223420,
},
["Investigación culinaria: corvo magro"] = {
202349,
},
["Tomento cristalino"] = {
202358,
},
["Comunión astral"] = {
202359,
400636,
450598,
450599,
},
["Bendición de los ancestros"] = {
202360,
206492,
206498,
352105,
352106,
352107,
},
["Tumba poco profunda"] = {
202363,
},
["Cancelar Bendición de Odyn"] = {
202366,
225585,
},
["Patada del buey poderoso"] = {
202370,
202372,
227996,
361618,
397248,
397249,
397250,
},
["Invocar pícaros"] = {
202373,
202374,
202375,
202376,
202377,
202378,
202379,
202380,
},
["Invocar magos"] = {
202381,
202382,
202383,
},
["Cara oculta de la luna"] = {
202384,
213062,
213063,
227688,
227689,
227690,
227691,
227692,
234668,
239306,
239307,
},
["Soy Sheilun, Bastón de la Niebla"] = {
202385,
},
["Brillo crepuscular"] = {
202386,
310741,
},
["Fuego del cruzado"] = {
202390,
},
["Destruir grilletes"] = {
202391,
},
["Inspiración de Brandolf"] = {
202393,
},
["Investigación culinaria: huevo de ave silvestre"] = {
202395,
},
["Investigación culinaria: costillas grandes de sabor fuerte"] = {
202396,
},
["Investigación culinaria: filete de oso graso"] = {
202397,
},
["Investigación culinaria: sangre Ley"] = {
202398,
},
["Investigación culinaria: pez reina maldito"] = {
202399,
},
["Investigación culinaria: perca branquimusgo"] = {
202400,
},
["Investigación culinaria: salmón de Monte Alto"] = {
202401,
},
["Investigación culinaria: rayatormenta"] = {
202402,
},
["Investigación culinaria: koi de escamas rúnicas"] = {
202403,
},
["Investigación culinaria: barracuda negra"] = {
202404,
},
["Investigación culinaria: trozo de beicon"] = {
202405,
},
["Viajar al Arrecife del Ocaso"] = {
202407,
},
["Remedio herbal"] = {
202415,
},
["Formar orden"] = {
202418,
},
["Guerrero de Elune"] = {
202425,
},
["Puñalada solar"] = {
202426,
},
["Magia contrarrestante"] = {
202428,
353502,
353503,
},
["Katarine a Brandolf"] = {
202429,
},
["Comer palomitas"] = {
202432,
},
["Guadaña de las estrellas"] = {
202433,
},
["Recuperando Sheilun, Bastón de la Niebla"] = {
202435,
202436,
202437,
202438,
},
["Vínculo Sashj'tar"] = {
202450,
},
["Vínculo Sashj'tar destruido"] = {
202452,
},
["Formación de orden de sacerdotes"] = {
202457,
},
["Fjolrik a Brandolf"] = {
202459,
},
["Afortunado"] = {
202460,
202468,
216913,
216915,
1216209,
},
["Filos malditos"] = {
202463,
},
["Quemaduras solares"] = {
202466,
},
["Esencia mácula"] = {
202470,
202472,
228051,
228052,
232679,
232681,
240728,
242081,
},
["Teletransporte a Solsten"] = {
202471,
202479,
},
["Mascarada"] = {
202477,
211086,
211135,
213213,
230370,
232767,
232951,
232967,
232968,
1298957,
},
["Volar a Uldum"] = {
202478,
},
["Volar al desierto"] = {
202481,
},
["Moco virulento"] = {
202483,
202485,
202487,
},
["Baliza de telemancia"] = {
202488,
202489,
202581,
222981,
223069,
223077,
230914,
230915,
230916,
298713,
},
["Comer cadáver"] = {
202490,
265474,
},
["Teletransporte a: tras la formación de la orden"] = {
202491,
},
["Sanación ancestral"] = {
202495,
},
["Revil convencido"] = {
202502,
204809,
},
["Revil derrotado"] = {
202503,
202504,
204810,
204811,
},
["Danza con hojas"] = {
202507,
},
["La Siega"] = {
202509,
202511,
391760,
},
["Invocar a Nomi"] = {
202510,
},
["Invocar alfazaque rezumante"] = {
202513,
202526,
},
["Sed de destino"] = {
202514,
},
["Enviando"] = {
202515,
233864,
},
["Golpe de la fortuna"] = {
202521,
},
["Gatillo fácil"] = {
202522,
},
["Brisa refrescante"] = {
202523,
353508,
353509,
353557,
},
["Sabio del destino"] = {
202524,
},
["Golpes de fortuna"] = {
202530,
},
["Coraza fantasmal"] = {
202533,
202534,
202536,
},
["Orden formada"] = {
202537,
},
["Campeona: Vanessa VanCleef"] = {
202538,
},
["Evento de las líneas aleatorias de Toryl"] = {
202547,
},
["Colocar venda"] = {
202550,
},
["Drenaje Sashj'tar"] = {
202551,
},
["Mapa del tesoro"] = {
202554,
277457,
277460,
277506,
277513,
286788,
286792,
286793,
286794,
286795,
286796,
286797,
286798,
286830,
291150,
},
["Comulgar con la Naturaleza"] = {
202556,
},
["Crédito de Aguas turbias"] = {
202558,
},
["Sírvase fría"] = {
202560,
1234772,
},
["Sin rendición"] = {
202561,
279996,
},
["Engendrar cadáver"] = {
202564,
202565,
},
["Visión perforadora"] = {
202568,
},
["Venganza: Revancha"] = {
202573,
},
["Venganza: Ignorar dolor"] = {
202574,
},
["Cúpula de niebla"] = {
202577,
205655,
},
["Bebiendo jarabe de Caminamar"] = {
202578,
},
["Investigación culinaria: tiras de caballa seca"] = {
202580,
},
["Arrastrando proa de Forgalash"] = {
202582,
},
["Invocar: proa de Forgalash"] = {
202584,
},
["Armadura de dragontina"] = {
202589,
},
["Combo mortal"] = {
202593,
262029,
262144,
339386,
401308,
401309,
},
["Cargar cristal"] = {
202594,
},
["Aliento de llamas viles"] = {
202598,
},
["Teletransporte a: núcleo"] = {
202605,
224236,
232241,
263029,
},
["Éter contundente"] = {
202611,
},
["Poderío titánico"] = {
202612,
},
["Esquema: módulo de Atraquito"] = {
202616,
},
["Jaula del carcelero"] = {
202621,
},
["Encarcelamiento"] = {
202622,
202625,
363886,
},
["¡Asustado!"] = {
202637,
286363,
1233788,
},
["Invocar a Ohn'ahra"] = {
202640,
},
["Difusión de las Sombras"] = {
202650,
202677,
202682,
202694,
234440,
234441,
234920,
234922,
238315,
257317,
443837,
},
["Beso de vampiro"] = {
202652,
202676,
202766,
215206,
},
["Calibrar la pistola"] = {
202653,
202655,
},
["Enjambre de sangre"] = {
202659,
202785,
202944,
202947,
203364,
},
["Teletransporte a: Ruinas de Elune'eth"] = {
202664,
},
["Maldición de las Hojas Pérfidas"] = {
202665,
202668,
202669,
208245,
214862,
},
["Conversión del dios del Vacío"] = {
202678,
},
["Cabeza de hidra"] = {
202680,
202681,
},
["Resolución del héroe"] = {
202685,
419265,
},
["Prototipo de pistola de vendas de pistón: cubierta"] = {
202686,
},
["Rejuvenecimiento oscuro"] = {
202691,
},
["Aura de pistola de vendas"] = {
202692,
},
["Invocar cometa de Tak-Tak (a gesta)"] = {
202693,
},
["Invocar a buscahechizos"] = {
202696,
},
["Consagración profanada"] = {
202703,
202704,
239008,
239010,
},
["Destino de las Hojas Pérfidas"] = {
202710,
202732,
},
["Fortuna de las Hojas Pérfidas"] = {
202712,
202730,
},
["Estado resplandeciente"] = {
202722,
204258,
},
["Marchitarse y pudrirse"] = {
202727,
343713,
},
["Caminar de los muertos"] = {
202731,
212610,
},
["Una oferta que no podrán rechazar"] = {
202734,
202735,
},
["Bolsa de aire de babosa"] = {
202736,
},
["Bendición de An'she"] = {
202739,
445200,
445206,
},
["Viajar a Pandaria en cometa"] = {
202742,
224985,
},
["Entereza maldita"] = {
202744,
202745,
},
["Tácticas de supervivencia"] = {
202746,
202748,
},
["Barra de hechizos de drenaje oscuro de dios del Vacío"] = {
202749,
204919,
},
["Piedrapluma"] = {
202750,
},
["Hoja oculta"] = {
202753,
202754,
441144,
441146,
459485,
},
["Asignar barra de hechizos de sacerdote"] = {
202756,
},
["Añublo de alma en pena"] = {
202761,
202762,
357595,
358090,
358126,
358135,
359180,
},
["Grito de Stokalfr"] = {
202764,
},
["Medialuna"] = {
202768,
274282,
373255,
},
["Tiempo borroso"] = {
202769,
202776,
},
["Furia de Elune"] = {
202770,
211545,
211547,
281871,
365640,
373269,
394111,
},
["Luna llena"] = {
202771,
274283,
373258,
1283447,
1283448,
1327569,
},
["Lanzamiento de piedra"] = {
202772,
202773,
},
["Embates de las Sombras"] = {
202778,
202784,
202801,
228186,
228188,
228189,
},
["Esencia de la Princesa de Sangre"] = {
202779,
202781,
202810,
232617,
},
["Invocar objetivo de rayo láser"] = {
202780,
},
["Arnés de basilisco"] = {
202786,
},
["Desactivar Luna nueva"] = {
202787,
274295,
373256,
},
["Desactivar Medialuna"] = {
202788,
274297,
373259,
},
["Desactivar Luna llena"] = {
202789,
},
["Golpes brincadores"] = {
202790,
390772,
},
["Efecto de carga de Golpes brincadores"] = {
202794,
},
["Princesa de Sangre: controla mi mente"] = {
202798,
},
["Brulzerrey"] = {
202806,
},
["Sangrelix habla"] = {
202807,
202884,
203301,
203302,
},
["Vitalidad primigenia"] = {
202808,
202812,
},
["Okey Makey"] = {
202811,
202813,
},
["Rejuvenecimiento intenso"] = {
202814,
},
["Agente: Lilian Voss"] = {
202815,
},
["Liberar renacuajos"] = {
202816,
},
["Codicia"] = {
202820,
202822,
202823,
202824,
206356,
220050,
284940,
284943,
},
["Élite de portal periódico"] = {
202827,
},
["Gesta de calentamiento de Apocalipsis"] = {
202830,
},
["Viajar a tortuga en cometa"] = {
202831,
},
["Sombras profundas"] = {
202832,
228668,
},
["Puede lanzar hechizo Ritual"] = {
202835,
204544,
},
["Cadavernet aterciopelado"] = {
202836,
202838,
},
["Aliento de Stellagosa"] = {
202840,
202841,
202845,
},
["Estimulación rápida"] = {
202842,
202890,
},
["Sangre por sangre"] = {
202846,
233411,
356450,
356456,
},
["Impulso de draco abisal"] = {
202847,
},
["Trabuco"] = {
202848,
202895,
202897,
},
["Prototipo de pistobotas"] = {
202851,
},
["Venda de filoseda"] = {
202853,
202855,
202857,
},
["Tablilla de filoseda"] = {
202854,
202856,
202858,
},
["Invocar demonio inferior"] = {
202860,
224475,
233304,
},
["Agostamiento vil"] = {
202861,
},
["Desespero"] = {
202863,
202866,
},
["Invierno repentino"] = {
202864,
},
["Invocar irafragmento"] = {
202868,
204769,
},
["Oleada Ley"] = {
202874,
202879,
},
["Evento de ritual de sacerdote"] = {
202881,
},
["Habla en demoníaco"] = {
202885,
},
["Baluarte de rompetormentas"] = {
202889,
202891,
},
["Bendición de Uriah"] = {
202898,
202899,
},
["Consejo de Navarrogg"] = {
202904,
202905,
},
["Favor de fortuna"] = {
202907,
},
["Purificación Crin de Río"] = {
202908,
202909,
},
["Mortero vil"] = {
202913,
202920,
229595,
229597,
254400,
},
["Picadura de araña"] = {
202914,
202933,
233022,
452229,
},
["Luz del sol"] = {
202918,
},
["Afeitar a Dagabaja"] = {
202921,
},
["Iniciador de conversación"] = {
202923,
202938,
431590,
1265905,
},
["Prelanzamiento de Xavius"] = {
202924,
},
["Atenuado"] = {
202925,
202981,
},
["Deflagración vil aleatoria"] = {
202927,
},
["Copiar esquema"] = {
202929,
},
["Conversación: furtivos 01"] = {
202931,
},
["Llevando un arpón Sashj'tar"] = {
202932,
},
["Invocar demonios inferiores"] = {
202936,
224480,
233305,
},
["Manía lunar"] = {
202937,
},
["Conversación: furtivos 02"] = {
202939,
},
["Luna y estrellas"] = {
202940,
202941,
233750,
233756,
234084,
},
["Dar un irafragmento"] = {
202943,
},
["Sus números son legión: Estabilizador de Deflagración vil"] = {
202948,
},
["Sus números son legión: Deflagración vil de cosechador de almas"] = {
202951,
},
["Invocar esclavo múrloc"] = {
202954,
219344,
221398,
},
["Aliento infectado"] = {
202968,
202977,
202978,
204163,
},
["Bomba de fuerza"] = {
202974,
202975,
},
["Invocar Lenguavermis"] = {
202979,
202983,
202984,
205772,
205819,
205823,
205824,
205825,
},
["Gema en bruto"] = {
202980,
203005,
242152,
},
["Soporte vital de Faol"] = {
202982,
},
["Conversación: furtivos 03"] = {
202985,
},
["Conversación: furtivos 04"] = {
202986,
},
["Conversación: furtivos 05"] = {
202987,
},
["Conversación: furtivos 06"] = {
202988,
},
["Invocar Mo'arg"] = {
202989,
202994,
},
["Conversación: furtivos 07"] = {
202990,
},
["Conversación: furtivos 08"] = {
202991,
},
["Muñeco de caída de hipogrifo"] = {
202992,
},
["Poder de Goldrinn"] = {
202996,
394046,
},
["Erradicación Arcana"] = {
202998,
210025,
},
["Colmillo de Goldrinn"] = {
203001,
394047,
},
["Espíritu de Goldrinn"] = {
203002,
204628,
},
["Invocación de hipogrifo"] = {
203004,
},
["Mundo de oscuridad"] = {
203007,
},
["Rescate de renacuajos"] = {
203008,
203009,
},
["Separación Arcana"] = {
203011,
210026,
},
["Toque de la luna"] = {
203018,
213672,
},
["Sucesor del cielo nocturno"] = {
203019,
},
["Crear diablillos"] = {
203020,
},
["Disparar balista Sashj'tar"] = {
203021,
},
["Gemas en bruto"] = {
203023,
},
["Aliento corrupto"] = {
203028,
204767,
228564,
228565,
228566,
232418,
},
["Liberación de Margrave"] = {
203030,
},
["Lanzamiento inverso de silla de montura 1 personalizado"] = {
203031,
},
["Montar en vehículo personalizado"] = {
203032,
},
["Invocar hipogrifo de montar"] = {
203034,
219844,
222257,
222258,
222259,
222260,
},
["Teletransporte a la Tierra"] = {
203039,
},
["Arrojar cristal"] = {
203041,
},
["Stokalfr a Brandolf"] = {
203043,
},
["Suelo infectado"] = {
203044,
203045,
203078,
203537,
204377,
204476,
221803,
221804,
},
["Colocar torreta"] = {
203046,
203183,
203184,
203185,
203187,
203188,
},
["Descargas de las Sombras"] = {
203049,
},
["Destruir fragmentos"] = {
203051,
},
["Chatarra"] = {
203053,
208378,
211151,
211154,
269855,
269856,
1223513,
},
["Trampa de arqueología: tauren Monte Alto"] = {
203082,
238528,
},
["Marca de Ysondre"] = {
203083,
203102,
},
["Marca de Emeriss"] = {
203084,
203125,
224625,
},
["Marca de Taerar"] = {
203085,
203121,
224627,
},
["Marca de Lethon"] = {
203086,
203124,
224626,
},
["Detonación de fuerza"] = {
203087,
},
["Disparo expansivo"] = {
203092,
},
["Desaparición de torretas personales"] = {
203093,
},
["Invocar espíritu de tauren enfadado"] = {
203094,
238299,
},
["Trampa de arqueología - Altonato"] = {
203098,
238530,
},
["Invocar espíritu Altonato enfadado"] = {
203099,
},
["Trampa de arqueología - Demoníaca"] = {
203100,
238531,
},
["Invocar a recolector Lenguavermis"] = {
203101,
},
["Haz a roca de invocación"] = {
203103,
},
["Lanzar vial"] = {
203104,
211994,
292446,
306959,
},
["Haz de estación Ley bajo"] = {
203106,
},
["Cuchilla cristalina"] = {
203107,
},
["Desgarro de las Sombras"] = {
203108,
203109,
228252,
270244,
430177,
},
["Pesadilla durmiente"] = {
203110,
210034,
},
["Aparición de cabecilla"] = {
203111,
},
["Giro crepuscular"] = {
203114,
203115,
},
["Trauma de sangre"] = {
203116,
},
["Borde del Crepúsculo"] = {
203118,
203119,
},
["Objetivo importante"] = {
203120,
260912,
351956,
},
["Desaparición de cabecilla"] = {
203122,
},
["Maestría de Disparo certero"] = {
203129,
203132,
},
["Lluvia de proyectiles"] = {
203133,
203135,
466544,
466545,
466546,
469369,
1221299,
1225930,
},
["Falla succionadora"] = {
203146,
},
["Maná inestable"] = {
203148,
203439,
220871,
220872,
220875,
227502,
},
["Instintos animales"] = {
203149,
204315,
232646,
},
["Jurar servicio"] = {
203156,
203240,
},
["Haz de cristal"] = {
203158,
},
["Destruyendo conducto"] = {
203159,
},
["Conducto de cristal"] = {
203162,
},
["Azuzar murciélagos"] = {
203163,
},
["¡Fijado!"] = {
203164,
445215,
1280668,
},
["Invocar cazadores de demonios"] = {
203165,
203167,
203169,
203170,
},
["Cadena de muerte"] = {
203173,
203174,
203203,
},
["Sucumbir"] = {
203175,
396071,
},
["Explosión aceleradora"] = {
203176,
},
["Graves repercusiones"] = {
203177,
},
["Lágrima vil"] = {
203186,
203189,
203202,
203217,
203661,
205131,
219061,
219269,
251203,
},
["Cuchilla triple"] = {
203195,
},
["Golpes de furia"] = {
203197,
203199,
},
["Descarga de agua fría"] = {
203200,
},
["Sangrar"] = {
203204,
},
["Maestro de lo inhóspito"] = {
203205,
},
["Visión de portal"] = {
203211,
203220,
203221,
203222,
203223,
},
["Treta"] = {
203213,
203214,
},
["Vacío succionador"] = {
203215,
203246,
206815,
215322,
224049,
224053,
1227310,
1237153,
1261763,
},
["Encerrado en hielo"] = {
203218,
},
["Herida fresca"] = {
203224,
},
["Piel de dragón"] = {
203225,
},
["Intolerancia"] = {
203227,
},
["Luz de oteador"] = {
203229,
},
["Saltar gigantes"] = {
203230,
},
["Manada de caza"] = {
203235,
},
["Recolectar carne"] = {
203236,
},
["Garras malignas"] = {
203242,
},
["Burbujas aturdidoras"] = {
203251,
},
["Cronofragmentos"] = {
203254,
},
["Sosteniendo huevo"] = {
203255,
},
["Escudo gigante"] = {
203257,
},
["Catalizador de llamas"] = {
203275,
203277,
203278,
453282,
453283,
},
["Piroquinesis"] = {
203283,
},
["Soltar bebiliscos"] = {
203293,
},
["Tajo ancho"] = {
203294,
204052,
263583,
},
["Disparar arpón"] = {
203298,
213118,
282887,
1253023,
1256708,
},
["Impacto de disparo de arpón"] = {
203299,
},
["Garras de cuchilla"] = {
203303,
203304,
222790,
},
["Invocar chalupa de Jandvik"] = {
203305,
},
["Murky obtiene un pez"] = {
203308,
203309,
},
["Invocar mur voraz"] = {
203310,
},
["Guardián Puestaluna"] = {
203314,
},
["Fuegos de justicia"] = {
203316,
209785,
},
["Polvo de enredadera"] = {
203319,
},
["Haz de enredadera"] = {
203320,
},
["Cultivo con mala pinta"] = {
203322,
},
["Machaque con garrote"] = {
203323,
275882,
},
["Saltando"] = {
203332,
229445,
260415,
281076,
},
["Desencadenamiento"] = {
203333,
},
["Crecer y provocar 1"] = {
203334,
},
["Hielo adiamantado"] = {
203340,
},
["Agarrar cultivo saltarín"] = {
203344,
},
["Barca de Jandvik: fin de entrar en tira"] = {
203345,
},
["Interactuar con muñeco maligno de maná"] = {
203347,
},
["Rugido enervante"] = {
203348,
},
["Aura de combate de ¡Asalto y ataque!"] = {
203349,
},
["Eliminar aura: ¡Asalto y ataque!"] = {
203350,
},
["Invocar llamas de las Sombras"] = {
203352,
203353,
},
["Desactivando portal"] = {
203358,
},
["Marca del guardián"] = {
203363,
203390,
},
["Mugre infecciosa"] = {
203366,
},
["Invocar a madre matriarca Malevolencia"] = {
203369,
},
["Detección de aura"] = {
203370,
},
["Agarrar árbol"] = {
203371,
1321858,
1321859,
1321925,
},
["Expulsar Sombras"] = {
203373,
205412,
223641,
223643,
243618,
},
["Seguidora: Emmarel Velasombra"] = {
203376,
},
["Chen con un barril"] = {
203383,
},
["Imagen de sombra"] = {
203384,
203385,
203514,
217208,
217209,
217468,
226085,
226089,
310662,
310762,
},
["Chen con un bastón"] = {
203386,
},
["Invocar ayudante"] = {
203387,
203391,
203426,
203431,
203432,
203434,
203435,
},
["Activar sello"] = {
203389,
},
["Resina reactiva"] = {
203399,
203406,
203407,
409785,
410063,
410065,
468146,
468152,
},
["Doble impacto"] = {
203412,
203414,
203486,
260402,
473370,
},
["Furia del águila"] = {
203413,
203415,
214848,
},
["Mamá Cerveza de Trueno"] = {
203427,
},
["Alquimista Jung"] = {
203428,
},
["Ponshu"] = {
203430,
},
["Laberintos"] = {
203433,
203599,
},
["Asfixiar a Meryl"] = {
203440,
},
["Drog pesado"] = {
203441,
203575,
},
["Leche de mamut"] = {
203443,
},
["Mantenimiento del portal"] = {
203448,
},
["Crear disfraz"] = {
203449,
},
["Sacudida energizada"] = {
203450,
},
["Drog azul"] = {
203451,
},
["Corteza reforzada"] = {
203453,
203454,
},
["Disipación de marca"] = {
203458,
203461,
471499,
},
["Voluntad infernal"] = {
203463,
},
["Persecución infinita"] = {
203467,
},
["Atisbo"] = {
203468,
354489,
354610,
},
["Invocar amigo de copas"] = {
203472,
},
["Meldir"] = {
203474,
},
["Llave recogida"] = {
203475,
},
["Invocar a Tyrande"] = {
203477,
},
["Invocar piedra angular"] = {
203481,
},
["Drog Zero"] = {
203491,
},
["Potenciar gigante de mar"] = {
203492,
},
["Jarra de drog"] = {
203501,
},
["Invocar a Aegira"] = {
203504,
},
["Cambiar impacto"] = {
203506,
},
["Brebaje de tormenta agrio"] = {
203507,
},
["Brebaje de tormenta suave"] = {
203508,
},
["Brebaje de tormenta llameante"] = {
203510,
},
["Disparo frutero"] = {
203511,
},
["Protecciones demoníacas"] = {
203513,
278386,
320381,
320382,
1227146,
1227161,
1277736,
},
["Probar brebaje de tormenta llameante"] = {
203517,
},
["Probar brebaje de tormenta suave"] = {
203521,
},
["Probar brebaje de tormenta agrio"] = {
203522,
},
["Furia de Neltharion"] = {
203524,
203526,
214872,
1223268,
1223269,
},
["Reutilizar conversión de juguete"] = {
203531,
203532,
},
["Alhajas de hielo negro"] = {
203533,
},
["Esfera de la Pesadilla"] = {
203540,
},
["Deflagración Arcana furiosa"] = {
203542,
},
["Campeones: invocar vehículo (Cazador Supervivencia)"] = {
203544,
},
["Campeones: invocar vehículo (Chamán)"] = {
203547,
},
["Colisión fluvial"] = {
203548,
203549,
},
["Furia ciega"] = {
203550,
},
["Preparado"] = {
203551,
203650,
367965,
367966,
368074,
},
["Corazón del enjambre"] = {
203552,
203561,
203635,
203636,
203647,
204545,
364152,
364155,
},
["Crecimiento enfocado"] = {
203553,
203554,
347621,
351236,
},
["Hojas de demonio"] = {
203555,
203796,
290272,
},
["Maestro de la guja"] = {
203556,
213405,
389763,
},
["Colmillo afilado"] = {
203566,
268803,
268816,
},
["Escamas del Guardián de la Tierra"] = {
203567,
203568,
},
["Desaparición de enfocador de maná"] = {
203572,
},
["Manzanas envenenadas"] = {
203573,
},
["Escamas de dragón"] = {
203576,
203581,
},
["Mi querido monstruo"] = {
203577,
},
["Campeones: invocar vehículo (Aire de Cuerno del Cielo)"] = {
203598,
},
["Explosión inmoladora"] = {
203603,
203609,
},
["Esgrima"] = {
203605,
},
["Burbujas de Atraquito"] = {
203614,
},
["Pirosombra abrasadora"] = {
203615,
},
["Invocar a lady S'theno"] = {
203616,
},
["Inmolación de Pirosombra"] = {
203617,
},
["Energía caótica"] = {
203618,
203619,
203622,
205048,
205049,
205050,
214829,
214831,
234107,
236482,
236551,
239339,
239340,
324989,
324990,
324991,
324998,
},
["Cuchilla hábil"] = {
203621,
},
["Florecimiento temprano"] = {
203624,
428937,
},
["Explosión de escoria de las Sombras"] = {
203625,
203626,
},
["Sirviente: Lady S'theno"] = {
203633,
203663,
},
["Grito de raptor"] = {
203638,
203640,
},
["Arcano"] = {
203642,
219834,
226028,
226029,
226030,
1239154,
},
["Alhajas de sello de elementium de noble"] = {
203657,
},
["Campeones: invocar vehículo (Guerrero)"] = {
203658,
},
["Atraer Nocheterna"] = {
203662,
},
["Hacer trizas"] = {
203666,
215920,
},
["Corola de la Pesadilla"] = {
203667,
203672,
203686,
203687,
203690,
205278,
205945,
207681,
211497,
220938,
225699,
},
["Vamos, colega"] = {
203669,
218955,
},
["Fuerza explosiva"] = {
203670,
333791,
333792,
},
["Embate con garrote"] = {
203671,
},
["Trinchador infernal"] = {
203673,
},
["Escena de Senegos"] = {
203674,
214276,
},
["Transporte"] = {
203675,
241271,
245565,
245573,
392568,
},
["Invocar al señor de la batalla Gaardoun"] = {
203676,
203721,
},
["Potenciación de fuego vil"] = {
203682,
},
["Tocado por el fuego vil"] = {
203683,
},
["Lanzamiento de losa"] = {
203694,
203695,
},
["Estado de zarpas de oso"] = {
203696,
},
["Haciendo amigos"] = {
203703,
203705,
336657,
},
["Estado de cuerno"] = {
203708,
},
["Don de lo Salvaje"] = {
203709,
},
["Hombre cohete"] = {
203711,
},
["Púas de demonio"] = {
203720,
203819,
321028,
391159,
},
["Sede de los cazadores"] = {
203722,
},
["Invocar a guerrero Lengua de Ceniza"] = {
203725,
203726,
},
["Invocar al Rey Mono"] = {
203730,
217304,
},
["Descenso del maestro"] = {
203732,
203734,
},
["Ascenso del maestro"] = {
203733,
203735,
},
["Escupir en bebida"] = {
203739,
},
["Bendición de Aviana"] = {
203740,
203741,
},
["Anillo de esmeraldas"] = {
203743,
203744,
},
["Maestría: Sangre vil"] = {
203747,
321299,
},
["Alas cortadas"] = {
203748,
215094,
350748,
},
["Botín de cazador"] = {
203749,
},
["Disipar ilusiones"] = {
203750,
203887,
217756,
230392,
},
["Trampero superior"] = {
203751,
},
["Astucia del cazador"] = {
203752,
},
["Normas de intervención"] = {
203754,
265895,
265896,
265898,
},
["Aspecto del Señor del Cielo"] = {
203755,
203927,
},
["Por detrás"] = {
203756,
},
["Picotazo de águila"] = {
203757,
},
["Oler"] = {
203759,
391521,
391565,
},
["Detector"] = {
203761,
230368,
248705,
276675,
298085,
307007,
309748,
333670,
339781,
351410,
442041,
},
["Lanzamiento inverso de montar en la barca de Jandvik"] = {
203763,
},
["Montar en la barca de Jandvik"] = {
203764,
},
["Invocar espíritu corrompido"] = {
203766,
207573,
},
["Espíritu corrompido"] = {
203768,
203772,
},
["Vides corrompidas"] = {
203770,
},
["Erupción corrompida"] = {
203771,
},
["Primer vengador"] = {
203776,
327225,
},
["Eyectar pasajero del cañón de Jandvik"] = {
203781,
},
["Último defensor"] = {
203791,
},
["Marcador de la Garra Feroz"] = {
203807,
},
["Grímpola honorable"] = {
203808,
203812,
203814,
},
["Corrupción del Sueño"] = {
203809,
204008,
204009,
204010,
204245,
205528,
},
["Conejo de chistera"] = {
203811,
203818,
239529,
239540,
239560,
239561,
},
["Ráfaga corrupta"] = {
203817,
203827,
203828,
},
["Anillo de diamante negro eterno"] = {
203820,
},
["Llega Yalia"] = {
203821,
},
["Expulsión de la Arboleda"] = {
203822,
},
["Sombrero de Akazamzarak"] = {
203826,
239526,
},
["Nada en la manga"] = {
203830,
},
["División de tiempo"] = {
203833,
},
["Grímpola prestigiosa"] = {
203843,
203846,
203849,
},
["Grímpola de élite"] = {
203844,
203847,
203850,
},
["Grímpola estimada"] = {
203845,
203848,
203852,
},
["Dardo del aventurero"] = {
203853,
},
["No confíes en los magos"] = {
203857,
203863,
},
["Esfuerzo combinado"] = {
203860,
},
["Estatuificación"] = {
203862,
},
["Globo pandaren"] = {
203866,
},
["Bendición de Shaohao"] = {
203870,
},
["Sirviente: Kayn Furia del Sol"] = {
203874,
},
["Sirviente: Altruis el Sufridor"] = {
203875,
},
["Teletransporte a: Sede de los monjes"] = {
203876,
},
["Invocar globo"] = {
203877,
},
["Descarga de chispas"] = {
203879,
203880,
451900,
470706,
},
["Invocar cronofragmento"] = {
203881,
},
["Desterrar en el tiempo"] = {
203882,
203883,
203922,
203941,
215627,
},
["Cancelar forma felina"] = {
203885,
},
["Sentidos Arcanos"] = {
203886,
},
["Invocar ciudadano de Jandvik 01"] = {
203889,
},
["Invocar guardia de Los Bajos Fondos"] = {
203892,
},
["Triturar flanco"] = {
203898,
294335,
},
["Invocar maestro ciudadano de Jandvik"] = {
203908,
},
["Escudo y yelmo"] = {
203910,
},
["Teletransporte de la arena"] = {
203911,
},
["Prototipo F"] = {
203912,
383668,
},
["Prototipo D"] = {
203913,
},
["Desterrado en el tiempo"] = {
203914,
},
["Saltar a gesta Armas"] = {
203920,
203921,
},
["Obteniendo poder"] = {
203925,
210093,
210105,
210453,
210467,
210485,
210489,
210499,
210502,
},
["Hechizo de aparición de lente"] = {
203926,
},
["Girar"] = {
203928,
213331,
},
["Invocar guerrero de Jandvik 01"] = {
203929,
},
["Invocar guerrero de Jandvik 02"] = {
203930,
},
["Invocar guerrero de Jandvik 03"] = {
203931,
},
["Invocar guerrero de Jandvik 04"] = {
203932,
},
["Invocar guerrero de Jandvik 05"] = {
203933,
},
["Invocar maestro guerrero de Jandvik"] = {
203934,
},
["Disfraz claro"] = {
203944,
},
["Aura de espíritu"] = {
203950,
267881,
},
["Tajo rompeterra"] = {
203956,
278720,
},
["Escondido a plena vista"] = {
203959,
},
["Guardián galáctico"] = {
203964,
213708,
},
["Vinculo de la Pesadilla"] = {
203966,
203969,
},
["Encender la pira de Throndyr"] = {
203967,
},
["Pisoteo salvaje"] = {
203968,
203971,
},
["IA personalizada"] = {
203970,
208726,
208740,
211407,
211492,
},
["Celador de la tierra"] = {
203974,
203975,
},
["Revertir forma de viaje"] = {
203979,
255543,
287120,
},
["Trozos de alma"] = {
203981,
210788,
1245577,
1245584,
},
["Ver a Thisalee"] = {
203984,
},
["Teletransporte desde la nave de la Legión"] = {
203985,
},
["Teletransporte a la nave de la Legión"] = {
203986,
217014,
},
["Abandonar La llamada de los salvajes"] = {
203987,
},
["Polvo mágico"] = {
203988,
},
["Desaparición de portal de biblioteca"] = {
203990,
},
["Lanzar cristales de Esquirla Oscura"] = {
203993,
},
["Lanzar lúpulos"] = {
203994,
204392,
},
["Lanzar yerbanegra"] = {
203995,
},
["Desenlace"] = {
203996,
232894,
1237180,
1247566,
1250477,
1269656,
1278213,
1281974,
1281975,
1286099,
},
["Brebaje de tormenta perfecto"] = {
203997,
},
["Seguidor: Chen Cerveza de Trueno"] = {
203998,
},
["Lanzar saco"] = {
203999,
},
["Conversación de escena final"] = {
204007,
204164,
204169,
204174,
204183,
204672,
204674,
204676,
204998,
205008,
205068,
205530,
205861,
206321,
206326,
206327,
206438,
206502,
206512,
206520,
206523,
206524,
206584,
206694,
206695,
206696,
206708,
206752,
207016,
207020,
207022,
207023,
207027,
207032,
207213,
207486,
208252,
208256,
208260,
208262,
208264,
208266,
208268,
208304,
208306,
208318,
208442,
208450,
208458,
208485,
208503,
208604,
208633,
208712,
208747,
208751,
208756,
208788,
208812,
208975,
208977,
209052,
209054,
209075,
209078,
209144,
209266,
209306,
209328,
209398,
209551,
209589,
209711,
209738,
209751,
209760,
209762,
209766,
209771,
209773,
209775,
209777,
209900,
209924,
210193,
210408,
210442,
210564,
210629,
210710,
210870,
211324,
211352,
211356,
211359,
211361,
211365,
211374,
211597,
211606,
211609,
211622,
211652,
211909,
212239,
212348,
212349,
212350,
212351,
212419,
212447,
213068,
213070,
213072,
213074,
213347,
213927,
213929,
214389,
214982,
214984,
215341,
215361,
215372,
215474,
215611,
215613,
215615,
215617,
215677,
215831,
215897,
215959,
215990,
216051,
216053,
216063,
216084,
216104,
216147,
216742,
217418,
217419,
217420,
217422,
217423,
218038,
218039,
218040,
218041,
218042,
218043,
218051,
218053,
218054,
218055,
218056,
218057,
218058,
218059,
218060,
218061,
218062,
218063,
218064,
218065,
218970,
218971,
218972,
218973,
218974,
218975,
219851,
220797,
220801,
220805,
220808,
220810,
220812,
220815,
220819,
220821,
220823,
220825,
220827,
220829,
220832,
220834,
220838,
220859,
220864,
220867,
221108,
221109,
221110,
221111,
221112,
221650,
221851,
221853,
221855,
221871,
221880,
221889,
221893,
221895,
222264,
222498,
222699,
222704,
222710,
222720,
222722,
222724,
222731,
222734,
222737,
222740,
222743,
222747,
222751,
222756,
222758,
222768,
222821,
222941,
223074,
223075,
223140,
223294,
223320,
223351,
223368,
223502,
223681,
223860,
223878,
223880,
223882,
223885,
223889,
223891,
223907,
223910,
224494,
226487,
226983,
229049,
229070,
229089,
229365,
229474,
229483,
229669,
229673,
229883,
229892,
229897,
229910,
230020,
230132,
230133,
230134,
230135,
230136,
230157,
230281,
230282,
230321,
230409,
230429,
230430,
230486,
230495,
230857,
230879,
230897,
230939,
231223,
231369,
231370,
231479,
231480,
231481,
231482,
231483,
231484,
231485,
231486,
231714,
231743,
231887,
231888,
232035,
232065,
232289,
232334,
232411,
232422,
232622,
232969,
233142,
233145,
233826,
233890,
234117,
234120,
234466,
234468,
234469,
234474,
234485,
234487,
234605,
234699,
234709,
234962,
234964,
234983,
234984,
234992,
235001,
235067,
235094,
235146,
235148,
235184,
235238,
235282,
235291,
235441,
235482,
235547,
235594,
235633,
235635,
235637,
235644,
235670,
235672,
235718,
235772,
235867,
236081,
236087,
236088,
236089,
236093,
236094,
236095,
236101,
236102,
236103,
236104,
236105,
236260,
236268,
236271,
236332,
236534,
236579,
236581,
236760,
237225,
237335,
237557,
237695,
237701,
237718,
237878,
238249,
239027,
239029,
239035,
239067,
239333,
239348,
239802,
239840,
239845,
239849,
239851,
239854,
239858,
239862,
239865,
239867,
239870,
239873,
239890,
239895,
240283,
240321,
240408,
240491,
240589,
240613,
240616,
240618,
240620,
240715,
240723,
240757,
241031,
241038,
241052,
241053,
241071,
241074,
241079,
241085,
241127,
242096,
243646,
245643,
245897,
249021,
251017,
251425,
251427,
251429,
251431,
251433,
251435,
251437,
251439,
251441,
253016,
258895,
258937,
259119,
263493,
263531,
263805,
263880,
263890,
264044,
264183,
264843,
267131,
267285,
267393,
267439,
267506,
269189,
269210,
269212,
270247,
270254,
270256,
270941,
270942,
270945,
270946,
270950,
270951,
271061,
271064,
271066,
271152,
271154,
271156,
271158,
271160,
271162,
272161,
272162,
272163,
273160,
273165,
273188,
273206,
273208,
273211,
273213,
273400,
273410,
273426,
273576,
273580,
273639,
273793,
273802,
273966,
274029,
274037,
274423,
274953,
274967,
275088,
275627,
275645,
276270,
276273,
276285,
276287,
277369,
277371,
277642,
281347,
306967,
306994,
306999,
326852,
326861,
327538,
327970,
327972,
328811,
329057,
329180,
329357,
329899,
330950,
331361,
331374,
331467,
331626,
332139,
332220,
332349,
332589,
333823,
334426,
335667,
336019,
},
["Rugidos guturales"] = {
204012,
},
["Bendición de salvación"] = {
204013,
204015,
},
["Ver pescado"] = {
204016,
},
["Bendición de resguardo contra hechizos"] = {
204018,
},
["Martillo bendito"] = {
204019,
204301,
229976,
250711,
250712,
250713,
250714,
264086,
264089,
290490,
332894,
332895,
343031,
343032,
343035,
343036,
343039,
343044,
362914,
362915,
397660,
397661,
397662,
397663,
397664,
397665,
420091,
420092,
},
["Marca ígnea"] = {
204021,
204022,
207744,
207771,
209245,
209247,
320962,
343010,
},
["Sentencia del cruzado"] = {
204023,
343113,
},
["Invocar alce"] = {
204027,
},
["Famélico"] = {
204029,
252322,
313662,
338351,
1275705,
},
["Ojo bomba"] = {
204032,
204039,
204118,
204121,
204123,
},
["Vehículo de granjero: mantener"] = {
204033,
204047,
204049,
},
["Vehículo de granjero: invocar"] = {
204034,
204037,
},
["Llama persistente"] = {
204050,
},
["Suelo consagrado"] = {
204054,
268918,
268923,
343095,
343096,
343097,
400643,
402254,
403724,
414554,
414555,
419277,
419280,
419281,
436980,
},
["Titileo fantasmal"] = {
204063,
204064,
1270630,
},
["Haz lunar"] = {
204066,
204069,
414613,
1270292,
},
["Potenciación de púa de alma"] = {
204072,
},
["Protector justo"] = {
204074,
},
["Batalla final"] = {
204077,
204079,
238684,
271411,
278804,
326329,
406984,
},
["Friomortal"] = {
204080,
204085,
233395,
},
["Siguiendo la pista"] = {
204081,
},
["Diana"] = {
204089,
204090,
},
["Potenciación de piedra de alma"] = {
204091,
},
["Atado con sombras"] = {
204093,
},
["Sombras de Taerar"] = {
204100,
204109,
204110,
},
["Marcar a Galar'thus y NB"] = {
204102,
},
["Flagelo blasonado"] = {
204114,
},
["Explosivos adheridos"] = {
204120,
},
["Tortura de las Sombras"] = {
204125,
},
["Invocar señuelo"] = {
204126,
},
["Sanación de tanque de mazmorra"] = {
204127,
},
["aedm2"] = {
204128,
},
["Acechador de la tundra"] = {
204132,
279941,
279942,
},
["Centro helado"] = {
204135,
232520,
},
["Aparición de larva"] = {
204137,
},
["Escudo de maná potenciado"] = {
204138,
},
["Caballero templario"] = {
204139,
},
["Escudo de ojos"] = {
204140,
},
["Llamas rebotadoras"] = {
204142,
204144,
},
["Máquina de asesinar"] = {
204143,
},
["Winston bebé"] = {
204148,
},
["Paso rápido"] = {
204149,
},
["Égida de Luz"] = {
204150,
204335,
215995,
216109,
227558,
237379,
237384,
241186,
243393,
243598,
244085,
248691,
248850,
353367,
358934,
},
["Invocar a Slifna"] = {
204152,
},
["Golpe resonador"] = {
204159,
204170,
},
["Racha helada"] = {
204160,
204165,
204167,
204199,
305392,
426666,
427272,
},
["Desplegar señuelo"] = {
204162,
},
["Lobo de guerra prestigioso"] = {
204166,
},
["Llevado"] = {
204171,
},
["Potenciar a Valtrois"] = {
204176,
204178,
},
["Alimentar a Valtrois"] = {
204182,
204184,
},
["Estado de hambre de Valtrois"] = {
204185,
},
["Provocación de señuelo"] = {
204186,
},
["Protector salvaje"] = {
204190,
204205,
204358,
},
["Invocar runa trampa"] = {
204192,
227722,
229048,
},
["Purgar al maligno"] = {
204197,
204213,
451738,
451740,
},
["Explosión de escudo"] = {
204208,
},
["Desmontar balista"] = {
204214,
},
["Sombras invasoras"] = {
204215,
251031,
307312,
307314,
307316,
307317,
307318,
307319,
391235,
449332,
449335,
449685,
453869,
453870,
472568,
},
["¡Por detrás!"] = {
204216,
},
["Marca de los Brisaveloz"] = {
204219,
},
["Frenesí rabioso"] = {
204222,
204223,
322930,
322931,
323640,
323641,
},
["Ira de Sargeras"] = {
204225,
207417,
257869,
},
["Espada ensangrentada"] = {
204227,
241093,
260401,
458753,
460499,
460500,
},
["Rastro de Naralax"] = {
204228,
},
["Campamento de Naralex"] = {
204230,
},
["Siguiendo el rastro"] = {
204231,
204233,
204234,
294364,
294382,
294452,
294457,
},
["Invocar anguila de Rok'nash"] = {
204232,
},
["Heridas graves"] = {
204237,
208093,
210985,
211699,
1251027,
1292205,
1298984,
},
["Ojo atormentador"] = {
204243,
234428,
240548,
},
["Invocar anguila de Rok'nash (instantáneo)"] = {
204244,
},
["Miedo atormentador"] = {
204246,
},
["Aguas purificantes"] = {
204247,
204248,
},
["Cancelar Siguiendo el rastro"] = {
204250,
},
["Sueño de Derrelicto"] = {
204253,
},
["Despejar clones"] = {
204259,
345758,
},
["Fuerza brillante"] = {
204263,
},
["Con la recompensa en mente: Obteniendo poder 02"] = {
204265,
},
["Maestría de vudú"] = {
204268,
},
["Aguas ondulantes"] = {
204269,
204281,
},
["World - Send General Trigger 1 To Self - 120s - 50% fail - Spawn"] = {
204272,
233476,
233477,
233478,
233479,
},
["Ovación de clones"] = {
204274,
},
["Tajoarcano"] = {
204275,
205200,
},
["Rabia primigenia"] = {
204276,
243818,
244812,
264667,
272678,
275200,
288267,
288269,
289520,
357650,
368511,
1242159,
1270241,
},
["Campo de fuerza\013\010"] = {
204278,
},
["Invocar portales"] = {
204279,
},
["Cañón Tesla\013\010"] = {
204280,
230372,
},
["Trampa oscura"] = {
204282,
},
["Fragmento roto"] = {
204284,
},
["Bloqueador de línea de visión"] = {
204289,
204291,
209972,
209974,
},
["Trozos cristalinos"] = {
204292,
204306,
204509,
209696,
209958,
},
["Tótem de Golpe de contraataque"] = {
204331,
208990,
208997,
},
["Bolsazo"] = {
204334,
},
["Mordedura enfurecida"] = {
204339,
},
["Aperitivo de Har'kess"] = {
204340,
},
["Poza de las Sombras"] = {
204345,
355137,
},
["Explosión de runas"] = {
204351,
469131,
},
["Lobo del Trueno"] = {
204352,
204354,
},
["Cancelar auras"] = {
204353,
285043,
292342,
292470,
298313,
298315,
300352,
305604,
330759,
347989,
387891,
430210,
},
["Objetivo completado"] = {
204355,
350493,
},
["Líder del clan"] = {
204365,
},
["Prisioneros de Petragrís"] = {
204367,
204368,
207243,
207245,
},
["Robo en Roepiedra"] = {
204369,
204370,
},
["Llamada del escórpido"] = {
204371,
204372,
210080,
210172,
},
["Atadura Arcana"] = {
204373,
204378,
204529,
204531,
211659,
214966,
214977,
470216,
},
["Botín del vinculapiedras"] = {
204374,
204375,
},
["Cola de escórpido"] = {
204376,
209787,
209791,
441604,
441607,
},
["Fragmentos ácidos"] = {
204381,
214651,
214652,
214654,
214657,
214718,
},
["Armonización elemental"] = {
204385,
1263288,
},
["Afinidad acuática"] = {
204388,
},
["Fuego y hielo"] = {
204389,
204391,
247526,
382886,
},
["Control de lava"] = {
204395,
236746,
},
["Invocar barca de Chen"] = {
204396,
},
["Furia terrenal"] = {
204398,
204399,
},
["Teletransporte a: Lagar de Aegira"] = {
204401,
},
["Tormentas ambulantes"] = {
204403,
},
["Chen con un saco"] = {
204404,
},
["Maquinaciones viles: vórtice de almas"] = {
204405,
227056,
},
["Lazo de relámpagos"] = {
204437,
305483,
305484,
305485,
371792,
},
["Movimiento en fase"] = {
204441,
204442,
},
["Tajo de relámpagos"] = {
204443,
204444,
},
["Poza Sagrada"] = {
204445,
},
["Exoesqueleto quitinoso"] = {
204448,
204975,
206947,
},
["Alimento"] = {
204449,
},
["Portal de Akazamzarak"] = {
204454,
},
["Lanzar Retorno del campeón"] = {
204458,
},
["Vulnerabilidad exoesquelética"] = {
204459,
},
["Putrefacción volátil"] = {
204463,
204470,
204777,
},
["Disparar gel de peste"] = {
204464,
},
["Prueba de sombrero de safari"] = {
204467,
},
["Pulverizar peste"] = {
204469,
204478,
},
["Oscuridad escalofriante"] = {
204472,
204479,
},
["Interrumpir a invocador"] = {
204474,
},
["Drenar orbe"] = {
204487,
},
["Viento furioso aneblado"] = {
204495,
204496,
204505,
},
["Escudo de pesadilla"] = {
204511,
},
["Voluntad de Azshara"] = {
204515,
},
["Agotamiento de alma"] = {
204517,
242037,
348434,
348978,
348983,
355376,
358164,
1300235,
1300516,
},
["Formación de orden de druidas"] = {
204538,
},
["Mirada purgante"] = {
204539,
220640,
},
["Confluencia de la Naturaleza"] = {
204542,
},
["Asignar barra de hechizos de druida"] = {
204543,
},
["Seguidor: Mog'dorg el Marchito"] = {
204547,
},
["Seguidor: El Gran Akazamzarak"] = {
204570,
},
["Crear runa trampa"] = {
204575,
},
["Arpón naga"] = {
204579,
204580,
204586,
204587,
},
["Activar contramedida"] = {
204588,
},
["Tridente de naga empalado"] = {
204589,
},
["Fragmentos crepitantes"] = {
204592,
204602,
204603,
204609,
204692,
217611,
},
["Hacha de vrykul empalado"] = {
204594,
},
["Escudo de Khadgar"] = {
204601,
},
["Fuente de Atracción letal"] = {
204610,
},
["Falsa Atracción letal de las Sombras"] = {
204612,
204615,
204620,
},
["Muerte instantánea de prisión vil"] = {
204618,
},
["Equilibrista"] = {
204624,
204626,
221171,
},
["Baluarte mayor"] = {
204640,
},
["Sacudida de tierra"] = {
204647,
},
["Baluarte menor"] = {
204648,
375995,
375996,
1239002,
},
["Temerario"] = {
204653,
375399,
458580,
458592,
},
["Equilibrado"] = {
204654,
},
["Siega de sangre"] = {
204659,
204660,
},
["Adiós, Tótem de Runa"] = {
204662,
},
["Vuelo de Tótem de Runa"] = {
204663,
},
["Eliminar vuelo de Tótem de Runa"] = {
204664,
},
["Conversación de introducción naga"] = {
204679,
},
["Recuperación de la Naturaleza"] = {
204680,
267277,
},
["Conversación de escena final naga"] = {
204681,
},
["Susurro oscuro"] = {
204683,
},
["Lanzar Misión completada"] = {
204687,
204826,
},
["Imbuido de Fuego"] = {
204690,
409175,
409185,
410671,
},
["Llamada de la piedra"] = {
204693,
},
["Enjambre de escórpidos"] = {
204697,
204698,
},
["Invocar a Galar'thus para micro"] = {
204699,
},
["Invocar a PNJ"] = {
204701,
209283,
210441,
210620,
212664,
217285,
291279,
294053,
299503,
299897,
300115,
316409,
334461,
339110,
340044,
},
["Gancho oxidado"] = {
204702,
},
["Bloque de hielo 1.5"] = {
204704,
},
["Vehículo de guerrero: mantener"] = {
204705,
},
["Vehículo de campeón: teletransporte"] = {
204706,
211273,
},
["Vórtice ciclónico"] = {
204713,
204851,
204854,
247049,
247051,
},
["Enana con saco"] = {
204716,
},
["En tierra"] = {
204719,
270426,
},
["Desde arriba"] = {
204720,
},
["Pavor debilitante"] = {
204729,
204731,
},
["Quitina volátil"] = {
204733,
210165,
},
["Flecha del fénix"] = {
204734,
204850,
247048,
},
["Lluvia de Fuego vil"] = {
204736,
241985,
242026,
338409,
338410,
344546,
1215200,
1215201,
1216555,
1287454,
1294882,
1294884,
1294894,
1294895,
1294896,
},
["Quitina tóxica"] = {
204742,
204744,
204748,
204751,
},
["Colocando estandarte de Jandvik"] = {
204753,
204803,
204804,
204805,
204806,
204807,
205732,
},
["Permitir lanzamiento de Pudrir"] = {
204755,
},
["Deflagración ardiente"] = {
204757,
288221,
288393,
289469,
},
["Fingir muerte permanente (no se puede aturdir, imposible de rastrear, inmune) var2"] = {
204758,
},
["Maldición de Elune"] = {
204764,
},
["Cogiendo la hoja"] = {
204771,
206357,
206360,
},
["Ahogar"] = {
204773,
204774,
302529,
303200,
304547,
304586,
1295664,
1295665,
1295666,
1295667,
1295668,
},
["Autoeliminarse"] = {
204776,
},
["A la deriva"] = {
204779,
1217321,
1217616,
1217623,
1313487,
},
["Viajar a La Vorágine con Mylra"] = {
204780,
210079,
},
["Maldición de la niebla"] = {
204795,
204802,
},
["Gesta de calentamiento de Ulthalesh"] = {
204816,
},
["Cancelar Fundido a negro"] = {
204818,
},
["Ulthalesh"] = {
204819,
},
["Babosa vil"] = {
204828,
204829,
204840,
209020,
209021,
209139,
236359,
},
["Invocar a Remulos"] = {
204836,
205654,
205709,
},
["Lanzamiento de la IA"] = {
204838,
216206,
216219,
216222,
216405,
221256,
223321,
223450,
224157,
224358,
234122,
236735,
236736,
236738,
245758,
245892,
248161,
249811,
251360,
259573,
277683,
281464,
286075,
291551,
292582,
292957,
298071,
310053,
311257,
311258,
311259,
315621,
315632,
317527,
319372,
329358,
334306,
339418,
341334,
342225,
342343,
342567,
343959,
344099,
344628,
},
["Vorágine giratoria"] = {
204839,
205318,
},
["Fusión vil"] = {
204845,
204846,
204847,
228665,
228666,
228667,
},
["Raíces del despertar"] = {
204852,
},
["Teletransporte a Recodo del Río"] = {
204855,
},
["Baba potenciada"] = {
204856,
},
["Portal de Ritssyn"] = {
204857,
231030,
},
["Invocar portal de Ritssyn"] = {
204858,
},
["Invocar a Ritssyn"] = {
204860,
},
["Rugido de madre"] = {
204866,
204869,
204907,
204908,
},
["Activar resguardo Arcano"] = {
204867,
},
["Resguardo Arcano"] = {
204868,
204870,
204887,
216836,
240706,
1234367,
1234368,
1234369,
1234370,
1234371,
1242202,
1242204,
1242205,
1242207,
1242209,
1296546,
1296948,
},
["Perímetro de buhogatito"] = {
204871,
211795,
},
["Miedo de buhogatito"] = {
204872,
},
["Piel congelada"] = {
204875,
},
["Invocar arrojabilis"] = {
204882,
},
["Combinar páginas"] = {
204888,
},
["Visión de resguardo Arcano"] = {
204889,
},
["Combinar capítulos"] = {
204890,
},
["Filón principal"] = {
204893,
204924,
204931,
},
["Transformar bichos"] = {
204894,
220976,
},
["Tajo de alma"] = {
204895,
},
["Hojamuerte apocalíptica"] = {
204897,
},
["Campeones: invocar vehículo (Minero)"] = {
204900,
227017,
},
["Desgarre de almas"] = {
204909,
217996,
},
["Arrojar bilis"] = {
204913,
},
["Castigador divino"] = {
204914,
216762,
},
["Invocar mortacechador fétido"] = {
204915,
},
["Marcar chupacerebros Sashj'tar"] = {
204916,
},
["Trampa de minería: veta de piedra Ley enorme"] = {
204918,
},
["Alcance de los Vengadores"] = {
204920,
},
["Bendición de serafín"] = {
204927,
205069,
210532,
213646,
225057,
225120,
248878,
290788,
290789,
},
["Veneno de cobra"] = {
204928,
204937,
},
["Ley y orden"] = {
204934,
},
["Furia Arcana"] = {
204935,
212004,
304180,
389686,
1227782,
1227784,
1233978,
1243908,
},
["Marca pérfida"] = {
204936,
257024,
257026,
265879,
265880,
},
["Invocar a Naralex"] = {
204938,
205869,
219470,
},
["Marca del maldito"] = {
204943,
204944,
},
["Vientos de fatalidad"] = {
204945,
214284,
335902,
335903,
335904,
384352,
466772,
469270,
},
["Aura de Arboleda de los Sueños"] = {
204949,
},
["Polvo durmiente"] = {
204952,
204953,
204955,
204958,
},
["Invocar bestias sombrías"] = {
204965,
204966,
},
["Espinas hemorrágicas"] = {
204968,
},
["Disparo de cañón de gigante de mar"] = {
204977,
},
["Impacto de disparo de cañón de gigante de mar"] = {
204978,
},
["Jurisdicción"] = {
204979,
204980,
402971,
},
["Trampa de minería: depósito de piedra Ley monumental"] = {
204981,
},
["Prospección"] = {
204986,
},
["Machaque de hielo"] = {
204989,
},
["Abriendo alijo Sashj'tar"] = {
204992,
},
["Bonanza"] = {
204993,
204994,
},
["Pisotón rompemundos"] = {
205006,
205303,
},
["Trampa de minería: afloramiento de piedra Ley"] = {
205009,
},
["Morir 3 segundos"] = {
205012,
},
["Teletransporte a: Bosque del Ocaso"] = {
205013,
},
["Puñetazo de muro"] = {
205017,
},
["Familiar Arcano"] = {
205022,
210126,
},
["Invierno solitario"] = {
205024,
},
["Hasta los huesos"] = {
205027,
205766,
1308659,
},
["Que arda todo"] = {
205029,
1254512,
1275858,
},
["Al máximo"] = {
205032,
216933,
},
["Fuego controlado"] = {
205033,
280450,
421971,
421972,
421973,
422091,
424719,
},
["Resguardo de hielo"] = {
205036,
},
["Vendaval ártico"] = {
205038,
},
["Erosión"] = {
205039,
210134,
210154,
215702,
},
["Piedra portal de Dalaran"] = {
205040,
},
["Mente infectada"] = {
205043,
225943,
},
["Núcleo de destructor de azufre"] = {
205053,
206528,
206529,
206530,
206531,
206532,
206533,
206534,
206535,
206536,
206537,
206538,
206539,
206540,
206541,
},
["Estado de luz"] = {
205056,
},
["Poder oculto"] = {
205057,
216864,
},
["Trampa de minería: núcleo de destructor de azufre"] = {
205060,
},
["Collar de dominación"] = {
205061,
},
["Cambio de facción: Alianza"] = {
205062,
},
["Cambio de facción: Horda"] = {
205063,
},
["Torrente del Vacío"] = {
205065,
214860,
263165,
289577,
304969,
305036,
307863,
307866,
317581,
317582,
317583,
1214665,
1214714,
1215010,
1215786,
1270344,
},
["Extender infección"] = {
205070,
},
["Descubriendo"] = {
205071,
205079,
205083,
205085,
205086,
205087,
205176,
205253,
205257,
205457,
216767,
},
["Eliminar control"] = {
205072,
},
["Invocar tormenta"] = {
205074,
241329,
377414,
377426,
394936,
394937,
},
["Escudo de la cólera"] = {
205082,
},
["Terror del Vacío"] = {
205084,
},
["Fuego infernal llameante"] = {
205088,
205089,
205258,
205259,
206881,
206882,
218624,
218625,
233160,
233161,
1246804,
1246805,
1297071,
1297074,
},
["Ciego vil"] = {
205097,
},
["Tejido de espada"] = {
205106,
},
["Asalto voraz"] = {
205107,
205108,
},
["Esencia drenada"] = {
205110,
444426,
1228086,
},
["Torbellino destructivo"] = {
205115,
205116,
226386,
226389,
232208,
232211,
},
["Invocar libros"] = {
205136,
},
["Invocar guía cazador"] = {
205137,
},
["Trampa de herboristería: flor de raposa floreciente"] = {
205139,
},
["Mano dura de Archavon"] = {
205144,
},
["Fermentación siniestra"] = {
205147,
243943,
},
["Entropía inversa"] = {
205148,
266030,
},
["Equipar a la fuerza"] = {
205152,
208779,
211764,
214715,
447467,
1246071,
},
["Castigaelfos ataca el edificio"] = {
205153,
},
["Matriz para marcar mecavínculo"] = {
205154,
209646,
},
["Vigía"] = {
205158,
205162,
382416,
},
["Grito inspirador"] = {
205163,
212089,
},
["Haz de matojo vil"] = {
205166,
},
["Paseo a medida del ettin"] = {
205174,
},
["Manojo de flores de raposa"] = {
205177,
},
["Efigie de alma"] = {
205178,
205247,
205260,
205277,
},
["Singularidad fantasma"] = {
205179,
205246,
205276,
},
["Invocar miradaoscura"] = {
205180,
334183,
387278,
},
["Llamarada rugidora"] = {
205184,
372476,
372487,
372490,
429360,
1244310,
},
["Revuelta"] = {
205186,
205197,
},
["Recolectando"] = {
205190,
205192,
205676,
205677,
205679,
205680,
205681,
205682,
205683,
205684,
261857,
263723,
272615,
277093,
277303,
277304,
369822,
369896,
370440,
370443,
374579,
375491,
385211,
408789,
411452,
416681,
461181,
461361,
469037,
1223540,
1223541,
1230794,
1242586,
1242671,
1242673,
1242679,
1242680,
1243490,
1246632,
1246661,
1251312,
1275755,
1294428,
1295889,
1299380,
1308936,
1309429,
},
["Mordisco de terror"] = {
205196,
271971,
1213251,
1213884,
},
["Pena de muerte"] = {
205201,
348619,
403607,
403608,
},
["Bajar a Azsuna: invocar a Khadgar en forma de cuervo"] = {
205204,
},
["Frío de la tumba"] = {
205209,
},
["Glóbulo potenciado"] = {
205213,
},
["Misil de glóbulo potenciado"] = {
205214,
},
["Invocar glóbulo potenciado"] = {
205216,
},
["Cristal de estasis"] = {
205225,
205226,
205230,
205346,
},
["Romper cristal"] = {
205227,
},
["Muerte de gigante Pelajevil"] = {
205241,
206588,
206590,
206591,
206592,
206593,
206594,
206595,
206596,
206597,
206598,
206599,
206600,
206601,
206602,
},
["Carga de profundidad de seforio"] = {
205244,
},
["Barra de cancelar hechizo ritual"] = {
205263,
},
["Lanzamiento inverso: tonel de pólvora"] = {
205269,
},
["Estela de cenizas"] = {
205273,
205290,
209122,
214083,
218001,
255937,
255941,
316993,
322723,
357856,
405345,
405350,
430476,
453868,
},
["Trampa de desuello: gigante Pelajevil"] = {
205285,
},
["Detonar tonel de pólvora"] = {
205286,
206202,
},
["Caída segura de gusano"] = {
205288,
},
["Favor del escórpido"] = {
205289,
},
["Haardgrim"] = {
205295,
},
["Alrik"] = {
205296,
},
["Ojo del Archimago"] = {
205305,
},
["Llamas de Azzinoth"] = {
205312,
},
["Lanza vil"] = {
205313,
205315,
206966,
233810,
233821,
},
["Golpe del Señor del Viento"] = {
205320,
205414,
214854,
222029,
392983,
395519,
395521,
},
["Hechizo fallido"] = {
205323,
},
["Aura de guardián de Sylvanas"] = {
205325,
},
["Grito vigorizador"] = {
205326,
205327,
},
["Penumbra"] = {
205329,
205866,
205868,
205870,
206758,
222873,
222876,
223197,
223200,
223201,
223205,
364031,
443399,
443403,
443724,
444523,
448078,
449374,
449795,
1245391,
1245417,
1245500,
1265877,
},
["Volar a la Cala del Naufragio"] = {
205336,
},
["Baba resinosa"] = {
205338,
},
["Picadura de calamar infernal"] = {
205339,
},
["Escama del celador de la tierra"] = {
205340,
208562,
208571,
},
["Conflagración inflamada"] = {
205345,
},
["Cazador de demonios"] = {
205356,
212611,
217311,
462065,
},
["Disparo de boleadora"] = {
205365,
},
["Planear hasta el Refugio Alblanco"] = {
205366,
},
["Teletransporte a: Torreón Grajo Negro"] = {
205373,
426400,
},
["Teletransporte a: Arboleda Corazón Oscuro"] = {
205374,
},
["Pilotando"] = {
205375,
288065,
385340,
},
["Teletransporte a: Ojo de Azshara"] = {
205376,
},
["Teletransporte a: Cámaras del Valor"] = {
205377,
213529,
228931,
232624,
},
["Teletransporte a: Guarida de Neltharion"] = {
205379,
},
["Desaparición de Luron"] = {
205382,
},
["Guadaña de Elune"] = {
205387,
},
["Tarro Sashj'tar flotante"] = {
205388,
},
["Teletransporte a: Catacumbas de Suramar"] = {
205390,
},
["Teletransporte a: Fauce de Almas"] = {
205392,
},
["Teletransporte a: Bastión Violeta"] = {
205394,
},
["Teletransporte a: Cámara de las Celadoras"] = {
205395,
},
["Clonar gatito"] = {
205396,
},
["Teletransporte a: Palacio de Suramar"] = {
205397,
},
["Teletransporte a: Pesadilla Esmeralda"] = {
205399,
},
["Luron: aura invocada"] = {
205402,
},
["Pesca con lanza"] = {
205405,
430036,
430037,
430039,
},
["Regalo de Sheilun"] = {
205406,
214483,
214501,
214502,
399491,
399494,
399496,
399497,
399510,
},
["Gran conjunción"] = {
205408,
},
["Instintos desesperados"] = {
205411,
205478,
358528,
},
["Cazador cuerpo a cuerpo"] = {
205413,
},
["Aura de machaque"] = {
205416,
},
["En construcción"] = {
205419,
315336,
},
["Flecha lastimera"] = {
205421,
205425,
278019,
347609,
348055,
348056,
348064,
354831,
355589,
355596,
355839,
357616,
357617,
357618,
392058,
392060,
392061,
398388,
459805,
459806,
459808,
},
["Comunión con Helya"] = {
205424,
209587,
},
["Signo estelar: cangrejo"] = {
205429,
},
["Disparo marcado"] = {
205441,
250121,
250133,
},
["Cazador a distancia"] = {
205442,
},
["Espadas de Guerra de los Valarjar"] = {
205443,
208578,
},
["Signo estelar: lobo"] = {
205445,
},
["Pesca con patín cohete"] = {
205466,
222262,
},
["Carámbanos"] = {
205473,
1246832,
},
["Id"] = {
205477,
205535,
},
["Explosión estelar"] = {
205486,
},
["Ver cadáver de Cólera de Dargrul"] = {
205489,
},
["Volver a aprender misiones de desuello"] = {
205500,
280520,
},
["Volver a aprender misiones de herboristería"] = {
205501,
280517,
},
["Volver a aprender misiones de alquimia"] = {
205502,
},
["Volver a aprender misiones de herrería"] = {
205503,
},
["Volver a aprender misiones de encantamiento"] = {
205504,
},
["Volver a aprender misiones de ingeniería"] = {
205505,
},
["Volver a aprender misiones de inscripción"] = {
205507,
},
["Volver a aprender misiones de joyería"] = {
205508,
},
["Volver a aprender misiones de peletería"] = {
205509,
},
["Volver a aprender misiones de sastrería"] = {
205510,
},
["Brebaje cauterizador"] = {
205516,
},
["Busto parlante de Nathanos: paso 4, parte 2"] = {
205519,
},
["Gasa de batalla"] = {
205522,
236262,
},
["Iluminación de niebla"] = {
205534,
},
["Potenciación de pilar de La Vorágine"] = {
205538,
},
["Grandes jefes - Limpiar"] = {
205542,
},
["Aura fantasma"] = {
205543,
205544,
329441,
},
["Furia de Odyn"] = {
205545,
205546,
205547,
214871,
227625,
228902,
385059,
385060,
385062,
1223155,
1223156,
},
["Invocar a Vermisina Sinhueso"] = {
205550,
},
["Eyección coronal"] = {
205554,
205556,
206464,
208276,
1237287,
1237345,
1237352,
1238176,
},
["Alardear"] = {
205579,
426423,
426479,
449231,
},
["Eliminar beneficios de aspirante"] = {
205586,
},
["Llamada de las pesadillas"] = {
205588,
223117,
223120,
},
["Garra Feroz"] = {
205589,
208601,
208602,
},
["Eco de las Valkyras"] = {
205592,
205593,
},
["Despierta al demonio interior"] = {
205598,
207128,
},
["Lanzar carga de profundidad"] = {
205600,
},
["Salto impetuoso"] = {
205601,
},
["Caos impetuoso"] = {
205602,
207532,
211495,
},
["Invertir magia"] = {
205604,
},
["Miasma"] = {
205611,
212238,
272540,
341357,
341457,
358624,
358633,
358634,
377582,
1276325,
1276326,
1276327,
1276329,
1276330,
1276676,
1290231,
1290232,
},
["Ennegrecido"] = {
205612,
},
["Purificar con fuego"] = {
205625,
208770,
},
["Cacería eterna"] = {
205626,
208769,
1270898,
1270900,
1270901,
1271092,
},
["Filos dentados"] = {
205627,
208790,
208796,
212881,
},
["Atropello demoníaco"] = {
205629,
208645,
213491,
280744,
},
["Agarre de Illidan"] = {
205630,
208175,
208618,
208813,
1233409,
1233417,
1233418,
1233579,
1233589,
},
["Pistola de bengalas asesina"] = {
205635,
},
["Tajo de alma vil"] = {
205646,
205811,
236543,
239352,
},
["Eyección vil"] = {
205649,
},
["Paso del tiempo"] = {
205653,
206819,
206828,
208640,
},
["Ataduras de nieve de Toravon"] = {
205658,
205659,
},
["Fragmento de Fríosombra"] = {
205660,
208414,
341852,
},
["Ímpetu salvaje"] = {
205673,
},
["Anomalía cronomática"] = {
205674,
},
["Pirogénica de Alythess"] = {
205675,
205678,
},
["Manojo de aethril"] = {
205685,
},
["Manojo de frondasueños"] = {
205686,
},
["Manojo de fjarnskaggl"] = {
205687,
},
["Manojo de rosas luz estelar"] = {
205688,
},
["Bestia temible: basilisco"] = {
205691,
209967,
1218223,
},
["Bestia temible: gorila"] = {
205694,
208548,
},
["Trampa de herboristería: aethril floreciente"] = {
205695,
},
["Iniciar Carga de pilar y El camino de la destrucción"] = {
205696,
},
["Relicario de almas"] = {
205702,
},
["Colocar lámpara"] = {
205703,
},
["Alma ígnea"] = {
205704,
337547,
391144,
},
["Sombras embrujadas"] = {
205706,
},
["Orbe temporal"] = {
205707,
212874,
213000,
213001,
216030,
216032,
216033,
227217,
376329,
},
["Trampa de herboristería: frondasueño floreciente"] = {
205712,
},
["Trampa de herboristería: fjarnskaggl floreciente"] = {
205713,
},
["Trampa de herboristería: rosa luz estelar floreciente"] = {
205714,
},
["Abandonar: Hacia la Arboleda de los Sueños"] = {
205717,
205722,
},
["Angus Cebatormenta"] = {
205719,
},
["Ritual recurrente"] = {
205721,
214811,
},
["Sed roja"] = {
205723,
},
["Invocar artefacto falso"] = {
205724,
},
["Aparición inconcebible"] = {
205739,
},
["Erupción acechante"] = {
205741,
208237,
208322,
341544,
341547,
341548,
342497,
342498,
342499,
},
["Égida de Morgalash"] = {
205742,
205776,
},
["Catapulta de guerrero: terminar salto"] = {
205744,
},
["\"Sir Perrétez\""] = {
205751,
},
["Cordón de energía de Lethtendris"] = {
205753,
205756,
},
["Fijación atormentadora"] = {
205770,
205771,
},
["Enfriar molde"] = {
205778,
},
["Derretir barra de metal"] = {
205779,
},
["Detonación atormentadora"] = {
205780,
205782,
205794,
},
["Crear barra de metal"] = {
205781,
},
["Elemental"] = {
205787,
223054,
},
["Nota de Kel'danath 09-10"] = {
205789,
},
["Elección del jugador - Borrar"] = {
205793,
227834,
},
["Caperuza de desdén eterno"] = {
205797,
},
["Barra de energía ultradensa"] = {
205798,
},
["Opresor"] = {
205800,
},
["Trampa de minería: afloramiento de pizarra vil"] = {
205802,
},
["Trampa de minería: veta de pizarra vil enorme"] = {
205804,
},
["Trampa de minería: depósito de pizarra vil monumental"] = {
205805,
},
["Llevar envío de elementium"] = {
205810,
},
["Catapultarse a Monte Alto"] = {
205813,
205814,
},
["Quijotes de hueso de Traquesangre"] = {
205816,
216140,
},
["Reparar balista"] = {
205836,
},
["Balista reparada"] = {
205837,
},
["Balista dañada"] = {
205839,
},
["Choque de espaldas"] = {
205840,
},
["El Ensueño"] = {
205843,
206000,
206001,
206243,
},
["Lanzar buque de combate"] = {
205847,
205966,
},
["Buque de combate de la Alianza"] = {
205860,
},
["Invocar llaves del Torreón Grajo Negro"] = {
205873,
},
["Descargado"] = {
205886,
},
["Cubierto"] = {
205900,
209714,
212229,
212230,
305628,
309353,
312017,
356352,
411254,
411542,
},
["Crecimiento pestilente"] = {
205902,
205903,
205931,
},
["A toda vela"] = {
205909,
},
["Clomp bajo"] = {
205911,
},
["Clomp medio"] = {
205914,
},
["Clomp alto"] = {
205915,
},
["Lanzar invocación de artefacto"] = {
205920,
},
["Cañones de estribor"] = {
205921,
},
["Indumentaria de rogg duro"] = {
205925,
},
["Bien abrillantado"] = {
205929,
},
["Inmunidad a la Legión"] = {
205940,
},
["Marca del archidruida"] = {
205944,
},
["Exoesqueleto imbuido"] = {
205947,
},
["Bop alto"] = {
205949,
},
["Bop medio"] = {
205950,
},
["Bop bajo"] = {
205951,
},
["Cañón veloz"] = {
205959,
206163,
},
["Aire caliente"] = {
205960,
},
["Cañones de babor"] = {
205961,
},
["Soltar gas"] = {
205962,
},
["Tink bajo"] = {
205973,
},
["Tink medio"] = {
205974,
},
["Tink alto"] = {
205975,
},
["Buque de combate de la Horda"] = {
205977,
},
["Vender"] = {
205997,
},
["Apariencia de jugador de El Ensueño"] = {
206002,
},
["Imitación onírica"] = {
206005,
},
["Soñoliento"] = {
206006,
427044,
},
["Indumentaria de Clomprul"] = {
206007,
},
["Soñar despierto"] = {
206008,
},
["Indumentaria de Boprul"] = {
206009,
},
["Indumentaria de Tinktul"] = {
206010,
},
["En barco"] = {
206024,
},
["Invocar a Campanilla"] = {
206026,
},
["Honrar la memoria de Centella"] = {
206028,
},
["Nave destruida"] = {
206048,
209429,
250851,
},
["Estocada con arco"] = {
206051,
},
["Perforación de flecha"] = {
206061,
},
["Conjunto de la Pesadilla"] = {
206068,
},
["Navegar"] = {
206077,
206084,
},
["Despertar en la Pesadilla"] = {
206101,
206103,
206109,
},
["Posesión de Jeremy"] = {
206124,
},
["Poder de contendiente"] = {
206150,
},
["Carga de contendiente"] = {
206151,
},
["Entregar piedra sólida"] = {
206157,
206158,
},
["Marca de la traición"] = {
206181,
206188,
206191,
206196,
206270,
},
["Levantar"] = {
206182,
214552,
1225014,
1233793,
1311785,
},
["Levantando"] = {
206183,
258992,
280646,
287718,
386543,
409298,
419911,
424527,
445460,
},
["Teletransporte a la Oficina del Jefe de Correos"] = {
206185,
260816,
260819,
},
["Fuego infernal líquido"] = {
206204,
206219,
206554,
206555,
206561,
206611,
206616,
206621,
206622,
206624,
243503,
243527,
280263,
280264,
280265,
},
["Autoexplosión de tonel de pólvora"] = {
206205,
},
["Fuego infernal líquido potenciado"] = {
206220,
206581,
206586,
209191,
},
["Ataduras de energía vil potenciadas"] = {
206221,
206366,
206367,
206370,
206384,
209029,
209086,
},
["Ataduras de energía vil"] = {
206222,
206223,
206330,
206339,
206340,
206354,
206373,
206383,
206392,
206401,
206850,
209011,
211961,
211962,
353753,
353788,
353807,
353813,
354088,
},
["Entidad de la Fuente de la Noche"] = {
206225,
206255,
},
["Ojo de Gul'dan"] = {
206226,
207718,
209270,
209277,
209324,
209454,
209463,
209518,
211133,
272131,
272142,
340761,
340762,
340764,
342535,
342536,
342537,
1250197,
1250208,
1250265,
1276700,
},
["Campo de tiempo detenido"] = {
206228,
208917,
211832,
},
["Volver con tortuga marina"] = {
206240,
},
["Hipnofobia"] = {
206242,
},
["Lanzar invocación de cofre"] = {
206244,
},
["Tribuna de peste"] = {
206253,
},
["Aura de límites del encuentro (habitación intacta)"] = {
206261,
},
["Archidruida"] = {
206300,
},
["Manifestación de Azzinoth"] = {
206305,
221148,
221149,
221151,
226932,
227264,
227277,
227281,
},
["Invocar elemental esclavo"] = {
206306,
},
["Meteorito de corrupción"] = {
206308,
206341,
206369,
207849,
224508,
},
["Noche ilusoria"] = {
206311,
206365,
206385,
206391,
465212,
466073,
467378,
},
["Ventaja injusta"] = {
206317,
209417,
},
["Desolación corruptora"] = {
206323,
206362,
207834,
207983,
207984,
},
["Llamada de lo salvaje"] = {
206332,
336742,
359844,
361582,
361641,
361709,
361712,
362753,
362754,
},
["Cadena de Thrayn"] = {
206338,
281573,
},
["Ráfaga vil"] = {
206351,
206352,
206388,
206620,
206627,
226717,
239573,
242733,
1216839,
1253497,
1311579,
},
["Marca de Malfurion"] = {
206353,
},
["Nova de energía"] = {
206358,
},
["Invocar fragmentos de artefacto"] = {
206359,
},
["Aparición de portal"] = {
206368,
234803,
},
["Jarabe de peste efervescente"] = {
206372,
},
["Misil de fragmento de artefacto"] = {
206379,
},
["Mano de fe de Tyr"] = {
206380,
},
["Activar explosión de artefacto"] = {
206381,
},
["Robar Luz"] = {
206387,
216944,
},
["Estado de renacimiento de Zakajz"] = {
206390,
},
["Crear globo"] = {
206395,
},
["Cebo explosivo"] = {
206396,
226650,
},
["Viaje de Zann'esu"] = {
206397,
226852,
},
["Llama vil"] = {
206398,
206399,
208384,
208893,
208904,
211208,
211480,
216719,
233003,
236517,
241994,
242013,
252014,
253612,
403273,
},
["Invocar guardián: Brann Barbabronce"] = {
206404,
},
["Mantener invocación de guardián: Brann Barbabronce"] = {
206405,
},
["Chillido de la maestra de las mareas"] = {
206413,
},
["Primera baja"] = {
206416,
462151,
},
["Bomba de peces"] = {
206417,
206419,
206421,
206422,
206423,
206425,
242043,
242046,
242048,
242052,
242054,
},
["La Belígera"] = {
206429,
206436,
206439,
},
["Ráfaga de frío"] = {
206431,
206432,
228365,
228366,
},
["Aura de bienvenida"] = {
206443,
206449,
206450,
},
["Lágrimas"] = {
206447,
},
["Ejecutar barra de hechizos de dios antiguo"] = {
206448,
},
["¡Ejecutar!"] = {
206455,
206456,
},
["Alma hendida"] = {
206458,
206822,
227042,
},
["Esencia de la noche"] = {
206462,
206466,
465251,
465278,
},
["Golpes terráneos"] = {
206463,
207727,
},
["Zakajz drenado"] = {
206467,
},
["Eliminar quiebravoluntades avieso"] = {
206469,
},
["Sangría"] = {
206473,
207690,
263801,
},
["Enjambre buscador"] = {
206474,
213238,
465204,
465205,
466147,
},
["Cuchilla del caos"] = {
206475,
236237,
},
["Exergía"] = {
206476,
208628,
},
["Apetito demoníaco"] = {
206478,
210041,
},
["Peste carroñera"] = {
206480,
212997,
223021,
465201,
465202,
},
["Fuga Arcana"] = {
206482,
206484,
206487,
206488,
208875,
214182,
1238002,
},
["Desaparición de objetos de la Legión"] = {
206493,
206619,
},
["Ampolla de gas anestésico"] = {
206494,
},
["Barrera resonante"] = {
206497,
210296,
210336,
},
["Llamas de Sargeras"] = {
206499,
206503,
212686,
221603,
221605,
221606,
221783,
221784,
221785,
228190,
238074,
},
["Emanación vil"] = {
206513,
206514,
206515,
206525,
216952,
216953,
243505,
243506,
280248,
418122,
},
["Desaparición de reptador"] = {
206542,
212833,
},
["Sueño Esmeralda"] = {
206556,
206812,
370368,
371268,
371269,
373032,
375232,
},
["El Maníaco"] = {
206557,
},
["El Custodio"] = {
206559,
208095,
208098,
},
["El Limpiador"] = {
206560,
},
["Mirada helada"] = {
206565,
206569,
223411,
},
["Luz robada"] = {
206567,
},
["Limpiador"] = {
206570,
1218466,
},
["Carga de dragón"] = {
206572,
206579,
1217487,
},
["Tajo resonante"] = {
206574,
206580,
207261,
219617,
257703,
},
["Impacto de cometa"] = {
206577,
206628,
},
["Acelerar el paso del tiempo"] = {
206578,
},
["Ralentizar el paso del tiempo"] = {
206587,
},
["Recolocando vagón..."] = {
206605,
209013,
},
["Partículas cronométricas"] = {
206607,
},
["Liberación temporal"] = {
206608,
206609,
206610,
219964,
219965,
219966,
},
["Ráfaga de tiempo"] = {
206612,
206613,
206614,
214049,
214050,
219982,
219984,
},
["Raíces de la Pesadilla"] = {
206625,
218397,
},
["Recogiendo grano..."] = {
206631,
209039,
},
["Ordenando cajón..."] = {
206632,
209040,
},
["Corrigiendo banco..."] = {
206634,
209038,
},
["Fractura de maná"] = {
206645,
206711,
206748,
206749,
},
["Ojo de Leotheras"] = {
206649,
206650,
},
["Alma oscurecedora"] = {
206651,
222207,
222209,
222222,
440042,
441572,
},
["Contaminación oscurecida"] = {
206652,
442498,
},
["Hojas de la Pesadilla"] = {
206653,
206654,
206655,
206656,
209000,
209001,
209118,
211579,
211802,
341552,
341553,
341554,
341560,
341562,
342312,
342486,
342488,
},
["Bazar Roepiedra"] = {
206659,
206660,
},
["Experiencia eliminada"] = {
206662,
306600,
306715,
348443,
},
["Refuerzos fronterizos"] = {
206666,
206667,
},
["Comiendo rocas"] = {
206671,
},
["Esencia de destrozo"] = {
206675,
212519,
445466,
1235731,
},
["Marca abrasadora"] = {
206677,
206678,
206679,
211633,
213145,
213148,
213152,
213157,
213166,
213179,
213181,
213182,
213227,
213566,
214341,
1235582,
},
["Purificación de la Naturaleza"] = {
206681,
},
["Resonancia de la Fuente de la Noche"] = {
206682,
211452,
},
["Aumento temporal"] = {
206683,
},
["Reducción temporal"] = {
206684,
},
["Flema de cobra"] = {
206685,
264059,
},
["Llamas de jefe"] = {
206705,
},
["Haces de llamas"] = {
206710,
},
["Vehículo de Cuerno del Cielo: Mantener"] = {
206714,
},
["Vehículo de cazador Supervivencia: Mantener"] = {
206715,
},
["Vehículo de chamán: Mantener"] = {
206716,
},
["Invocar vehículo aleatorio"] = {
206718,
211271,
},
["Teletransporte desde la Guerra de los Ancestros (Monte Alto)"] = {
206720,
234251,
234252,
234253,
},
["Vehículo de minero: Mantener"] = {
206721,
},
["Asedio de las urriacas"] = {
206724,
206726,
},
["Equipo dorado"] = {
206728,
206729,
206730,
206731,
206732,
206733,
245636,
251565,
251672,
372512,
},
["Llamas Sagradas"] = {
206735,
207036,
406545,
},
["Obelisco vil"] = {
206737,
206841,
206875,
210273,
229945,
229946,
229947,
229948,
229951,
229952,
229953,
229990,
353601,
353602,
353646,
},
["Cosecha Oscura"] = {
206744,
208806,
221807,
227757,
},
["Llamas rompientes"] = {
206750,
206753,
224249,
},
["Vista previa de vehículo aleatorio (aura de zona)"] = {
206759,
211272,
},
["Agarre de las Sombras"] = {
206760,
263656,
263658,
306965,
},
["Renovación purificadora"] = {
206761,
},
["Graznido aterrador"] = {
206762,
332165,
},
["Destruyendo fetiche"] = {
206766,
},
["Pesadilla coagulada"] = {
206767,
},
["Bocadillo de chat"] = {
206770,
211565,
383101,
384528,
394090,
394125,
394142,
},
["Corrupción rezumante"] = {
206774,
206846,
},
["Segar esencia"] = {
206775,
278501,
279449,
279450,
},
["Vacío de la Pesadilla"] = {
206776,
206777,
206778,
},
["Embozo de las Sombras"] = {
206779,
208880,
426736,
1233735,
},
["Cancelar montar en remapiés Vendaval Azur"] = {
206781,
},
["Presencia corruptora"] = {
206782,
207581,
207607,
267508,
271198,
273295,
},
["Pedazo tóxico"] = {
206788,
206789,
206792,
206796,
206798,
215062,
},
["Misiones de Brytag completadas"] = {
206790,
},
["Límites de la arena"] = {
206797,
},
["Liberación de Brytag"] = {
206800,
},
["Lluvia de los cielos"] = {
206803,
206804,
206959,
1233185,
1233187,
1233188,
1247163,
1247171,
1247188,
1247195,
1247199,
1247201,
},
["Relámpago etéreo"] = {
206814,
},
["Ira purificadora"] = {
206820,
206821,
206824,
206834,
215072,
},
["Ralentizado"] = {
206826,
212600,
239448,
255304,
288560,
456594,
},
["Bomba alquímica"] = {
206831,
206832,
206833,
},
["Mirada de Vethriz"] = {
206840,
207627,
208533,
213910,
217770,
217771,
228286,
},
["Hoja contaminada del Vacío"] = {
206845,
},
["Herida parasítica"] = {
206847,
212294,
227035,
227036,
227037,
},
["Toque de la Pesadilla"] = {
206855,
},
["Saquear G'Hanir corrupto"] = {
206858,
206859,
},
["Aparece Ursol"] = {
206862,
},
["Despertar del guardián"] = {
206863,
},
["Toxina mental"] = {
206869,
206870,
206871,
},
["Regresar a la realidad"] = {
206872,
},
["Corrupción: Realidad inconmensurable"] = {
206876,
206878,
206879,
207160,
225900,
},
["Zapatos para la nieve ligeros como una pluma de Ullr"] = {
206889,
},
["Agua profanada"] = {
206890,
},
["Efímero"] = {
206895,
326823,
},
["Alma desgarrada"] = {
206896,
258836,
258837,
258839,
258939,
260899,
319416,
351281,
1252857,
1259708,
1259713,
},
["Regeneración entrópica"] = {
206899,
},
["Detalle de petricor"] = {
206902,
},
["Desatar a la bestia"] = {
206910,
},
["Tromba caprichosa"] = {
206912,
208839,
209279,
},
["Invocar imagen de Kalec"] = {
206916,
},
["Armadura Arcana"] = {
206932,
206952,
221510,
},
["Represalia sangrienta"] = {
206935,
},
["Eyección helada"] = {
206936,
},
["Fisuras de Vacío"] = {
206941,
206944,
206946,
206948,
},
["Nova gélida"] = {
206949,
206953,
206954,
231205,
},
["Al'maiesh, la Cuerda de la Esperanza"] = {
206950,
211435,
211440,
211442,
211443,
},
["Pez roca"] = {
206955,
206956,
},
["Baba superior"] = {
206957,
},
["Tiembla ante mí"] = {
206961,
206962,
212390,
},
["Ráfaga del Vacío"] = {
206965,
214425,
214426,
214486,
},
["Voluntad de la necrópolis"] = {
206967,
},
["Brecha en el casco"] = {
206972,
},
["Baluarte impío"] = {
206974,
},
["Invocar a Guardiana de G'Hanir"] = {
206979,
206981,
206982,
},
["Ente vil revoltoso"] = {
206984,
208869,
208882,
},
["Campo esparcido"] = {
206985,
210332,
217830,
},
["Teletransporte a: Monte Hyjal"] = {
206987,
206988,
228274,
},
["Asalto a Tótem del Trueno"] = {
206992,
206993,
224824,
224827,
},
["Erupción de la marea"] = {
206995,
206996,
206997,
206998,
206999,
207000,
208986,
208987,
208988,
208989,
208991,
208992,
208993,
208994,
},
["Relámpago fulminante"] = {
207001,
},
["Ursul"] = {
207007,
},
["Velocidad: lenta"] = {
207011,
},
["Velocidad: normal"] = {
207012,
},
["Velocidad: rápida"] = {
207013,
},
["Desafío alfa"] = {
207017,
},
["Propósito asesino"] = {
207018,
252191,
252202,
},
["Amonestación"] = {
207025,
},
["Torturador"] = {
207029,
240798,
},
["Latigazo de zarcillo"] = {
207041,
},
["Vientos silbadores"] = {
207055,
207056,
},
["Arpón Sashj'tar"] = {
207059,
},
["Niebla congelante"] = {
207060,
239891,
},
["Eficiencia asesina"] = {
207061,
207062,
},
["Ráfaga de taquiones"] = {
207063,
},
["Explosión Sashj'tar"] = {
207064,
},
["Energía Sagrada inestable"] = {
207066,
},
["Trueno del titán"] = {
207068,
207081,
207094,
207097,
218635,
218638,
},
["Pequeño relleno de Cólera Sagrada"] = {
207070,
223673,
223675,
},
["Salud al 99%"] = {
207078,
207109,
207535,
},
["Salud al 34%"] = {
207080,
},
["Invocar: guardián de Theryn"] = {
207082,
},
["Mantener invocación: Theryn"] = {
207083,
},
["Quemadura de Cólera Sagrada"] = {
207086,
},
["Cadenas de la marea"] = {
207088,
},
["Olas furiosas"] = {
207092,
},
["Mano de llama vil"] = {
207098,
},
["Canalizar cólera Sagrada"] = {
207099,
},
["Vida corta"] = {
207100,
},
["Manos viles"] = {
207101,
218209,
},
["Invertir montar en Atraquito"] = {
207102,
224977,
},
["Montar en Atraquito"] = {
207103,
},
["Atenuación rúnica"] = {
207104,
221322,
},
["Vendas de triple capa"] = {
207112,
},
["Pila de vendas"] = {
207115,
},
["Desesperación del foso"] = {
207117,
208483,
},
["Atracción del mar"] = {
207118,
210029,
210030,
210031,
210032,
210033,
},
["Invocar engendro de carne"] = {
207121,
},
["Invocar a Mylra en Dalaran"] = {
207124,
},
["Invocar a Picotormenta en Dalaran"] = {
207125,
},
["Setelo"] = {
207126,
},
["Arma de runas hambrienta"] = {
207127,
},
["Destrucción purificadora"] = {
207141,
207327,
207328,
},
["Eyección del Vacío"] = {
207143,
1231477,
1231482,
1231483,
},
["Presa inmovilizada"] = {
207144,
207149,
},
["Erupción del Vacío"] = {
207145,
207148,
207381,
228360,
228361,
284506,
284511,
284512,
285431,
296492,
303870,
304709,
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
["Conversación: llegada de Valtrois"] = {
207152,
},
["Que la niebla te lleve"] = {
207154,
207155,
},
["Infestación Morromugre"] = {
207156,
207157,
},
["Entregando"] = {
207158,
227027,
227029,
412811,
},
["Ataque sigiloso kóbold"] = {
207159,
},
["Poderío de la abominación"] = {
207161,
207165,
211831,
},
["Granizo cegador"] = {
207167,
317898,
},
["Se acerca el invierno"] = {
207170,
207171,
211794,
391805,
},
["Recuperar el Cuerno del Cielo"] = {
207183,
207184,
},
["Escudo volátil"] = {
207188,
},
["Seguidor: Taran Zhu"] = {
207190,
207217,
},
["Armas de Alamuerte"] = {
207201,
207202,
207204,
207205,
},
["Escudo de Escarcha"] = {
207203,
440857,
},
["Rompeolas"] = {
207206,
259232,
277216,
426762,
},
["Marcar a Tyrande 0"] = {
207208,
225112,
},
["Destruir artefacto: Thas'dorah"] = {
207216,
},
["Destruir artefacto: Furia Titánica"] = {
207218,
},
["Seguidor: El Rey Mono"] = {
207219,
},
["Seguidor: Angus Puño de Hierro"] = {
207220,
},
["Seguidor: Hiro"] = {
207222,
},
["Seguidora: Sylara Cantacero"] = {
207223,
},
["Seguidora: Aegira"] = {
207225,
},
["Suspiro de destrucción"] = {
207226,
207229,
215705,
},
["Construyendo balista"] = {
207227,
},
["Distorsión de la Fuente de la Noche"] = {
207228,
207234,
220925,
228335,
},
["Arpón improvisado"] = {
207231,
},
["Seguidora: Clamatormentas Mylra"] = {
207232,
211710,
},
["Seguidor: Lord Hydraxis"] = {
207233,
},
["Seguidor: Celestos"] = {
207235,
},
["Seguidor: Nobundo"] = {
207236,
},
["Seguidor: Rehgar Furiatierra"] = {
207237,
},
["Seguidor: Escaldius"] = {
207238,
},
["Seguidor: Avalanchion"] = {
207239,
},
["Seguidor: Muln Furiatierra"] = {
207240,
},
["División sombría"] = {
207244,
207249,
207297,
207299,
304379,
304382,
304384,
304391,
342133,
342134,
},
["Seguidor: Calydus"] = {
207247,
},
["Seguidora: Jubeka Domasombras"] = {
207248,
},
["Seguidora: Kira Almaíra"] = {
207250,
},
["Seguidora: Shinfel Jurañublo"] = {
207251,
},
["Seguidor: Zinnin Smythe"] = {
207252,
},
["Seguidoras: Gemelas eredar"] = {
207254,
},
["Gotas potenciadas"] = {
207255,
},
["Generador de murciélagos"] = {
207257,
},
["Descomposición amenazante"] = {
207258,
207274,
207275,
},
["El jugador invoca a Vanessa"] = {
207259,
207270,
},
["Llagas rebosantes"] = {
207264,
207267,
295878,
},
["Espíritu esmeralda"] = {
207266,
},
["Fiebre de ébano"] = {
207269,
},
["Consejo del Titán Oscuro"] = {
207271,
},
["Custodiamuerte"] = {
207273,
},
["Revelación de Destromath"] = {
207276,
},
["Batalla final de Belo'vir"] = {
207277,
207283,
},
["Encierro Arcano"] = {
207278,
},
["Rugido de los siete leones"] = {
207280,
207318,
},
["Ascendente real"] = {
207285,
207288,
},
["Suramar"] = {
207286,
455253,
},
["Asalto profano"] = {
207289,
},
["Mirada paralizante"] = {
207293,
207488,
},
["Destruir artefacto: Caballero de la Muerte Sangre"] = {
207303,
},
["Castigador"] = {
207305,
207387,
212988,
225413,
},
["Sombras desgarradoras"] = {
207311,
1241567,
1241569,
},
["Conversación: Colmillosauro"] = {
207312,
207463,
207466,
207747,
207848,
214279,
214958,
215085,
215086,
216190,
216191,
216199,
216201,
216202,
216203,
216207,
216208,
216238,
216239,
216280,
216281,
216283,
216284,
216285,
216286,
216287,
},
["Eructador de lodo"] = {
207313,
212027,
},
["Destruir artefacto: Garra Feroz"] = {
207314,
231089,
},
["Escudo de cadáver"] = {
207319,
212753,
},
["Tormento de mil almas"] = {
207320,
207324,
207325,
},
["Zampaconjuros"] = {
207321,
},
["Destruir artefacto: sacerdote Sagrado"] = {
207339,
210423,
},
["Espíritu de Zephyrus"] = {
207341,
},
["Diseño Aldrachi"] = {
207343,
391409,
},
["Robo de esencia"] = {
207344,
},
["Esencia robada"] = {
207345,
347046,
1244626,
1248061,
},
["Aura de dolor"] = {
207347,
1227151,
1227154,
},
["Crecidas de agua"] = {
207348,
},
["Mediador oscuro"] = {
207349,
212412,
},
["Fantasma en la niebla"] = {
207351,
207524,
207527,
},
["Hojas de Guerra perfeccionadas"] = {
207352,
},
["Caricia de la madre de las mareas"] = {
207354,
209950,
},
["Sensación de urgencia"] = {
207355,
208416,
},
["Corrientes refrescantes"] = {
207356,
},
["Remanso de la marea"] = {
207358,
},
["Decreto de la Reina"] = {
207360,
208899,
299250,
302161,
302266,
302267,
},
["Destruir artefacto: Hojas del Príncipe Caído"] = {
207361,
},
["Mantenimiento acumulativo"] = {
207362,
208205,
228948,
},
["Destruir artefacto: Fauce del Maldito"] = {
207363,
},
["Poder de las olas"] = {
207364,
209842,
209843,
},
["Destruir artefacto: Felo'melorn"] = {
207365,
},
["Teletransporte a Aguja de La Ciudadela Violeta arriba - Islas Abruptas"] = {
207368,
},
["Destruir artefacto: Puños de los Cielos"] = {
207369,
},
["Teletransporte a Aguja de La Ciudadela Violeta abajo - Islas Abruptas"] = {
207370,
},
["Teletransporte a Aguja de La Ciudadela Violeta abajo - Paso de la Muerte"] = {
207371,
},
["Cielo vil"] = {
207373,
225515,
},
["Teletransporte a Aguja de La Ciudadela Violeta arriba - Paso de la Muerte"] = {
207374,
},
["Fuerza infernal"] = {
207375,
},
["Destruir artefacto: Apocalipsis"] = {
207377,
},
["Destruir artefacto: Falce del Paso de la Muerte"] = {
207378,
},
["Destruir artefacto: Guadaña de Elune"] = {
207379,
},
["Abundancia"] = {
207383,
207640,
396720,
396721,
1220518,
1248190,
1251294,
},
["Flores primaverales"] = {
207385,
207386,
},
["Tótem de Protección ancestral"] = {
207399,
},
["Vigor ancestral"] = {
207400,
207401,
},
["Piedra de hechizo de Kel'danath"] = {
207402,
207404,
207862,
223622,
223768,
224552,
224553,
},
["Temporizador de aura de guardián Marchito"] = {
207403,
},
["Destruir todos los artefactos"] = {
207405,
},
["Trinchador de almas"] = {
207407,
214740,
214743,
216188,
216192,
216196,
216218,
},
["Corrupción: Locura"] = {
207409,
},
["Nova del Vacío"] = {
207410,
207439,
224055,
271724,
274842,
302319,
329740,
446858,
446859,
1233962,
1234195,
},
["Marca de la Pesadilla"] = {
207419,
},
["Obra maestra de Xavaric"] = {
207428,
207472,
},
["Marchito embelesado"] = {
207429,
},
["Energía al 100%"] = {
207430,
285891,
},
["Equipar a G'Hanir corrupto"] = {
207431,
},
["Crear refuerzo de G'Hanir corrupto"] = {
207432,
208482,
},
["Energía al 50%"] = {
207434,
},
["Aturdimiento eliminado por embelesamiento"] = {
207436,
},
["Energía al 75%"] = {
207437,
},
["Zancada de Aggramar"] = {
207438,
226974,
1221407,
1221408,
},
["Absorbiendo energía"] = {
207448,
207459,
211692,
},
["Falla Sagrada"] = {
207452,
},
["Aparición de semilla de la Pesadilla"] = {
207455,
},
["Viaje espiritual de Recodo del Río"] = {
207457,
},
["Esporas de la Pesadilla"] = {
207458,
223423,
223427,
228509,
},
["Sembrar semillas de la Pesadilla"] = {
207460,
207471,
},
["Apuesta de caza"] = {
207461,
207473,
},
["Teletransporte desde viaje espiritual"] = {
207483,
},
["Cancelar Forma de oso"] = {
207484,
},
["Abandonar cancelaciones de aura"] = {
207485,
225350,
},
["Sobrecarga cronométrica"] = {
207491,
},
["Vacío concentrado"] = {
207492,
244817,
244823,
244828,
244832,
244859,
244861,
244862,
},
["Expulsando energía"] = {
207493,
},
["Protección ancestral"] = {
207495,
207498,
465022,
465023,
465024,
},
["Sobrecargar Vacío concentrado"] = {
207496,
},
["Entrar en cañón"] = {
207497,
},
["Explosión de arpón"] = {
207499,
207500,
207504,
},
["Deflagración de propagador vil"] = {
207508,
},
["Sello titilador"] = {
207523,
},
["Odio infinito"] = {
207528,
213479,
213480,
},
["Haces"] = {
207544,
337710,
},
["Diadema de fuego de dragón de Darckli"] = {
207547,
},
["Tolerancia al dolor"] = {
207549,
},
["Teletransporte - La Cámara del Nexo"] = {
207551,
207901,
208013,
211719,
},
["Reavivación totémica"] = {
207553,
255234,
},
["Trance de An'juna"] = {
207555,
},
["Guardia de Uther"] = {
207558,
207559,
},
["G'Hanir, el Árbol Madre"] = {
207560,
},
["G'Hanir"] = {
207561,
207562,
207563,
},
["Enviar evento: Pedir refuerzos"] = {
207568,
},
["Enviar evento: Ciudadanos en posición"] = {
207570,
},
["Risco Estridente"] = {
207571,
207572,
},
["Despojar el cuerpo"] = {
207577,
207590,
},
["Llamada del Árbol Madre"] = {
207582,
207583,
},
["Aumentando conocimiento"] = {
207586,
219978,
227852,
236302,
236477,
236488,
236489,
236490,
240745,
243176,
243177,
243178,
243182,
243183,
243187,
245133,
},
["Ilterendi, joya de la corona de Lunargenta"] = {
207587,
207589,
},
["Crear fetiche de maleficios"] = {
207596,
},
["Inmortalidad de Riscopáramo"] = {
207599,
},
["Tajo purulento"] = {
207601,
},
["Objeto Inmortal"] = {
207603,
},
["Luz de la Crematoria"] = {
207604,
},
["Fuerza de Ferren Marcus"] = {
207614,
},
["Ofrenda de la Val'kyr dorada"] = {
207628,
378279,
393879,
},
["Paso fullero"] = {
207629,
207706,
},
["Susurro de los Nathrezim"] = {
207633,
207635,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
