local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Drenaje de maná"] = {
227545,
},
["Celeridad"] = {
35776,
57060,
63150,
63152,
66045,
165822,
174440,
186138,
221519,
},
["Invisibilidad"] = {
66,
23452,
32612,
52060,
96243,
98147,
99277,
100796,
110311,
216173,
374237,
1228321,
},
["Cargar"] = {
148294,
},
["Bloqueo"] = {
356942,
356943,
},
["Polimorfia"] = {
118,
13323,
27760,
28272,
29124,
29848,
34639,
36840,
38245,
38896,
41334,
43309,
46280,
47731,
58537,
65801,
66043,
71319,
76826,
161372,
173098,
218434,
219393,
219394,
219398,
219399,
219400,
219401,
219402,
219403,
219404,
219405,
219406,
219407,
231300,
242088,
262007,
277006,
277788,
277793,
289645,
302583,
321134,
321395,
391027,
391631,
396392,
460396,
461489,
468966,
1244953,
1295917,
},
["Caída lenta"] = {
130,
141452,
170838,
329936,
1292651,
},
["Ralentizar"] = {
11436,
13747,
18972,
19137,
22356,
24415,
25603,
29990,
31589,
31741,
32921,
32922,
35032,
36843,
38663,
79880,
110907,
157586,
157801,
267195,
314748,
},
["Provocar"] = {
263739,
},
["Eliminar maldición"] = {
475,
15729,
30281,
340364,
},
["Disipar magia"] = {
21076,
},
["Embelesar (Poseer)"] = {
530,
},
["Ráfaga Arcana"] = {
568,
36970,
64663,
74888,
139331,
166466,
180817,
186026,
186027,
221577,
222212,
},
["Desvanecerse"] = {
44036,
},
["Crear gema de maná"] = {
759,
},
["Rejuvenecimiento"] = {
28722,
28723,
28724,
},
["Resistencia a lo Arcano"] = {
27540,
},
["Rajar"] = {
148321,
277471,
},
["Polimorfia: oveja"] = {
61816,
61839,
},
["Marca del cazador"] = {
1130,
31615,
80016,
145663,
152771,
154170,
177114,
195515,
1250910,
},
["Golpe crítico"] = {
165830,
165832,
},
["Deflagración Arcana"] = {
1449,
9433,
11975,
13745,
15253,
15453,
19712,
21073,
22271,
22460,
22938,
23413,
25679,
26192,
26643,
27989,
28450,
29106,
29973,
30096,
30266,
32614,
33237,
33623,
33860,
33959,
34170,
34349,
34517,
34933,
35014,
35124,
36607,
38150,
38197,
38725,
38809,
39348,
40425,
41524,
44538,
46457,
46553,
46608,
51725,
51820,
54211,
54890,
54891,
55467,
56063,
56067,
56407,
56825,
58455,
59245,
59477,
65800,
78702,
88660,
90053,
91623,
93723,
107111,
139418,
139914,
140364,
145451,
148460,
165717,
180407,
191746,
202220,
209093,
210479,
217092,
220387,
221405,
223919,
225960,
229510,
232161,
},
["Intelecto arcano"] = {
1459,
266499,
},
["Flujo de encantador"] = {
1463,
116267,
},
["Enseña del caos"] = {
1490,
},
["Bengala"] = {
1543,
28822,
55798,
83540,
109772,
132950,
132951,
172880,
212448,
212457,
214000,
219152,
219161,
292406,
311697,
},
["Esfumarse"] = {
24699,
39667,
},
["Traslación"] = {
1953,
14514,
29883,
36097,
38932,
45862,
46571,
62578,
64662,
65793,
69904,
119415,
140494,
145535,
173078,
208170,
220261,
231309,
231392,
231611,
231612,
232037,
232038,
232649,
232782,
233486,
237143,
242015,
242016,
264377,
278973,
284877,
287557,
295236,
362844,
363984,
1279992,
1279993,
1279994,
1279995,
1294068,
1322913,
},
["Fogonazo"] = {
284500,
},
["Contrahechizo"] = {
2139,
15122,
19715,
20537,
20788,
29961,
31596,
31999,
37470,
51610,
65790,
145530,
169113,
173077,
429812,
1249046,
},
["Velocidad"] = {
23451,
23978,
107982,
109709,
109711,
109787,
109789,
109802,
109804,
132959,
225643,
240465,
296577,
1269662,
},
["Multidisparo"] = {
21390,
30990,
34879,
34974,
36979,
38383,
41187,
41448,
44285,
52270,
59515,
70513,
97156,
125910,
},
["Quemadura de maná"] = {
37176,
38883,
38884,
},
["Lanzar"] = {
1264215,
},
["Eliminar corrupción"] = {
2782,
440015,
},
["Disparar"] = {
38094,
72392,
72403,
72404,
72651,
},
["Frenesí"] = {
3019,
72737,
74853,
96800,
1217650,
1217656,
},
["Toque de la muerte"] = {
460365,
},
["Atar"] = {
37480,
38900,
},
["Teletransporte a: Ventormenta"] = {
3561,
258310,
453340,
},
["Teletransporte a: Forjaz"] = {
3562,
},
["Teletransporte a: Entrañas"] = {
3563,
},
["Teletransporte a: Darnassus"] = {
3565,
},
["Teletransporte a: Cima del Trueno"] = {
3566,
},
["Teletransporte a: Orgrimmar"] = {
3567,
259106,
},
["Teletransporte a: Dalaran"] = {
221725,
},
["Autoaturdimiento"] = {
48342,
},
["Mirada de cristal"] = {
3635,
},
["Somnolencia cristalina"] = {
3636,
},
["Invocar espíritu de lo antiguo"] = {
3652,
},
["Rayo descombobulador"] = {
84767,
},
["Detonación"] = {
364330,
366014,
},
["Teletransporte"] = {
20682,
51112,
68988,
74969,
82900,
89460,
101398,
135176,
135238,
162899,
168578,
177678,
186569,
186570,
196604,
206661,
211790,
215275,
215277,
261372,
261375,
261382,
261383,
261384,
304900,
305196,
315066,
321715,
321717,
326684,
326914,
326920,
328510,
332520,
332521,
332559,
336461,
336570,
336573,
336574,
336576,
336577,
336580,
336582,
336583,
336585,
339584,
339585,
343127,
344538,
344544,
344545,
348577,
349902,
351123,
351456,
351466,
351593,
351594,
351596,
351597,
351598,
351599,
351600,
351601,
351602,
353783,
353786,
353812,
353825,
354893,
355673,
357103,
357601,
363402,
366327,
394085,
394310,
397290,
400541,
400935,
408523,
410689,
410691,
414315,
414714,
414715,
414716,
414717,
414718,
414721,
425146,
452232,
469996,
469997,
470027,
470028,
471575,
474410,
1235305,
1235306,
1241800,
1248259,
1293549,
1293637,
1303091,
1303095,
1303798,
1303801,
1303802,
1318523,
},
["Oculto"] = {
149843,
},
["Destello de cristal"] = {
5106,
268788,
},
["Disparo de conmoción"] = {
17174,
22914,
27634,
97154,
125909,
193822,
195521,
203105,
},
["Detonar"] = {
29870,
29876,
200201,
219690,
326397,
331418,
360528,
363723,
366267,
},
["Misiles Arcanos"] = {
5143,
15735,
15736,
15790,
15791,
22272,
22273,
29955,
29956,
31742,
31743,
31751,
33031,
33419,
33462,
33552,
33553,
33832,
33833,
33988,
33989,
34446,
34447,
35033,
35034,
38263,
38264,
39414,
58529,
58531,
61592,
61593,
76611,
76612,
79869,
99282,
99283,
109900,
139417,
139672,
139678,
145435,
145436,
150741,
164304,
164305,
166995,
167002,
167669,
167675,
167676,
170666,
170667,
171863,
171872,
172060,
172061,
177178,
183075,
183076,
189361,
191292,
191293,
204537,
209856,
209857,
220232,
220233,
222083,
222084,
227663,
227733,
227734,
},
["Cólera"] = {
146202,
},
["Deflagración"] = {
128848,
},
["Salvajismo"] = {
167432,
},
["Ojo de águila"] = {
6197,
},
["Disparar cañón"] = {
1247230,
},
["Ráfaga de llamas"] = {
1223718,
},
["Atronar"] = {
316490,
},
["¡Zas!"] = {
1294992,
1294995,
},
["Rayo polimorfo"] = {
6965,
},
["Pisotón vil"] = {
417640,
},
["Exponer debilidad"] = {
23577,
23578,
106600,
106624,
},
["Misiles arcanos"] = {
7268,
231404,
231405,
237623,
237624,
241123,
243313,
251126,
251135,
263576,
263577,
277010,
277011,
277871,
277872,
286502,
290005,
290006,
300504,
303311,
303312,
303883,
314734,
314742,
326483,
326484,
333820,
362916,
373326,
387974,
387975,
396390,
404901,
404902,
439546,
439548,
454365,
1215053,
1220382,
1233614,
1238304,
1284547,
1284548,
},
["Encoger"] = {
225047,
},
["Succión de alma"] = {
1236354,
1269143,
},
["Recombobular"] = {
27677,
44274,
},
["Descarga del Vacío"] = {
277576,
1228330,
1251883,
1253748,
1260196,
1307151,
},
["Subyugar mente"] = {
242812,
242813,
},
["Explotar"] = {
36719,
36722,
38830,
38831,
133017,
254242,
},
["Velocidad de nado"] = {
40571,
},
["Armadura"] = {
132960,
138852,
138861,
348130,
353220,
},
["Embate con escudo"] = {
1283901,
1283905,
},
["Desenfreno"] = {
139552,
},
["Fantasma"] = {
16713,
},
["Ventisca"] = {
263871,
263881,
},
["Agrandar"] = {
24109,
},
["Explosión de relámpagos"] = {
62053,
},
["Cambio de fase"] = {
236688,
236689,
241067,
241068,
1256245,
1270677,
},
["Crear comida"] = {
173109,
},
["Aliento de llamas"] = {
431856,
},
["Fuego lunar"] = {
8921,
15798,
20690,
21669,
22206,
23380,
24957,
27737,
31270,
31401,
32373,
32415,
37328,
43545,
45821,
45900,
47072,
52502,
57647,
59987,
65856,
75329,
82816,
101633,
155625,
162623,
164812,
185467,
186624,
208943,
218796,
218797,
239264,
241130,
241144,
243383,
243829,
277921,
278946,
303027,
311738,
315843,
326654,
343037,
415168,
419790,
425790,
426820,
452116,
},
["Aura de reprensión"] = {
342229,
},
["Crear falla"] = {
47743,
},
["Escudo"] = {
217727,
},
["Energizar"] = {
394082,
},
["Burbuja Arcana"] = {
9438,
79234,
},
["Leer pergamino"] = {
9487,
122236,
133464,
147164,
212171,
227301,
271479,
279978,
327623,
447215,
1252031,
},
["Encierro"] = {
395485,
},
["Radiación"] = {
195032,
},
["Autodestrucción"] = {
186195,
367201,
},
["Reflejo"] = {
243835,
243843,
389713,
389714,
},
["Reflejo de hechizos"] = {
36096,
224740,
},
["Portal: Ventormenta"] = {
10059,
121857,
123071,
245992,
1282339,
},
["Tormenta de arena"] = {
75491,
},
["Implosión"] = {
1242044,
},
["Pacificar"] = {
10730,
},
["Choque de espíritu"] = {
41426,
},
["Explosión Arcana"] = {
10833,
18091,
22893,
22920,
24857,
30451,
31457,
32935,
34793,
35314,
35927,
37126,
38342,
38344,
38538,
38881,
40837,
40881,
49198,
50545,
51797,
51830,
56969,
58462,
59257,
59909,
65791,
78832,
88084,
101816,
102442,
114683,
135503,
135538,
139910,
145434,
164307,
167008,
169825,
169841,
170035,
174442,
181505,
183077,
189304,
192005,
196357,
203765,
207196,
210477,
220238,
222321,
227170,
227575,
227661,
229711,
},
["Llamas del Caos"] = {
39055,
},
["Gancho"] = {
277574,
},
["Resistencia"] = {
1249542,
},
["Portal: Forjaz"] = {
11416,
121851,
},
["Portal: Orgrimmar"] = {
11417,
121852,
123073,
247057,
259512,
},
["Portal: Entrañas"] = {
11418,
121862,
},
["Portal: Darnassus"] = {
11419,
121849,
135109,
282530,
305090,
},
["Portal: Cima del Trueno"] = {
11420,
121859,
},
["Entorpecer"] = {
215204,
},
["Maleficio"] = {
192111,
},
["Fijar"] = {
143682,
157763,
186574,
},
["Poder Arcano"] = {
12042,
88009,
},
["Evocación"] = {
12051,
30254,
30935,
30972,
51602,
52869,
135449,
183483,
201692,
227254,
275006,
320218,
424354,
},
["Flaqueza"] = {
1241946,
1254762,
},
["Armadura de Escarcha"] = {
183111,
},
["Supresión"] = {
35892,
140179,
225038,
225040,
225045,
353835,
360332,
1214092,
},
["Esclarecimiento"] = {
35095,
},
["Drenar vida"] = {
1214949,
},
["Destrozar"] = {
179359,
223076,
},
["Crecer"] = {
16711,
24244,
54244,
225043,
},
["Reflectar Fuego y Arcano"] = {
13022,
},
["Intelecto Arcano"] = {
36880,
432778,
},
["Aura de celeridad"] = {
62320,
221741,
221744,
},
["Subidón de adrenalina"] = {
28753,
},
["Descarga Arcana"] = {
13901,
15124,
15254,
15451,
20720,
20829,
25055,
31445,
31595,
36712,
38204,
38340,
38823,
39337,
41483,
45429,
45666,
45670,
47959,
50705,
51243,
59210,
59215,
62249,
62250,
93711,
133066,
133327,
139416,
146008,
154235,
157931,
165474,
166204,
175842,
175879,
182499,
195037,
204536,
211079,
215241,
228991,
228992,
231231,
231545,
231990,
},
["Portal de invocación de la princesa"] = {
13912,
},
["Disyunción"] = {
207833,
},
["Empatía"] = {
225678,
},
["Luz abrasadora"] = {
63018,
63023,
65120,
65121,
75115,
75116,
},
["Carga de cristal"] = {
36179,
},
["Tortura mental"] = {
277521,
},
["Aura de inmolación"] = {
1225155,
},
["Invocar"] = {
22995,
134634,
},
["Carga con escudo"] = {
177608,
},
["Centella lunar"] = {
15788,
},
["Invocar a veterano Hierro bruno"] = {
15792,
169151,
},
["Invocar a tejetinieblas Hierro bruno"] = {
15794,
169088,
169089,
},
["Salva de descargas arcanas"] = {
15979,
1258543,
},
["Ataque de Nefarius 000"] = {
16070,
},
["Cristalizar"] = {
16104,
162992,
396361,
402798,
402819,
439045,
450041,
450043,
},
["En fase"] = {
1285379,
},
["Caos cromático"] = {
16337,
},
["Invisibilidad superior"] = {
16380,
32811,
34426,
41253,
69876,
69918,
110959,
110960,
},
["Descarga Arcana cargada"] = {
16570,
},
["Maldición de Shahram"] = {
16597,
},
["Voluntad de Shahram"] = {
16598,
},
["Bendición de Shahram"] = {
16599,
},
["Poder de Shahram"] = {
16600,
},
["Puño de Shahram"] = {
16601,
},
["Shahram"] = {
16602,
16604,
16606,
179172,
},
["Brebaje especial"] = {
16712,
},
["Teletransporte en masa"] = {
1217119,
},
["Drenar maná"] = {
17008,
17243,
17682,
29058,
29881,
35332,
36088,
36095,
44956,
46153,
69067,
},
["Devorar magia"] = {
17012,
83006,
204885,
205124,
},
["Descomposición"] = {
1284531,
1284638,
},
["Poderío Arcano"] = {
31037,
36749,
},
["Resistir al Arcano"] = {
17175,
},
["Invocar ánima ilusoria"] = {
17231,
},
["Invocar fusilero resucitado"] = {
17279,
},
["Dominación"] = {
17405,
37122,
38626,
},
["Protección contra lo Arcano"] = {
21892,
},
["Enfoque Arcano"] = {
17633,
51777,
},
["Escudo de maná"] = {
17740,
17741,
29880,
30973,
31635,
35064,
38151,
46151,
56778,
58348,
87191,
135540,
146788,
235463,
},
["Disminuir coste de maná: Arcano"] = {
17915,
},
["Ilusión Escarlata"] = {
17961,
},
["Resistir a todo"] = {
18114,
},
["Campo estático"] = {
57429,
57430,
},
["Maldición del Magram caído"] = {
18159,
},
["Fuerza de Arko'narin"] = {
18163,
},
["Adrenalina ardiente"] = {
262666,
262690,
304007,
},
["Regeneración de maná"] = {
68254,
},
["Explosión desmontadora"] = {
18396,
},
["Rugido bramante"] = {
404713,
409367,
},
["Sacudida de alas"] = {
410909,
},
["Maldición de Hakkar"] = {
18502,
},
["Ultravelocidad"] = {
219087,
1296004,
},
["Forjando"] = {
138869,
},
["Machaque"] = {
341165,
},
["Energía oscura"] = {
1231002,
},
["Teletransporte a: Claro de la Luna"] = {
18960,
199287,
200082,
293840,
},
["Capa de escamas de Onyxia"] = {
22684,
},
["Oleada"] = {
363743,
364058,
388862,
1221515,
},
["Quemadura de alma"] = {
1286467,
},
["Reflejo de Sombras y Escarcha"] = {
19595,
},
["Bloqueo de hechizo"] = {
30849,
204884,
205109,
},
["Maldición de Shazzrah"] = {
19713,
},
["Rechazar"] = {
1332070,
},
["Bomba Arcana"] = {
56431,
102455,
113859,
140536,
140537,
154173,
154174,
154232,
157652,
157653,
157654,
157656,
157790,
157791,
157792,
157793,
157794,
166473,
179688,
192706,
192708,
227620,
},
["Cruzado"] = {
116260,
},
["Reflejo de magia"] = {
20223,
20619,
60158,
},
["Armagedón"] = {
213568,
360851,
},
["Regeneración"] = {
245420,
},
["Lluvia de estrellas"] = {
20687,
26540,
35749,
37124,
50286,
61986,
64378,
64593,
64594,
65797,
65798,
79823,
88073,
100804,
100805,
100806,
140528,
149460,
162619,
163313,
191034,
191037,
204402,
207804,
208634,
208635,
208637,
208942,
213632,
221490,
221491,
227332,
274858,
278120,
286799,
289038,
315842,
344869,
359398,
359399,
393040,
419815,
419817,
419818,
428342,
1234749,
1234751,
1234754,
1236607,
1236608,
1236613,
1240155,
1240159,
1240162,
1264671,
1264673,
1264676,
1286243,
1286247,
1299372,
1299375,
1299376,
1301742,
1301747,
},
["Escudo de poder 500"] = {
20705,
},
["Aliento de arena"] = {
20716,
20717,
31473,
31478,
31914,
35351,
39049,
85802,
375727,
},
["Disparo de distracción"] = {
20736,
},
["Daño de espinas +3"] = {
20886,
},
["Daño de espinas +2"] = {
20887,
},
["Daño de espinas +4"] = {
20889,
},
["Chispa"] = {
47751,
48009,
57062,
},
["Reflejo retorcido"] = {
21063,
234676,
},
["Escudo de daño"] = {
21075,
},
["Intelecto Arcano mejorado"] = {
21088,
},
["Punición retributiva"] = {
21091,
},
["Entereza mejorada"] = {
21093,
},
["Tormenta de maná"] = {
225843,
},
["Portal de Maraudon"] = {
21127,
},
["Voluntad de Ragnaros"] = {
21134,
},
["Vacío Arcano"] = {
21147,
58694,
},
["Fuego estelar"] = {
21668,
35243,
38935,
40344,
63032,
65854,
75332,
78907,
81205,
98993,
162622,
171777,
194153,
197628,
208941,
225448,
315938,
},
["Meditación"] = {
131612,
},
["Nuke de prueba"] = {
21912,
58044,
61215,
65091,
68991,
80776,
84283,
87235,
99105,
105898,
109738,
123685,
128195,
128644,
130228,
136055,
137392,
138421,
141679,
143543,
143681,
146538,
147234,
147922,
166234,
167810,
172498,
172499,
173507,
174394,
179631,
179756,
184714,
187197,
198728,
203000,
205189,
209840,
226947,
241704,
243599,
263527,
},
["Marca del elegido"] = {
21970,
},
["Enfoque de viento abisal"] = {
22008,
},
["Polimorfia superior"] = {
22274,
33173,
},
["Escudo elemental"] = {
22277,
22278,
22279,
22280,
22281,
177063,
},
["Poder del linaje: bronce"] = {
22642,
39036,
},
["Enfoque caótico"] = {
22418,
},
["Marca de detonación"] = {
50506,
50507,
},
["Brillantín (rojo)"] = {
22518,
161646,
},
["Brillantín (azul)"] = {
22576,
},
["Brillantín (verde)"] = {
22577,
},
["Brillantín (negro)"] = {
39085,
39102,
},
["Brillantín (naranja)"] = {
22579,
},
["Brillantín (amarillo)"] = {
22580,
},
["Brillantín (morado)"] = {
22581,
161641,
},
["Llamada de Eskhandar"] = {
22648,
},
["Invocar a Eskhandar"] = {
22649,
},
["Enervar"] = {
415437,
415438,
415439,
415771,
},
["Superrayo reductor"] = {
1253183,
},
["Poder con hechizos"] = {
32925,
},
["Fragmentos estelares"] = {
22822,
22823,
27636,
241193,
},
["Santuario"] = {
209872,
},
["Salva"] = {
22908,
30933,
34100,
35950,
56843,
448891,
},
["Invocar ráfagas de maná"] = {
22939,
},
["Fuerza arcana"] = {
22940,
388340,
395010,
},
["Portal de Immol'thar"] = {
22950,
451123,
},
["Luminosidad Arcana"] = {
130958,
133533,
162106,
},
["Amplificador de mundo"] = {
286693,
288026,
288041,
288049,
289537,
},
["Portal de Shazzrah"] = {
23138,
23139,
},
["Aflicción del linaje: bronce"] = {
23170,
},
["Detener tiempo"] = {
23171,
31422,
47736,
58848,
60074,
96793,
141960,
167260,
167264,
167519,
174939,
174961,
176462,
206310,
208944,
209136,
211647,
244959,
246073,
279062,
378441,
383332,
383340,
415087,
},
["Lapso de tiempo"] = {
23310,
23312,
31467,
80329,
80330,
177095,
},
["Magia salvaje"] = {
44978,
45001,
45002,
45004,
45006,
45010,
58891,
58893,
182903,
182904,
182905,
216096,
216097,
216098,
216100,
216105,
216759,
216760,
216761,
390299,
390303,
398679,
401130,
405059,
},
["Paralizar"] = {
92426,
92427,
92428,
94661,
95341,
95343,
95344,
},
["Fallo en transportador"] = {
36893,
36897,
36899,
36940,
},
["Gemelo malvado"] = {
287175,
},
["Rabiar"] = {
138995,
},
["Polimorfia salvaje"] = {
23603,
180815,
},
["Detonación Arcana"] = {
23722,
68602,
159345,
181506,
232026,
232028,
},
["Estímulo mental"] = {
183495,
},
["Luz cegadora"] = {
33009,
},
["Reacción del sistema"] = {
300877,
301484,
},
["Revitalizar"] = {
37243,
45027,
},
["Voluntad de Hakkar"] = {
24178,
},
["Sirviente de Hakkar DND"] = {
24184,
},
["Agotamiento"] = {
369571,
369576,
},
["Decapitar"] = {
1224840,
},
["Gran rape"] = {
96091,
},
["Ráfaga de energía"] = {
195516,
195523,
365835,
},
["Poder inestable"] = {
214045,
214046,
214047,
214051,
374868,
374874,
374885,
387779,
387784,
},
["Traje de pirata"] = {
24708,
24709,
173958,
173959,
191682,
191683,
},
["Disfraz de ninja"] = {
24710,
24711,
191686,
191688,
},
["Traje de gnomo paria"] = {
24712,
24713,
191701,
},
["Truco"] = {
24753,
},
["Traje de esqueleto"] = {
24723,
191702,
},
["Debilitar"] = {
139966,
140046,
},
["Traje de murciélago"] = {
24732,
191703,
},
["Traje de fantasma"] = {
24735,
24736,
191698,
191700,
},
["Traje de fuego fatuo"] = {
24740,
},
["Trucado o tratado"] = {
24755,
},
["Torrente Arcano"] = {
25046,
28730,
33390,
36022,
47779,
50613,
69179,
80483,
129597,
155145,
174558,
174573,
202719,
222783,
232633,
},
["Trasladar"] = {
214036,
214129,
343289,
438203,
438204,
},
["Consumir"] = {
473662,
1222244,
1222307,
1235158,
1261710,
},
["Erupción Arcana"] = {
25672,
168636,
179157,
},
["Invocar maligno de maná"] = {
25681,
25682,
25683,
},
["Disyunción mística"] = {
25768,
},
["Detonación de hechizo"] = {
25907,
},
["Desertor"] = {
26013,
405692,
},
["Temblor"] = {
1287402,
},
["Explosión de arena"] = {
414525,
},
["Barrido"] = {
1239087,
1239088,
},
["Haz ocular"] = {
40620,
190231,
198013,
198030,
202774,
202777,
210055,
290296,
290297,
333386,
333389,
346504,
346505,
361454,
362177,
391058,
394568,
1216954,
1216955,
1216957,
1221477,
1287949,
},
["Susurros de C'Thun"] = {
26195,
26197,
26198,
26258,
26259,
},
["Excavar"] = {
26381,
1304972,
},
["Brillantín (SinColor)"] = {
26388,
26390,
},
["Bendición de Elune"] = {
202737,
},
["Festividad: Teletransporte Lunar a capital: Ventormenta"] = {
26406,
},
["Festividad: Teletransporte Lunar a capital: Forjaz"] = {
26408,
},
["Festividad: Teletransporte Lunar a capital: Darnassus"] = {
26409,
},
["Festividad: Teletransporte Lunar a capital: Entrañas"] = {
26410,
},
["Festividad: Teletransporte Lunar a capital: Cima del Trueno"] = {
26412,
},
["Festividad: Teletransporte Lunar a capital: Orgrimmar"] = {
26414,
},
["Festividad: Teletransporte a: Claro de la Luna"] = {
26448,
},
["Festividad: Teletransporte Lunar a: Darnassus"] = {
26450,
},
["Festividad: Teletransporte a: Claro de la Luna (uno mismo)"] = {
26451,
},
["Festividad: Teletransporte Lunar a: Forjaz"] = {
26452,
},
["Festividad: Teletransporte Lunar a: Orgrimmar"] = {
26453,
},
["Festividad: Teletransporte Lunar a: Ventormenta"] = {
26454,
},
["Festividad: Teletransporte Lunar a: Cima del Trueno"] = {
26455,
},
["Festividad: Teletransporte Lunar a: Entrañas"] = {
26456,
},
["Maná en oleada"] = {
27777,
},
["Obsequio de la Naturaleza"] = {
27782,
27783,
27784,
27798,
},
["Explosión del Vacío"] = {
1269613,
},
["Detonar maná"] = {
37158,
},
["Detonación de maná"] = {
60182,
60205,
182838,
404757,
404759,
404760,
},
["Runa oscura"] = {
1249550,
1249558,
1249562,
1249565,
1249566,
1249594,
1249609,
1273133,
},
["Oleada de hechizos"] = {
27996,
},
["Maestro de batalla"] = {
28005,
},
["Carga negativa"] = {
440390,
},
["Oleada de poder"] = {
56505,
56548,
57407,
60936,
60939,
},
["Cosmetic Portal State"] = {
28146,
},
["Ascensión"] = {
361044,
361065,
},
["Resguardo de piedra rúnica"] = {
28269,
},
["Detonaciones polimorfas"] = {
28406,
},
["Destrucción"] = {
366199,
},
["Potenciación"] = {
38549,
},
["Recolectar alma"] = {
28679,
},
["Abrazo de la viuda"] = {
28732,
54097,
},
["Fuego rápido"] = {
36828,
69277,
192572,
},
["Infusión de maná"] = {
134217,
},
["No está ahí"] = {
28762,
},
["Afinidad Arcana"] = {
166871,
173213,
173214,
173215,
},
["Transformado"] = {
29001,
29002,
29003,
},
["Brillantín (promoción iCoke)"] = {
29042,
},
["Devorar maná"] = {
29054,
32952,
},
["Extracción amarga"] = {
29098,
},
["Residuo Arcano"] = {
29109,
175047,
175056,
},
["Escudo de amparo inferior"] = {
29503,
},
["Amparo inferior"] = {
29504,
32219,
},
["Paso abisal"] = {
29525,
},
["Escudo inferior"] = {
29674,
},
["Escudo superior"] = {
29719,
},
["Golpe de cristal"] = {
29765,
33688,
57052,
},
["Sobrecarga"] = {
29766,
29768,
37104,
44352,
44353,
51731,
51743,
63618,
117878,
162726,
177331,
177332,
177334,
196396,
217471,
219827,
221681,
227256,
227257,
365596,
365600,
367316,
400747,
1217567,
},
["Montar"] = {
212966,
325294,
325861,
},
["Devolver Fuego"] = {
29788,
29793,
29794,
29815,
99813,
99814,
},
["Abrasamiento"] = {
29864,
367571,
},
["Maná suelto"] = {
29882,
230144,
357749,
357750,
357751,
},
["Salva Arcana"] = {
29885,
34785,
35059,
35255,
36705,
36738,
37078,
37129,
37161,
38633,
38835,
39133,
40424,
40937,
50702,
51153,
58536,
59212,
59382,
61591,
62810,
163791,
177177,
219544,
225847,
},
["Magia inestable"] = {
29900,
50272,
157976,
157979,
216993,
216996,
216997,
216999,
217001,
389792,
389797,
389855,
396239,
},
["Mordedura astral"] = {
29907,
29908,
},
["Distorsión de poder"] = {
29911,
},
["Brecha de distorsión"] = {
29919,
37079,
},
["Salva de misiles Arcanos"] = {
29959,
29960,
},
["Polimorfia en masa"] = {
383121,
413094,
},
["Aliento de dragón"] = {
404365,
},
["Crear agua"] = {
29975,
36879,
424318,
},
["Presencia mental"] = {
205025,
},
["Distorsión espacial"] = {
29982,
29983,
30007,
30008,
},
["Ralentización en masa"] = {
30035,
225254,
329905,
},
["Robar magia"] = {
30036,
},
["Transferencia"] = {
30039,
1249815,
},
["Abrasamiento arqueado"] = {
30235,
},
["Centella astral visual"] = {
30237,
},
["Descarga de odio"] = {
30383,
201693,
},
["Infusión Arcana"] = {
30403,
51732,
76378,
211093,
},
["Portal abisal: dominancia"] = {
30423,
},
["Robar hechizo"] = {
30449,
160266,
241178,
1231112,
1270828,
},
["Haz abisal"] = {
35869,
35873,
36089,
36090,
36364,
36370,
36371,
1223538,
1223539,
1223913,
},
["Invocar visual"] = {
36400,
},
["Cólera de los titanes"] = {
30554,
},
["Explosión de Aman'Thul"] = {
30605,
},
["Wrath of the Titans Stacker"] = {
30610,
},
["Nova explosiva"] = {
216034,
},
["Aplastar"] = {
272348,
},
["Oleada Arcana"] = {
45430,
61272,
136476,
136482,
180816,
216946,
216948,
216960,
},
["Invisibilidad Arcana"] = {
30628,
},
["Golpe orbital"] = {
361237,
390378,
},
["Teletransporte a Dalaran"] = {
53360,
205936,
210818,
210819,
212022,
212023,
},
["Danza de hojas"] = {
391374,
391378,
1227059,
1241306,
},
["Maldición del escrito falsificado"] = {
30762,
30763,
30764,
30765,
30766,
229349,
},
["Parar tiempo"] = {
49838,
60077,
},
["Dominación Arcana"] = {
30790,
},
["Llamas infernales"] = {
134224,
134225,
},
["Llama verdeante"] = {
31036,
},
["Aura de luminosidad"] = {
31260,
31308,
167342,
203834,
203836,
},
["Chirrido"] = {
166945,
},
["Sobrecarga del Núcleo"] = {
35891,
},
["Célere"] = {
31458,
34186,
},
["Emisión Arcana"] = {
31472,
38539,
186192,
186194,
211501,
252138,
},
["Aura de disparo certero"] = {
31519,
},
["Intelecto deteriorado"] = {
31555,
},
["Carga estática"] = {
228736,
228738,
},
["Maldición de infinidad"] = {
31977,
},
["Abrasamiento de alma"] = {
32024,
139414,
},
["Abrazo de Elune"] = {
304843,
},
["Explosión de hechizo inferior"] = {
32108,
},
["Misiles Arcanos Marisma de Zangar"] = {
32224,
},
["Portal: El Exodar"] = {
32266,
121850,
},
["Portal: Lunargenta (Burning Crusade)"] = {
32267,
121855,
},
["Teletransporte a: El Exodar"] = {
32271,
},
["Teletransporte: Lunargenta (Burning Crusade)"] = {
32272,
},
["Escudo de amparo superior"] = {
32278,
},
["Amparo superior"] = {
32279,
32280,
},
["Invocar ánima etérea"] = {
32316,
},
["Invocar malignos Arcanos"] = {
32348,
},
["Invocar maligno Arcano"] = {
32349,
32352,
32353,
87253,
},
["Ráfaga de velocidad"] = {
235199,
},
["Aura extraña"] = {
32407,
35956,
},
["Visión de alma enfurecida"] = {
32459,
},
["Corriente de energía"] = {
32602,
32603,
},
["Hechizo de adivinación"] = {
32640,
},
["Vasija destrozada"] = {
32652,
32668,
},
["Destrucción Arcana"] = {
32689,
38647,
109807,
109931,
110001,
174541,
},
["Relámpagos Arcanos"] = {
32690,
38146,
38634,
51609,
57912,
57930,
58152,
60038,
201913,
201915,
201918,
},
["Celeridad Arcana"] = {
32693,
47791,
76592,
},
["Marca de sangrevil"] = {
32721,
},
["Torrente arcano"] = {
296935,
},
["Lanzamiento de polimorfia visual"] = {
32826,
},
["Flaqueo"] = {
32859,
},
["Rebote"] = {
230672,
},
["Mirada"] = {
32905,
139327,
},
["Explosión de Arakkoa"] = {
32907,
},
["Distorsión"] = {
429459,
429460,
429483,
436036,
436065,
1242636,
1245786,
},
["Escudo solar"] = {
32932,
},
["Enfoque de Der'izu"] = {
32936,
},
["Aceleración de fase"] = {
32939,
36910,
},
["Enchanting Cast Visual"] = {
32990,
},
["Consumir esencia"] = {
33013,
196877,
196882,
},
["Consumir vida"] = {
33015,
},
["Marca de Solarian"] = {
33023,
},
["Cólera de la astromante"] = {
33045,
33048,
42783,
42784,
42787,
},
["Escudo contra hechizos"] = {
33054,
},
["Teletransporte a Lunargenta"] = {
135327,
},
["Choque Arcano"] = {
33175,
33534,
37132,
38135,
44319,
46381,
56776,
57058,
59715,
60073,
102464,
131790,
143432,
145564,
150611,
348585,
},
["Embelesamiento en masa"] = {
33384,
},
["Entrar en fase"] = {
33422,
},
["Transfusión de maná"] = {
33483,
36021,
},
["Aturullar a humanoide"] = {
33487,
},
["Invocar juramorte de la Cábala"] = {
33506,
},
["Invocar acólito de la Cábala"] = {
33507,
},
["Embate en el suelo"] = {
252617,
},
["Sacudida Arcana"] = {
33527,
37133,
38138,
45018,
54226,
59485,
157860,
223362,
},
["Extraer Sombras"] = {
33563,
},
["Resonancia"] = {
182840,
205028,
223614,
223615,
223616,
223652,
223653,
237144,
237145,
237149,
1249582,
},
["Energía Arcana"] = {
172114,
178584,
228998,
},
["Bum sónico"] = {
36841,
38052,
38488,
38897,
124944,
131412,
},
["Teletransporte a: Shattrath"] = {
33690,
35715,
},
["Portal: Shattrath"] = {
33691,
35717,
57676,
121853,
121854,
},
["Celeridad (otro)"] = {
33723,
},
["Interrumpir magia"] = {
40751,
},
["Toque de Elune"] = {
33926,
},
["Reventar"] = {
221864,
},
["Lluvia de caos"] = {
40948,
220943,
},
["Inestabilidad"] = {
69766,
177051,
227250,
227251,
302210,
302216,
362584,
},
["Aporreo"] = {
34162,
34164,
},
["Orbe Arcano"] = {
34172,
34190,
153626,
153640,
167018,
170040,
170077,
180818,
204236,
204238,
209852,
209853,
213520,
224671,
224672,
229004,
232652,
232653,
232654,
},
["Forma Arcana"] = {
45832,
48019,
},
["Toque Arcano"] = {
34217,
181375,
},
["Púas de llamas"] = {
1236145,
},
["Llamada de El Nexo"] = {
34321,
},
["Desplazamiento"] = {
64791,
64940,
195676,
212801,
409038,
414462,
417476,
1222356,
1278272,
},
["Gravedad cero"] = {
35966,
35967,
35968,
35969,
35970,
35971,
35972,
35973,
35974,
35975,
35976,
35977,
35978,
35979,
35980,
35981,
35982,
35983,
35984,
35985,
35986,
35987,
35988,
35989,
35990,
44219,
44220,
44221,
44222,
44223,
44252,
49887,
449715,
},
["Maestro táctico <TBR>"] = {
34506,
},
["Maestro táctico"] = {
34507,
34508,
34833,
34834,
34835,
34836,
34837,
34838,
34839,
107986,
109774,
109776,
},
["Trueno"] = {
75033,
},
["Poder de Arcanagos"] = {
34597,
},
["Aura de Buscasol"] = {
34634,
34635,
},
["Canal de alma"] = {
34637,
},
["Deflagración Arcana (aspecto)"] = {
34656,
},
["Ritual del archimago Vargoth"] = {
34679,
},
["Poder recurrente"] = {
34747,
},
["Implosión Arcana"] = {
34791,
},
["Resonancia Arcana"] = {
34794,
116417,
116434,
116574,
116576,
116577,
118325,
129351,
182734,
214095,
214096,
214103,
},
["Devastación Arcana"] = {
34799,
217457,
},
["Deflagración Arcana visual"] = {
34807,
35426,
43759,
58538,
97032,
},
["Efecto de Deflagración Arcana"] = {
34808,
},
["Furia Sagrada"] = {
34809,
},
["Efecto de Teletransporte"] = {
34815,
},
["Golpe Arcano"] = {
34820,
45428,
230161,
230162,
},
["Aluvión Arcano"] = {
34821,
34824,
34826,
37268,
37270,
37271,
},
["Disparo Arcano"] = {
34829,
35401,
36293,
36609,
36623,
38807,
51742,
55624,
58973,
69989,
78754,
84675,
148232,
151273,
151286,
171943,
188823,
205762,
219674,
},
["Misil Arcano cargado"] = {
35012,
38941,
},
["Carga de contraataque"] = {
35035,
35039,
35781,
},
["Bomba abisal"] = {
35057,
38925,
134349,
134351,
134373,
},
["Deflagración abisal"] = {
35058,
},
["Sortija del sabio eterno"] = {
35084,
},
["Sortija del restaurador eterno"] = {
35087,
},
["Centella Arcana"] = {
35106,
37856,
165354,
165364,
},
["Carga abisal Pasivo"] = {
35150,
},
["Impulso de carga abisal"] = {
35151,
},
["Detonación abisal"] = {
35152,
},
["Escudo reflectante de magia"] = {
35158,
},
["Escudo reflectante de daño"] = {
35159,
},
["Proc de Deflagración Arcana"] = {
35187,
35191,
},
["Intoxicación Machacasangre"] = {
35240,
},
["Invocar gólem Arcano"] = {
35251,
35260,
},
["Nova Arcana"] = {
35261,
38936,
44644,
46036,
47696,
57046,
172071,
183411,
225221,
},
["Invocar ánima abisal"] = {
35285,
35286,
35287,
35288,
},
["Mirada hipnótica"] = {
35313,
160664,
160686,
},
["Distorsión temporal"] = {
35346,
52766,
80353,
145534,
173106,
244645,
342242,
397571,
428941,
},
["Estasis"] = {
369406,
369418,
369427,
370537,
370562,
370564,
},
["Falla temporal"] = {
49592,
},
["Infusión"] = {
35464,
37238,
37290,
241007,
},
["Chorro de agua"] = {
277604,
},
["Sobrecarga de energía"] = {
1235545,
1235816,
},
["Deflagración de bomba de maná"] = {
35958,
},
["Destruir"] = {
216891,
253286,
},
["Portal Socrethar"] = {
35743,
35744,
},
["Fuerza de cristal de sangre"] = {
35778,
},
["Tempestad Arcana"] = {
35845,
49366,
},
["Rompedor de hechizos"] = {
47780,
},
["Armadura de arrabio"] = {
183112,
},
["Bengala de energía"] = {
35922,
41266,
},
["Flujo de energía"] = {
35924,
35925,
74045,
401357,
401359,
},
["Carga arcana"] = {
36032,
67915,
67921,
163336,
167271,
192007,
195302,
214268,
231208,
231209,
231513,
262905,
262906,
291329,
297909,
371917,
},
["Kael explota"] = {
36092,
36354,
36373,
36375,
36376,
},
["Haz abisal puro"] = {
36198,
},
["Time Slip"] = {
36212,
},
["Haz de contención"] = {
374020,
},
["Nova de caos"] = {
179057,
190246,
222826,
292224,
344867,
},
["Proteico subdual"] = {
36288,
40449,
},
["Metamorfosis"] = {
162264,
187827,
189743,
200166,
223903,
226681,
247121,
},
["Latigazo de lengua"] = {
36399,
},
["Invocar puntas abisales"] = {
36412,
},
["Ráfagas enfocadas"] = {
36414,
38985,
220954,
},
["Mirada Arcana"] = {
36415,
38989,
220948,
},
["Invertir infusión"] = {
36442,
},
["Temblor de cámara - Magtheridon"] = {
36455,
},
["Ráfaga aleatoria"] = {
36457,
36458,
},
["Falla inestable"] = {
267071,
357260,
367656,
367657,
},
["Invocar bestia de maná"] = {
36477,
},
["Perturbación mágica"] = {
36478,
308955,
},
["Infusión de velocidad"] = {
308965,
},
["Barrera Arcana"] = {
194453,
207199,
224790,
},
["Perturbación de armadura"] = {
308972,
},
["Protección infernal"] = {
36483,
308968,
},
["Carga de energía"] = {
36506,
},
["Oleada de energía"] = {
36508,
36534,
41264,
41265,
204766,
1237725,
},
["Energía"] = {
36514,
1263873,
1263875,
1285714,
1287446,
},
["Succión de poder"] = {
51804,
1234441,
1234521,
1234522,
},
["Flujo de gravedad"] = {
36533,
},
["Greater Invis (For Fragments of Memory)"] = {
36535,
},
["Dispel Shadowmoon Infernal Invis"] = {
36544,
},
["Error de fase"] = {
36574,
},
["Tormenta de distorsión"] = {
36580,
},
["Puño cargado"] = {
36582,
36583,
254206,
},
["Disparo Arcano cargado"] = {
36608,
38808,
},
["Resistencias"] = {
36630,
},
["Aliento abisal"] = {
36631,
37634,
37672,
37734,
38467,
38468,
38523,
38524,
},
["Escudo Arcano"] = {
36640,
53813,
87251,
230941,
},
["Phase Slip Vulnerability"] = {
36650,
},
["Explosión de muerte"] = {
92490,
},
["Fuego lunar visual"] = {
36704,
},
["Descarga de energía"] = {
36716,
36717,
38828,
38829,
44342,
227457,
254192,
254195,
254198,
254199,
},
["Entereza de las Sombras"] = {
36746,
},
["Choque eléctrico"] = {
277199,
362317,
},
["Perturbación Arcana"] = {
36834,
},
["Bomba de maná"] = {
36846,
40940,
386181,
386202,
395547,
457521,
},
["Reflejo exacto"] = {
36847,
36848,
40943,
40944,
55342,
109110,
109123,
},
["Castigar"] = {
277208,
},
["Crear diamante de maná"] = {
36883,
},
["División de alma: mal"] = {
36900,
},
["Salto de relámpagos"] = {
36913,
},
["Juguete remoto"] = {
37027,
37029,
},
["Deflagración Arcana cargada"] = {
37106,
},
["Potenciar"] = {
37112,
},
["Recargar"] = {
37121,
},
["Marca de muerte"] = {
455863,
},
["Energizado"] = {
362326,
},
["Cargado"] = {
148296,
205032,
207566,
207567,
216933,
},
["Death's Door Portal State"] = {
37383,
},
["Contragolpe"] = {
69770,
},
["Golpe debilitador"] = {
277366,
},
["Eficacia"] = {
37595,
},
["Implacabilidad"] = {
126489,
250076,
362620,
},
["Nether Charge Timer"] = {
37670,
},
["Explosión de Caos"] = {
76674,
76681,
},
["Quest - Teleport: Caverns of Time"] = {
37778,
},
["Marca de guardia"] = {
38067,
},
["Deflagración inestable"] = {
220318,
},
["Explosión abisal"] = {
38265,
157769,
},
["Salpicadura de esporas"] = {
38285,
},
["Golpe de traslación"] = {
1284775,
},
["Corrientes inestables"] = {
38348,
},
["Terror de infinidad"] = {
38387,
},
["Succionar esencia"] = {
210684,
},
["Evocación mejorada"] = {
209820,
211765,
231565,
},
["Infusión abisal"] = {
38688,
},
["Chillido sónico"] = {
38496,
},
["Atracción"] = {
38540,
},
["Proc de Estigma de Escarcha"] = {
38620,
},
["Vulnerabilidad a la Escarcha"] = {
38714,
},
["Vulnerabilidad de Fuego"] = {
38715,
},
["Vulnerabilidad a la Naturaleza"] = {
38717,
},
["Cuchilla vil"] = {
418256,
418257,
},
["Invocar zancasporas"] = {
38755,
},
["Atontar"] = {
1257123,
1257755,
1262681,
1286125,
},
["Choque sónico"] = {
38797,
},
["Aliento Arcano"] = {
38866,
56272,
56279,
60072,
60903,
61079,
177767,
181443,
186247,
219029,
219032,
},
["Devorar"] = {
366190,
366191,
368464,
1217610,
1288123,
},
["Apertura Arcana"] = {
38898,
},
["Escudo centelleante"] = {
38905,
},
["Inmunidad diplomática"] = {
38916,
},
["Explosión de fuerza"] = {
203087,
220067,
343225,
},
["Inestabilidad elemental"] = {
411127,
},
["Vertex Color Blue"] = {
39662,
},
["Chispa ancestral"] = {
282622,
},
["Sombreador (negro)"] = {
39551,
},
["Luz de tormenta"] = {
39581,
},
["Lanzar guja"] = {
188667,
211813,
1222967,
1295048,
1295060,
},
["Explosión ocular"] = {
359359,
},
["Legion Ring - Charm - North 01 (Possess)"] = {
39985,
},
["Fuego demoníaco"] = {
1232640,
1232704,
},
["Marca de arponero"] = {
40084,
},
["Enfocado"] = {
50660,
},
["Campo de estasis"] = {
40307,
40835,
40951,
224487,
241678,
241679,
241683,
},
["Golpe de espíritu"] = {
61193,
},
["Marca de los Faucedraco"] = {
40346,
},
["Furia de los Faucedraco"] = {
40356,
},
["Legion Ring - Charm - North 02 (Possess)"] = {
40382,
},
["Fijado"] = {
207168,
},
["Falla de distorsión"] = {
40433,
},
["Reacción resonante"] = {
40490,
40942,
40982,
},
["Embate de caos"] = {
197599,
},
["Legion Ring - Charm - North 03 (Possess)"] = {
40523,
},
["Velocidad de nado (auto)"] = {
40596,
},
["Furia"] = {
67671,
197550,
},
["Haz Arcano"] = {
51021,
},
["Enjaulado"] = {
40695,
40696,
40697,
40698,
40699,
40700,
40701,
40702,
40703,
},
["Golpe de caos"] = {
162794,
199547,
290278,
290281,
290282,
344862,
472561,
472562,
472563,
},
["Aura centelleante: Arcano"] = {
40891,
},
["Desmaterializar armadura"] = {
40935,
},
["Cancelar Reacción resonante"] = {
40983,
},
["Cleptomanía"] = {
198100,
},
["Resonancia de las Sombras"] = {
71822,
71891,
71943,
72980,
},
["Consumir alma"] = {
1266301,
},
["Muerte"] = {
41220,
98391,
209124,
},
["Teleport Visual Only"] = {
41232,
51347,
64446,
83369,
87459,
164259,
430837,
444737,
},
["Teleport Visual"] = {
41236,
},
["Valor de combate"] = {
41261,
},
["Valentía de combate"] = {
41263,
},
["L4 Carga arcana"] = {
41349,
},
["L1 Carga arcana"] = {
41357,
},
["L5 Carga arcana"] = {
41360,
},
["Demencia"] = {
41404,
41406,
41409,
139382,
},
["Atenuar magia"] = {
41478,
},
["Regeneración de maná aumentada"] = {
41562,
41591,
41659,
41675,
41770,
41775,
41776,
},
["Fijación"] = {
275270,
},
["Brotar"] = {
42281,
},
["Energizado periódico"] = {
1233969,
},
["Poseer vehículo"] = {
42560,
},
["Disparo de cañón"] = {
283215,
},
["Estrella fugaz"] = {
224484,
366211,
366213,
420236,
420237,
424580,
1246948,
1295133,
},
["Llamas caóticas"] = {
240213,
},
["Teletransporte a El Confín Violeta"] = {
42953,
},
["Crear refrigerio"] = {
42955,
42956,
43988,
74625,
92727,
92739,
92799,
92802,
92805,
92822,
92826,
116130,
116136,
167141,
167143,
176351,
190336,
428908,
},
["Teletransporte al centro"] = {
411860,
},
["Transfigurarse"] = {
43573,
},
["Infusión de alma"] = {
317103,
317104,
},
["Vertex Color Grey"] = {
77131,
},
["Domesticar"] = {
43361,
},
["Resguardo de runa"] = {
43453,
},
["Bola de energía"] = {
137212,
},
["Inquina de Gjalerbron"] = {
43560,
},
["Vacío"] = {
43589,
},
["Arco eléctrico"] = {
227269,
227270,
251525,
},
["Montar sobre vehículo"] = {
43671,
47020,
47761,
48754,
49242,
52391,
56687,
57053,
57346,
59119,
60682,
60683,
61791,
63151,
63221,
63313,
63314,
63315,
63316,
63344,
63345,
63827,
64138,
64387,
64388,
65403,
65928,
66245,
67373,
67390,
67830,
68372,
68503,
69063,
69284,
69342,
69692,
69747,
70429,
70510,
70640,
72764,
77419,
78667,
78739,
78749,
78752,
78759,
78760,
78762,
78764,
84361,
84436,
84896,
85380,
87088,
87171,
87338,
87716,
87749,
88360,
94507,
94586,
94587,
94654,
94672,
96812,
98509,
98750,
98843,
101905,
101906,
106287,
114046,
115019,
115560,
115631,
119940,
129862,
130210,
132618,
134145,
144707,
144781,
148764,
153154,
155700,
183363,
184568,
192056,
213173,
218573,
226759,
},
["Montar sobre Speedboat"] = {
43702,
},
["Ilustrado"] = {
321387,
321388,
321390,
},
["Controles de máquina voladora"] = {
43768,
},
["¡Eres un zombi!"] = {
43869,
},
["Crear mesa de refrigerio"] = {
43987,
1284108,
},
["Vuelve al reino de los espíritus"] = {
44035,
},
["Entereza tremenda"] = {
55917,
},
["Teletransporte a: estancia de Zul'Aman"] = {
44080,
},
["Devolver a falla"] = {
44082,
},
["Puños de furia Arcana"] = {
44120,
},
["Drenar chakra"] = {
44121,
},
["Fuego"] = {
268332,
271926,
},
["Máquina voladora"] = {
415693,
},
["Gravedad cero: teletransporte al centro"] = {
44218,
},
["Realimentación de poder"] = {
44233,
47109,
},
["Balancear cuerda"] = {
44249,
},
["Buoy"] = {
44253,
},
["Esfera Arcana Pasivo"] = {
44263,
105216,
},
["Esfera Arcana"] = {
44264,
170352,
170354,
170355,
},
["Controlar trineo de perros"] = {
44309,
},
["Invocar energía pura"] = {
44322,
46154,
46159,
},
["Realimentación de energía"] = {
44328,
44335,
44339,
},
["Infusión de energía"] = {
44406,
467068,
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
133123,
140539,
145437,
146761,
159339,
163151,
166604,
170365,
178023,
178024,
178025,
178026,
180739,
183108,
189358,
194548,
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
["Campo de atenuación de magia"] = {
44475,
},
["Relámpagos viles"] = {
66528,
67888,
},
["Encantamiento de celeridad con hechizos"] = {
44604,
},
["Celeridad con hechizos"] = {
44605,
},
["Camera Shake - Med"] = {
44762,
166769,
},
["Reino espectral"] = {
44811,
44845,
44852,
46021,
},
["Explosión espectral"] = {
44866,
44869,
246442,
},
["Encapsular"] = {
45063,
45661,
45662,
45665,
},
["Erupción vil"] = {
211881,
},
["Explosión de resguardo"] = {
45012,
45076,
},
["Círculo de poder"] = {
45043,
},
["Poder ilimitado"] = {
45044,
},
["Desdén"] = {
45053,
},
["Gallina cohete"] = {
45255,
},
["Rectitud"] = {
45401,
},
["Perspicacia Arcana"] = {
45431,
},
["Volar sobre alfombra mágica"] = {
45602,
},
["Niebla de los Kvaldir"] = {
45636,
50203,
68085,
},
["Disfraz de orco Grito de Guerra"] = {
178306,
178307,
},
["Radiancia de La Fuente del Sol"] = {
45769,
},
["Escudo del Azul"] = {
45848,
47314,
},
["Camera Shake - Tremor"] = {
45849,
},
["Aliento: Celeridad"] = {
45856,
49725,
},
["Aliento: Revitalizar"] = {
45860,
},
["Misil de alma"] = {
72585,
},
["Corrosión"] = {
407806,
},
["Reflejo siniestro"] = {
45892,
},
["Clase de reflejo siniestro"] = {
45893,
},
["Golpe sangriento"] = {
240939,
},
["Maligno oscuro"] = {
45936,
},
["Capa de petróleo"] = {
45948,
52561,
},
["Tormenta astral"] = {
45959,
},
["Abrir portal"] = {
413969,
},
["Energía negativa"] = {
230329,
},
["Capa de petróleo (pequeña)"] = {
46011,
},
["Teletransporte a: Reino espectral"] = {
46019,
},
["Teletransporte a: Reino normal"] = {
46020,
},
["Furia de hechizo"] = {
46102,
},
["Descarga de energía periódica"] = {
46156,
},
["Montar sobre mamut lanudo dominante"] = {
46260,
},
["Agujero negro"] = {
62168,
62169,
169851,
172610,
1290082,
},
["Ira vengadora"] = {
46305,
},
["Prisión de Anveena"] = {
46367,
},
["Transferencia de energía"] = {
217933,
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
["Marca de asesino"] = {
46459,
},
["Teletransporte y transformación"] = {
46473,
},
["Ride Vehicle Hardcoded"] = {
161545,
178671,
178807,
},
["Romper hielo"] = {
204710,
},
["Cólera de Elune"] = {
105073,
105075,
},
["Malygos en Gelidar"] = {
46853,
},
["Portal: Upper Naxxanar (Alliance)"] = {
47278,
},
["Campo Arcano"] = {
47346,
},
["Salto Bruma de Hielo"] = {
47380,
},
["Camera Shake - Small"] = {
47533,
105196,
143583,
},
["Extraer poder"] = {
216976,
216977,
216978,
216983,
231522,
231541,
231610,
242734,
},
["Congelado"] = {
219812,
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
["Ráfaga de energía caótica"] = {
47688,
},
["Invocar ánima Arcana"] = {
47692,
},
["Corteza de cristal"] = {
47699,
},
["Congelar cristal"] = {
47700,
},
["Ráfaga de energía caótica cargada"] = {
47737,
},
["Cerrar fallas"] = {
47745,
},
["Cargar fallas"] = {
47747,
},
["Escudo de falla"] = {
47748,
},
["Pozo de gravedad"] = {
225927,
225929,
225938,
},
["Trampa Arcana"] = {
47789,
207137,
223784,
223787,
232986,
232987,
},
["Trampa arcana"] = {
47790,
235914,
235922,
1231799,
},
["Control de tanque de asedio"] = {
47917,
},
["Aturdido"] = {
1245280,
},
["Filo giratorio"] = {
1240709,
},
["Pergamino de regreso"] = {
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
["Ritual de la espada"] = {
54148,
},
["Daño"] = {
48360,
},
["Comandante de grifos de Hibergarde"] = {
48365,
},
["Disparar flecha mágica"] = {
48530,
},
["Montar sobre trituradora"] = {
48533,
60944,
},
["Cortocircuito"] = {
301158,
},
["Revolucionar"] = {
1260647,
},
["Montar caballo de Ducal"] = {
48678,
},
["Haz sanador"] = {
48775,
},
["Hate Monster (Spar Buddy)"] = {
48863,
},
["Llave de trituradora reformada"] = {
48881,
},
["Asolar"] = {
355357,
358619,
358622,
},
["Controlar tanque de vapor"] = {
49078,
},
["Montar sobre caballo de Tatjana"] = {
49138,
},
["Montar sobre cabeza explosiva con propulsión a cohete"] = {
49177,
},
["Pasajero de grifo de Hibergarde"] = {
49288,
},
["Silla de draco esmeralda"] = {
49346,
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
["Controlar perro"] = {
49428,
},
["Silla de montar de draco ámbar"] = {
49460,
},
["Silla de draco rubí"] = {
49464,
},
["Minipistola de Hibergarde"] = {
49547,
},
["Comandante de ametralladora"] = {
49584,
},
["Explosión de falla"] = {
329256,
329458,
329459,
335013,
355306,
355307,
355308,
362841,
},
["Cosmetic: Arcane Barrage Impact"] = {
49706,
},
["Runa de destrucción"] = {
175636,
175642,
175899,
204379,
204386,
},
["Carga de choque"] = {
49836,
},
["Lanza de choque"] = {
49840,
219551,
},
["d"] = {
49891,
},
["BOTM - Jungle Brew - Jungle Madness Scared"] = {
49965,
},
["Escudo de centrifugadora"] = {
50053,
},
["Vínculo de energía"] = {
50087,
50088,
352020,
352547,
},
["Extraer magia"] = {
218427,
218429,
218432,
},
["Aura de Celeridad Arcana"] = {
50182,
56827,
76591,
},
["Quemadura mágica"] = {
50198,
56860,
},
["Magia estabilizada"] = {
50275,
},
["Copia de Escudo elemental"] = {
50279,
},
["Pulverizador de fragmentos"] = {
50302,
57051,
},
["Invocar colección"] = {
50476,
50495,
50496,
},
["Zarandeo Arcano"] = {
50504,
226339,
},
["Savia poderosa"] = {
50534,
50535,
50537,
50572,
182567,
},
["Cuchilla Arcana"] = {
50573,
},
["Ruptura de maná"] = {
203704,
206749,
},
["Haz de enfoque"] = {
50658,
},
["Campo inmovilizador"] = {
50690,
},
["Carga relámpago"] = {
121689,
},
["Piel cargada"] = {
50717,
50718,
59276,
59277,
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
["Energizar núcleos"] = {
50785,
54069,
56251,
59372,
61407,
62136,
},
["Núcleo de centrifugadora pasivo"] = {
50798,
},
["Centrifuge Core Visual"] = {
50805,
},
["Espejo de sangre"] = {
264603,
},
["Atravesar"] = {
277571,
1239405,
},
["Portón de la muerte"] = {
175528,
175530,
175531,
175532,
175533,
203489,
225224,
},
["Conversión de poder"] = {
79729,
},
["Oleada titánica"] = {
50983,
},
["Mirada del tribunal"] = {
50988,
59870,
},
["Materia oscura"] = {
1256307,
1256308,
},
["Amplificar magia"] = {
51054,
59371,
70408,
},
["Deflagración Arcana potenciada"] = {
51110,
59377,
},
["Bomba de tiempo"] = {
51121,
59376,
176367,
206615,
206617,
206618,
212845,
294508,
1240097,
1240099,
},
["Detonar bomba de tiempo"] = {
51132,
},
["Cambio de plano"] = {
51162,
},
["Asalto enfurecido"] = {
51170,
},
["Descarga de Caos"] = {
77069,
116858,
156975,
163308,
196670,
205121,
211571,
213229,
215279,
216095,
},
["Poderío de hierro"] = {
51484,
},
["Descarga mística"] = {
51787,
},
["Flujo de poder"] = {
51806,
1262719,
},
["Furia de los azules"] = {
51808,
},
["Rayos y truenos"] = {
51995,
},
["Carga eléctrica temporal"] = {
52092,
},
["Runa explosiva"] = {
277625,
277626,
},
["Maestro de cañón Escarñata"] = {
52447,
},
["Supresión de regeneración de salud de vehículo JcJ"] = {
52455,
},
["Acelerar"] = {
52635,
58820,
209617,
209618,
226067,
},
["Alterar tiempo"] = {
52636,
61084,
},
["Vórtice temporal"] = {
52657,
58816,
102600,
245089,
424144,
},
["Ola Arcana"] = {
52660,
58817,
102601,
},
["Relámpago cargado"] = {
198734,
},
["Dispersar"] = {
237127,
237129,
},
["Interrogatorio"] = {
346028,
},
["Bomba de pinchos"] = {
285276,
285285,
},
["Portal: Acherus"] = {
53097,
},
["Teletransporte: Dalaran - Rasganorte"] = {
53140,
},
["Portal: Dalaran - Rasganorte"] = {
53142,
121847,
},
["Asesinato"] = {
53214,
},
["Energía inestable"] = {
116997,
227529,
227532,
242894,
295579,
295587,
295613,
350455,
365229,
365255,
1243905,
},
["Auto-oveja"] = {
53325,
},
["Niebla extintiva"] = {
53350,
},
["Festín de almas"] = {
1232310,
1237270,
},
["Invocar esfera etérea"] = {
54102,
54137,
54138,
61337,
61338,
61339,
},
["Maná bajo"] = {
227089,
227091,
},
["Invocar jugadores"] = {
54164,
},
["Salva de tromba Arcana"] = {
54202,
59483,
452438,
},
["Ride TEST Skater"] = {
54335,
},
["Ráfaga"] = {
213979,
221209,
221210,
221211,
},
["Incorpóreo"] = {
408801,
410500,
},
["Estrella de Luz"] = {
54739,
},
["Escudo sónico"] = {
125001,
},
["Espíritu purificado"] = {
54839,
},
["Succionar poder"] = {
186244,
186245,
389056,
389092,
389486,
389490,
454606,
},
["Poder succionado"] = {
71605,
71636,
1249044,
},
["Efecto de Montar rinoceronte"] = {
55527,
},
["Meca-jarly"] = {
433875,
},
["Chispazo"] = {
368430,
},
["Vórtice"] = {
55853,
56256,
56263,
56264,
56265,
56266,
61068,
61071,
61072,
61073,
61074,
61075,
207868,
207871,
208550,
208551,
214239,
},
["Tejido de hechizos"] = {
106043,
},
["Ímpetu Arcano"] = {
232062,
232063,
},
["Fe ciega"] = {
307411,
307419,
314418,
314437,
},
["Sobrecarga Arcana"] = {
88183,
110004,
138716,
},
["Rugido"] = {
1231939,
},
["Atracción Arcana"] = {
57063,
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
["Tormenta Arcana"] = {
57459,
57473,
61693,
61694,
77896,
77908,
139594,
139625,
157857,
},
["Efecto de aparición de Sistema de defensa"] = {
57886,
},
["Defense System Visual"] = {
57887,
},
["Anomalías del plano"] = {
57959,
},
["Agro de Anomalía del plano"] = {
57971,
},
["Explosión de plano"] = {
57976,
},
["Canalizar portal"] = {
58012,
202268,
},
["Destruir sello de la puerta"] = {
58040,
202708,
},
["Poder transferido"] = {
58187,
58270,
},
["Disrupción con escudo"] = {
58291,
},
["Portal a Ventormenta"] = {
412891,
467278,
},
["Exterminar"] = {
196142,
203649,
},
["Potenciación Arcana"] = {
58469,
},
["Traslación táctica"] = {
58470,
},
["Ataduras azures"] = {
58526,
},
["Salto de fase"] = {
1242414,
1242432,
},
["Rejuvenecimiento corrupto"] = {
58624,
},
["Maldición Ley"] = {
58667,
},
["Energía incontrolable"] = {
58688,
59281,
229571,
},
["Cosmetic - Azure Manashaper Channel"] = {
59069,
},
["Mordedura de maná"] = {
59105,
},
["Lazos cristalinos"] = {
59124,
},
["Destrucción de maná"] = {
59374,
},
["Distorsión bidimensional"] = {
59379,
59380,
},
["Residuo de El Nexo"] = {
59675,
},
["Residuo de oscuridad"] = {
59676,
},
["Drenado"] = {
59820,
},
["Choque de tiempo"] = {
60076,
},
["Campo humidificador de la Plaga"] = {
60082,
},
["Corriente Arcana"] = {
60181,
60204,
},
["Furia elemental"] = {
1249539,
},
["Insignia de bandido"] = {
60443,
},
["Maldición de muerte"] = {
60494,
},
["Alma de los muertos"] = {
60538,
},
["Fragor de sombra"] = {
277584,
},
["Montar en cañón de torre"] = {
60962,
},
["Montar en vehículo de Conquista del Invierno"] = {
60968,
},
["Camera Shake - Tremor (Short)"] = {
61029,
},
["Repulsión"] = {
324518,
324706,
1287986,
},
["[DND] Dalaran Intellect"] = {
61296,
},
["Zombi muere"] = {
61454,
},
["Evil Teleport Visual Only"] = {
61456,
100927,
},
["Familiar del Kirin Tor"] = {
61479,
61486,
},
["Traje de conejo"] = {
61716,
},
["Conejito del Jardín Noble"] = {
61734,
},
["¡Manacaponeado!"] = {
61834,
},
["Comprobación de logro"] = {
389036,
},
["Poder sobrecogedor"] = {
90551,
389011,
1228502,
1228506,
1228510,
},
["Alto voltaje"] = {
461248,
461524,
461525,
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
178775,
178776,
183158,
342130,
342172,
},
["Traslación mejorada"] = {
61995,
},
["Colapso"] = {
62018,
363408,
364038,
366309,
366312,
},
["Aliento petrificante"] = {
176470,
325030,
},
["Machaque rúnico"] = {
62057,
},
["Animación de resultado de prueba de fuerza"] = {
62072,
},
["Flujo de Hojabrillante"] = {
62251,
62252,
},
["Campo paralizador"] = {
62241,
63540,
},
["Escudo de runas"] = {
62274,
62277,
63489,
63967,
},
["Machaque cósmico"] = {
62301,
64598,
252634,
366689,
},
["Acelerón de velocidad"] = {
66720,
},
["Montar sobre vehículo (Scales w/ Gear)"] = {
62309,
62455,
65030,
65031,
},
["Disparo de anzuelo"] = {
62323,
},
["Aura de Disparo de anzuelo"] = {
62336,
},
["Barrera rúnica"] = {
62338,
},
["Lanza sónica"] = {
62342,
},
["Quebradizo"] = {
386746,
},
["Visualización de aura de celeridad"] = {
62398,
},
["Vacío de poder"] = {
388820,
388822,
454362,
},
["Agarrar cajón"] = {
62479,
62482,
67387,
},
["Pirita azul"] = {
62489,
68605,
},
["Lanzar barrica de pirita"] = {
62490,
},
["Montar arpón"] = {
62503,
},
["Montar sobre vehículo (Rope)"] = {
62540,
},
["Estocada"] = {
226761,
},
["Velocidad de invención"] = {
62671,
},
["Agarrar"] = {
242675,
},
["Orbe de energía"] = {
62790,
62826,
},
["Luz estelar"] = {
87854,
411018,
411019,
},
["Explosión de plasma"] = {
62997,
64529,
},
["Bomba de gravedad"] = {
235061,
},
["Tromba de láseres P3Wx2"] = {
63293,
63297,
63300,
64042,
},
["Haz ocular enfocado"] = {
63346,
63976,
},
["Ráfaga rápida"] = {
63387,
64019,
64531,
64532,
},
["Deflagración Arcana visual (masivo)"] = {
63660,
},
["Bola de plasma"] = {
63689,
64535,
65647,
65648,
},
["Barrera de vacío"] = {
263848,
},
["Teletransporte a la ilusión de Ventormenta"] = {
63989,
},
["Teletransportar a la sala principal"] = {
63992,
},
["Teletransporte a la ilusión de Cámara"] = {
63997,
},
["Teletransporte a la ilusión de Corona de Hielo"] = {
63998,
},
["Luna nueva"] = {
202767,
274281,
373253,
},
["Embestida"] = {
219345,
},
["Potenciado"] = {
137969,
365637,
377024,
},
["Chispazo de vida"] = {
64210,
},
["Explosión sobrecargada"] = {
212031,
370454,
},
["Pulso de mano"] = {
64348,
64352,
64536,
64537,
},
["Cambiar de fase"] = {
64412,
64417,
},
["Big Bang"] = {
222761,
},
["Subir al cielo"] = {
64487,
},
["Flecha rompescudo"] = {
64550,
},
["Campo magnético"] = {
64668,
},
["Prueba de fe"] = {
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
["Tromba de láseres"] = {
64766,
64769,
},
["Enojo de Elune"] = {
103919,
},
["Explosión zapadora"] = {
64875,
},
["Inspiración meteórica"] = {
65000,
},
["Matriz de defensa"] = {
348080,
348081,
354682,
354686,
448230,
},
["Desestabilización de matriz"] = {
65206,
65210,
},
["Agujero de gusano"] = {
65250,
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
["Efecto de fase de constelación"] = {
65509,
},
["Bomba de luz"] = {
65598,
},
["Sanación de luz de luna"] = {
65606,
},
["Efecto de Lluvia de estrellas"] = {
65822,
},
["Luz de luna"] = {
66164,
},
["Persecución de púas"] = {
66170,
},
["Montar sobre vehículo de Maestra de dolor"] = {
66287,
},
["Salto a mano"] = {
66342,
},
["Choque vil"] = {
66533,
},
["Pesadilla lúcida"] = {
386546,
386549,
},
["Magia desatada"] = {
93556,
204204,
},
["Salto de energía"] = {
66860,
},
["Forcecast Energy Jump"] = {
66861,
},
["Agarrar pirita"] = {
67372,
},
["Succionar espíritu"] = {
319563,
},
["Perseguido por Anub'arak"] = {
67574,
},
["Potenciando"] = {
67590,
152188,
152194,
152198,
152201,
152202,
152203,
},
["Poder esquivo"] = {
67669,
},
["Columna de llamas"] = {
77970,
77973,
},
["Cosmetic - Blue Beam Channel"] = {
67734,
},
["Volatilidad"] = {
325961,
},
["Poder volátil"] = {
1270343,
},
["Insecto polimórfico"] = {
67794,
},
["Pisoteado"] = {
289212,
},
["Anomalía"] = {
378966,
},
["Guardatormenta"] = {
68185,
},
["Teletransporte de Dan"] = {
68329,
},
["Lanzador de Astranaar"] = {
68388,
},
["Cañón de la fortaleza"] = {
68458,
},
["Salto de energía 2"] = {
68583,
},
["Forcecast Energy Jump 2"] = {
68584,
},
["Invocar carga Arcana"] = {
68601,
},
["Arcane Detonation Trigger"] = {
68606,
},
["Arcane Detonation Targetting"] = {
68612,
},
["Arcane Puzzle Credit Forcecast"] = {
68681,
},
["Montado sobre una rata"] = {
68726,
},
["Invocar ensamblaje Arcano"] = {
68990,
},
["Despellejados vivos"] = {
68995,
84560,
},
["Caos Arcano"] = {
68998,
},
["Tromba explosiva"] = {
69009,
69011,
69012,
69019,
69263,
79567,
},
["Empalado"] = {
1253879,
1265842,
1266621,
},
["Letargo"] = {
265427,
},
["Trepar por edificio"] = {
69213,
69214,
69215,
},
["¡Jerónimo!"] = {
69282,
},
["Poder nigromántico"] = {
69347,
69753,
},
["Montar sobre catapulta de los Renegados"] = {
69434,
},
["Tirar lanza"] = {
215195,
},
["Evocation (Visual Only)"] = {
69659,
377714,
},
["Magia desencadenada"] = {
69762,
},
["Halls of Reflection Targeting"] = {
69843,
},
["Ride Vehicle [TEST]"] = {
69870,
},
["Luminosidad"] = {
453445,
},
["Teletransporte a nave enemiga"] = {
70104,
},
["Escalofrío penetrante"] = {
370898,
381773,
431145,
},
["Señal de Escarcha"] = {
92307,
},
["Sacudida mística"] = {
70127,
70128,
},
["Vínculo oscuro"] = {
139358,
},
["Lanza empaladora"] = {
71443,
},
["Llevar barril"] = {
70350,
},
["Polimorfia: araña"] = {
70410,
72106,
},
["Teletransportar jugadores en puesta a cero"] = {
70446,
71284,
},
["Kaja'Cola"] = {
70483,
165334,
},
["Estado onírico"] = {
424248,
450346,
},
["Teletransporte al Trono Helado"] = {
202645,
205923,
},
["Duro aterrizaje"] = {
156537,
},
["Montar sobre raptor nombrado"] = {
70925,
},
["Forcecast Ride Named Raptor"] = {
70926,
},
["Mordedura vampírica"] = {
71837,
},
["Desertor de calabozos"] = {
71041,
144075,
},
["Vacío de maná"] = {
388863,
388866,
388868,
},
["Sombras enjambradoras"] = {
71861,
},
["Tiempo de descanso de calabozo"] = {
71328,
},
["Pacto de los Caído Oscuro"] = {
71336,
},
["Ira helada"] = {
71401,
71541,
},
["Descarga de sangre crepuscular"] = {
71446,
71818,
341878,
},
["Salpicadura de descarga de sangre"] = {
71447,
341877,
},
["Escudo de éter"] = {
71463,
},
["Oleada divina"] = {
71464,
71465,
},
["Ráfaga de éter"] = {
71468,
},
["Tajo delirante"] = {
72261,
},
["Remolino de descarga de sangre"] = {
71899,
},
["Deflagración de veneno"] = {
97516,
},
["Pesadilla de caos"] = {
357349,
},
["Copiar daño"] = {
130211,
},
["Visual de portal pesadilla"] = {
76714,
},
["Inestable"] = {
244638,
},
["Vínculo de sangre"] = {
355761,
357347,
359395,
359420,
359421,
359422,
},
["Twilight Bloodbolt Visual"] = {
72313,
},
["Teletransportar jugadores en victoria"] = {
72340,
186426,
},
["Alucinación"] = {
72343,
72344,
},
["Desde la plataforma de observación"] = {
72388,
},
["Sabio forjado con Escarcha"] = {
72416,
},
["Conocimiento escalofriante"] = {
72418,
},
["Portal: Dalaran"] = {
135253,
},
["Montar en máquina voladora de Trenzado"] = {
73573,
},
["Intimidado"] = {
328434,
},
["Polvo estelar"] = {
102173,
225390,
},
["Maestría"] = {
165824,
},
["Velo del cielo"] = {
74133,
74372,
74373,
79370,
},
["Lluvia astral"] = {
74134,
74135,
74365,
74366,
74370,
74371,
},
["Supernova"] = {
74136,
74137,
76670,
157980,
226739,
372373,
1232986,
},
["Perturbación elemental"] = {
74208,
},
["Llamada celestial"] = {
74355,
74362,
74364,
},
["Haz de agua"] = {
367557,
368149,
368172,
368308,
},
["Marca enervante"] = {
74502,
74505,
},
["Poderío succionado"] = {
74507,
},
["Ola repelente"] = {
74509,
},
["Explosión Crepuscular"] = {
74533,
},
["Aletas hidrodinámicas"] = {
74546,
},
["Explosión enorme"] = {
365680,
365681,
365682,
369184,
369268,
},
["Subyugar"] = {
151697,
212773,
},
["Choque estelar"] = {
74791,
},
["Estatua instantánea"] = {
75731,
},
["[DND] Bat Transform"] = {
74929,
},
["[DND] Tiger Transform"] = {
74931,
},
["Climb Tree Seat 01"] = {
74940,
},
["Inspiración"] = {
313388,
343591,
358837,
361950,
},
["Bajar"] = {
377135,
426657,
},
["Invocar trol temible"] = {
74992,
},
["Invocar trol temible 2"] = {
75006,
},
["Marioneta de Zalazane"] = {
75018,
},
["Efecto de entrada de Bwonsamdi"] = {
75028,
},
["Escudo de Zalazane"] = {
75099,
75223,
75497,
},
["Restos de Zalazane"] = {
75105,
},
["[DND] Travel Transform"] = {
75216,
},
["Pisotón retumbante"] = {
360213,
},
["Montar sobre tiburón"] = {
75282,
},
["Sack Ride Shark"] = {
75406,
},
["Creador tiburón de montar"] = {
75408,
},
["Ascender"] = {
218204,
},
["Cadenas de tragedia"] = {
75437,
75464,
95302,
95311,
},
["Descender"] = {
218107,
},
["Crepúsculo perforador"] = {
75456,
75458,
},
["Vivacidad escamosa"] = {
75477,
75480,
},
["Golpe de ascendiente"] = {
342957,
},
["Expiación divina"] = {
75592,
},
["Ruina desmoronada"] = {
75609,
},
["Actitud Omega"] = {
75622,
},
["Drenar esencia"] = {
320861,
},
["Monta en el tigre balancín"] = {
75648,
},
["Tajo en arco"] = {
233018,
235916,
},
["Olvido"] = {
368962,
368963,
368964,
1249077,
},
["Florecer"] = {
373628,
413544,
413547,
413617,
},
["Herida ardiente"] = {
346278,
391191,
1222970,
},
["Canal de prueba"] = {
145757,
},
["Distorsión Arcana"] = {
76340,
79446,
163289,
},
["Mack Ride Samir"] = {
76346,
},
["Tajo Arcano"] = {
76392,
206641,
},
["Maldición de la prole azur"] = {
76394,
},
["Ráfaga estática"] = {
408476,
},
["Portal: Hyjal"] = {
76597,
},
["Explosión azur"] = {
76620,
403601,
},
["Crear cara retorcida"] = {
76626,
},
["Quemadura de Caos"] = {
76684,
77128,
},
["Semilla de Caos"] = {
76874,
},
["Prisión antimagia"] = {
76903,
},
["Reino del Caos"] = {
77030,
77061,
77213,
},
["Pies calientes"] = {
393004,
},
["¡Prepararse para el lanzamiento!"] = {
77424,
},
["Atado"] = {
1226440,
},
["Marca de los Magram"] = {
77567,
},
["Void Infusion Visual"] = {
77591,
77592,
},
["Portal de Caos"] = {
77607,
},
["Comandante del hipogrifo de Thal'darah"] = {
77630,
},
["Montar hipogrifo de Thal'darah"] = {
77648,
},
["Impulso de sónar"] = {
77675,
},
["Explosión agostadora"] = {
412560,
},
["Resolución incumplida"] = {
77843,
},
["Subir en vagón Krom'gar"] = {
77848,
},
["Mordisqueador oculto"] = {
78392,
},
["Detener"] = {
348003,
},
["Oleada de estrellas"] = {
78674,
98994,
98995,
99118,
123330,
162627,
164087,
197626,
213797,
292659,
1236640,
1236917,
1264677,
1271222,
},
["Rayo solar"] = {
420231,
420235,
421936,
422955,
},
["Forma fantasmal"] = {
78703,
78837,
},
["Formación de zepelín 7"] = {
78806,
},
["Escudo de púas de elementium"] = {
78835,
78859,
94660,
95333,
95334,
95336,
},
["Torrente"] = {
368453,
},
["Concentración"] = {
106644,
110072,
},
["Escudo de energía"] = {
79050,
},
["Ride Camera"] = {
79365,
},
["Perlatar"] = {
79409,
},
["Perlatado"] = {
79410,
},
["Poderío de los Kvaldir"] = {
79507,
},
["Inspección"] = {
248712,
333717,
},
["Bioluminiscencia"] = {
79558,
},
["Barrera"] = {
300531,
},
["Generador de poder"] = {
79624,
79626,
79628,
79629,
470071,
470072,
470073,
470074,
470075,
},
["Aniquilador Arcano"] = {
79710,
},
["Localizar"] = {
79719,
208197,
},
["Poder transformado"] = {
79735,
},
["Ráfaga arcana"] = {
79868,
234254,
250171,
252608,
303657,
303672,
384271,
384272,
401092,
412488,
},
["Erupción de magma"] = {
359051,
},
["Desplazamiento temporal"] = {
299139,
383031,
411023,
418085,
418086,
418091,
},
["Muerte instantánea"] = {
233218,
},
["Poder robado"] = {
241010,
},
["Vanguard Ride Vehicle"] = {
80632,
},
["Rayo de luna"] = {
82109,
},
["Suspensión hiperacelerada"] = {
80848,
},
["Fragmentos de cristal"] = {
216990,
},
["Dirigible de paseo Malallave"] = {
80949,
},
["Carga atronadora"] = {
316499,
316503,
},
["Emborronar"] = {
177566,
},
["Retórica"] = {
81427,
},
["Ride Camera - Seat 2"] = {
81617,
84687,
98709,
},
["Fractura"] = {
385331,
},
["Ride Camera - Seat 3"] = {
81824,
84780,
98707,
},
["Ride Submarine Chase Vehicle"] = {
81849,
},
["Seat 2"] = {
81927,
},
["Ride Submarine Chase Vehicle - Seat 2"] = {
81952,
},
["Vertex Color Black (100%)"] = {
82047,
},
["Rezo de la diosa luna"] = {
82169,
88813,
1270773,
},
["Respuesta de Elune"] = {
1270774,
},
["Ride Vehicle - Seat 2 - From Generic Reverse Cast"] = {
82316,
},
["Ride Camera - Seat 4"] = {
82582,
94066,
},
["Ride Vehicle (Kraken vs Neptulon)"] = {
82584,
},
["Biplano de la Liga de Expedicionarios"] = {
82609,
},
["¡Abordar draco!"] = {
82779,
93807,
},
["Fulgor"] = {
374563,
},
["Campo de invisibilidad"] = {
82820,
84348,
},
["Montar sobre globo de rescate a cohete"] = {
82842,
},
["Teletransporte 2"] = {
82916,
},
["Bombardeo"] = {
360391,
},
["Montar sobre tentáculo"] = {
82996,
83040,
},
["Ride Vehicle (Kraken vs Neptulon) HORDE"] = {
83039,
},
["Velocidad de nado 65"] = {
83159,
},
["Seat 3"] = {
83376,
},
["Seat 4"] = {
83379,
},
["Dilatación temporal"] = {
357170,
},
["Boca del ettin"] = {
83907,
},
["Montar sobre gárgola"] = {
84006,
},
["Forcecast Ride Gargoyle"] = {
84007,
},
["Ride Bunny - Seat 2"] = {
84275,
},
["Resurrección oscura"] = {
332697,
},
["Ride Vehicle - Seat 4"] = {
84319,
},
["Ride Vehicle - Seat 5"] = {
84336,
},
["Grilletes Arcanos"] = {
399025,
452448,
452451,
},
["Azotar hasta hacer puré"] = {
84447,
},
["Adhesión estática"] = {
351960,
},
["Retorcer fase"] = {
84737,
84838,
},
["Ride Vehicle - Seat 1 - From Generic Reverse Cast"] = {
84683,
},
["Montar sobre vehículo de Tol Barad"] = {
84754,
},
["Dardo paralizador"] = {
277409,
},
["Desguarnecer"] = {
359282,
},
["Tromba de artillería"] = {
364373,
},
["Machaque de gravedad"] = {
84952,
},
["Llamada del cielo"] = {
90750,
90755,
},
["Arrastracorrientes"] = {
87742,
236457,
},
["Oleada de conquista"] = {
85022,
92216,
92220,
99717,
99748,
102439,
105135,
126707,
182059,
182068,
190026,
},
["Oleada de victoria"] = {
85032,
99721,
99746,
102432,
105139,
126700,
182062,
182069,
190025,
},
["Teletransporte a Vashj'ir"] = {
85040,
},
["Watcher Ride Bunny"] = {
85160,
},
["Ride Watcher - Foot Seat"] = {
85286,
},
["Despedazar alma"] = {
1218617,
1218619,
1218620,
},
["Descontaminación"] = {
86106,
},
["Abrir"] = {
1231763,
},
["Dimensión Crepuscular"] = {
93553,
},
["Fusion Core Trample"] = {
86422,
},
["Mirada carmesí"] = {
86572,
},
["Misiles cristalinos"] = {
86798,
86799,
},
["Energía salvaje"] = {
86800,
232017,
232023,
389007,
},
["Campo de repulsión"] = {
166892,
},
["Resguardo contra hechizos"] = {
86817,
},
["Invocar arañita"] = {
98895,
},
["Envuelto"] = {
205900,
212229,
212230,
},
["Invocar loboides"] = {
87223,
87224,
},
["Invocar a Craneomuerte"] = {
87225,
},
["Expulsión Arcana"] = {
87249,
},
["Luchando por respirar"] = {
87294,
87295,
},
["Poder estelar"] = {
202942,
},
["Estrella en colapso"] = {
350799,
353635,
1221150,
1221162,
1221167,
1221171,
1223194,
1227702,
1233103,
1233104,
1271343,
1319061,
1319066,
},
["Ride Vehicle Seat 3 - JSB"] = {
87782,
},
["TDDC 2: Ride Vehicle - Seat 8"] = {
87783,
},
["TDDC 2: Eject Passenger 8"] = {
87811,
},
["TDDC 3: Ride Vehicle - Seat 5 (BE)"] = {
87830,
},
["TDDC 3: Ride Vehicle - Seat 5 (NE)"] = {
87847,
},
["TDDC 3: Ride Vehicle - Seat 5 (Human)"] = {
87848,
},
["TDDC 3: Ride Vehicle - Seat 5 (Orc)"] = {
87849,
},
["Fuego Arcano"] = {
88007,
},
["Golpe de estasis"] = {
88178,
},
["Puños imbuidos Arcanos"] = {
88204,
},
["Montar sobre patán"] = {
88277,
},
["Teletransporte a: Tol Barad"] = {
88342,
88344,
},
["Portal: Tol Barad"] = {
88345,
88346,
121860,
121861,
},
["Cura de la Naturaleza"] = {
173406,
},
["Cosechar"] = {
345447,
364319,
},
["Uldum - Siphon Stars"] = {
89317,
},
["Rayo repelente de demonios"] = {
89348,
},
["Bien armado"] = {
383257,
},
["Amplificador Arcano"] = {
89354,
140036,
},
["Desenmascarado"] = {
89425,
},
["Disparo cargado"] = {
269099,
269100,
269429,
},
["Drenado de poder"] = {
241009,
362205,
},
["Radiante"] = {
414307,
},
["Zona de ira"] = {
90385,
90932,
},
["Golpe lunar"] = {
90435,
90437,
237632,
241105,
282487,
292673,
292700,
},
["Repulsión Arcana"] = {
90709,
392075,
},
["Filos ardientes"] = {
1245654,
},
["Prismático"] = {
163686,
},
["Descubrir debilidad"] = {
107988,
109742,
109744,
},
["Mejorar magia"] = {
91624,
},
["Generador de poder sobrecargado"] = {
91857,
91858,
},
["Retorno Arcano"] = {
91879,
},
["Escudo del Convocador"] = {
92001,
},
["Excéntrico"] = {
92002,
},
["Caparazón endurecido"] = {
1232738,
1279185,
1280163,
},
["Explosión de vida"] = {
92402,
},
["Haz de muerte"] = {
134223,
134233,
136172,
136173,
},
["Bomba de sónar"] = {
92553,
},
["Volver a empezar"] = {
243865,
},
["Visual de Eclipse (Lunar)"] = {
93431,
},
["Arenas del tiempo"] = {
1247642,
1247667,
1247668,
1247699,
1254697,
},
["Montar sobre caravana de Sullah"] = {
93649,
},
["Dolor atroz"] = {
365126,
},
["Ride Vehicle - Wellson Boat Quest"] = {
94354,
},
["Life Blast [INTERNAL ONLY]"] = {
94471,
},
["Ride Vehicle - Seat 6"] = {
95240,
},
["Purga Arcana"] = {
95393,
},
["Purga Arcana: pulso de amenaza"] = {
95394,
105169,
},
["Ride Vehicle - Seat 7"] = {
95396,
},
["Disparo"] = {
282674,
283260,
307744,
366406,
},
["Mezcla inestable"] = {
1246605,
},
["Ride Vehicle vashj'ir HORDE"] = {
95820,
},
["Ride Vehicle WITH WATER BREATHING"] = {
95830,
},
["Relámpagos embotellados"] = {
277660,
},
["Palabras abrasadoras"] = {
235008,
},
["Venganza de espíritu"] = {
115549,
},
["Ojos de serpiente"] = {
141967,
},
["Mundo de los espíritus"] = {
96689,
98861,
},
["Summoned Entrance Effect"] = {
96705,
},
["Combustión Tiki"] = {
96859,
96861,
},
["Fuego enfocado"] = {
96882,
97213,
},
["Inclinar la balanza"] = {
370553,
},
["Fuego de Zanzili"] = {
96916,
},
["Hender falla"] = {
97320,
},
["Llamar espíritu"] = {
97152,
},
["Punto muerto"] = {
97170,
97600,
101360,
296094,
299882,
299883,
},
["Reunir la bandada"] = {
135587,
135590,
},
["Montar sobre kóbold avaricioso"] = {
97418,
},
["Ride Vehicle - Seat 2"] = {
97641,
},
["Ride Vehicle - Seat 3"] = {
97656,
133312,
},
["Núcleo inestable"] = {
360334,
360458,
369404,
1231250,
1231251,
1231252,
},
["Arcane Explosion Visual (Large)"] = {
98122,
},
["Haz crepuscular"] = {
98138,
},
["Twilight Beam - Left Front"] = {
98165,
},
["Twilight Beam - Right Front"] = {
98166,
},
["Twilight Beam - Rear"] = {
98167,
},
["Lluvia de meteoritos"] = {
214553,
214560,
214561,
214564,
214565,
1264126,
1264129,
},
["Canción tranquila"] = {
99109,
},
["Crepúsculo retorcido"] = {
99483,
},
["Vinculación Arcana"] = {
99295,
},
["Destrozar puerta"] = {
99302,
},
["Esencia del Vuelo Azul"] = {
214653,
},
["Prisión crepuscular"] = {
99561,
},
["Reflejo de la Luna"] = {
99619,
},
["Llama de hechizo"] = {
99807,
134235,
},
["Reflujo mágico"] = {
99819,
},
["Máximo poder"] = {
207972,
207973,
207974,
207975,
207976,
207977,
},
["Invocar arruinador"] = {
100053,
},
["Animado"] = {
100322,
},
["Invocar Pozas de la Luna"] = {
100637,
100639,
},
["Invocar vórtice"] = {
208554,
},
["Cólera de Tarecgosa"] = {
101085,
},
["Leer sentado"] = {
101059,
},
["Tranquilizándose"] = {
219090,
},
["El códice de Xerrath"] = {
101508,
},
["Cerrando el portal"] = {
374408,
},
["Retroceder en el tiempo"] = {
101591,
213220,
},
["Instantánea temporal"] = {
101592,
},
["Luz de luna violenta"] = {
101632,
},
["Bomba de distorsión"] = {
101984,
},
["Teletransporte al Santuario de Dragones Azul"] = {
102126,
},
["Picaluna"] = {
102149,
102150,
102151,
102152,
},
["Ojos de la diosa"] = {
102181,
102605,
102606,
},
["Mirada penetrante de Elune"] = {
102182,
102183,
},
["Descarga lunar"] = {
102193,
171336,
1261700,
1263137,
},
["Lágrimas de Elune"] = {
102241,
102242,
102243,
102244,
},
["Brillo de Elune"] = {
102258,
102259,
},
["Bestia trémula"] = {
102280,
},
["Vehículo de montar del Anillo de la Tierra"] = {
102322,
},
["Vehículo de montar de Thrall"] = {
102323,
},
["Bendición del Vuelo Bronce"] = {
102364,
412830,
},
["Explosión temporal"] = {
102381,
177092,
257645,
393031,
395023,
418202,
436696,
},
["Luz de luna oscura"] = {
102414,
474658,
},
["Guía de la Luna"] = {
102472,
},
["Teletransporte a la entrada"] = {
102564,
213344,
412024,
},
["Aliento infinito"] = {
102569,
216134,
216137,
347149,
350134,
351081,
354548,
412835,
414280,
},
["Teletransporte al Santuario de Dragones Rubí"] = {
102579,
},
["Desatar"] = {
339346,
343415,
},
["Elusión de la serpiente"] = {
102741,
},
["Maestría de vivacidad"] = {
102742,
},
["Celeridad de la mangosta"] = {
102744,
},
["Descarga de jade"] = {
103554,
},
["Tortura de jade"] = {
103555,
},
["Explosión purificadora"] = {
323195,
389443,
454605,
},
["Magigolpe"] = {
143431,
145563,
},
["Teletransportarse al Santuario de Dragones Negro"] = {
103868,
},
["Aguas de la Eternidad"] = {
103952,
103954,
},
["Disparo lunar"] = {
104214,
104313,
104688,
423924,
},
["Lanza oscura"] = {
327481,
},
["Lanzar estrella"] = {
137139,
},
["Inversión de jade"] = {
104681,
},
["Fragmento de alma"] = {
1231086,
},
["Teletransporte al Santuario de Dragones Esmeralda"] = {
104761,
},
["Teletransporte al Santuario de Dragones Bronce"] = {
104764,
},
["Arco de Magigolpe"] = {
104822,
105523,
105524,
},
["Meditar"] = {
130088,
},
["Tromba de misiles Arcanos"] = {
105066,
105068,
},
["Mano de Elune"] = {
109546,
},
["Esfera Arcana Pasivo Periódico"] = {
105217,
},
["Reata de ranchero"] = {
105402,
},
["Quest - Teleport: Caverns of Time (LFD Compatible)"] = {
105394,
},
["Estado zen"] = {
105501,
},
["Salto temporal"] = {
385384,
404977,
},
["Tiempo robado"] = {
377510,
377511,
406543,
},
["Zona temporal"] = {
376333,
455344,
},
["Presencia de Nozdormu"] = {
411076,
411079,
},
["Fuente de magia"] = {
105903,
106048,
106050,
109346,
109347,
1289630,
},
["Ultraxion Normal Realm Cosmetic Cancel"] = {
105928,
},
["Ultraxion Normal Realm Cosmetic"] = {
105929,
},
["Presencia de Kalecgos"] = {
106026,
106029,
},
["Tejehechizos"] = {
106039,
},
["Tejer hechizos"] = {
106040,
},
["Teletransportar a todos a nave de guerra"] = {
106051,
},
["Teletransportar a uno al lomo de Alamuerte"] = {
106054,
},
["Teletransportar a todos a La Vorágine"] = {
106058,
110758,
},
["Teletransportar a todos a la base del Reposo del Dragón"] = {
106092,
},
["Teletransportar a todos a la Cima del Reposo del Dragón"] = {
106093,
},
["Teletransportar a uno al Ojo de la Eternidad"] = {
106094,
},
["Oscuridad amenazante"] = {
277578,
277580,
},
["Rezón"] = {
106561,
},
["Reventar burbuja"] = {
411643,
},
["Producto de la duda"] = {
106937,
},
["1Marcio's Test Spell [DNL]"] = {
107520,
},
["Teleport Players - Courtyard Portal 1"] = {
107686,
},
["Teleport Players - Courtyard Portal 2"] = {
107687,
},
["Teleport Players - Courtyard Portal 3"] = {
107688,
},
["Teleport Players - Courtyard Boss"] = {
107689,
},
["Teletransportar jugadores al palacio de Azshara"] = {
107690,
},
["Teleport Players - Well of Eternity"] = {
107691,
109885,
},
["Aniquilación Arcana"] = {
107865,
},
["Teletransportar jugadores a Entrada del Patio"] = {
107934,
},
["Teletransportar jugadores a Alto de Azshara"] = {
107979,
},
["Justo a tiempo"] = {
368412,
368415,
368435,
428802,
},
["Teletransportar a uno a la base del Reposo del Dragón"] = {
108202,
},
["Teletransportar a uno a nave de guerra"] = {
108263,
},
["Teletransportar a uno a La Vorágine"] = {
108449,
110658,
},
["Desesperación"] = {
202866,
},
["Teleport to PTR Encounter"] = {
108498,
108500,
},
["Alterar el tiempo"] = {
108978,
110909,
127140,
342245,
342246,
342247,
348245,
371159,
397318,
397319,
397320,
397321,
397322,
397323,
1219545,
1231066,
},
["Disparo vinculante"] = {
117526,
117553,
},
["Ruido de motor"] = {
109654,
},
["Teleport Single - To Wyrmrest Summit"] = {
109835,
},
["Arma Arcana imbuida"] = {
109886,
},
["Assassin's Sight Cosmetic"] = {
109936,
109937,
},
["¡Fuera!"] = {
134772,
},
["Teleport Players - Courtyard Portal 1 Fixed"] = {
110083,
},
["Teleport Players - Courtyard Portal 2 Fixed"] = {
110084,
},
["Teleport Players - Courtyard Portal 3 Fixed"] = {
110085,
},
["Teleport Players - Courtyard Boss Fixed"] = {
110086,
},
["Teleport Players - Azshara's Palace Fixed"] = {
110087,
},
["Teleport Players - Well of Eternity Fixed"] = {
110088,
},
["Teleport Players - Courtyard Entrance Fixed"] = {
110089,
},
["Teleport Players - Azshara's Overlook Fixed"] = {
110090,
},
["Andanada"] = {
268246,
268260,
288211,
288212,
288218,
290881,
1239486,
1239488,
},
["Portal a la Cima Kun-Lai"] = {
111194,
},
["Revivir guardián"] = {
111242,
},
["Conjurar portal"] = {
400905,
},
["Ritual de purificación"] = {
111690,
},
["Apariciones"] = {
112060,
},
["Tromba espiritual"] = {
125622,
},
["Extinción"] = {
1238773,
},
["Presencia amenazadora"] = {
328205,
},
["Orbe de Poder"] = {
141681,
},
["Calabozo Arcano"] = {
113119,
},
["Ancestral Brewmaster Cosmetic"] = {
113124,
114955,
},
["Disipación"] = {
207108,
209360,
214369,
227379,
232896,
233167,
323438,
1286963,
},
["Mente acelerada"] = {
113682,
},
["Torbellino de ilusión"] = {
113775,
},
["Destello cegador"] = {
113866,
},
["Sacudida"] = {
216755,
},
["Rapidez maravillosa"] = {
114061,
114062,
},
["Montar yak"] = {
114065,
114793,
305782,
},
["Carga potente"] = {
225101,
},
["Estudiando"] = {
114159,
},
["Ride Vehicle Seat 1"] = {
114186,
},
["Beneficio de poder de ataque"] = {
114716,
},
["Beneficio de poder con hechizos"] = {
114717,
},
["Tempestad abisal"] = {
114923,
114954,
114956,
},
["Enfocar energía"] = {
304951,
},
["Montar sobre Raigonn"] = {
115022,
115023,
115085,
},
["Sparkles Visual"] = {
115088,
},
["Esfera aterrorizadora Pasivo"] = {
115187,
},
["En guardia"] = {
1253255,
},
["Alma expulsada"] = {
1225199,
},
["Bengala de maná"] = {
115394,
218449,
},
["Señorita Fanny"] = {
115605,
},
["Auntie Stormstout Cosmetic"] = {
115618,
},
["Descarga vil"] = {
1242355,
},
["Barrera anuladora"] = {
115811,
115817,
115856,
120472,
163134,
},
["Sobrecarga de cobalto"] = {
115840,
},
["Cruzar"] = {
216094,
216108,
},
["Cobalto viviente"] = {
116199,
},
["Explosión de mina de cobalto"] = {
116281,
},
["Angustia"] = {
202443,
202446,
},
["Velocidad Arcana"] = {
116365,
116939,
},
["Conducto de energía"] = {
116661,
},
["Canalización"] = {
303076,
},
["Cascada de energía"] = {
119722,
},
["Escudo succionador"] = {
117716,
},
["Masa crítica"] = {
201668,
},
["Límite de la realidad"] = {
131498,
},
["Fragmento de cristal de jade"] = {
117702,
},
["Drenaje de energía"] = {
181500,
181502,
181503,
212103,
},
["Reforzado"] = {
157252,
},
["Flujo de estabilidad"] = {
117912,
},
["Aniquilación total"] = {
117914,
129711,
132232,
},
["Arco de energía"] = {
117944,
117945,
},
["Circuito cerrado"] = {
117949,
},
["Aliento celestial"] = {
117960,
124947,
},
["Descargar"] = {
118299,
223579,
1278010,
},
["Prestidigitación"] = {
295108,
},
["Inversión: Resonancia Arcana"] = {
118194,
},
["Energía radiante"] = {
118313,
122741,
352386,
352394,
},
["Escudo mogu"] = {
121242,
},
["Escapar de garras"] = {
118400,
},
["Trampa de seda"] = {
1226721,
},
["Descarga de espíritu"] = {
136509,
151253,
},
["Descarga oscura"] = {
317956,
},
["Meteorito vil"] = {
187121,
1322286,
1322288,
1322290,
},
["Giant Cave Bat Cosmetic"] = {
119319,
},
["Asedio"] = {
333176,
1227331,
1227384,
1227472,
},
["Bengala del Shadopan"] = {
119432,
},
["Escudo de protección"] = {
119661,
},
["Tempestad"] = {
1241106,
},
["Antiguo portal: Dalaran"] = {
121848,
221237,
228508,
},
["Tromba"] = {
173300,
364375,
},
["Trampa de derribo"] = {
137744,
},
["Amplificación"] = {
236628,
},
["Tromba de cañón"] = {
257540,
257583,
257585,
280673,
280674,
280679,
},
["Escorbuto"] = {
141962,
},
["Explosión inestable"] = {
376982,
},
["Aceleración"] = {
198923,
198924,
296086,
385368,
},
["Plano de la muerte"] = {
140833,
},
["Prontitud de los eremitas"] = {
122714,
},
["Portal: Cuartel del Shadopan"] = {
122717,
138818,
},
["Portal: Shan'ze Dao"] = {
122726,
},
["Descarga inestable"] = {
1285388,
1285446,
},
["Salvaguarda"] = {
1251390,
1251392,
1285978,
},
["Tormenta celestial"] = {
138637,
1234752,
},
["Robo de poder"] = {
382126,
1237293,
1237298,
},
["Desestabilizar"] = {
157657,
163466,
352886,
359688,
372632,
408805,
},
["Cielo nocturno"] = {
123318,
},
["Ride Vehicle (Front Right Leg)"] = {
123430,
},
["Ride Vehicle (Front Left Leg)"] = {
123431,
},
["Ride Vehicle (Back Left Leg)"] = {
123432,
},
["Ride Vehicle (Back Right Leg)"] = {
123433,
},
["Test"] = {
123456,
182000,
258652,
},
["Semilla de la duda"] = {
324001,
},
["Descarga de fuerza"] = {
125011,
211012,
},
["Ofrenda de ámbar"] = {
125021,
},
["Libranza de dispersión"] = {
125274,
},
["Apresurar"] = {
377500,
},
["Señal de ámbar"] = {
125502,
},
["Asolamiento Arcano"] = {
125645,
},
["The Mariner's Revenge"] = {
125750,
},
["Berrido de caos"] = {
243011,
387547,
},
["Caparazón protector"] = {
219060,
},
["Runa de poder mogu"] = {
145458,
255476,
},
["Golpe aplastante"] = {
317985,
335531,
336447,
},
["Depredación"] = {
126476,
},
["Páginas arrastradas por el viento"] = {
126483,
},
["Listo para atacar"] = {
126513,
},
["Disparo doble"] = {
325232,
},
["Invocar a familiar arcano"] = {
161986,
},
["Prontitud"] = {
1231608,
},
["Teleport (DNT)"] = {
371236,
372178,
373674,
411438,
418635,
438699,
},
["Magia reclamada"] = {
126936,
126940,
},
["Toque de Nalak'sha"] = {
126966,
},
["Energía cruda"] = {
126973,
},
["Palos de Dolor"] = {
127262,
},
["Magia birlada"] = {
127281,
},
["Poderío imparable"] = {
127299,
},
["Anomalía catastrófica"] = {
127341,
132256,
},
["Zarcillos de energía enredadores"] = {
127362,
},
["Magia antigua"] = {
127466,
},
["Eco"] = {
364343,
364446,
384092,
},
["Destino compartido"] = {
387471,
1226842,
},
["Ancestral Brewmaster Cosmetic (Male Pandaren)"] = {
127600,
},
["Reacción violenta"] = {
403845,
},
["Guardia"] = {
1328705,
},
["Repeler"] = {
435265,
435291,
435294,
435297,
1256558,
1257615,
1319824,
},
["Trampa de runas"] = {
139798,
},
["Meditando"] = {
130084,
131604,
131769,
},
["Add Counter"] = {
130090,
},
["Remove Add Counter"] = {
130094,
},
["Portal: Poblado Almíbar"] = {
130696,
},
["Portal: Aldea Zarpa'don"] = {
130702,
},
["Senda del Dragón de Jade"] = {
131204,
},
["Senda de la Cerveza Negra"] = {
131205,
},
["Senda del Shadopan"] = {
131206,
},
["Senda del Rey Mogu"] = {
131222,
},
["Senda del Sol Poniente"] = {
131225,
},
["Senda del Buey Negro"] = {
131228,
},
["Senda de la Mitra Escarlata"] = {
131229,
},
["Senda del Filo Escarlata"] = {
131231,
},
["Senda del Nigromante"] = {
131232,
},
["Senda del contendiente"] = {
131245,
131246,
131247,
131248,
131249,
131250,
131251,
131252,
131253,
},
["Tormenta vil"] = {
242985,
},
["Saltar al muro"] = {
131496,
131497,
},
["Gracia del viento"] = {
414607,
414609,
414610,
414614,
414615,
},
["Impulso del viento"] = {
132019,
235021,
},
["Energías desestabilizadoras"] = {
132222,
},
["Desestabilizado"] = {
1219731,
},
["Desintegración"] = {
132275,
166002,
231257,
250443,
352833,
1248123,
1251649,
},
["Inversión: Choque Arcano"] = {
132294,
},
["Portal: Valle de la Flor Eterna"] = {
132620,
132622,
132624,
132626,
},
["Teletransporte a: Valle de la Flor Eterna"] = {
132621,
132627,
},
["Orbe de sanación"] = {
141688,
},
["Reinicio de tiempos de reutilización"] = {
132953,
134001,
138997,
138998,
417703,
},
["¡Zot!"] = {
133038,
},
["Trampa de estasis"] = {
326271,
326272,
326274,
326275,
326302,
326303,
342920,
362857,
362882,
362883,
362884,
362885,
362894,
362895,
363687,
364993,
365006,
365014,
403570,
},
["Ráfaga de disparos"] = {
133059,
},
["Vínculo de salud descuidado"] = {
133304,
},
["Atrapado"] = {
204195,
346027,
},
["Rayo destrozador fotoplásmico"] = {
133357,
133361,
},
["Descombobumorfador megafantástico"] = {
133362,
},
["Poder mogu"] = {
138013,
138017,
},
["Competencia exquisita"] = {
133630,
},
["¡Fatalidad!"] = {
219642,
226243,
},
["Haz de desintegración"] = {
1236979,
},
["Cabalgar sobre la tormenta"] = {
134048,
},
["Salvaje"] = {
137753,
},
["Mina de maná Atracasol"] = {
134181,
},
["Falla de alma"] = {
134208,
},
["Flujo de maná"] = {
134212,
},
["Death Beam Visual"] = {
134238,
136217,
},
["Plumas"] = {
166772,
166773,
176730,
},
["Dolor de ojo"] = {
134755,
140502,
196306,
},
["Campo temporal: Ralentizar"] = {
134858,
},
["Teletransporte a: casa de Bort"] = {
134917,
},
["Zona muerta"] = {
135147,
137226,
137227,
137228,
137229,
137231,
137232,
159952,
},
["Zona muerta: izquierda"] = {
135199,
},
["Disparo encantado"] = {
135220,
138781,
},
["Zona muerta: derecha"] = {
135223,
},
["Zona muerta: atrás"] = {
135225,
159723,
},
["Embestida con vara"] = {
135271,
},
["Zona muerta: delante"] = {
135361,
},
["Mal aliento"] = {
253679,
},
["Cuerpo reforjado"] = {
135529,
},
["Alma reforjada"] = {
135531,
},
["Mente reforjada"] = {
135532,
},
["Inevitabilidad"] = {
253021,
},
["Vista Arcana"] = {
227080,
},
["Escrutinio"] = {
136102,
},
["Detonar espíritu"] = {
136486,
},
["Torturar espíritu"] = {
136506,
140433,
},
["Tromba cósmica"] = {
136752,
1263393,
1263632,
},
["Muerte del dios mole"] = {
136755,
},
["Embelesar vociferador de cielos"] = {
136810,
},
["Deflagración de moco"] = {
193938,
},
["Cambio de alma"] = {
136947,
},
["Estrella aplastante"] = {
137129,
408310,
468981,
},
["Centinela"] = {
450387,
},
["Interrumpir"] = {
183752,
218903,
},
["Tempus Repit"] = {
137590,
},
["¡Sobrecarga!"] = {
213896,
},
["Vómito Arcano"] = {
137743,
},
["Magia acuciante"] = {
137746,
},
["Explosión enfocada"] = {
204468,
204471,
204483,
209932,
},
["Trampa de Bola de Fuego"] = {
138001,
},
["Anular magia"] = {
138004,
176476,
},
["Disipar trampa"] = {
138005,
},
["Teletransporte a: Isla del Trueno"] = {
138021,
138023,
},
["Baldosa activa"] = {
138076,
},
["Ánima inestable"] = {
338730,
338783,
},
["Ánima desatada"] = {
323011,
323060,
327274,
327275,
},
["Vertex Color Gray (100%)"] = {
138394,
},
["Intercambio de materia"] = {
138609,
138613,
138615,
138618,
},
["Capturar"] = {
451517,
451519,
},
["Fuente de ánima"] = {
328472,
},
["Poderoso"] = {
1249169,
},
["Anvil Click Dummy"] = {
138805,
},
["Aliento de llama vil"] = {
1216512,
},
["Teletransporte a: Cuartel del Shadopan"] = {
138815,
},
["Oleada de trueno"] = {
138834,
},
["Strike Anvil Cosmetic"] = {
138875,
},
["Ruina"] = {
434635,
434636,
},
["Descarga de ruina"] = {
179101,
},
["Dagas mentales"] = {
139107,
},
["Reoriginación"] = {
139117,
139120,
139121,
},
["Genialidad"] = {
139133,
},
["Recolección de reliquias"] = {
139267,
},
["Campo de fuerza"] = {
360403,
360404,
367354,
367356,
},
["Portal: El Alto Violeta"] = {
139429,
},
["Portal: Promontorio Buscalba"] = {
139434,
},
["Tormenta de meteoritos"] = {
139443,
139447,
},
["Teletransporte a Za'Tual"] = {
139553,
139984,
},
["Teletransporte al Rayo de los Mares"] = {
139554,
},
["Teletransporte a El Patio de los Huesos"] = {
139556,
139987,
},
["Teletransporte al Viajero Carmesí"] = {
139557,
},
["Atracción de tormenta"] = {
139683,
139923,
},
["Escudo de misiles"] = {
139718,
},
["Embate Arcano"] = {
139724,
139862,
139863,
139864,
139887,
139898,
167279,
},
["Ira de Megaera"] = {
139820,
139821,
},
["Energía latente"] = {
1239675,
},
["Golpe cósmico"] = {
139791,
364902,
},
["Teletransportar a todos a Profundidades"] = {
139852,
},
["Seleccionado: Intercambio de materia"] = {
139919,
},
["Oscuridad sobrecogedora"] = {
139964,
},
["Invocar sha parasitante"] = {
139990,
},
["Difusión"] = {
139991,
139992,
139993,
139994,
},
["Haz cargado"] = {
140018,
},
["Activar todos los yunques"] = {
140027,
},
["Visual de Amplificador Arcano"] = {
140028,
},
["Malfunctioning Arcane Amplifier Visual"] = {
140039,
},
["Amplificador Arcano estropeado"] = {
140045,
},
["Teletransporte a Malandanza"] = {
140099,
140756,
},
["Activar yunque aleatorio"] = {
140111,
},
["Púa abisal"] = {
140178,
211476,
246091,
246092,
},
["Bridge Event"] = {
140186,
},
["Activar yunque más cercano"] = {
140343,
},
["Tajo lunar"] = {
140346,
},
["Desactivar todos los yunques"] = {
140350,
140545,
},
["Flema vil"] = {
1214545,
},
["Cese"] = {
140513,
},
["Cease Teleport"] = {
140512,
},
["Veneno encantado"] = {
140541,
223101,
},
["Desaparecer"] = {
209026,
},
["Ojo de titán"] = {
140748,
140750,
},
["Artefacto de jarrón"] = {
141163,
},
["Libro artefacto"] = {
141166,
},
["Pergamino artefacto"] = {
141169,
},
["Cajón de artefactos"] = {
141194,
},
["Artifact Pickup - Normal (Visual Only)"] = {
141227,
},
["Artifact Pickup - Combo Bonus (Visual Only)"] = {
141289,
},
["Apaleo salvaje"] = {
240547,
409128,
},
["Marca negra"] = {
142037,
},
["Cursed Pirate Visuals"] = {
142114,
},
["Montar en balancín"] = {
142347,
},
["Pulso"] = {
194880,
214893,
215263,
357243,
357253,
357254,
},
["Haz de estasis"] = {
356031,
},
["Abyssal Hellfire Color Override"] = {
143325,
},
["Asador"] = {
143429,
},
["Traslación inestable"] = {
243245,
385082,
395730,
},
["Disminuir"] = {
143666,
215891,
},
["Erradicar"] = {
224943,
1225826,
1225827,
1226033,
1239524,
1245726,
1279200,
},
["Across the Dunes: Taxi - Begin Ride"] = {
144022,
},
["Sanación calculada"] = {
144111,
149553,
},
["Embate poderoso"] = {
277648,
},
["Explosión de torreta"] = {
1223179,
},
["Encarcelar"] = {
1233620,
1234547,
},
["Lágrimas de Dienteluna"] = {
144579,
},
["Maldición de Dienteluna"] = {
144590,
},
["Colmillos de la luna"] = {
144700,
},
["Absorber energía"] = {
182835,
},
["Poder creciente"] = {
1238266,
},
["Dienteluna"] = {
213645,
},
["Magia prohibida"] = {
145230,
145240,
},
["Campo temporal: Celeridad"] = {
145293,
},
["Cría de bronce"] = {
145319,
},
["Favor de Exurotus"] = {
145342,
},
["Anomalía temporal"] = {
198156,
210805,
373861,
373862,
383243,
395555,
407617,
410608,
},
["Carga Arcana"] = {
145433,
},
["Armadura de mago"] = {
145442,
164309,
},
["Tormenta de vanguardia"] = {
145767,
145771,
},
["Deteriorar"] = {
145999,
1226272,
},
["Mente expandida"] = {
146046,
1243557,
},
["Inseguridad"] = {
322818,
},
["Mordisco de Yu'lon"] = {
146218,
},
["Cruel"] = {
146293,
},
["Maestro celestial"] = {
146312,
},
["Impaciente"] = {
146497,
},
["Aniquilación"] = {
201427,
201428,
207631,
227518,
340807,
},
["Falla en derrumbe"] = {
210688,
},
["Mod Damage Done 100%"] = {
147617,
},
["Bloqueo temporal"] = {
147813,
203957,
417866,
},
["Activando"] = {
355419,
355676,
},
["Visiones extravagantes"] = {
148897,
},
["Poder tóxico"] = {
148906,
},
["Marca de salvación"] = {
148908,
},
["Marcado"] = {
156225,
},
["Camera Shake - Huge"] = {
150209,
},
["Blink"] = {
240081,
},
["Salva caótica"] = {
150441,
},
["Fragmento de vacío"] = {
150749,
151075,
151077,
},
["Sobrecrecimiento"] = {
359945,
},
["Hacha espiritual"] = {
151312,
151323,
},
["Campo de supresión"] = {
151581,
151582,
151638,
161306,
161328,
161330,
161331,
161345,
161358,
162588,
162595,
347359,
1269283,
1269286,
1282950,
1298991,
},
["Teletransporte a: Minas de escoria machacasangre"] = {
169762,
},
["Luz sanadora"] = {
152453,
},
["Magnavacío"] = {
152752,
},
["Montura vinculada"] = {
152936,
152957,
},
["Agonía mortal"] = {
1232221,
},
["Zona Arcana"] = {
153199,
},
["Event Controller Stack Wave 0"] = {
153796,
165332,
},
["Event Controller Stack Wave 1"] = {
153836,
165343,
},
["Ping Frostwolves"] = {
153911,
},
["Montar base de cañón Hierro bruno"] = {
154071,
},
["Haz"] = {
173303,
173304,
221153,
},
["Furia radiante"] = {
299093,
},
["Montar pezuña de roca"] = {
154389,
},
["Montar madre jabalí"] = {
154465,
},
["Biosporas"] = {
154611,
},
["Martillo de celador"] = {
154773,
154775,
154852,
},
["Segar"] = {
1223840,
1225823,
1226019,
1261679,
},
["Rayo debilitante"] = {
364030,
369983,
},
["Armando"] = {
348524,
},
["Target Vehicle"] = {
155702,
},
["Arcano potenciado"] = {
155911,
177603,
},
["Pensamientos fluidos"] = {
156150,
},
["Encontrar bestia"] = {
156190,
},
["Cólera Arcana"] = {
156234,
156238,
156239,
},
["Resonancia destructiva"] = {
156673,
159200,
174106,
174116,
},
["Invocar aberración Arcana"] = {
156471,
},
["Estrella de la oscuridad"] = {
1225452,
},
["Montar gargantúa pálido"] = {
156540,
},
["Rebosar"] = {
156802,
224321,
224323,
},
["Toque de caos"] = {
156967,
156968,
169028,
174754,
},
["Ola de caos"] = {
157002,
177288,
177289,
},
["Descarga caótica"] = {
157240,
407399,
},
["Reverberaciones"] = {
431615,
},
["Carga desplazadora"] = {
157254,
},
["Despertar piedra única"] = {
157278,
158025,
},
["Nova de fuerza"] = {
157316,
157327,
157349,
157353,
203090,
203139,
},
["Nova de fuerza: Replicación"] = {
157357,
164240,
178416,
},
["Descargas Arcanas"] = {
157505,
157506,
157507,
157508,
169614,
169615,
},
["Dominar la Tierra"] = {
157548,
},
["¡Detectado!"] = {
401087,
1277033,
},
["Activar Runa de desplazamiento"] = {
157819,
},
["Alivio de Ango'rosh"] = {
157864,
157865,
},
["Invocación"] = {
221219,
221220,
},
["Montar rompebestias"] = {
158184,
},
["Cobarde"] = {
158263,
194958,
},
["Preparado"] = {
367965,
368074,
},
["Camera Shake 1"] = {
158270,
},
["Camera Shake 2"] = {
158274,
},
["Camera Shake 3"] = {
158275,
},
["Ambient Camera Shakes"] = {
158279,
},
["Explosión cristalina"] = {
158444,
243689,
432364,
},
["Marca del caos"] = {
158605,
158609,
},
["Grillete"] = {
158619,
},
["Orbe de Caos"] = {
158648,
},
["Entidad colapsadora"] = {
158703,
158705,
},
["Entropía"] = {
1261684,
},
["Giro de la sombra"] = {
159145,
},
["Ciclón Arcano"] = {
159163,
167004,
},
["Asalto acelerado"] = {
159515,
},
["Olas explosivas"] = {
221235,
249403,
},
["Camino del Machacasangre"] = {
159895,
},
["Camino de la Proa de hierro"] = {
159896,
},
["Camino del Vigilante"] = {
159897,
},
["Camino de los Cielos"] = {
159898,
},
["Camino de la Media Luna"] = {
159899,
},
["Camino del Riel oscuro"] = {
159900,
},
["Camino del Verdeante"] = {
159901,
},
["Camino de la Montaña ardiente"] = {
159902,
},
["Campaña del Señor de la Guerra"] = {
159907,
159908,
159909,
159910,
159911,
159912,
159913,
159914,
},
["Rayo del Vacío"] = {
473728,
1213649,
1214595,
1242157,
1249001,
},
["Carrera Ley"] = {
160230,
160234,
},
["Desplazamiento ocular"] = {
160252,
160258,
},
["Poder Ley"] = {
160267,
},
["Replicar"] = {
160324,
160341,
178406,
178407,
},
["Vórtice Arcano"] = {
163321,
},
["Pulso impactante"] = {
160367,
178418,
},
["Larry Test Polymorph Ancient"] = {
160396,
},
["Vientos de la nada"] = {
160452,
},
["Larry Test Polymorph Portal"] = {
160660,
},
["Energía cáustica"] = {
161242,
},
["Vulnerabilidad"] = {
383891,
},
["Corrosión rápida"] = {
160818,
},
["Avizor Arcano"] = {
193933,
},
["Fisura arcana"] = {
161096,
388537,
388545,
388546,
388653,
454314,
},
["Marca de anulación"] = {
161252,
172886,
},
["Luz de la Verdad"] = {
335059,
},
["Energía rebosante"] = {
161574,
161576,
161612,
163471,
173029,
},
["Portal"] = {
161722,
161727,
162394,
162395,
162659,
162792,
162793,
162797,
163554,
163560,
163562,
163563,
163564,
163565,
163624,
163625,
163639,
163640,
172474,
172477,
172479,
172482,
172485,
172486,
177791,
177792,
177793,
177795,
177796,
303469,
312176,
343140,
471271,
1227727,
1235241,
},
["Expulsar magia: Arcana"] = {
162186,
162397,
162398,
},
["Poder geoda"] = {
169281,
172062,
},
["Aniquilación astral"] = {
162599,
},
["Pureza lunar"] = {
282773,
282774,
},
["Mota de la montaña"] = {
176974,
},
["No'losh Spawn Cosmetics"] = {
162677,
},
["Arcana salvaje"] = {
162679,
162686,
162688,
},
["Imbuir arma"] = {
327332,
327403,
327404,
},
["Fragmento Arcano"] = {
163359,
163360,
163365,
163382,
166192,
166194,
166195,
166196,
},
["Volatilidad arcana"] = {
163372,
163374,
163378,
166199,
166200,
166201,
166202,
},
["Poder dominante"] = {
163472,
},
["Abandonar poder"] = {
163517,
},
["Golpe salvaje"] = {
277593,
},
["Teletransporte de la Alianza"] = {
163627,
},
["Polvo brillante"] = {
163706,
},
["Disparo brillante"] = {
163710,
},
["Cólera Arcana: Desplazamiento"] = {
163988,
},
["Cólera Arcana: Fortificación"] = {
163989,
},
["Cólera Arcana: Replicación"] = {
163990,
},
["Marcado: Desplazamiento"] = {
164004,
},
["Marcado: Fortificación"] = {
164005,
},
["Marcado: Replicación"] = {
164006,
},
["Marca del caos: Desplazamiento"] = {
164176,
},
["Marca del caos: Fortificación"] = {
164178,
},
["Marca del caos: Replicación"] = {
164191,
},
["Sudario ilusorio"] = {
164226,
},
["Nova de fuerza: Desplazamiento"] = {
164232,
},
["Nova de fuerza: Fortificación"] = {
164235,
},
["Invocar Aberración Arcana desplazada"] = {
164299,
},
["Invocar Aberración Arcana reforzada"] = {
164301,
},
["Invocar una Aberración Arcana replicando"] = {
164303,
},
["Colapsar portal"] = {
164541,
},
["Collapse Portal Force Cast"] = {
164555,
},
["Desintegración electromagnética"] = {
164594,
164596,
},
["Golpe vil"] = {
239276,
},
["Anomalía Arcana"] = {
165414,
1225330,
1225332,
1225563,
1225586,
},
["Larry Test Polymorph Turret"] = {
165444,
},
["Versatilidad"] = {
165833,
},
["Égida Arcana"] = {
165667,
214089,
},
["Terreno inestable"] = {
211750,
},
["Activar"] = {
1229425,
},
["Montar sobre vehículo (juguete de la fortaleza)"] = {
166052,
},
["Radiancia cegadora"] = {
166138,
},
["Equilibrio"] = {
264351,
264352,
264353,
},
["Fuerza Arcana"] = {
166289,
175848,
227045,
227046,
},
["Bombardeo Arcano"] = {
166397,
166398,
166399,
166404,
200248,
216349,
216350,
216351,
219536,
},
["Evolución parasitaria: arcano"] = {
166469,
},
["Afinidad arcana"] = {
166477,
429540,
},
["Falla demoníaca"] = {
214631,
},
["Flor Arcana"] = {
166751,
},
["Torrente abisal"] = {
166797,
},
["Demonio interno"] = {
390137,
},
["Inestabilidad arcana"] = {
166872,
},
["Rayo psicológico"] = {
167286,
},
["Espada exarca"] = {
166978,
},
["Azote arcano"] = {
167186,
387067,
422813,
},
["Herida arcana"] = {
167200,
225857,
},
["Montar a la Madre de linaje devastadora"] = {
167307,
},
["Passive Uber DoT"] = {
167347,
},
["Interacción de cristal del Vacío"] = {
167462,
},
["De hierro"] = {
167513,
167515,
167524,
},
["Hender"] = {
1235554,
},
["Golpe Resonante"] = {
167616,
},
["Cadena de arrastre"] = {
167882,
},
["Alma rota"] = {
340786,
},
["Revitalización"] = {
358954,
368910,
397363,
},
["Pared arcana"] = {
168089,
168098,
168099,
},
["Quest - Mage Portal Explosion Part 2"] = {
168529,
},
["Fuerza destructiva"] = {
168770,
175061,
},
["Portal: Escudo de Tormenta"] = {
168900,
176246,
176247,
},
["Larry prueba la polimorfia saberon"] = {
168949,
},
["Prisión de tiempo"] = {
169235,
},
["Portal: lanza de guerra"] = {
169294,
176243,
176244,
},
["Explosión de rompedor de asedio"] = {
288372,
288374,
288379,
288380,
},
["Devorar esencia"] = {
198251,
367428,
},
["Teletransporte: Muelles de Hierro"] = {
169763,
},
["Teletransporte: Auchindoun"] = {
169764,
},
["Teletransporte: Trecho Celestial"] = {
169765,
},
["Teletransporte: Depósito Riel Siniestro"] = {
169766,
},
["Teletransporte: Puesto de avanzada de Crecimiento Excesivo"] = {
169767,
},
["Teletransporte: Cementerios de Sombraluna"] = {
169768,
396131,
},
["Teletransporte: Cumbre de Roca Negra superior"] = {
169769,
},
["Teletransporte: Gran Magullador"] = {
169770,
},
["Teletransporte: Fundición de Roca Negra"] = {
169771,
},
["Descarga Arcana de Oru'kai"] = {
170212,
},
["Aura temporal de Oru'kai"] = {
170213,
},
["Desertor de mascotas"] = {
170616,
},
["Explosión abisal ígnea"] = {
171030,
},
["Prisión Arcana"] = {
171368,
171369,
171370,
174850,
179809,
},
["Media luna"] = {
171592,
},
["Leyendo"] = {
215272,
215278,
},
["Disfraz de babosa"] = {
172003,
},
["Disfraz de necrófago"] = {
172008,
},
["Disfraz de abominación"] = {
172010,
},
["Disfraz de geist"] = {
172015,
},
["Disfraz de araña"] = {
172020,
},
["Ráfaga cristalina"] = {
172077,
172108,
172109,
},
["Salva de maná"] = {
172111,
172112,
1245611,
1245612,
1245615,
1245618,
},
["Manejar Rylakinator-3000 Marea Oscura"] = {
172326,
},
["Vientos furiosos"] = {
221204,
},
["Manejar controles del cañón"] = {
172340,
},
["Esterilizar"] = {
208501,
214583,
},
["Montar estrella de hierro"] = {
283274,
},
["Carga desatada"] = {
1231691,
},
["Portal: Talador"] = {
173163,
},
["¡Zap!"] = {
247424,
},
["Descarga volátil"] = {
277511,
},
["Derribo en el ring"] = {
173500,
174144,
},
["Alineación celestial"] = {
194223,
383410,
390381,
},
["Marca de centinela"] = {
173641,
},
["MACHAQUE DE ROLKOR"] = {
173834,
},
["Cristal de runa: Arcano"] = {
173948,
173955,
},
["Cristal de runa: Almas"] = {
173989,
},
["Zona de neutralización"] = {
359410,
},
["Cristal de runa: Nova Arcana"] = {
174019,
},
["Aura de dominancia"] = {
174128,
},
["Nova vil"] = {
474240,
},
["Fuente abisal"] = {
174434,
174437,
},
["Visual de solo Trascendencia de teletransporte"] = {
174542,
},
["Daño Arcano"] = {
174576,
},
["Invocar arma fantasmal"] = {
174608,
},
["Esferas Arcanas"] = {
174755,
174756,
},
["Garra negra de Sethe"] = {
174822,
},
["Collar de diente de garn"] = {
174823,
},
["Tempestad inestable"] = {
174976,
174981,
},
["Arma encantada"] = {
175007,
},
["Laceración Arcana"] = {
175270,
},
["Supresión arqueada"] = {
175279,
},
["Alivio Arcano"] = {
175535,
},
["¡Quemados!"] = {
175602,
},
["Flecha Arcana"] = {
175641,
399033,
417699,
},
["Runa de desintegración"] = {
175648,
175654,
1236711,
},
["Ira demoníaca"] = {
474197,
},
["Golpe triple"] = {
413487,
413489,
},
["Arenas punzantes"] = {
176119,
176461,
177462,
},
["Teletransporte: Lanza de guerra"] = {
176242,
},
["Teletransporte: Escudo de Tormenta"] = {
176248,
},
["Fin del tiempo"] = {
176439,
},
["Un parpadeo en el tiempo"] = {
176459,
},
["Ondas en el tiempo"] = {
176464,
},
["Supernova Arcana"] = {
176642,
},
["Atracción abisal"] = {
176646,
176647,
176684,
},
["Campo de energía"] = {
176778,
},
["Campo de dolor"] = {
176784,
},
["Portal: Ashran"] = {
176792,
},
["Cólera celestial"] = {
1256894,
},
["Locura de Chispobang"] = {
176903,
},
["Brazalete de Bajheric"] = {
176912,
},
["Hibisco espinoso Sempibrote"] = {
176914,
},
["Acertijo perpetuo de Pajeet-Nov"] = {
176917,
},
["Estatua de elekk de bronce"] = {
176928,
},
["Colmillo formidable"] = {
176935,
},
["Reliquia de sangre formidable"] = {
176937,
},
["Vasija de fatalidad formidable"] = {
176939,
},
["Orbe de putrefacción formidable"] = {
176941,
},
["Incensario de fe formidable"] = {
176943,
},
["Champiñón viviente inmaculado"] = {
176978,
},
["Corazón de la Furia"] = {
176980,
},
["Ídolo Corazón de piedra"] = {
176982,
},
["Medallón del Agente Corazón Negro"] = {
176984,
},
["Trofeo de espinazo de dragón carnoso"] = {
177035,
},
["Destino equilibrado"] = {
177038,
},
["Latido de Tectus"] = {
177040,
},
["Espíritus gritones"] = {
177042,
},
["Alma aullante"] = {
177046,
},
["Ojo contemplativo"] = {
177053,
},
["Alto horno"] = {
177056,
},
["Iiiiic iiiiiic"] = {
177060,
},
["Detonando"] = {
177070,
},
["Vertiendo escoria"] = {
177083,
},
["Vapor de limpieza"] = {
177087,
},
["Arremetidas con martillo"] = {
177099,
},
["¡Grietas!"] = {
177103,
},
["Incandescencia del Archimago"] = {
177159,
177160,
177161,
},
["Incandescencia mayor del Archimago"] = {
177172,
177175,
177176,
},
["Pisotón de tiempo"] = {
177179,
},
["Defensora Sha'tari"] = {
177193,
177194,
},
["Marca del rebanacabezas"] = {
177203,
},
["Tejido de almas"] = {
1219037,
1219040,
1219052,
1219053,
1239988,
},
["Camera Shake - Large"] = {
177317,
},
["Disfraz de soldado de infantería de Kor'kron"] = {
177656,
177657,
},
["Energía abisal"] = {
178468,
224154,
224155,
},
["Invocar armamento arcano"] = {
178582,
},
["Retirada arcana"] = {
178590,
178591,
},
["Aura debilitadora"] = {
178596,
},
["Teletransporte cambiante"] = {
178769,
},
["Almas destrozadas"] = {
1227619,
},
["Ride Vehicle [DNT]"] = {
354239,
355216,
},
["Resguardo radiante"] = {
179005,
179015,
},
["Runa de prontitud"] = {
179092,
179093,
388334,
388335,
},
["Giro con guja"] = {
179225,
},
["Falla de maná"] = {
179500,
235903,
235904,
235905,
},
["Buscar magia"] = {
179751,
},
["Cañón de puerto de control"] = {
179666,
},
["Afluencia arcana"] = {
179678,
},
["Inmunidad vil: magia"] = {
179752,
},
["Rayo de maná concentrado"] = {
179818,
},
["Extractor de maná"] = {
179996,
},
["Bóveda de teletransporte"] = {
180029,
},
["Absorber maná"] = {
230218,
},
["Larry Test Polymorph Dreadlord"] = {
180427,
},
["Azote de Legión"] = {
180707,
},
["Traición"] = {
457030,
},
["Larry Test Polymorph High Arakkoa Warrior"] = {
180772,
},
["Tromba vil"] = {
192991,
211052,
211053,
222703,
222707,
258925,
258926,
},
["Energía liberada"] = {
180908,
180909,
},
["Falla de línea ley"] = {
224762,
},
["Fase Traslación"] = {
181138,
},
["Arenas inestables"] = {
393043,
},
["Luz guía"] = {
294219,
},
["Salto inestable"] = {
181378,
181379,
181380,
},
["Colmillo de maná"] = {
181383,
209515,
209516,
},
["Exceso de maná"] = {
181438,
181439,
},
["Toque resonador"] = {
181442,
},
["Tempestad lunar"] = {
181445,
181446,
181449,
298992,
298993,
},
["Núcleo expuesto"] = {
181479,
219104,
269898,
269899,
360409,
360412,
367224,
1224760,
1246761,
},
["¡Encantamiento glorioso!"] = {
181551,
},
["Buscador vil"] = {
434404,
438973,
},
["Larry Test Polymorph - Iskar - Outcast"] = {
181762,
},
["Orbe inestable"] = {
303118,
303132,
},
["Ataque de llamarada vil"] = {
182051,
182997,
184247,
190161,
},
["Maldito"] = {
1283470,
1283474,
},
["Llamada de la Legión"] = {
1237707,
1249771,
},
["Mordedura arcana"] = {
182566,
232971,
},
["Desaparición periódica de objetos del juego"] = {
182641,
469130,
470622,
},
["Consumir magia"] = {
278326,
338834,
1277738,
1295135,
},
["Efecto de desaparición de objetos del juego"] = {
182669,
402892,
470621,
},
["Iluminar"] = {
182756,
},
["Extraer maná"] = {
182837,
},
["Mirada arcana"] = {
182894,
},
["Duras lecciones"] = {
182952,
},
["Disciplina estricta"] = {
182960,
},
["Encarcelamiento vil"] = {
226382,
},
["Armaduras para magos"] = {
183079,
},
["Arcanum de fuerza"] = {
183098,
183099,
},
["Vigor de Augur"] = {
183120,
},
["Teletransporte: Dalaran"] = {
251162,
},
["Protección Arcana"] = {
183409,
197868,
},
["Mod de daño infligido -25%"] = {
183467,
},
["Poder irritante"] = {
183497,
},
["Tónico misterioso y burbujeante"] = {
183503,
},
["Larry Test Polymorph Fel Siege Cannon"] = {
183530,
},
["Condenado"] = {
224234,
},
["Maestro del ataque 9000"] = {
183621,
},
["Estrellas fugaces"] = {
202497,
1272339,
1282909,
1283436,
},
["Antimateria"] = {
364904,
1243702,
1243704,
},
["Sello de la Estrella de la oscuridad"] = {
183924,
},
["Semblante de tiranía"] = {
183926,
},
["Vuelo de Anzu"] = {
183931,
},
["Arremetidas voraces"] = {
183941,
},
["Explosión de pesadilla"] = {
277588,
},
["Energía residual"] = {
298220,
},
["Fuego lunar primigenio"] = {
184196,
},
["Lluvia de estrellas primigenia"] = {
184207,
},
["Espada del caos"] = {
184236,
},
["Espejo ardiente"] = {
184271,
184272,
184273,
184274,
},
["Consumir espíritu"] = {
1226303,
1226306,
1226355,
1226436,
1248698,
1248699,
1248701,
},
["Coerción"] = {
348096,
},
["Alma inestable"] = {
201521,
},
["Marca del Rastreador"] = {
184969,
},
["Disparo arcano"] = {
185358,
255644,
295320,
400069,
459844,
},
["Detector de vehículo de Cadenas de desesperación"] = {
185516,
},
["Presencia impresionante"] = {
185541,
185544,
185610,
},
["Erupción violenta"] = {
405383,
407507,
},
["Disipar Cadenas de desesperación"] = {
185624,
},
["Golpe de barrido"] = {
221354,
221356,
352674,
},
["Estornudo arcano"] = {
185755,
},
["Machaque de maná"] = {
185761,
},
["Maná imbuido"] = {
185765,
},
["Hambre de maná"] = {
185863,
185864,
},
["Sed de maná"] = {
185868,
},
["Aliento de Senegos"] = {
186071,
186074,
186078,
186120,
},
["Campeón de Senegos"] = {
186083,
},
["Hipercarga"] = {
186229,
},
["Chirrido furioso"] = {
186332,
311810,
},
["Explosión de fase"] = {
186458,
346480,
},
["Lanzagujas"] = {
186495,
},
["Detonar carga"] = {
186513,
203706,
241984,
},
["Disparo de balista"] = {
1266387,
},
["Llamas de Argus"] = {
253097,
},
["Caos abrumador"] = {
187204,
},
["Energía chisporroteante"] = {
246224,
},
["Teletransporte: Ciudadela del Fuego Infernal"] = {
187328,
},
["Teletransporte: Jungla Tanaan (Alianza)"] = {
187329,
},
["Teletransporte: Jungla Tanaan (Horda)"] = {
187330,
},
["Arrasar Espectro"] = {
187334,
},
["Tromba de caos"] = {
187394,
387985,
1230298,
},
["Caos vil"] = {
187436,
},
["Explosión"] = {
233015,
360176,
360177,
366566,
1248453,
},
["Rescate"] = {
235185,
},
["Maalus"] = {
187620,
187623,
187626,
},
["Nithramus"] = {
187616,
187625,
},
["Thorasus"] = {
187619,
187624,
},
["Sanctus"] = {
187617,
187720,
},
["Etheralus"] = {
187618,
187805,
},
["Ascensión de Aegwynn"] = {
187677,
},
["NLC Fight Pacing Tester"] = {
187712,
},
["Llama caótica"] = {
187773,
},
["Caída lenta."] = {
219572,
},
["Colapso catastrófico"] = {
337337,
},
["Rebote arcano"] = {
196028,
210817,
1223801,
},
["Misil hada"] = {
188046,
},
["Gracia mortal"] = {
188091,
},
["Acometida vil"] = {
192611,
223107,
290323,
290332,
394564,
418625,
1223076,
1223080,
},
["Quebrantador de voluntades"] = {
1264367,
},
["Teletransporte al Bastión Almavil"] = {
210920,
},
["Tortura"] = {
1283029,
},
["Tormenta espectral"] = {
189726,
},
["Retirada vengativa"] = {
218205,
},
["Montar vehículo"] = {
207433,
227140,
227274,
229435,
232721,
248547,
268394,
292243,
300024,
300820,
328161,
330654,
332758,
333706,
333968,
335272,
335880,
344851,
346805,
356815,
365854,
365902,
365910,
371056,
387931,
400594,
415472,
422195,
430390,
436078,
459291,
1231054,
1232799,
1233892,
1236204,
1270680,
1287915,
1299045,
},
["Disfraz de gárgola"] = {
191210,
},
["Disfraz de nerubiano"] = {
191211,
},
["Disfraz de ente"] = {
191208,
},
["Explosión de energía arcana"] = {
191343,
},
["Atracción gravitacional"] = {
205984,
214167,
214335,
},
["Resplandecer"] = {
191738,
212653,
228524,
236645,
1294067,
},
["Almas turbulentas"] = {
192032,
},
["Tornado místico"] = {
192675,
304172,
304175,
304176,
},
["Doble golpe"] = {
413473,
413474,
},
["Teletransporte: Fortaleza Escudo de Tormenta (Zona JcJ)"] = {
193626,
},
["Teletransporte: Puesto de avanzada de Lanza de Guerra (Zona JcJ)"] = {
193627,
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
["Égida de Aggramar"] = {
194043,
},
["Teletransporte: Salón del Guardián"] = {
214991,
216920,
},
["Teletransporte: Vendedores JcJ de Escudo de tormenta"] = {
193807,
},
["Teletransporte: Vendedores JcJ de Lanza de guerra"] = {
193808,
},
["Golpe de Caos"] = {
222031,
},
["Pozas de moco"] = {
193942,
194006,
},
["7.0 Stalker's Mark Special Loot - JPCH"] = {
194028,
},
["Gravedad"] = {
213038,
213039,
213040,
},
["Guadaña cósmica"] = {
194216,
194218,
},
["Fragmentar"] = {
362056,
},
["Expurgar"] = {
244994,
245525,
},
["Trampa de energía"] = {
194845,
194848,
194863,
194867,
},
["Ruta del deber de Ashran"] = {
194961,
},
["Trampa vil"] = {
235959,
},
["Contramedida"] = {
1298988,
},
["Larry prueba la polimorfia de joya azul"] = {
195257,
},
["Energía de la Fuente de la Noche"] = {
195362,
214572,
},
["Runa rota"] = {
195474,
228391,
},
["Teletransporte a hielo"] = {
195549,
},
["Invoca un portal de mago"] = {
195555,
},
["Cuarentena"] = {
195791,
195804,
195808,
195820,
195846,
},
["Destrozar cuarentena"] = {
195826,
},
["7.0 Stalker's Mark Special Loot Bomb- JPCH"] = {
195990,
},
["Retroalimentación"] = {
196035,
1225135,
},
["Protocolo de supresión"] = {
196047,
196068,
196070,
196072,
196074,
196213,
},
["Fuerza purificadora"] = {
196088,
196115,
},
["Pila de tambores del trueno"] = {
196131,
},
["Descarga demoníaca"] = {
196300,
},
["[PH] Misil de maná"] = {
196336,
},
["Vincular hechizos"] = {
196347,
},
["[PH] Nova Arcana"] = {
196359,
},
["Contragolpe arcano"] = {
211773,
},
["Sobrecargar maná"] = {
196392,
},
["Vinculación mágica"] = {
196515,
},
["Consumo marchitante"] = {
196549,
215884,
},
["Magia volátil"] = {
196562,
196570,
196764,
215859,
444966,
},
["Falla dimensional"] = {
196586,
387976,
1280868,
},
["Estallido de alma"] = {
307023,
},
["Carnero de batalla"] = {
196641,
},
["Kodo de batalla"] = {
196642,
},
["Resonancia mágica"] = {
196665,
},
["Vínculo abisal"] = {
196789,
196804,
196805,
196824,
},
["Desolación arcana"] = {
196807,
217986,
217995,
218000,
},
["No les den cuartel"] = {
196885,
198324,
198330,
228631,
228632,
228633,
},
["Polimorfia: pez"] = {
197105,
197109,
197110,
254177,
},
["Rayo de maná"] = {
197397,
389583,
},
["Extractor de ley"] = {
197413,
197417,
1285925,
},
["Sobredosis de poder"] = {
206623,
206657,
206658,
206664,
206665,
206668,
211927,
219823,
228770,
320780,
320782,
320785,
320786,
336225,
350146,
351064,
},
["Activación de emergencia"] = {
197440,
197441,
},
["Protección del guardián"] = {
197456,
},
["Mordedura de la reina"] = {
197493,
},
["Influencia astral"] = {
197524,
},
["Mirada de depredador"] = {
197736,
},
["Tiempo prestado"] = {
392663,
},
["Bombardeo arcano"] = {
197797,
235833,
236704,
241069,
384581,
424953,
458433,
472723,
472734,
},
["Escudo temporal"] = {
198111,
},
["Ondas temporales"] = {
198116,
},
["Atormentar a los débiles"] = {
198151,
},
["Poder concentrado"] = {
198155,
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
["Despertar relámpagos"] = {
198186,
},
["Indigno"] = {
355951,
},
["Ráfaga vil"] = {
1253497,
},
["Teletransporte: La Arboleda de los Sueños"] = {
199549,
204983,
},
["Golpes de traslación"] = {
199812,
},
["Fortificación arcana"] = {
199861,
199865,
},
["Veneno abisal"] = {
200024,
200040,
},
["Bala de cañón vil"] = {
200009,
203701,
234527,
234546,
},
["Temblor de cámara - Muy grande"] = {
200021,
208454,
234539,
},
["Prueba"] = {
235657,
},
["Teletransporte: La senda de los sueños"] = {
200083,
200085,
205045,
206989,
},
["Teletransporte: Guarida de Ursoc"] = {
200117,
},
["Teletransporte: Santuario de Ursoc"] = {
200164,
},
["Ángel guardián"] = {
345201,
},
["Telaraña enmarañada"] = {
200227,
200237,
200284,
248588,
248590,
248591,
},
["Explosión en fase"] = {
200256,
219534,
235836,
},
["Summon Arcane Minion"] = {
200260,
},
["Desenredo"] = {
435028,
},
["Hoja de las sombras"] = {
277524,
},
["Paso del Vacío"] = {
1223157,
1237205,
1239520,
1239526,
},
["Escudo de maná robado"] = {
200773,
},
["Hoja de hechizo nato nocturna"] = {
200779,
},
["Bastón nato nocturno"] = {
200795,
},
["Escudo nato nocturno"] = {
200797,
200823,
},
["Tajo de caos"] = {
200930,
222623,
},
["Golpe arcano"] = {
201021,
299075,
420138,
1215977,
1236263,
1249818,
1250553,
1278882,
},
["Infusión arcana"] = {
233925,
1226950,
1226951,
1244355,
1245322,
1245430,
},
["Exceso de energía"] = {
201416,
1254596,
1297960,
},
["Furia de los Illidari"] = {
201628,
201789,
},
["Demonios internos"] = {
202388,
337550,
},
["Cólera de los Illidari"] = {
217070,
226948,
},
["Angustia del Falsario"] = {
201473,
},
["Teletransporte a Niskara"] = {
201674,
201678,
210180,
},
["Cielo"] = {
280528,
281433,
},
["Señor de las estrellas"] = {
279709,
},
["Bengala estelar"] = {
202347,
1223420,
},
["Comunión astral"] = {
202359,
400636,
450598,
},
["Bendición de los ancestros"] = {
202360,
},
["Guerrero de Elune"] = {
202425,
},
["Éter forzoso"] = {
202611,
},
["Visual de engendro"] = {
202679,
},
["Medialuna"] = {
202768,
274282,
373255,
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
["Red cadáver de terciopelo"] = {
202836,
},
["Bomba de fuerza"] = {
202974,
202975,
},
["Poder de Goldrinn"] = {
394046,
},
["Erradicación arcana"] = {
202998,
210025,
},
["Colmillo de Goldrinn"] = {
203001,
394047,
},
["Separación arcana"] = {
203011,
210026,
},
["Montar sobre vehículo personalizado"] = {
203032,
},
["Prueba de polimorfia de Bruto Morag de Larry"] = {
203113,
},
["Maná inestable"] = {
203148,
220871,
220872,
220875,
227502,
},
["Explosión acelerada"] = {
203176,
},
["Cronofragmentos"] = {
203254,
},
["Púa vil"] = {
1242909,
1242997,
1250630,
},
["Expulsar sombras"] = {
234529,
},
["Sacudida energizada"] = {
1225113,
1225125,
},
["Punta abisal"] = {
203593,
},
["Disipar ilusiones"] = {
203750,
},
["Sube al bote a Jandvik"] = {
203764,
},
["División temporal"] = {
203833,
},
["Teletransporte: Salón de la orden del Monje"] = {
203876,
},
["Invocar cronofragmento"] = {
203881,
},
["Perdido en el tiempo"] = {
203935,
1246797,
},
["Brecha"] = {
203952,
203954,
},
["Terreno consagrado"] = {
402254,
403724,
414554,
414555,
419277,
419280,
419281,
},
["Haz lunar"] = {
204066,
204069,
414613,
1270292,
},
["Golpe resonante"] = {
204159,
204170,
224738,
},
["Azote Arcano"] = {
204275,
205200,
},
["Proyector de escudo"] = {
230366,
230369,
},
["Trozos cristalinos"] = {
204292,
},
["Mordedura iracunda"] = {
204339,
},
["Explosión de runa"] = {
204351,
},
["Atadura arcana"] = {
204529,
204531,
211659,
214966,
214977,
},
["Fragmentos ácidos"] = {
214654,
},
["Teletransporte: Hidromielero de Aegira"] = {
204401,
},
["Orbe de extracción"] = {
204487,
},
["Aerialista"] = {
221171,
},
["Montar vehículo (cancelar transformación)"] = {
204749,
},
["Montar vehículo marítimo gigante"] = {
204821,
},
["Resguardo Arcano"] = {
204870,
},
["Furia arcana"] = {
204935,
304180,
},
["Familiar Arcano"] = {
205022,
210126,
},
["Erosión"] = {
205039,
210134,
},
["Torbellino destructivo"] = {
232208,
232211,
},
["Lanza vil"] = {
206966,
},
["Teletransporte: Fuerte Torre Oscura"] = {
205373,
426400,
},
["Teletransporte: Matorral Corazón Oscuro"] = {
205374,
},
["Teletransporte: Ojo de Azshara"] = {
205376,
},
["Teletransporte: Salones del Valor"] = {
205377,
},
["Teletransporte: Guarida de Neltharion"] = {
205379,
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
["Teletransporte: Palacio de Suramar"] = {
205397,
},
["Teletransporte: Pesadilla Esmeralda"] = {
205399,
},
["Combinación grande"] = {
205408,
},
["Signo estelar: Cangrejo"] = {
205429,
},
["Signo estelar: Lobo"] = {
205445,
},
["Explosión de estrellas"] = {
205486,
},
["Miasma"] = {
358634,
},
["Rajar de alma vil"] = {
205646,
},
["Orbe temporal"] = {
205707,
212874,
213000,
213001,
216032,
216033,
227217,
},
["Prueba de Larry de guardián polimórfico"] = {
205808,
},
["Descargado"] = {
205886,
},
["Exoesqueleto imbuido"] = {
205947,
},
["Prueba de Larry de ninfa polimórfica"] = {
206098,
},
["Posesión de Jeremy"] = {
206124,
},
["Campo de interrupción temporal"] = {
206228,
211832,
},
["Nova de energía"] = {
206358,
},
["Llama vil"] = {
403273,
},
["Hendimiento de caos"] = {
236237,
},
["Filtración Arcana"] = {
206488,
208875,
},
["Tajo resonante"] = {
206574,
206580,
207261,
219617,
},
["Partículas cronométricas"] = {
206607,
},
["Liberación del tiempo"] = {
206608,
206609,
206610,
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
["Resonancia de la Fuente de la Noche"] = {
211452,
},
["Agregar invocar celeridad"] = {
206697,
206699,
},
["Agregar invocar ralentizar"] = {
206698,
206700,
},
["Lluvia de lo alto"] = {
206959,
},
["Ira purificadora"] = {
206821,
},
["Barrera caprichosa"] = {
206912,
208839,
209279,
},
["Armadura Arcana"] = {
206952,
221510,
},
["Teletransporte: Monte Hyjal"] = {
206987,
206988,
228274,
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
["Ráfaga de taquiones"] = {
207063,
},
["Vida corta"] = {
207100,
},
["Destrucción purificadora"] = {
207141,
207328,
},
["Rompeolas"] = {
277216,
},
["Distorsionar Fuente de la Noche"] = {
207228,
207234,
220925,
228335,
},
["La batalla final de Belo'vir"] = {
207283,
},
["Bloqueo arcano"] = {
207278,
},
["Mirada inmovilizante"] = {
207488,
},
["Alteración temporal"] = {
207300,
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
["Esencia robada"] = {
1248061,
},
["Decreto de la reina"] = {
299250,
},
["Piedra de hechizo de Kel'danath"] = {
207404,
224552,
224553,
},
["Visual de orbe purificador temporal"] = {
207435,
},
["Sobrecarga cronométrica"] = {
207491,
},
["Inicializar - Normal"] = {
207821,
},
["Gran Trígono"] = {
207831,
},
["Conjunción"] = {
207832,
},
["Liberación cronométrica"] = {
208061,
},
["Brazaletes de asalto de Rhonin"] = {
208081,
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
["Aura de distorsión"] = {
208801,
208835,
},
["Grabado en el tiempo"] = {
208861,
210745,
},
["Dejar la Fuente de la Noche"] = {
208863,
208865,
208866,
208867,
225485,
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
["Elemental de Tiempo muere - Lento"] = {
208906,
209881,
},
["Vínculos arqueros"] = {
208918,
},
["Elemental de Tiempo muere - Rápido"] = {
208911,
209882,
},
["Cambiar modo - Elemental de tiempo - Lento"] = {
208914,
},
["Cambiar modo - Elemental de tiempo - Rápido"] = {
208916,
},
["Fuente de la Noche"] = {
217617,
},
["Golpe sofocante"] = {
209027,
},
["Cambio de la capa de tiempo"] = {
209030,
},
["Fortificación"] = {
209033,
},
["Explosión quijotesca"] = {
209083,
209084,
209120,
},
["Alteración Arcana"] = {
209085,
},
["Capa de Sube un tiempo"] = {
209123,
},
["Tiempo de ralentización"] = {
361426,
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
},
["Falda mística del Maestro de Runas"] = {
209302,
},
["Duplicar"] = {
1259171,
1259173,
1259174,
1259175,
},
["Filo abisal"] = {
209308,
},
["Cinturón de infinidad"] = {
209316,
},
["Magia pura"] = {
209359,
},
["Sello mágico"] = {
209404,
},
["Intuición de Oneth"] = {
209406,
},
["El exceso de confianza de Oneth"] = {
209407,
},
["Orbe de ocaso"] = {
209410,
},
["Suprimir"] = {
209413,
},
["Grash te pasa a buscar"] = {
209457,
},
["Detonación salvaje"] = {
209477,
},
["Drenar magia"] = {
209485,
209490,
},
["Interrumpiendo energía"] = {
209512,
224572,
},
["Quemadura persistente"] = {
209549,
},
["Liberación exotérmica"] = {
209568,
209571,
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
["Ablación"] = {
209615,
},
["Recursión"] = {
209620,
209621,
},
["Confesión forzada"] = {
328330,
328331,
},
["Viento cruzado"] = {
209867,
209868,
216748,
216749,
},
["Pulso ablativo"] = {
209971,
},
["Explosión amputadora"] = {
209973,
211799,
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
["Teletransporte: Feralas"] = {
210073,
},
["Energía ancestral"] = {
210075,
},
["Barrido mortal"] = {
393054,
393055,
},
["Persistente"] = {
210238,
},
["Teletransportarse a Ulduar"] = {
210240,
},
["Tormento permeliativo"] = {
211260,
211261,
225653,
},
["Capturar maná"] = {
210516,
},
["Caída de Orbe epoquérico"] = {
210546,
},
["Azote arcánico"] = {
210645,
},
["Flujo inestable"] = {
210662,
232072,
},
["Toque del Magi"] = {
210824,
210833,
321507,
},
["Marca de Aluneth"] = {
211056,
211076,
211088,
224968,
},
["Falla colapsante"] = {
210750,
},
["¡Anomalía temporal!"] = {
210808,
371736,
},
["Herida abisal"] = {
211000,
},
["El Ojo del Vórtice"] = {
211007,
},
["Zona de celeridad"] = {
211037,
211064,
215131,
215132,
},
["Arcane Barrage (cosmetic)"] = {
211434,
},
["Potenciación lunar"] = {
292664,
},
["Brecha de fase"] = {
211115,
},
["Dimensión paralela"] = {
211125,
},
["Polvo feérico"] = {
284260,
},
["Congelado en el tiempo"] = {
417587,
},
["Estela destructiva"] = {
211191,
211198,
1277955,
1277956,
},
["Invocar chispa astral"] = {
211202,
},
["Cortador arcano"] = {
211205,
211209,
1277981,
1277982,
},
["Hojas de caos"] = {
211796,
211797,
},
["Fragmentos volátiles"] = {
214662,
},
["Ablatido"] = {
211887,
},
["Invocar trampa de runa encantadora"] = {
211922,
263087,
},
["Trampa de runa encantadora"] = {
211928,
263089,
},
["Potenciación temporal"] = {
392659,
},
["Devastación vil"] = {
1227119,
},
["Carga temporal"] = {
212099,
226845,
},
["Cremación"] = {
1303163,
},
["Volatilidad temporal"] = {
212302,
},
["Puerta arcana"] = {
212328,
},
["Misil sagrado"] = {
212548,
},
["Teletransporte: Pesadilla de Malorne"] = {
212581,
},
["Baliza de desplazamiento"] = {
212799,
},
["Pulso de taquiones"] = {
212831,
},
["Reabsorción"] = {
382998,
},
["Portal: Reposo del Archimago Vargoth"] = {
213075,
},
["Portal: Reposo del Archimago Vargoth (Teletransporte)"] = {
213076,
},
["Teletransporte: Santuario de Malorne"] = {
213176,
},
["Teletransporte: Senda de los sueños"] = {
213309,
},
["Detonar: orbe arcano"] = {
213328,
},
["Explosión extensa"] = {
360172,
},
["Engendrar"] = {
261373,
261374,
},
["Niebla Arcana"] = {
213504,
},
["Animar: Orbe Arcano"] = {
213564,
},
["Barrera de energía Arcana"] = {
213655,
},
["Elementos inestables"] = {
213806,
},
["Explosión de magia"] = {
213808,
213809,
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
360644,
385959,
448219,
1242273,
},
["Encantamiento mágico"] = {
213869,
},
["Aumentar salida"] = {
213889,
},
["Expulsión de poder"] = {
213900,
},
["Ráfaga cautivadora"] = {
213975,
},
["Cargado con energía arcana"] = {
214034,
214035,
},
["Maná volátil"] = {
214039,
214040,
214041,
214042,
214044,
1215904,
},
["Abismo chisporroteante"] = {
214058,
214061,
214072,
214173,
},
["Conjurar espada de hechizo"] = {
214068,
214069,
214070,
214071,
214087,
},
["Llenar ventisca rect."] = {
214088,
},
["Marca de la Fuente de la Noche"] = {
214104,
},
["Trasladar campo"] = {
214122,
214123,
},
["Antitoxina abismal"] = {
214142,
},
["Bomba del vórtice"] = {
214178,
224161,
224162,
},
["Inicializar - mítico"] = {
214209,
},
["Iniciar - LFR"] = {
214210,
},
["Espada de arco"] = {
214226,
224511,
},
["Supresión abisal"] = {
214286,
218287,
225243,
},
["Cortadura chisporroteante"] = {
214301,
224510,
},
["Descarga de maná"] = {
214394,
},
["Anomalía entorpecedora"] = {
214489,
214491,
},
["Estrellas resonantes"] = {
226104,
},
["Estrella ascendente"] = {
214747,
214748,
214749,
214757,
},
["Drenar futuro"] = {
214834,
},
["Tiempo de pausa"] = {
215005,
},
["Lanzamiento de jabalina"] = {
351082,
},
["Arrojar lanza"] = {
215187,
259609,
},
["Pergamino de runa Ley"] = {
215246,
215249,
},
["Toque abisal"] = {
215334,
254066,
},
["Desgracia marchita"] = {
215369,
},
["Aliento de cristal"] = {
215450,
},
["Energía volátil"] = {
215902,
215913,
215917,
1255489,
},
["Nova guardián"] = {
215921,
},
["Picadura de maná"] = {
215993,
235992,
},
["Herida volátil"] = {
216024,
},
["Zona abisal"] = {
216027,
465284,
},
["Estallido descontrolado"] = {
216110,
216111,
},
["Distorsión infinita"] = {
216146,
},
["Teletransporte de suelo de Oculus"] = {
216163,
},
["Enfoque ritual"] = {
216215,
216223,
216226,
216529,
},
["Poder de Cristal"] = {
216252,
},
["Signo estelar: Dragón"] = {
216344,
},
["Signo estelar: Cazador"] = {
216345,
},
["Machaque de energía"] = {
216478,
216485,
216495,
216498,
},
["Ráfaga abisal"] = {
1271479,
1295237,
1295243,
},
["Poder en exceso"] = {
216745,
},
["Expulsión de energía"] = {
216763,
216779,
},
["Nocheosis"] = {
216878,
219334,
},
["Agarrar núcleo de poder"] = {
216932,
},
["Ráfaga de maná"] = {
217085,
225404,
405870,
1226383,
1226431,
},
["Golpe de Hojas gemelas"] = {
217087,
},
["Retroceder heridas"] = {
217178,
},
["Giro arcano"] = {
217414,
225091,
225094,
225095,
},
["Fuente volátil"] = {
217553,
},
["Tormento Arcano"] = {
217583,
},
["Engendro de conejillo de Fuente de la Noche"] = {
217656,
},
["Tarea adicionales"] = {
217704,
217821,
},
["¡A detención!"] = {
217707,
},
["¡Expulsado!"] = {
217710,
},
["Rasgadura Arcana"] = {
217739,
},
["Pulso volátil"] = {
217826,
217940,
},
["Varita de succión"] = {
225104,
},
["Descifrar las runas"] = {
217857,
},
["Energías puras"] = {
217892,
217899,
},
["Conjurar Runa Arcana"] = {
218128,
},
["Disfraz de Alma en pena"] = {
218132,
},
["Desatar energía"] = {
252283,
439488,
},
["Égida atrevida"] = {
218329,
},
["Descarga violenta"] = {
218435,
},
["Caos controlado"] = {
218438,
218463,
218466,
218470,
219950,
},
["Aliento azur"] = {
218498,
218500,
411657,
},
["Torbellino vil"] = {
241098,
},
["Llamada de la noche"] = {
218807,
218809,
},
["Eclipse arcano"] = {
218838,
},
["Vigilia de Lanza Estelar"] = {
218845,
},
["Clarividencia"] = {
218858,
},
["Estallido ilusorio"] = {
218862,
},
["Campo enervante"] = {
219038,
219042,
219043,
219044,
},
["Sombras secretas"] = {
219178,
249070,
},
["Barrendero"] = {
219488,
219498,
},
["Infusión de ley"] = {
225976,
226002,
},
["Glifo de proporciones polimórficas"] = {
219630,
},
["Enciende la mecha"] = {
219631,
223215,
},
["Proporciones de Polimorfia"] = {
219641,
},
["¡¡¡¡¡FATALIDAAAAAAAAAAAAAAD!!!!!"] = {
219649,
},
["Inicializar - Heroico"] = {
219806,
},
["Cronomatón"] = {
219808,
},
["Orbes temporales"] = {
219815,
},
["Marca explosiva"] = {
374570,
374582,
},
["Armonía arcana"] = {
332777,
384455,
1244328,
},
["Descarga de energía ley"] = {
220027,
},
["Teletransporte: Corte de Estrellas"] = {
220052,
},
["Maldición de Ursaaj"] = {
220084,
},
["Tempestad resonante"] = {
1238873,
1238874,
1238878,
},
["Corte espiral"] = {
220192,
},
["Tajo cruzado"] = {
220191,
220220,
},
["Retroceder"] = {
220207,
296101,
},
["Rebobinar"] = {
220214,
363534,
363558,
384089,
395012,
395013,
},
["Invocar a Astrix"] = {
220235,
},
["Arco iris en caída"] = {
220255,
},
["Munición arcana"] = {
220297,
220298,
},
["Barrera de energía vil"] = {
220324,
},
["Orbe desestabilizado"] = {
220481,
220500,
},
["Toque de lo oculto"] = {
220492,
},
["Descarga cargada"] = {
220597,
368294,
},
["Leer las Estrellas"] = {
220618,
},
["Haz de erradicación"] = {
220639,
},
["Embestida sombría"] = {
220765,
220894,
},
["Liberación abrumadora"] = {
220918,
220919,
220922,
},
["Aliento de maná"] = {
220980,
},
["Sobrecarga arcana"] = {
221131,
221132,
222215,
222216,
388288,
404634,
404636,
404651,
404667,
404673,
422979,
422980,
422981,
470010,
470012,
470014,
470020,
470059,
1220497,
1224432,
1231469,
1238367,
1238369,
1238370,
1238446,
1238449,
1238450,
1238453,
1238454,
1238536,
1238537,
1238540,
1238541,
1238554,
1238555,
1241019,
1241022,
1241024,
1241030,
1241031,
1242237,
1242238,
1242241,
1242242,
1253648,
},
["Estallido de maná"] = {
221174,
},
["Fallo de llenar área rect."] = {
221167,
},
["Tormenta temporal"] = {
221185,
221192,
221194,
},
["Teletransporte: Shal'aran"] = {
221260,
},
["Flujo temporal"] = {
221261,
234302,
395024,
395025,
395064,
395311,
414086,
414090,
414096,
415851,
},
["Escudo nocturno"] = {
221292,
},
["Semilla del caos"] = {
221317,
221326,
221336,
221337,
221382,
},
["Succionar Fuente de la Noche"] = {
221340,
},
["Intelecto Arcano del Archimago Vargoth"] = {
221335,
},
["Liberar energía de la Fuente de la Noche"] = {
221347,
},
["Invocar ratas apestadas"] = {
221377,
},
["Energías caóticas"] = {
221460,
221464,
221465,
},
["Llamado a las estrellas"] = {
221487,
},
["Llamado de magia"] = {
221511,
277056,
},
["Saeta de arco"] = {
221554,
},
["Toque enervante"] = {
221563,
225201,
},
["Maestría mágica"] = {
221564,
},
["Balancear arma"] = {
221591,
221604,
221614,
},
["Ventilar maná"] = {
226057,
},
["Lluvia arcana"] = {
221697,
},
["Traslación de maná"] = {
221739,
},
["Viaje abisal"] = {
221875,
},
["Bufante"] = {
222003,
222007,
222009,
},
["Polen vigorizante"] = {
222114,
},
["Falla de nada"] = {
232692,
},
["Baluarte con entramado Ley"] = {
222174,
222176,
},
["Atontamiento por la runa de trampa"] = {
222218,
},
["Expulsar"] = {
362316,
374045,
1271142,
},
["Vindicatividad"] = {
227747,
},
["Fragmentos de maná ancestral"] = {
238546,
},
["Pira del caos"] = {
222629,
222631,
},
["Encanto del flautista"] = {
222641,
},
["Teletransportación: Shal'Aran"] = {
222816,
},
["Teletransportación: Bóveda de Eyir"] = {
222967,
},
["Invocar esferas del caos"] = {
223034,
},
["Golpe refractante"] = {
223047,
},
["Invocar Esferas caóticas de naturaleza"] = {
223219,
},
["Afinidad abisal"] = {
223371,
223372,
},
["Desplome de la noche"] = {
223437,
},
["Elekk de guerra feroz"] = {
279155,
},
["Explosión mística"] = {
223585,
223588,
396812,
1278011,
1278012,
},
["Cuerdas de maná"] = {
223598,
},
["Presencia marchita"] = {
223632,
},
["Rayos de la noche cambiante"] = {
223623,
223624,
223627,
223628,
223634,
223646,
223708,
},
["Escudo de la Legión"] = {
227142,
},
["Energía noctívaga estable"] = {
223685,
223686,
223688,
223689,
},
["Más... ¡MÁS, MÁS, MÁS!"] = {
223715,
223723,
223725,
223737,
},
["Rama de Arcan'dor"] = {
223826,
},
["Teletransporte a Karazhan"] = {
223838,
},
["Misiles piroarcanos"] = {
223866,
223869,
},
["Haz ultraoscuro"] = {
224039,
224040,
},
["Sanando Cosmético"] = {
224124,
},
["Arcanum de la Fuente de la Noche"] = {
224146,
224147,
},
["Estratagema de Jacin"] = {
224148,
224149,
},
["Juramento del traidor"] = {
224150,
224151,
},
["Colisión estelar"] = {
224181,
224194,
1226879,
},
["Destrozar formación de arco"] = {
224205,
},
["Decidir destino"] = {
224229,
},
["Pozo del Arco"] = {
224246,
},
["Teletransporte: crisol Lunar"] = {
224273,
},
["Solemnidad"] = {
224346,
224347,
},
["Haz de Chronos"] = {
224359,
224366,
224383,
},
["Rayo luminoso"] = {
224378,
},
["Golpe estelar"] = {
224387,
225374,
},
["Bomba en arco"] = {
224390,
224394,
},
["Explosión en arco"] = {
224436,
},
["Revertir heridas"] = {
224488,
},
["Estallido distorsionado"] = {
224515,
},
["Enseña celestial"] = {
224561,
},
["Suprimir masa"] = {
224568,
},
["Colisión celestial"] = {
224638,
},
["Energía vil condensada"] = {
224679,
},
["Choque celestial"] = {
224689,
224694,
},
["Drenar tiempo"] = {
224731,
},
["Encantamiento: viento"] = {
224739,
},
["Analizar"] = {
224743,
329904,
},
["Libros de contabilidad vivientes"] = {
224745,
224746,
},
["Golpe astral"] = {
224795,
},
["Aliento astral"] = {
224801,
374361,
454361,
},
["Portal: Salón del Guardián (Teletransportación)"] = {
224836,
},
["Encarcelamiento abisal"] = {
224892,
},
["Teletransporte: Dalaran - Islas Quebradas"] = {
224869,
},
["Portal: Dalaran - Islas Quebradas"] = {
224871,
224873,
},
["Destrozar prisión vil"] = {
224890,
},
["Succión arcana"] = {
224934,
227073,
1295980,
},
["La voluntad de la Legión"] = {
224944,
},
["Energía abrasadora"] = {
225019,
},
["Enfoca los sentidos"] = {
225049,
},
["Sentidos concentrados"] = {
225051,
},
["Podar"] = {
225052,
},
["Armadura mejorada"] = {
225059,
225060,
},
["Portal: saliendo de Ulduar (Teletransporte)"] = {
225097,
},
["Estación de carga"] = {
225100,
},
["Liberación arcana"] = {
225105,
225583,
},
["Asalto Arcano"] = {
225119,
},
["Flagelo arcano"] = {
225721,
},
["Tranquilidad de la Fuente de la Noche"] = {
225725,
},
["Presagio"] = {
409311,
410089,
},
["Terror persistente"] = {
225263,
},
["Escudo protector"] = {
225389,
225391,
},
["Succión de masa"] = {
225412,
},
["Montar el cañón vil"] = {
225477,
},
["Conjurar agua de glaciar"] = {
225586,
},
["Signo del hipopótamo"] = {
225749,
},
["Signo de la liebre"] = {
225752,
},
["Signo del dragón"] = {
225753,
},
["Meteoro de Nether"] = {
225764,
},
["Filo de hechizo"] = {
225781,
225784,
},
["Distorsión temporal mayor"] = {
225800,
},
["Magia sellada"] = {
225803,
},
["Pilares de la noche"] = {
225804,
225807,
},
["Retroceso en el tiempo"] = {
225809,
},
["Catalizador de maná"] = {
225818,
},
["Brillante"] = {
225822,
},
["Invocar a Anomalía astral"] = {
225825,
},
["Reflejo resplandeciente"] = {
225840,
},
["Destino elegido"] = {
225845,
225846,
},
["Repelente de fuerza"] = {
225851,
},
["Zarzas venenosas"] = {
225858,
},
["Esencia absorbida"] = {
225953,
},
["Colisión arqueada"] = {
226066,
},
["Forjar dientes de sable"] = {
226095,
},
["Forjar hipogrifo"] = {
226097,
},
["Saeta nocturna"] = {
226102,
},
["Reconstitución arcana"] = {
226206,
},
["Manifestación"] = {
1286140,
1286141,
1286219,
1286642,
},
["Esperanza de desmayo"] = {
226231,
},
["Vacío marchito"] = {
226246,
},
["Sable de maná aliado"] = {
226306,
},
["Maldición de la noche"] = {
226407,
},
["Fuego nocturno"] = {
226408,
231436,
357454,
422536,
},
["Consumiendo noche"] = {
226687,
262809,
},
["Tormenta infernal"] = {
227047,
},
["Portal de Suramar"] = {
227049,
},
["Esencia de lo arcano"] = {
227077,
227387,
227608,
227609,
227705,
},
["Caída lunar"] = {
227082,
415190,
},
["Bomba de hechizo cargada"] = {
227088,
},
["Tempestira"] = {
227104,
},
["Botín de Huevo del Conejito del Jardín Noble"] = {
227112,
},
["Arcano potenciado +4"] = {
227144,
},
["Arcano potenciado +12"] = {
227145,
},
["Arcano potenciado +30"] = {
227146,
228207,
},
["Área protegida"] = {
227147,
},
["Desvío enfocado"] = {
227153,
},
["Furia del cosmos"] = {
227232,
},
["Arcano potenciado +16"] = {
227159,
},
["Halcón de guerra"] = {
227231,
},
["Vacío en cambio de fase"] = {
227162,
},
["Arcano potenciado +8"] = {
227165,
},
["Invocar energía volátil"] = {
227267,
},
["Descarga de poder"] = {
227278,
227279,
227285,
227289,
227465,
},
["Erupción arcanética"] = {
227300,
},
["Energía ley"] = {
227305,
},
["Saeta destellante"] = {
227341,
},
["Magia magnífica"] = {
227776,
},
["Explosión de maná"] = {
227364,
},
["Radiancia maravillosa"] = {
227416,
},
["Esencia exterminadora"] = {
227507,
},
["Escudo ablativo"] = {
227548,
},
["Protección de aterramagos"] = {
227553,
},
["Misiles perforadores"] = {
227628,
227641,
227644,
},
["Explosión infalible"] = {
303878,
},
["Alma de Illidan"] = {
227674,
227677,
231213,
231226,
231256,
231262,
231263,
231264,
},
["Vulnerabilidad epoquérica"] = {
227856,
},
["Carga volátil"] = {
228320,
228333,
368959,
368960,
},
["Imagen del guardián"] = {
228334,
228338,
228339,
},
["Descargar esencia"] = {
228337,
230239,
},
["Viaje a través del tiempo"] = {
228447,
},
["Fortaleza del Nato Nocturno"] = {
228448,
228449,
},
["Error de canal"] = {
228711,
},
["Drenaje de maná cosmético"] = {
228840,
},
["Teletransporte: Cuarto Menguante"] = {
228971,
},
["Inversión arcana"] = {
229145,
},
["Desintegrar"] = {
356995,
362355,
369093,
369503,
369819,
369841,
369842,
377214,
387189,
405392,
405423,
405457,
424128,
430825,
1236949,
},
["Campo de escudo"] = {
229156,
229893,
},
["Oleada de gravitones"] = {
229192,
},
["Iluminar baldosa"] = {
229202,
229289,
229295,
229296,
229297,
},
["Iluminar baldosas negras"] = {
229204,
},
["Iluminar baldosas blancas"] = {
229210,
},
["Inicializar baldosas"] = {
229214,
},
["Movimiento de Caballo"] = {
229292,
},
["Movimiento de enroque"] = {
229329,
229331,
229335,
229568,
},
["Relámpago vil"] = {
1214650,
},
["Movimiento de alfil"] = {
229371,
229372,
},
["Movimiento de reina"] = {
229380,
229382,
229384,
229392,
229411,
},
["[DNT] Withered Drain Andaris"] = {
229409,
},
["Movimientos de Rey"] = {
229423,
},
["Movimiento de Rey"] = {
229424,
},
["Tajo real"] = {
229425,
229426,
},
["Pieza de ajedrez"] = {
229467,
},
["Mover pieza"] = {
229468,
},
["Medianoche"] = {
1242486,
1250088,
1250094,
1266382,
1266622,
},
["[DNT] Shield Link"] = {
229514,
},
["Estrella en cascada"] = {
229738,
229741,
423617,
},
["Salto celestial a Helheim"] = {
229808,
},
["Rayo de muerte arcano"] = {
229838,
},
["Terminar"] = {
229886,
229887,
229889,
},
["Controlar Mortero vil"] = {
229995,
},
["Devorar vil"] = {
230845,
230971,
},
["Hoja de fuerza"] = {
230050,
},
["Lanza de energía"] = {
230057,
},
["Estocada de poder"] = {
230160,
},
["Maná absorbido"] = {
230221,
},
["Segador arcano"] = {
230244,
232665,
},
["Arcovalla"] = {
231948,
},
["Marca de la presa"] = {
1231992,
},
["Has pisado una mina"] = {
230386,
},
["A Winner Is You"] = {
230406,
230448,
230449,
230450,
230451,
320672,
},
["Iniciando una partida de Embrujaminas"] = {
230459,
230461,
230462,
230463,
293516,
},
["Descarga de caos"] = {
235951,
295420,
394246,
418558,
474375,
1240170,
1257298,
1275781,
},
["Invocar esbirro Arcano"] = {
230931,
231261,
},
["Prontitud temporal"] = {
230975,
},
["Emanaciones arcanas"] = {
231005,
},
["Languidez arcana"] = {
231174,
},
["Golpes en cascada"] = {
231225,
231233,
231518,
},
["Meteoro arcano"] = {
231258,
231406,
231407,
231408,
},
["Azotes arcanéticos"] = {
231316,
},
["Compulsión halagadora"] = {
231315,
231331,
},
["Bastión del Cielo"] = {
231335,
},
["Montar Sable de la noche"] = {
231347,
},
["Descarga de la Fuente de la Noche"] = {
231737,
231741,
231742,
233545,
},
["Descarga arcana"] = {
231438,
233923,
242170,
247746,
252144,
252150,
252237,
262732,
262854,
277009,
295151,
323735,
337346,
342936,
343040,
371306,
372799,
382101,
395546,
406302,
430011,
468962,
470926,
471048,
1221555,
1222815,
1227029,
1242187,
1244075,
1244972,
1270108,
1271474,
1271477,
1279627,
},
["Tromba radiante"] = {
231455,
},
["Cuchilla arcana"] = {
252276,
372222,
},
["Cable trampa"] = {
1242834,
},
["Espada divina"] = {
251605,
},
["Romper foco"] = {
231559,
231563,
231920,
243820,
243821,
243822,
},
["Portal: La Costa Quebrada"] = {
231757,
},
["Listo para Costa Quebrada"] = {
231760,
},
["Portal: La Costa Quebrada (teletransporte)"] = {
231762,
},
["Bomba arcana"] = {
296735,
296737,
296746,
304025,
304026,
304027,
304936,
366617,
376607,
},
["Explosión arcana"] = {
231845,
236652,
236657,
241122,
243306,
255643,
270543,
277828,
289662,
291316,
291332,
291334,
291335,
291336,
326482,
377269,
378314,
382639,
382872,
394569,
400569,
427885,
1239718,
},
["Choque prismático"] = {
231914,
},
["Energía de línea Ley"] = {
231950,
},
["Aterrizaje brusco"] = {
231977,
},
["Aceleración temporal"] = {
231980,
467768,
},
["Capa de runas resplandecientes"] = {
241048,
241062,
},
["Erupción arácnida"] = {
232080,
},
["Digno"] = {
355794,
},
["Desborde"] = {
422815,
422821,
},
["Ataque de magia vil"] = {
232259,
},
["Teletransportación: La Fortaleza Nocturna"] = {
232457,
232539,
},
["Poder fenomenal"] = {
232656,
361364,
},
["Tromba arcana"] = {
232673,
241128,
241241,
263578,
270542,
272449,
279546,
289984,
289985,
289987,
289998,
290007,
291318,
295676,
304049,
321529,
377325,
387300,
419165,
450499,
450500,
473226,
1239671,
1250952,
1284060,
},
["Teletransporte: Prueba de valor"] = {
232892,
},
["Bombardeo de fuego vil"] = {
232898,
233743,
233751,
},
["Consumir sombras"] = {
267015,
},
["Abrazo del eclipse"] = {
233263,
233264,
},
["Estrella destrozadora"] = {
1265804,
},
["Devolver poder"] = {
233492,
},
["Piedra de alma de Natonocturno"] = {
233595,
},
["Infusión de poder vil"] = {
233601,
},
["Renovación vilnata"] = {
233645,
},
["Ira vilnata"] = {
233648,
},
["Residuo arcano"] = {
1214089,
1282053,
},
["Protocolo de purificación"] = {
316970,
316971,
319349,
319350,
319351,
},
["Niebla de los kvaldir"] = {
233887,
240172,
},
["Poder arcano"] = {
233924,
452548,
},
["Deflagración arcana"] = {
233926,
262962,
277012,
303777,
376831,
394411,
405062,
406554,
414381,
424314,
461508,
1261262,
1278269,
1285445,
1285450,
1293828,
},
["Expulsión vil"] = {
234005,
},
["Caos desatado"] = {
234059,
234062,
275148,
},
["Intro Start"] = {
234181,
},
["Protección contra lo arcano"] = {
234287,
},
["Gesta completa"] = {
234324,
},
["Teletransportar a la costa"] = {
234325,
234328,
},
["Garras psíquicas"] = {
234461,
},
["La Costa Quebrada (teletransporte)"] = {
234642,
235553,
},
["Aniquilación arcana"] = {
234728,
245263,
272930,
272931,
},
["Portal: Zarzal carmesí (teletransporte)"] = {
234742,
},
["Portal: Zarzal carmesí"] = {
234744,
},
["Infusión lunar"] = {
234995,
242543,
},
["Purificación astral"] = {
234998,
},
["Forúnculo en fermentación"] = {
235018,
},
["Singularidad de ruptura"] = {
235058,
235059,
},
["Energías sombrías"] = {
235091,
},
["Portal: La Espira de Dalaran (teletransporte)"] = {
235116,
},
["Portal: Espira de Dalaran"] = {
235124,
236231,
},
["Saeta vil"] = {
240921,
},
["Prueba de aura"] = {
235200,
},
["Borrasca vil"] = {
235230,
},
["Barrera prismática"] = {
235450,
414663,
1239672,
1240881,
},
["Potenciamiento titánico"] = {
384999,
408183,
},
["¡Conejo explosivo!"] = {
235669,
235792,
},
["¡Elige una carta!"] = {
235689,
235790,
},
["Carta cargada"] = {
235709,
},
["Cronocambio"] = {
235711,
236298,
236299,
},
["Restablecer"] = {
409349,
},
["Invocar Esbirro arcano"] = {
235834,
},
["Detonación de trampa arcana"] = {
235918,
},
["Abolir corrupción"] = {
236024,
236643,
},
["Lecciones sobre lo espaciotemporal"] = {
236176,
},
["Barra de poder de la Égida"] = {
236421,
},
["Tormenta de guja"] = {
236480,
},
["Quemadura lunar"] = {
236519,
},
["Faro lunar"] = {
236712,
},
["Tromba lunar"] = {
236717,
237351,
},
["Guja espectral"] = {
237633,
},
["Granada de aturdimiento arcano"] = {
237711,
237714,
},
["Retorno"] = {
290025,
},
["Detonación lunar"] = {
237782,
},
["Ira del rabioso"] = {
237947,
},
["Invocación circadiana"] = {
240606,
},
["Espacio-tiempo"] = {
240689,
240692,
},
["Crear objeto"] = {
238223,
238224,
},
["Prisión arcana"] = {
238318,
238320,
238321,
238322,
238323,
},
["Ficción obstaculizante"] = {
238480,
},
["Biografía encantadora"] = {
238483,
238484,
},
["Marcha de los Marchitos"] = {
238509,
238510,
238512,
},
["Erupción arcana"] = {
238605,
238606,
385037,
385075,
385078,
398978,
398980,
474414,
1246208,
},
["Sátira asfixiante"] = {
238678,
},
["Disonancia"] = {
364447,
1249584,
1249585,
1295191,
},
["Arrojar tomo arcano"] = {
239101,
239113,
240429,
242836,
242837,
},
["Teletransportar a Cueva supersecreta"] = {
239218,
},
["Teletransportar desde la Cueva supersecreta"] = {
239219,
},
["Azote ley"] = {
239657,
},
["Runa mística"] = {
240000,
},
["Counterspell"] = {
240029,
},
["Descarga ley"] = {
240050,
},
["Polymorph"] = {
240134,
},
["Gracia de Elune"] = {
241204,
241206,
443046,
},
["Invocar monstruosidad"] = {
240439,
242942,
242944,
243107,
},
["Haz de luz lunar"] = {
240532,
},
["Trampa de Aegwynn"] = {
240690,
},
["Resguardo arcano"] = {
240706,
1296546,
1296948,
},
["Bomba de polimorfia"] = {
240735,
240737,
},
["Magia disonante"] = {
240766,
},
["Zona de destrucción del Sentinax"] = {
240865,
},
["Teletransporte: Catedral de la Noche eterna"] = {
240988,
},
["Teletransporte: Tumba de Sargeras"] = {
240991,
},
["Teletransporte: Harjatan, el golpeador"] = {
240992,
},
["Teletransporte: Maestra Sassz'ine"] = {
240993,
},
["Teletransporte: Hermanas de la Luna"] = {
240994,
},
["Teletransporte: La Hueste desolada"] = {
240995,
},
["Teletransporte: Inquisición demoníaca"] = {
240996,
},
["Teletransporte: Doncella de vigilancia"] = {
240997,
},
["Teletransporte: Avatar caído"] = {
240998,
},
["Teletransporte: Kil'jaeden"] = {
240999,
},
["Detonación arcana"] = {
241041,
291231,
300518,
300519,
358519,
371625,
378319,
384261,
406736,
},
["Explosión lunar"] = {
241043,
},
["Detonación taurina"] = {
241044,
},
["Tromba de estrellas"] = {
241059,
},
["Disco volador de Khadgar"] = {
241084,
},
["Bomba lunar"] = {
241170,
241172,
},
["Herida astral"] = {
241175,
},
["Disparo astral"] = {
241213,
},
["Crescendo"] = {
328214,
328217,
336396,
336444,
351734,
},
["Protección de la corte"] = {
241699,
},
["Purga arcana"] = {
241700,
},
["Ojo del Kirin Tor"] = {
241911,
},
["Lluvia de fuego vil"] = {
1215200,
},
["Aceleración astral"] = {
242232,
1299501,
},
["Presencia mortal"] = {
242247,
},
["Portal: Darnassus (Sarah's Test Teleport)"] = {
242365,
},
["Lamento de las almas perdidas"] = {
242494,
},
["Foco vil"] = {
1215708,
},
["Tormenta de guja umbría"] = {
242556,
},
["Gujas umbrías devastadoras"] = {
242557,
},
["Saeta espectral"] = {
242571,
},
["Vigor demoníaco"] = {
242612,
},
["¡Descubre!"] = {
242826,
},
["Furia de arco"] = {
242905,
},
["Arcane Blast"] = {
242957,
},
["Rayo de tormenta vil"] = {
242982,
243869,
243886,
243889,
},
["Evocation"] = {
243070,
},
["Cercenador vil"] = {
243293,
},
["Portal a Mando de Vanguardia"] = {
243340,
},
["Te estaré vigilando."] = {
243655,
},
["Vacío arcano"] = {
243784,
243788,
},
["Laser Field - L to R"] = {
243834,
},
["Laser Field"] = {
243842,
},
["Laser Field - Targeted"] = {
243851,
},
["Sacudimiento de pantalla"] = {
278233,
},
["Succionado"] = {
1244511,
},
["Retroceder el tiempo"] = {
244632,
},
["Previsión"] = {
244642,
},
["Expulsión umbría"] = {
1269408,
1270212,
},
["Guja hambrienta"] = {
244785,
257938,
},
["Portal: Templo Oscuro"] = {
245111,
},
["Ola arcana"] = {
245090,
1239716,
},
["Explosión entrópica"] = {
1269378,
},
["Haz etéreo"] = {
1227305,
},
["Teletransporte: Regreso a Karazhan"] = {
245588,
},
["Ira del Vacío"] = {
1242956,
},
["Barrera arcana"] = {
245703,
262799,
263408,
264848,
301407,
308948,
382143,
405929,
427479,
427480,
463905,
1231726,
1243656,
1250927,
1258558,
1262564,
},
["Desgarro del Vacío"] = {
277525,
},
["Residuo oscuro"] = {
1233105,
},
["Ejército espectral de Norgannon"] = {
245921,
},
["Orbe arcano"] = {
252182,
288111,
288118,
298781,
298782,
342147,
342155,
343424,
343425,
385970,
385981,
386088,
440458,
440552,
1225176,
1225187,
},
["Escudo arcano"] = {
390625,
1231051,
1231191,
1264674,
1270913,
},
["Bombardeo de línea Ley"] = {
246169,
},
["Arcane Shot"] = {
246362,
},
["Haz de fuego"] = {
420234,
421398,
},
["Orbe titánico"] = {
411512,
},
["Orbe de desvío"] = {
246775,
},
["Ruptura de vínculo"] = {
246916,
246927,
246930,
},
["Larry Test Shake"] = {
246991,
},
["Hacha oscura"] = {
343138,
},
["Kate's test spell"] = {
247248,
},
["Fuerza letal"] = {
355480,
355487,
},
["Haz arcano"] = {
301891,
1282050,
1282051,
},
["Éter persistente"] = {
247788,
},
["Protocolo purgador"] = {
350534,
352538,
},
["Luz de luna radiante"] = {
394121,
},
["Polimorfia crítica"] = {
248888,
},
["Retroalimentación - Singularidad arcana"] = {
249017,
},
["Escudo de fuego"] = {
424319,
},
["Puerta de la armería abierta"] = {
249444,
},
["Desbloquea la armería del triunvirato"] = {
249446,
},
["Lucubraciones de Aman'Thul"] = {
250095,
250097,
},
["Granada de azerita"] = {
274686,
},
["Caídastral"] = {
250228,
},
["Estallido de ánima"] = {
1226091,
1226095,
1226117,
1297432,
1297433,
},
["Acumulación arcana"] = {
250693,
},
["Oleada del Vacío"] = {
1243637,
1246160,
},
["Orbe del Vacío"] = {
1236786,
},
["Polimorfia: Talbuk"] = {
251073,
},
["Desgarro arcanético"] = {
251125,
},
["¡Uff!"] = {
251148,
251149,
275326,
275327,
275328,
},
["Dummy Nuke"] = {
251336,
},
["Descarga tétrica"] = {
251601,
},
["Apocalipsis inminente"] = {
1227338,
1227707,
},
["Sobrecargar familiar"] = {
252147,
},
["Resguardo arcanético"] = {
252178,
},
["Golpe tétrico"] = {
252181,
},
["Destello arcanético"] = {
252189,
},
["Resguardo del mago superior"] = {
252198,
},
["Tromba mística"] = {
252204,
252205,
},
["Armas de acero"] = {
252214,
},
["Matriz de ataque"] = {
252247,
},
["Celeridad del visir"] = {
252278,
},
["Nova inmensa"] = {
252279,
},
["Familiares liberados"] = {
252281,
},
["Montar cañón de Aspafresno"] = {
252288,
},
["Colisión siniestra"] = {
252313,
},
["Salva arcana"] = {
252314,
392082,
392083,
392085,
1244985,
1258452,
1258453,
},
["Brecha de energía"] = {
252316,
},
["Paradoja temporal"] = {
252487,
},
["Energía inquieta"] = {
252625,
},
["Teletransporte: Trono del Triunvirato"] = {
252631,
},
["Lapsus tétrico"] = {
252659,
},
["Rayo cósmico"] = {
252707,
252729,
},
["Colapso oscuro"] = {
1281123,
1281131,
1281194,
},
["Inevitabilidad inminente"] = {
253026,
},
["Explosión astral"] = {
253061,
1282251,
1282252,
},
["Lluvia del Vacío"] = {
1253304,
1256301,
1256302,
1256322,
},
["Bucle de retroalimentación"] = {
253269,
},
["Coyuntura del Gran Padre"] = {
253287,
253288,
},
["Sacudida eléctrica"] = {
381816,
},
["Teletransporte: Canes manáfagos de Sargeras"] = {
253374,
},
["Teletransporte: Consejo de guerra"] = {
253377,
},
["Teletransporte: Vigilante de portales Hasabel"] = {
253378,
},
["Teletransporte: Eonar"] = {
253379,
},
["Teletransporte: Cazador de almas Imonar"] = {
253380,
},
["Drenar esencia de titán"] = {
253405,
},
["Teletransporte: Kin'garoth"] = {
253421,
},
["Teletransporte: Aquelarre de las shivarra"] = {
253422,
},
["Teletransporte: Varimathras"] = {
253423,
},
["Teletransporte: Aggramar"] = {
253424,
},
["Teletransporte: Argus, el Asolador"] = {
253425,
},
["Embate descomunal"] = {
365870,
},
["Teletransporte: Antorus, el Trono Ardiente"] = {
253524,
},
["Exospección"] = {
355991,
},
["Espíritu de Khaz'goroth"] = {
253881,
},
["Revelar"] = {
333677,
},
["Espíritu de Aman'Thul"] = {
253949,
},
["Espíritu de Norgannon"] = {
253950,
},
["Espíritu de Golganneth"] = {
253951,
},
["Nube de confusión"] = {
254122,
254125,
},
["Embozo de ecos arcanos sobrecargado"] = {
254161,
},
["Fauces filosas"] = {
277309,
},
["Montar el Radinax"] = {
254372,
},
["Golpes cortadores"] = {
277312,
},
["Don de la reina"] = {
302269,
302271,
},
["Polimorfado"] = {
255228,
},
["Spellsteal"] = {
255361,
},
["Vulnerabilidad arcana"] = {
302999,
323692,
326127,
340533,
362837,
},
["Expulsión"] = {
362173,
449413,
},
["Conjuro postal"] = {
255661,
},
["Poder cósmico"] = {
255935,
},
["Tromba de almas"] = {
1277099,
1280307,
1292384,
1292391,
},
["Disipar disfraz"] = {
309749,
339783,
},
["Secuencia de inicialización"] = {
256397,
},
["Pulso de reoriginación"] = {
256393,
256396,
},
["Disolución arcana"] = {
1295990,
1295994,
},
["Disparo atrapador"] = {
256450,
},
["Armaduras de acero"] = {
256454,
},
["Montar vehículo (cuerda)"] = {
256491,
},
["Cristal de enfoque"] = {
461257,
},
["Orden de Norgannon"] = {
256836,
},
["Marca de runa"] = {
1224801,
1225792,
1225796,
},
["Siete de la suerte"] = {
257117,
},
["Sablazo maldito"] = {
257168,
},
["Tempestad salvaje"] = {
257170,
275775,
},
["Garra espinosa"] = {
277395,
},
["Misil arcano de Norgannon"] = {
257243,
},
["Área putrefacta"] = {
277649,
277650,
},
["Dado cargado: Fragata de guerra"] = {
257458,
},
["Estela surcamar"] = {
257491,
},
["Zona apocalíptica"] = {
258034,
},
["Ojo de Vol'jamba"] = {
258106,
},
["Púas empaladoras"] = {
277415,
},
["Arco energético"] = {
1221483,
1221484,
},
["Terreno cargado"] = {
368476,
368715,
},
["_JKL - Live Update Test 01"] = {
258385,
},
["Defensas templadas"] = {
258387,
},
["Recuerdo"] = {
1255183,
1255184,
},
["Tierras Altas Crepusculares"] = {
1219112,
},
["Filo de la aniquilación"] = {
328880,
328971,
},
["Dummy Ping"] = {
263451,
},
["Destrucción de esencia"] = {
258860,
320338,
1245759,
},
["Rastro de ruinas"] = {
258883,
},
["Flema ponzoñosa"] = {
277201,
},
["Barrera vudú"] = {
259233,
},
["Montar cañón de Colina de la Vigilia"] = {
259311,
},
["Zona de arena"] = {
413329,
413332,
},
["Teletransporte: Falla de Telogrus"] = {
259377,
},
["Teletransporte: Tierras Fantasma"] = {
259553,
},
["Teleport to outside of Temple (DNT)"] = {
259563,
},
["Bloodbound Ledger - Missile - Left Hand - SCS"] = {
259588,
},
["Bloodbound Ledger - Missile - Right Hand - SCS"] = {
259591,
},
["Vueloalegre de Piesligeros"] = {
259658,
},
["Guja enorme"] = {
277373,
},
["¡Sin trampas!"] = {
259977,
},
["Golpe perspicaz"] = {
259990,
},
["Cosmético arcano"] = {
260259,
},
["Pulso arcano"] = {
260364,
260369,
277500,
423607,
1241462,
1243460,
1295977,
},
["Escudo de fuerza"] = {
260371,
260506,
},
["Salvaestelar"] = {
282766,
},
["Iris de enfoque"] = {
370843,
370844,
1232411,
1232412,
1244514,
1250185,
},
["Teletransporte: Velo del Destino - Isla 1"] = {
260866,
260867,
},
["Podredumbre espeluznante"] = {
261497,
},
["Más rápido"] = {
294701,
},
["Regresar"] = {
361227,
366150,
369500,
371806,
371807,
371838,
387642,
403760,
455962,
461526,
471078,
1262257,
},
["Juguete para gatos perdido"] = {
261361,
261362,
},
["Manarañazo"] = {
261365,
},
["Manaminino"] = {
261366,
261367,
261368,
261369,
},
["Orbe ominoso"] = {
261370,
},
["Arena penetrante"] = {
387217,
},
["Sable filoso"] = {
277399,
},
["Golpe cargado"] = {
365572,
},
["Eliminar"] = {
365298,
},
["Montar demoledor"] = {
262376,
},
["Expulsado"] = {
401505,
},
["Acometida tenebrosa"] = {
277523,
},
["Azote mental"] = {
262794,
1215916,
},
["Lanzamiento de pluma"] = {
262890,
},
["Lanzamiento de papel"] = {
262894,
},
["Trofeo más preciado: Invocar a Cebo"] = {
278522,
},
["No Movement Spell Aura"] = {
262923,
},
["No Arc Blade Spell Aura"] = {
262943,
},
["Dardo entumecedor"] = {
277356,
},
["Matriz de poder"] = {
263372,
263420,
263426,
263433,
},
["Arrojar Matriz de poder"] = {
263416,
},
["Fisiología imperfecta"] = {
263436,
},
["Estallido de reoriginación"] = {
263503,
273251,
281444,
},
["Piel de obsidiana"] = {
306005,
306070,
314803,
314907,
},
["Potenciación arcana"] = {
298375,
382554,
382558,
382591,
474407,
1254550,
},
["Remolino elemental"] = {
268956,
},
["Sed predadora"] = {
1213511,
1215617,
1220714,
},
["Arcano ancestral"] = {
264672,
264673,
304048,
},
["Chispa de titán"] = {
264954,
},
["Tromba de escarcha"] = {
264972,
264973,
264986,
264988,
264990,
264998,
},
["Vientos de invierno"] = {
357348,
},
["Liberar carga"] = {
325544,
},
["Galvanizar"] = {
1284525,
1284526,
1284527,
1284528,
1284529,
1284530,
1284532,
1284533,
1287199,
1287201,
},
["Chispa caótica"] = {
325427,
326386,
},
["Alma agotada"] = {
335737,
},
["Infusión: intelecto"] = {
266488,
},
["Power Bar Test"] = {
267021,
},
["Poderío del Vacío"] = {
1241715,
},
["Machaque descomunal"] = {
1230144,
1231195,
1242095,
1242097,
},
["Montar meca"] = {
267443,
},
["Krolusko de batalla"] = {
267456,
272731,
},
["Portal: Zuldazar"] = {
267663,
268778,
271204,
299895,
},
["Red de defensa"] = {
267821,
},
["Portal: Boralus"] = {
267877,
268969,
281400,
288621,
299651,
},
["Resguardo de presteza"] = {
1271317,
},
["Succionar calapinoso"] = {
267917,
267918,
},
["Ride Vehicle"] = {
273368,
275701,
283807,
289030,
289331,
289332,
},
["Haz defensivo de Uldir"] = {
268253,
275432,
275445,
},
["Salva siniestra"] = {
268443,
268940,
},
["Protocolo de reparación de emergencia"] = {
268444,
1214708,
},
["NOT USED"] = {
276704,
},
["Seat 1 Jamboya's Boat"] = {
268726,
268729,
},
["Artillería inestable"] = {
268774,
269015,
},
["Portal: Sala de Comunión"] = {
268780,
},
["Cañón de fuerza"] = {
268865,
268872,
},
["Mente estimulada"] = {
268880,
},
["Artillería pesada"] = {
273716,
273718,
273720,
273721,
280934,
},
["Escudo de plasma miniaturizado"] = {
269120,
},
["Entrégate al Vacío"] = {
1261423,
1261442,
},
["Recoger Matriz de poder"] = {
269455,
},
["Triciclo de guerra"] = {
269564,
269868,
},
["Explosión de azerita"] = {
272343,
282694,
283363,
283367,
},
["Portal: Asedio de Lordaeron"] = {
269811,
},
["Haz de polimorfia"] = {
269903,
},
["Desplazamiento vertical"] = {
269925,
276722,
},
["Portal: Silithus"] = {
270193,
305296,
},
["Montar carreta"] = {
319356,
},
["Fase de muerte"] = {
270429,
},
["Misil espiritual"] = {
1215038,
},
["Efusión de azerita"] = {
302799,
302800,
},
["Tromba de azerita"] = {
271933,
271934,
},
["Bestia de guerra kodo"] = {
270984,
},
["Portal: Kul Tiras"] = {
271210,
282609,
},
["Descargas arcanas"] = {
271694,
},
["Embate elemental"] = {
271713,
},
["Cañón de azerita"] = {
277751,
277752,
284577,
286915,
286916,
304188,
304200,
},
["Fin"] = {
395721,
395722,
},
["Teletransporte: Atal'Dazar"] = {
272256,
},
["Teletransporte: Reposo de los Reyes"] = {
272261,
1289778,
},
["Teletransporte: Puerto Libre"] = {
272262,
},
["Teletransporte: Santuario de la Tormenta"] = {
272263,
},
["Teletransporte: Asedio de Boralus"] = {
272264,
272265,
},
["Teletransporte: Templo de Sethraliss"] = {
272267,
1289782,
},
["Teletransporte: EL FILÓN"] = {
272268,
},
["Teletransporte: Bardoma"] = {
272269,
},
["Teletransporte: Tol Dagor"] = {
272270,
},
["Teletransporte: Mansión Tarjasenda"] = {
272271,
},
["Teletransporte: Uldir"] = {
272280,
},
["Teletransporte: MADRE"] = {
272288,
},
["Teletransporte: Elemental de sangre"] = {
272289,
},
["Teletransporte: Zek'voz"] = {
272290,
},
["Teletransporte: Devorador fétido"] = {
272291,
},
["Teletransporte: Zul"] = {
272292,
},
["Teletransporte: Mythrax"] = {
272293,
},
["Teletransporte: G'huun"] = {
272294,
},
["Expulsión de azerita"] = {
272342,
},
["Ventilar azerita"] = {
272350,
},
["Artillería de avistadores"] = {
272421,
272422,
272426,
471578,
471580,
},
["Ruina inminente"] = {
364348,
387158,
},
["Fantasmal"] = {
272716,
1238099,
},
["Estrella en caída"] = {
272873,
},
["Azerita"] = {
275760,
275762,
295051,
296707,
302867,
},
["Matriz inestable"] = {
273203,
},
["Aura de logro"] = {
273224,
},
["Aluvión arcano"] = {
1284739,
1284740,
},
["Seat 1 Bunny Bubble"] = {
273304,
},
["Tormenta cerebral"] = {
273329,
288466,
},
["Poder lunar"] = {
288216,
},
["Teletransporte: Boralus"] = {
281403,
},
["Golpe de la luna"] = {
273901,
},
["Profundidades impetuosas"] = {
277601,
277603,
},
["Seat 1 Boat (Horde)"] = {
274160,
},
["Arenas cambiantes"] = {
413984,
},
["Seat 1 Boat (Alliance)"] = {
274491,
},
["Explosión de matriz"] = {
274534,
274536,
},
["Poción de azerita"] = {
274688,
},
["Nova del Vacío"] = {
1234195,
},
["Pisotón de furia"] = {
368376,
368377,
},
["Armadura espiritual"] = {
274969,
},
["Interrupción de combate"] = {
274985,
274988,
},
["Cuero rúnico"] = {
275140,
},
["Aliento feérico"] = {
280620,
280621,
},
["Seat 1 Void Bunny"] = {
275275,
},
["Humo de azerita"] = {
275613,
},
["Barrendero gigante"] = {
275884,
275885,
},
["Montar a Alapresta"] = {
276761,
},
["Disipar sigilo"] = {
276679,
},
["Descarga de arcos"] = {
276791,
276829,
276834,
},
["Claridad"] = {
1216178,
},
["Devastación arcana"] = {
277017,
277020,
277022,
},
["Vientos abisales"] = {
277055,
381585,
},
["Portal: Tuercespina"] = {
277125,
},
["Portal: Fiordo Aquilonal"] = {
277126,
},
["Insignia de Gladiador"] = {
277181,
345230,
},
["Escalonado"] = {
277190,
277191,
277197,
},
["Saeta frioarcana"] = {
277218,
},
["Golpe de hechizo"] = {
277221,
},
["Balas de azerita"] = {
277251,
277252,
280610,
280611,
288142,
288143,
},
["Destrucción arcanética"] = {
277281,
},
["Saeta de arcanosangre"] = {
277308,
},
["Aliento de geoarcano"] = {
277361,
},
["Subyugación potenciada"] = {
277365,
},
["Trampa - Montar"] = {
277377,
},
["Choque de hechizo"] = {
277391,
},
["Púas de azerita empaladoras"] = {
277414,
},
["Disparo de azerita"] = {
277441,
299723,
},
["Artillería de azerita"] = {
277465,
},
["Cercenamiento"] = {
1266946,
1274455,
1275057,
1275429,
1275539,
1276173,
1276202,
1286897,
},
["Runa de aceleración"] = {
277484,
277485,
},
["Pisotón tembloroso"] = {
365961,
},
["Nova de arcanosangre"] = {
277633,
},
["Furia infinita"] = {
413622,
413623,
},
["Poder desencadenado"] = {
296894,
302465,
},
["Metralla lunar"] = {
279641,
},
["Conocimiento prohibido"] = {
371352,
371356,
371357,
371358,
389842,
394766,
},
["Portal: Ventormenta, muelles"] = {
278851,
},
["Armamento místico animado"] = {
279057,
279059,
},
["Acelerar el tiempo"] = {
279067,
},
["Backup Spell [DNT]"] = {
358668,
358669,
359066,
359067,
359068,
},
["Portal: Astranaar"] = {
279624,
},
["Destino acelerado"] = {
279787,
279794,
279801,
279805,
},
["Dentro de Spud"] = {
279819,
},
["En la mano de Donk"] = {
279832,
},
["Potenciar el Corazón"] = {
280028,
280102,
280442,
280584,
},
["Potenciando el Corazón"] = {
279990,
280025,
},
["Eco del tiempo"] = {
280057,
281224,
281225,
281629,
},
["Apocalipsis eficiente"] = {
280267,
280268,
280269,
},
["Venganza rápida"] = {
280288,
280289,
280290,
280291,
},
["Déjame en paz"] = {
280315,
280318,
280319,
280339,
280343,
280344,
},
["Salva de azerita"] = {
280418,
280612,
288144,
},
["Matriz láser"] = {
280705,
},
["Visión en el tiempo"] = {
280641,
},
["Conocimiento de almanaque de abejas desaparecidas"] = {
280670,
},
["Ojo crítico de Landoi"] = {
280672,
},
["Espíritu de los kaldorei"] = {
281126,
},
["Larry Test Polymorph Morag Brute"] = {
281383,
},
["Dread Volley"] = {
281393,
},
["Portal: Dazar'alor"] = {
281402,
},
["Teletransporte: Dazar'alor"] = {
281404,
},
["Reverberar"] = {
281482,
},
["Escrutinio de Landoi"] = {
281545,
},
["Epifanía de Landoi"] = {
281546,
},
["Módulo de precisión"] = {
281791,
},
["Capacitador de repetición"] = {
281792,
},
["Artilugio de eficacia"] = {
281794,
},
["Circuito adaptador"] = {
281795,
},
["Carga de azerita"] = {
454439,
},
["Rompebots"] = {
281944,
290091,
},
["Quimera kaldorei"] = {
282301,
},
["Usar armas de la nave"] = {
282357,
},
["Portal: Exodar"] = {
282498,
},
["Regreso temporal"] = {
282506,
},
["Portal: Camino Antiguo de Mercaderes"] = {
282603,
},
["Explosión de azerita inestable"] = {
282624,
},
["Escupitajo lunar"] = {
282763,
},
["Pellejo de naga"] = {
282771,
298461,
},
["Luz feérica"] = {
282798,
},
["Arrojar grog"] = {
283138,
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
["Prueba de fuego"] = {
284058,
},
["Alteración temporal inestable"] = {
284206,
},
["Redireccionamiento mágico"] = {
284264,
},
["Uldir Defensive Beam"] = {
284631,
},
["Fulgor de la tumba"] = {
284796,
},
["Cadencia de los deshuesados"] = {
284797,
},
["Luz estelar petrificante"] = {
285441,
},
["Fragmento de Vesara"] = {
285724,
287498,
},
["Teleport: Dwarf Paladin"] = {
285930,
},
["Teleport: Zandalari Paladin"] = {
285931,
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
["Teleport: Sea Priest Harbor"] = {
286052,
},
["Teleport: Jaina"] = {
286053,
},
["Viajando en caravana"] = {
286224,
},
["Imprecación de Gladiador"] = {
363715,
},
["Sujetado por el Cosechador"] = {
286406,
},
["Teletransporte: Mekkatorque"] = {
286519,
},
["Teletransporte: banda de Zuldazar"] = {
286635,
},
["Teletransporte: Crisol de Tormentas"] = {
286637,
},
["Municiones de azerita"] = {
286801,
},
["Cetro de potenciamiento"] = {
286849,
},
["Portal: Puerto de Zandalar"] = {
286854,
},
["Drew Test"] = {
286914,
},
["Fisura congelada"] = {
287084,
},
["Generador de agujeros de gusano"] = {
287098,
287226,
287952,
288232,
},
["Descombobulación"] = {
287167,
},
["Evil Twin Force Cast"] = {
287222,
},
["Manantial de maná"] = {
287261,
},
["Poner a punto"] = {
287293,
290338,
},
["Fin inevitable"] = {
1261409,
},
["Desplazamiento caótico"] = {
289383,
},
["Aspiradora de azerita"] = {
287635,
},
["Fragmentos de caos"] = {
387387,
},
["Meteoro de caos"] = {
288081,
288082,
},
["Pensamiento raudo"] = {
288126,
},
["Ralentización superior"] = {
288599,
},
["Imagen prismática"] = {
288715,
288734,
288747,
289589,
},
["Golpe de eclipse"] = {
288891,
},
["Ráfaga caótica"] = {
289393,
290358,
1214959,
},
["Montar con estilo"] = {
289433,
1213951,
},
["Generador de campo de defensa"] = {
289737,
},
["Luz de luna abrasadora"] = {
289774,
},
["Golpe menguante"] = {
289822,
},
["Cólera nocturna"] = {
289823,
},
["Decreto de la reina: Retorno"] = {
290027,
},
["Núcleo purificado"] = {
361489,
},
["Furia de la guerrera nocturna"] = {
290285,
},
["Electrozap 5000"] = {
290525,
},
["Arma 4"] = {
290588,
290638,
},
["Explosión fantasmal"] = {
291406,
},
["Quemadura arcana"] = {
1222202,
},
["Medio de Obstrucción Letal y Escudo de Seguridad Transversal Atómico"] = {
291838,
},
["Entrega especial de Ricket"] = {
292672,
},
["Campo nulificador"] = {
303848,
303850,
},
["Tromba energética"] = {
292713,
368076,
368077,
},
["Portal: Embajada de Ventormenta"] = {
293013,
1242136,
},
["Teletransporte: Orgrimmar"] = {
293017,
453339,
1242025,
1289678,
},
["Resguardo inquebrantable"] = {
293030,
296003,
296004,
296031,
296032,
310422,
310426,
},
["Pulso de supresión"] = {
293031,
296203,
300009,
300010,
},
["Desmaterializador armónico"] = {
293512,
306393,
312058,
},
["Perspicacia arcana"] = {
293705,
},
["Ráfaga esencial"] = {
359618,
361519,
369299,
392268,
417402,
430835,
},
["Desangrado"] = {
356372,
},
["Electrocución arqueada"] = {
1229510,
},
["Desincronizar"] = {
362313,
},
["Arena en fase"] = {
294493,
},
["Robo temporal"] = {
294499,
294500,
294502,
},
["Mano de Navarrogg"] = {
294729,
},
["Lanzafuerza"] = {
294897,
},
["Esfera de supresión"] = {
294909,
294912,
},
["Dados encantados"] = {
295062,
},
["Cerebro galáctico"] = {
295064,
},
["Tirada lenta"] = {
295109,
295150,
},
["Esquivo maestro"] = {
295110,
},
["Premios relucientes"] = {
295112,
},
["Sable reluciente"] = {
295113,
},
["Temple de acero"] = {
295127,
},
["Pulsera escudo"] = {
295145,
},
["Teletransporte a las Cámaras Escarlata"] = {
295330,
},
["Phantasma protector"] = {
295969,
295971,
},
["Eco de Azeroth"] = {
295980,
},
["Caparazón de guardián"] = {
296038,
296104,
310425,
310442,
310443,
},
["Pulso oscuro"] = {
328137,
},
["Artificio del tiempo"] = {
296081,
296089,
296091,
296102,
296103,
299885,
299887,
},
["Atadura de energía"] = {
330884,
},
["Trampa de borrasca"] = {
296506,
296508,
296509,
300098,
},
["Detonación de N.U.K.L.E.A.R. Mk. II"] = {
296533,
296541,
304719,
},
["Separación de poder"] = {
296704,
296716,
},
["Disco de guardián"] = {
296721,
},
["Módulo de aprisionamiento N.U.K.L.E.A.R."] = {
296801,
296803,
},
["Estrambótico N.U.K.L.E.A.R."] = {
296925,
296927,
296928,
},
["Vínculo de azerita"] = {
296944,
},
["Azerita expuesta"] = {
297201,
297203,
297206,
},
["Explotador de Apaleanalgas"] = {
297974,
},
["Rayo caótico"] = {
298079,
},
["Energías en fuga"] = {
298159,
298171,
298214,
298236,
298322,
298323,
},
["Lanza cargada"] = {
321034,
322137,
},
["KRISPYR"] = {
298326,
},
["Poder de la esencia"] = {
298423,
},
["Alma drenada"] = {
335550,
},
["Larry Test Polymorph Centaur"] = {
298575,
},
["Orbes arcanos"] = {
298787,
},
["Phantasma astral"] = {
298789,
},
["Llamar"] = {
299094,
302141,
303797,
303799,
342187,
343423,
1232309,
1261697,
1261702,
},
["Conducir modelo W"] = {
299134,
},
["Inmune"] = {
299144,
},
["Arcana inestable"] = {
382055,
1232900,
},
["¡Marchen!"] = {
303480,
305399,
},
["Sanción"] = {
299276,
},
["Portal: Nazjatar"] = {
299873,
300292,
},
["Explosión nulificadora"] = {
299925,
},
["Fallo catastrófico"] = {
385572,
},
["Teletransporte de Cromi"] = {
343942,
},
["Teletransporte: Operación: Mecalópolis"] = {
300433,
},
["Teletransporte: Salida de calabozo de Mecalópolis"] = {
300481,
},
["Portal de realidad"] = {
300584,
302219,
},
["Misil nuclear de prueba"] = {
300669,
},
["Teletransporte: Radiancia de Azshara"] = {
300710,
},
["Teletransporte: Behemoth de Aguasnegras"] = {
300711,
},
["Teletransporte: Lady Aspafresno"] = {
300712,
},
["Teletransporte: El Criadero"] = {
300713,
},
["Teletransporte: Consejo naga"] = {
300720,
},
["Teletransporte: Za'qul"] = {
300723,
},
["Teletransporte: Azshara"] = {
300724,
},
["Teletransporte: Banda de Nazjatar"] = {
300775,
},
["[DNT] Knockback"] = {
1231114,
},
["Repetir presentación"] = {
301169,
304410,
},
["Explosión controlada"] = {
301424,
301425,
305787,
},
["Vínculo esencial"] = {
1243162,
},
["Cohete de Norbit"] = {
302022,
302147,
},
["[DNT] Teleport"] = {
467226,
470798,
470860,
472066,
},
["Arcanoengendro desatado"] = {
302171,
302176,
302177,
},
["Caos próximo"] = {
302191,
302193,
302203,
302207,
},
["Cólera arcana"] = {
302270,
},
["Imagen inestable"] = {
302280,
},
["Descarga dividida"] = {
302282,
},
["Imagen arcana"] = {
302410,
1297745,
},
["Base de uso de Mini Azeroth"] = {
302414,
},
["Teletransporte: El Palacio Eterno"] = {
302415,
},
["Engendración de Thalyssra"] = {
302492,
},
["Segunda oportunidad de Mini Azeroth"] = {
302501,
},
["En resguardo"] = {
302761,
302762,
},
["Tempestad arcana"] = {
302769,
302774,
},
["Esquirlas de azerita"] = {
302816,
302819,
},
["Escudo inagotable"] = {
302878,
},
["Potencia prodigiosa"] = {
302995,
303017,
303018,
},
["Corazón arcano"] = {
303209,
303210,
},
["Formen filas"] = {
303227,
},
["Reino de la Fantasía"] = {
303266,
},
["Resonancia entorpecedora"] = {
303316,
303318,
},
["Llevando azerita sin procesar"] = {
303408,
303423,
},
["Arrojar azerita sin procesar"] = {
303427,
},
["Tormenta de la Eterna"] = {
303722,
303725,
303726,
303731,
},
["Aguacero arcano"] = {
303833,
303879,
303880,
303881,
388884,
388885,
388887,
388888,
388889,
388895,
388898,
388899,
},
["Anillo de amante maldito"] = {
304924,
304925,
},
["Púa arcana"] = {
304186,
},
["Zarandeo arcano"] = {
304475,
1217556,
},
["Agotamiento arcano"] = {
304482,
},
["Sobrecarga mágica"] = {
304738,
},
["Chispa arcana"] = {
304810,
304811,
},
["Ecos de Mardivas"] = {
304927,
},
["Tañido divino"] = {
304971,
},
["Pergamino de Elchaver"] = {
305006,
305007,
},
["Portal arcano"] = {
387427,
},
["Lente de Elchaver"] = {
305052,
305053,
308193,
352072,
352099,
355698,
355699,
},
["Acuerdo de prisionero"] = {
305293,
305295,
},
["Cerrojo arcano"] = {
305885,
1293530,
},
["Ritual prohibido"] = {
306290,
},
["Maná prohibido"] = {
306295,
306296,
310611,
315305,
315306,
},
["Arremetida espectral"] = {
306538,
},
["Zambullida furiosa"] = {
306642,
306644,
},
["Valle de la pureza"] = {
306701,
307065,
},
["Decreto elíseo"] = {
306830,
307046,
327839,
339893,
339894,
394985,
},
["Don del Vacío"] = {
1272847,
},
["Poción de lucidez temporal"] = {
307423,
},
["Chispa radiante"] = {
307443,
307747,
314450,
376103,
376105,
},
["Vulnerabilidad a Chispa radiante"] = {
307454,
376104,
},
["Lanza de Bastión"] = {
307865,
307871,
307954,
307961,
307963,
},
["Caparazón agrietado"] = {
1279516,
},
["Visual de Lanza de Bastión"] = {
308062,
},
["Ráfaga de ánima"] = {
337210,
339450,
},
["Flecha resonante"] = {
308491,
308495,
308498,
314559,
},
["Paso estelar"] = {
308791,
},
["Erupción inestable"] = {
359689,
360730,
360734,
360737,
367109,
},
["Toque arcano"] = {
1248435,
1248447,
},
["Campo de proyección mental"] = {
308973,
},
["Reubicación"] = {
351057,
},
["Lanza agthiana"] = {
309555,
},
["Vigor ascendido"] = {
383892,
},
["Descarga ilusoria"] = {
373932,
433029,
},
["Puerta de escape"] = {
309963,
321335,
},
["Agarre del Vacío"] = {
1250055,
},
["Security Bypassed Visual"] = {
310328,
},
["Armas de orden"] = {
310454,
311054,
311075,
311123,
314473,
387181,
387184,
},
["Botas de redistribución de velocidad"] = {
322227,
},
["Cañón de interferencia gravimétrica"] = {
321635,
},
["Mutador dimensional"] = {
321405,
321422,
},
["Electrosalto"] = {
321419,
},
["Vindicador de daños"] = {
321473,
},
["Radiancia de Azeroth"] = {
310564,
310565,
316271,
318741,
318744,
318761,
318762,
318763,
318764,
},
["Oleada de ánima"] = {
323373,
331997,
},
["Embate cargado"] = {
368465,
368712,
382768,
382780,
382783,
},
["Anulación - Mostrar poder"] = {
394104,
},
["Descarga de ánima"] = {
343622,
358604,
364236,
364241,
},
["Teletransporte: Banda de N'Zoth"] = {
311219,
},
["Teletransporte: Wrathion"] = {
311227,
},
["Teletransporte: Maut"] = {
311228,
},
["Teletransporte: Profeta Skitra"] = {
311230,
},
["Teletransporte: Ka'zir y Zek'tix"] = {
311232,
},
["Teletransporte: Inquisidora oscura Xanesh"] = {
311233,
},
["Teletransporte: Vexiona"] = {
311234,
},
["Teletransporte: Shad'har, el insaciable"] = {
311235,
},
["Teletransporte: Il'gynoth, Corrupción renacida"] = {
311236,
},
["Teletransporte: Ra-Den, el Despojado"] = {
311237,
},
["Teletransporte: Drest'agath"] = {
311238,
},
["Teletransporte: Caparazón de N'Zoth"] = {
311239,
},
["Teletransporte: Mente de N'Zoth"] = {
311240,
},
["Tótem de carillón"] = {
311293,
324386,
324519,
324520,
324522,
324549,
356790,
356791,
},
["Resolución volátil"] = {
311638,
},
["Salto celestial a los Claros de Tirisfal"] = {
311695,
},
["La barrera eterna"] = {
312129,
312137,
312138,
312139,
312140,
312141,
312143,
312144,
312145,
312146,
312147,
312148,
},
["Latido oscuro"] = {
312183,
},
["Corazón oscurecido"] = {
312186,
},
["Cadenas para los indignos"] = {
312202,
},
["Diezmo arrasador"] = {
312321,
312379,
312397,
312420,
314462,
},
["Mirada de inquisidor"] = {
386401,
386402,
386448,
},
["Aligerar"] = {
312749,
333724,
333756,
333757,
},
["Correo"] = {
346289,
346291,
},
["Espíritus afines"] = {
326434,
326967,
327097,
},
["Favor de los ascendidos"] = {
325013,
},
["Reprimenda resonante"] = {
323547,
323558,
323559,
323560,
354835,
354838,
394136,
394138,
394140,
},
["Escupir ánima"] = {
313031,
},
["Recolectar"] = {
362052,
},
["Bombardeo kyriano"] = {
323518,
},
["Jabalina de ánima"] = {
313338,
352117,
},
["Agotamiento de ánima"] = {
313439,
335158,
335159,
335160,
335161,
344421,
344422,
},
["Orbe cargado"] = {
384651,
},
["Bomba de ánima activada al morir"] = {
313576,
},
["Un corcel noble"] = {
313715,
},
["Plegaria de hechicero"] = {
335752,
},
["Destrucción espiritual"] = {
417569,
417577,
417582,
417590,
1250010,
},
["Dudas persistentes"] = {
322817,
},
["Poder cambiante"] = {
382440,
382445,
},
["Espejos de tormento"] = {
345417,
},
["Estallido de poder"] = {
314823,
},
["Estallido lumínico"] = {
314935,
},
["Corona de los cosechadores"] = {
332853,
},
["Descarga valiente"] = {
315454,
342168,
348019,
},
["Reflejo astral"] = {
316367,
},
["Reflejo de llamas y sombras"] = {
316386,
},
["[DNT] Ride Vehicle"] = {
1281731,
1296129,
},
["Tromba de ánima"] = {
316886,
337970,
339025,
},
["Portal: Corona de Hielo"] = {
316980,
},
["Estrellas infinitas"] = {
317262,
317265,
318489,
318490,
1227217,
1227218,
},
["[DNT] Arcane Bolt"] = {
317562,
},
["[DNT] Trap Triggered"] = {
317599,
},
["Veneno de las Fauces"] = {
317626,
},
["Veneno insidioso"] = {
317661,
323636,
357532,
},
["Latigazo oscuro"] = {
317959,
338917,
},
["Carga de conocimiento"] = {
317963,
},
["Horizonte de eventos"] = {
362206,
363735,
411164,
1233968,
},
["Sobrecarga de ánima"] = {
324307,
},
["Esfera purificadora"] = {
319142,
},
["Cáliz rebosante"] = {
357747,
},
["Trampa de desplazamiento"] = {
320834,
},
["Remolino de ánima"] = {
319623,
},
["Oleada de esencia"] = {
320862,
},
["Aliento de ánima"] = {
319910,
},
["Ánima crepitante"] = {
319995,
320006,
},
["Portal: Pisos de Oribos"] = {
320076,
},
["Portal: Oribos Floors - Down"] = {
320082,
},
["Portal: Oribos"] = {
320160,
344597,
344598,
359102,
359473,
},
["Portal: Sagrario de Ardenweald"] = {
320166,
},
["Ardid explosivo"] = {
320230,
320232,
},
["Ola explosiva desplazada"] = {
320329,
320723,
320727,
320730,
},
["¡Desconcertar!"] = {
320640,
},
["¡Revela!"] = {
320641,
},
["Invocar cristal de poder"] = {
320787,
326899,
},
["Paradoja del rompetiempo"] = {
356346,
},
["Campo de ánima"] = {
323792,
333153,
345535,
345536,
},
["Enfocar magia"] = {
321358,
321363,
334180,
},
["Recargar ánima"] = {
327416,
},
["Adepto de maná"] = {
321526,
},
["Descarga de feeris"] = {
337406,
},
["Persecución del portador"] = {
321759,
329779,
},
["Artillería empírea"] = {
323372,
345540,
},
["Ardid explosivo localizado"] = {
342961,
342962,
},
["Hoja de ánima"] = {
322146,
},
["Jabalina cargada"] = {
322193,
325359,
327135,
337484,
338352,
},
["Carrera de carretilla"] = {
337338,
},
["[DNT] Periodic Dummy Ping + Threat Mod"] = {
322349,
353080,
},
["Apoyo aéreo"] = {
322435,
},
["Confundido"] = {
401905,
403202,
},
["Acometida onírica"] = {
322745,
338800,
},
["Tromba fervorosa"] = {
322772,
},
["Alafuria"] = {
324919,
},
["Lanza de la Arconte"] = {
351488,
352719,
352720,
},
["Runa de ánima"] = {
322940,
323002,
323050,
338803,
340731,
340732,
340740,
345463,
},
["Resonancia maléfica"] = {
323096,
},
["[DNT] Missile"] = {
323094,
323099,
},
["Tormenta estelar de ánima"] = {
323123,
323133,
323136,
345493,
345498,
345504,
},
["Tono puro"] = {
323132,
},
["Cornada de ánima"] = {
323155,
},
["Renovación de ánima"] = {
323229,
338802,
},
["Sentencia de Xandria"] = {
323366,
},
["Cólera de Xandria"] = {
323367,
},
["Desvitalizar"] = {
323531,
},
["Portal de necrópolis"] = {
323585,
},
["La cacería"] = {
370965,
370966,
370969,
370970,
370971,
1227823,
1227846,
1246167,
1246168,
1246169,
},
["Escupitajo de las Fauces"] = {
323642,
},
["Relámpagos arcanos"] = {
323687,
323688,
323690,
323722,
323732,
1225006,
1227794,
},
["Impacto residual"] = {
323739,
},
["Semblante efímero"] = {
323741,
},
["Buscador oscuro"] = {
323804,
},
["Explosive Contrivance Charge Bar"] = {
323812,
},
["Explosive Contrivance Energy Bar"] = {
323815,
},
["Muerte de un progenitor"] = {
323995,
},
["Portal de Ardenweald"] = {
324015,
},
["Destello enceguecedor"] = {
324205,
364905,
},
["Celda de contención"] = {
345990,
348006,
},
["Kill Credit [DNT]"] = {
420957,
472258,
472974,
472975,
1220630,
},
["Tromba atenuada"] = {
324370,
342654,
},
["Lanza cargada de ánima"] = {
324483,
},
["Marcha prensil"] = {
324509,
324510,
324512,
},
["Flechas de ánima"] = {
324541,
},
["Pisotón cargado"] = {
324608,
},
["Flecha de ánima"] = {
324661,
324664,
},
["Plasma ionizado"] = {
324662,
},
["Nova ascendida"] = {
325020,
325041,
},
["Llama valiente"] = {
325119,
327131,
342543,
},
["Glifo de destrucción"] = {
325236,
325324,
325331,
325361,
},
["Disparo de ánima"] = {
325233,
},
["Golpe ralentizante"] = {
325256,
},
["Ráfaga ascendida"] = {
325283,
325315,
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
["Erupción ascendida"] = {
325326,
347625,
},
["Fragmentos destructivos"] = {
325351,
325357,
},
["Carga de ira"] = {
325385,
},
["Ralentización acumulativa de Disparo atrapante"] = {
325397,
},
["Chispa de hiperluz"] = {
325399,
350796,
355922,
},
["Liberar cargas"] = {
325498,
},
["Voluntad imperecedera"] = {
325564,
325568,
325570,
},
["Jabalinas leales"] = {
325591,
327132,
},
["Colapso cósmico"] = {
1234265,
1234269,
},
["Teletransporte: Salones de Expiación"] = {
348534,
},
["Picked Up Orb Cosmetics"] = {
325954,
},
["Recuerdos destrozados"] = {
326123,
326124,
},
["Recuerdo atormentador"] = {
329437,
},
["Chaotic Spark Proc Aura"] = {
326391,
},
["Salva de jabalinas leales"] = {
326392,
326393,
},
["Potenciar lazo"] = {
326446,
326462,
326647,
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
},
["Tono tranquilizador"] = {
326552,
326555,
},
["Robar recuerdos"] = {
326619,
326633,
},
["Potenciamiento afín"] = {
327022,
327139,
338411,
338525,
344991,
},
["Protección afín"] = {
327037,
},
["Enfoque afín"] = {
327071,
327148,
327149,
},
["Carga de ánima"] = {
327246,
327247,
327248,
327249,
327251,
327252,
327253,
},
["Marca de penitencia"] = {
327255,
},
["Ventilar ánima"] = {
327256,
},
["Explosión de ánima cargada"] = {
327262,
},
["Arma imbuida"] = {
327331,
},
["Distorsión cronológica"] = {
327355,
386540,
},
["Puño rebelde"] = {
327413,
},
["Conflicto interno"] = {
327647,
327648,
},
["Arma infundida"] = {
327653,
},
["Infundir arma"] = {
327655,
327660,
327662,
},
["Salva umbría"] = {
327693,
},
["Cosmética de Cristal de fantasmas"] = {
327886,
},
["Cristal de fantasmas"] = {
327887,
328133,
},
["Espíritus fugaces"] = {
340758,
},
["Oribos Intro - Teleport to Arbiter's Room"] = {
328075,
},
["Oribos Intro - Teleport From Arbiter's Room"] = {
328076,
},
["Explosión de muerte de alma"] = {
328092,
328822,
},
["Carne de cañón para la llama"] = {
342357,
},
["Devolver cristales de fantasmas"] = {
328134,
},
["Pasado, pisado"] = {
328868,
328900,
},
["Siempre para adelante"] = {
328258,
328925,
328926,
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
},
["Meditación de combate"] = {
328908,
328913,
328917,
345861,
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
["Lastimar"] = {
328302,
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
},
["Ánima vigorizante"] = {
328328,
},
["Secretos oscuros"] = {
328332,
328336,
},
["Ánima descargada"] = {
328404,
328406,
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
["Diminuendo"] = {
328458,
334811,
336420,
351733,
},
["Opresión"] = {
328453,
},
["Gracia de la Arconte"] = {
332645,
},
["Ascensión divina"] = {
329541,
},
["Traslación aniquiladora"] = {
328750,
},
["Devolver mazo del rompemundos"] = {
328972,
329775,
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
["Liberación de ánima"] = {
339768,
},
["Soltar orbe recogido - Frenado"] = {
329137,
},
["Raíz de extinción"] = {
329773,
329832,
},
["Falange indómita"] = {
329352,
},
["Disonancia de plano"] = {
329589,
},
["Alterar falla"] = {
329763,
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
330511,
},
["Galardones resonantes"] = {
329781,
330859,
},
["Falla de devorador"] = {
356018,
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
["Ataques valientes"] = {
329791,
330942,
330943,
330944,
330945,
331449,
347664,
},
["Semillas de extinción"] = {
329834,
},
["[DNT] Arcane Explosion"] = {
1300430,
1300447,
},
["Ride Droman (DNT)"] = {
329999,
347085,
},
["Treta hilarante"] = {
330003,
},
["Dispositivo cuántico inescrutable"] = {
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
},
["Acometida"] = {
362318,
},
["Saliva de devorador"] = {
330510,
},
["Rescatar alma"] = {
330515,
330517,
331581,
},
["Jabalina kyriana"] = {
330530,
342762,
},
["Mojo del tejehechizos"] = {
330556,
},
["Detonación ovina"] = {
330675,
},
["Gracia kyriana"] = {
330833,
},
["Conductos sobrecargados"] = {
330849,
},
["GGO - Test Spell - Vertical Impact"] = {
331124,
},
["Conexión profunda"] = {
331249,
331251,
},
["Oribos Teleport to Bastion TEMP"] = {
331323,
},
["Oribos Teleport to Revendreth TEMP"] = {
331328,
},
["Oribos Teleport to Ardenweald TEMP"] = {
331330,
333645,
},
["Oribos Teleport to Maldraxxus TEMP"] = {
331334,
},
["Arremetida valerosa"] = {
331498,
},
["Sigilo de claridad"] = {
331551,
},
["¡EXPLOTAR!"] = {
331543,
},
["Filtro de forjalita"] = {
331609,
332328,
},
["Aditivo cargado"] = {
331610,
332336,
},
["Abrazaderas de almacero"] = {
331611,
332505,
332507,
},
["Núcleo de esfera de corrientes reluciente"] = {
331612,
332423,
},
["Tiro perturbador"] = {
331717,
331719,
},
["Plumaje resiliente"] = {
331725,
337697,
},
["Materiales regenerativos"] = {
331726,
332744,
332766,
},
["Ataque piadoso"] = {
331781,
},
["Esencia devorada"] = {
332291,
},
["Teletransporte de Oribos a Orgrimmar"] = {
332475,
1282337,
},
["Teletransporte de Oribos a Ventormenta"] = {
332487,
},
["El momento de Bron"] = {
332514,
333961,
334048,
358136,
359384,
},
["Armadura de ánima de centurión"] = {
332516,
},
["Cañón de ánima"] = {
332525,
},
["Descarga vitalizadora"] = {
332526,
},
["Teleport: Waiter Vehicle [DNT]"] = {
332767,
},
["Tormenta succionante"] = {
332929,
384187,
384265,
},
["[DNT] Ping Rift"] = {
333611,
334379,
},
["Montando a Balthazar"] = {
333824,
},
["Martillo de génesis"] = {
333935,
333943,
347685,
},
["Ánima desbordante"] = {
339080,
},
["Actualizar marcador"] = {
334001,
},
["Ataduras del aspirante"] = {
334040,
},
["Mentoría"] = {
334066,
334067,
334068,
334069,
},
["Detonación del abismo"] = {
334625,
},
["Conductos destrozados"] = {
334718,
},
["Tormento de alma"] = {
1253703,
},
["Ataque de Xandria"] = {
334904,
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
},
["Orgullo tóxico"] = {
335030,
335031,
},
["¡Poder sobrecogedor!"] = {
335072,
},
["Recuerdos restrictivos"] = {
335251,
},
["Descarga de los Rechazados"] = {
335268,
},
["Ánima devorada"] = {
350010,
},
["Estrella polar de ascendiente"] = {
335576,
},
["Vigía de los sabios"] = {
335577,
335704,
335839,
347580,
347581,
},
["Carillón de la claridad"] = {
335578,
335812,
347628,
},
["Marcado para la recolección"] = {
335606,
},
["Ánima recogida"] = {
335610,
},
["Talismán de discordia"] = {
338129,
},
["Otra mitad"] = {
335691,
},
["Bastión de la Arconte"] = {
335806,
335809,
335816,
},
["Tono claro"] = {
335820,
335821,
335826,
},
["Cólera de la Reina"] = {
336003,
},
["Vaina de ánima inestable"] = {
336108,
},
["Reflejo cristalino"] = {
401211,
},
["Falla devoradora"] = {
336837,
358085,
358086,
358091,
358105,
},
["Ride Runestag (DNT)"] = {
336644,
},
["Flecha infundida"] = {
336729,
},
["Precisión abisal"] = {
336889,
383783,
},
["Derviche de ánima"] = {
336966,
336968,
337009,
337013,
337269,
345655,
345656,
345658,
345659,
345660,
345661,
},
["Semilla de ánima"] = {
337015,
337024,
337175,
},
["Vórtice de ánima"] = {
337036,
337115,
337118,
},
["Tormenta de ánima"] = {
337116,
337117,
},
["Nuevo recluta"] = {
337129,
},
["Energía desviada"] = {
337137,
382270,
382272,
},
["Artificio del Archimago"] = {
337244,
},
["Ensalmo de presteza"] = {
382294,
},
["Barrera de tempestad"] = {
337299,
382289,
382290,
},
["Ira entrópica"] = {
1237700,
},
["Grito del vigía"] = {
337520,
},
["Expulsión cargada"] = {
359313,
},
["Haz de hiperluz"] = {
346639,
},
["Protección solitaria"] = {
338018,
},
["Meditación solitaria"] = {
338035,
},
["Espíritu solitario"] = {
338041,
},
["Duda concentrada"] = {
338080,
},
["Potenciación solitaria"] = {
338142,
},
["Bombardeo mágico"] = {
338382,
339221,
},
["Visión clara de Oneth"] = {
339797,
},
["Ánima cargada"] = {
338731,
},
["Escape de forja"] = {
338789,
338790,
},
["Celeridad de fuego vil"] = {
338804,
389847,
},
["Regurgitación inestable"] = {
338844,
},
["Martillo de represalias"] = {
338925,
},
["Energías curativas"] = {
338927,
},
["Disipar protector"] = {
338954,
},
["Libertad demoníaca"] = {
339051,
},
["Ánima incendiaria"] = {
339103,
339107,
},
["Hora del té"] = {
1229293,
},
["Herida expuesta"] = {
339229,
},
["Guja dentada"] = {
390155,
},
["Oscuridad asfixiante"] = {
416238,
416857,
},
["Bozal de demonio"] = {
1266616,
},
["Percepción de Oneth"] = {
339800,
},
["Equilibrio de todas las cosas"] = {
339946,
394050,
},
["Mordedura de falince"] = {
339947,
},
["Flagelo metálico"] = {
339954,
},
["Conductos de purificación"] = {
340095,
340098,
},
["Giro de hoja de viento"] = {
340144,
},
["Ataques cargados"] = {
340148,
},
["Destello de ánima"] = {
340207,
},
["Alma descansada"] = {
340222,
},
["Diezmo de alma"] = {
340238,
},
["Corazón hambriento"] = {
340325,
340335,
},
["Tono purificador"] = {
340592,
},
["Palabra de Rechazados: Escudo"] = {
340885,
},
["Exoneración"] = {
341079,
342508,
},
["Eclipse total"] = {
341106,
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
["Lluvia cósmica"] = {
341116,
341120,
341122,
341126,
},
["Desafío de Kalisthene"] = {
341348,
},
["(DNT) Kindred Spirits"] = {
341982,
},
["Martillo de forjalita"] = {
343068,
},
["Lluvia de sabiduría"] = {
342150,
},
["Eco arcano"] = {
342231,
342232,
464515,
},
["Maestro del tiempo"] = {
342249,
},
["Trampa de agujero de gusano"] = {
342338,
342339,
342340,
},
["Aumento de velocidad de movimiento de espíritu fugaz"] = {
342364,
},
["Polvo de duendecillo"] = {
373573,
},
["Ráfaga de viento cargado de ánima"] = {
342428,
},
["Atenuación de estigia"] = {
342485,
},
["Tempestad de gujas"] = {
342817,
342857,
},
["Desatar poder"] = {
342854,
},
["Escudo de estasis"] = {
342874,
},
["Histornado"] = {
342880,
},
["Explosión colosal"] = {
342911,
},
["Filamentos de pureza"] = {
342983,
342993,
},
["Reprimenda del vigilante"] = {
342987,
},
["Arcana desatada"] = {
343041,
},
["Cañón de purificación"] = {
343056,
354667,
},
["Explosión de antorcha"] = {
343112,
},
["Cronómetro calibrado con precisión"] = {
343378,
},
["Cortes contritos"] = {
343413,
343437,
},
["Ataduras incorpóreas"] = {
343501,
},
["Espejo lazomaná"] = {
344244,
},
["Edicto de los Eternos"] = {
344530,
344532,
344536,
344537,
},
["Teletransporte: Oribos"] = {
344587,
},
["Anillo de amparo"] = {
345027,
345028,
},
["Campo de ánima estoico"] = {
345076,
345084,
},
["Polvodestello"] = {
345169,
},
["Spell Reflect Test"] = {
345127,
},
["Favor del campeón"] = {
345323,
},
["Emisor de campo de ánima"] = {
345531,
345534,
},
["Oleada empírea"] = {
345541,
345544,
},
["Bendición de serenidad"] = {
345620,
345634,
},
["Toque del aspirante"] = {
345667,
345668,
},
["Armadura de negociante"] = {
347993,
},
["Confiscar contrabando"] = {
345770,
},
["Medidas de seguridad"] = {
363164,
363165,
},
["Defensa a mano armada"] = {
346204,
},
["Raptado"] = {
346176,
},
["Envío rápido"] = {
346371,
},
["Quemadura de farol"] = {
346318,
},
["Trampa enmarañadora"] = {
346323,
},
["Líquidos derramados"] = {
346329,
},
["Bienes inestables"] = {
352542,
},
["Torrente salvaje"] = {
346411,
346413,
},
["Travesuras mágicas"] = {
346649,
},
["Dije de resistencia destinada"] = {
346841,
346849,
346864,
},
["Residuo alquímico"] = {
346844,
},
["Defensa potenciada"] = {
1234686,
},
["Palabra de regreso"] = {
358713,
},
["Infusor fantasmal"] = {
347234,
347235,
347236,
347237,
347238,
347239,
347240,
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
["Descenso dimensional"] = {
347407,
347408,
347410,
},
["Ira ilimitada"] = {
347519,
},
["Shuri"] = {
347481,
347485,
347610,
352241,
354447,
1245579,
1245583,
},
["Entrega inmediata"] = {
347771,
},
["Filtro de spam"] = {
347775,
},
["Armadura de torso rotativa"] = {
347964,
},
["Amplificación: Matriz de defensa"] = {
348082,
},
["Rearmado extremo"] = {
348372,
},
["Valor durmiente"] = {
348236,
},
["Campo de refracción"] = {
348334,
348339,
348340,
348353,
},
["Mirror Teleport"] = {
348362,
},
["Hechizo de aparición de núcleo de energía"] = {
348378,
},
["Rayo de amplificación: Defensa"] = {
348379,
348380,
},
["Misiles de Matriz de defensa"] = {
348382,
348383,
},
["Capa de Ve'nari persistente"] = {
348464,
},
["Falla de reanimación espectrofásica"] = {
348478,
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
["Interludio infinito"] = {
348568,
},
["Encantamiento en masa"] = {
348584,
},
["Broker Curator Teleport Impact [DNT]"] = {
348641,
},
["Análisis de amenaza"] = {
348784,
},
["GGO - Test - Line Attack"] = {
349795,
},
["DNT - Test Spell for Descriptions"] = {
349856,
},
["Invocar asesinos"] = {
351124,
351125,
351126,
351127,
},
["Alma fracturada"] = {
1221010,
},
["Precognición"] = {
377362,
},
["Resguardo de encantador"] = {
350269,
},
["Explosión de fragmentación"] = {
350389,
350391,
350492,
},
["Amplificación ofensiva"] = {
350444,
350445,
},
["Refracción de energía: Defensa"] = {
350450,
350513,
},
["Sobrecarga inestable"] = {
350457,
},
["Neutralización de amenaza"] = {
350496,
350498,
350502,
356090,
356103,
},
["Paso doble"] = {
431874,
460688,
1240213,
1240214,
},
["Chase with Danica (DNT)"] = {
350626,
350755,
},
["Montura babosa"] = {
350715,
350718,
},
["Energía en colapso"] = {
350804,
},
["Hora final"] = {
1253805,
},
["Sacudida de hiperluz"] = {
350858,
350875,
350885,
351080,
},
["Control de masas"] = {
350921,
},
["Ataque desorientador"] = {
352796,
},
["Vínculo de reliquia"] = {
351088,
},
["Fragmentación de energía"] = {
351095,
351096,
351099,
351101,
},
["Phase Transition"] = {
351104,
},
["Bombardeo de shurikens"] = {
351122,
},
["Unión progresiva"] = {
351146,
352498,
352527,
358879,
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
["Rearm Aura Check"] = {
351289,
},
["Montar centurión"] = {
351467,
},
["La esperanza es eterna"] = {
351489,
353192,
},
["Iluminar el camino"] = {
351491,
352981,
},
["Carga preternatural"] = {
351531,
351561,
},
["Nova de hiperluz"] = {
351646,
},
["Prisa temporal"] = {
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
["Técnica secreta de So'leah"] = {
351952,
351953,
368510,
368512,
},
["Maza estática"] = {
351961,
},
["Credenciales fraudulentas"] = {
351987,
},
["Active Energy Core A Player Trigger"] = {
352053,
},
["Protocolo de vigilancia"] = {
352054,
354245,
},
["Credenciales aceptables"] = {
352091,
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
["Sanación de primera clase"] = {
352273,
},
["Entrega de primera clase"] = {
352274,
},
["Unstable Energy Trigger A"] = {
352376,
},
["Lazo energizante"] = {
352385,
},
["Explosiones de falla"] = {
352390,
352393,
355331,
},
["Reunir a los agentes de vigilancia"] = {
352391,
},
["Elemental postal miniatura en un sobre"] = {
352436,
352452,
352540,
},
["Fisión"] = {
352589,
1231194,
},
["Poder inexplicable"] = {
352601,
352603,
352604,
352605,
352606,
},
["Crear centinela"] = {
352660,
},
["Attack Sentry Creature Visuals"] = {
352661,
},
["Fuego de centinela"] = {
352664,
352665,
365305,
365307,
},
["Redirección incidental"] = {
352705,
},
["Crepitación"] = {
390302,
},
["Teletransporte de Tal-Galan"] = {
352822,
},
["Lluvia de estrellas cósmica"] = {
360890,
360892,
360893,
360894,
},
["Ride with Danica to Korthia (DNT)"] = {
353113,
},
["Esferarcana"] = {
353128,
353129,
353132,
361383,
361384,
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
["Campo de comunicación permitida"] = {
353262,
353340,
},
["Comunicación permitida"] = {
353269,
},
["Sueño arcano"] = {
353360,
},
["Explosión residual"] = {
403259,
417480,
},
["Medida de seguridad"] = {
353424,
},
["Template Trinket Proc Trigger"] = {
353463,
},
["Quemadura de nova"] = {
353481,
},
["<DNT> Kel'Thuzad Mage Cheat Death"] = {
353495,
},
["Queue Jump"] = {
353634,
},
["Campo vigorizante"] = {
353642,
354175,
},
["Repulsión de Estrella en colapso"] = {
353647,
},
["Descarga de hiperluz"] = {
353836,
354297,
356303,
357196,
361027,
366182,
},
["Cosmetic Broker Teleport [DNT]"] = {
353865,
},
["Afinidad de almas"] = {
354115,
355435,
355779,
357564,
},
["Eco armónico"] = {
354189,
384685,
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
["Falla de caos"] = {
354642,
354849,
},
["Rayo potenciado"] = {
354677,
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
["Campo de radiación"] = {
354741,
},
["Grupo de tormentas de portales"] = {
354786,
354824,
},
["Haz de vigilancia"] = {
354858,
},
["Resonancia divina"] = {
355098,
355455,
356890,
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
["Sentinel Creature Visuals"] = {
355122,
},
["Formar centinela"] = {
355150,
},
["Felino espectral"] = {
356134,
356140,
358247,
358716,
},
["Previsión invasiva"] = {
355985,
},
["Deshacer el destino"] = {
355309,
357247,
357252,
357581,
357629,
358715,
368206,
},
["REUSE ME - UNUSED SPELL"] = {
355311,
},
["Matriz de defensa reactiva"] = {
356813,
356857,
},
["Falla de esencia"] = {
355349,
355351,
355355,
366326,
366329,
},
["Energía titánica"] = {
381820,
381826,
381838,
381865,
},
["Retroalimentación rúnica"] = {
355360,
},
["Colapso de esencia"] = {
355395,
355396,
},
["Chispa de supresión"] = {
355440,
},
["Minas de choque"] = {
355476,
},
["Barrera de choque de luz"] = {
355502,
},
["Protocolo de supresión: 6"] = {
355679,
},
["Enjambre durmiente"] = {
358802,
},
["Languidez no concentrada"] = {
355566,
},
["Enfoque de precisión"] = {
355569,
},
["Amplificación de fusión"] = {
355605,
},
["Golpe azur"] = {
355627,
362969,
430844,
1237211,
},
["Velovento"] = {
355634,
},
["Centellear"] = {
355641,
1231309,
},
["Salva de hiperluz"] = {
355642,
355644,
366938,
},
["Asalto de precisión"] = {
355744,
},
["Fragmento de Bek"] = {
355721,
},
["Fragmento de Jas"] = {
355731,
},
["Fragmento de Rev"] = {
355739,
},
["Dominio rúnico"] = {
355752,
},
["Descartar"] = {
355944,
},
["Bordón de luz sólida"] = {
355888,
355889,
355963,
355964,
},
["Granada de interrupción"] = {
355900,
355903,
355970,
355974,
364443,
364445,
1236971,
1236981,
1240577,
1240581,
},
["Glifo de atadura"] = {
355915,
},
["Quemadura chisposa"] = {
355930,
},
["Barrera de luz sólida"] = {
355934,
364422,
366185,
},
["Escudo refractario"] = {
355980,
356549,
},
["Ráfaga destellante"] = {
355986,
},
["Rebanador láser"] = {
356001,
356011,
},
["Absorción de energía"] = {
356093,
},
["Artillería corrupta"] = {
356094,
356095,
356096,
356097,
356123,
},
["Detonar lacayo"] = {
356108,
},
["Toque espectral"] = {
356136,
356143,
356184,
},
["Faceta de ranura almanato"] = {
356242,
},
["Conducto concentrado"] = {
356271,
356602,
358316,
366177,
},
["Erupción de hiperluz"] = {
356308,
},
["Glifo de atadura potenciado"] = {
356324,
},
["Armonía esférica"] = {
356395,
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
["Pulso radiante"] = {
356548,
},
["Enseña del caos - Arcano"] = {
356632,
},
["Marca caótica - Arcano"] = {
356658,
},
["Explosión refractiva"] = {
356663,
},
["Cadena de custodia"] = {
356929,
356930,
},
["Revés de hiperluz"] = {
356967,
},
["Retirada de cristales luminosos"] = {
357019,
357197,
},
["Bomba de hiperluz"] = {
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
["Fragmento desolado de Bek"] = {
357049,
},
["Fragmento desolado de Jas"] = {
357050,
},
["Fragmento desolado de Rev"] = {
357051,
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
["Fragmento ominoso de Bek"] = {
357069,
},
["Fragmento ominoso de Jas"] = {
357071,
},
["Fragmento ominoso de Rev"] = {
357072,
},
["Portal de banda: Oribos"] = {
357102,
},
["Olaestasis arcana"] = {
357109,
},
["Vulnerabilidad estelar"] = {
357190,
},
["Estrella errante"] = {
357226,
357228,
},
["Púlsar errante"] = {
357238,
357256,
},
["Contemplación de astros"] = {
357276,
},
["Tajo energético"] = {
1231315,
},
["Revigorizar"] = {
357284,
},
["Presa aislada"] = {
357305,
357323,
},
["Descubriendo secretos"] = {
357385,
357386,
},
["Explosión horrorosa"] = {
357396,
357398,
},
["Convocación de Elune"] = {
357479,
},
["REUSE ME - Unused Spell"] = {
357501,
},
["Sentencia de Elune"] = {
357597,
},
["Sword of Severing (Sound Only)"] = {
357680,
},
["Campo defensivo"] = {
357738,
},
["Forja de los progenitores"] = {
362388,
362389,
364125,
365287,
},
["Falla devoramundos"] = {
358374,
358375,
358996,
},
["Orbe devoramundos"] = {
358370,
},
["Prueba de la duda"] = {
358404,
},
["Iluminado"] = {
1217242,
},
["Jinetes caídos"] = {
359018,
},
["Luz explosiva"] = {
358535,
},
["Disfraz aceptable"] = {
358541,
358626,
},
["Bomba de esencia"] = {
358587,
1236792,
1236803,
},
["Fragor de trueno"] = {
358637,
},
["Mordedura presta"] = {
358730,
},
["Bastón de aturdimiento"] = {
358766,
},
["Spear of Bastion Visual"] = {
358785,
358789,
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
},
["Forma de recolección"] = {
368835,
},
["Desintegración enfocada"] = {
359265,
359269,
},
["Descarga reformante"] = {
359334,
},
["Estrella de deconstrucción"] = {
359337,
},
["Deconstrucción"] = {
359338,
},
["Resguardo neutralizador"] = {
359374,
359375,
359414,
},
["[DNT] Test Sound Progenitor Bolt"] = {
359428,
},
["Alcance de fase"] = {
359459,
},
["Conquista la pista"] = {
359469,
},
["Dispersión emergente"] = {
359474,
},
["[DNT] Test Sound Progenitor Big Bolt"] = {
359499,
},
["[DNT] Broker Flare Area Trigger"] = {
359506,
},
["Interferencia de estática"] = {
359525,
},
["Derresolución"] = {
359608,
359686,
366365,
368741,
},
["Dispersión de tromba"] = {
359653,
359684,
},
["Égida de la Devoratormentas"] = {
359655,
},
["Oleada de desintegración"] = {
359698,
359704,
},
["Haz rompeluz"] = {
359720,
361309,
361312,
364231,
373760,
},
["Montar a Kbato"] = {
359726,
},
["Explosión demoledora"] = {
359734,
},
["Energía divergente"] = {
359752,
359940,
},
["Puñetazo de Kbato"] = {
359764,
359765,
},
["Polvo efimerial"] = {
359778,
360106,
},
["Crecimiento progenitor"] = {
362574,
},
["Estallido de polvo"] = {
359902,
359904,
},
["Ignición de rayos gemelos"] = {
359946,
},
["Rayos gemelos"] = {
361890,
},
["Torrente protofórmico"] = {
363018,
},
["Protoentramado cósmico"] = {
361394,
},
["Zona efimerial"] = {
360025,
},
["Detonación regulada mágicamente"] = {
360075,
},
["Fisura efimerial"] = {
360114,
361002,
367838,
},
["Mota inestable"] = {
360159,
364485,
},
["Inversión de densidad"] = {
360160,
360169,
360170,
},
["Resolución dividida"] = {
360162,
360257,
},
["Sobrecarga cósmica"] = {
360185,
},
["Púa de la creación"] = {
360202,
},
["Fragmentar forma"] = {
360993,
361026,
362890,
362900,
},
["Descarga cósmica"] = {
360228,
366387,
366685,
1281764,
},
["Forma colapsada"] = {
360240,
},
["Descarga de pesadumbre"] = {
364240,
},
["Pilar de confluencia"] = {
360264,
},
["Sobrecarga de automa"] = {
360280,
},
["Desintegración canalizada"] = {
360273,
},
["Centinela represivo"] = {
360320,
},
["Erupción cósmica"] = {
360335,
365882,
},
["Conversión de energía"] = {
360355,
360357,
360361,
360362,
},
["Impacto neumático"] = {
360414,
},
["Desmaterialización"] = {
461456,
461498,
1239327,
},
["Estampar"] = {
361587,
},
["Falla de la muerte"] = {
360702,
360742,
},
["Consumo cósmico"] = {
360721,
},
["Inestabilidad cósmica"] = {
365383,
},
["Llamado de ascensión"] = {
361066,
},
["Explosión refractada"] = {
366691,
366692,
366693,
},
["Ola de desintegración"] = {
360998,
360999,
361001,
},
["Liberación de efimeria"] = {
361004,
},
["Sentir poder"] = {
361021,
361022,
},
["Montar protosapo acelerado"] = {
361071,
361174,
},
["Celeridad de hiperluz"] = {
361088,
367222,
},
["Pilar de confluencia potenciada"] = {
361101,
361109,
361121,
},
["Volver al punto alto"] = {
361164,
},
["Calamidad controlada"] = {
361201,
},
["Regreso en masa"] = {
361178,
461528,
},
["Salva inmovilizante"] = {
365894,
},
["Chispas de poder"] = {
361293,
361295,
},
["Estampida salvaje"] = {
361604,
362381,
367357,
},
["Estallido de luz"] = {
361316,
},
["Núcleos de destrucción"] = {
361341,
},
["Arco de desintegración"] = {
361367,
},
["Peso de la vida"] = {
361433,
},
["Campo de cuásares en colapso"] = {
361462,
},
["Escupitajo acre"] = {
361556,
362851,
},
["Núcleo cósmico"] = {
366614,
},
["Semillas marchitantes"] = {
361566,
361567,
},
["Nova marchitante"] = {
361581,
},
["Ráfaga de efimeria"] = {
361588,
},
["Erupción efimerial"] = {
361597,
},
["Carga sísmica"] = {
368670,
368746,
},
["Barrera succionada"] = {
363779,
},
["Misiles rompetierra"] = {
361677,
369648,
369649,
},
["Rayo de inspiración"] = {
361761,
361964,
},
["Expulsión cósmica"] = {
361833,
361835,
368097,
},
["Protección de picaduras"] = {
361868,
361896,
},
["Rayo de cuatro dedos"] = {
361885,
361894,
},
["Carga efimerial"] = {
362051,
},
["Aplastado"] = {
1234251,
},
["Golpes imbuidos"] = {
361966,
374788,
406313,
},
["Infusión liberada"] = {
361967,
},
["Himno de los Eternos"] = {
365382,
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
["Conocimiento explosivo"] = {
362084,
},
["Irregularidad cósmica"] = {
362088,
},
["Cosmic Energy Pool R8 (DNT)"] = {
362110,
},
["Add Aura Stacks - Progenitor Power +3 (TAP LIST) [DNT]"] = {
362112,
},
["Efimeria sobrecalentada"] = {
362114,
365994,
},
["Fragmentos efimeriales"] = {
362116,
362117,
},
["Cadáveres explosivos"] = {
362124,
},
["Ánima tormentosa"] = {
362132,
362135,
364868,
365180,
365181,
365191,
},
["Refugio de ánima"] = {
362133,
362134,
362270,
364870,
364899,
},
["Golpes corruptos"] = {
362171,
},
["Herida corrupta"] = {
362172,
},
["Poción de escudo"] = {
362197,
},
["Fusión de poder"] = {
362204,
},
["La Singularidad"] = {
362207,
362213,
363773,
365667,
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
["Expulsión geofundida"] = {
362291,
362292,
362294,
},
["Flor devorapecados"] = {
362328,
362329,
},
["Cosmic Energy Pool R10 (DNT)"] = {
362358,
},
["Cosmic Energy Pool R12 (DNT)"] = {
362359,
},
["Radiación eterna"] = {
362382,
362384,
364701,
},
["Manifestación del cosmos"] = {
362390,
},
["Barrera colapsada"] = {
362432,
},
["Teleport (INTERNAL)"] = {
362502,
362519,
362522,
},
["Florecimiento de plumas"] = {
362562,
362594,
},
["Ride Progenitor Orb One  (DNT)"] = {
362686,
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
},
["Determinación de Gladiador"] = {
362699,
},
["Eyección de taquiones"] = {
362768,
362769,
},
["Radiación cósmica"] = {
362797,
362798,
364977,
1228368,
1232895,
1237775,
1239403,
},
["Glifo de reubicación"] = {
362801,
362802,
362803,
362833,
362834,
362835,
},
["Pocodisparo"] = {
362812,
363387,
},
["¡Pocobum!"] = {
363684,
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
363691,
365615,
365617,
},
["Chispanova de hiperluz"] = {
362849,
362850,
},
["Aplastamiento del infinito"] = {
362985,
362992,
},
["Summon Orb [DNT]"] = {
362997,
},
["Celo efimerial"] = {
363036,
363037,
363100,
363111,
},
["Add Aura Stacks - Progenitor Power +1 (TAP LIST) [DNT]"] = {
363087,
},
["Conmutación cósmica"] = {
363088,
369005,
},
["Aeronave"] = {
460140,
460142,
460221,
460222,
},
["Destructor celestial"] = {
363108,
363109,
363110,
},
["Supernova genesíaca"] = {
363114,
},
["Campo de materia inestable"] = {
363115,
365563,
371168,
},
["Escape primordial"] = {
363118,
},
["Maestro de salto de esfera"] = {
363171,
},
["Motor de eternidad"] = {
368146,
},
["Sigilo misterioso"] = {
363311,
363345,
363347,
363348,
},
["[DNT] Console 1 - Is Deactivated - Set Auto Reopen Console Timer"] = {
363316,
},
["Autorrecreación"] = {
363429,
},
["[DNT] Console 2 - Is Deactivated - Set Auto Reopen Console Timer"] = {
363341,
},
["[DNT] Console 1 - Cypher Detected - Inform Master Controller"] = {
363358,
},
["[DNT] Console 2 - Cypher Detected - Inform Master Controller"] = {
363359,
},
["Anillos genesíacos"] = {
363413,
364604,
},
["Escudo fractal"] = {
363414,
},
["Energía fractal"] = {
363416,
},
["[DNT] Energy Wall - Maintain Area Trigger for Active Wall Gossip"] = {
363423,
},
["Haz de efimeria"] = {
363514,
363515,
},
["Teletransporte: Jefe muro"] = {
363457,
},
["Teletransporte: Dausegne"] = {
363460,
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
["Teletransporte: Artificiero Xy'mox"] = {
363477,
},
["Resonador de Gladiador"] = {
363491,
},
["Teletransporte: Halondrus"] = {
363493,
},
["Alineador de arquitecto"] = {
363789,
363793,
},
["Teletransporte: Anduin"] = {
363499,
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
["Materia inestable"] = {
363518,
366607,
},
["Imprecación devoradora de Gladiador"] = {
363581,
367746,
},
["Radiancia protofórmica"] = {
363538,
},
["[DNT] Broker X - Maintain Area Trigger for Enter Cave/Area One Liner"] = {
363588,
},
["Explosión de falla fragmentada"] = {
363639,
363643,
363651,
363692,
363694,
363695,
},
["Energía deconstructiva"] = {
363676,
363795,
},
["Explosión deconstructiva"] = {
363681,
},
["Rayo trinchador"] = {
363780,
},
["Alma sangrante"] = {
363831,
},
["Acercamiento a maestro de reliquia"] = {
363958,
},
["Terraformar"] = {
363967,
363974,
363980,
364051,
},
["Descarga de terraformación"] = {
363975,
363979,
364050,
},
["Refuerzos de hiperluz"] = {
364018,
364021,
364047,
364049,
364052,
369626,
},
["Ascensión de hiperluz"] = {
367509,
},
["Detrimento"] = {
364073,
364092,
},
["Retroalimentación de estasis"] = {
364074,
374633,
},
["Explosión cósmica"] = {
364467,
},
["Haz de detrimento"] = {
364096,
},
["Fractura de esfera"] = {
364111,
364114,
},
["Catalizar mota"] = {
364191,
},
["Tumba eterna"] = {
364244,
364245,
},
["Naturaleza reforjada"] = {
364291,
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
["Ritual de ruina"] = {
364349,
387156,
387157,
},
["Anular desventaja"] = {
364355,
},
["Tromba de hiperluz"] = {
364376,
},
["Pilar celestial"] = {
365478,
},
["Conocimiento"] = {
469926,
},
["Destello de hiperluz"] = {
366189,
},
["Colapso de núcleo de antimateria"] = {
364432,
},
["Golpe de hiperluz"] = {
364442,
},
["Teletransporte: Nexo cósmico"] = {
364475,
},
["Resonancia de Pocopoc"] = {
365159,
},
["Núcleo fragmentado"] = {
364845,
},
["Asalto ilusiorio"] = {
364888,
364889,
},
["Poder umbrío"] = {
364920,
365097,
},
["Montar jiro suprema"] = {
364946,
},
["Sobrecarga del núcleo"] = {
364963,
},
["Deconstructora"] = {
364971,
},
["Lanzar mota"] = {
364997,
364998,
},
["Cristalización"] = {
433549,
},
["Chispa de extracción"] = {
365009,
365016,
365192,
},
["Chispa cósmica"] = {
365011,
},
["Florecimiento vigorizante"] = {
365037,
365038,
365306,
365308,
},
["Mota efimerial"] = {
365117,
},
["Ser efimerial"] = {
365119,
},
["Embate cósmico"] = {
365168,
365251,
1239401,
1239494,
},
["Golpes protectores"] = {
365175,
},
["Formar automa centinela"] = {
365257,
366026,
368868,
},
["Automa centinela"] = {
365258,
},
["Oleada arcana"] = {
365265,
365350,
365362,
453326,
474338,
1227550,
},
["Golpes humillantes"] = {
365270,
},
["Prisma aplastante"] = {
365297,
},
["Herida fásica"] = {
367176,
},
["Depredador cósmico"] = {
365334,
},
["Nube nebular"] = {
365381,
},
["Inestabilidad mutable"] = {
365384,
},
["Rociador de barro"] = {
365399,
},
["Escape efimerial"] = {
365421,
},
["Abrazo umbrío"] = {
365473,
},
["Sol sombrío"] = {
365475,
},
["Luna sombría"] = {
365476,
},
["Desviálico"] = {
367265,
},
["Absorciálico"] = {
367264,
},
["Reflexiálico"] = {
366056,
367268,
},
["Fortiálico"] = {
366130,
},
["Lluvia mortis"] = {
365557,
},
["Colapso de reliquia"] = {
365608,
365613,
365622,
365801,
},
["Abrasamiento cósmico"] = {
365645,
},
["Embate profanado"] = {
365686,
},
["Órdenes de sobrestante"] = {
365700,
365701,
},
["Baluarte reflectante"] = {
365719,
},
["Escape ancestral"] = {
365752,
},
["Invocar ensamblajes"] = {
365771,
},
["Explosión de artefacto"] = {
365847,
},
["Fabricar armamentos"] = {
365851,
365858,
},
["Protocolo de polinización"] = {
365859,
365860,
},
["Armamentos explosivos"] = {
365866,
},
["Creaciones rechazadas"] = {
365880,
},
["Expulsión de fotones"] = {
365886,
365887,
},
["Moldear realidad"] = {
365921,
365924,
},
["Realidad en derrumbe"] = {
365942,
365948,
365949,
365952,
365953,
365954,
},
["Explosión efimerial"] = {
365975,
365976,
366639,
367100,
367119,
},
["Lluvia efimerial"] = {
366013,
},
["Motor efimerial"] = {
366366,
},
["Salvador del Sepulcro"] = {
366071,
366072,
366088,
},
["Código Vy encriptado"] = {
366060,
},
["Código Wo encriptado"] = {
366063,
},
["Código Urh encriptado"] = {
366064,
},
["Matriz brillante"] = {
366121,
},
["Descifrado"] = {
366122,
},
["Reversión"] = {
366155,
367364,
},
["Emanación toxiciálica"] = {
366184,
},
["Golpes de luz sólida"] = {
366193,
366194,
},
["Heraldo del cosmos"] = {
366195,
366311,
},
["Bombardeo cósmico"] = {
366203,
366206,
},
["Cúmulo de gravitones"] = {
366217,
},
["[DNT] Visual"] = {
463824,
},
["Machaque insaciable"] = {
366227,
366228,
},
["Protocolo de seguridad"] = {
366277,
},
["Supresión en cadena"] = {
366287,
},
["Embate con fuerza"] = {
366288,
366289,
},
["Encadenamiento de esencia"] = {
366307,
366310,
},
["Núcleo destrozado"] = {
366342,
},
["Devastador de mundos"] = {
366377,
},
["Envoltura estelar"] = {
366379,
},
["Explosión dirigida"] = {
366391,
366392,
},
["Ablación abrasadora"] = {
366393,
},
["Recuerdo roto"] = {
366400,
},
["Azerita impetuosa"] = {
366405,
366408,
},
["Haz de fusión"] = {
366409,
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
["Nova ancestral"] = {
366858,
366859,
},
["Plasma radiante"] = {
366606,
368075,
},
["Teletransporte: Hogar Inmortal"] = {
366611,
},
["[DNT] Set Achievement State"] = {
366642,
},
["Rajamundos"] = {
366776,
},
["Radiación de azerita"] = {
366703,
},
["Descarga fétida"] = {
366710,
},
["Colapso espacial"] = {
366716,
},
["Eyección arqueada"] = {
366731,
},
["Portal a Torghast"] = {
366748,
},
["Trampas de estasis perpetuas"] = {
366752,
},
["Ataque de hiperluz"] = {
366758,
366759,
},
["Consumo de azerita"] = {
366777,
},
["Azerita contaminada"] = {
366782,
},
["Núcleo radiactivo"] = {
366943,
},
["Destrozador de mundos"] = {
367053,
367054,
},
["Trampa primitiva"] = {
367077,
},
["Hambre en aumento"] = {
367110,
},
["Efimeria inestable"] = {
367220,
},
["Efimeria incapacitante"] = {
367275,
},
["Efimeria debilitante"] = {
367278,
},
["Implosión cósmica"] = {
367298,
},
["Ingenio del arquitecto"] = {
368976,
},
["Bombardeo resplandeciente"] = {
367314,
},
["Protoforja de bolsillo"] = {
368710,
},
["Senda del Mercader Callejero"] = {
367416,
},
["Instrumento de difusión del protector"] = {
367472,
},
["Ola de polvo"] = {
367486,
},
["Estallido reformante"] = {
367549,
},
["Sacudida cósmica"] = {
367760,
},
["Haz de agua 2"] = {
367773,
},
["Fragmento de falla pulsante"] = {
368747,
},
["Núcleo de intensidad del recolector"] = {
367836,
368932,
},
["Infusión celestial"] = {
367907,
},
["Eclipse sombrío"] = {
369287,
369318,
},
["Singularidad suprema"] = {
368845,
368863,
368865,
},
["Sentencia retorcida"] = {
369165,
},
["Matriz defensiva"] = {
368021,
},
["Resonancia hendedora"] = {
368025,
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
1279420,
1279436,
1281484,
1282469,
1282470,
1285559,
1285560,
1285561,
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
["Campo de invisibilidad de Wo"] = {
368162,
368244,
370448,
},
["Barrera cargada"] = {
368169,
},
["Barrido defensivo"] = {
368175,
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
["Sobrecarga de eternidad"] = {
368530,
},
["Guardián de reliquias"] = {
368268,
369304,
},
["Telaraña venenosa"] = {
368341,
},
["Glifo omega"] = {
368350,
368351,
},
["Detonación omega"] = {
368356,
368361,
368362,
},
["Hambre engullidora"] = {
368374,
},
["Tierra devorada"] = {
368378,
},
["Mareas cósmicas"] = {
368445,
},
["Gemelo dimensional"] = {
368450,
},
["Ataque de guardia"] = {
368460,
},
["Protocolo de destierro"] = {
368478,
},
["Restauración de Urh"] = {
368494,
},
["Teletransporte: Garras de Dominación"] = {
368563,
},
["Explosión de choque de luz"] = {
368580,
368582,
368584,
},
["Pilar de choque de luz"] = {
368607,
},
["Reliquias de contrabando"] = {
368627,
},
["Favor de los Eternos"] = {
368687,
368688,
},
["Favor de orden divina"] = {
368694,
368699,
},
["Defensa protoforjada"] = {
368722,
},
["Cascada de resonancia"] = {
368742,
368751,
},
["Cascada de disonancia"] = {
368750,
},
["Barrera saqueada"] = {
368810,
},
["Mota en colapso"] = {
368820,
},
["Eco rompeluz"] = {
368821,
},
["Reliquia genesíaca"] = {
368891,
368900,
},
["Contrabandear reliquias"] = {
368909,
},
["Reserva de reliquias"] = {
368911,
},
["Romper el sello"] = {
368948,
},
["Detonación de carga"] = {
368958,
370380,
},
["Haz destrozaplanetas"] = {
369207,
},
["Ojo de infinidad"] = {
369375,
397565,
411165,
},
["Capa del Exiliado persistente"] = {
369379,
},
["Cristales dilatadores de tiempo"] = {
369436,
},
["Manantial de magia"] = {
369459,
372571,
372581,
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
["¡Incursión drakkar!"] = {
375072,
375074,
375075,
},
["Blast"] = {
369863,
},
["Teletransporte: Lunargenta"] = {
369902,
1264716,
1289674,
1306553,
1312050,
},
["Relic Keeper"] = {
369964,
370017,
},
["Entramado infundido con efimeria"] = {
370353,
},
["Infusión predestinada: Chispa de la creación"] = {
370404,
},
["Teleport: Tazavesh"] = {
370469,
},
["Teletransporte de Valdrakken a Ventormenta"] = {
370477,
},
["Teletransporte de Valdrakken a Orgrimmar"] = {
370493,
},
["Preferido de Elune"] = {
370588,
},
["Destrucción cristalina"] = {
370766,
},
["Incremento de poder"] = {
376850,
},
["Émpata"] = {
370840,
},
["Saturación arcana"] = {
370862,
},
["Catástrofe reciente"] = {
371001,
},
["Fragmentos astillantes"] = {
371007,
371021,
},
["Teleport (Cosmetic)"] = {
371139,
},
["Training - Kill Credit Spell"] = {
371165,
},
["Emisor de reconfiguración"] = {
371226,
371254,
371273,
371697,
371840,
373233,
},
["Ocho patas de furia"] = {
372501,
},
["Banda predestinada"] = {
371278,
},
["Training - Conversation Spell"] = {
371307,
},
["Erupción de reconfiguración"] = {
371317,
},
["Training - Aura Spell"] = {
371342,
},
["Training - Not Displayed Aura Spell"] = {
371345,
},
["Training - Kill Credit Conversation Spell"] = {
371346,
},
["Infusión predestinada: Emisor de reconfiguración"] = {
371381,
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
["Caos arcano"] = {
406854,
406860,
},
["Infusión predestinada: Barrera protofórmica"] = {
371703,
},
["Explosión de Barrera protofórmica"] = {
371720,
},
["Ecos arcanos"] = {
423640,
423642,
423643,
},
["Esencia replicante"] = {
372286,
372287,
372343,
372359,
372443,
372445,
},
["Desintegración en masa"] = {
401642,
401680,
401704,
402600,
403067,
411354,
436335,
436336,
},
["Poder predestinado: Barrera protofórmica"] = {
372418,
},
["Poder predestinado: Emisor de reconfiguración"] = {
372419,
},
["Esencia agotada"] = {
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
["[DNT] Lathos zapped"] = {
372569,
},
["Runa de alivio"] = {
382721,
382728,
},
["Esencia caótica"] = {
372630,
372631,
372633,
372634,
372641,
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
["Poder predestinado: Chispa de la creación"] = {
372647,
},
["Training - Spell Visual (YGR)"] = {
372774,
},
["Afinidad azur"] = {
376890,
},
["[DNT] Lathos sacrifice"] = {
373186,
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
["Senda del guardián caído"] = {
373262,
},
["Senda del Príncipe Chatarra"] = {
373274,
},
["Semilla de fuego eterno"] = {
373523,
373529,
},
["Invocar imagen dracónica"] = {
384223,
},
["Golpe dragón"] = {
384978,
},
["Vástago sañoso"] = {
373751,
},
["Weakening Poison"] = {
373784,
},
["Abrasamiento celestial"] = {
373908,
},
["Energía celestial"] = {
373910,
},
["Extracción de tormenta"] = {
374132,
},
["Arcane Crystal Channel [DNT]"] = {
374189,
378878,
},
["Bomba de energía"] = {
374350,
374352,
454366,
},
["Salto arcano"] = {
383960,
},
["Engarce de medallón con niveles"] = {
376381,
},
["Savia punzante"] = {
374523,
},
["Pisotón consumidor"] = {
374731,
},
["Escamas brillantes"] = {
374778,
},
["Golpe imbuido"] = {
374789,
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
["Grilletes arcanos"] = {
375237,
392337,
},
["[DNT] Close Rift"] = {
435396,
},
["Filo grabado"] = {
375289,
},
["Ataque imbuido"] = {
375296,
375363,
},
["Ráfaga de savia"] = {
375591,
},
["Crecimiento errático"] = {
375596,
375602,
},
["Intensidad arcana"] = {
375618,
},
["Erupción salvaje"] = {
375650,
},
["Tierra infundida"] = {
375649,
},
["Magia abrasadora"] = {
375684,
},
["Trecho de la eternidad"] = {
375757,
},
["Causalidad"] = {
375777,
},
["Vínculo de la vigilante del linaje"] = {
375809,
396175,
396177,
},
["Furia de la vigilante del linaje"] = {
375879,
},
["Aliento de viento"] = {
463135,
},
["Fauces expansivas"] = {
376156,
},
["Zona de eternidad"] = {
376325,
},
["Orbe de eternidad"] = {
376188,
376194,
376292,
376293,
376319,
376321,
},
["Revertir flujo temporal"] = {
376208,
376209,
455346,
},
["Amito de los azules"] = {
387143,
},
["Cubrepiernas furibundo de posibilidad"] = {
387318,
387324,
},
["Envolturas de agarre de bronce"] = {
388081,
388083,
},
["Estallido temporal"] = {
376679,
385476,
431695,
431698,
},
["Varita de negación"] = {
376773,
379020,
},
["Manifestar esencia"] = {
376833,
},
["Láser de seguridad"] = {
376857,
},
["Salva inestable"] = {
376860,
},
["Acelerar tiempo"] = {
376908,
},
["Celeridad del caminante del tiempo"] = {
376926,
385482,
},
["Vim de caminante del tiempo"] = {
376939,
},
["Pérdida de tiempo"] = {
377395,
377405,
},
["Llama azul abrasadora"] = {
377420,
},
["Promesa de la vigilante del linaje"] = {
394457,
},
["Erupción de tiempo"] = {
377561,
393044,
393045,
394137,
},
["Fated Raid"] = {
377593,
},
["Leyendo tablillas"] = {
377687,
},
["Hora mágica"] = {
378213,
},
["Sudario anulador"] = {
378464,
1241352,
},
["Cercenar magia"] = {
378832,
},
["Andanada arcana"] = {
378850,
378851,
384452,
1216250,
1216253,
1242974,
1293512,
1293513,
},
["Barrera de consola principal"] = {
378976,
},
["Burbuja arcana de consola"] = {
379016,
},
["Ruinas de Karnthar: Anomalía extravagante"] = {
379398,
},
["Ruinas de Karnthar: Anomalía"] = {
379424,
},
["Energía desenfrenada"] = {
1293612,
},
["Vacío de magia"] = {
381582,
},
["Recolector de energía"] = {
381858,
},
["Atrapado en una tormenta de viento voraz"] = {
381909,
},
["Rannan mejora el D.A.R."] = {
382031,
},
["Corazón fisurado de Umbrelskul"] = {
382052,
},
["Centinela arcano"] = {
382102,
},
["Tomo antiguo negro"] = {
384144,
},
["Cápsula vital rebosante"] = {
384646,
385999,
},
["Descarga de centinela"] = {
382111,
},
["Machaque arcano"] = {
382179,
388332,
423688,
1270356,
},
["Orbe de devastación"] = {
382261,
382262,
418112,
},
["Hurto temporal"] = {
382264,
},
["Pisotón potenciado"] = {
382308,
},
["Golpe interruptor"] = {
382454,
1320361,
},
["Anulación de mecanismo"] = {
382501,
382502,
},
["Reduplicación"] = {
382569,
},
["Disparo instantáneo"] = {
382617,
},
["Arcane Explosion - Rannan"] = {
382606,
},
["Sanar escamas"] = {
382704,
},
["Expurgación arcana"] = {
382829,
},
["Bucle cronológico"] = {
383005,
},
["Diligencia"] = {
383032,
},
["Rebobinar daño"] = {
383033,
},
["Reconstrucción acelerada"] = {
383836,
},
["Barrera ablativa"] = {
383840,
384020,
},
["Chispa reactiva"] = {
383952,
383955,
},
["Quemadura lenta"] = {
393036,
393037,
},
["Oleada estática"] = {
384014,
384015,
384016,
384021,
},
["Fragmentación de núcleo"] = {
384048,
384251,
},
["Precio del poder"] = {
384050,
},
["Machaque de cristal"] = {
450037,
},
["Explosión de precisión"] = {
384114,
},
["Restauración de precisión"] = {
384126,
},
["Energía abrumadora"] = {
384132,
384625,
},
["Polvo vigorizante"] = {
384280,
},
["Oleada final"] = {
384329,
384332,
384333,
},
["¡Ahh! ¡Ratas!"] = {
384383,
},
["Refuerzo de barrera"] = {
384478,
},
["Bomba antimagia"] = {
384601,
},
["Sabiduría prodigiosa"] = {
384612,
},
["Sobrenatural"] = {
384658,
},
["Rugido cristalino"] = {
384696,
384699,
},
["Reflejado"] = {
384763,
384807,
},
["Reiniciar tiempos de reutilización"] = {
385034,
},
["Infusión de energías titánicas"] = {
385049,
},
["Vórtice chisporroteante"] = {
385153,
385159,
385267,
},
["La Bóveda de las Encarnaciones"] = {
385182,
},
["Aluvión violento"] = {
385329,
},
["Detonating Crystal Near Death Cosmetic"] = {
385332,
},
["Dardo sanador"] = {
385375,
},
["Estasis arcana"] = {
393321,
393442,
393446,
},
["Destrucción desatada"] = {
385399,
388804,
},
["¡Auch, auch, auch!"] = {
385409,
},
["Imagen persistente"] = {
431875,
},
["[DNT] Position Script"] = {
385499,
},
["Miasma constrictor"] = {
385527,
},
["Cristales detonantes"] = {
385530,
},
["Orbe ancestral"] = {
385578,
385579,
},
["Estado de flujo"] = {
1249540,
},
["Voltear mesa"] = {
386214,
},
["Enfermedad cristalina"] = {
385903,
433522,
},
["Destrozar cristales"] = {
385906,
},
["Expulsión arcana"] = {
385958,
1214081,
1223859,
1227631,
1242071,
1242088,
1283395,
},
["Conjurar comida para dragón"] = {
386072,
},
["Maná corrompido"] = {
386201,
},
["Combustión de alma"] = {
386265,
},
["Bendición de Merithra"] = {
1256581,
1256688,
},
["Vertex Color Black (100%) [DNT]"] = {
386359,
},
["Ojo del inquisidor"] = {
386389,
},
["Ojos del inquisidor"] = {
386393,
386396,
},
["Iridiscencia: Azul"] = {
386399,
399370,
},
["Consumo arcano"] = {
386516,
},
["¡Basta!"] = {
386518,
386520,
},
["Pisotón anulador"] = {
386526,
386536,
},
["Fisura en erupción"] = {
386660,
394154,
},
["Cronodescarga"] = {
386675,
},
["Poder desmedido"] = {
386735,
},
["Hiperimpacto"] = {
386808,
},
["Tormenta arcana"] = {
387112,
397653,
397655,
397657,
412814,
412815,
412816,
},
["Cronotela hilada"] = {
387140,
393993,
},
["Fracción de tiempo"] = {
387141,
},
["Favor de los pactos"] = {
387168,
387169,
},
["Golpe reductor"] = {
387186,
},
["Golpe atrapante"] = {
387192,
},
["Deshacer herida"] = {
387224,
391542,
394806,
},
["Vapores místicos"] = {
387564,
},
["Capa de muchas caras"] = {
395130,
},
["Descarga electromagnética 2000"] = {
387694,
},
["Bomba astral"] = {
387843,
},
["Nova astral"] = {
387848,
},
["Catástrofe"] = {
1253769,
1256676,
},
["Torbellino astral"] = {
387932,
1270346,
1270349,
1279630,
},
["Vestimentas de entramado azur"] = {
388055,
393987,
},
["Runa de bóveda"] = {
388072,
},
["Cicatriz de alma"] = {
390181,
},
["Escudo de esquirlas"] = {
388192,
},
["Shard Shield Periodic [DNT]"] = {
388194,
},
["Shard Shield Death [DNT]"] = {
388200,
},
["Energizar a Vexamus"] = {
388462,
},
["Lección monótona"] = {
388392,
},
["Tomo de poder inestable"] = {
388560,
388583,
389343,
},
["Miasma opresivo"] = {
388770,
388773,
388777,
},
["Arma hechizada"] = {
1270098,
},
["Falla arcana"] = {
388901,
},
["Emboscada sañosa"] = {
388940,
},
["Aliento de falla"] = {
388957,
388958,
388976,
},
["Erupción de energía"] = {
388996,
},
["Invocar trozos de geoda"] = {
389041,
},
["Conjunto de jinete de dragón"] = {
389102,
},
["Descarga arcana maldita"] = {
389098,
},
["Arcane Mana [DNT]"] = {
389248,
389252,
},
["Pulso de anulación"] = {
389446,
454600,
},
["Chispa de los primigenios"] = {
390546,
},
["Tomo pesado"] = {
389804,
},
["Sigilo de la miseria"] = {
1225303,
},
["Sigilo de maldad"] = {
389815,
389858,
389860,
390163,
},
["Convergencia arcana"] = {
1226260,
},
["Explosión de convergencia"] = {
390208,
},
["Sobrecarga de sangre"] = {
390211,
},
["Forma reductora"] = {
390300,
},
["Endurecimiento de escamas"] = {
390301,
397516,
},
["Disyunción arcana"] = {
390305,
},
["Fragmento de orbe ancestral"] = {
390461,
390462,
},
["Furia de los Aspectos"] = {
390386,
397744,
431286,
},
["Arcana explosiva"] = {
390660,
},
["Aliento frioarcano"] = {
391118,
391120,
},
["Bola rodante"] = {
391157,
391360,
},
["Sobrecarga de oleada"] = {
391977,
},
["Celda arcana inestable"] = {
392104,
},
["Arenas erosionantes"] = {
392097,
},
["Arenas ensordecedoras"] = {
392106,
},
["Bola arcana inestable"] = {
392136,
392137,
392138,
},
["Piedra de poder azur"] = {
392166,
},
["Rosa del valle"] = {
392171,
},
["[DNT] Blue Dragon Missile Low"] = {
392240,
},
["Expositor de pergaminos"] = {
392397,
},
["[DNT] Flying from Archives to Assembly"] = {
392658,
392664,
392667,
},
["Estómago bramante"] = {
393003,
393015,
},
["Piel sensible"] = {
393008,
},
["Completa maravillosidad"] = {
393021,
},
["[DNT] Stalker: Achievement Visual"] = {
393214,
},
["Senda del legado del guardián"] = {
393222,
},
["Senda del defensor de la nidada"] = {
393256,
},
["Senda de las llanuras azotadas por el viento"] = {
393262,
},
["Senda del bosque pútrido"] = {
393267,
},
["Senda del diploma dracónico"] = {
393273,
},
["Senda del tesoro obsidiana"] = {
393276,
},
["Senda de secretos arcanos"] = {
393279,
},
["Senda de la reserva titánica"] = {
393283,
},
["[DNT] Achievement: Vista 10"] = {
393287,
},
["[DNT] Achievement: Vista 01"] = {
393288,
},
["Trampa inversa"] = {
393507,
},
["Senda de la valía demostrada"] = {
393764,
},
["Senda de la Gran Magistrix"] = {
393766,
},
["Desencadenado"] = {
393884,
},
["Distorsión de tejestrellas"] = {
393942,
},
["Trama de tejestrellas"] = {
393944,
},
["Amigo de los feéricos"] = {
394081,
394083,
},
["Firmamento hendido"] = {
394094,
394103,
394106,
394108,
},
["Melodías olvidadas"] = {
394392,
},
["Cielos divididos"] = {
395110,
},
["¡Cuiiic!"] = {
395179,
},
["Arremetida arcana"] = {
395270,
395271,
395279,
395406,
395412,
395586,
395665,
395666,
395670,
395671,
395676,
395677,
395678,
395679,
},
["Teletransporte: Valdrakken"] = {
395277,
},
["Portal: Valdrakken"] = {
395286,
395289,
},
["Embate titánico"] = {
395299,
},
["Catástrofe azur"] = {
395300,
395304,
},
["Emanación arcana"] = {
395319,
395343,
395348,
395597,
395740,
395741,
},
["Ser fragmentado"] = {
395352,
395353,
},
["Ranas viscosas"] = {
395440,
395444,
395445,
},
["Celeridad desdeñosa"] = {
395492,
395495,
395498,
},
["Adoración perezosa"] = {
395505,
395516,
395517,
395518,
395532,
395535,
},
["Descarga de tiempo"] = {
395507,
},
["Tiempo preparado"] = {
395602,
395603,
},
["Arcane Energy [DNT]"] = {
395607,
},
["Conjuro horroroso"] = {
395639,
395640,
395641,
395642,
395649,
},
["Tormento arcano"] = {
395650,
},
["Brute Energize Aura [DNT]"] = {
395689,
},
["Brutalidad salvaje"] = {
395692,
395697,
395699,
395704,
395708,
395709,
395710,
395711,
395712,
395713,
395714,
395747,
396017,
396244,
396245,
},
["Brute Energize Aura Viz [DNT]"] = {
395693,
},
["Regreso del Fin"] = {
395739,
},
["Tejido de maná"] = {
395954,
395955,
395956,
395957,
},
["Bendición de cronomántico"] = {
395971,
},
["Aceleramiento temporal"] = {
395972,
},
["Teletransporte: Grim Batol"] = {
396121,
},
["Teletransporte: El Ataque Nokhud"] = {
396123,
},
["Teletransporte: La Bóveda Azur"] = {
396125,
},
["Teletransporte: Academia Algeth'ar"] = {
396126,
},
["Teletransporte: Uldaman: Legado de Tyr"] = {
396127,
},
["Teletransporte: Neltharus"] = {
396128,
},
["Teletransporte: Hondonada Frondacuero"] = {
396129,
},
["Teletransporte: Salas de Infusión"] = {
396130,
},
["Teletransporte: Templo del Dragón de Jade"] = {
396132,
},
["Polimorfia - Silla lujosa"] = {
396623,
},
["Polimorfia - Farol"] = {
396693,
},
["Polimorfia - Protocría"] = {
396815,
},
["Rasgadura esencial"] = {
396854,
},
["Estallido de cristal"] = {
396861,
},
["Descarga disuasiva"] = {
396969,
396971,
},
["Alineación de materia"] = {
397036,
},
["Burbuja arcana"] = {
397039,
},
["Desgarro corpóreo"] = {
397041,
},
["Quebrar estasis"] = {
398617,
399717,
},
["Recalibrado atómicamente"] = {
399502,
},
["Encantamiento de resguardo"] = {
399666,
},
["Convertirse en Olie"] = {
399697,
},
["Remolino arcano"] = {
424359,
},
["Bombardeo azur"] = {
399721,
399722,
399739,
},
["Invocar cristal de distorsión"] = {
399744,
},
["Refuerzos distorsivos"] = {
399746,
399750,
},
["Cavar más profundo"] = {
400025,
},
["Saeta de época"] = {
400165,
1254720,
1254721,
},
["Salva corrosiva"] = {
400180,
413606,
413607,
},
["Noche cerrada"] = {
400278,
400360,
},
["10.1 Ch.2 - Kill Credit Conversation - opening conversation"] = {
400343,
},
["Banda de fuerza amalgamada"] = {
400364,
},
["Notas de expedición de la Llama Hendida"] = {
400550,
},
["¡Exploración de cuevas!"] = {
400561,
401153,
401154,
401155,
401409,
401410,
401411,
401412,
401414,
},
["¡Otra exploración de cuevas!"] = {
400565,
},
["Vórtice arcano"] = {
400576,
400577,
},
["Aniquilación infinita"] = {
400597,
401463,
401482,
},
["Golpe divisor"] = {
400641,
408239,
408242,
},
["Succión de piedra de juramento"] = {
400642,
},
["Chispa de Tyr"] = {
400649,
400679,
400680,
400681,
400683,
},
["[DNT] In Imbu"] = {
400750,
},
["Resguardo arcano reflector"] = {
401090,
401091,
},
["Recuperación de época"] = {
401365,
416141,
416241,
},
["Aullido opresor"] = {
401384,
401386,
},
["Pisotón de arena"] = {
401420,
405813,
405817,
412907,
},
["Charco de arena marchito"] = {
401425,
401794,
412944,
418420,
},
["Aislamiento"] = {
1259438,
1259440,
},
["Estasis temporal"] = {
401667,
},
["Desintegrado"] = {
401718,
401801,
},
["Oleada relumbrante"] = {
401810,
401819,
403047,
},
["Succionar piedra de juramento"] = {
402070,
408768,
408782,
},
["Destrozo de eones"] = {
402768,
402784,
402817,
403024,
403032,
403041,
403059,
403088,
413105,
413107,
413142,
413148,
418199,
438878,
},
["Entramado de parálisis"] = {
402769,
},
["Energía corrosiva"] = {
402812,
402815,
},
["Piedra de magma enfurecido"] = {
404741,
},
["Piedra vil entrópica"] = {
402934,
},
["Piedra de maná reluciente"] = {
402943,
403503,
},
["Piedra arcana zumbante"] = {
402947,
405206,
405209,
},
["Piedra musical armónica"] = {
402948,
405236,
},
["Piedra pastel difuminada"] = {
402955,
405257,
},
["Residuo de eones"] = {
403106,
403255,
403486,
},
["Armonización de bronce"] = {
403265,
403296,
},
["Oleada desatada"] = {
403275,
},
["Magma entrópico"] = {
403311,
},
["Humo caótico"] = {
403321,
},
["Fango experimental"] = {
403682,
},
["Introspección de Nasz'uro"] = {
403477,
403500,
405065,
},
["Liquidar"] = {
1284932,
1284934,
1286276,
},
["Trampas de estasis"] = {
403567,
403568,
403569,
},
["Amarre completo"] = {
403576,
403577,
403580,
},
["Aliento de eones"] = {
403631,
403755,
409632,
409990,
},
["Tiempo en descomposición"] = {
403910,
405672,
},
["Tiempo acelerado"] = {
403912,
405671,
},
["Cronodesvanecido"] = {
404141,
405478,
405696,
},
["Cronodesvanecer"] = {
404142,
404193,
405448,
},
["Desafiar al hado"] = {
404196,
404381,
},
["Tempestad de hechicería"] = {
404216,
404266,
404619,
1241108,
1241113,
},
["Soplo arcano"] = {
404220,
1241107,
},
["Esencia temporal"] = {
404315,
406523,
406528,
},
["Reloj de arena vacío"] = {
404369,
},
["Fragmentos de tiempo"] = {
404544,
404650,
405431,
},
["[DNT] Snowball - Critter Ride Vehicle"] = {
404618,
},
["Rescisión"] = {
404705,
},
["Grito explosivo"] = {
404754,
},
["Protocolo de reconstrucción"] = {
404779,
404799,
},
["Salva de energía"] = {
404807,
},
["Espejo del destino"] = {
404908,
412774,
413786,
},
["Esencia inestable"] = {
405074,
405077,
407327,
407499,
408462,
408486,
1232577,
},
["Núcleo de orbe zumbante"] = {
405211,
},
["[DNT] Critter Ping"] = {
405144,
},
["Portal: Trono de los Aspectos"] = {
405193,
},
["Triturador arcano"] = {
405315,
},
["Chorro volátil"] = {
405599,
405601,
413068,
},
["Corte temporal"] = {
406408,
},
["Contragolpe cronológico"] = {
405946,
},
["[DNT] Bronk ride cart"] = {
405959,
},
["Fragmentos de eón"] = {
405965,
405968,
405970,
406179,
},
["Arena revitalizadora"] = {
406041,
406043,
406054,
},
["Contragolpe temporal"] = {
406100,
429363,
},
["Aliento arcano"] = {
406345,
1237937,
1240884,
},
["Sujeto a su voluntad"] = {
406378,
},
["Zona de poder azur"] = {
406399,
},
["Poder azur"] = {
406414,
},
["Tumba de lágrimas"] = {
406426,
},
["Esencia volátil"] = {
406460,
},
["10.1 Campaign - Ch2 - Q1 - Kill Credit - Talk to Sabellian and Wrathion (YGR)"] = {
406469,
},
["10.1 Campaign -  Ch2 - Q1 - Kill Credit - Kickoff conversation"] = {
406505,
},
["Baluarte arcano de Khadgar"] = {
406524,
},
["Paradoja espacial"] = {
406732,
406789,
407497,
415305,
},
["Cono de destrucción"] = {
406752,
},
["Someter voluntad"] = {
406771,
},
["Portales del tiempo"] = {
413415,
413417,
413983,
413986,
415128,
415268,
415269,
416281,
416283,
417485,
418164,
419647,
419900,
419902,
},
["Favor del Aspecto Bronce"] = {
407244,
},
["Explosión infundida"] = {
407302,
},
["[DNT] Ping Kite Piece 001"] = {
407407,
},
["[DNT] Ping Kite Piece 002"] = {
407408,
},
["[DNT] Ping Kite Piece 003"] = {
407409,
},
["[DNT] Ping Kite Piece 004"] = {
407411,
},
["Centella astral"] = {
407576,
},
["Cave C Avoidance [DNT]"] = {
407625,
},
["Sombra separada"] = {
1244302,
1244303,
},
["Desfasaje de impulso"] = {
408005,
},
["Fervor de cambiaformas"] = {
408071,
},
["Otorgar piedra weyrn"] = {
408233,
410318,
410334,
410502,
410508,
410513,
},
["Teletransporte: La Cumbre del Vórtice"] = {
408371,
},
["Potenciación de traslación"] = {
408408,
},
["Teletransporte a la llama de las sombras viviente"] = {
408596,
},
["Teletransporte a la Evolución de los dracthyr"] = {
408598,
},
["Teletransporte a la Invasión zaqali."] = {
408599,
},
["Teletransporte a Rashok"] = {
408600,
},
["Teletransporte a Zskarn"] = {
408601,
},
["Teletransporte a Magmorax"] = {
408602,
},
["Teletransporte a Neltharion"] = {
408603,
},
["Teletransporte al dracomandante Sarkareth"] = {
408604,
},
["-"] = {
408638,
},
["Paradoja"] = {
417543,
417792,
},
["Saeta de desplazamiento"] = {
410776,
},
["Saeta azul"] = {
409216,
},
["Destreza azur"] = {
409217,
},
["Motas de posibilidad"] = {
409267,
409274,
419934,
419954,
},
["Herida temporal"] = {
409560,
409722,
409992,
409993,
409994,
},
["Cronoresguardo"] = {
409676,
409678,
},
["Senda del filibustero"] = {
410071,
},
["Senda de podredumbre purulenta"] = {
410074,
},
["Senda del Guardián de la Tierra"] = {
410078,
},
["Senda del Dominio del viento"] = {
410080,
},
["Protección de línea temporal"] = {
410134,
410136,
410314,
410316,
414330,
414332,
414333,
414363,
414365,
414654,
414655,
},
["Pastor maestro"] = {
410248,
410259,
},
["Barrera radiante"] = {
414493,
415828,
},
["Destino peligroso"] = {
439606,
},
["Aceleración de la línea temporal"] = {
410327,
410332,
410394,
414496,
},
["Rechazo de la línea temporal"] = {
410349,
410356,
410359,
413976,
},
["Extender tiempo"] = {
410352,
410355,
414356,
},
["Beneficio de la línea temporal"] = {
410407,
410411,
410413,
410415,
410416,
},
["Zarpas azures"] = {
410655,
},
["Congelación de tiempo"] = {
410783,
},
["Saeta temporal"] = {
410819,
},
["[DNT] Ollie cast visual"] = {
410866,
},
["Golpe de desplazamiento"] = {
410890,
},
["[DNT] ping ollie"] = {
410880,
},
["Orbe del infinito"] = {
410904,
410905,
410906,
410907,
},
["Nova del infinito"] = {
410908,
},
["Presencia de Malygos"] = {
411081,
411089,
},
["Escupitajo de arena"] = {
411158,
},
["[DNT] Bolt Ride Peeved Vehicle"] = {
411419,
},
["Explosión infinita"] = {
411763,
},
["Teletransporte a Sarkareth"] = {
411861,
},
["Elevación cósmica"] = {
411928,
},
["Arenas vigorizantes"] = {
411937,
},
["Ayuda milenaria"] = {
411952,
412029,
},
["Tejeportal"] = {
411954,
},
["Defensa milenaria"] = {
411969,
},
["Cronofundición"] = {
411994,
412393,
},
["Temporción"] = {
412012,
412044,
},
["Quemadura cronal"] = {
412027,
},
["Desgarratiempo"] = {
412052,
412055,
412060,
412063,
412099,
412110,
412111,
412125,
412126,
},
["Vínculo infinito"] = {
412061,
},
["Orbe de Contemplación"] = {
412128,
412129,
412130,
412131,
},
["Tormenta de arena envolvente"] = {
412246,
414922,
},
["Levantamiento arcano"] = {
412284,
412289,
},
["Taladro arcano"] = {
412455,
412457,
412461,
},
["Charco estancado"] = {
412497,
412498,
},
["Atemporalidad"] = {
412710,
412712,
1289631,
},
["Amenazas entrelazadas"] = {
412713,
},
["Mañana, Hoy"] = {
412723,
},
["Descomposición anacrónica"] = {
412769,
},
["Agarre vinculante"] = {
412922,
},
["Orbe de protección"] = {
412997,
412999,
},
["Tiempo de vida cortado"] = {
413041,
416716,
},
["Salva temporal"] = {
413194,
413222,
},
["Contrafase"] = {
413205,
},
["Alineación de fase"] = {
413209,
},
["Cronoráfaga"] = {
413219,
413315,
415554,
415769,
},
["Nova de hundecielos"] = {
413264,
},
["[DNT] Ride Urantwo"] = {
413412,
},
["Rayo del tiempo"] = {
413427,
413428,
},
["[DNT] Exit Urantwo"] = {
413435,
},
["Arenas alteradas temporalmente"] = {
413444,
},
["Desenroscar"] = {
413529,
413532,
413536,
},
["Maldición intemporal"] = {
413618,
413619,
413620,
413621,
},
["Cromiéstasis"] = {
417460,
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
["Tiempo errante"] = {
414031,
414032,
414033,
421012,
},
["Trascendencia de línea temporal"] = {
414178,
414293,
417384,
417385,
},
["[DNT] Ride Vehicle - Invisible Man"] = {
414283,
},
["Desenrollar"] = {
414303,
414304,
414305,
},
["Barrera masiva"] = {
414660,
},
["Cadáver tocado por vileza purificado"] = {
415212,
},
["Tiempo caótico"] = {
415357,
415359,
},
["Saeta infinita"] = {
415435,
},
["Arenas contaminadas"] = {
415436,
},
["Hojas astrales"] = {
415455,
415458,
415463,
415464,
},
["Vigilancia de la Celadora"] = {
415597,
},
["Cerdo de humo"] = {
415692,
},
["Salva de saeta infinita"] = {
415770,
},
["Detonación temporal"] = {
415773,
1240105,
},
["Preocupación de Lysander"] = {
416061,
416070,
},
["Sobrecarga de eones"] = {
416096,
},
["Aliento temporal"] = {
416139,
},
["Radiancia de línea temporal"] = {
416182,
416184,
416185,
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
["Desactivar consola de la Legión"] = {
416701,
},
["Eclipse de la luna"] = {
416827,
416833,
416845,
416855,
},
["Enseña del caos - Copia"] = {
416830,
},
["Señor del terror polimórfico"] = {
416862,
},
["Escamapétrea profética"] = {
417049,
417069,
417290,
},
["Un hombre en compañía de su caballo"] = {
417055,
},
["Reloj de arena infundido"] = {
417124,
417144,
417153,
417154,
417156,
},
["Colocar reloj de arena"] = {
417137,
},
["Arena del reloj de arena infundido"] = {
417160,
},
["Remolino húmedo"] = {
417314,
},
["Aro de tiempo"] = {
417352,
418103,
},
["Espíritu aislado"] = {
417354,
417357,
417361,
417600,
},
["Escape de espíritu aislado"] = {
417364,
},
["Cicatriz temporal"] = {
417412,
417413,
417414,
},
["Reloj de arena acelerado"] = {
417456,
},
["Barrera de desplazamiento"] = {
417474,
417475,
},
["Desplazar cronosecuencia"] = {
417481,
},
["Rayo explosivo"] = {
417780,
},
["Espada cuántica"] = {
417968,
},
["Maza cuántica"] = {
417969,
},
["Hacha cuántica"] = {
417973,
},
["Espada magna cuántica"] = {
417974,
},
["Gran hacha cuántica"] = {
417975,
},
["Gran martillo cuántico"] = {
417976,
},
["Bastón cuántico"] = {
417978,
},
["Arma de asta cuántica"] = {
417979,
},
["Arco cuántico"] = {
417982,
},
["Ballesta cuántica"] = {
417983,
},
["Arma de fuego cuántica"] = {
417984,
},
["Cuchillo cuántico"] = {
417985,
},
["Nudillos cuánticos"] = {
417987,
},
["Varita cuántica"] = {
417989,
},
["Enfoque cuántico"] = {
417990,
},
["Escudo cuántico"] = {
417991,
},
["Portales del tiempo retorcidos"] = {
418083,
418092,
},
["Quemadura infinita"] = {
418200,
},
["Cronodesplazamiento"] = {
418204,
},
["Superflorecimiento"] = {
418272,
},
["Cronosalva"] = {
418328,
418331,
418338,
},
["Salto de caos"] = {
418553,
},
["Inmolación de caos"] = {
418578,
418582,
},
["Metamorfosis: copia de Alex S."] = {
418583,
},
["Tiempo en pausa"] = {
418718,
},
["Defensor de la verdadera línea temporal"] = {
418806,
},
["Artefacto perdido en el tiempo"] = {
418832,
418840,
418959,
},
["Tajo caótico"] = {
419174,
},
["Paliza vil"] = {
419241,
},
["Burbuja valiente"] = {
419272,
419947,
419950,
},
["Brecha caótica"] = {
419289,
},
["Golpe de tiempo"] = {
419737,
420144,
},
["Cisma infinito"] = {
419327,
419328,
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
["Exhalación de bronce"] = {
419351,
},
["Arcane Explosion Visual"] = {
419391,
455438,
1244362,
},
["Radiancia de bronce"] = {
419447,
},
["Radiancia infinita"] = {
419448,
421057,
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
["Piernas de malla cuánticas"] = {
419496,
},
["Piernas de cuero cuánticas"] = {
419498,
},
["Piernas de tela cuánticas"] = {
419499,
},
["Enlace temporal"] = {
419511,
419512,
},
["Erupción cronal"] = {
419516,
419517,
},
["Tiempo suelto"] = {
419523,
419524,
419526,
419527,
},
["Cantimplora"] = {
419830,
},
["Animación inactiva"] = {
419599,
},
["Desastre de moda"] = {
419807,
},
["Bomba de teletransporte"] = {
419856,
419857,
},
["Disparo imbuido: Bronce"] = {
419966,
},
["Disparo repetido"] = {
420055,
},
["¡Arrojar ropas!"] = {
420174,
},
["Luminosidad de moda"] = {
420150,
},
["Invención inestable"] = {
420191,
},
["Fragmentos de estrellas"] = {
422503,
1240204,
},
["Montar Zarzabedul"] = {
420288,
},
["Mordedura imbuida de energía vil"] = {
420613,
},
["Deshilvanar"] = {
1264378,
1264379,
},
["Explosión de feeris"] = {
422375,
},
["[DNT] Cosmetic: Lysander Idle"] = {
422599,
},
["Confluencia piroarcana"] = {
423044,
},
["Barrera prismática masiva de Khadgar"] = {
423821,
},
["Polimorfia urticante de Khadgar"] = {
423831,
},
["Runa del Umbracrin"] = {
424173,
424177,
},
["Luz de luna ilimitada"] = {
425206,
425217,
425219,
428682,
},
["La luna eterna"] = {
424113,
},
["Camino del cazamareas"] = {
424142,
},
["Camino de antiguos horrores"] = {
424153,
},
["Camino del Señor de la Pesadilla"] = {
424163,
},
["Camino del tormento del corazón"] = {
424167,
},
["Runa de Umbracrin"] = {
424175,
},
["Camino de la tumba dorada"] = {
424187,
},
["Camino del tiempo retorcido"] = {
424197,
},
["Reflejo equivocado"] = {
424229,
},
["Reflejo correcto"] = {
424230,
},
["[DNT] Eject Player"] = {
424298,
},
["Artillería arcana"] = {
424331,
},
["Batería arcana"] = {
424334,
},
["Luna menor"] = {
424588,
},
["Ejército de un dragón"] = {
424955,
},
["Transform into sprite [DNT]"] = {
425125,
},
["Dream Dissolve Out and In"] = {
425699,
},
["Paliza arcana"] = {
425706,
},
["Teletransporte: El Alba del Infinito"] = {
426121,
},
["Teletransporte: Trono de las Mareas"] = {
426132,
426464,
},
["Sueño aletargado"] = {
426388,
},
["Teletransporte: El Sempibrote"] = {
426410,
},
["Vínculo glauco"] = {
426554,
},
["Perturbación espacial"] = {
426974,
426982,
},
["Compresión espacial"] = {
428139,
428148,
},
["Disposición caótica"] = {
428493,
},
["La luz de Elune"] = {
428655,
},
["Prueba de los loa"] = {
429013,
448476,
},
["Teletransporte de Valdrakken al Campamento Central"] = {
429033,
},
["Ventaja de arcanista"] = {
429273,
},
["Guardia lunar"] = {
429520,
430581,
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
["Lunación"] = {
429539,
},
["Orden estelar"] = {
429668,
},
["Caparazón del Vacío"] = {
445262,
},
["Engaño de la Tejedora"] = {
430831,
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
["Bengala del Vacío"] = {
434211,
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
},
["Vil"] = {
431470,
},
["Matriz de inestabilidad"] = {
431484,
},
["Esfera de maná"] = {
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
432731,
432732,
432733,
432734,
432736,
432738,
432739,
432740,
432741,
432742,
},
["Primacía"] = {
431654,
431657,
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
},
["11.0 Z1 - Q02 - Accept - Korgran (YGR)"] = {
431786,
},
["Amo del destino"] = {
431840,
431846,
436156,
},
["Temporalidad"] = {
431872,
431873,
},
["Convergencia temporal"] = {
431984,
431991,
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
["Senda de la prisión primigenia"] = {
432254,
},
["Senda del legado amargo"] = {
432257,
},
["Senda del Sueño abrasador"] = {
432258,
},
["Embestida fásica"] = {
432969,
},
["Teletransporte de Amirdrassil a Ventormenta"] = {
433012,
},
["Teletransporte de Amirdrassil a Hyjal"] = {
433017,
},
["Teletransporte de Amirdrassil a Costa Oscura"] = {
433021,
433022,
},
["Teletransporte de Amirdrassil a Val'sharah"] = {
433024,
},
["Teletransporte de Costa Oscura a Bel'ameth"] = {
433037,
444643,
},
["Paso escurridizo"] = {
444920,
},
["Teletransporte de Hyjal a Bel'ameth"] = {
433050,
444646,
},
["Teletransporte de Val'sharah a Bel'ameth"] = {
433055,
444654,
},
["Error de mezcla"] = {
433063,
},
["[DNT] Magni's Mystery Blast"] = {
433149,
},
["Teletransporte de Amirdrassil a Plumaluna"] = {
433171,
},
["Teletransporte de Plumaluna a Bel'ameth"] = {
433174,
444662,
},
["Nerubiano"] = {
456681,
456683,
},
["Agua de manantial primigenia"] = {
433726,
},
["Agua de manantial purificada"] = {
433734,
434218,
},
["Energía errática"] = {
433796,
1246224,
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
["Tromba inestable"] = {
434021,
434022,
434070,
434071,
434072,
},
["Mejora de tuercas"] = {
433946,
},
["Banda del despertar"] = {
434417,
},
["Marca lunar"] = {
434499,
},
["[DNT] Spark"] = {
1285712,
},
["Eco temporal"] = {
435263,
},
["Cronotormenta"] = {
435367,
},
["Vela con aroma a café"] = {
435885,
435889,
},
["Desgarro de causalidad"] = {
436117,
},
["Fragmentación inexplicable"] = {
436122,
},
["Eco infinito"] = {
436292,
},
["Potenciación lumínica"] = {
436305,
455669,
},
["Presencia enmascarada"] = {
436366,
},
["Engaste de joyero sañoso"] = {
436700,
1261765,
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
["Atomizado"] = {
1225445,
},
["Portador potenciado"] = {
438253,
440978,
},
["Portal: Lunargenta"] = {
1248490,
},
["Duplicación arcana"] = {
439189,
439190,
},
["Infusión cristalina"] = {
442682,
},
["Montar vehículo y cambiar reacción"] = {
439550,
},
["Arrebato arcano"] = {
440357,
441312,
1227782,
1227784,
1243908,
},
["Caos intemporal"] = {
440916,
},
["Caída en red"] = {
441715,
},
["Hambre ancestral"] = {
1233464,
},
["Red reactiva"] = {
442230,
},
["Resguardando hilos"] = {
442489,
},
["Teleport and sound Only [DNT]"] = {
442610,
},
["Revelar feromonas"] = {
442618,
},
["Presa herida"] = {
442808,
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
["[DNT] Bronze Channeling"] = {
442979,
},
["Locus de poder"] = {
443389,
443408,
443410,
443413,
1316427,
1316430,
1316431,
},
["Astilla arcana"] = {
443763,
},
["Sobre arcano"] = {
443985,
},
["Sobre un caballo más bayo"] = {
444936,
},
["Instintos controlados"] = {
444720,
454214,
},
["Descarga de plasma titánico"] = {
444638,
},
["Cólera del archimago"] = {
444968,
},
["Camino de la fundición corrompida"] = {
445269,
},
["Maestría maldita"] = {
448331,
448332,
448333,
},
["Versatilidad maldita"] = {
448326,
448327,
448328,
},
["Celeridad maldita"] = {
448334,
448335,
448336,
},
["Golpe crítico maldito"] = {
448337,
448338,
448339,
},
["Camino de la nave insignia arathi"] = {
445414,
},
["Camino de la ascensión nerubiana"] = {
445416,
},
["Camino de la ciudad arruinada"] = {
445417,
},
["Camino del puerto sitiado"] = {
445418,
464256,
},
["Camino de la fortaleza crepuscular"] = {
445424,
},
["Camino de la hidromielería llameante"] = {
445440,
},
["Camino de las velas de amparo"] = {
445441,
},
["Camino de los jinetes de la tormenta caídos"] = {
445443,
},
["Camino de reverencia de la Luz"] = {
445444,
},
["Esencia destrozada"] = {
445798,
1235733,
},
["Esencia destrozada - Inventiva"] = {
445802,
1239983,
},
["Esencia destrozada - Ingenio"] = {
445852,
1239986,
},
["Esencia destrozada - Fabricación múltiple"] = {
445857,
1239984,
},
["Forgotten Shadecaster"] = {
445989,
445997,
446014,
},
["Dirigible de surcabismos"] = {
455563,
},
["Portal: Dornogal"] = {
446534,
446538,
},
["Teletransporte: Dornogal"] = {
446540,
},
["Regreso a las Islas del Eco"] = {
447083,
},
["Faro de redistribución de energía"] = {
455227,
455228,
},
["Pesadilla fatal"] = {
462435,
},
["Barrera de Vacío"] = {
1224644,
1225381,
1235807,
1236563,
},
["Fénix arcano"] = {
448659,
},
["Potenciación de vela"] = {
448918,
},
["Ride Vehicle (DNT)"] = {
449079,
},
["Instrucciones crípticas"] = {
449948,
},
["Emisión de forja de maná errante"] = {
449952,
},
["Chispa del Magi"] = {
450004,
453898,
453911,
453912,
453925,
454016,
},
["Normalización colector de energón de transportador"] = {
450025,
},
["No mires atrás"] = {
451447,
},
["Arrinconar"] = {
450845,
},
["Arsenal sinfónico"] = {
451194,
},
["Inspiración umbría"] = {
450419,
},
["Descarga entrópica"] = {
1254928,
},
["Oleada demoníaca"] = {
452416,
452435,
452489,
1245496,
},
["Vigía de centinela"] = {
451564,
},
["Scanner Teleport [DNT]"] = {
451768,
451942,
451992,
},
["Absorbeley"] = {
452196,
453758,
},
["Eureka"] = {
452198,
},
["Estudiante del sufrimiento"] = {
453236,
},
["Mirada abisal"] = {
452497,
},
["Esfera etérea"] = {
452535,
452547,
452554,
},
["Moneda sinoatada (cruz)"] = {
452538,
452917,
},
["Moneda sinoatada"] = {
452542,
452544,
452555,
452557,
452558,
452559,
452740,
452741,
452742,
453010,
453012,
453014,
453016,
},
["Moneda sinoatada (cara)"] = {
452923,
456479,
},
["Familiar energizado"] = {
454020,
},
["Toque del magi mejorado"] = {
453002,
},
["Teletransporte: Máquina del Despertar"] = {
453336,
460387,
},
["Teletransporte: Vestíbulo del Despertar"] = {
453337,
},
["Recuerdo de muerte burlada"] = {
453490,
453492,
},
["Debilitamiento arcano"] = {
453599,
},
["Armonización con el éter"] = {
453601,
458388,
},
["Eco absorbeley"] = {
453770,
457507,
},
["Poder manifiesto"] = {
1245640,
},
["Mini ToS [DNT]"] = {
453952,
},
["Hasta que se cancele Uber DoT"] = {
455320,
},
["[DNT] Read Scroll Statue"] = {
455684,
},
["Domo arcano"] = {
1293036,
1293038,
1293039,
},
["Muchas balas"] = {
456627,
},
["Masacre de macromisiles"] = {
456935,
456944,
457138,
457141,
},
["Dolor de Azeroth"] = {
456890,
},
["Túnel kóbold destruido"] = {
456909,
457047,
},
["Ira de Azeroth"] = {
457277,
457279,
},
["¡Potenciación concedida!"] = {
467063,
},
["Cataplasma de polimorfia"] = {
458162,
},
["Láseres sobrecargados"] = {
458220,
},
["Protector's Bolt [DNT]"] = {
458227,
},
["Impacto titánico"] = {
458319,
},
["Eco de Chispa del Magi"] = {
458375,
},
["Intelecto inspirado"] = {
458437,
},
["Tierra sobrecargada"] = {
458799,
},
["Montar vehículo - Asiento 2 - Hierro Negro desde arriba"] = {
460333,
},
["Ride Vehicle - Seat 3 - Dark Iron from Above [DNT]"] = {
460336,
},
["Temblor de cámara - Pequeño"] = {
460795,
},
["Temblor de cámara - Pequeño, más sutil"] = {
460797,
},
["Misiles cargados"] = {
461251,
1221926,
},
["Adorno del Consorcio"] = {
461260,
},
["Tormenta mental"] = {
461261,
461531,
473304,
473307,
473309,
1214748,
1215424,
},
["Flujo abisal"] = {
461264,
1233443,
1233452,
},
["Orbes resonantes"] = {
461453,
},
["Recomposición de energía"] = {
461457,
},
["Nube estática"] = {
461515,
},
["Varitatralladora"] = {
461774,
},
["Enviando señales"] = {
461816,
},
["Trampa de fase"] = {
1246724,
},
["Rezo oscuro"] = {
462663,
},
["Portal a Lunargenta"] = {
1278017,
},
["Bombardeo en masa"] = {
463185,
},
["Astillado"] = {
1241149,
},
["Ultravelocidad de gólem"] = {
463852,
463853,
},
["[DNT] RTC + Teleport"] = {
463902,
},
["[DNT] Light"] = {
1286632,
},
["Protección de guardaespaldas"] = {
465310,
},
["Destruir magia"] = {
465805,
},
["Embate de poder"] = {
466836,
466837,
},
["Destrucción masiva"] = {
1249433,
},
["Camino a las Vías Acuáticas"] = {
467546,
},
["Camino de la refinería de azerita"] = {
467553,
467555,
},
["Etereovisión"] = {
467633,
467634,
467636,
},
["Teletransporte: Las Vías Acuáticas"] = {
467798,
},
["Estrellas giratorias"] = {
468743,
},
["Cañón Guardia de las sombras"] = {
469003,
},
["Esquife Guardia de las sombras"] = {
469011,
},
["Game Object Despawn Effect"] = {
469129,
},
["Espinas arcanas"] = {
470628,
},
["Nova arcana"] = {
471136,
473251,
1270012,
},
["Metamorfosis del Vacío"] = {
471306,
473671,
1217607,
1225789,
},
["Marcador de teletransportación de Ve'nari"] = {
1249518,
},
["Módulo de reubicación"] = {
472219,
},
["Radiación arcana."] = {
472589,
472767,
},
["Erupción de azerita"] = {
473198,
},
["Dispersión de multitudes"] = {
473258,
},
["Subir al Surcanubes"] = {
473503,
},
["¡Shhhhhh!"] = {
473518,
},
["[DNT] Arathi Sprinter"] = {
473543,
},
["Lanza del Vacío"] = {
473661,
1223889,
},
["Persecución vil"] = {
473928,
1223664,
},
["Lanzamiento de hacha"] = {
1214647,
1214663,
},
["Astucia"] = {
1223171,
},
["Energía arcana"] = {
1242084,
1242086,
},
["Embate repulsor"] = {
474496,
},
["Despejamultitudes"] = {
474517,
},
["Azerita pulsante"] = {
1213142,
},
["Metamorfosis posible"] = {
1213809,
},
["Grilletes etéreos"] = {
1214032,
1214038,
1282054,
1282055,
},
["Poder ascendiente"] = {
1214123,
1220717,
},
["Réplica de azerita"] = {
1214673,
},
["Transfigurar"] = {
1214783,
1214790,
1214794,
},
["Manifestación violenta"] = {
1214874,
},
["Hover Cosmetic"] = {
1215224,
},
["Regoblinización atómica"] = {
1215363,
},
["Correntadas de maná"] = {
1215573,
},
["Ciclo de depredación"] = {
1215601,
},
["Oleada errática"] = {
1215855,
1237099,
1257103,
},
["Novela de romance tórrida inédita"] = {
1216424,
1216427,
},
["¡No me arruines el final!"] = {
1216428,
1216429,
},
["Desplazamiento espacial"] = {
1216559,
},
["Lanza de Shahata"] = {
1216645,
},
["Trayectoria del interruptor"] = {
1216786,
},
["Cosecha etérea"] = {
1223417,
},
["Reconstrucción etérea"] = {
1223446,
},
["Conducto del abismo"] = {
1217199,
},
["¡Toma una selfie!"] = {
1217326,
},
["Elegir filtro"] = {
1217354,
},
["Llamar a mi agente"] = {
1217418,
1217433,
},
["Llamar a mi corredor"] = {
1217435,
1217449,
},
["Llamar a mi madre"] = {
1217437,
1217452,
},
["Marcado rápido"] = {
1217510,
},
["Lanza del Vacío potenciada"] = {
1217611,
},
["Descarga de frenesí"] = {
1217634,
},
["{DNT} Arcaneform"] = {
1217777,
},
["Teletransporte: Operación: Compuerta"] = {
1218105,
},
["Traslación fásica"] = {
1218148,
1220679,
},
["Fractura de nexo"] = {
1226341,
},
["Divisor de multitudes"] = {
1218353,
1218354,
1218355,
1218356,
},
["Festín de esencia"] = {
1218534,
1218538,
1221013,
},
["Zona de expulsión"] = {
1219471,
},
["Cortador de energía"] = {
1218668,
1237084,
},
["Matriz de desplazamiento"] = {
1218625,
1218626,
},
["Racha caliente"] = {
1219035,
},
["Brecha abisal"] = {
1219074,
1219075,
1219078,
1219210,
},
["Abismo implacable"] = {
1219171,
},
["Brecha de alma"] = {
1219212,
},
["Atomizar"] = {
1219223,
},
["Radiación arcana"] = {
1219248,
},
["Cañón arcano de desintegración"] = {
1219263,
1219346,
1219347,
},
["Soundwave Cosmetic"] = {
1219268,
},
["Residuo de maná potente"] = {
1219354,
},
["Manifestación de matrices"] = {
1219450,
1219459,
1226752,
},
["Garras fásicas"] = {
1219482,
},
["Salva erradicadora"] = {
1219532,
1219611,
1241142,
},
["Jabalina vinculante"] = {
1219537,
1219704,
1220671,
1221542,
1221544,
1221561,
1221562,
1231852,
1239487,
1244459,
},
["Golpe de distorsión"] = {
1219542,
1220390,
1227148,
1227152,
1239281,
1240810,
},
["Asalto sobrecargado"] = {
1220485,
},
["Protocolo: Purga"] = {
1224305,
},
["Glifo arcano volátil"] = {
1220727,
},
["Barrera superpoderosa"] = {
1221107,
},
["[DNT] Incorporeal"] = {
1220887,
},
["[DNT] Ready Spellcast"] = {
1252369,
},
["Metamorphosis Duration"] = {
1221169,
},
["Oleada k'areshi"] = {
1221478,
},
["Ritual errático"] = {
1221532,
1221533,
1221536,
1244468,
},
["Ofensiva de alma"] = {
1221559,
},
["Maraña de alma"] = {
1236376,
},
["Salto de acechador lejano"] = {
1222183,
},
["Ligar"] = {
1226697,
1231156,
},
["Tornado arcoíris"] = {
1222133,
},
["Ira de devorador"] = {
1222232,
1226330,
1226539,
},
["Torrente inestable"] = {
1222329,
},
["Autómata potenciado"] = {
1223364,
},
["Cascada de destrozos"] = {
1222999,
},
["Sobrecargar gólem"] = {
1231176,
},
["[Do not use]Soul Eruption"] = {
1223152,
1223153,
1223495,
1223502,
1225607,
},
["Cables dañados"] = {
1223188,
},
["Olvido invasor"] = {
1223202,
1235045,
},
["Tajo arcano"] = {
1231224,
},
["Lodo arcano"] = {
1223234,
1223235,
},
["Gran explosión de torreta"] = {
1223239,
},
["Sed de poder"] = {
1283393,
1283522,
},
["[DNT]Soul Eruption"] = {
1223500,
},
["Desvío energizado"] = {
1223597,
},
["[Do not use]Whip of the Soul"] = {
1223866,
1223868,
},
["Extracción espiritual"] = {
1223884,
},
["Sin desperdicio"] = {
1223918,
},
["Coalescencia de esencia"] = {
1223967,
},
["Acritud"] = {
1223976,
},
["Latigazo místico"] = {
1224026,
1237629,
1248464,
},
["[Do not use]Mega Soul Eruption"] = {
1224042,
1224044,
},
["[Do not use]Fragile Void Orb"] = {
1226250,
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
["Machaque purgador"] = {
1224733,
},
["Núcleo protegido"] = {
1224736,
1224749,
},
["Atado al juramento"] = {
1239997,
},
["Ráfagas arcanas"] = {
1224762,
1224763,
1224765,
},
["Susurros del destino"] = {
1224793,
1224799,
1224808,
1224811,
1224813,
1225215,
1228379,
1228480,
1236913,
1237187,
1240879,
1249985,
},
["Ligado al destino"] = {
1224865,
1225003,
1228380,
},
["Imágenes fractales"] = {
1227760,
},
["Astillas del destino"] = {
1224868,
1237184,
},
["Zona de supresión"] = {
1224903,
1225015,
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
["Vuelo cósmico"] = {
1224975,
},
["Orden: Asediar"] = {
1225016,
},
["Daga ceremonial"] = {
1225162,
1225175,
1225179,
},
["Emisión anómala"] = {
1225163,
1225166,
1225167,
1225172,
},
["Oleada de silencio"] = {
1225193,
1225201,
1225205,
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
["Miedo a lo desconocido"] = {
1225218,
1225221,
1225226,
1225308,
1239691,
},
["Escape de maná"] = {
1225219,
},
["Salto cósmico"] = {
1225305,
},
["Anomalía estable"] = {
1225309,
1225569,
},
["Machaque galáctico"] = {
1225331,
1234817,
1234896,
},
["Reclamar destino"] = {
1225440,
1225450,
1226848,
},
["Desplazamiento de fase"] = {
1225406,
1225408,
1225496,
1228246,
1228251,
1228252,
1230338,
1232524,
1232680,
1242226,
1242374,
1242375,
1242377,
1262124,
1278246,
},
["Prey Trail [DNT]"] = {
1289353,
},
["Llamado de alma"] = {
1235213,
},
["Haz de escape"] = {
1225613,
1225617,
1225627,
1225630,
1225639,
1225657,
1225698,
},
["Convergencia de fuego de alma"] = {
1225616,
1225624,
1225626,
1225629,
1249065,
1249068,
},
["Mundo en crepúsculo"] = {
1249203,
1249213,
1249216,
1249217,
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
},
["Protección de bronce"] = {
1225990,
},
["Golpe mataestrellas"] = {
1226360,
1226449,
},
["Nova mataestrellas"] = {
1226042,
},
["Runas del despertar"] = {
1226252,
1227667,
1227750,
},
["Evocar espíritu"] = {
1226308,
1248700,
},
["Atadura de infusión"] = {
1226311,
1238197,
1238751,
1243776,
},
["Arco largo de fibra abisal"] = {
1242285,
},
["Icor arcano"] = {
1235797,
1243771,
},
["Muerte giratoria"] = {
1226339,
1226587,
1226605,
1226610,
1226641,
},
["Cicatriz crepuscular"] = {
1226363,
},
["Órbita oscura"] = {
1226384,
},
["Electrocución errante"] = {
1226398,
1237734,
},
["Ráfaga de sobreinfusión"] = {
1226394,
1226395,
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
["Imagen soberana"] = {
1226404,
},
["Astrodestrozado"] = {
1226420,
},
["Destino herido"] = {
1226444,
},
["Potenciación maléfica"] = {
1226469,
},
["El camino del juego"] = {
1226482,
},
["Ritual interrumpido"] = {
1226492,
},
["[Do not use]Astral Infusion Burst"] = {
1226821,
1226824,
},
["Orbe de desgarre de alma"] = {
1226827,
1241090,
},
["Retroceso del nexo"] = {
1226859,
},
["Tormenta de hechizos primigenia"] = {
1226877,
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
["Cultivo arcano"] = {
1227031,
1231542,
1231699,
1231702,
},
["Hebra perforadora"] = {
1227261,
1227742,
},
["Aniquilación crispaalma"] = {
1227277,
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
1227329,
1237103,
},
["Cataclismo astral"] = {
1227348,
},
["Resonancia arcana"] = {
1227377,
1227379,
},
["Potenciación fugaz"] = {
1227413,
},
["Puños del Señor del Vacío"] = {
1244609,
1244610,
},
["Corte hambriento"] = {
1227685,
1239123,
1239127,
1239507,
1239519,
1239525,
1239541,
},
["Olvido volátil"] = {
1227767,
1229335,
},
["[DNT] Ethereal Arcane Cloak"] = {
1227712,
},
["Fusionar alavacío"] = {
1227715,
1227897,
},
["Implosión de esencia"] = {
1227848,
1231059,
1239975,
1239976,
1239980,
1261800,
},
["teleport (DNT)"] = {
1292908,
},
["Agarre agonizante"] = {
1228030,
1228031,
},
["Convocar a la Guardia de las Sombras"] = {
1228065,
},
["Sifón arcano"] = {
1228100,
1228103,
1231540,
1231543,
1269151,
1269162,
},
["Tempestad silenciadora"] = {
1228161,
1228168,
1228188,
},
["Aliento dimensional"] = {
1228163,
1228164,
1228196,
1228197,
1236872,
1237068,
},
["Electrocución cósmica"] = {
1228167,
},
["Cosecha astral"] = {
1228212,
1228213,
1228214,
1229051,
1229346,
1229347,
1229348,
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
["Collector Energy Progress 02"] = {
1228247,
},
["Collector Energy Progress 03"] = {
1228254,
},
["Marca de poder"] = {
1228450,
1228454,
},
["Gafas teñidas de maná"] = {
1232228,
},
["Sombrerang"] = {
1233111,
1233141,
1233146,
1233148,
1233155,
},
["Estabilización de absorción"] = {
1229394,
1242143,
},
["[Do not use]Soulflare Sacrifice"] = {
1230236,
},
["Sacrificio de fulgor de alma"] = {
1230237,
1230240,
},
["[Do not use]Mega Arcane Transformation"] = {
1230265,
1230369,
},
["Iris de enfoque prismático"] = {
1252389,
},
["Sacrificio de maná"] = {
1230513,
1230529,
},
["Aplastamiento cósmico"] = {
1230690,
1230691,
},
["Nova de éter"] = {
1230921,
1233699,
1233700,
1233701,
},
["Awakening Runes"] = {
1230925,
},
["Onda de éter"] = {
1230929,
},
["Manifestación genérica"] = {
1230993,
1230994,
1230995,
},
["Aluvión astral"] = {
1231009,
1236207,
},
["Campeón de Azmerloth"] = {
1231072,
},
["Rasgadura cósmica"] = {
1231097,
},
["Batería k'areshi descargada"] = {
1231104,
},
["Ligar almas"] = {
1231130,
},
["Sudario de maná velado"] = {
1231221,
},
["Atracón de maná"] = {
1231363,
},
["Festín de maná"] = {
1231360,
1242628,
},
["Copiar forma humanoide"] = {
1231374,
},
["Secuencia primaria"] = {
1231567,
1231568,
1231569,
1237322,
},
["Enjambre del Vacío"] = {
1272955,
1272957,
1273027,
},
["Estallido de hiperluz"] = {
1231674,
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
["Enredo de maná"] = {
1231760,
1231761,
},
["Aparición de dríade"] = {
1231815,
},
["Volver al futuro"] = {
1231881,
},
["Empalamiento de nucleochispa"] = {
1231923,
1257114,
},
["Armonizar vendas"] = {
1231954,
1237240,
},
["Represalia temporal"] = {
1232262,
},
["Sellar la forja"] = {
1232327,
1232388,
1232392,
1234728,
1234732,
1234746,
},
["Oleada inestable"] = {
1232407,
1232408,
1232409,
1232410,
},
["Transposición temporal"] = {
1236723,
},
["Energía fugaz"] = {
1232724,
},
["Picadura oscura"] = {
1244879,
},
["Cortavendas"] = {
1232929,
},
["Sangre de K'aresh"] = {
1232940,
},
["Imagen fásica"] = {
1239920,
},
["Susurros del Vacío"] = {
1233630,
1233639,
},
["Un druida elfo de la noche aparece"] = {
1233242,
},
["Un paladín elfo de sangre aparece"] = {
1233252,
},
["Arremetida explosiva"] = {
1233259,
},
["Disco de crecimiento"] = {
1252456,
},
["Desgarrar vendas"] = {
1233352,
},
["Astilla de maná"] = {
1233415,
1233422,
1233423,
},
["Invocar alfombra"] = {
1233538,
},
["Invocar alfombra de historias"] = {
1233544,
},
["Quitar alfombra de historias"] = {
1233548,
},
["Prisma abisal implacable"] = {
1239674,
},
["Flecha de golpeargento"] = {
1233602,
1233617,
1233649,
1235356,
1257544,
1257574,
1259870,
},
["Residuo de plata"] = {
1233689,
},
["Eterdisco de Naran"] = {
1233783,
},
["Bendición de Naran"] = {
1233808,
},
["Del futuro"] = {
1233932,
},
["Rayo estabilizador"] = {
1234009,
},
["Aparece el guerrero huargen"] = {
1234115,
},
["Aparece el mago enano"] = {
1234222,
},
["Gravedad aplastante"] = {
1234248,
},
["Gravedad invertida"] = {
1234249,
},
["Ritual natonocturno"] = {
1234260,
1247803,
},
["Explosión fotónica"] = {
1234310,
1234316,
1234324,
1234579,
1235346,
},
["¡Soy mis cicatrices!"] = {
1242022,
},
["Toque de malicia"] = {
1242992,
},
["Magias volátiles"] = {
1234774,
1234775,
},
["Fauces cósmicas"] = {
1234902,
},
["Mirada dimensional"] = {
1234541,
},
["Salva de golpeargento"] = {
1234564,
1235553,
1235617,
1243981,
1243982,
},
["Pilar de ataque etéreo"] = {
1234674,
},
["Antena astral"] = {
1239641,
},
["[DNT] Teleport To Ethereal"] = {
1234776,
},
["Colapso del nexo"] = {
1234906,
},
["Fragmentación dimensional"] = {
1234907,
},
["Consumo de maná"] = {
1235191,
1235223,
1235233,
},
["Abrazo de la vinculadora de almas"] = {
1235633,
},
["Latigazo místico de Naazindhri"] = {
1239810,
},
["Ráfaga astrofísica"] = {
1237097,
1237098,
},
["Proyector pérfido"] = {
1235566,
1244444,
},
["Cacería implacable"] = {
1235614,
},
["Mundo destruido"] = {
1237080,
},
["Eyección de alma"] = {
1236127,
},
["Runa de fuerza explosiva"] = {
1236192,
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
1236251,
},
["Bendición de Nalorakk"] = {
1236351,
},
["Filo encantado de contrabandista"] = {
1237009,
1237010,
1237012,
1237013,
},
["Aliento cósmico"] = {
1236548,
},
["Baluarte arcano"] = {
1293661,
},
["Restauración arcana"] = {
1236600,
},
["Disipación arcana"] = {
1236627,
},
["Collector Energy Progress 01"] = {
1236646,
},
["Tejido eterno"] = {
1236910,
},
["Géiser arcano"] = {
1236778,
},
["Favor de dríade"] = {
1236851,
},
["Núcleo agotado"] = {
1236835,
1237766,
1259146,
1259147,
},
["[Do not use]Arcane Armor"] = {
1236882,
},
["Ola de energía"] = {
1237011,
},
["Potenciación etérea"] = {
1237082,
1237142,
1237202,
1237208,
1245763,
1251149,
},
["Energía fásica"] = {
1237094,
1237095,
1238017,
},
["Teletransporte: Ecodomo Al'dani"] = {
1237124,
},
["[DNT] Ping Nearby Summon"] = {
1237136,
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
["Camino del ecodomo"] = {
1237215,
},
["Lanzamiento anulador"] = {
1237256,
},
["Ciclo temporal"] = {
1237269,
},
["Estallido gamma"] = {
1237325,
},
["Salva de arcanoensamblaje"] = {
1237381,
1237598,
1237600,
},
["Banda devoradora"] = {
1259213,
1259216,
1259229,
},
["[DNT] Ping Nearby Monster"] = {
1237590,
},
["Marca de capitana forestal"] = {
1237614,
1259856,
1260100,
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
["Cruzada corrompida"] = {
1237711,
1257606,
},
["11.2 Delves - Ethereals01 - V03 - Energy Pipe: Explosion (Hufton)"] = {
1237714,
},
["Rebote golpeargento"] = {
1237729,
1259869,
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
["Alma de Velaryn"] = {
1237743,
},
["Alma de Adarus"] = {
1237767,
},
["Alma de Ilyssa"] = {
1237760,
},
["Invocación resonante"] = {
1237769,
1238867,
},
["[DNT] Ping Nearby Cave Draenei"] = {
1237840,
1239602,
},
["Abrazo de alma destrozada"] = {
1237859,
},
["[Do not use]Precast missile from tubes"] = {
1237870,
},
["[Do not use]Precast missile"] = {
1237872,
1240059,
},
["Momento de antojo"] = {
1238488,
1238495,
},
["Esquirlas de vaciocristal"] = {
1238693,
},
["Barra de vaciocristal"] = {
1238697,
},
["Moldeaalmas"] = {
1238739,
},
["Golpe astillado"] = {
1238840,
},
["Devastación umbría"] = {
1238909,
},
["Tranquilización cósmica"] = {
1239134,
},
["Destrozar conducto"] = {
1239141,
},
["Senda del Devoratodo"] = {
1239155,
},
["Cromi aparece"] = {
1239496,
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
["[DNT] Ping Mean Summon"] = {
1239670,
},
["Barrido arcano"] = {
1239766,
},
["Golpe místico"] = {
1239773,
},
["Machaque místico"] = {
1239792,
},
["Ráfaga desatada"] = {
1239963,
},
["Foco desatado"] = {
1239973,
1239974,
},
["[Do not use]Essence Implosion"] = {
1239989,
},
["Bendición del juramentado"] = {
1240000,
1240578,
},
["Barrera del juramentado"] = {
1240002,
},
["Bombas de tiempo"] = {
1240102,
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
},
["[Do not use]Living Silk Barrier"] = {
1240383,
},
["Oleada volátil"] = {
1240434,
1240437,
1240440,
},
["Cancel Volatile Surge"] = {
1240564,
},
["Quemadura astral"] = {
1240705,
1240708,
1251092,
},
["Cancel Astral Burn"] = {
1240713,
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
["Embate energizado"] = {
1240811,
1240820,
1240821,
},
["Invocación de fase"] = {
1240915,
1241174,
},
["Meteoritos"] = {
1240913,
},
["Arcanoexplosión erradicadora"] = {
1240916,
},
["Tromba errática"] = {
1240925,
1241000,
},
["Snowball Despawn Effect"] = {
1241006,
},
["Advertencia final"] = {
1241032,
1258336,
},
["[Do not use]Mystweave Tether"] = {
1241056,
},
["[Do not use]Mystether Rupture"] = {
1241061,
},
["[Do not use]Soulfire Convergence"] = {
1241084,
},
["Filovacío"] = {
1245414,
},
["Excavación arcana"] = {
1241312,
},
["Escudoarcano"] = {
1241303,
1255450,
},
["[DNT]cosmic missile"] = {
1241381,
},
["[DNT]Power up"] = {
1241407,
},
["Intuición aguda"] = {
1241530,
},
["Escupitajo arcano"] = {
1241596,
},
["Infusión de portal"] = {
1241753,
1241777,
},
["Perspicacia ingeniosa"] = {
1241759,
},
["Precisión del dracohalcón"] = {
1241761,
},
["Enfoque frenético"] = {
1241762,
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
["Inmolación de alma"] = {
1242475,
},
["Bomba de tiempo kareshi"] = {
1242033,
},
["Ecos del sino"] = {
1242000,
1242006,
},
["Secuelas ardientes"] = {
1242208,
1242212,
1242222,
},
["Náuseas de teletransportación"] = {
1242233,
},
["Llamada de la Legión: Inquisidor infernal"] = {
1242276,
},
["Tsunami arcano"] = {
1242357,
},
["Llamada de la Legión: Despellejador infernal"] = {
1242368,
},
["Salto infernal"] = {
1242378,
1277094,
},
["Robo de alma infernal"] = {
1242390,
},
["Llamada de la Legión: Carcelero infernal"] = {
1242391,
},
["[DNT]DO not target me if I have this Soulfire Convergence"] = {
1242429,
},
["[DNT]DO not target me if I have Soulfray Annihilation"] = {
1242434,
},
["Filo cubierto de Vacío"] = {
1242465,
1242466,
},
["Vacuidad"] = {
1242492,
1242504,
},
["Calamitoso"] = {
1242495,
},
["Catastrófico"] = {
1242496,
},
["Garras fantasma"] = {
1242547,
},
["Moldeaalmas mejorado"] = {
1242763,
},
["Dulce liberación"] = {
1242768,
1244307,
},
["Etéreo consumido"] = {
1242777,
1242780,
},
["Latigazo arcano"] = {
1242784,
},
["Gritos de un cielo olvidado: An'xoth"] = {
1242875,
},
["Gravedad abisal"] = {
1242881,
},
["Gritos de un cielo olvidado: An'zuq"] = {
1242895,
},
["Gritos de un cielo olvidado: An'shuul"] = {
1242897,
},
["Implosión abisal"] = {
1242901,
},
["Nova de almas"] = {
1242903,
},
["Técnicas prohibidas"] = {
1242917,
},
["Aguijón desatado"] = {
1243010,
1243019,
1243023,
1243027,
},
["Distorsiogolpe incorpóreo"] = {
1243133,
},
["Falla de contención"] = {
1243165,
1243272,
},
["Técnica de Khadgar"] = {
1243492,
},
["Técnica de Aegwynn"] = {
1243507,
},
["Perspicacia rebosante"] = {
1243542,
},
["Espacio devastado"] = {
1243693,
1243694,
},
["Fragmento espacial"] = {
1243699,
},
["Supresión de orbe de energía"] = {
1243882,
},
["Jarabe de poder"] = {
1243926,
},
["Singularidad arcana"] = {
1244001,
},
["Tazavesh, el Mercado Velado, modo difícil"] = {
1244018,
},
["Purga del Vacío"] = {
1244220,
},
["Filo del devorador"] = {
1244222,
},
["Ultimátum oscuro"] = {
1244229,
},
["Tormento ondulante"] = {
1244235,
1244237,
1277769,
},
["Explosión de asedio arcana"] = {
1244255,
},
["Foso de voracidad"] = {
1244262,
1244263,
},
["Dulce sufrimiento"] = {
1244295,
},
["Energía torrencial"] = {
1244311,
},
["Misiles abrumadores"] = {
1244329,
1277009,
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
["¡Guardia de las Sombras, a mí!"] = {
1244448,
},
["Eco forjado"] = {
1244502,
},
["Herida rúnica"] = {
1244910,
},
["Guja rúnica"] = {
1244907,
},
["Mirada vil persistente"] = {
1245122,
1245166,
1246915,
},
["Dispositivo arcano improvisado"] = {
1245137,
1283877,
},
["Gasaetérea simbiótica"] = {
1245429,
},
["Sacrificar"] = {
1245453,
1245455,
},
["Ruina de la parca"] = {
1245470,
1245523,
},
["Corriente abisal"] = {
1245498,
},
["[Do not use]Soulweave Chrysalis"] = {
1245670,
},
["Esferas explosivas"] = {
1246002,
},
["Derrame armonizado"] = {
1246022,
},
["Combustible omega"] = {
1246053,
},
["Chisporroteo de maná"] = {
1246217,
},
["Drenaje arcano"] = {
1246233,
},
["Cortafases"] = {
1246328,
},
["Explosión galvánica"] = {
1246359,
},
["Reacción nula"] = {
1246446,
},
["[DNT]Ok to break the machine"] = {
1246538,
},
["Alma templada"] = {
1246555,
},
["Inmolación espontánea"] = {
1246556,
},
["Abrazo de la guadaña"] = {
1246558,
},
["Deber eterno"] = {
1246562,
},
["Maná salvaje"] = {
1246733,
},
["Astillador de energía"] = {
1246754,
},
["Puertabisal caótica"] = {
1246637,
},
["Quiebrapulso"] = {
1246775,
1250008,
},
["Pilares de infusión"] = {
1246993,
1250103,
1252185,
},
["Arcanooleada"] = {
1246947,
},
["Nova en exceso"] = {
1247029,
},
["Hiperinfusión"] = {
1247045,
},
["Garra fractal"] = {
1247212,
1247213,
},
["Presa debilitada"] = {
1247415,
},
["Orador del sino"] = {
1253676,
1264087,
1265768,
},
["Hechicería esférica"] = {
1247525,
},
["Glotón de almas"] = {
1247534,
},
["Instinto demoníaco"] = {
1247538,
},
["Claridad de Akil'zon"] = {
1301768,
},
["Trampa de traslación artesanal"] = {
1247690,
},
["Portales del tiempo manifestados"] = {
1247757,
1247760,
1247761,
},
["Desestabilizar portales del tiempo"] = {
1247762,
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
["Tiempo estabilizado"] = {
1247901,
},
["Portal a Aguja del Odio"] = {
1247959,
},
["Reflejos crepusculares"] = {
1248053,
1249912,
},
["Esencia combinada"] = {
1248064,
},
["Potenciación de traslado"] = {
1248066,
},
["Portal a Aguja del Pesar"] = {
1248075,
},
["Portal a Foso del Resentimiento (Calabozo: Arena Rajavacío)"] = {
1248117,
},
["Teletransporte: Frontal de la Muerte"] = {
1248186,
1289775,
},
["Sobrecarga estelar"] = {
1248479,
},
["Exoesqueleto cósmico"] = {
1248666,
1248667,
1265844,
},
["Protección espiritual"] = {
1248702,
},
["Puyabilis corrosiva"] = {
1295761,
},
["Disipación absoluta"] = {
1248975,
},
["Misiles arcanos potenciados"] = {
1249258,
},
["Nocturno"] = {
1329629,
1329637,
1329642,
1329643,
1329646,
1329657,
1329660,
},
["Polillas lunares"] = {
1332253,
1332257,
1332258,
},
["Augurio nocturno"] = {
1316428,
1316429,
1328480,
1328500,
},
["Nova de fragmento estelar"] = {
1249454,
},
["Fragmento estelar"] = {
1249456,
1254385,
},
["Ritual de la cacería"] = {
1249812,
},
["Golpe de ruina sombría"] = {
1249996,
1259220,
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
["Clarividente"] = {
1250914,
},
["Entramado de línea ley"] = {
1251626,
},
["Teletransportación del Vacío"] = {
1293823,
1300994,
},
["Prisma de salvaguarda"] = {
1251386,
1266508,
},
["Matriz de salvaguarda"] = {
1251388,
1251389,
1294321,
},
["El dolor es debilidad"] = {
1332063,
},
["Iluminación arcana"] = {
1251594,
1284782,
},
["[DNT] Active Conduit"] = {
1251634,
1265868,
},
["Carga de reflujo"] = {
1251772,
1257836,
1282915,
},
["Fractura cósmica"] = {
1251789,
1251807,
},
["[DNT] Arcane Craft"] = {
1252016,
},
["Brewgarden - Horde [DNT]"] = {
1252020,
},
["Cosmetic Portal"] = {
1252060,
},
["Nova de prodigio"] = {
1252416,
},
["Emisor cósmico ilegal"] = {
1252705,
1252710,
},
["Multirrayo reductor"] = {
1252868,
},
["Luna roja"] = {
1252871,
1253582,
},
["Hoja arcana"] = {
1252909,
1252910,
1265561,
},
["[DNT] Impact Visual"] = {
1326582,
},
["Barrera albaluz"] = {
1253770,
},
["Misiles de magia nula"] = {
1253230,
1253237,
},
["Embate vorpal"] = {
1253254,
1281756,
},
["Tajo vorpal"] = {
1253269,
},
["Miniaplastadora 9000"] = {
1253296,
1253301,
},
["Agente de la alegría"] = {
1253319,
},
["Surgimiento meteórico"] = {
1253377,
},
["Caída meteórica"] = {
1253391,
},
["Camino al olvido"] = {
1253399,
},
["Estado de la materia"] = {
1253402,
},
["Ecos celestiales"] = {
1253415,
1256312,
},
["Cólera lunar"] = {
1253600,
1253609,
},
["Diluvio arcano"] = {
1253614,
1291020,
1293598,
},
["Eliminación veloz"] = {
1253668,
},
["Protección de guardia de hechizos"] = {
1253683,
1253686,
1278049,
1284466,
},
["Tormenta lunar"] = {
1253733,
1253734,
},
["Enfoque sobrenatural"] = {
1253817,
},
["Armamentos santificados"] = {
1253836,
},
["Lanza del cielo"] = {
1253878,
1263970,
1266620,
1267049,
1286577,
},
["Gujas del cielo"] = {
1253915,
1253984,
1254076,
1254077,
},
["Colapso de singularidad"] = {
1254411,
},
["Senda de los Brisaveloz"] = {
1254400,
},
["Arremetida rajavacío"] = {
1254561,
1254769,
},
["Orbe de reabastecimiento"] = {
1254534,
1254570,
1254577,
},
["Sendero de negligencia oscura"] = {
1254551,
},
["Sendero de desgracia inflexible"] = {
1254555,
},
["Sendero de la cima suprema"] = {
1254557,
},
["Camino de las profundidades cavernosas"] = {
1254559,
},
["Camino del núcleo fracturado"] = {
1254563,
},
["Senda del magister devoto"] = {
1254572,
},
["Liberación de energía"] = {
1254595,
},
["Marea negra"] = {
1254635,
1263253,
1263255,
1263256,
1285719,
1287074,
},
["Pozo atronador"] = {
1254642,
1254644,
},
["Baluarte del crepúsculo"] = {
1254715,
},
["Velo anochecedor"] = {
1254722,
1254929,
},
["Devoción crepuscular"] = {
1254891,
},
["Salva de saeta de época"] = {
1254761,
1255423,
},
["Teletransporte: Aguja Brisaveloz"] = {
1254840,
},
["Nova devoradora"] = {
1254856,
},
["Tajo crepuscular"] = {
1254886,
},
["Poder del crepúsculo"] = {
1254890,
},
["Vertical Beam Cosmetic"] = {
1255157,
},
["Succionar maná"] = {
1255199,
1255209,
},
["Teletransporte: Cavernas de Maisara"] = {
1255247,
},
["Teletransporte: Foso de Saron"] = {
1255366,
},
["Teletransporte: Punto del Nexo Xenas"] = {
1255391,
},
["Teletransporte: Bancal del Magister"] = {
1255433,
},
["Experimento de alquimia estudiantil"] = {
1255598,
},
["Aceptar el fin"] = {
1256294,
1256309,
},
["Aceleración de masa"] = {
1256295,
},
["Meteoro de lluvia del Vacío"] = {
1256304,
1256305,
},
["Matamundos"] = {
1256353,
1256618,
1256619,
},
["Devoración arcana"] = {
1256691,
1256693,
},
["Sobrecarga de nucelochispa"] = {
1257126,
},
["Oleada de nucleochispa"] = {
1257079,
1257091,
1265334,
1284664,
},
["Electrocución errática"] = {
1257099,
1257105,
},
["Impacto astral"] = {
1257216,
1257220,
1257221,
},
["Detonación de nucleochispa"] = {
1257509,
1257526,
},
["¡Acceso denegado!"] = {
1257539,
},
["Nova de nucleochispa"] = {
1257752,
},
["Toque del archimago"] = {
1258036,
1258134,
},
["Vara aojadora vilrama"] = {
1258247,
},
["¡Zas de Zed!"] = {
1259087,
},
["Teletransporte: Ciudad de Lunargenta"] = {
1259190,
},
["Portal: Ciudad de Lunargenta"] = {
1259194,
1259200,
},
["Descarga devoradora"] = {
1259218,
},
["Arcanocristal levemente estabilizado"] = {
1259273,
1259503,
},
["Inyección cósmica"] = {
1259291,
},
["Zona celestial"] = {
1259328,
},
["Rastro del depredador"] = {
1259431,
},
["Sombra del réquiem empíreo"] = {
1264325,
1268775,
},
["Reunir refuerzos"] = {
1259635,
},
["Enfoque lúgubre"] = {
1260008,
1260013,
},
["Protección de Jaina"] = {
1260225,
1260233,
1260242,
},
["Vivir la historia como un trol"] = {
1261109,
1281858,
},
["Tajo dimensional"] = {
1260448,
},
["Cronobendición"] = {
1260484,
},
["Ciclos energéticos"] = {
1260568,
},
["Cancelar Oleada volátil"] = {
1260587,
},
["Progreso de portal"] = {
1261252,
},
["Armadura de almas"] = {
1261414,
},
["Reino de los caídos"] = {
1261460,
},
["Hueso"] = {
1261760,
},
["Eclipsado"] = {
1262055,
},
["Colapso de flujo"] = {
1262084,
1262088,
1262089,
1264029,
1264037,
1264040,
},
["Constelación oscura"] = {
1262148,
1266344,
1266353,
1266388,
1266584,
1266586,
1266587,
1271586,
1271777,
1271789,
1271790,
1271794,
1271795,
1276040,
1276041,
1289691,
1289692,
1289693,
1289694,
1289697,
1289698,
1289699,
},
["Derrame arcano"] = {
1262630,
1264042,
},
["Embate aplacador"] = {
1262661,
},
["Vapuleo espiritual"] = {
1269144,
},
["Abrasión astral"] = {
1263250,
},
["Fuegos ascendientes"] = {
1263363,
},
["L'ura"] = {
1263421,
1263426,
1263428,
1263431,
1263433,
1263434,
1275540,
},
["Carrera fásica"] = {
1284778,
1284792,
},
["Descarga reveladora"] = {
1264182,
},
["Barrera de energía"] = {
1291278,
},
["Chakram de luz lunar"] = {
1264949,
},
["Réquiem crepuscular"] = {
1266096,
},
["Crescendo cósmico"] = {
1264948,
},
["Pantano profanado"] = {
1265329,
},
["Pantano consagrado"] = {
1265370,
},
["Ingreso de energía"] = {
1265380,
1265404,
1265408,
1279965,
},
["Despellejamiento de espíritu"] = {
1265495,
1265496,
},
["Estrellas destrozadoras"] = {
1265802,
},
["Andanada estelar"] = {
1265826,
},
["Barrido azur"] = {
1265867,
1265871,
1265872,
1279796,
},
["Horizontal Beam Cosmetic [DNT]"] = {
1265879,
},
["Entropía abisal"] = {
1265941,
},
["Guja del cielo"] = {
1266592,
},
["Descarga de Vacío resonante"] = {
1266333,
1266341,
},
["Conectar energía"] = {
1266614,
},
["Succionar luz"] = {
1266808,
1266809,
1266810,
1266897,
},
["Implosión estelar"] = {
1266898,
1266903,
},
["Repulsión del escudo del Vacío"] = {
1268837,
},
["Desafiar al hado mejorado"] = {
1268881,
},
["Chirrido cósmico"] = {
1268948,
},
["Cosmos destructor"] = {
1269397,
1269398,
1269399,
1269405,
},
["Pulso de línea ley"] = {
1269768,
},
["Interconnect Complete Beam [DNT]"] = {
1269863,
1269896,
1269925,
},
["Mirada diabólica"] = {
1269885,
1269886,
1269892,
},
["Yugo del cosmos"] = {
1270011,
},
["Invocar chispa arcana"] = {
1270247,
1285716,
},
["Marca mística"] = {
1270294,
},
["Corrupción arterial"] = {
1270430,
},
["Consumo controlado"] = {
1270580,
1270582,
},
["[DNT]Cynosure Teleport"] = {
1270606,
},
["Barrera deforme"] = {
1270697,
},
["Convergencia en colapso"] = {
1270887,
1270888,
},
["Impacto arrasaestrellas"] = {
1270921,
1283590,
},
["[DNT] Player Immune"] = {
1271018,
},
["Cielo unido al Vacío"] = {
1271041,
1271042,
1271043,
1271046,
1271052,
},
["Colisión explosiva"] = {
1271079,
1271080,
},
["Atiborramiento de Vacío"] = {
1271193,
1271197,
},
["Chirrido aislante"] = {
1271209,
1271210,
},
["Marca del Vacío"] = {
1271355,
},
["Sombra del Vacío"] = {
1271653,
},
["Furia de la estrella"] = {
1271663,
},
["Hambre atroz"] = {
1271681,
},
["Lluvia entrópica"] = {
1281957,
},
["Contemplar el abismo"] = {
1272416,
},
["Ráfaga del Vacío"] = {
1272422,
1272778,
},
["Hojas almaforjadas"] = {
1272432,
},
["Campana cósmica"] = {
1272479,
},
["Golpes singulares"] = {
1272770,
},
["Consumir mejorado"] = {
1272817,
},
["Espíritu chamuscado"] = {
1272832,
},
["Hoja umbría"] = {
1272842,
},
["Enlace dimensional"] = {
1276062,
},
["Reintegración"] = {
1276276,
1276278,
1276369,
1276435,
1276440,
},
["Chispa abrasadora"] = {
1276485,
},
["Cielo e infierno"] = {
1276524,
1276525,
1276526,
1276527,
1287445,
},
["Fisura dimensional"] = {
1276529,
1276531,
},
["Boss Beam Cosmetic [DNT]"] = {
1277688,
1277689,
},
["[DNT] Toss Battery - Impact Damage"] = {
1277803,
},
["Agotar energía"] = {
1277875,
},
["Invocar chispa de las sombras"] = {
1277954,
},
["Guía de Lindormi"] = {
1278156,
},
["Tuberías de energía: explosión"] = {
1278890,
},
["Clarividencia de línea ley"] = {
1279026,
},
["Canaliza el cosmos"] = {
1279247,
},
["Iris del olvido"] = {
1279463,
1280914,
1282016,
1282017,
1286407,
},
["Astroastilla"] = {
1279512,
1279581,
1281466,
1281473,
1282441,
1285510,
},
["Runa de orbes tocados por el Vacío"] = {
1279596,
1286716,
1286721,
},
["Runa de autoalivio"] = {
1287908,
},
["Runa de coraza corrompida por el Vacío"] = {
1287955,
},
["Runa de ecos"] = {
1303048,
1303071,
},
["Misiles divinos"] = {
1280062,
},
["¡Inmovilizado!"] = {
1280668,
},
["[DNT] One Health"] = {
1280900,
},
["[DNT] Kill Self"] = {
1280959,
},
["Estado crítico"] = {
1281178,
1281184,
1284702,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - Interact"] = {
1282002,
},
["Charco abisal"] = {
1282004,
1282006,
1282008,
},
["La Fuente Oscura"] = {
1282027,
1282028,
},
["Camino a la Fuente Oscura"] = {
1282034,
1282035,
1282036,
1282037,
1282039,
1282040,
1282043,
1282047,
1282048,
1282049,
1282052,
1284589,
1286406,
1292420,
},
["Mirada de Ula'tek"] = {
1282080,
},
["Núcleos del Vacío"] = {
1282246,
},
["Núcleo del Vacío"] = {
1282247,
1282248,
1282250,
},
["Fisión cósmica"] = {
1282249,
1282372,
1282390,
},
["Núcleo cargado"] = {
1282269,
1282373,
1282375,
},
["Cosecha de núcleos"] = {
1282412,
1282423,
1282425,
1282428,
1284580,
},
["Maná interrumpido"] = {
1282605,
1282610,
},
["Cuervos de luz de luna"] = {
1282647,
1282762,
1282764,
1283965,
1284448,
},
["Comunión felina"] = {
1282885,
},
["Erupción de maná"] = {
1283392,
1283398,
},
["Rayo desplazador"] = {
1283394,
},
["Camino serpenteante"] = {
1283435,
},
["Descarga del nexo"] = {
1283538,
},
["Ráfaga de reubicación"] = {
1284552,
1284554,
1284592,
},
["Nado veloz"] = {
1284614,
},
["Bloodsoaked FX"] = {
1284653,
},
["Bomba de maná saltarina"] = {
1284713,
1284717,
},
["Charco de maná"] = {
1284716,
},
["Conducto inestable"] = {
1284738,
1285414,
1285417,
},
["Orden: Carrera fásica"] = {
1284791,
},
["Prisma de ejecución"] = {
1284931,
},
["Matriz de ejecución"] = {
1284933,
},
["Sinfonía lúgubre"] = {
1284980,
1284984,
1284994,
1284995,
1284996,
1285707,
1285708,
1286294,
1294752,
},
["Sudario negro"] = {
1285685,
},
["Medianoche perpetua"] = {
1285722,
1285723,
1287447,
},
["[DNT] Arcane Spark Periodic"] = {
1285793,
},
["Corriente aniquiladora"] = {
1285827,
},
["Teleport to Dalaran [DNT]"] = {
1285931,
},
["Misiles venenosos"] = {
1285981,
1291588,
1291668,
},
["Erupción de pilar"] = {
1286009,
},
["Teletransporte: Arena Rajavacío"] = {
1286119,
1289777,
},
["Recuerdos de Alleria"] = {
1286142,
1286143,
},
["Chispa del Vacío"] = {
1286408,
},
["[DNT] March of Time"] = {
1286615,
1286616,
},
["[DNT] Void Torch"] = {
1286633,
},
["Camino del Verdor floreciente"] = {
1286801,
},
["Camino del Combatiente brutal"] = {
1286804,
},
["Camino del Aspirante digno"] = {
1286807,
},
["Camino del Contrabandista astuto"] = {
1286809,
},
["Camino de la Evolución venenosa"] = {
1286812,
},
["Camino del Templo sagrado"] = {
1286828,
},
["Camino del Conquistador durmiente"] = {
1286831,
},
["Retiro hal'hadar"] = {
1286938,
},
["Explosión de máquina de ira"] = {
1287422,
},
["Explosión principal de máquina de ira"] = {
1287431,
},
["Retiro de mente de colmena"] = {
1287531,
},
["Runa persistente"] = {
1287663,
1287665,
},
["Oleada aislada"] = {
1287702,
},
["[DNT] Outside"] = {
1287739,
1287740,
1291509,
},
["[DNT] Memories of Alleria"] = {
1287778,
1287779,
},
["Forma familiar de Philippa"] = {
1288207,
},
["Teletransporte de ánima"] = {
1289568,
},
["Teletransporte: Ventormenta"] = {
1289676,
},
["Teletransporte: Altar de Colmillos"] = {
1289772,
},
["Teletransporte: Guarida de Nalorakk"] = {
1289773,
},
["Teletransporte: El Valle Enceguecedor"] = {
1289776,
},
["Teletransporte: Estanques de Vida Rubí"] = {
1289780,
},
["Nova de traslación"] = {
1294334,
},
["Núcleo de poder volátil"] = {
1290715,
1290718,
},
["Explosión de megatones"] = {
1290751,
1290777,
},
["Desvío arcano"] = {
1290802,
1290806,
},
["Onda sifoide"] = {
1290935,
1290949,
},
["Barrera temporal"] = {
1291636,
},
["Escudo de radiación"] = {
1294857,
},
["Escudos del Vacío"] = {
1293851,
},
["Grilletes de gravedad"] = {
1293567,
},
["Ataduras cósmicas"] = {
1294041,
},
["Cuásar giratorio"] = {
1294750,
1294751,
},
["Equilibrio de esencia"] = {
1297831,
},
["Lluvia de seda"] = {
1292480,
1292481,
1292484,
1292485,
},
["Propulsión arcana"] = {
1292703,
},
["Bomba de aceleración"] = {
1293094,
1293099,
},
["Vórtice de abducción"] = {
1293219,
1293220,
},
["Tromba devoradora"] = {
1293243,
},
["Efluvio regenerativo"] = {
1293274,
1293280,
},
["Ventaja arcana"] = {
1293508,
},
["Fractura mística"] = {
1293511,
},
["Ola de choque galáctica"] = {
1294951,
},
["Grito reverberante"] = {
1294861,
},
["Angustia arcana"] = {
1294902,
},
["Explosión de batería arcana visual"] = {
1295018,
},
["Restauración de esencia"] = {
1295134,
1295164,
},
["Escudo de masa"] = {
1295136,
},
["Vapor rompeataduras"] = {
1295552,
},
["Levantamiento galáctico"] = {
1295460,
},
["Residuo galáctico"] = {
1295465,
},
["Acelerante del Vacío"] = {
1295475,
1295477,
},
["Golpe obstaculizador"] = {
1295601,
},
["Bombardeo nebuloso"] = {
1295645,
},
["Descarga prismática"] = {
1295923,
1295924,
1295939,
},
["¡Descarga prismática!"] = {
1295942,
},
["Protocolo de salva"] = {
1296088,
},
["Invocar protocolo antifiltraciones hal'hadar"] = {
1296292,
},
["Protocolo antifiltraciones hal'hadar"] = {
1296750,
1296755,
},
["Pilar de sanación"] = {
1296319,
1297058,
},
["Alma desenredada"] = {
1296420,
},
["Angustia de Astalor"] = {
1296470,
},
["Rayo reparador"] = {
1296543,
},
["Desligar alma"] = {
1296563,
},
["Invocar succionador arcano"] = {
1296679,
},
["Vapor sanador"] = {
1297050,
},
["Rito de Jan'alai"] = {
1297655,
},
["Rito de Halazzi"] = {
1297663,
},
["Rito de Akil'zon"] = {
1297664,
},
["Rito de Nalorakk"] = {
1297665,
},
["Incrustajoyas miasmático"] = {
1297709,
},
["Imágenes arcanas"] = {
1297741,
},
["Chorro arqueado"] = {
1299073,
1299074,
},
["Colisión caótica"] = {
1299079,
},
["Puño arcano"] = {
1299087,
},
["Balacera arcana"] = {
1299307,
1299308,
1299309,
1299310,
},
["Oleada astral"] = {
1299406,
},
["Dominación de materia oscura"] = {
1299498,
},
["Escupitajo energizado"] = {
1300408,
1300411,
1300420,
},
["Espíritus arremolinados"] = {
1301485,
},
["Hash'ey o no hash'ey"] = {
1305610,
},
["Invis de hash'ey"] = {
1304904,
},
["Angustia errática"] = {
1305727,
},
["Zancada del Vacío"] = {
1307163,
1307217,
},
["Velo del Vacío aniquilador"] = {
1307283,
1307323,
},
["Rayo láser de línea ley"] = {
1307304,
1307434,
},
["Eliminar Agotamiento"] = {
1308938,
},
["Reflejos refractivos"] = {
1309497,
},
["Refracción"] = {
1309786,
1309787,
},
["Refracción amplificada"] = {
1309793,
},
["Drenar barrera"] = {
1313803,
},
["Runa de masa crítica"] = {
1325335,
1325357,
1325402,
1325427,
1325431,
1325432,
},
["[DNT] Ice Fishing Ride Vehicle"] = {
1294465,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
