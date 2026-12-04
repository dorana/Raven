local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Palabra de regreso de otro"] = {
4,
},
["Suicidio"] = {
116325,
117455,
},
["Drenaje de maná"] = {
14,
},
["Autosanación sublime (PRUEBA)"] = {
24,
},
["Aturdir"] = {
131030,
},
["Unir uno mismo (TEST)"] = {
26,
},
["Invisibilidad"] = {
391028,
},
["Cargar"] = {
287039,
},
["Polimorfia"] = {
173613,
181752,
185255,
189172,
246597,
255349,
255350,
259150,
334111,
360313,
1247629,
1264209,
},
["Bola de Fuego"] = {
115324,
115325,
},
["Desterrar"] = {
177306,
},
["Forma felina"] = {
1276743,
1276807,
},
["Torbellino"] = {
223153,
1285976,
1285977,
},
["Llamas infernales"] = {
1316454,
1316455,
1316456,
},
["Traslación"] = {
150429,
},
["Sanar"] = {
120962,
},
["Despachar"] = {
467059,
},
["Frenesí"] = {
117752,
169504,
1292035,
1310722,
},
["Beber poción"] = {
264366,
},
["Abriendo"] = {
287582,
287667,
287670,
287671,
287675,
287676,
287677,
287678,
287679,
287680,
},
["Apertura"] = {
242078,
},
["Teletransporte"] = {
47754,
115237,
143313,
150542,
211450,
211454,
217272,
226889,
226890,
237355,
279101,
280879,
280892,
280893,
284843,
288745,
303465,
321979,
322069,
322070,
332379,
333864,
345292,
356475,
356835,
358376,
368885,
369214,
430310,
430313,
430314,
430316,
461381,
1294898,
1297332,
},
["Detonar"] = {
117241,
},
["Deflagración"] = {
100626,
100627,
105380,
187545,
},
["Atropello"] = {
163174,
},
["Miedo"] = {
246277,
},
["Piedra de alma"] = {
201060,
},
["Disparar cañón"] = {
111530,
},
["Racha de viento"] = {
76147,
},
["Duelo"] = {
62863,
},
["Voluntad de los Renegados"] = {
412757,
},
["Llamas"] = {
424110,
},
["Sangre maldita"] = {
314206,
},
["Emboscada"] = {
271093,
271116,
},
["Fuego lunar"] = {
428545,
},
["Energizar"] = {
142645,
337889,
369100,
},
["Leer pergamino"] = {
1264575,
},
["Explosión Arcana"] = {
231899,
231902,
},
["Teletransporte a Gnomeregan"] = {
288098,
},
["Portal: Orgrimmar"] = {
345469,
},
["Fijar"] = {
330967,
},
["Poder Arcano"] = {
225055,
},
["Antorcha"] = {
281204,
},
["Aluvión de acero"] = {
331851,
},
["Fuego Sagrado"] = {
1309090,
},
["Aluvión"] = {
420955,
},
["Beber poción de sanación"] = {
129130,
415444,
},
["En fase"] = {
279125,
279126,
279127,
279128,
1284352,
},
["Bilis pútrida"] = {
338681,
},
["Forma de las Sombras"] = {
284439,
},
["Golpe de relámpagos"] = {
356745,
},
["Crear calavera resonadora"] = {
17269,
},
["Crear polvo óseo"] = {
17270,
},
["Portal de las Sombras"] = {
282718,
297663,
},
["Conflagrar"] = {
120161,
},
["Enfoque"] = {
77442,
},
["Relámpago"] = {
147804,
},
["Disparo de puntería"] = {
131024,
},
["Cruzado"] = {
116161,
},
["Campo de polvo"] = {
48329,
},
["Detener tiempo"] = {
246058,
},
[""] = {
184509,
184666,
184772,
184961,
186212,
186243,
186498,
186670,
186784,
187192,
188236,
190794,
191749,
191779,
191828,
192685,
193343,
193517,
193555,
194145,
196285,
196527,
180896,
180900,
181857,
182278,
183687,
197320,
198746,
200563,
200577,
200890,
201068,
201083,
201982,
202186,
202392,
202427,
203010,
203012,
203013,
203841,
204038,
204055,
204249,
204721,
205019,
205845,
205889,
206217,
206568,
206606,
206670,
208446,
209557,
215305,
215998,
217293,
218179,
218180,
218181,
220362,
227352,
228901,
229462,
230004,
230010,
230053,
230352,
230508,
230677,
230678,
230679,
230680,
230681,
230682,
230683,
230684,
230685,
230686,
230687,
230688,
230689,
230690,
230691,
230692,
230693,
230694,
230695,
230696,
230697,
230698,
230699,
230700,
230701,
230702,
230703,
230704,
230705,
230706,
230707,
230708,
230709,
230710,
230711,
230712,
230713,
230714,
230715,
230716,
230717,
230718,
230719,
230720,
230721,
230722,
230723,
230724,
230725,
230726,
230727,
230728,
230729,
230730,
230731,
230732,
230733,
230734,
230735,
230736,
230737,
230738,
230739,
230740,
230741,
230742,
230744,
230745,
230746,
230748,
230749,
230750,
230751,
230752,
230753,
230754,
230755,
230756,
230757,
230758,
230759,
230760,
230761,
230762,
230763,
230764,
230765,
230766,
230767,
230768,
230769,
230771,
230772,
230774,
230775,
230776,
230777,
230778,
230779,
230780,
230781,
230782,
230783,
230784,
230785,
230786,
230787,
230788,
230789,
230790,
230791,
230792,
230793,
230794,
230795,
230796,
230797,
230798,
230799,
230800,
230801,
230802,
230803,
230804,
230805,
230806,
230807,
230808,
230809,
230810,
230811,
230812,
230813,
230814,
230815,
230816,
230817,
230818,
230819,
230820,
230821,
230822,
230823,
230824,
230825,
230826,
230827,
230828,
230829,
230830,
230831,
230832,
230833,
230834,
230835,
230836,
230837,
230838,
231276,
236570,
237248,
237904,
238426,
238525,
238632,
240424,
240504,
240505,
241314,
241707,
243198,
244409,
245004,
245732,
245755,
246496,
247385,
248536,
248570,
248726,
249199,
255507,
255704,
256466,
258688,
258704,
258705,
258706,
258707,
259564,
259685,
261501,
261502,
261504,
262437,
262533,
265156,
265380,
267596,
267599,
267600,
268390,
268760,
268964,
269039,
273989,
274114,
274401,
275151,
275152,
275153,
276818,
278686,
278794,
278870,
279295,
279296,
279297,
279298,
279613,
280836,
281118,
281220,
281232,
281316,
281673,
281677,
281680,
281683,
281687,
281701,
282000,
282541,
282948,
283001,
283081,
283299,
283546,
283856,
283859,
284677,
285192,
285456,
285458,
285463,
285464,
285563,
286966,
286968,
286969,
286972,
287011,
287035,
287189,
287326,
288446,
288480,
288489,
289210,
289795,
289938,
290153,
290706,
290767,
290800,
290804,
290805,
290806,
290807,
291199,
291206,
291575,
292157,
292160,
292161,
292163,
292165,
292168,
292535,
292656,
292834,
292959,
293122,
293163,
293337,
293338,
293340,
293341,
293342,
293343,
293344,
295468,
296618,
297583,
298408,
298410,
298638,
299244,
301202,
301631,
301707,
301908,
302257,
302764,
303030,
303101,
303102,
303106,
303150,
303512,
303528,
305279,
306543,
307935,
307938,
307939,
307940,
307941,
308093,
310244,
310257,
310262,
310267,
310273,
310279,
310284,
310291,
310297,
310304,
310590,
310625,
310707,
310716,
311095,
312156,
312719,
312823,
313005,
313598,
313776,
313777,
313785,
314210,
314521,
314761,
315348,
315449,
315771,
315798,
315799,
315800,
315812,
315813,
315856,
315896,
316673,
316912,
317267,
317438,
317441,
317446,
317447,
317448,
317449,
317451,
317452,
317454,
317455,
317456,
317457,
317461,
317462,
317463,
317469,
317471,
317472,
317476,
317477,
317479,
317482,
317574,
317632,
317804,
317832,
317987,
318089,
318106,
318144,
318150,
318183,
318500,
318501,
318502,
318503,
318504,
318505,
318506,
318507,
318508,
318509,
318510,
318511,
318512,
318513,
318514,
318515,
318516,
318517,
318518,
318519,
318520,
318521,
318522,
318523,
318524,
318526,
318527,
318528,
318529,
318530,
318531,
318805,
318806,
318874,
319312,
319502,
319515,
319759,
319768,
319948,
319950,
320090,
320684,
320814,
320977,
321983,
323172,
323196,
323460,
324042,
324320,
324477,
324478,
324481,
324558,
326116,
326604,
327074,
328052,
328237,
328597,
328638,
328646,
328648,
328653,
328746,
328855,
328962,
328989,
329070,
329828,
330450,
330460,
330583,
330594,
330617,
330754,
331352,
331693,
331694,
331696,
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
332285,
332405,
332441,
332558,
332565,
333140,
333151,
333245,
333310,
333409,
333539,
333655,
333656,
333705,
333752,
334543,
334956,
334958,
336686,
336798,
337273,
337279,
338283,
338284,
338285,
338286,
338287,
338310,
339915,
340298,
341241,
341281,
341806,
342548,
342551,
342692,
342696,
343337,
343699,
343914,
344602,
344631,
344649,
345731,
347032,
347033,
347034,
347035,
347194,
414785,
},
["Succión de sangre"] = {
259195,
259222,
},
["Luz luminosa"] = {
138811,
},
["Crear fragmento de alma"] = {
24827,
},
["Lanzallamas"] = {
133377,
133618,
417851,
},
["Torrente Arcano"] = {
297592,
},
["Trasladar"] = {
1252811,
1253250,
1278019,
1278020,
1278141,
1278142,
1280559,
1280561,
1280603,
1280604,
1280613,
1280614,
1280637,
1280638,
1280643,
1280644,
1280656,
1280657,
1282749,
1282752,
1282754,
1282756,
1284148,
1284156,
1284164,
1284165,
1284166,
1284167,
},
["Consumir"] = {
354890,
},
["Canción de sirena"] = {
186969,
},
["Furia recta"] = {
150626,
169368,
},
["Criatura de pesadilla"] = {
418110,
},
["Explosión del Vacío"] = {
433974,
},
["Flotar"] = {
429473,
},
["Oleada de poder"] = {
137550,
},
["Atracción magnética"] = {
120111,
},
["Escabullida"] = {
289748,
},
["Transformar"] = {
181483,
181698,
181699,
206406,
261830,
},
["Saltar"] = {
226923,
},
["Inhalar"] = {
122852,
},
["Invocar elemental de ceniza"] = {
319419,
},
["Suelo Sagrado"] = {
320737,
345059,
345062,
},
["Ciclón"] = {
1327112,
},
["En picado"] = {
188556,
188694,
},
["Distorsión espacial"] = {
1281444,
},
["Mover"] = {
256713,
},
["Traslado"] = {
309322,
317259,
},
["Perseguir"] = {
106476,
106865,
118961,
},
["Escombros"] = {
128053,
},
["Teletransporte a Dalaran"] = {
206277,
},
["Danza de hojas"] = {
104995,
194257,
1241260,
},
["Chirrido"] = {
1251461,
},
["Automiedo"] = {
68326,
},
["Envenenar"] = {
276245,
},
["Viento furioso"] = {
163084,
},
["Consumir esencia"] = {
284891,
},
["Teletransporte a Lunargenta"] = {
255827,
},
["Gravedad cero"] = {
241902,
},
["Visión de las Sombras"] = {
34709,
225649,
422392,
},
["Infusión"] = {
332921,
},
["Chorro de agua"] = {
131548,
},
["Lanzar antorcha"] = {
142251,
},
["Muñeco"] = {
279428,
279429,
279431,
279432,
289831,
289832,
289833,
289835,
289837,
289838,
289839,
289840,
289841,
},
["Metamorfosis"] = {
138033,
},
["Paso de las Sombras"] = {
296264,
},
["Despierto"] = {
392453,
},
["Reflejo exacto"] = {
391033,
},
["Marca de muerte"] = {
433421,
},
["Carga"] = {
88539,
},
["Giro"] = {
37363,
42563,
},
["Herida degenerativa"] = {
1227025,
},
["Devorar"] = {
38979,
},
["Escudo de espíritu"] = {
130679,
},
["Destierro"] = {
116272,
},
["Llama purificadora"] = {
286467,
},
["Descubierto"] = {
168455,
1226632,
},
["Disparo de cañón"] = {
283218,
},
["Haz de cuerda"] = {
308574,
},
["Montar sobre vehículo"] = {
120059,
137253,
164314,
250616,
250637,
250673,
252149,
253291,
253301,
253312,
253313,
253314,
254301,
254304,
254333,
254334,
254379,
254381,
264320,
264321,
264323,
266204,
443717,
452803,
},
["Lanzar cohete"] = {
135536,
135537,
294011,
294012,
294013,
294014,
},
["Fuego"] = {
454734,
},
["Escapar"] = {
279332,
},
["Relámpagos viles"] = {
183272,
193739,
},
["Camera Shake - Tremor"] = {
69235,
155371,
},
["Estampida"] = {
151358,
},
["Rugido atronador"] = {
127254,
},
["Poder de la tormenta"] = {
385793,
},
["Herido"] = {
168215,
},
["Congelado"] = {
154817,
},
["Inoculado recientemente"] = {
47675,
},
["Mole Machine Player Land"] = {
47676,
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
["Telestra vuelve a aparecer"] = {
47714,
},
["Gong Effect"] = {
47730,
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
["Dark Iron Light Aura, Blue"] = {
47759,
},
["Dark Iron Light Aura, Red"] = {
47760,
},
["Headless Horseman Matron Quest Accepted"] = {
47768,
},
["Evento de matrona"] = {
47771,
},
["Distinción del Señor Supremo"] = {
47786,
47787,
},
["Cargar gólem de guerra"] = {
47799,
},
["Mina terrestre Grito de Guerra"] = {
47839,
},
["Cosmetic - Purple Ghost Aura"] = {
47840,
},
["Rayo de la Plaga"] = {
47850,
},
["PEM"] = {
47911,
},
["You're a ...! (Parent)"] = {
47912,
},
["Montar sobre el zombi"] = {
47914,
},
["Hacer zombi de peste"] = {
47915,
},
["Combustible"] = {
47916,
},
["Control de tanque de asedio"] = {
47963,
},
["[DND] Force Response - Salute (0. Aura)"] = {
47934,
},
["Púa de cristal"] = {
47936,
47941,
47942,
47943,
47947,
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
},
["Soldado rescatado"] = {
47967,
47968,
},
["Baluarte del Señor de la Guerra"] = {
47975,
},
["Haz de conversión de la Plaga"] = {
47976,
},
["Taxi hipogrifo a Hibergarde"] = {
48013,
},
["Liberar alma"] = {
1314358,
},
["Destruir estructura de Hibergarde"] = {
48034,
48035,
},
["Orb Visual"] = {
48044,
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
["Espíritu de competición: participante (efecto)"] = {
48056,
},
["Espíritu de competición: ganador (efecto)"] = {
48057,
},
["Colocar ofrenda"] = {
48059,
},
["Forgotten Aura"] = {
48143,
},
["Horseman's Conflagration Sound Throttle"] = {
48148,
},
["Horseman's Conflagration Sound"] = {
48149,
},
["Espíritu de competición: participante"] = {
48163,
},
["Espíritu de competición: ganador"] = {
48164,
},
["Canal de Arugal"] = {
48185,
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
},
["Aura de sanador"] = {
48200,
},
["Arugal Hulk Out Channel"] = {
48202,
},
["Kodo entregado"] = {
48203,
48204,
},
["Machacar"] = {
48222,
48223,
},
["Agarrar esqueleto"] = {
48285,
},
["Lanzar esqueleto"] = {
48284,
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
["Channel Spirit -> Ymiron"] = {
48316,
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
["Crear grano ámbar"] = {
48330,
},
["Volverse mono"] = {
48333,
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
["Helpless Wintergarde Villager Aggro Aura"] = {
48361,
48362,
},
["Gruñido de letrina"] = {
48382,
},
["Heridas infectadas"] = {
354571,
},
["Kill Credit"] = {
1219013,
},
["Ataque de robot cohete"] = {
49058,
},
["Inestabilidad violenta"] = {
49171,
},
["Gryphon Taxi to Stars' Rest"] = {
49511,
},
["Toque helado"] = {
70589,
70591,
},
["Propulsión con cohete"] = {
142005,
142018,
},
["Gryphon Taxi to Westguard Keep"] = {
50028,
},
["Mutación de licor etéreo"] = {
50368,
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
["Crystal Spike Pre-visual"] = {
50442,
},
["Montar sobre Wilhelm"] = {
50556,
},
["Desgarro salvaje"] = {
50871,
},
["Rocket (Hits Target)"] = {
50892,
},
["Kyle's Test Spell 2(Internal Only)"] = {
51220,
},
["Deslizarse"] = {
360868,
},
["Agotar"] = {
52063,
},
["La llamada de El Etimidiano"] = {
52081,
},
["Elementos dominados"] = {
52290,
},
["Defender"] = {
415971,
415975,
},
["Fuera de control"] = {
237357,
},
["Bramido voraz"] = {
52610,
},
["Poder rúnico"] = {
138214,
195191,
},
["Muñeco de vudú"] = {
122151,
},
["Aterrorizado"] = {
290022,
},
["Interrogatorio"] = {
295816,
295826,
295827,
},
["Barrera antimagia"] = {
205727,
},
["Nova de relámpagos"] = {
57322,
140574,
},
["Teletransporte a las Cámaras de Piedra"] = {
288106,
},
["Eliminar recuerdo embrujado"] = {
54041,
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
141553,
},
["Baile de Tyrael"] = {
54398,
},
["Abandonar vehículo"] = {
116559,
},
["Fuegos artificiales de Dalaran"] = {
243501,
},
["Regurgitar"] = {
237600,
},
["Rugido"] = {
1264632,
},
["To Icecrown Airship - Teleport to Airship (A)"] = {
56917,
},
["Ráfaga de vida"] = {
286276,
},
["To Icecrown Airship - Teleport to Airship (H)"] = {
57417,
},
["Tormenta Arcana"] = {
1227785,
},
["To Icecrown Airship - Player - Aura - Teleport to Dalaran Trigger"] = {
57461,
},
["Icecrown Airship - A - Attack - 03 Cannon Fire"] = {
57945,
},
["Icecrown Airship - A - Attack - 01 Target Check"] = {
57962,
},
["Icecrown Airship - A - Attack - 02 Cannon Shield Fire"] = {
58021,
},
["Icecrown Airship - H - Attack - 01 Target Check"] = {
58112,
},
["Asustado"] = {
218958,
},
["Púa de tierra"] = {
381361,
},
["Golpe necrótico"] = {
115803,
},
["Atiborrado con pavo"] = {
61813,
},
["Sentar mascota"] = {
61853,
},
["Aliento petrificador"] = {
216065,
},
["Rugido salvaje"] = {
62071,
},
["Rebrote de Teldrassil"] = {
62499,
62504,
},
["Ligar visión a Carga profunda"] = {
62695,
},
["Duelo montado"] = {
62875,
},
["Imbuir"] = {
315696,
},
["Forzar lanzamiento"] = {
112962,
},
["Amparo de alma"] = {
310588,
},
["Invitación al Torneo Argenta"] = {
63823,
},
["Argent Tournament Invitation (Effect)"] = {
63824,
},
["Disfraz"] = {
403597,
},
["Embestida"] = {
214666,
},
["Potenciado"] = {
1301201,
},
["Debilitado"] = {
376834,
},
["Probar objetivo cuerpo a cuerpo"] = {
64204,
},
["Probar objetivo a distancia"] = {
64211,
},
["Probar cargar objetivos"] = {
64212,
},
["La fuerza de la manada"] = {
359768,
},
["Campo magnético"] = {
120099,
120100,
120102,
120118,
120119,
},
["Salto apabullante"] = {
420961,
},
["Fusión"] = {
419326,
},
["[DND] Explosion"] = {
65725,
},
["Autorrechazo"] = {
348481,
},
["Bomba de sanación"] = {
65886,
},
["Venomhide Raptor Spawn Check"] = {
66926,
},
["Salva de hojas"] = {
325082,
},
["Recoger"] = {
314724,
383927,
},
["Rifle gauss C-14"] = {
67366,
},
["Avance zergling"] = {
1224657,
},
["Ataque de zergling"] = {
67400,
1224656,
1224665,
},
["Recuerdos de los muertos"] = {
67704,
},
["Nova de aire inestable"] = {
68922,
},
["Vástago de Onyxia"] = {
69006,
},
["Crear Espinazo empalador"] = {
105151,
},
["Redimido"] = {
70012,
},
["[DND] Dustfall"] = {
70179,
},
["Duro aterrizaje"] = {
70910,
},
["Sabotaje"] = {
107268,
},
["Orbe congelado"] = {
327137,
},
["Gas asfixiante"] = {
279197,
},
["Copiar daño"] = {
125458,
},
["Tormenta de nieve"] = {
373198,
},
["Montar en vagoneta"] = {
261487,
},
["Cazar"] = {
202579,
},
["Miasma de terror"] = {
74061,
},
["Transformación de cristal"] = {
74485,
},
["Explosión de tormenta"] = {
220379,
},
["Ligar visión a Polard"] = {
74886,
},
["Marcar"] = {
120510,
120602,
120603,
133482,
166339,
},
["Rugido desorientador"] = {
377707,
},
["Sobrecargado"] = {
353464,
},
["Convocar"] = {
336166,
},
["Corrupto"] = {
463598,
},
["Brian's 4.0 Taxi Start Spell"] = {
75812,
},
["Restauración terránea"] = {
76144,
},
["Salpicadura refrescante"] = {
76149,
},
["Observar a Bocados"] = {
76745,
},
["Examinando"] = {
187307,
228933,
},
["Apalear"] = {
347210,
},
["Invocar tótem"] = {
118293,
118294,
118295,
118296,
},
["Rockpool Rope Beam R"] = {
77455,
},
["Taxi to Thal'darah Overlook"] = {
77600,
},
["Imbuido de vileza"] = {
233482,
233994,
233995,
234402,
237733,
240368,
},
["Nemesis Crystal Red Glow Effect"] = {
77742,
},
["Nemesis Crystal Examination"] = {
77753,
},
["Rockpool Rope Beam L"] = {
79380,
},
["Rethiel's Bloom"] = {
79382,
},
["Embate corporal"] = {
127342,
},
["Barrera"] = {
1226439,
},
["Ongolongo - Chain Visual"] = {
79806,
79807,
},
["Niebla roja"] = {
302455,
},
["Ráfaga de sangre"] = {
269907,
},
["¡Fuego!"] = {
125611,
1214601,
1216521,
},
["Cosmetic Rope"] = {
81759,
87926,
},
["Desactivado"] = {
241358,
247196,
},
["Vientos espirales"] = {
160948,
},
["Instrucción de combate"] = {
323071,
},
["[DND] Branching Death"] = {
84592,
},
["Marca de banda 1"] = {
84996,
},
["Marca de banda 2"] = {
84997,
},
["Marca de banda 3"] = {
84998,
},
["Marca de banda 4"] = {
84999,
},
["Marca de banda 5"] = {
85000,
},
["Harrison's Rope Beam"] = {
85051,
},
["Explosión de polvo"] = {
133874,
138970,
298776,
327169,
393856,
440704,
},
["Harrison's Rope Beam 01"] = {
85316,
94020,
},
["Harrison's Rope Beam 02"] = {
85323,
94021,
},
["Tromba ligera"] = {
312633,
},
["Cuerda de la mano izquierda de Fiona"] = {
85610,
},
["Cuerda de la mano derecha de Fiona"] = {
85611,
},
["Teletransporte a la superficie"] = {
350876,
},
["Observe Gnaws 02"] = {
86437,
},
["Prendiendo fuego"] = {
285455,
},
["Recogiendo"] = {
361757,
386974,
},
["Forma etérea"] = {
296497,
},
["Estrella en colapso"] = {
1244886,
},
["Madera"] = {
261665,
},
["[DNT] Cancel"] = {
1239921,
1240087,
1241607,
},
["Limpieza"] = {
1240460,
},
["Botín"] = {
391985,
393390,
},
["Impacto de ametralladora"] = {
93479,
},
["Listo para la batalla"] = {
210418,
},
["¡Marra!"] = {
89442,
},
["Gaviota de Monrojo"] = {
90268,
},
["Cachorro de armadillo"] = {
96452,
},
["Túnel de viento"] = {
373173,
},
["Vulperix"] = {
93698,
},
["Chorro de lanzallamas"] = {
91101,
},
["Adoración"] = {
91317,
},
["Oleada de tierra"] = {
189797,
},
["Burbuja"] = {
258478,
429437,
},
["Cosmetic - Multicolor Ghost Aura"] = {
93853,
},
["Camera Shake - Demon Creator"] = {
94157,
},
["Invocar draenei"] = {
94400,
},
["Beber poción de maná"] = {
94527,
},
["Summon Sword Dancers"] = {
94691,
},
["Moonkin Hatchling Sit [DND]"] = {
95800,
},
["Moonkin Hatchling Dance [DND]"] = {
95801,
},
["Wintersaber Cub Spawn Check"] = {
96108,
},
["Ayuda de Bwemba"] = {
96613,
},
["Red del clan Filo Ardiente"] = {
96661,
},
["Hambriento"] = {
333726,
},
["[ph] Bwemba Cleanse Serpent Poison Credit"] = {
97295,
},
["Capullo de Telaceniza"] = {
97503,
97535,
97539,
},
["Invocar a druida de Hyjal capturado"] = {
97518,
97986,
},
["Invocar a celador de las Sombras"] = {
97561,
},
["Cadenas de celador"] = {
97586,
97994,
97996,
},
["Invocar a azotador de fuego"] = {
98144,
98212,
98220,
98298,
},
["Invocar enredadera asfixiante"] = {
98217,
},
["Frenesí sangriento"] = {
209037,
265069,
},
["Inmolación de Tarecgosa"] = {
98271,
98425,
},
["Invocar a Avrilla"] = {
98299,
},
["Invocar árbol revivido"] = {
98372,
},
["Esencia de Tarecgosa"] = {
100169,
},
["Roca en derrumbe"] = {
127256,
},
["Summon Burnt Tree Controller"] = {
99227,
},
["Grom'gol Defender - Failed"] = {
99420,
},
["Brillo"] = {
274744,
296259,
354839,
},
["Permiso"] = {
306614,
306671,
306674,
},
["Semilla de Malfurion"] = {
100490,
},
["Esplendor de la Naturaleza"] = {
100494,
},
["Ofrenda de Malfurion"] = {
100507,
},
["Invocar semilla del Árbol Centinela"] = {
100510,
},
["Colocación de la semilla centinela"] = {
100603,
},
["Cohete de Ricket"] = {
100607,
},
["Trofeo de oso pardo"] = {
100776,
},
["Buscando"] = {
265602,
265608,
265609,
265611,
265612,
1226635,
},
["Cosmetic Rope Beam"] = {
103109,
119901,
119959,
},
["An Windfur (Boss Fight summon)"] = {
103715,
},
["Torrente de Escarcha"] = {
103962,
104050,
},
["[DND] Ritual Magic Beam"] = {
104158,
},
["[DND] Ritual of Spiritbinding Bolt PZ"] = {
104173,
},
["[DND] Ritual of Spiritbinding Bolt Golem"] = {
104175,
},
["Fuerza elemental"] = {
154458,
},
["Acero danzante"] = {
272026,
},
["Invocar babosa"] = {
361077,
},
["[DND] Spooky Ghost Aura"] = {
105202,
},
["Frightened Winds Offtime Aura"] = {
105678,
},
["Confalón de Theramore"] = {
105690,
},
["Radio cohete"] = {
105724,
},
["Torbellino de hojas"] = {
105856,
},
["Salto del Shadopan"] = {
115414,
115415,
115416,
},
["Arco del Shadopan"] = {
106046,
106211,
119054,
119060,
},
["Invocar a Anduin"] = {
106077,
113825,
133981,
133992,
},
["Hydrolance Splash"] = {
106216,
},
["Estilo de parada"] = {
106844,
},
["Shan Jitong Kill Credit"] = {
106557,
},
["Acero giratorio"] = {
106699,
},
["Lanzar chi"] = {
106825,
},
["Sapo en botella"] = {
106845,
},
["AICast: Bottle Toad"] = {
106846,
},
["Corrupción del sha"] = {
127887,
},
["Pick a Player"] = {
107097,
},
["Succionar energía"] = {
228342,
},
["The Golden Dream: Teleport"] = {
107972,
},
["Tira del cordón"] = {
108689,
},
["Alterar el tiempo"] = {
348432,
},
["Reflejos"] = {
109126,
118220,
},
["Placeholder"] = {
461147,
461148,
},
["Cayendo"] = {
307313,
351341,
351345,
358299,
},
["Atenuación"] = {
122440,
122444,
122448,
122454,
122474,
122479,
122496,
122497,
122513,
122514,
122970,
123721,
123722,
127834,
},
["Desvanecimiento del Shadopan"] = {
115410,
},
["Mordisco"] = {
142996,
},
["Visión de centinela"] = {
110623,
},
["Hojas de Luz"] = {
112955,
},
["Reiniciar perro"] = {
111674,
},
["Portal demoníaco"] = {
130935,
207944,
210230,
},
["Desguarnecido"] = {
113969,
113970,
},
["Scan for Enemies"] = {
113384,
},
["Lamento de desesperación"] = {
113998,
},
["Trabajando"] = {
255134,
},
["Llamada de desesperación"] = {
114849,
},
["Embelesar a Daggin"] = {
114894,
},
["Montón de cadáveres"] = {
334182,
},
["Player Farm - Plot 1 Harvest Cooldown"] = {
115641,
},
["Player Farm - Plot 2 Harvest Cooldown"] = {
115645,
},
["Mosh Pit"] = {
115674,
},
["Trabazón espiritual"] = {
116158,
},
["Muñecos de vudú"] = {
115999,
116000,
},
["Experienced Guide Despawn Trigger"] = {
116024,
},
["Despawn Experiended Guide"] = {
116025,
},
["Incapacitar"] = {
292785,
},
["Cruzar"] = {
116166,
116195,
117730,
},
["Invocar tótem de espíritu"] = {
116964,
},
["Frágil hilo de la vida"] = {
116227,
121475,
},
["Segar alma"] = {
116275,
116276,
131673,
131675,
131677,
},
["Player Farm - Plot 3 Harvest Cooldown"] = {
116337,
},
["Player Farm - Plot 4 Harvest Cooldown"] = {
116338,
},
["Player Farm - Plot 5 Harvest Cooldown"] = {
116339,
},
["Player Farm - Plot 6 Harvest Cooldown"] = {
116340,
},
["Player Farm - Plot 7 Harvest Cooldown"] = {
116341,
},
["Muriendo"] = {
436198,
},
["Explosivos trol"] = {
116545,
},
["Carga trol"] = {
116606,
116607,
},
["Conducto al reino de los espíritus"] = {
116827,
122180,
122181,
},
["Tap into the Spirit World"] = {
117002,
},
["Impulso espiritual"] = {
117543,
117544,
117545,
117546,
117547,
117548,
117549,
117687,
117688,
121068,
121070,
121071,
121072,
121089,
121091,
121111,
121112,
},
["Comer"] = {
267631,
},
["Alma endeble"] = {
117723,
},
["Invocar Patada de las Sombras"] = {
117883,
117884,
},
["Troll Door Smasher Recoil"] = {
117985,
},
["Daño de vudú"] = {
118058,
118059,
},
["Charco de armonía"] = {
118369,
},
["Quest - Kiun-Lai Summit - Give Explosives"] = {
118245,
},
["Cosmetic - Red Ghost Aura"] = {
118265,
},
["Destino final"] = {
118469,
},
["Cannoneer Spawn"] = {
118511,
},
["Crecimiento gigante: 500%"] = {
118652,
141920,
},
["Montar en caravana"] = {
268492,
},
["Bombas"] = {
119342,
},
["Activate a Clan Leader"] = {
119475,
},
["Cólera desatada"] = {
354049,
},
["Initialize Clan Leaders Encounter"] = {
119501,
},
["Atacar a clan rival"] = {
119533,
},
["Crear caos"] = {
119679,
},
["Trampa de relámpagos"] = {
386031,
},
["Interacción con torre"] = {
119854,
},
["Quilen Pounce Targeting"] = {
119957,
},
["Derviche giratorio"] = {
119981,
119982,
120063,
},
["Meteorito"] = {
120194,
120195,
},
["Voodoo Dolls in 5"] = {
120299,
},
["Voodoo Dolls Recast"] = {
120323,
},
["Voodoo Doll Manager"] = {
120357,
},
["Mod Scale 105-110%"] = {
120374,
123169,
},
["Mod Scale 115-120%"] = {
120375,
123168,
},
["Mod Scale 95-100%"] = {
120379,
123167,
},
["Challenge Mode Start - Send Event"] = {
120382,
},
["Interact Transition"] = {
120419,
},
["Drenar barril"] = {
120448,
},
["Ran Dry"] = {
120450,
},
["Pick Shockwave Target"] = {
120499,
},
["Devolver alma"] = {
120715,
},
["Pistola de dragón del Shadopan"] = {
120964,
},
["Shadowy"] = {
120767,
},
["Ping Aura"] = {
120915,
121256,
133481,
144354,
},
["Grunt Aura - Melee"] = {
121658,
},
["Grunt Reaction - Melee"] = {
121660,
},
["Grunt Reaction - Ranged"] = {
121661,
},
["Grunt Aura - Ranged"] = {
121662,
},
["Grunt Aura - Periodically Check for Players"] = {
121746,
},
["Grunt Aura - Periodic Check for Players"] = {
121748,
},
["Grunt Aura - Player Jump Charge"] = {
121752,
},
["Copiar salud"] = {
122074,
},
["Proc en cualquier golpe dañino"] = {
122077,
},
["Scan for Cannonneers"] = {
122247,
},
["Sonic Ring Visual [DNT]"] = {
122334,
},
["Summon Sonic Rings - Tri Shot"] = {
122362,
},
["Summon Sonic Rings - 4 Diagonals"] = {
122365,
122366,
122367,
122368,
},
["Summon Sonic Rings - Sprial Clockwise"] = {
122375,
},
["Summon Sonic Rings - Ripple"] = {
122377,
},
["Summon Sonic Rings - Zig Zag - Leg B"] = {
122426,
},
["Summon Sonic Rings - Zag Zig - Leg B"] = {
122427,
},
["Summon Sonic Rings - Zig Zag - Leg C"] = {
122428,
},
["Summon Sonic Rings - Zag Zig - Leg C"] = {
122429,
},
["Summon Sonic Rings - Zig Zag - Leg D"] = {
122430,
},
["Summon Sonic Rings - Zag Zig - Leg D"] = {
122431,
},
["Summon Sonic Rings - 72 Left"] = {
122432,
},
["Summon Sonic Rings - 72 Right"] = {
122433,
},
["Summon Sonic Rings - 90 Left"] = {
122434,
},
["Summon Sonic Rings - 90 Right"] = {
122435,
},
["Summon Sonic Rings - Quad Shot"] = {
122437,
},
["Summon Sonic Rings - Five Spokes"] = {
122491,
},
["Summon Sonic Rings - 144 Left"] = {
122494,
},
["Summon Sonic Rings - 144 Right"] = {
122495,
},
["Summon Sonic Rings - Backwards"] = {
122511,
},
["Summon Sonic Rings - Forward and Back"] = {
122512,
},
["Cancelación de ruido"] = {
122706,
122707,
},
["Fuerza y reverberación"] = {
122713,
},
["Create Noise Cancelling Area Trigger"] = {
122731,
},
["Convertir"] = {
122740,
123119,
},
["Exhalar"] = {
122761,
},
["Carraspear"] = {
122933,
},
["Mogu'shan Palace - Loot Jade Quilin"] = {
123206,
},
["Mogu'shan Palace - Achievement - Jade Quilin Looted"] = {
123207,
},
["Mogu'shan Palace - Achievement - Jade Quilin Summon"] = {
123208,
},
["Referee Aura"] = {
123209,
},
["Worldstate Update"] = {
123210,
},
["Summon Jade Quilen for Looting"] = {
123224,
},
["Riña"] = {
123251,
123253,
},
["Ambush Quest Credit"] = {
123337,
},
["Cancelar aura"] = {
243156,
285941,
298547,
1231769,
},
["Golpes vitales"] = {
123421,
},
["Test"] = {
1213284,
1260213,
},
["Armadura de ciclón"] = {
123491,
},
["Devoción inmortal"] = {
123502,
},
["Momentos finales"] = {
123619,
},
["Carga fanática"] = {
123638,
},
["Summon Sonic Rings - Three Spokes"] = {
123719,
},
["Feromonas de celo"] = {
123811,
123833,
124018,
},
["Summon Shomi (Force Cast)"] = {
123897,
},
["Mod Scale 95-120%"] = {
123978,
127595,
127596,
151051,
191450,
},
["Mogu'shan Palace - Achievement - Jade Quilen - Success"] = {
124352,
},
["Sonic Pulse Visual"] = {
124668,
},
["Invocar Impulso sónico"] = {
124669,
},
["Reunited Quest Abandon Clean-Up"] = {
125065,
},
["Llevando mero"] = {
333952,
},
["Rons's Test Misc"] = {
125255,
},
["Quilen Reaction - Melee"] = {
125332,
},
["Quilen Aura - Melee"] = {
125333,
},
["Quilen Aura - Periodic Check for Players"] = {
125334,
},
["Quilen Aura - Periodically Check for Players"] = {
125335,
},
["Lanzar basura"] = {
324150,
},
["Raggis Ride Vehicle"] = {
125386,
},
["Burrow Charge - Pick a Target"] = {
125400,
},
["¡Apunten!"] = {
125609,
},
["Cohete de Ruk-Ruk"] = {
125613,
},
["test"] = {
244059,
},
["Heart of Fear - Zor'lok - Achievement - Loot Bug"] = {
125784,
},
["Parásito fanático"] = {
125785,
},
["A Toast To You"] = {
125836,
},
["¡Mono a la cara!"] = {
125929,
},
["Asalto aéreo"] = {
403787,
},
["Activar artefacto"] = {
126022,
},
["Ruinas humeantes"] = {
126287,
126296,
},
["Alas de mántide"] = {
127498,
},
["Teleport (DNT)"] = {
1259832,
1259834,
},
["Tajo lateral"] = {
126887,
},
["Fragor de jade"] = {
127258,
},
["Pisotón de jade"] = {
127259,
},
["Pick Shock Therapy Target"] = {
127279,
},
["Vórtice de sha"] = {
127336,
},
["Sha de lanza"] = {
127339,
},
["Fijación enfurecida"] = {
127340,
},
["Charco de bilis"] = {
127343,
},
["Pick Someone to Heal"] = {
127383,
},
["Romper jaula mántide"] = {
127400,
},
["Llamada primigenia"] = {
127414,
},
["Atravesar puerta"] = {
127419,
127420,
127421,
},
["Eco de Zor'lok"] = {
127496,
},
["Eco"] = {
127545,
},
["Golpes frenéticos"] = {
1311850,
},
["Only Hover Idle [DNT]"] = {
127603,
},
["Activate Mogu Runes [DNT]"] = {
127605,
},
["Horde Hub Swap Cancel"] = {
127613,
},
["Horde Hub Swap Complete"] = {
127614,
},
["[DNT] Explosion"] = {
428774,
},
["Mod Scale 95-120% + Sha Birth"] = {
128342,
},
["Shadow Geyser [DNT]"] = {
128420,
},
["Cosmetic - Green Ghost Aura"] = {
128665,
},
["[DNT]Change Seat - 3"] = {
128723,
},
["Colisión"] = {
463316,
},
["[DNT]Paoquin Hollow - Zijin Hollowfly spawn spell"] = {
129011,
},
["Repeler"] = {
239315,
261481,
},
["[DNT] Kick Players into Play"] = {
129354,
},
["[DNT] Jump into Play"] = {
129355,
},
["[DNT] Mantid Jump Into Fly"] = {
129414,
},
["Zouchin Invasion Clean-UP"] = {
129509,
},
["Player Farm - Plot 8 Harvest Cooldown"] = {
129524,
},
["Player Farm - Plot 9 Harvest Cooldown"] = {
129525,
},
["Player Farm - Plot 10 Harvest Cooldown"] = {
129526,
},
["Player Farm - Plot 11 Harvest Cooldown"] = {
129527,
},
["Player Farm - Plot 12 Harvest Cooldown"] = {
129528,
},
["Player Farm - Plot 13 Harvest Cooldown"] = {
129529,
},
["Player Farm - Plot 14 Harvest Cooldown"] = {
129530,
},
["Player Farm - Plot 15 Harvest Cooldown"] = {
129532,
},
["Player Farm - Plot 16 Harvest Cooldown"] = {
129533,
},
["Create Bonus Noise Cancelling Area Trigger [DNT]"] = {
130303,
},
["Fuego de artillería"] = {
130495,
130496,
},
["Salto a la lucha"] = {
130528,
},
["forcecast"] = {
130921,
},
["make the crane do something"] = {
130922,
},
["Teletransporte de portal demoníaco"] = {
130936,
130943,
130944,
130945,
130946,
130947,
},
["[DNT] Make Player Vehicle"] = {
131035,
},
["Mordedura de tiburón"] = {
131109,
223968,
},
["[DNT] Shark Attack"] = {
131111,
},
["Enloquecido por la sangre"] = {
378063,
},
["Congealed Terror Visual"] = {
131348,
},
["Réplica"] = {
210712,
},
["Rojo"] = {
131687,
},
["Nova de polvo"] = {
131721,
},
["Congealed Despair Visual"] = {
132094,
},
["[DNT] Summon Sonic Rings - 45 Left"] = {
132238,
},
["[DNT] Summon Sonic Rings - 45 Right"] = {
132239,
},
["[DNT] Summon Sonic Rings - 30 Left"] = {
132241,
},
["[DNT] Summon Sonic Rings - 30 Right"] = {
132242,
},
["[DNT] Summon Sonic Rings - 23 Right"] = {
132248,
},
["[DNT] Summon Sonic Rings - 23 Left"] = {
132249,
},
["Atrapado"] = {
305926,
},
["Trap Crane Event (H)"] = {
133173,
},
["Trap Tiger Event (H)"] = {
133174,
},
["Trap Crane Event (A)"] = {
133178,
},
["Trap Tiger Event (A)"] = {
133179,
},
["Tromba de cohetes goblin"] = {
133223,
},
["Fatalidad sombría"] = {
133341,
},
["Placeholder Spell"] = {
133665,
133666,
133667,
133668,
133669,
},
["Metal pesado"] = {
448416,
},
["Llamada de la tempestad"] = {
183065,
191761,
},
["Abrir cofre"] = {
134337,
},
["Update Phase Shift"] = {
384178,
},
["Invocar a Sarannha"] = {
135119,
135126,
135198,
135208,
},
["Invocar a Avartu"] = {
135135,
},
["Invocar a mago darnassiano"] = {
135168,
},
["Invocar a Ishi"] = {
135212,
135214,
},
["Invocar parra salvaje"] = {
135410,
},
["Carga brutal"] = {
135429,
},
["Tañendo"] = {
307434,
317238,
351673,
351724,
351726,
351727,
351729,
351730,
351731,
351732,
},
["Update Phases"] = {
368681,
},
["Mal aliento"] = {
142994,
},
["Vientos impetuosos"] = {
385154,
},
["Embelesar a Amber"] = {
135641,
},
["Embelesar a Mishka"] = {
135642,
},
["Embelesar a Sully"] = {
135653,
},
["Tromba de mortero de Bertha"] = {
135833,
},
["Invocar portal a Darnassus"] = {
135888,
},
["Palabra sagrada: castigo"] = {
135925,
},
["Poder desatado"] = {
135931,
136038,
},
["DLA Hotfix 000"] = {
135948,
},
["DLA Hotfix 001"] = {
135949,
},
["DLA Hotfix 002"] = {
135950,
},
["DLA Hotfix 003"] = {
135951,
},
["DLA Hotfix 004"] = {
135952,
},
["JLR Hotfix 001"] = {
135957,
},
["JLR Hotfix 002"] = {
135958,
},
["JLR Hotfix 003"] = {
135959,
},
["JLR Hotfix 004"] = {
135960,
},
["JLR Hotfix 005"] = {
135961,
},
["JLR Hotfix 006"] = {
135962,
},
["Embelesar a Kromthar"] = {
135968,
},
["Embelesar a Perno"] = {
136078,
},
["Embelesar a Kiryn"] = {
136079,
},
["Embelesar a Shokia"] = {
136080,
},
["QA Test - Push Loot - Force Mailer"] = {
136651,
},
["Invocar basilisco"] = {
361074,
},
["Cosmetic - Ghost Aura"] = {
137135,
137321,
137549,
137649,
151033,
152491,
152503,
152505,
},
["Cefalea"] = {
1251622,
},
["Cosmetic - Buried Aura"] = {
137322,
},
["Scale Passengers"] = {
137324,
137325,
},
["Cosmetic - Turn Invisible"] = {
137358,
},
["Cosmetic - Soul Harvest"] = {
137383,
},
["Ganas de vivir"] = {
137551,
},
["Cosmetic - Health Equalize"] = {
137970,
},
["Cosmetic - Lightning Pillar Beam"] = {
138090,
},
["Cosmetic - Lightning Pillar Spark"] = {
138091,
138152,
138153,
},
["Forjar fuego"] = {
210347,
},
["Point of Light Visual"] = {
138725,
},
["Brilliant Light Visual"] = {
138807,
},
["Cosmetic - Red Pool"] = {
139088,
180573,
},
["Charco de sangre"] = {
151080,
153018,
},
["Estandarte del Imperio mántide"] = {
139775,
},
["Escala de hidra"] = {
140029,
},
["Defender Self Stun DND"] = {
140120,
},
["Anvil Active Cosmetic DND"] = {
140134,
},
["Find Anvil Stalker Dest Dummy"] = {
140140,
},
["Defender High HP Cosmetic (DND)"] = {
140337,
},
["Agitación"] = {
273615,
},
["Veneno de la piedra"] = {
140486,
},
["Invocar portal a la Isla del Trueno"] = {
140491,
140492,
},
["Tótem de visión lejana"] = {
155101,
},
["Reverse Cast Give Credit 1"] = {
141272,
},
["Reverse Cast Give Credit 2"] = {
141275,
},
["Vagar"] = {
433030,
},
["Reverse Cast Give Credit 3"] = {
141297,
},
["Destrozar tierra"] = {
150292,
150294,
150295,
},
["Tirar dados malditos"] = {
142061,
},
["Eliminar perjuicio de dados"] = {
142467,
},
["Aliento de halcón fénix"] = {
142643,
},
["Ghost Pirate Cosmetic"] = {
142873,
},
["Listo para explotar"] = {
468549,
},
["Deactivated Spawn Handler"] = {
143486,
},
["Activated Spawn Handler"] = {
143488,
},
["Listo para luchar"] = {
287000,
},
["Objetivo fijado"] = {
303152,
},
["Erradicar"] = {
184592,
},
["Spawn Dragon Turtle Boss"] = {
144055,
},
["Stalker Clean-up Effect"] = {
144219,
},
["Jaula de obsidiana"] = {
144603,
144621,
},
["[DND] Moon Moon Dance"] = {
144764,
},
["Inspiración de ogro"] = {
145021,
},
["Aniquilación"] = {
189427,
},
["Launch Quest - Frostfire Ridge - Kill Guttra Wolfchew (JP3)"] = {
146579,
},
["Invocar ánima del Vacío"] = {
212870,
},
["Tesoro de Canh"] = {
147020,
},
["Centrifuge NYI"] = {
147099,
},
["Complete Quest - Frostfire Ridge - Kill [Named Leader] (JP3)"] = {
147109,
},
["test - hw"] = {
147303,
},
["Trofeo de matagigantes"] = {
147753,
},
["Activando"] = {
291222,
1288951,
},
["Juramento de celador de llamas"] = {
148387,
},
["Ayudar"] = {
410174,
},
["Ataque con cohete"] = {
283905,
298427,
298754,
298763,
302234,
302235,
456725,
},
["Chispas"] = {
1237894,
},
["Explosión de puerta"] = {
148964,
},
["Rugido de mascota (Zao)"] = {
149281,
},
["Shadowmoon Valley - Foreling Forest - Free Drainei event - (Jp3)"] = {
149604,
},
["Arrojar tierra"] = {
150076,
},
["Arrojar llama"] = {
150078,
},
["Carga de salto"] = {
190741,
},
["Guerrero jabaespín"] = {
150591,
150592,
150593,
},
["Tela de parra"] = {
150712,
},
["Suerte"] = {
1233389,
1233573,
},
["Abrumado"] = {
1266468,
},
["Portal del Vacío"] = {
261615,
},
["Shrink Cast"] = {
150814,
},
["Shadowmoon Valley 6.0 - Iron Horde - Trigger Summon Scouts finale in the Iron Horde area (JP3)"] = {
150835,
},
["Cadáver reciente"] = {
151064,
151121,
},
["Huesos de trofeo"] = {
151073,
151078,
},
["Camera Shake"] = {
151232,
151239,
151240,
},
["Agarre de oscuridad"] = {
151313,
},
["Jagahari se une al grupo"] = {
151736,
},
["Jagahari Responds: Quest accepted Bully Beatdown (JP3)"] = {
151793,
},
["Jagahari Responds: Objective Completed- Spikey Shield (JP3)"] = {
151798,
},
["Cadena tractora"] = {
151806,
},
["Jagahari Responds: Objective Completed- Spikey Club (JP3)"] = {
151851,
},
["Jagahari Responds: Objective Completed- Jagahari's Charm (JP3)"] = {
151853,
},
["Big Plant Death Response"] = {
151877,
},
["Raíces se une al grupo"] = {
152206,
},
["Bird Attack on Pride Leader Response"] = {
152501,
},
["Trofeo de acechagronns"] = {
152512,
},
["Y'kish Responds: Greatscar Intro- (JP3)"] = {
152554,
},
["Tracking Quest Complete - Greatscar Intro"] = {
152565,
},
["Patada con escudo explosivo"] = {
152677,
},
["X Tracker"] = {
152681,
},
["Y Tracker"] = {
152682,
},
["Dummy Spell - Y'kish responds to Greatscar Final Fight"] = {
152734,
},
["Últimos estertores"] = {
272796,
},
["Mod Scale 135-150%"] = {
152765,
},
["Mod Scale 65-80%"] = {
152790,
},
["Send Event"] = {
398596,
},
["Forcecast"] = {
154408,
},
["Mod Scale 20-30%"] = {
152827,
},
["Send Sah'rhee Spawn Event"] = {
152900,
},
["Aluvión de mordiscos"] = {
152972,
},
["Energía de vapor"] = {
153066,
},
["Quest Start - Potion Preparation - Y'kish talks (Jp3)"] = {
153129,
},
["Quest Complete - Potion Preparation - Y'kish talks (Jp3)"] = {
153134,
},
["Objective Complete - Punishing the Pride - Find Skreek Dead - Y'kish talks (Jp3)"] = {
153135,
},
["Objective Complete - Punishing the Pride - Swiftshadow Escapes - Y'kish talks (Jp3)"] = {
153143,
},
["Quest Complete - Punishing the Pride -  Y'kish Paths to Final postion (Jp3)"] = {
153148,
},
["Tracking Quest Complete - Saberon Servent Snip Scene."] = {
153155,
},
["Y'kish se une al grupo"] = {
153171,
},
["Cosmetic - Mini Dark Portal Shader"] = {
153219,
},
["Dark Portal Toy Summon Logic"] = {
153223,
},
["Blandito"] = {
153270,
},
["Dummy Spell - Swiftshadow Lands"] = {
153507,
},
["Quest Complete - Punishing the Pride -  Y'kish Ending Text (Jp3)"] = {
153519,
},
["Event Controller Spawn Wave 1"] = {
153835,
},
["Event Controller Spawn Wave 2"] = {
153837,
165342,
},
["Dummy Spell - Thaelin Responds (Quest Start)"] = {
154077,
},
["Intreraction Spell - Greblin Sparkshift"] = {
154434,
},
["Armado"] = {
291154,
291557,
396653,
441767,
453441,
},
["State Applicator"] = {
154818,
},
["Test Interact Spell"] = {
154819,
},
["Tracking Quest Complete - Aklana Rescue"] = {
154937,
},
["Debug - Garrison - Event - Danger - Destroy Hiding Spots"] = {
154978,
},
["Segar"] = {
1301139,
1301140,
},
["Derribado"] = {
297911,
},
["Quitar collar de esclavo"] = {
155083,
},
["Destruir suministros de minería"] = {
155218,
},
["Consumir mena Roca Negra"] = {
155862,
},
["Borisari Quest Accept"] = {
155863,
},
["UNUSED"] = {
316431,
},
["Mod Scale 10-30%"] = {
156328,
},
["Colocando explosivo"] = {
156329,
156360,
156361,
156362,
156364,
},
["Colocar tótem"] = {
158194,
},
["Ritual completado"] = {
158202,
},
["Polimorfia: vinculador de llamas"] = {
158214,
},
["Send Event to Drek'Thar"] = {
158222,
},
["Cosmetic - Scary Ghost Form Aura"] = {
158254,
},
["Play Scene: End"] = {
158257,
},
["Bomba de racimo"] = {
246158,
},
["Allow Interact with Great Rylak"] = {
158359,
},
["Luz radiante"] = {
449686,
449720,
},
["Olas de llamas"] = {
424918,
},
["Rexxar lanza goblin"] = {
159351,
},
["Cosmetic - 6.0 Invasion Ghost Form Aura"] = {
159471,
},
["Retirar espíritu"] = {
159553,
},
["Tocar cuerno de Rexxar"] = {
159559,
},
["Retirar a Haratha"] = {
159578,
},
["Ratas sucias aceptadas"] = {
159789,
},
["Accept Quest \"Downsizing the Darktide\""] = {
159941,
},
["Force Cast - Garrison Trees Summon Loggers - Clearing 001"] = {
160221,
},
["Force Cast - Khadgar Opens the Portal"] = {
160395,
},
["Test - Give Sword"] = {
160441,
},
["Follower 001"] = {
160471,
},
["Dummy Spell - Accept Plant the Flag"] = {
160611,
},
["Mod Scale 140%"] = {
160758,
},
["Shadowmoon Opening"] = {
160811,
},
["Garrison Attack - Debug Event - Progress - Stage 1"] = {
160873,
},
["Garrison Attack - Debug Event - Progress - Stage 2"] = {
160874,
},
["Trigger Multispells (Establish Garrison)"] = {
161031,
},
["Trigger Multi Spells - Qiana Moonshadow accepts (Follower 001 Mission)"] = {
161050,
},
["Haz de cadena"] = {
226422,
},
["Trigger Multi Spell - Miners enter the cave"] = {
161216,
},
["Trigger Multi Spells - Clip King Deathbloom Complete"] = {
161658,
},
["Portal"] = {
1270127,
},
["Retirar ranas embarradas"] = {
162262,
},
["Marcar catapultas"] = {
162376,
},
["Mod Scale -50%"] = {
162428,
},
["Mod Scale -70%"] = {
162457,
},
["Trigger Multi Spells - Loola's Love Complete"] = {
162471,
},
["Ciudadela: Cabaña de pesca"] = {
162524,
},
["Dummy- Bloom Trap"] = {
162987,
},
["Trigger Multi Spells - Paralyzed Herbalist"] = {
163115,
},
["Abandonar misión"] = {
185793,
186014,
186149,
186171,
188430,
205469,
206719,
206806,
207214,
208657,
208996,
214310,
216321,
223323,
223489,
398160,
398163,
398164,
398165,
398166,
},
["Cancelar"] = {
473419,
},
["Ritual Circle Credit A"] = {
163551,
},
["Start Genesaur Fight"] = {
163579,
},
["Ritual Circle Credit B"] = {
163648,
},
["Ritual Circle Credit C"] = {
163649,
},
["Reverse Cast Launch NPC Pet Battle"] = {
163778,
},
["Techo en colapso"] = {
163891,
},
["Shadows of Sketts: Complete"] = {
164046,
},
["Cancel Summons"] = {
164098,
},
["Colocar bomba de fuego"] = {
164385,
},
["Ciudadela: mina"] = {
164500,
},
["Iniciar conversación"] = {
1219014,
},
["Force Cast - Kill Credit - Baros Runs to Barracks"] = {
164562,
},
["Ponipistola"] = {
164607,
},
["Debug - Garrison - NPC Takes Break - Remove Break Aura"] = {
164748,
},
["Invocar guardia de la garra de Terokkar"] = {
164875,
},
["Elección del jugador"] = {
305226,
},
["Ciudadela: Jardín de hierbas"] = {
165077,
},
["Mod Scale -20%"] = {
165091,
},
["Controlador de evento de aparición ola 1"] = {
165335,
},
["Comulgar con el Vacío"] = {
1248060,
},
["Activar"] = {
411401,
422263,
1247306,
1247319,
1247321,
1263994,
1264474,
1266459,
},
["Destruir espora"] = {
165990,
},
["Polymorph"] = {
166060,
},
["Vehículo para montar de Perno"] = {
166064,
},
["Colocando"] = {
411849,
},
["Trigger Multi Spells- Summoned Rylak - Quest Accept - Q34354"] = {
166912,
},
["Monedas de hierro deslucidas"] = {
166929,
166935,
166946,
166948,
166949,
166951,
166952,
166955,
166956,
166957,
166959,
166961,
166962,
166963,
178704,
},
["Astucia de rylak"] = {
167165,
},
["Ganchos de acero"] = {
167252,
},
["Escena de luciérnaga"] = {
167611,
},
["Poder"] = {
289670,
289671,
289752,
289758,
289763,
289764,
},
["Escena de cucaracha"] = {
168145,
},
["Cofre"] = {
417624,
418005,
418006,
418007,
418259,
418309,
418312,
418320,
418321,
418323,
418324,
418325,
418326,
418327,
418367,
418381,
418383,
418384,
418385,
418386,
418387,
418388,
418389,
418390,
420623,
420626,
420760,
420761,
421191,
421192,
423150,
423152,
423213,
423214,
423217,
423220,
423985,
423986,
424078,
424079,
424270,
424271,
424278,
424280,
428383,
428384,
},
["Guante de poder de megapuñetazo"] = {
168538,
},
["Start Converstion: Thorn vs Burning Blade Assassin 001"] = {
168585,
},
["Force Cast - Summon Burning Blade Assassin 003"] = {
168830,
},
["Trigger Multi Spells - Cancel Dummy Auras - Abandon Q36160 (Every Rose has its Thorn)"] = {
169055,
},
["Cuidador de semillas Tomen - Venta"] = {
169213,
},
["Aventurera Desii y Perrito"] = {
169353,
},
["Comprobar reaparición"] = {
169510,
},
["Garrison - Attack - Victory - No Buildings Damaged"] = {
169636,
},
["Garrison - Attack - Victory - No Buildings Damaged - Breakers"] = {
169638,
},
["Garrison - Attack - Victory - No Buildings Damaged - Thunderlords"] = {
169639,
},
["Garrison - Attack - Victory - No Buildings Damaged - Shadowmoon"] = {
169640,
},
["Garrison - Attack - Victory - No Buildings Damaged - Iron Horde"] = {
169641,
},
["Garrison - Attack - Victory - No Buildings Damaged - Ogre"] = {
169642,
},
["Garrison - Attack - Victory - No Buildings Damaged - Shadow Council"] = {
169644,
},
["Garrison - Attack - Victory - Ecology Primals"] = {
169648,
},
["Garrison - Attack - Victory - Ecology Breakers"] = {
169649,
},
["Garrison - Attack - Victory - Ecology Thunderlords"] = {
169651,
},
["Garrison - Attack - Victory - Ecology Shadowmoon"] = {
169652,
},
["Garrison - Attack - Victory - Ecology Iron Horde"] = {
169653,
},
["Garrison - Attack - Victory - Ecology Ogre"] = {
169655,
},
["Garrison - Attack - Victory - Ecology Shadow Council"] = {
169656,
},
["Trigger Multi Spell - Breadcrumb (Deeper into the Blasted Lands)"] = {
169727,
},
["Trigger Multi Spell - Breadcrumb (Deeper into the Blasted Lands) (Maraad)"] = {
169739,
},
["Entrar en la máquina topo"] = {
169974,
176641,
398460,
},
["Abandonar misión - Ratas sucias (Nidal Marea Oscura)"] = {
170768,
},
["Aliento del Vacío"] = {
1283430,
},
["El Vacío"] = {
400659,
},
["Vacío devorador"] = {
1228182,
},
["[DND] Icono de oro incrustado"] = {
171242,
},
["Vehículo para montar reparado"] = {
171356,
},
["Ojo de Aman'thul"] = {
171458,
},
["Marca de banda 6"] = {
171555,
},
["Marca de banda 7"] = {
171556,
},
["Marca de banda 8"] = {
171557,
},
["Ritual del Vacío"] = {
1214717,
},
["Ataque a la ciudadela - Misión de nivel máximo"] = {
172806,
},
["Roben - Cocinera de campo - Conversación"] = {
173041,
},
["Cena con el anciano de Elodar - Conversación"] = {
173171,
},
["Beber poción de restauración"] = {
173848,
},
["Waygate Credit"] = {
173932,
},
["Tremor de estampida"] = {
174797,
},
["Unused"] = {
194092,
247820,
},
["Ciudadela - Reiniciar raza de guardia"] = {
174977,
},
["Rompevoluntades"] = {
227670,
},
["Cantidad de recompensa de las misiones de joyería"] = {
176844,
},
["Crear silbato"] = {
177251,
177252,
177253,
177254,
177255,
177256,
},
["Temblor de cámara - Grande"] = {
209055,
},
["TEST - DND"] = {
177324,
177325,
177326,
177327,
},
["Ciudadela: Invocar Golpe de relámpagos, MUCHOS"] = {
177426,
},
["Trigger Multispells - Complete quest - 34692 (Delegating on Draenor)"] = {
177500,
},
["Nagrand 6.0:JP3 - Launch Quest - News for Nixxie (Alliance)"] = {
177981,
},
["Kill Credit - Nagrand 6.0:JP3 - Broken Precipice - Brokyo's Prized Possession"] = {
177989,
},
["Quest Complete - Tracking Quest - See Closed Chest - Horde - Garrison Attack"] = {
178136,
},
["Trigger Multi Spells - Accept Quest - The Stolen Heart"] = {
178146,
},
["Comer cangrejo"] = {
178181,
},
["Quest Failed - Finding a foothold"] = {
178783,
},
["Forcecast - Back up velen - Forces spell 160856 on player"] = {
178790,
},
["Tracking Quest Cleared - See Greblin Fastfizzle (Broken Precipice)"] = {
178846,
},
["Tracking Quest Cleared - See Shelly Hamby (Gloomshade Grove)"] = {
178855,
},
["Tracking Quest Cleared - See Thrall"] = {
178859,
},
["Ride Vehicle [DNT]"] = {
1281986,
},
["Llamas espirituales"] = {
251131,
},
["Cólera de la Crematoria"] = {
184323,
},
["Recarga de traslación"] = {
179823,
},
["Invasión de la Legión"] = {
384666,
},
["Enviar evento"] = {
204322,
204323,
204325,
204326,
229505,
258129,
284746,
},
["Cosmetic - Bloody Ghost Aura"] = {
180576,
},
["Corrupción vil"] = {
236137,
239088,
239444,
},
["Volar a la Costa Abrupta"] = {
233134,
233518,
233953,
},
["Engendrar"] = {
265296,
330539,
},
["Invocar a Malfurion"] = {
181853,
},
["Soltar"] = {
361520,
363134,
363158,
},
["Invocar a Elothir"] = {
181855,
},
["Invocar a Koda Zarpacerada"] = {
181856,
},
["Invocar a Nyandra"] = {
181879,
},
["Hechizo de prueba"] = {
182100,
199342,
242495,
},
["Destruir farol de Helira"] = {
182107,
},
["Infiltrarse en Garm: eliminar disfraz de Kvaldir"] = {
182109,
},
["Frenesí vil"] = {
237307,
},
["En busca del alma perdida: Forzar lanzamiento - Clonar objetivo"] = {
182586,
},
["Arrodillarse ante Helira"] = {
182599,
},
["Consumo de magia"] = {
182657,
},
["Luz"] = {
426766,
},
["Carga de sangrepiedra"] = {
182871,
},
["Invocar larvas infecciosas"] = {
183087,
},
["Establecer estado del mundo tipo invasión"] = {
183215,
},
["Invocar portal de la Legión"] = {
183217,
183340,
},
["Engendro de la Legión"] = {
183219,
},
["Colocar sensor"] = {
183320,
190825,
},
["Ver vagante nocturno"] = {
183613,
},
["Llamas corruptoras"] = {
419903,
},
["Invocar demonio de invasión al azar (pequeño)"] = {
183770,
},
["Mod Scale -17 to -23%"] = {
183953,
},
["Volar a Dalaran"] = {
212077,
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
["Barrica"] = {
271182,
},
["Mod Damage % Done +100% (All Magic Schools)"] = {
184868,
},
["Forzar lanzamiento - Arrodillarse ante Helira"] = {
185211,
},
["Fel Wall Prop Breaking - Earth"] = {
185273,
},
["Fel Wall Prop Breaking - Holy"] = {
185418,
190929,
},
["Misión completada"] = {
206864,
},
["Invocar fénix"] = {
361535,
361536,
},
["Rescatando"] = {
370237,
386239,
},
["Lanzagujas"] = {
294108,
},
["Conversación"] = {
278238,
281693,
281697,
},
["Tirolina"] = {
363673,
363926,
},
["Entrando en comunión"] = {
327943,
327944,
327945,
},
["Ciudadela: Astillero, nivel 2"] = {
187787,
},
["Ciudadela: Astillero, nivel 3"] = {
187788,
},
["Aparición visual de Xhul'horac"] = {
187836,
},
["Fragmentos de cuchilla"] = {
209718,
},
["Energizar tempestad"] = {
188372,
},
["Invocar holograma de Cresta Cuervo"] = {
188412,
},
["Aura de invocación de disipar a Jarod"] = {
188509,
232600,
},
["Oleada de Fuego del tótem de tempestad"] = {
188653,
},
["Misión Reunión Cantosombrío Invocar a Maiev"] = {
188954,
},
["Misión Reunión Cantosombrío Invocar a Jarod"] = {
188955,
},
["Logística mejorada"] = {
189189,
},
["No será el objetivo de Lanza explosiva"] = {
189496,
189765,
},
["Teletransporte al astillero"] = {
189842,
189843,
},
["Beneficio recibido: imagen (Reunir a los salvajes)"] = {
189866,
},
["Standing Beside Train [INTERNAL ONLY]"] = {
189954,
},
["Hacerse amigo de tortuga"] = {
190210,
},
["Onda de choque psiónica"] = {
190764,
},
["Actualizar fases"] = {
294488,
},
["Saludo drógbar"] = {
190980,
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
["Engendrar Garfasombría"] = {
192045,
},
["Remover estofado"] = {
192176,
},
["Dominancia de Helya"] = {
192395,
},
["Patada maestra"] = {
192967,
},
["Obliterar"] = {
358640,
},
["Potenciar a Thalyssra"] = {
193045,
},
["Alimentar a Silgryn"] = {
193130,
},
["Potenciar a Silgryn"] = {
193133,
},
["¿En qué número de hechizo estamos?"] = {
193181,
},
["¡Batacazo!"] = {
193697,
},
["Espejo interdimensional"] = {
194292,
},
["Abrojos"] = {
1315057,
},
["Reactivar ensamblaje Arcano"] = {
194290,
},
["Comienzo de la baba de Murky"] = {
194394,
},
["Eliminar infusión de Saylanna"] = {
194422,
},
["Eliminar afinidad Ley"] = {
194542,
},
["Controlador de succión de maná"] = {
194870,
},
["Tormenta inminente"] = {
376117,
},
["Vinculador de luz Ley - Rojo"] = {
195384,
},
["Vinculador de luz Ley - Naranja"] = {
195385,
},
["Trampa de arqueta desarmada"] = {
195492,
},
["Arqueta desarmada"] = {
195641,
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
["Última arqueta"] = {
195680,
},
["Salto doble"] = {
205354,
},
["Explosión de portal"] = {
196084,
},
["Consumir amigo de los bolsillo"] = {
196089,
},
["Tomando el control"] = {
203438,
},
["Efecto invocado"] = {
199249,
},
["Varita de Khadgar"] = {
196952,
},
["Tiempo tormentoso"] = {
197420,
200699,
},
["Ejército de uno"] = {
333672,
},
["Aguas turbulentas"] = {
358298,
},
["Tentáculo"] = {
269430,
285205,
},
["Contrahechizo enfocado"] = {
197913,
},
["Conversación de introducción"] = {
198227,
216102,
},
["Volar a Tormenheim"] = {
207807,
},
["Módulo de Atraquito: modo de generador de agujeros de gusano"] = {
200161,
},
["Módulo de Atraquito: modo de reparación"] = {
200158,
},
["Módulo de Atraquito: modo de fuegos artificiales"] = {
200160,
},
["Módulo de Atraquito: modo de distribución de tentempiés"] = {
200157,
},
["Módulo de Atraquito: modo de alhajas"] = {
200155,
},
["Módulo de Atraquito: modo de combate pilotado"] = {
200162,
},
["Lanzando rocas"] = {
372908,
383057,
},
["Runa Arcana"] = {
254082,
},
["Temporal de Larry"] = {
199995,
},
["Modo de fuegos artificiales"] = {
367411,
},
["Modo de distribución de tentempiés"] = {
367415,
},
["Modo de alhajas"] = {
367412,
},
["Habla con Ardonu"] = {
200581,
},
["Escena de las arañas"] = {
200735,
},
["Visual"] = {
371101,
371291,
436657,
},
["Visión del Vacío"] = {
299218,
299227,
299278,
302419,
},
["Potenciar a Oculeth"] = {
201451,
},
["Saludos de pirata"] = {
201461,
},
["Daga del Imperio Negro"] = {
285297,
291288,
},
["Comunión astral"] = {
450599,
},
["Evento de las líneas aleatorias de Toryl"] = {
202547,
},
["Garras malignas"] = {
203242,
},
["Interactuar con muñeco maligno de maná"] = {
203347,
},
["Disipación de marca"] = {
471499,
},
["Desaparición de enfocador de maná"] = {
203572,
},
["Manzanas envenenadas"] = {
203573,
},
["Florecimiento temprano"] = {
428937,
},
["Disipar ilusiones"] = {
203887,
217756,
},
["Oler"] = {
203759,
},
["Eyectar pasajero del cañón de Jandvik"] = {
203781,
},
["Invocar maestro ciudadano de Jandvik"] = {
203908,
},
["Teletransporte de la arena"] = {
203911,
},
["Invocar maestro guerrero de Jandvik"] = {
203934,
},
["Conversación de escena final"] = {
212419,
216104,
216742,
},
["Potenciar a Valtrois"] = {
204178,
},
["Desmontar balista"] = {
204214,
},
["Cancelar auras"] = {
285043,
298313,
298315,
330759,
},
["Afinidad acuática"] = {
204388,
},
["Confluencia de la Naturaleza"] = {
204542,
},
["Crear runa trampa"] = {
204575,
},
["Lanzamiento de la IA"] = {
277683,
281464,
298071,
310053,
311257,
311258,
311259,
317527,
319372,
329358,
342225,
342567,
343959,
344099,
},
["Collar de dominación"] = {
205061,
},
["Planear hasta el Refugio Alblanco"] = {
205366,
},
["Pilotando"] = {
385340,
},
["Eliminar beneficios de aspirante"] = {
205586,
},
["Balista reparada"] = {
205837,
},
["Autoexplosión de tonel de pólvora"] = {
206205,
},
["Desolación corruptora"] = {
206362,
},
["Canalizar cólera Sagrada"] = {
207099,
},
["División sombría"] = {
342134,
},
["Teletransporte a Aguja de La Ciudadela Violeta abajo - Paso de la Muerte"] = {
207371,
},
["Teletransporte a Aguja de La Ciudadela Violeta arriba - Paso de la Muerte"] = {
207374,
},
["Explosión de arpón"] = {
207500,
},
["Voluntad de la Naturaleza"] = {
208707,
},
["Invocar acechadores viles"] = {
208759,
},
["Animar"] = {
317355,
},
["Teletransporte a Ulduar"] = {
292589,
},
["Mal preparado"] = {
210421,
},
["Alafilada"] = {
210553,
},
["Teletransportando"] = {
211120,
211584,
211593,
292670,
},
["Volar al Templo de las Tormentas"] = {
211653,
},
["Kit de cervecero"] = {
211973,
},
["Desarraigar"] = {
1244325,
},
["Invocar centinela"] = {
213210,
},
["Cama de mascotas"] = {
299578,
},
["Eliminar mascarada"] = {
213462,
226740,
},
["Invocar abominación Arcana"] = {
213885,
},
["Alce de montar"] = {
214322,
},
["Modificación de escala 90-110%"] = {
214567,
},
["Agarre vil y teletransporte"] = {
214719,
},
["Entrar en Ventormenta"] = {
214723,
},
["Aceptar misión: La carga del caminavalles"] = {
215021,
},
["Lanzamiento de jabalina"] = {
351185,
},
["Aguantando"] = {
357003,
371801,
400210,
406852,
},
["Entrar en el Bastión Violeta"] = {
215687,
},
["Resolución llameante"] = {
216227,
},
["Hasta el final"] = {
216293,
},
["Crédito de muerte"] = {
287454,
},
["Profanación abyecta"] = {
216408,
},
["Activador de diálogo tras éxito en pisotear fruta"] = {
217506,
223158,
},
["Invocar escoltas de caravana de vino"] = {
218159,
},
["Romper gancho"] = {
219203,
},
["Prueba"] = {
303089,
303094,
306308,
321184,
395073,
395384,
430146,
453805,
},
["Disparo de cerdo callejero"] = {
221027,
},
["Cerdo callejero Ult"] = {
221032,
},
["Disparo lúgubre"] = {
221076,
},
["Aceptar misión: Cambio de estación"] = {
221339,
},
["Poderío de la Legión"] = {
221808,
},
["Hacha de filotormentas de Hargal"] = {
222331,
},
["Hacer sonar el Cuerno de Gjallar"] = {
222701,
},
["Entrar en el Templo de la Luz Abisal"] = {
222727,
},
["Modificación de escala 175%"] = {
222912,
},
["Recoger elekk"] = {
224398,
},
["Recoger raptor"] = {
224402,
},
["Escudo protector"] = {
225399,
},
["Coger múrloc"] = {
225687,
},
["Puerto de transporte de Joel"] = {
226065,
},
["Refugio de infusión Ley"] = {
226147,
},
["Haz de maná"] = {
226868,
},
["TEMP"] = {
226891,
226892,
226893,
226894,
226895,
226896,
226897,
226898,
226899,
},
["Inicio de disolver Arcano"] = {
1278930,
},
["7.0 - Class Hall - Mage - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228500,
},
["7.0 - Class Hall - Death Knight - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228501,
},
["7.0 - Class Hall - Demon Hunter - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228502,
},
["7.0 - Class Hall - Paladin - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228503,
},
["7.0 - Class Hall - Warlock - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228504,
},
["7.0 - Class Hall - Warrior - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228505,
},
["Aumentar modificación de escala"] = {
228831,
228832,
},
["Viaje en barco"] = {
229061,
},
["Invocar a Marchito enfadado"] = {
229158,
229203,
},
["Volar al Torreón Grajo Negro"] = {
229879,
},
["Prueba de sacudida de cámara"] = {
229873,
229874,
},
["Devorar vileza"] = {
230008,
},
["Blindaje vil"] = {
230289,
},
["Activador de área de Fuego vil"] = {
230743,
},
["Invocar a Marchito hambriento"] = {
230840,
230841,
},
["Salto del cielo"] = {
231166,
},
["Teletransporte de Elisande"] = {
231470,
},
["Salva de nieve"] = {
231487,
},
["¡Subidón!"] = {
470253,
},
["Invocar elementales de tiempo pequeños"] = {
232193,
232194,
},
["D'Bynn"] = {
233541,
236560,
},
["Elegir sede"] = {
234552,
},
["Trampa Huesopúa"] = {
244908,
},
["Cúpula de las Sombras"] = {
235294,
},
["Taxi"] = {
337456,
397463,
},
["Huir volando"] = {
235540,
},
["Suelo de ubicación de carga de salto"] = {
235741,
},
["Atracasol"] = {
236182,
},
["Campamento de bichos: al morir todos"] = {
236267,
},
["Oro"] = {
384520,
},
["Salir"] = {
460640,
472431,
1217012,
},
["Desgarro de plano"] = {
237370,
},
["Resucitar a los muertos"] = {
257846,
},
["Mejora de esencia vil"] = {
239139,
239140,
239141,
},
["Reparando"] = {
1241817,
},
["Escena final"] = {
239499,
},
["Tiempo de reutilización de campaña"] = {
239972,
},
["Broken Shore - Cosmetic - Army of the Dead - 2 - Periodic Effect"] = {
240011,
},
["Entrar en la gesta de la Costa Abrupta"] = {
240156,
},
["Ira cegadora - Niebla leve"] = {
240241,
},
["Ira cegadora - Niebla media"] = {
240242,
},
["Ira cegadora - Niebla densa"] = {
240243,
},
["Cosmético: estado de orbe de visión"] = {
240392,
},
["Cosmético de Magni"] = {
240441,
240442,
},
["Niebla vil"] = {
240907,
},
["Gran tajo"] = {
241179,
},
["Desplegar matriz de reconstitución"] = {
241512,
},
["Modificación de escala de -40% a -60%"] = {
241643,
},
["Cosmético: estado de pesadilla"] = {
241782,
},
["Conciencia intranquila"] = {
424856,
},
["Disipar sombras"] = {
242695,
},
["Elección de zona de Kul Tiras"] = {
242771,
},
["Modificar escala 175%"] = {
242845,
},
["Runa mogu visual"] = {
243633,
250621,
},
["Engendro conejo"] = {
243850,
},
["Pterrordáctilo"] = {
243919,
246244,
264306,
264307,
264731,
270258,
305241,
305242,
305243,
},
["Cuernoatroz"] = {
243944,
},
["Aprender hechizo"] = {
435312,
},
["Invocar tentáculos potenciados"] = {
245037,
},
["Hechizo de cobertura"] = {
296427,
},
["Cambio oscuro"] = {
245789,
},
["Cargar munición"] = {
246201,
246311,
},
["Terror de Urok"] = {
246275,
},
["Mejorar"] = {
385392,
385394,
385395,
385396,
},
["Caminar"] = {
398149,
},
["Barco de Randall"] = {
247435,
},
["Colocando incienso"] = {
247502,
},
["Hierro"] = {
261664,
},
["Atrapando"] = {
1265545,
},
["Estado de las Sombras"] = {
249500,
},
["Abandonar nave"] = {
249568,
},
["Estado vil"] = {
249595,
},
["Torrente del Vacío visual"] = {
250522,
},
["Esfera de animación"] = {
250716,
255731,
},
["Efecto de logro de Abalanzamiento de las Sombras"] = {
250747,
},
["Visión de orbe del Vacío"] = {
250809,
},
["Frasco de Flynn"] = {
251027,
},
["Derruir"] = {
1227756,
},
["Activador de área de Urok"] = {
251629,
},
["Restablecer hechizo"] = {
251720,
},
["Máquina topo"] = {
390156,
},
["Infusión alquímica"] = {
252927,
},
["REUTILÍZAME"] = {
372867,
},
["Bombardeo de la Legión"] = {
255713,
257364,
},
["Bendición del honrado"] = {
254210,
},
["Activador de área de Ju'ngo"] = {
254357,
},
["Liberar oscuridad"] = {
474519,
},
["Liberar a T'paartos"] = {
254817,
},
["Torrente de relámpagos"] = {
444057,
},
["Explosión atronadora"] = {
297457,
},
["Explosión de cargador de arena"] = {
255698,
},
["_JKL - Favorites Auto Add Test"] = {
256602,
},
["Infusión de azerita"] = {
275806,
275812,
275819,
},
["Teletransporte a Atal'Dazar"] = {
257700,
},
["Teletransporte a Fuerte Libre"] = {
257701,
},
["Canalización de bruja"] = {
266050,
},
["Teletransporte al Portal de La Fuente del Sol"] = {
257999,
},
["Furia de Talanji"] = {
258066,
},
["Genérico - Creador de demonio sanación completa"] = {
258193,
},
["Teletransporte a ubicación de escena final"] = {
258348,
},
["Restos de armadura"] = {
261713,
},
["Deflagración necrótica"] = {
315907,
},
["Trampa de cloaca"] = {
258639,
},
["Bala mortífera"] = {
259162,
},
["Estrujando"] = {
317175,
},
["Putrefacción sin límites"] = {
273056,
},
["Completamente saciado"] = {
259953,
},
["Potenciación de azerita"] = {
295050,
296706,
302866,
},
["Destruir larva"] = {
260418,
},
["Modificación de escala 130%"] = {
260742,
},
["¡Escuadrón Gob, al ataque!"] = {
261223,
},
["Éxito"] = {
383655,
},
["Carga silítida"] = {
261959,
},
["Cebo en el agua"] = {
262003,
},
["Sonido de avión de entrega de suministros aéreos"] = {
262457,
},
["Pergamino de flotar"] = {
263241,
},
["Impacto de palo de fuego"] = {
263403,
},
["Avatar del desierto"] = {
263633,
263851,
},
["Engendrar esbirro"] = {
263753,
},
["Lanzamadera"] = {
263897,
},
["Invocar a leñador enredado"] = {
263955,
},
["Azerita potenciada"] = {
275765,
},
["Colocando distracción"] = {
264310,
},
["Embate con concha"] = {
363729,
},
["Hechizo de ataque"] = {
264429,
},
["Limpiar vapores enfurecedores"] = {
264873,
},
["Preparar poción"] = {
265060,
265064,
},
["Summon Shredder Reset Cooldown"] = {
265188,
},
["Modificación de escala 115%"] = {
265731,
},
["Invocar chatarra de metal"] = {
266078,
},
["Rompiendo cadenas"] = {
266160,
266300,
272393,
272396,
272398,
272399,
},
["Absorción de azerita"] = {
278126,
284976,
284978,
},
["Estatua derribada"] = {
266987,
},
["Cólera de Vorrik"] = {
267349,
},
["Muerte de fungimántico"] = {
267654,
},
["Purga purificadora"] = {
269057,
},
["Ride Vehicle"] = {
270231,
270272,
270273,
},
["Torrente giratorio"] = {
268768,
},
["Vuelo al Altar de Putrefacción"] = {
269323,
},
["Porcentajes de salud de Dazar"] = {
269563,
},
["Explosión de azerita"] = {
283405,
},
["Ola de sangre"] = {
462268,
},
["Tallo de tallomar"] = {
270011,
},
["Invocar abominación"] = {
344954,
344958,
344976,
344977,
344978,
344979,
344981,
344982,
344983,
344985,
344989,
346840,
347165,
347211,
347212,
},
["Montar en el carro"] = {
270229,
},
["Misil espiritual"] = {
270476,
},
["Aparición de espíritu trol amistoso"] = {
270691,
},
["Mordisco de Akunda cargado"] = {
270885,
},
["Invocar a monstruos agregados míticos"] = {
271099,
},
["Asediar"] = {
302450,
},
["Rompiendo cadenas de mina marina"] = {
271535,
},
["Acción 4"] = {
271825,
},
["Acción 5"] = {
271826,
},
["Mod Scale -23%"] = {
272359,
},
["Plato de Cazatiburones recogido"] = {
272722,
},
["Comida de Cazatiburones recogida"] = {
272725,
},
["Montar en vehículo"] = {
272858,
272962,
276783,
276788,
276789,
276796,
276799,
276801,
286660,
305367,
305386,
305389,
307416,
308606,
308607,
308608,
333644,
334764,
365029,
374909,
396462,
396464,
407857,
432281,
464176,
1215210,
1223660,
},
["Desafío de Jani fallido"] = {
273156,
},
["Embestida ñam ñam"] = {
274078,
},
["Arenas cambiantes"] = {
274234,
},
["Frenesí salvaje"] = {
274240,
},
["Tic"] = {
274430,
},
["Tac"] = {
274431,
},
["Protocolo de desactivación remoto"] = {
274616,
},
["Coger plata de tormenta sin santificar"] = {
274691,
},
["Gran mención de los Klaxxi"] = {
275036,
},
["Ofrenda del Vacío"] = {
275213,
},
["Crear cráneo"] = {
276065,
334787,
},
["Tensión"] = {
277034,
},
["Eliminar tensión"] = {
277268,
},
["Sudario de arcanista"] = {
277748,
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
["Plaga de Zem'lan"] = {
279237,
},
["Adalid de los vulperas"] = {
279238,
},
["Jinete de las dunas"] = {
279239,
279240,
279241,
279242,
},
["Érase una vez un loa"] = {
279257,
},
["De tasca en tasca"] = {
279258,
},
["Potenciando el Corazón de Azeroth"] = {
279991,
280026,
280029,
284183,
},
["Firelands Lava Visual DNT"] = {
280090,
},
["Aumento de nivel del Corazón de Azeroth"] = {
295717,
},
["Aspirador de pececillos: engendrar peces"] = {
281948,
},
["Cebo de las cien brazas"] = {
281953,
},
["Tridente del océano profundo"] = {
283088,
},
["Quitar bombas de humo asfixiantes"] = {
282335,
},
["¡Inventar!"] = {
282591,
},
["Encontrar la reliquia oceánica"] = {
282698,
282712,
282714,
},
["Animar escombros"] = {
282767,
},
["Entregar carta"] = {
282950,
},
["Cabeza de tridente"] = {
284416,
},
["Mango de tridente"] = {
284417,
},
["Explosión de azerita dirigida"] = {
283224,
},
["frost nova cosmetic"] = {
283589,
},
["Eliminar Mantener invocación"] = {
283605,
},
["Piedra del Vacío encontrada"] = {
283669,
},
["Pulverizadores de pintura verde"] = {
284248,
},
["Xal'atath, Daga del Imperio Negro"] = {
284289,
},
["Palabras de Akunda"] = {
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
},
["Escupetornillos"] = {
292692,
297952,
},
["Baluarte solar"] = {
284547,
},
["Baliza de teletransporte Arcano"] = {
284612,
284617,
284619,
},
["Llamas de A'lar"] = {
284638,
284640,
},
["Invocar a A'lar"] = {
284648,
},
["GreenReset"] = {
285138,
},
["Marcar a Nathanos"] = {
285245,
},
["Conductos de reactor"] = {
1216286,
1216397,
},
["Hurgar en la herida"] = {
285436,
},
["Colocar a Xal'atath"] = {
285862,
},
["Engendrar grupo de abordaje derecho"] = {
286470,
},
["Espíritus armoniosos"] = {
286488,
},
["Vuelta en cohete"] = {
286860,
},
["Lanzamiento de bombardero"] = {
286863,
},
["Montar en bombardero de Pozzik"] = {
286926,
},
["Teletransporte a portaaviones"] = {
286952,
},
["Con piloto automático"] = {
286964,
313079,
},
["Efectos visuales de bombardero de Pozzik"] = {
287002,
},
["Montar en Grong"] = {
287061,
287393,
287394,
287395,
287396,
287397,
},
["Explosión de gas de añublo"] = {
287236,
},
["Empujar el botín"] = {
456076,
},
["Truco de teletransporte de Rastakhan"] = {
288820,
},
["Truco de teletransporte de prelado"] = {
288833,
},
["Truco de teletransporte de rebanacabezas"] = {
288834,
},
["Truco de teletransporte de rompedor de asedio"] = {
288837,
},
["Truco de teletransporte de Bwonsamdi"] = {
288838,
},
["Xal'atath despertada"] = {
289161,
},
["Bloqueo de Luz"] = {
289747,
},
["Protocolo de escudo"] = {
289817,
},
["¡Fuego rápido!"] = {
289845,
},
["Lo mejor de Gnomeregan"] = {
290039,
},
["Interferencia de robot de combate"] = {
290465,
},
["Invocaciones de santuario antiguo"] = {
290503,
},
["Mota de poder antigua"] = {
290518,
},
["Impactronador 5000"] = {
290592,
290628,
296296,
},
["Acribillador volátil"] = {
290651,
293083,
},
["Arma 4"] = {
290612,
},
["Repotenciador de robot"] = {
290600,
291809,
},
["Reiniciar lucha de orcos"] = {
290782,
},
["Colocar 1 pieza < 10"] = {
290877,
},
["Colocar 10 piezas (crear)"] = {
290893,
},
["Colocar 10 piezas (reponer)"] = {
290894,
},
["Reiniciar lucha de Jenkins"] = {
290914,
},
["Crear 3 piezas de repuesto"] = {
291195,
},
["Otorgar yunque"] = {
291312,
},
["Montón de oro"] = {
1227528,
},
["Reacción de activación de consola"] = {
292265,
},
["Slinging Ink - Trial Canceled"] = {
292276,
},
["Supercolisionador"] = {
292366,
297944,
},
["Entrega especial de Ricket"] = {
293066,
293069,
466453,
},
["Cordura perdida"] = {
292681,
},
["Migración de limpieza"] = {
292812,
},
["Dar pellejos al jugador"] = {
293049,
},
["Matrícula maldita"] = {
293867,
},
["Derrame de pintura"] = {
294205,
295370,
},
["Revisar batería drenada"] = {
294233,
},
["Activar torre de seguridad"] = {
294235,
},
["\"The Stuff Dreams Are Made Of\" Clean Up"] = {
294586,
},
["Aliados llamados"] = {
294851,
},
["Huyendo"] = {
294974,
},
["Bloqueo de huida"] = {
294975,
},
["Fin del Crisol"] = {
294997,
},
["Relé de transporte nulificador"] = {
295207,
},
["Dolor fantasma"] = {
295527,
},
["Modificación de escala -20%"] = {
295566,
},
["Depurar cofres"] = {
295631,
},
["Summon Bag of Cloth (DNT)"] = {
295880,
},
["Pulso oscuro"] = {
437476,
},
["Purificar tótem"] = {
296265,
},
["Invocar cangrejo"] = {
361043,
373504,
},
["Viaje en el espiacielos de los Mecánicos"] = {
296463,
},
["Crecimiento de coral"] = {
299689,
},
["Reubicador temporal"] = {
296644,
},
["Sistema de defensa de bobina Tesla"] = {
296731,
},
["Mejora de objetos"] = {
296758,
297032,
306008,
306011,
306012,
},
["Invocar a Niuzao"] = {
296818,
},
["Ir a otra parte"] = {
297011,
},
["Crear esquemas de núcleo de energía"] = {
297068,
},
["Llamas intensas"] = {
297539,
},
["Cancelar Mantener invocación"] = {
298091,
},
["Untalent Raid"] = {
298243,
},
["Viaje de simetría"] = {
298248,
},
["Pulverizador de pintura naranja"] = {
298469,
},
["Pulverizador de pintura azul"] = {
298471,
},
["Impacto de basura lanzada"] = {
298483,
},
["Destruyendo catapulta"] = {
298501,
},
["Speak with Nathanos Kill Credit [DNT]"] = {
298977,
},
["Reset Choice Quest [DNT]"] = {
299040,
},
["Speak with Lor'themar Credit [DNT]"] = {
299122,
},
["Tonques de combate"] = {
299209,
},
["Cocodrilo"] = {
299618,
},
["Nefarian"] = {
299660,
},
["[DNT] Send Event"] = {
432360,
432456,
432553,
1242888,
},
["Tejebaile"] = {
299826,
},
["Salpicadura grande"] = {
458166,
},
["Oreja puesta"] = {
299908,
},
["Vejiga llena de aire"] = {
299997,
},
["Candelabro"] = {
300093,
},
["Corriente de ánima"] = {
300112,
},
["Seguir ruta de transporte"] = {
300246,
301203,
},
["[DNT] Remove Item"] = {
381600,
381895,
381941,
382462,
},
["[DNT] Kill Credit"] = {
359505,
444513,
447011,
1213844,
1217264,
1246101,
1247299,
1254087,
1258079,
1258897,
1286023,
1286647,
1291096,
1314386,
},
["Mejorar capa"] = {
301500,
301579,
301589,
301600,
301601,
301602,
301603,
301604,
301605,
301606,
301608,
301609,
301610,
301613,
319707,
},
["La puerta doble"] = {
301595,
},
["Imagen de Azshara"] = {
301597,
},
["Modificación de escala 120%"] = {
301651,
},
["Escupir moneda"] = {
302038,
302039,
},
["OOX-Bombardero/MG Viaje"] = {
302217,
},
["[DNT] Flag Tracking Quest"] = {
367037,
406027,
},
["[DNT] Teleport"] = {
433558,
1225740,
1225811,
1227094,
1227433,
1246474,
1247373,
1250422,
1258119,
1259271,
1260727,
1262039,
1265365,
1265368,
1270578,
1278024,
1278031,
1278032,
1294893,
1294907,
},
["jkwon speel t1a"] = {
303099,
},
["jktes2a jkwon"] = {
303100,
},
["Supresión aérea"] = {
303151,
},
["¡Pop!"] = {
303327,
},
["Equipar armas de azerita"] = {
303464,
},
["Asador de Junkrete"] = {
303785,
},
["Kate's Dummy Spell [DNT]"] = {
303514,
},
["Flag Tracking Quest [DNT]"] = {
396944,
397059,
},
["Huevos rotos"] = {
303962,
},
["Zoatroide en incubación"] = {
303965,
},
["Crianza de medusas"] = {
303966,
},
["Intercambiar botín"] = {
304596,
304597,
304598,
},
["Invocar bocadragón"] = {
361078,
},
["Eliminar escombros"] = {
320426,
},
["Teletransporte seguro de barco"] = {
305310,
},
["Piloto de girocóptero - Macho 01"] = {
305608,
},
["Reprimenda de la Acusadora"] = {
305987,
},
["Volver a la puerta"] = {
306170,
306182,
},
["Crear marra"] = {
306762,
},
["Recolector de ánima"] = {
306882,
},
["Torre del Carcelero: Teletransporte a nivel 5"] = {
307184,
},
["Torre del Carcelero: Teletransporte a nivel 10"] = {
307188,
},
["Torre del Carcelero: Teletransporte a nivel 15"] = {
307190,
},
["Torre del Carcelero: Teletransporte a nivel 20"] = {
307191,
},
["Recoger a Cabeza Pétrea y lanzar al exterior"] = {
307296,
},
["Recoger a Cabeza Pétrea y lanzar al interior"] = {
307323,
307346,
},
["Recoger a Cabeza Pétrea y sostener"] = {
307325,
},
["Proyección ilusoria"] = {
307725,
},
["Dragar"] = {
324216,
},
["Desconcertado"] = {
460927,
},
["Cuerno de alarma"] = {
307912,
},
["Fragmento de arconte - Engendrar enemigos"] = {
307929,
},
["Reformar huesos"] = {
308057,
},
["Llevando tetera"] = {
308049,
},
["Destruir champiñones"] = {
308126,
},
["Invocar demonios"] = {
308310,
},
["Teletransporte a la necrópolis"] = {
315789,
},
["Jirón de demencia"] = {
308675,
},
["Activar ancla de alma"] = {
308714,
308740,
},
["Esfuerzo monstruoso"] = {
327000,
},
["Golpes descerebrados"] = {
326999,
},
["Cancelar sigilo"] = {
309972,
},
["Cazar al inquisidor Sorin"] = {
310240,
},
["Cazar al inquisidor Petre"] = {
310256,
},
["Cazar a la inquisidora Otilia"] = {
310261,
},
["Cazar al inquisidor Traian"] = {
310266,
},
["Cazar a la alta inquisidora Gabi"] = {
310272,
},
["Cazar a la alta inquisidora Radu"] = {
310278,
},
["Cazar a la alta inquisidora Magda"] = {
310283,
},
["Cazar al alto inquisidor Dacian"] = {
310290,
},
["Cazar al gran inquisidor Nicu"] = {
310295,
},
["Cazar a la gran inquisidora Aurica"] = {
310303,
},
["Abominación - Elegir"] = {
310429,
},
["7R4MP4 D3 4LM45"] = {
343987,
},
["Suelo tóxico"] = {
310619,
},
["Ver recuerdo"] = {
315330,
},
["Vomitivo"] = {
310979,
},
["Desempolvar ánima"] = {
313090,
},
["Invocar fantasmas"] = {
311515,
},
["Aura de montura Wig'nit"] = {
311795,
},
["Cancelar la toma de la ciudad"] = {
312115,
},
["Miedo aleatorio"] = {
312207,
},
["Controlar ubicación - Reinicio 1"] = {
312314,
},
["Llevando escritos prohibidos"] = {
312993,
},
["Soltar escritos prohibidos"] = {
312997,
},
["Crisálida abierta colocada"] = {
313013,
},
["Presenciado"] = {
313043,
},
["Llamas de Las Fauces"] = {
313296,
},
["Zángano de mina terrestre goblin"] = {
313467,
},
["Transformación en ogro"] = {
313583,
},
["Abominación - Visual"] = {
313735,
},
["Colocar piedrafauces"] = {
314004,
},
["Enmascarada"] = {
314025,
},
["Transferencia de ánima"] = {
324418,
},
["Ritual necrótico"] = {
314144,
316979,
325406,
325408,
326249,
},
["Propósito de la piedrafauces descubierto"] = {
314146,
314362,
321824,
},
["\"Procura no explotar\" abandonada"] = {
314178,
},
["[DNT] Crédito - Uldir comprobado"] = {
314674,
},
["Cancelar todas las mecánicas de \"Procura no explotar\""] = {
314354,
},
["Consejo de Draka"] = {
314465,
314641,
},
["Convicción de Kael'thas"] = {
314613,
314637,
},
["Crisálida de la Soñadora vinculada"] = {
315016,
},
["Forma de visión"] = {
315052,
315053,
315110,
456478,
},
["Recuerdo"] = {
434318,
442980,
443034,
443060,
1304189,
},
["Entrar en El fin del sueño"] = {
315155,
},
["Defensas de la biblioteca"] = {
315166,
},
["Salir de El fin del sueño"] = {
315160,
},
["Crecimiento óseo"] = {
323055,
},
["Atacar el templo"] = {
315345,
},
["Terminar El fin del sueño"] = {
315422,
},
["Hechizo de transporte"] = {
320466,
},
["Movimiento de Emeni"] = {
316033,
},
["¡Maldito!"] = {
1308503,
},
["Cancelar Sombralúgubre"] = {
316251,
},
["Absorción necrótica"] = {
317017,
},
["Participar en la batalla por Tirna Glayn"] = {
317071,
},
["Arrastrar a Mephiles"] = {
320178,
},
["Entrar en el camino de la totalidad"] = {
318008,
},
["Llevar corazón"] = {
318066,
},
["Lanzar corazón"] = {
318084,
},
["Poder purificador"] = {
318465,
},
["Efectos de no acechar Puño de Krengaath"] = {
319148,
},
["Añadir efectos de no acechar a invocación de elemental de ceniza"] = {
319272,
},
["Datos de emisión local de invocación de elemental de ceniza"] = {
319307,
},
["Polinización titilante"] = {
319308,
},
["Desuello cuidadoso"] = {
322727,
},
["Teleport to Ledge [DNT]"] = {
356135,
},
["Recoger llave"] = {
355288,
355290,
355293,
},
["Rastro resplandeciente"] = {
320427,
},
["Succionador de babas - Engendrar nódulos"] = {
320633,
},
["Xav"] = {
320695,
},
["Boleadora bomba"] = {
330555,
},
["Atiborrarse"] = {
321402,
},
["Captura"] = {
334950,
336121,
},
["Enseñar vuelo"] = {
321839,
},
["Humo cegador"] = {
321986,
},
["Tetera de Moche"] = {
322057,
},
["Justicia de Mograine"] = {
322704,
322705,
},
["Portal de Zolramus"] = {
334907,
},
["Búsqueda de la serenidad"] = {
322989,
},
["Perderse en sus pensamientos"] = {
323004,
},
["Debatir sobre sabores del té"] = {
323005,
},
["Disfrutar del aroma"] = {
323007,
},
["Luz bendecida"] = {
323070,
},
["Sentencia: orgullo"] = {
323170,
},
["Sentencia: agresión"] = {
323179,
},
["Sentencia: cobardía"] = {
323181,
},
["Sentencia: avaricia"] = {
323183,
},
["Sentencia: hipocresía"] = {
323185,
},
["Rezumando"] = {
462327,
462332,
468485,
},
["¡Guerra de comida!"] = {
323562,
323574,
},
["Elección del jugador 1"] = {
323754,
},
["Rebuscar arma"] = {
323956,
},
["Tintar"] = {
324084,
353614,
},
["¡A tu salud!"] = {
324126,
},
["Historia de Sibila Perdida"] = {
324554,
},
["Historia de Theotar"] = {
324573,
},
["Historia de Vulca"] = {
324576,
},
["Historia de Troche y Moche"] = {
324582,
347809,
},
["Carga en estampida"] = {
324913,
},
["Crisol de Almas"] = {
325487,
},
["Enviar evento de rumor"] = {
325864,
326300,
336505,
},
["Lanzar baba"] = {
325946,
},
["Envenenadores"] = {
325977,
},
["Iniciar misión 4"] = {
326250,
},
["Frente frío"] = {
413292,
1316445,
1316446,
1316447,
},
["Bayalunar seguida"] = {
327560,
},
["Hojarruna terminada"] = {
328115,
},
["Torrente de alma"] = {
328323,
328377,
328378,
},
["Forjado de hojarruna"] = {
328427,
},
["Charla resplandeciente"] = {
328522,
},
["Cancelar Reunir sombras"] = {
328999,
},
["Juego de té de Theotar"] = {
329473,
},
["Sujetando la bandeja de té de Theotar"] = {
329474,
},
["Taza de brindis de Theotar"] = {
329568,
},
["Teletransporte a Ardenweald"] = {
370341,
},
["Transporte de semillas silvestres"] = {
330984,
},
["Pequeño Eddie"] = {
331438,
},
["Quitar cuna de espíritus"] = {
331509,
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
["DNT WIP"] = {
331973,
},
["Cancelar: Todo"] = {
332221,
},
["Alas de Bayalunar"] = {
332434,
},
["Kill Credit (DNT)"] = {
361456,
386217,
399737,
406114,
},
["Furia de cosechador"] = {
332891,
},
["Prácticas de baile"] = {
333410,
},
["Zarcillos de pesadilla"] = {
333608,
},
["Ping Self - In Water [DNT]"] = {
333954,
},
["Teleport: Cleaner Vehicle [DNT]"] = {
333971,
},
["Llevando gormito"] = {
333992,
},
["Ping Self - In Crate [DNT]"] = {
333995,
},
["Ping [DNT]"] = {
1238022,
},
["Kill Credit [DNT]"] = {
372928,
372984,
373066,
378265,
382202,
382208,
382209,
382653,
382655,
383053,
383054,
383056,
386261,
399068,
399083,
},
["Cancel Aura [DNT]"] = {
454858,
467126,
467871,
468404,
1228191,
1240307,
},
["Ola de oscuridad"] = {
334187,
},
["[DNT]"] = {
462788,
463520,
463522,
1227720,
1227722,
1271334,
},
["Aplastamiento terráneo"] = {
407590,
},
["Trampa de Ta'saran"] = {
334588,
},
["Alijo de hada esquiva"] = {
334627,
},
["Aperitivo"] = {
1250723,
},
["Iniciar conversación de elección de curia"] = {
335029,
},
["Tañer campana"] = {
346845,
346874,
346883,
346884,
346885,
346886,
346887,
346888,
346889,
346890,
},
["Crear mochila"] = {
335131,
},
["Enséñame la pasta"] = {
336113,
},
["Tetera de la suerte de Moche"] = {
336325,
},
["Tetera formal"] = {
336676,
336689,
},
["Cópiame"] = {
337615,
},
["Expuesto al peligro"] = {
344742,
},
["Materiales de trabajo despojados"] = {
338675,
},
["Charco mugroso"] = {
338870,
},
["Recitar"] = {
338915,
},
["Restaurando"] = {
339329,
},
["Prueba - Establecer kyriano"] = {
339431,
},
["Prueba - Establecer ninguno"] = {
339432,
},
["Prueba - Establecer necroseñor"] = {
339433,
},
["Prueba - Establecer sílfide nocturna"] = {
339434,
},
["Flotación fúngica"] = {
340178,
},
["Transición de fase de Xy'Mox"] = {
340558,
},
["Llevando bote de ánima"] = {
340656,
},
["Listo para lanzar"] = {
341464,
},
["¡Lánzame bien alto!"] = {
341465,
},
["¡Lánzame bajo!"] = {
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
["Lanzamiento por el aire"] = {
341470,
},
["Gratitud de los liberados"] = {
342276,
},
["Repeler a Kaal parte 0 v2"] = {
342627,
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
["Fuera de zona (alerta)"] = {
344601,
344652,
428935,
449230,
},
["Backup Spell [DNT]"] = {
396942,
397028,
397029,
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
["Nobleza obliga"] = {
345199,
},
["Especial de montura de mascota"] = {
346408,
},
["Reparar campana"] = {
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
["Repaired: Bell 01 [DNT]"] = {
346749,
},
["Carne de baba reactiva"] = {
346989,
},
["Invocar a Stanikos"] = {
347196,
},
["Puño cosido"] = {
347209,
},
["Sylvanas"] = {
353660,
355148,
},
["Liberar animales"] = {
347739,
},
["Marcar cliente único aleatorio"] = {
348001,
},
["[DNT] Send Wave 01"] = {
348297,
},
["[DNT] Send Wave 02"] = {
348298,
},
["Ondas de metal"] = {
348563,
},
["Construction Finished [DNT]"] = {
348906,
},
["Cancel Entourage [ DNT]"] = {
349253,
},
["Garfio de Silbaviento"] = {
349300,
},
["Construction Started [DNT]"] = {
349743,
},
["Foundation Spawned  [DNT]"] = {
349745,
},
["_JKL - test"] = {
349810,
},
["Test Sound - Broker Music Short Activate [DNT]"] = {
349915,
},
["Finalizar la batalla de Ardenweald"] = {
349960,
359263,
},
["Salir de la batalla de Ardenweald"] = {
349961,
},
["Entrar en la batalla de Ardenweald"] = {
349973,
351736,
},
["Cosmetic - Slime Helmet"] = {
350125,
},
["Lealtad de Skyja"] = {
350472,
356066,
356067,
356068,
},
["[DNT] Ceremony Trigger"] = {
350619,
},
["Volar al Bastión Celestial"] = {
350751,
},
["[DNT] Dummy Ping"] = {
450814,
},
["Teletransporte a Exoramas"] = {
350874,
},
["[DNT] Kill Credit: Incense"] = {
351048,
351784,
},
["[DNT] Kill Credit: Anima"] = {
351049,
},
["[DNT] Kah-Than Delay"] = {
351259,
},
["[DNT] Kill Credit: Offering"] = {
351312,
},
["[DNT] Kill Credit: Journal"] = {
351783,
},
["[DNT] Kill Credit: Search Complete"] = {
351785,
},
["[DNT] Cancel Aura"] = {
453891,
453907,
1290663,
1291829,
1325498,
1325752,
},
["Teleport to Tremaculum Wall [DNT]"] = {
351934,
352298,
352544,
},
["¡Moche al rescate!"] = {
351935,
},
["Telar de destinos"] = {
352991,
},
["Carretilla del té"] = {
352228,
},
["Soulbind Trait [DNT]"] = {
352247,
},
["Cancelar invocaciones"] = {
365589,
},
["Misión de Temel"] = {
352299,
},
["Carga de salto de Al'dalil"] = {
352416,
},
["Crecen tan rápido..."] = {
352543,
352712,
352713,
352714,
352715,
352716,
352717,
},
["Atuendo de moquito"] = {
352870,
},
["[DNT] Kill Credit: Infected"] = {
353222,
},
["Descripción"] = {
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
["Paseíto de Choofa"] = {
353796,
},
["Teleport to Crucible of the Damned [DNT]"] = {
353801,
},
["Visuals [DNT]"] = {
353850,
353893,
353913,
354418,
},
["[DNT] Cancel Everything"] = {
354078,
354079,
354089,
375101,
417266,
417283,
419424,
419425,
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
["AI Cast Horn (DNT)"] = {
354134,
},
["Cobertura de hechizo de portal"] = {
354220,
},
["[DNT] Spawn"] = {
468477,
},
["Prisión de alma soltada"] = {
354601,
354651,
354652,
354814,
354817,
354819,
},
["[DNT] Uther Death"] = {
354605,
354609,
358886,
},
["Explosión de la puerta del cuarto de correos"] = {
354939,
},
["Embate en carrera"] = {
355186,
},
["Fuerza sobrecargada"] = {
355364,
},
["Grilletes jurafauces"] = {
357843,
},
["Almacenamiento de reorientación"] = {
355607,
},
["Cancel Everything [DNT]"] = {
368807,
368808,
},
["Domesticar al salvajizo"] = {
356137,
},
["Grilletes de maldición"] = {
356568,
},
["Escoltando suministros de asalto"] = {
356670,
},
["[DNT] Area Trigger Visual"] = {
409390,
410347,
},
["[DNT] Automa Sound Test - Talk Emote"] = {
357111,
},
["[DNT] Automa Sound Test - Talk Question Emote"] = {
357117,
},
["[DNT] Automa Sound Test - Talk Exclaim Emote"] = {
357118,
},
["[DNT] Test Spell"] = {
400151,
},
["Reforzar el asalto"] = {
357487,
357488,
357490,
},
["So'leah Health Threshold [DNT]"] = {
357693,
},
["Grómit finolfato"] = {
357939,
359012,
},
["Surf"] = {
358147,
358246,
},
["[DNT] Flame Vent Trigger Visuals"] = {
358202,
},
["Cazaestelas Arvillo"] = {
358251,
},
["[DNT] Conversation"] = {
472942,
473835,
473879,
473888,
473894,
473905,
1239381,
1240096,
1241605,
1286152,
1287007,
},
["Mi Obet"] = {
364813,
},
["Marcas de la guía de mazmorras"] = {
358629,
},
["[DNT] Placeholder"] = {
358660,
358661,
358662,
},
["[DNT] Necklace Swap"] = {
358680,
},
["Colmillo súbito"] = {
358726,
},
["[DNT] Hexagon Movement 10 - Summon"] = {
359017,
},
["Paso de gesta de Chutelandia"] = {
359163,
},
["Nube de progenio"] = {
359212,
},
["[DNT] Play Conversation"] = {
429209,
429210,
429212,
429213,
429218,
1239341,
1247300,
1247369,
1262046,
},
["[DND] Ride Vehicle"] = {
359810,
363302,
},
["Controlando el robot progenitor"] = {
359826,
},
["Aparición de mano"] = {
361239,
},
["Portal de Firim"] = {
362367,
362368,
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
["Ubicación de exploración"] = {
360962,
366319,
366320,
366321,
366322,
},
["Invocar salamandra"] = {
361068,
389552,
},
["Invocar bestia fluvial"] = {
361075,
},
["Invocar hidra"] = {
361076,
},
["Invocar cantaespina"] = {
361079,
},
["Invocar cantaespinas"] = {
361125,
},
["[DNT] Cancel Conversation"] = {
426100,
435099,
435346,
435530,
435562,
436301,
1308969,
},
["Invocar cuervo de fuego"] = {
361538,
361540,
390337,
},
["Invocar caracol"] = {
361541,
361543,
},
["Invocar magmamut"] = {
361545,
361547,
390330,
},
["Pocopoc perceptivo"] = {
361928,
},
["[DNT] Start Conversation"] = {
422647,
},
["Blocker Aura: Ability 1 (Dirt) [DNT]"] = {
362140,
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
["Gancho automático"] = {
367105,
},
["Ride Gargoyle [DNT]"] = {
362602,
366774,
},
["Resolución de Gladiador"] = {
366220,
366221,
366236,
},
["Conocimiento poderoso"] = {
369008,
},
["La defensa de Pocopoc"] = {
362784,
362865,
},
["Lightning Pools Visual"] = {
362971,
},
["Corrutinas de apoyo activadas"] = {
362993,
},
["Nave"] = {
453847,
},
["[DND] Cancel Auras"] = {
363380,
},
["Desactivar salto"] = {
363456,
},
["[DNT] Override Trigger"] = {
363820,
},
["Obrero maduro"] = {
363836,
363838,
},
["Caza del tesoro"] = {
363925,
},
["[DNT] Geyser Trigger"] = {
364104,
},
["Odio creciente"] = {
364648,
},
["10.0 The Forbidden Reach - Raszageth the Storm-Eater Trigger 002 (Visual)"] = {
365059,
},
["Fire Rifle Periodically [DNT]"] = {
365435,
},
["Orden de Neltharion cumplida"] = {
365506,
},
["Artefacto extraño"] = {
1222222,
},
["Prueba del prototipo"] = {
365977,
},
["[DNT] Teleport Trigger"] = {
365983,
},
["[DNT] Visual"] = {
437364,
},
["Nodo aprendido terrestre 02"] = {
366577,
},
["Errático"] = {
366682,
},
["[DNT] Search"] = {
366717,
},
["Haz potenciador"] = {
366798,
},
["Salto hacia delante"] = {
367328,
},
["[DNT] Complete Tracking Quest"] = {
384555,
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
["[DNT] Create Item"] = {
1259400,
},
["[DNT] Cancel Summons"] = {
367816,
367849,
367860,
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
1279018,
1279059,
1279737,
1281330,
1287160,
1287335,
},
["Lanzar excavadores mágicos"] = {
368253,
},
["Excavación mágica"] = {
368256,
382012,
},
["Retirar monarca gnoll"] = {
368285,
},
["Recuerdo inolvidable"] = {
432892,
},
["Destrozar Recrecimiento geomental"] = {
368343,
},
["Retirar monarca gnoll montado"] = {
368505,
},
["¡Tour aéreo guiado!"] = {
368606,
},
["Teletransporte a Krev'rel"] = {
368658,
},
["Cancel Tourguide [DNT]"] = {
368806,
},
["Boss Despawn Aura [DNT]"] = {
368928,
},
["[DNT] Destroy Yugosa's Bloody Journal Page"] = {
369104,
},
["Kill Count Advancement [DNT]"] = {
369131,
},
["Convo Starter [DNT]"] = {
369137,
},
["Vientos de Ohn'ahra"] = {
369393,
},
["Temporal Mote Destroy"] = {
369614,
},
["Question>Exclamation [DNT]"] = {
369704,
},
["Talk>Exclamation [DNT]"] = {
369705,
},
["Create Temporal Mote Pt 2 - Create"] = {
369715,
},
["Create Temporal Mote Pt 1 - AICast"] = {
369716,
},
["Fragmento de piedra de juramento"] = {
369773,
},
["Forja obsidiana"] = {
369783,
},
["Piedra de juramento obsidiana"] = {
369785,
},
["[DNT] Gleamfish Aura"] = {
369944,
},
["[DNT] Red Mist"] = {
370038,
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
["Llamar a salamandra"] = {
370139,
388975,
},
["[DNT] Collect Screechflight Pendant"] = {
370195,
},
["[DNT] Cancel - Screechflight Disguises"] = {
370199,
},
["[DNT] Gorloc Historian - Create Items"] = {
370213,
},
["Lanzando paracaídas"] = {
370219,
},
["Usar mira de reconocimiento"] = {
370275,
},
["[DND] Zoom 30"] = {
370277,
},
["[DND] Zoom 20"] = {
370278,
},
["[DND] Zoom 10"] = {
370281,
},
["[DNT] Curious Chest Found!"] = {
370282,
},
["Teletransporte a Jardines Esmeralda"] = {
370352,
},
["Poción reconfortante"] = {
370376,
371502,
},
["Incienso sagaz"] = {
371234,
371250,
},
["¡Flota!"] = {
370906,
},
["Create Gnawbone Armaments [DNT]"] = {
371088,
},
["Soltar huevo en estofado"] = {
371285,
},
["[DNT] Cancel Screechflight Disguise"] = {
396082,
},
["End Climb [DNT]"] = {
371431,
},
["Salto sospechoso"] = {
371542,
371544,
},
["[DNT] Spell"] = {
411852,
},
["rleask Test Empowered Spell"] = {
371749,
},
["Kill Credit: Ipko Found [DNT]"] = {
371781,
},
["[DND] Zoom Dummy"] = {
371795,
},
["Despawn summoned units [DNT]"] = {
371882,
},
["[DNT] Play Scene"] = {
426153,
},
["El huevo hace bum"] = {
372333,
},
["[DNT] Barrier Argument + Kill Credit"] = {
372351,
},
["REUSEME"] = {
372889,
},
["Geoscanner Test [DNS]"] = {
372758,
},
["Teleport [DNT]"] = {
389613,
397556,
397557,
397558,
397562,
397563,
397564,
439845,
440318,
440321,
451540,
1226778,
},
["Lanzando cuerda"] = {
373068,
383055,
},
["Latigazo de cuerda"] = {
373072,
373092,
},
["[DNT] Kill Credit - Pulling Door Bubble"] = {
373187,
},
["[DNT] Chromie Change to Dragon Form - Spell Ping"] = {
373193,
},
["[DNT] Cancel Snowstorm"] = {
373199,
},
["[DNT] Kill Credit - Drain Time Crystals"] = {
373260,
},
["[DNT] Test"] = {
449362,
},
["[DNT] RIVER RAPIDS RIDE: Fish Target Visual"] = {
373551,
},
["Mail Aura Cancel"] = {
373587,
},
["Cancel Tracks Periodic Aura"] = {
373650,
},
["[DNT] Ward Periodic"] = {
373889,
},
["Aparición de jefe de recolección"] = {
374069,
},
["[DNT] Ice Wyrm Avoidance Vis"] = {
374079,
},
["[DNT] Bound Shader"] = {
374589,
},
["Neblina helada"] = {
374628,
},
["[DNT] Net Visual"] = {
374749,
},
["Rescue Marmoset [DNT]"] = {
374818,
},
["[DNT]Titan Ward Ball Kill Credit 1"] = {
374978,
},
["[DNT]Corrupted Springwater Death"] = {
375224,
},
["Conversation [DNT]"] = {
470150,
470151,
470180,
470191,
1266186,
},
["Portal de bronce"] = {
375488,
},
["Blade of the Storm-Eater Visual"] = {
375564,
},
["[DNT]Water Pylon Interact Spell"] = {
375566,
},
["[DNT] Rescuing Lukh"] = {
375589,
},
["[DNT]Cancel Carrying Aura"] = {
375595,
},
["[DNT] Unused"] = {
375702,
},
["Remolino enfurecido"] = {
375770,
},
["Teleport to Conservatory Outpost [DNT]"] = {
376451,
},
["Windfiend Summoning Trigger Visual"] = {
376462,
},
["Estandarte de herbología de expedicionario"] = {
387229,
387249,
387251,
},
["Estandarte de geología de expedicionario"] = {
387909,
387933,
387934,
},
["Inmune a Nieve cegadora"] = {
376830,
},
["[DNT]Lasher Emerge and Submerge Cosmetic"] = {
377049,
},
["Cower From Lightning [DNT]"] = {
377110,
},
["Despegue de dragón"] = {
377123,
},
["[DND] Cancel Stasis"] = {
377132,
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
377352,
377425,
},
["Toddy sabe qué hacer en la consola de estasis central"] = {
377196,
},
["Bubble Stasis Failure [DNT]"] = {
377211,
},
["Decoración de llama"] = {
394405,
394409,
397346,
},
["Penarígneo demente"] = {
395703,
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
["Proyección onírica"] = {
377913,
},
["Suministros del Consorcio de Artesanía"] = {
377621,
},
["Golpes tocados por la tierra"] = {
377661,
},
["Ábrete sésamo"] = {
377698,
},
["Reanudación de estasis de burbuja"] = {
377817,
},
["Acometida áurea"] = {
378206,
},
["Has Orb [DNT]"] = {
378252,
},
["Atraer protodragón"] = {
378253,
},
["Fijar limpieza"] = {
378263,
},
["Kill Credit: Captured ANY Proto-dragon [DNT]"] = {
378300,
},
["Kirin Tor Air Defense (DNT)"] = {
378308,
},
["Cosmetic - Lunar Aura"] = {
381242,
},
["Generic Target Visual [DNT]"] = {
381422,
},
["Ipko Target Visual [DNT]"] = {
381426,
},
["[DNT]Whelpling Despawn"] = {
381453,
},
["Playtest Teleport to Waking Shores"] = {
381499,
381510,
},
["Playtest Teleport to Ohn'ahran Plains"] = {
381505,
},
["Playtest Teleport to Azure Span"] = {
381508,
},
["Playtest Teleport to Thaldraszus"] = {
381509,
},
["[DNT] Summon Rift - Exit"] = {
381735,
},
["10.0 Explorers - Ch1 - Naleidea Offers Next Steps and then Leaves"] = {
381984,
},
["Lanzando piqueta de Haephesta"] = {
382013,
},
["[DNT] Spectral Camera"] = {
382047,
},
["Ídolo de descomposición pura"] = {
382116,
388611,
},
["Teleport to Embassy [DNT]"] = {
382181,
},
["Blocker Aura: Primalists [DNT]"] = {
382184,
},
["Blocker Aura: Dragonriders [DNT]"] = {
382185,
},
["Blocker Aura: Djaradin [DNT]"] = {
382186,
},
["Return to Ground [DNT]"] = {
382187,
},
["[DNT] Fire Prof Gear Conversation"] = {
382439,
},
["Vehicle Defense (DNT)"] = {
382534,
382635,
382637,
},
["Yes to Picking Up Kit [DNT]"] = {
382543,
},
["[DNT] Thomas New Bottle Cleanup"] = {
382568,
},
["Photo Spot Visual 1 [DNT]"] = {
382594,
},
["Photo Spot Visual 2 [DNT]"] = {
382599,
},
["Photo Spot Visual 3 [DNT]"] = {
382600,
},
["Summon Spheres (DNT)"] = {
382651,
},
["Event Test [DNT]"] = {
382807,
},
["Kill Credit: Flare [DNT]"] = {
382809,
},
["Kill Credit: Arrival [DNT]"] = {
382810,
},
["Q70041 Abandoned (DNT)"] = {
382915,
},
["[DNT] Kill Credit Jimothy"] = {
383144,
},
["[DNT] Kill Credit Jimothy Main"] = {
383145,
},
["Remove ALL Gear Auras [DNT]"] = {
383380,
},
["[DNT] Get Pulled"] = {
383434,
392328,
},
["Reaction Minigame (DNT)"] = {
383498,
383557,
},
["¡Juego completado!"] = {
383662,
},
["[DNT]Titan Ward Ball Kill Credit 2"] = {
383713,
},
["[DNT]Titan Ward Ball Kill Credit 3"] = {
383715,
},
["Quédate un rato"] = {
384091,
400902,
404337,
410989,
417802,
441114,
453613,
},
["Barrera ablativa"] = {
389726,
},
["Tempo Arcano"] = {
383997,
},
["Smoky poof - area vfx [DNT]"] = {
384334,
},
["Llama primigenia"] = {
397114,
},
["[DNT]Cancel Sack Carrying Aura"] = {
384556,
},
["[DNT] Alchemy Spec Point Mentor"] = {
384722,
},
["[DNT] Blacksmith Spec Point Mentor"] = {
384746,
},
["[DNT] Enchanting Spec Point Mentor"] = {
384747,
},
["[DNT] Engineering Spec Point Mentor"] = {
384748,
},
["[DNT] Herbalism Spec Point Mentor"] = {
384749,
},
["[DNT] Inscription Spec Point Mentor"] = {
384750,
},
["[DNT] Jewelcrafting Spec Point Mentor"] = {
384751,
},
["[DNT] Leatherworking Spec Point Mentor"] = {
384753,
},
["[DNT] Mining Spec Point Mentor"] = {
384754,
},
["[DNT] Skinning Spec Point Mentor"] = {
384755,
},
["[DNT] Tailoring Spec Point Mentor"] = {
384756,
},
["Empujar tesoro de alquimia"] = {
384806,
},
["Cancelar Asfixiándose I"] = {
384934,
},
["Voltear mesa"] = {
386206,
},
["[DNT] Personality Quiz Drop Aura"] = {
385858,
},
["Aura Kill [DNT]"] = {
386065,
},
["Carrying Slyvern Kits [DNT]"] = {
386238,
},
["[DNT] Honey Plum Visual (LQM)"] = {
386280,
},
["Revealed [DNT]"] = {
386345,
},
["[DNT] Collect Honey Plum"] = {
386351,
},
["Discard Totem [DND]"] = {
386643,
},
["Dando un paseo al cachorro"] = {
386805,
},
["¡Alanceado!"] = {
387155,
},
["Náufrago de burbujas"] = {
387188,
},
["Marcar comentario"] = {
387226,
},
["[DNT] Cancel Aura - Time Traveling"] = {
387378,
},
["[DNT] Cancel Aura - Cooling Off"] = {
387380,
},
["Administer Medicine Gossip Cast [DNT]"] = {
388189,
},
["Throw Ball Back [DND]"] = {
388803,
},
["Catch [DND]"] = {
388806,
},
["Duck Standing on Turtle [DNT]"] = {
388833,
},
["Prueba de Teletransporte a Valdrakken"] = {
388916,
},
["Llamar salamantra"] = {
388977,
},
["Kill Credit: Power Core Fully Attuned"] = {
389012,
},
["Núcleo de energía totalmente armonizado"] = {
389023,
},
["Ottuk Ping [DNT]"] = {
389145,
},
["Capucha de soplafuegos"] = {
389173,
},
["[DNT] Spirit Form"] = {
389485,
},
["Ramito de ilusión: Magma"] = {
389777,
},
["Fragmento de Irideus"] = {
389785,
},
["[DNT] Risen Heroes Weapon Kill Credit"] = {
389901,
},
["Descansando con tu falcón"] = {
390285,
},
["Piedra ritual de monarca"] = {
390638,
390652,
390829,
390830,
390863,
390866,
390884,
390887,
},
["Fuegos artificiales azures"] = {
390641,
},
["Tarasek flamaescama"] = {
390716,
},
["Ventisca localizada"] = {
391038,
},
["Feliz megafiesta colmillarr"] = {
391067,
391069,
391070,
391071,
391072,
391073,
391074,
},
["Feliz megafiesta del pescado colmillarr"] = {
391053,
},
["Invocación suprema"] = {
391132,
},
["Cría obsidiana"] = {
391334,
},
["[DNT] Kill Credit - Rebellious Cliffs WQ"] = {
391173,
},
["Disfraz de centauro modesto"] = {
391605,
},
["[DNT] Flag Tracking Quest: Garden Party - 0X - Start"] = {
391778,
},
["[DNT] Flag Tracking Quest: Garden Party - XX - End"] = {
391779,
},
["Gorloc Shore Field Experiment Cancel [DNT]"] = {
391824,
},
["Raszageth Phase Transition Info Dummy"] = {
392000,
},
["Carga de Indomable"] = {
392011,
},
["Célula Arcana inestable"] = {
392148,
},
["[DNT] Despawn Aura"] = {
392154,
433387,
},
["[DNT] Pushed Snowball"] = {
392155,
},
["[DNT] Controller 2 hour timer"] = {
392604,
},
["Perform Actionset [DNT]"] = {
392676,
},
["Efecto de sanación"] = {
392746,
},
["[DND] Cancel Not Valid for Storms"] = {
393423,
},
["Oteador de la Dragontina Robusta"] = {
393468,
},
["Volver a la cubierta"] = {
393469,
393477,
},
["Oteador de la Dragontina Desafiante"] = {
393475,
},
["[DNT] Force Mount into Ready Anim"] = {
393837,
},
["[DNT] Yeti Wear Hard Construction Hat"] = {
394210,
},
["[DNT] Yeti Hold hobo Sack"] = {
394211,
},
["Review Box Positive response [DNT]"] = {
394353,
},
["Expulsar babosas"] = {
394666,
394668,
394691,
},
["Infinito"] = {
395074,
413624,
413659,
},
["Turn in Convo [DNT]"] = {
395276,
},
["[DNT] Cancel Player Stormbuff"] = {
395356,
},
["[DNT] Show Menu"] = {
395822,
},
["Surf Exit [DNT]"] = {
395890,
},
["Capitán flamaescama"] = {
396039,
},
["Recibiendo los rayos del sol"] = {
396170,
},
["Estandarte de expedicionario"] = {
396255,
396256,
396257,
},
["Slippery Salmon Despawn Timer (DNT)"] = {
396421,
},
["Clear Highlights (DNT)"] = {
396510,
},
["Cosmetic"] = {
1249175,
},
["[DNT] Reward Baby Turtle"] = {
396747,
},
["Fuente congelada"] = {
396804,
},
["[DNT] Fire Cloud Area Trigger Spell Visual"] = {
396852,
},
["[DNT] Cutting Winds Trigger Visual"] = {
397018,
},
["Lanzar comida para hienas"] = {
397042,
},
["Lanza de hueso de ballena"] = {
397065,
397066,
},
["Infusión ancestral"] = {
397069,
},
["Silbato de cazador"] = {
397071,
},
["Debug (DNT)"] = {
397078,
},
["[DNT] Boulder Vehicle Area Trigger Visual"] = {
397126,
},
["[DNT]Boulder Spawn"] = {
397158,
},
["[DNT] Dirt Cloud Spell Visual"] = {
397162,
},
["[DNT] Storm Buff Air Visual"] = {
397422,
},
["[DNT] Storm Buff Earth Visual"] = {
397423,
},
["[DNT] Storm Buff Fire Visual"] = {
397424,
},
["[DNT] Storm Buff Water Visual"] = {
397425,
},
["Entrar en el Bastión Lobo Gélido"] = {
397489,
},
["Cancelar guardián de Pavethal"] = {
397731,
398706,
},
["Impacto de trueno"] = {
399605,
},
["[DNT] Kill Credit to Party"] = {
397760,
},
["Entrar en el alijo"] = {
397822,
},
["Salir de la cámara"] = {
397823,
400692,
},
["[PH] Enter Vehicle Tyr - Empty"] = {
398058,
},
["[PH] Exit Vehicle Tyr - Empty"] = {
398060,
},
["[PH] Forced Exit Vehicle Tyr - Empty"] = {
398062,
},
["Trading Post Customer 2 [DNT]"] = {
398125,
},
["Trading Post Customer 3 [DNT]"] = {
398126,
},
["Trading Post Customer 5 [DNT]"] = {
398128,
},
["Trading Post Customer 1 [DNT]"] = {
398129,
},
["[DNT] Dummy"] = {
398407,
464205,
464522,
464574,
464576,
464577,
464910,
},
["Sent Event [DNT]"] = {
398551,
398664,
},
["Kill Credit for Zone Chosen (DNT)"] = {
398606,
398610,
399077,
400338,
403046,
},
["Enfriando"] = {
398845,
},
["Arcane Erupt Delay (DNT)"] = {
398979,
},
["[DNT] Gathered Propoganda Kill Credit"] = {
399023,
},
["[DNT] Alex Maldra Conversation Kill Credit"] = {
399030,
},
["[DNT] Bronze Dragon Magic Burst"] = {
399318,
},
["[DNT] Cancel Deep Sniff"] = {
399660,
},
["Cavar más profundo"] = {
411041,
},
["Teleport - return to quest start [DNT]"] = {
400152,
},
["[DNT] Elemental Full of Snakes"] = {
400231,
},
["[DNT] Release Snake Missile"] = {
400281,
},
["[DNT] Summon Relocated Watersnakes"] = {
400282,
},
["[DNT] Alexstrasza and Belaphon Conversation Credit"] = {
400299,
},
["[DNT] Elemental Release Snakes"] = {
400390,
},
["[DNT] Out of Bounds"] = {
1280120,
},
["Lava Visual"] = {
400476,
},
["Entrar en Rompiendo el suelo"] = {
400637,
},
["Salir de Rompiendo el suelo"] = {
400638,
},
["Acabar Rompiendo el suelo"] = {
400639,
},
["Entrar en la cámara"] = {
400675,
400689,
},
["Seguridad de modificación"] = {
400743,
},
["Acompañar al equipo dragontino"] = {
401369,
},
["Start Dig: Puzzle 23 [DNT]"] = {
401413,
410209,
},
["Montón de nieve"] = {
401541,
},
["Preparado para la batalla"] = {
427241,
},
["[DND] Teleport to Caldera Instantly"] = {
403116,
},
["(DNT) Kill Credit - Djaradin Forces Defeated"] = {
403126,
},
["(DNT) Kill Credit - Dragon Nests Zone Inspected"] = {
403128,
},
["[DNT] Remove Aura Stack"] = {
403276,
},
["Colección de pergaminos"] = {
403407,
},
["Iniciar ritual"] = {
403555,
},
["10.1 - Ch01 - B1 - Abandon Spell"] = {
404179,
},
["[DNT] Move Wrathion to Endpoint"] = {
404489,
},
["Anular rastro niffen"] = {
404511,
},
["Piedras primordiales"] = {
404861,
},
["[DNT] Move Sabellian to Endpoint"] = {
404633,
},
["Todo a babor"] = {
404653,
},
["[DND] Forbidden Racing: Reach 01 Complete Credit"] = {
404731,
},
["10.1 - Ch01 - D3 - Abandon Spell"] = {
404768,
},
["[DNT] Ping Wrathion - Antechamber - First Hallway Conversation"] = {
404811,
},
["[DNT] Ping Wrathion - Antechamber - Second Hallway Conversation"] = {
404817,
},
["[DNT] Ping Sabellian - Drained Djaradin Found Conversation"] = {
404822,
},
["[DNT] Ping Wrathion -  Upper Platform Entrance Staircase Conversation"] = {
404850,
},
["[DNT] Ping Wrathion - Lower Platform Staircase Conversation"] = {
404857,
},
["[DNT] Wind Resistance"] = {
404858,
},
["[DNT] Ping Wrathion - Talonstalker Kavia Conversation"] = {
404953,
},
["[DNT] Ping Kavia - Talonstalker Kavia Conversation"] = {
404963,
},
["Tiempo de reutilización del zapacelerador"] = {
404984,
},
["[DNT] Raid Finale Rewatch Complete"] = {
405119,
},
["[DNT] Ping Sabellian - Djaradin Killed"] = {
405164,
},
["[DNT] Ping Wrathion - Before Final Room Conversation"] = {
405177,
},
["Orb Visibility [DNT]"] = {
405258,
},
["Voraxian and Veritistrasz [DNT]"] = {
405259,
},
["Rebanador Arcano"] = {
405306,
},
["Impulso hacia delante"] = {
405723,
},
["Taming the Elderwing [DNT]"] = {
405858,
},
["Entrenar con Amythora"] = {
405972,
},
["Rune Lock Aura Ping [DNT]"] = {
406029,
},
["[DND] Forbidden Racing: Reach 02 Complete Credit"] = {
406166,
},
["[DND] Forbidden Racing: Reach 03 Complete Credit"] = {
406167,
},
["[DND] Forbidden Racing: Reach 04 Complete Credit"] = {
406168,
},
["[DND] Forbidden Racing: Reach 05 Complete Credit"] = {
406169,
},
["[DND] Forbidden Racing: Reach 06 Complete Credit"] = {
406170,
},
["[DND] Kill Credit: Above Easy"] = {
406171,
},
["Ráfaga onírica"] = {
433850,
1246652,
},
["[DNT] Ping Sabellian - First Djaradin Freed"] = {
406402,
},
["Canalización de primalista de fuego"] = {
412185,
412191,
412198,
},
["[DND] Grab Nearest Handhold"] = {
406866,
},
["Líneas temporales"] = {
415803,
},
["[DNT] Bolster"] = {
407134,
},
["Teleport to Safety [DNT]"] = {
407186,
},
["Estallido flamígero"] = {
407577,
},
["[DNT]Center Conduit Activate Visual"] = {
407824,
},
["Cámara de Eric"] = {
407901,
},
["Capaespora ondulante"] = {
408391,
},
["[DNT] Hellsteel Bunker Buster"] = {
408389,
},
["[DNT] Ping Wrathion - Mount Up"] = {
408663,
},
["[DNT] Ping Sabellian - Mount Up"] = {
408664,
},
["[DNT] Ping Wrathion's Mount - Start Flight Path"] = {
408910,
},
["Dummy Spell Event"] = {
409006,
},
["Q02 - Abandon/Complete"] = {
409187,
},
["Test Kill Credit Spell [DNT]"] = {
409318,
},
["Push Conversation [DNT]"] = {
409392,
},
["[DNT]Incense Slime Kill Credit and Aura Cancel"] = {
409529,
},
["Defensor de Pavethal"] = {
409735,
},
["Push Loot [DNT]"] = {
1256594,
1257862,
1257971,
1257972,
1257973,
1257974,
1257975,
1257976,
1257977,
1257978,
1257979,
1258413,
},
["[DNT] Cancel Control Aura"] = {
410151,
},
["Start Dig [DNT]"] = {
410211,
},
["Start Dig: Puzzle 24 [DNT]"] = {
410408,
410410,
},
["Start Dig: Puzzle 25 [DNT]"] = {
410421,
410423,
},
["Start Dig: Puzzle 26 [DNT]"] = {
410424,
410426,
},
["Start Dig: Puzzle 27 [DNT]"] = {
410427,
410429,
},
["Start Dig: Puzzle 28 [DNT]"] = {
410430,
410432,
},
["Start Dig: Puzzle 01 [DNT]"] = {
410433,
410435,
},
["Start Dig: Puzzle 02 [DNT]"] = {
410436,
410438,
},
["Start Dig: Puzzle 03 [DNT]"] = {
410439,
410444,
},
["Start Dig: Puzzle 04 [DNT]"] = {
410440,
410442,
},
["Start Dig: Puzzle 05 [DNT]"] = {
410445,
410447,
},
["Start Dig: Puzzle 06 [DNT]"] = {
410448,
410450,
},
["Start Dig: Puzzle 08 [DNT]"] = {
410451,
410453,
},
["Start Dig: Puzzle 09 [DNT]"] = {
410454,
410456,
},
["Start Dig: Puzzle 10 [DNT]"] = {
410457,
410459,
},
["Start Dig: Puzzle 11 [DNT]"] = {
410460,
410462,
},
["Start Dig: Puzzle 12 [DNT]"] = {
410463,
410465,
},
["Start Dig: Puzzle 13 [DNT]"] = {
410466,
410468,
},
["Start Dig: Puzzle 14 [DNT]"] = {
410469,
410471,
},
["Start Dig: Puzzle 15 [DNT]"] = {
410472,
410474,
},
["Start Dig: Puzzle 16 [DNT]"] = {
410475,
410477,
},
["Start Dig: Puzzle 17 [DNT]"] = {
410478,
410480,
},
["Start Dig: Puzzle 18 [DNT]"] = {
410481,
410483,
},
["Start Dig: Puzzle 19 [DNT]"] = {
410484,
410486,
},
["Start Dig: Puzzle 20 [DNT]"] = {
410487,
410489,
},
["Start Dig: Puzzle 21 [DNT]"] = {
410490,
410492,
},
["Start Dig: Puzzle 22 [DNT]"] = {
410493,
410495,
},
["Start Dig: Puzzle 07 [DNT]"] = {
410523,
410525,
410974,
410976,
},
["Trasladar Carga hacia delante a la barra de acción"] = {
410627,
},
["Trasladar Ascenso hacia el cielo a la barra de acción"] = {
410630,
},
["Trasladar Oleada giratoria a la barra de acción"] = {
410632,
},
["Trasladar Cerradura temporal bronce a la barra de acción"] = {
410633,
},
["Trasladar Freno aéreo a la barra de acción"] = {
410634,
},
["Puertas de la ciudadela"] = {
410801,
},
["Madam Shadow's Grimoire Cancel [DNT]"] = {
410957,
},
["[DNT] Eject Self"] = {
411037,
},
["Cancel Auras [DNT]"] = {
1234704,
1240477,
},
["Invocar matriz de conocimiento de los titanes"] = {
411293,
},
["Polvo de guijarro"] = {
411484,
},
["Eye of Kilrogg Cancel [DNT]"] = {
411567,
},
["Lanzar cristal vil"] = {
411571,
},
["Cupón de cueva de bandera comprado"] = {
411572,
},
["[DNT] Stink Cloud"] = {
411598,
411963,
},
["Olor horrible"] = {
411600,
},
["Anillo de resplandor flamígero"] = {
411827,
411831,
411833,
411846,
},
["[DNT]Self Damage"] = {
412006,
},
["Cosmetic Visual [DNT]"] = {
412010,
412648,
},
["Soulstone Cancel [DNT]"] = {
412098,
413956,
},
["Haz limpiador de impurezas"] = {
412301,
},
["Limpiador de impurezas"] = {
412315,
},
["Capitán de los cielos Kragg"] = {
412329,
},
["Tierra desintegradora"] = {
412370,
},
["[DNT] Cancel Convo"] = {
412384,
412392,
412439,
},
["Subjugate Cancel [DNT]"] = {
412458,
},
["Donar remanente radiante"] = {
415778,
431257,
431945,
},
["[DNT] Legion You Active Aura"] = {
412641,
},
["Clone Testing [DNT]"] = {
412741,
},
["Saco de residuos de Pirosombra"] = {
412880,
},
["Saco grande de residuos de Pirosombra"] = {
412881,
},
["Carne y hueso"] = {
412916,
},
["Perdido en las nubes"] = {
413167,
},
["¡Tirar!"] = {
413702,
},
["Transformación llameante"] = {
413840,
420056,
427135,
},
["[DNT] Oil Puddle Visual"] = {
413849,
},
["Party Imp Burning Rush [DNT]"] = {
413911,
},
["[DNT] To the Black Empire Timeway"] = {
413930,
},
["(DNT) Kill Credit: Leave the City (MA)"] = {
414052,
},
["(DNT) Darkmoon Faire Teleport - Periodic Trigger"] = {
414058,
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
["Confluencia de líneas temporales"] = {
414216,
},
["(DNT) Darkmoon Faire Teleport - Periodic Trigger - Org"] = {
414232,
},
["[DNT] Thorny Vine Visual"] = {
414596,
},
["En defensa del Árbol"] = {
415512,
},
["Event Push [DNT]"] = {
1265401,
},
["Criatura del Sueño"] = {
416811,
420351,
424811,
429610,
434250,
},
["[DNT] Test Force Equip"] = {
416997,
},
["Cubo de agua de limpieza"] = {
417331,
},
["[DNT] Cancel Scene"] = {
417398,
},
["NAK Test Spell 6 [DNT]"] = {
417804,
},
["Espíritu de cooperación"] = {
417805,
},
["Cambio onírico"] = {
417809,
},
["Una amistad predecible"] = {
417815,
},
["Amplificar vida"] = {
418012,
},
["Invocar árbol"] = {
418040,
418044,
418048,
424045,
},
["Resquicio temporal"] = {
418102,
},
["[DNT] Final conversation complete"] = {
418409,
},
["[DNT] Gnolls Defeated"] = {
418594,
},
["Donar A"] = {
418634,
418646,
418648,
},
["Donar B"] = {
418660,
418661,
418662,
},
["Donar C"] = {
418663,
418664,
418665,
},
["Donar D"] = {
418666,
418669,
418672,
},
["Donar E"] = {
418667,
418670,
418673,
},
["Donar F"] = {
418668,
418671,
418674,
418675,
},
["Ruptura de límites"] = {
418683,
430849,
},
["Donar G"] = {
418728,
418734,
418737,
},
["Donar H"] = {
418788,
418800,
418801,
},
["Artefacto perdido en el tiempo"] = {
419187,
},
["Choque planetario"] = {
419507,
},
["Burbuja valiente"] = {
420589,
},
["Brecha caótica"] = {
419292,
419370,
},
["[DNT] Remove 1 stack"] = {
419311,
},
["Sustitución de gafas"] = {
419376,
},
["[DNT] Done"] = {
444992,
457884,
},
["Colocando volumen"] = {
419967,
},
["Preparando comidas"] = {
420132,
},
["[DNT] Despawn"] = {
454196,
},
["Sello retorcido"] = {
420492,
},
["Encarnación: Lechúcico lunar"] = {
420540,
},
["[DNT] Druid Totem Energy Release - COSMETIC"] = {
420607,
},
["[DNT] 10.2.0 Mount Unlock - Q2 - Fertilizer Complete Credit"] = {
420704,
},
["Llamar a un esporiélago"] = {
420777,
420778,
},
["Llegada a las profundidades"] = {
420786,
},
["[DNT] 10.2.0 Mount Unlock - Q3 - Scene Watch Phasing 1. Cover/Delay Spell"] = {
421103,
},
["[DNT] Depart Tyrhold"] = {
421123,
},
["Donar I"] = {
421124,
421125,
421126,
},
["Donar J"] = {
421129,
421130,
421132,
},
["Donar K"] = {
421139,
421144,
421157,
},
["Donar L"] = {
421150,
421151,
421154,
},
["Donar M"] = {
421194,
421195,
421198,
},
["[DNT] Carpe Diem Complete Cancel Aura"] = {
421232,
},
["[DNT] Sylvan Slalom Abandon Cancel Aura"] = {
421237,
},
["Carga de la Guardia de Tyr"] = {
421314,
},
["[DNT] Edge Area Trigger Visual"] = {
421504,
},
["Transition Info Dummy"] = {
421528,
},
["Vial de agua de la Poza de la Luna"] = {
421612,
422282,
422298,
422314,
426003,
426004,
},
["[DNT]Yeet Area Trigger Visual"] = {
421657,
},
["Debatir el segundo plan"] = {
421678,
},
["Fuga temporal de Elisande"] = {
421680,
},
["[DNT] Speed Boost"] = {
421752,
425145,
},
["Lilian guardian trigger"] = {
421885,
},
["Árbol llameante"] = {
424089,
},
["[DNT] AdvFlyDown"] = {
421943,
},
["Capture Point Timer [DNT]"] = {
421980,
},
["Depositando ingrediente"] = {
422418,
422433,
422435,
},
["Rain Bubble Interact [DNT]"] = {
422194,
},
["Teletransportal"] = {
422197,
422198,
422199,
422200,
422201,
422202,
422203,
422204,
422205,
422206,
422207,
422208,
422209,
422210,
422211,
422212,
422258,
},
["[DNT] Repairing The Bellows Cover"] = {
422281,
},
["Sujetando una naranjarraíz"] = {
422391,
},
["Sosteniendo verduras salvajes"] = {
422425,
},
["Anciano ígneo"] = {
424313,
},
["Pluma potenciada"] = {
422509,
422510,
425095,
},
["[DNT] Cancel Vehicle"] = {
422607,
},
["Donar N"] = {
423229,
423232,
423233,
},
["Donar P"] = {
423307,
423308,
423309,
424004,
},
["Donar O"] = {
423310,
423311,
423312,
430030,
430032,
},
["[DNT] Heal Flower Visual"] = {
423565,
},
["Descerrajar disparo"] = {
423703,
424254,
},
["Charco de cera"] = {
423931,
},
["Vínculo de las Sombras tenso"] = {
424812,
424830,
424832,
},
["Donar Q"] = {
423998,
424001,
},
["[DNT]Area Trigger Visuals - Green Column of Light"] = {
424059,
},
["Llamar a un garfasueño"] = {
424705,
424707,
},
["[DNT] 10.2.0 Mount Unlock - Druidic Totem - Remove Corrupting Flames"] = {
424722,
},
["Llamar a un sacudidor"] = {
424789,
424790,
},
["Sueños salvajes"] = {
424848,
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
["Tenacidad de Kalimdor"] = {
424853,
},
["Recuperación del Sueño"] = {
424854,
425127,
},
["Sueños del submundo"] = {
424855,
},
["[DNT] Dream Surge Diminishing Returns Reset"] = {
425342,
},
["Pluma caída"] = {
425657,
},
["Coloca Segundo aliento en la barra de acción"] = {
425783,
},
["Collision Warning Trigger"] = {
425786,
},
["Contribuir con remanente radiante"] = {
442523,
},
["Prueba de Hechizo de cobertura de objetivo"] = {
426170,
},
["Mareas de Kul Tiras"] = {
426274,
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
["Rastros de la Fuente de la Noche"] = {
426281,
},
["Maestría con especias pandaren"] = {
426282,
},
["[DNT] Send Local Event"] = {
426499,
430757,
},
["10.2 Raid - Dream - Critter - Firelands Moth - JZM"] = {
426807,
},
["Frenesí de enjambre"] = {
427035,
},
["[DNT] Fungarian Mind Rot"] = {
427094,
},
["[DNT] Platform Portal Visual"] = {
427246,
},
["[DNT] Lightning Aura"] = {
427264,
},
["Punto de apoyo natural"] = {
427324,
},
["Sombra fusionada"] = {
427411,
427442,
},
["Moruud"] = {
427798,
},
["[DNT] Test Conversation"] = {
428154,
},
["10.2.5 AA Technoscrying - Scenario - Step 6578 - Conversation - Hidden Runes Instructions"] = {
428536,
},
["10.2.5 AA Technoscrying - Scenario - Step 6195 - Conversation - Relic Analysis Instructions"] = {
428537,
},
["Antárboles de la luna"] = {
428544,
},
["Poder de la naturaleza"] = {
428859,
428866,
449001,
},
["Abandonando la Superfloración"] = {
428931,
},
["[DNT] Special Attack Enable Aura"] = {
429094,
},
["Floración abundante"] = {
429215,
},
["Durabilidad de la naturaleza"] = {
429227,
},
["[DNT] Replay Conversation"] = {
429236,
463898,
},
["Expansividad"] = {
429399,
},
["Bendición de dríade"] = {
429415,
},
["Excavación grande - Excavación - Busto parlante"] = {
429439,
429441,
429448,
429452,
429453,
429458,
},
["Excavación grande - Tecnoadivinación - Busto parlante"] = {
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
["Excavación grande - Investigación - Busto parlante"] = {
429443,
429445,
429446,
429450,
429451,
},
["Excavación grande - Preparación para el jefe - Busto parlante"] = {
429465,
},
["Conversación / Crédito de muerte"] = {
429817,
},
["Alaridos abrasadores"] = {
430444,
},
["[DNT] Rubble Spawn Trigger"] = {
430145,
},
["[DNT] Bone Pile Spawn Trigger"] = {
430233,
},
["[DNT] Knockback on Spawn"] = {
430997,
},
["[DNT] Credit"] = {
1286312,
},
["Instrucciones del recorrido del agua"] = {
431824,
},
["Bendición de prendelámparas"] = {
431963,
},
["Disfraz de pato"] = {
437723,
437729,
437731,
437735,
437736,
437738,
1292630,
},
["Training Spell - Kill Credit"] = {
432808,
},
["Prueba de categoría de alquimia"] = {
432817,
},
["Cristalización"] = {
433666,
433667,
433668,
433670,
433673,
},
["Oleada onírica"] = {
433831,
},
["Crystal Cover Just for Spell FX [DNT]"] = {
433876,
},
["Poder del Sueño"] = {
434220,
},
["[DNT] Ping Guardian"] = {
441389,
445939,
448320,
448945,
1238268,
1261479,
1268968,
},
["Carga de relámpago"] = {
434466,
},
["[DNT] Teleport Out Of Scenario"] = {
434515,
},
["Favor de los tormengrajos"] = {
465354,
},
["[DNT] Kill Credit Clay"] = {
435098,
435529,
436300,
},
["[DNT] Kill Credit Combine Honey + Clay"] = {
435345,
},
["Suero de placer desenfrenado"] = {
435487,
},
["Cinturón de viales"] = {
435496,
},
["[DNT] Kill Credit Throw Honey"] = {
435561,
},
["[DNT] Create Conversation"] = {
1296482,
},
["Salpicadura de gigante montés"] = {
436273,
},
["Esparcir luciérnagas"] = {
436591,
},
["Zi-Zi investiga el puesto de energía"] = {
436716,
},
["<DNT> Spawn Portal"] = {
436755,
},
["[DNT] Brew Pick Ups"] = {
436846,
},
["Formación"] = {
436997,
},
["Blasfemita latente"] = {
437034,
},
["Final de teletransporte"] = {
437038,
},
["Adorno"] = {
437127,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Quest Accept Conversation"] = {
437536,
},
["Marca a una criatura con una ID de segmento de \"Está cerca de ti\""] = {
437548,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Inside Station Conversation 1"] = {
437588,
},
["Zi-Zi investiga la sala de tuberías"] = {
437667,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Inside Pipe Room Conversation"] = {
437672,
},
["El guardián cancela"] = {
437706,
},
["[DNT] Fire Explosion"] = {
438448,
},
["Oleada sangrienta"] = {
438824,
},
["NPC Teleport [DNT]"] = {
438664,
},
["[DNT] Endless Possbility Fixup Flag Account Quest"] = {
439032,
},
["Clase - Caballero de la Muerte - Invocar - Bestia de sangre"] = {
439193,
},
["Abandon ZZ Vehicle and Return [DNT]"] = {
439402,
},
["Llamar a jinete de la tormenta"] = {
439433,
},
["Residuo devorador"] = {
439569,
},
["Hablar con Vanathia"] = {
439805,
},
["11.0 Z2 - Nivel máximo - Cap. 3 - M2 - Acceso a tubería 1 Taxi"] = {
440512,
},
["11.0 Z2 - Nivel máximo - Cap. 3 - M2 - Acceso a tubería - Versión FPath"] = {
440535,
},
["[DNT] Drop Loot In Place"] = {
440587,
},
["Pink Elekk Aura Cancel"] = {
440686,
},
["Feromonas reconstituyentes"] = {
441015,
},
["Feromonas rancias"] = {
441019,
441021,
},
["[DNT]Send Event - Ping Kalecgos and Cindrethresh to Walk"] = {
441102,
},
["<DNT> Start Private Conversation"] = {
441509,
},
["Zarparrío recordado"] = {
449777,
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
["11.0 Z2 - Nivel máximo - Cap. 3 M11 - Interactuar con gólem en desuso"] = {
441768,
},
["11.0 Z2 - Nivel máximo - Cap. 3 M11 - O1 - Oleada final preparada"] = {
441797,
},
["11.0 Z2 - Nivel máximo - Cap. 3 M11 - O2 - Oleada final preparada"] = {
441828,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G1 Ping to ZZ Interact"] = {
441831,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G2 Ping to ZZ Interact"] = {
441832,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G4 Ping to ZZ Interact"] = {
441834,
},
["11.0 Z2 - Nivel máximo - Cap. 3 M11 - O3 - Oleada final preparada"] = {
441836,
},
["11.0 Z2 - Nivel máximo - Cap. 3 M11 - O4 - Oleada final preparada"] = {
441837,
},
["<DNT> Placeholder Text"] = {
442137,
},
["<DNT> Placeholder text"] = {
442160,
},
["Salida cercana aleatoria"] = {
442361,
},
["Jaula de tejido nefasto"] = {
442457,
},
["11.0 Z2 - Nivel máximo - Clímax - PERSONAL - Gólem de guerra despierto"] = {
442937,
},
["Marcar misión de prueba"] = {
443474,
},
["[DNT] Kill Credit Sheep"] = {
443822,
},
["Teleport to Hillside [DNT]"] = {
444006,
},
["Stay a While [DNT]"] = {
1235106,
1240473,
1252763,
},
["<DNT> Start Conversation"] = {
1226931,
},
["[DND]Kill Credit"] = {
445022,
},
["[DNT] Blood Shader"] = {
445499,
},
["[DNT] Despawn Summons"] = {
1263413,
},
["[DNT] Clear Auras"] = {
1251808,
1284517,
},
["<DNT> Area Trigger"] = {
463669,
},
["[DNT] Shine On"] = {
445859,
},
["Salir de la pelota de las Sombras"] = {
446626,
},
["[DNT] Cracker Open Visual"] = {
446795,
},
["<DNT> Test"] = {
447052,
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
["[DNT] Activate Scanner"] = {
447518,
},
["[DNT] Deactivate Scanner"] = {
447536,
},
["Chascapinzas regordete"] = {
447969,
},
["Portal a Minahonda"] = {
474404,
},
["Monstruo escalofriante"] = {
448382,
},
["Teleport to Starting Loc [DNT]"] = {
448423,
1248296,
},
["11.0 Z2 - Max Level - Q8 - PING - Zee-Zee Stationary - Quest Accept Conversation"] = {
448486,
},
["GUR Port (DNT)"] = {
448802,
448806,
},
["[DNT] Ping Haranir"] = {
448951,
},
["Recogida de pertenencias terráneas"] = {
449150,
},
["Dagran - Hacia Vetasombría - Aceptar misión"] = {
449241,
},
["[DNT] Spy Trail"] = {
449408,
},
["Arrollado para saltar como un resorte"] = {
449538,
},
["[DNT] 11.0 Z1 - Guarding Against Quest Cheaters (RPS)"] = {
449688,
},
["Erupción ácida"] = {
462555,
},
["Grajero"] = {
473232,
},
["Roca flamígera"] = {
450741,
450742,
450744,
},
["[DNT] Grant Kill Credit"] = {
457355,
},
["Pandemonio presente"] = {
452188,
},
["Behemoth oscuro"] = {
451417,
},
["Conductos abisales"] = {
451802,
},
["Llave de las profundidades poco común de la Asamblea de las Profundidades comprada"] = {
451846,
},
["Zi-Zi reinicia el Puesto de Energía"] = {
452088,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Inside Station Conversation 2"] = {
452089,
},
["[DNT] Activate Console"] = {
452426,
},
["[DNT] Deactivate Console"] = {
452427,
},
["[DNT]Dead Red Dragon"] = {
452549,
},
["Water Pulse Trap (DNT)"] = {
452672,
},
["[DNT]Dead Red Dragon Center"] = {
452751,
},
["Call Down Beam Visual"] = {
453033,
},
["Awful [DNT]"] = {
453378,
},
["Poor [DNT]"] = {
453380,
},
["Ok [DNT]"] = {
453382,
},
["Good [DNT]"] = {
453383,
},
["Marca del erradicador"] = {
454673,
454677,
},
["Acordes radiantes"] = {
454043,
},
["[DNT] Lava Pit Visual"] = {
454284,
},
["Enjambre skardyn - Impacto en el suelo de Carga de salto"] = {
454678,
},
["Can See Lynx Treasure [DNT]"] = {
454713,
},
["Cat on a Walk [DNT]"] = {
454717,
},
["[DNT] Kill Credit Scanner 3"] = {
454800,
},
["Montar en hilo"] = {
455092,
},
["[DNT] Collect Page"] = {
455151,
},
["[DNT] Kill Credit Golf Ball"] = {
455208,
},
["[DNT] Bunny Ping"] = {
455235,
},
["[DNT] Deepsflayer Patrol Ping Spell"] = {
455592,
},
["[DNT] Clear Quest - Go Take Candle!"] = {
455880,
},
["[DNT] Collect Fragment"] = {
457197,
},
["[DNT] Unseeming Enemy Active Aura"] = {
457261,
},
["[DNT] Nizrek Trail"] = {
457523,
},
["Escupir globos de agua"] = {
457565,
},
["11.0 Z1 - Max Level - Spell - TEST (RPS)"] = {
458495,
},
["Egg Swell (DNT)"] = {
458906,
},
["Dejar caja"] = {
459063,
},
["[DNT] Dome Visuals"] = {
459226,
},
["[DNT] Ritual Summoning VFX"] = {
459298,
},
["[DNT] Lich Spawn Visuals"] = {
459301,
},
["Dejar de escalar"] = {
459357,
},
["Cosmetic - Slime Trash"] = {
459645,
},
["(DNT) Credit for Map Choice"] = {
459967,
},
["Crafting Order - Kill Credit"] = {
460118,
},
["[DNT] Activate Dummy Scanner"] = {
460318,
},
["[DNT] Deactivate Dummy Scanner"] = {
460319,
},
["Teleport to Station [DNT]"] = {
460650,
},
["Brillar"] = {
460972,
},
["Teleport to Undermine [DNT]"] = {
461277,
},
["Create Pamphlet [DNT]"] = {
461445,
},
["Leyendo panfleto"] = {
461448,
},
["[DNT] Quest Complete"] = {
1239296,
1239298,
1239299,
1239301,
1248018,
},
["Chispa de los legados"] = {
462005,
},
["Flecha de esquirla helada"] = {
462006,
},
["[DNT][DNT] Remove Mail Aura"] = {
462013,
},
["Flecha con púas"] = {
462017,
},
["[DNT] Thoughtful Pursuits - Give Crystal Ocular Lenses"] = {
462420,
},
["[DNT] Thoughtful Pursuits - Give Thought Calculating Apparatus"] = {
462446,
},
["[DNT] Thoughtful Pursuits - Give Downy Helmet Liner"] = {
462448,
},
["Mechita"] = {
462733,
},
["Inside Bay - Teleport to Pipe 1 [DNT]"] = {
463239,
},
["[DNT] Collect Projection"] = {
463292,
},
["[DNT] Grant Talent"] = {
463326,
},
["Reviverrocas"] = {
463623,
463947,
1216896,
},
["Umbral de visión"] = {
463508,
},
["Tiempo fragmentado"] = {
464041,
},
["Hechizo para completar Cosas de calidad"] = {
464045,
},
["[DNT][DNT] Rep with Meerah"] = {
464069,
},
["[DNT][DNT] Reset Rep with Meerah"] = {
464077,
},
["[DNT] Floating Projections Jumpad Visuals"] = {
464167,
},
["[DNT] Stay Awhile"] = {
1286646,
},
["Clasificación electromagnética"] = {
464589,
465453,
},
["[DNT] Burning Oil"] = {
464977,
},
["Diezmo de sangre"] = {
1306727,
},
["Configurar datos"] = {
465259,
465260,
469068,
472943,
474254,
1219674,
1220451,
1220452,
1220453,
1225241,
1226447,
},
["Aspiradora de ánima"] = {
465336,
1221227,
1249897,
1249905,
},
["[DNT]Ping Alveria to Fight"] = {
466645,
},
["[DNT] Teleport to Safe Loc"] = {
465544,
465691,
465797,
},
["Contribuir a la Cuenca Estremecedora"] = {
465565,
},
["Contribuir a El Sumidero"] = {
465572,
},
["Contribuir a la Guarida Anegada"] = {
465574,
},
["[DNT][DNT] Rep with Flynn"] = {
465673,
},
["Invocar hiena desdichada"] = {
465711,
},
["Invocar cadáver de pájaro"] = {
465712,
},
["Dummy plant attack"] = {
465852,
},
["name :D"] = {
466082,
},
["[DNT] Lightning Floor Visuals"] = {
466120,
1225007,
},
["Tomar el control"] = {
466433,
},
["[ph] Detonate Bomb"] = {
466497,
},
["[DNT]Cancel Faerin Summon After Fight"] = {
466705,
},
["Dios antiguo"] = {
466712,
467277,
467284,
472348,
1237902,
},
["[DNT] Push Loot: Decoded Notes"] = {
467039,
},
["Mochila cohete experimental"] = {
467295,
},
["Marcador de objetivos N.U.C.E.L.A.R."] = {
467516,
471518,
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
["Balloon Burst (DNT)"] = {
468718,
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
["[DNT] Push Loot: Lost & Found Chest"] = {
468742,
},
["[DNT] Abandoned Quest: Lost & Found"] = {
468937,
},
["[DNT] Remove Item: Well-Worn Journal"] = {
468992,
},
["[DNT] Remove Item: Jade Amulet"] = {
469007,
},
["[DNT] Remove Item: Potion Bottle"] = {
469013,
},
["[DNT] Remove Item: Mechanical Mouse"] = {
469018,
},
["[DNT] Remove Item: Ivory Locket"] = {
469019,
},
["[DNT] Tracking Quest: Learn Where Cooktholomew Bunked from Kelsey"] = {
469419,
},
["[DNT] Tracking Quest: Learn Where Cooktholomew Bunked from Mrs.G"] = {
469423,
},
["Demasiada expectación..."] = {
469662,
},
["[DNT] Blood Stain Visual"] = {
469826,
},
["Give Lime [DNT]"] = {
469973,
},
["Zambullida de pulgas"] = {
470238,
},
["Gallywix"] = {
1223277,
1223363,
1223393,
1223406,
1223408,
1225712,
1225720,
1225721,
1225722,
1229312,
},
["Mecanonúcleo goblin"] = {
470674,
},
["<DNT> Knockback"] = {
470751,
},
["Misiones completadas"] = {
471360,
},
["Desaparición de zángano"] = {
471410,
},
["[DNT] Ambush Jump"] = {
471540,
},
["Buceo de fase"] = {
1232207,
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
["Tromba celestial"] = {
472881,
1214831,
},
["[DNT] Biker Weapons Destroyed Kill Credit"] = {
471639,
},
["Modificación de escala 95-105%"] = {
471891,
},
["[DNT] Ping Bargus"] = {
472690,
},
["[DNT][DNT] Desolace Credit Check"] = {
472205,
},
["Moneda"] = {
1251296,
1251591,
1254073,
},
["[DNT] Geological Report"] = {
473301,
},
["[DNT] Technician Report"] = {
473305,
},
["[DNT] Botanical Report"] = {
473306,
},
["Dispersor de feromonas"] = {
473352,
474033,
},
["Portal a los Páramos de Poniente"] = {
473366,
},
["Campo de minas"] = {
473415,
},
["Activando la consola - Lanzamiento de IA"] = {
473749,
},
["Usar fuerza - Lanzamiento de IA"] = {
473783,
},
["Colocando matriz de defensa del Vacío"] = {
473917,
},
["[DNT]Void Wall"] = {
474358,
},
["[DNT] Knockup Hole Cosmetics"] = {
474409,
},
["[DNT] zzVO - Test"] = {
474445,
},
["Compañero solitario"] = {
474747,
474751,
},
["[DNT] Ping Nearby"] = {
1214074,
1223228,
1237126,
},
["[DNT] Conveyor Area Trigger Visual"] = {
1213468,
1213472,
1213475,
},
["Presencia espiritual"] = {
1213779,
1213780,
1250990,
1265128,
},
["A tomar viento"] = {
1214015,
},
["Learn Warband Scene Test"] = {
1214228,
},
["Arthas Transform [DNT]"] = {
1214456,
},
["Amplificador de mecanonúcleo"] = {
1216035,
1216036,
},
["Push Test (DNT)"] = {
1215069,
},
["RTC - Cancel All Player Actions (DNT)"] = {
1215070,
},
["Lanamusgo saciado"] = {
1215759,
},
["Megamagnetización"] = {
1216504,
},
["[DNT] Party Zone Visual - White"] = {
1216715,
},
["Atravesar la falla"] = {
1216723,
},
["[DNT] Oil Canister Soak Visual"] = {
1216736,
},
["[DNT] Party Zone Visual - Rainbow"] = {
1216766,
},
["Púlsar del Vacío"] = {
1216821,
},
["Recuerdos de Eitrigg"] = {
1217534,
},
["Zona de expulsión"] = {
1224082,
},
["[DNT] Ballista Missiles"] = {
1218602,
},
["El anunciante del Oasis"] = {
1219196,
},
["Q4 Complete [DNT]"] = {
1219259,
},
["Pompous Mage Add Name Override Refresh [DNT]"] = {
1219335,
},
["VFX"] = {
1219495,
},
["Bocinazo"] = {
1219600,
1219601,
1219602,
1219603,
1219604,
},
["Enter Phase Diving"] = {
1219692,
},
["Exit Phase Diving"] = {
1219701,
1233909,
},
["11.2.7 - Horde Housing District - Test Endeavor - Reset Gather Quest - (JKM)"] = {
1220374,
},
["Protocolo: purga"] = {
1224420,
},
["[DNT] Eject Landro"] = {
1221737,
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
["Ping Fans (DNT)"] = {
1221346,
},
["Ping Fans Start (DNT)"] = {
1221349,
},
["Onboarding Training Spell Grants Kill Credit (DAS)"] = {
1221682,
},
["Onboarding Training Spell Starts Convo (DAS)"] = {
1221723,
},
["Onboarding Training Spell Starts Convo and Kill Credit (DAS)"] = {
1222790,
},
["RTC Complete [DNT]"] = {
1223142,
1224207,
1235137,
},
["Teleport to Eagle Temple [DNT]"] = {
1223836,
},
["Inside Cave [DNT]"] = {
1223864,
},
["[DNT] Lightning Torrent Precast Area Trigger Visual"] = {
1224439,
},
["Medidor de respiración"] = {
1224700,
1271613,
1271614,
1271615,
1289396,
},
["Elegir zona"] = {
1225400,
},
["Distorsión de fase"] = {
1232328,
1247601,
},
["Cancel Scene 01 (DNT)"] = {
1225422,
},
["Cancel Guardian (DNT)"] = {
1225432,
1225609,
1294104,
},
["Abandon Q08 (DNT)"] = {
1225433,
},
["Camino de la visión"] = {
1280882,
},
["Pescador del abismo"] = {
1225598,
},
["[DNT] Kid Reading Map"] = {
1225959,
},
["Baba devoradora"] = {
1225974,
1303526,
},
["Visión titánica"] = {
1226323,
1226328,
1226338,
},
["Colapso de portal"] = {
1226741,
},
["[DNT] Q02ab Turn In Event"] = {
1227027,
},
["Marcar Leona - Ramon'ta derrotado"] = {
1227575,
},
["Modificación de escala 200-300%"] = {
1227630,
},
["Cancel combat target (DNT)"] = {
1227646,
},
["Golpe de revés contra acechador objetivo"] = {
1227698,
},
["Prey Hunt Meter - Periodic Aura [DNT]"] = {
1227769,
1230202,
1231637,
},
["Invasiones del más allá"] = {
1227786,
},
["Sin desafíos"] = {
1227787,
},
["Residuo de ritual"] = {
1227951,
1227952,
1227953,
},
["Desvinculado"] = {
1227956,
},
["Prey Hunt Meter - Proc Trigger [DNT]"] = {
1228514,
1230259,
1231643,
},
["Conversation"] = {
1229004,
},
["Iris de enfoque prismático"] = {
1252411,
},
["Event send if Condition Met and Cancel Timepiece Aura [DNT]"] = {
1230591,
},
["Bomba de anulación - Anular"] = {
1230622,
},
["Modificación de escala 105-130%"] = {
1231038,
},
["Energía desvinculada"] = {
1231043,
},
["Enemy Aura Test"] = {
1231089,
},
["Tocado por la vileza"] = {
1293510,
1293546,
},
["Ping the Void Elf for Credit and Clone Scene"] = {
1232319,
},
["Kal'shin"] = {
1232635,
},
["Marcar a Arator para apoyar a elfo del Vacío"] = {
1232531,
},
["Recuperar tecnología robada"] = {
1232984,
},
["Depósito de Información Segura Contenida y Organizada"] = {
1233261,
},
["Test Spell (BJS)"] = {
1233420,
},
["Procesado de madera"] = {
1233580,
},
["Intercambiar bayas"] = {
1233612,
},
["Wind Visual"] = {
1233875,
},
["Persuadir refugio para mascota"] = {
1234072,
},
["[DNT] Cosmetic Plant"] = {
1234218,
},
["11.2 Delves - Kobolds01 - V04 - Void Bubble: Spell Visual (Hufton)"] = {
1234296,
},
["Cancel Scene 02 (DNT)"] = {
1234829,
},
["Cancel Scene 03 (DNT)"] = {
1234838,
},
["[DNT] End Run"] = {
1315703,
},
["Medidas ingeniosas"] = {
1235067,
},
["Complete Q08 (DNT)"] = {
1235051,
},
["Naval"] = {
1235081,
},
["Cancel All Scenario Auras [DNT]"] = {
1235285,
},
["[DNT] Ccsmetic Fire"] = {
1235695,
},
["Pilón etérico"] = {
1235778,
1235835,
},
["Desplegar defensas"] = {
1236096,
1236113,
1236114,
1236117,
},
["Tracking Quest (DNT)"] = {
1236533,
},
["Sobrefloración"] = {
1237200,
},
["[DNT] Phased Souls"] = {
1237927,
},
["Captured Cultist (DNT)"] = {
1239163,
},
["Aprender juguete: Eco de Xal'atath, Daga del Imperio Negro"] = {
1239110,
},
["Erupción cromática"] = {
1239387,
},
["[DNT] In Plot"] = {
1239847,
},
["Ping Paladin (DNT)"] = {
1240039,
},
["[DNT] Is in OC Delve"] = {
1240093,
},
["Placa de éter"] = {
1241382,
},
["Teletransporte de puerta parpadeante"] = {
1241112,
},
["[DNT] Modify Gravity"] = {
1241422,
},
["11.2 - Renown - Renown UI Unlock"] = {
1241660,
},
["12.0 Delves - DevouringHost01 - V01 - Ballista: Interact (Hufton)"] = {
1242183,
},
["12.0 Delves - DevouringHost01 - V01 - Ballista: Part 3 Interact (Hufton)"] = {
1242369,
},
["12.0 Delves - DevouringHost01 - V01 - Barricade: Part 3 Interact (Hufton)"] = {
1242370,
},
["Ping Abandon (DNT)"] = {
1242417,
},
["Marcar a Arator para volver de las misiones"] = {
1242544,
},
["[DNT] Reuse Me"] = {
1242624,
},
["Bendición: Vendedor de manada de la victoria"] = {
1273359,
},
["Bendición: Vendedor de manada de la caza"] = {
1273360,
},
["Bendición: Vendedor de manada del fuego"] = {
1273361,
},
["Bendición: Vendedor de manada de la guerra"] = {
1273362,
},
["Teletransporte de fase"] = {
1243437,
1243438,
1243439,
1243441,
1243442,
1243444,
1243445,
1250106,
},
["Barricada"] = {
1243715,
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
["Kristy Test"] = {
1244185,
},
["Pipe Test Repro"] = {
1244375,
},
["Ira de la naturaleza"] = {
1245149,
},
["[DNT] Luke Test AT Create"] = {
1244968,
},
["[DNT] Ping Blooming Corpse"] = {
1245133,
},
["Dispositivo Arcano improvisado"] = {
1245134,
1283899,
1284488,
},
["Pipe Test Repro Copy 1"] = {
1245401,
},
["Pipe Test Repro Copy 2"] = {
1245403,
},
["[DNT] K'aresh Fox Noise"] = {
1245435,
},
["[DNT] Culling Malganis Convo Trigger - Conversation"] = {
1245533,
},
["[DNT] Culling Malganis Convo Trigger"] = {
1245534,
},
["Extracto avieso"] = {
1252451,
},
["Acción de pulsación establecida en visitante mecagnomo"] = {
1246311,
},
["Dream Burst - Periodic [DNT]"] = {
1246650,
},
["Té de flor fantasma"] = {
1246776,
},
["Flecha angustiosa"] = {
1247197,
},
["Protegido por la naturaleza"] = {
1247255,
},
["Tambor de lazos renovados"] = {
1247625,
1247626,
1247627,
1247628,
},
["11.2 Delves - Ethereals01 - V03 - Energy Pipe: Uninteractable Script (Hufton)"] = {
1247906,
},
["[DNT] Cancel Trail 01"] = {
1248110,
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
["Moneda de la suerte"] = {
1248971,
},
["[DNT] Waves On"] = {
1301745,
},
["[DNT] Cosmetic AreaTrigger"] = {
1249598,
},
["Valeera Test Add Rep"] = {
1249855,
},
["Teleport to Docks Start[DNT]"] = {
1249976,
1290057,
},
["Hasta los topes de anguilas eléctricas"] = {
1250406,
},
["[DNT] Release Eel Missile"] = {
1250496,
},
["[DNT] Summon Cosmetic Eel"] = {
1250497,
},
["Ping Repeat Path (DNT)"] = {
1250649,
},
["Cancel {DNT}"] = {
1251117,
},
["Muestras de defensa"] = {
1251344,
},
["Visión de Russula"] = {
1251679,
},
["Matriz protectora de piedra del Vacío"] = {
1252022,
},
["Retirar tomo"] = {
1252088,
},
["Ping RP (DNT)"] = {
1252113,
1269293,
1269295,
1269299,
1271670,
},
["Aspiradora biológica"] = {
1252799,
},
["Rosa risueña de Sheri"] = {
1253300,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Circle Visual"] = {
1254047,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Hide - Circle Visual"] = {
1254049,
},
["Colapso de singularidad"] = {
1254159,
},
["Recogida de baya"] = {
1254962,
},
["Proyección de llamas"] = {
1255547,
},
["Vacioporte"] = {
1255858,
},
["[DNT] Player Count Threshold 01 - Cancel"] = {
1256072,
},
["[DNT] Player Count Threshold 02 - Cancel"] = {
1256073,
},
["[DNT] Player Count Threshold 03 - Cancel"] = {
1256074,
},
["[DNT] Player Count Threshold 04 - Cancel"] = {
1256075,
},
["[DNT] Player Count Threshold 05 - Cancel"] = {
1256076,
},
["[DNT] Harbinger Conversation"] = {
1256250,
},
["[DNT] Harbinger Cover"] = {
1256251,
},
["[DNT]  About the Radiant Song Conversation"] = {
1256264,
},
["Marea de la nada"] = {
1256629,
},
["[DNT] Arrival in Dornegal/Coreway Conversation"] = {
1256332,
},
["[DNT]  Post echoes of compassion/Pre-Rookery Conversation"] = {
1256343,
},
["[DNT] Post Rookery Nerubian attack conversation"] = {
1256347,
},
["[DNT] To Taelloch"] = {
1256361,
},
["[DNT] Next Move/Find the Foreman"] = {
1256362,
},
["[DNT] Highspeakers Secret/Into the Machine"] = {
1256363,
},
["[DNT] Ringing Deeps Ending"] = {
1256516,
},
["[DNT] To Mereldar"] = {
1256529,
},
["[DNT] Pre Rise of the Reckoning"] = {
1256532,
},
["[DNT] to the Weaver's lair conversation"] = {
1256536,
},
["[DNT] back to Dornegal conversation"] = {
1256541,
},
["[DNT] Ansurek 2.5d"] = {
1256659,
},
["[DNT] Ansurek Story mode conversation"] = {
1256675,
},
["[DNT] Pre Boardroom Cinematic"] = {
1256719,
},
["[DNT] Post Boardroom Cinematic"] = {
1256720,
},
["[DNT] To K'aresh Conversation"] = {
1256724,
},
["[DNT] To Reshii Ribbons Conversation"] = {
1256728,
},
["DNT - Kill Credit"] = {
1256731,
},
["[DNT] More Reshii Ribbons Conversation"] = {
1256733,
},
["[DNT] Manipulated Wastelander Conversation"] = {
1256745,
},
["[DNT] Like a Knife Through Aether Conversation"] = {
1256756,
},
["Template - Trinket - Use"] = {
1256791,
},
["Don de Aln'sharan"] = {
1256801,
},
["Recogida de grisgrís"] = {
1257162,
},
["[DNT] Summon Drust Native Female"] = {
1257205,
},
["[DNT] Summon Drust Realm Monster"] = {
1257174,
1257201,
},
["[DNT] Pre Dawntower Conversation"] = {
1257594,
},
["[DNT] Post Rise of the Reckoning"] = {
1257645,
},
["[DNT] Post Into a Skittering City conversation"] = {
1257659,
},
["Housing Teleport (DNT)"] = {
1263365,
},
["Recompensa de grisgrís"] = {
1258346,
},
["Bandera de seguimiento"] = {
1260255,
},
["[DNT] Teleport to Seeker Waiting Room"] = {
1260595,
},
["[DNT] Teleport to Tower Entrance"] = {
1260600,
},
["[DNT] Teleport to Hider Start"] = {
1260621,
},
["Adorno de administrador"] = {
1260809,
1260815,
},
["Paseando en barco"] = {
1261691,
},
["Marcar Leona - Picador derrotado"] = {
1261722,
},
["[DNT] Death of Hakkar Convo Trigger - Conversation"] = {
1261819,
},
["[DNT] Death of Hakkar Convo Trigger"] = {
1261820,
},
["[DNT] End Convo Trigger - Conversation"] = {
1261855,
},
["[DNT] Q05 End Convo Trigger"] = {
1261856,
},
["Kaiju Egg Visual"] = {
1261924,
},
["[DNT] WQ 12 - Completion"] = {
1261977,
},
["[DNT] Ping End Leona"] = {
1262027,
},
["Añadir pétalos de sangre a la mezcla"] = {
1262104,
},
["Decorating Mode (DNT)"] = {
1263381,
},
["Semilla con resplandor suave"] = {
1263648,
},
["Misterioso"] = {
1263918,
},
["Cosmetic - Unicorn Bunny"] = {
1264081,
},
["Ayuda de Nalorakk"] = {
1264172,
1266573,
1266574,
},
["Modificación de escala 50-150%"] = {
1264218,
},
["Vehicle Touchdown [DNT]"] = {
1264313,
},
["Otorgar reputación"] = {
1264371,
},
["[DNT] Chest Looted Event"] = {
1264814,
},
["Destrucción de agujero"] = {
1265978,
},
["12.0 Devourer - LLS - Q06 - Leona Returns Conversation + Scene"] = {
1266259,
},
["Skybridge Air Defense (DNT)"] = {
1266276,
1266277,
},
["Teletransporte desde la Torre de Entrenamiento de Sigilo y Captura"] = {
1266422,
},
["Teletransporte a la Torre de Entrenamiento de Sigilo y Captura"] = {
1266429,
},
["Terminar"] = {
1285472,
},
["[DNT] Summon Sparring Partner"] = {
1266588,
},
["[DNT] Clear Hole 1"] = {
1266567,
},
["[DNT] Ping Past Amani"] = {
1266569,
},
["[DNT] Clear Hole 2"] = {
1266575,
},
["[DNT] Clear Hole 3"] = {
1266576,
},
["Ayuda de Akil'zon"] = {
1266613,
},
["Ayuda de Jan'alai"] = {
1266615,
},
["[DNT] Ping Child"] = {
1266639,
},
["Huevo de La Fuente del Sol"] = {
1266795,
},
["Aliento de Jan'alai"] = {
1269342,
1273039,
1275803,
1306269,
},
["[DNT] Teleporting"] = {
1267156,
},
["Aura visual de grieta"] = {
1268951,
},
["[DNT] Ping Big Mon"] = {
1268991,
},
["[DNT] Vulpera Squad Spawner Spell"] = {
1269075,
},
["[DNT] Double Charge Generic"] = {
1269114,
},
["[DNT] Aelric Puppetshow conversation"] = {
1269941,
},
["[DNT] Ping Combat Leona"] = {
1271238,
},
["Vórtice estelar"] = {
1272603,
},
["Provisiones de la Tormenta del Vacío"] = {
1272997,
},
["Esenciales del contenido de nivel máximo"] = {
1272998,
},
["Mod Scale 90-110% + Illusion Cosmetic"] = {
1273079,
},
["Reliquias de Atal'Aman: carcaj"] = {
1273365,
},
["Recogida de incienso"] = {
1276079,
},
["Ráfaga del victorioso"] = {
1276175,
},
["Ráfaga del emboscador"] = {
1276176,
},
["Ráfaga del rabioso"] = {
1276180,
},
["12.0 [DNT] OLD (JKP)"] = {
1276290,
},
["[DNT] Anu'shalla, Shadow's Guidance Unlocked"] = {
1276806,
},
["Consecuencias del veneno"] = {
1277665,
1277666,
},
["Guía de Lindormi"] = {
1284818,
},
["(DNT) Post Arcantina TLS Event"] = {
1278760,
},
["12.1 Delves - Fungarians03 - V04 - Intro NPC: Interact Spell"] = {
1279112,
},
["[DNT] Voidling Shader"] = {
1279439,
},
["[DNT] 12.0 Prey First Four Hunts Bonus Anguish"] = {
1279779,
},
["Destellos florales"] = {
1280273,
},
["[DNT] Build Hex Brazier"] = {
1280303,
},
["Flujo tóxico"] = {
1291497,
},
["[DNT] On Complete"] = {
1280920,
},
["[DNT] Ping Ambush"] = {
1281122,
},
["Teletransporte al Pedestal del Maestro"] = {
1281818,
1281819,
},
["Housing - Area Trigger Visuals - Medium Plot"] = {
1282351,
},
["Fuente de serpientes de las Sombras"] = {
1283829,
},
["Fuente de serpientes ardiente"] = {
1283830,
},
["Fuente de serpientes sangrante"] = {
1283831,
},
["[DNT] Collected one lost animal"] = {
1285004,
},
["[DNT] Remove collected one lost animal aura"] = {
1285009,
},
["Continuar"] = {
1285473,
},
["Examinado"] = {
1285677,
},
["Invocar espectros"] = {
1285973,
},
["Play movie [DNT]"] = {
1286104,
1286122,
1286160,
1298000,
},
["Generator - Aqir Larva - Mature Action Set"] = {
1286245,
},
["[DNT] Ping Memory Amani"] = {
1286666,
},
["Cancelar Teletransporte a lugar seguro"] = {
1287093,
},
["[DNT] Ping Amani at Battle Start"] = {
1287169,
},
["Teleport Normal (DNT)"] = {
1287348,
1287349,
},
["Teleport Far Away (DNT)"] = {
1287352,
},
["Dummy Spell"] = {
1287396,
},
["Generar nombre aleatorio"] = {
1287698,
},
["Vendedor de vecindario"] = {
1287729,
1287783,
},
["Gemelos"] = {
1288046,
},
["[DNT] Diver - Fresh Start"] = {
1288215,
1288216,
1288220,
},
["[DNT] Cast spells"] = {
1288516,
1289567,
1289571,
1289578,
},
["[DNT]Pira de fuego"] = {
1289219,
},
["Barrera venenosa"] = {
1289294,
},
["Locate Prey Cancel [DNT]"] = {
1289418,
1329160,
},
["[DNT] Aol'ggin to Tekkan - After Wave"] = {
1289525,
},
["Atrapaalmas"] = {
1290327,
1290627,
1290630,
},
["[DNT] Area Visuals"] = {
1290391,
1290461,
1290465,
},
["[DNT] Void Creature Portal Pointer"] = {
1290781,
},
["Escarcha penetrante"] = {
1297952,
},
["Batacazo potente"] = {
1311871,
},
["Lecho de primambreros"] = {
1297800,
},
["[DNT] PushLoot + Cancel Participation Aura"] = {
1292676,
1299108,
},
["[DNT] Summon Canoe"] = {
1294113,
},
["[DNT] Item Create"] = {
1294042,
},
["DNT 12.0.5 Event - Prop Hunt - Seeking - Ability - 2 - Dispel Magic - NEW TEST Impact"] = {
1294521,
},
["Armada"] = {
1294843,
},
["[DNT] Ping Target"] = {
1294956,
},
["ojo"] = {
1296968,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Missile Impact"] = {
1297113,
},
["Cate Test Damage"] = {
1297214,
},
["[DNT] Cancel Override - Infuse With Void (JTL)"] = {
1297593,
},
["Forma extraña de Dundun"] = {
1297821,
},
["Play Conversation then launch scenario [DNT]"] = {
1298002,
},
["Seamless Test (DNT)"] = {
1299126,
1299131,
},
["[DNT] Ritual Barrier Visual"] = {
1299263,
},
["[DNT] Lost Arvillo Event"] = {
1300133,
},
["Babas energizadas"] = {
1300400,
},
["Promotor de tabernas"] = {
1301172,
},
["Códice corrosivo"] = {
1301269,
},
["[DNT] Corruption Aura"] = {
1301553,
},
["12.1 Curse Surge - Ritual Pole 3 Active - 1. Area Trigger Create"] = {
1301819,
},
["12.1 Curse Surge - Ritual Pole 2 Active - 1. Area Trigger Create"] = {
1301822,
},
["12.1 Curse Surge - Ritual Pole 1 Active - 1. Area Trigger Create"] = {
1301826,
},
["Abstinencia del veneno"] = {
1302078,
},
["[DNT] Generic - Cosmic - Void Cosmic Shield"] = {
1303073,
1303074,
},
["[DNT] Test Transfer 02"] = {
1303464,
},
["[DNT] Test Transfer 03"] = {
1303465,
},
["[DNT] Void Cosmic Shield"] = {
1303888,
},
["Leave Vehicle - Teleport - Cancel Aura [DNT]"] = {
1304728,
1318543,
},
["Indumentaria: Armadura de tela de belicista venenoso"] = {
1305268,
},
["Indumentaria: Armadura de cuero de belicista venenoso"] = {
1305269,
},
["Indumentaria: Armadura de malla de belicista venenoso"] = {
1305270,
},
["Indumentaria: Armadura de placas de belicista venenoso"] = {
1305271,
},
["Modificación de escala de alcance"] = {
1306263,
},
["Amuleto de Naj'kula"] = {
1306656,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 01 Complete"] = {
1308417,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 02 Complete"] = {
1308421,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 03 Complete"] = {
1308422,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 04 Complete"] = {
1308423,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 05 Complete"] = {
1308424,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 06 Complete"] = {
1308425,
},
["Frescor tonificante"] = {
1308624,
},
["Crecimiento gigante: 300%"] = {
1308642,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Character - Final Boss Kill"] = {
1309365,
},
["Cancelar escenas"] = {
1310351,
},
["[DNT] Cancel Jeytha Aura"] = {
1310537,
1310538,
1310539,
1310540,
1310541,
1310542,
},
["Flanquear"] = {
1311848,
1311849,
},
["[DNT] Shared Entrance Tooltip - Normal"] = {
1315274,
},
["[DNT] Kindo Fanfare"] = {
1315424,
},
["[DNT] Periodic Eye Spawn"] = {
1315762,
},
["[DNT] Abandon Vehicle and Teleport (AOC)"] = {
1316300,
},
["[DNT] Clear Interact Blocker"] = {
1316320,
},
["[DNT] 12.1.5 Labyrinth - (1) Door - Final Boss Room - Chamber Counter - Visual - 1)"] = {
1316867,
},
["[DNT] 12.1.5 Labyrinth - (2) Door - Final Boss Room - Chamber Counter - Visual - 2)"] = {
1316882,
},
["[DNT] 12.1.5 Labyrinth - (3) Door - Final Boss Room - Chamber Counter - Visual - 3)"] = {
1316883,
},
["[DNT] 12.1.5 Labyrinth - (4) Door - Final Boss Room - Chamber Counter - Visual - 4)"] = {
1316884,
},
["[DNT] 12.1.5 Labyrinth - (5) Door - Final Boss Room - Chamber Counter - Visual - 5)"] = {
1316885,
},
["[DNT] 12.1.5 Labyrinth - (6) Door - Final Boss Room - Chamber Counter - Visual - 6)"] = {
1316886,
},
["[DNT] 12.1.5 Labyrinth - (7) Door - Final Boss Room - Chamber Counter - Visual - 7)"] = {
1316887,
},
["[DNT] 12.1.5 Labyrinth - (8) Door - Final Boss Room - Chamber Counter - Visual - 8)"] = {
1316888,
},
["[DNT] 12.1.5 Labyrinth - (9) Door - Final Boss Room - Chamber Counter - Visual - 9)"] = {
1316889,
},
["[DNT] Shared Entrance Tooltip - Veteran"] = {
1320663,
1320664,
1320665,
},
["[DNT] 12.1.5 Labyrinth - Door - Area Trigger - Dummy - ZGS"] = {
1322161,
},
["12.1.5 Kithix - Campaign - Epilogue - Lor'themar Zul'jarra Convo (AS)"] = {
1301309,
},
["12.1.5 Kithix - Campaign - Epilogue - What the World Sees - Turn In (AS)"] = {
1302513,
},
["[DNT] Golly Chest Ride Vehicle"] = {
1315365,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
