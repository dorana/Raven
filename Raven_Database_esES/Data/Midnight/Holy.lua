local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Toque mortífero"] = {
292368,
},
["Palabra de poder: escudo"] = {
17,
11647,
11835,
11974,
17139,
20697,
22187,
27607,
29408,
32595,
35944,
36052,
41373,
44175,
44291,
46193,
66099,
71548,
71780,
83842,
84039,
102409,
113734,
122808,
127399,
135313,
136100,
165718,
211558,
226076,
284471,
318158,
344426,
419882,
456816,
1246768,
1254306,
},
["Vanguardia"] = {
1268810,
},
["Caída lenta"] = {
88473,
},
["Renovar"] = {
139,
8362,
11640,
22168,
23895,
25058,
27606,
31325,
34423,
36679,
36969,
37260,
37978,
38210,
41456,
44174,
46192,
46563,
47079,
56332,
57777,
60004,
61967,
62333,
62441,
66177,
66537,
71932,
84824,
93094,
165737,
172717,
192149,
224528,
240164,
258615,
273769,
290108,
294342,
314657,
332666,
413928,
430529,
451522,
473506,
},
["Provocar"] = {
263739,
},
["Poción de sanación"] = {
40535,
},
["Aura de devoción"] = {
465,
8258,
17232,
41452,
52442,
57740,
58944,
165712,
353101,
1246162,
1246165,
},
["Protección divina"] = {
498,
13007,
27779,
174967,
174968,
174987,
403876,
1261559,
},
["Purificar"] = {
527,
232084,
232087,
240166,
262310,
299258,
311715,
413393,
425533,
425554,
430550,
444546,
1256037,
1256038,
1256039,
1256150,
1256153,
1256154,
1256155,
1256197,
1256198,
1256222,
1256223,
1256224,
1256238,
1256239,
1256240,
1256241,
1256242,
1256243,
1265847,
1265848,
1265851,
1266035,
1266036,
1266037,
},
["Disipar magia"] = {
528,
15090,
17201,
23859,
27609,
43577,
63499,
65546,
173127,
182887,
235101,
286556,
1237390,
},
["Punición"] = {
585,
35155,
61923,
69967,
71546,
71778,
71841,
71842,
104503,
111010,
114855,
117935,
168380,
183555,
197428,
214288,
220120,
222253,
227542,
239688,
239736,
240159,
266146,
266970,
277204,
286432,
289635,
290097,
291349,
291463,
291464,
291465,
294341,
295678,
332705,
413939,
419880,
451771,
1258856,
1271090,
1278766,
},
["Desvanecerse"] = {
327821,
},
["Rezo de sanación"] = {
596,
13857,
15585,
30604,
33152,
35943,
59698,
78966,
93091,
98367,
172887,
176467,
177143,
183550,
204446,
220118,
240167,
266969,
458487,
1214471,
1244916,
},
["Imposición de manos"] = {
633,
9257,
17233,
150743,
176094,
176254,
234320,
283630,
348503,
413456,
471195,
1264108,
},
["Escudo divino"] = {
642,
13874,
29382,
33581,
40733,
41367,
54322,
63148,
66010,
67251,
71550,
133093,
164410,
169631,
173086,
183248,
184028,
186521,
189679,
210377,
218344,
228050,
228177,
263323,
264115,
283627,
335103,
343150,
401018,
466562,
1220703,
1240847,
1246384,
1293918,
},
["Primeros auxilios"] = {
7162,
},
["Fervor"] = {
305771,
429409,
},
["Rajar"] = {
148234,
},
["Martillo de Justicia"] = {
853,
13005,
32416,
37369,
39077,
41468,
66007,
66613,
66863,
66940,
66941,
77787,
153440,
162764,
168010,
180187,
183898,
192220,
210368,
211561,
283618,
361625,
389270,
1219295,
},
["Bendición de protección"] = {
1022,
41450,
},
["Bendición de libertad"] = {
1044,
262618,
299256,
305395,
},
["Sacrificio"] = {
1050,
},
["Intelecto Arcano"] = {
367803,
},
["Sierra circular Crematoria"] = {
1609,
},
["Levitar"] = {
1706,
27986,
50195,
52970,
59200,
111759,
136383,
177766,
207903,
252620,
311680,
1233877,
},
["Resurrección"] = {
2006,
24173,
111670,
114401,
209351,
213066,
213109,
213762,
219018,
317434,
317435,
461530,
},
["Palabra sagrada: serenidad"] = {
2050,
222088,
243272,
255354,
265173,
267570,
290111,
430546,
},
["Sanar"] = {
2060,
8812,
11642,
12039,
15586,
22167,
22883,
24947,
29580,
30155,
30643,
31730,
31739,
31749,
33144,
34945,
36144,
36678,
36983,
37569,
38209,
39013,
39378,
39868,
40972,
41372,
41386,
47668,
61326,
62294,
82019,
83848,
83849,
84822,
111008,
111024,
120502,
134003,
136099,
155558,
160650,
161422,
163492,
172816,
180412,
183549,
191888,
196686,
197433,
203632,
205979,
210237,
218627,
220117,
222089,
225638,
235092,
248467,
258617,
262309,
277193,
283628,
303205,
332706,
384319,
413938,
437615,
451773,
466096,
1240324,
1247740,
},
["Sanación relámpago"] = {
2061,
17137,
17138,
17843,
27608,
38588,
42420,
43431,
43516,
43575,
56331,
56919,
66104,
71595,
71782,
83844,
126400,
204668,
204752,
225637,
239689,
240163,
271836,
291348,
314655,
344425,
435214,
435570,
1225810,
1233784,
},
["Aliviar"] = {
36968,
74194,
},
["Acusar"] = {
2812,
171884,
210374,
1290149,
1290150,
1290159,
1290161,
1290168,
1290169,
1294799,
},
["Ansia de sangre"] = {
37472,
},
["Disparar"] = {
245328,
250390,
253332,
366406,
1248261,
},
["Toque de la muerte"] = {
460365,
},
["Sol L"] = {
3120,
},
["Sabiduría"] = {
38428,
},
["Sol M"] = {
3205,
},
["Sol H"] = {
3206,
},
["Sol U"] = {
3207,
},
["Devastar"] = {
360176,
360177,
},
["Beber poción"] = {
3359,
9956,
321257,
},
["Beber poción menor"] = {
3368,
},
["Vapulear"] = {
300110,
},
["Poción de maná"] = {
32453,
},
["Detonación"] = {
364330,
366014,
},
["Reconstrucción"] = {
50985,
61315,
},
["Muñeco de Jeff 1"] = {
4504,
},
["Muñeco de Jeff 2"] = {
4505,
},
["Disipación en masa"] = {
32375,
32592,
38082,
39897,
72734,
311663,
},
["Teletransporte"] = {
366327,
},
["Reabastecimiento"] = {
4961,
},
["Limpiar"] = {
4987,
28788,
29380,
32400,
39078,
57767,
66116,
173167,
},
["Detonar"] = {
360528,
363723,
},
["Cocina de Cocinitas"] = {
5174,
},
["Deflagración"] = {
233015,
},
["Tótem Corriente de sanación"] = {
87736,
145388,
195024,
},
["Captar no-muertos"] = {
5502,
},
["Corriente de sanación"] = {
227578,
},
["Bendición de Aman"] = {
5862,
},
["Ráfaga de llamas"] = {
1251724,
},
["Revancha"] = {
37517,
},
["Instinto de supervivencia"] = {
37501,
},
["Alma debilitada"] = {
6788,
},
["Bendición de sacrificio"] = {
6940,
199448,
},
["Enjaular"] = {
7081,
},
["Defensa de Valiente"] = {
7120,
},
["Pisotón vil"] = {
417640,
},
["Redención"] = {
7328,
39794,
290784,
355729,
428233,
461534,
},
["Aura de sanación (PRUEBA)"] = {
7331,
},
["Abrumar"] = {
37529,
},
["Descarga del Vacío"] = {
231688,
1228330,
1251883,
1253748,
1260196,
1307151,
},
["Lanzamiento de poción"] = {
7638,
},
["Oleada de sanación"] = {
343883,
344427,
},
["Vigorizar"] = {
8065,
443979,
},
["Intelecto"] = {
60234,
},
["Agilidad"] = {
60233,
},
["Fuerza"] = {
60229,
},
["Celo"] = {
269571,
269937,
1329430,
},
["Fantasma"] = {
335986,
},
["Punta de maná"] = {
8358,
},
["Pureza"] = {
8361,
},
["Lengua de sanación"] = {
8595,
},
["Sanación visual (DND)"] = {
8596,
},
["Venganza"] = {
39445,
66865,
66889,
},
["Cambio de fase"] = {
1256245,
},
["Escudo de relámpagos"] = {
28820,
},
["Aura de reprensión"] = {
8990,
13008,
79976,
165746,
183435,
317906,
404996,
1246172,
1246173,
1246174,
1264582,
},
["Escudo"] = {
217727,
369019,
412132,
},
["Autosanación"] = {
39321,
},
["Energizar"] = {
188544,
},
["Hendida Sagrada"] = {
9176,
},
["Punición Sagrada"] = {
9481,
9734,
15238,
15498,
20695,
20696,
20820,
25054,
31740,
36176,
38582,
41370,
47077,
59703,
62335,
62443,
66536,
67289,
85562,
88959,
114848,
123260,
128233,
134004,
136098,
138695,
153309,
157332,
162220,
172673,
192178,
194547,
196991,
202705,
215599,
222090,
224024,
248468,
255057,
255467,
258640,
262307,
273768,
280939,
314658,
315416,
423536,
427357,
431075,
451811,
1240745,
},
["Encadenar horror"] = {
9484,
},
["Filotormenta"] = {
189300,
},
["Libertad"] = {
429023,
429024,
429025,
},
["En autosanación"] = {
9777,
},
["Escudo Sagrado"] = {
31904,
32777,
79967,
152261,
152989,
153000,
153002,
153028,
153452,
153478,
153480,
153481,
157122,
165039,
165040,
165042,
165051,
165714,
348467,
433436,
435190,
435196,
435199,
},
["Autodestrucción"] = {
367201,
},
["Campeón de veraplata"] = {
414694,
414697,
},
["Infusión de poder"] = {
10060,
37274,
54521,
122860,
173040,
265314,
},
["Ahuyentar el mal"] = {
10326,
145067,
},
["Despertando"] = {
248033,
414193,
414195,
414196,
},
["Ametralladora"] = {
311579,
311596,
},
["Efecto de Luz de Uther"] = {
10368,
},
["Explosión Arcana"] = {
378314,
},
["Sudario de la muerte"] = {
10848,
27978,
33900,
36978,
71913,
282114,
315065,
},
["Espíritu de Kirith"] = {
10853,
},
["Llamas del Caos"] = {
39055,
},
["Llamada de Thund"] = {
11024,
},
["Restauración"] = {
23396,
40097,
374290,
374295,
374300,
374302,
},
["Resistencia"] = {
1249542,
},
["Encadenar no-muerto"] = {
11444,
40135,
},
["Explosión de Antu'sul"] = {
11891,
},
["Ola de sanación de Antu'sul"] = {
11895,
},
["Supresión"] = {
360332,
},
["Trizar"] = {
231016,
},
["Impacto"] = {
1261330,
},
["Invocar caballo de guerra"] = {
13819,
},
["Palabra de poder: entereza"] = {
13864,
21562,
23947,
23948,
36004,
58921,
74973,
94366,
133538,
160637,
165739,
183585,
206629,
211681,
266501,
267528,
284466,
286145,
},
["Sello de sacrificio"] = {
13903,
},
["Dar mamporro a demonio"] = {
13907,
},
["Luz Sagrada"] = {
13952,
15493,
25263,
29383,
29427,
29562,
31713,
32769,
37979,
43451,
44479,
46029,
52444,
56539,
58053,
66112,
79960,
81452,
82326,
111012,
150681,
167420,
167590,
168067,
172818,
177551,
183012,
183326,
183461,
183491,
185411,
187188,
192648,
197101,
197539,
197543,
210373,
212255,
215986,
225445,
234318,
236756,
263319,
268926,
294356,
295698,
295733,
301719,
315535,
324471,
343151,
367799,
400752,
415304,
417011,
422972,
459421,
459463,
1304113,
},
["Golpe Sagrado"] = {
13953,
17143,
17284,
53643,
176616,
176676,
242615,
259557,
1250733,
1252606,
1295036,
},
["Objeto: purificar"] = {
14129,
},
["Golpe de cruzado"] = {
14517,
50773,
134822,
166844,
171919,
176507,
176931,
183006,
183894,
184048,
210370,
211410,
211455,
212290,
215689,
218343,
221719,
241011,
242702,
263682,
268917,
271612,
283637,
337345,
342348,
349919,
1227618,
1227637,
1240058,
1270855,
},
["Luz abrasadora"] = {
37552,
63018,
63023,
65120,
65121,
75114,
75115,
75116,
75117,
75194,
192288,
196811,
220166,
222098,
222099,
247059,
323069,
358525,
406639,
407478,
409469,
419722,
423051,
436587,
436588,
439349,
439350,
446657,
456081,
456936,
1225525,
1246229,
1265763,
1265766,
1265769,
1265775,
1265779,
1268997,
1280134,
},
["Fuego Sagrado"] = {
14914,
38585,
183553,
210616,
220119,
222323,
231403,
231687,
240160,
242194,
290099,
291351,
318159,
1255187,
1309094,
},
["Sello de expiación"] = {
15277,
15346,
},
["Efecto de Sello de expiación"] = {
15278,
15347,
},
["Beber poción de sanación"] = {
15503,
15504,
54633,
62822,
97689,
262635,
320229,
326087,
},
["Fuerza de voluntad"] = {
368913,
},
["Carga con escudo"] = {
31863,
},
["Barrera de Luz"] = {
423588,
469312,
},
["Alivio oscuro"] = {
16588,
17613,
30528,
41938,
49204,
59252,
71020,
},
["Auntoinvulnerabilidad"] = {
16621,
},
["Serenidad"] = {
221476,
},
["Descomposición"] = {
1284531,
1284638,
},
["Exorcismo"] = {
17147,
17149,
33632,
52445,
58822,
79964,
81456,
138162,
183007,
383185,
383208,
385149,
1246745,
1328661,
1328681,
1328706,
1328709,
1328710,
1328712,
1328755,
},
["Destino"] = {
157465,
},
["Sello de protección"] = {
17177,
},
["Martillo del Cruzado"] = {
17286,
},
["Dominación"] = {
133633,
},
["Reprensión"] = {
1256133,
1278108,
1278109,
},
["Blasón de reprensión"] = {
17496,
},
["Purificación"] = {
196440,
350468,
448787,
},
["Toxina alterada de la caldera"] = {
17650,
},
["Sanación completa"] = {
142621,
},
["Disminuir coste de maná: Sombras"] = {
17916,
},
["Adrenalina ardiente"] = {
262666,
262692,
262700,
},
["Cuchilla Sagrada"] = {
18819,
96097,
},
["Energía oscura"] = {
229854,
1231002,
},
["Sanar al matar"] = {
18984,
},
["Oleada"] = {
363743,
364058,
},
["Rezo desesperado"] = {
19236,
290109,
},
["Aura de resistencia"] = {
19726,
},
["Destello de Luz"] = {
19750,
25514,
33641,
37249,
37254,
37257,
57766,
59997,
66113,
71930,
77413,
133031,
134819,
135053,
163678,
176093,
182480,
183014,
183463,
183493,
189289,
234319,
283634,
420102,
460918,
1229743,
1233869,
1285400,
},
["Destrozar"] = {
362056,
},
["Bomba Arcana"] = {
102460,
113848,
},
["Arrepentimiento"] = {
20066,
29511,
32779,
66008,
82168,
82430,
173315,
263672,
427583,
444431,
},
["Sentencia"] = {
20271,
23590,
23591,
35170,
41467,
43838,
162760,
176629,
176671,
183000,
187220,
187372,
197277,
210371,
214222,
220637,
264103,
275773,
275779,
283576,
290487,
295671,
315867,
327977,
343122,
372414,
372416,
383991,
406957,
413992,
415309,
422950,
1246736,
1251857,
1253283,
1295029,
1313375,
},
["Windsor lee las tablas DND"] = {
20358,
},
["Choque Sagrado"] = {
20473,
25912,
25914,
32771,
35160,
36340,
38921,
66114,
79961,
81453,
183013,
183462,
183492,
210375,
227800,
267782,
271992,
272906,
289941,
295680,
451906,
458211,
},
["Armagedón"] = {
360851,
},
["Regeneración"] = {
37460,
},
["Justicia de Alto Señor"] = {
20683,
},
["Nova Sagrada"] = {
20694,
23455,
23858,
29514,
34944,
35740,
36985,
37669,
38589,
40096,
41380,
46564,
57771,
59701,
79822,
85965,
107106,
132157,
142211,
162219,
165719,
165738,
201877,
203655,
277741,
281265,
289640,
292449,
292450,
431077,
1257675,
},
["Palabra de poder: escudo 500"] = {
20706,
},
["Espíritu redentor"] = {
27827,
215769,
255274,
290114,
292055,
},
["Ayuda"] = {
111399,
111586,
240137,
},
["Escudo sacro"] = {
20925,
145766,
1248674,
1248738,
1255737,
},
["Espíritu de sanación superior"] = {
20936,
},
["Hiper-resurrección 4 segundos"] = {
20937,
},
["Escudo de daño"] = {
295027,
},
["Golpe crítico Sagrado aumentado"] = {
21092,
},
["Rabia"] = {
59620,
},
["Espíritu de bendición"] = {
21744,
},
["Justiciero"] = {
165909,
216527,
246807,
246867,
},
["Punición de sentencia"] = {
21889,
},
["Sanación superior"] = {
22009,
29564,
34119,
35096,
38580,
41378,
49348,
57775,
60003,
61965,
62334,
62442,
63760,
69963,
71931,
87779,
101690,
116826,
117933,
117934,
122543,
122800,
125293,
130821,
168568,
177140,
194482,
222169,
222396,
225449,
255956,
258618,
279037,
289666,
290106,
427356,
451884,
},
["Canalizar Sanar espíritu"] = {
22011,
97717,
},
["Sanar espíritu"] = {
22012,
42317,
42318,
44535,
69759,
88333,
156758,
156763,
305122,
},
["Círculo de sanación"] = {
22458,
41455,
49306,
61964,
125291,
204883,
252920,
},
["Furia de los Lobo Gélido"] = {
22751,
},
["Agotamiento febril"] = {
22752,
},
["Santuario"] = {
87441,
208771,
208772,
231682,
379021,
414136,
},
["Invocar destrero"] = {
23214,
183822,
250385,
},
["Oración"] = {
288856,
390947,
},
["Aura ígnea"] = {
38841,
39839,
},
["Explosión Sagrada"] = {
23269,
59700,
198033,
224025,
241470,
448150,
},
["Bendición de protección mejorada"] = {
23415,
},
[""] = {
185402,
183255,
202275,
207359,
207367,
207898,
212486,
214135,
214252,
245438,
245448,
246097,
257311,
257312,
276033,
282510,
284647,
307397,
308634,
308635,
308636,
308830,
308839,
308852,
310717,
310718,
310719,
310723,
310725,
310726,
310727,
310728,
310730,
310731,
310732,
310733,
310734,
310735,
310736,
310789,
310802,
310810,
310811,
310815,
310824,
310828,
310831,
310865,
311612,
311613,
311614,
311615,
311720,
321163,
321984,
342422,
342431,
342479,
343260,
343275,
343278,
343279,
343280,
343281,
343282,
343283,
343285,
},
["Heroísmo"] = {
23682,
37471,
},
["Salvación de Pico Tormenta"] = {
23693,
},
["Luz cegadora"] = {
105421,
115750,
215260,
216692,
428169,
428170,
1258514,
1313376,
},
["Sanación auspiciosa"] = {
23781,
},
["Gran sanación"] = {
23954,
24208,
24209,
25807,
28306,
33387,
54337,
62809,
},
["Réquiem del Sanguinario"] = {
23964,
},
["Sanación instantánea"] = {
23965,
},
["Poder antiguo"] = {
23979,
},
["Nova de purgación"] = {
24022,
},
["Decapitar"] = {
1224840,
},
["Martillo de cólera"] = {
24275,
32772,
37251,
37255,
37259,
51384,
79971,
162763,
175314,
326730,
413716,
414046,
1241288,
1241413,
1279408,
1291678,
1307490,
1307493,
1320550,
},
["Revivir"] = {
24341,
93799,
96484,
351245,
},
["Ráfaga de energía"] = {
365835,
381308,
},
["Debilitar"] = {
139966,
140046,
},
["Cañón"] = {
1233990,
},
["Disipar superior"] = {
24997,
},
["Misión: autosanación de resurrección"] = {
25155,
},
["Escudo de Rajaxx"] = {
25282,
},
["Consumir"] = {
473662,
1222244,
1222307,
1235158,
1261710,
},
["Azote"] = {
25515,
},
["Aura de mando"] = {
25516,
},
["Abstinencia"] = {
25771,
1246391,
1258978,
},
["Furia recta"] = {
25780,
25781,
178395,
187218,
},
["Disipar"] = {
25808,
253525,
253526,
},
["Rezo a Elune"] = {
25841,
},
["Ojo por ojo"] = {
25997,
469311,
},
["Vindicación"] = {
26017,
36002,
251569,
441090,
441091,
},
["Búsqueda de justicia"] = {
199570,
},
["Barrido"] = {
1239088,
},
["Haz ocular"] = {
190231,
202774,
202777,
210055,
},
["Armadura de batalla de justicia eterna"] = {
26975,
},
["Sanación del oráculo"] = {
26170,
},
["Sanar a Brethren"] = {
26565,
},
["Consagración"] = {
26573,
32773,
33559,
36946,
37553,
38385,
41541,
43429,
57798,
59998,
69930,
79966,
81297,
107100,
111365,
153441,
158416,
162642,
165711,
184047,
188370,
190010,
200667,
200678,
200679,
204242,
205228,
221645,
221730,
233390,
243597,
251151,
251152,
251549,
251550,
264082,
283582,
283583,
288808,
288809,
290496,
290497,
290498,
294347,
327980,
372412,
372413,
382484,
387881,
401353,
413267,
414114,
416999,
417002,
419810,
420378,
420379,
420380,
424429,
424430,
428637,
430181,
430184,
451922,
451923,
458204,
461741,
461742,
1225696,
1226637,
1234760,
1235179,
1239961,
1246155,
1246158,
1259831,
1278952,
1283535,
1283536,
},
["Corona de sangre"] = {
26606,
},
["Determinación de guerrero"] = {
27418,
27419,
},
["Cólera del Cruzado"] = {
27499,
},
["Traje de batalla de tejido de hierro"] = {
27733,
},
["La tormenta furiosa"] = {
27775,
},
["Energizar armadura de cazador"] = {
27786,
},
["Energizar armadura de pícaro"] = {
27788,
},
["Explosión del Vacío"] = {
1269613,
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
["Entereza"] = {
109723,
},
["Bloqueando"] = {
210223,
},
["Flotar"] = {
27985,
138951,
},
["Carga negativa"] = {
440390,
},
["Curar enfermedad"] = {
28133,
},
["Oleada de poder"] = {
453109,
453112,
454342,
467824,
},
["Ascensión"] = {
161862,
205287,
232330,
463003,
},
["Crematoria"] = {
57544,
180324,
},
["Alarido de guerra del General"] = {
28418,
28419,
28420,
},
["Destrucción"] = {
366199,
},
["Drenaje de vida"] = {
133807,
},
["Furia de la Crematoria"] = {
43225,
181758,
181759,
181778,
},
["Sentencia de Luz"] = {
57774,
183778,
183811,
196941,
},
["Poder Sagrado"] = {
28790,
28791,
28793,
28795,
},
["Epifanía"] = {
28804,
},
["Armadura de fe"] = {
28810,
},
["Llamas purificadoras"] = {
107835,
109847,
109849,
192563,
192565,
192569,
},
["Ofrenda de los naaru"] = {
28880,
59542,
59543,
59544,
59545,
59547,
59548,
121093,
161259,
177650,
370626,
416250,
},
["Cólera Sagrada"] = {
28883,
32445,
52836,
53638,
57466,
69934,
227823,
343154,
},
["Desesperanza"] = {
365971,
},
["Sanación inferior"] = {
29170,
},
["Bendición de poderío superior"] = {
29381,
33564,
43940,
},
["Sello de Orden"] = {
29385,
41469,
42058,
57769,
57770,
66004,
},
["Sentencia de orden"] = {
29386,
32778,
33554,
41368,
41470,
66005,
71551,
},
["Suelo Sagrado"] = {
29512,
210576,
210580,
210584,
210594,
210597,
227789,
227793,
227848,
433391,
435192,
435197,
435200,
},
["Sobrecarga"] = {
365596,
365600,
367316,
},
["Abrasamiento"] = {
367571,
},
["Bendición de Lordaeron"] = {
30238,
},
["Haz abisal"] = {
1223539,
},
["Casco encantado de supervisor"] = {
30515,
},
["Redención del Caído"] = {
30553,
228858,
},
["Legado del rey de la montaña"] = {
30559,
},
["Danza de hojas"] = {
391374,
391378,
},
["Arrojo"] = {
30841,
},
["Afección eterna"] = {
30878,
},
["Devoción"] = {
30887,
},
["Pasión cegadora"] = {
30890,
},
["Martillo de vindicación"] = {
31008,
},
["Salvación"] = {
31745,
33790,
35360,
458650,
1316490,
1316491,
1316492,
1316493,
},
["Descarga Sagrada"] = {
31759,
34232,
34346,
57376,
57465,
134762,
148742,
161173,
175622,
227809,
230017,
259342,
269312,
331811,
337085,
441392,
1263892,
1297824,
},
["Defensa recta"] = {
31789,
},
["Sentencia de Verdad"] = {
31804,
},
["Maestría de aura"] = {
31821,
317929,
412629,
},
["Defensor candente"] = {
66235,
},
["Cólera vengativa"] = {
31884,
43430,
50837,
66011,
113127,
121163,
158405,
162762,
164397,
167917,
173312,
185413,
195272,
218346,
231895,
242743,
252856,
267511,
282113,
292266,
317872,
327979,
339044,
343029,
413715,
442416,
443354,
454351,
454373,
458194,
1239966,
1246385,
1295159,
1316624,
1319100,
},
["Escudo de vengador"] = {
31935,
32674,
32774,
37554,
38631,
52807,
57799,
59999,
69927,
78755,
79965,
153442,
162638,
165715,
176511,
187219,
199512,
200669,
200671,
218345,
221704,
231665,
290494,
420330,
422966,
451938,
1229744,
1234312,
1246485,
1246487,
1246497,
1246502,
1246508,
1276635,
},
["Aura de cruzado"] = {
32223,
328557,
374269,
},
["Revivir uno mismo"] = {
32343,
},
["Sanación conjunta"] = {
32546,
290112,
368276,
},
["Garfa de justicia"] = {
32654,
39229,
},
["Bendición de Luz"] = {
32770,
71870,
71872,
},
["Probabilidad de restaurar salud al golpear"] = {
32844,
},
["Heroísmo inferior"] = {
32845,
},
["Restauración de maná"] = {
39556,
39598,
},
["Rebote"] = {
198412,
230672,
},
["Sentencia de expiación"] = {
32917,
},
["Rezo de alivio"] = {
33076,
33110,
41635,
225275,
245451,
245452,
245453,
},
["Vigilancia del Coloso"] = {
33090,
},
["Palabra de poder superior: escudo"] = {
33147,
},
["Supresión de dolor"] = {
33206,
69910,
122844,
129035,
},
["Sanación sublime"] = {
33324,
},
["Alivio de las Sombras"] = {
37456,
},
["Cólera de Murmullo"] = {
33329,
33331,
},
["Explosión de supresión"] = {
33332,
},
["Chispa Sagrada"] = {
131567,
},
["Marca de conquista"] = {
33504,
39557,
39599,
},
["Marca de desafío"] = {
33513,
},
["Marca de vindicación"] = {
33523,
},
["Escudo reflectante"] = {
33619,
41475,
345122,
428150,
428151,
464240,
},
["Resonancia"] = {
1249582,
},
["Sentencia de la llama"] = {
33731,
},
["Caparazón de roca"] = {
33810,
},
["Sanar a otro"] = {
33910,
183323,
},
["Lluvia de caos"] = {
40948,
220943,
},
["Alma esclava"] = {
34020,
},
["Inestabilidad"] = {
362584,
},
["Explosión de ascuas"] = {
343540,
343541,
347562,
347563,
},
["Crecimiento salvaje"] = {
264126,
},
["Bendición de Buscasol"] = {
34222,
},
["Toque Sagrado"] = {
34218,
},
["Infusión de gema de sangre"] = {
34379,
},
["Valor"] = {
1269179,
},
["Invocar destrero thalassiano"] = {
34767,
},
["Invocar caballo de guerra thalassiano"] = {
34769,
},
["Vínculos compartidos"] = {
34788,
41363,
},
["Desmaterializar"] = {
1239327,
},
["Palabra sagrada: santificar"] = {
34861,
243283,
255352,
265177,
},
["Beneficio de Umbropantano"] = {
34871,
},
["Bendición de A'dal"] = {
175442,
},
["Tocado por la Luz"] = {
239408,
},
["Infusión"] = {
235271,
},
["Nova de caos"] = {
190246,
},
["Metamorfosis"] = {
162264,
187827,
189743,
223903,
226681,
},
["Purificar elemental"] = {
36461,
},
["Sanación de sangre"] = {
36476,
},
["Energía"] = {
1263873,
1263875,
1285714,
1287446,
},
["Desterrado de Ciudad Shattrath"] = {
36642,
36671,
},
["Explosión de muerte"] = {
92490,
},
["Salva de descarga Sagrada"] = {
36743,
38838,
},
["Barrera de choque"] = {
337824,
},
["Aturdir para siempre"] = {
36877,
},
["Cólera de Xi'ri"] = {
36944,
},
["Marca de muerte"] = {
455863,
},
["Bonus de daño Sagrado 40"] = {
37139,
},
["Sentencia mejorada"] = {
405461,
},
["Luz divina"] = {
37196,
135403,
216008,
},
["Energizado"] = {
151226,
362326,
},
["Carga"] = {
362318,
},
["Vínculo de salud"] = {
37382,
},
["Sanación"] = {
37455,
1270812,
1286146,
},
["Lanza Sagrada"] = {
37459,
},
["Giro de hojas"] = {
37515,
},
["Marca de Luz"] = {
37555,
37557,
},
["Renovación"] = {
37563,
},
["Flexibilidad"] = {
37565,
},
["Embate Sagrado"] = {
37572,
251522,
},
["Explosión de caos"] = {
76674,
76681,
},
["Restos de huesos - resurrección cinemática"] = {
37755,
},
["Karazhan: Movimiento de ajedrez de PNJ: Alivio de las Sombras"] = {
37824,
},
["Visión Sagrada"] = {
37959,
},
["Sello de sangre"] = {
38008,
41459,
111348,
111351,
},
["Bravuconería"] = {
38349,
},
["Succionar esencia"] = {
38395,
},
["Explosión mental mejorada"] = {
319899,
},
["Protección de Elune"] = {
218798,
218804,
},
["Lord Corruptor Shroud"] = {
38577,
},
["Cuchilla vil"] = {
418256,
},
["Elixir gigantesco"] = {
38871,
},
["Devorar"] = {
366190,
366191,
368464,
1217610,
1288123,
},
["Inestabilidad elemental"] = {
411127,
},
["Alivio de sombras"] = {
195591,
202440,
},
["Board Visual"] = {
39390,
},
["Aura de cólera"] = {
1248449,
1248450,
},
["Aura de venganza"] = {
288624,
288638,
},
["Lanzar guja"] = {
188667,
211813,
},
["Luz de los naaru"] = {
39831,
39832,
41394,
151257,
183943,
183963,
184395,
222122,
},
["Copia de Restauración de salud"] = {
39867,
},
["Explosión ocular"] = {
359359,
},
["Presteza de fuego celeste"] = {
39958,
39959,
},
["Copia de Sudario de la muerte"] = {
40131,
},
["Meditación profunda"] = {
193754,
},
["Cólera divina"] = {
41472,
},
["Abalorio cuerpo de tanque del Templo Oscuro"] = {
40444,
},
["Vigor de protector"] = {
40456,
},
["Luz duradera"] = {
272072,
},
["Sentencia duradera"] = {
40472,
},
["Embate de caos"] = {
197599,
},
["Furia"] = {
305773,
},
["Golpe de caos"] = {
41964,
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
["Autolimpieza shivaísta"] = {
40769,
},
["Aura centelleante: Sagrado"] = {
40897,
},
["Consumir alma"] = {
1266301,
},
["Golpe sónico"] = {
41168,
},
["Escudo de vida"] = {
41381,
},
["Demencia"] = {
139382,
},
["Bendición de Amparo de hechizos"] = {
41451,
},
["Aura de Resistencia cromática"] = {
41453,
},
["Sentencia de sangre"] = {
41461,
},
["Punición potenciada"] = {
41471,
97510,
},
["Liberación de alma"] = {
41542,
},
["Llama purificadora"] = {
201408,
227435,
227439,
227440,
227441,
227442,
227443,
227448,
227455,
227456,
227458,
227459,
227460,
227475,
228683,
228686,
250823,
251509,
251510,
251699,
251700,
254651,
254652,
269921,
},
["Canalización de espíritu"] = {
41592,
},
["Ira vil 3"] = {
41625,
},
["Luz corrupta"] = {
41965,
},
["Aliviar espíritu"] = {
42025,
},
["Protección"] = {
154592,
},
["Estrella fugaz"] = {
366211,
366213,
1295133,
},
["Paz de Ogri'la"] = {
42691,
},
["Luz brillante"] = {
182104,
327510,
},
["Bendición de reyes superior"] = {
43223,
},
["Mass Dispel - Cosmetic"] = {
43241,
},
["Vacío"] = {
1244291,
},
["Lucidez"] = {
137288,
137323,
137331,
},
["Sangre de trol"] = {
43821,
},
["¡Eres un zombi!"] = {
43869,
},
["Rezo de entereza"] = {
43939,
},
["Fuego"] = {
268332,
271926,
},
["Golpe de cruzado mejorado"] = {
383254,
},
["Sello de cólera"] = {
44480,
44481,
45095,
45096,
46030,
46031,
386905,
386911,
},
["Sentencia de cólera"] = {
44482,
45337,
46033,
},
["Resguardo de vida"] = {
44578,
},
["Muerte burlada"] = {
45181,
},
["Voluntad centrada"] = {
45242,
426401,
},
["Bienaventuranza"] = {
45403,
},
["Resguardo de la Luz"] = {
45432,
},
["Salvación de luz"] = {
45478,
},
["Cólera de luz"] = {
45479,
},
["Fuerza de luz"] = {
45480,
},
["Energía negativa"] = {
230329,
},
["Sacrificio de Anveena"] = {
46474,
},
["Forma Sagrada"] = {
46565,
},
["Cólera de Elune"] = {
202912,
202917,
},
["Égida divina"] = {
47753,
},
["Éxtasis"] = {
47536,
1256849,
1256851,
1256853,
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
1232567,
1232571,
},
["Extraer poder"] = {
227503,
227961,
227973,
227974,
227975,
227976,
229577,
},
["Dispersión"] = {
286894,
289170,
},
["Disciplina de escudo"] = {
47755,
197045,
},
["Espíritu guardián"] = {
47788,
48153,
97983,
122845,
255312,
289623,
289626,
},
["Fuego interno"] = {
48168,
165720,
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
},
["Cólera abrasadora"] = {
254026,
254029,
},
["Ruptura de maná"] = {
203704,
},
["Consagración enfurecida"] = {
50915,
},
["Materia oscura"] = {
1256307,
1256308,
},
["Bendición de Zim'Abwa"] = {
51265,
},
["Descarga de caos"] = {
77069,
156975,
163308,
205121,
211571,
235951,
},
["Voluntad inquebrantable"] = {
182496,
182497,
182531,
},
["Bendición de Zim'Torga"] = {
51729,
51749,
},
["Haz renovador"] = {
52011,
},
["Bendición de Zim'Rhuk"] = {
52051,
},
["Templar"] = {
1268828,
},
["Supresión de regeneración de salud de vehículo JcJ"] = {
52455,
},
["Atrapazombis de Arthas"] = {
52562,
},
["Escudo de Vacío"] = {
445262,
},
["Relámpago cargado"] = {
368294,
},
["Renovar acero"] = {
52774,
59160,
},
["Punición de Valroth"] = {
52926,
},
["Inmunidad de Akali"] = {
52982,
},
["Aturdimiento de Akali"] = {
52989,
},
["Ritual de aniquilación de Akali"] = {
52993,
},
["Convocation at Zol'Heb: Removef Akali's Stun"] = {
53010,
},
["Energía inestable"] = {
365229,
365255,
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
79970,
107107,
111338,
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
},
["Señal de la Luz"] = {
53563,
53651,
53652,
177168,
177173,
177174,
295724,
295725,
465402,
},
["Infusión de Luz"] = {
54149,
235213,
235214,
240218,
241315,
242621,
253093,
253098,
253099,
458213,
1258661,
},
["Martillo del honrado"] = {
66867,
66903,
66904,
66905,
88263,
150627,
171922,
177896,
221647,
249690,
317854,
339091,
},
["Escudo del honrado"] = {
53600,
132403,
264112,
290491,
415091,
420094,
1251859,
1270616,
},
["Festín de almas"] = {
1232310,
},
["Símbolo de caza de monstruos"] = {
54063,
},
["Agua bendita de caza de monstruos"] = {
54086,
},
["Santuario del hacedor"] = {
54166,
},
["Ráfaga"] = {
366566,
},
["Sabiduría Argenta"] = {
54419,
},
["Gloria Argenta"] = {
54492,
},
["Alas prestas"] = {
296128,
},
["Llama divina"] = {
54968,
},
["-10% de duración de miedo"] = {
55357,
},
["-10% de duración de silencio"] = {
55366,
},
["Presteza llama celeste"] = {
55379,
55380,
},
["Acelerado"] = {
55742,
},
["Furia Argenta"] = {
55748,
},
["Bendición de poderío"] = {
56520,
79977,
93744,
133535,
165747,
},
["Bendición de sabiduría"] = {
56521,
175365,
266502,
},
["Bendición de reyes"] = {
56525,
58054,
72043,
79968,
165713,
189928,
211283,
242740,
332083,
351292,
},
["Llamas iracundas"] = {
405355,
},
["Devolver a la vida"] = {
228171,
},
["Condenación"] = {
57377,
},
["La venganza"] = {
57415,
},
["Ahuyentar el mal superior"] = {
57546,
},
["Cambio crepuscular"] = {
106368,
},
["Rayo de Luz"] = {
57772,
},
["Gift of the Naaru Visual"] = {
57901,
163439,
},
["Luz profana"] = {
58153,
},
["Martillo de injusticia"] = {
58154,
},
["Lucha por la supervivencia"] = {
295339,
},
["Aura de estandarte de la Plaga"] = {
60023,
},
["Esencia de delicadez"] = {
60218,
},
["Grandeza"] = {
60235,
},
["Naipe de la Luna Negra: Ilusión"] = {
60242,
},
["Efectos de Explosión de corazón"] = {
60532,
},
["Venganza del crepúsculo"] = {
60639,
},
["Masacre"] = {
1245453,
1245455,
},
["Zombi muere"] = {
61454,
},
["Mirada enfurecedora"] = {
61695,
},
["Poder sobrecogedor"] = {
425017,
425018,
425022,
},
["Mano de juicio"] = {
62124,
210487,
},
["Escudo rúnico"] = {
227594,
227595,
227596,
227597,
227598,
},
["Tromba de misiles"] = {
303156,
},
["Palabra de poder: barrera"] = {
62618,
81782,
204756,
204760,
},
["Imbuir"] = {
62993,
},
["Contendiente"] = {
178857,
},
["Justicia"] = {
181708,
},
["Linterna"] = {
227966,
227977,
},
["Cuerpo y mente"] = {
65081,
},
["Chispazo de vida"] = {
64210,
},
["Bendición de los antiguos reyes"] = {
186515,
},
["Equipo de primeros auxilios"] = {
64660,
},
["El corazón del General"] = {
64765,
},
["Enojo de Elune"] = {
238519,
},
["Himno divino"] = {
64843,
64844,
},
["Égida"] = {
67631,
},
["Alivio Sagrado"] = {
64891,
196781,
391154,
391156,
},
["Símbolo de esperanza"] = {
64901,
265144,
},
["Fusión"] = {
363408,
364038,
366309,
366312,
},
["Matriz de defensa"] = {
245259,
},
["Bomba de luz"] = {
65598,
},
["Angelito"] = {
65628,
},
["Oleada de Luz"] = {
176640,
176666,
},
["Luz desatada"] = {
68997,
68999,
264652,
264654,
},
["Bomba de sanación"] = {
69361,
69554,
88394,
88395,
},
["Luz de luna"] = {
425004,
425006,
},
["Toque de la Luz"] = {
385352,
385354,
},
["Mano de protección"] = {
66009,
87772,
150630,
151703,
},
["Mano de libertad"] = {
66115,
},
["Llamada de los elementos"] = {
172830,
},
["Radiancia"] = {
66862,
66935,
1282458,
1296323,
1296324,
1296325,
1296326,
1296327,
1296328,
1296331,
1296332,
1296333,
1296334,
1296361,
1296362,
1296363,
1296398,
1333182,
},
["Caballo de guerra Argenta"] = {
66907,
},
["Fuente de Luz"] = {
67194,
71864,
71866,
102405,
},
["Lluvia de Luz"] = {
67196,
67197,
102406,
102407,
279872,
279873,
279874,
1240152,
1260612,
},
["Luz llameante"] = {
67247,
67254,
},
["Recoger"] = {
1217707,
1217820,
},
["Meditación final"] = {
67255,
},
["Maná de maná"] = {
67666,
},
["Dechado"] = {
67703,
67708,
67772,
67773,
},
["Regenerar vórtice"] = {
67707,
},
["Pisoteado"] = {
289212,
},
["Glifo de Golpe atronador"] = {
115942,
},
["Escudo de vengador de Dan"] = {
68551,
},
["Fuerza del centeno"] = {
68578,
},
["Pozo de Luz inestable"] = {
68993,
},
["Empalado"] = {
1253879,
1265842,
1266621,
},
["Bendición de los reyes olvidados"] = {
69378,
72586,
},
["Favor de la Luz"] = {
69382,
},
["Subyugación"] = {
1239762,
},
["Sanación cauterizante"] = {
69733,
69734,
284973,
285026,
},
["Invocar kodo Caminasol"] = {
69820,
},
["Invocar gran kodo Caminasol"] = {
69826,
},
["Luminosidad"] = {
431402,
},
["Redimido"] = {
290792,
},
["Aura de 1% de amenaza"] = {
70115,
74500,
79233,
},
["Vínculo oscuro"] = {
139358,
},
["Lanza empaladora"] = {
71443,
},
["Recuperar"] = {
234399,
},
["Venganza de la Luz"] = {
251080,
288631,
1251666,
1251670,
1251671,
},
["Liberación"] = {
70760,
399291,
441163,
441164,
1242230,
},
["¡Tormenta divina!"] = {
70769,
},
["Sanación bendita"] = {
70772,
},
["Sed de sangre frenética"] = {
70877,
202792,
},
["Iluminación divina"] = {
71166,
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
["Ecos de Luz"] = {
71610,
71641,
238035,
238037,
238041,
238311,
},
["Martillo de traición"] = {
71784,
},
["Aura de radiancia"] = {
288541,
288543,
},
["Campeón Sagrado"] = {
71954,
},
["Visual de portal pesadilla"] = {
76714,
},
["Espíritu debilitado"] = {
72232,
},
["Tromba de alma"] = {
1277099,
1280307,
1292384,
1292391,
},
["Resurrección en masa"] = {
72423,
72429,
113134,
212036,
461532,
1215250,
},
["Infusión de vida"] = {
315603,
326683,
356188,
},
["Restaurar alma"] = {
72595,
73650,
},
["Salto de fe"] = {
73325,
95751,
97640,
336471,
440206,
441467,
449003,
},
["Invocar elekk de exarca"] = {
73629,
120123,
},
["Invocar gran elekk de exarca"] = {
73630,
250373,
},
["Runa de sanación"] = {
73695,
89548,
198934,
198936,
372591,
},
["Destruir alma"] = {
74086,
},
["Matar a todos los jugadores"] = {
74090,
},
["Supernova"] = {
1232986,
},
["Cardicanto"] = {
74224,
},
["Torrente de poder"] = {
74241,
},
["Surcar el viento"] = {
74243,
},
["Potenciación Crepuscular"] = {
373179,
},
["Escudo de poder XL-1"] = {
74458,
},
["Corte Crepuscular"] = {
103362,
},
["Escudo de Luz"] = {
192018,
228162,
249711,
},
["Inspiración"] = {
215962,
361950,
},
["Cólera del Crepúsculo"] = {
75019,
75020,
},
["Pisotón retumbante"] = {
360213,
},
["Himno resonante"] = {
75322,
75323,
},
["Voz de los espíritus Levitar"] = {
75333,
},
["Renovación Crepuscular"] = {
75493,
75494,
},
["Expiación divina"] = {
75591,
75592,
},
["Tromba Crepuscular"] = {
1281579,
},
["Evolución"] = {
454986,
},
["Olvido"] = {
368962,
368963,
368964,
1249077,
},
["Rompecorazones"] = {
75924,
},
["Florecer"] = {
90159,
},
["Maestría: Baluarte divino"] = {
317907,
},
["Quemadura de caos"] = {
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
1237721,
1240126,
},
["Purificar espíritu"] = {
173153,
262350,
},
["Luces deslumbrantes"] = {
196810,
},
["Eco de Luz"] = {
77489,
1242991,
1243021,
1243022,
1245974,
1252851,
1252854,
1252855,
1252899,
},
["Golpe de sangre"] = {
240939,
},
["Portal de caos"] = {
77607,
},
["Cauterizar herida"] = {
78183,
},
["Rayo solar"] = {
295521,
295532,
295533,
300660,
300678,
},
["Sanación de camillero goblin"] = {
78901,
},
["Torrente"] = {
368453,
},
["Hechizo de sanación de enfermero goblin"] = {
78962,
},
["Toque de ternura"] = {
78965,
},
["Sello de Rectitud"] = {
79962,
81454,
130433,
130434,
283682,
343110,
343111,
},
["Aura de concentración"] = {
79963,
81455,
317920,
},
["Sello de Verdad"] = {
79972,
165745,
},
["Muerte instantánea"] = {
233218,
},
["El peso de la corona"] = {
80722,
},
["Sentencia de ejecución"] = {
80728,
163250,
343527,
386579,
386581,
386593,
386594,
386595,
386596,
386597,
386598,
387113,
387200,
387212,
404745,
406919,
1234189,
1248983,
1248985,
1248994,
1249008,
1249024,
1260251,
1276368,
1276386,
1280159,
1283763,
},
["Golpe feroz"] = {
81460,
},
["Arcángel"] = {
81700,
197862,
},
["Expiación"] = {
81751,
94472,
194384,
292011,
451577,
451769,
},
["Furia del cielo"] = {
81942,
},
["Visiones de Agamaggon"] = {
82846,
},
["Bombardeo"] = {
360391,
},
["Espíritu de Agamaggan"] = {
82971,
},
["Llama eterna"] = {
156322,
461432,
},
["Arenas chispeantes"] = {
83567,
},
["Oscuridad profana"] = {
84013,
},
["Vuelo de las Val'kyr"] = {
1252192,
1252516,
},
["Escudo Crepuscular"] = {
84052,
},
["Fanatismo"] = {
111376,
269267,
278982,
278989,
1237886,
},
["Desguarnecer"] = {
359282,
},
["Descarga dorada"] = {
84869,
},
["Inquisición"] = {
84963,
111341,
},
["Luz del alba"] = {
85222,
185984,
210376,
295710,
295712,
295736,
},
["Explosión de polvo"] = {
359902,
359904,
},
["Veredicto del templario"] = {
85256,
138165,
192218,
213842,
224266,
267346,
283585,
339538,
383302,
},
["Velocidad de la Luz"] = {
85499,
252088,
},
["Tromba ligera"] = {
455906,
1271229,
1271233,
1271234,
},
["Explosión de Luz"] = {
85634,
191508,
228216,
235877,
358410,
},
["Fuerza de Vex'tul"] = {
85635,
},
["Reposo de espíritu de tierra"] = {
85636,
},
["Palabra de gloria"] = {
85673,
150631,
280098,
315921,
},
["Despedazar alma"] = {
1218620,
},
["Sanación desinteresada"] = {
114250,
128863,
469435,
},
["Guardián ancestral"] = {
86657,
97978,
97980,
},
["Guardián de los antiguos reyes"] = {
86659,
174535,
212641,
337851,
393108,
},
["Luz de los antiguos reyes"] = {
86678,
},
["Cruzado antiguo"] = {
86701,
86703,
},
["Furia antigua"] = {
86704,
},
["Largo brazo de la ley"] = {
87173,
205280,
},
["Estrella en colapso"] = {
1221150,
1221162,
1221167,
1221171,
1223194,
1233103,
1233104,
1319061,
1319066,
},
["Velocidad desesperada"] = {
87780,
},
["De nuevo en acción"] = {
88323,
},
["Cosechar"] = {
364319,
},
["Palabra sagrada: condena"] = {
88625,
200196,
200200,
247587,
290110,
},
["Rezo de Zamael"] = {
88663,
},
["Tratamiento presto"] = {
88788,
88789,
},
["Suelo santo"] = {
88814,
154171,
154526,
155646,
174212,
216861,
},
["Luz purificadora"] = {
183962,
},
["Bendición del ardor de lo Salvaje"] = {
89049,
89050,
},
["Bien armado"] = {
383257,
},
["Arruinar"] = {
1283029,
},
["Maldición del taumaturgo de runas"] = {
89551,
},
["Rajadura rúnica"] = {
89554,
},
["Sentencias del audaz"] = {
89906,
},
["Flujo de chakra"] = {
89912,
},
["Indulgencia del penitente"] = {
89913,
},
["Indomable"] = {
108008,
},
["Radiante"] = {
90311,
},
["Sanar de Janet"] = {
90694,
},
["Renovar de Janet"] = {
90696,
},
["Punición de Janet"] = {
90702,
},
["Filos ardientes"] = {
1245654,
},
["Haz de muerte"] = {
134223,
134233,
136172,
136173,
},
["Abrazo de la Luz"] = {
93215,
253111,
253216,
452693,
1304508,
1304524,
1304525,
1304526,
1304529,
},
["Ejecución pospuesta"] = {
93468,
93706,
},
["Curar carne podrida"] = {
93654,
},
["Hidromiel bendito"] = {
93794,
},
["Singing Sunflower (DND)"] = {
93972,
},
["Determinación de Aerie"] = {
94203,
},
["Protector del inocente"] = {
94289,
},
["Palabras abrasadoras"] = {
223956,
},
["Alma de diamante"] = {
96219,
},
["Marcador de velocidad de carrera"] = {
96223,
},
["Venganza de espíritu"] = {
96493,
96494,
},
["Ojos de serpiente"] = {
141967,
},
["Cancelar Venganza de espíritu"] = {
96821,
},
["Sanar escuadrón"] = {
96888,
96893,
},
["Sino protector"] = {
96945,
97129,
},
["Fulgor de vida"] = {
96966,
97136,
},
["Neutralizador de caldero"] = {
97337,
},
["Halo"] = {
120517,
120692,
120696,
157762,
157795,
161172,
449840,
},
["Núcleo inestable"] = {
360334,
360458,
369404,
},
["Gloria de los Zandalari"] = {
97969,
97970,
97971,
97972,
},
["Santificar"] = {
97973,
97974,
192158,
192163,
192206,
192307,
215457,
382536,
382538,
},
["Bendición de Zandalar"] = {
97977,
},
["Lluvia de meteoritos"] = {
1264126,
1264129,
},
["Égida llameante"] = {
252727,
},
["Llama cauterizante"] = {
99136,
99153,
102129,
},
["Fulgor de gloria"] = {
1269224,
1269225,
1271943,
},
["Cargas de Llama cauterizante"] = {
99326,
},
["Reflejo de la Luna"] = {
99619,
},
["Holy Nova Visual (Base)"] = {
99634,
},
["Salvador de mascota de Venganza de espíritu"] = {
101349,
},
["El códice de Xerrath"] = {
101508,
},
["Golpe fulgurante"] = {
102257,
248494,
},
["Hoja de la reina"] = {
102260,
248496,
},
["Martillo del juicio"] = {
204939,
204940,
},
["Muro Sagrado"] = {
102629,
},
["Corte de rectitud"] = {
103149,
103151,
103161,
},
["Hora del Crepúsculo"] = {
106174,
106371,
106389,
},
["Explosión purificadora"] = {
103648,
103651,
303765,
1247922,
},
["Purificado"] = {
103653,
412101,
},
["Ola de virtud"] = {
103684,
},
["Epifanía Crepuscular"] = {
103754,
},
["Aguas de sanación"] = {
260874,
},
["Espíritu de jade"] = {
104993,
},
["Coloso"] = {
116631,
},
["Luz tamizada"] = {
104528,
},
["Disparando"] = {
263701,
},
["Ofrenda de Sargeras"] = {
180106,
},
["Llama inmortal"] = {
1243320,
},
["Vigor del santo"] = {
105742,
},
["Potenciación virtuosa"] = {
105767,
},
["Sentencia postergada"] = {
105801,
},
["Escudo de furia"] = {
105909,
},
["Luz mortecina"] = {
405790,
},
["Bucle temporal"] = {
105984,
105992,
},
["Monstruosidad inestable"] = {
106372,
106376,
106377,
106378,
106379,
106380,
},
["Erupción Crepuscular"] = {
106388,
},
["Oscuridad amenazante"] = {
106498,
109231,
},
["Sanación de espíritu"] = {
108171,
},
["Espectro"] = {
114239,
},
["Baluarte angelical"] = {
114214,
114216,
},
["Tribuna de La Vorágine en calma"] = {
109480,
},
["Coraza espiritual"] = {
109964,
114908,
},
["Estrella divina"] = {
110744,
110745,
122128,
},
["Entregar salud"] = {
111398,
},
["Extinción"] = {
1238773,
},
["Martillo de la Luz"] = {
114158,
114919,
},
["Prisma Sagrado"] = {
114165,
114852,
114862,
114870,
114871,
121551,
121552,
},
["Aura de esperanza"] = {
1289629,
},
["Puños llameantes"] = {
452134,
452136,
},
["Expulsar daño"] = {
122400,
},
["Pausar daño"] = {
115155,
},
["Descarga vil"] = {
1242355,
},
["Escudo impenetrable de Ordo"] = {
115789,
},
["Protegido"] = {
229584,
},
["Angustia"] = {
202443,
202446,
},
["Energía de la creación"] = {
176794,
},
["Plantar estandarte"] = {
1277187,
},
["Bastión de poder"] = {
144569,
},
["Muro de luz"] = {
117964,
117999,
},
["Campeón de la Luz"] = {
117866,
120268,
},
["Relámpago crepitante de jade"] = {
117953,
},
["Charco de armonía"] = {
118224,
118321,
},
["Meteorito vil"] = {
187121,
},
["Asedio"] = {
1227331,
1227384,
1227472,
},
["Supervenda"] = {
119564,
},
["Escudo de protección"] = {
422943,
},
["Arco de luz"] = {
119952,
158409,
158410,
},
["Transferir luz"] = {
120285,
},
["Luz pura"] = {
442960,
442961,
},
["Glifo de los cielos"] = {
124433,
},
["Cascada"] = {
120786,
121135,
121146,
121148,
},
["Pluma angélica"] = {
121536,
121557,
158624,
},
["Escorbuto"] = {
141962,
},
["QA Test Stun"] = {
122865,
},
["QA Test Root"] = {
122866,
},
["QA Test Proc Root"] = {
122867,
},
["QA Test Proc Stun"] = {
122868,
},
["QA Test Fear"] = {
122869,
},
["QA Test Horror"] = {
122870,
},
["QA Test Silence"] = {
122882,
},
["QA Test Damage Absorb"] = {
122892,
},
["QA Test Heal Absorb"] = {
122893,
},
["Salvaguarda"] = {
1251390,
1251392,
1285978,
},
["Desestabilizar"] = {
359688,
372632,
},
["CK TEST STATE FX"] = {
123131,
},
["Test"] = {
123456,
235657,
},
["Descarga"] = {
362317,
},
["Fuerza vital"] = {
274149,
278891,
},
["Tejido de luz"] = {
125487,
},
["Resplandor oscuro"] = {
125488,
},
["Dispel Magic Test"] = {
126070,
},
["Pozo de Luz"] = {
126135,
126141,
372835,
372838,
439820,
440616,
},
["Lightspring Trigger"] = {
126137,
},
["Lightspring Driver"] = {
126138,
},
["Chaparrón de sanación"] = {
127363,
},
["Aura de asalto frenético"] = {
127423,
},
["Destino compartido"] = {
387471,
},
["Brebaje de verano de Aguardiente"] = {
127787,
},
["Naba pintada"] = {
127820,
},
["Enterrarse"] = {
1304972,
},
["Aguas de vida"] = {
128292,
},
["Surging Light Visual"] = {
129392,
},
["Embate masivo"] = {
365870,
1230144,
1231195,
1242095,
1242097,
},
["Vigor esperanzador"] = {
129794,
},
["Cólera de Chi-Ji"] = {
129917,
},
["Bendición de Chi-Ji"] = {
129919,
},
["Obsequio de Chi-Ji"] = {
129926,
129929,
},
["Reflexión en calma"] = {
130436,
},
["[DNT] Dummy Heal"] = {
130612,
},
["Podredumbre"] = {
1244332,
1244334,
},
["Cruzada"] = {
131634,
1253598,
},
["Escudado"] = {
412754,
434396,
},
["Desestabilizado"] = {
1265412,
},
["Desintegración"] = {
1251649,
},
["Orbe de sanación"] = {
274151,
},
["División"] = {
1266946,
1274455,
1275057,
1275429,
1275539,
1276173,
1276202,
1286897,
},
["Aura de dominación"] = {
133629,
},
["Haz médico"] = {
133889,
},
["Campo de protección"] = {
133890,
285339,
},
["Patear caparazón"] = {
134030,
},
["Entereza de brebaje"] = {
134033,
},
["Death Beam Visual"] = {
134238,
136217,
},
["Cadenas de fe"] = {
134767,
},
["Furia de la Luz"] = {
134768,
286447,
286740,
415732,
},
["Barrido de hoja"] = {
248606,
},
["Inspiración del Teniente"] = {
136542,
},
["Siendo devorado"] = {
136946,
},
["Espíritu loa bendito"] = {
137203,
},
["Fuego y azufre"] = {
348519,
348528,
348532,
348539,
},
["Centinela"] = {
389539,
},
["Saurok Despawn Trigger"] = {
137327,
},
["Saurok Death Trigger"] = {
137335,
},
["Ira de los loa"] = {
137344,
},
["Interrumpir"] = {
218903,
},
["Aparición dorada"] = {
138302,
},
["Palabra de poder: dinosaurio"] = {
138493,
165169,
},
["Renovación divina"] = {
138669,
},
["Poderoso"] = {
1249169,
},
["Punto de luz"] = {
138802,
},
["Invocar ángel vengador"] = {
138810,
},
["Baluarte divino"] = {
160638,
160644,
},
["Ruina"] = {
434635,
434636,
},
["Visiones de grandeza"] = {
139205,
},
["Marca de los loa"] = {
139213,
},
["Juicio de los loa"] = {
139223,
271689,
287882,
},
["Luz de los loa"] = {
139228,
271668,
271670,
},
["Campo de fuerza"] = {
360403,
360404,
367354,
367356,
},
["Tormenta de meteoritos"] = {
139443,
139447,
},
["Energía latente"] = {
1239675,
},
["Oscuridad sobrecogedora"] = {
139964,
},
["Invocar sha parasitante"] = {
139990,
},
["Aliviar huesos"] = {
140290,
},
["Himno de silencio"] = {
140315,
},
["Mirada espiritual"] = {
140322,
140669,
140675,
},
["Chispa de arcanita"] = {
140324,
},
["Ondas de Luz"] = {
140327,
},
["Spirit Mask Death"] = {
140518,
},
["Alivio de Moira"] = {
140614,
448092,
448093,
448531,
},
["Desaparecer"] = {
140617,
141024,
},
["Barrera de arcanita"] = {
140661,
140662,
},
["Explosión de paquete grúmel"] = {
140950,
298063,
},
["Grisbum"] = {
140954,
},
["Grisgrís bueno"] = {
140955,
},
["Canción de Chiriflauta"] = {
140982,
},
["Cantata de chirifláutico"] = {
140983,
},
["Lanzar chiriflauta de la suerte"] = {
140988,
},
["Sabiduría de Hekima"] = {
141423,
},
["Bálsamo Lenguavil"] = {
141746,
},
["Palabra de poder: arrrr"] = {
141929,
141959,
},
["Marca negra"] = {
142037,
},
["Cursed Pirate Visuals"] = {
142114,
},
["Resurrección nonata"] = {
142255,
},
["Espíritu de conquista"] = {
142535,
},
["Círculo divino"] = {
142585,
},
["Cataplasma volátil"] = {
142897,
},
["Jeremy's Test Visual"] = {
143052,
},
["Abyssal Hellfire Color Override"] = {
143325,
},
["Erradicar"] = {
1225827,
1226033,
1245726,
1279200,
},
["Orgullo"] = {
305539,
},
["Ofrenda de los titanes"] = {
146595,
},
["Canción inspiradora"] = {
144468,
},
["Señal de esperanza"] = {
362702,
365823,
365872,
},
["Pulso de choque"] = {
453848,
453852,
},
["Bendición de los guardianes"] = {
144581,
},
["Guerrero de la Luz"] = {
144587,
},
["Fe implacable"] = {
144624,
},
["Machaque titánico"] = {
394876,
400461,
},
["Orbe de luz"] = {
145345,
149008,
},
["Fe devota"] = {
145327,
},
["Sanador piadoso"] = {
145330,
},
["Absolución"] = {
145336,
170866,
210569,
212056,
235437,
235443,
},
["Bendición de Exurotus"] = {
145342,
},
["Espíritu resuelto"] = {
145374,
},
["Pergamino de resurrección"] = {
145728,
},
["Exceso de confianza"] = {
361992,
},
["Multigolpe"] = {
146177,
},
["Eminencia"] = {
228729,
},
["Impaciente"] = {
146497,
},
["Aniquilación"] = {
201427,
201428,
227518,
},
["Hoja del Vacío"] = {
1245414,
},
["Escudo del Vacío"] = {
443254,
},
["Gloria de los naaru"] = {
147414,
147428,
147432,
147443,
147504,
},
["Mod Damage Done -90%"] = {
147617,
},
["Golpe llameante"] = {
435148,
435165,
456275,
},
["Barrera de fe"] = {
148039,
388536,
395180,
},
["Coraje"] = {
148983,
},
["Fe"] = {
148994,
},
["Esperanza"] = {
149004,
},
["Visión profética"] = {
149119,
},
["Marcado"] = {
197996,
227490,
227491,
227498,
227499,
227500,
229579,
229580,
229581,
229582,
229583,
},
["Carga de elekk"] = {
1249130,
},
["Poderío de los naaru"] = {
149694,
},
["Benevolencia de los naaru"] = {
149736,
},
["Martillo de mediador"] = {
149962,
154218,
157796,
157797,
},
["Crear sigilo de Karabor"] = {
150318,
},
["Salva del caos"] = {
150441,
},
["Bendición de reyes poderosos"] = {
150629,
},
["Abrumado"] = {
429099,
451896,
},
["Haz de Vacío"] = {
304216,
},
["Sobrecrecimiento"] = {
359945,
},
["Claridad de voluntad"] = {
152118,
},
["Luz sanadora"] = {
196809,
196817,
198930,
198931,
1224761,
},
["Magnevacío"] = {
152752,
},
["Golpe santificado"] = {
152954,
163559,
163570,
165064,
165065,
},
["Últimos ritos"] = {
218425,
218604,
245622,
},
["Luz consagrada"] = {
153006,
153024,
156746,
},
["Suelo santificado"] = {
153430,
161457,
289655,
289657,
357481,
387480,
387486,
387795,
425556,
},
["Furia radiante"] = {
154261,
154262,
154264,
154301,
157786,
157787,
157788,
157789,
},
["Luz del cristal"] = {
154472,
},
["Calidez"] = {
441112,
441118,
},
["Bioesporas"] = {
154611,
},
["Segar"] = {
1223840,
1225823,
1226019,
1261679,
},
["Invocar redención"] = {
250859,
},
["Ráfaga necrótica"] = {
349861,
},
["Señal de la fe"] = {
156910,
295722,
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
["Cólera solar"] = {
264125,
283386,
},
["Veredicto final"] = {
157048,
162221,
198038,
282124,
336872,
337228,
383327,
383328,
383329,
414949,
1251812,
},
["Cólera del Vacío"] = {
1232838,
},
["Purificar alma"] = {
196166,
},
["test area trigger"] = {
158294,
},
["test area trigger effect"] = {
158295,
},
["test area trigger2"] = {
158296,
},
["test area trigger3"] = {
158318,
},
["Luz radiante"] = {
158611,
158612,
449026,
449027,
449042,
449073,
449215,
449498,
449528,
449570,
449684,
449722,
451096,
453862,
465366,
471458,
1246137,
1246138,
1267096,
},
["Entropía"] = {
1261684,
},
["Divine Star area trigger test"] = {
159263,
},
["Rayo de Vacío"] = {
1213649,
1214595,
},
["Explosión de artefacto"] = {
365847,
},
["Lluvia solar"] = {
160275,
},
["Detonación solar"] = {
314721,
314722,
},
["Escudo de venganza"] = {
160387,
184662,
184689,
},
["Martillo de Luz"] = {
160420,
160426,
427453,
429826,
1217116,
1235934,
},
["Furia imperturbable"] = {
160538,
},
["Abrazo de esperanza"] = {
160580,
160583,
},
["Sentencia de esperanza"] = {
160584,
},
["Láser Aeluun"] = {
160699,
},
["Vulnerabilidad"] = {
383891,
},
["Palabra divina: barrera"] = {
160912,
160993,
},
["Esencia de K'ara"] = {
160972,
160974,
},
["Defensa de K'ara"] = {
161048,
161154,
},
["Efecto de Palabra divina: barrera"] = {
161217,
},
["Inmunidad de ogro"] = {
161417,
},
["Recompensa ciega"] = {
161474,
161479,
161502,
176776,
249681,
249682,
249684,
249852,
},
["Luz de la Verdad"] = {
161513,
161515,
209196,
},
["Furia del vindicador"] = {
161919,
326470,
},
["Sentencia del carcelero"] = {
162056,
},
["Poder de geoda"] = {
162560,
},
["Invocar armamento"] = {
296035,
},
["Cancelar"] = {
215606,
232606,
},
["Prisma"] = {
235460,
235461,
235462,
235473,
235474,
235475,
},
["Trascender"] = {
164009,
},
["Golpe vil"] = {
239276,
},
["Infusión solar"] = {
303234,
},
["Radiancia ardiente"] = {
1277557,
},
["Determinación llameante"] = {
166831,
},
["Demonio interior"] = {
202388,
337550,
390137,
},
["Renovar de Pozo de Luz"] = {
166879,
302500,
},
["Reunión de la Luz"] = {
166933,
166939,
168035,
},
["Machacado"] = {
1234251,
},
["Passive Uber DoT"] = {
167347,
},
["Aliento solar"] = {
1242138,
},
["Púa vil"] = {
1242909,
1242997,
1250630,
},
["Bendición de los naaru"] = {
169365,
},
["Devorar esencia"] = {
367428,
},
["Doblegar"] = {
169601,
},
["Agarre justo"] = {
169754,
},
["Caja de música de Kowalski"] = {
170410,
},
["Orbe del Vacío"] = {
1236786,
},
["Eliminar"] = {
365298,
1284932,
1284934,
1286276,
},
["Carga vil"] = {
192611,
223107,
290323,
290332,
394564,
418625,
1223076,
},
["Espíritu de venganza"] = {
185304,
},
["Ciclón furioso"] = {
221204,
},
["Descarga de Escudo divino"] = {
172755,
},
["Lanzar bengala periódicamente"] = {
172896,
},
["Cargada"] = {
365637,
},
["Juicio"] = {
173313,
175366,
247676,
247677,
284449,
343724,
392885,
},
["Suelo cargado"] = {
368476,
368715,
},
["Radiancia Sagrada"] = {
173379,
215433,
349929,
424431,
424432,
1259212,
},
["Súplica divina"] = {
173521,
415246,
},
["Neutralizar"] = {
239544,
},
["Lanzamiento de escudo"] = {
238038,
238251,
238303,
293894,
},
["Recompensa"] = {
384914,
384965,
385093,
397191,
},
["Luz inspiradora"] = {
181197,
293726,
293727,
1248423,
},
["Confalón de batalla inspirador"] = {
176252,
176303,
},
["Rompevoluntades"] = {
227672,
},
["Llamas de fénix"] = {
1251908,
},
["Toque de los naaru"] = {
180670,
},
["Nova santificada"] = {
176617,
176636,
1295033,
},
["Carga santificada"] = {
176637,
176638,
},
["Procedente del cielo"] = {
176675,
176677,
176680,
},
["Escudo de los naaru"] = {
176679,
},
["Energía de la vida"] = {
176783,
},
["Energía de rejuvenecimiento"] = {
176793,
},
["Cólera celestial"] = {
176866,
176867,
176868,
176870,
176871,
421558,
},
["Bandera de la victoria de la Alianza"] = {
176895,
},
["Bandera de la victoria de la Horda"] = {
176896,
},
["Bandera de provocación dirigida a la Alianza"] = {
177197,
},
["Bandera de provocación dirigida a la Horda"] = {
177198,
},
["Bandera de provocación dirigida al señor de la guerra"] = {
177199,
},
["Ola de Luz"] = {
179112,
179113,
283617,
283619,
},
["Haz de Luz"] = {
179147,
},
["Gujas giratorias"] = {
179225,
},
["Falla de maná"] = {
235903,
235905,
},
["Sello de la Crematoria"] = {
179564,
},
["Cenizas a las cenizas"] = {
383276,
},
["Cólera de la Crematoria"] = {
179560,
183649,
},
["Infusión del templario"] = {
179586,
},
["Interrumpiendo"] = {
291253,
},
["Golpe cinéreo"] = {
180290,
193984,
193985,
193986,
193987,
},
["Traición"] = {
457030,
},
["Búnker de fe"] = {
180767,
},
["Tromba vil"] = {
192991,
222703,
222707,
},
["Bendecido por la Luz"] = {
245272,
},
["Fuerza recta"] = {
181328,
181337,
181352,
},
["Luz reveladora"] = {
181387,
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
},
["Confundir"] = {
181470,
},
["Núcleo expuesto"] = {
360409,
360412,
367224,
},
["Buscador vil"] = {
434404,
438973,
},
["Furia de la Crematoria2"] = {
181777,
},
["Llamada de la Legión"] = {
1237707,
1249771,
},
["Corrupción de Gul'dan"] = {
182537,
},
["Furia vil potenciada"] = {
182641,
},
["Bala de cañón vil"] = {
200009,
203701,
234527,
234546,
},
["REUSE ME"] = {
182669,
},
["Iluminar"] = {
431423,
},
["Mano de impedimento"] = {
183218,
},
["Inspiración divina"] = {
183262,
432964,
},
["Auras clementes"] = {
210291,
},
["Bendición del alba"] = {
210372,
210380,
210383,
1266116,
},
["Machaque poderoso"] = {
466836,
466837,
},
["Modificar daño infligido -25%"] = {
183467,
},
["Oración divina"] = {
183474,
},
["Infusión elemental"] = {
183508,
},
["Antimateria"] = {
364904,
1243702,
1243704,
},
["Aluvión Sagrado"] = {
184960,
185016,
},
["Maestría: Iluminado"] = {
183997,
},
["Luz del mártir"] = {
183998,
196917,
219562,
448005,
},
["Hoja de caos"] = {
184236,
},
["Hoja de justicia"] = {
184575,
327981,
357786,
404358,
},
["Luz contaminada"] = {
184629,
},
["Hoja justa"] = {
251628,
},
["Favor del salvador"] = {
185101,
},
["Enfoque de venganza"] = {
185102,
},
["Sanación clemente"] = {
185207,
},
["Erupción volátil"] = {
286907,
},
["Tributo del faro"] = {
185576,
},
["Indulto de vengador"] = {
185676,
},
["Oleada de Vacío"] = {
1246160,
},
["Represalias de los rezos"] = {
186367,
},
["Perseverancia"] = {
362479,
},
["Reparación"] = {
186478,
},
["Detonar carga"] = {
186513,
203706,
241984,
},
["Alma vrykul"] = {
186565,
186567,
},
["Sentencia de la Crematoria"] = {
186744,
},
["Tempestad divina"] = {
1272324,
},
["Eco del Alto Señor"] = {
186811,
186825,
186878,
186902,
},
["Gracia de la Luz"] = {
216328,
249891,
295706,
},
["Sentencia del Alto Señor"] = {
383921,
},
["Sentencia de Eyir"] = {
186973,
},
["Aura purificadora"] = {
239814,
},
["Caos sobrecogedor"] = {
187204,
},
["Luz cenital"] = {
187268,
},
["Lazo de Luz"] = {
187407,
187428,
},
["Poder de la Crematoria"] = {
187350,
192716,
192718,
192720,
},
["Tromba de caos"] = {
187394,
387985,
},
["Caos vil"] = {
187436,
},
["NLC Fight Pacing Tester"] = {
187712,
},
["Llama caótica"] = {
187741,
187773,
},
["Quiebravoluntades"] = {
1264367,
},
["Premonición"] = {
188779,
428924,
443056,
450796,
},
["Destruyendo"] = {
254279,
254380,
1246720,
},
["Protocolo: control de masas"] = {
189595,
189596,
},
["Purificando"] = {
216384,
251657,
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
["Orbes guardianes"] = {
190919,
},
["Eco de los titanes"] = {
191103,
},
["Eco de Helheim"] = {
191106,
},
["Eco de la tormenta"] = {
191108,
},
["Potenciación mística: Sagrado"] = {
191924,
192152,
},
["Potenciación mística: Trueno"] = {
192008,
},
["Lanza de Luz"] = {
192017,
198058,
198060,
200988,
221872,
227712,
228870,
233270,
406977,
406978,
406979,
406980,
423113,
423115,
441717,
},
["Expulsar Luz"] = {
192044,
192048,
192067,
192070,
192095,
192102,
214200,
228028,
228029,
228030,
},
["Golpes de relámpagos"] = {
473333,
},
["Tormenta sanadora"] = {
215257,
},
["Luz protectora"] = {
193065,
198745,
},
["Hoja de Luz"] = {
193115,
288791,
},
["Cólera de Aggramar"] = {
193735,
193736,
},
["Égida de Aggramar"] = {
193743,
193983,
234083,
234104,
234114,
},
["Relevo de la Luz naaru"] = {
193757,
},
["Bendición del Gran Padre"] = {
193837,
},
["Gracia de Eonar"] = {
193857,
},
["Disco de Norgannon"] = {
193880,
},
["Furia de Golganneth"] = {
193960,
},
["Baluarte de Khaz'goroth"] = {
193993,
194012,
},
["Lanza de Eyir"] = {
194444,
194454,
},
["Ráfaga de Luz"] = {
194445,
427601,
},
["Runa sagrada"] = {
194475,
},
["Palabra de poder: radiancia"] = {
194509,
218589,
},
["Luz concentrada"] = {
194513,
},
["Salto del aspirante"] = {
194515,
194516,
},
["Explosión de purificación"] = {
195764,
195770,
218842,
},
["Activar orbe guardián"] = {
195765,
},
["Matriz de defensa forjada con luz"] = {
195799,
195807,
195811,
195824,
},
["Protocolo de supresión"] = {
245276,
},
["Limpiar alma"] = {
196257,
},
["Descarga de demonio"] = {
196300,
},
["Milagro divino"] = {
196409,
},
["Erradicación"] = {
224943,
},
["Luz en la oscuridad"] = {
471668,
},
["Concentración en la Luz"] = {
210979,
210980,
},
["Renovación purificada"] = {
196488,
},
["Renovar la fe"] = {
196532,
},
["Salvar a los caídos"] = {
196548,
196551,
},
["Magia volátil"] = {
1234774,
},
["Falla dimensional"] = {
196586,
1280868,
},
["Ráfaga de almas"] = {
1297432,
1297433,
},
["Fe renovada"] = {
341997,
},
["Purgar corrupción"] = {
269406,
269418,
},
["Imagen divina"] = {
392990,
405963,
409387,
409395,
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
["Luz tranquila"] = {
196816,
},
["Rayo de esperanza"] = {
197268,
197336,
197341,
232707,
232708,
},
["Ingravidez"] = {
197443,
},
["Señal del Iluminado"] = {
197446,
},
["Fuerza del alma"] = {
197470,
197548,
},
["Valor de vengador"] = {
197561,
290495,
},
["Orador del Sino"] = {
1253676,
1264087,
1265768,
},
["Tiempo prestado"] = {
221723,
},
["Compartir en la Luz"] = {
210027,
},
["La Luz más clara"] = {
197918,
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
227483,
227484,
227485,
227487,
227488,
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
["Martillo divino"] = {
198034,
198137,
1236942,
1249047,
},
["Golpe del templario"] = {
198036,
},
["Pecados de la multitud"] = {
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
227781,
227782,
},
["Invisibilidad en masa"] = {
327872,
},
["Moralmente obligado"] = {
198187,
198188,
},
["Indigno"] = {
414022,
},
["Tempestad radiante"] = {
198263,
201008,
},
["Muro de tierra"] = {
201633,
},
["Avance de Valkyra"] = {
199033,
199034,
241840,
358411,
358412,
358423,
},
["Purificación de los débiles"] = {
199360,
199427,
228473,
},
["Ritual Sagrado"] = {
199423,
},
["Luminiscencia"] = {
199435,
355575,
},
["Luz vengadora"] = {
199443,
},
["Sacrificio definitivo"] = {
199450,
},
["Difundir la palabra: Protección"] = {
199507,
},
["Difundir la palabra: Libertad"] = {
199508,
},
["Cólera del caballero"] = {
199521,
},
["Corcel de gloria"] = {
199545,
},
["Llamar a ancestro"] = {
199741,
200969,
},
["Poder del ancestro"] = {
199747,
},
["Señal de virtud"] = {
200025,
},
["Estela de Luz"] = {
234946,
},
["Apoteosis"] = {
200183,
},
["Protección de la Luz"] = {
220073,
220103,
220108,
414397,
414399,
416806,
},
["Poder de la Mano de Plata"] = {
200656,
200657,
},
["Segundo amanecer"] = {
431474,
456766,
},
["Hoja llameante"] = {
403594,
},
["Liberación de Tyr"] = {
200654,
1241275,
},
["Paso del Vacío"] = {
1223157,
1237205,
1239520,
1239526,
},
["Súplica"] = {
200829,
},
["Tajo de caos"] = {
200930,
222623,
},
["Sentencia divina"] = {
271581,
448515,
},
["Azote demoníaco"] = {
201405,
},
["Visión del Vacío"] = {
201410,
},
["Furia de los Illidari"] = {
201628,
201789,
},
["Rabia de los Illidari"] = {
217070,
226948,
},
["Angustia del Impostor"] = {
201473,
},
["Cayada de Luz"] = {
201645,
},
["Cielo"] = {
280528,
281433,
},
["Centella estelar"] = {
1223420,
},
["Bendición de An'she"] = {
445200,
445206,
},
["Bendición de Uriah"] = {
202899,
},
["Purificación Crin de Río"] = {
202908,
},
["Soporte vital de Faol"] = {
202982,
},
["Fuegos de justicia"] = {
203316,
209785,
},
["Bendición de salvación"] = {
204013,
},
["Bendición de resguardo contra hechizos"] = {
204018,
},
["Martillo bendito"] = {
204019,
204301,
250711,
250712,
250713,
250714,
264086,
264089,
290490,
332895,
343031,
362915,
397660,
397662,
397664,
420091,
420092,
},
["Sentencia del cruzado"] = {
343113,
},
["Suelo consagrado"] = {
268918,
268923,
343095,
343096,
343097,
436980,
},
["Batalla final"] = {
204079,
326329,
},
["Égida de Luz"] = {
204150,
204335,
241186,
358934,
},
["Purgar al maligno"] = {
204197,
204213,
451738,
451740,
},
["Fuerza brillante"] = {
204263,
},
["Baluarte menor"] = {
1239002,
},
["Lanzamiento de la IA"] = {
216206,
216219,
216222,
234122,
236735,
236736,
236738,
},
["Bendición de serafín"] = {
205069,
},
["Estela de cenizas"] = {
205273,
205290,
218001,
255937,
255941,
357856,
405345,
405350,
430476,
453868,
},
["Haardgrim"] = {
205295,
},
["Alrik"] = {
205296,
},
["Furia de Odyn"] = {
227625,
},
["Tajo de alma vil"] = {
205646,
},
["Ráfaga vil"] = {
1253497,
},
["Llama vil"] = {
403273,
},
["Lluvia de los cielos"] = {
206959,
},
["Al'maiesh, la Cuerda de la Esperanza"] = {
211440,
211442,
211443,
},
["Nova del Vacío"] = {
1234195,
},
["Protección ancestral"] = {
207498,
},
["Guardia de Uther"] = {
207559,
},
["Ilterendi, joya de la corona de Lunargenta"] = {
207589,
},
["Objeto Inmortal"] = {
207603,
},
["Ofrenda de la Val'kyr dorada"] = {
393879,
},
["Susurro de los Nathrezim"] = {
207635,
},
["Cólera de la Luz"] = {
207946,
207947,
207948,
208039,
215795,
219016,
219088,
373178,
1256367,
1256368,
1256369,
1256370,
1256371,
},
["Llamas de reproche"] = {
207960,
},
["Luz de T'uure"] = {
208065,
},
["Furia desatada de Liadrin"] = {
208410,
},
["Ojo de Tyr"] = {
387174,
},
["Dispersión de Luz"] = {
209293,
},
["Verdades dolorosas"] = {
209331,
},
["Llamar a las Val'kyr"] = {
209364,
},
["Baluarte de orden"] = {
209388,
387740,
453043,
},
["Déspota de Tyr"] = {
209478,
378286,
420426,
},
["Luz de los Titanes"] = {
209540,
378412,
},
["Veraguardia"] = {
399295,
406385,
406395,
},
["Barrido mortal"] = {
393054,
393055,
},
["Bendición de santuario"] = {
210256,
},
["Embate de la Luz"] = {
212629,
},
["Bufas de piedra de obsidiana"] = {
210999,
},
["Luz reconfortante"] = {
211080,
},
["Repaso abrasador"] = {
410126,
410201,
},
["Restitución del arzobispo Benedictus"] = {
211336,
},
["Restitución"] = {
211319,
},
["Haz de estabilización"] = {
452989,
},
["Mirada de la justicia"] = {
243573,
},
["Hojas de caos"] = {
211796,
211797,
},
["Ojo del inquisidor"] = {
386389,
},
["Garra destrozadora"] = {
256619,
},
["Cremación"] = {
1303163,
},
["Misil Sagrado"] = {
212548,
},
["Desactivar Resurrección"] = {
213094,
317433,
},
["Mirada del juicio"] = {
213221,
213222,
314647,
314656,
317595,
},
["Zona de la Verdad"] = {
213236,
213237,
},
["Explosión de barrido"] = {
360172,
},
["Resguardo Sagrado"] = {
213610,
233473,
234682,
240521,
},
["Furia crepuscular"] = {
213627,
},
["Purificar enfermedad"] = {
213634,
440006,
},
["Limpiar toxinas"] = {
213644,
426184,
440013,
},
["Explosión de energía"] = {
360644,
},
["Lanzar grog"] = {
283138,
},
["Imperio de la ley"] = {
214202,
},
["Trinidad"] = {
290793,
},
["Inspiración de Dejahna"] = {
214637,
},
["Venda bendita"] = {
227820,
228760,
259484,
},
["Abrazo de Phyrix"] = {
214694,
214705,
234693,
},
["Protección del centinela"] = {
215435,
215448,
},
["Encantamiento Sagrado"] = {
215598,
215601,
},
["Escudo de virtud"] = {
217824,
},
["Venganza de justicar"] = {
215661,
408394,
},
["Barrera bendita"] = {
260585,
279035,
427468,
427474,
},
["Marcador de zona de inicio (H)"] = {
216079,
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
["Poderío de cristal"] = {
216252,
},
["Cruzado vengativo"] = {
216331,
216371,
281465,
},
["Runa purificada"] = {
216403,
251665,
},
["Mano de sentencia"] = {
216444,
},
["Remanente de la Luz"] = {
216837,
},
["Deber sagrado"] = {
1266403,
},
["Custodiado por la Luz"] = {
216857,
},
["Sentencias del puro"] = {
216869,
355867,
356047,
},
["Pilares del Portal Oscuro"] = {
346500,
},
["Sentencia superior"] = {
231644,
231663,
},
["Elemental de agua"] = {
375049,
},
["Clarividencia"] = {
428940,
},
["Luz deslumbrante"] = {
219075,
219077,
219100,
},
["Carga esmeralda"] = {
219373,
},
["Pilar de Luz"] = {
1258597,
1273074,
},
["¡Condenación!"] = {
219642,
},
["¡¡¡¡¡CONDENACIÓÓÓÓÓÓÓÓÓN!!!!!"] = {
219649,
},
["Erupción contaminada"] = {
365853,
},
["Tajo de Luz"] = {
220283,
},
["Bendición del Sumo vindicador"] = {
220785,
},
["Velen sostiene el Corazón de la Luz"] = {
221152,
},
["Semilla del caos"] = {
221317,
221326,
221336,
221337,
221382,
},
["Retorno"] = {
366150,
369500,
},
["Energías caóticas"] = {
221460,
221464,
221465,
},
["Esencia purificada"] = {
221486,
227013,
},
["Mirada de sentencia"] = {
221743,
221745,
221747,
},
["El don del profeta"] = {
222014,
222137,
233796,
},
["Vinculación celestial"] = {
222057,
222058,
},
["Expulsar"] = {
362316,
403309,
403371,
},
["Resentimiento"] = {
227747,
},
["Bendición"] = {
287643,
},
["Albaluz"] = {
431377,
431380,
431381,
431382,
431399,
431460,
431522,
431581,
},
["Palabra de poder: égida"] = {
222403,
},
["Orbe de esencia"] = {
222593,
222595,
},
["Pira del caos"] = {
222629,
222631,
},
["Deshonra"] = {
365300,
},
["Triunfo de la Luz"] = {
222992,
},
["Sobrecargado de Luz"] = {
223166,
},
["Otorgar fe"] = {
223306,
},
["Una estrella fugaz"] = {
223679,
223694,
},
["Una estrella fugaz para Dan"] = {
223690,
},
["Propósito divino"] = {
223819,
408458,
},
["Bocanegra sostiene el Corazón de la Luz"] = {
223942,
},
["Vitriolo liberado"] = {
223957,
},
["Luz de vela"] = {
431200,
},
["Cuerpo y alma"] = {
224098,
441470,
},
["Juicio sumario"] = {
224704,
},
["Radiancia de la Luz"] = {
224874,
},
["Luminosidad sobrecogedora"] = {
224882,
},
["Poderío de Trol'kalar"] = {
224886,
},
["Voluntad de la Legión"] = {
224944,
},
["Aegisjalmur, los guardabrazos del sobrecogimiento"] = {
225056,
},
["Marcha del Alto Señor"] = {
225455,
},
["Manifestarse"] = {
1286140,
1286141,
1286219,
1286642,
},
["¡¡¡Fatalidad!!!"] = {
226243,
},
["Centelleando"] = {
1253031,
1254398,
},
["Arrepentimiento en masa"] = {
227508,
},
["Armas potenciadas"] = {
227616,
},
["Prueba de Odyn"] = {
227626,
228911,
},
["Explosión infalible"] = {
227629,
229644,
230989,
230990,
231277,
231278,
},
["Reforzado con Luz"] = {
227656,
227822,
228900,
},
["Baluarte Sagrado"] = {
227817,
253072,
432459,
432496,
432607,
432800,
},
["Comprobar chaqueta"] = {
227832,
227851,
},
["Regalo del cielo"] = {
228001,
},
["Guardián de la reina olvidada"] = {
228048,
228049,
},
["Luz conservadora"] = {
228223,
},
["Carga volátil"] = {
368959,
368960,
},
["Movimiento del caballo"] = {
229563,
},
["Movimiento del alfil"] = {
229545,
},
["Medianoche"] = {
1242486,
1250088,
1250094,
1266382,
1266622,
},
["Iluminación"] = {
387993,
},
["Camino de la desesperación"] = {
229926,
},
["Hidalgo"] = {
230332,
},
["Marca de la presa"] = {
1231992,
},
["Punición radiante"] = {
231350,
231355,
},
["Eco de radiancia"] = {
231357,
},
["Poder del Alto Señor"] = {
231372,
},
["Reprensión divina"] = {
231383,
},
["Descarga divina"] = {
231385,
},
["Golpe castigador"] = {
231535,
},
["Hoja divina"] = {
231547,
251605,
},
["Torre de Radiancia"] = {
231642,
},
["Irrupción radiante"] = {
231667,
},
["Ira demoníaca"] = {
474197,
},
["Hoja de cólera"] = {
231832,
},
["Arte de la guerra"] = {
267344,
317912,
406064,
406086,
1299636,
},
["Poder fenomenal"] = {
361364,
},
["Bombardeo de Fuego vil"] = {
232898,
233743,
233751,
},
["Protocolo de purificación"] = {
349954,
},
["Kam Xi'raff"] = {
233997,
},
["Favor de Odyn"] = {
396908,
},
["Indulto"] = {
234193,
},
["Llama hambrienta"] = {
234284,
},
["Fisura sagrada"] = {
234408,
},
["Motivo oculto de Rammal"] = {
234711,
},
["Último aliento de Maraad"] = {
234862,
340459,
388018,
388019,
},
["Cólera de los Creadores"] = {
234891,
234896,
234917,
},
["Baluarte titánico"] = {
235028,
},
["Energías de las Sombras"] = {
235091,
},
["Inestabilidad en masa"] = {
235267,
243266,
},
["Remanente de esperanza"] = {
235293,
241604,
},
["El prisionero de la Legión"] = {
235305,
247174,
},
["Final de robo de Égida RP"] = {
235472,
},
["Potenciación titánica"] = {
384999,
},
["Gracia del creador"] = {
235534,
},
["Martillo de la creación"] = {
235569,
},
["Visión futura de Velen"] = {
235967,
},
["Cenizas polvorientas"] = {
383300,
},
["Lecciones del espacio-tiempo"] = {
236176,
},
["Luz purgadora"] = {
236186,
368428,
419672,
419695,
},
["Avatar de Eyir"] = {
236390,
},
["Égida drenada"] = {
236424,
},
["Tormenta de gujas"] = {
342817,
342857,
},
["Grilletes de los Illidari"] = {
236559,
},
["Camino de Eyir"] = {
236834,
236835,
236836,
237094,
},
["Lanza de barrido"] = {
238449,
238450,
},
["Alivio antiguo"] = {
236982,
},
["Visto y no visto"] = {
1255533,
1255550,
1269222,
1271951,
},
["Golpe de vuelta"] = {
237722,
248812,
},
["Ira de rabioso"] = {
237947,
},
["Remanencia de Luz"] = {
237994,
238028,
},
["Veredicto justo"] = {
267611,
},
["Bendición de la Crematoria"] = {
242981,
},
["Tiranía del dolor"] = {
242094,
},
["Onda cósmica"] = {
243241,
},
["Disonancia"] = {
364447,
1249584,
1249585,
1295191,
},
["Ráfaga de fragmentos"] = {
239069,
},
["Fragmentación espontánea"] = {
239153,
239158,
241697,
},
["Desterrar pesadillas"] = {
239334,
},
["Esencia entregada"] = {
239757,
},
["Supersalto hozen"] = {
242670,
},
["Secuencia de activación de teletransportador"] = {
240708,
},
["Fin de disolver Mephistroth"] = {
243384,
},
["Prevención"] = {
432804,
},
["Zona de destrucción del Sentinax"] = {
240865,
},
["Colisión de Luz"] = {
240890,
},
["Drenaje de poder"] = {
362205,
},
["Orbe de vuelo de Velen"] = {
241078,
},
["Explosión limpiadora"] = {
241345,
},
["Barrera luminiscente"] = {
241374,
241379,
},
["Matriz de reconstitución"] = {
241468,
241469,
},
["Protocolo de sedación de sueño"] = {
241845,
},
["Luz flagelante"] = {
242185,
250340,
},
["Protección de vengador"] = {
242265,
},
["División llameante"] = {
242358,
},
["Gracia de los creadores"] = {
242617,
},
["Maquinaciones fructíferas"] = {
242623,
},
["Erupción Sagrada"] = {
242715,
},
["Escudo de vengador superior"] = {
242757,
},
["Tromba santificada"] = {
242785,
242786,
},
["Luz de Velen"] = {
243267,
},
["Acometida del Vacío"] = {
1272422,
1272778,
},
["Bendición de Karabor"] = {
244386,
},
["Luz penetrante"] = {
244739,
254302,
278237,
},
["Núcleo del Vacío"] = {
1282247,
1282248,
1282250,
},
["Descarga entrópica"] = {
1254928,
},
["Salto de fuego solar"] = {
251219,
},
["Bombardeo Sagrado"] = {
245336,
},
["Lamento de los naaru"] = {
1254256,
},
["Residuo oscuro"] = {
1233105,
},
["Tromba Sagrada"] = {
246213,
},
["Baliza abisal"] = {
264868,
},
["Sentencia de la Luz"] = {
246595,
246596,
247308,
248149,
248150,
248185,
248186,
255647,
256893,
},
["Maldito"] = {
1283470,
1283474,
},
["Elixir de sangreluz"] = {
252258,
},
["Aura de juicio"] = {
247675,
},
["Grilletes de fe"] = {
247702,
247730,
},
["Éter persistente"] = {
247788,
},
["Explosión de sentencia"] = {
248291,
248292,
249981,
249993,
250433,
250889,
},
["Invisibilidad del Vindicaar"] = {
248778,
248820,
},
["Carga de cruzado"] = {
248803,
},
["Pozo Sagrado"] = {
249676,
249677,
250707,
},
["Escudo de Luz potenciado"] = {
249715,
},
["Reprensión Sagrada"] = {
249896,
249901,
249903,
250702,
},
["Carga explosiva forjada por la Luz"] = {
250176,
},
["Caparazón refractivo"] = {
252207,
252208,
},
["Salto de cruzado"] = {
250434,
251484,
251485,
251691,
},
["Parásito del Vacío"] = {
250767,
},
["Palabra de L'ura"] = {
250781,
},
["Furia de la gran profesora"] = {
251075,
251103,
251111,
},
["Escudo de rectitud"] = {
251134,
},
["Hoja del Alto Exarca"] = {
251150,
268742,
268753,
343088,
},
["Puño divino"] = {
251532,
269919,
},
["Acometida tétrica"] = {
251601,
},
["Impulso divino"] = {
251631,
},
["Resplandor de la Luz"] = {
251644,
},
["Favor antiguo"] = {
251728,
},
["Armas de acero"] = {
252214,
},
["Matriz defensiva"] = {
368021,
},
["Égida de la Luz"] = {
252725,
},
["Choque de Luz"] = {
252799,
252801,
},
["Halo de la Luz"] = {
252844,
252850,
252854,
},
["Puño del vindicador"] = {
252885,
},
["Seguridad en la Luz"] = {
253070,
253073,
},
["Piedra angular de Tarratus"] = {
253282,
256046,
256092,
},
["Agonía refrescante"] = {
255981,
},
["Palabra de alivio"] = {
253512,
253517,
},
["Manto de Bwonsamdi"] = {
253544,
253548,
},
["Ola de venganza"] = {
254032,
254034,
254035,
254038,
},
["Pergamino de carga sagrada"] = {
254039,
254040,
},
["Bendición de la Patrona de la Vida"] = {
254042,
254097,
},
["Interrupción de Carga Sagrada"] = {
254051,
},
["Defensas perimetrales"] = {
254327,
254331,
254494,
},
["Pureza de la Luz"] = {
254332,
},
["Venda bendita superior"] = {
254534,
},
["Nova fallida"] = {
254719,
},
["Carga fallida"] = {
254725,
},
["Vindicar"] = {
254738,
},
["Liberar a T'paartos"] = {
255085,
},
["Succión"] = {
455471,
},
["Expulsión"] = {
362173,
},
["Forja de Luz"] = {
259930,
},
["Sagrada providencia"] = {
255651,
},
["Expiación de la Luz"] = {
256896,
},
["Armadura de acero"] = {
256454,
},
["Orden de Norgannon"] = {
256836,
},
["Punición divina de Norgannon"] = {
257532,
},
["Defensas resistentes"] = {
258387,
},
["Ubersanación"] = {
258644,
},
["Rotura de esencia"] = {
258860,
1245759,
},
["Zancavacío Maldición Estelar"] = {
1272855,
},
["Bloodbound Ledger - Missile - Left Hand - SCS"] = {
259588,
},
["Bloodbound Ledger - Missile - Right Hand - SCS"] = {
259591,
},
["Golpe divino"] = {
259777,
259778,
259782,
},
["Golpes fulgurantes"] = {
261216,
261218,
},
["Perno de plata"] = {
261429,
},
["Golpe de plata"] = {
261443,
},
["Metralla de plata"] = {
261482,
},
["Bendición de devoción"] = {
261492,
},
["Golpe cargado"] = {
365572,
},
["Cegado por la Luz"] = {
262250,
},
["Canalización de Sanar espíritu - Costa Hirviente"] = {
262582,
},
["Escudo de cruzado"] = {
262617,
},
["Punición mejorada"] = {
262861,
},
["Alijo mortal: invocar plomo"] = {
278522,
},
["Marca de muñeco"] = {
263451,
},
["Medidas desesperadas"] = {
300088,
458718,
},
["Hoja con polvo de azerita"] = {
263919,
},
["Reubicar"] = {
417944,
418020,
},
["Bendición de Kimbul"] = {
264189,
},
["Justicia desatada"] = {
264687,
},
["Bálsamo sanador de MEMOV"] = {
264754,
},
["Plegaria del loa: barrera"] = {
287465,
},
["Palabra sagrada: salvación"] = {
265202,
},
["Plegaria del loa: regeneración"] = {
265647,
},
["Energía de azerita"] = {
265703,
298761,
299677,
300061,
302923,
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
["Baliza olvidada"] = {
266249,
},
["Infusión: entereza"] = {
266490,
},
["Infusión: sabiduría"] = {
266496,
},
["Luz del protector"] = {
267461,
},
["Bendición de la Naturaleza"] = {
267530,
},
["Venganza divina"] = {
267620,
267621,
267975,
},
["Vinculaheridas"] = {
269085,
},
["Alivio concentrado"] = {
272260,
},
["Salvador"] = {
269108,
441149,
},
["Escalofrío vigorizante"] = {
272276,
272428,
272436,
},
["Presagios benditos"] = {
271843,
280052,
},
["Supresión de azerita"] = {
268345,
},
["Martillo espiritual"] = {
268825,
},
["Rendirse al Vacío"] = {
1261423,
1261442,
},
["Bendición de las profundidades"] = {
303187,
303189,
},
["Tótem de burbujas"] = {
270195,
},
["Cristal de luz"] = {
270387,
270390,
297224,
},
["Derrame de azerita"] = {
270513,
},
["Tromba de azerita"] = {
270515,
271707,
271933,
271934,
},
["Invocar carnero Forjaoscura"] = {
270562,
},
["Invocar carnero Forjalba"] = {
270564,
},
["Barrera luminosa"] = {
271466,
},
["Luz sagrada"] = {
271678,
271679,
},
["Embate elemental"] = {
271713,
},
["Expulsión volátil"] = {
271715,
271716,
},
["Fragmento de existencia"] = {
272467,
272480,
272487,
},
["NOT USED"] = {
423037,
},
["Momento de reposo"] = {
272776,
},
["Brillo penetrante"] = {
272782,
272783,
},
["Poderío del vengador"] = {
272903,
272904,
},
["Baluarte de la Luz"] = {
272979,
},
["Aliento de mártir"] = {
273035,
},
["Salto bendito"] = {
273173,
},
["Consagración bendita"] = {
273178,
},
["Acuchillamiento bendito"] = {
273181,
273182,
},
["Bienestar y congoja"] = {
273308,
390787,
},
["Bienestar"] = {
273310,
},
["Congoja"] = {
273312,
},
["Expurgación"] = {
273476,
273481,
344067,
383346,
},
["Momento de compasión"] = {
387786,
},
["Divinidad imperturbable"] = {
273555,
},
["Salva de fuego Sagrado"] = {
273616,
},
["Fragmento de energía"] = {
274153,
278894,
},
["Protector adepto"] = {
274388,
274391,
274395,
},
["Revelaciones divinas"] = {
275466,
275468,
275469,
387808,
387810,
387812,
},
["Luz interior"] = {
275481,
275483,
355897,
386553,
386556,
386568,
451894,
1261160,
},
["Restablecer matriz energética"] = {
275492,
},
["Profundidad de las Sombras"] = {
275542,
},
["Reiniciar salvaguardas"] = {
275913,
},
["Restaurar impulso de recreación"] = {
275914,
},
["Geosacro"] = {
276050,
276060,
},
["Mareas rejuvenecedoras"] = {
276146,
},
["Nova radiante"] = {
277195,
430218,
430224,
},
["Pisotón de temblor"] = {
365961,
},
["Incandescencia radiante"] = {
278138,
278142,
278145,
278147,
},
["Defensa juiciosa"] = {
278573,
278574,
278642,
},
["Derecho divino"] = {
278519,
278523,
},
["Bendición de eternidad"] = {
278285,
},
["Gracia del justicar"] = {
278784,
278785,
},
["Caída del alba"] = {
279406,
387879,
},
["Escudo a propulsión"] = {
278951,
278954,
},
["Vanguardia inspiradora"] = {
279387,
279397,
393019,
393020,
},
["Inquisidor implacable"] = {
279201,
279204,
337315,
383388,
383389,
},
["Sermón desdeñoso"] = {
278904,
313267,
},
["Luminiscencia duradera"] = {
279245,
390685,
},
["Llama sagrada"] = {
279434,
},
["Sangre borboteante"] = {
278783,
},
["Rostro deslumbrante"] = {
279462,
},
["Rayo prometeo"] = {
279870,
279871,
279932,
},
["Corcel gallardo"] = {
280017,
280189,
280191,
280192,
},
["Momento de gloria"] = {
327193,
393899,
},
["Eco del tiempo"] = {
280057,
281224,
281225,
281629,
},
["Estrella de hierro Kor'kron"] = {
280075,
},
["Ola sagrada"] = {
280462,
},
["Visión en el tiempo"] = {
280641,
},
["Carga de azerita"] = {
283371,
},
["Marra divina"] = {
282074,
282077,
},
["Avatar de la Luz"] = {
282078,
282091,
},
["Martillo de venganza"] = {
282096,
282127,
282132,
},
["Venganza duradera"] = {
282112,
},
["Elixir maravilloso de Mirjam"] = {
282368,
},
["Fuerza de los Sepulnato"] = {
283140,
},
["Hoja sacra"] = {
283572,
283573,
},
["Ráfaga divina"] = {
283626,
},
["Fe cegadora"] = {
283650,
283651,
},
["Sello de pureza"] = {
283686,
},
["Sello de resguardo"] = {
283709,
283780,
},
["Sentencia: Rectitud"] = {
283933,
},
["Bendición casta"] = {
283934,
283936,
},
["Bendición guardada"] = {
283940,
},
["Eliminar sello"] = {
283955,
},
["Sello de reprensión"] = {
284469,
},
["Sentencia: Juicio"] = {
284474,
},
["Ola de reprensión"] = {
284488,
},
["Sello de purificación"] = {
284662,
284676,
290448,
290450,
},
["Incandescencia"] = {
385464,
385752,
385816,
456992,
},
["Iluminar el camino"] = {
452895,
452903,
452905,
},
["Vitalidad refrescante"] = {
285966,
},
["Decreto de la Luz"] = {
286232,
},
["Maldición de Gladiador"] = {
363715,
},
["Poder empíreo"] = {
286393,
326733,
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
1237122,
1237123,
},
["Cascada resonante"] = {
286862,
},
["Escudo resonante"] = {
286900,
},
["Contragolpe resonante"] = {
286901,
},
["Cepo volátil"] = {
286911,
},
["Fisura congelada"] = {
287084,
},
["Brillo de Luz"] = {
287280,
287285,
287286,
325966,
325983,
325984,
416618,
416619,
418339,
},
["Final inevitable"] = {
1261409,
},
["Promesa de liberación"] = {
287337,
287340,
},
["Revelación súbita"] = {
287356,
287360,
},
["Renovación angélica"] = {
287419,
},
["Protección envolvente"] = {
287566,
},
["Fragmentos de caos"] = {
387387,
},
["Resguardo empíreo"] = {
287730,
287731,
387791,
387792,
},
["Talismán de ankh antiguo"] = {
287775,
},
["Reprensión definitiva"] = {
355718,
355772,
},
["Meteoro caótico"] = {
288081,
288082,
},
["Esquirlas glaciales"] = {
288324,
},
["Aura de resistencia a las Sombras"] = {
288477,
288509,
295668,
295669,
},
["Campo defensivo"] = {
357738,
},
["Encierro de Luz"] = {
290107,
},
["Núcleo purificado"] = {
361489,
},
["Mano del protector"] = {
290492,
315924,
},
["Cuernoatroz de cruzado"] = {
290608,
},
["Guía de ancestro"] = {
305140,
},
["Abrazo de Akunda"] = {
292474,
},
["Líquido de limpieza"] = {
292507,
},
["Campo de invalidación"] = {
292693,
292695,
292719,
303141,
304374,
},
["Tromba de energía"] = {
368076,
368077,
},
["Invocación de la Patrona de la Vida"] = {
293032,
299943,
299944,
},
["Campo mejorador"] = {
293874,
293886,
},
["Desincronizar"] = {
362313,
},
["Toque de lo eterno"] = {
295047,
},
["Nube de fantasmagoría"] = {
295085,
},
["Tromba sobrecogedora"] = {
295144,
295159,
},
["Pacto imperecedero"] = {
295199,
},
["Aura de clemencia"] = {
295655,
},
["Explosivo de azerita"] = {
295867,
},
["Eco de Azeroth"] = {
295980,
},
["Ataque relámpago de conquistador"] = {
296033,
},
["Arconte de justicia"] = {
296034,
},
["Barrido vencedor"] = {
296040,
},
["Cimientos de justicia"] = {
296053,
},
["Alas de justicia"] = {
296079,
},
["Barrido refrescante"] = {
296082,
},
["Resonancia: Perseverancia de judicar"] = {
296092,
},
["Resonancia: Envoltura de judicar"] = {
296127,
},
["Barrido duradero"] = {
296129,
},
["Resonancia: Maestría de judicar"] = {
296132,
},
["Alas aplastantes"] = {
296133,
},
["Lanza vengativa"] = {
296151,
},
["Resonancia: Voluntad del imperador"] = {
296152,
},
["Lanza veloz"] = {
296156,
},
["Lanza de carga"] = {
296157,
},
["Resonancia: Maldad del imperador"] = {
296160,
},
["Lanza sanadora"] = {
296161,
},
["Lanza de alma"] = {
296170,
},
["Carga de fuego"] = {
296177,
},
["Carga esquiva"] = {
296179,
},
["Carga fulgurante"] = {
296181,
},
["Resonancia: Senda del conquistador"] = {
296183,
},
["Carga aventadora"] = {
296185,
},
["Ferocidad del ejecutor"] = {
296186,
},
["Resonancia: Versatilidad del arconte"] = {
296277,
},
["Arconte infinito"] = {
296280,
},
["Arconte llameante"] = {
296282,
},
["Arconte duradero"] = {
296284,
},
["Arconte furioso"] = {
296288,
},
["Resonancia: Vuelo del arconte"] = {
296290,
},
["Abrazo de justicia"] = {
296291,
},
["Resonancia: Paso destrozador"] = {
296683,
},
["Sentencia ígnea"] = {
296684,
},
["Conflagración sagrada"] = {
296702,
},
["Superar tus límites"] = {
296755,
},
["Cólera del Rey del Sol"] = {
296778,
321866,
},
["Aislamiento"] = {
1259440,
},
["Señal"] = {
299094,
302141,
303797,
303799,
1261697,
1261702,
},
["[DNT] Kill Credit"] = {
1225566,
},
["Absorción de esencia"] = {
319688,
},
["Aura del Sol"] = {
302721,
317445,
},
["Especial de Gazlowe"] = {
303153,
},
["Mini-Azeroth: Transformación de ardilla"] = {
303154,
},
["Mecaoriginador"] = {
303155,
},
["Aniquilación purificadora"] = {
303760,
},
["Mini-Azeroth: Transformación de ciencia"] = {
304002,
},
["Incinerado"] = {
1227622,
},
["Fragmento de cordura"] = {
304549,
304551,
304552,
},
["Estrago divino"] = {
314594,
375576,
1248652,
1248655,
},
["Palabras de gloria incomprensible"] = {
305004,
},
["Gloria incomprensible"] = {
305005,
},
["Moscaluz vigilante"] = {
305050,
305051,
},
["Concordia del prisionero"] = {
305295,
},
["Ambición"] = {
305772,
},
["Colapso oscuro"] = {
1281123,
1281131,
1281194,
},
["Regalo del Vacío"] = {
1272847,
},
["Abominación - DPS V1"] = {
308631,
},
["Erupción inestable"] = {
359689,
360730,
360734,
360737,
367109,
},
["Atraer"] = {
342187,
343423,
},
["Vigor ascendido"] = {
383892,
},
["Amanecer"] = {
414170,
},
["Embate cargado"] = {
368465,
368712,
},
["Anillo de purificación"] = {
311226,
},
["Intención volátil"] = {
311638,
},
["Abominación - Visual - Extra - Ganchos traseros"] = {
312081,
},
["Condenar"] = {
1290151,
1290155,
1290156,
1290157,
},
["Intercesión"] = {
391054,
428227,
461622,
1270818,
},
["Mirada del inquisidor"] = {
386401,
386402,
386448,
},
["Escamas de ánima"] = {
312586,
},
["Ánima incondicional"] = {
312695,
312709,
},
["Recolectar"] = {
362052,
},
["Abominación - Visual - Extra - Mapas"] = {
313127,
},
["Escudo indómito"] = {
313440,
},
["Bomba de ánima activada con la muerte"] = {
313576,
},
["Ny'alotha"] = {
315895,
315901,
315902,
},
["Abominación - Iniciador"] = {
314031,
},
["Gran badajo"] = {
314590,
},
["Luz solar concentrada"] = {
314709,
314711,
314718,
},
["Abominación - Visual - Atrezo - Talega de armas"] = {
315177,
},
["Corona de los cosechadores"] = {
332853,
},
["Emeni"] = {
315680,
},
["Daelos"] = {
315794,
},
["Reliquia sagrada"] = {
315879,
317829,
1245872,
},
["Pozo de vida"] = {
316773,
316774,
356794,
},
["Aprender Escudo divino"] = {
317130,
},
["Aprender Resurrección"] = {
317429,
},
["Hoja radiante"] = {
317857,
317862,
317863,
},
["Credo abjurante"] = {
317936,
331213,
},
["Flema de ánima"] = {
318181,
},
["Horizonte de sucesos"] = {
362206,
363735,
1233968,
},
["Ráfaga Sagrada"] = {
318201,
318208,
1246213,
},
["Fluorita schauden"] = {
321179,
},
["Aliviar a centurión"] = {
321025,
},
["Luminosidad abrasadora"] = {
321156,
},
["Muerte y locura"] = {
322098,
390628,
},
["Vómito purificador"] = {
321703,
321705,
339389,
339390,
},
["Ánima giratoria"] = {
321777,
},
["Caricia de la Luz"] = {
322103,
},
["Despertar divino"] = {
321958,
},
["Restaurar"] = {
1217907,
},
["Promesa de la Luz"] = {
322115,
},
["Alafuria"] = {
324919,
},
["Calcinación sagrada"] = {
323018,
},
["La caza"] = {
1246167,
1246168,
1246169,
},
["Semblante efímero"] = {
323741,
},
["Radiancia brillante"] = {
324086,
325742,
},
["Quemado por la Luz"] = {
324834,
},
["Esencia agotada"] = {
372427,
372428,
},
["Detonación de ánima"] = {
349999,
},
["Hojarruna cargada"] = {
352725,
},
["Piedad"] = {
443126,
1246802,
},
["Pica Sagrada"] = {
326686,
},
["Estrella oscura"] = {
1225452,
},
["Rezo glorioso"] = {
327562,
},
["Bendición de verano"] = {
328123,
388007,
388009,
448227,
},
["Pasto de las llamas"] = {
342357,
},
["Martillo del vencedor"] = {
375884,
},
["Bendición de invierno"] = {
432602,
},
["Bendición de primavera"] = {
388013,
},
["Aliviar superior"] = {
328295,
},
["Palabra sagrada superior: santuario"] = {
328492,
328493,
},
["Ascensión divina"] = {
328530,
329541,
},
["Fragmento de radiancia"] = {
328735,
328737,
},
["Gran puño azul"] = {
339391,
339392,
},
["Indemnización"] = {
373049,
},
["Explosión luminosa"] = {
331812,
},
["Irrupción divina"] = {
331813,
331814,
331817,
},
["Ráfaga radiante"] = {
331845,
},
["Hambre creciente"] = {
367110,
},
["Pluma Corazongélido"] = {
333107,
},
["Fuego de rectitud"] = {
335481,
},
["Rompeesperanzas"] = {
357727,
},
["Talismán de discordia"] = {
338129,
},
["Concentración relámpago"] = {
336267,
373475,
},
["Escudo de luz palpitante"] = {
336850,
},
["Reflejo cristalino"] = {
336509,
},
["Trampa cegadora"] = {
336991,
},
["Resonancia envolvente"] = {
337082,
},
["Amuleto de Eurydea"] = {
337143,
},
["Réquiem de Orofea"] = {
337485,
},
["Ímpetu de vanguardia"] = {
403081,
},
["Moverse con gracia"] = {
343988,
},
["Alma caritativa"] = {
337716,
373453,
},
["Expulsión cargada"] = {
359313,
},
["Inspiración de la Luz"] = {
337749,
},
["Ráfaga de fragmentos de luz"] = {
337768,
},
["Transformación del dolor"] = {
337787,
372994,
},
["Exaltación"] = {
373042,
},
["Reino de los antiguos reyes"] = {
337852,
},
["Penitencia presta"] = {
372997,
},
["Alivio enfocado"] = {
372354,
},
["Palabras resonantes"] = {
337948,
372309,
372313,
},
["Plegaria Sagrada"] = {
372345,
},
["Relación simbiótica"] = {
474754,
},
["Palabras protectoras"] = {
338788,
358829,
},
["Celeridad de fuego vil"] = {
338804,
389847,
},
["Camino dorado"] = {
339119,
377129,
},
["Herida expuesta"] = {
339229,
},
["Guja dentada"] = {
390155,
},
["Abominación - Visual - Atrezo - Mochila de ingeniero"] = {
339233,
},
["Abominación - Visual - Atrezo - Mochila de alas"] = {
339236,
},
["Libertad resonante"] = {
339321,
394454,
},
["Salvaguarda resonante"] = {
339324,
387804,
},
["Estela de la verdad"] = {
339376,
383351,
403695,
},
["Orden virtuosa"] = {
339664,
339669,
383305,
383307,
},
["Espíritu fogoso"] = {
341741,
},
["Mordaza de demonio"] = {
1266616,
},
["Luz rutilante"] = {
339744,
392903,
},
["Dedicación desmedida"] = {
339990,
},
["Choque vengativo"] = {
340007,
},
["Decreto real"] = {
340147,
},
["Fijación ciega"] = {
340032,
},
["Avaricia dorada"] = {
340331,
340422,
340423,
},
["Frenesí brillante"] = {
340333,
},
["Rugido enérgico"] = {
340816,
},
["Eclipse total"] = {
1255743,
1260261,
1260599,
1260778,
1261871,
1270125,
1285562,
1285563,
},
["Destello de resplandor"] = {
341296,
},
["Contemplación comedida"] = {
343290,
},
["Mota de sol persistente"] = {
342434,
},
["Abrazo del sol"] = {
342435,
344412,
},
["Atenuación de estigia"] = {
342485,
},
["Costura"] = {
1225992,
1232549,
},
["Hebras de pureza"] = {
342996,
},
["Carga divina"] = {
343071,
},
["Sello del Cruzado"] = {
343115,
385723,
416771,
},
["Sentencia de Rectitud"] = {
343117,
},
["Abominación - Visual - Atrezo - Paquete de peste"] = {
343277,
},
["Abominación - Visual - Atrezo - Sombrero de mago"] = {
343284,
},
["Resonancia restauradora"] = {
343580,
},
["Juicio definitivo"] = {
343721,
343723,
},
["Hoja presta poderosa"] = {
344130,
},
["Bendición agradecida"] = {
345155,
},
["Medidas de seguridad"] = {
363164,
},
["Conocimiento titánico"] = {
346427,
},
["Alma vengativa"] = {
346460,
},
["Ciclo de desinfección"] = {
366827,
},
["Campo desinfectante"] = {
346828,
},
["Fuego purgador"] = {
346959,
346960,
},
["Campo de purga"] = {
346961,
},
["Abominación - Mamá Tomalin"] = {
347169,
},
["Nocivoraz"] = {
347491,
},
["Protección del guardián"] = {
347958,
},
["Cantoral del camino"] = {
348140,
348141,
},
["Campana Divina de instructor"] = {
348139,
},
["Código de baipás: Lys"] = {
348447,
},
["Sello de venganza"] = {
348506,
348507,
},
["Radiancia en arco"] = {
349101,
},
["Flor de ánima"] = {
350417,
350430,
350432,
350434,
},
["Protocolo de flagelación"] = {
349933,
},
["Alma desafiante"] = {
350011,
},
["Ánima corrosiva"] = {
350045,
},
["Alma de arconte"] = {
350119,
},
["Hora final"] = {
1253805,
},
["Bálsamo de alma"] = {
350910,
},
["Conmoción por descarga"] = {
351070,
},
["Lanza Corazón Veraz"] = {
351188,
358878,
},
["Explosión de centurión"] = {
351494,
351508,
},
["Tiro lejano de ánima"] = {
351553,
351622,
},
["Bombardeo de ánima"] = {
351609,
},
["Heal Self Max (DNT)"] = {
351705,
430004,
},
["Descarga kyriana"] = {
352111,
},
["Acometida valerosa"] = {
352347,
},
["Poder inexplicable"] = {
352601,
352603,
352604,
352605,
352606,
},
["Fuego de centinela"] = {
365307,
},
["Trampa del velo"] = {
352829,
},
["Ráfaga purificadora"] = {
353312,
1253638,
},
["Descarga bendita"] = {
372847,
},
["Medicar"] = {
354278,
},
["Falla de caos"] = {
354642,
354849,
},
["Deber eterno"] = {
356511,
356526,
356535,
359045,
1246562,
},
["Égida de Annhylde"] = {
355316,
},
["Falla de esencia"] = {
366326,
366329,
},
["Reacción rúnica"] = {
356796,
},
["Velo de viento"] = {
355634,
},
["Luz y sombra interiores"] = {
356085,
},
["Cólera fusionada"] = {
356385,
},
["Ráfaga estelar"] = {
1254384,
},
["Caminaluz sagrado"] = {
356802,
},
["Entregar reliquia"] = {
1245757,
},
["Presa aislada"] = {
357305,
357323,
},
["Kit de autoembalsamamiento"] = {
357556,
},
["Carga de divinidad"] = {
357589,
},
["Blasfemia"] = {
357728,
357729,
357730,
357731,
361989,
361990,
361999,
366933,
},
["Palabras de pureza"] = {
357836,
},
["Alambique de diamante"] = {
357853,
357855,
},
["Pedestal de soberbia absoluta"] = {
357889,
357892,
359119,
},
["En presencia de la soberbia"] = {
357895,
},
["Forja de progenitor"] = {
362388,
362389,
364125,
},
["Iluminado"] = {
469421,
},
["Lanzas valerosas"] = {
358530,
358799,
},
["Forma de recolección"] = {
368835,
},
["Desintegración enfocada"] = {
359265,
359269,
},
["Descarga de reformación"] = {
359334,
367549,
},
["Estrella de deconstrucción"] = {
359337,
},
["Deconstrucción"] = {
359338,
},
["Resguardo de negación"] = {
359374,
359375,
359414,
},
["Zona de negación"] = {
359410,
},
["Alcance de fase"] = {
359459,
},
["Dispersión emergente"] = {
359474,
},
["Desresolución"] = {
359608,
},
["Tromba de dispersión"] = {
359653,
359684,
},
["Égida de la Devoradora de Tormentas"] = {
359655,
},
["Oleada de obliteración"] = {
359698,
359704,
},
["Haz quiebraluz"] = {
359720,
361309,
361312,
364231,
373760,
},
["Explosión de cráter"] = {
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
["Polvo de esencia efímera"] = {
359778,
360106,
},
["Crecimiento progenitor"] = {
362574,
},
["Ignición de haces gemelos"] = {
359946,
},
["Haces gemelos"] = {
361890,
},
["Cascada de protoforma"] = {
363018,
},
["Prototejido Cósmico"] = {
361394,
},
["Zona efímera"] = {
360025,
},
["Crecimiento explosivo"] = {
364347,
},
["Detonación regulada con magia"] = {
360075,
},
["Fisura efímera"] = {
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
["Sobrecarga Cósmica"] = {
360185,
},
["Púa de creación"] = {
360202,
},
["Deshacer forma"] = {
360993,
361026,
362890,
362900,
},
["Descarga Cósmica"] = {
360228,
366387,
366685,
1281764,
},
["Forma colapsada"] = {
360240,
},
["Pilón de confluencia"] = {
360264,
},
["Sobrecarga de Automa"] = {
360280,
},
["Desintegración canalizada"] = {
360273,
},
["Centinela de supresión"] = {
360320,
},
["Erupción Cósmica"] = {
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
["Remachar"] = {
361587,
},
["Consumo Cósmico"] = {
360721,
},
["Inestabilidad Cósmica"] = {
365383,
},
["Explosión refractada"] = {
366692,
366693,
},
["Oleada de desintegración"] = {
360999,
361001,
},
["Liberación de esencia efímera"] = {
361004,
},
["Pilón de confluencia potenciado"] = {
361101,
361109,
361121,
},
["Calamidad controlada"] = {
361201,
},
["Salva inmovilizadora"] = {
365894,
},
["Chispas de poder"] = {
361293,
361295,
},
["Estallido de luz"] = {
361316,
1246549,
},
["Núcleos de destrucción"] = {
361341,
},
["Arco de obliteración"] = {
361367,
},
["Campo de cuásares en colapso"] = {
361462,
},
["Flema acre"] = {
361556,
362851,
},
["Núcleo Cósmico"] = {
366614,
},
["Ráfaga de esencia efímera"] = {
361588,
},
["Erupción de esencia efímera"] = {
361597,
},
["Carga sísmica"] = {
368670,
368746,
},
["Barrera succionada"] = {
363779,
},
["Misiles rompesuelos"] = {
361677,
369648,
369649,
},
["Descarga de inspiración"] = {
361761,
361964,
},
["Expulsión Cósmica"] = {
361833,
361835,
368097,
},
["Resguardo punzante"] = {
361868,
361896,
},
["Haz de cuatro dedos"] = {
361885,
361894,
},
["Carga efímera"] = {
362051,
},
["Golpes imbuidos"] = {
361966,
},
["Infusión desatada"] = {
361967,
},
["Himno de los Eternos"] = {
365382,
},
["Misiles rompeterra"] = {
362048,
369652,
369653,
369654,
369655,
369656,
369657,
},
["Eyección Cósmica"] = {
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
["Irregularidad Cósmica"] = {
362088,
},
["Cosmic Energy Pool R8 (DNT)"] = {
362110,
},
["Add Aura Stacks - Progenitor Power +3 (TAP LIST) [DNT]"] = {
362112,
},
["Esencia efímera sobrecalentada"] = {
362114,
365994,
},
["Fragmentos efímeros"] = {
362116,
362117,
},
["Golpes corruptos"] = {
362171,
},
["Herida corrupta"] = {
362172,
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
["Expulsión geoimbuida"] = {
362291,
362292,
362294,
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
["Manifestar cosmos"] = {
362390,
},
["Barrera colapsada"] = {
362432,
},
["Floritura de pluma"] = {
362562,
362594,
},
["Add Aura Stacks - Progenitor Power +8 (TAP LIST) [DNT]"] = {
362688,
},
["Add Aura Stacks - Progenitor Power +5 (TAP LIST) [DNT]"] = {
362689,
},
["Resolución de Gladiador"] = {
362699,
},
["Radiación Cósmica"] = {
362797,
362798,
364977,
1228368,
1232895,
1237775,
1239403,
},
["Pocodisparo"] = {
362812,
363387,
},
["¡Pocobum!"] = {
363684,
},
["Explosión masiva"] = {
362836,
363527,
363531,
363533,
},
["Machaque del infinito"] = {
362985,
362992,
},
["Summon Orb [DNT]"] = {
362997,
},
["Celo efímero"] = {
363100,
363111,
},
["Add Aura Stacks - Progenitor Power +1 (TAP LIST) [DNT]"] = {
363087,
},
["Cambio Cósmico"] = {
363088,
369005,
},
["Ejecutor celestial"] = {
363108,
363109,
363110,
},
["Supernova de génesis"] = {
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
["Motor de eternidad"] = {
368146,
},
["Autorrecreación"] = {
363429,
},
["Anillos de génesis"] = {
363413,
364604,
},
["Armazón fractal"] = {
363414,
},
["Energía fractal"] = {
363416,
},
["Haz efímero"] = {
363514,
363515,
},
["Resonador de Gladiador"] = {
363491,
},
["Alineador del arquitecto"] = {
363789,
363793,
},
["Materia inestable"] = {
363518,
366607,
},
["Maldición devoradora de Gladiador"] = {
363581,
367746,
},
["Radiancia de protoforma"] = {
363538,
},
["Baluarte potenciado"] = {
411378,
},
["Invocar vagarruinas forjado por la Luz"] = {
363613,
},
["Llegará el alba"] = {
364306,
364851,
},
["Propósito glorioso"] = {
364305,
},
["Energía deconstructiva"] = {
363676,
363795,
},
["Explosión deconstructiva"] = {
363681,
},
["Conversación divina"] = {
363727,
},
["Rayo segador"] = {
363780,
},
["Alma sangrante"] = {
363831,
},
["Crepúsculo manifiesto"] = {
363943,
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
["Alma bendita"] = {
363995,
},
["Degenerar"] = {
364073,
364092,
},
["Arrebatar ventaja"] = {
364355,
},
["Bum Cósmico"] = {
364467,
},
["Haz degenerativo"] = {
364096,
},
["Destrozar esfera"] = {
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
364313,
},
["Ruina inevitable"] = {
364348,
387158,
},
["Ritual de ruina"] = {
364349,
387156,
387157,
},
["Fusión de núcleo de antimateria"] = {
364432,
},
["Resonancia de Pocopoc"] = {
365159,
},
["Núcleo fracturado"] = {
364845,
},
["Golpe Cósmico"] = {
364902,
},
["Poder umbrío"] = {
364920,
365097,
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
["Atraer chispa"] = {
365009,
365016,
365192,
},
["Chispa Cósmica"] = {
365011,
},
["Palabra de dominación: escudo"] = {
365013,
},
["Estrella malvada"] = {
365021,
365024,
365030,
365112,
},
["Mota efímera"] = {
365117,
},
["Ser efímero"] = {
365119,
},
["Embate Cósmico"] = {
365168,
365251,
},
["Barrera contaminada"] = {
365173,
365293,
},
["Golpes de resguardo"] = {
365175,
},
["Voluntad"] = {
365177,
365217,
365228,
366848,
},
["Prisma de inversión"] = {
365202,
},
["Formar Automa centinela"] = {
365257,
366026,
368868,
},
["Prisma aplastante"] = {
365297,
},
["Herida de fase"] = {
367176,
},
["Depredador Cósmico"] = {
365334,
},
["Nube nebulosa"] = {
365381,
},
["Inestabilidad cambiante"] = {
365384,
},
["Pulverizador enlodado"] = {
365399,
},
["Escape efímero"] = {
365421,
},
["Desviálico"] = {
367265,
},
["Absorciálico"] = {
367264,
},
["Reflejiálico"] = {
366056,
367268,
},
["Fortiálico"] = {
366130,
},
["Lluvia de Mortis"] = {
365557,
365558,
365698,
},
["Colapso de reliquia"] = {
365608,
365613,
365622,
365801,
},
["Abrasamiento Cósmico"] = {
365645,
},
["Embate profanado"] = {
365686,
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
["Rompeesperanzas potenciado"] = {
365805,
},
["Fragmento de esperanza"] = {
365827,
365828,
365829,
365990,
},
["Reclamación"] = {
415388,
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
["Modelar realidad"] = {
365921,
365924,
},
["Realidad en colapso"] = {
365942,
365948,
365949,
365952,
365953,
365954,
},
["Ráfaga efímera"] = {
365975,
365976,
366639,
367100,
367119,
},
["Lluvia efímera"] = {
366013,
},
["Motor efímero"] = {
366366,
},
["Salvador del Sepulcro"] = {
366071,
366072,
366088,
},
["Clave Vy codificada"] = {
366060,
},
["Clave Wo codificada"] = {
366063,
},
["Clave Urh codificada"] = {
366064,
},
["Descifrado"] = {
366122,
},
["Emanación toxiálica"] = {
366184,
},
["Heraldo del cosmos"] = {
366195,
366311,
},
["Bombardeo Cósmico"] = {
366203,
366206,
},
["Botón de gravedad"] = {
366217,
},
["Machaque voraz"] = {
366227,
366228,
},
["Machaque de fuerza"] = {
366288,
366289,
},
["Grillete de esencia"] = {
366307,
366310,
},
["Núcleo quebrado"] = {
366342,
},
["Sudario estelar"] = {
366379,
},
["Explosión dirigida"] = {
366391,
366392,
},
["Mutilación abrasadora"] = {
366393,
},
["Recuerdo roto"] = {
366400,
},
["Haz de fusión"] = {
366409,
},
["Derrame efímero"] = {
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
["Machaque Cósmico"] = {
366689,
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
["Núcleo radioactivo"] = {
366943,
},
["Esencia efímera inestable"] = {
367220,
},
["Esencia efímera incapacitante"] = {
367275,
},
["Esencia efímera debilitante"] = {
367278,
},
["Implosión Cósmica"] = {
367298,
},
["Ingenio del arquitecto"] = {
368976,
},
["Bombardeo fulgurante"] = {
367314,
},
["Protoforja de bolsillo"] = {
368710,
},
["Ola de polvo"] = {
367486,
},
["Estrella malvada potenciada"] = {
367621,
367631,
367632,
367634,
369353,
},
["Sacudida Cósmica"] = {
367760,
},
["Blandir corcesca"] = {
367787,
},
["Fragmento de falla palpitante"] = {
368747,
},
["Núcleo de intensidad del Reivindicador"] = {
367836,
368932,
},
["Eclipse sombrío"] = {
369318,
},
["Esperanza del león"] = {
368689,
},
["Juicio retorcido"] = {
369165,
},
["Resonancia hendiente"] = {
368025,
},
["Campo a la deriva"] = {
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
["Campo de invisibilidad Wo"] = {
368162,
368244,
370448,
},
["Tromba cargada"] = {
368169,
},
["Barrido defensivo"] = {
368175,
},
["Cancelar fragmentos"] = {
368180,
},
["Protocolo de fortificación Vy"] = {
368183,
},
["Patrón de regeneración Wo"] = {
368184,
},
["Clave Urh descifrada"] = {
368239,
},
["Clave Vy descifrada"] = {
368240,
368495,
368496,
368499,
},
["Clave Wo descifrada"] = {
368241,
},
["Sobrecarga de eternidad"] = {
368530,
},
["Guardián de reliquias"] = {
368268,
369304,
},
["Envenenado por gasa"] = {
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
["Mareas cósmicas"] = {
368445,
},
["Asalto de guardián"] = {
368460,
},
["Protocolo de destierro"] = {
368478,
},
["Restauración Urh"] = {
368494,
},
["Armadura divina"] = {
368548,
368549,
368550,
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
["Eco quiebraluz"] = {
368821,
},
["Reliquia de génesis"] = {
368891,
368900,
},
["Detonación de carga"] = {
368958,
370380,
},
["Haz quiebraplanetas"] = {
369207,
},
["Chispa de creación"] = {
369505,
370382,
370475,
370487,
370581,
371839,
375050,
375051,
},
["Consumida"] = {
369571,
369576,
},
["Blast"] = {
369863,
},
["Relic Keeper"] = {
369964,
370017,
},
["Infusión predestinada: Chispa de creación"] = {
370404,
},
["Catástrofe reciente"] = {
371001,
},
["Emisor de reconfiguración"] = {
371226,
371254,
371273,
371697,
371840,
373233,
},
["Banda predestinada"] = {
371278,
377593,
},
["Erupción de reconfiguración"] = {
371317,
},
["Infusión predestinada: Emisor de reconfiguración"] = {
371381,
},
["Barrera de protoforma"] = {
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
["Ejecutado"] = {
1249010,
1249022,
},
["Infusión predestinada: Barrera de protoforma"] = {
371703,
},
["Santificado"] = {
371708,
},
["Explosión de Barrera de protoforma"] = {
371720,
},
["Esencia replicante"] = {
372286,
372287,
372343,
372359,
372443,
372445,
},
["Vehemencia ardiente"] = {
372307,
400370,
},
["Conductor sagrado"] = {
372350,
},
["Piedad del maná"] = {
372358,
372362,
},
["Vendaval de salmos"] = {
372370,
},
["Controlador de Sentencia"] = {
372417,
},
["Poder predestinado: Barrera de protoforma"] = {
372418,
},
["Poder predestinado: Emisor de reconfiguración"] = {
372419,
},
["Infusión predestinada: Esencia replicante"] = {
372423,
},
["Poder predestinado: Esencia replicante"] = {
372424,
},
["Replicación"] = {
372425,
372426,
372429,
},
["Libro sagrado"] = {
372515,
},
["Runa de alivio"] = {
372599,
},
["Runa de Fuego"] = {
372602,
},
["Llamarada empírea"] = {
372616,
372617,
},
["Orbe resonante"] = {
372623,
372650,
372652,
372684,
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
["Poder predestinado: Chispa de creación"] = {
372647,
},
["Palabra divina"] = {
372760,
},
["Favor divino: condena"] = {
372761,
},
["Favor divino: santuario"] = {
372783,
},
["Palabra divina: santuario"] = {
372784,
372787,
},
["Favor divino: serenidad"] = {
372791,
},
["Conductor de Pozo de Luz"] = {
372840,
},
["Activador de Pozo de Luz"] = {
372845,
},
["Rayo Sagrado"] = {
372969,
1234583,
1234897,
1235193,
},
["Protector de los débiles"] = {
373035,
373036,
},
["Bastión sagrado"] = {
373038,
},
["Lección de humildad"] = {
373052,
},
["Perversión"] = {
374358,
},
["Disciplina severa"] = {
373180,
},
["Atardecer"] = {
373188,
},
["Puñetazo de dragón sagrado"] = {
373236,
397647,
397649,
397651,
},
["Voluntad inflexible"] = {
373456,
},
["Palabra de poder: vida"] = {
373481,
400054,
440678,
},
["Weakening Poison"] = {
373784,
},
["Sentencia de Tyr"] = {
456115,
456118,
},
["Abrasamiento celestial"] = {
373908,
},
["Energía celestial"] = {
373910,
},
["Pago de recompensa"] = {
373981,
373982,
},
["Juicio titánico"] = {
377155,
},
["Armamentos de clérigo"] = {
377436,
},
["Palabras del devoto"] = {
377438,
390933,
},
["Consejo de Uther"] = {
378425,
},
["Bastión de Luz"] = {
378974,
},
["Fuerza de convicción"] = {
379008,
},
["Resolución de cruzado"] = {
383843,
},
["Energía desenfrenada"] = {
381306,
},
["Radiancia interior"] = {
450720,
},
["Hoja consagrada"] = {
382275,
382522,
404834,
407475,
462970,
},
["Santificación"] = {
382430,
382492,
424616,
424622,
},
["Sortear mecanismos"] = {
382501,
382502,
},
["Desdén de Tyr"] = {
382576,
},
["Chispa divina"] = {
383153,
},
["Hoja sagrada"] = {
383342,
},
["Furia de Liadrin"] = {
383361,
383362,
},
["Decreto radiante"] = {
383469,
384052,
},
["Sentencia sin límites"] = {
383970,
405278,
},
["Sello de caridad"] = {
384810,
},
["Sello de piedad"] = {
384906,
},
["Sanación acelerada"] = {
385015,
},
["Seal of the Crusader [NYI]"] = {
385165,
},
["Imagen persistente"] = {
385414,
391309,
},
["Aspiración de divinidad"] = {
385417,
},
["Estado de flujo"] = {
1249540,
},
["Mantenimiento"] = {
385883,
392331,
1227334,
1227335,
},
["El regalo del niño"] = {
386054,
},
["Combustión de alma"] = {
386265,
},
["Ojos del inquisidor"] = {
386393,
386396,
},
["¡Basta!"] = {
386518,
386520,
},
["Legado empíreo"] = {
387170,
387178,
387441,
1241358,
},
["Cólera del verdugo"] = {
387196,
},
["Cólera de Tyr"] = {
387708,
387711,
387717,
387900,
400459,
1248710,
1248718,
1248721,
1272484,
1276831,
},
["Atisbo divino"] = {
387805,
},
["Catástrofe"] = {
1253769,
1256676,
},
["Luz incesante"] = {
387998,
1271221,
},
["Salvador fulgente"] = {
388005,
},
["Avenging Wrath: Might (NYI)"] = {
388006,
},
["Antorcha lanzallamas"] = {
433178,
},
["Destruir el mal"] = {
389737,
},
["Sobrecarga de sangre"] = {
390211,
},
["De la oscuridad surge la luz"] = {
390615,
},
["Rapsodia"] = {
390622,
390636,
425500,
},
["Recuperación bendita"] = {
390771,
},
["Coro sanador"] = {
390885,
},
["Gestión de crisis"] = {
390954,
},
["Ecos prismáticos"] = {
390967,
},
["Rezos del virtuoso"] = {
390977,
},
["Pontífice"] = {
390980,
390989,
},
["Tejeluz"] = {
390992,
390993,
},
["Plegarias revitalizantes"] = {
391208,
},
["Renovar potenciado"] = {
430538,
},
["Veneración"] = {
392939,
414407,
414408,
},
["Expulsar energía"] = {
393602,
},
["Oleada sagrada"] = {
393811,
456100,
456940,
},
["Sanación relámpago mejorada"] = {
393870,
},
["Fragmentación titánica"] = {
393907,
393908,
393910,
393912,
},
["Barrera averiada"] = {
393937,
},
["Choque del circuito"] = {
393998,
},
["Exhibición territorial"] = {
396001,
396003,
},
["[DNT]Cleansing Flames Mead Hall"] = {
398190,
398191,
398192,
},
["[DNT] Dummy"] = {
1245847,
},
["[DNT] Ghost Visual"] = {
398552,
},
["[DNT] - Unused Tyr Ability 4"] = {
399293,
},
["Luz de Tyr"] = {
399294,
},
["[DNT] - Unused Tyr Ability 5"] = {
399296,
},
["Cavar más profundo"] = {
400025,
},
["Sortija de fuerza amalgamada"] = {
400364,
},
["Ejecución ferviente"] = {
404271,
404277,
404301,
408659,
},
["Reflejo de cristal"] = {
401211,
},
["Efecto de desaparición de objeto del juego"] = {
402892,
469129,
470621,
},
["Causa del honrado"] = {
402912,
402916,
},
["Piedra de magma furioso"] = {
404741,
},
["Piedra vil entrópica"] = {
402934,
},
["Piedra pastel oscurecida"] = {
402955,
405257,
},
["Piedra crepuscular profética"] = {
402959,
},
["Indulto de cruzado"] = {
403042,
403044,
},
["Ola de sentencia"] = {
403169,
},
["Zánganos de expulsión"] = {
403201,
},
["Magma entrópico"] = {
403311,
},
["Humo caótico"] = {
403321,
},
["Barrera de enfoque"] = {
403441,
},
["Bendición forjada por la Luz"] = {
403460,
403479,
406468,
407467,
},
["Sentencia de justicia"] = {
408383,
},
["Hoja de justicia mejorada"] = {
403745,
},
["Martillo y yunque"] = {
433717,
433718,
433722,
1271674,
},
["Martillos benditos"] = {
404047,
404139,
404140,
},
["Enjuiciador divino"] = {
406975,
406983,
1306161,
1306162,
1306923,
1310461,
},
["Golpes de cruzado"] = {
404542,
406833,
406834,
1226662,
1307499,
},
["Colera del orden"] = {
405020,
},
["Juez, jurado y verdugo"] = {
1253174,
},
["Luz del interior profundo"] = {
405757,
},
["Rectitud del guardián de los titanes"] = {
405761,
},
["Poderío de los titanes"] = {
406120,
},
["Ayudante divino"] = {
408386,
},
["Orbe purificante"] = {
406641,
406642,
406643,
406644,
},
["Tajo de templario"] = {
406647,
447142,
},
["Barrido de templario"] = {
406661,
},
["Erradicar enemigo"] = {
406671,
457048,
},
["Preparado para la erradicación"] = {
406690,
},
["Estrella voladora"] = {
1246948,
},
["Golpe de templario"] = {
407480,
444722,
},
["Sombra hendida"] = {
1244302,
1244303,
},
["Rodela de impacto ensombrecida"] = {
410228,
},
["Corafuego"] = {
408399,
408400,
408461,
},
["Fe absoluta"] = {
410183,
},
["Infusión Sagrada"] = {
414214,
},
["Protección radiante"] = {
1248847,
1248865,
1249595,
1261023,
},
["Muñeco de pato descomunal"] = {
410269,
},
["Fuerza de Tyr"] = {
411353,
411371,
},
["Suelo bendito"] = {
411372,
411374,
},
["Esfera de purificación"] = {
412090,
412093,
412095,
},
["Sondaluz cegadora"] = {
412368,
},
["Luz vinculante"] = {
412747,
},
["Radiancia ancestral"] = {
413023,
},
["Arenas cambiadas por el tiempo"] = {
413444,
},
["Denuedo"] = {
432919,
},
["Convicción de la Luz"] = {
414073,
},
["Sentencia intachable"] = {
414113,
},
["Luz desbordante"] = {
414133,
461499,
},
["Resplandor reluciente"] = {
1241866,
},
["Mano de divinidad"] = {
414273,
1242008,
},
["Rectitud reluciente"] = {
414444,
414445,
414448,
},
["Equipándose con un campeón de veraplata"] = {
414669,
414670,
},
["Bendición de los reyes eternos"] = {
414873,
},
["Toque de fragmento de Val'anyr"] = {
414875,
414912,
},
["Golpe regio"] = {
414955,
},
["Bendición Forjaluz"] = {
416871,
},
["Forjaluz"] = {
416876,
},
["Remolino húmedo"] = {
417314,
},
["Reprensión de Forjaluz"] = {
417747,
},
["Sobrecogimiento"] = {
417855,
},
["Ataque imbuido de orden"] = {
417926,
417936,
},
["Piedra de Tyr resonante"] = {
417957,
417960,
417961,
417967,
418080,
},
["Purgar forasteros"] = {
417955,
418010,
},
["Espejo del mañana fracturado"] = {
418076,
},
["Cuchillada vil"] = {
418257,
},
["Salto de caos"] = {
418553,
},
["Inmolación de caos"] = {
418578,
418582,
},
["Palabra de poder: mrglflurg"] = {
419150,
},
["Vapuleo vil"] = {
419241,
},
["Luz del León"] = {
419268,
},
["Penitencia definitiva"] = {
419305,
421256,
421354,
421434,
421453,
421543,
421544,
421602,
432154,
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
["Dominio del Infinito"] = {
419423,
},
["Cantimplora"] = {
419830,
},
["Sentencia de cruzado"] = {
419876,
},
["Fragmentos de estrella"] = {
1240204,
},
["Luz de la vela"] = {
424721,
435270,
},
["Salva de bellotas"] = {
420377,
420382,
420446,
},
["Escudo perfecto"] = {
420579,
459279,
},
["Reliquia de Uldum"] = {
449326,
462761,
464467,
},
["Barrera milagrosa"] = {
421557,
421676,
},
["Descanso de la Luna"] = {
422371,
424424,
},
["Cólera vindicativa"] = {
422969,
},
["Escudo de castigador"] = {
423015,
444731,
444732,
446649,
},
["Detonación de castigador"] = {
423018,
423019,
},
["Martillo de pureza"] = {
423062,
423076,
423121,
446598,
458280,
},
["Reverberación sagrada"] = {
423377,
423379,
},
["Reverencia sagrada"] = {
423510,
427810,
},
["Ecos de cólera"] = {
423590,
},
["Abrazar la Luz"] = {
423664,
423665,
423682,
425011,
425014,
},
["Consecrating Light [DNT]"] = {
424332,
},
["Sanción colérica"] = {
424590,
},
["Vela encantada"] = {
424956,
438363,
},
["Descanso de Velen"] = {
425049,
1240363,
},
["La Llama sagrada"] = {
425544,
},
["Recolectar cera"] = {
425577,
},
["Sueño durmiente"] = {
426388,
},
["Sello de furia de la Luz"] = {
427596,
427597,
},
["Explosión de luz"] = {
428011,
448158,
1264696,
},
["Desfibriladores de expedición"] = {
428256,
},
["Premonición de perspicacia"] = {
428933,
438734,
},
["Premonición de consuelo"] = {
428934,
438854,
443526,
459971,
},
["Llama de vela"] = {
431203,
},
["Purificación fervorosa"] = {
430247,
430248,
430250,
430267,
430272,
430548,
},
["Purificación ardiente"] = {
430291,
430292,
},
["Jarabe de revelaciones sorprendentes"] = {
431438,
},
["Martillo empíreo"] = {
431398,
431625,
},
["Gracia solar"] = {
431404,
},
["Voluntad del alba"] = {
431406,
431462,
431752,
456779,
},
["Radiancia persistente"] = {
431407,
},
["Abrasamiento solar"] = {
431413,
431414,
431415,
},
["Avatar del sol"] = {
431425,
431907,
431910,
431911,
431939,
463073,
463074,
463075,
},
["Sorprendentemente revelado"] = {
431444,
},
["Sol eterno"] = {
431452,
},
["Vil"] = {
431470,
},
["Rayos relucientes"] = {
431480,
431481,
},
["Estrella de la mañana"] = {
431482,
431539,
431568,
},
["Hilo del destino"] = {
443515,
443519,
},
["Cruzada sacrosanta"] = {
461867,
461885,
},
["Sanación de prendelámparas"] = {
431953,
},
["Alivio a la luz de las velas"] = {
432037,
},
["Arma sacra"] = {
432472,
432502,
432616,
432757,
441590,
},
["Cólera infinita"] = {
452244,
},
["Solidaridad"] = {
432802,
},
["Resolución compartida"] = {
432821,
},
["No temerás peligro alguno"] = {
432834,
},
["Deponer las armas"] = {
432866,
},
["Embestida de fase"] = {
432969,
},
["Destrero implacable"] = {
442221,
442264,
},
["Lazos de avenencia"] = {
433710,
},
["Bendición de la forja"] = {
433011,
434132,
},
["Garantía bendita"] = {
433015,
433019,
},
["Error en la mezcla"] = {
433063,
},
["Guía divina"] = {
433106,
433807,
433808,
460822,
1228455,
1310389,
},
["Rito de santificación"] = {
433568,
},
["Rito de ruego"] = {
433583,
433682,
},
["Égida de Forjaz"] = {
433720,
463154,
},
["Excoriación"] = {
433896,
439632,
},
["Voluntad del profeta"] = {
433905,
},
["Escudando"] = {
434394,
},
["Banda despierta"] = {
434417,
},
["Bendición de la Llama sagrada"] = {
435088,
435093,
},
["Expulsión de Luz"] = {
435156,
},
["Luz cristalizada"] = {
435269,
},
["Lente de enfoque elemental"] = {
461185,
},
["Acelerón ligero"] = {
436305,
455669,
},
["Embate ligero"] = {
436316,
},
["Presencia camuflada"] = {
436366,
},
["Gemas latentes"] = {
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
["Atomizados"] = {
1225445,
},
["Portador potenciado"] = {
438253,
440978,
},
["Premonición de piedad"] = {
438733,
},
["Premonición de clarividencia"] = {
438855,
440725,
},
["Ídolo tocado por la Luz"] = {
439329,
458966,
458969,
458972,
},
["Tromba de Fuego Sagrado"] = {
439554,
1312162,
1312202,
},
["Aurora"] = {
439760,
},
["Disparo de esquife"] = {
440819,
},
["Furia de rectitud"] = {
441197,
},
["Mártir sagrado"] = {
441207,
441208,
},
["Lanza de luz"] = {
442124,
448054,
},
["Empuñadura de arma bendita"] = {
447005,
},
["Caída enredada"] = {
441715,
},
["Exorcizar"] = {
442179,
},
["Telaraña reactiva"] = {
442232,
},
["Hilos de resguardo"] = {
442489,
},
["Emblema de terráneo estimado"] = {
443238,
},
["Sello de concordancia algariana"] = {
452318,
},
["Campana de Mereldar"] = {
443539,
},
["Impacto sanador"] = {
443628,
},
["Impacto escudado"] = {
443629,
},
["Ascuas unificadoras"] = {
447303,
},
["Chispa de Beledar"] = {
446224,
446234,
},
["Aire purificado"] = {
443860,
},
["Brigada sagrada"] = {
443962,
450909,
},
["Avivar la Llama"] = {
444609,
444610,
444611,
444612,
460838,
460871,
460872,
},
["Luz purificadora potenciada"] = {
444617,
444618,
},
["Égida de salvación"] = {
444622,
444628,
444693,
},
["Cólera del templario"] = {
444728,
},
["Bendición de la Llama"] = {
444912,
444914,
},
["Autoridad de poder radiante"] = {
448730,
448744,
},
["Autoridad de resolución fiera"] = {
449209,
},
["Dirigible de explorador de profundidades"] = {
455563,
},
["Influencia de Beledar"] = {
452526,
},
["Pira de sacrificios"] = {
1218149,
},
["Chispa llameante de Beledar"] = {
446402,
},
["Llama del sacrificio"] = {
446403,
},
["Pira desatada"] = {
446525,
},
["Palabra sacra"] = {
447246,
},
["Aura radiante"] = {
447250,
},
["Expiación de la forja"] = {
447258,
},
["Pesadilla fatal"] = {
462435,
},
["Otorgar luz"] = {
448086,
448087,
},
["Estrago sagrado"] = {
448791,
1246749,
},
["[DNT]Braunpyke Resurrection"] = {
448808,
},
["Protección de guardatormenta"] = {
449724,
},
["Halo divino"] = {
449806,
},
["Compresión de energía"] = {
449874,
},
["Convicción radiante"] = {
450179,
},
["Pasos santificados"] = {
455214,
},
["Temple interior"] = {
450706,
},
["Resguardo de devoción"] = {
450719,
},
["Vesania de devoción"] = {
450721,
},
["Luz rebosante"] = {
450923,
450926,
450928,
},
["Oleada demoníaca"] = {
452416,
452435,
452489,
1245496,
},
["Manantial de Luz"] = {
451592,
451597,
},
["Llama sacra"] = {
451604,
451605,
451606,
},
["Llama radiante"] = {
451763,
451764,
},
["Gracia de Beledar"] = {
451929,
451930,
451931,
},
["Fragmento de luz"] = {
451999,
452001,
454051,
454299,
},
["Esgrima bendita"] = {
452309,
},
["Ola de luz"] = {
452339,
452340,
},
["Estudiante del sufrimiento"] = {
453236,
},
["Moneda vinculada al destino (cruz)"] = {
452538,
452917,
},
["Moneda vinculada al destino"] = {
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
["Golpe radiante"] = {
452764,
},
["Moneda vinculada al destino (cara)"] = {
452923,
456479,
},
["Recuerdo de muerte burlada"] = {
453490,
453492,
},
["Palabra de supremacía"] = {
453726,
},
["Alteración agudizada"] = {
453729,
},
["Aniquilación de Fuego Sagrado"] = {
453763,
},
["Nova de Fuego Sagrado"] = {
453766,
},
["Poder manifiesto"] = {
453783,
},
["Cabrolito de ordenante terráneo"] = {
453785,
},
["Oleadas potenciadas"] = {
453799,
},
["Ciclo de energía"] = {
453828,
},
["Infusión concentrada"] = {
453844,
},
["Energía resonante"] = {
453845,
453846,
},
["Forma perfeccionada"] = {
453917,
},
["Gritos incesantes"] = {
453918,
453936,
453943,
},
["Potencia sostenida"] = {
454001,
454002,
},
["Talismán de la Llama"] = {
454354,
454356,
},
["Venganza vivaz"] = {
455163,
},
["Ofrenda de llama pura"] = {
455429,
},
["Until Canceled Uber DoT"] = {
455320,
},
["Insignia de Arathor brillante"] = {
455433,
455434,
},
["Torrente resonante"] = {
455879,
455883,
},
["Golpe de azerita"] = {
455893,
},
["Serenidad absoluta"] = {
1246517,
1250548,
1250581,
},
["Muchas balas"] = {
456627,
},
["Reprimenda abrasadora"] = {
458804,
},
["Luz estelar dominada"] = {
460531,
},
["La verdad vencerá"] = {
461529,
461546,
},
["Plegaria oscura"] = {
462663,
},
["Caparazón agrietado"] = {
1279516,
},
["Palabra de poder: respiro"] = {
464344,
},
["Aura de autoridad"] = {
1316391,
},
["[DNT] Light"] = {
1286632,
},
["Protección de guardaespaldas"] = {
465310,
},
["Granada cegadora"] = {
465375,
},
["[DNT] Ground Pick Up"] = {
465670,
465678,
},
["Sigilo de rompehechizos"] = {
467248,
},
["Destrucción masiva"] = {
1249433,
},
["Golpe de rectitud"] = {
467717,
},
["Canonizado"] = {
467759,
467761,
},
["Vigor virtuoso"] = {
467771,
},
["Persecución piadosa"] = {
467780,
1224540,
},
["Carga penitente"] = {
467890,
},
["Tormenta purificadora"] = {
468546,
},
["Golpe de ferrovil"] = {
468569,
},
["Desastre concebido"] = {
468820,
470484,
},
["[DNT] Cone Slash"] = {
468583,
},
["Fuerza cristalina"] = {
468745,
},
["Desaparición periódica de objetos del juego"] = {
469130,
470622,
},
["Llamarada purgante"] = {
469318,
469572,
},
["Una justa recompensa"] = {
469413,
},
["Tajo de rectitud"] = {
469564,
469568,
},
["Templado en batalla"] = {
469703,
469704,
469814,
469822,
},
["Fuego refinador"] = {
469882,
469883,
},
["Reprimenda autoritaria"] = {
469886,
},
["Gracia persistente"] = {
469948,
},
["Golpe de escarmiento"] = {
470116,
},
["Caída elegante"] = {
470137,
470138,
},
["Infusión radiante"] = {
470605,
470606,
470607,
470623,
},
["Quemadura radiante"] = {
470608,
},
["Metamorfosis del Vacío"] = {
473671,
1217607,
},
["Proselitismo"] = {
472433,
},
["Relámpago amplificado"] = {
473335,
},
["Lanza del Vacío"] = {
473661,
},
["Aura de fanatismo"] = {
473815,
473820,
473824,
473827,
},
["Punición de zelote"] = {
473816,
473817,
473821,
473825,
},
["Unidad de reciclaje de núcleos"] = {
1214741,
},
["Cargando balista"] = {
1254325,
},
["Divinidad"] = {
1215241,
1216314,
},
["Santidad eterna"] = {
1215245,
},
["Luz de dispersión"] = {
1215266,
},
["Lanza del Vacío potenciada"] = {
1217611,
},
["Descarga de frenesí"] = {
1217634,
},
["Fractura del Nexo"] = {
1226341,
},
["Brecha abisal"] = {
1219078,
1219210,
},
["Caída del Vacío"] = {
1253304,
1256301,
1256302,
1256322,
},
["Lanza de aguja de Luz"] = {
1221705,
1221706,
},
["Tornado arcoíris"] = {
1222133,
},
["Cólera del Devorador"] = {
1222232,
1226330,
1226539,
},
["Olvido invasor"] = {
1223202,
1235045,
},
["Arrebato radiante"] = {
1223414,
1225621,
},
["Alivio radiante"] = {
1223415,
},
["Almas desgarradas"] = {
1227619,
},
["Portador de antorcha"] = {
1266113,
1266627,
},
["Invocaciones de la Luz"] = {
1223610,
1227747,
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
["Desechar antorcha"] = {
1223622,
},
["[DNT]Hammer of Justice"] = {
1223648,
},
["Ráfaga solar forzada"] = {
1223736,
},
["[DNT]Power Word: Shield"] = {
1223748,
},
["[DNT]Consecration"] = {
1223756,
1223757,
},
["Escrito sacralizado del abad"] = {
1223887,
},
["Escrito sacralizado del zelote"] = {
1223898,
},
["Escrito sacralizado del cruzado"] = {
1223901,
},
["Escrito sacralizado del clérigo"] = {
1223903,
},
["Descarga purificadora"] = {
1224018,
1241680,
1242130,
1251721,
},
["Luz en espiral"] = {
1224821,
},
["Bendición de Faol"] = {
1228382,
1284956,
1291029,
},
["Imágenes fractales"] = {
1227760,
},
["Orden: Asedio"] = {
1225016,
},
["Destello purgante"] = {
1225025,
},
["Machaque galáctico"] = {
1225331,
1234817,
1234896,
},
["[DNT] Empower Arator Visual"] = {
1225571,
},
["Mundo crepuscular"] = {
1249203,
1249213,
1249216,
1249217,
},
["Pinchos crepusculares"] = {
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
["Golpe mataestrellas"] = {
1226360,
1226449,
},
["Nova mataestrellas"] = {
1226042,
},
["Fanatismo por la Luz"] = {
1226256,
},
["Muerte giratoria"] = {
1226587,
1226641,
},
["Cicatriz Crepuscular"] = {
1226363,
},
["Órbita oscura"] = {
1226384,
},
["Imagen soberana"] = {
1226404,
},
["Afectado por Quiebraestrellas"] = {
1226420,
},
["Égida resonante"] = {
1226505,
},
["Potenciación maléfica"] = {
1226469,
},
["Summon Flying Mount [DNT]"] = {
1226818,
1285487,
1285492,
},
["Retroceso del Nexo"] = {
1226859,
},
["Colisión de estrellas"] = {
1226879,
},
["Vela de seguridad de Carreritas"] = {
1226910,
1226914,
},
["Llamarada abisal"] = {
1226968,
},
["Resguardo de la Llama sagrada"] = {
1227124,
},
["Fuego justo"] = {
1227162,
1307443,
1307446,
1307447,
},
["Cataclismo astral"] = {
1227348,
},
["Puños del Señor del Vacío"] = {
1244609,
1244610,
},
["Tajo hambriento"] = {
1227685,
1239123,
1239127,
1239507,
1239519,
1239541,
},
["Olvido volátil"] = {
1227767,
1229335,
},
["Fusionar alavacío"] = {
1227715,
1227897,
},
["Aliento de dimensión"] = {
1228163,
1228164,
1228196,
1228197,
1236872,
1237068,
},
["Chispazo cósmico"] = {
1228167,
},
["Adivinación líquida"] = {
1228333,
1229230,
},
["Fajín de fuego solar"] = {
1241522,
},
["Holy Fire Funeral Rites [DNT]"] = {
1229034,
},
["Égida maltrecha"] = {
1230151,
},
["Trituración Cósmica"] = {
1230690,
1230691,
},
["Armamentos sagrados"] = {
1230810,
1230813,
},
["[DNT] Sacred Armament"] = {
1230894,
},
["Fisión"] = {
1231194,
},
["Desgarro cósmico"] = {
1231097,
},
["Enjambre del Vacío"] = {
1272955,
1272957,
1273027,
},
["Luz del redentor"] = {
1231808,
},
["Absorb Test"] = {
1231870,
},
["Hora de Remix"] = {
1236723,
},
["Pilar de luces"] = {
1232617,
},
["[DNT] Lothraxion Yanked"] = {
1233166,
},
["[DNT] Pull Fighters Visual and Ping"] = {
1233172,
},
["[DNT] Decimus Yanked"] = {
1233176,
},
["Disco de acrecentamiento"] = {
1252456,
},
["Prisma abisal implacable"] = {
1239674,
},
["Abrazo de Xe'ra"] = {
1233613,
1253136,
},
["Gravedad aplastante"] = {
1234248,
},
["Gravedad invertida"] = {
1234249,
},
["Colapso Cósmico"] = {
1234265,
1234269,
},
["¡Soy mis cicatrices!"] = {
1242022,
},
["Toque de malicia"] = {
1242992,
},
["Fauces cósmicas"] = {
1234902,
},
["Mirada dimensional"] = {
1234541,
},
["Antena astral"] = {
1239641,
},
["Carrerilla siembraluz"] = {
1235546,
},
["Colapso del Nexo"] = {
1234906,
},
["Desgarro dimensional"] = {
1234907,
},
["Chorro astrofísico"] = {
1237097,
1237098,
},
["Hendidura"] = {
1235554,
},
["Proyector pérfido"] = {
1235566,
1244444,
},
["Haz de floración de Luz"] = {
1235574,
},
["Descarga de Luz"] = {
1235616,
1238063,
1263697,
},
["Mundo roto"] = {
1237080,
},
["Crecimiento de flor de Luz"] = {
1235752,
},
["Tierra agostada por la Luz"] = {
1235828,
},
["Bendición de Nalorakk"] = {
1236351,
},
["Exhalación Cósmica"] = {
1236548,
},
["Núcleo agotado"] = {
1236835,
1237766,
1259146,
1259147,
},
["Protección de la aurora"] = {
1237015,
1237017,
},
["Frenesí enloquecido por la Luz"] = {
1237075,
1263420,
},
["Ráfaga de fanatismo"] = {
1237158,
},
["Sed sobrecogedora"] = {
1237193,
},
["Sobrefloración"] = {
1237210,
1265302,
},
["Ráfaga gamma"] = {
1237325,
},
["Banda de la Devoración"] = {
1259213,
1259216,
1259229,
},
["Protección de empalizada"] = {
1237611,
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
["Cólera entrópica"] = {
1237700,
},
["Cruzada retorcida"] = {
1237711,
1257606,
},
["[PH] Pitlord AoE"] = {
1237722,
},
["Penitencia de empalizada"] = {
1237736,
},
["Alma de Adarus"] = {
1237767,
},
["Abrazo de alma destrozada"] = {
1237859,
},
["Haces de fauceluz"] = {
1238368,
1238463,
},
["Momento de ansia"] = {
1238495,
},
["Fragmentos de cristalvacío"] = {
1238693,
},
["Barrera de cristalvacío"] = {
1238697,
},
["Forjaalmas"] = {
1238739,
},
["11.2 Delves - Ethereals - AI Behavior: Levitate (Hufton)"] = {
1238786,
},
["Golpe astillado"] = {
1238840,
},
["Arma inferior"] = {
1239091,
1239276,
1239282,
},
["¿Quieres hacha?"] = {
1239147,
},
["Resguardo frenético"] = {
1239216,
},
["Tormenta de frenesí"] = {
1239224,
},
["Acometida cósmica"] = {
1239401,
1239494,
},
["Segunda ración"] = {
1239537,
},
["Devorar: Sigilo de llamas"] = {
1239540,
},
["Diagnóstico inmediato"] = {
1239608,
1246798,
},
["Velocidad visionaria"] = {
1239609,
},
["Imbuida de Luz"] = {
1239622,
},
["Locura de la Luz"] = {
1247981,
},
["Quemadura de Luz del vórtice"] = {
1239806,
},
["Fuego de Luz"] = {
1239825,
},
["Haces de Fuego de Luz"] = {
1239919,
},
["Ráfaga desvinculada"] = {
1239967,
},
["Gloria ardiente"] = {
1239970,
},
["Filotormenta bendita"] = {
1240034,
},
["Soul Shear - NYI"] = {
1240192,
},
["Mordedura de devorador"] = {
1240201,
1241532,
1241534,
},
["Favor de miradavacío"] = {
1240202,
1241922,
},
["Rayo concentrado"] = {
1240203,
},
["Efecto de desaparición de bola de nieve"] = {
1241006,
},
["Pluma de la Luz"] = {
1241162,
1243559,
1270306,
},
["Ira de luz del Vacío"] = {
1241267,
1241268,
},
["Ascuas de Belo'ren"] = {
1241282,
},
["Caída en picado de la Luz"] = {
1241291,
1241292,
1241293,
},
["Conflagración radiante"] = {
1241502,
},
["Llamada del honrado"] = {
1241511,
},
["Fe ardiente"] = {
1241531,
},
["Tañido celestial"] = {
1241542,
},
["Bendiciones de La Fuente del Sol"] = {
1241653,
},
["Ajuar de seda de fuego solar"] = {
1241632,
},
["Edicto de luz del Vacío"] = {
1241640,
1241678,
},
["Edicto de la Luz"] = {
1241646,
1261217,
},
["Barrera seráfica"] = {
1241714,
1241717,
},
["Garra bendecida por la Luz"] = {
1241783,
1241799,
},
["Zona de la Luz"] = {
1241838,
1241840,
},
["Forma de la Luz"] = {
1241878,
1244536,
},
["Convergencia de luz del Vacío"] = {
1241932,
1242515,
1242517,
1261446,
},
["Inmolación de alma"] = {
1242475,
},
["Péndola de la Luz"] = {
1241992,
1242093,
1242232,
1263430,
},
["Raya de Vacío"] = {
1242157,
},
["Añublo de celador de la Luz"] = {
1242200,
1254046,
},
["Péndolas imbuidas"] = {
1242260,
},
["Llamada de la Legión: inquisidor infernal"] = {
1242276,
},
["Portal: Voidstorm Muster Point [DNT]"] = {
1242359,
1285019,
},
["Llamada de la Legión: despellejador infernal"] = {
1242368,
},
["Salto infernal"] = {
1242378,
1277094,
},
["Robaalmas infernal"] = {
1242390,
},
["Llamada de la Legión: carcelero infernal"] = {
1242391,
},
["Filo cargado de Vacío"] = {
1242465,
1242466,
},
["La nulidad"] = {
1242492,
1242504,
},
["Calamitoso"] = {
1242495,
},
["Catastrófico"] = {
1242496,
},
["Aliento de flor de Luz"] = {
1242664,
},
["Forjaalmas mejorado"] = {
1242763,
},
["Dulce liberación"] = {
1242768,
1244307,
},
["Incubación de llamas"] = {
1242792,
},
["Llamas de la Luz"] = {
1242803,
},
["Alaridos de un cielo olvidado: An'xoth"] = {
1242875,
},
["Gravedad abisal"] = {
1242881,
},
["Alaridos de un cielo olvidado: An'zuq"] = {
1242895,
},
["Alaridos de un cielo olvidado: An'shuul"] = {
1242897,
},
["Implosión abisal"] = {
1242901,
},
["Nova de alma"] = {
1242903,
},
["Bendición de capellán"] = {
1242914,
1243075,
},
["Técnicas prohibidas"] = {
1242917,
},
["Rabia del Vacío"] = {
1242956,
},
["Ecos radiantes"] = {
1242981,
},
["Garras radiantes"] = {
1243131,
},
["Caída en picado floreciente"] = {
1243149,
},
["Buscadores de flor de Luz"] = {
1243258,
1243260,
1243261,
},
["Tormento de la Luz"] = {
1243342,
1254235,
},
["LSH Test Heal Absorb"] = {
1243499,
},
["Espacio destrozado"] = {
1243693,
1243694,
},
["Fragmento espacial"] = {
1243699,
},
["Dardo de Luz"] = {
1243733,
},
["Ruptura de luz del Vacío"] = {
1243866,
},
["Hendimiento radiante"] = {
1243963,
1243967,
},
["Fisura radiante"] = {
1243987,
},
["Fisura cegadora"] = {
1243988,
},
["Tazavesh, el Mercado Velado, modo difícil"] = {
1244018,
},
["Ascuas imperecederas"] = {
1244019,
1244022,
},
["Luz solar abrasadora"] = {
1244070,
},
["Purga del Vacío"] = {
1244220,
},
["Ventaja de devorador"] = {
1244222,
},
["Ultimátum oscuro"] = {
1244229,
},
["Tormento rodante"] = {
1244235,
1244237,
1277769,
},
["Foso de voracidad"] = {
1244262,
1244263,
},
["Quemaduras eternas"] = {
1244344,
},
["Quemadura de la Luz"] = {
1244345,
1244348,
},
["Proyectil de balista"] = {
1254318,
1254320,
1254322,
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
["¡Guardias, a mí!"] = {
1244448,
},
["Luz floreciente"] = {
1244628,
},
["Buscadores radiantes"] = {
1244660,
},
["Baliza del salvador"] = {
1244878,
1244893,
1245367,
1245368,
1245369,
1270083,
1270102,
1280173,
},
["Mirada vil persistente"] = {
1245122,
1245166,
1246915,
},
["Vindicación gloriosa"] = {
1245332,
1245339,
1245353,
},
["Visión de santidad"] = {
1245354,
},
["Cobro de la Parca"] = {
1245470,
},
["Consuelo"] = {
1245891,
1245923,
},
["Cruzada valerosa"] = {
1245979,
1246042,
1246142,
},
["Ascua de la Luz"] = {
1246008,
},
["Amonestación de la Luz"] = {
1246121,
},
["Aura de alivio"] = {
1246184,
1246221,
},
["Autoridad empírea"] = {
1246481,
},
["Veredicto contundente"] = {
1246488,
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
["Erupción de la Luz"] = {
1246729,
},
["Haz de Luz concentrado"] = {
1246751,
},
["Orden verdeante"] = {
1255371,
1255372,
1280661,
},
["Savialuz"] = {
1246753,
},
["Hammer of Justice [DNT]"] = {
1246667,
},
["Zarzas florecientes"] = {
1246849,
1246852,
},
["Esencia de flor de Luz"] = {
1247160,
},
["Niebla radiante"] = {
1246910,
},
["Bilis floreciente"] = {
1246952,
1246953,
1260800,
1260801,
1285838,
1285883,
},
["Arrebato fluorescente"] = {
1247039,
},
["Poderío de flor de Luz"] = {
1247052,
},
["Pozo espiritual"] = {
1247178,
},
["Zarpa fractal"] = {
1247212,
1247213,
},
["Xylem rezumante"] = {
1247377,
1247644,
},
["Haz de flor de Luz"] = {
1247513,
1260803,
1285894,
},
["Glotón de almas"] = {
1247534,
},
["Ráfaga de flor de Luz"] = {
1247536,
},
["Instinto demoníaco"] = {
1247538,
},
["Salva de espinas florecientes"] = {
1247641,
1260790,
},
["Disparo de espora de Luz"] = {
1247669,
},
["Pincho de espinas"] = {
1247685,
},
["Bengala de cicatriz de Luz"] = {
1247975,
1264429,
1265960,
1265984,
1271433,
},
["[DNT] Lightbloom Beam"] = {
1248020,
},
["Aura de paz"] = {
1248451,
1248452,
1250812,
},
["Sobrecarga estelar"] = {
1248479,
},
["Fragmento de Luz"] = {
1248740,
},
["Fragmentos de Luz"] = {
1248743,
},
["Edicto del sagrario"] = {
1265780,
},
["Mandato de muerte sacra"] = {
1261341,
},
["Mordedura floreciente"] = {
1248950,
},
["Floritura floreciente"] = {
1248982,
1260797,
},
["Esperanza restaurada"] = {
1249220,
},
["Culpa"] = {
1316458,
1316459,
1316460,
},
["Nova de fragmento estelar"] = {
1249454,
},
["Fragmento estelar"] = {
1249456,
1254385,
},
["Presa del Vacío"] = {
1250055,
},
["Purgar a los malvados"] = {
1250218,
1307439,
1307452,
},
["Palabras inspiradoras"] = {
1250562,
},
["Toque angelical"] = {
1250565,
},
["Marca de la Luz"] = {
1258226,
},
["Susurro del ánima del ocaso"] = {
1263445,
},
["Súplica radiante"] = {
1250684,
},
["Aura de agudeza"] = {
1250745,
1250746,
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
["Sentencia de vindicador"] = {
1251045,
1251046,
1251049,
1251427,
},
["Resina de añublo"] = {
1251345,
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
["Iluminación radiante"] = {
1251613,
},
["Oleada de la luz"] = {
1251621,
},
["Cristal del ocaso"] = {
1251653,
1251654,
1251655,
},
["Fractura cósmica"] = {
1251789,
1251807,
},
["Sentencia del honrado"] = {
1251840,
},
["Elegido de Odyn"] = {
1252193,
},
["Órdenes empíreas"] = {
1252198,
},
["Entrar en liza"] = {
1252685,
1252686,
1252687,
1252688,
},
["Emisor cósmico ilegal"] = {
1252705,
1252710,
},
["Paso vinculado a la Luz"] = {
1252764,
1252808,
1252810,
1252838,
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
["[DNT] Impact Visual"] = {
1326582,
},
["Barrera Albaluz"] = {
1253103,
1253104,
1253770,
1253771,
1262751,
},
["Orden de reprensor sagrado"] = {
1260076,
1260079,
},
["Embate vorpal"] = {
1281756,
},
["Florete radiante"] = {
1266012,
},
["Ascenso meteórico"] = {
1253377,
},
["Caída meteórica"] = {
1253391,
},
["Camino hacia el olvido"] = {
1253399,
},
["Estado de materia"] = {
1253402,
},
["Ecos celestiales"] = {
1253415,
1256312,
},
["Dominar la oscuridad"] = {
1253590,
1253591,
1253827,
},
["Borrado presto"] = {
1253668,
},
["Enfoque de otro mundo"] = {
1253817,
},
["Dispersión brillante"] = {
1253864,
1255503,
1282790,
},
["Cadáver en flor"] = {
1253850,
},
["Lanza celestial"] = {
1253878,
1263970,
1266620,
1267049,
1286577,
},
["Gujas celestiales"] = {
1253915,
1253984,
1254076,
1254077,
},
["Desgarramiento abrasador"] = {
1255335,
1257745,
},
["Lágrimas de L'ura"] = {
1254250,
1254257,
1254258,
1254259,
1254262,
},
["Arrasamiento lacravacua"] = {
1254561,
1254769,
},
["Marea negra"] = {
1254635,
1263253,
1263255,
1263256,
1285719,
1287074,
},
["Fuente atronadora"] = {
1254642,
1254644,
},
["Nova devoradora"] = {
1254856,
},
["Cicatriz radiante"] = {
1255310,
1257746,
1277597,
},
["Martillo fervoroso"] = {
1255452,
},
["Justicia inminente"] = {
1255466,
1255469,
},
["Tormenta de cruzado"] = {
1255567,
},
["Experimento de alquimia de estudiante"] = {
1255598,
},
["Aurora radiante"] = {
1255627,
},
["Radiancia abrasadora"] = {
1255738,
1255739,
1258599,
1258603,
1258606,
1273073,
1276639,
},
["Piedrasol radiante"] = {
1255947,
},
["Acepta el fin"] = {
1256294,
1256309,
},
["Aceleración en masa"] = {
1256295,
},
["Meteoro de caída del Vacío"] = {
1256304,
1256305,
},
["Asesino de mundos"] = {
1256353,
1256618,
1256619,
},
["Saeta bendecida por la Luz"] = {
1256559,
},
["Lustre del honrado"] = {
1257064,
},
["Mota radiante"] = {
1257320,
1257323,
1257325,
},
["Radiancia deslumbrante"] = {
1257367,
1257618,
},
["Astucia divina"] = {
1257613,
},
["Esquirla centelleante"] = {
1257714,
1257718,
1257725,
1257731,
1257735,
1257794,
1257825,
},
["Erupción de fragmento"] = {
1257737,
},
["Letanía de cólera ciega a la Luz"] = {
1263727,
},
["Baliza de cólera ciega a la Luz"] = {
1263725,
},
["Llamarada radiante"] = {
1258423,
1258424,
1258425,
1258427,
},
["Ascua radiante"] = {
1258426,
},
["Imbuido de Luz"] = {
1258659,
1258662,
},
["[DNT]Light Infused"] = {
1258664,
},
["Torrente de punición"] = {
1258853,
},
["¡Zurra de Zed!"] = {
1259087,
},
["Descarga de la Devoración"] = {
1259218,
},
["Inyección Cósmica"] = {
1259291,
},
["Zona celestial"] = {
1259328,
},
["Despertar de depredador"] = {
1259431,
},
["Sombra del réquiem empíreo"] = {
1264325,
1268775,
},
["Enfoque funesto"] = {
1260008,
},
["Tromba Cósmica"] = {
1263393,
1263632,
},
["Edicto del guardián"] = {
1260763,
1260826,
1260832,
},
["Fin de la Luz"] = {
1284699,
},
["Caída en picado arrastrada por el viento"] = {
1261345,
1261346,
},
["Armadura de almas"] = {
1261414,
},
["Salva de flor de Luz"] = {
1261419,
1262709,
},
["[DNT] RP Approach - Clone Attack"] = {
1261471,
},
["Reino de los caídos"] = {
1261460,
},
["Muerte sacra"] = {
1261555,
},
["Tithe"] = {
1333146,
},
["Eclipsado"] = {
1262055,
},
["Impacto Sagrado"] = {
1289366,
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
["Eco de la Luz en erupción"] = {
1262736,
},
["Plegaria de bendición"] = {
1262755,
1262758,
1262760,
1262763,
1262766,
},
["Fallecimiento sensiblero"] = {
1263121,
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
["Infusión de ánima del ocaso"] = {
1263446,
},
["Cogollo esparcidor"] = {
1263628,
1271385,
},
["Caminar hacia la Luz"] = {
1263782,
},
["Eco Sagrado"] = {
1263785,
1266724,
},
["Resplandor infinito"] = {
1263787,
},
["Embestida de la Luz"] = {
1263803,
1263805,
},
["Nacido bajo el sol"] = {
1263920,
1264050,
},
["La última luz"] = {
1311977,
},
["Cáscara de huevo eterna"] = {
1264144,
},
["Bombing Run Complete: Vehicle Exit [DNT]"] = {
1264312,
},
["Destello luciferino"] = {
1264354,
},
["Crescendo cósmico"] = {
1264948,
},
["Orden radiante"] = {
1264966,
1264969,
},
["Paso destellante"] = {
1265008,
},
["Ráfaga cegadora"] = {
1265317,
1265320,
},
["Espinas de floración"] = {
1265326,
},
["Fangal profanado"] = {
1265329,
},
["Fangal consagrado"] = {
1265370,
},
["Resplandor maligno"] = {
1265511,
},
["Acercamiento a la Luz"] = {
1265595,
},
["Entropía abisal"] = {
1265941,
},
["Guja celestial"] = {
1266592,
},
["Ráfaga del Vacío resonante"] = {
1266333,
1266341,
},
["Texto sagrado"] = {
1266394,
},
["Ignición de texto"] = {
1266407,
},
["Desgarro reflejado"] = {
1269218,
1269220,
1271956,
},
["Succión de Luz"] = {
1266808,
1266809,
1266810,
1266897,
},
["Implosión estelar"] = {
1266898,
1266903,
},
["Cristales del alba"] = {
1266945,
},
["Gloria de la Vanguardia"] = {
1267228,
1269142,
1269175,
},
["Repulsión de escudo del Vacío"] = {
1268837,
},
["Chirrido Cósmico"] = {
1268948,
},
["Mirada diabólica"] = {
1269885,
1269886,
1269892,
},
["Agarre del cosmos"] = {
1270011,
},
["Consumo controlado"] = {
1270580,
1270582,
},
["Barrera deforme"] = {
1270697,
},
["Convergencia en colapso"] = {
1270887,
1270888,
},
["Impacto partestrellas"] = {
1270921,
1283590,
},
["[DNT] Player Immune"] = {
1271018,
},
["Cielo ligado al Vacío"] = {
1271041,
1271042,
1271043,
1271046,
1271052,
},
["Atiborramiento de Vacío"] = {
1271193,
1271197,
},
["Exposición del núcleo"] = {
1271511,
},
["Furia de la estrella"] = {
1271663,
},
["Lluvia entrópica"] = {
1281957,
},
["Toque santificado"] = {
1271945,
},
["Conservación de la energía"] = {
1272308,
},
["Arrebato enfocado"] = {
1272320,
},
["Potencial materializado"] = {
1272326,
},
["Palabras sabias"] = {
1272352,
},
["Perspicacia de profeta"] = {
1272359,
},
["Visión ambulante"] = {
1272363,
},
["Espíritu fervoroso"] = {
1272380,
1272423,
1272425,
1276243,
1276476,
1276713,
1276719,
},
["Contemplar el abismo"] = {
1272416,
},
["Hojas forjadas con almas"] = {
1272432,
},
["Campanazo cósmico"] = {
1272479,
},
["Fervor Sagrado"] = {
1272666,
},
["Golpes singulares"] = {
1272770,
},
["Consumo mejorado"] = {
1272817,
},
["Espíritu chamuscado"] = {
1272832,
},
["Filo umbrío"] = {
1272842,
},
["Grifo de los Crestavía"] = {
1272853,
},
["[dnt] Dispel Magic Visuals"] = {
1272938,
},
["12.0.0 [BEH] Holy Bolt Volley - IGC"] = {
1272992,
},
["Enlace dimensional"] = {
1276062,
},
["Aliento de albafuego"] = {
1276247,
1276373,
},
["Reintegración"] = {
1276276,
1276278,
1276369,
1276435,
1276440,
},
["Halo enloquecido por el alba"] = {
1276399,
1276427,
1276436,
1276468,
1276470,
},
["La Última Luz"] = {
1276487,
1276495,
1276503,
1276515,
1276523,
1288932,
1289760,
1289766,
1292446,
},
["Cielo e infierno"] = {
1276524,
1276525,
1276526,
1276527,
1287445,
},
["Brecha de dimensión"] = {
1276529,
1276531,
},
["Consagración divina"] = {
1276981,
1276982,
1287730,
1287733,
1287734,
},
["Banner Pickup"] = {
1277040,
},
["Estandarte ajado"] = {
1277041,
},
["Banner Plant"] = {
1277100,
},
["Banner Cell Chosen By Function"] = {
1277111,
},
["Banner Cell Summon"] = {
1277113,
},
["Planted Banner"] = {
1277188,
},
["Consumir magia"] = {
1277738,
1295135,
},
["Aguja escarlata de Benthar"] = {
1278765,
1287462,
},
["[DNT] Chloe Test 2"] = {
1278889,
},
["Caparazón de arenisca"] = {
1279185,
1280163,
},
["Dominar el cosmos"] = {
1279247,
},
["Fármaco fúngico"] = {
1279443,
},
["Iris del olvido"] = {
1279463,
1280914,
1282016,
1282017,
1286407,
},
["Astillaestrellas"] = {
1279512,
1279581,
1281466,
1281473,
1282441,
1285510,
},
["Runa de Orbes tocados por el Vacío"] = {
1279596,
1286716,
1286721,
},
["Runa de Autoalivio"] = {
1287908,
},
["Runa de Caparazón contaminado por el Vacío"] = {
1287955,
},
["Runa de ecos"] = {
1303048,
1303071,
},
["Liadrin's Beam [DNT]"] = {
1279807,
},
["[DNT] One Health"] = {
1280900,
},
["Bendición de vigor"] = {
1286273,
},
["[DNT] Kill Self"] = {
1280959,
},
["Criticidad"] = {
1281178,
1281184,
1284702,
},
["Caída en picado relámpago"] = {
1281605,
},
["Punición virulenta"] = {
1281657,
},
["Poza abisal"] = {
1282004,
1282006,
1282008,
},
["La Fuente de la Oscuridad"] = {
1282027,
1282028,
},
["Hacia La Fuente de la Oscuridad"] = {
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
["Estallido floreciente"] = {
1282162,
},
["Núcleos del Vacío"] = {
1282246,
},
["Fisión Cósmica"] = {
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
["Desdén de guardián"] = {
1282750,
1282751,
},
["Detonación de la Luz"] = {
1282868,
},
["Fragmento de Luz fragmentado"] = {
1283379,
},
["Bloodsoaked FX"] = {
1284653,
},
["Prisma de eliminación"] = {
1284931,
},
["Matriz de eliminación"] = {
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
["Castigo divino"] = {
1285178,
1285186,
1285189,
1285376,
1318892,
1318936,
1318937,
1318939,
1318940,
1318941,
},
["Embozo negro"] = {
1285685,
},
["Medianoche perpetua"] = {
1285722,
1285723,
1287447,
},
["Corriente de exterminio"] = {
1285827,
},
["Recuerdos de Alleria"] = {
1286142,
1286143,
},
["[DNT] March of Time"] = {
1286615,
1286616,
},
["[DNT] Void Torch"] = {
1286633,
},
["Poder prestado del narrador"] = {
1286661,
},
["Runa de persistencia"] = {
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
["Snakeoid Brute Eating Animation [DNT]"] = {
1288940,
},
["Dar un mordisco"] = {
1290110,
},
["[DNT] Domanaar Boss - Escape"] = {
1291073,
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
["Vínculos cósmicos"] = {
1294041,
},
["Cuásar en espiral"] = {
1294750,
1294751,
},
["Arenas enjambradoras"] = {
1292992,
1292993,
},
["Vórtice de abducción"] = {
1293219,
1293220,
},
["Tromba devoradora"] = {
1293243,
},
["Emanación regenerativa"] = {
1293274,
1293280,
},
["Ola de choque galáctica"] = {
1294951,
},
["Grito resonante"] = {
1294861,
},
["Restaurar esencia"] = {
1295134,
1295164,
},
["Escudo masivo"] = {
1295136,
},
["Agitación galáctica"] = {
1295460,
},
["Residuo galáctico"] = {
1295465,
},
["Catalizador del Vacío"] = {
1295475,
1295477,
},
["Ataque hendiente"] = {
1295601,
},
["Bombardeo de nébula"] = {
1295645,
},
["[DNT] Holy Hands"] = {
1296077,
1296078,
1302369,
},
["[DNT] Holy Arcane Hands"] = {
1296079,
},
["Madera de Luz abrasadora"] = {
1296735,
},
["Estallido de Luz abrasadora"] = {
1296876,
1296979,
},
["Flecha radiante"] = {
1296960,
1300187,
},
["Dominación de materia oscura"] = {
1299498,
},
["Palabra de poder: escudo (Visión ambulante)"] = {
1300008,
},
["Edicto implacable"] = {
1300662,
},
["Salva de descargas de Luz"] = {
1301834,
},
["Radiancia divina"] = {
1303188,
},
["Tortollan Eating Fish [DNT]"] = {
1304482,
},
["Poder divino"] = {
1305230,
},
["La última Luz"] = {
1305425,
1305427,
},
["Expulsar la oscuridad"] = {
1305429,
},
["Vigor renovado"] = {
1306118,
},
["Poder divino: tormenta"] = {
1306159,
},
["Zancada del Vacío"] = {
1307163,
1307217,
},
["Aniquilación de Velovacío"] = {
1307283,
1307323,
},
["Acometida ferviente"] = {
1307540,
1312373,
},
["Himno de los inmortales"] = {
1307441,
1307523,
1307524,
},
["Fragmento de escudo de portador de la Luz"] = {
1309526,
1309682,
},
["Justicia de la Luz"] = {
1309766,
1309782,
},
["Hoja de fénix luminiscente"] = {
1310255,
1310258,
},
["Luz de Jan'alai"] = {
1312018,
},
["Hojas divinas"] = {
1312377,
1312379,
1312382,
},
["Gracia sagrada"] = {
1313377,
1313427,
1313430,
},
["Orador colérico"] = {
1317884,
},
["Tormenta Sagrada"] = {
1316510,
1316512,
},
["Pisotón divino"] = {
1316821,
},
["Ola de convicción"] = {
1316822,
1316823,
1316824,
1316854,
},
["Camino justo"] = {
1318019,
},
["Égida de los Caballeros de sangre"] = {
1318612,
},
["[DNT] Cleanse Beam"] = {
1318898,
},
["[DNT] Mask Cleansed"] = {
1318980,
},
["[DNT] Funny Death Touch"] = {
1321753,
},
["Runa de Masa crítica"] = {
1325335,
1325357,
1325402,
1325427,
1325431,
1325432,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
