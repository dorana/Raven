local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "esMX" then return end

local spells = {
["Doomhammer Rocks Visual"] = {
193503,
},
["Vethir Land Trigger"] = {
193504,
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
256000,
256005,
256035,
256040,
256042,
257272,
257273,
278992,
278993,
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
["Vástago natormento"] = {
193514,
},
["Valarjar Ghost Visual"] = {
193515,
},
["Invocar a Torgus"] = {
193516,
193699,
},
["Nightmare Flight Test"] = {
193517,
},
["Transformación de Havi"] = {
193518,
230410,
},
["Start: Demon Hunters - Play Scene"] = {
193525,
},
["Invocar a Tharillon"] = {
193528,
},
["Madera muerta"] = {
193529,
},
["Aspecto de lo salvaje"] = {
193530,
},
["Estratagema más profunda"] = {
193531,
},
["Enfoque firme"] = {
193533,
193534,
},
["Receta: novela romántica tórrida"] = {
193542,
},
["Doomhammer Approach Aura"] = {
193544,
},
["Infusión de cristal vil"] = {
193547,
},
["Bloodtotem War Harness Visual"] = {
193551,
},
["Invocar caído de la noche"] = {
193560,
193561,
},
["Invocar trepador de pesadilla"] = {
193562,
},
["Pez pesado"] = {
193563,
},
["Levántate, caído"] = {
193566,
193594,
203775,
},
["Restos de vulpinia"] = {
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
["Invocar zorro frenético"] = {
193573,
},
["Ensartando"] = {
193576,
193577,
227837,
},
["Vincular alma"] = {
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
264657,
264658,
1287508,
1287513,
1287520,
1287522,
1287552,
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
["Teletransporte: Introducción sobre Suramar"] = {
193590,
},
["Marcar a Havi"] = {
193593,
},
["Nova estática"] = {
193597,
220079,
},
["Giro de tentáculo"] = {
193598,
193599,
},
["Invocar archimago 2"] = {
193602,
},
["Mancha de tinta"] = {
193603,
},
["Visión de Escudo Arcano"] = {
193606,
},
["Doble golpe"] = {
193607,
257464,
257465,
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
},
["Semilla vil"] = {
193612,
193613,
193615,
},
["Catalizando secuencia Arcana"] = {
193618,
},
["Instrucciones de Bill Agitalanzas"] = {
193621,
},
["Martillo de Khaz'goroth"] = {
193622,
},
["Teatro de las Sombras"] = {
193623,
},
["Relámpago excesivo"] = {
193624,
193625,
},
["Teletransporte: Fortaleza Escudo de Tormenta (Zona JcJ)"] = {
193626,
},
["Teletransporte: Puesto de avanzada de Lanza de Guerra (Zona JcJ)"] = {
193627,
},
["Acometida oscura"] = {
193628,
193630,
193634,
197478,
197484,
1227558,
1238708,
1238709,
1255625,
1255626,
},
["Salpicadura acuosa"] = {
193636,
233371,
240066,
241514,
241989,
},
["Cólera del dragón"] = {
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
["Dentellada ósea"] = {
193639,
},
["Planificación compleja"] = {
193640,
193641,
},
["Al dolor"] = {
193644,
},
["Pensamientos demenciales"] = {
193647,
},
["Cosmetic - Knocked Out"] = {
193649,
193650,
},
["Prototipo de carrerilla hacia atrás"] = {
193653,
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
["Águila condenadora"] = {
193666,
},
["Hoja salvaje"] = {
193668,
417033,
417121,
417125,
417129,
417248,
},
["Viajes dimensionales básicos"] = {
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
["Prototipo de carrerilla hacia atrás B"] = {
193678,
},
["Tsunami de Aguablanca"] = {
193679,
},
["Polluelo Cuerno del Cielo"] = {
193680,
},
["Llamar tormenta"] = {
193682,
193683,
},
["Bruma de los Vigías"] = {
193684,
},
["Caída de Ysera, fase 2 a 3, reproducir escena"] = {
193685,
},
["Tajo irregular"] = {
193686,
400941,
},
["Invocar escolopácido"] = {
193687,
},
["Aura de área genérica de teletransporte de jugador volando/cayendo a ubicación segura (Draenor)"] = {
193690,
},
["Teletransporte genérico a ubicación segura (Draenor)"] = {
193691,
},
["Corcel de guerra prestigioso"] = {
193695,
},
["¡Ruido sordo!"] = {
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
263352,
},
["Oración sagrada"] = {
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
["Listo para montar"] = {
193707,
},
["Escena de formación de la orden de guerreros"] = {
193709,
},
["Cancelar/Completar escena - Formación de orden"] = {
193711,
},
["Núcleo infernal destruido"] = {
193713,
193714,
241200,
241201,
},
["Realineación zen"] = {
193721,
},
["Fingir muerte permanente (Muerto, imposible de rastrear, inmune, visual de quemadura - Vil)"] = {
193723,
},
["Viaje zen"] = {
193724,
193733,
},
["Cólera de Aggramar"] = {
193735,
193736,
},
["Fingir muerte permanente (Muerto, imposible de rastrear, inmune, visual de quemadura - llama vil)"] = {
193742,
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
["Recuperando el Martillo maldito"] = {
193745,
193746,
193747,
193749,
},
["Receta: Glifo de alas rasgadas"] = {
193748,
},
["Portal: El Martillo Vil"] = {
193752,
203582,
},
["Invocar espíritu del águila"] = {
193756,
194058,
194059,
194060,
},
["Cambio de luz de los naaru"] = {
193757,
205041,
},
["Ritual de retorno"] = {
193758,
205573,
},
["Teletransporte: Salón del Guardián"] = {
193759,
204287,
214991,
216920,
},
["Espada corrupta"] = {
193760,
},
["Punto de extracción"] = {
193761,
202535,
},
["Ira gastada"] = {
193763,
},
["Mirada del magma"] = {
193764,
},
["Explosión de chispa"] = {
193766,
193770,
},
["Cosmetic - Spell Visuals Test"] = {
193771,
},
["Sorprendido"] = {
193772,
194902,
244748,
250224,
},
["Recoge muestras de raíces"] = {
193775,
},
["Extrayendo muestras"] = {
193776,
201044,
},
["Destruir estructura de la Legión"] = {
193782,
},
["Cultivo de aethril"] = {
193784,
193809,
},
["Cultivo de frondasueño"] = {
193785,
193810,
},
["Cultivo de vulpinia"] = {
193787,
193811,
},
["Cultivo de fjarnskaggl"] = {
193788,
193812,
},
["Cultivo de rosa luz estelar"] = {
193789,
193813,
},
["Cultivo de hierba vil"] = {
193790,
193814,
},
["Plantar aethril"] = {
193795,
},
["Plantar frondasueño"] = {
193797,
},
["Plantar vulpinia"] = {
193798,
},
["Plantar fjarnskaggl"] = {
193799,
},
["Plantar rosa luz estelar"] = {
193800,
},
["Plantar hierba vil"] = {
193801,
},
["Plantar semilla"] = {
193802,
251904,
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
["Teletransporte: Vendedores JcJ de Escudo de tormenta"] = {
193807,
},
["Teletransporte: Vendedores JcJ de Lanza de guerra"] = {
193808,
},
["Actualizar auras de la zona y el cambio de fase."] = {
193815,
225956,
},
["Se fue de Ashran recientemente."] = {
193816,
},
["Liberar furia"] = {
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
["Botarang con punta de pinchos"] = {
193832,
},
["Arma múrloc"] = {
193834,
},
["Bendición del Gran Padre"] = {
193837,
},
["Tiempo perdido"] = {
193838,
},
["Tatuando"] = {
193839,
},
["Golpe de Caos"] = {
193840,
204317,
222031,
222971,
},
["Sensación rara"] = {
193841,
},
["Frenesí descorazonado"] = {
193843,
},
["Pulverizador de brebaje"] = {
193851,
},
["Dividir"] = {
193852,
347249,
347414,
1245634,
},
["Tinta de parlahuesos"] = {
193854,
},
["Patear tazón"] = {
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
["Tatuajes inscritos con runas"] = {
193872,
},
["Abolir magia"] = {
193874,
196297,
196352,
196360,
},
["Rapidez mental"] = {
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
["Tren de pensamiento"] = {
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
["Escape zen"] = {
193889,
194151,
},
["Destrucción de piedra vil"] = {
193890,
},
["DH_Template_Spell_Passive"] = {
193891,
},
["Clon umbrío"] = {
193892,
193893,
193894,
193895,
219083,
219085,
227652,
227653,
227654,
249072,
249073,
},
["Demonio renacido"] = {
193897,
},
["Invocar mascota de cazador - Zancudo de llanura"] = {
193917,
},
["Una oferta final: Efecto especial base Kil’Jaeden"] = {
193920,
},
["Avizores Arcanos"] = {
193936,
},
["Fragmento empalador"] = {
193941,
},
["Pozas de moco"] = {
193942,
194006,
},
["Broot"] = {
193943,
},
["Crear trampa de campo estático"] = {
193945,
},
["Huln Flashback: Eche'ro Found"] = {
193946,
},
["Vikingo múrloc"] = {
193947,
193948,
193949,
193950,
},
["Flema espinosa"] = {
193951,
275113,
},
["Red espinosa"] = {
193953,
193956,
215023,
260044,
},
["Oso"] = {
193954,
1266182,
},
["Visual de conejito de polvo"] = {
193955,
},
["Impacto de lanzar barco de juguete vrykul"] = {
193957,
},
["Trampa para osos kvaldir"] = {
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
["Navajas"] = {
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
["Introducción de conversación de Skovald"] = {
193975,
201938,
},
["Vientos de Rasganorte"] = {
193977,
204088,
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
["Cosmetic - Channel - Shackled Spirit Beam"] = {
193990,
},
["Baluarte de Khaz'goroth"] = {
193993,
194012,
},
["Poderío anulado"] = {
193996,
},
["Sombras insidiosas"] = {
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
["Test for the Aegis"] = {
194008,
},
["Test for Aegis"] = {
194009,
},
["Manual del Acechador "] = {
194013,
},
["Ghost State V2 (Blue w/ Alpha)"] = {
194014,
310785,
},
["Tenía la Égida"] = {
194015,
},
["Corrupción del vacío"] = {
194016,
},
["Entereza mental"] = {
194018,
194022,
377065,
377066,
},
["Crédito de Calma antes de la tormenta"] = {
194020,
},
["Prospera en las Sombras"] = {
194024,
194025,
},
["Pensamientos siniestros"] = {
194026,
},
["7.0 Stalker's Mark Special Loot - JPCH"] = {
194028,
},
["Liberar a Kayn: Maestro"] = {
194029,
},
["Attachment Test"] = {
194045,
},
["Rylak espectral presto"] = {
194046,
},
["Acometida de Thalyssra"] = {
194047,
},
["Ardor Arcano"] = {
194049,
},
["Succión de maná"] = {
194050,
194617,
},
["Frenesí de la muerte"] = {
194053,
},
["Visión del acechador"] = {
194054,
},
["Descarga de Acometida de Thalyssra"] = {
194055,
195220,
195235,
},
["Estallido pétreo"] = {
194056,
},
["Empaquetar pertenencias"] = {
194057,
},
["Marcar venado cercano"] = {
194061,
},
["Llamar al venado"] = {
194062,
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
["Trepadora vil"] = {
194073,
194091,
203527,
211833,
216689,
218157,
},
["Gravedad"] = {
194074,
194081,
213038,
213039,
213040,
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
["Estallido de pesadilla"] = {
194080,
},
["Sueños tormentosos"] = {
194085,
},
["Cosmetic - Kvaldir Fog Shield"] = {
194087,
},
["Sin usar"] = {
194092,
302140,
},
["Libera las Sombras"] = {
194093,
},
["Acumulación de muertes de Huln"] = {
194094,
},
["Ráfaga infernal"] = {
194098,
194100,
},
["Aliento de bilis"] = {
194099,
},
["Fango venenoso"] = {
194101,
194102,
},
["Embate venenoso"] = {
194106,
},
["Skyhorn War Harness Visual"] = {
194109,
},
["Ofrenda de la tormenta"] = {
194110,
},
["¡Reclama la Égida!"] = {
194112,
},
["Recuerdo de Huln: Crédito de Huln Eche'ro"] = {
194115,
},
["Fase cenibruja"] = {
194117,
},
["Cornada frenética"] = {
194118,
199108,
},
["Auto ralentización"] = {
194125,
},
["Dalaran 7.0 - Desaparición de lustra zapatos"] = {
194127,
},
["Clamatormentas Mylra"] = {
194134,
194212,
218153,
},
["Comprobación de aura de la montura de Mylra y Escudo de tierra"] = {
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
["Escala de modificación -80%"] = {
194145,
},
["Holograma de la Legión"] = {
194150,
},
["Desvanecimiento de escape zen"] = {
194152,
},
["Brote ancestral"] = {
194159,
},
["Cuero de petrapiel"] = {
194161,
194162,
194163,
},
["Escama tormentosa"] = {
194164,
194165,
194166,
},
["Diente intacto"] = {
194170,
},
["Garra intacta"] = {
194171,
},
["Horror de pesadilla"] = {
194172,
},
["Carnicería de Legion"] = {
194173,
},
["Diario de desuello"] = {
194174,
},
["Invocar holograma"] = {
194177,
231698,
},
["Invocar protector ancestral"] = {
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
["Tótem de Magma de Mylra"] = {
194183,
194188,
},
["Mordedura espantosa"] = {
194184,
},
["Tótem de Magma pasivo de Mylra"] = {
194187,
},
["Sorpresa arácnida"] = {
194189,
},
["Eres tú, sorpresa"] = {
194195,
},
["Toma de las Espadas de Guerra"] = {
194198,
194199,
194201,
},
["Invocación de Cenarius"] = {
194202,
},
["Destripamiento de Legion"] = {
194203,
},
["6TD_Web_B03 State"] = {
194204,
},
["Pinchos viles"] = {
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
["Esquirla perforadora"] = {
194220,
194221,
},
["Fuego a discreción"] = {
194224,
},
["Canción de muerte"] = {
194228,
194241,
215588,
},
["Invocar servidor encadenado"] = {
194231,
},
["Desgarro abismal"] = {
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
["Reactivación de ultravelocidad"] = {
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
["Paranoia piroclástica"] = {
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
["The Witchqueen - Clean Up"] = {
194263,
},
["Capturar kodo"] = {
194264,
194271,
},
["Mordisco del vacío"] = {
194266,
},
["Vara de seforio explosiva"] = {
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
["Contorsión agónica"] = {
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
["Invocar a la sacerdotisa Driana"] = {
194285,
},
["Concentrado"] = {
194289,
221589,
233959,
267919,
431865,
458322,
458489,
473982,
473984,
},
["Reactivar ensamblaje Arcano"] = {
194290,
},
["Cochinito vil"] = {
194294,
},
["Marcado para castigo"] = {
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
["Grandes bolas de fuego"] = {
194313,
},
["Consumo de Imperecefuego"] = {
194314,
},
["Piel fundida"] = {
194315,
},
["Traslación cauterizadora"] = {
194316,
194318,
280015,
280173,
280177,
},
["Aliento hórrido"] = {
194317,
231340,
231351,
231353,
231354,
231356,
231359,
},
["Test Periodc"] = {
194322,
},
["Fragmentar"] = {
194325,
362056,
364978,
364979,
369802,
401817,
401825,
407329,
409592,
411430,
},
["Hidden No More: Eye Beam 01 [Male]"] = {
194326,
},
["Conjuro pirético"] = {
194329,
194331,
},
["Gelatina rellena"] = {
194330,
},
["Alumbrado"] = {
194333,
},
["Recompensa 1 crédito por invasión"] = {
194338,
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
["Desguarneciendo"] = {
194349,
1245653,
},
["Quitar foco"] = {
194350,
},
["Geth'xun intenta agarrar el Martillo maldito - Escena"] = {
194353,
},
["Aura de Llamafruncida"] = {
194354,
},
["Suerte oscura"] = {
194356,
},
["Pisáurido"] = {
194357,
},
["Curar"] = {
194361,
194370,
},
["Limpieza de escena"] = {
194362,
228584,
},
["Hidden No More: Eye Beam 02"] = {
194366,
},
["Hidden No More: Quest Abandon"] = {
194376,
},
["Eco perdido en el tiempo"] = {
194380,
194391,
194671,
},
["Afinidad Ley"] = {
194383,
},
["Imbuyendo"] = {
194390,
236812,
315611,
326093,
417962,
1251017,
1251416,
1288903,
},
["Picada guardia nocturna"] = {
194393,
},
["Inicio de baba de Murky"] = {
194394,
},
["Arte de la cobra"] = {
194397,
},
["Raíces putrefactas"] = {
194401,
},
["Cobra escupidora"] = {
194407,
237838,
257891,
},
["Visual fantasmal de Alamuerte ígneo"] = {
194413,
},
["Jaula de almas"] = {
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
["Cinemática de Suramar"] = {
194415,
298925,
},
["Infusión de Saylanna"] = {
194417,
194418,
194419,
},
["Elimina la infusión de Saylanna"] = {
194422,
},
["Skull Artifact Visual"] = {
194428,
},
["Bomba de pesadilla [PH EFFECT]"] = {
194433,
},
["Puñalada apestada"] = {
194436,
},
["¡Babeado!"] = {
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
["Dracohalcón eclipse"] = {
194464,
},
["Transferir puerta"] = {
194471,
194474,
194477,
194479,
},
["Teletransporte desde flashback de Huln"] = {
194472,
194587,
231726,
},
["Hendidura infernal"] = {
194473,
219020,
239166,
252007,
},
["Runa sagrada"] = {
194475,
194476,
1327807,
1327832,
1327833,
1327834,
1328016,
},
["Tirar vendaje"] = {
194478,
},
["Marca de los Lengua de ceniza"] = {
194481,
},
["Invocar bandidos de Belamy"] = {
194483,
},
["Fuerza a los jugadores a invocar a Mylra"] = {
194485,
},
["Salto con lanza"] = {
194489,
194490,
277495,
277496,
},
["Forzar lanzamiento - Vientos envolventes"] = {
194494,
},
["Alma de la sumisión"] = {
194497,
194531,
327080,
327499,
},
["Doncella escudera capturada"] = {
194499,
},
["Pisotón devastador"] = {
194500,
225249,
313967,
},
["Aliento atormentador"] = {
194501,
},
["Golpe envolvente"] = {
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
["Voluntad de los enanos férreos"] = {
194525,
},
["Voluntad de los taunka"] = {
194526,
},
["Incitar locura"] = {
194529,
194533,
},
["Testing Lock"] = {
194530,
},
["Tallador de runas capturado"] = {
194532,
},
["Palabra Sagrada: Santuario"] = {
194536,
194537,
},
["Invocar inundación salobre"] = {
194540,
},
["Eliminar afinidad ley"] = {
194542,
},
["Voluntad de Rasganorte"] = {
194544,
},
["Vínculo vil"] = {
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
["Ponerse en fase de muerte del Señor del foso"] = {
194551,
},
["Mención del Kirin Tor"] = {
194553,
},
["Huevos explosivos"] = {
194555,
1290408,
},
["Invocar huevo de fénix"] = {
194556,
194567,
},
["Mención de la Espada de Ébano"] = {
194558,
},
["Mención de la Cruzada Argenta"] = {
194559,
},
["Mención de los Hijos de Hodir"] = {
194561,
},
["Mención del Acuerdo del Reposo del Dragón"] = {
194562,
},
["Invocar cabezazo contingente"] = {
194563,
},
["Asiento del amor"] = {
194565,
194582,
194623,
},
["Conversación: Khadgar y Colmillosauro"] = {
194566,
},
["Mención del Consorcio"] = {
194568,
},
["Mención de los Sha'tar"] = {
194569,
},
["Mención de Thrallmar"] = {
194570,
},
["Crédito de infusión"] = {
194572,
217196,
},
["Llamas de vida"] = {
194573,
},
["Mención del Bastión del Honor"] = {
194574,
},
["Mención de la Expedición Cenarion"] = {
194575,
},
["Mención de los Vigilantes del Tiempo"] = {
194576,
},
["Item - Hourglass of Eternity Mirror Image"] = {
194577,
},
["Mención del Bajo Arrabal"] = {
194578,
},
["Objeto - Invocación del Reloj de arena de la eternidad"] = {
194579,
},
["1H reemplaza a Desarmado"] = {
194580,
},
["Objeto - Forzar lanzamiento de jugador del Reloj de arena de la eternidad"] = {
194581,
},
["Martillo de huesos"] = {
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
["Amateur Hour: Confront Hunter"] = {
194600,
},
["Mancha del Mar"] = {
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
["Descarga envolvente"] = {
194610,
},
["Flagelo agónico"] = {
194612,
423523,
},
["Mención de la Vanguardia de la Alianza"] = {
194613,
},
["Disparo salvaje"] = {
194614,
},
["Grito de arpía"] = {
194616,
},
["Conjurar Ojo torvo"] = {
194620,
},
["Conjurar Ojos torvos"] = {
194621,
},
["Bug Testing - Tier Transition"] = {
194622,
},
["Enviar evento: bienvenido a la posada"] = {
194624,
},
["Beam TEST"] = {
194628,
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
["Objeto - Reloj de arena de la eternidad - Susurro de aparición"] = {
194635,
},
["Desgarre maldito"] = {
194636,
},
["Maldición de esperanza"] = {
194640,
},
["Play drum 3, summon NPCs, kill credit"] = {
194647,
},
["Objeto - Reloj de arena de la eternidad - Susurro de desaparición"] = {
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
["Entre fuego y llamas"] = {
194676,
194677,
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
["Jubón de pellejo de guerra"] = {
194702,
194710,
194718,
},
["Brazales de terrocuero"] = {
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
["Jubón de terrocuero"] = {
194726,
194734,
194791,
},
["Bandas de batalla"] = {
194735,
194743,
194751,
},
["Faja de batalla"] = {
194736,
194744,
194756,
},
["Bufas de batalla"] = {
194737,
194745,
194757,
},
["Leotardos de batalla"] = {
194738,
194746,
194752,
},
["Yelmo de guerra de batalla"] = {
194739,
194747,
194753,
},
["Mandiletes de batalla"] = {
194740,
194748,
194754,
},
["Botines de batalla"] = {
194741,
194749,
194755,
},
["Camisote de batalla"] = {
194742,
194750,
194758,
},
["Bandas de escama grabada"] = {
194759,
194767,
194796,
},
["Faja de escama grabada"] = {
194760,
194768,
194797,
},
["Bufas de escama grabada"] = {
194761,
194769,
194798,
},
["Leotardos de escama grabada"] = {
194762,
194770,
194792,
},
["Yelmo de guerra de escama grabada"] = {
194763,
194771,
194794,
},
["Mandiletes de escama grabada"] = {
194764,
194772,
194799,
},
["Botines de escama grabada"] = {
194765,
194773,
194793,
},
["Camisote de escama grabada"] = {
194766,
194774,
194795,
},
["Aro ígneo"] = {
194775,
213325,
},
["Cama de cuero para mascota"] = {
194776,
},
["Correa de cuero para mascotas"] = {
194778,
213314,
445569,
},
["Asiento del amor de cuero"] = {
194779,
},
["Arnés para montar vetecuerno"] = {
194780,
},
["Activador general 10 a cosas encadenadas"] = {
194802,
},
["Play drum 2, summon NPC, kill credit"] = {
194804,
},
["Play drum 1, summon NPCs, kill credit"] = {
194805,
},
["Madre de los diablillos"] = {
194806,
},
["Colmillo de Hocicogris"] = {
194807,
},
["Lista de recetas: botas de las Islas Quebradas"] = {
194813,
},
["Drelanim Susurravientos"] = {
194814,
194816,
205733,
205737,
205738,
},
["Técnica de desuello: cuero de petrapiel (rango 1)"] = {
194817,
},
["Técnica de desuello: cuero de petrapiel (rango 2)"] = {
194818,
},
["Técnica de desuello: cuero de petrapiel (rango 3)"] = {
194819,
},
["Técnica de desuello: escama tormentosa (rango 1)"] = {
194820,
},
["Técnica de desuello: escama tormentosa (rango 2)"] = {
194821,
},
["Técnica de desuello: escama tormentosa (rango 3)"] = {
194822,
},
["Técnica de desuello: pellejo vil (rango 1)"] = {
194823,
},
["Técnica de desuello: pellejo vil (rango 2)"] = {
194824,
},
["Técnica de desuello: pellejo vil (rango 3)"] = {
194825,
},
["Técnica de desuello: diente intacto"] = {
194826,
},
["Técnica de desuello: garra intacta"] = {
194827,
},
["Técnica de desuello: carnicería de Legion"] = {
194828,
},
["Técnica de desuello: destripamiento de Legion"] = {
194829,
},
["Receta: Jubón de pellejo de guerra"] = {
194830,
},
["Exhumar"] = {
194837,
},
["Test Legion Creep"] = {
194838,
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
332567,
400413,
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
201617,
201618,
203241,
203243,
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
["Marcar oso cercano"] = {
194857,
},
["Conflagración de fuego de dragón"] = {
194859,
},
["Flema ácida"] = {
194860,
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
365365,
365367,
365375,
367214,
367215,
},
["Flecha tóxica"] = {
194868,
},
["Controlador de succión de maná"] = {
194869,
194870,
},
["Risstyn Convo 01"] = {
194876,
},
["Test Legion Spike"] = {
194877,
},
["Garras heladas"] = {
194878,
194879,
241267,
},
["Restitución"] = {
194887,
194888,
202230,
202231,
211319,
215638,
215639,
391124,
},
["Summon drogbar for drum quest"] = {
194889,
},
["Receta: Armadura de batalla"] = {
194891,
},
["Receta: Camisote de batalla"] = {
194892,
},
["Gestar muñeco"] = {
194894,
},
["Aullido inmovilizador"] = {
194896,
},
["Drum 3, summon NPC 2"] = {
194897,
},
["Receta: yelmos de las Islas Quebradas"] = {
194898,
},
["En tierra"] = {
194899,
270426,
},
["Flecha oscura"] = {
194900,
194943,
443605,
443617,
448569,
448571,
},
["Sube de nivel: aprendiz"] = {
194901,
},
["Poseer bestia vil"] = {
194903,
},
["Toca el tambor 3 invocar drogbar"] = {
194905,
},
["Aura de tambor 3"] = {
194906,
},
["Sin remordimiento"] = {
194910,
},
["Vientos cortantes"] = {
194911,
289625,
314132,
314134,
328541,
389874,
391731,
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
["Arma de runas contagiada"] = {
194918,
195758,
},
["Entereza ligada al hielo mejorada"] = {
194920,
},
["Provocar guardias"] = {
194923,
194967,
194968,
},
["Más allá de las puertas"] = {
194926,
},
["Fel Secrets: Choice - Havoc/Vengeance"] = {
194938,
},
["Fel Secrets: Havoc Spec Chosen"] = {
194939,
},
["Fel Secrets: Vengeance Spec Chosen"] = {
194940,
},
["Dominancia desencadenada"] = {
194947,
245058,
245061,
},
["Receta: Guardahombros de pellejo de guerra"] = {
194948,
},
["Lista de recetas: peletería de Altamontaña"] = {
194952,
},
["Genn - Provocar - Guardia del terror 04"] = {
194954,
},
["Genn - Provocar - Guardia del terror 01"] = {
194955,
},
["Segar almas"] = {
194956,
216698,
},
["Sube de nivel: trabajador"] = {
194957,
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
["Ruta del deber de Ashran"] = {
194961,
},
["Sube de nivel: experto"] = {
194962,
},
["Receta: Bufas de batalla"] = {
194965,
},
["Toca el tambor 2, invoca PNJ 2, lanzar"] = {
194974,
},
["Toca el tambor 2, invoca PNJ 3"] = {
194975,
},
["Receta: Jubón de pellejo de guerra (Rango 2)"] = {
194976,
},
["Martillo de Khazgoroth"] = {
194984,
194985,
},
["Vrykul caído"] = {
194988,
203038,
203058,
},
["Toca el tambor 1, invoca PNJ 2"] = {
194989,
},
["Trampa vil"] = {
194990,
194991,
214735,
214806,
235957,
235958,
235959,
235960,
235962,
235970,
254943,
},
["¡Libera el caos y da rienda suelta a los Illidari!: instruyó Allari."] = {
194996,
},
["Lista de recetas: peletería avanzada de Altamontaña"] = {
194997,
},
["Misión completada: Exorcismo"] = {
195002,
},
["Lista de recetas: peletería avanzada de Azsuna"] = {
195003,
},
["Teletransporte al segundo"] = {
195009,
},
["Chi - Teletransporte al primero"] = {
195010,
},
["Teletransporte al tercero"] = {
195012,
},
["¡Libera el caos y da rienda suelta a los Illidari!: instruyó Cyana"] = {
195019,
},
["¡Libera el caos y da rienda suelta a los Illidari!: instruyó Kayn"] = {
195020,
},
["¡Libera el caos y da rienda suelta a los Illidari!: instruyó Kor'vas"] = {
195021,
},
["¡Libera el caos y da rienda suelta a los Illidari!: instruyó Mannethrel"] = {
195022,
},
["Sello temporal"] = {
195023,
},
["La ascensión de Mayla"] = {
195026,
},
["Nube de humo ondulante"] = {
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
["Larvas excavadoras"] = {
195049,
},
["Mirada radiante"] = {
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
["Slimeweed Trigger"] = {
195053,
206943,
},
["Marcar hierba babosa"] = {
195055,
},
["Llamado de las Hojas de guerra"] = {
195057,
195151,
195154,
208338,
208464,
},
["Cosmetic - Channel - Helya Empowers Warswords"] = {
195062,
},
["Invocar a Jubeka"] = {
195065,
195066,
},
["Invocar a Shinfel"] = {
195067,
195068,
},
["Tomando el liderazgo del Anillo de la Tierra"] = {
195070,
},
["Libera a Kayn y Altruis"] = {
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
["Nurse Yang Greeting"] = {
195089,
195090,
},
["Destruir Cosechadora de almas"] = {
195091,
},
["Crear receta de peletería"] = {
195093,
},
["Tajo de coral"] = {
195094,
},
["Lista de recetas: peletería artesana de Altamontaña"] = {
195098,
},
["Scout It Out: Back to Camp"] = {
195100,
},
["Lista de recetas: peletería artesana de Azsuna"] = {
195101,
},
["Colocar alijo de armas de defensor"] = {
195102,
},
["Sombra de Xavius"] = {
195106,
208728,
209014,
},
["Sombreado de pesadilla temporal de calabozo"] = {
195110,
},
["Visión del martillo"] = {
195111,
},
["Visión de esperanza"] = {
195117,
},
["Force General Trigger to Kayn"] = {
195124,
},
["Reparando núcleo"] = {
195130,
},
["Marca Aldrachi"] = {
195131,
},
["Llamar espíritus de la Tierra"] = {
195132,
195134,
},
["La invasión de Niskara: abandonar misión"] = {
195133,
},
["Conversación ebisiana"] = {
195135,
},
["Invocar nube roja"] = {
195136,
},
["Llamada de los Rocabruna"] = {
195144,
195145,
},
["Llamada de los Cuerno del Cielo"] = {
195146,
195148,
},
["Llama a los Crin de Río"] = {
195149,
195150,
},
["Stop the Bombardment: Illidari Foothold Demon Ward Area Trigger"] = {
195152,
},
["Detén el bombardeo: Misil defensivo del Resguardo demoniaco 01"] = {
195153,
},
["Cosmetic - Skin Hippogryph"] = {
195156,
},
["Empujar objeto - Pellejo de Aullahielo"] = {
195157,
},
["Empujar objeto - Pellejo de Occu'thar"] = {
195158,
},
["Empujar objeto - Pellejo de Horridonte"] = {
195159,
},
["Empujar objeto - Pellejo de Fenryr"] = {
195160,
},
["Empujar objeto - Escama de Drakol'nir"] = {
195161,
},
["Empujar objeto - Escama de Rencor abisal"] = {
195162,
},
["Empujar objeto - Escama de Sartharion"] = {
195163,
},
["Empujar objeto - Escama de Garalon"] = {
195164,
},
["Empujar objeto - Escama de Serpentrix"] = {
195165,
},
["Empujar objeto - Escama de hipogrifo enorme"] = {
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
["Tridente de Sashj'tar"] = {
195179,
195186,
},
["Rasgamédulas"] = {
195182,
290541,
290558,
316746,
},
["Hablar con náufrago capturado"] = {
195183,
},
["Contramedida"] = {
195189,
1298988,
},
["Borbotón de agua"] = {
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
["Parche de ojo"] = {
195219,
},
["Opción de inicio de misión 1"] = {
195221,
},
["Colatifón"] = {
195222,
207835,
213430,
},
["Opción de inicio de misión 2"] = {
195223,
},
["Opción de inicio de misión 3"] = {
195224,
},
["Stop the Bombardment: Legion Devastator Missile Visual"] = {
195226,
},
["Congelar salón"] = {
195227,
198229,
},
["Invocar archimago 3"] = {
195228,
},
["Fingir muerte permanente (quemado, aturdido, imposible de rastrear e interactuar, inmune)"] = {
195230,
},
["Helya aparece"] = {
195231,
},
["Almas consumidas"] = {
195233,
},
["Escala de modificación -90%"] = {
195239,
},
["Branquias afiladas"] = {
195240,
},
["Receta: Aro ígneo"] = {
195241,
},
["Almas reunidas"] = {
195242,
},
["Pies activos"] = {
195244,
199401,
199407,
},
["Interactuar con vitela de demonio, invocar PNJ, kill credit"] = {
195246,
},
["Burbuja de encarcelamiento"] = {
195253,
},
["Guadaña espiral"] = {
195254,
196517,
},
["Larry prueba la polimorfia de joya azul"] = {
195257,
},
["Cuchillo de desuello de mamá"] = {
195258,
195260,
},
["Invocaciones de la archimaga Modera"] = {
195264,
},
["Arte de la muerte"] = {
195266,
},
["Poder de las mil grullas"] = {
195269,
},
["Entra al remolino"] = {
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
["Una buena racha"] = {
195283,
1224108,
1224110,
},
["Invocar a Kor'vas Espinosangriento"] = {
195286,
},
["Invocar a Kayn Furia del Sol"] = {
195287,
222951,
},
["Puños del viento"] = {
195291,
},
["La caricia de la muerte"] = {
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
["Entrar al Gran remolino"] = {
195296,
},
["Enfoque espiritual"] = {
195298,
280197,
},
["Transferencia de poder"] = {
195300,
195321,
395342,
},
["Proyección arcana"] = {
195301,
225212,
303674,
1303983,
},
["Agua turbulenta"] = {
195309,
},
["Salto de Erasmus"] = {
195310,
},
["Interactuar con Pluma durmiente, kill credit"] = {
195313,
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
["Interactuar con Escoba durmiente, kill credit"] = {
195319,
},
["Déjalo ir"] = {
195322,
212378,
212416,
},
["Purga marchita"] = {
195325,
197242,
},
["Lista de recetas: Peletería vil"] = {
195326,
},
["Defensor de los débiles"] = {
195329,
195330,
},
["Forjado por demonios"] = {
195333,
},
["Interactuar con Farol durmiente, Kill Credit"] = {
195337,
},
["Finalizar misión de druida, Kill Credit"] = {
195339,
},
["Llamada de artefacto"] = {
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
["La tormenta se enfurece"] = {
195352,
},
["Escudo de Alodi"] = {
195354,
},
["Vamos, vamos, vamos"] = {
195355,
229882,
},
["Formación de la Orden de los magos"] = {
195356,
},
["Cancelar GoGoGo"] = {
195358,
},
["Juramento del clarividente"] = {
195359,
381785,
381786,
},
["Plano de vuelo"] = {
195361,
},
["Energía de la Fuente de la Noche"] = {
195362,
214571,
214572,
214577,
},
["Cancelar plano de vuelo"] = {
195364,
},
["Cabrilla fétida"] = {
195368,
},
["Aventurero hojacardo"] = {
195369,
},
["Gatito sable resucitado"] = {
195370,
},
["Dejar el sátiro en Llamarada vil, kill credit"] = {
195371,
},
["Dejar el sátiro en el templo, kill credit"] = {
195373,
},
["Escena de vuelo de demonio"] = {
195374,
},
["Periodic Bubble"] = {
195375,
},
["Habla con los espíritus del agua"] = {
195376,
},
["Vinculador de luz ley"] = {
195379,
},
["Murky amistoso con los múrloc"] = {
195382,
},
["Vinculador de luz ley - Rojo"] = {
195384,
},
["Vinculador de luz ley - Naranja"] = {
195385,
},
["Favor del torneo"] = {
195386,
},
["Golpes suavizados"] = {
195389,
},
["Engendrar demonios"] = {
195390,
},
["Ajustador"] = {
195391,
214626,
},
["Crear conversación TH"] = {
195398,
195404,
195406,
195408,
195411,
195413,
195415,
195426,
195436,
195443,
197276,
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
214874,
218937,
218939,
228475,
228680,
228681,
251848,
251850,
251886,
251887,
309810,
},
["Ráfaga de vendaval"] = {
195399,
195403,
356335,
},
["Retirada de las sombras"] = {
195402,
196625,
},
["Abalorio JCJ de mercenario"] = {
195405,
},
["Regodearse en el torneo"] = {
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
["Negación del servicio"] = {
195431,
195437,
},
["Prisión rúnica"] = {
195442,
195464,
},
["Hoja de la noche"] = {
195452,
203867,
222018,
224991,
},
["Efectos de la vara Syxsehnz"] = {
195461,
},
["Cardohojas ladrones crédito de inicio"] = {
195468,
},
["Desplegar cofre atrapado"] = {
195470,
},
["Baba abrasiva"] = {
195473,
},
["Runa rota"] = {
195474,
195493,
198962,
228391,
277486,
},
["Soy un arpón"] = {
195476,
},
["Dejar vehículo murky"] = {
195477,
231127,
},
["Condición de Dejar vehículo murky"] = {
195478,
231161,
},
["Energía y vigor"] = {
195483,
195488,
195497,
},
["Un cofre no tan inocente"] = {
195484,
},
["Trampa del cofre del tesoro desactivada"] = {
195492,
},
["Invocar Arañas"] = {
195494,
197408,
},
["Broche de plata gilneano"] = {
195498,
},
["Especialidad Pantoque"] = {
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
["Hacha superfilosa"] = {
195506,
195508,
},
["Heridas corruptas"] = {
195507,
205631,
},
["Disfraz de Cardohoja"] = {
195509,
},
["¡EYECTAR!"] = {
195510,
},
["The Invasion Begins: Throw Glaives"] = {
195514,
},
["Rasgadura oscura"] = {
195520,
},
["Montar caballito de mar Sashj'tar"] = {
195527,
},
["Tormenta huracanada"] = {
195531,
195538,
},
["El sol helado"] = {
195532,
195533,
195536,
},
["Invocar murciélago vil vampírico"] = {
195537,
},
["Corte salvaje"] = {
195540,
},
["Tótem pesadilla miniatura"] = {
195545,
},
["Remover regeneración pasiva de salud (70%)"] = {
195548,
},
["Teletransporte a hielo"] = {
195549,
},
["Desaparecer Consejo"] = {
195550,
196044,
},
["Reaparecer Consejo"] = {
195551,
196045,
},
["Nobundo está en movimiento"] = {
195552,
},
["Marcar Consejo"] = {
195553,
196042,
199318,
},
["Invoca un portal de mago"] = {
195555,
},
["Un miedo débil"] = {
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
263954,
},
["Martillo de justicia suprema"] = {
195558,
195583,
},
["Renovación interna"] = {
195559,
195606,
},
["Nube de fuego"] = {
195560,
195566,
},
["Picoteo enceguecedor"] = {
195561,
233400,
258822,
291399,
394746,
},
["PB & J"] = {
195562,
},
["Desterrado"] = {
195564,
},
["Portal colapsando"] = {
195570,
195572,
},
["Machaque ahogante"] = {
195575,
},
["Torbellino de niebla"] = {
195576,
195577,
},
["Lanza fantasmal"] = {
195579,
},
["Lanza de los malditos"] = {
195580,
},
["Mordedura infernal"] = {
195581,
198603,
},
["Embestida fantasmal"] = {
195582,
},
["Barril incandescente"] = {
195586,
195598,
195603,
},
["Traslación ardiente"] = {
195590,
195631,
195632,
195669,
},
["Bola de agua"] = {
195595,
1297596,
},
["Rápido como el viento"] = {
195599,
195605,
},
["Carámbano negro"] = {
195600,
195609,
195611,
},
["Gota de sangre"] = {
195601,
209439,
209440,
209446,
277982,
278059,
},
["Abrir portal de la Legión"] = {
195604,
},
["Empujar - Medallón de mercenario"] = {
195607,
},
["Kill Credit: \"Malas intenciones\", rumor de misión de Cantapluma"] = {
195612,
},
["Item - Pocket Portal Imp Summon"] = {
195613,
},
["Crear cajón de armaduras de malla"] = {
195614,
},
["Suelo resbaladizo"] = {
195615,
},
["Montura mercenaria"] = {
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
["Camino de Huln - Marca inicial"] = {
195623,
},
["Cancelación de Viaje espiritual"] = {
195624,
},
["Pocket Nightmare Portal Periodic"] = {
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
["Tesoro engañoso"] = {
195633,
},
["Fuegos artificiales para trampa de tesoro"] = {
195634,
},
["Historia de una ida y una vuelta"] = {
195639,
},
["Cofre del tesoro desarmado"] = {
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
["Evento de El Guantelete: Conversación de advertencia TH del evento de El Guantelete"] = {
195644,
},
["Cancelar aura de Nobundo"] = {
195648,
},
["Tesoro interminable"] = {
195649,
},
["Vientos cruzados"] = {
195650,
195651,
195653,
196061,
196062,
388369,
388398,
388401,
388407,
388410,
388988,
},
["Siguiente cofre del tesoro"] = {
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
["Recuerdo de convergencia"] = {
195655,
},
["Fin del tesoro"] = {
195663,
},
["Activador del portal"] = {
195670,
},
["Tambores altos"] = {
195672,
206155,
206159,
},
["Cuernos afilados"] = {
195673,
},
["Blazesight Occulus Summon Cosmetics"] = {
195678,
},
["Gusanos de sangre"] = {
195679,
197531,
198494,
282157,
},
["Último cofre del tesoro"] = {
195680,
},
["Tambores medios"] = {
195681,
206156,
},
["Tambores bajos"] = {
195685,
},
["Tambores más bajos"] = {
195686,
},
["Aura de tambor más bajo"] = {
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
["Implementar Tesoro interminable"] = {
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
["¡Arriba!"] = {
195699,
283327,
301912,
369954,
370397,
},
["Invocar Manifestación de Furia"] = {
195700,
},
["Localizar alimaña"] = {
195702,
},
["Alimaña encontrada"] = {
195704,
},
["Visión del Aspecto Verde"] = {
195708,
},
["Medallón honorable"] = {
195710,
},
["Invocar a Lohfal Pellejo de Río"] = {
195711,
},
["Kill Credit: Level Up Expert"] = {
195713,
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
["Item - Pocket Portal Imp Instakill"] = {
195733,
},
["El elegido de Sargeras"] = {
195734,
195735,
197436,
},
["Cosmético de Nube roja"] = {
195736,
},
["Niebla volumétrica de sombras"] = {
195741,
},
["Rayo rosado"] = {
195743,
},
["Barrera antiaérea"] = {
195744,
},
["Rivermane War Harness Visual"] = {
195746,
},
["Invocar a Halewa Brisela"] = {
195749,
},
["Invocar muñeca desgastada"] = {
195753,
},
["Invocar a Garuu Colapétrea"] = {
195754,
},
["Atadura eterna"] = {
195755,
216370,
},
["Examinando el cuerpo"] = {
195759,
},
["Discos titánicos"] = {
195762,
195763,
},
["Estallido purificador"] = {
195764,
195770,
218842,
353312,
1253638,
},
["Activar orbe guardián"] = {
195765,
},
["Conversación Wrathion"] = {
195766,
},
["Titan Orb Cosmetics"] = {
195768,
},
["Disminución de poder de Vorágine"] = {
195769,
},
["Lazos viles"] = {
195772,
195773,
226351,
},
["Presencia de Plumalunar"] = {
195775,
},
["Fiebre Plumalunar"] = {
195776,
},
["Invocar estatua de plumalunar"] = {
195782,
},
["Lágrimas solitarias"] = {
195784,
195786,
195787,
},
["Marcar a Jubeka"] = {
195785,
199213,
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
["Aura visual de tambor 1"] = {
195792,
},
["Aura visual de tambor 2"] = {
195796,
},
["Aura visual de tambor 3"] = {
195797,
},
["Unos vientos susurrantes le hablan al jugador"] = {
195798,
},
["Matriz de defensa forjada con luz"] = {
195799,
195807,
195811,
195824,
},
["Pluma de lechúcico"] = {
195802,
},
["Invocar a Torgrul"] = {
195803,
},
["Muda de lechúcico lunar"] = {
195805,
},
["Bendición del oteador"] = {
195806,
},
["Ganzúa con joyas"] = {
195809,
195881,
},
["Sintiéndose como lechúcico lunar"] = {
195810,
},
["Cristal corpus"] = {
195814,
},
["Bienvenido a la fiebre"] = {
195816,
},
["Marcar a Zinnin"] = {
195817,
196041,
199209,
},
["Seat of Command: Jace's Demon Ward Area Trigger"] = {
195821,
},
["Centinela templeluz"] = {
195822,
},
["Kill Credit: \"Final de la línea\", rumor de misión de Cantapluma"] = {
195825,
},
["Destrozar cuarentena"] = {
195826,
},
["Activador de área Illidari"] = {
195834,
},
["Avance de la fiebre Plumalunar"] = {
195837,
},
["Sin uso - Avance de la fiebre Plumalunar"] = {
195839,
},
["Sin uso - Presencia de Plumalunar"] = {
195841,
},
["Marca de introducción de núcleo"] = {
195844,
},
["Riendas del portal"] = {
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
["Ópalo de reina magistral"] = {
195851,
},
["Ojo de profecía mortal"] = {
195852,
},
["Albaluz rápida"] = {
195853,
},
["Zafiro versátil de La Vorágine"] = {
195854,
},
["Rubí sombrío magistral"] = {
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
["Amuleto de Sylvan de la Vorágine"] = {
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
["Gorjal de piedra furia rabiosa"] = {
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
["Ojo del sable de Intelecto"] = {
195880,
},
["Piedra castañeta"] = {
195883,
},
["Niebla mística"] = {
195886,
196026,
1237990,
1238023,
1238029,
1284993,
},
["Aura de guardián de la transición de Thalyssra"] = {
195888,
228954,
},
["Mapa de la misión"] = {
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
["Acometida espectrales"] = {
195986,
195996,
197852,
197853,
},
["7.0 Stalker's Mark Special Loot Bomb- JPCH"] = {
195990,
},
["Amigo de bolsillo"] = {
195991,
},
["Amigo en el bolsillo"] = {
195994,
},
["Pícaro verdadero"] = {
196000,
196001,
},
["Demon Hunter: Initial Spell"] = {
196002,
},
["La invasión de Niskara: Ver phaseableMO de Martillo Vil"] = {
196003,
},
["Machaque con roca en llamas"] = {
196011,
},
["Roca en llamas 00"] = {
196012,
196014,
196016,
196018,
},
["Roca en llamas 01"] = {
196013,
196015,
196017,
196019,
},
["Sujetar Felo'melorn"] = {
196020,
196021,
196022,
},
["Felo'melorn"] = {
196023,
},
["_JKL Hover Test"] = {
196032,
},
["Retroalimentación"] = {
196035,
198412,
303168,
303644,
351339,
360466,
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
["_JKL Caperuza de velocidad baja"] = {
196036,
},
["_JKL Caperuza de velocidad alta"] = {
196037,
},
["_JKL Alta velocidad"] = {
196038,
},
["Marcar a Shinfel"] = {
196040,
},
["Elixir de cantapluma"] = {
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
["FOF Reflejo exacto"] = {
196050,
},
["FOF Muñeco visual"] = {
196051,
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
["Huln Flashback: Longer Blackout"] = {
196056,
},
["Mordisco desgarrador"] = {
196064,
277075,
322965,
},
["Receta: camisote de batalla (Rango 2)"] = {
196065,
},
["Enviar evento"] = {
196066,
196399,
196825,
196826,
196886,
196887,
197120,
197337,
197338,
197339,
197340,
199316,
199326,
199605,
199632,
199757,
200096,
201320,
202280,
202492,
202962,
204124,
204129,
204130,
204131,
204191,
204193,
204194,
204200,
204202,
204203,
204322,
204323,
204325,
204326,
204815,
205130,
207467,
207568,
207570,
207950,
208312,
208315,
208316,
208317,
208324,
208491,
208496,
208982,
209101,
209815,
209975,
210200,
210527,
210530,
212651,
214745,
214943,
215091,
215574,
215577,
215579,
221386,
222304,
222429,
222435,
223328,
223452,
224020,
224021,
224058,
224160,
224262,
224361,
225475,
225490,
228349,
228544,
228580,
229505,
229715,
229719,
232764,
232824,
232914,
233148,
233425,
234407,
234590,
234593,
234595,
234832,
260236,
260238,
260239,
260298,
260299,
260346,
260424,
260499,
260500,
260501,
260502,
260743,
260744,
260745,
260746,
260747,
260748,
261650,
262452,
262453,
269196,
269385,
270300,
270301,
272335,
280804,
281671,
286307,
291780,
292497,
307045,
307522,
307921,
314781,
315816,
317028,
317036,
319561,
328598,
340610,
344062,
349639,
},
["Recolectando riscoespinas"] = {
196069,
},
["Acechador vil"] = {
196075,
196077,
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
},
["Utilización de Amigo de bolsillo"] = {
196089,
},
["Nota de Kel'danath 01-02"] = {
196091,
},
["Nota de Kel'danath 03"] = {
196092,
},
["Teletransporte a la Gruta Rocabruna"] = {
196094,
196095,
},
["Sosteniendo la caldera drogbariana"] = {
196096,
},
["Retuércete en agonía"] = {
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
["Zarpas dentadas"] = {
196111,
200409,
273624,
286673,
286674,
334971,
},
["Kill Credit por completar la gesta"] = {
196116,
},
["Inspeccionando diario"] = {
196117,
},
["Flagelo cercenante"] = {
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
["Rociar arena"] = {
196127,
196129,
},
["Azote de Gran Magullador"] = {
196130,
},
["Pila de tambores del trueno"] = {
196131,
},
["Thunder Drum Circle Credit"] = {
196132,
},
["Marea frenética"] = {
196133,
196135,
473051,
473052,
},
["Asalto a la Fundición"] = {
196134,
},
["Moldeado de runas inestable"] = {
196136,
},
["Destructor de Roca Negra"] = {
196138,
},
["Arenas cegadoras"] = {
196154,
272462,
272464,
},
["Reconocimiento de la Crematoria"] = {
196163,
196168,
196193,
196212,
196323,
196324,
},
["Purificar alma"] = {
196166,
323436,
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
["Nota de Kel'danath 08"] = {
196174,
},
["Armazón protector"] = {
196175,
},
["Invocar guardián - Taldranis"] = {
196176,
},
["Mantener invocación de guardián - Taldranis"] = {
196177,
},
["Testing the Metal - Kill Credit"] = {
196182,
},
["Metralla de protección"] = {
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
["Hechizo de defensa Nota de Kel'danath"] = {
196185,
},
["Garras sangrientas"] = {
196189,
200515,
200814,
200815,
214995,
239543,
239545,
},
["Destierro falso"] = {
196192,
},
["Resuello estruendoso"] = {
196198,
},
["Garras apaleadoras"] = {
196201,
196203,
},
["Rompiendo el espacio y tiempo"] = {
196204,
},
["Reinvocar al Consejo"] = {
196205,
},
["Maestro del desastre"] = {
196211,
},
["Inestabilidad caótica"] = {
196217,
},
["Conversation: Rivermane Refugees 001"] = {
196219,
},
["Hoja de arrebato"] = {
196220,
196221,
},
["Sembrar las semillas"] = {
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
["Hurtaalmas"] = {
196234,
196236,
},
["Trono de comando"] = {
196235,
196288,
196404,
},
["Cura de la Naturaleza mejorada"] = {
196240,
},
["Conversation: Bloodtotem Civilians 001"] = {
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
["Invocar a Maestra de la miseria"] = {
196251,
202726,
},
["Invocar guardia lúgubre"] = {
196252,
202728,
},
["Limpiar alma "] = {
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
["Enviar evento: Objetivo completado"] = {
196264,
199498,
200135,
200263,
218870,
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
["Acechadores nefastos mejorados"] = {
196272,
196275,
},
["Mano de fatalidad"] = {
196283,
},
["Escala de modificación 85-100%"] = {
196285,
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
["Tormenta agitada"] = {
196296,
196298,
196299,
278719,
279513,
279515,
},
["Descarga demoníaca"] = {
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
["Lucha eterna"] = {
196304,
196305,
},
["Garras lacerantes"] = {
196313,
203578,
},
["Invocar al Coleccionista"] = {
196315,
196405,
},
["Cosechar cultivos"] = {
196317,
},
["Choque en picada"] = {
196319,
},
["Explosión del fénix"] = {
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
["Delicadeza de Huracán Azur"] = {
196328,
},
["Invocar al Asesino"] = {
196329,
196407,
},
["Invocar al basilisco muerto del Asesino"] = {
196330,
},
["Visitas de Magni"] = {
196333,
},
["[PH] Misil de maná"] = {
196334,
196336,
},
["Rugido del draco"] = {
196335,
},
["Invocar al tipo de la vela"] = {
196337,
},
["Jarabe de caminante del mar"] = {
196338,
196344,
206905,
},
["Salir de teletransporte"] = {
196340,
290763,
292712,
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
["Vincular hechizos"] = {
196347,
},
["Una visita especial"] = {
196350,
},
["Visitas de Eitrigg"] = {
196351,
},
["Confía en la Luz"] = {
196355,
196356,
},
["Di tus plegarias"] = {
196358,
391186,
},
["[PH] Nova Arcana"] = {
196359,
},
["Depuración purificadora"] = {
196365,
196369,
},
["Invocar al tipo minero"] = {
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
["Mejora de artefacto de Santuario PE"] = {
196374,
},
["Pelambre de petrapiel afeitada"] = {
196375,
},
["Rasgadura dolorosa"] = {
196376,
},
["Cuero de petrapiel curtido"] = {
196379,
},
["Cuerda de arrastre de basilisco"] = {
196380,
},
["Contragolpe arcano"] = {
196381,
211773,
},
["Forro de cuero de petrapiel"] = {
196382,
},
["Empeine de cuero de petrapiel"] = {
196383,
},
["Exterior de bota de petrapiel"] = {
196384,
},
["Tiras de cuero de petrapiel"] = {
196385,
208615,
},
["Marcar jugador"] = {
196386,
196389,
220707,
223936,
234666,
235024,
235203,
235577,
241599,
247496,
250017,
317232,
},
["Pellejo vil afeitado"] = {
196387,
},
["Cuero curtido vil"] = {
196388,
},
["Polvo de basilisco"] = {
196390,
},
["Permanent Feign Death (NO Stun, Untrackable, Immune)"] = {
196391,
208348,
245302,
246970,
248748,
311106,
321120,
407682,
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
["Gualdrapa de cuero de petrapiel"] = {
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
["Disco de roca"] = {
196402,
197483,
},
["Milagro divino"] = {
196409,
226277,
},
["Luz en la oscuridad"] = {
196415,
471668,
1271817,
1271896,
1271934,
},
["Serenidad ahora"] = {
196416,
},
["Eliminar rastreo"] = {
196417,
},
["Reverencia"] = {
196418,
219874,
433684,
},
["Concéntrate en la Luz"] = {
196419,
210979,
210980,
},
["Caminando por el sol"] = {
196420,
},
["Sacrificio eterno"] = {
196423,
},
["Batalla de la Meseta Veloneve"] = {
196424,
},
["Base de bota de Petrapiel"] = {
196425,
},
["Candle Dude After Credit"] = {
196426,
},
["Botas de Petrapiel robustas"] = {
196427,
},
["Máscara de pellejo de guerra tosca"] = {
196428,
},
["Palabras de sanación"] = {
196430,
},
["Eliminar libros"] = {
196431,
196433,
196435,
196436,
},
["Guía sagrada"] = {
196434,
},
["Guardianes de la Luz"] = {
196437,
196463,
},
["Furia de las llamas"] = {
196438,
},
["Cama de cuero de petrapiel"] = {
196442,
},
["Receta: Cama para mascotas"] = {
196443,
},
["Receta: Correa para mascotas"] = {
196445,
},
["Garrafilada"] = {
196446,
341495,
},
["Canalizar Fuego demoníaco"] = {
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
["Fuego - Introducción de jefe"] = {
196455,
},
["Brazales pellejo vil"] = {
196456,
},
["Puño de cuero vil"] = {
196457,
},
["Presteza del viento"] = {
196458,
},
["Globo de asedio"] = {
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
["Conversation: Torok Frag Taunt"] = {
196464,
},
["Conversation: Torok Kill Quest Taunt"] = {
196466,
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
["Vasija vidrio violeta"] = {
196470,
},
["Talismán de piedra ley inerte"] = {
196471,
},
["Vial vino silencioso"] = {
196472,
},
["Tapiz Altonato pre-guerra"] = {
196473,
},
["Abridor de cartas del noble"] = {
196474,
},
["Tambor de iniciación"] = {
196475,
},
["Gancho de pesca de hueso de alce"] = {
196476,
},
["Piropiedra alisada a mano"] = {
196477,
},
["Rodillo de gemas drogbar"] = {
196478,
},
["Arco de madera de piedra"] = {
196479,
},
["Taza del diablillo"] = {
196480,
},
["Crónica del despellejado"] = {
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
["Peletería de fuerza"] = {
196485,
},
["Renovar purificado"] = {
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
["Canalizar magia - Experiencia de artefacto pequeña"] = {
196493,
},
["Perforar burbuja de Sashj'tar"] = {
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
["Canalizar magia - Experiencia de artefacto mediana"] = {
196499,
},
["Canalizar magia - Experiencia de artefacto grande"] = {
196500,
},
["Comunión con la tierra"] = {
196505,
},
["Obliga al jugador a hacer comunión con la tierra"] = {
196507,
},
["Frenesí de garras"] = {
196512,
213735,
213736,
},
["Vinculación mágica"] = {
196515,
},
["Fuego - Jefe derrotado"] = {
196520,
},
["Invocar enfoque de Luz estelar"] = {
196521,
},
["Demon Detainment: Quest Complete"] = {
196523,
},
["Baliza de luz estelar"] = {
196525,
196531,
196535,
196554,
196572,
},
["Visual de enfoque de Luz estelar"] = {
196527,
},
["Trampa de la celadora"] = {
196533,
196544,
196579,
196580,
196584,
196585,
226093,
227215,
227216,
228624,
},
["Salva a los caídos"] = {
196537,
196539,
196547,
196548,
196551,
},
["Aprecio de los Sargerai"] = {
196540,
},
["Fe en uno"] = {
196542,
},
["Conflagración de caos"] = {
196546,
219195,
387108,
},
["Consumo marchitante"] = {
196549,
215884,
},
["Sanando..."] = {
196556,
},
["Invocar Tierra enfurecida"] = {
196557,
},
["Alivio rápido"] = {
196559,
},
["Sonido de gusano"] = {
196560,
196564,
},
["Fuego - Batalla contra el jefe"] = {
196561,
},
["Magia volátil"] = {
196562,
196570,
196764,
215857,
215859,
444966,
444967,
},
["Aparición abismal"] = {
196565,
196568,
},
["Fuego - Grito del jefe"] = {
196571,
},
["Receta: Gualdrapa de petrapiel"] = {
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
["Estallido de alma"] = {
196587,
239409,
257395,
270160,
270161,
307023,
},
["Summon Miniboss A"] = {
196588,
196619,
},
["Summon Miniboss B"] = {
196589,
196620,
},
["Summon Miniboss C"] = {
196590,
196646,
},
["Tiempo escurridizo"] = {
196592,
},
["Sanación generosa"] = {
196596,
},
["Fe renovada"] = {
196601,
341997,
458650,
},
["Auxiliar divino"] = {
196602,
},
["Prepotencia"] = {
196605,
216125,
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
["Liberado del mal"] = {
196611,
},
["Conversación: aceptar misión de Kor'vas"] = {
196626,
},
["Ansiedades de aventura - Kill Credit"] = {
196628,
},
["Nota de Kel'danath 06"] = {
196631,
},
["Nota de Kel'danath 05"] = {
196636,
},
["Carnerooooooo"] = {
196637,
196638,
},
["Lágrima sombría"] = {
196639,
219107,
},
["Invocar Tierra pacificada"] = {
196640,
},
["Carnero de batalla"] = {
196641,
},
["Kodo de batalla"] = {
196642,
},
["Machaaaaque"] = {
196647,
},
["Tiene la maldición de la estrella"] = {
196649,
196663,
},
["Un nuevo camino: Opción - Kayn/Altruis"] = {
196650,
},
["Tromba de las sombras"] = {
196659,
231443,
231444,
231445,
231447,
232675,
232739,
232740,
232741,
232742,
234452,
254261,
254262,
269056,
272388,
273359,
394237,
395758,
395761,
397672,
397673,
397674,
397675,
397676,
397677,
429631,
429651,
440202,
1213791,
1213792,
1213795,
1213804,
1316577,
1316578,
1316702,
1316703,
},
["Un nuevo camino: elegir a Kayn"] = {
196661,
},
["Un nuevo camino: elegir a Altruis"] = {
196662,
},
["Resonancia mágica"] = {
196665,
},
["Resonancia de escarcha"] = {
196666,
},
["Materia del universo"] = {
196667,
},
["Activar cosa del universo"] = {
196668,
},
["Eliminando corrupción"] = {
196669,
},
["Desplumar"] = {
196672,
220599,
370150,
388594,
},
["Garras de cuchilla"] = {
196673,
196682,
256261,
},
["Viajero de las planicies"] = {
196674,
196675,
},
["Kill Credit: Hunting Skill"] = {
196678,
196679,
196680,
212840,
},
["Espíritu de Eche'ro"] = {
196681,
},
["Invoca a los naaru"] = {
196684,
196685,
196687,
},
["Enviar marca de victoria"] = {
196689,
},
["Enviar marca de derrota"] = {
196690,
},
["Subir de nivel a chamán elegible - Tierra"] = {
196692,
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
["Lanzar 50 puntos"] = {
196712,
},
["Antorcha de 50 puntos (Atrapar)"] = {
196713,
},
["¡Embate con barril!"] = {
196720,
},
["Destilación ligera"] = {
196721,
325093,
},
["Sacrificando alma del místico"] = {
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
["Sacrificando a Sevis Llama Brillante"] = {
196731,
},
["Sevis Sacrifícame"] = {
196735,
},
["Combo Apagón"] = {
196736,
228563,
},
["Alta tolerancia"] = {
196737,
},
["Combo"] = {
196740,
196741,
392443,
392444,
392446,
392447,
392483,
395026,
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
["Invocar al Bradley"] = {
196754,
},
["Crear cometa Cuerno del Cielo"] = {
196757,
},
["Cometa Cuerno del Cielo descuidada"] = {
196759,
},
["Portal de diablillo"] = {
196760,
},
["Kill Credit: Level Up Apprentice"] = {
196761,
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
["Cometa Cuerno del Cielo de plumas de roc"] = {
196768,
},
["Generador de diablillos"] = {
196777,
},
["Anillo de hueso de águila esculpido"] = {
196784,
},
["Manos de relámpago"] = {
196786,
220062,
},
["Vínculo abisal"] = {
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
207810,
207811,
207812,
1262320,
},
["Cambio pétreo"] = {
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
["Llevar barricada drogbar"] = {
196803,
},
["Desolación arcana"] = {
196807,
217986,
217995,
218000,
},
["Machaque de Mo'arg"] = {
196808,
},
["Erupción de luz"] = {
196812,
220285,
},
["Luz bendita"] = {
196813,
},
["Aliento mortal"] = {
196814,
331098,
346244,
346247,
},
["Desplegar barricada drogbar"] = {
196815,
},
["Luz pacífica"] = {
196816,
},
["Validar juguete de carpa acuática"] = {
196820,
},
["Prisiones abiertas"] = {
196821,
196992,
196993,
197009,
197010,
},
["Cazador de corazón: ocultar trampa"] = {
196823,
},
["Barril inestable"] = {
196827,
},
["Guja espiral"] = {
196829,
196830,
},
["Sled Vehicle Visual"] = {
196831,
},
["Barrel Vehicle Visual"] = {
196832,
},
["Cámara de almas"] = {
196833,
},
["Carp Toy Timeout Despawn"] = {
196837,
},
["Lanzar cámara de almas"] = {
196841,
},
["Lanzar barricada drogbar"] = {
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
["Esplendor del vetecuerno"] = {
196847,
},
["Barril flotante"] = {
196848,
},
["Marchitos empalados"] = {
196849,
},
["Reproducir escena de invocación de Ysera"] = {
196850,
},
["Alambre de hierro"] = {
196861,
256148,
},
["Vínculos de batalla - Kill Credit"] = {
196863,
},
["Maestro envenenador"] = {
196864,
378436,
},
["Marcar Oakin Toro Férreo"] = {
196865,
},
["Crédito de inicio de provisiones saqueadas"] = {
196872,
},
["Cosmetic - Druid Morph Impact (5x)"] = {
196873,
},
["Concentración sagrada"] = {
196874,
221660,
221661,
},
["Conversation: Torok Stonedark Crystal Taunt"] = {
196878,
},
["Plegarias solemnes"] = {
196879,
},
["Invocar desguazador"] = {
196880,
},
["Embestida salvaje"] = {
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
["No les den cuartel"] = {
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
["Mar inquieto"] = {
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
["Artefactos de cazador - Aura de Dalaran"] = {
196909,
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
},
["Locura o genialidad"] = {
196920,
},
["Doble tenebroso"] = {
196922,
},
["Mártir ferviente"] = {
196923,
223316,
225833,
},
["Poder del cruzado"] = {
196926,
},
["Grupo de abordaje"] = {
196927,
209752,
209754,
},
["Atiborralmas"] = {
196930,
212746,
213003,
214909,
},
["Lo que cueste"] = {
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
["Altamente explosivo"] = {
196933,
246111,
455559,
455560,
455562,
455565,
455567,
455568,
469386,
470033,
},
["Desenfunde rápido"] = {
196938,
459794,
1279347,
},
["Destino sombrío"] = {
196943,
327393,
327396,
327397,
367932,
},
["Señor de las Sombras"] = {
196945,
},
["Vuelo sombrío"] = {
196948,
196949,
},
["Varita de Khadgar"] = {
196952,
197024,
},
["Cortina ardiente"] = {
196956,
196967,
},
["DK de escarcha - Entrada"] = {
196966,
},
["[DNT] Feeding Time"] = {
196968,
},
["Introducción de Suramar - Precargar fase personal"] = {
196972,
},
["Disparo de alimañas"] = {
196974,
},
["Conversation - Disgraced Runecarver"] = {
196975,
},
["Maestro de las Sombras"] = {
196976,
196980,
},
["Lanzamiento arcano dirigido"] = {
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
["DK de escarcha - Trono 1"] = {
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
["DK de escarcha - Completado 1"] = {
197001,
197079,
},
["Aura sombría verde"] = {
197005,
},
["Entrar balista de Sashj'tar"] = {
197006,
},
["Intención de matar"] = {
197007,
381630,
},
["¡Dispara los láseres!"] = {
197008,
197043,
},
["Visual de área y activador de área de agua viviente"] = {
197011,
},
["Mordedura roba vida"] = {
197013,
256475,
262589,
265725,
265735,
314451,
},
["Aura de invocación de tiburón"] = {
197015,
},
["Jeremy's Roots"] = {
197018,
},
["Pequeño apestoso"] = {
197019,
197028,
},
["Mecazancudos"] = {
197021,
},
["Ir al grano"] = {
197023,
},
["Eco arcano débil"] = {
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
["Experto en naturaleza"] = {
197038,
},
["Dispara los láseres"] = {
197041,
},
["Cargar puerta"] = {
197048,
},
["Ocultar a Tyrosus"] = {
197057,
197058,
},
["Cortezapiedra"] = {
197061,
},
["DK de escarcha - Completado 2"] = {
197063,
},
["DK de escarcha - Completado 3"] = {
197065,
},
["Carga de Adalid"] = {
197066,
197508,
},
["Crédito de recolectar espíritus"] = {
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
["Descifrar eco"] = {
197071,
},
["Tentáculo de sangre periódico"] = {
197072,
},
["Iniciar conversación dividida"] = {
197075,
},
["Brecha pétrea"] = {
197081,
197082,
},
["Festín del alma"] = {
197083,
205310,
205311,
},
["Detente"] = {
197087,
},
["Eco arcano intermitente"] = {
197089,
},
["Eco arcano palpitante"] = {
197090,
},
["Neurotoxina"] = {
197091,
206328,
273563,
280032,
},
["Crédito de espada"] = {
197092,
},
["Recompensa de victoria de Mar inquieto (Santuario 01)"] = {
197093,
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
["Cosmetic - Magic Channel Omni (State)"] = {
197100,
},
["Polimorfia: pez"] = {
197105,
197106,
197109,
197110,
197113,
254177,
},
["Daño de batalla"] = {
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
["Alimaña"] = {
197114,
217349,
},
["Alineación Arcana"] = {
197115,
},
["Visual de Tierra atormentada"] = {
197116,
},
["Iniciar gesta Mardum"] = {
197118,
},
["Activador general 10 para PNJ cazadores"] = {
197122,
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
["Lanzamiento de cuchillo"] = {
197131,
440105,
440107,
448030,
},
["Lanzamiento de cuchillos - Puntos +1"] = {
197132,
},
["Lanzamiento de cuchillos - Puntos +5"] = {
197133,
},
["Enviar evento de juego de runa y destruir"] = {
197136,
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
["Invocar Atormentador 01 (Esbirro)"] = {
197146,
},
["Golpe con mano derecha"] = {
197148,
315414,
},
["Activador general 20 para PNJ cazadores"] = {
197149,
},
["Engendro exacto"] = {
197151,
225816,
},
["Invocar Atormentador 02 (Esbirro)"] = {
197158,
},
["Invocar atormentador 03 (Jefe)"] = {
197159,
},
["Caparazón de Mimiron"] = {
197160,
197161,
},
["Quijadas de trueno"] = {
197162,
197163,
},
["Arenas agitadas"] = {
197164,
197165,
},
["Enviar evento de Tallador de runas desgravado"] = {
197170,
},
["Revelar atormentadores"] = {
197176,
},
["Kill Credit: \"Volver a entrar\", rumor de misión de Astoril"] = {
197177,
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
["Visual de sombra de Dakaar"] = {
197200,
},
["Aura de Agonía de Escarcha 2"] = {
197202,
},
["Lanza misión de introducción Muelles"] = {
197203,
197204,
},
["Vara de relámpagos"] = {
197209,
197568,
210689,
211466,
211499,
212943,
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
["Portal a Ysera"] = {
197216,
},
["¡Ayuda, estoy cayendo!"] = {
197225,
},
["Reproducir escena: Monje - Discurso de pronunciamiento de orden"] = {
197229,
},
["Monje - Formación de orden"] = {
197230,
},
["El cuchillo tranquilo"] = {
197231,
},
["Corriente asfixiante"] = {
197232,
},
["Beso del demonio"] = {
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
["Golpe con precisión"] = {
197235,
},
["Apuñalamiento energético"] = {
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
["Armadura de fantasma"] = {
197244,
},
["Spawn Imps"] = {
197246,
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
["Lengua con garfios"] = {
197252,
197253,
},
["La Llama Helada - Abandonar"] = {
197254,
197255,
},
["Sombras parpadeantes"] = {
197256,
220136,
},
["Palanqueta"] = {
197257,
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
["Activador Más rápido que la luz"] = {
197270,
},
["Nieblas de espíritu chupasangre"] = {
197273,
},
["Disparormento"] = {
197278,
197370,
197371,
},
["Test - Tic Tac Toe interact"] = {
197280,
},
["CSA Test Spell"] = {
197320,
},
["Arena de relámpagos"] = {
197325,
},
["Cancel Client-Side Scene: Pre-Huln Flashback"] = {
197331,
},
["Barril errante"] = {
197332,
197362,
212045,
212046,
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
["Escalar según nivel de objeto"] = {
197345,
197352,
197378,
202569,
202571,
202592,
},
["Chen sosteniendo un barril y un bastón"] = {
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
["Tenaza"] = {
197350,
},
["Invocar Dragón nimbo"] = {
197353,
211870,
},
["Oleada del Dios de la tormenta"] = {
197354,
197465,
197466,
},
["Escena de revelación de jefe felino"] = {
197355,
},
["Cancelar/Completar escena - Jefe cazador"] = {
197356,
},
["Se liga a Ventormenta"] = {
197364,
},
["Profundidades destructoras"] = {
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
["Se liga a Orgrimmar"] = {
197366,
},
["Anulación de poder de furia"] = {
197367,
},
["Mordedura de la fortuna"] = {
197369,
},
["Especial de trueno"] = {
197373,
},
["Bug Sprayer Cosmetic"] = {
197377,
},
["Armamento perfeccionado"] = {
197382,
},
["Fauces oscuras"] = {
197383,
},
["Alarido de pesadilla"] = {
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
["Finalización: Eviscerar"] = {
197393,
197496,
340600,
385949,
},
["Finalización: Hoja de la noche"] = {
197395,
197498,
},
["Lazo sombrío"] = {
197396,
197400,
},
["Rayo de maná"] = {
197397,
211169,
389583,
},
["Brebaje sanador"] = {
197403,
198339,
202519,
204341,
305959,
},
["Shadow Cosmetic"] = {
197407,
},
["Cinemática de funeral"] = {
197410,
},
["Visión Scalar"] = {
197412,
},
["Extractor de ley"] = {
197413,
197417,
1285923,
1285925,
},
["Nixxer fase Cuenca del Río"] = {
197416,
},
["Corte vengativo"] = {
197418,
197429,
},
["Clima tormentoso"] = {
197420,
200699,
392046,
392050,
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
["Riverbend Approach - Clean-Up"] = {
197424,
},
["Salto asesino"] = {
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
["Sobredosis de poder"] = {
197432,
206623,
206657,
206658,
206664,
206665,
206668,
211927,
219823,
221655,
221656,
228770,
237139,
282914,
320780,
320782,
320785,
320786,
329605,
329607,
329831,
336225,
342359,
350146,
351064,
351086,
351108,
387279,
387283,
422594,
1225802,
},
["Mesa Approach - Clean-Up"] = {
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
["Hendimiento demoníaco"] = {
197450,
},
["Haz de Elothir"] = {
197452,
},
["Viento cegador"] = {
197455,
},
["Protección del guardián"] = {
197456,
347958,
},
["Al frente"] = {
197457,
},
["Kill Credit: Understone Breacher"] = {
197458,
},
["Vuelo a las Cataratas de Sylvan"] = {
197460,
},
["Mesa Approach - Teleport 05"] = {
197461,
},
["Río subterráneo"] = {
197462,
},
["Profundidades sin fondo"] = {
197467,
},
["Esperanza renovada"] = {
197469,
1249220,
},
["Fuerza del alma"] = {
197470,
197535,
197548,
309525,
},
["Ael'yith - Intro"] = {
197472,
197522,
},
["Invocar a Fantasma de la niebla"] = {
197473,
},
["Ael'yith - Tyndrissen"] = {
197474,
},
["Ael'yith - Ishkaneth"] = {
197475,
},
["Ael'yith - Getting Madder"] = {
197476,
},
["Ael'yith - Siphon Destroyed"] = {
197477,
},
["Visual de colocar objeto"] = {
197485,
},
["Mordedura de la reina"] = {
197486,
197493,
},
["Crédito de muerte/Teletransporte - Invocar escena de Ysera"] = {
197487,
},
["Afinidad de Equilibrio"] = {
197488,
197632,
},
["Colocando trampa"] = {
197489,
229498,
},
["Afinidad de Feral"] = {
197490,
202155,
202157,
},
["Afinidad de Guardián"] = {
197491,
217615,
},
["Afinidad de restauración"] = {
197492,
},
["Sangre furiosa"] = {
197500,
},
["Ashran - Active Enable Flying Mounts"] = {
197510,
},
["Guja lunar detonante"] = {
197513,
},
["Crédito - Revil convencido"] = {
197516,
},
["Influencia astral"] = {
197524,
},
["Mordedura marchitante"] = {
197525,
197534,
},
["Activador general 40 para PNJ cazadores"] = {
197533,
},
["Activador general 30 para PNJ cazadores"] = {
197536,
},
["Extractor destruido"] = {
197544,
},
["Guja brutal"] = {
197546,
},
["Activador general 45 para PNJ cazadores"] = {
197553,
},
["Activador general 99 para PNJ cazadores"] = {
197555,
},
["Matanza de demonios 500"] = {
197557,
},
["Oro's Overlook: Event Start"] = {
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
291394,
291400,
1289595,
1289597,
1289598,
1289600,
},
["Teletransporte a los Campos de caza"] = {
197575,
},
["Teletransporte al Salón de hidromiel"] = {
197577,
},
["Disparo de bilis"] = {
197582,
197594,
},
["Hess 3 Tribus Completo"] = {
197585,
197588,
},
["Marcado por los gusanos"] = {
197591,
},
["Malgalor llega"] = {
197593,
197685,
},
["Kill Credit: \"Calidad de vida\" Iadreth encontrado"] = {
197600,
},
["Derrumbe"] = {
197601,
197602,
197606,
200700,
200721,
200722,
200724,
204067,
204068,
208279,
208280,
208294,
208295,
214396,
214397,
234144,
234148,
234150,
234246,
241887,
241888,
241889,
258629,
263223,
263228,
264755,
264855,
264857,
264858,
277519,
277526,
294995,
294999,
295006,
297266,
297283,
297290,
297293,
355689,
358385,
363800,
369910,
369911,
375215,
375222,
375227,
381240,
381243,
382009,
385415,
385818,
386329,
386333,
386335,
386501,
393336,
393350,
393351,
393362,
393386,
398339,
398344,
398345,
398346,
398349,
398350,
398351,
398352,
398353,
398354,
398355,
398356,
398357,
398358,
398359,
398360,
398361,
398362,
398363,
400301,
400839,
401193,
405347,
409000,
409001,
409005,
409009,
414253,
414255,
414257,
414828,
442092,
442102,
442103,
442116,
442166,
452094,
452098,
452103,
452104,
452105,
452270,
452272,
452274,
452289,
454731,
454746,
454756,
454770,
454772,
462947,
462948,
462949,
463064,
463065,
463066,
463069,
463890,
463892,
463893,
463896,
464718,
464719,
1219236,
1237221,
1301574,
1301575,
1301576,
1301983,
},
["Abrazo de la oscuridad"] = {
197603,
197604,
},
["Público"] = {
197607,
},
["Sangre de demonio"] = {
197608,
197609,
},
["Segundo shuriken"] = {
197610,
197611,
},
["General Trigger 50 to Hunter NPCs"] = {
197612,
},
["Escena de jefe felino corriendo a la cueva"] = {
197615,
},
["Cancelar/Completar escena - Jefe a cueva"] = {
197616,
},
["Enjambre de camadas"] = {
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
["Heridas corruptas - Lanzamiento de IA"] = {
197635,
},
["La Luz del alba - abandonar"] = {
197636,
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
["Tomando la lanza"] = {
197649,
197650,
197651,
},
["Conversación de cazador principiante"] = {
197652,
},
["Prueba de juego de Val'sharah"] = {
197654,
},
["Conversation: Amateur Hunters"] = {
197655,
},
["Force Reaction 1 = Enemy"] = {
197656,
},
["Evento aéreo Ebacuerno"] = {
197657,
},
["Koda Green Shout FX"] = {
197665,
},
["Koda Portal Impact"] = {
197667,
},
["Portal Precast Visual"] = {
197669,
},
["Hoja maldita"] = {
197670,
},
["Manos de la naturaleza Elothir"] = {
197671,
},
["Si"] = {
197672,
367491,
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
["Conversación de seguimiento de Genn Cringris"] = {
197678,
},
["Eliminar Heridas corruptas"] = {
197679,
},
["Play Summon Ysera Scene REVISED"] = {
197680,
},
["Terror implacable"] = {
197681,
},
["Scenario - Advance Step Dummy Spell"] = {
197682,
},
["Fase"] = {
197683,
277711,
279699,
279700,
280644,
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
["Reactivar Crédito de resguardo"] = {
197684,
},
["Invocar cristal tiestoscuro"] = {
197686,
},
["Feral Overrides Passive"] = {
197692,
},
["Conversation: Kindle Spawns"] = {
197693,
},
["Candle of Command: Complete"] = {
197698,
},
["Clon de las Sombras"] = {
197701,
209233,
209234,
209235,
},
["Envenenado con vileza"] = {
197702,
},
["Jared Test"] = {
197705,
},
["Vestimentas de Disciplina"] = {
197711,
216135,
},
["El dolor está en la mente"] = {
197713,
},
["Carga anciana"] = {
197714,
197718,
197719,
197720,
},
["Al filo de la luz y la oscuridad"] = {
197715,
},
["Genérico - Temblor de cámara suave al impactar (Solo jugadores - radio de 150 m)"] = {
197722,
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
},
["Conversación de introducción de Anduin"] = {
197728,
197865,
},
["Escudo de fe"] = {
197729,
368424,
368861,
},
["Marcar a Anduin por reacción al entrar"] = {
197730,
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
},
["Disolver cristal"] = {
197741,
},
["Zona vil"] = {
197748,
241190,
241191,
},
["Invocar taxi a Val'sharah"] = {
197754,
},
["Conversation - Player Intro"] = {
197755,
},
["Crédito de muerte: portal a Val'sharah"] = {
197756,
},
["Fire - Boss Talk"] = {
197760,
},
["Template Spell"] = {
197761,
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
["Test Client Scene"] = {
197777,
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
["Domesticar las Sombras"] = {
197779,
},
["Compartir en la Luz"] = {
197781,
210027,
},
["Piel nocturna"] = {
197782,
},
["Flema de peste"] = {
197785,
201835,
270549,
},
["Save Yourself: Teleport In, Intermediate Loc"] = {
197790,
},
["Save Yourself: Summon Farondis Vehicle, Intermediate Loc"] = {
197791,
},
["Leaders Conversation + Kill Credit"] = {
197794,
},
["Bombardeo arcano"] = {
197797,
235833,
236704,
241069,
291230,
332892,
352556,
384581,
424951,
424953,
458423,
458433,
458438,
458439,
458444,
472723,
472734,
1219700,
},
["Malfurion prelanza Manos de la naturaleza"] = {
197808,
},
["Manos de la naturaleza de Malfurion"] = {
197809,
},
["Embate malvado"] = {
197810,
},
["Barrera para el devoto"] = {
197815,
},
["Pisotón trémulo"] = {
197816,
211186,
211190,
211193,
217733,
278595,
},
["Extinguir llama"] = {
197819,
},
["Enveloping Darkness: Periodic Aura"] = {
197820,
},
["Suelo en llamas viles"] = {
197821,
},
["Enveloping Darkness: Periodic Trigger"] = {
197822,
},
["Dar la carta de Varian al jugador"] = {
197826,
},
["Soplido de cuerno"] = {
197828,
240288,
},
["Sigurd Kill Credit"] = {
197830,
},
["Fe retorcida"] = {
197831,
197832,
},
["The Fel Hammer Beam Event: Fel Beam from Top to Bottom Bunny"] = {
197833,
},
["Tormenta de shurikens"] = {
197835,
212743,
235847,
1269340,
1269678,
1279401,
},
["The Fel Hammer Beam Event: Bottom Bunny Fel Orb & Grow Aura"] = {
197836,
},
["Furia de los vientos"] = {
197839,
198213,
},
["The Fel Hammer Beam Event: Shrink Aura"] = {
197843,
},
["The Fel Hammer Beam Event: Top Bunny Grow Aura"] = {
197844,
},
["The Fel Hammer Beam Event: Top Bunny Orb Aura"] = {
197845,
},
["Luces brillantes, sombras lúgubres"] = {
197846,
},
["The Fel Hammer Beam Event: Lady-in-Waiting Beam"] = {
197847,
},
["Machaque ahogante potenciado"] = {
197854,
},
["Paliza infernal"] = {
197856,
197857,
},
["Viaja a Pandaria"] = {
197869,
201202,
206575,
220623,
220907,
},
["Baba pustulante"] = {
197870,
200422,
},
["Conversación de acercamiento exterior de Genn"] = {
197872,
197876,
},
["Hacha grabada con runas"] = {
197880,
197882,
},
["7.0 Artefactos - Todas las armas - Pasiva equipada con armas generales (CSA)"] = {
197886,
},
["Explosión de hierba babosa"] = {
197887,
},
["Enviar activador general 89"] = {
197888,
197893,
},
["Trueno enfocado"] = {
197895,
},
["Set Self to Clawdayshus Phase"] = {
197898,
},
["Silueta"] = {
197899,
},
["Abrazo de niebla"] = {
197900,
},
["Formación de orden de guerreros - Aura de Dalaran"] = {
197902,
},
["Paz mental"] = {
197903,
},
["Bota sucia"] = {
197906,
},
["Kobold Quests: Leave Throne"] = {
197907,
},
["Poder astral"] = {
197911,
},
["Contrahechizo concentrado"] = {
197913,
},
["Sombras lúgubres"] = {
197914,
197917,
216212,
},
["Ciclos de vida"] = {
197915,
197916,
197919,
},
["Luces brillantes"] = {
197918,
},
["Crédito por Reunión con Colmillosauro"] = {
197921,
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
["Crédito de \"Reúnete con Vol'jin\""] = {
197927,
},
["Ira de la Tormenta"] = {
197929,
197930,
},
["Diseño: piedra celestial versátil"] = {
197931,
},
["Vientos sacudidores"] = {
197932,
197933,
251884,
251889,
404855,
},
["Cosmetic - Healing Wave"] = {
197935,
},
["Furia de la Maretista"] = {
197936,
},
["Desafiar a reyes vrykul"] = {
197940,
},
["Conversation - Horde Leaders"] = {
197944,
},
["Drenar voluntad"] = {
197950,
},
["Compasión"] = {
197951,
336674,
350218,
350230,
352819,
353284,
354498,
},
["Interactuar: Empresa Fjolrik"] = {
197955,
},
["Cauteloso"] = {
197957,
},
["Interactuar: Golpecito de Fjolrik"] = {
197958,
},
["Imagen de pesadilla"] = {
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
},
["Cacofonía rugiente"] = {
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
["Rosalyn Speaks: Bridge"] = {
197973,
},
["Cosmético - Visual de paso de las Sombras"] = {
197976,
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
["Cacofonía de pesadilla"] = {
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
["Ordenar tornado"] = {
197987,
},
["Activador de verificación de alcance"] = {
197990,
205693,
235175,
},
["Golpe rápido perforante"] = {
197991,
},
["Sombrero de Jackie"] = {
197993,
},
["Créditos de Aceptar la oferta de Colmillosauro"] = {
197994,
},
["Invocar Guardián titánico"] = {
197998,
},
["Reanudar escolta"] = {
198001,
205700,
235176,
292203,
},
["Inercia disparada"] = {
198002,
198003,
198004,
198007,
198009,
198093,
198102,
204881,
},
["Amigos por siempre (bien, neutrales)"] = {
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
},
["Devolver la jugada"] = {
198020,
198023,
198027,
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
["JR Fase 1"] = {
198043,
},
["JR Fase 2"] = {
198044,
},
["JR Fase 3"] = {
198045,
},
["JR Fase 4"] = {
198046,
},
["JR Fase 5"] = {
198047,
},
["JR Fase 6"] = {
198048,
},
["Aura de celeridad <NYI>"] = {
198055,
},
["Aura de maestría <NYI>"] = {
198056,
},
["Aura de venganza <NYI>"] = {
198057,
},
["Indicar acciones de engendros de Mylra"] = {
198061,
},
["Armadura de vientos de la nada"] = {
198062,
},
["Determinación ardiente"] = {
198063,
221404,
233973,
},
["Capa prismática"] = {
198064,
198065,
},
["Aura - Mylra ha sido derrotada"] = {
198066,
},
["Poder del lado oscuro"] = {
198068,
198069,
225795,
277905,
},
["Pecados de las mayorías"] = {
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
["Fragmentos candentes"] = {
198078,
198088,
205807,
227781,
227782,
},
["Mirada de odio"] = {
198079,
331209,
339057,
},
["Carga de odio"] = {
198080,
198250,
224188,
},
["7.0 Joyería - Opción de inicio de misión 1"] = {
198082,
198218,
199429,
},
["7.0 Joyería - Opción de inicio de misión 2"] = {
198083,
198219,
199430,
},
["7.0 Joyería - Opción de inicio de misión 3"] = {
198084,
198220,
199431,
},
["Diseño: ámbar intenso mortal"] = {
198085,
},
["Primera marca de emboscada"] = {
198087,
},
["Invocar a Jinete oscuro"] = {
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
["Veneno reptador"] = {
198092,
198097,
354895,
354896,
},
["Hielo macizo"] = {
198096,
},
["Seguidor externo"] = {
198098,
},
["Inercia"] = {
198099,
427640,
427641,
1215159,
},
["Guja de guerra arrebatadora"] = {
198101,
},
["Impacto de barricas"] = {
198109,
},
["Escudo temporal"] = {
198111,
401280,
1244673,
},
["Leyfall: Seen Scene - Dragon Lifts Big Crystal"] = {
198113,
},
["Ondas temporales"] = {
198116,
},
["Invocación de facultad de Rokmora 01"] = {
198122,
},
["Destrucción profunda"] = {
198123,
198124,
},
["Invocación de facultad de Rokmora 02"] = {
198125,
},
["Dagas voladoras"] = {
198128,
257785,
263019,
263020,
265503,
381631,
},
["Diseño: azsunita rápida"] = {
198129,
},
["Diseño: ópalo de reina magistral"] = {
198130,
},
["Invocación de Rokmora 01"] = {
198135,
},
["Invocación de Rokmora 02"] = {
198136,
},
["Visual de escudo"] = {
198138,
},
["Forma de hielo"] = {
198144,
},
["Chorros aplastantes"] = {
198146,
},
["Estadísticas de JcJ - Configurar estadísticas  - Efecto de script"] = {
198147,
},
["Enfriamiento concentrado"] = {
198148,
},
["Atormentar a los débiles"] = {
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
["Return to the Black Temple: Keystone Activated Beam"] = {
198159,
},
["Ruta de vuelo: Tótem del Trueno"] = {
198160,
},
["Summon Leeching Spiders"] = {
198164,
},
["Cerrar baldosa"] = {
198165,
},
["Abrir baldosa"] = {
198167,
},
["El Veterano"] = {
198173,
},
["Teletransportarse al Fuerte Grommash"] = {
198174,
198175,
},
["Teletransportación de Viajero del viento"] = {
198176,
},
["Demorar escolta"] = {
198181,
205701,
235170,
},
["Seguidor: Eitrigg"] = {
198182,
},
["Volar hacia Muro Celeste"] = {
198183,
199305,
199309,
199310,
199506,
},
["Activación de la segunda emboscada"] = {
198184,
},
["Despertar relámpagos"] = {
198186,
},
["Unión de honor"] = {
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
["Marca de la segunda emboscada"] = {
198196,
},
["Conversación principal de Genn Cringris"] = {
198197,
},
["Restaurar valía"] = {
198198,
},
["Marcar a Genn y su comitiva en el exterior para partir"] = {
198199,
},
["Activación de propiedad característica de escolta"] = {
198200,
},
["Activación de la tercera emboscada"] = {
198203,
},
["Araña parásito"] = {
198204,
},
["Conversation - Alfhild Saves Player"] = {
198208,
},
["Montar grifo gilneano"] = {
198209,
},
["Activador de área 3"] = {
198212,
},
["Desinvocar a Revil"] = {
198215,
198268,
199627,
},
["Discutir"] = {
198217,
},
["Habló hace poco"] = {
198223,
366817,
},
["Comenzar lucha en equipo"] = {
198224,
},
["Se desmayó hace poco"] = {
198225,
},
["Martillo de las tormentas"] = {
198228,
},
["Ver tesoro"] = {
198230,
},
["Arrollado de huevo"] = {
198231,
},
["Invocar atrapademonios"] = {
198232,
},
["Huevos de araña"] = {
198235,
198237,
214799,
},
["Forjada en lava"] = {
198236,
},
["Espíritu de la Vorágine"] = {
198238,
198240,
204880,
},
["Eclosionando"] = {
198239,
219533,
246850,
256610,
258735,
260901,
295575,
299400,
311252,
318351,
328067,
435006,
1257110,
1298363,
1298585,
1298586,
},
["Viajero del viento - Introducción"] = {
198246,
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
["Toma tu parte"] = {
198265,
198368,
},
["Carga pirata"] = {
198270,
198272,
198336,
228638,
},
["Crédito de seguir al mensajero Grozrug"] = {
198274,
},
["Diseño: Aro de piedra celestial"] = {
198280,
},
["Diseño: Anillo de ámbar intenso"] = {
198281,
},
["Diseño: Aro de azsunita"] = {
198282,
},
["Crédito - Campamento investigado"] = {
198287,
},
["Escarabajo con joyas de Li Li"] = {
198291,
},
["Golpes de viento"] = {
198292,
198293,
262112,
262114,
},
["Entregar caparazón de cangrejo"] = {
198295,
},
["Curación Espiritual"] = {
198296,
},
["Tormentas convergentes"] = {
198300,
384363,
420305,
},
["Construyendo Pira de Throndyr"] = {
198301,
},
["Introducción de Cordana"] = {
198309,
198312,
},
["Filo de cuchilla"] = {
198313,
},
["See Treasure: Tracking Quest"] = {
198316,
198319,
198344,
},
["Conversación de acompañante de Jace"] = {
198325,
},
["Indicar a Li Li que use Viento cegador"] = {
198326,
},
["Afina la brújula"] = {
198333,
198335,
198424,
198425,
198444,
198445,
},
["Flamescale Spawn"] = {
198338,
},
["Vigor de Brandolf"] = {
198346,
},
["Reunión de la Vorágine"] = {
198349,
},
["[UNUSED]Equip Fel-Infused Warglaives"] = {
198352,
},
["Empujón espiritual"] = {
198354,
},
["Conversación: aceptación de Immolanth"] = {
198359,
},
["Desenfreno primigenio"] = {
198360,
198376,
198379,
198386,
198387,
},
["Summon Quest Flavor NPC"] = {
198362,
},
["Aluvión tormentoso"] = {
198367,
344357,
429038,
},
["Montar a Vorgos"] = {
198373,
},
["Puñobrul Rocabruna"] = {
198380,
},
["Lanzar cristal Rocabruna"] = {
198382,
198383,
213924,
},
["Runic Brand"] = {
198391,
},
["Eco discordante"] = {
198392,
},
["Placeholder Completion Button"] = {
198403,
},
["Grito escalofriante"] = {
198405,
228609,
},
["Rayo necrótico"] = {
198407,
259602,
259771,
288210,
304244,
304258,
1297055,
1297086,
},
["Infusión necrótica"] = {
198410,
},
["Barrera necrótica"] = {
198414,
328445,
328446,
339129,
350583,
350588,
},
["TBD <NYI>"] = {
198423,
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
["Maestría de bestias"] = {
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
["Náufrago"] = {
198437,
198438,
198926,
},
["PvP Stats - Spec Stat Template - All Specs"] = {
198439,
},
["Gemido"] = {
198442,
239668,
338468,
344438,
},
["Activador de punto"] = {
198447,
},
["Activador de área de punto"] = {
198450,
},
["Hacha de Runas"] = {
198451,
212342,
212368,
},
["Portal de la Legión - Teletransportador encendido"] = {
198452,
},
["Pasiva de arma sagrada equipada"] = {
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
["Pasiva de arma de relámpago equipada"] = {
198463,
},
["Pasiva de arma de agua equipada"] = {
198465,
},
["Pasiva de arma de viento equipada"] = {
198466,
},
["Pasiva de arma arcana equipada"] = {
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
["Mordedura de trueno"] = {
198485,
},
["Beban, mis valientes"] = {
198489,
198491,
212210,
354425,
},
["Pabellón de la muerte"] = {
198490,
217959,
},
["Cacería de sangre"] = {
198492,
198498,
198708,
},
["El alcance de un muerto"] = {
198504,
},
["Lobos de fatalidad"] = {
198505,
226015,
},
["Estilo de la montaña"] = {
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
["Pisotón rompehuesos"] = {
198511,
},
["Impacto brutal"] = {
198512,
199553,
221144,
},
["Fogata de relámpagos"] = {
198513,
},
["Señal de murciélago vil"] = {
198515,
},
["AOE Credit"] = {
198516,
198531,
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
["Saquear armadura"] = {
198529,
208535,
},
["Conversation - Necromancer Mystics"] = {
198532,
},
["Aceptar la misión (Marcar personaje con misión)"] = {
198534,
},
["Marca de las Valkyra"] = {
198535,
},
["Conversation - Helarjar Sentry"] = {
198537,
},
["Conversation - Helarjar Commander"] = {
198538,
},
["Ritual de ascensión"] = {
198546,
278503,
278504,
},
["Corte cercenante"] = {
198553,
},
["Activador de charla de Revil"] = {
198554,
},
["Machacapúas"] = {
198559,
198563,
},
["Conversation - Boss Spawn"] = {
198562,
},
["Marca de ataque"] = {
198566,
},
["Activador de área espectral"] = {
198567,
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
["Ysera To Nightmare - Talking Head"] = {
198574,
},
["Conversation - Helya and the Blades"] = {
198575,
},
["Puñetazo salvaje"] = {
198577,
214575,
468750,
},
["Ysera Circling Nightmare - Talking Head 01"] = {
198578,
},
["Ysera Circling Nightmare - Talking Head 02"] = {
198581,
},
["Ysera Circling Nightmare - Talking Head 03"] = {
198582,
},
["Conversación en viaje 2"] = {
198585,
},
["Conversación en viaje 1"] = {
198586,
},
["Conversación en viaje 3"] = {
198587,
},
["Conversación en viaje 4"] = {
198588,
},
["Visual de espíritu de catacumba"] = {
198591,
198721,
},
["Base de trampa para espíritus"] = {
198592,
},
["Ysera At Cave - Talking Head"] = {
198593,
},
["Descarga estruendosa"] = {
198595,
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
},
["Canalización de Trampa para espíritus"] = {
198601,
},
["Desaparecer a Azoran"] = {
198602,
},
["Examinando cadáver de elfo noble"] = {
198606,
},
["Temporizador de bombardeo"] = {
198609,
},
["Conversation - Helya Post Fight 1"] = {
198611,
198612,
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
["Pasando de joyas - Kill Credit"] = {
198620,
},
["Valhallas - A los campos de caza"] = {
198624,
},
["Corte certero"] = {
198635,
},
["Conversación sobre victoria 1"] = {
198639,
},
["Conversación sobre victoria 2"] = {
198640,
},
["Gran festín de Valhallas"] = {
198643,
},
["Conversación sobre victoria 3"] = {
198644,
},
["Invocar guardián - Jabrul"] = {
198645,
},
["Mantener invocación de guardián - Jabrul"] = {
198646,
},
["Aggro Line Conversation 1"] = {
198648,
},
["Aggro Line Conversation 2"] = {
198649,
},
["Aggro Line Conversation 3"] = {
198650,
},
["Trucos sucios"] = {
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
["Espíritus de hueso"] = {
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
["Invocar arpías 02"] = {
198706,
},
["Golpe Val'kyr"] = {
198715,
},
["Escape saltarín"] = {
198722,
198792,
278079,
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
["Desatar la fatalidad"] = {
198736,
199055,
},
["Orbe de tormentas destruido"] = {
198742,
},
["Luz del valiente"] = {
198743,
},
["Marcar a Vorgos para despegue"] = {
198746,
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
["Licores"] = {
198753,
},
["Objetivo de escape saltarín"] = {
198759,
},
["Prancing Escape Validation Aura"] = {
198763,
},
["Diseño: zafiro versátil de La Vorágine"] = {
198797,
},
["Champiñón vil"] = {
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
["Cancelar aura de Carga brutal"] = {
198805,
221142,
},
["La sombra del coloso"] = {
198807,
429635,
},
["Visual de cráneo de catacumba"] = {
198809,
},
["Ularogg Ability Callout 03"] = {
198815,
},
["Canalización de resguardo de runa"] = {
198816,
},
["Embate resonante"] = {
198821,
198827,
282179,
282180,
289055,
311116,
372971,
372973,
},
["Ularogg Callout 01"] = {
198822,
},
["Ularogg Callout 03"] = {
198823,
},
["Ularogg Ability Callout 02"] = {
198824,
},
["Ularogg Ability Callout 01"] = {
198825,
},
["Ularogg Ability Callout 04"] = {
198826,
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
["Invocar a Vereesa, activar siguiente hechizo"] = {
198848,
},
["Ira duradera"] = {
198877,
411764,
412591,
412595,
412598,
},
["Remover regeneración pasiva de salud (50%)"] = {
198879,
},
["Heridas altamente corruptas"] = {
198880,
},
["Heridas altamente corruptas - Lanzamiento de IA"] = {
198881,
},
["Retirar heridas altamente corruptas"] = {
198882,
},
["Nieblas peligrosas"] = {
198883,
},
["Súper flagelo"] = {
198884,
},
["Desmontar Zaurac"] = {
198887,
},
["Interactuar: aceptar misión de Stokalfr"] = {
198890,
},
["Tormenta crepitante"] = {
198892,
198895,
198899,
198900,
198901,
198903,
},
["Crédito de Descubre el destino de la Horda"] = {
198893,
},
["Teletransportar al funeral de Durotar"] = {
198896,
198897,
200282,
},
["Canción de Chi-Ji"] = {
198898,
198909,
},
["Viajero del viento"] = {
198905,
223242,
226728,
},
["Activador de Champiñón vil"] = {
198907,
},
["Stop the Bombardment: Knockback from Devastator"] = {
198908,
},
["Ráfaga vil"] = {
198916,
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
["Maestro cervecero"] = {
198921,
223240,
226726,
},
["¡Hacia la aventura!"] = {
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
["Sujeta a Shinfel"] = {
198940,
198942,
198949,
198951,
199175,
},
["Volar a Observación de espíritus"] = {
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
["Teletransportar cazador al escenario."] = {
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
["Vuela a Stormheim"] = {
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
["Carrion Storm Visual"] = {
198957,
213891,
213893,
213894,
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
["Cañón craneal de doble barril"] = {
198970,
198997,
199011,
},
["Cañón craneal con vistaferro"] = {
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
["Pistola de venda de bombeo"] = {
198974,
199001,
199015,
200287,
200300,
},
["Mochila de munición"] = {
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
["Generador de agujeros de gusano dentro de Dalaran"] = {
198979,
},
["Tutorial de diseño de circuitos de Joyatrón"] = {
198980,
200015,
},
["Batería de Atraquito"] = {
198982,
},
["Módulo de Atraquito: modo de generación de agujero de gusano"] = {
198983,
200149,
200161,
},
["Módulo de Atraquito: modo reparación"] = {
198984,
200087,
200158,
},
["Módulo de Atraquito: modo falla de detección"] = {
198985,
200106,
200159,
},
["Módulo de Atraquito: modo visualización de fuegos artificiales"] = {
198987,
},
["Módulo de Atraquito: modo distribución de bocadillos"] = {
198988,
200145,
200157,
},
["Módulo de Atraquito: modo accesorios"] = {
198989,
200146,
200155,
},
["Módulo de Atraquito: modo de combate piloteado"] = {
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
["Asesino moral"] = {
199023,
},
["7.0 Artefactos - Aura de Dalaran"] = {
199028,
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
["Crédito de Habla con el Jefe de Guerra"] = {
199039,
},
["Golpeado por el trueno"] = {
199042,
199045,
213913,
217383,
217384,
255817,
257516,
284149,
376238,
392127,
396278,
396342,
1235657,
1242210,
1242356,
1242419,
},
["Crédito por hablar con Jace"] = {
199046,
},
["Conversation - Funeral"] = {
199047,
},
["Marca de Fingir muerte"] = {
199048,
},
["Corte mortal"] = {
199050,
},
["General Trigger 99 (Override Points) (AE)"] = {
199052,
},
["Desatar lava"] = {
199053,
},
["Desatar relámpagos"] = {
199054,
267205,
},
["Crédito por asistir a la ceremonia"] = {
199057,
},
["Invocar Apata voladora"] = {
199065,
},
["Faz vil"] = {
199075,
199081,
199082,
224079,
224080,
},
["Intenciones ocultas - Kill Credit"] = {
199083,
},
["Armígero"] = {
199085,
199086,
199088,
},
["Pisotón estruendoso"] = {
199090,
260275,
289511,
289515,
289519,
358475,
358477,
393876,
},
["Nube de hipnosis"] = {
199092,
199097,
199101,
199141,
199143,
204954,
},
["Recolectando cristales"] = {
199098,
},
["Hacha destrozadora"] = {
199102,
199169,
},
["Vórtice de la perdición"] = {
199107,
199116,
199121,
},
["Agonía inimitable"] = {
199111,
},
["Corrupción abominable"] = {
199112,
},
["Failure Detection Aura"] = {
199118,
199119,
},
["Drenado hasta ser una cáscara"] = {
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
["Sombras puras"] = {
199131,
},
["Fatalidad espeluznante / Conversación de lanzas perforadoras 1"] = {
199133,
},
["Fatalidad espeluznante / Conversación de lanzas perforadoras 2"] = {
199134,
},
["Fatalidad espeluznante / Conversación de lanzas perforadoras 3"] = {
199135,
},
["Fatalidad espeluznante / Conversación de lanzas perforadoras 4"] = {
199136,
},
["Maldición petrificante / Conversación de lanzas penetrantes 1"] = {
199137,
},
["Maldición petrificante / Conversación de lanzas penetrantes 2"] = {
199138,
},
["Maldición petrificante / Conversación de lanzas penetrantes 3"] = {
199139,
},
["Maldición petrificante / Conversación de lanzas penetrantes 4"] = {
199140,
},
["Carga excesiva"] = {
199146,
},
["Bárbaro"] = {
199148,
280745,
280746,
},
["Cámara invisible de Marca del cazador de Adam"] = {
199149,
},
["Ataque de Jagganoth"] = {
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
["Cuernos perforadores"] = {
199151,
},
["Inherentemente inestable"] = {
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
["Stinging Swarm Visual"] = {
199160,
},
["Conjuros sombríos"] = {
199163,
},
["Garra"] = {
199167,
215626,
215628,
},
["¡Pica!"] = {
199168,
},
["Lengua con pinchos"] = {
199176,
199178,
199187,
199335,
205417,
205418,
216910,
276314,
},
["Conversación de introducción de Elerion"] = {
199181,
},
["Energizar Enlace de alma"] = {
199183,
},
["Astucia del Señor del Terror"] = {
199193,
},
["Destrozado"] = {
199194,
282010,
339480,
344874,
},
["Invocar al Consejo/Calydus"] = {
199196,
},
["Cetro de Toryl"] = {
199200,
},
["Control de temperamento"] = {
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
["Larga noche oscura de las almas"] = {
199214,
},
["Vrykul ahogado"] = {
199217,
},
["Almas dulces"] = {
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
["Activador general 10 (Seleccionarse a sí mismo y las invocaciones)"] = {
199228,
},
["Muro de fuego vil"] = {
199229,
199231,
199234,
},
["Teletransporte: núcleo 1"] = {
199236,
},
["Conversación del Señor del Terror"] = {
199239,
},
["Ravencrest Ghost Visual"] = {
199243,
},
["Lanzamiento de rocas"] = {
199245,
217010,
217011,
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
["Salta a la seguridad"] = {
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
["Misión de búsqueda - Escenario 1 Ataque de demonio completado"] = {
199262,
},
["Invocar al profeta Velen"] = {
199263,
},
["Attune: Start to Hub 1"] = {
199264,
},
["Attune: Hub 1 to 1-1a"] = {
199265,
},
["Attune: Hub 1 to 1-2"] = {
199266,
},
["Attune: Hub 1 to Hub 2"] = {
199267,
},
["Attune: Hub 2 to Hub 1"] = {
199268,
},
["Attune: Hub 2 to 2-2"] = {
199269,
},
["Attune: Hub 2 to 2-3"] = {
199270,
},
["Armonizar: 1-1a a 1-1b"] = {
199271,
},
["Attune: 1-1b to Hub 1"] = {
199272,
},
["Armonizar: 1-2 a comienzo"] = {
199273,
},
["Attune: 2-1 to Hub 2"] = {
199274,
},
["Attune: 2-2 to Hub 2"] = {
199275,
},
["Attune: 2-3 to Hub 1"] = {
199276,
},
["Invocar a Archidruida Hamuul Tótem de Runa"] = {
199277,
224335,
},
["Teletransporte: 1-1a"] = {
199278,
},
["Brebaje renovador"] = {
199279,
},
["Chorro vil"] = {
199280,
},
["Horror compuesto"] = {
199281,
199282,
231489,
},
["Teletransporte: 1-1b"] = {
199283,
},
["Teletransporte: 1-2"] = {
199285,
},
["Teletransporte: núcleo 2"] = {
199286,
},
["Teletransporte: 2-1"] = {
199288,
},
["Haz armonizador: amarillo"] = {
199291,
},
["Haz armonizador: Verde"] = {
199293,
},
["Haz armonizador: púrpura"] = {
199294,
},
["Teletransporte: iniciar"] = {
199295,
},
["Piedra lunar grande"] = {
199296,
},
["Estado de portal de Ysera"] = {
199299,
},
["Crear Piedra portal de la Legión superior"] = {
199300,
},
["Activar Portal superior"] = {
199301,
222032,
},
["Demon Hunter Glide State"] = {
199303,
},
["Nacimiento del vástago"] = {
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
["Incubar vástago"] = {
199313,
},
["Guardar muerte de jefe"] = {
199317,
},
["Retirar al consejo"] = {
199319,
},
["Visión divina"] = {
199324,
},
["Libertad desencadenada"] = {
199325,
305394,
},
["Golpe muy siniestro"] = {
199327,
},
["Purifica a los débiles"] = {
199330,
199360,
199427,
228473,
236184,
},
["Esclavizar Beshtal"] = {
199336,
},
["Hechizo de prueba"] = {
199342,
228298,
228301,
228307,
228308,
242495,
263441,
298923,
332850,
},
["Conversación de introducción 2"] = {
199353,
225432,
},
["Conversación de introducción 3"] = {
199354,
225433,
},
["Escena de introducción"] = {
199357,
225150,
228719,
238486,
},
["Escenario 1 Puerto"] = {
199358,
225152,
},
["Corte rápido"] = {
199361,
211494,
},
["Atrapando conejos"] = {
199363,
},
["Neblinas aglomeradas"] = {
199364,
},
["Embozo de niebla"] = {
199365,
214478,
},
["Arte del Tejedor de niebla"] = {
199366,
},
["Perfección de Shaohao"] = {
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
["Almas del chofer maldito"] = {
199378,
231100,
},
["Infusión de Vida"] = {
199380,
},
["Invocar Guardián Forestal Orestes"] = {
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
["Rugido sacudetierra"] = {
199385,
199389,
218587,
},
["Transformación de doliente"] = {
199386,
},
["Abrazo fugaz"] = {
199388,
},
["Camino de nieve"] = {
199390,
},
["Barrel Callout Convo"] = {
199392,
},
["Machaque arrollador"] = {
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
["Conversación de llegada al portal"] = {
199399,
224948,
},
["Conversación de duelo de introducción del funeral de los líderes"] = {
199400,
},
["Horno vil"] = {
199402,
254402,
},
["Spiked Tongue Check Auras"] = {
199403,
},
["Absorber carga"] = {
199404,
},
["Aflicción"] = {
199405,
223296,
226494,
278860,
408800,
409406,
410498,
},
["Demonología"] = {
199406,
223301,
226497,
},
["Tesoros de Suramar"] = {
199416,
},
["Boceto: ojo de profecía mortal "] = {
199417,
},
["Boceto: albaluz rápido"] = {
199418,
},
["Boceto: rubí sombrío magistral"] = {
199419,
},
["Ritual sagrado"] = {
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
["JR del cadáver del elfo noble finalizado"] = {
199434,
},
["Teletransporte: 2-2"] = {
199436,
},
["Teletransporte: 2-3"] = {
199437,
},
["Conversación: Llegada a Claro de la Luna"] = {
199439,
},
["Cosechadora Vientomuerto"] = {
199440,
216708,
},
["Luz vengativa"] = {
199441,
199443,
},
["Conversación de salida de Jace"] = {
199444,
},
["Trauma mental"] = {
199445,
247776,
247777,
},
["Último sacrificio"] = {
199450,
199452,
},
["Paso a la deriva"] = {
199451,
},
["Salto a la deriva"] = {
199453,
},
["Manos benditas"] = {
199454,
},
["Bendición de gloria"] = {
199455,
},
["Difundiendo la palabra"] = {
199456,
},
["Ayudante de fogata de Throndyr"] = {
199459,
},
["Cometa de Li Li"] = {
199463,
199464,
202474,
202475,
311877,
},
["Viajero del viento vuela a casa"] = {
199468,
},
["Salto de retirada"] = {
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
["Fuego de pira de Throndyr"] = {
199473,
},
["Shoulderl Charge Cancel Aura"] = {
199478,
},
["Enlace psíquico"] = {
199484,
199486,
},
["Esencia de las nieblas"] = {
199485,
},
["Ola de sueño"] = {
199488,
},
["Conversación de introducción de Jace"] = {
199489,
},
["Iniciar Demonios entre nosotros"] = {
199491,
},
["Marca a Jaina para salir"] = {
199496,
200110,
},
["Efecto de Teletransporte cosmético"] = {
199497,
},
["Toma los Puños de los Cielos"] = {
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
["Valor del caballero"] = {
199524,
213613,
},
["Diseño: piedra castañeta"] = {
199526,
},
["Puntería certera"] = {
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
["Aspecto de la bestia - NYI"] = {
199533,
},
["Comenzar a examinar el cadáver del Elfo noble, enviar evento y hechizo de Fuego"] = {
199534,
},
["¡Misha, carga! - NYI"] = {
199535,
},
["Ave de rapiña - NYI"] = {
199538,
},
["Carga del cruzado"] = {
199540,
},
["Corcel de gloria"] = {
199542,
199544,
199545,
},
["Teletransporte: La Arboleda de los Sueños"] = {
199549,
204983,
},
["Can See Outdoor Genn"] = {
199550,
},
["Nova cargada"] = {
199554,
},
["Demon Attack Client Scene"] = {
199555,
225500,
226700,
226847,
},
["Ataques brutales"] = {
199556,
199557,
},
["Fin de Separación"] = {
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
["Iniciar gesta Karazhan"] = {
199562,
},
["Nieblas de la vida"] = {
199563,
199565,
388548,
},
["Desintegración oscura"] = {
199567,
241672,
},
["Protocolo devastador"] = {
199571,
199580,
},
["Neblinas danzantes"] = {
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
["Caza de demonios"] = {
199585,
},
["Torbellino de almas"] = {
199589,
199594,
199595,
199596,
},
["Poderío del Asedio brutal"] = {
199590,
},
["Poderío del Acantilado Rocoso"] = {
199591,
},
["Poderío de la Tormenta Negra"] = {
199592,
},
["Poderío del Abismo Aullante"] = {
199593,
},
["Diseño: ojo del sable"] = {
199597,
},
["Conversación: encuentro con Archidruida"] = {
199599,
},
["Tesoro enterrado"] = {
199600,
},
["Calavera y huesos cruzados"] = {
199603,
},
["The Invasion Begins: Silent Assist - 02 Ping"] = {
199610,
},
["Visiones fantasmales"] = {
199612,
199616,
200885,
},
["Fundirse"] = {
199613,
241195,
453970,
},
["Lazo de reyes"] = {
199614,
199620,
199621,
199622,
},
["Assault on Mardum: Fel Spreader Fel Explosion"] = {
199617,
},
["Transformación de guardia demonio"] = {
199623,
199635,
199637,
199639,
222311,
},
["Escala de modificación 15%"] = {
199624,
},
["Devorador"] = {
199629,
199705,
330854,
},
["Te dañas a ti mismo 10%."] = {
199630,
},
["Marca a Revil"] = {
199631,
199734,
},
["Caja celeste"] = {
199644,
239453,
239944,
243347,
244538,
297309,
337389,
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
["Cercenador"] = {
199652,
235964,
247687,
},
["Armas de leyenda: elección del jugador"] = {
199653,
},
["Dummy AOE Rat Alert"] = {
199655,
},
["Crear grandes fragmentos de piedra"] = {
199659,
},
["Kill Credit: Ritual \"Un pequeño avance para la magia\" completado"] = {
199660,
},
["Forge FX"] = {
199664,
},
["Bendición de Yu'lon"] = {
199665,
199668,
199671,
210110,
389422,
},
["Llénalos de plomo"] = {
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
["Conversación sobre tierras de Arganoth"] = {
199677,
},
["Furia del trueno"] = {
199681,
},
["Crematoria fragmentada"] = {
199684,
},
["Forzar inclusión de publicidad"] = {
199688,
199692,
199716,
},
["La aventura continúa - Misión completada"] = {
199696,
},
["Seguidora: Li Li Cerveza de Trueno"] = {
199697,
},
["Trampero aturde al jugador"] = {
199698,
},
["Trampero activa el aturdimiento"] = {
199702,
},
["Disciplina"] = {
199704,
419835,
419839,
419852,
420561,
},
["Sus números son legión: rayo vil"] = {
199707,
},
["Their Numbers Are Legion: Fel Beam 001"] = {
199708,
},
["Teletransporte: Templo del Reposo del Dragón"] = {
199711,
},
["Artifact XP Missile Test Spell"] = {
199712,
},
["Artifact Destroy Object Test Spell"] = {
199713,
},
["Artifact Channel Test Spell"] = {
199714,
},
["Pasivo de arma de lava equipada"] = {
199715,
},
["Añadir cerebro a la fuerza"] = {
199717,
250785,
},
["Pasar a conversación Varian"] = {
199718,
},
["Sudario de invierno"] = {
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
234421,
234422,
241743,
363569,
},
["Fiebre de cripta"] = {
199722,
},
["Vida y muerte"] = {
199723,
288855,
},
["Endémico"] = {
199724,
199799,
},
["Grito rebelde"] = {
199726,
},
["Tomando..."] = {
199728,
203480,
213015,
257831,
},
["Asfixiar a Revil"] = {
199735,
},
["Piedra de resguardo rúnica"] = {
199739,
199769,
},
["Llamar ancestro"] = {
199741,
200969,
},
["Negociar"] = {
199743,
404583,
},
["Poderío del ancestro"] = {
199747,
},
["Ataduras de pesadilla"] = {
199752,
222687,
},
["Ulthalesh abandonado"] = {
199756,
199771,
},
["Vileza ardiente"] = {
199758,
199760,
199761,
199773,
222902,
1297667,
},
["Examinar tomo"] = {
199759,
},
["Activador general 1"] = {
199762,
210121,
316761,
},
["[DNT] Literally Jurassic Ping"] = {
199763,
},
["Atrapar alma"] = {
199764,
199766,
},
["Ataque de poder"] = {
199772,
},
["Base de Drenar alma"] = {
199781,
},
["Vuela a los Claros de Tirisfal"] = {
199782,
199793,
199794,
},
["Diseño: sortija de albaluz"] = {
199783,
},
["Diseño: sortija profética"] = {
199784,
},
["Diseño: sortija de La Vorágine"] = {
199785,
},
["Conducto"] = {
199787,
272450,
272451,
417876,
417895,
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
["Desvanecerse al Sueño Esmeralda"] = {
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
},
["Soy las armas de la tormenta"] = {
199795,
},
["Guarida de Ursoc: engendrar gesta"] = {
199796,
},
["Orbe protector"] = {
199797,
},
["Barra de energía"] = {
199800,
325285,
338726,
429974,
442274,
470364,
1310147,
},
["Nieblas de sabiduría de Shaohao"] = {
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
["Guarida de Ursoc: conversación de etapa 1"] = {
199821,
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
["Guarida de Ursoc: crédito de gesta"] = {
199830,
},
["Siempre desvainado"] = {
199832,
},
["Runa de activación"] = {
199840,
},
["Interacción con muñeco"] = {
199841,
},
["Lanzamiento al revés"] = {
199843,
200467,
},
["¡Pica glacial!"] = {
199844,
1222865,
},
["Tortura psíquica"] = {
199845,
400572,
},
["Cancelar Da-Nel"] = {
199846,
},
["Gran golpetazo"] = {
199848,
},
["Demencia persistente"] = {
199849,
},
["San'layn"] = {
199855,
},
["Conversación de cambio de fase 1"] = {
199857,
},
["Conversación de cambio de fase 2"] = {
199858,
},
["Recuperando las Armas de la tormenta"] = {
199859,
199860,
199862,
199863,
},
["Fortificación arcana"] = {
199861,
199865,
},
["Casco"] = {
199867,
246839,
266932,
},
["Crédito - Gesta completa"] = {
199868,
200229,
},
["Absorción rúnica"] = {
199871,
},
["Warm Up For Shadow Priest Acquisition Scenario"] = {
199874,
},
["Relámpago desatado"] = {
199884,
199886,
},
["Las nieblas de Sheilun"] = {
199887,
199888,
199894,
},
["Crédito de Reúnete con Khadgar."] = {
199889,
},
["Mejora 2.0 - Llamar IU - Hechizos sin resalto"] = {
199891,
},
["Guarida de Ursoc: conversación de despedida 1"] = {
199897,
},
["Guarida de Ursoc: conversación de despedida 2"] = {
199898,
},
["Guarida de Ursoc: conversación de despedida 3"] = {
199899,
},
["Guarida de Ursoc: conversación de despedida 4"] = {
199900,
},
["Guarida de Ursoc: conversación de despedida 5"] = {
199901,
},
["Guarida de Ursoc: conversación de despedida 6"] = {
199902,
},
["Guarida de Ursoc: conversación de despedida 7"] = {
199903,
},
["Guarida de Ursoc: conversación de fase 4.1"] = {
199904,
},
["Guarida de Ursoc: conversación de fase 4.3"] = {
199906,
},
["Guarida de Ursoc: conversación de fase 4.5"] = {
199909,
},
["Conversación 1 de Malfurion escapa"] = {
199912,
},
["Generic Camera Scene With Text"] = {
199913,
397379,
463887,
},
["Dominancia de la naturaleza"] = {
199922,
},
["Holy FX"] = {
199932,
},
["7.0 Zone Intro - Highmountain"] = {
199942,
},
["Ojo de Azshara"] = {
199944,
},
["Sombra potenciada"] = {
199951,
},
["Recuperando las Garras de Ursoc"] = {
199953,
199960,
199963,
},
["Azote de fragilidad"] = {
199954,
},
["Conversación: Khadgar sube las escaleras"] = {
199955,
},
["Veneno abisal"] = {
199956,
200024,
200036,
200040,
},
["Billboard"] = {
199958,
199959,
},
["Conversation - Summoned Khadgar Part 2 - Alliance"] = {
199961,
},
["Conversation - Summoned Khadgar Part 2 - Horde"] = {
199962,
},
["Otorgar diseño: colgante de rubí sombrío hechicero"] = {
199968,
},
["Otorgar diseño: medallón de albaluz bendito"] = {
199970,
},
["Cauce de salud mejorado"] = {
199973,
199998,
},
["Otorgar diseño: gargantilla de pandemonita retorcida"] = {
199974,
},
["Otorgar diseño: colgante de rubí sombrío sutil"] = {
199975,
},
["Otorgar diseño: collar tranquilo de profecía"] = {
199976,
},
["Otorgar diseño: gargantilla de pandemonita vengativa"] = {
199977,
},
["Agujero de gusano dentro de Dalaran"] = {
199978,
199981,
209230,
},
["Otorgar diseño: amuleto de Sylvan de la Vorágine"] = {
199979,
},
["Cañón piloto"] = {
199980,
},
["Otorgar diseño: collar intrépido de profecía"] = {
199982,
},
["Otorgar diseño: amuleto de La Vorágine antiguo"] = {
199983,
},
["Otorgar diseño: medallón de albaluz recto"] = {
199984,
},
["Otorgar diseño: gorjal de piedra furia sanguinaria"] = {
199987,
},
["Otorgar diseño: gorjal de piedra furia macabro"] = {
199988,
},
["Detener canalización"] = {
199989,
199990,
},
["Diseño: collar de clase"] = {
199991,
},
["Bala de cañón vil"] = {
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
["Temporal de Larry"] = {
199995,
},
["Crédito de Camina junto a Khadgar"] = {
199996,
},
["Ticks Cosmetic"] = {
199997,
199999,
200000,
},
["Borrón de sombras"] = {
200002,
200003,
},
["Oleada del portal"] = {
200005,
200104,
200353,
},
["Aniquilación vil"] = {
200006,
200007,
200008,
},
["Selector de conversación Khadgar invocado Parte 2"] = {
200013,
},
["Agarrar a Zelifrax"] = {
200016,
200017,
200018,
},
["Conversation - Violet Citadel Leaders"] = {
200019,
},
["Visuales de botín"] = {
200020,
},
["Temblor de cámara - Muy grande"] = {
200021,
208454,
234539,
},
["Invocar gusanotripa"] = {
200022,
},
["Señal de virtud"] = {
200025,
},
["Prueba"] = {
200030,
202362,
210215,
220836,
226756,
227504,
235657,
236758,
263427,
277254,
298505,
300167,
303089,
303094,
303927,
306283,
306308,
308568,
314184,
316514,
332149,
344828,
395073,
395384,
400000,
413223,
416075,
416106,
429238,
437545,
438951,
452025,
453352,
453789,
453795,
453805,
453806,
456471,
456678,
462293,
1272354,
1274960,
},
["Rastro corrosivo"] = {
200031,
200034,
200037,
200042,
200043,
},
["Invocar al carcelero"] = {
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
["Campo de atenuación sagrada"] = {
200035,
},
["Cancelar Gusanotripa"] = {
200044,
},
["Movilizarse para la guerra - Abandonar"] = {
200045,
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
["Efecto arcano"] = {
200065,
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
["Teletransporte: La senda de los sueños"] = {
200083,
200085,
204960,
205045,
206989,
},
["Conversation - Ritual Announce"] = {
200089,
},
["Los muertos y los condenados"] = {
200094,
202243,
},
["Extracción de corazón"] = {
200095,
},
["Crédito de Escuchar al Concejo de los Seis"] = {
200097,
},
["Sacrificar alma"] = {
200099,
200105,
},
["Mordedura masiva"] = {
200100,
},
["Almas prestadas"] = {
200101,
},
["El jugador escuchando a los líderes"] = {
200102,
202552,
228893,
},
["Herida sangrienta"] = {
200103,
231999,
},
["Red del forestal"] = {
200108,
206755,
},
["Libro misterioso"] = {
200109,
231937,
},
["Teletransporte a la costa"] = {
200112,
},
["Tomar la Fauce de los Malditos"] = {
200114,
200134,
200136,
200143,
201206,
},
["Teletransporte: Guarida de Ursoc"] = {
200117,
},
["Cosmetic - Dalaran Portal"] = {
200127,
},
["Rastro de luz"] = {
200128,
220880,
234946,
},
["Invocar a protector infernal"] = {
200129,
},
["Sound Test Object Spell"] = {
200137,
},
["Créditos de Reúnete con el enviado"] = {
200138,
},
["Conversation - Kirin Tor Envoy"] = {
200141,
},
["Modulo de Atraquito: modo visualización de fuegos artificiales"] = {
200144,
200160,
},
["Colinas Pardas: conversación de Llegada de Lea"] = {
200147,
},
["Diseño: Ganzúa con joyas"] = {
200151,
},
["Fauce de los Malditos"] = {
200152,
205138,
},
["Teletransporte: Santuario de Ursoc"] = {
200164,
},
["Conversation - Player Enters First Area"] = {
200165,
},
["Crédito por matar: Reliquia de Ursoc"] = {
200168,
},
["Cascadas de Escombros 01"] = {
200169,
203006,
},
["Ficha de Primera Arcanista"] = {
200170,
},
["Cascadas de Escombros 02"] = {
200173,
},
["Sablevil"] = {
200175,
200176,
},
["Muro de sombra"] = {
200181,
241598,
241937,
},
["Desgarro agravado"] = {
200182,
},
["Apoteosis"] = {
200183,
},
["Asignar crédito, desaparición de objetivo"] = {
200184,
},
["Aura de zona de Durotar"] = {
200187,
},
["Icor de Pesadilla"] = {
200188,
200190,
200191,
212854,
222015,
222023,
222025,
222027,
},
["Nova de azotes"] = {
200194,
},
["Invocar al mensajero"] = {
200197,
},
["Censura"] = {
200199,
},
["Modo de martillo automático"] = {
200204,
200205,
},
["Activador general"] = {
200206,
204950,
208872,
232588,
263335,
},
["[DNT] Pearl Throw"] = {
200207,
},
["Estallido de agua estancada"] = {
200208,
201397,
},
["Ángel guardián"] = {
200209,
345108,
345201,
440151,
},
["Modo detección de fallas"] = {
200210,
200211,
414476,
},
["Modo de visualización de fuegos artificiales"] = {
200212,
200214,
367411,
},
["Modo de distribución de bocadillos."] = {
200215,
200216,
},
["Modo de joyas"] = {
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
["Modo de generación de agujero de gusano"] = {
200221,
200222,
},
["Modo de yunque térmico"] = {
200223,
200225,
},
["El grito de guerra"] = {
200226,
},
["Telaraña enmarañada"] = {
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
["Invocar occulus"] = {
200228,
},
["Monkey Test Visual - Primal Rage"] = {
200236,
},
["Alimentarse de los débiles"] = {
200238,
214224,
214229,
},
["REUTILIZAR"] = {
200239,
1285773,
},
["Monkey Test Visual - Bubble Shield"] = {
200240,
},
["Monkey Test Visual - Electrocute"] = {
200241,
},
["Sigilo superior"] = {
200244,
200544,
217930,
},
["Invocar guardia vil de Barón de Plata"] = {
200245,
},
["Fuego incontenible"] = {
200249,
200250,
},
["Crédito de \"Descubre el destino de la Horda\""] = {
200252,
200253,
},
["Aceptando regalo de sablevil"] = {
200255,
},
["Explosión en fase"] = {
200256,
219534,
235836,
},
["Acechador"] = {
200258,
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
1264973,
},
["Summon Arcane Minion"] = {
200260,
},
["Tomar Thas'dorah"] = {
200262,
200264,
200267,
200269,
},
["Aura de canalización de torreta"] = {
200266,
203193,
},
["Disparo de torreta"] = {
200268,
203192,
},
["Meter a Jabrul en un cajón"] = {
200270,
},
["Desenredo"] = {
200272,
233673,
253505,
275240,
435028,
458494,
1292242,
},
["Crédito por aceptar la misión A estudiar se ha dicho"] = {
200275,
},
["Conversation - Citadel Khadgar"] = {
200276,
},
["Efecto de desenredo"] = {
200277,
233674,
},
["Marcar a Khadgar para salir"] = {
200278,
},
["Thas'dorah"] = {
200279,
},
["Enviar a Jabrul por correo"] = {
200280,
},
["Armonizar: comienzo a final"] = {
200281,
},
["Teletransporte: comienzo a final"] = {
200283,
},
["Abrir cajón"] = {
200286,
},
["Paranoia creciente"] = {
200289,
},
["Amplificar aflicciones"] = {
200290,
},
["Danza del cuchillo"] = {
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
["Expulsar a la oscuridad"] = {
200296,
},
["Bendiciones de la Mano de plata"] = {
200298,
},
["Caballero de la Mano de plata"] = {
200302,
211422,
218735,
218736,
218737,
},
["Reparador de forma"] = {
200308,
236245,
236248,
236303,
236310,
236311,
236312,
},
["Efecto de Reparador de forma"] = {
200310,
},
["Templario de la Luz"] = {
200311,
},
["Visual de generación de demonios de portal"] = {
200312,
},
["Tratamiento de choque"] = {
200315,
},
["Justicia a través de Sacrificio"] = {
200316,
},
["Pielquemada de magma"] = {
200318,
},
["Sanación concentrada"] = {
200326,
},
["Terror abrumador"] = {
200329,
241021,
241030,
},
["Trampa del Telemante"] = {
200330,
296202,
296204,
301204,
301209,
},
["Desaparición de gato"] = {
200334,
},
["Siempre desenvainado, solo en la mano derecha"] = {
200336,
},
["_Boost 2.0 - Despawn All"] = {
200337,
},
["Potenciación demoníaca mejorada"] = {
200339,
},
["Resistencia demoníaca"] = {
200340,
389590,
1266307,
},
["Muere en 10 segundos"] = {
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
["Rotar hacia arriba"] = {
200360,
},
["Rotar hacia abajo"] = {
200361,
},
["Rotar a la izquierda"] = {
200362,
},
["Rotar a la derecha"] = {
200363,
},
["Dejar dispositivo tallajoyas"] = {
200365,
},
["Bloqueador de cristal"] = {
200367,
},
["Temblor de cámara tras terremoto 10s"] = {
200368,
208447,
227997,
},
["Latigazo infernal"] = {
200371,
},
["Vindicador"] = {
200373,
200376,
},
["Conversación de pelea de broma 01"] = {
200375,
},
["Tracking Quest - W1 - Intro to Illidari Complete"] = {
200377,
},
["Conversación de pelea de broma 02"] = {
200380,
},
["Prosperidad"] = {
200383,
},
["Lluvia de diablillos"] = {
200393,
200394,
200398,
},
["Piel reforzada"] = {
200395,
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
["Manantial perpetuo"] = {
200402,
},
["Borrar registro de vendedor"] = {
200403,
},
["Protección de la Luz"] = {
200407,
220058,
220073,
220103,
220108,
},
["Diseño: joyería"] = {
200410,
},
["Fortaleza bestial"] = {
200414,
},
["Instintos afilados"] = {
200415,
},
["Oleada de tótem"] = {
200416,
},
["Energía vil hedionda"] = {
200417,
200420,
250302,
250303,
},
["La Luz salva"] = {
200421,
200423,
211426,
},
["Invocar vehículo de fuego fatuo"] = {
200427,
},
["Protección de Tyr"] = {
200430,
211210,
},
["Cabeza parlante de Oculeth 01"] = {
200432,
},
["Don de lechúcico lunar"] = {
200433,
},
["Pisotón salvaje"] = {
200436,
200437,
203916,
203917,
203968,
203971,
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
["Tormento corrompedor"] = {
200448,
},
["El derecho de portar armas"] = {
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
["Crédito por misión de Valendrel"] = {
200456,
},
["Capturar liebre"] = {
200457,
},
["Test Force Cast (JAK)"] = {
200458,
},
["Cañones de Fuego infernal periódicos 2"] = {
200462,
224958,
},
["Cañones de Fuego infernal periódicos 3"] = {
200464,
224960,
},
["Grieta vil"] = {
200465,
203186,
203189,
203202,
203217,
203661,
205131,
219061,
219269,
224907,
251203,
},
["Potenciador de ambiente sónico"] = {
200466,
210413,
210437,
210563,
210624,
225005,
225006,
},
["Recalibrando"] = {
200468,
200469,
299065,
300759,
303521,
},
["Activando runa"] = {
200471,
259788,
259800,
259801,
259802,
},
["Ala de las Sombras"] = {
200472,
218451,
},
["Poder de la Mano de plata"] = {
200474,
200656,
200657,
},
["Mod Scale 25%"] = {
200477,
},
["Mod Scale 50%"] = {
200478,
},
["Segundo amanecer"] = {
200482,
278074,
431474,
456766,
},
["Espera aquí"] = {
200484,
200593,
},
["Crear imitación de Ámbar mortal profundo"] = {
200485,
},
["Crear Azsunita rápida de imitación"] = {
200486,
},
["Crear Ópalo de reina magistral de imitación"] = {
200487,
},
["Frenesí de Acechador nefasto"] = {
200489,
},
["Aullido abismal"] = {
200498,
450756,
464930,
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
["Cabeza parlante de Oculeth 02"] = {
200505,
},
["Aliento de pantano"] = {
200507,
},
["Conversación: La historia de Kipp"] = {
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
["Cañón de iones"] = {
200520,
},
["Hacha del infierno"] = {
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
["El azote del caos"] = {
200546,
200548,
461917,
},
["Activar baliza"] = {
200547,
200556,
229400,
},
["Muerte de Valorn"] = {
200558,
},
["Lamiendo las heridas"] = {
200561,
},
["Crédito por recolectar: mordidas de animal"] = {
200563,
},
["Quemadura de la creciente"] = {
200567,
},
["Invocar criaturas voladoras"] = {
200569,
},
["Espada llameante"] = {
200570,
200573,
403594,
},
["Empezar gesta"] = {
200574,
202500,
202501,
215653,
},
["Weapon Trail Test"] = {
200577,
},
["Crédito por matar: Mom'zula"] = {
200578,
},
["Rugido exasperante"] = {
200580,
},
["Habla con Ardonu"] = {
200581,
},
["Cabeza parlante de Oculeth 03"] = {
200583,
},
["Teletransporte: comienzo (desde la deriva)"] = {
200584,
},
["Botas 2.0 [Mago] - Reduce los tiempos de reutilización - Traslación, Nova de Escarcha"] = {
200585,
},
["Chancro flagelante"] = {
200589,
357505,
},
["Título de introducción: guarida de Ursoc"] = {
200590,
},
["Abrir portal vil"] = {
200597,
},
["Cabeza parlante de Oculeth 04"] = {
200601,
},
["Cabeza parlante de Oculeth 05"] = {
200602,
},
["Cabeza parlante de Oculeth 06"] = {
200606,
},
["Cabeza parlante de Oculeth 07"] = {
200607,
},
["Cosméticos de nube"] = {
200610,
},
["Cosméticos de portal"] = {
200611,
},
["Cosméticos de cámara"] = {
200613,
215855,
},
["Resonancia vil"] = {
200615,
234464,
234476,
241654,
},
["Destripar frenético"] = {
200620,
357827,
},
["Crédito por comenzar: Alivio para Parim"] = {
200622,
},
["Entrada de zona de vuelo - Maestro"] = {
200624,
},
["Mordedura enorme"] = {
200626,
},
["Energía vil potenciadora"] = {
200627,
200634,
},
["Atrae a las luciérnagas"] = {
200628,
},
["Chirrido perturbador"] = {
200630,
200631,
},
["Cólera oscura"] = {
200632,
201834,
202074,
},
["Valhallas - Desde los terrenos de caza"] = {
200633,
},
["Escultor de magma"] = {
200637,
200641,
},
["Cancelar escena"] = {
200644,
},
["Aroma a amapola"] = {
200645,
},
["Mutación profana"] = {
200646,
201934,
222372,
222393,
},
["Hoja de las sombras"] = {
200647,
200662,
277524,
},
["Assault on Mardum: Destroying Fel Spreader 02"] = {
200649,
},
["Aura aleatoria de Marca del cazador de Adam"] = {
200650,
},
["Liberación de Tyr"] = {
200652,
200653,
200654,
214855,
1241275,
},
["Flema babosa"] = {
200661,
},
["Forma de araña"] = {
200666,
},
["Cristal agrietado"] = {
200672,
227168,
},
["Error al cancelar un turno"] = {
200676,
},
["Cosmetic - Random 7XP Fel Ground Crack A01 or A02 [scale x0.50]"] = {
200681,
},
["Toxina de pesadilla"] = {
200684,
},
["Faz corrompida"] = {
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
["Mención de las Celadoras de Baradin"] = {
200707,
},
["Mención del clan Faucedraco"] = {
200708,
},
["Mención de los Guardianes de Hyjal"] = {
200709,
},
["Mención de Mando de Grito Infernal"] = {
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
["Mención del clan Martillo Salvaje"] = {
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
["Choque de magma"] = {
200723,
200732,
217353,
217357,
241900,
241903,
241904,
247673,
247674,
337552,
470658,
},
["Diluvio celestial"] = {
200726,
},
["Mejora 2.0 [Mago|Escarcha] - Combate avanzado A - Vigía"] = {
200727,
},
["Marca de Mom'zula"] = {
200730,
},
["Invocar cazador de Mom'zula"] = {
200731,
},
["Agente aéreo irritante"] = {
200733,
},
["Glide (TEST)"] = {
200734,
},
["Spider Scene"] = {
200735,
},
["Elegir especial"] = {
200736,
},
["Glide (TEST, FOTF)"] = {
200737,
},
["Tejido vil"] = {
200748,
200750,
},
["Activando especialización"] = {
200749,
218386,
300166,
},
["Veneno arrojadizo"] = {
200751,
224453,
},
["Hidden No More: Eye Beam 01 [Female]"] = {
200754,
},
["Esbirro volátil"] = {
200756,
},
["Esbirro explosivo"] = {
200757,
},
["Hoja de penumbra"] = {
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
["Enterrar raíces"] = {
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
["Propulsando carga"] = {
200768,
200769,
200770,
200771,
},
["Escudo de maná robado"] = {
200773,
},
["Hoja de hechizo nato nocturna"] = {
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
["\"Beber\" poción ancestral"] = {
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
["Montar grifo gilneano (Tess)"] = {
200791,
},
["Bastón nato nocturno"] = {
200794,
200795,
},
["Escudo nato nocturno"] = {
200796,
200797,
200823,
},
["Doug Test - Eye Beam"] = {
200798,
},
["Volar a la Isla Errante"] = {
200799,
217818,
217819,
217820,
},
["De madera"] = {
200807,
},
["Cata Timewalking Marker"] = {
200811,
200812,
1214533,
},
["Tierra podrida"] = {
200817,
200822,
1297700,
1297701,
},
["Fuego lunar gemelo"] = {
200818,
372567,
},
["Alcance de Viny"] = {
200826,
},
["Almas torturadas"] = {
200827,
200828,
200830,
},
["Súplica"] = {
200829,
231748,
338294,
},
["Convo - Tirador - Muere Orestes"] = {
200832,
},
["Imágenes de pesadilla"] = {
200833,
200834,
},
["Weeping Angel Area Trigger"] = {
200835,
},
["Weeping Angel Effect"] = {
200837,
},
["Alimentar basilisco"] = {
200842,
},
["Mejora 2.0 [Mago|Fuego] - Combate avanzado B - Usar temporizador de buena racha"] = {
200843,
},
["Mejora 2.0 [Mago|Escarcha] - Combate avanzado B - Vigía"] = {
200844,
},
["Ira de los Valarjar"] = {
200845,
},
["Orestes Torvis"] = {
200848,
},
["Cólera y Furia"] = {
200849,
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
["Ira del Durmiente"] = {
200851,
214844,
219432,
},
["Imparable"] = {
200853,
335522,
352471,
371791,
371890,
},
["Pelaje sangriento"] = {
200854,
201671,
1307881,
},
["Abrazo de la pesadilla"] = {
200855,
},
["Ira descontrolada"] = {
200856,
},
["Cicatrices de guerra"] = {
200857,
200954,
},
["Sobrecargar escudo"] = {
200858,
},
["Locura de sangre"] = {
200859,
273420,
273423,
273428,
393950,
393951,
},
["Fuerza sin igual"] = {
200860,
200977,
},
["Rabioso enfurecido"] = {
200861,
},
["Consola sobrecargada"] = {
200862,
},
["Sentir a la muerte"] = {
200863,
200979,
},
["Invocar guardián Oculeth"] = {
200864,
},
["Mantener invocación: guardián Oculeth"] = {
200865,
},
["Visual de Piedra de muerte"] = {
200867,
},
["Maestro de la triada"] = {
200868,
},
["Cólera de Helya"] = {
200870,
200980,
},
["Concentración en el caos"] = {
200871,
200876,
383485,
383486,
},
["Adalid de Odyn"] = {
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
["Vínculo de imagen"] = {
200887,
},
["Alas de cazador de demonios"] = {
200888,
},
["Iniciar interacción de prueba- Valendrel Caído de la Noche"] = {
200890,
},
["Invocar a Jace Tejeoscuro"] = {
200891,
},
["Cosmético de trampa del Telemante"] = {
200903,
},
["Alma aporreada"] = {
200904,
},
["Night Elf Statue Area Trigger"] = {
200915,
},
["Night Elf Statue Effect"] = {
200917,
},
["Explosión de escudo vil"] = {
200918,
200919,
205080,
205081,
},
["La Luz del alba"] = {
200920,
},
["Atenuar la Luz"] = {
200923,
},
["Crédito por misión de Valendrel 3"] = {
200925,
},
["Enviar evento - Inicio de muerte de Orestes RP"] = {
200927,
},
["Solsticio de verano"] = {
200928,
},
["Tajo de caos"] = {
200930,
222623,
},
["Vientos fuertes"] = {
200931,
200947,
238679,
404594,
404603,
404607,
404620,
404621,
465658,
465659,
471545,
473837,
473922,
473934,
473935,
1217180,
1233970,
1252825,
1270544,
1270548,
1283107,
},
["Piedra de muerte"] = {
200932,
200957,
201248,
324346,
324365,
},
["Ídolo de ira"] = {
200933,
273809,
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
["Salto abajo"] = {
200948,
200972,
},
["Fijando objetivo de piedra de muerte"] = {
200952,
201036,
},
["Seguidor de estación: Li Li"] = {
200955,
},
["Colisión infernal"] = {
200956,
239649,
},
["Natormento"] = {
200960,
200961,
200966,
212020,
212021,
212024,
212025,
232341,
},
["Ídolo de alivio"] = {
200962,
200964,
200965,
},
["Crédito por matar: habla con Dorion"] = {
200967,
},
["Invocar a Dorion"] = {
200973,
},
["Activador de toque de muerte de Valendrel"] = {
200982,
},
["Lucha de Oculeth con Thwen"] = {
200983,
},
["Campo de defensa de las Sombras"] = {
200984,
},
["Ojos explosivos de Kethfiloso"] = {
200987,
200998,
200999,
},
["Lanza de Luz"] = {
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
["Visual de Goblin del Tesoro"] = {
200989,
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
["Toca las estrellas"] = {
200997,
201000,
},
["Cataclysm Timewalking Marker"] = {
201001,
},
["¡Martillo de escoria te acompaña!"] = {
201002,
201004,
201005,
},
["Armadura de distorsión"] = {
201011,
},
["Volar a Dalaran"] = {
201016,
},
["Cancelar aura: Invocación mantenida de Oculeth"] = {
201017,
},
["Golpe arcano"] = {
201021,
299075,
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
["Espada terrorífica"] = {
201026,
233403,
},
["Ojos acuosos de Kethfiloso"] = {
201033,
},
["Ojo acuoso de Kethfiloso"] = {
201035,
},
["Pozo de locura"] = {
201040,
},
["Infusión arcana"] = {
201053,
201059,
233925,
265449,
300371,
300839,
300860,
300864,
300899,
300900,
300901,
300902,
307126,
307152,
307155,
307156,
307158,
409338,
409339,
410678,
472965,
1226638,
1226950,
1226951,
1244355,
1245322,
1245430,
},
["Thwen lucha con Oculeth"] = {
201054,
},
["Rayo de Oculeth (Dest)"] = {
201056,
},
["Transición de encuentro con Thwen"] = {
201058,
},
["Poción frenética"] = {
201061,
},
["¡Impresionado!"] = {
201062,
},
["Hiperactividad"] = {
201063,
201064,
454729,
454732,
454736,
458133,
},
["Pisotón profanador"] = {
201065,
},
["Misión de rastreo de bandera: Dorion alimentado"] = {
201068,
},
["Lightforged Battery Cleanup"] = {
201069,
},
["Adorno resplandeciente de Guraturdido"] = {
201072,
201323,
},
["Raíces sujetadoras [NYI]"] = {
201073,
},
["Potenciar 2.0 [Mago] - Activador de área - Tiempos de reutilización cortos"] = {
201074,
},
["Cazador de serpientes (reemplazar)"] = {
201078,
},
["Tácticas Mok'Nathal"] = {
201081,
},
["Arte de los Mok'Nathal"] = {
201082,
},
["Potenciar 2.0 - Enviar evento - Habilitar activador de área"] = {
201083,
},
["Únete al grupo"] = {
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
["Reactiva los resguardos: misil de resguardo de cazador de demonios"] = {
201109,
},
["Their Numbers Are Legion: Destroying Stabilizer 02 - Dummy"] = {
201111,
},
["Destruyendo estabilizador"] = {
201112,
},
["Meeting With the Queen: Quest Accept"] = {
201114,
},
["Orders For Your Captains: Quest Accept"] = {
201115,
},
["Marcar a Lili"] = {
201116,
},
["Tempestad iracunda"] = {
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
["Enraizar ráfaga"] = {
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
["Crédito por muerte de Thwen"] = {
201132,
},
["Marcar Portal de la Legión"] = {
201137,
201144,
206348,
206349,
},
["Crédito por muerte: ubicado en FTW-001"] = {
201154,
},
["Teletransportar fuera del encuentro de Thwen"] = {
201156,
},
["Alquitrán muy pegajoso"] = {
201158,
236699,
},
["Láser extremo de dedo delta"] = {
201159,
},
["Activar con salud al 11"] = {
201160,
},
["Reaccionar - Salud sobre 11"] = {
201161,
},
["Activar con salud al 99"] = {
201162,
},
["Seguidor: Ritssyn Llamafruncida"] = {
201163,
},
["Reaccionar - Salud sobre 99"] = {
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
["Brote de chancro"] = {
201185,
201186,
},
["Invocar a Pargo"] = {
201187,
},
["Espíritus gemelos"] = {
201190,
},
["Descarga de terror"] = {
201191,
},
["Cargando a Oculeth"] = {
201194,
225473,
},
["Carga a Oculeth"] = {
201195,
},
["Vinculación lóbrega"] = {
201196,
252875,
252879,
270954,
1264041,
1264185,
1264186,
1264991,
},
["Experto en trampas de acero"] = {
201199,
},
["Recoger a Oculeth"] = {
201200,
},
["Golpe doble"] = {
201203,
201225,
260431,
},
["Kill Credit: despedida en \"Un viaje desesperado\" 1"] = {
201204,
},
["Transición de sala de orden"] = {
201205,
205574,
},
["Mensajero de Ravenholdt"] = {
201208,
},
["Invocar a Tronaforjado"] = {
201209,
201221,
},
["No mates al mensajero"] = {
201212,
},
["Invocar asolador Tronaforjado"] = {
201215,
},
["Crecimiento hibernante"] = {
201216,
},
["Kill Credit: despedida en \"Un viaje desesperado\" 2"] = {
201218,
},
["Garra aplastante"] = {
201219,
427670,
472544,
},
["Ataque sangriento"] = {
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
["Hibernating Growth Timer"] = {
201230,
},
["Patadas giratorias"] = {
201233,
},
["Dejar mensaje"] = {
201234,
},
["Don de la naturaleza"] = {
201236,
424997,
425397,
426983,
426984,
426985,
},
["Bomba ardilla de elementium"] = {
201240,
201241,
201243,
},
["Yelmo de elfo de la noche ancestral"] = {
201244,
},
["Descarga acuática fétida"] = {
201245,
},
["Chorro pestilente"] = {
201246,
201247,
},
["Azote Brul"] = {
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
["Sombras colapsadas"] = {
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
["Artefactos 7.0 - Caballero de la Muerte"] = {
201261,
226528,
},
["Señor vil encadenado"] = {
201262,
},
["Desarmando..."] = {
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
["Bomba de sangre"] = {
201272,
201273,
254153,
254154,
1275964,
1302085,
1308982,
},
["Carta destrozada"] = {
201275,
201292,
},
["Nunca dejes a un caballero atrás"] = {
201277,
},
["Crédito por matar: Oleada de \"Un viaje desesperado\" 3"] = {
201280,
},
["Venado petrasta"] = {
201284,
},
["Oso pelofirme"] = {
201285,
},
["¡Explosión!"] = {
201291,
394675,
423629,
462877,
464682,
1273102,
1273141,
1273305,
1273306,
1315489,
},
["Detonación acuosa"] = {
201293,
},
["Misil rompeniebla"] = {
201294,
},
["Invocar murciélago vil chirriante"] = {
201296,
},
["Bomba ardilla bomba"] = {
201302,
201303,
201305,
201311,
201313,
201443,
},
["Invocar fragmento Rogg"] = {
201307,
},
["Aullido de las profundidades"] = {
201309,
},
["Digna"] = {
201314,
},
["Transformación: Merodeador de la montaña"] = {
201316,
},
["Escena de revelación de jefe: Sacerdote de las Sombras"] = {
201321,
},
["Cancelar/Completar escena - Revelación de jefe Sacerdote de las Sombras"] = {
201322,
},
["Activar puerta secreta"] = {
201324,
209893,
},
["Fingir muerte permanente (engendro, imposible de rastrear, no aturde)"] = {
201326,
},
["Beneficio de bonificación de tormenta"] = {
201327,
},
["Promesa de sangre"] = {
201340,
201342,
201374,
202351,
202352,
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
},
["Cohetes de gallinero"] = {
201356,
201384,
201385,
201386,
201387,
},
["Doble dragón"] = {
201357,
},
["Portal de nato nocturno"] = {
201358,
210559,
},
["Mordedura de almanegra"] = {
201361,
},
["Drenaje de las almas oscuras"] = {
201365,
},
["Transformación: Venado petrasta"] = {
201366,
},
["Transformación: Oso pelofirme"] = {
201367,
},
["Gallina cohete concentrada"] = {
201369,
201377,
},
["Sentencia divina"] = {
201371,
201378,
271581,
448515,
},
["Portal de invocación - Magus Solmira"] = {
201373,
},
["Alimentando basiliscos"] = {
201383,
},
["Pollo cohete de torio"] = {
201392,
201393,
},
["Visual de portal de invocación de Niskara"] = {
201398,
},
["Inferno aterrador"] = {
201399,
201400,
315252,
315258,
316913,
},
["Demonicidio"] = {
201404,
201405,
201407,
226842,
255653,
473355,
},
["Mirada del vacío"] = {
201409,
201410,
},
["Detener a Oculeth"] = {
201412,
},
["Pata con sal y pimienta"] = {
201413,
201524,
201544,
},
["Baluarte de pureza"] = {
201414,
202052,
},
["Prototipo X "] = {
201415,
},
["Exceso de energía"] = {
201416,
294096,
1254596,
1292280,
1297959,
1297960,
1297965,
},
["Rendición del ángel del llanto"] = {
201417,
},
["Mano vil cosmética con sonido"] = {
201418,
},
["Vendaval lacrimoso"] = {
201419,
},
["Cosechador de almas"] = {
201424,
218615,
},
["Desgarre demoníaco"] = {
201429,
},
["Bomba ardilla de elementium sobrecargada."] = {
201432,
201433,
},
["Hender pluma"] = {
201437,
},
["Gallina cohete de torio reforzada"] = {
201438,
201439,
},
["Toxina anuladora"] = {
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
["Cólera demoníaca"] = {
201458,
},
["Conocimiento Illidari"] = {
201459,
389696,
},
["Demonios liberados"] = {
201460,
},
["Saludos piratas"] = {
201461,
201462,
},
["Furia del Falsario"] = {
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
["Festín con las almas"] = {
201468,
},
["Velocidad demoniaca"] = {
201469,
},
["Demonios internos"] = {
201471,
202387,
202388,
267216,
279917,
337548,
337549,
337550,
},
["Cólera de los Illidari"] = {
201472,
217060,
217070,
226948,
},
["Angustia del Falsario"] = {
201473,
},
["Leven anclas"] = {
201474,
201475,
202180,
206911,
206917,
},
["Peste fétida"] = {
201476,
201477,
},
["Toxina parasitaria"] = {
201485,
201487,
},
["Invasión parasitaria"] = {
201486,
},
["Corte lacrimógeno"] = {
201490,
316621,
},
["Vesania de Maleficia"] = {
201491,
208114,
},
["Recoagulando"] = {
201495,
202265,
},
["Branquiamusgo frito"] = {
201496,
201525,
201545,
},
["Rayatormenta al escabeche"] = {
201497,
201526,
201546,
},
["Faronaar efervescente"] = {
201498,
201527,
201547,
},
["Asado de costilla condimentado"] = {
201499,
201528,
201548,
},
["Costillas a la barbacoa ley"] = {
201500,
201529,
201549,
},
["Cocido de Suramar"] = {
201501,
201530,
201550,
},
["Barracuda Mrglgagh"] = {
201502,
201531,
201551,
},
["Rayatormenta con aroma de koi"] = {
201503,
201532,
201552,
},
["Salmón al estilo drogbar"] = {
201504,
201533,
201553,
},
["El magister hambriento"] = {
201505,
201534,
201554,
},
["Ensalada azshari"] = {
201506,
201535,
201555,
},
["Plato de delicia nato nocturno"] = {
201507,
201536,
201556,
},
["Plato de pescado rebosado en semillas"] = {
201508,
201537,
201557,
},
["Wisp Area Trigger"] = {
201509,
},
["Wisp Effect"] = {
201510,
},
["Pezbrul especial"] = {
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
["Cacería oscura"] = {
201517,
201564,
201595,
},
["Expandir"] = {
201518,
},
["Asalto desintegrador"] = {
201519,
},
["Madre del cubil"] = {
201522,
236180,
236181,
},
["Mugre giratoria"] = {
201566,
201567,
},
["Vomito coagulante"] = {
201569,
201571,
201592,
201598,
201624,
},
["Establecer la salud en 25% con Ánima mortal (engendro)"] = {
201570,
},
["Ira de Maleficia"] = {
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
["Corte cáustico"] = {
201574,
},
["Conversation - Revil Escort"] = {
201575,
201576,
201577,
202016,
},
["Aura cosmética - Visual de guja de guerra"] = {
201578,
},
["Corrupción arcana"] = {
201579,
},
["Haz turbo de mega miniaturización"] = {
201581,
},
["Aplicando el bálsamo de viento de las hojas"] = {
201583,
},
["Esquema: Martillo automático"] = {
201584,
},
["Esquema: Armatestas"] = {
201585,
},
["Esquema: Dispensador de balas desplegable"] = {
201587,
},
["Esquema: Carga de pólvora"] = {
201588,
},
["Esquema: Batería de Atraquito"] = {
201590,
},
["Esquema: Módulo de Atraquito: Modo reparación"] = {
201593,
},
["Esquema: Potenciador de ambiente sónico"] = {
201596,
},
["Kill Credit: Pathfinder Linny"] = {
201601,
},
["Esquema: Generador de agujeros de gusano dentro de Dalaran"] = {
201602,
},
["Esquema: Pistola de venda de bombeo"] = {
201603,
},
["Efecto de objetivo Madre de la guarida"] = {
201604,
},
["Esquema: Módulo de Atraquito: Modo visualización de fuegos artificiales"] = {
201605,
},
["Esquema: Pistobotas"] = {
201606,
},
["Esquema: Mochila de munición"] = {
201607,
},
["Esquema: Pilón detector de errores"] = {
201608,
},
["Aliento fantasmal"] = {
201609,
201620,
204825,
},
["Esquema: Mejores armatestas"] = {
201611,
},
["Esquema: Activador"] = {
201612,
},
["Esquema: Módulo de Atraquito: Modo falla de detección"] = {
201613,
},
["Esquema: Módulo de Atraquito: Modo de combate piloteado"] = {
201614,
},
["Esquema: Tutorial de diseño de circuitos de Joyatrón"] = {
201615,
},
["Esquema: Módulo de Atraquito: modo accesorios"] = {
201616,
},
["Buscando cadáver"] = {
201621,
},
["Embate de escarcha"] = {
201625,
1249695,
},
["Destruir Sigilo de la guardia lunar"] = {
201630,
},
["Tormenta incansable"] = {
201643,
201652,
201672,
201848,
201852,
201865,
398526,
398527,
398528,
398530,
398531,
398532,
398533,
398534,
398535,
398536,
398592,
398594,
398595,
398806,
398807,
398810,
398811,
398812,
398813,
398814,
399953,
},
["Garrote de luz"] = {
201645,
},
["Explosión corrupta"] = {
201646,
201654,
201655,
201656,
201662,
},
["Nieve"] = {
201649,
1259783,
},
["Golpe maldito"] = {
201651,
293458,
},
["Llamado de facultad de Dargrul 01"] = {
201659,
},
["Llamado de facultad de Dargrul 02"] = {
201661,
},
["Llamado de facultad de Dargrul 03"] = {
201663,
},
["Llamado de facultad de Dargrul 04"] = {
201665,
},
["Llamado de facultad de Dargrul 05"] = {
201666,
},
["Activador periódico del maligno de maná"] = {
201667,
},
["Teletransporte a Niskara"] = {
201674,
201678,
210180,
},
["Ysera To Nightmare - Talking Head Periodic Trigger"] = {
201675,
},
["Tocino"] = {
201676,
},
["Caracoles a la venta"] = {
201682,
},
["Tocino crujiente"] = {
201683,
201684,
201685,
},
["Caracoles carnívoros"] = {
201687,
201688,
201689,
},
["Lanza caracola"] = {
201691,
},
["Volver a aprender misiones de minería"] = {
201696,
280519,
},
["Alquimista de Legion"] = {
201697,
},
["Encantador de Legion"] = {
201698,
},
["Herrero de Legion"] = {
201699,
},
["Ingeniero de Legion"] = {
201700,
},
["Primeros auxilios de Legion"] = {
201701,
},
["Herborista de Legion"] = {
201702,
},
["Escriba de Legion"] = {
201703,
},
["Joyero de Legion"] = {
201704,
},
["Peletero de Legion"] = {
201705,
},
["Minero de Legion"] = {
201706,
},
["Desollador de Legion"] = {
201707,
},
["Sastre de Legion"] = {
201708,
},
["Arqueología de Legion"] = {
201709,
},
["Cocinero de Legion"] = {
201710,
},
["Llaves de la Academia"] = {
201711,
201712,
},
["Champiñones a la venta"] = {
201713,
},
["¡Ñam!"] = {
201715,
1216823,
},
["Estallido de baba"] = {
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
["Invocar maligno de maná de Puestaluna"] = {
201717,
227375,
},
["Sanando al vigía frondoso"] = {
201718,
},
["Invocar montón maldito"] = {
201719,
},
["Equipamiento de explorador submarino"] = {
201720,
201721,
},
["Inmunidad al veneno"] = {
201723,
},
["Sanación de banda"] = {
201725,
},
["Alivio viridiano"] = {
201726,
},
["Martillo de Khaz'goroth activado"] = {
201727,
},
["Lágrimas de Elune activadas"] = {
201728,
},
["Oh, oh..."] = {
201729,
201751,
},
["Égida de Aggramar activada"] = {
201730,
},
["Maretista de Golganneth activada"] = {
201731,
},
["Grito huracanado"] = {
201736,
201954,
},
["Trampa para el alma"] = {
201737,
201739,
1293100,
},
["Boya remolcadora"] = {
201741,
231338,
},
["Ritual de vómito de huesos"] = {
201743,
201744,
},
["Alcance del arma"] = {
201746,
},
["Miedo ciego"] = {
201747,
},
["Cráneo del ritual"] = {
201748,
},
["Canalización con espada"] = {
201750,
},
["Champiñón hipnotizante"] = {
201755,
},
["Tallo de gusano"] = {
201757,
},
["Marca de los jinetes oscuros"] = {
201763,
},
["Champiñón para la psique"] = {
201766,
},
["Sombrero verde"] = {
201767,
},
["Recolección de kodos"] = {
201768,
},
["Alcance de Incapacitar"] = {
201769,
},
["Toma la espada"] = {
201775,
201776,
201777,
201778,
},
["Bola de fuego"] = {
201779,
231317,
236165,
239513,
245129,
245200,
245317,
251742,
253598,
255886,
256095,
262006,
262509,
270246,
271452,
274471,
277015,
279146,
279547,
282036,
282459,
283953,
284363,
284421,
284723,
288710,
288814,
294109,
294437,
294876,
296037,
314662,
315939,
318120,
329420,
338914,
339226,
343194,
361058,
361392,
371313,
376862,
376863,
381427,
387052,
389239,
390983,
410520,
410664,
411628,
411629,
413670,
413872,
414620,
414623,
414867,
417030,
420542,
420547,
424421,
427469,
427858,
432114,
434485,
437708,
437710,
448429,
450866,
462785,
1220558,
1239388,
1257598,
1277468,
1277469,
1289087,
1289088,
1298753,
1298754,
1298792,
1303839,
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
["Golpes pesados"] = {
201787,
205003,
232054,
},
["Conversation - Death of the Deacon"] = {
201791,
},
["Revelación de Almirante del terror Eliza"] = {
201794,
},
["Temblor de cámara - Grande"] = {
201795,
201797,
209055,
},
["Champiñón de tallo corto"] = {
201798,
},
["Champiñón de sombrero gigante"] = {
201799,
},
["Hongo pétreo"] = {
201800,
},
["Hongo tallo de gusano"] = {
201801,
201802,
},
["Hongo flotante"] = {
201803,
},
["Uña del pie de Skrog"] = {
201804,
202047,
},
["Baba aromática de múrloc"] = {
201805,
},
["Caracola perlada"] = {
201806,
},
["Broche de pez reina oxidado"] = {
201807,
},
["Espina podrida"] = {
201808,
202082,
},
["El maullido del gato"] = {
201809,
},
["Pesadilla reptanoche"] = {
201810,
},
["Cardohoja ahogado"] = {
201811,
},
["Caracol de mar fétido"] = {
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
["Sardinilla escamas de plata"] = {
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
["Golpea a un múrloc dormido"] = {
201821,
},
["Detritus demoníaco"] = {
201822,
},
["Cebo de pez hacha"] = {
201823,
},
["Tiburón aturdido y enojado"] = {
201824,
},
["Grasa de ballena podrida"] = {
201825,
},
["Hacha encantada"] = {
201827,
},
["Filoscuro maldito"] = {
201830,
},
["Guadaña fantasma"] = {
201831,
201833,
201947,
201984,
224724,
},
["Maldición de aislamiento"] = {
201839,
201842,
225568,
},
["Esqueleto en una bolsa"] = {
201840,
201843,
},
["Gestación rápida de crías"] = {
201844,
},
["Forzatormenta"] = {
201845,
201846,
276726,
386694,
387261,
387269,
387333,
388691,
388762,
396158,
399054,
466486,
},
["Artefacto falso de engendro"] = {
201849,
},
["Retiro del Señor demoníaco"] = {
201855,
},
["Bombardeo de Velasangre"] = {
201856,
201860,
201871,
201906,
201907,
201908,
},
["Visual de portal de teletransporte"] = {
201859,
},
["Alma oscurecida"] = {
201862,
206651,
209158,
222207,
222209,
222222,
440042,
441572,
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
["Momento tempestuoso"] = {
201874,
201876,
},
["Pesca de pez reina maldito"] = {
201880,
201921,
201927,
},
["Pesca de perca branquiamusgo"] = {
201881,
201922,
},
["Pesca de salmón de Altamontaña"] = {
201882,
201923,
201929,
},
["Pesca de rayatormenta"] = {
201883,
201924,
201930,
},
["Pesca de koi de escamas rúnicas"] = {
201884,
201925,
201931,
},
["Pesca de barracuda negra"] = {
201887,
201926,
201932,
},
["Estado de Señuelo de las Sombras"] = {
201888,
},
["Esporas de algas"] = {
201890,
201895,
},
["Corriente submarina"] = {
201891,
216426,
216438,
363768,
363769,
363770,
382194,
383235,
},
["Canal salobre"] = {
201893,
},
["Familiar salvaje - NYI"] = {
201894,
},
["Llamado de las profundidades"] = {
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
369605,
},
["Cosmetic - Artifact Soul Attack"] = {
201899,
},
["Mano ardiente"] = {
201900,
215785,
},
["Disparo abrasador"] = {
201902,
203948,
220080,
220086,
220088,
383670,
383671,
393974,
},
["¡Aplastar!"] = {
201903,
299182,
333679,
333682,
333687,
432474,
432480,
433708,
444349,
1251018,
},
["Drenaje tétrico"] = {
201904,
202747,
245442,
},
["Drenaje tétrico 2"] = {
201905,
},
["Guerrero totémico - NYI"] = {
201911,
},
["Conversation - Death to Zakajz"] = {
201917,
},
["Pesca de perca branquimusgo"] = {
201928,
},
["Curador de basilisco"] = {
201936,
},
["Carne de basilisco"] = {
201937,
},
["Rugido del protector"] = {
201939,
201940,
},
["Visión de engendro saboteador"] = {
201942,
},
["Más suerte la próxima"] = {
201943,
},
["Tensión en la superficie"] = {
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
["Senda de la platija"] = {
201952,
216425,
},
["Montículo de carne fresca"] = {
201958,
},
["Prototipo de armatesta de Cierrasílex"] = {
201963,
},
["Reactivación"] = {
201976,
237220,
397702,
},
["Gafas de armatesta"] = {
201979,
},
["Jarra llena de moco"] = {
201980,
201999,
},
["Cancelar aura - Gafas de armatesta"] = {
201982,
},
["Palidez cadavérica"] = {
201995,
213726,
},
["Llamar observador"] = {
201996,
},
["Ofrenda de los malditos"] = {
201997,
201998,
},
["Festerface Aggro VO"] = {
202000,
},
["Manos contaminadas"] = {
202001,
},
["Conjunto de arañas"] = {
202008,
202009,
202010,
},
["Cosmetic - Holy Wards"] = {
202014,
202015,
},
["Depredador"] = {
202021,
260257,
421693,
422137,
430664,
449864,
},
["Jarra grande de arañas"] = {
202027,
},
["Enviar evento y cancelar aura"] = {
202029,
},
["Habilidad de pesca"] = {
202030,
456078,
1258847,
1258989,
1290196,
},
["Dientes de sable"] = {
202031,
391722,
},
["Heridas dentadas"] = {
202032,
1265044,
},
["Establecer salud en 10%"] = {
202035,
1224715,
},
["Halls of Valor Scenario Start Conversation"] = {
202036,
},
["Destruyendo escrito"] = {
202038,
},
["Los Filos del Terror"] = {
202040,
202049,
202182,
202183,
224571,
224582,
232684,
},
["Protector de la manada"] = {
202043,
378986,
378987,
395336,
400202,
400204,
},
["Invocar al mensajero del sacerdote"] = {
202051,
226409,
226412,
},
["Cosmetic - Holy Precast and Holy Flash Cast"] = {
202053,
},
["Bendición de los múrloc"] = {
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
["Vientos frígidos"] = {
202062,
235224,
},
["Destruyendo portal de la Legión"] = {
202064,
221472,
224094,
224095,
224096,
},
["Bendición de los Cardohoja"] = {
202067,
},
["Gestar huevos"] = {
202069,
},
["Laceraciones profundas"] = {
202070,
},
["Golpe huesudo"] = {
202071,
208139,
},
["Tibia"] = {
202072,
208140,
},
["Destrozar con furia"] = {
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
["Disfraz02"] = {
202096,
},
["Soltar pez"] = {
202097,
202103,
214112,
},
["Soltando pez"] = {
202099,
},
["Senda de Cuenca del Río"] = {
202106,
},
["Cervecería pequeña"] = {
202107,
},
["Invocar a Faol en Tirisfal"] = {
202109,
202112,
},
["Desgarre vil"] = {
202111,
202114,
202610,
216950,
},
["Mephistos 1"] = {
202116,
},
["Mephistos 2"] = {
202117,
},
["Mephistos 3"] = {
202118,
},
["Bastillax 4"] = {
202119,
},
["Carga de Nube de hipnosis"] = {
202121,
},
["Residuos calientes"] = {
202126,
202127,
202274,
410346,
410364,
},
["Segar el alma"] = {
202128,
202177,
},
["Disfraz Drog"] = {
202129,
},
["Mosca voraz"] = {
202130,
202132,
},
["Pesca con mosca voraz"] = {
202131,
},
["Metamorfosis aterradora"] = {
202135,
220841,
},
["Sello de silencio"] = {
202137,
204490,
207682,
},
["Sello de cadenas"] = {
202138,
204834,
204843,
207665,
208673,
208674,
},
["Sello de miseria"] = {
202140,
207684,
207685,
208714,
},
["Derretir carámbanos"] = {
202141,
},
["Energizar [DNT]"] = {
202143,
205272,
},
["Activar: Mal'kess asesinado"] = {
202144,
},
["Energía vacía [DNT]"] = {
202146,
205270,
205283,
},
["Gracia de los nato nocturno"] = {
202148,
},
["Doug Test - Frontal Cone AOE Blizzard"] = {
202150,
},
["Invocar: Brandolf a Jarl"] = {
202151,
},
["Conversación de Hymdall derrotado"] = {
202152,
},
["Odyn VO - Introducción de terreno de caza"] = {
202153,
},
["Relleno vil"] = {
202154,
},
["Corrosivo"] = {
202158,
1289611,
},
["Odyn VO - Fenryr y Hymdall derrotados"] = {
202159,
},
["Impedir daño"] = {
202162,
},
["Zancada elástica"] = {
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
["Disparado"] = {
202169,
215478,
},
["Hechizo de criterio de Invasión de la Legión (pequeño)"] = {
202170,
},
["Cancelar Hechizo de criterio de Invasión de la Legión (pequeño)"] = {
202172,
},
["Azote de Goliat"] = {
202173,
202323,
},
["Reiniciar misiones de invasión (pequeño)"] = {
202176,
},
["Raja de apocalipsis"] = {
202179,
},
["Kill Credit: Toryl encontrada"] = {
202186,
},
["Lanza rompegigantes"] = {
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
["Hunter Summon Basilisk"] = {
202203,
},
["Bombardeo aterrador"] = {
202210,
202211,
202215,
},
["Cosmetic - Purple Cat Mark State (5.00)"] = {
202212,
},
["Players Cast VO Spell"] = {
202213,
},
["Cielo"] = {
202216,
207069,
280528,
281433,
},
["Golpe a la mandíbula"] = {
202217,
221380,
},
["Kill Credit: Toryl encontrada (lista de amenaza)"] = {
202219,
},
["Transformación de Toryl"] = {
202221,
202865,
},
["Garras enredadoras"] = {
202226,
},
["Kill Credit: Toryl encontrada (lista de amenaza de aura)"] = {
202234,
},
["Caracol de carrera premiado"] = {
202241,
},
["Mordida venenosa"] = {
202245,
},
["Conversation - Returned With Artifact"] = {
202250,
},
["Vivificado"] = {
202251,
},
["Cólera del destripador de gigantes"] = {
202258,
},
["Deformar daga"] = {
202260,
},
["Rastro de polvo estelar"] = {
202263,
},
["Aliento incendiario"] = {
202272,
},
["Cólera Sagrada <NYI>"] = {
202275,
},
["Eliminar aura de Calder"] = {
202276,
},
["Rastro de fuego fatuo"] = {
202279,
},
["Invocar a Eynar"] = {
202281,
202549,
},
["Eliminar aura de Eynar"] = {
202282,
},
["Conversation - Revil Intro"] = {
202283,
},
["Jarra de hidromiel"] = {
202284,
202285,
202287,
202298,
},
["Pasiva de revestimiento de bastón de maestro cervecero"] = {
202286,
},
["Furia renovada"] = {
202288,
202289,
},
["Bola de fuego vil"] = {
202295,
235726,
237746,
238984,
239500,
242029,
242385,
242990,
252606,
252614,
253609,
257802,
374743,
423413,
},
["Intrépido"] = {
202297,
222040,
},
["Plumas filosas"] = {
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
["Hipergolpemático de marca definitiva III"] = {
202310,
},
["Destrucción de escudo"] = {
202312,
},
["Pluma congelada"] = {
202313,
},
["Fervor de batalla"] = {
202316,
316045,
1243871,
1246780,
1295735,
},
["Hexagotamiento"] = {
202318,
},
["Muertos resucitados"] = {
202319,
202326,
202330,
202333,
202413,
227659,
},
["Teletransporte: Salón de la orden de los sacerdotes"] = {
202324,
},
["Diversión de Molino"] = {
202329,
},
["Larry Test"] = {
202334,
202336,
235545,
},
["Barril doble"] = {
202335,
202346,
},
["Espinas enterradas"] = {
202337,
},
["Señor de las estrellas"] = {
202345,
279709,
},
["Bengala estelar"] = {
202347,
212463,
366653,
1223418,
1223420,
},
["Investigación culinaria: pierna magra"] = {
202349,
},
["Balance de la naturaleza - NYI"] = {
202356,
},
["Tormenta cristalina"] = {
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
["Cancelar bendición de Odyn"] = {
202366,
225585,
},
["Poderosa Patada del Buey"] = {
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
["El lado oscuro de la luna"] = {
202384,
213062,
213063,
227688,
227689,
227690,
227691,
227692,
},
["Soy Sheilun, Bastón de la Niebla"] = {
202385,
},
["Brillo del crepúsculo"] = {
202386,
310741,
},
["Fuego del cruzado"] = {
202390,
},
["Destruir grilletes"] = {
202391,
},
["Mejora 2.0 - Teletransporte dentro del calabozo"] = {
202392,
},
["Inspiración de Brandolf"] = {
202393,
},
["Investigación culinaria: huevo de ave silvestre"] = {
202395,
},
["Investigación culinaria: costillas de sabor fuerte"] = {
202396,
},
["Investigación culinaria: filete de oso graso"] = {
202397,
},
["Investigación culinaria: sangre ley"] = {
202398,
},
["Investigación culinaria: pez reina maldito"] = {
202399,
},
["Investigación culinaria: perca branquiamusgo"] = {
202400,
},
["Cooking Research - Highmountain Salmon"] = {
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
["Investigación culinaria: bloque de tocino"] = {
202405,
},
["Viajar al Arrecife anochecedor"] = {
202407,
},
["Té de remedio"] = {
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
["Mod escama 150%"] = {
202427,
},
["Contrarrestar magia"] = {
202428,
353502,
353503,
},
["Katarine a Brandolf"] = {
202429,
},
["Balance de la naturaleza"] = {
202430,
279649,
279652,
},
["Comer palomitas de maíz"] = {
202432,
},
["Guadaña de las estrellas"] = {
202433,
},
["Recuperando a Sheilun, Bastón de la Niebla"] = {
202435,
202436,
202437,
202438,
},
["Vínculo de Sashj'tar"] = {
202450,
},
["Vínculo de Sashj'tar destruido"] = {
202452,
},
["Efecto de salpicadura"] = {
202456,
},
["Formación de orden de Sacerdotes"] = {
202457,
},
["Fjolrik a Brandolf"] = {
202459,
},
["Fortuna invertida"] = {
202460,
202468,
216913,
216915,
},
["Filos malditos"] = {
202463,
},
["Poderío"] = {
202464,
269670,
371854,
460191,
1246347,
},
["Quemaduras de Fuego solar"] = {
202466,
},
["Efecto de aparición de Laith"] = {
202467,
},
["Criteria - Complete Criteria Dummy"] = {
202469,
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
["Supuración ardiente"] = {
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
["Teletransporte: Formación posorden"] = {
202491,
},
["Zascandil"] = {
202493,
220968,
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
["Bailarín de acero"] = {
202507,
},
["La siega"] = {
202509,
202511,
391760,
},
["Invocar a Nomi"] = {
202510,
},
["Invocar escarabajo supurante"] = {
202513,
202526,
},
["Sed del destino"] = {
202514,
},
["Alejándolo"] = {
202515,
},
["Golpes de fortuna"] = {
202521,
},
["Pistolero"] = {
202522,
},
["Brisa refrescante"] = {
202523,
353508,
353509,
353557,
},
["Portador del destino"] = {
202524,
},
["Golpes de la fortuna"] = {
202530,
},
["Caparazón fantasma"] = {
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
["Activador de líneas aleatorias de Toryl"] = {
202546,
},
["Evento de líneas aleatorias de Toryl"] = {
202547,
},
["Aplicando vendaje"] = {
202550,
261622,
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
["Comunión con la naturaleza"] = {
202556,
},
["Crédito Aguas oscuras"] = {
202558,
},
["Plato frío"] = {
202560,
1234772,
},
["Rendirse, jamás"] = {
202561,
279996,
},
["Aparecer cadáver"] = {
202564,
202565,
},
["Visión penetrante"] = {
202568,
},
["Venganza: Revancha"] = {
202573,
},
["Venganza: Ignorar dolor"] = {
202574,
},
["Domo de niebla"] = {
202577,
205655,
},
["Bebiendo jarabe de caminante del mar"] = {
202578,
},
["Investigación culinaria: tiras de caballa seca"] = {
202580,
},
["Arrastrando proa de Forgalash"] = {
202582,
},
["Invocar: Proa de Forgalash"] = {
202584,
},
["Armadura de escamas de dragón"] = {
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
["Comercial"] = {
202595,
},
["Aliento de Llama vil"] = {
202598,
},
["A la refriega"] = {
202602,
202603,
232342,
235105,
240256,
288281,
288524,
},
["Teletransporte: núcleo"] = {
202605,
224236,
232241,
263029,
},
["Éter forzoso"] = {
202611,
},
["Esquema: módulo de atraquito"] = {
202616,
},
["[DND]Boost 2.0 - Target Dummy NPC Pointer"] = {
202617,
},
["Clarividencia: conversación"] = {
202620,
},
["Jaula del Carcelero"] = {
202621,
357358,
357363,
},
["Encarcelamiento"] = {
202622,
202625,
363886,
},
["Hacia los cielos - Abandonar"] = {
202629,
202630,
202632,
},
["¡Asustado!"] = {
202637,
},
["Invocar a Ohn'ahra"] = {
202640,
},
["Crédito - Portal de Karazhan"] = {
202641,
},
["Cabeza parlante de Oculeth 08"] = {
202643,
},
["Conversation: Poachers 03"] = {
202985,
},
["Prototipo de pistola de venda de bombeo - Efecto de sanación"] = {
202647,
},
["Prototipo de pistola de venda de bombeo - versión 1"] = {
202649,
},
["Barrido de las Sombras"] = {
202650,
202677,
202682,
202694,
},
["Prototipo de pistola de venda de bombeo - versión 2"] = {
202651,
},
["Beso del vampiro"] = {
202652,
202676,
202766,
215206,
},
["Calibrar arma"] = {
202653,
202655,
},
["Prototipo de pistola de venda de bombeo - Versión 3"] = {
202657,
},
["Enjambre de sangre"] = {
202659,
202785,
202944,
202947,
203364,
},
["Teletransporte: Ruinas de Elune'eth"] = {
202664,
},
["Maldición de los Filos del Terror"] = {
202665,
202668,
202669,
208245,
214862,
},
["Conversión del Dios del vacío"] = {
202678,
},
["Visual de engendro"] = {
202679,
254267,
254273,
349138,
},
["Cabeza de Hidra"] = {
202680,
202681,
},
["Resolución del héroe"] = {
202685,
419265,
},
["Prototipo de pistola de venda de bombeo - Refugio"] = {
202686,
},
["Rejuvenecimiento oscuro"] = {
202691,
},
["Aura de arma de vendas"] = {
202692,
},
["Invocar al Cometa de Tak-Tak (Gesta TO)"] = {
202693,
},
["Invocar al buscador de hechizos"] = {
202696,
},
["Aura de prueba del buscador de hechizos"] = {
202699,
},
["Consagración profanada"] = {
202703,
202704,
239008,
239010,
},
["Destino de los Filos del Terror"] = {
202710,
202732,
},
["Fortuna de los Filos del Terror"] = {
202712,
202730,
},
["Crédito por matar: Tramo final de \"Un viaje desesperado\""] = {
202720,
},
["Estado resplandeciente"] = {
202722,
204258,
},
["Activador de Katarine"] = {
202723,
},
["Activador de Fjolrik"] = {
202724,
},
["Activador de Stokalfr"] = {
202725,
},
["Podredumbre y marchitamiento"] = {
202727,
343713,
},
["Muerto andante"] = {
202731,
212610,
},
["Una oferta que no pueden rechazar"] = {
202734,
202735,
},
["Burbuja de aire de baba"] = {
202736,
},
["Bendición de An'she"] = {
202739,
445200,
445206,
},
["Aura de prueba del buscador de hechizos 2"] = {
202741,
},
["Viajar a Pandaria en cometa"] = {
202742,
224985,
},
["Fortaleza maldita"] = {
202744,
202745,
},
["Tácticas de supervivencia"] = {
202746,
202748,
},
["Barra de hechizo de Drenaje oscuro de dios del vacío"] = {
202749,
204919,
},
["Piedra del Patriarca"] = {
202750,
},
["Enseñar ruta de taxi hacia el Recinto de los cazadores"] = {
202752,
},
["Espada oculta"] = {
202753,
202754,
},
["Asignar barra de hechizos de sacerdote"] = {
202756,
},
["Aura de prueba del buscador de hechizos 3"] = {
202759,
},
["Aura de prueba del buscador de hechizos 4"] = {
202760,
},
["Añublo de Alma en pena"] = {
202761,
202762,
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
["Golpesombras"] = {
202778,
202784,
202801,
},
["Esencia de la princesa de sangre"] = {
202779,
202781,
202810,
232617,
},
["Invocar objetivo de Haz de láser"] = {
202780,
},
["Arnés de basilisco"] = {
202786,
},
["Anulación de Luna nueva"] = {
202787,
274295,
373256,
},
["Anulación de Medialuna"] = {
202788,
274297,
373259,
},
["Anulación de Luna llena"] = {
202789,
},
["Golpes precipitantes"] = {
202790,
390772,
},
["Efecto de carga de Golpes precipitantes"] = {
202794,
},
["Princesa de sangre - Hazme Control mental"] = {
202798,
},
["Brul-loquiando"] = {
202806,
},
["Gorelix habla"] = {
202807,
202884,
203301,
203302,
},
["Vitalidad primigenia"] = {
202808,
202812,
},
["Miko Kakador"] = {
202811,
202813,
},
["Rejuvenecimiento profundo"] = {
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
["Portal periódico élite"] = {
202827,
},
["Invocar cometa de Tak-Tak (DESDE gesta)"] = {
202828,
},
["Preparar gesta de Apocalipsis"] = {
202830,
},
["Viajar a la Tortuga en cometa"] = {
202831,
},
["Sombras profundas"] = {
202832,
228668,
},
["Puede lanzar hechizo de ritual"] = {
202835,
204544,
},
["Red cadáver de terciopelo"] = {
202836,
202838,
},
["Aliento de Stellagosa"] = {
202840,
202841,
202845,
},
["Inervación rápida"] = {
202842,
202890,
},
["Sangre por sangre"] = {
202846,
233411,
356450,
356456,
},
["Impulso del draco abisal"] = {
202847,
},
["Trabuco"] = {
202848,
202895,
202897,
},
["Prototipo de Pistobotas"] = {
202851,
},
["Venda de filoseda"] = {
202853,
202855,
202857,
},
["Astilla de filoseda"] = {
202854,
202856,
202858,
},
["Invocar demonio inferior"] = {
202860,
224475,
233304,
},
["Agostador vil"] = {
202861,
},
["Invierno repentino"] = {
202864,
},
["Introducción de conversación de Xavius"] = {
202867,
},
["Invocar tiestocólera"] = {
202868,
204769,
},
["Invocar acechador vil"] = {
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
},
["Oleada ley"] = {
202874,
202879,
},
["Evento del ritual del sacerdote"] = {
202881,
},
["Conversación de jefe 1"] = {
202882,
},
["Conversación de jefe 2"] = {
202883,
},
["Habla demoniaco"] = {
202885,
},
["Baluarte del Rompetormentas"] = {
202889,
202891,
},
["Yang's Test Spell 01"] = {
202892,
},
["Bendición de Uriah"] = {
202898,
202899,
},
["Guía de Navarrogg"] = {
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
["Marcabaja rasurada"] = {
202921,
},
["Inicia conversación"] = {
202923,
202938,
1265905,
},
["Prelanzamiento de Xavius"] = {
202924,
},
["Disminuido"] = {
202925,
202981,
290556,
},
["Lanzamiento de IA - Lanzamiento de jugador - Marcabaja rasurada"] = {
202926,
},
["Deflagración vil aleatoria"] = {
202927,
},
["Copiando esquema"] = {
202929,
},
["Lanzamiento de IA - Lanzamiento de jugador - Copiar cabeza"] = {
202930,
},
["Conversation: Poachers 01"] = {
202931,
},
["Portando arpón de Sashj'tar"] = {
202932,
},
["Activador de área de PNJ genérico de mundo - Por jugador - Act. general propio 1 - 120s Personal C/D"] = {
202935,
},
["Invocar demonios inferiores"] = {
202936,
224480,
233305,
},
["Locura lunar"] = {
202937,
},
["Conversation: Poachers 02"] = {
202939,
},
["Luna y estrellas"] = {
202940,
202941,
233750,
233756,
234084,
},
["Entrega un tiestocólera"] = {
202943,
},
["Crédito por muerte: Promoción de sacerdote"] = {
202945,
},
["Son legión: Explosión vil estabilizadora"] = {
202948,
},
["Son legión: Explosión vil de Cosechadora de almas"] = {
202951,
},
["Efectos de Aparecer vil"] = {
202952,
},
["Invocar Esclavo múrloc"] = {
202954,
219344,
221398,
},
["Aliento infestado"] = {
202968,
202977,
202978,
204163,
},
["Bomba de fuerza"] = {
202974,
202975,
},
["Invocar lenguavermis"] = {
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
["Agarre vital de Faol"] = {
202982,
},
["Conversation: Poachers 04"] = {
202986,
},
["Conversation: Poachers 05"] = {
202987,
},
["Conversation: Poachers 06"] = {
202988,
},
["Invocar a un mo'arg"] = {
202989,
202994,
},
["Conversation: Poachers 07"] = {
202990,
},
["Conversation: Poachers 08"] = {
202991,
},
["Hippogryph Drop Dummy"] = {
202992,
},
["Cosmetic - Chains v2 (Left Hand --> Right Foot)"] = {
202993,
},
["Poder de Goldrinn"] = {
202996,
394046,
},
["Erradicación arcana"] = {
202998,
210025,
},
["BlizzCon 15: Haz ocular para Gary"] = {
202999,
},
["Colmillo de Goldrinn"] = {
203001,
394047,
},
["Espíritu de Goldrinn"] = {
203002,
204628,
},
["Mundo de oscuridad"] = {
203007,
},
["Rescatar renacuajo"] = {
203008,
203009,
},
["Potenciar 2.0 - Enviar evento - Oleada de engendros 2"] = {
203010,
},
["Separación arcana"] = {
203011,
210026,
},
["Potenciar 2.0 - Enviar evento - Oleada de engendros 3"] = {
203012,
},
["Potenciar 2.0 - Enviar evento - Oleada de engendros 4"] = {
203013,
},
["Mejora 2.0 [Mago] - Desafío final - Saludar 2 - Iniciar conversación"] = {
203015,
},
["Mejora 2.0 [Mago] - Desafío final - Saludar 3 - Iniciar conversación"] = {
203016,
},
["Mejora 2.0 [Mago] - Desafío final - Saludar 4 - Iniciar conversación"] = {
203017,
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
["Disparo de balista de Sashj'tar"] = {
203021,
},
["Aparecer Bailarín de espadas (B)"] = {
203022,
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
["Lanzamiento inverso de silla de montar 1 1 Personalizado"] = {
203031,
},
["Montar sobre vehículo personalizado"] = {
203032,
},
["Invocar hipogrifo que se puede montar"] = {
203034,
222257,
222258,
222259,
222260,
},
["Mejora 2.0 - Punto de efecto de diablillo engendro"] = {
203042,
},
["Stokalfr a Brandolf"] = {
203043,
},
["Suelo infestado"] = {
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
["Marca a esclavos para el escape"] = {
203047,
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
1223513,
},
["Archaeology Trap - Highmountain Tauren"] = {
203082,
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
["Mejora 2.0 - Aura general"] = {
203089,
},
["Disparo expandido"] = {
203092,
},
["Desaparecer torretas personales"] = {
203093,
},
["Invocar espíritu tauren enfadado"] = {
203094,
},
["Pestuco"] = {
203095,
203096,
203097,
203535,
203536,
},
["Trampa arqueológica - Altonato"] = {
203098,
238530,
},
["Invocar Espíritu altonato furioso"] = {
203099,
},
["Trampa arqueológica - Demoniaco"] = {
203100,
},
["Invocar Lenguavermis coleccionista"] = {
203101,
},
["Rayo a roca de invocación"] = {
203103,
},
["Lanzar vial"] = {
203104,
211994,
306959,
},
["Haz de estación ley bajo"] = {
203106,
},
["Cuchilla cristalina"] = {
203107,
},
["Desgarro de sombra"] = {
203108,
203109,
228252,
430177,
},
["Pesadilla soporífera"] = {
203110,
210034,
},
["Aparición del jefe"] = {
203111,
},
["Prueba de polimorfia de Bruto Morag de Larry"] = {
203113,
},
["Giro crepuscular"] = {
203114,
203115,
},
["Trauma de sangre"] = {
203116,
},
["Borde crepuscular"] = {
203118,
203119,
},
["Objetivo de gran valor"] = {
203120,
260912,
351956,
},
["Chieftain Despawn"] = {
203122,
},
["Convo Aggro Line"] = {
203127,
},
["Maestría de Disparo certero"] = {
203129,
203132,
},
["Rociar y rezar"] = {
203133,
203135,
466544,
466545,
466546,
469369,
1221299,
1225930,
},
["Invocación de facultad de convo 01"] = {
203134,
},
["Conversación MC 01"] = {
203136,
},
["Conversación MC 02"] = {
203137,
},
["Conversación de Muerte"] = {
203138,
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
["Tomar el juramento de servicio"] = {
203156,
203240,
},
["Haz de cristal"] = {
203158,
},
["Aplastar conducto"] = {
203159,
},
["Conducto de cristal"] = {
203162,
},
["¡Ataque de murciélagos!"] = {
203163,
},
["¡Fijado!"] = {
203164,
445215,
},
["Invocar cazadores de demonios"] = {
203165,
203167,
203169,
203170,
},
["Cadena mortal"] = {
203173,
203174,
203203,
339973,
},
["Sucumbir"] = {
203175,
396071,
},
["Explosión acelerada"] = {
203176,
},
["Repercusiones serias"] = {
203177,
},
["Cancelar/Completar escena - Liberación de Margrave"] = {
203181,
},
["Rajado triple"] = {
203195,
},
["Descarga de aguafría"] = {
203200,
},
["Maestro de las fieras"] = {
203205,
},
["Visión de portal"] = {
203211,
203220,
203221,
203222,
203223,
},
["Caer en el anzuelo"] = {
203213,
203214,
457034,
},
["Succión del Vacío"] = {
203215,
203246,
206815,
215322,
1227310,
1247046,
1261763,
},
["Cosmetic - Earth Channel (ReadyUnarmed w/World effects)"] = {
203216,
},
["Encerrado en hielo"] = {
203218,
},
["Herida reciente"] = {
203224,
},
["Piel de dragón"] = {
203225,
},
["Intolerancia"] = {
203227,
},
["Luz de precaución"] = {
203229,
},
["Gigantes saltarines"] = {
203230,
},
["Activador de Reflejar genera proc de ira"] = {
203231,
},
["Equipo de caza"] = {
203235,
},
["Recolectando carne"] = {
203236,
},
["Enraged Darkshard Spawn Visual"] = {
203237,
},
["Garras malignas"] = {
203242,
},
["Burbujeante hasta el límite"] = {
203251,
},
["Hasta arriba de huevos"] = {
203253,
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
["Conversation - Dreadlord Fight"] = {
203262,
203265,
203417,
203420,
203421,
203422,
203424,
203444,
203446,
203488,
204489,
205514,
},
["Acelerante de llamas"] = {
203275,
203277,
203278,
453282,
453283,
},
["Piroquinesis"] = {
203283,
},
["Al aceptar: Poniendo a prueba las aguas"] = {
203287,
},
["Libera a los bebeliscos"] = {
203293,
},
["Tajo amplio"] = {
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
["Garras cortantes"] = {
203303,
203304,
220418,
222790,
},
["Invocar Lancha de Jandvik"] = {
203305,
},
["Infested Breath - Grid Test Trigger"] = {
203307,
},
["Murky atrapa un pez"] = {
203308,
203309,
},
["Invocar mur voraz"] = {
203310,
},
["Agarrar cultivo serpenteante"] = {
203311,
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
["Aparece cosecha de la nada"] = {
203322,
},
["Machaque con garrote"] = {
203323,
275882,
},
["Púa vil"] = {
203330,
203331,
203335,
203338,
243163,
248696,
248697,
248701,
248702,
1242909,
1242916,
1242973,
1242997,
1250630,
},
["Saltando"] = {
203332,
260415,
281076,
},
["Crecer y provocar 1"] = {
203334,
},
["Hielo de diamante"] = {
203340,
},
["Agarrar cosecha saltarina"] = {
203344,
},
["Barco de Jandvik: Fin de lengüeta de entrada"] = {
203345,
},
["Dummy Manafiend Interact"] = {
203347,
},
["Rugido frenético"] = {
203348,
},
["Attack and Assail Combat Aura"] = {
203349,
},
["Remove Aura: Attack and Assail"] = {
203350,
},
["Panel de control FX"] = {
203351,
},
["Invocar llamas de las Sombras"] = {
203352,
203353,
},
["Interrumpiendo el portal"] = {
203358,
},
["Marca del guardián"] = {
203363,
203390,
},
["Lodo infeccioso"] = {
203366,
},
["Invocar a Madre Matrona Malevolencia"] = {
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
["Expulsar sombras"] = {
203373,
205412,
215466,
215471,
215475,
223641,
223643,
234217,
234283,
234529,
234875,
243618,
317359,
},
["Seguidora: Emmarel Velasombra"] = {
203376,
},
["Regreso al suelo"] = {
203379,
},
["Pozo de Almas FX"] = {
203380,
},
["Chen sosteniendo un barril"] = {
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
},
["Chen sosteniendo un bastón"] = {
203386,
},
["Invocar a ayudante"] = {
203387,
203391,
203426,
203431,
203432,
203434,
203435,
},
["Usar sello"] = {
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
["Doble toque"] = {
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
["Cosmetic - Fel Meteor (KMS)"] = {
203425,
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
["Estrangular a Meryl"] = {
203440,
},
["Drog pesado"] = {
203441,
203575,
},
["Leche de mamut"] = {
203443,
},
["Mantenimiento de portal"] = {
203448,
},
["Crear disfraz"] = {
203449,
},
["Sacudida energizada"] = {
203450,
1225113,
1225125,
},
["Drog azul"] = {
203451,
},
["Corteza fortificada"] = {
203453,
203454,
},
["Activador de sangre coagulada"] = {
203456,
},
["Disipar marca"] = {
203458,
203461,
471499,
},
["Voluntad infernal"] = {
203463,
},
["Spell Seeker Portal Area Trigger Summon"] = {
203464,
},
["Persecución eterna"] = {
203467,
},
["Atisbo"] = {
203468,
354489,
354610,
},
["Congealed Blood Destruct Trigger"] = {
203469,
},
["Lanzamiento inverso de Montar sobre vehículo (HC) en creador de demonios"] = {
203470,
},
["Congealed Blood Destruct Effect"] = {
203471,
},
["Invocar colega de tragos"] = {
203472,
},
["Summon Portal Bunny"] = {
203473,
},
["Meldir"] = {
203474,
},
["Llave recogida"] = {
203475,
},
["Ash'alah Kill Credit"] = {
203476,
},
["Invocar a Tyrande"] = {
203477,
},
["Invocar piedra angular"] = {
203481,
},
["Control de la misión FX"] = {
203483,
},
["Drog bajo en calorías"] = {
203491,
},
["Potenciar al gigante de mar"] = {
203492,
},
["Trampa de osos"] = {
203493,
203494,
},
["Kill Credit: Primal Payback"] = {
203496,
},
["Jarra de drog"] = {
203501,
},
["Ping Communication Orb"] = {
203502,
203503,
},
["Invocar a Aegira"] = {
203504,
},
["Cambiar impacto"] = {
203506,
},
["Brebaje de tormenta amargo"] = {
203507,
},
["Brebaje de tormenta suave"] = {
203508,
},
["Brebaje de tormenta ardiente"] = {
203510,
},
["Fruta móvil"] = {
203511,
},
["Protectores demoníacos"] = {
203513,
278386,
320381,
320382,
1227146,
1227161,
1277736,
},
["Prueba el brebaje de tormenta de fuego"] = {
203517,
},
["Prueba el brebaje de tormenta débil"] = {
203521,
},
["Probar brebaje de tormenta amargo"] = {
203522,
},
["Furia de Neltharion"] = {
203524,
203526,
214872,
1223268,
1223269,
},
["Re-use Toy Conversion"] = {
203531,
203532,
},
["Brillo helado negro"] = {
203533,
},
["Esfera de la Pesadilla"] = {
203540,
},
["Explosión arcana furiosa"] = {
203542,
},
["Campeones: invocar vehículo (Cazador de supervivencia)"] = {
203544,
},
["Campeones: invocar vehículo (Chamán)"] = {
203547,
},
["Impacto fluvial"] = {
203548,
203549,
},
["Furia ciega"] = {
203550,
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
["Crecimiento concentrado"] = {
203553,
203554,
347621,
351236,
},
["Espadas demoniacas"] = {
203555,
203796,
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
["Cosmetic - Frosty Circle (Small)"] = {
203570,
},
["Desaparecer concentrador de maná"] = {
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
["Punta abisal"] = {
203593,
},
["Campeones: invocar vehículo (Vientos Cuerno del Cielo)"] = {
203598,
},
["Explosión inmoladora"] = {
203603,
203609,
},
["Credit - Speak to Meryl"] = {
203604,
},
["Esgrima"] = {
203605,
211669,
},
["Conversation - Formation Intro"] = {
203606,
204503,
},
["Cosmetic - Fel Explosion"] = {
203612,
},
["Burbujas de Atraquito"] = {
203614,
},
["Llama de las Sombras abrasadora"] = {
203615,
},
["Invocar a Lady S'theno"] = {
203616,
},
["Inmolación de llama de las Sombras"] = {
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
["Cuchilla habilidosa"] = {
203621,
},
["Primavera anticipada"] = {
203624,
428937,
},
["Explosión de escoria de las Sombras"] = {
203625,
203626,
},
["Acertijo de chamán nivel 1 completo"] = {
203627,
},
["Acertijo de chamán nivel 2 completo"] = {
203628,
},
["Acertijo de chamán nivel 3 completo"] = {
203629,
},
["Acertijo de chamán nivel 4 completo"] = {
203630,
},
["Acertijo de chamán nivel 5 completo"] = {
203631,
},
["Sierva: Lady S'theno"] = {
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
["Joya de Sello de elementium de noble"] = {
203657,
},
["Campeones: invocar vehículo (Guerrero)"] = {
203658,
},
["Iniciar escena de interrogatorio"] = {
203660,
},
["Atraer nato nocturno"] = {
203662,
},
["Flor de pesadilla"] = {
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
["Adelante, Esponjín"] = {
203669,
218955,
},
["Fuerza explosiva"] = {
203670,
},
["Golpe con garrote"] = {
203671,
},
["Tallainfiernos"] = {
203673,
},
["Senegos Scene"] = {
203674,
},
["Transportando"] = {
203675,
241271,
245565,
245573,
295038,
312417,
317297,
339364,
365923,
365939,
365946,
},
["Invocar al señor de la batalla Gaardoun"] = {
203676,
203721,
},
["Potenciación de fuego vil"] = {
203682,
},
["Tocado por fuego vil"] = {
203683,
},
["Cosmetic - Shine Bright"] = {
203692,
},
["Lanzamiento de losa"] = {
203694,
203695,
},
["Bear Paws State"] = {
203696,
},
["Hacer amigos"] = {
203703,
203705,
336657,
},
["Horn State"] = {
203708,
},
["Don de lo Salvaje"] = {
203709,
},
["Hombre cohete"] = {
203711,
},
["Nivel 01, victoria"] = {
203714,
310213,
},
["Nivel 02, victoria"] = {
203715,
310214,
},
["Nivel 03, victoria"] = {
203716,
310215,
},
["Nivel 04, victoria"] = {
203717,
310216,
},
["Nivel 05, victoria"] = {
203718,
310217,
},
["Pinchos demoniacos"] = {
203720,
203819,
},
["Sala de orden de los Cazadores"] = {
203722,
},
["Invocar Guerrero Lengua de Ceniza"] = {
203725,
203726,
},
["Invocar al Rey Mono"] = {
203730,
217304,
},
["El descenso del maestro"] = {
203732,
203734,
},
["El ascenso del maestro"] = {
203733,
203735,
},
["Escupir en la bebida"] = {
203739,
},
["La bendición de Aviana"] = {
203740,
203741,
},
["Invocar anillos"] = {
203742,
},
["Anillo de esmeralda"] = {
203743,
203744,
},
["Empujón suave"] = {
203745,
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
["Recompensa del cazador"] = {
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
["Términos de combate"] = {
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
["Mordedura del águila"] = {
203757,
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
["Reverse Cast Ride Jandvik Boat"] = {
203763,
},
["Sube al bote a Jandvik"] = {
203764,
},
["Invocar espíritu profano"] = {
203766,
207573,
},
["Espíritu profanado"] = {
203768,
203772,
},
["Enredaderas profanas"] = {
203770,
},
["Erupción profana"] = {
203771,
},
["Kill Credit: atacar y acometer"] = {
203773,
},
["Primer vengador"] = {
203776,
327225,
},
["Eyectar pasajero del Cañón Jandvik"] = {
203781,
},
["Observando"] = {
203790,
203802,
203803,
203804,
205274,
220442,
255985,
255986,
295022,
312493,
359624,
},
["Último defensor"] = {
203791,
},
["En la arena"] = {
203793,
},
["Marcador de Garfa Corva"] = {
203807,
},
["Grímpola honorable"] = {
203808,
203812,
203814,
},
["Corrupción del sueño"] = {
203809,
204008,
204009,
204010,
204245,
205528,
},
["Un conejo en el sombrero"] = {
203811,
203818,
239529,
239540,
239560,
239561,
},
["Estallido corrupto"] = {
203817,
203827,
203828,
208599,
},
["Anillo de diamante negro eterno"] = {
203820,
},
["Llega Yalia"] = {
203821,
},
["Expulsión de la arboleda"] = {
203822,
},
["Visual de aparición de cronofragmento"] = {
203823,
},
["Sombrero de Akazamzarak"] = {
203826,
239526,
},
["Nada bajo la manga"] = {
203830,
},
["División temporal"] = {
203833,
},
["Visual de pulso de cronofragmento"] = {
203835,
203878,
},
["Despawn Dummy"] = {
203841,
},
["Grímpola prestigioso"] = {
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
["Nunca confíes en un mago"] = {
203857,
203863,
},
["Esfuerzo combinado"] = {
203860,
},
["Estatuificación"] = {
203862,
},
["Globo aerostático pandaren"] = {
203866,
},
["Tormenta de shuriken"] = {
203869,
224990,
},
["Bendición de Shaohao"] = {
203870,
},
["Cabeza parlante de Valtrois 01"] = {
203873,
},
["Siervo: Kayn Furia del Sol"] = {
203874,
},
["Siervo: Altruis el Sufridor"] = {
203875,
},
["Teletransporte: Salón de la orden del Monje"] = {
203876,
},
["Invocar globo"] = {
203877,
},
["Descarga de chispas"] = {
203879,
203880,
300999,
301002,
301004,
301005,
301006,
314682,
},
["Invocar cronofragmento"] = {
203881,
},
["Desvanecerse en el tiempo"] = {
203882,
203883,
203922,
203941,
215627,
},
["Cancelar Forma felina"] = {
203885,
},
["Sentidos arcanos"] = {
203886,
},
["Invocar un ciudadano de Jandvik 01"] = {
203889,
},
["Invocar guardia de los Bajos Fondos"] = {
203892,
},
["Triturar flancos"] = {
203898,
294335,
},
["Invocar un ciudadano de Jandvik 02"] = {
203899,
},
["Invocar un ciudadano de Jandvik 03"] = {
203900,
},
["Invocar un ciudadano de Jandvik 04"] = {
203901,
},
["Invocar un ciudadano de Jandvik 05"] = {
203902,
},
["Invocar un ciudadano de Jandvik 06"] = {
203903,
},
["Invocar un ciudadano de Jandvik 07"] = {
203904,
},
["Invocar un ciudadano de Jandvik 08"] = {
203905,
},
["Invocar un ciudadano de Jandvik 09"] = {
203906,
},
["Invocar un ciudadano de Jandvik 10"] = {
203907,
},
["Invocar un maestro ciudadano de Jandvik"] = {
203908,
},
["Rostro de pesadilla"] = {
203909,
204084,
},
["Escudo y yelmo"] = {
203910,
},
["Teletransporte a arena"] = {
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
["Marcador de Cómo vuela"] = {
203915,
},
["Conductor de perjuicio de Garfa Corva"] = {
203919,
},
["Saltar a la gesta de Armas"] = {
203920,
203921,
},
["Tomando poder"] = {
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
["Hechizo Engendro de lentes"] = {
203926,
},
["Girar"] = {
203928,
332156,
332157,
332170,
384499,
384507,
},
["Invoca a Guerrero Jandvik 01"] = {
203929,
},
["Invoca a guerrero Jandvik 02"] = {
203930,
},
["Invoca a guerrero Jandvik 03"] = {
203931,
},
["Invoca a guerrero Jandvik 04"] = {
203932,
},
["Invoca a guerrero Jandvik 05"] = {
203933,
},
["Invoca a guerrero Jandvik maestro"] = {
203934,
},
["Perdido en el tiempo"] = {
203935,
1246797,
},
["Invoca a Guerrero Jandvik 06"] = {
203936,
},
["Invoca a Guerrero Jandvik 07"] = {
203937,
},
["Invoca a Guerrero Jandvik 08"] = {
203938,
},
["Invoca a Guerrero Jandvik 09"] = {
203939,
},
["Invoca a Guerrero Jandvik 10"] = {
203940,
},
["Totalmente sanado"] = {
203942,
203943,
},
["Quitar disfraz"] = {
203944,
469424,
},
["Brecha"] = {
203952,
203954,
274570,
274571,
390362,
},
["Tajo destrozatierras"] = {
203956,
278720,
},
["Esconderse a simple vista"] = {
203959,
},
["Cabeza parlante de Valtrois 02"] = {
203960,
},
["Guardián galáctico"] = {
203964,
213708,
},
["Vínculo de pesadilla"] = {
203966,
203969,
},
["Encender pira de Throndyr"] = {
203967,
},
["IA personalizada"] = {
203970,
208726,
208740,
211407,
211492,
},
["Cabeza parlante de Valtrois 03"] = {
203973,
},
["Celador de la tierra"] = {
203974,
203975,
},
["Revertir Forma de viaje"] = {
203979,
},
["Trozos de alma"] = {
203981,
210788,
},
["Ver a Thisalee"] = {
203984,
},
["Teleportar desde el navío de la Legión"] = {
203985,
},
["Teleportar al navío de la Legión"] = {
203986,
217014,
},
["Abandonar El llamado de las tierras salvajes"] = {
203987,
},
["Polvo mágico"] = {
203988,
},
["Desaparecer el portal de biblioteca"] = {
203990,
},
["Aura de fase cosmética"] = {
203991,
204519,
204535,
228706,
},
["Lanzar cristales tiestoscuro"] = {
203993,
},
["Saltos de lanzamiento"] = {
203994,
204392,
},
["Lanzar Mostonegro"] = {
203995,
},
["Final"] = {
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
["Brebaje de tormenta perfecta"] = {
203997,
},
["Seguidor: Chen Cerveza de Trueno"] = {
203998,
},
["Lanzar saco"] = {
203999,
},
["HMC TEST - KURT"] = {
204000,
},
["Conversación de cierre"] = {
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
239842,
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
251017,
258895,
258937,
259119,
263493,
263531,
264044,
264183,
269189,
269210,
269212,
270247,
270254,
270256,
273966,
277369,
277371,
324712,
},
["Rugidos viscerales"] = {
204012,
},
["Bendición de salvación"] = {
204013,
204015,
},
["Conversación de introducción de Rey Mrgl Mrgl"] = {
204014,
204671,
},
["Ver pez"] = {
204016,
},
["Conversación de cierre de Rey Mrgl Mrgl"] = {
204017,
204678,
},
["Bendición de hechizos conjurados"] = {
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
["Marca ardiente"] = {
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
419876,
},
["Summon Test Vehicle"] = {
204026,
},
["Invocar alce"] = {
204027,
},
["Bomba de ojo"] = {
204032,
204039,
204118,
204121,
204123,
},
["Vehículo de granjero: conservar"] = {
204033,
204047,
204049,
},
["Vehículo de granjero: invocar"] = {
204034,
204037,
},
["_JKL - push action set to player"] = {
204038,
},
["Llama persistente"] = {
204050,
},
["Terreno consagrado"] = {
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
["Activar comentario de Brandolf"] = {
204055,
},
["Chisporroteo fantasmal"] = {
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
["Potenciación de Pincho de alma"] = {
204072,
},
["Protector honrado"] = {
204074,
},
["Efectos de Cofre de recompensa"] = {
204076,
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
["Escalofrío mortal"] = {
204080,
204085,
216123,
216155,
216177,
233395,
269973,
},
["Sobre la pista"] = {
204081,
},
["Tiro al blanco"] = {
204089,
204090,
},
["Potenciación de Piedra de alma"] = {
204091,
},
["Vinculado a las sombras"] = {
204093,
},
["Sombras de Taerar"] = {
204100,
204109,
204110,
},
["Marca de Galarthus y NB"] = {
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
["Sanación de tanque de calabozo"] = {
204127,
},
["aedm2"] = {
204128,
},
["Acechador de Tundra"] = {
204132,
},
["Conversation - Thoradin Torture"] = {
204134,
},
["Centro congelado"] = {
204135,
232520,
},
["Engendro de larva"] = {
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
["Llamas esclavizantes"] = {
204142,
204144,
},
["Máquina asesina"] = {
204143,
},
["Desactivar IA personalizada"] = {
204145,
},
["Efectos de invocación de Cofre de recompensa"] = {
204146,
},
["Winston bebé"] = {
204148,
},
["Paso rápido"] = {
204149,
},
["Égida de luz"] = {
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
["Foco (Azul - Mundo)"] = {
204158,
},
["Golpe resonante"] = {
204159,
204170,
224738,
244321,
248475,
254926,
257997,
343209,
410784,
1271553,
},
["Seguidilla escalofriante"] = {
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
["Tomado"] = {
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
["Burlar señuelos"] = {
204186,
},
["Protector salvaje"] = {
204190,
204205,
204358,
},
["Invocar trampa rúnica"] = {
204192,
227722,
229048,
},
["Elimina a los malvados"] = {
204197,
204213,
451738,
451740,
1250218,
1307439,
1307452,
1307453,
1307454,
1320475,
},
["Desarmar ballesta"] = {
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
["Marca del Brisaveloz"] = {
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
239907,
239915,
241093,
260401,
458753,
460499,
460500,
},
["Olor de Naralax"] = {
204228,
},
["Activar puerta"] = {
204229,
},
["Campamento de Naralex"] = {
204230,
},
["Siguiendo el olor"] = {
204231,
204233,
204234,
},
["Invocar Rok'nash Anguila"] = {
204232,
},
["Ojo del tormento"] = {
204243,
234428,
240548,
},
["Invocar Rok'nash Anguila (instantáneo)"] = {
204244,
},
["Miedo atormentador"] = {
204246,
},
["Evento - Portales de engendramiento"] = {
204249,
},
["Cancelar Siguiendo el olor"] = {
204250,
},
["Sueño náufrago"] = {
204253,
},
["Borrar clones"] = {
204259,
345758,
},
["Fuerza brillante"] = {
204263,
},
["La vista en el premio: tomando poder 02"] = {
204265,
},
["Maestría vudú"] = {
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
["Ánimo de clones"] = {
204274,
},
["Azote Arcano"] = {
204275,
205200,
},
["Proyector de escudo"] = {
204278,
230366,
230369,
},
["Invocar portales"] = {
204279,
},
["Cañón Tesla"] = {
204280,
230372,
},
["Trampa oscura"] = {
204282,
},
["Fragmento roto"] = {
204284,
},
["Bloqueador de visión"] = {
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
["Conversación sobre el engendro de la Reina Serpiente"] = {
204299,
},
["Conversation - Tomb Intro"] = {
204318,
},
["Tótem de contraataque"] = {
204331,
208990,
208997,
},
["Zurra de cartera"] = {
204334,
},
["Mordedura iracunda"] = {
204339,
},
["Bocadillo de Har'kess"] = {
204340,
},
["Descarga de Escarcha (Misil de prueba de Sarah)"] = {
204342,
},
["Conversación: Valtrois y líneas Ley (\"Alimentando a Shal'Aran\")"] = {
204346,
},
["Conversación: Aceptación de misión (\"Alimentando a Shal'Aran\")"] = {
204347,
},
["Explosión de runa"] = {
204351,
469131,
},
["Lobotrueno"] = {
204352,
204354,
},
["Cancelar auras"] = {
204353,
292342,
292470,
300352,
305604,
347989,
387891,
430210,
},
["Objetivo completado"] = {
204355,
350493,
},
["Cosmetic - Big Shadow Explosion"] = {
204356,
},
["Cosmetic - Soulgorged"] = {
204360,
},
["Conversation - Tomb Corruption"] = {
204363,
},
["Conversation - Miniboss Emerges"] = {
204364,
},
["Líder del clan"] = {
204365,
},
["Prisioneros de Petragris"] = {
204367,
204368,
207243,
207245,
},
["Robo Mascapiedra"] = {
204369,
204370,
},
["Llamada del Escórpido"] = {
204371,
204372,
210080,
210172,
},
["Atadura arcana"] = {
204373,
204378,
204529,
204531,
211659,
214966,
214977,
470216,
},
["Recompensa del Vinculador Pétreo"] = {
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
["Armonía elemental"] = {
204385,
374553,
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
["Cosmetic - Miniboss Reveal"] = {
204394,
},
["Control de la lava"] = {
204395,
236746,
},
["Invocar Bote de Chen"] = {
204396,
},
["Furiatierra"] = {
204398,
204399,
},
["Paquete de peste"] = {
204400,
},
["Teletransporte: Hidromielero de Aegira"] = {
204401,
},
["Tormentas viajeras"] = {
204403,
},
["Chen sosteniendo un saco"] = {
204404,
},
["Fel Machinations: Soul Vortex"] = {
204405,
},
["Lazo relampagueante"] = {
204437,
305483,
305484,
305485,
371792,
},
["Cabeza parlante de Aegira 1"] = {
204438,
},
["Cabeza parlante Chen 2"] = {
204439,
},
["Movimiento en fases"] = {
204441,
204442,
},
["Tajo de relámpagos"] = {
204443,
204444,
},
["Charco sagrado"] = {
204445,
},
["Exoesqueleto quitinoso"] = {
204448,
204975,
206947,
},
["Portal de Akazamzarak"] = {
204454,
},
["Lanzar el regreso del campeón"] = {
204458,
},
["Vulnerabilidad exoesqueletal"] = {
204459,
},
["Putrefacción volátil"] = {
204463,
204470,
204777,
},
["Gel disparapeste"] = {
204464,
},
["Prueba de Sombrero de safari"] = {
204467,
},
["Pulverizador de plaga"] = {
204469,
204478,
},
["Oscuridad escalofriante"] = {
204472,
204479,
},
["Interrumpir al invocador"] = {
204474,
},
["Orbe de extracción"] = {
204487,
},
["Viento Furioso cargado de niebla"] = {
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
["Agotamiento del alma"] = {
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
["Formación de la orden druida"] = {
204538,
},
["Mirada de purga"] = {
204539,
220640,
},
["Confluencia de la naturaleza 2"] = {
204541,
},
["Confluencia de la naturaleza"] = {
204542,
},
["Asignar barra de hechizos de druida"] = {
204543,
},
["Seguidor: Mog'dorg el Marchito"] = {
204547,
},
["Seguidor: El gran Akazamzarak"] = {
204570,
},
["Crear trampa rúnica"] = {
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
["Tridente naga empalado"] = {
204589,
},
["Fragmentos chisporroteantes"] = {
204592,
204602,
204603,
204609,
204692,
217611,
},
["Hacha vrykul empalada"] = {
204594,
},
["Conversation - Madness Conversation"] = {
204595,
},
["Sello de llamas"] = {
204596,
228973,
427950,
427951,
427952,
1230657,
1230658,
},
["Contactar a boticario Almavil"] = {
204600,
},
["Escudo de Khadgar"] = {
204601,
},
["Activador de invocación de Prisión vil"] = {
204606,
},
["Fuente de Atracción letal"] = {
204610,
},
["Atracción letal de las Sombras falsa"] = {
204612,
204615,
204620,
},
["Muerte instantánea en prisión vil"] = {
204618,
},
["Aerialista"] = {
204624,
204626,
221171,
},
["Canalizar Arcano"] = {
204625,
366750,
},
["Marcar aura de vrykul capturado"] = {
204634,
},
["Marcar vrykul capturado"] = {
204639,
},
["Gran baluarte"] = {
204640,
},
["Visual de artefacto incrustado en cadáver"] = {
204641,
},
["Tierra electrizante"] = {
204647,
},
["Baluarte inferior"] = {
204648,
},
["Insensato"] = {
204653,
},
["Equilibrado"] = {
204654,
},
["Cosecha de sangre"] = {
204659,
204660,
1301686,
1301689,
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
["Cancelar escena de cliente"] = {
204665,
},
["Naga Intro Convo"] = {
204679,
},
["Recuperación de la Naturaleza"] = {
204680,
},
["Naga Outro Convo"] = {
204681,
},
["Susurro oscuro"] = {
204683,
},
["Iniciar Misión completada"] = {
204687,
204826,
},
["Imbuido de fuego"] = {
204690,
},
["Llamando a la piedra"] = {
204693,
},
["Enjambre de Escórpidos"] = {
204697,
204698,
},
["Invoca a Galarthus para Micro"] = {
204699,
},
["Anzuelo oxidado"] = {
204702,
},
["Bloque de hielo 1.5"] = {
204704,
},
["Vehículo de guerrero: conservar"] = {
204705,
},
["Vehículo del campeón: Teletransporte"] = {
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
["Saco transportador de Enana"] = {
204716,
},
["Aeria"] = {
204720,
},
["Marca de muñeco"] = {
204721,
},
["Quitina volátil"] = {
204733,
210165,
},
["Flecha del Fénix"] = {
204734,
204850,
247048,
},
["Quitina tóxica"] = {
204742,
204744,
204748,
204751,
},
["Escena de revelación de jefe: Guerrero de armas"] = {
204743,
},
["Cancelar/Completar escena - Revelación de jefe Guerrero de armas"] = {
204746,
},
["Montar vehículo (cancelar transformación)"] = {
204749,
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
["Permitir lanzamiento de putrefacción"] = {
204755,
},
["Permanent Feign Death (NO Stun, Untrackable, Immune) var2"] = {
204758,
},
["Maldecida por Elune"] = {
204764,
},
["Tomando la espada"] = {
204771,
206357,
206360,
},
["Maelstrom Fly In Intro Scene"] = {
204772,
},
["Eliminarse a sí mismo"] = {
204776,
},
["Alejándose"] = {
204779,
},
["Viaja a La Vorágine con Mylra"] = {
204780,
210079,
},
["Abandonar misión - Formación de orden de guerreros"] = {
204781,
205548,
},
["Abandonar misión - Guerrero protector"] = {
204782,
204783,
},
["Abandonar misión - Guerrero de furia"] = {
204784,
204785,
},
["Abandonar misión - Sacerdote de las Sombras"] = {
204786,
204787,
},
["Abandonar misión - Cazador de supervivencia"] = {
204788,
204789,
},
["Maldición de las Nieblas"] = {
204795,
204802,
},
["Summon Test Burd DNT"] = {
204812,
},
["Aceptar misión"] = {
204814,
232915,
232921,
232923,
232924,
232925,
232932,
232933,
232934,
232935,
232936,
232937,
232938,
232939,
232940,
232941,
232942,
232943,
232944,
232945,
232946,
232947,
232948,
232949,
232950,
232952,
232954,
232955,
232956,
232957,
232959,
232960,
232961,
232962,
232963,
232964,
232965,
232966,
233057,
262337,
387535,
},
["Preparar gesta de Ulthalesh"] = {
204816,
},
["Cancelar fundido a negro"] = {
204818,
},
["Ulthalesh"] = {
204819,
},
["Montar vehículo marítimo gigante"] = {
204821,
},
["Lanzamiento al revés de Montar vehículo marítimo gigante"] = {
204823,
},
["Invocar Vehículo marítimo gigante"] = {
204824,
},
["Baba vil"] = {
204828,
204829,
204840,
209020,
209021,
209139,
},
["Invocar a Remulos"] = {
204836,
205654,
205709,
},
["Lanzamiento de IA"] = {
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
259573,
339418,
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
["Unión vil"] = {
204845,
204846,
204847,
228665,
228666,
228667,
},
["Despertar de raíces"] = {
204852,
},
["Teletransporte a Cuenca del Río"] = {
204855,
},
["Baba potenciada"] = {
204856,
},
["Portal de Risstyn"] = {
204857,
231030,
},
["Invocar Portal de Risstyn"] = {
204858,
},
["Invocar a Risstyn"] = {
204860,
},
["Marcar a Risstyn - Portal de salida"] = {
204861,
},
["Rugido de la madre"] = {
204866,
204869,
204907,
204908,
},
["Activar Resguardo Arcano"] = {
204867,
},
["Resguardo Arcano"] = {
204868,
204870,
204887,
216836,
},
["Perímetro de búhogatito"] = {
204871,
211795,
},
["Miedo del búhogatito"] = {
204872,
},
["Piel congelada"] = {
204875,
},
["Invocar Dedo de bilis"] = {
204882,
},
["Combinar páginas"] = {
204888,
},
["Visual de resguardo arcano"] = {
204889,
},
["Combinar capítulos"] = {
204890,
},
["Cosmetic - Shadow Wall Flame"] = {
204891,
},
["Madre veta"] = {
204893,
},
["Transformar alimañas"] = {
204894,
220976,
},
["Tajo del alma"] = {
204895,
},
["Hojamuerte apocalíptica"] = {
204897,
},
["Campeones: invocar vehículo (Minero)"] = {
204900,
227017,
},
["Enjambre carroñero"] = {
204901,
204902,
205355,
214688,
219616,
222155,
222157,
},
["Hendidura de alma"] = {
204909,
},
["Arrojar bilis"] = {
204913,
},
["Castigador divino"] = {
204914,
216762,
},
["Invocar Mortacechador fétido"] = {
204915,
},
["Marcar a Sashj'tar Succionasesos"] = {
204916,
},
["Trampa de minería - Veta de piedra ley enorme"] = {
204918,
},
["Alcance de los vengadores"] = {
204920,
},
["La madre veta"] = {
204924,
204931,
},
["Bendición de Serafín"] = {
204927,
205069,
210532,
213646,
225057,
225120,
},
["Veneno de cobra"] = {
204928,
204937,
},
["La ley y el orden"] = {
204934,
},
["Furia arcana"] = {
204935,
212004,
304180,
389686,
},
["La marca del terror"] = {
204936,
},
["Invocar a Naralex"] = {
204938,
205869,
219470,
},
["Marca de los malditos"] = {
204943,
204944,
},
["Vientos de perdición"] = {
204945,
214284,
335902,
335903,
335904,
384352,
466772,
469270,
},
["Cuchilla vampírica"] = {
204947,
217134,
222165,
224008,
249226,
},
["Aura de la Arboleda de los Sueños"] = {
204949,
},
["Polvo adormecedor"] = {
204952,
204953,
204955,
204958,
},
["Bomba de las Sombras"] = {
204962,
},
["Invocar Bestias de las Sombras"] = {
204965,
204966,
},
["Mordedura con púas"] = {
204967,
},
["Púas de hemorragia"] = {
204968,
},
["Disparo de cañón de gigante del mar"] = {
204977,
},
["Impacto de disparo de cañón de gigante del mar"] = {
204978,
},
["Jurisdicción"] = {
204979,
204980,
402971,
},
["Trampa de minería - Depósito de piedras ley enorme"] = {
204981,
},
["Cosmetic - Oozeling"] = {
204985,
},
["Machaque helado"] = {
204989,
},
["Bonanza"] = {
204993,
204994,
},
["Pisotón rompemundos"] = {
205006,
205303,
},
["Trampa de minería - Afloramiento de piedra ley"] = {
205009,
},
["Muere luego de 3 segundos"] = {
205012,
},
["Teletransporte: Bosque del Ocaso"] = {
205013,
},
["Puñetazo de muro"] = {
205017,
},
["Visuales de corrupto infestado"] = {
205018,
},
["_JKL - Multiple Resource Type"] = {
205019,
},
["Pirómano"] = {
205020,
451466,
},
["Familiar Arcano"] = {
205022,
210126,
},
["Invierno solitario"] = {
205024,
},
["Encendedor"] = {
205026,
378963,
},
["Llamas prendidas"] = {
205029,
1275858,
},
["Toque congelado"] = {
205030,
},
["Quemazón controlada"] = {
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
["Mente infestada"] = {
205043,
225943,
},
["Aura potenciadora cosmética"] = {
205052,
},
["Núcleo destructor de azufre"] = {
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
["Trampa de minería - Núcleo destructor de azufre"] = {
205060,
},
["Collar de dominación"] = {
205061,
},
["Cambio de facción de la Alianza"] = {
205062,
},
["Cambio de facción de la Horda"] = {
205063,
},
["Torrente del vacío"] = {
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
},
["Esparcir infestación"] = {
205070,
},
["Eliminar control"] = {
205072,
},
["Invocar tormenta"] = {
205074,
394936,
394937,
454200,
454202,
},
["Pasiva de arma de DW equipada"] = {
205075,
},
["Pasiva de arma de 2 manos equipada"] = {
205076,
},
["Pasiva de arma de 1 mano equipada"] = {
205077,
},
["Escudo de la Cólera"] = {
205082,
},
["Terror del vacío"] = {
205084,
},
["Fuego infernal abrasador"] = {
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
["Down to Azsuna: Unlearned Taxi Dalaran --> Azsuna - Alliance"] = {
205098,
},
["Down to Azsuna: Zone Title Client-Side Scene"] = {
205104,
},
["Tejido de espadas"] = {
205106,
},
["Asalto voraz"] = {
205107,
205108,
},
["Esencia drenada"] = {
205110,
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
["Trampa herbácea - Vulpinia floreciente"] = {
205139,
},
["Mano pesada de Archavon"] = {
205144,
},
["Fermentación extraña"] = {
205147,
243943,
},
["Entropía inversa"] = {
205148,
266030,
},
["Equipo de fuerza"] = {
205152,
208779,
211764,
214715,
447467,
},
["Ruina élfica ataca edificio"] = {
205153,
},
["Matriz grabada de vínculo mecanizado"] = {
205154,
209646,
},
["Green Slime Cosmetics"] = {
205156,
},
["Vigía"] = {
205158,
205162,
382416,
1279959,
1279960,
},
["Grito inspirador"] = {
205163,
212089,
},
["Haz de hierba vil"] = {
205166,
},
["TEST Sea Giant Cannon Scatter Shot"] = {
205167,
},
["TEST Sea Giant Cannon Scatter Shot Controller"] = {
205168,
},
["Paseo a medida de Ettin"] = {
205174,
},
["Ramo de vulpinias"] = {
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
["Invocar Mirada oscura"] = {
205180,
334183,
387278,
},
["Down to Azsuna: Teleport at End of Client-Side Scene"] = {
205182,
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
256161,
258249,
258250,
258252,
258288,
258290,
260488,
262151,
262752,
263030,
263032,
265253,
267985,
268054,
269490,
269638,
270057,
272615,
279588,
279674,
279680,
280378,
280859,
282183,
282616,
284400,
290581,
291920,
292180,
295877,
296433,
298960,
301108,
301161,
301658,
310335,
311162,
311583,
311674,
312942,
314724,
315433,
315455,
315457,
315458,
320827,
320847,
320848,
321890,
324033,
328639,
333938,
333989,
335400,
335479,
335502,
335530,
335784,
335798,
335837,
336188,
336199,
336203,
336271,
336272,
336273,
339961,
339965,
340591,
340822,
342275,
342293,
346449,
366819,
371684,
375491,
385211,
394442,
396468,
399000,
399001,
408789,
410726,
410809,
411452,
411785,
416681,
419824,
421886,
422475,
424381,
428336,
431489,
433042,
433978,
434065,
434534,
434643,
434644,
448404,
449771,
451190,
452228,
452312,
452315,
452698,
453234,
453260,
454453,
456758,
456927,
457319,
458911,
458983,
458989,
459247,
461361,
461493,
462691,
464304,
1223540,
1231449,
1231508,
1239073,
1242423,
1242586,
1242671,
1242673,
1242679,
1242680,
1243468,
1243490,
1245140,
1246632,
1246661,
1246789,
1256061,
1258229,
1258359,
1258366,
1259445,
1265473,
1265477,
1265506,
1265508,
1270167,
1270168,
1275597,
1275599,
1275624,
1275627,
1275661,
1276333,
1277248,
1277858,
1282377,
1294428,
1295889,
1308936,
1309429,
1310788,
1310823,
1311631,
1315312,
1315317,
1315318,
1315319,
1317829,
1318729,
},
["Mordida aterradora"] = {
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
["Down to Azsuna: Unlearned Taxi Dalaran --> Azsuna - Horde"] = {
205203,
},
["Down to Azsuna: Summon Khadgar in Raven Form"] = {
205204,
},
["Down to Azsuna: Naga Invasion Client-Side Scene"] = {
205206,
},
["Frío de la tumba"] = {
205209,
},
["Secret Door Channel - Staellis Left"] = {
205210,
},
["Secret Door Channel - Lady V Mid"] = {
205211,
},
["Secret Door Channel - Lord E Right"] = {
205212,
},
["Glóbulo potenciado"] = {
205213,
},
["Misil de glóbulo potenciado"] = {
205214,
},
["Misil de glóbulo potenciado 02"] = {
205215,
},
["Invocación de glóbulo potenciado"] = {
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
["Aura de aparición de chorro de agua"] = {
205229,
},
["Muerte de Coloso de pellejo vil"] = {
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
["TEST Sea Giant Charge"] = {
205249,
205262,
},
["Barra de cancelación de hechizo de ritual"] = {
205263,
},
["Lanzamiento invertido: barril de pólvora"] = {
205269,
},
["Conversación de jefe 3 derrotado"] = {
205271,
},
["Despertar de las cenizas"] = {
205273,
205290,
209122,
214083,
218001,
255937,
255941,
405345,
405350,
453868,
},
["Conversación de introducción de jefe 4"] = {
205275,
},
["Energize (Long, DNT)"] = {
205281,
},
["Energize (Short, DNT)"] = {
205282,
},
["Energize (+Energy, DNT)"] = {
205284,
},
["Trampa para despellejar - Coloso de pellejo vil"] = {
205285,
},
["Explosión del barril de pólvora"] = {
205286,
},
["Caída segura de gusano"] = {
205288,
},
["Favor del Escórpido"] = {
205289,
},
["Haardgrim"] = {
205295,
},
["Alrik"] = {
205296,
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
["Black Rook Hold Sun Test"] = {
205314,
},
["Golpe del Señor del viento"] = {
205320,
205414,
214854,
222029,
392983,
395519,
395521,
},
["Set Health (Random 15%-55%)"] = {
205322,
244971,
},
["Hechizo fallido"] = {
205323,
},
["7.0 Artifacts - Druid"] = {
205324,
226769,
226780,
},
["Aura de guardián de Sylvanas"] = {
205325,
},
["Grito vigorizante"] = {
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
["Marcar a Jale"] = {
205333,
},
["Vuelo a la caleta del naufragio"] = {
205336,
},
["Limo resinoso"] = {
205338,
},
["Picadura de calamar infernal"] = {
205339,
},
["Escama del Guardián de la Tierra"] = {
205340,
208562,
208571,
},
["Conflagración encendida"] = {
205345,
},
["Fase de bandera de rastreo de Nixxer"] = {
205349,
},
["Cazador de demonios"] = {
205356,
212611,
217311,
462065,
},
["Disparo de boleadoras"] = {
205365,
},
["Planear a Recinto del Disparo Certero"] = {
205366,
},
["Teletransporte: Fuerte Torre Oscura"] = {
205373,
426400,
},
["Teletransporte: Matorral Corazón Oscuro"] = {
205374,
},
["Pilotando"] = {
205375,
288065,
385340,
},
["Teletransporte: Ojo de Azshara"] = {
205376,
},
["Teletransporte: Salones del Valor"] = {
205377,
213529,
228931,
232624,
},
["Teletransporte: Guarida de Neltharion"] = {
205379,
},
["Invocar guardián: Luron"] = {
205381,
},
["Desaparecer Luron"] = {
205382,
},
["Guadaña de Elune"] = {
205387,
},
["Frasco Sashj'tar flotante"] = {
205388,
},
["Luron - Assign Kill Credit"] = {
205389,
},
["Teletransporte: Catacumbas de Suramar"] = {
205390,
},
["Teletransporte: Fauces de almas"] = {
205392,
},
["Teletransporte: Bastión Violeta"] = {
205394,
},
["Teletransporte: Bóveda de las Celadoras"] = {
205395,
},
["Clonar gatito"] = {
205396,
},
["Teletransporte: Palacio de Suramar"] = {
205397,
},
["Teletransporte: Pesadilla Esmeralda"] = {
205399,
},
["Spearfishing Credit"] = {
205401,
},
["Luron - Aura invocada"] = {
205402,
},
["Pesca con lanza"] = {
205405,
430036,
430037,
430039,
},
["Don de Sheilun"] = {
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
["Combinación grande"] = {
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
["Aura aplastante"] = {
205416,
},
["En construcción"] = {
205419,
315336,
},
["Flecha sollozante"] = {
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
["Visual de Globe de Azeroth"] = {
205422,
},
["Comulgando con Helya"] = {
205424,
209587,
},
["Warm Up Scythe Scenario"] = {
205426,
},
["Misiones de marcar tesoros"] = {
205427,
},
["Bitestone Enclave Crystal - Assign Kill Credit"] = {
205428,
},
["Signo estelar: Cangrejo"] = {
205429,
},
["Cristal de la Gruta Rocabruna - Asignar crédito por matar"] = {
205430,
},
["Cristal de la Sima Reptarroca - Asignar crédito por matar"] = {
205431,
},
["Greystone Enclave Crystal - Assign Kill Credit"] = {
205432,
},
["Mucksnout Den Crystal - Assign Kill Credit"] = {
205433,
},
["Disparo marcado"] = {
205441,
},
["Cazador al alcance"] = {
205442,
},
["Espadas de guerra del valor"] = {
205443,
208578,
},
["Armadura demoniaca"] = {
205444,
},
["Signo estelar: Lobo"] = {
205445,
},
["Conversation - Kathra Fight"] = {
205450,
205451,
205452,
205453,
205454,
205455,
205456,
},
["Marcar desaparición de gatito"] = {
205463,
},
["Pesca con patineta cohete"] = {
205466,
222262,
},
["Carámbanos"] = {
205473,
1246832,
},
["ID"] = {
205477,
},
["Cabeza parlante de Nathanos: paso 2"] = {
205479,
},
["Cabeza parlante de Nathanos: paso 3"] = {
205480,
},
["Cabeza parlante de Nathanos: paso 4 parte 1"] = {
205481,
},
["Cabeza parlante de Nathanos: paso 5 parte 1"] = {
205482,
},
["Cabeza parlante de Nathanos: paso 5 parte 2"] = {
205483,
},
["Explosión de estrellas"] = {
205486,
},
["Ver cólera del cadáver de Dargrul"] = {
205489,
},
["Play Hub Intro Finale Scene"] = {
205490,
},
["Muñeco buhogato de compañía del rey 1"] = {
205494,
},
["Muñeco buhogato de compañía del rey 2"] = {
205496,
},
["Muñeco buhogato de compañía del rey 3"] = {
205498,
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
["Muñeco buhogato de compañía del rey 4"] = {
205506,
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
["Muñeco buhogato de compañía del rey 5"] = {
205511,
},
["Mejunje cauterizante"] = {
205516,
},
["Cabeza parlante de Nathanos: paso 4 parte 2"] = {
205519,
},
["Vendaje de campo"] = {
205522,
236262,
1271926,
},
["1H Weapon Equipped Passive - Dagger"] = {
205524,
},
["Relámpago de niebla"] = {
205534,
},
["IDID"] = {
205535,
},
["Potenciación de Pilar vorágine"] = {
205538,
},
["Abandonar misión - Marcas"] = {
205540,
},
["High Chieftains - Clean Up"] = {
205542,
},
["Aura de fantasma"] = {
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
["Invocar a Pequevermis Tunkins"] = {
205550,
},
["Eyección coronal"] = {
205554,
205556,
206464,
208276,
},
["Cabeza parlante de Lorna 01"] = {
205555,
},
["Cabeza parlante de Lorna 02"] = {
205557,
},
["Cabeza parlante de Lorna 03"] = {
205558,
},
["Cabeza parlante de Lorna 04"] = {
205559,
},
["Cabeza parlante de Lorna 05"] = {
205560,
},
["Cabeza parlante de Lorna 07"] = {
205561,
},
["Visual de Eyección coronal"] = {
205563,
},
["Cabeza parlante de Lorna 06"] = {
205564,
},
["Cabeza parlante de Rogers 01"] = {
205565,
},
["Cabeza parlante de Rogers 02"] = {
205566,
},
["Cabeza parlante de Rogers 03"] = {
205568,
},
["Cabeza parlante de Rogers 04"] = {
205569,
},
["Cabeza parlante de Lorna 08"] = {
205570,
},
["Cabeza parlante de Lorna 09"] = {
205571,
},
["Kill Credit: Return to Dalaran"] = {
205575,
},
["Los muertos y los condenados - Abandonar"] = {
205576,
205577,
},
["Mírame"] = {
205578,
},
["Presumido"] = {
205579,
426423,
426479,
449231,
},
["Deja de mirarme"] = {
205583,
},
["Eliminar beneficios del aspirante"] = {
205586,
},
["Llamado de las pesadillas"] = {
205588,
223117,
223120,
},
["Garfa Corva"] = {
205589,
208601,
208602,
},
["Caster Revamp - Precast Animation Test - Shaman"] = {
205590,
},
["FX de Potenciación de Pilar vorágine"] = {
205591,
},
["Eco de las Valkyra"] = {
205592,
205593,
},
["Flagelo atormentador"] = {
205595,
224649,
},
["PH - No Charge CD During Battle Cry/Berserker Rage"] = {
205597,
205620,
},
["Despierta al demonio interior"] = {
205598,
207128,
},
["Arrojar Carga de profundidad"] = {
205600,
},
["Bóveda acelerante"] = {
205601,
},
["Caos acelerante"] = {
205602,
207532,
211495,
},
["Magia inversa"] = {
205604,
},
["Spawn Aura - Wyrmy Tunkins"] = {
205608,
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
["Invocar vehículo Tortuga marina"] = {
205615,
},
["Montar vehículo Tortuga marina"] = {
205617,
},
["Lanzamiento invertido de Montar vehículo Tortuga marina"] = {
205618,
},
["TEST Throw Depth Charge"] = {
205622,
},
["Purificado por las llamas"] = {
205625,
208770,
},
["Cacería interminable"] = {
205626,
208769,
1273319,
},
["Atropello demoniaco"] = {
205629,
208645,
213491,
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
["TEST Impact Depth Charge"] = {
205634,
},
["Pistola de bengalas de asesino"] = {
205635,
},
["Rajar de alma vil"] = {
205646,
205811,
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
["Ataduras de tormenta de nieve de Toravon"] = {
205658,
205659,
},
["Fragmento de escarcha de las Sombras"] = {
205660,
},
["Anomalía cronomática"] = {
205674,
},
["Pirogénica de Alythess"] = {
205675,
205678,
},
["Ramo de aethril"] = {
205685,
},
["Ramo de frondasueño"] = {
205686,
},
["Ramo de fjarnskaggl"] = {
205687,
},
["Ramo de rosa luz estelar"] = {
205688,
},
["Bestia temible: Basilisco"] = {
205691,
209967,
1218223,
},
["Bestia temible: gorila"] = {
205694,
208548,
},
["Trampa herbácea - Aethril floreciente"] = {
205695,
},
["Cue Pillar Charge Up and Path of Destruction"] = {
205696,
},
["A tiro"] = {
205698,
},
["Relicario de almas"] = {
205702,
},
["Colocar lámpara brillante"] = {
205703,
},
["Sombras hechizadas"] = {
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
["Trampa herbácea - Frondasueño floreciente"] = {
205712,
},
["Trampa herbácea - Fjarnskaggl floreciente"] = {
205713,
},
["Trampa herbácea - Rosa luz estelar floreciente"] = {
205714,
},
["Abandonar: A la Arboleda de los Sueños"] = {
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
["PH - Can Attack During Aspect of the Turtle"] = {
205730,
},
["Engendro inconcebible"] = {
205739,
},
["Erupción latente"] = {
205741,
208237,
208322,
245014,
245018,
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
["Salto celestial del guerrero - Terminar salto"] = {
205744,
},
["\"Sir Pugsington\""] = {
205751,
},
["Cordón de poder de Lethtendris"] = {
205753,
205756,
},
["Arcane Barrier Post Visual"] = {
205764,
},
["Aspecto de la tortuga - Aura pacífica"] = {
205769,
},
["Fijación tormentosa"] = {
205770,
205771,
},
["Enfriar molde"] = {
205778,
},
["Derretir barra de metal"] = {
205779,
},
["Detonación tormentosa"] = {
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
["Selección del jugador - Deshacer"] = {
205793,
227834,
},
["Capucha de desdén eterno"] = {
205797,
},
["Barra de energía ultra densa"] = {
205798,
},
["Poner explosivos"] = {
205799,
},
["Opresor"] = {
205800,
},
["Trampa de minería: Afloramiento de laja vil"] = {
205802,
},
["Trampa de minería: Veta enorme de laja vil"] = {
205804,
},
["Trampa de minería: Depósito gigantesco de laja vil"] = {
205805,
},
["Prueba de Larry de guardián polimórfico"] = {
205808,
},
["Llevando cargamento de elementium"] = {
205810,
},
["Salto celestial a Altamontaña"] = {
205813,
205814,
},
["Tracking Quest - Highmountain Teleport"] = {
205815,
},
["Quijotes de hueso de Traquesangre"] = {
205816,
216140,
},
["Escudo de llamas viles"] = {
205826,
205827,
},
["Conversación del ataque de Sylvanas: introducción 01"] = {
205831,
},
["Conversación del ataque de Sylvanas: cierre 01"] = {
205832,
},
["Conversación del ataque de Cringris: introducción 01"] = {
205833,
},
["Conversación del ataque de Cringris: cierre 01"] = {
205834,
},
["Tame Beast (Mechanical) Visual"] = {
205835,
},
["Reparar balista"] = {
205836,
},
["Balista reparada"] = {
205837,
},
["Balista dañado"] = {
205839,
},
["Jorobado Choca esos Cinco"] = {
205840,
},
["Efecto de aparición de balista"] = {
205841,
205845,
},
["El soñador"] = {
205843,
206000,
206001,
206243,
},
["Lanzamiento: Plantar explosivos"] = {
205846,
},
["Lanzar acorazado"] = {
205847,
205966,
},
["Nave de batalla de la Alianza"] = {
205860,
},
["TEST Ride Ballista"] = {
205864,
},
["TEST Ballista Vehicle Missile"] = {
205867,
},
["Summon Black Rook Hold Keys"] = {
205873,
},
["Embate - Aura de mano derecha"] = {
205879,
},
["Embate - Aura de mano izquierda"] = {
205882,
},
["TEST Flight Aura"] = {
205883,
},
["Descargado"] = {
205886,
},
["TEST Missile"] = {
205887,
},
["TEST Missile IMPACT"] = {
205889,
},
["Crecimiento pestilente"] = {
205902,
205903,
205931,
},
["A toda vela"] = {
205909,
},
["Pisotón bajo"] = {
205911,
},
["Pisotón medio"] = {
205914,
},
["Pisotón alto"] = {
205915,
},
["Lanzar invocaciones de artefacto"] = {
205920,
},
["Cañones de estribor"] = {
205921,
},
["Atuendo de Hardrogg"] = {
205925,
},
["Bien beneficiado"] = {
205929,
},
["Control de daños"] = {
205932,
},
["Inmunidad de la Legión"] = {
205940,
},
["Marca del archidruida"] = {
205944,
},
["Exoesqueleto imbuido"] = {
205947,
},
["Coscorrón alto"] = {
205949,
},
["Coscorrón medio"] = {
205950,
},
["Coscorrón bajo"] = {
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
["Liberar gas"] = {
205962,
},
["Retintín bajo"] = {
205973,
},
["Retintín medio"] = {
205974,
},
["Retintín alto"] = {
205975,
},
["Acorazado de la Horda"] = {
205977,
},
["Vender"] = {
205997,
},
["La aparición del jugador durmiente"] = {
206002,
},
["Simulacro de sueño"] = {
206005,
1241669,
1242507,
},
["Atuendo de Clomprul"] = {
206007,
},
["Sin despertar"] = {
206008,
},
["Atuendo de Boprul"] = {
206009,
},
["Atuendo de Retintul"] = {
206010,
},
["Cancelar/Completar escena - Saludos de druida"] = {
206018,
},
["En la nave"] = {
206024,
},
["Prototipo de carreras Hackaton (Sarah)"] = {
206025,
},
["Invocar Campanilla"] = {
206026,
},
["Honrar la memoria de Centella"] = {
206028,
},
["Choque de puños"] = {
206029,
},
["Nave destruida"] = {
206048,
209429,
250851,
},
["Estocada de arco"] = {
206051,
},
["Flecha perforante"] = {
206061,
},
["Conjunto de pesadilla"] = {
206068,
},
["Navegación"] = {
206077,
206084,
},
["Prueba de Larry de ninfa polimórfica"] = {
206098,
},
["Despertar de la pesadilla"] = {
206101,
206103,
206109,
},
["Posesión de Jeremy"] = {
206124,
},
["Poder del contendiente"] = {
206150,
},
["Carga del contendiente"] = {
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
["Sopesar"] = {
206182,
},
["Sopesamiento"] = {
206183,
258992,
},
["Teletransporte a la Oficina del jefe de correos"] = {
206185,
260816,
260819,
},
["Bomba TORTUGA 02 Crea una criatura bomba"] = {
206199,
},
["Detonar barril de pólvora"] = {
206202,
},
["Bomba TORTUGA 06 Tiempo de lanzamiento de bomba a conejo"] = {
206203,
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
["Autoexplosión de barril de pólvora"] = {
206205,
},
["Aura visual de barril de pólvora"] = {
206208,
},
["Eliminar aura de barril de pólvora"] = {
206217,
},
["Fuego infernal líquido potenciado"] = {
206220,
206581,
206586,
209191,
},
["Vínculos de vileza potenciados"] = {
206221,
206366,
206367,
206370,
206384,
209029,
209086,
},
["Vínculos de vileza"] = {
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
["Campo de interrupción temporal"] = {
206228,
208917,
211832,
},
["Regresar a Tortuga marina"] = {
206240,
},
["Hipnofobia"] = {
206242,
},
["Lanzar invocaciones de cofre"] = {
206244,
},
["Caja celeste de peste"] = {
206253,
},
["Aura de vínculos de encuentro (Sala intacta)"] = {
206261,
},
["Archidruida"] = {
206300,
},
["Aura de aparición de Toogus"] = {
206301,
},
["Aura de aparición de vehículo de Toogus"] = {
206302,
},
["Manifiesto del Azzinoth"] = {
206305,
221148,
221149,
221151,
226932,
227264,
227277,
227281,
},
["Invocar Elemental desatado"] = {
206306,
},
["Meteoro de corrupción"] = {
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
["Invocar alimaña"] = {
206314,
206489,
206550,
206551,
206643,
206644,
206646,
208695,
208784,
212832,
212876,
261096,
261098,
},
["Ventaja injusta"] = {
206317,
209417,
},
["Desolación corrupta"] = {
206323,
206362,
207834,
207983,
207984,
},
["El llamado de la selva"] = {
206332,
336742,
},
["Cadena de Thrayn"] = {
206338,
281573,
},
["Marca de Malfurion"] = {
206353,
},
["Nova de energía"] = {
206358,
},
["Invocar artefactos Arcanos"] = {
206359,
},
["Aparición de portal"] = {
206368,
234803,
},
["Corriente de la peste efervescente"] = {
206372,
},
["Cosmetic - Spawn Legion Structure"] = {
206375,
},
["Fragmento de artefacto misil"] = {
206379,
},
["Mano de fe de Tyr"] = {
206380,
},
["Activar explosión de artefacto"] = {
206381,
},
["Robar luz"] = {
206387,
216944,
},
["PH - Healing Touch/Regrowth Reduce Swiftmend CD"] = {
206389,
},
["Estado del renacimiento de Zakajz"] = {
206390,
},
["Conversation - Boss Fight Start Conversation"] = {
206394,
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
["Invocar guardián - Brann Barbabronce"] = {
206404,
},
["Invocar guardián mantenido - Brann Barbabronce"] = {
206405,
},
["Kill Credit: Cuerno del Cielo"] = {
206410,
},
["Tirador - Orestes capturado"] = {
206411,
},
["Chillido de la Ama de las mareas"] = {
206413,
},
["Location Kill Criteria"] = {
206414,
},
["Death Aura: Test Location"] = {
206415,
},
["La primera, en la frente"] = {
206416,
},
["Pescar bomba"] = {
206417,
206419,
206421,
206422,
206423,
206425,
},
["Cancel Criteria Spell"] = {
206418,
},
["Conversation - Boss Fight Final Phase Conversation"] = {
206426,
},
["Aura actualizada de la última esperanza de Jandvik"] = {
206428,
},
["La Belicista"] = {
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
["Fantasma sombrío cosmético de aparición de hechizo verde"] = {
206435,
},
["Abandonar misión - Armas de guerrero"] = {
206441,
206445,
},
["Aura de saludos"] = {
206443,
206449,
206450,
},
["Lágrimas"] = {
206447,
},
["Barra de hechizo de ejecutar dios antiguo"] = {
206448,
},
["Secretos oscuros - Instrucción de Brann 01"] = {
206451,
},
["Secretos oscuros - Instrucción de Brann 02"] = {
206452,
},
["Secretos oscuros - Instrucción de Brann 03"] = {
206453,
},
["Mejora 2.0 - Esperar al jugador - Refugio"] = {
206454,
},
["¡Ejecutar!"] = {
206455,
206456,
},
["Mejora 2.0 - Esperar al jugador"] = {
206457,
},
["Alma cortada"] = {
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
["Secretos oscuros - Crédito por matar A"] = {
206465,
},
["Zakajz drenado"] = {
206467,
},
["Kill Credit: Test Location"] = {
206468,
},
["Eliminar quebrantador de voluntades en pena"] = {
206469,
},
["Nombredeltalento"] = {
206471,
},
["Enjambre buscador"] = {
206474,
213238,
465204,
465205,
466147,
},
["Hendimiento de caos"] = {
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
["Plaga carroñera"] = {
206480,
212997,
223021,
465201,
465202,
},
["Filtración Arcana"] = {
206482,
206484,
206487,
206488,
208875,
214182,
},
["Desaparecer objetos de la Legión"] = {
206493,
206619,
},
["Ampolla de gas anestésico"] = {
206494,
},
["Aura de muerte: portal del Cruce #1"] = {
206495,
},
["Crédito por matar: portal del Cruce #1"] = {
206496,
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
["Efluvio vil"] = {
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
["Desaparecer alimaña"] = {
206542,
212833,
},
["El Sueño Esmeralda"] = {
206556,
206812,
},
["El maníaco"] = {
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
["Crédito por misión: barril de pólvora abandonado"] = {
206568,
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
["Acelera el paso del tiempo"] = {
206578,
},
["Ralentiza el paso del tiempo"] = {
206587,
},
["Corrigiendo vagón..."] = {
206605,
209013,
},
["Misiones de rastreo limpio: ¿Dónde está nuestro vino?"] = {
206606,
},
["Partículas cronométricas"] = {
206607,
},
["Liberación del tiempo"] = {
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
["Raíces de pesadilla"] = {
206625,
218397,
},
["Crédito por matar: conejito de vagón"] = {
206626,
},
["Crédito por matar: barril de conejito"] = {
206630,
},
["Recolectando granos..."] = {
206631,
209039,
},
["Ordenando cajón..."] = {
206632,
209040,
},
["Crédito por matar: conejito de cajón"] = {
206633,
},
["Corrigiendo banco..."] = {
206634,
209038,
},
["Crédito por matar: conejito de banca"] = {
206635,
},
["Ojo de Leotheras"] = {
206649,
206650,
},
["Contaminación oscura"] = {
206652,
442498,
},
["Hojas pesadilla"] = {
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
["Bazar Mascapiedra"] = {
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
["Marcar desaparición de gatito 2"] = {
206669,
},
["Misiones de rastreo de bandera: ¿Dónde está nuestro vino?"] = {
206670,
},
["Comiendo rocas"] = {
206671,
},
["Destrozar esencia"] = {
206675,
212519,
332239,
332250,
332255,
445466,
1235731,
},
["Acechando"] = {
206676,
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
["Limpieza de la naturaleza"] = {
206681,
},
["Resonancia de la Fuente de la Noche"] = {
206682,
211452,
},
["Aumento temporal"] = {
206683,
},
["Disminución temporal"] = {
206684,
},
["Escupitajo de cobra"] = {
206685,
264059,
},
["Mejora 2.0 [Pícaro|Sub] - Evento - Eviscerar con 5 puntos de combo."] = {
206686,
},
["Agregar invocar celeridad"] = {
206697,
206699,
},
["Agregar invocar ralentizar"] = {
206698,
206700,
},
["Llamas del jefe"] = {
206705,
},
["Haces de llamas"] = {
206710,
},
["Vehículo Cuerno del Cielo: conservar"] = {
206714,
},
["Vehículo de cazador de supervivencia: conservar"] = {
206715,
},
["Vehículo de chamán: conservar"] = {
206716,
},
["Summon Random Vehicle"] = {
206718,
},
["Teletransporte desde Guerra de los Ancestros (Altamontaña)"] = {
206720,
234251,
234252,
234253,
},
["Vehículo de minero: conservar"] = {
206721,
},
["Asedio de Crawliac"] = {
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
["Player Cast Scene Summon"] = {
206734,
208443,
},
["Llamas sagradas"] = {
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
["Cosecha negra"] = {
206744,
208806,
221807,
227757,
},
["Llamas penetrantes"] = {
206750,
206753,
224249,
},
["Zap2"] = {
206754,
},
["Prevehículo aleatorio (zona de aura)"] = {
206759,
},
["Agarre de las sombras"] = {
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
["Fetiche destructor"] = {
206766,
},
["Pesadilla coagulada"] = {
206767,
},
["Corrupción desmesurada"] = {
206774,
206846,
},
["Corte de esencia"] = {
206775,
278501,
279449,
279450,
},
["Vacío de pesadilla"] = {
206776,
206777,
206778,
},
["Sudario sombrío"] = {
206779,
208880,
426736,
1233735,
},
["Cancelar montar huracán azul patarremo"] = {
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
["Rebanadas tóxicas"] = {
206788,
},
["Cortadura tóxica"] = {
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
["Lluvia de lo alto"] = {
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
["Entrar al Sueño"] = {
206813,
},
["Rayo etéreo"] = {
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
239448,
255304,
288560,
293721,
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
["Enviar evento - Muerte de Orestes RP"] = {
206842,
},
["Espada corrupta por el Vacío"] = {
206845,
},
["Herida parásita"] = {
206847,
212294,
227035,
227036,
227037,
},
["Toque de pesadilla"] = {
206855,
},
["Despojar a G'Hanir corrupto"] = {
206858,
206859,
},
["Ursol aparece"] = {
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
["Desaparecer a la realidad"] = {
206872,
},
["Corrupción: realidad inmensurable"] = {
206876,
206878,
206879,
207160,
225900,
},
["Zuecos de nieve ligeros como una pluma de Ullr"] = {
206889,
},
["Agua profanada"] = {
206890,
},
["Efímero"] = {
206895,
326823,
},
["Alma rasgada"] = {
206896,
319416,
351281,
},
["Regeneración entrópica"] = {
206899,
},
["Petrichor Lagniappe"] = {
206902,
},
["Libera a la bestia"] = {
206910,
},
["Barrera caprichosa"] = {
206912,
208839,
209279,
},
["Invocar imagen de Kalec"] = {
206916,
},
["Estallido de hielo"] = {
206921,
},
["PH - Serendipity Has Chance To Fully Reset CD"] = {
206924,
},
["TEST - Color Grading Aura"] = {
206926,
},
["Armadura Arcana"] = {
206932,
206952,
221510,
},
["Represalia sangrienta"] = {
206935,
},
["Eyección de hielo"] = {
206936,
},
["Fisuras del vacío"] = {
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
["Al'maiesh, la cuerda de la esperanza"] = {
206950,
211435,
211440,
211442,
211443,
},
["Pezo pezado"] = {
206955,
206956,
},
["Babosa superior"] = {
206957,
},
["Tiemblen ante mí"] = {
206961,
206962,
212390,
},
["Voluntad de la necrópolis"] = {
206967,
},
["Brecha de casco"] = {
206972,
},
["Baluarte hediondo"] = {
206974,
},
["Invocar al Guardián de G'Hanir"] = {
206979,
206981,
206982,
},
["Mirada sombría"] = {
206983,
456938,
},
["Engendro vil rebelde"] = {
206984,
208869,
208882,
},
["Campo de dispersión"] = {
206985,
210332,
217830,
},
["Teletransporte: Monte Hyjal"] = {
206987,
206988,
228274,
},
["Asalto al Tótem del Trueno"] = {
206992,
206993,
224824,
224827,
},
["Erupción de marea"] = {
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
["Rayo de ataque relámpago"] = {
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
["Intención asesina"] = {
207018,
252191,
252202,
},
["Atormentador"] = {
207029,
240798,
},
["Aura de cañón de Sashj'tar"] = {
207050,
},
["Aura de cañón de Sashj'tar muerta"] = {
207054,
},
["Vientos silbadores"] = {
207055,
207056,
},
["Arpón de Sashj'tar"] = {
207059,
},
["Niebla congelante"] = {
207060,
222532,
222537,
239891,
},
["Eficacia asesina"] = {
207061,
207062,
},
["Ráfaga de taquiones"] = {
207063,
},
["Estallido de Sashj'tar"] = {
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
["Cólera Sagrada pequeña"] = {
207070,
223673,
223675,
},
["Se activa con 34% de salud"] = {
207075,
},
["Se activa al 99% de salud"] = {
207077,
207107,
207534,
209380,
},
["Un 99% de salud"] = {
207078,
207535,
},
["Salud en 34%"] = {
207080,
},
["Invocar: Guardián de Theryn"] = {
207082,
},
["Mantener invocación: Theryn"] = {
207083,
},
["Quemazón de Cólera Sagrada"] = {
207086,
},
["Cadenas de las mareas"] = {
207088,
},
["_JKL - No Agro"] = {
207089,
},
["Olas sacudidoras"] = {
207092,
},
["Mano de Llama vil"] = {
207098,
},
["Canalizar cólera sagrada"] = {
207099,
},
["Vida corta"] = {
207100,
},
["Manos viles"] = {
207101,
218209,
},
["Revertir Montar a Atraquitos"] = {
207102,
224977,
},
["Montar a Atraquitos"] = {
207103,
},
["Atenuación rúnica"] = {
207104,
221322,
},
["Salud a un 16%"] = {
207105,
},
["Se activa con salud a un 16%"] = {
207106,
},
["Salud a un 99%"] = {
207109,
},
["Vendas de tejido triple"] = {
207112,
},
["Acumulación de vendas"] = {
207115,
},
["Desesperación del pozo"] = {
207117,
208483,
},
["Empuje del mar"] = {
207118,
210029,
210030,
210031,
210032,
210033,
},
["Invocar Engendro de carne"] = {
207121,
},
["Invoca a Mylra en Dalaran"] = {
207124,
},
["Invoca a Picotormenta en Dalaran"] = {
207125,
},
["Setelo"] = {
207126,
},
["Arma rúnica hambrienta"] = {
207127,
},
["Teletransporte al agujero de gusano"] = {
207136,
},
["Variante de mejora de poder aleatoria"] = {
207138,
},
["Destrucción purificadora"] = {
207141,
207327,
207328,
},
["Eyección abisal"] = {
207143,
1231477,
1231482,
1231483,
},
["Presa inmovilizada"] = {
207144,
207149,
},
["Erupción del vacío"] = {
207145,
207148,
207381,
228360,
228361,
284506,
284511,
284512,
285431,
303870,
304709,
},
["Conversación: Llegada de Valtrois"] = {
207152,
},
["Que te lleve la bruma"] = {
207154,
207155,
},
["Infestación de Hocicomugre"] = {
207156,
207157,
},
["Dando"] = {
207158,
227027,
227029,
},
["Ataque sorpresa de los kóbolds"] = {
207159,
},
["Poderío de la abominación"] = {
207161,
207165,
211831,
},
["Carámbano cegador"] = {
207167,
317898,
},
["Se acerca el invierno"] = {
207170,
207171,
211794,
391805,
},
["Destruir artefacto: pícaro Forajido"] = {
207176,
},
["Destruir artefacto: paladín de Reprensión"] = {
207177,
},
["Destruir artefacto: druida de Restauración"] = {
207178,
},
["Destruir artefacto: cazador de demonios de venganza"] = {
207179,
},
["Mirror Image Spawn Cosmetic"] = {
207180,
},
["Destruir artefacto: cazador de demonios de caos"] = {
207181,
},
["Mirror Image Death Cosmetic"] = {
207182,
},
["Recupera al Cuerno del Cielo"] = {
207183,
207184,
},
["Protección volátil"] = {
207188,
},
["Ping Tyrande 1"] = {
207189,
},
["Seguidor: Taran Zhu"] = {
207190,
207217,
},
["Ping Tyrande 2"] = {
207191,
},
["Ping Tyrande 3"] = {
207192,
},
["Ping Tyrande 4"] = {
207193,
},
["Misiones de Kell aceptadas"] = {
207198,
},
["Armas de Alamuerte"] = {
207201,
207202,
207204,
207205,
},
["Escudo de escarcha"] = {
207203,
440857,
},
["Rompeolas"] = {
207206,
259232,
277216,
426762,
},
["Ping Tyrande 0"] = {
207208,
225112,
},
["Destruir artefacto: Thas'dorah"] = {
207216,
},
["Destruir artefacto: Titánica"] = {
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
["Seguidor: Sylara Canto férreo"] = {
207223,
},
["Seguidor: Aegira"] = {
207225,
},
["Jadeo de destrucción"] = {
207226,
207229,
215705,
},
["Construir ballesta"] = {
207227,
},
["Distorsionar Fuente de la Noche"] = {
207228,
207234,
220925,
228335,
},
["Arpón improvisado"] = {
207231,
},
["Seguidor: Clamatormentas Mylra"] = {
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
["Seguidor: Scaldius"] = {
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
},
["Seguidor: Calydus"] = {
207247,
},
["Seguidor: Jubeka Domasombras"] = {
207248,
},
["Seguidor: Kira Almaíra"] = {
207250,
},
["Seguidor: Shinfel Juraplaga"] = {
207251,
},
["Seguidor: Zinnin Smythe"] = {
207252,
},
["Seguidor: Gemelas Eredar"] = {
207254,
},
["Gotas potenciadas"] = {
207255,
},
["Engendrador de murciélagos"] = {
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
["Se activa con 5% de salud"] = {
207262,
},
["Salud en 5%"] = {
207263,
},
["Llagas explosivas"] = {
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
["El consejo del titán oscuro"] = {
207271,
},
["Celador de la Muerte"] = {
207273,
},
["Revelación de Destromath"] = {
207276,
},
["La batalla final de Belo'vir"] = {
207277,
207283,
},
["Bloqueo arcano"] = {
207278,
},
["Mejora 2.0 - Combate de botín"] = {
207279,
},
["Rugido de los Siete leones"] = {
207280,
207318,
},
["Reina ascendente"] = {
207285,
207288,
},
["Suramar"] = {
207286,
455253,
},
["Colócate en fase de Celador de la Muerte"] = {
207287,
},
["Asalto profano"] = {
207289,
},
["Mirada inmovilizante"] = {
207293,
207488,
},
["Alteración temporal"] = {
207300,
225138,
225766,
225767,
225768,
225769,
225770,
225771,
225772,
294491,
419596,
},
["Destruir artefacto: Caballero de la Muerte de Sangre"] = {
207303,
},
["Castigador"] = {
207305,
207387,
212988,
225413,
},
["Destruir artefacto: Caballero de la Muerte de Escarcha"] = {
207306,
},
["Destruir artefacto: Caballero de la Muerte Profano"] = {
207307,
},
["Destruir artefacto: Druida de equilibrio"] = {
207308,
},
["Destruir artefacto: Druida salvaje"] = {
207309,
},
["Destruir artefacto: Druida guardián"] = {
207310,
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
["Destruir artefacto: Garfa Corva"] = {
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
["Tyrande y Elothir 1"] = {
207322,
},
["Destruir artefacto: Mago Arcano"] = {
207329,
},
["Destruir artefacto: Mago de Fuego"] = {
207330,
},
["Destruir artefacto: Mago de Escarcha"] = {
207331,
},
["Destruir artefacto: Monje Maestro cervecero"] = {
207332,
},
["Destruir artefacto: Monje Tejedor de niebla"] = {
207334,
},
["Destruir artefacto: Monje Viajero del viento"] = {
207335,
},
["Destruir artefacto: Paladín Sagrado"] = {
207336,
},
["Destruir artefacto: Paladín de Protección"] = {
207337,
},
["Destruir artefacto: Sacerdote de Disciplina"] = {
207338,
},
["Destruir artefacto - Sacerdote sagrado"] = {
207339,
210423,
},
["Destruir artefacto: Sacerdote de las Sombras"] = {
207340,
},
["Espíritu de Zephyrus"] = {
207341,
},
["Diseño de Aldrachi"] = {
207343,
391409,
},
["Robo de esencia"] = {
207344,
1257500,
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
["Zonas anegadas"] = {
207348,
},
["Árbitro oscuro"] = {
207349,
212412,
},
["Fantasma en la niebla"] = {
207351,
207524,
207527,
},
["Hojas de guerra afiladas"] = {
207352,
},
["Caricia de la Madre de las mareas"] = {
207354,
209950,
},
["Sentido de la urgencia"] = {
207355,
208416,
},
["Actualizaciones existentes"] = {
207356,
},
["Charcos de marea"] = {
207358,
},
["PH - Denounce Increases Damage"] = {
207359,
207367,
},
["Decreto de la reina"] = {
207360,
208899,
299250,
302161,
302266,
302267,
},
["Destruir artefacto: Espadas del Príncipe Caído"] = {
207361,
},
["Mantenimiento acumulativo"] = {
207362,
208205,
228948,
},
["Destruir artefacto: Fauce de los Malditos"] = {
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
["Teletransporte arriba de la Aguja de la Ciudadela Violeta - Islas Quebradas"] = {
207368,
},
["Destruir artefacto: Puños de los Cielos"] = {
207369,
},
["Teletransporte abajo de la Aguja de la Ciudadela Violeta - Islas Quebradas"] = {
207370,
},
["Teletransporte abajo de la Aguja de la Ciudadela Violeta - Vientomuerto"] = {
207371,
},
["Mejora 2.0 [Pícaro|Asesino] - Combate avanzado A - Vigía"] = {
207372,
},
["Cielo vil"] = {
207373,
225515,
},
["Teletransporte arriba de la Aguja de la Ciudadela Violeta - Vientomuerto"] = {
207374,
},
["Fuerza infernal"] = {
207375,
},
["Destruir artefacto: Apocalipsis"] = {
207377,
},
["Destruir artefacto: Cosechadora Vientomuerto"] = {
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
["Vacío espeluznante"] = {
207384,
314598,
314600,
314601,
1281635,
1281636,
},
["Flores de primavera"] = {
207385,
207386,
},
["Destruir artefacto: pícaro de asesinato"] = {
207388,
},
["Destruir artefacto: pícaro de sutileza"] = {
207389,
},
["Destruir artefacto: chamán elemental"] = {
207390,
},
["Destruir artefacto: chamán de mejora"] = {
207391,
},
["Destruir artefacto: chamán de restauración"] = {
207392,
},
["Destruir artefacto: brujo de aflicción"] = {
207393,
},
["Destruir artefacto: brujo de demonología"] = {
207394,
},
["Destruir artefacto: brujo de destrucción"] = {
207395,
},
["Destruir artefacto: guerrero de armas"] = {
207396,
},
["Destruir artefacto: guerrero de furia"] = {
207397,
},
["Destruir artefacto: guerrero de protección"] = {
207398,
},
["Tótem de protección ancestral"] = {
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
["Temporizador de aura de guardián marchito"] = {
207403,
},
["Destruir todos los artefactos"] = {
207405,
},
["Tallador de alma"] = {
207407,
214740,
214743,
216188,
216192,
216196,
216218,
},
["Corrupción: locura"] = {
207409,
},
["Nova del vacío"] = {
207410,
207439,
224055,
271724,
},
["Zakajz cuidador de fase 2"] = {
207414,
},
["Area Trigger Cylinder Increment Scale Test"] = {
207415,
},
["Marca de las pesadilla"] = {
207419,
},
["Ping Tyrande 5"] = {
207425,
},
["Ping Tyrande 6"] = {
207426,
},
["Tyrande monta a AshAlah"] = {
207427,
},
["Ópera prima de Xavaric"] = {
207428,
207472,
},
["Marchito encantado"] = {
207429,
},
["Energía 100%"] = {
207430,
285891,
},
["Equipar a G'Hanir corrupto"] = {
207431,
},
["Crear respaldo de G'Hanir corrupto"] = {
207432,
208482,
},
["Energía 50%"] = {
207434,
},
["Visual de orbe purificador temporal"] = {
207435,
},
["Aturdir eliminar encanto"] = {
207436,
},
["Energía 75%"] = {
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
["Crédito - Energía absorbida"] = {
207449,
211693,
},
["Falla sagrada"] = {
207452,
},
["Disolver cosmético"] = {
207454,
},
["Nightmare Seed Spawn"] = {
207455,
},
["Viaje espiritual de Cuenca del Río"] = {
207457,
},
["Esporas de pesadilla"] = {
207458,
223423,
223427,
},
["Sembrar semillas de Pesadilla"] = {
207460,
207471,
},
["Apuesta de caza"] = {
207461,
207473,
},
["Relleno grande de Cólera Sagrada"] = {
207477,
},
["Un 35% de salud"] = {
207479,
},
["Se activa al 35% de salud"] = {
207480,
},
["Teletransporte desde Viaje espiritual"] = {
207483,
},
["Cancelar Forma de oso"] = {
207484,
},
["Abandonar aura lo cancela"] = {
207485,
225350,
},
["Desafío de caza completado"] = {
207489,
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
["Crédito - Energía expulsada"] = {
207494,
},
["Protección ancestral"] = {
207495,
207498,
429271,
465022,
465023,
465024,
},
["Sobrecarga de vacío concentrado"] = {
207496,
},
["Entrar al cañón"] = {
207497,
},
["Explosión de arpón"] = {
207499,
207500,
207504,
},
["Explosión de propagador vil"] = {
207508,
},
["Se activa al 65% de salud"] = {
207515,
},
["Un 65% de salud"] = {
207517,
},
["Se activa al 90% de salud"] = {
207518,
},
["Un 90% de salud"] = {
207519,
},
["Sello de Chatoyant"] = {
207523,
},
["Odio eterno"] = {
207528,
213479,
213480,
},
["Crédito - Cualquier aguja destruida"] = {
207529,
},
["PH - Penance Mana Cost Reduction"] = {
207538,
},
["Haces"] = {
207544,
337710,
},
["Diadema de fuego de dragón Darckli"] = {
207547,
},
["Tolerancia al dolor"] = {
207549,
},
["Teletransporte: Bóveda del Nexo"] = {
207551,
207901,
208013,
211719,
},
["Renacimiento totémico"] = {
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
["Risco Clamor"] = {
207571,
207572,
},
["Saqueando el cuerpo"] = {
207577,
207590,
},
["Llamada del Árbol Madre"] = {
207582,
207583,
},
["Aumenta el conocimiento de artefactos"] = {
207586,
219978,
227852,
236302,
236477,
236488,
236489,
236490,
},
["Ilterendi, la joya de la corona de Lunargenta"] = {
207587,
207589,
},
["Crear fetiche de maleficios"] = {
207596,
},
["Actualizar auras de zona de jugador"] = {
207597,
},
["Inmortalidad del rico del páramo"] = {
207599,
},
["Tajo infeccioso"] = {
207601,
},
["Objeto inmoral"] = {
207603,
},
["Luz de la Crematoria"] = {
207604,
},
["Kill Credit: \"Survival of the Fittest\" Bear"] = {
207605,
},
["Fuerza de Ferren Marcus"] = {
207614,
},
["Don de la Val'kyr dorada"] = {
207628,
378279,
393879,
},
["Paso a las sombras"] = {
207629,
207706,
},
["Tributo a Todd Borden - Visual de hechizo"] = {
207632,
},
["Susurro de los Nathrezim"] = {
207633,
207635,
},
["Despertando del sueño"] = {
207634,
207636,
207814,
},
["Summon Fierce Hatchling"] = {
207638,
},
["Invocar al Cometa de Tak-Tak (escenario Bosque de Jade 1)"] = {
207641,
},
["Invocar al Cometa de Tak-Tak (gesta Bosque de Jade 2)"] = {
207651,
},
["Invocar mensajero después de la gesta"] = {
207653,
},
["Heridas de pesadilla"] = {
207662,
},
["Mirada de pesadilla"] = {
207663,
210931,
219030,
219031,
311520,
311522,
311523,
},
["Último aliento de Anund"] = {
207664,
215209,
215210,
},
["Sigilos concentrados"] = {
207666,
},
["Acechadracos"] = {
207670,
207671,
},
["Presencia del guardián"] = {
207672,
},
["Rastreador de energía"] = {
207677,
229929,
234632,
236630,
236633,
236634,
239338,
268745,
270561,
286645,
287213,
287243,
292979,
296465,
325852,
331565,
348739,
},
["Silenciar"] = {
207678,
220543,
226452,
247698,
},
["Disolver"] = {
207679,
209267,
218089,
228572,
233280,
233680,
237075,
253647,
274467,
307472,
307478,
368161,
373572,
373574,
373575,
373576,
373577,
373621,
1230573,
1231037,
1233506,
1233690,
1246992,
1266417,
1292629,
},
["Desciende al Trono de las Mareas"] = {
207683,
},
["Parratrampa"] = {
207686,
},
["Invocar Tótem de parratrampa"] = {
207687,
},
["Cuartel"] = {
207688,
218416,
227295,
282317,
285158,
},
["Consumirse"] = {
207689,
},
["Invocar a Ursol"] = {
207691,
},
["Cinidaria, el parásito"] = {
207692,
},
["Golpe simbiótico"] = {
207694,
},
["Corcho de lata de gusanos"] = {
207695,
231291,
},
["Corcho de cabeza de gato de juguete"] = {
207696,
231319,
},
["Corcho de pato"] = {
207698,
231341,
},
["Corcho de múrloc"] = {
207699,
231349,
},
["Corcho muy grande"] = {
207700,
},
["Locura de Mangaza"] = {
207701,
},
["Camuflar"] = {
207702,
},
["Sin oscuridad"] = {
207703,
},
["Velocidad demoníaca"] = {
207704,
},
["Engendrar lobos"] = {
207708,
},
["ChannelCastDirected"] = {
207710,
},
["Sangrita"] = {
207711,
207757,
209984,
211664,
211682,
1218128,
1224133,
},
["Aumentar nivel de objeto"] = {
207713,
208142,
211996,
211997,
240855,
240857,
240858,
428324,
436448,
436449,
436450,
436451,
436452,
436453,
436454,
440514,
440538,
1219105,
},
["Presencia el vacío"] = {
207720,
},
["El toque doloroso de los gemelos"] = {
207721,
207724,
},
["Desinvocar"] = {
207723,
},
["Mochila de viajero"] = {
207725,
},
["Kill Credit: Kira Almaíra"] = {
207726,
209987,
},
["Descarga descomunal"] = {
207729,
},
["¡Hidromiel para la sed!"] = {
207733,
},
["Infusión de lodo"] = {
207734,
},
["Cosmetic - Combat Attack 2HL - With Impact"] = {
207735,
},
["Duelo sombrío"] = {
207736,
207756,
210558,
},
["Muerte y penumbra"] = {
207737,
},
["Ardiendo en vida"] = {
207739,
207760,
},
["Llave de Kalyndras"] = {
207745,
},
["Evento - Azuregos liberado"] = {
207746,
},
["Marcar draco de la tormenta"] = {
207749,
207751,
},
["Evento - Azuregos sanado"] = {
207750,
},
["Transformación de Azuregos"] = {
207752,
207763,
207897,
},
["Invocar a Azuregos"] = {
207754,
207755,
207838,
211724,
211725,
},
["Conversation - Azuregos Greeting"] = {
207758,
},
["Oscuro"] = {
207759,
278372,
},
["Control de Sangrita"] = {
207761,
209985,
},
["Suero de pesadilla"] = {
207764,
},
["Corazón de piedra de Ayala"] = {
207767,
},
["Impacto del vacío"] = {
207768,
207813,
},
["Liberación del Gris"] = {
207774,
207828,
},
["La furia de Fujieda"] = {
207775,
207776,
},
["Diluvio"] = {
207778,
252159,
363895,
363897,
462486,
462488,
462603,
1252978,
},
["Cólera Ceann-Ar"] = {
207779,
207780,
},
["Ritual de los vientos"] = {
207781,
},
["Conversation - Azuregos Trapped"] = {
207782,
207783,
207784,
207785,
207786,
},
["Conversation - Azuregos Freed"] = {
207787,
207788,
207789,
207790,
211721,
211726,
},
["Marcar a Azuregos - Correr al Librarium"] = {
207793,
208029,
},
["Invocar a Allari la Comealmas"] = {
207795,
},
["Invocar oponente"] = {
207796,
207823,
207829,
253669,
255336,
262608,
},
["Evento - Aparición previa de jefe de energía"] = {
207797,
},
["Evento - Aparición de jefe de energía"] = {
207798,
},
["Aparición de Sentencia divina"] = {
207799,
},
["Abrumado por la Oscuridad"] = {
207801,
},
["Baliza de señalización"] = {
207806,
},
["Activar con salud al 40"] = {
207808,
},
["Reaccionar - Salud sobre 40"] = {
207809,
},
["Frasco de la noche solemne"] = {
207815,
208182,
210385,
215224,
},
["Aura de pistola"] = {
207817,
},
["Inicializar - Normal"] = {
207821,
},
["Mejora 2.0 - Temp - Compensación de daño"] = {
207822,
},
["Nova corruptora"] = {
207830,
225896,
},
["Gran Trígono"] = {
207831,
},
["Conjunción"] = {
207832,
},
["Marcar a Azuregos - Correr a la Falla"] = {
207836,
},
["Conversation - Rift"] = {
207837,
211763,
},
["Evento - Falla alcanzada"] = {
207839,
},
["Marcar a Azuregos - RP después de Librarium "] = {
207840,
},
["Guanteletes de Escama tormentosa de Kakushan"] = {
207841,
207844,
},
["Manos sacrificadas de Kargath"] = {
207845,
207846,
},
["Descenso vil"] = {
207847,
},
["Bestia interior"] = {
207852,
207854,
207855,
},
["Contaminación oscurecida"] = {
207853,
},
["La segunda prueba"] = {
207858,
},
["Descarga oscurecida"] = {
207859,
441730,
},
["Abandono"] = {
207860,
208172,
210060,
},
["Aura de tormenta"] = {
207864,
207869,
207875,
},
["Aullido estremecehuesos"] = {
207865,
},
["Soplando en ráfagas"] = {
207867,
},
["Nombre del jugador Aura de Marca del cazador de Adam"] = {
207874,
},
["PH - Blocks Generate Rage"] = {
207877,
},
["PH - Blocks Generate Rage - Energize"] = {
207878,
},
["Vasija de reivindicación"] = {
207882,
208364,
},
["Transformación de aparición"] = {
207884,
},
["Cristalino"] = {
207885,
309463,
},
["Reunión entre Erunak y Murky"] = {
207894,
},
["Marcar a Azuregos - Portal de El Nexo RP"] = {
207896,
},
["PH - Radiance Heals More and Applies Full Duration Atonement"] = {
207898,
},
["Crear cargamento - Tropa - Monje - Niuzao - Iniciado del buey"] = {
207899,
},
["Construir tropa - Estudiante de Niuzao - Iniciado del buey"] = {
207900,
},
["Invocar objetivo de defensa"] = {
207902,
},
["Ráfaga de lava rompehielo"] = {
207904,
},
["Miembro de grupo de Lea"] = {
207905,
208528,
},
["Intensidad ardiente"] = {
207906,
207907,
215813,
215815,
215816,
},
["Aft Rope Beam Beam"] = {
207910,
},
["Discurso de Otoño Nublo"] = {
207911,
},
["Engendro de Bilaal"] = {
207916,
},
["Andanada apestada"] = {
207920,
207978,
},
["Marcar a Tyrande 7"] = {
207921,
},
["Haz frontal del Haz de cuerda"] = {
207922,
},
["Invocar Cometa de Tak-Tak (Isla Errante TO 1)"] = {
207924,
},
["Invocar Cometa de Tak-Tak (Isla Errante TO 2)"] = {
207928,
},
["Estado de manos de diablillo"] = {
207929,
},
["Aura de barra de hechizo: barra de metal"] = {
207931,
},
["Piedra de lágrima de Elune"] = {
207932,
},
["Mejora 2.0 [Pícaro|Asesino] - Combate avanzado B - Vigía"] = {
207933,
},
["Verter escoria"] = {
207934,
},
["Aura de barra de hechizo: escoria fundida"] = {
207935,
},
["Aura de barra de hechizo: molde"] = {
207936,
},
["Ursol"] = {
207937,
},
["Edraith, vínculos de Aglaya"] = {
207943,
},
["Light's Wrath Default"] = {
207945,
},
["Controlando"] = {
207949,
211759,
251385,
251387,
251566,
255574,
263791,
272689,
321675,
},
["Golpe oscuro de Sacrolátigo"] = {
207952,
207953,
337111,
386986,
},
["Llamas de la represalia"] = {
207960,
},
["Kill Credit: El Gris"] = {
207962,
},
["Centellas de la cólera"] = {
207966,
},
["Esquirla del Exodar"] = {
207970,
},
["Ira concentrada"] = {
207982,
},
["Nube de Sombras"] = {
207986,
207987,
},
["Criterio: Cuartel #1"] = {
207989,
},
["Cancelar aura: Cuartel #1"] = {
207990,
},
["Mayla Altamontaña está cerca"] = {
207992,
},
["Cólera de luz controlada"] = {
207993,
207996,
},
["Ojo del Vacío Abisal"] = {
207994,
},
["Fuego del Vacío Abisal"] = {
207995,
},
["Cadenas glaciales"] = {
207997,
208003,
232730,
414191,
414192,
},
["Frío del Vacío Abisal"] = {
207998,
},
["Choque del Vacío Abisal"] = {
207999,
},
["Comenzar la prueba"] = {
208000,
228814,
},
["Poder en una vasija"] = {
208002,
246978,
},
["Crear cargamento - Tropa - Monje - Xuen - Iniciado de tigre"] = {
208016,
},
["Construir tropa - Estudiante de Xuen - Iniciado de tigre"] = {
208017,
},
["Andar del sátiro de las sombras"] = {
208436,
208440,
224914,
},
["Crear cargamento - Tropa - Monje - Chi-Ji - Iniciado de grulla"] = {
208018,
},
["Construir tropa - Estudiante de Chi-Ji - Iniciado de grulla"] = {
208019,
},
["Marcar a Tyrande 6.5"] = {
208020,
},
["Kill Credit: Ritssyn Llamafruncida"] = {
208021,
211645,
},
["Invocar a Mayla"] = {
208022,
208023,
},
["Invocar a Cielo Gris"] = {
208024,
208025,
},
["Vínculo del vacío"] = {
208026,
},
["Eclipse de Katsuo"] = {
208045,
},
["Bilis vil"] = {
208049,
251018,
},
["Secreto de Sephuz"] = {
208051,
208052,
226262,
236763,
},
["Invocar a Kal"] = {
208053,
},
["Liberación cronométrica"] = {
208061,
},
["Invocar animales"] = {
208062,
},
["Invocar a Angus Puño de Hierro"] = {
208063,
208417,
},
["Luz de T'uure"] = {
208065,
210807,
},
["Invocar oso"] = {
208066,
210585,
423783,
},
["Destruir artefacto: Cólera de luz"] = {
208067,
},
["Cancelar invocar oso"] = {
208070,
208074,
208077,
},
["Invocar roc"] = {
208073,
},
["Invocar gato"] = {
208076,
329850,
329851,
329885,
329888,
423802,
},
["Demonio de las Sombras parásito"] = {
208079,
208641,
210425,
221087,
221089,
},
["Brazaletes de asalto de Rhonin"] = {
208080,
208081,
},
["Invocar a Sylara Corazón Oscuro"] = {
208084,
},
["Credit - Portal Taken"] = {
208087,
},
["Cuchilla de Friosombra"] = {
208088,
},
["Estratagema atemporal"] = {
208091,
},
["Crédito por matar: Shinfel Juraplaga"] = {
208092,
},
["Adelee habla con Erunak"] = {
208096,
},
["Imagen de Kalec"] = {
208097,
},
["Toque ardiente de Koralon"] = {
208099,
},
["Conversación de entrada a combate"] = {
208104,
},
["Conversación de a punto de comenzar"] = {
208105,
},
["Conversación del medio"] = {
208106,
},
["Conversación cerca del final"] = {
208107,
},
["Conversación de la muerte de Ysera"] = {
208108,
},
["Conversation - Nexus-Prince"] = {
208110,
208111,
208112,
208113,
},
["Cruz"] = {
208115,
367467,
},
["Muy enfadada"] = {
208117,
},
["¡Lo único que haces es EMPEORAR las cosas!"] = {
208122,
},
["Cancelar aura de rastreo"] = {
208124,
228351,
232891,
241335,
},
["Hechizo de completar/abandonar la invasión de la Legión compartida"] = {
208129,
},
["Invocar cristal atenuante"] = {
208132,
208136,
},
["Shared Legion Invasion Complete/Abandon Spell 2"] = {
208138,
},
["Encender fuego"] = {
208143,
215625,
1275548,
},
["Comenzar"] = {
208144,
342976,
472364,
1215063,
1215064,
},
["Enviar al inicio"] = {
208145,
228476,
},
["Agarre de Lady Vashj"] = {
208146,
208147,
},
["Aparición gradual de Viaje espiritual"] = {
208150,
},
["Cancelar T1 aura de rastreo"] = {
208152,
},
["Crédito por matar: Ernest Carlisle"] = {
208153,
},
["Pintura de guerra"] = {
208154,
},
["Cancelar invocar cristal atenuante"] = {
208155,
},
["Teletransporte a Mesa"] = {
208156,
},
["Niebla de Viaje espiritual"] = {
208160,
},
["Draugr, Faja del Rey Eterno"] = {
208161,
224166,
},
["Teletransporte a Sepulcher"] = {
208162,
},
["Brebaje de tormenta"] = {
208163,
208169,
208187,
218569,
218574,
233192,
},
["Liberar vasija"] = {
208164,
},
["Alma marchita"] = {
208165,
236076,
346913,
1253842,
1253844,
1293781,
},
["Rompiendo lazos"] = {
208171,
},
["Agarre de Illidan: Lanzar"] = {
208173,
},
["Peso de la tierra"] = {
208177,
},
["Baldíos - Sitio de rescate #1"] = {
208178,
208180,
},
["Hechizo de completar/abandonar compartido 2"] = {
208183,
},
["Hechizo de completar/abandonar compartido 1"] = {
208184,
208311,
},
["Cabra de Cuerno Gris"] = {
208185,
},
["Presencia oscura"] = {
208186,
208196,
216264,
216265,
368986,
1227624,
},
["MODELO - Tecnología de retorno de hogar"] = {
208188,
},
["El atrapasueños esmeralda"] = {
208190,
224706,
},
["Esencia de infusión"] = {
208191,
},
["Mosquete de chatarra"] = {
208193,
},
["Ira aislada"] = {
208194,
208201,
208203,
208211,
},
["Cabra amarrada"] = {
208198,
},
["Energía vil manipulada"] = {
208199,
},
["Quitar cuerda"] = {
208204,
},
["Muda de Nazjatar intacta"] = {
208207,
},
["Protectores de Ailuro"] = {
208209,
226014,
},
["Evento Salvar a Hiro"] = {
208212,
208233,
208234,
208235,
208236,
},
["Previsión de Norgannon"] = {
208213,
208215,
234797,
236373,
236374,
236375,
236380,
236430,
236431,
1221409,
1221410,
1221413,
1221414,
1221415,
},
["Paso firme de Skysec"] = {
208218,
208219,
},
["Sabiduría de Aman'Thul"] = {
208220,
208221,
214062,
},
["Sablazo"] = {
208222,
208223,
224807,
257616,
294741,
1233918,
},
["Tromba de mosquetes"] = {
208226,
208227,
},
["Determinación doble"] = {
208228,
},
["Conversación: Dar elixir"] = {
208231,
},
["Invocar a Hiro: Invocar"] = {
208238,
},
["Invocar a Hiro"] = {
208239,
208421,
},
["Create TH Conversation"] = {
208241,
215162,
215163,
215379,
215408,
215609,
216237,
228498,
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
262068,
262866,
268661,
275716,
},
["Cabeza parlante de Kanthor"] = {
208249,
},
["Esencia de G'Hanir"] = {
208253,
214845,
218889,
},
["Conducto de energía arcana"] = {
208274,
210466,
},
["Infestación debilitante"] = {
208278,
},
["Desprendimiento"] = {
208281,
},
["Promesa de Elune, la diosa luna"] = {
208283,
},
["Poder de Elune, la diosa luna"] = {
208284,
},
["Forma de Pesadilla"] = {
208288,
208289,
},
["Polvo de Pesadilla"] = {
208290,
},
["Reflejo del clon negativo"] = {
208293,
},
["Montura reflejo negativo"] = {
208296,
208297,
},
["Aura de muerte: sitio de rescate #1"] = {
208298,
},
["Las Hojas de Guerra Aldrachi"] = {
208299,
208300,
208301,
208302,
208325,
225107,
},
["Conversación de múrloc poseído"] = {
208309,
},
["Baldíos - Portal #1"] = {
208313,
208314,
},
["El Encierro del Formaferal"] = {
208319,
},
["Resistencia de Toranaar"] = {
208323,
},
["Recuperar anillo"] = {
208327,
},
["Deforestador de combate"] = {
208328,
},
["Bajo control mental"] = {
208330,
},
["Añadiendo veneno"] = {
208331,
208333,
},
["Drenando..."] = {
208334,
208335,
234072,
234073,
},
["Claustro eterno de Elize"] = {
208342,
},
["Ruptura del Vacío"] = {
208345,
301395,
1249708,
1252156,
1261246,
1261249,
1262036,
1263730,
1263964,
1263965,
1270184,
1279889,
1279890,
1279931,
1283465,
},
["Descarga corrupta"] = {
208355,
208362,
208363,
208385,
208386,
208387,
212124,
},
["Llamar a Águila esquelética"] = {
208357,
},
["Héroe de la Alianza"] = {
208359,
},
["Sobrecargando"] = {
208367,
208368,
283390,
412253,
1293942,
1298106,
},
["Ecos del Vacío"] = {
208369,
208413,
213531,
213534,
213650,
215668,
215669,
215875,
215879,
215906,
215918,
216295,
279157,
317092,
},
["Etapa 3 Conversación de introducción"] = {
208377,
224967,
},
["Conversación del final de la fase"] = {
208379,
224951,
},
["Se activa al 49% de salud"] = {
208381,
},
["Oscuridad necroscura"] = {
208392,
250243,
},
["Invocar a Li Li Cerveza de Trueno"] = {
208397,
},
["Voluntad de Valeera"] = {
208402,
208403,
},
["Sombra volátil"] = {
208405,
208406,
208409,
230035,
},
["Flecha"] = {
208407,
372516,
373099,
373100,
373102,
373103,
373104,
373105,
373115,
373117,
373118,
373119,
},
["Furia desatada de Liadrin"] = {
208408,
208410,
},
["Fragmento de Friosombra"] = {
208414,
},
["Invocar a Sylara"] = {
208419,
},
["Disco de efecto de montura"] = {
208423,
},
["Sudario de la pesadilla"] = {
208424,
209951,
209957,
},
["Etapa 3 Conversación de cierre"] = {
208425,
},
["Extrayendo magia"] = {
208427,
210241,
},
["Conversación: Mayla y Ulan 01"] = {
208429,
},
["Conversación: Mayla y Ulan 02"] = {
208430,
},
["Corrupción: Descenso a la Locura"] = {
208431,
},
["Val'Sharah - Escena de selección de Tyrande - JSB"] = {
208444,
},
["Crédito por matar de Malfurion"] = {
208446,
},
["Ídolo de las sombras"] = {
208462,
208463,
},
["Vapuleadura necrótica"] = {
208470,
},
["Suscitar desconfianza"] = {
208478,
248709,
254335,
276677,
307006,
333669,
351415,
442045,
},
["Invocar al Consejo"] = {
208479,
},
["Prueba de error de Llama vil"] = {
208481,
},
["La Necroscuridad - Resumen"] = {
208487,
},
["Héroe de la Horda"] = {
208489,
253081,
},
["Etapa 4 Conversación de introducción"] = {
208490,
},
["Poder en un recipiente 01"] = {
208492,
},
["Poder en un recipiente 02"] = {
208493,
},
["Poder en un recipiente 03"] = {
208494,
},
["Aparece Krosus"] = {
208495,
},
["Poder en un recipiente - Activador de conversación"] = {
208497,
},
["Temblor de cámara tras terremoto 3s"] = {
208509,
223751,
},
["Alma cristalizada"] = {
208510,
},
["Adiós, Legión"] = {
208511,
},
["Etapa 4 Conversación de Krosus"] = {
208512,
},
["Costa Quebrada completada"] = {
208513,
208516,
},
["Generic - Register with Target as Health Listener"] = {
208518,
},
["Generic - Unregister with Target as Health Listener"] = {
208519,
},
["Invocar a Lea"] = {
208521,
},
["Cancelar aura de Lea"] = {
208526,
},
["Conversación del ataque de Sylvanas - Introducción 02"] = {
208530,
},
["Conversación del ataque de Cringris - Introducción 02"] = {
208531,
},
["Conversación del ataque de Cringris - Salida 02"] = {
208532,
},
["Protector de oleada"] = {
208534,
},
["Caminata esmeralda"] = {
208538,
},
["Baluarte rúnico"] = {
208542,
208544,
208547,
209177,
209307,
},
["Hemet Nesingwary - Sin pantalones"] = {
208543,
},
["Espíritus angustiados"] = {
208545,
208546,
213897,
213898,
216961,
},
["Efecto de Burbuja"] = {
208553,
},
["Marcar a Tyrande 1 (Horda)"] = {
208555,
},
["Marcar a Tyrande 2 (Horda)"] = {
208556,
},
["Marcar a Tyrande 3 (Horda)"] = {
208557,
},
["Marcar a Tyrande 4 (Horda)"] = {
208558,
},
["Invocar vehículo elevador"] = {
208560,
},
["Marcar a Tyrande 5 (Horda)"] = {
208563,
},
["Marcar a Tyrande 6.5 (Horda)"] = {
208564,
},
["Salir del elevador"] = {
208565,
},
["Puerta de Pesadilla"] = {
208573,
208725,
},
["Cabeza parlante de Kanthor 1"] = {
208575,
},
["Cabeza parlante de Kanthor 2"] = {
208576,
},
["Cabeza parlante de Kanthor 3"] = {
208577,
},
["Némesis"] = {
208579,
208605,
208607,
208608,
208609,
208610,
208611,
208612,
208613,
208614,
270471,
},
["Cámara de ascensor"] = {
208580,
},
["Tajo de barrido"] = {
208582,
334329,
334614,
334615,
334618,
},
["Comiendo..."] = {
208584,
208585,
},
["Paso de pesadilla"] = {
208586,
208688,
},
["Teletransporte: Jefe Cambiaformas"] = {
208587,
},
["Teletransporte: Jefe Árbol maligno"] = {
208588,
},
["Teletransporte: Jefe Dragón de pestilencia"] = {
208591,
},
["Teletransporte: Jefe Dragones de Pesadilla"] = {
208592,
},
["Teletransporte: Jefe Xavius"] = {
208593,
},
["Teletransporte: Jefe Cenarius"] = {
208594,
},
["Teletransporte: Jefe Ursoc"] = {
208595,
},
["Pelambre de petrapiel curtida"] = {
208596,
},
["Visión nebulosa"] = {
208597,
},
["Jadeo de pesadilla"] = {
208620,
},
["Fuerza retorcida"] = {
208622,
352047,
352049,
363241,
},
["Guarida de Ursoc: Llegó a la conversación de Ursoc"] = {
208623,
},
["Aliento durmiente"] = {
208627,
},
["Humo durmiente"] = {
208629,
},
["Invocar barco"] = {
208631,
258829,
262443,
270682,
271790,
287708,
},
["Seleccionador de fijación de aparición poco común"] = {
208636,
},
["Cristal de Kalec de reemplazo"] = {
208638,
},
["Centinela águila"] = {
208643,
},
["_JKL - Absorb Proc Test"] = {
208644,
},
["Destierro de águila"] = {
208649,
},
["Mareado por el vuelo"] = {
208651,
},
["Bestia temible: Halcón"] = {
208652,
208679,
208684,
208819,
240698,
},
["Ola de carroña"] = {
208658,
208671,
208672,
},
["Anillo arcanético"] = {
208659,
208666,
208675,
208807,
208808,
208809,
209330,
225650,
228877,
228881,
229107,
229109,
232881,
232882,
},
["Teletransporte: Escorpión de cristal"] = {
208660,
},
["Teletransporte: Anomalía cronomática"] = {
208661,
},
["Teletransporte: Avizor Arcano"] = {
208662,
},
["Teletransporte: Hoja de Hechizo"] = {
208663,
},
["Teletransporte: Señor del Terror"] = {
208664,
},
["Teletransporte: Astromante"] = {
208665,
},
["Teletransporte: Botánico"] = {
208667,
},
["Teletransporte: Señor de la calamidad"] = {
208668,
},
["Teletransporte: Magistrix"] = {
208669,
},
["Teletransporte: Gul'dan"] = {
208670,
},
["Invocar narrador"] = {
208676,
215170,
},
["Empujar objeto - Pellejo de Dresaron"] = {
208677,
},
["Test Grip"] = {
208680,
},
["Envolturas de lufa"] = {
208681,
},
["Aprender Medallón de Gladiador"] = {
208682,
},
["Medallón de Gladiador"] = {
208683,
277179,
336126,
},
["Rugido de ruptura"] = {
208685,
},
["Lista de fórmulas: encantamientos de capas"] = {
208686,
},
["Conversación de introducción de calabozo"] = {
208687,
240707,
},
["Conversación de jefe 03 derrotado"] = {
208691,
},
["El engaño del Señor del Terror"] = {
208692,
208693,
228224,
},
["Cosméticos de aparición de pesadilla"] = {
208694,
},
["Fórmula: traumatizador Ley"] = {
208698,
},
["Acritud de Al'Akir"] = {
208699,
},
["Invocar dríada y antárbol"] = {
208700,
},
["Bajar del Barco"] = {
208702,
208703,
},
["Mundo de estado de rayo de luna (3x)"] = {
208704,
},
["Servicio de Sanguino"] = {
208706,
},
["Voluntad de la naturaleza"] = {
208707,
},
["Miembro de grupo de Mylune"] = {
208708,
},
["Sigilo de silencio"] = {
208709,
320417,
389809,
},
["Lección de Razuvious"] = {
208713,
},
["Aura de apariencia de Martillo maldito de mano izquierda"] = {
208715,
},
["Miembro de grupo del Guardián"] = {
208716,
},
["Martillo maldito de mano izquierda activo"] = {
208717,
},
["Lista de fórmulas: encantamientos de anillo"] = {
208718,
},
["Ecos del Gran Cataclismo"] = {
208722,
208723,
384087,
384088,
},
["Vapuleo aplastante"] = {
208724,
},
["Zarcillos de agonía"] = {
208727,
},
["Martillo maldito de mano izquierda disolución"] = {
208729,
},
["Acechadores viles"] = {
208736,
},
["Hacia la oscuridad"] = {
208737,
},
["Núcleo cargado de Emalon"] = {
208741,
208742,
},
["Corrupción: Sombras aplastantes"] = {
208748,
208860,
},
["Marcar salud de jugador"] = {
208752,
208753,
},
["Invocar acechadores viles"] = {
208757,
208758,
208759,
208761,
},
["Magullador"] = {
208762,
},
["Redención de Nobundo"] = {
208763,
208764,
},
["Actualizar cambio de fase y Desaparición de invocaciones (creador de demonios)"] = {
208768,
},
["Flor"] = {
208773,
211112,
226738,
226744,
226751,
226753,
228292,
},
["Balanzas elementales"] = {
208776,
208777,
},
["Aura de guardián alce"] = {
208781,
},
["Nueva voluntad de Koltira"] = {
208782,
208783,
},
["PH - Essence Font Channeled While Moving"] = {
208785,
},
["Uvanimor, el horrible"] = {
208786,
208800,
},
["Máscara de fiesta encantada"] = {
208791,
208824,
1219468,
},
["Destruir artefacto: Garras de Ursoc"] = {
208792,
},
["Cuando los sueños se convierten en pesadillas - Abandonar"] = {
208797,
208798,
208799,
},
["Aura de distorsión"] = {
208801,
208835,
},
["Corrosión de alma"] = {
208802,
212140,
228265,
470218,
},
["PH - Soothing Mist Channeling Causes Instant Cast Enveloping Mist"] = {
208804,
208805,
},
["Piedra rúnica"] = {
208811,
268500,
277867,
},
["Activar piedra rúnica"] = {
208815,
208816,
216204,
},
["Arnés improvisado"] = {
208817,
208820,
},
["Crédito de misión por hablar con Tyrande en Shala'nir"] = {
208818,
},
["Demencia de Streten"] = {
208821,
208822,
},
["Estabilizadores biónicos de Mo'arg"] = {
208826,
},
["Ira de los semigigantes"] = {
208827,
},
["Ira gigante"] = {
208828,
},
["Carcelero"] = {
208831,
209593,
212275,
},
["Crédito por matar: portal del Cruce #2"] = {
208832,
},
["Crédito de Encuentra el libri"] = {
208833,
},
["Crédito de Habla con Khadgar"] = {
208834,
},
["Fórmula: Desuello de Legion"] = {
208836,
},
["Brebaje imperial de Gai Plin"] = {
208837,
208840,
383700,
383701,
},
["Embate torrencial"] = {
208838,
219026,
219027,
219028,
219046,
333939,
},
["Leer"] = {
208841,
240226,
278436,
464912,
},
["Cenedril, Reflector del odio"] = {
208842,
},
["Grabado en el tiempo"] = {
208861,
210745,
},
["Orbe de la noche"] = {
208862,
},
["Dejar la Fuente de la Noche"] = {
208863,
208865,
208866,
208867,
225485,
},
["Aplicar fase"] = {
208864,
284299,
284461,
336454,
342365,
},
["Maldad de los Sin'dorei"] = {
208868,
208871,
242690,
},
["Sentidos encantados"] = {
208874,
},
["Vinculación rúnica"] = {
208876,
},
["Observación fundamental"] = {
208878,
387035,
},
["Regalo de Veri'thas"] = {
208881,
},
["Limpiar petrificación"] = {
208883,
},
["Máscara de vudú del Cazador de las Sombras"] = {
208884,
},
["Invocar Elemental de Tiempo - Lento"] = {
208885,
209005,
211614,
},
["Invocar Elemental de Tiempo - Rápido"] = {
208886,
209007,
211616,
},
["Invocar Elementales de tiempo"] = {
208887,
},
["La Regeneración del Cazador de las Sombras"] = {
208888,
},
["Crear Polvo de traición"] = {
208889,
},
["Negación de los semigigantes"] = {
208892,
},
["Crédito por matar: Portal del Cruce #3"] = {
208894,
},
["Escarpines pisaalba"] = {
208895,
},
["Encantamientos de Viento del Alba"] = {
208896,
},
["Encantamientos de Alynblaze"] = {
208897,
},
["Encantamientos de Driana"] = {
208898,
},
["Arpa"] = {
208900,
},
["Elemental de Tiempo muere - Lento"] = {
208906,
209881,
},
["Esposas de flebotomía de Mannoroth"] = {
208908,
},
["Ira revitalizante"] = {
208909,
},
["Vínculos arqueros"] = {
208910,
208915,
208918,
208924,
208930,
209023,
},
["Elemental de Tiempo muere - Rápido"] = {
208911,
209882,
},
["Visión del centinela"] = {
208912,
208913,
},
["Cambiar modo - Elemental de tiempo - Lento"] = {
208914,
},
["Cambiar modo - Elemental de tiempo - Rápido"] = {
208916,
},
["Depuración de Joel Proxmap"] = {
208919,
},
["Crédito por matar: objetivo \"Entrega de bienes\" 1"] = {
208920,
},
["Crédito por matar: objetivo \"Entrega de bienes\" 2"] = {
208921,
},
["Crédito por matar: objetivo \"Entrega de bienes\" 3"] = {
208922,
},
["Vomitar corrupción"] = {
208928,
208929,
},
["Tótem de las mareas"] = {
208932,
209069,
233487,
},
["Ritos del desafiante"] = {
208934,
},
["Heridas abrasadoras"] = {
208935,
222079,
372860,
},
["Fuente de la Noche"] = {
208936,
217617,
},
["Nacimiento de las llamas"] = {
208938,
},
["Caja celeste del Astromante 1"] = {
208952,
},
["Caja celeste del Astromante 2"] = {
208955,
},
["Mejora 2.0 [Todo] - Gesta de inicio"] = {
208956,
},
["Caja celeste del Astromante 3"] = {
208957,
},
["Llamas reveladoras"] = {
208958,
208959,
208960,
208961,
208962,
},
["Ventisca reveladora"] = {
208965,
208966,
208967,
208968,
208969,
},
["Entregando"] = {
208973,
208974,
227067,
},
["Potenciar brasa"] = {
208978,
208979,
211111,
},
["Raíces de Shaladrassil"] = {
208980,
233665,
},
["Alimento de Shaladrassil"] = {
208981,
},
["Sacrificio de Loramus Thalimedes"] = {
209002,
},
["Invocar a Valeera"] = {
209003,
},
["Conversación 1: Mayruna"] = {
209004,
},
["Lista de fórmulas: encantamientos de capas avanzados"] = {
209009,
},
["Crédito por matar: portal del Cruce #4"] = {
209010,
},
["Lista de fórmulas: compañeros encantados"] = {
209012,
},
["Lista de fórmulas: encantamientos de anillo avanzados"] = {
209015,
},
["Ráfaga vil volátil"] = {
209019,
209024,
},
["Golpe sofocante"] = {
209027,
355637,
355638,
},
["Cambio de la capa de tiempo"] = {
209030,
},
["Lazos de terror"] = {
209032,
209034,
210449,
210451,
},
["Fortificación"] = {
209033,
213340,
213341,
307231,
},
["Insignia de Ravenholdt"] = {
209041,
209043,
},
["Conversación 4: Solendra"] = {
209042,
},
["Conversación 3: Mythandros"] = {
209044,
},
["Conversación 2: Mardranel"] = {
209045,
},
["Consumo de Thal'kiel"] = {
209046,
211714,
211715,
211717,
},
["Perímetro de búhogatito (engendro)"] = {
209048,
},
["Crédito por matar: portal del Cruce #5"] = {
209049,
},
["Inicio de [DND]"] = {
209050,
},
["Portal retorcido"] = {
209056,
209065,
},
["Aria de Aviana"] = {
209057,
},
["Presencia premonitoria"] = {
209058,
281718,
},
["Despertar brutal"] = {
209059,
281719,
},
["Invocar Val'zuun"] = {
209060,
209830,
},
["PH - Marked Shot Always Hits Current Target"] = {
209061,
},
["Vientos d Hyjal"] = {
209062,
209430,
},
["Broma de Aviana"] = {
209064,
227139,
},
["Portal a la Ciudadela Sangre de las Sombras"] = {
209066,
},
["Permitir interrupción de Sudario de la pesadilla"] = {
209079,
},
["Crédito por matar: portal del Cruce #6"] = {
209081,
},
["Golpe quebrantador"] = {
209082,
},
["Explosión quijotesca"] = {
209083,
209084,
209120,
},
["Alteración Arcana"] = {
209085,
},
["Marcar a Echeyakee"] = {
209096,
},
["Crédito por matar: Rescata a Echeyakee"] = {
209100,
},
["Fragmentos de pesadilla"] = {
209115,
},
["Crédito por matar: Rescata a Regthar Portamorta"] = {
209119,
},
["Capa de Sube un tiempo"] = {
209123,
},
["Señor del Terror"] = {
209127,
209142,
209148,
},
["Perturbado"] = {
209128,
340394,
375467,
375474,
387248,
456865,
457018,
457513,
},
["Puerta infernal"] = {
209129,
211325,
211326,
},
["Prueba de cometa"] = {
209131,
},
["Efectos especiales de Oleada"] = {
209132,
},
["Invocar Oleada (centro)"] = {
209133,
},
["Cosmetic - Layline A"] = {
209137,
},
["Tribuna Illidari: Haz Jace a resguardo demoníaco"] = {
209151,
},
["Invocar Oleada (izquierda)"] = {
209155,
},
["Invocar Oleada (derecha)"] = {
209156,
},
["Escena: entrar al Trono abrasador"] = {
209159,
},
["Aliento de serpiente"] = {
209162,
211879,
211886,
272868,
272869,
285176,
285178,
},
["Tiempo de ralentización"] = {
209165,
240479,
306431,
361426,
361427,
},
["Tiempo rápido"] = {
209166,
306427,
361428,
361429,
},
["Atrapado la ola"] = {
209167,
},
["Expansión de la singularidad"] = {
209168,
209169,
209170,
209171,
209172,
209174,
209186,
209187,
209433,
209500,
227794,
232974,
233009,
233010,
233011,
233012,
233013,
233064,
233065,
233066,
233067,
233068,
},
["Represalias del vigía"] = {
209173,
211984,
},
["Disfraz de grupo, Vértice"] = {
209175,
},
["Kill Credit: Portal del Cruce #7"] = {
209176,
},
["Runa prohibida"] = {
209182,
209183,
209189,
},
["Colisión de pilares"] = {
209184,
},
["Kill Credit: Rescue Tinkerer Sniggles"] = {
209185,
},
["Heridas viles malditas"] = {
209190,
},
["Misión de rastreo del tiempo de reutilización diario de las banderas"] = {
209197,
},
["Ojo de Tyr"] = {
209202,
214856,
387174,
},
["Disfraz de polilla para fiestas"] = {
209213,
},
["Disfraz de zhebra para fiestas"] = {
209214,
},
["Tratar fiebre"] = {
209215,
211353,
221988,
},
["Bastión de la verdad"] = {
209216,
},
["Sentencia severa"] = {
209217,
},
["Consagración en llamas"] = {
209218,
379022,
},
["Vórtice vil"] = {
209219,
},
["Defensa impávida"] = {
209220,
270531,
270532,
},
["Cervecería antigua de los Caminantes de Piedra de fuego"] = {
209221,
209222,
224489,
},
["Dispersar las sombras"] = {
209223,
},
["Resolución de la verdad"] = {
209224,
278076,
},
["Armadura de la Fe"] = {
209225,
211903,
211905,
211912,
211913,
211914,
211915,
211916,
},
["Cruzada intachable"] = {
209226,
213570,
213571,
213572,
213573,
213574,
},
["Finalizar activador de combate cosmético"] = {
209227,
},
["Grilletes de Bryndaor"] = {
209228,
209232,
},
["Alma esclava"] = {
209236,
330335,
},
["La mascarada"] = {
209240,
},
["Desterrar a Helheim"] = {
209241,
},
["Rayo delfúrico"] = {
209242,
209244,
209246,
209248,
213716,
214278,
214295,
225654,
423628,
423634,
423635,
423636,
423746,
423771,
},
["Kill Credit: Defend Gold Road Tower"] = {
209243,
},
["Baño de llamas"] = {
209250,
304392,
378066,
378067,
},
["Kill Credit: Rescue Erk"] = {
209253,
},
["Cubierta de cuerno de beber"] = {
209256,
391370,
},
["Vil desencadenado"] = {
209261,
},
["Caster Revamp - Precast Animation Test - Mage"] = {
209272,
},
["Caster Revamp - Precast Animation Test - Druid"] = {
209273,
},
["Caster Revamp - Precast Animation Test - Priest"] = {
209274,
},
["Caster Revamp - Precast Animation Test - Warlock"] = {
209275,
},
["Falda mística del Maestro de Runas"] = {
209280,
209302,
},
["Sellos acelerados"] = {
209281,
},
["Sacrificio del justo"] = {
209285,
384820,
},
["Cuerda de introducción de carceleros"] = {
209286,
},
["Ruina oscura"] = {
209288,
209294,
225898,
},
["Clarividente Nobundo"] = {
209289,
},
["Duplicar"] = {
209291,
209296,
209297,
1259171,
1259173,
1259174,
1259175,
},
["Eco de tiempo"] = {
209292,
281328,
},
["Dispersión de Luz"] = {
209293,
},
["Disfraz de fiesta de Fénix"] = {
209303,
},
["Hoja de hielo"] = {
209304,
},
["Filo abisal"] = {
209308,
},
["Terminar conversación"] = {
209310,
},
["Cinturón de infinidad"] = {
209311,
209316,
281263,
},
["Conversación de introducción de evento de oleada"] = {
209312,
},
["Carceleros cortan soga"] = {
209313,
209314,
},
["Consumo del vacío"] = {
209315,
209874,
243212,
250790,
},
["Cenizas viles"] = {
209317,
209318,
226495,
226506,
226683,
449756,
},
["Comprar el Crédito de libro"] = {
209321,
},
["Rayo de carroña"] = {
209325,
209326,
},
["Verdades dolorosas"] = {
209331,
209332,
209341,
},
["Niebla maldita"] = {
209333,
209339,
458646,
458648,
},
["Mejora 2.0 [Paladín|Ret] - Combate avanzado B - Vigía"] = {
209335,
},
["Mejora 2.0 [Paladín|Ret] - Combate avanzado A - Vigía"] = {
209337,
},
["Absorber alma"] = {
209342,
209343,
255517,
},
["Orbe vil cosmético"] = {
209344,
},
["Canalizar orbe vil"] = {
209346,
},
["Conversación de introducción de trabajador"] = {
209347,
},
["Kill Credit: Defender a Trinquete"] = {
209348,
},
["Mejora 2.0 [Paladín+Sacerdote] - Buscar escudo"] = {
209352,
},
["Mejora 2.0 [Paladín+Sacerdote] - Con escudo"] = {
209353,
},
["Delirios de grandeza"] = {
209354,
},
["Aura azul grande con Base de Viento Furioso"] = {
209355,
226903,
},
["Magia pura"] = {
209359,
},
["Activación de secuencia de introducción"] = {
209363,
},
["Invocar a la Val'kyr"] = {
209364,
209375,
},
["Cosméticos de aparición"] = {
209367,
214746,
217166,
217191,
217250,
240130,
241351,
241353,
249105,
346697,
},
["Golpe desastroso"] = {
209370,
356234,
},
["Kill Credit: Rescatar a Wenikee Tuercasmil"] = {
209373,
},
["Conversación de introducción 01 de jefe"] = {
209374,
},
["Fiel paciente"] = {
209376,
},
["Se activa con salud al 99%"] = {
209379,
},
["Visual de Fantasma sombrío"] = {
209381,
211179,
213677,
226366,
231201,
},
["Tótem Viento Furioso pasivo"] = {
209386,
},
["La filtración de la corrupción"] = {
209387,
212855,
226471,
},
["Baluarte de orden"] = {
209388,
209389,
387740,
453043,
},
["Lanzamiento de Ularogg de introducción 01 de jefe"] = {
209390,
},
["Kill Credit: Portal del Cruce #8"] = {
209391,
},
["Sello de vinculación"] = {
209393,
},
["Aparición de introducción 01 de jefe"] = {
209394,
},
["Alma"] = {
209399,
283999,
291794,
323674,
413043,
},
["Marcar a Yowlon - Rompiendo límites"] = {
209401,
},
["Kill Credit: Defender la Plataforma petrolera"] = {
209403,
},
["Sello mágico"] = {
209404,
},
["Intuición de Oneth"] = {
209405,
209406,
},
["El exceso de confianza de Oneth"] = {
209407,
},
["Activador de eventos con validador"] = {
209408,
},
["Orbe de ocaso"] = {
209410,
},
["Kill Credit - Archiprofanador Malithar"] = {
209411,
},
["Suprimir"] = {
209413,
257403,
334542,
334544,
334554,
334556,
334562,
338406,
},
["PH - Ferocious Bite Refreshes Rake/Thrash Duration Below 25%"] = {
209414,
},
["Invocación de Garraestelar con validador"] = {
209415,
},
["Marcar a Mayruna con validador"] = {
209416,
},
["Remedio de Crin de Río"] = {
209418,
},
["Canal de Shivan"] = {
209419,
},
["Esposas caladas de Verdetez"] = {
209420,
209423,
},
["Misil de Canal de Shivan"] = {
209421,
},
["Invocar a Colmillo de plata"] = {
209422,
},
["Marcar como muñeco a Solendra y a Mythandros"] = {
209424,
},
["Crear Mortero y majadero"] = {
209425,
},
["Lanzar barco fantasma"] = {
209428,
},
["Caster Revamp - Precast Animation Test - Right"] = {
209431,
},
["Caster Revamp - Precast Animation Test - Left"] = {
209432,
},
["Manos llameantes"] = {
209435,
},
["Ciclón de sangre"] = {
209436,
},
["Interruptor anim lanzador de fuegos artificiales "] = {
209437,
},
["Manos arcanas"] = {
209438,
},
["Tiempo de reutilización de texto"] = {
209442,
},
["Infusión de pesadilla"] = {
209443,
209444,
},
["Canal de fuego vil"] = {
209448,
},
["Quita cabezas"] = {
209449,
260065,
},
["Ataduras de marquesina del Rey del Sol"] = {
209450,
},
["La facultad extrema de Kael'thas"] = {
209455,
},
["Sanación global"] = {
209456,
},
["Grash te pasa a buscar"] = {
209457,
},
["dummy string ID"] = {
209458,
},
["Ira inagotable"] = {
209459,
},
["El trabajador se arrepiente de soltar la cuerda"] = {
209461,
},
["Uno contra varios"] = {
209462,
429637,
},
["Sacar tentáculos"] = {
209464,
},
["Sangre intranquila"] = {
209466,
209467,
},
["Toque de corrupción"] = {
209469,
},
["Oculus inestable"] = {
209470,
209475,
209486,
209491,
209503,
209505,
209506,
},
["Golpes aplastantes"] = {
209472,
},
["Agente de Tyr"] = {
209474,
209478,
378285,
378286,
420426,
},
["Detonación salvaje"] = {
209477,
},
["Lounge acuático"] = {
209479,
},
["El poder de Thoradin"] = {
209480,
},
["Arpón valarjar"] = {
209482,
209488,
},
["Avance táctico"] = {
209483,
209484,
327832,
328334,
330961,
346528,
},
["Drenar magia"] = {
209485,
209490,
},
["Que te pisen."] = {
209487,
},
["Ojo de Gul'dan potenciado"] = {
209489,
211107,
211132,
211152,
221728,
221731,
},
["Aprovechar la debilidad"] = {
209494,
383162,
},
["Pico del terror"] = {
209496,
},
["Pico de hierro resplandeciente"] = {
209497,
},
["Pico consagrado"] = {
209498,
},
["Pico de llamas"] = {
209499,
},
["\"El Vílico\""] = {
209501,
},
["Shockinator"] = {
209502,
},
["Cosmético de inmolación"] = {
209504,
},
["Fibrilla de alma"] = {
209507,
},
["Fibrilla inmaculada"] = {
209509,
},
["Marca de agua"] = {
209510,
},
["Marca de Strasza"] = {
209511,
},
["Interrumpiendo energía"] = {
209512,
224572,
},
["Gusano comecadáveres"] = {
209513,
},
["Navarogg bloquea el paso"] = {
209517,
},
["Farol"] = {
209519,
322726,
},
["Artes antiguas de tejedor de niebla"] = {
209520,
233502,
},
["[DNT] Cup Throw Missile"] = {
209521,
},
["[DNT] Cup Throw Summon"] = {
209522,
},
["Dando la señal..."] = {
209523,
209524,
258830,
258831,
},
["Sentencia de vida"] = {
209526,
209530,
209547,
},
["Anarquía"] = {
209527,
},
["Luz de los titanes"] = {
209528,
209539,
209540,
378405,
378412,
},
["Invocar sangre mácula vil"] = {
209529,
},
["Lookout Callout Convo"] = {
209531,
},
["Market Intro Convo"] = {
209536,
},
["Dar señal al barco"] = {
209537,
},
["Paciencia"] = {
209538,
},
["Toque de Zakajz"] = {
209541,
209933,
},
["Mejora 2.0 [Cazador|Bestia] - Combate avanzado A - Vigía"] = {
209542,
},
["Mejora 2.0 [Cazador|Bestia] - Combate avanzado B - Vigía"] = {
209543,
},
["Inmolación potenciada"] = {
209546,
},
["Voluntad del primer rey"] = {
209548,
209553,
},
["Quemadura persistente"] = {
209549,
425574,
425575,
},
["Conversación sobre la muerte del jefe"] = {
209552,
},
["Enfoque en la batalla"] = {
209554,
},
["Activar Boros"] = {
209555,
},
["Invocación periódica de esqueleto 1"] = {
209556,
},
["Invocación periódica de esqueleto 2"] = {
209557,
},
["Conversación: Gryan Mantorrecio"] = {
209558,
209875,
209961,
209970,
210021,
210201,
214092,
214102,
217624,
217625,
217630,
217631,
217633,
217635,
217638,
217639,
217653,
217654,
217657,
217658,
217660,
217661,
217662,
217663,
},
["Medidas defensivas"] = {
209559,
},
["Imbuir bendiciones"] = {
209562,
209883,
},
["Estribos de acero demoníaco"] = {
209563,
233043,
},
["Estribos de acero demoniaco"] = {
209564,
},
["Sangre corrupta de Zakajz"] = {
209566,
209567,
209569,
},
["Liberación exotérmica"] = {
209568,
209571,
},
["Crear piedra tahu"] = {
209570,
},
["Hendimiento del Vacío"] = {
209573,
209700,
1262335,
1280928,
},
["Error al animar al jugador"] = {
209575,
},
["Usar - Corregir tumba"] = {
209576,
},
["Belicista"] = {
209577,
214870,
262161,
404529,
405698,
1223103,
1223108,
1223110,
},
["Alcance de Strom'kar"] = {
209579,
209732,
209733,
},
["Depurar Acelerón de velocidad"] = {
209581,
},
["Worm Approach Convo"] = {
209582,
},
["Té de enfoque zen"] = {
209584,
468430,
},
["Crédito de muerte: \"Joyería de estado: Fascinadores fascinantes\""] = {
209585,
},
["Invocar can vil"] = {
209586,
},
["Tiempo comprimido"] = {
209590,
209591,
209594,
},
["Temporálisis"] = {
209595,
209596,
209623,
},
["Explosión conflexiva"] = {
209597,
209598,
209599,
},
["Señor vil"] = {
209600,
209601,
212292,
},
["Oleada de espadas"] = {
209602,
209613,
209667,
211335,
211337,
},
["Aro de ópalo de la reina"] = {
209603,
209606,
209609,
},
["Colgante de ópalo de la reina"] = {
209604,
209607,
209610,
},
["Anillo de rubí sombrío"] = {
209605,
209608,
209611,
},
["Imagen de viento"] = {
209614,
},
["Ablación"] = {
209615,
},
["Armadura destrozada"] = {
209619,
262600,
},
["Recursión"] = {
209620,
209621,
},
["Psicosis de pesadilla"] = {
209622,
},
["Introducción de lanzamiento místico de jefe 03"] = {
209625,
},
["Revelación de Akaari"] = {
209626,
},
["Activador de área de arrastre"] = {
209627,
209631,
209734,
209735,
209880,
209889,
209916,
209917,
210178,
210179,
210404,
210405,
},
["Vendaval penetrante"] = {
209628,
209630,
209671,
209675,
210534,
},
["Conversación de introducción de jefe 03"] = {
209629,
},
["Viaja a Dalaran"] = {
209633,
209634,
},
["Inquisidor"] = {
209637,
212293,
},
["Conversation - Tomb Corruption - Precast"] = {
209638,
},
["Conversation - Pummeling Tendrils"] = {
209639,
},
["Conversation - Pummeling Tendrils - Precast"] = {
209640,
},
["Aparición de introducción de jefe 03"] = {
209641,
},
["Introducción de alimento místico de jefe 03"] = {
209642,
},
["Boya de piedra ley"] = {
209645,
},
["Invocar a Orik 1"] = {
209652,
},
["Invocar a Orik 2"] = {
209653,
},
["Invocar a Orik 3"] = {
209654,
},
["Invocar a Tahu 1"] = {
209655,
},
["Invocar a Tahu 2"] = {
209656,
},
["Invocar a Tahu 3"] = {
209657,
},
["Moler aethril en masa"] = {
209658,
},
["Moler frondasueño en masa"] = {
209659,
},
["Moler vulpinia en masa"] = {
209660,
},
["Moler fjarnskaggl en masa"] = {
209661,
},
["Moler rosa de luz estelar en masa"] = {
209662,
},
["Invocar a Gorvold 1"] = {
209663,
},
["Moler hierba vil en masa"] = {
209664,
},
["Invocar a Gorvold 2"] = {
209665,
},
["Invocar a Gorvold 3"] = {
209666,
},
["Soy Sharas'dal, el Cetro de las Mareas"] = {
209668,
},
["Arreglando el filtro - tomar jarabes y tela"] = {
209669,
},
["Kill Credit: \"Joyería hereditaria: un broche de charlatán\""] = {
209673,
},
["Vorágine cortante"] = {
209676,
209678,
209741,
209742,
214980,
214985,
},
["Conversation - Ghost Vrykul Ritual"] = {
209680,
},
["Navarogg salta al agujero"] = {
209682,
},
["Sharas'dal, el Cetro de las Mareas"] = {
209684,
209685,
},
["Crédito de muerte: Galius Puerto Pantano"] = {
209686,
},
["DH_Template_Basic"] = {
209688,
},
["Druida de la Zarpa"] = {
209690,
215200,
215202,
215203,
},
["Exoesqueleto cromático"] = {
209691,
},
["¡Desenfreno!"] = {
209694,
209697,
210972,
263571,
1251429,
},
["Confesión forzada"] = {
209695,
328330,
328331,
},
["Conversación de introducción de jefe 04"] = {
209698,
},
["Conversación de jefe 04 derrotado"] = {
209702,
},
["Escena de vrykul fantasmal"] = {
209705,
},
["Corazón de escarcha"] = {
209707,
209721,
287460,
287461,
289220,
289221,
},
["Vínculo de astucia"] = {
209712,
209713,
},
["Vínculo de crueldad"] = {
209717,
209719,
},
["Vínculo de Llamas"] = {
209722,
209723,
},
["Invocar ardilla de pesadilla"] = {
209724,
},
["Escena completa - Escena de vrykul fantasmal"] = {
209726,
},
["Protector de la arboleda"] = {
209730,
209731,
218722,
},
["Invocar a Boros"] = {
209737,
209845,
217789,
},
["FX de poderío de Akaari"] = {
209739,
},
["Aura de lechúcico lunar"] = {
209740,
209746,
},
["Conversación de portal a casa"] = {
209743,
},
["Reponer Llamas"] = {
209744,
209745,
},
["Tomo vil"] = {
209756,
211082,
},
["Purificando..."] = {
209765,
209767,
234079,
234080,
},
["Mordedura de Faucesangre"] = {
209782,
209783,
209784,
209786,
220901,
426591,
426592,
426593,
1269217,
1269674,
1309274,
1309309,
},
["Flecha congelante"] = {
209789,
209790,
},
["Marca PNJ para derrotar"] = {
209796,
},
["Colmillos del Devorador"] = {
209809,
209810,
209816,
209817,
209818,
209819,
},
["Estado de Escudo Arcano (Rosado)"] = {
209811,
},
["Marcar a Azuregos"] = {
209821,
},
["Pisotear arañuelo"] = {
209829,
246449,
311575,
},
["Haz de red arcano (jefe)"] = {
209833,
},
["Haz de red arcano (basura)"] = {
209834,
},
["Alma de Akaari"] = {
209835,
209836,
209837,
212204,
},
["Difusión de llamaradas"] = {
209839,
},
["Boros llega"] = {
209844,
},
["Tromba de candelizos"] = {
209846,
209847,
209848,
210996,
211001,
211003,
},
["Cancelar Boros"] = {
209850,
},
["Herida necrótica"] = {
209858,
223929,
233409,
356528,
357610,
458212,
},
["Reforzar"] = {
209859,
280001,
1310319,
},
["Pluma volcánica"] = {
209860,
209861,
209862,
},
["Fuerza de gravedad"] = {
209863,
209864,
209865,
209866,
},
["Viento cruzado"] = {
209867,
209868,
216748,
216749,
},
["Cristales de vagoneta"] = {
209876,
},
["Doug Test - Teleport"] = {
209877,
},
["Custom AI - Player Aura"] = {
209878,
},
["Crear cabello de Khadgar"] = {
209886,
},
["Servidor de platos masculino"] = {
209887,
216452,
},
["Seguidilla de entrada"] = {
209888,
},
["Abandonar misión - Prot paladín"] = {
209890,
209891,
},
["Invocar navío activo"] = {
209894,
},
["Forzar lanzamiento invocar navío"] = {
209896,
},
["Máscara de sirviente"] = {
209898,
},
["Servidora de platos femenina"] = {
209901,
216450,
},
["Sacrificio del fanático"] = {
209902,
209906,
},
["Fijación de Grash"] = {
209903,
},
["Ruido sordo"] = {
209904,
224666,
},
["Desaparición de Pesadillas"] = {
209909,
},
["Cualidad de pesadillas"] = {
209915,
},
["Despedazador de magma"] = {
209920,
209921,
209926,
209930,
216368,
},
["Canalización de pesadilla"] = {
209925,
225565,
},
["Cosmético de glóbulos"] = {
209927,
},
["Pesadilla espeluznante"] = {
209928,
},
["Glóbulos acuosos"] = {
209929,
209931,
209935,
209937,
209938,
209939,
209998,
},
["Conjurar Glóbulos acuosos"] = {
209934,
},
["Agarre de pesadilla"] = {
209941,
212240,
},
["Saca a los aliados de los Glóbulos acuosos"] = {
209942,
},
["Gesta - Invocar a Orik 1"] = {
209943,
},
["Invoca a Lespin"] = {
209944,
},
["Gesta - Invocar a Orik 2"] = {
209945,
},
["Gesta - Invocar a Orik 3"] = {
209946,
},
["Resistencia de Rana"] = {
209949,
},
["Gesta - Invocar a Cato 1"] = {
209952,
},
["Gesta - Invocar a Cato 2"] = {
209953,
},
["Gesta - Invocar a Cato 3"] = {
209954,
},
["Invocar a Lacayo Lespin 1"] = {
209955,
},
["Invocar a Lacayo Lespin 2"] = {
209956,
},
["Forma de viaje: Venado"] = {
209959,
},
["Liberando a Sylendra"] = {
209962,
},
["Colisión de murallas de cristal"] = {
209963,
209964,
},
["Generar sangre"] = {
209965,
209966,
},
["Pulso ablativo"] = {
209971,
},
["Explosión amputadora"] = {
209973,
211799,
},
["Sosteniendo una copa de vino"] = {
209976,
},
["Examinar Altar de Malorne"] = {
209977,
},
["Invocar a Broll Manto de Oso"] = {
209978,
210183,
212687,
},
["Controlar pensamientos"] = {
209983,
},
["Polvo de maná preparado"] = {
209988,
},
["Palabra de poder: Contrición"] = {
209990,
},
["Salir del elevador (cancelar escena)"] = {
209992,
},
["Cancelar barra de ejecución"] = {
209996,
},
["Sentarse en la silla"] = {
210001,
210518,
271243,
279054,
},
["Púas filosas"] = {
210003,
},
["Activador general 46 para PNJ cazadores"] = {
210006,
},
["Elixir de ley fortificado"] = {
210007,
},
["Activador general 98 para jefe"] = {
210009,
},
["Mantener a Boros"] = {
210010,
},
["Activar a Boros"] = {
210011,
},
["Salvación desde arriba"] = {
210016,
},
["Orbe epoquérico"] = {
210022,
210023,
210024,
210275,
210577,
210578,
210581,
210582,
210588,
210589,
210591,
210592,
211618,
213739,
213955,
213956,
225655,
228944,
228949,
1261444,
},
["Scenario - Summon Orik 1a"] = {
210036,
},
["Scenario - Summon Cato 1a"] = {
210043,
},
["Poder de Azshara - Abandonar teletransporte"] = {
210044,
},
["Poder de Azshara - Abandonar"] = {
210045,
},
["Mejora 2.0 [Brujo|Aflicción] - Combate avanzado A - Vigía"] = {
210051,
},
["Mejora 2.0 [Brujo|Aflicción] - Combate avanzado B - Vigía"] = {
210052,
},
["Bendición de protección superior"] = {
210054,
210059,
},
["Colócate en fase de Pesadilla somnolienta"] = {
210058,
},
["Introducción de PNJ salta al agujero del calabozo"] = {
210061,
},
["Reemplazar insignia"] = {
210062,
},
["Jugador despejado"] = {
210063,
212420,
},
["Entrar al Salón de las Sombras"] = {
210064,
212422,
},
["Teletransporte: Tierras del Interior"] = {
210066,
},
["Canalización cosmética Espectro de maná"] = {
210069,
},
["Mejora 2.0 [Brujo] - Pausar regeneración y quemar maná"] = {
210070,
},
["_JKL - Live update crash test"] = {
210071,
},
["_JKL - live update crash test 2"] = {
210072,
},
["Teletransporte: Feralas"] = {
210073,
},
["Energía ancestral"] = {
210075,
},
["Saltar teletransporte de vuelo"] = {
210076,
},
["Quita el sello de Ysondre"] = {
210078,
},
["Jorach invocado"] = {
210082,
},
["Bengala de la abuela"] = {
210084,
},
["Antes de que nos invadan: Comandante apocalíptico Beliash muere 01"] = {
210087,
},
["Antes de que nos invadan: Tomando poder 02"] = {
210091,
},
["Marcar a Illidari"] = {
210096,
},
["Llave de la puerta de la celda"] = {
210097,
},
["Crédito de Jace Tejeoscuro"] = {
210098,
},
["Activador general 10 a aliados"] = {
210100,
},
["Al descubierto: El señor vil Caza muere 01"] = {
210101,
},
["Objetos"] = {
210106,
211129,
},
["Al descubierto: Tomando poder 02"] = {
210107,
},
["Activador general 16 a aliados"] = {
210111,
},
["Dirigir"] = {
210112,
245298,
245305,
247989,
},
["Reunir"] = {
210113,
248205,
},
["Don del emperador - Abandonar"] = {
210114,
},
["Don del emperador - Abandonar teletransporte"] = {
210115,
},
["Moler semillas de yseralina en masa"] = {
210116,
},
["Fantasma visual sombrío V2"] = {
210118,
},
["Cono de frío de práctica"] = {
210120,
},
["Examinar pista 2"] = {
210123,
},
["Descarga de Escarcha de práctica"] = {
210127,
},
["Farol brillante"] = {
210129,
211095,
267028,
267044,
},
["Veraguardia"] = {
210132,
210133,
399295,
406385,
406395,
1268904,
},
["Manos al viento"] = {
210140,
},
["Lágrimas de retención de Xavius"] = {
210142,
},
["Huellas: Invisibles"] = {
210149,
},
["Barrido mortal"] = {
210152,
210153,
210155,
334107,
393054,
393055,
},
["Huellas: Ver aura"] = {
210163,
},
["Furia de Ra Den"] = {
210167,
},
["Crear bebida Lunastre"] = {
210169,
},
["Kill Credit: Elegir un sexto"] = {
210174,
210175,
},
["Salir de El Salón de las Sombras"] = {
210176,
212425,
},
["Escudo de pinchos"] = {
210177,
213512,
277505,
},
["Reformar el Concejo"] = {
210181,
},
["Llama azul especial"] = {
210182,
},
["Invoca a Rana Granzuña"] = {
210185,
210186,
},
["Abandonar la elección"] = {
210188,
},
["Alas de la Legión"] = {
210189,
},
["Forma del vacío 4"] = {
210196,
},
["Forma del vacío 3"] = {
210197,
},
["Forma del vacío 2"] = {
210198,
},
["Forma del vacío 1"] = {
210199,
},
["Hedor infecto"] = {
210202,
},
["Nivel de Demencia 1"] = {
210203,
},
["Nivel de Demencia 2"] = {
210204,
},
["Martillando"] = {
210205,
210206,
329839,
329844,
329853,
1275843,
1309608,
},
["Mente infestada - Aura de inmunidad"] = {
210207,
},
["Invocar Vigía de la Noche"] = {
210208,
210209,
210210,
210211,
},
["Desvanecer glifo"] = {
210212,
},
["Machacando"] = {
210213,
210214,
262367,
289302,
289316,
},
["Cosmetic - Tahu Spirit Channeling"] = {
210218,
},
["Conversación: Discurso de Ritssyn"] = {
210221,
},
["Animar"] = {
210224,
216474,
241842,
287624,
287629,
307951,
307970,
307972,
309410,
317355,
318069,
327108,
328112,
328174,
347749,
387703,
418836,
419063,
436796,
1266756,
1289853,
1311855,
},
["Activador general 15 a aliados"] = {
210225,
},
["Colmillos goteantes"] = {
210228,
210229,
269788,
1280934,
1280935,
},
["Persistente"] = {
210238,
},
["Teletransportarse a Ulduar"] = {
210240,
292589,
},
["Red de dolor"] = {
210242,
210245,
210254,
215288,
215300,
215303,
215307,
218656,
233485,
},
["Conversación: Discurso de Golarb"] = {
210244,
},
["Sujetando a Kaya"] = {
210246,
},
["Desaparecer a todos los seguidores"] = {
210247,
},
["Desactivar baliza"] = {
210253,
},
["Bendición del santuario"] = {
210256,
},
["Parálisis del vacío"] = {
210258,
},
["Activador general 20 a aliados"] = {
210259,
},
["Crecimiento Arcano"] = {
210260,
},
["Hacer sonar la alarma"] = {
210261,
441287,
441288,
444298,
},
["Muerte de Pesadilla"] = {
210262,
},
["Corrupción manifiesta"] = {
210264,
},
["Barril"] = {
210265,
211063,
271182,
271183,
1258500,
},
["Mezclando pigmento"] = {
210267,
},
["Escena de revelación de jefe: Paladín Prot"] = {
210269,
},
["Pergamino calado"] = {
210270,
211087,
},
["Cancelar/Completar escena - Revelación del jefe Paladín Prot"] = {
210271,
},
["Salvaguardias ancestrales"] = {
210272,
226021,
227115,
227116,
302664,
},
["Pólvora de ramabloqueo"] = {
210274,
210276,
210381,
},
["Cielo de pesadilla"] = {
210278,
},
["Pesadillas espeluznantes"] = {
210279,
210280,
},
["Inicio de araña"] = {
210284,
},
["Invocar Horror de pesadilla"] = {
210289,
},
["Espinas de pesadilla"] = {
210290,
210311,
210312,
210315,
210316,
210331,
210337,
214308,
217124,
217132,
},
["Transformar en araña"] = {
210292,
226055,
},
["Transformación en ave"] = {
210293,
226039,
},
["Favor divino"] = {
210294,
210303,
460422,
1270916,
},
["Interactuar"] = {
210295,
217187,
223975,
268714,
268728,
287484,
295016,
299901,
318063,
320306,
320472,
324738,
325308,
328047,
329861,
334096,
337586,
340534,
340560,
343797,
346995,
347634,
349843,
363428,
363433,
363435,
363438,
363439,
369455,
382790,
415507,
427128,
472730,
1237846,
1266542,
1283769,
1286786,
1291362,
1299976,
1302807,
1303512,
1304695,
1306065,
1307221,
1308638,
1308727,
1309172,
1310149,
},
["Ciclo de demencia"] = {
210297,
},
["Mejora 2.0 [Cazador|Bestias] - Establecer CD por BW para práctica"] = {
210298,
},
["Base de forma de vacío"] = {
210299,
},
["A Ring Unbroken - Abandon Teleport"] = {
210300,
},
["Un anillo intacto - Abandonar"] = {
210301,
},
["Enjambre de zarzas"] = {
210302,
},
["Acarreando a los heridos"] = {
210304,
},
["Mega canalización de Escarcha"] = {
210306,
},
["Forma Alaoscura"] = {
210308,
},
["Disolver transformación"] = {
210309,
},
["Golden Ghost Visual V2"] = {
210310,
},
["Trance crepuscular"] = {
210313,
},
["Venganza plena"] = {
210318,
},
["Behemoth de la marea asesinado"] = {
210325,
},
["Forma arácnida"] = {
210326,
226020,
},
["Trepa telarañas"] = {
210327,
210644,
224833,
},
["Pintarrajeando"] = {
210329,
210330,
},
["Glifo del camaleón salvaje"] = {
210333,
225532,
},
["El camaleón salvaje"] = {
210334,
},
["Espinas del terror"] = {
210340,
210342,
210601,
},
["Brote otoñal"] = {
210343,
},
["Receta: Glifo de llamas chisporroteantes"] = {
210344,
},
["Aura de espinas del terror"] = {
210346,
},
["Fuego de forja"] = {
210347,
325694,
325702,
325719,
},
["Invocar gatito de maná"] = {
210348,
},
["Seguidor: Zen'tabra"] = {
210349,
},
["Seguidor: Naralex"] = {
210350,
},
["Seguidor: Broll Manto de Oso"] = {
210351,
},
["Seguidora: Sylendra Cantoclaro"] = {
210352,
},
["Únete al grupo - Jace"] = {
210353,
212211,
},
["Seguidora: Alasol"] = {
210354,
},
["Seguidora: Mylune"] = {
210355,
},
["Seguidor: Hamuul Tótem de Runa"] = {
210356,
},
["Seguidor: Remulos"] = {
210357,
},
["Volver a Dalaran"] = {
210358,
210359,
210360,
211980,
213022,
},
["Activador general 99 a aliados"] = {
210364,
211697,
},
["¿Invisibilidad?"] = {
210365,
},
["Lanzamiento inicial de transformación en ave"] = {
210366,
},
["Agarrar arañita"] = {
210367,
},
["La oscuridad antes del amanecer"] = {
210378,
210391,
},
["Embate de la Luz"] = {
210379,
212629,
},
["Tormento permeliativo"] = {
210382,
210384,
210386,
210387,
210406,
210409,
210445,
210456,
210458,
211258,
211259,
211260,
211261,
225653,
},
["Sígueme, pequeña criaturita"] = {
210389,
210390,
},
["Invocar a cautivo marchito"] = {
210392,
},
["Invocar Dragón feérico"] = {
210393,
},
["Frasco envenenado"] = {
210397,
},
["Inmovilizado"] = {
210399,
346909,
350569,
350665,
362352,
394498,
472005,
},
["Extrayendo flecha..."] = {
210402,
},
["Transformar Zeryxia"] = {
210403,
},
["El regreso de la Luz - Abandonar teletransporte"] = {
210419,
},
["Invocar a actor de Anarys femenino"] = {
210420,
},
["Mal preparado"] = {
210421,
},
["El regreso de la Luz - Abandonar"] = {
210424,
},
["Jarabe onírico de Ysera"] = {
210427,
},
["Teletransporte: El Trono del Crepúsculo"] = {
210431,
},
["Invocar actor de Anarys masculino"] = {
210432,
},
["Teletransporte: Profundidades del Crepúsculo"] = {
210434,
},
["Llamar a Centinoche alerta"] = {
210435,
},
["Llamar a Centinoche desprevenido"] = {
210436,
},
["¡Detén a Gul'dan!: Triturador muere 01"] = {
210439,
},
["Muln Furiatierra"] = {
210443,
},
["Fin de fase 2"] = {
210457,
},
["¡Detén a Gul'dan!: Tomando el poder 02"] = {
210461,
},
["Asistir a Jace"] = {
210468,
},
["Habilitar cristal"] = {
210469,
},
["sanar10"] = {
210470,
},
["Objetivo 2 completo"] = {
210474,
},
["Iniciar fase 3"] = {
210475,
},
["Maestro del escape"] = {
210476,
},
["Únete al grupo - Boja"] = {
210481,
212214,
},
["Forjado en el fuego: Muere Immolanth 01"] = {
210483,
},
["Forjado en el fuego: Tomado el poder 02"] = {
210486,
},
["Entre nosotros y la libertad: Muere Bastillax 01"] = {
210493,
},
["Between Us and Freedom: Bastillax Dies 02"] = {
210496,
},
["Entre nosotros y la libertad: Tomando poder 02"] = {
210500,
},
["Poder demoníaco"] = {
210508,
265273,
281870,
1276788,
},
["Aljaba temporal de tirador pasivo"] = {
210509,
},
["Tratado temporal de paladín sagrado pasivo"] = {
210510,
},
["Objetivo 3 Conversación de jefe caído"] = {
210511,
},
["Fase 3 - Jefe derrotado"] = {
210512,
},
["Invocar guardia lunar cautivo"] = {
210513,
},
["Activar objeto vil"] = {
210514,
},
["Capturar maná"] = {
210516,
},
["Invocar jefe de misión de Anarys masculino"] = {
210521,
},
["Invocar jefe de misión de Anarys femenino"] = {
210522,
},
["Energizar guardián"] = {
210523,
},
["¡Envenenados!"] = {
210524,
},
["Capaz de levantar el vaso"] = {
210531,
},
["Convoca a los vigilantes nocturnos"] = {
210543,
210554,
},
["Marca de Anarys masculino"] = {
210545,
},
["Caída de Orbe epoquérico"] = {
210546,
},
["Ala afilada"] = {
210547,
210553,
212842,
212853,
222140,
222142,
222143,
228743,
232747,
317908,
319275,
},
["Aura de condición"] = {
210548,
212732,
304219,
305537,
309551,
309559,
315471,
315994,
315998,
317637,
317638,
341899,
342030,
},
["Ritual de las fieras"] = {
210552,
},
["Instintos agudos"] = {
210557,
},
["Crear cargamento - Tropa - Brujo - Acólito - Cosecha negra iniciada"] = {
210560,
},
["Construir tropa - Brujo A - Acólitos cosecha oscura"] = {
210562,
},
["Crear cargamento - Tropa - Brujo - Diablillo - Diablillo"] = {
210565,
},
["Construir tropa - Diablillo - Diablillo"] = {
210566,
},
["Construir tropa - Demonios guardines viles"] = {
210567,
},
["Crear cargamento - Tropa - Brujo - Demonios de guardia vil"] = {
210568,
239376,
},
["Colmillos cortantes"] = {
210570,
},
["Poder feral"] = {
210571,
},
["Energía de Ashamane"] = {
210579,
210583,
},
["Marca de Anarys femenino"] = {
210587,
},
["Rasga la carne"] = {
210593,
},
["Aura de Guardián de Anarys"] = {
210596,
},
["Limpieza manantial"] = {
210598,
},
["Hazme clic cosmético"] = {
210599,
},
["Asegurada"] = {
210600,
},
["Clamamareas pretorianas"] = {
210604,
},
["Barrer patio"] = {
210605,
},
["Concentrador de Jonat, el Ancestro"] = {
210606,
},
["Concentración de Jonat"] = {
210607,
},
["Canciones de batalla"] = {
210608,
210653,
},
["Hambriento de maná"] = {
210615,
},
["Pesadillas destructivas"] = {
210617,
210619,
216757,
},
["Camino de las llamas"] = {
210621,
},
["Portal esmeralda"] = {
210625,
},
["Canciones de paz"] = {
210626,
210654,
},
["Canciones de la Legión"] = {
210628,
210656,
},
["Voluntad inquebrantable de Muze"] = {
210632,
},
["Golpe doloroso"] = {
210635,
},
["Raíces endurecidas"] = {
210638,
},
["Maestría del tótem"] = {
210643,
226772,
262395,
333925,
},
["Azote arcánico"] = {
210645,
},
["Discurso de Malorne"] = {
210647,
},
["Tejetormenta"] = {
210648,
410673,
},
["Protección de Ashamane"] = {
210650,
210655,
213557,
214274,
},
["Tótem de ascuas"] = {
210657,
210658,
262398,
262399,
},
["Tótem viento de cola"] = {
210659,
210660,
262400,
262401,
},
["Flujo inestable"] = {
210662,
232072,
},
["Lechuza gavilana del norte"] = {
210665,
},
["Ekowraith, creador de mundos"] = {
210667,
},
["Búho celador volantón"] = {
210669,
},
["Ojo extinto"] = {
210671,
},
["Ojo lleno de odio"] = {
210672,
},
["Ojo de inquisición"] = {
210673,
},
["Críañuela de sueño"] = {
210674,
},
["Vástago de la Pesadilla"] = {
210675,
},
["Zurriago sombrío"] = {
210676,
210686,
210687,
1264485,
},
["Gelatina de Tubería de cloaca"] = {
210677,
},
["Cerdito lomoalto"] = {
210678,
},
["Lechón marrón"] = {
210679,
},
["Lechón negro"] = {
210680,
},
["Cerdito taumatúrgico"] = {
210681,
},
["Roboalarma"] = {
210682,
},
["Imitación de Joyatrón"] = {
210683,
},
["Fijar objetivo al azar"] = {
210685,
210744,
210746,
},
["Cría roja"] = {
210690,
},
["Cría de Línea ley"] = {
210691,
},
["Cría púrpura"] = {
210692,
},
["Cría amarilla"] = {
210693,
},
["Bebé Vetecuerno"] = {
210694,
},
["Val'kyr nacida del Sol"] = {
210695,
},
["Activador"] = {
210696,
263870,
},
["Pequevermis tunkins"] = {
210697,
},
["Cría celestial"] = {
210698,
},
["Cría de murciélago vil"] = {
210699,
},
["Cachorro de corgi"] = {
210701,
},
["Mordedura de Ashamane"] = {
210702,
},
["Estrangulamiento sombrío"] = {
210703,
},
["Destripar de Ashamane"] = {
210705,
224435,
},
["Ping Shae"] = {
210708,
},
["Hielofuria"] = {
210714,
462816,
462818,
},
["Sentencia sagrada"] = {
210715,
210718,
},
["Frenesí de Ashamane"] = {
210722,
210723,
214843,
217363,
217364,
},
["Ritual de desvinculación"] = {
210724,
210763,
210768,
},
["Toque del Magi"] = {
210725,
210824,
210833,
321507,
343215,
},
["Marca de Aluneth"] = {
210726,
211056,
211076,
211088,
214849,
224968,
},
["Abandonado"] = {
210728,
210729,
},
["Deeeeeespacio"] = {
210730,
210732,
},
["T'uure"] = {
210733,
210734,
},
["Fase 2 - Cristal destruido"] = {
210735,
},
["Mejora 2.0 [Chamán|Ele] - Combate avanzado A - Vigía"] = {
210736,
},
["Mejora 2.0 [Chamán|Ele] - Combate avanzado B - Vigía"] = {
210737,
},
["Introducción"] = {
210739,
1226841,
1281808,
1281978,
},
["Tormenta estática"] = {
210747,
210748,
210749,
},
["Falla colapsante"] = {
210750,
},
["Aspecto del zorro"] = {
210751,
1219162,
1223907,
},
["Aspecto del halcón dragón"] = {
210752,
},
["Aspecto del mono"] = {
210753,
435533,
},
["Aspecto de la víbora"] = {
210754,
},
["Aspecto del halcón de hierro"] = {
210759,
},
["Azote rúnico"] = {
210764,
274773,
316239,
},
["Teletransporte (DND)"] = {
210765,
210767,
210771,
210775,
210776,
210778,
210782,
210785,
210793,
},
["Vaina de pesadilla"] = {
210766,
},
["Gesta de calentamiento de la adquisición del Paladín sagrado"] = {
210769,
},
["Ritual de las mareas"] = {
210773,
210876,
},
["Abandonar misión - Paladín sagrado"] = {
210779,
210784,
},
["La pesadilla más oscura"] = {
210780,
210786,
},
["Reconstrucción oscura"] = {
210781,
249113,
265089,
307569,
},
["Sombras retorcidas"] = {
210792,
210850,
210863,
210864,
210877,
214434,
221869,
316632,
316642,
316644,
316645,
316647,
316648,
316652,
341629,
342015,
},
["Trueno naciente"] = {
210804,
},
["¡Anomalía temporal!"] = {
210808,
371736,
},
["Aura de agua"] = {
210809,
},
["Receta: Moler semillas de yseralina en masa"] = {
210810,
},
["Receta: Moler aethril en masa"] = {
210811,
},
["Receta: Moler frondasueño en masa"] = {
210812,
},
["Receta: Moler vulpinia en masa"] = {
210813,
},
["Receta: Moler fjarnskaggl en masa"] = {
210814,
},
["Receta: Moler rosa de luz estelar en masa"] = {
210815,
},
["Receta: Moler hierba vil en masa"] = {
210816,
},
["Invocar escalera"] = {
210821,
},
["Terremoto de Ritual de las mareas"] = {
210823,
},
["Conversación de jefe final derrotado"] = {
210828,
},
["Pesca de Legion"] = {
210829,
271672,
271673,
},
["Conversación del jefe final completa"] = {
210834,
214499,
},
["Reactivando"] = {
210836,
210841,
241313,
311031,
311032,
384045,
1235818,
1240165,
},
["Parado en él"] = {
210837,
},
["Cuadro de diálogo de confirmación de experiencia individual general"] = {
210839,
},
["Profanación de Razelikh"] = {
210840,
337544,
},
["Marcar a Ly'leth 03"] = {
210843,
},
["Colocar hueso"] = {
210849,
211926,
221991,
},
["Crear cargamento - Tropa - Mago - Aprendiz"] = {
210851,
},
["Mantón de Acherus"] = {
210852,
210862,
},
["Asalto elemental"] = {
210853,
},
["Concentración del guardián serpiente"] = {
210855,
247571,
},
["Guardián serpiente de Vol'jin"] = {
210858,
},
["Herida vil"] = {
210860,
219991,
},
["Germinando"] = {
210861,
},
["Espaldares de maestro de las runas"] = {
210867,
},
["Invocando texto"] = {
210871,
210872,
},
["Pulso cargado"] = {
210875,
355584,
},
["Construir tropa - Elementales de agua de mago"] = {
210878,
},
["Construir tropa - Aprendiz de mago"] = {
210881,
},
["Construir tropa - Mago C"] = {
210882,
},
["Construir tropa - Caballero de la Muerte - Necrófagos"] = {
210883,
},
["Construir tropa - Caballero de la Muerte - Caballeros de Ébano"] = {
210884,
},
["Construir tropa - Caballero de la muerte C"] = {
210885,
},
["Construir tropa - Cazador de demonios - Guerreros Lengua de Ceniza"] = {
210886,
},
["Construir tropa - Cazador de demonios Illidari adepto"] = {
210887,
},
["Construir tropa - Cazador de demonios C"] = {
210888,
},
["Construir tropa - Dríades druida"] = {
210889,
},
["Construir tropa - Druida de la Zarpa"] = {
210890,
},
["Cuerno de Jale"] = {
210891,
210983,
},
["Construir tropa - Druidas protectores de la arboleda"] = {
210892,
},
["Construir tropa - Arqueros cazadores"] = {
210893,
},
["Construir tropa - Rastreadores cazadores"] = {
210894,
},
["Construir tropa - Cazador C"] = {
210895,
},
["Construir tropa - Escuderos paladines de la Mano de plata"] = {
210898,
},
["Construir tropa - Paladín - Caballeros de la Mano de plata"] = {
210899,
},
["Construir tropa - Paladín C"] = {
210900,
},
["Construir tropa - Sacerdote - Acólitos"] = {
210901,
},
["Construir tropa - Sacerdote - Zelotes"] = {
210902,
},
["Construir tropa - Sacerdote C"] = {
210903,
},
["Construir tropa - Pícaro - Bandidos"] = {
210904,
},
["Construir tropa - Pícaro - Piratas"] = {
210905,
},
["Construir tropa - Pícaro C"] = {
210906,
},
["Construir tropa - Chamán A - Invocadores de tierra"] = {
210907,
},
["Crear cuartel y confirmar paquete de experiencia individual"] = {
210908,
},
["Construir tropa - Chamán - Elementales inferiores"] = {
210909,
},
["Construir tropa - Chamán C - Ascendientes"] = {
210910,
},
["Construir tropa - Guerrero - Aspirante de Valarjar"] = {
210911,
},
["Construir tropa - Guerrero - Doncellas escuderas"] = {
210912,
},
["Construir tropa - Guerrero C"] = {
210914,
},
["Crear cargamento - Tropa - Mago - Elementales de agua"] = {
210915,
},
["Raíces unidas"] = {
210921,
210946,
},
["El camino de los Shadopan"] = {
210924,
},
["Tratando"] = {
210925,
210926,
381536,
},
["Trigger Trap"] = {
210928,
},
["Ataque sigiloso"] = {
210929,
212428,
},
["Suerte de cervecero"] = {
210930,
},
["Corazón de las Sombras"] = {
210932,
212352,
212458,
},
["Cólera de Odyn"] = {
210935,
210937,
211316,
211393,
353012,
354128,
},
["Crear cargamento - Tropa - Mago - C"] = {
210936,
},
["Crear Cargamento - Tropa - Caballero de la Muerte - Necrófagos"] = {
210938,
},
["Crear Cargamento - Tropa - Caballero de la Muerte - Caballeros de Ébano"] = {
210939,
},
["Crear Cargamento - Tropa - Caballero de la Muerte - C"] = {
210940,
},
["Crear cargamento - Tropa - Cazador de demonios - Guerreros Lengua de Ceniza"] = {
210941,
},
["Crear cargamento - Tropa - Cazador de demonios - Adepto Illidari"] = {
210943,
},
["Crear cargamento - Tropa - Cazador de demonios - C"] = {
210944,
},
["Crear cargamento - Tropa - Druida - Dríades"] = {
210945,
},
["Visual de retoño"] = {
210947,
},
["Tormenta oscura"] = {
210948,
211033,
211038,
211049,
211122,
211124,
213936,
},
["Crear cargamento - Tropa - Druida - Druida de la Zarpa"] = {
210949,
},
["Crear cargamento - Tropa - Druida - Protectores de la arboleda"] = {
210950,
},
["Crear cargamento - Tropa - Cazador - Arqueros"] = {
210951,
},
["Crear cargamento - Tropa - Cazador - Rastreadores"] = {
210952,
},
["Crear cargamento - Tropa - Cazador - C"] = {
210953,
},
["Crear cargamento - Tropa - Paladín - Escuderos de la Mano de plata"] = {
210954,
},
["Crear cargamento - Tropa - Paladín - Caballeros de la Mano de plata"] = {
210955,
},
["Crear cargamento - Tropa - Paladín - C"] = {
210956,
},
["Crear cargamento - Tropa - Sacerdote - Acólitos"] = {
210957,
},
["Crear cargamento - Tropa - Sacerdote - Zelotes"] = {
210958,
},
["Crear cargamento - Tropa - Sacerdote - C"] = {
210959,
},
["Crear cargamento - Tropa - Pícaro - Bandidos"] = {
210960,
},
["Crear cargamento - Tropa - Pícaro - Piratas"] = {
210961,
},
["Crear cargamento - Tropa - Pícaro - C"] = {
210962,
},
["Crear cargamento - Tropa - Chamán - A - Invocadores de tierra"] = {
210963,
},
["Crear cargamento - Tropa - Chamán - Elementales inferiores"] = {
210964,
},
["Crear cargamento - Tropa - Chamán - Ascendientes"] = {
210965,
},
["Crear cargamento - Tropa - Guerrero - Aspirante de Valarjar"] = {
210966,
},
["Crear cargamento - Tropa - Guerrero - Doncellas escuderas"] = {
210967,
},
["Crear cargamento - Tropa - Guerrero - C"] = {
210968,
},
["Kirel Narak"] = {
210970,
},
["Susurros oscuros - Abandonar - Teletransportar"] = {
210981,
},
["Susurros oscuros - Abandonar"] = {
210982,
},
["Ojo del destino"] = {
210984,
},
["Disolver purificación"] = {
210988,
212562,
},
["Furia de la fauce"] = {
210990,
228027,
228032,
228055,
228291,
228300,
228313,
230356,
},
["Bufas de piedra obsidiana"] = {
210992,
210999,
},
["Barrera chispatrueno"] = {
210993,
},
["Marcar a anciano 2"] = {
210997,
},
["Marcar a anciano 3"] = {
210998,
},
["Herida abisal"] = {
211000,
},
["Máscara de Reflejo exacto"] = {
211006,
},
["El Ojo del Vórtice"] = {
211007,
},
["Anulación de facción"] = {
211021,
223228,
337140,
387019,
},
["Mejorar interacciones de Latido de corazón"] = {
211024,
},
["Alma sombría"] = {
211026,
241701,
241718,
},
["Lanzamiento revertido de Marcar anciano 2"] = {
211030,
},
["Lanzamiento revertido de Marcar anciano 3"] = {
211031,
},
["Marcar al Señor del Terror"] = {
211035,
},
["Zona de celeridad"] = {
211037,
211064,
215131,
215132,
},
["Objeto - Caballero de la Muerte T19 Sangre 2P Bonificación"] = {
211039,
},
["Runa de muerte"] = {
211040,
},
["Objeto - Caballero de la Muerte T19 Sangre 4P Bonificación"] = {
211041,
},
["Objeto - Caballero de la muerte T19 Escarcha 2P Bonificación"] = {
211042,
},
["Cancelar montar vehículo"] = {
211044,
211072,
234101,
},
["Objeto - Caballero de la muerte T19 Escarcha 4P Bonificación"] = {
211045,
},
["Objeto - Caballero de la Muerte T19 Profano 2P Bonificación"] = {
211047,
},
["Objeto - Caballero de la Muerte T19 Profano 4P Bonificación"] = {
211050,
},
["Objeto - Cazador de demonios T19 Caos 2P Bonificación"] = {
211054,
},
["Estado visual de insecto"] = {
211055,
},
["Marca del cazador de Adam en todo"] = {
211059,
},
["Inicio"] = {
211066,
246504,
271648,
271941,
272068,
292066,
},
["Llega Malorne "] = {
211069,
},
["Comenzar canalización"] = {
211070,
},
["Brebaje de Rosa luz estelar"] = {
211071,
},
["Pisotón desecador"] = {
211073,
226816,
226821,
},
["Arcane Barrage (cosmetic)"] = {
211434,
},
["Objeto - Cazador de demonios T19 Caos 4P Bonificación"] = {
211074,
},
["Objeto - Cazador de demonios T19 Venganza 2P Bonificación"] = {
211075,
},
["Objeto - Cazador de demonios T19 Venganza 4P Bonificación"] = {
211077,
},
["Luz reconfortante"] = {
211080,
236846,
},
["Aguas fluidas"] = {
211084,
},
["Potenciación lunar"] = {
211091,
292664,
},
["Objeto - Druida T19 Balance 2P Bonificación"] = {
211092,
},
["Fauce de las Sombras"] = {
211099,
},
["Cocina suculenta"] = {
211102,
},
["Objeto - Druida T19 Balance 4P Bonificación"] = {
211104,
},
["Manos sucias"] = {
211105,
},
["El Destino de Azeroth"] = {
211106,
},
["Destreza del invocador"] = {
211108,
},
["Esporas umbrías"] = {
211110,
},
["Crear cargamento - Tropa - Monje - Celestiales"] = {
211114,
},
["Brecha de fase"] = {
211115,
},
["Construir tropa - Celestial"] = {
211116,
},
["Vínculo roto"] = {
211117,
294366,
294369,
294373,
345902,
1219550,
1219551,
1219554,
},
["Horno infernal"] = {
211119,
},
["Teletransporte en curso"] = {
211120,
211121,
211584,
},
["Colminfernos afilados"] = {
211123,
215111,
},
["Dimensión paralela"] = {
211125,
},
["Cólera de la Legión"] = {
211126,
},
["Reyerta de Torre Oscura"] = {
211128,
211197,
211570,
220098,
},
["Resolución firme"] = {
211131,
},
["Polvo feérico"] = {
211134,
211364,
284260,
},
["Vientos hediondos"] = {
211137,
240229,
240238,
264572,
264576,
264604,
355127,
355128,
},
["Objeto - Druida T19 Feral 2P Bonificación"] = {
211140,
},
["Objeto - Druida T19 Feral 4P Bonificación"] = {
211142,
},
["Invocar mago ebrio"] = {
211143,
},
["Abrir enlace"] = {
211144,
},
["Objeto - Druida T19 Guardián 2P Bonificación"] = {
211149,
},
["Objeto - Druida T19 Guardián 4P Bonificación"] = {
211150,
},
["¡Empalado!"] = {
211153,
},
["Estabilizar"] = {
211155,
211696,
221990,
408960,
1234024,
1264339,
1264425,
1264462,
1264463,
1264464,
},
["Llamar guardiaescamas"] = {
211157,
211159,
211163,
211164,
211166,
211167,
211175,
211281,
},
["Imperador"] = {
211158,
416230,
},
["Defensas naturales"] = {
211160,
1233585,
},
["50 de maná ancestral"] = {
211161,
222929,
},
["Objeto - Druida T19 Restauración 2P Bonificación"] = {
211165,
},
["Crea una botella de arcavino media llena"] = {
211168,
},
["Objeto - Druida T19 Restauración 4P Bonificación"] = {
211170,
232469,
},
["Vaso de arcavino"] = {
211171,
},
["Objeto - Cazador T19 Maestría de bestias 2P Bonificación"] = {
211172,
},
["Festín de Pesadilla"] = {
211178,
211180,
211182,
},
["Objeto - Cazador T19 Maestría de bestias 4P Bonificación"] = {
211181,
},
["Buscador de demonios"] = {
211184,
},
["Congelado en el tiempo"] = {
211187,
229899,
417587,
424924,
},
["Aliento podrido"] = {
211188,
211189,
211192,
211196,
241879,
241881,
273475,
273599,
},
["Estela destructiva"] = {
211191,
211198,
1277955,
1277956,
},
["Falla Arcana"] = {
211200,
},
["Gran cantidad de energía Arcana"] = {
211201,
},
["Invocar chispa astral"] = {
211202,
},
["Cortador arcano"] = {
211204,
211205,
211209,
211217,
211221,
211424,
1277975,
1277978,
1277979,
1277980,
1277981,
1277982,
},
["Pequeña cantidad de energía Arcana"] = {
211206,
},
["5P-2x3D activado"] = {
211207,
},
["Especialización de fuerza"] = {
211211,
211214,
211215,
211222,
211223,
211225,
211226,
211227,
211228,
211229,
211230,
211231,
211232,
211233,
211234,
211235,
211236,
211237,
211238,
211239,
211240,
211241,
211242,
211243,
211244,
211245,
211246,
211247,
211248,
211249,
211250,
211251,
211252,
211253,
211254,
211255,
292644,
},
["Rey Stormheim"] = {
211212,
211213,
},
["Los desechables"] = {
211218,
211219,
228906,
387600,
387601,
},
["Descargando…"] = {
211257,
},
["Vehículo Fúrbolg: Mantener"] = {
211270,
},
["Invocar vehículo aleatorio"] = {
211271,
},
["Vehículo aleatorio previo (zona de aura)"] = {
211272,
},
["Campeones: Invocar vehículo (Fúrbolg)"] = {
211276,
},
["Mejora 2.0 [Guerrero|Armas] - Combate avanzado A - Vigía"] = {
211277,
},
["Teletransporte desde Guerra de los Ancestros (Val'sharah)"] = {
211278,
234248,
234249,
234250,
},
["Mejora 2.0 [Guerrero|Armas] - Combate avanzado B - Vigía"] = {
211279,
},
["Obtener muestra de sangre"] = {
211284,
211467,
},
["Kill Credit: Habla con la Sociedad Empírea"] = {
211287,
},
["Nalthanis - Encantamiento cosmético"] = {
211288,
},
["Garra de oso"] = {
211290,
211292,
},
["Sangre drenada"] = {
211291,
},
["Pose de Arkethrax"] = {
211294,
},
["Vehículo Elfo de la Noche: Mantener"] = {
211301,
},
["Campeones: Invocar vehículo (Elfo de la Noche)"] = {
211302,
},
["Haz de fuerza"] = {
211307,
},
["Aguante artificial"] = {
211309,
},
["Q:42128 Abandonar"] = {
211312,
},
["Restitución de Arzobispo Benedictus"] = {
211317,
211336,
},
["Sarah Test"] = {
211318,
},
["Depurar - Despejar perjuicio de Hati"] = {
211320,
},
["Item - Hunter T19 Marksmanship 4P Bonus"] = {
211322,
},
["Item - Hunter T19 Marksmanship 2P Bonus"] = {
211331,
},
["Sarah Test 2"] = {
211334,
},
["Asalto enloquecido"] = {
211338,
211339,
},
["Item - Hunter T19 Survival 2P Bonus"] = {
211340,
},
["Visual de Cielos turbulentos"] = {
211341,
},
["Presión de fusión"] = {
211342,
211343,
211901,
212203,
},
["Haz Arcano empíreo (cosmético)"] = {
211350,
},
["Leerse a sí mismo"] = {
211366,
},
["Visual de martillo fantasma"] = {
211367,
},
["Toque de vida retorcido"] = {
211368,
211462,
},
["Invocación de facultad de mayordomo malvado 01"] = {
211371,
},
["Invocar facultad de mayordomo malvado 02"] = {
211372,
224355,
},
["Invocar facultad de mayordomo bueno 01"] = {
211376,
},
["Aura de activador de área de torbellino"] = {
211377,
},
["Invocar facultad de mayordomo bueno 05"] = {
211378,
},
["Item - Mage T19 Arcane 2P Bonus"] = {
211379,
},
["Imagen de Calindris"] = {
211380,
},
["Invocación de facultad del maníaco 01"] = {
211381,
},
["Salto de llamarada vil"] = {
211384,
},
["Item - Mage T19 Arcane 4P Bonus"] = {
211386,
},
["Poza de llamarada vil"] = {
211387,
211391,
},
["Viento turbulento"] = {
211388,
},
["Aliado de combate"] = {
211390,
},
["Piedra pesada"] = {
211392,
211413,
211465,
},
["Item - Mage T19 Fire 2P Bonus"] = {
211394,
},
["Item - Mage T19 Fire 4P Bonus"] = {
211395,
},
["Invocar Exiliado de Suramar"] = {
211396,
},
["Campeones: Invocar vehículo (Dríade)"] = {
211397,
},
["Vehículo dríade: Mantener"] = {
211398,
},
["En racha"] = {
211399,
},
["Ascuas a la deriva"] = {
211401,
211408,
211412,
224375,
224376,
224377,
402736,
402738,
402742,
402745,
402746,
},
["Objeto - Mago T19 Escarcha Bonificación de 4P"] = {
211404,
},
["Canción venenosa"] = {
211405,
},
["Objeto - Mago T19 Escarcha Bonificación de 2P"] = {
211411,
},
["Retirada engañosa"] = {
211414,
211416,
},
["Objeto - Monje T19 Maestro cervecero Bonificación de 2P"] = {
211415,
},
["Item - Monk T19 Brewmaster 4P Bonus"] = {
211417,
},
["Item - Monk T19 Mistweaver 2P Bonus"] = {
211418,
},
["Vientos desplegados"] = {
211419,
},
["Elevando"] = {
211421,
},
["Item - Monk T19 Mistweaver 4P Bonus"] = {
211423,
},
["Item - Monk T19 Windwalker 2P Bonus"] = {
211427,
},
["Item - Monk T19 Windwalker 4P Bonus"] = {
211430,
},
["Llamar a Plumanívea"] = {
211431,
},
["Maestro de los combos"] = {
211432,
401299,
401301,
},
["Item - Paladin T19 Holy 2P Bonus"] = {
211436,
},
["Item - Paladin T19 Holy 4P Bonus"] = {
211438,
},
["Voluntad del demonio interno"] = {
211439,
227069,
228240,
},
["Soltar piedra"] = {
211441,
},
["Objeto - Paladín T19 Reprensión Bonificación de 2P"] = {
211444,
},
["Invocar a Malorne"] = {
211445,
},
["Uno con el Claro"] = {
211446,
211447,
211580,
},
["Objeto - Paladín T19 Reprensión Bonificación de 4P"] = {
211448,
},
["Roca soltada"] = {
211458,
211460,
},
["Marcar Torbellino para moverse"] = {
211468,
},
["Soltar aquí"] = {
211469,
1276274,
},
["Toque desdeñado"] = {
211471,
211472,
211487,
},
["Aura de Guerra de los Ancestros de Val'sharah"] = {
211474,
},
["Invocar cría"] = {
211475,
283159,
},
["Vehículo Árbol: Mantener"] = {
211479,
},
["Aura de Guerra de los Ancestros de Altamontaña"] = {
211481,
},
["Auto transición de encuentro con Thwen"] = {
211482,
},
["Campeones: Invocar vehículo (árbol)"] = {
211483,
},
["Disparo de relámpago"] = {
211484,
211486,
211488,
},
["Falla crítica"] = {
211485,
},
["Maestría en sigilos"] = {
211489,
},
["Aura de área de condición de victoria"] = {
211490,
},
["Enredo espinoso"] = {
211493,
241750,
},
["Jabalina de pesadilla"] = {
211498,
211507,
},
["Transformación de nube blanca y esponjosa"] = {
211500,
},
["Brillo de orbe sagrado"] = {
211502,
},
["Dorothee"] = {
211506,
},
["Soledad"] = {
211508,
211509,
211510,
221837,
},
["Reyerta de Torre Oscura - Teletransporte"] = {
211514,
211576,
218880,
},
["Bocadillo electrizante"] = {
211515,
211516,
},
["Recompensa de victoria de Cielos turbulentos (Santuario 01)"] = {
211517,
},
["Cabezalata"] = {
211519,
},
["Test Mastery"] = {
211521,
},
["La Bruja"] = {
211523,
},
["Romulo"] = {
211524,
},
["Julianne"] = {
211525,
},
["Traje de la casa de la ópera"] = {
211527,
},
["Fórmula: Palabra de versatilidad"] = {
211528,
},
["Fantasía de Elune"] = {
211531,
},
["Atavío de arcanista"] = {
211534,
},
["Vestiduras Corazón Oscuro"] = {
211536,
},
["Armadura de acechagigantes"] = {
211537,
},
["Armadura de Justiciero"] = {
211538,
},
["Vestiduras de Cenarion"] = {
211539,
},
["Armadura de Destripador Nocturno"] = {
211540,
},
["Vestimentas de profecía"] = {
211542,
},
["Disfraz de nivel 1"] = {
211544,
},
["Ciudadano de Dalaran"] = {
211548,
},
["Recuperar Morheim"] = {
211549,
211550,
},
["Absorbedor de choques"] = {
211551,
211552,
},
["Objeto - Paladín T19 Protección Bonificación de 2P"] = {
211553,
},
["Objeto - Paladín T19 Protección Bonificación de 4P"] = {
211554,
},
["Haz de estabilización"] = {
211555,
292595,
452989,
},
["Objeto - Sacerdote T19 Disciplina Bonificación de 2P"] = {
211556,
},
["Mirada justiciera"] = {
211557,
243573,
},
["Congelación vil (cosmético)"] = {
211559,
},
["Item - Priest T19 Discipline 4P Bonus"] = {
211563,
},
["Vuelve a bombearlo"] = {
211568,
211569,
},
["Invocar a Esara Verrix"] = {
211572,
},
["Esara Verrinde está cerca"] = {
211573,
},
["Mascar cristal"] = {
211574,
},
["Visual de arma de potenciamiento"] = {
211577,
},
["¡A la batalla!"] = {
211585,
211586,
298583,
1233817,
},
["Tomar prestado artefacto"] = {
211587,
},
["Generic - Criteria - Complete"] = {
211590,
},
["Teletransportando"] = {
211593,
239337,
292670,
310060,
310062,
357963,
357969,
357983,
363660,
363944,
431518,
431519,
431520,
444066,
446917,
446921,
449851,
449852,
449853,
},
["Tomar prestado efecto de artefacto"] = {
211594,
},
["Cancelar Tomar prestado artefacto"] = {
211600,
},
["Finalización: La encuesta dice..."] = {
211602,
},
["Objetivo completado: La encuesta dice..."] = {
211603,
},
["Brillo Sagrado consumido"] = {
211605,
},
["Abordaje"] = {
211607,
250455,
250458,
399780,
1263246,
},
["Túnel de gusano ley"] = {
211611,
},
["Raíces reconfortantes"] = {
211612,
211619,
},
["Petardos bajo encantamiento"] = {
211613,
211814,
211817,
},
["Conversación de secuencia"] = {
211621,
},
["Vuela al Templo de las Tormentas"] = {
211623,
211624,
211653,
211655,
},
["Ignorar fuerza de movimiento de pesadilla"] = {
211627,
},
["Lanzamiento forzado de conversación"] = {
211630,
},
["Ablución caótica"] = {
211631,
},
["Eterna oscuridad"] = {
211634,
},
["Objeto - Sacerdote T19 Sagrado Bonificación de 2P"] = {
211638,
},
["Lanza hechizo útil"] = {
211639,
},
["Objeto - Sacerdote T19 Sagrado Bonificación de 4P"] = {
211640,
},
["Invocar maligno vetusto"] = {
211641,
},
["Invocar devorador cuántico"] = {
211642,
},
["Completar evento"] = {
211644,
211679,
211892,
213604,
213671,
213684,
213827,
214149,
214150,
214151,
214152,
214153,
214154,
214155,
214156,
214157,
214159,
214160,
214161,
215436,
215437,
215438,
215439,
223916,
223927,
},
["Objeto - Sacerdote T19 Sombras Bonificación de 2P"] = {
211646,
},
["Tutorial de perímetro de búhogatito (engendro)"] = {
211648,
},
["Toque del Purificador"] = {
211649,
},
["Lanzar Árbol mecánico de la sala de orden"] = {
211650,
},
["Objeto - Sacerdote T19 Sombras Bonificación de 4P"] = {
211654,
},
["Ráfaga carroñera"] = {
211656,
242470,
242480,
242489,
242540,
1307700,
},
["Conversación: Gemelos eredar"] = {
211660,
},
["Objeto - Pícaro T19 Sutileza Bonificación de 2P"] = {
211661,
},
["Objeto - Pícaro T19 Sutileza Bonificación de 4P"] = {
211663,
},
["Item - Rogue T19 Outlaw 2P Bonus"] = {
211667,
},
["Item - Rogue T19 Outlaw 4P Bonus"] = {
211668,
},
["Atadura fatídica"] = {
211670,
211683,
},
["Item - Rogue T19 Assassination 2P Bonus"] = {
211671,
},
["Carne mutilada"] = {
211672,
340431,
381672,
394021,
},
["Item - Rogue T19 Assassination 4P Bonus"] = {
211673,
},
["Puntas del vacío de las profundidades"] = {
211674,
211675,
211676,
211677,
},
["Rasgadura en la realidad"] = {
211678,
},
["Cadenas de la Legión"] = {
211684,
211686,
211689,
236727,
},
["Trance concentrado"] = {
211685,
},
["Reclamando armas..."] = {
211687,
},
["Energía Arcana inestable"] = {
211691,
211748,
211755,
},
["Atado al vacío"] = {
211698,
},
["Activador del jefe 1"] = {
211700,
},
["Invocar gran maligno"] = {
211701,
434587,
457578,
},
["Lanzamiento al revés de Montar sobre vehículo"] = {
211703,
},
["Hacer desaparacer pasajeros"] = {
211704,
},
["Seguidor: Duque Hydraxis"] = {
211707,
},
["Seguidor: Duque Hydraxis - Añadido"] = {
211708,
},
["Abalanzamiento amoroso"] = {
211709,
},
["Seguidor: Clamatormentas Mylra - Añadido"] = {
211711,
},
["Asignar barra de hechizos de brujo"] = {
211718,
},
["Discordia de Thal'kiel"] = {
211720,
211727,
211729,
},
["Chispa Arcana"] = {
211737,
},
["Ascensión titánica"] = {
211739,
},
["Temblor de cámara grande"] = {
211741,
},
["Cráneo de los eredar - Invocar"] = {
211743,
},
["Energía arcana cosmética 1"] = {
211746,
236252,
},
["Energía arcana cosmética 2"] = {
211747,
},
["Mirando a la oscuridad"] = {
211749,
},
["Pisada vil"] = {
211752,
211754,
},
["Portal: Argus"] = {
211757,
211758,
},
["Aluneth predeterminado"] = {
211760,
},
["Disolver vileza"] = {
211762,
},
["Recuperando el Cráneo de los Man'ari"] = {
211766,
},
["Eco de Engendro de Aluneth"] = {
211768,
},
["Aluneth controlado"] = {
211770,
211772,
},
["Profecías de fatalidad"] = {
211771,
},
["Ojo de la bestia"] = {
211774,
211775,
},
["Ritual de agua"] = {
211779,
274341,
274343,
287795,
287813,
430686,
},
["Tomo exótico"] = {
211791,
},
["Hojas de caos"] = {
211796,
211797,
214796,
247938,
},
["Crecimiento milagroso"] = {
211798,
},
["Fragmentos volátiles"] = {
211801,
214660,
214661,
214662,
214663,
226279,
},
["Cofre de naga"] = {
211803,
},
["Erupción y manifiesto"] = {
211804,
},
["Summon Creep Area Trigger"] = {
211806,
216126,
216127,
219165,
264691,
272750,
272751,
281849,
300118,
300119,
312475,
312476,
351051,
351052,
},
["Activador periódico de área de invocación de espectro, aparición"] = {
211807,
},
["Mezclando tinta"] = {
211808,
},
["Lanzar cofre de naga"] = {
211809,
},
["Quemado hasta los huesos"] = {
211812,
227108,
},
["Conversación: Hermanas controladas"] = {
211815,
},
["Lanzar tutorial de migajas"] = {
211818,
211819,
212806,
213938,
214327,
214356,
214361,
215140,
216957,
218673,
218675,
218697,
218698,
},
["Cosmetic - Cataclysm Cast State"] = {
211821,
},
["Examinando libro exótico"] = {
211822,
},
["Activador general 10 para objetivo"] = {
211825,
},
["Glifo del Salvador llameante"] = {
211829,
225560,
},
["Salvador llamenate"] = {
211830,
},
["Mano de plata"] = {
211838,
211842,
},
["Bomba de fuego infernal"] = {
211840,
211841,
211843,
211844,
211847,
211849,
211891,
211894,
211895,
211896,
},
["Estocada flebotómica"] = {
211845,
211846,
},
["La Cólera de Azshara: escala de Maretista de Golganneth y estado visual"] = {
211850,
},
["Guardia siniestra"] = {
211861,
211864,
},
["Tumba de Tyr destruida"] = {
211862,
211867,
},
["Cosmetic - Falling Rocks"] = {
211871,
},
["Detonación purificadora"] = {
211878,
213403,
},
["Visual de falla de distorsión"] = {
211880,
},
["Cerrar falla de distorsión"] = {
211883,
},
["El gran anzuelo"] = {
211885,
},
["Ablatido"] = {
211887,
},
["Visual de Calavera de demonología"] = {
211888,
},
["Fregado"] = {
211897,
211907,
211948,
271691,
272097,
},
["Glifo del Ojo del Inquisidor"] = {
211899,
225554,
},
["Ojo del Inquisidor"] = {
211900,
},
["Conversación: Usar la Sangrita"] = {
211902,
},
["Invocar a Thurox"] = {
211908,
},
["Glifo del Ojo demoníaco"] = {
211910,
},
["Invocar trampa de runa encantadora"] = {
211922,
263087,
},
["Invocar Chispa de distorsión"] = {
211923,
},
["Revierte el lanzamiento de invocar Chispa de distorsión"] = {
211924,
},
["Bonus Kill Credit Credit: La encuesta dice..."] = {
211925,
},
["Trampa de runa encantadora"] = {
211928,
263089,
},
["Visual de Devorador cuántico"] = {
211929,
},
["Devorador cuántico"] = {
211930,
},
["Bota grande"] = {
211931,
},
["Sueño ancestral"] = {
211935,
211939,
216512,
216516,
},
["Lanzar cebo inservible"] = {
211950,
},
["Item - Shaman T19 Elemental 2P Bonus"] = {
211951,
},
["Aluneth"] = {
211954,
},
["Interrogar"] = {
211955,
217807,
220447,
440301,
1216647,
1216737,
},
["Lanzar libro"] = {
211958,
},
["Item - Shaman T19 Elemental 4P Bonus"] = {
211963,
},
["Conversation - Sisters"] = {
211966,
},
["Tomar botín"] = {
211968,
},
["PH - Rampage Fury Generation On Hit"] = {
211969,
211971,
},
["Kit del cervecero"] = {
211972,
211973,
},
["Toque liberado"] = {
211976,
211989,
},
["Otorga semillas"] = {
211977,
},
["Aura de prevención de Elfo Azuregos"] = {
211978,
},
["Cancelar Aura de prevención de Elfo Azuregos"] = {
211979,
},
["Vínculo"] = {
211982,
211983,
},
["Vínculo estruendoso"] = {
211985,
},
["Item - Shaman T19 Enhancement 2P Bonus"] = {
211987,
},
["Item - Shaman T19 Enhancement 4P Bonus"] = {
211988,
},
["Esencia desatada"] = {
211990,
},
["Item - Shaman T19 Restoration 2P Bonus"] = {
211992,
},
["Objeto - Chamán T19 Restauración Bonificación de 4P"] = {
211993,
},
["Lanzar manta"] = {
211995,
},
["Conversation - TH - Stage 4"] = {
211998,
},
["Lanzar pastel"] = {
211999,
370616,
},
["Lanzar Trueno Furioso, espada bendita del Hijo del Viento"] = {
212001,
},
["Objeto - Brujo T19 Aflicción Bonificación de 2P"] = {
212002,
},
["Objeto - Brujo T19 Aflicción Bonificación de 4P"] = {
212003,
},
["Objeto - Brujo T19 Demonología Bonificación de 2P"] = {
212005,
},
["Lanzar Guja de guerra de Azzinoth"] = {
212006,
},
["Item - Warlock T19 Demonology 4P Bonus"] = {
212007,
},
["Lanzar bota"] = {
212008,
261017,
},
["Titánica"] = {
212009,
212010,
212011,
212012,
212013,
},
["Item - Warlock T19 Destruction 4P Bonus"] = {
212017,
},
["Item - Warlock T19 Destruction 2P Bonus"] = {
212018,
},
["Abrazo de Caos"] = {
212019,
},
["Golpe temerario"] = {
212033,
},
["Trucos deshonestos"] = {
212035,
212150,
213995,
},
["Decal Test"] = {
212038,
247241,
247244,
},
["Sanar amigo de la Alianza"] = {
212041,
},
["Transformar barril"] = {
212042,
218902,
},
["Sanar amigo de la Horda"] = {
212043,
},
["Bebidas de Aluneth"] = {
212044,
212220,
228421,
},
["Vapores sanadores"] = {
212047,
212049,
212053,
},
["Visión ancestral"] = {
212048,
256714,
1309117,
},
["Conversación de puerta Empírea"] = {
212052,
},
["Ataduras viles"] = {
212054,
214410,
214414,
226459,
236724,
},
["Conversación de rotonda Empírea"] = {
212055,
},
["Hojas envenenadas"] = {
212061,
212064,
389243,
},
["Sangre nueva - Abandonar"] = {
212062,
},
["Efecto del ritual"] = {
212066,
},
["Tratar quemaduras"] = {
212067,
212068,
221989,
},
["Potenciación temporal"] = {
212074,
392659,
},
["Espíritu secuestrado"] = {
212078,
212120,
},
["Canalizar Tormenta con Relámpago - Cosmético"] = {
212079,
},
["Conversación entrando al edificio"] = {
212080,
},
["Trato del ladrón"] = {
212081,
213985,
354825,
354827,
},
["Barril ambulante"] = {
212083,
},
["Devastación vil"] = {
212084,
212105,
212106,
320639,
333105,
333110,
333120,
346502,
346503,
393831,
393834,
1227117,
1227119,
},
["Mareas captivas"] = {
212091,
212095,
212096,
212097,
212098,
212101,
212201,
},
["Crédito de Farondis"] = {
212092,
},
["Crédito de Irisse"] = {
212093,
},
["Crédito de Garuhod"] = {
212094,
},
["Carga temporal"] = {
212099,
226845,
},
["Aura de área de fuente Arcana"] = {
212102,
212221,
212248,
},
["Machaque temporal"] = {
212109,
212115,
222283,
},
["Fórmula: favor del carroñero"] = {
212114,
},
["Desaparecer del combate"] = {
212121,
},
["Simultáneo"] = {
212123,
213804,
213872,
213884,
388477,
388478,
388479,
388480,
},
["Misión de mundo - Lanzamiento de logro"] = {
212128,
},
["La marcha de la Legión"] = {
212132,
},
["Formula: Favor del favorito"] = {
212139,
},
["Objeto - Bonificación de Guerrero T19 DPS 4P"] = {
212156,
},
["Objeto - Bonificación de Guerrero T19 Furia 2P"] = {
212157,
},
["Objeto - Bonificación de Guerrero T19 Furia 4P"] = {
212158,
},
["Sarah's Test Ashbringer Impact"] = {
212164,
},
["Furia de la marea"] = {
212165,
212177,
212184,
212185,
212186,
260599,
260691,
265235,
272960,
388532,
},
["Suelo purificado"] = {
212170,
212639,
212681,
},
["Odr, chal Ymirjar"] = {
212172,
212173,
337163,
337164,
},
["Actualizar interacciones, Cambio de fase y Auras de zona"] = {
212176,
},
["Terminación de la caja fuerte de Neuxs"] = {
212180,
},
["Lanzamiento del regreso de la orden del mago"] = {
212181,
},
["Invocar fuegos fatuos"] = {
212187,
212188,
212191,
212192,
212194,
},
["Activador de crédito de Ojos Nocturnos"] = {
212189,
},
["Lanza de Egyl"] = {
212196,
212969,
},
["Conversación de puerta Empírea - Guardia"] = {
212202,
},
["Crear: Vial carmesí"] = {
212205,
},
["Cosmetic - Greater Holy Channeling"] = {
212206,
},
["Garras vapuleadoras"] = {
212207,
256619,
256620,
270120,
275085,
288517,
},
["Activación de orbe sagrado"] = {
212208,
},
["Efectos de fuente Arcana - Pequeña"] = {
212209,
},
["Únete al grupo - Boros"] = {
212212,
},
["Cosmetic - Big Holy Explosion"] = {
212213,
258781,
},
["Sello de Necrofantasia"] = {
212216,
},
["El control reina"] = {
212217,
354406,
354420,
},
["Efectos especiales de fuente Arcana - Grande"] = {
212222,
},
["Fórmula: Favor del recolector"] = {
212226,
},
["Haz de fuego vil"] = {
212228,
},
["Incubando"] = {
212231,
318542,
323618,
},
["Item - Warrior T19 Protection 2P Bonus"] = {
212237,
},
["Invocar dríada"] = {
212242,
212243,
},
["Item - Warrior T19 Protection 4P Bonus"] = {
212244,
},
["Bloqueo crítico"] = {
212245,
},
["Estatua quebradiza"] = {
212246,
},
["La mirada dorada"] = {
212247,
},
["Invocación de transformación de mayordomo malvado 03"] = {
212259,
},
["Invocación de transformación de mayordomo malvado 04"] = {
212260,
},
["Invocación de transformación de mayordomo malvado 05"] = {
212261,
},
["Llamado de transformación de maniaco 02"] = {
212263,
},
["Llamado de transformación de maniaco 03"] = {
212264,
},
["Llamado de transformación de maniaco 04"] = {
212265,
},
["Llamado de transformación de maniaco 05"] = {
212266,
},
["Impulso del Estruendor"] = {
212270,
},
["Forma del vacío de Mordoth"] = {
212271,
},
["Armamento resplandeciente"] = {
212272,
},
["Guardia resistente"] = {
212273,
},
["Qa'pla, Orden de guerra Eredun"] = {
212278,
336830,
},
["Crear cargamento - Tropa - Monje - Niuzao - Adepto del buey"] = {
212279,
},
["Cosmetic - Void Lightning 2"] = {
212280,
},
["Construir tropa - Estudiante de Niuzao - Adepto del buey"] = {
212281,
},
["Cremación"] = {
212282,
212327,
470363,
1289875,
1295269,
1303163,
1306664,
},
["Símbolos de la muerte"] = {
212283,
227151,
247895,
319063,
328077,
},
["Forzar reacción de Therazane"] = {
212285,
262703,
},
["Cuadro clicable"] = {
212286,
279597,
},
["Egoísta"] = {
212287,
},
["Legión Ardiente"] = {
212291,
},
["Resguardo abisal"] = {
212295,
467521,
},
["Volatilidad temporal"] = {
212297,
212302,
212320,
},
["Gólem de carne"] = {
212298,
},
["Cosmetic - Void Lightning 1"] = {
212300,
},
["Introducción de la conversación POI"] = {
212301,
},
["Invocación de transformación de mayordomo bueno 02"] = {
212308,
},
["Invocación de transformación de mayordomo bueno 03"] = {
212309,
},
["Invocación de transformación de mayordomo bueno 04"] = {
212310,
},
["Libro durmiente de encantamiento"] = {
212315,
212360,
},
["Nukitsuke"] = {
212326,
},
["Puerta arcana"] = {
212328,
},
["La garra del superpredador"] = {
212329,
},
["Fase de finalización del minijefe Rotonda"] = {
212330,
},
["Cuchilla"] = {
212333,
212335,
},
["Glifo del tridente"] = {
212339,
225543,
},
["Aura de objeto encantado"] = {
212340,
},
["Tridente"] = {
212343,
},
["Glifo del gancho"] = {
212354,
225541,
},
["Glifo de Caza de cabezas"] = {
212358,
},
["Rebanacabezas"] = {
212359,
411929,
411930,
},
["Canalización de fuego vil"] = {
212361,
},
["Comprobar Trepadora"] = {
212362,
},
["Cajón durmiente de encantamiento"] = {
212363,
212372,
212374,
},
["Cancelar acumulación de Trepadora"] = {
212369,
},
["Interrogado"] = {
212370,
},
["Podredumbre y descomposición"] = {
212371,
},
["Efecto visual de reasignación de artefacto "] = {
212377,
},
["Bilis protectora"] = {
212384,
212385,
},
["Succión de los Man'ari"] = {
212391,
},
["Lápiz durmiente de encantamiento"] = {
212392,
},
["Crear cargamento - Tropa - Monje - Xuen - Adepto del tigre"] = {
212394,
},
["Construir tropa - Estudiante de Xuen - Adepto del tigre"] = {
212395,
},
["Fórmula: Lápiz encantado"] = {
212398,
},
["Hiro el Sanador"] = {
212399,
213473,
},
["Brebaje de Hiro"] = {
212400,
212401,
},
["Invocar misil visual dríada"] = {
212402,
212409,
212432,
212433,
213025,
},
["Transform Infernal"] = {
212405,
},
["Glifo de Aracnofobia"] = {
212407,
225535,
},
["Aracnofobia"] = {
212408,
1301593,
1301594,
},
["Glifo del némesis de Nesingwary"] = {
212410,
225536,
},
["Némesis de Nesingwary"] = {
212411,
},
["DespejarTodo de Adam"] = {
212413,
},
["Campeón del Hacha de Runas"] = {
212415,
},
["Falla de nada <NYI>"] = {
212418,
},
["Montura Caminarriscos de Dominios de Tormenta"] = {
212421,
},
["Disparo vagador"] = {
212423,
248856,
},
["Hachas de runas"] = {
212427,
},
["Golpe de Shado"] = {
212435,
},
["Invocar elementales monstruosos"] = {
212450,
},
["Glifo de la llama de antigravedad goblin"] = {
212451,
225539,
},
["Bengala antigravedad goblin"] = {
212452,
},
["Invocar Señor vil"] = {
212459,
212460,
1217445,
},
["Disolver pesadilla"] = {
212461,
212563,
},
["Visual de Invocar fuegos fatuos"] = {
212466,
212467,
},
["Gancho de carne"] = {
212470,
212528,
212540,
},
["Invocar cresas de sangre"] = {
212473,
212475,
212476,
},
["Imagen proyectada"] = {
212474,
1293950,
},
["Cercanías de puesto de vigilancia"] = {
212479,
212480,
},
["Ravandwyr - Esara - Conversación de introducción"] = {
212484,
},
["Fórmula: herboristería de Legion"] = {
212485,
},
["PH - Barrier Lasts Longer and Applies Atonement"] = {
212486,
},
["Fórmula: topografía de Legion"] = {
212487,
},
["Fórmula: minería de Legion"] = {
212488,
},
["Pieza fundida montada"] = {
212493,
},
["Aniquilado"] = {
212494,
215458,
},
["Crear runa vil empírea"] = {
212510,
},
["Marineros naufragados: Lanzar versión de la Alianza de la misión"] = {
212516,
},
["Marineros naufragados: Lanzar versión de la Horda de la misión"] = {
212517,
},
["Glifo de hielo agrietado"] = {
212524,
},
["Hielo agrietado"] = {
212525,
},
["Glifo de hielo seco"] = {
212526,
},
["Hielo seco"] = {
212527,
},
["Rayo láser"] = {
212529,
},
["Replicar: Marca de Escarcha"] = {
212530,
},
["Teletransportador de Astoril"] = {
212534,
},
["Corrupción de Garraspectral"] = {
212536,
},
["Crear activador de área de contrabandistas"] = {
212538,
},
["Botines astutos de Thraxi"] = {
212539,
},
["Esfera de obliteración"] = {
212542,
},
["Mejora 2.0 - Muñeco objetivo imposible de matar"] = {
212543,
},
["Ritual del Rabioso"] = {
212544,
},
["BUG - Hide Damage Absorb UI"] = {
212545,
},
["Llamada vivificante "] = {
212546,
},
["Emisión vil"] = {
212547,
251972,
},
["Misil sagrado"] = {
212548,
},
["Conversation - TH - Stage 5"] = {
212550,
},
["Caminata espectral"] = {
212552,
212654,
218999,
219006,
219014,
223804,
},
["Marca del Rabioso"] = {
212553,
277499,
},
["Carga de embestida"] = {
212554,
212555,
212556,
212557,
},
["Invocar Furia vil"] = {
212558,
},
["Mejora 2.0 - Muñeco objetivo imposible de matar - Efecto de muerte"] = {
212560,
},
["Mirada curiosa"] = {
212564,
212565,
214957,
},
["Invocar orbe de tormento"] = {
212567,
212569,
214970,
216934,
216935,
216936,
},
["Abrazo Sangrepiedra"] = {
212572,
},
["Botines atrapadores de Nesingwary"] = {
212574,
212575,
},
["Tonel pesado"] = {
212578,
},
["Ojo del observador"] = {
212580,
},
["Teletransporte: Pesadilla de Malorne"] = {
212581,
},
["Incisión de ritual"] = {
212583,
},
["Conversación de invocación de Esara"] = {
212584,
},
["Límites de arena nivel A"] = {
212585,
},
["Ataque Alatormenta"] = {
212586,
212906,
},
["Límites de arena nivel B"] = {
212588,
},
["Límites de arena nivel C"] = {
212589,
},
["Límites de arena nivel D"] = {
212590,
},
["Límites de arena nivel E"] = {
212591,
},
["Nivel de demencia mítica A"] = {
212592,
},
["Nivel de demencia mítica B"] = {
212593,
},
["Nivel de demencia mítica C"] = {
212594,
},
["Nivel de demencia mítica D"] = {
212595,
},
["Soltar barril (viticultor)"] = {
212596,
},
["Nivel de demencia mítica E"] = {
212597,
},
["Portando vino de maná"] = {
212598,
},
["Escena de visión de destino"] = {
212602,
},
["Invocar dracos"] = {
212603,
212604,
},
["Cazador de demonios de Caos"] = {
212612,
},
["Cazador de demonios de Venganza"] = {
212613,
},
["Activar Caja celeste de viento"] = {
212614,
},
["Activar Caja celeste de huracán"] = {
212615,
},
["Haz de Escarcha vil empírea (Cosmético)"] = {
212616,
},
["Placer en el dolor"] = {
212618,
},
["Llamar a manáfago"] = {
212619,
},
["Rastreador de tipejos"] = {
212622,
212624,
226953,
226954,
},
["Maestro invocador"] = {
212628,
1240189,
},
["Purificar terreno"] = {
212630,
212724,
214249,
295959,
},
["Raptor espectral"] = {
212633,
},
["Piedritas"] = {
212634,
228353,
},
["Glifo de Piedritas"] = {
212635,
225552,
},
["Glifo de Chisporroteo"] = {
212636,
225551,
},
["Red del rastreador"] = {
212638,
361127,
},
["Venda de alivio"] = {
212640,
},
["Reina"] = {
212643,
},
["Marca de Deflagración de Escarcha"] = {
212648,
},
["Crédito por logro de participante de carrera de caracoles"] = {
212657,
},
["Grupo de caza"] = {
212658,
},
["Cosmetic - Wyrmtongue Carrying Whelps"] = {
212659,
},
["Luminosidad de Dalaran"] = {
212660,
292848,
292849,
},
["Ataque osado"] = {
212661,
212671,
212672,
},
["Aura vil Empírea (Cosmética)"] = {
212662,
},
["Barón Scaldius"] = {
212665,
},
["Aura: quitar guardián"] = {
212666,
213965,
},
["Alimentar a Theryn"] = {
212674,
},
["Invocar navío inactivo"] = {
212675,
},
["¡Zoom!"] = {
212677,
334251,
334253,
},
["Disparo explosivo: ¡Detonar!"] = {
212679,
},
["Cosmetic - SitChairMed and Read Scroll Breakable"] = {
212682,
},
["Aliados ancestrales: Abandonar"] = {
212684,
},
["Hilo de telaceniza"] = {
212685,
},
["Invocar a Sylendra Cantoclaro"] = {
212689,
},
["Invocar a Mylune"] = {
212693,
219164,
},
["Atuendo de Boombrul"] = {
212695,
},
["Crear arcavino"] = {
212703,
},
["Crear tonel de arcavino"] = {
212705,
},
["Quitar tonel"] = {
212706,
},
["Nubes crecientes"] = {
212707,
212708,
212709,
212710,
212711,
212712,
215294,
436201,
},
["Cólera de Yvelyn"] = {
212713,
212714,
215416,
215418,
215419,
215420,
},
["Estandarte de poder"] = {
212719,
},
["Misiles de fuego de alma"] = {
212725,
},
["Fuerzas de la Pesadilla"] = {
212726,
212976,
212978,
},
["Detonar: Marca de Escarcha"] = {
212734,
212735,
},
["Charco de escarcha"] = {
212736,
222138,
},
["Halcón inferno"] = {
212737,
},
["Carga siniestra"] = {
212740,
212741,
212742,
},
["Rechazo de la puerta de la cámara W"] = {
212745,
},
["Liberar crías"] = {
212748,
},
["Zoom"] = {
212749,
},
["Mata al mensajero"] = {
212750,
},
["Marejada sanadora"] = {
212751,
277036,
},
["Sacrificio infame"] = {
212756,
},
["Misión de mundo - Lanzamiento de logro - Envoltorio de forzar lanzamiento"] = {
212759,
212761,
},
["Conversación: Provocación de Torok"] = {
212760,
212762,
},
["Caminante blanco"] = {
212764,
212765,
},
["Muerte de libro"] = {
212766,
},
["Draco de la tormenta comiendo"] = {
212768,
},
["Teletransporte a Torre de mando"] = {
212769,
},
["Canalización del demonio"] = {
212774,
236660,
249060,
},
["Orden del Jarl"] = {
212775,
},
["Llenar piel de arcavino"] = {
212779,
},
["Ofrecer vino"] = {
212781,
},
["Práctica con varita"] = {
212782,
},
["Crear piel completa de arcavino"] = {
212783,
},
["Tormenta de ojos"] = {
212784,
212790,
212791,
},
["Desarraigo"] = {
212786,
212788,
264038,
275720,
276028,
278849,
418030,
1244277,
1244278,
1244316,
1244318,
1244325,
1255205,
1287091,
},
["Mejora 2.0 [Guerrero|Armas] - Establecer CD por CS para practicar"] = {
212789,
},
["Marca de Argus"] = {
212794,
212795,
213740,
215413,
220109,
},
["Detonación de engendro de odio"] = {
212797,
},
["Trampa marina"] = {
212798,
212844,
212851,
},
["Baliza de desplazamiento"] = {
212799,
},
["Entre las páginas"] = {
212804,
212949,
212956,
212957,
229726,
229731,
229735,
371003,
},
["Mejora 2.0 - Iniciar demora al pisar"] = {
212805,
},
["Lanzar maestro de tutorial de migajas "] = {
212807,
},
["¡PELLIZCADO!"] = {
212808,
},
["Kill Credit de madera a la deriva"] = {
212809,
},
["Recompensa de perlas"] = {
212810,
},
["Hedor de las algas"] = {
212811,
},
["???"] = {
212812,
459549,
},
["Estado de Nova de Escarcha"] = {
212815,
},
["Aceptar el dolor"] = {
212816,
},
["Muerte ardiente"] = {
212817,
212818,
389220,
414585,
465094,
465095,
465096,
465268,
465276,
471541,
1307369,
1307371,
1307372,
},
["Voluntad de los Illidari"] = {
212819,
389695,
},
["Devorar almas"] = {
212821,
253504,
},
["De vuelta a tiro"] = {
212823,
1290064,
},
["Verificador de rango - Lejano"] = {
212824,
228414,
},
["Demasiado cerca"] = {
212825,
},
["Destrozar las almas"] = {
212827,
},
["Valtrois Transition Guardian Aura"] = {
212828,
},
["Pinchos defensivos"] = {
212829,
212871,
},
["Pulso de taquiones"] = {
212831,
},
["Sacudida chisporroteante"] = {
212837,
212838,
212841,
},
["Sabotear portal"] = {
212839,
},
["Disminuir rango detectado"] = {
212843,
},
["La sabiduría del Concejo"] = {
212846,
},
["Lanzando magia de hielo"] = {
212848,
},
["Granada clon"] = {
212849,
},
["Piedra de batalla de alimaña inmaculada"] = {
212856,
},
["Piedra de batalla elemental inmaculada"] = {
212857,
},
["Piedra de batalla mágica inmaculada"] = {
212858,
},
["Piedra de batalla del dragonante inmaculada"] = {
212859,
},
["Piedra de batalla del vuelo inmaculada"] = {
212860,
},
["Piedra de batalla mecánica inmaculada"] = {
212861,
},
["Piedra de batalla de bestia inmaculada"] = {
212862,
},
["Piedra de batalla acuática inmaculada"] = {
212863,
},
["Piedra de batalla de no muerto inmaculada"] = {
212864,
},
["Fase de portal llamarada vil"] = {
212865,
},
["Piedra de batalla del humanoide inmaculada"] = {
212866,
},
["Trompeta estruendosa"] = {
212868,
},
["Impartiendo sabiduría"] = {
212869,
212923,
},
["Amputadores feroces rojos"] = {
212875,
236757,
},
["Duelo de mascotas 7.0 - Suministros para mascotas"] = {
212883,
},
["Conversación mística"] = {
212890,
212891,
212892,
},
["Vista de Zoth"] = {
212893,
},
["Llamas demoniacas"] = {
212894,
},
["Efecto de centelleo esparcido"] = {
212896,
},
["Conversación de Helya"] = {
212898,
212900,
212902,
212903,
212904,
212907,
212916,
212917,
212918,
212919,
},
["Detonación de explosión vil"] = {
212901,
},
["Centelleo esparcido"] = {
212908,
},
["Crédito de libro 01"] = {
212912,
},
["Book Credit 02"] = {
212913,
},
["Book Credit 03"] = {
212914,
},
["Cosméticos de aparición de Orbe de estática"] = {
212915,
},
["Flujo odioso"] = {
212920,
212928,
212930,
212933,
},
["Sigilo de centelleo esparcido"] = {
212922,
},
["Sigilo de Angustia"] = {
212926,
212927,
212931,
212932,
212934,
212937,
},
["Ofrenda de protección"] = {
212929,
},
["Fuerza de Sal'salabim"] = {
212935,
383697,
},
["Estandarte de protección"] = {
212936,
},
["Invocar a Lorin"] = {
212938,
},
["Invocar a Sylessa"] = {
212939,
},
["Invocar a Cyrille"] = {
212941,
},
["Reabsorción"] = {
212942,
382820,
382998,
},
["Blandón de Armonía acuática"] = {
212945,
212946,
},
["Beam - Test - Crash"] = {
212947,
},
["Marca de asesinato"] = {
212952,
},
["Ofrenda de rejuvenecimiento"] = {
212953,
212954,
},
["Invocar al trío asesino"] = {
212955,
},
["Retrasar interacción"] = {
212958,
},
["Invocar trío de sanadores"] = {
212959,
},
["Invocar trío de daño"] = {
212960,
},
["Meryl Very Sick Conversation"] = {
212961,
},
["Corrupción acuática"] = {
212963,
},
["Estandarte del rejuvenecimiento"] = {
212964,
},
["Lanzamiento inverso de silla de montar 1 1 (OBJETIVO ACTUAL)"] = {
212965,
},
["Podredumbre vil"] = {
212967,
212973,
456057,
},
["Red del esclavista"] = {
212968,
},
["Trampa señuelo"] = {
212970,
213002,
213004,
},
["Lamento de Lanathel"] = {
212974,
212975,
},
["Embestir raíz"] = {
212977,
},
["Traslaciones"] = {
212979,
212982,
212983,
},
["Derribo de embestida"] = {
212980,
327099,
},
["Escondido en la cesta"] = {
212984,
213204,
},
["Terminar invisibilidad"] = {
212985,
213206,
},
["Pluma resplandeciente"] = {
212986,
212992,
212993,
213064,
221913,
221993,
221994,
222004,
},
["Invocar canasta"] = {
212990,
},
["Recuperar los Colmillos de Ashamane"] = {
212994,
214714,
},
["Marcar canasta"] = {
212995,
},
["Conversation - Lanigosa Arrives at Chasm"] = {
212996,
},
["Detonación de trampa"] = {
213005,
213060,
},
["Eyectar a todos los pasajeros y desaparecer"] = {
213007,
},
["Sabiduría reticente de Eldragosa"] = {
213008,
},
["Conversation - Jotun Defeated"] = {
213009,
},
["Hojas de guerra chamuscadas"] = {
213010,
213011,
},
["Llamado siniestro"] = {
213012,
},
["Atadura de Varo'then"] = {
213014,
213019,
},
["Visual de Escudo de semilla"] = {
213016,
},
["Impulsado por el dolor"] = {
213017,
},
["Conversation - Lanigosa Begins Fight"] = {
213018,
},
["Kill Credit: Jotun derrotado"] = {
213020,
},
["Conversation - Lanigosa After Fight"] = {
213021,
},
["Visual de red"] = {
213023,
},
["Detén el bombardeo: misil defensivo de resguardo demoníaco 02"] = {
213024,
},
["Reemplazo de animación de araña"] = {
213027,
},
["Pasiva secreta"] = {
213028,
},
["Secreto"] = {
213030,
},
["Cajón de ropa: Ciudadanos de Dalaran"] = {
213031,
213035,
},
["Cajón de ropa: Núcleo de Magma"] = {
213032,
213037,
},
["Cajón de ropa: Casa de la ópera de Karazhan"] = {
213033,
213036,
},
["El Lobo Feroz"] = {
213034,
},
["Rappel"] = {
213041,
},
["Knockback / Knock Up"] = {
213042,
},
["Propulsores de poder"] = {
213043,
},
["¡Descubierto!"] = {
213044,
236733,
241829,
264786,
264798,
271247,
273372,
335900,
335970,
441129,
1258376,
},
["Limpieza con vapor"] = {
213045,
248782,
},
["Ráfaga de vapor"] = {
213046,
248781,
298943,
442487,
442488,
},
["Patada potente"] = {
213047,
},
["Cuerda bungee"] = {
213048,
},
["Puños de obsidiana"] = {
213051,
},
["Sombras amenazantes"] = {
213052,
213056,
246940,
246941,
248523,
},
["Carga rúnica de Fiora"] = {
213053,
},
["Detonación de trampa señuelo"] = {
213054,
},
["Aplazándose"] = {
213055,
},
["Cancelar cuerda bungee"] = {
213065,
},
["Portal: Reposo del Archimago Vargoth"] = {
213075,
},
["Portal: Reposo del Archimago Vargoth (Teletransporte)"] = {
213076,
},
["Efecto de portal: Reposo del Archimago Vargoth"] = {
213077,
},
["Vehículo lanzarrocas"] = {
213078,
252129,
387305,
387736,
440398,
1237850,
},
["Disfraz 01"] = {
213080,
},
["Asignador de disfraces"] = {
213081,
213091,
225472,
},
["Test Flamestrike (Sarah)"] = {
213084,
},
["Disfraz 09"] = {
213089,
},
["¡Carne!"] = {
213090,
},
["Anular resurrección"] = {
213094,
316769,
317433,
},
["Disfraz 02"] = {
213095,
},
["Disfraz 03"] = {
213096,
},
["Disfraz 04"] = {
213097,
},
["Disfraz 05"] = {
213098,
},
["Disfraz 06"] = {
213099,
},
["Disfraz 07"] = {
213100,
},
["Disfraz 08"] = {
213101,
},
["Disfraz 10"] = {
213102,
},
["Disfraz 11"] = {
213103,
},
["Disfraz 12"] = {
213104,
},
["Disfraz 13"] = {
213105,
},
["Disfraz 14"] = {
213106,
},
["Disfraz 15"] = {
213107,
},
["Disfraz 16"] = {
213108,
},
["Toque prohibido del Maestro oculto"] = {
213112,
213114,
},
["Viuda Colmillo de sangre"] = {
213115,
},
["Palmada en la cara"] = {
213116,
227679,
337569,
360726,
389942,
389943,
},
["Aura de cañón de Odio Espiral"] = {
213117,
},
["Teletransporte al Reposo del Archimago Vargoth"] = {
213119,
},
["Teletransportarse fuera del Reposo del Archimago Vargoth"] = {
213120,
},
["Invocar Ojo"] = {
213122,
},
["Mirada glacial"] = {
213126,
},
["Balas negras"] = {
213127,
419843,
419845,
},
["Bastón de Fillmaff"] = {
213128,
},
["Conversación del bungee"] = {
213129,
},
["Apetito saludable"] = {
213133,
},
["Infernal llamarada vil"] = {
213134,
},
["Trozo de carne hedionda"] = {
213135,
},
["Estudiante estelar"] = {
213136,
227678,
},
["Cubierto de carne"] = {
213138,
},
["Aura de prueba de domesticación 1"] = {
213139,
},
["Aura de prueba de domesticación 2"] = {
213140,
},
["Aura de prueba de domesticación 3"] = {
213141,
},
["Aura de prueba de domesticación 4"] = {
213142,
},
["Aplástalos"] = {
213144,
},
["Montura huargo de Dominios de Tormenta"] = {
213147,
},
["Mar maldito, cuerda del acechador de la niebla"] = {
213154,
},
["Marca de Mar maldito"] = {
213156,
},
["Observasangre depredador"] = {
213158,
},
["Igualitario"] = {
213160,
},
["Rápido como un río que fluye"] = {
213161,
213177,
1263345,
1263346,
},
["Cazador plumanívea"] = {
213163,
},
["Picotemible brillante"] = {
213164,
},
["Garfafilada veridiana"] = {
213165,
},
["Liberar núcleo"] = {
213169,
},
["Barra de comandos"] = {
213170,
260534,
344857,
},
["Conversación: aceptación de misión Comunión Arcana"] = {
213171,
},
["Vínculo empático"] = {
213172,
},
["Montar sobre vehículo (Obliga al dueño a montar, sin restricciones)"] = {
213174,
},
["Teletransporte: Santuario de Malorne"] = {
213176,
},
["Brebaje de aliento de dragón"] = {
213183,
227681,
383994,
387621,
},
["Savia de pesadilla"] = {
213187,
},
["Maldición de los hechizados"] = {
213188,
},
["Aura de prueba de domesticación 5"] = {
213199,
},
["Libertad del rebaño"] = {
213200,
},
["Escupir relámpago"] = {
213201,
213202,
},
["Invocar cesta de espía personal"] = {
213203,
},
["Flagelo de pesadilla"] = {
213207,
},
["Devorador vinculacero"] = {
213209,
},
["Invocar a Piñones"] = {
213211,
},
["Invocar Iadreth"] = {
213215,
},
["Mirada de Sentencia"] = {
213221,
213222,
213223,
314647,
314650,
314656,
317595,
},
["Nova de pesadilla"] = {
213224,
},
["Marca del lirio crepuscular "] = {
213225,
},
["Recluta de Sociedad Empírea"] = {
213226,
},
["Disfraz de Nato Nocturno"] = {
213228,
},
["Invocar a Horux"] = {
213230,
},
["Invocar a Zorux"] = {
213231,
},
["Huevos podridos"] = {
213232,
},
["Invitado indeseado"] = {
213233,
213235,
},
["Escudo reliquia"] = {
213234,
},
["Zona de la verdad"] = {
213236,
213237,
},
["Ver la reliquia"] = {
213246,
},
["Ishpip with Master Conversation"] = {
213247,
},
["Transmutar: mena a tela"] = {
213248,
213259,
251310,
},
["Transmutar: tela a pieles"] = {
213249,
213260,
251314,
},
["Transmutar: pieles a menas"] = {
213250,
213261,
},
["Transmutar: menas a hierbas"] = {
213251,
213262,
},
["Transmutar: tela a hierbas"] = {
213252,
213263,
},
["Transmutar: pieles a hierbas"] = {
213253,
213264,
},
["Transmutar: peces a gemas"] = {
213254,
213266,
251822,
},
["Transmutar: carne a pantalones"] = {
213255,
213267,
},
["Transmutar: carne a mascotas"] = {
213256,
213268,
251808,
},
["Transmutar: sangre de Sargeras"] = {
213257,
213271,
},
["Piedra de la falla inestable"] = {
213258,
},
["Iadreth Ping - Intro"] = {
213265,
},
["Iadreth Ping - Wave 1 Complete"] = {
213269,
},
["Iadreth Ping - Wave 2 Complete"] = {
213270,
},
["Marca de Iadreth - Bromea sobre sí mismo"] = {
213272,
},
["Derechos de sangre"] = {
213273,
},
["Detonar: Marca abrasadora"] = {
213275,
213276,
},
["Asignador de pistas"] = {
213280,
213285,
225474,
},
["Irradiando vileza"] = {
213282,
213284,
213287,
213292,
},
["¡Peleando por la gloria!"] = {
213289,
},
["Crear chispa"] = {
213293,
219297,
},
["Commander Area Trigger"] = {
213295,
},
["Cancel Commander Ping Aura"] = {
213296,
},
["Cocinar carne"] = {
213297,
262246,
},
["Indignación justificada"] = {
213304,
},
["Ojos sospechosos"] = {
213305,
},
["Filete suculento"] = {
213308,
},
["Teletransporte: Senda de los sueños"] = {
213309,
},
["Vuelo a la Caída de Ashamane"] = {
213310,
},
["Iadreth Ping - Escort Complete"] = {
213311,
},
["Rugido de la Madre del cubil"] = {
213312,
},
["Marcar cuervoso"] = {
213315,
},
["Vuela a la Caída de Ashamane"] = {
213317,
213321,
213322,
},
["Hipogrifo de la Arboleda de los Sueños"] = {
213318,
213319,
213330,
213332,
},
["Supervivencia fallida"] = {
213323,
},
["Detonar: orbe arcano"] = {
213328,
213390,
},
["Vuela a la Arboleda de los Sueños"] = {
213335,
213336,
},
["Cama para mascotas"] = {
213337,
},
["Gran Vetecuerno del norte"] = {
213339,
},
["Nacimiento de horror corrupto"] = {
213345,
},
["Marca de reacción demoníaca de Suramar - Ciudadano"] = {
213348,
},
["Infernal bengala del Núcleo"] = {
213349,
},
["Infernal trocescarcha"] = {
213350,
},
["Ritual de cuervoso"] = {
213351,
},
["Memory Actor Visual"] = {
213352,
},
["Embate remuevesuelos"] = {
213354,
213355,
213356,
},
["Justicia absoluta de Akainu"] = {
213359,
},
["Experto de supervivencia"] = {
213362,
},
["El temporizador mítico de ensueño"] = {
213364,
},
["Cambiar baile"] = {
213365,
},
["Visual de acaparador"] = {
213366,
},
["Deja de bailar"] = {
213367,
},
["Conversación de druida feral"] = {
213368,
},
["Sanación de grulla"] = {
213370,
213373,
},
["Cancelar baile"] = {
213371,
},
["Retirar memoria"] = {
213372,
},
["Memory Interact Aura Wave 1"] = {
213374,
},
["Ven aquí"] = {
213375,
},
["Brebaje vivificador"] = {
213376,
},
["Disparo atronador"] = {
213379,
},
["Ritual fallido"] = {
213383,
235036,
311898,
},
["Conjurar brebaje de murky"] = {
213387,
213388,
},
["Dispersar trampas"] = {
213396,
213401,
213402,
213406,
213412,
404533,
},
["Alma errante"] = {
213404,
259485,
259616,
269834,
269840,
273825,
280204,
326404,
340516,
},
["Brebaje de murky"] = {
213408,
},
["Demoníaco"] = {
213410,
321453,
426115,
},
["Pobre alma desafortunada"] = {
213413,
},
["Intoxicación"] = {
213416,
217846,
},
["Resultados de Naralex"] = {
213419,
},
["Azote de tentáculo"] = {
213420,
},
["Esencia de alma"] = {
213422,
},
["Reacción de campamento Nesingwary"] = {
213425,
},
["Explosión extensa"] = {
213426,
360076,
360161,
360165,
360172,
360206,
360209,
367747,
},
["Daño artificial"] = {
213428,
219655,
226829,
},
["Eliminar objetos"] = {
213429,
322153,
323770,
},
["Águila trituradora"] = {
213431,
},
["[DND] Invocar"] = {
213432,
},
["Gusano guerrero 2 (Cuerno del Cielo)"] = {
213433,
},
["Especial del vagabundo"] = {
213435,
213436,
213437,
213438,
},
["Gusano guerrero 1 (Crin de Río)"] = {
213439,
},
["Gusano guerrero 3 (Piedraoscura)"] = {
213440,
},
["Alma maldita"] = {
213441,
},
["Tótem de los Crin de Río"] = {
213442,
213444,
},
["Salto abajo de Zotstik"] = {
213446,
},
["Temporizador de desaparición de diablillo"] = {
213452,
},
["Mejora de forja vil"] = {
213453,
},
["Aura de memoria"] = {
213454,
1225806,
1225807,
},
["Marcar a Thalyssra (Escenas de un recuerdo)"] = {
213455,
},
["Engendrar"] = {
213457,
245325,
255685,
259018,
259020,
261373,
261374,
263911,
264597,
265272,
265296,
265338,
265769,
266020,
266315,
266971,
267047,
267584,
267790,
268641,
268737,
271966,
278885,
279780,
279784,
284396,
289567,
291603,
292146,
303204,
320055,
320107,
320296,
320303,
320470,
320479,
320760,
320765,
323991,
324753,
324847,
325000,
325048,
325306,
325307,
326924,
326950,
326961,
327019,
327042,
327799,
327837,
327838,
327840,
327843,
327846,
327853,
327854,
327855,
327858,
327869,
327874,
327906,
327916,
328066,
328083,
328088,
328102,
328113,
328114,
328116,
328138,
328144,
328147,
328151,
328153,
328156,
328159,
328240,
328244,
328245,
328252,
328340,
328794,
329024,
329039,
330876,
331111,
331281,
331298,
331308,
331556,
331560,
331564,
331602,
331996,
332297,
332465,
333039,
333048,
333052,
333055,
333566,
333569,
333572,
333591,
333594,
333596,
334105,
334841,
336032,
336072,
336173,
336174,
336175,
337226,
338326,
339337,
339611,
340614,
342642,
351592,
352375,
352395,
352931,
355280,
355289,
355791,
357325,
358279,
388571,
406252,
406253,
406269,
420196,
430140,
432105,
432484,
434614,
434731,
434858,
434867,
435002,
447109,
450171,
458024,
1219465,
1225048,
1225049,
1225052,
1225053,
1231121,
1234346,
1237370,
1237821,
1237982,
1238820,
1238823,
1253944,
1257108,
1282597,
1282926,
1283765,
1283768,
1302034,
1302070,
1302806,
1302866,
1303329,
1303508,
1303510,
1303514,
1303515,
1303516,
1303517,
1303518,
1303522,
1303525,
1304622,
1304686,
1304692,
1304730,
1304732,
1306003,
1307027,
1308124,
1308382,
1308612,
1310144,
1311166,
1311567,
1311652,
1311708,
1311784,
1311960,
1312231,
1312246,
1312352,
1312473,
1312480,
1312739,
1312744,
1312751,
1312847,
1315086,
1315735,
1316325,
1317672,
1317691,
1317698,
1317700,
1317706,
1317710,
1318223,
1318224,
1318828,
1318925,
1319338,
1319471,
1319494,
1319495,
1319496,
1319574,
1319599,
1319696,
1319698,
1319699,
1319795,
1319798,
1319799,
1319800,
1319801,
1319802,
1319808,
1320893,
1320985,
1320986,
1320987,
1321109,
1321110,
1321111,
1321533,
1321534,
1321536,
1321537,
1321538,
1321539,
1323712,
1323713,
1323714,
1323715,
1323716,
1323717,
1323718,
1323719,
1323720,
1323721,
1323722,
1323723,
1323724,
1323725,
1323905,
1323906,
},
["Interacción de memoria de aura de Oleada 2"] = {
213459,
},
["Interacción de memoria de aura de Oleada 3"] = {
213461,
},
["Quitar mascarada"] = {
213462,
226740,
232769,
},
["Bombardeo del Cuerno del Cielo"] = {
213467,
213474,
241897,
},
["Interacción de memoria de aura de Oleada 4"] = {
213468,
},
["Defensa de Chen"] = {
213471,
},
["Magia de mono"] = {
213472,
},
["Tirar glándula de telaraña"] = {
213481,
},
["Crear diamante"] = {
213482,
},
["Parche de red"] = {
213483,
213484,
},
["Crear ganzúas"] = {
213485,
},
["Visión demoníaca"] = {
213486,
},
["Destruir demonio"] = {
213488,
},
["Muerte de portacuervo"] = {
213489,
},
["Brestacho"] = {
213494,
213495,
214372,
214373,
},
["Bomba equipada con prisa"] = {
213500,
},
["Niebla Arcana"] = {
213504,
},
["Subir al bote"] = {
213507,
258957,
262440,
287703,
287749,
287750,
},
["Fuente profanada"] = {
213515,
},
["Resurgimiento (debug)"] = {
213517,
},
["Nova de lava"] = {
213518,
},
["Piedra de batalla inmaculada"] = {
213521,
},
["Tripulación maldita"] = {
213522,
213523,
213530,
249930,
249931,
249951,
},
["Adalid sanado"] = {
213524,
},
["Destrozar a los tripulantes"] = {
213532,
213533,
},
["Apagón"] = {
213535,
219694,
240183,
286481,
287706,
288774,
319678,
319679,
1213891,
1213896,
1213898,
1214041,
},
["Aura de draco muerto"] = {
213536,
},
["Punzón sangriento"] = {
213537,
},
["Tiroságiles"] = {
213538,
},
["Recupera la llave de Mornath"] = {
213558,
},
["Giro tóxico"] = {
213559,
1316351,
1316352,
1316353,
1316354,
1316811,
1318637,
},
["Drake Dead Aura Effect (2)"] = {
213561,
},
["Kill Credit: \"Estate Jewelery: Haute Claw-ture\""] = {
213562,
},
["Crédito por matar: Final de múrloc"] = {
213563,
},
["Animar: Orbe Arcano"] = {
213564,
},
["Animar: Marca abrasadora"] = {
213567,
},
["Escapada de lobo de mar"] = {
213580,
213581,
213584,
213588,
213590,
},
["Estallido aullante"] = {
213582,
238590,
336584,
},
["Tromba de corrupción"] = {
213585,
213586,
213587,
213591,
213592,
},
["Invocar Pilar de la creación"] = {
213589,
},
["Máscara"] = {
213601,
1231362,
},
["Kill Credit: Arrexis Note Found"] = {
213603,
},
["Resguardo Sagrado"] = {
213610,
},
["Convocación de las Sombras"] = {
213612,
213637,
213639,
213641,
213643,
213647,
213649,
},
["Resucitar jinete"] = {
213614,
213633,
213679,
213930,
215173,
215174,
215175,
215181,
217690,
217691,
217692,
220560,
220561,
220562,
224211,
224227,
},
["Detonar retoño"] = {
213615,
213619,
},
["El santuario en peligro"] = {
213616,
213675,
228497,
},
["Despawn Door"] = {
213618,
},
["Corte cruel"] = {
213620,
336515,
},
["Tumbas de hielo"] = {
213621,
213622,
},
["Furia crepuscular"] = {
213627,
301973,
301977,
302006,
302009,
1270250,
},
["Purificar enfermedad"] = {
213634,
440006,
},
["Reclutamiento de buey"] = {
213636,
213727,
213729,
218102,
218103,
218113,
218114,
218115,
},
["Limpiar toxinas"] = {
213644,
426184,
440013,
},
["Hoja de llamas"] = {
213653,
},
["Purificación espiritual"] = {
213654,
},
["Barrera de energía Arcana"] = {
213655,
},
["Ojo del terror"] = {
213656,
220242,
446261,
},
["Rugido de terror"] = {
213657,
},
["Fabricar: brebaje avezado"] = {
213658,
289922,
},
["Última marca del conejito"] = {
213659,
},
["Tercera marca del conejito"] = {
213660,
},
["Segunda marca del conejito"] = {
213661,
},
["Primera marca del conejito"] = {
213662,
},
["Telarañas sofocantes"] = {
213663,
373027,
373048,
373085,
395306,
},
["Brebaje avezado"] = {
213664,
224551,
354540,
},
["Bruma acechadora"] = {
213665,
},
["Mostrarse"] = {
213668,
213683,
214677,
},
["Pelota de telaraña"] = {
213669,
227228,
},
["Teletransporte: Bóveda de Alodi"] = {
213681,
},
["Ceguera solar"] = {
213682,
},
["Crías hospitalarias"] = {
213687,
241494,
},
["Llamada vivificante"] = {
213689,
233141,
},
["Conversación de introducción de Molino"] = {
213695,
},
["Relámpagos cosméticos Arcanos"] = {
213696,
},
["Aura de tiempo de espera 4 de Oleada"] = {
213700,
},
["Crear refrigerio conjurado"] = {
213704,
225722,
},
["Finalizar Comunión Arcana"] = {
213705,
},
["Crédito por matar: Ly'leth Lunastre"] = {
213706,
},
["Borrar todos los recuerdos"] = {
213707,
},
["Golpe cauto"] = {
213712,
},
["Aguas de la vida"] = {
213713,
213714,
213722,
},
["Equipar espada de gomaespuma verde"] = {
213715,
},
["Cuarta marca del conejito"] = {
213717,
},
["Quinta marca del conejito"] = {
213718,
},
["Sexta marca del conejito"] = {
213719,
},
["Séptima marca del conejito"] = {
213720,
},
["Aura de beber sangre de Destino y fortuna"] = {
213721,
},
["Consumir almas"] = {
213723,
213732,
},
["Aproximación a la Meseta"] = {
213725,
},
["Canción de las profundidades"] = {
213728,
264241,
},
["Escoria suelta"] = {
213730,
213731,
213733,
213734,
},
["Veneno de arañuelo"] = {
213741,
213758,
},
["Escama de hierro"] = {
213742,
},
["Crédito por matar de Vino de maná"] = {
213751,
},
["Recluta tigre"] = {
213752,
213755,
213756,
218093,
218094,
218095,
218149,
218150,
218151,
},
["Update Player Phase/Auras After 1 Sec"] = {
213759,
},
["Deflagrar"] = {
213763,
213765,
213768,
450142,
450145,
450148,
},
["Amalgama espeluznante"] = {
213766,
},
["Recluta de la Grulla"] = {
213767,
213774,
213775,
},
["Engendrar Horror espeluznante"] = {
213773,
213776,
},
["Choque ardiente"] = {
213780,
},
["Conjurar elemental"] = {
213783,
231053,
231670,
},
["Comida abundante"] = {
213787,
273803,
445120,
1226167,
},
["Crear gigante azul"] = {
213792,
},
["Agua burbujeante"] = {
213794,
240480,
},
["Ráfaga de Escarcha de Kalecgos"] = {
213798,
},
["Crear gigante verde azulado"] = {
213799,
},
["Crear gigante verde"] = {
213800,
},
["Crear gigante gris"] = {
213802,
},
["Elementos inestables"] = {
213806,
},
["Explosión de magia"] = {
213808,
213809,
},
["Invocar gigante azul"] = {
213810,
},
["Invocar gigante verde"] = {
213812,
},
["Invocar gigante verde azulado"] = {
213813,
},
["Invocar gigante gris"] = {
213814,
},
["Ráfaga de Escarcha periódica de Kalecgos"] = {
213817,
},
["Arma pequeña"] = {
213819,
384391,
384404,
},
["Anillo cargado extraño"] = {
213821,
},
["Chirrido enorme"] = {
213822,
241876,
},
["Mandíbulas devoradoras"] = {
213823,
},
["Ataque desgarrador"] = {
213824,
},
["Crear duendes de llamas"] = {
213825,
213832,
213841,
},
["Agua salpicada"] = {
213828,
},
["Llevar bolsa"] = {
213834,
},
["Maldición de seda"] = {
213836,
},
["Círculo ritual débil"] = {
213837,
237784,
},
["Gracia del Fuego fatuo"] = {
213838,
226314,
},
["Llamas radiantes"] = {
213839,
213840,
},
["Sostener arma pequeña"] = {
213845,
},
["Zurra"] = {
213846,
455301,
},
["Disparar arma pequeña"] = {
213848,
},
["Protector de fuego fatuo"] = {
213849,
},
["Masticado triturador"] = {
213851,
213856,
},
["Replicar: Orbe Arcano"] = {
213852,
},
["Animar: Marca de Escarcha"] = {
213853,
},
["Explosión de energía"] = {
213855,
213863,
226937,
229496,
293062,
360644,
376772,
385959,
448219,
1224809,
1232843,
1242273,
},
["Lava vil"] = {
213865,
235263,
243091,
251701,
251702,
},
["Encantamiento ígneo"] = {
213867,
},
["Salva de cristal"] = {
213868,
},
["Encantamiento mágico"] = {
213869,
},
["Encantamiento vil"] = {
213870,
},
["Crédito por matar: Enfoque recibido"] = {
213880,
},
["Fase cosmética final de Kyrtos"] = {
213881,
},
["Invocar Abominación Arcana"] = {
213885,
},
["Aumentar salida"] = {
213889,
},
["Probar Bola de fuego"] = {
213892,
},
["Descarga cristalina"] = {
213895,
},
["Expulsión de poder"] = {
213900,
},
["Te doy la bienvenida a la Caída de Ashamane"] = {
213906,
},
["Determinación obstinada"] = {
213907,
213908,
214374,
214376,
216424,
},
["Esencia de los caídos"] = {
213911,
},
["Invocar ánima/alma en pena"] = {
213912,
},
["Arnés de can del núcleo vil"] = {
213916,
},
["Recuerdos aplican sombreador de interacción"] = {
213917,
},
["Ofrenda de sangre"] = {
213918,
},
["Aura de Escarcha de Resucitar jinete"] = {
213919,
213920,
},
["El santuario en peligro - Abandonar"] = {
213922,
},
["Alma inmortal: escena del cliente de Illidan - Altruis"] = {
213923,
},
["Aura de reacción de demonio de Colmillos del Devorador"] = {
213925,
},
["Resucitar jinete - Aura"] = {
213932,
215201,
217693,
220847,
},
["Flagelo de arpón"] = {
213933,
},
["Invocar a Rose Aguasabia"] = {
213937,
214307,
},
["Viaja con Colmillo de Ébano"] = {
213939,
213940,
213968,
214609,
},
["Introducción de cabeza que habla (Lo que espera en Puestaluna)"] = {
213941,
},
["Aura de bloqueo de invocación de Rose Aguasabia"] = {
213943,
226404,
},
["Viaja a Falanaar"] = {
213944,
213945,
},
["Red de llamas"] = {
213946,
},
["Invocar a Corine"] = {
213948,
},
["Activador general 20"] = {
213949,
},
["Rastreador de Corine"] = {
213950,
},
["Activador general 21"] = {
213952,
},
["Quitar rastreador de Corine"] = {
213953,
},
["Sostener bandeja"] = {
213954,
},
["Q:42430 Iniciar"] = {
213957,
},
["Llamar montura"] = {
213960,
270237,
270239,
1220959,
},
["Worg comiendo"] = {
213961,
},
["Golpe desesperado"] = {
213962,
265754,
271768,
},
["Peste marchitante"] = {
213963,
341949,
},
["Conversación de Invocar a Molino"] = {
213964,
},
["Invocar a Molino Tormenta de maná"] = {
213966,
},
["Molino Tormenta de Maná está cerca"] = {
213967,
},
["Don del Mártir"] = {
213969,
},
["Bombas de ramo"] = {
213974,
},
["Ráfaga cautivadora"] = {
213975,
},
["Asesino fantasma"] = {
213986,
216883,
},
["Infundir esencia"] = {
213987,
213991,
213992,
213993,
213994,
},
["Oleada desgarbada"] = {
213988,
},
["Interruptor arruinado"] = {
213989,
213996,
},
["Perforación con fragmento"] = {
213990,
},
["Puñetazo a la puerta"] = {
213997,
},
["Cuervo en picada"] = {
214001,
214002,
},
["Jugando con fuego"] = {
214004,
214005,
214006,
214007,
},
["Desbloquear portal"] = {
214008,
214009,
214010,
214011,
214012,
214013,
},
["Noche espeluznante"] = {
214023,
214024,
},
["Rastro de olor"] = {
214025,
214026,
},
["Obsesionado"] = {
214029,
215966,
},
["Magia débil"] = {
214030,
},
["Déjalo ir v2"] = {
214031,
},
["Cargado con energía arcana"] = {
214034,
214035,
},
["Comando demoníaco"] = {
214038,
},
["Maná volátil"] = {
214039,
214040,
214041,
214042,
214044,
474512,
1215904,
1223001,
1223002,
},
["Abismo chisporroteante"] = {
214058,
214061,
214072,
214173,
},
["Kill Credit: Desafío Daio ganado"] = {
214059,
},
["Llevando pescado"] = {
214064,
},
["Nacimiento de pesadilla"] = {
214065,
},
["Bomba no-más-peste"] = {
214066,
214067,
214073,
214078,
},
["Conjurar espada de hechizo"] = {
214068,
214069,
214070,
214071,
214087,
},
["Temporizador de media hora de susurros de carga de Aluneth"] = {
214074,
},
["Aura de barrera de energía Arcana"] = {
214075,
},
["Susurros de carga de Aluneth"] = {
214077,
},
["Mensaje codificado"] = {
214079,
218892,
},
["Kill Credit: Seal A"] = {
214084,
},
["Kill Credit: Seal B"] = {
214085,
},
["Kill Credit: Seal C"] = {
214086,
},
["Llenar ventisca rect."] = {
214088,
},
["Escena: introducción de Puestaluna"] = {
214097,
},
["Summon Aluneth Charge Bunny"] = {
214098,
},
["Volar a Faronaar"] = {
214099,
},
["Visual de pistola lanzaganchos"] = {
214101,
},
["Marca de la Fuente de la Noche"] = {
214104,
},
["Gesta de calentamiento de la adquisición del Mago Escarcha"] = {
214106,
},
["Abandonar misión - Mago Escarcha"] = {
214107,
214108,
},
["Cubierta de facultad"] = {
214111,
},
["Millhouse Artifact Vault Conversation"] = {
214113,
},
["Llamarada de grog"] = {
214116,
},
["Lanzar grog"] = {
214117,
294902,
294903,
},
["Empapado de grog"] = {
214118,
},
["Invocar draco joven"] = {
214119,
},
["Trasladar campo"] = {
214122,
214123,
},
["El pacto de sangre del falsario"] = {
214131,
214134,
},
["Millhouse Artifact Vault Conversation 2"] = {
214132,
},
["Cargando un barril"] = {
214133,
},
["PH - Beacons Get Full Mastery Lightbringer Benefit"] = {
214135,
},
["Antitoxina abismal"] = {
214140,
214142,
},
["Incendio"] = {
214141,
220280,
282041,
369921,
369924,
424836,
424838,
443594,
1227580,
1227581,
},
["Bomba del vórtice"] = {
214145,
214178,
224158,
224161,
224162,
},
["Manada de musken"] = {
214146,
},
["Mejora 2.0 [Guerrero] - Ira total"] = {
214148,
},
["Empujar misión: Resistencia de Puestaluna"] = {
214172,
214174,
},
["Musken delantero"] = {
214176,
},
["Ataques demoniacos"] = {
214177,
214179,
214180,
},
["Ráfaga de porquería"] = {
214181,
223865,
},
["Escena: Cierre de Puestaluna ANTIGUO"] = {
214188,
},
["Desenlace de retención de Puestaluna finalizado"] = {
214189,
},
["Luz de antorcha"] = {
214190,
1214180,
},
["Dummy Test Spell"] = {
214192,
},
["Aura del Guardián de transición del Caminante del valle"] = {
214193,
},
["Corona de las Sombras"] = {
214197,
214199,
214201,
},
["Imperio de la ley"] = {
214202,
1249271,
1327766,
1327776,
1327779,
},
["Corrupción volátil"] = {
214204,
214216,
214220,
214227,
214230,
214231,
312595,
},
["Trinidad"] = {
214205,
290793,
},
["Aro inmóvil de aguasabia de Ethel"] = {
214207,
},
["Inicializar - mítico"] = {
214209,
},
["Iniciar - LFR"] = {
214210,
},
["Aro móvil de aguasabia de Ethel"] = {
214211,
225676,
},
["Invocar atormentador 01 (esbirro diablillo)"] = {
214214,
},
["Invocar atormentador 02 (esbirro diablillo)"] = {
214215,
},
["Invocar atormentador 03 (esbirro diablillo)"] = {
214217,
},
["Invocar atormentador 04 (esbirro diablillo)"] = {
214218,
},
["Invocar atormentador (Jefe sátiro)"] = {
214219,
},
["Protección de la Fuente de la Noche"] = {
214221,
},
["Maldición final de Kazaak"] = {
214225,
214292,
387483,
},
["Espada de arco"] = {
214226,
224511,
262907,
262926,
},
["VO Trigger"] = {
214234,
},
["Ilusión de balde"] = {
214242,
},
["Alma inmortal: escena del cliente de Illidan - Kayn"] = {
214243,
},
["Resguardo ritual gigante"] = {
214246,
},
["Resguardo de disminución vil activado"] = {
214247,
},
["Conversación de invocación de Alha'ara"] = {
214250,
},
["Cosmético de Lanzamiento Sagrado"] = {
214252,
},
["Alha'ara activa espíritus"] = {
214258,
},
["Tempestades tormentosas"] = {
214260,
214265,
214273,
214452,
},
["Gastar alma"] = {
214261,
},
["Sacudida de Tormenta"] = {
214262,
},
["Ejecución demoníaca"] = {
214270,
},
["Seducción demoníaca"] = {
214271,
},
["Anzuelo moozy"] = {
214272,
},
["Escena de Senegos"] = {
214276,
},
["Conjurando"] = {
214277,
214283,
221628,
355066,
355080,
355082,
},
["Pequeño charco de aceite"] = {
214280,
214281,
},
["Líder de los Illidari: Saludo Illidari"] = {
214282,
},
["Bucle de pie de Ethel Aguasabia"] = {
214285,
},
["Supresión abisal"] = {
214286,
218287,
225243,
},
["Conversación: bengala de señalización"] = {
214287,
},
["Equipar arma rescatada"] = {
214290,
},
["Alha'ara levanta a Barbamar"] = {
214291,
},
["La abuela está aquí"] = {
214293,
},
["Ataduras demoniacas"] = {
214298,
},
["Cortadura chisporroteante"] = {
214301,
224510,
},
["Sombra en erupción"] = {
214302,
214312,
214313,
214315,
214477,
},
["Millhouse Random Conversation Trigger"] = {
214306,
},
["Cancelar invocación de Ethel"] = {
214309,
},
["Conversation - TH - Entrance"] = {
214314,
},
["Kill Credit: Emmarel Velasombra"] = {
214317,
},
["Conversation - TH - Withered Stage 2"] = {
214318,
},
["Recompensa de victoria del Mar inquieto (Santuario 02)"] = {
214319,
},
["Conversation - TH - One Switch Stage 2"] = {
214321,
},
["Montando un alce"] = {
214322,
},
["Pasar a través del tiempo"] = {
214324,
},
["Barril detonante"] = {
214326,
325153,
388867,
},
["Emboscada vil"] = {
214328,
214339,
214346,
214348,
215215,
215219,
215253,
},
["Ping Snaggle"] = {
214329,
},
["Scepter of Tides AFK Aura"] = {
214330,
},
["Cazador - Chat de mascota mecánica"] = {
214331,
},
["Lanzamiento de Portal demoníaco"] = {
214332,
},
["Moose Round-Up Area Trigger Entered"] = {
214333,
214347,
231608,
231609,
},
["Cuidado de las mareas"] = {
214334,
},
["Amplificado"] = {
214337,
1269360,
},
["Cazador - Llegada de Treble"] = {
214343,
},
["Marcar guardianes"] = {
214344,
307843,
312028,
312075,
1248598,
1249172,
1258567,
1265597,
},
["Invocación del Sello de los Grandes de Wilfred"] = {
214345,
337020,
},
["Esencia de la Pesadilla"] = {
214349,
214350,
},
["Marcar jefe"] = {
214352,
},
["Seguidor: Rangvald Draconato"] = {
214353,
},
["Seguidor: Finna Bjornsdottir"] = {
214354,
},
["Lanzar boleadoras"] = {
214357,
214473,
214542,
214544,
220419,
220420,
},
["Gancho demoníaco"] = {
214358,
},
["Anillo de escarcha vil"] = {
214359,
214364,
},
["Bolas Launcher Test"] = {
214360,
},
["Visual de semilla contenedora de Orathis"] = {
214362,
},
["Warm Up Assassination Rogue Acquisition Scenario"] = {
214363,
228927,
},
["Cuerpo cristalino"] = {
214366,
},
["Espadas del asesino"] = {
214368,
},
["Grimorio de artes arcanas"] = {
214370,
},
["Muévete como ningún otro: portal vil"] = {
214378,
},
["Inspeccionando cajón"] = {
214379,
1253043,
},
["Seguidor: Svergan Capa umbría"] = {
214381,
},
["Seguidor: Hymdall"] = {
214382,
},
["Seguidor: Enano férreo"] = {
214383,
},
["Seguidor: Rey Ymiron"] = {
214384,
},
["Seguidor: Thorim"] = {
214385,
},
["Seguidor: Hodir"] = {
214386,
},
["Teletransportarse fuera de los eredar"] = {
214390,
},
["Pasar desapercibido"] = {
214391,
345716,
1236796,
1236797,
1236798,
},
["Mirada letárgica"] = {
214392,
214401,
},
["Aura de guardián Caminante del valle"] = {
214393,
},
["Descarga de maná"] = {
214394,
},
["Barbamar resucitado"] = {
214395,
},
["Conversation - TH - Ruin Entrance"] = {
214398,
},
["Teletransportarse fuera de Vargoth"] = {
214400,
},
["Stellagosa Guardian + Scene Aura"] = {
214402,
},
["Fuerza de Magtheridon"] = {
214403,
214404,
},
["Conversation - TH - Jump End"] = {
214405,
},
["Invocar Guardián Caminante del valle"] = {
214406,
},
["Mantener invocación: Guardián Caminante del valle"] = {
214407,
},
["Salto relampagueante"] = {
214408,
214409,
},
["Barril lleno"] = {
214428,
},
["Conversation - Arrived at Meryl"] = {
214432,
},
["Aura del Puño de Ra-Den AFK"] = {
214438,
},
["Guardián de las tormentas"] = {
214440,
},
["Invocación de portal demoniaco"] = {
214442,
},
["Conversation - TH - Door Instructions Stage 2"] = {
214446,
},
["Cuernos trituradores"] = {
214448,
214453,
},
["Llamas asfixiantes"] = {
214449,
214459,
},
["Pesadillas enredadoras"] = {
214454,
214460,
214462,
214463,
214505,
},
["Balido rompecorazones"] = {
214461,
},
["Conversation - Alodi Talk - Dogs - JMC"] = {
214465,
},
["Conversation - Alodi Talk - Upper Area - JMC"] = {
214466,
},
["Conversation - Alodi Talk - Cliff - JMC"] = {
214467,
},
["Caminar por la Ruta Destruida por el Huracán"] = {
214468,
},
["Marcar Tempestades iracundas"] = {
214470,
},
["Pisotón tremendo"] = {
214472,
},
["Conversation - TH - Enter Arachnid Section Stage 5"] = {
214474,
},
["Boleadoras llameantes"] = {
214476,
214479,
220467,
220468,
},
["Cristal ley radiante"] = {
214482,
},
["Cuerda de Maiev, Sacerdotisa de la Luna"] = {
214484,
},
["Energize (Longer, DNT)"] = {
214487,
},
["Pesadilla devoradora"] = {
214488,
214490,
},
["Anomalía entorpecedora"] = {
214489,
214491,
},
["Almas de pesadilla"] = {
214497,
},
["Conversation - Boss Defeated"] = {
214498,
},
["Fuego infernal y azufre"] = {
214500,
214503,
214539,
},
["Kill Credit: Protección oculta"] = {
214504,
},
["Estrellas resonantes"] = {
214508,
214519,
226104,
},
["Marcar Ebacuerno"] = {
214509,
},
["Invisibilidad demoníaca"] = {
214510,
},
["Quitar barrera"] = {
214512,
220011,
334801,
1235643,
1235644,
},
["Luna carmesí"] = {
214513,
214515,
214518,
214520,
214521,
214523,
},
["Cólera del cielo"] = {
214514,
},
["Nieblas de sabiduría"] = {
214516,
},
["Atuendo de Finley"] = {
214517,
},
["Lanza de pesadillas"] = {
214529,
},
["Muévete como ningún otro: Cajón explota"] = {
214531,
},
["Confrontación en el Templo Oscuro: Gesta Teletransporte al Templo Oscuro - Versión Altruis"] = {
214536,
},
["Invocar lanzador de boleadoras"] = {
214537,
214538,
219123,
},
["Pesadilla desmoronada"] = {
214540,
214543,
},
["Pisotón pesado"] = {
214541,
356099,
395936,
412283,
412614,
1285498,
},
["Conversation - Alodi Talk - Flying To Scenario - JMC"] = {
214546,
},
["Levantamiento"] = {
214552,
257608,
257612,
257615,
257617,
259717,
259718,
259720,
268070,
270438,
272511,
272756,
273615,
274213,
280568,
319273,
375943,
376343,
376484,
376487,
396286,
396288,
408092,
410295,
410296,
410297,
410298,
431620,
1219253,
1219254,
1219255,
1219257,
1306008,
1306011,
1306015,
1306052,
1306329,
},
["Abandonar misión de boleadoras"] = {
214554,
},
["Invocar al Barón"] = {
214555,
},
["El Barón está cerca"] = {
214556,
},
["Corine Escort Combat Ping"] = {
214558,
},
["Cancelar invocar aura"] = {
214562,
},
["Cazador - Llegada de Carga"] = {
214563,
},
["Mod Scale 90-110%"] = {
214567,
},
["Desaparecer a Corine"] = {
214568,
},
["Grilletes de entrenamiento de la familia Zodyck"] = {
214569,
},
["Skjoldr, Santuario de Ivagont"] = {
214576,
},
["Serpenteadoras"] = {
214579,
214581,
214641,
240711,
},
["Molestar a runacuerno"] = {
214580,
214590,
},
["Captura de Verstok"] = {
214585,
},
["Cancelar/Completar escena - Captura de Verstok"] = {
214586,
},
["Esencia de los sueños: Vallefresno"] = {
214587,
214588,
},
["Armadura gélida"] = {
214589,
289400,
},
["Abrasacarne"] = {
214906,
},
["Canalización arcana - Gesta de crédito"] = {
214592,
},
["Nivel de ritual 1"] = {
214595,
},
["Carga territorial"] = {
214596,
214597,
},
["Lanzar barril de pescado"] = {
214598,
},
["Esencia de los sueños: Bosque del Ocaso"] = {
214599,
214601,
},
["Nivel de ritual 2"] = {
214600,
},
["Nivel de ritual 3"] = {
214602,
},
["Horqueta"] = {
214603,
},
["Esencia de los sueños: Feralas"] = {
214604,
214605,
},
["Potenciación del vacío"] = {
214606,
251328,
410654,
411718,
},
["Barra de hechizo de ritual gigante"] = {
214607,
},
["Caja celeste pre-Costa Quebrada"] = {
214608,
226036,
},
["Esencia de los sueños: Tierras del Interior"] = {
214610,
214612,
},
["¡Como locos!"] = {
214613,
275370,
455062,
},
["Trampa de energía Arcana"] = {
214615,
},
["Rastreador dormido"] = {
214617,
},
["Descomposición degenerativa"] = {
214618,
},
["Runa de trampa de energía Arcana"] = {
214619,
},
["Xalan, la presa del temido"] = {
214620,
},
["Entereza del señor de la guerra"] = {
214622,
214624,
},
["Explosión de Llama de las Sombras"] = {
214627,
214628,
},
["Rayos destructores"] = {
214629,
},
["Aura de trampa de energía Arcana"] = {
214630,
},
["Inspiración de Dejahna"] = {
214633,
214637,
281456,
},
["Descarga de Ébano"] = {
214634,
214851,
228599,
257537,
257538,
},
["Bug de calcomanías"] = {
214635,
},
["Asiento lanzador de boleadoras"] = {
214639,
},
["Desaparecer a Iadreth"] = {
214640,
},
["Invocar un portal al Templo Oscuro"] = {
214642,
},
["Escamas de acero"] = {
214643,
},
["Desmayarse"] = {
214644,
214646,
214647,
},
["Agotamiento del señor de la guerra"] = {
214648,
},
["Guardián Barón"] = {
214650,
},
["Hielo nueve"] = {
214664,
},
["Bendecir"] = {
214667,
},
["Vigilando"] = {
214669,
1227570,
1227625,
},
["Tambor pequeño"] = {
214674,
},
["Llamado de esbirro rojo de transformación de maniaco 02"] = {
214678,
},
["Llamado de esbirro rojo de transformación de maniaco 03"] = {
214679,
},
["Llamado de esbirro rojo de transformación de maníaco 04"] = {
214680,
},
["Llamado de esbirro rojo de transformación de maníaco 05"] = {
214681,
},
["Cubierta de humo"] = {
214682,
},
["Guardián Khadgar"] = {
214684,
},
["Invocar a los guardianes"] = {
214687,
},
["Venda bendecida"] = {
214689,
},
["Placas quebradizas"] = {
214691,
},
["Placa resonadora"] = {
214693,
214698,
214700,
214704,
},
["Abrazo de Phyrix"] = {
214694,
214705,
234689,
234693,
},
["Portal de emboscada vil"] = {
214695,
},
["Llaves arcanas"] = {
214696,
},
["Explosión de llegada de Portal vil"] = {
214699,
},
["Explosión de Portal vil"] = {
214701,
},
["Soltar llaves."] = {
214702,
},
["Salvador de explosión de pesadilla"] = {
214706,
},
["Semilla antigua"] = {
214708,
1257875,
},
["Canal cosmético de Candros"] = {
214709,
},
["Cólera de la tormenta"] = {
214713,
217365,
},
["Agarre vil y Teletransportación"] = {
214719,
214730,
214751,
},
["Los Colmillos de Ashamane - Abandonar"] = {
214722,
214724,
214727,
},
["Entrar a Ventormenta"] = {
214723,
},
["Destruir artefacto: Colmillos de Ashamane"] = {
214725,
},
["Lanzamiento de moneda"] = {
214726,
255523,
255639,
255640,
280148,
287037,
405491,
},
["Abordar barco"] = {
214728,
268925,
271618,
},
["Conversation - Fel Ambush"] = {
214729,
},
["Visión de alas de ébano"] = {
214733,
},
["Colmillos trituradores"] = {
214736,
},
["Magos encontrados"] = {
214741,
},
["Marcador infinito de Mar Maldito."] = {
214742,
},
["Almas atormentadas"] = {
214744,
216695,
},
["Estrella ascendente"] = {
214747,
214748,
214749,
214757,
388849,
},
["Escena de revelación de jefe: Mago de Escarcha"] = {
214758,
},
["Invocar tambor"] = {
214759,
},
["Colócate en fase de tambor"] = {
214760,
},
["Cancelar/Completar escena - Revelación de jefe mago de Escarcha"] = {
214762,
},
["Crear una pila de tomos"] = {
214763,
},
["Crear vajilla fina"] = {
214764,
},
["Crear Toga de Thalyssra"] = {
214765,
},
["Pergaminos recolectados"] = {
214767,
},
["Fase: completar criterios de \"Un secreto antiguo\""] = {
214768,
},
["Eliminación de Guardián de molino"] = {
214770,
},
["Invocación de tambor a lista negra"] = {
214772,
},
["Conversation - Lose the Staff"] = {
214773,
},
["Hakkar aparece"] = {
214774,
},
["Frío del ébano"] = {
214775,
},
["Hace frío afuera"] = {
214776,
},
["Fragmento dentado"] = {
214777,
},
["Teletransporte: fuera del reino de Eredar"] = {
214778,
},
["Conversation - Get Out of Eredar Realm"] = {
214780,
},
["Empollar huevo de araña"] = {
214781,
266139,
},
["Cancelar aura temp"] = {
214783,
},
["Aceptar conversación"] = {
214784,
219986,
},
["Conversación de vestidos"] = {
214785,
},
["Conversación de tomos"] = {
214786,
},
["Engendrar crías"] = {
214787,
214792,
470366,
470368,
470374,
},
["Conversación de pergaminos"] = {
214788,
},
["Alimentador de salmuera de las profundidades"] = {
214791,
},
["Corte de alfanje"] = {
214794,
269996,
274957,
277300,
},
["Gujas de guerra del caos"] = {
214795,
},
["Espadas sangrientas"] = {
214797,
214801,
},
["Aullido de Ingvar"] = {
214802,
},
["Muro de Svala"] = {
214803,
},
["Baliza de Fal'adora activada"] = {
214805,
},
["Réquiem de Inquinoda"] = {
214807,
},
["Brillaponi XL"] = {
214813,
214814,
},
["Desaparecer puerta"] = {
214818,
},
["Kneeling Use Channel"] = {
214819,
},
["Conversación completa"] = {
214822,
217774,
218316,
218318,
227830,
227836,
},
["Cambio órfico"] = {
214824,
},
["Reptar"] = {
214825,
214827,
},
["Flechas de viento"] = {
214826,
},
["Jeremy's Test Area Trigger"] = {
214833,
},
["Drenar futuro"] = {
214834,
},
["CConfrontation at the Black Temple: Step 01 Completed Conversation - Part 1"] = {
214835,
},
["Barril llameante"] = {
214852,
},
["Descripción de muñeco y pasivo general"] = {
214859,
214863,
214866,
214867,
},
["Lazo ardiente"] = {
214873,
},
["Bestias de la Pesadilla"] = {
214876,
},
["Niebla absorbente"] = {
214877,
214878,
225797,
},
["Transferencia de personalidad"] = {
214880,
215065,
},
["Desactivar ensamblaje"] = {
214881,
},
["Personalidad doble"] = {
214882,
215066,
},
["Aliados de la naturaleza corruptos"] = {
214884,
},
["Confrontación en el Templo Oscuro: Rayo de puerta de Malevolencia"] = {
214885,
},
["Confrontación en el Templo Oscuro: Rayo ocular [Masculino]"] = {
214886,
},
["Confrontación en el Templo Oscuro: Akama captura a los Illidari"] = {
214888,
},
["Atrapamiento de relámpago"] = {
214889,
},
["Portal de invocación al Martillo Vil"] = {
214890,
},
["Confrontación en el Templo Oscuro: Teletransporte al Martillo Vil"] = {
214891,
},
["Charla de Thal'kiel - Acechador nefasto"] = {
214902,
228747,
},
["Las fauces voraces"] = {
214903,
},
["Muerdalmas"] = {
214904,
},
["Charla de Thal'kiel - BLOQUEADOR Acechador nefasto"] = {
214908,
228746,
},
["Furia de Goldrinn"] = {
214910,
},
["Colmillos de los Primeros"] = {
214911,
},
["Vínculo de Ursoc"] = {
214912,
},
["Brote de G'Hanir"] = {
214913,
},
["Flechas vuelavento"] = {
214915,
},
["Voz de los dioses salvajes"] = {
214916,
},
["Hoja de hechizo potenciada"] = {
214918,
},
["Natohechizos"] = {
214919,
},
["Firmeza del errante"] = {
214920,
},
["Golpes de natoviento"] = {
214922,
},
["Toque plateado"] = {
214923,
},
["Luz implacable"] = {
214924,
},
["Llama prohibida"] = {
214925,
},
["Precisión de asesino"] = {
214928,
},
["Acero maldito"] = {
214929,
},
["Hoja de la Legión"] = {
214930,
},
["Poder del Guardatormentas"] = {
214931,
},
["Golpes destrozatierras"] = {
214932,
},
["Flujo de las mareas"] = {
214933,
382039,
},
["Poder persistente de Thal'kiel"] = {
214935,
},
["Acero irrompible"] = {
214937,
},
["Baluarte irrompible"] = {
214939,
},
["Agarre infernal"] = {
214940,
},
["Charla de Thal'kiel - Invocación de Acechador nefasto"] = {
214941,
228745,
},
["Revelación de Melris"] = {
214942,
},
["Charla de Thal'kiel - Esclavizar demonio"] = {
214944,
},
["Charla de Thal'kiel - BLOQUEADOR Esclavizar demonio"] = {
214945,
},
["Charla de Thal'kiel - Invocación de Esclavizar demonio"] = {
214946,
},
["Charla de Thal'kiel - Ojo de Kilrogg"] = {
214947,
},
["Charla de Thal'kiel - BLOQUEADOR Ojo de Kilrogg"] = {
214948,
},
["Charla de Thal'kiel - Invocación de Ojo de Kilrogg"] = {
214949,
},
["Charla de Thal'kiel - BLOQUEADOR Portal demoníaco"] = {
214950,
},
["Charla de Thal'kiel - Portal demoníaco"] = {
214951,
},
["Charla de Thal'kiel - Invocación de Portal demoníaco"] = {
214952,
},
["Rito de desvinculación"] = {
214953,
},
["Ira de Svergan"] = {
214954,
},
["Rastreador de combate"] = {
214955,
},
["Guardias hostiles"] = {
214959,
},
["Kill Credit: Ebyssian Flashback"] = {
214960,
},
["Recubierto en hielo"] = {
214962,
},
["Reducción de daño invisible"] = {
214963,
},
["Espada sangrienta"] = {
214967,
},
["Empuñar espada"] = {
214969,
},
["Burbuja gaseosa"] = {
214971,
},
["Canal de sombras de CM"] = {
214973,
},
["Death Knight beam"] = {
214978,
},
["Seguidor: Archimago Kalec"] = {
214986,
},
["Cancelar disfraz"] = {
214987,
392120,
},
["Consumir a los vivos"] = {
214993,
214999,
215000,
215018,
},
["Búho celador"] = {
214994,
},
["Campeón: Akama"] = {
215001,
},
["Charla de Thal'kiel - BLOQUEADOR Ritual de invocación"] = {
215002,
},
["Charla de Thal'kiel - Invocar Ritual de invocación"] = {
215003,
},
["Charla de Thal'kiel - Ritual de invocación"] = {
215004,
},
["Tiempo de pausa"] = {
215005,
},
["Conversation - Vrykul Missing"] = {
215006,
},
["Atrapar can manáfago"] = {
215007,
215010,
},
["Seguidora: archimaga Modera"] = {
215009,
},
["Misiones de Mago de Escarcha completadas"] = {
215019,
215095,
215520,
},
["Aceptar misión: La carga del Caminante del valle"] = {
215021,
},
["Tallar"] = {
215025,
},
["Cosméticos de aparición de Ilusión demoníaca"] = {
215026,
},
["Congelación cosmética de ensamblaje desactivada"] = {
215039,
},
["Ansia persistente"] = {
215041,
215059,
215063,
},
["Restos mágicos"] = {
215043,
},
["Lanzamiento de muñeco de carne"] = {
215044,
},
["Circuitos resistentes"] = {
215045,
},
["Arcane Cast Omni"] = {
215046,
},
["Estado de aura de energía 01"] = {
215048,
},
["Arañazo desgarrante"] = {
215056,
},
["Los muros cayeron"] = {
215057,
},
["Sostener piedra"] = {
215060,
},
["Garras de hierro"] = {
215061,
},
["Invocar trozo de carne"] = {
215067,
},
["Orden de Tak'theritrix"] = {
215068,
215069,
215074,
},
["Entrada - Rastro de olor"] = {
215071,
},
["Segunda mitad - Rastro de olor"] = {
215080,
},
["Dummy Charge"] = {
215082,
},
["Salto desviado"] = {
215084,
},
["Conversación: Tragonublo"] = {
215085,
215086,
215118,
215619,
215621,
215622,
215623,
215624,
217577,
217578,
217579,
217580,
217585,
217586,
217591,
217596,
217598,
217599,
217601,
217602,
217604,
217605,
217609,
217610,
},
["Carry Doe"] = {
215087,
},
["Comer anca carnosa"] = {
215088,
},
["Conductor del destino"] = {
215090,
215157,
},
["Experimento"] = {
215093,
},
["Vértebra de Naj'entus"] = {
215096,
227201,
227203,
},
["Teletransportarse fuera de la Bóveda de Alodi"] = {
215097,
},
["Lanzamiento de jabalina"] = {
215106,
317875,
317876,
319411,
319924,
324309,
351082,
351185,
},
["Misión completada: La carga del Caminante del valle"] = {
215108,
},
["Las Matarreyes"] = {
215112,
215113,
215114,
215115,
},
["Campeón: Sombra de Akama"] = {
215116,
},
["Campeón: Madre Matrona Malevolencia"] = {
215117,
},
["Pringue coagulado"] = {
215120,
215126,
455914,
455915,
},
["Sound Super Regen"] = {
215121,
},
["Sound Super Block"] = {
215122,
},
["Sound Super Crit"] = {
215123,
},
["Sound Super Parry"] = {
215124,
},
["Viento vil"] = {
215125,
215142,
},
["Regurgitación fétida"] = {
215127,
224437,
},
["Campeón: Altruis el Sufridor"] = {
215129,
},
["Campeón: Kayn Furia del Sol"] = {
215133,
},
["Entregar aceite de cangrejo"] = {
215134,
},
["[DNT]Holding Pearl"] = {
215135,
},
["Entregar arena fina"] = {
215136,
},
["Campeón: Asha Cantocorvino"] = {
215138,
},
["Canalización prolongada"] = {
215141,
},
["Viajar a Nuevo Dalaran"] = {
215144,
},
["Cosmetic - Kneel and Read"] = {
215145,
},
["Estabilizando"] = {
215146,
215147,
1217320,
1219667,
},
["Campeona: Kor'vas Espinosangriento"] = {
215148,
},
["Cascada de ojos de Raddon"] = {
215149,
},
["Beber sentado"] = {
215150,
},
["Llegar al núcleo con semillas"] = {
215153,
},
["Cebo de gusano ley"] = {
215154,
},
["Arrojar múrloc"] = {
215156,
215161,
295723,
388563,
388572,
},
["Hipogrifo olvidado"] = {
215159,
},
["Seguidor: Elemental Arcano"] = {
215164,
},
["Golpeado por un trozo"] = {
215166,
},
["Charco de sangre inmundo con trozos de carne"] = {
215167,
},
["Seguidor: Ravandwyr"] = {
215168,
},
["Seguidor: Esara Verrix"] = {
215171,
},
["Vigor del Dios del trueno"] = {
215176,
},
["Calcomanía de prueba de Jeremy"] = {
215180,
},
["Llamas del pozo"] = {
215183,
},
["Arrojar lanza"] = {
215185,
215187,
238675,
238694,
241452,
241453,
243554,
244811,
259603,
259608,
259609,
261124,
262632,
267230,
268378,
268794,
268795,
270665,
270666,
270971,
273337,
273897,
285335,
286841,
286845,
286846,
286847,
316779,
318021,
320143,
321570,
346103,
369865,
370976,
370979,
370982,
381280,
385462,
392224,
392737,
392739,
427384,
1214531,
1214532,
1255964,
1280665,
1317426,
},
["¡Gurglrgmrgl!"] = {
215186,
223412,
},
["Destripar pescado - Visual"] = {
215190,
},
["Gema extraña"] = {
215193,
227164,
},
["Red en fase"] = {
215196,
215197,
215198,
},
["Pergamino de runaescarcha"] = {
215199,
215208,
},
["Reuniendo agua Arcana"] = {
215207,
},
["Sáname"] = {
215211,
255806,
369407,
},
["Durabilidad demoníaca"] = {
215223,
},
["Cajón de armamento Azur"] = {
215229,
},
["Furia de pesadilla"] = {
215233,
215234,
},
["Ataque de vuelco"] = {
215236,
},
["Volcar"] = {
215237,
215283,
231200,
},
["Deber de limpieza"] = {
215238,
},
["Pergamino de runagoste"] = {
215239,
215240,
},
["Kill Credit: Kyriel el herrero"] = {
215242,
},
["Hablar con PNJ"] = {
215243,
},
["Pergamino de runa Ley"] = {
215244,
215246,
215249,
},
["Barredor automatizado"] = {
215245,
215252,
},
["Sudario de los Naglfar"] = {
215247,
215248,
},
["Seducción de la Madre Shahraz"] = {
215250,
236523,
},
["Escala de modificación -40%"] = {
215251,
},
["Anulación de Visión espectral"] = {
215254,
},
["Confrontation at the Black Temple: Step 01 Completed Conversation - Part 2"] = {
215255,
},
["Trayendo la Luz..."] = {
215258,
},
["Confrontación en el Templo Oscuro: Campo de teletransporte"] = {
215261,
},
["Ecos frágiles"] = {
215266,
225281,
225292,
225294,
225297,
225298,
225366,
429020,
},
["Eco frágil"] = {
215267,
215270,
},
["Zona Migajas ya obtenida"] = {
215269,
},
["Incineración de diablillo"] = {
215273,
},
["Mira"] = {
215274,
},
["Lágrima de caos"] = {
215276,
219117,
},
["Pista concedida"] = {
215281,
},
["Tormenta iracunda"] = {
215293,
215296,
215314,
371331,
371332,
376323,
377322,
378449,
383106,
385569,
388094,
392797,
395962,
405290,
1240856,
1240857,
},
["Lanzamiento de IA - Escrito prohibido"] = {
215295,
},
["Revancha de jaula"] = {
215299,
215321,
},
["Orbe de visión"] = {
215301,
},
["Cancelar aura de Escrito prohibido"] = {
215304,
},
["Boost 2.0 - Creatre - Pyroblast Caster - Spawn Actions"] = {
215305,
},
["Latigazo de dolor"] = {
215306,
},
["AI Cast - Felblaze Oil"] = {
215308,
},
["Aplicando"] = {
215309,
298668,
319666,
319697,
319698,
319699,
445523,
1255295,
1261058,
1266227,
},
["Aceite de llamarada vil"] = {
215310,
},
["Crecimiento abundante"] = {
215312,
223518,
223603,
280551,
},
["Sentidos fortalecidos"] = {
215313,
},
["Carga de aire"] = {
215315,
},
["Aura de prueba de cristal 1"] = {
215316,
},
["Aura de prueba de cristal 2"] = {
215325,
},
["Aura de prueba de cristal 3"] = {
215326,
},
["Aura de prueba de cristal 4"] = {
215327,
},
["Aura de prueba de cristal 5"] = {
215328,
},
["Cajón inadvertido"] = {
215329,
},
["Cavar"] = {
215331,
274327,
274523,
370349,
370383,
370385,
370386,
370387,
400143,
415469,
441635,
465469,
471001,
},
["Coordinar"] = {
215333,
},
["Toque abisal"] = {
215334,
254066,
},
["Lanza de aspecto perverso"] = {
215337,
215342,
215346,
},
["Lanzamiento de IA - Lanza vrykul"] = {
215339,
},
["Confrontación en el Templo Oscuro: Haz ocular [Femenino]"] = {
215343,
},
["Confrontación en el Templo Oscuro: Campo de captura"] = {
215344,
},
["Invocar hipogrifo olvidado"] = {
215345,
},
["Golpes rápidos de relámpago"] = {
215348,
215349,
},
["Lanzamiento de IA - Plato de sobras"] = {
215356,
},
["Disipar barrera"] = {
215359,
230934,
426061,
426063,
426064,
426066,
428943,
429491,
1288959,
},
["Invocar huesos"] = {
215363,
},
["Garra carpiana"] = {
215364,
},
["Barriga llena"] = {
215365,
377087,
437114,
},
["El poder de Taurson"] = {
215366,
215367,
},
["Mejoras demoníacas: Conversación de historia de Loramus"] = {
215368,
},
["Desgracia marchita"] = {
215369,
},
["Puñetazo definitivo"] = {
215373,
},
["Achivement Credit"] = {
215376,
233346,
253603,
316724,
335976,
335978,
336172,
358178,
391315,
391363,
415430,
418804,
455604,
1216776,
1271933,
},
["Las fauces deben comer"] = {
215377,
},
["Armas de los elementos"] = {
215381,
},
["Marcar cautivo"] = {
215384,
312519,
343966,
},
["Summan Than"] = {
215389,
},
["Summan Estynna"] = {
215392,
},
["Fragmento de alma menor"] = {
215393,
},
["Paliza pétrea"] = {
215394,
},
["Embate impactante"] = {
215395,
357862,
},
["Rastreador maestro"] = {
215403,
},
["Bramido de los espíritus"] = {
215410,
215415,
215427,
215432,
215445,
215446,
215447,
215487,
226530,
},
["Confrontación en el Templo Oscuro: Gesta Teletransporte al Templo Oscuro - Versión Kayn"] = {
215411,
},
["Comienza a encantar"] = {
215417,
},
["Confrontación en el Templo Oscuro: Invocar sombra de Akama"] = {
215422,
},
["Mejora 2.0 [Sacerdote|Disciplina] - Combate avanzado B - Vigía"] = {
215423,
},
["Mejora 2.0 [Sacerdote|Disciplina] - Combate avanzado A - Vigía"] = {
215424,
},
["Invocar a Garona"] = {
215426,
},
["Ciclogénesis"] = {
215431,
215434,
},
["Vigilia del centinela"] = {
215435,
215448,
},
["Convección"] = {
215440,
215441,
372083,
372085,
372086,
416715,
},
["Aliento de cristal"] = {
215450,
309420,
},
["Seguidor: Yvelyn"] = {
215453,
},
["Invocar copa de vino de maná"] = {
215462,
},
["Suramar - Ly'leth City Intro Scene - JSB"] = {
215465,
},
["Sombra en colapso"] = {
215467,
215476,
},
["Introducción de llegada a Suramar"] = {
215470,
},
["Establecer Quest Credit para Ébano Glacial"] = {
215477,
},
["Invocar a Verene"] = {
215481,
},
["Lanzamiento de IA - Brasero de la Sociedad Empírea"] = {
215483,
},
["Pozo del espíritu"] = {
215484,
},
["Barco de la Legión"] = {
215486,
225710,
226225,
},
["Golpe encornado"] = {
215488,
},
["Conjunto: armadura de placas de Gladiador brutal"] = {
215490,
},
["Rostro fantasmal"] = {
215491,
},
["Ruptura violenta"] = {
215503,
},
["A la espera"] = {
215504,
},
["Invocar arañita deslizante"] = {
215505,
215507,
215508,
},
["Plumas dentadas"] = {
215506,
},
["Lanzamiento de IA - Rosquilla del Reposo de Vargoth"] = {
215522,
},
["Lanzamiento de IA - Bola de cristal del Reposo de Vargoth"] = {
215524,
},
["Lanzamiento de IA - Pergamino del Reposo de Vargoth"] = {
215526,
},
["Lanzamiento de IA - Diario del Reposo de Vargoth"] = {
215529,
},
["Quitar a Phin"] = {
215531,
},
["Invocar a Phin"] = {
215532,
},
["Armamentos del desafiante de Draenor"] = {
215536,
},
["Trauma"] = {
215537,
215538,
},
["Set Quest Credit for non Frost Mages"] = {
215539,
},
["Aura: Destitución de Kalec"] = {
215540,
},
["Marca de Phin - Pila correcta"] = {
215541,
},
["Marca de Phin - Capullo incorrecto"] = {
215542,
},
["Marca de Phin - Capullo correcto"] = {
215543,
},
["Marca de Phin - Makrura asesinado"] = {
215544,
},
["Alatumba obra maestra"] = {
215545,
},
["Protege a Lyana: aura de participación"] = {
215548,
},
["Crédito por matar: Protege a Lyana"] = {
215549,
},
["Atracción espantosa"] = {
215552,
},
["Finalizar evento"] = {
215554,
},
["Rata semental"] = {
215558,
},
["Búho pigmeo"] = {
215560,
},
["Cajón de armamento Azur encantado"] = {
215561,
},
["Marcar a Arthas"] = {
215563,
},
["En compañía de pájaros"] = {
215564,
},
["Caja celeste abisal falsa"] = {
215565,
233573,
},
["Ira interna"] = {
215573,
},
["Enviar evento: Saludar 1"] = {
215575,
},
["Enviar evento: Saludar 2"] = {
215578,
},
["Enviar evento: Saludar 3"] = {
215580,
},
["Cosmético de Huevo pulsante"] = {
215581,
},
["Garfas de barrido"] = {
215582,
222037,
222996,
222997,
269256,
},
["Malace en la tierra de los vrykul: Alianza - Taxi a Dalaran sin aprender - -> Valdisdall"] = {
215595,
},
["Activador de área de Quin'el"] = {
215983,
},
["Malace en la tierra de los vrykul: Horda - Taxi a Dalaran sin aprender - -> Valdisdall"] = {
215597,
},
["Encantamiento sagrado"] = {
215598,
215601,
},
["Ilusión: ninguna"] = {
215600,
},
["Visual de murciélago fantasmal"] = {
215605,
},
["Legion Expansion Started Tracking Quest"] = {
215608,
},
["Brasero fantasmal"] = {
215620,
},
["Hervor de huesos"] = {
215633,
215708,
220288,
},
["Visual de empalado"] = {
215635,
},
["Kill Credit: cerrar portal de la Legión"] = {
215642,
},
["Invocar guardia (combate)"] = {
215651,
},
["Escudo de virtud"] = {
215652,
217824,
},
["Venganza de Justicar"] = {
215661,
408394,
},
["Invocar hechizo de muñeco elemental inestable"] = {
215665,
},
["Precargar Introducción de Suramar de fase personal"] = {
215671,
},
["Crear cargamento - Tropa - Brujo - Diablillo - Manada de diablillos salvajes"] = {
215673,
},
["Armar tropa - Diablillo - Manada de diablillos salvajes"] = {
215674,
},
["Abandonar misión: Rastro de ecos"] = {
215675,
},
["Secreción de murky"] = {
215678,
215683,
215717,
},
["Marca de Phin - Abrir capullo"] = {
215682,
},
["Conversation - God-King Scene"] = {
215685,
},
["Entrar al Bastión Violeta"] = {
215687,
},
["Invocar elemental inestable"] = {
215691,
},
["Tajo del mar"] = {
215697,
},
["Kill Credit: archimago Khadgar"] = {
215704,
},
["Almas aullantes"] = {
215710,
215712,
329978,
342207,
},
["Erupción de lava cosmética"] = {
215716,
},
["Crear cargamento - Tropa - Brujo - Demonios guardias de cólera viles"] = {
215718,
},
["Armar tropa - Demonios guardia de cólera viles"] = {
215719,
},
["Tajo de tripa"] = {
215721,
},
["Conversación de Elinna caminando"] = {
215722,
},
["Tributo huargen de Uther"] = {
215726,
},
["Tributo pandaren de Uther"] = {
215728,
},
["Arrodillarse e inclinarse"] = {
215731,
},
["Escena: Cierre de Puestaluna"] = {
215733,
},
["Tributo goblin de Grom"] = {
215734,
},
["Tributo pandaren de Grom"] = {
215735,
},
["Ojos viles"] = {
215737,
231985,
233560,
233677,
236261,
},
["Crear amplificador Arcano"] = {
215740,
},
["Gemido angustiado"] = {
215742,
},
["Revelar demonio"] = {
215743,
},
["Espada afilada"] = {
215744,
},
["Engendro de Serpentrix"] = {
215745,
215750,
358859,
},
["Grito desconcertador"] = {
215746,
},
["Succionando"] = {
215749,
219647,
239477,
363374,
409907,
409908,
416111,
455471,
1244330,
1244510,
1245248,
},
["Organizador de partículas"] = {
215751,
},
["Disparo inhibidor"] = {
215755,
215756,
},
["Petey"] = {
215757,
},
["Implosión vil"] = {
215762,
},
["Subhechizo de Implosión vil 02"] = {
215764,
},
["Flamascama"] = {
215766,
215767,
},
["Resplandor de luz"] = {
215768,
355851,
356084,
},
["Una pareja extraña: aura separadora de engendro de Lochaber"] = {
215770,
},
["Aura: Vargoth rescatado"] = {
215772,
},
["Teletransporte al Salón de la orden de los cazadores de demonios"] = {
215782,
},
["Teletransporte al Salón de la orden de los caballeros de la Muerte"] = {
215783,
},
["Teletransporte al Salón de la orden de los druidas"] = {
215784,
},
["Teletransporte al Salón de la orden de los cazadores"] = {
215786,
},
["Teletransporte al Salón de la orden de los magos"] = {
215787,
},
["Teletransporte al Salón de la orden de los monjes"] = {
215788,
},
["Teletransporte al Salón de la orden de los paladines"] = {
215789,
},
["Teletransporte al Salón de la orden de los sacerdotes"] = {
215790,
},
["Teletransporte al Salón de la orden de los pícaros"] = {
215791,
},
["Teletransporte al Corazón de Azeroth"] = {
215792,
},
["Teletransporte al Salón de la orden de los brujos"] = {
215793,
},
["Teletransporte al Salón de la orden de los guerreros"] = {
215794,
},
["Boca grande"] = {
215796,
},
["Abrazo de oso"] = {
215799,
},
["Diablillo"] = {
215809,
215812,
215814,
},
["Demonio Guardia vil"] = {
215822,
215824,
215826,
},
["Demonio Guardia de cólera vil"] = {
215827,
215828,
215829,
},
["Acólito de Cosecha negra"] = {
215832,
215833,
215834,
},
["Establecer Crédito de misión para Fin de la saga."] = {
215838,
},
["Invocar familiares viles"] = {
215842,
},
["Zone Support - All Zones / Building Activation Manager"] = {
215843,
},
["Familiar vil"] = {
215844,
215847,
},
["Esporas dispersas"] = {
215845,
},
["Bolsa de seis almas"] = {
215850,
215853,
215858,
215865,
215866,
215867,
215868,
215869,
218837,
},
["Cancelar Montar Vethir"] = {
215851,
},
["Buscador de la verdad"] = {
215854,
215903,
215907,
215951,
227259,
},
["Sombras acechantes"] = {
215861,
215873,
215883,
436950,
436996,
},
["Evento: Jugador a Vargoth"] = {
215862,
},
["Aura: Vargoth marca al jugador"] = {
215863,
},
["Olas crecientes"] = {
215874,
218554,
242458,
268027,
440293,
1283141,
1283142,
1283144,
1283343,
1283349,
1283350,
},
["Mejora 2.0 [Mago|Escarcha] - Defiéndete de Lanza de hielo con Dedos de Escarcha"] = {
215878,
},
["Mejora 2.0 [Mago|Escarcha] - Lanza de hielo con Dedos de Escarcha"] = {
215880,
},
["Mejora 2.0 [Mago|Escarcha] - Defiéndete de Dedos de Escarcha"] = {
215881,
},
["Erupción vil cosmética"] = {
215882,
},
["Matrona de los diablillos - Armar diablillo aleatorio"] = {
215892,
},
["Fingir muerte permanente (quemado v2)"] = {
215899,
},
["Energía volátil"] = {
215902,
215908,
215913,
215917,
230236,
230241,
230242,
451303,
1255489,
},
["Explosión de Orbe vil"] = {
215905,
},
["Piedra de salud de Almaíra"] = {
215909,
},
["Varita de Khadgar v2"] = {
215910,
},
["Longevidad temible"] = {
215911,
},
["Eco revelador"] = {
215912,
},
["Conversation - Vethir Flavor"] = {
215914,
},
["Botas de eficiencia"] = {
215915,
},
["Traje de pirata de emergencia"] = {
215916,
},
["Activador de área de veraguardia"] = {
215919,
},
["Nova guardián"] = {
215921,
},
["Visita a Orik Corazón Veraz"] = {
215922,
215924,
},
["Visita a Travard"] = {
215926,
215927,
},
["Arácnido de ruptura"] = {
215929,
},
["Visitar a Efrina"] = {
215930,
215932,
},
["Visitar a Tahu"] = {
215933,
215934,
},
["Libro de insultos levemente mordido"] = {
215935,
},
["Extracción de alma"] = {
215936,
215938,
215940,
304164,
},
["Chispa de varita"] = {
215937,
},
["Cosmetic - Holy Glow"] = {
215939,
},
["Conducto de almas"] = {
215941,
215942,
362298,
362428,
362436,
362437,
},
["Pústula enferma"] = {
215943,
215945,
215946,
215950,
},
["Aura de guardián de Chispa de varita"] = {
215947,
},
["Invocar: Chispa de varita 1"] = {
215948,
},
["Invocar: Chispa de varita 2"] = {
215953,
},
["Invocar: Chispa de varita 3"] = {
215954,
},
["El camino de Valarjar"] = {
215956,
215964,
215965,
216010,
216011,
216012,
216013,
216014,
216015,
},
["Curiosidad de Xavier"] = {
215957,
},
["Haz doble"] = {
215961,
},
["Mejora 2.0 [Mago|Escarcha] - Devolución de Nova de Escarcha"] = {
215968,
},
["Ráfaga de sangre violenta"] = {
215971,
215975,
},
["Pesadilla carroñera"] = {
215973,
215988,
465266,
466079,
},
["Activador de área de Selia"] = {
215981,
},
["Espíritu del redentor"] = {
215982,
217941,
},
["Activador de área de Coura"] = {
215984,
},
["Sin apariciones de Brasales"] = {
215991,
},
["Picadura de maná"] = {
215993,
235984,
235992,
},
["Transformar a marchitos"] = {
215994,
},
["Estimulación"] = {
215996,
221296,
},
["Mirada de Odyn"] = {
215997,
},
["_JKL - Aciton Set Focus Bug"] = {
215998,
},
["Caos corruptor"] = {
216009,
},
["Invocar: Chispa de varita 4"] = {
216017,
},
["Vestimenta de padre múrloc"] = {
216018,
},
["Vestimenta de madre múrloc"] = {
216021,
},
["Haz de Orbyth"] = {
216022,
},
["Barrera sagrada"] = {
216023,
249365,
260585,
262248,
279035,
281780,
400608,
427468,
427474,
428691,
441897,
},
["Herida volátil"] = {
216024,
},
["Zona abisal"] = {
216026,
216027,
465283,
465284,
},
["Persecución rápida"] = {
216028,
},
["Portal al Pico de la Serenidad"] = {
216029,
312010,
},
["Campeón: Belath Hojalba"] = {
216031,
},
["Aura de objeto"] = {
216042,
230167,
230207,
230211,
},
["Llama de Terror"] = {
216043,
},
["Grito del Atormentado"] = {
216044,
},
["Conjunto: Cadena de la Cruzada Escarlata"] = {
216045,
},
["Conjunto: Escama de la Cruzada Escarlata"] = {
216046,
},
["Invocar a Guviena"] = {
216056,
216057,
},
["Perseverancia del Mártir de Ébano"] = {
216059,
},
["Invocar al archimago Vargoth"] = {
216060,
},
["Sombra del Buscador"] = {
216066,
216068,
216069,
216070,
216091,
216103,
},
["Cólera vapuleante"] = {
216072,
216073,
},
["Oleada de niebla"] = {
216074,
246328,
},
["Set Quest Credit for Brother's Trail"] = {
216077,
},
["Iniciando marcador de área (A)"] = {
216078,
},
["Iniciando marcador de área (H)"] = {
216079,
},
["El archimago Vargoth está cerca"] = {
216080,
},
["Ardilla de bomba mecánica"] = {
216085,
216092,
216093,
},
["Embate Furioso"] = {
216088,
},
["Ritssyn Llamafruncida"] = {
216089,
},
["¡Au, rayos!"] = {
216099,
},
["Estallido descontrolado"] = {
216110,
216111,
},
["Despejar área"] = {
216112,
},
["Marca de Phin - Pila Mala"] = {
216119,
},
["Invoca la Luz"] = {
216122,
},
["Corrupción de Sangre"] = {
216128,
},
["Colmillo corrupto"] = {
216129,
},
["Invocar Acecha ojos marchito"] = {
216131,
216132,
},
["Buscasudarios"] = {
216133,
},
["Llamafruncida"] = {
216139,
},
["Danza de Plumas"] = {
216142,
216198,
216205,
},
["Distorsión infinita"] = {
216146,
},
["Naturaleza ígnea"] = {
216152,
216159,
},
["Gemelas Eredar"] = {
216153,
},
["Invocar gemelo Eredar"] = {
216154,
},
["Gemelas eredar"] = {
216156,
216162,
},
["Lady Sacrolátigo"] = {
216157,
},
["Bruja suprema Alythess"] = {
216160,
},
["Teletransporte de suelo de Oculus"] = {
216163,
},
["Embate de alma vil"] = {
216164,
},
["Aura: piedra de alma nato nocturno usable"] = {
216166,
},
["Comprobación de Invis"] = {
216171,
},
["Golpes maestros"] = {
216172,
},
["Invocar Vehículo de rescate de Murciélago vil"] = {
216174,
225306,
},
["Revelación de Su Hee"] = {
216179,
},
["Ruptura de Energía"] = {
216184,
216185,
216186,
},
["Invocar cristales pulsantes"] = {
216193,
},
["Consagrar"] = {
216200,
216220,
216221,
233903,
236730,
236731,
236732,
},
["Señuelo"] = {
216209,
440553,
440562,
},
["Descarga de alma sombría"] = {
216210,
},
["Conversación - Sabor Vydhar"] = {
216211,
},
["Volar a Recinto del Disparo Certero"] = {
216213,
216216,
},
["Enfoque ritual"] = {
216215,
216223,
216226,
216529,
216530,
216534,
346447,
},
["Resolución ardiente"] = {
216227,
},
["Sigilo de poder"] = {
216228,
216229,
},
["Receta: Máscara de pellejo de guerra (rango 2)"] = {
216231,
},
["Receta: Guantes de pellejo de guerra (rango 2)"] = {
216232,
},
["Receta: Pantalones de pellejo de guerra (rango 2)"] = {
216233,
},
["Receta: Mandiletes de batalla (rango 2)"] = {
216234,
},
["Receta: Yelmo de guerra de batalla (rango 2)"] = {
216235,
},
["Receta: Leotardos de batalla (rango 2)"] = {
216236,
},
["Descarga de Cristal"] = {
216243,
},
["Poder de Cristal"] = {
216248,
216252,
},
["Atado a las llamas"] = {
216256,
216257,
221429,
221430,
},
["Camino del lado del cliente"] = {
216258,
221806,
},
["Lametazo ígneo"] = {
216267,
228226,
228227,
228228,
},
["Contemplación profunda"] = {
216268,
},
["Aura de permiso"] = {
216269,
},
["Tajos salvajes"] = {
216273,
390864,
},
["Muchos caerán"] = {
216274,
},
["Conversación: Campeona Kira"] = {
216275,
},
["Restringir visión"] = {
216277,
216289,
},
["Hasta el final"] = {
216293,
1266497,
1266619,
},
["Invocar a Gravilla"] = {
216297,
},
["Invocar Fragmento"] = {
216298,
},
["Torrente esencial"] = {
216303,
},
["Piedra de alma nato nocturno"] = {
216307,
},
["La Mano de plata"] = {
216318,
},
["Comer sentado"] = {
216322,
262289,
},
["Cruzado vengador"] = {
216331,
216371,
281465,
394088,
},
["Estofado de patata"] = {
216333,
216334,
},
["Cosmético de aparición de Invasión de la Legión"] = {
216335,
},
["Reiniciar misión"] = {
216336,
241751,
283843,
},
["Represalia de la naturaleza"] = {
216340,
},
["Tallarrúnica"] = {
216341,
268207,
268210,
},
["Signo estelar: Dragón"] = {
216344,
},
["Signo estelar: Cazador"] = {
216345,
},
["Costillar"] = {
216347,
216354,
},
["Nacido del agua"] = {
216355,
},
["Dejar para la escena del cliente de la Costa Quebrada"] = {
216356,
225147,
},
["Grabado rúnico"] = {
216357,
216358,
},
["Infierno creciente"] = {
216359,
216369,
},
["Imagen de fantasma cosmética"] = {
216360,
},
["Ajustador de sobreflujo de PV mítico"] = {
216362,
},
["Mantener invocación: Phin"] = {
216364,
},
["Balista explosiva"] = {
216365,
},
["Resurgimiento de la tierra"] = {
216366,
},
["Lanzador de la Batalla por El Exodar"] = {
216378,
220513,
},
["Rayo cosmético de Kathra'natir"] = {
216381,
},
["Llevando dos barriles"] = {
216397,
217943,
},
["Runa purificada"] = {
216403,
216404,
251665,
251666,
},
["Profanación hedionda"] = {
216408,
},
["Purgando las sombras"] = {
216409,
},
["Miseria"] = {
216412,
238558,
243961,
356024,
360864,
362189,
362190,
},
["Destierro arcano"] = {
216414,
},
["Conversación: Yalia grita"] = {
216415,
},
["Barra de hechizo de sacerdote de Disciplina"] = {
216416,
},
["Imbuyendo la Luz"] = {
216418,
},
["Barra de hechizos de sacerdote sagrado"] = {
216419,
},
["Bum de fuego"] = {
216427,
216428,
216429,
},
["\"Tercer viento\""] = {
216431,
},
["Puño de Hielo"] = {
216432,
},
["Llevando barril - Brazo derecho"] = {
216439,
},
["Llevando barril - Brazo izquierdo"] = {
216440,
},
["Invocar Eitrigg"] = {
216443,
},
["Mano de Sentencia"] = {
216444,
},
["Cancelar aura de Eitrigg"] = {
216447,
},
["Muévete como ningún otro: Rastro de diablillo escurridizo"] = {
216454,
},
["Burbuja salobre"] = {
216456,
216460,
216462,
297324,
297333,
297335,
297338,
297396,
297397,
297398,
297402,
302989,
302992,
303272,
303276,
},
["Inestabilidad de fragmento"] = {
216457,
1260264,
1260269,
},
["Engendro de Alma atormentada"] = {
216459,
},
["Pescadora sondaluz"] = {
216461,
216487,
216489,
216490,
216491,
216492,
},
["División de fragmento"] = {
216466,
},
["Crea la nieve"] = {
216467,
},
["Poción de agua salada"] = {
216468,
},
["Emoción: Manos cerradas"] = {
216469,
},
["Conversación: Discurso final de Emmarel"] = {
216477,
218560,
},
["Machaque de energía"] = {
216478,
216485,
216495,
216498,
},
["Juramento"] = {
216483,
216502,
313376,
},
["Invocar Dalton"] = {
216497,
},
["Vacío interminable"] = {
216501,
},
["Cancelar aura de Dalton"] = {
216503,
},
["Cosmetic - Kathra Beam State"] = {
216505,
},
["La apuesta de la Llama Negra"] = {
216506,
216509,
216992,
216995,
217000,
217006,
},
["Fortuna celestial"] = {
216519,
216521,
},
["Demonology Skull Visual Test"] = {
216524,
},
["Una oferta final: Invocar a Kil’Jaeden"] = {
216525,
},
["Gafas birratizadoras XL"] = {
216526,
},
["Una oferta final: invocar portal"] = {
216532,
},
["Una oferta final: runas de portal"] = {
216533,
},
["Genérico - Temblor de cámara tras terremoto - 4 s - Solo visto por el taumaturgo"] = {
216537,
},
["Cosmetic - Demonic Circle - Teleport Visual [Spawn]"] = {
216540,
},
["Conjunto: conjunto de placas de Gladiador belicista."] = {
216541,
216542,
},
["Conjunto: conjunto de placas de tinieblas de Gladiador belicista."] = {
216543,
216544,
},
["Conjunto: conjunto escamado de Gladiador belicista."] = {
216545,
216546,
},
["Conjunto: Armadura de cota guarnecida de gladiador belicista"] = {
216547,
216548,
},
["Conjunto: Armadura de anillas de gladiador belicista"] = {
216549,
216550,
},
["Conjunto: Armadura de pellejo de dragón de gladiador belicista"] = {
216551,
216552,
},
["Conjunto: Armadura de piel de hierro de gladiador belicista"] = {
216553,
216554,
},
["Conjunto: Armadura de cuero de gladiador belicista"] = {
216555,
216556,
},
["Conjunto: Armadura de seda de gladiador belicista"] = {
216557,
216558,
},
["Conjunto: Armadura de satén de gladiador belicista"] = {
216559,
216560,
},
["Conjunto: Armadura de tejido vil de gladiador belicista"] = {
216561,
216562,
},
["Cosmetic - Demonic Circle - Teleport Visual"] = {
216563,
},
["Conjunto: Armadura de anillas de combatiente primigenio"] = {
216565,
216566,
},
["Conjunto: Armadura de pellejo de dragón de combatiente primigenio"] = {
216567,
216568,
},
["Conjunto: conjunto de placas de tinieblas de Combatiente primigenio."] = {
216569,
216570,
},
["Conjunto: Armadura de tejido vil de combatiente primigenio"] = {
216571,
216572,
},
["Conjunto: Armadura de piel de hierro de combatiente primigenio"] = {
216573,
216574,
},
["Conjunto: Armadura de cuero de combatiente primigenio"] = {
216575,
216576,
},
["Conjunto: conjunto de placas de Combatiente primigenio"] = {
216577,
216578,
},
["Conjunto: Armadura de cota guarnecida de combatiente primigenio"] = {
216579,
216580,
},
["Conjunto: Armadura de satén de combatiente primigenio"] = {
216581,
216582,
},
["Conjunto: conjunto escamado de Combatiente primigenio"] = {
216583,
216584,
},
["Conjunto: Armadura de seda de combatiente primigenio"] = {
216585,
216586,
},
["Conjunto: Armadura de anillas de gladiador primigenio"] = {
216587,
216588,
},
["Conjunto: Armadura de pellejo de dragón de gladiador primigenio"] = {
216589,
216590,
},
["Conjunto: conjunto de placas de tinieblas de Gladiador primigenio"] = {
216591,
216592,
},
["Conjunto: Armadura de tejido vil de gladiador primigenio"] = {
216593,
216594,
},
["Conjunto: Armadura de piel de hierro de gladiador primigenio"] = {
216595,
216596,
},
["Conjunto: Armadura de cuero de gladiador primigenio"] = {
216597,
216598,
},
["Conjunto: conjunto de placas de Gladiador primigenio."] = {
216599,
216600,
},
["Conjunto: Armadura de cota guarnecida de gladiador primigenio"] = {
216601,
216602,
},
["Conjunto: Armadura de satén de gladiador primigenio"] = {
216603,
216604,
},
["Conjunto: conjunto escamado de Gladiador primigenio"] = {
216605,
216606,
},
["Conjunto: Armadura de seda de gladiador primigenio"] = {
216607,
216608,
},
["Visitas inesperadas: Salida de Caria y Varedis"] = {
216609,
},
["Conjunto: Armadura de anillas de combatiente belicista"] = {
216610,
216611,
},
["Conjunto: Armadura de pellejo de dragón de combatiente belicista"] = {
216612,
216613,
},
["Conjunto: conjunto de placas de tinieblas de Combatiente belicista."] = {
216614,
216615,
},
["Conjunto: Armadura de tejido vil de combatiente belicista"] = {
216616,
216617,
},
["Conjunto: Armadura de piel de hierro de combatiente belicista"] = {
216618,
216619,
},
["Conjunto: Armadura de cuero de combatiente belicista"] = {
216620,
216621,
},
["Conjunto: conjunto de placas de Combatiente belicista"] = {
216622,
216623,
},
["Conjunto: Armadura de cota guarnecida de combatiente belicista"] = {
216624,
216625,
},
["Conjunto: Armadura de satén de combatiente belicista"] = {
216626,
216627,
},
["Conjunto: conjunto escamado de Combatiente belicista"] = {
216628,
216629,
},
["Conjunto: Armadura de seda de combatiente belicista"] = {
216630,
216631,
},
["Conjunto: Armadura de anillas de combatiente salvaje"] = {
216632,
216633,
},
["Conjunto: Armadura de pellejo de dragón de combatiente salvaje"] = {
216634,
216635,
},
["Conjunto: conjunto de placas de tinieblas de Combatiente salvaje."] = {
216636,
216637,
},
["Conjunto: Armadura de tejido vil de combatiente salvaje"] = {
216638,
216639,
},
["Conjunto: Armadura de piel de hierro de combatiente salvaje"] = {
216640,
216641,
},
["Conjunto: Armadura de cuero de combatiente salvaje"] = {
216642,
216643,
},
["Conjunto: conjunto de placas de Combatiente salvaje"] = {
216644,
216645,
},
["Conjunto: Armadura de cota guarnecida de combatiente salvaje"] = {
216646,
216647,
},
["Conjunto: Armadura de satén de combatiente salvaje"] = {
216648,
216649,
},
["Conjunto: conjunto escamado de Combatiente salvaje"] = {
216650,
216651,
},
["Conjunto: Armadura de seda de combatiente salvaje"] = {
216652,
216653,
},
["Conjunto: Armadura de anillas de gladiador salvaje"] = {
216654,
216655,
},
["Conjunto: Armadura de pellejo de dragón de gladiador salvaje"] = {
216656,
216657,
},
["Conjunto: conjunto de placas de tinieblas de Gladiador salvaje"] = {
216658,
216659,
},
["Conjunto: Armadura de tejido vil de gladiador salvaje"] = {
216660,
216661,
},
["Conjunto: Armadura de piel de hierro de gladiador salvaje"] = {
216662,
216663,
},
["Conjunto: Armadura de cuero de gladiador salvaje"] = {
216664,
216665,
},
["Conjunto: conjunto de placas de Gladiador salvaje."] = {
216666,
216667,
},
["Conjunto: Armadura de cota guarnecida de gladiador salvaje"] = {
216668,
216669,
},
["Conjunto: Armadura de satén de gladiador salvaje"] = {
216670,
216671,
},
["Conjunto: conjunto escamado de Gladiador salvaje"] = {
216672,
216673,
},
["Conjunto: Armadura de seda de gladiador salvaje"] = {
216674,
216675,
},
["La invasión de Niskara: Teletransporte al escenario de Niskara - Versión de Altruis"] = {
216677,
},
["La invasión de Niskara: Escena de cliente al inicio del escenario"] = {
216678,
},
["Activar consola de control"] = {
216679,
},
["La invasión de Niskara: Teletransporte al escenario de Niskara - Versión de Kayn"] = {
216680,
},
["Cristal de hielo"] = {
216696,
},
["Finge y vuelve a la vida"] = {
216709,
},
["Consumo de alma atormentada"] = {
216714,
},
["Susurros"] = {
216716,
235930,
235931,
306128,
306132,
306138,
},
["Susurrar"] = {
216717,
},
["Ráfaga abisal"] = {
216718,
1235362,
1271479,
1272815,
1272820,
1295237,
1295243,
},
["Aro de las Sombras"] = {
216723,
216725,
216726,
216727,
216728,
},
["Arsenal: Armas de combatiente primigenio"] = {
216729,
216730,
},
["Arsenal: Armas de combatiente belicista"] = {
216731,
216732,
},
["Arsenal: Armas de combatiente salvaje"] = {
216733,
216734,
},
["Arsenal: Armas de gladiador primigenio"] = {
216735,
216736,
},
["Arsenal: Armas de gladiador salvaje"] = {
216738,
216739,
},
["Arsenal: Armas de gladiador belicista"] = {
216740,
216741,
},
["Poder en exceso"] = {
216745,
216746,
459275,
459276,
459282,
459320,
},
["Invocar Exiliado marchito"] = {
216747,
219220,
223091,
223745,
},
["Invocar Rabioso marchito"] = {
216750,
},
["Invocar Furioso de maná marchito"] = {
216752,
},
["Invocar Adivino marchito"] = {
216753,
},
["Ola oscura"] = {
216756,
216866,
234685,
234686,
235047,
235048,
235049,
235050,
345067,
},
["Expulsión de energía"] = {
216763,
216765,
216766,
216770,
216771,
216772,
216779,
386077,
386338,
},
["Ascuas viles"] = {
216768,
216781,
216794,
227446,
},
["Cosméticos de Lagertha"] = {
216778,
},
["Seguidor: Loren Pezuña Tempestuosa"] = {
216785,
},
["Seguidor: Rexxar"] = {
216787,
273025,
},
["Seguidor: Maestro de bestias Hilaire"] = {
216788,
},
["Seguidor: Addie Chisparisma"] = {
216789,
},
["Seguidor: Hemet Nesingwary"] = {
216790,
},
["Seguidor: Montero Blake"] = {
216791,
},
["Marcar ciudadano"] = {
216792,
},
["Seguidor: Halduron Alasol"] = {
216793,
},
["Marcar a Phin - Comprobar casa"] = {
216795,
},
["Danza de espinas"] = {
216796,
},
["Devorar fanático"] = {
216797,
216826,
},
["Recuperar Gujas"] = {
216799,
},
["Robar un huevo"] = {
216800,
216809,
216811,
},
["El acertijo de la tierra completado"] = {
216801,
216840,
},
["Poción de desafío"] = {
216802,
},
["Poción de invisibilidad trivial"] = {
216805,
},
["Salto retorcido"] = {
216808,
216834,
},
["Poción de sentidos acentuados"] = {
216810,
},
["Proyección espiritual"] = {
216816,
},
["¡Tú haces bang!"] = {
216817,
216822,
},
["Ashildir atrapada"] = {
216818,
},
["Canasta de manzanas"] = {
216827,
},
["Nocheosis"] = {
216830,
216832,
216877,
216878,
219334,
},
["Invocar ensamblaje"] = {
216835,
252240,
313731,
365779,
},
["Remanente de luz"] = {
216837,
},
["Conversación - H - Vuelo de Colmillosauro"] = {
216838,
},
["Acertijos completados"] = {
216839,
},
["El acertijo de la flor completado"] = {
216841,
216842,
},
["Patear puerta"] = {
216844,
217035,
},
["El acertijo de la pureza completado"] = {
216845,
216846,
},
["Garrote sacudetierra"] = {
216847,
},
["Piedra de alma vil de nato nocturno"] = {
216848,
},
["Deber sacro"] = {
216853,
1266403,
},
["Devorar langosta"] = {
216854,
},
["Custodiado por la Luz"] = {
216855,
216857,
},
["Aura: Eliminación de guardián Vargoth"] = {
216858,
},
["Desconcierto fúngico"] = {
216859,
},
["Sentencias del puro"] = {
216860,
216869,
217848,
355858,
355867,
356047,
},
["Crédito - Piedra de ritual destruida"] = {
216863,
},
["Absorber aethril"] = {
216865,
},
["Sedante temporal"] = {
216867,
},
["Agarrar comemoscas"] = {
216874,
},
["Avatar de las Sombras"] = {
216885,
216887,
216888,
},
["Conversación - A - Vuelo de Danath"] = {
216892,
},
["El poder de la Luz"] = {
216894,
},
["Disolver vacío"] = {
216900,
229225,
252489,
259767,
},
["Daño sincronizado"] = {
216902,
},
["Cariño de Mrlglr"] = {
216905,
},
["Fuerza devoradora de mundos"] = {
216909,
217039,
},
["Oleada del Terror"] = {
216911,
216917,
216919,
},
["Oleadas del Terror"] = {
216916,
},
["Frasco de maná de Kel'danath"] = {
216918,
},
["7.0 Artefactos - Monje - Lenguavermis - Llevando grano"] = {
216921,
},
["Soltar grano"] = {
216922,
},
["Seguidor: Julia Celeste"] = {
216923,
},
["Seguidor: Delas Dienteluna"] = {
216924,
},
["Seguidor: Arator el Redentor"] = {
216925,
},
["Seguidor: Lothraxion"] = {
216926,
},
["La invasión de Niskara: Vuelo"] = {
216927,
},
["Agarrar núcleo de poder"] = {
216932,
},
["Comandante marchito - Modo caos"] = {
216937,
},
["Comandante marchito - Modo seguir"] = {
216938,
},
["¡Sígueme!"] = {
216942,
},
["¡Caos!"] = {
216943,
216958,
317773,
317789,
319564,
},
["Nightborne Civilian Trust [DNT]"] = {
216949,
},
["Disfraz de Palenquín"] = {
216951,
228113,
},
["Kill Credit: Requesting Reinforcements"] = {
216954,
},
["Kill Credit: Farstriders"] = {
216955,
},
["Kill Credit: Rexxar"] = {
216956,
},
["Portador frontal derecho"] = {
216959,
},
["Prole de can manáfago"] = {
216962,
224201,
},
["Resonancia elemental"] = {
216964,
216970,
1258895,
},
["Barra de energía púrpura"] = {
216966,
},
["Aura guardián de transición de Silgryn"] = {
216971,
},
["Conversación - Escena del Rey dios"] = {
216972,
},
["Credit - God-King Scene"] = {
216973,
},
["Conversación: Ayuda de Vereesa"] = {
216975,
},
["Conversación - La tarea de Havi"] = {
216979,
},
["Invocar Palanquín"] = {
216980,
},
["Aura de zorro bailarín"] = {
216982,
},
["Disolver Ojo del Vacío"] = {
216984,
},
["La invasión de Niskara: Fundido a negro"] = {
216986,
},
["Internal Only - Create Warlock Troops"] = {
216989,
},
["Cosmético - Explosión de estructura"] = {
216994,
},
["Absorber energía inestable"] = {
216998,
381574,
},
["Asfixia bestial"] = {
217002,
217007,
},
["Niebla de letargo"] = {
217003,
217018,
249235,
249239,
356984,
},
["Reiniciar temporizador"] = {
217004,
},
["Víctima"] = {
217005,
},
["Nube de letargo"] = {
217012,
249240,
356985,
360229,
360235,
360239,
360260,
},
["Vilplosión"] = {
217013,
},
["Teletransporte a la guarida de Kyrtos"] = {
217015,
},
["Sentidos amplificados"] = {
217016,
},
["Sentidos apagados"] = {
217021,
},
["Llamar multitud de esbirros enojados"] = {
217028,
},
["Esfumar espectro"] = {
217038,
},
["Ilusión de las Sombras"] = {
217040,
217043,
217044,
249242,
249244,
249245,
},
["Remanente devorador"] = {
217046,
217048,
217054,
},
["Cosmetic - Kathra Explosion"] = {
217047,
},
["Pisotón fruta de maná"] = {
217056,
217057,
217062,
},
["Golpe de sentencia"] = {
217058,
},
["Llevando barril"] = {
217059,
289024,
329088,
},
["Introducción de caja celeste"] = {
217061,
},
["Activar Piedra de alma de Nato Nocturno"] = {
217063,
},
["Mordisco triste"] = {
217066,
},
["AI Cast - Empowered Runestone"] = {
217072,
},
["Reúne langostas"] = {
217074,
},
["Piedra rúnica potenciada"] = {
217077,
},
["Muertes gloriosas"] = {
217078,
},
["Canal invisible"] = {
217084,
235739,
382195,
},
["Ráfaga de maná"] = {
217085,
225404,
405870,
1226383,
1226431,
},
["Protección de letargo"] = {
217086,
},
["Golpe de Hojas gemelas"] = {
217087,
},
["Puñalada perforante"] = {
217091,
},
["Locura de las sombras"] = {
217093,
249228,
},
["Conoce a tu presa"] = {
217094,
},
["Ira hambrienta"] = {
217095,
394413,
1221133,
},
["La invasión de Niskara: Paso 01 - Invocar vehículo de artillería"] = {
217100,
},
["Vigor vil"] = {
217101,
},
["Artillería del Martillo Vil"] = {
217102,
},
["Llevando percebes"] = {
217103,
},
["La invasión de Niskara: Paso 01 - Canalizar en el vehículo de artillería frente al objetivo"] = {
217105,
},
["Domo del trueno"] = {
217114,
217115,
217116,
217117,
217118,
},
["Cosmetic - Daze (Head Swirl, Looping)"] = {
217120,
},
["Viento viviente"] = {
217123,
217127,
217129,
217131,
217139,
217141,
},
["Transformar cruzado"] = {
217133,
},
["Calentamiento para el escenario de la adquisición del Guerrero de furia"] = {
217143,
},
["Inicio de juego"] = {
217144,
271446,
271585,
272999,
273000,
273001,
273002,
273003,
276200,
},
["La invasión de Niskara: Paso 01 - Devastador de la Legión - Lanzamiento de Cañón vil"] = {
217147,
},
["Tomo de ilusiones: Azeroth"] = {
217151,
217637,
},
["Deslizamiento lunar"] = {
217153,
217155,
281521,
},
["La invasión de Niskara: Paso 01 - Devastador de la Legión - Efecto de Cañón vil"] = {
217154,
},
["Ritual"] = {
217156,
235089,
235095,
235099,
235100,
258386,
258388,
278135,
293036,
293041,
308920,
312166,
319449,
320133,
329890,
338139,
1242450,
1257630,
1257652,
1264014,
1264044,
},
["Herida dentada"] = {
217157,
311122,
313674,
323406,
},
["Armas dentadas"] = {
217158,
},
["Tromba de arpón"] = {
217160,
246286,
276198,
276252,
},
["Reprimenda arcana"] = {
217161,
},
["Juego superado"] = {
217162,
},
["Rend"] = {
217163,
228275,
228281,
},
["Corrupción de frondasueño"] = {
217164,
},
["Desenredar"] = {
217165,
466282,
1314014,
1314070,
},
["Conoce a tu presa - Máquina"] = {
217168,
},
["Cazador de máquinas"] = {
217170,
},
["Tomo de ilusiones: Terrallende"] = {
217171,
217641,
},
["Tomo de ilusiones: Rasganorte"] = {
217172,
217644,
},
["Tomo de ilusiones: Cataclismo"] = {
217173,
217645,
},
["Tomo de ilusiones: Señores Elementales"] = {
217174,
217649,
},
["Tomo de ilusiones: Pandaria"] = {
217175,
217650,
},
["Tomo de ilusiones: Secretos del Shadopan"] = {
217177,
},
["Retroceder heridas"] = {
217178,
},
["Agarrar marchito"] = {
217179,
220642,
220646,
220648,
},
["Tomo de ilusiones: Draenor"] = {
217180,
217655,
},
["Cosmético de Ularogg"] = {
217181,
},
["Torrente de viento"] = {
217182,
217190,
217197,
},
["Preparando arcavino no fortificado"] = {
217189,
223149,
},
["Iniciar conversación pisotear fruta Vintner Iltheux"] = {
217192,
},
["Muro de choque"] = {
217193,
217195,
},
["Obteniendo muestra..."] = {
217194,
},
["Nectar Credit"] = {
217199,
},
["Disparo lacerante"] = {
217200,
246152,
284228,
284253,
284254,
284255,
284257,
284258,
325234,
420474,
1282660,
1302769,
},
["Draught Credit"] = {
217201,
},
["Pisar uvas"] = {
217202,
},
["Añadir frutasombra"] = {
217203,
},
["Añadir Agua purificada"] = {
217204,
},
["Añadir Lirio de la noche"] = {
217205,
},
["Agrega agua pura"] = {
217213,
},
["Agrega agua pura - Primero"] = {
217214,
},
["Intensamente dulce"] = {
217215,
},
["Agrega grano"] = {
217216,
},
["Agrega grano - Primero"] = {
217217,
},
["Cachorro de raya"] = {
217218,
},
["Agrega Brebaje apestoso"] = {
217219,
},
["Agrega Brebaje apestoso - Primero"] = {
217220,
},
["Farol potenciado"] = {
217223,
217231,
217275,
},
["Agregar plátanos"] = {
217224,
},
["Agrega plátanos - Primero"] = {
217225,
},
["Torrente Furioso"] = {
217229,
},
["¡Amargo!"] = {
217232,
},
["Introducción de salto"] = {
217233,
217234,
},
["Ciclón desencadenado"] = {
217239,
217276,
217279,
},
["Conversación - Helya"] = {
217241,
},
["Monkey King - General Trigger 49"] = {
217244,
},
["Pure Water Credit"] = {
217248,
},
["Chorro masivo"] = {
217249,
217277,
},
["Agua pura agregada"] = {
217251,
},
["Fallo - Texto de falla de tiempo de espera"] = {
217252,
},
["Vapor de aguas puras"] = {
217256,
},
["Ilusión: Fuego solar"] = {
217257,
},
["Ilusión: Escarcha de alma"] = {
217258,
},
["Teletransporte - Tramo Piedranegra"] = {
217259,
},
["Ilusión: Amparo de hojas"] = {
217261,
},
["Ilusión: Coloso"] = {
217265,
},
["Ilusión: Marca de Sombraluna"] = {
217267,
},
["Cardoja - Sostener frondasueño"] = {
217268,
},
["Ilusión: Marca de la Mano Destrozada"] = {
217269,
},
["Ilusión: Marca del Foso Sangrante"] = {
217270,
},
["Ilusión: Marca de Roca Negra"] = {
217271,
},
["Entrar a la Costa Quebrada, Alianza"] = {
217273,
},
["Fracaso - Rey Mono dice texto de fracaso aleatorio"] = {
217274,
},
["Grano"] = {
217278,
},
["Grain Credit"] = {
217280,
},
["Preparación de arcavino no conseguida"] = {
217281,
},
["Granos añadidos"] = {
217282,
},
["Ataque de Ettin al edificio"] = {
217284,
},
["Brebaje apestoso"] = {
217286,
},
["Smelly Brew Credit"] = {
217287,
},
["Vapor de brebaje apestoso"] = {
217288,
},
["Thassarian"] = {
217289,
},
["Brebaje apestoso añadido"] = {
217290,
},
["Reputación de Margoss"] = {
217291,
219392,
},
["Retirar pila de uvas pisadas"] = {
217292,
223159,
},
["Guardia Ramo Cardohoja - Conversación"] = {
217293,
},
["Banana"] = {
217294,
},
["Banana Credit"] = {
217295,
},
["Banana añadida"] = {
217296,
},
["Desafío del Rey Mono - Principal"] = {
217297,
},
["Event - Guarm Chomp"] = {
217298,
},
["Invocar al Maestro Rey Mono "] = {
217302,
},
["Dentellada de Guarm"] = {
217303,
},
["Seguidor: Meryl Tormenta Vil"] = {
217305,
},
["Conoce a tu presa - Bestia"] = {
217306,
},
["Cazador de bestias"] = {
217307,
},
["Conoce a tu presa - Demonio"] = {
217308,
},
["Invocar a Margaux"] = {
217309,
},
["Seguidor: Archimago Vargoth"] = {
217310,
},
["Conoce a tu presa - Dragón"] = {
217312,
},
["Cazador de dragones"] = {
217313,
},
["Conoce a tu presa - Elemental"] = {
217314,
},
["Cazador de elementales"] = {
217315,
},
["Conoce a tu presa - Gigante"] = {
217316,
},
["Cazador de gigantes"] = {
217317,
},
["Conoce a tu presa - No-muerto"] = {
217318,
},
["Cazador no-muerto"] = {
217319,
},
["Conoce a tu presa - Humanoide"] = {
217320,
},
["Medidor de poder del brebaje"] = {
217321,
},
["Cazador humanoide"] = {
217322,
},
["Trigger Remove Stack of Stomp Grapes"] = {
217323,
},
["Trigger Remove Shadefruit"] = {
217327,
},
["Trigger Remove Purified Water"] = {
217328,
},
["Trigger Remove Night Lily"] = {
217329,
},
["Brebaje completo"] = {
217331,
},
["Aura de brebaje completo"] = {
217332,
},
["Abandonar M:42868"] = {
217333,
},
["Llenar medidor de poder del brebaje"] = {
217334,
},
["Bajar medidor de poder del brebaje"] = {
217336,
217346,
},
["Despejar medidor de poder del brebaje"] = {
217337,
},
["Soplo concentrado"] = {
217338,
217340,
217341,
217345,
241773,
241775,
},
["Forzar lanzamiento fallido"] = {
217339,
},
["Red vil"] = {
217342,
256401,
261911,
434828,
434830,
435466,
439205,
},
["Invocar a compañero Apata para volar hacia Altamontaña"] = {
217343,
},
["Electrificar"] = {
217344,
217352,
247542,
250078,
294239,
297861,
304746,
304747,
},
["Fuerza del viento"] = {
217347,
217348,
1239099,
1241004,
1241007,
1241008,
1241009,
},
["Teletransporte - Ubicación inicial del atacante"] = {
217350,
},
["Teletransporte - Ubicación inicial del defensor"] = {
217351,
},
["Disfunción Arcana"] = {
217354,
},
["General Trigger 50"] = {
217356,
},
["Activador de rango de Ashildir"] = {
217358,
},
["Aging Chamber Kill Credit"] = {
217359,
},
["Vórtice Turbulento"] = {
217360,
217361,
217362,
},
["Visual de apertura del interruptor del teletransportador"] = {
217366,
},
["Marcar a Margaux 1"] = {
217367,
},
["Pesadilla abrumadora"] = {
217368,
},
["Marcar a Margaux 2"] = {
217370,
},
["Orchard Kill Credit"] = {
217371,
},
["Marcar a Margaux 3"] = {
217372,
},
["Distribution Kill Credit"] = {
217374,
},
["Visual de pesadilla abrumadora"] = {
217375,
},
["Sentencia de Muerte"] = {
217376,
217377,
},
["El último mensaje"] = {
217378,
217379,
217528,
217566,
217567,
217569,
217570,
},
["Embestida con púas"] = {
217385,
},
["Misiles de alma"] = {
217386,
233447,
},
["La invasión de Niskara: Paso 01 - Devastador de la Legión - Efecto de PC del Cañón vil"] = {
217393,
},
["Conversación: Muradin"] = {
217395,
217396,
217397,
217399,
217403,
217404,
217415,
217531,
217533,
217536,
217539,
217544,
217550,
217557,
217558,
217560,
217561,
217568,
217571,
217573,
217574,
},
["Golpes aullantes"] = {
217398,
217401,
},
["Sujetar pez"] = {
217400,
267970,
375027,
},
["Arrojar pez"] = {
217402,
240780,
240781,
240793,
269927,
373945,
399941,
399943,
430332,
1292439,
1292440,
1292470,
1292791,
1292792,
1295817,
1295819,
1295821,
},
["Conversación: Falstad"] = {
217411,
217564,
217565,
},
["Giro arcano"] = {
217414,
225091,
225094,
225095,
},
["Tempestad vil"] = {
217417,
217421,
217424,
217425,
217728,
217729,
217730,
217731,
},
["Ilusión: Pesadilla"] = {
217435,
},
["Aceleración de cámara de añejamiento"] = {
217437,
217438,
},
["Ilusión: Chronos"] = {
217440,
},
["Invocar cometa de Tak-Tak (Taxi del apagón)"] = {
217441,
},
["Volar a Pandaria"] = {
217442,
217444,
},
["Aplicar Descanso - El jugador está en interiores"] = {
217443,
},
["Test - Current Object Target"] = {
217445,
},
["Ilusión: Escarcha letal"] = {
217453,
},
["Ruptura de la realidad"] = {
217458,
217719,
217723,
244016,
245628,
261417,
261421,
261431,
274849,
274904,
274916,
274918,
308995,
311830,
315765,
315766,
426131,
426133,
426136,
1291303,
1291423,
},
["Licores del espíritu"] = {
217461,
},
["Fase de Elya"] = {
217472,
217619,
},
["Mirada de Collidus el Vigía"] = {
217473,
217474,
226902,
},
["Aullido de Hati"] = {
217475,
217477,
217503,
},
["Lanzar visual de Frutasombra"] = {
217476,
},
["Subyugación vil"] = {
217480,
},
["Cerveza clara de la tormenta"] = {
217481,
},
["Lanzar visual de Agua purificada"] = {
217482,
},
["Lanzar visual de Jasmine de plata"] = {
217485,
},
["Invocar Místico Rocavil"] = {
217486,
217487,
},
["Invocar Domador de Bestia Rocavil"] = {
217488,
},
["Cerveza negra de Gordok"] = {
217489,
},
["Tempestad volátil"] = {
217491,
217556,
217562,
217575,
},
["Haz armonizador: Azul"] = {
217492,
},
["Terminar juego"] = {
217493,
217972,
272069,
},
["Armadura ardiente"] = {
217495,
231363,
334417,
},
["Fragmento de la prisión del traidor"] = {
217496,
217500,
},
["Cerveza Sangrerroja de Mannoroth"] = {
217504,
},
["Stomp Fruit Success Dialog Trigger"] = {
217506,
223158,
},
["Luz de Tich"] = {
217507,
},
["La invasión de Niskara: paso 01 - Invocar Vehículo de rescate de Murciélago vil"] = {
217513,
},
["Cascahuesos"] = {
217515,
217516,
217542,
},
["Corrupción rebosante"] = {
217517,
217518,
217527,
217529,
},
["Pilares del Portal Oscuro"] = {
217519,
217551,
337065,
337096,
346499,
346500,
},
["La invasión de Niskara: Paso 01 - Hechizo de asiento eyector de murciélago vil de rescate"] = {
217520,
},
["Marcar reacción de demonio de Suramar - Demonio"] = {
217538,
},
["Draco de piedra liberado"] = {
217547,
},
["Positioner Child Test"] = {
217552,
},
["Fuente volátil"] = {
217553,
},
["Ráfaga vil caótica"] = {
217554,
217555,
217590,
217715,
223421,
223422,
223424,
223425,
223428,
},
["Ira ancestral: Fuego"] = {
217563,
},
["Cosmético de Ancestro Tótem de Sangre"] = {
217572,
},
["El último mensaje: Abandonar misión "] = {
217576,
},
["Golpe de torturado"] = {
217581,
217620,
217629,
},
["Espada salobre"] = {
217582,
217584,
217587,
217588,
},
["Tormento Arcano"] = {
217583,
},
["Crear cargamento - Tropa - Brujo - Acólito - Invocadores Cosecha Oscura"] = {
217592,
},
["Llama vil viviente"] = {
217593,
217595,
217600,
},
["Armar tropa - Brujo A - Invocadores Cosecha Oscura"] = {
217594,
},
["Sombrero de novato místico"] = {
217597,
},
["Acertijos completados - Mantener"] = {
217606,
},
["Maestro cervecero - General Trigger 50"] = {
217608,
},
["Molienda de cristales"] = {
217613,
},
["Teletransporte al Acechador de la Alianza"] = {
217614,
},
["Fuente de la Noche - Misil"] = {
217616,
},
["Viajar al Templo del Dragón de Jade"] = {
217618,
},
["Crédito - Escudo examinado"] = {
217623,
},
["Transformación de Elya"] = {
217632,
},
["Envoltura de invierno de Ovyd"] = {
217634,
217642,
217647,
},
["Nightwell Font - Kill Credit"] = {
217636,
},
["Recolectando energía"] = {
217640,
218813,
},
["Tierra resucitadora"] = {
217648,
},
["Tomo de ilusiones: Secretos de Shadopan"] = {
217651,
},
["Cristales ley pequeños"] = {
217652,
},
["Engendro de conejillo de Fuente de la Noche"] = {
217656,
},
["Escenario - Invocar Pétalo Estival 1a"] = {
217659,
},
["Libros de Elya A"] = {
217664,
},
["Libros de Elya B"] = {
217665,
},
["Escenario - Invocar Pétalo Estival 2"] = {
217666,
},
["Escenario - Invocar Rey mono 1a"] = {
217667,
},
["Solicita el llamado del maestro"] = {
217668,
},
["Escenario - Invocar Rey mono 2"] = {
217669,
},
["Infuse Arcwine Kill Credit"] = {
217672,
},
["Marcar Daglop - Personaje con misión"] = {
217678,
},
["La invasión de Niskara: Paso 02 - Salto de los cazadores de demonios"] = {
217680,
},
["Invocadores de Cosecha negra"] = {
217682,
217683,
217684,
224291,
224292,
224293,
},
["Lanzar salchicha"] = {
217685,
464082,
},
["Impacto de lanzamiento de salchicha"] = {
217686,
},
["Refrigerio conjurado de Meryl"] = {
217687,
},
["Credit - Shield Examined (Delay)"] = {
217696,
},
["Invocar Espía nato nocturno"] = {
217698,
},
["Guardián opalescente"] = {
217700,
},
["Tarea adicionales"] = {
217704,
217821,
},
["Efecto de encuentro"] = {
217706,
},
["¡A detención!"] = {
217707,
},
["Famoso sombrero de salchicha de Gravil trenza de oro"] = {
217708,
},
["Iniciar Infierno de balas"] = {
217709,
217711,
217712,
217713,
217714,
},
["¡Expulsado!"] = {
217710,
},
["VFX de Tumba de Sargeras"] = {
217717,
},
["Invocar acechador de escudos"] = {
217718,
},
["Terminar infierno de balas"] = {
217720,
},
["_JKL - Transform Test 2"] = {
217722,
},
["Incineratus"] = {
217724,
217726,
217732,
217737,
},
["Bombardeo orbital"] = {
217734,
217736,
222182,
},
["Capa de llamas viles"] = {
217735,
217741,
},
["Rasgadura Arcana"] = {
217739,
217823,
},
["Llevando huevos"] = {
217743,
},
["Partida"] = {
217751,
220454,
221360,
308001,
333678,
346532,
364788,
386403,
},
["Invocar al Sargento nato nocturno"] = {
217753,
},
["Motor vil"] = {
217754,
225713,
226226,
235783,
240062,
241764,
241769,
},
["Invocar al Teniente Piet"] = {
217755,
},
["Cabeza parlante de Elvire"] = {
217757,
},
["Cabeza parlante de Oculeth "] = {
217758,
},
["Vineyard Teleport and Kill Credit"] = {
217759,
},
["Reproducir escena: Capítulo 1"] = {
217760,
},
["Compartir arcavino"] = {
217761,
},
["Fórmula: Tomo de ilusiones: Señores Elementales"] = {
217762,
},
["Matainsectos"] = {
217763,
262465,
269305,
338119,
},
["Licor salvaje de Lorcan"] = {
217764,
},
["La invasión de Niskara: Paso 02 - Altruis/Kayn da la orden Conversación privada"] = {
217767,
},
["Bribe Arluin Credit/Mana Spend"] = {
217772,
},
["Centro de mando de la Legión: Pluma del motor"] = {
217773,
},
["Ilusión: Runa de cuchilla de hielo"] = {
217776,
},
["Devorar mente"] = {
217777,
217778,
},
["Actualización de fase"] = {
217781,
259239,
332832,
},
["Cosmético - Kit de animaciones de Agazapar (Parte superior)"] = {
217783,
},
["Bomba de fuego vil"] = {
217785,
217786,
217787,
217788,
219638,
},
["Saltar sobre murciélago vil"] = {
217798,
},
["Invocar a Julia Celeste"] = {
217799,
224350,
},
["Pozo de gravedad vil"] = {
217809,
},
["Murciélago vil de Niskara sin jinete periódico"] = {
217811,
},
["El destino de Hodir"] = {
217812,
},
["Fu Zan"] = {
217813,
},
["Recuperando a Fu Zan"] = {
217814,
},
["Salto potenciado"] = {
217815,
218028,
1285695,
},
["Preparar inicio de evento de olas"] = {
217816,
},
["Conversación de evento de oleada"] = {
217817,
},
["Spawn Effects"] = {
217822,
},
["Pulso volátil"] = {
217826,
217940,
},
["Tomar activador de conv."] = {
217829,
},
["Ira ancestral: Escarcha"] = {
217831,
},
["La prueba en el templo: Abandonar"] = {
217833,
217862,
217863,
217864,
},
["Ira ancestral: Arcano"] = {
217834,
},
["Señuelo hipermagnético"] = {
217835,
},
["Sardina aurífaga"] = {
217836,
},
["Gota de pegamento muy pegajoso"] = {
217837,
},
["Generador de microvórtices"] = {
217838,
},
["Cristal del deseo"] = {
217839,
},
["Agente enlazante alquímico"] = {
217840,
},
["Varita de succión"] = {
217841,
225104,
},
["Estrella de mar encordada"] = {
217842,
},
["Crear Ampolla de energía de la Fuente de la Noche"] = {
217843,
},
["Aparatito agarrador"] = {
217844,
},
["Crédito de Recolectar arcavino"] = {
217845,
},
["Kill Credit: Survival Failed"] = {
217847,
},
["Manada espiritual"] = {
217850,
226888,
},
["Descifrar las runas"] = {
217857,
},
["Runas de protección"] = {
217858,
217859,
},
["Activar celda 3-5x1"] = {
217865,
},
["Marca de Sigvid"] = {
217866,
217867,
217873,
},
["Bomba ardiente"] = {
217874,
217877,
217879,
},
["Abrir puerta de la celda"] = {
217881,
},
["Sostener remos"] = {
217882,
217910,
},
["Aura de supresión de poder legendario"] = {
217883,
},
["Descarga de salmuera"] = {
217884,
217991,
298820,
},
["Aeosera oculta"] = {
217885,
},
["Despejar aura de Aeosera"] = {
217886,
},
["Quintaesencia sin límites"] = {
217887,
218277,
222542,
},
["Energías puras"] = {
217892,
217899,
305361,
},
["Ritual de Nobundo"] = {
217896,
},
["Construyendo..."] = {
217898,
},
["Empezar a remar"] = {
217904,
},
["Dejar de remar"] = {
217906,
},
["Salir del taxi"] = {
217915,
},
["Disfraz Grommash exquisito"] = {
217917,
},
["Marcar bote de remos"] = {
217918,
},
["Ráfaga febril"] = {
217923,
},
["Corriente destructora"] = {
217926,
302153,
302170,
},
["Pisotón demoníaco"] = {
217931,
217934,
248505,
248506,
},
["Indicador de fuera de alcance"] = {
217932,
228413,
},
["Datos extra de actualización de misión"] = {
217935,
},
["Descartar toneles"] = {
217944,
},
["Descargar tonel izquierdo"] = {
217945,
},
["Efecto visual de Tajo meteórico"] = {
217950,
},
["Visual de Tajo meteórico"] = {
217951,
},
["Engendro pesadilla"] = {
217953,
218629,
218630,
218631,
218632,
},
["Destruir botella"] = {
217960,
},
["Llama al Martillo Vil"] = {
217961,
219975,
},
["Kill Credit: New Blood"] = {
217962,
},
["La invasión de Niskara: Haz del Martillo Vil - Canalización"] = {
217963,
},
["Huevo fosilizado"] = {
217964,
},
["La invasión de Niskara: Paso 05 - Llamar al Martillo Vil - Parte 2"] = {
217965,
},
["Hechizo de aparición de centinela"] = {
217971,
},
["Zona de Vacío"] = {
217973,
217974,
288942,
},
["Capullo de espuma de mar"] = {
217976,
},
["Arrodíllate y tiembla"] = {
217977,
},
["Spire Visual Bunny State"] = {
217980,
},
["Reúne a los defensores"] = {
217984,
},
["Infección tormentosa"] = {
217987,
217989,
217990,
},
["La invasión de Niskara: Paso 06 - Efectos básicos de Kil’Jaeden & Activador de área de daño"] = {
217988,
},
["Celadoras: Conversación de introducción"] = {
217999,
},
["Recuperar cofre 01"] = {
218002,
},
["La perdición de Kil’Jaeden"] = {
218004,
},
["Hacha de runas brillante"] = {
218006,
},
["Muñeco de interacción de Velen"] = {
218007,
},
["Descartar tonel bien"] = {
218008,
},
["Celadoras: Conversación de cierre"] = {
218010,
},
["Torbellino de runas"] = {
218017,
},
["Resonancia cristalina"] = {
218020,
218021,
},
["Hojas renombradas"] = {
218022,
},
["Honor del héroe"] = {
218023,
218029,
218036,
218084,
218086,
328583,
328584,
},
["La invasión de Niskara: Haz del Martillo Vil - Efecto"] = {
218052,
},
["Arañuelo venenoso invocado por spider spawn"] = {
218073,
},
["Embate gigante"] = {
218077,
},
["Portal portátil para mascotas"] = {
218078,
},
["Cosmetic ettin throw"] = {
218080,
},
["Espada lunar"] = {
218081,
218085,
},
["Recolectar cofre"] = {
218088,
},
["Bramido de aguas profundas"] = {
218090,
218112,
},
["Recluta buey"] = {
218101,
},
["Kramer Test MC"] = {
218106,
219447,
},
["Pesadilla pura"] = {
218108,
},
["Golpe del Vigía"] = {
218109,
},
["Llama de antorcha"] = {
218110,
},
["Cortar carne"] = {
218111,
218167,
442615,
1226037,
},
["Detectar Vigía Supremo Invis"] = {
218116,
},
["Misión Invis"] = {
218119,
245408,
},
["Aura de muerte del escolta de caravana"] = {
218120,
},
["Escena de introducción de Vuelo a Infralar"] = {
218125,
},
["Conjurar Runa Arcana"] = {
218128,
},
["Recuperar cofre 02"] = {
218129,
},
["Disfraz de Alma en pena"] = {
218131,
218132,
},
["Venganza de Uldgar"] = {
218133,
218134,
218135,
},
["Vigorización Arcana"] = {
218136,
},
["Recuperar cofre 03"] = {
218139,
},
["Conversación - Argumento del grifo"] = {
218147,
},
["Colapso solar"] = {
218148,
218152,
218155,
223734,
225134,
225746,
229737,
},
["Peregrinaje"] = {
218156,
},
["Pose sobrenatural"] = {
218158,
},
["Invocar vino de escolta de caravana"] = {
218159,
},
["Muerdepiedras"] = {
218165,
226885,
295546,
309688,
309711,
},
["Saco de harina"] = {
218171,
},
["Patada del Buey"] = {
218174,
},
["Spawn - Replace 2H with 2HL"] = {
218176,
},
["Sentencia mayor"] = {
218178,
231644,
231663,
414019,
},
["Más entrenamiento: Kill Credit"] = {
218179,
218180,
218181,
},
["Más entrenamiento"] = {
218182,
218185,
218186,
},
["Destruir portal"] = {
218184,
220176,
227788,
245882,
247315,
},
["Trampa para osos vieja"] = {
218188,
},
["El derrumbamiento: teletransporte de vuelta a la entrada"] = {
218193,
},
["Desbloquear marchito rabioso"] = {
218195,
},
["Yelmo rabiante de Ondry'el"] = {
218196,
},
["Araña demonio"] = {
218202,
},
["Tromba de Escarcha"] = {
218206,
218207,
},
["Invocar a Finna Bjornsdottir"] = {
218210,
},
["Finna Torbjornsdottir está cerca"] = {
218211,
},
["Invocar guardia izquierda"] = {
218212,
},
["Invocar guardia derecha"] = {
218213,
},
["Invocar a Rangvald Draconato"] = {
218214,
},
["Invocar guardias"] = {
218215,
},
["Rangvald Draconato está cerca"] = {
218216,
},
["Desatar energía"] = {
218217,
252283,
439488,
439491,
439492,
439493,
439494,
},
["Aura: acciones de guardián de Finna"] = {
218221,
},
["Aura: acciones de guardián de Ragnvald"] = {
218223,
},
["Drenar energía"] = {
218224,
293024,
},
["Invocar Picotormenta"] = {
218227,
223171,
},
["Efecto de cuerda del Gancho"] = {
218242,
219382,
219388,
},
["La invasión de Niskara: Paso 07 - Escena de fin del escenario del lado del cliente"] = {
218243,
},
["La invasión de Niskara: Paso 05 - Todos atrás"] = {
218244,
},
["Torrente ártico"] = {
218245,
218246,
258747,
258748,
},
["Flrgl Drgl Drgl Grgl"] = {
218250,
218251,
},
["Fragmento de piedra ley reconfortante"] = {
218252,
},
["Sortija de susurros calmantes"] = {
218254,
},
["Furia de la Máscara de los arcanistas"] = {
218257,
},
["Embate de meteorito"] = {
218258,
},
["Desbloquear furibundo de maná"] = {
218259,
},
["Lentes de Dellian el visor de hechizos"] = {
218260,
},
["La invasión de Niskara: Prisión de alma del carcelero almavil - Canalización"] = {
218264,
},
["Conversación - Portal destruido"] = {
218265,
},
["La invasión de Niskara: Prisión de alma del carcelero almavil - Misil"] = {
218266,
},
["Conversación - Último portal destruido"] = {
218267,
},
["Disco Llamaestrellas"] = {
218269,
},
["Desbloquear adivino"] = {
218270,
},
["Desbloquear Llamaestrellas"] = {
218271,
},
["Conversación - Skovald derrotado"] = {
218272,
},
["Succión de vida"] = {
218274,
229706,
},
["Invocar Llamaestrellas marchito"] = {
218276,
},
["Golosina para mascotas de mal agüero"] = {
218279,
},
["Mejora 2.0 [Druida|Feral] - Combate avanzado A - Vigía"] = {
218282,
},
["Mejora 2.0 [Druida|Feral] - Combate avanzado B - Vigía"] = {
218283,
},
["Conversación - Transformación de Havi"] = {
218288,
},
["Salvaguardar a ciudadano aterrorizado"] = {
218296,
},
["Ruta de vuelo"] = {
218299,
218950,
351457,
},
["Crear carga - Tropa - Chamán - B - Elementales mayores"] = {
218300,
},
["Construir tropa - Chamán - Elementales mayores"] = {
218301,
},
["Crear cargamento - Tropa - Chamán - Geomantes"] = {
218302,
},
["Construir tropa - Chamán A - Geomantes"] = {
218303,
},
["Grillete parasitario"] = {
218304,
218357,
218424,
219259,
219278,
219340,
223414,
},
["Elemental menor"] = {
218306,
218307,
218308,
},
["Hojas despampanantes"] = {
218309,
},
["Aspecto del oso"] = {
218310,
},
["Elemental mayor"] = {
218313,
218314,
218315,
},
["Canal de runa vil"] = {
218319,
},
["Marcar a Celestos"] = {
218320,
},
["Arrastrado a Helheim"] = {
218321,
},
["La invasión de Niskara: Paso 07 - Teletransporte al Martillo Vil"] = {
218323,
},
["Estalla en llamas"] = {
218325,
},
["Aviso para Grell"] = {
218328,
},
["Égida atrevida"] = {
218329,
},
["Kill Credit: Shadow Council Information"] = {
218330,
},
["Invocador de tierra"] = {
218331,
218332,
218334,
},
["Ascendiente"] = {
218339,
218340,
218341,
},
["Fijación parasitaria"] = {
218342,
},
["Mensaje de murciélago vil"] = {
218347,
},
["Vinculado con vileza"] = {
218350,
218352,
218353,
218354,
},
["Velo de la noche"] = {
218351,
},
["Canalización de trenza verde 2"] = {
218355,
},
["Ataque Furia vil"] = {
218356,
},
["Machaque de la Legión"] = {
218359,
},
["Fragmento de Argus"] = {
218361,
218362,
218363,
218509,
248651,
248653,
248654,
248655,
},
["Invasión de Niskara: P 07 - Conversación privada de Respuesta de Malevolencia para teletransporte TH"] = {
218365,
},
["Invasión de Niskara: P 07 - Conversación privada de Llamado de Altruis/Kayn para teletransporte"] = {
218366,
},
["La maldición del árbol torcido"] = {
218367,
},
["Rafting Visual, Fishing Barrel, Shadowy"] = {
218370,
},
["Balsa de pescar de Alynrus"] = {
218371,
},
["La invasión de Niskara: Paso 07 - Visual de teletransporte Illidari"] = {
218372,
},
["Artifact Upgrade Transition Test - 1 - Windwalker"] = {
218373,
},
["Artifact Upgrade Transition Test - 2 - Brewmaster"] = {
218374,
},
["Artifact Upgrade Transition Test - 3 - Frost DK"] = {
218376,
},
["Enganchar boya"] = {
218377,
},
["Val'sharah - Fall of the Awakened Scene - Wrap Up Event"] = {
218378,
},
["El don de Luraura"] = {
218379,
},
["De la Sala de clase del chamán a Silithus"] = {
218380,
},
["De Silithus a la Sala de clase del chamán."] = {
218381,
},
["Canto cosmético de Rauren"] = {
218383,
},
["Frenesí de mordeduras"] = {
218385,
218401,
},
["Llamada de la Luz"] = {
218391,
218392,
},
["Puerta del cuartel"] = {
218393,
},
["Viaja al Infralar con Mylra"] = {
218394,
},
["Obliga al jugador a lanzar Escena de introducción de Vuelo a Infralar"] = {
218395,
},
["Portal: Bastión Violeta"] = {
218398,
},
["Disparo severo"] = {
218399,
218417,
},
["Obliga al jugador a cancelar Fundido a negro"] = {
218400,
},
["Mejora 2.0 [Monje|Viento] - Combate avanzado A - Vigía"] = {
218402,
},
["Mejora 2.0 [Monje|Viento] - Combate avanzado B - Vigía"] = {
218403,
},
["Arco de Llamarada vil"] = {
218404,
},
["Pánico en las calles"] = {
218405,
},
["Vasija vacía"] = {
218411,
},
["Canalizar esencia"] = {
218414,
},
["Objeto prismático"] = {
218418,
},
["Conversación: Discurso de Khadgar"] = {
218421,
},
["Cuerpo mancillado vil"] = {
218423,
229744,
229745,
},
["Descarga violenta"] = {
218435,
},
["Caos controlado"] = {
218438,
218447,
218463,
218466,
218470,
219950,
1276816,
},
["Ataque de Picotormenta"] = {
218439,
227431,
227468,
},
["Ysera poscorrupta"] = {
218440,
},
["Vórtice protectora"] = {
218441,
},
["Introducción de vuelo completa - Entrada a Thrall"] = {
218443,
},
["Detener Palanquín"] = {
218445,
},
["Carga de salto de Palanquín"] = {
218446,
},
["Contenido"] = {
218452,
378278,
406069,
1297785,
},
["Recuperar cofre 04"] = {
218455,
},
["Recuperar cofre 05"] = {
218458,
},
["Recuperar cofre 06"] = {
218460,
},
["Recuperar cofre 07"] = {
218462,
},
["Recuperar cofre 08"] = {
218465,
},
["Recuperar cofre 09"] = {
218468,
},
["Recuperar cofre 10"] = {
218471,
},
["Recuperar cofre 11"] = {
218473,
},
["Recuperar cofre 12"] = {
218475,
},
["Recuperar cofre 13"] = {
218478,
},
["Recuperar cofre 14"] = {
218480,
},
["Recuperar cofre 15"] = {
218482,
},
["Recuperar cofre 16"] = {
218485,
},
["Recuperar cofre 17"] = {
218487,
},
["Recuperar cofre 18"] = {
218489,
},
["Portal: Altamontaña"] = {
218490,
},
["Listo para la interacción"] = {
218491,
361205,
},
["Despawn Barracks"] = {
218493,
},
["Teletransporte al calabozo LFG de Jeremy"] = {
218495,
},
["Destruir cuartel"] = {
218496,
227775,
},
["Escolopácido atrapado"] = {
218497,
},
["Aliento azur"] = {
218498,
218500,
411657,
},
["Capaz de saltar: Teletransporte al centro de mando en el Bastión Almavil"] = {
218499,
},
["Golpes recursivos"] = {
218502,
218503,
218508,
225135,
225736,
225739,
},
["Recomenzar juego"] = {
218511,
},
["Espíritu del Águila"] = {
218513,
},
["Salto depredador"] = {
218514,
218515,
},
["Imagen de la Legión"] = {
218517,
},
["Matar Balista improvisada"] = {
218518,
},
["Quemazón de viento"] = {
218519,
},
["Esfera de plasma"] = {
218520,
223243,
},
["Golpe de yunque"] = {
218524,
401306,
408533,
408578,
410264,
},
["Geomante"] = {
218525,
218526,
218527,
},
["Trigger de Fuera de los límites"] = {
218530,
},
["Cosmético de Tormenta oscura"] = {
218536,
221588,
221600,
},
["¡Tengo una pinza!"] = {
218538,
},
["¡Tengo un caparazón!"] = {
218540,
},
["¡Tengo aceite!"] = {
218541,
},
["¡Tengo arena!"] = {
218542,
},
["Cosmético de teletransportación Fuera de control"] = {
218544,
},
["Aspecto de Jergosh"] = {
218545,
},
["Caballero de la Muerte - Mograine"] = {
218547,
218550,
},
["Salpicadura sanadora"] = {
218549,
},
["Aguas destructoras"] = {
218555,
218556,
268028,
268029,
287521,
287522,
287524,
440296,
440297,
},
["Torbellino rúnico"] = {
218562,
},
["Piel de alma"] = {
218565,
218567,
},
["Piel vil"] = {
218566,
},
["Fatalidad, duplicada"] = {
218571,
218572,
},
["Batalla final de Kanthor"] = {
218578,
},
["Burbuja aturdidora"] = {
218579,
218582,
},
["Conversación de rescate de Aeosera"] = {
218590,
},
["Murciélago - Activador general 5 para pasajeros"] = {
218591,
},
["Descarga Terroadicto"] = {
218592,
218594,
},
["Eliminar maldición del árbol doblado"] = {
218593,
},
["Cadena pesada"] = {
218597,
},
["Visión de murciélago"] = {
218598,
},
["Nudo del injustamente acusado"] = {
218599,
},
["Murciélago - Activador general 10 para jefes"] = {
218600,
},
["Haz de colector de maná"] = {
218601,
},
["Furia del Manto de Oso."] = {
218602,
218803,
},
["Niebla de la Falla de Aln"] = {
218606,
},
["Garras de tigre"] = {
218607,
},
["Teletransporte nadador"] = {
218611,
225595,
290399,
290401,
},
["Alimenta al demonio"] = {
218612,
},
["Machaque vil"] = {
218620,
241189,
},
["Torbellino vil"] = {
218622,
241096,
241098,
},
["Invocar al Cometa de Tak-Tak"] = {
218623,
},
["Escenario 2 Escena"] = {
218626,
224947,
},
["[DND]"] = {
218628,
},
["Rakeesh ordena a secuaces"] = {
218634,
},
["Visión lejana nivel 2"] = {
218636,
224983,
},
["Llamas destructoras"] = {
218639,
218651,
248767,
248768,
},
["Tiradores"] = {
218646,
218647,
218648,
},
["Llama destructora"] = {
218652,
248764,
},
["Crear cargamento - Tropa - Cazador - Tiradores"] = {
218653,
},
["Construir tropa - Tirador Cazador"] = {
218655,
},
["Carne chamuscada"] = {
218657,
218659,
264002,
336639,
336640,
},
["Por último, pero no menos importante: conversación privada de aceptación de misión"] = {
218658,
},
["Graznido de Aria"] = {
218660,
},
["Crear cargamento - Tropa - Cazador - Forestales"] = {
218661,
},
["Construir tropa - Cazadores forestales"] = {
218662,
},
["Rastreadores"] = {
218663,
218664,
218665,
},
["Forestales"] = {
218666,
},
["Rangers"] = {
218667,
218668,
},
["Calcinado"] = {
218669,
227177,
413904,
467454,
},
["Campeona: Garona Semiorco"] = {
218670,
},
["Olas de lava"] = {
218672,
218674,
218680,
218688,
248758,
248759,
248760,
248761,
},
["Campeón: Allari la Comealmas"] = {
218681,
},
["Campeona: Jace Tejeoscuro"] = {
218682,
},
["Erupción púa vil"] = {
218683,
},
["Elemental de agua"] = {
218689,
218690,
218691,
375049,
},
["Gólem arcano"] = {
218692,
218693,
218694,
},
["Crear cargamento - Tropa - Mago - Gólem arcano"] = {
218695,
},
["Construir tropa - Gólem arcano mágico"] = {
218696,
},
["Aprendiz"] = {
218699,
218700,
218701,
331070,
331071,
331073,
331074,
331075,
331076,
331077,
331078,
331079,
331080,
331081,
331082,
331086,
331087,
331088,
331089,
331090,
331091,
331092,
331093,
331094,
331095,
331096,
331097,
},
["Conjurador"] = {
218702,
218703,
218704,
},
["Crear cargamento - Tropa - Mago - Conjurador"] = {
218705,
},
["Construir tropa - Conjurador mago"] = {
218706,
},
["Invocar montura Aeosera"] = {
218707,
},
["Mesa de refrigerio"] = {
218708,
},
["Crear cargamento - Tropa - Druida - Antárbol"] = {
218709,
},
["Construir tropa - Antárbol druida"] = {
218710,
},
["Vida natural"] = {
218711,
},
["Cancelar aura Aeosera"] = {
218712,
},
["Antárbol"] = {
218716,
},
["Antárboles"] = {
218717,
218718,
},
["Dríade"] = {
218719,
218720,
218721,
1236556,
},
["Keeper of the Grove"] = {
218723,
218724,
},
["Crear cargamento - Tropa - Paladín - Falange de la Mano de plata"] = {
218725,
},
["Construir tropa - Paladín - Falange de la Mano de plata"] = {
218726,
},
["Crear cargamento - Tropa - Paladín - Templarios de la Mano de plata"] = {
218727,
},
["Construir tropa - Paladín - Templario de la Mano de plata"] = {
218728,
},
["Escudero de la Mano de plata"] = {
218729,
218730,
218731,
},
["Falange Mano de plata"] = {
218732,
218733,
218734,
},
["Campeón de la Mano de plata"] = {
218738,
218739,
218740,
},
["Crear cargamento - Tropa - Guerrero - Valajar Tronaforjado"] = {
218742,
},
["Construir tropa - Guerrero - Valarjar Tronaforjado"] = {
218743,
},
["Crear cargamento - Tropa - Guerrero - Doncella escudera Valkyra"] = {
218744,
},
["¡Soy el destripador!: Kill Credit & Enviar evento a rendir pleitesía."] = {
218745,
},
["Construir tropa - Guerrero - Doncella escudera Valkyra"] = {
218746,
},
["¡Soy el Asesino!: conversación privada"] = {
218754,
},
["Charco de corrupción"] = {
218759,
},
["Incineración masiva"] = {
218763,
},
["Salida de la Bóveda del Nexo"] = {
218764,
},
["Conjunto: armadura de placas de forjado vil"] = {
218766,
},
["Conjunto: armadura de malla vil"] = {
218767,
},
["Conjunto: armadura de cuero de sayo vil"] = {
218768,
},
["Conjunto: armadura de paño de infusión vil"] = {
218769,
},
["Forjadura vil"] = {
218770,
218771,
218772,
218775,
218776,
218777,
221900,
221901,
221902,
},
["Pergaminos de Meitre"] = {
218773,
},
["Invocar esferas de plasma"] = {
218774,
},
["Listo para ser recolectado"] = {
218779,
},
["Deflagración de plasma"] = {
218780,
},
["Aspirantes valarjar"] = {
218781,
218782,
218783,
},
["Valarjar tronaforjado"] = {
218784,
218785,
218786,
},
["Doncella escudera"] = {
218787,
218788,
218789,
},
["Doncella escudera valkyra"] = {
218790,
218791,
218792,
},
["Sudor sangriento"] = {
218799,
},
["Visual en llamas"] = {
218802,
223748,
},
["Redención de Elune"] = {
218805,
},
["Llamada de la noche"] = {
218807,
218809,
218820,
218821,
220249,
220250,
220251,
},
["_JKL - Pause Idle Animation"] = {
218808,
},
["Invocar Murciélago terroadicto"] = {
218810,
218811,
},
["Salto de Tormenta"] = {
218814,
},
["Montura de gran venado de Dominios de Tormenta"] = {
218815,
},
["Nodo de Línea Ley"] = {
218817,
},
["Conversación de Ataque de dragón"] = {
218818,
},
["Recolectar energía de línea ley"] = {
218819,
218830,
},
["Mirada de las Val'kyr"] = {
218822,
218834,
218835,
218836,
218850,
218877,
},
["Prueba de combate"] = {
218826,
},
["Energía ley ya recolectada"] = {
218827,
},
["Activar todos los Nodos de línea ley"] = {
218828,
},
["Obliga al jugador a reproducir la Conversación de Ataque de dragón"] = {
218833,
},
["Eclipse arcano"] = {
218838,
},
["Desactivar todos los Nodos de línea ley"] = {
218839,
},
["Mejora 2.0 [Caballero de la Muerte|Profano] - Combate avanzado A - Vigía"] = {
218840,
},
["Mejora 2.0 [Caballero de la Muerte|Profano] - Combate avanzado B - Vigía"] = {
218841,
},
["Activar ilusiones"] = {
218843,
218848,
},
["Vigilia de Lanza Estelar"] = {
218844,
218845,
},
["Abrir puerta"] = {
218846,
218863,
218864,
218865,
218867,
218868,
222329,
230980,
286415,
324721,
340866,
},
["Energía llena"] = {
218847,
},
["Conversación de cierre de Rocaguja"] = {
218849,
},
["Daño de Salto de Tormenta"] = {
218851,
},
["Cosmetic Arrival"] = {
218852,
},
["Mejora 2.0 - Falsear muerte de jugador"] = {
218854,
},
["Carga tempestuosa"] = {
218855,
},
["Acometida tempestuosa"] = {
218856,
218857,
218859,
},
["Clarividencia"] = {
218858,
218869,
317394,
428940,
},
["Encontraste a Timirgos"] = {
218860,
},
["Cebo arcano"] = {
218861,
},
["Estallido ilusorio"] = {
218862,
},
["Suelo pútrido"] = {
218866,
218878,
},
["Gemido perdido"] = {
218871,
},
["Terminar Clarividencia"] = {
218873,
},
["Chen Cerveza de Trueno"] = {
218874,
218876,
},
["Maldición susurrante"] = {
218875,
},
["Adivinar"] = {
218879,
218942,
321374,
1223477,
1230351,
1231326,
},
["FX de Abrir puerta"] = {
218881,
},
["Trigger - Monkey King Summon"] = {
218882,
},
["Trigger - Summerpetal Summon"] = {
218883,
},
["Llamas de diablillo"] = {
218888,
},
["Montura de oso de guerra de Dominios de Tormenta"] = {
218891,
},
["Leer mensaje codificado"] = {
218893,
},
["Montura de suelo de Aventura JcJ"] = {
218901,
},
["Esfuerzo de guerra concentrado"] = {
218904,
},
["Crear cargamento - Tropa - Cazador de demonios - Mirmidón naga"] = {
218905,
},
["Construir tropa - Cazador de demonios - Mirmidón naga"] = {
218906,
},
["Efundir"] = {
218907,
218912,
218913,
},
["Crear cargamento - Tropa - Cazador de demonios - Furia Illidari"] = {
218908,
},
["Construir tropa - Cazador de demonios - Furia Illidari"] = {
218909,
},
["Barril giratorio"] = {
218911,
218920,
431883,
},
["Guerrero Lengua de Ceniza"] = {
218914,
218915,
218916,
},
["Naga Myrmidon"] = {
218917,
218918,
218919,
},
["Adepto Illidari"] = {
218921,
218922,
218923,
},
["Furia Illidari"] = {
218924,
},
["Furia Illidary"] = {
218925,
218926,
},
["Terminando la conversación"] = {
218929,
},
["Nova de caos potenciada"] = {
218930,
219824,
219846,
},
["Espadas de Escarcha"] = {
218931,
},
["Espadas Gemelas del Falsario"] = {
218932,
218933,
218936,
},
["Haz final de Estación ley"] = {
218935,
},
["Mayal"] = {
218943,
240854,
240862,
258203,
275168,
},
["Cepo ilusorio"] = {
218944,
218948,
223311,
},
["Inicializar Timirgos"] = {
218945,
},
["Eliminar Timirgos"] = {
218946,
},
["Escenario de Calentar Infralar"] = {
218949,
},
["A Time to Reflect Kill Credit"] = {
218952,
},
["Haz alto de estación ley"] = {
218957,
},
["Garratormenta"] = {
218964,
375423,
},
["Melodía de Mylune"] = {
218965,
219192,
},
["Levantar necrófagos"] = {
218968,
},
["Melodía de Mylune - Invocación de alimaña"] = {
218976,
},
["Glifo del caparazón carmesí"] = {
218979,
225525,
},
["Caparazón carmesí"] = {
218983,
},
["Pintura frágil"] = {
218986,
},
["Sonidos de ataque automático de un Roblezón"] = {
218987,
218993,
},
["Glifo del caparazón enfriado"] = {
218989,
225524,
},
["Caparazón enfriado"] = {
218991,
},
["Montura voladora de Aventura JcJ"] = {
218994,
},
["Conversación - Introducción de Bloque D"] = {
218995,
},
["¡Golpe de vela!"] = {
219002,
},
["Levantar necrófagos - Aura"] = {
219005,
},
["Fisura de llamas"] = {
219013,
219048,
219056,
219059,
248770,
248771,
248772,
},
["Transformación de oveja"] = {
219021,
},
["Armadura resuelta"] = {
219024,
},
["Armadura vulnerable"] = {
219025,
},
["Portal del Vacío succionador"] = {
219036,
},
["Campo enervante"] = {
219038,
219042,
219043,
219044,
},
["Abrazo de la madre"] = {
219045,
219068,
227351,
},
["Rastreando a los Marvilis: abandonar"] = {
219050,
228622,
},
["Visual de gancho de muro"] = {
219063,
},
["Marca del Centinela"] = {
219064,
},
["Montar vehículo de artillería"] = {
219066,
},
["Invocación de acechador haz ocular"] = {
219067,
219074,
},
["¡FUEGO!"] = {
219072,
219080,
},
["Luz deslumbrante"] = {
219075,
219077,
219100,
},
["Salva giratoria"] = {
219081,
},
["Melodía de Mylune - Verificación de área de efecto de alimaña"] = {
219082,
},
["Teletransportarse a cueva"] = {
219086,
},
["Teletransportarse a tierra"] = {
219089,
},
["Glifo del camino boscoso"] = {
219093,
225533,
},
["El camino boscoso"] = {
219094,
},
["Aumentar poder"] = {
219096,
},
["Melodía de Mylune - Desaparición de área de efecto de alimaña"] = {
219099,
},
["Remarcado"] = {
219103,
},
["Grito de los olvidados"] = {
219108,
},
["Ojo de oscuridad"] = {
219112,
219118,
249067,
249068,
},
["Escudo afilado"] = {
219115,
219122,
},
["Rugido rabioso"] = {
219121,
394423,
1219209,
1227751,
},
["Cosmetic Portal Visual"] = {
219124,
},
["Vómito de pescado"] = {
219126,
},
["Objetivo de Artillería"] = {
219127,
},
["Flagelo abrumador"] = {
219128,
222469,
},
["Despejar objetivo de artillería"] = {
219130,
},
["Charco de gracia"] = {
219135,
219136,
},
["Devorar grulla"] = {
219137,
},
["Activar cristal vil"] = {
219144,
},
["Lanzamiento de chatarra"] = {
219146,
1245381,
},
["Gracia de Malorne"] = {
219147,
},
["Atrae a Mal'Dreth"] = {
219148,
},
["Cosmético de carroñero kóbold"] = {
219149,
},
["Máscara de Grimm"] = {
219150,
221071,
},
["Succionar energía vil"] = {
219151,
},
["Necrófagos"] = {
219154,
219155,
219156,
},
["12º aniversario de WoW"] = {
219159,
},
["Crear Cargamento - Tropa - Caballero de la Muerte - Geists"] = {
219168,
},
["Implosión de llama vil"] = {
219586,
241919,
},
["Construir tropa - Caballero de la Muerte - Geists"] = {
219169,
},
["Crear Cargamento - Tropa - Caballero de la Muerte - Devastador de ébano"] = {
219170,
},
["Construir tropa - Caballero de la Muerte - Devastador de ébano"] = {
219172,
},
["Sombras secretas"] = {
219176,
219178,
219180,
249069,
249070,
249071,
},
["Glifo del establo temible"] = {
219183,
225538,
},
["Establo temible"] = {
219184,
},
["Caballeros de Ébano"] = {
219185,
219186,
219187,
},
["Campeones de Ébano"] = {
219188,
219189,
219191,
},
["Embate de garra"] = {
219190,
278371,
},
["Temible"] = {
219197,
},
["Estallido destellante"] = {
219200,
219204,
219205,
219206,
219207,
277464,
},
["Invocar dragones feéricos"] = {
219201,
},
["Rompiendo gancho"] = {
219203,
},
["Sujetar rifle"] = {
219208,
},
["Carga esmeralda"] = {
219209,
219210,
219261,
219372,
219373,
219408,
},
["Invocación a Guardián Remulos"] = {
219211,
},
["Glifo del maleficio de alimaña"] = {
219213,
225550,
},
["Maleficio de alimaña"] = {
219214,
},
["Vientoveloz"] = {
219222,
219223,
},
["Velen ordena al elegido de la Luz"] = {
219224,
},
["El Ojo del Cuervo: chat emote de conversación de aceptación de misión"] = {
219225,
},
["Moneda de oro"] = {
219232,
1214649,
},
["Arco de moneda de oro"] = {
219236,
},
["Rebote sangriento"] = {
219237,
219239,
219240,
219242,
},
["Hoja ennegrecida"] = {
219238,
},
["Doble de las Sombras"] = {
219243,
219244,
219245,
219251,
},
["Baldosa"] = {
219246,
251308,
251313,
272971,
},
["Mosaico"] = {
219250,
219262,
},
["Distracción costosa"] = {
219256,
},
["Engendrar diablillos"] = {
219258,
},
["Sobrecarga de Hielofuria"] = {
219271,
},
["Aura de yelmo"] = {
219273,
},
["Fijación de caos"] = {
219274,
},
["Hombro izquierdo"] = {
219276,
},
["Hombro derecho"] = {
219277,
},
["¡Armado!"] = {
219279,
233239,
},
["Iniciar conversación de gesta"] = {
219280,
},
["Promesa de calamidad"] = {
219292,
},
["Meta alcanzada"] = {
219295,
225461,
230336,
251307,
},
["No conseguido"] = {
219296,
251312,
},
["Cuidador armado"] = {
219298,
},
["Explosión trasera"] = {
219299,
},
["Ladrones"] = {
219300,
219301,
219302,
},
["Bandidos Defias"] = {
219303,
219304,
219305,
},
["Ojos arriba"] = {
219306,
219315,
},
["Carga con voluntad de hierro"] = {
219307,
},
["Actualización de objetivo Velen"] = {
219309,
},
["Taran Zhu invocado recientemente"] = {
219311,
},
["Misil de aura de yelmo"] = {
219312,
},
["Crear cargamento - Tropa - Pícaro - Ladrones defias"] = {
219313,
},
["Construir tropa - Pícaro - Ladrones defias"] = {
219314,
},
["Misil de aura de hombro izquierdo"] = {
219317,
},
["Misil de aura de hombro derecho"] = {
219318,
},
["Duelistas"] = {
219319,
219320,
219321,
},
["Piratas"] = {
219322,
219324,
219326,
},
["Crear cargamento - Tropa - Pícaro - Duelistas"] = {
219330,
},
["Construir tropa - Pícaro - Duelistas"] = {
219332,
},
["Bajo la mesa"] = {
219337,
},
["Teletransporte: Bastión de Baradin"] = {
219338,
},
["Zurriago"] = {
219339,
},
["Rayo de escarcha vil"] = {
219341,
},
["Campo de infierno de balas"] = {
219342,
},
["7.0 - Class Hall - All - Armaments"] = {
219343,
},
["Rechinador de huesos"] = {
219346,
219347,
},
["Pulverizador corrosivo"] = {
219349,
},
["Telarañas cáusticas"] = {
219364,
219366,
},
["Instinto materno"] = {
219370,
},
["Bola de arañas"] = {
219374,
},
["Bola arácnida"] = {
219375,
},
["Llamada a las águilas"] = {
219376,
219377,
219380,
},
["Visual de Ojo de Dalaran"] = {
219391,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
