local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "esMX" then return end

local spells = {
["Salto"] = {
44324,
47018,
71809,
71811,
72431,
81973,
81976,
81982,
82929,
86215,
86859,
101083,
101517,
101527,
101528,
102337,
107214,
109070,
116572,
143448,
143942,
143950,
143952,
148845,
148878,
148879,
148880,
148882,
148887,
149418,
149419,
154052,
164103,
168479,
178262,
197622,
198211,
203329,
213699,
213701,
218584,
220985,
229445,
238661,
238662,
240709,
240710,
246042,
248225,
253244,
253246,
256122,
259579,
259580,
259708,
259709,
261000,
261027,
267058,
267059,
267380,
268761,
268767,
268775,
268777,
271273,
274924,
278920,
283614,
285736,
286010,
286057,
286058,
294448,
295952,
297198,
297199,
297200,
297210,
300476,
300486,
305089,
306313,
319597,
319598,
320671,
321049,
321113,
323521,
326590,
327390,
327577,
327731,
327732,
328591,
330398,
333835,
337445,
338022,
338712,
339420,
339963,
343932,
344415,
346160,
347550,
348277,
348517,
348530,
370165,
370333,
372020,
386569,
392299,
392300,
397493,
397500,
399701,
399702,
399748,
405378,
405474,
406259,
417557,
419202,
421570,
423433,
425692,
426189,
426191,
426194,
427316,
427933,
427934,
427945,
427963,
429198,
429281,
429282,
430573,
431613,
431862,
433234,
441302,
443079,
449881,
457187,
468792,
472675,
472676,
472677,
472678,
1220716,
1227686,
1247082,
1247130,
1256899,
1256900,
1256901,
1256914,
1257818,
1257819,
1257820,
1257821,
1258158,
1258169,
1258170,
1258171,
1258172,
1290318,
1290320,
},
["Energía pura Pasivo"] = {
44326,
},
["Realimentación de energía"] = {
44328,
44335,
44339,
},
["Fel Crystal Dummy"] = {
44329,
},
["Asiento de Excelsior"] = {
44330,
},
["Rocas sueltas"] = {
44331,
},
["Juerguista de la Fiesta de la Cerveza: enano macho"] = {
44337,
},
["Juerguista de la Fiesta de la Cerveza: enano hembra"] = {
44338,
},
["Estado Arcano"] = {
44347,
},
["Random Rush Periodic"] = {
44350,
},
["Kyle Radue Taxi"] = {
44351,
},
["Fel Crystal Visual"] = {
44355,
},
["Bajar de carnero: misión"] = {
44358,
},
["Carcaj de mil plumas"] = {
44359,
},
["Aura de fusta para carreras"] = {
44360,
},
["¡Enfréntate a mí!"] = {
44361,
},
["Face StringID - Facing Bunny"] = {
44362,
225923,
},
["Alimentar a falcón de roca"] = {
44363,
},
["Cebo de falcón de roca"] = {
44364,
},
["Howling Fjord - Quest - Predator Dummy - LAB"] = {
44365,
},
["Howling Fjord - Quest - Predator Dummy Periodic"] = {
44366,
},
["Predator Pursuit Dummy"] = {
44367,
},
["Brewfest - Daily - Relay Race Accept - QUEST - DND"] = {
44368,
},
["Paquidermo rosa tamaño pinta"] = {
44369,
},
["Llamada de elekk rosa"] = {
44370,
},
["Brewfest Setup Crew - Dwarf"] = {
44372,
},
["Fel Crystal Cosmetic"] = {
44374,
},
["Influencia de vástago"] = {
44375,
},
["Soltar bengala"] = {
44381,
},
["Disparo de cañón de Fuego"] = {
44382,
},
["Aura de aviso de gigante de tormenta"] = {
44385,
},
["Sonido de aviso de gigante de tormenta"] = {
44386,
},
["Emboscada Desuelladragones"] = {
44387,
},
["Robot de reparación de campo 110G"] = {
44389,
44391,
},
["Explosión de disparo de fuego"] = {
44392,
},
["Infusión de energía"] = {
44406,
467068,
467098,
},
["Jinete decapitado – Barrica de agua recién despojada"] = {
44410,
},
["Haz de cubo"] = {
44411,
},
["Desmayo"] = {
44415,
46025,
86673,
86788,
86825,
91202,
109672,
118261,
134112,
251597,
251598,
251600,
370638,
370641,
400224,
400225,
410812,
410813,
},
["Hurgar"] = {
44422,
270119,
304621,
307070,
384145,
391032,
391034,
430471,
440549,
469257,
473996,
473997,
1234109,
1235128,
1239352,
1239394,
},
["Planear"] = {
44423,
50024,
50325,
54170,
56712,
98027,
99321,
100957,
266954,
267153,
283677,
358731,
358733,
358734,
358735,
358736,
369733,
465733,
471217,
1258009,
1266494,
1267209,
},
["Escapar"] = {
44424,
144481,
144509,
174631,
234559,
320359,
373985,
397704,
399304,
400134,
423809,
428451,
428454,
428458,
432012,
1254830,
},
["Tromba Arcana"] = {
44425,
50273,
50804,
56397,
58456,
59248,
59381,
63934,
64599,
64607,
65799,
74374,
76589,
81013,
87845,
90550,
91622,
93661,
105328,
106723,
133123,
140539,
145437,
146761,
159338,
159339,
163151,
166604,
166617,
170365,
178023,
178024,
178025,
178026,
180739,
183108,
189358,
194548,
199751,
203767,
209106,
210478,
215999,
216901,
216903,
216904,
216906,
224564,
226731,
227662,
228700,
},
["¡Explosión zombi!"] = {
44426,
56528,
322781,
},
["Lunar Festival Cluster Credit Marker"] = {
44429,
},
["Lunar Festival Rocket Credit Marker"] = {
44430,
},
["Estado terrestre de cubo"] = {
44432,
},
["Fregonas y cubos"] = {
44433,
},
["Deflagración de cubo"] = {
44434,
},
["Jabón: pirata del Mar del Norte borracho lanza botella"] = {
44435,
},
["Huevo recogido"] = {
44437,
},
["Sopa de colmipala"] = {
44438,
},
["Pyroblast Clearcasting Driver"] = {
44448,
},
["Peces de arrecife ricos"] = {
44454,
},
["The Way to His Heart...: Character Script Effect Reverse Cast"] = {
44455,
},
["The Way to His Heart...: Summon Attracted Reef Bull"] = {
44456,
},
["Hozzer se alimenta"] = {
44458,
},
["Amor verdadero"] = {
44460,
228233,
},
["The Way to His Heart...: Cast Quest Complete on Master"] = {
44462,
},
["The Way to His Heart...: Quest Complete"] = {
44463,
},
["Ensamblaje Runaférrea"] = {
44464,
44465,
44553,
44554,
44564,
44565,
44602,
44603,
44685,
49984,
49985,
49986,
49988,
49989,
49990,
49991,
49992,
},
["Summon Nether Energy Cube (Ground)"] = {
44466,
},
["Poción de recuperación de buceador"] = {
44467,
},
["Impacto en el suelo de Nube de polvo"] = {
44468,
283149,
427193,
},
["Reina Inquinoda: haz de alma"] = {
44473,
},
["Campo de atenuación de magia"] = {
44475,
456680,
},
["Lanzamiento de guja"] = {
44478,
46028,
49481,
66456,
67034,
77743,
214162,
225945,
255423,
272037,
272038,
279721,
279722,
280460,
282853,
282854,
420746,
1215168,
},
["Sello de cólera"] = {
44480,
44481,
45095,
45096,
46030,
46031,
386901,
386905,
386911,
},
["Sentencia de cólera"] = {
44482,
45337,
46033,
},
["Salud poderosa"] = {
44492,
},
["Salto con cohete"] = {
44498,
44608,
44626,
44687,
48030,
69070,
142512,
143312,
168363,
177632,
177633,
185366,
257764,
326799,
326804,
408034,
465996,
1216202,
1221050,
},
["Iron Rune Construct Credit 01"] = {
44499,
},
["Holiday - Brewfest - Daily - Relay Race - Create Tickets - DND"] = {
44501,
},
["Iron Rune Construct Flight Visual"] = {
44502,
},
["Bola de Fuego desdichada"] = {
44503,
},
["Descarga de Escarcha desdichada"] = {
44504,
},
["Beber infusión vil"] = {
44505,
},
["Recolector"] = {
44506,
44507,
},
["Versatilidad excepcional"] = {
44510,
74231,
74237,
},
["Escuela de hechizos"] = {
44511,
},
["Crear lingotes de Hierro Negro"] = {
44512,
},
["Asalto superior"] = {
44513,
44575,
60763,
272432,
403573,
403612,
403734,
403787,
},
["Invocar diablillo Filosol"] = {
44517,
48320,
},
["Armadura vil"] = {
44520,
44977,
79954,
104938,
165735,
386124,
387846,
387847,
418611,
1257302,
},
["Preparación"] = {
44521,
1277933,
1300670,
},
["Rompehielo"] = {
44524,
44525,
392950,
1285778,
},
["Hate Monster (Spar) (30 sec)"] = {
44526,
},
["Entereza superior"] = {
44528,
},
["Puñalada desdichada"] = {
44533,
},
["Golpe desdichado"] = {
44534,
},
["Relámpagos viles"] = {
44536,
44537,
46048,
46049,
46478,
46479,
46480,
66528,
67888,
102361,
180262,
181266,
183271,
183272,
183273,
184436,
184439,
185127,
193738,
193739,
193740,
218338,
218940,
229121,
229122,
},
["Alcohol Hierro Negro"] = {
44540,
},
["Poached"] = {
44541,
},
["Descenso en picado de águila"] = {
44542,
44732,
97315,
},
["Dedos de Escarcha"] = {
44544,
112965,
126084,
},
["Abrazo letal"] = {
44547,
},
["Recopilar datos"] = {
44550,
44610,
},
["Collect Data Credit"] = {
44551,
44611,
},
["Intelecto excepcional"] = {
44555,
},
["Engaño"] = {
44562,
44609,
166878,
202755,
202757,
},
["Bluff Quest Credit"] = {
44563,
44569,
},
["Fel Energy Cosmetic"] = {
44574,
},
["Resguardo de vida"] = {
44576,
44578,
},
["Poder menor"] = {
44582,
},
["Vitalidad superior"] = {
44584,
},
["Armadura excepcional"] = {
44588,
},
["Esquivar excelente"] = {
44591,
74229,
},
["Poder con hechizos excepcional"] = {
44592,
44629,
},
["Finiquiplaga"] = {
44595,
1226491,
1239184,
1239197,
1239201,
1239205,
1259089,
},
["Inyectar veneno"] = {
44599,
46046,
237254,
},
["Veneno inyectado"] = {
44600,
46047,
},
["Brewfest - Relay Race - Intro - Assign Kill Credit"] = {
44601,
},
["Encantamiento de celeridad con hechizos"] = {
44604,
},
["Celeridad con hechizos"] = {
44605,
},
["Reventar superior"] = {
44612,
},
["Caminante del hielo"] = {
44615,
60623,
},
["Control de vuelo"] = {
44617,
44618,
44619,
44620,
44641,
44642,
},
["Matagigantes"] = {
44621,
},
["Superestadísticas"] = {
44623,
},
["Super estadísticas"] = {
44624,
114524,
},
["Armero"] = {
44625,
},
["+4 Todas las estadísticas"] = {
44627,
},
["Salvajismo superior"] = {
44630,
},
["Agilidad excepcional"] = {
44633,
},
["Poder con hechizos superior"] = {
44635,
62948,
},
["Reputación e idioma"] = {
44643,
},
["Aura Runaférrea"] = {
44652,
44653,
},
["Elekk Dispersion Ray - Kill Credit"] = {
44654,
},
["Reno volador"] = {
44655,
44824,
44825,
44827,
},
["Investigación de enano férreo"] = {
44656,
},
["Destruir todos los espíritus"] = {
44659,
},
["KalecgosTransform into Kalec"] = {
44670,
},
["Camera Shake (No Sound)"] = {
44681,
136286,
136289,
},
["Delicate Sound of Thunder Credit"] = {
44682,
},
["Despegar"] = {
44686,
61516,
98737,
139021,
139022,
169803,
301177,
},
["Fallo del sistema"] = {
44688,
44741,
88853,
},
["Relay Race Accept Hidden Debuff - DND"] = {
44689,
},
["Cebo de Sobrecarga eléctrica"] = {
44735,
},
["Efecto de Salto con cohete"] = {
44737,
},
["Headless Horseman Shade Duration (DND)"] = {
44738,
},
["Coloca estandarte de Kael"] = {
44740,
},
["Hallow's End Candy, Female (DND)"] = {
44742,
},
["Hallow's End Candy, Male (DND)"] = {
44743,
},
["Tractor de cristal"] = {
44749,
},
["Transform Visual (Large)"] = {
44750,
},
["Dragon Skull Test"] = {
44754,
},
["Copos de nieve"] = {
44755,
},
["Camera Shake - Med"] = {
44762,
166769,
},
["Refuerzos de guantes"] = {
44769,
44770,
},
["Vertex Color Yellow"] = {
44772,
284282,
},
["Vertex Dark Red"] = {
44773,
},
["Vertex Color Brown"] = {
44774,
},
["Invocar súper protodraco"] = {
44775,
},
["Relámpago de muerte"] = {
44776,
},
["Silencioso pero mortal"] = {
44777,
},
["Prisión de Isuldof"] = {
44778,
},
["Aura de Korf"] = {
44784,
},
["Fengir's Aura"] = {
44785,
},
["Rodin's Aura"] = {
44786,
},
["Rodin's Lightning Bolt (Head)"] = {
44787,
},
["Rodin's Lightning Bolt (Chest)"] = {
44788,
},
["Rodin's Lightning Bolt (L. Hand)"] = {
44789,
},
["Rodin's Lightning Bolt (Base)"] = {
44790,
},
["Rodin's Lightning Bolt (R. Hand)"] = {
44791,
},
["Llamada de los Kvaldir"] = {
44792,
},
["Diamante de fuego celeste caótico"] = {
44794,
},
["+3% de efecto crítico"] = {
44797,
},
["Lanzar pelota"] = {
44798,
376310,
388323,
396322,
408121,
465265,
465274,
465277,
465301,
465306,
465308,
473390,
1276702,
1277120,
1277128,
},
["Demonic Visual"] = {
44800,
},
["Invisibilidad espectral"] = {
44801,
},
["General Trigger 7 Cone"] = {
44804,
},
["Ira enloquecida"] = {
44806,
44807,
},
["Haz de cristal verde"] = {
44808,
},
["Reino espectral"] = {
44811,
44845,
44852,
46021,
},
["Consumir carnero"] = {
44812,
},
["Comiendo"] = {
44813,
87351,
161715,
215357,
217242,
255474,
255477,
255481,
255778,
255779,
255859,
256394,
263160,
263834,
265362,
267585,
267840,
269655,
270678,
272045,
274636,
274639,
295751,
311325,
315112,
333793,
344208,
405450,
411802,
411803,
416237,
427853,
427856,
444653,
455289,
1309724,
},
["El corazón congelado de Isuldof"] = {
44814,
},
["Lanzar pase rápido"] = {
44817,
},
["Atrapar pase rápido"] = {
44818,
},
["Hate Monster (Spar Buddy) (>30% Health)"] = {
44819,
},
["Hate Monster (Spar) (<30%)"] = {
44820,
},
["La pelota rebota en el jugador"] = {
44821,
},
["Furia de la Tormenta"] = {
44826,
55461,
55462,
56277,
76232,
88132,
95723,
204450,
255740,
},
["Autocrecimiento"] = {
44834,
62559,
77354,
139217,
179049,
},
["Interrumpir Amputar"] = {
44835,
},
["Tumbling"] = {
44848,
170942,
170947,
},
["Snowball Snag"] = {
44849,
},
["Autocrecimiento+Acelerón"] = {
44850,
69020,
},
["Crecimiento apresurado"] = {
44851,
},
["Fuera de fase"] = {
44855,
},
["Dispositivo de fase de Bash'ir"] = {
44856,
},
["Snowball Spray"] = {
44857,
},
["Canal de sangre vil"] = {
44864,
46319,
65427,
},
["Explosión espectral"] = {
44866,
44869,
46648,
246442,
},
["Extenuación espectral"] = {
44867,
},
["Haz de maestro de portal de arúspices"] = {
44868,
},
["Efecto de portal: Isla Fuente del Sol"] = {
44870,
},
["Célula de maná de Isla Fuente del Sol al haz de portal"] = {
44871,
},
["Círculo de llamas"] = {
44873,
44874,
46842,
74796,
},
["Completar captura de raptor"] = {
44875,
},
["Force Cast - Portal Effect: Sunwell Isle"] = {
44876,
},
["Maestro de centella viva"] = {
44877,
},
["Centella viva"] = {
44879,
},
["Living Flare Cosmetic"] = {
44880,
},
["Embelesar devastador"] = {
44881,
},
["Estado del encantamiento de devastador Rajaespina"] = {
44882,
},
["Encapsular"] = {
44883,
45063,
45661,
45662,
45665,
},
["Summon Felblaze Pre-visual"] = {
44885,
46350,
},
["Bastón de la Furia de la Tormenta"] = {
44886,
},
["Lluvia"] = {
44933,
235781,
252154,
381489,
},
["Sunwell Portal Quests Flag"] = {
44934,
},
["Exponer raíz de Rajaespina"] = {
44935,
},
["Quest - Fel Siphon Dummy"] = {
44936,
},
["Succión vil"] = {
44937,
133588,
212673,
217104,
220144,
240952,
1289901,
},
["Asalto con rocas"] = {
44938,
44946,
44965,
44966,
58858,
},
["Asalto con cañones"] = {
44939,
45008,
52541,
},
["[DNT] Lovely Fireworks"] = {
44940,
},
["Invocar raíz de Rajaespina"] = {
44941,
},
["Dejar bandera pirata"] = {
44942,
},
["Quest - Living Flare - Unstable"] = {
44943,
},
["Erupción vil"] = {
44944,
197579,
211881,
218621,
223800,
223801,
225084,
225238,
225256,
225258,
225266,
225267,
228896,
228903,
228904,
228905,
230120,
230123,
234346,
238492,
240361,
240494,
241555,
250903,
250906,
251748,
251749,
251750,
314340,
1218093,
1294766,
},
["Figura desapareciendo"] = {
44945,
},
["Quest - Living Flare - Credit"] = {
44947,
},
["Quest - Living Flare Detonator"] = {
44948,
},
["Torbellino de mano izquierda"] = {
44949,
199851,
347362,
385234,
},
["Ropa de invierno verde"] = {
44950,
},
["Botas de invierno"] = {
44953,
},
["Ropa de invierno roja"] = {
44958,
},
["Haz ligador de almas"] = {
44963,
},
["Lanzar asalto con roca"] = {
44967,
},
["Quest - Sunwell Daily - Crystal Ward Credit"] = {
44969,
},
["Refuerzo para armadura de pellejo nudoso grueso"] = {
44970,
},
["Celeridad con arco legendaria"] = {
44972,
},
["Activar resguardo de cristal"] = {
44981,
},
["Capacitador roto"] = {
44986,
},
["Descarga de capacitador"] = {
44993,
52494,
136668,
295168,
295169,
295170,
295182,
295183,
295225,
295226,
295228,
295229,
295396,
295397,
295398,
295399,
299102,
300606,
314684,
1215417,
},
["Autoreparación"] = {
44994,
64383,
},
["Transformar avizor"] = {
44997,
},
["Autolesión"] = {
44998,
},
["Invocar avizor transformado"] = {
44999,
},
["Efecto de Reparar"] = {
45000,
},
["Marcar avizor transformado"] = {
45005,
},
["Converted Sentry Credit"] = {
45009,
},
["Explosión de resguardo"] = {
45012,
45076,
},
["Gran asalto con pistolas"] = {
45013,
},
["Sobrecarga de capacitador"] = {
45014,
},
["Bebida de vacaciones"] = {
45019,
45020,
},
["Sidra de manzana caliente"] = {
45022,
},
["Consunción vil"] = {
45023,
222958,
223056,
223064,
},
["Golpe corruptor"] = {
45029,
},
["Empalar emisario"] = {
45030,
},
["Maldición de agonía ilimitada"] = {
45032,
45034,
45050,
45083,
45084,
45085,
},
["Transformación abisal"] = {
45033,
},
["Crear copos de nieve"] = {
45036,
},
["Teletransportador de la Legión"] = {
45038,
418557,
},
["Trance de batalla"] = {
45040,
148561,
213857,
213858,
280748,
342139,
1262232,
1262233,
1279777,
},
["Perspicacia en combate"] = {
45041,
74002,
},
["Círculo de poder"] = {
45042,
45043,
161333,
161547,
},
["Poder ilimitado"] = {
45044,
},
["Cebo de asalto con cañón grande"] = {
45045,
},
["Llamas de la fatalidad"] = {
45046,
},
["Poción de alquimista loco"] = {
45051,
45061,
},
["Desdén"] = {
45053,
45354,
332585,
355236,
355238,
355240,
},
["Aumentar dolor"] = {
45054,
},
["HolidayRobot Faction Override"] = {
45056,
},
["Maniobras evasivas"] = {
45057,
45058,
50240,
74160,
373549,
377067,
457533,
1251526,
},
["Vasija de los naaru"] = {
45059,
45064,
},
["Felblaze Visual"] = {
45068,
},
["Invocar llamarada vil"] = {
45069,
},
["Botín de Sorlof"] = {
45070,
},
["Quest - Sunwell Daily - Dead Scar Bombing Run"] = {
45071,
},
["Cargas Arcanas"] = {
45072,
},
["Esporiélago diminuto"] = {
45082,
},
["Exalted Shattered Sun Offensive Aura Effect"] = {
45086,
},
["Exalted Shattered Sun Offensive Aura"] = {
45087,
},
["Emissary of Hate Credit"] = {
45088,
},
["Emissary of Despair Credit"] = {
45089,
},
["Emissary of Dread Credit"] = {
45090,
},
["Faction, Spar"] = {
45091,
},
["Sombrilla romántica"] = {
45093,
},
["Picnic romántico"] = {
45094,
45102,
45123,
},
["Cartera de peletero"] = {
45100,
},
["Flecha llameante"] = {
45101,
54381,
54897,
55417,
74944,
82708,
99058,
111700,
111717,
111761,
120512,
120524,
126304,
128913,
135650,
164499,
167230,
167699,
224682,
224683,
224684,
254374,
254734,
1225864,
1225865,
1226280,
1226281,
1226621,
},
["Holiday - Love is in the Air - Romantic Picnic Meal Periodic"] = {
45103,
},
["Justa"] = {
45105,
271723,
},
["Showdown: Goc Kill Credit"] = {
45106,
},
["Orbe de control múrloc"] = {
45109,
},
["Esclavo Branquia Verde liberado"] = {
45110,
},
["Quest - Sunwell Daily - Ship Bombing Run"] = {
45113,
},
["Holiday - Love is in the Air - Romantic Picnic Meal Particle"] = {
45114,
},
["Quest - Sunwell Daily - Ship Bombing Run Bomb"] = {
45115,
},
["Bolsa de muchos pellejos"] = {
45117,
},
["Holiday - Love is in the Air - Romantic Picnic Near Basket Check"] = {
45119,
},
["Holiday - Love is in the Air - Romantic Picnic Meal Eat Visual"] = {
45120,
},
["Holiday - Love is in the Air - Romantic Picnic Drink Visual"] = {
45121,
},
["Buscando el amor"] = {
45124,
61738,
},
["Gallina cohete"] = {
45125,
45202,
45252,
45255,
},
["Cometa de dragón"] = {
45127,
266210,
},
["Lanzar zepelín de papel"] = {
45129,
65349,
65351,
65357,
},
["Impacto de lanzar aviónd e papel, zepelín"] = {
45130,
65350,
},
["Crear avión de papel, zepelín"] = {
45131,
},
["Lanzar girocóptero de papel"] = {
45133,
},
["Impacto de lanzar avión de papel, girocóptero"] = {
45134,
},
["Crear avión de papel, girocóptero"] = {
45135,
},
["Crear avión de papel"] = {
45136,
},
["Limpiar armamento de Ata'mal"] = {
45149,
},
["Tajo meteórico"] = {
45150,
88942,
217949,
233484,
},
["[DNT] Firework"] = {
45152,
},
["Lanzar fuegos artificiales"] = {
45153,
104856,
107781,
107782,
107790,
111312,
130734,
336211,
469308,
},
["Quest - Lose All Hit"] = {
45173,
},
["Cerdo de oro"] = {
45174,
},
["Cerdo de plata"] = {
45175,
},
["Muerte burlada"] = {
45181,
},
["Burlando a la muerte"] = {
45182,
},
["Ataque Hojalba"] = {
45187,
45188,
45189,
},
["Campo de muestra de línea Ley"] = {
45191,
},
["Hilo de cometa"] = {
45192,
149049,
},
["Invocar dracohalcón"] = {
45193,
270965,
270967,
270968,
},
["Kite - Lightning Strike Kite Aura"] = {
45197,
},
["¡Clóname!"] = {
45204,
126240,
188600,
282453,
321748,
434650,
1223732,
},
["Copiar arma de mano izquierda"] = {
45205,
45206,
149319,
216225,
},
["Upper Deck - Kite - Lightning Periodic Aura"] = {
45207,
},
["Summon Lightning Bunny"] = {
45208,
},
[".Kite - Lightning Strike Player"] = {
45209,
},
["Trigger 000 (If Summoned Only)"] = {
45211,
},
["Nube de muerte de Brutallus"] = {
45212,
},
["Lightning Stormcloud Visual"] = {
45213,
},
["Destrozar el sol"] = {
45215,
},
["Ritual de poder"] = {
45217,
45218,
},
["Haz de puerta"] = {
45221,
},
["Zul'Aman Object Visual"] = {
45222,
},
["Golpear el gong"] = {
45225,
45226,
},
["Lluvia de meteoritos abisal"] = {
45227,
},
["Pirogénica"] = {
45230,
76158,
76159,
216259,
218637,
248757,
387095,
387096,
},
["Voluntad centrada"] = {
45242,
45243,
426401,
},
["Hojas de las Sombras"] = {
45248,
121471,
},
["Kite -Sky Lightning Strike Kite Aura"] = {
45251,
},
["Summon Sky Lightning Bunny"] = {
45253,
},
["Arremetida desconcertante"] = {
45256,
216246,
216247,
216270,
218262,
},
["Karazhan - Chess - Kill Chest Bunny"] = {
45259,
},
["Karazhan - Chess - Force Player to Kill Bunny"] = {
45260,
},
["Shadow Image Visual"] = {
45263,
},
["Cleaver Bmrglbrm's Whale Dissection"] = {
45264,
},
["Static Disruption Visual"] = {
45265,
61914,
},
["Robot cohete"] = {
45266,
407464,
},
["Enfoque de robot cohete"] = {
45267,
407465,
},
["Caracola del Rey vacía"] = {
45274,
},
["Tiene antorcha llameante"] = {
45275,
},
["Antorcha aterriza"] = {
45277,
},
["Traje de muda del rey Mrgl-Mrgl"] = {
45278,
},
["Winterfin Tadpole Cage Opened - Player Cast"] = {
45279,
444096,
},
["Dar antorcha (sin misil)"] = {
45280,
},
["Sobrecarga de Descarga de relámpagos"] = {
45284,
214816,
290405,
290406,
429711,
},
["Sobrecarga de Cadena de relámpagos"] = {
45297,
218558,
290415,
290417,
429654,
},
["Borean Tundra - Valiance Keep Flavor - Queue Global Ping"] = {
45307,
},
["Anclar aquí"] = {
45313,
178822,
1217871,
},
["Antorcha: crear antorcha"] = {
45314,
},
["Surrender... Not!: Cancel Disguise Aura"] = {
45316,
},
["10% pérdida de durabilidad"] = {
45317,
},
["Niebla de los kualdir"] = {
45319,
},
["¡Te has vuelto a infectar!"] = {
45320,
},
["Devolver artefacto vrykul"] = {
45323,
},
["Imbuir con entendimiento"] = {
45324,
},
["Inmovilización"] = {
45334,
},
["Armadura pesada de tonque"] = {
45335,
},
["Sobrecarga eléctrica"] = {
45336,
52341,
52492,
59038,
78999,
391967,
394890,
},
["Inciter Trigger Threat Trigger"] = {
45339,
},
["Aura de Llama oscura"] = {
45343,
47300,
},
["Winterfin Tadpole Cage Opened - Cage Cast"] = {
45344,
},
["Llama oscura"] = {
45345,
},
["Tocado por la oscuridad"] = {
45347,
},
["Tocado por las llamas"] = {
45348,
46080,
184924,
185229,
199197,
244054,
453699,
},
["Quest - Sunwell Daily - Ship Bombing Run Return"] = {
45353,
},
["Item - T7 Melee Trinket Base"] = {
45355,
},
["Inscripción"] = {
45357,
45358,
45359,
45360,
45361,
45363,
86008,
90441,
110417,
113011,
158748,
195115,
264494,
264495,
},
["Escupir fuego"] = {
45369,
128443,
376399,
390984,
392279,
407389,
407390,
407391,
},
["Transformación de Lady Liadrin"] = {
45372,
},
["Baya de sangre"] = {
45373,
45374,
},
["Aprendiz escriba"] = {
45375,
},
["Oficial escriba"] = {
45376,
},
["Experto escriba"] = {
45377,
},
["Artesano escriba"] = {
45378,
},
["Maestro escriba"] = {
45379,
},
["Gran maestro escriba"] = {
45380,
},
["Pluma de plata"] = {
45381,
},
["Pergamino de aguante"] = {
45382,
},
["Respirar fuego del Festival"] = {
45385,
},
["Demonic Vapor Spawn Trigger"] = {
45388,
},
["Demonic Vapor Beam Visual"] = {
45389,
},
["Ribbon Pole Dancer Check Aura"] = {
45390,
},
["Invocar vapor demoníaco"] = {
45391,
45392,
45410,
},
["Revestimiento de armas bendito"] = {
45395,
},
["Revestimiento de armas recto"] = {
45397,
},
["Demonic Vapor Trail Periodic"] = {
45399,
},
["Invocar muerto llameante"] = {
45400,
},
["Rectitud"] = {
45401,
},
["Vapor demoníaco"] = {
45402,
46931,
},
["Bienaventuranza"] = {
45403,
},
["Despachurrar con el pie"] = {
45404,
},
["Ribbon Pole Dancer Check"] = {
45405,
},
["Holiday - Midsummer, Ribbon Pole Periodic Visual"] = {
45406,
},
["Reveler - Applause/Cheer"] = {
45407,
},
["Reveler Response - Applause/Cheer"] = {
45409,
},
["Vapor demoníaco periódico"] = {
45411,
},
["Calcular lecturas sísmicas"] = {
45414,
},
["Muerto llameante Pasivo"] = {
45415,
},
["Pies de llamas"] = {
45416,
},
["Ducha de flores de verano"] = {
45417,
},
["Danza del Fuego"] = {
45418,
66212,
},
["Envoltura de telarañas Nerub'ar"] = {
45419,
},
["Ribbon Pole Fire Spiral Visual"] = {
45421,
},
["Summon Ribbon Pole Fire Spiral Visual"] = {
45422,
},
["Invocar blandón de llamas bailarinas"] = {
45423,
},
["Blandón de llamas bailarinas"] = {
45426,
},
["Baile de blandones"] = {
45427,
408393,
},
["Perspicacia Arcana"] = {
45431,
},
["Resguardo de la Luz"] = {
45432,
},
["Apaga a pisotones la fogata"] = {
45437,
},
["Apertura de Prisión Arcana"] = {
45441,
},
["Despellejar alma"] = {
45442,
47106,
50319,
230367,
306225,
306228,
306311,
306315,
306319,
328414,
358079,
},
["Apaga a pisotones la fogata, evento"] = {
45443,
},
["Bendición de fogata"] = {
45444,
46366,
},
["Invocar prisionero Arcano"] = {
45446,
45448,
},
["Player Force-Cast Summon Arcane Prisoner"] = {
45447,
},
["Rescatar prisionero Arcano"] = {
45449,
},
["Bandera Grito de Guerra"] = {
45450,
168531,
},
["Cosmetic Hearthstone"] = {
45451,
75128,
83889,
101188,
181040,
},
["Arcane Prisoner Kill Credit"] = {
45456,
},
["Holiday - Midsummer, Stamp Out Bonfire, Quest Complete"] = {
45458,
},
["Fire Channel Visual"] = {
45461,
},
["Canal de cazador de magos"] = {
45465,
},
["Golpe letal"] = {
45470,
49998,
53639,
71489,
196752,
278223,
282160,
282751,
283525,
283526,
290550,
295906,
},
["[PH] Holiday - Midsummer - Spike - Shake"] = {
45473,
},
["Antorcha de Puñofuria"] = {
45474,
},
["[PH] Holiday - Midsummer - Spike - Summon"] = {
45475,
},
["[PH] Holiday - Midsummer - Defense"] = {
45476,
},
["Salvación de luz"] = {
45478,
},
["Cólera de luz"] = {
45479,
207946,
207947,
207948,
208011,
208039,
214858,
215795,
219016,
219017,
219070,
219088,
},
["Fuerza de luz"] = {
45480,
},
["Collar de taumaturgo exaltado con La Fuente del Sol"] = {
45481,
46569,
},
["Collar cuerpo a cuerpo de exaltado con La Fuente del Sol"] = {
45482,
},
["Collar de tanque exaltado con Fuente del Sol"] = {
45483,
},
["Collar de sanador exaltado con La Fuente del Sol"] = {
45484,
},
["Agarrar pasajero"] = {
45485,
61178,
98869,
139012,
139715,
177133,
178405,
193710,
},
["Ráfaga de huevos"] = {
45490,
},
["Rayo morado necrótico"] = {
45491,
47848,
145872,
},
["Web Beam"] = {
45497,
66325,
69887,
69986,
210550,
},
["Explosión de carga de profundidad de seforio"] = {
45502,
},
["Colocación de carga de profundidad de seforio"] = {
45503,
},
["Liberar espíritu de Kashala"] = {
45504,
},
["Nerub'ar Sinkhole Credit (SW)"] = {
45505,
45506,
},
["Nerub'ar Sinkhole Credit (SE)"] = {
45507,
45508,
},
["Nerub'ar Sinkhole Credit (NW)"] = {
45509,
45510,
},
["Nerub'ar Sinkhole Credit (NE)"] = {
45511,
45512,
},
["Guerrero Grito de Guerra liberado"] = {
45514,
},
["Nerub'ar Web Random Unit"] = {
45515,
45516,
45534,
45535,
},
["Grito de orden"] = {
45517,
78823,
79733,
80983,
82061,
165750,
225998,
277466,
1295671,
},
["Dispel Freed Soldier Debuff"] = {
45522,
},
["Freed Soldier Debuff"] = {
45523,
},
["Mago Grito de Guerra liberado"] = {
45526,
},
["Chamán Grito de Guerra liberado"] = {
45527,
},
["Infección Nerub'ar"] = {
45530,
},
["Escalofrío devorador"] = {
45531,
},
["Liberar a peón Grito de Guerra"] = {
45532,
},
["Completar ritual del ancestro"] = {
45536,
},
["Cosmetic - Lightning Beam Channel"] = {
45537,
},
["Venda de tejido de Escarcha"] = {
45545,
},
["Venda de tejido de Escarcha gruesa"] = {
45546,
},
["Estofado de orca suculento"] = {
45547,
},
["Comida de mamut"] = {
45549,
},
["Filete de colmipala"] = {
45550,
},
["Delicia de gusano"] = {
45551,
},
["Huargo asado"] = {
45552,
},
["Perritos de rinoceronte"] = {
45553,
},
["Gran festín"] = {
45554,
57301,
57337,
},
["Comida de megamamut"] = {
45555,
},
["Filete de colmipala tierno"] = {
45556,
},
["Hamburguesa de gusano especiada"] = {
45557,
},
["Huargo muy quemado"] = {
45558,
},
["Perritos de rinoceronte poderosos"] = {
45559,
},
["Aletarroca ahumado"] = {
45560,
},
["Escamahueso a la parrilla"] = {
45561,
},
["Gobio salteado"] = {
45562,
},
["Pez escorpión a la brasa"] = {
45563,
},
["Salmón ahumado"] = {
45564,
},
["Medusa pochada"] = {
45565,
},
["Colmillo escabechado"] = {
45566,
},
["Pez escorpión del norte pochado"] = {
45567,
},
["Salmón petardo"] = {
45568,
},
["Manta raya al horno"] = {
45569,
},
["Filete de manta imperial"] = {
45570,
},
["Medusa azul picante"] = {
45571,
},
["Tótem de Fuego de Magmoth"] = {
45575,
},
["Cosmetic - New Fire Beam Channel (Mouth)"] = {
45576,
},
["Encadenar espíritu"] = {
45581,
105302,
105304,
},
["Niebla de corrupción"] = {
45582,
45714,
45717,
45726,
45782,
46411,
},
["Lanzar granada gnómica"] = {
45583,
},
["Ametrallar"] = {
45585,
45633,
45635,
86140,
86143,
86144,
149871,
149964,
149965,
195462,
195465,
195467,
195486,
195491,
195495,
331387,
331388,
366223,
366224,
366279,
375319,
375689,
375690,
375691,
375768,
376609,
395421,
395423,
398944,
398945,
399044,
399045,
406110,
406705,
406706,
406784,
411732,
411733,
419181,
419182,
423738,
423739,
423741,
424095,
424124,
},
["Trigger Top Strafe"] = {
45586,
86139,
92751,
},
["Descarga de telarañas"] = {
45587,
45588,
431459,
431552,
431645,
434786,
443427,
449251,
449568,
451113,
457183,
457447,
458226,
},
["Caparazón de Ith'rix"] = {
45593,
},
["Primordial de Imperean"] = {
45594,
},
["Boiling Point: Churn On Health Range"] = {
45596,
},
["Boiling Point: Simmer On Health Range"] = {
45597,
},
["Boiling Point: Churn Kill Credit"] = {
45598,
},
["Boiling Point: Simmer Kill Credit"] = {
45599,
},
["Llamada de la alfombra"] = {
45600,
45601,
},
["Volar sobre alfombra mágica"] = {
45602,
45603,
},
["Cancelar Llamada de la alfombra"] = {
45604,
},
["Vision of Air: Kill Credit"] = {
45605,
},
["Fetiche de Kajanishu"] = {
45606,
},
["Kaganishu's Fetish Trigger"] = {
45607,
},
["Rayo de Necrópolis"] = {
45609,
45612,
45613,
45615,
},
["Polen"] = {
45610,
},
["Cadenas Arcanas"] = {
45611,
},
["Sudario de la Plaga"] = {
45614,
},
["Detectar jugador envuelto"] = {
45617,
},
["Trigger Middle Strafe"] = {
45622,
86138,
},
["Trigger Bottom Strafe"] = {
45623,
86136,
92750,
},
["Arcane Chains: Character Force Cast"] = {
45625,
},
["Arcane Chains: Summon Chained Mage Hunter"] = {
45626,
},
["Temple A Credit"] = {
45627,
},
["Temple B Credit"] = {
45628,
},
["Temple C Credit"] = {
45629,
},
["Cadenas Arcanas: dirigir cadenas"] = {
45630,
},
["Cosmetic - Enslave Chains Self"] = {
45631,
},
["Enslaved Arcane Chains: Character Force Cast"] = {
45632,
},
["Aguja neural"] = {
45634,
},
["Niebla de los Kvaldir"] = {
45636,
50203,
54119,
68085,
228967,
231190,
},
["Niebla marina"] = {
45637,
49907,
},
["Antorcha de malabarismos"] = {
45638,
},
["Quiebro"] = {
45639,
},
["Vile Like Fire!"] = {
45640,
},
["Flor de Fuego"] = {
45641,
45642,
},
["Cosmetic - Create Engineering Item"] = {
45643,
},
["Juggle Torch (Catch)"] = {
45644,
},
["Abduction: Quest Completion"] = {
45651,
},
["Dejar tótem de la sabia Aeire"] = {
45653,
},
["Purificar la caldera"] = {
45655,
},
["Cauldron Purification (Periodic)"] = {
45656,
},
["Oscuridad de mil almas"] = {
45657,
46605,
238999,
239112,
239129,
239216,
243949,
},
["Llamada de la niebla"] = {
45658,
66308,
145430,
209154,
},
["Lanzar antorcha OLD"] = {
45660,
},
["Géiser de peste"] = {
45663,
},
["Relámpagos de la Legión"] = {
45664,
191472,
},
["Prender cadáver"] = {
45667,
},
["Rayo reductor prototípico ultraavanzado de Ingeniosa"] = {
45668,
51912,
},
["Juggle Torch (Catch, Quest)"] = {
45671,
},
["Encogido"] = {
45672,
45675,
},
["¡Más grande!"] = {
45673,
45674,
1289455,
},
["Juggle Torch (Quest, Missed)"] = {
45676,
},
["Amarillo"] = {
45677,
45678,
243762,
261137,
},
["Polimorfia: Ingeniosa Piñonflojo"] = {
45683,
45684,
},
["Hah... : Magnataur On Death 2"] = {
45685,
},
["Hah... : Magnataur Kill Credit"] = {
45686,
},
["Juggle Torch (Quest, Missed, Explosion Visual)"] = {
45690,
},
["Hah... : Magnataur On Death 1"] = {
45691,
},
["Usar antorcha colmillarr"] = {
45692,
},
["Antorchas atrapadas"] = {
45693,
},
["Cerveza del capitán Rumsey"] = {
45694,
45695,
},
["Dar antorcha (sin misil, misión)"] = {
45696,
},
["Sedal de veraplata"] = {
45697,
},
["Llamas de fracaso"] = {
45699,
},
["Alzamiento del viejo marinero"] = {
45700,
},
["Impacto de aguja neural"] = {
45702,
},
["Llamada del viejo marinero"] = {
45703,
},
["Naked Caravan Guard - Master Transform"] = {
45713,
},
["Entrenamiento de lanzamiento de antorcha"] = {
45716,
},
["Entrenamiento exisotoso de lanzamiento de antorcha"] = {
45719,
46651,
},
["Tiene antorcha de entrenamiento"] = {
45722,
},
["¡Blandones golpeados!"] = {
45724,
},
["Mostrar globo de sangre"] = {
45727,
},
["Invocar flor de tierra"] = {
45728,
},
["Lanzar flor de tierra"] = {
45729,
},
["Anzuelo afilado"] = {
45731,
},
["Cadenas Arcanas: dirigir cadenas II"] = {
45735,
},
["Visión de Mootoo"] = {
45736,
},
["Dardo de llamas"] = {
45737,
45740,
45741,
},
["Abduction: Quest Complete (Force Cast)"] = {
45739,
},
["Plantar estandarte Grito de Guerra"] = {
45742,
},
["Supremacía de batalla"] = {
45743,
},
["It Was The Orcs, Honest!: Plant Banner Kill Credit"] = {
45744,
},
["Mini pistola Grito de Guerra"] = {
45745,
45747,
},
["Deflagración de Dardo de llamas"] = {
45746,
},
["Soltar mina terrestre Grito de Guerra"] = {
45749,
45751,
45752,
45753,
45754,
45755,
45756,
45757,
},
["Barrera de minas terrestres"] = {
45750,
},
["Disfraz de orco Grito de Guerra"] = {
45759,
45760,
45762,
178305,
178306,
178307,
},
["Fragmentar cristal de vacío"] = {
45765,
},
["Detonar mina terrestre"] = {
45768,
},
["Radiancia de La Fuente del Sol"] = {
45769,
},
["Infección de la Plaga"] = {
45771,
46708,
},
["Infusión de Sombras"] = {
45772,
71516,
92048,
92050,
170180,
184237,
},
["Cosmetic - Divine Shield Blue"] = {
45775,
},
["Haz de Salrand"] = {
45777,
},
["Fisión de fuego vil"] = {
45779,
},
["Lanzar detonador de escudo de Berilo"] = {
45780,
},
["Invocar maligno de fuego vil"] = {
45781,
46464,
174750,
},
["Clonar reflejo siniestro"] = {
45785,
},
["Cadenas de angustia"] = {
45788,
332216,
332217,
332223,
332951,
365209,
365212,
365219,
365221,
365222,
366946,
366947,
369808,
},
["Summoning Test Spell"] = {
45789,
},
["Invocar detonador de Berilo"] = {
45791,
},
["Juggle Torch (Other, Slow)"] = {
45792,
196714,
},
["Remar"] = {
45795,
274493,
},
["Explosión del escudo de Berilo"] = {
45796,
},
["Radiación naranja"] = {
45797,
45857,
},
["Custom 04 State"] = {
45798,
},
["Custom 05 State"] = {
45799,
},
["Custom 08 State"] = {
45800,
},
["Soldado muerto"] = {
45801,
},
["Aberración invocada"] = {
45802,
},
["Custom Impact 06"] = {
45803,
},
["Custom Impact 07"] = {
45804,
},
["Liberar aberración"] = {
45805,
45949,
},
["Juggle Torch (Other, Medium)"] = {
45806,
196716,
},
["Apertura de jaula de la Plaga"] = {
45807,
},
["Cadenas de Har'koa"] = {
45808,
51577,
51579,
1261793,
1261794,
1261795,
},
["Invocar arcón de Salrand"] = {
45809,
},
["Cosmetic - Egg State"] = {
45814,
},
["Juggle Torch (Other, Fast)"] = {
45816,
196717,
},
["Haz de caldera de peste"] = {
45820,
},
["Maestro de guerra Sangrehielo"] = {
45822,
},
["Maestro de guerra de Torre de la Punta"] = {
45823,
},
["Maestro de guerra del oeste Lobo Gélido"] = {
45824,
},
["Círculo de llamas azules"] = {
45825,
},
["Maestro de guerra del este Lobo Gélido"] = {
45826,
},
["Alguacil de Dun Baldar Norte"] = {
45828,
},
["Alguacil de Dun Baldar Sur"] = {
45829,
},
["Alguacil Piedrahogar"] = {
45830,
},
["Alguacil Alahielo"] = {
45831,
},
["Poder del Vuelo Azul"] = {
45833,
224119,
},
["Semillas de purificación de Altamesa"] = {
45834,
},
["Polvo de inhibición de Bixie"] = {
45835,
},
["Invocar draco azul"] = {
45836,
},
["Stop the Plague/There's Something...: Kill Credit"] = {
45837,
},
["Inmune a Poseer draco"] = {
45838,
},
["Venganza del Vuelo Azul"] = {
45839,
},
["Montar en el barco de El Timonel"] = {
45841,
},
["Imprisoned Sorcerer (Quest Invis)"] = {
45842,
},
["Imprisoned Sorcerer (Detect Quest Invis)"] = {
45844,
},
["Canalización de Escarcha"] = {
45846,
75427,
110492,
117435,
176071,
192353,
194346,
258684,
},
["Escudo del Azul"] = {
45848,
47314,
},
["Camera Shake - Tremor"] = {
45849,
69235,
155371,
},
["Invocaciones de necrófago"] = {
45850,
45861,
},
["Cosmetic - Dragon's Breath"] = {
45852,
389126,
},
["Inspeccionar sumideros"] = {
45853,
},
["Prisionero remolcado"] = {
45854,
},
["Nova de gas"] = {
45855,
},
["Aliento: Celeridad"] = {
45856,
49725,
},
["Aliento: Revitalizar"] = {
45860,
},
["Cosmetic - Incinerate to Random Target"] = {
45863,
},
["Misil de alma"] = {
45864,
72585,
306872,
352700,
},
["Corrosión"] = {
45866,
70749,
70751,
202156,
313461,
406891,
406895,
406902,
406946,
407406,
407413,
407433,
407697,
407714,
407806,
419315,
419358,
434579,
439785,
},
["Relé de alma de Talramas"] = {
45867,
},
["Periodic Random Lightning (20 yd, 1 sec)"] = {
45869,
386106,
},
["Estado energético de carga Arcana / de relámpagos"] = {
45870,
},
["Arcane / Lightning Charge Power State (0.1 scale)"] = {
45871,
},
["Montar principal estado"] = {
45873,
},
["Bajar de montura"] = {
45874,
},
["Estampida"] = {
45876,
45901,
46384,
46385,
55218,
55219,
55220,
55221,
59823,
81022,
121818,
130201,
131538,
149957,
150912,
150914,
150917,
150948,
151357,
151358,
151359,
151361,
155247,
155248,
155416,
155531,
165622,
165625,
165631,
165635,
178875,
193923,
193924,
201430,
201591,
201594,
201610,
201631,
229696,
229697,
229698,
234053,
234060,
234488,
234490,
234491,
234496,
263587,
263590,
340416,
362410,
362411,
373347,
383825,
395217,
458365,
458368,
458377,
458384,
458387,
463578,
463579,
463580,
463582,
1250068,
1254944,
1258344,
1258345,
1262010,
1262064,
1262090,
1288472,
1288476,
1301392,
1301395,
},
["Entregar kodo"] = {
45877,
},
["Gemelo realmente malvado"] = {
45878,
},
["Saliente Ámbar a Alto de Berilo"] = {
45883,
},
["Invocar Nube de muerte de Brutallus"] = {
45884,
},
["Agostizo"] = {
45887,
236884,
},
["Enfoque de agostizo"] = {
45888,
},
["Explosión de agostizo"] = {
45889,
},
["Agostizo abrasador"] = {
45890,
},
["Invocar reflejo siniestro"] = {
45891,
},
["Reflejo siniestro"] = {
45892,
330939,
332909,
333979,
339178,
366166,
},
["Clase de reflejo siniestro"] = {
45893,
},
["Perjuicio de daño extra"] = {
45899,
},
["Golpe sangriento"] = {
45902,
52374,
52377,
59130,
60945,
61696,
131895,
175105,
220890,
240936,
240937,
240939,
},
["Selector de objetivo de antorcha"] = {
45907,
},
["Escudo de sufrimiento"] = {
45908,
50329,
},
["Bola de fuego de draco mago de guerra"] = {
45913,
},
["Seccionar alma"] = {
45917,
45918,
82215,
82219,
82220,
82255,
116278,
117337,
154803,
190485,
198703,
1286573,
1286617,
1286620,
1286628,
1286725,
1297885,
1307959,
1307967,
1308809,
1312630,
1312824,
1312825,
},
["Eliminar banderas portadas"] = {
45919,
},
["On Getry's Quest"] = {
45924,
},
["Ahune - Summoning Rhyme Aura"] = {
45926,
},
["Invocar amigo"] = {
45927,
},
["Ahune - Summoning Rhyme Spell 1"] = {
45928,
},
["Ahune - Summoning Rhyme Spell 3"] = {
45929,
},
["Ahune - Summoning Rhyme Spell, make bonfire"] = {
45930,
},
["Abrir adorno de Borbogluglú"] = {
45932,
},
["Abrir adorno de Gorgogluglú"] = {
45933,
},
["Maligno oscuro"] = {
45934,
45936,
45943,
45944,
},
["Cosmetic - Chain Lightning (Impact - Self only)"] = {
45935,
45955,
},
["Ahune - Summoning Visual 1"] = {
45937,
},
["Ahune - Summoning Visual 1.5"] = {
45938,
},
["Summon Ahune's Loot"] = {
45939,
},
["Cadenas de la prisión de Evanor"] = {
45940,
},
["Summon Ahune's Loot Missile"] = {
45941,
},
["Invocar a Alluvius"] = {
45942,
},
["Ahune - Slippery Floor"] = {
45945,
},
["¡Te has resbalado!"] = {
45946,
},
["Resbalar"] = {
45947,
110207,
134535,
142752,
301217,
301227,
301611,
301612,
},
["Capa de petróleo"] = {
45948,
52561,
},
["Minion 1"] = {
45951,
},
["Minion 2"] = {
45952,
},
["Minion 3"] = {
45953,
},
["Escudo de Ahune"] = {
45954,
},
["Señal para la Alianza"] = {
45956,
45958,
},
["Escoltar al desertor de la Alianza"] = {
45957,
45961,
45981,
},
["Tormenta astral"] = {
45959,
},
["Relámpago de vapor abisal"] = {
45960,
},
["Aura de sanguiespora"] = {
45962,
},
["Llamar a desertor de la Alianza"] = {
45963,
45975,
},
["Find Opening Visual"] = {
45964,
},
["Haz de cazafantasmas"] = {
45967,
},
["Plane Spot Taken -> Potential Advance Message"] = {
45968,
},
["Plane Spot Available -> Potential Message"] = {
45969,
},
["Plane Check for Available"] = {
45970,
},
["Cohetes de tierra"] = {
45971,
74284,
131000,
},
["Deflagración de bomba"] = {
45972,
65779,
69370,
166680,
273209,
275558,
},
["Invocar máquina voladora de Las Puertas de Acero"] = {
45973,
},
["Abrir portal"] = {
45976,
45977,
67864,
190586,
190587,
200596,
327154,
327625,
327626,
327627,
327628,
327629,
327630,
327631,
350470,
352404,
413969,
440131,
456358,
473417,
1239175,
1241170,
1247317,
1278761,
1293106,
},
["Invocar invocador de centinela del vacío"] = {
45978,
},
["Rayo elemental"] = {
45979,
},
["Inyección de transmateria remaldeciente"] = {
45980,
},
["Invocar a padre refugiado"] = {
45982,
},
["Player Force Cast"] = {
45983,
46486,
},
["Manos calientes"] = {
45984,
},
["Toque flamígero"] = {
45985,
},
["Asar espora"] = {
45986,
},
["Malestar de sanguiespora"] = {
45987,
},
["Invocar avizor del vacío"] = {
45988,
},
["Summon Void Sentinel Summoner Visual"] = {
45989,
},
["Recoger petróleo"] = {
45990,
},
["Invocar recolector de aceite"] = {
45991,
},
["Taxi: El Saliente Ámbar a Plataforma del Alto de Berilo"] = {
45992,
},
["Haz de disparo de defendo-tanque"] = {
45993,
},
["Abrir portal periódico"] = {
45994,
},
["Ruina de sanguiespora"] = {
45995,
45997,
46010,
},
["Oscuridad"] = {
45996,
46268,
46269,
109413,
116575,
117701,
137382,
137393,
138682,
138683,
138684,
184674,
184682,
184902,
196718,
203130,
203131,
209426,
228383,
232006,
232007,
288557,
307807,
309906,
311657,
312160,
320420,
336254,
339511,
340334,
347403,
348426,
360163,
360167,
361628,
397309,
397310,
397311,
398130,
398131,
398132,
444413,
457443,
457504,
462021,
1271537,
1271605,
1271606,
1271649,
1271809,
1276793,
1277239,
1279379,
1279380,
},
["Oscuridad periódica"] = {
45998,
},
["Prefecto de oscuridad"] = {
45999,
},
["Invocar maligno oscuro"] = {
46000,
46001,
46002,
46003,
46004,
46005,
46006,
46007,
46263,
},
["Energía negativa"] = {
46008,
46285,
46289,
230329,
},
["Energía negativa periódica"] = {
46009,
46284,
},
["Capa de petróleo (pequeña)"] = {
46011,
},
["Veneno de sanguiespora"] = {
46012,
},
["Invocar a Lady Evanor"] = {
46013,
},
["Rayo negro"] = {
46015,
46016,
72735,
},
["Invocar Vibro-Motor"] = {
46017,
},
["Teletransporte a: Reino espectral"] = {
46019,
},
["Teletransporte a: Reino normal"] = {
46020,
},
["Invocar a superviviente de Palanqueta"] = {
46022,
},
["El destornillador ultrasónico"] = {
46023,
},
["Robot Reprogrammed Kill Credit"] = {
46027,
},
["Player Force Cast - 55-D Collect-a-tron"] = {
46032,
},
["Invocar 55-D Recolect-a-trón reprogramado"] = {
46034,
},
["Invocar rabioso"] = {
46037,
46040,
},
["Invocar maga de furia Espada Sombría"] = {
46038,
46039,
},
["Invocar elfos de sangre periódico"] = {
46041,
},
["Invocar guión de elfos de sangre"] = {
46050,
},
["Torch Toss (land)"] = {
46054,
},
["Penetración de hechizos mejorada 43"] = {
46055,
},
["Player Force Cast - Defendo-tank 66D"] = {
46057,
},
["Invocar Defendo-tanque 66D reprogramado"] = {
46058,
},
["Penetración de hechizos mejorada 40"] = {
46060,
},
["Player Force Cast - Scavenge-bot 004-A8"] = {
46062,
},
["Invocar Carroñero-bot 004-A8 reprogramado"] = {
46063,
},
["Saliente Ámbar a Gelidar"] = {
46064,
},
["Player Force Cast - Scavenge-bot 005-B6"] = {
46065,
},
["Invocar Carroñero-bot 005-B6reprogramado"] = {
46066,
},
["Player Force Cast - Sentry Bot 57-K"] = {
46067,
},
["Invocar Avizor-bot 57-K reprogramado"] = {
46068,
},
["Fracaso en instrucción para atrapar antorchas"] = {
46070,
},
["Invocar engendro del vacío"] = {
46071,
},
["Dejar carnada de lobo"] = {
46072,
},
["Elimina antorchas"] = {
46074,
46084,
},
["Invocar excrementos de lobo"] = {
46075,
},
["Archmage Evanor (Quest Invis)"] = {
46076,
},
["Sudario del Cultor de la Muerte"] = {
46077,
},
["Visión virtuosa"] = {
46078,
},
["Detect Archmage Evanor (Detect Quest Invis)"] = {
46079,
},
["Éxito en instrucción para atrapar antorchas"] = {
46081,
46654,
},
["Juggle Torch (Catch, Quest Accepted)"] = {
46083,
},
["Colocar pellejos falsos"] = {
46085,
},
["Pulso de las Sombras periódico"] = {
46086,
},
["Pulso de las Sombras"] = {
46087,
78649,
78650,
183173,
},
["Invocar a refugiado solitario"] = {
46094,
},
["Furia de hechizo"] = {
46102,
},
["Midsummer - Ahune - Summon Minion, Lower"] = {
46103,
},
["¡Atrapado!"] = {
46104,
70296,
70344,
70355,
121970,
125822,
125824,
218191,
276755,
352160,
353109,
353229,
353480,
356336,
356340,
378456,
389570,
431950,
441928,
1246301,
1246783,
1246979,
1248772,
1253155,
1266402,
1266409,
1266466,
1266506,
1266519,
1266525,
1277195,
1284127,
},
["Torch Toss (Shadow)"] = {
46105,
},
["Gafas de sol curamaravilla XT68"] = {
46106,
},
["Gafas de la Justiciera 3000"] = {
46107,
},
["Lente de supersanación 9000"] = {
46108,
},
["Gafas de la luna de hiperamplificación"] = {
46109,
},
["Gafas armonizadas con lo primigenio"] = {
46110,
},
["Hologafas de aniquilador"] = {
46111,
},
["Gafas con grabados de relámpagos"] = {
46112,
},
["Gafas de golpe seguro v3.0"] = {
46113,
},
["Gafas de proyección de caos"] = {
46114,
},
["Gafas de korio duro"] = {
46115,
},
["Gafas de arremetida mortal cuádruple X44"] = {
46116,
},
["Torch Toss (Shadow), Fast"] = {
46117,
},
["Torch Toss (Shadow), Medium"] = {
46118,
},
["Bendición de D.E.H.T.A."] = {
46119,
},
["Torch Toss (Shadow), Slow"] = {
46120,
},
["Torch Toss (Shadow), Self"] = {
46121,
},
["Lazada de poder forjado"] = {
46122,
},
["Anillo de caudal de vida"] = {
46123,
},
["Sortija de korio duro"] = {
46124,
},
["Colgante de fuego solar"] = {
46125,
},
["Amuleto de caudal de vida"] = {
46126,
},
["Gargantilla de korio duro"] = {
46127,
},
["Manijas de fuego solar"] = {
46128,
},
["Manos de Luz eterna"] = {
46129,
},
["Toga de fuego solar"] = {
46130,
},
["Toga de Luz eterna"] = {
46131,
},
["Guanteletes de cuero del sol"] = {
46132,
},
["Guantes del Fénix de flechero"] = {
46133,
},
["Guantes de anochecer inmortal"] = {
46134,
},
["Guantes de escamas caladas de sol"] = {
46135,
},
["Coselete de cuero del sol"] = {
46136,
},
["Abrazo del Fénix"] = {
46137,
},
["Caparazón de sol y sombra"] = {
46138,
},
["Coselete de escamas caladas de sol"] = {
46139,
},
["Guanteletes bendecidos por el sol"] = {
46140,
},
["Puños de batalla de korio duro"] = {
46141,
},
["Coraza bendecida por el sol"] = {
46142,
},
["Minion Missile, Minion 2"] = {
46143,
},
["Placa de batalla de korio duro"] = {
46144,
},
["Bofetada de frío"] = {
46145,
46198,
},
["[PH] Ahune Spanky Hands"] = {
46146,
},
["Karen come"] = {
46147,
},
["Descarga de energía periódica"] = {
46156,
},
["Encendedor de D.E.H.T.A."] = {
46157,
46158,
},
["Invocar insignia de piloto"] = {
46166,
},
["Planning for the Future: Create Snowfall Glade Pup Cover"] = {
46167,
},
["Galleta de mascota"] = {
46168,
},
["Hundir los restos de la máquina voladora"] = {
46171,
},
["Minion Missile, Higher"] = {
46176,
},
["Abrir todos los portales"] = {
46177,
},
["Transform Visual Missile"] = {
46178,
46208,
},
["Unstable Living Flare Cosmetic"] = {
46196,
},
["Cohete abisal X-51"] = {
46197,
},
["Cohete abisal X-51 X-TREMO"] = {
46199,
},
["Mammoth Calf Credit"] = {
46200,
},
["Machacar trampa de mamut"] = {
46201,
},
["Máquina de clima goblin"] = {
46203,
},
["Transform Visual Missile Periodic"] = {
46205,
},
["Upper Deck: montura de cohete"] = {
46206,
},
["Invocar Entropius"] = {
46217,
},
["Destrucción ardiente"] = {
46218,
47287,
},
["Sangre animal"] = {
46221,
46222,
},
["Entropius Cosmetic Spawn"] = {
46223,
},
["TempSmite"] = {
46224,
},
["Cosmetic - Huge Explosion - Test"] = {
46225,
},
["Medallón de inmunidad"] = {
46227,
},
["Agujero negro Pasivo"] = {
46228,
},
["Invocar infernal llameante"] = {
46229,
},
["Efecto de Agujero negro"] = {
46230,
},
["Mammoth Calf Escort Credit"] = {
46231,
},
["Llamar a mamut huérfano"] = {
46232,
46233,
},
["Empatía con bestias"] = {
46234,
},
["Black Hole Visual 2"] = {
46235,
},
["Close Opening Visual"] = {
46236,
},
["Retirar mamut huérfano"] = {
46237,
},
["Singularidad"] = {
46238,
171346,
171350,
171355,
186549,
455680,
456522,
456525,
1217454,
1217457,
},
["Acabar con el oso"] = {
46239,
218890,
},
["Invocar destripador guardia vil"] = {
46241,
},
["Black Hole Summon Visual"] = {
46242,
},
["Invocar libramorte Espada Sombría"] = {
46245,
46246,
},
["Black Hole Summon Visual 2"] = {
46247,
},
["Montar sobre mamut lanudo dominante"] = {
46260,
},
["Zona de vacío periódica"] = {
46262,
},
["Efecto de Zona de vacío"] = {
46264,
},
["Void Zone Pre-effect Visual"] = {
46265,
},
["Quemar maná"] = {
46266,
46267,
},
["Invisibilidad de nube Oshu'gun"] = {
46272,
},
["Gafas multifase"] = {
46273,
46808,
},
["Provocación devastador"] = {
46276,
},
["Traer dolor"] = {
46277,
46278,
},
["Tomar lectura multifase"] = {
46281,
},
["Agujero negro"] = {
46282,
62168,
62169,
138601,
138605,
169851,
172610,
183790,
186546,
186547,
229042,
229044,
371919,
371920,
371921,
419754,
419761,
419970,
419989,
420104,
420107,
420184,
1214719,
1222199,
1222274,
1222305,
1224400,
1230169,
1232987,
1233399,
1241228,
1246786,
1247807,
1262283,
1290082,
1296955,
1298741,
},
["Razorthorn Pet Dismiss Heartbeat"] = {
46286,
},
["Defensa infernal"] = {
46287,
},
["Barrido con tentáculo"] = {
46290,
93708,
},
["Aliento cataclísmico"] = {
46292,
},
["Canción de la victoria de K'iru"] = {
46302,
},
["Ira vengadora"] = {
46305,
},
["Crear fragmento Fuego apocalíptico"] = {
46306,
},
["Scrying Orb Kill Credit"] = {
46307,
},
["Find Opening Impact Visual"] = {
46309,
},
["Soltar alabarda de guerra"] = {
46310,
},
["NPC Juggle Torch (Catch)"] = {
46313,
},
["Ahune - Slippery Floor Ambient"] = {
46314,
1249156,
},
["Carga de mamut"] = {
46315,
55982,
390778,
390780,
391735,
392589,
394014,
},
["Rugido atronador"] = {
46316,
127254,
254872,
322093,
384318,
397364,
},
["Pisotón de mamut"] = {
46317,
55980,
457660,
},
["Captured Totem Credit Master"] = {
46318,
},
["Slippery Floor Ambient Periodic"] = {
46320,
},
["NPC Juggle Torch"] = {
46321,
102882,
102888,
},
["NPC Juggle Torch (Juggling)"] = {
46322,
350639,
},
["Captured Totem (Aux)"] = {
46323,
},
["NPC Juggle Torch (No Catch)"] = {
46325,
},
["NPC Juggle Torch II"] = {
46326,
350640,
},
["Captured Totem (Aux2)"] = {
46328,
},
["Sunwell Camera Bind Sight"] = {
46330,
},
["Instructor: borrar talentos"] = {
46331,
},
["Midsummer Flame Breath"] = {
46332,
},
["Find Opening Beam End"] = {
46333,
},
["Invocar a Nedar"] = {
46335,
},
["Beam Attack against Ahune"] = {
46336,
},
["Disfraz de cangrejo"] = {
46337,
},
["Invocar a Jenny"] = {
46338,
},
["Disfraz de fogata"] = {
46339,
},
["Cajones portados"] = {
46340,
},
["Find Opening Visual Trigger"] = {
46341,
},
["Soltar cajón"] = {
46342,
},
["Teletransporte a las Cavernas del Tiempo"] = {
46343,
},
["Find Opening Visual Trigger (Channel)"] = {
46345,
},
["Cebo irresistible"] = {
46346,
48580,
},
["Ralentizar criatura"] = {
46348,
},
["Fundir korio endurecido"] = {
46353,
},
["Trigger Jenny Credit"] = {
46357,
},
["Give Jenny Credit"] = {
46358,
},
["Ice Spear Bunny"] = {
46359,
},
["Rechazar Lanza de hielo"] = {
46360,
},
["Red reforzada"] = {
46361,
},
["Dar botiquín de urgencia"] = {
46362,
},
["Beam Attack against Ahune 2"] = {
46363,
},
["Prisión de Anveena"] = {
46367,
},
["Sonar cuerno Cenarion"] = {
46368,
},
["Ice Spear Object"] = {
46369,
},
["Aura de control de Lanza de hielo"] = {
46371,
},
["Selector de objetivo de Lanza de hielo"] = {
46372,
},
["Windsoul Totem Periodic"] = {
46373,
},
["Aura de Tótem alma de viento"] = {
46374,
},
["Un disfraz inofensivo: misión completada"] = {
46375,
},
["Alma aérea"] = {
46376,
},
["Totem Kill Credit"] = {
46377,
},
["Windsoul Credt"] = {
46378,
},
["Plantar tótem alma de viento"] = {
46379,
},
["Minion Missile, Minion 3"] = {
46382,
},
["Aturdir Cenarion"] = {
46383,
},
["Curar piel de caribú"] = {
46387,
},
["Poderío de la Torre Lobo Gélido Este"] = {
46388,
},
["Poderío de Lobo Gélido"] = {
46389,
},
["Honor de los Pico Tormenta"] = {
46390,
46391,
},
["Asalto brutal"] = {
46393,
98507,
201139,
201141,
},
["Bombardeo con hielo"] = {
46396,
46397,
},
["Selector de destinatario de Bombardeo con hielo"] = {
46398,
},
["Transferencia de energía"] = {
46399,
217933,
263336,
263349,
263350,
311264,
311265,
450631,
1236240,
1236243,
1236252,
},
["Arma de vapor"] = {
46400,
},
["Cosmetic - Cannon Impact"] = {
46401,
78227,
},
["Ahune resurge"] = {
46402,
},
["Piedra del alba rápida"] = {
46403,
},
["Talasita fuerte"] = {
46405,
},
["Explosión amarga"] = {
46406,
46887,
60542,
},
["Minion 2 Beam, Self Root"] = {
46408,
},
["Drenaje de energía de Anveena"] = {
46410,
},
["Autoaturdimiento de Ahune"] = {
46416,
},
["Master the Storm: Storm Tempest On Health Range"] = {
46417,
},
["Master the Storm: Storm Tempest Kill Credit"] = {
46418,
},
["Cosmetic - Explosion"] = {
46419,
60081,
64079,
76841,
290828,
290829,
294893,
},
["Event - END"] = {
46420,
},
["Event - Shamans find opening"] = {
46421,
},
["Event - Shamans look for opening"] = {
46422,
},
["Nevado"] = {
46423,
},
["Poder de la tormenta"] = {
46424,
46432,
266162,
266479,
266480,
274824,
285247,
285434,
285435,
304889,
304890,
385793,
},
["Gruñi"] = {
46425,
},
["Chuck"] = {
46426,
},
["Weakness to Lightning: Quest Accept Force Cast"] = {
46429,
},
["Sincronizar salud"] = {
46430,
59413,
},
["Ahune Spank Knockback and Snow"] = {
46433,
},
["Mostrar globo de transporte"] = {
46439,
},
["Destello de oscuridad"] = {
46442,
49668,
59004,
170784,
},
["Weakness to Lightning: Kill Credit Direct to Player"] = {
46443,
},
["Weakness to Lightning: Cast on Master Script Effect"] = {
46444,
},
["Weakness to Lightning: Kill Credit from Pet"] = {
46445,
},
["Weakness to Lightning: Cancel Power of the Storm Aura"] = {
46446,
},
["Portal Effect: Lower Naxxanar"] = {
46447,
},
["Portal Effect: Upper Naxxanar"] = {
46448,
47277,
},
["Portal Effect: Temple City"] = {
46449,
},
["Portal: Naxxanar inferior"] = {
46450,
},
["Portal: Upper Naxxanar (Horde)"] = {
46451,
},
["Portal: Ciudad Templo de En'kilah"] = {
46452,
},
["Escalofrío de granizo"] = {
46458,
46576,
},
["Marca de asesino"] = {
46459,
143480,
145561,
},
["Hailstone Chill, Internal"] = {
46465,
},
["Teletransporte y transformación"] = {
46473,
},
["Sacrificio de Anveena"] = {
46474,
},
["Activar Protector Filosol"] = {
46475,
},
["Protector Filosol activado"] = {
46476,
},
["Rayo de Naxxanar 1"] = {
46477,
},
["Sacudida vírica"] = {
46481,
},
["Rayo de Naxxanar 2"] = {
46482,
},
["Enfermedad volátil"] = {
46483,
46484,
},
["El cazador de almas de la Abuela"] = {
46485,
},
["Invocar alma de gnomo"] = {
46488,
},
["Rayo de Naxxanar 3"] = {
46521,
},
["Ráfaga gélida"] = {
46541,
},
["Aura gélida"] = {
46542,
46885,
236589,
236590,
373817,
395953,
},
["Invocar carro"] = {
46545,
},
["Activar refabricación interdimensional"] = {
46547,
},
["Escalofrío, controlador interno"] = {
46549,
},
["Weakness to Lightning: On Quest Complete"] = {
46550,
},
["Disparo asesino"] = {
46557,
},
["Forma Sagrada"] = {
46565,
},
["Sacudida de viento"] = {
46568,
138764,
286540,
330389,
385036,
470182,
},
["[DND] Ribbon Pole Dancer XP"] = {
46570,
},
["Quemar grano"] = {
46574,
},
["Invocar grano de Lindeallá"] = {
46575,
},
["Herido"] = {
46577,
77619,
96691,
97424,
119812,
120151,
130763,
130851,
138919,
138920,
145350,
146635,
148128,
155569,
163790,
168215,
170027,
182726,
186049,
189201,
190251,
191344,
191483,
197704,
198115,
200536,
208619,
209720,
214528,
218268,
219413,
224111,
224547,
227009,
229079,
233061,
233537,
233839,
235560,
245970,
246309,
250085,
253801,
255521,
255800,
258141,
261835,
267154,
273873,
279598,
282382,
284887,
284888,
297249,
297945,
298676,
298686,
298687,
300342,
303714,
310672,
316842,
330726,
336702,
342271,
346304,
350661,
352852,
352980,
354060,
365354,
370226,
373659,
376708,
377142,
377945,
384892,
389956,
400221,
400363,
403831,
405388,
406717,
423371,
425050,
426863,
429895,
430252,
434087,
434094,
439663,
449762,
450011,
450014,
457023,
463181,
464179,
464180,
469737,
471685,
1225980,
1231078,
1232107,
1232120,
1237385,
1239143,
1241225,
1254652,
1254653,
1254654,
1265409,
1267027,
1277862,
1289046,
1300800,
1300807,
1301648,
1301650,
1303807,
1303841,
},
["Escarcha letal"] = {
46578,
46579,
46629,
46662,
},
["Cosmetic - Eat"] = {
46581,
394615,
},
["Cosmetic - Drink"] = {
46583,
70620,
},
["Resucitar muerto"] = {
46585,
237550,
245814,
250454,
250487,
257846,
257855,
257867,
258309,
272183,
295947,
317006,
319992,
323252,
372826,
372831,
372844,
1242866,
},
["Casi muerto"] = {
46586,
},
["Ninja Grenade [PH]"] = {
46590,
},
["Semblante heroico"] = {
46591,
},
["Invocar a teniente Ahune"] = {
46592,
},
["Haz y misil de vuelo de fuego fatuo"] = {
46593,
},
["Summon Ice Stone Lieutenant, Trigger"] = {
46595,
},
["Escudo eterno"] = {
46596,
},
["Diamante de tormenta de tierra eterno"] = {
46597,
},
["Ride Vehicle Hardcoded"] = {
46598,
86319,
125095,
125684,
160488,
161545,
161567,
161571,
162738,
163906,
164848,
173372,
173426,
173437,
178671,
178677,
178807,
292280,
471444,
},
["Prole de fénix"] = {
46599,
179160,
},
["Maná de fuego celeste de ascuas"] = {
46600,
},
["Diamante de fuego celeste de ascuas"] = {
46601,
},
["Forzar misil de vuelo de fuego fatuo"] = {
46603,
},
["Tillinghast's Plague Canister Dummy"] = {
46606,
},
["Arpón para dracos"] = {
46607,
156973,
},
["Sangre de dragón roja"] = {
46620,
},
["Taxi huargo"] = {
46621,
},
["Summon Ahune's Loot, Heroic"] = {
46622,
},
["Summon Ahune's Loot Missile, Heroic"] = {
46623,
},
["Green Tendril Beam"] = {
46624,
},
["Barrido con ala"] = {
46625,
46626,
46627,
373725,
373734,
373737,
},
["Halcón zancudo blanco presto"] = {
46628,
},
["Práctica de lanzamiento de antorcha"] = {
46630,
},
["Montar sobre huargo"] = {
46631,
},
["Romper hielo"] = {
46637,
46638,
47030,
204710,
},
["Player Dummy to Blue Drake"] = {
46641,
},
["5000 oro"] = {
46642,
},
["Guadaña de Escarcha"] = {
46643,
207230,
},
["Maximizar lealtad y felicidad de la mascota"] = {
46649,
},
["Abrir puerta trasera de Brutallus"] = {
46650,
46652,
},
["Campeón de Grito Infernal"] = {
46655,
46656,
},
["Evacuado de Taunka'le"] = {
46657,
46658,
},
["Llamar a evacuado"] = {
46659,
46667,
},
["Agostador apagado"] = {
46660,
},
["Bola de nieve enorme"] = {
46661,
},
["Acción aleatoria de evacuado"] = {
46663,
46669,
},
["Cosmetic - Portal Beam"] = {
46664,
},
["Nexus Portal Beam"] = {
46665,
},
["¡WIII!"] = {
46668,
98842,
134815,
},
["Monstruo de Transborea"] = {
46670,
},
["Capture Trigger"] = {
46673,
},
["Subyugado"] = {
46675,
75039,
150847,
155147,
254703,
291289,
339408,
339843,
436142,
441439,
1289624,
},
["Across Transborea Complete"] = {
46676,
},
["El evacuado llega a Cementerio de Dragones"] = {
46677,
},
["Drake Vomit, Periodic"] = {
46678,
},
["Cosmetic - Low Poly Blue Fire"] = {
46679,
},
["Kebab de oso carbonizado"] = {
46684,
},
["Borean Tundra - Quest - Thassarian Flay"] = {
46685,
},
["Crear acechador de distorsión domesticado"] = {
46686,
},
["Hamburguesa de oso jugosa"] = {
46688,
},
["Crear llama de Lunargenta"] = {
46689,
},
["Crear llama de El Exodar"] = {
46690,
},
["Prole de draco subyugada"] = {
46691,
},
["Desaparición de evacuado"] = {
46692,
},
["Strip Auras"] = {
46693,
84680,
143049,
},
["Separación de alma"] = {
46695,
},
["Entrega de draco"] = {
46696,
},
["Botas cohete Xtremo ligeras"] = {
46697,
},
["No necesita munición"] = {
46699,
},
["Drake Completion Ping"] = {
46702,
},
["Completar Inmolación"] = {
46703,
},
["Bola de Fuego de Raelorasz"] = {
46704,
},
["Destruir a todos los dracos"] = {
46707,
},
["Has Completed all Torch Quests"] = {
46709,
},
["Set Flag: all torch returning quests are complete"] = {
46711,
},
["Transmutar metales"] = {
46713,
},
["Transmutar elementos"] = {
46714,
},
["Transmutar gemas"] = {
46715,
},
["Acechador de distorsión mascota"] = {
46716,
},
["Murciélago mascota"] = {
46717,
},
["Jabalí mascota"] = {
46718,
46758,
},
["Ave carroñera mascota"] = {
46719,
},
["Felino mascota"] = {
46720,
},
["Dracohalcón de mascota"] = {
46721,
},
["Raya abisal mascota"] = {
46722,
},
["Ave rapaz mascota"] = {
46723,
},
["Raptor mascota"] = {
46724,
},
["Devastador mascota"] = {
46725,
},
["Escórpido mascota"] = {
46726,
},
["Serpiente mascota"] = {
46727,
},
["Araña mascota"] = {
46728,
},
["Serpiente alada mascota"] = {
46729,
},
["Lobo mascota"] = {
46730,
325767,
},
["Cosmetic - Punch"] = {
46731,
},
["Comprobación de punción"] = {
46732,
46733,
},
["Spank - Knock To"] = {
46734,
},
["Spank - Force Bunny To Knock You To"] = {
46735,
},
["Tiempo personalizado"] = {
46736,
46737,
46738,
46739,
46740,
},
["Aura de teletransporte"] = {
46750,
},
["Borean Tundra - Quest - Transform to Valanar"] = {
46753,
},
["Abrir prisión arcana"] = {
46760,
},
["Faction - Hates Self (10 sec.)"] = {
46761,
},
["Empujar prisión Arcana"] = {
46764,
},
["Cosmetic - Underwater Blood"] = {
46767,
},
["Soldado dormido"] = {
46769,
},
["Fuego líquido de Elune"] = {
46770,
},
["Abrasamiento de llamas"] = {
46771,
},
["Pensando en el futuro: crear cachorro de Claro Avalancha"] = {
46773,
},
["Figurilla: tortuga empírea"] = {
46775,
},
["Figurilla: jabalí de korio"] = {
46776,
},
["Figurilla: serpiente carmesí"] = {
46777,
},
["Figurilla: pantera Cantosombrío"] = {
46778,
},
["Figurilla: albatros de espuma marina"] = {
46779,
},
["Tortuga empírea"] = {
46780,
},
["Jabalí de korio"] = {
46782,
},
["Serpiente carmesí"] = {
46783,
},
["Pantera Cantosombrío"] = {
46784,
},
["Albatros de espuma marina"] = {
46785,
48983,
},
["Disfraz de fantasma de Ahune"] = {
46786,
},
["Enfoque de poder azul"] = {
46789,
},
["Slay Loguhn: Quest Complete"] = {
46791,
},
["Slay Loguhn: Quest Completion Script"] = {
46792,
},
["Activar foco de poder Arcano"] = {
46793,
},
["NPC Appearance - Earthen Ring Alliance"] = {
46794,
},
["NPC Appearance - Earthen Ring Horde"] = {
46795,
},
["Escudo de llamas azules"] = {
46796,
},
["Quest - Borean Tundra - Set Explosives Cart"] = {
46797,
},
["Quest - Borean Tundra - Summon Explosives Cart"] = {
46798,
},
["Quest - Borean Tundra - Summon Explosives Cart - Fire"] = {
46799,
},
["Quest - Borean Tundra - Summon Scourge Burrower"] = {
46800,
},
["Abrir portal de Shattrath"] = {
46801,
},
["Talasita regia"] = {
46803,
},
["Estado de escudo de Fuego Oscuro"] = {
46804,
},
["Debilidad de Malygos"] = {
46805,
},
["Transformación de Madregos"] = {
46806,
},
["Reventar fantasma de Ahune"] = {
46809,
},
["Núcleo helado recibe impacto"] = {
46810,
},
["Apertura de portal"] = {
46811,
318897,
},
["Taxi: Gelidar, Escudo de Tránsito"] = {
46813,
},
["Gelidar a Tránsito"] = {
46814,
},
["Crear el tótem de Issliruk"] = {
46816,
},
["Llamar a Entropius"] = {
46818,
},
["Cuerpo de Entropius"] = {
46819,
},
["Lanzar árbol"] = {
46820,
203400,
1276505,
},
["Llamarada a luz"] = {
46821,
},
["¡Ignición de La Fuente del Sol!"] = {
46822,
71183,
},
["Madregos' End Aura"] = {
46823,
},
["Miga de celadora de las llamas"] = {
46825,
},
["Miga de vigilante de las llamas"] = {
46826,
},
["Bailarín de grandes llamas"] = {
46827,
},
["Blandón de baile, grande"] = {
46828,
},
["Poste de las Cintas Fuegos artificiales y Anillo de llamas"] = {
46829,
},
["Ribbon Pole Firework Launcher Aura, Long"] = {
46830,
},
["Maná venenoso"] = {
46831,
},
["Eclipse súbito"] = {
46832,
},
["Cólera de Elune"] = {
46833,
105073,
105075,
202911,
202912,
202916,
202917,
238519,
241243,
357439,
422534,
},
["Bonus de Recrecimiento por Restauración"] = {
46834,
},
["Ribbon Pole Firework Launcher Aura"] = {
46835,
},
["Muerte pura de Shattrath"] = {
46837,
46838,
},
["Luz cegadora de Shattrath"] = {
46839,
46840,
},
["Huir a la Isla de Quel'Danas"] = {
46841,
},
["Desaparición de esbirro"] = {
46843,
},
["Poste de las Cintas Fuegos artificiales"] = {
46847,
},
["Bengala de Raelorasz"] = {
46849,
},
["Bonus de Choque Sagrado"] = {
46851,
58000,
},
["Poste de las Cintas Música"] = {
46852,
46896,
},
["Malygos en Gelidar"] = {
46853,
},
["Portal de fuego vil"] = {
46875,
229742,
245590,
},
["Teletransporte a La Cúspide"] = {
46877,
46881,
},
["Ice Spear Knockback Delayer"] = {
46878,
},
["Teletransporte al Sagrario de la Bruja"] = {
46879,
46883,
},
["Teletransporte a la Meseta de La Fuente del Sol"] = {
46880,
46884,
},
["Invocar la botella de Ahune"] = {
46888,
},
["Summon Ahune's 6-Pack"] = {
46889,
},
["Error - Not While Mounted"] = {
46890,
},
["Summon Ahune's Loot, Bottles"] = {
46891,
},
["Summon Ahune's Loot, Heroic, Bottles"] = {
46892,
},
["Impacto de roca"] = {
46895,
47007,
80054,
139281,
213110,
252131,
372067,
387312,
387739,
440400,
},
["Bola de Fuego de Dragón"] = {
46900,
},
["Target Indicator (Cosmetic)"] = {
46901,
},
["Teletransporte de Malygos"] = {
46902,
},
["Stamp Out Bonfire (Art Kit)"] = {
46903,
},
["Light Bonfire (Art Kit)"] = {
46904,
},
["Invocar objeto de colisión"] = {
46905,
132606,
196986,
339261,
366152,
367430,
1271468,
1312653,
1312874,
},
["Haz de Aguja de Flujo"] = {
46906,
},
["Estado de portal vil de jefe"] = {
46907,
},
["Empuñadura de titán"] = {
46917,
49152,
},
["Aliento gélido"] = {
46925,
49888,
170230,
},
["¡Congelar el aliento!"] = {
46926,
49886,
},
["Cosmetic - Tranquility"] = {
46928,
},
["Llamada de los Frascotaur"] = {
46929,
},
["Cosmetic - Arcane Force Shield (Blue)"] = {
46933,
},
["Cosmetic - Arcane Force Shield (Blue x2)"] = {
46934,
},
["Pescar en el hielo"] = {
46935,
377895,
},
["Comprobar banderas capturadas"] = {
46936,
46937,
},
["Baba de sangre"] = {
46940,
},
["OCW Silvermoon L70ETC Quest Complete NEW"] = {
46956,
},
["Cosmetic - Stun (Permanent)"] = {
46957,
54852,
68352,
68369,
1234700,
},
["Rayo de vermis Arcana"] = {
46960,
},
["Ice Chest Bunny"] = {
46961,
},
["OCW Silvermoon L70ETC Dummy NEW"] = {
46962,
},
["Lanzar camiseta"] = {
46963,
283434,
283451,
285329,
},
["Kill Ice Chest Bunny"] = {
46964,
},
["Force Players to Kill Ice Chest Bunny"] = {
46965,
},
["Estado de destierro morado: aliento"] = {
46967,
},
["Poste de las Cintas Mariposa del solsticio"] = {
46969,
},
["OCW Silvermoon L70ETC On Quest Check"] = {
46970,
},
["Ribbon Pole Ground Flower (Ring)"] = {
46971,
},
["Invocar agostizo de verano"] = {
46972,
},
["OCW Silvermoon L70ETC Cheer"] = {
46974,
},
["Escavar en la nieve"] = {
46976,
46977,
},
["Quest - Borean Tundra - Dusk Taxi"] = {
46978,
},
["Permanecer sumergido"] = {
46981,
},
["Disparo de relámpagos"] = {
46982,
},
["Cosmetic - Talk - Test"] = {
46990,
},
["Random Circumference Point Tree Trunk"] = {
46992,
},
["Random Circumference Point Tree Leaf"] = {
46993,
},
["Random Circumference Point Small Tree"] = {
46994,
},
["Quest - Tree Explosion FX Master"] = {
46995,
},
["Taunka Invisibility"] = {
46996,
},
["See Taunka Invisibility"] = {
46997,
},
["Dragonblight Invisibility Master"] = {
46998,
},
["Dragonblight Invisibility Detect"] = {
46999,
},
["Emanaciones nocivas"] = {
47002,
162501,
162903,
176371,
176373,
176374,
270030,
441653,
},
["Crear roca"] = {
47003,
133107,
},
["Cohete pirotécnico rojo"] = {
47004,
},
["Boulder Toss Credit"] = {
47009,
},
["Juramento de sangre de la Horda"] = {
47010,
},
["Force Cast Budd Summon"] = {
47011,
},
["Ofrenda de los gigantes"] = {
47012,
},
["Invocar a Budd"] = {
47013,
96605,
},
["Atención de Budd"] = {
47014,
},
["Carnero del Cementerio de Dragones"] = {
47015,
47016,
},
["Transformación de taunka"] = {
47022,
47023,
47024,
},
["Intervalo de atención"] = {
47025,
},
["Budd Dummy 01"] = {
47027,
},
["Enfréntate a mí, taunka"] = {
47028,
},
["Taunka acérrimo"] = {
47029,
},
["Pillar a trol"] = {
47031,
},
["Budd's Sneak"] = {
47032,
},
["Aliado Colmillorrojo"] = {
47033,
},
["Aliado Pataescarcha"] = {
47034,
},
["Inconsciente"] = {
47035,
141985,
197827,
217749,
217750,
218231,
218298,
234263,
235596,
244177,
244180,
244195,
259263,
261652,
268615,
281146,
292268,
322694,
385634,
393433,
395118,
413959,
449661,
457094,
1224526,
1227179,
1253314,
1269489,
1270354,
},
["Elekk de guerra presto"] = {
47037,
},
["Alma Aery capturada"] = {
47038,
},
["Reconstruir diario"] = {
47039,
},
["Montar jaula"] = {
47042,
},
["Flauta de los antiguos"] = {
47043,
},
["Cosmetic - Confused State Visual (Big)"] = {
47044,
},
["Invocar jaula de cazarrecompensas"] = {
47045,
},
["Piedra de alquimista de guardián"] = {
47046,
},
["Piedra de alquimista de hechicero"] = {
47048,
},
["Piedra de alquimista de redentor"] = {
47049,
},
["Piedra de alquimista de asesino"] = {
47050,
},
["Esmeralda de espuma marina fuerte"] = {
47053,
},
["Esmeralda de espuma marina firme"] = {
47054,
},
["Piropiedra temeraria"] = {
47055,
},
["Ojo de león rápido"] = {
47056,
},
["Seducción ígnea"] = {
47057,
},
["Piedra angular rúnica"] = {
47058,
},
["Moonrest Highborne: Aggro Archer"] = {
47060,
},
["Profecía de la placa de runas"] = {
47062,
47063,
47064,
},
["Cancelar Seducción ígnea"] = {
47065,
},
["Who Are They: Shadowy Initiate Kill Credit"] = {
47068,
},
["Who Are They: Shadowy Laborer Kill Credit"] = {
47069,
},
["Who Are They: Shadowy Advisor Kill Credit"] = {
47070,
},
["Reemplazar Juramento de sangre"] = {
47093,
},
["Rifle the Bodies: Create Mage Hunter Personal Affects"] = {
47096,
},
["Teletransportador de la Aguja de Flujo"] = {
47097,
47324,
47325,
},
["Coacción de Oacha'noa"] = {
47098,
},
["Mordedura Jormungar"] = {
47099,
56103,
},
["Agostizo de verano recibe incienso"] = {
47104,
},
["Dar incienso a agostizo de verano"] = {
47107,
},
["Despejar Realimentación de energía"] = {
47108,
},
["Invocar imagen de Drakuru"] = {
47110,
},
["Crecimiento de agostizo"] = {
47114,
},
["Script Cast Summon Image of Drakuru"] = {
47117,
},
["Visión drakuru"] = {
47118,
47150,
47317,
47406,
50440,
},
["Drakuru (Quest Invis)"] = {
47119,
},
["Invocar fuego fatuo de Ragnaros"] = {
47120,
},
["Strip Detect Drakuru"] = {
47122,
},
["Invocar agostizo del Festival"] = {
47123,
},
["Recrear estado: nadar deprisa"] = {
47127,
},
["Núcleo de vermis de brasas"] = {
47128,
},
["Baliza totémica"] = {
47129,
},
["Desplegar sismógrafo"] = {
47130,
},
["Tótem baliza"] = {
47131,
},
["Quest Complete"] = {
47134,
55616,
65561,
65670,
67149,
67597,
96795,
96846,
115952,
164260,
255197,
},
["Moonrest Highborne Beam to Arcanimus"] = {
47137,
},
["Handle: Not on Quest but has Torch Tossing Aura"] = {
47143,
},
["[PH] Teleport: Valgarde -> Menethil"] = {
47144,
},
["[PH] Teleport to Theramore Dock"] = {
47145,
},
["[PH] Teleport: Stormwind -> Valiance Keep"] = {
47146,
},
["[PH] Teleport: Menethil -> Valgarde"] = {
47148,
},
["Script Cast Summon Image of Drakuru 02"] = {
47149,
},
["[PH] Teleport: Valiance Keep -> Stormwind"] = {
47151,
},
["[PH] Teleport: Valiance Keep -> Westguard"] = {
47152,
},
["[PH] Teleport: Westguard -> Valiance Keep"] = {
47153,
},
["¡Machacado!"] = {
47154,
167348,
167357,
167847,
167862,
172129,
172130,
172131,
254876,
446139,
460430,
460643,
},
["[PH] Teleport: Durotar -> Warsong Hold"] = {
47155,
},
["[PH] Teleport: Warsong Hold -> Durotar"] = {
47156,
},
["[PH] Teleport: Vengeance Landing -> Warsong Hold"] = {
47157,
},
["[PH] Teleport: Warsong Hold -> Vengeance Landing"] = {
47158,
},
["Cebo de Tu'u'gwar"] = {
47159,
},
["[PH] Teleport: Tirisfal -> Vengeance Landing"] = {
47160,
},
["[PH] Teleport: Vengeance Landing -> Tirisfal"] = {
47161,
},
["[PH] Teleport: Unu'pe -> Moa'ki"] = {
47162,
},
["[PH] Teleport: Moa'ki -> Unu'pe"] = {
47163,
},
["[PH] Teleport: Moa'ki -> Kamagua"] = {
47164,
},
["[PH] Teleport: Kamagua -> Moa'ki"] = {
47165,
},
["Convertir recolector de cosecha"] = {
47166,
},
["Invocar a recolector transformado"] = {
47167,
},
["Force Prison (Blue)"] = {
47169,
},
["Empalar Leviroth"] = {
47170,
},
["Brewfest - Dark Iron Attack - Assign Kill Credit"] = {
47171,
},
["Cosmetic - Underwater Blood (no sound)"] = {
47172,
},
["Brewfest - Dark Iron Attack - Intro - Assign Kill Credit"] = {
47173,
},
["Infectar trol de hielo"] = {
47176,
},
["Plague Effect Self"] = {
47178,
},
["Floppy se convierte en el almuerzo"] = {
47184,
},
["Visión espiritual"] = {
47189,
243544,
},
["Incienso espiritual de Toalu'u"] = {
47190,
},
["Arrasar con fuego"] = {
47207,
},
["Burninate Kill Credit"] = {
47208,
},
["Escarbar en busca de comida"] = {
47209,
47210,
47211,
},
["Invocar cachorro"] = {
47212,
},
["Invocar liebre pataneve"] = {
47213,
},
["Efecto de Quemar"] = {
47214,
},
["Infusión rúnica"] = {
47215,
48846,
},
["Colmillos penetrantes"] = {
47216,
392053,
392054,
461850,
},
["Ira espumosa"] = {
47217,
111405,
},
["Autorizado para teletransporte"] = {
47219,
},
["Ribbon Pole Channel Trigger ERROR msg"] = {
47227,
},
["Paracaídas de prácticas de Palanqueta"] = {
47228,
},
["Crear grog oscuro de Mack"] = {
47244,
},
["Zurullo"] = {
47254,
47255,
},
["Carta ardiendo"] = {
47256,
},
["Prisión Anub'ar"] = {
47272,
},
["Prisión de Bruma de Hielo"] = {
47273,
},
["Invocar a Escabroso"] = {
47276,
},
["Portal: Upper Naxxanar (Alliance)"] = {
47278,
},
["Borean Tundra - Quest - Last Rites Credit"] = {
47279,
},
["Cristal luminoso"] = {
47280,
},
["Tsunami de Oacha'noa"] = {
47281,
},
["Smoulder"] = {
47285,
},
["Tragar cerveza"] = {
47290,
},
["Recolectando sangre negra de Yogg-Saron"] = {
47291,
},
["Crear el Ojo de los profetas"] = {
47293,
},
["Invocar arañas dráknidas"] = {
47302,
},
["Invocar a invasor Anub'ar"] = {
47303,
},
["Confalón de batalla Grito de Guerra"] = {
47304,
},
["Cargas explosivas potentes"] = {
47305,
47306,
},
["Strip Detect Drakuru 02"] = {
47308,
},
["Quest - Jormungar Explosion Summon Object"] = {
47309,
47924,
47925,
},
["Desarme de Cerveza Temible"] = {
47310,
},
["Quest - Jormungar Explosion Spell Spawner"] = {
47311,
},
["Invocar carne de jormungar"] = {
47315,
},
["Script Cast Summon Image of Drakuru 03"] = {
47316,
},
["Invocar mamut herido"] = {
47318,
},
["Toss Boulder 2"] = {
47320,
},
["Dragonblight Test Spell 01"] = {
47321,
},
["Generic Dummy - (10y) - LAB"] = {
47323,
},
["Crear objeto: paracaídas de prácticas de Palanqueta"] = {
47326,
},
["TAR Pedestal - Armor, Cloth & Leather"] = {
47327,
},
["¡Golpe directo!"] = {
47328,
},
["Compulsión rúnica"] = {
47329,
},
["Giant Aura (Visual)"] = {
47330,
},
["Tiene cerveza de la Camarera Hierro Negro"] = {
47331,
},
["Toss Boulder 3"] = {
47332,
},
["Enviar primera jarra"] = {
47333,
176346,
},
["Ley Line Beam (no cast kit)"] = {
47334,
},
["Cyclone Impact Visual (Blue)"] = {
47335,
},
["Muerte de manipulador de cristal"] = {
47336,
55801,
55803,
55805,
},
["Invocar a escolta de bombardero de Palanqueta"] = {
47337,
},
["Objetivo de teletransporte de paracaidismo de Palanqueta"] = {
47338,
},
["Enviar segunda jarra"] = {
47339,
},
["Aturdimiento de la Camarera Hierro Negro"] = {
47340,
},
["Pedir segunda jarra"] = {
47344,
},
["Crear cerveza de la Camarera Hierro Negro"] = {
47345,
},
["Campo Arcano"] = {
47346,
},
["TAR Pedestal - Accessories"] = {
47347,
},
["TAR Pedestal - Enchantments"] = {
47348,
},
["TAR Pedestal - Gems"] = {
47349,
},
["TAR Pedestal - General Goods"] = {
47350,
},
["TAR Pedestal - Armor, Mail & Plate"] = {
47351,
},
["TAR Pedestal - Glyph, Cloth & Leather"] = {
47352,
},
["TAR Pedestal - Glyph, Mail & Plate"] = {
47353,
},
["TAR Pedestal - Weapons"] = {
47354,
},
["TAR Pedestal - Arena Organizer"] = {
47355,
},
["TAR Pedestal - Beastmaster"] = {
47356,
},
["TAR Pedestal - Paymaster"] = {
47357,
},
["TAR Pedestal - Teleporter"] = {
47358,
},
["TAR Pedestal - Trainer, Druid"] = {
47359,
},
["TAR Pedestal - Trainer, Hunter"] = {
47360,
},
["TAR Pedestal - Trainer, Mage"] = {
47361,
},
["TAR Pedestal - Trainer, Paladin"] = {
47362,
},
["TAR Pedestal - Trainer, Priest"] = {
47363,
},
["TAR Pedestal - Trainer, Rogue"] = {
47364,
},
["TAR Pedestal - Trainer, Shaman"] = {
47365,
},
["TAR Pedestal - Trainer, Warlock"] = {
47366,
},
["TAR Pedestal - Trainer, Warrior"] = {
47367,
},
["TAR Pedestal - Fight Promoter"] = {
47368,
},
["Aura de control de Enviar jarra"] = {
47369,
},
["Selector de objetivo de Enviar jarra"] = {
47370,
176341,
},
["Cerveza de la Camarera Hierro Negro"] = {
47371,
47376,
},
["Enviar espuma de jarra DESHABILITADO"] = {
47372,
},
["Estado de ritual de chamán del ocaso"] = {
47373,
},
["Anillo de control de foco de línea Ley"] = {
47374,
},
["Invocar a esbirro Cerveza Temible"] = {
47375,
},
["Dark Brewmaiden's Stun (consume brew)"] = {
47377,
},
["Gloria de los ancestros"] = {
47378,
},
["Bendición de Bruma de Hielo"] = {
47379,
},
["Salto Bruma de Hielo"] = {
47380,
},
["Reagent Check (Frozen Mojo)"] = {
47381,
},
["Invocar máquina topo de Thor Modan"] = {
47384,
47385,
},
["Reagent Check (Zim'Bo's Mojo)"] = {
47386,
},
["Invocar a atacante enano férrero"] = {
47387,
},
["Reagent Check (Desperate Mojo)"] = {
47389,
},
["The Focus on the Beach: Ley Line Focus Bunny Beam"] = {
47390,
},
["Información de la línea Ley"] = {
47391,
47473,
47636,
},
["The Focus on the Beach: Quest Complete"] = {
47392,
},
["The Focus on the Beach: Quest Completion Script"] = {
47393,
},
["Bendición de Kurun"] = {
47394,
},
["Icemist Invisibility"] = {
47395,
},
["See Icemist Invisibility"] = {
47396,
},
["Invocar cáscara"] = {
47400,
},
["Apertura de prisión de Bruma de Hielo"] = {
47402,
},
["Strip Detect Drakuru 03"] = {
47403,
},
["Thor Modan Mole Machine (Alt)"] = {
47404,
},
["Script Cast Summon Image of Drakuru 04"] = {
47405,
},
["Direbrew's Disarm (precast)"] = {
47407,
},
["Reagent Check (Sacred Mojo)"] = {
47408,
},
["Direbrew's Disarm (grow)"] = {
47409,
},
["Trigger Thor Modan Mole"] = {
47410,
},
["Direbrew's Disarm (spin)"] = {
47411,
},
["Abriendo prisión Anub'ar"] = {
47412,
},
["Summon Fizzcrank Bomber Flyby 01"] = {
47413,
},
["Summon Fizzcrank Bomber Flyby 02"] = {
47414,
},
["Aliento helado"] = {
47415,
57477,
64640,
64649,
131084,
143773,
154524,
166636,
221297,
223084,
374112,
374166,
374169,
374170,
386992,
392281,
397048,
415054,
415055,
466560,
},
["Invisibilidad de Agmar"] = {
47417,
47418,
},
["Aliento de vermis de escarcha"] = {
47420,
47421,
174092,
},
["Llamar a jinete de guerra Kor'kron"] = {
47423,
},
["Comandante del aire Kor'kron"] = {
47424,
},
["Frost Wyrm Hunter Visual"] = {
47428,
},
["Indigesto"] = {
47430,
},
["Capturar engendro jormungar"] = {
47431,
},
["Revancha de minero"] = {
47432,
},
["Gran azul"] = {
47434,
47438,
},
["Raspar flema corrosiva"] = {
47435,
},
["Aterrar bestia de añublo"] = {
47441,
63507,
},
["¡Estás embarrilado!"] = {
47442,
51413,
},
["Chillido contagiado"] = {
47443,
47444,
},
["¡Ya no estás embarrilado!"] = {
47445,
},
["Flema corrosiva"] = {
47447,
47611,
238666,
1291405,
1291478,
1293292,
1293295,
1293979,
1294089,
1295193,
},
["Aparición de necrófago resucitado"] = {
47448,
},
["Force Captured Jormungar Spawn"] = {
47451,
},
["Canal de ritual de chamán del ocaso"] = {
47452,
},
["Invocar a luchador de Palanqueta"] = {
47453,
},
["Botiquín de campo"] = {
47454,
},
["Invocar a miembro de tribu colmillarr"] = {
47455,
},
["Worgen Transform Spell"] = {
47456,
},
["Worgen Transform - Male"] = {
47457,
},
["Worgen Transform - Female"] = {
47458,
},
["Estado de escudo de fuerza azul"] = {
47459,
},
["Fizzcrank Pilot - Gett Off Plane"] = {
47460,
},
["Canalizar Tejerrunas"] = {
47463,
},
["Autoaturdimiento de necrófago resucitado"] = {
47466,
},
["Amuleto de control de foco de línea Ley"] = {
47469,
},
["Atop the Woodlands: Ley Line Focus Kill Credit Bunny Beam"] = {
47472,
},
["Estrangular"] = {
47476,
51131,
55314,
55334,
66018,
68265,
91791,
155614,
155615,
155618,
187749,
265284,
265639,
320601,
451014,
1304538,
1304539,
1304540,
1304548,
1304606,
1306144,
},
["Roer"] = {
47481,
91800,
116069,
260563,
263856,
295953,
346848,
},
["Acurrucarse"] = {
47484,
83010,
91838,
},
["Mole Machine Port Schedule"] = {
47489,
},
["Siphon Life Visual"] = {
47503,
},
["Summon Mole Machine PoV Bunny"] = {
47512,
},
["Invocar máquina topo"] = {
47514,
62899,
62919,
265404,
267936,
},
["Égida divina"] = {
47515,
47753,
238061,
385515,
},
["Mole Machine Player Hide and Root"] = {
47521,
},
["Teletransporte de máquina topo a Tragapenas"] = {
47523,
},
["Captar demonios"] = {
47524,
},
["Helada mental"] = {
47528,
53550,
173047,
282151,
283490,
413672,
},
["Corteza de los caminantes"] = {
47530,
},
["Camera Shake - Small"] = {
47533,
105196,
143583,
203288,
203289,
203746,
210428,
},
["Encoger de miedo"] = {
47534,
54196,
72321,
342900,
},
["Rapto"] = {
47536,
1256849,
1256851,
1256853,
1257067,
1257068,
1257128,
1286687,
1286688,
},
["Penitencia"] = {
47540,
47666,
47750,
47757,
47758,
54518,
54520,
66097,
66098,
69905,
69906,
71139,
163290,
163291,
165721,
171130,
171131,
172098,
172099,
175944,
176067,
176472,
176474,
186499,
186720,
186723,
186724,
196997,
196998,
197419,
198070,
222410,
222411,
222416,
234607,
234611,
241463,
241466,
262878,
262879,
270501,
279093,
279094,
279095,
279096,
279097,
279098,
281469,
284578,
284588,
284593,
284594,
284595,
284596,
286440,
286441,
286461,
315418,
315419,
332737,
1232567,
1232571,
},
["Extraer poder"] = {
47542,
48508,
48627,
118018,
119355,
119360,
119387,
122547,
122551,
124014,
124967,
179960,
180185,
196090,
216976,
216977,
216978,
216983,
227503,
227961,
227963,
227973,
227974,
227975,
227976,
229576,
229577,
231522,
231541,
231610,
242734,
269116,
332372,
332373,
332376,
332387,
332388,
332403,
332432,
332433,
},
["Prisión congelada"] = {
47543,
47854,
287496,
},
["Utgarde Pinnacle Gauntlet Periodic"] = {
47546,
},
["Utgarde Pinnacle Gauntlet Effect"] = {
47547,
},
["Crear corteza de los caminantes"] = {
47550,
},
["Nube helada"] = {
47563,
47574,
47579,
47593,
47594,
60020,
},
["Potenciar arma de runas"] = {
47568,
89831,
172986,
317230,
358225,
392962,
392963,
1230959,
1231100,
},
["Strengthen the Ancients: On Interact Dummy to Woodlands Walker"] = {
47575,
},
["Dispersión"] = {
47585,
65544,
79811,
120044,
156868,
164444,
165766,
173206,
201250,
201251,
201257,
221172,
247073,
373016,
397275,
397276,
397278,
445951,
},
["Congelado"] = {
47589,
47591,
76894,
78177,
79335,
82772,
125234,
127416,
129091,
129092,
129148,
134334,
136892,
143775,
143776,
143777,
149939,
150464,
150465,
150466,
151107,
154817,
159257,
159283,
159350,
165266,
174050,
174955,
185114,
185115,
185116,
200354,
206603,
207074,
212647,
219812,
222538,
236666,
245530,
251709,
276748,
283375,
285704,
285708,
287159,
287490,
288004,
289963,
289964,
290089,
290090,
295807,
298018,
305781,
314884,
335952,
353116,
372517,
373022,
373593,
373933,
374005,
374118,
374401,
374886,
374986,
375659,
384390,
389203,
390532,
400554,
440579,
466571,
1244439,
1259638,
1271762,
1271763,
1285777,
1287413,
},
["Freezing Cloud Periodic (Left)"] = {
47590,
},
["Freezing Cloud Periodic (Right)"] = {
47592,
},
["Cosmetic - Tecahuna Spirit Beam"] = {
47601,
},
["Invocar al antiguo rey Drakkari"] = {
47602,
},
["Romperrunas de Gavrock"] = {
47604,
},
["Atop the Woodlands: Quest Complete"] = {
47614,
},
["Atop the Woodlands: Quest Completion Script"] = {
47615,
},
["Inocular vida salvaje"] = {
47627,
47628,
},
["Flema de tósigo de Tecahuna"] = {
47629,
},
["Talismán de control de foco de línea Ley"] = {
47634,
},
["The End of the Line: Ley Line Focus Bunny Beam"] = {
47635,
},
["The End of the Line: Quest Complete"] = {
47637,
},
["The End of the Line: Quest Completion Script"] = {
47638,
},
["Spirit Particles (purple), super big"] = {
47651,
},
["Snowfall Elk Credit"] = {
47664,
},
["Arctic Grizzly Credit"] = {
47665,
},
["Despertar a subjefe"] = {
47669,
},
["Despertar a Gortok"] = {
47670,
},
["Aguante poderoso"] = {
47672,
},
["Mover Ligar visión"] = {
47673,
},
["Consola de control de acceso"] = {
47674,
},
["Inoculado recientemente"] = {
47675,
},
["Mole Machine Player Land"] = {
47676,
},
["Jormungar Tunnel Passive"] = {
47677,
},
["Ice Bore Passive"] = {
47678,
},
["Agro de antiguo Drakkari"] = {
47681,
},
["Rune Credit 1"] = {
47682,
},
["Rune Credit 2"] = {
47683,
},
["Rune Credit 3"] = {
47684,
},
["Rune Credit 4"] = {
47685,
},
["Chaotic Rift Visual"] = {
47686,
},
["Chaotic Rift Aura"] = {
47687,
47733,
},
["Ráfaga de energía caótica"] = {
47688,
},
["Summon Mole Machine Minion Summoner"] = {
47690,
},
["Summon Mole Machine Target Picker"] = {
47691,
},
["Invocar ánima Arcana"] = {
47692,
},
["Aparición: relámpago azul"] = {
47693,
227547,
},
["Cadenas de cristal"] = {
47698,
50997,
57050,
},
["Corteza de cristal"] = {
47699,
},
["Congelar cristal"] = {
47700,
},
["Tocar gongs"] = {
47701,
},
["Unión profana"] = {
47702,
47703,
50254,
},
["Grand Magus Telestra (Arcane) Visual"] = {
47704,
},
["Grand Magus Telestra (Fire) Visual"] = {
47705,
},
["Grand Magus Telestra (Frost) Visual"] = {
47706,
},
["Summon Telestra Clone (Fire)"] = {
47707,
},
["Summon Telestra Clone (Arcane)"] = {
47708,
},
["Summon Telestra Clone (Frost)"] = {
47709,
},
["Invocar clones de Telestra"] = {
47710,
},
["Telestra Clone Dies (Fire)"] = {
47711,
},
["Telestra Clone Dies (Frost)"] = {
47712,
},
["Telestra Clone Dies (Arcane)"] = {
47713,
},
["Telestra vuelve a aparecer"] = {
47714,
},
["Encantar plantilla"] = {
47715,
},
["Carga Cerveza Temible"] = {
47718,
},
["Extracción de Escarcha"] = {
47722,
47724,
50239,
},
["Pincho de hielo"] = {
47729,
56937,
441380,
441382,
441383,
441385,
},
["Gong Effect"] = {
47730,
},
["Chaotic Rift Summon Aura"] = {
47732,
47742,
},
["Ráfaga de energía caótica cargada"] = {
47737,
},
["Danza del caballero de la Muerte"] = {
47739,
},
["Mundo de las sombras"] = {
47740,
},
["Criatura de sombra"] = {
47741,
47749,
},
["Ira de Jin'arrak"] = {
47744,
},
["Cerrar fallas"] = {
47745,
},
["Maldición de Jin'arrak"] = {
47746,
},
["Cargar fallas"] = {
47747,
},
["Escudo de falla"] = {
47748,
},
["Combinar partes del plano"] = {
47752,
},
["Disciplina de escudo"] = {
47755,
197045,
},
["Pozo de gravedad"] = {
47756,
47765,
79244,
79245,
79249,
79251,
79332,
79333,
83572,
83578,
89496,
92475,
95760,
132965,
175931,
175932,
186085,
225927,
225929,
225938,
246333,
246334,
246335,
246336,
246338,
246339,
249468,
395771,
396051,
396052,
396460,
396477,
396478,
1232394,
1255851,
1255854,
1255855,
1285488,
1285591,
1285594,
1285595,
1285630,
1285936,
1285937,
1285938,
},
["Dark Iron Light Aura, Blue"] = {
47759,
},
["Dark Iron Light Aura, Red"] = {
47760,
},
["Efecto de Pozo de gravedad"] = {
47764,
},
["Cosmetic - Gan'Jo Spirit Beam"] = {
47767,
},
["Headless Horseman Matron Quest Accepted"] = {
47768,
},
["Tirar dados"] = {
47770,
},
["Evento de matrona"] = {
47771,
},
["Headless Horseman - Quest Credit, 2"] = {
47775,
},
["Lanzar los huesos"] = {
47776,
95214,
265241,
},
["Quitar nieve"] = {
47778,
},
["Warsong Hold Teleport - Up To Top"] = {
47783,
},
["Warsong Hold Teleport - Down to Ground Level"] = {
47785,
},
["Distinción del Señor Supremo"] = {
47786,
47787,
},
["Espíritu guardián"] = {
47788,
48153,
97983,
122845,
289623,
289626,
1247928,
},
["Trampa Arcana"] = {
47789,
199765,
207137,
223784,
223785,
223787,
232986,
232987,
232988,
},
["Trampa arcana"] = {
47790,
235914,
235917,
235922,
287411,
1231799,
1238301,
},
["Lanzar pasajero"] = {
47792,
62324,
195628,
},
["Invocar gólem de guerra"] = {
47794,
},
["Limpieza fría"] = {
47795,
},
["War Golem Charge Credit"] = {
47797,
},
["Invocar restos de momia"] = {
47798,
},
["Cargar gólem de guerra"] = {
47799,
},
["Passenger Proxy Test"] = {
47803,
},
["Rabia impresionante"] = {
47806,
},
["Enfoque de sanación"] = {
47807,
1247166,
},
["Mina terrestre Grito de Guerra"] = {
47839,
},
["Cosmetic - Purple Ghost Aura"] = {
47840,
},
["Sierra de carne"] = {
47849,
47909,
52054,
52055,
},
["Rayo de la Plaga"] = {
47850,
},
["Ruta de vuelo - Escudo de Tránsito a El Saliente Ámbar"] = {
47851,
},
["Ruta de vuelo - Escudo de Tránsito a Bastión Grito de Guerra"] = {
47852,
},
["Ruta de vuelo - Escudo de Tránsito a la Fortaleza Denuedo"] = {
47853,
},
["Velocidad superior"] = {
47898,
74256,
},
["Supersalud"] = {
47900,
},
["Vitalidad de Colmillarr"] = {
47901,
},
["Sangre y truenos"] = {
47902,
128206,
128207,
128210,
384277,
},
["Aceite de maná excepcional"] = {
47904,
},
["Invocar gólem de guerra cargado"] = {
47910,
},
["PEM"] = {
47911,
},
["You're a ...! (Parent)"] = {
47912,
},
["You're a...! (NPC)"] = {
47913,
55720,
55721,
55722,
55723,
55724,
55725,
55726,
55727,
},
["Montar sobre el zombi"] = {
47914,
},
["Hacer zombi de peste"] = {
47915,
},
["Combustible"] = {
47916,
99296,
},
["Control de tanque de asedio"] = {
47917,
47963,
},
["Llamar a trituradora de Xink"] = {
47919,
},
["Trituradora de Xink"] = {
47920,
},
["Lanzar hojas serradas"] = {
47921,
},
["Inmunidad de Martillo Furioso"] = {
47922,
},
["Aturdido"] = {
47923,
65918,
78320,
186850,
186862,
186869,
204833,
211328,
220876,
238574,
262964,
265396,
280372,
285248,
311225,
311722,
315207,
316482,
322663,
333930,
338719,
347999,
365127,
365472,
372162,
375320,
377605,
378144,
382437,
385486,
406276,
421159,
442293,
444416,
448977,
451984,
461005,
463855,
469959,
473338,
1214201,
1215194,
1220897,
1222735,
1222894,
1234701,
1235707,
1236587,
1240079,
1245280,
1254899,
1256130,
1283974,
1287544,
1287582,
1288328,
1289584,
1291560,
1291583,
1293856,
1297796,
1298568,
1304390,
1306221,
},
["You're NOT a ...! (Player)"] = {
47926,
},
["[DND] Force Response - Salute (2. Emote)"] = {
47928,
},
["[DND] Force Response - Salute (1. Target)"] = {
47933,
},
["[DND] Force Response - Salute (0. Aura)"] = {
47934,
},
["Destruir batería"] = {
47935,
},
["Púa de cristal"] = {
47936,
47941,
47942,
47943,
47944,
47947,
57067,
57616,
195320,
201953,
201959,
221312,
394037,
},
["Filo giratorio"] = {
47938,
153114,
153123,
153125,
153130,
153131,
153132,
153535,
153536,
153537,
153538,
153544,
153582,
153583,
153584,
153585,
153586,
153587,
153588,
153589,
175627,
175629,
175638,
175643,
175644,
416996,
416998,
417003,
429398,
1240684,
1240709,
},
["Recoger madera"] = {
47939,
66795,
160906,
161011,
275164,
},
["Cosmetic - Acid Burn"] = {
47946,
},
["Invocar púa de cristal"] = {
47954,
47955,
47956,
47957,
57077,
57078,
57080,
57081,
},
["Púas de cristal"] = {
47958,
57082,
57083,
140619,
200338,
200551,
200571,
224900,
},
["Rescatar a soldado malherido"] = {
47962,
},
["Equipo de reparación de emergencia"] = {
47966,
291601,
},
["Soldado rescatado"] = {
47967,
47968,
},
["¡Afina!"] = {
47969,
},
["Sangre de Loguhn"] = {
47970,
},
["The Liquid Fire of Elune: Blue Fire"] = {
47972,
},
["Baluarte del Señor de la Guerra"] = {
47975,
},
["Haz de conversión de la Plaga"] = {
47976,
},
["Escoba mágica"] = {
47977,
},
["Abrir jaula de Dun Argol"] = {
47978,
},
["Devolver pasajeros"] = {
47980,
},
["Taxi hipogrifo a Hibergarde"] = {
48013,
},
["Círculo demoníaco"] = {
48018,
60854,
62037,
104163,
149989,
227724,
227725,
227726,
227732,
237249,
268358,
1213640,
},
["Círculo demoníaco: Teletransporte"] = {
48020,
1213645,
},
["Cristal de armonización de línea Ley"] = {
48021,
},
["Liberar alma"] = {
48022,
173803,
182355,
327185,
364592,
1314358,
},
["Montura de El Jinete decapitado"] = {
48025,
},
["Elekk de guerra negro"] = {
48027,
},
["Reclusive Runemaster Quest Complete"] = {
48028,
},
["Foco de camarera"] = {
48032,
},
["Foco de la Camarera Negra"] = {
48033,
},
["Destruir estructura de Hibergarde"] = {
48034,
48035,
},
["Invocar a La Camarera"] = {
48041,
68270,
101286,
178422,
},
["Invocar a La Camarera Negra"] = {
48042,
68271,
101285,
},
["Orb Visual"] = {
48044,
},
["Usar cámara"] = {
48046,
},
["Iron Dwarf Snapshot Credit"] = {
48047,
},
["Canalizar orbe"] = {
48048,
},
["You're a ...! (Effects3)"] = {
48050,
},
["Imbuir ofrenda"] = {
48052,
},
["Frenar"] = {
48053,
99800,
248417,
248457,
},
["Start Gortok Event"] = {
48055,
},
["Espíritu de competición: participante (efecto)"] = {
48056,
},
["Espíritu de competición: ganador (efecto)"] = {
48057,
},
["Flor de cristal"] = {
48058,
},
["Colocar ofrenda"] = {
48059,
50564,
121172,
179799,
179800,
325839,
325842,
},
["Jin'arrak se alimenta"] = {
48060,
},
["Summon Offering Bunny"] = {
48061,
},
["Disfraz de sobrestante Runaférrea"] = {
48064,
},
["Vaina de semilla"] = {
48082,
},
["Raven Priest Visual"] = {
48083,
},
["Frío intenso"] = {
48094,
48095,
464340,
464341,
466326,
},
["Aliento de Fuego de cristal"] = {
48096,
57091,
},
["Calentamiento"] = {
48107,
195989,
200981,
201157,
224586,
224588,
308487,
346513,
},
["¡Una buena racha!"] = {
48108,
371924,
},
["Nature's Swiftness Cooldown Reduction (Shaman)"] = {
48109,
},
["Pergamino de intelecto"] = {
48114,
},
["Pergamino de espíritu"] = {
48116,
},
["Pergamino de regreso"] = {
48129,
48248,
60320,
60321,
60322,
60323,
60324,
60325,
60326,
60327,
60328,
60329,
60330,
60331,
60332,
60333,
60334,
60335,
},
["Respiración venenosa"] = {
48133,
59271,
63226,
63551,
144892,
454831,
454832,
470826,
470827,
1307204,
},
["Salpique de ácido"] = {
48136,
59272,
},
["Cannibalize Meat Visual"] = {
48141,
},
["Forgotten Aura"] = {
48143,
},
["Players Won - A - Summon Dark Iron Dwarf Plans"] = {
48145,
},
["Horseman's Conflagration Sound Throttle"] = {
48148,
},
["Horseman's Conflagration Sound"] = {
48149,
},
["Bunny Immolation"] = {
48150,
},
["Guardia cuervo"] = {
48154,
220982,
},
["Espíritu de competición: participante"] = {
48163,
},
["Espíritu de competición: ganador"] = {
48164,
},
["Fuego interno"] = {
48168,
165720,
423539,
423543,
423547,
427346,
427347,
428916,
428932,
429091,
429103,
429158,
429159,
430189,
444608,
1240031,
},
["Bendición de la Luz"] = {
48183,
54323,
71773,
71797,
182235,
182236,
286551,
319160,
334943,
1263768,
1278136,
1303796,
},
["Canal de Arugal"] = {
48185,
},
["Brewmaiden Despawn Control Aura"] = {
48186,
286718,
},
["You're a...! (Player Test #2)"] = {
48187,
},
["Frasco de añublo"] = {
48188,
},
["You're a ...! (Player Test #2 possess me)"] = {
48192,
},
["Jin'arrak Kill Credit"] = {
48194,
},
["Surgimiento de azotador esmeralda"] = {
48195,
},
["Contagiado"] = {
48196,
178175,
268452,
268459,
289012,
290224,
323292,
1242597,
1271199,
},
["Fuego recto"] = {
48198,
334936,
335481,
338556,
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
["Encontrar zombi"] = {
48199,
},
["Aura de sanador"] = {
48200,
},
["Lanzar añublo"] = {
48201,
},
["Arugal Hulk Out Channel"] = {
48202,
},
["Kodo entregado"] = {
48203,
48204,
},
["Cerveza amarga"] = {
48208,
68272,
110168,
118256,
},
["Bomba de añublo"] = {
48211,
48212,
69582,
71088,
83021,
289897,
289898,
},
["Fuego de bruja vieja Desuelladragones"] = {
48213,
},
["Recoger muestras de energía"] = {
48218,
},
["Baraja de Pícaros"] = {
48221,
48234,
48235,
48236,
48238,
92241,
},
["Machacar"] = {
48222,
48223,
48224,
49639,
50234,
59330,
64146,
64147,
65038,
65201,
73166,
106382,
106384,
106385,
118573,
118576,
150660,
151963,
152417,
180183,
180184,
187819,
188081,
188887,
192373,
195350,
220626,
226287,
229024,
266288,
455487,
1323192,
1328843,
},
["Ejecutar prisionero Renegado"] = {
48227,
},
["Agarrar esqueleto"] = {
48232,
48285,
},
["Baraja de Espadas"] = {
48239,
48240,
48242,
48244,
92242,
},
["Tajo en la cabeza"] = {
48245,
},
["Bola llameante"] = {
48246,
},
["Tarot misterioso"] = {
48247,
},
["Lanzar cerveza de la Fiesta de la Cerveza"] = {
48249,
},
["Amago arriesgado"] = {
48250,
},
["Prototipo de Aguja neural"] = {
48252,
},
["Impacto de Prototipo de Aguja neural"] = {
48254,
},
["Rugido fulminador"] = {
48256,
59267,
183270,
241962,
253433,
253787,
330118,
},
["Runa de Asvior"] = {
48262,
},
["Veterano de la Tercera Guerra"] = {
48263,
316714,
},
["Runa de Ubbi"] = {
48264,
},
["Avance de la Muerte"] = {
48265,
},
["Preparativos para el ritual"] = {
48267,
459296,
},
["Contenedor de ratas"] = {
48268,
},
["Invocar a canalizadora ritual 1"] = {
48271,
},
["¡No dejes que se levanten!: Invocar rata"] = {
48272,
},
["Invocar a canalizadora ritual 2"] = {
48274,
},
["Invocar a canalizadora ritual 3"] = {
48275,
},
["Ritual de la espada"] = {
48276,
54148,
54159,
},
["Golpe ritual"] = {
48277,
48331,
59930,
},
["Velocidad de giro"] = {
48279,
},
["Lanzar arpón"] = {
48283,
48642,
51368,
59633,
76881,
99861,
195475,
197751,
209476,
292968,
298490,
298493,
343058,
},
["Lanzar esqueleto"] = {
48284,
},
["Tajo doloroso"] = {
48286,
224701,
},
["Mordedura poderosa"] = {
48287,
59840,
135340,
210575,
270595,
},
["Embate con maza"] = {
48288,
50731,
123649,
},
["Fusta del Embate"] = {
48290,
},
["Putrefacción fétida"] = {
48291,
59300,
193367,
204910,
204911,
228397,
228838,
232408,
},
["Tajo oscuro"] = {
48292,
169621,
193211,
247157,
},
["Cadena de Evocallamas"] = {
48293,
},
["Aterrar"] = {
48294,
48295,
59301,
59302,
},
["Controlar propagador de añublo"] = {
48296,
},
["Entregar riendas"] = {
48297,
49285,
},
["Fresh Remounts: Plague Spigot"] = {
48298,
},
["Fresh Remounts: Skeletal Warhorse Transform"] = {
48304,
},
["Gossip NPC Appearance - All, Spirit of Competition"] = {
48305,
},
["Elegir espíritu"] = {
48306,
},
["Channel Ymiron -> Spirit"] = {
48307,
},
["King Spirit 01 Visual"] = {
48308,
},
["Curar infección"] = {
48309,
334204,
},
["Haz del Escudo de Tránsito"] = {
48310,
},
["King Spirit 02 Visual"] = {
48311,
},
["King Spirit 03 Visual"] = {
48312,
},
["King Spirit 04 Visual"] = {
48313,
},
["Hyena Stalking Search Periodic"] = {
48314,
},
["Hyena Stalking Search Effect"] = {
48315,
},
["Channel Spirit -> Ymiron"] = {
48316,
},
["Pesadilla"] = {
48319,
96670,
109955,
151174,
162802,
200180,
209769,
209911,
210314,
233168,
373391,
373394,
386648,
},
["Letrina"] = {
48321,
48339,
},
["Indispuesto"] = {
48323,
53017,
},
["Indispuesto II"] = {
48324,
},
["Invocar a Grom'thar el Portador del Trueno"] = {
48328,
},
["Crear grano ámbar"] = {
48330,
},
["Volverse mono"] = {
48332,
48333,
120210,
120213,
121513,
289050,
},
["Cadenas de Tur"] = {
48334,
48398,
48399,
},
["Letrina II"] = {
48340,
},
["Indispuesto III"] = {
48341,
},
["Quejido"] = {
48343,
},
["Transitus Shield Beam Branch (L to R)"] = {
48344,
},
["Bombas de herrero de asedio"] = {
48345,
},
["A Means to an End: Summon Levine Family Termite"] = {
48346,
},
["Bombard the Ballistae: FX Master"] = {
48347,
},
["Exclamación de emoticono"] = {
48348,
},
["Punto de emoticono"] = {
48349,
},
["Bombard the Ballistae: Ballista Bow"] = {
48351,
},
["Bombard the Ballistae: Ballista Frame"] = {
48352,
},
["Bombard the Ballistae: Ballista Missile"] = {
48353,
},
["Bombard the Ballistae: Ballista Wheel"] = {
48354,
},
["Wintergarde Invisibility Type A"] = {
48355,
},
["See Wintergarde Invisibility"] = {
48356,
},
["Wintergarde Invisibility Type B"] = {
48357,
},
["See Wintergarde Invisibility Type B"] = {
48358,
},
["Pellejo bombona de Tua'kea"] = {
48359,
},
["Daño"] = {
48360,
106550,
250589,
326667,
332133,
},
["Helpless Wintergarde Villager Aggro Aura"] = {
48361,
48362,
},
["Rescatar a habitante"] = {
48363,
},
["Comandante de grifos de Hibergarde"] = {
48365,
},
["Árbol de la vida"] = {
48371,
53691,
180987,
193180,
282976,
},
["Pinchar herida"] = {
48374,
70278,
81087,
175987,
184252,
222786,
},
["Transitus Shield Beam Branch (R to L)"] = {
48375,
},
["Arremetida con martillo"] = {
48376,
52773,
},
["Efecto pesadilla"] = {
48379,
},
["Fuente de espíritu"] = {
48380,
48381,
59320,
59321,
},
["Gruñido de letrina"] = {
48382,
},
["Crear haz de fuente de espíritu"] = {
48385,
},
["Invocar fuente de espíritu"] = {
48386,
},
["Transitus Shield Beam Impact Center"] = {
48387,
},
["Llamar a grifo de Hibergarde"] = {
48388,
},
["Soltar habitante"] = {
48397,
},
["Zanahoria pinchada en un palo"] = {
48401,
48534,
48556,
},
["Velocidad de cuervo"] = {
48403,
},
["Wintergarde Gryphon Station Marker"] = {
48404,
},
["Espíritu de competición"] = {
48406,
},
["Esencia de competición"] = {
48408,
},
["Detonación de runa"] = {
48416,
48419,
55030,
55031,
62526,
62527,
},
["Strip Detect Drakuru 04"] = {
48417,
},
["Termitas de la familia Levine"] = {
48427,
},
["Lanzar roca de hueso"] = {
48430,
},
["Llamas humeantes"] = {
48454,
48460,
288924,
},
["Agua de fuego de la boticaria"] = {
48455,
},
["Humo de trituradora"] = {
48456,
},
["Chispas de trituradora"] = {
48457,
},
["Shredder Sparks Periodic"] = {
48458,
},
["Shredder Aura"] = {
48471,
},
["Transform - Stabled Pet Appearance"] = {
48478,
},
["Antorcha verdeante"] = {
48481,
},
["Heridas infectadas"] = {
48484,
58180,
172733,
177144,
177335,
177336,
202214,
345208,
345209,
354571,
1259113,
},
["Marinero de cubierta del Embate: cubo de agua"] = {
48490,
},
["Disparar flecha mágica"] = {
48497,
48530,
},
["Transform - Valiance Keep Footman Spectator"] = {
48498,
},
["Eclipse (Solar)"] = {
48517,
},
["Eclipse (Lunar)"] = {
48518,
},
["Sinner's Folly Fire Bunny: Periodic Fire Aura"] = {
48522,
},
["Montar sobre trituradora"] = {
48533,
60944,
65765,
164101,
},
["Cortocircuito"] = {
48548,
51832,
52177,
61513,
65865,
257879,
266031,
266032,
266034,
267068,
267069,
277318,
277334,
277338,
291169,
294185,
297127,
297128,
299822,
300879,
301155,
301158,
361544,
393815,
397918,
430120,
466093,
467542,
472990,
474487,
474490,
474492,
1216193,
1216194,
1217752,
1217756,
1299991,
},
["Cenizas de Vordrassil"] = {
48549,
},
["Invocar espíritu de Ursoc"] = {
48550,
},
["Martillo de tormenta vengativo"] = {
48551,
48552,
48553,
},
["Látigo rompecielos"] = {
48555,
},
["Retroceso"] = {
48558,
138619,
165566,
284516,
468073,
},
["Shadowfury Visual"] = {
48582,
},
["Golpe pétreo"] = {
48583,
126218,
317877,
},
["Invocar invocador de espíritu vengador"] = {
48586,
48587,
48588,
48589,
},
["Espíritus vengadores"] = {
48590,
},
["Periodic Heal Full Health Self"] = {
48591,
468568,
},
["Invocar espíritu vengador"] = {
48592,
48593,
},
["Invocar a Evocallamas"] = {
48595,
},
["Espíritu muere"] = {
48596,
},
["Ride Flamebringer Cue"] = {
48598,
},
["Runa de vinculación"] = {
48599,
48601,
},
["Montar a Evocallamas"] = {
48600,
},
["Hierro de marcar del sumo ejecutor"] = {
48603,
},
["Revolucionar"] = {
48604,
293930,
293938,
299588,
367561,
434415,
446764,
450453,
453617,
468246,
469917,
472457,
1260647,
},
["Flamebringer Summon Cue"] = {
48606,
},
["Entregar trituradora"] = {
48610,
},
["Invocar a fantasma Dalronn"] = {
48612,
},
["Invocar fantasma de Skarvald"] = {
48613,
},
["Tortura al torturador: impacto de hierro de marcar del sumo ejecutor"] = {
48614,
},
["Esencia obsidiana"] = {
48616,
},
["Desaparición de trituradora"] = {
48617,
},
["Log Ride Alliance 01"] = {
48621,
},
["Alliance Log Ride 01 Begin"] = {
48622,
},
["Birth Dead Visual"] = {
48624,
},
["Recolectando mena extraña"] = {
48625,
},
["Summon Gauntlet Mobs Periodic"] = {
48630,
59275,
},
["Summon Ymirjar Warrior - W"] = {
48631,
48632,
},
["Summon Ymirjar Harpooner - W"] = {
48633,
},
["Summon Ymirjar Harpooner - E"] = {
48634,
},
["Summon Ymirjar Witch Doctor - W"] = {
48635,
},
["Summon Ymirjar Witch Doctor - E"] = {
48636,
},
["Launch Harpoon Trigger"] = {
48641,
},
["Pet Toy - Fetch Stick - Change Action Trigger"] = {
48646,
},
["Espejo mágico de alma en pena"] = {
48648,
48679,
},
["Pet Toy - Fetch Stick - Come Here"] = {
48649,
},
["Pet Toy - Fetch Ball- Throw Ball"] = {
48650,
173368,
173388,
173409,
},
["Invocar al caballo de Ducal"] = {
48651,
},
["Ducal's Horse Trigger"] = {
48652,
},
["Horse Trigger - NPC"] = {
48653,
},
["The Perfect Dissemblance: Summon Priest's Footman"] = {
48654,
},
["The Perfect Dissemblance: Summon Player's Footman & Credit Credit"] = {
48655,
},
["Aceite ardiente"] = {
48677,
48764,
125427,
125428,
126528,
132737,
262612,
278119,
417499,
417500,
464973,
},
["Montar caballo de Ducal"] = {
48678,
},
["Invocar a huargen de Arroyoplata"] = {
48681,
},
["Escape from Silverbrook - Periodic Dummy"] = {
48682,
},
["Escape from Silverbrook Periodic"] = {
48683,
},
["Imbuir poder"] = {
48685,
300968,
},
["Aliento de deflagración sangrienta"] = {
48686,
56840,
},
["The Perfect Dissemblance: Quest Completion Script"] = {
48692,
},
["The Perfect Dissemblance: Quest Completion"] = {
48693,
},
["Estado de imbuir escudo de poder"] = {
48695,
},
["Invocar espíritu de competición"] = {
48704,
},
["Pet Toy - Fetch Stick - Has Stick"] = {
48708,
},
["Spirit of Competition Despawn Control Aura"] = {
48709,
},
["Invocar a explorador de la Alianza liberado"] = {
48710,
},
["Resguardo destructivo"] = {
48711,
},
["Vara de coacción"] = {
48712,
},
["Forzado"] = {
48714,
},
["Invocar esqueleto en llamas"] = {
48715,
},
["Invocar ensamblaje en llamas"] = {
48718,
},
["Correa de cuerda de mascota"] = {
48722,
},
["The Denouncement: Commander Jordan Kill Credit"] = {
48723,
},
["The Denouncement: Commander Jordan On Death"] = {
48724,
},
["The Denouncement: Lead Cannoneer Zierhut Kill Credit"] = {
48725,
},
["The Denouncement: Lead Cannoneer Zierhut On Death"] = {
48726,
},
["The Denouncement: Blacksmith Goodman Kill Credit"] = {
48727,
},
["The Denouncement: Blacksmith Goodman On Death"] = {
48728,
},
["The Denouncement: Stable Master Mercer Kill Credit"] = {
48729,
},
["The Denouncement: Stable Master Mercer On Death"] = {
48730,
},
["Buscabot de Quartoflash"] = {
48731,
},
["Explosión de mina"] = {
48732,
262348,
275096,
279826,
463740,
470687,
},
["Pulso destructivo"] = {
48733,
},
["Bombardeo destructivo"] = {
48734,
},
["Potencia de Resguardo destructivo"] = {
48735,
},
["Robot de repuesto"] = {
48737,
},
["Apaga a pisotones la runa nigromántica"] = {
48738,
},
["Primer interviniente Aleta Invernal"] = {
48739,
},
["Dejar dinamita"] = {
48740,
},
["Colocando una bomba de la Mina de Hibergarde"] = {
48741,
},
["Explosión de Mina de Hibergarde"] = {
48742,
},
["Upper Wintergarde Mine Credit"] = {
48744,
},
["Lower Wintergarde Mine Credit"] = {
48745,
},
["Activar mina superior"] = {
48746,
},
["Activar mina inferior"] = {
48747,
},
["Absorber imagen"] = {
48748,
},
["Alliance Log Ride Begin"] = {
48749,
},
["Imagen de necrólito de las profundidades ardientes"] = {
48750,
},
["Log Ride Alliance 00"] = {
48751,
},
["Pesca de osos"] = {
48752,
224216,
245603,
},
["A Fall from Grace: Bell Rung Dummy Aura"] = {
48753,
},
["Teleport to Nexus Rings DND"] = {
48755,
},
["A Fall from Grace: Ring Kissed Dummy Aura"] = {
48756,
},
["A Fall from Grace: Summon High Abbot Landgren"] = {
48757,
},
["Invocar objetivo de pesca"] = {
48758,
224214,
},
["A Fall from Grace: Bunny Force Cast"] = {
48759,
},
["Teleport to Gelidar DND"] = {
48760,
},
["Imagen del sacerdote cuervo Escarlata"] = {
48761,
48763,
},
["A Fall from Grace: Scarlet Raven Priest Image - Master"] = {
48762,
},
["A Fall from Grace: Quest Completion"] = {
48765,
},
["A Fall from Grace: Quest Completion Script"] = {
48769,
},
["Visión de Serinar"] = {
48770,
},
["A Fall from Grace: Kill Credit"] = {
48771,
},
["Eliminar disfraz y vista de Serinar"] = {
48772,
},
["A Fall from Grace: High Abbot Ride Vehicle"] = {
48773,
},
["A Fall from Grace: Quest Accept"] = {
48774,
},
["Haz sanador"] = {
48775,
98319,
98320,
98321,
98325,
98326,
98327,
261540,
262631,
},
["Destrero de la muerte de Acherus"] = {
48778,
445194,
},
["Iniciar trituradora"] = {
48779,
},
["Fuego pequeño"] = {
48780,
151561,
174148,
},
["Neltharion's Flame Fire Bunny: Periodic Fire Aura"] = {
48786,
},
["Llama de Neltharion"] = {
48790,
},
["Misil helechil"] = {
48791,
},
["Entereza ligada al hielo"] = {
48792,
58130,
58837,
66023,
292152,
},
["Fern Feeder Missile Effect"] = {
48793,
},
["Lanzar red"] = {
48794,
54997,
66474,
77682,
118558,
122254,
127667,
127668,
133308,
138436,
189459,
204790,
213977,
399933,
399935,
1258139,
},
["Fern Feeder Visual"] = {
48795,
},
["Wintergarde Invisibility Type C"] = {
48796,
},
["See Wintergarde Invisibility Type C"] = {
48797,
},
["Invisible Stalker Fern Feeder Missile"] = {
48798,
},
["Invisible Stalker Fern Feeder Missile Effect"] = {
48799,
},
["Inyector de sanación rúnica"] = {
48807,
67489,
},
["Muerte vinculante"] = {
48808,
},
["Vida vinculadora"] = {
48809,
},
["Desaparición de alma olvidada"] = {
48811,
},
["Renovar hostigador"] = {
48812,
},
["Kill Credit"] = {
48813,
97929,
51111,
52030,
52039,
52220,
52224,
52228,
52253,
52346,
52590,
52675,
52680,
53101,
55960,
59591,
59876,
60040,
60042,
63566,
64096,
64506,
65184,
66028,
66788,
67776,
68331,
68663,
70010,
70582,
70584,
70615,
71012,
71451,
73118,
74898,
75081,
75385,
75515,
76131,
77422,
77550,
77572,
77683,
78014,
78108,
78282,
78304,
78513,
83996,
84187,
84196,
84203,
84345,
84565,
85362,
85363,
85364,
85366,
85595,
85946,
88127,
88241,
88266,
88270,
88617,
88618,
88817,
88818,
89096,
89179,
89193,
89324,
89407,
89563,
89576,
89694,
90430,
91122,
91883,
92273,
92274,
92312,
92327,
92344,
92439,
92611,
93062,
93107,
93694,
94439,
94534,
94671,
97409,
97663,
97938,
98157,
98436,
98548,
98824,
99065,
102384,
102469,
102725,
102732,
102772,
102786,
102932,
103449,
103746,
103810,
104326,
104902,
104983,
105189,
105675,
106032,
106033,
106482,
106703,
118567,
125462,
142678,
149127,
151734,
151840,
151843,
153416,
153806,
153983,
153984,
153988,
153989,
154332,
154371,
155384,
155820,
156146,
156223,
156285,
156517,
156534,
156544,
156630,
156672,
156684,
156701,
156702,
156762,
156836,
156851,
156903,
157468,
157469,
157470,
157471,
157934,
158610,
159732,
160075,
161430,
161431,
162528,
162885,
162886,
162990,
165211,
165238,
167803,
169852,
170979,
176096,
177209,
177210,
177274,
177717,
177718,
180316,
181016,
181256,
181385,
183970,
185154,
185427,
185711,
186259,
186261,
186485,
188445,
188662,
188731,
189528,
189529,
189530,
191680,
197329,
197423,
198244,
198514,
198548,
199643,
199679,
202320,
202322,
202412,
202525,
202529,
202684,
203758,
204252,
204327,
205512,
206723,
207800,
207893,
209825,
209918,
210017,
210019,
210020,
210520,
211567,
211635,
212771,
213381,
216244,
216406,
216535,
220483,
224658,
227454,
227853,
227855,
228175,
228357,
228873,
228885,
228897,
229085,
229113,
229825,
229972,
230863,
230864,
230865,
230972,
231247,
231800,
231906,
232779,
233483,
240240,
241218,
241230,
243334,
243344,
243370,
243371,
243381,
243684,
244023,
244077,
244175,
244178,
244179,
244308,
244391,
244500,
244516,
244999,
245007,
245431,
245720,
245823,
245838,
245945,
245989,
245999,
246000,
246113,
246221,
247001,
247276,
247516,
248137,
248153,
248159,
248620,
248629,
248644,
248954,
249809,
249914,
249975,
250748,
250749,
250750,
251157,
251158,
251277,
251299,
251442,
251443,
252371,
252579,
252593,
252931,
252933,
253043,
253075,
253195,
253311,
253641,
253758,
254005,
254006,
254007,
254102,
254546,
254547,
254548,
254549,
254550,
254836,
254983,
256110,
256114,
256115,
256117,
256118,
256307,
256559,
256603,
258664,
258667,
258809,
261205,
261822,
261979,
262597,
262680,
262871,
262881,
263145,
265185,
265186,
265715,
265959,
266028,
266076,
267079,
267370,
267371,
267372,
267839,
268676,
268677,
268678,
268679,
268680,
268681,
268682,
268683,
268684,
268890,
268891,
268892,
269122,
269647,
269952,
271252,
272132,
272170,
272628,
273314,
273572,
273791,
274617,
275608,
276937,
277202,
277380,
278651,
278790,
278835,
278836,
279299,
280533,
280534,
280777,
280960,
281134,
281341,
281873,
282666,
282780,
282923,
283515,
283913,
283948,
283950,
283951,
283969,
284153,
284154,
284191,
284220,
284843,
285741,
285770,
285844,
287454,
288352,
288358,
288811,
289476,
290189,
290684,
290773,
290831,
290847,
291319,
291493,
291567,
292584,
292816,
293971,
294041,
296371,
296622,
296664,
297246,
298059,
298706,
298994,
299930,
299931,
300622,
301194,
301195,
301936,
302446,
303889,
304684,
304864,
305686,
305744,
305855,
305856,
306298,
306400,
306935,
307203,
309037,
309557,
309782,
310114,
311039,
311970,
311973,
312015,
314808,
315046,
315211,
315853,
315854,
315868,
315903,
315969,
316015,
316017,
316699,
316962,
316963,
316965,
316966,
316967,
317148,
317193,
317194,
317584,
317585,
317586,
317682,
317835,
317836,
317942,
317981,
318447,
319099,
319185,
319194,
320023,
320157,
322060,
323046,
325459,
325634,
325636,
326277,
326279,
326280,
326560,
326582,
326665,
326666,
326742,
326743,
327151,
327695,
327841,
329735,
330088,
330090,
330091,
330851,
331593,
331595,
331596,
331597,
331797,
331853,
331854,
331855,
331856,
335490,
335678,
336520,
336596,
336597,
338445,
339823,
340009,
340065,
340066,
342295,
343767,
343930,
343951,
344891,
345205,
345206,
345216,
345435,
345437,
345584,
345585,
345586,
345588,
345590,
345591,
345592,
345593,
345677,
345679,
345712,
345728,
345738,
345761,
345868,
345878,
345879,
345880,
345881,
345882,
345884,
345900,
345973,
346124,
346362,
346372,
346373,
347365,
347627,
348067,
348280,
348491,
350545,
351984,
352189,
352738,
353542,
354415,
355177,
355188,
355803,
355808,
355817,
357679,
358737,
359440,
360564,
360773,
360974,
361507,
361534,
361537,
361578,
361617,
361619,
363005,
364457,
364597,
364598,
364600,
364601,
365906,
365917,
369381,
369383,
369825,
369867,
370334,
370809,
372346,
372507,
372673,
372678,
372709,
372732,
372744,
372804,
373653,
373654,
376307,
376309,
377134,
377769,
377975,
384166,
387271,
387345,
387351,
387353,
392816,
395611,
396618,
396725,
397369,
397533,
398262,
398920,
398921,
404143,
405456,
407093,
414290,
414294,
420802,
421525,
426338,
428380,
431604,
433217,
438574,
438575,
447067,
447081,
447110,
456372,
456373,
456374,
456375,
456376,
456377,
456378,
456380,
456381,
456383,
456384,
456385,
456386,
456387,
456388,
1214460,
1214462,
1214925,
1219013,
1219360,
1224907,
1225345,
1225767,
1227170,
1227609,
1228054,
1232985,
1233378,
1237706,
1240873,
1240880,
1241265,
1245684,
1245686,
1245703,
1249396,
1249485,
1249617,
1250310,
1259238,
1260043,
1267119,
1270270,
1280063,
1280922,
1285209,
1285212,
1287692,
1293378,
1295153,
},
["Ver la Puerta de la Muerte"] = {
48814,
},
["Crear elixir de hierba tiniebla"] = {
48828,
},
["Forgotten Peasant Credit"] = {
48829,
},
["Forgotten Rifleman Credit"] = {
48830,
},
["Forgotten Knight Credit"] = {
48831,
},
["Forgotten Captain Credit"] = {
48832,
},
["Renovar infantería"] = {
48845,
},
["Furia feral"] = {
48848,
144865,
324835,
324836,
327144,
327146,
},
["Rugido aterrador"] = {
48849,
59422,
143426,
151545,
152235,
171155,
380730,
448449,
448452,
1245765,
1254373,
},
["Mordedura vengativa"] = {
48850,
},
["Golpe de tumba"] = {
48851,
48852,
59079,
59080,
},
["Puridad sanadora"] = {
48855,
},
["Tajo múltiple"] = {
48856,
},
["High Commander Halford Wyrmbane: Westguard Keep to Wintergarde Keep Taxi"] = {
48862,
},
["Hate Monster (Spar Buddy)"] = {
48863,
},
["Aura de los Olvidados"] = {
48864,
},
["Gracia perfumada"] = {
48865,
},
["Canción de Orik"] = {
48866,
},
["Zarandeo enajenado"] = {
48867,
},
["Presteza de Clamacielos"] = {
48868,
48874,
},
["Venganza de Bambina"] = {
48869,
},
["Summon Draknid Spiders Trigger"] = {
48870,
},
["Tajo mutilador"] = {
48873,
1277051,
1285998,
},
["Marca de bestia"] = {
48876,
48877,
59233,
59237,
},
["Tajo penetrante"] = {
48878,
},
["Llave de trituradora reformada"] = {
48881,
},
["Espíritus redimidos"] = {
48882,
},
["Bola de canela de piroexplosión"] = {
48889,
},
["C.H.U.C.H.E.G."] = {
48890,
},
["Caramelo de menta refrescante"] = {
48891,
},
["Caramelo masticable vil"] = {
48892,
},
["Humo azul"] = {
48901,
},
["Runed Giant Run Pulse"] = {
48903,
},
["Runed Giant Run Pulse Effect"] = {
48904,
},
["Who Are They: Cast from Questgiver"] = {
48917,
},
["Sobre muro de geists"] = {
48918,
},
["Salto de muro de geists"] = {
48919,
},
["Mordedura dolorosa"] = {
48920,
279362,
1214068,
},
["Caminar por muro de geists"] = {
48930,
},
["Zhebra presta"] = {
48954,
49322,
},
["Efecto de invocación de Recluta a un amigo"] = {
48955,
},
["Horde Log Ride 01 Begin"] = {
48960,
},
["Log Ride Horde 00"] = {
48961,
},
["Ember Bolt Periodic"] = {
48964,
},
["Llamada del Portaocaso"] = {
48966,
48967,
48968,
48969,
48970,
48971,
48973,
140453,
},
["Descarga de ascuas"] = {
48972,
},
["Quemar cadáver"] = {
48974,
58515,
85555,
136711,
155377,
155379,
155731,
170933,
180071,
252452,
443881,
},
["Lanzar hoja serrada"] = {
48984,
},
["Sonrisa radiante"] = {
49007,
},
["Asolar"] = {
49020,
56061,
67725,
72360,
137747,
148785,
149312,
159335,
171715,
171716,
185173,
193019,
193023,
193024,
196316,
204042,
222024,
276113,
283520,
283521,
325461,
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
445507,
1215568,
1264082,
1264084,
1293553,
1293554,
1293555,
1293556,
1293557,
1293558,
},
["Fauces rabiosas"] = {
49021,
},
["trapdooropen"] = {
49022,
},
["Arma de runa danzante"] = {
49028,
81256,
192566,
377671,
1237032,
1237128,
1264353,
},
["trapdoorclose"] = {
49030,
1318374,
},
["Self Destruct Effect"] = {
49033,
},
["Exánime nato"] = {
49039,
50397,
287081,
},
["Expulsar maestro"] = {
49057,
},
["Ataque de robot cohete"] = {
49058,
},
["Horde, Hate Monster (Spar Buddy) (>30% Health)"] = {
49059,
},
["Sermón de Hallard"] = {
49061,
49062,
},
["Prender combustible"] = {
49063,
135862,
135868,
135872,
},
["Invocar necrófago gélido"] = {
49068,
},
["Controlar tanque de vapor"] = {
49078,
},
["Invocar nube de humo"] = {
49079,
},
["Inferno rubí"] = {
49080,
49426,
},
["Soltar soldado"] = {
49081,
},
["Aparición de Ametrallar inferno rubí"] = {
49082,
},
["Ruby Inferno Strafe Effect"] = {
49083,
},
["Venture Straggler Credit"] = {
49093,
},
["Experiencia extracorporal"] = {
49097,
},
["Grizzly Hills - Quest - Arugal Teleport Back"] = {
49098,
},
["Invocar cadáver de trol fétido"] = {
49103,
},
["Invocar cadáver descomunal"] = {
49104,
},
["Invocar taumaturgo umbrío resucitado"] = {
49105,
},
["Vehículo: fusible de cabeza explosiva"] = {
49107,
},
["Soltar gnomo"] = {
49109,
},
["Dejar descombobulador de la Plaga"] = {
49114,
},
["Sobrecarga gnoma"] = {
49117,
},
["Gnomoplosión"] = {
49118,
},
["Rayo de Fuego"] = {
49119,
170509,
184699,
},
["Plague Wagon Credit"] = {
49122,
},
["Plague Wagon Kill Credit"] = {
49123,
},
["Test Quest Credit - Exit Vehicle Spell"] = {
49124,
},
["Infectar trol"] = {
49125,
},
["Levantar necrófago"] = {
49126,
217050,
217069,
},
["Canal de evento de Arugal"] = {
49128,
},
["Arugal Rotation Channel"] = {
49129,
},
["Arugal Event Invisibility"] = {
49130,
},
["Out of Body Experience Quest Credit"] = {
49131,
},
["Ember Flame (Burning Corpse)"] = {
49132,
},
["Despawn Passengers 2, 3, 4"] = {
49133,
},
["Dardo sedante"] = {
49134,
286378,
465183,
468009,
474272,
1217095,
1292893,
1293370,
1293459,
1293461,
},
["Tatjana Ping"] = {
49135,
},
["Montar sobre caballo de Tatjana"] = {
49138,
},
["Tatjana's Horse Exit Spell"] = {
49159,
},
["Invocar a Tatjana"] = {
49162,
},
["Inestabilidad perpetua"] = {
49163,
459376,
459461,
},
["Licantropía"] = {
49170,
},
["Inestabilidad violenta"] = {
49171,
},
["Espíritu lobo"] = {
49172,
49173,
49180,
},
["Montar sobre cabeza explosiva con propulsión a cohete"] = {
49177,
},
["Invocar a manipulador de cristal"] = {
49179,
},
["Fusible de cabeza explosiva"] = {
49181,
},
["Explosión aullante"] = {
49184,
53536,
61061,
61066,
79896,
107116,
165740,
172750,
237680,
283498,
283501,
310386,
314864,
315937,
316800,
},
["Ametralladora de la Séptima Legión"] = {
49190,
49191,
},
["Draco abisal vengativo"] = {
49193,
},
["Flecha rubí"] = {
49197,
},
["Ruby Arrow Periodic"] = {
49199,
},
["Invocar gárgola"] = {
49206,
52602,
61777,
317250,
1242147,
},
["Defending Wyrmrest Temple: Summon Wyrmrest Defender"] = {
49207,
},
["Aparición de ametrallamiento de Llama de ascuas"] = {
49209,
},
["Ember Flame Strafe Effect"] = {
49210,
},
["Llama de ascuas"] = {
49211,
},
["Defending Wyrmrest Temple: Character Script Cast From Gossip"] = {
49213,
},
["Autodestruir"] = {
49215,
49216,
158644,
174486,
177032,
185149,
296522,
},
["Iniciar secuencia de autodestrucción"] = {
49218,
},
["Crear aire eterno"] = {
49234,
},
["Explosión rubí"] = {
49241,
},
["Crear fuego eterno"] = {
49244,
},
["Crear agua eterna"] = {
49245,
},
["Crear sombra eterna"] = {
49246,
},
["Crear vida eterna"] = {
49247,
},
["Crear tierra eterna"] = {
49248,
},
["Desmontar"] = {
49249,
162175,
162570,
164493,
165505,
175755,
215641,
226801,
316404,
371419,
377042,
442986,
443007,
443012,
473551,
1246642,
1258776,
1294988,
},
["Eyectar cabeza explosiva"] = {
49251,
},
["Fundir cobalto"] = {
49252,
},
["Montura de defensor del Reposo del Dragón"] = {
49256,
},
["Alianza del barco al torpedo"] = {
49257,
},
["Fundir saronita"] = {
49258,
},
["Desaparición de piloto"] = {
49259,
},
["Bajar pasajero"] = {
49261,
50077,
50078,
50079,
50080,
50081,
},
["Warhead Eject Kill Credit"] = {
49262,
},
["Velocidad llameante"] = {
49264,
57092,
66179,
101483,
108843,
116592,
126305,
255718,
307055,
389178,
},
["Colgar zanahoria silvestre"] = {
49266,
},
["Mount Mustang Cue"] = {
49267,
},
["Montar caballo mesteño de las Tierras Altas"] = {
49282,
},
["Pasajero de grifo de Hibergarde"] = {
49288,
},
["Invocar autito chocón"] = {
49289,
},
["Explosión de torpedo"] = {
49290,
},
["Corrupción rubí"] = {
49292,
101732,
},
["Golpe con el coche de carreras"] = {
49293,
},
["Slam to ME"] = {
49294,
49298,
},
["Golpe de embate"] = {
49296,
},
["Golpe con cohete del coche"] = {
49297,
},
["Racer Slam, find Target"] = {
49299,
},
["Racer Slam Hit Destination"] = {
49302,
},
["Vuelo + velocidad"] = {
49303,
},
["Invocar nigromante gélido"] = {
49304,
},
["Teleport to Boss 1 DND"] = {
49305,
},
["Regeneración de maná total"] = {
49307,
},
["Utgarde Pinnacle Guantlet Reset Check"] = {
49308,
},
["Proximity Mine Visual"] = {
49310,
},
["Proximity Mine Pulse Visual"] = {
49311,
},
["Domesticar colmipala"] = {
49312,
},
["Proximity Mine Area Aura"] = {
49313,
},
["Defensor del Reposo del Dragón invocado"] = {
49314,
},
["Cañón de hielo"] = {
49315,
49316,
},
["Players Won - H - Summon Dark Iron Dwarf Plans"] = {
49318,
},
["Asustar a caballo mesteño de las Tierras Altas"] = {
49319,
},
["Remove Proximity Visual Aura"] = {
49320,
},
["Explosión de mina de proximidad"] = {
49321,
156380,
},
["Highland Mustang Spooking Credit"] = {
49323,
},
["Racer Slam Hit (Timing Missile)"] = {
49324,
},
["Racer Slam, resolve"] = {
49325,
},
["Racer Slam, death scene: Driver"] = {
49326,
},
["Racer Slam, death scene: debris"] = {
49327,
},
["Racer Slam, death scene, Driver Over"] = {
49328,
},
["Invocar agresor necrófago gélido"] = {
49329,
},
["Detonar mina"] = {
49330,
440519,
},
["Cabeza explosiva buscando mina"] = {
49332,
},
["Prisión de hielo"] = {
49333,
69708,
69769,
250898,
454786,
454787,
},
["Cannibalize Visual"] = {
49334,
},
["Wyrmrest Defender version 2: Transform into Dragon form"] = {
49335,
},
["Racer Slam, death scene: car flip"] = {
49336,
},
["Racer Slam, death scene: car flip Parent"] = {
49337,
},
["Racer Slam, death scene: car flip fire"] = {
49338,
},
["Horde Kill Credit Torpedo"] = {
49340,
},
["Frost Breath Strafe"] = {
49343,
99745,
},
["Llamar a draco esmeralda"] = {
49345,
},
["Silla de draco esmeralda"] = {
49346,
},
["Plantar bellota rubí"] = {
49349,
},
["Control del autito chocón"] = {
49352,
},
["Racer Slam, death scene: car flip Get Dest"] = {
49353,
},
["Proc de Inestabilidad perpetua"] = {
49355,
},
["Descomponer carne"] = {
49356,
320390,
327548,
327549,
327550,
327551,
},
["Transformación de montura de la Fiesta de la Cerveza"] = {
49357,
},
["Teletransporte a: Rocal"] = {
49358,
},
["Teletransporte a: Theramore"] = {
49359,
},
["Portal: Theramore"] = {
49360,
121858,
},
["Portal: Rocal"] = {
49361,
121856,
},
["Efecto de Portal: Theramore"] = {
49362,
},
["Efecto de portal: Rocal"] = {
49363,
},
["Volver a la tierra"] = {
49364,
85390,
85454,
85456,
},
["Desestabilizar Santuario de Dragones Azur"] = {
49367,
},
["Racer Slam, death scene, Summon Driver and Flames"] = {
49368,
},
["Wyrmrest Defender: Destabilize Azure Dragonshrine Effect"] = {
49370,
},
["Mística del corazón"] = {
49372,
},
["Kodo de montar de la Fiesta de la Cerveza"] = {
49378,
},
["Gran kodo de la Fiesta de la Cerveza"] = {
49379,
},
["Coche teledirigido (rojo) Mirar y Pacificar"] = {
49384,
},
["Canjeo de vales de la Fiesta de la Cerveza"] = {
49387,
},
["Cabeza explosiva goblin"] = {
49389,
},
["Skeleton Invis"] = {
49399,
},
["Invocar esqueleto de jugador"] = {
49400,
},
["Lanzar bola de nieve"] = {
49404,
56753,
128173,
145361,
175261,
175262,
191476,
383353,
383354,
385143,
1235404,
},
["Invader Taunt Trigger"] = {
49405,
},
["Invader Taunt Effect"] = {
49406,
},
["Estado de poder Arcano"] = {
49411,
},
["Generic Quest Invisibility 1"] = {
49414,
163465,
382756,
},
["Generic Quest Invisibility 2"] = {
49415,
},
["Generic Quest Invisibility Detection 1"] = {
49416,
262822,
},
["Generic Quest Invisibility Detection 2"] = {
49417,
},
["Ride Emerald Drake Que"] = {
49427,
},
["Controlar perro"] = {
49428,
},
["Force Cast Control Dog"] = {
49429,
},
["Skeleton Summon Cue"] = {
49430,
},
["Ride Skeleton Cue"] = {
49433,
},
["Montar sobre esqueleto"] = {
49434,
},
["Racer Slam, death: root and pacify"] = {
49439,
},
["Racer Slam, Slamming"] = {
49440,
},
["Contador de muertes del coche"] = {
49444,
},
["Restablecer contador de muertes"] = {
49446,
},
["Red wolvar"] = {
49453,
},
["Summon Invader A"] = {
49456,
},
["Summon Invader B"] = {
49457,
},
["Summon Invader C"] = {
49458,
},
["Ride Amber Drake Que"] = {
49459,
},
["Silla de montar de draco ámbar"] = {
49460,
},
["Llamar a draco ámbar"] = {
49461,
},
["Llamar a draco rubí"] = {
49462,
},
["Ride Ruby Drake Que"] = {
49463,
},
["Silla de draco rubí"] = {
49464,
},
["Mole Machine Portal Schedule"] = {
49466,
},
["Usar control remoto de Cerveza Temible"] = {
49468,
},
["Summon Mole Machine Hearth PoV Bunny"] = {
49469,
},
["Beber café"] = {
49472,
1224602,
1224604,
},
["Mole Machine Hearth Aura Already Porting"] = {
49476,
},
["Mole Machine Port to Hearth"] = {
49493,
},
["Volver a estar sobrio"] = {
49494,
177784,
217236,
},
["Alliance Kill Credit Torpedo"] = {
49510,
},
["Gryphon Taxi to Stars' Rest"] = {
49511,
},
["Coche teledirigido (cualquiera) Mirar, Vibración"] = {
49516,
},
["Maldición de vida"] = {
49527,
59972,
83562,
},
["Salva de las Sombras"] = {
49528,
59973,
85482,
102992,
148515,
148516,
165418,
222939,
242469,
270930,
270931,
270932,
1305982,
1305983,
},
["Fatalidad súbita"] = {
49530,
81340,
461135,
},
["Ojos de águila"] = {
49546,
},
["Minipistola de Hibergarde"] = {
49547,
},
["Rayo de hielo"] = {
49549,
59211,
299748,
299801,
398874,
1250168,
1250170,
1250382,
},
["Llamar a soldado malherido"] = {
49550,
},
["Agro de necrófago descerebrado"] = {
49552,
49553,
},
["Invocar a soldado malherido"] = {
49554,
},
["Explotar cadáver"] = {
49555,
49618,
59807,
59809,
},
["Recoger a soldado malherido"] = {
49556,
},
["Ping Rifleman"] = {
49557,
},
["Elixir de sangre de huargo"] = {
49559,
},
["Transformación de huargen"] = {
49561,
81908,
84798,
189626,
199240,
199241,
199256,
204638,
249098,
304954,
},
["Mudas de pelo de Garfacielo"] = {
49566,
},
["Atracción letal"] = {
49575,
49576,
51399,
53276,
55719,
57602,
57603,
57604,
61094,
64429,
64430,
64431,
66017,
70564,
75814,
79894,
99123,
101397,
101987,
113021,
117757,
117758,
136934,
143403,
143404,
143405,
168562,
168563,
191650,
214455,
228348,
243487,
243912,
246250,
247679,
278284,
282126,
284345,
284346,
311977,
313629,
313636,
313641,
313642,
359098,
361126,
397224,
397225,
397226,
404852,
404854,
1233502,
1265009,
1265014,
1265314,
},
["El Círculo de la Vida: Invocar a garfacielo reencarnado"] = {
49581,
},
["Comandante de ametralladora"] = {
49584,
},
["Semillas de cólera de la Naturaleza"] = {
49587,
},
["Toque de vida"] = {
49617,
},
["That Which Creates Can Also Destroy: Target Banish"] = {
49620,
},
["Efervescencia"] = {
49623,
},
["Bengala de Valiente"] = {
49625,
},
["Bengala de Sargento"] = {
49634,
},
["Trapper Force Reaction"] = {
49640,
},
["Grifo del Embate"] = {
49641,
},
["Riendas de grifo de acometida"] = {
49642,
},
["Runa de guardián"] = {
49643,
},
["Golpe de guardián"] = {
49644,
119843,
},
["Presencia de Yogg Saron"] = {
49646,
},
["Invocar fisura"] = {
49648,
},
["Summon Fissure Effect"] = {
49649,
},
["Fisura"] = {
49656,
76785,
76786,
161596,
161597,
161598,
161600,
161605,
162404,
162406,
192522,
193238,
193355,
213214,
213217,
213219,
248583,
364380,
381405,
381440,
381446,
381454,
381597,
381679,
406484,
1289913,
},
["Shadow Portal Visual"] = {
49666,
433713,
},
["Explosión de falla"] = {
49667,
83992,
93019,
329256,
329458,
329459,
335013,
355306,
355307,
355308,
362841,
},
["Invocar maligno de las Sombras"] = {
49671,
},
["BOTM - Vendor - Transform - Alliance"] = {
49672,
},
["BOTM - Vendor - Transform - Horde"] = {
49673,
},
["Filacteria de Thel'zan"] = {
49674,
},
["Pisotón pétreo"] = {
49675,
306203,
338863,
},
["Puño pétreo"] = {
49676,
338858,
342425,
342599,
357218,
1237071,
},
["Zapatos para vestido"] = {
49677,
},
["Cadena de arpón"] = {
49679,
49682,
49683,
49684,
},
["Vehículo de luchador de Conquista del Invierno"] = {
49680,
},
["Wintergrasp Vehicle 2"] = {
49681,
},
["Mystery of the Infinite: Script Effect Player Cast Mirror Image"] = {
49686,
},
["Traca de cohetes"] = {
49687,
},
["Cañón frontal"] = {
49691,
49692,
49693,
},
["Invocar filacteria de Thel'zan"] = {
49695,
},
["Infected (Visual Only) (Through Death)"] = {
49702,
},
["Cosmetic: Arcane Barrage"] = {
49705,
},
["Cosmetic: Arcane Barrage Impact"] = {
49706,
},
["Veneno inestable"] = {
49709,
160642,
423522,
1301476,
1301478,
1301481,
1301484,
},
["Proc de arma sombría"] = {
49713,
},
["Napalm"] = {
49714,
49716,
53420,
66186,
66195,
147136,
159100,
159315,
164788,
164789,
164790,
164879,
164882,
168126,
280140,
280142,
},
["Arma oscura"] = {
49715,
},
["Puño de runa"] = {
49717,
},
["Wintergrasp Vehicle (Bomber)"] = {
49719,
},
["Toque helado"] = {
49723,
50349,
52372,
52378,
53549,
55313,
55331,
59011,
59131,
60952,
66021,
67718,
69916,
70589,
70591,
79897,
},
["Acceso de Thel'zan"] = {
49726,
},
["Puñetazo rúnico"] = {
49729,
52702,
53068,
59151,
64874,
64967,
},
["Ortiga mortal"] = {
49730,
},
["Projections and Plans: Kill Credit"] = {
49731,
},
["Muerte de cucaracha"] = {
49732,
},
["Infected (Visual Only) (Small) (Through Death)"] = {
49733,
},
["Thel'zan Intro Beams"] = {
49734,
},
["Semblante aterrorizador"] = {
49735,
},
["Mixtura experimental"] = {
49736,
327740,
327741,
},
["BOTM - Fire Brew - Belch Fire Visual"] = {
49737,
},
["Combustión interna"] = {
49738,
266134,
266136,
457787,
457788,
457792,
},
["Llamar a roca"] = {
49742,
},
["Invocar flor de color rubí"] = {
49743,
49744,
49745,
57584,
},
["Summon Ruby Flower Spawner"] = {
49746,
},
["Crear mixtura experimental"] = {
49747,
},
["Arremetida perforadora"] = {
49749,
277116,
},
["Toque de miel"] = {
49750,
},
["Martillo de Rectitud"] = {
49751,
},
["Runa de destrucción"] = {
49753,
49755,
52715,
56036,
56037,
126943,
126944,
126945,
172910,
172912,
175636,
175642,
175899,
204379,
204386,
360312,
360459,
360482,
362504,
},
["Observado"] = {
49754,
304795,
335401,
463658,
},
["BOTM - Woodland Brew - Squirrel Love Aura"] = {
49757,
},
["Granadas goblin de propulsión a cohete"] = {
49760,
49761,
49769,
},
["Inestabilidad de mixtura experimental"] = {
49763,
},
["BOTM - Woodland Brew - Squirrel Hate"] = {
49764,
},
["Resolución de Fordragón"] = {
49765,
},
["Cámara de larga distancia"] = {
49770,
},
["Control de ametralladora antiaérea"] = {
49771,
49797,
},
["Cower + Fear Visual"] = {
49774,
49775,
},
["Force Master to Autorun"] = {
49776,
},
["BOTM - Flowery Brew - Summon Flowers"] = {
49798,
},
["BOTM - Flowery Brew - Grow"] = {
49801,
},
["Esbirros de Thel'zan"] = {
49808,
49809,
},
["Mina"] = {
49811,
49815,
},
["Mina de aire"] = {
49814,
},
["Bruma de estrangulación"] = {
49816,
67022,
},
["Visión de Zelig"] = {
49817,
},
["Hippy"] = {
49818,
},
["Agonía de Escarcha recubierta"] = {
49820,
},
["Hinchado"] = {
49822,
106549,
180171,
},
["BOTM - Bubble Brew - Summon Bubble"] = {
49823,
},
["Arthas convoca a los espíritus"] = {
49824,
49825,
},
["BOTM - Bubble Brew - Bubble Pulse"] = {
49826,
},
["BOTM - Bubble Brew - Bubble Self Aura"] = {
49827,
},
["Aumentar burbuja"] = {
49828,
},
["Frostmourne Cavern Quest Credit"] = {
49829,
},
["BOTM - Bubble Brew - Pop"] = {
49830,
},
["Carga de choque"] = {
49836,
62493,
},
["BOTM - Bubble Brew - Pop Visual"] = {
49837,
},
["Minas de proximidad"] = {
49839,
63016,
63027,
65347,
},
["Lanza de choque"] = {
49840,
219551,
247367,
251032,
},
["Golpe perturbador"] = {
49841,
},
["Mente perturbada"] = {
49842,
229961,
},
["Sangre de los ancestros irritada"] = {
49843,
},
["Usando control remoto de Cerveza Temible"] = {
49844,
},
["Llamar a grifón de Valgarde"] = {
49845,
49848,
},
["Mole Machine Port to Grim Guzzler (Portal)"] = {
49846,
},
["Propulsión con cohete"] = {
49847,
79430,
142005,
142015,
142016,
142018,
165445,
},
["Speed Test"] = {
49851,
},
["Apremio"] = {
49857,
},
["Make Bunny Summon Mole Machine"] = {
49858,
},
["BOTM - Belch Brew - Belch Visual"] = {
49860,
},
["Hedor potente"] = {
49862,
},
["Gases"] = {
49864,
158357,
158358,
},
["BOTM - Vomit Brew - Vomit Visual"] = {
49867,
},
["¡Vomitado!"] = {
49870,
},
["Runa de reprensión"] = {
49871,
52628,
},
["Autoempalamiento de Leviroth"] = {
49882,
},
["Mystery of the Infinite: Future You's Mirror Image Aura"] = {
49889,
},
["Reloj de arena de eternidad"] = {
49890,
60808,
},
["d"] = {
49891,
},
["Fijar objetivo"] = {
49897,
},
["Activar brazos robóticos"] = {
49899,
},
["Invocar a atacante Infinito"] = {
49900,
},
["Invocar a destructor Infinito"] = {
49901,
},
["Invocar a cronomago Infinito"] = {
49902,
},
["Invocar a fracturador del Tiempo Infinito"] = {
49905,
60887,
},
["Elekk rosa"] = {
49908,
},
["Colisión de ola"] = {
49922,
78799,
79831,
234654,
257598,
257600,
381521,
},
["Mystery of the Infinite: Future You's Mirror Class Aura"] = {
49925,
},
["Mystery of the Infinite: Summon Future You"] = {
49931,
},
["Maleficio del múrloc"] = {
49935,
},
["Mystery of the Infinite: Force Cast to Player of Summon Future You"] = {
49942,
},
["Strip Master's Aura"] = {
49944,
},
["Láser cortante"] = {
49945,
49947,
49957,
73867,
73873,
144573,
144575,
144576,
144918,
145190,
146001,
148824,
148825,
167118,
167216,
},
["Paja"] = {
49946,
},
["BOTM - Jungle Brew - Jungle Madness Summon Aura"] = {
49949,
},
["BOTM - Jungle Brew - Jungle Madness Summon"] = {
49950,
},
["Invocar a Kurzel"] = {
49952,
},
["BOTM - Jungle Brew - Jungle Madness Summon More"] = {
49954,
},
["Herida abrasadora"] = {
49956,
211756,
},
["Invocar chamán Drakkari"] = {
49958,
},
["Invocar a guardián Drakkari"] = {
49959,
},
["Invocar a un Drakkari aleatorio"] = {
49960,
},
["¡Locura en la jungla!"] = {
49962,
},
["BOTM - Jungle Brew - Jungle Madness Music"] = {
49963,
},
["Comerciante de almas etéreo"] = {
49964,
},
["BOTM - Jungle Brew - Jungle Madness Scared"] = {
49965,
},
["Bofetada"] = {
49966,
149341,
247280,
},
["Iron Rune Construct Taxi"] = {
49975,
49976,
},
["Kyle's Test Spell (Internal Only)"] = {
49977,
},
["Agentes patógenos voraces"] = {
49980,
49983,
},
["Portal Effect: Valgarde"] = {
49993,
},
["Portal Effect: Valiance Keep"] = {
49994,
},
["Portal Effect: Vengeance Landing"] = {
49995,
},
["Portal Effect: Warsong Hold"] = {
49996,
},
["Portal Effect: Shattrath Return"] = {
49997,
},
["Juramento de sangre"] = {
50001,
50141,
},
["Canoa de Lou"] = {
50004,
50005,
},
["Paseo en arpón Desuelladragones"] = {
50006,
50007,
},
["BOTM - Jungle Brew - Jungle Invisibility Aura"] = {
50008,
},
["Gafas de sol de lujo"] = {
50009,
},
["BOTM - Jungle Brew - Jungle Madness Vision Effect"] = {
50010,
},
["Dragonflayer Harpoon Sounds"] = {
50011,
},
["See Nozdormu Invisibility"] = {
50012,
},
["Invisibilidad de Nozdormu"] = {
50013,
},
["Mystery of the Infinite: Future You's Whisper to Controller - Nozdormu"] = {
50014,
},
["You're a ...! (NPC) Death Scene"] = {
50015,
},
["Handshake Kill Credit"] = {
50016,
},
["Mystery of the Infinite: Hourglass cast See Invis on Master"] = {
50020,
},
["Reemplazar elixir de Drakuru"] = {
50021,
},
["Mystery of the Infinite: Future You's Despawn Timer"] = {
50022,
},
["Mystery of the Infinite: Future You's Whisper to Controller - Farewell"] = {
50023,
},
["Barril de peste"] = {
50025,
57606,
59761,
71526,
71804,
71830,
71867,
84804,
85147,
85846,
89463,
91689,
188508,
219983,
220849,
282902,
282903,
283636,
283638,
286726,
287558,
301557,
301562,
327178,
327179,
329142,
340439,
340675,
341564,
},
["Babosa de peste"] = {
50026,
57607,
61858,
84802,
84803,
85145,
85146,
85844,
85845,
89461,
89462,
282904,
},
["Arrancar alma"] = {
50027,
334797,
},
["Gryphon Taxi to Westguard Keep"] = {
50028,
},
["Soltar momia"] = {
50032,
},
["Scourged Troll Mummy Kill Credit"] = {
50035,
},
["Nexus Energy Cosmetic"] = {
50036,
51518,
},
["Mystery of the Infinite: Future You's Whisper to Controller - Random"] = {
50037,
},
["Ferry de Harry"] = {
50038,
50039,
},
["Potenciar arremetidas"] = {
50044,
50045,
59213,
59214,
},
["Roer hueso"] = {
50046,
},
["Hueso roto"] = {
50047,
},
["BOTM - Jungle Brew - Jungle Gnome Vanish Aura"] = {
50048,
},
["Ethereal Pet Aura OnKill"] = {
50050,
},
["Ethereal Pet Aura"] = {
50051,
},
["Ethereal Pet onSummon"] = {
50052,
},
["Escudo de centrifugadora"] = {
50053,
},
["Pies rápidos"] = {
50054,
},
["Ethereal Pet Aura Remove"] = {
50055,
},
["Estómago de hierro"] = {
50056,
193546,
},
["Mystery of the Infinite: Hourglass of Eternity Visual/Sound Aura"] = {
50057,
},
["Pet OnKill Steal Essence - Get Target"] = {
50059,
},
["Soldado calabaza"] = {
50062,
177946,
},
["Ethereal Pet OnKill Give Token (Missile)"] = {
50063,
},
["Paseo en vehículo de Orf"] = {
50064,
},
["Explosión de calabaza"] = {
50066,
92159,
},
["Ethereal Pet OnKill Give Token"] = {
50067,
},
["Wyrmrest Defender: Flight Aura"] = {
50069,
},
["Invocar soldados calabaza"] = {
50070,
177944,
},
["Invocar misil de soldado calabaza"] = {
50071,
177945,
},
["BOTM - Bubble Brew - Trigger Missile"] = {
50072,
},
["Wyrmrest Defender: Force Player to Ride Wyrmrest Defender"] = {
50073,
},
["Amputar carne"] = {
50075,
},
["Gancho pesado"] = {
50084,
},
["Vínculo de energía"] = {
50087,
50088,
352020,
352547,
},
["Cólera de la miseria"] = {
50089,
59856,
},
["Toque de miseria"] = {
50090,
},
["Púa de hielo"] = {
50094,
54532,
57454,
69134,
141413,
},
["[DND] BOTM - Honey Brew - Rooted"] = {
50095,
},
["Ice Spike Trigger"] = {
50097,
},
["¡Desatar a la bestia!"] = {
50099,
},
["Ethereal Pet OnKill Steal Essence"] = {
50101,
},
["Ulfang: Force Cast Player Eyes of the Eagle"] = {
50102,
},
["Alpha Worg: Quest Completion Script"] = {
50103,
},
["Alpha Worg: Quest Complete"] = {
50104,
},
["Huracán violento"] = {
50105,
},
["Extraer magia"] = {
50131,
50132,
58185,
100394,
100395,
218427,
218429,
218432,
436106,
459462,
1257936,
},
["Teleport - Gelidar, Transitus Shield to Amber Ledge"] = {
50135,
},
["Emerge Visual"] = {
50142,
274948,
},
["Purga virtuosa"] = {
50146,
},
["Recuerdos inolvidables"] = {
50153,
},
["Esfera de protección"] = {
50161,
},
["Agro de tanque de combustible"] = {
50162,
},
["Vara del despertar"] = {
50165,
},
["Sangre de huargo"] = {
50166,
},
["La limpieza: Invocar a tu conflicto interior"] = {
50167,
},
["Aletazo"] = {
50169,
227185,
332500,
},
["Invocar guardián de elekk rosa"] = {
50180,
},
["Aura de Celeridad Arcana"] = {
50182,
56827,
76591,
},
["Parading Pink Elekk Life Aura"] = {
50186,
},
["Zarandeo salvaje"] = {
50188,
50189,
},
["Bolsa de botánica de Mycah"] = {
50194,
},
["Toque de putrefacción"] = {
50196,
50197,
194982,
},
["Quemadura mágica"] = {
50198,
56860,
},
["Cosmetic - Right Hand Sparkle"] = {
50200,
},
["Spotlight (Small)"] = {
50201,
},
["Mandíbula de acero"] = {
50204,
},
["Hervir sangre"] = {
50205,
},
["Vapor escaldante"] = {
50206,
396877,
},
["Céfiro"] = {
50215,
50216,
84638,
84651,
85734,
85740,
89813,
124087,
124089,
142521,
142525,
142844,
142850,
166778,
166795,
176257,
176263,
177135,
177137,
240954,
374227,
},
["The Cleansing: Script Effect Player Cast Mirror Image"] = {
50217,
},
["La limpieza: Aura de imagen de espejo de tu conflicto interior"] = {
50218,
},
["The Cleansing: Your Inner Turmoil's Whisper to Controller - Spawn 01"] = {
50219,
},
["The Cleansing: Your Inner Turmoil's Whisper to Controller - Spawn 02"] = {
50221,
},
["The Cleansing: Your Inner Turmoil's Whisper to Controller - On Health 50%"] = {
50222,
},
["The Cleansing: Your Inner Turmoil's Whisper to Controller - On Death"] = {
50223,
},
["Zombie-Vision!"] = {
50224,
},
["Dragonblight Invisiblity"] = {
50225,
50226,
},
["Random Aggro (Taunt)"] = {
50230,
50231,
92111,
92112,
},
["Cólera abrasadora"] = {
50232,
209287,
219548,
254026,
254027,
254028,
254029,
421987,
421992,
422000,
423301,
},
["Spotlight (Scaled to Creature)"] = {
50236,
473150,
},
["The Cleansing: Your Inner Turmoil's On Death Cast on Master"] = {
50238,
},
["Cargas evasivas"] = {
50241,
},
["1000001"] = {
50242,
},
["Enseñar idioma"] = {
50243,
},
["Tenazas"] = {
50245,
},
["1001000"] = {
50246,
},
["Senda de Illidan"] = {
50247,
89733,
},
["Aura evasiva"] = {
50248,
},
["Llamas de la senda de Illidan"] = {
50249,
},
["Extracción de sangre"] = {
50250,
50251,
50252,
374598,
374606,
374609,
454871,
},
["Mártir"] = {
50253,
},
["Lanza envenenada"] = {
50255,
50258,
55521,
58967,
59331,
59334,
60988,
76516,
81249,
197959,
198904,
205736,
273671,
278178,
374221,
427376,
},
["Explosión escaldante"] = {
50257,
},
["Dedos diestros"] = {
50261,
92680,
341311,
378427,
},
["Asalto apresurado"] = {
50262,
},
["Presura del marinero"] = {
50263,
},
["Mmmrrrggglll desmoralizador"] = {
50267,
80522,
},
["Vertido de petróleo"] = {
50269,
338873,
467844,
},
["Magia estabilizada"] = {
50275,
},
["Tirar jarra"] = {
50276,
},
["Barreled Control Aura"] = {
50278,
},
["Copia de Escudo elemental"] = {
50279,
},
["Capa grasienta"] = {
50280,
},
["Acechador de distorsión negro"] = {
50281,
},
["Lanzar reliquia"] = {
50282,
166145,
354616,
354620,
354637,
354694,
354695,
354701,
},
["Enjambre cegador"] = {
50283,
50284,
},
["Azure Dragon: On Death Force Cast Wyrmrest Defender to Whisper to Controller - Random"] = {
50287,
},
["Argent Crusade, We Are Leaving!: Argent Soldier Quest Credit"] = {
50289,
},
["Fire Upon the Waters: Sail Burning Kill Credit"] = {
50290,
},
["Objetivo de vuelo de águila imperial"] = {
50292,
},
["Telaraña pegajosa"] = {
50295,
246855,
446344,
446349,
446365,
},
["Fallo de roca"] = {
50298,
},
["Gran maestro en primeros auxilios"] = {
50299,
},
["Gran maestro herborista"] = {
50301,
},
["Pulverizador de fragmentos"] = {
50302,
57051,
},
["Gripe porcina"] = {
50303,
},
["Brote"] = {
50304,
77575,
196780,
196782,
},
["Paliza de patadas"] = {
50306,
50311,
},
["Gran maestro desollador"] = {
50307,
},
["Gran maestro minero"] = {
50309,
},
["Emerge máquina de topo"] = {
50313,
},
["Bola de discoteca"] = {
50314,
50315,
124526,
473080,
},
["Invocar bola de discoteca"] = {
50317,
},
["Demostración de disco volador"] = {
50320,
},
["Instintos de supervivencia"] = {
50322,
61336,
85842,
236156,
236157,
462449,
462472,
462647,
462655,
},
["Hueso afilado"] = {
50323,
},
["Veneno parasitante"] = {
50328,
108211,
174130,
219549,
280716,
283647,
},
["Control de arpón vrykul"] = {
50331,
},
["Aterralelos"] = {
50332,
},
["Gancho de la Plaga"] = {
50335,
71140,
326480,
},
["Arpón Desuelladragones"] = {
50337,
50338,
50339,
},
["Tocar la pesadilla"] = {
50341,
},
["Combinar planos del gólem"] = {
50342,
},
["Comandante Reposo del Dragón"] = {
50343,
},
["Cauce de sueño"] = {
50344,
},
["Furia de llamas"] = {
50348,
50350,
50351,
50353,
50354,
50355,
50357,
409964,
},
["Inyectar peste"] = {
50356,
},
["Foso trampa"] = {
50360,
},
["Pudrir armadura"] = {
50361,
137737,
139838,
139839,
139840,
},
["Escudo de roca"] = {
50363,
50364,
169372,
169373,
172038,
175058,
226236,
226237,
257567,
452546,
},
["Mutación de licor etéreo"] = {
50368,
},
["Licor etéreo"] = {
50369,
},
["Golpe de vapor"] = {
50375,
52531,
59141,
66203,
93655,
128408,
147863,
157971,
157974,
157975,
160431,
173169,
216194,
288277,
336394,
336395,
396302,
419771,
},
["Neblina de sanguiespora"] = {
50380,
},
["Cosmetic - Stun (no anim)"] = {
50381,
},
["Despertar a los ancestros"] = {
50382,
50383,
},
["Flesh Construct Test"] = {
50389,
50390,
},
["Psicosis"] = {
50396,
63795,
65301,
},
["Anuncio de instructor de equitación"] = {
50398,
},
["Efecto de anuncio de instructor de equitación"] = {
50399,
67109,
67110,
67111,
},
["Cuchilla de hielo"] = {
50401,
51714,
281425,
},
["Lanzamiento de hueso"] = {
50403,
82625,
115082,
221314,
267672,
372226,
372955,
},
["Trueno forjado"] = {
50405,
},
["Llama engullidora"] = {
50407,
50408,
412872,
},
["Golpe de colmillo"] = {
50410,
147533,
1301405,
},
["Carga de magnatauro"] = {
50413,
52088,
52167,
52169,
},
["Hechizo de muerte"] = {
50415,
331676,
331677,
},
["Arma Congelamiento"] = {
50416,
50484,
61165,
61166,
},
["Esencia de El Etereum diluida"] = {
50425,
},
["Llamar a vencedor del Reposo del Dragón"] = {
50426,
},
["Eslabón de elemental de agua"] = {
50427,
},
["Wyrmrest Vanquisher Dummy"] = {
50428,
50429,
},
["Devorar necrófago"] = {
50430,
50431,
50432,
50437,
},
["Fracturar tobillo"] = {
50433,
},
["Script Cast Summon Image of Drakuru 05"] = {
50439,
},
["Reagent Check (Survival Mojo)"] = {
50441,
},
["Crystal Spike Pre-visual"] = {
50442,
},
["Nutrición"] = {
50443,
88753,
88754,
388003,
},
["Invocar a Drakuru"] = {
50446,
},
["Descarga tormentosa de Thiassi"] = {
50456,
},
["Zona antimagia"] = {
50461,
50462,
51052,
52893,
52894,
53636,
53637,
79907,
135233,
145629,
162624,
162625,
164065,
164225,
165775,
222791,
332829,
332831,
357030,
361629,
396883,
397303,
397304,
397305,
397306,
397307,
397308,
401390,
401391,
401392,
401393,
},
["Maestro en JcJ en Río Negro"] = {
50467,
},
["Blackriver Kill Credit"] = {
50468,
},
["Ritmo de los caídos"] = {
50470,
52579,
52621,
},
["Escape from Silverbrook Credit Master"] = {
50471,
},
["Soltar guadaña de Antiok"] = {
50472,
},
["Escape from Silverbrook Credit"] = {
50473,
},
["Invocar colección"] = {
50476,
50495,
50496,
},
["Esfera de esencia etérea"] = {
50477,
},
["Impacto de esfera de esencia etérea"] = {
50478,
},
["Empuñadura de titán para escudo"] = {
50483,
},
["Create Disco Ball Visual Object"] = {
50487,
},
["Dismount Passengers 1 & 2"] = {
50491,
},
["Listening to Music CHECK"] = {
50492,
279071,
},
["Escuchar música"] = {
50493,
},
["Sudario de relámpagos"] = {
50494,
},
["Alarido de caos"] = {
50497,
50513,
},
["Listening to Music (Parent)"] = {
50499,
},
["Carga de rinoceronte"] = {
50500,
55193,
},
["Cosecha de carne"] = {
50501,
},
["Estado de Oráculo Hablalluvia"] = {
50503,
},
["Zarandeo Arcano"] = {
50504,
226332,
226339,
},
["Retirar gárgola"] = {
50515,
},
["Corsario aterrador"] = {
50517,
215841,
304062,
},
["Draga profunda"] = {
50520,
},
["Pisotón górloc"] = {
50522,
},
["Babosa paralizadora"] = {
50523,
51137,
277106,
277107,
},
["Tromba de fuegos artificiales"] = {
50530,
},
["Gossip NPC Appearance - All, Pirate Day"] = {
50531,
},
["Questgiver Loves Direbrew's Brew"] = {
50532,
},
["Ataque con cola"] = {
50533,
},
["Savia poderosa"] = {
50534,
50535,
50537,
50572,
182567,
425325,
},
["Regüeldo"] = {
50538,
},
["Cosmetic - Parachute Stuck"] = {
50544,
},
["The Focus on the Beach: Ley Line Focus Control Ring Effect"] = {
50546,
},
["Atop the Woodlands: Ley Line Focus Control Amulet Effect"] = {
50547,
},
["The End of the Line: Ley Line Focus Control Talisman Effect"] = {
50548,
},
["Carving Stone Visual"] = {
50549,
},
["Horde Questgiver Takes a drink"] = {
50551,
},
["Horde Questgiver Tries Dire Brew"] = {
50552,
},
["Esculpir piedra"] = {
50554,
50562,
50563,
50568,
50569,
},
["Questgiver Finishes Drinking"] = {
50555,
},
["Montar sobre Wilhelm"] = {
50556,
},
["Grifo a Refugio Pino Ámbar"] = {
50557,
50559,
50629,
},
["Invocar a jinete de guerra de conquista"] = {
50560,
},
["Cuchilla Arcana"] = {
50573,
225096,
},
["Fragmento de hielo"] = {
50578,
55046,
61269,
166869,
169384,
258076,
285253,
290621,
298021,
298246,
348953,
375950,
376885,
},
["Esfera congelada"] = {
50579,
50580,
},
["Invocar esferas congeladas"] = {
50583,
50584,
50586,
},
["Roca de hielo"] = {
50588,
52613,
54673,
386222,
386264,
389683,
389900,
406432,
406434,
},
["Invocar a Serfex el Atracador"] = {
50595,
},
["Spirit Particles (purple) + Dead"] = {
50596,
},
["Estalagmitas de hielo"] = {
50597,
},
["Pergamino de intelecto II"] = {
50598,
},
["Pergamino de intelecto III"] = {
50599,
},
["Pergamino de intelecto IV"] = {
50600,
},
["Pergamino de intelecto V"] = {
50601,
},
["Pergamino de intelecto VI"] = {
50602,
},
["Pergamino de intelecto VII"] = {
50603,
},
["Pergamino de intelecto VIII"] = {
50604,
},
["Pergamino de versatilidad II"] = {
50605,
},
["Pergamino de versatilidad III"] = {
50606,
},
["Pergamino de versatilidad IV"] = {
50607,
},
["Pergamino de versatilidad V"] = {
50608,
},
["Pergamino de versatilidad VI"] = {
50609,
},
["Pergamino de versatilidad VII"] = {
50610,
},
["Pergamino de versatilidad VIII"] = {
50611,
},
["Pergamino de aguante II"] = {
50612,
},
["Pergamino de aguante III"] = {
50614,
},
["Pergamino de aguante IV"] = {
50616,
},
["Pergamino de aguante V"] = {
50617,
},
["Pergamino de aguante VI"] = {
50618,
},
["Pergamino de aguante VII"] = {
50619,
},
["Pergamino de aguante VIII"] = {
50620,
},
["Canalizar relámpago"] = {
50626,
50639,
50640,
64768,
99410,
111828,
114588,
134995,
138911,
138912,
140573,
140839,
185633,
199682,
254369,
258205,
270890,
},
["Montar sobre rinoceronte"] = {
50628,
},
["Eyectar a todos los pasajeros"] = {
50630,
63109,
68576,
99792,
133664,
140641,
158747,
},
["El cervecero Hierro Negro bebe"] = {
50631,
},
["Cadena al plano del agua"] = {
50632,
},
["Crusade Recruit Kill Credit"] = {
50633,
},
["Captain Rupert Kill Credit"] = {
50634,
},
["Rugido atormentado"] = {
50636,
221355,
},
["Ruptura de maná"] = {
50637,
50638,
203704,
206645,
206711,
206748,
206749,
},
["Chaqueta de jaliscan"] = {
50644,
},
["Pantalones de jaliscan"] = {
50647,
},
["El cervecero Hierro Negro duerme"] = {
50650,
},
["El cervecero Hierro Negro fanfarronea"] = {
50651,
},
["Corte de Escarcha"] = {
50654,
50655,
},
["Cosmetic - Shadow Fissure"] = {
50657,
155854,
},
["Haz de enfoque"] = {
50658,
360155,
360323,
360873,
362870,
},
["Rayo de conversión"] = {
50659,
54491,
69578,
69856,
},
["Resolución debilitada"] = {
50661,
147207,
310562,
331440,
},
["Forzar invocar cruzado Jonathan"] = {
50663,
},
["Invocar al cruzado Jonathan"] = {
50664,
},
["Desangrarse"] = {
50665,
50681,
50695,
167596,
222061,
341863,
1221097,
},
["Jonathan moribundo"] = {
50666,
},
["cruzado muere"] = {
50667,
},
["Quest Credit"] = {
50669,
72934,
73906,
167577,
207140,
207224,
292030,
302671,
316857,
406300,
426034,
426094,
426130,
426149,
426166,
432018,
432023,
433196,
436874,
},
["Periodic Aura"] = {
50670,
},
["Kill Credit Jonathan 01"] = {
50671,
},
["El Desmoralizador"] = {
50672,
50674,
},
["Forzar invocar cruzado Lamoof"] = {
50673,
},
["Martillo de carne"] = {
50676,
50677,
},
["Invocar al cruzado Lamoof"] = {
50678,
},
["Lamoof moribundo"] = {
50679,
},
["Jonathan Kill Credit"] = {
50680,
},
["Ronquera"] = {
50682,
},
["Kill Credit Lamoof 01"] = {
50683,
},
["Lamoof Kill Credit"] = {
50684,
},
["Golpe de peste"] = {
50688,
52373,
52379,
53694,
54469,
55255,
55321,
56361,
57599,
58839,
58843,
59133,
59985,
60186,
61109,
61600,
67724,
69912,
71924,
79902,
164063,
178277,
222465,
271139,
},
["Presencia de sangre"] = {
50689,
54476,
55212,
},
["Campo inmovilizador"] = {
50690,
},
["Forzar invocar cruzada Josephine"] = {
50691,
},
["Invocar a la cruzada Josephine"] = {
50692,
},
["Josephine moribunda"] = {
50693,
},
["Cervecero lanza jarra"] = {
50696,
},
["Kill Credit Jospehine 01"] = {
50698,
},
["Josephine Kill Credit"] = {
50699,
},
["Lanzar mortero"] = {
50701,
},
["Carga relámpago"] = {
50703,
62279,
62466,
91871,
91872,
93959,
116374,
121689,
123940,
123941,
136495,
138249,
174273,
174274,
174275,
174276,
174277,
},
["Mojo modificado"] = {
50706,
},
["Retirar arma de runa"] = {
50707,
},
["Strip Aura Jonathan 01"] = {
50709,
},
["Strip Aura Jonanthan"] = {
50710,
},
["Strip Aura Josephine 01"] = {
50711,
},
["Strip Aura Josephine"] = {
50712,
},
["Embate implacable"] = {
50713,
50714,
444780,
},
["Piel cargada"] = {
50717,
50718,
59276,
59277,
},
["Crear copo de nieve"] = {
50719,
},
["Strip Aura Lamoof"] = {
50722,
},
["Strip Aura Lamoof 01"] = {
50723,
},
["Estado de Oráculo Pavesa"] = {
50726,
},
["Estado de Oráculo Susurraneblina"] = {
50727,
},
["Frenzyheart Chicken: Invisibility"] = {
50734,
},
["Frenzyheart Chicken: See Invisibility"] = {
50735,
},
["Invocar a Guerrero"] = {
50736,
},
["Crear medallón Drakkari"] = {
50737,
},
["Transformación en Don Carlos sin sombrero"] = {
50738,
},
["Bandada de cuervos"] = {
50740,
131637,
131894,
131900,
131951,
131952,
213835,
223952,
232321,
232322,
289738,
289739,
289741,
459759,
459760,
1232993,
},
["Combinar moco"] = {
50741,
50742,
},
["Invocar a Lodoferro"] = {
50747,
},
["Machacar manzana"] = {
50749,
},
["Sanar cuervo"] = {
50750,
223953,
},
["Ride to Post 01"] = {
50751,
},
["Tormenta de Pena"] = {
50752,
59772,
},
["Tranquility Visual"] = {
50753,
},
["Esfera inestable pasiva"] = {
50756,
},
["Pulso de esfera inestable"] = {
50757,
},
["Cronómetro de esfera inestable pasiva"] = {
50758,
},
["Detonar esfera"] = {
50759,
},
["Choque de pena"] = {
50760,
59726,
},
["Pilar de tragedia"] = {
50761,
59727,
},
["Atracción mágica"] = {
50770,
51336,
},
["Estado de arco de relámpagos"] = {
50771,
},
["Summon Unholy Mount Visual"] = {
50772,
},
["Pisotón atronador"] = {
50774,
56062,
59370,
60925,
68771,
80835,
86089,
118973,
121238,
121239,
173135,
195129,
222016,
240126,
271582,
276754,
286321,
287973,
303135,
336418,
392406,
396344,
396346,
396347,
455028,
},
["[ph] exploding barrel trigger"] = {
50775,
},
["Iron Sludge Spawn Visual"] = {
50777,
},
["Void Zone Visual"] = {
50778,
64469,
69422,
82397,
178673,
},
["Runa de destino de energía primigenia"] = {
50781,
},
["Energizar núcleos"] = {
50785,
54069,
56251,
59372,
61407,
62136,
},
["Invocar a enano férrero"] = {
50789,
50790,
50791,
50794,
56243,
59860,
},
["Invocar a trogg férreo"] = {
50792,
50793,
59859,
},
["Acceso a Zul'Drak"] = {
50795,
},
["Núcleo de centrifugadora pasivo"] = {
50798,
},
["Invocar moco deforme"] = {
50801,
50802,
50803,
59858,
},
["Centrifuge Core Visual"] = {
50805,
},
["Aceite de murlhígado"] = {
50809,
},
["Curar unidades cercanas"] = {
50817,
},
["Eliminar caverna de susurros de Serinar"] = {
50818,
},
["Eliminar runa de susurros de Serinar"] = {
50820,
},
["Eliminar cámara de susurros de Serinar"] = {
50821,
},
["Invocar enano terráneo"] = {
50824,
50825,
50826,
},
["Agarrón petrificador"] = {
50836,
},
["Anillo de relámpagos"] = {
50840,
50841,
51849,
59848,
59849,
59861,
},
["Hervor de sangre"] = {
50842,
55974,
65658,
92025,
172676,
229102,
282152,
290538,
316634,
331962,
},
["Espejo de sangre"] = {
50844,
50845,
70445,
70450,
70451,
70821,
70837,
70838,
71510,
206977,
221847,
264603,
264609,
264704,
272385,
},
["Daño de Espejo de sangre"] = {
50846,
},
["Atravesar"] = {
50853,
105859,
196656,
208224,
208225,
226783,
261231,
261232,
262334,
273301,
277571,
301525,
301530,
301536,
301580,
301581,
315277,
315281,
315282,
320249,
323943,
341178,
341185,
1239396,
1239405,
1239407,
},
["Patada lateral"] = {
50854,
81001,
},
["Blue Sky PvP Master"] = {
50855,
},
["Blue Sky Kill Credit"] = {
50856,
},
["Venture Bay PvP Master"] = {
50857,
},
["Venture Bay Kill Credit"] = {
50858,
},
["Vuelo a Sholazar"] = {
50859,
50860,
50861,
},
["Flight to Sholazar (Taxi)"] = {
50863,
},
["Reloj de arena de eternidad cercana"] = {
50867,
},
["Kodo de la Fiesta de la Cerveza"] = {
50869,
},
["Desgarro salvaje"] = {
50871,
126668,
263854,
388301,
},
["Carga sobre montura"] = {
50876,
},
["Rocket (Always Misses)"] = {
50878,
},
["Blood Mirror (Target Picker)"] = {
50883,
},
["Rocket (Hits Target)"] = {
50892,
},
["Valiosos fluidos elementales: Invocar falla de agua"] = {
50893,
},
["Rata de Zul'Drak"] = {
50894,
},
["Choque de relámpagos"] = {
50900,
59852,
62017,
93278,
171727,
178018,
},
["Armadura para piernas de jormungar"] = {
50901,
50964,
},
["Armadura nerubiana para piernas"] = {
50902,
50966,
},
["Sentencia del Embate"] = {
50905,
},
["Sello del Embate"] = {
50907,
50908,
},
["Blood Mirror (Transition Visual)"] = {
50910,
},
["Armadura para piernas de escamas de vermis"] = {
50913,
},
["Validar taxi a Hibergarde"] = {
50914,
},
["Consagración enfurecida"] = {
50915,
},
["Gluttonous Lurkers: Create Basilisk Crystals Cover"] = {
50918,
},
["Crear cristales de basilisco"] = {
50919,
},
["Embate temerario"] = {
50920,
50921,
},
["Descenso en picado sangriento"] = {
50922,
},
["Dash Gash PreSpell"] = {
50923,
},
["Dash Gash ReturnToTank"] = {
50924,
},
["Gluttonous Lurkers: Create Zul'Drak Rat Cover"] = {
50926,
},
["Crear rata de Zul'Drak"] = {
50927,
},
["Rondadores glotones: Invocar a basilisco acechante atiborrado"] = {
50928,
},
["Protección contra las bestias"] = {
50929,
},
["L70ETC Earthquake SMALLER"] = {
50934,
},
["Cuero boreal pesado"] = {
50936,
},
["Coselete de contrahielo"] = {
50938,
},
["Leotardos de contrahielo"] = {
50939,
},
["Hombreras de contrahielo"] = {
50940,
},
["Guantes de contrahielo"] = {
50941,
},
["Botas de contrahielo"] = {
50942,
},
["Cinturón de contrahielo"] = {
50943,
},
["Pechera ártica"] = {
50944,
},
["Leotardos árticos"] = {
50945,
},
["Hombreras árticas"] = {
50946,
},
["Guantes árticos"] = {
50947,
},
["Botas árticas"] = {
50948,
},
["Cinturón ártico"] = {
50949,
},
["Coselete de escamas de escarcha"] = {
50950,
},
["Leotardos de escamas de escarcha"] = {
50951,
},
["Sobrehombros de escamas de escarcha"] = {
50952,
},
["Guantes de escamas de escarcha"] = {
50953,
},
["Botas de escamas de escarcha"] = {
50954,
},
["Cinturón de escamas de escarcha"] = {
50955,
},
["Coselete nerubiano"] = {
50956,
},
["Musleras nerubianas"] = {
50957,
},
["Sobrehombros nerubianos"] = {
50958,
},
["Guantes nerubianos"] = {
50959,
},
["Botas nerubianas"] = {
50960,
},
["Cinturón nerubiano"] = {
50961,
},
["Refuerzo para armadura boreal"] = {
50962,
},
["Refuerzo para armadura boreal pesado"] = {
50963,
},
["Armadura para piernas de pellejo de escarcha"] = {
50965,
60581,
},
["Armadura para piernas de escama de hielo"] = {
50967,
60582,
},
["Mochila de viaje de trampero"] = {
50970,
},
["Bolsa de minero descomunal"] = {
50971,
},
["Sombrero grisáceo"] = {
50972,
55248,
},
["Almete del norte"] = {
50973,
55247,
},
["Sombrero de piel de mapache cómodo"] = {
50974,
55246,
},
["El tirador basto"] = {
50975,
55245,
},
["Burning Throat Aura"] = {
50976,
},
["Portón de la muerte"] = {
50977,
52751,
53822,
57890,
57892,
57910,
57911,
57916,
57917,
175526,
175527,
175528,
175530,
175531,
175532,
175533,
187751,
187753,
190088,
200428,
203485,
203489,
220016,
222995,
225224,
293890,
293891,
316999,
317000,
317464,
331524,
358872,
},
["Golpe colosal"] = {
50978,
151854,
169179,
169755,
169756,
175964,
175973,
220145,
},
["Badanudillos asustado"] = {
50979,
},
["Cataclismo"] = {
50980,
68707,
68953,
80133,
80134,
100761,
102111,
106523,
106527,
106538,
138564,
138565,
152108,
157745,
195815,
237883,
237889,
237933,
237935,
237936,
242943,
},
["Conversión de poder"] = {
50982,
79729,
},
["Oleada titánica"] = {
50983,
},
["Desenterrar"] = {
50984,
105332,
176047,
285655,
286242,
286244,
286245,
432262,
},
["Chupito de Sulfuron"] = {
50986,
},
["Teletransporte a Sholazar"] = {
50987,
},
["Mirada del tribunal"] = {
50988,
59870,
},
["Sanguine Spirit Aura"] = {
50993,
},
["Pellejo fortalecido"] = {
50994,
},
["Presencia de sangre potenciada"] = {
50995,
},
["Invocar espíritu sanguino"] = {
50998,
51204,
},
["Materia oscura"] = {
51000,
51001,
51012,
59868,
65025,
248227,
254612,
255514,
255515,
318971,
318972,
318973,
318974,
319259,
1230978,
1230979,
1230988,
1230989,
1230999,
1231003,
1253616,
1256307,
1256308,
1269587,
1269588,
1269589,
},
["Llamar a capitán del anillo azur"] = {
51002,
51006,
51007,
51008,
},
["Invocar objetivo de materia oscura"] = {
51003,
51004,
},
["Moler"] = {
51005,
169106,
210219,
301999,
302001,
302697,
302698,
302700,
302701,
302703,
302704,
},
["Desvío de alma"] = {
51009,
51011,
},
["Cerveza temible"] = {
51010,
},
["Desangrar"] = {
51013,
425748,
1300791,
1300792,
1300793,
1300795,
1300806,
1301035,
1301397,
1313778,
1313783,
1313789,
1315736,
1315737,
},
["Invocar haz Arcano"] = {
51014,
51017,
},
["Random Ingredient Easy Aura"] = {
51015,
},
["Descarga vampírica"] = {
51016,
},
["Vete a buscar nudorraíz"] = {
51018,
},
["Haz Arcano periódico"] = {
51019,
},
["Arcane Beam Spawn Trigger"] = {
51022,
},
["Finklescript"] = {
51023,
},
["Arcane Beam Visual"] = {
51024,
},
["Lanzar ingrediente"] = {
51025,
},
["Crear funda de medallón Drakkari"] = {
51026,
},
["Invocar patrulla aérea de Ventura y Cía."] = {
51036,
},
["Capturar pollo fugitivo"] = {
51037,
},
["Flight to Sholazar Periodic"] = {
51038,
},
["Thassarian Fail Dummy"] = {
51039,
},
["Venture Co. Air Patrol Periodic (Kill Shot)"] = {
51043,
},
["Cohetes de patrulla aérea de Ventura y Cía."] = {
51044,
},
["Comprobar olla"] = {
51046,
},
["Tienes nudorraíz"] = {
51047,
},
["Siguiente ingrediente"] = {
51049,
},
["Invocar a taumaturgo umbrío Runa Oscura"] = {
51050,
},
["Invocar a custodio gólem férreo"] = {
51051,
},
["Amplificar magia"] = {
51054,
59371,
70408,
120828,
120845,
120846,
120847,
},
["Vete a buscar huevos de águila escabechados"] = {
51055,
},
["Tienes huevo de águila escabechado"] = {
51056,
},
["Vete a buscar guano moteado"] = {
51057,
},
["Consigues guano moteado"] = {
51058,
},
["Vete a buscar alas de murciélago mustias"] = {
51059,
},
["Consigues alas de murciélago mustias"] = {
51060,
},
["Ejército esquelético"] = {
51061,
},
["Vete a buscar sidra hidra condimentada"] = {
51062,
},
["Consigues sidra hidra condimentada"] = {
51063,
},
["Vete a buscar dientes de gárgola pulverizados"] = {
51064,
},
["Consigues dientes de gárgola pulverizados"] = {
51065,
},
["Enseñar ninja"] = {
51066,
},
["Vete a buscar gusano de fango"] = {
51067,
},
["Tienes gusano de fango"] = {
51068,
},
["Vete a buscar un huevo de araña pinchuda"] = {
51069,
},
["Tener huevo de araña pinchuda"] = {
51070,
},
["Flight to Sholazar (Missile Warning)"] = {
51071,
},
["Vete a buscar cabeza de arenque peludo"] = {
51072,
},
["Tromba de las Sombras"] = {
51074,
},
["Tienes cabeza de arenque peludo"] = {
51075,
},
["Flight to Sholazar (Trigger Warning)"] = {
51076,
},
["Vete a buscar transpiración de pirata pútrida"] = {
51077,
},
["Consigues transpiración de pirata pútrida"] = {
51078,
},
["Vete a buscar agua de Corona de Hielo embotellada"] = {
51079,
},
["Consigues agua de Corona de Hielo embotellada"] = {
51080,
},
["Vete a buscar alas de avispa"] = {
51081,
},
["Consigues alas de avispa"] = {
51082,
},
["Vete a buscar mojo prismático"] = {
51083,
},
["Consigues mojo prismático"] = {
51084,
},
["Vete a buscar una garra de raptor"] = {
51085,
},
["Consigues la garra de raptor"] = {
51086,
},
["Vete a buscar grano ámbar"] = {
51087,
},
["Consigues grano ámbar"] = {
51088,
},
["Vete a buscar hielo ardiente"] = {
51089,
},
["Consigues hielo ardiente"] = {
51090,
},
["Vete a buscar garras de dragón reducidas"] = {
51091,
},
["Consigues garras de dragón reducidas"] = {
51092,
},
["Vete a buscar moco de serpiente frío"] = {
51093,
},
["Consigues moco de serpiente frío"] = {
51094,
},
["Vete a buscar mocos de cerdo cristalizados"] = {
51095,
},
["Consigues mocos de cerdo cristalizados"] = {
51096,
},
["Vete a buscar cristales de basilisco machacados"] = {
51097,
},
["Consigues cristales de basilisco machacados"] = {
51098,
},
["Vete a buscar aterratrols"] = {
51100,
},
["Consigues aterratrols"] = {
51101,
},
["Vete a buscar icor de araña congelado"] = {
51102,
},
["Bomba de Escarcha"] = {
51103,
64623,
64624,
64625,
64627,
69845,
69846,
70521,
76682,
},
["Consigues icor de araña congelado"] = {
51104,
},
["Random Ingredient Medium"] = {
51105,
},
["Random Ingredient Hard"] = {
51107,
},
["Deflagración Arcana potenciada"] = {
51110,
59377,
},
["Monte Muzzleshot's Invisibility (Mangal)"] = {
51113,
},
["Monte Muzzleshot's Invisibility (Camp)"] = {
51114,
},
["Detect Monte's Invis (Mangal)"] = {
51115,
},
["Detect Monte's Invis (Camp)"] = {
51116,
},
["Acúfenos"] = {
51120,
},
["Bomba de tiempo"] = {
51121,
59376,
65130,
176362,
176363,
176364,
176365,
176366,
176367,
177618,
206615,
206617,
206618,
212845,
294508,
1240097,
1240099,
},
["Golpe de rayo feroz"] = {
51122,
},
["Máquina de matar"] = {
51124,
51128,
438833,
1250715,
},
["Mirada abrasadora"] = {
51125,
51136,
59866,
59867,
188513,
195682,
195688,
195703,
211293,
211296,
211297,
211298,
211299,
211300,
211303,
211304,
211305,
214415,
214419,
214421,
214422,
242711,
247320,
259133,
259136,
308945,
308962,
343912,
343913,
410126,
410201,
},
["Nueva Forma de las Sombras"] = {
51126,
55086,
},
["Detonar bomba de tiempo"] = {
51132,
},
["Random Ingredient Easy"] = {
51134,
},
["Reanimación apestadora"] = {
51139,
},
["Invocar objetivo de Mirada abrasadora"] = {
51146,
51147,
},
["Lacayo Argenta derrotado: Invocar a lacayo Argenta plagado"] = {
51148,
},
["Invocar a espíritu de coyote"] = {
51149,
},
["Crystal Shatter Visual"] = {
51150,
},
["Dejar cristales Trecho Celestial"] = {
51151,
},
["Random Ingredient Medium Aura"] = {
51154,
},
["Patada de cristal"] = {
51156,
},
["Random Ingredient Hard Aura"] = {
51157,
},
["Cambio de plano"] = {
51162,
153623,
},
["Lanzamadeja enredada"] = {
51165,
},
["Aparición de rayo feroz"] = {
51169,
},
["Asalto enfurecido"] = {
51170,
},
["Coyote Spirit Despawn"] = {
51171,
52173,
},
["De relámpagos a nube"] = {
51172,
},
["A Tangled Skein: Encasing Webs - Effect"] = {
51173,
},
["Invocar cría-Ley"] = {
51175,
},
["Coyote Spirit Depawn Aura"] = {
51176,
},
["Invocar a Goregek el Cazador de Pinocerdas"] = {
51186,
},
["Forcecast Summon Goregek"] = {
51187,
},
["Invocar a Dajik el cazador de avispas"] = {
51188,
},
["Invoca a Zepik el cazador de Gorlok"] = {
51189,
},
["Invocar a Lafoo"] = {
51190,
},
["Invocar a Jaloot"] = {
51191,
},
["Invocar a Moodle"] = {
51192,
},
["Cosmetic - Fire Force Shield (Red)"] = {
51193,
},
["Cosmetic - Low Poly Fire"] = {
51195,
56274,
57931,
},
["Forcecast Summon Dajik"] = {
51196,
},
["Forcecast Summon Zepik"] = {
51197,
},
["Forcecast Summon Lafoo"] = {
51198,
},
["Forcecast Summon Jaloot"] = {
51199,
},
["Forcecast Summon Moodle"] = {
51200,
},
["Cosmetic - Smoking Corpse"] = {
51201,
250883,
},
["Matar necrófago"] = {
51202,
},
["Mente corroída"] = {
51203,
},
["Summon Sanguine Spirit onKill"] = {
51205,
},
["Summon Sanguine Spirit (Missile Burst)"] = {
51208,
},
["Usar el incienso de Soo-liloquio"] = {
51210,
},
["Desaparición de espíritus sanguinos"] = {
51212,
},
["Weather Shrine Active Aura"] = {
51213,
},
["Despawn Sanguine Spirit (visual)"] = {
51214,
},
["Desaparición de prisioneros de Valgarde"] = {
51215,
},
["Alchemist's Apprentice Invisbuff"] = {
51216,
},
["Esclavo de Goregek"] = {
51217,
51624,
},
["Kyle's Test Spell 2(Internal Only)"] = {
51220,
},
["Taxi a la Avanzada de la Liga de Expedicionarios"] = {
51221,
},
["Taxi Path Flavor"] = {
51222,
80010,
},
["Invocar raptor"] = {
51224,
},
["Poder de ataque aumentado 30"] = {
51225,
},
["Withered Batwing Kill Credit"] = {
51226,
},
["Muddy Mire Maggot Kill Credit"] = {
51227,
},
["Amberseed Kill Credit"] = {
51228,
},
["Chilled Serpent Mucus Kill Credit"] = {
51229,
},
["Alchemist Finklestein Kill Credit"] = {
51232,
},
["Captain Grondel Kill Credit"] = {
51233,
},
["Frenzyheart Hill Aura"] = {
51234,
},
["Dan's Passenger 1 - Abandon"] = {
51238,
},
["Mistwhisper Refuge Aura"] = {
51239,
},
["ZP - Retch! (Bunny Aura)"] = {
51241,
},
["ZP - Retch! (Bunny)"] = {
51242,
},
["Dejar estandarte"] = {
51247,
70511,
156222,
},
["Invocar estandarte de La Cruzada Argenta"] = {
51249,
},
["Dan's Eject All Passengers"] = {
51254,
},
["Smoldering Flames, Giest"] = {
51255,
},
["Cadenas de crocolisco cautivo"] = {
51256,
},
["Invocar crocolisco poseído"] = {
51257,
},
["Forcecast Summon Crocolisk"] = {
51258,
},
["Aviso de límites"] = {
51259,
51272,
56966,
1290514,
},
["Aguante aumentado 25"] = {
51263,
},
["Bendición de Zim'Abwa"] = {
51265,
},
["Pilar de Escarcha"] = {
51271,
167171,
},
["Crítico aumentado 15"] = {
51273,
},
["Agilidad aumentada 15"] = {
51274,
},
["Incinerar cadáver"] = {
51276,
},
["Defeated Argent Footman KC"] = {
51279,
},
["Summon Sanguine Spirit (Short Missile Burst)"] = {
51280,
},
["Sanguine Spirit Pre-Aura"] = {
51282,
},
["Sanguine Spirit Pre-Aura2"] = {
51283,
},
["Feed Pet - Visual"] = {
51284,
},
["Golpe sanguino"] = {
51285,
262683,
445791,
},
["Invocar a sirviente de Freya"] = {
51286,
},
["Descarga de Caos"] = {
51287,
69576,
77069,
79939,
116858,
135664,
138559,
156975,
161142,
163308,
164846,
170435,
170442,
170446,
178076,
183227,
183346,
185812,
186523,
186947,
189992,
192956,
193022,
196670,
205121,
211571,
213229,
215279,
215409,
216095,
},
["Kill Tribunal Add"] = {
51288,
51289,
},
["Sed de alma"] = {
51290,
51291,
51292,
179870,
},
["Gran maestro en pesca"] = {
51293,
64484,
},
["Gran maestro cocinero"] = {
51295,
},
["Gran maestro herrero"] = {
51298,
},
["Gran maestro peletero"] = {
51301,
},
["Gran maestro alquimista"] = {
51303,
},
["Gran maestro ingeniero"] = {
51305,
},
["Voluntad inquebrantable"] = {
51307,
182234,
182496,
182497,
182531,
216693,
216699,
216700,
216701,
216702,
216703,
216704,
216705,
216706,
216707,
217042,
335629,
335635,
373456,
384073,
384074,
384583,
384986,
},
["Gran maestro sastre"] = {
51308,
},
["Gran Maestro de joyería"] = {
51310,
},
["Gran maestro encantador"] = {
51312,
},
["A Tangled Skein: Summon Broken Plague Sprayer"] = {
51314,
},
["Toque leproso"] = {
51315,
},
["Lobotomizar"] = {
51316,
163615,
},
["Invocar crocolisco enorme"] = {
51317,
},
["Muñeco de Freya"] = {
51318,
},
["Disfraz de helecho de arena"] = {
51319,
},
["Invocar a chamán Vekjik"] = {
51321,
},
["Telaranas"] = {
51322,
157317,
},
["Injured Rainspeaker Quest Countdown"] = {
51323,
},
["Disparar RJR"] = {
51330,
},
["Acertar a manzana"] = {
51331,
},
["Fallo de tiro a manzana"] = {
51332,
},
["Buscar un tesoro"] = {
51333,
},
["Freya Trigger Dummy"] = {
51335,
},
["Injured Oracle Escort Start"] = {
51341,
},
["Summon Critter Test"] = {
51342,
},
["Razorpine's Fear Effect"] = {
51343,
},
["Razorpine's Fear Aura"] = {
51344,
},
["Invocar cofre Drakkari antiguo"] = {
51345,
},
["¡Paliza a Ventura y Cía.!"] = {
51346,
51348,
51351,
51352,
51353,
},
["Brillo de Ventura y Cía."] = {
51349,
51359,
51360,
},
["Sholazar Basin - Freya's Vines"] = {
51354,
},
["Lanzaarpones"] = {
51355,
},
["Vómito vil"] = {
51356,
54340,
146523,
198446,
198499,
198501,
198502,
},
["Invocar araña"] = {
51357,
149990,
183394,
200739,
309984,
1315902,
},
["Deslizarse"] = {
51358,
116552,
},
["Holy Channeling"] = {
51361,
118247,
148466,
},
["Ola de Naturaleza"] = {
51365,
},
["Miss Apple, Hit Bird"] = {
51366,
},
["Pure Evil: Entangling Roots Visual"] = {
51367,
},
["Señal de caer para estornino"] = {
51369,
},
["Invocar espectro Drakkari"] = {
51370,
},
["Lanzar manzana al suelo"] = {
51371,
},
["Canalizar relámpagos y hielo"] = {
51380,
},
["Lanzar granada"] = {
51381,
62486,
62487,
108298,
114152,
131414,
131415,
156294,
156655,
174530,
181987,
197699,
197706,
255011,
255248,
},
["Forcecast Summon Huge Crocolisk"] = {
51382,
},
["Arma de runas congelada 2"] = {
51385,
},
["Arma de runas congelada 3"] = {
51386,
},
["Arma de runas congelada 4"] = {
51387,
},
["Arma de runas congelada 5"] = {
51388,
},
["Mal en estado puro: rechazar saronita"] = {
51393,
},
["Diezmar estado"] = {
51394,
},
["Fuerza de vida"] = {
51395,
75026,
},
["Mal en estado puro: mella de Korfax"] = {
51396,
},
["Desenterrar cristal brillante"] = {
51397,
},
["Desenterrar armadura centelleante"] = {
51398,
},
["Desenterrar gema resplandeciente"] = {
51400,
},
["Desenterrar fuente abrillantada"] = {
51401,
},
["Desenterrar tesoro brillante"] = {
51402,
},
["Desaparición de manipuladores de cristal"] = {
51403,
},
["Llave de cristal de ritual"] = {
51404,
},
["Buscando un tesoro"] = {
51405,
290857,
290892,
},
["Digging for Treasure Aura"] = {
51407,
},
["Oso de batalla grande"] = {
51412,
},
["Venomous Breath Aura"] = {
51414,
},
["Aliento venenoso"] = {
51415,
1290171,
1290174,
1293336,
1293337,
1299064,
1299065,
},
["Digging for Treasure Ping"] = {
51420,
},
["Golpe destructivo"] = {
51430,
},
["Liberar poder"] = {
51431,
},
["Invocar a sirviente descerebrado"] = {
51433,
51436,
},
["Invocar a rayador"] = {
51435,
},
["Huesos humeantes"] = {
51437,
51438,
246917,
246918,
289352,
289353,
},
["Desenterrar liebre pletórica"] = {
51441,
},
["Bendición de la liebre pletórica"] = {
51442,
},
["Desenterrar insecto centelleante"] = {
51443,
},
["Brillo de insecto centelleante"] = {
51444,
},
["Check in With Bixie: Fizzcrank Airstrip to Dens of Dying Taxi"] = {
51446,
},
["Forcecast Set Oracle Friendly"] = {
51447,
},
["Oracle Intro Quest Complete"] = {
51448,
},
["Corrupción rúnica"] = {
51460,
51462,
},
["Semblante ligado al hielo"] = {
51461,
53274,
53275,
},
["Furia de los Corazón Frenético"] = {
51469,
},
["Poderío de hierro"] = {
51484,
},
["Piel de tierra"] = {
51489,
},
["Tormenta de truenos"] = {
51490,
52717,
53071,
55825,
57784,
59154,
60010,
71935,
77556,
79797,
80068,
204406,
204408,
221092,
222883,
227509,
228947,
238515,
252571,
252589,
252590,
252591,
270760,
281377,
371773,
372532,
385141,
385168,
385311,
397265,
397266,
397267,
1246513,
},
["Golpe inexorable"] = {
51491,
59039,
},
["Puño de hierro"] = {
51494,
134832,
134833,
134859,
},
["Upper Deck - Bear Mount"] = {
51495,
},
["Rayo cincelador"] = {
51496,
59034,
75184,
},
["Llamarada ardiente"] = {
51500,
58579,
86087,
122012,
131781,
183396,
183399,
206224,
228193,
228197,
228200,
247912,
288494,
427247,
},
["Clear Patrol Quests"] = {
51506,
},
["Invocar fragmentizo"] = {
51507,
},
["G.R.A.N.A.D.A. de fiesta"] = {
51508,
51510,
},
["Clear Patrol Quests II"] = {
51509,
},
["Lanzar roca de hielo"] = {
51511,
51590,
54539,
},
["Auspicio de Neltharion"] = {
51512,
},
["Clear Troll Patrol Quests"] = {
51515,
},
["Death Knight Initiate Visual"] = {
51519,
},
["Death Knight Initiate (Male, Human)"] = {
51520,
},
["Death Knight Initiate (Female, Human)"] = {
51534,
},
["Death Knight Initiate (Male, Night Elf)"] = {
51535,
},
["Death Knight Initiate (Female, Night Elf)"] = {
51536,
},
["Death Knight Initiate (Female, Dwarf)"] = {
51537,
},
["Death Knight Initiate (Male, Dwarf)"] = {
51538,
},
["Death Knight Initiate (Male, Gnome)"] = {
51539,
},
["Death Knight Initiate (Female, Gnome)"] = {
51540,
},
["Death Knight Initiate (Male, Draenei)"] = {
51541,
},
["Death Knight Initiate (Female, Draenei)"] = {
51542,
},
["Death Knight Initiate (Male, Orc)"] = {
51543,
},
["Death Knight Initiate (Female, Orc)"] = {
51544,
},
["Death Knight Initiate (Female, Troll)"] = {
51545,
},
["Death Knight Initiate (Male, Troll)"] = {
51546,
},
["Death Knight Initiate (Male, Tauren)"] = {
51547,
},
["Death Knight Initiate (Female, Tauren)"] = {
51548,
},
["Death Knight Initiate (Male, Forsaken)"] = {
51549,
},
["Death Knight Initiate (Female, Forsaken)"] = {
51550,
},
["Death Knight Initiate (Male, Blood Elf)"] = {
51551,
},
["Death Knight Initiate (Female, Blood Elf)"] = {
51552,
},
["Agarrar carne con garras"] = {
51553,
},
["Maremotos"] = {
51564,
53390,
211991,
231785,
412471,
},
["Botas guardaquitina oscuras"] = {
51568,
},
["Leotardos árticos oscuros"] = {
51569,
},
["Pechera ártica oscura"] = {
51570,
},
["Guardamuñecas árticos"] = {
51571,
},
["Yelmo ártico"] = {
51572,
},
["Patrullando"] = {
51573,
237851,
},
["Strip On Patrol Aura"] = {
51580,
},
["[DND] Creature Random Size (0 - 50)"] = {
51583,
},
["Torrente helado"] = {
51584,
209692,
},
["Estado Clamaneblina"] = {
51589,
},
["Recoger prole primordial"] = {
51592,
51593,
},
["Invocar prole primordial"] = {
51595,
},
["Cocooned: Player Not On Quest"] = {
51596,
},
["Invocar a cautivo plagado"] = {
51597,
},
["Cocooned: Player On Quest"] = {
51598,
},
["Invocar a lacayo cautivo"] = {
51599,
},
["Capón"] = {
51601,
80146,
91050,
120738,
127433,
133160,
163126,
217490,
220956,
244888,
249864,
316068,
338004,
342248,
},
["Cadenas de Rhunok"] = {
51606,
51607,
},
["Arresto estático"] = {
51612,
59033,
},
["Sacerdote de Rhunok: Canal a profeta"] = {
51616,
},
["Chirrido de alma en pena"] = {
51897,
75438,
},
["Cosmetic - Arcane Force Shield (Yellow - Chest x1.25)"] = {
51619,
},
["Sombras enfurecidas"] = {
51622,
57854,
},
["Sholazar Guardian Heartbeat"] = {
51623,
},
["Brebaje letal"] = {
51626,
197044,
},
["Estímulo venenoso"] = {
51637,
},
["Elemental Rift: Air Rift Visual"] = {
51638,
},
["Rainspeaker Canopy Aura"] = {
51639,
},
["Taunt Flag Targeting"] = {
51640,
},
["Sparktouched Haven Aura"] = {
51641,
},
["Spearborn Encampment Aura"] = {
51642,
},
["Kartak's Hold Aura"] = {
51643,
},
["Mosswalker Village Aura"] = {
51644,
},
["Skyreach Pillar Aura"] = {
51645,
},
["Invocar tierra congelada"] = {
51648,
},
["Lifeblood Pillar Aura"] = {
51649,
},
["Bristlepine Den Aura"] = {
51650,
},
["Sapphire Hive Aura"] = {
51651,
},
["River's Heart Aura"] = {
51652,
},
["Aura de guardián wolvar"] = {
51653,
},
["Gorloc Guardian Aura"] = {
51654,
},
["BOTM - Create Empty Brew Bottle"] = {
51655,
},
["Mount Mammoth Cue"] = {
51656,
},
["Bandera de Provocar"] = {
51657,
52605,
177735,
177736,
177740,
177741,
177760,
177761,
396061,
396063,
457161,
457165,
1272185,
1272188,
},
["Montar sobre mamut Partecolmillos"] = {
51658,
},
["Colocar arnés"] = {
51659,
},
["Entregar mamut"] = {
51660,
},
["Har'koa at the Altar of Har'koa: Invisibility"] = {
51666,
},
["Acortar"] = {
51667,
197020,
},
["Bridle Channel"] = {
51670,
},
["Embestir"] = {
51678,
54107,
54109,
59730,
60206,
62308,
62345,
67441,
67796,
73740,
78372,
81888,
93492,
142665,
149417,
151686,
160147,
160193,
212981,
264254,
275568,
279800,
287099,
327098,
},
["Pisotón elevador"] = {
51681,
1231329,
},
["Asesinato múltiple"] = {
51690,
57840,
57841,
57842,
61851,
133009,
133010,
163287,
163288,
170687,
194364,
305356,
305359,
305360,
307207,
318541,
319107,
385813,
385814,
424556,
424562,
424564,
470786,
474478,
474483,
1235074,
1235097,
1235100,
1248011,
1248012,
1248032,
1248035,
1248065,
1248603,
1249937,
1259915,
1263280,
},
["BOTM - Empty Bottle Throw - Resolve"] = {
51694,
},
["BOTM - Empty Bottle Throw - Impact Creature"] = {
51695,
},
["BOTM - Empty Bottle Throw - Impact Ground"] = {
51697,
},
["Honor entre ladrones"] = {
51699,
198031,
198032,
},
["Acceso al Altar de Quetz'lun"] = {
51715,
},
["Raya abisal pequeña"] = {
51716,
},
["Altar de Quetz'lun: Invocar material para ti"] = {
51717,
},
["Altar of Quetz'lun: Script Effect Player Cast Mirror Image"] = {
51718,
},
["Altar of Quetz'lun: Material You's Mirror Image Aura"] = {
51719,
},
["Dominio de Acherus"] = {
51721,
54055,
},
["Abanico de cuchillos"] = {
51723,
63753,
65955,
67706,
69921,
79584,
79851,
82789,
96098,
97667,
107105,
128044,
133085,
142163,
145422,
148140,
150981,
150982,
156676,
164463,
165755,
173104,
177105,
177119,
178053,
183936,
221515,
226063,
234278,
242485,
267354,
267357,
272380,
273606,
283676,
285005,
286361,
294868,
315951,
326459,
427000,
455907,
458582,
458639,
458654,
464353,
1216641,
1216642,
1247747,
1249931,
1260640,
1260641,
1297429,
1302106,
1302584,
},
["Complete Tenris Mirkblood Quest (TRAP)"] = {
51728,
},
["Bendición de Zim'Torga"] = {
51729,
51749,
},
["Shoot (Hemet Nesingwary)"] = {
51736,
},
["Engalanar hojarruna"] = {
51737,
51762,
51769,
51770,
51771,
},
["Rotar"] = {
51739,
51767,
328158,
328239,
330540,
},
["Efecto de Trampa de inmolación"] = {
51740,
},
["Suicide (No Log)"] = {
51744,
63417,
},
["Indica el ataque a Hemet"] = {
51748,
},
["Alaridos de los muertos"] = {
51750,
193364,
214798,
214817,
},
["Estampi pisa fuerte"] = {
51752,
},
["Domadora de elementos Dagoda: canal de Escarcha"] = {
51754,
},
["Montar sobre Estampi"] = {
51757,
},
["Reflejo de Fuego"] = {
51758,
},
["Invocar y montar a Estampi"] = {
51759,
},
["Lluvia de oscuridad"] = {
51761,
52149,
52152,
52171,
52180,
157772,
157773,
157780,
157785,
178517,
178518,
},
["Reflejo Arcano"] = {
51766,
},
["Scourge Invasion Blood Vat Bunny"] = {
51773,
},
["Brewfest - Relay Race - Intro - Fail Quest"] = {
51778,
},
["Descarga de Pirofrío"] = {
51779,
69869,
69984,
70616,
88079,
146762,
164313,
167677,
199219,
},
["Invocar a protector Runa Oscura"] = {
51780,
},
["Rabieta desquiciada"] = {
51781,
51782,
},
["Descarga estática"] = {
51783,
140472,
140474,
140475,
220227,
245745,
270610,
296518,
298675,
298682,
298683,
302384,
303366,
303367,
303370,
342243,
391717,
473983,
474174,
474179,
474189,
1218189,
1219504,
1251783,
},
["Golpe espectral"] = {
51786,
72198,
174540,
224175,
294514,
329466,
},
["Descarga mística"] = {
51787,
},
["Alma perdida"] = {
51788,
184646,
195268,
213407,
304043,
333801,
362055,
362342,
362472,
365641,
365650,
365652,
367770,
415007,
},
["Crear trampa de inmolación"] = {
51790,
},
["Wolvar Location Ping"] = {
51791,
},
["Sitio wolvar periódico"] = {
51792,
},
["Gorloc Location Periodic"] = {
51793,
},
["Gorloc Location Ping"] = {
51794,
},
["Shadow Channelling (10 sec)"] = {
51795,
},
["Brewfest - Relay Race - Intro - Quest Complete"] = {
51798,
},
["Intelecto rúnico"] = {
51799,
},
["Poderío de Malygos"] = {
51800,
},
["Crecimiento cristalino"] = {
51805,
196776,
196783,
201165,
309442,
309456,
},
["Flujo de poder"] = {
51806,
385923,
462309,
1262719,
1262720,
},
["Portal de Arthas"] = {
51807,
},
["Furia de los azules"] = {
51808,
},
["Comprobación de salud de Brann"] = {
51810,
},
["Complete Tenris Mirkblood Quest (ITEM)"] = {
51812,
},
["Los líderes de Jin’Alai: invocar el tesoro de Chulo el Loco"] = {
51813,
},
["Los líderes de Jin’Alai: invocar el tesoro de Gawanil"] = {
51814,
},
["Los líderes de Jin’Alai: invocar el tesoro de Kutube'sa"] = {
51815,
},
["Tifón"] = {
51817,
55087,
61391,
88074,
88075,
91341,
97636,
97637,
132469,
144205,
162631,
164337,
292155,
292156,
371793,
421636,
421647,
424373,
},
["Zarandeo pujante"] = {
51819,
61514,
},
["Eliminar objetos retenedores"] = {
51822,
},
["Drakuru de la Plaga de Arthas"] = {
51825,
},
["Transformación drakuru"] = {
51834,
},
["Cosmetic - Channel Omni"] = {
51835,
405243,
424449,
},
["Los plátanos caen al suelo"] = {
51836,
},
["La naranja cae al suelo"] = {
51837,
},
["La papaya cae al suelo"] = {
51839,
},
["Desaparición de lanzador de fruta"] = {
51840,
},
["Añublador"] = {
51841,
},
["Chicken Location Ping"] = {
51843,
},
["Force Cast Fruit Drop Trigger"] = {
51844,
},
["Resguardo de Freya"] = {
51845,
62906,
62907,
62947,
},
["Pollo asustado"] = {
51846,
},
["Bendición de la camarera"] = {
51847,
68269,
110167,
286589,
},
["Invocar caldera perturbada"] = {
51848,
},
["Murciabadejo vampírico"] = {
51851,
},
["El Ojo de Acherus"] = {
51852,
},
["Hacha de caza de monstruos"] = {
51853,
},
["Descarga de muerte"] = {
51854,
51855,
220101,
264106,
341105,
},
["Siete veces recompensado"] = {
51856,
},
["Cuchilla de Escarcha"] = {
51857,
79093,
79810,
152432,
155289,
159240,
},
["Succión de Acherus"] = {
51858,
51859,
},
["Breaking Through Jin'Alai: Summon Akil'zon"] = {
51861,
},
["Breaking Through Jin'Alai: Summon Zul'Aman Gods Master"] = {
51862,
},
["Breaking Through Jin'Alai: Quest Complete Force Cast"] = {
51863,
},
["Player Summon Nass"] = {
51864,
},
["Invocar a Nass"] = {
51865,
},
["Dar patada a Nass"] = {
51866,
},
["Nass Say"] = {
51867,
},
["Nass Periodic Say"] = {
51868,
},
["Recoger muestra de pelo"] = {
51870,
},
["Nass Kill Credit"] = {
51871,
},
["Muestra de pelo recogida"] = {
51872,
},
["Gusano de sangre"] = {
51873,
79893,
165763,
196361,
197509,
282186,
},
["Explosión de viento frío"] = {
51877,
191038,
},
["Tajo de hielo"] = {
51878,
},
["Corroer carne"] = {
51879,
55856,
57076,
72728,
347000,
},
["Limpiar espíritu"] = {
51886,
66056,
82341,
103550,
234893,
426213,
440012,
},
["Devolver el Ojo de Acherus"] = {
51887,
52694,
},
["Invocar ojo de Acherus"] = {
51888,
416753,
},
["Quest Accept Summon Nass"] = {
51889,
},
["Vuelo sobre el Ojo de Acherus"] = {
51890,
},
["Pero primero mi descendencia: Invocar a descendiente de Har'koa liberado"] = {
51891,
},
["Eye of Acherus Visual"] = {
51892,
},
["Bigote de Har'koa"] = {
51895,
},
["Llamada de los muertos"] = {
51900,
195585,
195587,
195588,
195589,
202441,
202442,
},
["Látigo de sueño"] = {
51901,
78921,
249237,
},
["Caos"] = {
51902,
51903,
70802,
201093,
226414,
308618,
350960,
387506,
394087,
},
["Invocar necrófagos en la Cruzada Escarlata"] = {
51904,
54522,
},
["Death Knight Rune Weapon Scaling"] = {
51906,
},
["Disparar pinotajo"] = {
51907,
},
["Cosmetic - Shadowstep"] = {
51908,
127511,
137091,
1242215,
},
["Kickin' Nass and Takin' Manes: Quest Complete (Force Cast)"] = {
51909,
},
["Kickin' Nass: Quest Completion"] = {
51910,
},
["Determinación imperecedera"] = {
51915,
180718,
185561,
191239,
1257914,
},
["Undying Resolve (MAKE VISIBLE TO SUMMONER ONLY)"] = {
51916,
},
["Cosmetic Steam Blast"] = {
51920,
},
["Sueño lapso"] = {
51922,
51928,
},
["Eye of Acherus Flight (Boost)"] = {
51923,
},
["Traje de corsario"] = {
51926,
},
["Death_Decay Visual"] = {
51927,
},
["Bloody Explosion (Green)"] = {
51929,
},
["Transformación de trol de la Plaga"] = {
51930,
},
["Lanzar naranja"] = {
51931,
102865,
115678,
121903,
},
["Lanzar plátano"] = {
51932,
110216,
110217,
110220,
110221,
},
["Lanzar papaya"] = {
51933,
},
["Trigger Throw Orange"] = {
51934,
},
["Trigger Throw Bananas"] = {
51935,
},
["Trigger Throw Papaya"] = {
51936,
},
["Visual Flash"] = {
51939,
},
["Pasos de destilación completados"] = {
51941,
},
["Destilación completada"] = {
51943,
},
["Maniobra evasiva"] = {
51946,
173302,
},
["Margarita Kill Credit"] = {
51949,
},
["Suerte de Hierro Negro"] = {
51952,
},
["Hierba para pipa Hierro Negro"] = {
51953,
},
["Entusiasmado"] = {
51954,
1216212,
},
["Borrachuzo temible"] = {
51955,
},
["Llamada del guardián de vida"] = {
51957,
},
["Teletransporte a: Zul'Farrak"] = {
51958,
},
["Red para pollos"] = {
51959,
},
["Montura de vermis de escarcha"] = {
51960,
},
["Cobertura de pollo capturado"] = {
51961,
},
["Ofrecer ponche salvaje"] = {
51962,
},
["Incienso de torturador"] = {
51964,
},
["Disfraz de la Plaga"] = {
51966,
52191,
52192,
52842,
},
["Mojo de dios oso ártico"] = {
51967,
},
["An End to the Suffering: Quest Accept/Gossip Option"] = {
51968,
},
["Inestabilidad de disfraz de la Plaga"] = {
51971,
},
["Forge Credit"] = {
51973,
51974,
},
["Town Hall Credit"] = {
51976,
51977,
},
["Baba Jormungar"] = {
51978,
},
["Bastión Escarlata"] = {
51979,
},
["Scarlet Hold Credit"] = {
51980,
},
["Chapel Credit"] = {
51981,
51982,
},
["Ojos que ven en la distancia"] = {
51985,
},
["Sobre caballo bayo"] = {
51986,
391817,
392096,
},
["Rayos y truenos"] = {
51995,
140177,
1288049,
1288074,
1288087,
1288092,
1288235,
1292518,
1314051,
},
["Sudario"] = {
52006,
195517,
195519,
},
["Mutagén etéreo"] = {
52009,
},
["Disfraz de la Plaga caducando"] = {
52010,
},
["Haz renovador"] = {
52011,
},
["Golpear y gruñir"] = {
52021,
},
["Forma de hierro"] = {
52022,
},
["Invocar cuenco"] = {
52023,
},
["Atraer necrófago"] = {
52037,
},
["Kill Credit Script Effect"] = {
52038,
68330,
78281,
78512,
},
["Freya Conversation Credit"] = {
52045,
},
["Bendición de Zim'Rhuk"] = {
52051,
},
["Misil buscador"] = {
52053,
67192,
260811,
260813,
260815,
260829,
260835,
260836,
260837,
260838,
287575,
287576,
312108,
312109,
312126,
1227441,
1227442,
1228335,
},
["Teletransporte de Sholazar a Un'goro"] = {
52056,
},
["Teletransporte de Un'goro a Sholazar"] = {
52057,
},
["Lanzar hachas"] = {
52059,
65573,
170673,
261548,
281714,
},
["Miedo de relámpagos"] = {
52061,
},
["Agotar"] = {
52063,
171664,
180177,
383412,
},
["Throw Bomb Periodic Aura"] = {
52065,
},
["La llamada de El Etimidiano"] = {
52066,
52081,
52082,
},
["Aura de Regeneración"] = {
52067,
57056,
},
["Blightguard Trigger Remove Disguise"] = {
52068,
},
["Eliminar disfraz de guardia de añublo"] = {
52069,
},
["Invocar a enano intrépido"] = {
52070,
},
["Ira de muerte"] = {
52071,
},
["Enano entrega naranajas"] = {
52073,
},
["Enano entrega plátanos"] = {
52074,
},
["Inmunidad de conductor de El Etimidiano"] = {
52075,
},
["Enano entrega papaya"] = {
52076,
},
["Llamas humeantes persistentes"] = {
52077,
},
["Trigger Spawn Dwarf"] = {
52078,
},
["Impacto de rayo feroz"] = {
52079,
},
["Partir huesos"] = {
52080,
},
["Cuchillo de Ahunae"] = {
52083,
52090,
},
["Drakuramas Teleport Script 01"] = {
52089,
},
["Drakuramas Teleport 01"] = {
52091,
},
["Carga eléctrica temporal"] = {
52092,
52097,
},
["Cosmetic Teleport Effect"] = {
52096,
},
["Invocar a rastreador Corazón Frenético"] = {
52100,
},
["Puños ardientes"] = {
52101,
76086,
175593,
272668,
272669,
},
["Gorloc Sleep"] = {
52102,
},
["Stealth Walk Animation"] = {
52103,
},
["Golpe ardiente"] = {
52105,
120939,
402793,
402795,
414489,
},
["Canalizar rayo"] = {
52106,
},
["Gobernadores de Conquista del Invierno"] = {
52108,
},
["Dejar troncos"] = {
52115,
},
["Fragmentos pulsantes"] = {
52117,
52118,
},
["Intensidad de Jaloot"] = {
52119,
},
["Cresa de sangre"] = {
52121,
249251,
},
["Rayo de máquina de sangre"] = {
52122,
},
["Asalto de ensombrecedor del cielo"] = {
52124,
52125,
52147,
},
["Incitar cresas"] = {
52126,
249249,
},
["Arremetida gigantesca"] = {
52139,
},
["Cadenas de Caminamoho"] = {
52140,
},
["Ojo de la Luna Negra"] = {
52141,
132789,
},
["Invocar a víctima Caminamoho"] = {
52142,
},
["Invocar runa explosiva"] = {
52144,
249268,
},
["Runa explosiva"] = {
52145,
180370,
180375,
180377,
180383,
180385,
256924,
256926,
277625,
277626,
},
["Cosmetic - Love"] = {
52148,
62011,
111786,
129486,
372036,
},
["Red de murciélago"] = {
52151,
},
["Cañón automático montado"] = {
52153,
},
["Invocar cosas brillantes"] = {
52156,
},
["Mosswalker Quest Credit"] = {
52157,
},
["Mosswalker Self Ping"] = {
52159,
},
["Rastro correcto"] = {
52160,
},
["Gekgek's Say Trigger"] = {
52161,
},
["Gekgek's Say Periodic"] = {
52162,
},
["Rastro incorrecto"] = {
52163,
},
["Scourge Invasion Blood Machine Beam, Vat"] = {
52164,
},
["Cosmetic - Stun Permanent (no anim)"] = {
52165,
},
["Blood Machine Bunny Dest Machine OnSpawn"] = {
52168,
},
["Saquear a víctima Caminamoho"] = {
52170,
},
["El famoso sombrero de don Carlos"] = {
52172,
},
["Descifrar"] = {
52175,
104581,
123542,
123545,
123602,
283065,
},
["Tumba del Sin Corazón"] = {
52182,
},
["Ataduras de sumisión"] = {
52185,
},
["Noto una alteración: Invocar a gatito de Har'koa"] = {
52186,
},
["I Sense a Disturbance: Character Force Cast From Gossip"] = {
52187,
},
["I Sense a Disturbance: Abandon Vehicle"] = {
52189,
},
["Invocar vehículo de gárgolas"] = {
52190,
},
["Force Cast Scourge Disguise"] = {
52193,
},
["Force Cast Summon Gargoyle"] = {
52194,
},
["Vencedor Razaescarcha"] = {
52196,
},
["Pergamino en cofre"] = {
52198,
},
["Vic's Plane Dummy"] = {
52199,
},
["Invocar máquina voladora de Vic"] = {
52200,
},
["Disparo de Gundam"] = {
52201,
52202,
},
["Vuelo en gárgola: abandonar vehículo"] = {
52203,
},
["Eyectar pasajero 3"] = {
52205,
64631,
94673,
95204,
},
["Salto magullador de cara"] = {
52206,
52631,
69504,
71164,
83008,
},
["Devorar humanoide"] = {
52207,
52632,
53110,
53111,
69503,
71163,
83007,
},
["Rainspeaker Treasures: Invisibility"] = {
52213,
},
["Rainspeaker Treasures: See Invisibility"] = {
52214,
},
["Kartak and Sparktouched: Invisibility"] = {
52215,
},
["Kartak and Sparktouched: See Invisibility"] = {
52217,
},
["Máquina voladora de Vic"] = {
52218,
},
["El aliento de Har'koa"] = {
52219,
},
["Vacío de la fuente de almas"] = {
52222,
},
["Chapotear"] = {
52223,
153269,
},
["Cosmetic - Infected Wounds"] = {
52225,
},
["Aterrizar máquina voladora"] = {
52226,
56793,
},
["Diluir caldera de añublo"] = {
52227,
},
["Infectado por peste"] = {
52230,
},
["Efecto de caldera diluida"] = {
52231,
},
["Invocar a guardia de añublo asustado"] = {
52232,
},
["Teleport Visual (Evil)"] = {
52233,
52235,
},
["Summon Pumpkin Burst Delay"] = {
52236,
},
["Pisotón destrozador"] = {
52237,
59529,
142771,
157291,
157307,
157308,
157310,
157311,
211785,
269674,
275552,
319188,
322978,
445559,
1257502,
1264344,
},
["Templar"] = {
52238,
52654,
52661,
308452,
1268828,
},
["Drakuramas Teleport Script 02"] = {
52239,
},
["Drakuramas Teleport 02"] = {
52240,
},
["Dark Banish State"] = {
52241,
},
["Foundation for Revenge: Soul Font Void Channel"] = {
52242,
},
["Orange Radiation, Small"] = {
52243,
},
["Embelesar geist"] = {
52244,
},
["Cosechar cristal de añublo"] = {
52245,
},
["Dan's Passenger 2 - Abandon"] = {
52246,
},
["Seleccionar cristal como objetivo"] = {
52247,
},
["Kill Credit - Blighted Geist"] = {
52248,
},
["Maleficio de Aire de Quetz'lun"] = {
52249,
},
["Maleficio de Quetz'lun"] = {
52250,
},
["Palo de maleficios de Quetz'lun"] = {
52251,
},
["Canalizar embelesar"] = {
52252,
52389,
52487,
53102,
},
["Cohetes aire-aire"] = {
52254,
},
["Motor en llamas"] = {
52255,
},
["Vic's Flying Machine Validate"] = {
52256,
},
["Invocar cristal de añublo recolectado"] = {
52258,
},
["Vic's Flying Machine Aggro Dummy"] = {
52259,
},
["Vic's Flying Machine Aggro Periodic"] = {
52260,
},
["Trampa de cristal de añublo recolectado"] = {
52261,
},
["¡Acorralado y furioso!"] = {
52262,
},
["Caballo robado"] = {
52263,
},
["Entregar caballo robado"] = {
52264,
},
["Repo"] = {
52265,
},
["Llamar al jinete oscuro"] = {
52266,
},
["Desaparición de caballo"] = {
52267,
},
["Ráfaga de relámpagos"] = {
52269,
54916,
137233,
138196,
224128,
},
["Colisión violenta"] = {
52271,
168944,
168959,
168961,
279696,
279697,
},
["Consumir górloc"] = {
52274,
},
["Reino de las Sombras"] = {
52275,
52357,
52359,
52693,
},
["Invocar a Kartak"] = {
52276,
},
["Invocar destrero de la Muerte"] = {
52277,
52291,
52382,
},
["Maleficio de Fuego de Quetz'lun"] = {
52278,
},
["Hell Hath a Fury: High Priestess Tua-Tua on Burn"] = {
52279,
},
["Destrero desatado"] = {
52280,
},
["Llama del vidente"] = {
52281,
},
["Rugido del Señor de la Guerra"] = {
52283,
},
["Maleficio de Escarcha de Quetz'lun"] = {
52287,
},
["Invocar jinete oscuro de Acherus"] = {
52289,
},
["Elementos dominados"] = {
52290,
},
["Desaparición de jinete oscuro de Acherus"] = {
52294,
},
["DK 1"] = {
52298,
52299,
52300,
52301,
52312,
},
["Hell Hath a Fury: High Priest Hawinni on Frozen"] = {
52303,
},
["Carga furiosa"] = {
52305,
52311,
101025,
138062,
138063,
202224,
202225,
227510,
272646,
364133,
364180,
364183,
364187,
392233,
392235,
392236,
392597,
418637,
418639,
418640,
418642,
419877,
419879,
425029,
425031,
455846,
455848,
455851,
455853,
},
["Esputo recogido"] = {
52306,
},
["Esputo de hidra"] = {
52307,
},
["Recoger muestra de esputo"] = {
52308,
},
["Voluntad de guerrero"] = {
52309,
},
["Iniciar carrera de Destrero de la muerte"] = {
52313,
52360,
},
["Dejar cargas"] = {
52315,
},
["Defender"] = {
52317,
62552,
62719,
64100,
64101,
66482,
142174,
142392,
236018,
269110,
415971,
415975,
427342,
427359,
},
["Embate de leñador"] = {
52318,
},
["Réquiem de jinete"] = {
52319,
},
["Hell Hath a Fury: Random Circumference Point Ice Chunk"] = {
52320,
},
["Perseverancia de los dioses"] = {
52321,
52323,
},
["Detonar cargas"] = {
52322,
},
["Deflagración de carro de la Plaga"] = {
52324,
},
["Explode Scourgewagon:Roller"] = {
52325,
},
["Abalanzarse a las Sombras"] = {
52327,
},
["Moco maleable"] = {
52328,
70852,
70853,
72295,
72296,
72297,
341879,
341880,
341881,
},
["Explode Scourgewagon:Frame"] = {
52329,
},
["Explode Scourgewagon:Grill"] = {
52330,
},
["Explode Scourgewagon:Wheel"] = {
52332,
},
["Invocar a Soo-brada"] = {
52333,
},
["Rezumar petróleo"] = {
52334,
},
["Soltar Disfraz de la Plaga"] = {
52335,
},
["DK 1 Trigger Missile"] = {
52336,
52337,
},
["Espíritu de Har'koa"] = {
52340,
},
["Mal hirviente"] = {
52342,
},
["Krik'Thir Subboss Aggro Trigger"] = {
52343,
},
["Mal ancestral"] = {
52345,
},
["Facultades de jinete"] = {
52347,
},
["Iniciar carrera"] = {
52348,
293258,
},
["Apoderar"] = {
52349,
52350,
},
["Protección de Quetz'lun"] = {
52351,
},
["Devorar carne"] = {
52352,
52467,
58758,
58762,
70393,
245101,
323696,
330586,
337943,
},
["Script Effect - Creature Capture GUID to Dot Variable"] = {
52353,
},
["Script Effect - Creature Attack GUID from Dot Variable"] = {
52354,
},
["Quest Complete Credit Credit"] = {
52355,
},
["Zarpas prestas"] = {
52358,
},
["Carrera mortal completa"] = {
52361,
},
["Llamada de jinete"] = {
52362,
},
["Llamar a Salanar"] = {
52363,
},
["Teletransportar defensores"] = {
52364,
},
["Split Teleport (Horde) (Boat 1)"] = {
52365,
},
["Ritual de Quetz'lun"] = {
52366,
},
["You Reap What You Sow: Quetz'lun's Ritual 02"] = {
52367,
},
["Detonar explosivos"] = {
52369,
52371,
},
["Periodic Despawn Check"] = {
52370,
},
["Reclamar poder"] = {
52381,
265578,
},
["Cosmetic - Periodic Cower Effect"] = {
52384,
},
["Cosmetic - Periodic Cower"] = {
52385,
},
["You Reap What You Sow: Ritual Bunny Channel"] = {
52388,
},
["Embelesar sirviente de Drakuru"] = {
52390,
},
["Tierra agostada"] = {
52392,
52393,
78904,
84324,
114460,
114461,
114463,
114464,
114465,
126856,
126858,
126859,
126862,
126865,
129243,
146221,
146223,
146225,
146228,
146402,
146404,
151766,
151767,
151775,
194324,
227481,
227482,
247135,
247136,
283833,
283834,
283836,
294563,
294709,
294904,
295664,
296375,
370468,
372820,
372825,
373139,
373152,
402401,
402431,
402437,
402444,
405887,
},
["Enfurecer feroz"] = {
52400,
},
["Fuerza aturdidora"] = {
52402,
},
["Invocar gólem fundido"] = {
52405,
},
["WotLK Prologue Light Beam"] = {
52407,
},
["Explosión de seforio"] = {
52408,
66676,
},
["Destructive Ward Kill Credit"] = {
52409,
},
["Colocar carga de seforio"] = {
52410,
54026,
},
["Darmuk Kill Credit Pulse"] = {
52412,
},
["Darmuk Kill Credit to Master"] = {
52413,
},
["Arrastrar vagoneta"] = {
52414,
52465,
52595,
},
["Llevar seforio"] = {
52415,
52418,
66271,
},
["Invocar vagoneta"] = {
52416,
141550,
141554,
},
["Soltar carga de seforio"] = {
52417,
},
["Desvío"] = {
52419,
52420,
52879,
59181,
92614,
92615,
114274,
128346,
184778,
256711,
},
["Wyrmrest Defender: On Low Health Boss Emote to Controller - Random"] = {
52421,
},
["Zero Tolerance Heartbeat Script"] = {
52422,
},
["Traumatismo craneal"] = {
52425,
},
["Servant of Drakuru Heartbeat Periodic"] = {
52426,
},
["WotLK Prologue Light Beam, minor"] = {
52427,
},
["Force Unit to cast Light Beam, minor"] = {
52428,
},
["Mente alabeada"] = {
52430,
},
["Cuerpo alabeado"] = {
52431,
},
["Golpe de inmolación"] = {
52433,
59530,
},
["Cañón Escarlata"] = {
52435,
},
["Asalto con cañón Escarlata"] = {
52436,
},
["Invocar a enjambrista deslizante"] = {
52438,
52439,
},
["Enjambre"] = {
52440,
56158,
56159,
56281,
157920,
157921,
157936,
214450,
214456,
225202,
310414,
446272,
1266549,
1266553,
},
["Enfriarse"] = {
52441,
52443,
},
["Maestro de cañón Escarñata"] = {
52447,
},
["Summon Skittering Infector Periodic"] = {
52448,
},
["Invocar a infeccioso deslizante"] = {
52449,
52450,
},
["Invocar necrófagos"] = {
52451,
52478,
70612,
102603,
102604,
102607,
306097,
},
["Breaking Through Jin'alai: Summon Jan'Alai"] = {
52452,
},
["Breaking Through Jin'Alai: Summon Halazzi"] = {
52453,
},
["Breaking Through Jin'Alai: Summon Nalorakk"] = {
52454,
},
["Supresión de regeneración de salud de vehículo JcJ"] = {
52455,
},
["Soldados de Drak'aguul"] = {
52457,
},
["Órdenes de Drak'aguul"] = {
52458,
},
["Finalizar ronda"] = {
52459,
},
["Rabia imparable"] = {
52461,
53172,
54356,
},
["Esconderse en vagón de mina"] = {
52462,
52463,
},
["Invocar a minero Escarlata"] = {
52464,
},
["Maldición Drakkari"] = {
52466,
},
["Ofrenda del Cosechador"] = {
52479,
52481,
52482,
},
["Explotar necrófago"] = {
52480,
58825,
},
["Har'koa at Zim'Torga: Invisibility & Mod Scale"] = {
52483,
},
["Zim'Torga: Ver invisibilidad de Har'koa en Zim'Torga"] = {
52484,
},
["Altar of Har'koa: ver invisibilidad de Har'koa en el Altar de Har'koa"] = {
52485,
},
["You Reap What You Sow: Quest Complete Force Cast"] = {
52486,
},
["Embelesar abominación hinchada"] = {
52488,
},
["You Reap What You Sow: Respawn Chain Bunnies"] = {
52489,
},
["Transformación de fantasma de minero Escarlata"] = {
52490,
52505,
},
["Esclarecimiento elemental"] = {
52495,
},
["Flatular"] = {
52497,
59564,
},
["Scarlet Ghoul Counter"] = {
52500,
},
["Empowered Moonkin Aura"] = {
52503,
},
["Presencia de Patafuria"] = {
52507,
},
["Lleno a rebosar"] = {
52508,
52510,
52811,
59576,
59579,
59580,
},
["Ofrenda de Tharon'ja"] = {
52509,
},
["Oracle Faction Tracking Quest"] = {
52511,
},
["Web Wrap - Kill Webs"] = {
52512,
},
["Gothik Ghoul Ping"] = {
52513,
52514,
},
["Wolvar Faction Tracking Quest"] = {
52515,
},
["Lleno a rebosar : hueso"] = {
52516,
},
["Scarlet Ghoul Credit"] = {
52517,
},
["Summon Artruis Quest Complete"] = {
52518,
},
["Necrofaplosión"] = {
52519,
52672,
53278,
53632,
58137,
},
["Explode Abomination:Meat"] = {
52520,
},
["Zurrar a necrófago"] = {
52521,
},
["Hemotoxina"] = {
52522,
52871,
58781,
58782,
354124,
1291471,
},
["Explode Abomination:Bloody Meat"] = {
52523,
},
["Telarañas cegadoras"] = {
52524,
59365,
85826,
},
["Bilis de miseria"] = {
52527,
58810,
245119,
},
["Split Teleport (Horde) (Boat 2)"] = {
52528,
},
["Invocar anguila Nadacieno"] = {
52533,
},
["Fixate Trigger"] = {
52536,
74926,
1285906,
},
["Bola de cañón"] = {
52539,
62244,
89697,
89757,
91788,
95491,
95495,
135337,
135349,
135602,
182227,
182642,
182643,
183389,
184164,
184166,
184168,
185455,
185457,
190747,
190748,
195377,
195409,
198935,
},
["Forceitem Goregek"] = {
52542,
},
["Forceitem Dajik"] = {
52544,
},
["Forceitem Zepik"] = {
52545,
},
["Iniciar comprobación de muerte"] = {
52546,
},
["Forceitem Lafoo"] = {
52547,
},
["Forceitem Jaloot"] = {
52548,
},
["Forceitem Moodle"] = {
52549,
},
["Sueño wolvar"] = {
52550,
},
["Árbol de la vida potenciado"] = {
52553,
},
["Dispel Scarlet Ghoul Credit Counter"] = {
52555,
},
["Invocar a Drostan"] = {
52556,
},
["Force Master to Cast Summon"] = {
52559,
},
["Invocar sangre del dios antiguo"] = {
52560,
},
["Atrapazombis de Arthas"] = {
52562,
},
["Corrupción del dios antiguo"] = {
52564,
82356,
82361,
82363,
},
["Explosión trol"] = {
52565,
105310,
},
["Quijotes de cobalto"] = {
52567,
},
["Cinturón de cobalto"] = {
52568,
},
["Botas de cobalto"] = {
52569,
},
["Pechera de cobalto"] = {
52570,
},
["Yelmo de cobalto"] = {
52571,
},
["Sobrehombros de cobalto"] = {
52572,
},
["Drostan On Spawn"] = {
52573,
},
["Combustible para la hoguera: explosión de trol"] = {
52575,
},
["Pulso electromagnético"] = {
52576,
54735,
54750,
467559,
1213380,
},
["Explode Troll:Meat"] = {
52578,
},
["Explode Troll:Bloody Meat"] = {
52580,
},
["Flesh Visual"] = {
52582,
},
["Influencia del dios antiguo"] = {
52583,
},
["Influencia de los dioses antiguos"] = {
52584,
},
["Cue Drostan Response Set 1"] = {
52585,
},
["Assign Kill Credit to Master"] = {
52587,
64095,
},
["Escape del grifo esquelético"] = {
52588,
52589,
},
["Forcecast See Chicken Invis"] = {
52591,
},
["Maldición de fatiga"] = {
52592,
59368,
76094,
},
["Fingir muerte de abominación hinchada"] = {
52593,
},
["Forcecast See Treasure Invis"] = {
52594,
},
["Medallón de Mam'toth"] = {
52596,
},
["Capítulo 2"] = {
52597,
277270,
},
["El Bastión de Ébano: Capítulo 2, La Tribuna"] = {
52598,
},
["Fuera de control"] = {
52599,
109432,
142149,
218436,
237357,
266308,
266312,
266314,
267186,
267187,
273157,
276744,
1231030,
1263271,
1263275,
1263281,
},
["Mamut enfurecido"] = {
52600,
},
["Enraged Mammoth: Trample Aura for On Death Kill Credit"] = {
52607,
},
["Lanzar linterna"] = {
52608,
81764,
},
["Rugido salvaje"] = {
52610,
62071,
},
["Enchanted Tiki Warrior: Enchanted Tiki Warrior Visual 01"] = {
52614,
},
["Carámbano"] = {
52615,
148012,
148013,
148014,
148015,
148016,
148017,
148018,
148019,
148020,
148021,
148022,
148023,
159356,
170225,
170293,
214124,
214125,
214126,
214127,
214130,
214752,
214753,
214754,
214755,
214756,
1258082,
1258084,
1258091,
1258109,
1258110,
1271116,
1271126,
1271153,
1271155,
1271163,
1271164,
1271196,
},
["Invocar a cabecilla Drakkari"] = {
52616,
},
["Enchanted Tiki Warrior: Enchanted Tiki Warrior Visual 02"] = {
52617,
},
["Enchanted Tiki Warrior: Enchanted Tiki Warrior Visual 03"] = {
52618,
},
["Enchanted Tiki Warrior: Enchanted Tiki Warrior Glow Visual"] = {
52619,
},
["Drakkari Chieftain Kill Credit"] = {
52620,
},
["Runa de moho"] = {
52622,
},
["Poder rúnico"] = {
52623,
138214,
189096,
195191,
},
["Postcombustión"] = {
52624,
59183,
148579,
279655,
},
["Espada en cofre"] = {
52625,
},
["Flechazo en la cara"] = {
52627,
},
["Runas de batalla"] = {
52630,
},
["Golpe de vacío"] = {
52633,
60590,
102598,
186292,
190224,
},
["Escudo de vacío"] = {
52634,
58813,
102599,
115236,
115240,
132711,
146789,
146790,
157425,
177268,
202455,
},
["Acelerar"] = {
52635,
58820,
209006,
209617,
209618,
220186,
226067,
},
["Alterar tiempo"] = {
52636,
61084,
102602,
},
["See Acherus Invisibility"] = {
52637,
},
["Cowardly Peasant Trigger"] = {
52638,
},
["Forzar forja"] = {
52640,
},
["Manteo cargado de manantial"] = {
52641,
},
["Armas romas"] = {
52642,
52643,
59143,
59144,
},
["Alijos embrujados: maestro de maleficios"] = {
52644,
},
["Frigid Breach Area Aura"] = {
52646,
},
["Maleficio de agonía"] = {
52647,
},
["Maleficio de lenguas"] = {
52652,
},
["Quitamaleficios de Tiki"] = {
52655,
},
["Cosmetic - Stun Permanent (Freeze Anim)"] = {
52656,
},
["Vórtice temporal"] = {
52657,
58816,
102600,
245089,
374811,
374822,
374836,
374837,
424144,
},
["Sobrecarga estática"] = {
52658,
52659,
53337,
76650,
92067,
92068,
135596,
136036,
191602,
},
["Ola Arcana"] = {
52660,
58817,
102601,
},
["Spark of Ionar Visual"] = {
52662,
},
["Random Lightning Visual"] = {
52663,
56327,
56914,
64785,
},
["Random Lightning Visual Effect"] = {
52664,
56328,
56915,
64784,
449847,
},
["Expulsar enfermedad"] = {
52666,
58824,
},
["Spark of Ionar Visual Trigger"] = {
52667,
59833,
},
["Espada de Yara"] = {
52668,
},
["Ceremonia de derviche Tiki"] = {
52669,
},
["Enchanted Tiki Dervish: Enchanted Tiki Dervish Glow Visual"] = {
52670,
},
["Quemar arqueado"] = {
52671,
59834,
},
["Tiki de Drek'Maz"] = {
52673,
},
["Conjuro mágico de Tiri"] = {
52674,
},
["Drakuramas Teleport Script 03"] = {
52676,
},
["Drakuramas Teleport 03"] = {
52677,
},
["Teleporter Scepter Aura"] = {
52678,
},
["Red Radiation"] = {
52679,
54189,
76013,
},
["Voltarus Blight Beam RH"] = {
52681,
},
["Honor Challenge: Summon Challenge Flag Object"] = {
52682,
},
["Necrófago Escarlata"] = {
52683,
},
["Grifo de la Plaga"] = {
52685,
},
["Voltarus Blight Beam LH"] = {
52686,
},
["Bombard the Ballistae: Knockback"] = {
52687,
},
["Voltarus Blight Beam 02"] = {
52688,
},
["Salto de necrófago"] = {
52689,
52690,
},
["Asesinato de jinente"] = {
52692,
},
["Muñeco de vudú"] = {
52695,
122151,
285402,
289948,
},
["Cadenas constrictoras"] = {
52696,
58823,
79589,
139647,
},
["Brebaje especial de Noth"] = {
52697,
},
["Runa de Tordon"] = {
52698,
},
["Fundir runa"] = {
52699,
},
["Relámpago cargado"] = {
52700,
52701,
52710,
64889,
64975,
137542,
140268,
162257,
162261,
162263,
198733,
198734,
202886,
202887,
1287980,
},
["Tótem avizor cargado"] = {
52703,
},
["Choque avizor"] = {
52705,
},
["Crear caldera de peste"] = {
52706,
},
["See Noth Invisibility"] = {
52707,
},
["Robar carne"] = {
52708,
52709,
52711,
52712,
},
["Tejido de runas"] = {
52713,
},
["Runa revitalizante"] = {
52714,
},
["Aterrorizado"] = {
52716,
133494,
134544,
134863,
135079,
160469,
187463,
240028,
240278,
274190,
290022,
294404,
410289,
432663,
466943,
466945,
1256201,
},
["Cue Drostan Response Set 2"] = {
52725,
},
["Cue Drostan Response Set 3"] = {
52726,
},
["Cue Drostan Response Set 4"] = {
52727,
},
["Cue Drostan Response Set 5"] = {
52728,
},
["Cue Drostan Response Set 6"] = {
52729,
},
["Cue Drostan Response Set 7"] = {
52730,
},
["Cue Drostan Response Set 8"] = {
52731,
},
["Cowardly Citizen Trigger"] = {
52732,
},
["Brazales de almas encadenadas"] = {
52733,
},
["Balanza de Dajik"] = {
52734,
52735,
},
["Vitela de encantamiento"] = {
52739,
},
["Lanzar arma"] = {
52740,
59138,
59259,
135676,
135691,
135878,
138775,
138785,
138793,
138993,
138996,
138999,
139000,
158659,
158660,
158662,
166081,
},
["Tintura de Ensalmador Oscuro"] = {
52741,
},
["Guantazo en la cabeza"] = {
52743,
},
["Invocar a Chispa"] = {
52746,
},
["Apetito voraz"] = {
52748,
52749,
326054,
},
["Bala impactante"] = {
52754,
59148,
346832,
},
["Multidisparo de impacto"] = {
52755,
59147,
},
["Invocar silla para pescar de Drostan"] = {
52757,
},
["Flecha penetrante"] = {
52758,
113479,
113559,
113564,
},
["Red con púas"] = {
52761,
146774,
259220,
303396,
414463,
414464,
414465,
415037,
1250189,
1250191,
},
["Arco soldado"] = {
52762,
52763,
59085,
59086,
59097,
217725,
413818,
},
["Flecha serrada"] = {
52764,
},
["Alcalde Quimby"] = {
52768,
},
["Dispersar"] = {
52770,
83078,
83087,
88097,
88098,
88100,
88101,
106824,
106837,
106838,
123610,
129042,
129043,
233261,
237127,
237129,
237131,
270322,
326890,
},
["Maldición de esfuerzo"] = {
52772,
},
["Renovar acero"] = {
52774,
59160,
},
["Invocar a escolta"] = {
52775,
},
["Desaparición de Chispa"] = {
52776,
},
["Golpe persuasivo"] = {
52781,
},
["Teletransporte a El Bastión de Ébano"] = {
52782,
},
["Teletransporte a Tierras de la Peste del Este"] = {
52784,
},
["Interrogation Quest Credit"] = {
52794,
},
["Invocar vaina de semilla"] = {
52796,
},
["Interrogatorio"] = {
52805,
52806,
224026,
345598,
345989,
346028,
347949,
348350,
353414,
1282106,
},
["Furia de arrabio"] = {
52812,
60430,
77777,
96917,
103905,
141532,
141534,
388721,
388724,
457803,
458910,
},
["Vientos árticos"] = {
52814,
162319,
162320,
},
["Llave del señor de la guerra Zol'Maz"] = {
52815,
},
["Rampage: Akali Chain Anchor On Disturb"] = {
52816,
},
["Glifo"] = {
52817,
},
["Derrame de añublo"] = {
52822,
},
["Crecimiento de flor de Dalaran"] = {
52828,
},
["Crecimiento de flor de Dalaran: invocar flores"] = {
52832,
},
["Rampage: Akali's Chains - Left Front Paw"] = {
52833,
},
["Rampage: Akali's Chains - Right Front Paw"] = {
52834,
},
["Rampage: Akali's Chains - Right Rear Paw"] = {
52837,
},
["Rampage: Akali's Chains - Left Rear Paw"] = {
52838,
},
["Summon Escort Aura"] = {
52839,
},
["Rampage: Akali's Aura Counter"] = {
52841,
},
["Tinta de resplandor lunar"] = {
52843,
},
["Rampage: Rear Paw Invisible Stun Channel"] = {
52844,
},
["Transformación de montura de la Fiesta de la Cerveza (Cambio de facción)"] = {
52845,
},
["Puerto a Coren"] = {
52850,
},
["Escort Dummy 00"] = {
52851,
},
["Victoria"] = {
52852,
96908,
97121,
106564,
109234,
109382,
144477,
148512,
170975,
178821,
216434,
246910,
247202,
298477,
298566,
298596,
298597,
298656,
298658,
298660,
298662,
298664,
298666,
300497,
300861,
300928,
302285,
304097,
311273,
333428,
333429,
333430,
333433,
404560,
419571,
419582,
419589,
420417,
420431,
420443,
420470,
420471,
420473,
422702,
422703,
422704,
423796,
429790,
429792,
429793,
429794,
429804,
429805,
429806,
429807,
429808,
429809,
429845,
429846,
429847,
429980,
430413,
430414,
431672,
431711,
1221275,
1238518,
1245928,
1266474,
1266475,
1283254,
},
["Wolvar Bowing"] = {
52853,
52854,
},
["Cosmetic - Low Poly Fire (with Sound)"] = {
52855,
71597,
},
["Sumisión"] = {
52859,
},
["Desenfreno: efecto de drenar poder"] = {
52860,
},
["Devorar viento"] = {
52862,
},
["Teletransporte de traición drakuru"] = {
52863,
},
["Devorar agua"] = {
52864,
},
["Pulso de combate"] = {
52865,
},
["Viento esquilador"] = {
52870,
317258,
},
["Forceitem Xink's Shredder"] = {
52872,
},
["Herida abierta"] = {
52873,
1266488,
},
["Oracle Flip"] = {
52876,
52877,
},
["Contraataque"] = {
52881,
52883,
106522,
213386,
213389,
249279,
249821,
253683,
255342,
385256,
401296,
},
["Trampa de púas"] = {
52886,
52887,
189222,
189223,
324305,
324343,
331321,
331341,
331349,
331353,
400340,
},
["Disparo envenenado"] = {
52889,
},
["Golpe penetrante"] = {
52890,
91426,
},
["Canción de viento y agua"] = {
52892,
},
["Mitigar hechizos"] = {
52896,
52898,
59176,
59177,
},
["Transformación de Koltira"] = {
52899,
},
["Descarga de truenos"] = {
52905,
52906,
52907,
59167,
151153,
151154,
151160,
390449,
415901,
416557,
416729,
417210,
444407,
444418,
444420,
},
["Desenterrar chinche contrariada"] = {
52917,
},
["Barrera antimagia"] = {
52918,
205725,
205727,
},
["Nube venenosa"] = {
52919,
361343,
361368,
438825,
438826,
438827,
438832,
},
["Aplastar bichos venenosos"] = {
52920,
},
["La penitencia del inquisidor"] = {
52922,
52923,
},
["Punición de Valroth"] = {
52926,
},
["Desenterrar cobertura de chinche contrariada"] = {
52928,
},
["Invocar restos de Valroth"] = {
52929,
},
["Rampage: Quest Complete Force Cast"] = {
52932,
},
["Jaleo: Invocar al maestro de los dioses de Zul'Aman"] = {
52933,
},
["Desenfreno: Invocar a Akil'zon"] = {
52934,
},
["Desenfreno: Invocar a Halazzi"] = {
52935,
},
["Desenfreno: Invocar a Jan'alai"] = {
52936,
},
["Desenfreno: Invocar a Nalorakk"] = {
52937,
},
["Baba acre"] = {
52938,
},
["Vómito de baba acre"] = {
52939,
},
["¡A dormir!"] = {
52940,
},
["Canto de limpieza"] = {
52941,
},
["Ola de choque latente"] = {
52942,
52961,
59836,
59837,
},
["Remolino de relámpagos"] = {
52943,
54429,
61915,
61916,
63482,
63483,
126522,
309666,
461081,
461085,
},
["See Chapel Invisibility"] = {
52950,
},
["Chapel Invisibility"] = {
52951,
},
["Cosmetic - Fire Force Shield Dark State"] = {
52952,
},
["Convocación de profeta de Akali"] = {
52956,
},
["Nova de relámpagos"] = {
52960,
56495,
56502,
57322,
59835,
64216,
65279,
77601,
84544,
136489,
136490,
140574,
140628,
160860,
160863,
220106,
235766,
235874,
270957,
278458,
358131,
},
["Recoger agua Toquesol"] = {
52963,
},
["Frenesí chisposo"] = {
52964,
52965,
52966,
56322,
56323,
56324,
},
["Crear corazón de sangre Toquesol"] = {
52967,
},
["Ira corazón de sangre"] = {
52968,
},
["Diseminación"] = {
52972,
},
["Rugido feroz"] = {
52974,
259913,
285994,
285996,
285998,
290574,
290575,
456146,
},
["Absorción frígida"] = {
52979,
52980,
},
["Ensangrentar la espada de Rejek"] = {
52981,
52992,
},
["Inmunidad de Akali"] = {
52982,
},
["Aturdimiento de Akali"] = {
52989,
},
["Bandera de duelo"] = {
52991,
88371,
192125,
275889,
303758,
1269623,
1277757,
},
["Ritual de aniquilación de Akali"] = {
52993,
},
["Victoria en duelo"] = {
52994,
88372,
},
["¡Duelo!"] = {
52996,
88369,
447171,
},
["Compulsión de Har'koa"] = {
53004,
},
["Glifo de Espinas"] = {
53008,
},
["Convocation at Zol'Heb: Removef Akali's Stun"] = {
53010,
},
["Glifo de robustez salvaje"] = {
53013,
},
["Invocar a Campeón Anub'ar"] = {
53014,
53064,
53090,
53826,
},
["Invocar a nigromante Anub'ar"] = {
53015,
53066,
53092,
53827,
},
["Invocar a maligno de cripta Anub'ar"] = {
53016,
53065,
53091,
53828,
},
["Trabazón con la Tierra"] = {
53019,
56425,
},
["Cuerno de fecundidad"] = {
53020,
},
["Desafío de Har'koa"] = {
53029,
},
["Paracaídas de cruzado"] = {
53031,
},
["Aluvión de garras"] = {
53032,
53033,
76490,
76491,
80365,
80367,
92796,
97776,
97777,
147557,
147558,
147559,
147560,
219858,
219859,
317846,
317847,
454367,
454370,
1320835,
1320837,
},
["Fijar salud aleatoria"] = {
53034,
147532,
},
["Invocar a Campeón Anub'ar periódico"] = {
53035,
},
["Invocar a nigromante Anub'ar periódico"] = {
53036,
},
["Invocar a maligno de cripta Anub'ar periódico"] = {
53037,
},
["Didgeridoo de contemplación"] = {
53038,
},
["Desplegar paracaídas"] = {
53039,
75741,
},
["La ciencia de la mezcla"] = {
53042,
},
["Bramido tempestuoso"] = {
53047,
},
["Aluvión cargado"] = {
53049,
53051,
54025,
61581,
61583,
61584,
},
["Kungaloosh"] = {
53056,
53285,
},
["Esencia cristalina"] = {
53058,
},
["Lanza con punta envenenada"] = {
53059,
54630,
59178,
390245,
413814,
458425,
1283001,
},
["Refugio"] = {
53061,
188058,
197134,
263275,
263276,
263278,
291226,
310841,
},
["Dejar árbol"] = {
53063,
},
["Crear poder verdadero de la tempestad"] = {
53067,
},
["Enfoque rúnico"] = {
53069,
59153,
61579,
61596,
139497,
},
["Orden de huargen"] = {
53070,
},
["Sangre de huargen"] = {
53073,
53087,
53088,
53089,
},
["Bomba de pinchos"] = {
53074,
53075,
132712,
132715,
285275,
285276,
285285,
},
["Trampa volátil"] = {
53076,
53079,
334558,
334559,
334561,
334563,
},
["Trampa enredadora"] = {
53077,
53078,
383974,
383979,
383986,
384148,
385356,
385359,
391226,
396124,
},
["Disfraz de la Cruzada Escarlata"] = {
53081,
53083,
},
["Mini Tyrael"] = {
53082,
},
["Rechazar Trampa volátil"] = {
53084,
},
["Crear empuñadura de Tyrael"] = {
53085,
},
["Disparo de veraplata"] = {
53093,
53193,
},
["Mordedura de huargen infectada"] = {
53094,
53174,
},
["Llamada de huargen"] = {
53095,
},
["Sentencia de Quetz'lun"] = {
53096,
},
["Portal: Acherus"] = {
53097,
},
["Efecto de portal: Acherus"] = {
53098,
53099,
},
["Escort Dummy 01"] = {
53100,
},
["Embelesar trol Sangreañublo"] = {
53103,
},
["Foco de la Plaga"] = {
53104,
},
["Acherus Portal Dummy"] = {
53105,
},
["Champion Reaction Trigger"] = {
53106,
},
["Capítulo 3"] = {
53107,
},
["Dusk Dummy"] = {
53108,
},
["Dusk Enter Dummy"] = {
53109,
},
["Vuelo de vencedor Razaescarcha"] = {
53112,
},
["Descarga de muerte congelada"] = {
53114,
53115,
55414,
},
["Agarrón volador"] = {
53116,
},
["Asalto con balista"] = {
53117,
53118,
},
["Cosmetic Flame Dart"] = {
53119,
},
["Teletransporte: Dalaran - Rasganorte"] = {
53140,
},
["Efecto de portal: Dalaran"] = {
53141,
},
["Portal: Dalaran - Rasganorte"] = {
53142,
121847,
},
["Cosmetic - Arcane Force Shield Dark State (x2.00)"] = {
53143,
},
["Lanzar explosivos de Ventura y Cía."] = {
53145,
},
["Tienes baba de necrófago"] = {
53146,
},
["Tienes tripas de abominación"] = {
53147,
},
["Tienes cristal de añublo"] = {
53149,
},
["Vete a buscar tripas de abominación"] = {
53150,
},
["Vete a buscar baba de necrófago"] = {
53153,
},
["Vete a buscar cristal de añublo"] = {
53158,
},
["Dancing Rune Weapon Visual"] = {
53160,
},
["Invocar cabeza de vigía de tormenta"] = {
53162,
53171,
},
["Desaparición de criado"] = {
53163,
},
["Casco de vigía de tormenta"] = {
53166,
},
["Montar sobre Rejek"] = {
53170,
},
["Invocar a los Razaescarcha"] = {
53173,
},
["Puertas principales de telaraña"] = {
53177,
},
["Puerta lateral de telaraña"] = {
53185,
},
["Agro a Sasha"] = {
53206,
},
["Disparo de quimera"] = {
53209,
53353,
80012,
171454,
171457,
204304,
342049,
344120,
344121,
},
["Apocalipsis"] = {
53210,
53745,
99232,
183329,
183330,
202618,
202690,
214839,
220143,
256479,
275699,
316961,
343755,
343758,
1252004,
},
["Post-apocalipsis"] = {
53211,
53212,
},
["Vertex Color Pink"] = {
53213,
},
["Asesinato"] = {
53214,
60045,
60046,
60047,
64063,
88812,
179792,
179796,
201345,
223582,
226392,
426895,
436867,
436870,
436923,
436934,
436963,
436971,
440650,
442573,
},
["Atracción congelada"] = {
53218,
53219,
},
["Tormenta violenta"] = {
53229,
53250,
},
["Disparos perforadores"] = {
53234,
},
["Energía inestable"] = {
53235,
62217,
62451,
62454,
62865,
62922,
116994,
116997,
227529,
227532,
242894,
247644,
247645,
247646,
295579,
295587,
295613,
350455,
365229,
365255,
420275,
423572,
435813,
438583,
438751,
464980,
1243905,
1262535,
1262536,
},
["Pulverizador de peste"] = {
53236,
},
["Afinar la puntería"] = {
53238,
63468,
260228,
393952,
},
["Eliminar Ofrenda de Tharon'ja"] = {
53242,
},
["Aparición de energía inestable"] = {
53247,
},
["Vigorización"] = {
53253,
53397,
53398,
71881,
71882,
71883,
71884,
71885,
71886,
71887,
71888,
},
["Comprobar restablecimiento"] = {
53255,
},
["Granada de saronita"] = {
53261,
54466,
},
["Bestias exóticas"] = {
53270,
},
["Llamada de maestro"] = {
53271,
54216,
62305,
272682,
357148,
1241871,
},
["Reclamo explosivo"] = {
53273,
},
["Cristal de puño congelado"] = {
53279,
},
["Activador de explosivo volátil"] = {
53281,
},
["Cristal de la tormenta violenta"] = {
53286,
},
["Cristal de energía inestable"] = {
53287,
},
["Vuelo - Onequah a la Brecha de la Luz"] = {
53288,
53289,
},
["Picaduras ponzoñosas"] = {
53295,
53296,
},
["Vuelo - Páramos de Poniente a la Brecha de la Luz"] = {
53310,
53311,
},
["Aparición de cráneo de mascota"] = {
53315,
},
["Calavera fantasmal"] = {
53316,
},
["Machacar telarañas"] = {
53322,
59347,
},
["Auto-oveja"] = {
53325,
},
["Lanzar carnada de lobo"] = {
53326,
},
["Land Flying Machine Credit"] = {
53328,
56794,
},
["Aporrear no-muerto"] = {
53329,
},
["Animar huesos"] = {
53334,
53336,
78122,
78123,
90768,
90769,
466100,
},
["Stormwind Harbor Flight - Peaceful"] = {
53335,
},
["Shoot Primer"] = {
53340,
},
["Runa de cuchilla de hielo"] = {
53343,
332944,
},
["Runa del cruzado caído"] = {
53344,
},
["Asalto con flechas"] = {
53345,
53348,
53349,
},
["Indicador de muertes de Corazón frenético"] = {
53346,
},
["Frenzyheart Kill Credit"] = {
53347,
},
["Niebla extintiva"] = {
53350,
},
["Disparo mortal"] = {
53351,
79525,
79526,
173642,
184647,
221113,
221114,
317004,
319274,
320976,
435162,
435163,
1232550,
},
["Fuerza del Corazón frenético"] = {
53355,
53357,
},
["Etymidian Exit Dummy"] = {
53364,
},
["Fuerza impía"] = {
53365,
},
["Poder de los Magnos"] = {
53371,
53372,
},
["Cerveza fuerte de Cebatruenos"] = {
53373,
},
["Cólera santificada"] = {
53376,
171648,
317866,
326731,
},
["Tormenta divina"] = {
53385,
58127,
66006,
79970,
107107,
111338,
135404,
150674,
162641,
163888,
165744,
167993,
173087,
174333,
183897,
184043,
184857,
210369,
213843,
221720,
224239,
228256,
242701,
267345,
283588,
315943,
357849,
423593,
444705,
1235205,
1246765,
1250819,
1270856,
1272310,
1272311,
1272317,
1272332,
1272333,
1272334,
},
["GPS (Gran Posicionamiento Sistemático)"] = {
53389,
},
["Mezclar fuerza secreta del Corazón Frenético"] = {
53392,
},
["Forceitem Thunderbrew's Hard Ale"] = {
53396,
},
["Nube ácida"] = {
53400,
59419,
86071,
244742,
321225,
321227,
462283,
},
["Vuelo - Zim'Torga a la Brecha de la Luz"] = {
53402,
53404,
},
["Capítulo 4 (Epílogo)"] = {
53405,
},
["Agarrón de telaraña"] = {
53406,
56640,
57731,
59106,
59420,
59421,
202462,
263996,
374713,
374716,
374733,
384991,
416746,
436353,
},
["Anchor Here New"] = {
53415,
},
["Energizar cristal pulido"] = {
53416,
},
["Teletransporte a las Cámaras de Piedra"] = {
53422,
53423,
},
["Lanzar pelambre de oso"] = {
53425,
},
["Forja de runas"] = {
53428,
53431,
53441,
347158,
439568,
},
["Trampa para osos"] = {
53432,
61385,
191031,
191033,
199333,
199337,
199340,
199341,
199343,
216143,
220075,
282843,
282845,
},
["Teletransporte a Cavernas del Tiempo: Stratholme"] = {
53435,
53436,
},
["Partedorsales"] = {
53437,
199541,
},
["Incitar horror"] = {
53438,
},
["Destripadora de arcanita"] = {
53440,
57361,
},
["WotLK Prologue Frozen Shade Visual"] = {
53444,
},
["WotLK Prologue Frozen Shade, Summon"] = {
53447,
},
["WotLK Prologue Frozen Shade, Face Player"] = {
53449,
},
["WotLK Prologue Frozen Shade Summon Aura"] = {
53459,
},
["WotLK Prologue Frozen Shade Speech"] = {
53460,
},
["Tinta de medianoche"] = {
53462,
},
["Devolver carne"] = {
53463,
},
["Split Teleport (Alliance) (Boat 1)"] = {
53464,
},
["Split Teleport (Alliance) (Boat 2)"] = {
53465,
},
["Remover caldera"] = {
53466,
54510,
},
["Enjambre parasitante"] = {
53467,
53468,
59430,
59431,
66118,
66125,
66240,
276669,
276671,
450632,
450634,
450636,
450637,
},
["Set Oracle Faction Friendly"] = {
53475,
},
["Rugido de sacrificio"] = {
53480,
67481,
278454,
},
["Sangre de los rinocerontes"] = {
53482,
280069,
},
["Set Wolvar Faction Honored"] = {
53487,
},
["Cabezota"] = {
53490,
63896,
200401,
314344,
},
["Forcecast Set Wolvar Honored"] = {
53492,
},
["Llamas disparadas"] = {
53496,
},
["Arrinconado"] = {
53497,
161128,
},
["Aparecer"] = {
53500,
54850,
56508,
65982,
66947,
66949,
75764,
76485,
81948,
82185,
93319,
120458,
120475,
134451,
157782,
157825,
157826,
158789,
183438,
196939,
197207,
214028,
227366,
249364,
253997,
255692,
255888,
257301,
259565,
259812,
264053,
},
["Llamas chisporroteantes"] = {
53504,
219832,
},
["Crematoria VO"] = {
53510,
},
["Frozen Shade, Climax Spawn"] = {
53513,
},
["WotLK - Summon Frozen Shade, Climax"] = {
53518,
},
["Alfazaques carroñeros"] = {
53520,
53521,
431734,
461134,
},
["Invocar huesos gélidos"] = {
53525,
},
["Aparición de Púa de hielo"] = {
53539,
},
["Señal de la Luz"] = {
53563,
53651,
53652,
88852,
177168,
177173,
177174,
214926,
295724,
295725,
465402,
1279302,
},
["Frío hambriento"] = {
53570,
61058,
79092,
},
["Infusión de Luz"] = {
53576,
54149,
251479,
},
["Martillo del honrado"] = {
53595,
54423,
66867,
88263,
150627,
150628,
171922,
177896,
221647,
249690,
249691,
317854,
339091,
},
["Invocar dardo Anub'ar"] = {
53599,
},
["Escudo del honrado"] = {
53600,
132403,
264112,
290491,
415091,
420094,
1230795,
1251859,
1270616,
1270617,
},
["Dardo"] = {
53602,
59349,
120142,
120143,
259758,
},
["Degeneración"] = {
53605,
107558,
},
["La luz del alba"] = {
53606,
53644,
53645,
53658,
},
["Invocar asesino Anub'ar"] = {
53609,
53610,
},
["Anub'ar Assasssin Visual Passive"] = {
53611,
},
["Summon Anub'ar Guardian Trigger"] = {
53613,
},
["Invocar a guardián Anub'ar"] = {
53614,
},
["Invocar a venomante Anub'ar"] = {
53615,
},
["Scourge Aggro Aura"] = {
53623,
53624,
},
["Hero Aggro Aura"] = {
53627,
53628,
},
["Añublo profano"] = {
53640,
53641,
115989,
115994,
460448,
},
["El poder de Mograine"] = {
53642,
58361,
},
["Semilla de fuego"] = {
53649,
357434,
357583,
},
["Aparición de Alexandros Mograine"] = {
53667,
},
["Proc de Colmillos envenenados"] = {
53668,
53703,
},
["Colmillos envenenados"] = {
53669,
53704,
275752,
275753,
276216,
276217,
472525,
472539,
},
["Festín de almas"] = {
53677,
53685,
71203,
181973,
182189,
185274,
188663,
188920,
207693,
207697,
218280,
256577,
259147,
346157,
449706,
450752,
1232310,
1237270,
},
["Resguardo de herborista"] = {
53678,
},
["Carga de Mograine"] = {
53679,
53683,
},
["Reprimenda"] = {
53680,
96231,
134008,
173085,
207025,
250288,
277600,
283616,
420090,
451441,
},
["Batalla de Garok"] = {
53681,
},
["Cinturón de la tundra verdeante"] = {
53686,
},
["Almete de la tundra verdeante"] = {
53687,
},
["Botas de la tundra verdeante"] = {
53688,
},
["Brazales de la tundra verdeante"] = {
53689,
},
["Hombreras de la tundra verdeante"] = {
53690,
},
["Vic Dummy"] = {
53697,
},
["Vientos feroces"] = {
53699,
53700,
210934,
210942,
210975,
210976,
210977,
210978,
251069,
268664,
},
["Renacimiento de la Crematoria"] = {
53702,
},
["Carga de Tirion"] = {
53705,
53706,
},
["On Patrol Heartbeat Script"] = {
53707,
},
["Shadow Summon Visual"] = {
53708,
},
["Clear DAILY Patrol SUBQuests 00"] = {
53712,
},
["Clear DAILY Patrol SUBQuests 01"] = {
53713,
},
["Clear DAILY Patrol SUBQuests 02"] = {
53715,
},
["Clear DAILY Patrol SUBQuests 03"] = {
53716,
},
["Derribo de explosión de cadáver"] = {
53730,
},
["Elixir de cólera"] = {
53746,
53841,
},
["Elixir de versatilidad"] = {
53747,
53847,
},
["Fuerza poderosa"] = {
53748,
74254,
},
["Elixir de gurú"] = {
53749,
53848,
},
["Poción de alquimista demente"] = {
53750,
53895,
},
["Elixir de entereza poderosa"] = {
53751,
53898,
},
["Elixir de consistencia inferior"] = {
53752,
53899,
},
["Sueño de pesadilla"] = {
53753,
},
["Frasco de la vermis de escarcha"] = {
53755,
53901,
},
["Inmunidad a Aturdir"] = {
53757,
},
["Frasco de sangrepiedra"] = {
53758,
53902,
},
["Frasco de ira infinita"] = {
53760,
53903,
},
["Indestructible"] = {
53762,
},
["Abrir portal de las Sombras"] = {
53765,
200603,
},
["Scourge Haunt Visual"] = {
53770,
},
["Transmutar: vida eterna a sombra"] = {
53771,
},
["Scourge Haunt Visual, Face Player and give GUID"] = {
53772,
},
["Transmutar: vida eterna a fuego"] = {
53773,
},
["Transmutar: fuego eterno a agua"] = {
53774,
},
["Transmutar: fuego eterno a vida"] = {
53775,
},
["Transmutar: aire eterno a agua"] = {
53776,
},
["Transmutar: aire eterno a tierra"] = {
53777,
},
["Transmutar: sombra eterna a tierra"] = {
53779,
},
["Transmutar: sombra eterna a vida"] = {
53780,
},
["Transmutar: tierra eterna a aire"] = {
53781,
},
["Transmutar: tierra eterna a sombra"] = {
53782,
},
["Transmutar: agua eterna a aire"] = {
53783,
},
["Transmutar: agua eterna a fuego"] = {
53784,
},
["Force player to Summon Scourge Haunt"] = {
53786,
},
["Empacho de pociones"] = {
53787,
96329,
},
["Drake Flag Visual"] = {
53797,
},
["Aceite de pigmeo"] = {
53805,
53806,
53808,
53812,
},
["Injured Oracle Quest Ready"] = {
53807,
},
["Empujar gargantilla embrujada"] = {
53810,
},
["Forcecast Summon Shaman"] = {
53815,
},
["Enseñar: Portón de la muerte"] = {
53821,
58351,
317557,
},
["Ir a Capilla de la Esperanza de la Luz"] = {
53823,
},
["Trigger Response"] = {
53829,
},
["Rubí escarlata llamativo"] = {
53830,
},
["Sangrita llamativa"] = {
53831,
},
["Sangrita delicada"] = {
53832,
},
["Poción de sanación rúnica"] = {
53836,
},
["Poción de maná rúnica"] = {
53837,
},
["Poción de sanación resurgente"] = {
53838,
},
["Poción de maná helada"] = {
53839,
},
["Elixir de agilidad poderosa"] = {
53840,
},
["Cristal de sol sutil"] = {
53843,
},
["Sangrita ostentosa"] = {
53844,
},
["Cristal de sol liso"] = {
53845,
},
["Sangrita luminosa"] = {
53852,
},
["Calcedonia rígida"] = {
53854,
},
["Cristal de sol rápido"] = {
53856,
},
["Cristal de sol místico"] = {
53857,
},
["Cristal de sombras soberano"] = {
53859,
},
["Cristal de sombras cambiante"] = {
53860,
},
["Cristal de sombras destellante"] = {
53861,
},
["Cristal de sombras misterioso"] = {
53865,
},
["Cristal de sombras del defensor"] = {
53869,
},
["Jade oscuro dentado"] = {
53870,
},
["Cristal de sombras de guardián"] = {
53871,
},
["Citrino enorme con inscripciones"] = {
53872,
},
["Cristal de sombras con grabados"] = {
53873,
},
["Citrino enorme de Campeón"] = {
53874,
},
["Citrino enorme rutilante"] = {
53875,
},
["Citrino enorme fiero"] = {
53876,
},
["Citrino enorme mortal"] = {
53877,
},
["Citrino enorme luciente"] = {
53879,
},
["Citrino enorme diestro"] = {
53880,
},
["Citrino enorme pujante"] = {
53882,
},
["Cristal de sombras velado"] = {
53883,
},
["Citrino enorme empecinado"] = {
53884,
},
["Citrino enorme temerario"] = {
53885,
},
["Citrino enorme incondicional"] = {
53891,
},
["Cristal de sombras de precisión"] = {
53892,
},
["Citrino enorme resuelto"] = {
53893,
},
["Cristal de sombras intemporal"] = {
53894,
},
["Poción de pesadillas"] = {
53900,
},
["Poción de rejuvenecimiento potente"] = {
53904,
},
["Poción indestructible"] = {
53905,
},
["Jade oscuro liviano"] = {
53917,
},
["Jade oscuro regio"] = {
53918,
},
["Jade oscuro resistente"] = {
53919,
},
["Jade oscuro fuerte"] = {
53920,
},
["Cristal de sombras purificado"] = {
53921,
},
["Jade oscuro brumoso"] = {
53922,
},
["Jade oscuro de relámpagos"] = {
53923,
},
["Jade oscuro turbio"] = {
53924,
},
["Jade oscuro energizado"] = {
53925,
},
["Jade oscuro radiante"] = {
53932,
},
["Jade oscuro destrozado"] = {
53933,
},
["Calcedonia sólida"] = {
53934,
},
["Poción de Protección contra lo Arcano poderosa"] = {
53936,
},
["Poción de Protección contra la Escarcha poderosa"] = {
53937,
},
["Poción de Protección contra las Sombras poderosa"] = {
53938,
},
["Poción de Protección contra el Fuego poderosa"] = {
53939,
},
["Calcedonia chispeante"] = {
53941,
},
["Poción de Protección contra la Naturaleza poderosa"] = {
53942,
},
["Calcedonia tormentosa"] = {
53943,
},
["Rubí escarlata delicado"] = {
53945,
},
["Rubí escarlata luminoso"] = {
53946,
},
["Brillo del otoño sutil"] = {
53948,
},
["Rubí escarlata ostentoso"] = {
53949,
},
["Rubí escarlata preciso"] = {
53951,
},
["Zafiro celestial sólido"] = {
53952,
},
["Zafiro celestial chispeante"] = {
53954,
},
["Zafiro celestial tormentoso"] = {
53955,
},
["Brillo del otoño pulido"] = {
53957,
},
["Zafiro celestial rígido"] = {
53958,
},
["Brillo del otoño místico"] = {
53960,
},
["Brillo del otoño rápido"] = {
53961,
},
["Ópalo crepuscular soberano"] = {
53962,
},
["Ópalo crepuscular cambiante"] = {
53963,
},
["Ópalo crepuscular intemporal"] = {
53965,
},
["Ópalo crepuscular purificado"] = {
53966,
},
["Ópalo crepuscular misterioso"] = {
53968,
},
["Ópalo crepuscular del defensor"] = {
53972,
},
["Ópalo crepuscular de guardián"] = {
53974,
},
["Topacio monarca con inscripciones"] = {
53975,
},
["Ópalo crepuscular con grabados"] = {
53976,
},
["Topacio monarca de Campeón"] = {
53977,
},
["Topacio monarca rutilante"] = {
53978,
},
["Topacio monarca mortal"] = {
53979,
53988,
},
["Ópalo crepuscular destellante"] = {
53980,
},
["Topacio monarca luciente"] = {
53981,
},
["Topacio monarca pujante"] = {
53984,
},
["Ópalo crepuscular velado"] = {
53985,
},
["Topacio monarca empecinado"] = {
53986,
},
["Topacio monarca temerario"] = {
53987,
},
["Topacio monarca diestro"] = {
53991,
},
["Topacio monarca incondicional"] = {
53993,
},
["Ópalo crepuscular de precisión"] = {
53994,
},
["Esmeralda del bosque dentada"] = {
53996,
},
["Esmeralda del bosque liviana"] = {
53997,
},
["Esmeralda del bosque regia"] = {
53998,
},
["Esmeralda del bosque resistente"] = {
54000,
},
["Esmeralda del bosque fuerte"] = {
54001,
},
["Esmeralda del bosque brumosa"] = {
54003,
},
["Esmeralda del bosque turbia"] = {
54005,
},
["Esmeralda del bosque de relámpagos"] = {
54009,
},
["Esmeralda del bosque energizada"] = {
54011,
},
["Esmeralda del bosque radiante"] = {
54012,
},
["Esmeralda del bosque destrozada"] = {
54014,
},
["Set Oracle Faction Honored"] = {
54015,
},
["Forcecast Set Oracle Honored"] = {
54016,
},
["Sangrita precisa"] = {
54017,
},
["Topacio monarca fiero"] = {
54019,
},
["Transmutar: poderío eterno"] = {
54020,
},
["Topacio monarca resuelto"] = {
54023,
},
["Ebon Hold Spirit Healer Res"] = {
54027,
},
["¡Intruso!"] = {
54028,
54029,
63986,
63987,
63990,
63991,
225512,
225574,
336498,
},
["Unsummon Scourge Haunt"] = {
54035,
},
["Lanzar recuerdo embrujado"] = {
54039,
},
["[PH] Dalaran Lamp Lighter"] = {
54040,
},
["Eliminar recuerdo embrujado"] = {
54041,
},
["Encender lámpara"] = {
54047,
60535,
223388,
},
["Mordedura de las Sombras"] = {
54049,
138750,
169883,
},
["Locate Mistwhisper Quest Complete"] = {
54056,
},
["Locate Mosswalker Quest Complete"] = {
54057,
},
["¡Eres un...! (efectos4)"] = {
54059,
},
["Test - Get Attack Power"] = {
54060,
},
["Símbolo de caza de monstruos"] = {
54063,
},
["Forcecast Remove Retainer Items"] = {
54068,
},
["Devolver símbolo de caza de monstruos"] = {
54070,
},
["Daga de caza de monstruos"] = {
54071,
},
["Bola de boxeo pasiva"] = {
54072,
54075,
54077,
54078,
54079,
54080,
},
["Validar taxi a Reposo Estelar"] = {
54076,
},
["Agua bendita de caza de monstruos"] = {
54086,
},
["Lanzar cristal de añublo"] = {
54087,
},
["Soltar disfraz"] = {
54089,
},
["Juego de caza de monstruos"] = {
54092,
},
["Hacerse amigo de vástago azur"] = {
54101,
},
["Invocar esfera etérea"] = {
54102,
54137,
54138,
61337,
61338,
61339,
},
["Niebla de añublo"] = {
54104,
54105,
},
["Llamar vástago azur"] = {
54106,
},
["Dalaran Alliance Guard Teleport Call"] = {
54108,
},
["Summon Target Visual"] = {
54111,
},
["Get the Key: Vaelen's Chains - Left Hand"] = {
54112,
},
["Corazón del fénix"] = {
54114,
55709,
},
["Explosión de cristal de añublo"] = {
54115,
},
["Maná bajo"] = {
54116,
227089,
227091,
},
["Dalaran Alliance Guard Teleport Trap"] = {
54126,
},
["Dalaran Horde Guard Teleport Call"] = {
54128,
},
["Dalaran Horde Guard Teleport Trap"] = {
54129,
},
["Image of Arthas Visual Effect"] = {
54134,
},
["Golpe poderoso"] = {
54135,
130466,
229608,
251897,
270478,
330417,
346346,
},
["Infusión de Sangreañublo"] = {
54136,
},
["Power Ball Visual"] = {
54139,
54141,
},
["Transformación de Svala"] = {
54140,
54205,
},
["Svala en transformación de Arthas"] = {
54142,
},
["Tamaño de explorador de la Brigada de los Páramos de Poniente"] = {
54144,
},
["¡Eres un...! (efectos5)"] = {
54145,
},
["¡Eres un...! (efectos6)"] = {
54147,
},
["Pegar puñetazo al chico"] = {
54156,
54157,
},
["¡Eres un...! (efectos7)"] = {
54162,
},
["Invocar jugadores"] = {
54164,
},
["Santuario del hacedor"] = {
54166,
},
["Comprobación de Arrastrar vagoneta"] = {
54173,
},
["Incitar"] = {
54174,
54175,
186885,
250829,
},
["Fervor de Zepik"] = {
54176,
54177,
},
["Robustez de Goregek"] = {
54178,
54179,
},
["An End to the Suffering: Quest Completion Script"] = {
54182,
},
["An End to the Suffering: Quest Complete"] = {
54183,
},
["Tajo con garra"] = {
54185,
131133,
431640,
},
["Robot cohete de cuerda"] = {
54187,
},
["Lifeblood Dummy"] = {
54190,
},
["Succionar sangrevida"] = {
54191,
},
["Furia de la tierra"] = {
54193,
211541,
},
["Cólera de la tierra"] = {
54195,
},
["Vuelo en clima frío"] = {
54197,
54198,
227026,
},
["Vulnerabilidad de pesadilla"] = {
54199,
},
["Salva de tromba Arcana"] = {
54202,
59483,
452438,
},
["Power Ball Damage Trigger"] = {
54207,
59476,
},
["Lanzar cristal de portal"] = {
54209,
},
["Frasco de mojo puro"] = {
54212,
54213,
},
["Enfrentamiento con el Rey Exánime"] = {
54215,
},
["Elixir de fuerza poderosa"] = {
54218,
},
["Elixir de protección"] = {
54220,
},
["Poción de velocidad"] = {
54221,
},
["Poción de magia salvaje"] = {
54222,
},
["Descubrimiento de alquimia"] = {
54225,
},
["Explosión de agua"] = {
54237,
59520,
77571,
84376,
90524,
100598,
148111,
172186,
195378,
226848,
241509,
267969,
268989,
270811,
271568,
299747,
307732,
385293,
388944,
389401,
400078,
400990,
414038,
443596,
449709,
450908,
464509,
},
["Duel Aura Check 01"] = {
54238,
},
["Zarpas de hielo"] = {
54240,
60915,
},
["Basta"] = {
54245,
},
["Muerte de Drakuru"] = {
54248,
},
["Quemadura de lava"] = {
54249,
54251,
59470,
59594,
175294,
},
["Misil calavera drakuru"] = {
54250,
},
["Aparición de calavera de Drakuru"] = {
54253,
},
["Glóbulo de agua"] = {
54258,
54260,
54264,
54265,
54266,
54267,
54268,
},
["Salpique"] = {
54259,
},
["Aparición de escrito Argenta"] = {
54270,
},
["Reducción del tiempo de reutilización de Atracción letal"] = {
54271,
},
["Aumentar daño con hechizos de no-muertos 100"] = {
54288,
},
["Asesino de no-muertos 170"] = {
54289,
},
["Disparo de telaraña"] = {
54290,
59362,
86834,
99847,
248552,
},
["WotLK Prologue Dual-plagued Brain Summon Aura"] = {
54295,
},
["Summon Argent Knight (Alliance)"] = {
54296,
},
["WotLK Prologue Dual-plagued Brain, Summon"] = {
54298,
},
["WotLK Prologue Dual-plagued Brain Speech"] = {
54299,
},
["Invocar a matriarca Osoguerra"] = {
54301,
56345,
},
["Argent Knight Despawn Control Aura"] = {
54302,
},
["Force Player Stance"] = {
54304,
},
["Hojas humeantes"] = {
54305,
},
["Burbuja protectora"] = {
54306,
257496,
},
["Summon Argent Knight (Horde)"] = {
54307,
},
["Invocar a caballero Argenta"] = {
54308,
},
["Marca de oscuridad"] = {
54309,
54310,
59352,
59353,
},
["Enjambre de escarabajos de la cripta"] = {
54313,
54317,
},
["Cosmetic Chains"] = {
54319,
54321,
54324,
54327,
54328,
54549,
65612,
68341,
71211,
73964,
75843,
75844,
76489,
77531,
88964,
103875,
103876,
103877,
111350,
141553,
141693,
141694,
141712,
147363,
214055,
214056,
303684,
372544,
372546,
},
["Unarmed Attack Visual"] = {
54325,
},
["Estandarte de El Alba Argenta"] = {
54329,
54471,
},
["Ride TEST Skater"] = {
54335,
},
["Zuramat Add"] = {
54341,
54351,
},
["Zuramat Add 2"] = {
54342,
54358,
59747,
},
["Empujado al vacío"] = {
54343,
},
["Golpe marchitador"] = {
54345,
},
["Cosmetic 1h Attack"] = {
54350,
},
["Bocarda de marca \"S\""] = {
54353,
},
["Señuelo explosivo"] = {
54359,
56463,
},
["Detonador a distancia"] = {
54360,
157267,
1296191,
},
["Al vacío"] = {
54361,
59743,
108968,
118594,
134977,
155524,
157036,
157037,
201382,
207714,
207716,
208438,
278998,
302884,
309492,
309493,
},
["Invocar a centinela del vacío"] = {
54369,
},
["Sybil Force Reaction"] = {
54376,
},
["Grizzly Hills - Pit Fighting Spectator - Say"] = {
54377,
},
["Ráfaga"] = {
54379,
105219,
122532,
125054,
173081,
179579,
193263,
213979,
221209,
221210,
221211,
240443,
259343,
259344,
263775,
269901,
271147,
272456,
278667,
278668,
334335,
336351,
336352,
355798,
355801,
357440,
357450,
377383,
412430,
441005,
450507,
454388,
1260682,
1260683,
1260684,
1288455,
1288457,
},
["Copia de Disparar"] = {
54380,
},
["Misil de tiro con arco"] = {
54383,
},
["Disparo medio"] = {
54384,
},
["Vigilancia de Darmuk"] = {
54386,
},
["Level 1 Optic Link"] = {
54393,
},
["Level 2 Optic Link"] = {
54394,
},
["Level 3 Optic Link"] = {
54395,
},
["Vínculo óptico"] = {
54396,
84298,
},
["Baile de Tyrael"] = {
54398,
},
["Muro de agua"] = {
54400,
301109,
301802,
396743,
},
["Rechazar mina terrestre"] = {
54402,
69725,
},
["Piedra de la Plaga"] = {
54403,
},
["Flecha de práctica"] = {
54405,
},
["Muñeco de tiro con arco"] = {
54407,
},
["From Their Corpses, Rise!: Summon Corrupted Scarlet Onslaught"] = {
54415,
},
["Rayo de dolor"] = {
54416,
54438,
59523,
59525,
},
["Rayo de sufrimiento"] = {
54417,
54442,
59524,
},
["Argent Tome Bunny Spawn"] = {
54418,
},
["Sabiduría Argenta"] = {
54419,
},
["Entregar grifo"] = {
54420,
},
["Haz Tronaforjado"] = {
54430,
},
["Sparksocket AA: Aggro Check"] = {
54432,
},
["Espacio aéreo hostil"] = {
54433,
},
["Sparksocket AA: Periodic Aura"] = {
54434,
},
["Random Circumference Point Feather Brown"] = {
54455,
},
["Random Circumference Point Feather Red"] = {
54456,
},
["Random Circumference Point Feather Blue"] = {
54457,
},
["Disfraz de Brunnhildar"] = {
54461,
},
["Rayo de artífice"] = {
54464,
},
["Embate a cara saltarina"] = {
54468,
},
["Sangre de Sseratus"] = {
54482,
},
["Vigor de Sseratus"] = {
54483,
},
["Invocar serpiente Drakkari"] = {
54484,
},
["Magnetic Pull Alt"] = {
54485,
},
["Ataque con salto"] = {
54487,
56113,
61227,
64953,
84815,
164889,
172603,
172604,
172616,
},
["Gloria Argenta"] = {
54492,
},
["Invocar spray de peste"] = {
54496,
},
["Armadura inferior"] = {
54497,
},
["Quest Invisibility 1"] = {
54500,
57744,
65050,
84346,
84762,
171514,
},
["See Quest Invisibility 1"] = {
54502,
57745,
65051,
},
["Quest Invisibility 2"] = {
54503,
65052,
},
["See Quest Invisibility 2"] = {
54504,
65053,
},
["Escudo de peste"] = {
54512,
},
["Invocar protodraco de montar"] = {
54513,
},
["Punta de Escarcha"] = {
54514,
54515,
},
["Asiento de Loken"] = {
54519,
},
["Sudario de oscuridad"] = {
54524,
54525,
59745,
59746,
220110,
220111,
220112,
220113,
275007,
330466,
330467,
339128,
},
["Tormento"] = {
54526,
99253,
99254,
99255,
99256,
99258,
136885,
139550,
142934,
142942,
142983,
169900,
183349,
185245,
186454,
187553,
189963,
196778,
202615,
202634,
202635,
206470,
206472,
206483,
206485,
208109,
213527,
213528,
226269,
233103,
233104,
234406,
235020,
236548,
241858,
249155,
249156,
263037,
267427,
267430,
272890,
280943,
297912,
305907,
305912,
305916,
306197,
306208,
311332,
311368,
311369,
311383,
314026,
314075,
321048,
325121,
329305,
334282,
344908,
344911,
349873,
349893,
349974,
349976,
349977,
350071,
350072,
350073,
350217,
351194,
351580,
351581,
351582,
351583,
352158,
352209,
352631,
352655,
353023,
353087,
353800,
354488,
355909,
356571,
356573,
356576,
356599,
356605,
356695,
358435,
358452,
358524,
362401,
362415,
363710,
363724,
365182,
365183,
365184,
365185,
365436,
370071,
450094,
1245521,
1245522,
1245570,
1245574,
1245576,
},
["Saliva corrosiva"] = {
54527,
84297,
174628,
1295097,
},
["Mina terrestre mejorada"] = {
54536,
},
["Aviso de proximidad de mina terrestre"] = {
54538,
},
["Apertura de baúl de El Embate Escarlata"] = {
54544,
},
["Invocar a asaltante Tronaforjado"] = {
54547,
},
["Tiro con arco vrykul"] = {
54548,
},
["Escudo triangular de cobalto"] = {
54550,
},
["Cinturón de saronita templada"] = {
54551,
},
["Botas de saronita templada"] = {
54552,
},
["Coraza de saronita templada"] = {
54553,
},
["Quijotes de saronita templada"] = {
54554,
},
["Yelmo de saronita templada"] = {
54555,
},
["Sobrehombros de saronita templada"] = {
54556,
},
["Defensor de saronita"] = {
54557,
},
["Vrykul Bowshot Periodic Trigger"] = {
54558,
},
["Self-Immolation and Knockdown (Short)"] = {
54561,
},
["Hachazo"] = {
54565,
130521,
279003,
306389,
319906,
328799,
1222853,
1301350,
1301353,
},
["Taxi a Brecha de la Muerte"] = {
54567,
54568,
},
["Comprobar actitud"] = {
54569,
54570,
54571,
},
["Enseñar a invocar a Cotorrilla"] = {
54573,
},
["Taxi a El Bastión de Ébano"] = {
54574,
54575,
},
["Forceitem U.D.E.D."] = {
54576,
},
["Lanzar D.E.D.I"] = {
54577,
},
["Death Coil Cosmetic"] = {
54578,
},
["Coagular"] = {
54580,
},
["Spell Spawner"] = {
54581,
},
["Plasma"] = {
54582,
54583,
},
["Explosivo inestable"] = {
54584,
},
["Runeforging Credit"] = {
54586,
},
["Lurker Spawn Trigger"] = {
54587,
},
["Vientos arremolinados"] = {
54589,
77316,
77321,
77333,
139166,
139167,
139172,
158087,
165513,
201117,
201118,
391380,
},
["Comprobación de forma"] = {
54595,
54596,
54597,
54598,
54599,
54600,
},
["Chained Peasant (LH)"] = {
54602,
},
["Agilidad de serpiente"] = {
54603,
},
["Gadgetzan"] = {
54605,
},
["Presencia persistente de Quetz'lun"] = {
54606,
},
["Chained Peasant (RH)"] = {
54610,
},
["Enseñar a invocar jubling"] = {
54611,
},
["Chained Peasant (Chest)"] = {
54612,
},
["Chained Peasant (Breath)"] = {
54613,
},
["Subastadora a vapor"] = {
54614,
},
["WotLK - Pick up Victim"] = {
54618,
},
["Enseñar a invocar duende dardo"] = {
54619,
},
["Teleport Crystal: Teleport to Dalaran AICast Script"] = {
54620,
},
["Asiento eyectable"] = {
54621,
133037,
169031,
},
["WotLK - Get Picked Up"] = {
54622,
},
["Quest - Mammoth Explosion Summon Object"] = {
54623,
54627,
54628,
},
["WotLK - Pick Me Up!"] = {
54624,
},
["Invocar carne de mamut"] = {
54625,
},
["Enseñar a invocar cachorro de huargo"] = {
54631,
},
["Garras de hielo"] = {
54632,
198364,
198365,
},
["Enseñar a invocar prole de Telabrasada"] = {
54634,
},
["Cambio de fase: asalto de Garm"] = {
54635,
},
["Disparo vrykul aleatorio"] = {
54645,
},
["Quemadura de espíritu"] = {
54647,
54651,
1258502,
1258503,
},
["WotLK - Frost Wyrm - Find Victim"] = {
54656,
},
["Incorpóreo"] = {
54657,
158943,
167012,
179407,
189163,
206566,
398205,
408801,
410500,
410501,
410503,
410705,
410708,
410709,
412127,
464370,
464749,
1219457,
1240080,
1259073,
1260502,
1302132,
},
["WotLK - Frost Wyrm - Drop Victim"] = {
54660,
},
["Machacar víctima"] = {
54662,
},
["Tiro con arco vrykul fallado"] = {
54664,
},
["Carga de zapador"] = {
54666,
73457,
82867,
271437,
338703,
},
["Zapador... CARGA"] = {
54667,
},
["Abrir prisión de alma"] = {
54669,
},
["Aparición de Transportador"] = {
54674,
},
["Enseñar a invocar gallina de pradera"] = {
54677,
},
["Fuerza bruta"] = {
54678,
179141,
1261046,
1261148,
},
["WotLK - Frost Wyrm - Get Dropped"] = {
54679,
},
["Mordedura monstruosa"] = {
54680,
125096,
269349,
},
["Prender fuego"] = {
54683,
109098,
118103,
186655,
188208,
279489,
279491,
279494,
279501,
279925,
386682,
},
["Impacto de cohete"] = {
54685,
263519,
263520,
263521,
},
["WotLK - Frost Wyrm - Frost Blast"] = {
54686,
},
["Pies fríos"] = {
54687,
91978,
385701,
385706,
1268671,
1268673,
},
["Enseñar a invocar wolpertinger"] = {
54688,
},
["Aliento de Tormenta de Escarcha"] = {
54689,
92380,
95725,
},
["Cosmetic - Immolation (Whole Body) 6 Sec"] = {
54690,
},
["WotLK - Frost Wyrm - Frost Blast Timer"] = {
54691,
},
["Vrykul Bowshot Missed Visual"] = {
54692,
},
["Garm Attacker Kill Credit"] = {
54693,
},
["Dummy Effect"] = {
54694,
139965,
},
["Item - Death Knight's Anguish Base"] = {
54695,
},
["Herida rezumante"] = {
54697,
388963,
},
["WotLK - Frost Wyrm - Shoot Wurm"] = {
54698,
},
["Teletransporte a El Corazón de Acherus"] = {
54699,
54700,
54742,
54744,
},
["WotLK - Frost Wyrm - Shoot Wurm Timer"] = {
54702,
},
["Rastrear mecánicos"] = {
54705,
229533,
},
["Sonic Awareness (DND)"] = {
54707,
},
["MOL-E"] = {
54710,
56472,
},
["Robot chatarra"] = {
54711,
},
["Bomba de cobalto"] = {
54712,
},
["WotLK - Frost Wyrm - Shoot Wurm, Find Loc"] = {
54713,
},
["Golpes mortales"] = {
54715,
54716,
59454,
59455,
418058,
418059,
418060,
418061,
},
["Estado de tormenta de nieve"] = {
54717,
},
["WotLK - Frost Wyrm - Shoot Wurm Anim"] = {
54720,
},
["Teletransporte a Sala de Mando"] = {
54724,
54725,
54745,
54746,
},
["Corcel alado de la Espada de Ébano"] = {
54726,
54727,
54729,
},
["WotLK - Frost Wyrm - Shoot Wurm, find Shooters"] = {
54728,
},
["Generador de PEM"] = {
54736,
},
["Trigger Dust Cloud Impact"] = {
54737,
},
["Estrella de Luz"] = {
54738,
54739,
},
["Dust Cloud Impact (Bigger)"] = {
54740,
445825,
},
["Glifo de Recrecimiento"] = {
54743,
},
["Descarga electromagnética"] = {
54751,
},
["WotLK - Frost Wyrm - Shoot Wurm, find Shooters Timer"] = {
54752,
},
["Oso polar blanco"] = {
54753,
},
["Glifo de Cólera"] = {
54756,
},
["Pirocohete"] = {
54757,
},
["Invocar a Colmillo de Hielo"] = {
54768,
150161,
},
["Sierra de huesos"] = {
54770,
54771,
163607,
163608,
233441,
233444,
234550,
248741,
},
["Electromagnetic Pulse (DND)"] = {
54773,
},
["Abandonar vehículo"] = {
54775,
92678,
110911,
112953,
116559,
159424,
161563,
165117,
169643,
182693,
213544,
218832,
219926,
219951,
219952,
250663,
252132,
252301,
253317,
254375,
264313,
266208,
267445,
270238,
270369,
301149,
302598,
305390,
319374,
325934,
332640,
338564,
344248,
394722,
1213659,
1283279,
1304679,
},
["Salpicadura de peste"] = {
54780,
56538,
313176,
},
["Vrykul de escarcha de reacción a la fuerza"] = {
54784,
},
["Icefang Begin Pathing"] = {
54788,
},
["Cinturón de fragmentación"] = {
54793,
},
["Llamas vudú"] = {
54795,
},
["FLAMING Arrow Triggered Effect"] = {
54798,
},
["Frost Giant Kill Credit (Thru Vehicle)"] = {
54799,
},
["Frostworg Kill Credit (Thru Vehicle)"] = {
54804,
},
["Gatillo de poder Arcano"] = {
54806,
},
["Escudo sónico"] = {
54808,
55019,
125001,
},
["Glifo de Destripar"] = {
54818,
},
["Empapado con mojo"] = {
54819,
59461,
},
["Frost Giant Kill Credit 01"] = {
54822,
},
["Frostworg Kill Credit 01"] = {
54823,
},
["Glifo de Fuego lunar"] = {
54829,
},
["Shartuul Kill Credit"] = {
54837,
},
["Espíritu purificado"] = {
54838,
54839,
450805,
450820,
450867,
},
["Condensador de truenos"] = {
54841,
1262635,
},
["Carga de truenos"] = {
54842,
},
["Gafas de rayos X"] = {
54844,
},
["Glifo de Fuego estelar"] = {
54845,
},
["Salva de mojo"] = {
54847,
54849,
59452,
59453,
},
["Invocar aparecer"] = {
54851,
},
["Propulsiones de nitro"] = {
54861,
55004,
55016,
133022,
142568,
},
["Invocar a ensamblaje apestado"] = {
54862,
},
["Marca de la orca"] = {
54872,
},
["Crear llave de la Garganta de Fuego"] = {
54880,
},
["Crear llave del Arcatraz"] = {
54881,
},
["Crear llave Forjatiniebla"] = {
54882,
},
["Crear llave esqueleto"] = {
54883,
},
["Crear llave de Las Salas Arrasadas"] = {
54884,
},
["Crear la llave del maestro"] = {
54885,
},
["Crear llave de Saltatrón 4000"] = {
54886,
},
["Crear el Ojo de Haramad"] = {
54887,
},
["Efecto de aparición de elemental"] = {
54888,
},
["Detonación de explosivo inestable"] = {
54892,
},
["Frost Giant Kill Credit (on Self)"] = {
54893,
},
["Prisón helada"] = {
54894,
55045,
},
["Frostworg Kill Credit (on Self)"] = {
54896,
},
["Flying (DND)"] = {
54898,
112884,
},
["Rechazar 15"] = {
54899,
91593,
},
["Misiles"] = {
54900,
54901,
183426,
324718,
328721,
328722,
328732,
328733,
},
["Traje mecánico ZX-5103"] = {
54903,
},
["Hoja de sierra"] = {
54904,
76764,
164603,
175005,
175006,
286302,
294649,
294663,
307018,
319690,
319822,
324048,
350617,
470149,
},
["Eyectar protodraco"] = {
54906,
},
["Montar sobre Colmillo de Hielo"] = {
54908,
},
["WotLK - Frost Wyrm - Slow following Wyrm"] = {
54914,
},
["WotLK - Frost Wyrm - Slow following Wyrm Timer"] = {
54915,
},
["Yelmo de cobalto claveteado"] = {
54917,
},
["Botas de cobalto claveteadas"] = {
54918,
},
["Salto aéreo"] = {
54932,
139191,
139194,
1223012,
1223013,
1326525,
1326531,
},
["Arpón Hyldnir"] = {
54933,
},
["Sobrehombros de cobalto claveteados"] = {
54941,
},
["Cosmetic Orange Cloud"] = {
54942,
},
["Pechera de cobalto claveteada"] = {
54944,
},
["Guanteletes de cobalto claveteados"] = {
54945,
},
["Cinturón de cobalto claveteado"] = {
54946,
},
["Quijotes de cobalto claveteados"] = {
54947,
},
["Brazales de cobalto claveteados"] = {
54948,
},
["Yelmo de cobalto con cuernos"] = {
54949,
},
["Alas prestas"] = {
54950,
296128,
},
["Ensartar"] = {
54951,
104936,
115330,
115376,
195512,
195513,
242092,
242093,
249919,
272420,
295766,
299889,
314130,
378757,
384473,
417751,
},
["Protodraco inicial"] = {
54952,
},
["Carga empaladora"] = {
54956,
54958,
59827,
},
["Pisotón temible"] = {
54959,
},
["WotLK - Frost Wyrm - Drop Victim, Damage"] = {
54960,
},
["Cohete"] = {
54961,
150097,
166493,
171948,
195410,
195412,
231293,
286297,
302595,
},
["Bomba que hace tic tac"] = {
54962,
61393,
64068,
104781,
175631,
},
["Célula de energía de teletransportador"] = {
54963,
},
["Invocar y montar un can de escarcha"] = {
54964,
},
["Runa de llamas de Bolthorn"] = {
54965,
54966,
59617,
59618,
},
["WotLK City Attacks Ice Block"] = {
54967,
},
["Llama divina"] = {
54968,
},
["Invocar constrictor"] = {
54969,
},
["Descarga de tósigo"] = {
54970,
59839,
124955,
305236,
305238,
},
["Crear tabardo de batalla de Arathor"] = {
54971,
},
["Crear tabardo de batalla de los Rapiñadores"] = {
54973,
},
["Crear tabardo de Caballero de sangre"] = {
54974,
},
["Crear tabardo de El Alba Argenta"] = {
54975,
},
["Crear tabardo de la Mano"] = {
54976,
},
["Crear tabardo trofeo verde Illidari"] = {
54977,
},
["Sobrehombros de cobalto reforzado"] = {
54978,
},
["Yelmo de cobalto reforzado"] = {
54979,
},
["Quijotes de cobalto reforzado"] = {
54980,
},
["Pechera de cobalto reforzado"] = {
54981,
},
["Crear tabardo trofeo morado Illidari"] = {
54982,
},
["Heart Beam Visual"] = {
54988,
},
["Cadenas de la Plaga"] = {
54990,
55009,
},
["Enfréntate a mí"] = {
54991,
350231,
350559,
350560,
458214,
},
["Shartuul Kill Credit Script Effect"] = {
54992,
},
["Can de escarcha periódico"] = {
54993,
},
["Invocar a perseguidor Tronaforjado"] = {
54994,
},
["Delicioso jabalí asado"] = {
54995,
},
["Marea de hielo"] = {
54996,
},
["Atuendo de invierno"] = {
55000,
},
["Base de tejido flexible"] = {
55002,
},
["Atuendo de la Fiesta de la Cerveza"] = {
55005,
},
["Crear tabardo del triunfador"] = {
55006,
},
["Crear tabardo del protector"] = {
55008,
},
["Chollo de Lok'lira"] = {
55012,
72914,
},
["Protector de saronita"] = {
55013,
},
["Baluarte de saronita"] = {
55014,
},
["Guanteletes de saronita templada"] = {
55015,
},
["Brazales de saronita templada"] = {
55017,
},
["Conciencia sónica"] = {
55018,
},
["Enfadar al enemigo"] = {
55025,
},
["Frosthound Boss Emote"] = {
55026,
},
["Cronómetro de Enfadar al enemigo"] = {
55027,
},
["Invocar a protodraco liberado"] = {
55028,
},
["Montar sobre protodraco liberado"] = {
55029,
},
["Hyldsmeet Proto-Drake No Rider"] = {
55032,
},
["Desaparición de protodraco de El Encuentro Hyldnir"] = {
55033,
},
["Extintor"] = {
55035,
55037,
80209,
471345,
},
["Frosthound Boss Emote 2"] = {
55036,
},
["Contactar con Brann"] = {
55038,
61122,
},
["Generador de relámpagos gnómico"] = {
55039,
55069,
56469,
},
["Desaparición de maestro de protodracos de El Encuentro Hyldnir"] = {
55042,
},
["Hyldsmeet Proto-Drake No Rider Master"] = {
55043,
},
["Corazón helado: impacto de fragmento de hielo"] = {
55047,
},
["Liberar prisionera Fonbatalla"] = {
55048,
},
["Crush Victim, NPC (DND)"] = {
55051,
},
["Salto de Varian"] = {
55054,
55365,
55367,
},
["Quijotes de saronita luminosos"] = {
55055,
},
["Guanteletes de saronita luminosos"] = {
55056,
},
["Botas de saronita luminosas"] = {
55057,
},
["Coraza de saronita luminosa"] = {
55058,
},
["Paseo a medida"] = {
55059,
},
["Sentencia de árbitro"] = {
55063,
},
["Revenge for the Vargul: Summon Thane Illskar the Damned"] = {
55064,
},
["Torre derribada"] = {
55065,
},
["Flower Power"] = {
55067,
},
["Birujillo"] = {
55068,
61811,
154662,
},
["Cultor de las Sombras: haz de humo azul"] = {
55070,
},
["Invocar a Brunnhildar liberada"] = {
55073,
},
["Montar sobre protodraco"] = {
55074,
},
["Ping Proto-Drake"] = {
55075,
},
["Mira solar"] = {
55076,
56470,
},
["Peste de sangre"] = {
55078,
55264,
55322,
55973,
57601,
58840,
58844,
59984,
60950,
61111,
61601,
67722,
69911,
71923,
79901,
164327,
222466,
271140,
282129,
290539,
1235372,
},
["Nova de veneno"] = {
55081,
59842,
68989,
184380,
220267,
267273,
343038,
455892,
1254304,
1254305,
},
["Descenso en picado de ave"] = {
55082,
},
["Abrir grillete"] = {
55083,
103878,
103879,
103880,
},
["Barrica de diversión"] = {
55084,
55088,
},
["¡Desencadenado!"] = {
55085,
291584,
},
["Montar sobre máquina de volar de Brann"] = {
55089,
56603,
290838,
},
["Apretón de Slad'ran"] = {
55093,
},
["Fiebre de Escarcha"] = {
55095,
67719,
67767,
69917,
195617,
195621,
},
["Frenesí de mojo"] = {
55096,
55163,
},
["Invocar aparición"] = {
55097,
55205,
102200,
244652,
244654,
244655,
257680,
451314,
451700,
451860,
451861,
451862,
451864,
451865,
},
["Trampa de serpientes"] = {
55099,
55126,
55128,
},
["Rugido entumecedor"] = {
55100,
},
["Cornada decidida"] = {
55102,
59444,
},
["Puñalada decidida"] = {
55104,
},
["Grito entumecedor"] = {
55106,
},
["Destrero luminoso"] = {
55115,
},
["Snake Wrap - Kill Snakes"] = {
55127,
},
["Corriente de datos"] = {
55134,
},
["Mira buscacorazones"] = {
55135,
56478,
},
["Begin Approach A"] = {
55137,
},
["Frost Blast Find Loc (DND)"] = {
55138,
},
["Prelanzamiento de Brunnhildar"] = {
55141,
},
["ProtoDrakeKill Credit"] = {
55143,
},
["Liberated Vrykul Kill Credit"] = {
55144,
},
["Liberated Kill Credit Script"] = {
55145,
},
["Dummy - LAB"] = {
55160,
55168,
},
["Recuperar datos"] = {
55161,
},
["El Ocular: Transformar"] = {
55162,
},
["Grifo espectral presto"] = {
55164,
1289395,
},
["Combinar fragmentos de disco"] = {
55165,
},
["Periodic Proto-Landing A"] = {
55167,
},
["Fuego fatuo presto"] = {
55173,
},
["Cuchilla de cobalto afilada"] = {
55174,
},
["Cercenadora de cobalto indómita"] = {
55177,
},
["Emboscada de saronita"] = {
55179,
},
["Chafarote de saronita"] = {
55181,
},
["Palo para golpear de saronita furioso"] = {
55182,
},
["Filo de saronita corroído"] = {
55183,
},
["Abreheridas de saronita corroída"] = {
55184,
},
["Trituramentes de saronita"] = {
55185,
},
["Peto de conquista"] = {
55186,
},
["Quijotes de conquista"] = {
55187,
},
["Disco cargado"] = {
55197,
},
["Capa de cielos atormentados"] = {
55199,
},
["Hoja rauda de cobalto robusta"] = {
55200,
},
["Ablandador de cobalto"] = {
55201,
},
["Mandoble de cobalto forjado"] = {
55203,
},
["Hacha de guerra de cobalto con muesca"] = {
55204,
},
["Puntilla de saronita mortal"] = {
55206,
},
["Fundir acero de titanes"] = {
55208,
},
["Fundir titanio"] = {
55211,
},
["Histeria"] = {
55213,
55975,
201146,
223894,
250505,
292971,
294670,
312677,
456707,
},
["Avalancha"] = {
55216,
69455,
74196,
74197,
164919,
164921,
164922,
164923,
165424,
183088,
183092,
183094,
183095,
183100,
207142,
207150,
219542,
219553,
219555,
219559,
219683,
219687,
219689,
219691,
237057,
237059,
237063,
237375,
237376,
257575,
257577,
257578,
258084,
258085,
258086,
258087,
285254,
287565,
287580,
287585,
288262,
288263,
288284,
288742,
375812,
375820,
375821,
386295,
419978,
419980,
419983,
419988,
420124,
},
["Presencia profana"] = {
55222,
},
["Escáner del archivista"] = {
55224,
},
["Rescatar a prisionero liberado"] = {
55227,
},
["Periodic Proto-Landing B"] = {
55228,
},
["Begin Approach B"] = {
55229,
},
["Periodic Proto-Landing C"] = {
55230,
},
["Begin Approach C"] = {
55231,
},
["Sangre vampírica"] = {
55233,
},
["Transición de vuelo"] = {
55238,
},
["Cadenas impresionantes"] = {
55240,
},
["Cadenas impresionantes ME"] = {
55241,
},
["Canalizar cadena de protodraco"] = {
55244,
},
["Tajo giratorio"] = {
55249,
55250,
59824,
59825,
115160,
115161,
},
["Towering Horror Knockback, Self Stun"] = {
55251,
},
["Equipo de construcción de robot chatarra"] = {
55252,
55254,
},
["Force Cast Initial Proto-Drake"] = {
55253,
},
["Aumentar efecto de sanación crítica un 3%"] = {
55256,
},
["Despawn Bunny"] = {
55257,
},
["Descenso en picado de arpía"] = {
55263,
},
["Mirada sepulcral"] = {
55269,
},
["Cartucho de asedio"] = {
55274,
59392,
171605,
171606,
171641,
246826,
246837,
},
["2% de maná máximo"] = {
55275,
},
["Avanzar"] = {
55279,
55286,
84880,
271600,
272080,
371200,
},
["Quemar poco"] = {
55280,
},
["Toy Plane Cable"] = {
55281,
},
["+1% de valor de bloqueo con escudo"] = {
55283,
},
["Carnero de asedio"] = {
55284,
},
["Suicio de halcón"] = {
55287,
},
["It's All Fun and Games: The Ocular On Death"] = {
55288,
},
["It's All Fun and Games: The Ocular Kill Credit"] = {
55289,
},
["Lanzar porra de hielo"] = {
55290,
},
["Lanzamiento de porra periódico"] = {
55291,
},
["Bajar de destrero de la Muerte"] = {
55294,
},
["Impacto de porrazo"] = {
55295,
},
["Beber vino"] = {
55296,
205641,
222930,
228114,
235276,
281705,
},
["Ataduras de venganza"] = {
55298,
},
["Guanteletes rectos"] = {
55300,
},
["Manoplas desalentadoras"] = {
55301,
},
["Yelmo de mando"] = {
55302,
139002,
139011,
139937,
139939,
139940,
139941,
},
["Quijotes desalentadores"] = {
55303,
},
["Grebas rectas"] = {
55304,
},
["Brazales de saronita salvaje"] = {
55305,
},
["Espaldares de saronita salvaje"] = {
55306,
},
["Guardarrenes de saronita salvaje"] = {
55307,
},
["Botos de saronita salvaje"] = {
55308,
},
["Guanteletes de saronita salvaje"] = {
55309,
},
["Quijotes de saronita salvaje"] = {
55310,
},
["Camisote de saronita salvaje"] = {
55311,
},
["Escudo craneal de saronita salvaje"] = {
55312,
},
["Hambre voraz"] = {
55316,
229419,
331624,
338050,
338078,
342741,
343276,
361923,
361935,
361943,
361951,
444947,
445017,
445263,
445264,
445265,
445270,
},
["Flagelo brutal"] = {
55319,
55324,
56586,
1275810,
},
["Bajar de rinoceronte"] = {
55325,
},
["+2% de maná"] = {
55337,
},
["Regeneración de salud de asedio de tierra vigorizador"] = {
55341,
},
["+2% de valor de armadura de los objetos"] = {
55344,
},
["-2% de daño con hechizos recibido"] = {
55345,
},
["Lentes de enfoque de jade oscuro"] = {
55346,
56205,
},
["Succionar poder"] = {
55349,
57863,
79319,
186244,
186245,
218910,
299104,
299115,
360928,
376706,
376716,
376727,
389056,
389092,
389486,
389490,
454606,
1236189,
1236193,
1236215,
},
["Poder succionado"] = {
55350,
57864,
71605,
71636,
218561,
218713,
218714,
218715,
368792,
368796,
1249041,
1249044,
},
["Invocar a Lo'Gosh"] = {
55352,
},
["WotLK Prolgoue - Lo'Gosh Ghost Effect"] = {
55353,
},
["-10% de duración de miedo"] = {
55357,
},
["-10% de reducción de aturdimiento"] = {
55358,
},
["Crear baba de necrófago pegajosa"] = {
55363,
},
["Crear cobertura de baba de necrófago"] = {
55364,
},
["-10% de duración de silencio"] = {
55366,
},
["Invocar a Stefan"] = {
55368,
},
["Destructor de acero de titanes"] = {
55369,
},
["Aplastahuesos de acero de titanes"] = {
55370,
},
["Guardián de acero de titanes"] = {
55371,
},
["Yelmo de acero de titanes claveteado"] = {
55372,
},
["Yelmo de acero de titanes templado"] = {
55373,
},
["Yelmo de acero de titanes luminoso"] = {
55374,
},
["Botines de acero de titanes claveteados"] = {
55375,
},
["Botines de acero de titanes templado"] = {
55376,
},
["Botines de acero de titanes luminoso"] = {
55377,
},
["-10% de duración de frenado y enraizado"] = {
55378,
},
["Presteza llama celeste"] = {
55379,
55380,
},
["Invocar a maestro de hachas Natoescarcha"] = {
55383,
56116,
},
["Diamante de llama celeste protegido"] = {
55384,
},
["Summon Persistence Waypoint 00"] = {
55385,
},
["Diamante de llama celeste incansable"] = {
55386,
},
["Diamante de llama celeste de desamparo"] = {
55387,
},
["Diamante de llama celeste impasible"] = {
55388,
},
["Diamante de llama celeste caótico"] = {
55389,
},
["Diamante de llama celeste destructor"] = {
55390,
},
["Summon Persistence Waypoint 01"] = {
55391,
},
["Diamante de llama celeste de ascuas"] = {
55392,
},
["Diamante de llama celeste enigmático"] = {
55393,
},
["Diamante de llama celeste presto"] = {
55394,
},
["Diamante de llama celeste del trueno"] = {
55395,
},
["Diamante de asedio de tierra perspicaz"] = {
55396,
},
["Diamante de asedio de tierra vigorizante"] = {
55397,
},
["Diamante de asedio de tierra eterno"] = {
55398,
},
["Diamante de asedio de tierra potente"] = {
55399,
},
["Diamante de asedio de tierra incansable"] = {
55400,
},
["Diamante de asedio de tierra austero"] = {
55401,
},
["Diamante de asedio de tierra persistente"] = {
55402,
},
["Diamante de asedio de tierra mordaz"] = {
55403,
},
["Diamante de asedio de tierra vigorizador"] = {
55404,
},
["Diamante de asedio de tierra flamante"] = {
55405,
},
["Desaparición de Stefan"] = {
55406,
},
["Diamante de llama celeste revitalizante"] = {
55407,
},
["Navarius CustomSpell01"] = {
55408,
},
["La Cámara de las Sombras:cambio de fase II"] = {
55409,
},
["Clearquests"] = {
55410,
56518,
},
["Clearquest"] = {
55411,
55412,
55413,
107081,
},
["En Voltarus"] = {
55415,
},
["Ligero como una pluma"] = {
55416,
217228,
240980,
241538,
},
["Kill Credit Aura"] = {
55418,
88271,
},
["Descarga de peste vargul"] = {
55419,
},
["Fuegos artificiales de Dalaran"] = {
55420,
},
["Lanzamiento de Gymer"] = {
55421,
},
["Susurro de Cromi"] = {
55423,
60499,
60507,
60508,
},
["Agarrado"] = {
55424,
98169,
205044,
217969,
238603,
1270656,
},
["Machaque de Gymer"] = {
55426,
55427,
},
["Rugido de Gymer"] = {
55429,
},
["Amigo de Gymer"] = {
55430,
},
["Invocar a Gymer"] = {
55431,
},
["Matar flores"] = {
55432,
},
["Invocar flor"] = {
55433,
61818,
130647,
221909,
},
["Zul'Drak Invisibility Master (NPC)"] = {
55434,
},
["Zul'Drak Invisibility Master (PC)"] = {
55435,
},
["Ride Frostbite Primer"] = {
55457,
},
["Montar sobre Mordisquielo"] = {
55460,
},
["Dim Location Ping"] = {
55465,
},
["Dim Location Periodic"] = {
55466,
},
["Savage Hill Gnoll Ping"] = {
55468,
},
["Kill Credit Test"] = {
55469,
370263,
371939,
},
["¡Salto!"] = {
55473,
97442,
97456,
137263,
},
["Cosmetic - Sleep Zzz"] = {
55474,
66111,
84186,
110165,
145953,
171172,
172852,
178450,
246849,
246865,
257448,
266099,
302892,
308936,
327881,
330271,
425026,
425028,
425359,
},
["Cultivar zona de flores"] = {
55475,
130648,
},
["Frostbite Boss Emote"] = {
55476,
},
["Frostbite Boss Emote 2"] = {
55477,
},
["Penetración de hechizos mejorada 9"] = {
55478,
},
["Forzar obediencia"] = {
55479,
},
["Cueva en derrumbe"] = {
55486,
407708,
407734,
407735,
407738,
407739,
407776,
407777,
407897,
407899,
407900,
},
["Flema de Escarcha"] = {
55510,
55511,
57833,
57834,
201493,
},
["Llamada de la tierra"] = {
55512,
60207,
89513,
172911,
175827,
175834,
178202,
},
["Agarrón de Gymer"] = {
55516,
},
["Aplastar necrófago"] = {
55517,
55519,
},
["Cadenas de obediencia"] = {
55520,
},
["Dejar fardo explosivo"] = {
55522,
},
["Hurl Ice Club2"] = {
55524,
},
["Reventar cerrojo de Gymer"] = {
55525,
},
["Montar rinoceronte"] = {
55526,
},
["Efecto de Montar rinoceronte"] = {
55527,
},
["Invocar terráneo"] = {
55528,
465448,
465449,
466594,
466595,
},
["Explosión de cerrojo de Gymer"] = {
55529,
},
["Meca-jarly"] = {
55531,
58961,
59100,
60866,
433865,
433875,
},
["Perfección de gemas"] = {
55534,
55790,
},
["Red de tejido de Escarcha"] = {
55536,
55898,
},
["Vientos sanadores"] = {
55549,
195380,
195381,
239457,
261525,
373660,
382214,
387966,
450559,
450560,
},
["Cuchillo de sierra"] = {
55550,
},
["Embate terrenal"] = {
55563,
},
["Aumentar versatilidad 15"] = {
55564,
},
["Aumentar poder con hechizos 15"] = {
55565,
55595,
},
["Arremetida potente"] = {
55567,
58612,
},
["Summon Gymer (Force)"] = {
55568,
},
["Explosión vargul"] = {
55569,
55571,
},
["Autoseñal de Brann"] = {
55578,
},
["Trigger Brann Signal"] = {
55579,
},
["Vínculo de maná"] = {
55580,
55581,
55582,
},
["WotLK - Frost Wyrm - Shoot Wurm, Rifle"] = {
55586,
},
["Tuskarr Turtle Rider CustomSpell01"] = {
55587,
},
["WotLK - Frost Wyrm - Shoot Wurm, Find Loc, Rifle"] = {
55588,
},
["Brann: Force player to speak 1"] = {
55589,
},
["Brann: Force player to speak 2"] = {
55590,
},
["Limpia"] = {
55592,
330275,
},
["Aura necrótica"] = {
55593,
199642,
201752,
201753,
214968,
228583,
305621,
},
["Aumentar aguante 25"] = {
55596,
},
["Limpiar magia"] = {
55598,
},
["Peste mortífera"] = {
55604,
55645,
72864,
72865,
72867,
72879,
72929,
},
["Goblin Miner Escort Start"] = {
55611,
},
["Goblin Miner Quest Ready"] = {
55612,
},
["Ola de mojo"] = {
55626,
58993,
},
["Charco de mojo"] = {
55627,
58994,
59451,
459168,
},
["Teniente primero"] = {
55629,
},
["Hilo de hechizo resplandeciente"] = {
55630,
56008,
},
["Hilo de hechizo luminoso"] = {
55631,
56009,
},
["Hilo de hechizo azur"] = {
55632,
56010,
},
["Cuerpo de piedra"] = {
55633,
},
["Hilo de hechizo de zafiro"] = {
55634,
56011,
},
["Gymer 50%"] = {
55639,
},
["Regurgitar"] = {
55643,
126126,
134385,
180411,
222389,
222390,
237600,
237601,
264177,
264184,
264185,
264188,
308927,
308928,
308931,
310969,
313093,
333895,
1296050,
1296058,
1296067,
1296069,
1304491,
},
["¡Estampida!"] = {
55644,
174785,
174786,
472741,
1258338,
},
["Gymer 15%"] = {
55649,
},
["Manantial"] = {
55652,
197995,
197997,
198117,
},
["Dust Cloud Impact (Bigger) Loop"] = {
55653,
},
["Hebilla eterna"] = {
55655,
55656,
},
["Navarius Kill Credit"] = {
55660,
},
["Algar Kill Credit"] = {
55661,
},
["Thrym Kill Credit"] = {
55662,
},
["Cosmetic - Drunken Intoxication (Visual Only)"] = {
55664,
104186,
},
["Grito petrificador"] = {
55676,
},
["Remove Collapsing Cave Aura"] = {
55693,
},
["Teletransportador goblin: al K·"] = {
55695,
},
["Cosmetic - Sleep Zzz Breakable"] = {
55701,
78677,
96007,
106562,
120703,
131727,
133131,
140387,
159510,
159689,
185095,
261948,
265075,
273800,
281690,
371465,
381960,
382051,
432356,
1253974,
1301067,
1304131,
},
["Golpe de cobra"] = {
55703,
59020,
61550,
},
["Minar tierra encantada"] = {
55705,
},
["Escudo siniestro"] = {
55706,
},
["Invocar avión a control remoto"] = {
55707,
},
["Storm Cloud Visual"] = {
55708,
},
["Corazón debilitado"] = {
55711,
},
["Summon Scripted Eagle"] = {
55712,
},
["Tierra rasgada"] = {
55715,
55800,
61897,
},
["Victorious Challenger Dummy"] = {
55716,
},
["Apretón de muerte"] = {
55718,
},
["Pet Toy - Pet Grooming Kit - Sparkle Hand (L)"] = {
55731,
},
["Disparo gélido"] = {
55735,
55736,
},
["Pet Toy - Pet Grooming Kit - Sparkle Hand (R)"] = {
55738,
},
["Pet Toy - Pet Grooming Kit - Sparkle Breath"] = {
55739,
},
["Acelerado"] = {
55742,
96980,
97142,
206825,
},
["Entrada de aparecido de fuego"] = {
55745,
},
["Furia Argenta"] = {
55747,
55748,
},
["Arremetida escalofriante"] = {
55755,
55756,
},
["Entrada de aparición de tierra"] = {
55759,
},
["Entrada de aparición de agua"] = {
55760,
},
["Entrada de aparecido de aire"] = {
55761,
},
["Salto de Orinoko"] = {
55762,
55930,
},
["Machaque colmillarr"] = {
55763,
384530,
},
["Cosmetic - Boulder State"] = {
55766,
},
["Earthen - Boulder Rush"] = {
55770,
},
["Earthen - Boulder Rush (Charge)"] = {
55771,
},
["Earthen - Boulder Rush (Knockback)"] = {
55772,
},
["Cambio de fase bajo control de la Horda"] = {
55773,
60028,
},
["La Alianza controla el cambio de fase"] = {
55774,
60027,
},
["Clearquests Aura"] = {
55778,
55781,
56517,
},
["Clearquest Aura"] = {
55779,
55780,
},
["Cambio de fase 1: Las Estepas Inferiores"] = {
55782,
},
["Cambio de fase 2: Las Estepas Inferiores"] = {
55783,
},
["Pillar a Enormos"] = {
55785,
},
["Enseñar"] = {
55787,
},
["Dragón en caída"] = {
55788,
},
["Dragón en caída finge muerte"] = {
55795,
},
["Get the Key: Vaelen's Chains - Right Hand"] = {
55796,
},
["Cataplasma telúrica"] = {
55797,
},
["Sanación acabada"] = {
55804,
},
["Ayuda de los terráneos"] = {
55808,
},
["Trigger Aid of the Earthen"] = {
55809,
},
["Boss Light Fire Portal State"] = {
55810,
},
["Arpón flamígero"] = {
55812,
},
["Mordedura de Eck"] = {
55813,
},
["Flema de Eck"] = {
55814,
},
["Brinco de Eck"] = {
55815,
55837,
},
["Eck rabioso"] = {
55816,
},
["Residuo de Eck"] = {
55817,
},
["Summon Iron Golem (Phase 1)"] = {
55819,
},
["Deshacerse del guardián"] = {
55820,
},
["Pisotón masivo"] = {
55821,
55826,
71114,
122408,
139262,
164587,
175301,
216480,
253731,
277446,
282676,
286397,
288339,
288344,
298399,
306629,
355050,
373920,
373928,
455877,
1218117,
1290578,
},
["Summon Stormforged Warrior (Phase 1)"] = {
55822,
},
["Force Cast Dispose of Guardian"] = {
55823,
},
["Red Wyrmrest Warden Beam"] = {
55824,
},
["Salta tierra"] = {
55832,
},
["Efecto de aparición de terráneo"] = {
55833,
},
["Brazales de cobalto"] = {
55834,
},
["Guanteletes de cobalto"] = {
55835,
},
["Cadena de titanio"] = {
55836,
55839,
},
["Green Wyrmrest Warden Beam"] = {
55838,
},
["Blue Wyrmrest Warden Beam"] = {
55840,
},
["Bronze Wyrmrest Warden Beam"] = {
55841,
},
["Muñeco de entrenamiento"] = {
55842,
55843,
},
["End Fight, Garrosh"] = {
55844,
},
["Chispazo"] = {
55845,
55849,
55852,
56152,
368429,
368430,
},
["Vacío de sombras"] = {
55847,
59014,
80999,
136094,
},
["Vórtice"] = {
55853,
55873,
55883,
56105,
56237,
56256,
56263,
56264,
56265,
56266,
59666,
59668,
61068,
61071,
61072,
61073,
61074,
61075,
67572,
68446,
73040,
78972,
128078,
147304,
147305,
147308,
147321,
147515,
161035,
161038,
162432,
162548,
207868,
207871,
208550,
208551,
214183,
214184,
214185,
214239,
261832,
261833,
355901,
363524,
363610,
398870,
1282863,
1282877,
1282879,
1282894,
1284997,
1285008,
},
["Cambio de fase 1: gigantes de escarcha"] = {
55857,
},
["Cambio de fase 2: gigantes de escarcha"] = {
55858,
},
["Aparición de Jormungar"] = {
55859,
},
["Carga colmipala"] = {
55860,
},
["Rotate 360 (Fast)"] = {
55861,
},
["Filo de truenos"] = {
55864,
55866,
},
["Copia de Cataclismo"] = {
55865,
},
["Barba apestosa"] = {
55867,
},
["WotLK - Frost Wyrm - Frost Blast Frost Ground"] = {
55868,
},
["Orbe de llamas"] = {
55872,
151058,
186841,
186843,
186845,
186848,
187159,
187160,
187162,
187164,
187883,
187884,
187885,
187886,
194461,
226754,
226755,
232632,
232635,
232770,
232771,
232772,
239253,
239254,
239256,
244856,
250723,
250746,
250754,
250760,
429936,
},
["Trigger Captive Mechagnome Signal"] = {
55874,
},
["Señal de mecagnomo cautivo"] = {
55875,
},
["Contaminación por peste"] = {
55876,
},
["Vendor - Throw Sack (Open at Top)"] = {
55877,
},
["Vendor - Throw Sack (Closed)"] = {
55880,
},
["Orbe de tormentas"] = {
55882,
},
["Orbe de relámpagos"] = {
55885,
},
["Orbe de agua"] = {
55888,
228975,
228977,
},
["Orbe de Escarcha"] = {
55889,
},
["Vendor - Throw - Request - Sack (Closed)"] = {
55890,
},
["Efecto de aparición de Esfera de llamas"] = {
55891,
},
["Vendor - Throw - Request - Sack (Open at Top)"] = {
55894,
},
["Invocar Esfera de llamas"] = {
55895,
59511,
59512,
},
["Madeja de tejido de Escarcha"] = {
55899,
},
["Madeja de tejido de Escarcha imbuido"] = {
55900,
},
["Leotardos de tejido del crepúsculo"] = {
55901,
},
["Sobrehombros tejidos con Escarcha"] = {
55902,
},
["Toga tejida con Escarcha"] = {
55903,
},
["Guantes tejidos con Escarcha"] = {
55904,
},
["Botas tejidas con Escarcha"] = {
55906,
},
["Capucha tejida con Escarcha"] = {
55907,
},
["Cinturón tejido con Escarcha"] = {
55908,
},
["Sobrehombros tejidos con Escarcha místicos"] = {
55910,
},
["Toga tejida con Escarcha mística"] = {
55911,
},
["Explosión de aire"] = {
55912,
75079,
},
["Cubremuñecas tejidos con Escarcha místicos"] = {
55913,
},
["Cinturón de tejido del crepúsculo"] = {
55914,
},
["Ola de magma"] = {
55916,
83018,
166988,
200404,
200418,
209947,
217090,
345454,
358747,
373742,
373756,
373762,
373767,
400950,
462987,
462988,
463057,
463145,
},
["Capucha de tejido del crepúsculo"] = {
55919,
},
["Cubremuñecas de tejido del crepúsculo"] = {
55920,
},
["Toga de tejido del crepúsculo"] = {
55921,
},
["Guantes de tejido del crepúsculo"] = {
55922,
},
["Sobrehombros de tejido del crepúsculo"] = {
55923,
},
["Botas de tejido del crepúsculo"] = {
55924,
},
["Leotardos de tejido del crepúsculo negro"] = {
55925,
},
["Esfera de llamas periódico"] = {
55926,
59508,
},
["Haz de abrasión"] = {
55927,
57748,
58938,
59509,
},
["Flame Sphere Visual"] = {
55928,
},
["Crear Esfera de llamas"] = {
55931,
},
["Vendedor - Arrojar saco - Recibido"] = {
55932,
},
["¡Di tu frase!"] = {
55933,
},
["Fuego de Valkyrion"] = {
55934,
},
["¡Grita tu frase!"] = {
55935,
},
["Aroma a pescado"] = {
55937,
457450,
457452,
},
["Pingüinos hambrientos"] = {
55938,
},
["¡Rompe tu fila!"] = {
55939,
},
["Toga de tejido del crepúsculo negro"] = {
55941,
},
["Invocar águila de batalla"] = {
55942,
},
["Cubremuñecas de tejido del crepúsculo negro"] = {
55943,
},
["Spectator - Cheer Aura"] = {
55944,
},
["Spectator - Cheer Trigger"] = {
55945,
},
["Invocar a Bigotes"] = {
55946,
455029,
},
["Efecto de muerte de Esfera de llamas"] = {
55947,
},
["Portal Visual (Closed)"] = {
55949,
},
["Sacar ojo"] = {
55951,
55955,
82766,
83863,
86068,
90913,
115007,
116543,
117507,
120471,
183651,
183672,
185093,
258208,
},
["Cambio de fase 3: yunque de Fjorn"] = {
55952,
},
["Forzar reacción de los Hijos de Hodir"] = {
55953,
},
["Montar sobre Snorri"] = {
55957,
},
["Abrazo de los vampiros"] = {
55959,
59513,
},
["Guiar a Snorri"] = {
55962,
},
["Veranus Chain Channel"] = {
55963,
},
["Vuelo de águila"] = {
55971,
1248341,
1248376,
},
["Desvío de hechizos"] = {
55976,
63077,
63089,
},
["Golpe en el corazón"] = {
55978,
59783,
59790,
59792,
79885,
84182,
165760,
206930,
222418,
228645,
270133,
270151,
282134,
282611,
282613,
282618,
282625,
282629,
290534,
316575,
317090,
328287,
445504,
460501,
},
["Barrito de mamut"] = {
55981,
},
["Merecido descanso"] = {
55983,
},
["Invocar espíritu de gigante de escarcha"] = {
55986,
},
["Bola de Fuego engullidora"] = {
55987,
55988,
},
["Spirit Particles (Corpse)"] = {
55989,
},
["Invocar espíritu de enano de escarcha"] = {
55991,
},
["Summon Frost Dwarf Spirit 01"] = {
55992,
},
["Camisa de leñador roja"] = {
55993,
},
["Camisa de leñador azul"] = {
55994,
},
["Camisa de leñador amarilla"] = {
55995,
},
["Camisa de leñador verde"] = {
55996,
},
["Camisa de obrero roja"] = {
55997,
},
["Camisa de obrero azul"] = {
55998,
},
["Camisa de obrero rústica"] = {
55999,
},
["Camisa de obrero verde"] = {
56000,
},
["Velo lunar"] = {
56001,
},
["Tejido de ébano"] = {
56002,
},
["Tejido de hechizos"] = {
56003,
106043,
},
["Bolsa abisal"] = {
56004,
},
["Bolsa glacial"] = {
56005,
},
["Bolsa misteriosa"] = {
56006,
},
["Bolsa de tejido de Escarcha"] = {
56007,
},
["Capa de la Luna"] = {
56014,
},
["Capa de espíritus congelados"] = {
56015,
},
["Capa de fuego fatuo"] = {
56016,
59817,
},
["Capa Fríomortal"] = {
56017,
59841,
},
["Sombrero de fatalidad invernal"] = {
56018,
},
["Botas de fragmento de hielo sedosas"] = {
56019,
},
["Cordón glacial"] = {
56020,
},
["Pantalones Luna Helada"] = {
56021,
},
["Mitones benditos ligeros"] = {
56022,
},
["Zapatillas aurora"] = {
56023,
},
["Toga de velo lunar"] = {
56024,
},
["Guantes de velo lunar"] = {
56025,
},
["Toga de tejido de ébano"] = {
56026,
},
["Guantes de tejido de ébano"] = {
56027,
},
["Toga de tejido de hechizos"] = {
56028,
},
["Guantes de tejido de hechizos"] = {
56029,
},
["Leotardos tejidos con Escarcha"] = {
56030,
},
["Cubremuñecas tejidos con Escarcha"] = {
56031,
},
["Vara disciplinante"] = {
56033,
},
["Hilo de hechizo de maestro"] = {
56034,
75154,
125496,
},
["Descarga de peste"] = {
56038,
1221717,
1262941,
1277184,
},
["Hilo de hechizo santificado"] = {
56039,
75155,
125497,
},
["Agua cristalizada"] = {
56040,
},
["Tierra cristalizada"] = {
56041,
},
["Fuego cristalizado"] = {
56042,
},
["Vida cristalizada"] = {
56043,
},
["Sombra cristalizada"] = {
56044,
},
["Aire cristalizado"] = {
56045,
},
["Haz de portal"] = {
56046,
160020,
192578,
194560,
},
["Portal aleatorio"] = {
56047,
},
["Ojo de dragón llamativo"] = {
56049,
},
["Summon Iron Warrior (Phase 1)"] = {
56050,
},
["Summon Iron Caster (Phase 1)"] = {
56051,
},
["Ojo de dragón delicado"] = {
56052,
},
["Ojo de dragón luminoso"] = {
56053,
},
["Ojo de dragón sutil"] = {
56055,
},
["Ojo de dragón ostentoso"] = {
56056,
},
["Savage Ledge: See Instructor Hroegar's Invisibility"] = {
56057,
},
["Get the Key: Instructor Hroegar's Invisibility"] = {
56058,
},
["Spectator - Request Food Trigger"] = {
56059,
},
["Spectator - Request Food Aura"] = {
56060,
},
["Spectator - Force Say"] = {
56066,
63812,
63813,
},
["Invocar dragón Rojo amigo"] = {
56070,
58846,
},
["Ride Red Dragon Buddy"] = {
56071,
56072,
},
["Invocar chatarra ardiente"] = {
56073,
},
["Sphere Visual"] = {
56075,
56102,
},
["Ojo de dragón místico"] = {
56079,
},
["Invocar a Nikita"] = {
56080,
},
["Ojo de dragón preciso"] = {
56081,
},
["Invocar a Billie"] = {
56082,
},
["Ojo de dragón rápido"] = {
56083,
},
["Ojo de dragón rígido"] = {
56084,
},
["Ojo de dragón liso"] = {
56085,
},
["Ojo de dragón sólido"] = {
56086,
},
["Ojo de dragón chispeante"] = {
56087,
},
["Ojo de dragón tormentoso"] = {
56088,
},
["Engullir en llamas"] = {
56092,
61621,
},
["Cosmetic - Parachute"] = {
56093,
74401,
76403,
131372,
141430,
371726,
1224396,
1224397,
1224398,
},
["Vendor - Bark Aura"] = {
56094,
},
["Vendor - Bark Trigger"] = {
56096,
},
["Rondar y caer"] = {
56100,
56157,
60425,
255001,
},
["Invocar fragmento de hierro congelado"] = {
56101,
},
["Mordedura de huargo"] = {
56114,
},
["End Fight, Thrall is wounded"] = {
56115,
},
["End Fight, Thrall"] = {
56117,
},
["Arrasar humo"] = {
56118,
},
["Invocar enjambristas"] = {
56119,
126652,
},
["Invocar guardián del enjambre"] = {
56120,
},
["Liebre rubí"] = {
56121,
},
["Vendor - Throw Sack To Player (Open at Top)"] = {
56122,
},
["Vendor - Throw Sack To Player - Create Popcorn"] = {
56123,
},
["Vendor - Throw Sack To Player - Create Peanuts"] = {
56125,
},
["Vendor - Throw Sack To Player (Closed)"] = {
56127,
},
["Cerveza - Controlador de bebida"] = {
56128,
},
["Camada de peste"] = {
56130,
59467,
341959,
},
["Warbear Force Reaction"] = {
56132,
56351,
},
["Sacrifice Visual"] = {
56133,
},
["Saltar desde huevo"] = {
56134,
},
["Efecto de nova de Escarcha"] = {
56135,
79138,
},
["Esguince de tobillo"] = {
56138,
},
["Vendor - Throw Ale To Player - Create Ale"] = {
56139,
},
["Invocar a Chispazo"] = {
56140,
56142,
},
["Vendor - Throw Ale To Player - Throw"] = {
56141,
},
["Arcadas acídulas"] = {
56143,
275966,
291380,
},
["Vendor - Throw Ale To Player - Check"] = {
56144,
},
["Huesos doloridos"] = {
56147,
},
["Haz de sacrificios"] = {
56150,
},
["Aura de guardián"] = {
56151,
56153,
66160,
},
["Begin Armor Test"] = {
56173,
},
["Serpiente Crepuscular"] = {
56184,
},
["Force Cast Begin Armor Test"] = {
56185,
},
["Búho de zafiro"] = {
56186,
56187,
},
["Jabalí de esmeralda"] = {
56188,
},
["Tocar cuerno de guerra"] = {
56189,
282610,
},
["Lentes de enfoque de cristal de sombras"] = {
56190,
56206,
},
["Lentes de enfoque de jade de las Sombras"] = {
56191,
56208,
},
["Abrir jaula de Jotunheim"] = {
56192,
},
["Sortija de sangrita"] = {
56193,
},
["Anillo de roca al sol"] = {
56194,
},
["Colgante de daga de jade"] = {
56195,
},
["Collar de sol de sangre"] = {
56196,
},
["Sello onírico"] = {
56197,
},
["Teletransporte a Gadgetzan"] = {
56198,
},
["Figurilla: liebre de rubí"] = {
56199,
},
["Toro enfurecido"] = {
56200,
},
["Figurilla: serpiente Crepuscular"] = {
56201,
},
["Figurilla: búho de zafiro"] = {
56202,
},
["Figurilla: jabalí de esmeralda"] = {
56203,
},
["Ebon Blade Prisoners: Summon Ebon Blade Knight - Human)"] = {
56207,
},
["Ebon Blade Prisoners: Summon Ebon Blade Knight - Night Elf)"] = {
56209,
},
["Ebon Blade Prisoners: Summon Ebon Blade Knight - Orc)"] = {
56212,
},
["Ebon Blade Prisoners: Summon Ebon Blade Knight - Troll)"] = {
56214,
},
["Ofrenda del heraldo"] = {
56219,
},
["Canal de Valduran"] = {
56220,
},
["Orden oscura"] = {
56222,
75823,
172962,
222409,
327528,
355492,
},
["Cuerda de telaraña"] = {
56223,
372137,
398274,
398895,
401024,
434868,
438871,
},
["Invocar punto de rechazo"] = {
56225,
},
["Saquear cadáver"] = {
56227,
},
["Crear ojos forjados con Fuego"] = {
56230,
},
["Faca de acero de titanes"] = {
56234,
},
["Crear pedazo de pastel de chocolate"] = {
56236,
},
["Horrorizar"] = {
56244,
},
["Pastel de celebración de chocolate"] = {
56245,
},
["Glifo de guardia vil"] = {
56246,
57263,
},
["Vehicle Exit Dummy - LAB"] = {
56252,
},
["End Fight, Thrall recovers"] = {
56253,
},
["Crear pedazo de pastel precioso"] = {
56254,
},
["Pastel precioso"] = {
56255,
},
["Crear pedazo de tarta de bayas"] = {
56260,
},
["Tarta de bayas grande"] = {
56261,
},
["AV Quest Invis Type A"] = {
56267,
56269,
},
["Agujero de gusano: Gadgetzan"] = {
56273,
},
["Bomba de Pedruscón"] = {
56275,
},
["Leer dictamen"] = {
56278,
},
["Cayada de justicia de saronita"] = {
56280,
},
["Guardia vil"] = {
56285,
},
["Thrall's Big Hit, Lightning Bolt"] = {
56287,
},
["Thrall's Big Hit, Lightning Bolt, Summon"] = {
56300,
},
["Hodir's Helm Bunny: Invisibility"] = {
56304,
},
["See Quest Invisibility 1 (Ice Spike Bunny)"] = {
56305,
},
["Juramento roto"] = {
56310,
1272327,
1272338,
1272355,
1272365,
1272382,
1272430,
1272431,
1272434,
1272779,
1272789,
},
["Enseñar agujero de gusano de Gadgetzan"] = {
56311,
},
["Rayo visual"] = {
56312,
60342,
},
["Invocar huargo etéreo"] = {
56313,
},
["Almas gemelas"] = {
56315,
88680,
},
["Sparksocket AA: Positive Response"] = {
56320,
},
["Invocar a infiltrado"] = {
56325,
},
["¡Di tu frase! Post ataque"] = {
56329,
},
["Terror de hierro"] = {
56330,
},
["Egg Open Visual"] = {
56335,
},
["Saltar a la plataforma"] = {
56346,
56347,
},
["Puñado de tornillos de cobalto"] = {
56349,
},
["Bomba de saronita"] = {
56350,
61766,
},
["Puñetazo tempestuoso"] = {
56352,
},
["Punta de escudo de titanio"] = {
56353,
56355,
56357,
},
["Abrigo de lana férrea"] = {
56356,
},
["Hielo fragmentado"] = {
56377,
},
["Invocar disco"] = {
56378,
},
["Haz de cadelanza"] = {
56379,
},
["Glifo de Forma de alimaña"] = {
56382,
56986,
},
["Ímpetu Arcano"] = {
56384,
232062,
232063,
},
["Bomba de Las Profundidades Olvidadas"] = {
56385,
},
["WMO Rebuild Test"] = {
56389,
},
["Penetración de hechizos mejorada 24"] = {
56390,
},
["Penetración de hechizos mejorada 26"] = {
56391,
},
["Penetración de hechizos mejorada 34"] = {
56392,
},
["Alimentar a águila de Las Cumbres Tormentosas"] = {
56393,
},
["Penetración de hechizos mejorada 36"] = {
56394,
},
["Penetración de hechizos mejorada 48"] = {
56395,
},
["Penetración de hechizos mejorada 53"] = {
56396,
},
["Penetración de hechizos mejorada 61"] = {
56398,
},
["Penetración de hechizos mejorada 68"] = {
56399,
},
["Escudo muro de acero de titanes"] = {
56400,
},
["Evitar que monte"] = {
56401,
},
["Embate aplastante"] = {
56402,
126235,
127480,
131377,
152689,
152697,
152698,
152700,
152701,
152702,
152703,
152708,
163182,
178493,
217325,
224512,
260177,
262004,
272710,
272711,
272712,
272713,
278222,
286763,
288421,
288496,
310614,
317231,
329908,
355950,
1312084,
},
["Inyector de maná rúnico"] = {
56403,
67490,
},
["Bengala alarmante"] = {
56404,
},
["Muro de telarañas nerubiano"] = {
56406,
},
["El juramento terráneo"] = {
56409,
},
["Fe ciega"] = {
56410,
307411,
307419,
314416,
314418,
314437,
355893,
355894,
356070,
364828,
},
["Forcecast Summon Scripted Eagle"] = {
56411,
},
["Aparecer de la nieve"] = {
56418,
},
["Sumersión nerubiana"] = {
56422,
},
["Invocar a cruzado enredado"] = {
56423,
},
["Invocar bomba Arcana"] = {
56429,
176471,
},
["Sobrecarga Arcana"] = {
56432,
56435,
56438,
88183,
88185,
90520,
110004,
138715,
138716,
},
["City Attacks Defender onSpawn"] = {
56433,
},
["Convertirse en defensor del Puerto de Ventormenta"] = {
56434,
},
["Invocar a defensor del Puerto de Ventormenta"] = {
56437,
},
["Harbor Defender onDismount"] = {
56440,
},
["Pedir defensor del Puerto de Ventormenta"] = {
56442,
},
["Stormwind Harbor Defender, Shield Bash"] = {
56447,
},
["Temple aumentado 100"] = {
56449,
56450,
56509,
},
["Cámbiame de fase"] = {
56452,
},
["Descarga de asedio congelada"] = {
56454,
57534,
57650,
57666,
57667,
},
["Martillo pico"] = {
56459,
},
["Bomba de fragmentación de cobalto"] = {
56460,
67769,
67890,
},
["Piqueta afilada"] = {
56461,
},
["Navaja gnómica"] = {
56462,
},
["Condensador sobrecargado"] = {
56464,
422368,
422380,
},
["Gafas de nieve mecanizadas"] = {
56465,
61481,
61482,
61483,
},
["Propulsor sónico"] = {
56466,
},
["Máquina de ruido"] = {
56467,
},
["Caja de bombas"] = {
56468,
},
["Tubo de acero gélido reforzado"] = {
56471,
},
["Gafas de rayos X gnómicas"] = {
56473,
},
["Juego de inyección de sanación"] = {
56476,
},
["Juego de inyección de maná"] = {
56477,
},
["Escopeta de combate con placas de armadura"] = {
56479,
},
["Gafas de titanio blindadas"] = {
56480,
},
["Espectralizadores de debilidad"] = {
56481,
},
["Gafas de titanio cargadas"] = {
56483,
},
["Gafas de licuación de rostro"] = {
56484,
},
["La furia de la tormenta"] = {
56485,
},
["Gafas de vistaverde"] = {
56486,
},
["Potenciador de vista de electroflujo"] = {
56487,
},
["Carga de zapador termoglobal"] = {
56488,
56514,
61765,
},
["Calentando"] = {
56489,
158849,
173425,
179365,
179366,
183103,
1234200,
},
["Montar sobre jormungar domesticado"] = {
56493,
},
["Brillo de yelmo"] = {
56494,
},
["Sortija impactante de titanio"] = {
56496,
},
["Anillo de guardia de tierra de titanio"] = {
56497,
},
["Anillo de choque de hechizo de titanio"] = {
56498,
},
["Gargantilla impactante de titanio"] = {
56499,
},
["Cadena de guardia de tierra de titanio"] = {
56500,
},
["Collar de choque de hechizo de titanio"] = {
56501,
},
["Helm Sparkle, Large"] = {
56507,
},
["Activar banco de datos móvil"] = {
56510,
},
["Towers of Certain Doom: Tower Bunny Smoke Flare Effect"] = {
56511,
},
["Submerged State Aura"] = {
56512,
96725,
},
["Golpe Jormungar"] = {
56513,
},
["Invocar a cruzado liberado"] = {
56515,
56516,
},
["Elixir de sangre de mago poderosa"] = {
56519,
},
["Bendición de poderío"] = {
56520,
79977,
93744,
133535,
165747,
329096,
},
["Bendición de sabiduría"] = {
56521,
175365,
266502,
},
["Escanear datos"] = {
56523,
},
["Bendición de reyes"] = {
56525,
58054,
72043,
79968,
165713,
189928,
211283,
237400,
242740,
},
["Phase Shift (Iron Colossus Battle)"] = {
56526,
},
["Estadísticas sublimes"] = {
56529,
},
["Perla encantada"] = {
56530,
},
["Lágrima encantada"] = {
56531,
},
["Temple of Invention Kill Credit"] = {
56532,
},
["Temple of Winter Kill Credit"] = {
56533,
},
["Temple of Life Kill Credit"] = {
56534,
},
["Temple of Order Kill Credit"] = {
56535,
},
["Force Cast Mount Tamed Jormungar"] = {
56537,
},
["Invocar a Jokkum"] = {
56541,
},
["Wretched! IsIn Fog Checker"] = {
56543,
},
["Jokkum Kill Credit"] = {
56545,
},
["Brazales de saronita ornamentada"] = {
56549,
},
["Espaldares de saronita ornamentada"] = {
56550,
},
["Guardarrenes de saronita ornamentada"] = {
56551,
},
["Botos de saronita ornamentada"] = {
56552,
},
["Guanteletes de saronita ornamentada"] = {
56553,
},
["Quijotes de saronita ornamentada"] = {
56554,
},
["Camisote de saronita ornamentada"] = {
56555,
},
["Escudo craneal de saronita ornamentada"] = {
56556,
},
["Forcecast Phase Shift 2: Foote Steppes"] = {
56557,
},
["Invocar máquina voladora"] = {
56558,
196793,
196794,
},
["Gruñido atrayente"] = {
56560,
322777,
},
["Trinchar costillar de oso"] = {
56562,
},
["Desaparición de maestro de hachas Natoescarcha"] = {
56563,
},
["Forcecast Summon Frostborn Axemaster"] = {
56564,
},
["Maestro de costillar de oso"] = {
56565,
},
["Crear costillar de oso"] = {
56566,
},
["Aliento refrescante"] = {
56567,
56568,
},
["Fracaso de costillar de oso"] = {
56569,
},
["Arpón de fuego rápido"] = {
56570,
56578,
},
["Dark Aura"] = {
56572,
},
["Atraer a Jorcuttar"] = {
56573,
},
["Anteojeras de hielo veramira"] = {
56574,
},
["Construir demoledor"] = {
56575,
},
["Huevo de cloqueadora salvaje"] = {
56576,
},
["Invocar costillar"] = {
56577,
},
["Veneno pegajoso"] = {
56580,
59108,
},
["Ver a Brann Barbabronce"] = {
56582,
},
["Toxinas combinadas"] = {
56583,
56584,
},
["Reserva de energía"] = {
56585,
},
["Forma de alimaña"] = {
56599,
},
["Montar sobre Jokkum"] = {
56606,
},
["Flying Machine Dummy"] = {
56607,
},
["Atraído"] = {
56608,
228576,
228578,
228607,
334772,
356129,
},
["Player Cast Jokkum Summon"] = {
56609,
},
["La Alianza controla el cambio de fase de fábrica"] = {
56617,
},
["La Horda controla el cambio de fase de la Factoría"] = {
56618,
},
["Llamas iracundas"] = {
56620,
56647,
56657,
217893,
217897,
217900,
217903,
217907,
405355,
},
["Orbe de truenos"] = {
56621,
56622,
},
["Telarañas enredadas"] = {
56632,
217952,
217982,
217983,
},
["Disparo firme"] = {
56641,
65867,
77443,
80015,
128957,
131991,
132031,
153677,
177113,
190115,
294572,
295324,
295325,
414634,
},
["Tajo triple"] = {
56643,
56645,
279459,
},
["Hongo potente"] = {
56648,
},
["Invocar a Veranus y Thorim"] = {
56649,
},
["Player Cast Veranus Summon"] = {
56650,
},
["Flying Machine Jump Trigger"] = {
56652,
},
["Flying Machine Jump Periodic"] = {
56655,
},
["Build Demolisher (Force)"] = {
56659,
},
["Descubrir a Krolmir"] = {
56660,
},
["Construir máquina de asedio"] = {
56661,
61408,
},
["Build Siege Vehicle (Force)"] = {
56662,
61409,
},
["Construir catapulta"] = {
56663,
},
["Build Catapult (Force)"] = {
56664,
},
["Construir caza aéreo"] = {
56665,
},
["Build Fighter Jet (Force)"] = {
56666,
},
["Construir bombardero"] = {
56667,
},
["Build Bomber (Force)"] = {
56668,
},
["Construir trituradora"] = {
56669,
},
["Build Shredder (Force)"] = {
56670,
},
["Lanza de Hodir"] = {
56671,
},
["Player Mount Wyrm"] = {
56672,
},
["Luchar contra vermis"] = {
56673,
60863,
},
["Invocar a Brann Barbabronce"] = {
56675,
94575,
191561,
226782,
},
["Invocar a Yorg Cuoretormenta"] = {
56676,
},
["Derribo de Loken"] = {
56677,
},
["Controlar garfacielo Argenta"] = {
56678,
},
["Llamada del garfacielo Argenta"] = {
56679,
56922,
},
["Reunión Barbabronce 1"] = {
56680,
},
["Campeón Argenta"] = {
56681,
57819,
},
["Vuelo en garfacielo Argenta"] = {
56682,
},
["Agarrar cruzado capturado"] = {
56683,
},
["Soltar cruzado capturado"] = {
56684,
},
["CSA Dummy Effect 1"] = {
56685,
},
["Partir tiempo"] = {
56686,
56691,
56693,
},
["Rechazar a Thorim"] = {
56688,
},
["Agarre"] = {
56689,
74633,
175054,
175063,
249274,
249721,
249812,
249813,
251627,
253677,
253678,
253686,
253687,
255323,
255324,
255325,
255326,
259038,
261509,
261512,
278401,
281472,
321037,
347338,
347340,
347343,
347344,
347345,
347385,
347386,
347387,
347388,
347389,
347390,
347391,
347393,
347394,
347395,
357070,
403009,
440991,
441017,
449908,
470146,
470156,
470157,
470161,
470162,
470947,
470949,
1294153,
1294183,
1294184,
1294186,
1294188,
1295674,
},
["Lanza perforante"] = {
56690,
294326,
294327,
},
["Mandíbulas de muerte"] = {
56692,
60864,
},
["Martillo de Thorim"] = {
56695,
62911,
62912,
},
["Loken: derrotar a Thorim"] = {
56696,
},
["Invocar a Magni Barbabronce"] = {
56697,
199587,
},
["Controlar a Nergeld"] = {
56699,
},
["Hoz de las Sombras"] = {
56701,
56702,
59103,
59104,
},
["Wyrm Kill Credit"] = {
56703,
},
["Esquivar zarpazos"] = {
56704,
},
["Abrir mandíbulas"] = {
56706,
},
["Aura de Esperanza Perdida"] = {
56709,
56710,
61459,
61460,
},
["Canal de imagen"] = {
56711,
56713,
},
["Saquear salud"] = {
56715,
59114,
},
["Vientos helados"] = {
56716,
},
["Channel Visual"] = {
56717,
},
["CSA Dummy Effect 2"] = {
56718,
},
["CSA Dummy Effect 3"] = {
56719,
},
["CSA Dummy Effect 4"] = {
56720,
},
["CSA Dummy Effect 5"] = {
56721,
},
["Reunión Barbabronce 2"] = {
56722,
},
["Reunión Barbabronce 3"] = {
56723,
},
["Reunión Barbabronce 4"] = {
56724,
},
["Reunión Barbabronce 5"] = {
56725,
},
["Telarañas nerubianas"] = {
56726,
},
["Diente de Arngrim"] = {
56727,
},
["Ojos en la oscuridad"] = {
56728,
},
["Salto frenético"] = {
56729,
305966,
},
["Contrahechizo oscuro"] = {
56730,
59111,
},
["Disembodied Jormungar Kill Credit"] = {
56731,
},
["Invocar a Arngrim"] = {
56732,
},
["Forcecast Bronzebeard Reunion"] = {
56734,
},
["Marcar Jormungar"] = {
56738,
},
["Power Mushroom Visual"] = {
56740,
},
["Poisonous Mushroom Visual"] = {
56741,
61566,
},
["Reunión Barbabronce completa"] = {
56742,
},
["Beber alcohol"] = {
56745,
58952,
91292,
451982,
1304391,
},
["Rugido"] = {
56748,
66736,
140459,
172025,
188832,
286046,
286056,
288769,
338366,
374631,
1214669,
1231044,
1231939,
1231940,
1231941,
1231942,
1240905,
1242637,
1264632,
1267112,
},
["Llamada de la Plaga"] = {
56749,
},
["Recoger nieve"] = {
56750,
},
["Despertar a Snorri"] = {
56752,
},
["Kill Credit, Seething Revenant"] = {
56754,
},
["KC toTarget Master"] = {
56755,
},
["Quedarse dormido de pie"] = {
56756,
},
["Hechizo de Dormir aleatorio de Knut"] = {
56757,
},
["Knut Sleep Periodic"] = {
56758,
},
["Morder knut"] = {
56759,
},
["Trigger Swiftspear Signal"] = {
56760,
},
["Señal Lanzapresta"] = {
56761,
},
["Estado del tótem del cabecilla"] = {
56762,
},
["Cerrar falla"] = {
56763,
333605,
334380,
473028,
},
["Cerrar falla periódico"] = {
56764,
},
["Tótem del cabecilla"] = {
56765,
},
["Vientos gemebundos"] = {
56766,
56767,
83066,
83089,
83094,
83566,
329526,
},
["Quest Invis Tier 1"] = {
56768,
56779,
},
["Red Frenzy"] = {
56769,
},
["Wailing Winds Beam"] = {
56770,
},
["See Invis Tier 1"] = {
56771,
56780,
},
["See Invis Tier 2"] = {
56772,
},
["See Invis Tier 3"] = {
56773,
},
["See Invis Tier 4"] = {
56774,
},
["Wretched, Infect."] = {
56781,
},
["Dun Nifflelem Area Aura Master"] = {
56782,
},
["Quest Invis Tier 4"] = {
56783,
},
["Invocar a ancestro trastornado"] = {
56784,
},
["ZP - You're a ...! (NPC) Death Scene, Spawn-in"] = {
56787,
},
["Dejar huevos robados"] = {
56788,
},
["Invocar arpón"] = {
56789,
295404,
},
["Crear arpón"] = {
56790,
389030,
},
["Validar máquina voladora de Zak"] = {
56791,
},
["Máquina voladora de Zak"] = {
56792,
},
["Matriarca Faucehielo con arnés"] = {
56795,
},
["Periodo de tiempo correcto"] = {
56796,
},
["Período de tiempo incorrecto"] = {
56797,
},
["Detección"] = {
56814,
130315,
134637,
150428,
155182,
160080,
168805,
203759,
210108,
221846,
256977,
376345,
391521,
391565,
401077,
1261946,
},
["To Icecrown Airship (A) - Summon Vehicle"] = {
56839,
},
["To Icecrown - Airship (A) - Aura - Approach"] = {
56852,
},
["Invocar vehículo cohete"] = {
56859,
56899,
},
["Vendaval"] = {
56861,
56907,
171398,
177460,
183274,
183277,
183290,
183292,
269926,
452221,
},
["Conviértete en Pezuña Tempestuosa"] = {
56863,
},
["Estado de aparecer"] = {
56864,
},
["To Icecrown - Airship (A) - Aura - Approach Trigger"] = {
56865,
},
["Pilar de relámpagos"] = {
56868,
62976,
63238,
109541,
109563,
140118,
},
["Soltar cuerno de Furia elemental"] = {
56890,
56892,
},
["Cuerno de Furia Elemental"] = {
56893,
},
["Invocar a clarividente de la Luna Negra"] = {
56894,
},
["Golpe de rinoceronte"] = {
56896,
},
["Llamada de tormenta"] = {
56897,
289593,
289594,
289595,
377167,
377183,
},
["Poder del martillo de conocimiento"] = {
56900,
},
["Victoria en Conquista del Invierno"] = {
56902,
},
["To Icecrown - Player (A) - Aura - Dismount"] = {
56904,
},
["To Icecrown - Player - Aura (A) - Dismount Trigger"] = {
56905,
},
["Sucesor de haz de tormenta"] = {
56906,
},
["CSA Dummy Effect Self 1"] = {
56913,
},
["Pirosacudida"] = {
56916,
57557,
58903,
58907,
},
["To Icecrown Airship - Teleport to Airship (A)"] = {
56917,
},
["To Icecrown - Aura - Approach Response"] = {
56918,
},
["To Icecrown - Aura - Dismount Response"] = {
56921,
},
["Cancelar Controlar garfacielo Argenta"] = {
56923,
},
["Zarcillos de Escarcha"] = {
56925,
},
["Thorim Story Kill Credit"] = {
56940,
},
["Presencia el día de ajuste de cuentas"] = {
56941,
},
["Glifo de La orca"] = {
56948,
},
["Glifo de Estrellas"] = {
56965,
114301,
},
["Glifo de Destrero luminoso"] = {
57032,
89401,
126666,
},
["Desaparición de señal para Hemet"] = {
57042,
},
["Hyldsmeet Force Reaction"] = {
57048,
},
["Forcecast Summon Battle Eagle"] = {
57049,
},
["Mini"] = {
57055,
},
["Disuasión de Torvald"] = {
57057,
},
["Atracción Arcana"] = {
57063,
140360,
},
["Logro de rechazo de minas terrestres"] = {
57064,
},
["Cosmetic - Fire Beam Mammoth"] = {
57068,
},
["Cosmetic - Fire Beam Snake"] = {
57071,
},
["Cosmetic - Fire Beam Elemental"] = {
57072,
},
["Salva de Descarga de tósigo"] = {
57088,
136587,
147713,
},
["Telaraña malvada"] = {
57089,
},
["Devolver a la vida"] = {
57090,
228171,
},
["Landmine Knockback Achievement Aura"] = {
57099,
},
["Escudo de Llamas"] = {
57108,
75563,
75926,
99687,
99691,
100060,
131666,
},
["Espiral malvada"] = {
57118,
},
["Ráfaga de vida"] = {
57143,
},
["Glifo de Geist"] = {
57209,
58640,
},
["Glifo de Manada impía"] = {
57224,
58642,
},
["Eliminar Poder de champiñón"] = {
57283,
},
["Ojos devastados"] = {
57290,
},
["Punto"] = {
57305,
66735,
187469,
},
["Baraja de Señores"] = {
57310,
57311,
57312,
57313,
57314,
57315,
57316,
57317,
},
["Trigger Test"] = {
57323,
209108,
},
["Cuerno de invierno"] = {
57330,
79891,
165762,
224678,
362079,
1229709,
1230243,
},
["Naipe de la Luna Negra: Grandeza"] = {
57345,
},
["Recuperando"] = {
57347,
57380,
134070,
160349,
195028,
215656,
272614,
272686,
284151,
303591,
305151,
307315,
328421,
329453,
330831,
346221,
352820,
362453,
362456,
365598,
365599,
375864,
390752,
420034,
423164,
441032,
441033,
1287241,
1287700,
},
["Llevar un GG-PC"] = {
57348,
296054,
},
["Soltar GG-PC"] = {
57349,
},
["Barrera ilusoria"] = {
57350,
},
["¡Rabioso!"] = {
57351,
60196,
},
["Naipe de la Luna Negra: Muerte"] = {
57352,
60203,
},
["Bonus de experiencia de reliquia +10%"] = {
57353,
},
["Minas terrestres"] = {
57375,
},
["Condenación"] = {
57377,
341374,
355456,
355458,
356381,
},
["Llevar un ILM"] = {
57378,
},
["Soltar ILMs"] = {
57379,
},
["Cañón Argenta"] = {
57382,
57385,
},
["Asalto con cañón Argenta"] = {
57383,
57387,
57542,
},
["Burbuja de 55 m"] = {
57384,
},
["Aperitivo para alimañas"] = {
57388,
},
["Arremetida desesperada"] = {
57395,
},
["Festín de pescado"] = {
57397,
57423,
57426,
251254,
251258,
},
["Transparente"] = {
57400,
},
["Protodraco Njorndar"] = {
57401,
},
["Protodraco de Jotunheim"] = {
57402,
},
["¡Fuera de Jotunheim!"] = {
57404,
57611,
},
["Arrebato"] = {
57405,
118546,
118547,
193090,
193109,
333431,
364002,
364010,
364639,
364641,
365646,
422964,
422970,
1238623,
1250178,
1259830,
},
["Nube tormentosa"] = {
57408,
57411,
62797,
65123,
65133,
83003,
83004,
92310,
135234,
135235,
136419,
136420,
136421,
136425,
137657,
137669,
213239,
213240,
414538,
414541,
414542,
414548,
1241131,
1241132,
1241133,
1241134,
1296168,
1296169,
},
["Fracaso de la última línea"] = {
57409,
},
["Éxito de la última línea"] = {
57410,
},
["Bomba de expiación"] = {
57412,
57414,
},
["Sueño intermitente"] = {
57413,
},
["La venganza"] = {
57415,
},
["Inmune a Atontamiento"] = {
57416,
},
["To Icecrown Airship - Teleport to Airship (H)"] = {
57417,
},
["To Icecrown Airship (H) - Summon Vehicle"] = {
57418,
},
["To Icecrown - Player (H) - Aura - Dismount"] = {
57419,
},
["Icecrown - Player - Aura (H) - Dismount Trigger"] = {
57420,
},
["Estofado del Norte"] = {
57421,
57582,
},
["To Icecrown - Airship (H) - Aura - Approach Trigger"] = {
57422,
},
["To Icecrown - Airship (H) - Aura - Approach"] = {
57424,
},
["Transmutar: diamante de llama celeste"] = {
57425,
},
["Transmutar: diamante de asedio de tierra"] = {
57427,
},
["Invocar campo estático"] = {
57431,
},
["Pulso Arcano"] = {
57432,
218003,
218005,
218012,
},
["Arenque frito picante"] = {
57433,
},
["Filete de gusano rinolicioso"] = {
57434,
},
["Aperitivos para alimañas"] = {
57435,
},
["Rinoceronte suculento"] = {
57436,
},
["Pargo extremo"] = {
57437,
},
["Filete de huargo ennegrecido"] = {
57438,
},
["Filete de calamar"] = {
57439,
},
["Delicias de mamut especiado"] = {
57440,
},
["Aletadragón ennegrecido"] = {
57441,
},
["Filete de aletadragón"] = {
57442,
},
["Aperitivo de rastreador"] = {
57443,
},
["Invocar carne de mamut principal"] = {
57444,
},
["Cosmetic - Spike State"] = {
57446,
},
["Mordisquielo"] = {
57455,
57456,
61572,
68246,
201957,
220107,
227592,
395797,
1263716,
1265400,
1265402,
},
["Tormenta Arcana"] = {
57459,
57473,
61693,
61694,
77896,
77908,
89160,
89161,
139594,
139596,
139607,
139609,
139620,
139624,
139625,
157857,
},
["To Icecrown Airship - Player - Aura - Teleport to Dalaran"] = {
57460,
},
["To Icecrown Airship - Player - Aura - Teleport to Dalaran Trigger"] = {
57461,
},
["Carga de zapador periódica"] = {
57462,
},
["Retozar"] = {
57468,
},
["Vile Like Fire!: Spread the Fire"] = {
57469,
},
["Sapper Charge Trigger"] = {
57471,
},
["To Icecrown - Frost Wyrm - Attack"] = {
57474,
},
["To Icecrown - Frost Wyrm - Summon"] = {
57476,
},
["To Icecrown - Frost Wyrm - Attack Aura"] = {
57478,
},
["To Icecrown - Frost Wyrm - Attack Aura Trigger"] = {
57479,
},
["Haz cinético"] = {
57480,
},
["Borrasca"] = {
57481,
57486,
57487,
57488,
181689,
182552,
182560,
382171,
383944,
383951,
},
["La bomba desnuda"] = {
57489,
},
["Bibliotecario manda callar"] = {
57490,
},
["Tsunami de llamas"] = {
57491,
60241,
76430,
},
["Aura de daño de Tsunami de llamas"] = {
57492,
76431,
},
["Flame Tsunami Visual"] = {
57494,
},
["To Icecrown Airship - Frost Wyrm - Waiting to Summon - Aura"] = {
57498,
},
["Summon Twisted Visage (Phase 1)"] = {
57500,
},
["Summon Twisted Visage (Phase 2)"] = {
57501,
},
["Summon Twisted Visage (Phase 3)"] = {
57502,
},
["Summon Twisted Visage (Phase 4)"] = {
57503,
},
["Summon Twisted Visage (Phase 5)"] = {
57504,
},
["Summon Twisted Visage Spawn"] = {
57506,
59982,
},
["Summon Twisted Visage Spawn Effect"] = {
57507,
},
["Despertando de un sueño intermitente"] = {
57515,
57517,
},
["Sanador zombi desdichado"] = {
57523,
},
["Metanoia"] = {
57524,
},
["To Icecrown - Frost Wyrm - Retreat Aura"] = {
57525,
},
["Efecto de inmunidad a ¡Bandazos!"] = {
57526,
},
["To Icecrown - Frost Wyrm - Retreat Aura Trigger"] = {
57527,
},
["Imagen en espejo de producto de la pesadilla"] = {
57528,
},
["Nightmare Figment Mirror Image Forcecast"] = {
57530,
},
["Ojo de Acherus"] = {
57532,
},
["Descarga de asedio"] = {
57533,
383745,
383956,
},
["Portal: Claro de la Luna"] = {
57535,
},
["Forcecast Portal: Moonglade"] = {
57536,
},
["Esencia cortada"] = {
57537,
71906,
},
["Interruptor de locura"] = {
57538,
},
["Portal: efecto regresar de Claro de la Luna"] = {
57539,
},
["Portal: regresar de Claro de la Luna"] = {
57541,
},
["Cosmetic - SpecialUnarmed"] = {
57543,
370716,
},
["Ahuyentar el mal superior"] = {
57546,
},
["Toque Val'kyr"] = {
57547,
57548,
67892,
288998,
289051,
},
["Agro de Tirion"] = {
57549,
57550,
},
["Twisted Visage Visual Passive"] = {
57551,
},
["Cosmetic - Channel Omni (Cast)"] = {
57552,
},
["Escapar de Voltarus"] = {
57553,
},
["To Icecrown Airship - Teleport to Airship (A) Force Player to Cast"] = {
57554,
},
["Twisted Visage Death Visual"] = {
57555,
},
["To Icecrown Airship - Teleport to Airship (H) Force Player to Cast"] = {
57556,
},
["Eliminar toda la locura"] = {
57558,
},
["Cyclone Aura"] = {
57560,
},
["Insanity Channel Visual"] = {
57561,
},
["Vanguardia Argenta: Capítulo II"] = {
57569,
},
["Aliento sombrío"] = {
57570,
59126,
80213,
92173,
95536,
109667,
109669,
109673,
122752,
183710,
305515,
403836,
1231277,
1231287,
1307494,
1307501,
1307518,
1308214,
1308238,
},
["Golpe de lava"] = {
57571,
57572,
57578,
57591,
57697,
74852,
74906,
76134,
76135,
76156,
76385,
80601,
81884,
82536,
98276,
98489,
98491,
126934,
155909,
155963,
},
["Cañonero de cañón Argenta"] = {
57573,
},
["Torre destruida"] = {
57575,
59136,
},
["Infusión de relámpagos"] = {
57580,
381935,
469956,
},
["Icecrown Airship - H - Attack - 03 Cannon Fire"] = {
57583,
},
["Reparar edificio"] = {
57586,
57592,
},
["Robar ataque"] = {
57587,
57590,
},
["Ruby Flower Aura"] = {
57588,
},
["Copiar arma a distancia"] = {
57593,
57594,
},
["¡Destrozar!"] = {
57596,
322775,
357860,
},
["Invocar lágrimas de Dahlia"] = {
57597,
},
["Cyclone Aura 2"] = {
57598,
58964,
},
["Encender el núcleo"] = {
57608,
},
["Icecrown Airship - N - Attack - Target Smoking Aura"] = {
57613,
},
["poseer un terror de agua"] = {
57615,
},
["Veneno Hielopunta"] = {
57617,
},
["Cambio crepuscular"] = {
57620,
57874,
61187,
61190,
75328,
85556,
86202,
86293,
86360,
88436,
89684,
92850,
93051,
93053,
93064,
106368,
106369,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire"] = {
57625,
},
["Portal Visual"] = {
57630,
57872,
79754,
82847,
161007,
189614,
189637,
189668,
190813,
202178,
232277,
235390,
246447,
446146,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire - Evens"] = {
57632,
},
["Magma"] = {
57634,
62373,
62530,
62531,
81114,
81118,
97151,
98472,
99907,
101619,
101819,
108773,
152343,
1239177,
1241095,
1241096,
1241098,
1241099,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire - Odds"] = {
57637,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire - All"] = {
57638,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire - Random"] = {
57639,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire - Single (AoE)"] = {
57642,
},
["Crear manzana de Dalaran crujiente"] = {
57651,
},
["Cuenco de manzanas de Dalaran"] = {
57653,
},
["Portal: efecto Claro de la Luna"] = {
57654,
},
["Tótem de cólera"] = {
57658,
63283,
204330,
208963,
208964,
460697,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire - Single Start A"] = {
57659,
},
["The Art of Being a Water Terror: Mod Health Regen %"] = {
57664,
},
["Reposición"] = {
57669,
178654,
},
["Forcecast Portal: Return from Moonglade"] = {
57670,
},
["The Art of Being a Water Terror: Quest Complete Script Effect"] = {
57671,
},
["Runa de destino de propósito nocivo"] = {
57672,
},
["Vanguardia Argenta: Capítulo I"] = {
57673,
},
["Vanguardia Argenta: Capítulo III"] = {
57674,
},
["Vanguardia Argenta: Capítulo IV"] = {
57675,
},
["Efecto de bellota esmeralda"] = {
57678,
},
["Efecto aliento de Alexstrasza"] = {
57679,
},
["Forcecast Breath of Alexstrasza"] = {
57680,
},
["Florece el aliento de Alexstrasza"] = {
57681,
},
["Chapter III Periodic Trigger"] = {
57682,
},
["Pastel de carne de champiñones imbuidos"] = {
57686,
},
["Teleportation Portal Visual"] = {
57687,
},
["Inquina enfocada"] = {
57688,
57689,
104543,
},
["Tinta de cazador"] = {
57703,
},
["Tinta de león"] = {
57704,
},
["Tinta Estrella del Alba"] = {
57706,
},
["Tinta de fuego de jade"] = {
57707,
},
["Tinta real"] = {
57708,
},
["Tinta celestial"] = {
57709,
},
["Tinta ígnea"] = {
57710,
},
["Tinta fulgurante"] = {
57711,
},
["Tinta del cielo"] = {
57712,
},
["Tinta etérea"] = {
57713,
},
["Tinta de Flama Oscura"] = {
57714,
},
["Tinta del mar"] = {
57715,
},
["Tinta de avalancha"] = {
57716,
},
["Harpoon Loot Sparkles"] = {
57718,
},
["Saciado"] = {
57724,
89267,
109891,
192423,
263537,
263556,
299863,
326809,
336650,
375330,
427010,
427437,
463981,
1235079,
1239149,
},
["Icecrown Airship - A - Attack - Alert Aura"] = {
57726,
},
["Runa de destino de pies de flota"] = {
57727,
},
["Fuente de queso y vino"] = {
57729,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire"] = {
57730,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire - All"] = {
57732,
},
["Ira dracónica"] = {
57733,
58942,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire - Random"] = {
57734,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire - Odds"] = {
57735,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire - Evens"] = {
57736,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire - Single (AoE)"] = {
57737,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire - Single Start A"] = {
57738,
},
["Icecrown Airship - H - Attack - Alert Aura"] = {
57739,
},
["Furia vengadora"] = {
57742,
},
["Invocar a A'dal"] = {
57746,
},
["Invocar espíritu de Bridenbrad"] = {
57747,
},
["Orbe de llamas periódico"] = {
57750,
58937,
},
["Invocar Orbe de llamas"] = {
57752,
},
["Crear Orbe de llamas"] = {
57753,
},
["Lanzamiento heroico"] = {
57755,
134967,
174529,
187895,
191523,
267801,
311696,
457977,
},
["Soltar martillo"] = {
57759,
232207,
},
["Cesta de perritos de mostaza"] = {
57760,
},
["Hover (Anim Override)"] = {
57764,
},
["Estofado de verduras"] = {
57768,
},
["Rayo de Luz"] = {
57772,
114382,
},
["Invocar conejito de Luz"] = {
57773,
},
["Invocar a M'ori"] = {
57782,
},
["Invocar a K'uri"] = {
57786,
},
["Forcecast Bridenbrad Ascension"] = {
57787,
},
["Canalizar crepúsculo"] = {
57797,
},
["Icecrown Airship - N - Attack - Target Knockback Pulse"] = {
57800,
},
["Activación de cristal de control"] = {
57804,
},
["Rocíar agua bendita"] = {
57806,
},
["Alma de cruzado liberada"] = {
57808,
},
["Muerte de jinete de dracos vrykul"] = {
57809,
},
["Icecrown Airship - N - Attack - Target Fire Aura"] = {
57816,
},
["Tiene tabardo"] = {
57818,
},
["Campeón de ébano"] = {
57820,
},
["Campeón del Kirin Tor"] = {
57821,
138636,
},
["Campeón de Reposo del Dragón"] = {
57822,
},
["Icecrown Airship - N - Attack - Cannoneer - Work on Cannon"] = {
57824,
},
["Icecrown Airship - H - Attack - Forward Cannon Fire"] = {
57828,
},
["Ofrenda del crepúsculo"] = {
57835,
58766,
},
["Invocando canal"] = {
57836,
},
["Transformar súcubo"] = {
57837,
},
["Force Cast Summon Skeletal Constructor"] = {
57838,
},
["Invocar ensamblaje esquelético"] = {
57839,
},
["Resguardo de Fuego potenciado con mojo"] = {
57843,
},
["Almeja Aguaoscura"] = {
57844,
},
["Icecrown Airship - A - Attack - Cannon Ball Drop"] = {
57848,
},
["Destruir altar"] = {
57852,
},
["Bastón de maestro invocador"] = {
57853,
},
["Teletransporte a las Cámaras de Relámpagos"] = {
57859,
57860,
},
["Rugido de Rhunok"] = {
57861,
},
["Glifo de Tamaño inferior"] = {
57870,
58301,
},
["Icecrown Airship - H - Attack - 02 Cannon Fire at Shield"] = {
57871,
},
["Efecto de Saltar"] = {
57883,
},
["Through the Eye: Kill Credit to Master"] = {
57884,
},
["Through the Eye: Summon Image of a Shadow Cultist"] = {
57885,
},
["Efecto de aparición de Sistema de defensa"] = {
57886,
},
["Defense System Visual"] = {
57887,
},
["Through the Eye: Eye of the Lich King Gossip Force Cast"] = {
57888,
},
["Usar el Ojo del Rey Exánime"] = {
57889,
},
["Through the Eye: Summon Image of Vardmadra"] = {
57891,
},
["Tamaño inferior"] = {
57894,
58188,
},
["Dummy Gate"] = {
57895,
},
["Portal: Valle de los Ecos"] = {
57896,
57897,
},
["Portal al Valle de los Ecos"] = {
57899,
},
["Gift of the Naaru Visual"] = {
57901,
163439,
},
["Cuerno de guerra de Acherus"] = {
57906,
},
["Manchar paño"] = {
57908,
},
["Invocar necrófago"] = {
57913,
70617,
101198,
101200,
150736,
150739,
150740,
245067,
245168,
},
["Crear paño AICast"] = {
57914,
},
["Crear paño"] = {
57915,
},
["Cohete buscador"] = {
57922,
93480,
93482,
},
["Armonizar el martillo de conocimiento"] = {
57923,
57939,
},
["Secretos del oficio"] = {
57934,
59628,
70804,
212059,
212155,
221630,
1224098,
},
["Tormento del crepúsculo"] = {
57935,
57938,
57948,
57988,
58835,
58853,
},
["Esencia de Conquista del Invierno"] = {
57940,
58045,
},
["Daño aumentado 1"] = {
57943,
},
["Daño aumentado 3"] = {
57944,
},
["Icecrown Airship - A - Attack - 03 Cannon Fire"] = {
57945,
},
["Temblar"] = {
57949,
57951,
57952,
59978,
59979,
365210,
423472,
},
["Icecrown Airship - N - Attack - 03b Cannon Explosion"] = {
57953,
},
["Glifo de Fuego de los cielos"] = {
57954,
58316,
},
["Dejar orbe de mirada de la Muerte"] = {
57957,
},
["Anomalías del plano"] = {
57959,
57963,
},
["Icecrown Airship - A - Attack - 01 Target Check"] = {
57962,
},
["Agro de Anomalía del plano"] = {
57971,
},
["Explosión de plano"] = {
57976,
},
["Glifo de Venganza alada"] = {
57979,
58312,
},
["Left Hand Chains"] = {
57980,
},
["Right Hand Chains"] = {
57983,
},
["Glifo de Encadenar no-muerto"] = {
57986,
58320,
},
["Muerte de maligno de las Sombras"] = {
57989,
},
["Corte de viento"] = {
57994,
77334,
83005,
95038,
128136,
173090,
262074,
290439,
420320,
},
["Portal periódico"] = {
58008,
201901,
},
["Canalizar portal"] = {
58012,
168650,
187028,
187029,
202268,
299303,
319180,
319183,
1241576,
1268963,
},
["Clavar estandarte bendecido"] = {
58013,
},
["Scourge Package Visual"] = {
58016,
58020,
58022,
58023,
69703,
443887,
},
["Icecrown Airship - A - Attack - 02 Cannon Shield Fire"] = {
58021,
},
["Icecrown Airship - A - Attack - 02b Cannon Explosion, Shield"] = {
58024,
},
["Bendición de la Cruzada"] = {
58026,
60597,
},
["Invocar a cría crepuscular"] = {
58035,
},
["Vile Geist Rope"] = {
58036,
},
["Controlar Acechador ágil"] = {
58037,
},
["Destruir sello de la puerta"] = {
58040,
202708,
},
["Destello de tesoro"] = {
58042,
},
["Invocar a tripulación"] = {
58046,
},
["Invocar a mampostero"] = {
58047,
58048,
58049,
58050,
},
["Invocar paquete de la Plaga"] = {
58051,
69690,
443886,
},
["Invocar a escudero"] = {
58052,
},
["Forcecast Summon Rocket (Alliance)"] = {
58061,
},
["Forcecast Summon Rocket (Horde)"] = {
58062,
},
["Desaparición de tripulación"] = {
58064,
},
["Sopa de almejas de Dalaran"] = {
58065,
},
["Amuleto de jade de sangre"] = {
58069,
},
["Círculo de Invocación"] = {
58071,
58072,
215388,
},
["Figurilla de marfil resplandeciente"] = {
58073,
},
["Broche de sol maligno"] = {
58074,
},
["Figurilla de hueso intrincada"] = {
58075,
},
["Reliquia de armadura brillante"] = {
58076,
},
["Bibelot de sol cambiante"] = {
58077,
},
["Astucia de Kilrogg"] = {
58081,
},
["Eye of Kilrogg (DND)"] = {
58083,
},
["Victoria de Espiral de los Cruzados"] = {
58084,
},
["Fundir fragmentos dentados"] = {
58085,
},
["Glifo de Pozo de alma"] = {
58094,
58341,
},
["Glifo de Herida sangrante"] = {
58099,
58345,
},
["Cadena de geists"] = {
58103,
},
["Glifo de Victoria aplastante"] = {
58104,
58347,
},
["Poder de Shadron"] = {
58105,
},
["Forcecast: Control Lithe Stalker"] = {
58106,
},
["Cadena de parches"] = {
58108,
},
["Crates Kill Credit"] = {
58109,
},
["Pulso de amenaza"] = {
58110,
58111,
58113,
58114,
},
["Icecrown Airship - H - Attack - 01 Target Check"] = {
58112,
},
["Collar de calcedonia hermoso"] = {
58115,
},
["Force Reaction: Scourge"] = {
58117,
},
["Venganza de Parches"] = {
58118,
},
["Fin de control de geist"] = {
58119,
},
["Principio de control de geist"] = {
58120,
},
["Invocar reflejo del jugador"] = {
58122,
},
["Despawn Player Mirror"] = {
58123,
},
["Mal'Ganis Kill Credit"] = {
58124,
},
["Inscripción de disciplina mayor"] = {
58126,
},
["Inscripción de Filoescarcha"] = {
58128,
},
["Inscripción de reyes"] = {
58129,
},
["Glifo de Lobo espectral"] = {
58135,
58332,
},
["Fase de La Factoría de Carne"] = {
58139,
},
["Collar de cristal citrino"] = {
58141,
},
["Amuleto de calcedonia de cristal"] = {
58142,
},
["Anillo de sombra de tierra"] = {
58143,
},
["Anillo de jade de matanza"] = {
58144,
},
["Sortija guardapiedra"] = {
58145,
},
["Anillo de poder de sombra"] = {
58146,
},
["Anillo de poder terráneo"] = {
58147,
},
["Anillo de sombras escarlatas"] = {
58148,
},
["Sortija quemaviento"] = {
58149,
},
["Anillo de lágrimas del norte"] = {
58150,
},
["Acechador ágil subyugado"] = {
58151,
},
["Luz profana"] = {
58153,
},
["Martillo de injusticia"] = {
58154,
},
["Gracia de Solarian"] = {
58157,
},
["El camaleón Ursol"] = {
58158,
},
["Almeja jaggal"] = {
58160,
},
["Almeja de boca grande"] = {
58165,
},
["Wintergrasp PvP Drop - 5 Stack"] = {
58167,
},
["Almeja de coraza gruesa"] = {
58168,
},
["Wintergrasp PvP Drop - 6 Stack"] = {
58169,
},
["Percebe pequeño"] = {
58172,
},
["Wintergrasp PvP Drop - 7 Stack"] = {
58174,
},
["Wintergrasp PvP Drop - 8 Stack"] = {
58175,
},
["Wintergrasp PvP Drop - 9 Stack"] = {
58176,
},
["Wintergrasp PvP Drop - 10 Stack"] = {
58177,
},
["CSA Dummy Effect (25 yards)"] = {
58178,
},
["Frostworg Kill Credit 02"] = {
58183,
},
["Frost Giant Kill Credit 02"] = {
58184,
},
["Poder transferido"] = {
58187,
58270,
},
["Geist Return Kill Credit"] = {
58190,
},
["Crear colores de maestro cultural"] = {
58194,
},
["Malykriss Icy Lookout Pulse"] = {
58195,
},
["Malykriss Altar of Sacrifice Pulse"] = {
58196,
},
["Malykriss Runeworks Pulse"] = {
58197,
},
["Malykriss Blood Forge Pulse"] = {
58198,
},
["Cadena de hierro"] = {
58203,
},
["LK Intro VO"] = {
58204,
58205,
},
["Scourge Bomb Dragging Aura"] = {
58206,
},
["Lich King VO Blocker"] = {
58207,
},
["LichKingDK001"] = {
58208,
},
["LichKingDK002"] = {
58209,
},
["LichKingDK003"] = {
58210,
},
["LichKingDK004"] = {
58211,
},
["LichKingDK005"] = {
58212,
},
["LichKingDK006"] = {
58213,
},
["LichKingDK007"] = {
58214,
},
["LichKingDK008"] = {
58215,
},
["LichKingDK009"] = {
58216,
},
["LichKingDK010"] = {
58217,
},
["LichKingDK011"] = {
58218,
},
["LichKingDK012"] = {
58219,
},
["LichKingDK013"] = {
58220,
},
["LichKingDK014"] = {
58221,
},
["LichKingDK015"] = {
58222,
},
["LichKingDK016"] = {
58223,
},
["Crear tabardo de expedicionario"] = {
58224,
},
["Scourge Bomb Trigger"] = {
58225,
},
["Scourge Bomb Aura"] = {
58226,
},
["Crear tabardo de fuerza bruta"] = {
58230,
},
["Abominación detonante"] = {
58231,
},
["Venganza alada"] = {
58244,
},
["Fuego de los cielos"] = {
58247,
115995,
},
["Lobo espectral"] = {
58261,
92232,
160942,
173883,
173891,
174572,
},
["Magia succionada"] = {
58268,
},
["Forma de piedra de piel de hielo"] = {
58269,
},
["Pozo de alma"] = {
58275,
},
["Victoria aplastante"] = {
58281,
},
["Empujón"] = {
58282,
81020,
82617,
83368,
83386,
85257,
91314,
162083,
167592,
212617,
218614,
222012,
237328,
257000,
257001,
257002,
257003,
257039,
257041,
257087,
257089,
257098,
320333,
},
["Deflagración de gárgola"] = {
58285,
},
["Glifo del camaleón Ursol"] = {
58287,
107059,
},
["Disrupción con escudo"] = {
58291,
},
["Icecrown Airship - H - Shield Caster Aura"] = {
58292,
},
["Flight - To Icecrown Airship (A) - Force Cast - Summon Vehicle"] = {
58349,
},
["To Icecrown Airship (N) - Force Response - Salute (1. Target)"] = {
58350,
},
["Flight - To Icecrown Airship (H) - Force Cast - Summon Vehicle"] = {
58352,
},
["Capítulo V"] = {
58354,
},
["Banshee's Revenge: Summon Lady Nightswood"] = {
58359,
},
["Recién asesinado"] = {
58371,
},
["Eliminador de glifos de Pat"] = {
58401,
},
["Patchwerk Credit"] = {
58416,
},
["Portal a Orgrimmar"] = {
58418,
58419,
59064,
60900,
60901,
60904,
332477,
349553,
370494,
393379,
1279697,
1282338,
},
["Portal a Ventormenta"] = {
58420,
58421,
59065,
60898,
332489,
370479,
393380,
412891,
433013,
467278,
467279,
},
["Golpes despiadados"] = {
58423,
98440,
},
["Exterminar"] = {
58426,
58427,
161362,
196142,
203649,
441378,
441416,
441424,
441426,
447954,
},
["Shandaral Visual State"] = {
58429,
},
["Cerveza Avalancha"] = {
58441,
},
["Cerveza rubia aérea"] = {
58442,
58443,
},
["Cerveza de harina de avena de diente de huargo"] = {
58444,
58445,
},
["Cerveza picante Pirodraco"] = {
58446,
58447,
58454,
},
["Festín gigante"] = {
58465,
58466,
58527,
},
["Estupendamente bien alimentado"] = {
58468,
},
["Potenciación Arcana"] = {
58469,
220094,
},
["Traslación táctica"] = {
58470,
69584,
},
["Pergamino de agilidad"] = {
58472,
},
["Pergamino de agilidad II"] = {
58473,
},
["Festín pequeño"] = {
58474,
58475,
58528,
},
["Pergamino de agilidad III"] = {
58476,
},
["Pergamino de agilidad IV"] = {
58478,
},
["Casi bien alimentado"] = {
58479,
},
["Pergamino de agilidad V"] = {
58480,
},
["Pergamino de agilidad VI"] = {
58481,
},
["Pergamino de agilidad VII"] = {
58482,
},
["Pergamino de agilidad VIII"] = {
58483,
},
["Pergamino de fuerza"] = {
58484,
},
["Pergamino de fuerza II"] = {
58485,
},
["Pergamino de fuerza III"] = {
58486,
},
["Pergamino de fuerza IV"] = {
58487,
},
["Pergamino de fuerza V"] = {
58488,
},
["Pergamino de fuerza VI"] = {
58489,
},
["Pergamino de fuerza VII"] = {
58490,
},
["Pergamino de fuerza VIII"] = {
58491,
},
["Anillo de titanio salvaje"] = {
58492,
},
["¡Mohicanizado!"] = {
58493,
69285,
},
["Derrota en Conquista del Invierno"] = {
58494,
},
["Triste"] = {
58496,
125036,
125258,
226032,
},
["Golpes sobre el tambor de Heb'Jin"] = {
58498,
},
["Feliz"] = {
58499,
},
["Enfadado"] = {
58500,
118429,
118433,
123936,
156720,
160248,
241708,
1217803,
1235790,
},
["Petaca de hierro"] = {
58501,
},
["Asustado"] = {
58502,
120065,
218958,
221147,
},
["Golpe de agonía"] = {
58504,
},
["Sortija de titanio salvaje"] = {
58507,
},
["Flagelo lateral"] = {
58508,
271886,
},
["Lanzar manzana podrida"] = {
58509,
135445,
454496,
454709,
454710,
},
["Obstáculo mágico"] = {
58510,
},
["Aroma a manzana podrida"] = {
58511,
},
["Pastelito sabroso"] = {
58512,
},
["Lanzar plátano podrido"] = {
58513,
135447,
},
["Aroma a plátano podrido"] = {
58514,
},
["Ahn'kahet Brazier Kill Credit"] = {
58518,
},
["Mamut de la semana pasada"] = {
58521,
},
["Ahn'kahet Brazier Effect"] = {
58522,
},
["Almejas estropeadas"] = {
58523,
194983,
195040,
},
["Controlar vigía de Eidolon"] = {
58524,
},
["Arenque embrujado"] = {
58525,
},
["Ataduras azures"] = {
58526,
},
["Regresar a Ventormenta"] = {
58530,
58533,
},
["Congelación profunda"] = {
58534,
60511,
61224,
70380,
70381,
73986,
79130,
79465,
81429,
82107,
82140,
88000,
162614,
176278,
247680,
247683,
247684,
247685,
336977,
341936,
341937,
354629,
354631,
354635,
354638,
354639,
361158,
389492,
389587,
389762,
390258,
390322,
391026,
391035,
391068,
},
["Cadáver de vigía"] = {
58539,
},
["Prisión de Eidolon"] = {
58540,
},
["Salto de fase"] = {
58541,
1242410,
1242414,
1242421,
1242432,
},
["Desfase"] = {
58543,
},
["Marcador de huevo"] = {
58547,
},
["Etéreo"] = {
58548,
163671,
265591,
284311,
384443,
},
["Regresar a Orgrimmar"] = {
58551,
58552,
60699,
},
["Honorable"] = {
58553,
240979,
},
["Lok-Regar"] = {
58554,
},
["Gran honor"] = {
58555,
},
["Honor superior"] = {
58556,
},
["Honor mayor"] = {
58557,
},
["¡Lok-Narash!"] = {
58558,
},
["Lok'tar"] = {
58559,
},
["¡Lok'tar ogar!"] = {
58560,
460113,
460713,
},
["Patada en el orgullo"] = {
58561,
},
["Alimentar a can de peste hambriento"] = {
58562,
},
["Asesinar a oteador inquieto"] = {
58563,
},
["Feed Hungering Plaguehound Credit"] = {
58564,
},
["Escrito místico"] = {
58565,
},
["Force Cast Summon Burning Skeleton"] = {
58566,
},
["Esqueleto ardiente"] = {
58569,
},
["Magia extraída"] = {
58592,
},
["Comprobación de esqueleto"] = {
58593,
},
["Maestro de Comprobación de esqueleto"] = {
58594,
},
["Deflagración de abominación"] = {
58596,
},
["Abom Credit"] = {
58599,
},
["Área de vuelo restringida"] = {
58600,
83100,
91604,
},
["Eliminar auras de vuelo"] = {
58601,
},
["Trigger Abom Credit to Master"] = {
58602,
},
["Autoralentización"] = {
58606,
},
["Draco abisal brutal"] = {
58615,
},
["Glifo de Cadenas de hielo"] = {
58621,
},
["Teletransporte al Lago Conquista del Invierno"] = {
58622,
58632,
58633,
58681,
59096,
},
["Rejuvenecimiento corrupto"] = {
58624,
},
["Antorcha de Olakin"] = {
58641,
444035,
444036,
},
["Invocar pelota de centinela del vacío"] = {
58650,
},
["Desterrar cristal de la Plaga"] = {
58658,
},
["Banish Scourge Crystal Trigger"] = {
58662,
},
["Shade Control End"] = {
58664,
},
["Forcecast: Control Eidolon Watcher"] = {
58665,
},
["Maldición Ley"] = {
58667,
},
["Transformación de Cianigosa"] = {
58668,
},
["Feed Hungering Plaguehound Credit Trigger"] = {
58674,
},
["Fragmentos de roca"] = {
58678,
58689,
58692,
58695,
58696,
58941,
60883,
60884,
86771,
393306,
458672,
458673,
},
["Hatch Eggs Effect"] = {
58685,
59190,
},
["Energía incontrolable"] = {
58688,
59281,
229571,
232687,
382630,
383685,
383687,
},
["Possessed Skeletal Assault Gryphon"] = {
58698,
},
["Geist"] = {
58707,
219157,
219158,
219160,
},
["Shield Visual"] = {
58712,
94588,
},
["Manada impía"] = {
58723,
},
["Inmunidad espiritual"] = {
58729,
95332,
},
["Permanent Feign Death (Freeze Jumpend)"] = {
58768,
},
["Sencillamente magnífico"] = {
58783,
},
["Permanent Feign Death (Drowned Anim)"] = {
58806,
},
["Aura de necrófago"] = {
58812,
},
["Huérfano fuera"] = {
58818,
},
["Invocar cría Crepuscular de Sartharion"] = {
58826,
},
["Heredar lista negra del maestro"] = {
58838,
},
["Destroy Platform Channel"] = {
58842,
},
["Maldición de carne retorcida"] = {
58845,
},
["Green Cultist Beam"] = {
58847,
327279,
},
["Reanimar al cruzado Olakin"] = {
58856,
},
["Icecrown Airship - A - Shield Caster Aura"] = {
58860,
},
["Phase Shift 2: Malykriss"] = {
58863,
},
["Phase Shift 1: Malykriss"] = {
58865,
},
["Phase Shift 2: Icecrown Citadel"] = {
58866,
},
["Salto de espíritu"] = {
58867,
385412,
385434,
385825,
},
["Poción de maná interminable"] = {
58868,
},
["Phase Shift 1: Weeping Quarry"] = {
58869,
},
["Poción de sanación interminable"] = {
58871,
},
["Camino de espíritu"] = {
58875,
58876,
90328,
273719,
},
["Caza de espíritu"] = {
58877,
58879,
},
["Piss off Enemy, Far"] = {
58895,
},
["Piss off Enemy Timer, Far"] = {
58897,
},
["Lágrimas de angustia"] = {
58901,
58904,
},
["Ecos del pasado"] = {
58902,
61623,
61624,
1263572,
},
["Embate agresivo"] = {
58905,
},
["Creature - Yogg-Saron Whisper"] = {
58906,
58908,
58909,
58910,
},
["El Líder pródigo"] = {
58911,
},
["Tormenta de muerte"] = {
58912,
},
["Rajar alma"] = {
58913,
179406,
195574,
223630,
228477,
228478,
247410,
321021,
387502,
1303106,
},
["Obsequio del Rey Exánime"] = {
58915,
58916,
},
["Consumir esbirros"] = {
58917,
58919,
},
["Post-Wrath Gate Invisibility Detect"] = {
58918,
},
["Horde Quest Aura"] = {
58922,
},
["Cosmetic - Custom 02 State (Self)"] = {
58930,
},
["Post-Wrath Gate Phase"] = {
58932,
},
["Tiene conjunto completo del solsticio de verano"] = {
58933,
},
["Despawn Dying NPC"] = {
58935,
},
["Invocar a Darion Mograine"] = {
58939,
221764,
325165,
325166,
},
["La marcha vudú"] = {
58943,
},
["Hate Dummy"] = {
58945,
},
["Aura de odio"] = {
58946,
},
["Montar sobre Morbidus"] = {
58949,
},
["Anillo de guardia de Escarcha de titanio"] = {
58954,
},
["Alliance Quest Aura"] = {
58955,
},
["Presencia del maestro"] = {
58958,
},
["Despawn Dying Soldier"] = {
58959,
},
["Salto aplastante"] = {
58960,
58963,
58974,
60894,
60895,
68506,
68507,
68508,
108474,
108479,
135003,
135005,
135006,
150745,
150746,
150751,
150818,
151270,
151541,
151542,
152176,
164817,
164818,
164819,
202910,
202934,
211953,
211957,
211964,
257662,
257679,
257688,
263043,
263046,
279847,
284719,
284725,
284730,
340305,
340310,
340311,
378222,
378223,
397897,
397898,
397903,
448863,
448864,
448865,
453585,
453586,
453589,
458676,
458677,
458679,
1266181,
1266183,
1279156,
1279158,
1306166,
1306168,
1306177,
1315571,
1315572,
},
["Invocar a caballero de la Muerte experimentado"] = {
58962,
232724,
232725,
},
["Nube asfixiante"] = {
58965,
61672,
204707,
204708,
458678,
459545,
},
["Assaulter Slam, Throw Axe Disarm"] = {
58976,
},
["Gran oso de Blizzard"] = {
58983,
58997,
58999,
},
["Fusión de las sombras"] = {
58984,
59646,
59721,
59722,
62196,
62199,
101675,
133929,
135201,
185087,
277806,
280643,
},
["Transformación de Cromi"] = {
58986,
374053,
374058,
374061,
},
["Skeletal Footsoldier Kill Credit"] = {
58987,
},
["Skeletal Footsoldier Kill Credit Base"] = {
58988,
},
["Prodigal Leader Force Cast"] = {
58989,
},
["Cuerpo detonante"] = {
58995,
},
["Despawn Above Water (NYI)"] = {
58998,
},
["Cortar cuello"] = {
59008,
},
["Invocar muñeco"] = {
59036,
},
["The Sum is Greater than the Parts: Nergeld's Freeze Anim"] = {
59037,
},
["El Campeón elegido"] = {
59041,
},
["Elixir de cólera roto"] = {
59042,
},
["La noche más oscura"] = {
59043,
457058,
457280,
469637,
},
["Cosmetic - Crystalsong Tree Beam"] = {
59044,
},
["Dirigir bombardero"] = {
59050,
},
["Bomber onSpawn"] = {
59051,
},
["Helada blanca"] = {
59052,
59057,
300701,
415645,
422856,
1262754,
},
["Apoyar sitio"] = {
59060,
},
["Cargar generador de protección"] = {
59061,
},
["WGH Phase"] = {
59062,
},
["Elixir de poder con hechizos roto"] = {
59066,
},
["Post-Wrathgate Invisibility Detect"] = {
59068,
},
["Cosmetic - Azure Manashaper Channel"] = {
59069,
},
["Elixir de Tragonublo roto"] = {
59070,
},
["Phase - Quest Zone-Specific 01"] = {
59073,
78321,
},
["Phase - Quest Zone-Specific 02"] = {
59074,
78318,
78644,
},
["Scourge Bomb Dragging Trigger"] = {
59075,
},
["Scourge Bomb Dragging Aura Offtime"] = {
59076,
},
["Scourge Bomb Explosion"] = {
59078,
},
["Destroy Platform Boom Visual"] = {
59084,
},
["Phase - Quest Zone-Specific 03"] = {
59087,
},
["Golosina de mascota feliz"] = {
59090,
},
["Montar sobre Ala Fantasmal"] = {
59091,
},
["Scourge Bomb Kill Credit"] = {
59098,
},
["Destroy Platform Event"] = {
59099,
},
["Mordedura de maná"] = {
59105,
},
["Topetazo"] = {
59110,
261711,
264587,
264596,
},
["Patches Credit"] = {
59115,
},
["Scourge Fight Kill Credit"] = {
59120,
},
["Scourge Fight Kill Credit Dummy"] = {
59121,
},
["Vial de añublo"] = {
59122,
286260,
286263,
286267,
},
["Cosmetic - Stun + Immune Permanent (Freeze Anim)"] = {
59123,
},
["Lazos cristalinos"] = {
59124,
},
["Scourge Fight Kill Credit For Real"] = {
59129,
},
["Gargoyle Kill Credit"] = {
59132,
},
["Torre dañada"] = {
59135,
},
["Gargoyle Kill Credit For Real"] = {
59137,
},
["Shadow Vault Assaulter Knockback, Self Stun"] = {
59145,
},
["Assaulter Throws at ME"] = {
59150,
},
["Icecrown Bomber, Far Sight"] = {
59184,
},
["Icecrown Bomber,Request Bind Sight"] = {
59185,
},
["Cambiar asientos"] = {
59186,
229451,
229454,
229455,
229456,
287125,
322449,
},
["Forcecast: See Quest Invis 1"] = {
59187,
82271,
},
["+1000 en pesca"] = {
59188,
170052,
},
["Regio"] = {
59191,
},
["Bahía de bombardero"] = {
59194,
},
["Torreta antiaérea"] = {
59196,
},
["Recompensa de edificio dañado"] = {
59201,
},
["Inteligente"] = {
59202,
},
["Edificio intacto defendido"] = {
59203,
},
["Esencia hambrienta de los dioses antiguos"] = {
59206,
},
["Enfurecido"] = {
59208,
114582,
142708,
155628,
155633,
161601,
165657,
169303,
173950,
208829,
225087,
241587,
247781,
247782,
266267,
294519,
296199,
310613,
312790,
321861,
324737,
332459,
332472,
342449,
354077,
354083,
354085,
354086,
363220,
363222,
363223,
374082,
381275,
406772,
1214623,
1214630,
1258891,
1292688,
1295511,
1301389,
1307104,
},
["Cadáver en llamas"] = {
59216,
151808,
},
["Poderío de la montaña"] = {
59224,
393041,
},
["Acaba con ello"] = {
59226,
},
["Force Cast:Finish It"] = {
59235,
},
["Nube de añublo"] = {
59236,
59238,
287214,
287215,
},
["Rata de cloaca gigante"] = {
59250,
},
["Barril de añublo"] = {
59284,
247425,
247426,
251816,
255844,
262206,
284897,
284898,
286732,
286733,
286736,
286741,
287720,
287721,
287724,
287733,
288521,
288523,
315070,
315072,
315073,
315074,
},
["Escudo infraverde"] = {
59288,
},
["Airship Shield Recently Hit"] = {
59290,
},
["Fake Soldier Freeze Anim"] = {
59292,
},
["Bajada rápida"] = {
59293,
},
["Fast Drop Script"] = {
59294,
},
["¡Eyectar!"] = {
59299,
74153,
75572,
102212,
102551,
280602,
387989,
471468,
1304110,
},
["Invocar vermis de escarcha"] = {
59303,
},
["Teletransporte arriba de la Aguja de la Ciudadela Violeta - Rasganorte"] = {
59314,
},
["Teletransporte abajo de la Aguja de la Ciudadela Violeta - Rasganorte"] = {
59316,
},
["Teletransportado"] = {
59317,
131263,
131265,
131277,
1243416,
},
["Recoger soldado de mentira"] = {
59318,
},
["Montar sobre vermis de escarcha"] = {
59319,
},
["Teletransporte a las cloacas 01"] = {
59324,
},
["Forcecast Summon Assault Grypgon"] = {
59325,
},
["Fake Soldier Kill Credit"] = {
59329,
},
["Explotar vermis de escarcha"] = {
59335,
},
["Sincronizar nave con asientos"] = {
59341,
},
["Dañar nave"] = {
59342,
},
["Disgusto"] = {
59345,
},
["Shade Control End Script"] = {
59361,
},
["Geist Control End Script"] = {
59373,
},
["Destrucción de maná"] = {
59374,
},
["Ping Explosion Bunny"] = {
59375,
},
["Metralla de huesos"] = {
59378,
228833,
303678,
},
["Distorsión bidimensional"] = {
59379,
59380,
},
["Deflagración de cueva"] = {
59383,
77417,
},
["Certificado de propiedad"] = {
59385,
59387,
},
["Rebuscar tela"] = {
59390,
59423,
},
["Fuego supresivo"] = {
59391,
61103,
160681,
160683,
160684,
160685,
161220,
},
["Latido de guardián Natoescarcha"] = {
59393,
},
["Gancho de abominación"] = {
59395,
224806,
289570,
},
["Icecrown - Pit Fall"] = {
59396,
},
["Pit Fall Force Cast"] = {
59398,
},
["Teletransporte a las cloacas 02"] = {
59399,
},
["Teletransporte a las cloacas 03"] = {
59400,
},
["Teletransporte a las cloacas 04"] = {
59401,
},
["Teletransporte a cloacas"] = {
59402,
},
["Llave esqueleto de titanio"] = {
59403,
59406,
},
["Llave esqueleto de cobalto"] = {
59404,
59405,
},
["Sombras en la oscuridad"] = {
59407,
59408,
},
["Control de daño"] = {
59411,
},
["Brann Flight Phase Marker"] = {
59412,
},
["Aura de Ola de choque latente"] = {
59414,
},
["Llamada de raptor"] = {
59416,
},
["Poder de Varimathras"] = {
59424,
},
["Cinturón de saronita luminoso"] = {
59436,
},
["Brazales de saronita luminosos"] = {
59438,
},
["Portal a Entrañas"] = {
59439,
59448,
60940,
60941,
},
["Espaldares de saronita luminosos"] = {
59440,
},
["Yelmo de saronita luminoso"] = {
59441,
},
["Hoja de hechizo de saronita"] = {
59442,
},
["Munición de bomba"] = {
59443,
},
["Putress C_C_O"] = {
59447,
},
["Potenciación de añublo"] = {
59449,
},
["Aura de Putress Tesla"] = {
59456,
59457,
},
["Munición de torreta"] = {
59458,
},
["Lanzar barril de añublo"] = {
59460,
},
["Abominación despierta"] = {
59462,
},
["Romper lazos"] = {
59463,
},
["Ira de linaje"] = {
59465,
},
["Escrito del alba"] = {
59475,
},
["Libro de supervivencia"] = {
59478,
},
["Tarot extraño"] = {
59480,
},
["Aviso de Aura necrótica"] = {
59481,
},
["Escrito de reyes"] = {
59484,
},
["Guía real de rutas de escape"] = {
59486,
},
["Tarot Arcano"] = {
59487,
},
["Guía de tragafuegos"] = {
59489,
},
["Libro de las estrellas"] = {
59490,
},
["Tarot oscuro"] = {
59491,
},
["Escrito vinculado a la tormenta"] = {
59493,
},
["Manual de nubes"] = {
59494,
},
["Escrito de Fuego Infernal"] = {
59495,
},
["Libro de trucos ingeniosos"] = {
59496,
},
["Escrito encuadernado en hierro"] = {
59497,
},
["Rostros de condena"] = {
59498,
},
["Naipe de la Luna Negra"] = {
59502,
},
["Naipe de la Luna Negra superior"] = {
59503,
},
["Naipe de la Luna Negra del norte"] = {
59504,
},
["Vanguardia heroica"] = {
59506,
60966,
},
["Chillido de los Altonato"] = {
59514,
70512,
101412,
},
["Salpicadura"] = {
59516,
78542,
96124,
107030,
114066,
116004,
133825,
141357,
160802,
171394,
175310,
180070,
180136,
180137,
180138,
180215,
180216,
180217,
181091,
181092,
181093,
181202,
181203,
181204,
185692,
185693,
185694,
185695,
190021,
190022,
207667,
216118,
222475,
241393,
241394,
247834,
247838,
247839,
265326,
277407,
277448,
284215,
289540,
289541,
289543,
289544,
289545,
289546,
297975,
297976,
297985,
297986,
298238,
298240,
298958,
299792,
326672,
335674,
378979,
391230,
395878,
397886,
417843,
441256,
441259,
453100,
1220877,
1220881,
1258121,
1280427,
},
["Ignore Shadow/Nature School Absorb"] = {
59531,
},
["Abandonar pasajeros en poli"] = {
59532,
},
["Filtro de pantalla de Naz'anak"] = {
59533,
},
["Efecto de Vanguardia heroica"] = {
59534,
60967,
},
["Transport Ship UD FX"] = {
59546,
},
["Whirlwind Visual"] = {
59551,
},
["Summon Airship"] = {
59552,
59780,
},
["Pedir nave"] = {
59554,
59781,
},
["Cancelar Inmunidad a Aturdir"] = {
59556,
},
["Sanación periódica de cataplasma telúrica"] = {
59557,
},
["Summon Airship, Cooldown"] = {
59558,
},
["Cosmetic - Breath Bubbles"] = {
59562,
},
["Esperando al bombero"] = {
59563,
59779,
},
["Invocar abominación reanimada"] = {
59565,
},
["Draco azur"] = {
59567,
},
["Draco azul"] = {
59568,
},
["Draco bronce"] = {
59569,
246836,
},
["Draco rojo"] = {
59570,
},
["Draco Crepuscular"] = {
59571,
},
["Oso polar negro"] = {
59572,
},
["Oso polar marrón"] = {
59573,
},
["Cinturón de escarcha salvaje"] = {
59582,
},
["Brazales de escarcha salvaje"] = {
59583,
},
["Sobrehombros de escarcha salvaje"] = {
59584,
},
["Botas de escarcha salvaje"] = {
59585,
},
["Guantes de escarcha salvaje"] = {
59586,
},
["Toga de escarcha salvaje"] = {
59587,
},
["Leotardos de escarcha salvaje"] = {
59588,
},
["Cogulla de escarcha salvaje"] = {
59589,
},
["Assign Ghoul Kill Credit to Master"] = {
59590,
},
["Entrar en saltarrobot de Cadenas"] = {
59592,
},
["Saltarrobot de Cadenas"] = {
59593,
},
["Icecrown Bomber - Bindsight, Opening"] = {
59595,
},
["Cohete antiaéreo"] = {
59622,
59624,
60287,
61496,
62359,
62363,
64979,
88669,
92443,
459838,
},
["Misil con activador antiaéreo"] = {
59623,
62362,
},
["Magia negra"] = {
59625,
59626,
59630,
},
["Furia de las mareas"] = {
59629,
59631,
},
["Elixir de Los Bajos Fondos"] = {
59640,
59645,
59831,
59843,
},
["King of the Mountain: Horde Battle Standard State"] = {
59642,
},
["Plantar confalón de batalla de la Horda"] = {
59643,
},
["Crear líquido de espina pustulosa"] = {
59648,
},
["Icecrown Bomber - Cloak Dome Bunny"] = {
59649,
},
["Draco negro"] = {
59650,
},
["Visión infraverde"] = {
59651,
61352,
},
["Inside Cloak Dome"] = {
59652,
},
["Entrar en saltarrobot de Bombatruenos"] = {
59654,
},
["Neutralizar peste"] = {
59655,
},
["Saltarrobot de Bombatrueno"] = {
59656,
},
["Valor Argenta"] = {
59657,
},
["Heroísmo Argenta"] = {
59658,
},
["Dosis neutralizadora aplicada"] = {
59659,
},
["Inside Cloak Dome, Individual"] = {
59660,
},
["Icecrown Purple Beam"] = {
59661,
326893,
},
["Potenciamiento Fríomortal"] = {
59663,
},
["¡Fuera de Ymirheim!"] = {
59664,
},
["Aparición de vórtice"] = {
59670,
},
["Residuo de El Nexo"] = {
59675,
},
["Residuo de oscuridad"] = {
59676,
},
["Alliance Ground Troop Kill Credit"] = {
59677,
},
["Bomba de tiempo que hace tic tac"] = {
59686,
60227,
79726,
79727,
141600,
141601,
141602,
141604,
},
["Spawn See Inviso Bunny"] = {
59693,
},
["Ira profana"] = {
59694,
69053,
},
["Cloak Dome NPCs Become Visible"] = {
59704,
},
["Cloak Dome Inviso Bunny Logic"] = {
59714,
},
["Cloak Dome Enter Trap"] = {
59718,
},
["Dolor de despedida"] = {
59723,
},
["Demoledor reformado"] = {
59724,
},
["Retrieve Data Credit"] = {
59728,
},
["Corromper huevo"] = {
59729,
326910,
},
["+13 de pesca"] = {
59731,
},
["Velocidad doble"] = {
59737,
154616,
},
["Cloak Dome NPCs Become Visible Effect"] = {
59749,
},
["Púa de tierra"] = {
59750,
81361,
142481,
169317,
213509,
257192,
257193,
257195,
261673,
275822,
275823,
302277,
302278,
302281,
},
["Invocar cría de la Plaga"] = {
59751,
},
["Voluntad de sobrevivir"] = {
59752,
188683,
295164,
295309,
295339,
295343,
295349,
295353,
299989,
299991,
312920,
312922,
},
["Transfusión de runa"] = {
59754,
194679,
208339,
},
["Furia Corazón Frenético"] = {
59755,
59818,
59821,
},
["Canto de Sylvanas"] = {
59756,
85874,
},
["Figurilla: cangrejo monarca"] = {
59757,
59759,
},
["Teletransporte a: Cementerio de la Fortaleza"] = {
59760,
},
["Teletransporte a: El Anillo Sumergido"] = {
59762,
},
["Teletransporte a: Templo Quebrado"] = {
59763,
},
["Horde Ground Troop Kill Credit"] = {
59764,
},
["Teletransporte a: zona de aterrizaje de la Horda"] = {
59765,
},
["Teletransporte a: Cementerio Fábrica Chispa Occidental"] = {
59766,
},
["Teletransporte a: Cementerio Fábrica Chispa Oriental"] = {
59767,
},
["Teletransporte a: zona de aterrizaje de la Alianza"] = {
59769,
},
["Inscripción de triunfo"] = {
59771,
},
["Inscripción de dominancia"] = {
59773,
},
["Propiedad de Oráculo"] = {
59776,
},
["Arcanum de triunfo"] = {
59777,
},
["Arcanum de dominancia"] = {
59778,
59784,
},
["Invocando efecto de piedra"] = {
59782,
},
["Mamut de guerra negro"] = {
59785,
59788,
},
["Abluciones del Oráculo"] = {
59787,
59789,
},
["Mamut lanudo"] = {
59791,
59793,
},
["Mamut de hielo"] = {
59797,
59799,
},
["Gran mamut de hielo"] = {
59802,
59804,
61469,
61470,
},
["Abluciones"] = {
59812,
59813,
96370,
},
["Ablución"] = {
59814,
59815,
},
["Golpe en el corazón eliminado"] = {
59816,
},
["Drenado"] = {
59820,
89350,
146639,
225247,
246046,
247785,
248941,
253552,
291530,
293028,
294980,
302333,
319735,
321355,
322695,
324004,
325448,
329307,
338215,
352911,
360931,
429843,
1237046,
1238013,
1244463,
1268827,
1269141,
},
["Zumbaespada"] = {
59830,
182395,
},
["Enganchado"] = {
59832,
236145,
269032,
371314,
374184,
},
["Paso de ciclón"] = {
59838,
59892,
},
["Cloak Dome Bunny Visual"] = {
59862,
},
["Puntos de honor +25"] = {
59869,
},
["Summon PC Bunny"] = {
59871,
},
["Event Timer Buff"] = {
59872,
},
["Beneficio de temporizador fluido"] = {
59873,
},
["Cauldron Event Failed"] = {
59874,
},
["Cauldron Event Complete"] = {
59875,
},
["Player Summon Bunny"] = {
59877,
},
["Carga supresiva"] = {
59880,
},
["Llamada del aire"] = {
59898,
89630,
},
["Efecto de portal: Cavernas del Tiempo"] = {
59901,
282905,
},
["Mano presta de justicia"] = {
59906,
59913,
},
["Ebon Blade Marker Visual"] = {
59908,
},
["Invocar esbirros"] = {
59910,
87366,
87367,
165583,
165584,
165585,
165587,
165589,
165591,
1277644,
1277691,
1277692,
1277754,
1277756,
1277770,
},
["Ojo de la bestia exigente"] = {
59914,
59915,
},
["Invocar transporte de la Horda"] = {
59918,
},
["Ebon Blade Marker Periodic"] = {
59919,
},
["Summon Barricade A"] = {
59922,
},
["Summon Barricade B"] = {
59923,
},
["Summon Barricade C"] = {
59924,
},
["Construir barricada"] = {
59925,
372742,
},
["Cuero boreal"] = {
59926,
64661,
},
["Inscripción de la tormenta"] = {
59927,
},
["Inscripción del risco"] = {
59928,
},
["Inscripción del hacha"] = {
59929,
},
["Inscripción del pináculo"] = {
59932,
},
["Inscripción del hacha superior"] = {
59934,
},
["Invocar trol fétido"] = {
59935,
59938,
59939,
59940,
59943,
},
["Inscripción del risco superior"] = {
59936,
},
["Inscripción de la tormenta superior"] = {
59937,
},
["Inscripción del pináculo superior"] = {
59941,
},
["Portaestandarte de la Plaga"] = {
59942,
},
["Arcanum del alma helada"] = {
59944,
},
["Arcanum de amparo tóxico"] = {
59945,
},
["Arcanum de la sombra huida"] = {
59946,
},
["Arcanum de la luna eclipsada"] = {
59947,
},
["Arcanum del alma de la llama"] = {
59948,
},
["Comprobar color de draco"] = {
59949,
},
["Mind Trick: Chains - Left Hand"] = {
59951,
},
["Mind Trick: Chains - Right Hand"] = {
59952,
},
["Baraja de Magos"] = {
59953,
59956,
59957,
59958,
59959,
92243,
},
["Arcanum de tormento"] = {
59954,
},
["Arcanum del adepto protector"] = {
59955,
},
["Arcanum de alivio de gozo"] = {
59960,
},
["Protodraco rojo"] = {
59961,
},
["Baraja de Demonios"] = {
59962,
59964,
59966,
59967,
59968,
92244,
},
["Arcanum de misterios ardientes"] = {
59970,
},
["Protodraco negro"] = {
59976,
},
["Horde Air Dropoff Kill Credit"] = {
59977,
},
["Las Escuelas de la Magia Arcana: Maestría"] = {
59983,
},
["Protodraco azul"] = {
59996,
},
["Protodraco Tiempo Perdido"] = {
60002,
},
["Protodraco apestado"] = {
60021,
},
["Despejar Pinchar"] = {
60022,
},
["Aura de estandarte de la Plaga"] = {
60023,
},
["Protodraco violeta"] = {
60024,
},
["Draco albino"] = {
60025,
},
["Humo"] = {
60034,
167729,
174149,
243049,
250356,
260159,
288373,
382436,
441247,
},
["Teletransporte: Dalaran a Conquista del Invierno"] = {
60035,
},
["Runa de distorsión"] = {
60036,
},
["Assign Skeleton Kill Credit to Master"] = {
60039,
},
["Assign Geist Kill Credit to Master"] = {
60041,
},
["Cosmetic - Wintergrasp Victory Aura"] = {
60044,
},
["Medalla al valor de la Primera Guerra"] = {
60054,
194625,
},
["Invocar necrófago calado de peste"] = {
60055,
},
["Invocar necrófago arrasador"] = {
60056,
},
["Invocar peste viviente"] = {
60058,
},
["Salpicadura verde enorme"] = {
60059,
},
["Cabeza en las nubes"] = {
60060,
},
["Flujo del tiempo"] = {
60061,
234786,
336636,
382268,
},
["¡Es el momento!"] = {
60063,
60064,
101291,
101292,
127923,
127924,
194626,
194627,
},
["Estandarte, Horda"] = {
60070,
},
["Choque de tiempo"] = {
60076,
},
["Salud compartida de vehículo-torreta"] = {
60078,
},
["Disparar SGM-3"] = {
60079,
},
["Cosmetic - Explosion (Target)"] = {
60080,
},
["Campo humidificador de la Plaga"] = {
60082,
},
["El velo de sombras"] = {
60084,
},
["Spear Trigger"] = {
60088,
},
["Explosión demoníaca"] = {
60094,
168986,
168987,
175891,
175892,
183199,
214355,
},
["Demonic Blast Trigger"] = {
60095,
},
["Invocar grifo prestado"] = {
60099,
},
["Pistola de dardos de fuego"] = {
60100,
},
["Volar sala"] = {
60101,
},
["Latigazo de lava"] = {
60103,
65974,
78146,
105792,
146475,
147093,
154914,
154915,
155297,
155314,
155318,
155357,
209914,
218170,
247084,
295574,
404426,
407055,
420285,
1249149,
},
["Apretón de la oscuridad"] = {
60104,
60105,
151313,
},
["Especias viejas"] = {
60106,
},
["Grifo prestado"] = {
60107,
64681,
64749,
},
["Kill Credit South"] = {
60111,
},
["Kill Credit Central"] = {
60112,
},
["Oso marrón acorazado"] = {
60114,
60116,
},
["Kill Credit North"] = {
60115,
},
["Kill Credit Northwest"] = {
60117,
},
["Oso de guerra negro"] = {
60118,
60119,
},
["Invocar jinete del viento prestado"] = {
60120,
},
["Maldición ancestral"] = {
60121,
314337,
314390,
315025,
315083,
316334,
316349,
316358,
316362,
},
["Especias de bebé"] = {
60122,
},
["Send Hate"] = {
60124,
},
["Send Hate Aura"] = {
60125,
},
["Crear riendas de grifo prestado"] = {
60126,
},
["Loaned Gryphon Reins Force Cast"] = {
60127,
},
["Crear riendas de jinete del viento prestado"] = {
60128,
},
["Loaned Wind Rider Reins Force Cast"] = {
60129,
},
["Crítico de Golpe de la Plaga aumentado"] = {
60130,
},
["Oblit/Scourge Strike Runic Power Up"] = {
60132,
},
["Aumento de duración ligada al hielo"] = {
60133,
},
["Scourge/Oblit Crit Up"] = {
60134,
},
["Coste de Flor de vida reducido"] = {
60135,
},
["Gran mamut de caravana"] = {
60136,
60140,
},
["Potenciar sanación de Toque de sanación"] = {
60137,
},
["Daño de Enjambre de insectos"] = {
60138,
},
["Crítico de Fuego estelar/Cólera"] = {
60139,
},
["Duración de Destripar/Daño de Lacerar"] = {
60141,
},
["Aumento de duración de Piel de corteza"] = {
60142,
},
["Item - Naxxramas T7 Hunter 2P Set Bonus"] = {
60143,
},
["Velocidad de ataque de la víbora"] = {
60144,
},
["Gema abalorio de maná"] = {
60145,
},
["Porcentaje de daño con golpe crítico"] = {
60146,
},
["Probabilidad de crítico de Choque Sagrado"] = {
60147,
},
["Reducción de coste de Luz Sagrada"] = {
60148,
},
["Propulsión de Martillo del honrado"] = {
60149,
},
["Duración de Protección divina"] = {
60150,
},
["Estandarte, lateral, Horda"] = {
60151,
},
["Daño de Tormenta divina"] = {
60152,
},
["Reducción del tiempo de reutilización de Sentencia"] = {
60153,
},
["Rebote de Rezo de alivio"] = {
60154,
},
["Reducción de costo de Sanar"] = {
60155,
},
["Reducción de coste de Explosión mental"] = {
60156,
},
["Crítico de Palabra de las Sombras: muerte"] = {
60157,
},
["Estandarte, Alianza"] = {
60161,
},
["Aumentar daño de Ruptura"] = {
60162,
},
["Movimientos de combo más baratos"] = {
60163,
},
["Lightning Bolt Crit Mana Back"] = {
60164,
},
["Lava Burst Bonus Crit Damage"] = {
60165,
},
["Potenciar Escudo de agua"] = {
60166,
},
["Spirit Link Chain Heal Boost"] = {
60167,
},
["Potenciar Escudo de relámpagos"] = {
60168,
},
["Aceleración de celeridad de Aluvión"] = {
60169,
},
["Corruption Triggers Crit"] = {
60170,
},
["Bonus de espíritu de Transfusión de vida"] = {
60172,
},
["Más daño de Embate con escudo"] = {
60173,
},
["Más daño de Golpe mortal y Sed de sangre"] = {
60174,
},
["Duración de Muro de escudo"] = {
60175,
},
["Reducción de coste de sangrado"] = {
60176,
},
["Hambre de sangre"] = {
60177,
},
["Teletransportar atacantes"] = {
60178,
},
["Resuelto"] = {
60180,
234793,
431868,
},
["Corriente Arcana"] = {
60181,
60204,
},
["Furia elemental"] = {
60188,
172869,
343190,
1249539,
},
["Estandarte, lateral, Alianza"] = {
60189,
},
["Ver Invisibilidad"] = {
60194,
60197,
},
["Glifo de no-muerte rúnica"] = {
60201,
},
["Ally Air Dropoff Kill Credit"] = {
60208,
},
["Reducción de duración de Silencio"] = {
60209,
},
["Control de la Plaga"] = {
60212,
60231,
},
["Invocar transporte de la Alianza"] = {
60213,
},
["Sello del Panteón"] = {
60214,
},
["Talismán de Lavanthor"] = {
60215,
},
["Esencia de delicadez"] = {
60218,
60221,
},
["Portal: <Any>"] = {
60223,
},
["Abriendo portales de la Legión"] = {
60224,
60298,
},
["Toy - Race Car Speed Aura"] = {
60225,
60228,
60230,
60232,
60237,
60238,
},
["Grandeza"] = {
60235,
68130,
},
["Golpe de emboscador gárgola"] = {
60239,
},
["Naipe de la Luna Negra: Ilusión"] = {
60242,
},
["Loro de sangre Despawn"] = {
60243,
},
["Loro de sangre Despawn Aura"] = {
60244,
},
["Baraja de Prismas"] = {
60245,
},
["Baraja de Nobles"] = {
60255,
},
["Recoger muestra"] = {
60256,
187598,
187663,
302005,
},
["Runa de repulsión"] = {
60258,
},
["Baraja de Caos"] = {
60265,
},
["Baraja de No-muertos"] = {
60276,
},
["Portal mundial de la Legión"] = {
60284,
},
["Portal Collapse"] = {
60285,
},
["Código del defensor"] = {
60286,
},
["Disparo de francotirador"] = {
60288,
65951,
88570,
103621,
103866,
104024,
104384,
104682,
178634,
178640,
203155,
348320,
348321,
},
["Aura de Varimathras"] = {
60289,
},
["Volazj Whisper: Aggro"] = {
60291,
},
["Volazj Whisper: Insanity"] = {
60292,
},
["Volazj Whisper: Slay 01"] = {
60293,
},
["Volazj Whisper: Slay 02"] = {
60294,
},
["Volazj Whisper: Slay 03"] = {
60295,
},
["Volazj Whisper: Death 01"] = {
60296,
},
["Volazj Whisper: Death 02"] = {
60297,
},
["Fragmento de incisivo"] = {
60299,
},
["Piedra de afilar de meteorito"] = {
60301,
60302,
},
["Copy of Green Channeling"] = {
60303,
},
["Combinar esencias"] = {
60304,
381273,
},
["Corazón de un dragón"] = {
60305,
},
["Vestigio de Haldor"] = {
60306,
60307,
},
["Canalizar almas"] = {
60309,
},
["Lanzar masa aviesa"] = {
60310,
},
["Discernimiento oscuro"] = {
60311,
},
["Furia de los cinco grupos"] = {
60313,
60314,
},
["Northrend Non-Heroic Image Channel"] = {
60315,
},
["Northrend Heroic Image Channel"] = {
60316,
},
["Sello de Edward el Extraño"] = {
60317,
},
["Perspicacia de Edward"] = {
60318,
},
["Marca de Norgannon"] = {
60319,
256827,
},
["Pergamino de regreso II"] = {
60336,
},
["Pergamino de regreso III"] = {
60337,
},
["Airship Shield Recently Hit, small"] = {
60339,
},
["Golpes letales"] = {
60341,
1265932,
},
["Defensa poderosa"] = {
60343,
},
["Pensamientos poderosos"] = {
60347,
},
["Transmutar: titanio"] = {
60350,
},
["Mirror Image Forcecast"] = {
60351,
},
["Acciones de piloto"] = {
60353,
},
["Elixir de Precisión"] = {
60354,
},
["Elixir de Golpes mortales"] = {
60355,
},
["Elixir de Defensa poderosa"] = {
60356,
},
["Elixir de intelecto poderoso"] = {
60357,
},
["Elixir de Perforar armadura"] = {
60365,
},
["Elixir de Velocidad relámpago"] = {
60366,
},
["Elixir de Pensamientos poderosos"] = {
60367,
},
["Piedra de alquimista mercúrica"] = {
60396,
},
["Piedra de alquimista indestructible"] = {
60403,
},
["Piedra de alquimista poderosa"] = {
60405,
},
["Corrupción del tiempo"] = {
60422,
60451,
},
["Chopper de mekigeniero"] = {
60424,
60867,
61666,
61667,
114330,
},
["Estado fantasmal"] = {
60426,
195299,
1239978,
},
["Teleport Visual (Legion)"] = {
60427,
},
["Ácido volátil"] = {
60428,
325413,
325415,
325418,
426688,
447471,
},
["Ritual de almas"] = {
60429,
1289045,
1289051,
1289056,
1289068,
1292466,
1293196,
1293198,
},
["Tañido siniestro"] = {
60436,
60437,
},
["Zona de llamas azules"] = {
60438,
},
["Sombra de Loatheb"] = {
60439,
},
["Insignia de bandido"] = {
60442,
60443,
},
["¡Perdidos!"] = {
60444,
},
["Lanzar moneda"] = {
60450,
81273,
84309,
84766,
118497,
138170,
145552,
173930,
177475,
238566,
},
["Tirion destroza corazón"] = {
60456,
},
["¡Prueba suerte!"] = {
60458,
60476,
},
["See Cloaked Alliance Peeps"] = {
60462,
},
["See Cloaked Horde Peeps"] = {
60463,
},
["Cloaked Alliance Peeps"] = {
60464,
},
["Cloaked Peeps Visual"] = {
60469,
},
["Escrito sobre fenómenos Arcanos"] = {
60471,
},
["Ascua de forja"] = {
60473,
60479,
},
["Salir del portal"] = {
60474,
},
["Marca del prisionero de guerra"] = {
60480,
},
["Cloaked Horde Peeps"] = {
60481,
},
["Péndulo de corrientes telúricas"] = {
60482,
60483,
},
["Explosión de corazón"] = {
60484,
},
["Ilustración del Alma de dragón"] = {
60485,
60486,
},
["Extracto de poder de nigromante"] = {
60487,
60488,
},
["Trabajo de pintura de la Horda"] = {
60489,
},
["Abrazo de la araña"] = {
60490,
60492,
},
["Trabajo de pintura de la Alianza"] = {
60491,
},
["Maldición de muerte"] = {
60493,
60494,
283552,
283554,
},
["Lanzar cabeza de Putress"] = {
60496,
61219,
},
["Cabeza de Putress aislada"] = {
60497,
60498,
},
["Agonía del cultor caído"] = {
60504,
},
["Furia del cultor caído"] = {
60505,
},
["Sangre del cultor caído"] = {
60506,
},
["Fuerza de Wrynn"] = {
60509,
60964,
73762,
73824,
73825,
73826,
73827,
73828,
},
["Conservador de almas"] = {
60510,
},
["Teletransporte en masa superior"] = {
60516,
61225,
61239,
82104,
87999,
},
["Dije de divinidad trol"] = {
60517,
},
["Tocado por un trol"] = {
60518,
},
["Chispa de vida"] = {
60519,
60520,
142676,
142694,
142695,
144876,
396306,
},
["Dije alado"] = {
60521,
},
["Alexstrasza: susurro"] = {
60522,
},
["Onda expansiva de bomba"] = {
60523,
},
["Figurilla de dragón majestuosa"] = {
60524,
60525,
},
["Cristales de hielo vivos"] = {
60526,
},
["Flujo de esencia"] = {
60527,
},
["Vara de succión"] = {
60528,
},
["Talismán de previsión"] = {
60529,
60530,
},
["Crear materia oscura"] = {
60531,
},
["Efectos de Explosión de corazón"] = {
60532,
},
["Sujetarse"] = {
60533,
},
["Furia del Rey Exánime"] = {
60536,
},
["Alma de los muertos"] = {
60537,
60538,
},
["Sapphiron Achievement Check"] = {
60539,
},
["Apretón encadenado"] = {
60540,
151990,
151991,
152000,
152024,
},
["Muerte instantánea de zelote seleccionado"] = {
60541,
},
["Venganza de Koltira"] = {
60545,
},
["Rayo de invocar a mensajero oscuro"] = {
60561,
},
["Invocar a mensajero oscuro"] = {
60563,
},
["Summoning Stone Force Cast"] = {
60578,
},
["Summon Bunny"] = {
60579,
153766,
158465,
159082,
247290,
295023,
344206,
},
["Bajo encantamiento"] = {
60580,
303631,
303632,
1292195,
},
["Portal Effect: Shadow Vault Escape"] = {
60585,
},
["Estocada con lanza vengativa"] = {
60586,
},
["Golpe fatal"] = {
60587,
60881,
138334,
142990,
1259197,
1265090,
},
["Añublo corruptor"] = {
60588,
},
["Recently Impaled Marker"] = {
60592,
},
["Recently Impaled Marker Clear"] = {
60594,
},
["Battle at Valhalas: Thane Banahogg's Leap Effect"] = {
60595,
},
["Low Health Trigger"] = {
60596,
},
["Brann Achivement FAIL!"] = {
60598,
},
["Brazales de escamas de escarcha"] = {
60599,
},
["Casco de escamas de escarcha"] = {
60600,
},
["Leotardos de escamas de escarcha oscuros"] = {
60601,
},
["Arthas 1"] = {
60602,
},
["Eyectar pasajero 1"] = {
60603,
64629,
68183,
77946,
80743,
105372,
125681,
130861,
259104,
452050,
1218980,
},
["Coraza de escamas de escarcha oscura"] = {
60604,
},
["Apisonadragones"] = {
60605,
},
["Guardamuñecas de contrahielo"] = {
60607,
},
["Yelmo de contrahielo"] = {
60608,
},
["Leotardos de contrahielo oscuros"] = {
60611,
},
["Dalaran - Sewer Arena - Team Green Death Aura"] = {
60612,
},
["Coselete de contrahielo oscuro"] = {
60613,
},
["Dalaran - Sewer Arena - Team Gold Death Aura"] = {
60614,
},
["Aplastabichos"] = {
60620,
},
["Potencia superior"] = {
60621,
},
["Brazales nerubianos"] = {
60622,
},
["Yelmo nerubiano"] = {
60624,
},
["Dalaran - Sewer Arena - Death Auras Maxed Out"] = {
60625,
},
["Golpe necrótico"] = {
60626,
70659,
71951,
73975,
115803,
223829,
233408,
246248,
352848,
},
["Leotardos nerubianos oscuros"] = {
60627,
},
["Pechera nerubiana oscura"] = {
60629,
},
["Caminahielos escamados"] = {
60630,
},
["Capa de Vientos violentos"] = {
60631,
},
["Capa de asediador de hielo"] = {
60637,
},
["Venganza del crepúsculo"] = {
60639,
},
["Manteo de pellejo nerubiano durable"] = {
60640,
},
["Bolsa de bolsillos infinitos"] = {
60643,
},
["Golpe de muerte"] = {
60644,
},
["Coraza de navajazo"] = {
60649,
},
["Sello de titanio de Dalaran"] = {
60650,
},
["Bufas virulentas"] = {
60651,
},
["Brazales aterraáguilas"] = {
60652,
},
["Cancelar aura de Montar sobre vehículo"] = {
60654,
},
["Caperuza de choque nocturno"] = {
60655,
},
["Faja de choque nocturno"] = {
60658,
},
["Leotardos de golpes viscerales"] = {
60660,
},
["Guanteletes de espuma de mar"] = {
60665,
},
["Escarpines de jormescama"] = {
60666,
},
["Triturador"] = {
60668,
188235,
375420,
445861,
},
["Coraza Escama Salvaje"] = {
60669,
},
["Bufas de cuerno puro"] = {
60671,
},
["Icecrown Bomber. Airship Shield, on self"] = {
60674,
},
["Mordedura de peste"] = {
60678,
90789,
182888,
197358,
236810,
319370,
},
["Crear tesis"] = {
60679,
60680,
60681,
},
["Ráfaga hedionda"] = {
60684,
},
["Masacre"] = {
60691,
82848,
206315,
281001,
320013,
320455,
320456,
323785,
330049,
330068,
330077,
330089,
330116,
330137,
330138,
330263,
333111,
336163,
336164,
339326,
},
["Estadísticas potentes"] = {
60692,
60694,
},
["Máscara facial de eviscerador"] = {
60697,
},
["Hombreras de eviscerador"] = {
60702,
},
["Coselete de eviscerador"] = {
60703,
},
["Ataduras de eviscerador"] = {
60704,
},
["Guanteletes de eviscerador"] = {
60705,
},
["Guardarrenes de eviscerador"] = {
60706,
},
["Potencia excelente"] = {
60707,
},
["Debilitar armadura"] = {
60708,
},
["MOTI, Redux: Past You's Whisper to Controller - Random"] = {
60709,
},
["Musleras de eviscerador"] = {
60711,
},
["Botines de eviscerador"] = {
60712,
},
["Visual: Grab On"] = {
60713,
},
["Poder con hechizos poderoso"] = {
60714,
},
["Protegecabezas encapotado"] = {
60715,
},
["Bufas encapotadas"] = {
60716,
},
["Coselete encapotado"] = {
60718,
},
["Brazales encapotados"] = {
60720,
},
["Manijas encapotadas"] = {
60721,
},
["Cinturón encapotado"] = {
60723,
},
["Leotardos encapotados"] = {
60725,
},
["Botas encapotadas"] = {
60727,
},
["Yelmo Flechapresta"] = {
60728,
},
["Guardahombros Flechapresta"] = {
60729,
},
["Camisote Flechapresta"] = {
60730,
},
["Brazales Flechapresta"] = {
60731,
},
["Guanteletes Flechapresta"] = {
60732,
},
["Cinturón Flechapresta"] = {
60734,
},
["Leotardos Flechapresta"] = {
60735,
},
["Botas Flechapresta"] = {
60737,
},
["Corona de Tormentero"] = {
60743,
},
["Sobrehombros de Tormentero"] = {
60746,
},
["Camisote de Tormentero"] = {
60747,
},
["Guardamuñecas de Tormentero"] = {
60748,
},
["Puños de Tormentero"] = {
60749,
},
["Cinturón de Tormentero"] = {
60750,
},
["Musleras de Tormentero"] = {
60751,
},
["Apisonadoras de Tormentero"] = {
60752,
},
["Send hate to unit"] = {
60753,
},
["Musleras de mutilación gigante"] = {
60754,
},
["Brazales de mutilación gigante"] = {
60755,
},
["Coraza del aparecido"] = {
60756,
},
["Botas del aparecido"] = {
60757,
},
["Bufas de tejido de trol"] = {
60758,
},
["Faja de tejido de trol"] = {
60759,
},
["Musleras dadoras de tierra"] = {
60760,
},
["Botas dadoras de tierra"] = {
60761,
},
["Poder con hechizos excelente"] = {
60767,
},
["Saltar al sur"] = {
60783,
},
["Rescue Craft - Pick up Fallen Pilot"] = {
60784,
60817,
},
["Board Rescue Craft"] = {
60785,
},
["MOTI, Redux: Force Cast to Player of Summon Past You"] = {
60790,
},
["MOTI, Redux: Summon Past You"] = {
60791,
},
["Salto hacia atrás"] = {
60793,
133256,
},
["Cloaked Peeps Visual Aura"] = {
60796,
},
["Velocidad de mono"] = {
60798,
},
["Invocar equipo de rescate de la Alianza"] = {
60801,
},
["Machaque de mandíbula"] = {
60802,
90908,
},
["Eyectar de nave, Alianza"] = {
60805,
},
["MOTI, Redux: Past You's Whisper to Controller - Nozdormu"] = {
60807,
},
["Boarded Rescue Craft"] = {
60809,
},
["Visual: Thrust Spear"] = {
60810,
},
["MOTI, Redux: Past You's Whisper to Controller - Farewell"] = {
60811,
},
["MOTI, Redux: Past You's Despawn Timer"] = {
60812,
},
["WGA Phase"] = {
60815,
},
["Eyectar pasajero de nave"] = {
60816,
},
["Crear restos de Alumeth"] = {
60820,
60822,
60823,
60824,
},
["Ligado al alma"] = {
60830,
1289798,
1289802,
1295456,
1309987,
1309995,
1312663,
1313196,
1313204,
},
["Restos de Alumeth"] = {
60831,
},
["Gorila de cuerda de juguete"] = {
60832,
},
["Fragor de sombra"] = {
60833,
60835,
60848,
60849,
62659,
62660,
63277,
63721,
63722,
65269,
75902,
75903,
79056,
79117,
79118,
82755,
82756,
122744,
122753,
128203,
128205,
129132,
134251,
134260,
138862,
138863,
139312,
139351,
139353,
158819,
158821,
179524,
179525,
179527,
183164,
183165,
185046,
185047,
185048,
185059,
190817,
190819,
197783,
199915,
199916,
199917,
199918,
201120,
201121,
201920,
224177,
227383,
227384,
233217,
236445,
236790,
236792,
236806,
236807,
240015,
240017,
242633,
242635,
242636,
244974,
260306,
260308,
260310,
260311,
260313,
262903,
262904,
263108,
263109,
263110,
275410,
277233,
277235,
277540,
277545,
277584,
277585,
277586,
284411,
284412,
288894,
288896,
288897,
288898,
293776,
293777,
294220,
294221,
294224,
296972,
296974,
296975,
308466,
308467,
310124,
312682,
312683,
312684,
312687,
312688,
314754,
314755,
314759,
329606,
361441,
361987,
425364,
1240715,
1240716,
1240719,
1240728,
1240729,
1240731,
1256530,
1256533,
1259126,
},
["Ping Alumeth Summon Bunny"] = {
60834,
},
["Reset Alumeth Bunny"] = {
60836,
},
["Corredor de cobre de confianza"] = {
60838,
},
["Mystery of the Infinite: Hourglass of Eternity Dies"] = {
60839,
},
["Mystery of the Infinite: Hourglass of Eternity Dies - Quest Fails"] = {
60840,
},
["Exponer armadura"] = {
60842,
158686,
1214733,
},
["Invocar equipo de rescate de la Horda"] = {
60843,
},
["Eyectar de nave, Horda"] = {
60844,
},
["Vial corrosivo"] = {
60846,
313108,
},
["Airship Explodes Sequence"] = {
60852,
},
["Airship Explodes"] = {
60853,
},
["Airship Explodes, BIG"] = {
60855,
},
["Torreta de cohete TF explosivo"] = {
60856,
},
["Drain Soul Visual"] = {
60857,
},
["Airship Explodes, HUGE"] = {
60860,
},
["Airship Explodes with fireball"] = {
60861,
},
["Fly State Visual"] = {
60865,
},
["Embate potente"] = {
60868,
212337,
},
["Golpe aporreador"] = {
60870,
76716,
},
["4000 de Nesingwary"] = {
60874,
},
["Púa dentada"] = {
60876,
205627,
208790,
208796,
212881,
},
["WGA Detect Invis"] = {
60877,
},
["WGA Invis"] = {
60878,
},
["Cosmetic Enchant Cast"] = {
60888,
},
["Disparo de llamas"] = {
60890,
142449,
468128,
},
["Investigación de alquimia de Rasganorte"] = {
60893,
},
["Portal Effect: Naz'anak Exit"] = {
60905,
},
["[DND] Dalaran - Shop Keeper Greeting"] = {
60909,
60912,
60913,
60917,
61354,
},
["Salida terminada"] = {
60918,
},
["Lluvia de rocas"] = {
60919,
60923,
82738,
},
["Player Finished Sortie (DND)"] = {
60920,
},
["Generic Quest Invisibility 3"] = {
60921,
},
["Generic Quest Invisibility Detection 3"] = {
60922,
},
["Preaviso de Aura necrótica"] = {
60929,
},
["Abrasar"] = {
60935,
194437,
195332,
219589,
219594,
238150,
},
["Estandarte de Abrasar"] = {
60938,
},
["Icecrown Airship - H - Attack - 02b Cannon Explosion, Shield"] = {
60942,
},
["WGA Invis Portal"] = {
60943,
},
["Aura de Disparo de francotirador"] = {
60948,
},
["Cosmetic Fire Cast"] = {
60958,
},
["¡Salta!"] = {
60959,
},
["Quest Credit - Bombardment Infantry"] = {
60961,
},
["Montar en cañón de torre"] = {
60962,
},
["See Quest Brann Bronzebeard (TOI)"] = {
60963,
},
["Quest Credit to Player - Bombardment Infantry"] = {
60965,
},
["Montar en vehículo de Conquista del Invierno"] = {
60968,
},
["Alfombra voladora"] = {
60969,
61451,
},
["Alfombra voladora magnífica"] = {
60971,
61309,
},
["Quest Credit - Bombardment Captain"] = {
60972,
},
["Quest Credit to Player - Bombardment Captain"] = {
60973,
},
["Nube agorera"] = {
60977,
60978,
60984,
},
["Quest Credit - Bombardment Gargoyle"] = {
60979,
},
["Quest Credit - Bombardment Frost Wyrm"] = {
60980,
},
["Quest Credit to Player - Bombardment Gargoyle"] = {
60981,
},
["Quest Credit to Player - Bombardment Frost Wyrm"] = {
60982,
},
["Bengala brillante"] = {
60983,
},
["Relámpagos oscuros"] = {
60985,
223939,
223944,
223946,
},
["Medallón de Heroísmo"] = {
60986,
},
["Invocar nube agorera"] = {
60987,
},
["Pretina glacial"] = {
60990,
},
["Toga glacial"] = {
60993,
},
["Zapatillas glaciales"] = {
60994,
},
["Jubón polar"] = {
60996,
},
["Cordón polar"] = {
60997,
},
["Botas polares"] = {
60998,
},
["Coselete de escamas heladas"] = {
60999,
},
["Cinturón de escamas heladas"] = {
61000,
},
["Player Summon Bunny 01"] = {
61001,
},
["Botas de escamas heladas"] = {
61002,
},
["Llave del Iris de enfoque"] = {
61003,
},
["Llave heroica del Iris de enfoque"] = {
61004,
},
["Summon PC Bunny 01"] = {
61007,
},
["Coselete Deliriohelado"] = {
61008,
},
["Faja Deliriohelado"] = {
61009,
},
["Botines Deliriohelado"] = {
61010,
},
["Aura de resplandor mejorada"] = {
61011,
},
["Iris abierto"] = {
61012,
},
["Potenciar hojarruna"] = {
61015,
336894,
},
["Hojarruna potenciada"] = {
61016,
},
["Player Summon Bunny 02"] = {
61018,
},
["Corredor de cobre de gasolina"] = {
61021,
},
["Corredor de cobre pesado"] = {
61022,
},
["Alexstrasza's Gift Visual"] = {
61023,
},
["Summon PC Bunny 02"] = {
61026,
},
["Icecrown Airship - H - Attack - Cannon Ball Drop"] = {
61027,
},
["Alexstrasza's Gift Beam"] = {
61028,
},
["Camera Shake - Tremor (Short)"] = {
61029,
},
["Conjunto de trenes de juguete"] = {
61031,
61551,
},
["Rueda de queso añejo de Dalaran envejecido"] = {
61033,
},
["Create Aged Dalaran Sharp"] = {
61034,
},
["Rueda de queso curado de Dalaran"] = {
61035,
},
["Crear queso curado de Dalaran"] = {
61036,
},
["Pan de Dalaran fresco"] = {
61038,
},
["Crear rebanada de pan de Dalaran fresco"] = {
61039,
},
["Dedos de los Malditos"] = {
61040,
},
["Puño brutal"] = {
61041,
},
["Embate mortal"] = {
61042,
1285974,
},
["El levantamiento de Sindragosa"] = {
61043,
},
["Botella de vino tinto de Dalaran"] = {
61045,
},
["Crear copa de vino tinto de Dalaran"] = {
61046,
},
["Botella de vino blanco de Dalaran"] = {
61047,
},
["Crear copa de vino blanco de Dalaran"] = {
61048,
},
["Botella de vino tinto de Dalaran de crianza"] = {
61050,
},
["Crear copa de vino tinto de Dalaran de crianza"] = {
61051,
},
["Tonel de vino blanco de Dalaran"] = {
61052,
},
["Tonel de vino tinto de Dalaran"] = {
61053,
},
["Aura de zona de El Ojo de la Eternidad"] = {
61054,
},
["Invocar arañas osarias"] = {
61055,
61056,
},
["Tonel de vino tinto de Dalaran de crianza"] = {
61057,
},
["Botella de gran vino tinto de Dalaran"] = {
61063,
},
["Crear copa de gran vino tinto de Dalaran"] = {
61064,
},
["Tonel de gran vino tinto de Dalaran"] = {
61067,
},
["Puntapié pútrido"] = {
61080,
},
["Espíritus de los condenados"] = {
61082,
126420,
},
["Arthas 1 Forcecast"] = {
61083,
},
["Invocar hojarruna bailarina"] = {
61086,
},
["Horda de zombis"] = {
61088,
61089,
61098,
61099,
},
["Luchar contra el fuego"] = {
61093,
},
["Deflagración de peste"] = {
61095,
73079,
78367,
194425,
},
["Encarnación"] = {
61097,
61108,
117679,
421830,
421831,
431905,
},
["Muertes confirmadas"] = {
61100,
},
["Corazón perforado"] = {
61101,
},
["Mecanopatada"] = {
61110,
65071,
133169,
},
["Pierced Heart Dummy"] = {
61113,
},
["Arthas Despawn"] = {
61114,
},
["Planchazo"] = {
61115,
125384,
130677,
131089,
146450,
146458,
256500,
256502,
},
["Inscripción del hacha de maestro"] = {
61117,
},
["Inscripción del risco de maestro"] = {
61118,
},
["Inscripción del pináculo de maestro"] = {
61119,
},
["Inscripción de la tormenta de maestro"] = {
61120,
},
["Desaparición de Brann"] = {
61121,
},
["Ingerir"] = {
61123,
61124,
},
["Aliento de añublo"] = {
61125,
332646,
},
["Explosión de añublo"] = {
61126,
},
["Muertes informadas"] = {
61127,
},
["Caperuza de cultor"] = {
61131,
},
["Puntapié"] = {
61133,
222476,
223396,
255996,
256624,
257056,
427667,
427669,
427671,
466665,
1214096,
1214120,
1214122,
1218370,
1224287,
1224289,
1235283,
1248683,
1294785,
1294795,
1294796,
1294878,
1302101,
1302102,
},
["Golpe cortante enloquecido"] = {
61143,
},
["Lluvia ámbar"] = {
61145,
61147,
61149,
61150,
61153,
},
["Summon Airship, Long"] = {
61151,
61152,
},
["Crear marca de honor de la Playa de los Ancestros (perdedor)"] = {
61159,
},
["Crear marca de honor de la Playa de los Ancestros (ganador)"] = {
61160,
},
["Golpe sepultador"] = {
61162,
},
["Icefang Prep Aura"] = {
61169,
},
["Ardiente"] = {
61171,
70087,
72839,
86426,
98950,
99029,
150642,
151794,
152603,
155408,
155441,
155442,
155444,
160719,
162977,
164331,
167398,
192382,
193209,
193210,
195188,
240191,
240262,
241094,
288951,
334383,
345459,
352590,
372459,
372713,
374971,
389896,
430019,
435609,
435620,
443528,
453487,
463914,
472326,
473532,
474115,
1226048,
1301417,
},
["Extinguir fuego"] = {
61172,
78369,
115882,
119443,
},
["Intento de extinguir fuego"] = {
61173,
},
["Escurrir"] = {
61174,
191556,
191557,
214548,
214549,
214550,
229142,
229144,
229148,
230040,
230041,
230042,
230043,
283275,
360868,
},
["Bombardero asesinado"] = {
61176,
},
["Periodic Proto-Landing Z"] = {
61179,
},
["Begin Approach Z"] = {
61180,
},
["Sobrecarga de añublo"] = {
61181,
},
["Repulsión"] = {
61182,
206860,
214022,
216682,
217808,
324518,
324601,
324706,
326219,
326254,
328590,
439527,
1287986,
},
["Ráfaga de velocidad - permanente"] = {
61183,
},
["Mordedura helada"] = {
61185,
61186,
},
["Stun (Permanent)"] = {
61204,
74653,
157416,
},
["Tiempo de reutilización: criatura especial 1 (7 s)"] = {
61207,
},
["Fjorn's Anvil - Quest Invisibility 3"] = {
61208,
},
["Fjorn's Anvil - See Quest Invisibility 3"] = {
61209,
},
["Agro del disco de alineación"] = {
61210,
},
["Chillido de hielo"] = {
61211,
61881,
},
["Complete Strand of the Ancients Daily Quest"] = {
61213,
},
["Snorri Casts - See Quest Invisibility 3"] = {
61218,
},
["Snorri See Invis Delay"] = {
61226,
},
["Grifo nevado acorazado"] = {
61229,
},
["Jinete del viento azul acorazado"] = {
61230,
},
["Portal Opened Visual"] = {
61236,
},
["Invocar garfacielo del Reposo del Dragón"] = {
61240,
},
["Periódico de Paseo en garfacielo del Reposo del Dragón"] = {
61244,
},
["Paseo en garfacielo del Reposo del Dragón"] = {
61245,
},
["Poción de sanación intravenosa"] = {
61247,
61263,
},
["Poder de Tenebron"] = {
61248,
},
["Reducción de tiempo de reutilización de Estrangular"] = {
61250,
},
["Poder de Vesperon"] = {
61251,
},
["Daño de Amputar"] = {
61252,
},
["En un bombardero"] = {
61253,
},
["Voluntad de Sartharion"] = {
61254,
},
["Reducción de tiempo de reutilización de Trampa"] = {
61255,
},
["Regeneración de enfoque aumentada"] = {
61256,
},
["Devolución de poder rúnico al frenar/enraizar"] = {
61257,
},
["Devolución rúnica"] = {
61258,
},
["Quest Credit to Player - War Machine"] = {
61259,
},
["Regeneración de salud intravenosa"] = {
61267,
},
["War Machine Explodes Sequence"] = {
61270,
},
["Arcanum de Gladiador indómito"] = {
61271,
},
["Némesis de Alto Señor"] = {
61280,
},
["Órdenes de vuelo"] = {
61281,
},
["¡Misión cumplida!"] = {
61282,
},
["Bajar genérico/Cancelar cambio de forma"] = {
61286,
105381,
},
["Scriptcast Drake-Summon"] = {
61287,
},
["Escoba prestada"] = {
61289,
},
["[DND] Has a Borrowed Broom"] = {
61292,
},
["Protodraco verde"] = {
61294,
},
["[DND] Dalaran Intellect"] = {
61296,
},
["NPC Cloak"] = {
61297,
68604,
},
["Descubrir"] = {
61298,
68608,
},
["Tiempo de reutilización global"] = {
61304,
337502,
},
["Distintivo de mención del Kirin Tor"] = {
61306,
},
["Distintivo de mención del Reposo del Dragón"] = {
61308,
},
["Distintivo de mención de la Cruzada Argenta"] = {
61311,
},
["Distintivo de mención de la Espada de Ébano"] = {
61312,
420223,
},
["Cargador de cohete de emergencia"] = {
61313,
},
["Quest Credit 8346"] = {
61314,
},
["Golpe con Ráfaga de lava aumentado"] = {
61318,
},
["Jokkum Scriptcast"] = {
61319,
},
["Generic Quest Invisibility Detection 1 ON TARGET"] = {
61320,
},
["Objeto: sanación de Choque Sagrado aumentada"] = {
61322,
},
["Daño de escudo del honrado"] = {
61323,
},
["Ráfaga de lava aumentada"] = {
61325,
},
["Forcecast Brann Phase Removal"] = {
61327,
},
["Potencia de combate"] = {
61329,
},
["Chispa de yelmo gigantesco"] = {
61333,
},
["Chispa de yelmo extragrande"] = {
61334,
},
["Disenchant Visual"] = {
61335,
88962,
},
["Brebaje de Corazón Frenético"] = {
61340,
},
["Inside Cloak Dome 2 (DND)"] = {
61342,
},
["Dominar"] = {
61343,
133774,
351758,
387606,
395102,
396275,
1252846,
1252848,
1252860,
1252861,
1260216,
1260217,
1273084,
1273085,
1273086,
1281780,
1281783,
},
["Dominado"] = {
61344,
165225,
165230,
248597,
278985,
280840,
338300,
360371,
360659,
361333,
364481,
364577,
364912,
470350,
470814,
},
["Forcecast World Phase 2"] = {
61347,
},
["Prole de estornino"] = {
61348,
},
["Prole de estornino blanca"] = {
61349,
},
["Cría de protodraco"] = {
61350,
},
["Prole de cobra"] = {
61351,
},
["A veces tus críticos sanan"] = {
61356,
},
["Pengu"] = {
61357,
},
["Infra-green Vision, Visual Only (DND)"] = {
61358,
},
["Teletransporte a la Cámara de Relámpagos"] = {
61361,
},
["Crear esquirla de siemprescarcha"] = {
61363,
},
["[DND] Smoke Trail"] = {
61364,
},
["Infra-green Turbine (DND)"] = {
61366,
},
["Waiting for Airship, Visual"] = {
61372,
},
["Bomber Granted (DND)"] = {
61373,
},
["Waiting for Airship, Horde, Self (DND)"] = {
61377,
},
["[DND] Dalaran - Book_Dwarf_01 Visual"] = {
61378,
},
["Machaque cargado"] = {
61380,
209495,
224570,
297254,
297256,
297430,
400777,
405825,
408403,
},
["Estado de misil de hielo"] = {
61392,
},
["See Hodir's Spear Primer"] = {
61395,
},
["[DND] Dalaran - Book Return"] = {
61397,
},
["Wear Winter Veil Hat, Green (DND)"] = {
61398,
},
["Wear Winter Veil Hat, Red (DND)"] = {
61399,
},
["Wear Winter Veil Hat, Red, Self (DND)"] = {
61400,
},
["Wear Winter Veil Hat, Green, Self (DND)"] = {
61401,
},
["[DND] Dalaran - Book_Human_01 Visual"] = {
61403,
},
["[DND] Dalaran - Book_Human_03 Visual"] = {
61404,
},
["[DND] Dalaran - Book_Human_04 Visual"] = {
61405,
},
["[DND] Dalaran - Book_Troll_02 Visual"] = {
61406,
},
["Enseñar facultad"] = {
61414,
},
["Cascada de pétalos de ébano"] = {
61415,
},
["Matar vigías"] = {
61416,
},
["Efecto de portal: El Salón Púrpura"] = {
61419,
134619,
},
["Efecto de portal: La Ciudadela Violeta"] = {
61420,
},
["Fundición"] = {
61422,
88424,
252713,
312692,
332413,
450297,
450308,
450318,
1253079,
},
["Paseo en mamut"] = {
61423,
122730,
},
["Mamut de tundra de viajero"] = {
61424,
61425,
61447,
},
["Espíritu infinito"] = {
61426,
},
["Velocidad infinita"] = {
61427,
247108,
247110,
},
["Poder infinito"] = {
61428,
139189,
342370,
1232454,
1250552,
1250717,
1250750,
1250751,
1250753,
1250757,
1250760,
1252790,
1257586,
},
["[DND] Dalaran - Pet Despawn"] = {
61430,
},
["[DND] Dalaran - No Pets Aura"] = {
61431,
},
["[DND] Dalaran - Pet Despawn Delay Aura"] = {
61432,
},
["Latido de Nass"] = {
61438,
},
["Pedir a Hakmud que se vaya"] = {
61440,
},
["Pedir a Gnimo que se vaya"] = {
61441,
},
["Pedir a Drix que se vaya"] = {
61449,
},
["Pedir a Mojodishu que se vaya"] = {
61450,
},
["Zombi muere"] = {
61454,
},
["Evil Teleport Visual Only"] = {
61456,
100927,
},
["Familiar del Kirin Tor"] = {
61457,
61472,
61478,
61479,
61486,
},
["Saurfang Slow Down (DND)"] = {
61458,
},
["Gran mamut de guerra negro"] = {
61465,
61466,
61467,
},
["Mira refractaria de corte de diamante"] = {
61468,
61471,
},
["ZP - Effects - Dispel Mechanics (DND)"] = {
61473,
},
["Resistencia a la Escarcha aumentada 20"] = {
61477,
},
["Tatjana Dummy"] = {
61484,
},
["Tirion's Gambit Event Credit"] = {
61487,
},
["Copy of Access Control Console"] = {
61488,
},
["Drakuru Despawn Blightblood"] = {
61492,
},
["[DND] First Aid"] = {
61493,
94355,
},
["I'm a Turret (DND)"] = {
61497,
},
["I'm a Shield (DND)"] = {
61498,
},
["I'm a Launcher (DND)"] = {
61499,
},
["Turbo Vehicle (DND)"] = {
61511,
},
["Jettison Passenger (DND)"] = {
61523,
},
["Teletransportar al acechador"] = {
61524,
61537,
},
["Invocar mascota de Budd"] = {
61544,
},
["Force Cast Budd PET Summon"] = {
61545,
},
["Golpe malintencionado"] = {
61552,
},
["Machaque con alas"] = {
61554,
},
["Enredador cristalino"] = {
61555,
},
["Enredo"] = {
61556,
169192,
169237,
169240,
169247,
169251,
170124,
170126,
170127,
170132,
180836,
180837,
180838,
182591,
269678,
269679,
269680,
269681,
},
["Invocar enredador cristalino"] = {
61564,
},
["Espíritus de los perdidos"] = {
61571,
},
["Estandarte de la Alianza"] = {
61573,
87214,
133808,
134107,
178686,
178691,
178692,
178693,
1246074,
},
["Estandarte de la Horda"] = {
61574,
70535,
79064,
81679,
82259,
86591,
87093,
133801,
134106,
135871,
178685,
178687,
178688,
178689,
193926,
270445,
1246072,
},
["Martillo Furioso"] = {
61575,
61576,
},
["Lightning Marker Visual"] = {
61585,
},
["Lightning Marker Visual Effect"] = {
61586,
},
["Peste viva"] = {
61587,
},
["Arpón llameante"] = {
61588,
},
["Peste hedionda"] = {
61589,
},
["Alma demoníaca"] = {
61595,
449614,
449801,
449811,
450510,
1239715,
},
["[DND] Throw Axe"] = {
61602,
},
["Bombardero de Harry"] = {
61604,
61605,
},
["Marca de sangre"] = {
61606,
61607,
206940,
206945,
224044,
224057,
253553,
305822,
1284503,
1284505,
1284506,
},
["Despejar Tormento del crepúsculo"] = {
61608,
},
["Víbora feroz"] = {
61609,
},
["Al otro lado"] = {
61611,
},
["Invocar tu cadáver"] = {
61612,
},
["Resurrección de Gan'jo"] = {
61613,
},
["Invocar a Tabitha"] = {
61615,
},
["Invocar muerdespalda"] = {
61616,
},
["Resplandor cálido"] = {
61617,
},
["Tentáculos"] = {
61618,
61619,
},
["Corazón sangrante"] = {
61620,
},
["Arthas 2"] = {
61622,
},
["Arthas 3"] = {
61625,
},
["Arthas 2 Forcecast"] = {
61626,
},
["Arthas 3 Forcecast"] = {
61627,
},
["Sincronizar nave con torreta"] = {
61629,
},
["Poder con hechizos aumentado 26"] = {
61633,
},
["Teletransporte a zona"] = {
61637,
},
["Loaner Vehicle Speed"] = {
61646,
},
["[DND] Shoot Bow"] = {
61647,
},
["Aspecto del camaleón"] = {
61648,
210757,
},
["[DND] Dalaran Well Teleport Aura"] = {
61652,
},
["Desaparición de falla"] = {
61665,
},
["Gloria de cruzado"] = {
61671,
},
["Comprobación Z"] = {
61678,
},
["Gran aguante"] = {
61688,
},
["Mirada enfurecedora"] = {
61695,
},
["Arrebatar huevo de Jardín Noble"] = {
61699,
},
["Puntos de honor +150"] = {
61700,
},
["Camino de sigilo"] = {
61704,
},
["Summon Noblegarden Bunny Waypoint"] = {
61706,
},
["Latido de Malmortis"] = {
61707,
},
["Summon Noblegarden Bunny"] = {
61708,
},
["Summon Noblegarden Bunny Aura"] = {
61709,
},
["Summon Noblegarden Bunny Visual"] = {
61710,
},
["Summon Noblegarden Bunny Controller"] = {
61712,
},
["Summon Noblegarden Bunny Shimmer"] = {
61713,
},
["Traje de conejo"] = {
61716,
},
["Rama en flor"] = {
61717,
},
["Poner huevo del Jardín Noble"] = {
61718,
},
["Noblegarden Lay Noblegarden Egg Aura"] = {
61719,
},
["Meditación reciente"] = {
61720,
},
["Nature Portal State"] = {
61722,
},
["Periódico de conejo primaveral"] = {
61723,
},
["Salto de conejo primaveral"] = {
61724,
},
["Conejo primaveral"] = {
61725,
},
["Spring Rabbit Wander"] = {
61726,
},
["Invocar bebé conejo"] = {
61727,
},
["Conejo primaveral enamorado"] = {
61728,
},
["Proc de amenaza"] = {
61732,
61733,
94466,
94467,
},
["Conejito del Jardín Noble"] = {
61734,
227113,
},
["Decepcionado"] = {
61735,
},
["Invocar flores de bebñe conejo"] = {
61736,
},
["Illidan Kill Credit"] = {
61748,
},
["Illidan Kill Credit Master"] = {
61752,
},
["Jump Get Master's Loc"] = {
61753,
},
["Crear fragmento onírico"] = {
61755,
},
["Carnero"] = {
61757,
183922,
213805,
248780,
256228,
},
["Atraer pavo"] = {
61767,
},
["El pavo empieza a arder"] = {
61768,
},
["El pavo arde"] = {
61769,
},
["Summon Plump Turkey Bunny"] = {
61771,
},
["Summon Plump Turkey Bunny Aura"] = {
61772,
},
["Pavo cebado"] = {
61773,
},
["Aumento de alcance de Sentencia"] = {
61776,
},
["Garras guadaña"] = {
61778,
},
["Revenge for the Vargul: Challenge Issued Kill Credit"] = {
61779,
},
["Plumas de pavo"] = {
61781,
},
["Festín con pavo"] = {
61784,
},
["Festín con arándanos"] = {
61785,
},
["Festín con batatas"] = {
61786,
},
["Festín con tarta"] = {
61787,
},
["Festín con relleno"] = {
61788,
},
["Pasa una porción"] = {
61789,
},
["Teletransporte de Skadi"] = {
61790,
},
["Encargado de arándanos"] = {
61793,
},
["Encargado de la tarta"] = {
61794,
},
["Encargado del pavo"] = {
61795,
61796,
},
["Encargado de las batatas"] = {
61797,
},
["Puede comer - Arándanos"] = {
61798,
},
["Puede comer - Bizcocho"] = {
61799,
},
["Puede comer - Relleno"] = {
61800,
},
["Puede comer - Pavo"] = {
61801,
},
["Puede comer - Batatas"] = {
61802,
},
["PBTable onSpawn"] = {
61803,
},
["Un plato de arándanos"] = {
61804,
61833,
},
["Un plato de tarta"] = {
61805,
61838,
},
["Un plato de relleno"] = {
61806,
61836,
},
["Un plato de pavo"] = {
61807,
61835,
},
["Un plato de batatas"] = {
61808,
61837,
},
["A la caza del huevo"] = {
61810,
},
["Dozing Aura Delay"] = {
61812,
},
["Atiborrado con pavo"] = {
61813,
66291,
},
["Adormilándose"] = {
61814,
},
["¡Brota!"] = {
61815,
},
["Culpa mía"] = {
61817,
},
["¡Manacaponeado!"] = {
61819,
61834,
},
["Huevo de colores vivos"] = {
61820,
1216789,
},
["On Plate - Cranberries, Throw Visual"] = {
61821,
},
["On Plate - Turkey, Throw Visual"] = {
61822,
},
["On Plate - Stuffing, Throw Visual"] = {
61823,
},
["On Plate - Sweet Potatoes, Throw Visual"] = {
61824,
},
["On Plate - Pie, Throw Visual"] = {
61825,
},
["On Plate - Eat Visual"] = {
61826,
},
["Rifle the Bodies: Create Magehunter Personal Effects Cover"] = {
61832,
},
["Raciones de arándanos"] = {
61841,
},
["Porción de pavo"] = {
61842,
},
["Raciones de relleno"] = {
61843,
},
["Porción de batatas"] = {
61844,
},
["Porción de tarta"] = {
61845,
},
["El espíritu de compartir"] = {
61849,
},
["Sentar mascota"] = {
61853,
61854,
},
["Osezno de Blizzard"] = {
61855,
},
["Correa de lazo rojo para mascota"] = {
61856,
},
["Correa de Apollo"] = {
61857,
},
["Temple arena 1"] = {
61860,
61861,
},
["Disparar rifle de aire comprimido"] = {
61862,
61866,
61880,
65577,
67532,
67533,
},
["Comprobación de logro"] = {
61863,
72706,
72830,
72888,
94756,
99763,
101091,
124356,
124979,
125625,
125724,
134232,
139051,
139264,
148305,
178604,
356231,
389036,
392312,
451880,
1233487,
1276226,
1280939,
},
["Bola flameante"] = {
61864,
61865,
62697,
66878,
},
["[PH] Squirt Gun"] = {
61868,
},
["Calado"] = {
61870,
76721,
82762,
107801,
171061,
215887,
228013,
228209,
240455,
283779,
296693,
298107,
299152,
387359,
},
["Defend the Tree!: Summon Shade of Shadumbra"] = {
61872,
},
["La primavera, la sangre altera"] = {
61875,
},
["Zarcillos de relámpagos"] = {
61883,
61884,
61886,
61887,
63485,
63486,
76366,
76855,
},
["Residuo Crepuscular"] = {
61885,
},
["Poder sobrecogedor"] = {
61888,
64637,
90551,
133379,
136913,
137553,
139368,
171480,
189540,
189541,
201464,
211836,
211848,
211851,
211856,
211857,
211858,
211859,
211860,
211865,
211866,
211868,
211869,
211934,
245404,
266180,
271705,
271711,
314826,
353242,
389011,
425017,
425018,
425022,
462813,
1228502,
1228506,
1228510,
1270330,
},
["Licuar"] = {
61889,
68392,
98646,
98649,
136479,
265217,
277765,
277986,
321786,
321813,
321814,
321815,
436799,
436800,
440899,
440900,
450518,
452395,
453608,
453609,
},
["Alto voltaje"] = {
61890,
61892,
63498,
63525,
63526,
260890,
338131,
378257,
378258,
461248,
461524,
461525,
1220977,
1220979,
1220985,
},
["Spirit Particles (green - Base)"] = {
61894,
},
["Almeja blanda"] = {
61898,
},
["Reacción a la fuerza 1"] = {
61899,
88235,
},
["Golpe de fusión"] = {
61903,
63493,
},
["Random Aggro Periodic (5 sec)"] = {
61906,
},
["Random Aggro Effect"] = {
61907,
},
["Random Aggro Periodic (10 sec)"] = {
61910,
},
["On Plate - Cranberries, Throw Visual, Bounce"] = {
61925,
},
["On Plate - Pie, Throw Visual, Bounce"] = {
61926,
},
["On Plate - Stuffing, Throw Visual, Bounce"] = {
61927,
},
["On Plate - Turkey, Throw Visual, Bounce"] = {
61928,
},
["On Plate - Sweet Potatoes, Throw Visual, Bounce"] = {
61929,
},
["Visión de pavo"] = {
61931,
},
["Lightning Channel Pre-fight Visual"] = {
61942,
},
["Invocar Congelación apresurada"] = {
61970,
61989,
},
["Permanent Feign Death (Drowned + Stunned)"] = {
61971,
},
["Usar cornucopia"] = {
61972,
},
["Runa de poder"] = {
61973,
61974,
61975,
63513,
64320,
116011,
116014,
162112,
162113,
163299,
163301,
178775,
178776,
183158,
230249,
342130,
342172,
},
["Comprobar estado muerte"] = {
61976,
},
["Vestido elegante"] = {
61980,
403604,
1270171,
},
["Asteroide"] = {
61984,
61985,
},
["Cervatillo"] = {
61991,
},
["Corrupción e Inmolar mejorados (actualizado)"] = {
61992,
},
["Traslación mejorada"] = {
61995,
1244340,
},
["Dracohalcón azul"] = {
61996,
},
["Dracohalcón rojo"] = {
61997,
},
["Levantar a aliado"] = {
61999,
},
["Cuesqui Periódico"] = {
62000,
},
["Cuesqui Pasivo"] = {
62001,
},
["Cuesqui enamorado"] = {
62002,
},
["Black Hole Spawn Visual"] = {
62003,
},
["Corazón roto de Cuesqui"] = {
62004,
},
["Llamapavos"] = {
62012,
},
["Cosmetic - Heartbroken"] = {
62013,
},
["Rastreador de pavos"] = {
62014,
},
["[PH] Kill Counter Visual"] = {
62015,
},
["Cargar orbe"] = {
62016,
},
["Colapso"] = {
62018,
186086,
234142,
248228,
254611,
260218,
260220,
276759,
276764,
276766,
276839,
276850,
276893,
276911,
278125,
278485,
278488,
298160,
298170,
298172,
298173,
298198,
353643,
363408,
363955,
364035,
364038,
365324,
365325,
366309,
366312,
419184,
419185,
419326,
1279087,
1279088,
1279090,
1279091,
1279093,
1279094,
1279096,
1279097,
1279098,
1279099,
1279120,
1288204,
1288205,
1288259,
},
["Runa de invocación"] = {
62019,
62020,
62273,
215189,
236460,
236461,
236468,
236469,
236705,
236773,
},
["[PH] Kill Counter Visual Max"] = {
62021,
},
["Aliento profundo"] = {
62022,
86059,
125030,
282499,
290289,
353759,
357210,
362010,
362019,
367980,
386509,
405814,
406098,
406227,
406229,
406233,
406247,
408570,
408576,
409026,
409675,
413074,
433874,
449647,
459478,
459479,
1236943,
1247728,
},
["Crujir los nudillos"] = {
62023,
},
["Estirar"] = {
62024,
62032,
},
["Prueba de fuerza 4"] = {
62025,
},
["Edificio de prueba de fuerza"] = {
62026,
},
["Canal de prueba de fuerza"] = {
62027,
},
["Fin de prerrequisito de prueba de fuerza"] = {
62028,
},
["¡Pulmones llenos!"] = {
62029,
},
["Aliento petrificante"] = {
62030,
63980,
80942,
164913,
164914,
164949,
164950,
173175,
173176,
176470,
176473,
192269,
192270,
216065,
325030,
325031,
452926,
},
["¡Mudillos chascados!"] = {
62031,
},
["Frío cortante"] = {
62038,
62039,
62188,
136917,
136991,
136992,
137579,
137580,
166057,
334678,
356666,
356667,
356668,
377056,
413330,
413331,
},
["Muñeca de trapo verde diminuta"] = {
62040,
},
["Holiday - Noblegarden Summon Noblegarden Egg Achievement"] = {
62041,
},
["Midsummer - Ahune - DIES, Achievement"] = {
62043,
},
["Tarta de calabaza"] = {
62044,
66036,
},
["Pavo a fuego lento"] = {
62045,
66037,
},
["Crear pavo entero"] = {
62047,
},
["Fatalihalcón Illidari"] = {
62048,
},
["Chatni de arándanos"] = {
62049,
66035,
},
["Relleno de pan de especias"] = {
62050,
66038,
},
["Batata confitada"] = {
62051,
66034,
},
["Elemental de relámpagos pasivo"] = {
62052,
63492,
},
["Piel quebradiza"] = {
62055,
},
["Agarre pétreo"] = {
62056,
62166,
63981,
63985,
64290,
64292,
84593,
377320,
},
["Machaque rúnico"] = {
62057,
62058,
62465,
},
["Aura de montura de vacaciones"] = {
62059,
},
["Montura de vacaciones festiva"] = {
62061,
},
["Montura de vacaciones de la Fiesta de la Cerveza"] = {
62062,
},
["Torre controlada"] = {
62064,
},
["Invocar mula fiel"] = {
62067,
},
["Scare the Guano Out of Them!: Cast Spell 1 On Target's Master"] = {
62068,
},
["Animación de resultado de prueba de fuerza"] = {
62072,
},
["Fuegos artificiales de prueba de fuerza, pequeños"] = {
62074,
},
["Fuegos artificiales de prueba de fuerza, medianos"] = {
62075,
},
["Mula de carga"] = {
62076,
255379,
371978,
},
["Fuegos artificiales de prueba de fuerza, grandes"] = {
62077,
},
["Brazales de ciclón demente"] = {
62081,
},
["Bunny Firework Aura, large"] = {
62082,
},
["Bunny Firework Aura, medium"] = {
62083,
},
["Bunny Firework Aura, small"] = {
62084,
},
["Prueba de fuerza"] = {
62085,
275529,
275531,
275532,
275540,
385008,
385009,
385012,
385013,
},
["Test of Strength, Channel Firework, large"] = {
62086,
},
["Astucia de infiltrado"] = {
62088,
},
["Zapatos lustrosos"] = {
62089,
},
["Crear fardo de hierbas benditas"] = {
62090,
},
["Fardo de hierbas benditas"] = {
62092,
},
["Coaxing the Spirits: Thundris Windweaver's spirit 1"] = {
62094,
},
["Salpicadura de Oráculo"] = {
62103,
},
["Cerbatana de To'kini"] = {
62105,
},
["Arriba la cola: Invocar leopardo de escarcha hembra"] = {
62108,
},
["Arriba la cola: Aura"] = {
62109,
},
["Arriba la cola: Maestro de género"] = {
62110,
},
["Dulce sorpresa"] = {
62112,
},
["Force Foul Bear Carcass Sample"] = {
62113,
},
["Flujo de conocimiento"] = {
62114,
},
["Fuerza de los titanes"] = {
62115,
},
["Arriba la cola: Invocar osa Patahielo"] = {
62116,
},
["Arriba la cola: Invocar leopardo de fuerza"] = {
62117,
},
["Arriba la cola: Invocar oso de fuerza"] = {
62118,
},
["Mano de expiación"] = {
62124,
210487,
221710,
247956,
420095,
},
["Tocar el Cuerno de Furia Elemental"] = {
62125,
},
["Force Cast Horn of Elemental Fury"] = {
62128,
},
["Estrellas"] = {
62134,
},
["Teletrasporte al interior de El Bastión Violeta"] = {
62138,
62139,
},
["Captive Animal: Force Cast from Cage"] = {
62141,
},
["Abrir jaula de animal"] = {
62143,
},
["Captive Animal: Dummy from Player"] = {
62144,
},
["Coaxing the Spirits: Thundris Windweaver's spirit 2"] = {
62145,
},
["Valor impávido"] = {
62146,
},
["Aumenta defensa de Toque helado"] = {
62147,
},
["Coaxing the Spirits: Thundris Windweaver's spirit 3"] = {
62149,
},
["Coaxing the Spirits: Sentinel Elissa Starbreeze's spirit 1"] = {
62150,
},
["Coaxing the Spirits: Sentinel Elissa Starbreeze's spirit 2"] = {
62151,
},
["Coaxing the Spirits: Sentinel Elissa Starbreeze's spirit 3"] = {
62152,
},
["Coaxing the Spirits: Taldan's spirit 1"] = {
62153,
},
["Coaxing the Spirits: Taldan's spirit 2"] = {
62154,
},
["Coaxing the Spirits: Taldan's spirit 3"] = {
62155,
},
["Coaxing the Spirits: Caylais Moonfeather's spirit 1"] = {
62156,
},
["Gárgola piel de piedra"] = {
62157,
333118,
},
["Runa de la gárgola piel de piedra"] = {
62158,
},
["Coaxing the Spirits: Caylais Moonfeather's spirit 2"] = {
62159,
},
["Coaxing the Spirits: Caylais Moonfeather's spirit 3"] = {
62160,
},
["Three Hammers to Break: Villain Aura"] = {
62164,
},
["Validar taxi a Rencor Venenoso"] = {
62167,
},
["Estado del portal de estancia nuevo morado"] = {
62170,
},
["[DND] Darkmoon Cannon Target Area Aura A"] = {
62171,
},
["¡Disparo de cañón!"] = {
62172,
228812,
228815,
},
["¡En el blanco!"] = {
62173,
},
["[DND] Darkmoon Cannon Target Area Aura B"] = {
62174,
},
["¡Buen disparo!"] = {
62175,
},
["Botas de desgarrador del viento"] = {
62176,
},
["Leotardos de desgarrador del viento"] = {
62177,
},
["Darkmoon Cannon Target Area Aura C"] = {
62178,
},
["¡Qué pena de disparo!"] = {
62179,
},
["[DND] Landing Result!"] = {
62180,
},
["Esmoquin de primavera"] = {
62181,
},
["Activar periódico de orbe de relámpagos"] = {
62184,
},
["Activador de Agujero negro"] = {
62185,
},
["Orbe de relámpagos cargado"] = {
62186,
},
["Aterrizaje"] = {
62187,
251089,
375670,
400894,
},
["Invocar agujero negro"] = {
62189,
},
["Call Down the Thunder: Spirit Passenger Aura"] = {
62191,
},
["Cosmetic - Ribbon Trail State Visual"] = {
62192,
101511,
105561,
110643,
120522,
},
["Call Down the Thunder: Spirit Channel"] = {
62193,
},
["Call Down the Thunder: Spirit Explosion"] = {
62194,
},
["Call Down the Thunder: Vortex Bunny Whirlwind"] = {
62197,
},
["Blindaje de titanio"] = {
62201,
62202,
},
["Rayo de sol inestable"] = {
62207,
62211,
62216,
62221,
62243,
62449,
62450,
62866,
62868,
62921,
64088,
},
["Fotosíntesis"] = {
62209,
274902,
278185,
278186,
278188,
},
["Nombre de espejo"] = {
62214,
143241,
143242,
283706,
378145,
389246,
},
["Oleadas de maná"] = {
62215,
},
["Despejar Arco eléctrico"] = {
62222,
},
["Bunny Firework Aura, controller"] = {
62223,
},
["Cuerda de vórtice"] = {
62232,
},
["Explosión de relámpagos inestable"] = {
62238,
},
["Flujo de Hojabrillante"] = {
62239,
62251,
62252,
62262,
},
["Centella solar"] = {
62240,
62920,
64087,
165287,
165288,
1253367,
1254329,
1254330,
1254332,
1281876,
},
["Campo paralizador"] = {
62241,
63540,
},
["Prisma helado"] = {
62242,
},
["Flujo de Hojabrillante CD"] = {
62255,
},
["Protección de titanes"] = {
62257,
},
["Tiempo de reutilización: criatura especial 1 (2 s)"] = {
62258,
},
["Flujo de Hojabrillante CD 2"] = {
62260,
},
["[DND] Tonk Target Tracker"] = {
62264,
},
["Rastreador de objetivos de tonque"] = {
62265,
},
["Trigger 3 Adds"] = {
62266,
},
["Runa de Muerte"] = {
62269,
63490,
},
["Amplificadores de sanación irrompibles"] = {
62271,
},
["Chispa de Raelorasz"] = {
62272,
},
["Escudo de runas"] = {
62274,
62277,
63489,
63967,
},
["Raíces férreas"] = {
62275,
62282,
62283,
62284,
62438,
62439,
62861,
62862,
62929,
62930,
63598,
64229,
},
["Vaina de relámpago"] = {
62276,
},
["Cargador de orbe de relámpagos"] = {
62278,
},
["Participante de diana de tonque"] = {
62280,
},
["Autodestruir objetivo"] = {
62281,
},
["Enjambre de espinas"] = {
62285,
62931,
63239,
63552,
64060,
64071,
64072,
64073,
},
["Alquitrán"] = {
62286,
62287,
111731,
111732,
111733,
111734,
111735,
115613,
377695,
377703,
},
["Alquitrán pasivo"] = {
62288,
},
["Call Down the Thunder: Spirit Channel Effect"] = {
62291,
},
["Machaque cósmico"] = {
62293,
62295,
62301,
62304,
62311,
64596,
64597,
64598,
252630,
252634,
366689,
},
["Spotlight (Red)"] = {
62296,
},
["Furia de Hodir"] = {
62297,
62533,
},
["Ataque de prueba"] = {
62298,
},
["Acelerón de velocidad"] = {
62299,
66720,
80794,
87851,
91381,
91387,
98332,
218778,
283309,
348518,
361593,
370445,
421807,
422826,
464478,
466291,
466427,
1258763,
},
["Estado de visualización de Machaque cósmico"] = {
62300,
},
["Montar sobre vehículo (Scales w/ Gear)"] = {
62309,
62455,
65030,
65031,
},
["Call Down the Thunder: Vortex Beam"] = {
62313,
},
["Cosmetic - Abolish Magic (visual only)"] = {
62314,
},
["Escudo rúnico"] = {
62321,
62529,
227594,
227595,
227596,
227597,
227598,
346057,
346097,
},
["Golpe rúnico"] = {
62322,
},
["Disparo de anzuelo"] = {
62323,
355179,
355282,
355283,
472490,
},
["Arremetida baja"] = {
62326,
},
["Rayos rúnicos"] = {
62327,
62445,
199770,
199823,
},
["Runa de Aliviar"] = {
62328,
62446,
},
["Aura de Disparo de anzuelo"] = {
62336,
},
["Corteza petrificada"] = {
62337,
62379,
62933,
164713,
},
["Barrera rúnica"] = {
62338,
280010,
280132,
287976,
287978,
},
["Pasajero cargado"] = {
62340,
},
["Lanza sónica"] = {
62342,
80555,
},
["Puños de piedra"] = {
62344,
162348,
162349,
456438,
},
["Carrera de vapor"] = {
62346,
62355,
64871,
64872,
67797,
67798,
160194,
160195,
183923,
248783,
},
["Black Hole Target Visual"] = {
62348,
},
["Filete tártaro de huargo"] = {
62350,
},
["Huesos rotos"] = {
62354,
62356,
149537,
157354,
},
["Perseguido"] = {
62374,
470154,
},
["Ariete"] = {
62376,
156643,
156646,
394312,
394313,
},
["Puppet Strings 1"] = {
62377,
},
["Puppet Strings 2"] = {
62378,
},
["Quebradizo"] = {
62382,
119858,
187714,
187716,
187793,
192517,
201523,
214964,
236422,
270063,
386744,
386746,
386749,
386752,
396379,
396380,
436578,
436580,
436581,
436582,
1244248,
1249705,
},
["Inscripción de Gladiador superior"] = {
62384,
},
["Esencia de Hojabrillante"] = {
62385,
62968,
65585,
65761,
},
["Esencia de Cortezapiedra"] = {
62386,
65590,
},
["Esencia de Hierrorrama"] = {
62387,
62713,
65586,
},
["Alcance de teletransporte"] = {
62388,
},
["Invocar orbe de relámpagos"] = {
62391,
267356,
},
["Destrucción de relámpagos"] = {
62392,
62393,
},
["Corriente de llamas"] = {
62396,
63847,
144464,
148828,
148875,
167706,
173612,
173615,
177291,
177785,
179898,
191288,
},
["Visualización de aura de celeridad"] = {
62398,
},
["Circuito sobrecargado"] = {
62399,
},
["Tromba de misiles"] = {
62400,
62401,
77477,
224018,
276997,
276998,
276999,
277000,
284175,
303156,
1253007,
1253008,
1253009,
1253010,
},
["Señuelo explosivo 2.0"] = {
62405,
},
["Aceite etéreo"] = {
62408,
62409,
},
["Elixir de Caminar sobre el agua"] = {
62410,
},
["Avivar las llamas"] = {
62412,
62423,
102522,
174579,
174580,
178456,
329425,
329426,
383845,
383846,
393827,
426950,
429617,
444318,
},
["Purgar las bujías"] = {
62416,
},
["Ajustar las marchas"] = {
62419,
},
["¡Purga las chispas del demoledor!"] = {
62422,
},
["¡Cambiar los engranajes!"] = {
62424,
},
["Transferir presión a los sistemas de combate"] = {
62425,
},
["Transferir presión a las ruedas"] = {
62426,
},
["Cargado en la catapulta"] = {
62427,
},
["Carga en catapulta"] = {
62428,
64414,
},
["Absorber fuego"] = {
62430,
76068,
81196,
},
["Arrancar motor"] = {
62432,
62472,
},
["Guía de ingeniería de demoledor"] = {
62433,
},
["Salir del modo ayuda"] = {
62434,
},
["Eficacia de motor"] = {
62435,
},
["Raíces férreas reforzadas"] = {
62440,
63601,
},
["Armadura terránea para piernas"] = {
62447,
62448,
},
["Crear collera de Carámbano"] = {
62456,
},
["Fragmentos de hielo"] = {
62457,
65370,
69425,
92203,
93527,
93532,
93535,
93542,
93543,
198544,
336591,
336593,
336600,
336603,
336879,
336880,
336881,
},
["Bonus de poder rúnico"] = {
62458,
},
["Poder rúnico de Cadenas de hielo"] = {
62459,
},
["Ventisquero"] = {
62463,
389794,
389823,
389831,
390171,
398721,
398722,
398734,
398735,
398736,
398737,
398738,
398739,
433364,
433365,
433373,
433374,
433375,
433376,
433377,
433378,
1234314,
1235841,
1266178,
1266193,
},
["Área segura"] = {
62464,
65705,
88350,
},
["Vacío de poder"] = {
62467,
388820,
388821,
388822,
454362,
},
["Trueno ensordecedor"] = {
62470,
161845,
161848,
161849,
161871,
273076,
273077,
280400,
392640,
392641,
392642,
454026,
1316716,
},
["Velocidad aumentada"] = {
62471,
},
["Recargar munición"] = {
62473,
77313,
133496,
},
["Desconexión de sistemas"] = {
62475,
},
["Golpes helados"] = {
62478,
62867,
63511,
63512,
64544,
64545,
1271004,
1271009,
},
["Agarrar cajón"] = {
62479,
62482,
67387,
183458,
},
["Granadas"] = {
62480,
62481,
},
["Canal de esencia de Cortezapiedra"] = {
62483,
65589,
},
["Canal de esencia de Hierrorrama"] = {
62484,
65588,
},
["Canal de esencia de Hojabrillante"] = {
62485,
65587,
},
["Activar ensamblaje"] = {
62488,
63850,
},
["Pirita azul"] = {
62489,
68605,
},
["Lanzar barrica de pirita"] = {
62490,
},
["Rebrote de Teldrassil"] = {
62491,
62498,
62499,
62504,
},
["Granada de choque"] = {
62492,
62645,
244722,
244729,
244737,
},
["Pirita líquida"] = {
62494,
62496,
},
["Asible"] = {
62495,
},
["Final Flame Quest Complete"] = {
62497,
},
["sdfds"] = {
62500,
},
["Hacer añicos cofre"] = {
62501,
62502,
65272,
},
["Montar arpón"] = {
62503,
},
["Disparo de arpón"] = {
62505,
62509,
63524,
63657,
63658,
63659,
},
["Botella de fuego salvaje"] = {
62506,
},
["Toque de dominio"] = {
62507,
62565,
},
["Cachorro de Dun Morogh"] = {
62508,
},
["Murciabadejo de Tirisfal"] = {
62510,
62545,
62547,
},
["Of Their Own Design: Bathran's Corpse Fire"] = {
62511,
},
["Forzar pelo de Acechalunas"] = {
62512,
},
["Escorpión de Durotar"] = {
62513,
62679,
},
["Alarmibot"] = {
62514,
},
["Force Moonstalker Hair Dummy"] = {
62515,
},
["Cordero de Elwynn"] = {
62516,
62703,
62704,
},
["Presencia de Elune"] = {
62517,
62518,
},
["Acorde con la Naturaleza"] = {
62519,
210590,
},
["Reducción de 25 dosis de Acorde con la Naturaleza"] = {
62521,
},
["Reducción de 2 dosis de Acorde con la Naturaleza"] = {
62524,
},
["Reducción de 10 dosis de Acorde con la Naturaleza"] = {
62525,
},
["Toque de Eonar"] = {
62528,
62892,
},
["Apretón de conservador"] = {
62532,
},
["Harpoon Shot Dummy"] = {
62534,
},
["Beso de rana"] = {
62536,
},
["Amor de rana"] = {
62537,
},
["Visualización de espora sana"] = {
62538,
},
["Eyectar pasajero 2"] = {
62539,
64630,
90124,
256485,
},
["Montar sobre vehículo (Rope)"] = {
62540,
},
["Feromonas pujante"] = {
62541,
64321,
},
["Prole de Mulgore"] = {
62542,
62585,
62586,
},
["Estocada"] = {
62544,
64588,
66479,
68505,
130515,
226761,
279461,
323390,
325240,
},
["Transformación de doncella de Lago Fresno"] = {
62550,
445881,
},
["Invocar espada de Lago Fresno"] = {
62554,
},
["Reptador de playa"] = {
62561,
62587,
62588,
},
["Retoño de azotador del Valle Ammen"] = {
62562,
},
["Escoba encantada"] = {
62564,
62570,
62571,
384789,
1215346,
1218618,
1230097,
},
["[DND] Scourge Minion Effect"] = {
62567,
},
["Invocar Don de la Protectora"] = {
62568,
62869,
},
["Don de la Protectora"] = {
62572,
64185,
},
["Lanza bloqueada"] = {
62573,
},
["Cacao antipupas"] = {
62574,
445525,
},
["Romper escudo"] = {
62575,
62626,
64342,
64590,
64595,
64686,
65147,
66480,
68504,
},
["Visualización de Don de la Protectora"] = {
62579,
},
["¡Pupas!"] = {
62581,
},
["Invocar espora sana - NO"] = {
62582,
},
["Sanación de la Protectora"] = {
62584,
},
["Furia de la naturaleza"] = {
62589,
62590,
63570,
63571,
65455,
154058,
179119,
179120,
215099,
219275,
248083,
248521,
248522,
354161,
354163,
364931,
370695,
370701,
370704,
381655,
423719,
1214234,
},
["Criatura - invocar espora sana (NE)"] = {
62591,
},
["Criatura - invocar espora sana (SE)"] = {
62592,
},
["Criatura - invocar espora sana (NO)"] = {
62593,
},
["Grímpola de Campeón de Ventormenta"] = {
62594,
62727,
62728,
},
["Grímpola de Aspirante de Ventormenta"] = {
62595,
},
["Grímpola de Valeroso de Ventormenta"] = {
62596,
},
["Lanza de la Dríade"] = {
62599,
},
["¡Lanza en ristre!"] = {
62607,
},
["Escudero Argenta"] = {
62609,
258663,
},
["Aguijón de escorpión de Durotar"] = {
62610,
},
["Summon Scripted Hippogryph"] = {
62616,
},
["Forcecast Summon Scripted Hippogryph"] = {
62617,
},
["Palabra de poder: barrera"] = {
62618,
81782,
115725,
146810,
204756,
204760,
},
["Feromonas"] = {
62619,
122835,
123092,
123100,
123109,
123118,
123808,
128573,
129815,
129817,
130662,
332199,
335177,
357145,
357149,
},
["TAR Pedestal - Trainer, Death Knight"] = {
62621,
},
["TAR Pedestal - Runeforge"] = {
62622,
},
["Rayo de sol"] = {
62623,
62872,
64201,
78808,
122780,
122782,
122789,
1255931,
1255932,
1255933,
1255934,
},
["Prender fuego a los suministros de los Rompelanzas"] = {
62624,
},
["NPC Hit Buffs"] = {
62627,
},
["Presentar ofrenda"] = {
62629,
},
["NPC - Fight Timer Expire Trigger"] = {
62638,
},
["Visualización de azotador de tormenta"] = {
62639,
},
["Visualización de azotador de tormenta 2"] = {
62640,
},
["Random Lightning Visual Arc Up v2.0"] = {
62641,
},
["Random Lightning Visual Arc Up Effect"] = {
62642,
},
["Encadenar"] = {
62646,
76484,
88797,
158208,
158210,
158212,
158213,
248627,
},
["Activar vigilante"] = {
62647,
},
["Latigazo de relámpagos"] = {
62648,
62939,
78460,
87762,
87765,
88963,
131788,
139771,
},
["Entereza de Escarcha"] = {
62650,
},
["Esquivar cargar"] = {
62656,
},
["Tournament - Quest - Charge Dummy Hit"] = {
62658,
},
["Oleada de oscuridad"] = {
62662,
65768,
175763,
184098,
236528,
},
["Corteza endurecida"] = {
62663,
62664,
64190,
64191,
337656,
454705,
},
["Vulnerable"] = {
62665,
62891,
82840,
118676,
124802,
179512,
229495,
238247,
250137,
286004,
286186,
307197,
373702,
373705,
1253045,
1289510,
1292190,
},
["Alliance: See Scout Thaelrid's Invisibility"] = {
62667,
},
["Scout Thaelrid: Invisibility Quest Zone-Specific 1"] = {
62668,
},
["Temple de naturaleza"] = {
62670,
},
["Velocidad de invención"] = {
62671,
},
["Tournament - Quest - Block Dummy Hit"] = {
62672,
},
["Tournament - Quest - Special Attack Dummy Hit"] = {
62673,
},
["Mecanopío"] = {
62674,
62675,
62676,
},
["[DND] Scourge Lt. Aura"] = {
62677,
},
["Invocar aliados de la naturaleza"] = {
62678,
62873,
65626,
},
["Caños de llamas"] = {
62680,
62681,
63472,
175576,
175577,
175579,
177554,
278115,
},
["Detonación de Carga profunda"] = {
62682,
},
["Murloc Kill Credit"] = {
62683,
},
["Pulso de cuenta atrás de carga de profundidad"] = {
62684,
},
["Summon Wave - 1 Mob"] = {
62685,
},
["Summon Wave - 3 Mob"] = {
62686,
},
["Summon Wave Effect - 10 Mob"] = {
62687,
},
["Summon Wave - 10 Mob"] = {
62688,
},
["Murloc Aggro Pulse"] = {
62689,
},
["Tiro con arco de defensor de Mor'shan"] = {
62691,
},
["Aura de desesperación"] = {
62692,
64848,
365235,
365636,
},
["Forcecast Bind Sight"] = {
62694,
},
["Ligar visión a Carga profunda"] = {
62695,
},
["Estado disparar arpón"] = {
62696,
},
["[DND] Mount force Master to End Duel"] = {
62698,
},
["Lobo del Bosque de Elwynn"] = {
62701,
},
["Furia de la tormenta"] = {
62702,
75945,
382098,
396006,
449100,
},
["Autoreparar"] = {
62705,
354668,
},
["Agarrar"] = {
62707,
62708,
62711,
62712,
63535,
64552,
122415,
145329,
148031,
148033,
148038,
148090,
149262,
151098,
151100,
153731,
153733,
153736,
153739,
159188,
171062,
181356,
185638,
185650,
188079,
188080,
217970,
234703,
234704,
242675,
242676,
246598,
251346,
258124,
258125,
268781,
342440,
342441,
342442,
342443,
346808,
367465,
374588,
436968,
446073,
446075,
468963,
468964,
1270563,
1270824,
1280590,
1296150,
},
["¡Contraataque!"] = {
62709,
},
["Strong Guy Sundering Thrust Aura"] = {
62710,
},
["Visualización de evocación roja"] = {
62715,
},
["Olla de escoria"] = {
62717,
63477,
65720,
65722,
65723,
},
["White Banish State Large"] = {
62718,
},
["Estado de destierro verde grande"] = {
62720,
},
["Tournament - Mounted Melee - GOSSIP - Initiate Combat"] = {
62722,
},
["Victoria de ataque cuerpo a cuerpo montado"] = {
62724,
62770,
62771,
62995,
62996,
63049,
63516,
63596,
},
["Tournament - Mounted Melee - MOUNT IS DEAD - End Combat"] = {
62726,
},
["Invocar carga profunda"] = {
62730,
},
["Endurecido"] = {
62733,
67727,
67741,
82839,
169302,
169570,
179785,
192188,
270444,
353998,
354001,
354003,
363213,
363214,
378420,
381721,
1218053,
1299650,
},
["Estandarte de Ventormenta"] = {
62736,
},
["Estandarte de Forjaz"] = {
62737,
},
["Estandarte de Sen'jin"] = {
62738,
},
["Estandarte de Darnassus"] = {
62739,
},
["Estandarte de El Exodar"] = {
62740,
},
["Estandarte de Gnomeregan"] = {
62741,
},
["Estandarte de Orgrimmar"] = {
62742,
},
["Estandarte de Entrañas"] = {
62743,
},
["Estandarte de la Ciudad de Lunargenta"] = {
62744,
},
["Estandarte de Cima del Trueno"] = {
62745,
},
["Brutito Argenta"] = {
62746,
258683,
258685,
},
["Stag Fire Wall"] = {
62756,
},
["Modificador de coste de enfoque de ataque básico"] = {
62762,
},
["Romper Maldición de hielo"] = {
62767,
},
["Crear tabardo de cielos estivales"] = {
62768,
},
["Crear tabardo de llamas estivales"] = {
62769,
},
["Invocar espíritu de Gorat"] = {
62772,
},
["Invocar destrero de torneo"] = {
62774,
62780,
},
["Rabia timpánica"] = {
62775,
62776,
},
["Lanzar jabalina"] = {
62778,
77663,
311792,
322143,
342500,
364955,
373924,
},
["Invocar carnero de torneo"] = {
62779,
},
["Invocar elekk de torneo"] = {
62781,
},
["Invocar mecazancudo de torneo"] = {
62782,
},
["Invocar lobo de torneo"] = {
62783,
},
["Invocar raptor de torneo"] = {
62784,
},
["Invocar kodo de torneo"] = {
62785,
},
["Invocar halcón zancudo de torneo"] = {
62786,
},
["Invocar caballo de guerra de torneo"] = {
62787,
},
["Force Tuft of Mottled Doe Hair"] = {
62788,
},
["Sobrecarga en el corazón"] = {
62789,
},
["Orbe de energía"] = {
62790,
62826,
132809,
474308,
474396,
1244531,
},
["Tiro con arco de Gorat"] = {
62792,
},
["Capturado con arpón"] = {
62794,
153701,
259821,
259823,
295171,
},
["Desequilibrar"] = {
62798,
62799,
},
["Clear Spirit Quests"] = {
62802,
},
["Ritual Bond Quest Complete"] = {
62803,
},
["Comandante de escuadrón de centinelas"] = {
62805,
},
["Recoger el sedal"] = {
62806,
1216089,
},
["Luz estelar"] = {
62807,
87854,
411017,
411018,
411019,
1238333,
},
["Bowshot Impact Flame Patch"] = {
62811,
},
["Formando Val'anyr, Martillo de los antiguos reyes"] = {
62812,
},
["Dar carrete"] = {
62813,
},
["Invocar a Elendilad"] = {
62814,
},
["Guión de invocación de Elendilad"] = {
62815,
},
["AI Cast Summon Elendilad"] = {
62816,
},
["Capa de Cenarius"] = {
62817,
},
["Fuego calentito"] = {
62819,
62821,
},
["Abrir jaula de torturador"] = {
62820,
},
["Crear Fuego calentito"] = {
62823,
},
["Start Escort: Force Cast from Shatterspear Cage"] = {
62824,
},
["Start Escort: Dummy from Player"] = {
62825,
},
["Recargar robot"] = {
62828,
62831,
62835,
},
["A Squad of Your Own: Summon Sentinels"] = {
62830,
},
["Reparar chatarra"] = {
62832,
},
["Pez de pelea"] = {
62833,
},
["¡Bum!"] = {
62834,
189724,
342729,
342764,
384377,
431263,
},
["Escoria imbuida"] = {
62836,
63536,
},
["Respect for the Fallen: Create Feero's Holy Hammer Cover"] = {
62837,
},
["Respect for the Fallen: Create Feero's Holy Hammer"] = {
62838,
},
["Respect for the Fallen: Create The Purifier's Prayer Book Cover"] = {
62839,
},
["NPC Appearance - Valiant 02"] = {
62847,
},
["Visualización de revivir azotador"] = {
62848,
},
["Visualización de revivir azotador de agua"] = {
62849,
},
["Infundir sangre"] = {
62850,
263021,
},
["Storm Lasher Revive Visual"] = {
62851,
},
["NPC Appearance - Champion 01"] = {
62852,
},
["Laza equipada"] = {
62853,
},
["Hacha de leñador"] = {
62854,
258430,
259001,
289744,
290150,
},
["Tala"] = {
62855,
63995,
213301,
219181,
},
["Tigre balancín"] = {
62857,
107926,
135007,
135008,
135009,
},
["Dinah Dummy Spell"] = {
62858,
},
["Invocar sable de la noche poseído"] = {
62860,
64405,
64406,
64407,
65150,
65151,
66158,
},
["Respect for the Fallen: Warning Dummy Aura"] = {
62864,
},
["Activar misil de Don de la Protectora"] = {
62870,
},
["Duelo montado"] = {
62875,
},
["Flash Freeze Initial Aggro Hodir"] = {
62878,
62879,
},
["Vínculo de haz"] = {
62881,
},
["¡MARTILLO!"] = {
62882,
62886,
62913,
},
["¡REVÉS!"] = {
62883,
62887,
},
["¡Parado!"] = {
62884,
},
["Montar sobre Brutusk"] = {
62885,
62896,
},
["¡CONTRAATAQUE!"] = {
62888,
62889,
},
["Ride Brutusk Kill Credit"] = {
62890,
},
["Haz de cielo azul"] = {
62893,
63769,
},
["Haz de cielo rojo"] = {
62894,
63772,
},
["Haz de cielo verde"] = {
62895,
63771,
64117,
},
["Haz de cielo de relámpagos"] = {
62897,
63773,
},
["Estado de objetivo de Haz"] = {
62898,
62914,
114581,
127658,
},
["Infierno de Mimiron"] = {
62909,
62910,
},
["Invocar enano tajoescama"] = {
62916,
},
["Cosmetic - Entangling Roots Visual"] = {
62923,
262737,
334361,
},
["Invocar guardián enano férrero"] = {
62926,
},
["Diamante negro centelleante"] = {
62941,
},
["Fortificación rúnica"] = {
62942,
},
["Escachatrenes de cuerda"] = {
62943,
62949,
},
["Freya invocar cofre"] = {
62950,
62952,
62953,
62954,
62955,
62956,
62957,
62958,
},
["Aura de invocación de Brutusk"] = {
62966,
},
["Glifo de Oleada de estrellas"] = {
62971,
},
["¡EN GUARDIA!"] = {
62972,
},
["Ataque con espada de gomaespuma"] = {
62973,
},
["Bocina sónica"] = {
62974,
184244,
377697,
},
["Invocar guardián"] = {
62978,
62979,
63031,
75937,
307988,
307989,
307990,
307992,
307994,
307996,
307998,
317522,
318879,
1287927,
1287940,
},
["Protect Caravan Quest Complete"] = {
62980,
},
["Brebaje sin sumergir"] = {
62981,
},
["Mirada mortal"] = {
62983,
196591,
237236,
},
["Expositor para espadas de gomaespuma"] = {
62985,
},
["Cosmetic Left Hand Chain"] = {
62988,
},
["Tournament - Mounted Melee - DISMOUNT sanctuary - End Combat"] = {
62989,
},
["Cortar árbol"] = {
62990,
64605,
210574,
210586,
},
["¡Toma capón!"] = {
62991,
},
["Cosmetic Right Hand Chain"] = {
62992,
},
["Imbuir"] = {
62993,
314151,
315696,
},
["Derrota con espada de gomaespuma"] = {
62994,
},
["Explosión de plasma"] = {
62997,
64529,
64542,
},
["Aturdir a la Plaga"] = {
62999,
},
["Pisotear Plaga"] = {
63000,
63001,
},
["[DND] NPC Slow"] = {
63004,
},
["Contendiente"] = {
63005,
169616,
177374,
178854,
178856,
178857,
178858,
241963,
241965,
},
["Feromonas de agregación"] = {
63006,
},
["Feromonas de guardián"] = {
63007,
},
["Peon Dummy 00"] = {
63011,
},
["Liberador de feromonas"] = {
63012,
},
["Desplazar raíces"] = {
63013,
63017,
63019,
63044,
},
["Astranaar Bound: Character Force Cast From Gossip"] = {
63020,
},
["Montar en sable de la noche hacia Astranaar"] = {
63021,
},
["Ligado a Astranaar: Invocar sable de la noche de Avana"] = {
63022,
},
["Bomba de gravedad"] = {
63024,
63025,
64233,
64234,
209869,
209870,
209871,
227738,
227739,
227741,
235061,
1224429,
},
["Summon Aspirant Test NPC"] = {
63026,
},
["Forzar lanzamiento"] = {
63028,
63127,
63171,
63172,
63174,
63175,
112962,
156549,
159184,
161705,
161742,
161750,
161779,
162064,
164660,
164663,
164682,
164972,
164994,
165175,
165307,
165315,
165321,
165323,
165326,
165327,
167560,
169325,
181020,
181031,
181042,
182608,
182611,
200579,
202369,
202371,
209257,
212215,
216169,
216175,
262030,
},
["Hervor agorero"] = {
63030,
267309,
},
["Player On Tournament Mount"] = {
63034,
},
["Eliminar aura montado"] = {
63035,
},
["Golpe de cohete"] = {
63036,
63041,
63681,
64064,
64402,
65034,
},
["Garra letal"] = {
63037,
},
["Salva oscura"] = {
63038,
148168,
252372,
445838,
445846,
452914,
1241583,
},
["Target Cast Summon Wood"] = {
63040,
},
["Invocar madera"] = {
63043,
258700,
258701,
259599,
259600,
259601,
260638,
260640,
260642,
270701,
270702,
270703,
279145,
287383,
287384,
},
["Mortero de arpón"] = {
63045,
},
["Efecto de mortero de arpón"] = {
63046,
},
["Latigazo del Guardián"] = {
63047,
63550,
},
["Cosmetic - Loot Sparkles"] = {
63048,
92376,
111640,
159992,
464044,
},
["Cordura"] = {
63050,
63786,
287740,
307831,
308997,
316295,
317324,
318335,
318336,
},
["Sigilo de Acechador de Vallefresno"] = {
63051,
},
["Summon Ashenvale Stalker"] = {
63052,
},
["Quest Credit - Trigger - Aspirant"] = {
63053,
},
["Spawn Lorien"] = {
63054,
},
["Polinizar"] = {
63059,
},
["Quest Credit - Trigger - 01"] = {
63060,
63597,
},
["Quest Credit - Trigger - 02"] = {
63061,
},
["Quest Credit - Trigger - 03"] = {
63062,
},
["Quest Credit - Trigger - 04"] = {
63063,
},
["Quest Credit - Trigger - 05"] = {
63064,
},
["Investigar tumba"] = {
63070,
},
["Serpant Artifact Credit"] = {
63071,
},
["Sandal Artifact Credit"] = {
63073,
},
["Liberty Artifact Credit"] = {
63074,
},
["Tablet Artifact Credit"] = {
63075,
},
["Invocar vapores de saronita"] = {
63081,
},
["Ligar vida"] = {
63082,
63559,
},
["Sable de la noche de Avana: abandonar vehículo"] = {
63083,
},
["Visualización de nube agorera"] = {
63084,
},
["Vínculo de vida roto"] = {
63085,
},
["Flechas en el pecho"] = {
63088,
},
["Visualización de nube de saronita"] = {
63096,
},
["Luara's Nightsaber: Abandon Vehicle"] = {
63098,
},
["Ligado a Astranaar: Invocar sable de la noche de Luara"] = {
63099,
},
["Montar en sable de la noche hacia Atalaya de Maestra"] = {
63100,
},
["Sentinel Luara: Character Force Cast From Gossip"] = {
63101,
},
["Validar jugador"] = {
63103,
63104,
63105,
},
["Ejército de muertos (Engendro)"] = {
63107,
},
["Gorka Dummy 00"] = {
63110,
},
["Lanza de Escarcha"] = {
63111,
63562,
},
["Invocar a enanos férreros"] = {
63114,
63115,
63116,
63968,
63969,
63970,
},
["Congelamiento"] = {
63118,
63563,
72004,
72120,
136922,
136937,
136990,
137575,
152038,
152041,
152042,
198120,
198121,
233583,
239639,
312752,
370088,
372514,
378756,
378760,
391419,
396050,
397045,
404161,
411308,
463407,
463426,
470208,
1221389,
1248825,
1285475,
1294342,
},
["¡Bloquear!"] = {
63119,
64192,
},
["Demente"] = {
63120,
64464,
},
["Despejar Demente"] = {
63122,
},
["Incapacitar a Maloric"] = {
63124,
},
["Registra a Maloric"] = {
63125,
63126,
},
["Escudo nivel 1"] = {
63130,
},
["Escudo nivel 2"] = {
63131,
},
["Escudo nivel 3"] = {
63132,
},
["Despejar cargas"] = {
63133,
},
["Bendición de Sara"] = {
63134,
63745,
},
["Invocar a vigía enano férrero"] = {
63135,
},
["Abrazo del invierno"] = {
63136,
63564,
},
["Summon Valiant Test"] = {
63137,
63173,
},
["Fervor de Sara"] = {
63138,
63747,
},
["Summon Champion Test"] = {
63144,
63176,
},
["Invocar ánimus de saronita"] = {
63145,
},
["Incapacitar a Maloric (Jugador)"] = {
63146,
},
["Ira de Sara"] = {
63147,
63744,
},
["Tierra violenta"] = {
63149,
63547,
172347,
},
["A Helping Hand: Abandon Vehicle"] = {
63153,
},
["Fisura de tierra"] = {
63154,
63157,
63548,
},
["Invocar a Gorka"] = {
63155,
},
["Activar fisura de tierra"] = {
63159,
},
["A Helping Hand: Summon Palanaar's Elekk"] = {
63160,
},
["A Helping Hand: Character Force Cast From Gossip"] = {
63161,
},
["Invocar a Brutusk II"] = {
63162,
},
["Colocar brida encantada"] = {
63163,
},
["Montar sobre un elekk hacia Canción del Bosque"] = {
63164,
},
["Maestría en sastrería"] = {
63166,
},
["AI Cast Summon Gorka Brutusk"] = {
63168,
},
["Petrificar articulaciones"] = {
63169,
63549,
},
["Target Casts Summon Gorka"] = {
63170,
},
["Quimera de mascota"] = {
63177,
},
["Can del Núcleo de mascota"] = {
63178,
},
["Demosaurio de mascota"] = {
63179,
},
["Rinoceronte de macota"] = {
63180,
},
["Teletransporte a Ulduar deshabilitado"] = {
63181,
63265,
},
["Hoja de hechizo de acero de titanes"] = {
63182,
},
["Silítidos de mascota"] = {
63183,
},
["Bestia espíritu de mascota"] = {
63184,
},
["Gusano de mascota"] = {
63185,
},
["Cinturón de los titanes"] = {
63187,
},
["Botas de placas de señor de la batalla"] = {
63188,
},
["Faja de placas de honradez"] = {
63189,
},
["Botines de destino"] = {
63190,
},
["Faja de placas indestructible"] = {
63191,
},
["Mortíferos claveteados"] = {
63192,
},
["TAR Pedestal - Lexicon of Power"] = {
63193,
63478,
},
["Cinturón de dragones"] = {
63194,
},
["Botas de escama viva"] = {
63195,
},
["Cinturón de caos azul"] = {
63196,
},
["Botas de relámpagos con toma de tierra"] = {
63197,
},
["Cinturón caldeado de muerte"] = {
63198,
},
["Escarpines de silencio"] = {
63199,
},
["Cinturón de vida yerta"] = {
63200,
},
["Botas de robustez invernal"] = {
63201,
},
["Montar sobre Brutusk II"] = {
63202,
},
["Fajín de Poder antiguo"] = {
63203,
},
["Zapatillas de lanzahechizos"] = {
63204,
},
["Cordón del alba blanca"] = {
63205,
},
["Zapatillas de salvador"] = {
63206,
},
["Force Master Ride Brutusk 02"] = {
63207,
},
["Gorka Ride"] = {
63208,
},
["Gorka monta sobre Brutusk"] = {
63209,
},
["Reducción de daño de la Plaga"] = {
63214,
},
["Invocar destrero de campaña"] = {
63215,
},
["Montando montura de campaña"] = {
63216,
},
["Corcel de Ventormenta"] = {
63232,
},
["Necrocución"] = {
63233,
},
["Destrero de Ventormenta fiel"] = {
63234,
},
["Llama devoradora"] = {
63236,
63308,
64704,
64709,
64733,
64734,
448105,
},
["Espinas de raíz férrea"] = {
63240,
63553,
},
["Tsunami vivo"] = {
63247,
63568,
},
["Furia de ajustador"] = {
63250,
},
["Gloria de ajustador"] = {
63251,
},
["Explosión de punto de pesca"] = {
63255,
},
["Pesca explosiva"] = {
63257,
63496,
63497,
},
["Despejar contendiente"] = {
63258,
},
["NPC Clear Challenger"] = {
63260,
},
["NPC - Fight Timer"] = {
63261,
},
["Tiro con arco de Gorka"] = {
63262,
},
["Gorka Periodic"] = {
63263,
},
["Glifo de Disfraz"] = {
63268,
64260,
},
["Tromba de láseres P3Wx2"] = {
63274,
63293,
63297,
63300,
64042,
66490,
},
["Marca de los Ignotos"] = {
63276,
63278,
440588,
},
["Tiro con arco de atacante periódico"] = {
63281,
},
["Tiro con arco de atacante"] = {
63282,
},
["Pozo de cordura"] = {
63288,
64169,
64170,
},
["Muñeco de Freya amarillo"] = {
63292,
},
["Muñeco de Freya azul"] = {
63294,
},
["Muñeco de Freya verde"] = {
63295,
},
["Regenerar energía"] = {
63299,
},
["Anzuelo"] = {
63301,
140542,
212355,
212468,
212469,
212472,
221525,
221599,
256591,
256592,
294389,
294393,
},
["Represalia siniestra"] = {
63305,
64039,
},
["Multidisparo de Gorka"] = {
63306,
},
["Cinturón cohete"] = {
63307,
63341,
146572,
177614,
177615,
361245,
383331,
},
["Glifo de Destierro carmesí"] = {
63312,
64250,
},
["Murkimus el Gladiador"] = {
63318,
75936,
},
["Visualización de formación de ánimus de saronita"] = {
63319,
},
["Vapores de saronita"] = {
63322,
63323,
63337,
63338,
},
["Soldar"] = {
63339,
63340,
},
["Activar Haz ocular enfocado"] = {
63342,
},
["Invocar Haz ocular enfocado"] = {
63343,
},
["Haz ocular enfocado"] = {
63346,
63368,
63976,
},
["Haz ocular enfocado periódico"] = {
63347,
63977,
},
["Activar visualización de Haz ocular enfocado (Kologarn)"] = {
63348,
},
["Visualización de Haz ocular enfocado"] = {
63352,
},
["Justicia"] = {
63353,
181624,
181708,
181710,
181711,
},
["Machaque aéreo"] = {
63356,
64003,
79580,
88482,
90063,
147095,
148240,
155299,
155300,
155301,
158631,
173190,
175765,
266998,
304202,
337714,
369751,
376472,
1248475,
1303101,
1303105,
1303108,
1303111,
1303115,
1303120,
},
["Explosión polvorienta"] = {
63360,
84509,
85543,
88622,
108851,
115996,
152376,
155278,
184193,
277357,
},
["Scourge Boss 01 Victory"] = {
63361,
},
["Scourge Boss 02 Victory"] = {
63362,
},
["Scourge Boss 03 Victory"] = {
63363,
},
["Barrera de saronita"] = {
63364,
},
["Scourge Boss 01 Victory - Drop Object"] = {
63365,
},
["Scourge Boss 02 Victory - Drop Object"] = {
63366,
},
["Scourge Boss 03 Victory - Drop Object"] = {
63367,
},
["Visualización periódico de Haz ocular enfocado"] = {
63369,
},
["Crear espada de gomaespuma"] = {
63380,
63384,
},
["Cincel goblin"] = {
63381,
},
["Ráfaga rápida"] = {
63382,
63387,
64019,
64531,
64532,
64840,
64841,
},
["Disparo de atacante"] = {
63383,
},
["Estallar el bloque de piedras"] = {
63385,
},
["Invocar bloque de piedra pequeño"] = {
63386,
},
["Daño físico aumentado"] = {
63391,
},
["Lanzar pedazos de piedra"] = {
63392,
},
["Gorka Kill Credit"] = {
63393,
},
["Grímpola de Aspirante de Gnomeregan"] = {
63394,
},
["Grímpola de Valeroso de Gnomeregan"] = {
63395,
},
["Grímpola de Campeón de Gnomeregan"] = {
63396,
63442,
63452,
},
["Grímpola de Aspirante de Sen'jin"] = {
63397,
},
["Grímpola de Valeroso Lanza Negra"] = {
63398,
},
["Grímpola de Campeón Lanza Negra"] = {
63399,
63446,
63448,
},
["Grímpola de Aspirante de Lunargenta"] = {
63401,
66358,
},
["Grímpola de Valeroso de Lunargenta"] = {
63402,
},
["Grímpola de Campeón de Lunargenta"] = {
63403,
63438,
63455,
},
["Grímpola de Aspirante de Darnassus"] = {
63404,
},
["Grímpola de Valeroso de Darnassus"] = {
63405,
},
["Grímpola de Campeón de Darnassus"] = {
63406,
63443,
63449,
},
["Cosmetic - Death & Decay (death knight visual only)"] = {
63407,
},
["Puesta en rotación"] = {
63414,
},
["Vehículo dañado"] = {
63415,
},
["Oscuridad profunda"] = {
63420,
443760,
446743,
446753,
446836,
},
["Grímpola de Aspirante de El Exodar"] = {
63421,
},
["Grímpola de Valeroso de El Exodar"] = {
63422,
},
["Grímpola de Campeón de El Exodar"] = {
63423,
63439,
63450,
},
["Gorka Ping Assailants"] = {
63424,
},
["Grímpola de Aspirante de Forjaz"] = {
63425,
},
["Grímpola de Valeroso de Forjaz"] = {
63426,
},
["Grímpola de Campeón de Forjaz"] = {
63427,
63440,
63453,
},
["Grímpola de Aspirante de Entrañas"] = {
63428,
},
["Grímpola de Valeroso de Entrañas"] = {
63429,
},
["Grímpola de Campeón de Entrañas"] = {
63430,
63441,
63451,
},
["Grímpola de Aspirante de Orgrimmar"] = {
63431,
},
["Grímpola de Valeroso de Orgrimmar"] = {
63432,
},
["Grímpola de Campeón de Orgrimmar"] = {
63433,
63444,
63454,
},
["Grímpola de Aspirante de Cima del Trueno"] = {
63434,
},
["Grímpola de Valeroso de Cima del Trueno"] = {
63435,
},
["Grímpola de Campeón de Cima del Trueno"] = {
63436,
63445,
63456,
},
["Toque de Pengoro"] = {
63459,
},
["Rastreador de combatiente"] = {
63462,
},
["Alliance Tournament Eligibility Flag"] = {
63463,
},
["Bandera de elegibilidad del torneo de la Horda"] = {
63464,
},
["Alliance Tournament Eligibility Release"] = {
63465,
},
["Liberar elegibilidad del torneo de la Horda"] = {
63466,
},
["Aparición de charco de sangre"] = {
63471,
},
["Grímpola de Valeroso de la Cruzada Argenta"] = {
63500,
},
["Grímpola de Campeón de la Cruzada Argenta"] = {
63501,
},
["Throw Boulder, Low"] = {
63508,
},
["Tiro con arco del Hachazo"] = {
63509,
},
["Quest Credit - Trigger - Valiant"] = {
63515,
},
["Machacador Grito de Guerra"] = {
63517,
},
["Colocar bandera de Campeón de la Alianza"] = {
63518,
},
["Colocar bandera de Campeón de la Horda"] = {
63519,
},
["Hoja trituradora Grito de Guerra"] = {
63520,
},
["Tiro con arco de defensor del Hachazo"] = {
63522,
},
["Tiro con arco de asaeteador de Vallefresno"] = {
63523,
},
["Invocar esfera cargada"] = {
63527,
},
["Supercargado"] = {
63528,
293896,
299168,
438605,
470344,
},
["Ola de tormenta"] = {
63533,
},
["Esfera cargada"] = {
63537,
},
["Explosives Shredding: Shredder Return Kill Credit"] = {
63555,
},
["Fel Fire Cosmetic"] = {
63558,
187743,
},
["Transformación oscura"] = {
63560,
70895,
70900,
180805,
325554,
344955,
1233448,
1235391,
1306626,
1306636,
1306637,
},
["Extraer fuego vil"] = {
63565,
},
["Machaque aéreo con un brazo"] = {
63573,
64006,
},
["Amparo de alma"] = {
63574,
78500,
78501,
},
["Estela de humo"] = {
63575,
},
["Efecto de agro de Falla caótica"] = {
63576,
},
["Proc de agro de Falla caótica"] = {
63577,
},
["Rama de Gnarl"] = {
63578,
},
["Gnarl's Bough Dummy"] = {
63579,
},
["Desolación"] = {
63583,
66800,
66801,
66802,
66803,
310323,
310324,
310325,
315906,
327982,
327992,
362427,
365033,
365034,
365035,
369932,
1270946,
1270947,
1270948,
1270949,
1270951,
1270952,
1270953,
1270954,
},
["Ánimo al tigre balancín"] = {
63599,
},
["Explosives Shredding: Horde Explosives Call for Help"] = {
63600,
},
["¡Dale con una llave!"] = {
63603,
},
["Camiseta morada épica de cachas"] = {
63604,
},
["Grímpola de Aspirante de la Cruzada Argenta"] = {
63606,
},
["Grímpola de Aspirante de la Espada de Ébano"] = {
63607,
},
["Grímpola de Valeroso de la Espada de Ébano"] = {
63608,
},
["Grímpola de Campeón de la Espada de Ébano"] = {
63609,
},
["Enseña de relámpagos"] = {
63610,
63612,
63673,
63674,
},
["Devastar armadura"] = {
63615,
63616,
162930,
176721,
185197,
},
["Arrastrarse por las Sombras"] = {
63619,
63620,
},
["Aprender una segunda especialización de talentos"] = {
63624,
},
["Muerte instantánea de brazo de Kologarn"] = {
63628,
},
["Daño por brazo muerto a Kologarn"] = {
63629,
63979,
},
["Marea vengativa"] = {
63630,
},
["Invocar a Escombro"] = {
63633,
63634,
68190,
},
["Raptor Lanza Negra"] = {
63635,
},
["Carnero de Forjaz"] = {
63636,
},
["Sable de la noche darnassiano"] = {
63637,
},
["Mecazancudo de Gnomeregan"] = {
63638,
},
["Elekk de El Exodar"] = {
63639,
},
["Lobo de Orgrimmar"] = {
63640,
},
["Kodo de Cima del Trueno"] = {
63641,
},
["Halcón zancudo de Lunargenta"] = {
63642,
},
["Caballo de guerra Renegado"] = {
63643,
},
["Activar espec. secundaria"] = {
63644,
},
["Activar espec. principal"] = {
63645,
},
["Volver a una especialización de talentos"] = {
63651,
},
["Deflagración Arcana visual (masivo)"] = {
63660,
},
["Invocar destrero Argenta de torneo"] = {
63663,
},
["Invocar destrero de la muerte de torneo"] = {
63664,
},
["Proyectil de napalm"] = {
63666,
63667,
64539,
65026,
},
["Visualización de Haz ocular enfocado 2"] = {
63676,
},
["Visual de Vida terrestre"] = {
63678,
},
["Enseñar Aprender a alternar especialización de talentos"] = {
63680,
},
["Combinar espíritus incólumes"] = {
63682,
},
["The Forest Heart: See Invisibility - Alliance"] = {
63683,
},
["The Forest Heart: See Invisibility - Horde"] = {
63684,
},
["Cosmetic - Seed of Corruption State"] = {
63686,
},
["Cosmetic - Pestilence State"] = {
63687,
},
["The Forest Heart: Invisibility - Alliance"] = {
63688,
},
["Bola de plasma"] = {
63689,
64535,
65647,
65648,
},
["NPC Juggle Ball"] = {
63692,
},
["NPC Juggle Ball (Catch)"] = {
63693,
},
["NPC Juggle Ball (Juggling)"] = {
63694,
},
["NPC Juggle Ball (No Catch)"] = {
63695,
},
["NPC Juggle Ball II"] = {
63696,
},
["Recoger el corazón del bosque"] = {
63697,
},
["Purgar el corazón del bosque"] = {
63698,
},
["Dar facultades mecánicas"] = {
63699,
},
["Invocar Haz ocular enfocado 2"] = {
63701,
},
["Ojo derecho de visualización de Haz ocular enfocado"] = {
63702,
},
["Ola del Vacío"] = {
63703,
63705,
260474,
446086,
},
["Disfraz de diablillo"] = {
63704,
},
["Aprender a activar tu especialización de talentos primaria"] = {
63706,
},
["Aprender a activar tu especialización de talentos secundaria"] = {
63707,
},
["Invocar bestia del vacío"] = {
63708,
},
["Agro a creador"] = {
63709,
92902,
},
["Barrera de vacío"] = {
63710,
76959,
170163,
200693,
200694,
200695,
200697,
245254,
263848,
286943,
},
["Fetiche de Sen'jin"] = {
63712,
},
["Grito de piedra"] = {
63716,
63720,
64004,
64005,
},
["Throw Boulder, Phase 2"] = {
63719,
},
["Autopacificación"] = {
63726,
109148,
},
["Precisión menor"] = {
63729,
},
["Elixir de Precisión menor"] = {
63732,
},
["Serendipia"] = {
63733,
},
["Mantón de seda de araña"] = {
63742,
},
["Amuleto de veramira"] = {
63743,
},
["Precisión inferior"] = {
63746,
},
["Linterna"] = {
63748,
227966,
227977,
},
["Arco de relámpagos"] = {
63749,
136193,
136198,
136199,
136224,
136226,
138434,
138435,
138473,
139106,
235762,
255586,
255773,
255810,
278465,
303127,
},
["Linterna de gran potencia"] = {
63750,
},
["Elegante"] = {
63751,
169374,
182311,
303346,
338348,
373765,
},
["Efecto de pantalla de Cordura bajo"] = {
63752,
},
["Protección de Subyugar mente"] = {
63759,
},
["Búsqueda de objetivo A"] = {
63761,
},
["Búsqueda de objetivo B"] = {
63762,
},
["Búsqueda de objetivo C"] = {
63763,
},
["Búsqueda de objetivo D"] = {
63764,
},
["Barrido con brazo"] = {
63766,
63983,
},
["Bombabot"] = {
63767,
63801,
63811,
},
["New Auberdine: See Quest Invis 1"] = {
63776,
},
["New Auberdine: See Quest Invis 2"] = {
63777,
},
["Mist's Edge: See Quest Invis 1"] = {
63780,
},
["Cliffspring Hollow: See Quest Invis 1"] = {
63781,
},
["Forest Heart Bunny Invis"] = {
63787,
},
["Shockwave Visual"] = {
63788,
},
["Invocar halcón zancudo de torneo (Aspirante)"] = {
63791,
},
["Invocar corcel de torneo (Aspirante)"] = {
63792,
},
["Cabeza de Mimiron"] = {
63796,
},
["Lanzar sangre"] = {
63797,
},
["Invocar a vrykul férreo"] = {
63798,
},
["Spirit Particles (green) - 20 Seconds"] = {
63799,
},
["Vínculo cerebral"] = {
63802,
63803,
63804,
},
["Forest Heart Kill Credit"] = {
63810,
},
["Grímpola de mano de la Cruzada Argenta"] = {
63814,
},
["Invocar Chatarrobot"] = {
63819,
64398,
64426,
64427,
},
["Activador de invocar Chatarrobot"] = {
63820,
64425,
},
["Escombros que caen"] = {
63821,
64001,
},
["New Auberdine: See Quest Invis 3"] = {
63822,
},
["Invitación al Torneo Argenta"] = {
63823,
},
["Argent Tournament Invitation (Effect)"] = {
63824,
},
["Estocada hendiente"] = {
63825,
},
["Poniendo trampa de Babacolmillo"] = {
63828,
},
["Lanzar polvos de santo y seña"] = {
63829,
},
["Mal de la mente"] = {
63830,
63881,
},
["Distintivo de mención de Darnassus"] = {
63832,
},
["Distintivo de mención de El Exodar"] = {
63833,
},
["Distintivo de mención de Gnomeregan"] = {
63834,
},
["Distintivo de mención de Forjaz"] = {
63835,
},
["Distintivo de mención de Ventormenta"] = {
63836,
},
["Distintivo de mención de Orgrimmar"] = {
63837,
},
["Distintivo de mención de Sen'jin"] = {
63838,
},
["Distintivo de mención de Lunargenta"] = {
63839,
},
["Distintivo de mención de Cima del Trueno"] = {
63840,
},
["Distintivo de mención de Entrañas"] = {
63841,
},
["Invocar rocío vil"] = {
63842,
},
["Script Cast Summon Vile Spray"] = {
63843,
},
["Hipogrifo Argenta"] = {
63844,
},
["Crear lanza"] = {
63845,
63914,
63915,
63916,
63917,
63918,
63919,
63920,
63921,
63922,
63923,
63931,
64682,
},
["El brazo de la ley"] = {
63846,
},
["Corazón expuesto"] = {
63849,
},
["Heart Ride Vehicle Spell"] = {
63852,
},
["Cadenas de la ley"] = {
63861,
},
["Visualizacion de alerta de Rayo de muerte"] = {
63882,
},
["Rayo de muerte periódico"] = {
63883,
},
["Visualización de daño de Rayo de muerte"] = {
63886,
63893,
},
["Barrera enigmática"] = {
63894,
64775,
373607,
},
["Transformación de fase 3"] = {
63895,
},
["Disfraz"] = {
63899,
121308,
165703,
165708,
202080,
403597,
406607,
},
["Trample Aura Offtime"] = {
63909,
},
["Aura de Atropello"] = {
63910,
},
["Bolsa esmeralda"] = {
63924,
},
["Brazier Bunny Flare"] = {
63936,
},
["Corrupción de Costa Oscura"] = {
63939,
63940,
},
["Invocar a Krokk"] = {
63942,
},
["Destierro carmesí"] = {
63943,
},
["Force Cast Summon Krokk"] = {
63946,
},
["Sanar Don de la Protectora"] = {
63947,
},
["Protodraco vinculahierro"] = {
63956,
},
["Stone Grip Enter Visual Spell"] = {
63962,
},
["Protodraco herrumbroso"] = {
63963,
},
["Bola ígnea"] = {
63964,
63971,
},
["NPC Appearance - Champion 02"] = {
63965,
},
["NPC Appearance - Valiant 03"] = {
63966,
},
["Temple aumentado 50"] = {
63972,
},
["Aguante aumentado 75"] = {
63973,
},
["Nova de piedra"] = {
63978,
},
["Odio a cero"] = {
63984,
96735,
},
["Sala de ilusión"] = {
63988,
},
["Teletransporte a la ilusión de Ventormenta"] = {
63989,
},
["Teletransportar a la sala principal"] = {
63992,
},
["Cancelar aura de ilusión de sala"] = {
63993,
},
["Disparo de arquero, Fase 2"] = {
63994,
},
["Oleada lunar"] = {
63996,
},
["Teletransporte a la ilusión de Cámara"] = {
63997,
},
["Teletransporte a la ilusión de Corona de Hielo"] = {
63998,
},
["Quest Phase 1"] = {
64000,
65471,
},
["Stopping the Rituals: See Invisibility - Alliance"] = {
64007,
},
["Demon Duty: See Invisibility - Horde"] = {
64008,
},
["Stopping the Rituals: Invisibility - Alliance"] = {
64009,
},
["Nondescript"] = {
64010,
64013,
},
["Demon Duty: Invisibility - Horde"] = {
64011,
},
["Tentáculo revelado"] = {
64012,
},
["Teletransporte al Campamento Base de la Expedición"] = {
64014,
},
["Zona del vacío de tentáculo"] = {
64017,
64384,
},
["Teletransporte a El Invernadero"] = {
64024,
},
["Teletransporte a Las Cámaras de la Invención"] = {
64025,
},
["Teletransporte a Las Cámaras del Invierno"] = {
64026,
},
["Teletransporte a El Descenso a la Locura"] = {
64027,
},
["Teletransporte a La Forja Colosal"] = {
64028,
},
["Teletransporte a La Pasarela Devastada"] = {
64029,
},
["Teletransporte a La Antecámara"] = {
64030,
186903,
},
["Teletransporte a La Chatarrería"] = {
64031,
},
["Teletransporte al Campo de Formación"] = {
64032,
},
["Invocar espíritu de roble enfadado"] = {
64040,
},
["Rechazo de oleada lunar"] = {
64043,
},
["Escudo mental"] = {
64045,
},
["Luna nueva"] = {
64046,
64047,
64048,
64049,
64052,
202767,
214842,
274281,
373253,
419393,
},
["Hacer invocador de bloque de piedra"] = {
64050,
},
["Rituales de la Luna nueva"] = {
64051,
},
["Escrito Crepuscular"] = {
64053,
},
["Almejate magnífico"] = {
64054,
64081,
},
["Summon Stone Thrower Bunny"] = {
64055,
},
["Inducir a la locura"] = {
64059,
},
["NPC Clear Combatant"] = {
64065,
},
["Ajustar salud"] = {
64066,
64069,
},
["Darkshore - DGK - Green Disease Visual"] = {
64070,
},
["Lanzar mena detestable"] = {
64074,
},
["Summon Felfire Projectile Bunny"] = {
64075,
},
["[DND] Defend Aura (04 seconds)"] = {
64076,
},
["Renovar montura"] = {
64077,
66483,
},
["Cosmetic - Fel Flame Patch 0.25"] = {
64078,
},
["Disparo de Fuego vil"] = {
64080,
},
["Recrear estado: justa listo"] = {
64082,
},
["Marcar demoledor"] = {
64083,
},
["Impacto de misil vil"] = {
64084,
},
["Cosmetic - Fel Flame Patch 2.0"] = {
64086,
},
["Impulso de Fuego vil"] = {
64089,
},
["Teach River's Heart Taxi Path"] = {
64090,
},
["Fel Immolation - Phased Elves"] = {
64091,
},
["Phased Elf Suicide"] = {
64092,
},
["Visualización de regreso de mano principal"] = {
64097,
},
["Fel Immolation - Phased Ancients"] = {
64099,
},
["Quest Credit - Trigger - Dummy - 01"] = {
64104,
},
["Assign Ancient Credit to Master"] = {
64105,
},
["Ancient Kill Credit"] = {
64106,
},
["Quest Credit - Trigger - Dummy - 02"] = {
64107,
},
["Fel Fire Flame Effect"] = {
64108,
},
["Fel Fire Periodic"] = {
64109,
},
["Fel Immolation Dummy - Phased Ancients"] = {
64110,
},
["Fel Fire Flame Effect, Huge"] = {
64111,
},
["Jeran Lockwood Credit"] = {
64113,
},
["Rugan Steelbelly Credit"] = {
64114,
},
["Valis Cazavientos Credit"] = {
64115,
},
["Force Thistle Bear Fur"] = {
64116,
},
["Cancel Imp Disguise"] = {
64118,
},
["Torso desactivado"] = {
64120,
},
["Penetración de hechizos mejorada 55"] = {
64121,
},
["Explosión de Agujero negro"] = {
64122,
65108,
},
["Embestida"] = {
64123,
64131,
66513,
174923,
214666,
219345,
219588,
226069,
262588,
262783,
341435,
341436,
352581,
355834,
368644,
368646,
378934,
},
["Penetración de hechizos mejorada 59"] = {
64124,
},
["Exprimir"] = {
64125,
64126,
76026,
76038,
95463,
220601,
258058,
},
["Cuerpo y mente"] = {
64129,
65081,
224098,
441470,
},
["Penetración de hechizos mejorada 31"] = {
64130,
},
["Tentáculo constrictor"] = {
64132,
64133,
},
["Estado de Agujero negro"] = {
64135,
},
["Tentáculo triturador"] = {
64139,
},
["Upper Deck - Create Foam Sword"] = {
64142,
},
["Tentáculo corruptor"] = {
64143,
},
["Emerger"] = {
64144,
93534,
159115,
170598,
1284557,
1284582,
1299756,
1300646,
1306084,
},
["Disminuir poder"] = {
64145,
64148,
219097,
},
["Veneno drenador"] = {
64152,
},
["Peste negra"] = {
64153,
64155,
203592,
},
["Apatía"] = {
64156,
390668,
390669,
},
["Maldición de fatalidad"] = {
64157,
69969,
70144,
75017,
169030,
223337,
223358,
229716,
265412,
1217973,
1258414,
1294782,
1294789,
},
["Guardián inmortal"] = {
64158,
},
["Potenciado"] = {
64161,
65294,
68255,
68266,
73574,
73772,
78776,
78973,
117230,
127395,
137969,
138947,
138948,
145050,
148714,
157421,
190678,
190765,
233960,
237937,
239398,
239399,
244945,
245237,
249095,
250049,
263591,
263720,
272617,
276968,
297318,
306287,
314165,
316882,
319809,
322337,
325091,
339345,
346709,
354757,
365637,
377024,
404530,
404983,
407543,
411520,
463210,
1228303,
1242177,
1247181,
1301201,
},
["Debilitado"] = {
64162,
75573,
117847,
175004,
196651,
253400,
311732,
327925,
329759,
332177,
338070,
347167,
376834,
413470,
1278768,
1283065,
1283069,
1283070,
},
["Mirada lunática"] = {
64163,
64164,
64167,
64168,
},
["Animación de muerte"] = {
64165,
},
["Extinguir toda vida"] = {
64166,
},
["Tormenta titánica"] = {
64171,
64172,
},
["Ilusión destrozada"] = {
64173,
65238,
},
["Mirada protectora de Hodir"] = {
64174,
},
["Despawn Drakes"] = {
64183,
},
["En las fauces del dios antiguo"] = {
64184,
},
["Escudo de tormenta"] = {
64187,
88027,
93059,
93060,
136748,
166335,
166336,
372491,
372494,
386223,
386224,
386225,
386226,
411742,
411743,
411744,
438597,
438598,
1280292,
1280293,
},
["Media sanación"] = {
64188,
},
["Corazón seccionado"] = {
64193,
65737,
},
["Destroy the Workbench 1"] = {
64194,
},
["Destroy the Workbench 2"] = {
64196,
},
["Machacar el banco de trabajo"] = {
64197,
},
["Trance del guardia de la arboleda"] = {
64198,
},
["Almeja Aguaoscura gigante"] = {
64202,
},
["Probar objetivo cuerpo a cuerpo"] = {
64204,
},
["Chispazo de vida"] = {
64210,
},
["Probar objetivo a distancia"] = {
64211,
},
["Probar cargar objetivos"] = {
64212,
},
["Explosión sobrecargada"] = {
64219,
212031,
342204,
370454,
370455,
},
["[DND] Defend Aura (08 seconds)"] = {
64220,
},
["[DND] Defend Aura (06 seconds)"] = {
64221,
},
["[DND] Defend Aura (07 seconds)"] = {
64222,
},
["[DND] Defend Aura (10 seconds)"] = {
64223,
},
["Amortiguar Agarre pétreo"] = {
64224,
64225,
},
["Cargado estáticamente"] = {
64227,
64236,
},
["Kadrak to Splintertree Prep"] = {
64231,
},
["Invocar a Brutusk III"] = {
64239,
},
["Invocar a Kadrak"] = {
64240,
},
["Quest Phase 2"] = {
64241,
64504,
80219,
},
["Remove Spirit Sight"] = {
64242,
},
["Kadrak Gossip Timer"] = {
64243,
},
["Withering Thicket: See Quest Invis 1"] = {
64245,
},
["Force Master Ride Brutusk 03"] = {
64264,
},
["Montar sobre Brutusk III"] = {
64265,
},
["Canal holográfico de Freya"] = {
64269,
},
["Kadrak Ride"] = {
64272,
},
["Kadrak Ride Brutusk"] = {
64293,
},
["Llamar a ent marchito"] = {
64306,
},
["Libro sobre maestría en glifos"] = {
64323,
},
["Canal holográfico de Sif"] = {
64324,
},
["Tiro con arco de Brutusk especial"] = {
64325,
},
["Tiro con arco de Brutusk"] = {
64326,
},
["Cadena de relámpagos de Brutusk"] = {
64327,
},
["Bendición del oso cardo"] = {
64329,
},
["Oso mascota"] = {
64330,
},
["Cangrejo mascota"] = {
64331,
},
["Crocolisco mascota"] = {
64332,
},
["Gorila mascota"] = {
64333,
},
["Polilla mascota"] = {
64334,
},
["Hiena mascota"] = {
64335,
},
["Esporiélago mascota"] = {
64336,
},
["Zancaalta mascota"] = {
64337,
},
["Avispa mascota"] = {
64338,
},
["Tortuga mascota"] = {
64339,
},
["Bendición del Acechalunas"] = {
64340,
},
["Bendición del venado"] = {
64341,
192074,
},
["Esfuerzos combinados"] = {
64347,
},
["Pulso de mano"] = {
64348,
64352,
64536,
64537,
},
["Ensamblaje robótico XP-001"] = {
64351,
},
["Gelatina negra"] = {
64358,
},
["Vínculo ritual"] = {
64359,
},
["Visualización de Dolor cerebral"] = {
64361,
},
["Nube de vínculo de ritual"] = {
64362,
},
["Espeztro"] = {
64366,
},
["Haz de evento de Algalon"] = {
64367,
1290191,
1290309,
1290401,
},
["Fuerza de la manada"] = {
64369,
64381,
171114,
178149,
178150,
189715,
199184,
199186,
200922,
260057,
341222,
341223,
359768,
365338,
},
["Armisticio"] = {
64373,
},
["Abalanzarse salvaje"] = {
64374,
64666,
},
["Destripar carne"] = {
64375,
64667,
128533,
128538,
138410,
138411,
175167,
296060,
},
["Lanzar barril"] = {
64376,
64377,
69094,
76505,
106847,
106848,
116886,
116887,
118275,
119855,
119857,
120457,
120508,
121966,
121967,
122541,
130269,
131406,
131851,
140391,
140392,
146213,
146214,
146217,
155437,
156282,
203574,
279954,
329083,
333354,
333356,
434376,
448442,
471139,
471141,
1235366,
1235367,
1240344,
1240351,
},
["Lanzamiento destrozador"] = {
64380,
64382,
65940,
65941,
79883,
84817,
372399,
394352,
},
["Girando"] = {
64385,
213361,
215012,
452007,
},
["Explosión de centinela"] = {
64389,
64392,
64678,
64679,
396341,
},
["Desaparición de Agujero negro"] = {
64391,
},
["Visualización de sueño de Mimiron"] = {
64393,
64394,
},
["Golpe cuántico"] = {
64395,
64592,
},
["Enjambre del guardián"] = {
64396,
},
["Invocar guardián avizor"] = {
64397,
},
["Gusano de luz"] = {
64401,
},
["Forcecast Summon Nightsaber"] = {
64403,
64408,
64409,
64410,
65152,
65153,
66159,
},
["Tiempo de reutilización: criatura especial 2 (20 s)"] = {
64404,
136951,
},
["Bendición de los antiguos reyes"] = {
64411,
186515,
},
["Cambiar de fase"] = {
64412,
64417,
},
["Protección de los antiguos reyes"] = {
64413,
181075,
},
["Efecto de equipar- Val'anyr, Martillo de los antiguos reyes"] = {
64415,
},
["Visualización de portal de teletransporte"] = {
64416,
},
["Cambiar a fase Alfa"] = {
64421,
64428,
64434,
64435,
},
["Chirrido sónico"] = {
64422,
64688,
136751,
151964,
152750,
258347,
266106,
344348,
},
["Bola ígnea: especial"] = {
64433,
},
["Núcleo magnético"] = {
64436,
64444,
},
["Aura de flecha incendiaria"] = {
64437,
},
["Efecto de núcleo magnético"] = {
64438,
},
["Flecha incendiaria"] = {
64439,
},
["Amparo de hojas"] = {
64440,
64441,
64442,
442715,
},
["Big Bang"] = {
64443,
64584,
222761,
},
["Elimina al jugador de la fase"] = {
64445,
},
["Activar defensor feral"] = {
64447,
64449,
},
["Activar invocación de activar defensor feral"] = {
64448,
},
["Invocar materia oscura desatada"] = {
64450,
},
["Esencia feral"] = {
64455,
},
["Eliminar aplicación de esencia feral"] = {
64456,
},
["Esencia feral acuosa"] = {
64457,
64458,
64459,
64675,
64676,
},
["Permanent Feign Death (No Anim) (Root)"] = {
64461,
},
["Estado ahogado"] = {
64462,
77564,
117509,
},
["Desaparición de robots de asalto"] = {
64463,
},
["Baliza de las Sombras"] = {
64465,
},
["Visualización de invocar zona de vacío"] = {
64470,
},
["Generic Dummy (Self-Target)"] = {
64471,
},
["La fuerza del creador"] = {
64473,
64474,
64475,
},
["Lanzar roca de Brutusk"] = {
64477,
},
["Abalanzarse feral"] = {
64478,
64669,
},
["Zarpas de las Sombras"] = {
64479,
},
["Desaparición en Agua"] = {
64480,
},
["Reducir probabilidad de golpe crítico -100%"] = {
64481,
},
["Torre de Vida"] = {
64482,
},
["Subir al cielo"] = {
64487,
},
["Unphase Timer"] = {
64488,
},
["Ataque feral"] = {
64489,
64496,
64674,
74566,
76492,
},
["Transformación de Caballero Negro"] = {
64490,
105159,
},
["Recién aparecido"] = {
64497,
72954,
},
["Transformación de Caballero Negro 2"] = {
64498,
},
["Señal a destrero Argenta"] = {
64500,
},
["Force Cast Signal to Argent Charger"] = {
64501,
},
["Agua"] = {
64502,
64503,
230770,
272831,
401084,
},
["Escudo oscuro"] = {
64505,
211096,
301117,
352823,
407779,
},
["Contraataque de Romper escudo"] = {
64507,
},
["Summon and Mount MAG"] = {
64508,
},
["Código de respuesta Alfa"] = {
64510,
64581,
1290194,
1290195,
},
["Inmune a maldiciones"] = {
64515,
},
["Mount Scale 135%"] = {
64523,
},
["Discos de batalla de platino"] = {
64524,
},
["Discos de brujería de platino"] = {
64525,
},
["Mount Scale 115%"] = {
64526,
},
["Discos de presteza de platino"] = {
64527,
},
["Derretir hielo"] = {
64528,
64540,
64543,
},
["Égida de los Rompelanzas"] = {
64549,
},
["Flecha rompescudo"] = {
64550,
},
["[DND] Defend Aura (05 seconds)"] = {
64553,
},
["Demente periódico"] = {
64554,
64555,
},
["Última carga de los Rompelanzas"] = {
64557,
},
["Lanzar cubo de agua"] = {
64558,
64732,
113949,
130754,
160170,
163060,
217784,
258656,
},
["Activar invocar esparcir Llamas"] = {
64562,
},
["Invocar Llamas inicial"] = {
64563,
64567,
},
["Invocar esparcir Llamas"] = {
64564,
},
["Astranaar's Burning!: Smoke"] = {
64565,
},
["Reserva de sangre"] = {
64568,
64569,
},
["Inhibidor de llamas"] = {
64570,
65192,
},
["Drenador de sangre"] = {
64571,
64579,
},
["Astranaar's Burning!: See Invisibility 01"] = {
64572,
},
["Astranaar's Burning!: Invisibility"] = {
64573,
},
["Astranaar's Burning!: See Invisibility 02"] = {
64574,
},
["Taxi: Hachazo a Zoramgar"] = {
64575,
},
["Cambio de fase de El Patio de los Huesos"] = {
64576,
},
["El Hachazo a Zoramgar"] = {
64577,
},
["Return Fire: Quest Complete"] = {
64578,
},
["Clímax haz de evento de Algalon"] = {
64580,
},
["Modo de emergencia"] = {
64582,
65101,
},
["Prep de El Patio de los Huesos"] = {
64583,
},
["Bomba de Naturaleza"] = {
64587,
64600,
64604,
64606,
64648,
64650,
},
["Humo de blandón"] = {
64601,
},
["Invocar protector vengativo poseído"] = {
64602,
},
["Forcecast Summon Vengeful Protector"] = {
64603,
},
["Summon Ashenvale Oak Focus"] = {
64608,
},
["Invocar roble de Vallefresno"] = {
64609,
},
["Eyectar pasajero 4"] = {
64614,
64632,
},
["Partículas de montículo de nieve"] = {
64615,
},
["Sirena ensordecedora"] = {
64616,
84151,
},
["Búsqueda de fuego"] = {
64617,
64618,
},
["Pulverizador de agua"] = {
64619,
80199,
80208,
96028,
96029,
140814,
189827,
189828,
251696,
405440,
405621,
},
["Activar invocar Robot antiincendio"] = {
64620,
},
["Invocar Robot antiincendio"] = {
64621,
64622,
},
["Eyectar pasajero 5"] = {
64633,
71767,
},
["Eyectar pasajero 6"] = {
64634,
},
["Eyectar pasajero 7"] = {
64635,
},
["Eyectar pasajero 8"] = {
64636,
},
["Escudo del aparecido invernal"] = {
64644,
},
["Sabiduría corrupta"] = {
64646,
},
["Ceguera de nieve"] = {
64647,
64654,
374658,
},
["Reduce la probabilidad de parar un 100%"] = {
64651,
},
["Caballo de guerra esquelético azul"] = {
64656,
},
["Kodo blanco"] = {
64657,
},
["Ravasaurio Pellejo Venenoso"] = {
64659,
},
["Equipo de primeros auxilios"] = {
64660,
400397,
},
["Jinete del viento prestado"] = {
64665,
64761,
64762,
},
["Campo magnético"] = {
64668,
120099,
120100,
120101,
120102,
120118,
120119,
314455,
314458,
314464,
},
["Lanzar bomba de fuego"] = {
64671,
},
["Throw Fire Bomb Periodic Aura"] = {
64672,
},
["Láser enfocado"] = {
64683,
64684,
64685,
64687,
64691,
86956,
87115,
},
["Visualización de láser enfocado"] = {
64690,
},
["Exprimido hasta morir"] = {
64702,
64708,
78362,
},
["Invocar mecánico de relojería"] = {
64703,
},
["Escama de fortunas"] = {
64707,
},
["Tremor de machaque aéreo"] = {
64710,
64715,
},
["Llama viva"] = {
64712,
101320,
101321,
101322,
101323,
361469,
361500,
361509,
364664,
369398,
370260,
370262,
377277,
383880,
385757,
390389,
399787,
401382,
412551,
418108,
421806,
421820,
421821,
421887,
423904,
424490,
424508,
428500,
428652,
430803,
430806,
430817,
},
["Llama de los cielos"] = {
64713,
64714,
},
["[DND] ReadyJoust Pose Aura"] = {
64718,
},
["Emisión de llamas"] = {
64720,
64721,
},
["Mecánico inmune de Haz ocular enfocado"] = {
64722,
},
["[DND] ReadyJoust Pose Effect"] = {
64723,
},
["Vientos sobrecalentados"] = {
64724,
64737,
64746,
66277,
66278,
76157,
},
["Gargantilla de esmeraldas"] = {
64725,
},
["Amuleto de zafiro celestial"] = {
64726,
},
["Sortija de maná rúnica"] = {
64727,
},
["Anillo escarlata"] = {
64728,
},
["Mantón de guardia de Escarcha"] = {
64729,
},
["Capa de nieve carmesí"] = {
64730,
},
["Tortuga marina"] = {
64731,
},
["Item - Death Knight T8 Melee 2P Bonus"] = {
64735,
},
["Item - Death Knight T8 Melee 4P Bonus"] = {
64736,
},
["Prueba de fe"] = {
64738,
64739,
331754,
331843,
342932,
342945,
},
["Zapa de energía"] = {
64740,
64747,
64863,
64876,
413813,
},
["Petición de Pandora"] = {
64741,
64742,
},
["Item - Death Knight T8 Tank 2P Bonus"] = {
64744,
},
["Item - Death Knight T8 Tank 4P Bonus"] = {
64745,
64748,
},
["¡Vuelve a Astranaar!"] = {
64750,
},
["Loaner Mount Dispel"] = {
64751,
},
["Item - Druid T8 Feral 2P Bonus"] = {
64752,
},
["Visualización de reaparición de brazo de Kologarn"] = {
64753,
},
["Item - Druid T8 Feral 4P Bonus"] = {
64754,
},
["Item - Druid T8 Restoration 2P Bonus"] = {
64756,
},
["Item - Druid T8 Restoration 4P Bonus"] = {
64760,
},
["Corazón de hierro"] = {
64763,
192450,
369684,
391395,
},
["El corazón del General"] = {
64764,
64765,
},
["Tromba de láseres"] = {
64766,
64769,
},
["Dañado"] = {
64770,
67323,
123818,
141340,
278402,
284433,
292841,
295519,
295520,
295524,
295525,
295526,
295528,
296738,
296739,
296740,
304473,
359696,
364440,
405319,
1282767,
1295794,
},
["Estela del cometa"] = {
64772,
64786,
},
["Armadura fundida"] = {
64774,
},
["Transformación de Sif"] = {
64778,
},
["Salto cargado"] = {
64779,
64781,
64788,
64822,
},
["[DND] Joust Music"] = {
64780,
},
["Taxi: Entrada de Azshara a La Empalizada de Mor'shan"] = {
64782,
},
["Dispositivo de desplazamiento"] = {
64783,
},
["[DND] Herald Music"] = {
64787,
},
["Azshara Entrance to Mor'Shan Ramparts Taxi Spell"] = {
64789,
},
["Sangre del dios antiguo"] = {
64790,
64792,
},
["[DND] No Music"] = {
64794,
64857,
75766,
75783,
},
["[DND] Dalaran -> Argent Tournament"] = {
64795,
},
["[DND] NPC Whisper"] = {
64798,
},
["Piedra de cólera"] = {
64800,
},
["Murloc Bomb Bot Control End"] = {
64802,
},
["Darnassus derrotado"] = {
64805,
},
["[DND] NPC Whisper - Balance"] = {
64806,
},
["[DND] NPC Whisper - Lance"] = {
64807,
},
["El Exodar derrotado"] = {
64808,
},
["Gnomeregan derrotado"] = {
64809,
},
["Forjaz derrotado"] = {
64810,
},
["Orgrimmar derrotado"] = {
64811,
},
["Sen'jin derrotado"] = {
64812,
},
["Ciudad de Lunargenta derrotado"] = {
64813,
},
["Ventormenta derrotado"] = {
64814,
},
["Cima del Trueno derrotado"] = {
64815,
},
["Entrañas derrotado"] = {
64816,
},
["Item - Druid T8 Balance 2P Bonus"] = {
64818,
},
["Salto apabullante"] = {
64819,
64820,
64942,
64943,
126902,
126903,
211835,
211852,
211863,
398676,
398678,
398829,
398938,
406287,
406289,
406291,
406363,
406382,
408117,
408959,
410417,
410418,
413114,
418125,
418126,
420960,
420961,
},
["Enojo de Elune"] = {
64823,
103919,
},
["Item - Druid T8 Balance 4P Bonus"] = {
64824,
},
["[DND] No Music - Trigger"] = {
64826,
},
["Murloc Kill Credit (Force spell to player)"] = {
64827,
},
["Threat Wipe Test"] = {
64828,
},
["[DND] Bested Trigger Gnomeregan"] = {
64830,
},
["[DND] Bested Trigger Darnassus"] = {
64831,
},
["[DND] Bested Trigger Ironforge"] = {
64832,
},
["[DND] Bested Trigger Orgrimmar"] = {
64833,
},
["[DND] Bested Trigger Sen'jin"] = {
64834,
},
["[DND] Bested Trigger Silvermoon"] = {
64835,
},
["[DND] Bested Trigger Stormwind"] = {
64836,
},
["[DND] Bested Trigger Thunder Bluff"] = {
64837,
},
["[DND] Bested Trigger Exodar"] = {
64838,
},
["[DND] Bested Trigger Undercity"] = {
64839,
},
["Puños flameantes"] = {
64842,
169804,
175341,
175345,
246907,
},
["Himno divino"] = {
64843,
64844,
70619,
125562,
131773,
282667,
282668,
},
["Caños de llamas rúnicos"] = {
64847,
64988,
},
["Runa flamante"] = {
64851,
64852,
64989,
64990,
},
["Summon Assassin Aura"] = {
64853,
},
["Item - Hunter T8 2P Bonus"] = {
64854,
},
["Item - Hunter T8 4P Bonus"] = {
64860,
},
["Disparo de precisión"] = {
64861,
244900,
428377,
},
["Invocar asesino"] = {
64862,
231604,
231620,
233221,
233235,
233236,
238646,
348745,
349921,
350062,
350064,
},
["Explosión rúnica"] = {
64864,
64945,
},
["Llama grabada rúnica"] = {
64865,
64946,
},
["Activar acechador periódico de Runa flamante"] = {
64866,
64947,
},
["Item - Mage T8 2P Bonus"] = {
64867,
},
["Praxis"] = {
64868,
},
["Item - Mage T8 4P Bonus"] = {
64869,
},
["Explosión zapadora"] = {
64873,
64875,
},
["Endurecer puños"] = {
64877,
},
["Item - Paladin T8 Retribution 2P Bonus"] = {
64878,
},
["Item - Paladin T8 Retribution 4P Bonus"] = {
64879,
},
["[DND] Squire Shut Off"] = {
64880,
},
["Item - Paladin T8 Protection 2P Bonus"] = {
64881,
},
["Item - Paladin T8 Protection 4P Bonus"] = {
64882,
},
["Égida"] = {
64883,
67631,
},
["[DND] Bested Any Fireworks"] = {
64885,
},
["[DND] Squire Cry"] = {
64886,
},
["[DND] Squire Laugh"] = {
64887,
},
["Item - Paladin T8 Holy 2P Bonus"] = {
64890,
},
["Alivio Sagrado"] = {
64891,
196779,
196781,
},
["[DND] Bested Argent Crusade"] = {
64892,
},
["[DND] Bested Trigger Argent Crusade"] = {
64893,
},
["Llanto de niño orco"] = {
64894,
},
["Item - Paladin T8 Holy 4P Bonus"] = {
64895,
},
["[DND] Player Lost  - Trigger"] = {
64896,
},
["Fundir metal"] = {
64897,
64968,
223068,
},
["Muerte instantánea de aracnópodo"] = {
64898,
64900,
},
["Símbolo de esperanza"] = {
64901,
265144,
},
["Fusión"] = {
64902,
64969,
145132,
145765,
263980,
389878,
423480,
423482,
431131,
1217954,
1217964,
1241414,
1283267,
},
["Fundir relámpagos"] = {
64903,
64970,
},
["Item - Priest T8 Shadow 2P Bonus"] = {
64906,
},
["Mente enrevesada"] = {
64907,
},
["Item - Priest T8 Shadow 4P Bonus"] = {
64908,
},
["Item - Priest T8 Healer 2P Bonus"] = {
64910,
},
["Poder disciplinado"] = {
64911,
},
["Item - Priest T8 Healer 4P Bonus"] = {
64912,
},
["Item - Rogue T8 2P Bonus"] = {
64914,
},
["Item - Rogue T8 4P Bonus"] = {
64915,
},
["Item - Shaman T8 Enhancement 2P Bonus"] = {
64916,
},
["Item - Shaman T8 Enhancement 4P Bonus"] = {
64917,
},
["Item - Shaman T8 Restoration 2P Bonus"] = {
64921,
},
["Item - Shaman T8 Restoration 4P Bonus"] = {
64922,
},
["Summon Possessed Murloc Bomb"] = {
64923,
},
["Forcecast Summon Murloc Bomb"] = {
64924,
},
["Item - Shaman T8 Elemental 2P Bonus"] = {
64925,
},
["Vermis de escarcha de Gladiador mortal"] = {
64927,
},
["Item - Shaman T8 Elemental 4P Bonus"] = {
64928,
},
["Item - Warlock T8 2P Bonus"] = {
64931,
},
["Item - Warlock T8 4P Bonus"] = {
64932,
},
["Item - Warrior T8 Protection 2P Bonus"] = {
64933,
},
["Item - Warrior T8 Protection 4P Bonus"] = {
64934,
64936,
},
["Item - Warrior T8 Melee 2P Bonus"] = {
64938,
},
["Item - Warrior T8 Melee 4P Bonus"] = {
64939,
},
["Cosmetic - Lightning Cloud Low"] = {
64965,
},
["Torreta de hielo"] = {
64966,
},
["Campo de relámpagos"] = {
64972,
132724,
132731,
136717,
136718,
137376,
137990,
138003,
309747,
378459,
378460,
},
["Caballo esquelético negro"] = {
64977,
},
["Invocar tentáculo derrotado aleatorio"] = {
64981,
282131,
},
["Invocar tentáculo triturador derrotado"] = {
64982,
},
["Invocar tentáculo constrictor derrotado"] = {
64983,
},
["Invocar tentáculo corruptor derrotado"] = {
64984,
},
["A lomos del relámpago"] = {
64986,
204357,
},
["Big Blizzard Bear [PH]"] = {
64992,
64993,
},
["Invocar Azeroth"] = {
64994,
97460,
},
["Berserk VO Trigger"] = {
64995,
},
["Recreación"] = {
64996,
1270273,
1286127,
1286323,
1287420,
1287471,
},
["Llegada"] = {
64997,
292113,
292580,
330312,
333681,
346543,
372112,
387208,
404051,
405212,
405320,
406813,
},
["Inspiración meteórica"] = {
64999,
65000,
},
["Trenza de pelo orco"] = {
65001,
},
["Recuerdo de Sif"] = {
65002,
},
["Recuerdos de amor"] = {
65003,
},
["Prontitud de los elementos"] = {
65004,
65005,
},
["Ojo de la madre de linaje"] = {
65006,
65007,
},
["Montar sobre Thessera"] = {
65009,
65423,
},
["Reducción de coste de hechizos"] = {
65010,
91171,
},
["Piedra de caldera"] = {
65011,
},
["Sello real del rey Llane"] = {
65012,
},
["Infusión de pirita"] = {
65013,
65014,
},
["Deforestation Credit"] = {
65015,
},
["Logro del Aliento de llamas"] = {
65016,
},
["Generic Quest Invisibility \"4,\" Quest"] = {
65017,
},
["Generic Quest Invisibility Detection 0 (DND)"] = {
65018,
},
["Piedra rúnica de Mjolnir"] = {
65019,
65020,
},
["New Auberdine: See Quest Invis 4"] = {
65021,
},
["[DND] Master Ends Duel"] = {
65022,
},
["Enfoque de Enjambre del guardián"] = {
65029,
},
["Aura de Robot bum 321"] = {
65032,
},
["Desgarro constrictor"] = {
65033,
},
["Veneno acídulo"] = {
65035,
},
["[DND] Create Tournament Brew"] = {
65036,
},
["[DND] Toss Tournament Brew"] = {
65039,
},
["Alguien olvidó desactivar el fuego aliado"] = {
65040,
},
["[DND] Tournament Brew Aura"] = {
65041,
},
["Teletransporte de La Prisión de Yogg-Saron"] = {
65042,
},
["Marchituelo"] = {
65046,
},
["Lighthouse Credit"] = {
65054,
},
["Magni Statue Credit"] = {
65055,
},
["Malfurion Visit Credit"] = {
65056,
},
["Ratchet Docks Credit"] = {
65057,
},
["Cairne Pyre Credit"] = {
65058,
},
["Sylvanas Visit Credit"] = {
65059,
},
["Descarga Crepuscular"] = {
65060,
78129,
84883,
103776,
103777,
186975,
343118,
343120,
343121,
},
["Teletransporte al Tranvía de Ulduar"] = {
65061,
},
["Descarga esmeralda"] = {
65063,
},
["Matriz de defensa"] = {
65070,
154916,
245259,
252242,
263868,
346579,
348080,
348081,
350419,
350827,
354682,
354686,
412737,
412738,
448230,
},
["Encadenado a los establos"] = {
65072,
},
["Compactador de basura"] = {
65073,
65106,
466336,
466337,
467109,
467132,
467135,
},
["Torre de Llamas"] = {
65075,
},
["Torre de Tormentas"] = {
65076,
},
["Torre de Escarcha"] = {
65077,
65079,
},
["Compactado"] = {
65078,
65105,
},
["Chatarra tallada"] = {
65080,
65104,
},
["Rompiendo las cadenas"] = {
65086,
272393,
272396,
272398,
272399,
},
["Visualización de sierra de recuperobot"] = {
65087,
},
["Hoja de sierra de robot chatarra"] = {
65088,
},
["Hojas de sierra"] = {
65089,
65090,
65102,
65103,
},
["Efecto de sonido de Hojas de sierra periódico"] = {
65093,
},
["Sonido de Hojas de sierra periódico"] = {
65094,
},
["Rechazo de elevador"] = {
65096,
65100,
},
["Thunder Peak: Invisibility - Alliance"] = {
65097,
},
["Thunder Peak: See Invisibility - Alliance"] = {
65098,
},
["Desplegar sierras de recuperobot"] = {
65099,
},
["Matar a todos los ensamblajes"] = {
65109,
},
["Ataque de ensamblaje"] = {
65110,
65111,
},
["Don de la Tierra"] = {
65115,
65132,
},
["Aviso de cierre de La Cámara de Archavon"] = {
65124,
},
["Capturando"] = {
65125,
84743,
97372,
97383,
97388,
97389,
98322,
98323,
98324,
112934,
124491,
124492,
133444,
156098,
166018,
184226,
184227,
184275,
184276,
190009,
190016,
223600,
244197,
253820,
253821,
253823,
253824,
254316,
255257,
256486,
258306,
317255,
318148,
319460,
321450,
332571,
334690,
334940,
334950,
335011,
336121,
336122,
336187,
345178,
357094,
471344,
1224403,
1231088,
1239174,
1280652,
},
["Brillo de fuego fatuo de Costaoscura"] = {
65127,
},
["Dead Target Missile Bug"] = {
65131,
},
["Invocar a asaltante Rompelanzas"] = {
65136,
},
["Malygos Periodic Aura"] = {
65137,
},
["Invocar vehículo de Keristrasza"] = {
65138,
},
["Montar a Keristrasza"] = {
65140,
},
["Generic Phase Shift 1"] = {
65141,
},
["Shatterspear Pass: See Quest Invis 1"] = {
65144,
},
["Shatterspear Pass: See Quest Invis 2"] = {
65145,
},
["Crear semilla de la tierra"] = {
65154,
},
["Transformación de fase 2"] = {
65157,
},
["Efecto de invocar Raíces férreas reforzadas"] = {
65158,
},
["Activar invocar Raíces férreas reforzadas"] = {
65159,
},
["Efecto de invocar Raíces férreas"] = {
65160,
},
["Activar invocar Raíces férreas"] = {
65161,
},
["Jugador monta sobre Keristrasza"] = {
65162,
},
["Velocidad +"] = {
65163,
82560,
220188,
},
["Portal Crepuscular"] = {
65164,
95012,
95013,
95014,
95209,
95210,
98094,
98109,
},
["[DND] Combatant Stun Aura"] = {
65165,
},
["Put Out The Fire: Summon Freezing Surger"] = {
65171,
},
["Thunder Peak: Invisibility - Horde"] = {
65175,
},
["Thunder Peak: See Invisibility - Horde"] = {
65176,
},
["[DND] Trigger End Combat"] = {
65177,
},
["Marea helada"] = {
65178,
},
["Shatterspear Pass: Quest Invisibility 1"] = {
65180,
},
["Phase Shift 1: Shatterspear Pass"] = {
65181,
},
["Invocar prole de Pellejo Venenoso"] = {
65183,
},
["Red Dragon Fireball Periodic"] = {
65185,
},
["Vortex: Summon Whirling Vortex"] = {
65186,
},
["Vórtice giratorio"] = {
65187,
164880,
},
["Protección de Costaoscura"] = {
65188,
},
["[DND] Defend Aura (09 seconds)"] = {
65190,
},
["Consumido"] = {
65191,
85261,
100932,
245024,
250464,
389068,
445794,
445795,
453865,
453938,
453939,
453940,
459285,
459286,
459419,
459428,
1263995,
1263997,
1299588,
},
["Protected from the Consumption"] = {
65193,
},
["Defend the Tree!: Character Script Cast From Gossip"] = {
65194,
},
["Crear aceite de Brumazote"] = {
65196,
},
["Alimentar prole de Pellejo Venenoso"] = {
65200,
65258,
65265,
},
["Ghostly Cosmetic"] = {
65202,
282117,
287328,
288296,
290508,
291175,
291176,
291177,
317493,
414412,
429079,
474318,
1263251,
1295163,
},
["Lanzar petróleo"] = {
65203,
125413,
125415,
132734,
},
["La Bestia liberada"] = {
65204,
},
["Desestabilización de matriz"] = {
65206,
65210,
},
["Desbaratar el artefacto"] = {
65207,
},
["Marchitar periódico"] = {
65212,
},
["Aura de Lanzar petróleo"] = {
65213,
},
["Inmolar señorial"] = {
65214,
},
["Conflagración infernal"] = {
65215,
},
["Venganza del Vórtice"] = {
65216,
},
["Invocar haz de luz del faro"] = {
65217,
},
["Despejar fuegos"] = {
65224,
65229,
65354,
},
["Rayo celestial"] = {
65231,
},
["Extinguir llamas"] = {
65232,
74359,
103160,
169833,
},
["Volver a El Vórtice"] = {
65233,
},
["Vortex: Whirling Vortex Ride Up & Down Aura"] = {
65234,
},
["Teletransporte a lugar seguro"] = {
65235,
220882,
303045,
303046,
303049,
303050,
339535,
},
["Charges Remaining: Summon Satchel Charge A"] = {
65236,
},
["Vortex: Lord Magmathar Kill Credit"] = {
65237,
},
["Muy bien alimentado"] = {
65247,
154295,
},
["Mares turbios"] = {
65249,
257073,
257079,
257084,
257265,
},
["Agujero de gusano"] = {
65250,
67833,
163830,
},
["Activar Agujero de gusano"] = {
65251,
},
["Mezcla de ira infinita"] = {
65252,
},
["Mezcla de la vermis de escarcha"] = {
65253,
},
["Mezcla de mojo puro"] = {
65254,
},
["Mezcla de sangrepiedra"] = {
65255,
},
["Aparición de Yoth'al"] = {
65259,
},
["Amenazar a Yoth'al"] = {
65261,
},
["Escala de equipo"] = {
65266,
65635,
65636,
66666,
66667,
66668,
87852,
91401,
},
["Construir"] = {
65273,
65275,
188126,
188127,
188128,
188129,
188130,
188131,
188132,
188133,
188134,
188135,
188136,
188137,
188138,
188139,
188140,
188141,
188142,
188143,
188145,
188146,
189327,
189328,
189329,
189330,
189331,
189332,
189333,
189334,
189335,
189336,
189337,
189338,
189339,
189340,
189341,
189342,
189343,
189344,
189345,
189346,
189347,
189348,
189349,
189350,
189351,
189352,
189353,
189354,
189355,
189356,
189365,
189366,
189367,
189368,
189369,
189370,
189371,
189372,
189373,
189374,
189376,
189377,
189378,
189379,
189380,
189381,
189382,
189383,
189384,
189385,
189388,
189390,
189391,
189392,
189393,
189394,
189395,
189396,
189397,
189398,
189399,
189400,
189401,
189402,
189403,
189404,
189405,
189406,
189407,
189408,
189409,
189410,
189411,
189412,
189413,
189414,
189415,
189416,
189417,
189418,
190713,
191189,
191190,
191191,
191942,
191981,
},
["Nube de construcción"] = {
65274,
},
["Chamuscado"] = {
65280,
194365,
196232,
244091,
245097,
411118,
1220867,
1291384,
1301410,
},
["Marcar para artefacto"] = {
65300,
},
["Venomhide Raptor Daily Counter"] = {
65302,
},
["Equipar lanzallamas"] = {
65303,
},
["El artefacto vuelve a sonar"] = {
65305,
},
["Invocar pila de tesoros enterrados"] = {
65306,
},
["Titan's Terminal Quest Complete"] = {
65310,
},
["Fallo supermasivo"] = {
65311,
},
["Black Hole Credit"] = {
65312,
},
["Cosmetic - Polymorph Impact Visual"] = {
65313,
},
["In the Hands of the Perverse: See Invisibility Quest 2"] = {
65314,
},
["In the Hands of the Perverse: See Invisibility Quest 1"] = {
65315,
},
["Impacto de Ardeanaar"] = {
65551,
},
["In the Hands of the Perverse: Quest Invisibility 1"] = {
65316,
},
["In the Hands of the Perverse: Quest Invisibility 2"] = {
65317,
},
["In the Hands of the Perverse: See Invisibility Switch 1"] = {
65318,
},
["In the Hands of the Perverse: See Invisibility Switch 2"] = {
65319,
},
["Taxi: Zoramgar a la Avanzada Grito Infernal"] = {
65320,
},
["Zoramgar a Avanzada Grito Infernal"] = {
65321,
},
["Ride Vehicle Kologarn Arms"] = {
65343,
},
["Consumido por artefacto"] = {
65344,
},
["Mina de proximidad"] = {
65345,
65346,
156379,
167311,
},
["Unbound Fire Elemental Visual"] = {
65348,
},
["Llamar a huérfano Oráculo"] = {
65352,
},
["Llamar a huérfano wolvar"] = {
65353,
},
["Niebla devoradora"] = {
65356,
},
["Gata tricolor"] = {
65358,
},
["Silbato de huérfano Oráculo"] = {
65359,
},
["Silbato de huérfano wolvar"] = {
65360,
},
["Invocar tótem reconfortante energizado"] = {
65361,
},
["Caracola ocupada"] = {
65364,
},
["Elemental de fuego remanente"] = {
65366,
65367,
65368,
},
["Elemental de fuego furibundo"] = {
65369,
},
["Enfrentarse al jugador más cercano"] = {
65371,
},
["Summon Possessed Ancient Grove Hippogryph"] = {
65372,
},
["Protección de la fauna y flora"] = {
65373,
},
["Matron Aria Credit"] = {
65374,
},
["Grizzlemaw Credit"] = {
65378,
65379,
},
["Prole de Oráculo curiosa"] = {
65381,
},
["Cachorro wolvar curioso"] = {
65382,
},
["Mount Hippogryph Cue"] = {
65383,
},
["Montar sobre hipogrifo del Páramo"] = {
65384,
},
["Grove Hippogryph Takes Off"] = {
65385,
},
["Honrar a los muertos"] = {
65386,
65495,
},
["Bronze Dragonsrhine Credit"] = {
65391,
},
["Bronze Dragonshrine Credit"] = {
65392,
},
["Flores de los muertos"] = {
65393,
},
["Ping Passenger One"] = {
65394,
187543,
},
["Sombra de Shadumbra"] = {
65396,
},
["Eye of the Vortex - Detect Quest Invisibility 1"] = {
65397,
},
["Eye of the Vortex - Detect Quest Invisibility 2"] = {
65398,
},
["Eye of the Vortex - Detect Quest Invisibility 3"] = {
65399,
},
["Empacho comatoso"] = {
65400,
},
["Force Player to Summon Mount"] = {
65401,
},
["¡Vuelve al Refugio de la Algaba!"] = {
65404,
},
["Defend the Tree!: Shade of Shadumbra's Involuntary Exit Teleport"] = {
65405,
},
["Favor de la diosa"] = {
65408,
},
["En la pesadilla"] = {
65409,
},
["Defend the Tree!: Shade of Shadumbra's Low Health Boss Emote"] = {
65413,
},
["Demoledor Grito de Guerra explota"] = {
65417,
},
["Force Cast Ride Thessera (Cave)"] = {
65424,
},
["Eye of the Vortex - Detect Quest Invisibility 4"] = {
65425,
},
["Merodear"] = {
65426,
},
["Invocar sumo Oráculo Soo-lito"] = {
65428,
},
["Artefacto explota"] = {
65429,
},
["Invocar anciano Kekek"] = {
65430,
},
["Dan's Change Vehicle"] = {
65431,
},
["Tendril from Below: Base Effect"] = {
65432,
},
["Lanzar explosivo de Rotagiro"] = {
65433,
65550,
},
["Submerge & Despawn"] = {
65434,
},
["Reconstruir artefacto"] = {
65435,
},
["Elekk rosa tamaño pinta"] = {
65436,
65437,
},
["Deflagración de vagón roto"] = {
65438,
},
["Vermis de escarcha de Gladiador furioso"] = {
65439,
},
["Explotar vagón: haz"] = {
65440,
},
["Remove See Invis"] = {
65445,
99671,
},
["Tendril from Below: Constrict Cover"] = {
65447,
},
["Tendril from Below: Constrict Ride Vehicle"] = {
65448,
},
["Master's Glaive Intelligence Credit"] = {
65449,
65463,
},
["Oprimir"] = {
65450,
71816,
78340,
151800,
},
["Utilizando controlador de minizepelín"] = {
65451,
},
["Abrazo del viento"] = {
65453,
},
["Pan de muerto"] = {
65454,
},
["Explode Demon Trigger"] = {
65456,
},
["Explode Demon Shrink"] = {
65457,
},
["Defend the Tree!: Shade of Shadumbra's Boss Emote Controller"] = {
65458,
},
["Vela de espíritu"] = {
65459,
65460,
},
["Montar Ardeanaar"] = {
65461,
},
["Explode Demon Shrink Countdown"] = {
65462,
},
["Defend the Tree!: Shade of Shadumbra's Involuntary Exit Teleport Controller"] = {
65464,
},
["Defend the Tree!: Quest Completion - Exit Shade of Shadumbra"] = {
65465,
},
["Montar sobre kodo de caravana"] = {
65466,
},
["Explode Demon Trigger Countdown"] = {
65467,
},
["Montar sobre jinete del viento"] = {
65469,
},
["Force Master Ride Wind Rider"] = {
65470,
},
["Invocar jinete del viento"] = {
65478,
333254,
398238,
403029,
},
["¡Vuelve a la base!"] = {
65481,
},
["Soltar desde fase"] = {
65484,
},
["Mount Caravan Kodo Cue (Part 01)"] = {
65485,
},
["Invocar kodo parte 1"] = {
65486,
},
["Lanzar explosivo"] = {
65489,
117631,
},
["Armado y peligroso"] = {
65491,
},
["Arre"] = {
65493,
96609,
96745,
},
["Llamar a un kodo de carga"] = {
65494,
},
["Invocar asaltante Crines de Acero enfurecido"] = {
65496,
},
["Quest Invisibility Detection 3"] = {
65497,
},
["See Invis Quest Aura"] = {
65498,
},
["Quest Invisibility 3"] = {
65499,
},
["Invocar compañero de juegos Aleta Invernal"] = {
65500,
},
["Invocar compañero de juegos de Avalancha"] = {
65501,
},
["Playmates Credit"] = {
65502,
65503,
},
["Activador de fase de constelación"] = {
65508,
},
["Efecto de fase de constelación"] = {
65509,
},
["Gossip NPC Appearance - Brewfest"] = {
65511,
},
["Marcar huérfano Oráculo"] = {
65512,
},
["Marcar huérfano wolvar"] = {
65513,
},
["Limpiar lágrima de Elune"] = {
65514,
},
["Krolg's Hut: Area Applied Force Reaction"] = {
65515,
},
["Invocar cazadora centinela"] = {
65517,
},
["Cosmetic - Moonfire Visual (Impact Only - Large)"] = {
65518,
},
["A Trip to the Moonwell: Cleanse Elune's Tear 02"] = {
65519,
},
["Gossip NPC Appearance - Winter Veil"] = {
65522,
},
["Gossip NPC Appearance - Default"] = {
65523,
},
["Gossip NPC Appearance - Lunar Festival"] = {
65524,
},
["Gossip NPC Appearance - Hallow's End"] = {
65525,
},
["Gossip NPC Appearance - Midsummer"] = {
65526,
},
["Gossip NPC Appearance - Spirit of Competition"] = {
65527,
},
["Gossip NPC Appearance - Pirates' Day"] = {
65528,
},
["Gossip NPC Appearance - Day of the Dead (DotD)"] = {
65529,
},
["Sentinel Kill Credit"] = {
65530,
},
["Alexstrasza Credit"] = {
65531,
65532,
},
["Thrower Kill Credit"] = {
65537,
},
["Invocar lanzagujas"] = {
65538,
282490,
},
["Marcar lanzador"] = {
65539,
},
["Ban'ethil Barrow Den: See Quest Invis 1"] = {
65548,
},
["Ban'ethil Barrow Den: See Quest Invis 2"] = {
65549,
},
["CSA Dummy Effect Self 2"] = {
65552,
},
["CSA Dummy Effect Self 3"] = {
65553,
},
["CSA Dummy Effect Self 4"] = {
65554,
},
["CSA Dummy Effect Self 5"] = {
65555,
},
["Dismount Caravan Kodo Cue (Part 01)"] = {
65557,
},
["Guiding Mist Visual"] = {
65558,
},
["Invocar bruma orientadora"] = {
65560,
},
["AICast Summon Guiding Mist"] = {
65562,
},
["CSA Dummy Effect Self 6"] = {
65563,
},
["Great One Credit"] = {
65564,
},
["Hemet Credit"] = {
65565,
},
["Summon Blastraaar Bunny"] = {
65568,
},
["Tendril from Below: Constrict Cover vs. NPC"] = {
65569,
},
["Ofrenda de cristal"] = {
65571,
},
["Gossip NPC - Sanctuary Check"] = {
65572,
},
["Alarmado"] = {
65575,
336649,
},
["¡Acribillado!"] = {
65576,
67531,
},
["¡Justo en el ojo!"] = {
65578,
},
["Aterrizar Thessera"] = {
65579,
},
["Red de Grol'dom"] = {
65580,
},
["Atrapado en red"] = {
65581,
},
["Preparando rifle de aire comprimido"] = {
65582,
},
["Remove Phase"] = {
65583,
},
["Crecimiento de naturaleza"] = {
65584,
},
["¡Punto de perdigón!"] = {
65591,
},
["[DND] Pellet Point Visual"] = {
65592,
},
["[DND] Pellet Points Visual Max"] = {
65593,
},
["Cancelar Agarre pétreo"] = {
65594,
},
["Invocar Crines de Acero atado"] = {
65595,
},
["Hogtied Razormane Rope"] = {
65596,
},
["Bomba de luz"] = {
65598,
},
["Get a Hogtied Razormane"] = {
65599,
},
["Golpéame"] = {
65600,
100446,
},
["Arrastrar jabaespín Crines de Acero"] = {
65601,
},
["Venganza de Elune"] = {
65602,
66163,
241238,
},
["Entregar Crines de Acero atado"] = {
65603,
},
["Invocar aliado de la naturaleza"] = {
65604,
},
["Semilla detonadora"] = {
65605,
65624,
},
["Sanación de luz de luna"] = {
65606,
},
["Gafas birratizadoras"] = {
65607,
},
["Razormane Dragging Aura"] = {
65608,
},
["w"] = {
65609,
},
["Razormane Dragging Trigger"] = {
65610,
},
["Lanzar muñeca de trapo"] = {
65611,
65613,
65614,
},
["Corazón corrupto"] = {
65615,
300435,
},
["Mantener muñeca de trapo"] = {
65616,
},
["Estado de Mantener muñeca de trapo"] = {
65617,
},
["Pregúntame"] = {
65618,
},
["Pégame"] = {
65619,
},
["Dame un puñetazo"] = {
65620,
},
["Hazme cosquillas"] = {
65621,
},
["Vara de Dartol"] = {
65622,
65752,
},
["Inclínate ante mí"] = {
65623,
},
["Angelito"] = {
65628,
},
["Desagradable"] = {
65629,
},
["Starfall State Visual"] = {
65630,
74265,
},
["Soleado"] = {
65631,
333570,
1256770,
},
["Visualización de Eclipse"] = {
65632,
},
["Visualización de lanzamiento Arcano"] = {
65633,
},
["Charm Break Hardcoded"] = {
65634,
},
["Gran elekk rojo"] = {
65637,
},
["Sable de la luna presto"] = {
65638,
},
["Halcón zancudo rojo presto"] = {
65639,
},
["Corcel gris presto"] = {
65640,
},
["Gran kodo dorado"] = {
65641,
},
["Turbozancudo"] = {
65642,
},
["Carnero violeta presto"] = {
65643,
},
["Raptor morado presto"] = {
65644,
},
["Caballo de guerra esquelético blanco"] = {
65645,
},
["Lobo burdeos presto"] = {
65646,
},
["Bomba fétida de bromista"] = {
65649,
},
["Tiro con arco de centinela de Astranaar"] = {
65650,
},
["Activar bomba fétida"] = {
65652,
},
["Misil de bomba fétida"] = {
65653,
},
["Summon Doomchucker"] = {
65655,
},
["Invocar Sombra de los Kaldorei"] = {
65656,
65668,
65672,
65674,
65676,
},
["Forcecast Summon Shade of the Kaldorei"] = {
65657,
65678,
65679,
65680,
65681,
},
["Sin grímpola"] = {
65659,
},
["Invocar kodo parte 2"] = {
65662,
},
["Llamar a un kodo de carga 2"] = {
65663,
},
["Raptor Pellejo Venenoso 1,25"] = {
65664,
},
["Raptor Pellejo Venenoso 1,50"] = {
65665,
},
["Raptor Pellejo Venenoso 1,75"] = {
65666,
},
["Mount Caravan Kodo Cue (Part 02)"] = {
65669,
},
["Combustible de guerra azul"] = {
65673,
},
["Lleno"] = {
65675,
65677,
359057,
359071,
359725,
},
["Guerra-bot"] = {
65682,
},
["Combustible de guerra rojo"] = {
65683,
},
["Esencia de la oscuridad"] = {
65684,
272277,
},
["[DND] Warbot Lightning"] = {
65685,
65718,
},
["Esencia de la Luz"] = {
65686,
220356,
},
["[DND] Warbot - Periodic Aura -  Lightning - Red"] = {
65687,
},
["Interrupción de Flooz"] = {
65688,
},
["[DND] Warbot - Periodic Aura - Lightning Blue"] = {
65689,
},
["[DND] Warbot - Periodic Trigger - Blue"] = {
65690,
},
["[DND] Warbot - Periodic Aura - Blue"] = {
65691,
},
["Invocar Filo Ardiente"] = {
65692,
96513,
96786,
},
["[DND] Warbot - Trigger - Move To Battle-Bot"] = {
65693,
},
["[DND] Warbot Melee"] = {
65694,
},
["Dismount Caravan Kodo Cue (Part 02)"] = {
65695,
},
["Invocar perseguir objetivo"] = {
65696,
65701,
96783,
96784,
96938,
96939,
},
["The Skunkworks/Silverwind Refuge: See Invisibility - Alliance"] = {
65697,
},
["[DND] Warbot - Periodic Aura - Red"] = {
65698,
},
["[DND] Warbot - Periodic Trigger - Red"] = {
65699,
},
["Flooz Test"] = {
65700,
},
["Summon Chase Targets Cue"] = {
65702,
96782,
},
["[DND] Warbot Suicide"] = {
65703,
},
["Machaque de cara"] = {
65704,
96792,
131090,
},
["Impacto de Flooz"] = {
65706,
},
["[DND] Warbot Damage Self"] = {
65707,
},
["Atacar cola"] = {
65708,
70865,
96785,
115559,
},
["Bolyun's Camp: Invisibility 01"] = {
65709,
},
["Bolyun's Camp: Invisibility 02"] = {
65710,
},
["Aura de esencia de la luz"] = {
65712,
},
["Golpear a asaltante en la cara"] = {
65713,
96806,
},
["Bolyun's Camp: See Invisibility 01"] = {
65714,
},
["Bolyun's Camp: See Invisibility 02"] = {
65715,
},
["In a Bind: See Invisibility Switch 1"] = {
65716,
},
["In a Bind: See Invisibility Switch 2"] = {
65717,
},
["Oscuridad potenciada"] = {
65724,
},
["[DND] Explosion"] = {
65725,
},
["Asesina de Vallefresno invisible"] = {
65726,
},
["The Shrine of Aessina: Quest Phase Shift I"] = {
65727,
},
["Efecto de portal: Península del Fuego Infernal, Alianza"] = {
65728,
},
["Efecto de portal: Península del Fuego Infernal, Horda"] = {
65729,
},
["The Last Stand: Quest Complete"] = {
65731,
},
["The Shrine of Aessina: See Invisibility 01"] = {
65732,
},
["The Last Stand: Invisibility 01"] = {
65733,
},
["Cosmetic - Blacksmith Smoke (Chest)"] = {
65734,
},
["Escabullida del asesino"] = {
65736,
},
["Jinx's Goggles Dummy Aura"] = {
65738,
},
["Rayo de detección de elfos de Jinx"] = {
65739,
},
["Colocar estandarte Sangradientes"] = {
65740,
},
["Wellspring Hovel: See Quest Invis 1"] = {
65742,
},
["Upper Deck - Chicken Mount"] = {
65744,
},
["Senda de Cenarius"] = {
65745,
174063,
211370,
},
["Luz potenciada"] = {
65748,
},
["Invocar guía de Tonga"] = {
65751,
},
["Ojos de Tonga"] = {
65753,
},
["[DND] Warbot Attack Aura"] = {
65755,
},
["True Power of the Rod: See Invisibility 3 - Alliance"] = {
65756,
},
["True Power of the Rod: Character Force Cast From Gossip"] = {
65757,
},
["True Power of the Rod: Quest Invisibility 3"] = {
65758,
},
["Comenzar ¡Eres la bomba!"] = {
65759,
},
["Invocar trituradora modificada"] = {
65760,
},
["Garras extraafiladas"] = {
65762,
},
["Invocar espíritu de Tonga"] = {
65763,
},
["Force Master Ride Shredder"] = {
65764,
},
["Oleada de Luz"] = {
65766,
109186,
114255,
128654,
176640,
176666,
1247200,
},
["Oleada de luz"] = {
65767,
452339,
452340,
1251616,
1251621,
},
["Oleada oscura"] = {
65769,
254194,
254200,
254202,
254204,
270340,
270341,
361633,
1295603,
1295606,
},
["Summon Ashenvale Guardian 00"] = {
65770,
},
["Thunderhead Summit Quest Start"] = {
65771,
},
["Thunderhead Summit Quest Credit"] = {
65773,
},
["Escarabajo de enjambre"] = {
65774,
},
["Mandíbulas empapadas en ácido"] = {
65775,
},
["Bola de chicle rosa"] = {
65780,
},
["Efecto de bola de chicle rosa"] = {
65781,
},
["Crear bola de chicle rosa"] = {
65782,
},
["Piñata ogra"] = {
65783,
},
["En marcha"] = {
65784,
},
["Generic Eject All Passengers"] = {
65785,
},
["Lanzar hoja de sierra"] = {
65786,
67212,
},
["Montón de caramelos"] = {
65788,
1262890,
},
["Bola de la luz pasiva"] = {
65794,
66312,
},
["Luz desatada"] = {
65795,
68997,
68999,
177264,
264652,
264654,
334447,
},
["Bola de la oscuridad pasiva"] = {
65796,
66314,
},
["Aturdimiento de trituradora"] = {
65803,
},
["Plantar estandarte de la Horda"] = {
65804,
248105,
},
["Summon Ashenvale Archers 00"] = {
65805,
},
["Tiro con arco de arquera de Vallefresno"] = {
65806,
},
["Oscuridad desatada"] = {
65808,
405661,
},
["Efecto 2 de esencia de la luz"] = {
65811,
},
["Efecto de Lluvia de estrellas"] = {
65822,
},
["Summon Ashenvale Archers 01"] = {
65823,
},
["Summon Ashenvale Archers 02"] = {
65824,
},
["Clic neutral de estandarte de aeropuerto"] = {
65825,
},
["Clic neutral de estandarte de los muelles"] = {
65826,
},
["Efecto 2 de Esencia de la oscuridad"] = {
65827,
},
["Oleada de velocidad"] = {
65828,
},
["Summon Ashenvale Guardian 01"] = {
65829,
},
["Summon Ashenvale Archers 03"] = {
65830,
},
["Condición de la bomba: Excelente"] = {
65831,
65898,
},
["Condición de la bomba: 80%"] = {
65832,
},
["Condición de la bomba: 60%"] = {
65833,
},
["Condición de la bomba: 40%"] = {
65834,
},
["Condición de la bomba: Crítica"] = {
65835,
},
["Hechizo de salida de trituradora con otro propósito"] = {
65836,
},
["Latigazo de vid"] = {
65837,
231454,
362934,
},
["Master Dummy 80%"] = {
65838,
},
["Master Dummy 60%"] = {
65839,
},
["Master Dummy 40%"] = {
65840,
},
["Master Dummy 20%"] = {
65841,
},
["Esporas desagradables"] = {
65842,
},
["Summon Ashenvale Archers 04"] = {
65844,
},
["Summon Ashenvale Archers 05"] = {
65845,
},
["Summon Ashenvale Guardian 02"] = {
65846,
},
["Summon Ashenvale Guardian 03"] = {
65847,
},
["Summon Ashenvale Guardian 04"] = {
65848,
},
["Plantar cultivo de hongos"] = {
65849,
},
["Summon Ashenvale Archers 06"] = {
65850,
},
["Summon Ashenvale Archers 07"] = {
65851,
},
["Summon Ashenvale Guardian 05"] = {
65852,
},
["Summon Ashenvale Guardian 06"] = {
65853,
},
["Enjambre de insectos"] = {
65855,
83017,
114506,
114512,
114515,
118073,
125010,
131394,
165154,
182907,
210507,
215169,
247076,
353652,
415462,
},
["Escudo de la luz"] = {
65858,
},
["Escarcha permanente"] = {
65872,
65882,
66185,
66193,
68786,
70326,
86081,
86082,
207200,
341932,
341933,
372736,
372739,
421173,
461089,
},
["Autorrechazo"] = {
65873,
105528,
117525,
287141,
348481,
},
["Escudo de la oscuridad"] = {
65874,
117697,
219646,
1302825,
},
["Pacto de las Gemelas"] = {
65875,
65876,
},
["Poder de las Gemelas"] = {
65879,
65916,
},
["Trampa de Escarcha"] = {
65880,
72215,
72216,
80018,
128951,
165769,
},
["Bomba de sanación"] = {
65886,
69361,
69554,
88394,
88395,
},
["Reparar bomba"] = {
65887,
},
["Summon Ashenvale Archers 08"] = {
65888,
},
["Summon Ashenvale Archers 09"] = {
65889,
},
["Summon Ashenvale Archers 10"] = {
65890,
},
["Summon Ashenvale Archers 11"] = {
65891,
},
["Summon Ashenvale Archers 12"] = {
65892,
},
["Summon Ashenvale Archers 13"] = {
65893,
},
["Summon Ashenvale Guardian 07"] = {
65894,
},
["Summon Ashenvale Guardian 08"] = {
65895,
},
["Summon Ashenvale Guardian 09"] = {
65896,
},
["Summon Ashenvale Guardian 10"] = {
65897,
},
["Master Dummy Healed"] = {
65899,
},
["Summon Ashenvale Guardian 11"] = {
65900,
},
["Summon Ashenvale Guardian 12"] = {
65901,
},
["Summon Ashenvale Guardian 13"] = {
65902,
},
["Summon Ashenvale Guardian 14"] = {
65903,
},
["Summon Ashenvale Archers 14"] = {
65904,
},
["Summon Ashenvale Archers 15"] = {
65905,
},
["Summon Ashenvale Archers 16"] = {
65906,
},
["Summon Ashenvale Guardian 15"] = {
65907,
},
["Summon Ashenvale Guardian 16"] = {
65908,
},
["Summon Ashenvale Guardian 17"] = {
65909,
},
["Summon Ashenvale Guardian 18"] = {
65910,
},
["Enable Vehicle Abilities"] = {
65911,
},
["Luz de luna"] = {
65912,
66164,
102479,
260478,
299283,
425004,
425006,
},
["Deshabilitar trituradora"] = {
65914,
281974,
},
["Remove Player Aura"] = {
65915,
},
["Gallo mágico"] = {
65917,
66122,
66123,
66124,
},
["Persecución de púas"] = {
65920,
65921,
65922,
65923,
66169,
66170,
66181,
67470,
},
["Asalto inexorable"] = {
65925,
278662,
278670,
},
["Carga aturdidora"] = {
65929,
156437,
},
["Enfrentarse al jugador más cercano 2"] = {
65933,
},
["Criatura: emoción: eructo"] = {
65937,
},
["Zoom 15"] = {
65942,
},
["Zoom 30"] = {
65944,
},
["Zoom 5"] = {
65945,
},
["Presura Val'kyr"] = {
65949,
},
["Toque de la Luz"] = {
65950,
125561,
385349,
385352,
385354,
},
["Invocar can de sangre gilneano"] = {
65953,
},
["Experiencia"] = {
65964,
180419,
225517,
255249,
347495,
347496,
347497,
347498,
347499,
357445,
357447,
357448,
362986,
372463,
372464,
372466,
372924,
373417,
373418,
373419,
373420,
386816,
1270182,
},
["Agazapar + Miedo"] = {
65965,
},
["Bamm Megabomb: Shooting - Cosmetic"] = {
65977,
},
["Arma Lengua de Fuego"] = {
65979,
78150,
78273,
160098,
160099,
318038,
319778,
334294,
420257,
420281,
1265363,
},
["Sumersión de Anub'arak"] = {
65981,
},
["Atracción de marea"] = {
65984,
286991,
},
["Permanent Feign Death (Root Silence Pacify)"] = {
65985,
},
["Arma vorágine"] = {
65986,
65988,
78152,
78153,
159513,
187880,
187881,
187890,
295547,
295548,
344179,
412692,
420263,
420266,
467442,
1219440,
},
["Destrucción del churumbele"] = {
65996,
},
["VOLUNTARY Exit Spell"] = {
65999,
},
["People-Ported"] = {
66002,
},
["Mano de protección"] = {
66009,
87772,
150630,
151703,
},
["Tajo congelante"] = {
66012,
},
["Frío penetrante"] = {
66013,
1290934,
1295954,
1297952,
1310662,
},
["Absorber corrupción"] = {
66015,
},
["Explotar mina de trituradora"] = {
66016,
},
["Muerte detonante"] = {
66022,
},
["Echar red a trituradora"] = {
66024,
},
["Aura de Muerte detonante"] = {
66025,
},
["Quemar red"] = {
66026,
},
["Forcecast Vengeance of Elune"] = {
66027,
},
["Grunty"] = {
66030,
67370,
},
["Autorrechazo 5"] = {
66033,
301642,
399938,
},
["Abrir la puerta del Túmulo de Ban'ethil"] = {
66039,
},
["Forcecast Summon Gilnean Bloodhound"] = {
66040,
},
["Vórtice de la luz"] = {
66046,
66048,
},
["Lúpulo enano fresco"] = {
66050,
},
["Lúpulo goblin fresco"] = {
66051,
},
["Lúpulo de la Fiesta de la Cerveza fresco"] = {
66052,
},
["Vórtice de la oscuridad"] = {
66058,
66059,
},
["Creature Special 2 Dummy Cooldown"] = {
66061,
},
["Punta de las Gemelas"] = {
66069,
66075,
},
["Trabazón con la Naturaleza"] = {
66071,
170856,
247563,
},
["Ataque de las Gemelas Val'kyr"] = {
66072,
66073,
},
["Efecto de portal: Península del Fuego Infernal: Error: Nivel demasiado bajo"] = {
66074,
},
["Bullet Summon Trigger"] = {
66077,
},
["Light Bullet Summon Effect"] = {
66078,
},
["Aura de guardiana cazadora"] = {
66080,
},
["Huntress Guardian Effect"] = {
66082,
},
["Flechas de relámpagos"] = {
66083,
66084,
66085,
66095,
},
["Hipogrifo de El Pacto de Plata"] = {
66087,
},
["Dracohalcón Atracasol"] = {
66088,
},
["Corcel Quel'dorei"] = {
66090,
},
["Halcón zancudo Atracasol"] = {
66091,
},
["Vermizo fulgurante"] = {
66096,
66101,
66102,
},
["Rocket Scouting: Summon Short Range Goblin Probe"] = {
66106,
},
["Dark Bullet Summon Effect"] = {
66107,
},
["Montar en sonda goblin de corto alcance"] = {
66108,
},
["Rocket Scouting: Rocket Blast"] = {
66110,
},
["Mano de libertad"] = {
66115,
},
["Sujetar llave"] = {
66119,
},
["Crear marca de Honor Grito de Guerra (empate)"] = {
66126,
},
["Up, Up & Away!: Kill Credit + Explosion"] = {
66127,
},
["Frenesí de araña"] = {
66128,
66129,
},
["Forcecast Summon Sentinel Huntress"] = {
66130,
},
["Empatía gemela"] = {
66132,
66133,
},
["Goblin Escape Pods: Summons Controller"] = {
66136,
},
["Goblin Escape Pods: Summon Live Goblin Survivor"] = {
66137,
},
["Goblin Escape Pods: Summon Dead Goblin Survivor"] = {
66138,
},
["Creature - Ogre - Wear Pirate Hat (DGK)"] = {
66139,
},
["Light Bullet Summon Trigger"] = {
66140,
},
["Dark Bullet Summon Trigger"] = {
66141,
},
["Bomb-Throwing Monkey: Cosmetic Throw Bomb"] = {
66142,
},
["Do it Yourself: Cat's Mark - Sudsy"] = {
66146,
},
["Bullet Controller Periodic"] = {
66149,
},
["Bullet Controller Summon Periodicc Effect Light"] = {
66150,
},
["Bullet Controller Summon Effect Dark"] = {
66151,
},
["Bullet Controller Summon Periodic Trigger Light"] = {
66152,
},
["Bullet Controller Summon Periodic Trigger Dark"] = {
66153,
},
["Crear esquemas de barco"] = {
66155,
},
["Defensor honorable"] = {
66157,
68652,
},
["Colocar bomba lapa"] = {
66165,
},
["Cancel Vengeance of Elune"] = {
66166,
},
["Marioneta macabra"] = {
66175,
},
["Romper esposas"] = {
66176,
},
["Runa constante"] = {
66187,
},
["Golpe letal de mano izquierda"] = {
66188,
283547,
},
["Pregolpe"] = {
66189,
},
["Activation Trigger"] = {
66194,
},
["Golpe de Escarcha de mano izquierda"] = {
66196,
},
["Llama de la Legión"] = {
66197,
66199,
66200,
66201,
66877,
184289,
184290,
457430,
457431,
},
["Asolar con mano izquierda"] = {
66198,
},
["Sonar cuerno de señales de pirata"] = {
66204,
},
["Immunity Trigger"] = {
66205,
},
["Nivel"] = {
66208,
},
["Toque de Jaraxxus"] = {
66209,
},
["Maldición del infierno"] = {
66210,
66211,
},
["Insignia Lobo Gélido"] = {
66213,
66214,
},
["Invocar árbol de fuego"] = {
66219,
66225,
},
["Jinx Timer"] = {
66220,
},
["Jinx Reset"] = {
66221,
},
["Fizel"] = {
66222,
},
["Motín completado"] = {
66226,
},
["Ver portal de pilares de fuego"] = {
66234,
},
["Incinerar carne"] = {
66237,
66243,
},
["Teletransporte a: Torneo Argenta"] = {
66238,
},
["Estandarte del cruzado Argenta"] = {
66241,
},
["Inferno ardiente"] = {
66242,
},
["Fragmentos de pedrusco"] = {
66247,
},
["Azote de pedrusco"] = {
66249,
145519,
},
["Pasa el pavo"] = {
66250,
},
["Erupción infernal"] = {
66252,
66253,
66255,
66258,
100749,
207881,
207883,
207887,
211457,
248253,
410020,
411647,
},
["Invocar ciclón de fuego"] = {
66254,
},
["Canal ocular"] = {
66256,
},
["Tiro con arco"] = {
66257,
},
["Pasa el relleno"] = {
66259,
},
["Pasa la tarta"] = {
66260,
},
["Pasa los arándanos"] = {
66261,
},
["Pasa las batatas"] = {
66262,
},
["Portal abisal"] = {
66263,
66264,
66269,
104625,
104648,
150795,
150796,
150797,
155062,
186951,
224363,
233246,
233247,
267217,
267218,
303980,
303981,
303982,
303986,
303987,
418544,
1245168,
1251809,
1251814,
1256205,
},
["Bombas de seforio"] = {
66265,
},
["Acelerón de velocidad automático"] = {
66267,
},
["Colocar una bomba de seforio"] = {
66268,
},
["Codocad tdampa de daptod"] = {
66280,
},
["Punta de dolor giratoria"] = {
66281,
66283,
66285,
66316,
68727,
},
["Gemido de tdampa pada daptodes"] = {
66282,
},
["Llenad tdampa de daptod"] = {
66286,
},
["Montar sobre vehículo de Maestra de dolor"] = {
66287,
},
["Atiborrado con batatas"] = {
66292,
},
["Atiborrado con relleno"] = {
66293,
},
["Atiborrado con tarta"] = {
66294,
},
["Atiborrado con arándanos"] = {
66295,
},
["Velo de sombras"] = {
66296,
66305,
274634,
307202,
362264,
362265,
362266,
459292,
1250738,
1250833,
},
["Tocar bocina"] = {
66298,
},
["Radio"] = {
66299,
},
["A fondo"] = {
66300,
},
["Rolling with my Homies: Hot Rod - Knockback"] = {
66301,
},
["Traje de peregrino"] = {
66303,
},
["Sombrero de peregrino"] = {
66304,
},
["Atontador de cinturón goblin To-2-en-1"] = {
66306,
},
["Recién despertado"] = {
66311,
},
["[DND] Spawn Grow"] = {
66321,
102754,
},
["Fourth and Goal: Summon Deathwing"] = {
66322,
},
["Perforador nerubiano"] = {
66324,
66332,
66333,
},
["Efecto de ataque de Lord Jaraxxus"] = {
66326,
},
["Ataque de Lord Jaraxxus"] = {
66327,
},
["Send Local Event 21959 to Stonetalon Spider"] = {
66329,
},
["Pisotón pasmante"] = {
66330,
},
["Beso de la Maestra"] = {
66334,
66335,
66336,
66359,
66425,
},
["Ojo de Zul regio"] = {
66338,
},
["Invocar escarabajo"] = {
66339,
66340,
310660,
},
["Salto a mano"] = {
66342,
},
["Spectator - Force Chant"] = {
66345,
66348,
66349,
66350,
66352,
66353,
66354,
66355,
66356,
66357,
},
["Grímpola de Lunargenta"] = {
66360,
},
["Grímpola de la Cruzada Argenta"] = {
66361,
},
["Grímpola de El Exodar"] = {
66362,
},
["Grímpola de Forjaz"] = {
66363,
},
["Grímpola de la Espada de Ébano"] = {
66364,
},
["Grímpola de Entrañas"] = {
66365,
},
["Grímpola de Gnomeregan"] = {
66366,
},
["Grímpola de Ventormenta"] = {
66367,
},
["Grímpola de Darnassus"] = {
66368,
},
["Grímpola de Orgrimmar"] = {
66369,
},
["Grímpola de Cima del Trueno"] = {
66370,
},
["Grímpola de Sen'jin"] = {
66371,
},
["[DND] Pass The Cranberries Achievement"] = {
66372,
},
["[DND] Pass The Turkey Achievement"] = {
66373,
},
["[DND] Pass The Pie Achievement"] = {
66374,
},
["[DND] Pass The Stuffing Achievement"] = {
66375,
},
["[DND] Pass The Sweet Potatoes Achievement"] = {
66376,
},
["Tajo shivaísta"] = {
66378,
},
["[DND] Argent Raid - Spectator - Force Response - Salute"] = {
66382,
66383,
},
["[DND] Argent Raid - Spectator - Force Response - Cheer"] = {
66384,
66385,
},
["[DND] Argent Raid - Spectator - Force Response - Rude"] = {
66386,
66387,
},
["Dar la extremaunción"] = {
66390,
},
["Spectator - FX - Trigger - Fireworks - Orc"] = {
66391,
},
["Bólido"] = {
66392,
},
["Rolling with my Homies: Summon Hot Rod"] = {
66393,
},
["Argent Raid - Fireworks - Red"] = {
66400,
},
["Spectator - FX - Trigger - Fireworks - Human"] = {
66401,
},
["Argent Raid - Fireworks - Blue"] = {
66402,
},
["Rolling with my Homies: Invisibility 01 - \"Ace\""] = {
66403,
},
["Rolling with my Homies: Invisibility 02 - \"Gobber\""] = {
66404,
},
["Rolling with my Homies: Invisibility 03 - \"Izzy\""] = {
66405,
},
["¡Snoboldado!"] = {
66406,
},
["Sacudir"] = {
66408,
86145,
273193,
289539,
317511,
444659,
444841,
454765,
1254354,
1254378,
},
["Argent Raid - Spectator - Master - FX - Fireworks"] = {
66409,
},
["Argent Raid - Spectator - Master - FX - Cheer"] = {
66410,
},
["Invocar apoderado Tualiq"] = {
66411,
},
["Invocar espíritu Tualiq"] = {
66412,
},
["Invocar grifo Argenta de torneo"] = {
66413,
},
["Attack Me Periodic Aura"] = {
66416,
96781,
115599,
154970,
156403,
},
["Argent Raid - Spectator - Master - FX - Salute"] = {
66417,
},
["Argent Raid - Spectator - Master - FX - Rude"] = {
66420,
},
["Attack Me Cue"] = {
66421,
96780,
115598,
154969,
156402,
},
["Argent Raid - Spectator - Master - FX - Chant"] = {
66423,
66457,
66677,
},
["Just Got Mounted"] = {
66424,
96809,
115633,
},
["Attacker Just Left"] = {
66426,
96779,
115634,
},
["Ojo de Zul resistente"] = {
66428,
},
["Ojo de Zul liviano"] = {
66429,
},
["Ojo de Zul dentado"] = {
66431,
},
["Piedra de terror intemporal"] = {
66432,
},
["Ojo de Zul fuerte"] = {
66434,
},
["Ojo de Zul brumoso"] = {
66435,
},
["Ojo de Zul de relámpagos"] = {
66439,
},
["Ojo de Zul radiante"] = {
66441,
},
["Ojo de Zul energizado"] = {
66442,
},
["Ojo de Zul destrozado"] = {
66443,
},
["Ojo de Zul turbio"] = {
66445,
},
["Rubí cárdeno luminoso"] = {
66446,
},
["Rubí cárdeno llamativo"] = {
66447,
},
["Rubí cárdeno delicado"] = {
66448,
},
["Rubí cárdeno preciso"] = {
66450,
},
["Ámbar del rey sutil"] = {
66452,
},
["Rubí cárdeno ostentoso"] = {
66453,
},
["Argent Raid - Spectator - Master - FX - Confetti"] = {
66460,
},
["Argent Raid - Spectator - Master - FX - Random All"] = {
66461,
},
["Player On Tournament Flying Mount"] = {
66475,
},
["Festín generoso"] = {
66476,
66486,
},
["Festín"] = {
66477,
115642,
115643,
133493,
159953,
159954,
160744,
175216,
201599,
201600,
207073,
236497,
236574,
236575,
259451,
259459,
289535,
290464,
297058,
298777,
300661,
300663,
308457,
308460,
313309,
313312,
377897,
437093,
450523,
451937,
455403,
455404,
1217241,
1217247,
1217252,
1262511,
1269223,
1310096,
},
["Invocar maleante Tronaforjado"] = {
66491,
},
["Máquina topo Tronaforjado"] = {
66492,
},
["Veta vil"] = {
66493,
66494,
66519,
84390,
84391,
84392,
181188,
181190,
181193,
186554,
190080,
190081,
190083,
190086,
},
["Inferno vil"] = {
66495,
66496,
189813,
189814,
189815,
213860,
213861,
213862,
371761,
371762,
1223720,
1223725,
1225567,
1228238,
1228242,
1228243,
1228278,
1233007,
1233008,
1233009,
1233010,
1239260,
1239269,
1245384,
},
["Circón majestuoso sólido"] = {
66497,
},
["Circón majestuoso chispeante"] = {
66498,
},
["Circón majestuoso tormentoso"] = {
66499,
},
["Circón majestuoso rígido"] = {
66501,
},
["Ámbar del rey liso"] = {
66502,
},
["Ámbar del rey místico"] = {
66505,
},
["Ámbar del rey rápido"] = {
66506,
},
["Kraken Spawn Count"] = {
66507,
},
["Reiniciar limpieza"] = {
66508,
},
["Invocar jormungar de las profundidades"] = {
66510,
},
["Aporrear tambor"] = {
66512,
},
["Activador de Inferno vil"] = {
66517,
},
["Cañón de nave"] = {
66518,
66529,
66655,
},
["Tigre de jade"] = {
66520,
},
["Ver montículo de nieve de la Alianza"] = {
66522,
},
["Ver montículo de nieve de la Horda"] = {
66523,
},
["Abrir jaula negra"] = {
66531,
},
["Choque vil"] = {
66533,
187459,
190697,
190700,
190702,
200538,
200541,
200552,
200559,
220187,
222265,
238645,
242730,
},
["Cohete incendiario"] = {
66541,
66542,
246445,
246446,
273727,
273728,
},
["Invocar rememoración"] = {
66543,
66545,
66691,
66692,
66694,
66695,
66696,
66697,
66698,
66699,
66700,
66701,
66702,
66703,
66704,
66705,
66706,
66707,
66708,
66709,
66710,
66711,
66712,
66713,
66714,
66715,
},
["Aura amarilla"] = {
66544,
344829,
},
["Confesar"] = {
66547,
66680,
233652,
233679,
234364,
},
["Pesadilla lúcida"] = {
66552,
96757,
200243,
386546,
386549,
},
["Piedra de terror soberana"] = {
66554,
},
["Piedra de terror purificada"] = {
66556,
},
["Piedra de terror cambiante"] = {
66557,
},
["Piedra de terror del defensor"] = {
66560,
},
["Piedra de terror de guardián"] = {
66561,
},
["Piedra de terror misteriosa"] = {
66562,
},
["Ametrino con inscripciones"] = {
66567,
},
["Ametrino mortal"] = {
66568,
},
["Ametrino pujante"] = {
66569,
},
["Piedra de terror velada"] = {
66570,
},
["Ametrino empecinado"] = {
66571,
},
["Piedra de terror con grabados"] = {
66572,
},
["Piedra de terror destellante"] = {
66573,
},
["Ametrino temerario"] = {
66574,
},
["Piedra de terror de precisión"] = {
66576,
},
["Ametrino de Campeón"] = {
66579,
},
["Ametrino incondicional"] = {
66581,
},
["Ametrino rutilante"] = {
66582,
},
["Ametrino fiero"] = {
66583,
},
["Ametrino diestro"] = {
66584,
},
["Ametrino luciente"] = {
66585,
},
["Ametrino resuelto"] = {
66586,
},
["Crear objeto: gafas birratizadoras"] = {
66592,
},
["Rolling with my Homies: Summon Ace"] = {
66597,
},
["Explosión de diente muerte de Kraken"] = {
66598,
},
["Rolling with my Homies: Summon Gobber"] = {
66599,
},
["Rolling with my Homies: Summon Izzy"] = {
66600,
},
["Aura azul"] = {
66601,
103053,
1216797,
},
["Aura roja"] = {
66602,
1216796,
},
["Gossip NPC Appearance - All, Argent Raid Spectator, Crusader"] = {
66603,
},
["Bucanero Pantoque"] = {
66606,
70016,
70065,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
