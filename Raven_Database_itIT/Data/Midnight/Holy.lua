local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Tocco della Morte"] = {
292368,
460365,
},
["Parola del Potere: Scudo"] = {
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
["Avanguardia"] = {
1268810,
},
["Blocco"] = {
210223,
},
["Caduta Lenta"] = {
88473,
},
["Rinnovamento"] = {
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
["Provocazione"] = {
263739,
},
["Pozione di Cura"] = {
40535,
},
["Aura della Devozione"] = {
465,
},
["Protezione Divina"] = {
498,
13007,
27779,
174967,
174968,
174987,
403876,
1261559,
},
["Depurazione"] = {
527,
232084,
232087,
240166,
299258,
},
["Dissoluzione Magica"] = {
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
["Punizione"] = {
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
["Trasparenza"] = {
327821,
},
["Preghiera di Cura"] = {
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
1244916,
},
["Mano Celestiale"] = {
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
["Scudo Divino"] = {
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
["Primo Soccorso"] = {
7162,
},
["Rinvigorimento"] = {
8065,
},
["Zelo"] = {
269571,
269937,
305771,
429409,
1329430,
},
[""] = {
245438,
246097,
257311,
276033,
282510,
284647,
},
["Martello della Giustizia"] = {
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
["Benedizione della Protezione"] = {
1022,
41450,
},
["Benedizione della Libertà"] = {
1044,
262618,
299256,
305395,
},
["Sacrificio"] = {
1050,
},
["Intelletto Arcano"] = {
367803,
},
["Sega Circolare Brandicenere"] = {
1609,
},
["Levitazione"] = {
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
["Resurrezione"] = {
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
["Parola Sacra: Serenità"] = {
2050,
222088,
243272,
255354,
265173,
267570,
290111,
430546,
},
["Cura"] = {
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
["Cura Rapida"] = {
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
["Eliminazione"] = {
365298,
},
["Guarigione"] = {
36968,
74194,
},
["Folgore"] = {
362317,
},
["Biasimo"] = {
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
["Brama di Sangue"] = {
37472,
},
["Bruciatura"] = {
367571,
},
["Scatto"] = {
362318,
},
["Tiro"] = {
245328,
250390,
253332,
366406,
1248261,
},
["Sol L"] = {
3120,
},
["Saggezza"] = {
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
["Consumo di Pozione"] = {
3359,
9956,
321257,
},
["Consumo di Pozione Minore"] = {
3368,
},
["Falciata"] = {
300110,
},
["Pozione di Mana"] = {
32453,
},
["Detonazione"] = {
360176,
360177,
360528,
363723,
364330,
366014,
},
["Ricostruzione"] = {
50985,
61315,
},
["Piazzamento Stendardo"] = {
1277100,
1277187,
},
["Jeff Dummy 1"] = {
4504,
},
["Jeff Dummy 2"] = {
4505,
},
["Dissoluzione di Massa"] = {
32375,
32592,
38082,
39897,
72734,
311663,
},
["Teletrasporto"] = {
366327,
},
["Rifornimento"] = {
4961,
},
["Purificazione"] = {
4987,
28788,
29380,
32400,
39078,
57767,
66116,
173167,
216384,
251657,
262310,
311715,
350468,
413393,
425533,
425554,
430550,
444546,
448787,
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
["Cucina di Dolcetto"] = {
5174,
},
["Furia"] = {
305773,
},
["Esplosione"] = {
233015,
},
["Totem del Flusso Vitale"] = {
87736,
145388,
195024,
},
["Percezione Non Morti"] = {
5502,
},
["Scomparsa"] = {
140617,
141024,
},
["Calpestamento"] = {
289212,
},
["Flusso Vitale"] = {
227578,
},
["Benedizione di Aman"] = {
5862,
},
["Scarica delle Fiamme"] = {
1251724,
},
["Rivincita"] = {
37517,
},
["Istinto di Sopravvivenza"] = {
37501,
},
["Anima Indebolita"] = {
6788,
},
["Benedizione del Sacrificio"] = {
6940,
199448,
},
["Ingabbiamento"] = {
7081,
},
["Difesa di Marefiero"] = {
7120,
},
["Urto Vile"] = {
417640,
},
["Redenzione"] = {
7328,
39794,
290784,
355729,
428233,
461534,
},
["Healing Aura (TEST)"] = {
7331,
},
["Fuoco"] = {
263701,
268332,
271926,
},
["Dominazione"] = {
37529,
},
["Cura Fraterna"] = {
26565,
},
["Dardo del Vuoto"] = {
231688,
1228330,
1251883,
1253748,
1260196,
1307151,
},
["Lancio della Pozione"] = {
7638,
},
["Calore"] = {
441112,
441118,
},
["Eruzione Benefica"] = {
343883,
344427,
},
["Intelletto"] = {
60234,
},
["Agilità"] = {
60233,
},
["Forza"] = {
60229,
},
["Aura di Devozione"] = {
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
["Fantasma"] = {
114239,
335986,
},
["Aculeo di Mana"] = {
8358,
},
["Purezza"] = {
8361,
},
["Lingua Curativa"] = {
8595,
},
["Heal Visual (DND)"] = {
8596,
},
["Vendetta"] = {
39445,
66865,
66889,
},
["Cambio Fase"] = {
1256245,
},
["Scudo di Fulmini"] = {
28820,
},
["Aura di Castigo"] = {
8990,
13008,
79976,
165746,
},
["Scudo"] = {
67631,
217727,
369019,
412132,
434394,
},
["Cura Personale"] = {
39321,
},
["Energizzazione"] = {
188544,
},
["Fenditura Sacra"] = {
9176,
},
["Punizione Sacra"] = {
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
["Incatena Orrore"] = {
9484,
},
["Isolamento"] = {
1259440,
},
["Tempesta di Lame"] = {
189300,
342817,
342857,
},
["Libertà"] = {
429023,
429024,
429025,
},
["Guarigione Personale"] = {
9777,
},
["Scudo Benedetto"] = {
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
["Autodistruzione"] = {
367201,
},
["Spadone Campione di Verargento"] = {
414694,
414697,
},
["Infusione di Potere"] = {
10060,
37274,
54521,
122860,
173040,
265314,
},
["Repulsione del Male"] = {
10326,
145067,
},
["Risveglio"] = {
248033,
414193,
414195,
414196,
},
["Mitragliatrice"] = {
311579,
311596,
},
["Effetto di Luce di Uther"] = {
10368,
},
["Detonazione Arcana"] = {
378314,
},
["Manto di Morte"] = {
10848,
27978,
33900,
36978,
71913,
282114,
315065,
},
["Spirito di Kirith"] = {
10853,
},
["Fiamme del Caos"] = {
39055,
},
["Chiamata di Thund"] = {
11024,
},
["Rigenerazione"] = {
23396,
37460,
40097,
374290,
374295,
374300,
374302,
1217907,
},
["Resistenza"] = {
1249542,
},
["Incatena Non Morto"] = {
11444,
40135,
},
["Detonazione di Antu'sul"] = {
11891,
},
["Ondata di Cura di Antu'sul"] = {
11895,
},
["Debilitazione"] = {
139966,
140046,
},
["Soppressione"] = {
360332,
1284932,
1284934,
1286276,
},
["Illuminazione"] = {
431423,
},
["Risucchio di Vita"] = {
133807,
},
["Frantumazione"] = {
231016,
362056,
},
["Torcia"] = {
227966,
227977,
},
["Impatto"] = {
1261330,
},
["Evocazione: Cavallo da Guerra"] = {
13819,
},
["Parola del Potere: Fermezza"] = {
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
["Sigillo di Sacrificio"] = {
13903,
},
["Punisci Demone"] = {
13907,
},
["Luce Sacra"] = {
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
271678,
271679,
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
["Assalto Sacro"] = {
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
["Item - Purify"] = {
14129,
},
["Assalto del Crociato"] = {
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
["Luce Rovente"] = {
63018,
63023,
65120,
65121,
192288,
196811,
220166,
222098,
222099,
247059,
358525,
406639,
407478,
409469,
436587,
436588,
439349,
439350,
456081,
456936,
1246229,
1265763,
1265766,
1265769,
1265775,
1265779,
1268997,
1280134,
},
["Fuoco Sacro"] = {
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
["Sigillo del Regolamento di Conti"] = {
15277,
15346,
},
["Effetto di Sigillo del Regolamento di Conti"] = {
15278,
15347,
},
["Consumo di Pozione di Cura"] = {
15503,
15504,
54633,
62822,
97689,
262635,
320229,
326087,
},
["Forza di Volontà"] = {
365177,
365217,
365228,
366848,
368913,
},
["Carica di Scudo"] = {
31863,
},
["Barriera di Luce"] = {
423588,
469312,
},
["Martello del Giudice"] = {
149962,
154218,
157796,
157797,
},
["Guarigione Oscura"] = {
16588,
17613,
30528,
41938,
49204,
59252,
71020,
},
["Invulnerabilità Personale"] = {
16621,
},
["Serenità"] = {
221476,
},
["Esorcismo"] = {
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
442179,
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
["Sigillo di Protezione"] = {
17177,
},
["Morso"] = {
1290110,
},
["Martello del Crociato"] = {
17286,
},
["Dominio"] = {
133629,
133633,
},
["Castigo"] = {
1256133,
1278108,
1278109,
},
["Scudo del Castigo"] = {
17496,
},
["Tossina del Calderone Alterata"] = {
17650,
},
["Decrease Mana Cost - Shadow"] = {
17916,
},
["Adrenalina Ardente"] = {
262692,
262700,
},
["Fendente Sacro"] = {
18819,
96097,
},
["Energia Oscura"] = {
229854,
1231002,
},
["Cura dell'Uccisione"] = {
18984,
},
["Impeto Improvviso"] = {
363743,
364058,
},
["Preghiera Disperata"] = {
19236,
290109,
},
["Rovina Imminente"] = {
364348,
387158,
},
["Aura di Resistenza"] = {
19726,
},
["Lampo di Luce"] = {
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
["Ispirazione"] = {
215962,
361950,
},
["Bomba Arcana"] = {
102460,
113848,
},
["Penitenza"] = {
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
["Giudizio"] = {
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
["Windsor Reading Tablets DND"] = {
20358,
},
["Folgore Sacra"] = {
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
["Armageddon"] = {
360851,
},
["Giustizia del Gran Signore"] = {
20683,
},
["Esplosione Sacra"] = {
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
["Parola del Potere: Scudo 500"] = {
20706,
},
["Spirito di Redenzione"] = {
27827,
215769,
255274,
290114,
292055,
},
["Triage"] = {
111399,
111586,
240137,
},
["Scudo Sacro"] = {
20925,
145766,
1248674,
1248738,
1255737,
},
["Spirito della Cura Maggiore"] = {
20936,
},
["Iperresurrezione 4 s"] = {
20937,
},
["Increased Critical Holy"] = {
21092,
},
["Berserk"] = {
59620,
},
["Spirito della Benedizione"] = {
21744,
},
["Araldo della Legge"] = {
165909,
216527,
246807,
246867,
},
["Punizione del Giudizio"] = {
21889,
},
["Cura Maggiore"] = {
22009,
29564,
33324,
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
["Spirito Guaritore Canalizzato"] = {
22011,
97717,
},
["Spirito Guaritore"] = {
22012,
42317,
42318,
44535,
69759,
88333,
108171,
156758,
156763,
305122,
},
["Circolo di Guarigione"] = {
22458,
41455,
49306,
61964,
125291,
204883,
252920,
},
["Richiamo"] = {
299094,
302141,
303797,
303799,
342187,
343423,
1261697,
1261702,
},
["Furia del Lupo Bianco"] = {
22751,
},
["Sfinimento Febbrile"] = {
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
["Evocazione: Gran Destriero"] = {
23214,
183822,
250385,
},
["Benedizione"] = {
287643,
288856,
},
["Rabbia Demoniaca"] = {
474197,
},
["Aura Ardente"] = {
38841,
39839,
},
["Detonazione Sacra"] = {
23269,
59700,
198033,
224025,
241470,
448150,
},
["Benedizione della Protezione Migliorata"] = {
23415,
},
["Eroismo"] = {
23682,
37471,
},
["Salvezza dei Piccatonante"] = {
23693,
},
["Luce Accecante"] = {
105421,
115750,
215260,
216692,
428169,
428170,
1258514,
1313376,
},
["Cura dello Scudo"] = {
23781,
},
["Cura Intensa"] = {
23954,
24208,
24209,
25807,
28306,
33387,
54337,
62809,
},
["Requiem della Furia del Sangue"] = {
23964,
},
["Cura Istantanea"] = {
23965,
},
["Potere Antico"] = {
23979,
},
["Esplosione di Purificazione"] = {
24022,
},
["Decapitazione"] = {
1224840,
},
["Martello dell'Ira"] = {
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
["Rinascita"] = {
24341,
93799,
96484,
351245,
},
["Scarica di Energia"] = {
365835,
381308,
},
["Cannone"] = {
1233990,
},
["Dissoluzione Superiore"] = {
24997,
},
["Quest - Self Healing from resurrect"] = {
25155,
},
["Scudo di Rajaxx"] = {
25282,
},
["Consumo"] = {
473662,
1222244,
1222307,
1235158,
1261710,
},
["Urto"] = {
25515,
},
["Aura del Comando"] = {
25516,
},
["Rigorosità"] = {
25771,
1246391,
1258978,
},
["Giusta Furia"] = {
25780,
25781,
178395,
187218,
},
["Dissoluzione"] = {
25808,
253525,
253526,
359608,
},
["Preghiera di Elune"] = {
25841,
},
["Occhio per Occhio"] = {
25997,
469311,
},
["Rivendicazione"] = {
26017,
36002,
251569,
254738,
441090,
441091,
},
["In Cerca di Giustizia"] = {
199570,
},
["Spazzata"] = {
1239088,
},
["Raggio Oculare"] = {
190231,
202774,
202777,
210055,
},
["Tenuta Feroce dell'Eterna Giustizia"] = {
26975,
},
["Cura dell'Oracolo"] = {
26170,
},
["Rintanamento"] = {
1304972,
},
["Consacrazione"] = {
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
216200,
216220,
216221,
221645,
221730,
233390,
233903,
236730,
236731,
236732,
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
371708,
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
["Corona di Sangue"] = {
26606,
},
["Cuore Infranto"] = {
75924,
},
["Risolutezza del Guerriero"] = {
27418,
27419,
},
["Ira del Crociato"] = {
27499,
},
["Completo da Battaglia di Ferrotela"] = {
27733,
},
["Tempesta Furiosa"] = {
27775,
},
["Energizzazione dell'Armatura per Cacciatori"] = {
27786,
},
["Energizzazione delle Armature per Ladri"] = {
27788,
},
["Detonazione del Vuoto"] = {
1269613,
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
["Fermezza"] = {
109723,
},
["Sospensione"] = {
27985,
},
["Rimuovi Malattia"] = {
28133,
},
["Picco Energetico"] = {
453109,
453112,
454342,
467824,
},
["Ascesa"] = {
463003,
},
["Brandicenere"] = {
57544,
180324,
},
["Urlo di Guerra del Generale"] = {
28418,
28419,
28420,
},
["Distruzione"] = {
218903,
254279,
254380,
366199,
1246720,
1283029,
},
["Furia di Brandicenere"] = {
43225,
181758,
181759,
181777,
181778,
},
["Giudizio della Luce"] = {
57774,
183778,
183811,
196941,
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
["Potere Sacro"] = {
28790,
28791,
28793,
28795,
},
["Epifania"] = {
28804,
},
["Armatura della Fede"] = {
28810,
},
["Fiamme Purificatrici"] = {
107835,
109847,
109849,
192563,
192565,
192569,
},
["Dono dei Naaru"] = {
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
["Ira Sacra"] = {
28883,
32445,
52836,
53638,
57466,
69934,
202275,
227823,
343154,
},
["Cura Inferiore"] = {
29170,
},
["Benedizione Superiore del Vigore"] = {
29381,
33564,
43940,
},
["Sigillo del Comando"] = {
29385,
41469,
42058,
57769,
57770,
66004,
},
["Giudizio del Comando"] = {
29386,
32778,
33554,
41368,
41470,
66005,
71551,
},
["Suolo Sacro"] = {
29512,
210576,
210580,
210584,
210594,
210597,
433391,
435192,
435197,
435200,
},
["Sovraccarico"] = {
237722,
248812,
365596,
365600,
367316,
},
["Benedizione di Lordaeron"] = {
30238,
},
["Raggio Fatuo"] = {
1223539,
},
["Elmetto Incantato del Caposquadra"] = {
30515,
},
["Redenzione del Caduto"] = {
30553,
228858,
},
["Eredità del Re della Montagna"] = {
30559,
},
["Lame Danzanti"] = {
391374,
391378,
},
["Ardimento"] = {
30841,
},
["Amore Eterno"] = {
30878,
},
["Devozione"] = {
30887,
443126,
1246802,
},
["Passione Accecante"] = {
30890,
},
["Martello della Rivendicazione"] = {
31008,
},
["Sovraccarico del Nucleo"] = {
364963,
},
["Riparazione"] = {
186478,
},
["Salvezza"] = {
31745,
33790,
35360,
269108,
441149,
1316490,
1316491,
1316492,
1316493,
},
["Dardo Sacro"] = {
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
["Giusta Difesa"] = {
31789,
},
["Giudizio della Verità"] = {
31804,
},
["Maestria dell'Aura"] = {
31821,
317929,
412629,
},
["Fervido Difensore"] = {
66235,
},
["Ira Vendicatrice"] = {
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
["Scudo del Vendicatore"] = {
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
["Aura del Crociato"] = {
32223,
328557,
374269,
},
["Rianimazione Personale"] = {
32343,
},
["Cura Combinata"] = {
32546,
290112,
368276,
},
["Artiglio della Giustizia"] = {
32654,
39229,
},
["Benedizione della Luce"] = {
32770,
48183,
54323,
71773,
71797,
71870,
71872,
},
["Vendetta dello Spirito"] = {
96493,
96494,
},
["Probabilità di Rigenerare Salute all'Impatto"] = {
32844,
},
["Eroismo Inferiore"] = {
32845,
},
["Ripristino del Mana"] = {
39556,
39598,
},
["Retroazione"] = {
198412,
},
["Giudizio del Regolamento di Conti"] = {
32917,
},
["Preghiera di Guarigione"] = {
33076,
33110,
41635,
225275,
245451,
245452,
245453,
},
["Vigilanza del Colosso"] = {
33090,
},
["Parola del Potere Superiore: Scudo"] = {
33147,
},
["Soppressione del Dolore"] = {
33206,
69910,
122844,
129035,
},
["Cura d'Ombra"] = {
37456,
},
["Ira di Murmur"] = {
33329,
33331,
},
["Detonazione Soppressiva"] = {
33332,
},
["Scintilla Sacra"] = {
131567,
},
["Marchio della Conquista"] = {
33504,
39557,
39599,
},
["Marchio della Sfida"] = {
33513,
},
["Marchio della Rivendicazione"] = {
33523,
},
["Scudo Riflettente"] = {
33619,
41475,
345122,
428150,
428151,
464240,
},
["Risonanza"] = {
1249582,
},
["Giudizio delle Fiamme"] = {
33731,
},
["Guscio di Roccia"] = {
33810,
},
["Cura Bersaglio"] = {
33910,
183323,
},
["Guarigione Maggiore"] = {
328295,
},
["Pioggia del Caos"] = {
40948,
220943,
},
["Anima Vincolata"] = {
34020,
},
["Detonazione delle Braci"] = {
343540,
343541,
347562,
347563,
},
["Crescita Rigogliosa"] = {
264126,
},
["Benedizione dei Cercatori del Sole"] = {
34222,
},
["Tocco Sacro"] = {
34218,
},
["Collasso"] = {
363408,
364038,
366309,
366312,
},
["Infusione della Gemma del Sangue"] = {
34379,
},
["Valore"] = {
1269179,
},
["Eco della Tempesta"] = {
191108,
},
["Evocazione: Gran Destriero Thalassiano"] = {
34767,
},
["Evocazione: Cavallo da Guerra Thalassiano"] = {
34769,
},
["Legami Condivisi"] = {
34788,
41363,
},
["Parola Sacra: Santificazione"] = {
34861,
243283,
255352,
265177,
},
["Beneficio di Limombroso"] = {
34871,
},
["Benedizione di A'dal"] = {
175442,
},
["Ustione Solare"] = {
431413,
431414,
431415,
},
["Cremazione"] = {
1303163,
},
["Infusione"] = {
62993,
235271,
},
["Nova del Caos"] = {
190246,
},
["Metamorfosi Demoniaca"] = {
162264,
187827,
189743,
223903,
226681,
},
["Raggio della Morte"] = {
134223,
134233,
136172,
136173,
},
["Purifica Elementale"] = {
36461,
},
["Cura del Sangue"] = {
36476,
},
["Energia"] = {
1263873,
1263875,
1285714,
1287446,
},
["Esilio di Shattrath"] = {
36642,
36671,
},
["Detonazione della Morte"] = {
92490,
},
["Raffica di Dardi Sacri"] = {
36743,
38838,
},
["Barriera Folgorante"] = {
337824,
},
["Stordimento Perpetuo"] = {
36877,
},
["Ira di Xi'ri"] = {
36944,
},
["Marchio Mortale"] = {
455863,
},
["Danni Aggiuntivi da Sacro 40"] = {
37139,
},
["Giudizio Migliorato"] = {
405461,
},
["Luce Divina"] = {
37196,
135403,
216008,
},
["Energizzato"] = {
151226,
362326,
},
["Legame Curativo"] = {
37382,
},
["Assalto Feroce"] = {
81460,
},
["Cure"] = {
37455,
1270812,
1286146,
},
["Lancia Sacra"] = {
37459,
326686,
},
["Lame Rotanti"] = {
37515,
},
["Luce Bruciante"] = {
37552,
75114,
75115,
75116,
75117,
75194,
323069,
419722,
423051,
446657,
1225525,
},
["Marchio della Luce"] = {
37555,
37557,
1258226,
},
["Rinnovo Istantaneo"] = {
37563,
},
["Flessibilità"] = {
37565,
},
["Contusione Sacra"] = {
37572,
},
["Detonazione del Caos"] = {
76674,
76681,
},
["Distese d'Ossa - Filmato della Resurrezione"] = {
37755,
},
["Karazhan - Chess NPC Action - Shadow Mend"] = {
37824,
},
["Visione Santa"] = {
37959,
},
["Sigillo del Sangue"] = {
38008,
41459,
111348,
111351,
},
["Spavalderia"] = {
38349,
},
["Aspirazione d'Essenza"] = {
38395,
},
["Detonazione Mentale Migliorata"] = {
319899,
},
["Protezione di Elune"] = {
218798,
218804,
},
["Lord Corruptor Shroud"] = {
38577,
},
["Vilfendente"] = {
418256,
},
["Elisir Mostruoso"] = {
38871,
},
["Voracità"] = {
366190,
366191,
368464,
1217610,
1288123,
},
["Instabilità Elementale"] = {
411127,
},
["Guarigione dell'Ombra"] = {
195591,
202440,
},
["Visuale Scacchiera"] = {
39390,
},
["Aura dell'Ira"] = {
1248449,
1248450,
},
["Lancio Lama"] = {
188667,
211813,
},
["Luce dei Naaru"] = {
39831,
39832,
41394,
151257,
183943,
183963,
184395,
222122,
},
["Copia di Rigenero della Salute"] = {
39867,
},
["Rapidità Fuoco Celeste"] = {
39958,
39959,
},
["Cosmetic - Ghost Visual Dummy(JZB)"] = {
40131,
},
["Meditazione Profonda"] = {
193754,
},
["Ira Divina"] = {
41472,
},
["Monile da Difensore del Tempio Nero"] = {
40444,
},
["Vigore del Difensore"] = {
40456,
},
["Giudizio Duraturo"] = {
40472,
},
["Espulsione"] = {
362173,
362316,
403309,
403371,
},
["Urto del Caos"] = {
197599,
},
["Assalto del Caos"] = {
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
["Purificazione Shivan"] = {
40769,
},
["Aura Prismatica: Sacro"] = {
40897,
},
["Consumo Anima"] = {
1266301,
},
["Assalto Sonico"] = {
41168,
},
["Lancio Scudo"] = {
238038,
238251,
238303,
293894,
},
["Guscio della Vita"] = {
41381,
},
["Confusione"] = {
181470,
},
["Pazzia"] = {
139382,
},
["Benedizione di Difesa Magica"] = {
41451,
},
["Aura di Resistenza Cromatica"] = {
41453,
},
["Giudizio del Sangue"] = {
41461,
},
["Punizione Potenziata"] = {
41471,
97510,
},
["Rilascio dell'Anima"] = {
41542,
},
["Fiamma Purificatrice"] = {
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
["Canalizzazione Spirito"] = {
41592,
},
["Vilrabbia 3"] = {
41625,
},
["Luce Corrotta"] = {
41965,
184629,
},
["Cura Spirituale"] = {
42025,
},
["Protezione"] = {
154592,
},
["Stella Cadente"] = {
223679,
223694,
366211,
366213,
1246948,
1295133,
},
["Pace di Ogri'la"] = {
42691,
},
["Luce Brillante"] = {
182104,
327510,
},
["Benedizione Superiore dei Re"] = {
43223,
},
["Dissoluzione di Massa - Cosmetico"] = {
43241,
},
["Vuoto"] = {
1244291,
},
["Lucidità Mentale"] = {
137288,
137323,
137331,
},
["Sangue di Troll"] = {
43821,
},
["Sei uno Zombi!"] = {
43869,
},
["Cauterizzazione"] = {
78183,
},
["Preghiera di Fermezza"] = {
43939,
},
["Assalto del Crociato Migliorato"] = {
383254,
},
["Sigillo d'Ira"] = {
44480,
44481,
45095,
45096,
46030,
46031,
386905,
386911,
},
["Giudizio dell'Ira"] = {
44482,
45337,
46033,
},
["Raccolta"] = {
1217707,
1217820,
},
["Protezione Vitale"] = {
44578,
},
["Morte Ingannata"] = {
45181,
},
["Volontà Focalizzata"] = {
45242,
426401,
},
["Beatitudine"] = {
45403,
},
["Difesa della Luce"] = {
45432,
},
["Salvezza della Luce"] = {
45478,
},
["Ira della Luce"] = {
45479,
134768,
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
["Forza della Luce"] = {
45480,
},
["Energia Negativa"] = {
230329,
},
["Singolarità"] = {
362207,
362213,
363773,
365667,
},
["Sacrificio di Anveena"] = {
46474,
},
["Forma Sacra"] = {
46565,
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
["Luce Fiammeggiante"] = {
67247,
67254,
},
["Ira di Elune"] = {
202912,
202917,
238519,
},
["Egida Divina"] = {
47753,
},
["Estasi"] = {
47536,
1256849,
1256851,
1256853,
1257128,
1286687,
1286688,
},
["Contrizione"] = {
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
["Estrazione di Potenza"] = {
227503,
227961,
227973,
227974,
227975,
227976,
229577,
},
["Dispersione"] = {
286894,
},
["Disciplina degli Scudi"] = {
47755,
197045,
},
["Spirito Custode"] = {
47788,
48153,
97983,
122845,
255312,
},
["Fuoco Interiore"] = {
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
["Fuoco Virtuoso"] = {
335481,
1227162,
1307443,
1307446,
1307447,
},
["Aura Guaritrice"] = {
1246184,
1246221,
},
["Raggio Curativo"] = {
52011,
},
["Disintegrazione"] = {
359338,
1251649,
},
["Assalto del Guardiano"] = {
368460,
},
["Martello del Virtuoso"] = {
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
["Ira Rovente"] = {
254026,
254029,
},
["Rottura del Mana"] = {
203704,
},
["Consacrazione Furente"] = {
50915,
},
["Materia Oscura"] = {
1256307,
1256308,
},
["Benedizione di Zim'Abwa"] = {
51265,
},
["Dardo del Caos"] = {
77069,
156975,
163308,
205121,
211571,
235951,
},
["Volontà Incrollabile"] = {
182496,
182497,
182531,
373456,
},
["Benedizione di Zim'Torga"] = {
51729,
51749,
},
["Benedizione di Zim'Rhuk"] = {
52051,
},
["Tempratura"] = {
1268828,
},
["Soppressione della Rigenerazione Salute Veicolo PvP"] = {
52455,
},
["Arthas Acchiappazombi"] = {
52562,
},
["Scudo del Vuoto"] = {
443254,
},
["Accelerazione"] = {
55742,
},
["Rinnovamento Metallico"] = {
52774,
59160,
},
["Punizione di Valroth"] = {
52926,
},
["Immunità di Akali"] = {
52982,
},
["Stordimento di Akali"] = {
52989,
},
["Rituale dell'Annientamento di Akali"] = {
52993,
},
["Convocation at Zol'Heb: Removef Akali's Stun"] = {
53010,
},
["Raffica Caricata"] = {
368169,
},
["Trappola Instabile"] = {
286911,
},
["Energia Instabile"] = {
365229,
365255,
},
["Ira Consacrata"] = {
53376,
171648,
317866,
326731,
},
["Tempesta Divina"] = {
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
["Faro di Luce"] = {
53563,
53652,
177168,
177174,
295724,
295725,
},
["Infusione di Luce"] = {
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
["Scudo del Virtuoso"] = {
53600,
132403,
264112,
290491,
415091,
420094,
1251859,
1270616,
},
["Guizzo"] = {
1255533,
1255550,
1269222,
1271951,
},
["Degenerazione"] = {
364073,
364092,
},
["Luce dell'Alba"] = {
85222,
185984,
210376,
295710,
295712,
295736,
},
["Faro della Luce"] = {
53651,
177173,
465402,
},
["Simbolo dell'Ammazzamostri"] = {
54063,
},
["Acqua Santa dell'Ammazzamostri"] = {
54086,
},
["Santuario del Creatore"] = {
54166,
},
["Scarica"] = {
366566,
},
["Saggezza d'Argento"] = {
54419,
},
["Gloria d'Argento"] = {
54492,
},
["Ali Rapide"] = {
296128,
},
["Fiamma Divina"] = {
54968,
},
["Liberazione"] = {
399291,
441163,
441164,
1242230,
},
["Durata Paura Ridotta del 10%"] = {
55357,
},
["Durata Silenziamento Ridotta del 10%"] = {
55366,
},
["Rapidità Aria Fulgida"] = {
55379,
55380,
},
["Furia d'Argento"] = {
55748,
},
["Benedizione del Vigore"] = {
56520,
79977,
93744,
133535,
165747,
1286273,
},
["Benedizione della Saggezza"] = {
56521,
175365,
266502,
},
["Benedizione dei Re"] = {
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
["Fiamme Ribollenti"] = {
405355,
},
["Rivivificazione"] = {
228171,
},
["Recupero"] = {
234399,
362052,
},
["Condanna"] = {
57377,
1290151,
1290155,
1290156,
1290157,
},
["Regolamento di Conti"] = {
57415,
173313,
175366,
247676,
247677,
284449,
343724,
392885,
},
["Repulsione del Male Superiore"] = {
57546,
},
["Mutamento Crepuscolare"] = {
106368,
},
["Raggio di Luce"] = {
57772,
179147,
},
["Visuale Dono dei Naaru"] = {
57901,
163439,
},
["Luce Empia"] = {
58153,
},
["Martello dell'Ingiustizia"] = {
58154,
},
["Iperattività"] = {
129794,
},
["Volontà di Sopravvivenza"] = {
295339,
},
["Aura Stendardo del Flagello"] = {
60023,
},
["Essenza di Stoffa Finissima"] = {
60218,
},
["Superiorità"] = {
60235,
},
["Carta di Lunacupa: Illusione"] = {
60242,
},
["Ascensione"] = {
161862,
205287,
232330,
},
["Heart Explosion Effects"] = {
60532,
},
["Rivincita del Crepuscolo"] = {
60639,
},
["Zombi Muore"] = {
61454,
},
["Sguardo Rabbioso"] = {
61695,
},
["Potenza Opprimente"] = {
425017,
425018,
425022,
},
["Imposizione della Sfida"] = {
62124,
210487,
},
["Frantumazione Cosmica"] = {
366689,
},
["Scudo Runico"] = {
227594,
227595,
227596,
227597,
227598,
},
["Raffica di Missili"] = {
303156,
},
["Parola del Potere: Barriera"] = {
62618,
81782,
204756,
204760,
},
["Giustizia"] = {
181708,
},
["Anima e Corpo"] = {
65081,
224098,
441470,
},
["Scintilla della Vita"] = {
64210,
},
["Benedizione dei Re Antichi"] = {
186515,
},
["Kit di Primo Soccorso"] = {
64660,
},
["Cuore del Generale"] = {
64765,
},
["Inno Divino"] = {
64843,
64844,
},
["Guarigione Sacra"] = {
64891,
196781,
391154,
391156,
},
["Simbolo di Speranza"] = {
64901,
265144,
},
["Matrice di Difesa"] = {
245259,
368021,
},
["A Caccia"] = {
1246167,
1246168,
1246169,
},
["Bomba Luminosa"] = {
65598,
},
["Santo"] = {
65628,
},
["Eruzione Bianca"] = {
1251621,
},
["Bomba Curativa"] = {
69361,
69554,
88394,
88395,
},
["Chiaro di Luna"] = {
425004,
425006,
},
["Imposizione della Protezione"] = {
66009,
87772,
150630,
151703,
},
["Imposizione della Libertà"] = {
66115,
},
["Chiamata Elementale"] = {
172830,
},
["Radiosità"] = {
66862,
66935,
90311,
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
["Cavallo da Guerra d'Argento"] = {
66907,
},
["Fontana della Luce"] = {
67194,
71864,
71866,
102405,
},
["Pioggia di Luce"] = {
67196,
67197,
102406,
102407,
1240152,
1260612,
},
["Meditazione Finale"] = {
67255,
},
["Mana Mana"] = {
67666,
},
["Eletto"] = {
67703,
67708,
67772,
67773,
},
["Rigenera Vortice"] = {
67707,
},
["Glifo - Assalto del Tuono"] = {
115942,
},
["Scudo del Vendicatore di Dan"] = {
68551,
},
["Forza della Segale"] = {
68578,
},
["Destabilizzazione"] = {
359688,
372632,
},
["Pozzo di Luce Instabile"] = {
68993,
},
["Luce Scatenata"] = {
68997,
68999,
264652,
264654,
},
["Impalato"] = {
1253879,
1265842,
1266621,
},
["Benedizione dei Re Dimenticati"] = {
69378,
72586,
},
["Favore della Luce"] = {
69382,
},
["Soggiogamento"] = {
1239762,
},
["Cura Cauterizzante"] = {
69733,
69734,
284973,
285026,
},
["Instabilità"] = {
362584,
},
["Evocazione: Kodo dei Campioni del Sole"] = {
69820,
},
["Evocazione: Gran Kodo dei Campioni del Sole"] = {
69826,
},
["Redento"] = {
290792,
},
["Aura di Minaccia 1%"] = {
70115,
74500,
79233,
},
["Vincolo Oscuro"] = {
139358,
},
["Lancia Impalante"] = {
71443,
},
["Marchio Nero"] = {
142037,
},
["Vendetta della Luce"] = {
251080,
288631,
1251666,
1251670,
1251671,
},
["Asserzione"] = {
70760,
},
["Tempesta Divina!"] = {
70769,
},
["Cura Benedetta"] = {
70772,
},
["Sete di Sangue Furiosa"] = {
70877,
202792,
},
["Illuminazione Divina"] = {
71166,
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
["Eco della Luce"] = {
71610,
71641,
1252851,
1252854,
1252855,
1252899,
},
["Martello del Tradimento"] = {
71784,
},
["Aura della Radiosità"] = {
288541,
288543,
},
["Campione Sacro"] = {
71954,
},
["Spirito Indebolito"] = {
72232,
},
["Sbarramento delle Anime"] = {
1277099,
1280307,
1292384,
1292391,
},
["Resurrezione di Massa"] = {
72423,
72429,
113134,
212036,
461532,
1215250,
},
["Infusione Vitale"] = {
315603,
326683,
356188,
},
["Ripristina Anima"] = {
72595,
73650,
},
["Balzo della Fede"] = {
73325,
95751,
97640,
336471,
440206,
441467,
449003,
},
["Evocazione: Elekk dell'Esarca"] = {
73629,
120123,
},
["Evocazione: Grande Elekk dell'Esarca"] = {
73630,
250373,
},
["Runa della Guarigione"] = {
73695,
89548,
198934,
198936,
372591,
},
["Distruzione Anima"] = {
74086,
},
["Uccidi Tutti i Personaggi"] = {
74090,
},
["Supernova"] = {
1232986,
},
["Cantacuore"] = {
74224,
},
["Torrente di Potere"] = {
74241,
},
["Calcaventi"] = {
74243,
},
["Potenziamento del Crepuscolo"] = {
373179,
},
["Scudo di Potenza XL-1"] = {
74458,
},
["Scudo della Luce"] = {
192018,
228162,
249711,
},
["Ira del Crepuscolo"] = {
75019,
75020,
},
["Urto Risonante"] = {
360213,
},
["Inno Risonante"] = {
75322,
75323,
},
["Levitazione della Voce degli Spiriti"] = {
75333,
},
["Rinnovamento Crepuscolare"] = {
75493,
75494,
},
["Resa dei Conti Divina"] = {
75591,
75592,
},
["Sbarramento Crepuscolare"] = {
1281579,
},
["Evoluzione"] = {
454986,
},
["Oblio"] = {
368962,
368963,
368964,
1249077,
},
["Maestria: Baluardo Divino"] = {
317907,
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
["Purificazione Spirituale"] = {
173153,
262350,
},
["Luci Accecanti"] = {
196810,
},
["Eco di Luce"] = {
77489,
1242991,
1243021,
1243022,
1245974,
},
["Portale del Caos"] = {
77607,
},
["Impulso Risonante"] = {
286840,
},
["Fascio Solare"] = {
295521,
295532,
295533,
300660,
300678,
},
["Cura dell'Inserviente Goblin"] = {
78901,
},
["Torrente"] = {
368453,
},
["Incantesimo di Cura dell'Infermiera Goblin"] = {
78962,
},
["Tocco Delicato"] = {
78965,
},
["Sigillo della Rettitudine"] = {
79962,
81454,
130433,
130434,
283682,
343110,
343111,
},
["Aura di Concentrazione"] = {
79963,
81455,
},
["Sigillo della Verità"] = {
79972,
165745,
},
["Uccisione Istantanea"] = {
233218,
},
["Fardello della Corona"] = {
80722,
},
["Sentenza d'Esecuzione"] = {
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
["Arcangelo"] = {
81700,
197862,
},
["Espiazione"] = {
81751,
94472,
194384,
292011,
451577,
451769,
},
["Furia del Paradiso"] = {
81942,
},
["Vulnerabilità"] = {
383891,
},
["Visioni di Agamaggan"] = {
82846,
},
["Spirito di Agamaggan"] = {
82971,
},
["Fiamma Eterna"] = {
156322,
461432,
},
["Sabbie Sfavillanti"] = {
83567,
},
["Oscurità Empia"] = {
84013,
},
["Volo delle Val'kyr"] = {
1252192,
1252516,
},
["Scudo del Crepuscolo"] = {
84052,
},
["Fanatismo"] = {
111376,
269267,
278982,
278989,
1237886,
},
["Dardo Dorato"] = {
84869,
},
["Inquisizione"] = {
84963,
111341,
},
["Verdetto dei Templari"] = {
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
["Velocità della Luce"] = {
85499,
252088,
},
["Raffica di Luce"] = {
455906,
},
["Scoppio Luminoso"] = {
85634,
},
["Forza di Vex'tul"] = {
85635,
},
["Riposo dello Spirito della Terra"] = {
85636,
},
["Parola di Gloria"] = {
85673,
150631,
280098,
315921,
},
["Cielo"] = {
280528,
281433,
},
["Anima Infranta"] = {
1218620,
},
["Guaritore Altruista"] = {
114250,
128863,
469435,
},
["Guardiano Antico"] = {
86657,
97978,
97980,
},
["Guardiano dei Re Antichi"] = {
86659,
174535,
212641,
337851,
393108,
},
["Luce dei Re Antichi"] = {
86678,
},
["Crociato Antico"] = {
86701,
86703,
},
["Furia Antica"] = {
86704,
},
["Lungo Braccio della Legge"] = {
87173,
205280,
},
["Stella Collassante"] = {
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
["Estrema Unzione"] = {
218425,
218604,
245622,
},
["Velocità Disperata"] = {
87780,
},
["Back In The Game"] = {
88323,
},
["Parola Sacra: Castigo"] = {
88625,
200196,
200200,
247587,
290110,
},
["Preghiera di Zamael"] = {
88663,
},
["Trattamento Rapido"] = {
88788,
88789,
},
["Suolo Santificato"] = {
88814,
154171,
154526,
155646,
174212,
216861,
},
["Luce Purificante"] = {
183962,
236186,
},
["Benedizione del Selvaggio Ardente"] = {
89049,
89050,
},
["Maledizione del Lanciarune"] = {
89551,
},
["Fendente Runico"] = {
89554,
},
["Esaurito"] = {
369571,
369576,
},
["Risucchio di Potere"] = {
362205,
},
["Giudizio dell'Audace"] = {
89906,
},
["Flusso di Chakra"] = {
89912,
},
["Indulgenza del Penitente"] = {
89913,
},
["Indomabile"] = {
108008,
},
["Assorbimento Essenza"] = {
319688,
},
["Rigoglio"] = {
90159,
},
["Cura di Janet"] = {
90694,
},
["Rinnovamento di Janet"] = {
90696,
},
["Punizione di Janet"] = {
90702,
},
["Lame Brucianti"] = {
1245654,
},
["Forza d'Animo"] = {
197470,
197548,
},
["Abbraccio della Luce"] = {
93215,
253111,
253216,
423664,
423665,
423682,
425011,
425014,
452693,
1304508,
1304524,
1304525,
1304526,
1304529,
},
["Sospensione della Condanna"] = {
93468,
93706,
},
["Cura Carne Marcia"] = {
93654,
},
["Idromele Benedetto"] = {
93794,
},
["Catastrofe"] = {
1253769,
1256676,
},
["Singing Sunflower (DND)"] = {
93972,
},
["Aerie Determination"] = {
94203,
},
["Protettore degli Innocenti"] = {
94289,
},
["Parole di Fuoco"] = {
223956,
},
["Anima di Diamante"] = {
96219,
},
["Indicatore di Velocità"] = {
96223,
},
["Annulla Vendetta dello Spirito"] = {
96821,
},
["Cure di Squadra"] = {
96888,
96893,
},
["Telaio del Fato"] = {
96945,
97129,
},
["Fiammata della Vita"] = {
96966,
97136,
},
["Neutralizza Calderone"] = {
97337,
},
["Aureola"] = {
120517,
120692,
120696,
157762,
157795,
161172,
449840,
},
["Nucleo Instabile"] = {
360334,
360458,
369404,
},
["Gloria degli Zandalari"] = {
97969,
97970,
97971,
97972,
},
["Santificazione"] = {
97973,
97974,
192158,
192163,
192206,
192307,
215457,
382430,
382492,
382536,
382538,
424616,
424622,
},
["Benedizione di Zandalar"] = {
97977,
},
["Fiamma Cauterizzante"] = {
99136,
99153,
102129,
},
["Fiammata di Gloria"] = {
1269224,
1269225,
1271943,
},
["Cariche di Fiamma Cauterizzante"] = {
99326,
},
["Riflesso della Luna"] = {
99619,
},
["Holy Nova Visual (Base)"] = {
99634,
},
["Vendetta dello Spirito Salva Famiglio"] = {
101349,
},
["Codice di Xerrath"] = {
101508,
},
["Assalto Scintillante"] = {
102257,
248494,
},
["Lama della Regina"] = {
102260,
248496,
},
["Martello della Sfida"] = {
204939,
204940,
},
["Muro Sacro"] = {
102629,
},
["Raffica Virtuosa"] = {
103149,
103151,
103161,
},
["Ora del Crepuscolo"] = {
106174,
106371,
106389,
},
["Raffica del Crepuscolo"] = {
103362,
},
["Detonazione Purificante"] = {
103648,
103651,
241345,
303765,
353312,
1247922,
1253638,
},
["Purificato"] = {
103653,
412101,
},
["Onda della Virtù"] = {
103684,
},
["Epifania del Crepuscolo"] = {
103754,
},
["Crepuscolo"] = {
373188,
},
["Acque Curative"] = {
260874,
},
["Spirito di Giada"] = {
104993,
},
["Colosso"] = {
116631,
},
["Luce Filtrante"] = {
104528,
},
["Dono di Sargeras"] = {
180106,
},
["Vigore del Santo"] = {
105742,
},
["Potenziamento Virtuoso"] = {
105767,
},
["Tempo Rubato"] = {
221723,
},
["Giudizio Ritardato"] = {
105801,
},
["Scudo della Furia"] = {
105909,
},
["Luce Calante"] = {
405790,
},
["Ripetizione Temporale"] = {
105984,
105992,
},
["Mostruosità Instabile"] = {
106372,
106376,
106377,
106378,
106379,
106380,
},
["Eruzione Crepuscolare"] = {
106388,
},
["Oscurità Minacciosa"] = {
106498,
109231,
},
["Corsa Radente"] = {
360391,
},
["Vilscarica"] = {
1253497,
},
["Disperazione"] = {
365971,
},
["Baluardo Angelico"] = {
114214,
114216,
},
["Eruzione di Luce"] = {
176640,
176666,
196812,
220285,
235510,
235511,
235512,
235518,
235520,
464047,
1243852,
1246729,
1282416,
},
["Visuale del Maelstrom Calmo"] = {
109480,
},
["Involucro Spirituale"] = {
109964,
114908,
},
["Stella Divina"] = {
110744,
110745,
122128,
},
["Abbandono della Salute"] = {
111398,
},
["Martello della Luce"] = {
114158,
114919,
160420,
160426,
427453,
429826,
1217116,
1235934,
},
["Prisma Sacro"] = {
114165,
114852,
114862,
114870,
114871,
121551,
121552,
},
["Aura della Speranza"] = {
1289629,
},
["Pugni Fiammeggianti"] = {
452134,
452136,
},
["Espulsione del Dolore"] = {
122400,
},
["Sospensione del Dolore"] = {
115155,
},
["Vildardo"] = {
1242355,
},
["Scudo Impervio di Ordo"] = {
115789,
},
["Protetto"] = {
229584,
412754,
434396,
},
["Crescita Eccessiva"] = {
359945,
},
["Angoscia"] = {
202443,
202446,
},
["Energia della Creazione"] = {
176794,
},
["Bastione del Potere"] = {
144569,
},
["Muro di Luce"] = {
117964,
117999,
},
["Campione della Luce"] = {
117866,
120268,
},
["Fulmine di Giada Crepitante"] = {
117953,
},
["Pozza dell'Armonia"] = {
118224,
118321,
},
["Vilmeteora"] = {
187121,
},
["Assedio"] = {
1227331,
1227384,
1227472,
},
["Benda Potente"] = {
119564,
},
["Scudo Protettivo"] = {
295027,
422943,
},
["Lama Dentellata"] = {
390155,
},
["Arco di Luce"] = {
119952,
158409,
158410,
},
["Trasferimento Luce"] = {
120285,
},
["Pura Luce"] = {
442960,
442961,
},
["Glifo - Nuvole"] = {
124433,
},
["Cascata"] = {
120786,
121135,
121146,
121148,
},
["Piuma Angelica"] = {
121536,
121557,
158624,
},
["Scorbuto"] = {
141962,
},
["Smaterializzazione"] = {
1239327,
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
["Salvaguardia"] = {
1251390,
1251392,
1285978,
},
["CK TEST STATE FX"] = {
123131,
},
["Prova"] = {
123456,
235657,
},
["Forza Vitale"] = {
274149,
278891,
},
["Fontemagica"] = {
125487,
},
["Lucescura"] = {
125488,
},
["Tocco della Luce"] = {
385352,
385354,
},
["Lama Fiammeggiante"] = {
403594,
},
["Test Dissoluzione Magica"] = {
126070,
},
["Pozzo di Luce"] = {
126135,
126141,
372835,
372838,
439820,
440616,
},
["Attivatore Fonte di Luce"] = {
126137,
},
["Driver Fonte di Luce"] = {
126138,
},
["Doccia Curativa"] = {
127363,
},
["Aura dell'Assalto Furioso"] = {
127423,
},
["Fato Condiviso"] = {
387471,
},
["Birra Estiva dei Birra Calda"] = {
127787,
},
["Rapa Dipinta"] = {
127820,
},
["Acque della Vita"] = {
128292,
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
["Surging Light Visual"] = {
129392,
},
["Frantumazione Massiccia"] = {
1230144,
1231195,
1242095,
1242097,
},
["Ira di Chi-Ji"] = {
129917,
},
["Benedizione di Chi-Ji"] = {
129919,
},
["Dono di Chi-Ji"] = {
129926,
129929,
},
["Riflessione Calma"] = {
130436,
},
["[DNT] Dummy Heal"] = {
130612,
},
["Pioggia di Meteore"] = {
1264126,
1264129,
},
["Sradicamento"] = {
1225827,
1226033,
1245726,
1279200,
},
["Crociata"] = {
131634,
1253598,
},
["Annientamento"] = {
201427,
201428,
227518,
},
["Globo Curativo"] = {
274151,
},
["Raggio Curatore"] = {
133889,
},
["Campo di Protezione"] = {
133890,
285339,
},
["Calcio al Guscio"] = {
134030,
},
["Fermezza della Birra"] = {
134033,
},
["Death Beam Visual"] = {
134238,
136217,
},
["Catene della Fede"] = {
134767,
247702,
247730,
},
["Risucchio"] = {
455471,
},
["Test"] = {
163570,
},
["Urto Sismico"] = {
365961,
},
["Spazzata di Lame"] = {
248606,
},
["Ispirazione del Tenente"] = {
136542,
},
["Raffica Cosmica"] = {
1263393,
1263632,
},
["Sbranato"] = {
136946,
},
["Esplosione di Luce"] = {
191508,
194445,
228216,
235877,
358410,
427601,
},
["Spirito Loa Benedetto"] = {
137203,
},
["Fuoco e Zolfo"] = {
348519,
348528,
348532,
348539,
},
["Sentinella"] = {
389539,
},
["Sacrificio Finale"] = {
199450,
},
["Saurok Despawn Trigger"] = {
137327,
},
["Saurok Death Trigger"] = {
137335,
},
["Ira dei Loa"] = {
137344,
},
["Radiosità Accecante"] = {
1257367,
1257618,
},
["Dardo Caricato"] = {
368294,
},
["Apparizione Dorata"] = {
138302,
},
["Parola del Potere: Dinosauro"] = {
138493,
165169,
},
["Rinnovamento Divino"] = {
138669,
},
["Vigoroso"] = {
1249169,
},
["Punto di Luce"] = {
138802,
},
["Evocazione: Angelo Vendicatore"] = {
138810,
},
["Baluardo Divino"] = {
160638,
160644,
},
["Fluttuazione"] = {
138951,
},
["Visioni di Grandezza"] = {
139205,
},
["Sigillo dei Loa"] = {
139213,
},
["Giudizio dei Loa"] = {
139223,
271689,
287882,
},
["Luce dei Loa"] = {
139228,
271668,
271670,
},
["Campo di Forza"] = {
360403,
360404,
367354,
367356,
},
["Tempesta di Meteore"] = {
139443,
139447,
},
["Energia Latente"] = {
1239675,
},
["Assalto Cosmico"] = {
364902,
},
["Oscurità Opprimente"] = {
139964,
},
["Evocazione: Sha Prosciugante"] = {
139990,
},
["Cura Ossea"] = {
140290,
},
["Inno del Silenzio"] = {
140315,
},
["Sguardo dello Spirito"] = {
140322,
140669,
140675,
},
["Scintilla dell'Arcanital"] = {
140324,
},
["Ondate di Luce"] = {
140327,
},
["Spirit Mask Death"] = {
140518,
},
["Guarigione di Moira"] = {
140614,
448092,
448093,
448531,
},
["Barriera dell'Arcanital"] = {
140661,
140662,
},
["Ritorno"] = {
366150,
369500,
},
["Esplosione Carico dei Grumyan"] = {
140950,
298063,
},
["Portarovina"] = {
140954,
},
["Portabene Giusto"] = {
140955,
},
["Melodia del Flauto Dolce"] = {
140982,
},
["Sonata del Flauto Dolce"] = {
140983,
},
["Lancio Piede Portabene"] = {
140988,
},
["Saggezza di Hekima"] = {
141423,
},
["Balsamo dei Linguavile"] = {
141746,
},
["Parola del Potere: Arrrr"] = {
141929,
141959,
},
["Doppio Uno"] = {
141967,
},
["Cursed Pirate Visuals"] = {
142114,
},
["Resurrezione Imperfetta"] = {
142255,
},
["Spirito della Conquista"] = {
142535,
},
["Circolo Divino"] = {
142585,
},
["Complete Heal"] = {
142621,
},
["Intruglio Instabile"] = {
142897,
},
["Jeremy's Test Visual"] = {
143052,
},
["Fuoco Infernale Abissale"] = {
143325,
},
["Replicazione"] = {
146177,
372425,
372426,
372429,
},
["Propagazione"] = {
148234,
},
["Rimbalzo"] = {
230672,
},
["Orgoglio"] = {
305539,
},
["Dono dei Titani"] = {
146595,
},
["Canzone Motivante"] = {
144468,
},
["Lanterna della Speranza"] = {
362702,
365823,
365872,
},
["Benedizione dei Guardiani"] = {
144581,
},
["Guerriero della Luce"] = {
144587,
},
["Fede Incrollabile"] = {
144624,
},
["Frantumazione Titanica"] = {
394876,
400461,
},
["Globo di Luce"] = {
145345,
149008,
},
["Fede Devota"] = {
145327,
},
["Guaritore Pio"] = {
145330,
},
["Assoluzione"] = {
145336,
170866,
210569,
212056,
235437,
235443,
},
["Dono di Exurotus"] = {
145342,
},
["Spirito Risoluto"] = {
145374,
},
["Pergamena della Resurrezione"] = {
145728,
},
["Tracotanza"] = {
361992,
},
["Eminenza"] = {
228729,
},
["Impaziente"] = {
146497,
},
["Lama del Vuoto"] = {
1245414,
},
["Gloria dei Naaru"] = {
147414,
147428,
147432,
147443,
147504,
},
["Mod Damage Done 100%"] = {
147617,
},
["Colonna di Luce"] = {
1258597,
},
["Barriera della Fede"] = {
148039,
388536,
395180,
},
["Malvagità"] = {
374358,
},
["Coraggio"] = {
148983,
},
["Fede"] = {
148994,
},
["Speranza"] = {
149004,
},
["Visione Profetica"] = {
149119,
},
["Marchiato"] = {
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
["Carica dell'Elekk"] = {
1249130,
},
["Potenza dei Naaru"] = {
149694,
},
["Benevolenza di K'ara"] = {
149736,
},
["Creazione Sigillo di Karabor"] = {
150318,
},
["Grandine di Caos"] = {
150441,
},
["Benedizione dei Re Possenti"] = {
150629,
},
["Sopraffatto"] = {
429099,
451896,
},
["Raggio del Vuoto"] = {
304216,
1213649,
1214595,
1242157,
},
["Contusione Massiccia"] = {
365870,
},
["Lucidità d'Intento"] = {
152118,
},
["Luce Curativa"] = {
196809,
196817,
198930,
198931,
1224761,
},
["Magnetovuoto"] = {
152752,
},
["Assalto Santificato"] = {
152954,
163559,
165064,
165065,
},
["Luce Consacrata"] = {
153006,
153024,
156746,
},
["Indegno"] = {
414022,
},
["Terreno Benedetto"] = {
153430,
161457,
289655,
289657,
357481,
387480,
387486,
387795,
411372,
411374,
425556,
},
["Furia Radiosa"] = {
154261,
154262,
154264,
154301,
157786,
157787,
157788,
157789,
231667,
},
["Luce del Cristallo"] = {
154472,
},
["Biospore"] = {
154611,
},
["Mietitura"] = {
364319,
1223840,
1225823,
1226019,
1261679,
},
["Evocazione: Redenzione"] = {
250859,
},
["Rimprovero"] = {
169601,
},
["Stella Oscura"] = {
1225452,
},
["Esplosione Necrotica"] = {
349861,
},
["Faro di Fede"] = {
156910,
295722,
},
["Tocco del Caos"] = {
156967,
156968,
169028,
174754,
},
["Ondata del Caos"] = {
157002,
177288,
177289,
},
["Ira Solare"] = {
264125,
283386,
},
["Raggio Sacro"] = {
372969,
1234583,
1234897,
1235193,
},
["Verdetto Finale"] = {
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
["Presa del Vuoto"] = {
1250055,
},
["Guscio del Vuoto"] = {
445262,
},
["Ira del Vuoto"] = {
1232838,
},
["Purificazione Anima"] = {
196166,
196257,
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
["Luce Radiosa"] = {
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
["Entropia"] = {
1261684,
},
["Divine Star area trigger test"] = {
159263,
},
["Doccia Solare"] = {
160275,
},
["Detonazione Solare"] = {
314721,
314722,
},
["Scudo della Vendetta"] = {
160387,
184662,
184689,
},
["Furia Impavida"] = {
160538,
},
["Abbraccio della Speranza"] = {
160580,
160583,
},
["Giudizio di Speranza"] = {
160584,
},
["Laser di Aeluun"] = {
160699,
},
["Parola Divina: Barriera"] = {
160912,
160993,
},
["Essenza di K'ara"] = {
160972,
160974,
},
["Difesa di K'ara"] = {
161048,
161154,
},
["Parola Divina: Effetto Barriera"] = {
161217,
},
["Immunità Ogre"] = {
161417,
},
["Ricompensa Cieca"] = {
161474,
161479,
161502,
176776,
249681,
249682,
249684,
249852,
},
["Luce della Verità"] = {
161513,
161515,
209196,
},
["Furia del Vendicatore"] = {
161919,
326470,
},
["Giudizio del Carceriere"] = {
162056,
},
["Riposizionamento"] = {
417944,
418020,
},
["Potenza del Geode"] = {
162560,
},
["Prisma"] = {
235460,
235461,
235462,
235473,
235474,
235475,
},
["Trascensione"] = {
164009,
},
["Vilassalto"] = {
239276,
},
["Infusione di Sole"] = {
303234,
},
["Armi Potenziate"] = {
227616,
},
["Radiosità Bruciante"] = {
1277557,
},
["Risolutezza Fiammeggiante"] = {
166831,
},
["Demone Interiore"] = {
390137,
},
["Rinnovamento del Pozzo di Luce"] = {
166879,
302500,
},
["Assalto Fiammeggiante"] = {
435148,
435165,
456275,
},
["Riunione della Luce"] = {
166933,
166939,
168035,
},
["Separazione"] = {
1235554,
},
["Passive Uber DoT"] = {
167347,
},
["Soffio Solare"] = {
1242138,
},
["Vilaculeo"] = {
1242909,
1242997,
1250630,
},
["Benedizione dei Naaru"] = {
169365,
},
["Contendente"] = {
178857,
},
["Presa Virtuosa"] = {
169754,
},
["Carillon di Kowalski"] = {
170410,
},
["Globo del Vuoto"] = {
1236786,
},
["Ruggito Vigoroso"] = {
340816,
},
["Spirito della Vendetta"] = {
185304,
},
["Venti Furiosi"] = {
221204,
},
["Dardo di Scudo Divino"] = {
172755,
},
["Periodically Cast Flare"] = {
172896,
},
["Terreno Carico"] = {
368476,
368715,
},
["Splendore Sacro"] = {
173379,
215433,
349929,
424431,
424432,
},
["Appello Divino"] = {
173521,
415246,
},
["Neutralizzazione"] = {
239544,
},
["Ricompensa"] = {
384914,
384965,
385093,
397191,
},
["Luce Guida"] = {
181197,
293726,
293727,
1248423,
},
["Stendardo da Battaglia Motivante"] = {
176252,
176303,
},
["Spezzavolontà"] = {
227672,
1264367,
},
["Fiamme della Fenice"] = {
1251908,
},
["Tocco dei Naaru"] = {
180670,
},
["Nova Consacrata"] = {
176617,
176636,
1295033,
},
["Carica Consacrata"] = {
176637,
176638,
},
["Gocce di Cielo"] = {
176675,
176677,
176680,
},
["Scudo dei Naaru"] = {
176679,
},
["Urto Divino"] = {
1316821,
},
["Energia della Vita"] = {
176783,
},
["Energia del Rinvigorimento"] = {
176793,
},
["Ira del Cielo"] = {
176866,
176867,
176868,
176870,
176871,
421558,
},
["Bandiera della Vittoria dell'Alleanza"] = {
176895,
},
["Bandiera della Vittoria dell'Orda"] = {
176896,
},
["Bersaglio della Bandiera della Provocazione dell'Alleanza"] = {
177197,
},
["Bersaglio della Bandiera della Provocazione dell'Orda"] = {
177198,
},
["Bersaglio della Bandiera della Provocazione del Signore della Guerra"] = {
177199,
},
["Anime Infrante"] = {
1227619,
},
["Ondata di Luce"] = {
179112,
179113,
283617,
283619,
},
["Roteamento Lama"] = {
179225,
},
["Fenditura di Mana"] = {
235903,
235905,
},
["Sigillo di Brandicenere"] = {
179564,
},
["Cenere alla Cenere"] = {
383276,
},
["Ira di Brandicenere"] = {
179560,
183649,
},
["Infusione dei Templari"] = {
179586,
},
["Disturbo"] = {
291253,
},
["Granata Esplosiva"] = {
465375,
},
["Abbellimento"] = {
361587,
},
["Assalto Cinereo"] = {
180290,
193984,
193985,
193986,
193987,
},
["Tradimento"] = {
457030,
},
["Fortilizio della Fede"] = {
180767,
},
["Vilraffica"] = {
192991,
222703,
222707,
},
["Benedetto dalla Luce"] = {
245272,
},
["Forza Virtuosa"] = {
181328,
181337,
181352,
},
["Rivelazione della Luce"] = {
181387,
},
["Luce Rivelatrice"] = {
181388,
181389,
181764,
181766,
182506,
182508,
215385,
215386,
},
["Nucleo Esposto"] = {
360409,
360412,
367224,
},
["Vilricerca"] = {
434404,
438973,
},
["Banchetto di Anime"] = {
1232310,
},
["Vilfiamma"] = {
403273,
},
["Chiamata della Legione"] = {
1237707,
1249771,
},
["Corruzione di Gul'dan"] = {
182537,
},
["Game Object Despawn Periodic"] = {
182641,
},
["Consumo Magia"] = {
1277738,
1295135,
},
["Game Object Despawn Effect"] = {
182669,
},
["Disciplina Severa"] = {
373180,
},
["Estinzione"] = {
1238773,
},
["Imposizione dell'Impedimento"] = {
183218,
},
["Effetto Consacrazione Prototipo"] = {
183255,
},
["Ispirazione Divina"] = {
183262,
432964,
},
["Aure Clementi"] = {
210291,
},
["Benedizione dell'Alba"] = {
210372,
210380,
210383,
1266116,
},
["Aura del Castigo"] = {
183435,
317906,
404996,
1246172,
1246173,
1246174,
1264582,
},
["Mod Damage Done -25%"] = {
183467,
},
["Preghiera Divina"] = {
183474,
},
["Infusione Elementale"] = {
183508,
},
["Antimateria"] = {
364904,
1243702,
1243704,
},
["Vortice Sacro"] = {
184960,
185016,
},
["Maestria: Araldo della Luce"] = {
183997,
},
["Luce del Martire"] = {
183998,
196917,
219562,
448005,
},
["Lama del Caos"] = {
184236,
},
["Lama della Giustizia"] = {
184575,
327981,
357786,
404358,
},
["Lama Virtuosa"] = {
251628,
},
["Dono del Salvatore"] = {
185101,
},
["Focus della Vendetta"] = {
185102,
},
["Esplosione Oculare"] = {
359359,
},
["Vilscatto"] = {
192611,
223107,
290323,
290332,
394564,
418625,
1223076,
},
["Cura Compassionevole"] = {
185207,
},
["Artifact Weapon Visual Copy"] = {
185402,
},
["Eruzione Instabile"] = {
286907,
359689,
360730,
360734,
360737,
367109,
},
["Tributo del Faro"] = {
185576,
},
["Tregua del Vendicatore"] = {
185676,
},
["Rappresaglia della Preghiera"] = {
186367,
},
["Detonazione Carico"] = {
186513,
203706,
241984,
},
["Anima Vrykul"] = {
186565,
186567,
},
["Giudizio di Brandicenere"] = {
186744,
},
["Tornado Divino"] = {
1272324,
},
["Eco del Gran Signore"] = {
186811,
186825,
186878,
186902,
},
["Grazia della Luce"] = {
216328,
249891,
295706,
},
["Giudizio del Gran Signore"] = {
383921,
},
["Giudizio di Eyir"] = {
186973,
},
["Aura di Purificazione"] = {
239814,
},
["Caos Soverchiante"] = {
187204,
},
["Luce dall'Alto"] = {
187268,
},
["Nastro di Luce"] = {
187407,
187428,
},
["Potere di Brandicenere"] = {
187350,
192716,
192718,
192720,
},
["Raffica del Caos"] = {
187394,
387985,
},
["Vilcaos"] = {
187436,
},
["NLC Fight Pacing Tester"] = {
187712,
},
["Fiamma Caotica"] = {
187741,
187773,
},
["Tregua"] = {
234193,
},
["Premonizione"] = {
188779,
428924,
443056,
450796,
},
["Protocollo: Controllo delle Creature"] = {
189595,
189596,
},
["Destriero Divino"] = {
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
["Globi Guardiani"] = {
190919,
},
["Eco dei Titani"] = {
191103,
},
["Eco di Helheim"] = {
191106,
},
["Potenziamento Mistico: Sacro"] = {
191924,
192152,
},
["Potenziamento Mistico: Tuono"] = {
192008,
},
["Lancia di Luce"] = {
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
["Espulsione Luce"] = {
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
["Assalti Folgoranti"] = {
473333,
},
["Tempesta Curativa"] = {
215257,
},
["Luce Protettiva"] = {
193065,
198745,
},
["Lama della Luce"] = {
193115,
288791,
},
["Ira di Aggramar"] = {
193735,
193736,
},
["Egida di Aggramar"] = {
193743,
193983,
234083,
234104,
234114,
},
["Dislocazione dei Naaru"] = {
193757,
},
["Benedizione del Sommo Padre"] = {
193837,
},
["Grazia di Eonar"] = {
193857,
},
["Disco di Norgannon"] = {
193880,
},
["Furia di Golganneth"] = {
193960,
},
["Baluardo di Khaz'goroth"] = {
193993,
194012,
},
["Smantellamento"] = {
359282,
},
["Lancia di Eyir"] = {
194444,
194454,
},
["Runa Sacra"] = {
194475,
},
["Parola del Potere: Radiosità"] = {
194509,
218589,
},
["Luce Concentrata"] = {
194513,
},
["Balzo dell'Aspirante"] = {
194515,
194516,
},
["Contusione Vigorosa"] = {
366288,
366289,
},
["Detonazione Purificatrice"] = {
195764,
195770,
218842,
},
["Attivazione Globo Guardiano"] = {
195765,
},
["Matrice di Difesa Forgiata dalla Luce"] = {
195799,
195807,
195811,
195824,
},
["Protocollo di Soppressione"] = {
245276,
},
["Doppia Depurazione"] = {
196440,
},
["Dardo Demoniaco"] = {
196300,
},
["Miracolo Divino"] = {
196409,
},
["Estirpazione"] = {
224943,
},
["Luce nell'Oscurità"] = {
471668,
},
["Venerazione"] = {
392939,
414407,
414408,
},
["Luce Focalizzata"] = {
210979,
210980,
},
["Rinnovo Purificato"] = {
196488,
},
["Fede Ritrovata"] = {
196532,
},
["Salvataggio del Caduto"] = {
196548,
196551,
},
["Fenditura Dimensionale"] = {
196586,
1280868,
},
["Fede Rinnovata"] = {
341997,
},
["Immagine Divina"] = {
392990,
405963,
409387,
409395,
},
["Luce Benedetta"] = {
196813,
},
["Luce Tranquilla"] = {
196816,
},
["Raggio di Speranza"] = {
197268,
197336,
197341,
232707,
232708,
},
["Leggiadria"] = {
197443,
},
["Faro dell'Araldo della Luce"] = {
197446,
},
["Valore del Vendicatore"] = {
197561,
290495,
},
["Vate della Rovina"] = {
1253676,
1264087,
1265768,
},
["Condivisione nella Luce"] = {
210027,
},
["Luci Luminose"] = {
197918,
},
["Marchio Runico"] = {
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
["Martello Divino"] = {
198034,
198137,
1236942,
1249047,
},
["Assalto del Templare"] = {
198036,
407480,
444722,
},
["Peccati Multipli"] = {
280391,
280398,
},
["Frantumazione Lance"] = {
198077,
231013,
231019,
},
["Frammento Luminoso"] = {
198078,
198088,
227781,
227782,
},
["Invisibilità di Massa"] = {
327872,
},
["Vincolo d'Onore"] = {
198187,
198188,
},
["Tempesta Radiante"] = {
198263,
201008,
},
["Muro Terrigeno"] = {
201633,
},
["Avanzamento delle Valkyra"] = {
199033,
199034,
241840,
358411,
358412,
358423,
},
["Purificazione dei Deboli"] = {
199360,
199427,
228473,
},
["Rituale Sacro"] = {
199423,
},
["Luminescenza"] = {
199435,
355575,
},
["Luce Vendicatrice"] = {
199443,
},
["Spargere la Voce: Protezione"] = {
199507,
},
["Spargere la Voce: Libertà"] = {
199508,
},
["Ira del Cavaliere"] = {
199521,
},
["Destriero Glorioso"] = {
199545,
},
["Richiamo Antenato"] = {
199741,
200969,
},
["Vigore dell'Antenato"] = {
199747,
},
["Vilpalla di Cannone"] = {
200009,
203701,
234527,
234546,
},
["Faro di Virtù"] = {
200025,
},
["Scia di Luce"] = {
234946,
},
["Apoteosi"] = {
200183,
},
["Censura"] = {
273476,
273481,
344067,
383346,
},
["Guarigione Concentrata"] = {
372354,
},
["Protezione della Luce"] = {
216857,
220073,
220103,
220108,
414397,
414399,
416806,
},
["Potere della Mano d'Argento"] = {
200656,
200657,
},
["Seconda Alba"] = {
431474,
456766,
},
["Salvezza di Tyr"] = {
200654,
1241275,
},
["Passo del Vuoto"] = {
1223157,
1237205,
1239520,
1239526,
1307163,
1307217,
},
["Supplica"] = {
200829,
},
["Taglio del Caos"] = {
200930,
222623,
},
["Giudizio Divino"] = {
271581,
448515,
},
["Flagellademoni"] = {
201405,
},
["Visione del Vuoto"] = {
201410,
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
["Mazza Ferrata della Luce"] = {
201645,
},
["Bengala Stellare"] = {
1223420,
},
["Annulla"] = {
215606,
232606,
},
["Benedizione di An'she"] = {
445200,
445206,
},
["Benedizione di Uriah"] = {
202899,
},
["Purificazione dei Chioma Ricca"] = {
202908,
},
["Presa Vitale di Faol"] = {
202982,
},
["Fuochi della Giustizia"] = {
203316,
209785,
},
["Benedizione della Salvezza"] = {
204013,
},
["Benedizione della Protezione Magica"] = {
204018,
},
["Martello Benedetto"] = {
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
["Giudizio del Crociato"] = {
343113,
419876,
},
["Terreno Consacrato"] = {
268918,
268923,
343095,
343096,
343097,
436980,
},
["Difesa Finale"] = {
204079,
326329,
},
["Egida di Luce"] = {
204150,
204335,
241186,
252725,
358934,
},
["Epurazione dal Male"] = {
204197,
204213,
451738,
451740,
1250218,
1307439,
1307452,
},
["Forza Lucente"] = {
204263,
},
["Baluardo Minore"] = {
1239002,
},
["Dummy Ping"] = {
263451,
},
["AI Cast"] = {
216206,
216219,
216222,
234122,
236735,
236736,
236738,
},
["Benedizione del Serafino"] = {
205069,
},
["Scia di Ceneri"] = {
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
["Scarica Stellare"] = {
1254384,
},
["Furia di Odyn"] = {
227625,
},
["Fendente di Vilanima"] = {
205646,
},
["Pioggia dall'Alto"] = {
206959,
},
["PH - Denounce Increases Damage"] = {
207359,
207367,
},
["Nova del Vuoto"] = {
1234195,
},
["Espulsione Energia"] = {
393602,
},
["Risveglio Ancestrale"] = {
207498,
},
["Guardia di Uther"] = {
207559,
},
["Ilterendi, Corona Ingioiellata di Lunargenta"] = {
207589,
},
["Oggetto Immortale"] = {
207603,
},
["Dono della Val'kyr Dorata"] = {
393879,
},
["Sussurro del Nathrezim"] = {
207635,
},
["PH - Radiance Heals More and Applies Full Duration Atonement"] = {
207898,
},
["Fiamme dell'Ammonimento"] = {
207960,
},
["Luce di T'uure"] = {
208065,
},
["Furia Scatenata di Liadrin"] = {
208410,
},
["Occhio di Tyr"] = {
387174,
},
["Eco del Tempo"] = {
280057,
281224,
281225,
281629,
},
["Dispersione della Luce"] = {
209293,
},
["Verità Dolorose"] = {
209331,
},
["Richiamo delle Val'kyr"] = {
209364,
},
["Baluardo dell'Ordine"] = {
209388,
387740,
453043,
},
["Giustiziere di Tyr"] = {
209478,
378286,
420426,
},
["Luce dei Titani"] = {
209540,
378412,
},
["Scudo della Verità"] = {
399295,
406385,
406395,
},
["Spazzata della Morte"] = {
393054,
393055,
},
["Benedizione del Santuario"] = {
210256,
},
["Aura di Vendetta"] = {
288624,
288638,
},
["Massacro della Luce"] = {
212629,
},
["Guardaspalle di Pietra d'Ossidiana"] = {
210999,
},
["Luce Confortante"] = {
211080,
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
["Bagliore Rovente"] = {
410126,
410201,
},
["Risarcimento dell'Arcivescovo Benedictus"] = {
211336,
},
["Restituzione"] = {
211319,
},
["Al'maiesh, Fascia della Speranza"] = {
211440,
211442,
211443,
},
["Raggio di Stabilizzazione"] = {
452989,
},
["Sguardo della Giustizia"] = {
243573,
},
["Lame del Caos"] = {
211796,
211797,
},
["Occhio dell'Inquisitore"] = {
386389,
},
["Sfregio Travolgente"] = {
256619,
},
["PH Barrier Applies Atonement"] = {
212486,
},
["Missile Sacro"] = {
212548,
},
["Annullamento Resurrezione"] = {
213094,
317433,
},
["Sguardo del Giudizio"] = {
213221,
213222,
221743,
221745,
221747,
314647,
314656,
317595,
},
["Zona della Verità"] = {
213236,
213237,
},
["Esplosione Sferzante"] = {
360172,
},
["Protezione Sacra"] = {
213610,
233473,
234682,
240521,
},
["Furia Crepuscolare"] = {
213627,
},
["Purificazione Malattia"] = {
213634,
440006,
},
["Purificazione dalle Tossine"] = {
213644,
426184,
440013,
},
["Lancio Grog"] = {
283138,
},
["PH - Beacons Get Full Mastery Lightbringer Benefit"] = {
214135,
},
["Regola della Legge"] = {
214202,
},
["Trinità"] = {
290793,
},
["Cosmetic Holy Cast"] = {
214252,
},
["Ispirazione di Dejahna"] = {
214637,
},
["Benda Benedetta"] = {
227820,
228760,
259484,
},
["Abbraccio di Phyrix"] = {
214694,
214705,
234693,
},
["Presidio della Sentinella"] = {
215435,
215448,
},
["Pozzo dello Spirito"] = {
1247178,
},
["Incantamento Sacro"] = {
215598,
215601,
},
["Scudo della Virtù"] = {
217824,
},
["Vendetta del Giustiziere"] = {
215661,
408394,
},
["Barriera Sacra"] = {
260585,
279035,
427468,
427474,
},
["Starting Area Marker (H)"] = {
216079,
},
["Vigore Cristallino"] = {
216252,
},
["Crociato Vendicatore"] = {
216331,
216371,
281465,
},
["Runa Purificata"] = {
216403,
251665,
},
["Mano del Giudizio"] = {
216444,
},
["Resti della Luce"] = {
216837,
},
["Dovere Sacro"] = {
1266403,
},
["Giudizi del Puro"] = {
216869,
355867,
356047,
},
["Pilastri del Portale Oscuro"] = {
346500,
},
["Giudizio Superiore"] = {
231644,
231663,
},
["Elementale dell'Acqua"] = {
375049,
},
["Chiaroveggenza"] = {
428940,
},
["Luce Abbagliante"] = {
219075,
219077,
219100,
},
["Carica di Smeraldo"] = {
219373,
},
["Pilastro di Luce"] = {
1232617,
1273074,
},
["Rovina!"] = {
219642,
},
["Roviiiiiiina!"] = {
219649,
},
["Frustata di Luce"] = {
220283,
},
["Visione di Velen"] = {
235967,
},
["Benedizione del Gran Vendicatore"] = {
220785,
},
["Velen Holds Light's Heart"] = {
221152,
},
["Energie Caotiche"] = {
221460,
221464,
221465,
},
["Essenza Purificata"] = {
221486,
227013,
},
["Dono del Profeta"] = {
222014,
222137,
233796,
},
["Vincolo Divino"] = {
222057,
222058,
},
["Spirito di Vendetta"] = {
227747,
},
["Albaluce"] = {
431377,
431380,
431381,
431382,
431399,
431460,
431522,
431581,
},
["Parola del Potere: Egida"] = {
222403,
},
["Globo dell'Essenza"] = {
222593,
222595,
},
["Pira del Caos"] = {
222629,
222631,
},
["Insudiciamento"] = {
365300,
},
["Trionfo della Luce"] = {
222992,
},
["Sovraccaricato di Luce"] = {
223166,
},
["Dono di Fede"] = {
223306,
},
["Stella Cadente per Dan"] = {
223690,
},
["Intento Divino"] = {
223819,
408458,
},
["Rituale della Rovina"] = {
364349,
387156,
387157,
},
["Murkmouth Holds Light's Heart"] = {
223942,
},
["Vetriolo Scatenato"] = {
223957,
},
["Luce di Candela"] = {
424721,
431200,
435270,
},
["Giudizio Sommario"] = {
224704,
},
["Radiosità della Luce"] = {
224874,
251644,
},
["Acume Travolgente"] = {
224882,
},
["Vigore di Trol'kalar"] = {
224886,
},
["Volontà della Legione"] = {
224944,
},
["Aegisjalmur, Antibracci dell'Ammirazione"] = {
225056,
},
["Marcia del Gran Signore"] = {
225455,
},
["Manifestazione"] = {
1286140,
1286141,
1286219,
1286642,
},
["Rovina!!!"] = {
226243,
},
["Penitenza di Massa"] = {
227508,
},
["Prova di Odyn"] = {
227626,
228911,
},
["Detonazione Infallibile"] = {
227629,
229644,
230989,
230990,
231277,
231278,
},
["Luce Vincolata"] = {
227656,
227822,
228900,
},
["Terreno Sacro"] = {
227789,
227793,
227848,
},
["Baluardo Sacro"] = {
227817,
253072,
432459,
432496,
432607,
432800,
},
["Cambio d'Abito"] = {
227832,
227851,
},
["Monetine dal Cielo"] = {
228001,
},
["Guardiano della Regina Dimenticata"] = {
228048,
228049,
},
["Luce della Preservazione"] = {
228223,
},
["Carica Instabile"] = {
368959,
368960,
},
["Mossa del Cavallo"] = {
229563,
},
["Mossa dell'Alfiere"] = {
229545,
},
["Mezzanotte"] = {
1242486,
1250088,
1250094,
1266382,
1266622,
},
["Sentiero della Disperazione"] = {
229926,
},
["Cavalleria"] = {
230332,
},
["Marchio della Preda"] = {
1231992,
},
["Punizione Radiante"] = {
231350,
231355,
},
["Eco della Radiosità"] = {
231357,
},
["Potere del Gran Signore"] = {
231372,
},
["Castigo Divino"] = {
231383,
},
["Dardo Divino"] = {
231385,
},
["Assalto del Castigo"] = {
231535,
},
["Lama Divina"] = {
231547,
251605,
},
["Torre Splendente"] = {
231642,
},
["Lama dell'Ira"] = {
231832,
},
["Arte della Guerra"] = {
267344,
317912,
406064,
406086,
1299636,
},
["Potere Fenomenale"] = {
361364,
},
["Bombardamento di Vilfuoco"] = {
232898,
233743,
233751,
},
["Protocollo di Purificazione"] = {
349954,
},
["Kam Xi'raff"] = {
233997,
},
["Favore di Odyn"] = {
396908,
},
["Fiamma Famelica"] = {
234284,
},
["Fessura Sacra"] = {
234408,
},
["Secondo Fine di Rammal"] = {
234711,
},
["Ultimo Respiro di Maraad"] = {
234862,
340459,
388018,
388019,
},
["Ira dei Creatori"] = {
234891,
234896,
234917,
},
["Baluardo Titanico"] = {
235028,
},
["Energie d'Ombra"] = {
235091,
},
["Instabilità di Massa"] = {
235267,
243266,
},
["Residui di Speranza"] = {
235293,
241604,
},
["Incudine e Martello"] = {
1271674,
},
["Prigioniera della Legione"] = {
235305,
247174,
},
["Steal Aegis RP Finale"] = {
235472,
},
["Potenziamento Titanico"] = {
384999,
},
["Grazia del Creatore"] = {
235534,
},
["Martello della Creazione"] = {
235569,
},
["Cenere in Polvere"] = {
383300,
},
["Lezioni sullo Spazio-Tempo"] = {
236176,
},
["Avatar di Eyir"] = {
236390,
},
["Egida Risucchiata"] = {
236424,
},
["Catene degli Illidari"] = {
236559,
},
["Sentiero di Eyir"] = {
236834,
236835,
236836,
237094,
},
["Lancia Spazzante"] = {
238449,
238450,
},
["Guarigione Antica"] = {
236982,
},
["Squartamento Rovente"] = {
1255335,
1257745,
},
["Rabbia del Berserker"] = {
237947,
},
["Rimanenza di Luce"] = {
237994,
238028,
},
["Echi di Luce"] = {
238035,
238037,
238041,
238311,
},
["Verdetto Virtuoso"] = {
267611,
},
["Benedizione di Brandicenere"] = {
242981,
},
["Tirannia del Dolore"] = {
242094,
},
["Increspatura Cosmica"] = {
243241,
},
["Dissonanza"] = {
364447,
1249584,
1249585,
1295191,
},
["Detonazione Frammentaria"] = {
239069,
},
["Frammentazione Spontanea"] = {
239153,
239158,
241697,
},
["Esilio Incubi"] = {
239334,
},
["Toccato dalla Luce"] = {
239408,
},
["Essenza Redenta"] = {
239757,
},
["Salto degli Hozen"] = {
242670,
},
["Teleporter Activation Sequence"] = {
240708,
},
["Zona di Distruzione della Sentinax"] = {
240865,
},
["Schianto di Luce"] = {
240890,
},
["Assalto Sanguinoso"] = {
240939,
},
["Globo Volante di Velen"] = {
241078,
},
["Barriera Luminescente"] = {
241374,
241379,
},
["Ricostruzione Matrice"] = {
241468,
241469,
},
["Protocollo di Sedazione del Sogno"] = {
241845,
},
["Mephistroth Dissolve Out"] = {
243384,
},
["Luce Sferzante"] = {
242185,
250340,
},
["Protezione del Vendicatore"] = {
242265,
},
["Divisione Fiammeggiante"] = {
242358,
},
["Grazia dei Creatori"] = {
242617,
},
["Macchinazioni Fruttuose"] = {
242623,
},
["Vampa Sacra"] = {
242715,
},
["Scudo del Vendicatore Superiore"] = {
242757,
},
["Raffica Consacrata"] = {
242785,
242786,
},
["Luce di Velen"] = {
243267,
},
["Fonte di Luce"] = {
451592,
451597,
},
["Benedizione di Karabor"] = {
244386,
},
["Luminosità"] = {
387993,
431402,
},
["Luce Penetrante"] = {
244739,
254302,
278237,
},
["Nucleo del Vuoto"] = {
1282247,
1282248,
1282250,
},
["Picchiata del Fuoco Solare"] = {
251219,
},
["Bombardamento Sacro"] = {
245336,
},
["Lamento della Naaru"] = {
1254256,
},
["Prayer of Healing (Sarah's Precast Missile Test)"] = {
245448,
},
["Rabbia del Vuoto"] = {
1242956,
},
["Residuo Oscuro"] = {
1233105,
},
["Raffica Sacra"] = {
246213,
},
["Maledetto"] = {
1283470,
1283474,
},
["Elisir di Sangue della Luce"] = {
252258,
},
["Aura del Regolamento di Conti"] = {
247675,
},
["Vacuità Persistente"] = {
247788,
},
["Detonazione del Giudizio"] = {
248291,
248292,
249981,
249993,
250433,
250889,
},
["Occultamento della Vindicaar"] = {
248778,
248820,
},
["Corsa del Crociato"] = {
248803,
},
["Pozzo Sacro"] = {
249676,
249677,
250707,
},
["Scudo della Luce Potenziato"] = {
249715,
},
["Castigo Sacro"] = {
249896,
249901,
249903,
250702,
},
["Arma Sacra"] = {
432472,
432502,
432616,
432757,
441590,
},
["Borsa Esplosiva Forgialuce"] = {
250176,
},
["Furia della Luce"] = {
286447,
286740,
415732,
},
["Scudo Rifrattivo"] = {
252207,
252208,
},
["Balzo del Crociato"] = {
250434,
251484,
251485,
251691,
},
["Scarica dell'Anima"] = {
1297432,
1297433,
},
["Gocciolamento di Vuoto"] = {
250767,
},
["Mondo di L'ura"] = {
250781,
},
["Furia dell'Erudita Suprema"] = {
251075,
251103,
251111,
},
["Scudo Virtuoso"] = {
251134,
},
["Lama del Gran Esarca"] = {
251150,
268742,
268753,
343088,
},
["Massacro Sacro"] = {
251522,
},
["Pugno Divino"] = {
251532,
269919,
},
["Dardo Onirico"] = {
251601,
},
["Scatto Divino"] = {
251631,
},
["Dono Antico"] = {
251728,
},
["Armi d'Acciaio"] = {
252214,
},
["Egida Fiammeggiante"] = {
252727,
},
["Collasso Oscuro"] = {
1281123,
1281131,
1281194,
},
["Luce Folgorante"] = {
252799,
252801,
},
["Impeto di Luce"] = {
452339,
452340,
},
["Aureola di Luce"] = {
252844,
252850,
252854,
},
["Pugno del Vendicatore"] = {
252885,
},
["Protezione nella Luce"] = {
253070,
253073,
},
["Chiave di Tarratus"] = {
253282,
256046,
256092,
},
["Agonia Ristoratrice"] = {
255981,
},
["Parola di Guarigione"] = {
253512,
253517,
},
["Manto di Bwonsamdi"] = {
253544,
253548,
},
["Ondata di Vendetta"] = {
254032,
254034,
254035,
254038,
},
["Pergamena della Carica Sacra"] = {
254039,
254040,
},
["Benedizione della Protettrice della Vita"] = {
254042,
254097,
},
["Distruzione della Carica Sacra"] = {
254051,
},
["Difese Perimetrali"] = {
254327,
254331,
254494,
},
["Purezza della Luce"] = {
254332,
},
["Benda Benedetta Superiore"] = {
254534,
},
["Nova Malfunzionante"] = {
254719,
},
["Carica Malfunzionante"] = {
254725,
},
["Liberazione T'paartos"] = {
255085,
},
["Forgia di Luce"] = {
259930,
},
["Provvidenza Sacra"] = {
255651,
},
["Dottrina della Luce"] = {
256896,
},
["Armature d'Acciaio"] = {
256454,
},
["Comando di Norgannon"] = {
256836,
},
["Aimed Sjot"] = {
257312,
},
["Punizione Divina di Norgannon"] = {
257532,
},
["Sbarramento di Luce"] = {
1271229,
1271233,
1271234,
},
["Difese Resilienti"] = {
258387,
},
["Supercura"] = {
258644,
},
["Rottura Essenza"] = {
258860,
},
["Calcavuoto Malastella"] = {
1272855,
},
["Segnalatore Abissale"] = {
264868,
},
["Bloodbound Ledger - Missile - Left Hand - SCS"] = {
259588,
},
["Bloodbound Ledger - Missile - Right Hand - SCS"] = {
259591,
},
["Assalto Divino"] = {
259777,
259778,
259782,
},
["Assalti Scintillanti"] = {
261216,
261218,
},
["Dardo d'Argento"] = {
261429,
},
["Assalto Argentato"] = {
261443,
},
["Proiettili d'Argento"] = {
261482,
},
["Benedizione della Devozione"] = {
261492,
},
["Assalto Caricato"] = {
365572,
},
["Accecato dalla Luce"] = {
262250,
},
["Purificazione Corruzione"] = {
269406,
},
["Spirito Guaritore Canalizzato - Spiaggia Ribollente"] = {
262582,
},
["Scudo del Crociato"] = {
262617,
},
["Burning Adrenaline"] = {
262666,
},
["Punizione Migliorata"] = {
262861,
},
["Deadliest Cache: Summon Sinker"] = {
278522,
},
["Misure Disperate"] = {
300088,
458718,
},
["Lama Impolverata d'Azerite"] = {
263919,
},
["Benedizione di Kimbul"] = {
264189,
},
["Giustizia Scatenata"] = {
264687,
},
["Balsamo Curativo di M.IM.MO.VO."] = {
264754,
},
["Preghiera del Loa: Barriera"] = {
287465,
},
["Parola Sacra: Salvezza"] = {
265202,
},
["Preghiera del Loa: Rigenerazione"] = {
265647,
},
["Energia d'Azerite"] = {
265703,
298761,
299677,
300061,
302923,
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
["Segnalatore Dimenticato"] = {
266249,
},
["Infusione: Fermezza"] = {
266490,
},
["Infusione: Saggezza"] = {
266496,
},
["Luce del Protettore"] = {
267461,
},
["Benedizione della Natura"] = {
267530,
},
["Vendetta Divina"] = {
267620,
267621,
267975,
},
["Periglio"] = {
269085,
},
["Cura Concentrata"] = {
272260,
},
["Brivido Corroborante"] = {
272276,
272428,
272436,
},
["Portenti Benedetti"] = {
271843,
280052,
},
["Soppressione d'Azerite"] = {
268345,
},
["Martello Spirituale"] = {
268825,
},
["Resa al Vuoto"] = {
1261423,
1261442,
},
["Purificazione Corrotto"] = {
269418,
},
["Benedizione delle Profondità"] = {
303187,
303189,
},
["Totem delle Bolle"] = {
270195,
},
["Cristallume"] = {
270387,
270390,
297224,
},
["Effusione d'Azerite"] = {
270513,
},
["Raffica d'Azerite"] = {
270515,
271707,
271933,
271934,
},
["Evocazione: Montone di Forgiascura"] = {
270562,
},
["Evocazione: Montone di Forgialba"] = {
270564,
},
["Selezione"] = {
1245453,
1245455,
},
["Barriera Luminosa"] = {
271466,
},
["Contusione Elementale"] = {
271713,
},
["Espulsione Instabile"] = {
271715,
271716,
},
["Luce Persistente"] = {
272072,
},
["Ricordo Infranto"] = {
366400,
},
["Frammento dell'Esistenza"] = {
272467,
272480,
272487,
},
["NOT USED"] = {
423037,
},
["Momento di Quiete"] = {
272776,
},
["Bagliore Penetrante"] = {
272782,
272783,
},
["Vigore del Vendicatore"] = {
272903,
272904,
},
["Baluardo della Luce"] = {
272979,
},
["Respiro del Martire"] = {
273035,
},
["Balzo Benedetto"] = {
273173,
},
["Consacrazione Benedetta"] = {
273178,
},
["Fendente Benedetto"] = {
273181,
273182,
},
["Nel Bene e Nel Male"] = {
273308,
390787,
},
["Nel Bene"] = {
273310,
},
["Nel Male"] = {
273312,
},
["Momento di Compassione"] = {
387786,
},
["Divinità Intrepida"] = {
273555,
},
["Raffica di Fuoco Sacro"] = {
273616,
439554,
1312162,
1312202,
},
["Frammento d'Energia"] = {
274153,
278894,
},
["Protettore Solidale"] = {
274388,
274391,
274395,
},
["Rivelazioni Divine"] = {
275466,
275468,
275469,
387808,
387810,
387812,
},
["Luce Interiore"] = {
275481,
275483,
355897,
386553,
386556,
386568,
451894,
1261160,
},
["Ristabilizzazione Matrice Energetica"] = {
275492,
},
["Profondità delle Ombre"] = {
275542,
},
["Riavvio Guardiani"] = {
275913,
},
["Ripristino Disco di Rioriginazione"] = {
275914,
},
["Escoriazione"] = {
433896,
439632,
},
["Tempesta Sacra"] = {
276050,
276060,
1316510,
1316512,
},
["Maree Rinvigorenti"] = {
276146,
},
["Nova Radiosa"] = {
277195,
430218,
430224,
},
["Incandescenza Irradiante"] = {
278138,
278142,
278145,
278147,
},
["Difesa Prudente"] = {
278573,
278574,
278642,
},
["Diritto Divino"] = {
278519,
278523,
},
["Benedizione dell'Eternità"] = {
278285,
},
["Grazia del Giustiziere"] = {
278784,
278785,
},
["Distruzione dell'Alba"] = {
279406,
387879,
},
["Scudo Crescente"] = {
278951,
278954,
},
["Avanguardia Motivante"] = {
279387,
279397,
393019,
393020,
},
["Inquisitore Implacabile"] = {
279201,
279204,
337315,
383388,
383389,
},
["Sermone Sprezzante"] = {
278904,
313267,
},
["Luminescenza Persistente"] = {
279245,
390685,
},
["Fiamma Sacra"] = {
279434,
425544,
451604,
451605,
451606,
},
["Sangue Gorgogliante"] = {
278783,
},
["[DNT] Kill Credit"] = {
1225566,
},
["Visione Abbagliante"] = {
279462,
},
["Raggio di Prometeo"] = {
279870,
279871,
279932,
},
["Doccia di Luce"] = {
279872,
279873,
279874,
},
["Destriero Valoroso"] = {
280017,
280189,
280191,
280192,
},
["Momento di Gloria"] = {
327193,
393899,
},
["Pirostella Kor'kron"] = {
280075,
},
["Onda Sacra"] = {
280462,
393811,
456100,
456940,
},
["Visione del Tempo"] = {
280641,
},
["Carica d'Azerite"] = {
283371,
},
["Maglio Divino"] = {
282074,
282077,
},
["Avatar della Luce"] = {
282078,
282091,
},
["Martello della Vendetta"] = {
282096,
282127,
282132,
},
["Vendetta Duratura"] = {
282112,
},
["Elisir Meraviglioso di Mirjam"] = {
282368,
},
["Forza dei Malatomba"] = {
283140,
},
["Lama Sacra"] = {
283572,
283573,
383342,
},
["Scarica Divina"] = {
283626,
},
["Fede Accecante"] = {
283650,
283651,
},
["Sigillo della Purezza"] = {
283686,
},
["Sigillo della Protezione"] = {
283709,
283780,
},
["Giudizio: Rettitudine"] = {
283933,
},
["Benedizione Pura"] = {
283934,
283936,
},
["Benedizione Difesa"] = {
283940,
},
["Rilascio Sigillo"] = {
283955,
},
["Sigillo del Castigo"] = {
284469,
},
["Giudizio: Regolamento dei Conti"] = {
284474,
},
["Ondata del Castigo"] = {
284488,
},
["Sigillo della Purificazione"] = {
284662,
284676,
290448,
290450,
},
["Incandescenza"] = {
385464,
385752,
385816,
456992,
},
["Illuminare la Via"] = {
452895,
452903,
452905,
},
["Vitalità Rinfrescante"] = {
285966,
},
["Decreto della Luce"] = {
286232,
},
["Maledizione del Gladiatore"] = {
363715,
},
["Potenza Empirea"] = {
286393,
326733,
},
["Scarica Risonante"] = {
286842,
286843,
1237117,
1237125,
},
["Focus Risonante"] = {
286844,
286848,
1237122,
1237123,
},
["Cascata Risonante"] = {
286862,
},
["Scudo Risonante"] = {
286900,
},
["Contraccolpo Risonante"] = {
286901,
},
["Fenditura Congelata"] = {
287084,
},
["Barlume di Luce"] = {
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
["Fine Inevitabile"] = {
1261409,
},
["Promessa di Salvezza"] = {
287337,
287340,
},
["Rivelazione Improvvisa"] = {
287356,
287360,
},
["Rinnovo Angelico"] = {
287419,
},
["Protezione Avvolgente"] = {
287566,
},
["Schegge del Caos"] = {
387387,
},
["Protezione Empirea"] = {
287730,
287731,
387791,
387792,
},
["Talismano dell'Ankh Antico"] = {
287775,
},
["Luccicante"] = {
1253031,
1254398,
},
["Castigo Supremo"] = {
355718,
355772,
},
["Meteora del Caos"] = {
288081,
288082,
},
["Schegge Glaciali"] = {
288324,
},
["Aura della Resistenza all'Ombra"] = {
288477,
288509,
295668,
295669,
},
["Sparpagliamento"] = {
289170,
},
["Spirito Guardiano"] = {
289623,
289626,
},
["Blocco della Luce"] = {
290107,
},
["Nucleo Purificato"] = {
361489,
},
["Imposizione del Protettore"] = {
290492,
315924,
},
["Cornofurente del Crociato"] = {
290608,
},
["Guida dell'Antenato"] = {
305140,
},
["Abbraccio di Akunda"] = {
292474,
},
["Fluido per Pulizie"] = {
292507,
},
["Campo di Annullamento"] = {
292693,
292695,
292719,
303141,
304374,
},
["Raffica d'Energia"] = {
368076,
368077,
},
["Meccanoriginatore"] = {
303155,
},
["Invocazione della Protettrice della Vita"] = {
293032,
299943,
299944,
},
["Detonazione d'Energia"] = {
360644,
},
["Campo di Potenziamento"] = {
293874,
293886,
},
["Desincronizzazione"] = {
362313,
},
["Tocco dell'Eterno"] = {
295047,
},
["Nuvola Fantaplasmica"] = {
295085,
},
["Raffica Soverchiante"] = {
295144,
295159,
},
["Patto Imperituro"] = {
295199,
},
["Aura della Pietà"] = {
295655,
},
["Esplosivo d'Azerite"] = {
295867,
},
["Eco di Azeroth"] = {
295980,
},
["Blitz del Conquistatore"] = {
296033,
},
["Arconte della Giustizia"] = {
296034,
},
["Armamenti dell'Invocazione"] = {
296035,
},
["Spazzata Sbaragliante"] = {
296040,
},
["Fondamenta della Giustizia"] = {
296053,
},
["Ali della Giustizia"] = {
296079,
},
["Spazzata Rinfrescante"] = {
296082,
},
["Risonanza: Perseveranza del Giudice"] = {
296092,
},
["Risonanza: Copertura del Giudice"] = {
296127,
},
["Spazzata Duratura"] = {
296129,
},
["Risonanza: Maestria del Giudice"] = {
296132,
},
["Ali Devastanti"] = {
296133,
},
["Lancia Vendicativa"] = {
296151,
},
["Risonanza: Volontà dell'Imperatore"] = {
296152,
},
["Lancia Rapida"] = {
296156,
},
["Lancia in Carica"] = {
296157,
},
["Risonanza: Perfidia dell'Imperatore"] = {
296160,
},
["Lancia Curativa"] = {
296161,
},
["Lancia dell'Anima"] = {
296170,
},
["Carica di Fuoco"] = {
296177,
},
["Carica Elusiva"] = {
296179,
},
["Carica Scintillante"] = {
296181,
},
["Risonanza: Sentiero del Conquistatore"] = {
296183,
},
["Carica del Vaglio"] = {
296185,
},
["Ferocia dell'Esecutore"] = {
296186,
},
["Risonanza: Versatilità dell'Arconte"] = {
296277,
},
["Arconte Infinito"] = {
296280,
},
["Arconte Fiammeggiante"] = {
296282,
},
["Arconte Durevole"] = {
296284,
},
["Arconte Furioso"] = {
296288,
},
["Risonanza: Combattimento dell'Arconte"] = {
296290,
},
["Abbraccio della Giustizia"] = {
296291,
},
["Risonanza: Passo Frantumante"] = {
296683,
},
["Giudizio Ardente"] = {
296684,
},
["Conflagrazione Sacra"] = {
296702,
},
["Oltre i Limiti"] = {
296755,
},
["Ira del Re del Sole"] = {
296778,
321866,
},
["Perseveranza"] = {
362479,
},
["Aura del Sole"] = {
302721,
317445,
},
["Speciale di Sparachiodi"] = {
303153,
},
["Miniature di Azeroth - Trasformazione Scoiattolo"] = {
303154,
},
["Annichilimento Purificante"] = {
303760,
},
["Miniatura di Azeroth - Trasformazione Scienza"] = {
304002,
},
["Incenerito"] = {
1227622,
},
["Frammento di Sanità Mentale"] = {
304549,
304551,
304552,
},
["Rintocco Divino"] = {
314594,
375576,
1248652,
1248655,
},
["Parole di Gloria Incomprensibile"] = {
305004,
},
["Gloria Incomprensibile"] = {
305005,
},
["Raggiola Vigile"] = {
305050,
305051,
},
["Accordo del Prigioniero"] = {
305295,
},
["Ambizione"] = {
305772,
},
["Dono del Vuoto"] = {
1272847,
},
["9.0 Hearthstone Test"] = {
307397,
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
["Conforto"] = {
1245891,
1245923,
},
["Vigore Asceso"] = {
383892,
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
["Contusione Caricata"] = {
368465,
368712,
},
["Anello della Purificazione"] = {
311226,
},
["Intento Instabile"] = {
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
["Intercessione"] = {
391054,
428227,
461622,
1270818,
},
["Sguardo dell'Inquisitore"] = {
386401,
386402,
386448,
},
["Scaglie d'Animum"] = {
312586,
},
["Animum Fedele"] = {
312695,
312709,
},
["Sputo d'Animum"] = {
318181,
},
["Abomination - Visual - Extra - Maps"] = {
313127,
},
["Scudo Indomabile"] = {
313440,
},
["Death-Triggered Anima Bomb"] = {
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
["Grosso Batacchio"] = {
314590,
},
["Luce Solare Concentrata"] = {
314709,
314711,
314718,
},
["Scarica di Luce"] = {
361316,
1246549,
},
["Abomination - Visual - Prop - Weapon Pack"] = {
315177,
},
["Corona dei Mietitori"] = {
332853,
},
["Criticità"] = {
1281178,
1281184,
1284702,
},
["Emeni"] = {
315680,
},
["Daelos"] = {
315794,
},
["Reliquia Sacra"] = {
315879,
317829,
1245872,
},
["Pozzo della Vita"] = {
316773,
316774,
356794,
},
["Apprendimento Scudo Divino"] = {
317130,
},
["Apprendimento Resurrezione"] = {
317429,
},
["Lama Radiante"] = {
317857,
317862,
317863,
},
["Aura della Concentrazione"] = {
317920,
},
["Dottrina degli Indegni"] = {
317936,
331213,
},
["Orizzonte degli Eventi"] = {
362206,
363735,
1233968,
},
["Scarica Sacra"] = {
318201,
318208,
1246213,
},
["Detonazione d'Animum"] = {
349999,
},
["Fluorite del Dolore"] = {
321179,
},
["Cura del Centurione"] = {
321025,
},
["Luminosità Rovente"] = {
321156,
},
["Freezing Trap Override (DNT)"] = {
321163,
},
["Morte e Follia"] = {
322098,
390628,
},
["Rigurgito Purificante"] = {
321703,
321705,
339389,
339390,
},
["Animum Rotante"] = {
321777,
},
["Carezza della Luce"] = {
322103,
},
["Risveglio Divino"] = {
321958,
},
["Caricamento Balista"] = {
1254325,
},
["[DNT] Mograine: Barrier"] = {
321984,
},
["Promessa della Luce"] = {
322115,
},
["Alafuriosa"] = {
324919,
},
["Bruciatura Sacra"] = {
323018,
},
["Visione Effimera"] = {
323741,
},
["Radiosità Brillante"] = {
324086,
325742,
},
["Bruciato dalla Luce"] = {
324834,
},
["Lama Runica Caricata"] = {
352725,
},
["Collasso Cosmico"] = {
1234265,
1234269,
},
["Preghiera Gloriosa"] = {
327562,
},
["Benedizione dell'Estate"] = {
328123,
388007,
388009,
448227,
},
["Carne alla Fiamma"] = {
342357,
},
["Martello del Dominatore"] = {
375884,
},
["Benedizione dell'Inverno"] = {
432602,
},
["Benedizione della Primavera"] = {
388013,
},
["Parola Sacra Superiore: Santuario"] = {
328492,
328493,
},
["Ascensione Divina"] = {
328530,
329541,
},
["Frammento di Radiosità"] = {
328735,
328737,
},
["Divoramento Essenza"] = {
367428,
},
["Assalto Intralciante"] = {
1295601,
},
["Grosso Pugno Blu"] = {
339391,
339392,
},
["Detonazione Luminosa"] = {
331812,
},
["Massacro Divino"] = {
331813,
331814,
331817,
},
["Scarica Radiosa"] = {
331845,
},
["Piuma dei Cuorfreddo"] = {
333107,
},
["Frangifede"] = {
357727,
},
["Talismano della Discordia"] = {
338129,
},
["Concentrazione Rapida"] = {
336267,
373475,
},
["Scudo di Luce Pulsante"] = {
336850,
},
["Riflesso Cristallino"] = {
336509,
401211,
},
["Trappola Accecante"] = {
336991,
},
["Risonanza Avvolgente"] = {
337082,
},
["Amuleto di Eurydea"] = {
337143,
},
["Canto Funebre di Orofea"] = {
337485,
},
["Impeto dell'Avanguardia"] = {
403081,
},
["Movimento Aggraziato"] = {
343988,
},
["Anima Caritatevole"] = {
337716,
373453,
},
["Espulsione Caricata"] = {
359313,
},
["Ispirazione della Luce"] = {
337749,
},
["Scarica di Scheggialuce"] = {
337768,
},
["Trasformazione del Dolore"] = {
337787,
372994,
},
["Esaltazione"] = {
373042,
},
["Regno dei Re Antichi"] = {
337852,
},
["Penitenza Rapida"] = {
372997,
},
["Parole Risonanti"] = {
337948,
372309,
372313,
},
["Orazione Sacra"] = {
372345,
},
["Relazione Simbiotica"] = {
474754,
},
["Parole di Protezione"] = {
338788,
358829,
},
["Celerità del Vilfuoco"] = {
338804,
389847,
},
["Percorso Dorato"] = {
339119,
377129,
},
["Ferita Esposta"] = {
339229,
},
["Abomination - Visual - Prop - Engineer Pack"] = {
339233,
},
["Abomination - Visual - Prop - Wing Pack"] = {
339236,
},
["Libertà Echeggiante"] = {
339321,
394454,
},
["Protezione Echeggiante"] = {
339324,
387804,
},
["Risveglio della Verità"] = {
339376,
383351,
403695,
},
["Impeto Demoniaco"] = {
452416,
452435,
452489,
1245496,
},
["Comando Virtuoso"] = {
339664,
339669,
383305,
383307,
},
["Spirito Acceso"] = {
341741,
},
["Museruola Demoniaca"] = {
1266616,
},
["Luce Risplendente"] = {
339744,
392903,
},
["Dedizione Incontrollata"] = {
339990,
},
["Folgore Vendicativa"] = {
340007,
},
["Decreto Reale"] = {
340147,
},
["Ossessione Cieca"] = {
340032,
},
["Vigore Virtuoso"] = {
467771,
},
["Avarizia Dorata"] = {
340331,
340422,
340423,
},
["Frenesia Lucente"] = {
340333,
},
["Eclissi Totale"] = {
1255743,
1260261,
1260599,
1260778,
1261871,
1270125,
1285562,
1285563,
},
["Lampo d'Acume"] = {
341296,
},
["Contemplazione Moderata"] = {
343290,
},
["Abomination - Visual - Prop - Operational Instructions"] = {
342422,
},
["Abomination - Visual - Prop - Flower Crown"] = {
342431,
},
["Granulo del Sole Persistente"] = {
342434,
},
["Abbraccio del Sole"] = {
342435,
344412,
},
["Abomination - Visual - Prop - Red Eye Lens"] = {
342479,
},
["Attenuamento Stigio"] = {
342485,
},
["Fili di Purezza"] = {
342996,
},
["Carica Divina"] = {
343071,
},
["Sigillo del Crociato"] = {
343115,
385723,
416771,
},
["Giudizio della Rettitudine"] = {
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
["Abomination - Visual - Prop - Magician's Hat"] = {
343284,
},
["Abomination - Visual - Prop - Halo of Purity"] = {
343285,
},
["Risonanza Rigenerante"] = {
343580,
},
["Regolamento di Conti Finale"] = {
343721,
343723,
},
["Lamalesta Potente"] = {
344130,
},
["Benedizione Grata"] = {
345155,
},
["Misure di Sicurezza"] = {
363164,
},
["Consapevolezza Titanica"] = {
346427,
},
["Anima Vendicativa"] = {
346460,
},
["Ciclo Sanitizzante"] = {
366827,
},
["Campo Sanitizzante"] = {
346828,
},
["Purificato dal Fuoco"] = {
346959,
346960,
},
["Campo di Epurazione"] = {
346961,
},
["Abominio - Moma Tomalin"] = {
347169,
},
["Famelicante"] = {
347491,
},
["Protezione del Custode"] = {
347958,
},
["Innario della Via"] = {
348140,
348141,
},
["Campana Divina dell'Istruttore"] = {
348139,
},
["Codice di Aggiramento: Lys"] = {
348447,
},
["Sigillo della Vendetta"] = {
348506,
348507,
},
["Radiosità Arcuata"] = {
349101,
},
["Bocciolo d'Animum"] = {
350417,
350430,
350432,
350434,
},
["Protocollo di Flagellazione"] = {
349933,
},
["Anima Sprezzante"] = {
350011,
},
["Animum Corrosivo"] = {
350045,
},
["Anima di un Arconte"] = {
350119,
},
["Unguento per Anime"] = {
350910,
},
["Impatto di Sfiato"] = {
351070,
},
["Lancia del Cuorsincero"] = {
351188,
358878,
},
["Detonazione del Centurione"] = {
351494,
351508,
},
["Tiro Lungo d'Animum"] = {
351553,
351622,
},
["Bombardamento d'Animum"] = {
351609,
},
["Heal Self Max (DNT)"] = {
351705,
430004,
},
["Volo Radente dei Kyrian"] = {
352111,
},
["Dardo Valoroso"] = {
352347,
},
["Potere Inspiegabile"] = {
352601,
352603,
352604,
352605,
352606,
},
["Fuoco della Sentinella"] = {
365307,
},
["Intrappolato dal Velo"] = {
352829,
},
["Devotion Aura"] = {
353101,
},
["Dardo Benedetto"] = {
372847,
},
["Medicazione"] = {
354278,
},
["Fenditura del Caos"] = {
354642,
354849,
},
["Tonificazione"] = {
443979,
},
["Dovere Infinito"] = {
356511,
356526,
356535,
359045,
},
["Egida di Annhylde"] = {
355316,
},
["Fenditura d'Essenza"] = {
366326,
366329,
},
["Risposta Runica"] = {
356796,
},
["Velo del Vento"] = {
355634,
},
["Luce e Ombra Interiori"] = {
356085,
},
["Ira Condensata"] = {
356385,
},
["Calcaluce Sacro"] = {
356802,
},
["Consegna Reliquia"] = {
1245757,
},
["Preda Isolata"] = {
357305,
357323,
},
["Kit per Auto-imbalsamazione"] = {
357556,
},
["Fardello della Divinità"] = {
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
["Campo Difensivo"] = {
357738,
},
["Parole di Purezza"] = {
357836,
},
["Alambicco di Diamante"] = {
357853,
357855,
},
["Piedistallo della Superbia Estrema"] = {
357889,
357892,
359119,
},
["In Presenza di Superbia"] = {
357895,
},
["Forgia dei Progenitori"] = {
362388,
362389,
364125,
},
["Luce Esplosiva"] = {
450923,
450926,
450928,
},
["Lance Valorose"] = {
358530,
358799,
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
["Raggiungimento di Fase"] = {
359459,
},
["Dispersione Emergente"] = {
359474,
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
["Crescita Esplosiva"] = {
364347,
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
["Consunzione Cosmica"] = {
360721,
},
["Instabilità Cosmica"] = {
365383,
},
["Detonazione Rifratta"] = {
366692,
366693,
},
["Ondata della Disintegrazione"] = {
360999,
361001,
},
["Rilascio di Effimero"] = {
361004,
},
["Pilone di Confluenza Potenziato"] = {
361101,
361109,
361121,
},
["Calamità Controllata"] = {
361201,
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
["Assalti Corrotti"] = {
362171,
},
["Ferita Corrotta"] = {
362172,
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
["Fioritura di Piume"] = {
362562,
362594,
},
["Add Aura Stacks - Progenitor Power +8 (TAP LIST) [DNT]"] = {
362688,
},
["Add Aura Stacks - Progenitor Power +5 (TAP LIST) [DNT]"] = {
362689,
},
["Risolutezza del Gladiatore"] = {
362699,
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
["Frantumazione dell'Infinito"] = {
362985,
362992,
},
["Summon Orb [DNT]"] = {
362997,
},
["Zelo Effimero"] = {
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
["Motore dell'Eternità"] = {
368146,
},
["Autoricostruzione"] = {
363429,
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
["Raggio di Effimero"] = {
363514,
363515,
},
["Risonatore del Gladiatore"] = {
363491,
},
["Allineatore dell'Architetto"] = {
363789,
363793,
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
["Baluardo Potenziato"] = {
411378,
},
["Evocazione: Calcarovina dei Forgialuce"] = {
363613,
},
["Avvento dell'Alba"] = {
364306,
364851,
},
["Scopo Glorioso"] = {
364305,
},
["Energia Disintegrante"] = {
363676,
363795,
},
["Detonazione Disintegrante"] = {
363681,
},
["Conversazione Divina"] = {
363727,
},
["Raggio Incisore"] = {
363780,
},
["Anima Sanguinante"] = {
363831,
},
["Crepuscolo Manifestato"] = {
363943,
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
["Anima Benedetta"] = {
363995,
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
364313,
},
["Fusione del Nucleo di Antimateria"] = {
364432,
},
["Risonanza di Pocopoc"] = {
365159,
},
["Nucleo Infranto"] = {
364845,
},
["Potenza Ombrale"] = {
364920,
365097,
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
["Parola del Dominio: Scudo"] = {
365013,
},
["Stella Malvagia"] = {
365021,
365024,
365030,
365112,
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
["Barriera Impura"] = {
365173,
365293,
},
["Assalti Protettivi"] = {
365175,
},
["Prisma dell'Inversione"] = {
365202,
},
["Creazione Sentinella Automa"] = {
365257,
366026,
368868,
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
365558,
365698,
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
["Baluardo Riflettente"] = {
365719,
},
["Scarico Antico"] = {
365752,
},
["Evocazione: Costrutti"] = {
365771,
},
["Frangifede Potenziato"] = {
365805,
},
["Frammento di Speranza"] = {
365827,
365828,
365829,
365990,
},
["Detonazione del Manufatto"] = {
365847,
},
["Requisizione"] = {
415388,
},
["Fabbricazione Armamenti"] = {
365851,
365858,
},
["Eruzione Impura"] = {
365853,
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
["Decodificato"] = {
366122,
},
["Emanazione Tossicialica"] = {
366184,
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
["Frantumazione Famelica"] = {
366227,
366228,
},
["Catene dell'Essenza"] = {
366307,
366310,
},
["Nucleo Danneggiato"] = {
366342,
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
["Dardo Infetto"] = {
366710,
},
["Collasso Spaziale"] = {
366716,
},
["Espulsione Arcuata"] = {
366731,
},
["Nucleo Radioattivo"] = {
366943,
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
["Ondata di Polvere"] = {
367486,
},
["Detonazione di Riformazione"] = {
367549,
},
["Stella Malvagia Potenziata"] = {
367621,
367631,
367632,
367634,
369353,
},
["Folata Cosmica"] = {
367760,
},
["Brandistocco"] = {
367787,
},
["Scheggia di Fenditura Pulsante"] = {
368747,
},
["Nucleo d'Intensità del Rivendicatore"] = {
367836,
368932,
},
["Eclissi Tetra"] = {
369318,
},
["Speranza del Leone"] = {
368689,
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
["Luce Epurante"] = {
368428,
419672,
419695,
},
["Maree Cosmiche"] = {
368445,
},
["Protocollo d'Esilio"] = {
368478,
},
["Rigenerazione Urh"] = {
368494,
},
["Armatura Divina"] = {
368548,
368549,
368550,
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
["Detonazione Carica"] = {
368958,
370380,
},
["Raggio Spaccapianeti"] = {
369207,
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
["Blast"] = {
369863,
},
["Relic Keeper"] = {
369964,
370017,
},
["Infusione Predestinata: Scintilla della Creazione"] = {
370404,
},
["Catastrofe Recente"] = {
371001,
},
["Emettitore di Riconfigurazione"] = {
371226,
371254,
371273,
371697,
371840,
373233,
},
["Incursione Predestinata"] = {
371278,
377593,
},
["Eruzione di Riconfigurazione"] = {
371317,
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
["Giustiziato"] = {
1249010,
1249022,
},
["Infusione Predestinata: Barriera di Protoforma"] = {
371703,
},
["Esplosione della Barriera di Protoforma"] = {
371720,
},
["Essenza Replicante"] = {
372286,
372287,
372343,
372359,
372443,
372445,
},
["Veemenza Ardente"] = {
372307,
400370,
},
["Conduttore Sacro"] = {
372350,
},
["Devozione di Mana"] = {
372358,
372362,
},
["Bufere del Canto"] = {
372370,
},
["Guida del Giudizio"] = {
372417,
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
["Tomo Sacro"] = {
372515,
},
["Runa della Cura"] = {
372599,
},
["Runa del Fuoco"] = {
372602,
},
["Vampa Empirea"] = {
372616,
372617,
},
["Globo Risonante"] = {
372623,
372650,
372652,
372684,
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
["Parola Divina"] = {
372760,
},
["Favore Divino: Castigo"] = {
372761,
},
["Favore Divino: Santuario"] = {
372783,
},
["Parola Divina: Santuario"] = {
372784,
372787,
},
["Favore Divino: Serenità"] = {
372791,
},
["Guida del Pozzo di Luce"] = {
372840,
},
["Attivatore del Pozzo di Luce"] = {
372845,
},
["Protettore dei Fragili"] = {
373035,
373036,
},
["Bastione Sacro"] = {
373038,
},
["Indennità"] = {
373049,
},
["Lezione d'Umiltà"] = {
373052,
},
["Pugno del Drago Sacro"] = {
373236,
397647,
397649,
397651,
},
["Parola del Potere: Vita"] = {
373481,
400054,
440678,
},
["Weakening Poison"] = {
373784,
},
["Giudizio di Tyr"] = {
456115,
456118,
},
["Bruciatura Celestiale"] = {
373908,
},
["Energia Celestiale"] = {
373910,
},
["Pagamento del Bottino"] = {
373981,
373982,
},
["Decadimento"] = {
1284531,
1284638,
},
["Giudizio Titanico"] = {
377155,
},
["Armamenti del Chierico"] = {
377436,
},
["Parole Pie"] = {
377438,
390933,
},
["Consiglio di Uther"] = {
378425,
},
["Scudo Bastione della Luce"] = {
378974,
},
["Forza della Convinzione"] = {
379008,
},
["Risolutezza del Crociato"] = {
383843,
},
["Energia Crescente"] = {
381306,
},
["Radiosità Interiore"] = {
450720,
},
["Lama Consacrata"] = {
382275,
382522,
404834,
407475,
462970,
},
["Dispositivo di Superamento Meccanismi"] = {
382501,
382502,
},
["Disprezzo di Tyr"] = {
382576,
},
["Scintilla Divina"] = {
383153,
},
["Armati fino ai denti"] = {
383257,
},
["Furia di Liadrin"] = {
383361,
383362,
},
["Decreto Radioso"] = {
383469,
384052,
},
["Giudizio Sconfinato"] = {
383970,
405278,
},
["Sigillo della Carità"] = {
384810,
},
["Sigillo della Pietà"] = {
384906,
},
["Cura Accelerata"] = {
385015,
},
["Seal of the Crusader [NYI]"] = {
385165,
},
["Immagine Residua"] = {
385414,
391309,
},
["Aspirazione alla Divinità"] = {
385417,
},
["Stato di Flusso"] = {
1249540,
},
["Manutenzione"] = {
385883,
392331,
1227334,
1227335,
},
["Dono del Bambino"] = {
386054,
},
["Combustione d'Anima"] = {
386265,
},
["Occhi dell'Inquisitore"] = {
386393,
386396,
},
["Basta!"] = {
386518,
386520,
},
["Caricato Negativamente"] = {
440390,
},
["Retaggio Empireo"] = {
387170,
387178,
387441,
1241358,
},
["Ira del Carnefice"] = {
387196,
},
["Ira di Tyr"] = {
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
["Barlume Divino"] = {
387805,
},
["Luce Interminabile"] = {
387998,
1271221,
},
["Salvatore Lucente"] = {
388005,
},
["Avenging Wrath: Might (NYI)"] = {
388006,
},
["Torcia Lanciafiamme"] = {
433178,
},
["Distruzione del Male"] = {
389737,
},
["Sovraccarico Sangue"] = {
390211,
},
["Luce dall'Oscurità"] = {
390615,
},
["Rapsodia"] = {
390622,
390636,
425500,
},
["Recupero Benedetto"] = {
390771,
},
["Coro Curativo"] = {
390885,
},
["Orazione"] = {
390947,
},
["Gestione Crisi"] = {
390954,
},
["Echi Prismatici"] = {
390967,
},
["Preghiere del Virtuoso"] = {
390977,
},
["Pontefice"] = {
390980,
390989,
},
["Tessitura della Luce"] = {
390992,
390993,
},
["Preghiere Rivitalizzanti"] = {
391208,
},
["Rinnovamento Potenziato"] = {
430538,
},
["Ultrafioritura"] = {
1237210,
1265302,
},
["Cura Rapida Migliorata"] = {
393870,
},
["Frammentazione Titanica"] = {
393907,
393908,
393910,
393912,
},
["Barriera Malfunzionante"] = {
393937,
},
["Schianto del Circuito"] = {
393998,
},
["Spettacolo Territoriale"] = {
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
["Luce di Tyr"] = {
399294,
},
["[DNT] - Unused Tyr Ability 5"] = {
399296,
},
["Scavo in Profondità"] = {
400025,
},
["Bracciale Amalgamato"] = {
400364,
},
["Esecuzione Zelante"] = {
404271,
404277,
404301,
408659,
},
["Effetto Sparizione Oggetto di Gioco"] = {
402892,
469129,
470621,
},
["Causa Virtuosa"] = {
402912,
402916,
},
["Pietra del Magma Furente"] = {
404741,
},
["Pietra del Vile Entropico"] = {
402934,
},
["Pietra della Tenuità Oscura"] = {
402955,
405257,
},
["Pietra del Crepuscolo Profetico"] = {
402959,
},
["Tregua del Crociato"] = {
403042,
403044,
},
["Onda del Giudizio"] = {
403169,
},
["Droni d'Espulsione"] = {
403201,
},
["Magma Entropico"] = {
403311,
},
["Fumo Caotico"] = {
403321,
},
["Barriera Concentrata"] = {
403441,
},
["Benedizione Forgialuce"] = {
403460,
403479,
406468,
407467,
},
["Giudizio della Giustizia"] = {
408383,
},
["Lama della Giustizia Migliorata"] = {
403745,
},
["Martello e Incudine"] = {
433717,
433718,
433722,
},
["Martelli Benedetti"] = {
404047,
404139,
404140,
},
["Giudice Divino"] = {
406975,
406983,
1306161,
1306162,
1306923,
1310461,
},
["Assalti del Crociato"] = {
404542,
406833,
406834,
1226662,
1307499,
},
["Ira dell'Ordine"] = {
405020,
},
["Giudice, Giuria e Boia"] = {
1253174,
},
["Luce Intima"] = {
405757,
},
["Rettitudine del Guardiano dei Titani"] = {
405761,
},
["Vigore dei Titani"] = {
406120,
},
["Ausilio Divino"] = {
408386,
},
["Globo Purificante"] = {
406641,
406642,
406643,
406644,
},
["Fendente del Templare"] = {
406647,
447142,
},
["Spazzata del Templare"] = {
406661,
},
["Eradicazione del Nemico"] = {
406671,
457048,
},
["Innescato per l'Estirpazione"] = {
406690,
},
["Ira Vendicativa"] = {
422969,
},
["Scatto di Luce"] = {
1263803,
1263805,
},
["Brocchiero d'Impatto Adombrato"] = {
410228,
},
["Cuordifuoco"] = {
408399,
408400,
408461,
},
["Fede Assoluta"] = {
410183,
},
["Infusione Sacra"] = {
414214,
},
["Barriera Radiosa"] = {
1248847,
1248865,
1249595,
1261023,
},
["Manichino di Anatra Gigantesca"] = {
410269,
},
["Forza di Tyr"] = {
411353,
411371,
},
["Sfera della Purificazione"] = {
412090,
412093,
412095,
},
["Sottoluce Accecante"] = {
412368,
},
["Luce del Vincolo"] = {
412747,
},
["Radiosità Antica"] = {
413023,
},
["Sabbie Sfasate nel Tempo"] = {
413444,
},
["Arditezza"] = {
432919,
},
["Convinzione della Luce"] = {
414073,
},
["Giudizio Virtuoso"] = {
414113,
},
["Luce Traboccante"] = {
414133,
461499,
},
["Radiosità Splendente"] = {
1241866,
},
["Chiarore dell'Alba"] = {
414170,
},
["Mano della Divinità"] = {
414273,
1242008,
},
["Rettitudine Brillante"] = {
414444,
414445,
414448,
},
["Equipaggiamento Spadone Campione di Verargento"] = {
414669,
414670,
},
["Benedizione dei Re Eterni"] = {
414873,
},
["Tocco del Frammento di Val'anyr"] = {
414875,
414912,
},
["Assalto del Re"] = {
414955,
},
["Benedizione della Forgia della Luce"] = {
416871,
},
["Forgia della Luce"] = {
416876,
},
["Turbinio Bagnato"] = {
417314,
},
["Castigo della Forgia della Luce"] = {
417747,
},
["Sgomento"] = {
417855,
},
["Assalto Infuso d'Ordine"] = {
417926,
417936,
},
["Pietra di Tyr Echeggiante"] = {
417957,
417960,
417961,
417967,
418080,
},
["Epurazione degli Estranei"] = {
417955,
418010,
},
["Specchio dei Domani Infranti"] = {
418076,
},
["Vilmannaia"] = {
418257,
},
["Balzo del Caos"] = {
418553,
},
["Rogo del Caos"] = {
418578,
418582,
},
["Parola del Potere: Mrglflurg"] = {
419150,
},
["Vilfalciata"] = {
419241,
},
["Luce del Leone"] = {
419268,
},
["Penitenza Definitiva"] = {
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
["Baluardo del Disordine"] = {
419337,
419338,
},
["Dominio dell'Infinito"] = {
419423,
},
["Borraccia"] = {
419830,
},
["Frammenti di Stella"] = {
1240204,
},
["Raffica di Ghiande"] = {
420377,
420382,
420446,
},
["Scudo Perfetto"] = {
420579,
459279,
},
["Reliquia di Uldum"] = {
449326,
462761,
464467,
},
["Barriera Miracolosa"] = {
421557,
421676,
},
["Tregua della Luna"] = {
422371,
424424,
},
["Scudo del Castigatore"] = {
423015,
444731,
444732,
446649,
},
["Detonazione del Castigatore"] = {
423018,
423019,
},
["Martello della Purezza"] = {
423062,
423076,
423121,
446598,
458280,
},
["Riverbero Sarco"] = {
423377,
423379,
},
["Riverenza Sacra"] = {
423510,
427810,
},
["Echi dell'Ira"] = {
423590,
},
["Consecrating Light [DNT]"] = {
424332,
},
["Sanzione Iraconda"] = {
424590,
},
["Candela Incantata"] = {
424956,
438363,
},
["Tregua di Velen"] = {
425049,
1240363,
},
["Raccolta Cera"] = {
425577,
},
["Sogno Addormentato"] = {
426388,
},
["Sigillo della Furia della Luce"] = {
427596,
427597,
},
["Detonazione di Luce"] = {
428011,
448158,
1264696,
1282868,
},
["Defibrillatore della Spedizione"] = {
428256,
},
["Sfacelo"] = {
434635,
434636,
},
["Premonizione di Consapevolezza"] = {
428933,
438734,
},
["Premonizione di Conforto"] = {
428934,
438854,
443526,
459971,
},
["Fiamma della Candela"] = {
431203,
},
["Purificazione Zelante"] = {
430247,
430248,
430250,
430267,
430272,
430548,
},
["Purificazione Bruciante"] = {
430291,
430292,
},
["Spina delle Rivelazioni Scioccanti"] = {
431438,
},
["Martello Empireo"] = {
431398,
431625,
},
["Grazia Solare"] = {
431404,
},
["Volontà dell'Alba"] = {
431406,
431462,
431752,
456779,
},
["Radiosità Persistente"] = {
431407,
},
["Avatar del Sole"] = {
431425,
431907,
431910,
431911,
431939,
463073,
463074,
463075,
},
["Rivelazione Scioccante"] = {
431444,
},
["Sole Eterno"] = {
431452,
},
["Vile"] = {
431470,
},
["Raggi Abbaglianti"] = {
431480,
431481,
},
["Stella del Mattino"] = {
431482,
431539,
431568,
},
["Filo del Fato"] = {
443515,
443519,
},
["Crociata Sacrosanta"] = {
461867,
461885,
},
["Cura del Lampionaio"] = {
431953,
},
["Guarigione Illuminata"] = {
432037,
},
["Ira Infinita"] = {
452244,
},
["Solidarietà"] = {
432802,
},
["Preavviso"] = {
432804,
},
["Risolutezza Condivisa"] = {
432821,
},
["Nessuna Paura del Male"] = {
432834,
},
["Deporre le Armi"] = {
432866,
},
["Affondo Fasico"] = {
432969,
},
["Destriero Implacabile"] = {
442221,
442264,
},
["Legami d'Amicizia"] = {
433710,
},
["Benedizione della Forgia"] = {
433011,
434132,
},
["Certezza Benedetta"] = {
433015,
433019,
},
["Errore di Miscela"] = {
433063,
},
["Guida Divina"] = {
433106,
433807,
433808,
460822,
1228455,
1310389,
},
["Rito della Santificazione"] = {
433568,
},
["Rito del Giuramento"] = {
433583,
433682,
},
["Egida di Forgiardente"] = {
433720,
463154,
},
["Volontà del Profeta"] = {
433905,
},
["Incursione Risvegliata"] = {
434417,
},
["Benedizione della Fiamma Sacra"] = {
435088,
435093,
},
["Espulsione di Luce"] = {
435156,
},
["Luce Cristallizzata"] = {
435269,
},
["Lenti del Focus Elementali"] = {
461185,
},
["Potenziamento di Luce"] = {
436305,
455669,
},
["Contusione Leggera"] = {
436316,
},
["Presenza Mascherata"] = {
436366,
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
["Premonizione di Pietà"] = {
438733,
},
["Premonizione di Chiaroveggenza"] = {
438855,
440725,
},
["Idolo Toccato dalla Luce"] = {
439329,
458966,
458969,
458972,
},
["Aurora"] = {
439760,
},
["Salvare la Situazione"] = {
458650,
},
["Sparo della Scialuppa"] = {
440819,
},
["Frenesia Virtuosa"] = {
441197,
},
["Martire Sacro"] = {
441207,
441208,
},
["Lancia della Luce"] = {
442124,
448054,
},
["Impugnatura dell'Arma Benedetta"] = {
447005,
},
["Caduta Avvolta da Ragnatele"] = {
441715,
},
["Ragnatela Reattiva"] = {
442232,
},
["Fili Protettivi"] = {
442489,
},
["Emblema di Stima dei Terrigeni"] = {
443238,
},
["Sigillo dell'Armonia Algari"] = {
452318,
},
["Rintocco di Mereldar"] = {
443539,
},
["Impatto Curativo"] = {
443628,
},
["Impatto Protetto"] = {
443629,
},
["Brace Unificatrice"] = {
447303,
},
["Scintilla di Beledar"] = {
446224,
446234,
},
["Aria Purificata"] = {
443860,
},
["Brigata Sacra"] = {
443962,
450909,
},
["Attizzamento Fiamma"] = {
444609,
444610,
444611,
444612,
460838,
460871,
460872,
},
["Luce Purificante Potenziata"] = {
444617,
444618,
},
["Protezione della Salvezza"] = {
444622,
444628,
444693,
},
["Ira dei Templari"] = {
444728,
},
["Benedizione della Fiamma"] = {
444912,
444914,
},
["Autorità della Potenza Radiosa"] = {
448730,
448744,
},
["Autorità della Determinazione Ardente"] = {
449209,
},
["Dirigibile delle Scorribande"] = {
455563,
},
["Influenza di Beledar"] = {
452526,
},
["Pira Sacrificale"] = {
1218149,
},
["Scintilla Fiammeggiante di Beledar"] = {
446402,
},
["Fiamma Sacrificale"] = {
446403,
},
["Pira Scatenata"] = {
446525,
},
["Parola Sacra"] = {
447246,
},
["Aura Radiosa"] = {
447250,
},
["Giudizio della Forgia"] = {
447258,
},
["Incubo Fatale"] = {
462435,
},
["Dono di Luce"] = {
448086,
448087,
},
["Rintocco Sacro"] = {
448791,
1246749,
},
["[DNT]Braunpyke Resurrection"] = {
448808,
},
["Protezione del Guardiatempesta"] = {
449724,
},
["Aureola Divina"] = {
449806,
},
["Compressione dell'Energia"] = {
449874,
},
["Convinzione Radiosa"] = {
450179,
},
["Passi Santificati"] = {
455214,
},
["Resilienza Interiore"] = {
450706,
},
["Protezione della Devozione"] = {
450719,
},
["Ira della Devozione"] = {
450721,
},
["Fiamma Radiosa"] = {
451763,
451764,
},
["Grazia di Beledar"] = {
451929,
451930,
451931,
},
["Frammento di Luce"] = {
451999,
452001,
454051,
454299,
1248740,
},
["Lavoro di Lama Benedetto"] = {
452309,
},
["Studente della Sofferenza"] = {
453236,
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
["Colpo Radioso"] = {
452764,
},
["Moneta Vincolafato (Testa)"] = {
452923,
456479,
},
["Ricordo di Morte Ingannata"] = {
453490,
453492,
},
["Parola di Supremazia"] = {
453726,
},
["Alterazione Affinata"] = {
453729,
},
["Punizione di Sacrofuoco"] = {
453763,
},
["Nova di Sacrofuoco"] = {
453766,
},
["Potere Manifesto"] = {
453783,
},
["Montone Litico dell'Ordinante Terrigeno"] = {
453785,
},
["Fusione di Luce e Pazzia"] = {
453799,
},
["Ciclo d'Energia"] = {
453828,
},
["Infusione Concentrata"] = {
453844,
},
["Energia Risonante"] = {
453845,
453846,
},
["Impulso Adrenalinico"] = {
453848,
453852,
},
["Forma Perfezionata"] = {
453917,
},
["Urla Incessanti"] = {
453918,
453936,
453943,
},
["Potenza Duratura"] = {
454001,
454002,
},
["Talismano della Fiamma"] = {
454354,
454356,
},
["Vendetta Vivace"] = {
455163,
},
["Dono della Pura Fiamma"] = {
455429,
},
["Danni Periodici Fino alla Cancellazione"] = {
455320,
},
["Fregio Lucente di Arathor"] = {
455433,
455434,
},
["Torrente Risonante"] = {
455879,
455883,
},
["Assalto d'Azerite"] = {
455893,
},
["Pletora di Proiettili"] = {
456627,
},
["Squarcio Cosmico"] = {
1231097,
},
["Predica Rovente"] = {
458804,
},
["Luce Stellare Imbrigliata"] = {
460531,
},
["Verità Imperante"] = {
461529,
461546,
},
["Preghiera Oscura"] = {
462663,
},
["Carapace Incrinato"] = {
1279516,
},
["Parola del Potere: Tregua"] = {
464344,
},
["[DNT] Light"] = {
1286632,
},
["Protezione Personale"] = {
465310,
},
["[DNT] Ground Pick Up"] = {
465670,
465678,
},
["Schianto Potente"] = {
466836,
466837,
},
["Sigillo dello Spezzamagie"] = {
467248,
},
["Distruzione di Massa"] = {
1249433,
},
["Assalto Virtuoso"] = {
467717,
},
["Canonizzato"] = {
467759,
467761,
},
["Inseguimento Devoto"] = {
467780,
1224540,
},
["Carica Penitente"] = {
467890,
},
["Tempesta Purificante"] = {
468546,
},
["Assalto di Ferrovile"] = {
468569,
},
["Disastro Previsto"] = {
468820,
470484,
},
["[DNT] Cone Slash"] = {
468583,
},
["Forza Cristallina"] = {
468745,
},
["Sparizione Periodica Oggetto di Gioco"] = {
469130,
470622,
},
["Fiammata d'Epurazione"] = {
469318,
469572,
},
["Giusta Ricompensa"] = {
469413,
},
["Portaluce"] = {
469421,
},
["Taglio Virtuoso"] = {
469564,
469568,
},
["Temprato in Battaglia"] = {
469703,
469704,
469814,
469822,
},
["Fuoco Raffinante"] = {
469882,
469883,
},
["Predica Autoritaria"] = {
469886,
},
["Grazia Persistente"] = {
469948,
},
["Assalto Castigatore"] = {
470116,
},
["Disgrazia"] = {
470137,
470138,
},
["Infusione Radiosa"] = {
470605,
470606,
470607,
470623,
},
["Bruciatura Radiosa"] = {
470608,
},
["Metamorfosi del Vuoto"] = {
473671,
1217607,
},
["Evangelismo"] = {
472433,
},
["Assalto Amplificato"] = {
473335,
},
["Lancia del Vuoto"] = {
473661,
},
["Aura del Fanatismo"] = {
473815,
473820,
473824,
473827,
},
["Colpo dello Zelota"] = {
473816,
473817,
473821,
473825,
},
["Unità di Riciclaggio dei Nuclei"] = {
1214741,
},
["Preghiera Curativa"] = {
1214471,
},
["Divinità"] = {
1215241,
1216314,
},
["Santità Eterna"] = {
1215245,
},
["Luce della Dispersione"] = {
1215266,
},
["Lancia del Vuoto Potenziata"] = {
1217611,
},
["Dardo Frenetico"] = {
1217634,
},
["Infuso di Luce"] = {
1258659,
1258662,
},
["Frattura del Nexus"] = {
1226341,
},
["Breccia Abissale"] = {
1219078,
1219210,
},
["Lancia della Spira di Luce"] = {
1221705,
1221706,
},
["Tornado Arcobaleno"] = {
1222133,
},
["Collera del Divoratore"] = {
1222232,
1226330,
1226539,
},
["Oblio Incombente"] = {
1223202,
1235045,
},
["Sfogo Radioso"] = {
1223414,
1225621,
},
["Guarigione Radiosa"] = {
1223415,
},
["Portatore della Torcia"] = {
1266113,
1266627,
},
["Evocazioni della Luce"] = {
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
["Scarto Torcia"] = {
1223622,
},
["[DNT]Hammer of Justice"] = {
1223648,
},
["Esplosione Solare Forzata"] = {
1223736,
},
["[DNT]Power Word: Shield"] = {
1223748,
},
["[DNT]Consecration"] = {
1223756,
1223757,
},
["Tomo Benedetto dell'Abate"] = {
1223887,
},
["Tomo Benedetto dello Zelota"] = {
1223898,
},
["Tomo Benedetto del Crociato"] = {
1223901,
},
["Tomo Benedetto del Chierico"] = {
1223903,
},
["Dardo Purificatore"] = {
1224018,
1241680,
1242130,
1251721,
},
["Luce Spiraleggiante"] = {
1224821,
},
["Approvazione di Faol"] = {
1228382,
1284956,
1291029,
},
["Immagini Frattali"] = {
1227760,
},
["Ordine: Assedio"] = {
1225016,
},
["Lampo Epurante"] = {
1225025,
},
["Frantumazione Galattica"] = {
1225331,
1234817,
1234896,
},
["[DNT] Empower Arator Visual"] = {
1225571,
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
["Sutura"] = {
1225992,
1232549,
},
["Colpo Annientastelle"] = {
1226360,
1226449,
},
["Nova Annientastelle"] = {
1226042,
},
["Fanatismo della Luce"] = {
1226256,
},
["Morte Rotante"] = {
1226587,
1226641,
},
["Sfregio del Crepuscolo"] = {
1226363,
},
["Orbita Oscura"] = {
1226384,
},
["Immagine del Sovrano"] = {
1226404,
},
["Spezzato dalle Stelle"] = {
1226420,
},
["Egida Echeggiante"] = {
1226505,
},
["Potenziamento Malefico"] = {
1226469,
},
["Summon Flying Mount [DNT]"] = {
1226818,
1285487,
1285492,
},
["Contraccolpo del Nexus"] = {
1226859,
},
["Collisione di Stelle"] = {
1226879,
},
["Candela di Sicurezza di Zampetta"] = {
1226910,
1226914,
},
["Vampa Abissale"] = {
1226968,
},
["Protezione della Fiamma Sacra"] = {
1227124,
},
["Cataclisma Astrale"] = {
1227348,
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
1239541,
},
["Oblio Instabile"] = {
1227767,
1229335,
},
["Condensazione Ala del Vuoto"] = {
1227715,
1227897,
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
["Divinazione Liquida"] = {
1228333,
1229230,
},
["Fascia del Fuoco Solare"] = {
1241522,
},
["Holy Fire Funeral Rites [DNT]"] = {
1229034,
},
["Egida Rovinata"] = {
1230151,
},
["Schiacciamento Cosmico"] = {
1230690,
1230691,
},
["Armamenti Sacri"] = {
1230810,
1230813,
},
["[DNT] Sacred Armament"] = {
1230894,
},
["Fissione"] = {
1231194,
},
["Sciame del Vuoto"] = {
1272955,
1272957,
1273027,
},
["Luce del Redentore"] = {
1231808,
},
["Absorb Test"] = {
1231870,
},
["Variazione Temporale"] = {
1236723,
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
["Disco d'Accrescimento"] = {
1252456,
},
["Prisma Fatuo Inflessibile"] = {
1239674,
},
["Abbraccio di Xe'ra"] = {
1233613,
1253136,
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
["Io Sono le Mie Cicatrici!"] = {
1242022,
},
["Tocco di Malizia"] = {
1242992,
},
["Magie Instabili"] = {
1234774,
},
["Fauce Cosmica"] = {
1234902,
},
["Bagliore Dimensionale"] = {
1234541,
},
["Antenna Astrale"] = {
1239641,
},
["Slancio Seminaluce"] = {
1235546,
},
["Collasso del Nexus"] = {
1234906,
},
["Squartamento Dimensionale"] = {
1234907,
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
["Raggio di Fiordiluce"] = {
1235574,
},
["Dardo di Luce"] = {
1235616,
1238063,
1263697,
},
["Mondo Spezzato"] = {
1237080,
},
["Crescita Eccessiva della Fioritura di Luce"] = {
1235752,
},
["Terra Bruciata dalla Luce"] = {
1235828,
},
["Benedizione di Nalorakk"] = {
1236351,
},
["Soffio Cosmico"] = {
1236548,
},
["Nucleo Esaurito"] = {
1236835,
1237766,
1259146,
1259147,
},
["Protezione dell'Alba"] = {
1237015,
1237017,
},
["Frenesia Luminosa"] = {
1237075,
1263420,
},
["Scarica del Fanatismo"] = {
1237158,
},
["Sete Insopportabile"] = {
1237193,
},
["Scarica Gamma"] = {
1237325,
},
["Legatura Divorante"] = {
1259213,
1259216,
1259229,
},
["Protezione della Palizzata"] = {
1237611,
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
["[PH] Pitlord AoE"] = {
1237722,
},
["Contrizione della Palizzata"] = {
1237736,
},
["Anima di Adarus"] = {
1237767,
},
["Abbraccio dell'Anima Infranta"] = {
1237859,
},
["Raggi di Lucefauce"] = {
1238368,
1238463,
},
["Momento di Fame"] = {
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
["11.2 Delves - Ethereals - AI Behavior: Levitate (Hufton)"] = {
1238786,
},
["Assalto Frantumato"] = {
1238840,
},
["Arma Minore"] = {
1239091,
1239276,
1239282,
},
["Che Ascia Vuoi?"] = {
1239147,
},
["Protezione Frenetica"] = {
1239216,
},
["Tempesta Frenetica"] = {
1239224,
},
["Massacro Cosmico"] = {
1239401,
1239494,
},
["Seconda Occasione"] = {
1239537,
},
["Voracità: Sigillo della Fiamma"] = {
1239540,
},
["Prognosi Tempestiva"] = {
1239608,
1246798,
},
["Velocità Visionaria"] = {
1239609,
},
["Infusa di Luce"] = {
1239622,
},
["Bruciatura di Luce del Vortice"] = {
1239806,
},
["Fuocoluce"] = {
1239825,
},
["Raggi di Fuocoluce"] = {
1239919,
},
["Scarica Slegata"] = {
1239967,
},
["Gloria Bruciante"] = {
1239970,
},
["Tempesta di Lame Benedetta"] = {
1240034,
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
["Effetto Sparizione Palla di Neve"] = {
1241006,
},
["Piuma della Luce"] = {
1241162,
1243559,
1270306,
},
["Rabbia di Lucevuota"] = {
1241267,
1241268,
},
["Braci di Belo'ren"] = {
1241282,
},
["Slancio della Luce"] = {
1241291,
1241292,
1241293,
},
["Conflagrazione Radiosa"] = {
1241502,
},
["Richiamo del Virtuoso"] = {
1241511,
},
["Fede Bruciante"] = {
1241531,
},
["Campane dei Cieli"] = {
1241542,
},
["Ornamenti di Seta del Fuoco Solare"] = {
1241632,
},
["Editto della Lucevuota"] = {
1241640,
1241678,
},
["Editto della Luce"] = {
1241646,
1261217,
},
["Benedizioni del Pozzo Lunare"] = {
1241653,
},
["Barriera Serafica"] = {
1241714,
1241717,
},
["Artiglio Benedetto dalla Luce"] = {
1241783,
1241799,
},
["Chiazza di Luce"] = {
1241838,
1241840,
},
["Forma della Luce"] = {
1241878,
1244536,
},
["Convergenza di Lucevuota"] = {
1241932,
1242515,
1242517,
1261446,
},
["Immolazione dell'Anima"] = {
1242475,
},
["Penna della Luce"] = {
1241992,
1242093,
1242232,
1263430,
},
["Morbo del Custode della Luce"] = {
1242200,
1254046,
},
["Penne Infuse"] = {
1242260,
},
["Chiamata della Legione: Inquisitore Infernale"] = {
1242276,
},
["Portal: Voidstorm Muster Point [DNT]"] = {
1242359,
1285019,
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
["Soffio della Fioritura di Luce"] = {
1242664,
},
["Frammentanime Migliorato"] = {
1242763,
},
["Dolce Liberazione"] = {
1242768,
1244307,
},
["Incubazione delle Fiamme"] = {
1242792,
},
["Fiamme di Luce"] = {
1242803,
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
["Benedizione della Cappellana"] = {
1242914,
1243075,
},
["Tecniche Proibite"] = {
1242917,
},
["Echi Radiosi"] = {
1242981,
},
["Artigli Radiosi"] = {
1243131,
},
["Bomba in Picchiata Fiorente"] = {
1243149,
},
["Cercatori della Fioritura di Luce"] = {
1243258,
1243260,
1243261,
},
["Fiamma Immortale"] = {
1243320,
},
["Tormento della Luce"] = {
1243342,
1254235,
},
["LSH Test Heal Absorb"] = {
1243499,
},
["Spazio Spezzato"] = {
1243693,
1243694,
},
["Frammento di Spazio"] = {
1243699,
},
["Dardo Leggero"] = {
1243733,
},
["Perforazione di Lucevuota"] = {
1243866,
},
["Separazione Radiosa"] = {
1243963,
1243967,
},
["Fessura Radiosa"] = {
1243987,
},
["Fessura Accecante"] = {
1243988,
},
["Tazavesh, il Bazar Celato, Modalità Difficile"] = {
1244018,
},
["Braci Imperiture"] = {
1244019,
1244022,
},
["Luce Solare Rovente"] = {
1244070,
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
["Fossa della Voracità"] = {
1244262,
1244263,
},
["Ombra Separata"] = {
1244302,
1244303,
},
["Marciume"] = {
1244332,
1244334,
},
["Bruciature Eterne"] = {
1244344,
},
["Bruciatura da Luce"] = {
1244345,
1244348,
},
["Dardo di Balista"] = {
1254318,
1254320,
1254322,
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
["Luce Fiorente"] = {
1244628,
},
["Cercatori Radiosi"] = {
1244660,
},
["Faro del Salvatore"] = {
1244878,
1244893,
1245367,
1245368,
1245369,
1270083,
1270102,
1280173,
},
["Vilsguardo Persistente"] = {
1245122,
1245166,
1246915,
},
["Destabilizzato"] = {
1265412,
},
["Rivendicazione Gloriosa"] = {
1245332,
1245339,
1245353,
},
["Visione di Santità"] = {
1245354,
},
["Rintocco del Mietitore"] = {
1245470,
},
["Frantumazione d'Essenza"] = {
1245759,
},
["Crociata Valorosa"] = {
1245979,
1246042,
1246142,
},
["Brace della Luce"] = {
1246008,
},
["Ammonimento della Luce"] = {
1246121,
},
["Impeto del Vuoto"] = {
1246160,
},
["Autorità Empirea"] = {
1246481,
},
["Verdetto Travolgente"] = {
1246488,
},
["Serenità Definitiva"] = {
1246517,
1250548,
1250581,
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
["Raggio di Luce Concentrato"] = {
1246751,
},
["Comando Verdeggiante"] = {
1255371,
1255372,
1280661,
},
["Linfa di Luce"] = {
1246753,
},
["Hammer of Justice [DNT]"] = {
1246667,
},
["Rovi Fiorenti"] = {
1246849,
1246852,
},
["Essenza della Fioritura di Luce"] = {
1247160,
},
["Nebbia Radiosa"] = {
1246910,
},
["Bile Fiorente"] = {
1246952,
1246953,
1260800,
1260801,
1285838,
1285883,
},
["Scoppio Fluorescente"] = {
1247039,
},
["Potenza della Fioritura di Luce"] = {
1247052,
},
["Artiglio Frattale"] = {
1247212,
1247213,
},
["Xylema Melmoso"] = {
1247377,
1247644,
},
["Raggio della Fioritura di Luce"] = {
1247513,
1260803,
1285894,
},
["Ingordigia d'Anime"] = {
1247534,
},
["Scarica della Fioritura di Luce"] = {
1247536,
},
["Istinto Demoniaco"] = {
1247538,
},
["Raffica di Fiori e Spine"] = {
1247641,
1260790,
},
["Colpo di Spore di Luce"] = {
1247669,
},
["Granaculeo"] = {
1247685,
},
["Follia di Luce"] = {
1247981,
},
["Fuoco di Sfregioluce"] = {
1247975,
1264429,
1265960,
1265984,
1271433,
},
["[DNT] Lightbloom Beam"] = {
1248020,
},
["Aura di Pace"] = {
1248451,
1248452,
1250812,
},
["Sovraccarico Stellare"] = {
1248479,
},
["Frammenti di Luce"] = {
1248743,
},
["Editto del Santuario"] = {
1265780,
},
["Mandato della Morte Sacra"] = {
1261341,
},
["Morso Fiorente"] = {
1248950,
},
["Fioritura Sbocciante"] = {
1248982,
1260797,
},
["Speranza Ritrovata"] = {
1249220,
},
["Colpa"] = {
1316458,
1316459,
1316460,
},
["Nova della Scheggia Stellare"] = {
1249454,
},
["Scheggia Stellare"] = {
1249456,
1254385,
},
["Parole Ispiratrici"] = {
1250562,
},
["Tocco Angelico"] = {
1250565,
},
["Sussurro della Presenza del Vespro"] = {
1263445,
},
["Supplica Radiosa"] = {
1250684,
},
["Aura dell'Acutezza"] = {
1250745,
1250746,
},
["Giudizio del Vendicatore"] = {
1251045,
1251046,
1251049,
1251427,
},
["Resina del Morbo"] = {
1251345,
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
["Illuminazione Radiosa"] = {
1251613,
},
["Cristallo del Vespro"] = {
1251653,
1251654,
1251655,
},
["Frattura Cosmica"] = {
1251789,
1251807,
},
["Giudizio dei Giusti"] = {
1251840,
},
["Prescelto di Odyn"] = {
1252193,
},
["Ordini Empirei"] = {
1252198,
},
["Ingresso nella Mischia"] = {
1252685,
1252686,
1252687,
1252688,
},
["Emettitore Cosmico Illegale"] = {
1252705,
1252710,
},
["Passaggio Vincolaluce"] = {
1252764,
1252808,
1252810,
1252838,
},
["Cristallo dell'Alba"] = {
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
["Barriera di Albaluce"] = {
1253103,
1253104,
1253770,
1253771,
1262751,
},
["Ordine del Castigatore Sacro"] = {
1260076,
1260079,
},
["Colpo Vorpal"] = {
1281756,
},
["Caduta dal Vuoto"] = {
1253304,
1256301,
1256302,
1256322,
},
["Fioretto Radioso"] = {
1266012,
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
["Fioritura di Cadavere"] = {
1253850,
},
["Signore dell'Oscurità"] = {
1253590,
1253591,
1253827,
},
["Cancellazione Rapida"] = {
1253668,
},
["Ora Finale"] = {
1253805,
},
["Concentrazione Ultraterrena"] = {
1253817,
},
["Dispersione Brillante"] = {
1253864,
1255503,
1282790,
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
["Lacrime di L'ura"] = {
1254250,
1254257,
1254258,
1254259,
1254262,
},
["Razzia Sfregiavuoto"] = {
1254561,
1254769,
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
["Nova Vorace"] = {
1254856,
},
["Dardo Entropico"] = {
1254928,
},
["Sfregio Radioso"] = {
1255310,
1257746,
1277597,
},
["Martello Zelante"] = {
1255452,
},
["Giustizia Imminente"] = {
1255466,
1255469,
},
["Tempesta del Crociato"] = {
1255567,
},
["Esperimento Alchemico Studentesco"] = {
1255598,
},
["Alba Radiosa"] = {
1255627,
},
["Radiosità Rovente"] = {
1255738,
1255739,
1258599,
1258603,
1258606,
1273073,
1276639,
},
["Pietrasole Radiosa"] = {
1255947,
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
["Dardo Benedetto dalla Luce"] = {
1256559,
},
["Splendore del Virtuoso"] = {
1257064,
},
["Granulo Radioso"] = {
1257320,
1257323,
1257325,
},
["Astuzia Divina"] = {
1257613,
},
["Scheggia Scintillante"] = {
1257714,
1257718,
1257725,
1257731,
1257735,
1257794,
1257825,
},
["Esplosione della Scheggia"] = {
1257737,
},
["Litania dell'Ira Lucecieca"] = {
1263727,
},
["Faro dell'Ira Lucecieca"] = {
1263725,
},
["Bengala Radioso"] = {
1258423,
1258424,
1258425,
1258427,
},
["Brace Radiosa"] = {
1258426,
},
["[DNT]Light Infused"] = {
1258664,
},
["Punizione Torrenziale"] = {
1258853,
},
["Scossa di Zed!"] = {
1259087,
},
["Radiosità Sacra"] = {
1259212,
},
["Dardo Divorante"] = {
1259218,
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
},
["Editto del Guardiano"] = {
1260763,
1260826,
1260832,
},
["Fine della Luce"] = {
1284699,
},
["Immersione del Vento Impetuoso"] = {
1261345,
1261346,
},
["Armatura di Anime"] = {
1261414,
},
["Raffica di Fioritura di Luce"] = {
1261419,
},
["[DNT] RP Approach - Clone Attack"] = {
1261471,
},
["Regno dei Caduti"] = {
1261460,
},
["Morte Sacra"] = {
1261555,
},
["Tithe"] = {
1333146,
},
["Eclissato"] = {
1262055,
},
["Impatto Sacro"] = {
1289366,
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
["Salva della Fioritura di Luce"] = {
1262709,
},
["Eco di Luce Dirompente"] = {
1262736,
},
["Grazia Divina"] = {
1262755,
1262758,
1262760,
1262763,
1262766,
},
["Disfatta Linfosa"] = {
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
["Infusione della Presenza del Vespro"] = {
1263446,
},
["Infiorescenza Zampillante"] = {
1263628,
1271385,
},
["Camminata nella Luce"] = {
1263782,
},
["Eco Sacra"] = {
1263785,
1266724,
},
["Lucore Interminabile"] = {
1263787,
},
["Nato nella Luce Solare"] = {
1263920,
1264050,
},
["Ultima Luce"] = {
1276487,
1276495,
1276503,
1276515,
1276523,
1288932,
1289760,
1289766,
1292446,
1305425,
1305427,
1311977,
},
["Guscio d'Uovo Eterno"] = {
1264144,
},
["Bombing Run Complete: Vehicle Exit [DNT]"] = {
1264312,
},
["Vampata Luciferina"] = {
1264354,
},
["Crescendo Cosmico"] = {
1264948,
},
["Comando Radioso"] = {
1264966,
1264969,
},
["Passo Lampo"] = {
1265008,
},
["Scarica Accecante"] = {
1265317,
1265320,
},
["Spina della Fioritura"] = {
1265326,
},
["Pantano Dissacrato"] = {
1265329,
},
["Pantano Consacrato"] = {
1265370,
},
["Barlume Maligno"] = {
1265511,
},
["Verso la Luce"] = {
1265595,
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
["Testo Sacro"] = {
1266394,
},
["Testo Incendiario"] = {
1266407,
},
["Squartamento Speculare"] = {
1269218,
1269220,
1271956,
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
["Cristalli dell'Alba"] = {
1266945,
},
["Gloria dell'Avanguardia"] = {
1267228,
1269142,
1269175,
},
["Repulsione dello Scudo del Vuoto"] = {
1268837,
},
["Strillo Cosmico"] = {
1268948,
},
["Sguardo Diabolico"] = {
1269885,
1269886,
1269892,
},
["Stretta del Cosmo"] = {
1270011,
},
["Consunzione Controllata"] = {
1270580,
1270582,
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
["Ingozzamento del Vuoto"] = {
1271193,
1271197,
},
["Esposizione del Nucleo"] = {
1271511,
},
["Furia della Stella"] = {
1271663,
},
["Pioggia Entropica"] = {
1281957,
},
["Tocco Benedetto"] = {
1271945,
},
["Conservazione dell'Energia"] = {
1272308,
},
["Sfogo Concentrato"] = {
1272320,
},
["Potenziale Realizzato"] = {
1272326,
},
["Parole di Saggezza"] = {
1272352,
},
["Consapevolezza del Profeta"] = {
1272359,
},
["Visione in Corso"] = {
1272363,
},
["Spirito Zelante"] = {
1272380,
1272423,
1272425,
1276243,
1276476,
1276713,
1276719,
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
["Fervore Sacro"] = {
1272666,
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
["Grifone dei Crestabianca"] = {
1272853,
},
["[dnt] Dispel Magic Visuals"] = {
1272938,
},
["12.0.0 [BEH] Holy Bolt Volley - IGC"] = {
1272992,
},
["Requiem della Morte"] = {
1273158,
1273375,
1286915,
},
["Collegamento Dimensionale"] = {
1276062,
},
["Soffio di Albafuoco"] = {
1276247,
1276373,
},
["Reintegrazione"] = {
1276276,
1276278,
1276369,
1276435,
1276440,
},
["Aureola Albafolle"] = {
1276399,
1276427,
1276436,
1276468,
1276470,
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
["Consacrazione Divina"] = {
1276981,
1276982,
1287730,
1287733,
1287734,
},
["Raccolta Stendardo"] = {
1277040,
},
["Stendardo Lacero"] = {
1277041,
},
["Cella Stendardo Scelta per Funzione"] = {
1277111,
},
["Evocazione: Cella Stendardo"] = {
1277113,
},
["Stendardo Piazzato"] = {
1277188,
},
["Cuspide Scarlatta di Benthar"] = {
1278765,
1287462,
},
["[DNT] Chloe Test 2"] = {
1278889,
},
["Carapace di Arenaria"] = {
1279185,
1280163,
},
["Sfruttamento del Cosmo"] = {
1279247,
},
["Farmacon Fungino"] = {
1279443,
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
["Liadrin's Beam [DNT]"] = {
1279807,
},
["[DNT] One Health"] = {
1280900,
},
["[DNT] Kill Self"] = {
1280959,
},
["Picchiata Improvvisa"] = {
1281605,
},
["Colpo Rovente"] = {
1281657,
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
["Scarica Fiorente"] = {
1282162,
},
["Nuclei del Vuoto"] = {
1282246,
},
["Fissione Cosmica"] = {
1282249,
1282372,
1282390,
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
["Disprezzo del Guardiano"] = {
1282750,
1282751,
},
["Scheggia di Luce Frammentata"] = {
1283379,
},
["Bloodsoaked FX"] = {
1284653,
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
["Punizione Divina"] = {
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
["Manto Nero"] = {
1285685,
},
["Mezzanotte Perpetua"] = {
1285722,
1285723,
1287447,
},
["Corrente Eccessiva"] = {
1285827,
},
["Ricordi di Alleria"] = {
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
["Potere Preso In Prestito Dal Cantastorie"] = {
1286661,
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
["Snakeoid Brute Eating Animation [DNT]"] = {
1288940,
},
["[DNT] Domanaar Boss - Escape"] = {
1291073,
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
["Sabbie Brulicanti"] = {
1292992,
1292993,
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
["Onda d'Urto Galattica"] = {
1294951,
},
["Urlo Riverberante"] = {
1294861,
},
["Ripristino Essenza"] = {
1295134,
1295164,
},
["Scudo di Massa"] = {
1295136,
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
["[DNT] Holy Hands"] = {
1296077,
1296078,
1302369,
},
["[DNT] Holy Arcane Hands"] = {
1296079,
},
["Chiarolegno Rovente"] = {
1296735,
},
["Scoppio di Luce Rovente"] = {
1296876,
1296979,
},
["Freccia Radiosa"] = {
1296960,
1300187,
},
["Dominio della Materia Oscura"] = {
1299498,
},
["Parola del Potere: Scudo (Visione in Corso)"] = {
1300008,
},
["Editto Implacabile"] = {
1300662,
},
["Raffica di Dardi di Luce"] = {
1301834,
},
["Radiosità Divina"] = {
1303188,
},
["Tortollan Eating Fish [DNT]"] = {
1304482,
},
["Potere Divino"] = {
1305230,
},
["Esilio dell'Oscurità"] = {
1305429,
},
["Vigore Rinnovato"] = {
1306118,
},
["Potere Divino: Tempesta"] = {
1306159,
},
["Annientamento del Velo del Vuoto"] = {
1307283,
1307323,
},
["Massacro Fervido"] = {
1307540,
1312373,
},
["Inno degli Imperituri"] = {
1307441,
1307523,
1307524,
},
["Frammento di Scudo del Portaluce"] = {
1309526,
1309682,
},
["Giustizia della Luce"] = {
1309766,
1309782,
},
["Spada della Fenice Luminescente"] = {
1310255,
1310258,
},
["Luce di Jan'alai"] = {
1312018,
},
["Lame Divine"] = {
1312377,
1312379,
1312382,
},
["Grazia Sacra"] = {
1313377,
1313427,
1313430,
},
["Aura d'Autorità"] = {
1316391,
},
["Ondata di Convinzione"] = {
1316822,
1316823,
1316824,
1316854,
},
["Preghiera Iraconda"] = {
1317884,
},
["Sentiero Virtuoso"] = {
1318019,
},
["Egida dei Cavalieri del Sangue"] = {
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
["Runa della Massa Critica"] = {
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
