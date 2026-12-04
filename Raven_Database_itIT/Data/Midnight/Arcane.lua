local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Tocco della Morte"] = {
460365,
},
["Risucchio di Mana"] = {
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
182837,
227545,
},
["Celerità"] = {
35776,
57060,
63150,
63152,
66045,
165822,
221519,
},
["Invisibilità"] = {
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
["Carica"] = {
148294,
287293,
290338,
},
["Blocco"] = {
356942,
356943,
},
["Metamorfosi"] = {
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
240134,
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
["Caduta Lenta"] = {
130,
141452,
170838,
219572,
329936,
1292651,
},
["Scudo di Fuoco"] = {
424319,
},
["Rallentamento"] = {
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
["Provocazione"] = {
263739,
},
["Rimozione Maledizione"] = {
475,
15729,
30281,
340364,
},
["Dissoluzione Magica"] = {
21076,
},
["Charm (Possess)"] = {
530,
},
["Scarica Arcana"] = {
568,
31472,
36970,
38539,
64663,
74888,
79868,
139331,
166466,
180817,
186026,
186027,
186192,
186194,
211501,
221577,
222212,
234254,
250171,
252138,
252608,
303657,
303672,
384271,
384272,
401092,
412488,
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
["Punizione"] = {
277208,
},
["Trasparenza"] = {
44036,
},
["Tranquillità"] = {
50753,
},
["Evocazione Gemma di Mana"] = {
759,
},
["Rinvigorimento"] = {
28722,
28723,
28724,
357284,
},
[""] = {
242365,
247248,
258385,
259563,
267021,
283971,
283972,
283973,
283974,
285930,
285931,
286043,
286044,
286045,
286048,
286052,
286053,
286635,
286637,
286914,
298575,
},
["Resistenza all'Arcano"] = {
17175,
27540,
},
["Fendente"] = {
148321,
277471,
},
["Metamorfosi: Pecora"] = {
61816,
61839,
},
["Sacrificio"] = {
355944,
},
["Marchio del Cacciatore"] = {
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
["Indice di Critico"] = {
165830,
165832,
},
["Esplosione Arcana"] = {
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
35261,
36607,
38150,
38197,
38725,
38809,
38936,
39348,
40425,
41524,
44538,
44644,
46036,
46457,
46553,
46608,
47696,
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
57046,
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
172071,
180407,
183411,
191746,
202220,
209093,
210479,
217092,
220387,
221405,
223919,
225221,
225960,
229510,
232161,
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
471136,
473251,
1261262,
1270012,
1278269,
1285445,
1285450,
1293828,
},
["Intelletto Arcano"] = {
1459,
36880,
266499,
432778,
},
["Flusso dell'Incantatore"] = {
1463,
116267,
},
["Marchio del Caos"] = {
1490,
158605,
158609,
},
["Addomesticamento"] = {
43361,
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
["Sparizione"] = {
24699,
39667,
},
["Fuoco Infernale"] = {
134224,
134225,
},
["Traslazione"] = {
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
240081,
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
["Eliminazione"] = {
229886,
229887,
229889,
365298,
},
["Colonna di Fuoco"] = {
284500,
},
["Controincantesimo"] = {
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
240029,
429812,
1249046,
},
["Velocità"] = {
23451,
23978,
107982,
109709,
109711,
109787,
109789,
109802,
109804,
225643,
240465,
296577,
1269662,
},
["Folgore"] = {
277199,
362317,
},
["Tiro Multiplo"] = {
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
["Combustione del Mana"] = {
37176,
38883,
38884,
},
["Lancio"] = {
1264215,
},
["Rimozione Corruzione"] = {
2782,
440015,
},
["Pacificazione"] = {
10730,
},
["Bruciatura"] = {
29864,
367571,
},
["Scatto"] = {
362318,
},
["Tiro"] = {
38094,
72392,
72403,
72404,
72651,
282674,
283260,
307744,
366406,
},
["Frenesia"] = {
3019,
72737,
74853,
96800,
197550,
1217650,
1217656,
},
["Rivelazione"] = {
333677,
},
["Esplosione del Geniere"] = {
64875,
},
["Vincolo"] = {
37480,
38900,
1226697,
1231156,
},
["Apertura"] = {
1231763,
},
["Teletrasporto: Roccavento"] = {
3561,
258310,
453340,
1289676,
},
["Teletrasporto: Forgiardente"] = {
3562,
},
["Teletrasporto: Sepulcra"] = {
3563,
},
["Teletrasporto: Darnassus"] = {
3565,
},
["Teletrasporto: Picco del Tuono"] = {
3566,
},
["Teletrasporto: Orgrimmar"] = {
3567,
259106,
293017,
453339,
1242025,
1289678,
},
["Teletrasporto: Dalaran"] = {
53360,
205936,
210818,
210819,
212022,
212023,
221725,
251162,
},
["Autostordimento"] = {
48342,
},
["Sguardo di Cristallo"] = {
3635,
},
["Sopore Cristallino"] = {
3636,
},
["Evocazione: Vecchio Spirito"] = {
3652,
},
["Raggio Ricombinante"] = {
84767,
},
["Detonazione"] = {
29870,
29876,
177070,
200201,
219690,
326397,
331418,
360176,
360177,
360528,
363723,
364330,
366014,
366267,
},
["Ricombinazione"] = {
287167,
},
["Teletrasporto"] = {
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
["Disfacimento"] = {
414303,
414304,
414305,
},
["Lampo di Cristallo"] = {
5106,
268788,
},
["Ombra del Vuoto"] = {
1271653,
},
["Tiro Stordente"] = {
17174,
22914,
27634,
97154,
125909,
193822,
195521,
203105,
},
["Missili Arcani"] = {
5143,
7268,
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
["Ira Silvana"] = {
146202,
},
["Furia"] = {
67671,
139552,
},
["Esplosione"] = {
36719,
36722,
38830,
38831,
128848,
133017,
233015,
254242,
},
["Ferocia"] = {
167432,
},
["Scomparsa"] = {
209026,
},
["Affondo"] = {
219345,
226761,
},
["Calpestamento"] = {
289212,
},
["Occhio d'Aquila"] = {
6197,
},
["Cannonata"] = {
1247230,
},
["Scarica delle Fiamme"] = {
1223718,
},
["Schianto del Tuono"] = {
316490,
},
["Lancio dell'Ascia"] = {
1214647,
1214663,
},
["Teletrasporto: Theramore"] = {
49359,
},
["Luce di Elune"] = {
428655,
},
["Raggio Metamorfico"] = {
6965,
},
["Urto Vile"] = {
417640,
},
["Debolezza Esposta"] = {
23577,
23578,
106600,
106624,
},
["Riduzione"] = {
143666,
215891,
225047,
},
["Aspirazione dell'Anima"] = {
1236354,
1269143,
},
["Tecno-Ricostituzione"] = {
27677,
44274,
},
["Fuoco"] = {
268332,
271926,
},
["Dardo del Vuoto"] = {
277576,
1228330,
1251883,
1253748,
1260196,
1307151,
},
["Dominio Mentale"] = {
242812,
242813,
},
["Trasformazione"] = {
29001,
29002,
29003,
},
["Velocità di Nuoto"] = {
40571,
},
["Pausa"] = {
215005,
},
["Versatilità"] = {
165833,
},
["Colpo di Scudo"] = {
1283901,
1283905,
},
["Tormenta"] = {
263871,
263881,
},
["Espansione"] = {
24109,
},
["Frantumazione Arcuata"] = {
224205,
},
["Detonazione Fulminante"] = {
62053,
},
["Cambio Fase"] = {
236688,
236689,
241067,
241068,
1256245,
1270677,
},
["Evocazione: Cibo"] = {
173109,
},
["Alito di Fuoco"] = {
431856,
},
["Fuoco Lunare"] = {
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
["Creazione Fenditura"] = {
47743,
},
["Scudo"] = {
217727,
},
["Energizzazione"] = {
394082,
},
["Bolla Arcana"] = {
9438,
79234,
397039,
},
["Lettura Pergamena"] = {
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
["Isolamento"] = {
1259438,
1259440,
},
["Tempesta di Lame"] = {
236480,
342817,
342857,
},
["Radiazione"] = {
195032,
},
["Libertà"] = {
393884,
},
["Autodistruzione"] = {
186195,
367201,
},
["Riflesso"] = {
243835,
243843,
389713,
389714,
},
["Rifletti Incantesimo"] = {
36096,
224740,
},
["Portale: Roccavento"] = {
10059,
121857,
123071,
245992,
412891,
467278,
1282339,
},
["Implosione"] = {
1242044,
},
["Draghetto Bronzeo"] = {
145319,
},
["Folgore Spirituale"] = {
41426,
},
["Detonazione Arcana"] = {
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
231845,
236652,
236657,
241122,
242957,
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
["Fiamme del Caos"] = {
39055,
240213,
},
["Montante"] = {
277574,
},
["Difesa Superiore"] = {
32279,
32280,
},
["Rigenerazione"] = {
245420,
},
["Resistenza"] = {
1249542,
},
["Portale: Forgiardente"] = {
11416,
121851,
},
["Portale: Orgrimmar"] = {
11417,
121852,
123073,
247057,
259512,
},
["Portale: Sepulcra"] = {
11418,
121862,
},
["Portale: Darnassus"] = {
11419,
121849,
135109,
282530,
305090,
},
["Portale: Picco del Tuono"] = {
11420,
121859,
},
["Maleficio"] = {
192111,
},
["Debilitazione"] = {
139966,
140046,
},
["Potere Arcano"] = {
12042,
88009,
233924,
452548,
},
["Evocazione"] = {
12051,
22995,
30254,
30935,
30972,
51602,
52869,
134634,
135449,
183483,
201692,
221219,
221220,
227254,
243070,
275006,
320218,
424354,
},
["Fragilità"] = {
386746,
1241946,
1254762,
},
["Armatura Gelida"] = {
183111,
},
["Soppressione"] = {
35892,
140179,
209413,
225038,
225040,
225045,
353835,
360332,
1214092,
1284932,
1284934,
1286276,
},
["Illuminazione"] = {
35095,
182756,
},
["Risucchio di Vita"] = {
1214949,
},
["Frantumazione"] = {
179359,
223076,
341165,
362056,
},
["Crescita"] = {
16711,
24244,
54244,
225043,
},
["Riflesso Arcano e di Fuoco"] = {
13022,
},
["Protezione Inferiore"] = {
29674,
},
["Scarica d'Adrenalina"] = {
28753,
},
["Dardo Arcano"] = {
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
231438,
231545,
231990,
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
["Evocazione: Portale della Principessa"] = {
13912,
},
["Disgiunzione"] = {
207833,
},
["Empatia"] = {
225678,
370840,
},
["Luce Rovente"] = {
63018,
63023,
65120,
65121,
},
["Carica del Cristallo"] = {
36179,
},
["Flagello Mentale"] = {
277521,
},
["Rogo Rovente"] = {
1225155,
},
["Carica di Scudo"] = {
177608,
},
["Razzo Lunare"] = {
15788,
},
["Evocazione: Veterano Ferronero"] = {
15792,
169151,
},
["Evocazione: Mistico del Terrore Ferronero"] = {
15794,
169088,
169089,
},
["Raffica di Dardi Arcani"] = {
15979,
1258543,
},
["Attacco di Nefarius 000"] = {
16070,
},
["Cristallizzazione"] = {
16104,
162992,
396361,
402798,
402819,
433549,
439045,
450041,
450043,
},
["Sfasamento"] = {
1285379,
},
["Caos Cromatico"] = {
16337,
},
["Invisibilità Superiore"] = {
16380,
32811,
34426,
41253,
69876,
69918,
110959,
110960,
},
["Dardo Arcano Caricato"] = {
16570,
},
["Maledizione di Shahram"] = {
16597,
},
["Volontà di Shahram"] = {
16598,
},
["Benedizione di Shahram"] = {
16599,
},
["Vigore di Shahram"] = {
16600,
},
["Pugno di Shahram"] = {
16601,
},
["Shahram"] = {
16602,
16604,
16606,
179172,
},
["Birra Speciale"] = {
16712,
},
["Spettrale"] = {
16713,
272716,
1238099,
},
["Teletrasporto di Massa"] = {
1217119,
},
["Divora Magie"] = {
17012,
83006,
204885,
205124,
},
["Vigore Arcano"] = {
31037,
36749,
},
["Evocazione: Presenza Illusoria"] = {
17231,
},
["Evocazione: Fuciliere Risorto"] = {
17279,
},
["Dominio"] = {
17405,
37122,
38626,
},
["Difesa dall'Arcano"] = {
21892,
234287,
},
["Concentrazione Arcana"] = {
17633,
51777,
},
["Scudo di Mana"] = {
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
["Decrease Mana Cost - Arcane"] = {
17915,
},
["Illusione Scarlatta"] = {
17961,
},
["Tutte le Resistenze"] = {
18114,
},
["Campo Statico"] = {
40307,
40835,
40951,
57429,
57430,
224487,
241678,
241679,
241683,
},
["Maledizione del Magram Caduto"] = {
18159,
},
["Forza di Arko'narin"] = {
18163,
},
["Adrenalina Ardente"] = {
262690,
304007,
},
["Rigenerazione del Mana"] = {
68254,
},
["Detonazione Disarcionante"] = {
18396,
},
["Ruggito Roboante"] = {
404713,
409367,
},
["Battito d'Ali"] = {
410909,
},
["Maledizione di Hakkar"] = {
18502,
},
["Forgia"] = {
138869,
},
["Concentrazione"] = {
106644,
110072,
},
["Energia Oscura"] = {
1231002,
},
["Teletrasporto: Radaluna"] = {
18960,
199287,
200082,
293840,
},
["Mantello di Scaglie di Onyxia"] = {
22684,
},
["Impeto Improvviso"] = {
363743,
364058,
388862,
1221515,
},
["Combustione dell'Anima"] = {
1286467,
},
["Riflessione Ombra e Gelo"] = {
19595,
},
["Blocca Incantesimo"] = {
30849,
204884,
205109,
},
["Rovina Imminente"] = {
364348,
387158,
},
["Maledizione di Shazzrah"] = {
19713,
},
["Ispirazione"] = {
313388,
343591,
358837,
361950,
},
["Respinta"] = {
324518,
324706,
435265,
435291,
435294,
435297,
1256558,
1257615,
1287986,
1319824,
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
296735,
296737,
296746,
304025,
304026,
304027,
304936,
366617,
},
["Riflesso Magico"] = {
20223,
20619,
60158,
},
["Sfondamento"] = {
225052,
},
["Armageddon"] = {
213568,
360851,
},
["Pioggia di Stelle"] = {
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
207804,
208634,
208635,
208637,
208942,
221490,
221491,
227332,
274858,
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
1301742,
1301747,
},
["Scudo di Potenza 500"] = {
20705,
},
["Soffio di Sabbia"] = {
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
["Tiro Distraente"] = {
20736,
},
["Thorns Dmg +3"] = {
20886,
},
["Thorns Dmg +2"] = {
20887,
},
["Thorns Dmg +4"] = {
20889,
},
["Scintilla"] = {
47751,
48009,
57062,
},
["Riflesso Distorto"] = {
21063,
234676,
},
["Scudo Dannoso"] = {
21075,
},
["Intelletto Arcano Migliorato"] = {
21088,
},
["Punizione Conveniente"] = {
21091,
},
["Fermezza Migliorata"] = {
21093,
},
["Tempesta di Mana"] = {
225843,
},
["Portale di Maraudon"] = {
21127,
},
["Volontà di Ragnaros"] = {
21134,
},
["Vuoto Arcano"] = {
21147,
58694,
243784,
243788,
},
["Fuoco Stellare"] = {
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
["Meditazione"] = {
130084,
130088,
131604,
131612,
131769,
},
["Dummy Nuke"] = {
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
251336,
263527,
300669,
},
["Marchio del Prescelto"] = {
21970,
},
["Concentrazione di Ariafatua"] = {
22008,
},
["Metamorfosi Superiore"] = {
22274,
33173,
},
["Scudo Elementale"] = {
22277,
22278,
22279,
22280,
22281,
177063,
},
["Potere della Stirpe: Bronzo"] = {
22642,
39036,
},
["Concentrazione Caotica"] = {
22418,
},
["Marchio di Detonazione"] = {
50506,
50507,
},
["Luce (Rosso)"] = {
22518,
},
["Richiamo"] = {
299094,
302141,
303797,
303799,
342187,
343423,
371806,
371807,
371838,
387642,
403760,
455962,
471078,
1232309,
1261697,
1261702,
},
["Luce (Blu)"] = {
22576,
},
["Luce (Verde)"] = {
22577,
},
["Luce (Nero)"] = {
39085,
39102,
},
["Luce (Arancione)"] = {
22579,
},
["Luce (Giallo)"] = {
22580,
},
["Luce (Viola)"] = {
22581,
161641,
},
["Chiamata di Eskhandar"] = {
22648,
},
["Evocazione: Eskhandar"] = {
22649,
},
["Indebolimento"] = {
415437,
415438,
415439,
415771,
},
["Super Raggio Riduttore"] = {
1253183,
},
["Potenza Magica"] = {
32925,
},
["Schegge Stellari"] = {
22822,
22823,
27636,
241193,
},
["Santuario"] = {
209872,
},
["Raffica"] = {
22908,
30933,
34100,
35950,
56843,
364375,
448891,
},
["Evocazione: Getti di Mana"] = {
22939,
},
["Forza Arcana"] = {
22940,
166289,
175848,
227045,
227046,
388340,
395010,
},
["Portale di Immol'thar"] = {
22950,
451123,
},
["Acume Arcano"] = {
130958,
133533,
162106,
},
["Allargamondo"] = {
286693,
288026,
288041,
288049,
289537,
},
["Portale della Morte"] = {
175528,
175530,
175531,
175532,
175533,
203489,
225224,
},
["Porta di Shazzrah"] = {
23138,
23139,
},
["Afflizione della Stirpe: Bronzo"] = {
23170,
},
["Tempo Fermo"] = {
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
206228,
206310,
208944,
209136,
211647,
211832,
244959,
246073,
279062,
378441,
383332,
383340,
415087,
},
["Rabbia Demoniaca"] = {
474197,
},
["Anomalia Temporale"] = {
23310,
23312,
31467,
80329,
80330,
177095,
198156,
210805,
210808,
371736,
373861,
373862,
383243,
395555,
407617,
410608,
},
["Magia Selvaggia"] = {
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
["Paralisi"] = {
92426,
92427,
92428,
94661,
95341,
95343,
95344,
},
["Trasportatore Malfunzionante"] = {
36893,
36897,
36899,
36940,
},
["Gemello Malvagio"] = {
287175,
},
["Metamorfosi Selvaggia"] = {
23603,
180815,
},
["Infusione Arcana"] = {
30403,
51732,
76378,
211093,
233925,
1226950,
1226951,
1245430,
},
["Deflagrazione Arcana"] = {
23722,
68602,
159345,
181506,
232026,
232028,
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
["Rapidità Mentale"] = {
183495,
},
["Luce Accecante"] = {
33009,
},
["Rivitalizzazione"] = {
37243,
45027,
358954,
368910,
397363,
},
["Volontà di Hakkar"] = {
24178,
},
["Servitore di Hakkar"] = {
24184,
},
["Decapitazione"] = {
1224840,
},
["Maestro Pescatore"] = {
96091,
},
["Scarica di Energia"] = {
195516,
195523,
365835,
},
["Potenza Instabile"] = {
214045,
214046,
214047,
214051,
374868,
374874,
374885,
387779,
387784,
1270343,
},
["Costume da Pirata"] = {
24708,
24709,
173958,
173959,
191682,
191683,
},
["Costume da Ninja"] = {
24710,
24711,
191686,
191688,
},
["Costume da Gnomo Contaminato"] = {
24712,
24713,
191701,
},
["Scherzetto"] = {
24753,
},
["Costume da Scheletro"] = {
24723,
191702,
},
["Costume da Pipistrello"] = {
24732,
191703,
},
["Costume da Fantasma"] = {
24735,
24736,
191698,
191700,
},
["Costume da Fuoco Fatuo"] = {
24740,
},
["Dolcetto o Scherzettato!"] = {
24755,
},
["Flusso di Mana"] = {
134212,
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
296935,
},
["Traslocazione"] = {
214036,
214129,
343289,
438203,
438204,
},
["Consumo"] = {
473662,
1222244,
1222307,
1235158,
1261710,
},
["Eruzione Arcana"] = {
25672,
45430,
61272,
136476,
136482,
168636,
179157,
180816,
216946,
216948,
216960,
232080,
238605,
238606,
365265,
365350,
365362,
385037,
385075,
385078,
398978,
398980,
453326,
474338,
474414,
1227550,
1246208,
},
["Evocazione: Demonio di Mana"] = {
25681,
25682,
25683,
},
["Disgiunzione Mistica"] = {
25768,
},
["Dissoluzione"] = {
359608,
359686,
366365,
368741,
},
["Detonazione Magica"] = {
25907,
},
["Disertore"] = {
26013,
405692,
},
["Detonazione di Sabbia"] = {
414525,
},
["Spazzata"] = {
1239087,
1239088,
},
["Raggio Oculare"] = {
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
["Sussurri di C'thun"] = {
26195,
26197,
26198,
26258,
26259,
},
["Rintanamento"] = {
26381,
1304972,
},
["Luce (Nessun Colore)"] = {
26388,
26390,
},
["Benedizione di Elune"] = {
202737,
},
["Festività - Punto Teletrasporto della Celebrazione della Luna: Roccavento"] = {
26406,
},
["Festività - Punto Teletrasporto della Celebrazione della Luna: Forgiardente"] = {
26408,
},
["Festività - Punto Teletrasporto della Celebrazione della Luna: Darnassus"] = {
26409,
},
["Festività - Punto Teletrasporto della Celebrazione della Luna: Sepulcra"] = {
26410,
},
["Festività - Punto Teletrasporto della Celebrazione della Luna: Picco del Tuono"] = {
26412,
},
["Festività - Punto Teletrasporto della Celebrazione della Luna: Orgrimmar"] = {
26414,
},
["Festività - Teletrasporto: Radaluna"] = {
26448,
},
["Festività - Teletrasporto della Celebrazione della Luna: Darnassus"] = {
26450,
},
["Festività - Teletrasporto: Radaluna (auto)"] = {
26451,
},
["Festività - Teletrasporto della Celebrazione della Luna: Forgiardente"] = {
26452,
},
["Festività - Teletrasporto della Celebrazione della Luna: Orgrimmar"] = {
26453,
},
["Festività - Teletrasporto della Celebrazione della Luna: Roccavento"] = {
26454,
},
["Festività - Teletrasporto della Celebrazione della Luna: Picco del Tuono"] = {
26455,
},
["Festività - Teletrasporto della Celebrazione della Luna: Sepulcra"] = {
26456,
},
["Assorbimento d'Energia"] = {
356093,
},
["Ritorno di Mana"] = {
27777,
},
["Generosità della Natura"] = {
27782,
27783,
27784,
27798,
},
["Detonazione del Vuoto"] = {
1269613,
},
["Detonazione del Mana"] = {
37158,
60182,
60205,
182838,
404757,
404759,
404760,
},
["Runa Oscura"] = {
1249550,
1249558,
1249562,
1249565,
1249566,
1249594,
1249609,
1273133,
},
["Vampamagica"] = {
27996,
},
["Maestro di Guerra"] = {
28005,
},
["Cosmetic Portal State"] = {
28146,
},
["Guardia della Pietra Runica"] = {
28269,
},
["Ritorno di Metamorfosi"] = {
28406,
},
["Distruzione"] = {
183752,
216891,
218903,
253286,
366199,
1283029,
},
["Potenziamento"] = {
38549,
67590,
137969,
152188,
152194,
152198,
152201,
152202,
152203,
},
["Mietianima"] = {
28679,
},
["Abbraccio della Vedova"] = {
28732,
54097,
},
["Rapidità di Tiro"] = {
36828,
69277,
192572,
},
["Infusione di Mana"] = {
134217,
},
["Non Esisto"] = {
28762,
},
["Glowy (iCoke Promotion)"] = {
29042,
},
["Divora Mana"] = {
29054,
32952,
},
["Recupero Amaro"] = {
29098,
},
["Residuo Arcano"] = {
29109,
175047,
175056,
1214089,
1282053,
},
["Disfacimento Magico"] = {
36478,
308955,
},
["Scudo della Difesa Inferiore"] = {
29503,
},
["Difesa Inferiore"] = {
29504,
32219,
},
["Passo Fatuo"] = {
29525,
},
["Protezione Superiore"] = {
29719,
},
["Assalto di Cristallo"] = {
29765,
33688,
57052,
},
["Sovraccarico"] = {
29766,
29768,
37104,
44352,
44353,
51731,
51743,
63618,
162726,
177331,
177332,
177334,
196396,
217471,
219087,
219827,
221681,
227256,
227257,
290025,
365596,
365600,
367316,
400747,
1217567,
1296004,
},
["Fuoco di Risposta"] = {
29788,
29793,
29794,
29815,
99813,
99814,
},
["Mana Libero"] = {
29882,
230144,
357749,
357750,
357751,
},
["Raffica Arcana"] = {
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
252314,
392082,
392083,
392085,
404220,
1241107,
1244985,
1258452,
1258453,
},
["Magia Instabile"] = {
29900,
50272,
157976,
157979,
196562,
196570,
196764,
215859,
216993,
216996,
216997,
216999,
217001,
389792,
389797,
389855,
396239,
444966,
},
["Morso Astrale"] = {
29907,
29908,
},
["Distorsione di Potere"] = {
29911,
},
["Breccia Distorcente"] = {
29919,
37079,
},
["Raffica di Missili Arcani"] = {
29959,
29960,
},
["Metamorfosi di Massa"] = {
383121,
413094,
},
["Soffio del Drago"] = {
404365,
},
["Evocazione: Acqua"] = {
29975,
36879,
424318,
},
["Prontezza di Spirito"] = {
205025,
},
["Combustione"] = {
221864,
},
["Distorsione Spaziale"] = {
29982,
29983,
30007,
30008,
},
["Rallentamento di Massa"] = {
30035,
225254,
329905,
},
["Ruba Magia"] = {
30036,
},
["Trasferimento"] = {
30039,
1249815,
},
["Picchiata Furiosa"] = {
306642,
306644,
},
["Bruciatura Arcuata"] = {
30235,
},
["Visuale Sfera Energetica Astrale"] = {
30237,
},
["Dardo Perfido"] = {
30383,
201693,
},
["Portale Fatuo: Dominio"] = {
30423,
},
["Ruba Incantesimo"] = {
30449,
160266,
241178,
255361,
1231112,
1270828,
},
["Raggio Fatuo"] = {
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
["Evocazione: Visual"] = {
36400,
},
["Ira dei Titani"] = {
30554,
},
["Detonazione di Aman'thul"] = {
30605,
},
["Accumulatore Ira dei Titani"] = {
30610,
},
["Esplosione Detonante"] = {
216034,
},
["Invisibilità Arcana"] = {
30628,
},
["Assalto Orbitale"] = {
361237,
390378,
},
["Lame Danzanti"] = {
391374,
391378,
1227059,
1241306,
},
["Maledizione del Tomo Manomesso"] = {
30762,
30763,
30764,
30765,
30766,
229349,
},
["Arresto Temporale"] = {
49838,
60077,
},
["Dominio Arcano"] = {
30790,
},
["Fiamma Verdeggiante"] = {
31036,
},
["Aura dell'Acume"] = {
31260,
31308,
167342,
203834,
203836,
},
["Sovraccarico del Nucleo"] = {
35891,
364963,
},
["Tocco Spettrale"] = {
356136,
356143,
356184,
},
["Sollecito"] = {
31458,
34186,
377500,
},
["Aura di Precisione"] = {
31519,
},
["Intelletto Decaduto"] = {
31555,
},
["Carica Statica"] = {
228736,
228738,
},
["Tiro Lancia"] = {
215195,
259609,
},
["Maledizione dell'Infinito"] = {
31977,
},
["Bruciatura dell'Anima"] = {
32024,
139414,
},
["Abbraccio di Elune"] = {
304843,
},
["Detonazione Magica Inferiore"] = {
32108,
},
["Missili Arcani delle Paludi di Zangar"] = {
32224,
},
["Portale: Exodar"] = {
32266,
121850,
282498,
},
["Portale: Lunargenta (The Burning Crusade)"] = {
32267,
32272,
121855,
},
["Teletrasporto: Exodar"] = {
32271,
},
["Scudo della Difesa Superiore"] = {
32278,
},
["Evocazione: Presenza Eterea"] = {
32316,
},
["Evocazione: Demoni Arcani"] = {
32348,
},
["Evocazione: Demonio Arcano"] = {
32349,
32352,
32353,
87253,
},
["Potenza Concentrata"] = {
198155,
},
["Scarica di Velocità"] = {
235199,
},
["Strana Aura"] = {
32407,
35956,
},
["Visuale Anima Furente"] = {
32459,
},
["Evocazione Spirito"] = {
1226308,
1248700,
},
["Frantumazione di Cristallo"] = {
450037,
},
["Utilizzo Vilcannone"] = {
225477,
},
["Flusso Energetico"] = {
32602,
32603,
35924,
35925,
74045,
401357,
401359,
},
["Incantesimo Veggente"] = {
32640,
},
["Contenitore Infranto"] = {
32652,
32668,
},
["Distruzione Arcana"] = {
32689,
38647,
109807,
109931,
110001,
174541,
},
["Fulmine Arcano"] = {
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
323687,
323688,
323690,
323722,
323732,
1225006,
1227794,
},
["Celerità Arcana"] = {
32693,
47791,
76592,
},
["Marchio di Vilsangue"] = {
32721,
},
["Visuale Incantesimo Metamorfosi"] = {
32826,
},
["Vendetta dello Spirito"] = {
115549,
},
["Intoppo"] = {
32859,
},
["Retroazione"] = {
196035,
1225135,
},
["Bagliore"] = {
32905,
374563,
},
["Detonazione Arakkoa"] = {
32907,
},
["Distorsione"] = {
429459,
429460,
429483,
436036,
436065,
1222356,
1242636,
1245786,
1278272,
},
["Scudo del Sole"] = {
32932,
},
["Concentrazione di Der'izu"] = {
32936,
},
["Impeto Fasico"] = {
32939,
36910,
},
["Visuale di Lancio Incantamento"] = {
32990,
},
["Consuma Essenza"] = {
33013,
196877,
196882,
},
["Consumo Energia"] = {
33015,
},
["Marchio di Solarian"] = {
33023,
},
["Ira dell'Astromante"] = {
33045,
33048,
42783,
42784,
42787,
},
["Scudo Magico"] = {
33054,
},
["Teletrasporto: Lunargenta"] = {
135327,
369902,
1259190,
1264716,
1289674,
1306553,
1312050,
},
["Folgore Arcana"] = {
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
132294,
143432,
145564,
150611,
201021,
348585,
420138,
1215977,
1236263,
1249818,
1250553,
1278882,
},
["Ammaliamento di Massa"] = {
33384,
348584,
},
["In Fase"] = {
33422,
},
["Conversione del Mana"] = {
33483,
36021,
},
["Confondi Umanoide"] = {
33487,
},
["Evocazione: Congiurato Cabalista"] = {
33506,
},
["Evocazione: Accolito Cabalista"] = {
33507,
},
["Urto Terreno"] = {
252617,
},
["Folata Arcana"] = {
33527,
37133,
38138,
45018,
54226,
59485,
157860,
223362,
},
["Trazione delle Ombre"] = {
33563,
},
["Risonanza"] = {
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
["Energia Arcana"] = {
172114,
178584,
228998,
1242084,
1242086,
},
["Boom Sonico"] = {
36841,
38052,
38488,
38897,
124944,
131412,
},
["Teletrasporto: Shattrath"] = {
33690,
35715,
},
["Portale: Shattrath"] = {
33691,
35717,
57676,
121853,
121854,
},
["Bersaglio Celere"] = {
33723,
},
["Distruzione Magia"] = {
40751,
465805,
},
["Tocco di Elune"] = {
33926,
},
["Rinforzo"] = {
157252,
},
["Pioggia del Caos"] = {
40948,
220943,
},
["Schianto Terreno"] = {
34162,
34164,
},
["Globo Arcano"] = {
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
["Tocco Arcano"] = {
34217,
181375,
1248435,
1248447,
},
["Penne Fiammeggianti"] = {
1236145,
},
["Collasso"] = {
62018,
352589,
363408,
364038,
366309,
366312,
},
["Chiamata del Nexus"] = {
34321,
},
["Scossa"] = {
216755,
},
["Dislocazione"] = {
64791,
64940,
195676,
212801,
409038,
414462,
417476,
},
["Anomalia Gravitazionale"] = {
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
["Maestro Tattico"] = {
34506,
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
["Potenza di Arcanagos"] = {
34597,
},
["Aura dei Cercatori del Sole"] = {
34634,
34635,
},
["Canalizzazione dell'Anima"] = {
34637,
},
["Esplosione Arcana (Cosmetico)"] = {
34656,
},
["Rituale dell'Arcimago Vargoth"] = {
34679,
},
["Potenza Ricorrente"] = {
34747,
},
["Implosione Arcana"] = {
34791,
},
["Risonanza Arcana"] = {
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
1227377,
1227379,
},
["Devastazione Arcana"] = {
34799,
217457,
277017,
277020,
277022,
},
["Visuale Esplosione Arcana"] = {
34807,
35426,
43759,
58538,
97032,
},
["Effetto Esplosione Arcana"] = {
34808,
},
["Furia Sacra"] = {
34809,
},
["Effetto di Teletrasporto"] = {
34815,
},
["Assalto Arcano"] = {
34820,
45428,
225119,
230161,
230162,
299075,
},
["Vortice Arcano"] = {
34821,
34824,
34826,
37268,
37270,
37271,
163321,
400576,
400577,
1284739,
1284740,
},
["Tiro Arcano"] = {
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
185358,
188823,
205762,
219674,
246362,
255644,
295320,
400069,
459844,
},
["Missile Arcano Caricato"] = {
35012,
38941,
},
["Controcarica"] = {
35035,
35039,
35781,
},
["Bomba Fatua"] = {
35057,
38925,
134349,
134351,
134373,
},
["Esplosione Fatua"] = {
35058,
},
["Vera del Saggio Eterno"] = {
35084,
},
["Vera del Guaritore Eterno"] = {
35087,
},
["Bengala Arcano"] = {
35106,
37856,
165354,
165364,
},
["Carica Fatua Passiva"] = {
35150,
},
["Impulso Carica Fatua"] = {
35151,
},
["Detonazione Fatua"] = {
35152,
},
["Scudo Riflettente Magico"] = {
35158,
},
["Scudo Riflettente da Mischia"] = {
35159,
},
["Esplosione Arcana Proc"] = {
35187,
35191,
},
["Intossicazione dei Magliorosso"] = {
35240,
},
["Evocazione: Golem Arcano"] = {
35251,
35260,
},
["Evocazione: Presenza Fatua"] = {
35285,
35286,
35287,
35288,
},
["Sguardo Ipnotico"] = {
35313,
160664,
160686,
},
["Tempo Distorto"] = {
35346,
},
["Stasi"] = {
369406,
369418,
369427,
370537,
370562,
370564,
},
["Fenditura Temporale"] = {
49592,
},
["Cremazione"] = {
1303163,
},
["Infusione"] = {
35464,
37238,
37290,
241007,
},
["Getto d'Acqua"] = {
277604,
},
["Sovraccarico d'Energia"] = {
1235545,
1235816,
},
["Esplosione Bomba di Mana"] = {
35958,
},
["Portale di Socrethar"] = {
35743,
35744,
},
["Eruzione del Cristallo di Sangue"] = {
35778,
},
["Temporale Arcano"] = {
35845,
49366,
302769,
302774,
},
["Spezzamagie"] = {
47780,
},
["Armatura Lavica"] = {
183112,
},
["Fumogeno d'Energia"] = {
35922,
41266,
},
["Ricostruzione Arcana"] = {
226206,
},
["Carica Distorcente"] = {
157254,
},
["Carica Arcana"] = {
36032,
67915,
67921,
145433,
163336,
167271,
192007,
195302,
214268,
231513,
262905,
262906,
291329,
371917,
},
["Esplosioni di Kael"] = {
36092,
36354,
36373,
36375,
36376,
},
["Raggio Fatuo Puro"] = {
36198,
},
["Fuga Temporale"] = {
36212,
},
["Raggio di Contenimento"] = {
374020,
},
["Nova del Caos"] = {
179057,
190246,
222826,
292224,
344867,
},
["Luna Piena"] = {
202771,
274283,
373258,
1283447,
1283448,
1327569,
},
["Sottomissione Proteana"] = {
36288,
40449,
},
["Riverbero"] = {
281482,
},
["Metamorfosi Demoniaca"] = {
162264,
187827,
189743,
200166,
223903,
226681,
247121,
},
["Raggio della Morte"] = {
134223,
134233,
136172,
136173,
},
["Sferzata di Lingua"] = {
36399,
},
["Evocazione: Proiettili Fatui"] = {
36412,
},
["Raffiche Concentrate"] = {
36414,
38985,
220954,
},
["Bagliore Arcano"] = {
36415,
38989,
220948,
},
["Infusione Inversa"] = {
36442,
},
["Camera Shake - Magtheridon"] = {
36455,
},
["Getti Casuali"] = {
36457,
36458,
},
["Fenditura Instabile"] = {
267071,
357260,
367656,
367657,
},
["Evocazione: Bestia di Mana"] = {
36477,
},
["Infusione di Velocità"] = {
308965,
},
["Barriera Arcana"] = {
194453,
207199,
224790,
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
["Disfacimento dell'Armatura"] = {
308972,
},
["Protezione Infernale"] = {
36483,
308968,
},
["Lancialame"] = {
186495,
},
["Carica d'Energia"] = {
36506,
225101,
},
["Eruzione Energetica"] = {
36508,
36534,
41264,
41265,
204766,
1237725,
},
["Energia"] = {
36514,
1263873,
1263875,
1285714,
1287446,
},
["Aspirazione di Potere"] = {
51804,
1234441,
1234521,
1234522,
},
["Flusso Gravitazionale"] = {
36533,
},
["Greater Invis (For Fragments of Memory)"] = {
36535,
},
["Dispel Shadowmoon Infernal Invis"] = {
36544,
},
["Fuga Fasica"] = {
36574,
},
["Tempesta Distorcente"] = {
36580,
},
["Pugno Caricato"] = {
36582,
36583,
254206,
},
["Tiro Arcano Caricato"] = {
36608,
38808,
},
["Resistenze"] = {
36630,
},
["Soffio Fatuo"] = {
36631,
37634,
37672,
37734,
38467,
38468,
38523,
38524,
},
["Scudo Arcano"] = {
36640,
53813,
87251,
230941,
390625,
1231051,
1231191,
1264674,
1270913,
},
["Vulnerabilità della Fuga Fasica"] = {
36650,
},
["Detonazione della Morte"] = {
92490,
},
["Visuale Fuoco Lunare"] = {
36704,
},
["Scarica d'Energia"] = {
36716,
36717,
38828,
38829,
227457,
254192,
254195,
254198,
254199,
},
["Fermezza d'Ombra"] = {
36746,
},
["Disfacimento Arcano"] = {
36834,
},
["Bomba di Mana"] = {
36846,
40940,
386181,
386202,
395547,
457521,
},
["Immagine Speculare"] = {
36847,
36848,
40943,
40944,
55342,
109110,
109123,
},
["Canalizzazione"] = {
303076,
},
["Evocazione: Diamante del Mana"] = {
36883,
},
["Scissione dell'Anima: Malvagità!"] = {
36900,
},
["Salto Fulminante"] = {
36913,
},
["Giocattolo Controllato a Distanza"] = {
37027,
37029,
},
["Esplosione Arcana Caricata"] = {
37106,
},
["Potenza Maggiore"] = {
37112,
},
["Ricarica"] = {
37121,
},
["Marchio Mortale"] = {
455863,
},
["Campo Magnetico"] = {
64668,
},
["Energizzato"] = {
362326,
},
["Caricato"] = {
148296,
207566,
207567,
216933,
367965,
368074,
},
["Death's Door Portal State"] = {
37383,
},
["Contraccolpo"] = {
69770,
},
["Luce Bruciante"] = {
75115,
75116,
},
["Assalto Debilitante"] = {
277366,
},
["Efficienza"] = {
37595,
},
["Inesorabilità"] = {
126489,
250076,
362620,
},
["Tempo Carica Fatua"] = {
37670,
},
["Detonazione del Caos"] = {
76674,
76681,
},
["Missione - Teletrasporto: Caverne del Tempo"] = {
37778,
},
["Runa Esplosiva"] = {
277625,
277626,
},
["Marchio della Guardia"] = {
38067,
},
["Esplosione Instabile"] = {
220318,
376982,
},
["Sottomissione"] = {
212773,
},
["Evocazione: Spirito"] = {
97152,
},
["Detonazione Vacua"] = {
38265,
157769,
},
["Bagno di Spore"] = {
38285,
},
["Correnti Instabili"] = {
38348,
},
["Flagello dell'Infinito"] = {
38387,
},
["Aspirazione d'Essenza"] = {
210684,
},
["Evocazione Migliorata"] = {
209820,
211765,
231565,
},
["Infusione Fatua"] = {
38688,
},
["Urlo Sonico"] = {
38496,
},
["Attrazione"] = {
38540,
},
["Marchio del Gelo Proc"] = {
38620,
},
["Vulnerabilità al Gelo"] = {
38714,
},
["Vulnerabilità al Fuoco"] = {
38715,
},
["Vulnerabilità alla Natura"] = {
38717,
},
["Vilfendente"] = {
418256,
},
["Evocazione: Spora Camminatrice"] = {
38755,
},
["Frastornamento"] = {
1257123,
1257755,
1262681,
1286125,
},
["Folgore Sonica"] = {
38797,
},
["Vincolo Magico"] = {
196515,
},
["Soffio Arcano"] = {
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
406345,
1237937,
1240884,
},
["Voracità"] = {
366190,
366191,
368464,
1217610,
1288123,
},
["Sblocco Arcano"] = {
38898,
},
["Scudo Prismatico"] = {
38905,
},
["Immunità Diplomatica"] = {
38916,
},
["Scarica di Forza"] = {
220067,
343225,
},
["Instabilità Elementale"] = {
411127,
},
["Scintilla Antica"] = {
282622,
},
["Shader (Nero)"] = {
39551,
},
["Traslazione della Tempesta"] = {
39581,
},
["Lancio Lama"] = {
188667,
211813,
1222967,
},
["Vertex Color Nero"] = {
39662,
},
["Legion Ring - Charm - North 01 (Possess)"] = {
39985,
},
["Fuoco Demoniaco"] = {
1232640,
1232704,
},
["Marchio del Ramponiere"] = {
40084,
},
["Concentrato"] = {
50660,
},
["Assalto dello Spirito"] = {
61193,
},
["Marchio delle Fauci di Drago"] = {
40346,
},
["Furia delle Fauci di Drago"] = {
40356,
},
["Legion Ring - Charm - North 02 (Possess)"] = {
40382,
},
["Richiamo dello Stormo"] = {
135587,
135590,
},
["Fenditura Distorcente"] = {
40433,
},
["Espulsione"] = {
362173,
362316,
374045,
449413,
1271142,
},
["Ritorno di Risonanza"] = {
40490,
40942,
40982,
},
["Urto del Caos"] = {
197599,
},
["Legion Ring - Charm - North 03 (Possess)"] = {
40523,
},
["Velocità di Nuoto (auto)"] = {
40596,
},
["Raggio Arcano"] = {
51021,
301891,
1282050,
1282051,
},
["In Gabbia"] = {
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
["Assalto del Caos"] = {
162794,
199547,
222031,
290278,
290281,
290282,
344862,
472561,
472562,
472563,
},
["Aura Prismatica: Arcano"] = {
40891,
},
["Armatura Smaterializzata"] = {
40935,
},
["Resonant Feedback Cancel"] = {
40983,
},
["Cleptomania"] = {
198100,
},
["Risonanza dell'Ombra"] = {
71822,
71891,
71943,
72980,
},
["Consumo Anima"] = {
1266301,
},
["Morte"] = {
41220,
98391,
209124,
},
["Visuale Teletrasporto"] = {
41232,
41236,
51347,
64446,
83369,
87459,
164259,
},
["Valore in Combattimento"] = {
41261,
},
["Galanteria in Combattimento"] = {
41263,
},
["Carica Arcana L4"] = {
41349,
},
["Carica Arcana L1"] = {
41357,
},
["Carica Arcana L5"] = {
41360,
},
["Pazzia"] = {
41404,
41406,
41409,
139382,
},
["Devitalizzazione"] = {
323531,
},
["Scudo delle Rune"] = {
62274,
62277,
63489,
63967,
},
["Riduzione Magica"] = {
41478,
},
["Rigenerazione Mana Migliorata"] = {
41562,
41591,
41659,
41675,
41770,
41775,
41776,
},
["Ossessione"] = {
143682,
157763,
186574,
207168,
275270,
},
["Germoglio"] = {
42281,
},
["Prendi Veicolo"] = {
42560,
},
["Colpo di Cannone"] = {
283215,
},
["Stella Cadente"] = {
224484,
366211,
366213,
420236,
420237,
424580,
1246948,
1295133,
},
["Teletrasporto: Baluardo Violaceo"] = {
42953,
},
["Creazione Rinfresco"] = {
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
["Teletrasporto: Centro"] = {
411860,
},
["Tempesta"] = {
1241106,
},
["Trasfigurazione"] = {
43573,
},
["Infusione dell'Anima"] = {
317103,
317104,
},
["Vertex Color Grigio"] = {
77131,
},
["Difesa delle Rune"] = {
43453,
},
["Proiettile d'Energia"] = {
137212,
},
["Collera di Gjalerbron"] = {
43560,
},
["Vuoto"] = {
43589,
},
["Utilizzo Veicolo"] = {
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
161545,
178671,
178807,
183363,
184568,
192056,
204749,
207433,
213173,
218573,
226759,
227140,
227274,
229435,
232721,
248547,
268394,
273368,
275701,
289030,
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
["Guida Motoscafo"] = {
43702,
},
["Illuminato"] = {
321387,
321388,
321390,
1217242,
},
["Controlli Macchina Volante"] = {
43768,
},
["Sei uno Zombi!"] = {
43869,
},
["Creazione Tavolo del Rinfresco"] = {
43987,
1284108,
},
["Ritorno al reame degli spiriti"] = {
44035,
},
["Fermezza Notevole"] = {
55917,
},
["Teletrasporto: Istanza Zul'aman"] = {
44080,
},
["Fenditura del Ritorno"] = {
44082,
},
["Pugni della Furia Arcana"] = {
44120,
},
["Risucchio del Chakra"] = {
44121,
},
["Cavalca Arpione"] = {
62503,
},
["Macchina Volante"] = {
415693,
},
["Anomalia Gravitazionale - Teletrasporto Centrale"] = {
44218,
},
["Ritorno Energetico"] = {
44233,
47109,
},
["Tiro di Corda"] = {
44249,
},
["Boa di Segnalazione"] = {
44253,
},
["Sfera Arcana (Passivo)"] = {
44263,
105216,
},
["Sfera Arcana"] = {
44264,
170352,
170354,
170355,
},
["Controlla Slitta per Cani"] = {
44309,
},
["Evocazione: Energia Pura"] = {
44322,
46154,
46159,
},
["Ritorno d'Energia"] = {
44328,
44335,
44339,
},
["Dardo d'Energia"] = {
44342,
},
["Infusione d'Energia"] = {
44406,
467068,
},
["Sbarramento Arcano"] = {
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
["Campo d'Indebolimento Magico"] = {
44475,
},
["Vilfulmine"] = {
66528,
67888,
1214650,
},
["Inganno"] = {
1223171,
},
["Incantamento di Celerità Magica"] = {
44604,
},
["Celerità Magica"] = {
44605,
},
["Camera Shake - Med"] = {
44762,
},
["Reame Spettrale"] = {
44811,
44845,
44852,
46021,
},
["Detonazione Spettrale"] = {
44866,
44869,
246442,
},
["Incapsulamento"] = {
45063,
45661,
45662,
45665,
},
["Detonazione Difensiva"] = {
45012,
45076,
},
["Circolo del Potere"] = {
45043,
},
["Potenza Illimitata"] = {
45044,
},
["Disprezzo"] = {
45053,
},
["Gallina a Reazione"] = {
45255,
},
["Nebbia dei Kvaldir"] = {
45636,
50203,
68085,
233887,
240172,
},
["Rettitudine"] = {
45401,
},
["Consapevolezza Arcana"] = {
45431,
293705,
},
["Cavalca Tappeto"] = {
45602,
},
["Catene Arcane"] = {
399025,
452448,
452451,
},
["Radiosità del Pozzo Solare"] = {
45769,
},
["Arcaneform"] = {
45832,
48019,
},
["Scudo del Blu"] = {
45848,
47314,
},
["Scossa Visuale - Tremore"] = {
45849,
},
["Soffio: Celerità"] = {
45856,
49725,
},
["Soffio: Rivitalizzazione"] = {
45860,
},
["Missile d'Anima"] = {
72585,
},
["Corrosione"] = {
407806,
},
["Riflesso Sinistro"] = {
45892,
},
["Classe del Riflesso Sinistro"] = {
45893,
},
["Demonio Oscuro"] = {
45936,
},
["Rivestimento d'Olio"] = {
45948,
},
["Tempesta Astrale"] = {
45959,
},
["Apertura Portale"] = {
413969,
},
["Energia Negativa"] = {
230329,
},
["Oil Coat (small)"] = {
46011,
},
["Teletrasporto: Reame Spettrale"] = {
46019,
},
["Teletrasporto: Reame Normale"] = {
46020,
},
["Furia Magica"] = {
46102,
},
["Dardo d'Energia Periodico"] = {
46156,
},
["Singolarità"] = {
362207,
362213,
363773,
365667,
},
["Cavalca Mammut Lanoso Adulto"] = {
46260,
},
["Buco Nero"] = {
62168,
62169,
169851,
172610,
1290082,
},
["Rabbia Vendicatrice"] = {
46305,
},
["Prigione di Anveena"] = {
46367,
},
["Trasferimento Energetico"] = {
217933,
},
["Portale: Naxxanar Inferiore"] = {
46450,
},
["Portale: Naxxanar Superiore (Orda)"] = {
46451,
},
["Portale: Acropoli di En'kilah"] = {
46452,
},
["Marchio dell'Assassino"] = {
46459,
},
["Teletrasporto e Trasformazione"] = {
46473,
},
["Liberazione Anima"] = {
1296563,
},
["Ghiaccio Spezzato"] = {
204710,
},
["Rottura"] = {
1266946,
1274455,
1275057,
1275429,
1275539,
1276173,
1276202,
1286897,
},
["Ira di Elune"] = {
103919,
105073,
105075,
},
["Malygos a Ibernia"] = {
46853,
},
["Portale: Naxxanar Superiore (Alleanza)"] = {
47278,
},
["Campo Arcano"] = {
47346,
},
["Balzo di Fosco Gelo"] = {
47380,
},
["Camera Shake - Small"] = {
47533,
143583,
},
["Estrazione di Potenza"] = {
216976,
216977,
216978,
216983,
231522,
231541,
231610,
242734,
},
["Dispersione"] = {
139991,
139992,
139993,
139994,
237127,
237129,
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
["Scarica di Energia Caotica"] = {
47688,
},
["Evocazione: Presenza Arcana"] = {
47692,
},
["Corteccia di Cristallo"] = {
47699,
},
["Congelamento di Cristallo"] = {
47700,
},
["Scarica di Energia Caotica Caricata"] = {
47737,
},
["Chiudi Fenditure"] = {
47745,
},
["Fenditure Cariche"] = {
47747,
},
["Scudo della Fenditura"] = {
47748,
},
["Pozzo Gravitazionale"] = {
225927,
225929,
225938,
},
["Trappola Arcana"] = {
47789,
47790,
207137,
223784,
223787,
232986,
232987,
235914,
235922,
},
["Controllo del Carro d'Assedio"] = {
47917,
},
["Lama Distorta"] = {
1240709,
},
["Pergamena del Richiamo"] = {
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
["Schiacciamento"] = {
272348,
},
["Rituale della Spada"] = {
54148,
},
["Danno"] = {
48360,
},
["Comandante del Grifone di Guardia Invernale"] = {
48365,
},
["Freccia Magica"] = {
48530,
},
["Utilizza Segatronchi"] = {
48533,
60944,
},
["Corto Circuito"] = {
301158,
},
["Monta Cavallo di Ducal"] = {
48678,
},
["Raggio Curativo"] = {
48775,
1296543,
},
["Splendore di Guarigione"] = {
48863,
},
["Chiave del Segatronchi Riparato"] = {
48881,
},
["Disintegrazione"] = {
166002,
250443,
352833,
355357,
356995,
358619,
358622,
359338,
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
1251649,
},
["Controlla Carro a Vapore"] = {
49078,
},
["Raggio di Fuoco"] = {
420234,
421398,
},
["Monta Cavallo di Tatjana"] = {
49138,
},
["Cavalca Testata a Razzo"] = {
49177,
},
["Passeggero del Grifone di Guardia Invernale"] = {
49288,
},
["Sella del Draco di Smeraldo"] = {
49346,
},
["Teletrasporto: Pietrachiusa"] = {
49358,
},
["Portale: Theramore"] = {
49360,
121858,
},
["Portale: Pietrachiusa"] = {
49361,
121856,
},
["Controlla Cane"] = {
49428,
},
["Sella del Draco d'Ambra"] = {
49460,
},
["Sella del Draco di Rubino"] = {
49464,
},
["Manovra Cannone di Guardia Invernale"] = {
49547,
},
["Comandante del Cannone"] = {
49584,
},
["Assalto del Guardiano"] = {
368460,
},
["Cosmetic: Arcane Barrage Impact"] = {
49706,
},
["Runa della Distruzione"] = {
175636,
175642,
204379,
204386,
},
["Mina"] = {
230386,
},
["Carica Folgorante"] = {
49836,
},
["Lancia Folgorante"] = {
49840,
219551,
},
["d"] = {
49891,
},
["BOTM - Jungle Brew - Jungle Madness Scared"] = {
49965,
},
["Scudo Roteante"] = {
50053,
},
["Legame d'Energia"] = {
50087,
50088,
330884,
352020,
352547,
},
["Aura di Celerità Arcana"] = {
50182,
56827,
76591,
},
["Combustione Magica"] = {
50198,
56860,
},
["Magia Stabilizzata"] = {
50275,
},
["Copia di Scudo Elementale"] = {
50279,
},
["Spruzzo di Frammenti"] = {
50302,
57051,
},
["Area Antimagia"] = {
384601,
},
["Evocazione: Serraglio"] = {
50476,
50495,
50496,
},
["Scossa Arcana"] = {
50504,
226339,
304475,
1217556,
},
["Estrazione di Potere"] = {
50534,
50535,
50537,
50572,
182567,
},
["Taglio Arcano"] = {
50573,
204275,
205200,
},
["Rottura del Mana"] = {
203704,
},
["Raggio Concentrato"] = {
50658,
63346,
63976,
},
["Campo Immobilizzante"] = {
50690,
},
["Carica Fulminante"] = {
121689,
},
["Pelle Caricata"] = {
50717,
50718,
59276,
59277,
},
["Sfera Instabile Passivo"] = {
50756,
},
["Pulsazione Sfera Instabile"] = {
50757,
},
["Timer Sfera Instabile"] = {
50758,
},
["Detonazione della Sfera"] = {
50759,
},
["Energizzazione Nuclei"] = {
50785,
54069,
56251,
59372,
61407,
62136,
},
["Nucleo Roteante Passivo"] = {
50798,
},
["Visuale Nucleo Roteante"] = {
50805,
},
["Specchio di Sangue"] = {
264603,
},
["Trapassamento"] = {
277571,
1239405,
},
["Conversione Energetica"] = {
79729,
},
["Impeto Titanico"] = {
50983,
},
["Bagliore del Tribunale"] = {
50988,
59870,
},
["Materia Oscura"] = {
1256307,
1256308,
},
["Amplificazione Magica"] = {
51054,
59371,
70408,
},
["Esplosione Arcana Potenziata"] = {
51110,
59377,
},
["Bomba a Tempo"] = {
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
["Detonazione della Bomba a Tempo"] = {
51132,
},
["Mutamento Planare"] = {
51162,
},
["Aggressione Rabbiosa"] = {
51170,
},
["Dardo del Caos"] = {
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
235951,
295420,
394246,
418558,
474375,
1240170,
1257298,
1275781,
},
["Vigore di Ferro"] = {
51484,
},
["Dardo Mistico"] = {
51787,
},
["Flusso di Potere"] = {
51806,
1262719,
},
["Furia del Blu"] = {
51808,
},
["Fulmini e Saette"] = {
51995,
},
["Carica Elettrica Temporanea"] = {
52092,
},
["Tuono"] = {
75033,
},
["Raffreddamento"] = {
219090,
},
["Comandante del Cannone Scarlatto"] = {
52447,
},
["Soppressione della Rigenerazione Salute Veicolo PvP"] = {
52455,
},
["Copertura di Petrolio"] = {
52561,
},
["Accelerazione"] = {
52635,
58820,
198923,
198924,
209617,
209618,
226067,
294701,
296086,
},
["Sfasamento Temporale"] = {
52636,
61084,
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
["Vortice Temporale"] = {
52657,
58816,
102600,
245089,
424144,
},
["Ondata Arcana"] = {
52660,
58817,
102601,
245090,
1239716,
},
["Caricato Elettricamente"] = {
198734,
},
["Distorsione Temporale"] = {
52766,
80353,
145534,
173106,
244645,
327355,
342242,
386540,
397571,
428941,
},
["Interrogatorio"] = {
346028,
},
["Fulmine Continuo"] = {
227269,
227270,
251525,
},
["Raffica Caricata"] = {
368169,
},
["Bombapunta"] = {
285276,
285285,
},
["Portale: Acherus"] = {
53097,
},
["Teletrasporto: Dalaran - Nordania"] = {
53140,
},
["Portale: Dalaran - Nordania"] = {
53142,
121847,
},
["Assassinare"] = {
53214,
},
["Energia Instabile"] = {
116997,
215902,
215913,
215917,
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
1255489,
},
["SelfSheep"] = {
53325,
},
["Nebbia Raffreddante"] = {
53350,
},
["Degenerazione"] = {
364073,
364092,
},
["Evocazione: Sfera Eterea"] = {
54102,
54137,
54138,
61337,
61338,
61339,
},
["Mana Basso"] = {
227089,
227091,
},
["Evocazione: Players"] = {
54164,
},
["Raffica di Sbarramento Arcano"] = {
54202,
59483,
452438,
},
["Ride TEST Skater"] = {
54335,
},
["Scarica"] = {
118299,
213979,
221209,
221210,
221211,
223579,
366566,
1248453,
1278010,
},
["Incorporeità"] = {
408801,
410500,
},
["Stella di Luce"] = {
54739,
},
["Scudo Sonico"] = {
125001,
},
["Spirito Purificato"] = {
54839,
},
["Carica Tonante"] = {
316499,
316503,
},
["Liberazione"] = {
312749,
333724,
333756,
333757,
},
["Assorbimento di Potere"] = {
186244,
186245,
389056,
389092,
389486,
389490,
454606,
},
["Potere Aspirato"] = {
71605,
71636,
1249044,
},
["Rhino Ride Effect"] = {
55527,
},
["Meccanomoto"] = {
433875,
},
["Scintilla di Potenza"] = {
368430,
},
["Vortice"] = {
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
["Spiriti Affini"] = {
326434,
326967,
327097,
},
["Momentum Arcano"] = {
232062,
232063,
},
["Fede Cieca"] = {
307411,
307419,
314418,
314437,
},
["Sovraccarico Arcano"] = {
88183,
91879,
110004,
138716,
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
470010,
470012,
470014,
470020,
470059,
1220497,
1224432,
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
},
["Impeto di Potere"] = {
56505,
56548,
57407,
60936,
60939,
},
["Blocco Temporale"] = {
101592,
147813,
203957,
417866,
},
["Presa"] = {
242675,
},
["Ruggito"] = {
1231939,
},
["Attrazione Arcana"] = {
57063,
},
["Recupero"] = {
362052,
1255183,
1255184,
},
["Evocazione: Campo Statico"] = {
57431,
},
["Impulso Arcano"] = {
57432,
218003,
218005,
218012,
260364,
260369,
277500,
423607,
1241462,
1243460,
1295977,
},
["Tempesta Arcana"] = {
57459,
57473,
61693,
61694,
77896,
77908,
139594,
139625,
157857,
387112,
397653,
397655,
397657,
412814,
412815,
412816,
},
["Defense System Spawn Effect"] = {
57886,
},
["Visuale Sistema di Difesa"] = {
57887,
},
["Anomalie Planari"] = {
57959,
},
["Planar Anomaly Aggro"] = {
57971,
},
["Detonazione Planare"] = {
57976,
},
["Canalizzazione del Portale"] = {
58012,
202268,
},
["Distruzione Chiusura della Porta"] = {
58040,
202708,
},
["Potere Trasferito"] = {
58187,
58270,
},
["Disfacimento di Scudo"] = {
58291,
},
["Potenziamento Arcano"] = {
58469,
155911,
177603,
298375,
382554,
382558,
382591,
474407,
1254550,
},
["Traslazione Tattica"] = {
58470,
},
["Vincoli Azzurri"] = {
58526,
},
["Rinvigorimento Corrotto"] = {
58624,
},
["Maledizione della Faglia"] = {
58667,
},
["Energia Incontrollabile"] = {
58688,
59281,
229571,
},
["Cosmetic - Azure Manashaper Channel"] = {
59069,
},
["Morso del Mana"] = {
59105,
},
["Legami Cristallini"] = {
59124,
},
["Distruzione del Mana"] = {
59374,
},
["Distorsione Planare"] = {
59379,
59380,
},
["Residuo del Nexus"] = {
59675,
},
["Residuo dell'oscurità"] = {
59676,
},
["Prosciugato"] = {
59820,
},
["Folgore Temporale"] = {
60076,
},
["Campo d'Indebolimento del Flagello"] = {
60082,
},
["Flusso Arcano"] = {
60181,
60204,
},
["Furia Elementale"] = {
1249539,
},
["Collasso Portale"] = {
164541,
},
["Fregio del Bandito"] = {
60443,
},
["Ascensione"] = {
361044,
361065,
},
["Maledizione Morente"] = {
60494,
},
["Anima dei Morti"] = {
60538,
},
["Vincolato"] = {
1226440,
},
["Schianto d'Ombra"] = {
277584,
},
["Utilizza Cannone della Torre"] = {
60962,
},
["Utilizza Veicolo di Lungoinverno"] = {
60968,
},
["Camera Shake - Tremor (Short)"] = {
61029,
},
["Repulsione"] = {
1332070,
},
["Intelletto di Dalaran DND"] = {
61296,
},
["Zombi Muore"] = {
61454,
},
["Evil Teleport Visual Only"] = {
61456,
100927,
},
["Famiglio del Kirin Tor"] = {
61479,
61486,
},
["Costume da Coniglio"] = {
61716,
},
["Coniglio di Nobiluova"] = {
61734,
},
["Manabottato!"] = {
61834,
},
["Controllo Impresa"] = {
389036,
},
["Potenza Opprimente"] = {
90551,
389011,
1228502,
1228506,
1228510,
},
["Alto Voltaggio"] = {
461248,
461524,
461525,
},
["Runa del Potere"] = {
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
["Traslazione Migliorata"] = {
61995,
},
["Soffio Pietrificante"] = {
176470,
325030,
},
["Schianto Runico"] = {
62057,
},
["Test of Strength Result Anim"] = {
62072,
},
["Teletrasporto: Fortezza Violacea"] = {
205394,
},
["Flusso Frondachiara"] = {
62251,
62252,
},
["Campo della Paralisi"] = {
62241,
63540,
},
["Frantumazione Cosmica"] = {
62301,
64598,
252634,
366689,
},
["Incremento di Velocità"] = {
66720,
},
["Utilizzo Veicolo (scala con l'equipaggiamento)"] = {
62309,
62455,
65030,
65031,
},
["Aura di Velocità"] = {
62320,
221741,
221744,
},
["Arpionata"] = {
62323,
},
["Aura Arpionata"] = {
62336,
},
["Barriera Runica"] = {
62338,
},
["Lancia Sonica"] = {
62342,
},
["Aura of Celerity Visual"] = {
62398,
},
["Aggancio Cassa"] = {
62479,
62482,
67387,
},
["Pirite Blu"] = {
62489,
68605,
},
["Lancio Barile di Pirite"] = {
62490,
},
["Utilizzo Veicolo (Corda)"] = {
62540,
},
["Velocità d'Inventiva"] = {
62671,
},
["Lancio Giavellotto"] = {
351082,
},
["Globo di Energia"] = {
62790,
62826,
},
["Luce Stellare"] = {
87854,
411018,
411019,
},
["Felino a Molla"] = {
75648,
},
["Detonazione di Plasma"] = {
62997,
64529,
},
["Bomba Gravitazionale"] = {
235061,
},
["In Sella"] = {
212966,
325294,
325861,
},
["Raffica Laser P3Wx2"] = {
63293,
63297,
63300,
64042,
},
["Schianto dall'Alto"] = {
224689,
224694,
},
["Scarica Rapida"] = {
63387,
64019,
64531,
64532,
},
["Caricamento"] = {
205032,
},
["Arcane Explosion Visual (Massive)"] = {
63660,
},
["Sfera di Plasma"] = {
63689,
64535,
65647,
65648,
},
["Barriera del Vuoto"] = {
263848,
1224644,
1225381,
1235807,
1236563,
},
["Teletrasporto: Illusione di Roccavento"] = {
63989,
},
["Teletrasporto: Stanza Principale"] = {
63992,
},
["Teletrasporto: Stanza dell'Illusione"] = {
63997,
},
["Teletrasporto: Illusione della Corona di Ghiaccio"] = {
63998,
},
["Luna Nuova"] = {
202767,
274281,
373253,
},
["Scintilla della Vita"] = {
64210,
},
["Sovraccaricato"] = {
117878,
},
["Impulso Manuale"] = {
64348,
64352,
64536,
64537,
},
["Pugno Fasico"] = {
64412,
64417,
},
["Big Bang"] = {
222761,
},
["Ascesa al Paradiso"] = {
64487,
},
["Freccia Infrangiscudi"] = {
64550,
},
["Tramortimento d'Energia"] = {
64740,
64747,
64863,
64876,
413813,
},
["Raffica Laser"] = {
64766,
64769,
},
["Esplosione Runica"] = {
204351,
},
["Ispirazione Meteorica"] = {
65000,
},
["Risucchio Energetico"] = {
181500,
181502,
181503,
212103,
},
["Matrice di Difesa"] = {
348080,
348081,
354682,
354686,
368021,
448230,
},
["Matrice di Destabilizzazione"] = {
65206,
65210,
},
["Tunnel Spaziotemporale"] = {
65250,
},
["Adeguamento Equipaggiamento"] = {
65266,
65635,
65636,
66666,
66667,
66668,
87852,
91401,
},
["A Caccia"] = {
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
["Effetto Fase Costellazione"] = {
65509,
},
["Bomba Luminosa"] = {
65598,
},
["Cura Lunare"] = {
65606,
},
["Effetto Pioggia di Stelle"] = {
65822,
},
["Chiaro di Luna"] = {
66164,
},
["Spuntoni Inseguitori"] = {
66170,
},
["Affievolimento"] = {
207108,
323438,
390302,
},
["Signora del Dolore - Veicolo"] = {
66287,
},
["Salto sulla Mano"] = {
66342,
},
["Vilfolgore"] = {
66533,
},
["Magia Sguinzagliata"] = {
93556,
204204,
},
["Portale Arcano"] = {
387427,
},
["Salto d'Energia"] = {
66860,
},
["Forcecast Energy Jump"] = {
66861,
},
["Aggancio Pirite"] = {
67372,
},
["Inseguimento di Anub'arak"] = {
67574,
},
["Potenza Inafferrabile"] = {
67669,
},
["Fluidità"] = {
174440,
186138,
383032,
},
["Pilastro di Fiamme"] = {
77970,
77973,
},
["Cosmetic - Blue Beam Channel"] = {
67734,
},
["Volatilità"] = {
325961,
},
["Metamorfosi: Insetto"] = {
67794,
},
["Anomalia"] = {
378966,
},
["Guardiatempesta"] = {
68185,
},
["DanTeleport"] = {
68329,
},
["Lancialame di Astranaar"] = {
68388,
},
["Cannone del Forte"] = {
68458,
},
["Salto d'Energia 2"] = {
68583,
},
["Forcecast Energy Jump 2"] = {
68584,
},
["Evocazione: Deflagrazione Arcana"] = {
68601,
},
["Attivatore Deflagrazione Arcana"] = {
68606,
},
["Puntamento Deflagrazione Arcana"] = {
68612,
},
["Destabilizzazione"] = {
157657,
163466,
352886,
359688,
372632,
408805,
1219731,
},
["Arcane Puzzle Credit Forcecast"] = {
68681,
},
["In Sella a un Ratto"] = {
68726,
},
["Evocazione: Costrutto Arcano"] = {
68990,
},
["Scorticato Vivo"] = {
68995,
84560,
},
["Caos Arcano"] = {
68998,
406854,
406860,
},
["Sbarramento Esplosivo"] = {
69009,
69011,
69012,
69019,
69263,
79567,
},
["Impalato"] = {
1253879,
1265842,
1266621,
},
["Letargia"] = {
265427,
},
["Scala Edificio"] = {
69213,
69214,
69215,
},
["Geronimo!"] = {
69282,
},
["Potenza Negromantica"] = {
69347,
69753,
},
["Usa Catapulta dei Reietti"] = {
69434,
},
["Evocation (Visual Only)"] = {
69659,
377714,
},
["Magia Svincolata"] = {
69762,
},
["Instabilità"] = {
69766,
177051,
227250,
227251,
244638,
302210,
302216,
362584,
},
["Puntamento delle Sale dei Riflessi"] = {
69843,
},
["Ride Vehicle [TEST]"] = {
69870,
},
["Acume"] = {
453445,
},
["Teletrasporto: Nave Nemica"] = {
70104,
},
["Gelo Permanente"] = {
370898,
381773,
431145,
},
["Faro del Gelo"] = {
92307,
},
["Folata Mistica"] = {
70127,
70128,
},
["Vincolo Oscuro"] = {
139358,
},
["Lancia Impalante"] = {
71443,
},
["Portatore del Barile"] = {
70350,
},
["Marchio Nero"] = {
142037,
},
["Metamorfosi: Ragno"] = {
70410,
72106,
},
["Teleport Players on Reset"] = {
70446,
71284,
},
["Kaja'Cola"] = {
70483,
165334,
},
["Teletrasporto: Trono di Ghiaccio"] = {
202645,
205923,
},
["Atterraggio di Fortuna"] = {
156537,
231977,
},
["Cavalca Raptor Nominato"] = {
70925,
},
["Forcecast Ride Named Raptor"] = {
70926,
},
["Morso Vampirico"] = {
71837,
},
["Disertore di Istanze"] = {
71041,
144075,
},
["Vuoto di Mana"] = {
388863,
388866,
388868,
},
["Ombre Ronzanti"] = {
71861,
},
["Tempo di Recupero della Spedizione"] = {
71328,
},
["Patto dei Caduti Oscuri"] = {
71336,
},
["Rabbia Gelida"] = {
71401,
71541,
},
["Dardo di Sangue Crepuscolare"] = {
71446,
71818,
341878,
},
["Esplosione del Dardo di Sangue"] = {
71447,
341877,
},
["Scudo Vacuo"] = {
71463,
},
["Eruzione Divina"] = {
71464,
71465,
},
["Getto Vacuo"] = {
71468,
},
["Fendente Delirante"] = {
72261,
},
["Turbinio del Dardo di Sangue"] = {
71899,
},
["Esplosione di Veleno"] = {
97516,
},
["Flagello del Caos"] = {
357349,
},
["Copia Danni"] = {
130211,
},
["Legame Sanguigno"] = {
355761,
357347,
359395,
359420,
359421,
359422,
},
["Sbarramento delle Anime"] = {
1277099,
1280307,
1292384,
1292391,
},
["Visuale Dardo di Sangue Crepuscolare"] = {
72313,
},
["Teleport Players on Victory"] = {
72340,
186426,
},
["Allucinazione"] = {
72343,
72344,
},
["Sulla Piattaforma di Osservazione"] = {
72388,
},
["Saggio Forgiato dal Gelo"] = {
72416,
},
["Conoscenza Gelida"] = {
72418,
},
["Vigilanza"] = {
355991,
},
["Portale: Dalaran"] = {
135253,
},
["Guida Macchina Volante di Trecciadoppia"] = {
73573,
},
["Intimorito"] = {
328434,
},
["Polvere Stellare"] = {
102173,
225390,
},
["Fenditura del Vuoto"] = {
232692,
},
["Maestria"] = {
165824,
},
["Velo del Cielo"] = {
74133,
74372,
74373,
79370,
},
["Pioggia Astrale"] = {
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
["Distruzione Elementali"] = {
74208,
},
["Chiamata Celestiale"] = {
74355,
74362,
74364,
},
["Raggio d'Acqua"] = {
367557,
368149,
368172,
368308,
},
["Marchio Indebolente"] = {
74502,
74505,
},
["Potenza Aspirata"] = {
74507,
},
["Ondata Repulsiva"] = {
74509,
},
["Scoppio Crepuscolare"] = {
74533,
},
["Pinne Idrodinamiche"] = {
74546,
},
["Salvataggio"] = {
235185,
},
["Asservimento"] = {
151697,
},
["Folgore Stellare"] = {
74791,
},
["Statua Istantanea"] = {
75731,
},
["[DND] Bat Transform"] = {
74929,
},
["[DND] Tiger Transform"] = {
74931,
},
["Sali sull'Albero 01"] = {
74940,
},
["Evocazione: Metatroll"] = {
74992,
},
["Evocazione: Metatroll 2"] = {
75006,
},
["Giullare di Zalazane"] = {
75018,
},
["Effetto d'Entrata di Bwonsamdi"] = {
75028,
},
["Scudo di Zalazane"] = {
75099,
75223,
75497,
},
["Resti di Zalazane"] = {
75105,
},
["[DND] Travel Transform"] = {
75216,
},
["Urto Risonante"] = {
360213,
},
["Cavalca Squalo"] = {
75282,
},
["Sacco Cavalca Squalo"] = {
75406,
},
["Creatore Cavalca Squalo"] = {
75408,
},
["Risalita"] = {
218204,
},
["Catene della Sofferenza"] = {
75437,
75464,
95302,
95311,
},
["Discesa"] = {
218107,
377135,
426657,
},
["Crepuscolo Penetrante"] = {
75456,
75458,
},
["Sveltezza Scagliosa"] = {
75477,
75480,
},
["Tempesta di Sabbia"] = {
75491,
},
["Assalto Ascendente"] = {
342957,
},
["Resa dei Conti Divina"] = {
75592,
},
["Rovina Sgretolata"] = {
75609,
},
["Postura Omega"] = {
75622,
},
["Fendente Arcuato"] = {
233018,
235916,
},
["Oblio"] = {
368962,
368963,
368964,
1249077,
},
["Infiorescenza"] = {
373628,
},
["Ferita Bruciante"] = {
346278,
391191,
1222970,
},
["Dummy Channel"] = {
145757,
},
["Distorsione Arcana"] = {
76340,
79446,
163289,
},
["Mack Cavalca Samir"] = {
76346,
},
["Fendente Arcano"] = {
76392,
206641,
252276,
372222,
1231224,
},
["Maledizione della Stirpe Azzurra"] = {
76394,
},
["Portale: Hyjal"] = {
76597,
},
["Detonazione Azzurra"] = {
76620,
403601,
},
["Evocazione: Visione Distorta"] = {
76626,
},
["Combustione del Caos"] = {
76684,
77128,
},
["Nightmare Portal Visual"] = {
76714,
},
["Seme del Caos"] = {
76874,
221317,
221326,
221336,
221337,
221382,
},
["Prigione Antimagia"] = {
76903,
},
["Regno del Caos"] = {
77030,
77061,
77213,
1237721,
1240126,
},
["Rituale Interrotto"] = {
1226492,
},
["Piedi Caldi"] = {
393004,
},
["Prepararsi al Pranzo!"] = {
77424,
},
["Marchio dei Magram"] = {
77567,
},
["Visuale Infusione del Vuoto"] = {
77591,
77592,
},
["Portale del Caos"] = {
77607,
},
["Comandante degli Ippogrifi di Thal'darah"] = {
77630,
},
["Cavalca l'Ippogrifo di Thal'darah"] = {
77648,
},
["Impulso Risonante"] = {
77675,
},
["Detonazione Incandescente"] = {
412560,
},
["Determinazione Incrinata"] = {
77843,
},
["A bordo del Vagone Krom'gar"] = {
77848,
},
["Pesce Nascosto"] = {
78392,
},
["Cometa Arcana"] = {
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
["Fascio Solare"] = {
420231,
420235,
421936,
422955,
},
["Forma Fantasma"] = {
78703,
78837,
},
["Attivazione"] = {
355419,
355676,
1229425,
},
["Sedile della Formazione di Zeppelin 7"] = {
78806,
},
["Scudo di Punte d'Elementio"] = {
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
["Scudo Energetico"] = {
79050,
},
["Ride Camera"] = {
79365,
},
["Vincolo Perlaceo"] = {
79409,
79410,
},
["Vigore dei Kvaldir"] = {
79507,
},
["Ispezione"] = {
248712,
333717,
},
["Bioluminescenza"] = {
79558,
},
["Barriera"] = {
300531,
},
["Generatore Energetico"] = {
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
["Annientatore Arcano"] = {
79710,
},
["Obiettivo Localizzato"] = {
79719,
208197,
},
["Energia Convertita"] = {
79735,
},
["Pressione"] = {
100322,
},
["Spiazzamento Temporale"] = {
383031,
},
["Uccisione Istantanea"] = {
233218,
},
["Potere Rubato"] = {
241010,
},
["Utilizzo Veicolo Avanguardia"] = {
80632,
},
["Raggio Lunare"] = {
82109,
204066,
204069,
240532,
414613,
1270292,
},
["Levitazione Iperaccelerata"] = {
80848,
},
["Frammenti di Cristallo"] = {
216990,
},
["Aerostato di Serrabullona"] = {
80949,
},
["Teletrasporto: Trono delle Maree"] = {
426132,
426464,
},
["Offuscamento"] = {
177566,
},
["Retorica"] = {
81427,
},
["Ride Camera - Seat 2"] = {
81617,
84687,
98709,
},
["Frattura"] = {
385331,
},
["Ride Camera - Seat 3"] = {
81824,
84780,
98707,
},
["Guida Sottomarino"] = {
81849,
},
["Sedia 2"] = {
81927,
},
["Usa Veicolo Sottomarino da Inseguimento - Sedile 2"] = {
81952,
},
["Vertex Color Nero (100%)"] = {
82047,
},
["Preghiera della Dea della Luna"] = {
82169,
88813,
1270773,
},
["Risposta di Elune"] = {
1270774,
},
["Utilizzo Veicolo - Sedile 2 - Lancio Invertito da Generico"] = {
82316,
},
["Raggio Debilitante"] = {
364030,
369983,
},
["Ride Camera - Seat 4"] = {
82582,
94066,
},
["Ride Vehicle (Kraken vs Neptulon)"] = {
82584,
},
["Biplano della Lega degli Esploratori"] = {
82609,
},
["Congelato"] = {
219812,
},
["Salto Drachesco!"] = {
82779,
93807,
},
["Campo d'Invisibilità"] = {
82820,
84348,
},
["Vulnerabilità"] = {
383891,
},
["Cavalca Pallone Salvataggio a Razzo"] = {
82842,
},
["Teletrasporto 2"] = {
82916,
},
["Cavalca Tentacolo"] = {
82996,
83040,
},
["Ride Vehicle (Kraken vs Neptulon) HORDE"] = {
83039,
},
["Velocità di Nuoto 65"] = {
83159,
},
["Sedia 3"] = {
83376,
},
["Sedia 4"] = {
83379,
},
["Dilatazione Temporale"] = {
357170,
},
["Assalto Furioso"] = {
328318,
},
["Bocca dell'Ettin"] = {
83907,
},
["Cavalcatura Gargoyle"] = {
84006,
},
["Forcecast Ride Gargoyle"] = {
84007,
},
["Ride Bunny - Seat 2"] = {
84275,
},
["Accensione Miccia"] = {
219631,
223215,
},
["Resurrezione Oscura"] = {
332697,
},
["Utilizzo Veicolo - Sedile 4"] = {
84319,
},
["Utilizzo Veicolo - Sedile 5"] = {
84336,
},
["Ridotto a Brandelli"] = {
84447,
},
["Aderenza Statica"] = {
351960,
},
["Utilizzo Veicolo - Sedile 1 - Lancio Invertito da Generico"] = {
84683,
},
["Fase Distorta"] = {
84737,
84838,
},
["Utilizza Veicolo di Tol Barad"] = {
84754,
},
["Morsa Gravitazionale"] = {
84952,
},
["Chiamata del Cielo"] = {
90750,
90755,
},
["Corrente Ascensionale"] = {
87742,
236457,
},
["Eruzione della Conquista"] = {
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
["Impeto della Vittoria"] = {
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
["Teletrasporto: Vashj'ir"] = {
85040,
},
["Watcher Ride Bunny"] = {
85160,
},
["Guida Guardiano - Poggiapiedi"] = {
85286,
},
["Evocazione: Portale"] = {
400905,
},
["Cielo"] = {
280528,
281433,
},
["Anima Corrotta"] = {
340786,
},
["Anima Infranta"] = {
1218617,
1218619,
1218620,
},
["Decontaminazione"] = {
86106,
},
["Zona del Crepuscolo"] = {
93553,
},
["Calpestamento Nucleo di Fusione"] = {
86422,
},
["Bagliore Cremisi"] = {
86572,
},
["Missili Cristallini"] = {
86798,
86799,
},
["Energia Selvaggia"] = {
86800,
232017,
232023,
389007,
},
["Campo Repulsivo"] = {
166892,
},
["Difesa Magica"] = {
86817,
},
["Evocazione: Ragnetto"] = {
98895,
},
["Evocazione: Lupoidi"] = {
87223,
87224,
},
["Evocazione: Teschio della Rovina"] = {
87225,
},
["Espulsione Arcana"] = {
87249,
382829,
385958,
1214081,
1223859,
1227631,
1242071,
1242088,
1283395,
},
["All'Ultimo Respiro"] = {
87294,
87295,
},
["Potenza delle Stelle"] = {
202942,
},
["Stella Collassante"] = {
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
["Utilizzo Veicolo Sedile 3 - JSB"] = {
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
["Vento Impetuoso"] = {
235021,
},
["Fuoco Arcano"] = {
88007,
},
["Assalto di Stasi"] = {
88178,
},
["Pugni Infusi d'Arcano"] = {
88204,
},
["Cavalca Zotico"] = {
88277,
},
["Teletrasporto: Tol Barad"] = {
88342,
88344,
},
["Portale: Tol Barad"] = {
88345,
88346,
121860,
121861,
},
["Cura della Natura"] = {
173406,
},
["Teletrasporto: Pinnacolo del Vortice"] = {
408371,
},
["Uldum - Aspira Stelle"] = {
89317,
},
["Raggio Repulsivo Demoniaco"] = {
89348,
},
["Potenziatore Arcano"] = {
89354,
140036,
},
["Smascherato"] = {
89425,
},
["Tiro Caricato"] = {
269099,
269100,
269429,
},
["Viltempesta"] = {
242985,
},
["Esaurito"] = {
369571,
369576,
},
["Risucchio di Potere"] = {
241009,
362205,
},
["Cupola di Furia"] = {
90385,
90932,
},
["Ira Lunare"] = {
90435,
90437,
237632,
282487,
292673,
292700,
1253600,
1253609,
},
["Repulsione Arcana"] = {
90709,
392075,
},
["Lame Brucianti"] = {
1245654,
},
["Magia Migliorata"] = {
91624,
},
["Generatore Energetico Sovraccarico"] = {
91857,
91858,
},
["Scudo dell'Invocatore"] = {
92001,
},
["Svampito"] = {
92002,
},
["Guscio Rinforzato"] = {
1232738,
},
["Detonazione della Vita"] = {
92402,
},
["Bomba Risonante"] = {
92553,
},
["Ricomincia"] = {
243865,
},
["Scoppio Fendente"] = {
329256,
329458,
329459,
335013,
},
["Eclipse Visual (Lunar)"] = {
93431,
},
["Sabbie del Tempo"] = {
1247642,
1247667,
1247668,
1247699,
1254697,
},
["Passaggio sulla Carovana di Sullah"] = {
93649,
},
["Dolore Devastante"] = {
365126,
},
["Catastrofe"] = {
1253769,
1256676,
},
["Utilizzo Veicolo- Missione Barca di Wellson"] = {
94354,
},
["Life Blast [INTERNAL ONLY]"] = {
94471,
},
["Utilizzo Veicolo - Sedile 6"] = {
95240,
},
["Purificazione Arcana"] = {
95393,
241700,
},
["Purificazione Arcana - Impulso di Minaccia"] = {
95394,
},
["Utilizzo Veicolo - Sedile 7"] = {
95396,
},
["Utilizzo Veicolo Vashj'ir ORDA"] = {
95820,
},
["Utilizzo Veicolo CON RESPIRO ACQUATICO"] = {
95830,
},
["Fulmine in Bottiglia"] = {
277660,
},
["Parole di Fuoco"] = {
235008,
},
["Mondo degli Spiriti"] = {
96689,
98861,
},
["Effetto Evocazione: Entrata"] = {
96705,
},
["Vampata Tiki"] = {
96859,
96861,
},
["Fuoco Concentrato"] = {
96882,
97213,
},
["Fuoco Zanzili"] = {
96916,
},
["Fenditura Frantumata"] = {
97320,
},
["Zona Morta"] = {
97170,
97600,
101360,
135147,
137226,
137227,
137228,
137229,
137231,
137232,
159952,
},
["cavalca Coboldo Avido"] = {
97418,
},
["Utilizzo Veicolo - Sedile 2"] = {
97641,
},
["Utilizzo Veicolo - Sedile 3"] = {
97656,
133312,
},
["Nucleo Instabile"] = {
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
["Raggio del Crepuscolo"] = {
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
["Melodia Pacifica"] = {
99109,
},
["Crepuscolo Distorto"] = {
99483,
},
["Vincolo Arcano"] = {
99295,
},
["Frantuma Porta"] = {
99302,
},
["Essenza del Blu"] = {
214653,
},
["Prigione Crepuscolare"] = {
99561,
},
["Eruzione Fusa"] = {
359051,
},
["Riflesso della Luna"] = {
99619,
},
["Magicafiamma"] = {
99807,
134235,
},
["Riflusso Magico"] = {
99819,
},
["Potenza Massima"] = {
207972,
207973,
207974,
207975,
207976,
207977,
},
["Summon Baneling"] = {
100053,
},
["Evocazione: Pozzi Lunari"] = {
100637,
100639,
},
["Evocazione: Vortice"] = {
208554,
},
["Ira di Tarecgosa"] = {
101085,
},
["Seated Reading"] = {
101059,
},
["Codice di Xerrath"] = {
101508,
},
["Chiusura del Portale"] = {
374408,
},
["Riavvolgimento Temporale"] = {
101591,
213220,
244632,
371159,
376208,
376209,
397318,
397319,
397320,
397321,
397322,
397323,
455346,
1219545,
1231066,
},
["Chiaro di Luna Avverso"] = {
101632,
},
["Bomba Distorcente"] = {
101984,
},
["Teletrasporto: Santuario dei Draghi Blu"] = {
102126,
},
["Lancia Lunare"] = {
102149,
102150,
102151,
102152,
},
["Occhi della Divinità"] = {
102181,
102605,
102606,
},
["Sguardo Penetrante di Elune"] = {
102182,
102183,
},
["Dardo Lunare"] = {
102193,
171336,
1261700,
1263137,
},
["Lacrime di Elune"] = {
102241,
102242,
102243,
102244,
},
["Bagliore di Elune"] = {
102258,
102259,
},
["Bestia Distorcente"] = {
102280,
},
["Veicolo cavalcabile del Circolo della Terra"] = {
102322,
},
["Utilizzo Veicolo di Thrall"] = {
102323,
},
["Benedizione dello Stormo di Bronzo"] = {
102364,
412830,
},
["Detonazione Temporale"] = {
102381,
177092,
257645,
393031,
395023,
415773,
418202,
436696,
1240105,
},
["Chiaro di Luna Oscuro"] = {
102414,
474658,
},
["Guida Lunare"] = {
102472,
},
["Teletrasporto: Ingresso"] = {
102564,
213344,
412024,
},
["Soffio Infinito"] = {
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
["Teletrasporto: Santuario dei Draghi di Rubino"] = {
102579,
},
["Elusione della Serpe"] = {
102741,
},
["Maestria della Sveltezza"] = {
102742,
},
["Celerità della Mangusta"] = {
102744,
},
["Dardo di Giada"] = {
103554,
},
["Scorticatura di Giada"] = {
103555,
},
["Detonazione Purificante"] = {
323195,
389443,
454605,
},
["Magicassalto"] = {
143431,
145563,
},
["Teletrasporto: Santuario dei Draghi Neri"] = {
103868,
},
["Acque dell'Eternità"] = {
103952,
103954,
},
["Tiro Lunare"] = {
104214,
104313,
104688,
423924,
},
["Lancio Stella"] = {
137139,
},
["Inizializzazione"] = {
207821,
},
["Rovesciamento di Giada"] = {
104681,
},
["Teletrasporto: Santuario dei Draghi di Smeraldo"] = {
104761,
},
["Teletrasporto: Santuario dei Draghi di Bronzo"] = {
104764,
},
["Arco del Magicassalto"] = {
104822,
105523,
105524,
},
["Sbarramento di Missili Arcani"] = {
105066,
105068,
},
["Mano di Elune"] = {
109546,
},
["Minaccia Spia Scoperta"] = {
105169,
},
["Scuotimento Visuale - Piccola"] = {
105196,
},
["Sfera Arcana Periodica (Passivo)"] = {
105217,
},
["Lazo del Fattore"] = {
105402,
},
["Missione - Teletrasporto: Caverne del Tempo (LFD Compatible)"] = {
105394,
},
["Stato Zen"] = {
105501,
},
["Tempo Rubato"] = {
377510,
377511,
392663,
406543,
},
["Zona Temporale"] = {
376333,
455344,
},
["Presenza di Nozdormu"] = {
411076,
411079,
},
["Sorgente della Magia"] = {
105903,
106048,
106050,
109346,
109347,
369459,
372571,
372581,
1289630,
},
["Ultraxion Normal Realm Cosmetic Cancel"] = {
105928,
},
["Ultraxion Normal Realm Cosmetic"] = {
105929,
},
["Presenza di Kalecgos"] = {
106026,
106029,
},
["Plasmamagia"] = {
106039,
106040,
106043,
},
["Teleport All - To Gunship"] = {
106051,
},
["Teleport Single - To Deathwing's Back"] = {
106054,
},
["Teleport All - To Maelstrom"] = {
106058,
110758,
},
["Teleport All - To Wyrmrest Base"] = {
106092,
},
["Teleport All - To Wrymrest Summit"] = {
106093,
},
["Teleport Single - To Eye of Eternity"] = {
106094,
},
["Seme del Dubbio"] = {
324001,
},
["Oscurità Minacciosa"] = {
277578,
277580,
},
["Gancio"] = {
106561,
},
["Scoppio Bolla"] = {
411643,
},
["Allucinazione del Dubbio"] = {
106937,
},
["Corsa Radente"] = {
360391,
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
["Teleport Players - Azshara's Palace"] = {
107690,
},
["Teleport Players - Well of Eternity"] = {
107691,
109885,
},
["Annientamento Arcano"] = {
107865,
234728,
245263,
1228215,
1228216,
1228217,
1228218,
1232775,
},
["Teleport Players - Courtyard Entrance"] = {
107934,
},
["Teleport Players - Azshara's Overlook"] = {
107979,
},
["Scova Debolezze"] = {
107988,
109742,
109744,
},
["Vilscarica"] = {
1253497,
},
["Teleport Single - To Wyrmrest Base"] = {
108202,
},
["Teleport Single - To Gunship"] = {
108263,
},
["Teleport Single - To Maelstrom"] = {
108449,
110658,
},
["Disperazione"] = {
202866,
},
["Teleport to PTR Encounter"] = {
108498,
108500,
},
["Alterazione Temporale"] = {
108978,
110909,
127140,
342245,
342246,
342247,
348245,
},
["Tiro Vincolante"] = {
117526,
117553,
},
["Rumore del Motore"] = {
109654,
},
["Dummy Esplosione"] = {
109738,
},
["Teleport Single - To Wyrmrest Summit"] = {
109835,
},
["Arma Infusa d'Arcano"] = {
109886,
},
["Cosmetic Visione dell'Assassino"] = {
109936,
109937,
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
["Viaggio nel Tempo"] = {
228447,
},
["Bordata"] = {
268246,
268260,
288211,
288212,
288218,
290881,
1239486,
1239488,
},
["Portale: Massiccio del Kun-Lai"] = {
111194,
},
["Rinascita Guardiano"] = {
111242,
},
["Tormento dell'Anima"] = {
1253703,
},
["Rituale di Purificazione"] = {
111690,
},
["Apparizioni"] = {
112060,
},
["Sbarramento dello Spirito"] = {
125622,
},
["Presenza Minacciosa"] = {
328205,
},
["Globo del Potere"] = {
141681,
},
["Cella Arcana"] = {
113119,
},
["Ancestral Brewmaster Cosmetic"] = {
113124,
114955,
},
["Dissipazione"] = {
209360,
214369,
227379,
232896,
233167,
1286963,
},
["Mente Accelerata"] = {
113682,
},
["Turbinio dell'Illusione"] = {
113775,
},
["Scoppio Lampo"] = {
113866,
},
["Rapidità Fantasmagorica"] = {
114061,
114062,
},
["Cavalca Yak"] = {
114065,
114793,
},
["Studio"] = {
114159,
},
["Utilizzo Veicolo Sedile 1"] = {
114186,
},
["Energia Pura"] = {
126973,
},
["Attack Power Buff"] = {
114716,
},
["Beneficio della Potenza Magica"] = {
114717,
},
["Tempesta Fatua"] = {
114923,
114954,
114956,
},
["Cavalca Raigonn"] = {
115022,
115023,
115085,
},
["Sparkles Visual"] = {
115088,
},
["Sfera della Paura (Passivo)"] = {
115187,
},
["Spawn Visual"] = {
202679,
},
["Guardia"] = {
1253255,
1328705,
},
["Vampa di Mana"] = {
115394,
218449,
},
["Fanny"] = {
115605,
},
["Auntie Stormstout Cosmetic"] = {
115618,
},
["Vildardo"] = {
240921,
1242355,
},
["Barriera Nullificatrice"] = {
115811,
115817,
115856,
120472,
163134,
},
["Sovraccarico di Cobalto"] = {
115840,
},
["Crescita Eccessiva"] = {
359945,
},
["Trapasso"] = {
116260,
216094,
216108,
},
["Cobalto Vivente"] = {
116199,
},
["Esplosione Mina di Cobalto"] = {
116281,
},
["Angoscia"] = {
202443,
202446,
},
["Velocità Arcana"] = {
116365,
116939,
},
["Condotto Energetico"] = {
116661,
},
["Cascata d'Energia"] = {
119722,
},
["Scudo Aspirante"] = {
117716,
},
["Massa Critica"] = {
201668,
},
["Vincolo del Dubbio"] = {
131498,
},
["Frammento di Cristallo di Giada"] = {
117702,
},
["Flusso della Stabilità"] = {
117912,
},
["Annientamento Totale"] = {
117914,
129711,
132232,
},
["Energia Arcuata"] = {
117944,
117945,
1221483,
1221484,
},
["Circuito Chiuso"] = {
117949,
},
["Soffio Celestiale"] = {
117960,
124947,
},
["Gioco di Prestigio"] = {
295108,
},
["Rovesciamento: Risonanza Arcana"] = {
118194,
},
["Energie Radianti"] = {
118313,
122741,
},
["Scudo dei Mogu"] = {
121242,
},
["Fuga dalle Grinfie"] = {
118400,
},
["Dardo Spirituale"] = {
136509,
151253,
},
["Doppio Colpo"] = {
325232,
},
["Vilmeteora"] = {
187121,
1322286,
1322288,
1322290,
},
["Giant Cave Bat Cosmetic"] = {
119319,
},
["Assedio"] = {
333176,
1227331,
1227384,
1227472,
},
["Concentrazione Potenza"] = {
304951,
},
["Bengala degli Shandaren"] = {
119432,
},
["Rabbia Infinita"] = {
347519,
},
["Scudo Protettivo"] = {
119661,
219060,
225389,
225391,
},
["Detonazione Instabile"] = {
1240199,
1263816,
},
["Lama Dentellata"] = {
390155,
},
["Teletrasporto: Dalaran - Antica"] = {
121848,
221237,
228508,
},
["Sbarramento"] = {
173300,
},
["Trappola Respingente"] = {
137744,
},
["Lancio di Lame"] = {
1295048,
1295060,
},
["Amplificazione"] = {
236628,
},
["Cascata"] = {
277190,
277191,
277197,
},
["Lama d'Ombra"] = {
277524,
},
["Raffica di Cannone"] = {
257540,
257583,
257585,
280673,
280674,
280679,
},
["Scorbuto"] = {
141962,
},
["Segmenti Mortali"] = {
140833,
},
["Smaterializzazione"] = {
461456,
461498,
1239327,
},
["Alacrità dei Raminghi della Sapienza"] = {
122714,
},
["Portale: Guarnigione degli Shandaren"] = {
122717,
138818,
},
["Portale: Shan'ze Dao"] = {
122726,
},
["Salvaguardia"] = {
1251390,
1251392,
1285978,
},
["Tempesta Celestiale"] = {
138637,
1234752,
},
["Cielo Notturno"] = {
123318,
},
["Utilizzo Veicolo (Gamba Anteriore Destra)"] = {
123430,
},
["Utilizzo Veicolo (Gamba Anteriore Sinistra)"] = {
123431,
},
["Utilizzo Veicolo (Gamba Posteriore Sinistra)"] = {
123432,
},
["Utilizzo Veicolo (Gamba Posteriore Destra)"] = {
123433,
},
["Prova"] = {
123456,
235657,
},
["Eco"] = {
384092,
364343,
364446,
},
["Dardo del Fervore"] = {
125011,
211012,
},
["Dono d'Ambra"] = {
125021,
},
["Impulso"] = {
194880,
214893,
215263,
357243,
357253,
357254,
},
["Ordinanza di Dispersione"] = {
125274,
},
["Segnalatore d'Ambra"] = {
125502,
},
["Decadenza Arcana"] = {
125645,
},
["The Mariner's Revenge"] = {
125750,
},
["Predazione"] = {
126476,
},
["Pagine Scombinate dal Vento"] = {
126483,
},
["Bilanciamento"] = {
126513,
},
["Evocazione: Pietra dell'Elmion Arcano"] = {
161986,
},
["Alacrità"] = {
1231608,
},
["Sputo Velenoso"] = {
277201,
},
["Teleport (DNT)"] = {
371236,
372178,
373674,
411438,
418635,
438699,
},
["Magia Recuperata"] = {
126936,
126940,
},
["Tocco di Nalak'sha"] = {
126966,
},
["Attacchi di Dolore"] = {
127262,
},
["Magia Trafugata"] = {
127281,
},
["Vigore Inarrestabile"] = {
127299,
},
["Anomalia Catastrofica"] = {
127341,
132256,
},
["Tentacoli Ghermitori d'Energia"] = {
127362,
},
["Breccia"] = {
203952,
203954,
},
["Antica Magia"] = {
127466,
},
["Fato Condiviso"] = {
387471,
},
["Ancestral Brewmaster Cosmetic (Male Pandaren)"] = {
127600,
},
["Deterioramento"] = {
145999,
1226272,
},
["Reazione Violenta"] = {
403845,
},
["Teletrasporto: Tempio della Serpe di Giada"] = {
396132,
},
["Trivella Arcana"] = {
412455,
412457,
412461,
},
["Arcangelo Oscuro"] = {
1250898,
1251080,
1251331,
1251343,
1263266,
1276051,
1276052,
},
["Frantumazione Massiccia"] = {
1230144,
1231195,
1242095,
1242097,
},
["Trappola Runica"] = {
139798,
},
["Add Counter"] = {
130090,
},
["Remove Add Counter"] = {
130094,
},
["Portale: Dolcemiele"] = {
130696,
},
["Portale: Pan'don"] = {
130702,
},
["Pioggia di Meteore"] = {
214553,
214560,
214561,
214564,
214565,
1264126,
1264129,
},
["Sradicamento"] = {
1225826,
1225827,
1226033,
1239524,
1245726,
1279200,
},
["Sentiero della Serpe di Giada"] = {
131204,
},
["Sentiero del Birrificio"] = {
131205,
},
["Sentiero degli Shandaren"] = {
131206,
},
["Sentiero dell'Imperatore dei Mogu"] = {
131222,
},
["Sentiero del Sole Calante"] = {
131225,
},
["Sentiero dello Yak Nero"] = {
131228,
},
["Sentiero della Mitra Scarlatta"] = {
131229,
},
["Sentiero della Lama Scarlatta"] = {
131231,
},
["Sentiero del Negromante"] = {
131232,
},
["Sentiero dello Sfidante"] = {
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
["Jump To Wall"] = {
131496,
},
["Jump To Wal"] = {
131497,
},
["Intensità Arcana"] = {
375618,
},
["Grazia del Vento"] = {
414607,
414609,
414610,
414614,
414615,
},
["Scompigliati"] = {
132019,
},
["Energie Destabilizzanti"] = {
132222,
},
["Annientamento"] = {
132275,
201427,
201428,
207631,
227518,
231257,
340807,
},
["Portale: Vallata dell'Eterna Primavera"] = {
132620,
132622,
132624,
132626,
},
["Teletrasporto: Vallata dell'Eterna Primavera"] = {
132621,
132627,
},
["Furia Bonus"] = {
138995,
},
["Tempo di Recupero Bonus"] = {
132953,
134001,
138997,
138998,
},
["Velocità Bonus"] = {
132959,
},
["Armatura Bonus"] = {
132960,
138852,
138861,
},
["Zot!"] = {
133038,
},
["Trappola di Stasi"] = {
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
["Modalità di Fuoco"] = {
133059,
},
["Legame Vitale Improvvisato"] = {
133304,
},
["In Trappola"] = {
346027,
},
["Raggio Demolitore Fotoplasmico"] = {
133357,
133361,
},
["Ricombinatore Megafantastico"] = {
133362,
},
["Potere Travolgente"] = {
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
["Potere dei Mogu"] = {
138013,
138017,
},
["Perizia Acuta"] = {
133630,
},
["Raggio Disintegratore"] = {
1236979,
},
["Cavalcata della Tempesta"] = {
134048,
},
["Selvaggia"] = {
137753,
},
["Miniera di Mana dei Predatori del Sole"] = {
134181,
},
["Fenditura dell'Anima"] = {
134208,
},
["Death Beam Visual"] = {
134238,
136217,
},
["Lama Runica"] = {
1244907,
},
["Stridio"] = {
166772,
166773,
166945,
176730,
},
["Creazione Sentinella"] = {
352660,
},
["Lucidità"] = {
1216178,
},
["Irritazione Oculare"] = {
134755,
140502,
196306,
},
["Via da Me!"] = {
134772,
},
["Test"] = {
182000,
258652,
},
["Campo Temporale: Lento"] = {
134858,
},
["Teletrasporto: Luogo di Bort"] = {
134917,
},
["Urto Sismico"] = {
365961,
},
["Fragore del Tuono"] = {
358637,
},
["Zona Morta: Sinistra"] = {
135199,
},
["Tiro Incantato"] = {
135220,
138781,
},
["Zona Morta: Destra"] = {
135223,
},
["Zona Morta: Dietro"] = {
135225,
159723,
},
["Colpo d'Ariete"] = {
135271,
},
["Zona Morta: Davanti"] = {
135361,
},
["Alito Cattivo"] = {
253679,
},
["Corpo Riforgiato"] = {
135529,
},
["Anima Riforgiata"] = {
135531,
},
["Mente Riforgiata"] = {
135532,
},
["Inevitabilità"] = {
253021,
},
["Vista Arcana"] = {
227080,
},
["Cautela"] = {
136102,
},
["Detonazione dello Spirito"] = {
136486,
},
["Distorsione dello Spirito"] = {
136506,
140433,
},
["Raffica Cosmica"] = {
136752,
1263393,
1263632,
},
["Morte del Colosso Divino"] = {
136755,
},
["Ammaliamento Urlacieli"] = {
136810,
},
["Esplosione di Melma"] = {
193938,
},
["Sprofondato"] = {
204195,
},
["Spostamento d'Anima"] = {
136947,
},
["Stella Dirompente"] = {
137129,
408310,
468981,
},
["Sentinella"] = {
450387,
},
["Dardo Caricato"] = {
220597,
368294,
},
["Tempus Repit"] = {
137590,
},
["Sovraccarico!"] = {
213896,
},
["Sputo Arcano"] = {
137743,
1241596,
},
["Logorio Magico"] = {
137746,
},
["Esplosione Concentrata"] = {
204468,
204471,
204483,
209932,
},
["Trappola della Palla di Fuoco"] = {
138001,
},
["Annulla Magia"] = {
138004,
176476,
},
["Rimozione Trappola"] = {
138005,
},
["Teletrasporto: Isola del Tuono"] = {
138021,
138023,
},
["Active Tile"] = {
138076,
},
["Anima Instabile"] = {
201521,
},
["Vertex Color Gray (100%)"] = {
138394,
},
["Scambio di Materia"] = {
138609,
138613,
138615,
138618,
},
["Vigoroso"] = {
1249169,
},
["Anvil Click Dummy"] = {
138805,
},
["Alito di Vilfiamma"] = {
1216512,
},
["Teletrasporto: Guarnigione degli Shandaren"] = {
138815,
},
["Eruzione Tonante"] = {
138834,
},
["Individuato!"] = {
401087,
1277033,
},
["Strike Anvil Cosmetic"] = {
138875,
},
["Dardo di Rovina"] = {
179101,
},
["Pugnali Mentali"] = {
139107,
},
["Rioriginazione"] = {
139117,
139120,
139121,
},
["Mente Lesta"] = {
139133,
},
["Piccone del Reliquiario"] = {
139267,
},
["Campo di Forza"] = {
360403,
360404,
367354,
367356,
},
["Sguardo Furtivo"] = {
139327,
},
["Portale: Terrazza Violacea"] = {
139429,
},
["Portale: Promontorio Albafurente"] = {
139434,
},
["Tempesta di Meteore"] = {
139443,
139447,
},
["Teletrasporto: Za'tual"] = {
139553,
139984,
},
["Teletrasporto: Freccia Marina"] = {
139554,
},
["Teletrasporto: Corte delle Ossa"] = {
139556,
139987,
},
["Teletrasporto: Sperone Cremisi"] = {
139557,
},
["Attrazione della Tempesta"] = {
139683,
139923,
},
["Scudo Missile"] = {
139718,
},
["Urto Arcano"] = {
139724,
139862,
139863,
139864,
139887,
139898,
167279,
},
["Rabbia di Megaera"] = {
139820,
139821,
},
["Energia Latente"] = {
1239675,
},
["Assalto Cosmico"] = {
139791,
364902,
},
["Teleport All to Depths"] = {
139852,
},
["Bersaglio: Scambio di Materia"] = {
139919,
},
["Oscurità Opprimente"] = {
139964,
},
["Evocazione: Sha Prosciugante"] = {
139990,
},
["Raggio Carico"] = {
140018,
},
["Activate All Anvils"] = {
140027,
},
["Arcane Amplifier Visual"] = {
140028,
},
["Potenziatore Arcano Malfunzionante"] = {
140039,
140045,
},
["Teletrasporto: Landa Putrida"] = {
140099,
140756,
},
["Attivazione Incudine Casuale"] = {
140111,
},
["Aculeo Fatuo"] = {
140178,
203593,
211476,
246091,
246092,
},
["Bridge Event"] = {
140186,
},
["Attivazione Incudine Vicina"] = {
140343,
},
["Sfregio Lunare"] = {
140346,
},
["Deactivate All Anvils"] = {
140350,
140545,
},
["Cessazione"] = {
140513,
},
["Cease Teleport"] = {
140512,
},
["Veleno Incantato"] = {
140541,
223101,
},
["Bagliore dei Titani"] = {
140748,
140750,
},
["Ritorno"] = {
361227,
366150,
369500,
461526,
1262257,
},
["Bonus Vaso"] = {
141163,
},
["Bonus Libro"] = {
141166,
},
["Bonus Pergamena"] = {
141169,
},
["Cassa di Manufatti"] = {
141194,
},
["Artifact Pickup - Normal (Visual Only)"] = {
141227,
},
["Lancio Carta"] = {
262894,
},
["Artifact Pickup - Combo Bonus (Visual Only)"] = {
141289,
},
["Globo della Guarigione"] = {
141688,
},
["Doppio Uno"] = {
141967,
},
["Cursed Pirate Visuals"] = {
142114,
},
["Utilizzo Altalena Basculante"] = {
142347,
},
["Raggio di Stasi"] = {
356031,
},
["Fuoco Infernale Abissale"] = {
143325,
},
["Spiedo Rovente"] = {
143429,
},
["Traslazione Instabile"] = {
243245,
385082,
395730,
},
["Replicazione"] = {
160324,
160341,
178406,
178407,
372425,
372426,
372429,
},
["Across the Dunes: Taxi - Begin Ride"] = {
144022,
},
["Frantumazione Cristalli"] = {
385906,
},
["Cure Calcolate"] = {
144111,
149553,
},
["Rimbalzo"] = {
230672,
},
["Esplosione Torretta"] = {
1223179,
},
["Imprigionamento"] = {
1233620,
1234547,
},
["Lacrime di Zannastrale"] = {
144579,
},
["Maledizione di Zannastrale"] = {
144590,
},
["Zanne della Luna"] = {
144700,
},
["Potere Crescente"] = {
1238266,
},
["Zannastrale"] = {
213645,
},
["Magia Proibita"] = {
145230,
145240,
},
["Campo Temporale: Veloce"] = {
145293,
},
["Assoluzione"] = {
341079,
342508,
},
["Dono di Exurotus"] = {
145342,
},
["Armatura Magica"] = {
145442,
164309,
183079,
},
["Runa Mogu del Potere"] = {
145458,
255476,
},
["Supremazia"] = {
431654,
431657,
},
["Tempesta dell'Avanguardia"] = {
145767,
145771,
},
["Mente Aperta"] = {
146046,
1243557,
},
["Morso di Yu'lon"] = {
146218,
},
["Crudeltà"] = {
146293,
},
["Maestria Celestiale"] = {
146312,
},
["Impaziente"] = {
146497,
},
["Lama del Vuoto"] = {
1245414,
},
["Fenditura Collassante"] = {
210688,
210750,
},
["Mod Damage Done 100%"] = {
147617,
},
["Visioni Stravaganti"] = {
148897,
},
["Potere Tossico"] = {
148906,
},
["Marchio della Salvezza"] = {
148908,
},
["Marchiato"] = {
156225,
},
["Occultato"] = {
149843,
},
["Camera Shake - Huge"] = {
150209,
166769,
},
["Dardo Illusorio"] = {
373932,
433029,
},
["Grandine di Caos"] = {
150441,
},
["Salto Temporale"] = {
385384,
404977,
},
["Frammento del Vuoto"] = {
150749,
151075,
151077,
},
["Raggio del Vuoto"] = {
473728,
1213649,
1214595,
1242157,
1249001,
},
["Contusione Massiccia"] = {
365870,
},
["Ascia Spirituale"] = {
151312,
151323,
},
["Campo di Soppressione"] = {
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
["Teletrasporto: Miniere dei Magliorosso"] = {
169762,
},
["Luce Curativa"] = {
152453,
},
["Magnetovuoto"] = {
152752,
},
["Cavalcatura Legata"] = {
152936,
152957,
},
["Degno"] = {
355794,
},
["Zona Arcana"] = {
153199,
},
["Tremore"] = {
1287402,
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
["Ride Black Iron Cannon Base"] = {
154071,
},
["Raggio"] = {
173303,
173304,
221153,
},
["Furia Radiosa"] = {
299093,
},
["Cavalca Zoccoloduro"] = {
154389,
},
["Cavalca Madre dei Cinghiali"] = {
154465,
},
["Energizzazione Periodica"] = {
1233969,
},
["Biospore"] = {
154611,
},
["Martello del Custode"] = {
154773,
154775,
154852,
},
["Mietitura"] = {
345447,
364319,
1223840,
1225823,
1226019,
1261679,
},
["Armamento"] = {
348524,
},
["Bersaglio Veicolo"] = {
155702,
},
["Pensieri Fluenti"] = {
156150,
},
["Individuazione Bestia"] = {
156190,
},
["Ira Arcana"] = {
156234,
156238,
156239,
302270,
},
["Risonanza Distruttiva"] = {
156673,
159200,
174106,
174116,
},
["Evocazione: Aberrazione Arcana"] = {
156471,
},
["Stella Oscura"] = {
1225452,
},
["Cavalca Gigante Pallido"] = {
156540,
},
["Inondazione"] = {
156802,
224321,
224323,
422815,
422821,
},
["Tocco del Caos"] = {
156967,
156968,
169028,
174754,
},
["Fortificazione"] = {
209033,
},
["Rottura Sigillo"] = {
368948,
},
["Ondata del Caos"] = {
157002,
177288,
177289,
},
["Presa del Vuoto"] = {
1250055,
},
["Guscio del Vuoto"] = {
445262,
},
["Scarica Caotica"] = {
157240,
289393,
290358,
407399,
1214959,
},
["Riverberi"] = {
431615,
},
["Pietra Runica Risvegliata"] = {
157278,
158025,
},
["Nova Arcana"] = {
157316,
157327,
157349,
157353,
203090,
203139,
},
["Nova Arcana: Replicazione"] = {
157357,
164240,
178416,
},
["Dardi Arcani"] = {
157505,
157506,
157507,
157508,
169614,
169615,
271694,
},
["Dominio della Terra"] = {
157548,
},
["Apparizione"] = {
261373,
261374,
},
["Attivazione Runa della Dislocazione"] = {
157819,
},
["Guarigione di Ango'rosh"] = {
157864,
157865,
},
["Teletrasporto: Auchindoun"] = {
169764,
},
["Ride Beastbreaker"] = {
158184,
},
["Codardo"] = {
158263,
194958,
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
["Dissoluzione Temporale"] = {
404141,
405478,
405696,
},
["Lampo Accecante"] = {
324205,
364905,
},
["Esplosione Cristallina"] = {
158444,
172077,
172108,
172109,
243689,
432364,
},
["Legame"] = {
158619,
},
["Dissipazione Arcana"] = {
1236627,
},
["Globo del Caos"] = {
158648,
},
["Entità Collassante"] = {
158703,
158705,
},
["Entropia"] = {
1261684,
},
["Groviglio d'Ombra"] = {
159145,
},
["Ciclone Arcano"] = {
159163,
167004,
},
["Disvelamento"] = {
435028,
1264378,
1264379,
},
["Assalto Accelerato"] = {
159515,
},
["Ondate di Fuoco"] = {
221235,
249403,
},
["Sentiero dei Magliorosso"] = {
159895,
},
["Sentiero della Prua di Ferro"] = {
159896,
},
["Sentiero del Vigilante"] = {
159897,
},
["Sentiero dei Cieli"] = {
159898,
},
["Sentiero della Luna Crescente"] = {
159899,
},
["Sentiero del Treno Oscuro"] = {
159900,
},
["Sentiero del Verdeggiante"] = {
159901,
},
["Sentiero del Massiccio Ardente"] = {
159902,
},
["Campagna del Signore della Guerra"] = {
159907,
159908,
159909,
159910,
159911,
159912,
159913,
159914,
},
["Soffio Cristallino"] = {
215450,
},
["Slancio della Faglia"] = {
160230,
160234,
},
["Dislocazione Oculare"] = {
160252,
160258,
},
["Potere della Faglia"] = {
160267,
},
["Pulsazione d'Effetto"] = {
160367,
178418,
},
["Larry Test Polymorph Ancient"] = {
160396,
},
["Venti Fatui"] = {
160452,
277055,
381585,
},
["Larry Test Polymorph Portal"] = {
160660,
},
["Energia Caustica"] = {
161242,
},
["Corrosione Rapida"] = {
160818,
},
["Altoforno"] = {
177056,
},
["Avvistatore Arcano"] = {
193933,
382102,
},
["Fessura Arcana"] = {
161096,
388537,
388545,
388546,
388653,
454314,
},
["Aspirazione Arcana"] = {
224934,
227073,
1228100,
1228103,
1231540,
1231543,
1269151,
1269162,
},
["Marchio della Nullificazione"] = {
161252,
172886,
},
["Sterminio"] = {
196142,
203649,
},
["Luce della Verità"] = {
335059,
},
["Energia Traboccante"] = {
161574,
161576,
161612,
163471,
173029,
},
["Glowy (Red)"] = {
161646,
},
["Portale"] = {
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
1235241,
},
["Riposizionamento"] = {
351057,
},
["Espulsione Magia: Arcano"] = {
162186,
162397,
162398,
},
["Annientamento Astrale"] = {
162599,
},
["Purezza Lunare"] = {
282773,
282774,
},
["Granulo della Montagna"] = {
176974,
},
["No'losh Spawn Cosmetics"] = {
162677,
},
["Arcano Selvaggio"] = {
162679,
162686,
162688,
},
["Infusione Arma"] = {
327332,
327403,
327404,
327655,
327660,
327662,
},
["Frammento Arcano"] = {
163359,
163360,
163365,
163382,
166192,
166194,
166195,
166196,
},
["Volatilità Arcana"] = {
163372,
163374,
163378,
166199,
166200,
166201,
166202,
},
["Potere Dominante"] = {
163472,
},
["Potere della Resa"] = {
163517,
},
["Teletrasporto dell'Alleanza"] = {
163627,
},
["Prisma"] = {
163686,
},
["Polvere Brillante"] = {
163706,
},
["Tiro Brillante"] = {
163710,
},
["Ira Arcana: Dislocazione"] = {
163988,
},
["Ira Arcana: Fortificazione"] = {
163989,
},
["Ira Arcana: Replicazione"] = {
163990,
},
["Marchiato: Dislocazione"] = {
164004,
},
["Marchiato: Fortificazione"] = {
164005,
},
["Marchiato: Replicazione"] = {
164006,
},
["Stordito"] = {
1245280,
},
["Marchio del Caos: Dislocazione"] = {
164176,
},
["Marchio del Caos: Fortificazione"] = {
164178,
},
["Marchio del Caos: Replicazione"] = {
164191,
},
["Manto Illusorio"] = {
164226,
},
["Nova Arcana: Dislocazione"] = {
164232,
},
["Nova Arcana: Fortificazione"] = {
164235,
},
["Evocazione: Aberrazione Arcana Dislocata"] = {
164299,
},
["Evocazione: Aberrazione Arcana Fortificata"] = {
164301,
},
["Evocazione: Aberrazione Arcana Replicata"] = {
164303,
},
["Collapse Portal Force Cast"] = {
164555,
},
["Disintegrazione Elettromagnetica"] = {
164594,
164596,
},
["Vilassalto"] = {
239276,
},
["Dardo Vile"] = {
206966,
},
["Anomalia Arcana"] = {
165414,
1225330,
1225332,
1225563,
1225586,
},
["Larry Test Polymorph Turret"] = {
165444,
},
["Egida Arcana"] = {
165667,
214089,
},
["Terreno Instabile"] = {
211750,
},
["Bagliore del Vuoto"] = {
434211,
},
["Ride Vehicle (garrison toy)"] = {
166052,
},
["Irradiazione Accecante"] = {
166138,
},
["Bombardamento Arcano"] = {
166397,
166398,
166399,
166404,
197797,
200248,
216349,
216350,
216351,
219536,
235833,
236704,
241069,
384581,
424953,
458433,
472723,
472734,
},
["Evoluzione Parassita: Arcano"] = {
166469,
},
["Affinità Arcana"] = {
166477,
166871,
173213,
173214,
173215,
429540,
},
["Fenditura Demoniaca"] = {
214631,
},
["Bocciolo Arcano"] = {
166751,
},
["Assalto Selvaggio"] = {
277593,
},
["Torrente Fatuo"] = {
166797,
},
["Demone Interiore"] = {
390137,
},
["Instabilità Arcana"] = {
166872,
},
["Psicoraggio"] = {
167286,
},
["Lama dell'Esarca"] = {
166978,
},
["Separazione"] = {
1235554,
},
["Schianto Arcano"] = {
167186,
387067,
422813,
},
["Ferita Arcana"] = {
167200,
225857,
},
["Ride Ravager Broodmother"] = {
167307,
},
["Passive Uber DoT"] = {
167347,
},
["Interazione Cristallo del Vuoto"] = {
167462,
},
["Ferrato"] = {
167513,
167515,
167524,
},
["Assalto Risonante"] = {
167616,
204159,
204170,
},
["Missile Arcano"] = {
167669,
},
["Trascinamento alla Catena"] = {
167882,
},
["Muro Arcano"] = {
168089,
168098,
168099,
},
["Quest - Mage Portal Explosion Part 2"] = {
168529,
},
["Forza Distruttiva"] = {
168770,
175061,
},
["Portale: Scudo del Vento"] = {
168900,
176246,
176247,
},
["Larry Test Polymorph Saberon"] = {
168949,
},
["Prigione del Tempo"] = {
169235,
},
["Geode del Potere"] = {
169281,
172062,
},
["Portale: Lancia da Guerra"] = {
169294,
176243,
176244,
},
["Vilaculeo"] = {
1242909,
1242997,
1250630,
},
["Esplosione Spezzassedio"] = {
288372,
288374,
288379,
288380,
},
["Divora Essenza"] = {
198251,
},
["Teletrasporto: Darsena di Ferro"] = {
169763,
},
["Teletrasporto: Vetta dei Cieli"] = {
169765,
},
["Teletrasporto: Treno Frecciacupa"] = {
169766,
},
["Teletrasporto: Avamposto in Rovina"] = {
169767,
},
["Teletrasporto: Necropoli dei Torvaluna"] = {
169768,
396131,
},
["Teletrasporto: Bastioni di Roccianera Superiori"] = {
169769,
},
["Teletrasporto: Altomaglio"] = {
169770,
},
["Teletrasporto: Fonderia dei Roccianera"] = {
169771,
},
["Dardo Arcano di Oru'kai"] = {
170212,
},
["Aura del Tempo di Oru'kai"] = {
170213,
},
["Disertore di Mascotte"] = {
170616,
},
["Globo del Vuoto"] = {
1236786,
},
["Fiammata Fatua Ardente"] = {
171030,
},
["Prigione Arcana"] = {
171368,
171369,
171370,
174850,
179809,
238318,
238320,
238321,
238322,
238323,
},
["Soffio di Amaukwa"] = {
171592,
},
["Lettura"] = {
215272,
215278,
},
["Costume da Melma"] = {
172003,
},
["Costume da Ghoul"] = {
172008,
},
["Costume da Abominio"] = {
172010,
},
["Costume da Geist"] = {
172015,
},
["Costume da Ragno"] = {
172020,
},
["Raffica di Mana"] = {
172111,
172112,
},
["Utilizzo Rylakinatore Foscamarea-3000"] = {
172326,
},
["Venti Furiosi"] = {
221204,
},
["Utilizzo Controlli del Cannone"] = {
172340,
},
["Sterilizzazione"] = {
208501,
214583,
},
["Utilizzo Pirostella"] = {
283274,
},
["Portale: Talador"] = {
173163,
},
["Zap!"] = {
247424,
},
["Scarica Instabile"] = {
277511,
1285388,
1285446,
},
["Terreno Carico"] = {
368476,
368715,
},
["Falciata Selvaggia"] = {
240547,
409128,
},
["Caduta Anello"] = {
173500,
174144,
},
["Pioggia di Vilfuoco"] = {
1215200,
},
["Allineamento Celeste"] = {
194223,
383410,
390381,
},
["Marchio della Sentinella"] = {
173641,
},
["ROLKOR SPACCA"] = {
173834,
},
["Potenziato"] = {
377024,
},
["Cristallo Runico: Arcano"] = {
173948,
173955,
},
["Cristallo Runico: Anima"] = {
173989,
},
["Cristallo Runico: Esplosione Arcana"] = {
174019,
},
["Aura di Dominazione"] = {
174128,
},
["Vilnova"] = {
474240,
},
["Fonte Fatua"] = {
174434,
174437,
},
["Transcendence Teleport Visual Only"] = {
174542,
},
["Danni da Arcano"] = {
174576,
},
["Evocazione Arma Ectoplasmica"] = {
174608,
},
["Sfere Arcane"] = {
174755,
174756,
},
["Artiglio Nero di Sethe"] = {
174822,
},
["Collana di Denti di Garn"] = {
174823,
},
["Tempesta Instabile"] = {
174976,
174981,
},
["Arma Incantata"] = {
175007,
},
["Lacerazione Arcana"] = {
175270,
},
["Soppressione Arcuata"] = {
175279,
},
["Luce Guida"] = {
294219,
},
["Guarigione Arcana"] = {
175535,
},
["Spenta!"] = {
175602,
},
["Freccia Arcana"] = {
175641,
399033,
417699,
},
["Runa della Disintegrazione"] = {
175648,
175654,
1236711,
},
["Runa della Decadenza"] = {
175899,
},
["Assalto Triplo"] = {
413487,
413489,
},
["Spezzavolontà"] = {
1264367,
},
["Sabbie Pungenti"] = {
176119,
176461,
177462,
},
["Teletrasporto: Lancia da Guerra"] = {
176242,
},
["Teletrasporto: Scudo del Vento"] = {
176248,
},
["Fine del Tempo"] = {
176439,
},
["Inezia Temporale"] = {
176459,
},
["Fremito del Tempo"] = {
176464,
},
["Supernova Arcana"] = {
176642,
},
["Attrazione Fatua"] = {
176646,
176647,
176684,
},
["Campo Energetico"] = {
176778,
},
["Campo di Pena"] = {
176784,
},
["Portale: Ashran"] = {
176792,
},
["Follia di Frizzabum"] = {
176903,
},
["Ciondolo Bajheric"] = {
176912,
},
["Ibisco Spinoso Semprefiorente"] = {
176914,
},
["Rompicapo Perpetuo di Pajeet-Nov"] = {
176917,
},
["Statua di Elekk di Bronzo"] = {
176928,
},
["Zanna Formidabile"] = {
176935,
},
["Reliquia di Sangue Formidabile"] = {
176937,
},
["Giara del Destino Formidabile"] = {
176939,
},
["Globo della Putrescenza Formidabile"] = {
176941,
},
["Incensiere della Fede Formidabile"] = {
176943,
},
["Fungo Vivente Immacolato"] = {
176978,
},
["Cuore della Furia"] = {
176980,
},
["Idolo di Cuordipietra"] = {
176982,
},
["Medaglione dello Scagnozzo Roccianera"] = {
176984,
},
["Trofeo Spina di Drago Carnosa"] = {
177035,
},
["Fato Equilibrato"] = {
177038,
},
["Battito del Cuore di Tectus"] = {
177040,
},
["Spiriti Urlanti"] = {
177042,
},
["Anima Ululante"] = {
177046,
},
["Occhio Vivo"] = {
177053,
},
["Eeep Eeep"] = {
177060,
},
["Scoria Gocciolante"] = {
177083,
},
["Flusso Purificante"] = {
177087,
},
["Colpi di Martello"] = {
177099,
},
["Frattura!"] = {
177103,
},
["Incandescenza dell'Arcimago"] = {
177159,
177160,
177161,
},
["Incandescenza Superiore dell'Arcimago"] = {
177172,
177175,
177176,
},
["Urto del Tempo"] = {
177179,
},
["Difensore Sha'tari"] = {
177193,
177194,
},
["Marchio del Cacciatore di Teste"] = {
177203,
},
["Intreccio d'Anime"] = {
1219037,
1219040,
1219052,
1219053,
1239988,
},
["Camera Shake - Large"] = {
177317,
},
["Soffio di Vento"] = {
463135,
},
["Travestimento da Soldato dei Kor'kron"] = {
177656,
177657,
},
["Costume da Orco Cantaguerra"] = {
178306,
178307,
},
["Energia Fatua"] = {
178468,
224154,
224155,
},
["Evocazione: Armi Arcane"] = {
178582,
},
["Ritirata Arcana"] = {
178590,
178591,
},
["Aura Debilitante"] = {
178596,
},
["Cambio Teletrasporto"] = {
178769,
},
["Anime Infrante"] = {
1227619,
},
["Ride Vehicle [DNT]"] = {
354239,
355216,
},
["Guardia Radiante"] = {
179005,
179015,
},
["Runa dell'Alacrità"] = {
179092,
179093,
388334,
388335,
},
["Roteamento Lama"] = {
179225,
},
["Fenditura di Mana"] = {
179500,
235903,
235904,
235905,
},
["Ricerca Magia"] = {
179751,
},
["Controllo Cannone del Porto"] = {
179666,
},
["Energia della Linea di Faglia"] = {
231950,
},
["Influsso Arcano"] = {
179678,
},
["Vilimmunità: Magia"] = {
179752,
},
["Raggio del Mana Concentrato"] = {
179818,
},
["Aspirazione del Mana"] = {
179996,
1255199,
1255209,
},
["Abbellimento"] = {
361587,
},
["Teletrasporto: Segrete"] = {
180029,
},
["Assorbimento Mana"] = {
230218,
},
["Spasmi di Morte"] = {
1232221,
},
["Tempesta Infernale"] = {
227047,
},
["Larry Test Polymorph Dreadlord"] = {
180427,
},
["Flagello della Legione"] = {
180707,
},
["Tradimento"] = {
457030,
},
["Larry Test Polymorph High Arakkoa Warrior"] = {
180772,
},
["Vilraffica"] = {
192991,
211052,
211053,
222703,
222707,
258925,
258926,
},
["Energia Scatenata"] = {
180908,
180909,
252283,
439488,
},
["Fenditura della Linea di Faglia"] = {
224762,
},
["Traslazione di Fase"] = {
181138,
1218148,
1220679,
},
["Sabbie Instabili"] = {
393043,
},
["Impatto Massiccio"] = {
365680,
365681,
365682,
369184,
369268,
},
["Pugno Instabile"] = {
181378,
181379,
181380,
},
["Zanna di Mana"] = {
181383,
209515,
209516,
},
["Mana in Eccesso"] = {
181438,
181439,
},
["Tocco Risonante"] = {
181442,
},
["Tempesta Lunare"] = {
181445,
181446,
181449,
298992,
298993,
1253733,
1253734,
},
["Nucleo Esposto"] = {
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
["Incantamento Fantastico"] = {
181551,
},
["Vilricerca"] = {
434404,
438973,
},
["Larry Test Polymorph - Iskar - Outcast"] = {
181762,
},
["Banchetto di Anime"] = {
1232310,
1237270,
},
["Globo Instabile"] = {
303118,
303132,
},
["Carica di Vilfiamma"] = {
182051,
182997,
184247,
190161,
},
["Vilfiamma"] = {
403273,
},
["Chiamata della Legione"] = {
1237707,
1249771,
},
["Morso Arcano"] = {
182566,
232971,
},
["Game Object Despawn Periodic"] = {
182641,
},
["Consumo Magia"] = {
278326,
338834,
1277738,
1295135,
},
["Game Object Despawn Effect"] = {
182669,
},
["Risucchio d'Energia"] = {
182835,
},
["Sguardo Arcano"] = {
182894,
},
["Lezioni Difficili"] = {
182952,
},
["Disciplina Severa"] = {
182960,
},
["Imprigionamento Vile"] = {
226382,
},
["Arcanum della Forza"] = {
183098,
183099,
},
["Estinzione"] = {
1238773,
},
["Vigore di Augur"] = {
183120,
},
["Protezione Arcana"] = {
183409,
197868,
204870,
240706,
1296546,
1296948,
},
["Aura del Castigo"] = {
342229,
},
["Mod Damage Done -25%"] = {
183467,
},
["Potere Vessatorio"] = {
183497,
},
["Tonico Frizzante del Mistero"] = {
183503,
},
["Prosciugamento Essenza"] = {
320861,
},
["Larry Test Polymorph Fel Siege Cannon"] = {
183530,
},
["Folgoratic 9000"] = {
183621,
},
["Riarmo"] = {
348372,
},
["Stelle Cadenti"] = {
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
["Simbolo della Stella Oscura"] = {
183924,
},
["Impassibilità della Tirannia"] = {
183926,
},
["Volo di Anzu"] = {
183931,
},
["Colpi Famelici"] = {
183941,
},
["Esplosione dell'Incubo"] = {
277588,
},
["Energia Residua"] = {
298220,
},
["Fuoco Lunare Primordiale"] = {
184196,
},
["Pioggia di Stelle Primordiale"] = {
184207,
},
["Lama del Caos"] = {
184236,
},
["Specchio Ardente"] = {
184271,
184272,
184273,
184274,
},
["Consumo Spirito"] = {
1226303,
1226306,
1226355,
1226436,
1248698,
1248699,
1248701,
},
["Coercizione"] = {
348096,
},
["Esplosione Oculare"] = {
359359,
},
["Marchio del Braccatore"] = {
184969,
},
["Vilscatto"] = {
192611,
223107,
290323,
290332,
394564,
418625,
1223076,
1223080,
},
["Eruzione Instabile"] = {
359689,
360730,
360734,
360737,
367109,
},
["Chains of Despair Vehicle Detector"] = {
185516,
},
["Presenza Congelante"] = {
185541,
185544,
185610,
},
["Eruzione Violenta"] = {
405383,
407507,
},
["Chains of Despair Dispel"] = {
185624,
},
["Assalto Spazzante"] = {
221354,
221356,
},
["Starnuto Arcano"] = {
185755,
},
["Schiacciamento di Mana"] = {
185761,
},
["Mana Infuso"] = {
185765,
},
["Fame di Mana"] = {
185863,
185864,
},
["Sete di Mana"] = {
185868,
},
["Soffio di Senegos"] = {
186071,
186074,
186078,
186120,
},
["Campione di Senegos"] = {
186083,
},
["Ipercarica"] = {
186229,
},
["Stridio Furioso"] = {
186332,
311810,
},
["Eruzione del Vuoto"] = {
1243637,
},
["Esplosione di Fase"] = {
186458,
200256,
219534,
235836,
},
["Detonazione Carico"] = {
186513,
203706,
241984,
},
["Colpo di Balista"] = {
1266387,
},
["Fiamme di Argus"] = {
253097,
},
["Caos Soverchiante"] = {
187204,
},
["Energia Crepitante"] = {
246224,
},
["Teletrasporto: Cittadella del Fuoco Infernale"] = {
187328,
},
["Teletrasporto: Giungla di Tanaan (Alleanza)"] = {
187329,
},
["Teletrasporto: Giungla di Tanaan (Orda)"] = {
187330,
},
["Flusso Protonico"] = {
187334,
},
["Raffica del Caos"] = {
187394,
387985,
1230298,
},
["Vilcaos"] = {
187436,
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
["Ascesa di Aegwynn"] = {
187677,
},
["NLC Fight Pacing Tester"] = {
187712,
},
["Fiamma Caotica"] = {
187773,
},
["Collasso Catastrofico"] = {
337337,
},
["Abbagliato"] = {
401905,
403202,
},
["Rimbalzo Arcano"] = {
196028,
210817,
1223801,
},
["Missile Fatato"] = {
188046,
},
["Grazia Letale"] = {
188091,
},
["Teletrasporto: Forte Vilanima"] = {
210920,
},
["Tempesta Spettrale"] = {
189726,
},
["Ritiro Vendicativo"] = {
218205,
},
["Costume da Gargoyle"] = {
191210,
},
["Costume da Nerubiano"] = {
191211,
},
["Costume da Wight"] = {
191208,
},
["Esplosione di Energia Arcana"] = {
191343,
},
["Luccichio"] = {
191738,
212653,
228524,
236645,
1294067,
},
["Detenzione"] = {
348003,
},
["Anime Vorticanti"] = {
192032,
},
["Tornado Mistico"] = {
192675,
304172,
304175,
304176,
},
["Assalto Doppio"] = {
413473,
413474,
},
["Teletrasporto: Roccaforte di Scudo del Vento (Zona PvP)"] = {
193626,
},
["Teletrasporto: Avamposto di Lancia da Guerra (Zona PvP)"] = {
193627,
},
["Maledizione della Strega"] = {
193698,
193700,
193712,
193716,
193717,
193720,
194197,
},
["Egida di Aggramar"] = {
194043,
},
["Teletrasporto: Sale dei Guardiani"] = {
214991,
216920,
},
["Teletrasporto: Mercanti PvP di Scudo del Vento"] = {
193807,
},
["Teletrasporto: Mercanti PvP di Lancia da Guerra"] = {
193808,
},
["Pozzanghera Melmosa"] = {
193942,
194006,
},
["7.0 Stalker's Mark Special Loot - JPCH"] = {
194028,
},
["Gravità"] = {
213038,
213039,
213040,
},
["Falce Cosmica"] = {
194216,
194218,
},
["Smantellamento"] = {
359282,
},
["Espulsione Veleno"] = {
244994,
245525,
},
["Trappola d'Energia"] = {
194845,
194848,
194863,
194867,
},
["Ashran - Chiamata al Dovere"] = {
194961,
},
["Contusione Vigorosa"] = {
277648,
366288,
366289,
},
["Contromisura"] = {
1298988,
},
["Larry Test Polymorph Blue Jewel"] = {
195257,
},
["Energia del Pozzo Oscuro"] = {
195362,
214572,
},
["Runa Infranta"] = {
195474,
228391,
},
["Teletrasporto: Ghiaccio"] = {
195549,
},
["Evocazione: Portale del Mago"] = {
195555,
},
["Quarantena"] = {
195791,
195804,
195808,
195820,
195846,
},
["Interrompi Quarantena"] = {
195826,
},
["7.0 Stalker's Mark Special Loot Bomb- JPCH"] = {
195990,
},
["Protocollo di Soppressione"] = {
196047,
196068,
196070,
196072,
196074,
196213,
},
["Forza Purificatrice"] = {
196088,
196115,
},
["Accumulo di Tamburi del Tuono"] = {
196131,
},
["Dardo Demoniaco"] = {
196300,
},
["[PH] Mana Missile"] = {
196336,
},
["Incanto"] = {
196347,
},
["[PH] Arcane Nova"] = {
196359,
},
["Contraccolpo Arcano"] = {
211773,
},
["Sovraccarico Mana"] = {
196392,
},
["Estirpazione"] = {
224943,
},
["Consunzione Indebolente"] = {
196549,
215884,
},
["Fenditura Dimensionale"] = {
196586,
387976,
1280868,
},
["Scarica d'Anima"] = {
307023,
},
["Montone da Battaglia"] = {
196641,
},
["Kodo da Battaglia"] = {
196642,
},
["Risonanza Magica"] = {
196665,
},
["Vincolo Fatuo"] = {
196789,
196804,
196805,
196824,
},
["Desolazione Arcana"] = {
196807,
217986,
217995,
218000,
},
["Nessuna Tregua"] = {
196885,
198324,
198330,
228631,
228632,
228633,
},
["Metamorfosi: Pesce"] = {
197105,
197109,
197110,
254177,
},
["Assalto di Precisione"] = {
355744,
},
["Dardo di Mana"] = {
197397,
389583,
},
["Atto Finale"] = {
395721,
395722,
},
["Sifone di Faglia"] = {
197413,
197417,
1285925,
},
["Attivazione Emergenza"] = {
197440,
197441,
},
["Protezione del Guardiano"] = {
197456,
},
["Morso della Regina"] = {
197493,
},
["Influenza Astrale"] = {
197524,
},
["Vileruzione"] = {
211881,
},
["Vate della Rovina"] = {
1253676,
1264087,
1265768,
},
["Sguardo del Predatore"] = {
197736,
},
["Marchio Runico"] = {
1224801,
1225792,
1225796,
},
["Armi"] = {
290588,
290638,
},
["Scudo Temporale"] = {
198111,
},
["Increspature Temporali"] = {
198116,
},
["Collasso Nervoso"] = {
300877,
301484,
},
["Tormento dei Deboli"] = {
198151,
},
["Invisibilità di Massa"] = {
198158,
327659,
327872,
327876,
328503,
333103,
414664,
},
["Risveglio del Fulmine"] = {
198186,
},
["Vilsputo"] = {
1214545,
},
["Teletrasporto: Bosco dei Sogni"] = {
199549,
204983,
},
["Traslassalti"] = {
199812,
},
["Fortificazione Arcana"] = {
199861,
199865,
},
["Veleno Fatuo"] = {
200024,
200040,
},
["Vilpalla di Cannone"] = {
200009,
203701,
234527,
234546,
},
["Camera Shake - Very Large"] = {
200021,
208454,
234539,
},
["Teletrasporto: Metasogno di Smeraldo"] = {
200083,
200085,
205045,
206989,
433913,
},
["Teletrasporto: Riva"] = {
234325,
234328,
},
["Teletrasporto: Tana di Ursoc"] = {
200117,
},
["Teletrasporto: Santuario di Ursoc"] = {
200164,
},
["Angelo Guardiano"] = {
345201,
},
["Ragnatela Intricata"] = {
200227,
200237,
200284,
248588,
248590,
248591,
},
["Evocazione: Servitore Arcano"] = {
200260,
230931,
231261,
235834,
},
["Districamento"] = {
413529,
413532,
413536,
},
["Doccia di Stelle"] = {
204402,
213632,
278120,
1299372,
1299375,
1299376,
},
["Passo del Vuoto"] = {
1223157,
1237205,
1239520,
1239526,
1307163,
1307217,
},
["Scudo di Mana Rubato"] = {
200773,
},
["Lama Incantata dei Nobili Oscuri"] = {
200779,
},
["Bastone dei Nobili Oscuri"] = {
200795,
},
["Scudo dei Nobili Oscuri"] = {
200797,
200823,
},
["Taglio del Caos"] = {
200930,
222623,
},
["Energia Eccessiva"] = {
201416,
1254596,
},
["Furia degli Illidari"] = {
201628,
201789,
},
["Demoni Interiori"] = {
202388,
337550,
},
["Rabbia degli Illidari"] = {
217070,
226948,
},
["Angoscia dell'Ingannatore"] = {
201473,
},
["Teletrasporto: Niskara"] = {
201674,
201678,
210180,
},
["Vilsquarcio"] = {
243293,
},
["Sigillo della Miseria"] = {
1225303,
},
["Signore delle Stelle"] = {
279709,
},
["Bengala Stellare"] = {
202347,
1223420,
},
["Comunione Astrale"] = {
202359,
400636,
450598,
},
["Benedizione degli Antichi"] = {
202360,
},
["Guerriero di Elune"] = {
202425,
},
["Vacuità Vigorosa"] = {
202611,
},
["Mezza Luna"] = {
202768,
274282,
373255,
},
["Furia di Elune"] = {
202770,
211545,
211547,
281871,
365640,
373269,
394111,
},
["Cadavernet Vellutato"] = {
202836,
},
["Bomba della Forza"] = {
202974,
202975,
},
["Potere di Goldrinn"] = {
394046,
},
["Eradicazione Arcana"] = {
202998,
210025,
},
["Zanna di Goldrinn"] = {
203001,
394047,
},
["Separazione Arcana"] = {
203011,
210026,
},
["Utilizzo Veicolo Personalizzato"] = {
203032,
},
["Detonazione della Forza"] = {
203087,
},
["Larry Test Polymorph Morag Brute"] = {
203113,
281383,
},
["Mana Instabile"] = {
203148,
214039,
214040,
214041,
214042,
214044,
220871,
220872,
220875,
227502,
1215904,
},
["Frantumazione Condotto"] = {
1239141,
},
["Esplosione Accelerante"] = {
203176,
},
["Cronoframmenti"] = {
203254,
},
["Guardiano della Luna"] = {
429520,
430581,
},
["Sfogo"] = {
339346,
343415,
},
["Dissoluzione Illusioni"] = {
203750,
},
["Utilizzo Barca di Jandvik"] = {
203764,
},
["Frammento dell'Anima"] = {
1231086,
},
["Divisione Temporale"] = {
203833,
},
["Teletrasporto: Enclave dei Monaci"] = {
203876,
},
["Evocazione: Cronoframmento"] = {
203881,
},
["Perduto nel Tempo"] = {
203935,
1246797,
},
["Terreno Consacrato"] = {
402254,
403724,
414554,
414555,
419277,
419280,
419281,
},
["Frammenti Cristallini"] = {
204292,
},
["Morso Furibondo"] = {
204339,
},
["Legame Arcano"] = {
204529,
204531,
211659,
214966,
214977,
},
["Frammenti Acidi"] = {
214654,
},
["Teletrasporto: Distilleria di Aegira"] = {
204401,
},
["Risucchio Globo"] = {
204487,
},
["Acrobata"] = {
221171,
},
["Dummy Ping"] = {
263451,
},
["Ride Sea Giant Vehicle"] = {
204821,
},
["Furia Arcana"] = {
204935,
304180,
},
["Elmion Arcano"] = {
205022,
210126,
},
["Erosione"] = {
205039,
210134,
},
["Turbine Distruttivo"] = {
232208,
232211,
},
["Teletrasporto: Forte Corvonero"] = {
205373,
426400,
},
["Teletrasporto: Boschetto Cuortetro"] = {
205374,
},
["Teletrasporto: Occhio di Azshara"] = {
205376,
},
["Teletrasporto: Sale del Valore"] = {
205377,
},
["Teletrasporto: Antro di Neltharion"] = {
205379,
},
["Teletrasporto: Catacombe di Suramar"] = {
205390,
},
["Teletrasporto: Fauci delle Anime"] = {
205392,
},
["Teletrasporto: Segrete delle Custodi"] = {
205395,
},
["Teletrasporto: Palazzo di Suramar"] = {
205397,
},
["Teletrasporto: Incubo di Smeraldo"] = {
205399,
},
["Grande Congiunzione"] = {
205408,
},
["Segno Stellare: Granchio"] = {
205429,
},
["Segno Stellare: Lupo"] = {
205445,
},
["Scarica Stellare"] = {
205486,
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
["Miasma"] = {
358634,
},
["Fendente di Vilanima"] = {
205646,
},
["Vilespulsione"] = {
234005,
},
["Impeto Selvaggio"] = {
361604,
362381,
367357,
},
["Globo Temporale"] = {
205707,
212874,
213000,
213001,
216032,
216033,
227217,
},
["Larry Test Polymorph Keeper"] = {
205808,
},
["Scarico"] = {
205886,
},
["Ammantato"] = {
205900,
212229,
212230,
},
["Esoscheletro Infuso"] = {
205947,
},
["Attrazione Gravitazionale"] = {
205984,
214167,
214335,
},
["Larry Test Polymorph Nymph"] = {
206098,
},
["Possesso di Jeremy"] = {
206124,
},
["Nova d'Energia"] = {
206358,
},
["Fendente del Caos"] = {
236237,
},
["Sanguinamento Arcano"] = {
206488,
208875,
},
["Squarcio Riverberante"] = {
206574,
206580,
207261,
219617,
},
["Particelle Cronometriche"] = {
206607,
},
["Rilascio Temporale"] = {
206608,
206609,
206610,
},
["Scarica di Tempo"] = {
206612,
206613,
206614,
214049,
214050,
219982,
219984,
},
["Perforazione di Mana"] = {
206749,
},
["Risonanza del Pozzo Oscuro"] = {
211452,
},
["Evocazione: Velocità"] = {
206697,
206699,
},
["Evocazione: Rallentamento"] = {
206698,
206700,
},
["Pioggia dall'Alto"] = {
206959,
},
["Rabbia Purificante"] = {
206821,
},
["Raffica Capricciosa"] = {
206912,
208839,
209279,
},
["Armatura Arcana"] = {
206952,
221510,
},
["Teletrasporto: Monte Hyjal"] = {
206987,
206988,
228274,
},
["Velocità: Lenta"] = {
207011,
},
["Velocità: Normale"] = {
207012,
},
["Velocità: Veloce"] = {
207013,
},
["Scarica di Tachioni"] = {
207063,
},
["Vita Breve"] = {
207100,
},
["Distruzione Purificante"] = {
207141,
207328,
},
["Distorsione Pozzo Oscuro"] = {
207228,
207234,
220925,
228335,
},
["Difesa Finale di Belo'vir"] = {
207283,
},
["Blocco Arcano"] = {
207278,
},
["Bagliore Inchiodante"] = {
207488,
},
["Essenza Rubata"] = {
1248061,
},
["Decreto della Regina"] = {
299250,
},
["Pietra della Magia di Kel'danath"] = {
207404,
224552,
224553,
},
["Nova del Vuoto"] = {
1234195,
},
["Temp Cleansing Orb Visual"] = {
207435,
},
["Sovraccarico Cronometrico"] = {
207491,
},
["Grande Trigono"] = {
207831,
},
["Congiunzione"] = {
207832,
},
["Rilascio Cronometrico"] = {
208061,
},
["Fasciature d'Assalto di Rhonin"] = {
208081,
},
["Teletrasporto: Mutaforma"] = {
208587,
},
["Teletrasporto: Albero Malvagio"] = {
208588,
},
["Teletrasporto: Drago della Pestilenza"] = {
208591,
},
["Teletrasporto: Draghi dell'Incubo"] = {
208592,
},
["Teletrasporto: Xavius"] = {
208593,
},
["Teletrasporto: Cenarius"] = {
208594,
},
["Teletrasporto: Ursoc"] = {
208595,
},
["Anello Arcanetico"] = {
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
["Teletrasporto: Scorpide di Cristallo"] = {
208660,
},
["Teletrasporto: Anomalia Cronomatica"] = {
208661,
},
["Teletrasporto: Avvistatore Arcano"] = {
208662,
},
["Teletrasporto: Lama Incantata"] = {
208663,
},
["Teletrasporto: Signore del Terrore"] = {
208664,
},
["Teletrasporto: Astromante"] = {
208665,
},
["Teletrasporto: Botanico"] = {
208667,
},
["Teletrasporto: Signore della Rovina"] = {
208668,
},
["Teletrasporto: Magistra"] = {
208669,
},
["Teletrasporto: Gul'dan"] = {
208670,
},
["Aura della Distorsione"] = {
208801,
208835,
},
["Scolpito nel Tempo"] = {
208861,
210745,
},
["Allontanamento dal Pozzo Oscuro"] = {
208863,
208865,
208866,
208867,
225485,
},
["Summon Time Elemental - Slow"] = {
208885,
209005,
},
["Summon Time Elemental - Fast"] = {
208886,
},
["Evocazione: Elementali del Tempo"] = {
208887,
},
["Time Elemental Dies - Slow"] = {
208906,
209881,
},
["Vincoli Arcuati"] = {
208918,
},
["Time Elemental Dies - Fast"] = {
208911,
209882,
},
["Change Mode - Time Elemental - Slow"] = {
208914,
},
["Change Mode - Time Elemental - Fast"] = {
208916,
},
["Evocazione: Elementale del Tempo Veloce"] = {
209007,
211616,
},
["Assalto Calmante"] = {
209027,
},
["Cambio del Tempo"] = {
209030,
},
["Detonazione Visionaria"] = {
209083,
209084,
209120,
},
["Disturbo Arcano"] = {
209085,
},
["Go Up a Time Layer"] = {
209123,
},
["Tempo Lento"] = {
361426,
},
["Travolto dall'Onda"] = {
209167,
},
["Singolarità Diffusa"] = {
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
["Raggio Delfurico"] = {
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
["Kilt Mistico del Maestro delle Rune"] = {
209302,
},
["Duplicazione"] = {
1259171,
1259173,
1259174,
1259175,
},
["Eco del Tempo"] = {
280057,
281224,
281225,
281629,
},
["Lamafatua"] = {
209308,
},
["Fascione dell'Infinito"] = {
209316,
},
["Pura Magia"] = {
209359,
},
["Sigillo Magico"] = {
209404,
},
["Intuizione di Oneth"] = {
209406,
},
["Tracotanza di Oneth"] = {
209407,
},
["Globo della Notte Fonda"] = {
209410,
},
["Get Picked Up by Grash"] = {
209457,
},
["Detonazione Selvaggia"] = {
209477,
},
["Risucchio Magico"] = {
209485,
209490,
},
["Distruzione dell'Energia"] = {
209512,
224572,
},
["Bruciore Persistente"] = {
209549,
},
["Rilascio Esotermico"] = {
209568,
209571,
},
["Tempo Compresso"] = {
209590,
209591,
209594,
},
["Tempoparalisi"] = {
209595,
209596,
209623,
},
["Scarica Convergente"] = {
209597,
209598,
209599,
},
["Asportazione"] = {
209615,
},
["Ripetizione"] = {
209620,
209621,
},
["Confessione Estorta"] = {
328330,
328331,
},
["Vento Trasversale"] = {
209867,
209868,
216748,
216749,
},
["Impulso Asportativo"] = {
209971,
},
["Esplosione Asportativa"] = {
209973,
211799,
},
["Globo Epocale"] = {
210022,
210023,
210024,
210275,
210546,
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
["Teletrasporto: Feralas"] = {
210073,
},
["Energia Antica"] = {
210075,
},
["Spazzata della Morte"] = {
393054,
393055,
},
["Persistente"] = {
210238,
},
["Teletrasporto: Ulduar"] = {
210240,
},
["Tormento Eterno"] = {
211260,
211261,
225653,
},
["Cattura del Mana"] = {
210516,
},
["Esilio Arcano"] = {
210645,
},
["Flusso Instabile"] = {
210662,
232072,
},
["Tocco del Magus"] = {
210824,
210833,
321507,
},
["Marchio di Aluneth"] = {
211056,
211076,
211088,
224968,
},
["Ferita Fatua"] = {
211000,
},
["Occhio del Vortice"] = {
211007,
},
["Zona di Celerità"] = {
211037,
211064,
215131,
215132,
},
["Potenziamento Lunare"] = {
292664,
},
["Breccia di Fase"] = {
211115,
},
["Dimensione Parallela"] = {
211125,
},
["Ira della Legione"] = {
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
["Polvere Fatata"] = {
284260,
},
["Congelato nel Tempo"] = {
417587,
},
["Scia Distruttiva"] = {
211191,
211198,
1277955,
1277956,
},
["Fenditura Arcana"] = {
388901,
},
["Evocazione: Scintilla Astrale"] = {
211202,
},
["Fendicarne Arcano"] = {
211205,
211209,
1277981,
1277982,
},
["Arcane Barrage (cosmetic)"] = {
211434,
},
["Evocazione: Elementale del Tempo Lento"] = {
211614,
},
["Scintilla Arcana"] = {
304810,
304811,
},
["Lame del Caos"] = {
211796,
211797,
},
["Frammenti Instabili"] = {
214662,
},
["Asportato"] = {
211887,
},
["Occhio dell'Inquisitore"] = {
386389,
},
["Evocazione: Trappola della Runa Magica"] = {
211922,
263087,
},
["Trappola della Runa Magica"] = {
211928,
263089,
},
["Esplosione Caricata"] = {
212031,
370454,
},
["Potenziamento Temporale"] = {
392659,
},
["Vildevastazione"] = {
1227119,
},
["Carica Temporale"] = {
212099,
226845,
},
["Volatilità Temporale"] = {
212302,
},
["Varco Arcano"] = {
212328,
},
["Missile Sacro"] = {
212548,
},
["Teletrasporto: Incubo di Malorne"] = {
212581,
},
["Faro della Dislocazione"] = {
212799,
},
["Impulso di Tachioni"] = {
212831,
},
["Riassorbimento"] = {
382998,
},
["Portale: Studio dell'Arcimago Vargoth"] = {
213075,
213076,
},
["Teletrasporto: Santuario di Malorne"] = {
213176,
},
["Teletrasporto: Metasogno"] = {
213309,
},
["Detonazione: Globo Arcano"] = {
213328,
},
["Esplosione Sferzante"] = {
360172,
},
["Nebbia Arcana"] = {
213504,
},
["Animazione: Globo Arcano"] = {
213564,
},
["Barriera di Energia Arcana"] = {
213655,
},
["Elementi Instabili"] = {
213806,
},
["Scarica di Magia"] = {
213808,
213809,
},
["Replicazione: Globo Arcano"] = {
213852,
},
["Animazione: Marchio del Gelo"] = {
213853,
},
["Esplosione di Energia"] = {
213855,
213863,
},
["Incantamento Magico"] = {
213869,
},
["Aumento Potenziale"] = {
213889,
},
["Espulsione Potenza"] = {
213900,
},
["Scarica Ammaliante"] = {
213975,
},
["Carico di Energia Arcana"] = {
214034,
214035,
},
["Fatuo Crepitante"] = {
214058,
214061,
214072,
214173,
},
["Evocazione: Mago Guerriero"] = {
214068,
214069,
214070,
214071,
214087,
},
["Rect Blizzard Fill"] = {
214088,
},
["Marchio del Pozzo Oscuro"] = {
214104,
},
["Lancio Grog"] = {
283138,
},
["Campo di Traslocazione"] = {
214122,
214123,
},
["Antitossina Fatua"] = {
214142,
},
["Bomba del Vortice"] = {
214178,
224161,
224162,
},
["Initialize - Mythic"] = {
214209,
},
["Initialize - LFR"] = {
214210,
},
["Lama Arcana"] = {
214226,
224511,
1252909,
1252910,
1265561,
1293508,
},
["Soppressione Fatua"] = {
214286,
218287,
225243,
},
["Stoccata Crepitante"] = {
214301,
224510,
},
["Scarica di Mana"] = {
214394,
},
["Anomalia Intralciante"] = {
214489,
214491,
},
["Stelle Echeggianti"] = {
226104,
},
["Stella Nascente"] = {
214747,
214748,
214749,
214757,
},
["Prosciugamento del Futuro"] = {
214834,
},
["Lancio Lancia"] = {
215187,
},
["Impedimento"] = {
215204,
},
["Pergamena della Runa di Faglia"] = {
215246,
215249,
},
["Tocco Fatuo"] = {
215334,
254066,
},
["Sofferenza Avvizzita"] = {
215369,
},
["Presidio della Sentinella"] = {
451564,
},
["Nova Guardiana"] = {
215921,
},
["Puntura di Mana"] = {
215993,
235992,
},
["Ferita Instabile"] = {
216024,
},
["Zona Fatua"] = {
216027,
465284,
},
["Esplosione Incontrollata"] = {
216110,
216111,
},
["Distorsione Infinita"] = {
216146,
},
["Teletrasporto Terreste dell'Oculus"] = {
216163,
},
["Focus Rituale"] = {
216215,
216223,
216226,
216529,
},
["Vigore Cristallino"] = {
216252,
},
["Pietra dell'Anima dei Nobili Oscuri"] = {
233595,
},
["Segno Stellare: Drago"] = {
216344,
},
["Segno Stellare: Cacciatore"] = {
216345,
},
["Colpo d'Energia"] = {
216478,
216485,
216495,
216498,
},
["Scarica Fatua"] = {
1271479,
1295237,
1295243,
},
["Potere in Eccesso"] = {
216745,
},
["Espulsione d'Energia"] = {
216763,
216779,
},
["Notteosi"] = {
216878,
219334,
},
["Possesso Nucleo Energetico"] = {
216932,
},
["Getto di Mana"] = {
217085,
225404,
405870,
1226383,
1226431,
},
["Assalto Doppialama"] = {
217087,
},
["Ferite Rimarginate"] = {
217178,
},
["Turbine Arcano"] = {
217414,
225091,
225094,
225095,
424359,
},
["Fonte Instabile"] = {
217553,
},
["Tormento Arcano"] = {
217583,
395650,
},
["Fonte del Pozzo Oscuro"] = {
217617,
},
["Nightwell Bunny Spawn"] = {
217656,
},
["Compiti a Casa Aggiuntivi"] = {
217704,
217821,
},
["Detenzione!"] = {
217707,
},
["Espulso!"] = {
217710,
},
["Squarcio Arcano"] = {
217739,
},
["Impulso Instabile"] = {
217826,
217940,
},
["Bacchetta dell'Assorbimento"] = {
225104,
},
["Disvelamento Rune"] = {
217857,
},
["Energie Grezze"] = {
217892,
217899,
},
["Evocazione Runa Arcana"] = {
218128,
},
["Costume da Banshee"] = {
218132,
},
["Raffica di Gelo"] = {
264972,
264973,
264986,
264988,
264990,
264998,
},
["Egida Ardita"] = {
218329,
},
["Prosciugamento Magico"] = {
218427,
218429,
218432,
},
["Scarica Violenta"] = {
218435,
},
["Caos Controllato"] = {
218438,
218463,
218466,
218470,
219950,
},
["Soffio Azzurro"] = {
218498,
218500,
411657,
},
["Vilturbine"] = {
241098,
},
["Richiamo della Notte"] = {
218807,
218809,
},
["Eclissi Arcana"] = {
218838,
},
["Presidio dei Lanciastellare"] = {
218845,
},
["Chiaroveggenza"] = {
218858,
},
["Detonazione Illusoria"] = {
218862,
},
["Campo d'Innervazione"] = {
219038,
219042,
219043,
219044,
},
["Ombre Segrete"] = {
219178,
249070,
},
["Sferzastrade"] = {
219488,
219498,
},
["Infusione delle Pietre di Faglia"] = {
225976,
226002,
},
["Glifo - Proporzioni Metamorfiche"] = {
219630,
},
["Proporzioni Metamorfiche"] = {
219641,
},
["Rovina!"] = {
219642,
},
["Roviiiiiiina!"] = {
219649,
},
["Inizializzazione Eroica"] = {
219806,
},
["Cronomata"] = {
219808,
},
["Globi Temporali"] = {
219815,
},
["Marchio Esplosivo"] = {
374570,
374582,
},
["Scarica dell'Energia di Faglia"] = {
220027,
},
["Teletrasporto: Corte delle Stelle"] = {
220052,
},
["Maledizione di Ursaaj"] = {
220084,
},
["Taglio a Spirale"] = {
220192,
},
["Squarcio Incrociato"] = {
220191,
220220,
},
["Riavvolgimento"] = {
220207,
220214,
296101,
363534,
363558,
384089,
395012,
395013,
},
["Evocazione: Astrix"] = {
220235,
},
["Arcobaleno Cadente"] = {
220255,
},
["Munizione Arcana"] = {
220297,
220298,
},
["Barriera di Vilenergia"] = {
220324,
},
["Globo Destabilizzato"] = {
220481,
220500,
},
["Tocco dell'Occulto"] = {
220492,
},
["Lettura delle Stelle"] = {
220618,
},
["Raggio Eradicante"] = {
220639,
},
["Slancio d'Ombra"] = {
220765,
220894,
},
["Rilascio Travolgente"] = {
220918,
220919,
220922,
},
["Soffio di Mana"] = {
220980,
},
["Esplosione di Mana"] = {
221174,
227364,
},
["Rect Area Fill Bug"] = {
221167,
},
["Tempesta Temporale"] = {
221185,
221192,
221194,
435367,
},
["Teletrasporto: Shal'aran"] = {
221260,
222816,
},
["Flusso Temporale"] = {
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
["Scudoscuro"] = {
221292,
},
["Prosciugamento Incubo"] = {
221340,
},
["Intelletto Arcano dell'Arcimago Vargoth"] = {
221335,
},
["Rilascio Energia del Pozzo Oscuro"] = {
221347,
},
["Evocazione: Ratti Appestati"] = {
221377,
},
["Energie Caotiche"] = {
221460,
221464,
221465,
},
["Richiamo delle Stelle"] = {
221487,
},
["Richiamo della Magia"] = {
221511,
277056,
},
["Dardo ad Arco"] = {
221554,
},
["Tocco Snervante"] = {
221563,
225201,
},
["Maestria Magica"] = {
221564,
},
["Colpo d'Arma"] = {
221591,
221604,
221614,
},
["Sfiato di Mana"] = {
226057,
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
["Doccia Arcana"] = {
221697,
},
["Traslazione di Mana"] = {
221739,
},
["Traversata Fatua"] = {
221875,
},
["Grugno"] = {
222003,
222007,
222009,
},
["Polline Rinvigorente"] = {
222114,
},
["Baluardo di Faglia"] = {
222174,
222176,
},
["Frastornamento della Trappola Runica"] = {
222218,
},
["Spirito di Vendetta"] = {
227747,
},
["Pira del Caos"] = {
222629,
222631,
},
["Ammaliamento del Pifferaio Magico"] = {
222641,
},
["Teletrasporto: Volta di Eyir"] = {
222967,
},
["Evocazione: Sfere del Caos"] = {
223034,
},
["Assalto a Rifrazione"] = {
223047,
},
["Evocazione: Sfere della Natura Caotiche"] = {
223219,
},
["Affinità Fatua"] = {
223371,
223372,
},
["Collasso Notturno"] = {
223437,
},
["Elekk da Guerra Malvagio"] = {
279155,
},
["Esplosione Mistica"] = {
223585,
223588,
},
["Cordoni di Mana"] = {
223598,
},
["Presenza Avvizzita"] = {
223632,
},
["Dardi Notturni"] = {
223623,
223624,
223627,
223628,
223634,
223646,
223708,
},
["Scudo della Legione"] = {
227142,
},
["Energia Notturna Stabile"] = {
223685,
223686,
223688,
223689,
},
["Ancora... Ancora ANCORA!"] = {
223715,
223723,
223725,
223737,
},
["Esplosione Trappola Arcana"] = {
235918,
},
["Ramo dell'Arcan'dor"] = {
223826,
},
["Teletrasporto: Karazhan"] = {
223838,
},
["Missili di Fuocoincanto"] = {
223866,
223869,
},
["Rituale della Rovina"] = {
364349,
387156,
387157,
},
["Raggio Ultraoscuro"] = {
224039,
224040,
},
["Tending Cosmetic"] = {
224124,
},
["Arcanum del Pozzo Oscuro"] = {
224146,
224147,
},
["Stratagemma di Jacin"] = {
224148,
224149,
},
["Giuramento del Traditore"] = {
224150,
224151,
},
["Frantumazione Stellare"] = {
224181,
224194,
},
["Micio di Mana"] = {
261366,
261367,
261368,
261369,
},
["Scelta del Destino"] = {
224229,
},
["Destino Ingrato"] = {
224234,
},
["Pozzo Arcano"] = {
224246,
},
["Teletrasporto: Crogiolo Lunare"] = {
224273,
},
["Solennità"] = {
224346,
224347,
},
["Raggio di Cronos"] = {
224359,
224366,
224383,
},
["Dardo Luminoso"] = {
224378,
},
["Assalto Stellare"] = {
224387,
225374,
},
["Bomba ad Arco"] = {
224390,
224394,
},
["Arcascarica"] = {
224436,
},
["Ferite Inverse"] = {
224488,
},
["Detonazione Contorta"] = {
224515,
},
["Marchio Celestiale"] = {
224561,
},
["Soppressione di Massa"] = {
224568,
},
["Schianto Divino"] = {
224638,
},
["Teletrasporto: Mezzaluna Crescente"] = {
228971,
},
["Energia Vile Condensata"] = {
224679,
},
["Risucchio del Tempo"] = {
224731,
},
["Assalto Riverberante"] = {
224738,
},
["Incantamento: Vento"] = {
224739,
},
["Analisi"] = {
224743,
329904,
},
["Libri Mastri Viventi"] = {
224745,
224746,
},
["Assalto Astrale"] = {
224795,
},
["Soffio Astrale"] = {
224801,
374361,
454361,
},
["Portale: Sale dei Guardiani"] = {
224836,
},
["Prigione Fatua"] = {
224892,
},
["Teletrasporto: Dalaran - Isole Disperse"] = {
224869,
},
["Portale: Dalaran - Isole Disperse"] = {
224871,
224873,
},
["Frantumazione Vilprigione"] = {
224890,
},
["Volontà della Legione"] = {
224944,
},
["Energia Ardente"] = {
225019,
},
["Sensi Concentrati"] = {
225049,
225051,
},
["Armatura Accresciuta"] = {
225059,
225060,
},
["Portale: Uscita da Ulduar"] = {
225097,
},
["Stazione di Ricarica"] = {
225100,
},
["Rilascio Arcano"] = {
225105,
225583,
},
["Spazzata Arcana"] = {
225721,
1239766,
},
["Tranquillità del Pozzo Oscuro"] = {
225725,
},
["Prescienza"] = {
409311,
410089,
},
["Terrore Persistente"] = {
225263,
},
["Aspirazione di Massa"] = {
225412,
},
["Evocazione: Acqua Ghiacciata"] = {
225586,
},
["Sigillo dell'Ippopotamo"] = {
225749,
},
["Sigillo della Lepre"] = {
225752,
},
["Segno del Drago"] = {
225753,
},
["Meteora Fatua"] = {
225764,
},
["Scheggia Incantata"] = {
225781,
225784,
},
["Distorsione Temporale Superiore"] = {
225800,
},
["Magia Sigillata"] = {
225803,
},
["Pilastri della Notte"] = {
225804,
225807,
},
["Rovesciamento Temporale"] = {
225809,
},
["Catalizzatore di Mana"] = {
225818,
},
["Scintillante"] = {
225822,
},
["Evocazione: Anomalia Astrale"] = {
225825,
},
["Riflesso Scintillante"] = {
225840,
},
["Destino Prescelto"] = {
225845,
225846,
},
["Repulsione della Forza"] = {
225851,
},
["Rami Avvelenati"] = {
225858,
},
["Essenza Assorbita"] = {
225953,
},
["Schianto Arcuato"] = {
226066,
},
["Forgiatura Fiera"] = {
226095,
},
["Forgiatura Ippogrifo"] = {
226097,
},
["Dardo della Notte"] = {
226102,
},
["Manifestazione"] = {
1286140,
1286141,
1286219,
1286642,
},
["Speranza Sbiadita"] = {
226231,
},
["Rovina!!!"] = {
226243,
},
["Vuoto Indebolente"] = {
226246,
},
["Amica Manafiera"] = {
226306,
},
["Maledizione della Notte"] = {
226407,
},
["Fuoco della Notte"] = {
226408,
231436,
357454,
422536,
},
["Notte Logorante"] = {
226687,
262809,
},
["Portale: Suramar"] = {
227049,
},
["Essenza dell'Arcano"] = {
227077,
227387,
227608,
227609,
227705,
},
["Caduta Luna"] = {
227082,
},
["Bomba Magica Caricata"] = {
227088,
},
["Grantempesta"] = {
227104,
},
["Noblegarden Bunny Egg Drop"] = {
227112,
},
["Potenziamento Arcano +4"] = {
227144,
},
["Potenziamento Arcano +12"] = {
227145,
},
["Potenziamento Arcano +30"] = {
227146,
228207,
},
["Area in Sicurezza"] = {
227147,
},
["Deviazione Concentrata"] = {
227153,
},
["Furia del Cosmo"] = {
227232,
},
["Potenziamento Arcano +16"] = {
227159,
},
["Falco da Guerra"] = {
227231,
},
["Fatuo di Fase"] = {
227162,
},
["Potenziamento Arcano +8"] = {
227165,
},
["Evocazione: Energia Instabile"] = {
227267,
},
["Scarica di Potere"] = {
227278,
227279,
227285,
227289,
227465,
},
["Eruzione Arcanetica"] = {
227300,
},
["Energia di Faglia"] = {
227305,
},
["Dardo Lampeggiante"] = {
227341,
},
["Magia Magnifica"] = {
227776,
},
["Radiosità Meravigliosa"] = {
227416,
},
["Decimazione Essenza"] = {
227507,
},
["Scudo Ablativo"] = {
227548,
},
["Scudo della Lamamagica"] = {
227553,
},
["Missili Perforanti"] = {
227628,
227641,
227644,
},
["Detonazione Infallibile"] = {
303878,
},
["Anima di Illidan"] = {
227674,
227677,
231213,
231226,
231256,
231262,
231263,
231264,
},
["Vulnerabilità Epocale"] = {
227856,
},
["Carica Instabile"] = {
228320,
228333,
368959,
368960,
},
["Immagine del Guardiano"] = {
228334,
228338,
228339,
},
["Scarica d'Essenza"] = {
228337,
230239,
},
["Dissoluzione Arcana"] = {
1295990,
1295994,
},
["Fermezza dei Nobili Oscuri"] = {
228448,
228449,
},
["Channel Bug"] = {
228711,
},
["Cosmetic Mana Drain"] = {
228840,
},
["Rovesciamento Arcano"] = {
229145,
},
["Campo Barriera"] = {
229156,
229893,
},
["Impeto Gravitonico"] = {
229192,
},
["Illuminazione Piastrella"] = {
229202,
229289,
229295,
229296,
229297,
},
["Illuminazione Piastrelle Nere"] = {
229204,
},
["Illuminazione Piastrelle Bianche"] = {
229210,
},
["Inizializzazione Piastrelle"] = {
229214,
},
["Mossa del Cavallo"] = {
229292,
},
["Mossa della Torre"] = {
229329,
229331,
229335,
229568,
},
["Mossa dell'Alfiere"] = {
229371,
229372,
},
["Mossa della Regina"] = {
229380,
229382,
229384,
229392,
229411,
},
["[DNT] Withered Drain Andaris"] = {
229409,
},
["Mosse del Re"] = {
229423,
},
["Mossa del Re"] = {
229424,
},
["Taglio Regale"] = {
229425,
229426,
},
["Pezzo degli Scacchi"] = {
229467,
},
["Mossa del Pezzo"] = {
229468,
},
["Mezzanotte"] = {
1242486,
1250088,
1250094,
1266382,
1266622,
},
["[DNT] Shield Link"] = {
229514,
},
["Cascata di Stelle"] = {
229738,
229741,
423617,
},
["Balzo Celeste: Helheim"] = {
229808,
},
["Raggio della Morte Arcano"] = {
229838,
},
["Controllo Vilmortaio"] = {
229995,
},
["Vildivoramento"] = {
230845,
230971,
},
["Lama della Forza"] = {
230050,
},
["Lancia d'Energia"] = {
230057,
},
["Affondo di Potere"] = {
230160,
},
["Mana Assorbito"] = {
230221,
},
["Mietitura Arcana"] = {
230244,
232665,
},
["Proiettore Barriera"] = {
230366,
230369,
},
["Recinzione Arcana"] = {
231948,
},
["Marchio della Preda"] = {
1231992,
},
["Vincitore"] = {
230406,
230448,
230449,
230450,
230451,
320672,
},
["Avvio Partita a Mago Minato"] = {
230459,
230461,
230462,
230463,
293516,
},
["Alacrità Temporale"] = {
230975,
},
["Emanazioni Arcane"] = {
231005,
},
["Languore Arcano"] = {
231174,
},
["Scatto Arcano"] = {
231208,
231209,
297909,
},
["Assalti a Cascata"] = {
231225,
231233,
231518,
},
["Meteora Arcana"] = {
231258,
231406,
231407,
231408,
},
["Sferza Arcanetica"] = {
231316,
},
["Compulsione Adulatoria"] = {
231315,
231331,
},
["Rocca Celeste"] = {
231335,
},
["Cavalcatura Fiera della Notte"] = {
231347,
},
["Scarica del Pozzo Oscuro"] = {
231737,
231741,
231742,
233545,
},
["Raffica Radiante"] = {
231455,
},
["Filo Esplosivo"] = {
1242834,
},
["Lama Divina"] = {
251605,
},
["Rottura Concentrazione"] = {
231559,
231563,
231920,
243820,
243821,
243822,
},
["Portale: Riva Dispersa"] = {
231757,
},
["Pronto per la Riva Dispersa"] = {
231760,
},
["Portal: The Broken Shore (Teleport)"] = {
231762,
},
["Folgore Prismatica"] = {
231914,
},
["Scintillio"] = {
355641,
1231309,
},
["Accelerazione Temporale"] = {
231980,
279067,
376908,
403912,
405671,
467768,
},
["Mantello delle Rune Scintillanti"] = {
241048,
241062,
},
["Attacco di Vilmagia"] = {
232259,
},
["Teletrasporto: Rocca della Notte"] = {
232457,
232539,
},
["Potere Fenomenale"] = {
232656,
361364,
},
["Teletrasporto: Prova del Valore"] = {
232892,
},
["Bombardamento di Vilfuoco"] = {
232898,
233743,
233751,
},
["Abbraccio dell'Eclissi"] = {
233263,
233264,
},
["Stella Frantumante"] = {
1265804,
},
["Ripristino Potere"] = {
233492,
},
["Infusione di Vilpotere"] = {
233601,
},
["Rinnovo degli Stirpevile"] = {
233645,
},
["Rabbia degli Stirpevile"] = {
233648,
},
["Protocollo di Purificazione"] = {
316970,
316971,
319349,
319350,
319351,
350534,
352538,
},
["Oscurità Soffocante"] = {
416238,
416857,
},
["Caos Indomabile"] = {
234059,
234062,
275148,
},
["Inizio Introduzione"] = {
234181,
},
["Dispersione Ombre"] = {
234529,
},
["Scenario Completato"] = {
234324,
},
["Psicoartigli"] = {
234461,
},
["Riva Dispersa (Teletrasporto)"] = {
234642,
235553,
},
["Portal: Crimson Thicket (Teleport)"] = {
234742,
},
["Portale: Bosco Cremisi"] = {
234744,
},
["Effusione Luminosa"] = {
234995,
},
["Epurazione Astrale"] = {
234998,
},
["Foruncolo in Fermentazione"] = {
235018,
},
["Singolarità Penetrante"] = {
235058,
235059,
},
["Energie d'Ombra"] = {
235091,
},
["Portal: The Dalaran Spire (Teleport)"] = {
235116,
},
["Portale: Guglia di Dalaran"] = {
235124,
236231,
},
["Aura Test"] = {
235200,
},
["Vilburrasca"] = {
235230,
},
["Barriera Prismatica"] = {
235450,
414663,
1239672,
1240881,
},
["Potenziamento Titanico"] = {
384999,
408183,
},
["Coniglio Esplosivo!"] = {
235669,
235792,
},
["Scegli una Carta!"] = {
235689,
235790,
},
["Carta Caricata"] = {
235709,
},
["Cronofase"] = {
235711,
236298,
236299,
},
["Vilintrappolamento"] = {
235959,
},
["Abolizione della Corruzione"] = {
236024,
236643,
},
["Lezioni sullo Spazio-Tempo"] = {
236176,
},
["Barra d'Energia dell'Egida"] = {
236421,
},
["Bruciore Lunare"] = {
236519,
},
["Faro Lunare"] = {
236712,
},
["Raffica Lunare"] = {
236717,
237351,
},
["Lama Spettrale"] = {
237633,
},
["Granata a Stordimento Arcana"] = {
237711,
237714,
},
["Detonazione Lunare"] = {
237782,
241043,
},
["Rabbia del Berserker"] = {
237947,
},
["Calamità Senza Pietà"] = {
243011,
387547,
},
["Invocazione Circadiana"] = {
240606,
},
["Spaziotempo"] = {
240689,
240692,
},
["Barriera Eterna"] = {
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
["Creazione Oggetto"] = {
238223,
238224,
},
["Trama Avvincente"] = {
238480,
},
["Biografia Ingannevole"] = {
238483,
238484,
},
["Marcia degli Avvizziti"] = {
238509,
238510,
238512,
},
["Frammenti di Mana Antichi"] = {
238546,
},
["Satira Soffocante"] = {
238678,
},
["Dissonanza"] = {
364447,
1249584,
1249585,
1295191,
},
["Lancio Tomo degli Orrori Arcani"] = {
239101,
239113,
240429,
242836,
242837,
},
["Teletrasporto: Caverna Super Segreta"] = {
239218,
239219,
},
["Assalto di Faglia"] = {
239657,
},
["Detonazione Nullificante"] = {
299925,
},
["Runa Mistica"] = {
240000,
},
["Dardo di Faglia"] = {
240050,
},
["Grazia di Elune"] = {
241204,
241206,
443046,
},
["Evocazione: Orrore Arcano"] = {
240439,
243107,
},
["Trappola di Aegwynn"] = {
240690,
},
["Bomba della Metamorfosi"] = {
240735,
240737,
},
["Magia Dissonante"] = {
240766,
},
["Zona di Distruzione della Sentinax"] = {
240865,
},
["Assalto Sanguinoso"] = {
240939,
},
["Teletrasporto: Cattedrale della Notte Eterna"] = {
240988,
},
["Teletrasporto: Tomba di Sargeras"] = {
240991,
},
["Teletrasporto: Harjatan lo Spiaccicatore"] = {
240992,
},
["Teletrasporto: Signora Sassz'ine"] = {
240993,
},
["Teletrasporto: Sorelle della Luna"] = {
240994,
},
["Teletrasporto: Ospite della Disperazione"] = {
240995,
},
["Teletrasporto: Inquisizione Demoniaca"] = {
240996,
},
["Teletrasporto: Ancella della Vigilanza"] = {
240997,
},
["Teletrasporto: Avatar Caduto"] = {
240998,
},
["Teletrasporto: Kil'jaeden"] = {
240999,
},
["Azzeramento"] = {
409349,
},
["Detonazione Toroidale"] = {
241044,
},
["Raffica Stellare"] = {
241059,
},
["Disco Volante di Khadgar"] = {
241084,
},
["Assalto Lunare"] = {
241105,
},
["Bomba Lunare"] = {
241170,
241172,
},
["Ferita Astrale"] = {
241175,
},
["Tiro Astrale"] = {
241213,
},
["Crescendo"] = {
328214,
328217,
336396,
336444,
351734,
},
["Protezione della Corte"] = {
241699,
},
["Occhio del Kirin Tor"] = {
241911,
},
["Accelerazione Astrale"] = {
242232,
1299501,
},
["Presenza Letale"] = {
242247,
},
["Annichilimento Arcano"] = {
272930,
272931,
},
["Grido delle Anime Perdute"] = {
242494,
},
["Infusione di Luna"] = {
242543,
},
["Vilfocus"] = {
1215708,
},
["Tempesta di Lame Ombrose"] = {
242556,
},
["Frantumazione Lame Ombrose"] = {
242557,
},
["Dardo Spettrale"] = {
242571,
},
["Vigore Demoniaco"] = {
242612,
},
["Scoperta!"] = {
242826,
},
["Furia Arcuata"] = {
242905,
},
["Evocazione: Mostruosità"] = {
242942,
242944,
},
["Fulmine della Viltempesta"] = {
242982,
243869,
243886,
243889,
},
["Portale per il Comando Avanzato"] = {
243340,
},
["Cerbottana"] = {
277409,
},
["Ti Tengo d'Occhio"] = {
243655,
},
["Laser Field - L to R"] = {
243834,
},
["Campo Laser"] = {
243842,
},
["Laser Field - Targeted"] = {
243851,
},
["Movimento dello Schermo"] = {
278233,
},
["Aspirato"] = {
1244511,
},
["Previdenza"] = {
244642,
},
["Eruzione Ombrosa"] = {
1269408,
1270212,
},
["Lame Affamate"] = {
244785,
257938,
},
["Nucleo del Vuoto"] = {
1282247,
1282248,
1282250,
},
["Portale: Tempio Nero"] = {
245111,
},
["Esplosione Entropica"] = {
1269378,
},
["Ora del Tè"] = {
1229293,
},
["Raggio Etereo"] = {
1227305,
},
["Teletrasporto: Ritorno a Karazhan"] = {
245588,
},
["Rabbia del Vuoto"] = {
1242956,
},
["Squartamento del Vuoto"] = {
277525,
},
["Residuo Oscuro"] = {
1233105,
},
["Esercito Spettrale di Norgannon"] = {
245921,
},
["Incursione della Linea di Faglia"] = {
246169,
},
["Globo della Deviazione"] = {
246775,
},
["Maledetto"] = {
1283470,
1283474,
},
["Vincolamento Infranto"] = {
246916,
246927,
246930,
},
["Larry Test Shake"] = {
246991,
},
["Forza Letale"] = {
355480,
355487,
},
["Vacuità Persistente"] = {
247788,
},
["Teletrasporto di Cromie"] = {
343942,
},
["Chiaro di Luna Irradiante"] = {
394121,
},
["Metamorfosi Critica"] = {
248888,
},
["Retroazione: Singolarità Arcana"] = {
249017,
},
["Porta dell'Armeria Aperta"] = {
249444,
},
["Sblocco Armeria del Triumvirato"] = {
249446,
},
["Macchinazioni di Aman'thul"] = {
250095,
250097,
},
["Granata d'Azerite"] = {
274686,
},
["Crolloastrale"] = {
250228,
},
["Scarica dell'Anima"] = {
1226091,
1226095,
1226117,
1297432,
1297433,
},
["Costruzione Arcana"] = {
250693,
},
["Copia Aspetto"] = {
1231374,
},
["Metamorfosi: Talbuk"] = {
251073,
},
["Taglio Arcanetico"] = {
251125,
},
["Whoosh!"] = {
251148,
251149,
275326,
275327,
275328,
},
["Dardo Onirico"] = {
251601,
},
["Lama dell'Annientamento"] = {
328880,
328971,
},
["Sovraccarico Elmion"] = {
252147,
},
["Difesa Arcanetica"] = {
252178,
},
["Assalto Onirico"] = {
252181,
},
["Lampo Arcanetico"] = {
252189,
},
["Guardia Magica Superiore"] = {
252198,
},
["Sbarramento Mistico"] = {
252204,
252205,
},
["Armi d'Acciaio"] = {
252214,
},
["Matrice d'Attacco"] = {
252247,
},
["Fluidità del Visir"] = {
252278,
},
["Gran Nova"] = {
252279,
},
["Elmion Scatenati"] = {
252281,
},
["Guida Cannone dei Bracescura"] = {
252288,
},
["Schianto Onirico"] = {
252313,
},
["Breccia d'Energia"] = {
252316,
},
["Paradosso Temporale"] = {
252487,
},
["Energia Irrequieta"] = {
252625,
},
["Teletrasporto: Seggio del Triumvirato"] = {
252631,
},
["Anomalia Onirica"] = {
252659,
},
["Raggio Cosmico"] = {
252707,
252729,
},
["Collasso Oscuro"] = {
1281123,
1281131,
1281194,
},
["Inevitabilità Imminente"] = {
253026,
},
["Esplosione Stellare"] = {
253061,
},
["Ciclo di Retroazione"] = {
253269,
},
["Precisione del Sommo Padre"] = {
253287,
253288,
},
["Scossa Fulminante"] = {
381816,
},
["Teletrasporto: Vilsegugi di Sargeras"] = {
253374,
},
["Teletrasporto: Concilio di Guerra"] = {
253377,
},
["Teletrasporto: Guardiana dei Portali Hasabel"] = {
253378,
},
["Teletrasporto: Eonar"] = {
253379,
},
["Teletrasporto: Imonar il Cacciatore d'Anime"] = {
253380,
},
["Prosciugamento Essenza Titanica"] = {
253405,
},
["Teletrasporto: Kin'garoth"] = {
253421,
},
["Teletrasporto: Congrega delle Shivarra"] = {
253422,
},
["Teletrasporto: Varimathras"] = {
253423,
},
["Teletrasporto: Aggramar"] = {
253424,
},
["Teletrasporto: Argus il Distruttore"] = {
253425,
},
["Teletrasporto: Antorus, il Trono Infuocato"] = {
253524,
},
["Scivolata Dimensionale"] = {
347407,
347408,
347410,
},
["Spirito di Khaz'goroth"] = {
253881,
},
["Spirito di Aman'thul"] = {
253949,
},
["Spirito di Norgannon"] = {
253950,
},
["Spirito di Golganneth"] = {
253951,
},
["Nube di Confusione"] = {
254122,
254125,
},
["Manto degli Echi Arcani Sovraccaricato"] = {
254161,
},
["Fauci Scheggiate"] = {
277309,
},
["A Cavallo di Radinax"] = {
254372,
},
["Sferzata Oscura"] = {
317959,
338917,
},
["Assalti Squarcianti"] = {
277312,
},
["Dono della Regina"] = {
302269,
302271,
},
["Metamorfato"] = {
255228,
},
["Vulnerabilità all'Arcano"] = {
302999,
323692,
326127,
340533,
362837,
},
["Grimorio Postale"] = {
255661,
},
["Potere Cosmico"] = {
255935,
},
["Dissoluzione Camuffamento"] = {
309749,
339783,
},
["Sequenza di Inizializzazione"] = {
256397,
},
["Impulso di Rioriginazione"] = {
256393,
256396,
},
["Legaccio"] = {
256450,
},
["Armature d'Acciaio"] = {
256454,
},
["Ride Vehicle (Rope)"] = {
256491,
},
["Cristallo Focalizzante"] = {
461257,
},
["Comando di Norgannon"] = {
256836,
},
["Sette Fortunati"] = {
257117,
},
["Taglio Maledetto"] = {
257168,
},
["Tempesta Selvaggia"] = {
257170,
275775,
},
["Artiglio Spinoso"] = {
277395,
},
["Missili Arcani di Norgannon"] = {
257243,
},
["Marciume di Terra"] = {
277649,
277650,
},
["Dadi Truccati: Medusa"] = {
257458,
},
["Risveglio degli Sferzamaree"] = {
257491,
},
["Teletrasporto: Atal'dazar"] = {
272256,
},
["Teletrasporto: Covo della Libertà"] = {
272262,
},
["Zona d'Apocalisse"] = {
258034,
},
["Occhio di Vol'jamba"] = {
258106,
},
["Spine Impalanti"] = {
277415,
},
["Difese Resilienti"] = {
258387,
},
["Alture del Crepuscolo"] = {
1219112,
},
["Rottura Essenza"] = {
258860,
320338,
},
["Scia di Rovina"] = {
258883,
},
["Spezzaonde"] = {
277216,
},
["Barriera Vudù"] = {
259233,
},
["Guida Cannone di Colle Vigile"] = {
259311,
},
["Zona di Sabbia"] = {
413329,
413332,
},
["Teletrasporto: Telogrus"] = {
259377,
},
["Sigillo"] = {
395485,
},
["Teletrasporto: Terre Spettrali"] = {
259553,
},
["Bloodbound Ledger - Missile - Left Hand - SCS"] = {
259588,
},
["Bloodbound Ledger - Missile - Right Hand - SCS"] = {
259591,
},
["Caduta Divertente di Volapiume"] = {
259658,
},
["Lama Massiccia"] = {
277373,
},
["Fiducia Perduta"] = {
322818,
},
["Nessun Trucco!"] = {
259977,
},
["Assalto Perspicace"] = {
259990,
},
["Arcane Cosmetic"] = {
260259,
},
["Scudo di Forza"] = {
260371,
260506,
},
["Sparastelle"] = {
282766,
},
["Iride Focalizzante"] = {
370843,
370844,
1232411,
1232412,
1244514,
1250185,
},
["Teletrasporto: Velo del Destino - Isola 1"] = {
260866,
260867,
},
["Radice Strisciante"] = {
261497,
},
["Giocattolo per Gatto Perduto"] = {
261361,
261362,
},
["Unghiata di Mana"] = {
261365,
},
["Globo Inquietante"] = {
261370,
},
["Setacciamento Sabbia"] = {
387217,
},
["Colpo di Sciabola"] = {
277399,
},
["Assalto Caricato"] = {
365572,
},
["Guida Demolitore"] = {
262376,
},
["Burning Adrenaline"] = {
262666,
},
["Attacco delle Tenebre"] = {
277523,
},
["Sferzata Mentale"] = {
262794,
1215916,
},
["Lancio Penna"] = {
262890,
},
["Deadliest Cache: Summon Sinker"] = {
278522,
},
["No Movement Spell Aura"] = {
262923,
},
["No Arc Blade Spell Aura"] = {
262943,
},
["Dardo Stordente"] = {
277356,
},
["Matrice d'Alimentazione"] = {
263372,
263420,
263426,
263433,
},
["Lancio Matrice d'Alimentazione"] = {
263416,
},
["Fisiologia Imperfetta"] = {
263436,
},
["Detonazione di Rioriginazione"] = {
263503,
273251,
281444,
},
["Pelle d'Ossidiana"] = {
306005,
306070,
314803,
314907,
},
["Turbine Elementale"] = {
268956,
},
["Contrappeso"] = {
264351,
264352,
264353,
},
["Sete del Predatore"] = {
1213511,
1215617,
1220714,
},
["Arcano Antico"] = {
264672,
264673,
304048,
},
["Scintilla Titanica"] = {
264954,
},
["Venti dell'Inverno"] = {
357348,
},
["Galvanizzazione"] = {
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
["Scintilla Caotica"] = {
325427,
326386,
},
["Infusione: Intelletto"] = {
266488,
},
["Consumo Ombre"] = {
267015,
},
["Vigore del Vuoto"] = {
1241715,
},
["Guida Unità Meccanica"] = {
267443,
},
["Krolusk da Battaglia"] = {
267456,
272731,
},
["Teletrasporto: Silitus"] = {
270193,
305296,
},
["Portale: Zuldazar"] = {
267663,
268778,
299895,
},
["Griglia di Difesa"] = {
267821,
},
["Portale: Boralus"] = {
267877,
268969,
281400,
288621,
299651,
},
["Risucchiamento Sputainchiostro"] = {
267917,
267918,
},
["Raggio Difensivo di Uldir"] = {
268253,
275432,
275445,
284631,
},
["Raffica del Terrore"] = {
268443,
268940,
281393,
},
["Protocollo per Riparazioni d'Emergenza"] = {
268444,
1214708,
},
["Seat 1 Jamboya's Boat"] = {
268726,
268729,
},
["Ordigno Instabile"] = {
268774,
269015,
},
["Portale: Sala della Comunione"] = {
268780,
},
["Scarica di Cannone"] = {
268865,
268872,
},
["Mente Stimolata"] = {
268880,
},
["Ordigno Pesante"] = {
273716,
273718,
273720,
273721,
280934,
},
["Scudo al Plasma Miniaturizzato"] = {
269120,
},
["Resa al Vuoto"] = {
1261423,
1261442,
},
["Raccolta Matrice d'Alimentazione"] = {
269455,
},
["Treruote da Guerra"] = {
269564,
269868,
},
["Detonazione d'Azerite"] = {
272343,
282694,
283363,
283367,
},
["Portale: Assedio di Lordaeron"] = {
269811,
},
["Raggio di Metamorfosi"] = {
269903,
},
["Dislocazione Verticale"] = {
269925,
276722,
},
["Teletrasporto: Zuldazar"] = {
271204,
},
["Utilizzo Carro"] = {
319356,
},
["Fase Instabile"] = {
270429,
},
["Missile Spiritico"] = {
1215038,
},
["Effusione d'Azerite"] = {
302799,
302800,
},
["Raffica d'Azerite"] = {
271933,
271934,
},
["Percussione Arcana"] = {
425706,
},
["Bestia da Guerra Kodo"] = {
270984,
},
["Teletrasporto: Kul Tiras"] = {
271210,
282609,
},
["Selezione"] = {
1245453,
1245455,
},
["Contusione Elementale"] = {
271713,
},
["Cannone d'Azerite"] = {
277751,
277752,
284577,
286915,
286916,
304188,
304200,
},
["Teletrasporto: Requie dei Re"] = {
272261,
1289778,
},
["Teletrasporto: Santuario della Tempesta"] = {
272263,
},
["Teletrasporto: Assedio di Boralus"] = {
272264,
272265,
},
["Teletrasporto: Tempio di Sethraliss"] = {
272267,
1289782,
},
["Teletrasporto: Vena Madre"] = {
272268,
},
["Teletrasporto: Grottamarcia"] = {
272269,
},
["Teletrasporto: Tol Dagor"] = {
272270,
},
["Teletrasporto: Maniero dei Crestabianca"] = {
272271,
},
["Teletrasporto: Uldir"] = {
272280,
},
["Teletrasporto: M.A.D.R.E."] = {
272288,
},
["Teletrasporto: Elementale del Sangue"] = {
272289,
},
["Teletrasporto: Zek'voz"] = {
272290,
},
["Teletrasporto: Divoratore Fetido"] = {
272291,
},
["Teletrasporto: Zul"] = {
272292,
},
["Teletrasporto: Mythrax"] = {
272293,
},
["Teletrasporto: G'huun"] = {
272294,
},
["Ricordo Infranto"] = {
366400,
},
["Espulsione Azerite"] = {
272342,
},
["Sfiato d'Azerite"] = {
272350,
},
["Artiglieria Individuata"] = {
272421,
272422,
272426,
471578,
471580,
},
["NOT USED"] = {
276704,
},
["Scia di Stella"] = {
272873,
},
["Azerite"] = {
275760,
275762,
295051,
296707,
302867,
},
["Matrice Instabile"] = {
273203,
},
["Aura Impresa"] = {
273224,
},
["Seat 1 Bunny Bubble"] = {
273304,
},
["Colpo di Genio"] = {
273329,
288466,
461261,
461531,
},
["Potenza della Luna"] = {
288216,
},
["Teletrasporto: Boralus"] = {
281403,
},
["Assalto della Luna"] = {
273901,
},
["Profondità Crescenti"] = {
277601,
277603,
},
["Dardo Oscuro"] = {
317956,
},
["Seat 1 Boat (Horde)"] = {
274160,
},
["Sabbie Mutevoli"] = {
413984,
},
["Seat 1 Boat (Alliance)"] = {
274491,
},
["Eruzione della Matrice"] = {
274534,
274536,
},
["Pozione d'Azerite"] = {
274688,
},
["Urto Furente"] = {
368376,
368377,
},
["Armatura dello Spirito"] = {
274969,
},
["Interruzione Combattimento"] = {
274985,
274988,
},
["Pelle Runica"] = {
275140,
},
["Soffio Fatato"] = {
280620,
280621,
},
["Seat 1 Void Bunny"] = {
275275,
},
["Fumo d'Azerite"] = {
275613,
},
["Sferzastrade Massiccio"] = {
275884,
275885,
},
["In Sella all'Alalesta"] = {
276761,
},
["Dissolvimento Furtività"] = {
276679,
},
["Ride Vehicle"] = {
283807,
289331,
289332,
},
["Scarica Arcuata"] = {
276791,
276829,
276834,
},
["Portale: Rovotorto"] = {
277125,
},
["Portale: Fiordo Echeggiante"] = {
277126,
},
["Fregio del Gladiatore"] = {
277181,
345230,
},
["Dardo di Geloincanto"] = {
277218,
},
["Furiaincanto"] = {
277221,
},
["Proiettili d'Azerite"] = {
277251,
277252,
280610,
280611,
288142,
288143,
},
["Distruzione Arcanetica"] = {
277281,
},
["Dardo del Sangue Magico"] = {
277308,
},
["Soffio di Tuonoincanto"] = {
277361,
},
["Soggiogamento Potenziato"] = {
277365,
},
["Trap - Ride"] = {
277377,
},
["Schianto d'Incantesimo"] = {
277391,
},
["Spine Impalanti d'Azerite"] = {
277414,
},
["Tiro d'Azerite"] = {
277441,
299723,
},
["Artiglieria d'Azerite"] = {
277465,
},
["Runa dell'Accelerazione"] = {
277484,
277485,
},
["Nova del Sangue Magico"] = {
277633,
},
["Furia Infinita"] = {
413622,
413623,
},
["Override Display Power"] = {
394104,
},
["Scheggia Lunare"] = {
279641,
},
["Conoscenza Proibita"] = {
371352,
371356,
371357,
371358,
389842,
394766,
},
["Teletrasporto: Roccavento, Porto"] = {
278851,
},
["Armamento Mistico Animato"] = {
279057,
279059,
},
["Apocalisse Efficiente"] = {
280267,
280268,
280269,
},
["Backup Spell [DNT]"] = {
358668,
358669,
359066,
359067,
359068,
},
["Portale: Astranaar"] = {
279624,
},
["Accelerazione del Fato"] = {
279787,
279794,
279801,
279805,
},
["Dentro Spud"] = {
279819,
},
["Dentro Donk"] = {
279832,
},
["Potenziamento Cuore"] = {
279990,
280025,
280028,
280102,
280442,
280584,
},
["Vendetta Rapida"] = {
280288,
280289,
280290,
280291,
},
["Don't Stalk Me"] = {
280315,
280318,
280319,
280339,
280343,
280344,
},
["Salva d'Azerite"] = {
280418,
280612,
288144,
},
["Matrice Laser"] = {
280705,
},
["Visione del Tempo"] = {
280641,
},
["Conoscenza Almanacco \"Addio Api\""] = {
280670,
},
["Occhio Critico di Landoi"] = {
280672,
},
["Spirito dei Kaldorei"] = {
281126,
},
["Portale: Dazar'alor"] = {
281402,
},
["Teletrasporto: Dazar'alor"] = {
281404,
},
["Sguardo Indagatore di Landoi"] = {
281545,
},
["Epifania di Landoi"] = {
281546,
},
["Modulo di Precisione"] = {
281791,
},
["Iterazione Condensatore"] = {
281792,
},
["Dispositivo d'Efficienza"] = {
281794,
},
["Circuito Flessibile"] = {
281795,
},
["Carica d'Azerite"] = {
454439,
},
["Disturbatore Robotico"] = {
281944,
290091,
},
["Chimera dei Kaldorei"] = {
282301,
},
["Utilizzo Cannoni della Nave"] = {
282357,
},
["Richiamo Temporale"] = {
282506,
},
["Portale: Antica Via del Mercante"] = {
282603,
},
["Detonazione d'Azerite Instabile"] = {
282624,
},
["Fiotto Lunare"] = {
282763,
},
["Pelle di Naga"] = {
282771,
298461,
},
["Luce Fatata"] = {
282798,
},
["Processo di Fuoco"] = {
284058,
},
["Scossa!"] = {
1294992,
1294995,
},
["Sfasamento Temporale Instabile"] = {
284206,
},
["Reindirizzamento Magico"] = {
284264,
},
["Vincolamento Anime"] = {
1231130,
},
["Bagliore Tombale"] = {
284796,
},
["Cadenza dei Senzaossa"] = {
284797,
},
["Luce Stellare Pietrificante"] = {
285441,
},
["Frammento di Vesara"] = {
285724,
287498,
},
["Utilizzo Carovana"] = {
286224,
},
["Maledizione del Gladiatore"] = {
363715,
},
["Posseduto dal Mietitore"] = {
286406,
},
["Teletrasporto: Meccatork"] = {
286519,
},
["Munizioni d'Azerite"] = {
286801,
},
["Scettro Potenziante"] = {
286849,
},
["Portale: Porto di Zandalar"] = {
286854,
},
["Fenditura Congelata"] = {
287084,
},
["Generatore di Tunnel Spaziotemporali"] = {
287098,
287226,
287952,
288232,
},
["Forza Incantesimo Gemello Malvagio"] = {
287222,
},
["Fonte di Mana"] = {
287261,
},
["Fine Inevitabile"] = {
1261409,
},
["Dislocazione Caotica"] = {
289383,
},
["Aspirizzatore d'Azerite"] = {
287635,
},
["Schegge del Caos"] = {
387387,
},
["Meteora del Caos"] = {
288081,
288082,
},
["Rapidità di Pensiero"] = {
288126,
},
["Rallentamento Superiore"] = {
288599,
},
["Immagine Prismatica"] = {
288715,
288734,
288747,
289589,
},
["Assalto dell'Eclissi"] = {
288891,
},
["Ritorno Vitale Arcano"] = {
1295980,
},
["Cavalcare con Stile"] = {
289433,
1213951,
},
["Generatore del Campo di Difesa"] = {
289737,
},
["Chiaro di Luna Rovente"] = {
289774,
},
["Assalto Calante"] = {
289822,
},
["Ira Notturna"] = {
289823,
},
["Decreto della Regina: Sovraccarico"] = {
290027,
},
["Nucleo Purificato"] = {
361489,
},
["Fioritura"] = {
413544,
413547,
413617,
},
["Furia della Guerriera della Notte"] = {
290285,
},
["Fulminatore 5000"] = {
290525,
},
["Detonazione Sinistra"] = {
291406,
},
["Vampata Arcana"] = {
1222202,
},
["Scudo Impenetrabile Organico Arcano"] = {
291838,
},
["Consegna Speciale di Ricket"] = {
292672,
},
["Campo di Annullamento"] = {
303848,
303850,
},
["Raffica d'Energia"] = {
292713,
368076,
368077,
404807,
},
["Portale: Ambasciata di Roccavento"] = {
293013,
1242136,
},
["Protezione Incrollabile"] = {
293030,
296003,
296004,
296031,
296032,
310422,
310426,
},
["Impulso di Soppressione"] = {
293031,
296203,
300009,
300010,
},
["Detonazione d'Energia"] = {
360644,
385959,
448219,
1242273,
},
["Dematerializzatore Armonico"] = {
293512,
306393,
312058,
},
["Detonazione dell'Essenza"] = {
359618,
361519,
369299,
392268,
417402,
430835,
},
["Velocizzazione"] = {
1260647,
},
["Energia in Eccesso"] = {
1297960,
},
["Dissanguato"] = {
356372,
},
["Scossa Elettrostatica"] = {
1229510,
},
["Desincronizzazione"] = {
362313,
},
["Sabbia in Fase"] = {
294493,
},
["Furto del Tempo"] = {
294499,
294500,
294502,
},
["Mano di Navarrogg"] = {
294729,
},
["Miscela Instabile"] = {
1246605,
},
["Scaricatore di Forza"] = {
294897,
},
["Sfera della Soppressione"] = {
294909,
294912,
},
["Dadi Magici"] = {
295062,
},
["Cervello Galattico"] = {
295064,
},
["Rallentamento Rototamento"] = {
295109,
295150,
},
["Evasione Astuta"] = {
295110,
},
["Premi Scintillanti"] = {
295112,
},
["Lama Scintillante"] = {
295113,
},
["Nervi Saldi"] = {
295127,
},
["Neutralizzazione Minaccia"] = {
350496,
350498,
350502,
356090,
356103,
},
["Braccialetto dello Scudo"] = {
295145,
},
["Teletrasporto: Sale Scarlatte"] = {
295330,
},
["Fantaplasma Protettivo"] = {
295969,
295971,
},
["Eco di Azeroth"] = {
295980,
},
["Guscio Guardiano"] = {
296038,
296104,
310425,
310442,
310443,
},
["Impulso Oscuro"] = {
328137,
},
["Artificio del Tempo"] = {
296081,
296089,
296091,
296102,
296103,
299885,
299887,
},
["Immobilità"] = {
296094,
299882,
299883,
},
["Trappola della Burrasca"] = {
296506,
296508,
296509,
300098,
},
["Detonazione A.T.O.M.I.C.A. v2"] = {
296533,
296541,
304719,
},
["Dislocazione Temporale"] = {
299139,
411023,
418085,
418086,
418091,
},
["Separazione dei Poteri"] = {
296704,
296716,
},
["Disco dei Guardiani"] = {
296721,
},
["Modulo d'Intrappolamento A.T.O.M.I.C.A."] = {
296801,
296803,
},
["Potere Scatenato"] = {
296894,
302465,
},
["A.T.O.M.I.C.A. Stravagante"] = {
296925,
296927,
296928,
},
["Azerite Elettrostatica"] = {
296944,
},
["Azerite Esposta"] = {
297201,
297203,
297206,
},
["Ranghi Serrati"] = {
303227,
},
["Bombone di Mordichiappe"] = {
297974,
},
["Raggio del Caos"] = {
298079,
},
["Fuga di Energie"] = {
298159,
298171,
298214,
298236,
298322,
298323,
},
["Potenziamento!"] = {
467063,
},
["Lancia Caricata"] = {
321034,
322137,
},
["KRISPYR"] = {
298326,
},
["Potere dell'Essenza"] = {
298423,
},
["Globi Arcani"] = {
298787,
},
["Fantaplasma Astrale"] = {
298789,
},
["Guida Modello W"] = {
299134,
},
["Immune"] = {
299144,
},
["Arcano Instabile"] = {
382055,
1232900,
},
["Marcia!"] = {
303480,
305399,
},
["Sanzione"] = {
299276,
},
["Portale: Nazjatar"] = {
299873,
300292,
},
["Fallimento Catastrofico"] = {
385572,
},
["Teletrasporto: Operazione: Meccagon"] = {
300433,
},
["Teletrasporto: Uscita Spedizione di Meccagon"] = {
300481,
},
["Portale della Realtà"] = {
300584,
302219,
},
["Teletrasporto: Radiosità di Azshara"] = {
300710,
},
["Teletrasporto: Behemoth Acquanera"] = {
300711,
},
["Teletrasporto: Dama Bracescura"] = {
300712,
},
["Teletrasporto: Anfratto delle Uova"] = {
300713,
},
["Teletrasporto: Concilio dei Naga"] = {
300720,
},
["Teletrasporto: Za'qul"] = {
300723,
},
["Teletrasporto: Azshara"] = {
300724,
},
["Teletrasporto: Incursione di Nazjatar"] = {
300775,
},
["[DNT] Knockback"] = {
1231114,
},
["Rapito"] = {
346176,
},
["Ripetizione Prestazione"] = {
301169,
304410,
},
["Scarica Controllata"] = {
301424,
301425,
305787,
},
["Legame d'Anima"] = {
1243162,
},
["Razzo di Norbit"] = {
302022,
302147,
},
["[DNT] Teleport"] = {
467226,
470798,
470860,
472066,
},
["Aracnoprole Scatenata"] = {
302171,
302176,
302177,
},
["Caos Prossimale"] = {
302191,
302193,
302203,
302207,
},
["Immagine Instabile"] = {
302280,
},
["Bullone Scisso"] = {
302282,
},
["Immagine Arcana"] = {
302410,
1297745,
},
["Utilizzo Base delle Miniature di Azeroth"] = {
302414,
},
["Teletrasporto: Palazzo Eterno"] = {
302415,
},
["Apparizione Thalyssra"] = {
302492,
},
["Miniature di Azeroth - Seconda Possibilità"] = {
302501,
},
["In Guardia"] = {
302761,
302762,
},
["Schegge d'Azerite"] = {
302816,
302819,
},
["Scudo Inesauribile"] = {
302878,
},
["Efficacia del Prodigio"] = {
302995,
303017,
303018,
},
["Cuore Arcano"] = {
303209,
303210,
},
["Regno della Bizzarria"] = {
303266,
},
["Risonanza Intralciante"] = {
303316,
303318,
},
["Trasporto Azerite Grezza"] = {
303408,
303423,
},
["Lancio Azerite Grezza"] = {
303427,
},
["Tempesta dell'Eterno"] = {
303722,
303725,
303726,
303731,
},
["Pioggia Arcana"] = {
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
["Anello degli Amanti Maledetti"] = {
304924,
304925,
},
["Spuntone Arcano"] = {
304186,
},
["Sfinimento Arcano"] = {
304482,
},
["Sovraccarico Magico"] = {
304738,
},
["Echi di Mardivas"] = {
304927,
},
["Rintocco Divino"] = {
304971,
},
["Pergamena di Elchaver"] = {
305006,
305007,
},
["Lente di Elchaver"] = {
305052,
305053,
308193,
352072,
352099,
355698,
355699,
},
["Accordo del Prigioniero"] = {
305293,
305295,
},
["Utilizzo Yak"] = {
305782,
},
["Chiusura Arcana"] = {
305885,
},
["Rituale Proibito"] = {
306290,
},
["Mana Proibito"] = {
306295,
306296,
310611,
315305,
315306,
},
["Slancio Spettrale"] = {
306538,
},
["Vallata della Purezza"] = {
306701,
307065,
},
["Decreto Elisio"] = {
306830,
307046,
327839,
339893,
339894,
394985,
},
["Dono del Vuoto"] = {
1272847,
},
["Pozione di Lucidità Temporanea"] = {
307423,
},
["Scintilla Radiante"] = {
307443,
307747,
314450,
376103,
376105,
},
["Vulnerabilità alla Scintilla Radiante"] = {
307454,
376104,
},
["Lancia del Bastione"] = {
307865,
307871,
307954,
307961,
307963,
},
["Spear of Bastion Visual"] = {
308062,
358785,
358789,
},
["Freccia Risonante"] = {
308491,
308495,
308498,
314559,
},
["Supersollevamento"] = {
308791,
},
["Campo di Proiezione Mentale"] = {
308973,
},
["Lancia di Agthia"] = {
309555,
},
["Vigore Asceso"] = {
383892,
},
["Porta della Fuga"] = {
309963,
321335,
},
["Security Bypassed Visual"] = {
310328,
},
["Armi dell'Ordine"] = {
310454,
311054,
311075,
311123,
314473,
387181,
387184,
},
["Stivali Ridistributori dell'Impeto"] = {
322227,
},
["Cannone del Disturbatore Gravimetrico"] = {
321635,
},
["Sfasatore Dimensionale"] = {
321405,
321422,
},
["Elettrosalto"] = {
321419,
},
["Restituitore di Danni"] = {
321473,
},
["Radiosità di Azeroth"] = {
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
["Eruzione d'Animum"] = {
323373,
331997,
},
["Contusione Caricata"] = {
368465,
368712,
382768,
382780,
382783,
},
["Dardo d'Animum"] = {
343622,
364236,
364241,
},
["Teletrasporto: Incursione di N'zoth"] = {
311219,
},
["Teletrasporto: Irathion"] = {
311227,
},
["Teletrasporto: Maut"] = {
311228,
},
["Teletrasporto: Profeta Skitra"] = {
311230,
},
["Teletrasporto: Ka'zir e Zek'tix"] = {
311232,
},
["Teletrasporto: Inquisitrice Oscura Xanesh"] = {
311233,
},
["Teletrasporto: Vexiona"] = {
311234,
},
["Teletrasporto: Shad'har l'Insaziabile"] = {
311235,
},
["Teletrasporto: Il'gynoth, Corruzione Rinata"] = {
311236,
},
["Teletrasporto: Ra-Den il Detronizzato"] = {
311237,
},
["Teletrasporto: Drest'agath"] = {
311238,
},
["Teletrasporto: Carapace di N'zoth"] = {
311239,
},
["Teletrasporto: Mente di N'zoth"] = {
311240,
},
["Totem del Vespro"] = {
311293,
324386,
324519,
324520,
324522,
324549,
356790,
356791,
},
["Intento Instabile"] = {
311638,
},
["Balzo Celeste: Radure di Tirisfal"] = {
311695,
},
["Battito del Cuore Oscuro"] = {
312183,
},
["Cuore Fosco"] = {
312186,
},
["Incatenamento Immeritevoli"] = {
312202,
},
["Obolo"] = {
312321,
312379,
312397,
312420,
314462,
},
["Sguardo dell'Inquisitore"] = {
386401,
386402,
386448,
},
["Dono degli Ascesi"] = {
325013,
},
["Rimprovero Rimbombante"] = {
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
["Sputo d'Animum"] = {
313031,
},
["Bombardamento dei Kyrian"] = {
323518,
},
["Giavellotto dell'Animum"] = {
313338,
},
["Colpo a Spazzata"] = {
352674,
},
["Esaurimento d'Animum"] = {
313439,
335158,
335159,
335160,
335161,
344421,
344422,
},
["Globo Energizzato"] = {
384651,
},
["Death-Triggered Anima Bomb"] = {
313576,
},
["Nobile Destriero"] = {
313715,
},
["Preghiera del Mago"] = {
335752,
},
["Spezzaspirito"] = {
417569,
417577,
417582,
417590,
1250010,
},
["Dubbio Persistente"] = {
322817,
},
["Potere Mutevole"] = {
382440,
382445,
},
["Specchi del Tormento"] = {
345417,
},
["Esplosione di Potere"] = {
314823,
},
["Scarica di Luce"] = {
314935,
361316,
},
["Corona dei Mietitori"] = {
332853,
},
["Dardo Prode"] = {
315454,
342168,
348019,
},
["Criticità"] = {
1281178,
1281184,
1284702,
},
["Riflesso Astrale"] = {
316367,
},
["Riflesso d'Ombrofuoco"] = {
316386,
},
["[DNT] Ride Vehicle"] = {
1281731,
1296129,
},
["Raffica d'Animum"] = {
316886,
337970,
339025,
},
["Portale: Corona di Ghiaccio"] = {
316980,
},
["Stelle Infinite"] = {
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
["Veleno Toccato dalla Fauce"] = {
317626,
},
["Veleno Insidioso"] = {
317661,
323636,
357532,
},
["Fardello della Conoscenza"] = {
317963,
},
["Assalto Schiacciante"] = {
317985,
335531,
336447,
},
["Orizzonte degli Eventi"] = {
362206,
363735,
411164,
1233968,
},
["Sovraccarico d'Animum"] = {
324307,
},
["Sfera Purificante"] = {
319142,
},
["Esplosione dell'Animum"] = {
337210,
339450,
},
["Calice Traboccante"] = {
357747,
},
["Prosciugamento dello Spirito"] = {
319563,
},
["Trappola della Dislocazione"] = {
320834,
},
["Turbinio d'Animum"] = {
319623,
},
["Impeto d'Essenza"] = {
320862,
},
["Soffio dell'Animum"] = {
319910,
},
["Animum Crepitante"] = {
319995,
320006,
},
["Portale: Piani di Oribos"] = {
320076,
},
["Portal: Oribos Floors - Down"] = {
320082,
},
["Portale: Oribos"] = {
320160,
344597,
344598,
359102,
359473,
},
["Portale: Santuario di Selvarden"] = {
320166,
},
["Stratagemma Esplosivo"] = {
320230,
320232,
},
["Esplosione Dislocata"] = {
320329,
320723,
320727,
320730,
},
["Frastornamento!"] = {
320640,
},
["Rivelazione!"] = {
320641,
},
["Evocazione: Cristallo Energetico"] = {
320787,
326899,
},
["Paradosso dello Spezzatempo"] = {
356346,
},
["Campo dell'Animum"] = {
323792,
333153,
345535,
345536,
},
["Magia Concentrata"] = {
321358,
321363,
334180,
},
["Ricarica Animum"] = {
327416,
},
["Adepto del Mana"] = {
321526,
},
["Dardo Fatato"] = {
337406,
},
["Caccia al Portatore"] = {
321759,
329779,
},
["Ordigno Empireo"] = {
323372,
345540,
},
["Stratagemma Esplosivo Localizzato"] = {
342961,
342962,
},
["Lama dell'Animum"] = {
322146,
},
["Giavellotto Caricato"] = {
322193,
325359,
327135,
337484,
338352,
},
["Corsa delle Carriole"] = {
337338,
},
["[DNT] Periodic Dummy Ping + Threat Mod"] = {
322349,
353080,
},
["Supporto Aereo"] = {
322435,
},
["Carica del Sogno"] = {
322745,
338800,
},
["Raffica Fervente"] = {
322772,
},
["Alafuriosa"] = {
324919,
},
["Lancia dell'Arconte"] = {
351488,
352719,
352720,
},
["Runa d'Animum"] = {
322940,
323002,
323050,
338803,
340731,
340732,
340740,
345463,
},
["Esplosione d'Animum"] = {
323011,
323060,
327274,
327275,
},
["Risonanza Malefica"] = {
323096,
},
["[DNT] Missile"] = {
323094,
323099,
},
["Tempesta di Stelle d'Animum"] = {
323123,
323133,
323136,
345493,
345498,
345504,
},
["Tono Puro"] = {
323132,
},
["Sbudellamento dell'Animum"] = {
323155,
},
["Rinnovo dell'Animum"] = {
323229,
338802,
},
["Sentenza di Xandria"] = {
323366,
},
["Ira di Xandria"] = {
323367,
},
["Portale della Necropoli"] = {
323585,
},
["Sputo Toccato dalla Fauce"] = {
323642,
},
["Impatto Residuo"] = {
323739,
},
["Visione Effimera"] = {
323741,
},
["Cercatore Oscuro"] = {
323804,
},
["Barra di Carica dello Stratagemma Esplosivo"] = {
323812,
},
["Barra di Energia dello Stratagemma Esplosivo"] = {
323815,
},
["Morte di un Progenitore"] = {
323995,
},
["Portale: Selvarden"] = {
324015,
},
["Cella di Contenimento"] = {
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
["Sbarramento Attenuato"] = {
324370,
342654,
},
["Fontana dell'Animum"] = {
328472,
},
["Lancia Caricata ad Animum"] = {
324483,
},
["Marcia Prensile"] = {
324509,
324510,
324512,
},
["Frecce d'Animum"] = {
324541,
},
["Urto Caricato"] = {
324608,
},
["Freccia d'Animum"] = {
324661,
324664,
},
["Plasma Ionizzato"] = {
324662,
},
["Nova Ascesa"] = {
325020,
325041,
},
["Fiamma Valorosa"] = {
325119,
327131,
342543,
},
["Glifo della Distruzione"] = {
325236,
325324,
325331,
325361,
},
["Tiro d'Animum"] = {
325233,
},
["Detonazione Rallentante"] = {
325256,
},
["Detonazione Ascesa"] = {
325283,
325315,
},
["Tiro a Legaccio"] = {
325312,
325336,
325362,
325369,
325425,
327806,
345045,
},
["Eruzione Ascesa"] = {
325326,
347625,
},
["Frammenti Distruttivi"] = {
325351,
325357,
},
["Fardello della Rabbia"] = {
325385,
},
["Tethering Shot Stacking Slow"] = {
325397,
},
["Scintilla d'Ultraluce"] = {
325399,
350796,
355922,
},
["Rilascio Fardelli"] = {
325498,
},
["Rilascio Fardello"] = {
325544,
},
["Volontà Immortale"] = {
325564,
325568,
325570,
},
["Giavellotti Leali"] = {
325591,
327132,
},
["Collasso Cosmico"] = {
1234265,
1234269,
},
["Teletrasporto: Sale della Redenzione"] = {
348534,
},
["Picked Up Orb Cosmetics"] = {
325954,
},
["Ricordi Infranti"] = {
326123,
326124,
},
["Ricordo Penetrante"] = {
329437,
},
["Chaotic Spark Proc Aura"] = {
326391,
},
["Raffica di Giavellotti Leali"] = {
326392,
326393,
},
["Vincolo Potenziato"] = {
326446,
326462,
326647,
},
["Teletrasporto: Oribos"] = {
326498,
326524,
329260,
329263,
329264,
339944,
344587,
347650,
347652,
347657,
347661,
},
["Tono Calmante"] = {
326552,
326555,
},
["Furto di Ricordi"] = {
326619,
326633,
},
["Potenziamento Affine"] = {
327022,
327139,
338411,
338525,
344991,
},
["Protezione Affine"] = {
327037,
},
["Focus Affine"] = {
327071,
327148,
327149,
},
["Carica d'Animum"] = {
327246,
327247,
327248,
327249,
327251,
327252,
327253,
},
["Marchio del Pentimento"] = {
327255,
},
["Sfiato d'Animum"] = {
327256,
},
["Detonazione d'Animum Caricata"] = {
327262,
},
["Arma Infusa"] = {
327331,
327653,
},
["Pugno Ribelle"] = {
327413,
},
["Lancia Nera"] = {
327481,
},
["Conflitto Interiore"] = {
327647,
327648,
},
["Salva Oscura"] = {
327693,
},
["Crystal of Phantasms Cosmetics"] = {
327886,
},
["Cristallo di Fantasmi"] = {
327887,
328133,
},
["Spiriti Sfuggenti"] = {
340758,
},
["Oribos Intro - Teleport to Arbiter's Room"] = {
328075,
},
["Oribos Intro - Teleport From Arbiter's Room"] = {
328076,
},
["Esplosione Morte dell'Anima"] = {
328092,
328822,
},
["Carne alla Fiamma"] = {
342357,
},
["Restituzione Cristallo di Fantasmi"] = {
328134,
},
["Il Passato è Passato"] = {
328868,
328900,
},
["Sempre Dritto"] = {
328258,
328925,
328926,
},
["Mantra Focalizzante"] = {
328261,
328738,
},
["Paramenti Purificati"] = {
328263,
},
["Vincolo d'Amicizia"] = {
328265,
},
["Meditazione in Combattimento"] = {
328908,
328913,
328917,
345861,
},
["Benedizione Arma"] = {
328288,
328292,
328293,
},
["Arma Benedetta"] = {
328289,
328290,
},
["Danneggiamento"] = {
328302,
},
["Evocazione: Tunnel Spaziotemporale A"] = {
328308,
},
["Wormhole A Area Trigger"] = {
328309,
},
["Wormhole B Area Trigger"] = {
328310,
},
["Evocazione: Tunnel Spaziotemporale B"] = {
328312,
},
["Teletrasporto: Tunnel Spaziotemporale da A a B"] = {
328313,
},
["Teletrasporto: Tunnel Spaziotemporale da B ad A"] = {
328315,
},
["Animum Rinvigorente"] = {
328328,
},
["Segreti Oscuri"] = {
328332,
328336,
},
["Animum Scaricato"] = {
328404,
328406,
},
["Squarcio Dimensionale"] = {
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
["Oppressione"] = {
328453,
},
["Grazia dell'Arconte"] = {
332645,
},
["Ascensione Divina"] = {
329541,
},
["Traslazione Frantumante"] = {
328750,
},
["Divoramento Essenza"] = {
367428,
},
["Ritorno Martellaccio Spezzamondi"] = {
328972,
329775,
},
["Teletrasporto Speculare"] = {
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
["Espulsione d'Animum"] = {
339768,
},
["Picked Up Orb Snare"] = {
329137,
},
["Radice dello Sterminio"] = {
329773,
329832,
},
["Falange Indomabile"] = {
329352,
},
["Dissonanza Planare"] = {
329589,
},
["Disturbo Fenditura"] = {
329763,
},
["Fiala dell'Ascesa"] = {
329776,
330752,
},
["Fiala della Pazienza"] = {
329777,
330749,
},
["Coraggio Acuto"] = {
330511,
},
["Encomi Risonanti"] = {
329781,
330859,
},
["Fenditura del Divoratore"] = {
356018,
356020,
},
["Riti Purificatori"] = {
329784,
330921,
330927,
},
["Strada delle Sfide"] = {
329786,
},
["Assalti Valorosi"] = {
329791,
330942,
330943,
330944,
330945,
331449,
347664,
},
["Semi dello Sterminio"] = {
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
["Stratagemma Isterico"] = {
330003,
},
["Dispositivo Quantico Imperscrutabile"] = {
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
["Sputo Divoratore"] = {
330510,
},
["Salvataggio Anima"] = {
330515,
330517,
331581,
},
["Giavellotto dei Kyrian"] = {
330530,
342762,
},
["Mojo del Plasmamagie"] = {
330556,
},
["Detonazione Pecora"] = {
330675,
},
["Grazia dei Kyrian"] = {
330833,
},
["Condotti Sovraccaricati"] = {
330849,
},
["Strada delle Prove"] = {
330896,
},
["Assalto Intralciante"] = {
1295601,
},
["GGO - Test Spell - Vertical Impact"] = {
331124,
},
["Connessione Profonda"] = {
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
["Carica Valorosa"] = {
331498,
},
["Sigillo di Lucidità"] = {
331551,
},
["ESPLOSIONE!"] = {
331543,
},
["Filtro del Forgialita"] = {
331609,
332328,
},
["Additivo Caricato"] = {
331610,
332336,
},
["Morse di Animacciaio"] = {
331611,
332505,
332507,
},
["Nucleo del Globo Vagante Scintillante"] = {
331612,
332423,
},
["Raduno Rinforzi"] = {
1259635,
},
["Tiro di Disturbo"] = {
331717,
331719,
},
["Piumaggio Resiliente"] = {
331725,
337697,
},
["Rigenerazione Materiali"] = {
331726,
332744,
332766,
},
["Prova di Fede"] = {
331754,
331843,
342932,
342945,
},
["Assalto del Cordoglio"] = {
331781,
},
["Essenza Divorata"] = {
332291,
},
["Teletrasporto: da Oribos a Orgrimmar"] = {
332475,
1282337,
},
["Teletrasporto: da Oribos a Roccavento"] = {
332487,
},
["Chiamata all'Azione di Bron"] = {
332514,
333961,
334048,
358136,
359384,
},
["Armatura d'Animum del Centurione"] = {
332516,
},
["Cannone d'Animum"] = {
332525,
},
["Dardo Rivitalizzante"] = {
332526,
},
["Teleport: Waiter Vehicle [DNT]"] = {
332767,
},
["Armonia Arcana"] = {
332777,
384455,
1244328,
},
["Tempesta d'Aspirazione"] = {
332929,
384187,
384265,
},
["Schegge Frantumanti"] = {
371007,
371021,
},
["[DNT] Ping Rift"] = {
333611,
334379,
},
["In Sella a Balthazar"] = {
333824,
},
["Martello della Genesi"] = {
333935,
333943,
347685,
},
["Aggiornamento Indicatore"] = {
334001,
},
["Vincoli dell'Aspirante"] = {
334040,
},
["Affiancamento"] = {
334066,
334067,
334068,
334069,
},
["Teletrasporto: Teatro del Dolore"] = {
348536,
},
["Detonazione Abissale"] = {
334625,
},
["Condotti Frantumati"] = {
334718,
},
["Assalto di Xandria"] = {
334904,
},
["Ego Gonfio"] = {
335019,
},
["Spettacolo Arrogante"] = {
335020,
},
["Animum Instabile"] = {
335021,
338730,
338783,
341215,
},
["Orgoglio Tossico"] = {
335030,
335031,
},
["Potenza Opprimente!"] = {
335072,
},
["Ricordi Stritolanti"] = {
335251,
},
["Dardo degli Indegni"] = {
335268,
},
["Animum Divorato"] = {
350010,
},
["Anima Sfinita"] = {
335737,
},
["Anima Risucchiata"] = {
335550,
},
["Stella Polare dell'Ascendente"] = {
335576,
},
["Osservazione del Saggio"] = {
335577,
335704,
335839,
347580,
347581,
},
["Vespro della Lucidità"] = {
335578,
335812,
347628,
},
["Marchiato per la Raccolta"] = {
335606,
},
["Animum Recuperato"] = {
335610,
},
["Talismano della Discordia"] = {
338129,
},
["Altra Metà"] = {
335691,
},
["Bastione dell'Arconte"] = {
335806,
335809,
335816,
},
["Tono Pulito"] = {
335820,
335821,
335826,
},
["Ira della Regina"] = {
336003,
},
["Baccello d'Animum Instabile"] = {
336108,
},
["Riflesso Cristallino"] = {
401211,
},
["Fenditura Divoratrice"] = {
336837,
},
["Ride Runestag (DNT)"] = {
336644,
},
["Freccia Infusa"] = {
336729,
},
["Precisione Fatua"] = {
336889,
383783,
},
["Derviscio d'Animum"] = {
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
["Seme dell'Animum"] = {
337015,
337024,
337175,
},
["Vortice dell'Animum"] = {
337036,
337115,
337118,
},
["Tempesta d'Animum"] = {
337116,
337117,
362132,
362135,
364868,
365180,
365181,
365191,
},
["Nuova Recluta"] = {
337129,
},
["Energia Dirottata"] = {
337137,
382270,
382272,
},
["Artificio dell'Arcimago"] = {
337244,
},
["Incantamento della Velocità"] = {
382294,
},
["Barriera Tempestosa"] = {
337299,
382289,
382290,
},
["Fenditura Divorante"] = {
358085,
358086,
358091,
358105,
},
["Grido del Guardiano"] = {
337520,
},
["Espulsione Caricata"] = {
359313,
},
["Raggio di Iperluce"] = {
346639,
},
["Protezione Solitaria"] = {
338018,
},
["Meditazione Solitaria"] = {
338035,
},
["Spirito Solitario"] = {
338041,
},
["Dubbio Concentrato"] = {
338080,
},
["Potenziamento Solitario"] = {
338142,
},
["Bombardamento Magico"] = {
338382,
339221,
},
["Visione Limpida di Oneth"] = {
339797,
},
["Animum Caricato"] = {
338731,
},
["Scarico della Forgia"] = {
338789,
338790,
},
["Celerità del Vilfuoco"] = {
338804,
389847,
},
["Rigurgito Instabile"] = {
338844,
},
["Martello del Castigo"] = {
338925,
},
["Energie Curative"] = {
338927,
},
["Protezione della Dissoluzione"] = {
338954,
},
["Rilascio Demoniaco"] = {
339051,
},
["Animum Crescente"] = {
339080,
},
["Animum Incendiario"] = {
339103,
339107,
},
["Ferita Esposta"] = {
339229,
},
["Impeto Demoniaco"] = {
452416,
452435,
452489,
1245496,
},
["Museruola Demoniaca"] = {
1266616,
},
["Percezione di Oneth"] = {
339800,
},
["Equilibrio di Tutte le Cose"] = {
339946,
394050,
},
["Morso della Falince"] = {
339947,
},
["Spazzata Metallica"] = {
339954,
},
["Condotti della Purificazione"] = {
340095,
340098,
},
["Turbine di Lame Ventose"] = {
340144,
},
["Attacchi Carichi"] = {
340148,
},
["Lampo d'Animum"] = {
340207,
},
["Anima a Riposo"] = {
340222,
},
["Obolo dell'Anima"] = {
340238,
},
["Cuore Famelico"] = {
340325,
340335,
},
["Tono Purificante"] = {
340592,
},
["Parola degli Indegni: Scudo"] = {
340885,
},
["Eclissi Totale"] = {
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
["Carica Astrale"] = {
341107,
},
["Doccia Cosmica"] = {
341116,
341120,
341122,
341126,
},
["Sfida di Kalisthene"] = {
341348,
},
["(DNT) Kindred Spirits"] = {
341982,
},
["Martello del Forgialita"] = {
343068,
},
["Pioggia di Saggezza"] = {
342150,
},
["Eco Arcana"] = {
342231,
342232,
464515,
},
["Maestro del Tempo"] = {
342249,
},
["Trappola di Tunnel Spaziotemporali"] = {
342338,
342339,
342340,
},
["Aumento di Velocità di Movimento dello Spirito in Fuga"] = {
342364,
},
["Polvere di Spiritelli"] = {
373573,
},
["Spruzzo di Vento Carico d'Animum"] = {
342428,
},
["Attenuamento Stigio"] = {
342485,
},
["Sfogo di Potenza"] = {
342854,
},
["Scudo di Stasi"] = {
342874,
},
["Venti di Saggezza"] = {
342880,
},
["Detonazione Colossale"] = {
342911,
},
["Fili di Purezza"] = {
342983,
342993,
},
["Rimprovero del Guardiano"] = {
342987,
},
["Arcana Scatenata"] = {
343041,
},
["Cannone Purificante"] = {
343056,
354667,
},
["Esplosione Torcia"] = {
343112,
},
["Ascia Oscura"] = {
343138,
},
["Cronometro Calibrato in Modo Preciso"] = {
343378,
},
["Tagli Penitenti"] = {
343413,
343437,
},
["Manette Incorporee"] = {
343501,
},
["Specchio Vincolato dal Mana"] = {
344244,
},
["Editto degli Eterni"] = {
344530,
344532,
344536,
344537,
},
["Anello della Protezione"] = {
345027,
345028,
},
["Campo dell'Animum Stoico"] = {
345076,
345084,
},
["Polvere Scintillante"] = {
345169,
},
["Spell Reflect Test"] = {
345127,
},
["Dono del Campione"] = {
345323,
},
["Emettitore del Campo dell'Animum"] = {
345531,
345534,
},
["Impeto Empireo"] = {
345541,
345544,
},
["Benedizione della Serenità"] = {
345620,
345634,
},
["Tocco dell'Aspirante"] = {
345667,
345668,
},
["Corazza degli Alienatori"] = {
347993,
},
["Confisca di Contrabbando"] = {
345770,
},
["Misure di Sicurezza"] = {
363164,
363165,
},
["Sicurezza Armata"] = {
346204,
},
["Posta Prioritaria"] = {
346371,
},
["Consegna Posta"] = {
346289,
346291,
},
["Bruciatura della Lanterna"] = {
346318,
},
["Trappola Avvolgente"] = {
346323,
},
["Liquidi Rovesciati"] = {
346329,
},
["Beni Instabili"] = {
352542,
},
["Torrente Selvaggio"] = {
346411,
346413,
},
["Detonazione Fasica"] = {
346480,
},
["Bricconate Magiche"] = {
346649,
},
["Talismano della Sfida Fatale"] = {
346841,
346849,
346864,
},
["Residuo Alchemico"] = {
346844,
},
["Difesa Potenziata"] = {
1234686,
},
["Parola del Richiamo"] = {
358713,
},
["Instillatore Fantasmatico"] = {
347234,
347235,
347236,
347237,
347238,
347239,
347240,
},
["Apparizione Progenitore"] = {
347304,
},
["Risucchio Energetico del Guardiano Progenitore"] = {
347305,
},
["Fuoco di Fusione"] = {
347314,
},
["Rifrazione d'Energia: Attacco"] = {
347321,
},
["Energy Core Cosmetics A"] = {
347328,
},
["Raggio d'Amplificazione: Attacco"] = {
347330,
347331,
},
["Impulso di Disfacimento"] = {
347337,
},
["Realtà Disintegrata"] = {
347361,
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
["Prioritaria"] = {
347771,
},
["Filtro Messaggi Indesiderati"] = {
347775,
},
["Corazza Rotante"] = {
347964,
},
["Amplificazione: Matrice di Difesa"] = {
348082,
},
["Corazza"] = {
348130,
353220,
},
["Valore Dormiente"] = {
348236,
},
["Campo di Rifrazione"] = {
348334,
348339,
348340,
348353,
},
["Mirror Teleport"] = {
348362,
},
["Generazione Nucleo d'Energia"] = {
348378,
},
["Raggio d'Amplificazione: Difesa"] = {
348379,
348380,
},
["Missili della Matrice di Difesa"] = {
348382,
348383,
},
["Manto Persistente di Ve'nari"] = {
348464,
},
["Ritorno di Fiamma della Rianimazione Spettrofasica"] = {
348478,
},
["Teletrasporto: Scia Necrotica"] = {
348529,
},
["Teletrasporto: Piagafunesta"] = {
348531,
},
["Teletrasporto: Nebbie di Tirna Falcis"] = {
348533,
},
["Teletrasporto: Guglie dell'Ascensione"] = {
348535,
},
["Teletrasporto: L'Aldilà"] = {
348537,
},
["Teletrasporto: Profondità Sanguigne"] = {
348538,
},
["Interludio Infinito"] = {
348568,
},
["Broker Curator Teleport Impact [DNT]"] = {
348641,
},
["Valutazione Minaccia"] = {
348784,
},
["GGO - Test - Line Attack"] = {
349795,
},
["DNT - Test Spell for Descriptions"] = {
349856,
},
["Evocazione: Assassini"] = {
351124,
351125,
351126,
351127,
},
["Anima Frantumata"] = {
1221010,
},
["Precognizione"] = {
377362,
},
["Protezione dell'Incantatore"] = {
350269,
},
["Scarica Frammentaria"] = {
350389,
350391,
350492,
},
["Amplificazione d'Attacco"] = {
350444,
350445,
},
["Rifrazione d'Energia: Difesa"] = {
350450,
350513,
},
["Sovraccarico Instabile"] = {
350457,
},
["Chase with Danica (DNT)"] = {
350626,
350755,
},
["Viaggio Viscido"] = {
350715,
350718,
},
["Energia Collassante"] = {
350804,
},
["Scossa d'Ultraluce"] = {
350858,
350875,
350885,
351080,
},
["Controllo delle Creature"] = {
350921,
},
["Assalto per Procura"] = {
352796,
},
["Vincolo della Reliquia"] = {
351088,
},
["Frammentazione d'Energia"] = {
351095,
351096,
351099,
351101,
},
["Phase Transition"] = {
351104,
},
["Bombardamento di Shuriken"] = {
351122,
},
["Insieme è Meglio"] = {
351146,
352498,
352527,
358879,
},
["Via del Devoto"] = {
351147,
352874,
352875,
352876,
},
["Nuova Risolutezza"] = {
351149,
352916,
352917,
352918,
},
["Rearm Aura Check"] = {
351289,
},
["In Sella al Centurione"] = {
351467,
},
["Sorgenti di Speranza Eterna"] = {
351489,
353192,
},
["Luce sulla Via"] = {
351491,
352981,
},
["Carica Sovrannaturale"] = {
351531,
351561,
},
["Nova d'Ultraluce"] = {
351646,
},
["Scatto Temporale"] = {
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
["Tecnica Segreta di So'leah"] = {
351952,
351953,
368510,
368512,
},
["Mazza Statica"] = {
351961,
},
["Credenziali False"] = {
351987,
},
["Active Energy Core A Player Trigger"] = {
352053,
},
["Protocollo di Guardia"] = {
352054,
354245,
},
["Credenziali Passabili"] = {
352091,
},
["Giavellotto d'Animum"] = {
352117,
},
["Spettrometro del Bagliore dell'Anima"] = {
352186,
352938,
352939,
352940,
358379,
},
["Ricalibrazione Reattiva"] = {
352187,
352789,
352790,
352791,
352792,
},
["Acceleratore d'Animum Effusivo"] = {
352188,
353248,
353349,
360277,
},
["Cure di Prima Classe"] = {
352273,
},
["Consegna di Prima Classe"] = {
352274,
},
["Unstable Energy Trigger A"] = {
352376,
},
["Vincolo Energizzante"] = {
352385,
},
["Energia Radiosa"] = {
352386,
352394,
},
["Detonazioni della Fenditura"] = {
352390,
352393,
355331,
},
["Chiamata a Raccolta dei Supervisori"] = {
352391,
},
["Minuscolo Elementale della Posta in Busta"] = {
352436,
352452,
352540,
},
["Potere Inspiegabile"] = {
352601,
352603,
352604,
352605,
352606,
},
["Attack Sentry Creature Visuals"] = {
352661,
},
["Fuoco della Sentinella"] = {
352664,
352665,
365305,
365307,
},
["Reindirizzamento Incidentale"] = {
352705,
},
["Teletrasporto di Tal-Galan"] = {
352822,
},
["Pioggia di Stelle Cosmica"] = {
360890,
360892,
360893,
360894,
},
["Ride with Danica to Korthia (DNT)"] = {
353113,
},
["Arcanosfera"] = {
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
["Detonazione Restrittiva"] = {
353133,
},
["Campo di Comunicazione Consentita"] = {
353262,
353340,
},
["Comunicazione Consentita"] = {
353269,
},
["Sogno Arcano"] = {
353360,
},
["Misura di Sicurezza"] = {
353424,
},
["Template Trinket Proc Trigger"] = {
353463,
},
["Bruciatura di Nova"] = {
353481,
},
["<DNT> Kel'Thuzad Mage Cheat Death"] = {
353495,
},
["Queue Jump"] = {
353634,
},
["Campo Rinvigorente"] = {
353642,
354175,
},
["Respinta della Stella Collassante"] = {
353647,
},
["Dardo d'Ultraluce"] = {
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
["Affinità tra Simili"] = {
354115,
355435,
355779,
357564,
},
["Eco Armonica"] = {
354189,
384685,
},
["Via dei Coraggiosi"] = {
354462,
},
["Via degli Appestati"] = {
354463,
},
["Via della Foresta Nebbiosa"] = {
354464,
},
["Via dell'Anima Peccaminosa"] = {
354465,
},
["Via degli Ascendenti"] = {
354466,
},
["Via dell'Imbattuto"] = {
354467,
},
["Via del Loa Cospiratore"] = {
354468,
},
["Via del Custode di Pietra"] = {
354469,
},
["Fenditura del Caos"] = {
354642,
354849,
},
["Dardo Potenziato"] = {
354677,
433946,
},
["Via dell'Eroe"] = {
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
["Campo di Radiazione"] = {
354741,
},
["Matrice della Tempesta del Portale"] = {
354786,
354824,
},
["Raggio di Guardia"] = {
354858,
},
["Risonanza Divina"] = {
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
["Formazione Sentinella"] = {
355150,
},
["Felino Spettrale"] = {
356134,
356140,
358247,
358716,
},
["Previdenza Invasiva"] = {
355985,
},
["Detonazione della Fenditura"] = {
355306,
355307,
355308,
362841,
},
["Disfacimento del Destino"] = {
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
["Matrice di Difesa Reattiva"] = {
356813,
356857,
},
["Fenditura d'Essenza"] = {
355349,
355351,
355355,
366326,
366329,
},
["Energia Titanica"] = {
381820,
381826,
381838,
381865,
},
["Risposta Runica"] = {
355360,
},
["Collasso d'Essenza"] = {
355395,
355396,
},
["Scintilla di Soppressione"] = {
355440,
},
["Mine Folgoranti"] = {
355476,
},
["Barriera di Luce Folgorante"] = {
355502,
},
["Protocollo di Soppressione: 6"] = {
355679,
},
["Sciame del Torpore"] = {
358802,
},
["Languore Distratto"] = {
355566,
},
["Focus della Precisione"] = {
355569,
},
["Amplificazione di Fusione"] = {
355605,
},
["Assalto Azzurro"] = {
355627,
362969,
430844,
1237211,
},
["Velo del Vento"] = {
355634,
},
["Salva d'Ultraluce"] = {
355642,
355644,
},
["Scheggia di Bek"] = {
355721,
},
["Scheggia di Jas"] = {
355731,
},
["Scheggia di Rev"] = {
355739,
},
["Dominio Runico"] = {
355752,
},
["Bastone di Luce Intensa"] = {
355888,
355889,
355963,
355964,
},
["Granata Disgregante"] = {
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
["Glifo della Costrizione"] = {
355915,
},
["Bruciatura di Scintilla"] = {
355930,
},
["Barriera di Luce Intensa"] = {
355934,
364422,
},
["Immeritevole"] = {
355951,
},
["Scudo di Rifrazione"] = {
355980,
356549,
},
["Scarica Lampeggiante"] = {
355986,
},
["Connettiraggi"] = {
356001,
356011,
},
["Ordigno Corrotto"] = {
356094,
356095,
356096,
356097,
356123,
},
["Detonazione dei Lacchè"] = {
356108,
},
["Sfaccettatore d'Incavi di Animasorta"] = {
356242,
},
["Condotto Concentrato"] = {
356271,
356602,
358316,
366177,
},
["Eruzione d'Ultraluce"] = {
356308,
},
["Glifo della Costrizione Potenziato"] = {
356324,
},
["Armonia delle Sfere"] = {
356395,
},
["Impulso Radiante"] = {
356548,
},
["Marchio del Caos - Arcano"] = {
356632,
},
["Impronta Caotica - Arcano"] = {
356658,
},
["Scarica Rifrattiva"] = {
356663,
},
["Catena di Custodia"] = {
356929,
356930,
},
["Manrovescio d'Ultraluce"] = {
356967,
},
["Ritirata di Scheggialuce"] = {
357019,
357197,
},
["Bomba d'Ultraluce"] = {
357042,
},
["Scheggia Inquietante di Bek"] = {
357031,
},
["Scheggia Inquietante di Jas"] = {
357032,
},
["Scheggia Inquietante di Rev"] = {
357033,
},
["Scheggia Desolata di Bek"] = {
357049,
},
["Scheggia Desolata di Jas"] = {
357050,
},
["Scheggia Desolata di Rev"] = {
357051,
},
["Scheggia Profetica di Bek"] = {
357058,
},
["Scheggia Profetica di Jas"] = {
357060,
},
["Scheggia Profetica di Rev"] = {
357061,
},
["Scheggia Portentosa di Bek"] = {
357069,
},
["Scheggia Portentosa di Jas"] = {
357071,
},
["Scheggia Portentosa di Rev"] = {
357072,
},
["Portale d'Incursione: Oribos"] = {
357102,
},
["Onda di Stasi Arcana"] = {
357109,
},
["Vulnerabilità Stellare"] = {
357190,
},
["Stella Vagante"] = {
357226,
357228,
},
["Pulsazione Errante"] = {
357238,
357256,
},
["Guardastelle"] = {
357276,
},
["Taglio d'Energia"] = {
1231315,
},
["Preda Isolata"] = {
357305,
357323,
},
["Rivelazione Segreti"] = {
357385,
357386,
},
["Folata Straziante"] = {
357396,
357398,
},
["Convocazione di Elune"] = {
357479,
},
["REUSE ME - Unused Spell"] = {
357501,
},
["Giudizio di Elune"] = {
357597,
},
["Sword of Severing (Sound Only)"] = {
357680,
},
["Campo Difensivo"] = {
357738,
},
["Forgia dei Progenitori"] = {
362388,
362389,
364125,
365287,
},
["Fenditura Mangiamondi"] = {
358374,
358375,
358996,
},
["Globo Mangiamondi"] = {
358370,
},
["Prova del Dubbio"] = {
358404,
},
["Cavalieri Caduti"] = {
359018,
},
["Luce Esplosiva"] = {
358535,
},
["Travestimento Passabile"] = {
358541,
358626,
},
["Bomba d'Essenza"] = {
358587,
1236792,
1236803,
},
["Scarica d'Animum"] = {
358604,
},
["Morso Rapido"] = {
358730,
},
["Manganello Stordente"] = {
358766,
},
["Impeto dell'Eternità"] = {
359073,
359077,
359090,
382411,
387839,
431191,
431192,
431238,
},
["Forma di Recupero"] = {
368835,
},
["Disintegrazione Concentrata"] = {
359265,
359269,
},
["Dardo di Riformazione"] = {
359334,
},
["Stella Disintegrante"] = {
359337,
},
["Protezione dalla Negazione"] = {
359374,
359375,
359414,
},
["Zona di Negazione"] = {
359410,
},
["[DNT] Test Sound Progenitor Bolt"] = {
359428,
},
["Raggiungimento di Fase"] = {
359459,
},
["Macchina da Ballo"] = {
359469,
},
["Dispersione Emergente"] = {
359474,
},
["[DNT] Test Sound Progenitor Big Bolt"] = {
359499,
},
["[DNT] Broker Flare Area Trigger"] = {
359506,
},
["Interferenza Statica"] = {
359525,
},
["Raffica di Dispersione"] = {
359653,
359684,
},
["Egida della Mangiatempeste"] = {
359655,
},
["Ondata dell'Annientamento"] = {
359698,
359704,
},
["Raggio Spezzaluce"] = {
359720,
361309,
361312,
364231,
373760,
},
["In Sella a Kbato"] = {
359726,
},
["Detonazione Distruttiva"] = {
359734,
},
["Energia Divergente"] = {
359752,
359940,
},
["Pugno di Kbato"] = {
359764,
359765,
},
["Polvere di Effimero"] = {
359778,
360106,
},
["Crescita dei Progenitori"] = {
362574,
},
["Detonazione di Polvere"] = {
359902,
359904,
},
["Accensione Raggio Doppio"] = {
359946,
},
["Raggi Doppi"] = {
361890,
},
["Cascata di Protoforma"] = {
363018,
},
["Proto-Trama Cosmica"] = {
361394,
},
["Zona Effimera"] = {
360025,
},
["Detonazione Magicamente Regolata"] = {
360075,
},
["Fessura Effimera"] = {
360114,
361002,
367838,
},
["Granulo Instabile"] = {
360159,
364485,
},
["Rovesciamento Densità"] = {
360160,
360169,
360170,
},
["Risoluzione Sdoppiata"] = {
360162,
360257,
},
["Sovraccarico Cosmico"] = {
360185,
},
["Spuntone della Creazione"] = {
360202,
},
["Disvelamento Forma"] = {
360993,
361026,
362890,
362900,
},
["Dardo Cosmico"] = {
360228,
366387,
366685,
1281764,
},
["Forma Collassata"] = {
360240,
},
["Dardo delle Tenebre"] = {
364240,
},
["Pilone di Confluenza"] = {
360264,
},
["Sovraccarico Automa"] = {
360280,
},
["Annientamento Canalizzato"] = {
360273,
},
["Sentinella di Soppressione"] = {
360320,
},
["Eruzione Cosmica"] = {
360335,
365882,
},
["Conversione dell'Energia"] = {
360355,
360357,
360361,
360362,
},
["Impatto Pneumatico"] = {
360414,
},
["Fenditura Mortale"] = {
360702,
360742,
},
["Consunzione Cosmica"] = {
360721,
},
["Instabilità Cosmica"] = {
365383,
},
["Richiamo dell'Ascensione"] = {
361066,
},
["Detonazione Rifratta"] = {
366691,
366692,
366693,
},
["Ondata della Disintegrazione"] = {
360998,
360999,
361001,
},
["Rilascio di Effimero"] = {
361004,
},
["Potere Sensoriale"] = {
361021,
361022,
},
["In Sella al Nemaranide Accelerato"] = {
361071,
361174,
},
["Celerità d'Ultraluce"] = {
361088,
367222,
},
["Pilone di Confluenza Potenziato"] = {
361101,
361109,
361121,
},
["Ritorno al Punto più Alto"] = {
361164,
},
["Calamità Controllata"] = {
361201,
},
["Ritorno di Massa"] = {
361178,
461528,
},
["Raffica Inchiodante"] = {
365894,
},
["Scintille di Potere"] = {
361293,
361295,
},
["Nuclei di Distruzione"] = {
361341,
},
["Arco dell'Annientamento"] = {
361367,
},
["Fardello della Vita"] = {
361433,
},
["Campo di Quasar Collassante"] = {
361462,
},
["Sputo Pungente"] = {
361556,
362851,
},
["Nucleo Cosmico"] = {
366614,
},
["Semi Avvizzenti"] = {
361566,
361567,
},
["Nova Avvizzente"] = {
361581,
},
["Scarica di Effimero"] = {
361588,
},
["Eruzione Effimera"] = {
361597,
},
["Carica Sismica"] = {
368670,
368746,
},
["Barriera Aspirata"] = {
363779,
},
["Missili Spaccaterra"] = {
361677,
369648,
369649,
},
["Dardo dell'Ispirazione"] = {
361761,
361964,
},
["Allontanamento Cosmico"] = {
361833,
361835,
368097,
},
["Protezione Pungente"] = {
361868,
361896,
},
["Raggio Quadruplo"] = {
361885,
361894,
},
["Carica Effimera"] = {
362051,
},
["Assalti Infusi"] = {
361966,
374788,
406313,
},
["Infusione Scatenata"] = {
361967,
},
["Inno degli Eterni"] = {
365382,
},
["Missili Spezzaterra"] = {
362048,
369652,
369653,
369654,
369655,
369656,
369657,
},
["Espulsione Cosmica"] = {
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
["Conoscenza Esplosiva"] = {
362084,
},
["Irregolarità Cosmica"] = {
362088,
},
["Cosmic Energy Pool R8 (DNT)"] = {
362110,
},
["Add Aura Stacks - Progenitor Power +3 (TAP LIST) [DNT]"] = {
362112,
},
["Effimero Surriscaldato"] = {
362114,
365994,
},
["Frammenti Effimeri"] = {
362116,
362117,
},
["Cadaveri Esplosivi"] = {
362124,
},
["Rifugio dell'Animum"] = {
362133,
362134,
362270,
364870,
364899,
},
["Assalti Corrotti"] = {
362171,
},
["Ferita Corrotta"] = {
362172,
},
["Pozione dello Scudo"] = {
362197,
},
["Fusione di Potere"] = {
362204,
},
["Radiazione di Quasar"] = {
362271,
362272,
362273,
362274,
},
["Collasso Celestiale"] = {
362275,
},
["Espulsione Geofusa"] = {
362291,
362292,
362294,
},
["Bocciolo del Mangiapeccati"] = {
362328,
362329,
},
["Cosmic Energy Pool R10 (DNT)"] = {
362358,
},
["Cosmic Energy Pool R12 (DNT)"] = {
362359,
},
["Radiazioni Eterne"] = {
362382,
362384,
364701,
},
["Cosmo Manifesto"] = {
362390,
},
["Barriera Collassata"] = {
362432,
},
["Teleport (INTERNAL)"] = {
362502,
362519,
362522,
},
["Fioritura di Piume"] = {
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
["Frammenti di Tunnel Spaziotemporale"] = {
362690,
362691,
},
["Tunnel Spaziotemporale Interdimensionale"] = {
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
["Risolutezza del Gladiatore"] = {
362699,
},
["Espulsione di Tachioni"] = {
362768,
362769,
},
["Radiazioni Cosmiche"] = {
362797,
362798,
364977,
1228368,
1232895,
1237775,
1239403,
},
["Glifo del Riposizionamento"] = {
362801,
362802,
362803,
362833,
362834,
362835,
},
["Poco-Cecchino"] = {
362812,
363387,
},
["Poco-Bum!"] = {
363684,
},
["Esplosione Massiccia"] = {
362836,
363527,
363531,
363533,
},
["Detonazioni della Fenditura Frantumanti"] = {
362838,
362839,
362840,
362842,
363691,
365615,
365617,
},
["Nova Scintillante d'Ultraluce"] = {
362849,
362850,
},
["Frantumazione dell'Infinito"] = {
362985,
362992,
},
["Summon Orb [DNT]"] = {
362997,
},
["Zelo Effimero"] = {
363036,
363037,
363100,
363111,
},
["Add Aura Stacks - Progenitor Power +1 (TAP LIST) [DNT]"] = {
363087,
},
["Spostamento Cosmico"] = {
363088,
369005,
},
["Aeronave"] = {
460140,
460142,
460221,
460222,
},
["Sterminatore Celestiale"] = {
363108,
363109,
363110,
},
["Supernova della Genesi"] = {
363114,
},
["Campo di Materia Instabile"] = {
363115,
365563,
371168,
},
["Scarico Primordiale"] = {
363118,
},
["Maestro del Salto della Sfera"] = {
363171,
},
["Motore dell'Eternità"] = {
368146,
},
["Sigillo Misterioso"] = {
363311,
363345,
363347,
363348,
},
["[DNT] Console 1 - Is Deactivated - Set Auto Reopen Console Timer"] = {
363316,
},
["Autoricostruzione"] = {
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
["Anelli della Genesi"] = {
363413,
364604,
},
["Guscio Frattale"] = {
363414,
},
["Energia Frattale"] = {
363416,
},
["[DNT] Energy Wall - Maintain Area Trigger for Active Wall Gossip"] = {
363423,
},
["Raggio di Effimero"] = {
363514,
363515,
},
["Teletrasporto: Boss Muro"] = {
363457,
},
["Teletrasporto: Dausegne"] = {
363460,
},
["Teletrasporto: Concilio della Morte"] = {
363463,
},
["Teletrasporto: Lihuvim"] = {
363464,
},
["Teletrasporto: Skolex"] = {
363465,
},
["Teletrasporto: Ingegnere Xy'mox"] = {
363477,
},
["Risonatore del Gladiatore"] = {
363491,
},
["Teletrasporto: Halondrus"] = {
363493,
},
["Allineatore dell'Architetto"] = {
363789,
363793,
},
["Teletrasporto: Anduin"] = {
363499,
},
["Teletrasporto: Zovaal"] = {
363501,
},
["Teletrasporto: Signori del Terrore"] = {
363504,
},
["Teletrasporto: Rygelon"] = {
363505,
},
["Materia Instabile"] = {
363518,
366607,
},
["Maledizione Divorante del Gladiatore"] = {
363581,
367746,
},
["Radiosità di Protoforma"] = {
363538,
},
["[DNT] Broker X - Maintain Area Trigger for Enter Cave/Area One Liner"] = {
363588,
},
["Detonazione della Fenditura Frantumante"] = {
363639,
363643,
363651,
363692,
363694,
363695,
},
["Energia Disintegrante"] = {
363676,
363795,
},
["Detonazione Disintegrante"] = {
363681,
},
["Raggio Incisore"] = {
363780,
},
["Anima Sanguinante"] = {
363831,
},
["Avvicinamento al Maestro delle Reliquie"] = {
363958,
},
["Terraformazione"] = {
363967,
363974,
363980,
364051,
},
["Dardo di Terraformazione"] = {
363975,
363979,
364050,
},
["Rinforzi d'Ultraluce"] = {
364018,
364021,
364047,
364049,
364052,
369626,
},
["Ascensione d'Ultraluce"] = {
367509,
},
["Ritorno di Stasi"] = {
364074,
374633,
},
["Rimozione Vantaggio"] = {
364355,
},
["Esplosione Cosmica"] = {
364467,
},
["Raggio della Degenerazione"] = {
364096,
},
["Frantumazione Sfera"] = {
364111,
364114,
},
["Catalizzazione Granulo"] = {
364191,
},
["Tomba Eterna"] = {
364244,
364245,
},
["Natura Riforgiata"] = {
364291,
},
["Benedizione del Bronzo"] = {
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
["Raffica della Cannoniera"] = {
364373,
},
["Raffica d'Ultraluce"] = {
364376,
366938,
},
["Pilastro Celestiale"] = {
365478,
},
["Conoscenza"] = {
469926,
},
["Lampo d'Ultraluce"] = {
366189,
},
["Fusione del Nucleo di Antimateria"] = {
364432,
},
["Assalto d'Ultraluce"] = {
364442,
366758,
366759,
},
["Teletrasporto: Centro Cosmico"] = {
364475,
},
["Risonanza di Pocopoc"] = {
365159,
},
["Nucleo Infranto"] = {
364845,
},
["Assalto Illusorio"] = {
364888,
364889,
},
["Potenza Ombrale"] = {
364920,
365097,
},
["In sella alla Jiro Suprema"] = {
364946,
},
["Decostruttore"] = {
364971,
},
["Lancio Granulo"] = {
364997,
364998,
},
["Estrazione Scintilla"] = {
365009,
365016,
365192,
},
["Scintilla Cosmica"] = {
365011,
},
["Fioritura Rinvigorente"] = {
365037,
365038,
365306,
365308,
},
["Granulo Effimero"] = {
365117,
},
["Creatura Effimera"] = {
365119,
},
["Contusione Cosmica"] = {
365168,
365251,
},
["Assalti Protettivi"] = {
365175,
},
["Creazione Sentinella Automa"] = {
365257,
366026,
368868,
},
["Sentinella Automa"] = {
365258,
},
["Assalti Umilianti"] = {
365270,
},
["Prisma Frantumante"] = {
365297,
},
["Ferita Fasica"] = {
367176,
},
["Predatore Cosmico"] = {
365334,
},
["Nuvola Nebulare"] = {
365381,
},
["Instabilità Mutevole"] = {
365384,
},
["Spruzzo Impantanato"] = {
365399,
},
["Scarico Effimero"] = {
365421,
},
["Abbraccio Ombrale"] = {
365473,
},
["Oscuramento Solare"] = {
365475,
},
["Oscuramento Lunare"] = {
365476,
},
["Deflettialico"] = {
367265,
},
["Assorbitalico"] = {
367264,
},
["Reflettialico"] = {
366056,
367268,
},
["Fortialico"] = {
366130,
},
["Pioggia di Mortis"] = {
365557,
},
["Collasso Reliquia"] = {
365608,
365613,
365622,
365801,
},
["Acceso"] = {
365637,
},
["Bruciatura Cosmica"] = {
365645,
},
["Contusione Sconsacrata"] = {
365686,
},
["Ordini del Sovrintendente"] = {
365700,
365701,
},
["Baluardo Riflettente"] = {
365719,
},
["Scarico Antico"] = {
365752,
},
["Evocazione: Costrutti"] = {
365771,
},
["Detonazione del Manufatto"] = {
365847,
},
["Fabbricazione Armamenti"] = {
365851,
365858,
},
["Protocollo di Impollinazione"] = {
365859,
365860,
},
["Armamenti Esplosivi"] = {
365866,
},
["Creazioni Rifiutate"] = {
365880,
},
["Espulsione Fotonica"] = {
365886,
365887,
},
["Plasmatura della Realtà"] = {
365921,
365924,
},
["Realtà Collassante"] = {
365942,
365948,
365949,
365952,
365953,
365954,
},
["Scarica Effimera"] = {
365975,
365976,
366639,
367100,
367119,
},
["Pioggia Effimera"] = {
366013,
},
["Motore Effimero"] = {
366366,
},
["Salvatore del Sepolcro"] = {
366071,
366072,
366088,
},
["Codice Vy Codificato"] = {
366060,
},
["Codice Wo Codificato"] = {
366063,
},
["Codice Urh Codificato"] = {
366064,
},
["Matrice Brillante"] = {
366121,
},
["Decodificato"] = {
366122,
},
["Regressione"] = {
366155,
367364,
},
["Emanazione Tossicialica"] = {
366184,
},
["Barriera di Lucefitta"] = {
366185,
},
["Assalti di Lucefitta"] = {
366193,
366194,
},
["Alfiere del Cosmo"] = {
366195,
366311,
},
["Bombardamento Cosmico"] = {
366203,
366206,
},
["Aggregato di Gravitoni"] = {
366217,
},
["[DNT] Visual"] = {
463824,
},
["Frantumazione Famelica"] = {
366227,
366228,
},
["Protocollo di Sicurezza"] = {
366277,
},
["Soppressione Incatenata"] = {
366287,
},
["Catene dell'Essenza"] = {
366307,
366310,
},
["Nucleo Danneggiato"] = {
366342,
},
["Annientamento Planetario"] = {
366377,
},
["Manto Stellare"] = {
366379,
},
["Detonazione Mirata"] = {
366391,
366392,
},
["Termoablazione"] = {
366393,
},
["Azerite Eruttante"] = {
366405,
366408,
},
["Raggio di Fusione"] = {
366409,
},
["Effusione Effimera"] = {
366438,
366466,
366467,
366469,
366470,
366471,
366472,
},
["Nova Antica"] = {
366858,
366859,
},
["Plasma Radioso"] = {
366606,
368075,
},
["Teletrasporto: Focolare Immortale"] = {
366611,
},
["[DNT] Set Achievement State"] = {
366642,
},
["Spaccamondo"] = {
366776,
},
["Radiazioni d'Azerite"] = {
366703,
},
["Dardo Infetto"] = {
366710,
},
["Collasso Spaziale"] = {
366716,
},
["Espulsione Arcuata"] = {
366731,
},
["Portale: Torgast"] = {
366748,
},
["Trappola di Stasi del Continuum"] = {
366752,
},
["Azerite Consumata"] = {
366777,
},
["Azerite Corrotta"] = {
366782,
},
["Nucleo Radioattivo"] = {
366943,
},
["Frantumatore di Mondi"] = {
367053,
367054,
},
["Rallentamento Primevo"] = {
367077,
},
["Fame Incalzante"] = {
367110,
},
["Effimero Instabile"] = {
367220,
},
["Effimero Paralizzante"] = {
367275,
},
["Effimero Debilitante"] = {
367278,
},
["Implosione Cosmica"] = {
367298,
},
["Ingegno dell'Architetto"] = {
368976,
},
["Bombardamento Scintillante"] = {
367314,
},
["Protoforgia Tascabile"] = {
368710,
},
["Sentiero del Mercante Navigato"] = {
367416,
},
["Strumento di Diffusione del Protettore"] = {
367472,
},
["Ondata di Polvere"] = {
367486,
},
["Detonazione di Riformazione"] = {
367549,
},
["Folata Cosmica"] = {
367760,
},
["Raggio d'Acqua 2"] = {
367773,
},
["Scheggia di Fenditura Pulsante"] = {
368747,
},
["Nucleo d'Intensità del Rivendicatore"] = {
367836,
368932,
},
["Infusione Celestiale"] = {
367907,
},
["Eclissi Tetra"] = {
369287,
369318,
},
["Singolarità Suprema"] = {
368845,
368863,
368865,
},
["Giudizio Distorto"] = {
369165,
},
["Risonanza Separante"] = {
368025,
},
["Campo di Spostamento"] = {
368078,
},
["Campo di Accelerazione"] = {
368079,
},
["Quasar Oscuro"] = {
1279420,
1279436,
1281484,
1282469,
1282470,
1285559,
1285560,
1285561,
},
["Campo d'Accelerazione"] = {
368103,
368104,
},
["Evocazione: Reliquia Vy (A)"] = {
368106,
369306,
},
["Evocazione: Reliquia Wo (B)"] = {
368115,
369307,
},
["Evocazione: Reliquia Urh (C)"] = {
368117,
369308,
},
["Campo d'Occultamento Wo"] = {
368162,
368244,
370448,
},
["Spazzata Difensiva"] = {
368175,
},
["Annullamento Frammenti"] = {
368180,
},
["Protocollo di Fortificazione Vy"] = {
368183,
},
["Schema di Rigenerazione Wo"] = {
368184,
},
["Codice Urh Decodificato"] = {
368239,
},
["Codice Vy Decodificato"] = {
368240,
368495,
368496,
368499,
},
["Codice Wo Decodificato"] = {
368241,
},
["Sovraccarico dell'Eternità"] = {
368530,
},
["Custode delle Reliquie"] = {
368268,
369304,
},
["Avvelenato dal Tessuto"] = {
368341,
},
["Glifo Omega"] = {
368350,
368351,
},
["Detonazione Omega"] = {
368356,
368361,
368362,
},
["Fame Avvolgente"] = {
368374,
},
["Terreno Divorato"] = {
368378,
},
["Momento di Difficoltà"] = {
368412,
368415,
368435,
},
["Maree Cosmiche"] = {
368445,
},
["Gemello Dimensionale"] = {
368450,
},
["Protocollo d'Esilio"] = {
368478,
},
["Rigenerazione Urh"] = {
368494,
},
["Teletrasporto: Stretta del Dominio"] = {
368563,
},
["Detonazione di Luce Folgorante"] = {
368580,
368582,
368584,
},
["Pilone di Luce Folgorante"] = {
368607,
},
["Reliquie di Contrabbando"] = {
368627,
},
["Favore degli Eterni"] = {
368687,
368688,
},
["Dono del Comando Divino"] = {
368694,
368699,
},
["Difesa Protoforgiata"] = {
368722,
},
["Cascata della Risonanza"] = {
368742,
368751,
},
["Cascata della Dissonanza"] = {
368750,
},
["Barriera Saccheggiata"] = {
368810,
},
["Granulo Collassante"] = {
368820,
},
["Eco Spezzaluce"] = {
368821,
},
["Reliquia della Genesi"] = {
368891,
368900,
},
["Contrabbando di Reliquie"] = {
368909,
},
["Scorta di Reliquie"] = {
368911,
},
["Detonazione Carica"] = {
368958,
370380,
},
["Raggio Spaccapianeti"] = {
369207,
},
["Occhio dell'Infinito"] = {
369375,
397565,
411165,
},
["Manto Persistente dell'Esilio"] = {
369379,
},
["Cristalli Rallentanti"] = {
369436,
},
["Scintilla della Creazione"] = {
369505,
370382,
370475,
370487,
370581,
371839,
375050,
375051,
},
["Incursione Barcaccia!"] = {
375072,
375074,
375075,
},
["Blast"] = {
369863,
},
["Relic Keeper"] = {
369964,
370017,
},
["Rete Infusa di Effimero"] = {
370353,
},
["Infusione Predestinata: Scintilla della Creazione"] = {
370404,
},
["Teleport: Tazavesh"] = {
370469,
},
["Teletrasporto di Valdrakken: Roccavento"] = {
370477,
},
["Teletrasporto di Valdrakken: Orgrimmar"] = {
370493,
},
["Portale: Valdrakken"] = {
395286,
395289,
},
["Ago della Bilancia"] = {
370553,
},
["Favorito di Elune"] = {
370588,
},
["Lucchetto Arcano"] = {
1293530,
},
["Frattura Cristallina"] = {
370766,
},
["Ondata di Potenza"] = {
376850,
},
["Saturazione Arcana"] = {
370862,
},
["Catastrofe Recente"] = {
371001,
},
["Teleport (Cosmetic)"] = {
371139,
},
["Training - Kill Credit Spell"] = {
371165,
},
["Emettitore di Riconfigurazione"] = {
371226,
371254,
371273,
371697,
371840,
373233,
},
["Otto Zampe Furiose"] = {
372501,
},
["Incursione Predestinata"] = {
371278,
377593,
},
["Training - Conversation Spell"] = {
371307,
},
["Eruzione di Riconfigurazione"] = {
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
["Infusione Predestinata: Emettitore di Riconfigurazione"] = {
371381,
},
["Barriera di Protoforma"] = {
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
["Infusione Predestinata: Barriera di Protoforma"] = {
371703,
},
["Esplosione della Barriera di Protoforma"] = {
371720,
},
["Echi Arcani"] = {
423640,
423642,
423643,
},
["Essenza Replicante"] = {
372286,
372287,
372343,
372359,
372443,
372445,
},
["Disintegrazione di Massa"] = {
401642,
401680,
401704,
402600,
403067,
411354,
436335,
436336,
},
["Potere Predestinato: Barriera di Protoforma"] = {
372418,
},
["Potere Predestinato: Emettitore di Riconfigurazione"] = {
372419,
},
["Essenza Esausta"] = {
372427,
372428,
},
["Infusione Predestinata: Essenza Replicante"] = {
372423,
},
["Potere Predestinato: Replicante Essenza"] = {
372424,
},
["[DNT] Lathos zapped"] = {
372569,
},
["Runa della Cura"] = {
382721,
382728,
},
["Essenza Caotica"] = {
372630,
372631,
372633,
372634,
372641,
},
["Granulo Caotico"] = {
372635,
372636,
},
["Distruzione Caotica"] = {
372638,
},
["Infusione Predestinata: Essenza Caotica"] = {
372639,
},
["Potere Predestinato: Essenza Caotica"] = {
372642,
},
["Potere Predestinato: Scintilla della Creazione"] = {
372647,
},
["Training - Spell Visual (YGR)"] = {
372774,
},
["Affinità Azzurra"] = {
376890,
},
["[DNT] Lathos sacrifice"] = {
373186,
},
["Via del Sire"] = {
373190,
},
["Via dell'Anima Tormentata"] = {
373191,
},
["Via dei Primi"] = {
373192,
},
["Via del Guardiano Caduto"] = {
373262,
},
["Via del Principe degli Scarti"] = {
373274,
},
["Seme del Fuoco Inestinguibile"] = {
373523,
373529,
},
["Evocazione: Immagine Draconica"] = {
384223,
},
["Assalto Draconico"] = {
384978,
},
["Draghetto Malvagio"] = {
373751,
},
["Weakening Poison"] = {
373784,
},
["Bruciatura Celestiale"] = {
373908,
},
["Energia Celestiale"] = {
373910,
},
["Estrazione della Tempesta"] = {
374132,
},
["Arcane Crystal Channel [DNT]"] = {
374189,
378878,
},
["Bomba d'Energia"] = {
374350,
374352,
454366,
},
["Balzo Arcano"] = {
383960,
},
["Castone a Strati per Medaglione"] = {
376381,
},
["Tramortimento Pungente"] = {
374523,
},
["Urto Logorante"] = {
374731,
},
["Scaglie Brillanti"] = {
374778,
},
["Assalto Infuso"] = {
374789,
375296,
375363,
},
["Spirale Temporale"] = {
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
["Legami Arcani"] = {
375237,
392337,
},
["[DNT] Close Rift"] = {
435396,
},
["Punta Incisa"] = {
375289,
},
["Decadimento"] = {
1284531,
1284638,
},
["Scarica di Linfa"] = {
375591,
},
["Crescita Erratica"] = {
375596,
375602,
},
["Eruzione Selvaggia"] = {
375650,
},
["Terreno Infuso"] = {
375649,
},
["Magia Cauterizzante"] = {
375684,
},
["Vastità dell'Eternità"] = {
375757,
},
["Causalità"] = {
375777,
},
["Vincolo della Custode della Progenie"] = {
375809,
396175,
396177,
},
["Furia della Custode della Progenie"] = {
375879,
},
["Fauci Ampie"] = {
376156,
},
["Zona dell'Eternità"] = {
376325,
},
["Globo dell'Eternità"] = {
376188,
376194,
376292,
376293,
376319,
376321,
},
["Amitto dei Blu"] = {
387143,
},
["Coprigambe Impetuosi della Possibilità"] = {
387318,
387324,
},
["Fasce Avvolgenti di Bronzo"] = {
388081,
388083,
},
["Arcanobomba"] = {
376607,
},
["Scarica Temporale"] = {
376679,
385476,
431695,
431698,
},
["Bacchetta della Negazione"] = {
376773,
379020,
},
["Manifestazione Essenza"] = {
376833,
},
["Laser di Sicurezza"] = {
376857,
},
["Raffica Instabile"] = {
376860,
434021,
434022,
434070,
434071,
434072,
},
["Velocità dei Viaggiatori nel Tempo"] = {
376926,
385482,
},
["Energia del Viaggiatore nel Tempo"] = {
376939,
},
["Affondamento Temporale"] = {
377395,
377405,
},
["Fiamma Ustionante Blu"] = {
377420,
},
["Promessa della Custode della Progenie"] = {
394457,
},
["Eruzione Temporale"] = {
377561,
393044,
393045,
394137,
},
["Lettura Tavolette"] = {
377687,
},
["Ora Dorata"] = {
378213,
},
["Manto Nullificante"] = {
378464,
1241352,
},
["Squartamento Magia"] = {
378832,
},
["Salva Arcana"] = {
378850,
378851,
384452,
1216250,
1216253,
1242974,
1293512,
1293513,
},
["Barriera della Console Principale"] = {
378976,
},
["Bolla Arcana della Console"] = {
379016,
},
["Anomalia Bizzarra delle Rovine di Karnthar"] = {
379398,
},
["Anomalia delle Rovine di Karnthar"] = {
379424,
},
["Squarcio della Magia"] = {
381582,
},
["Collettore d'Energia"] = {
381858,
},
["Cattura della Tempesta di Vento"] = {
381909,
},
["Ranna Potenzia il D. E. R."] = {
382031,
},
["Cuore Fissurato di Umbrelskul"] = {
382052,
},
["Tomo Nero Antico"] = {
384144,
},
["Baccello di Vita Vibrante"] = {
384646,
385999,
},
["Dardo della Sentinella"] = {
382111,
},
["Furto di Potere"] = {
382126,
},
["Schiacciamento Arcano"] = {
382179,
388332,
423688,
},
["Globo della Devastazione"] = {
382261,
382262,
418112,
},
["Furto Temporale"] = {
382264,
},
["Urto a Terra Potenziato"] = {
382308,
},
["Assalto Interrompente"] = {
382454,
1320361,
},
["Dispositivo di Superamento Meccanismi"] = {
382501,
382502,
},
["Reduplicazione"] = {
382569,
},
["Tiro Traslato"] = {
382617,
},
["Arcane Explosion - Rannan"] = {
382606,
},
["Scaglie Curative"] = {
382704,
},
["Cronocircolo"] = {
383005,
},
["Riavvolgimento Danni"] = {
383033,
},
["Armati fino ai denti"] = {
383257,
},
["Ricostruzione Accelerata"] = {
383836,
},
["Barriera Ablativa"] = {
383840,
384020,
},
["Scintilla Reattiva"] = {
383952,
383955,
},
["Bruciatura Lenta"] = {
393036,
393037,
},
["Impeto Statico"] = {
384014,
384015,
384016,
384021,
},
["Frammentazione del Nucleo"] = {
384048,
384251,
},
["Prezzo del Potere"] = {
384050,
},
["Detonazione di Precisione"] = {
384114,
},
["Rigenerazione di Precisione"] = {
384126,
},
["Energia Travolgente"] = {
384132,
384625,
},
["Polvere dell'Invigorimento"] = {
384280,
},
["Impeto Finale"] = {
384329,
384332,
384333,
},
["Oh, Ratti!"] = {
384383,
},
["Rinforzo della Barriera"] = {
384478,
},
["Erudizione Prodigiosa"] = {
384612,
},
["Sovrannaturale"] = {
384658,
},
["Ruggito Cristallino"] = {
384696,
384699,
},
["Specchiato"] = {
384763,
384807,
},
["Azzeramento Tempi di Recupero"] = {
385034,
417703,
},
["Infuso di Energie Titaniche"] = {
385049,
},
["Vortice Crepitante"] = {
385153,
385159,
385267,
},
["Segrete delle Incarnazioni"] = {
385182,
},
["Impeto Violento"] = {
385329,
},
["Detonating Crystal Near Death Cosmetic"] = {
385332,
},
["Guizzo Curativo"] = {
385375,
},
["Accelerato"] = {
385368,
},
["Stasi Arcana"] = {
393321,
393442,
393446,
},
["Distruzione Scatenata"] = {
385399,
388804,
},
["Ahi, Ahi, Ahi!"] = {
385409,
},
["Immagine Residua"] = {
431875,
},
["[DNT] Position Script"] = {
385499,
},
["Miasma Stritolante"] = {
385527,
},
["Cristalli Detonanti"] = {
385530,
},
["Globo Antico"] = {
385578,
385579,
},
["Stato di Flusso"] = {
1249540,
},
["Ribaltamento Tavolo"] = {
386214,
},
["Teletrasporto: Valdrakken"] = {
395277,
},
["Infermità di Cristallo"] = {
385903,
433522,
},
["Emanazione Arcana"] = {
395319,
395343,
395348,
395597,
395740,
395741,
},
["Evocazione: Cibo del Drago"] = {
386072,
},
["Mana Corrotto"] = {
386201,
},
["Combustione d'Anima"] = {
386265,
},
["Benedizione di Merithra"] = {
1256581,
1256688,
},
["Vertex Color Black (100%) [DNT]"] = {
386359,
},
["Occhi dell'Inquisitore"] = {
386393,
386396,
},
["Iridescenza: Blu"] = {
386399,
399370,
},
["Consunzione Arcana"] = {
386516,
},
["Basta!"] = {
386518,
386520,
},
["Annullamento Urto"] = {
386526,
386536,
},
["Risveglio dell'Esilio"] = {
386546,
386549,
},
["Fessura Eruttante"] = {
386660,
394154,
},
["Cronodardo"] = {
386675,
},
["Caricato Negativamente"] = {
440390,
},
["Potere Sfrenato"] = {
386735,
},
["Iperimpatto"] = {
386808,
},
["Cronostoffa Intrecciata"] = {
387140,
393993,
},
["Momento di Tempo"] = {
387141,
},
["Dono delle Congreghe"] = {
387168,
387169,
},
["Colpo Riducente"] = {
387186,
},
["Assalto Intrappolante"] = {
387192,
},
["Disfacimento Ferita"] = {
387224,
391542,
394806,
},
["Vapori Mistici"] = {
387564,
},
["Mantello dalle Mille Facce"] = {
395130,
},
["Dardo Elettromagnetico 2000"] = {
387694,
},
["Bomba Astrale"] = {
387843,
},
["Nova Astrale"] = {
387848,
},
["Turbine Astrale"] = {
387932,
1270346,
1270349,
1279630,
},
["Paramenti di Telazzurra"] = {
388055,
393987,
},
["Runa della Cripta"] = {
388072,
},
["Sfregio dell'Anima"] = {
390181,
},
["Scudoscheggia"] = {
388192,
},
["Shard Shield Periodic [DNT]"] = {
388194,
},
["Shard Shield Death [DNT]"] = {
388200,
},
["Energizzazione Vexamus"] = {
388462,
},
["Conferenza Monotona"] = {
388392,
},
["Tomo del Potere Instabile"] = {
388560,
388583,
389343,
},
["Miasma Oppressivo"] = {
388770,
388773,
388777,
},
["Vuoto di Potenza"] = {
388820,
388822,
454362,
},
["Arma Vincolamagie"] = {
1270098,
},
["Imboscata Malvagia"] = {
388940,
},
["Fendisoffio"] = {
388957,
388958,
388976,
},
["Eruzione d'Energia"] = {
388996,
},
["Evocazione: Pezzi di Geode"] = {
389041,
},
["Set del Cavalcadraghi"] = {
389102,
},
["Dardo Arcano Maledetto"] = {
389098,
},
["Arcane Mana [DNT]"] = {
389248,
389252,
},
["Impulso Nullificante"] = {
389446,
454600,
},
["Scintilla dei Primordiali"] = {
390546,
},
["Tomo Pesante"] = {
389804,
},
["Sigillo della Perfidia"] = {
389815,
389858,
389860,
390163,
},
["Convergenza Arcana"] = {
1226260,
},
["Detonazione di Convergenza"] = {
390208,
},
["Sovraccarico Sangue"] = {
390211,
},
["Riduzione della Forma"] = {
390300,
},
["Indurimento Scaglie"] = {
390301,
397516,
},
["Disgiunzione Arcana"] = {
390305,
},
["Frammento di Globo Antico"] = {
390461,
390462,
},
["Furia degli Aspetti"] = {
390386,
397744,
431286,
},
["Arcano Esplosivo"] = {
390660,
},
["Soffio di Geloincanto"] = {
391118,
391120,
},
["Rotolamento Palla"] = {
391157,
391360,
},
["Superimpeto"] = {
391977,
},
["Cella Arcana Instabile"] = {
392104,
},
["Sabbie Erosive"] = {
392097,
},
["Sabbie Ruggenti"] = {
392106,
},
["Palla Arcana Instabile"] = {
392136,
392137,
392138,
},
["Pietra del Vigore Azzurra"] = {
392166,
},
["Rosa della Vallata"] = {
392171,
},
["[DNT] Blue Dragon Missile Low"] = {
392240,
},
["Rastrelliera di Pergamene"] = {
392397,
},
["[DNT] Flying from Archives to Assembly"] = {
392658,
392664,
392667,
},
["Istinti della Bolla"] = {
393003,
393015,
},
["Pelle Sensibile"] = {
393008,
},
["Favolosità Totale"] = {
393021,
},
["[DNT] Stalker: Achievement Visual"] = {
393214,
},
["Sentiero del Retaggio del Guardiano"] = {
393222,
},
["Segreto del Difensore della Covata"] = {
393256,
},
["Sentiero delle Pianure Scompigliate"] = {
393262,
},
["Sentiero dei Boschi Marcescenti"] = {
393267,
},
["Sentiero del Diploma Draconico"] = {
393273,
},
["Sentiero del Tesoro d'Ossidiana"] = {
393276,
},
["Sentiero dei Segreti Arcani"] = {
393279,
},
["Sentiero del Bacino Titanico"] = {
393283,
},
["[DNT] Achievement: Vista 10"] = {
393287,
},
["[DNT] Achievement: Vista 01"] = {
393288,
},
["Trappola Inversa"] = {
393507,
},
["Via del Valore Dimostrato"] = {
393764,
},
["Via della Gran Magistra"] = {
393766,
},
["Ordito del Filastelle"] = {
393942,
},
["Trama del Filastelle"] = {
393944,
},
["Amico dei Silfi"] = {
394081,
394083,
},
["Firmamento Frammentato"] = {
394094,
394103,
394106,
394108,
},
["Melodie Dimenticate"] = {
394392,
},
["Cieli Spezzati"] = {
395110,
},
["Squittio!"] = {
395179,
},
["Massacro Arcano"] = {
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
["Contusione Titanica"] = {
395299,
},
["Catastrofe Azzurra"] = {
395300,
395304,
},
["Essere Frammentato"] = {
395352,
395353,
},
["Rospi Viscosi"] = {
395440,
395444,
395445,
},
["Celerità Sprezzante"] = {
395492,
395495,
395498,
},
["Adorazione Fiacca"] = {
395505,
395516,
395517,
395518,
395532,
395535,
},
["Dardo del Tempo"] = {
395507,
},
["Tempo Predisposto"] = {
395602,
395603,
},
["Arcane Energy [DNT]"] = {
395607,
},
["Evocazione Orripilante"] = {
395639,
395640,
395641,
395642,
395649,
},
["Brute Energize Aura [DNT]"] = {
395689,
},
["Brutalità Selvaggia"] = {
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
["Ritorno dall'Atto Finale"] = {
395739,
},
["Tessitura di Manatrama"] = {
395954,
395955,
395956,
395957,
},
["Benedizione del Cronomante"] = {
395971,
},
["Scatto del Tempo"] = {
395972,
},
["Teletrasporto: Grim Batol"] = {
396121,
},
["Teletrasporto: Offensiva dei Nokhud"] = {
396123,
},
["Teletrasporto: Cripta Azzurra"] = {
396125,
},
["Teletrasporto: Accademia di Algeth'ar"] = {
396126,
},
["Teletrasporto: Uldaman: Eredità di Tyr"] = {
396127,
},
["Teletrasporto: Neltharus"] = {
396128,
},
["Teletrasporto: Conca dei Felcepelle"] = {
396129,
},
["Teletrasporto: Sale dell'Infusione"] = {
396130,
},
["Metamorfosi: Sedia Stravagante"] = {
396623,
},
["Metamorfosi: Lampione"] = {
396693,
},
["Detonazione Mistica"] = {
396812,
1278011,
1278012,
},
["Metamorfosi: Proto-Draghetto"] = {
396815,
},
["Strappo dell'Essenza"] = {
396854,
},
["Detonazione Cristallina"] = {
396861,
},
["Detonazione Deterrente"] = {
396969,
396971,
},
["Allineamento Materia"] = {
397036,
},
["Strappo Corporeo"] = {
397041,
},
["Rottura Stasi"] = {
398617,
399717,
},
["Ricalibrato atomicamente."] = {
399502,
},
["Incantamento della Protezione"] = {
399666,
},
["Trasformazione in Olie"] = {
399697,
},
["Bombardamento Azzurro"] = {
399721,
399722,
399739,
},
["Evocazione: Cristallo della Distorsione"] = {
399744,
},
["Rinforzi Distorti"] = {
399746,
399750,
},
["Scavo in Profondità"] = {
400025,
},
["Dardo delle Ere"] = {
400165,
1254720,
1254721,
},
["Raffica Corrosiva"] = {
400180,
413606,
413607,
},
["Notte Senza Luna"] = {
400278,
400360,
},
["10.1 Ch.2 - Kill Credit Conversation - opening conversation"] = {
400343,
},
["Bracciale Amalgamato"] = {
400364,
},
["Appunti della Spedizione della Fiamma Frammentata"] = {
400550,
},
["Immersione nella Caverna!"] = {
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
["Ritorno alla Caverna!"] = {
400565,
},
["Annientamento Infinito"] = {
400597,
401463,
401482,
},
["Assalto Divisorio"] = {
400641,
408239,
408242,
},
["Aspirazione della Pietra del Giuramento"] = {
400642,
402070,
408768,
408782,
},
["Scintilla di Tyr"] = {
400649,
400679,
400680,
400681,
400683,
},
["[DNT] In Imbu"] = {
400750,
},
["Guardia Arcana Riflettente"] = {
401090,
401091,
},
["Recupero delle Ere"] = {
401365,
416141,
416241,
},
["Ululato Opprimente"] = {
401384,
401386,
},
["Urto di Sabbia"] = {
401420,
405813,
405817,
412907,
},
["Pozza di Sabbia Avvizzita"] = {
401425,
401794,
412944,
418420,
},
["Perlustrato"] = {
401505,
},
["Stasi Temporale"] = {
401667,
},
["Disintegrato"] = {
401718,
401801,
},
["Impeto Splendente"] = {
401810,
401819,
403047,
},
["Frantumazione dell'Eone"] = {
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
["Trama Paralizzante"] = {
402769,
},
["Energia Corrosiva"] = {
402812,
402815,
},
["Effetto Sparizione Oggetto di Gioco"] = {
402892,
469129,
470621,
},
["Pietra del Magma Furente"] = {
404741,
},
["Pietra del Vile Entropico"] = {
402934,
},
["Pietra del Mana Scintillante"] = {
402943,
403503,
},
["Pietra dell'Arcano Ronzante"] = {
402947,
405206,
405209,
},
["Pietra della Musica Armonica"] = {
402948,
405236,
},
["Pietra della Tenuità Oscura"] = {
402955,
405257,
},
["Residuo dell'Eone"] = {
403106,
403255,
403486,
},
["Detonazione del Residuo"] = {
403259,
417480,
},
["Sintonia di Bronzo"] = {
403265,
403296,
},
["Impeto Indomabile"] = {
403275,
},
["Magma Entropico"] = {
403311,
},
["Fumo Caotico"] = {
403321,
},
["Poltiglia Sperimentale"] = {
403682,
},
["Consapevolezza di Nasz'uro"] = {
403477,
403500,
405065,
},
["Trappole di Stasi"] = {
403567,
403568,
403569,
},
["Blocco Totale"] = {
403576,
403577,
403580,
},
["Soffio degli Eoni"] = {
403631,
403755,
409632,
409990,
},
["Decadimento Temporale"] = {
403910,
405672,
},
["Dissolvenza Temporale"] = {
404142,
404193,
405448,
},
["Sfida al Destino"] = {
404196,
404381,
},
["Tempesta Magica"] = {
404216,
404266,
404619,
1241108,
1241113,
},
["Essenza Temporale"] = {
404315,
406523,
406528,
},
["Clessidra Vuota"] = {
404369,
},
["Frammenti del Tempo"] = {
404544,
404650,
405431,
},
["[DNT] Snowball - Critter Ride Vehicle"] = {
404618,
},
["Rescissione"] = {
404705,
},
["Urlo Detonante"] = {
404754,
},
["Protocollo di Ricostruzione"] = {
404779,
404799,
},
["Specchio del Fato"] = {
404908,
412774,
413786,
},
["Essenza Instabile"] = {
405074,
405077,
407327,
407499,
408462,
408486,
1232577,
},
["Nucleo di Globo Ronzante"] = {
405211,
},
["[DNT] Critter Ping"] = {
405144,
},
["Portale: Seggio degli Aspetti"] = {
405193,
},
["Giuntatore Arcano"] = {
405315,
},
["Sputo Instabile"] = {
405599,
405601,
413068,
},
["Recisione Temporale"] = {
406408,
},
["Cronocontraccolpo"] = {
405946,
},
["[DNT] Bronk ride cart"] = {
405959,
},
["Frammenti dell'Eone"] = {
405965,
405968,
405970,
406179,
},
["Sabbie Nutritive"] = {
406041,
406043,
406054,
},
["Contraccolpo Temporale"] = {
406100,
429363,
},
["Vincolato al Suo Volere"] = {
406378,
},
["Zona del Vigore Azzurro"] = {
406399,
},
["Vigore Azzurro"] = {
406414,
},
["Tomba delle Lacrime"] = {
406426,
},
["Essenza Volatile"] = {
406460,
},
["10.1 Campaign - Ch2 - Q1 - Kill Credit - Talk to Sabellian and Wrathion (YGR)"] = {
406469,
},
["10.1 Campaign -  Ch2 - Q1 - Kill Credit - Kickoff conversation"] = {
406505,
},
["Baluardo Arcano di Khadgar"] = {
406524,
},
["Paradosso Spaziale"] = {
406732,
406789,
407497,
415305,
},
["Cono di Distruzione"] = {
406752,
},
["Sottomissione Volontà"] = {
406771,
},
["Flussi Temporali"] = {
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
["Favore dell'Aspetto di Bronzo"] = {
407244,
},
["Esplosione Infusa"] = {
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
["Sfera Energetica Astrale"] = {
407576,
},
["Cave C Avoidance [DNT]"] = {
407625,
},
["Mutamento dell'Impeto"] = {
408005,
},
["Fervore del Mutaforma"] = {
408071,
},
["Conferimento Pietra del Weyrn"] = {
408233,
410318,
410334,
410502,
410508,
410513,
},
["Traslazione Potenziante"] = {
408408,
},
["Stato Onirico"] = {
424248,
450346,
},
["Scarica Erratica"] = {
408476,
},
["Teletrasporto: Ombrofuoco Vivente"] = {
408596,
},
["Teletrasporto: Evoluzione dei Dracthyr"] = {
408598,
},
["Teletrasporto: Invasione degli Zaqali"] = {
408599,
},
["Teletrasporto: Rashok"] = {
408600,
},
["Teletrasporto: Zskarn"] = {
408601,
},
["Teletrasporto: Magmorax"] = {
408602,
},
["Teletrasporto: Neltharion"] = {
408603,
},
["Teletrasporto: Comandante delle Scaglie Sarkareth"] = {
408604,
},
["-"] = {
408638,
},
["Paradosso"] = {
417543,
417792,
},
["Dardo Dislocante"] = {
410776,
},
["Dardo Azzurro"] = {
409216,
},
["Prestanza Azzurra"] = {
409217,
},
["Granuli di Possibilità"] = {
409267,
409274,
419934,
419954,
},
["Infuso d'Arcano"] = {
1244355,
1245322,
},
["Ferita Temporale"] = {
409560,
409722,
409992,
409993,
409994,
},
["Cronoguardia"] = {
409676,
409678,
},
["Replica"] = {
410026,
411659,
},
["Sentiero del Filibustiere"] = {
410071,
},
["Sentiero del Marciume Putrescente"] = {
410074,
},
["Sentiero del Custode della Terra"] = {
410078,
},
["Sentiero del Dominio del Vento"] = {
410080,
},
["Protezione della Linea Temporale"] = {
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
["Maestro Pastore"] = {
410248,
410259,
},
["Barriera Radiosa"] = {
414493,
415828,
},
["Fato Pericoloso"] = {
439606,
},
["Accelerazione della Linea Temporale"] = {
410327,
410332,
410394,
414496,
},
["Rifiuto della Linea Temporale"] = {
410349,
410356,
410359,
413976,
},
["Allungamento del Tempo"] = {
410352,
410355,
414356,
},
["Dono della Linea Temporale"] = {
410407,
410411,
410413,
410415,
410416,
},
["Artigli Azzurri"] = {
410655,
},
["Congelamento Temporale"] = {
410783,
},
["Dardo Temporale"] = {
410819,
},
["[DNT] Ollie cast visual"] = {
410866,
},
["Assalto Dislocante"] = {
410890,
},
["[DNT] ping ollie"] = {
410880,
},
["Globo dell'Infinito"] = {
410904,
410905,
410906,
410907,
},
["Nova dell'Infinito"] = {
410908,
},
["Presenza di Malygos"] = {
411081,
411089,
},
["Sputo di Sabbia"] = {
411158,
},
["[DNT] Bolt Ride Peeved Vehicle"] = {
411419,
},
["Globo dei Titani"] = {
411512,
},
["Detonazione Infinita"] = {
411763,
},
["Teletrasporto: Sarkareth"] = {
411861,
},
["Elevazione Cosmica"] = {
411928,
},
["Sabbie Rinvigorenti"] = {
411937,
},
["Soccorso del Millennio"] = {
411952,
412029,
},
["Tessitura del Portale"] = {
411954,
},
["Difesa del Millennio"] = {
411969,
},
["Cronofusione"] = {
411994,
412393,
},
["Fendente Temporale"] = {
412012,
412044,
},
["Bruciatura Cronale"] = {
412027,
},
["Squarcio Temporale"] = {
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
["Vincolo Infinito"] = {
412061,
},
["Globo della Contemplazione"] = {
412128,
412129,
412130,
412131,
},
["Tempesta di Sabbia Avvolgente"] = {
412246,
414922,
},
["Sollevazione Arcana"] = {
412284,
412289,
},
["Pozza Stagnante"] = {
412497,
412498,
},
["Atemporalità"] = {
412710,
412712,
1289631,
},
["Fili Intrecciati"] = {
412713,
},
["Domani, Oggi"] = {
412723,
},
["Decadimento Anacronistico"] = {
412769,
},
["Presa Vincolante"] = {
412922,
},
["Globo della Protezione"] = {
412997,
412999,
},
["Vita Recisa"] = {
413041,
416716,
},
["Raffica Temporale"] = {
413194,
413222,
},
["Antifase"] = {
413205,
},
["Allineamento di Fase"] = {
413209,
},
["Cronoscarica"] = {
413219,
413315,
415554,
415769,
},
["Nova del Cielo"] = {
413264,
},
["[DNT] Ride Urantwo"] = {
413412,
},
["Raggio del Tempo"] = {
413427,
413428,
},
["[DNT] Exit Urantwo"] = {
413435,
},
["Sabbie Sfasate nel Tempo"] = {
413444,
},
["Maledizione Eterna"] = {
413618,
413619,
413620,
413621,
},
["Cromiestasi"] = {
417460,
},
["Ciclo Temporale"] = {
1237269,
},
["Confluenza Linea Temporale"] = {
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
["Tempo Errante"] = {
414031,
414032,
414033,
421012,
},
["Trascendenza della Linea Temporale"] = {
414178,
414293,
417384,
417385,
},
["[DNT] Ride Vehicle - Invisible Man"] = {
414283,
},
["Radioso"] = {
414307,
},
["Barriera di Massa"] = {
414660,
},
["Ombroluna"] = {
415190,
},
["Cadavere Toccato dal Vile Purificato"] = {
415212,
},
["Tempo Caotico"] = {
415357,
415359,
},
["Dardo Infinito"] = {
415435,
},
["Sabbie Contaminate"] = {
415436,
},
["Lame Astrali"] = {
415455,
415458,
415463,
415464,
},
["Vigilanza della Custode"] = {
415597,
},
["Maiale del Fumo"] = {
415692,
},
["Raffica di Dardi dell'Infinito"] = {
415770,
},
["Preoccupazione di Lysander"] = {
416061,
416070,
},
["Sovraccarico Eonico"] = {
416096,
},
["Soffio Temporale"] = {
416139,
},
["Radiosità Temporale"] = {
416182,
416184,
416185,
},
["Fenditura del Tempo Collassante"] = {
416261,
},
["Corruzione Infinita"] = {
416263,
416264,
416265,
416266,
416290,
},
["Console della Legione Disattivata"] = {
416701,
},
["Eclissi Lunare"] = {
416827,
416833,
416845,
416855,
},
["Marchio del Caos - Copia"] = {
416830,
},
["Metamorfosi del Signore del Terrore"] = {
416862,
},
["Scagliapietra Profetico"] = {
417049,
417069,
417290,
},
["Un Uomo sul Suo Cavallo"] = {
417055,
},
["Clessidra Infusa"] = {
417124,
417144,
417153,
417154,
417156,
},
["Piazzamento Clessidra"] = {
417137,
},
["Sabbia di Clessidra Infusa"] = {
417160,
},
["Turbinio Bagnato"] = {
417314,
},
["Loop Temporale"] = {
417352,
},
["Spirito Reciso"] = {
417354,
417357,
417361,
417600,
},
["Fuga dello Spirito Reciso"] = {
417364,
},
["Sfregio Temporale"] = {
417412,
417413,
417414,
},
["Clessidra Accelerante"] = {
417456,
},
["Barriera di Dislocazione"] = {
417474,
417475,
},
["Dislocazione della Cronosequenza"] = {
417481,
},
["Detonazione del Raggio"] = {
417780,
},
["Spada Quantica"] = {
417968,
},
["Mazza Quantica"] = {
417969,
},
["Ascia Quantica"] = {
417973,
},
["Granspada Quantica"] = {
417974,
},
["Grandascia Quantica"] = {
417975,
},
["Granmartello Quantico"] = {
417976,
},
["Bastone Quantico"] = {
417978,
},
["Arma ad Asta Quantica"] = {
417979,
},
["Arco Quantico"] = {
417982,
},
["Balestra Quantica"] = {
417983,
},
["Arma da Fuoco Quantica"] = {
417984,
},
["Coltello Quantico"] = {
417985,
},
["Paranocche Quantici"] = {
417987,
},
["Bacchetta Quantica"] = {
417989,
},
["Focus Quantico"] = {
417990,
},
["Scudo Quantico"] = {
417991,
},
["Flussi Temporali Corrotti"] = {
418083,
418092,
},
["Falla Temporale"] = {
418103,
},
["Vampata Infinita"] = {
418200,
},
["Cronosfasatura"] = {
418204,
},
["Vilmannaia"] = {
418257,
},
["Superfioritura"] = {
418272,
},
["Cronoraffica"] = {
418328,
418331,
418338,
},
["Balzo del Caos"] = {
418553,
},
["Rogo del Caos"] = {
418578,
418582,
},
["Metamorfosi Demoniaca - Copia Alex S"] = {
418583,
},
["Tempo in Pausa"] = {
418718,
},
["Difensore della Vera Linea Temporale"] = {
418806,
},
["Manufatto Perduto nel Tempo"] = {
418832,
418840,
418959,
},
["Taglio Caotico"] = {
419174,
},
["Vilfalciata"] = {
419241,
},
["Bolla Coraggiosa"] = {
419272,
419947,
419950,
},
["Breccia Caotica"] = {
419289,
},
["Tempofuria"] = {
419737,
420144,
},
["Scisma Infinito"] = {
419327,
419328,
},
["Baluardo del Disordine"] = {
419337,
419338,
},
["Scisma Radiante"] = {
419339,
},
["Esalazione di Bronzo"] = {
419351,
},
["Arcane Explosion Visual"] = {
419391,
455438,
1244362,
},
["Radiosità Bronzea"] = {
419447,
},
["Radiosità Infinita"] = {
419448,
421057,
},
["Cimiero a Piastre Quantico"] = {
419476,
},
["Cimiero di Maglia Quantico"] = {
419477,
},
["Cimiero di Cuoio Quantico"] = {
419478,
},
["Cimiero di Stoffa Quantico"] = {
419479,
},
["Spallacci a Piastre Quantici"] = {
419480,
},
["Spallacci di Maglia Quantici"] = {
419481,
},
["Spallacci di Cuoio Quantici"] = {
419482,
},
["Spallacci di Stoffa Quantici"] = {
419483,
},
["Guanti a Piastre Quantici"] = {
419486,
},
["Guanti di Maglia Quantici"] = {
419487,
},
["Guanti di Cuoio Quantici"] = {
419488,
},
["Guanti di Stoffa Quantici"] = {
419489,
},
["Corazza a Piastre Quantica"] = {
419490,
},
["Corazza di Maglia Quantica"] = {
419491,
},
["Corazza di Cuoio Quantica"] = {
419492,
},
["Corazza di Stoffa Quantica"] = {
419493,
},
["Gambiere a Piastre Quantiche"] = {
419494,
},
["Gambiere di Maglia Quantiche"] = {
419496,
},
["Gambiere di Cuoio Quantiche"] = {
419498,
},
["Gambiere di Stoffa Quantiche"] = {
419499,
},
["Collegamento Temporale"] = {
419511,
419512,
},
["Eruzione Cronale"] = {
419516,
419517,
},
["Tempo Sciolto"] = {
419523,
419524,
419526,
419527,
},
["Borraccia"] = {
419830,
},
["Animazione Inattiva"] = {
419599,
},
["Disastro di Stile"] = {
419807,
},
["Bomba del Teletrasporto"] = {
419856,
419857,
},
["Tiro Infuso: Bronzo"] = {
419966,
},
["Tiro Echeggiato"] = {
420055,
},
["Lancio Vestiti!"] = {
420174,
},
["Talento per la Moda"] = {
420150,
},
["Invenzione Instabile"] = {
420191,
},
["Frammenti di Stella"] = {
422503,
1240204,
},
["In Sella a Rovofrusta"] = {
420288,
},
["Morso Vilinfuso"] = {
420613,
},
["Detonazione Fatata"] = {
422375,
},
["[DNT] Cosmetic: Lysander Idle"] = {
422599,
},
["Inondazione Arcana"] = {
422979,
422980,
422981,
1231469,
1253648,
},
["Confluenza di Fuocoincanto"] = {
423044,
},
["Barriera Prismatica di Massa di Khadgar"] = {
423821,
},
["Metamorfosi Irritante di Khadgar"] = {
423831,
},
["Runa di Crinierombra"] = {
424173,
424175,
424177,
},
["Chiaro di Luna Sconfinato"] = {
425206,
425217,
425219,
428682,
},
["Luna Eterna"] = {
424113,
},
["Sentiero del Cacciatore delle Maree"] = {
424142,
},
["Sentiero degli Orrori Antichi"] = {
424153,
},
["Sentiero del Signore dell'Incubo"] = {
424163,
},
["Sentiero dell'Esilio del Cuore"] = {
424167,
},
["Sentiero della Tomba Dorata"] = {
424187,
},
["Sentiero del Tempo Distorto"] = {
424197,
},
["Immagine Errata"] = {
424229,
},
["Immagine Corretta"] = {
424230,
},
["[DNT] Eject Player"] = {
424298,
},
["Artiglieria Arcana"] = {
424331,
},
["Batteria Arcana"] = {
424334,
},
["Luna Minore"] = {
424588,
},
["Armata del Drago Solitario"] = {
424955,
},
["Transform into sprite [DNT]"] = {
425125,
},
["Dissolvenza Onirica"] = {
425699,
},
["Teletrasporto: Alba degli Infiniti"] = {
426121,
},
["Sogno Addormentato"] = {
426388,
},
["Teletrasporto: Verdeterno"] = {
426410,
},
["Vincolo Verdeggiante"] = {
426554,
},
["Disgregazione Spaziale"] = {
426974,
426982,
},
["Compressione Spaziale"] = {
428139,
428148,
},
["Disposizione Caotica"] = {
428493,
},
["Sfacelo"] = {
434635,
434636,
},
["Collana del Tempo"] = {
428802,
},
["Prova dei Loa"] = {
429013,
448476,
},
["Teletrasporto di Valdrakken all'Accampamento Centrale"] = {
429033,
},
["Vantaggio dell'Arcanista"] = {
429273,
},
["Consapevolezza Lunare"] = {
429530,
},
["Esposizione Atmosferica"] = {
429532,
430589,
},
["Pelliccia Luccicante"] = {
429533,
},
["Lunazione"] = {
429539,
},
["Comando Stellare"] = {
429668,
},
["Sotterfugio della Tessitrice"] = {
430831,
},
["Teleport Visual Only"] = {
430837,
444737,
},
["Teletrasporto: Fenditura del Vuoto"] = {
431081,
431082,
431083,
431084,
431085,
431104,
431107,
456364,
},
["Cronofiamma"] = {
431442,
431483,
431582,
431583,
431584,
},
["Cronofiamme"] = {
431443,
},
["Vile"] = {
431470,
},
["Matrice d'Instabilità"] = {
431484,
},
["Sfera di Mana"] = {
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
["Adepto di Nozdormu"] = {
431715,
},
["Filo del Fato"] = {
431716,
432895,
432896,
443515,
443519,
},
["11.0 Z1 - Q02 - Accept - Korgran (YGR)"] = {
431786,
},
["Padrone del Destino"] = {
431840,
431846,
436156,
},
["Temporalità"] = {
431872,
431873,
},
["Tempo Doppio"] = {
431874,
460688,
1240213,
1240214,
},
["Convergenza Temporale"] = {
431984,
431991,
},
["Occasione d'Oro"] = {
432004,
},
["Granuli d'Accelerazione"] = {
432008,
432060,
432061,
432101,
},
["Sentiero della Prigione Primordiale"] = {
432254,
},
["Sentiero del Retaggio Amaro"] = {
432257,
},
["Sentiero del Sogno Rovente"] = {
432258,
},
["Affondo Fasico"] = {
432969,
},
["Teletrasporto di Amirdrassil: Roccavento"] = {
433012,
},
["Teletrasporto di Amirdrassil: Hyjal"] = {
433017,
},
["Teletrasporto di Amirdrassil: Rivafosca"] = {
433021,
433022,
},
["Teletrasporto di Amirdrassil: Val'sharah"] = {
433024,
},
["Teletrasporto di Rivafosca: Bel'ameth"] = {
433037,
444643,
},
["Passo Illusorio"] = {
444920,
},
["Teletrasporto di Hyjal: Bel'ameth"] = {
433050,
444646,
},
["Teletrasporto di Val'sharah: Bel'ameth"] = {
433055,
444654,
},
["Errore di Miscela"] = {
433063,
},
["[DNT] Magni's Mystery Blast"] = {
433149,
},
["Teletrasporto di Amirdrassil: Piumaluna"] = {
433171,
},
["Teletrasporto di Piumaluna: Bel'ameth"] = {
433174,
444662,
},
["Nerubiano"] = {
456681,
456683,
},
["Acqua di Sorgente Primordiale"] = {
433726,
},
["Acqua di Sorgente Purificata"] = {
433734,
434218,
},
["Energia Erratica"] = {
433796,
1246224,
},
["Teletrasporto di Roccavento: Bel'ameth"] = {
433910,
444656,
},
["Teletrasporto: Amirdrassil"] = {
433914,
},
["Incursione Risvegliata"] = {
434417,
},
["Marchio Lunare"] = {
434499,
},
["[DNT] Spark"] = {
1285712,
},
["Eco Temporale"] = {
435263,
},
["Candela al Caffè"] = {
435885,
435889,
},
["Squarcio della Causalità"] = {
436117,
},
["Frammentazione Inspiegabile"] = {
436122,
},
["Eco Infinita"] = {
436292,
},
["Potenziamento di Luce"] = {
436305,
455669,
},
["Presenza Mascherata"] = {
436366,
},
["Castone dell'Orefice Malvagio"] = {
436700,
1261765,
},
["Gemme Dormienti"] = {
436875,
},
["Smeraldo Potenziato"] = {
436878,
},
["Onice Potenziato"] = {
436879,
},
["Rubino Potenziato"] = {
436880,
},
["Zaffiro Potenziato"] = {
436881,
},
["Atomizzato"] = {
1225445,
},
["Trasporto Potenziato"] = {
438253,
440978,
},
["Portale: Lunargenta"] = {
1248490,
1259194,
1259200,
1278017,
},
["Duplicazione Arcana"] = {
439189,
439190,
},
["Guida Veicolo e Cambio Reazione"] = {
439550,
},
["Sfogo Arcano"] = {
440357,
441312,
},
["Caos Senza Tempo"] = {
440916,
},
["Caduta Avvolta da Ragnatele"] = {
441715,
},
["Fame Antica"] = {
1233464,
},
["Ragnatela Reattiva"] = {
442230,
},
["Fili Protettivi"] = {
442489,
},
["Teleport and sound Only [DNT]"] = {
442610,
},
["Rivelazione Feromoni"] = {
442618,
},
["Infusione Cristallina"] = {
442682,
},
["Preda Ferita"] = {
442808,
},
["Teletrasporto: Prioria della Fiamma Sacra"] = {
442923,
},
["Teletrasporto: Corveria"] = {
442925,
},
["Teletrasporto: Volta di Pietra"] = {
442926,
},
["Teletrasporto: Città dei Fili"] = {
442927,
},
["Teletrasporto: Ara-Kara, Città degli Echi"] = {
442929,
},
["Teletrasporto: Faglia di Fiammoscura"] = {
442930,
},
["Teletrasporto: Alba Infranta"] = {
442931,
},
["Teletrasporto: Idromelificio Cinereo"] = {
442932,
},
["[DNT] Bronze Channeling"] = {
442979,
},
["Locus della Potenza"] = {
443389,
443408,
443410,
443413,
1316427,
1316430,
1316431,
},
["Particella Arcana"] = {
443763,
},
["Busta Arcana"] = {
443985,
},
["Cavalcata Inarrestabile"] = {
444936,
},
["Istinti Controllati"] = {
444720,
454214,
},
["Dardo di Plasma Titanico"] = {
444638,
},
["Ira dell'Arcimago"] = {
444968,
},
["Via della Fonderia Corrotta"] = {
445269,
},
["Maestria Maledetta"] = {
448331,
448332,
448333,
},
["Versatilità Maledetta"] = {
448326,
448327,
448328,
},
["Celerità Maledetta"] = {
448334,
448335,
448336,
},
["Colpo Critico Maledetto"] = {
448337,
448338,
448339,
},
["Via dell'Ammiraglia degli Arathi"] = {
445414,
},
["Via dell'Ascensione Nerubiana"] = {
445416,
},
["Via della Città in Rovina"] = {
445417,
},
["Via del Porto Assediato"] = {
445418,
464256,
},
["Via della Fortezza Crepuscolare"] = {
445424,
},
["Via dell'Idromelificio Fiammeggiante"] = {
445440,
},
["Via delle Candele Protettive"] = {
445441,
},
["Via dei Cavalcatempesta Caduti"] = {
445443,
},
["Via della Riverenza della Luce"] = {
445444,
},
["Essenza Frantumata"] = {
445798,
1235733,
},
["Essenza Frantumata - Parsimonia"] = {
445802,
1239983,
},
["Essenza Frantumata - Ingegno"] = {
445852,
1239986,
},
["Essenza Frantumata - Creazione Multipla"] = {
445857,
1239984,
},
["Forgotten Shadecaster"] = {
445989,
445997,
446014,
},
["Dirigibile delle Scorribande"] = {
455563,
},
["Portale: Dornogal"] = {
446534,
446538,
},
["Teletrasporto: Dornogal"] = {
446540,
},
["Sbrogliatura"] = {
1248123,
},
["Ritorno alle Isole dell'Eco"] = {
447083,
},
["Segnalatore di Redistribuzione Energetica"] = {
455227,
455228,
},
["Incubo Fatale"] = {
462435,
},
["Fenice Arcana"] = {
448659,
},
["Potenziamento della Candela"] = {
448918,
},
["Ride Vehicle (DNT)"] = {
449079,
},
["Istruzioni Criptiche"] = {
449948,
},
["Emissione della Manaforgia Errante"] = {
449952,
},
["Scintilla del Magus"] = {
450004,
453898,
453911,
453912,
453925,
454016,
},
["Collettore di Energon Trasportatore Normalizzante"] = {
450025,
},
["Non Guardarsi Indietro"] = {
451447,
},
["Ostacolo"] = {
450845,
},
["Arsenale Sinfonico"] = {
451194,
},
["Ispirazione Ombrale"] = {
450419,
},
["Colto sul Fatto"] = {
451517,
451519,
},
["Scanner Teleport [DNT]"] = {
451768,
451942,
451992,
},
["Bevifaglia"] = {
452196,
453758,
},
["Eureka"] = {
452198,
},
["Studente della Sofferenza"] = {
453236,
},
["Sguardo Abissale"] = {
452497,
},
["Sfera Eterea"] = {
452535,
452547,
452554,
},
["Moneta Vincolafato (Croce)"] = {
452538,
452917,
},
["Moneta Vincolafato"] = {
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
["Moneta Vincolafato (Testa)"] = {
452923,
456479,
},
["Elmion Energizzato"] = {
454020,
},
["Tocco del Magus Migliorato"] = {
453002,
},
["Teletrasporto: Macchina del Risveglio"] = {
453336,
460387,
},
["Teletrasporto: Vestibolo del Risveglio"] = {
453337,
},
["Ricordo di Morte Ingannata"] = {
453490,
453492,
},
["Debilitazione Arcana"] = {
453599,
},
["Sintonia Eterea"] = {
453601,
458388,
},
["Eco Bevifaglia"] = {
453770,
457507,
},
["Potere Manifesto"] = {
1245640,
},
["Mini ToS [DNT]"] = {
453952,
},
["Danni Periodici Fino alla Cancellazione"] = {
455320,
},
["[DNT] Read Scroll Statue"] = {
455684,
},
["Cupola Arcana"] = {
1293036,
1293038,
1293039,
},
["Pletora di Proiettili"] = {
456627,
},
["Massacro Macro-Missilistico"] = {
456935,
456944,
457138,
457141,
},
["Dolore di Azeroth"] = {
456890,
},
["Galleria dei Coboldi Distrutta"] = {
456909,
457047,
},
["Rabbia di Azeroth"] = {
457277,
457279,
},
["Intruglio di Metamorfosi"] = {
458162,
},
["Laser Sovraccarichi"] = {
458220,
},
["Protector's Bolt [DNT]"] = {
458227,
},
["Impatto Titanico"] = {
458319,
},
["Eco della Scintilla del Magus"] = {
458375,
},
["Intelletto Ispirato"] = {
458437,
},
["Squarcio Cosmico"] = {
1231097,
},
["Terra Sovraccarica"] = {
458799,
},
["Guida Veicolo - Sedile 2 - Ferroscuro dall'Alto"] = {
460333,
},
["Ride Vehicle - Seat 3 - Dark Iron from Above [DNT]"] = {
460336,
},
["Tremore Visuale - Piccolo"] = {
460795,
},
["Tremore Visuale - Piccolo, Più Subdolo"] = {
460797,
},
["Missili Caricati"] = {
461251,
1221926,
},
["Bolla del Consorzio"] = {
461260,
},
["Flusso Fatuo"] = {
461264,
1233443,
1233452,
1245498,
},
["Globi Risonanti"] = {
461453,
},
["Ricostruzione d'Energia"] = {
461457,
},
["Nube Statica"] = {
461515,
},
["Bacchetta a Mitraglia"] = {
461774,
},
["Invio Segnali"] = {
461816,
},
["Trappola di Fase"] = {
1246724,
},
["Preghiera Oscura"] = {
462663,
},
["Carapace Incrinato"] = {
1279516,
},
["Intrappolamento Arcano"] = {
1231799,
},
["Bombardamento di Massa"] = {
463185,
},
["Scheggiato"] = {
1241149,
},
["Sovraccarico del Golem"] = {
463852,
463853,
},
["[DNT] RTC + Teleport"] = {
463902,
},
["[DNT] Light"] = {
1286632,
},
["Protezione Personale"] = {
465310,
},
["Schianto Potente"] = {
466836,
466837,
},
["Distruzione di Massa"] = {
1249433,
},
["Strada dell'Acquedotto"] = {
467546,
},
["Strada della Raffineria d'Azerite"] = {
467553,
467555,
},
["Vista Eterea"] = {
467633,
467634,
467636,
},
["Teletrasporto: Acquedotto"] = {
467798,
},
["Stelle Turbinanti"] = {
468743,
},
["Cannone della Guardia dell'Ombra"] = {
469003,
},
["Scialuppa della Guardia dell'Ombra"] = {
469011,
},
["Sparizione Periodica Oggetto di Gioco"] = {
469130,
470622,
},
["Spine Arcane"] = {
470628,
},
["Metamorfosi del Vuoto"] = {
471306,
473671,
1217607,
1225789,
},
["Piastrina di Teletrasporto di Ve'nari"] = {
1249518,
},
["Modulo di Rischieramento"] = {
472219,
},
["Radiazione Arcana"] = {
472589,
472767,
1219248,
},
["Eruzione d'Azerite"] = {
473198,
},
["Dispersione Folla"] = {
473258,
474517,
},
["Tempesta Cerebrale"] = {
473304,
473307,
473309,
1214748,
1215424,
},
["Guida della Squarciacieli"] = {
473503,
},
["Shhhhhh!"] = {
473518,
},
["[DNT] Arathi Sprinter"] = {
473543,
},
["Lancia del Vuoto"] = {
473661,
1223889,
},
["Vilinseguimento"] = {
473928,
1223664,
},
["Schianto Repulsivo"] = {
474496,
},
["Azerite Pulsante"] = {
1213142,
},
["Metamorfosi Demoniaca Disponibile"] = {
1213809,
},
["Catene Eteree"] = {
1214032,
1214038,
1282054,
1282055,
},
["Potere Ascendente"] = {
1214123,
1220717,
},
["Scossa d'Assestamento d'Azerite"] = {
1214673,
},
["Trasmogrificazione"] = {
1214783,
1214790,
1214794,
},
["Manifestazione Violenta"] = {
1214874,
},
["Hover Cosmetic"] = {
1215224,
},
["Rigoblinato Atomicamente"] = {
1215363,
},
["Sfiati di Mana"] = {
1215573,
},
["Ciclo della Predazione"] = {
1215601,
},
["Impeto Erratico"] = {
1215855,
1237099,
1257103,
},
["Romanzo Rosa Inedito"] = {
1216424,
1216427,
},
["Rivelazioni sul Romanzo Rosa!"] = {
1216428,
1216429,
},
["Dislocazione Spaziale"] = {
1216559,
},
["Lancia di Shahata"] = {
1216645,
},
["Strada dell'Interruttore"] = {
1216786,
},
["Mietitura Eterea"] = {
1223417,
},
["Ricostruzione Eterea"] = {
1223446,
},
["Condotto Fatuo"] = {
1217199,
},
["Scatto Selfie!"] = {
1217326,
},
["Filtro di Raccolta"] = {
1217354,
},
["Chiama \"Agente\""] = {
1217418,
1217433,
},
["Chiama \"Intermediario\""] = {
1217435,
1217449,
},
["Chiama \"Mamma\""] = {
1217437,
1217452,
},
["Chiamata Rapida"] = {
1217510,
},
["Lancia del Vuoto Potenziata"] = {
1217611,
},
["Dardo Frenetico"] = {
1217634,
},
["{DNT} Arcaneform"] = {
1217777,
},
["Teletrasporto: Operazione: Paratoia"] = {
1218105,
},
["Frattura del Nexus"] = {
1226341,
},
["Separatore di Folle"] = {
1218353,
1218354,
1218355,
1218356,
},
["Banchetto di Essenze"] = {
1218534,
1218538,
1221013,
},
["Zona d'Espulsione"] = {
1219471,
},
["Tranciatore Energetico"] = {
1218668,
1237084,
},
["Matrice di Dislocazione"] = {
1218625,
1218626,
},
["Slancio Ardente"] = {
1219035,
},
["Breccia Abissale"] = {
1219074,
1219075,
1219078,
1219210,
},
["Abisso Incessante"] = {
1219171,
},
["Breccia dell'Anima"] = {
1219212,
},
["Atomizzazione"] = {
1219223,
},
["Arcanocannone dell'Annientamento"] = {
1219263,
1219346,
1219347,
},
["Soundwave Cosmetic"] = {
1219268,
},
["Residuo di Mana Potente"] = {
1219354,
},
["Manifestazione delle Matrici"] = {
1219450,
1219459,
1226752,
},
["Artigli del Varco"] = {
1219482,
},
["Salva Eradicante"] = {
1219532,
1219611,
1241142,
},
["Giavellotto Vincolante"] = {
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
["Assalto Distorto"] = {
1219542,
1220390,
1227148,
1227152,
1239281,
1240810,
},
["Automatron Acceso"] = {
1223364,
},
["Assalto Sovraccaricato"] = {
1220485,
},
["Protocollo: Epurazione"] = {
1224305,
},
["Glifo Arcano Instabile"] = {
1220727,
},
["Barriera Sovralimentata"] = {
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
["Scarica K'areshi"] = {
1221478,
},
["Rituale Erratico"] = {
1221532,
1221533,
1221536,
1244468,
},
["Spostamento dell'Anima"] = {
1221559,
},
["Intreccio dell'Anima"] = {
1236376,
},
["Balzo del Cacciatore d'Orizzonti"] = {
1222183,
},
["Tornado Arcobaleno"] = {
1222133,
},
["Collera del Divoratore"] = {
1222232,
1226330,
1226539,
},
["Torrente Instabile"] = {
1222329,
},
["Frantumazione a Cascata"] = {
1222999,
},
["Sovraccarico Golem"] = {
1231176,
},
["[Do not use]Soul Eruption"] = {
1223152,
1223153,
1223495,
1223502,
1225607,
},
["Strappo del Circuito"] = {
1223188,
},
["Oblio Incombente"] = {
1223202,
1235045,
},
["Poltiglia Arcana"] = {
1223234,
1223235,
},
["Grossa Esplosione Torretta"] = {
1223239,
},
["Sete di Potere"] = {
1283393,
1283522,
},
["[DNT]Soul Eruption"] = {
1223500,
},
["Deviazione Energizzata"] = {
1223597,
},
["[Do not use]Whip of the Soul"] = {
1223866,
1223868,
},
["Estrazione dello Spirito"] = {
1223884,
},
["Vietato Sprecare"] = {
1223918,
},
["Aggregazione d'Essenza"] = {
1223967,
},
["Acrimonia"] = {
1223976,
},
["Sferzata Mistica"] = {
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
["Frantumazione Epurante"] = {
1224733,
},
["Nucleo Protetto"] = {
1224736,
1224749,
},
["Vincolato dal Giuramento"] = {
1239997,
},
["Raffiche Arcane"] = {
1224762,
1224763,
1224765,
},
["Sussurri del Destino"] = {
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
["Vincolato al Destino"] = {
1224865,
1225003,
1228380,
},
["Immagini Frattali"] = {
1227760,
},
["Schegge del Destino"] = {
1224868,
1237184,
},
["Zona di Soppressione"] = {
1224903,
1225015,
},
["Arco di Mana"] = {
1224913,
1224977,
1224980,
1225106,
1249800,
1249801,
1249803,
1249806,
},
["Volo Cosmico"] = {
1224975,
},
["Ordine: Assedio"] = {
1225016,
},
["Scossa Energizzante"] = {
1225113,
1225125,
},
["Pugnale Cerimoniale"] = {
1225162,
1225175,
1225179,
},
["Scarica Anomala"] = {
1225163,
1225166,
1225167,
1225172,
},
["Ondata di Silenzio"] = {
1225193,
1225201,
1225205,
},
["Anima Espulsa"] = {
1225199,
},
["Terrore dell'Ignoto"] = {
1225218,
1225221,
1225226,
1225308,
1239691,
},
["Scarico di Mana"] = {
1225219,
},
["Balzo Cosmico"] = {
1225305,
},
["Anomalia Stabile"] = {
1225309,
1225569,
},
["Frantumazione Galattica"] = {
1225331,
1234817,
1234896,
},
["Riscatto del Destino"] = {
1225440,
1225450,
1226848,
},
["Distorsione di Fase"] = {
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
["Richiamo dell'Anima"] = {
1235213,
},
["Raggio di Scarico"] = {
1225613,
1225617,
1225627,
1225630,
1225639,
1225657,
1225698,
},
["Convergenza del Fuoco dell'Anima"] = {
1225616,
1225624,
1225626,
1225629,
1249065,
1249068,
},
["Mondo nel Crepuscolo"] = {
1249203,
1249213,
1249216,
1249217,
},
["Spuntoni del Crepuscolo"] = {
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
["Protezione del Bronzo"] = {
1225990,
},
["Colpo Annientastelle"] = {
1226360,
1226449,
},
["Nova Annientastelle"] = {
1226042,
},
["Rune del Risveglio"] = {
1226252,
1227667,
1227750,
},
["Legatura d'Infusione"] = {
1226311,
1238197,
1238751,
1243776,
},
["Arco Lungo di Rivafatua"] = {
1242285,
},
["Icore Arcano"] = {
1235797,
1243771,
},
["Morte Rotante"] = {
1226339,
1226587,
1226605,
1226610,
1226641,
},
["Sfregio del Crepuscolo"] = {
1226363,
},
["Orbita Oscura"] = {
1226384,
},
["Scossa Errante"] = {
1226398,
1237734,
},
["Scarica di Sovrinfusione"] = {
1226394,
1226395,
},
["Vincolo di Massa"] = {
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
["Immagine del Sovrano"] = {
1226404,
},
["Spezzato dalle Stelle"] = {
1226420,
},
["Destino Ferito"] = {
1226444,
},
["Potenziamento Malefico"] = {
1226469,
},
["Cava Dolce Cava"] = {
1226482,
},
["Rallentamento di Seta"] = {
1226721,
},
["[Do not use]Astral Infusion Burst"] = {
1226821,
1226824,
},
["Globo Sfregianima"] = {
1226827,
1241090,
},
["Destino Condiviso"] = {
1226842,
},
["Contraccolpo del Nexus"] = {
1226859,
},
["Tuonincanto Primordiale"] = {
1226877,
},
["Collisione di Stelle"] = {
1226879,
},
["Morsi Arcani"] = {
1226954,
1226955,
},
["Vampa Abissale"] = {
1226962,
1226964,
1226967,
1226968,
1226979,
},
["Coltivazione Arcana"] = {
1227031,
1231542,
1231699,
1231702,
},
["Filamento Penetrante"] = {
1227261,
1227742,
},
["Annientamento Logoranima"] = {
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
["Infusione Arcanorunica"] = {
1227284,
1227329,
1237103,
},
["Apocalisse Incombente"] = {
1227338,
1227707,
},
["Cataclisma Astrale"] = {
1227348,
},
["Potenziamento Sfuggente"] = {
1227413,
},
["Pugni del Signore del Vuoto"] = {
1244609,
1244610,
},
["Taglio Famelico"] = {
1227685,
1239123,
1239127,
1239507,
1239519,
1239525,
1239541,
},
["Oblio Instabile"] = {
1227767,
1229335,
},
["[DNT] Ethereal Arcane Cloak"] = {
1227712,
},
["Condensazione Ala del Vuoto"] = {
1227715,
1227897,
},
["Portale di Traslocazione"] = {
1227727,
},
["Oltraggio Arcano"] = {
1227782,
1227784,
1243908,
},
["Implosione d'Essenza"] = {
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
["Presa Agonizzante"] = {
1228030,
1228031,
},
["Adunata della Guardia dell'Ombra"] = {
1228065,
},
["Tempesta Silenziante"] = {
1228161,
1228168,
1228188,
},
["Soffio Dimensionale"] = {
1228163,
1228164,
1228196,
1228197,
1236872,
1237068,
},
["Scossa Cosmica"] = {
1228167,
},
["Mietitura Astrale"] = {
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
["Manifestazione Arcana"] = {
1228211,
1229160,
},
["Marchio Astrale"] = {
1228219,
},
["Collector Energy Progress 02"] = {
1228247,
},
["Collector Energy Progress 03"] = {
1228254,
},
["Marchio del Potere"] = {
1228450,
1228454,
},
["Occhiali Tinti di Mana"] = {
1232228,
},
["Cappello-boomerang"] = {
1233111,
1233141,
1233146,
1233148,
1233155,
},
["Stabilizzazione Assimilante"] = {
1229394,
1242143,
},
["[Do not use]Soulflare Sacrifice"] = {
1230236,
},
["Sacrificio della Vampa d'Anima"] = {
1230237,
1230240,
},
["[Do not use]Mega Arcane Transformation"] = {
1230265,
1230369,
},
["Iride Focalizzante Prismatica"] = {
1252389,
},
["Sacrificio di Mana"] = {
1230513,
1230529,
},
["Schiacciamento Cosmico"] = {
1230690,
1230691,
},
["Nova d'Etere"] = {
1230921,
1233699,
1233700,
1233701,
},
["Awakening Runes"] = {
1230925,
},
["Onda d'Etere"] = {
1230929,
},
["Manifestazione Generica"] = {
1230993,
1230994,
1230995,
},
["Fissione"] = {
1231194,
},
["Impeto Astrale"] = {
1231009,
1236207,
},
["Campione di Azmerloth"] = {
1231072,
},
["Batteria K'areshi Esaurita"] = {
1231104,
},
["Manto di Mana Velato"] = {
1231221,
},
["Abbuffata di Mana"] = {
1231363,
},
["Banchetto di Mana"] = {
1231360,
1242628,
},
["Sequenza Primaria"] = {
1231567,
1231568,
1231569,
1237322,
},
["Sciame del Vuoto"] = {
1272955,
1272957,
1273027,
},
["Scarica di Iperluce"] = {
1231674,
},
["Carica Slegata"] = {
1231691,
},
["Invocazione del Collettore"] = {
1231719,
1231720,
1254321,
},
["Attivazione Collettore dalla Console"] = {
1231721,
1231722,
1231723,
},
["Groviglio di Mana"] = {
1231760,
1231761,
},
["Apparizione Driade"] = {
1231815,
},
["Ritorno al Futuro"] = {
1231881,
},
["Impalamento di Scintinucleo"] = {
1231923,
1257114,
},
["Sintonizzazione Fasce"] = {
1231954,
1237240,
},
["Ritorsione Temporale"] = {
1232262,
},
["Sigillo della Forgia"] = {
1232327,
1232388,
1232392,
1234728,
1234732,
1234746,
},
["Impeto Instabile"] = {
1232407,
1232408,
1232409,
1232410,
1240434,
1240437,
1240440,
},
["Variazione Temporale"] = {
1236723,
},
["Energia Sfuggente"] = {
1232724,
},
["Puntura Oscura"] = {
1244879,
},
["Squarciafasce"] = {
1232929,
},
["Sangue di K'aresh"] = {
1232940,
},
["Immagine Fasica"] = {
1239920,
},
["Sussurri del Vuoto"] = {
1233630,
1233639,
},
["Apparizione Druido Elfo della Notte"] = {
1233242,
},
["Apparizione Paladino Elfo del Sangue"] = {
1233252,
},
["Caricamento Esplosivo"] = {
1233259,
},
["Disco d'Accrescimento"] = {
1252456,
},
["Strappo delle Fasciature"] = {
1233352,
},
["Scheggia di Mana"] = {
1233415,
1233422,
1233423,
},
["Evocazione: Tappeto"] = {
1233538,
},
["Evocazione: Tappeto delle Storie"] = {
1233544,
},
["Congedo Tappeto delle Storie"] = {
1233548,
},
["Prisma Fatuo Inflessibile"] = {
1239674,
},
["Freccia Argentea"] = {
1233602,
1233617,
1233649,
1235356,
1257544,
1257574,
1259870,
},
["Residuo Argenteo"] = {
1233689,
},
["Disco Eterno di Naran"] = {
1233783,
},
["Benedizione di Naran"] = {
1233808,
},
["Dal Futuro"] = {
1233932,
},
["Raggio Stabilizzatore"] = {
1234009,
},
["Apparizione Guerriero Worgen"] = {
1234115,
},
["Apparizione Mago Nano"] = {
1234222,
},
["Gravità Schiacciante"] = {
1234248,
},
["Gravità Negativa"] = {
1234249,
},
["Schiacciato"] = {
1234251,
},
["Rituale dei Nobili Oscuri"] = {
1234260,
1247803,
},
["Detonazione Fotonica"] = {
1234310,
1234316,
1234324,
1234579,
1235346,
},
["Io Sono le Mie Cicatrici!"] = {
1242022,
},
["Tocco di Malizia"] = {
1242992,
},
["Magie Instabili"] = {
1234774,
1234775,
},
["Fauce Cosmica"] = {
1234902,
},
["Bagliore Dimensionale"] = {
1234541,
},
["Raffica Argentea"] = {
1234564,
1235553,
1235617,
1243981,
1243982,
},
["Pilone d'Attacco Etereo"] = {
1234674,
},
["Antenna Astrale"] = {
1239641,
},
["[DNT] Teleport To Ethereal"] = {
1234776,
},
["Collasso del Nexus"] = {
1234906,
},
["Squartamento Dimensionale"] = {
1234907,
},
["Assimilazione di Mana"] = {
1235191,
1235223,
1235233,
},
["Abbraccio della Vincolatrice d'Anime"] = {
1235633,
},
["Frusta Mistica di Naazindhri"] = {
1239810,
},
["Pozzo Tetro"] = {
1282027,
1282028,
},
["Getto Astrofisico"] = {
1237097,
1237098,
},
["Proiettore Perfido"] = {
1235566,
1244444,
},
["Caccia Implacabile"] = {
1235614,
},
["Mondo Spezzato"] = {
1237080,
},
["Espulsione dell'Anima"] = {
1236127,
},
["Runa della Forza Esplosiva"] = {
1236192,
},
["Repulsore Arcano"] = {
1236228,
1236229,
},
["Distorsione Temporale Inferiore"] = {
1236231,
1260277,
},
["Balzo Frangidune"] = {
1236251,
},
["Benedizione di Nalorakk"] = {
1236351,
},
["Affinatura Incantata da Contrabbandiere"] = {
1237009,
1237010,
1237012,
1237013,
},
["Soffio Cosmico"] = {
1236548,
},
["Baluardo Arcano"] = {
1293661,
},
["Rigenerazione Arcana"] = {
1236600,
},
["Collector Energy Progress 01"] = {
1236646,
},
["Tessitura Eterna"] = {
1236910,
},
["Geyser Arcano"] = {
1236778,
},
["Favore della Driade"] = {
1236851,
},
["Nucleo Esaurito"] = {
1236835,
1237766,
1259146,
1259147,
},
["[Do not use]Arcane Armor"] = {
1236882,
},
["Ondata d'Energia"] = {
1237011,
},
["Potenziamento Etereo"] = {
1237082,
1237142,
1237202,
1237208,
1245763,
1251149,
},
["Energia di Fase"] = {
1237094,
1237095,
1238017,
},
["Teletrasporto: Ecosfera Al'dani"] = {
1237124,
},
["[DNT] Ping Nearby Summon"] = {
1237136,
},
["Destini Frantumati"] = {
1237186,
},
["Destino Frantumato"] = {
1237188,
},
["Sete Insopportabile"] = {
1237193,
},
["Via dell'Ecosfera"] = {
1237215,
},
["Lancio Disabilitante"] = {
1237256,
},
["Potere in Prestito"] = {
1237293,
1237298,
},
["Scarica Gamma"] = {
1237325,
},
["Salva dell'Arcanocostrutto"] = {
1237381,
1237598,
1237600,
},
["Legatura Divorante"] = {
1259213,
1259216,
1259229,
},
["[DNT] Ping Nearby Monster"] = {
1237590,
},
["Marchio della Capitana dei Guardaboschi"] = {
1237614,
1259856,
1260100,
},
["Espulsione di Massa"] = {
1237694,
},
["Nova di Polvere Stellare"] = {
1237695,
},
["Campo di Detriti"] = {
1237696,
},
["Ira Entropica"] = {
1237700,
},
["Crociata Distorta"] = {
1237711,
1257606,
},
["11.2 Delves - Ethereals01 - V03 - Energy Pipe: Explosion (Hufton)"] = {
1237714,
},
["Freccia di Rimbalzo Argentea"] = {
1237729,
1259869,
},
["Mana Sovraccaricato"] = {
1237718,
},
["[PH] Pitlord AoE"] = {
1237722,
},
["Anima di Velaryn"] = {
1237743,
},
["Anima di Adarus"] = {
1237767,
},
["Anima di Ilyssa"] = {
1237760,
},
["Invocazione Echeggiante"] = {
1237769,
1238867,
},
["[DNT] Ping Nearby Cave Draenei"] = {
1237840,
1239602,
},
["Abbraccio dell'Anima Infranta"] = {
1237859,
},
["[Do not use]Precast missile from tubes"] = {
1237870,
},
["[Do not use]Precast missile"] = {
1237872,
1240059,
},
["Perdita Arcana"] = {
1262630,
1264042,
},
["Momento di Fame"] = {
1238488,
1238495,
},
["Schegge di Vuotovitreo"] = {
1238693,
},
["Barriera di Vuotovitreo"] = {
1238697,
},
["Frammentanime"] = {
1238739,
},
["Assalto Frantumato"] = {
1238840,
},
["Tempesta Echeggiante"] = {
1238873,
1238874,
1238878,
},
["Devastazione Ombrale"] = {
1238909,
},
["Tranquillità Cosmica"] = {
1239134,
},
["Via del Divoratore"] = {
1239155,
},
["Massacro Cosmico"] = {
1239401,
1239494,
},
["Apparizione di Cromie"] = {
1239496,
},
["Rifiuti Cosmici"] = {
1239533,
},
["Allontanamento di Cromie"] = {
1239534,
},
["Seconda Occasione"] = {
1239537,
},
["Voracità: Sigillo della Fiamma"] = {
1239540,
},
["[DNT] Ping Mean Summon"] = {
1239670,
},
["Assalto Mistico"] = {
1239773,
},
["Frantumazione Mistica"] = {
1239792,
},
["Scarica Slegata"] = {
1239963,
},
["Focus Slegato"] = {
1239973,
1239974,
},
["[Do not use]Essence Implosion"] = {
1239989,
},
["Dono degli Ossequenti"] = {
1240000,
1240578,
},
["Barriera del Giuramento"] = {
1240002,
},
["Bombe a Tempo"] = {
1240102,
},
["Soul Shear - NYI"] = {
1240192,
},
["Morso del Divoratore"] = {
1240201,
1241532,
1241534,
},
["Dono dello Sguardo Vuoto"] = {
1240202,
1241922,
},
["Raggio Focalizzato"] = {
1240203,
},
["[Do not use]Living Silk Barrier"] = {
1240383,
},
["Cancel Volatile Surge"] = {
1240564,
},
["Vampata Astrale"] = {
1240705,
1240708,
1251092,
},
["Cancel Astral Burn"] = {
1240713,
},
["Bruciamagia"] = {
1240754,
1240756,
1240763,
1240765,
},
["[Do not use]Breath Noose"] = {
1240766,
},
["Schianto Energizzato"] = {
1240811,
1240820,
1240821,
},
["Invocazione Fasica"] = {
1240915,
1241174,
},
["Meteoriti"] = {
1240913,
},
["Detonarcana Eradicante"] = {
1240916,
},
["Raffica Erratica"] = {
1240925,
1241000,
},
["Effetto Sparizione Palla di Neve"] = {
1241006,
},
["Ultimo Avvertimento"] = {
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
["Rintanamento Arcano"] = {
1241312,
},
["Arcanoscudo"] = {
1241303,
1255450,
},
["[DNT]cosmic missile"] = {
1241381,
},
["[DNT]Power up"] = {
1241407,
},
["Intuizione Abile"] = {
1241530,
},
["Baluardo del Crepuscolo"] = {
1254715,
},
["Infusione del Portale"] = {
1241753,
1241777,
},
["Consapevolezza Geniale"] = {
1241759,
},
["Precisione del Dragofalco"] = {
1241761,
},
["Focus Frenetico"] = {
1241762,
},
["Tenacia della Natura"] = {
1241764,
},
["Conduttura di Mana"] = {
1241765,
1241787,
1241790,
1241791,
1241793,
1241795,
1241796,
},
["Immolazione dell'Anima"] = {
1242475,
},
["Bomba a Tempo K'areshi"] = {
1242033,
},
["Echi del Destino"] = {
1242000,
1242006,
},
["Conseguenze Brucianti"] = {
1242208,
1242212,
1242222,
},
["Mal di Teletrasporto"] = {
1242233,
},
["Chiamata della Legione: Inquisitore Infernale"] = {
1242276,
},
["Tsunami Arcano"] = {
1242357,
},
["Chiamata della Legione: Scorticatore Infernale"] = {
1242368,
},
["Salto Infernale"] = {
1242378,
1277094,
},
["Rubanima Infernale"] = {
1242390,
},
["Chiamata della Legione: Carceriere Infernale"] = {
1242391,
},
["Balzo Fasico"] = {
1242414,
1242432,
},
["[DNT]DO not target me if I have this Soulfire Convergence"] = {
1242429,
},
["[DNT]DO not target me if I have Soulfray Annihilation"] = {
1242434,
},
["Lama Soffusa di Vuoto"] = {
1242465,
1242466,
},
["Vacuità"] = {
1242492,
1242504,
},
["Funesto"] = {
1242495,
},
["Catastrofico"] = {
1242496,
},
["Artigli Fantasma"] = {
1242547,
},
["Frammentanime Migliorato"] = {
1242763,
},
["Dolce Liberazione"] = {
1242768,
1244307,
},
["Etereo Consumato"] = {
1242777,
1242780,
},
["Sferzata Arcana"] = {
1242784,
},
["Grida di un Cielo Dimenticato: An'xoth"] = {
1242875,
},
["Gravità Abissale"] = {
1242881,
},
["Grida di un Cielo Dimenticato: An'zuq"] = {
1242895,
},
["Grida di un Cielo Dimenticato: An'shuul"] = {
1242897,
},
["Implosione Abissale"] = {
1242901,
},
["Nova dell'Anima"] = {
1242903,
},
["Tecniche Proibite"] = {
1242917,
},
["Puntura Slegata"] = {
1243010,
1243019,
1243023,
1243027,
},
["Assalto Distorcente Incorporeo"] = {
1243133,
},
["Breccia del Contenimento"] = {
1243165,
1243272,
},
["Tecnica di Khadgar"] = {
1243492,
},
["Tecnica di Aegwynn"] = {
1243507,
},
["Consapevolezza Traboccante"] = {
1243542,
},
["Spazio Spezzato"] = {
1243693,
1243694,
},
["Frammento di Spazio"] = {
1243699,
},
["Soppressione Globo d'Energia"] = {
1243882,
},
["Fiasca del Potere"] = {
1243926,
},
["Singolarità Arcana"] = {
1244001,
},
["Cancello del Fatuo Caotico"] = {
1246637,
},
["Tazavesh, il Bazar Celato, Modalità Difficile"] = {
1244018,
},
["Epurazione del Vuoto"] = {
1244220,
},
["Lama del Divoratore"] = {
1244222,
},
["Ultimatum Oscuro"] = {
1244229,
},
["Tormento Incessante"] = {
1244235,
1244237,
1277769,
},
["Esplosione d'Assedio Arcana"] = {
1244255,
},
["Fossa della Voracità"] = {
1244262,
1244263,
},
["Dolce Sofferenza"] = {
1244295,
},
["Ombra Separata"] = {
1244302,
1244303,
},
["Energia Torrenziale"] = {
1244311,
},
["Missili Sovralimentati"] = {
1244329,
1277009,
},
["Garza dell'Etere Simbiotica"] = {
1245429,
},
["Canto Funebre della Morte"] = {
1244412,
1249615,
1249618,
1249620,
1249663,
},
["Guardia dell'Ombra, a Me!"] = {
1244448,
},
["Eco Forgiata"] = {
1244502,
},
["Ferita Runica"] = {
1244910,
},
["Vilsguardo Persistente"] = {
1245122,
1245166,
1246915,
},
["Dispositivo Arcano Improvvisato"] = {
1245137,
1283877,
},
["Rintocco del Mietitore"] = {
1245470,
1245523,
},
["Salva di Mana"] = {
1245611,
1245612,
1245615,
1245618,
},
["[Do not use]Soulweave Chrysalis"] = {
1245670,
},
["Frantumazione d'Essenza"] = {
1245759,
},
["Sfere Esplosive"] = {
1246002,
},
["Fuoriuscita Sintonizzata"] = {
1246022,
},
["Alimentazione Omega"] = {
1246053,
},
["Impeto del Vuoto"] = {
1246160,
},
["Crepitio di Mana"] = {
1246217,
},
["Risucchio Arcano"] = {
1246233,
},
["Tagliafase"] = {
1246328,
},
["Detonazione Galvanica"] = {
1246359,
},
["Reazione Nulla"] = {
1246446,
},
["[DNT]Ok to break the machine"] = {
1246538,
},
["Anima Temprata"] = {
1246555,
},
["Immolazione Spontanea"] = {
1246556,
},
["Abbraccio della Falce"] = {
1246558,
},
["Dovere Eterno"] = {
1246562,
},
["Mana Selvaggio"] = {
1246733,
},
["Scheggia d'Energia"] = {
1246754,
},
["Energia Devastante"] = {
1246775,
1250008,
},
["Piloni d'Infusione"] = {
1246993,
1250103,
1252185,
},
["Impeto Arcano"] = {
1246947,
},
["Nova Straripante"] = {
1247029,
},
["Iperinfusione"] = {
1247045,
},
["Artiglio Frattale"] = {
1247212,
1247213,
},
["Preda Indebolita"] = {
1247415,
},
["Stregoneria Sferica"] = {
1247525,
},
["Ingordigia d'Anime"] = {
1247534,
},
["Istinto Demoniaco"] = {
1247538,
},
["Lucidità di Akil'zon"] = {
1301768,
},
["Trappola di Traslazione Artigianale"] = {
1247690,
},
["Flussi Temporali Manifesti"] = {
1247757,
1247760,
1247761,
},
["Destabilizzazione dei Flussi Temporali"] = {
1247762,
},
["Destabilizzazione Temporale"] = {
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
["Tempo Stabilizzato"] = {
1247901,
},
["Portale: Guglia dell'Odio"] = {
1247959,
},
["Riflessi del Crepuscolo"] = {
1248053,
1249912,
},
["Essenza Mescolata"] = {
1248064,
},
["Potenziamento Traslocazionale"] = {
1248066,
},
["Portale: Guglia della Pena"] = {
1248075,
},
["Portale: Fossa della Perfidia (Spedizione: Arena Sfregiavuoto)"] = {
1248117,
},
["Teletrasporto: Traversa degli Intrighi"] = {
1248186,
1289775,
},
["Sovraccarico Stellare"] = {
1248479,
},
["Esoscheletro Cosmico"] = {
1248666,
1248667,
1265844,
},
["Protezione Accelerante"] = {
1271317,
},
["Protezione dello Spirito"] = {
1248702,
},
["Lancia Biliare Corrosiva"] = {
1295761,
},
["Dissoluzione Assoluta"] = {
1248975,
},
["Missili Arcani Potenziati"] = {
1249258,
},
["Notturno"] = {
1329629,
1329637,
1329642,
1329643,
1329646,
1329657,
1329660,
},
["Falene Lunari"] = {
1332253,
1332257,
1332258,
},
["Potenziale della Notte"] = {
1316428,
1316429,
1328480,
1328500,
},
["Nova della Scheggia Stellare"] = {
1249454,
},
["Scheggia Stellare"] = {
1249456,
1254385,
},
["Rito della Caccia"] = {
1249812,
},
["Assalto Ombrale"] = {
1249996,
1259220,
},
["Chiaroveggente"] = {
1250914,
},
["Matrice delle Linee di Faglia"] = {
1251626,
},
["Teletrasporto del Vuoto"] = {
1293823,
1300994,
},
["Prisma della Salvaguardia"] = {
1251386,
1266508,
},
["Matrice della Salvaguardia"] = {
1251388,
1251389,
1294321,
},
["Debolezza nel Dolore"] = {
1332063,
},
["Illuminazione Arcana"] = {
1251594,
1284782,
},
["[DNT] Active Conduit"] = {
1251634,
1265868,
},
["Carica di Riflusso"] = {
1251772,
1257836,
1282915,
},
["Frattura Cosmica"] = {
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
["Nova del Prodigio"] = {
1252416,
},
["Emettitore Cosmico Illegale"] = {
1252705,
1252710,
},
["Raggio Multi-Riduttore"] = {
1252868,
},
["Luna Rossa"] = {
1252871,
1253582,
},
["[DNT] Impact Visual"] = {
1326582,
},
["Barriera di Albaluce"] = {
1253770,
},
["Missili Annullamagia"] = {
1253230,
1253237,
},
["Colpo Vorpal"] = {
1253254,
1281756,
},
["Squarcio Vorpal"] = {
1253269,
},
["Mini Spappolatore 9000"] = {
1253296,
1253301,
},
["Caduta dal Vuoto"] = {
1253304,
1256301,
1256302,
1256322,
},
["Impositore di Gioia"] = {
1253319,
},
["Sollevazione Meteoritica"] = {
1253377,
},
["Caduta Meteoritica"] = {
1253391,
},
["Strada per l'Oblio"] = {
1253399,
},
["Stato della Materia"] = {
1253402,
},
["Echi Celestiali"] = {
1253415,
1256312,
},
["Diluvio Arcano"] = {
1253614,
1291020,
1293598,
},
["Cancellazione Rapida"] = {
1253668,
},
["Protezione della Guardia Magica"] = {
1253683,
1253686,
1278049,
1284466,
},
["Ora Finale"] = {
1253805,
},
["Concentrazione Ultraterrena"] = {
1253817,
},
["Armamenti Consacrati"] = {
1253836,
},
["Lancia del Cielo"] = {
1253878,
1263970,
1266620,
1267049,
1286577,
},
["Lame da Guerra del Cielo"] = {
1253915,
1253984,
1254076,
1254077,
},
["Collasso della Singolarità"] = {
1254411,
},
["Via dei Ventolesto"] = {
1254400,
},
["Razzia Sfregiavuoto"] = {
1254561,
1254769,
},
["Globo del Rifornimento"] = {
1254534,
1254570,
1254577,
},
["Sentiero dell'Abbandono Oscuro"] = {
1254551,
},
["Sentiero del Morbo Inflessibile"] = {
1254555,
},
["Sentiero del Pinnacolo Supremo"] = {
1254557,
},
["Sentiero degli Abissi Cavernosi"] = {
1254559,
},
["Sentiero del Nucleo Infranto"] = {
1254563,
},
["Via del Magistro Devoto"] = {
1254572,
},
["Rilascio d'Energia"] = {
1254595,
},
["Marea Nera"] = {
1254635,
1263253,
1263255,
1263256,
1285719,
1287074,
},
["Pozzo Tonante"] = {
1254642,
1254644,
},
["Velo dell'Imbrunire"] = {
1254722,
1254929,
},
["Devozione del Crepuscolo"] = {
1254891,
},
["Raffica di Dardi delle Ere"] = {
1254761,
1255423,
},
["Teletrasporto: Pinnacolo dei Ventolesto"] = {
1254840,
},
["Nova Vorace"] = {
1254856,
},
["Squarcio del Crepuscolo"] = {
1254886,
},
["Forza del Crepuscolo"] = {
1254890,
},
["Dardo Entropico"] = {
1254928,
},
["Vertical Beam Cosmetic"] = {
1255157,
},
["Teletrasporto: Caverne di Maisara"] = {
1255247,
},
["Teletrasporto: Fossa di Saron"] = {
1255366,
},
["Teletrasporto: Punta del Nexus Xenas"] = {
1255391,
},
["Teletrasporto: Terrazza dei Magisteri"] = {
1255433,
},
["Esperimento Alchemico Studentesco"] = {
1255598,
},
["Abbraccio della Fine"] = {
1256294,
1256309,
},
["Accelerazione di Massa"] = {
1256295,
},
["Meteora Caduta dal Vuoto"] = {
1256304,
1256305,
},
["Devastatore del Mondo"] = {
1256353,
1256618,
1256619,
},
["Divoramento Arcano"] = {
1256691,
1256693,
},
["Ira Celestiale"] = {
1256894,
},
["Sovraccarico di Scintinucleo"] = {
1257126,
},
["Picco di Scintinucleo"] = {
1257079,
1257091,
1265334,
1284664,
},
["Scossa Erratica"] = {
1257099,
1257105,
},
["Impatto Astrale"] = {
1257216,
1257220,
1257221,
},
["Detonazione di Scintinucleo"] = {
1257509,
1257526,
},
["Accesso Negato!"] = {
1257539,
},
["Nova di Scintinucleo"] = {
1257752,
},
["Tocco dell'Arcimago"] = {
1258036,
1258134,
},
["Bacchetta Malefica dei Ramovile"] = {
1258247,
},
["Scossa di Zed!"] = {
1259087,
},
["Dardo Divorante"] = {
1259218,
},
["Arcanocristallo Leggermente Stabilizzato"] = {
1259273,
1259503,
},
["Iniezione Cosmica"] = {
1259291,
},
["Zona Celestiale"] = {
1259328,
},
["Scia del Predatore"] = {
1259431,
},
["Ombra del Requiem Empireo"] = {
1264325,
1268775,
},
["Focus Tetro"] = {
1260008,
1260013,
},
["Protezione di Jaina"] = {
1260225,
1260233,
1260242,
},
["Storia Vissuta da Troll"] = {
1261109,
1281858,
},
["Taglio Dimensionale"] = {
1260448,
},
["Cronodono"] = {
1260484,
},
["Cicli d'Energia"] = {
1260568,
},
["Annullamento Impeto Instabile"] = {
1260587,
},
["Progresso del Portale"] = {
1261252,
},
["Armatura di Anime"] = {
1261414,
},
["Regno dei Caduti"] = {
1261460,
},
["Ossa"] = {
1261760,
},
["Eclissato"] = {
1262055,
},
["Collasso del Flusso"] = {
1262084,
1262088,
1262089,
1264029,
1264037,
1264040,
},
["Costellazione Oscura"] = {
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
["Contusione Calmante"] = {
1262661,
},
["Falciata Spirituale"] = {
1269144,
},
["Fiamme Astrali"] = {
1263250,
},
["Fuochi Ascendenti"] = {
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
["Slancio Fasico"] = {
1284778,
1284792,
},
["Dardo Rivelatore"] = {
1264182,
},
["Barriera d'Energia"] = {
1291278,
},
["Chakram della Luce Lunare"] = {
1264949,
},
["Requiem del Crepuscolo"] = {
1266096,
},
["Crescendo Cosmico"] = {
1264948,
},
["Pantano Dissacrato"] = {
1265329,
},
["Pantano Consacrato"] = {
1265370,
},
["Aspirazione di Energia"] = {
1265380,
1265404,
1265408,
1279965,
},
["Flagellazione Spirituale"] = {
1265495,
1265496,
},
["Stelle Frantumanti"] = {
1265802,
},
["Salva Stellare"] = {
1265826,
},
["Spazzata Azzurra"] = {
1265867,
1265871,
1265872,
1279796,
},
["Horizontal Beam Cosmetic [DNT]"] = {
1265879,
},
["Entropia del Fatuo"] = {
1265941,
},
["Lama da Guerra del Cielo"] = {
1266592,
},
["Scarica di Vuoto Riecheggiante"] = {
1266333,
1266341,
},
["Potenza a Ponte"] = {
1266614,
},
["Aspirazione di Luce"] = {
1266808,
1266809,
1266810,
1266897,
},
["Implosione Stellare"] = {
1266898,
1266903,
},
["Repulsione dello Scudo del Vuoto"] = {
1268837,
},
["Sfida al Destino Migliorata"] = {
1268881,
},
["Strillo Cosmico"] = {
1268948,
},
["Frantumazione dei Cosmi"] = {
1269397,
1269398,
1269399,
1269405,
},
["Impulso della Linea di Faglia"] = {
1269768,
},
["Interconnect Complete Beam [DNT]"] = {
1269863,
1269896,
1269925,
},
["Sguardo Diabolico"] = {
1269885,
1269886,
1269892,
},
["Stretta del Cosmo"] = {
1270011,
},
["Evocazione: Scintilla Arcana"] = {
1270247,
1285716,
},
["Marchiatura Mistica"] = {
1270294,
},
["Frantumazione Arcana"] = {
1270356,
},
["Corruzione Arteriosa"] = {
1270430,
},
["Consunzione Controllata"] = {
1270580,
1270582,
},
["[DNT]Cynosure Teleport"] = {
1270606,
},
["Barriera Deforme"] = {
1270697,
},
["Convergenza Collassante"] = {
1270887,
1270888,
},
["Impatto Fendistelle"] = {
1270921,
1283590,
},
["[DNT] Player Immune"] = {
1271018,
},
["Cielo Vincolato dal Vuoto"] = {
1271041,
1271042,
1271043,
1271046,
1271052,
},
["Schianto Esplosivo"] = {
1271079,
1271080,
},
["Ingozzamento del Vuoto"] = {
1271193,
1271197,
},
["Strillo Isolante"] = {
1271209,
1271210,
},
["Marchio del Vuoto"] = {
1271355,
},
["Furia della Stella"] = {
1271663,
},
["Fame Miserabile"] = {
1271681,
},
["Pioggia Entropica"] = {
1281957,
},
["Scrutare nell'Abisso"] = {
1272416,
},
["Corsa del Vuoto"] = {
1272422,
1272778,
},
["Lame Forgiate dall'Anima"] = {
1272432,
},
["Rintocco Cosmico"] = {
1272479,
},
["Assalti Singolari"] = {
1272770,
},
["Consumo Migliorato"] = {
1272817,
},
["Spirito Bruciato"] = {
1272832,
},
["Lama Ombrale"] = {
1272842,
},
["Requiem della Morte"] = {
1273158,
1273375,
1286915,
},
["Collegamento Dimensionale"] = {
1276062,
},
["Reintegrazione"] = {
1276276,
1276278,
1276369,
1276435,
1276440,
},
["Scintillardente"] = {
1276485,
},
["Paradiso e Inferno"] = {
1276524,
1276525,
1276526,
1276527,
1287445,
},
["Breccia Dimensionale"] = {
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
["Esaurimento Potenza"] = {
1277875,
},
["Evocazione: Scintilla d'Ombra"] = {
1277954,
},
["Guida di Lindormi"] = {
1278156,
},
["Condotto d'Energia: Esplosione"] = {
1278890,
},
["Veggenza della Faglia"] = {
1279026,
},
["Carapace di Arenaria"] = {
1279185,
1280163,
},
["Sfruttamento del Cosmo"] = {
1279247,
},
["Iride dell'Oblio"] = {
1279463,
1280914,
1282016,
1282017,
1286407,
},
["Scheggiastelle"] = {
1279512,
1279581,
1281466,
1281473,
1282441,
1285510,
},
["Runa dei Globi Toccati dal Vuoto"] = {
1279596,
1286716,
1286721,
},
["Runa dell'Autoguarigione"] = {
1287908,
},
["Runa del Guscio Corrotto dal Vuoto"] = {
1287955,
},
["Runa degli Echi"] = {
1303048,
1303071,
},
["Missili Divini"] = {
1280062,
},
["Bloccato!"] = {
1280668,
},
["[DNT] One Health"] = {
1280900,
},
["[DNT] Kill Self"] = {
1280959,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - Interact"] = {
1282002,
},
["Pozza Abissale"] = {
1282004,
1282006,
1282008,
},
["Nel Pozzo Tetro"] = {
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
["Sguardo di Ula'tek"] = {
1282080,
},
["Nuclei del Vuoto"] = {
1282246,
},
["Fissione Cosmica"] = {
1282249,
1282372,
1282390,
},
["Detonazione Astrale"] = {
1282251,
1282252,
},
["Nucleo Carico"] = {
1282269,
1282373,
1282375,
},
["Raccolta del Nucleo"] = {
1282412,
1282423,
1282425,
1282428,
1284580,
},
["Mana Disgregato"] = {
1282605,
1282610,
},
["Corvi Lunari"] = {
1282647,
1282762,
1282764,
1283965,
1284448,
},
["Comunione Felina"] = {
1282885,
},
["Rigurgito di Mana"] = {
1283392,
1283398,
},
["Raggio Dislocante"] = {
1283394,
},
["Percorso Tortuoso"] = {
1283435,
},
["Retroazione del Nexus"] = {
1283538,
},
["Scarica di Riposizionamento"] = {
1284552,
1284554,
1284592,
},
["Nuoto Rapido"] = {
1284614,
},
["Bloodsoaked FX"] = {
1284653,
},
["Bomba di Mana Rimbalzante"] = {
1284713,
1284717,
},
["Pozza di Mana"] = {
1284716,
},
["Condotto Instabile"] = {
1284738,
1285414,
1285417,
},
["Assalto Traslato"] = {
1284775,
},
["Ordine: Slancio Fasico"] = {
1284791,
},
["Prisma di Soppressione"] = {
1284931,
},
["Matrice di Soppressione"] = {
1284933,
},
["Sinfonia Tetra"] = {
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
["Manto Nero"] = {
1285685,
},
["Mezzanotte Perpetua"] = {
1285722,
1285723,
1287447,
},
["[DNT] Arcane Spark Periodic"] = {
1285793,
},
["Corrente Eccessiva"] = {
1285827,
},
["Teleport to Dalaran [DNT]"] = {
1285931,
},
["Missili di Veleno"] = {
1285981,
1291588,
1291668,
},
["Eruzione del Pilone"] = {
1286009,
},
["Teletrasporto: Arena Sfregiavuoto"] = {
1286119,
1289777,
},
["Ricordi di Alleria"] = {
1286142,
1286143,
},
["Scintilla del Vuoto"] = {
1286408,
},
["[DNT] March of Time"] = {
1286615,
1286616,
},
["[DNT] Void Torch"] = {
1286633,
},
["Sentiero della Natura Fiorente"] = {
1286801,
},
["Sentiero del Combattente Brutale"] = {
1286804,
},
["Sentiero dell'Aspirante Valoroso"] = {
1286807,
},
["Sentiero del Contrabbandiere Infido"] = {
1286809,
},
["Sentiero dell'Evoluzione Velenosa"] = {
1286812,
},
["Sentiero del Tempio Sacro"] = {
1286828,
},
["Sentiero del Conquistatore Dormiente"] = {
1286831,
},
["Ritirata di Hal'hadar"] = {
1286938,
},
["Esplosione Macchina Rabbiosa"] = {
1287422,
},
["Esplosione Macchina Rabbiosa Principale"] = {
1287431,
},
["Ritirata della Mente Alveare"] = {
1287531,
},
["Runa della Persistenza"] = {
1287663,
1287665,
},
["Impeto Reciso"] = {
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
["Forma da Amico di Filippa"] = {
1288207,
},
["Teletrasporto Presenza"] = {
1289568,
},
["Teletrasporto: Altare delle Zanne"] = {
1289772,
},
["Teletrasporto: Tana di Nalorakk"] = {
1289773,
},
["Teletrasporto: Valle Accecante"] = {
1289776,
},
["Teletrasporto: Pozze della Vita di Rubino"] = {
1289780,
},
["Nova della Traslazione"] = {
1294334,
},
["Nucleo Energetico Instabile"] = {
1290715,
1290718,
},
["Detonazione di Megaton"] = {
1290751,
1290777,
},
["Deviazione Arcana"] = {
1290802,
1290806,
},
["Increspatura del Sifoide"] = {
1290935,
1290949,
},
["Barriera Temporale"] = {
1291636,
},
["Scudo di Radiazione"] = {
1294857,
},
["Scudi del Vuoto"] = {
1293851,
},
["Catene di Gravità"] = {
1293567,
},
["Legami Cosmici"] = {
1294041,
},
["Quasar a Spirale"] = {
1294750,
1294751,
},
["Equilibrio d'Essenza"] = {
1297831,
},
["Pioggia Finissima"] = {
1292480,
1292481,
1292484,
1292485,
},
["Propulsione Arcana"] = {
1292703,
},
["Bomba Accelerante"] = {
1293094,
1293099,
},
["Vortice del Rapimento"] = {
1293219,
1293220,
},
["Raffica Divorante"] = {
1293243,
},
["Efflusso Rigenerativo"] = {
1293274,
1293280,
},
["Frattura Mistica"] = {
1293511,
},
["Energia Sfrenata"] = {
1293612,
},
["Onda d'Urto Galattica"] = {
1294951,
},
["Urlo Riverberante"] = {
1294861,
},
["Angoscia Arcana"] = {
1294902,
},
["Grafica Esplosione Batteria Arcana"] = {
1295018,
},
["Ripristino Essenza"] = {
1295134,
1295164,
},
["Scudo di Massa"] = {
1295136,
},
["Vapore Spezza-Legame"] = {
1295552,
},
["Sollevazione Galattica"] = {
1295460,
},
["Residuo Galattico"] = {
1295465,
},
["Accelerante del Vuoto"] = {
1295475,
1295477,
},
["Bombardamento Nebuloso"] = {
1295645,
},
["Dardo Prismatico"] = {
1295923,
1295924,
1295939,
},
["Dardo Prismatico!"] = {
1295942,
},
["Protocollo di Salva"] = {
1296088,
},
["Evocazione: Protocollo di Protezione degli Hal'hadar"] = {
1296292,
},
["Protocollo di Protezione degli Hal'hadar"] = {
1296750,
1296755,
},
["Pilone di Cura"] = {
1296319,
1297058,
},
["Anima Disfata"] = {
1296420,
},
["Angoscia di Astalor"] = {
1296470,
},
["Evocazione: Risucchiatore Arcano"] = {
1296679,
},
["Vapore Curativo"] = {
1297050,
},
["Rito di Jan'alai"] = {
1297655,
},
["Rito di Halazzi"] = {
1297663,
},
["Rito di Akil'zon"] = {
1297664,
},
["Rito di Nalorakk"] = {
1297665,
},
["Legagemma Miasmatico"] = {
1297709,
},
["Immagini Arcane"] = {
1297741,
},
["Getto ad Arco"] = {
1299073,
1299074,
},
["Schianto Caotico"] = {
1299079,
},
["Pugno Arcano"] = {
1299087,
},
["Scarica di Colpi Arcana"] = {
1299307,
1299308,
1299309,
1299310,
},
["Ondata Astrale"] = {
1299406,
},
["Dominio della Materia Oscura"] = {
1299498,
},
["Sputo Energizzato"] = {
1300408,
1300411,
1300420,
},
["Spiriti Vorticanti"] = {
1301485,
},
["Via dagli Hash'ey"] = {
1305610,
},
["Invisibilità dell'Hash'ey"] = {
1304904,
},
["Angoscia Erratica"] = {
1305727,
},
["Annientamento del Velo del Vuoto"] = {
1307283,
1307323,
},
["Raggio Tagliafaglia"] = {
1307304,
1307434,
},
["Rimozione Sfinimento"] = {
1308938,
},
["Immagini Rifrattive"] = {
1309497,
},
["Rifrazione"] = {
1309786,
1309787,
},
["Rifazione Amplificata"] = {
1309793,
},
["Prosciugamento Barriera"] = {
1313803,
},
["Runa della Massa Critica"] = {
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
