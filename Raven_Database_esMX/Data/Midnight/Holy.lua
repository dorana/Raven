local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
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
262310,
299258,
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
266969,
458487,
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
429409,
1329430,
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
["Palabra Sagrada: Serenidad"] = {
2050,
222088,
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
["Toque de la muerte"] = {
292368,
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
311715,
413393,
},
["Detonar"] = {
360528,
363723,
},
["Cocina de Cocinitas"] = {
5174,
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
["Calor"] = {
441112,
441118,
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
305771,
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
["Despertar"] = {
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
["Destrozar"] = {
231016,
},
["Intelecto Arcano"] = {
367803,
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
},
["Golpe Sagrado"] = {
13953,
17143,
17284,
53643,
176616,
176676,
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
366848,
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
216384,
251657,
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
283634,
420102,
1229743,
1233869,
1285400,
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
},
["Palabra de poder: escudo 500"] = {
20706,
},
["Espíritu redentor"] = {
27827,
215769,
290114,
292055,
},
["Ayuda"] = {
111399,
111586,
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
1262755,
1262758,
1262760,
1262763,
1262766,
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
},
["Bendición de protección mejorada"] = {
23415,
},
["Nova sagrada"] = {
23455,
277741,
281265,
289640,
292449,
292450,
431077,
1257675,
},
["Heroísmo"] = {
23682,
37471,
432919,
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
["Agotamiento"] = {
369571,
369576,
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
["Excavar"] = {
1304972,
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
254279,
254380,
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
["Sello de orden"] = {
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
["Alma ligada"] = {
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
["Palabra Sagrada: Santificar"] = {
34861,
},
["Beneficio de Umbropantano"] = {
34871,
},
["Bendición de A'dal"] = {
175442,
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
["Salva de Descarga Sagrada"] = {
36743,
38838,
},
["Choque eléctrico"] = {
362317,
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
["Vínculo de salud"] = {
37382,
},
["Sanación"] = {
37455,
451773,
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
1258226,
},
["Renovación"] = {
37563,
},
["Flexibilidad"] = {
37565,
},
["Embate Sagrado"] = {
37572,
},
["Explosión de Caos"] = {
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
418257,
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
["Aura de Cólera"] = {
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
["Cosmetic - Ghost Visual Dummy(JZB)"] = {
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
1246948,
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
207946,
207947,
207948,
208039,
215795,
219016,
219088,
},
["Fuerza de luz"] = {
45480,
},
["Golpe sangriento"] = {
240939,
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
238519,
},
["Égida divina"] = {
47753,
},
["Rapto"] = {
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
["Disciplina de escudo"] = {
47755,
197045,
},
["Espíritu guardián"] = {
47788,
48153,
97983,
122845,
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
["Fuego recto"] = {
335481,
1227162,
1307443,
1307446,
1307447,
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
["Mirada abrasadora"] = {
410126,
410201,
},
["Bendición de Zim'Abwa"] = {
51265,
},
["Descarga de Caos"] = {
77069,
156975,
163308,
205121,
211571,
},
["Voluntad inquebrantable"] = {
182496,
182497,
182531,
373456,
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
},
["Martillo del honrado"] = {
66867,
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
["Voluntad de sobrevivir"] = {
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
["Colapso"] = {
363408,
364038,
366309,
366312,
},
["Mano de expiación"] = {
62124,
210487,
},
["Machaque cósmico"] = {
366689,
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
224098,
441470,
},
["Potenciado"] = {
365637,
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
},
["Símbolo de esperanza"] = {
64901,
265144,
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
["Oleada de luz"] = {
452339,
452340,
1251621,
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
["Martillo de la justicia"] = {
66903,
66904,
66905,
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
279873,
279874,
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
["Caminaviento"] = {
74243,
},
["Escudo de poder XL-1"] = {
74458,
},
["Corte Crepuscular"] = {
103362,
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
},
["Portal de Caos"] = {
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
["Golpe abrasador"] = {
435148,
435165,
456275,
},
["Golpe feroz"] = {
81460,
},
["Arcángel"] = {
81700,
197862,
},
["Contrición"] = {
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
["Tromba de luz"] = {
455906,
1271229,
1271233,
1271234,
},
["Explosión de Luz"] = {
85634,
1264696,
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
["Palabra Sagrada: Condena"] = {
88625,
200196,
200200,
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
236186,
},
["Bendición del ardor de lo Salvaje"] = {
89049,
89050,
},
["Bien armado"] = {
383257,
},
["Maldición del invocarrunas"] = {
89551,
},
["Rajadura rúnica"] = {
89554,
},
["Drenado de poder"] = {
362205,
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
["Caparazón endurecido"] = {
1279185,
1280163,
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
["Disparo"] = {
245328,
250390,
253332,
366406,
1248261,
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
["Corazón de fuego"] = {
408399,
408400,
408461,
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
241345,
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
["Salvaguardia"] = {
379021,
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
335986,
},
["Baluarte angélico"] = {
114214,
114216,
},
["Exaltación"] = {
373042,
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
["Súper venda"] = {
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
163570,
},
["Fuerza vital"] = {
274149,
278891,
},
["Tajo abrasador"] = {
1255335,
1257745,
},
["Tejido de luz"] = {
125487,
390992,
390993,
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
["Aguas de vida"] = {
128292,
},
["Surging Light Visual"] = {
129392,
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
["Aura de dominación"] = {
133629,
},
["¡Fatalidad!"] = {
219642,
226243,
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
["Cólera de la Luz"] = {
134768,
373178,
},
["Inspiración del Teniente"] = {
136542,
},
["Tromba cósmica"] = {
1263393,
1263632,
},
["Siendo devorado"] = {
136946,
},
["Ráfaga de luz"] = {
194445,
427601,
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
["Golpe cósmico"] = {
364902,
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
224943,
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
["Favor de Exurotus"] = {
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
["Gloria de Naaru"] = {
147414,
147428,
147432,
147443,
147504,
},
["Destruyendo"] = {
1246720,
},
["Mod Damage Done 100%"] = {
147617,
},
["Pilar de luz"] = {
1258597,
1273074,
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
["Heal"] = {
235092,
},
["Carga de elekk"] = {
1249130,
},
["Poderío de Naaru"] = {
149694,
},
["Benevolencia de Naaru"] = {
149736,
},
["Martillo del árbitro"] = {
149962,
154218,
},
["Crear Sello de Karabor"] = {
150318,
},
["Salva caótica"] = {
150441,
},
["Bendición de reyes poderosos"] = {
150629,
},
["Abrumado"] = {
429099,
451896,
},
["Escudo de luz"] = {
192018,
228162,
249711,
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
["Magnavacío"] = {
152752,
},
["Golpe santificado"] = {
152954,
163559,
165064,
165065,
},
["Los últimos ritos"] = {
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
["Rayo de luz"] = {
179147,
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
["Biosporas"] = {
154611,
},
["Segar"] = {
1223840,
1225823,
1226019,
1261679,
},
["Invocar Redención"] = {
250859,
},
["Avivar la llama"] = {
444609,
444610,
444611,
444612,
460838,
460871,
460872,
},
["Estrella de la oscuridad"] = {
1225452,
},
["Ráfaga necrótica"] = {
349861,
},
["Señal de la Fe"] = {
156910,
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
["Martillo del Árbitro"] = {
157796,
157797,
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
["Con escudo"] = {
369019,
412132,
434394,
},
["Entropía"] = {
1261684,
},
["Divine Star area trigger test"] = {
159263,
},
["Rayo del Vacío"] = {
1213649,
1214595,
1242157,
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
["Furia intrépida"] = {
160538,
},
["Abrazo de la esperanza"] = {
160580,
160583,
},
["Juicio de esperanza"] = {
160584,
},
["Laser Aeluun"] = {
160699,
},
["Vulnerabilidad"] = {
383891,
},
["Palabra divina: Barrera"] = {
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
["Palabra divina: Efecto de barrera"] = {
161217,
},
["Inmunidad ogra"] = {
161417,
},
["Recompensa a ciegas"] = {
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
["Juicio del carcelero"] = {
162056,
},
["Poder geoda"] = {
162560,
},
["Cancelar"] = {
215606,
232606,
},
["Transcender"] = {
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
["Resolución llameante"] = {
166831,
},
["Demonio interno"] = {
390137,
},
["Renovar de Pozo de Luz"] = {
166879,
},
["Reunión de la Luz"] = {
166933,
166939,
168035,
},
["Passive Uber DoT"] = {
167347,
},
["Hender"] = {
1235554,
},
["Aliento solar"] = {
1242138,
},
["Entrega"] = {
399291,
441163,
441164,
},
["Bendición de los Naaru"] = {
169365,
},
["Devorar esencia"] = {
367428,
},
["Sometido"] = {
169601,
},
["Agarre justiciero"] = {
169754,
},
["Caja de música de Kowalski"] = {
170410,
},
["Espíritu de venganza"] = {
185304,
},
["Vientos furiosos"] = {
221204,
},
["Rayo de escudo divino"] = {
172755,
},
["Lanza bengala periódicamente"] = {
172896,
},
["Juicio"] = {
173313,
247676,
247677,
284449,
343724,
392885,
},
["Radiancia Sagrada"] = {
173379,
215433,
},
["Súplica divina"] = {
173521,
415246,
},
["Zona de neutralización"] = {
359410,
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
["Expiación"] = {
175366,
},
["Estandarte de batalla inspirador"] = {
176252,
176303,
},
["Ira demoníaca"] = {
474197,
},
["Rompedor de voluntad"] = {
227672,
},
["Toque de los Naaru"] = {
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
["Gotas del cielo"] = {
176675,
176677,
176680,
},
["Escudo de los Naaru"] = {
176679,
},
["Energía vital"] = {
176783,
},
["Energía rejuvenecedora"] = {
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
["Bandera de victoria de la Alianza"] = {
176895,
},
["Bandera de victoria de la Horda"] = {
176896,
},
["Selección de bandera de provocar de la Alianza"] = {
177197,
},
["Selección de bandera de provocar de la Horda"] = {
177198,
},
["Selección de bandera de provocar de Señor de la Guerra"] = {
177199,
},
["Almas destrozadas"] = {
1227619,
},
["Onda de luz"] = {
179112,
179113,
283617,
283619,
},
["Giro con guja"] = {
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
["Infusión templaria"] = {
179586,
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
["Luz guía"] = {
181197,
293726,
293727,
1248423,
},
["Fuerza honrada"] = {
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
["Desconcertar"] = {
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
["Maldito"] = {
1283470,
1283474,
},
["Llamada de la Legión"] = {
1237707,
1249771,
},
["Corrupción de Gul'dan"] = {
182537,
},
["Desaparición periódica de objetos del juego"] = {
182641,
469130,
470622,
},
["Consumir magia"] = {
1277738,
1295135,
},
["Efecto de desaparición de objetos del juego"] = {
182669,
402892,
470621,
},
["Iluminar"] = {
431423,
},
["Mano de impedimento"] = {
183218,
},
["Efecto de prototipo de Consagración"] = {
183255,
},
["Inspiración divina"] = {
183262,
432964,
},
["Auras piadosas"] = {
210291,
},
["Bendición del amanecer"] = {
210372,
210380,
210383,
1266116,
},
["Mod de daño infligido -25%"] = {
183467,
},
["Rezo divino"] = {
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
["Espada del caos"] = {
184236,
},
["Cuchilla de justicia"] = {
184575,
327981,
357786,
404358,
},
["Luz deshonrada"] = {
184629,
},
["Espada justa"] = {
251628,
},
["Bendición del salvador"] = {
185101,
},
["Enfoque de venganza"] = {
185102,
},
["Erupción volátil"] = {
286907,
},
["Sanación de piedad"] = {
185207,
},
["Copia visual de arma artefacto"] = {
185402,
},
["Tributo del Guía"] = {
185576,
},
["Indulto del Vengador"] = {
185676,
},
["Represalia del orador"] = {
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
["Sentencia de Crematoria"] = {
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
["Abraza la Luz"] = {
423664,
423665,
423682,
425011,
425014,
},
["Sentencia de Eyir"] = {
186973,
},
["Aura de purificación"] = {
239814,
},
["Caos abrumador"] = {
187204,
},
["Luz desde el cielo"] = {
187268,
},
["Lazo de luz"] = {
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
["Explosión"] = {
233015,
360176,
360177,
366566,
},
["NLC Fight Pacing Tester"] = {
187712,
},
["Llama caótica"] = {
187741,
187773,
},
["Acometida vil"] = {
192611,
223107,
290323,
290332,
394564,
418625,
1223076,
},
["Quebrantador de voluntades"] = {
1264367,
},
["Premonición"] = {
188779,
428924,
443056,
450796,
},
["Interrumpiendo"] = {
291253,
},
["Tortura"] = {
1283029,
},
["Protocolo: control de masas"] = {
189595,
189596,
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
["Explosión de luz"] = {
191508,
228216,
235877,
358410,
},
["Potenciación mística: sagrada"] = {
191924,
192152,
},
["Potenciación mística: trueno"] = {
192008,
},
["Lanza de luz"] = {
192017,
198058,
198060,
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
["Tormenta de sanación"] = {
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
["Cambio de luz de los naaru"] = {
193757,
},
["Bendición del Gran Padre"] = {
193837,
},
["Golpe de Caos"] = {
222031,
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
["Fragmentar"] = {
362056,
},
["Lanza de Eyir"] = {
194444,
194454,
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
["Restitución"] = {
211319,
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
["Matriz de defensa forjada con luz"] = {
195799,
195807,
195811,
195824,
},
["Retroalimentación"] = {
198412,
},
["Protocolo de supresión"] = {
245276,
},
["Purificar alma"] = {
196166,
},
["Limpiar alma "] = {
196257,
},
["Descarga demoníaca"] = {
196300,
},
["Milagro divino"] = {
196409,
},
["Luz en la oscuridad"] = {
471668,
},
["Concéntrate en la Luz"] = {
210979,
210980,
},
["Renovar purificado"] = {
196488,
},
["Renovar la fe"] = {
196532,
},
["Salva a los caídos"] = {
196548,
196551,
},
["Falla dimensional"] = {
196586,
1280868,
},
["Fe renovada"] = {
341997,
458650,
},
["Imagen divina"] = {
392990,
405963,
409387,
409395,
},
["Erupción de luz"] = {
196812,
220285,
},
["Luz bendita"] = {
196813,
},
["Luz pacífica"] = {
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
["Protección del guardián"] = {
347958,
},
["Esperanza renovada"] = {
1249220,
},
["Fuerza del alma"] = {
197470,
197548,
},
["Valor de vengador"] = {
197561,
290495,
},
["Tiempo prestado"] = {
221723,
},
["Compartir en la Luz"] = {
210027,
},
["Luces brillantes"] = {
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
["Pecados de las mayorías"] = {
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
227781,
227782,
},
["Invisibilidad en masa"] = {
327872,
},
["Unión de honor"] = {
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
["Ráfaga vil"] = {
1253497,
},
["Avance de Valkyra"] = {
199033,
199034,
241840,
358411,
358412,
358423,
},
["Purifica a los débiles"] = {
199360,
199427,
228473,
},
["Ritual sagrado"] = {
199423,
},
["Luminiscencia"] = {
199435,
355575,
},
["Luz vengativa"] = {
199443,
},
["Último sacrificio"] = {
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
["Llamar ancestro"] = {
199741,
200969,
},
["Poderío del ancestro"] = {
199747,
},
["Bala de cañón vil"] = {
200009,
203701,
234527,
234546,
},
["Señal de virtud"] = {
200025,
},
["Prueba"] = {
235657,
},
["Rastro de luz"] = {
234946,
},
["Apoteosis"] = {
200183,
},
["Protección de la Luz"] = {
220073,
220103,
220108,
},
["Poder de la Mano de plata"] = {
200656,
200657,
},
["Segundo amanecer"] = {
431474,
456766,
},
["Espada llameante"] = {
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
["Lanza de Luz"] = {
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
["Sentencia divina"] = {
271581,
448515,
},
["Demonicidio"] = {
201405,
},
["Mirada del vacío"] = {
201410,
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
["Garrote de luz"] = {
201645,
},
["Cielo"] = {
280528,
281433,
},
["Cólera Sagrada <NYI>"] = {
202275,
},
["Bengala estelar"] = {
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
["Agarre vital de Faol"] = {
202982,
},
["Fuegos de justicia"] = {
203316,
209785,
},
["Púa vil"] = {
1242909,
1242997,
1250630,
},
["Bendición de salvación"] = {
204013,
},
["Bendición de hechizos conjurados"] = {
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
419876,
},
["Terreno consagrado"] = {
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
["Égida de luz"] = {
204150,
204335,
241186,
358934,
},
["Elimina a los malvados"] = {
204197,
204213,
451738,
451740,
1250218,
1307439,
1307452,
},
["Fuerza brillante"] = {
204263,
},
["Lanzamiento de IA"] = {
216206,
216219,
216222,
234122,
236735,
236736,
236738,
},
["Bendición de Serafín"] = {
205069,
},
["Despertar de las cenizas"] = {
205273,
205290,
218001,
255937,
255941,
405345,
405350,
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
["Rajar de alma vil"] = {
205646,
},
["Llama vil"] = {
403273,
},
["Lluvia de lo alto"] = {
206959,
},
["Al'maiesh, la cuerda de la esperanza"] = {
211440,
211442,
211443,
},
["PH - Denounce Increases Damage"] = {
207359,
207367,
},
["Protección ancestral"] = {
207498,
},
["Guardia de Uther"] = {
207559,
},
["Ilterendi, la joya de la corona de Lunargenta"] = {
207589,
},
["Objeto inmoral"] = {
207603,
},
["Don de la Val'kyr dorada"] = {
393879,
},
["Susurro de los Nathrezim"] = {
207635,
},
["PH - Radiance Heals More and Applies Full Duration Atonement"] = {
207898,
},
["Llamas de la represalia"] = {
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
["Invocar a la Val'kyr"] = {
209364,
},
["Baluarte de orden"] = {
209388,
387740,
453043,
},
["Agente de Tyr"] = {
209478,
378286,
420426,
},
["Luz de los titanes"] = {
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
["Bendición del santuario"] = {
210256,
},
["Embate de la Luz"] = {
212629,
},
["Bufas de piedra obsidiana"] = {
210999,
},
["Luz reconfortante"] = {
211080,
},
["Restitución de Arzobispo Benedictus"] = {
211336,
},
["Haz de estabilización"] = {
452989,
},
["Mirada justiciera"] = {
243573,
},
["Hojas de caos"] = {
211796,
211797,
},
["Garras vapuleadoras"] = {
256619,
},
["Cremación"] = {
1303163,
},
["PH - Barrier Lasts Longer and Applies Atonement"] = {
212486,
},
["Misil sagrado"] = {
212548,
},
["Anular resurrección"] = {
213094,
317433,
},
["Mirada de Sentencia"] = {
213221,
213222,
314647,
314656,
317595,
},
["Zona de la verdad"] = {
213236,
213237,
},
["Explosión extensa"] = {
360172,
},
["Resguardo Sagrado"] = {
213610,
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
["PH - Beacons Get Full Mastery Lightbringer Benefit"] = {
214135,
},
["Imperio de la ley"] = {
214202,
},
["Trinidad"] = {
290793,
},
["Cosmético de Lanzamiento Sagrado"] = {
214252,
},
["Inspiración de Dejahna"] = {
214637,
},
["Abrazo de Phyrix"] = {
214694,
214705,
234693,
},
["Vigilia del centinela"] = {
215435,
215448,
},
["Encantamiento sagrado"] = {
215598,
215601,
},
["Escudo de virtud"] = {
217824,
},
["Venganza de Justicar"] = {
215661,
408394,
},
["Succionando"] = {
455471,
},
["Barrera sagrada"] = {
260585,
279035,
427468,
427474,
},
["Iniciando marcador de área (H)"] = {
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
["Poder de Cristal"] = {
216252,
},
["Cruzado vengador"] = {
216331,
216371,
281465,
},
["Runa purificada"] = {
216403,
251665,
},
["Mano de Sentencia"] = {
216444,
},
["Remanente de luz"] = {
216837,
},
["Deber sacro"] = {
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
["Sentencia mayor"] = {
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
["¡¡¡¡¡FATALIDAAAAAAAAAAAAAAD!!!!!"] = {
219649,
},
["Tajo de Luz"] = {
220283,
},
["Descarga cargada"] = {
368294,
},
["Bendición del Alto vindicador"] = {
220785,
},
["Velen sostiene el Corazón de la Luz"] = {
221152,
},
["Desparramo"] = {
286894,
},
["Semilla del caos"] = {
221317,
221326,
221336,
221337,
221382,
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
["Mirada de la sentencia"] = {
221743,
221745,
221747,
},
["El regalo del Profeta"] = {
222014,
222137,
},
["Atado al cielo"] = {
222057,
222058,
},
["Expulsar"] = {
362316,
403309,
403371,
},
["Vindicatividad"] = {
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
["Palabra de poder: Aegis"] = {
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
["Triunfo de la luz"] = {
222992,
},
["Sobrecargado con luz"] = {
223166,
},
["Ofrecimiento de fe"] = {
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
["Murkmouth sostiene el Corazón de la Luz"] = {
223942,
},
["Vitriolo liberado"] = {
223957,
},
["Luz de vela"] = {
424721,
435270,
},
["Colisión estelar"] = {
1226879,
},
["Sentencia expedita"] = {
224704,
},
["Radiancia de Luz"] = {
224874,
},
["Luminosidad abrumadora"] = {
224882,
},
["El poder de Trol'kalar"] = {
224886,
},
["La voluntad de la Legión"] = {
224944,
},
["Égidajalmur, los guardabrazos de admiración"] = {
225056,
},
["La marcha del Alto Señor"] = {
225455,
},
["Manifestación"] = {
1286140,
1286141,
1286219,
1286642,
},
["Arrepentimiento masivo"] = {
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
["Vinculado a la luz"] = {
227656,
227822,
228900,
},
["Terreno sagrado"] = {
227789,
227793,
227848,
},
["Baluarte sagrado"] = {
227817,
253072,
432459,
432496,
432607,
432800,
},
["Venda bendita"] = {
227820,
228760,
259484,
},
["Guardarropa"] = {
227832,
227851,
},
["Monedas del cielo"] = {
228001,
},
["Guardián de la Reina olvidada"] = {
228048,
228049,
},
["Luz preservadora"] = {
228223,
},
["Carga volátil"] = {
368959,
368960,
},
["Movimiento de Caballo"] = {
229563,
},
["Movimiento de alfil"] = {
229545,
},
["Medianoche"] = {
1242486,
1250088,
1250094,
1266382,
1266622,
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
["Luz sagrada"] = {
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
["Descarga de caos"] = {
235951,
},
["Punición radiante"] = {
231350,
231355,
},
["Eco de resplandor"] = {
231357,
},
["Poder del señor supremo"] = {
231372,
},
["Retribución divina"] = {
231383,
},
["Rayo divino"] = {
231385,
},
["Golpe castigador"] = {
231535,
},
["Espada divina"] = {
231547,
251605,
},
["Torre de radiancia"] = {
231642,
},
["Embate radiante"] = {
231667,
},
["Sentencia del Alto señor"] = {
383921,
},
["Espada de cólera"] = {
231832,
},
["El arte de la guerra"] = {
267344,
317912,
406064,
406086,
1299636,
},
["Explosión arcana"] = {
378314,
},
["Poder fenomenal"] = {
361364,
},
["Bombardeo de fuego vil"] = {
232898,
233743,
233751,
},
["Fuego sagrado"] = {
242194,
290099,
291351,
318159,
1255187,
1309094,
},
["Destello de luz"] = {
234319,
460918,
},
["Resguardo sagrado"] = {
233473,
234682,
240521,
},
["El regalo del profeta"] = {
233796,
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
["Infusión de luz"] = {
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
["Fisura sagrada"] = {
234408,
},
["Motivos ocultos de Rammal"] = {
234711,
},
["Aliento moribundo de Maraad"] = {
234862,
340459,
388018,
388019,
},
["Ira de los creadores"] = {
234891,
234896,
234917,
},
["Baluarte titánico"] = {
235028,
},
["Energías sombrías"] = {
235091,
},
["Dispel Magic"] = {
235101,
},
["Inestabilidad en masa"] = {
235267,
243266,
},
["Remanente de esperanza"] = {
235293,
241604,
},
["El Prisionero de la Legión"] = {
235305,
247174,
},
["Prisma"] = {
235460,
235461,
235462,
235473,
235474,
235475,
},
["Robar Égida - JR - Final"] = {
235472,
},
["Erupción lumínica"] = {
235510,
235511,
235512,
235518,
235520,
464047,
},
["Potenciamiento titánico"] = {
384999,
},
["Gracia del Creador"] = {
235534,
},
["Martillo de la creación"] = {
235569,
},
["Visión del futuro de Velen"] = {
235967,
},
["Cenizas al polvo"] = {
383300,
},
["Lecciones sobre lo espaciotemporal"] = {
236176,
},
["Avatar de Eyir"] = {
236390,
},
["Égida drenada"] = {
236424,
},
["Grilletes de los Illidari"] = {
236559,
},
["Senda de Eyir"] = {
236834,
236835,
236836,
237094,
},
["Lanza sinuosa"] = {
238449,
238450,
},
["Alivio ancestral"] = {
236982,
},
["Retorno"] = {
237722,
248812,
},
["Ira del rabioso"] = {
237947,
},
["Remanencia de luz"] = {
237994,
238028,
},
["Ecos de luz"] = {
238035,
238037,
238041,
238311,
},
["Sentencia justiciera"] = {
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
["Explosión de fragmento"] = {
239069,
},
["Saltos hozen"] = {
242670,
},
["Fragmentación espontánea"] = {
239153,
239158,
241697,
},
["Desterrar Pesadillas"] = {
239334,
},
["Tocado por la luz"] = {
239408,
},
["Esencia redimida"] = {
239757,
},
["Triaje"] = {
240137,
},
["Smite"] = {
240159,
},
["Holy Fire"] = {
240160,
},
["Flash Heal"] = {
240163,
},
["Renew"] = {
240164,
},
["Purify"] = {
240166,
},
["Prayer of Healing"] = {
240167,
},
["Teleporter Activation Sequence"] = {
240708,
},
["Mephistroth - Disolver"] = {
243384,
},
["Zona de destrucción del Sentinax"] = {
240865,
},
["Colisión de la Luz"] = {
240890,
},
["Orbe de vuelo de Velen"] = {
241078,
},
["Barrera luminiscente"] = {
241374,
241379,
},
["Matriz de reconstitución"] = {
241468,
241469,
},
["Explosión sagrada"] = {
241470,
448150,
},
["Protocolo de sedación de sueño"] = {
241845,
},
["Luz flagelante"] = {
242185,
250340,
},
["Protección del Vengador"] = {
242265,
},
["Escisión abrasadora"] = {
242358,
},
["Golpe sagrado"] = {
242615,
259557,
1250733,
1252606,
1295036,
},
["Gracia de los creadores"] = {
242617,
},
["Lucubraciones fructíferas"] = {
242623,
},
["Llamarada sagrada"] = {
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
["Palabra sagrada: Serenidad"] = {
243272,
265173,
267570,
290111,
},
["Palabra sagrada: Santificar"] = {
243283,
265177,
},
["Bendición de Karabor"] = {
244386,
},
["Luz perforadora"] = {
244739,
254302,
278237,
},
["Haz de Vacío"] = {
304216,
},
["Zambullida de fuego solar"] = {
251219,
},
["Bombardeo sagrado"] = {
245336,
},
["Prayer of Healing (Sarah's Precast Missile Test)"] = {
245438,
245448,
},
["Prayer of Mending"] = {
245451,
245452,
245453,
},
["Ira del Vacío"] = {
1242956,
},
["Residuo oscuro"] = {
1233105,
},
["Power Word: Radiance (Sarah's Precast Missile Test)"] = {
246097,
},
["Tromba sagrada"] = {
246213,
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
["Holy Word: Chastise"] = {
247587,
},
["Elixir sangreluz"] = {
252258,
},
["Aura del juicio"] = {
247675,
},
["Grilletes de fe"] = {
247702,
247730,
},
["Éter persistente"] = {
247788,
},
["Estallido de sentencia"] = {
248291,
248292,
249981,
249993,
250433,
250889,
},
["Barrido filoso"] = {
248606,
},
["Camuflaje del Vindicaar"] = {
248778,
248820,
},
["Acometida de cruzado"] = {
248803,
},
["Cólera sagrada"] = {
343154,
},
["Pozo sagrado"] = {
249676,
249677,
250707,
},
["Escudo de luz potenciado"] = {
249715,
},
["Reprensión sagrada"] = {
249896,
249901,
249903,
250702,
},
["Arma sagrada"] = {
432472,
432502,
432616,
432757,
441590,
},
["Carga de bolsón templeluz"] = {
250176,
},
["Coraza refractaria"] = {
252207,
252208,
},
["Salto del cruzado"] = {
250434,
251484,
251485,
251691,
},
["Estallido de ánima"] = {
1297432,
1297433,
},
["Robo de vida del Vacío"] = {
250767,
},
["Palabra de L'ura"] = {
250781,
},
["Oleada del Vacío"] = {
1246160,
},
["Flama purificadora"] = {
250823,
251509,
251510,
251699,
251700,
254651,
254652,
269921,
},
["Cobijo de la Luz"] = {
414397,
414399,
416806,
},
["Orbe del Vacío"] = {
1236786,
},
["Furia de la Gran catedrática"] = {
251075,
251103,
251111,
},
["Escudo justiciero"] = {
251134,
},
["Espada del Alto exarca"] = {
251150,
268742,
268753,
343088,
},
["Acometida sagrada"] = {
251522,
},
["Puño divino"] = {
251532,
269919,
},
["Descarga tétrica"] = {
251601,
},
["Impulso divino"] = {
251631,
},
["Radiancia de la Luz"] = {
251644,
},
["Favor ancestral"] = {
251728,
},
["Fuego purificador"] = {
346959,
346960,
},
["Armas de acero"] = {
252214,
},
["Ráfaga radiante"] = {
331845,
},
["Égida de la Luz"] = {
252725,
},
["Égida ígnea"] = {
252727,
},
["Colapso oscuro"] = {
1281123,
1281131,
1281194,
},
["Luminiscente"] = {
252799,
252801,
},
["Halo de Luz"] = {
252844,
252850,
252854,
},
["Puño del Vindicador"] = {
252885,
},
["Lluvia del Vacío"] = {
1253304,
1256301,
1256302,
1256322,
},
["Al resguardo de la Luz"] = {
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
["Embate descomunal"] = {
365870,
},
["Manto de Bwonsamdi"] = {
253544,
253548,
},
["Oleada vengadora"] = {
254032,
254034,
254035,
254038,
},
["Pergamino de carga sagrada"] = {
254039,
254040,
},
["Bendición de la Protectora"] = {
254042,
254097,
},
["Disrupción de carga sagrada"] = {
254051,
},
["Defensas del perímetro"] = {
254327,
254331,
254494,
},
["Pureza de Luz"] = {
254332,
},
["Venda bendita superior"] = {
254534,
},
["Nova descompuesta"] = {
254719,
},
["Carga descompuesta"] = {
254725,
},
["Vindicar"] = {
254738,
},
["Liberar a Tor'paantos"] = {
255085,
},
["Punición sagrada"] = {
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
["Spirit of Redemption"] = {
255274,
},
["Guardian Spirit"] = {
255312,
},
["Holy Word: Sanctify"] = {
255352,
},
["Holy Word: Serenity"] = {
255354,
},
["Expulsión"] = {
362173,
},
["Sagrada providencia"] = {
255651,
},
["Juicio de la Luz"] = {
256896,
},
["Tromba de almas"] = {
1277099,
1280307,
1292384,
1292391,
},
["Armaduras de acero"] = {
256454,
},
["Orden de Norgannon"] = {
256836,
},
["Aimed Sjot"] = {
257311,
257312,
},
["Azote divino de Norgannon"] = {
257532,
},
["Terreno cargado"] = {
368476,
368715,
},
["Defensas templadas"] = {
258387,
},
["Supersanación"] = {
258644,
},
["Dummy Ping"] = {
263451,
},
["Destrucción de esencia"] = {
258860,
1245759,
},
["Zancavacío astromaldito"] = {
1272855,
},
["Faro del abismo"] = {
264868,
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
["Forja de Luz"] = {
259930,
},
["Regresar"] = {
366150,
369500,
},
["Golpes fulgurantes"] = {
261216,
261218,
},
["Descarga de plata"] = {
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
["Eliminar"] = {
365298,
},
["Cegado por la luz"] = {
262250,
},
["Purgar corrupción"] = {
269406,
},
["Canalización de Sanar espíritu - Costa Bullente"] = {
262582,
},
["Escudo de cruzado"] = {
262617,
},
["Punición mejorada"] = {
262861,
},
["Trofeo más preciado: Invocar a Cebo"] = {
278522,
},
["Bendición de las profundidades"] = {
303187,
303189,
},
["Medidas desesperadas"] = {
300088,
458718,
},
["Cuchilla pulida con azerita"] = {
263919,
},
["Protección resonante"] = {
339324,
387804,
},
["Reubicar"] = {
417944,
418020,
},
["La bendición de Kimbul"] = {
264189,
},
["Justicia indiscriminada"] = {
264687,
},
["Bálsamo de sanación del M.I.D.A.S.-V"] = {
264754,
},
["Oración a los loa: Barrera"] = {
287465,
},
["Palabra sagrada: Salvación"] = {
265202,
},
["Oración a los loa: Regeneración"] = {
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
["Faro olvidado"] = {
266249,
},
["Infusión: entereza"] = {
266490,
},
["Infusión: sabiduría"] = {
266496,
},
["Machaque descomunal"] = {
1230144,
1231195,
1242095,
1242097,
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
["Choque sagrado"] = {
267782,
271992,
272906,
289941,
295680,
451906,
458211,
},
["Sanaheridas"] = {
269085,
},
["Alivio concentrado"] = {
272260,
},
["Salvador"] = {
269108,
441149,
},
["Calma vigorizante"] = {
272276,
272428,
272436,
},
["Portentos benditos"] = {
271843,
280052,
},
["Supresión de azerita"] = {
268345,
},
["NOT USED"] = {
423037,
},
["Martillo espiritual"] = {
268825,
},
["Entrégate al Vacío"] = {
1261423,
1261442,
},
["Descarga sagrada"] = {
269312,
331811,
337085,
441392,
1263892,
1297824,
},
["Purga corrompida"] = {
269418,
},
["Tótem de burbujas"] = {
270195,
},
["Cristalux"] = {
270387,
270390,
297224,
},
["Efusión de azerita"] = {
270513,
},
["Tromba de azerita"] = {
270515,
271707,
271933,
271934,
},
["Invocar carnero umbriforja"] = {
270562,
},
["Invocar carnero lumiforja"] = {
270564,
},
["Barrera luminosa"] = {
271466,
},
["Luz sacra"] = {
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
["Luz perseverante"] = {
272072,
},
["Fragmento de existencia"] = {
272467,
272480,
272487,
},
["Ruina inminente"] = {
364348,
387158,
},
["Momento de reposo"] = {
272776,
},
["Destello impregnado"] = {
272782,
272783,
},
["Fuerza vengativa"] = {
272903,
272904,
},
["Baluarte de luz"] = {
272979,
},
["Aliento del mártir"] = {
273035,
},
["Salto bendito"] = {
273173,
},
["Consagración bendita"] = {
273178,
},
["Rajadura bendita"] = {
273181,
273182,
},
["Bienestar e infortunio"] = {
273308,
390787,
},
["Bienestar"] = {
273310,
},
["Infortunio"] = {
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
["Divinidad intrépida"] = {
273555,
},
["Salva de fuego sagrado"] = {
273616,
},
["Fragmento de energía"] = {
274153,
278894,
},
["Protector robusto"] = {
274388,
274391,
274395,
},
["Nova del Vacío"] = {
1234195,
},
["Revelaciones divinas"] = {
275466,
275468,
275469,
387808,
387810,
387812,
},
["Luz interna"] = {
275481,
275483,
355897,
386553,
386556,
386568,
451894,
},
["Restablecer matriz energética"] = {
275492,
},
["Profundidad de las sombras"] = {
275542,
},
["Reiniciar salvaguardas"] = {
275913,
},
["Restablecer Motor de reoriginación"] = {
275914,
},
["Templar's Verdict - DO NOT USE"] = {
276033,
},
["Sacrotormenta"] = {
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
["Pisotón tembloroso"] = {
365961,
},
["Incandescencia radiante"] = {
278138,
278142,
278145,
278147,
},
["Defensa prudente"] = {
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
["Alba incipiente"] = {
279406,
387879,
},
["Escudo planeador"] = {
278951,
278954,
},
["Vanguardia inspiradora"] = {
279387,
279397,
393019,
393020,
},
["Inquisidor incansable"] = {
279201,
279204,
337315,
383388,
383389,
},
["Homilía despectiva"] = {
278904,
313267,
},
["Luminiscencia duradera"] = {
279245,
390685,
},
["Llama sagrada"] = {
279434,
451604,
451605,
451606,
},
["Sangre borboteante"] = {
278783,
},
["[DNT] Kill Credit"] = {
1225566,
},
["Rostro deslumbrante"] = {
279462,
},
["Rayo de Prometeo"] = {
279870,
279871,
279932,
},
["Llovizna de luz"] = {
279872,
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
["Estrella de hierro kor'kron"] = {
280075,
},
["Oleada sagrada"] = {
280462,
},
["Visión en el tiempo"] = {
280641,
},
["Carga de azerita"] = {
283371,
},
["Mazo divino"] = {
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
["Tónico maravilloso de Miriam"] = {
282368,
},
["CK Test Heartbeat Buff"] = {
282510,
},
["Arrojar grog"] = {
283138,
},
["Fuerza de los Nacetumbas"] = {
283140,
},
["Sable sagrado"] = {
283572,
283573,
},
["Martillo de justicia"] = {
283618,
361625,
389270,
1219295,
},
["Ráfaga divina"] = {
283626,
},
["Fe cegadora"] = {
283650,
283651,
},
["Sello de rectitud"] = {
283682,
343110,
343111,
},
["Sello de pureza"] = {
283686,
},
["Sello de amparo"] = {
283709,
283780,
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
["Liberar sello"] = {
283955,
},
["Sello de reprensión"] = {
284469,
},
["Sentencia: Expiación"] = {
284474,
},
["Ola de reprensión"] = {
284488,
},
["Aura of Krag'wa"] = {
284647,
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
["Ilumina el camino"] = {
452895,
452903,
452905,
},
["Vitalidad renovadora"] = {
285966,
},
["Decreto de la Luz"] = {
286232,
},
["Escudo del Vacío"] = {
443254,
},
["Imprecación de Gladiador"] = {
363715,
},
["Poder empíreo"] = {
286393,
326733,
},
["Ira de la Luz"] = {
286447,
286740,
415732,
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
["Catarata resonante"] = {
286862,
},
["Escudo resonante"] = {
286900,
},
["Contragolpe resonante"] = {
286901,
},
["Freno volátil"] = {
286911,
},
["Fisura congelada"] = {
287084,
},
["Resplandor de Luz"] = {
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
["Fin inevitable"] = {
1261409,
},
["Promesa de liberación"] = {
287337,
287340,
},
["Revelación repentina"] = {
287356,
287360,
},
["Renovación angelical"] = {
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
["Talismán ankh antiguo"] = {
287775,
},
["Reprensión final"] = {
355718,
355772,
},
["Meteoro de caos"] = {
288081,
288082,
},
["Esquirlas glaciales"] = {
288324,
},
["Aura de resistencia a las sombras"] = {
288477,
288509,
295668,
295669,
},
["Propagar"] = {
289170,
},
["Bloqueo lumínico"] = {
290107,
},
["Palabra sagrada: Condena"] = {
290110,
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
["Iluminación"] = {
387993,
},
["Consejo de los ancestros"] = {
305140,
},
["Abrazo de Akunda"] = {
292474,
},
["Líquido de limpieza"] = {
292507,
},
["Campo nulificador"] = {
292693,
292695,
292719,
303141,
304374,
},
["Tromba energética"] = {
368076,
368077,
},
["Invocación de la Protectora"] = {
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
["Toque de la eternidad"] = {
295047,
},
["Nube de phantasma"] = {
295085,
},
["Tromba abrumadora"] = {
295144,
295159,
},
["Pacto eterno"] = {
295199,
},
["Aura de piedad"] = {
295655,
},
["Señal de fe"] = {
295722,
},
["Explosivo de azerita"] = {
295867,
},
["Eco de Azeroth"] = {
295980,
},
["Arremetida del conquistador"] = {
296033,
},
["Arconte de justicia"] = {
296034,
},
["Invocar armamentos"] = {
296035,
},
["Barrida vencedora"] = {
296040,
},
["Cimientos de la justicia"] = {
296053,
},
["Alas de justicia"] = {
296079,
},
["Barrida revitalizante"] = {
296082,
},
["Resonancia: Perseverancia de la Judicar"] = {
296092,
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
["Lanza vengativa"] = {
296151,
},
["Resonancia: Voluntad del Imperator"] = {
296152,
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
["Lanza de alma"] = {
296170,
},
["Arremetida de fuego"] = {
296177,
},
["Carga esquiva"] = {
296179,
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
["Resonancia: Versatilidad del Arconte"] = {
296277,
},
["Arconte infinita"] = {
296280,
},
["Arconte abrasador"] = {
296282,
},
["Arconte durable"] = {
296284,
},
["Arconte furiosa"] = {
296288,
},
["Resonancia: Vuelo del Arconte"] = {
296290,
},
["Abrazo de la justicia"] = {
296291,
},
["Resonancia: Paso devastador"] = {
296683,
},
["Juicio ígneo"] = {
296684,
},
["Conflagración sagrada"] = {
296702,
},
["Supera tus límites"] = {
296755,
},
["Furia del Rey del Sol"] = {
296778,
321866,
},
["Llamar"] = {
299094,
302141,
303797,
303799,
342187,
343423,
1261697,
1261702,
},
["Tromba crepuscular"] = {
1281579,
},
["Renovar Pozo de Luz"] = {
302500,
},
["Aura del sol"] = {
302721,
317445,
},
["Especial de Gazlowe"] = {
303153,
},
["Mini Azeroth - Transformación de ardilla"] = {
303154,
},
["Mecaoriginador"] = {
303155,
},
["Aniquilación purificadora"] = {
303760,
},
["Mini Azeroth - Transformación de ciencia"] = {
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
["Tañido divino"] = {
314594,
375576,
1248652,
1248655,
},
["Palabra de gloria incomprensible"] = {
305004,
},
["Gloria incomprensible"] = {
305005,
},
["Luciérnaga vigilante"] = {
305050,
305051,
},
["Acuerdo de prisionero"] = {
305295,
},
["Ambición"] = {
305772,
},
["Don del Vacío"] = {
1272847,
},
["9.0 Hearthstone Test"] = {
307397,
},
["Caparazón agrietado"] = {
1279516,
},
["Abomination - DPS V1"] = {
308631,
310728,
},
["Abomination - Sniff V1"] = {
308634,
310723,
},
["Abomination - Ride V1"] = {
308635,
},
["Abomination - Tank V1"] = {
308636,
310733,
},
["Abomination - Visual - Prop - Safe Fall Pack"] = {
308830,
},
["Abomination - Visual - Prop - Happiness Bird"] = {
308839,
},
["Abomination - Visual - Prop - Holiday Hat"] = {
308852,
},
["Erupción inestable"] = {
359689,
360730,
360734,
360737,
367109,
},
["Vigor ascendido"] = {
383892,
},
["Amanecer"] = {
414170,
},
["Agarre del Vacío"] = {
1250055,
},
["Abomination - Ride V2"] = {
310717,
},
["Abomination - Ride V3"] = {
310718,
},
["Abomination - Ride V4"] = {
310719,
},
["Abomination - Sniff V2"] = {
310725,
},
["Abomination - Sniff V3"] = {
310726,
},
["Abomination - Sniff V4"] = {
310727,
},
["Abomination - DPS V2"] = {
310730,
},
["Abomination - DPS V3"] = {
310731,
},
["Abomination - DPS V4"] = {
310732,
},
["Abomination - Tank V2"] = {
310734,
},
["Abomination - Tank V3"] = {
310735,
},
["Abomination - Tank V4"] = {
310736,
},
["Abomination - Visual - Extra - Crown"] = {
310789,
},
["Abomination - Visual - Extra - Gas"] = {
310802,
},
["Abomination - Visual - Extra - Arrows"] = {
310810,
},
["Abomination - Visual - Prop - Green Doll"] = {
310811,
},
["Abomination - Visual - Extra - Bugs"] = {
310815,
},
["Abomination - Visual - Prop - Skull Protector"] = {
310824,
},
["Abomination - Visual - Extra - Impaled Skull"] = {
310828,
},
["Abomination - Visual - Extra - Papers"] = {
310831,
},
["Abomination - Visual - Extra - Collector Dash"] = {
310865,
},
["Embate cargado"] = {
368465,
368712,
},
["Anillo de limpieza"] = {
311226,
},
["Resolución volátil"] = {
311638,
},
["Abomination - Visual - Extra - Flies"] = {
311612,
},
["Abomination - Visual - Prop - Pirate Flag"] = {
311613,
},
["Abomination - Visual - Prop - Top Hat"] = {
311614,
},
["Abomination - Visual - Prop - Dash's Pack"] = {
311615,
},
["Abomination - Visual - Prop - Tea Table"] = {
311720,
},
["Abomination - Visual - Extra - Back Hooks"] = {
312081,
},
["Intercesión"] = {
391054,
428227,
461622,
1270818,
},
["Mirada de inquisidor"] = {
386401,
386402,
386448,
},
["Escamas de ánima"] = {
312586,
},
["Ánima inquebrantable"] = {
312695,
312709,
},
["Recolectar"] = {
362052,
},
["Abomination - Visual - Extra - Maps"] = {
313127,
},
["Bombardeo kyriano"] = {
352111,
},
["Escudo indomable"] = {
313440,
},
["Bomba de ánima activada al morir"] = {
313576,
},
["[DNT] Dummy"] = {
1245847,
},
["Ny'alotha"] = {
315895,
315901,
315902,
},
["Abomination - Starter"] = {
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
["Abomination - Visual - Prop - Weapon Pack"] = {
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
["Juicio final"] = {
343721,
343723,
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
["Rastro de cenizas"] = {
357856,
},
["Aprender Escudo divino"] = {
317130,
},
["Condenar"] = {
1290151,
1290155,
1290156,
1290157,
},
["Aprender Resurrección"] = {
317429,
},
["Hoja radiante"] = {
317857,
317862,
317863,
1266012,
},
["Doctrina de los Rechazados"] = {
317936,
331213,
},
["Escupitajo de ánima"] = {
318181,
},
["Horizonte de eventos"] = {
362206,
363735,
1233968,
},
["Ráfaga sagrada"] = {
318201,
318208,
1246213,
},
["Esfera purificadora"] = {
412090,
412093,
412095,
},
["Absorción de esencia"] = {
319688,
},
["Suelo sagrado"] = {
433391,
435192,
435197,
435200,
},
["Regodearita"] = {
321179,
},
["Curar centurión"] = {
321025,
},
["Luminosidad abrasadora"] = {
321156,
},
["Freezing Trap Override (DNT)"] = {
321163,
},
["Muerte y locura"] = {
322098,
390628,
},
["Escupitajo purificador"] = {
321703,
321705,
339389,
339390,
},
["Ánima arremolinada"] = {
321777,
},
["Caricia de la Luz"] = {
322103,
},
["Despertar divino"] = {
321958,
},
["[DNT] Mograine: Barrier"] = {
321984,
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
["Agostamiento sagrado"] = {
323018,
},
["La cacería"] = {
1246167,
1246168,
1246169,
},
["Semblante efímero"] = {
323741,
},
["Radiancia resplandeciente"] = {
324086,
325742,
},
["Parpadeo"] = {
1255533,
1255550,
1269222,
1271951,
},
["Quemado por la Luz"] = {
324834,
},
["Detonación de ánima"] = {
349999,
},
["Hojarruna cargada"] = {
352725,
},
["Colapso cósmico"] = {
1234265,
1234269,
},
["Piedad"] = {
443126,
1246802,
},
["Lanza sagrada"] = {
326686,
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
["Carne de cañón para la llama"] = {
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
["Alivio superior"] = {
328295,
},
["Palabra sagrada superior: Santuario"] = {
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
["Acometida"] = {
362318,
},
["Gran puño azul"] = {
339391,
339392,
},
["Explosión luminosa"] = {
331812,
428011,
448158,
},
["Agresión divina"] = {
331813,
331814,
331817,
},
["Bendición soberana"] = {
332083,
351292,
},
["Pluma despiadada"] = {
333107,
},
["Rompesperanzas"] = {
357727,
},
["Talismán de discordia"] = {
338129,
},
["Concentración relámpago"] = {
336267,
373475,
},
["Escudo de luz pulsante"] = {
336850,
},
["Reflejo cristalino"] = {
336509,
401211,
},
["Trampa cegadora"] = {
336991,
},
["Resonancia envolvente"] = {
337082,
},
["Amuleto de Eurídea"] = {
337143,
},
["Ira entrópica"] = {
1237700,
},
["Canto fúnebre orofeico"] = {
337485,
},
["Impulso de la vanguardia"] = {
403081,
},
["Movimiento y gracia"] = {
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
["Explosión de cristales luminosos"] = {
337768,
},
["Transformación del dolor"] = {
337787,
372994,
},
["Reinado de los antiguos reyes"] = {
337852,
},
["Penitencia veloz"] = {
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
["Alocución sagrada"] = {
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
["Abomination - Visual - Prop - Engineer Pack"] = {
339233,
},
["Abomination - Visual - Prop - Wing Pack"] = {
339236,
},
["Libertad resonante"] = {
339321,
394454,
},
["Despertar de la verdad"] = {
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
["Espíritu avivado"] = {
341741,
},
["Bozal de demonio"] = {
1266616,
},
["Luz resplandeciente"] = {
339744,
392903,
},
["Dedicación ilimitada"] = {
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
["Frenesí resplandeciente"] = {
340333,
},
["Rugido vigoroso"] = {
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
["Destello de luminosidad"] = {
341296,
},
["Contemplación mesurada"] = {
343290,
},
["Abomination - Visual - Prop - Operational Instructions"] = {
342422,
},
["Abomination - Visual - Prop - Flower Crown"] = {
342431,
},
["Mota de sol persistente"] = {
342434,
},
["Abrazo del sol"] = {
342435,
344412,
},
["Abomination - Visual - Prop - Red Eye Lens"] = {
342479,
},
["Atenuación de estigia"] = {
342485,
},
["Tempestad de gujas"] = {
342817,
342857,
},
["Filamentos de pureza"] = {
342996,
},
["Arremetida divina"] = {
343071,
},
["Sello del cruzado"] = {
343115,
385723,
416771,
},
["Sentencia de rectitud"] = {
343117,
},
["Abomination - Visual - Prop - Faction Flag"] = {
343260,
},
["Abomination - Visual - Prop - Six-League pack"] = {
343275,
},
["Abomination - Visual - Prop - Plague Pack"] = {
343277,
},
["Abomination - Visual - Prop - Hitchhiker"] = {
343278,
},
["Abomination - Visual - Prop - Sticky Cat"] = {
343279,
},
["Abomination - Visual - Prop - Butterflies"] = {
343280,
},
["Abomination - Visual - Prop - Armor Plating"] = {
343281,
},
["Abomination - Visual - Prop - Intellectuals Monocle"] = {
343282,
},
["Abomination - Visual - Prop - Spare Weapons"] = {
343283,
},
["Abominación - Visual - Utilería - Sombrero de mago"] = {
343284,
},
["Abomination - Visual - Prop - Halo of Purity"] = {
343285,
},
["Resonancia restauradora"] = {
343580,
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
["Perspicacia titánica"] = {
346427,
},
["Alma vengativa"] = {
346460,
},
["Ciclo desinfectante"] = {
366827,
},
["Campo desinfectante"] = {
346828,
},
["Campo purificador"] = {
346961,
},
["Abominación - Mamá Tomalin"] = {
347169,
},
["Voracidia"] = {
347491,
},
["Cantoral de la Senda"] = {
348140,
348141,
},
["Campana divina del instructor"] = {
348139,
},
["Código de anulación: Lys"] = {
348447,
},
["Escudo sagrado"] = {
348467,
433436,
435190,
435196,
435199,
},
["Sello de venganza"] = {
348506,
348507,
},
["Radiancia orbital"] = {
349101,
},
["Floración de ánima"] = {
350417,
350430,
350432,
350434,
},
["Radiancia sagrada"] = {
349929,
424431,
424432,
1259212,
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
["Alma de una arconte"] = {
350119,
},
["Estandarte plantado"] = {
1277188,
},
["Hora final"] = {
1253805,
},
["Bálsamo de almas"] = {
350910,
},
["Golpe de ventilación"] = {
351070,
},
["Lanza de corazón fiel"] = {
351188,
358878,
},
["Explosión de centurión"] = {
351494,
351508,
},
["Tiro a distancia de ánima"] = {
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
["Descarga valerosa"] = {
352347,
},
["Fisión"] = {
1231194,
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
["Devotion Aura"] = {
353101,
},
["Saeta bendecida"] = {
372847,
},
["Medicar"] = {
354278,
},
["Falla de caos"] = {
354642,
354849,
},
["Deber infinito"] = {
356511,
356526,
356535,
359045,
},
["Égida de Annhylde"] = {
355316,
},
["Falla de esencia"] = {
366326,
366329,
},
["Retroalimentación rúnica"] = {
356796,
},
["Velovento"] = {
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
["Zancaluces sagrado"] = {
356802,
},
["Entregar reliquia"] = {
1245757,
},
["Presa aislada"] = {
357305,
357323,
},
["Kit de autopreservación"] = {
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
["Campo defensivo"] = {
357738,
},
["Palabras de pureza"] = {
357836,
},
["Alambique de diamante"] = {
357853,
357855,
},
["Pedestal de arrogancia máxima"] = {
357889,
357892,
359119,
},
["En presencia de la arrogancia"] = {
357895,
},
["Forja de los progenitores"] = {
362388,
362389,
364125,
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
["Alcance de fase"] = {
359459,
},
["Dispersión emergente"] = {
359474,
},
["Derresolución"] = {
359608,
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
["Crecimiento explosivo"] = {
364347,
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
1239327,
},
["Estampar"] = {
361587,
},
["Consumo cósmico"] = {
360721,
},
["Inestabilidad cósmica"] = {
365383,
},
["Explosión refractada"] = {
366692,
366693,
},
["Ola de desintegración"] = {
360999,
361001,
},
["Liberación de efimeria"] = {
361004,
},
["Pilar de confluencia potenciada"] = {
361101,
361109,
361121,
},
["Calamidad controlada"] = {
361201,
},
["Salva inmovilizante"] = {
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
["Arco de desintegración"] = {
361367,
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
["Expulsión geofundida"] = {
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
["Manifestación del cosmos"] = {
362390,
},
["Barrera colapsada"] = {
362432,
},
["Florecimiento de plumas"] = {
362562,
362594,
},
["Add Aura Stacks - Progenitor Power +8 (TAP LIST) [DNT]"] = {
362688,
},
["Add Aura Stacks - Progenitor Power +5 (TAP LIST) [DNT]"] = {
362689,
},
["Determinación de Gladiador"] = {
362699,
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
["Aplastamiento del infinito"] = {
362985,
362992,
},
["Summon Orb [DNT]"] = {
362997,
},
["Celo efimerial"] = {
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
["Motor de eternidad"] = {
368146,
},
["Autorrecreación"] = {
363429,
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
["Haz de efimeria"] = {
363514,
363515,
},
["Resonador de Gladiador"] = {
363491,
},
["Alineador de arquitecto"] = {
363789,
363793,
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
["Baluarte potenciado"] = {
411378,
},
["Invocar zancarruinas templeluz"] = {
363613,
},
["Se avecina el alba"] = {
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
["Rayo trinchador"] = {
363780,
},
["Alma sangrante"] = {
363831,
},
["Manifestación del crepúsculo"] = {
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
["Alma bendecida"] = {
363995,
},
["Detrimento"] = {
364073,
364092,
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
364313,
},
["Ritual de ruina"] = {
364349,
387156,
387157,
},
["Anular desventaja"] = {
364355,
},
["Colapso de núcleo de antimateria"] = {
364432,
},
["Resonancia de Pocopoc"] = {
365159,
},
["Núcleo fragmentado"] = {
364845,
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
["Chispa de extracción"] = {
365009,
365016,
365192,
},
["Chispa cósmica"] = {
365011,
},
["Palabra de dominación: escudo"] = {
365013,
},
["Estrella perversa"] = {
365021,
365024,
365030,
365112,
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
["Barrera contaminada"] = {
365173,
365293,
},
["Golpes protectores"] = {
365175,
},
["Voluntad"] = {
365177,
365217,
365228,
},
["Prisma de inversión"] = {
365202,
},
["Formar automa centinela"] = {
365257,
366026,
368868,
},
["Prisma aplastante"] = {
365297,
},
["Contaminación"] = {
365300,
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
365558,
365698,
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
["Baluarte reflectante"] = {
365719,
},
["Escape ancestral"] = {
365752,
},
["Invocar ensamblajes"] = {
365771,
},
["Rompesperanzas potenciado"] = {
365805,
},
["Fragmento de esperanza"] = {
365827,
365828,
365829,
365990,
},
["Explosión de artefacto"] = {
365847,
},
["Reclamación"] = {
415388,
},
["Fabricar armamentos"] = {
365851,
365858,
},
["Erupción contaminada"] = {
365853,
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
["Descifrado"] = {
366122,
},
["Emanación toxiciálica"] = {
366184,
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
["Machaque insaciable"] = {
366227,
366228,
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
["Descarga fétida"] = {
366710,
},
["Colapso espacial"] = {
366716,
},
["Eyección arqueada"] = {
366731,
},
["Núcleo radiactivo"] = {
366943,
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
["Ola de polvo"] = {
367486,
},
["Estallido reformante"] = {
367549,
},
["Estrella perversa potenciada"] = {
367621,
367631,
367632,
367634,
369353,
},
["Sacudida cósmica"] = {
367760,
},
["Blandir corcesca"] = {
367787,
},
["Fragmento de falla pulsante"] = {
368747,
},
["Núcleo de intensidad del recolector"] = {
367836,
368932,
},
["Eclipse sombrío"] = {
369318,
},
["Esperanza del león"] = {
368689,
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
["Luz purgadora"] = {
368428,
419672,
419695,
},
["Mareas cósmicas"] = {
368445,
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
["Eco rompeluz"] = {
368821,
},
["Reliquia genesíaca"] = {
368891,
368900,
},
["Detonación de carga"] = {
368958,
370380,
},
["Haz destrozaplanetas"] = {
369207,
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
["Blast"] = {
369863,
},
["Relic Keeper"] = {
369964,
370017,
},
["Infusión predestinada: Chispa de la creación"] = {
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
},
["Erupción de reconfiguración"] = {
371317,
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
["Ejecutado"] = {
1249010,
1249022,
},
["Infusión predestinada: Barrera protofórmica"] = {
371703,
},
["Sacralizado"] = {
371708,
},
["Explosión de Barrera protofórmica"] = {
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
["Devoción al maná"] = {
372358,
372362,
},
["Vendavales de canto"] = {
372370,
},
["Impulsor de Sentencia"] = {
372417,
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
},
["Tomo sagrado"] = {
372515,
},
["Runa de alivio"] = {
372599,
},
["Runa de fuego"] = {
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
["Poder predestinado: Chispa de la creación"] = {
372647,
},
["Palabra divina"] = {
372760,
},
["Favor divino: Condena"] = {
372761,
},
["Favor divino: Santuario"] = {
372783,
},
["Palabra divina: Santuario"] = {
372784,
372787,
},
["Favor divino: Serenidad"] = {
372791,
},
["Creador del Pozo de Luz"] = {
372840,
},
["Activación de Pozo de Luz"] = {
372845,
},
["Rayo sagrado"] = {
372969,
1234583,
1234897,
1235193,
},
["Protección de los débiles"] = {
373035,
373036,
},
["Bastión sacro"] = {
373038,
},
["Indemnidad"] = {
373049,
},
["Lección de humildad"] = {
373052,
},
["Perversidad"] = {
374358,
},
["Potenciación crepuscular"] = {
373179,
},
["Disciplina severa"] = {
373180,
},
["Crepúsculo oscuro"] = {
373188,
},
["Puñetazo de dragón sagrado"] = {
373236,
397647,
397649,
397651,
},
["Palabra de poder: vida"] = {
373481,
400054,
440678,
},
["Weakening Poison"] = {
373784,
},
["Juicio de Tyr"] = {
456115,
456118,
},
["Abrasamiento celestial"] = {
373908,
},
["Energía celestial"] = {
373910,
},
["Bounty Payment"] = {
373981,
373982,
},
["Baluarte menor"] = {
1239002,
},
["Juicio titánico"] = {
377155,
},
["Armamentos de clérigo"] = {
377436,
},
["Palabras de piedad"] = {
377438,
390933,
},
["Fated Raid"] = {
377593,
},
["Consejo de Uther"] = {
378425,
},
["Bastión de Luz"] = {
378974,
},
["Fuerza de la convicción"] = {
379008,
},
["Determinación del cruzado"] = {
383843,
},
["Energía desenfrenada"] = {
381306,
},
["Radiancia interior"] = {
450720,
},
["Cuchilla consagrada"] = {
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
["Anulación de mecanismo"] = {
382501,
382502,
},
["Desdén de Tyr"] = {
382576,
},
["Chispa divina"] = {
383153,
},
["Cuchilla sagrada"] = {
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
["Sentencia sin restricciones"] = {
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
["El obsequio de la hija"] = {
386054,
},
["Combustión de alma"] = {
386265,
},
["Ojo del inquisidor"] = {
386389,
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
["Cólera del ejecutor"] = {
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
["Luz inmortal"] = {
387998,
1271221,
},
["Salvador resplandeciente"] = {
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
["Luz entre las sombras"] = {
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
["Coro curativo"] = {
390885,
},
["Gestión de crisis"] = {
390954,
},
["Ecos prismáticos"] = {
390967,
},
["Rezos de los virtuosos"] = {
390977,
},
["Pontífice"] = {
390980,
390989,
},
["Alivio sagrado"] = {
391154,
391156,
},
["Rezos revitalizantes"] = {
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
["Ola sagrada"] = {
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
["Choque en circuito"] = {
393998,
},
["Demostración territorial"] = {
396001,
396003,
},
["[DNT]Cleansing Flames Mead Hall"] = {
398190,
398191,
398192,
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
["Banda de fuerza amalgamada"] = {
400364,
},
["Ejecución ferviente"] = {
404271,
404277,
404301,
408659,
},
["Aislamiento"] = {
1259440,
},
["Causa justa"] = {
402912,
402916,
},
["Piedra de magma enfurecido"] = {
404741,
},
["Piedra vil entrópica"] = {
402934,
},
["Piedra pastel difuminada"] = {
402955,
405257,
},
["Piedra profética del crepúsculo"] = {
402959,
},
["Indulto de cruzado"] = {
403042,
403044,
},
["Ola de sentencia"] = {
403169,
},
["Drones de expulsión"] = {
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
["Bendición templeluz"] = {
403460,
403479,
406468,
407467,
},
["Sentencia de justicia"] = {
408383,
},
["Liquidar"] = {
1284932,
1284934,
1286276,
},
["Cuchilla de justicia mejorada"] = {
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
["Árbitro divino"] = {
406975,
406983,
1306161,
1306162,
1306923,
1310461,
},
["Cruce de golpes"] = {
404542,
406833,
406834,
1226662,
1307499,
},
["Cólera de la orden"] = {
405020,
},
["Juez, jurado y verdugo"] = {
1253174,
},
["Luz recóndita"] = {
405757,
},
["Rectitud del guardián titánico"] = {
405761,
},
["Poderío de los titanes"] = {
406120,
},
["Auxilio divino"] = {
408386,
},
["Orbe purificador"] = {
406641,
406642,
406643,
406644,
},
["Tajo de templario"] = {
406647,
447142,
},
["Barrida de templario"] = {
406661,
},
["Erradicar enemigo"] = {
406671,
457048,
},
["Marcado para la erradicación"] = {
406690,
},
["Golpe de templario"] = {
407480,
444722,
},
["Sombra separada"] = {
1244302,
1244303,
},
["Rodela de impacto ensombrecida"] = {
410228,
},
["Fe absoluta"] = {
410183,
},
["Infusión sagrada"] = {
414214,
},
["Barrera radiante"] = {
1248847,
1248865,
1249595,
1261023,
},
["Muñeco de pato tamaño caballo"] = {
410269,
},
["La fuerza de Tyr"] = {
411353,
411371,
},
["Suelo bendito"] = {
411372,
411374,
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
["Arenas alteradas temporalmente"] = {
413444,
},
["Convicción lumínica"] = {
414073,
},
["Sentencia justa"] = {
414113,
},
["Luz rebosante"] = {
414133,
461499,
},
["Radiancia reluciente"] = {
1241866,
},
["Mano de divinidad"] = {
414273,
1242008,
},
["Rectitud resplandeciente"] = {
414444,
414445,
414448,
},
["Equipando Campeón de veraplata"] = {
414669,
414670,
},
["Bendición de los reyes eternos"] = {
414873,
},
["Fragmento del toque de Val'anyr"] = {
414875,
414912,
},
["Golpe de rey"] = {
414955,
},
["Bendición de forjaluz"] = {
416871,
},
["Forjaluz"] = {
416876,
},
["Remolino húmedo"] = {
417314,
},
["Retribución de Forjaluz"] = {
417747,
},
["Atónito"] = {
417855,
},
["Golpe imbuido de orden"] = {
417926,
417936,
},
["Piedra de tyr resonante"] = {
417957,
417960,
417961,
417967,
418080,
},
["Purgar invasores"] = {
417955,
418010,
},
["Espejo del futuro fracturado"] = {
418076,
},
["Salto de caos"] = {
418553,
},
["Inmolación de caos"] = {
418578,
418582,
},
["Palabra de poder: Mrglflurg"] = {
419150,
},
["Paliza vil"] = {
419241,
},
["Luz de león"] = {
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
["Dominio infinito"] = {
419423,
},
["Cantimplora"] = {
419830,
},
["Fragmentos de estrellas"] = {
1240204,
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
["Reposo de la luna"] = {
422371,
424424,
},
["Furia vindicativa"] = {
422969,
},
["Escudo castigador"] = {
423015,
444731,
444732,
446649,
},
["Detonación castigadora"] = {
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
["Ecos de furia"] = {
423590,
},
["Consecrating Light [DNT]"] = {
424332,
},
["Sanción iracunda"] = {
424590,
},
["Vela encantada"] = {
424956,
438363,
},
["Reposo de Velen"] = {
425049,
1240363,
},
["La Llama Sagrada"] = {
425544,
},
["Recoger cera"] = {
425577,
},
["Sueño aletargado"] = {
426388,
},
["Sello de Ira de la Luz"] = {
427596,
427597,
},
["Desfibrilador de expedición"] = {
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
["Purificación ferviente"] = {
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
["Estela de cenizas"] = {
430476,
},
["Palabra sagrada: serenidad"] = {
430546,
},
["Jarabe de revelaciones impactantes"] = {
431438,
},
["Caparazón del Vacío"] = {
445262,
},
["Luz de la vela"] = {
431200,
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
["Revelado sorprendentemente"] = {
431444,
},
["Sol eterno"] = {
431452,
},
["Vil"] = {
431470,
},
["Rayos resplandecientes"] = {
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
["Cruzado sacrosanto"] = {
461867,
461885,
},
["Sanación del farolero"] = {
431953,
},
["Sanación a la luz de las velas"] = {
432037,
},
["Furia sin fin"] = {
452244,
},
["Solidaridad"] = {
432802,
},
["Precaución"] = {
432804,
},
["Determinación compartida"] = {
432821,
},
["No temerás peligro alguno"] = {
432834,
},
["Deposición de armas"] = {
432866,
},
["Embestida fásica"] = {
432969,
},
["Destrero implacable"] = {
442221,
442264,
},
["Lazos de compañerismo"] = {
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
["Error de mezcla"] = {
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
["Rito de adjuración"] = {
433583,
433682,
},
["Égida de Forjaz"] = {
433720,
463154,
},
["Vituperación"] = {
433896,
439632,
},
["Voluntad del profeta"] = {
433905,
},
["Banda del despertar"] = {
434417,
},
["Bendición de la Llama Sagrada"] = {
435088,
435093,
},
["Expulsión de luz"] = {
435156,
},
["Luz cristalizada"] = {
435269,
},
["Potenciación lumínica"] = {
436305,
455669,
},
["Embate de luz"] = {
436316,
},
["Presencia enmascarada"] = {
436366,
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
["Premonición de devoción"] = {
438733,
},
["Premonición de clarividencia"] = {
438855,
440725,
},
["Ídolo tocado por la luz"] = {
439329,
458966,
458969,
458972,
},
["Tromba de fuego sagrado"] = {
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
["Frenesí justo"] = {
441197,
},
["Mártir sagrado"] = {
441207,
441208,
},
["Lanza luminosa"] = {
442124,
448054,
},
["Agarre de arma bendecida"] = {
447005,
},
["Caída en red"] = {
441715,
},
["Exorcizar"] = {
442179,
},
["Red reactiva"] = {
442232,
},
["Resguardando hilos"] = {
442489,
},
["Emblema de terráneo estimado"] = {
443238,
},
["Sigilo de la concordancia algari"] = {
452318,
},
["Campanada de Mereldar"] = {
443539,
},
["Impacto sanador"] = {
443628,
},
["Impacto escudado"] = {
443629,
},
["Brasa unificadora"] = {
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
["Luz purificadora potenciada"] = {
444617,
444618,
},
["Resguardo de salvación"] = {
444622,
444628,
444693,
},
["Furia del templario"] = {
444728,
},
["Bendición de la llama"] = {
444912,
444914,
},
["Autoridad de poder radiante"] = {
448730,
448744,
},
["Autoridad de determinación ardiente"] = {
449209,
},
["Dirigible de surcabismos"] = {
455563,
},
["Influencia de Beledar"] = {
452526,
},
["Pira sacrificial"] = {
1218149,
},
["Chispa llameante de Beledar"] = {
446402,
},
["Llama sacrificial"] = {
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
["Juicio de la forja"] = {
447258,
},
["Pesadilla fatal"] = {
462435,
},
["Conferir luz"] = {
448086,
448087,
},
["Exigencia sagrada"] = {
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
["Resiliencia interior"] = {
450706,
},
["Resguardo de devoción"] = {
450719,
},
["Ira de devoción"] = {
450721,
},
["Descarga entrópica"] = {
1254928,
},
["Luz en ráfagas"] = {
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
["Manantial de luz"] = {
451592,
451597,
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
},
["Arte de la espada bendita"] = {
452309,
},
["Estudiante del sufrimiento"] = {
453236,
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
["Golpe radiante"] = {
452764,
},
["Moneda sinoatada (cara)"] = {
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
["Punición de fuego sagrado"] = {
453763,
},
["Nova de fuego sagrado"] = {
453766,
},
["Poder manifiesto"] = {
453783,
},
["Carnerolito de ordenante terráneo"] = {
453785,
},
["Oleadas potenciadas"] = {
453799,
},
["Ciclo energético"] = {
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
["Encender fragmento"] = {
454051,
454299,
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
["Regalo de llama pura"] = {
455429,
},
["Hasta que se cancele Uber DoT"] = {
455320,
},
["Insignia brillante de Arathor"] = {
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
["Muchas balas"] = {
456627,
},
["Reprimenda abrasadora"] = {
458804,
},
["Luz estelar dominada"] = {
460531,
},
["Lente de enfoque elemental"] = {
461185,
},
["La verdad prevalece"] = {
461529,
461546,
},
["Rezo oscuro"] = {
462663,
},
["Palabra de poder: respiro"] = {
464344,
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
["Embate de poder"] = {
466836,
466837,
},
["Sigilo de rompedor de hechizos"] = {
467248,
},
["Destrucción masiva"] = {
1249433,
},
["Golpe justiciero"] = {
467717,
},
["Canonizado"] = {
467759,
467761,
},
["Vigor virtuoso"] = {
467771,
},
["Persecución devota"] = {
467780,
1224540,
},
["Arremetida penitente"] = {
467890,
},
["Tormenta purificadora"] = {
468546,
},
["Golpe ferrovil"] = {
468569,
},
["Desastre planificado"] = {
468820,
470484,
},
["[DNT] Cone Slash"] = {
468583,
},
["Fuerza cristalina"] = {
468745,
},
["Game Object Despawn Effect"] = {
469129,
},
["Llamarada purgante"] = {
469318,
469572,
},
["Una justa recompensa"] = {
469413,
},
["Portador de la Luz"] = {
469421,
},
["Corte justiciero"] = {
469564,
469568,
},
["Templanza en la batalla"] = {
469703,
469704,
469814,
469822,
},
["Fuego de refinamiento"] = {
469882,
469883,
},
["Reprimenda autoritaria"] = {
469886,
},
["Gracia persistente"] = {
469948,
},
["Choque castigador"] = {
470116,
},
["Salto de gracia"] = {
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
["Evangelización"] = {
472433,
},
["Impacto amplificado"] = {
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
["Castigo fanático"] = {
473816,
473817,
473821,
473825,
},
["Unidad de reciclaje principal"] = {
1214741,
},
["Cargando balista"] = {
1254325,
},
["Rezo sanador"] = {
1214471,
},
["Divinidad"] = {
1215241,
1216314,
},
["Santidad eterna"] = {
1215245,
},
["Dispersión de luz"] = {
1215266,
},
["Lanza del Vacío potenciada"] = {
1217611,
},
["Descarga de frenesí"] = {
1217634,
},
["Imbuido de luz"] = {
1258659,
1258662,
},
["Fractura de nexo"] = {
1226341,
},
["Brecha abisal"] = {
1219078,
1219210,
},
["Lanza espiraluz"] = {
1221705,
1221706,
},
["Tornado arcoíris"] = {
1222133,
},
["Ira de devorador"] = {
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
["Portantorcha"] = {
1266113,
1266627,
},
["Invocación de la luz"] = {
1223610,
},
["Desechar antorcha"] = {
1223622,
},
["[DNT]Hammer of Justice"] = {
1223648,
},
["Estallido solar forzado"] = {
1223736,
},
["[DNT]Power Word: Shield"] = {
1223748,
},
["[DNT]Consecration"] = {
1223756,
1223757,
},
["Tomo sacralizado del abad"] = {
1223887,
},
["Tomo sacralizado del zelote"] = {
1223898,
},
["Tomo sacralizado del cruzado"] = {
1223901,
},
["Tomo sacralizado del clérigo"] = {
1223903,
},
["Descarga purificadora"] = {
1224018,
1241680,
1242130,
1251721,
},
["Luz espiralada"] = {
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
["Orden: Asediar"] = {
1225016,
},
["Luz purgante"] = {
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
["Sutura"] = {
1225992,
1232549,
},
["Golpe mataestrellas"] = {
1226360,
1226449,
},
["Nova mataestrellas"] = {
1226042,
},
["Fervor de Luz"] = {
1226256,
},
["Muerte giratoria"] = {
1226587,
1226641,
},
["Cicatriz crepuscular"] = {
1226363,
},
["Órbita oscura"] = {
1226384,
},
["Imagen soberana"] = {
1226404,
},
["Astrodestrozado"] = {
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
["Retroceso del nexo"] = {
1226859,
},
["Vela protectora de Rapidina"] = {
1226910,
1226914,
},
["Llamarada abisal"] = {
1226968,
},
["Rabia del Vacío"] = {
1232838,
},
["Resguardo de la Llama Sagrada"] = {
1227124,
},
["Cataclismo astral"] = {
1227348,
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
["Invocación de la Luz"] = {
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
["Aplastamiento cósmico"] = {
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
["Rasgadura cósmica"] = {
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
["Transposición temporal"] = {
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
["Disco de crecimiento"] = {
1252456,
},
["Prisma abisal implacable"] = {
1239674,
},
["Protección de Xe'ra"] = {
1233613,
1253136,
},
["Gravedad aplastante"] = {
1234248,
},
["Gravedad invertida"] = {
1234249,
},
["¡Soy mis cicatrices!"] = {
1242022,
},
["Toque de malicia"] = {
1242992,
},
["Magias volátiles"] = {
1234774,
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
["Arremetida siembraluz"] = {
1235546,
},
["Colapso del nexo"] = {
1234906,
},
["Fragmentación dimensional"] = {
1234907,
},
["Ráfaga astrofísica"] = {
1237097,
1237098,
},
["Proyector pérfido"] = {
1235566,
1244444,
},
["Haz de broteluz"] = {
1235574,
},
["Saeta de luz"] = {
1235616,
1238063,
1263697,
},
["Mundo destruido"] = {
1237080,
},
["Sobrecrecimiento de floraluz"] = {
1235752,
},
["Tierra agostada por la luz"] = {
1235828,
},
["Bendición de Nalorakk"] = {
1236351,
},
["Aliento cósmico"] = {
1236548,
},
["Núcleo agotado"] = {
1236835,
1237766,
1259146,
1259147,
},
["Protección del alba"] = {
1237015,
1237017,
},
["Frenesí de la luz"] = {
1237075,
1263420,
},
["Estallido de fanatismo"] = {
1237158,
},
["Sed abrumadora"] = {
1237193,
},
["Sobrefloración"] = {
1237210,
1265302,
},
["Estallido gamma"] = {
1237325,
},
["Banda devoradora"] = {
1259213,
1259216,
1259229,
},
["Palizada protectora"] = {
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
["Cruzada corrompida"] = {
1237711,
1257606,
},
["Reino del caos"] = {
1237721,
1240126,
},
["[PH] Pitlord AoE"] = {
1237722,
},
["Penitencia de la palizada"] = {
1237736,
},
["Alma de Adarus"] = {
1237767,
},
["Abrazo de alma destrozada"] = {
1237859,
},
["Haces fauceluz"] = {
1238368,
1238463,
},
["Momento de antojo"] = {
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
["¿Saco el hacha?"] = {
1239147,
},
["Resguardo frenético"] = {
1239216,
},
["Tormenta frenética"] = {
1239224,
},
["Segunda cosecha"] = {
1239537,
},
["Devorar: Sello de llamas"] = {
1239540,
},
["Prognosis rápida"] = {
1239608,
1246798,
},
["Velocidad visionaria"] = {
1239609,
},
["Imbuida de luz"] = {
1239622,
},
["Vórtice quemaluz"] = {
1239806,
},
["Fuegoluz"] = {
1239825,
},
["Rayos de fuegoluz"] = {
1239919,
},
["Ráfaga desatada"] = {
1239967,
},
["Gloria ardiente"] = {
1239970,
},
["Filotormenta bendita"] = {
1240034,
},
["Lluvia de luz"] = {
1240152,
1260612,
},
["Soul Shear - NYI"] = {
1240192,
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
["Snowball Despawn Effect"] = {
1241006,
},
["Pluma de Luz"] = {
1241162,
1243559,
1270306,
},
["Cólera vacioluz"] = {
1241267,
1241268,
},
["Brasas de Belo'ren"] = {
1241282,
},
["Filovacío"] = {
1245414,
},
["Luz en caída"] = {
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
["Bendiciones de la Fuente del Sol"] = {
1241653,
},
["Ajuar de seda de fuego solar"] = {
1241632,
},
["Edicto de vacioluz"] = {
1241640,
1241678,
},
["Edicto de Luz"] = {
1241646,
1261217,
},
["Barrera seráfica"] = {
1241714,
1241717,
},
["Garra bendecida por la luz"] = {
1241783,
1241799,
},
["Área de Luz"] = {
1241838,
1241840,
},
["Forma de Luz"] = {
1241878,
1244536,
},
["Convergencia de vacioluz"] = {
1241932,
1242515,
1242517,
1261446,
},
["Inmolación de alma"] = {
1242475,
},
["Péndola de Luz"] = {
1241992,
1242093,
1242232,
1263430,
},
["Peste del celador de la luz"] = {
1242200,
1254046,
},
["Péndolas infundidas"] = {
1242260,
},
["Llamada de la Legión: Inquisidor infernal"] = {
1242276,
},
["Portal: Voidstorm Muster Point [DNT]"] = {
1242359,
1285019,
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
["Aliento floraluz"] = {
1242664,
},
["Moldeaalmas mejorado"] = {
1242763,
},
["Dulce liberación"] = {
1242768,
1244307,
},
["Incubación de llamas"] = {
1242792,
},
["Llamas de Luz"] = {
1242803,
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
["Bendición del capellán"] = {
1242914,
1243075,
},
["Técnicas prohibidas"] = {
1242917,
},
["Ecos radiantes"] = {
1242981,
},
["Zarpas radiantes"] = {
1243131,
},
["Caída en picada floreciente"] = {
1243149,
},
["Buscadores floraluz"] = {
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
["Espacio devastado"] = {
1243693,
1243694,
},
["Fragmento espacial"] = {
1243699,
},
["Dardo ligero"] = {
1243733,
},
["Erupción de Luz"] = {
1243852,
1282416,
},
["Ruptura de vacioluz"] = {
1243866,
},
["Surco radiante"] = {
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
["Brasas imperecederas"] = {
1244019,
1244022,
},
["Luz solar abrasadora"] = {
1244070,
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
["Foso de voracidad"] = {
1244262,
1244263,
},
["Quemaduras eternas"] = {
1244344,
},
["Quemadura de Luz"] = {
1244345,
1244348,
},
["Saeta de balista"] = {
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
["¡Guardia de las Sombras, a mí!"] = {
1244448,
},
["Luz floreciente"] = {
1244628,
},
["Buscadores radiantes"] = {
1244660,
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
["Sacrificar"] = {
1245453,
1245455,
},
["Ruina de la parca"] = {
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
["Brasa de Luz"] = {
1246008,
},
["Reprimenda de la Luz"] = {
1246121,
},
["Aura sanadora"] = {
1246184,
1246221,
},
["Autoridad empírea"] = {
1246481,
},
["Veredicto arrasador"] = {
1246488,
},
["Serenidad máxima"] = {
1246517,
1250548,
1250581,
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
["Erupción de la Luz"] = {
1246729,
},
["Rayo de luz concentrada"] = {
1246751,
},
["Orden glauca"] = {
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
["Esencia de floraluz"] = {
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
["Explosión fluorescente"] = {
1247039,
},
["Poder de floraluz"] = {
1247052,
},
["Pozo espiritual"] = {
1247178,
},
["Garra fractal"] = {
1247212,
1247213,
},
["Xilema supurante"] = {
1247377,
1247644,
},
["Orador del sino"] = {
1253676,
1264087,
1265768,
},
["Haz floraluz"] = {
1247513,
1260803,
1285894,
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
["Salva de espinas florecientes"] = {
1247641,
1260790,
},
["Disparo de esporaluz"] = {
1247669,
},
["Pincho de espinas"] = {
1247685,
},
["Locura lumínica"] = {
1247981,
},
["Deflagración luzmarcada"] = {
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
["Mandato de muerte sagrada"] = {
1261341,
},
["Mordedura floreciente"] = {
1248950,
},
["Florecimiento incipiente"] = {
1248982,
1260797,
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
["Palabras inspiradoras"] = {
1250562,
},
["Toque angelical"] = {
1250565,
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
["Sentencia del Vindicador"] = {
1251045,
1251046,
1251049,
1251427,
},
["Resina apestada"] = {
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
["Llamas del fénix"] = {
1251908,
},
["Elegido de Odyn"] = {
1252193,
},
["Órdenes empíreas"] = {
1252198,
},
["Hacia la batalla"] = {
1252685,
1252686,
1252687,
1252688,
},
["Emisor cósmico ilegal"] = {
1252705,
1252710,
},
["Pasaje de lazoluz"] = {
1252764,
1252808,
1252810,
1252838,
},
["Eco de luz"] = {
1252851,
1252854,
1252855,
1252899,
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
["Centelleante"] = {
1253031,
1254398,
},
["[DNT] Impact Visual"] = {
1326582,
},
["Barrera albaluz"] = {
1253103,
1253104,
1253770,
1253771,
1262751,
},
["Orden de castigador sagrado"] = {
1260076,
1260079,
},
["Embate vorpal"] = {
1281756,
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
["Dominar la oscuridad"] = {
1253590,
1253591,
1253827,
},
["Eliminación veloz"] = {
1253668,
},
["Enfoque sobrenatural"] = {
1253817,
},
["Dispersión brillante"] = {
1253864,
1255503,
1282790,
},
["Flor cadavérica"] = {
1253850,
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
["Lágrimas de L'ura"] = {
1254250,
1254257,
1254258,
1254259,
1254262,
},
["Lamento de los naaru"] = {
1254256,
},
["Arremetida rajavacío"] = {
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
["Pozo atronador"] = {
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
["Martillo ferviente"] = {
1255452,
},
["Justicia ineludible"] = {
1255466,
1255469,
},
["Tormenta de cruzado"] = {
1255567,
},
["Experimento de alquimia estudiantil"] = {
1255598,
},
["Alba radiante"] = {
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
["Cólera de Luz"] = {
1256367,
1256368,
1256369,
1256370,
1256371,
},
["Saeta bendecida por la Luz"] = {
1256559,
},
["Brillo del honrado"] = {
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
["Letanía de cólera cegada por la luz"] = {
1263727,
},
["Faro de cólera cegada por la luz"] = {
1263725,
},
["Deflagración radiante"] = {
1258423,
1258424,
1258425,
1258427,
},
["Brasa radiante"] = {
1258426,
},
["[DNT]Light Infused"] = {
1258664,
},
["Torrente punitivo"] = {
1258853,
},
["¡Zas de Zed!"] = {
1259087,
},
["Descarga devoradora"] = {
1259218,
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
["Enfoque lúgubre"] = {
1260008,
},
["Edicto del guardián"] = {
1260763,
1260826,
1260832,
},
["Fin de la Luz"] = {
1284699,
},
["Luz interior"] = {
1261160,
},
["Zambullida eólica"] = {
1261345,
1261346,
},
["Armadura de almas"] = {
1261414,
},
["Salva de floraluz"] = {
1261419,
1262709,
},
["[DNT] RP Approach - Clone Attack"] = {
1261471,
},
["Reino de los caídos"] = {
1261460,
},
["Muerte sagrada"] = {
1261555,
},
["Tithe"] = {
1333146,
},
["Eclipsado"] = {
1262055,
},
["Impacto sagrado"] = {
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
["Eco de Luz en erupción"] = {
1262736,
},
["Muerte de savia"] = {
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
["Susurro de crepusculánima"] = {
1263445,
},
["Infusión de crepusculánima"] = {
1263446,
},
["Florcilla borboteante"] = {
1263628,
1271385,
},
["Adentrarse en la Luz"] = {
1263782,
},
["Eco sagrado"] = {
1263785,
1266724,
},
["Resplandor infinito"] = {
1263787,
},
["Arremetida de luz"] = {
1263803,
1263805,
},
["Nacido bajo el sol"] = {
1263920,
1264050,
},
["Última luz"] = {
1305425,
1305427,
1311977,
},
["Cascarón eterno"] = {
1264144,
},
["Bombing Run Complete: Vehicle Exit [DNT]"] = {
1264312,
},
["Bengala de luciferina"] = {
1264354,
},
["Crescendo cósmico"] = {
1264948,
},
["Orden radiante"] = {
1264966,
1264969,
},
["Paso relámpago"] = {
1265008,
},
["Ráfaga cegadora"] = {
1265317,
1265320,
},
["Espina florida"] = {
1265326,
},
["Pantano profanado"] = {
1265329,
},
["Pantano consagrado"] = {
1265370,
},
["Destello maligno"] = {
1265511,
},
["Sacar a la luz"] = {
1265595,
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
["Cristales del alba"] = {
1266945,
},
["Gloria de la vanguardia"] = {
1267228,
1269142,
1269175,
},
["Repulsión del escudo del Vacío"] = {
1268837,
},
["Chirrido cósmico"] = {
1268948,
},
["Mirada diabólica"] = {
1269885,
1269886,
1269892,
},
["Yugo del cosmos"] = {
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
["Atiborramiento de Vacío"] = {
1271193,
1271197,
},
["Exposición al núcleo"] = {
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
["Conservación de energía"] = {
1272308,
},
["Arrebato enfocado"] = {
1272320,
},
["Potencial alcanzado"] = {
1272326,
},
["Palabras de los sabios"] = {
1272352,
},
["Perspicacia de profeta"] = {
1272359,
},
["Visión expansiva"] = {
1272363,
},
["Espíritu ferviente"] = {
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
["Fervor sagrado"] = {
1272666,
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
["Grifo de Tarjasenda"] = {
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
["Halo de locuralba"] = {
1276399,
1276427,
1276436,
1276468,
1276470,
},
["La última luz"] = {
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
["Fisura dimensional"] = {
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
["Recoger estandarte"] = {
1277040,
},
["Estandarte andrajoso"] = {
1277041,
},
["Planar estandarte"] = {
1277100,
},
["Celda de estandarte elegida por función"] = {
1277111,
},
["Invocar celda de estandarte"] = {
1277113,
},
["Aguja escarlata de Benthar"] = {
1278765,
1287462,
},
["[DNT] Chloe Test 2"] = {
1278889,
},
["Canaliza el cosmos"] = {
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
["Liadrin's Beam [DNT]"] = {
1279807,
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
["Picada relámpago"] = {
1281605,
},
["Punición abrasadora"] = {
1281657,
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
["Explosión floreciente"] = {
1282162,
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
["Desdén del guardián"] = {
1282750,
1282751,
},
["Detonación de Luz"] = {
1282868,
},
["Fragmento de luz quebrada"] = {
1283379,
},
["Bloodsoaked FX"] = {
1284653,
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
["Sudario negro"] = {
1285685,
},
["Medianoche perpetua"] = {
1285722,
1285723,
1287447,
},
["Corriente aniquiladora"] = {
1285827,
},
["Recuerdos de Alleria"] = {
1286142,
1286143,
},
["Bendición de vigor"] = {
1286273,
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
["Snakeoid Brute Eating Animation [DNT]"] = {
1288940,
},
["Dar un bocado"] = {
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
["Ataduras cósmicas"] = {
1294041,
},
["Cuásar giratorio"] = {
1294750,
1294751,
},
["Arenas pululantes"] = {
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
["Efluvio regenerativo"] = {
1293274,
1293280,
},
["Ola de choque galáctica"] = {
1294951,
},
["Grito reverberante"] = {
1294861,
},
["Condena"] = {
1295029,
},
["Restauración de esencia"] = {
1295134,
1295164,
},
["Escudo de masa"] = {
1295136,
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
["[DNT] Holy Hands"] = {
1296077,
1296078,
1302369,
},
["[DNT] Holy Arcane Hands"] = {
1296079,
},
["Luximadera abrasadora"] = {
1296735,
},
["Explosión de luz abrasadora"] = {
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
["Palabra de poder: escudo (Visión expansiva)"] = {
1300008,
},
["Edicto implacable"] = {
1300662,
},
["Salva de saetas de luz"] = {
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
["Desterrar la oscuridad"] = {
1305429,
},
["Vigor renovado"] = {
1306118,
},
["Poder divino: Tormenta"] = {
1306159,
},
["Zancada del Vacío"] = {
1307163,
1307217,
},
["Velo del Vacío aniquilador"] = {
1307283,
1307323,
},
["Acometida ferviente"] = {
1307540,
1312373,
},
["Himno de los indestructibles"] = {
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
["Espada fénix luminiscente"] = {
1310255,
1310258,
},
["Luz de Jan'alai"] = {
1312018,
},
["Espadas divinas"] = {
1312377,
1312379,
1312382,
},
["Gracia divina"] = {
1313377,
1313427,
1313430,
},
["Aura de autoridad"] = {
1316391,
},
["Tormenta sagrada"] = {
1316510,
1316512,
},
["Pisotón divino"] = {
1316821,
},
["Oleada de convicción"] = {
1316822,
1316823,
1316824,
1316854,
},
["Plegaria colérica"] = {
1317884,
},
["Senda justiciera"] = {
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
["Runa de masa crítica"] = {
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
