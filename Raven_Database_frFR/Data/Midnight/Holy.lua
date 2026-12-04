local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Toucher mortel"] = {
292368,
460365,
},
["Mot de pouvoir : Bouclier"] = {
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
["Avant-garde"] = {
1268810,
},
["Blocage"] = {
210223,
},
["Métamorphose"] = {
162264,
187827,
189743,
223903,
226681,
},
["Chute lente"] = {
88473,
},
["Rénovation"] = {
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
["Corruption"] = {
431470,
},
["Défense"] = {
254738,
},
["Provocation"] = {
263739,
},
["Restauration du mana"] = {
39556,
39598,
},
["Potion de soins"] = {
40535,
},
["Aura de dévotion"] = {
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
["Protection divine"] = {
498,
13007,
27779,
174967,
174968,
174987,
403876,
1261559,
},
["Purifier"] = {
527,
},
["Dissipation de la magie"] = {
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
["Châtiment"] = {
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
["Disparition"] = {
327821,
},
["Prière de soins"] = {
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
["Imposition des mains"] = {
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
["Bouclier divin"] = {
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
["Secourisme"] = {
7162,
},
["Ferveur"] = {
429409,
},
["Enchaînement"] = {
148234,
},
["Marteau de la justice"] = {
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
["Bénédiction de protection"] = {
1022,
41450,
},
["Bénédiction de liberté"] = {
1044,
262618,
299256,
305395,
},
["Sacrifice"] = {
1050,
},
["Volonté inflexible"] = {
182496,
182497,
182531,
},
["Intelligence des Arcanes"] = {
367803,
},
["Scie circulaire de Porte-Cendres"] = {
1609,
},
["Lévitation"] = {
1706,
27986,
50195,
52970,
59200,
111759,
136383,
138951,
177766,
207903,
252620,
311680,
1233877,
},
["Résurrection"] = {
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
["Mot sacré : Sérénité"] = {
2050,
222088,
243272,
265173,
267570,
290111,
430546,
},
["Soins"] = {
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
37455,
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
451773,
466096,
1240324,
1247740,
1270812,
1286146,
},
["Soins rapides"] = {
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
["Guérison"] = {
36968,
74194,
},
["Tir"] = {
245328,
250390,
253332,
263701,
366406,
1248261,
},
["Horion"] = {
362317,
},
["Délation"] = {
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
["Furie sanguinaire"] = {
37472,
},
["Sol L"] = {
3120,
},
["Sagesse"] = {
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
["Boire la potion"] = {
3359,
9956,
321257,
},
["Boire une potion mineure"] = {
3368,
},
["Potion de mana"] = {
32453,
},
["Bouclier réflecteur"] = {
33619,
41475,
345122,
428150,
428151,
464240,
},
["Détonation"] = {
364330,
366014,
366566,
},
["Reconstruction"] = {
50985,
61315,
},
["Faux Jeff 1"] = {
4504,
},
["Faux Jeff 2"] = {
4505,
},
["Dissipation de masse"] = {
32375,
32592,
38082,
39897,
72734,
311663,
},
["Téléportation"] = {
366327,
},
["Réapprovisionnement"] = {
4961,
},
["Purification"] = {
196440,
216384,
232084,
232087,
251657,
262310,
299258,
350468,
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
["Epuration"] = {
4987,
28788,
29380,
32400,
39078,
57767,
66116,
173167,
},
["Explosion"] = {
233015,
360176,
360177,
360528,
363723,
},
["Cuisine de Macaron"] = {
5174,
},
["Exécution"] = {
1249010,
1249022,
},
["Totem guérisseur"] = {
87736,
145388,
195024,
},
["Détection des Morts-vivants"] = {
5502,
},
["Guérisseur"] = {
227578,
},
["Bénédiction d’Aman"] = {
5862,
},
["Incinération"] = {
1227622,
},
["Explosion de flammes"] = {
1251724,
},
["Revanche"] = {
37517,
},
["Instinct de survie"] = {
37501,
},
["Ame affaiblie"] = {
6788,
},
["Bénédiction de sacrifice"] = {
6940,
199448,
},
["Mise en cage"] = {
7081,
},
["Défense de Portvaillant"] = {
7120,
},
["Piétinement gangrené"] = {
417640,
},
["Rédemption"] = {
7328,
39794,
290784,
355729,
428233,
461534,
},
["Aura de soins (TEST)"] = {
7331,
},
["Fulgurance"] = {
37529,
},
["Éclair de Vide"] = {
231688,
1228330,
1251883,
1253748,
1260196,
1307151,
},
["Lancer de potion"] = {
7638,
},
["Chaleur"] = {
441112,
441118,
},
["Afflux de soins"] = {
343883,
344427,
},
["Revigorer"] = {
8065,
443979,
},
["Intelligence"] = {
60234,
},
["Agilité"] = {
60233,
},
["Force"] = {
60229,
},
["Zèle"] = {
269571,
269937,
305771,
1329430,
},
["Aiguille de mana"] = {
8358,
},
["Pureté"] = {
8361,
},
["Langue guérisseuse"] = {
8595,
},
["Visuel Soins (DND)"] = {
8596,
},
["Vengeance"] = {
39445,
66865,
66889,
},
["Changement de phase"] = {
1256245,
},
["Bouclier de foudre"] = {
28820,
},
["Aura de vindicte"] = {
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
["Bouclier"] = {
217727,
},
["Se soigner"] = {
39321,
},
["Dynamiser"] = {
188544,
},
["Fracas sacré"] = {
9176,
},
["Châtiment sacré"] = {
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
["Entraves horrifiques"] = {
9484,
},
["Tempête de lames"] = {
189300,
},
["Liberté"] = {
429023,
429024,
429025,
},
["Soins personnels"] = {
9777,
},
["Bouclier sacré"] = {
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
["Autodestruction"] = {
367201,
},
["Championne en vrai-argent"] = {
414694,
414697,
},
["Infusion de puissance"] = {
10060,
37274,
54521,
122860,
173040,
265314,
},
["Renvoi du mal"] = {
10326,
145067,
},
["Mitrailleuse"] = {
311579,
311596,
},
["Effet Lumière d'Uther"] = {
10368,
},
["Voile de la mort"] = {
10848,
27978,
33900,
36978,
71913,
282114,
315065,
},
["Esprit de Kirith"] = {
10853,
},
["Flammes du chaos"] = {
39055,
},
["Appel de Thund"] = {
11024,
},
["Restauration"] = {
23396,
40097,
374290,
374295,
374300,
374302,
},
["Résistance"] = {
1249542,
},
["Entraves des morts-vivants"] = {
11444,
40135,
},
["Explosion d'Antu'sul"] = {
11891,
},
["Vague de soins d'Antu'sul"] = {
11895,
},
["Suppression"] = {
360332,
},
["Illumination"] = {
431423,
},
["Drain de vie"] = {
133807,
},
["Fracasser"] = {
231016,
},
["Impact"] = {
1261330,
},
["Invocation : cheval de guerre"] = {
13819,
},
["Mot de pouvoir : Robustesse"] = {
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
["Sceau de sacrifice"] = {
13903,
},
["Châtier le démon"] = {
13907,
},
["Lumière sacrée"] = {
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
["Frappe sacrée"] = {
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
["Objet - Purification"] = {
14129,
},
["Frappe du croisé"] = {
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
["Lumière incendiaire"] = {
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
["Flammes sacrées"] = {
14914,
38585,
183553,
210616,
220119,
222323,
231403,
231687,
242194,
290099,
291351,
318159,
1255187,
1309094,
},
["Sceau de Rétribution"] = {
15277,
15346,
},
["Effet Sceau de Rétribution"] = {
15278,
15347,
},
["Boire la Potion de soins"] = {
15503,
15504,
54633,
62822,
97689,
},
["Force de volonté"] = {
368913,
},
["Charge de bouclier"] = {
31863,
},
["Barrière de lumière"] = {
423588,
469312,
},
["Guérison ténébreuse"] = {
16588,
17613,
30528,
41938,
49204,
59252,
71020,
},
["Invulnérabilité personnelle"] = {
16621,
},
["Sérénité"] = {
221476,
},
["Décomposition"] = {
1284531,
1284638,
},
["Exorcisme"] = {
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
["Sceau de protection"] = {
17177,
},
["Marteau de croisé"] = {
17286,
},
["Domination"] = {
133633,
},
["Vindicte"] = {
1256133,
1278108,
1278109,
},
["Ecu de vindicte"] = {
17496,
},
["Brise-âme"] = {
1218620,
},
["Toxine de chaudron altérée"] = {
17650,
},
["Guérison complète"] = {
142621,
},
["Coût en mana réduit - Ombre"] = {
17916,
},
["Enchaînement sacré"] = {
18819,
96097,
},
["Clairvoyance"] = {
428940,
},
["Énergie noire"] = {
229854,
1231002,
},
["Soigner à la mort"] = {
18984,
},
["Afflux"] = {
363743,
364058,
},
["Prière du désespoir"] = {
19236,
290109,
},
["Aura de résistance"] = {
19726,
},
["Éclair lumineux"] = {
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
["Bombe des Arcanes"] = {
102460,
113848,
},
["Repentir"] = {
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
["Jugement"] = {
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
["Tablettes de lecture de Windsor DND"] = {
20358,
},
["Horion sacré"] = {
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
["Régénération"] = {
37460,
},
["Justice du généralissime"] = {
20683,
},
["Nova sacrée"] = {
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
["Mot de pouvoir : Bouclier 500"] = {
20706,
},
["Esprit de rédemption"] = {
27827,
215769,
290114,
292055,
},
["Triage"] = {
111399,
111586,
240137,
},
["Bouclier saint"] = {
20925,
145766,
1248674,
1248738,
1255737,
},
["Esprit de soins supérieurs"] = {
20936,
},
["Hyper Résurrection 4 secondes"] = {
20937,
},
["Bouclier de dégâts"] = {
295027,
},
["Critiques du Sacré augmentés"] = {
21092,
},
["Berserk"] = {
59620,
},
["Esprit de bénédiction"] = {
21744,
},
["Judiciaire"] = {
165909,
216527,
246807,
246867,
},
["Frappe du jugement"] = {
21889,
},
["Vaillance"] = {
1269179,
},
["Soins supérieurs"] = {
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
["Canal de guérison d'esprit"] = {
22011,
97717,
},
["Guérison d'esprit"] = {
22012,
42317,
42318,
44535,
69759,
88333,
108171,
},
["Cercle de guérison"] = {
22458,
},
["Fureur des Loups-de-givre"] = {
22751,
},
["Epuisement fiévreux"] = {
22752,
},
["Sanctuaire"] = {
87441,
208771,
208772,
231682,
379021,
414136,
},
["Destrier"] = {
23214,
},
["Bénédiction"] = {
287643,
288856,
1262755,
1262758,
1262760,
1262763,
1262766,
},
["Rage démoniaque"] = {
474197,
},
["Aura ardente"] = {
38841,
39839,
},
["Déflagration sacrée"] = {
23269,
59700,
198033,
224025,
241470,
448150,
},
["Bénédiction de protection améliorée"] = {
23415,
},
["Marteau spirituel"] = {
268825,
},
["Héroïsme"] = {
23682,
37471,
},
["Salut de Foudrepique"] = {
23693,
},
["Lumière aveuglante"] = {
105421,
115750,
215260,
216692,
428169,
428170,
1258514,
1313376,
},
["Soins de l'égide"] = {
23781,
},
["Soins exceptionnels"] = {
23954,
24208,
24209,
25807,
28306,
33387,
54337,
62809,
},
["Requiem du Ragesang"] = {
23964,
},
["Soins immédiats"] = {
23965,
},
["Puissance des anciens"] = {
23979,
},
["Nova de purification"] = {
24022,
},
["Décapitation"] = {
1224840,
},
["Extinction"] = {
1238773,
},
["Marteau de courroux"] = {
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
["Ressusciter"] = {
24341,
96484,
351245,
},
["Débiliter"] = {
139966,
140046,
},
["Canon"] = {
1233990,
},
["Dissipation supérieure"] = {
24997,
},
["Quest - Self Healing from resurrect"] = {
25155,
},
["Bouclier de Rajaxx"] = {
25282,
},
["Sonner"] = {
25515,
},
["Aura de commandement"] = {
25516,
},
["Longanimité"] = {
25771,
1246391,
1258978,
},
["Fureur vertueuse"] = {
25780,
25781,
178395,
187218,
},
["Dissipation"] = {
25808,
253525,
253526,
},
["Prière d'Elune"] = {
25841,
},
["Œil pour œil"] = {
25997,
},
["Justification"] = {
26017,
36002,
251569,
441090,
441091,
},
["Poursuite de la justice"] = {
199570,
},
["Rayon accablant"] = {
190231,
202774,
202777,
210055,
},
["Tenue de combat de justice éternelle"] = {
26975,
},
["Soins d'oracle"] = {
26170,
},
["Fouir"] = {
1304972,
},
["Annuler"] = {
215606,
232606,
},
["Soigner frères"] = {
26565,
},
["Consécration"] = {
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
["Couronne de sang"] = {
26606,
},
["Fermeté du guerrier"] = {
27418,
27419,
},
["Colère du croisé"] = {
27499,
},
["Balayage"] = {
1239088,
},
["Tenue de bataille Tisse-fer"] = {
27733,
},
["La tempête furieuse"] = {
27775,
},
["Dynamiser (Armure chasseur)"] = {
27786,
},
["Dynamiser (Armure voleur)"] = {
27788,
},
["Trait de Vide"] = {
1269613,
},
["Rune ténébreuse"] = {
1249550,
1249558,
1249562,
1249565,
1249566,
1249594,
1249609,
1273133,
},
["Robustesse"] = {
109723,
},
["Flottement"] = {
27985,
},
["Charge négative"] = {
440390,
},
["Guérison des maladies"] = {
28133,
},
["Porte-Cendres"] = {
57544,
180324,
},
["Acclamation du général"] = {
28418,
28419,
28420,
},
["Destruction"] = {
254279,
254380,
366199,
1246720,
},
["Fureur de Porte-Cendres"] = {
43225,
181758,
181759,
181778,
},
["Jugement de lumière"] = {
57774,
183778,
183811,
196941,
},
["Puissance sacrée"] = {
28790,
28791,
28793,
28795,
},
["Epiphanie"] = {
28804,
},
["Armure de la Foi"] = {
28810,
},
["Flammes de la purification"] = {
107835,
109847,
109849,
192563,
192565,
192569,
},
["Don des Naaru"] = {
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
["Colère divine"] = {
28883,
32445,
52836,
53638,
57466,
69934,
227823,
343154,
},
["Soins inférieurs"] = {
29170,
},
["Bénédiction de puissance supérieure"] = {
29381,
33564,
43940,
},
["Sceau d’autorité"] = {
29385,
41469,
42058,
57769,
57770,
66004,
},
["Jugement d'autorité"] = {
29386,
32778,
33554,
41368,
41470,
},
["Terre sacrée"] = {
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
["Surcharge"] = {
365596,
365600,
367316,
},
["Incandescence"] = {
367571,
385464,
385752,
385816,
456992,
},
["Brèche dimensionnelle"] = {
1276529,
1276531,
},
["Bénédiction de Lordaeron"] = {
30238,
},
["Rayon de Néant"] = {
1223539,
},
["Casque de contremaître enchanté"] = {
30515,
},
["La Rédemption des déchus"] = {
30553,
228858,
},
["L'Héritage du roi de la montagne"] = {
30559,
},
["Danse des lames"] = {
391374,
391378,
},
["Hardiesse"] = {
30841,
},
["Amour éternel"] = {
30878,
},
["Dévotion"] = {
30887,
},
["Passion aveuglante"] = {
30890,
},
["Marteau de justification"] = {
31008,
},
["Réparation"] = {
186478,
},
["Salut"] = {
31745,
33790,
35360,
1316490,
1316491,
1316492,
1316493,
},
["Éclair sacré"] = {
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
["Défense vertueuse"] = {
31789,
},
["Jugement de vérité"] = {
31804,
},
["Maîtrise des auras"] = {
31821,
317929,
412629,
},
["Ardent défenseur"] = {
66235,
},
["Courroux vengeur"] = {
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
["Bouclier du vengeur"] = {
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
160387,
162638,
165715,
176511,
184662,
184689,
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
["Aura de croisé"] = {
32223,
328557,
374269,
},
["Se ressusciter"] = {
32343,
},
["Soins de lien"] = {
32546,
290112,
368276,
},
["Serre de justice"] = {
32654,
39229,
},
["Bénédiction de lumière"] = {
32770,
71870,
71872,
},
["Chance de rendre des points de vie quand touché"] = {
32844,
},
["Héroïsme inférieur"] = {
32845,
},
["Réaction"] = {
198412,
},
["Jugement de rétribution"] = {
32917,
},
["Prière de guérison"] = {
33076,
33110,
41635,
225275,
1214471,
},
["Vigilance du colosse"] = {
33090,
},
["Mot de pouvoir supérieur : Bouclier"] = {
33147,
},
["Suppression de la douleur"] = {
33206,
69910,
122844,
129035,
},
["Soins majeurs"] = {
33324,
},
["Guérison de l'ombre"] = {
37456,
},
["Courroux de Marmon"] = {
33329,
33331,
},
["Suppression explosive"] = {
33332,
},
["Etincelle sacrée"] = {
131567,
},
["Guérison accélérée"] = {
385015,
},
["Marque de conquête"] = {
33504,
39557,
39599,
},
["Marque de défiance"] = {
33513,
},
["Marque de justification"] = {
33523,
},
["Jugement de la Flamme"] = {
33731,
},
["Carapace de pierre"] = {
33810,
},
["Soigner autre"] = {
33910,
183323,
},
["Pluie du chaos"] = {
40948,
220943,
},
["Ame liée"] = {
34020,
},
["Instabilité"] = {
362584,
},
["Éclair de braise"] = {
343540,
343541,
347562,
347563,
},
["Croissance sauvage"] = {
264126,
},
["Bénédiction Cherche-soleil"] = {
34222,
},
["Toucher sacré"] = {
34218,
},
["Infusion de gemme de sang"] = {
34379,
},
["Invocation : destrier thalassien"] = {
34767,
},
["Invocation : cheval de guerre thalassien"] = {
34769,
},
["Liens partagés"] = {
34788,
41363,
},
["Dématérialisation"] = {
1239327,
},
["Mot sacré : Sanctification"] = {
34861,
243283,
265177,
},
["Amélioration d'Umbretourbe"] = {
34871,
},
["Bénédiction d’A'dal"] = {
175442,
},
["Touché par la Lumière"] = {
239408,
},
["Infusion"] = {
235271,
},
["Nova du chaos"] = {
190246,
},
["Purification de l'élémentaire"] = {
36461,
},
["Soins de sang"] = {
36476,
},
["Énergie"] = {
1263873,
1263875,
1285714,
1287446,
},
["Éveil"] = {
248033,
414193,
414195,
414196,
},
["Banni de Shattrath"] = {
36642,
36671,
},
["Déflagration de mort"] = {
92490,
},
["Salve d'Éclairs sacrés"] = {
36743,
38838,
},
["Choc électrique"] = {
393998,
},
["Barrière de choc"] = {
337824,
},
["Etourdissement constant"] = {
36877,
},
["Courroux de Xi'ri"] = {
36944,
},
["Marque de la mort"] = {
455863,
},
["Bonus de 40 aux dégâts du Sacré"] = {
37139,
},
["Frappe du croisé améliorée"] = {
383254,
},
["Jugement amélioré"] = {
405461,
},
["Lumière divine"] = {
37196,
135403,
216008,
},
["Dynamisé"] = {
151226,
},
["Ruée"] = {
362318,
},
["Lien de vie"] = {
37382,
},
["Lance sacrée"] = {
37459,
},
["Froissement"] = {
37515,
},
["Lumière ardente"] = {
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
["Marque de Lumière"] = {
37555,
37557,
1258226,
},
["Renouveau"] = {
37563,
},
["Flexibilité"] = {
37565,
},
["Heurtoir sacré"] = {
37572,
},
["Explosion du chaos"] = {
76674,
76681,
},
["Désert des Ossements - résurrection cinématique"] = {
37755,
},
["Karazhan - Échecs - Action PNJ : Guérison de l'ombre"] = {
37824,
},
["Vision sacrée"] = {
37959,
},
["Sceau de sang"] = {
38008,
41459,
111348,
111351,
},
["Bravade"] = {
38349,
},
["Siphon d'essence"] = {
38395,
},
["Attaque mentale améliorée"] = {
319899,
},
["Linceul du seigneur Corrupteur"] = {
38577,
},
["Enchaînement gangrené"] = {
418256,
},
["Élixir monstrueux"] = {
38871,
},
["Dévorer"] = {
366190,
366191,
368464,
1217610,
},
["Instabilité élémentaire"] = {
411127,
},
["Visuel du plateau"] = {
39390,
},
["Aura de courroux"] = {
1248449,
1248450,
},
["Lancer de glaive"] = {
188667,
211813,
},
["Lumière des Naaru"] = {
39831,
39832,
41394,
151257,
183943,
183963,
184395,
222122,
},
["Copie de Restauration de la vie"] = {
39867,
},
["Rapidité du Brûle-ciel"] = {
39958,
39959,
55379,
55380,
},
["Cosmetic - Ghost Visual Dummy(JZB)"] = {
40131,
},
["Méditation profonde"] = {
193754,
},
["Faille dimensionnelle"] = {
196586,
1280868,
},
["Courroux divin"] = {
41472,
},
["Temple noir Bijou Tank"] = {
40444,
},
["Vigueur du protecteur"] = {
40456,
},
["Lumière durable"] = {
272072,
},
["Jugement durable"] = {
40472,
},
["Heurt du chaos"] = {
197599,
},
["Frappe du chaos"] = {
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
["Auto-purification shivane"] = {
40769,
},
["Aura prismatique : Sacré"] = {
40897,
},
["Retour"] = {
366150,
369500,
},
["Frappe sonore"] = {
41168,
},
["Carapace de vie"] = {
41381,
},
["Bénédiction de protection des sorts"] = {
41451,
204018,
},
["Aura de résistance chromatique"] = {
41453,
},
["Cercle de soins"] = {
41455,
49306,
61964,
125291,
204883,
252920,
},
["Jugement de sang"] = {
41461,
},
["Châtiment surpuissant"] = {
41471,
97510,
},
["Libération de l'âme"] = {
41542,
},
["Flamme de la purification"] = {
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
["Canalisation spirituelle"] = {
41592,
},
["Gangrerage 3"] = {
41625,
},
["Lumière corrompue"] = {
41965,
},
["Guérison spirituelle"] = {
42025,
},
["Protection"] = {
154592,
369019,
412132,
412754,
434394,
434396,
1251390,
1251392,
1285978,
},
["Paix d'Ogri'la"] = {
42691,
},
["Lumière rayonnante"] = {
182104,
327510,
},
["Bénédiction des rois supérieure"] = {
43223,
},
["Mass Dispel - Cosmetic"] = {
43241,
},
["Vide"] = {
1244291,
},
["Lucidité"] = {
137288,
137323,
137331,
},
["Sang du Troll"] = {
43821,
},
["Vous êtes un zombie !"] = {
43869,
},
["Prière de robustesse"] = {
43939,
},
["Drain de puissance"] = {
362205,
},
["Feu"] = {
268332,
271926,
},
["Sceau de courroux"] = {
44480,
44481,
45095,
45096,
46030,
46031,
386905,
386911,
},
["Jugement de courroux"] = {
44482,
45337,
46033,
},
["Gardevie"] = {
44578,
},
["Mort trompée"] = {
45181,
},
["Volonté focalisée"] = {
45242,
426401,
},
["Piété"] = {
443126,
1246802,
},
["Béatitude"] = {
45403,
},
["Gardien de la Lumière"] = {
45432,
},
["Salut de la Lumière"] = {
45478,
},
["Courroux de la Lumière"] = {
45479,
207946,
207947,
207948,
208039,
219016,
219088,
373178,
},
["Force de la Lumière"] = {
45480,
},
["Frappe de sang"] = {
240939,
},
["Énergie négative"] = {
230329,
},
["Singularité"] = {
362207,
362213,
363773,
365667,
},
["Sacrifice d'Anveena"] = {
46474,
},
["Forme du Sacré"] = {
46565,
},
["Égide divine"] = {
47753,
},
["Extase"] = {
47536,
},
["Pénitence"] = {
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
["Extraire la puissance"] = {
227503,
227961,
227973,
227974,
227975,
227976,
229577,
},
["Dispersion"] = {
286894,
289170,
},
["Discipline du bouclier"] = {
47755,
197045,
},
["Esprit gardien"] = {
47788,
48153,
97983,
122845,
289623,
289626,
},
["Feu intérieur"] = {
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
["Bénédiction de la Lumière"] = {
48183,
54323,
},
["Feu vertueux"] = {
335481,
1227162,
1307443,
1307446,
1307447,
},
["Rayon de soins"] = {
133889,
},
["Colère incendiaire"] = {
254026,
254029,
},
["Ranimer"] = {
93799,
},
["Consécration violente"] = {
50915,
},
["Matière noire"] = {
1256307,
1256308,
},
["Bénédiction de Zim'Abwa"] = {
51265,
},
["Trait du chaos"] = {
77069,
156975,
163308,
205121,
211571,
235951,
},
["Volonté inébranlable"] = {
373456,
},
["Bénédiction de Zim'Torga"] = {
51729,
51749,
},
["Purifier l'esprit"] = {
173153,
},
["Rayon de rénovation"] = {
52011,
},
["Bénédiction de Zim'Rhuk"] = {
52051,
},
["Suppression de la régénération de points de vie de véhicule JcJ"] = {
52455,
},
["Attrape-zombie d'Arthas"] = {
52562,
},
["Rénovation de l'acier"] = {
52774,
59160,
},
["Châtiment de Valroth"] = {
52926,
},
["Immunité d'Akali"] = {
52982,
},
["Etourdir d'Akali"] = {
52989,
},
["Rituel d'annihilation d'Akali"] = {
52993,
},
["Convocation at Zol'Heb: Removef Akali's Stun"] = {
53010,
},
["Énergie instable"] = {
365229,
365255,
},
["Courroux sanctifié"] = {
53376,
171648,
317866,
326731,
},
["Tempête divine"] = {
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
1272324,
},
["Guide de lumière"] = {
53563,
53652,
177168,
177174,
181197,
293726,
293727,
295724,
295725,
1248423,
},
["Imprégnation de lumière"] = {
54149,
242621,
253093,
253098,
253099,
458213,
},
["Marteau du vertueux"] = {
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
["Bouclier du vertueux"] = {
53600,
132403,
264112,
290491,
415091,
420094,
1251859,
1270616,
},
["Dégénérescence"] = {
364073,
364092,
},
["Guide de la lumière"] = {
53651,
177173,
465402,
},
["Symbole de tueur de monstre"] = {
54063,
},
["Eau bénite de tueur de monstre"] = {
54086,
},
["Sanctuaire du Faiseur"] = {
54166,
},
["Sagesse d'argent"] = {
54419,
},
["Gloire d'argent"] = {
54492,
},
["Ailes rapides"] = {
296128,
},
["Flamme divine"] = {
54968,
},
["Réduction de la durée de la peur de 10%"] = {
55357,
},
["Réduction de la durée du silence de 10%"] = {
55366,
},
["Accéléré"] = {
55742,
},
["Fureur d'argent"] = {
55748,
},
["Bénédiction de puissance"] = {
56520,
79977,
93744,
133535,
165747,
},
["Bénédiction de sagesse"] = {
56521,
175365,
266502,
},
["Bénédiction des rois"] = {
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
["Flammes bouillonnantes"] = {
405355,
},
["Revivifier"] = {
228171,
},
["Condamnation"] = {
57377,
},
["La rétribution"] = {
57415,
},
["Insanité"] = {
139382,
},
["Renvoi du mal supérieur"] = {
57546,
},
["Rayon de Lumière"] = {
57772,
},
["Gift of the Naaru Visual"] = {
57901,
163439,
},
["Lumière impie"] = {
58153,
},
["Marteau de l'injustice"] = {
58154,
},
["Volonté de survie"] = {
295339,
},
["Aura de la bannière du Fléau"] = {
60023,
},
["Essence de tulle"] = {
60218,
},
["Grandeur"] = {
60235,
},
["Carte de Sombrelune : Illusion"] = {
60242,
},
["Ascension"] = {
161862,
205287,
232330,
},
["Etincelle de vie"] = {
64210,
},
["Heart Explosion Effects"] = {
60532,
},
["Vengeance crépusculaire"] = {
60639,
},
["Zombie meurt"] = {
61454,
},
["Regard enrageant"] = {
61695,
},
["Puissance accablante"] = {
425017,
425018,
425022,
},
["Fusion"] = {
363408,
364038,
366309,
366312,
},
["Main de rétribution"] = {
62124,
210487,
},
["Choc cosmique"] = {
366689,
},
["Bouclier de runes"] = {
227594,
227595,
227596,
227597,
227598,
},
["Barrage de projectiles"] = {
303156,
},
["Mot de pouvoir : Barrière"] = {
62618,
81782,
204756,
204760,
},
["Imprégnation"] = {
62993,
},
["Flamme dévorante"] = {
234284,
},
["Justice"] = {
181708,
},
["Explosion de poussière"] = {
359902,
359904,
},
["Lampe torche"] = {
227966,
227977,
},
["Écrasement"] = {
1234251,
},
["Corps et âme"] = {
65081,
224098,
441470,
},
["Bénédiction des anciens rois"] = {
186515,
},
["Trousse de premiers soins"] = {
64660,
},
["Le cœur du général"] = {
64765,
},
["Hymne divin"] = {
64843,
64844,
},
["Égide"] = {
67631,
},
["Guérison sacrée"] = {
64891,
196781,
391154,
391156,
},
["Symbole d’espoir"] = {
64901,
265144,
},
["Matrice de défense"] = {
245259,
},
["Bombe de lumière"] = {
65598,
},
["Gentil"] = {
65628,
},
["Vague de Lumière"] = {
176640,
176666,
},
["Vague lumineuse"] = {
1251621,
},
["Lumière libérée"] = {
68997,
68999,
264652,
264654,
},
["Soigner la bombe"] = {
69361,
69554,
88394,
88395,
},
["Toucher de lumière"] = {
385352,
385354,
},
["Jugement d’autorité"] = {
66005,
71551,
},
["Main de protection"] = {
66009,
87772,
150630,
151703,
},
["Main de liberté"] = {
66115,
},
["Appel des éléments"] = {
172830,
},
["Radiance"] = {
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
["Cheval de guerre d'Argent"] = {
66907,
},
["Fontaine de Lumière"] = {
67194,
71864,
71866,
102405,
},
["Pluie de Lumière"] = {
67196,
67197,
102406,
102407,
},
["Lumière flamboyante"] = {
67247,
67254,
},
["Méditation finale"] = {
67255,
},
["Mana mana"] = {
67666,
},
["Parangon"] = {
67703,
67708,
67772,
67773,
},
["Regenerate Vortex"] = {
67707,
},
["Piétiné"] = {
289212,
},
["Vitesse désespérée"] = {
87780,
},
["Glyphe de frappe de la foudre"] = {
115942,
},
["Bouclier du vengeur de Dan"] = {
68551,
},
["Force du seigle"] = {
68578,
},
["Déstabilisation"] = {
1265412,
},
["Puits de lumière instable"] = {
68993,
},
["Bénédiction des rois oubliés"] = {
69378,
72586,
},
["Faveur de la Lumière"] = {
69382,
},
["Subjugation"] = {
1239762,
},
["Soins cautérisants"] = {
69733,
69734,
284973,
285026,
},
["Invocation : kodo marche-soleil"] = {
69820,
},
["Invocation : grand kodo marche-soleil"] = {
69826,
},
["Racheté"] = {
290792,
},
["1% Threat Aura"] = {
70115,
74500,
79233,
},
["Lien des ténèbres"] = {
139358,
},
["Lance de perforation"] = {
71443,
},
["Vengeance de la Lumière"] = {
251080,
288631,
1251666,
1251670,
1251671,
},
["Délivrance"] = {
70760,
399291,
441163,
441164,
},
["Tempête divine !"] = {
70769,
},
["Soins bénis"] = {
70772,
},
["Soif de sang frénétique"] = {
70877,
202792,
},
["Illumination divine"] = {
71166,
},
["Bouclier de l'éther"] = {
71463,
},
["Vague divine"] = {
71464,
71465,
},
["Explosion de l'éther"] = {
71468,
},
["Échos de la Lumière"] = {
71610,
71641,
},
["Bénédiction par la Lumière"] = {
71773,
71797,
},
["Marteau de trahison"] = {
71784,
},
["Champion sacré"] = {
71954,
},
["Nightmare Portal Visual"] = {
76714,
},
["Esprit affaibli"] = {
72232,
},
["Résurrection de masse"] = {
72423,
72429,
113134,
212036,
461532,
1215250,
},
["Infusion de vie"] = {
315603,
326683,
356188,
},
["Restauration de l'âme"] = {
72595,
73650,
},
["Saut de foi"] = {
73325,
95751,
97640,
336471,
440206,
441467,
},
["Invocation : elekk d'exarque"] = {
73629,
120123,
},
["Invocation : elekk de grand exarque"] = {
73630,
},
["Rune de soins"] = {
73695,
89548,
198934,
198936,
372591,
},
["Détruire l'âme"] = {
74086,
},
["Tuer tous les personnages-joueurs"] = {
74090,
},
["Supernova"] = {
1232986,
},
["Chant du cœur"] = {
74224,
},
["Torrent de puissance"] = {
74241,
},
["Marche-vent"] = {
74243,
},
["Renforcement du Crépuscule"] = {
373179,
},
["Bouclier de puissance XL-1"] = {
74458,
},
["Bouclier de lumière"] = {
192018,
228162,
249711,
},
["Inspiration"] = {
215962,
361950,
},
["Courroux du Crépuscule"] = {
75019,
75020,
},
["Piétinement réverbérant"] = {
360213,
},
["Hymne réverbérant"] = {
75322,
75323,
},
["Transfert du Crépuscule"] = {
106368,
},
["Lévitation de la voix des esprits"] = {
75333,
},
["Renouveau crépusculaire"] = {
75493,
75494,
},
["Rétribution divine"] = {
75591,
75592,
},
["Barrage du Crépuscule"] = {
1281579,
},
["Bourreau des cœurs"] = {
75924,
},
["Maîtrise : Rempart divin"] = {
317907,
},
["Brûlure du chaos"] = {
76684,
77128,
},
["Graine du chaos"] = {
76874,
221317,
221326,
221336,
221337,
221382,
},
["Prison anti-magie"] = {
76903,
},
["Règne du chaos"] = {
77030,
77061,
77213,
1237721,
1240126,
},
["Lumières éblouissantes"] = {
196810,
},
["Écho de la Lumière"] = {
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
["Portail du chaos"] = {
77607,
},
["Cautérisation de la plaie"] = {
78183,
},
["Rayon solaire"] = {
295521,
295532,
295533,
300660,
300678,
},
["Dévastation"] = {
434635,
434636,
},
["Soins du garçon de salle gobelin"] = {
78901,
},
["Torrent"] = {
368453,
},
["Goblin Nurse Healing Spell"] = {
78962,
},
["Toucher délicat"] = {
78965,
},
["Sceau de piété"] = {
79962,
81454,
130433,
130434,
283682,
343110,
343111,
},
["Aura de concentration"] = {
79963,
81455,
317920,
},
["Sceau de vérité"] = {
79972,
165745,
},
["Mort instantanée"] = {
233218,
},
["Fardeau de la couronne"] = {
80722,
},
["Condamnation à mort"] = {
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
["Coup féroce"] = {
81460,
},
["Archange"] = {
81700,
197862,
},
["Expiation"] = {
81751,
94472,
194384,
292011,
451577,
451769,
},
["Fureur des cieux"] = {
81942,
},
["Visions d'Agamaggon"] = {
82846,
},
["Spirit of Agamaggan"] = {
82971,
},
["Extermination"] = {
1284932,
1284934,
1286276,
},
["Flamme éternelle"] = {
156322,
461432,
},
["Sables étincelants"] = {
83567,
},
["Ténèbres impies"] = {
84013,
},
["Bouclier du Crépuscule"] = {
84052,
},
["Fanatisme"] = {
269267,
278982,
278989,
1237886,
},
["Démantèlement"] = {
359282,
},
["Trait doré"] = {
84869,
},
["Inquisition"] = {
84963,
111341,
},
["Lumière de l’aube"] = {
85222,
185984,
210376,
295710,
295712,
295736,
},
["Verdict du templier"] = {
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
["Vitesse de la Lumière"] = {
85499,
252088,
},
["Barrage de lumière"] = {
455906,
1271229,
1271233,
1271234,
},
["Jet de lumière"] = {
85634,
},
["Force de Vex'tul"] = {
85635,
},
["Repos de l'esprit de la terre"] = {
85636,
},
["Mot de gloire"] = {
85673,
150631,
280098,
315921,
},
["Soigneur altruiste"] = {
114250,
128863,
469435,
},
["Ancien gardien"] = {
86657,
97978,
97980,
},
["Gardien des anciens rois"] = {
86659,
174535,
212641,
337851,
393108,
},
["Lumière des anciens rois"] = {
86678,
},
["Ancien croisé"] = {
86701,
86703,
},
["Fureur des anciens"] = {
86704,
},
["Long bras de la loi"] = {
87173,
205280,
},
["Retour en jeu"] = {
88323,
},
["Moisson"] = {
364319,
},
["Mot sacré : Châtier"] = {
88625,
200196,
200200,
290110,
},
["Prière de Zamael"] = {
88663,
},
["Traitement rapide"] = {
88788,
88789,
},
["Terre bénie"] = {
88814,
154171,
154526,
155646,
174212,
216861,
411372,
411374,
},
["Lumière purificatrice"] = {
183962,
368428,
419672,
419695,
},
["Bénédiction de la faune brûlante"] = {
89049,
89050,
},
["Calvaire"] = {
1283029,
},
["Malédiction du lanceur de runes"] = {
89551,
},
["Enchaînement runique"] = {
89554,
},
["Jugements des audacieux"] = {
89906,
},
["Flux du chakra"] = {
89912,
},
["Indulgence du pénitent"] = {
89913,
},
["Indomptable"] = {
108008,
},
["Floraison"] = {
90159,
},
["Radieux"] = {
90311,
},
["Soins de Janet"] = {
90694,
},
["Renovation de Janet"] = {
90696,
},
["Châtiment de Janet"] = {
90702,
},
["Lames ardentes"] = {
1245654,
},
["Rayon de mort"] = {
134223,
134233,
136172,
136173,
},
["Étreinte de la Lumière"] = {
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
["Sursis à l'exécution"] = {
93468,
93706,
},
["Empalement"] = {
1253879,
1265842,
1266621,
},
["Guérison de la chair pourrie"] = {
93654,
},
["Hydromel béni"] = {
93794,
},
["Singing Sunflower (DND)"] = {
93972,
},
["Aerie Determination"] = {
94203,
},
["Protecteur des innocents"] = {
94289,
},
["Mots incendiaires"] = {
223956,
},
["Ame de diamant"] = {
96219,
},
["Run Speed Marker"] = {
96223,
},
["Vengeance de l’esprit"] = {
96493,
96494,
},
["Yeux de serpent"] = {
141967,
},
["Spirit's Vengeance Cancel"] = {
96821,
},
["Soins de l’escouade"] = {
96888,
96893,
},
["Rouet du destin"] = {
96945,
97129,
},
["Brasier de vie"] = {
96966,
97136,
},
["Neutraliseur de chaudron"] = {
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
["Noyau instable"] = {
360334,
360458,
369404,
},
["Gloire des Zandalari"] = {
97969,
97970,
97971,
97972,
},
["Sanctifier"] = {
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
["Bénédiction de Zandalar"] = {
97977,
},
["Cœur de feu"] = {
408399,
408400,
408461,
},
["Flamme de cautérisation"] = {
99136,
99153,
102129,
},
["Brasier de gloire"] = {
1269224,
1269225,
1271943,
},
["Charges de flamme de cautérisation"] = {
99326,
},
["Reflet de la lune"] = {
99619,
},
["Holy Nova Visual (Base)"] = {
99634,
},
["Spirit's Vengeance Pet Saver"] = {
101349,
},
["Le Codex de Xerrath"] = {
101508,
},
["Rebond"] = {
230672,
},
["Transcendance"] = {
164009,
},
["Frappe chatoyante"] = {
102257,
248494,
},
["Lame de la reine"] = {
102260,
248496,
},
["Marteau de rétorsion"] = {
204939,
204940,
},
["Mur sacré"] = {
102629,
},
["Cisaille vertueuse"] = {
103149,
103151,
103161,
},
["Heure du Crépuscule"] = {
106174,
106371,
106389,
},
["Cisaille du Crépuscule"] = {
103362,
},
["Déflagration purificatrice"] = {
103648,
103651,
303765,
1247922,
},
["Purifié"] = {
103653,
412101,
},
["Vague de vertu"] = {
103684,
},
["Epiphanie du Crépuscule"] = {
103754,
},
["Eaux guérisseuses"] = {
260874,
},
["Esprit de jade"] = {
104993,
},
["Colosse"] = {
116631,
},
["Lumière filtrante"] = {
104528,
},
["Don de Sargeras"] = {
180106,
},
["Vigueur de saint"] = {
105742,
},
["Renforcement vertueux"] = {
105767,
},
["Jugement reporté"] = {
105801,
},
["Bouclier de fureur"] = {
105909,
},
["Lumière faiblissante"] = {
405790,
},
["Boucle temporelle"] = {
105984,
105992,
},
["Vacuité"] = {
1242492,
1242504,
},
["Monstruosité instable"] = {
106372,
106376,
106377,
106378,
106379,
106380,
},
["Éruption du Crépuscule"] = {
106388,
},
["Ténèbres menaçantes"] = {
106498,
109231,
},
["Fantasme"] = {
114239,
335986,
},
["Rempart angélique"] = {
114214,
114216,
},
["Tribune Maelström calme"] = {
109480,
},
["Carapace spirituelle"] = {
109964,
114908,
},
["Etoile divine"] = {
110744,
110745,
122128,
},
["Idolâtrie"] = {
111376,
},
["Reddition de vie"] = {
111398,
},
["Marteau de Lumière"] = {
114158,
114919,
},
["Prisme sacré"] = {
114165,
114852,
114862,
114870,
114871,
121551,
121552,
},
["Aura d’espoir"] = {
1289629,
},
["Poings flamboyants"] = {
452134,
452136,
},
["Extraction du mal"] = {
122400,
},
["Gel du mal"] = {
115155,
},
["Gangréclair"] = {
1242355,
},
["Bouclier impénétrable d'Ordo"] = {
115789,
},
["Protégé"] = {
229584,
},
["Angoisse"] = {
202443,
202446,
},
["Énergie de la création"] = {
176794,
},
["Bastion de puissance"] = {
144569,
},
["Champion de la lumière"] = {
117866,
120268,
},
["Éclair de jade crépitant"] = {
117953,
},
["Mur de lumière"] = {
117964,
117999,
},
["Bassin d'harmonie"] = {
118224,
118321,
},
["Météore gangrené"] = {
187121,
},
["Assiéger"] = {
1227331,
1227384,
1227472,
},
["Super Bandage"] = {
119564,
},
["Bouclier protecteur"] = {
422943,
},
["Arc de cercle lumineux"] = {
119952,
158409,
158410,
},
["Transfert de la lumière"] = {
120285,
},
["Lumière pure"] = {
442960,
442961,
},
["Glyphe des cieux"] = {
124433,
},
["Cascade"] = {
120786,
121135,
121146,
121148,
},
["Plume angélique"] = {
121536,
121557,
158624,
},
["Scorbut"] = {
141962,
},
["Souffle solaire"] = {
1242138,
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
["Protéger"] = {
273310,
},
["Déstabiliser"] = {
359688,
372632,
},
["CK TEST STATE FX"] = {
123131,
},
["Test"] = {
123456,
163570,
235657,
},
["Résonance"] = {
1249582,
},
["Force vitale"] = {
274149,
278891,
},
["Tisse-lumière"] = {
125487,
},
["Sombrelueur"] = {
125488,
},
["Dispel Magic Test"] = {
126070,
},
["Puits de lumière"] = {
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
["Luminescence"] = {
199435,
355575,
},
["Douche apaisante"] = {
127363,
},
["Aura d’assaut frénétique"] = {
127423,
},
["Destin partagé"] = {
387471,
},
["Boisson d’été de Blonde de Feu"] = {
127787,
},
["Navet peint"] = {
127820,
},
["Eaux de la vie"] = {
128292,
},
["Surging Light Visual"] = {
129392,
},
["Choc massif"] = {
1230144,
1231195,
1242095,
1242097,
},
["Vigueur de l’espérance"] = {
129794,
},
["Courroux de Chi Ji"] = {
129917,
},
["Bénédiction de Chi Ji"] = {
129919,
},
["Don de Chi Ji"] = {
129926,
129929,
},
["Réflexion sereine"] = {
130436,
},
["[DNT] Dummy Heal"] = {
130612,
},
["Croisade"] = {
131634,
1253598,
},
["Orbe de soins"] = {
274151,
},
["Aura de domination"] = {
133629,
},
["Champ protecteur"] = {
133890,
285339,
},
["Frapper la carapace"] = {
134030,
},
["Robustesse liquide"] = {
134033,
},
["Désintégration"] = {
362056,
1251649,
},
["Death Beam Visual"] = {
134238,
136217,
},
["Chaînes de la foi"] = {
134767,
},
["Courroux de la lumière"] = {
134768,
},
["Piétinement sismique"] = {
365961,
},
["Agitation"] = {
300110,
},
["Balayage de lames"] = {
248606,
},
["Inspiré par le lieutenant"] = {
136542,
},
["Barrage cosmique"] = {
1263393,
1263632,
},
["Choc puissant"] = {
466836,
466837,
},
["En train d’être mangé"] = {
136946,
},
["Rafale lumineuse"] = {
194445,
427601,
},
["Esprit loa béni"] = {
137203,
},
["Feu et soufre"] = {
348519,
348528,
348532,
348539,
},
["Sentinelle"] = {
389539,
},
["Saurok Despawn Trigger"] = {
137327,
},
["Saurok Death Trigger"] = {
137335,
},
["Courroux des Loas"] = {
137344,
},
["Éclair chargé"] = {
368294,
},
["Ébranlement"] = {
218903,
},
["Déluge de météores"] = {
1264126,
1264129,
},
["Apparition dorée"] = {
138302,
},
["Volonté"] = {
365177,
365217,
365228,
366848,
},
["Mot de pouvoir : Dinosaure"] = {
138493,
165169,
},
["Renouveau divin"] = {
138669,
},
["Point de lumière"] = {
138802,
},
["Invocation : ange vengeur"] = {
138810,
},
["Rempart divin"] = {
160638,
160644,
},
["Visions de grandeur"] = {
139205,
},
["Marque des Loas"] = {
139213,
},
["Jugement des Loas"] = {
139223,
271689,
287882,
},
["Lumière des Loas"] = {
139228,
271668,
271670,
},
["Champ de force"] = {
360403,
360404,
367354,
367356,
},
["Tempête de météores"] = {
139443,
139447,
},
["Énergie latente"] = {
1239675,
},
["Frappe cosmique"] = {
364902,
},
["Ténèbres insoutenables"] = {
139964,
},
["Invocation d’un sha sangsue"] = {
139990,
},
["Guérison des os"] = {
140290,
},
["Hymne de silence"] = {
140315,
},
["Regard d'esprit"] = {
140322,
140669,
140675,
},
["Etincelle de rituarcaniste"] = {
140324,
},
["Ondes de lumière"] = {
140327,
},
["Mort du masque d’esprit"] = {
140518,
},
["Soins de Moira"] = {
140614,
448092,
448093,
448531,
},
["Volatilisé"] = {
140617,
141024,
},
["Barrière de rituarcaniste"] = {
140661,
140662,
},
["Explosion de paquetage grumelot"] = {
140950,
298063,
},
["Destin chanceux"] = {
140954,
},
["Bon grigri"] = {
140955,
},
["Hymne de pet"] = {
140982,
},
["Cantate de flatulences"] = {
140983,
},
["Lancer le grigri flatulent"] = {
140988,
},
["Sagesse de Hekima"] = {
141423,
},
["Baume vile-langue"] = {
141746,
},
["Mot de pouvoir : Arrrr"] = {
141929,
141959,
},
["Marque noire"] = {
142037,
},
["Cursed Pirate Visuals"] = {
142114,
},
["Résurrection de val’kyr en herbe"] = {
142255,
},
["Esprit conquérant"] = {
142535,
},
["Cercle divin"] = {
142585,
},
["Cataplasme volatil"] = {
142897,
},
["Jeremy's Test Visual"] = {
143052,
},
["Abyssal Hellfire Color Override"] = {
143325,
},
["Orgueil"] = {
305539,
},
["Don des titans"] = {
146595,
},
["Chant inspirant"] = {
144468,
},
["Signal d’espoir"] = {
362702,
365823,
365872,
},
["Bénédiction des gardiens"] = {
144581,
},
["Guerrier de la Lumière"] = {
144587,
},
["Foi inflexible"] = {
144624,
},
["Choc titanesque"] = {
394876,
400461,
},
["Orbe de lumière"] = {
145345,
149008,
},
["Foi dévouée"] = {
145327,
},
["Soigneur pieux"] = {
145330,
},
["Absolution"] = {
145336,
170866,
210569,
212056,
235437,
235443,
},
["Faveur d’Exurotus"] = {
145342,
},
["Esprit résolu"] = {
145374,
},
["Parchemin de résurrection"] = {
145728,
},
["Suffisance"] = {
361992,
},
["Frappe multiple"] = {
146177,
},
["Éminence"] = {
228729,
},
["Impatient"] = {
146497,
},
["Annihiler"] = {
201427,
201428,
227518,
},
["Lame du Vide"] = {
1245414,
},
["Bouclier du Vide"] = {
443254,
},
["Gloire des Naaru"] = {
147414,
147428,
147432,
147443,
147504,
},
["Mod Damage Done 100%"] = {
147617,
},
["Mitraillage"] = {
360391,
},
["Barrière de foi"] = {
148039,
388536,
395180,
},
["Courage"] = {
148983,
},
["Foi"] = {
148994,
},
["Espoir"] = {
149004,
},
["Vision prophétique"] = {
149119,
},
["Marqué"] = {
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
["Charge d’elekk"] = {
1249130,
},
["Puissance des Naaru"] = {
149694,
},
["Bienveillance des Naaru"] = {
149736,
},
["Marteau de la médiatrice"] = {
149962,
154218,
157796,
157797,
},
["Create Sigil of Karabor"] = {
150318,
},
["Salve du Chaos"] = {
150441,
},
["Guérison de l’ombre"] = {
195591,
202440,
},
["Bénédiction des rois puissants"] = {
150629,
},
["Rayon du Vide"] = {
304216,
1213649,
1214595,
1242157,
},
["Heurt massif"] = {
365870,
},
["Lacis"] = {
359945,
},
["Clarté d’esprit"] = {
152118,
},
["Lumière réparatrice"] = {
196809,
196817,
1224761,
},
["Magnévide"] = {
152752,
},
["Magma instable"] = {
403311,
},
["Frappe sanctifiée"] = {
152954,
163559,
165064,
165065,
},
["Derniers sacrements"] = {
218425,
218604,
245622,
},
["Lumière consacrée"] = {
153006,
153024,
156746,
},
["Terre sanctifiée"] = {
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
["Fureur rayonnante"] = {
154261,
154262,
154264,
154301,
157786,
157787,
157788,
157789,
},
["Lumière du cristal"] = {
154472,
},
["Biospores"] = {
154611,
},
["Fauchage"] = {
1223840,
1225823,
1226019,
1261679,
},
["Invocation de rédemption"] = {
250859,
},
["Libération"] = {
1242230,
},
["Étoile noire"] = {
1225452,
},
["Explosion nécrotique"] = {
349861,
},
["Guérison d’esprit"] = {
156758,
156763,
305122,
},
["Guide de foi"] = {
156910,
295722,
},
["Larme de chaos"] = {
156967,
156968,
169028,
174754,
},
["Onde de chaos"] = {
157002,
177288,
177289,
},
["Courroux solaire"] = {
264125,
283386,
},
["Rayon sacré"] = {
372969,
1234583,
1234897,
1235193,
},
["Verdict final"] = {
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
["Carapace du Vide"] = {
445262,
},
["Destin"] = {
157465,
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
["Lumière radieuse"] = {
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
["Entropie"] = {
1261684,
},
["Divine Star area trigger test"] = {
159263,
},
["Pluie solaire"] = {
160275,
},
["Détonation solaire"] = {
314721,
314722,
},
["Réplication"] = {
372425,
372426,
372429,
},
["Marteau de la Lumière"] = {
160420,
160426,
427453,
429826,
1217116,
1235934,
},
["Furie intrépide"] = {
160538,
},
["Étreinte de l’espoir"] = {
160580,
160583,
},
["Jugement d’espoir"] = {
160584,
},
["Laser d’Aeluun"] = {
160699,
},
["Vulnérabilité"] = {
383891,
},
["Mot divin : Barrière"] = {
160912,
160993,
},
["Essence de K’ara"] = {
160972,
160974,
},
["Défense de K’ara"] = {
161048,
161154,
},
["Mot divin : Effet de Barrière"] = {
161217,
},
["Immunité des Ogres"] = {
161417,
},
["Compensation aveugle"] = {
161474,
161479,
161502,
176776,
249681,
249682,
249684,
249852,
},
["Lumière de la vérité"] = {
161513,
161515,
209196,
},
["Fureur du redresseur de torts"] = {
161919,
326470,
},
["Jugement du geôlier"] = {
162056,
},
["Puissance de géode"] = {
162560,
},
["Invocation d’armes"] = {
296035,
},
["Interruption"] = {
291253,
},
["Prisme"] = {
235460,
235461,
235462,
235473,
235474,
235475,
},
["Frappe gangrenée"] = {
239276,
},
["Galvaniser"] = {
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
["Infusion solaire"] = {
303234,
},
["Radiance brûlante"] = {
1277557,
},
["Résolution flamboyante"] = {
166831,
},
["Démon intérieur"] = {
390137,
},
["Rénovation du Puits de lumière"] = {
166879,
302500,
},
["Frappe embrasée"] = {
435148,
435165,
456275,
},
["Reformation de la lumière"] = {
166933,
166939,
168035,
},
["Fracassement"] = {
1235554,
},
["Passive Uber DoT"] = {
167347,
},
["Puissance"] = {
1249169,
},
["Bénédiction des Naaru"] = {
169365,
},
["Dévorer l’essence"] = {
367428,
},
["Réprimander"] = {
169601,
},
["Belligérant"] = {
178857,
},
["Poigne pieuse"] = {
169754,
},
["Boîte à musique de Kowalski"] = {
170410,
},
["Orbe du Vide"] = {
1236786,
},
["Esprit de la vengeance"] = {
185304,
},
["Vents furieux"] = {
221204,
},
["Trait de bouclier divin"] = {
172755,
},
["Incantation périodique de fusée"] = {
172896,
},
["Rétribution"] = {
173313,
284449,
},
["Sol chargé"] = {
368476,
368715,
},
["Radiance sacrée"] = {
173379,
215433,
349929,
424431,
424432,
1259212,
},
["Supplique divine"] = {
173521,
415246,
},
["Neutraliser"] = {
239544,
},
["Lancer le bouclier"] = {
238038,
238251,
238303,
},
["Rétorsion"] = {
175366,
247676,
247677,
343724,
392885,
},
["Etendard de bataille inspirant"] = {
176252,
176303,
},
["Brise-volonté"] = {
227672,
1264367,
},
["Flammes de phénix"] = {
1251908,
},
["Toucher des Naaru"] = {
180670,
},
["Nova sanctifiée"] = {
176617,
176636,
1295033,
},
["Charge sanctifiée"] = {
176637,
176638,
},
["Dons du ciel"] = {
176675,
176677,
176680,
},
["Bouclier des Naaru"] = {
176679,
},
["Énergie vitale"] = {
176783,
},
["Énergie de récupération"] = {
176793,
},
["Courroux des cieux"] = {
176866,
176867,
176868,
176870,
176871,
421558,
},
["Drapeau de victoire de l’Alliance"] = {
176895,
},
["Drapeau de victoire de la Horde"] = {
176896,
},
["Drapeau de provocation visant l’Alliance"] = {
177197,
},
["Drapeau de provocation visant la Horde"] = {
177198,
},
["Drapeau de provocation visant un seigneur de guerre"] = {
177199,
},
["Consumer l’âme"] = {
1266301,
},
["Onde de lumière"] = {
179112,
179113,
283617,
283619,
},
["Jaillissement d’énergie"] = {
365835,
381308,
},
["Rayon lumineux"] = {
179147,
},
["Tourbillon de glaives"] = {
179225,
},
["Faille de mana"] = {
235903,
235905,
},
["Sceau de Porte-Cendres"] = {
179564,
},
["Poussière"] = {
383276,
},
["Colère de Porte-Cendres"] = {
179560,
183649,
},
["Infusion du templier"] = {
179586,
},
["Souillure"] = {
365300,
},
["Frappe des cendres"] = {
180290,
193984,
193985,
193986,
193987,
},
["Trahison"] = {
457030,
},
["Bastion de la foi"] = {
180767,
},
["Barrage gangrené"] = {
192991,
222703,
222707,
},
["Énergie déchaînée"] = {
381306,
},
["Béni par la Lumière"] = {
245272,
},
["Siphonnage"] = {
455471,
},
["Force vertueuse"] = {
181328,
181337,
181352,
},
["Lumière révélatrice"] = {
181387,
181388,
181389,
181764,
181766,
182506,
182508,
215385,
215386,
},
["Interloquer"] = {
181470,
},
["Noyau exposé"] = {
360409,
360412,
367224,
},
["Visée gangrenée"] = {
434404,
438973,
},
["Fureur de Porte-Cendres 2"] = {
181777,
},
["Explosion souillée"] = {
365853,
},
["Festin d’âmes"] = {
1232310,
},
["Appel de la Légion"] = {
1237707,
1249771,
},
["Corruption de Gul’dan"] = {
182537,
},
["Game Object Despawn Periodic"] = {
182641,
},
["Manavore"] = {
1277738,
1295135,
},
["Game Object Despawn Effect"] = {
182669,
},
["Main d’entrave"] = {
183218,
},
["Consecrate Prototype Effect"] = {
183255,
},
["Inspiration divine"] = {
183262,
432964,
},
["Auras miséricordieuses"] = {
210291,
},
["Bénédiction de l’aube"] = {
210372,
210380,
210383,
1266116,
},
["Modification des dégâts infligés de -25%"] = {
183467,
},
["Prière divine"] = {
183474,
},
["Insufflation élémentaire"] = {
183508,
},
["Anti-matière"] = {
364904,
},
["Invocation de destrier"] = {
183822,
},
["Rafale sacrée"] = {
184960,
185016,
},
["Maîtrise : Porteur de Lumière"] = {
183997,
},
["Lumière du martyr"] = {
183998,
196917,
219562,
448005,
},
["Lame du chaos"] = {
184236,
},
["Chute de météores"] = {
1253391,
},
["Lame de justice"] = {
184575,
327981,
357786,
404358,
},
["Lumière pervertie"] = {
184629,
},
["Lame vertueuse"] = {
251628,
},
["Faveur du sauveur"] = {
185101,
},
["Vengeance ciblée"] = {
185102,
},
["Déflagration oculaire"] = {
359359,
},
["Soins miséricordieux"] = {
185207,
},
["Artifact Weapon Visual Copy"] = {
185402,
},
["Éruption instable"] = {
286907,
359689,
360730,
360734,
360737,
367109,
},
["Balise d’offrande"] = {
185576,
},
["Sursis du vengeur"] = {
185676,
},
["Afflux de Vide"] = {
1246160,
},
["Reprise de la prière"] = {
186367,
},
["Persévérance"] = {
362479,
},
["Explosion de charge"] = {
186513,
203706,
241984,
},
["Ame vrykule"] = {
186565,
186567,
},
["Jugement de Porte-Cendres"] = {
186744,
},
["Écho du généralissime"] = {
186811,
186825,
186878,
186902,
},
["Grâce de la Lumière"] = {
216328,
249891,
295706,
},
["Jugement du généralissime"] = {
383921,
},
["Jugement d’Eyir"] = {
186973,
},
["Aura purifiante"] = {
239814,
},
["Chaos accablant"] = {
187204,
},
["Lumière du ciel"] = {
187268,
},
["Ruban de lumière"] = {
187407,
187428,
},
["Pouvoir de Porte-Cendres"] = {
187350,
192716,
192718,
192720,
},
["Barrage du chaos"] = {
187394,
387985,
},
["Gangrechaos"] = {
187436,
},
["NLC Fight Pacing Tester"] = {
187712,
},
["Flamme chaotique"] = {
187741,
187773,
},
["Ruée fulgurante"] = {
192611,
223107,
290323,
290332,
394564,
418625,
1223076,
},
["Prémonition"] = {
188779,
428924,
443056,
450796,
},
["Protocole : contrôle des foules"] = {
189595,
189596,
},
["Palefroi divin"] = {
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
["Orbes gardiens"] = {
190919,
},
["Écho des Titans"] = {
191103,
},
["Écho de Helheim"] = {
191106,
},
["Écho de la tempête"] = {
191108,
},
["Décharge de lumière"] = {
191508,
228216,
235877,
358410,
},
["Renforcement mystique : sacré"] = {
191924,
192152,
},
["Renforcement mystique : tonnerre"] = {
192008,
},
["Lance de Lumière"] = {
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
442124,
448054,
},
["Projection de lumière"] = {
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
["Explosion d’âme"] = {
1297432,
1297433,
},
["Tempête de soins"] = {
215257,
},
["Lumière protectrice"] = {
193065,
198745,
},
["Lame de Lumière"] = {
193115,
288791,
},
["Courroux d’Aggramar"] = {
193735,
193736,
},
["Égide d’Aggramar"] = {
193743,
193983,
},
["Lumière de translation des Naaru"] = {
193757,
},
["Bénédiction du Patriarche"] = {
193837,
},
["Grâce d’Eonar"] = {
193857,
},
["Disque de Norgannon"] = {
193880,
},
["Fureur de Golganneth"] = {
193960,
},
["Rempart de Khaz’goroth"] = {
193993,
194012,
},
["Lance d’Eyir"] = {
194444,
194454,
},
["Rune sacrée"] = {
194475,
},
["Mot de pouvoir : Radiance"] = {
194509,
218589,
},
["Lumière concentrée"] = {
194513,
},
["Bond de l’aspirante"] = {
194515,
194516,
},
["Déflagration de purification"] = {
195764,
195770,
218842,
},
["Activation d’orbe gardien"] = {
195765,
},
["Matrice de défense sancteforge"] = {
195799,
195807,
195811,
195824,
},
["Protocole de suppression"] = {
245276,
},
["Purification de l’âme"] = {
196166,
196257,
},
["Trait démoniaque"] = {
196300,
},
["Miracle divin"] = {
196409,
},
["Eradication"] = {
224943,
},
["Lumière dans les ténèbres"] = {
471668,
},
["Focalisation de la Lumière"] = {
210979,
210980,
},
["Rénovation purifiée"] = {
196488,
},
["Renouveau de la foi"] = {
196532,
},
["Sauver les blessés"] = {
196548,
196551,
},
["Foi renouvelée"] = {
341997,
},
["Image divine"] = {
392990,
405963,
409387,
409395,
},
["Éruption de lumière"] = {
196812,
220285,
235510,
235511,
235512,
235518,
235520,
464047,
1243852,
},
["Lumière bénie"] = {
196813,
},
["Lumière tranquille"] = {
196816,
},
["Lueur d’espoir"] = {
197268,
197336,
197341,
},
["Apesanteur"] = {
197443,
},
["Balise du Porteur de Lumière"] = {
197446,
},
["Force d'âme"] = {
197470,
},
["Force d’âme"] = {
197548,
},
["Vaillance du vengeur"] = {
197561,
290495,
},
["Auspice funeste"] = {
1253676,
1264087,
1265768,
},
["Sursis"] = {
221723,
},
["Partage de la Lumière"] = {
210027,
},
["Lumière la plus vive"] = {
197918,
},
["Marque runique"] = {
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
["Marteau divin"] = {
198034,
198137,
1236942,
1249047,
},
["Frappe du templier"] = {
198036,
407480,
444722,
},
["Les péchés de tous"] = {
280391,
280398,
},
["Fracasser les lances"] = {
198077,
231013,
231019,
},
["Fragment luminescent"] = {
198078,
198088,
227781,
227782,
},
["Invisibilité de masse"] = {
327872,
},
["Dette d’honneur"] = {
198187,
198188,
},
["Indigne"] = {
414022,
},
["Tempête radieuse"] = {
198263,
201008,
},
["Mur terrestre"] = {
201633,
},
["Lumière guérisseuse"] = {
198930,
198931,
},
["Avancée de Valkyra"] = {
199033,
199034,
241840,
358411,
358412,
358423,
},
["Purification des faibles"] = {
199360,
199427,
228473,
},
["Rituel sacré"] = {
199423,
},
["Lumière vengeresse"] = {
199443,
},
["Sacrifice ultime"] = {
199450,
},
["La bonne parole : Protection"] = {
199507,
},
["La bonne parole : Liberté"] = {
199508,
},
["Courroux du chevalier"] = {
199521,
},
["Palefroi de gloire"] = {
199545,
},
["Appel d’ancêtre"] = {
199741,
200969,
},
["Puissance de l’ancêtre"] = {
199747,
},
["Boulet de gangrecanon"] = {
200009,
203701,
234527,
234546,
},
["Guide de vertu"] = {
200025,
},
["Traînée de lumière"] = {
234946,
},
["Apothéose"] = {
200183,
},
["Blâme"] = {
1290151,
1290155,
1290156,
1290157,
},
["Protection de la Lumière"] = {
220073,
220103,
220108,
414397,
414399,
416806,
},
["Puissance de Main-d’Argent"] = {
200656,
200657,
},
["Seconde aurore"] = {
431474,
456766,
},
["Lame flamboyante"] = {
403594,
},
["Délivrance de Tyr"] = {
200654,
1241275,
},
["Supplique"] = {
200829,
},
["Entaille du chaos"] = {
200930,
222623,
},
["Jugement divin"] = {
271581,
448515,
},
["Fléau des démons"] = {
201405,
},
["Vision du Vide"] = {
201410,
},
["Fureur des Illidari"] = {
201628,
201789,
},
["Démons intérieurs"] = {
202388,
337550,
},
["Rage des Illidari"] = {
217070,
226948,
},
["Angoisse du Trompeur"] = {
201473,
},
["Casse-tête de Lumière"] = {
201645,
},
["Ciel"] = {
280528,
281433,
},
["Holy Wrath <NYI>"] = {
202275,
},
["Prisonnier de la Légion"] = {
235305,
247174,
},
["Flamboiement stellaire"] = {
1223420,
},
["Bénédiction d’An’she"] = {
445200,
445206,
},
["Bénédiction d’Uriah"] = {
202899,
},
["Purification crin-de-rive"] = {
202908,
},
["Colère d’Elune"] = {
202912,
202917,
},
["Emprise sur la vie de Faol"] = {
202982,
},
["Flammes de justice"] = {
203316,
209785,
},
["Rupture de mana"] = {
203704,
},
["Bénédiction de salut"] = {
204013,
},
["Marteau béni"] = {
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
["Jugement du croisé"] = {
343113,
419876,
},
["Terre consacrée"] = {
268918,
268923,
343095,
343096,
343097,
436980,
},
["Résistance finale"] = {
204079,
326329,
},
["Égide de Lumière"] = {
204150,
204335,
241186,
358934,
},
["Purge du mal"] = {
204197,
204213,
451738,
451740,
1250218,
1307439,
1307452,
},
["Force rayonnante"] = {
204263,
},
["Rempart inférieur"] = {
1239002,
},
["Incantation IA"] = {
216206,
216219,
216222,
234122,
236735,
236736,
236738,
},
["Bénédiction du séraphin"] = {
205069,
},
["Traînée de cendres"] = {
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
["Fureur d’Odyn"] = {
227625,
},
["Enchaînement gangrâme"] = {
205646,
},
["Gangreflamme"] = {
403273,
},
["Pluie cinglante"] = {
206959,
},
["PH - Denounce Increases Damage"] = {
207359,
207367,
},
["Nova du Vide"] = {
1234195,
},
["Expulsion d’énergie"] = {
393602,
},
["Protection ancestrale"] = {
207498,
},
["Garde d'Uther"] = {
207559,
},
["Ilterendi, joyau de la couronne de Lune-d’Argent"] = {
207589,
},
["Roc immortel"] = {
207603,
},
["Don de la Val’kyr dorée"] = {
393879,
},
["Murmure des nathrezims"] = {
207635,
},
["PH - Radiance Heals More and Applies Full Duration Atonement"] = {
207898,
},
["Flammes de réprimande"] = {
207960,
},
["Lumière de T’uure"] = {
208065,
},
["Fureur déchaînée de Liadrin"] = {
208410,
},
["Œil de Tyr"] = {
387174,
},
["Dispersion de la Lumière"] = {
209293,
},
["Douloureuses vérités"] = {
209331,
},
["Appel des Val’kyrs"] = {
209364,
},
["Rempart de l’ordre"] = {
209388,
387740,
453043,
},
["Massacreur de Tyr"] = {
209478,
378286,
420426,
},
["Lumière des Titans"] = {
209540,
378412,
},
["Balayage mortel"] = {
393054,
393055,
},
["Bénédiction de sanctuaire"] = {
210256,
},
["Purifier l’esprit"] = {
262350,
},
["Assaut de la Lumière"] = {
212629,
},
["Spallières en pierre d’obsidienne"] = {
210999,
},
["Démarrage"] = {
365637,
},
["Lumière réconfortante"] = {
211080,
},
["Regard embrasé"] = {
410126,
410201,
},
["Restitution de l’archevêque Benedictus"] = {
211336,
},
["Restitution"] = {
211319,
},
["Al’maiesh, corde de l’espoir"] = {
211440,
211442,
211443,
},
["Rayon de stabilisation"] = {
452989,
},
["Regard de la justice"] = {
243573,
},
["Lames du chaos"] = {
211796,
211797,
},
["Griffe fracassante"] = {
256619,
},
["Crémation"] = {
1303163,
},
["PH Barrier Applies Atonement"] = {
212486,
},
["Projectile sacré"] = {
212548,
},
["Annulation de résurrection"] = {
213094,
317433,
},
["Regard de jugement"] = {
213221,
213222,
314647,
314656,
317595,
},
["Zone de vérité"] = {
213236,
213237,
},
["Déflagration circulaire"] = {
360172,
},
["Protection sacrée"] = {
213610,
233473,
234682,
240521,
},
["Fureur du Crépuscule"] = {
213627,
},
["Purifier la maladie"] = {
213634,
440006,
},
["Purification des toxines"] = {
213644,
426184,
440013,
},
["PH - Beacons Get Full Mastery Lightbringer Benefit"] = {
214135,
},
["Règne de la loi"] = {
214202,
},
["Trinité"] = {
290793,
},
["Cosmetic Holy Cast"] = {
214252,
},
["Inspiration de Dejahna"] = {
214637,
},
["Bandage béni"] = {
227820,
228760,
259484,
},
["Étreinte de Phyrix"] = {
214694,
214705,
234693,
},
["Veille de la sentinelle"] = {
215435,
215448,
},
["Enchantement sacré"] = {
215598,
215601,
},
["Bouclier de vertu"] = {
217824,
},
["Vengeance du justicier"] = {
215661,
408394,
},
["Courroux-de-Lumière"] = {
215795,
1256367,
1256368,
1256369,
1256370,
1256371,
},
["Barrière sacrée"] = {
260585,
279035,
427468,
427474,
},
["Marqueur de zone de départ (H)"] = {
216079,
},
["Consacrer"] = {
216200,
216220,
216221,
233903,
236730,
236731,
236732,
},
["Puissance cristalline"] = {
216252,
},
["Croisé vengeur"] = {
216331,
216371,
281465,
},
["Rune purifiée"] = {
216403,
251665,
},
["Main du jugement"] = {
216444,
},
["Vestige de lumière"] = {
216837,
},
["Devoir sacré"] = {
1266403,
},
["Gardé par la Lumière"] = {
216857,
},
["Jugement des purs"] = {
216869,
355867,
356047,
},
["Piliers de la Porte des ténèbres"] = {
346500,
},
["Jugement supérieur"] = {
231644,
231663,
},
["Élémentaire d’eau"] = {
375049,
},
["Protection d’Elune"] = {
218798,
218804,
},
["Lumière éblouissante"] = {
219075,
219077,
219100,
},
["Charge d’émeraude"] = {
219373,
},
["Destruction !"] = {
219642,
226243,
},
["DESTRUCTIOOOOON !!!"] = {
219649,
},
["Entaille de la Lumière"] = {
220283,
},
["Bénédiction du grand redresseur de torts"] = {
220785,
},
["Déposer les armes"] = {
432866,
},
["Velen tient le Cœur de la Lumière"] = {
221152,
},
["Énergies chaotiques"] = {
221460,
221464,
221465,
},
["Essence purifiée"] = {
221486,
227013,
},
["Regard du jugement"] = {
221743,
221745,
221747,
},
["Don du prophète"] = {
222014,
222137,
233796,
},
["Vers le ciel"] = {
222057,
222058,
},
["Expulsion"] = {
362173,
362316,
403309,
403371,
},
["Esprit de vengeance"] = {
227747,
},
["Aubastre"] = {
431377,
431380,
431381,
431382,
431399,
431460,
431522,
431581,
},
["Mot de pouvoir : Egide"] = {
222403,
},
["Orbe d’essence"] = {
222593,
222595,
},
["Bûcher du chaos"] = {
222629,
222631,
},
["Triomphe de la Lumière"] = {
222992,
},
["Surchargé de lumière"] = {
223166,
},
["Don de foi"] = {
223306,
},
["Absorption d’essence"] = {
319688,
},
["Une étoile filante"] = {
223679,
223694,
},
["Une étoile filante pour Dan"] = {
223690,
},
["Dessein divin"] = {
223819,
408458,
},
["Bourbegueule tient le Cœur de la Lumière"] = {
223942,
},
["Projection de vitriol"] = {
223957,
},
["Lumière de bougie"] = {
431200,
},
["Jugement sommaire"] = {
224704,
},
["Radiance lumineuse"] = {
224874,
},
["Brillance accablante"] = {
224882,
},
["Puissance de Trol’kalar"] = {
224886,
},
["Volonté de la Légion"] = {
224944,
},
["Aegisjalmur, garde-bras de déférence"] = {
225056,
},
["Marche du généralissime"] = {
225455,
},
["Manifestation"] = {
1286140,
1286141,
1286219,
1286642,
},
["Furie"] = {
305773,
},
["Décharge gangrenée"] = {
1253497,
},
["Effondrement d’étoile"] = {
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
["Repentir de masse"] = {
227508,
},
["Armes surpuissantes"] = {
227616,
},
["Epreuve d'Odyn"] = {
227626,
228911,
},
["Explosion imparable"] = {
227629,
229644,
230989,
230990,
231277,
231278,
},
["Liens de Lumière"] = {
227656,
227822,
228900,
},
["Rempart sacré"] = {
227817,
253072,
432459,
432496,
432607,
432800,
},
["Vestiaire"] = {
227832,
227851,
},
["Déluge de pièces"] = {
228001,
},
["Gardien de la reine oubliée"] = {
228048,
228049,
},
["Lumière gardienne"] = {
228223,
},
["Déplacement du cavalier"] = {
229563,
},
["Déplacement du fou"] = {
229545,
},
["Minuit"] = {
1242486,
1250088,
1250094,
1266382,
1266622,
},
["Voie du désespoir"] = {
229926,
},
["Cavalier"] = {
230332,
},
["Châtiment irradiant"] = {
231350,
231355,
},
["Écho de radiance"] = {
231357,
},
["Pouvoir du généralissime"] = {
231372,
},
["Vindicte divine"] = {
231383,
},
["Trait divin"] = {
231385,
},
["Frappe punitive"] = {
231535,
},
["Lame divine"] = {
231547,
251605,
},
["Tour de radiance"] = {
231642,
},
["Assaut radieux"] = {
231667,
},
["Lame de courroux"] = {
231832,
},
["Art de la guerre"] = {
267344,
317912,
406064,
406086,
1299636,
},
["Puissance phénoménale"] = {
361364,
},
["Lueur d'espoir"] = {
232707,
232708,
},
["Bombardement de gangrefeu"] = {
232898,
233743,
233751,
},
["Protocole de purification"] = {
349954,
},
["Élimination"] = {
365298,
},
["Kam Xi'raff"] = {
233997,
},
["Égide d'Aggramar"] = {
234083,
234104,
234114,
},
["Petit sursis"] = {
234193,
},
["Infusion de Lumière"] = {
235213,
235214,
240218,
241315,
1258659,
1258661,
1258662,
},
["Récupère"] = {
234399,
},
["Fissure sacrée"] = {
234408,
},
["Dessein secret de Rammal"] = {
234711,
},
["Dernier souffle de Maraad"] = {
234862,
340459,
388018,
388019,
},
["Courroux des créateurs"] = {
234891,
234896,
234917,
},
["Rempart titanesque"] = {
235028,
},
["Énergies ténébreuses"] = {
235091,
},
["Dispel Magic"] = {
235101,
},
["Instabilité de masse"] = {
235267,
243266,
},
["Vestige d'espoir"] = {
235293,
241604,
},
["Steal Aegis RP Finale"] = {
235472,
},
["Renforcement titanesque"] = {
384999,
},
["Grâce du créateur"] = {
235534,
},
["Marteau de création"] = {
235569,
},
["Vision future de Velen"] = {
235967,
},
["Des cendres à la poussière"] = {
383300,
},
["Leçons de l'espace-temps"] = {
236176,
},
["Lumière purifiante"] = {
236186,
},
["Avatar d'Eyir"] = {
236390,
},
["Égide drainée"] = {
236424,
},
["Entraves des Illidari"] = {
236559,
},
["Voie d'Eyir"] = {
236834,
236835,
236836,
237094,
},
["Lance circulaire"] = {
238449,
238450,
},
["Guérison ancienne"] = {
236982,
},
["Lacération incendiaire"] = {
1255335,
1257745,
},
["Renvoyé"] = {
237722,
248812,
},
["Rage du berserker"] = {
237947,
},
["Rémanence de Lumière"] = {
237994,
238028,
},
["Échos de Lumière"] = {
238035,
238037,
238041,
238311,
},
["Verdict vertueux"] = {
267611,
},
["Bénédiction de Porte-Cendres"] = {
242981,
},
["Tyrannie de la douleur"] = {
242094,
},
["Ondulation cosmique"] = {
243241,
},
["Appel"] = {
299094,
302141,
303797,
303799,
342187,
343423,
1261697,
1261702,
},
["Colère d'Élune"] = {
238519,
},
["Dissonance"] = {
364447,
1249584,
1249585,
1295191,
},
["Explosion de fragment"] = {
239069,
},
["Fragmentation spontanée"] = {
239153,
239158,
241697,
},
["Bannissement des cauchemars"] = {
239334,
},
["Essence rachetée"] = {
239757,
},
["Saut hozen"] = {
242670,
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
["Zone de destruction du Sentinax"] = {
240865,
},
["Fracas de Lumière"] = {
240890,
},
["Orbe de vol de Velen"] = {
241078,
},
["Déflagration purifiante"] = {
241345,
},
["Barrière luminescente"] = {
241374,
241379,
},
["Matrice de reconstitution"] = {
241468,
241469,
},
["Protocole de sédation du rêve"] = {
241845,
},
["Mephistroth Dissolve Out"] = {
243384,
},
["Balayage de Lumière"] = {
242185,
250340,
},
["Protection du vengeur"] = {
242265,
},
["Division flamboyante"] = {
242358,
},
["Grâce des créateurs"] = {
242617,
},
["Machinations fécondes"] = {
242623,
},
["Embrasement sacré"] = {
242715,
},
["Bouclier du vengeur supérieur"] = {
242757,
},
["Barrage sanctifié"] = {
242785,
242786,
},
["Lumière de Velen"] = {
243267,
},
["Bénédiction de Karabor"] = {
244386,
},
["Lumière transperçante"] = {
244739,
254302,
278237,
},
["Noyau du Vide"] = {
1282247,
1282248,
1282250,
},
["Plongeon du feu solaire"] = {
251219,
},
["Bombardement sacré"] = {
245336,
},
["Lamentation des Naaru"] = {
1254256,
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
["Résidu sombre"] = {
1233105,
},
["Power Word: Radiance (Sarah's Precast Missile Test)"] = {
246097,
},
["Barrage sacré"] = {
246213,
},
["Jugement de la Lumière"] = {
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
["Élixir lumine-sang"] = {
252258,
},
["Aura de rétorsion"] = {
247675,
},
["Fers de la foi"] = {
247702,
247730,
},
["Ether rémanent"] = {
247788,
},
["Jugement explosif"] = {
248291,
248292,
249981,
249993,
250433,
250889,
},
["Piège instable"] = {
286911,
},
["Occultation du Vindicaar"] = {
248778,
248820,
},
["Ruée du croisé"] = {
248803,
},
["Expurgation"] = {
273476,
273481,
344067,
383346,
},
["Puits sacré"] = {
249676,
249677,
250707,
},
["Bouclier de lumière surpuissant"] = {
249715,
},
["Vindicte sacrée"] = {
249896,
249901,
249903,
250702,
},
["Arme sacrée"] = {
432472,
432502,
432616,
432757,
441590,
},
["Sacoche explosive sancteforge"] = {
250176,
},
["Invocation d'elekk de grand exarque"] = {
250373,
},
["Invocation de destrier"] = {
250385,
},
["Carapace réfringente"] = {
252207,
252208,
},
["Bond du croisé"] = {
250434,
251484,
251485,
251691,
},
["Ponction du Vide"] = {
250767,
},
["Mot de L'ura"] = {
250781,
},
["Flamme purificatrice"] = {
250823,
251509,
251510,
251699,
251700,
254651,
254652,
269921,
},
["Fureur de la grande lectrice"] = {
251075,
251103,
251111,
},
["Bouclier vertueux"] = {
251134,
},
["Lame du grand exarque"] = {
251150,
268742,
268753,
343088,
},
["Imprégnation de Lumière"] = {
1239622,
},
["Offensive sacrée"] = {
251522,
},
["Poing divin"] = {
251532,
269919,
},
["Trait indicible"] = {
251601,
},
["Conduite divine"] = {
251631,
},
["Radiance de la Lumière"] = {
251644,
},
["Faveur antique"] = {
251728,
},
["Armes en acier"] = {
252214,
},
["Matrice défensive"] = {
368021,
},
["Égide de la Lumière"] = {
252725,
},
["Égide flamboyante"] = {
252727,
},
["Pas du Vide"] = {
1223157,
1237205,
1239520,
1239526,
},
["Lumière foudroyante"] = {
252799,
252801,
},
["Halo de la Lumière"] = {
252844,
252850,
252854,
},
["Poing du redresseur de torts"] = {
252885,
},
["Lumière salutaire"] = {
253070,
253073,
},
["Clé de Tarratus"] = {
253282,
256046,
256092,
},
["Agonie vivifiante"] = {
255981,
},
["Mot de soins"] = {
253512,
253517,
},
["Mantelet de Bwonsamdi"] = {
253544,
253548,
},
["Fin inéluctable"] = {
1261409,
},
["Vague de vengeance"] = {
254032,
254034,
254035,
254038,
},
["Parchemin de charge sacrée"] = {
254039,
254040,
},
["Bénédiction de la Lieuse-de-Vie"] = {
254042,
254097,
},
["Perturbation de charge sacrée"] = {
254051,
},
["Défenses du périmètre"] = {
254327,
254331,
254494,
},
["Pureté de la Lumière"] = {
254332,
},
["Bandage béni supérieur"] = {
254534,
},
["Nova défectueuse"] = {
254719,
},
["Charge défectueuse"] = {
254725,
},
["Libérer T’laartos"] = {
255085,
},
["Sancteforge"] = {
416876,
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
["Restaurer"] = {
1217907,
},
["Forge de Lumière"] = {
259930,
},
["Providence sacrée"] = {
255651,
},
["Rétribution de la Lumière"] = {
256896,
},
["Barrage d’âmes"] = {
1277099,
1280307,
1292384,
1292391,
},
["Armure en acier"] = {
256454,
},
["Commandement de Norgannon"] = {
256836,
},
["Aimed Sjot"] = {
257311,
257312,
},
["Châtiment divin de Norgannon"] = {
257532,
},
["Défenses résistantes"] = {
258387,
},
["Soins incomparables"] = {
258644,
},
["Énergisé"] = {
362326,
},
["Dégradation d’essence"] = {
258860,
1245759,
},
["Trotteur du Vide astral"] = {
1272855,
},
["Fanal abyssal"] = {
264868,
},
["Bloodbound Ledger - Missile - Left Hand - SCS"] = {
259588,
},
["Bloodbound Ledger - Missile - Right Hand - SCS"] = {
259591,
},
["Frappe divine"] = {
259777,
259778,
259782,
},
["Frappes chatoyantes"] = {
261216,
261218,
},
["Carreau d’argent"] = {
261429,
},
["Frappe argentée"] = {
261443,
},
["Mitraille d’argent"] = {
261482,
},
["Bénédiction de dévotion"] = {
261492,
},
["Frappe chargée"] = {
365572,
},
["Aveuglé par la Lumière"] = {
262250,
},
["Purger la corruption"] = {
269406,
},
["Canal de guérison d’esprit - Rivage Bouillonnant"] = {
262582,
},
["Bouclier de croisé"] = {
262617,
},
["Boire la potion de soins"] = {
262635,
320229,
326087,
},
["Burning Adrenaline"] = {
262666,
},
["Montée d’adrénaline"] = {
262692,
262700,
},
["Ramasser"] = {
1217707,
1217820,
},
["Châtiment amélioré"] = {
262861,
},
["Ping mannequin"] = {
263451,
},
["Mesures désespérées"] = {
300088,
458718,
},
["Lame couverte d’azérite"] = {
263919,
},
["Protection résonnante"] = {
339324,
387804,
},
["Bénédiction de Kimbul"] = {
264189,
},
["Justice déchaînée"] = {
264687,
},
["Salve de soins du M.E.C.H.A."] = {
264754,
},
["Prière du Loa : Barrière"] = {
287465,
},
["Mot sacré : Salut"] = {
265202,
},
["Prière du Loa : Régénération"] = {
265647,
},
["Énergie d’azérite"] = {
265703,
298761,
299677,
300061,
302923,
},
["Planter une bannière"] = {
1277187,
},
["Balise oubliée"] = {
266249,
},
["Infusion : robustesse"] = {
266490,
},
["Infusion : sagesse"] = {
266496,
},
["Lumière du protecteur"] = {
267461,
},
["Bénédiction de la nature"] = {
267530,
},
["Vengeance divine"] = {
267620,
267621,
267975,
},
["Ferme-blessures"] = {
269085,
},
["Guérison concentrée"] = {
272260,
},
["Sauveur"] = {
269108,
441149,
},
["Frisson tonifiant"] = {
272276,
272428,
272436,
},
["Présages bénis"] = {
271843,
280052,
},
["Suppression d’azérite"] = {
268345,
},
["NOT USED"] = {
423037,
},
["Soumission au Vide"] = {
1261423,
1261442,
},
["Purger les corrompus"] = {
269418,
},
["Bénédiction des profondeurs"] = {
303187,
303189,
},
["Totem de bulles"] = {
270195,
},
["Cristal de lumière"] = {
270387,
270390,
297224,
},
["Effusion d’azérite"] = {
270513,
},
["Barrage d’azérite"] = {
270515,
271707,
271933,
271934,
},
["Invocation d’un bélier sombreforge"] = {
270562,
},
["Invocation d’un bélier forgelaube"] = {
270564,
},
["Barrière lumineuse"] = {
271466,
},
["Sainte Lumière"] = {
271678,
271679,
},
["Heurt élémentaire"] = {
271713,
},
["Expulsion volatile"] = {
271715,
271716,
},
["Traitement"] = {
354278,
},
["Fragment d’existence"] = {
272467,
272480,
272487,
},
["Ruine imminente"] = {
364348,
387158,
},
["Moment de repos"] = {
272776,
},
["Lueur pénétrante"] = {
272782,
272783,
},
["Puissance du vengeur"] = {
272903,
272904,
},
["Rempart de lumière"] = {
272979,
},
["Souffle de martyr"] = {
273035,
},
["Bond béni"] = {
273173,
},
["Consécration bénie"] = {
273178,
},
["Enchaînement béni"] = {
273181,
273182,
},
["Protéger et sévir"] = {
273308,
390787,
},
["Sévir"] = {
273312,
},
["Accès de compassion"] = {
387786,
},
["Divinité déterminée"] = {
273555,
},
["Salve de feu sacré"] = {
273616,
},
["Fragment d’énergie"] = {
274153,
278894,
},
["Fidèle protecteur"] = {
274388,
274391,
274395,
},
["Révélations divines"] = {
275466,
275468,
275469,
387808,
387810,
387812,
},
["Lumière intérieure"] = {
275481,
275483,
355897,
386553,
386556,
386568,
451894,
1261160,
},
["Réactivation de la matrice énergétique"] = {
275492,
},
["Profondeur des ombres"] = {
275542,
},
["Redémarrage des protections"] = {
275913,
},
["Restauration du propulseur de réorigination"] = {
275914,
},
["Templar's Verdict - DO NOT USE"] = {
276033,
},
["Tempête sacrée"] = {
276050,
276060,
},
["Marées régénératrices"] = {
276146,
},
["Nova radieuse"] = {
277195,
430218,
430224,
},
["Sectionnement"] = {
1266946,
1274455,
1275057,
1275429,
1275539,
1276173,
1276202,
1286897,
},
["Incandescence rayonnante"] = {
278138,
278142,
278145,
278147,
},
["Défense judicieuse"] = {
278573,
278574,
278642,
},
["Droit divin"] = {
278519,
278523,
},
["Bénédiction de l’éternité"] = {
278285,
},
["Deadliest Cache: Summon Sinker"] = {
278522,
},
["Grâce du justicier"] = {
278784,
278785,
},
["Éveil de l’aube"] = {
279406,
387879,
},
["Poussée de bouclier"] = {
278951,
278954,
},
["Détermination de l’avant-garde"] = {
279387,
279397,
393019,
393020,
},
["Inquisiteur implacable"] = {
279201,
279204,
337315,
383388,
383389,
},
["Sermon condescendant"] = {
278904,
313267,
},
["Luminescence rémanente"] = {
279245,
390685,
},
["Flamme sacrée"] = {
279434,
451604,
451605,
451606,
},
["Lancer de grog"] = {
283138,
},
["Sang gargouillant"] = {
278783,
},
["[DNT] Kill Credit"] = {
1225566,
},
["Sourire éclatant"] = {
279462,
},
["Rayon Prométhée"] = {
279870,
279871,
279932,
},
["Déluge de Lumière"] = {
279872,
279873,
279874,
},
["Destrier galant"] = {
280017,
280189,
280191,
280192,
},
["Moment de gloire"] = {
327193,
393899,
},
["Écho du temps"] = {
280057,
281224,
281225,
281629,
},
["Étoile de Fer kor’kronne"] = {
280075,
},
["Vague sacrée"] = {
280462,
393811,
456100,
456940,
},
["Vision du temps"] = {
280641,
},
["Charge d’azérite"] = {
283371,
},
["Maillet divin"] = {
282074,
282077,
},
["Avatar de la Lumière"] = {
282078,
282091,
},
["Marteau du vengeur"] = {
282096,
282127,
282132,
},
["Vengeance tenace"] = {
282112,
},
["Tonique formidable de Mirjam"] = {
282368,
},
["Impulsion électrique"] = {
453848,
453852,
},
["CK Test Heartbeat Buff"] = {
282510,
},
["Force des Nés-au-Tombeau"] = {
283140,
},
["Lame sacrée"] = {
283572,
283573,
},
["Explosion divine"] = {
283626,
},
["Foi aveuglante"] = {
283650,
283651,
},
["Sceau de pureté"] = {
283686,
},
["Sceau de sauvegarde"] = {
283709,
283780,
},
["Jugement : Piété"] = {
283933,
},
["Bénédiction de pureté"] = {
283934,
283936,
},
["Bénédiction de prudence"] = {
283940,
},
["Libération du pouvoir du sceau"] = {
283955,
},
["Sceau de vindicte"] = {
284469,
},
["Jugement : Rétribution"] = {
284474,
},
["Onde de vindicte"] = {
284488,
},
["Aura of Krag'wa"] = {
284647,
},
["Sceau de purification"] = {
284662,
284676,
290448,
290450,
},
["Éclairer la voie"] = {
452895,
452903,
452905,
},
["Vitalité rafraîchissante"] = {
285966,
},
["Décret de la Lumière"] = {
286232,
},
["Bijou maudit du gladiateur"] = {
363715,
},
["Puissance empyréenne"] = {
286393,
326733,
},
["Furie de la Lumière"] = {
286447,
286740,
415732,
},
["Impulsion résonante"] = {
286840,
},
["Éruption résonante"] = {
286842,
286843,
1237117,
1237125,
},
["Focalisation résonante"] = {
286844,
286848,
},
["Cascade résonante"] = {
286862,
368742,
368751,
},
["Bouclier résonant"] = {
286900,
},
["Contrecoup résonant"] = {
286901,
},
["Fissure de givre"] = {
287084,
},
["Lueur de lumière"] = {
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
["Promesse de délivrance"] = {
287337,
287340,
},
["Révélation soudaine"] = {
287356,
287360,
},
["Renouveau angélique"] = {
287419,
},
["Protection enveloppante"] = {
287566,
},
["Éclats de chaos"] = {
387387,
},
["Bonté de l’Empyrée"] = {
287730,
287731,
387791,
387792,
},
["Ankh ancien"] = {
287775,
},
["Vindicte ultime"] = {
355718,
355772,
},
["Météore chaotique"] = {
288081,
288082,
},
["Éclats glaciaires"] = {
288324,
},
["Aura de résistance à l’Ombre"] = {
288477,
288509,
295668,
295669,
},
["Radiance Aura"] = {
288541,
288543,
},
["Vengeance Aura"] = {
288624,
288638,
},
["Champ défensif"] = {
357738,
},
["Entrave de lumière"] = {
290107,
},
["Noyau purifié"] = {
361489,
},
["Voie dorée"] = {
339119,
377129,
},
["Main du protecteur"] = {
290492,
315924,
},
["Navrecorne de croisé"] = {
290608,
},
["Soutien de l’ancêtre"] = {
305140,
},
["Étreinte d’Akunda"] = {
292474,
},
["Fluide nettoyant"] = {
292507,
},
["Champ d’annulation"] = {
292693,
292695,
292719,
303141,
304374,
},
["Barrage d’énergie"] = {
368076,
368077,
},
["Invocation de la Lieuse-de-Vie"] = {
293032,
299943,
299944,
},
["Explosion énergétique"] = {
360644,
},
["Champ d’amplification"] = {
293874,
293886,
},
["Jet de bouclier"] = {
293894,
},
["Désynchronisation"] = {
362313,
},
["Toucher de l’éternité"] = {
295047,
},
["Nuage fantasmatique"] = {
295085,
},
["Barrage accablant"] = {
295144,
295159,
},
["Pacte éternel"] = {
295199,
},
["Aura de miséricorde"] = {
295655,
},
["Explosif d’azérite"] = {
295867,
},
["Écho d’Azeroth"] = {
295980,
},
["Attaque éclair du conquérant"] = {
296033,
},
["Archonte de justice"] = {
296034,
},
["Balayage triomphant"] = {
296040,
},
["Fondation de la justice"] = {
296053,
},
["Ailes de la justice"] = {
296079,
},
["Balayage rafraîchissant"] = {
296082,
},
["Résonance : Persévérance du bailli"] = {
296092,
},
["Résonance : Enveloppement du bailli"] = {
296127,
},
["Balayage tenace"] = {
296129,
},
["Résonance : Maîtrise du bailli"] = {
296132,
},
["Ailes écrasantes"] = {
296133,
},
["Lance vengeresse"] = {
296151,
},
["Résonance : Volonté de l’imperator"] = {
296152,
},
["Lance véloce"] = {
296156,
},
["Lance surchargée"] = {
296157,
},
["Résonance : Dépit de l’imperator"] = {
296160,
},
["Lance de soins"] = {
296161,
},
["Lance d’âme"] = {
296170,
},
["Charge de feu"] = {
296177,
},
["Charge d’évitement"] = {
296179,
},
["Charge chatoyante"] = {
296181,
},
["Résonance : Voie du Conquérant"] = {
296183,
},
["Charge sélective"] = {
296185,
},
["Férocité de l’exécuteur"] = {
296186,
},
["Résonance : Polyvalence de l’archonte"] = {
296277,
},
["Archonte infini"] = {
296280,
},
["Archonte flamboyant"] = {
296282,
},
["Archonte durable"] = {
296284,
},
["Archonte furieux"] = {
296288,
},
["Résonance : Vol de l’archonte"] = {
296290,
},
["Étreinte de la justice"] = {
296291,
},
["Résonance : Pas fracassant"] = {
296683,
},
["Jugement ardent"] = {
296684,
},
["Conflagration sacrée"] = {
296702,
},
["Transcender les limites"] = {
296755,
},
["Courroux du roi-soleil"] = {
296778,
321866,
},
["Verdict radical"] = {
1246488,
},
["Surtension"] = {
453109,
453112,
454342,
467824,
},
["Aura du Soleil"] = {
302721,
317445,
},
["Spécialité de Gazleu"] = {
303153,
},
["Figurine d’Azeroth : transformation d’écureuil"] = {
303154,
},
["Mécacréateur"] = {
303155,
},
["Annihilation purifiante"] = {
303760,
},
["Figurine d’Azeroth - Transformation de science"] = {
304002,
},
["Fragment de santé mentale"] = {
304549,
304551,
304552,
},
["Glas divin"] = {
314594,
375576,
1248652,
1248655,
},
["Mots de gloire incompréhensible"] = {
305004,
},
["Gloire incompréhensible"] = {
305005,
},
["Luciole vigilante"] = {
305050,
305051,
},
["Accord du prisonnier"] = {
305295,
},
["Ambition"] = {
305772,
},
["Don du Vide"] = {
1272847,
},
["9.0 Hearthstone Test"] = {
307397,
},
["Purification brûlante"] = {
430291,
430292,
},
["Carapace fissurée"] = {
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
["Abomination - Visuel - Accessoire - Sac à dos de chute amortie"] = {
308830,
},
["Abomination - Visual - Prop - Happiness Bird"] = {
308839,
},
["Abomination - Visual - Prop - Holiday Hat"] = {
308852,
},
["Réconfort"] = {
1245891,
1245923,
},
["Vigueur transcendée"] = {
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
["Heurt chargé"] = {
368465,
368712,
},
["Anneau de purification"] = {
311226,
},
["Intention fluctuante"] = {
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
["Épuration"] = {
311715,
413393,
},
["Abomination - Visual - Prop - Tea Table"] = {
311720,
},
["Abomination - Visual - Extra - Back Hooks"] = {
312081,
},
["Intercession"] = {
391054,
428227,
461622,
1270818,
},
["Réappropriation"] = {
362052,
},
["Écailles d’anima"] = {
312586,
},
["Anima protecteur"] = {
312695,
312709,
},
["Crachat d’anima"] = {
318181,
},
["Abomination - Visual - Extra - Maps"] = {
313127,
},
["Bouclier invincible"] = {
313440,
},
["Bombe d’anima déclenchée à la mort"] = {
313576,
},
["[DNT] Dummy"] = {
1245847,
},
["Ny’alotha"] = {
315895,
315901,
315902,
},
["Abomination - Starter"] = {
314031,
},
["Vacarme"] = {
314590,
},
["Lumière du soleil concentrée"] = {
314709,
314711,
314718,
},
["Explosion lumineuse"] = {
361316,
428011,
448158,
1246549,
1264696,
},
["Abomination - Visual - Prop - Weapon Pack"] = {
315177,
},
["Couronne des moissonneurs"] = {
332853,
},
["Éméni"] = {
315680,
},
["Daelos"] = {
315794,
},
["Évolution"] = {
454986,
},
["Relique sacrée"] = {
315879,
317829,
1245872,
},
["Puits de vie"] = {
316773,
316774,
356794,
},
["Apprendre Bouclier divin"] = {
317130,
},
["Apprendre Résurrection"] = {
317429,
},
["Lame rayonnante"] = {
317857,
317862,
317863,
},
["Doctrine désavouée"] = {
317936,
331213,
},
["Horizon des évènements"] = {
362206,
363735,
1233968,
},
["Éruption sacrée"] = {
318201,
318208,
1246213,
},
["Fluorite de sadisme"] = {
321179,
},
["Réparation de centurion"] = {
321025,
},
["Luminosité incendiaire"] = {
321156,
},
["Freezing Trap Override (DNT)"] = {
321163,
},
["Ingestion"] = {
473662,
1222244,
1222307,
1235158,
1261710,
},
["Mort et folie"] = {
322098,
390628,
},
["Crachat purificateur"] = {
321703,
321705,
339389,
339390,
},
["Anima tournoyant"] = {
321777,
},
["Caresse de la Lumière"] = {
322103,
},
["Éveil divin"] = {
321958,
},
["[DNT] Mograine: Barrier"] = {
321984,
},
["Promesse de la Lumière"] = {
322115,
},
["Aile-furie"] = {
324919,
},
["Brûlure sacrée"] = {
323018,
},
["La traque"] = {
1246167,
1246168,
1246169,
},
["Visage éphémère"] = {
323741,
},
["Radiance éclatante"] = {
324086,
325742,
},
["Brûlé par la Lumière"] = {
324834,
},
["Détonation d’anima"] = {
349999,
},
["Lame runique chargée"] = {
352725,
},
["Dévoration"] = {
1288123,
},
["Effondrement cosmique"] = {
1234265,
1234269,
},
["Hast sacré"] = {
326686,
},
["Glorieuse prière"] = {
327562,
},
["Bénédiction de l’été"] = {
328123,
388007,
388009,
448227,
},
["Offrande aux flammes"] = {
342357,
},
["Marteau du vainqueur"] = {
375884,
},
["Bénédiction de l’hiver"] = {
432602,
},
["Bénédiction du printemps"] = {
388013,
},
["Guérison supérieure"] = {
328295,
},
["Mot sacré supérieur : Sanctuaire"] = {
328492,
328493,
},
["Ascension divine"] = {
328530,
329541,
},
["Fragment de radiance"] = {
328735,
328737,
},
["Âmes brisées"] = {
1227619,
},
["Grand poing bleu"] = {
339391,
339392,
},
["Explosion de lumière"] = {
331812,
},
["Assaut divin"] = {
331813,
331814,
331817,
},
["Jaillissement radieux"] = {
331845,
},
["Faim grandissante"] = {
367110,
},
["Plume cœur-algide"] = {
333107,
},
["Brisespoir"] = {
357727,
},
["Charme de discorde"] = {
338129,
},
["Concentration éclair"] = {
336267,
373475,
},
["Bouclier de Lumière palpitante"] = {
336850,
},
["Reflet cristallin"] = {
336509,
},
["Piège aveuglant"] = {
336991,
},
["Résonance enveloppante"] = {
337082,
},
["Amulette d’Eurydéa"] = {
337143,
},
["Hymne orophéen"] = {
337485,
},
["Impulsion de l’avant-garde"] = {
403081,
},
["Démarche distinguée"] = {
343988,
},
["Âme charitable"] = {
337716,
373453,
},
["Expulsion chargée"] = {
359313,
},
["Inspiration de la Lumière"] = {
337749,
},
["Explosion d’éclats de lumière"] = {
337768,
},
["Transformation de la douleur"] = {
337787,
372994,
},
["Exaltation"] = {
373042,
},
["Règne des anciens rois"] = {
337852,
},
["Prompte pénitence"] = {
372997,
},
["Guérison focalisée"] = {
372354,
},
["Mots résonnants"] = {
337948,
372309,
372313,
},
["Oraison sacrée"] = {
372345,
},
["Relation symbiotique"] = {
474754,
},
["Mots protecteurs"] = {
338788,
358829,
},
["Hâte de gangrefeu"] = {
338804,
389847,
},
["Blessure ouverte"] = {
339229,
},
["Glaive dentelé"] = {
390155,
},
["Abomination - visuel - accessoire - pack d’ingénieur"] = {
339233,
},
["Abomination - visuel - accessoire - pack d’aile"] = {
339236,
},
["Liberté résonnante"] = {
339321,
394454,
},
["Sillage de la vérité"] = {
339376,
383351,
403695,
},
["Commandement vertueux"] = {
339664,
339669,
383305,
383307,
},
["Esprit embrasé"] = {
341741,
},
["Muselière démoniaque"] = {
1266616,
},
["Lumière resplendissante"] = {
339744,
392903,
},
["Dévouement intact"] = {
339990,
},
["Choc vengeur"] = {
340007,
},
["Décret royal"] = {
340147,
},
["Fixation aveugle"] = {
340032,
},
["Avarice dorée"] = {
340331,
340422,
340423,
},
["Frénésie vénale"] = {
340333,
},
["Rugissement énergique"] = {
340816,
},
["Éclipse totale"] = {
1255743,
1260261,
1260599,
1260778,
1261871,
1270125,
1285562,
1285563,
},
["Éclair de génie"] = {
341296,
},
["Contemplation mesurée"] = {
343290,
},
["Abomination - Visual - Prop - Operational Instructions"] = {
342422,
},
["Abomination - Visual - Prop - Flower Crown"] = {
342431,
},
["Granule de soleil rémanent"] = {
342434,
},
["Étreinte du soleil"] = {
342435,
344412,
},
["Abomination - Visual - Prop - Red Eye Lens"] = {
342479,
},
["Atténuation stygienne"] = {
342485,
},
["Tempête de glaives"] = {
342817,
342857,
},
["Détonation de charge"] = {
368958,
370380,
},
["Fils de pureté"] = {
342996,
},
["Charge divine"] = {
343071,
},
["Sceau du croisé"] = {
343115,
385723,
416771,
},
["Jugement de piété"] = {
343117,
},
["Abomination - Visual - Prop - Faction Flag"] = {
343260,
},
["Abomination - Visual - Prop - Six-League pack"] = {
343275,
},
["Abomination - visuel - accessoire - sac de peste"] = {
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
["Abomination - visuel - accessoire - chapeau de magicien"] = {
343284,
},
["Abomination - Visual - Prop - Halo of Purity"] = {
343285,
},
["Résonance revitalisante"] = {
343580,
},
["Rétorsion finale"] = {
343721,
343723,
},
["Puissante vivelame"] = {
344130,
},
["Bénédiction reconnaissante"] = {
345155,
},
["Mesures de sécurité"] = {
363164,
},
["Enlèvement"] = {
1256849,
1256851,
1256853,
1257128,
1286687,
1286688,
},
["Vague de désintégration"] = {
360999,
361001,
},
["Perception des Titans"] = {
346427,
},
["Âme vengeresse"] = {
346460,
},
["Cycle d’assainissement"] = {
366827,
},
["Champ d’assainissement"] = {
346828,
},
["Purification par le feu"] = {
346959,
346960,
},
["Champ purificateur"] = {
346961,
},
["Abomination - Mama Tomalin"] = {
347169,
},
["Relocalisation"] = {
417944,
418020,
},
["Voranimeuse"] = {
347491,
},
["Protection du gardien"] = {
347958,
},
["Hymnaire de la voie"] = {
348140,
348141,
},
["Cloche divine d’instructeur"] = {
348139,
},
["Code de contournement : Lys"] = {
348447,
},
["Sceau de vengeance"] = {
348506,
348507,
},
["Arc rayonnant"] = {
349101,
},
["Fleur d’anima"] = {
350417,
350430,
350432,
350434,
},
["Protocole de flagellation"] = {
349933,
},
["Âme défiante"] = {
350011,
},
["Anima corrosif"] = {
350045,
},
["Âme d’archonte"] = {
350119,
},
["Bannière plantée"] = {
1277188,
},
["Dernière heure"] = {
1253805,
},
["Baume à âme"] = {
350910,
},
["Vidange percutante"] = {
351070,
},
["Lance au cœur pur"] = {
351188,
},
["Décharge de centurion"] = {
351494,
351508,
},
["Tir d’anima longue portée"] = {
351553,
351622,
},
["Bombardement d’anima"] = {
351609,
},
["Heal Self Max (DNT)"] = {
351705,
430004,
},
["Mitraillage kyrian"] = {
352111,
},
["Trait valeureux"] = {
352347,
},
["Puissance inexplicable"] = {
352601,
352603,
352604,
352605,
352606,
},
["Tirs de sentinelle"] = {
365307,
},
["Liens de fraternité"] = {
433710,
},
["Piégé par le voile"] = {
352829,
},
["Devotion Aura"] = {
353101,
},
["Explosion purifiante"] = {
353312,
1253638,
},
["Éclair béni"] = {
372847,
},
["Faille du chaos"] = {
354642,
354849,
},
["Devoir éternel"] = {
356511,
356526,
356535,
359045,
},
["Égide d’Annhylde"] = {
355316,
},
["Faille d’essence"] = {
366326,
366329,
},
["Réaction runique"] = {
356796,
},
["Immolation chaotique"] = {
418578,
418582,
},
["Voile éolien"] = {
355634,
},
["Lance cœur-vrai"] = {
358878,
},
["Lumière et ombre intérieures"] = {
356085,
},
["Frappe profanatrice"] = {
365686,
},
["Éradiquer"] = {
1225827,
1226033,
1245726,
1279200,
},
["Colère amalgamée"] = {
356385,
},
["Explosion sidérale"] = {
1254384,
},
["Trotteur de la Lumière sacré"] = {
356802,
},
["Livraison de relique"] = {
1245757,
},
["Proie isolée"] = {
357305,
357323,
},
["Nécessaire d’auto-embaumement"] = {
357556,
},
["Fardeau de la divinité"] = {
357589,
},
["Blasphème"] = {
357728,
357729,
357730,
357731,
361989,
361990,
361999,
366933,
},
["Mots de pureté"] = {
357836,
},
["Alambic de diamant"] = {
357853,
357855,
},
["Piédestal d’arrogance ultime"] = {
357889,
357892,
359119,
},
["En présence d’arrogance"] = {
357895,
},
["Forge des Progéniteurs"] = {
362388,
362389,
364125,
},
["Lances valeureuses"] = {
358530,
358799,
},
["Forme de récupération"] = {
368835,
},
["Désintégration focalisée"] = {
359265,
359269,
},
["Trait de rétablissement"] = {
359334,
},
["Étoile de déconstruction"] = {
359337,
},
["Déconstruction"] = {
359338,
},
["Protection de négation"] = {
359374,
359375,
359414,
},
["Zone de négation"] = {
359410,
},
["Allonge de phase"] = {
359459,
},
["Dispersion émergente"] = {
359474,
},
["Dérésolution"] = {
359608,
},
["Barrage de dispersion"] = {
359653,
359684,
},
["Égide de la Mange-tempêtes"] = {
359655,
},
["Vague d’oblitération"] = {
359698,
359704,
},
["Rayon de lumière désintégrante"] = {
359720,
361309,
361312,
364231,
373760,
},
["Déflagration cratériforme"] = {
359734,
},
["Énergie divergente"] = {
359752,
359940,
},
["Coup de poing de Kbato"] = {
359764,
359765,
},
["Poussière d’éphémère"] = {
359778,
360106,
},
["Croissance de Progéniteur"] = {
362574,
},
["Embrasement de rayons jumeaux"] = {
359946,
},
["Rayons jumeaux"] = {
361890,
},
["Cascade protoformelle"] = {
363018,
},
["Prototissu cosmique"] = {
361394,
},
["Zone éphémère"] = {
360025,
},
["Croissance explosive"] = {
364347,
},
["Détonation régulée par magie"] = {
360075,
},
["Fissure éphémère"] = {
360114,
361002,
367838,
},
["Granule instable"] = {
360159,
364485,
},
["Inversion de la densité"] = {
360160,
360169,
360170,
},
["Résolution fragmentée"] = {
360162,
360257,
},
["Oubli"] = {
368962,
368963,
368964,
1249077,
},
["Surcharge cosmique"] = {
360185,
},
["Pic de création"] = {
360202,
},
["Désarticulation formelle"] = {
360993,
361026,
362890,
362900,
},
["Trait cosmique"] = {
360228,
366387,
366685,
1281764,
},
["Forme effondrée"] = {
360240,
},
["Pylône de confluence"] = {
360264,
},
["Surcharge d’Automa"] = {
360280,
},
["Oblitération canalisée"] = {
360273,
},
["Sentinelle de suppression"] = {
360320,
},
["Éruption cosmique"] = {
360335,
365882,
},
["Conversion énergétique"] = {
360355,
360357,
360361,
360362,
},
["Impact pneumatique"] = {
360414,
},
["Estamper"] = {
361587,
},
["Consommation cosmique"] = {
360721,
},
["Instabilité cosmique"] = {
365383,
},
["Rafale réfractée"] = {
366692,
366693,
},
["Libération d’éphémères"] = {
361004,
},
["Pylône de confluence renforcé"] = {
361101,
361109,
361121,
},
["Calamité contrôlée"] = {
361201,
},
["Volée ancrée"] = {
365894,
},
["Étincelles de puissance"] = {
361293,
361295,
},
["Noyaux de destruction"] = {
361341,
},
["Arc d’oblitération"] = {
361367,
},
["Champ d’effondrement de quasar"] = {
361462,
},
["Crachat irritant"] = {
361556,
362851,
},
["Noyau cosmique"] = {
366614,
},
["Explosion d’éphémères"] = {
361588,
},
["Éruption éphémère"] = {
361597,
},
["Charge sismique"] = {
368670,
368746,
},
["Barrière siphonnée"] = {
363779,
},
["Projectiles brise-terre"] = {
361677,
369648,
369649,
},
["Trait d’inspiration"] = {
361761,
361964,
},
["Expulsion cosmique"] = {
361833,
361835,
368097,
},
["Protection cinglante"] = {
361868,
361896,
},
["Rayon quatre-doigts"] = {
361885,
361894,
},
["Charge éphémère"] = {
362051,
},
["Frappes imprégnées"] = {
361966,
},
["Imprégnation déchaînée"] = {
361967,
},
["Hymne des Éternels"] = {
365382,
},
["Abattement"] = {
365971,
},
["Projectiles de Choc sismique"] = {
362048,
369652,
369653,
369654,
369655,
369656,
369657,
},
["Éjection cosmique"] = {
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
["Savoir explosif"] = {
362084,
},
["Irrégularité cosmique"] = {
362088,
},
["Cosmic Energy Pool R8 (DNT)"] = {
362110,
},
["Add Aura Stacks - Progenitor Power +3 (TAP LIST) [DNT]"] = {
362112,
},
["Éphémères surchauffés"] = {
362114,
365994,
},
["Fragments éphémères"] = {
362116,
362117,
},
["Frappes corrompues"] = {
362171,
},
["Blessure corrompue"] = {
362172,
},
["Fusion de puissance"] = {
362204,
},
["Radiation de quasar"] = {
362271,
362272,
362273,
362274,
},
["Effondrement céleste"] = {
362275,
},
["Expulsion géoprégnée"] = {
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
["Radiation éternelle"] = {
362382,
362384,
364701,
},
["Cosmos manifeste"] = {
362390,
},
["Barrière effondrée"] = {
362432,
},
["Volée de plumes"] = {
362562,
362594,
},
["Add Aura Stacks - Progenitor Power +8 (TAP LIST) [DNT]"] = {
362688,
},
["Add Aura Stacks - Progenitor Power +5 (TAP LIST) [DNT]"] = {
362689,
},
["Résolution de gladiateur"] = {
362699,
},
["Radiation cosmique"] = {
362797,
362798,
364977,
1228368,
1232895,
1237775,
1239403,
},
["Poco-tir"] = {
362812,
363387,
},
["Poco-boum !"] = {
363684,
},
["Fracas retentissant"] = {
362836,
363527,
363531,
363533,
},
["Écrasement de l’infini"] = {
362985,
362992,
},
["Summon Orb [DNT]"] = {
362997,
},
["Zèle éphémère"] = {
363100,
363111,
},
["Add Aura Stacks - Progenitor Power +1 (TAP LIST) [DNT]"] = {
363087,
},
["Transfert cosmique"] = {
363088,
369005,
},
["Extermination céleste"] = {
363108,
363109,
363110,
},
["Supernova de la Genèse"] = {
363114,
},
["Champ de matière instable"] = {
363115,
365563,
371168,
},
["Épuisement primordial"] = {
363118,
},
["Réacteur de l’éternité"] = {
368146,
},
["Auto-reconstruction"] = {
363429,
},
["Anneaux de la Genèse"] = {
363413,
364604,
},
["Revêtement fractal"] = {
363414,
},
["Énergie fractale"] = {
363416,
},
["Rayon éphémère"] = {
363514,
363515,
},
["Résonateur du gladiateur"] = {
363491,
},
["Aligneur de l’architecte"] = {
363789,
363793,
},
["Matière instable"] = {
363518,
366607,
},
["Malédiction dévorante du gladiateur"] = {
363581,
367746,
},
["Rayonnement protoformel"] = {
363538,
},
["Rempart surpuissant"] = {
411378,
},
["Invocation de foule-ruines sancteforge"] = {
363613,
},
["L’aube viendra"] = {
364306,
364851,
},
["Dessein glorieux"] = {
364305,
},
["Énergie déconstructrice"] = {
363676,
363795,
},
["Explosion déconstructrice"] = {
363681,
},
["Conversation divine"] = {
363727,
},
["Rayon de coupe"] = {
363780,
},
["Âme sanglante"] = {
363831,
},
["Manifestation du crépuscule"] = {
363943,
},
["Terraformation"] = {
363967,
363974,
363980,
364051,
},
["Éclair de terraformation"] = {
363975,
363979,
364050,
},
["Âme bénie"] = {
363995,
},
["Supprimer l’avantage"] = {
364355,
},
["Détonation cosmique"] = {
364467,
},
["Rayon dégénératif"] = {
364096,
},
["Fracasse-sphère"] = {
364111,
364114,
},
["Catalyse de granule"] = {
364191,
},
["Tombe éternelle"] = {
364244,
364245,
},
["Nature reforgée"] = {
364291,
364313,
},
["Rituel de ruine"] = {
364349,
387156,
387157,
},
["Fusion de noyau d’antimatière"] = {
364432,
},
["Résonance de Pocopoc"] = {
365159,
},
["Noyau fracturé"] = {
364845,
},
["Puissance ombreuse"] = {
364920,
365097,
},
["Surcharge de noyau"] = {
364963,
},
["Déconstructrice"] = {
364971,
},
["Lancer de granule"] = {
364997,
364998,
},
["Étincelle de drain"] = {
365009,
365016,
365192,
},
["Étincelle cosmique"] = {
365011,
},
["Mot de domination : Bouclier"] = {
365013,
},
["Étoile malfaisante"] = {
365021,
365024,
365030,
365112,
},
["Particule éphémère"] = {
365117,
},
["Être éphémère"] = {
365119,
},
["Heurt cosmique"] = {
365168,
365251,
},
["Barrière souillée"] = {
365173,
365293,
},
["Frappes protectrices"] = {
365175,
},
["Prisme d’inversion"] = {
365202,
},
["Création d’Automa sentinelle"] = {
365257,
366026,
368868,
},
["Prisme écrasant"] = {
365297,
},
["Blessure phasique"] = {
367176,
},
["Prédateur cosmique"] = {
365334,
},
["Nuage nébulaire"] = {
365381,
},
["Instabilité fluctuante"] = {
365384,
},
["Aspersion embourbante"] = {
365399,
},
["Évacuation éphémère"] = {
365421,
},
["Déviatial"] = {
367265,
},
["Absorptial"] = {
367264,
},
["Réfractial"] = {
366056,
367268,
},
["Forcitial"] = {
366130,
},
["Pluie de Mortis"] = {
365557,
365558,
365698,
},
["Effondrement de relique"] = {
365608,
365613,
365622,
365801,
},
["Calcination cosmique"] = {
365645,
},
["Rempart réfléchissant"] = {
365719,
},
["Échappement ancien"] = {
365752,
},
["Invocation d’assemblages"] = {
365771,
},
["Brisespoir renforcé"] = {
365805,
},
["Fragment d’espoir"] = {
365827,
365828,
365829,
365990,
},
["Explosion d’artéfact"] = {
365847,
},
["Reconquête"] = {
415388,
},
["Fabrication d’armes"] = {
365851,
365858,
},
["Protocole de pollinisation"] = {
365859,
365860,
},
["Armes explosives"] = {
365866,
},
["Créations rejetées"] = {
365880,
},
["Expulsion photonique"] = {
365886,
365887,
},
["Modelage de la réalité"] = {
365921,
365924,
},
["Effondrement de la réalité"] = {
365942,
365948,
365949,
365952,
365953,
365954,
},
["Explosion éphémère"] = {
365975,
365976,
366639,
367100,
367119,
},
["Pluie d’éphémères"] = {
366013,
},
["Moteur éphémère"] = {
366366,
},
["Sauveur du sépulcre"] = {
366071,
366072,
366088,
},
["Cryptogramme de Vy codé"] = {
366060,
},
["Cryptogramme de Wo codé"] = {
366063,
},
["Cryptogramme d’Urh codé"] = {
366064,
},
["Décodé"] = {
366122,
},
["Émanation toxiciale"] = {
366184,
},
["Héraut du cosmos"] = {
366195,
366311,
},
["Bombardement cosmique"] = {
366203,
366206,
},
["Étoile filante"] = {
366211,
366213,
1246948,
1295133,
},
["Amas de gravitons"] = {
366217,
},
["Frappe vorace"] = {
366227,
366228,
},
["Heurt puissant"] = {
366288,
366289,
},
["Entrave d’essence"] = {
366307,
366310,
},
["Noyau brisé"] = {
366342,
},
["Suaire stellaire"] = {
366379,
},
["Déflagration ciblée"] = {
366391,
366392,
},
["Ablation douloureuse"] = {
366393,
},
["Mémoire défaillante"] = {
366400,
},
["Rayon de fusion"] = {
366409,
},
["Effusion éphémère"] = {
366438,
366466,
366467,
366469,
366470,
366471,
366472,
},
["Nova antique"] = {
366858,
366859,
},
["Plasma radieux"] = {
366606,
368075,
},
["Trait infect"] = {
366710,
},
["Effondrement spatial"] = {
366716,
},
["Éjection en arc de cercle"] = {
366731,
},
["Noyau radioactif"] = {
366943,
},
["Éphémères instables"] = {
367220,
},
["Éphémères incapacitants"] = {
367275,
},
["Éphémères affaiblissants"] = {
367278,
},
["Implosion cosmique"] = {
367298,
},
["Ingéniosité de l’architecte"] = {
368976,
},
["Bombardement chatoyant"] = {
367314,
},
["Protoforge de poche"] = {
368710,
},
["Vague de poussière"] = {
367486,
},
["Rafale réformatrice"] = {
367549,
},
["Étoile malfaisante renforcée"] = {
367621,
367631,
367632,
367634,
369353,
},
["Rafale cosmique"] = {
367760,
},
["Brandir la corsèque"] = {
367787,
},
["Éclat de faille palpitant"] = {
368747,
},
["Noyau d’intensité du récupérateur"] = {
367836,
368932,
},
["Sinistre éclipse"] = {
369318,
},
["Espoir du Lion"] = {
368689,
},
["Jugement altéré"] = {
369165,
},
["Résonance fracturante"] = {
368025,
},
["Champ mouvant"] = {
368078,
},
["Champ dynamisant"] = {
368079,
},
["Quasar sombre"] = {
1279420,
1279436,
1281484,
1282469,
1282470,
1285559,
1285560,
1285561,
},
["Champ accélérant"] = {
368103,
368104,
},
["Invocation de relique de Vy (A)"] = {
368106,
369306,
},
["Invocation de relique de Wo (B)"] = {
368115,
369307,
},
["Invocation de relique d’Urh (C)"] = {
368117,
369308,
},
["Champ de camouflage de Wo"] = {
368162,
368244,
370448,
},
["Barrage chargé"] = {
368169,
},
["Balayage défensif"] = {
368175,
},
["Annulation de fragments"] = {
368180,
},
["Protocole de fortification de Vy"] = {
368183,
},
["Séquence de régénération de Wo"] = {
368184,
},
["Cryptogramme d’Urh décodé"] = {
368239,
},
["Cryptogramme de Vy décodé"] = {
368240,
368495,
368496,
368499,
},
["Cryptogramme de Wo décodé"] = {
368241,
},
["Surmultiplicateur de l’éternité"] = {
368530,
},
["Gardien des reliques"] = {
368268,
369304,
},
["Envenimé par la toile"] = {
368341,
},
["Glyphe oméga"] = {
368350,
368351,
},
["Détonation oméga"] = {
368356,
368361,
368362,
},
["Marées cosmiques"] = {
368445,
},
["Assaut gardien"] = {
368460,
},
["Protocole de bannissement"] = {
368478,
},
["Restauration d’Urh"] = {
368494,
},
["Armure divine"] = {
368548,
368549,
368550,
},
["Défense protoforgée"] = {
368722,
},
["Cascade dissonante"] = {
368750,
},
["Barrière pillée"] = {
368810,
},
["Effondrement de particule"] = {
368820,
},
["Écho de lumière désintégrante"] = {
368821,
},
["Relique de la Genèse"] = {
368891,
368900,
},
["Charge instable"] = {
368959,
368960,
},
["Rayon brise-planète"] = {
369207,
},
["Étincelle de création"] = {
369505,
370382,
370475,
370487,
370581,
371839,
375050,
375051,
},
["Consumée"] = {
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
["Imprégnation fatidique : Étincelle de création"] = {
370404,
},
["Révélation choquante"] = {
431444,
},
["Catastrophe récente"] = {
371001,
},
["Émetteur de reconfiguration"] = {
371226,
371254,
371273,
371697,
371840,
373233,
},
["Raid fatidique"] = {
371278,
},
["Éruption de reconfiguration"] = {
371317,
},
["Imprégnation fatidique : Émetteur de reconfiguration"] = {
371381,
},
["Barrière protoformelle"] = {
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
["Imprégnation fatidique : Barrière protoformelle"] = {
371703,
},
["Sacralité"] = {
371708,
},
["Explosion de barrière protoformelle"] = {
371720,
},
["Essence réplicante"] = {
372286,
372287,
372343,
372359,
372443,
372445,
},
["Véhémence brûlante"] = {
372307,
400370,
},
["Conduit sacré"] = {
372350,
},
["Piété de mana"] = {
372358,
372362,
},
["Tempêtes de chant"] = {
372370,
},
["Jugement catégorique"] = {
372417,
},
["Puissance fatidique : barrière protoformelle"] = {
372418,
},
["Puissance fatidique : émetteur de reconfiguration"] = {
372419,
},
["Essence épuisée"] = {
372427,
372428,
},
["Imprégnation fatidique : Essence réplicante"] = {
372423,
},
["Puissance fatidique : essence réplicante"] = {
372424,
},
["Tome sacré"] = {
372515,
},
["Rune de guérison"] = {
372599,
},
["Rune de feu"] = {
372602,
},
["Brasier empyréen"] = {
372616,
372617,
},
["Orbe de résonance"] = {
372623,
372650,
372652,
372684,
},
["Essence chaotique"] = {
372630,
372631,
372633,
372634,
372641,
},
["Granule chaotique"] = {
372635,
372636,
},
["Destruction chaotique"] = {
372638,
},
["Imprégnation fatidique : Essence chaotique"] = {
372639,
},
["Puissance fatidique : essence chaotique"] = {
372642,
},
["Puissance fatidique : étincelle de création"] = {
372647,
},
["Mot divin"] = {
372760,
},
["Faveur divine : Châtier"] = {
372761,
},
["Faveur divine : Sanctuaire"] = {
372783,
},
["Mot divin : Sanctuaire"] = {
372784,
372787,
},
["Faveur divine : Sérénité"] = {
372791,
},
["Pilote de Puits de lumière"] = {
372840,
},
["Déclencheur de Puits de lumière"] = {
372845,
},
["Protection des faibles"] = {
373035,
373036,
},
["Bastion sacré"] = {
373038,
},
["Compensation"] = {
373049,
},
["Leçon d’humilité"] = {
373052,
},
["Méchanceté"] = {
374358,
},
["Discipline inflexible"] = {
373180,
},
["Tombe-la-nuit"] = {
373188,
},
["Malédiction"] = {
1283470,
1283474,
},
["Coup de poing du dragon sacré"] = {
373236,
397647,
397649,
397651,
},
["Mot de pouvoir : Vie"] = {
373481,
400054,
440678,
},
["Weakening Poison"] = {
373784,
},
["Jugement de Tyr"] = {
456115,
456118,
},
["Brûlure céleste"] = {
373908,
},
["Énergie céleste"] = {
373910,
},
["Remise de prime"] = {
373981,
373982,
},
["Focalisateur résonant"] = {
1237122,
1237123,
},
["Éblouissement"] = {
387993,
},
["Putréfaction"] = {
1244332,
1244334,
},
["Déflagration des arcanes"] = {
378314,
},
["Jugement du Titan"] = {
377155,
},
["Armes de clerc"] = {
377436,
},
["Mots de piété"] = {
377438,
390933,
},
["Fated Raid"] = {
377593,
},
["Conseil d’Uther"] = {
378425,
},
["Bastion de lumière"] = {
378974,
},
["Force de conviction"] = {
379008,
},
["Résolution du croisé"] = {
383843,
},
["Radiance intérieure"] = {
450720,
},
["Lame consacrée"] = {
382275,
382522,
404834,
407475,
462970,
},
["Sanctification"] = {
382430,
382492,
424616,
424622,
},
["Contournement de mécanisme"] = {
382501,
382502,
},
["Dédain de Tyr"] = {
382576,
},
["Étincelle divine"] = {
383153,
},
["Bien armé"] = {
383257,
},
["Lame sainte"] = {
383342,
},
["Fureur de Liadrin"] = {
383361,
383362,
},
["Décret radieux"] = {
383469,
384052,
},
["Jugement infini"] = {
383970,
405278,
},
["Frappes de foudre"] = {
473333,
},
["Sceau de charité"] = {
384810,
},
["Sceau de miséricorde"] = {
384906,
},
["Récompense"] = {
384914,
384965,
385093,
397191,
},
["Seal of the Crusader [NYI]"] = {
385165,
},
["Image rémanente"] = {
385414,
391309,
},
["Aspiration divine"] = {
385417,
},
["État de grâce"] = {
1249540,
},
["Maintenance"] = {
385883,
392331,
1227334,
1227335,
},
["Don de l’enfant"] = {
386054,
},
["Combustion d’âme"] = {
386265,
},
["Regard de l’inquisitrice"] = {
386401,
386402,
386448,
},
["Œil de l’inquisitrice"] = {
386389,
},
["Yeux de l’inquisitrice"] = {
386393,
386396,
},
["Assez !"] = {
386518,
386520,
},
["Héritage empyréen"] = {
387170,
387178,
387441,
1241358,
},
["Courroux du bourreau"] = {
387196,
},
["Courroux de Tyr"] = {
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
["Aperçu divin"] = {
387805,
},
["Catastrophe"] = {
1253769,
1256676,
},
["Lumière infinie"] = {
387998,
1271221,
},
["Sauveur rayonnant"] = {
388005,
},
["Avenging Wrath: Might (NYI)"] = {
388006,
},
["Torche lance-flammes"] = {
433178,
},
["Anéantissement du mal"] = {
389737,
},
["Surcharge sanglante"] = {
390211,
},
["Des ténèbres jaillit la Lumière"] = {
390615,
},
["Rhapsodie"] = {
390622,
390636,
425500,
},
["Rétablissement béni"] = {
390771,
},
["Chœur de guérison"] = {
390885,
},
["Oraison"] = {
390947,
},
["Gestion de crise"] = {
390954,
},
["Échos prismatiques"] = {
390967,
},
["Prières du vertueux"] = {
390977,
},
["Pontife"] = {
390980,
390989,
},
["Tissage de lumière"] = {
390992,
390993,
},
["Prières revitalisantes"] = {
391208,
},
["Rénovation surpuissante"] = {
430538,
},
["Adulation"] = {
392939,
414407,
414408,
},
["Soins rapides améliorés"] = {
393870,
},
["Fragmentation titanesque"] = {
393907,
393908,
393910,
393912,
},
["Barrière défectueuse"] = {
393937,
},
["Démonstration territoriale"] = {
396001,
396003,
},
["Faveur d’Odyn"] = {
396908,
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
["Lumière de Tyr"] = {
399294,
},
["Garde-Vérité"] = {
399295,
406385,
406395,
},
["[DNT] - Unused Tyr Ability 5"] = {
399296,
},
["Creuser plus profond"] = {
400025,
},
["Anneau de force unifiée"] = {
400364,
},
["Exécution zélée"] = {
404271,
404277,
404301,
408659,
},
["Reflet de cristal"] = {
401211,
},
["Effet de disparition d’objet de jeu"] = {
402892,
469129,
470621,
},
["Cause vertueuse"] = {
402912,
402916,
},
["Pierre de magma déchaîné"] = {
404741,
},
["Pierre gangrenée instable"] = {
402934,
},
["Pierre pastel sombre"] = {
402955,
405257,
},
["Pierre de crépuscule prophétique"] = {
402959,
},
["Sursis du croisé"] = {
403042,
403044,
},
["Vague du jugement"] = {
403169,
},
["Drones d’expulsion"] = {
403201,
},
["Fumée chaotique"] = {
403321,
},
["Barrière de concentration"] = {
403441,
},
["Bénédiction sancteforge"] = {
403460,
403479,
406468,
407467,
},
["Jugement de justice"] = {
408383,
},
["Lame de justice améliorée"] = {
403745,
},
["Marteau et enclume"] = {
433717,
433718,
433722,
1271674,
},
["Marteaux bénis"] = {
404047,
404139,
404140,
},
["Arbitre divin"] = {
406975,
406983,
1306161,
1306162,
1306923,
1310461,
},
["Frappes de croisade"] = {
404542,
406833,
406834,
1226662,
1307499,
},
["Courroux de l’ordre"] = {
405020,
},
["Juge, juré et bourreau"] = {
1253174,
},
["Lumière profonde"] = {
405757,
},
["Piété du gardien des Titans"] = {
405761,
},
["Puissance des Titans"] = {
406120,
},
["Auxiliaire divin"] = {
408386,
},
["Orbe purificateur"] = {
406641,
406642,
406643,
406644,
},
["Taillade du templier"] = {
406647,
447142,
},
["Balayage du templier"] = {
406661,
},
["Éradication d’adversaire"] = {
406671,
457048,
},
["Éradication imminente"] = {
406690,
},
["Ombre fracturée"] = {
1244302,
1244303,
},
["Targe d’impact de l’ombre"] = {
410228,
},
["Foi absolue"] = {
410183,
},
["Infusion sacrée"] = {
414214,
},
["Barrière radieuse"] = {
1248847,
1248865,
1249595,
1261023,
},
["Mannequin de canard géant"] = {
410269,
},
["Bravoure"] = {
432919,
},
["Force de Tyr"] = {
411353,
411371,
},
["Sphère purificatrice"] = {
412090,
412093,
412095,
},
["Terradiance aveuglante"] = {
412368,
},
["Lien de lumière"] = {
412747,
},
["Radiance antique"] = {
413023,
},
["Sables déphasés"] = {
413444,
},
["Sentence de la Lumière"] = {
414073,
},
["Jugement juste"] = {
414113,
},
["Lumière intarissable"] = {
414133,
461499,
},
["Radiance scintillante"] = {
1241866,
},
["Aube"] = {
414170,
},
["Main de la divinité"] = {
414273,
1242008,
},
["Droiture rayonnante"] = {
414444,
414445,
414448,
},
["S’équiper d’une championne en vrai-argent"] = {
414669,
414670,
},
["Bénédiction des rois éternels"] = {
414873,
},
["Toucher de fragment de Val’anyr"] = {
414875,
414912,
},
["Frappe royale"] = {
414955,
},
["Bénédiction de sancteforge"] = {
416871,
},
["Tourbillon humide"] = {
417314,
},
["Vindicte de Sancteforge"] = {
417747,
},
["Fascination"] = {
417855,
},
["Frappe imprégnée d’ordre"] = {
417926,
417936,
},
["Pierre de Tyr résonnante"] = {
417957,
417960,
417961,
417967,
418080,
},
["Purge des intrus"] = {
417955,
418010,
},
["Miroir des lendemains fracturés"] = {
418076,
},
["Enchaîneur gangrené"] = {
418257,
},
["Emprise du Vide"] = {
1250055,
},
["Bond du chaos"] = {
418553,
},
["Mot de pouvoir : Mrglflurg"] = {
419150,
},
["Battement gangrené"] = {
419241,
},
["Lumière du lion"] = {
419268,
},
["Pénitence ultime"] = {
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
["Colère de la Légion"] = {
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
["Rempart du désordre"] = {
419337,
419338,
},
["Domaine infini"] = {
419423,
},
["Gourde"] = {
419830,
},
["Fragments d’étoile"] = {
1240204,
},
["Lueur de bougie"] = {
424721,
435270,
},
["Rafale de glands"] = {
420377,
420382,
420446,
},
["Bouclier parfait"] = {
420579,
459279,
},
["Relique d’Uldum"] = {
449326,
462761,
464467,
},
["Barrière miraculeuse"] = {
421557,
421676,
},
["Répit de la Lune"] = {
422371,
424424,
},
["Colère vindicative"] = {
422969,
},
["Bouclier de fustigateur"] = {
423015,
444731,
444732,
446649,
},
["Détonation de fustigateur"] = {
423018,
423019,
},
["Marteau de pureté"] = {
423062,
423076,
423121,
446598,
458280,
},
["Réverbération sacrée"] = {
423377,
423379,
},
["Révérence sacrée"] = {
423510,
427810,
},
["Échos du courroux"] = {
423590,
},
["Consecrating Light [DNT]"] = {
424332,
},
["Sanction courroucée"] = {
424590,
},
["Bougie enchantée"] = {
424956,
438363,
},
["Clair de lune"] = {
425004,
425006,
},
["Répit de Velen"] = {
425049,
1240363,
},
["La Flamme sacrée"] = {
425544,
},
["Collecte de cire"] = {
425577,
},
["Rêve endormi"] = {
426388,
},
["Sceau de furie de la Lumière"] = {
427596,
427597,
},
["Défibrillateur d’expédition"] = {
428256,
},
["Prémonition de perspicacité"] = {
428933,
438734,
},
["Prémonition de soulagement"] = {
428934,
438854,
443526,
459971,
},
["Accablement"] = {
429099,
451896,
},
["Flamme de bougie"] = {
431203,
},
["Purification zélée"] = {
430247,
430248,
430250,
430267,
430272,
430548,
},
["Breuvage de révélations choquantes"] = {
431438,
},
["Marteau empyréen"] = {
431398,
431625,
},
["Luminosité"] = {
431402,
},
["Grâce solaire"] = {
431404,
},
["Volonté de l’aube"] = {
431406,
431462,
431752,
456779,
},
["Radiance rémanente"] = {
431407,
},
["Incandescence solaire"] = {
431413,
431414,
431415,
},
["Avatar solaire"] = {
431425,
431907,
431910,
431911,
431939,
463073,
463074,
463075,
},
["Soleil éternel"] = {
431452,
},
["Rayons resplendissants"] = {
431480,
431481,
},
["Étoile du matin"] = {
431482,
431539,
431568,
},
["Fil du destin"] = {
443515,
443519,
},
["Croisade sacro-sainte"] = {
461867,
461885,
},
["Soins du falotier"] = {
431953,
},
["Guérison brûle-bougie"] = {
432037,
},
["Courroux infini"] = {
452244,
},
["Solidarité"] = {
432802,
},
["Mise en garde"] = {
432804,
},
["Résolution partagée"] = {
432821,
},
["Mépris du mal"] = {
432834,
},
["Fente phasique"] = {
432969,
},
["Charge incessante"] = {
442221,
442264,
},
["Bénédiction de la forge"] = {
433011,
434132,
},
["Assurance bénie"] = {
433015,
433019,
},
["Erreur de mélange"] = {
433063,
},
["Conseil divin"] = {
433106,
433807,
433808,
460822,
1228455,
1310389,
},
["Rite de sanctification"] = {
433568,
},
["Rite de supplication"] = {
433583,
433682,
},
["Égide de Forgefer"] = {
433720,
463154,
},
["Excoriation"] = {
433896,
439632,
},
["Volonté du prophète"] = {
433905,
},
["Raid éveillé"] = {
434417,
},
["Bénédiction de la Flamme sacrée"] = {
435088,
435093,
},
["Expulsion de lumière"] = {
435156,
},
["Lumière cristallisée"] = {
435269,
},
["Lentille de focalisation élémentaire"] = {
461185,
},
["Bonus de lumière"] = {
436305,
455669,
},
["Heurtoir de lumière"] = {
436316,
},
["Présence masquée"] = {
436366,
},
["Gemmes inertes"] = {
436875,
},
["Émeraude renforcée"] = {
436878,
},
["Onyx renforcé"] = {
436879,
},
["Rubis renforcé"] = {
436880,
},
["Saphir renforcé"] = {
436881,
},
["Atomisation"] = {
1225445,
},
["Renforcement de porteur"] = {
438253,
440978,
},
["Prémonition de piété"] = {
438733,
},
["Prémonition de clairvoyance"] = {
438855,
440725,
},
["Idole touchée par la Lumière"] = {
439329,
458966,
458969,
458972,
},
["Barrage de feu-sacré"] = {
439554,
1312162,
1312202,
},
["Aurore"] = {
439760,
},
["Sauver la mise"] = {
458650,
},
["Tir de canot"] = {
440819,
},
["Frénésie vertueuse"] = {
441197,
},
["Martyr sacré"] = {
441207,
441208,
},
["Forme parfaite"] = {
453917,
},
["Manche d’arme bénie"] = {
447005,
},
["Chute entoilée"] = {
441715,
},
["Toile réactive"] = {
442232,
},
["Fils de protection"] = {
442489,
},
["Emblème terrestre estimé"] = {
443238,
},
["Sceau de concordance algari"] = {
452318,
},
["Glas de Mereldar"] = {
443539,
},
["Impact réparateur"] = {
443628,
},
["Impact protégé"] = {
443629,
},
["Braise unificatrice"] = {
447303,
},
["Étincelle de Beledar"] = {
446224,
446234,
},
["Air purifié"] = {
443860,
},
["Brigade sainte"] = {
443962,
450909,
},
["Aviver la flamme"] = {
444609,
444610,
444611,
444612,
460838,
460871,
460872,
},
["Lumière purificatrice renforcée"] = {
444617,
444618,
},
["Gardien du salut"] = {
444622,
444628,
444693,
},
["Courroux du templier"] = {
444728,
},
["Bénédiction de la flamme"] = {
444912,
444914,
},
["Autorité de puissance radieuse"] = {
448730,
448744,
},
["Autorité de la résolution ardente"] = {
449209,
},
["Dirigeable des archéologues"] = {
455563,
},
["Influence de Beledar"] = {
452526,
},
["Bûcher sacrificiel"] = {
1218149,
},
["Étincelle flamboyante de Beledar"] = {
446402,
},
["Flamme sacrificielle"] = {
446403,
},
["Bûcher déchaîné"] = {
446525,
},
["Mot sacré"] = {
447246,
},
["Aura radieuse"] = {
447250,
},
["Rétribution de la forge"] = {
447258,
},
["Cauchemar fatal"] = {
462435,
},
["Don de Lumière"] = {
448086,
448087,
},
["Sublimation"] = {
463003,
},
["Glas sacré"] = {
448791,
1246749,
},
["[DNT]Braunpyke Resurrection"] = {
448808,
},
["Acte de foi"] = {
449003,
},
["Protection du garde-tempête"] = {
449724,
},
["Halo divin"] = {
449806,
},
["Compression énergétique"] = {
449874,
},
["Conviction radieuse"] = {
450179,
},
["Pas sanctifiés"] = {
455214,
},
["Résilience intérieure"] = {
450706,
},
["Gardien de dévotion"] = {
450719,
},
["Ire de la dévotion"] = {
450721,
},
["Trait entropique"] = {
1254928,
},
["Lumière détonante"] = {
450923,
450926,
450928,
},
["Ruée du Vide"] = {
1272422,
1272778,
},
["Afflux démoniaque"] = {
452416,
452435,
452489,
1245496,
},
["Source lumineuse"] = {
451592,
451597,
},
["Flamme rayonnante"] = {
451763,
451764,
},
["Grâce de Beledar"] = {
451929,
451930,
451931,
},
["Fragment de lumière"] = {
451999,
452001,
454051,
454299,
},
["Escrime bénie"] = {
452309,
},
["Jaillissement de Lumière"] = {
452339,
452340,
},
["Élève de la souffrance"] = {
453236,
},
["Pièce prédestinée (pile)"] = {
452538,
452917,
},
["Pièce prédestinée"] = {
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
["Coup radieux"] = {
452764,
},
["Pièce prédestinée (face)"] = {
452923,
456479,
},
["Souvenir de mort trompée"] = {
453490,
453492,
},
["Mot de suprématie"] = {
453726,
},
["Altération surdéveloppée"] = {
453729,
},
["Châtiment de feu-sacré"] = {
453763,
},
["Nova de feu-sacré"] = {
453766,
},
["Puissance manifestée"] = {
453783,
},
["Béliérithe d’ordonnateur terrestre"] = {
453785,
},
["Afflux surpuissants"] = {
453799,
},
["Cycle d’énergie"] = {
453828,
},
["Infusion concentrée"] = {
453844,
},
["Énergie résonante"] = {
453845,
453846,
},
["Cris incessants"] = {
453918,
453936,
453943,
},
["Puissance soutenue"] = {
454001,
454002,
},
["Charme des flammes"] = {
454354,
454356,
},
["Vengeance vivace"] = {
455163,
},
["Don de flamme pure"] = {
455429,
},
["Jusqu’à annulation des dégâts sur la durée"] = {
455320,
},
["Insigne éclatant d’Arathor"] = {
455433,
455434,
},
["Torrent résonnant"] = {
455879,
455883,
},
["Frappe d’azérite"] = {
455893,
},
["Tripotée de balles"] = {
456627,
},
["Déchirure cosmique"] = {
1231097,
},
["Réprimandes incendiaires"] = {
458804,
},
["Lumière stellaire maîtrisée"] = {
460531,
},
["Triomphe de la vérité"] = {
461529,
461546,
},
["Prière sombre"] = {
462663,
},
["Mot de pouvoir : Répit"] = {
464344,
},
["[DNT] Light"] = {
1286632,
},
["Protection du garde du corps"] = {
465310,
},
["Grenade aveuglante"] = {
465375,
},
["[DNT] Ground Pick Up"] = {
465670,
465678,
},
["Cachet de brise-sort"] = {
467248,
},
["Destruction de masse"] = {
1249433,
},
["Frappe vertueuse"] = {
467717,
},
["Canonisation"] = {
467759,
467761,
},
["Vigueur vertueuse"] = {
467771,
},
["Traque pieuse"] = {
467780,
1224540,
},
["Charge pénitente"] = {
467890,
},
["Tempête purificatrice"] = {
468546,
},
["Frappe de Souillefer"] = {
468569,
},
["Désastre programmé"] = {
468820,
470484,
},
["[DNT] Cone Slash"] = {
468583,
},
["Force cristalline"] = {
468745,
},
["Effet périodique de disparition d’objet de jeu"] = {
469130,
470622,
},
["La loi du talion"] = {
469311,
},
["Brasier purificateur"] = {
469318,
469572,
},
["Une récompense appropriée"] = {
469413,
},
["Porte-Lumière"] = {
469421,
},
["Entaille vertueuse"] = {
469564,
469568,
},
["Trempé au combat"] = {
469703,
469704,
469814,
469822,
},
["Feu d’affinage"] = {
469882,
469883,
},
["Réprimandes autoritaires"] = {
469886,
},
["Grâce rémanente"] = {
469948,
},
["Frappe pure"] = {
470116,
},
["Grâce déchue"] = {
470137,
470138,
},
["Infusion radieuse"] = {
470605,
470606,
470607,
470623,
},
["Brûlure radieuse"] = {
470608,
},
["Métamorphose du Vide"] = {
473671,
1217607,
},
["Évangélisme"] = {
472433,
},
["Assaut amplifié"] = {
473335,
},
["Lance du Vide"] = {
473661,
},
["Aura de fanatisme"] = {
473815,
473820,
473824,
473827,
},
["Châtiment de zélote"] = {
473816,
473817,
473821,
473825,
},
["Unité de recyclage de noyau"] = {
1214741,
},
["Chargement de baliste"] = {
1254325,
},
["Divinité"] = {
1215241,
1216314,
},
["Sainteté éternelle"] = {
1215245,
},
["Lumière dispersive"] = {
1215266,
},
["Lance du Vide surpuissante"] = {
1217611,
},
["Trait de frénésie"] = {
1217634,
},
["Fracture du nexus"] = {
1226341,
},
["Brèche abyssale"] = {
1219078,
1219210,
},
["Lance flèche-lumineuse"] = {
1221705,
1221706,
},
["Tornade arc-en-ciel"] = {
1222133,
},
["Colère dévorante"] = {
1222232,
1226330,
1226539,
},
["Oubli envahissant"] = {
1223202,
1235045,
},
["Explosion radieuse"] = {
1223414,
1225621,
},
["Guérison radieuse"] = {
1223415,
},
["Porte-torche"] = {
1266113,
1266627,
},
["Invocations de la Lumière"] = {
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
["Jeter la torche"] = {
1223622,
},
["[DNT]Hammer of Justice"] = {
1223648,
},
["Éclat de soleil forcé"] = {
1223736,
},
["[DNT]Power Word: Shield"] = {
1223748,
},
["[DNT]Consecration"] = {
1223756,
1223757,
},
["Tome béni du monastère"] = {
1223887,
},
["Tome béni de zèle"] = {
1223898,
},
["Tome béni de croisade"] = {
1223901,
},
["Tome béni du clergé"] = {
1223903,
},
["Trait purificateur"] = {
1224018,
1241680,
1242130,
1251721,
},
["Lumière tournoyante"] = {
1224821,
},
["Grâce de Faol"] = {
1228382,
1284956,
1291029,
},
["Images fractales"] = {
1227760,
},
["Ordre : assiéger"] = {
1225016,
},
["Éclair purificateur"] = {
1225025,
},
["Choc galactique"] = {
1225331,
1234817,
1234896,
},
["[DNT] Empower Arator Visual"] = {
1225571,
},
["Monde crépusculaire"] = {
1249203,
1249213,
1249216,
1249217,
},
["Piques du crépuscule"] = {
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
["Suture"] = {
1225992,
1232549,
},
["Frappe de fléau stellaire"] = {
1226360,
1226449,
},
["Nova de fléau stellaire"] = {
1226042,
},
["Fanatisme de la Lumière"] = {
1226256,
},
["Mort tournoyante"] = {
1226587,
1226641,
},
["Cicatrice du Crépuscule"] = {
1226363,
},
["Orbite sombre"] = {
1226384,
},
["Image souveraine"] = {
1226404,
},
["Brisure stellaire"] = {
1226420,
},
["Égide résonnante"] = {
1226505,
},
["Renforcement maléfique"] = {
1226469,
},
["Summon Flying Mount [DNT]"] = {
1226818,
1285487,
1285492,
},
["Rejet du nexus"] = {
1226859,
},
["Collision d’étoiles"] = {
1226879,
},
["Bougie rassurante de Trotteuse"] = {
1226910,
1226914,
},
["Flambée abyssale"] = {
1226968,
},
["Courroux du Vide"] = {
1232838,
},
["Protection de la Flamme sacrée"] = {
1227124,
},
["Cataclysme astral"] = {
1227348,
},
["Poings du seigneur du Vide"] = {
1244609,
1244610,
},
["Entaille dévorante"] = {
1227685,
1239123,
1239127,
1239507,
1239519,
1239541,
},
["Oubli instable"] = {
1227767,
1229335,
},
["Fusionner l’aile du Vide"] = {
1227715,
1227897,
},
["Souffle dimensionnel"] = {
1228163,
1237068,
1228164,
1228196,
1228197,
1236872,
},
["Zap cosmique"] = {
1228167,
},
["Divination liquide"] = {
1228333,
1229230,
},
["Écharpe du feu solaire"] = {
1241522,
},
["Holy Fire Funeral Rites [DNT]"] = {
1229034,
},
["Égide endommagée"] = {
1230151,
},
["Écrasement cosmique"] = {
1230690,
1230691,
},
["Armes sacrées"] = {
1230810,
1230813,
},
["[DNT] Sacred Armament"] = {
1230894,
},
["Fission"] = {
1231194,
},
["Essaim du Vide"] = {
1272955,
1272957,
1273027,
},
["Lumière du Rédempteur"] = {
1231808,
},
["Absorb Test"] = {
1231870,
},
["Marque de la traque"] = {
1231992,
},
["Remixage temporel"] = {
1236723,
},
["Pilier de lumières"] = {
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
["Disque d’accrétion"] = {
1252456,
},
["Prisme néantin inflexible"] = {
1239674,
},
["Étreinte de Xe’ra"] = {
1233613,
1253136,
},
["Gravité écrasante"] = {
1234248,
},
["Inversion de la gravité"] = {
1234249,
},
["Cicatrices singulières"] = {
1242022,
},
["Toucher de malveillance"] = {
1242992,
},
["Sortilèges instables"] = {
1234774,
},
["Gueule cosmique"] = {
1234902,
},
["Regard dimensionnel"] = {
1234541,
},
["Antenne astrale"] = {
1239641,
},
["Célérité de sème-lumière"] = {
1235546,
},
["Effondrement du nexus"] = {
1234906,
},
["Fissuration dimensionnelle"] = {
1234907,
},
["Projection astrophysique"] = {
1237097,
1237098,
},
["Projecteur perfide"] = {
1235566,
1244444,
},
["Faisceau lumiflore"] = {
1235574,
},
["Trait de Lumière"] = {
1235616,
1238063,
1263697,
},
["Monde brisé"] = {
1237080,
},
["Lacis luméclat"] = {
1235752,
},
["Terre brûlée par la lumière"] = {
1235828,
},
["Bénédiction de Nalorakk"] = {
1236351,
},
["Souffle cosmique"] = {
1236548,
},
["Noyau chargé"] = {
1282269,
1282373,
1282375,
},
["Noyau épuisé"] = {
1236835,
1237766,
1259146,
1259147,
},
["Protection de l’aube"] = {
1237015,
1237017,
},
["Frénésie avide de lumière"] = {
1237075,
1263420,
},
["Poussée de fanatisme"] = {
1237158,
},
["Soif accablante"] = {
1237193,
},
["Surfloraison"] = {
1237210,
1265302,
},
["Explosion gamma"] = {
1237325,
},
["Bande dévorante"] = {
1259213,
1259216,
1259229,
},
["Protection de la palissade"] = {
1237611,
},
["Éjection de masse"] = {
1237694,
},
["Nova de poussière d’étoiles"] = {
1237695,
},
["Champ de débris"] = {
1237696,
},
["Colère entropique"] = {
1237700,
},
["Croisade pervertie"] = {
1237711,
1257606,
},
["[PH] Pitlord AoE"] = {
1237722,
},
["Pénitence de la palissade"] = {
1237736,
},
["Âme d’Adarus"] = {
1237767,
},
["Étreinte de l’âme brisée"] = {
1237859,
},
["Rayons lumegueule"] = {
1238368,
1238463,
},
["Période de fringale"] = {
1238495,
},
["Éclats de verre du Vide"] = {
1238693,
},
["Barrière de verre du Vide"] = {
1238697,
},
["Sculpte-âme"] = {
1238739,
},
["11.2 Delves - Ethereals - AI Behavior: Levitate (Hufton)"] = {
1238786,
},
["Frappe fractionnée"] = {
1238840,
},
["Arme mineure"] = {
1239091,
1239276,
1239282,
},
["Vous voulez ma hache ?"] = {
1239147,
},
["Protection frénétique"] = {
1239216,
},
["Tempête frénétique"] = {
1239224,
},
["Assaut cosmique"] = {
1239401,
1239494,
},
["Deuxième ration"] = {
1239537,
},
["Dévorer : Cachet de feu"] = {
1239540,
},
["Diagnostic rapide"] = {
1239608,
1246798,
},
["Vélocité visionnaire"] = {
1239609,
},
["Brûle-lumière de vortex"] = {
1239806,
},
["Lumignée"] = {
1239825,
},
["Rayons lumignés"] = {
1239919,
},
["Explosion déliée"] = {
1239967,
},
["Gloire ardente"] = {
1239970,
},
["Tempête de lames bénie"] = {
1240034,
},
["Chutes de lumière"] = {
1240152,
1260612,
},
["Soul Shear - NYI"] = {
1240192,
},
["Morsure de dévoration"] = {
1240201,
1241532,
1241534,
},
["Faveur de Toisevide"] = {
1240202,
1241922,
},
["Faisceau focalisé"] = {
1240203,
},
["Effet de disparition de la boule de neige"] = {
1241006,
},
["Plume de la Lumière"] = {
1241162,
1243559,
1270306,
},
["Rage de Lumière du Vide"] = {
1241267,
1241268,
},
["Braises de Belo’ren"] = {
1241282,
},
["Plongeon lumineux"] = {
1241291,
1241292,
1241293,
},
["Déflagration rayonnante"] = {
1241502,
},
["Appel du vertueux"] = {
1241511,
},
["Foi ardente"] = {
1241531,
},
["Glas des cieux"] = {
1241542,
},
["Bénédictions du Puits de soleil"] = {
1241653,
},
["Ornements en soie du feu solaire"] = {
1241632,
},
["Édit de Lumière du Vide"] = {
1241640,
1241678,
},
["Édit de la Lumière"] = {
1241646,
1261217,
},
["Barrière séraphique"] = {
1241714,
1241717,
},
["Griffe bénie par la Lumière"] = {
1241783,
1241799,
},
["Onde sacrée"] = {
1241838,
1241840,
},
["Forme de la Lumière"] = {
1241878,
1244536,
},
["Convergence de Lumière du Vide"] = {
1241932,
1242515,
1242517,
1261446,
},
["Immolation de l’âme"] = {
1242475,
},
["Penne de la Lumière"] = {
1241992,
1242093,
1242232,
1263430,
},
["Chancre de gardelumière"] = {
1242200,
1254046,
},
["Pennes imprégnées"] = {
1242260,
},
["Appel de la Légion : inquisiteur infernal"] = {
1242276,
},
["Portal: Voidstorm Muster Point [DNT]"] = {
1242359,
1285019,
},
["Appel de la Légion : écorcheuse infernale"] = {
1242368,
},
["Bond infernal"] = {
1242378,
1277094,
},
["Vol d’âme infernal"] = {
1242390,
},
["Appel de la Légion : geôlier infernal"] = {
1242391,
},
["Tranchant saturé de Vide"] = {
1242465,
1242466,
},
["Épouvantable"] = {
1242495,
},
["Catastrophique"] = {
1242496,
},
["Souffle luméclat"] = {
1242664,
},
["Sculpte-âme amélioré"] = {
1242763,
},
["Douce délivrance"] = {
1242768,
1244307,
},
["Incubation de flammes"] = {
1242792,
},
["Flammes de la Lumière"] = {
1242803,
},
["Cris d’un ciel oublié : An’xoth"] = {
1242875,
},
["Gravité abyssale"] = {
1242881,
},
["Cris d’un ciel oublié : An’zuq"] = {
1242895,
},
["Cris d’un ciel oublié : An’shuul"] = {
1242897,
},
["Implosion abyssale"] = {
1242901,
},
["Nova de l’âme"] = {
1242903,
},
["Gangrepointe"] = {
1242909,
1242997,
1250630,
},
["Bénédiction de l’aumônière"] = {
1242914,
1243075,
},
["Techniques interdites"] = {
1242917,
},
["Furie du Vide"] = {
1242956,
},
["Échos radieux"] = {
1242981,
},
["Griffes radieuses"] = {
1243131,
},
["Piqué de floraison"] = {
1243149,
},
["Fureteurs luméclats"] = {
1243258,
1243260,
1243261,
},
["Flamme infinie"] = {
1243320,
},
["Tourment de la Lumière"] = {
1243342,
1254235,
},
["LSH Test Heal Absorb"] = {
1243499,
},
["Espace brisé"] = {
1243693,
1243694,
},
["Fragment spatial"] = {
1243699,
},
["Antimatière"] = {
1243702,
1243704,
},
["Fléchette de Lumière"] = {
1243733,
},
["Rupture de Lumière du Vide"] = {
1243866,
},
["Bris radieux"] = {
1243963,
1243967,
},
["Fissure radieuse"] = {
1243987,
},
["Fissure aveuglante"] = {
1243988,
},
["Tazavesh, le marché dissimulé (mode difficile)"] = {
1244018,
},
["Braises perpétuelles"] = {
1244019,
},
["Braises sempiternelles"] = {
1244022,
},
["Soleil incendiaire"] = {
1244070,
},
["Épuration du Vide"] = {
1244220,
},
["Lame de dévoration"] = {
1244222,
},
["Sombre ultimatum"] = {
1244229,
},
["Tourment continu"] = {
1244235,
1244237,
1277769,
},
["Fosse de la voracité"] = {
1244262,
1244263,
},
["Brûlures éternelles"] = {
1244344,
},
["Brûlure lumineuse"] = {
1244345,
1244348,
},
["Carreau de baliste"] = {
1254318,
1254320,
1254322,
},
["Complainte de la Mort"] = {
1244412,
1249615,
1249618,
1249620,
1249663,
},
["Ombre-Garde, avec moi !"] = {
1244448,
},
["Lumière de floraison"] = {
1244628,
},
["Fureteuses radieuses"] = {
1244660,
},
["Fanal de sauvetage"] = {
1244878,
1244893,
1245367,
1245368,
1245369,
1270083,
1270102,
1280173,
},
["Gangrœil persistant"] = {
1245122,
1245166,
1246915,
},
["Justification glorieuse"] = {
1245332,
1245339,
1245353,
},
["Vision sanctifiée"] = {
1245354,
},
["Abattage sélectif"] = {
1245453,
1245455,
},
["Glas de la Faucheuse"] = {
1245470,
},
["Croisade valeureuse"] = {
1245979,
1246042,
1246142,
},
["Braise de la Lumière"] = {
1246008,
},
["Réprimande de la Lumière"] = {
1246121,
},
["Aura de guérison"] = {
1246184,
1246221,
},
["Autorité empyréenne"] = {
1246481,
},
["Sérénité ultime"] = {
1246517,
1250548,
1250581,
},
["Âme impulsive"] = {
1246555,
},
["Immolation spontanée"] = {
1246556,
},
["Étreinte de la faux"] = {
1246558,
},
["Éternel devoir"] = {
1246562,
},
["Éruption lumineuse"] = {
1246729,
},
["Rayon de Lumière concentrée"] = {
1246751,
},
["Autorité verdoyante"] = {
1255371,
1255372,
1280661,
},
["Lumisève"] = {
1246753,
},
["Hammer of Justice [DNT]"] = {
1246667,
},
["Ronces florissantes"] = {
1246849,
1246852,
},
["Essence du luméclat"] = {
1247160,
},
["Brume radieuse"] = {
1246910,
},
["Bile de floraison"] = {
1246952,
1246953,
1260800,
1260801,
1285838,
1285883,
},
["Explosion fluorescente"] = {
1247039,
},
["Puissance du luméclat"] = {
1247052,
},
["Puits spirituel"] = {
1247178,
},
["Griffe fractale"] = {
1247212,
1247213,
},
["Xylem suintant"] = {
1247377,
1247644,
},
["Rayon luméclat"] = {
1247513,
1260803,
1285894,
},
["Glouton d’âmes"] = {
1247534,
},
["Jaillissement luméclat"] = {
1247536,
},
["Instinct démoniaque"] = {
1247538,
},
["Salve d’épines de floraison"] = {
1247641,
1260790,
},
["Tir lumsporeux"] = {
1247669,
},
["Fleur d’épines"] = {
1247685,
},
["Folie luminescente"] = {
1247981,
},
["Flambée de cicatrice de la lumière"] = {
1247975,
1264429,
1265960,
1265984,
1271433,
},
["[DNT] Lightbloom Beam"] = {
1248020,
},
["Aura de paix"] = {
1248451,
1248452,
1250812,
},
["Surcharge stellaire"] = {
1248479,
},
["Fragment de Lumière"] = {
1248740,
},
["Fragments de Lumière"] = {
1248743,
},
["Édit du sanctum"] = {
1265780,
},
["Mandat de mort sacrée"] = {
1261341,
},
["Morsure de floraison"] = {
1248950,
},
["Épanouissement floral"] = {
1248982,
1260797,
},
["Espoir retrouvé"] = {
1249220,
},
["Culpabilité"] = {
1316458,
1316459,
1316460,
},
["Nova d’éclat stellaire"] = {
1249454,
},
["Éclat stellaire"] = {
1249456,
1254385,
},
["Mots inspirants"] = {
1250562,
},
["Toucher angélique"] = {
1250565,
},
["Murmures de l’âme crépusculaire"] = {
1263445,
},
["Supplique radieuse"] = {
1250684,
},
["Aura d’acuité"] = {
1250745,
1250746,
},
["Le sombre archange"] = {
1250898,
1251080,
1251331,
1251343,
1263266,
1276051,
1276052,
},
["Jugement du redressement de torts"] = {
1251045,
1251046,
1251049,
1251427,
},
["Résine chancreuse"] = {
1251345,
},
["Prisme de préservation"] = {
1251386,
1266508,
},
["Matrice de préservation"] = {
1251388,
1251389,
1294321,
},
["Illumination radieuse"] = {
1251613,
},
["Cristal de la pénombre"] = {
1251653,
1251654,
1251655,
},
["Fracture cosmique"] = {
1251789,
1251807,
},
["Jugement du vertueux"] = {
1251840,
},
["Vol des Val’kyrs"] = {
1252192,
1252516,
},
["Élu d’Odyn"] = {
1252193,
},
["Ordres empyréens"] = {
1252198,
},
["Entrée en combat"] = {
1252685,
1252686,
1252687,
1252688,
},
["Émetteur cosmique illégal"] = {
1252705,
1252710,
},
["Passage empreint de Lumière"] = {
1252764,
1252808,
1252810,
1252838,
},
["Cristal de l’aube"] = {
1253022,
1253050,
1266624,
1266628,
1266732,
1285070,
1288058,
},
["Rutilance"] = {
1253031,
1254398,
},
["[DNT] Impact Visual"] = {
1326582,
},
["Barrière d’aubastres"] = {
1253103,
1253104,
1253770,
1253771,
1262751,
},
["Ordre de saint châtiment"] = {
1260076,
1260079,
},
["Heurt vorpal"] = {
1281756,
},
["Précurseur du Vide"] = {
1253304,
1256301,
1256302,
1256322,
},
["Fleuret rayonnant"] = {
1266012,
},
["Ascension météorique"] = {
1253377,
},
["Chemin de l’oubli"] = {
1253399,
},
["État de la matière"] = {
1253402,
},
["Échos célestes"] = {
1253415,
1256312,
},
["Maîtrise des ténèbres"] = {
1253590,
1253591,
1253827,
},
["Occultation subite"] = {
1253668,
},
["Focalisation surnaturelle"] = {
1253817,
},
["Dispersion brillante"] = {
1253864,
1255503,
1282790,
},
["Floraison cadavérique"] = {
1253850,
},
["Lance des cieux"] = {
1253878,
1263970,
1266620,
1267049,
1286577,
},
["Glaives des cieux"] = {
1253915,
1253984,
1254076,
1254077,
},
["Larmes de L’ura"] = {
1254250,
1254257,
1254258,
1254259,
1254262,
},
["Rasement de la Cicatrice du Vide"] = {
1254561,
1254769,
},
["Marée noire"] = {
1254635,
1263253,
1263255,
1263256,
1285719,
1287074,
},
["Puits tonitruant"] = {
1254642,
1254644,
},
["Nova dévorante"] = {
1254856,
},
["Balafre radieuse"] = {
1255310,
1257746,
1277597,
},
["Marteau zélé"] = {
1255452,
},
["Justice imminente"] = {
1255466,
1255469,
},
["Image vacillante"] = {
1255533,
1255550,
1269222,
1271951,
},
["Tempête du croisé"] = {
1255567,
},
["Expérience d’alchimie estudiantine"] = {
1255598,
},
["Aurore radieuse"] = {
1255627,
},
["Radiance ardente"] = {
1255738,
1255739,
1258599,
1258603,
1258606,
1273073,
1276639,
},
["Héliolite rayonnante"] = {
1255947,
},
["Étreinte ultime"] = {
1256294,
1256309,
},
["Accélération de masse"] = {
1256295,
},
["Météore précurseur du Vide"] = {
1256304,
1256305,
},
["Destructeur de monde"] = {
1256353,
1256618,
1256619,
},
["Carreau béni par la Lumière"] = {
1256559,
},
["Radiance du vertueux"] = {
1257064,
},
["Granule radieux"] = {
1257320,
1257323,
1257325,
},
["Radiance éblouissante"] = {
1257367,
1257618,
},
["Ruse divine"] = {
1257613,
},
["Fragment scintillant"] = {
1257714,
1257718,
1257725,
1257731,
1257735,
1257794,
1257825,
},
["Éruption d’éclat"] = {
1257737,
},
["Litanie de courroux lumaveuglé"] = {
1263727,
},
["Flambeau de courroux lumaveuglé"] = {
1263725,
},
["Fusée irradiante"] = {
1258423,
1258424,
1258425,
1258427,
},
["Braise irradiante"] = {
1258426,
},
["Pilier de Lumière"] = {
1258597,
1273074,
},
["[DNT]Light Infused"] = {
1258664,
},
["Torrent de châtiment"] = {
1258853,
},
["Zap de Zed !"] = {
1259087,
},
["Trait dévorant"] = {
1259218,
},
["Injection cosmique"] = {
1259291,
},
["Zone céleste"] = {
1259328,
},
["Sillage du prédateur"] = {
1259431,
},
["Isolement"] = {
1259440,
},
["Ombre du requiem empyréen"] = {
1264325,
1268775,
},
["Concentration sinistre"] = {
1260008,
},
["Édit de garde"] = {
1260763,
1260826,
1260832,
},
["Extinction de la Lumière"] = {
1284699,
},
["Plongeon bourrasque"] = {
1261345,
1261346,
},
["Armure d’âmes"] = {
1261414,
},
["Volée de luméclat"] = {
1261419,
},
["[DNT] RP Approach - Clone Attack"] = {
1261471,
},
["Règne du déchu"] = {
1261460,
},
["Justice de la Lumière"] = {
1309766,
1309782,
},
["Mort sacrée"] = {
1261555,
},
["Tithe"] = {
1333146,
},
["Dans l’ombre de l’éclipse"] = {
1262055,
},
["Impact sacré"] = {
1289366,
},
["Constellation sombre"] = {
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
["Salve luméclat"] = {
1262709,
},
["Écho de la Lumière éruptif"] = {
1262736,
},
["Trépas séveux"] = {
1263121,
},
["L’ura"] = {
1263421,
1263426,
1263428,
1263431,
1263433,
1263434,
1275540,
},
["Infusion d’âme crépusculaire"] = {
1263446,
},
["Jaillissement floral"] = {
1263628,
1271385,
},
["Marcher dans la Lumière"] = {
1263782,
},
["Écho sacré"] = {
1263785,
1266724,
},
["Éclat infini"] = {
1263787,
},
["Ruée lumineuse"] = {
1263803,
1263805,
},
["Naissance solaire"] = {
1263920,
1264050,
},
["Dernière lumière"] = {
1305425,
1305427,
1311977,
},
["Coquille éternelle"] = {
1264144,
},
["Bombing Run Complete: Vehicle Exit [DNT]"] = {
1264312,
},
["Éclat de luciférine"] = {
1264354,
},
["Crescendo cosmique"] = {
1264948,
},
["Commandement radieux"] = {
1264966,
1264969,
},
["Pas éclair"] = {
1265008,
},
["Détonation aveuglante"] = {
1265317,
1265320,
},
["Épine fleurie"] = {
1265326,
},
["Bourbier désacralisé"] = {
1265329,
},
["Bourbier consacré"] = {
1265370,
},
["Éclat malveillant"] = {
1265511,
},
["Au grand jour"] = {
1265595,
},
["Entropie du Néant"] = {
1265941,
},
["Glaive des cieux"] = {
1266592,
},
["Explosion du Vide résonnante"] = {
1266333,
1266341,
},
["Texte sacré"] = {
1266394,
},
["Embrasement du texte"] = {
1266407,
},
["Déchirement miroir"] = {
1269218,
1269220,
1271956,
},
["Siphon de Lumière"] = {
1266808,
1266809,
1266810,
1266897,
},
["Implosion stellaire"] = {
1266898,
1266903,
},
["Cristaux de l’aube"] = {
1266945,
},
["Gloire de l’avant-garde"] = {
1267228,
1269142,
1269175,
},
["Trempe"] = {
1268828,
},
["Répulsion du bouclier de Vide"] = {
1268837,
},
["Hurlement cosmique"] = {
1268948,
},
["Regard diabolique"] = {
1269885,
1269886,
1269892,
},
["Emprise du cosmos"] = {
1270011,
},
["Consumation contrôlée"] = {
1270580,
1270582,
},
["Barrière déformée"] = {
1270697,
},
["Effondrement de convergence"] = {
1270887,
1270888,
},
["Impact brisétoile"] = {
1270921,
1283590,
},
["[DNT] Player Immune"] = {
1271018,
},
["Ciel lié par le Vide"] = {
1271041,
1271042,
1271043,
1271046,
1271052,
},
["Gavage de Vide"] = {
1271193,
1271197,
},
["Exposition du cœur"] = {
1271511,
},
["Fureur stellaire"] = {
1271663,
},
["Pluie entropique"] = {
1281957,
},
["Toucher sanctifié"] = {
1271945,
},
["Économie d’énergie"] = {
1272308,
},
["Explosion focalisée"] = {
1272320,
},
["Potentiel réalisé"] = {
1272326,
},
["Mots de sagesse"] = {
1272352,
},
["Clairvoyance prophétique"] = {
1272359,
},
["Vision révélatrice"] = {
1272363,
},
["Esprit zélé"] = {
1272380,
1272423,
1272425,
1276243,
1276476,
1276713,
1276719,
},
["Contemplation des abysses"] = {
1272416,
},
["Lames forgées d’âmes"] = {
1272432,
},
["Glas cosmique"] = {
1272479,
},
["Sainte ferveur"] = {
1272666,
},
["Frappes singulières"] = {
1272770,
},
["Ingestion améliorée"] = {
1272817,
},
["Esprit roussi"] = {
1272832,
},
["Lame ombreuse"] = {
1272842,
},
["Griffon des Malvoie"] = {
1272853,
},
["[dnt] Dispel Magic Visuals"] = {
1272938,
},
["12.0.0 [BEH] Holy Bolt Volley - IGC"] = {
1272992,
},
["Requiem mortel"] = {
1273158,
1273375,
1286915,
},
["Lien dimensionnel"] = {
1276062,
},
["Souffle de feu auroral"] = {
1276247,
1276373,
},
["Réintégration"] = {
1276276,
1276278,
1276369,
1276435,
1276440,
},
["Halo d’aube agitée"] = {
1276399,
1276427,
1276436,
1276468,
1276470,
},
["La dernière lumière"] = {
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
["Paradis et enfer"] = {
1276524,
1276525,
1276526,
1276527,
1287445,
},
["Consécration divine"] = {
1276981,
1276982,
1287730,
1287733,
1287734,
},
["Porter la bannière"] = {
1277040,
},
["Bannière rapiécée"] = {
1277041,
},
["Planter la bannière"] = {
1277100,
},
["Cellule de bannière choisie suivant la fonction"] = {
1277111,
},
["Invocation de cellule de bannière"] = {
1277113,
},
["Flèche écarlate de Benthar"] = {
1278765,
1287462,
},
["[DNT] Chloe Test 2"] = {
1278889,
},
["Carapace de grès"] = {
1279185,
1280163,
},
["Maîtrise du cosmos"] = {
1279247,
},
["Pharmakon fongique"] = {
1279443,
},
["Iris de l’oubli"] = {
1279463,
1280914,
1282016,
1282017,
1286407,
},
["Fragment stellaire"] = {
1279512,
1279581,
1281466,
1281473,
1282441,
1285510,
},
["Rune d’orbes touchés par le Vide"] = {
1279596,
1286716,
1286721,
},
["Rune d’auto-guérison"] = {
1287908,
},
["Rune de carapace corrompue par le Vide"] = {
1287955,
},
["Rune des échos"] = {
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
["Sombre débâcle"] = {
1281123,
1281131,
1281194,
},
["Criticité"] = {
1281178,
1281184,
1284702,
},
["Plongeon éclair"] = {
1281605,
},
["Châtiment caustique"] = {
1281657,
},
["Bassin abyssal"] = {
1282004,
1282006,
1282008,
},
["Le Puits de ténèbres"] = {
1282027,
1282028,
},
["Au cœur du Puits de ténèbres"] = {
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
["Regard d’Ula’tek"] = {
1282080,
},
["Explosion de floraison"] = {
1282162,
},
["Noyaux du Vide"] = {
1282246,
},
["Fission cosmique"] = {
1282249,
1282372,
1282390,
},
["Moisson de noyau"] = {
1282412,
1282423,
1282425,
1282428,
1284580,
},
["Éruption de Lumière"] = {
1282416,
},
["Dédain du gardien"] = {
1282750,
1282751,
},
["Détonation de la Lumière"] = {
1282868,
},
["Éclat de lumière fragmenté"] = {
1283379,
},
["Bloodsoaked FX"] = {
1284653,
},
["Prisme d’élimination"] = {
1284931,
},
["Matrice d’élimination"] = {
1284933,
},
["Symphonie macabre"] = {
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
["Punition divine"] = {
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
["Voile obscur"] = {
1285685,
},
["Minuit perpétuel"] = {
1285722,
1285723,
1287447,
},
["Courant meurtrier"] = {
1285827,
},
["Souvenirs d’Alleria"] = {
1286142,
1286143,
},
["Bénédiction vigoureuse"] = {
1286273,
},
["[DNT] March of Time"] = {
1286615,
1286616,
},
["[DNT] Void Torch"] = {
1286633,
},
["Pouvoir emprunté de la conteuse"] = {
1286661,
},
["Rune de persistance"] = {
1287663,
1287665,
},
["Afflux disjoint"] = {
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
["À pleines dents"] = {
1290110,
},
["[DNT] Domanaar Boss - Escape"] = {
1291073,
},
["Bouclier rayonnant"] = {
1294857,
},
["Boucliers du Vide"] = {
1293851,
},
["Entraves gravitationnelles"] = {
1293567,
},
["Attaches cosmiques"] = {
1294041,
},
["Quasar tournoyant"] = {
1294750,
1294751,
},
["Sable grouillant"] = {
1292992,
1292993,
},
["Vortex d’enlèvement"] = {
1293219,
1293220,
},
["Barrage dévorant"] = {
1293243,
},
["Émanation régénératrice"] = {
1293274,
1293280,
},
["Onde de choc galactique"] = {
1294951,
},
["Cri retentissant"] = {
1294861,
},
["Essence rétablie"] = {
1295134,
1295164,
},
["Bouclier collectif"] = {
1295136,
},
["Soulèvement galactique"] = {
1295460,
},
["Résidu galactique"] = {
1295465,
},
["Accélérant du Vide"] = {
1295475,
1295477,
},
["Frappe entravante"] = {
1295601,
},
["Bombardement nébuleux"] = {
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
["Brûlure de bois clair"] = {
1296735,
},
["Explosion de lumière incendiaire"] = {
1296876,
1296979,
},
["Flèche radieuse"] = {
1296960,
1300187,
},
["Domination de la matière noire"] = {
1299498,
},
["Mot de pouvoir : Bouclier (vision révélatrice)"] = {
1300008,
},
["Édit implacable"] = {
1300662,
},
["Salve de traits de Lumière"] = {
1301834,
},
["Radiance divine"] = {
1303188,
},
["Tortollan Eating Fish [DNT]"] = {
1304482,
},
["Pouvoir divin"] = {
1305230,
},
["Bannir les ténèbres"] = {
1305429,
},
["Vigueur renouvelée"] = {
1306118,
},
["Pouvoir divin : tempête"] = {
1306159,
},
["Foulée du Vide"] = {
1307163,
1307217,
},
["Annihilation de voile du Vide"] = {
1307283,
1307323,
},
["Assaut fervent"] = {
1307540,
1312373,
},
["Hymne de l’impérissable"] = {
1307441,
1307523,
1307524,
},
["Fragment de bouclier de la porte-lumière"] = {
1309526,
1309682,
},
["Lame-phénix luminescente"] = {
1310255,
1310258,
},
["Lumière de Jan’alai"] = {
1312018,
},
["Lames divines"] = {
1312377,
1312379,
1312382,
},
["Grâce du sacré"] = {
1313377,
1313427,
1313430,
},
["Aura d’autorité"] = {
1316391,
},
["Tempête du sacré"] = {
1316510,
1316512,
},
["Piétinement divin"] = {
1316821,
},
["Vague de conviction"] = {
1316822,
1316823,
1316824,
1316854,
},
["Prière courroucée"] = {
1317884,
},
["Chemin vertueux"] = {
1318019,
},
["Égide des Chevaliers de sang"] = {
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
["Rune de masse critique"] = {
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
