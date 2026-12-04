local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Toucher mortel"] = {
460365,
},
["Drain de mana"] = {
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
227545,
},
["Hâte"] = {
35776,
57060,
63150,
63152,
66045,
165822,
221519,
},
["Invisibilité"] = {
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
["Charge"] = {
148294,
148296,
},
["Métamorphose"] = {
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
162264,
173098,
187827,
189743,
200166,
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
223903,
226681,
231300,
242088,
247121,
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
["Chute lente"] = {
130,
141452,
170838,
219572,
329936,
1292651,
},
["Bouclier de feu"] = {
424319,
},
["Corruption"] = {
431470,
},
["Lenteur"] = {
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
["Provocation"] = {
263739,
},
["Délivrance de la malédiction"] = {
475,
15729,
30281,
340364,
},
["Dissipation de la magie"] = {
21076,
},
["Charme (Possession)"] = {
530,
},
["Jaillissement des Arcanes"] = {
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
234254,
250171,
252608,
303657,
303672,
},
["Disparition"] = {
24699,
39667,
44036,
},
["Invocation d’une gemme de mana"] = {
759,
},
["Récupération"] = {
28722,
28723,
28724,
},
["Résistance aux Arcanes"] = {
17175,
27540,
},
["Enchaînement"] = {
148321,
277471,
},
["Métamorphose : mouton"] = {
61816,
61839,
},
["Marque du chasseur"] = {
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
["Coup critique"] = {
165830,
165832,
},
["Explosion des Arcanes"] = {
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
233926,
262962,
277012,
303777,
414381,
},
["Intelligence des Arcanes"] = {
1459,
36880,
266499,
},
["Flux de l’incantateur"] = {
1463,
116267,
},
["Marque du chaos"] = {
1490,
},
["Fusée éclairante"] = {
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
["Hébétement"] = {
1257123,
1257755,
1262681,
1286125,
},
["Flammes infernales"] = {
134224,
134225,
},
["Transfert"] = {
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
["Forge"] = {
138869,
},
["Choc de flammes"] = {
284500,
},
["Contresort"] = {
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
["Tir"] = {
282674,
283260,
307744,
366406,
38094,
72392,
72403,
72404,
72651,
},
["Vitesse"] = {
23451,
23978,
132959,
225643,
240465,
296577,
1269662,
},
["Horion"] = {
277199,
362317,
},
["Flèches multiples"] = {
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
["Brûlure de mana"] = {
37176,
38883,
38884,
},
["Lancer"] = {
1264215,
},
["Délivrance de la corruption"] = {
2782,
440015,
},
["Frénésie"] = {
3019,
72737,
74853,
96800,
197550,
1217650,
1217656,
},
["Hurlement furieux"] = {
186332,
311810,
},
["Lier"] = {
37480,
38900,
1226697,
1231156,
},
["Téléportation : Hurlevent"] = {
3561,
258310,
453340,
1289676,
},
["Téléportation : Forgefer"] = {
3562,
},
["Téléportation : Fossoyeuse"] = {
3563,
},
["Téléportation : Darnassus"] = {
3565,
},
["Téléportation : les Pitons-du-Tonnerre"] = {
3566,
},
["Téléportation : Orgrimmar"] = {
3567,
259106,
293017,
453339,
1242025,
1289678,
},
["Téléportation : Dalaran"] = {
221725,
251162,
},
["Regard de cristal"] = {
3635,
},
["Léthargie cristalline"] = {
3636,
},
["Invocation d'un esprit d'antan"] = {
3652,
},
["Rayon discombobulateur"] = {
84767,
},
["Détonation"] = {
177070,
364330,
366014,
366566,
},
["Téléportation"] = {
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
["Éclair de cristal"] = {
5106,
268788,
},
["Trait de choc"] = {
17174,
22914,
27634,
97154,
125909,
193822,
195521,
203105,
},
["Explosion"] = {
29870,
29876,
128848,
200201,
219690,
221864,
233015,
254242,
326397,
331418,
360176,
360177,
360528,
363723,
366267,
1248453,
},
["Projectiles des Arcanes"] = {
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
},
["Colère"] = {
146202,
},
["Sauvagerie"] = {
167432,
},
["Œil d'aigle"] = {
6197,
},
["Explosion de flammes"] = {
1223718,
},
["Festin de mana"] = {
1231360,
1242628,
},
["Coup de tonnerre"] = {
316490,
},
["Lancer de hache"] = {
1214647,
1214663,
},
["Rayon polymorphique"] = {
6965,
},
["Piétinement gangrené"] = {
417640,
},
["Perce-faille"] = {
23577,
23578,
106600,
106624,
},
["Rapetisser"] = {
225047,
},
["Siphon d’âme"] = {
1236354,
1269143,
},
["Recombobuler"] = {
27677,
44274,
},
["Détérioration"] = {
145999,
1226272,
},
["Éclair de Vide"] = {
277576,
1228330,
1251883,
1253748,
1260196,
1307151,
},
["Emprise"] = {
242812,
242813,
},
["Exploser"] = {
36719,
36722,
38830,
38831,
133017,
},
["Nage rapide"] = {
40571,
1284614,
},
["Revigorer"] = {
357284,
},
["Armure"] = {
132960,
138852,
138861,
348130,
353220,
},
["Polyvalence"] = {
165833,
},
["Heurt de bouclier"] = {
1283901,
1283905,
},
["Saccager"] = {
139552,
},
["Verrouillage de la cible"] = {
49891,
},
["Blizzard"] = {
263871,
263881,
},
["Agrandir"] = {
24109,
},
["Souffle foudroyant"] = {
62053,
},
["Changement de phase"] = {
236688,
236689,
241067,
241068,
1256245,
1270677,
},
["Invocation de nourriture"] = {
173109,
},
["Souffle de flammes"] = {
431856,
},
["Éclat lunaire"] = {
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
["Aura de vindicte"] = {
342229,
},
["Création d’une faille"] = {
47743,
},
["Bouclier"] = {
217727,
},
["Dynamiser"] = {
394082,
},
["Bulle arcanique"] = {
9438,
79234,
397039,
},
["Lire le parchemin"] = {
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
["Radiation"] = {
195032,
},
["Autodestruction"] = {
186195,
367201,
},
["Renvoi"] = {
243835,
243843,
290025,
389713,
389714,
},
["Renvoi de sort"] = {
36096,
224740,
},
["Portail : Hurlevent"] = {
10059,
121857,
123071,
245992,
1282339,
},
["Tempête de sable"] = {
75491,
},
["Implosion"] = {
1242044,
},
["Pacifier"] = {
10730,
},
["Choc spirituel"] = {
41426,
},
["Déflagration des Arcanes"] = {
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
},
["Flammes du chaos"] = {
39055,
},
["Uppercut"] = {
277574,
},
["Résistance"] = {
1249542,
},
["Portail : Forgefer"] = {
11416,
121851,
},
["Portail : Orgrimmar"] = {
11417,
121852,
123073,
247057,
259512,
},
["Portail : Fossoyeuse"] = {
11418,
121862,
},
["Portail : Darnassus"] = {
11419,
121849,
135109,
282530,
305090,
},
["Portail : les Pitons-du-Tonnerre"] = {
11420,
121859,
},
["Maléfice"] = {
192111,
},
["Fixer"] = {
143682,
157763,
186574,
275270,
},
["Pouvoir des Arcanes"] = {
12042,
88009,
233924,
},
["Evocation"] = {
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
243070,
275006,
},
["Fragilité"] = {
1241946,
1254762,
},
["Armure de givre"] = {
183111,
},
["Suppression"] = {
35892,
140179,
225038,
225040,
225045,
353835,
360332,
1214092,
},
["Illumination"] = {
35095,
453445,
},
["Drain de vie"] = {
1214949,
},
["Fracasser"] = {
179359,
223076,
},
["Croissance"] = {
16711,
24244,
54244,
225043,
},
["Réflexion du Feu et des Arcanes"] = {
13022,
},
["Poussée d'adrénaline"] = {
28753,
},
["Éclair des Arcanes"] = {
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
},
["La princesse invoque le portail"] = {
13912,
},
["Destin scellé"] = {
225845,
225846,
},
["Disjonction"] = {
207833,
},
["Empathie"] = {
225678,
370840,
},
["Lumière incendiaire"] = {
63018,
63023,
65120,
65121,
},
["Cristal d'explosion"] = {
36179,
},
["Fouet mental"] = {
262794,
277521,
1215916,
},
["Aura d’immolation"] = {
1225155,
},
["Invocation"] = {
22995,
134634,
221219,
221220,
},
["Charge de bouclier"] = {
177608,
},
["Feu lunaire"] = {
15788,
},
["Invocation d’un vétéran fer-noir"] = {
15792,
169151,
},
["Invocation d’un tisseur d’effroi fer-noir"] = {
15794,
169088,
169089,
},
["Salve d’éclairs des arcanes"] = {
15979,
1258543,
},
["Attaque Nefarius 000"] = {
16070,
},
["Cristalliser"] = {
16104,
},
["Chaos chromatique"] = {
16337,
},
["Invisibilité supérieure"] = {
16380,
32811,
34426,
41253,
110959,
110960,
},
["Éclair des Arcanes chargé"] = {
16570,
},
["Malédiction de Shahram"] = {
16597,
},
["Volonté de Shahram"] = {
16598,
},
["Bénédiction de Shahram"] = {
16599,
},
["Puissance de Shahram"] = {
16600,
},
["Poing de Shahram"] = {
16601,
},
["Shahram"] = {
16602,
16604,
16606,
179172,
},
["Bière spéciale"] = {
16712,
},
["Fantomatique"] = {
16713,
272716,
1238099,
},
["Téléportation de masse"] = {
1217119,
},
["Dévorer la magie"] = {
17012,
83006,
204885,
205124,
},
["Décomposition"] = {
1284531,
1284638,
},
["Puissance arcanique"] = {
31037,
36749,
},
["Invocation d'une âme en peine illusoire"] = {
17231,
},
["Tir de canon"] = {
283215,
1247230,
},
["Invocation d'un fusilier ressuscité"] = {
17279,
},
["Domination"] = {
17405,
37122,
38626,
},
["Brise-âme"] = {
1218617,
1218619,
1218620,
},
["Protection contre les Arcanes"] = {
21892,
234287,
},
["Focalisation des Arcanes"] = {
17633,
51777,
},
["Bouclier de mana"] = {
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
["Coût en mana réduit - Arcanes"] = {
17915,
},
["Illusion écarlate"] = {
17961,
},
["Toutes les résistances"] = {
18114,
},
["Champ statique"] = {
57429,
57430,
},
["Malédiction des Magram défunts"] = {
18159,
},
["Force d'Arko'narin"] = {
18163,
},
["Régénération de mana"] = {
68254,
},
["Explosion désarçonnante"] = {
18396,
},
["Rugissement puissant"] = {
404713,
409367,
},
["Frappe des ailes"] = {
410909,
},
["Malédiction d'Hakkar"] = {
18502,
},
["Surmultiplicateur"] = {
219087,
1296004,
},
["Clairvoyance"] = {
218858,
},
["Choc"] = {
341165,
},
["Énergie noire"] = {
1231002,
},
["Téléportation : Reflet-de-Lune"] = {
18960,
199287,
200082,
293840,
},
["Cape en écailles d'Onyxia"] = {
22684,
},
["Afflux"] = {
363743,
364058,
388862,
1221515,
},
["Brûlure d’âme"] = {
1286467,
},
["Réflexion de l'Ombre et du Givre"] = {
19595,
},
["Verrou magique"] = {
30849,
204884,
205109,
},
["Malédiction de Shazzrah"] = {
19713,
},
["Annihilation"] = {
340807,
},
["Repousser"] = {
324518,
324706,
},
["Bombe des Arcanes"] = {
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
["Renvoi de la magie"] = {
20223,
20619,
60158,
},
["Armageddon"] = {
213568,
360851,
},
["Régénération"] = {
245420,
},
["Météores"] = {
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
["Bouclier de puissance 500"] = {
20705,
},
["Souffle de sable"] = {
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
["Trait provocateur"] = {
20736,
},
["Dgt Épines +3"] = {
20886,
},
["Dgt Épines +2"] = {
20887,
},
["Dgt Épines +4"] = {
20889,
},
["Etincelle"] = {
47751,
48009,
57062,
},
["Reflet tordu"] = {
21063,
234676,
},
["Bouclier de dégâts"] = {
21075,
},
["Intelligence des Arcanes améliorée"] = {
21088,
},
["Frappe de vindicte"] = {
21091,
},
["Robustesse améliorée"] = {
21093,
},
["Tempête de mana"] = {
225843,
},
["Portail de Maraudon"] = {
21127,
},
["Volonté de Ragnaros"] = {
21134,
},
["Vide arcanique"] = {
21147,
58694,
243784,
243788,
},
["Feu stellaire"] = {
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
["Méditation"] = {
130084,
131604,
131612,
131769,
},
["Sort offensif (leurre)"] = {
21912,
65091,
68991,
80776,
84283,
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
198728,
203000,
205189,
209840,
241704,
263527,
300669,
},
["Marque de l'élu"] = {
21970,
},
["Focalisation de vent du Néant"] = {
22008,
},
["Métamorphose supérieure"] = {
22274,
33173,
},
["Bouclier élémentaire"] = {
22277,
22278,
22279,
22280,
22281,
177063,
},
["Pouvoir d'espèce : Bronze"] = {
22642,
39036,
},
["Focalisation chaotique"] = {
22418,
},
["Marque de détonation"] = {
50506,
50507,
},
["Luisant (rouge)"] = {
22518,
161646,
},
["Rappel"] = {
371806,
371807,
371838,
387642,
403760,
455962,
471078,
},
["Luisant (bleu)"] = {
22576,
},
["Luisant (vert)"] = {
22577,
},
["Luisant (noir)"] = {
39085,
39102,
},
["Luisant (orange)"] = {
22579,
},
["Luisant (jaune)"] = {
22580,
},
["Luisant (violet)"] = {
22581,
161641,
},
["Appel d'Eskhandar"] = {
22648,
},
["Invocation d'Eskhandar"] = {
22649,
},
["Amollir"] = {
415437,
415438,
415439,
415771,
},
["Super rayon réducteur"] = {
1253183,
},
["Puissance des sorts"] = {
32925,
},
["Éclats stellaires"] = {
22822,
22823,
27636,
241193,
},
["Sanctuaire"] = {
209872,
},
["Salve"] = {
22908,
30933,
34100,
35950,
56843,
},
["Invocation d'explosions de mana"] = {
22939,
},
["Force arcanique"] = {
22940,
166289,
175848,
227045,
227046,
388340,
395010,
},
["Portail d'Immol'thar"] = {
22950,
},
["Illumination des Arcanes"] = {
130958,
133533,
162106,
},
["Agrandisseur de monde"] = {
286693,
288026,
288041,
288049,
289537,
},
["Porte de la mort"] = {
175528,
175530,
175531,
175532,
175533,
203489,
225224,
},
["Porte de Shazzrah"] = {
23138,
23139,
},
["Affliction de l'espèce : bronze"] = {
23170,
},
["Arrêt du temps"] = {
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
177179,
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
["Rage démoniaque"] = {
474197,
},
["Trou de temps"] = {
23310,
23312,
31467,
80329,
80330,
177095,
},
["Magie sauvage"] = {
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
["Paralysie"] = {
92426,
92427,
92428,
94661,
},
["Défaillance du transporteur"] = {
36893,
36897,
36899,
36940,
},
["Jumeau maléfique"] = {
287175,
},
["Berserker"] = {
138995,
},
["Métamorphose sauvage"] = {
23603,
180815,
},
["Imprégnation des Arcanes"] = {
30403,
51732,
76378,
211093,
233925,
},
["Détonation arcanique"] = {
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
["Lumière aveuglante"] = {
33009,
},
["Choc systémique"] = {
300877,
301484,
},
["Revitaliser"] = {
37243,
45027,
},
["Volonté d'Hakkar"] = {
24178,
},
["Serviteur d'Hakkar DND"] = {
24184,
},
["Décapitation"] = {
1224840,
},
["Extinction"] = {
1238773,
},
["Météore"] = {
393040,
419815,
419817,
419818,
428342,
},
["Maître pêcheur"] = {
96091,
},
["Puissance instable"] = {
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
["Costume de pirate"] = {
24708,
24709,
173958,
173959,
191682,
191683,
},
["Costume de ninja"] = {
24710,
24711,
191686,
191688,
},
["Costume de Gnome lépreux"] = {
24712,
24713,
191701,
},
["Blague"] = {
24753,
},
["Costume de squelette"] = {
24723,
191702,
},
["Débiliter"] = {
139966,
140046,
},
["Costume de chauve-souris"] = {
24732,
191703,
},
["Costume de fantôme"] = {
24735,
24736,
191698,
191700,
},
["Costume de feu follet"] = {
24740,
},
["Bonbon ou blague déjà reçu"] = {
24755,
},
["Torrent arcanique"] = {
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
["Transposition"] = {
214036,
214129,
343289,
438203,
438204,
},
["Éruption des Arcanes"] = {
25672,
168636,
179157,
238605,
238606,
},
["Invocation d'un démon de mana"] = {
25681,
25682,
25683,
},
["Disjonction mystique"] = {
25768,
},
["Dissipation"] = {
1286963,
},
["Sorts explosifs"] = {
25907,
},
["Déserteur"] = {
26013,
},
["Explosion de sable"] = {
414525,
},
["Rayon accablant"] = {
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
["Murmures de C'Thun"] = {
26195,
26197,
26198,
26258,
26259,
},
["Fouir"] = {
26381,
1304972,
},
["Luisant (Incolore)"] = {
26388,
26390,
},
["Fête - Point de téléportation lunaire : Hurlevent"] = {
26406,
},
["Fête - Point de téléportation lunaire : Forgefer"] = {
26408,
},
["Fête - Point de téléportation lunaire : Darnassus"] = {
26409,
},
["Fête - Point de téléportation lunaire : Fossoyeuse"] = {
26410,
},
["Fête - Point de téléportation lunaire : les Pitons-du-Tonnerre"] = {
26412,
},
["Fête - Point de téléportation lunaire : Orgrimmar"] = {
26414,
},
["Fête - Téléportation : Reflet-de-lune"] = {
26448,
},
["Fête - Téléportation lunaire : Darnassus"] = {
26450,
},
["Fête - Téléportation : Reflet-de-lune (soi-même)"] = {
26451,
},
["Fête - Téléportation lunaire : Forgefer"] = {
26452,
},
["Fête - Téléportation lunaire : Orgrimmar"] = {
26453,
},
["Fête - Téléportation lunaire : Hurlevent"] = {
26454,
},
["Fête - Téléportation lunaire : les Pitons-du-Tonnerre"] = {
26455,
},
["Fête - Téléportation lunaire : Fossoyeuse"] = {
26456,
},
["Balayage"] = {
352674,
1239087,
1239088,
},
["Montée de mana"] = {
27777,
},
["Bonté de la nature"] = {
27782,
27783,
27784,
27798,
},
["Trait de Vide"] = {
1269613,
},
["Détonation de mana"] = {
60182,
60205,
182838,
404757,
404759,
404760,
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
["Éruption de sort"] = {
27996,
},
["Maître de guerre"] = {
28005,
},
["Charge négative"] = {
440390,
},
["Vague de puissance"] = {
56505,
56548,
57407,
60936,
60939,
},
["Cosmetic Portal State"] = {
28146,
},
["Pierre runique de protection"] = {
28269,
},
["Contrecoup de métamorphose"] = {
28406,
},
["Destruction"] = {
366199,
},
["Renforcement"] = {
38549,
377024,
},
["Moisson d'âme"] = {
28679,
},
["Étreinte de la veuve"] = {
28732,
54097,
},
["Tir rapide"] = {
36828,
69277,
192572,
},
["Infusion de mana"] = {
134217,
},
["Absent"] = {
28762,
},
["Affinité avec les arcanes"] = {
166477,
166871,
173213,
173214,
173215,
429540,
},
["Transformé"] = {
29001,
29002,
29003,
},
["Scintillant (Promotion iCoke)"] = {
29042,
},
["Dévorer le mana"] = {
29054,
32952,
},
["Retrait amer"] = {
29098,
},
["Résidu arcanique"] = {
29109,
175047,
175056,
1214089,
1282053,
},
["Bouclier de garde inférieure"] = {
29503,
},
["Sauvegarde inférieure"] = {
29504,
29674,
32219,
},
["Marche du Néant"] = {
29525,
},
["Sauvegarde supérieure"] = {
29719,
},
["Frappe de cristal"] = {
29765,
33688,
57052,
},
["Surcharge"] = {
29766,
29768,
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
["Retourner le feu"] = {
29788,
29793,
29794,
29815,
99813,
99814,
},
["Incandescence"] = {
29864,
367571,
},
["Mana libre"] = {
29882,
},
["Salve des Arcanes"] = {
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
},
["Magie instable"] = {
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
["Morsure astrale"] = {
29907,
29908,
},
["Distorsion de la puissance"] = {
29911,
},
["Brèche dimensionnelle"] = {
29919,
37079,
1276529,
1276531,
},
["Salve de projectiles des Arcanes"] = {
29959,
29960,
},
["Métamorphose de masse"] = {
383121,
413094,
},
["Souffle du dragon"] = {
404365,
},
["Invocation d'eau"] = {
29975,
36879,
},
["Présence spirituelle"] = {
205025,
},
["Distorsion spatiale"] = {
29982,
29983,
30007,
30008,
},
["Lenteur de masse"] = {
30035,
225254,
329905,
},
["Vol de magie"] = {
30036,
},
["Redirection"] = {
30039,
1249815,
},
["Incandescence en arc de cercle"] = {
30235,
},
["Visuel d'Embrasement astral"] = {
30237,
},
["Trait haineux"] = {
30383,
201693,
},
["Portail de Néant - Domination"] = {
30423,
},
["Vol de sort"] = {
30449,
160266,
241178,
1231112,
1270828,
},
["Rayon de Néant"] = {
35869,
35873,
1223538,
1223539,
1223913,
},
["Visuel d'invocation"] = {
36400,
},
["La Fureur des titans"] = {
30554,
},
["Déflagration d'Aman'Thul"] = {
30605,
},
["La Fureur des titans (cumuleur)"] = {
30610,
},
["Nova explosive"] = {
216034,
},
["Éruption d'arcanes"] = {
45430,
61272,
136476,
136482,
},
["Invisibilité arcanique"] = {
30628,
},
["Frappe orbitale"] = {
361237,
390378,
},
["Téléportation à Dalaran"] = {
53360,
205936,
210818,
210819,
212022,
212023,
},
["Danse des lames"] = {
391374,
391378,
1227059,
1241306,
},
["Malédiction du tome altéré"] = {
30762,
30763,
30764,
30765,
30766,
229349,
},
["Arrêter le Temps"] = {
49838,
60077,
},
["Domination des Arcanes"] = {
30790,
},
["Flamme verdoyante"] = {
31036,
},
["Aura d'illumination"] = {
31260,
31308,
},
["Hurlement"] = {
166772,
166773,
166945,
176730,
},
["Surcharge du Cœur"] = {
35891,
},
["Précipiter"] = {
31458,
34186,
377500,
},
["Décharge des Arcanes"] = {
31472,
38539,
186192,
186194,
211501,
252138,
},
["Aura de précision"] = {
31519,
},
["Intelligence diminuée"] = {
31555,
},
["Charge statique"] = {
228736,
228738,
},
["Malédiction d'infinité"] = {
31977,
},
["Incandescence de l'âme"] = {
32024,
139414,
},
["Sorts explosifs inférieurs"] = {
32108,
},
["Projectiles des Arcanes du marécage de Zangar"] = {
32224,
},
["Portail : Exodar"] = {
32266,
121850,
282498,
},
["Portail : Lune-d’Argent (Burning Crusade)"] = {
32267,
121855,
},
["Téléportation : Exodar"] = {
32271,
},
["Téléportation : Lune-d’Argent (Burning Crusade)"] = {
32272,
},
["Bouclier de garde supérieure"] = {
32278,
},
["Garde supérieure"] = {
32279,
32280,
},
["Invocation d'une âme en peine éthérée"] = {
32316,
},
["Invocation de démons des Arcanes"] = {
32348,
},
["Invocation d'un démon des Arcanes"] = {
32349,
32352,
32353,
87253,
},
["Pointe de vitesse"] = {
235199,
},
["Aura étrange"] = {
32407,
35956,
},
["Visuel Âme enragée"] = {
32459,
},
["Flot d'énergie"] = {
32602,
32603,
},
["Sort de divination"] = {
32640,
},
["Calice brisé"] = {
32652,
32668,
},
["Destruction des Arcanes"] = {
32689,
38647,
109807,
109931,
110001,
174541,
},
["Foudre arcanique"] = {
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
["Hâte arcanique"] = {
32693,
47791,
76592,
},
["Marque de gangresang"] = {
32721,
},
["Visuel d'incantation de métamorphose"] = {
32826,
},
["Vacille"] = {
32859,
},
["Réaction"] = {
196035,
1225135,
},
["Regard furieux"] = {
32905,
},
["Déflagration arakkoa"] = {
32907,
},
["Distorsion"] = {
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
["Bouclier de soleil"] = {
32932,
},
["Focus Der'izu"] = {
32936,
},
["Explosion de phase"] = {
32939,
36910,
186458,
346480,
},
["Visuel d'incantation d'enchantement"] = {
32990,
},
["Consommer l'essence"] = {
33013,
},
["Consommer la vie"] = {
33015,
},
["Marque de Solarian"] = {
33023,
},
["Courroux de l'Astromancien"] = {
33045,
33048,
42783,
42784,
42787,
},
["Bouclier anti-sort"] = {
33054,
},
["Téléportation à Lune-d’Argent"] = {
135327,
},
["Horion des Arcanes"] = {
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
["Charme de masse"] = {
33384,
348584,
},
["Phase"] = {
33422,
},
["Ponction de mana"] = {
33483,
36021,
},
["Perturber un humanoïde"] = {
33487,
},
["Invocation de ligemort de la Cabale"] = {
33506,
},
["Invocation d'acolyte de la Cabale"] = {
33507,
},
["Heurt terrestre"] = {
252617,
},
["Rafale des Arcanes"] = {
33527,
37133,
38138,
45018,
54226,
59485,
157860,
223362,
},
["Attirer les ombres"] = {
33563,
},
["Énergie arcanique"] = {
172114,
178584,
228998,
1242084,
1242086,
},
["Grondement sonore"] = {
36841,
38052,
38488,
38897,
124944,
131412,
},
["Téléportation : Shattrath"] = {
33690,
35715,
},
["Portail : Shattrath"] = {
33691,
35717,
57676,
121853,
121854,
},
["Hâte autre"] = {
33723,
},
["Perturber la magie"] = {
40751,
},
["Toucher d'Elune"] = {
33926,
},
["Pluie du chaos"] = {
40948,
220943,
},
["Instabilité"] = {
69766,
177051,
227250,
227251,
302210,
302216,
362584,
},
["Martèlement"] = {
34162,
34164,
},
["Orbe arcanique"] = {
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
["Forme des Arcanes"] = {
45832,
48019,
},
["Toucher des Arcanes"] = {
34217,
181375,
},
["Plumes de feu"] = {
1236145,
},
["Effondrement"] = {
62018,
},
["Appel du nexus"] = {
34321,
},
["Décharge"] = {
1278010,
},
["Déplacement"] = {
64791,
64940,
195676,
212801,
351057,
409038,
414462,
417476,
},
["Rupture de gravité"] = {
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
["Maître tacticien"] = {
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
["Tonnerre"] = {
75033,
},
["Puissance d'Arcanagos"] = {
34597,
},
["Aura Cherche-soleil"] = {
34634,
34635,
},
["Canal d'âme"] = {
34637,
},
["Explosion des Arcanes (cosmétique)"] = {
34656,
},
["Rituel de l'archimage Vargoth"] = {
34679,
},
["Puissance récurrente"] = {
34747,
},
["Implosion des arcanes"] = {
34791,
},
["Résonance des Arcanes"] = {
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
["Dévastation des Arcanes"] = {
34799,
217457,
277017,
277020,
277022,
},
["Arcane Explosion Visual"] = {
34807,
35426,
43759,
58538,
97032,
419391,
455438,
1244362,
},
["Effet d'Explosion des Arcanes"] = {
34808,
},
["Fureur sacrée"] = {
34809,
},
["Dématérialisation"] = {
461456,
461498,
1239327,
},
["Effet Téléportation"] = {
34815,
},
["Frappe des Arcanes"] = {
34820,
45428,
230161,
230162,
299075,
},
["Déluge des Arcanes"] = {
34821,
34824,
34826,
37268,
37270,
37271,
},
["Tir des Arcanes"] = {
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
255644,
295320,
400069,
},
["Projectile des Arcanes chargé"] = {
35012,
38941,
},
["Contre-charge"] = {
35035,
35039,
35781,
},
["Bombe de Néant"] = {
35057,
38925,
},
["Explosion du Néant"] = {
35058,
},
["Bague du sage éternel"] = {
35084,
},
["Bague du guérisseur éternel"] = {
35087,
},
["Embrasement des Arcanes"] = {
35106,
37856,
165354,
165364,
},
["Charge du Néant (passif)"] = {
35150,
},
["Impulsion de la charge du Néant"] = {
35151,
},
["Détonation du Néant"] = {
35152,
},
["Bouclier réflecteur de magie"] = {
35158,
},
["Bouclier réflecteur de dégâts"] = {
35159,
},
["Explosion des Arcanes (effet aléatoire)"] = {
35187,
35191,
},
["Ivresse masse-sanglante"] = {
35240,
},
["Invocation de golem arcanique"] = {
35251,
35260,
},
["Nova des Arcanes"] = {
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
["Invocation d'une âme en peine du Néant"] = {
35285,
35286,
35287,
35288,
},
["Regard hypnotique"] = {
35313,
160664,
160686,
},
["Distorsion temporelle"] = {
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
["Stase"] = {
369406,
369418,
369427,
370537,
370562,
370564,
},
["Faille temporelle"] = {
49592,
},
["Infusion"] = {
35464,
37238,
37290,
},
["Explosion de bombe de mana"] = {
35958,
},
["Détruire"] = {
253286,
},
["Portail de Socrethar"] = {
35743,
35744,
},
["Éruption de cristal-sanglant"] = {
35778,
},
["Tempête arcanique"] = {
35845,
49366,
157857,
302769,
302774,
387112,
397653,
397655,
397657,
412814,
412815,
412816,
},
["Brise-sort"] = {
47780,
},
["Armure de la fournaise"] = {
183112,
},
["Flamboiement d'énergie"] = {
35922,
41266,
},
["Flux d'énergie"] = {
35924,
35925,
74045,
},
["Charge arcanique"] = {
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
["Rayon-de-Néant"] = {
36089,
36090,
36364,
36370,
36371,
},
["Kael explose"] = {
36092,
36354,
36373,
36375,
36376,
},
["Rayon de Néant pur"] = {
36198,
},
["Glissement temporel"] = {
36212,
},
["Rayon de confinement"] = {
374020,
},
["Nova du chaos"] = {
179057,
190246,
222826,
292224,
344867,
},
["Assujétion protéiforme"] = {
36288,
40449,
},
["Réverbération"] = {
281482,
},
["Fouette-langue"] = {
36399,
},
["Invocation de pointes du Néant"] = {
36412,
},
["Explosions focalisées"] = {
36414,
38985,
220954,
},
["Regard furieux des Arcanes"] = {
36415,
38989,
220948,
},
["Infusion inversée"] = {
36442,
},
["Tremblement de la caméra - Magtheridon"] = {
36455,
},
["Explosions aléatoires"] = {
36457,
36458,
},
["Faille instable"] = {
267071,
357260,
367656,
367657,
},
["Consumer les ombres"] = {
267015,
},
["Invocation d'une bête de mana"] = {
36477,
},
["Perturbation magique"] = {
36478,
308955,
},
["Infusion de vitesse"] = {
308965,
},
["Barrière des Arcanes"] = {
194453,
207199,
224790,
245703,
262799,
263408,
264848,
301407,
308948,
},
["Perturbation de l'armure"] = {
308972,
},
["Protection infernale"] = {
36483,
308968,
},
["Charge d'énergie"] = {
36506,
},
["Vague d'énergie"] = {
36508,
36534,
41264,
41265,
},
["Énergie"] = {
36514,
1263873,
1263875,
1285714,
1287446,
},
["Siphon de puissance"] = {
51804,
1234441,
1234521,
1234522,
},
["Fluctuation gravitationnelle"] = {
36533,
},
["Invisibilité supérieure (pour les fragments de souvenir)"] = {
36535,
},
["Dissipation de l'infernal invisible Ombrelune"] = {
36544,
},
["Glissement de phase"] = {
36574,
},
["Tempête dimensionnelle"] = {
36580,
},
["Poing chargé"] = {
36582,
36583,
254206,
},
["Tir des Arcanes chargé"] = {
36608,
38808,
},
["Résistances"] = {
36630,
},
["Souffle de Néant"] = {
36631,
37634,
37672,
37734,
38467,
38468,
38523,
38524,
},
["Bouclier arcanique"] = {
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
["Vulnérabilité de glissement de phase"] = {
36650,
},
["Déflagration de mort"] = {
92490,
},
["Visuel d'Éclat lunaire"] = {
36704,
},
["Décharge d'énergie"] = {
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
["Robustesse ténébreuse"] = {
36746,
},
["Perturbation des Arcanes"] = {
36834,
},
["Bombe de mana"] = {
36846,
40940,
386181,
386202,
395547,
457521,
},
["Image miroir"] = {
36847,
36848,
40943,
40944,
55342,
109110,
109123,
},
["Invocation d'un diamant de mana"] = {
36883,
},
["Scission d'âme : Mauvais !"] = {
36900,
},
["Bond foudroyant"] = {
36913,
},
["Jouet à distance"] = {
37027,
37029,
},
["Surcharger"] = {
37104,
},
["Explosion des Arcanes chargée"] = {
37106,
},
["Augmentation de la puissance"] = {
37112,
},
["Recharge"] = {
37121,
},
["Marque de la mort"] = {
455863,
},
["Détonation du mana"] = {
37158,
},
["Chargé"] = {
207566,
207567,
},
["Ruée"] = {
362318,
},
["Lien de vie"] = {
133304,
},
["Etat du portail Porte de la mort"] = {
37383,
},
["Bouclier renforcé"] = {
1232738,
},
["Contrecoup"] = {
69770,
},
["Lumière ardente"] = {
75115,
75116,
},
["Frappe débilitante"] = {
277366,
},
["Efficacité"] = {
37595,
},
["Implacabilité"] = {
126489,
250076,
362620,
},
["Décompte de Charge de Néant"] = {
37670,
},
["Explosion du chaos"] = {
76674,
76681,
},
["Quest - Teleport: Caverns of Time"] = {
37778,
},
["Rune explosive"] = {
277625,
277626,
},
["Marque du garde"] = {
38067,
},
["Explosion instable"] = {
220318,
376982,
},
["Éclair de Néant"] = {
38265,
157769,
},
["Projection de spores"] = {
38285,
},
["Courants instables"] = {
38348,
},
["Plaie d'infinité"] = {
38387,
},
["Evocation améliorée"] = {
209820,
211765,
},
["Infusion du Néant"] = {
38688,
},
["Cri sonore"] = {
38496,
},
["Attraction"] = {
38540,
},
["Déclenchement d'Arme de givre"] = {
38620,
},
["Vulnérabilité au Givre"] = {
38714,
},
["Vulnérabilité au Feu"] = {
38715,
},
["Vulnérabilité à la Nature"] = {
38717,
},
["Enchaînement gangrené"] = {
418256,
},
["Invocation d'un trotteur des spores"] = {
38755,
},
["Choc sonore"] = {
38797,
},
["Souffle des Arcanes"] = {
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
["Dévorer"] = {
366190,
366191,
368464,
1217610,
},
["Déverrouillage arcanique"] = {
38898,
},
["Bouclier prismatique"] = {
38905,
},
["Immunité diplomatique"] = {
38916,
},
["Déflagration de force"] = {
220067,
343225,
},
["Instabilité élémentaire"] = {
411127,
},
["Shader (noir)"] = {
39551,
},
["Transfert des tempêtes"] = {
39581,
},
["Lancer de glaive"] = {
188667,
211813,
1222967,
1295048,
1295060,
},
["Couleur de vertex : noir"] = {
39662,
},
["Gain de vitesse"] = {
66720,
},
["Anneau de la Légion - Charme - Nord 01 (Possession)"] = {
39985,
},
["Feu démoniaque"] = {
1232640,
1232704,
},
["Marque du harponneur"] = {
40084,
},
["Focalisé"] = {
50660,
},
["Champ de stase"] = {
40307,
40835,
40951,
224487,
241678,
241679,
241683,
},
["Frappe spirituelle"] = {
61193,
},
["Marque des Gueules-de-dragon"] = {
40346,
},
["Fureur des Gueules-de-dragon"] = {
40356,
},
["Anneau de la Légion - Charme - Nord 02 (Possession)"] = {
40382,
},
["Fixé"] = {
207168,
},
["Faille dimensionnelle"] = {
40433,
196586,
387976,
1280868,
},
["Réaction résonnante"] = {
40490,
40942,
40982,
},
["Heurt du chaos"] = {
197599,
},
["Anneau de la Légion - Charme - Nord 03 (Possession)"] = {
40523,
},
["Nage rapide (sur soi)"] = {
40596,
},
["Fureur"] = {
67671,
},
["Rayon de l'œil"] = {
40620,
},
["Rayon des Arcanes"] = {
51021,
301891,
},
["En cage"] = {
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
["Frappe du chaos"] = {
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
["Aura prismatique : Arcanes"] = {
40891,
},
["Dématérialisation de l'armure"] = {
40935,
},
["Annuler Réaction résonnante"] = {
40983,
},
["Cleptomanie"] = {
198100,
},
["Résonance d'Ombre"] = {
71822,
71891,
71943,
72980,
},
["Retour"] = {
361227,
366150,
369500,
461526,
1262257,
},
["Mort"] = {
41220,
98391,
209124,
},
["Visuel de téléportation uniquement"] = {
41232,
51347,
64446,
83369,
},
["Visuel de téléportation"] = {
41236,
},
["Vaillance au combat"] = {
41261,
},
["Hardiesse au combat"] = {
41263,
},
["L4 Arcane Charge"] = {
41349,
},
["L1 Arcane Charge"] = {
41357,
},
["L5 Arcane Charge"] = {
41360,
},
["Démence"] = {
41404,
41406,
41409,
},
["Atténuation de la magie"] = {
41478,
},
["Régénération du mana augmentée"] = {
41562,
41591,
41659,
41675,
41770,
41775,
41776,
},
["Protection"] = {
1251390,
1251392,
1285978,
},
["Graine de citrouille"] = {
42281,
},
["Possession de véhicule"] = {
42560,
},
["Etoile filante"] = {
224484,
},
["Téléportation vers le Séjour pourpre"] = {
42953,
},
["Invocation de rafraîchissements"] = {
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
["Téléportation au centre"] = {
411860,
},
["Tempête"] = {
1241106,
},
["Transfiguration"] = {
43573,
},
["Vertex Color Grey"] = {
77131,
},
["Domestication"] = {
43361,
},
["Gardien runique"] = {
43453,
},
["Boule d'énergie"] = {
137212,
},
["Colère de Gjalerbron"] = {
43560,
},
["Vide"] = {
43589,
},
["Arc électrique"] = {
1229510,
},
["Conduire véhicule"] = {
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
94654,
98509,
98750,
98843,
101905,
101906,
106287,
114046,
115019,
119940,
130210,
132618,
134145,
144707,
144781,
148764,
153154,
155700,
178671,
178807,
183363,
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
371056,
415472,
},
["Naviguer bateau rapide"] = {
43702,
},
["Illuminé"] = {
321387,
321388,
321390,
1217242,
},
["Commandes de machine volante"] = {
43768,
},
["Grappin"] = {
106561,
},
["Vous êtes un zombie !"] = {
43869,
},
["Invocation d'une table de rafraîchissements"] = {
43987,
},
["Retourner dans le monde des esprits"] = {
44035,
},
["Robustesse époustouflante"] = {
55917,
},
["Téléportation : entrée de Zul'Aman"] = {
44080,
},
["Faille de retour"] = {
44082,
},
["Poings de furie arcanique"] = {
44120,
},
["Drain des chakras"] = {
44121,
},
["Drain de puissance"] = {
241009,
362205,
},
["Feu"] = {
268332,
271926,
},
["Machine volante"] = {
415693,
},
["Rupture de gravité - Téléportation centre"] = {
44218,
},
["Réaction de la puissance"] = {
44233,
47109,
},
["Balancement de corde"] = {
44249,
},
["Flotteur"] = {
44253,
},
["Sphère arcanique (passif)"] = {
44263,
105216,
},
["Sphère arcanique"] = {
44264,
170352,
170354,
170355,
},
["Contrôle du traîneau"] = {
44309,
},
["Invocation d'énergie pure"] = {
44322,
46154,
46159,
},
["Réaction énergétique"] = {
44328,
44335,
44339,
},
["Éclair d'énergie"] = {
44342,
},
["Infusion d'énergie"] = {
44406,
},
["Aveuglement"] = {
401905,
403202,
},
["Barrage des Arcanes"] = {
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
},
["Champ d'atténuation de la magie"] = {
44475,
},
["Gangrefoudre"] = {
66528,
67888,
1214650,
},
["Enchantement de hâte des sorts"] = {
44604,
},
["Hâte des sorts"] = {
44605,
},
["Tremblement de la caméra - Med"] = {
44762,
},
["Royaume spectral"] = {
44811,
44845,
44852,
46021,
},
["Déflagration spectrale"] = {
44866,
44869,
246442,
},
["Enfermer"] = {
45063,
45661,
45662,
45665,
},
["Déflagration des protections"] = {
45012,
45076,
},
["Cercle de puissance"] = {
45043,
},
["Puissance sans limites"] = {
45044,
},
["Dédain"] = {
45053,
},
["Poulet-fusée"] = {
45255,
},
["Piété"] = {
45401,
},
["Clairvoyance des Arcanes"] = {
45431,
293705,
},
["Piloter tapis"] = {
45602,
},
["Brume des kvaldirs"] = {
45636,
50203,
68085,
233887,
240172,
},
["Radiance du puits de soleil"] = {
45769,
},
["Bouclier du Vol bleu"] = {
45848,
47314,
},
["Tremblement de la caméra - Séisme"] = {
45849,
},
["Souffle : Hâte"] = {
45856,
49725,
},
["Souffle : Revitaliser"] = {
45860,
},
["Projectile d'âme"] = {
72585,
},
["Corrosion"] = {
407806,
},
["Reflet sinistre"] = {
45892,
},
["Classe du reflet sinistre"] = {
45893,
},
["Frappe de sang"] = {
240939,
},
["Sombre fiel"] = {
45936,
},
["Couvert de naphte"] = {
45948,
52561,
},
["Tempête astrale"] = {
45959,
},
["Ouvrir un portail"] = {
413969,
},
["Énergie négative"] = {
230329,
},
["Oil Coat (small)"] = {
46011,
},
["Téléportation : Royaume spectral"] = {
46019,
},
["Téléportation : Royaume normal"] = {
46020,
},
["Fureur des sorts"] = {
46102,
},
["Éclair d'énergie (périodique)"] = {
46156,
},
["Singularité"] = {
362207,
362213,
363773,
365667,
},
["Mammouth laineux mâle"] = {
46260,
},
["Trou noir"] = {
62168,
62169,
169851,
172610,
1290082,
},
["Rage vengeresse"] = {
46305,
},
["Prison d'Anveena"] = {
46367,
},
["Portail : Naxxanar inférieure"] = {
46450,
},
["Portail : Naxxanar supérieure (Horde)"] = {
46451,
},
["Portail : Ville-temple d'En'kilah"] = {
46452,
},
["Marque de l'assassin"] = {
46459,
},
["Téléportation et transformation"] = {
46473,
},
["Briser la glace"] = {
204710,
},
["Malygos à Frimarra"] = {
46853,
},
["Portail : Naxxanar supérieure (Alliance)"] = {
47278,
},
["Champ arcanique"] = {
47346,
},
["Bond de Brume-Glace"] = {
47380,
},
["Tremblement de la caméra - Petit"] = {
47533,
105196,
143583,
},
["Extraire la puissance"] = {
216976,
216977,
216978,
216983,
231522,
231541,
231610,
242734,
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
["Vague d'énergie chaotique"] = {
47688,
},
["Invocation d'une âme en peine arcanique"] = {
47692,
},
["Ecorce de cristal"] = {
47699,
},
["Gel de cristal"] = {
47700,
},
["Vague d'énergie chaotique chargée"] = {
47737,
},
["Fermer les failles"] = {
47745,
},
["Charger les failles"] = {
47747,
},
["Bouclier des failles"] = {
47748,
},
["Puits de gravité"] = {
225927,
225929,
225938,
},
["Piège arcanique"] = {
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
["Contrôles du char de siège"] = {
47917,
},
["Lame distordue"] = {
1240709,
},
["Parchemin de rappel"] = {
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
["Écraser"] = {
272348,
},
["Rituel de l'Epée"] = {
54148,
},
["Auto-immobilisation"] = {
48342,
},
["Dégâts"] = {
48360,
},
["Commandant des griffons de Garde-Hiver"] = {
48365,
},
["Tirer une flèche magique"] = {
48530,
},
["Conduire le déchiqueteur"] = {
48533,
60944,
},
["Court-circuit"] = {
301158,
},
["Suralimenter"] = {
1260647,
},
["Monter le cheval de Ducal"] = {
48678,
},
["Rayon de soins"] = {
48775,
},
["Splendeur guérisseuse"] = {
48863,
},
["Clé du déchiqueteur remis à neuf"] = {
48881,
},
["Contrôles du char à vapeur"] = {
49078,
},
["Rayon de feu"] = {
420234,
421398,
},
["Monter le cheval de Tatjana"] = {
49138,
},
["Chevaucher l'ogive à turbopropulsion"] = {
49177,
},
["Passager d'un griffon de Garde-Hiver"] = {
49288,
},
["Selle de drake émeraude"] = {
49346,
},
["Téléportation : Pierrêche"] = {
49358,
},
["Téléportation : Theramore"] = {
49359,
},
["Portail : Theramore"] = {
49360,
121858,
},
["Portail : Pierrêche"] = {
49361,
121856,
},
["Contrôle du chien"] = {
49428,
},
["Selle de drake ambre"] = {
49460,
},
["Selle de drake rubis"] = {
49464,
},
["Armer le mini-canon de Garde-Hiver"] = {
49547,
},
["Commandant de la mitrailleuse"] = {
49584,
},
["Cosmetic: Arcane Barrage Impact"] = {
49706,
},
["Rune de destruction"] = {
175636,
175642,
204379,
204386,
},
["Charge de choc"] = {
49836,
},
["Javelot de choc"] = {
49840,
219551,
},
["Frappe de transfert"] = {
1284775,
},
["BOTM - Jungle Brew - Jungle Madness Scared"] = {
49965,
},
["Bouclier centrifuge"] = {
50053,
},
["Lien d'énergie"] = {
50087,
50088,
},
["Aura de Hâte arcanique"] = {
50182,
56827,
76591,
},
["Brûlure magique"] = {
50198,
56860,
},
["Magie stabilisée"] = {
50275,
},
["Copie du bouclier élémentaire"] = {
50279,
},
["Projection d'éclats"] = {
50302,
57051,
},
["Invocation de la ménagerie"] = {
50476,
50495,
50496,
},
["Cri du chaos"] = {
243011,
387547,
},
["Convulsion des Arcanes"] = {
50504,
226339,
304475,
},
["Saper la puissance"] = {
50534,
50535,
50537,
50572,
182567,
},
["Enchaînement des Arcanes"] = {
50573,
252276,
372222,
},
["Rayon de focalisation"] = {
50658,
},
["Champ immobilisant"] = {
50690,
},
["Charge de foudre"] = {
121689,
},
["Peau chargée"] = {
50717,
50718,
59276,
59277,
},
["Tranquility Visual"] = {
50753,
},
["Unstable Sphere Passive"] = {
50756,
},
["Unstable Sphere Pulse"] = {
50757,
},
["Unstable Sphere Timer"] = {
50758,
},
["Détonation de la sphère"] = {
50759,
},
["Alimentation des noyaux"] = {
50785,
54069,
56251,
59372,
61407,
62136,
},
["Noyau centrifuge (passif)"] = {
50798,
},
["Centrifuge Core Visual"] = {
50805,
},
["Miroir de sang"] = {
264603,
},
["Conversion de puissance"] = {
79729,
},
["Afflux titanesque"] = {
50983,
},
["Regard noir du tribunal"] = {
50988,
59870,
},
["Matière noire"] = {
1256307,
1256308,
},
["Amplification de la magie"] = {
51054,
59371,
70408,
},
["Explosion des Arcanes surpuissante"] = {
51110,
59377,
},
["Bombe à retardement"] = {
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
["Détonation de la bombe à retardement"] = {
51132,
},
["Transfert planaire"] = {
51162,
},
["Assaut enragé"] = {
51170,
},
["Trait du chaos"] = {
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
["Puissance de fer"] = {
51484,
},
["Éclair mystique"] = {
51787,
},
["Flux de puissance"] = {
51806,
1262719,
},
["Fureur des Bleus"] = {
51808,
},
["Tonnerre et éclairs"] = {
51995,
},
["Charge électrique temporaire"] = {
52092,
},
["Refroidissement"] = {
219090,
},
["Maître du canon écarlate"] = {
52447,
},
["Suppression de la régénération de points de vie de véhicule JcJ"] = {
52455,
},
["Accélérer"] = {
52635,
58820,
},
["Changement temporel"] = {
52636,
61084,
294491,
},
["Vortex temporel"] = {
52657,
58816,
102600,
245089,
424144,
},
["Vague arcanique"] = {
52660,
58817,
102601,
245090,
1239716,
},
["Chargé de foudre"] = {
198734,
},
["Interrogatoire"] = {
346028,
},
["Arc éclair"] = {
227269,
227270,
251525,
},
["Bombe à clous"] = {
285276,
285285,
},
["Portal: Acherus"] = {
53097,
},
["Téléportation : Dalaran - Norfendre"] = {
53140,
},
["Portail : Dalaran - Norfendre"] = {
53142,
121847,
},
["Assassiner"] = {
53214,
},
["Énergie instable"] = {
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
["SelfSheep"] = {
53325,
},
["Brume extinctrice"] = {
53350,
},
["Guide de lumière"] = {
294219,
},
["Dégénérescence"] = {
364073,
364092,
},
["Invocation d'une sphère éthérée"] = {
54102,
54137,
54138,
61337,
61338,
61339,
},
["Mana faible"] = {
227089,
227091,
},
["Invocation de joueurs"] = {
54164,
},
["Volée de barrage des Arcanes"] = {
54202,
59483,
},
["Ride TEST Skater"] = {
54335,
},
["Incorporel"] = {
408801,
410500,
},
["Etoile de lumière"] = {
54739,
},
["Bouclier sonore"] = {
125001,
},
["Esprit purifié"] = {
54839,
},
["Absorption de la puissance"] = {
186244,
186245,
389056,
389092,
389486,
389490,
454606,
},
["Puissance absorbée"] = {
71605,
71636,
1249044,
},
["Effet de Chevaucher un rhinocéros"] = {
55527,
},
["Mécabécane"] = {
433875,
},
["Vortex"] = {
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
["Tisse-sort"] = {
106039,
106040,
106043,
},
["Elan arcanique"] = {
232062,
232063,
},
["Foi aveugle"] = {
307411,
307419,
314418,
314437,
},
["Surcharge arcanique"] = {
88183,
110004,
138716,
388288,
404634,
404636,
404651,
404667,
404673,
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
["Coup de lance"] = {
226761,
},
["Rugissement"] = {
1231939,
},
["Attraction arcanique"] = {
57063,
},
["Invocation d'un champ statique"] = {
57431,
},
["Impulsion arcanique"] = {
57432,
260364,
260369,
277500,
423607,
1241462,
1243460,
1295977,
},
["Orage arcanique"] = {
57459,
57473,
61693,
61694,
77896,
77908,
139594,
139625,
},
["Insanité"] = {
139382,
},
["Defense System Spawn Effect"] = {
57886,
},
["Defense System Visual"] = {
57887,
},
["Anomalies planaires"] = {
57959,
},
["Planar Anomaly Aggro"] = {
57971,
},
["Explosion planaire"] = {
57976,
},
["Canalisation de portail"] = {
58012,
202268,
},
["Détruire le sceau de la porte"] = {
58040,
202708,
},
["Dummy Nuke"] = {
58044,
61215,
87235,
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
226947,
243599,
251336,
},
["Puissance redirigée"] = {
58187,
58270,
},
["Perturbation du bouclier"] = {
58291,
},
["Portail vers Hurlevent"] = {
412891,
467278,
},
["Renforcement arcanique"] = {
58469,
298375,
382554,
382558,
382591,
474407,
1254550,
},
["Transfert tactique"] = {
58470,
},
["Liens azur"] = {
58526,
},
["Régénération corrompue"] = {
58624,
},
["Malédiction tellurique"] = {
58667,
},
["Énergie incontrôlable"] = {
58688,
59281,
229571,
},
["Cosmetic - Azure Manashaper Channel"] = {
59069,
},
["Morsure de mana"] = {
59105,
},
["Liens cristallins"] = {
59124,
},
["Destruction du mana"] = {
59374,
},
["Distorsion planaire"] = {
59379,
59380,
},
["Résidu de nexus"] = {
59675,
},
["Résidu de ténèbres"] = {
59676,
},
["Drainé"] = {
59820,
},
["Choc temporel"] = {
60076,
},
["Champ d'atténuation du Fléau"] = {
60082,
},
["Flot arcanique"] = {
60181,
60204,
},
["Fureur élémentaire"] = {
1249539,
},
["Insigne de bandit"] = {
60443,
},
["Ascension"] = {
361044,
361065,
},
["Malédiction du mourant"] = {
60494,
},
["Etincelle de vie"] = {
64210,
},
["Âme des morts"] = {
60538,
},
["Conduire une tour-canon"] = {
60962,
},
["Conduire un véhicule de Joug-d’Hiver"] = {
60968,
},
["Camera Shake - Tremor (Short)"] = {
61029,
},
["Répulsion"] = {
1332070,
},
["[DND] Dalaran Intellect"] = {
61296,
},
["Zombie meurt"] = {
61454,
},
["Evil Teleport Visual Only"] = {
61456,
100927,
},
["Familier du Kirin Tor"] = {
61479,
61486,
},
["Costume de lapin"] = {
61716,
},
["Lapin du Jardin des nobles"] = {
61734,
},
["Manafrappé !"] = {
61834,
},
["Vérification de haut fait"] = {
389036,
},
["Puissance accablante"] = {
90551,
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
389011,
1228502,
1228506,
1228510,
},
["Fusion"] = {
352589,
363408,
364038,
366309,
366312,
},
["Haute tension"] = {
461248,
461524,
461525,
},
["Rune de puissance"] = {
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
["Transfert amélioré"] = {
61995,
},
["Souffle pétrifiant"] = {
176470,
325030,
},
["Choc de runes"] = {
62057,
},
["Test of Strength Result Anim"] = {
62072,
},
["Flux de Brillefeuille"] = {
62251,
62252,
},
["Champ paralysant"] = {
62241,
63540,
},
["Bouclier des runes"] = {
62274,
62277,
63489,
63967,
},
["Choc cosmique"] = {
62301,
64598,
252634,
366689,
},
["Ride Vehicle (Scales w/ Gear)"] = {
62309,
62455,
65030,
65031,
},
["Aura de célérité"] = {
62320,
221741,
221744,
},
["Harponnage"] = {
62323,
},
["Hookshot Aura"] = {
62336,
},
["Barrière runique"] = {
62338,
},
["Lance sonique"] = {
62342,
},
["Fragile"] = {
386746,
},
["Aura of Celerity Visual"] = {
62398,
},
["Saisir la caisse"] = {
62479,
62482,
67387,
},
["Pyrite bleue"] = {
62489,
68605,
},
["Catapulter un tonneau de pyrite"] = {
62490,
},
["Monter le harpon"] = {
62503,
},
["Ride Vehicle (Rope)"] = {
62540,
},
["Vitesse de l'invention"] = {
62671,
},
["Attraper"] = {
242675,
},
["Orbe d'énergie"] = {
62790,
62826,
},
["Lumière stellaire"] = {
87854,
411018,
411019,
},
["Explosion de plasma"] = {
62997,
64529,
},
["Bombe à gravité"] = {
235061,
},
["Barrage laser P3Wx2"] = {
63293,
63297,
63300,
64042,
},
["Rayon de l'œil focalisé"] = {
63346,
63976,
},
["Explosion de poussière"] = {
359902,
359904,
},
["Explosion rapide"] = {
63387,
64019,
64531,
64532,
},
["Accélération"] = {
294701,
385368,
},
["Arcane Explosion Visual (Massive)"] = {
63660,
},
["Boule de plasma"] = {
63689,
64535,
65647,
65648,
},
["Barrière de Vide"] = {
263848,
1224644,
1225381,
1235807,
1236563,
},
["Téléportation vers l'Illusion de Hurlevent"] = {
63989,
},
["Téléportation de retour à la salle principale"] = {
63992,
},
["Téléportation vers l'illusion de la chambre"] = {
63997,
},
["Téléportation vers l'Illusion de la Couronne de glace"] = {
63998,
},
["Nouvelle lune"] = {
202767,
274281,
373253,
},
["Fente"] = {
219345,
},
["Écrasement"] = {
1234251,
},
["Surpuissant"] = {
137969,
},
["Surchargé"] = {
117878,
},
["Impulsion de la main"] = {
64348,
64352,
64536,
64537,
},
["Coup de poing phasique"] = {
64412,
64417,
},
["Big Bang"] = {
222761,
},
["Ascension aux cieux"] = {
64487,
},
["Flèche brise-égide"] = {
64550,
},
["Champ magnétique"] = {
64668,
},
["Saper l'énergie"] = {
64740,
64747,
64863,
64876,
},
["Barrage laser"] = {
64766,
64769,
},
["Explosion du sapeur"] = {
64875,
},
["Inspiration météorique"] = {
65000,
},
["Matrice de défense"] = {
348080,
348081,
354682,
354686,
448230,
},
["Matrice de déstabilisation"] = {
65206,
65210,
},
["Tunnel spatiotemporel"] = {
65250,
},
["Accorder l'équipement"] = {
65266,
65635,
65636,
66666,
66667,
66668,
87852,
91401,
},
["En selle"] = {
212966,
325294,
325861,
},
["Constellation Phase Effect"] = {
65509,
},
["Bombe de lumière"] = {
65598,
},
["Soins de lumière lunaire"] = {
65606,
},
["Starfall Effect"] = {
65822,
},
["Lumière lunaire"] = {
66164,
},
["Pointes pourchassantes"] = {
66170,
},
["Mistress of Pain Ride Vehicle"] = {
66287,
},
["Saut vers la main"] = {
66342,
},
["Horion gangrené"] = {
66533,
},
["Magie déchaînée"] = {
93556,
204204,
},
["Portail des Arcanes"] = {
387427,
},
["Saut d'énergie"] = {
66860,
},
["Forcecast Energy Jump"] = {
66861,
},
["Saisir la pyrite"] = {
67372,
},
["Poursuivi par Anub'arak"] = {
67574,
},
["Acquisition de puissance"] = {
67590,
152188,
152194,
152198,
152201,
152202,
152203,
},
["Puissance insaisissable"] = {
67669,
},
["Vélocité"] = {
174440,
186138,
383032,
},
["Pilier de flammes"] = {
77970,
77973,
},
["Cosmetic - Blue Beam Channel"] = {
67734,
},
["Volatilité"] = {
325961,
},
["Puissance volatile"] = {
1270343,
},
["Métamorphose en insecte"] = {
67794,
},
["Piétiné"] = {
289212,
},
["Anomalie"] = {
378966,
},
["Garde-tempête"] = {
68185,
},
["DanTeleport"] = {
68329,
},
["Lanceur d'Astranaar"] = {
68388,
},
["Canon du donjon"] = {
68458,
},
["Energy Jump 2"] = {
68583,
},
["Forcecast Energy Jump 2"] = {
68584,
},
["Summon Arcane Detonation"] = {
68601,
},
["Arcane Detonation Trigger"] = {
68606,
},
["Arcane Detonation Targetting"] = {
68612,
},
["Déstabilisation"] = {
1219731,
},
["Appel de renforts"] = {
1259635,
},
["Arcane Puzzle Credit Forcecast"] = {
68681,
},
["Chevaucher un rat"] = {
68726,
},
["Invocation d'un assemblage arcanique"] = {
68990,
},
["Ecorché vif"] = {
68995,
84560,
},
["Chaos arcanique"] = {
68998,
406854,
406860,
},
["Barrage explosif"] = {
69009,
69011,
69012,
69019,
69263,
79567,
},
["Atonie"] = {
265427,
},
["Rappel Up Building"] = {
69213,
69214,
69215,
},
["Banzaï !"] = {
69282,
},
["Puissance nécromantique"] = {
69347,
69753,
},
["Ride Forsaekn Catapult"] = {
69434,
},
["Jeter la lance"] = {
215195,
},
["Evocation (Visual Only)"] = {
69659,
377714,
},
["Magie débridée"] = {
69762,
},
["Halls of Reflection Targeting"] = {
69843,
},
["Ride Vehicle [TEST]"] = {
69870,
},
["Greater Invis"] = {
69876,
69918,
},
["Téléportation vers le vaisseau ennemi"] = {
70104,
},
["Froid envahissant"] = {
370898,
381773,
431145,
},
["Guide de givre"] = {
92307,
},
["Rafale mystique"] = {
70127,
70128,
},
["Lien des ténèbres"] = {
139358,
},
["Lance de perforation"] = {
71443,
},
["Transport de tonneau"] = {
70350,
},
["Métamorphose : araignée"] = {
70410,
72106,
},
["Teleport Players on Reset"] = {
70446,
71284,
},
["Kaja’Cola"] = {
70483,
165334,
},
["Atterrissage brutal"] = {
156537,
231977,
},
["Ride Named Raptor"] = {
70925,
},
["Forcecast Ride Named Raptor"] = {
70926,
},
["Morsure vampirique"] = {
71837,
},
["Déserteur de donjon"] = {
71041,
144075,
},
["Vide de mana"] = {
388863,
388866,
388868,
},
["Ombres grouillantes"] = {
71861,
},
["Temps de recharge des donjons"] = {
71328,
},
["Pacte des Ténébrants"] = {
71336,
},
["Rage glaciale"] = {
71401,
71541,
},
["Éclair de sang du Crépuscule"] = {
71446,
71818,
341878,
},
["Éclaboussure d'Éclair de sang"] = {
71447,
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
["Entaille délirante"] = {
72261,
},
["Éclair de sang tourbillonnant"] = {
71899,
},
["Explosion de poison"] = {
97516,
},
["Plaie du chaos"] = {
357349,
},
["Fragment d’âme"] = {
1231086,
},
["Copie des dégâts"] = {
130211,
},
["Nightmare Portal Visual"] = {
76714,
},
["Instable"] = {
244638,
},
["Lien de sang"] = {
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
["Teleport Players on Victory"] = {
72340,
},
["Hallucination"] = {
72343,
72344,
},
["On Viewing Platform"] = {
72388,
},
["Sage forgé dans le givre"] = {
72416,
},
["Connaissance glaciale"] = {
72418,
},
["Portail : Dalaran"] = {
135253,
},
["Ride Twinbraid's Flying Machine"] = {
73573,
},
["Intimidé"] = {
328434,
},
["Poussière d’étoile"] = {
102173,
},
["Maîtrise"] = {
165824,
},
["Voile du ciel"] = {
74133,
74372,
74373,
79370,
},
["Pluie astrale"] = {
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
["Perturbation élémentaire"] = {
74208,
},
["Appel céleste"] = {
74355,
74362,
74364,
},
["Marque d'affaiblissement"] = {
74502,
74505,
},
["Puissance siphonnée"] = {
74507,
},
["Vague repoussante"] = {
74509,
},
["Déflagration du Crépuscule"] = {
74533,
},
["Palmes hydrodynamiques"] = {
74546,
},
["Sauvetage"] = {
235185,
},
["Subjuguer"] = {
151697,
},
["Horion stellaire"] = {
74791,
},
["Statue instantanée"] = {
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
["Inspiration"] = {
313388,
343591,
358837,
361950,
},
["Descente"] = {
218107,
},
["Invocation d'un Troll redoutable"] = {
74992,
},
["Invocation d'un Troll redoutable 2"] = {
75006,
},
["Le fou de Zalazane"] = {
75018,
},
["Bwonsamdi's Entrance Effect"] = {
75028,
},
["Bouclier de Zalazane"] = {
75099,
75223,
75497,
},
["Restes de Zalazane"] = {
75105,
},
["[DND] Travel Transform"] = {
75216,
},
["Piétinement réverbérant"] = {
360213,
},
["Ride Shark"] = {
75282,
},
["Sack Ride Shark"] = {
75406,
},
["Creator Ride Shark"] = {
75408,
},
["Monter"] = {
218204,
},
["Chaînes de malheur"] = {
75437,
75464,
95302,
95311,
},
["Crépuscule perforant"] = {
75456,
75458,
},
["Agilité écailleuse"] = {
75477,
75480,
},
["Frappe ascendante"] = {
342957,
},
["Rétribution divine"] = {
75592,
},
["Ruine délabrée"] = {
75609,
},
["Posture oméga"] = {
75622,
},
["Chevaucher le tigre de bac à sable"] = {
75648,
},
["Coup affaiblissant"] = {
387186,
},
["Entaille serpentine"] = {
233018,
235916,
},
["Blessure brûlante"] = {
346278,
391191,
1222970,
},
["Dummy Channel"] = {
145757,
},
["Arcanes distordues"] = {
76340,
79446,
},
["Mack Ride Samir"] = {
76346,
},
["Entaille arcanique"] = {
76392,
206641,
1231224,
},
["Malédiction de la nuée azur"] = {
76394,
},
["Rossée sauvage"] = {
409128,
},
["Portail : Hyjal"] = {
76597,
},
["Déflagration azur"] = {
76620,
403601,
},
["Invocation d'un visage tordu"] = {
76626,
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
["Pieds brûlants"] = {
393004,
},
["Préparez-vous au lancement !"] = {
77424,
},
["Marque des Magram"] = {
77567,
},
["Void Infusion Visual"] = {
77591,
77592,
},
["Portail du chaos"] = {
77607,
},
["Commande l'hippogriffe de Thal'darah"] = {
77630,
},
["Chevaucher l'hippogriffe de Thal'darah"] = {
77648,
},
["Pulsation de sonar"] = {
77675,
},
["Déflagration brûlante"] = {
412560,
},
["Broken Resolve"] = {
77843,
},
["À bord du chariot de Krom'gar"] = {
77848,
},
["Grignoteur caché"] = {
78392,
},
["Éruption stellaire"] = {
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
["Rayon solaire"] = {
420231,
420235,
421936,
422955,
},
["Forme de fantôme"] = {
78703,
78837,
},
["Zeppelin Formation Seat 7"] = {
78806,
},
["Bouclier de pointes d'élémentium"] = {
78835,
78859,
94660,
},
["Dévastation"] = {
434635,
434636,
},
["Torrent"] = {
368453,
},
["Concentration"] = {
106644,
110072,
},
["Bouclier d'énergie"] = {
79050,
},
["Consommer l’essence"] = {
196877,
196882,
},
["Ride Camera"] = {
79365,
},
["Prison de perle"] = {
79409,
},
["Prisonnier de la perle"] = {
79410,
},
["Puissance des kvaldirs"] = {
79507,
},
["Inspection"] = {
248712,
333717,
},
["Bioluminescence"] = {
79558,
},
["Barrière"] = {
300531,
},
["Générateur de puissance"] = {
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
["Annihilateur arcanique"] = {
79710,
},
["Signalement de la position"] = {
79719,
208197,
},
["Puissance convertie"] = {
79735,
},
["Jaillissement arcanique"] = {
79868,
384271,
384272,
401092,
412488,
},
["Éruption de magma"] = {
359051,
},
["Déplacement temporel"] = {
299139,
383031,
411023,
418085,
418086,
418091,
},
["Mort instantanée"] = {
233218,
},
["Puissance dérobée"] = {
241010,
},
["Vanguard Ride Vehicle"] = {
80632,
},
["Rayon lunaire"] = {
82109,
204066,
204069,
414613,
1270292,
},
["Suspension hyper-accélérée"] = {
80848,
},
["Éclats de cristal"] = {
216990,
},
["Montgolfière d'excursion de Serrelavis"] = {
80949,
},
["Flou"] = {
177566,
},
["Rhétorique"] = {
81427,
},
["Ride Camera - Seat 2"] = {
81617,
84687,
98709,
},
["Fracture"] = {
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
["Prière de la déesse de la lune"] = {
82169,
88813,
1270773,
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
["Biplan de la Ligue des explorateurs"] = {
82609,
},
["Gelé"] = {
219812,
},
["Sautez sur les drakes !"] = {
82779,
93807,
},
["Champ d'invisibilité"] = {
82820,
84348,
},
["Ride Rocket Rescue Balloon"] = {
82842,
},
["Brèche"] = {
203952,
203954,
},
["Téléportation 2"] = {
82916,
},
["Ride Tentacle"] = {
82996,
83040,
},
["Ride Vehicle (Kraken vs Neptulon) HORDE"] = {
83039,
},
["Disperser"] = {
237127,
237129,
},
["Vitesse de nage 65"] = {
83159,
},
["Seat 3"] = {
83376,
},
["Seat 4"] = {
83379,
},
["Extermination"] = {
229886,
229887,
229889,
1284932,
1284934,
1286276,
},
["Ettin's Mouth"] = {
83907,
},
["Ride Gargoyle"] = {
84006,
},
["Forcecast Ride Gargoyle"] = {
84007,
},
["Ride Bunny - Seat 2"] = {
84275,
},
["Sombre résurrection"] = {
332697,
},
["Ride Vehicle - Seat 4"] = {
84319,
},
["Ride Vehicle - Seat 5"] = {
84336,
},
["Entraves arcaniques"] = {
399025,
452448,
452451,
},
["Lash to the Mash"] = {
84447,
},
["Adhérence statique"] = {
351960,
},
["Ride Vehicle - Seat 1 - From Generic Reverse Cast"] = {
84683,
},
["Distorsion de phase"] = {
84737,
84838,
},
["Ride Tol Barad Vehicle"] = {
84754,
},
["Démantèlement"] = {
359282,
},
["Broiement gravitationnel"] = {
84952,
},
["Appel du ciel"] = {
90750,
90755,
},
["Sillage"] = {
87742,
236457,
},
["Vague de conquête"] = {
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
["Vague de victoire"] = {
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
["Téléportation vers Vashj'ir"] = {
85040,
},
["Watcher Ride Bunny"] = {
85160,
},
["Ride Watcher - Foot Seat"] = {
85286,
},
["Invocation de portail"] = {
400905,
},
["Décontamination"] = {
86106,
},
["Zone du Crépuscule"] = {
93553,
},
["Fusion Core Trample"] = {
86422,
},
["Regard furieux cramoisi"] = {
86572,
},
["Projectiles cristallins"] = {
86798,
86799,
},
["Énergie sauvage"] = {
86800,
232017,
232023,
389007,
},
["Champ de répulsion"] = {
166892,
},
["Gardien des sorts"] = {
86817,
},
["Invocation d'une jeune araignée"] = {
98895,
},
["Invocation de lycancrocs"] = {
87223,
87224,
},
["Invocation du Funécrâne"] = {
87225,
},
["Expulsion arcanique"] = {
87249,
385958,
1214081,
1223859,
1227631,
1242071,
1242088,
1283395,
},
["Gasping for Breath"] = {
87294,
87295,
},
["Fléchette de sarbacane"] = {
277409,
},
["Teleport Visual Only"] = {
87459,
164259,
430837,
444737,
},
["Attaque circulaire"] = {
221354,
221356,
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
["Feu des Arcanes"] = {
88007,
},
["Frappe de stase"] = {
88178,
},
["Poings imprégnés des Arcanes"] = {
88204,
},
["Ride Oaf"] = {
88277,
},
["Téléportation : Tol Barad"] = {
88342,
88344,
},
["Portail : Tol Barad"] = {
88345,
88346,
121860,
121861,
},
["Soins naturels"] = {
173406,
},
["Moisson"] = {
364319,
},
["Monde des esprits"] = {
96689,
98861,
},
["Uldum - Siphon Stars"] = {
89317,
},
["Rayon repousse-démons"] = {
89348,
},
["Amplificateur arcanique"] = {
89354,
140036,
},
["Calvaire"] = {
329786,
330896,
1283029,
},
["Unmasked"] = {
89425,
},
["Tir chargé"] = {
269099,
269100,
269429,
},
["Floraison"] = {
413544,
413547,
413617,
},
["Radieux"] = {
414307,
},
["Zone de rage"] = {
90385,
90932,
},
["Frappe lunaire"] = {
90435,
90437,
237632,
282487,
292673,
292700,
},
["Répulsion arcanique"] = {
90709,
392075,
},
["Lames ardentes"] = {
1245654,
},
["Découverte des faiblesses"] = {
107988,
109742,
109744,
},
["Amplifier la magie"] = {
91624,
},
["Générateur de puissance surchargé"] = {
91857,
91858,
},
["Retour arcanique"] = {
91879,
},
["Bouclier de l'invocateur"] = {
92001,
},
["Erratique"] = {
92002,
},
["Déflagration de vie"] = {
92402,
},
["Rayon de mort"] = {
134223,
134233,
136172,
136173,
},
["Bombe sonar"] = {
92553,
},
["Eclipse Visual (Lunar)"] = {
93431,
},
["Sables du temps"] = {
1247642,
1247667,
1247668,
1247699,
1254697,
},
["Empalement"] = {
1253879,
1265842,
1266621,
},
["Ride Sullah's Caravan"] = {
93649,
},
["Douleur insupportable"] = {
365126,
},
["Ride Vehicle - Wellson Boat Quest"] = {
94354,
},
["Life Blast [INTERNAL ONLY]"] = {
94471,
},
["Ride Vehicle"] = {
94507,
94586,
94587,
94672,
96812,
115560,
115631,
129862,
161545,
184568,
192056,
273368,
275701,
283807,
289030,
289331,
289332,
},
["Ride Vehicle - Seat 6"] = {
95240,
},
["Elementium Spike Shield"] = {
95333,
95334,
95336,
},
["Paralyze"] = {
95341,
95343,
95344,
},
["Purification des Arcanes"] = {
95393,
},
["Arcane Purgation - Threat Pulse"] = {
95394,
},
["Ride Vehicle - Seat 7"] = {
95396,
},
["Mélange instable"] = {
1246605,
},
["Ride Vehicle vashj'ir HORDE"] = {
95820,
},
["Ride Vehicle WITH WATER BREATHING"] = {
95830,
},
["Foudre en bouteille"] = {
277660,
},
["Mots incendiaires"] = {
235008,
},
["Vengeance de l’esprit"] = {
115549,
},
["Yeux de serpent"] = {
141967,
},
["Summoned Entrance Effect"] = {
96705,
},
["Brûlure tiki"] = {
96859,
96861,
},
["Feu focalisé"] = {
96882,
97213,
},
["Feu zanzili"] = {
96916,
},
["Ouverture d’une faille"] = {
97320,
},
["Appel d'un esprit"] = {
97152,
},
["Zone morte"] = {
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
["Appel du vol"] = {
135587,
135590,
},
["Chevaucher un Kobold avide"] = {
97418,
},
["Ride Vehicle - Seat 2"] = {
97641,
},
["Ride Vehicle - Seat 3"] = {
97656,
133312,
},
["Noyau instable"] = {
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
["Rayon du Crépuscule"] = {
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
["Chant pacifique"] = {
99109,
},
["Crépuscule distordu"] = {
99483,
},
["Lien des Arcanes"] = {
99295,
},
["Fracasser la porte"] = {
99302,
},
["Prison du Crépuscule"] = {
99561,
},
["Reflet de la lune"] = {
99619,
},
["Flamme-sort"] = {
99807,
134235,
},
["Reflux magique"] = {
99819,
},
["Pleine puissance"] = {
207972,
207973,
207974,
207975,
207976,
207977,
},
["Invocation d'un chancre"] = {
100053,
},
["Gonflé à bloc"] = {
100322,
},
["Invocation de puits de lune"] = {
100637,
100639,
},
["Colère de Tarecgosa"] = {
101085,
},
["Seated Reading"] = {
101059,
},
["Le Codex de Xerrath"] = {
101508,
},
["Fermeture du portail"] = {
374408,
},
["Rebond"] = {
230672,
},
["Remonter le temps"] = {
101591,
213220,
244632,
},
["Instantané temporel"] = {
101592,
},
["Lumière lunaire cinglante"] = {
101632,
},
["Bombe à distorsion"] = {
101984,
},
["Téléportation vers le sanctuaire draconique bleu"] = {
102126,
},
["Javelot de lune"] = {
102149,
102150,
102151,
102152,
},
["Yeux de la déesse"] = {
102181,
102605,
102606,
},
["Regard perçant d'Élune"] = {
102182,
102183,
},
["Trait lunaire"] = {
102193,
171336,
1261700,
1263137,
},
["Larmes d’Élune"] = {
102241,
102242,
102243,
102244,
},
["Brillance d’Élune"] = {
102258,
102259,
},
["Transfert bestial"] = {
102280,
},
["Earthen Ring Ride Vehicle"] = {
102322,
},
["Thrall Ride Vehicle"] = {
102323,
},
["Bénédiction du Vol de bronze"] = {
102364,
412830,
},
["Déflagration temporelle"] = {
102381,
177092,
257645,
393031,
395023,
418202,
436696,
},
["Lumière lunaire sombre"] = {
102414,
474658,
},
["Soutien lunaire"] = {
102472,
},
["Téléportation vers l’entrée"] = {
102564,
213344,
412024,
},
["Souffle infini"] = {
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
["Téléportation vers le sanctuaire draconique Rubis"] = {
102579,
},
["Evitement du serpent"] = {
102741,
},
["Maîtrise agile"] = {
102742,
},
["Hâte de la mangouste"] = {
102744,
},
["Trait de jade"] = {
103554,
},
["Fouet de jade"] = {
103555,
},
["Déflagration purificatrice"] = {
323195,
389443,
454605,
},
["Magifrappe"] = {
143431,
145563,
},
["Téléportation vers le sanctuaire draconique noir"] = {
103868,
},
["Colère d’Élune"] = {
103919,
105073,
105075,
},
["Eaux d’éternité"] = {
103952,
103954,
},
["Tir lunaire"] = {
104214,
104313,
104688,
423924,
},
["Jade Reversal"] = {
104681,
},
["Téléportation vers le sanctuaire draconique émeraude"] = {
104761,
},
["Téléportation vers le sanctuaire draconique Bronze"] = {
104764,
},
["Arc Magifrappe"] = {
104822,
105523,
105524,
},
["Drain d’essence"] = {
320861,
},
["Méditer"] = {
130088,
},
["Barrage de projectiles des Arcanes"] = {
105066,
105068,
},
["Main d’Élune"] = {
109546,
},
["Uncovered Spy Threat"] = {
105169,
},
["Arcane Sphere Passive Periodic"] = {
105217,
},
["Longe de rancher"] = {
105402,
},
["Quest - Teleport: Caverns of Time (LFD Compatible)"] = {
105394,
},
["Zen"] = {
105501,
},
["Temps volé"] = {
377510,
377511,
406543,
},
["Zone temporelle"] = {
376333,
455344,
},
["Présence de Nozdormu"] = {
411076,
411079,
},
["Source de magie"] = {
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
["Boucle temporelle"] = {
417352,
},
["Présence de Kalecgos"] = {
106026,
106029,
},
["Téléportation de tous les joueurs vers la canonnière"] = {
106051,
},
["Téléportation d’un joueur sur le dos d’Aile de mort"] = {
106054,
},
["Téléportation de tous les joueurs vers le Maelström"] = {
106058,
110758,
},
["Téléportation de tous les joueurs au camp de base du Repos du ver"] = {
106092,
},
["Téléportation de tous les joueurs vers le sommet du Repos du ver"] = {
106093,
},
["Téléportation d’un joueur à l’Œil de l’éternité"] = {
106094,
},
["Vacuité"] = {
1242492,
1242504,
},
["Ténèbres menaçantes"] = {
277578,
277580,
},
["Éclatement de la bulle"] = {
411643,
},
["Retour de bâton"] = {
370553,
},
["Chimère de doute"] = {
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
["Teleport Players - Azshara's Palace"] = {
107690,
},
["Teleport Players - Well of Eternity"] = {
107691,
109885,
},
["Annihilation des Arcanes"] = {
107865,
234728,
245263,
272930,
272931,
},
["Teleport Players - Courtyard Entrance"] = {
107934,
},
["Téléportation des joueurs au Surplomb d’Azshara"] = {
107979,
},
["Prestesse"] = {
107982,
109709,
109711,
109787,
109789,
109802,
109804,
},
["Juste à temps"] = {
428802,
},
["Téléportation d’un joueur au camp de base du Repos du ver"] = {
108202,
},
["Téléportation d’un joueur à la canonnière"] = {
108263,
},
["Téléportation d’un joueur au Maelström"] = {
108449,
110658,
},
["Teleport to PTR Encounter"] = {
108498,
108500,
},
["Altérer le temps"] = {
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
["Tir de lien"] = {
117526,
117553,
},
["Son du moteur"] = {
109654,
},
["Teleport Single - To Wyrmrest Summit"] = {
109835,
},
["Arme imprégnée des Arcanes"] = {
109886,
},
["Assassin's Sight Cosmetic"] = {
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
["Voyage dans le temps"] = {
228447,
},
["Bordée"] = {
268246,
268260,
288211,
288212,
288218,
290881,
1239486,
1239488,
},
["Portail vers le sommet de Kun-Lai"] = {
111194,
},
["Ressusciter le gardien"] = {
111242,
},
["Rituel purificateur"] = {
111690,
},
["Apparitions"] = {
112060,
},
["Barrage des esprits"] = {
125622,
},
["Présence menaçante"] = {
328205,
},
["Orbe de puissance"] = {
141681,
},
["Oubliette arcanique"] = {
113119,
},
["Ancestral Brewmaster Cosmetic"] = {
113124,
114955,
},
["Esprit accéléré"] = {
113682,
},
["Tourbillon d’illusion"] = {
113775,
},
["Bang éclair"] = {
113866,
},
["Esprits tourbillonnants"] = {
1301485,
},
["Foudroyer"] = {
216755,
},
["Rapidité merveilleuse"] = {
114061,
114062,
},
["Chevaucher un yack"] = {
114065,
114793,
305782,
},
["Charge de puissance"] = {
225101,
},
["A l’étude"] = {
114159,
},
["Ride Vehicle Seat 1"] = {
114186,
},
["Énergie pure"] = {
126973,
},
["Amélioration de la puissance d’attaque"] = {
114716,
},
["Amélioration de la puissance des sorts"] = {
114717,
},
["Tempête du Néant"] = {
114923,
114954,
114956,
},
["Chevaucher Raigonn"] = {
115022,
115023,
115085,
},
["Sparkles Visual"] = {
115088,
},
["Sphère de peur (passif)"] = {
115187,
},
["Spawn Visual"] = {
202679,
},
["Garde"] = {
1253255,
1328705,
},
["Embrasement de mana"] = {
115394,
218449,
},
["Mam’zelle Fanny"] = {
115605,
},
["Auntie Stormstout Cosmetic"] = {
115618,
},
["Gangréclair"] = {
1242355,
},
["Barrière d’annulation"] = {
115811,
115817,
115856,
120472,
163134,
},
["Surcharge de cobalt"] = {
115840,
},
["Trépassé"] = {
116260,
},
["Trépasser"] = {
216094,
216108,
},
["Cobalt vivant"] = {
116199,
},
["Explosion de mine de cobalt"] = {
116281,
},
["Angoisse"] = {
202443,
202446,
},
["Vélocité des Arcanes"] = {
116365,
116939,
},
["Canalisation d’énergie"] = {
116661,
},
["Canalisation"] = {
303076,
},
["Cascade d’énergie"] = {
119722,
},
["Jet d’eau"] = {
277604,
},
["Bouclier siphon"] = {
117716,
},
["Masse critique"] = {
201668,
},
["Aux frontières du réel"] = {
131498,
},
["Fragment de cristal de jade"] = {
117702,
},
["Flux stabilisant"] = {
117912,
},
["Annihilation totale"] = {
117914,
129711,
132232,
},
["Énergie disruptive"] = {
117944,
117945,
1221483,
1221484,
},
["Circuit fermé"] = {
117949,
},
["Souffle céleste"] = {
117960,
124947,
},
["Décharger"] = {
118299,
223579,
},
["La main leste"] = {
295108,
},
["Inversion de Résonance des Arcanes"] = {
118194,
},
["Activation"] = {
355419,
355676,
1229425,
},
["Énergies rayonnantes"] = {
118313,
122741,
},
["Bouclier mogu"] = {
121242,
},
["Échapper aux serres"] = {
118400,
},
["Éclair spirituel"] = {
151253,
},
["Sombre trait"] = {
317956,
},
["Météore gangrené"] = {
187121,
1322286,
1322288,
1322290,
},
["Giant Cave Bat Cosmetic"] = {
119319,
},
["Assiéger"] = {
1227331,
1227384,
1227472,
},
["Concentration de puissance"] = {
304951,
},
["Fusée pandashan"] = {
119432,
},
["Rage infinie"] = {
347519,
},
["Bouclier protecteur"] = {
119661,
},
["Ancien portail : Dalaran"] = {
121848,
221237,
228508,
},
["Barrage"] = {
173300,
},
["Piège repoussant"] = {
137744,
},
["Amplification"] = {
236628,
},
["Cascade"] = {
277190,
277191,
277197,
},
["Dissiper"] = {
209360,
214369,
227379,
232896,
233167,
},
["Lame de l’ombre"] = {
277524,
},
["Barrage au canon"] = {
257540,
257583,
257585,
280673,
280674,
280679,
},
["Scorbut"] = {
141962,
},
["Déflagration instable"] = {
1240199,
1263816,
},
["Vivacité"] = {
198923,
198924,
296086,
},
["Plan de la mort"] = {
140833,
},
["Vélocité des eauracles"] = {
122714,
},
["Portail : Garnison des Pandashan"] = {
122717,
138818,
},
["Portail : Dao Shan’ze"] = {
122726,
},
["Tempête céleste"] = {
138637,
1234752,
},
["Déstabiliser"] = {
157657,
163466,
352886,
359688,
372632,
408805,
},
["Ciel nocturne"] = {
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
235657,
258652,
},
["Résonance"] = {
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
["Graine du doute"] = {
324001,
},
["Décharge de force"] = {
125011,
211012,
},
["Don d'ambre"] = {
125021,
},
["Écrit de dissipation"] = {
125274,
},
["Balise d’ambre"] = {
125502,
},
["Déconstruction arcanique"] = {
125645,
},
["La Vengeance du marinier"] = {
125750,
},
["Carapace protectrice"] = {
219060,
},
["Prédation"] = {
126476,
},
["Pages emportées par le vent"] = {
126483,
},
["Prêt à frapper"] = {
126513,
},
["Double tir"] = {
325232,
},
["Invocation d’un familier arcanique"] = {
161986,
},
["Empressement"] = {
1231608,
},
["Crachat de venin"] = {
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
["Magie recouvrée"] = {
126936,
126940,
},
["Toucher de Nalak'sha"] = {
126966,
},
["Bâtonnets de douleur"] = {
127262,
},
["Magie chapardée"] = {
127281,
},
["Puissance irrésistible"] = {
127299,
},
["Anomalie catastrophique"] = {
127341,
132256,
},
["Tentacules énergétiques préhensiles"] = {
127362,
},
["Magie ancienne"] = {
127466,
},
["Destin partagé"] = {
387471,
1226842,
},
["Ancestral Brewmaster Cosmetic (Male Pandaren)"] = {
127600,
},
["Choc massif"] = {
1230144,
1231195,
1242095,
1242097,
},
["Piège à runes"] = {
139798,
},
["Add Counter"] = {
130090,
},
["Remove Add Counter"] = {
130094,
},
["Portail : Rosée-de-Miel"] = {
130696,
},
["Portail : Pao’don"] = {
130702,
},
["Voilé"] = {
205900,
212229,
212230,
},
["Voie du Serpent de jade"] = {
131204,
},
["Voie de la Brune d’Orage"] = {
131205,
},
["Voie des Pandashan"] = {
131206,
},
["Voie du roi mogu"] = {
131222,
},
["Voie du Soleil couchant"] = {
131225,
},
["Voie du Buffle noir"] = {
131228,
},
["Voie de la mitre écarlate"] = {
131229,
},
["Voie de la lame écarlate"] = {
131231,
},
["Voie du nécromancien"] = {
131232,
},
["Voie du compétiteur"] = {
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
["Tempête gangrenée"] = {
242985,
},
["Saut sur le mur"] = {
131496,
131497,
},
["Intensité des arcanes"] = {
375618,
},
["Grâce du vent"] = {
414607,
414609,
414610,
414614,
414615,
},
["Poussé par le vent"] = {
132019,
235021,
},
["Énergies déstabilisantes"] = {
132222,
},
["Oblitération"] = {
132275,
231257,
355357,
358619,
358622,
},
["Inversion de Horion des Arcanes"] = {
132294,
},
["Portail : Val de l’Éternel printemps"] = {
132620,
132622,
132624,
132626,
},
["Téléportation : val de l’Éternel printemps"] = {
132621,
132627,
},
["Réinitialisation des temps de recharge"] = {
132953,
134001,
138997,
138998,
},
["Zot !"] = {
133038,
},
["Piège de stase"] = {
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
["Dégâts explosifs"] = {
133059,
},
["Pris au piège"] = {
346027,
},
["Remonter"] = {
287293,
290338,
},
["Poigne d’agonie"] = {
1228030,
1228031,
},
["Rayon désintégrateur photoplasmique"] = {
133357,
133361,
},
["Discombobumorphanateur mégafantastique"] = {
133362,
},
["Puissance des mogu"] = {
138013,
138017,
},
["Aura de domination"] = {
174128,
},
["Expertise exquise"] = {
133630,
},
["Rayon de désintégration"] = {
1236979,
},
["Conduire la tempête"] = {
134048,
},
["Sauvage"] = {
137753,
},
["Désintégration"] = {
166002,
250443,
352833,
356995,
362056,
362355,
369093,
369503,
369819,
369841,
369842,
377214,
387189,
401718,
401801,
405392,
405423,
405457,
424128,
430825,
1236949,
1251649,
},
["Mine de mana saccage-soleil"] = {
134181,
},
["Faille de l’âme"] = {
134208,
},
["Flux de mana"] = {
134212,
},
["Death Beam Visual"] = {
134238,
136217,
},
["Déferlante d’ombre"] = {
277584,
},
["Bombe du Néant"] = {
134349,
134351,
134373,
},
["Douleur oculaire"] = {
134755,
140502,
196306,
},
["Casse-toi !"] = {
134772,
},
["Champ temporel : Lenteur"] = {
134858,
},
["Téléportation auprès de Bort"] = {
134917,
},
["Piétinement sismique"] = {
365961,
},
["Zone morte : gauche"] = {
135199,
},
["Tir enchanté"] = {
135220,
138781,
},
["Zone morte : droite"] = {
135223,
},
["Zone morte : arrière"] = {
135225,
159723,
},
["Bâtonnet à bélier"] = {
135271,
},
["Zone morte : avant"] = {
135361,
},
["Mauvaise haleine"] = {
253679,
},
["Corps reforgé"] = {
135529,
},
["Ame reforgée"] = {
135531,
},
["Esprit reforgé"] = {
135532,
},
["Puissance déchaînée"] = {
386735,
},
["Vision arcanique"] = {
227080,
},
["Analyse"] = {
136102,
224743,
329904,
},
["Détonation d’esprit"] = {
136486,
},
["Distorsion d’esprit"] = {
136506,
140433,
},
["Trait d’esprit"] = {
136509,
},
["Barrage cosmique"] = {
136752,
1263393,
1263632,
},
["Mort du dieu-mastodonte"] = {
136755,
},
["Charmer un hurleciel"] = {
136810,
},
["Explosion de limon"] = {
193938,
},
["Choc puissant"] = {
466836,
466837,
},
["Piégé"] = {
204195,
},
["Fortifié"] = {
157252,
},
["Changement d’âme"] = {
136947,
},
["Projection d’étoile"] = {
137139,
},
["Etoile déferlante"] = {
137129,
},
["Sentinelle"] = {
450387,
},
["Éclair chargé"] = {
220597,
368294,
},
["Ébranlement"] = {
183752,
218903,
},
["Tempus repit"] = {
137590,
},
["Surcharge !"] = {
213896,
},
["Crachement arcanique"] = {
137743,
},
["Magie dévorante"] = {
137746,
},
["Déflagration focalisée"] = {
204468,
204471,
204483,
209932,
},
["Piège de boules de feu"] = {
138001,
},
["Annulation de la magie"] = {
138004,
176476,
},
["Piège de dissipation"] = {
138005,
},
["Téléportation : île du Roi-tonnerre"] = {
138021,
138023,
},
["Déluge de météores"] = {
214553,
214560,
214561,
214564,
214565,
1264126,
1264129,
},
["Case active"] = {
138076,
},
["Anima instable"] = {
338730,
338783,
},
["Explosion d’anima"] = {
337210,
339450,
},
["Crépitement"] = {
390302,
},
["Vertex Color Gray (100%)"] = {
138394,
},
["Échange de matière"] = {
138609,
138613,
138615,
138618,
},
["Anvil Click Dummy"] = {
138805,
},
["Souffle de gangreflamme"] = {
1216512,
},
["Téléportation : garnison des Pandashan"] = {
138815,
},
["Choc de foudre"] = {
381816,
},
["Éruption de foudre"] = {
138834,
},
["Strike Anvil Cosmetic"] = {
138875,
},
["Trait de ruine"] = {
179101,
},
["Dagues de l’esprit"] = {
139107,
},
["Redistribution"] = {
139117,
139120,
139121,
},
["Génie"] = {
139133,
},
["Pioche du Reliquaire"] = {
139267,
},
["Champ de force"] = {
360403,
360404,
367354,
367356,
},
["Strabisme"] = {
139327,
},
["Portail : Cime Pourpre"] = {
139429,
},
["Portail : Promontoire de Cherchelaube"] = {
139434,
},
["Tempête de météores"] = {
139443,
139447,
},
["Téléportation vers Za’Tual"] = {
139553,
139984,
},
["Téléportation vers l’Ouragan des mers"] = {
139554,
},
["Téléportation vers la cour des Ossements"] = {
139556,
139987,
},
["Téléportation vers la Gouverne cramoisie"] = {
139557,
},
["Attraction de la tempête"] = {
139683,
139923,
},
["Bouclier à projectiles"] = {
139718,
},
["Heurt arcanique"] = {
139724,
139862,
139863,
139864,
139887,
139898,
167279,
},
["Rage de Megaera"] = {
139820,
139821,
},
["Énergie latente"] = {
1239675,
},
["Frappe cosmique"] = {
139791,
364902,
},
["Teleport All to Depths"] = {
139852,
},
["Ciblé : Échange de matière"] = {
139919,
},
["Ténèbres insoutenables"] = {
139964,
},
["Invocation d’un sha sangsue"] = {
139990,
},
["Diffusion"] = {
139991,
139992,
139993,
139994,
},
["Rayon chargé"] = {
140018,
},
["Activer toutes les enclumes"] = {
140027,
},
["Arcane Amplifier Visual"] = {
140028,
},
["Malfunctioning Arcane Amplifier Visual"] = {
140039,
},
["Amplificateur arcanique défectueux"] = {
140045,
},
["Téléportation vers la morne Lande"] = {
140099,
140756,
},
["Activer une enclume aléatoire"] = {
140111,
},
["Pointe du Néant"] = {
140178,
203593,
211476,
246091,
246092,
},
["Bridge Event"] = {
140186,
},
["Activer l’enclume la plus proche"] = {
140343,
},
["Entaille de la lune"] = {
140346,
},
["Désactiver toutes les enclumes"] = {
140350,
140545,
},
["Cessation"] = {
140513,
},
["Cessation téléportation"] = {
140512,
},
["Venin enchanté"] = {
140541,
223101,
},
["Volatilisé"] = {
209026,
},
["Regard furieux du titan"] = {
140748,
140750,
},
["Vase Artifact"] = {
141163,
},
["Artéfact de livre"] = {
141166,
},
["Artéfact de parchemin"] = {
141169,
},
["Caisse d’artéfacts"] = {
141194,
},
["Artifact Pickup - Normal (Visual Only)"] = {
141227,
},
["Artifact Pickup - Combo Bonus (Visual Only)"] = {
141289,
},
["Orbe de guérison"] = {
141688,
},
["Marque noire"] = {
142037,
},
["Cursed Pirate Visuals"] = {
142114,
},
["Chevaucher le tapecul"] = {
142347,
},
["Impact céleste"] = {
224689,
224694,
},
["Impulsion"] = {
194880,
214893,
215263,
357243,
357253,
357254,
},
["Rayon de stase"] = {
356031,
},
["Transfert instable"] = {
243245,
385082,
395730,
},
["Abyssal Hellfire Color Override"] = {
143325,
},
["Tournebroche"] = {
143429,
},
["Siphon d’essence"] = {
210684,
},
["Diminution"] = {
143666,
215891,
},
["Across the Dunes: Taxi - Begin Ride"] = {
144022,
},
["Soin calculé"] = {
144111,
149553,
},
["Explosion de tourelle"] = {
1223179,
},
["Larmes de Crocs-de-Lune"] = {
144579,
},
["Malédiction de Croc-de-Lune"] = {
144590,
},
["Crocs de la lune"] = {
144700,
},
["Absorption d’énergie"] = {
356093,
},
["Croc-de-Lune"] = {
213645,
},
["Magie interdite"] = {
145230,
145240,
},
["Champ temporel : Hâte"] = {
145293,
},
["Dragonnet de bronze"] = {
145319,
},
["Faveur d’Exurotus"] = {
145342,
},
["Anomalie temporelle"] = {
198156,
373861,
373862,
395555,
407617,
410608,
},
["Armure du mage"] = {
145442,
164309,
183079,
},
["Rune de puissance mogu"] = {
145458,
255476,
},
["Tempête de l’avant-garde"] = {
145767,
145771,
},
["Pensée amplifiée"] = {
146046,
1243557,
},
["Morsure de Yu’lon"] = {
146218,
},
["Cruel"] = {
146293,
},
["Maître céleste"] = {
146312,
},
["Impatient"] = {
146497,
},
["Annihiler"] = {
201427,
201428,
207631,
227518,
},
["Lame du Vide"] = {
1245414,
},
["Apparition"] = {
261373,
261374,
},
["Effondrement de faille"] = {
210688,
210750,
},
["Mod Damage Done 100%"] = {
147617,
},
["Verrouillage du temps"] = {
147813,
203957,
417866,
},
["Mitraillage"] = {
360391,
},
["L’union fait la force"] = {
351146,
352498,
352527,
358879,
},
["Visions extravagantes"] = {
148897,
},
["Pouvoir toxique"] = {
148906,
},
["Marque de salut"] = {
148908,
},
["Marqué"] = {
156225,
},
["Camouflé."] = {
149843,
},
["Camera Shake - Huge"] = {
150209,
166769,
},
["Blink"] = {
240081,
},
["Salve du Chaos"] = {
150441,
},
["Fragment du Vide"] = {
150749,
151075,
151077,
},
["Rayon du Vide"] = {
473728,
1213649,
1214595,
1242157,
1249001,
},
["Heurt massif"] = {
365870,
},
["Lacis"] = {
359945,
},
["Hache spirituelle"] = {
151312,
151323,
},
["Champ de suppression"] = {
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
["Téléportation : mine de la Masse-Sanglante"] = {
169762,
},
["Lumière réparatrice"] = {
152453,
},
["Magnévide"] = {
152752,
},
["Monture liée"] = {
152936,
152957,
},
["Affres de l’agonie"] = {
1232221,
},
["Magma instable"] = {
403311,
},
["Zone arcanique"] = {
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
["Monter sur la base de canon fer-noir"] = {
154071,
},
["Rayon"] = {
173303,
173304,
221153,
},
["Fureur rayonnante"] = {
299093,
},
["Chevaucher Sabot-de-Roche"] = {
154389,
},
["Chevaucher la huremère"] = {
154465,
},
["Biospores"] = {
154611,
},
["Marteau du gardien"] = {
154773,
154775,
154852,
},
["Fauchage"] = {
345447,
1223840,
1225823,
1226019,
1261679,
},
["Rayon affaiblissant"] = {
364030,
369983,
},
["Armer"] = {
348524,
},
["Target Vehicle"] = {
155702,
},
["Arcanes surpuissantes"] = {
155911,
177603,
},
["Pensées fluides"] = {
156150,
},
["Trouver la bête"] = {
156190,
},
["Colère des Arcanes"] = {
156234,
156238,
156239,
302270,
},
["Contrôle de véhicule"] = {
387931,
400594,
},
["Résonance destructrice"] = {
156673,
159200,
174106,
174116,
},
["Invocation d’aberration des Arcanes"] = {
156471,
},
["Étoile noire"] = {
1225452,
},
["Chevaucher le Blafard gargantuesque"] = {
156540,
},
["Débordement"] = {
156802,
224321,
224323,
422815,
422821,
},
["Larme de chaos"] = {
156967,
156968,
169028,
174754,
},
["Briser le sceau"] = {
368948,
},
["Onde de chaos"] = {
157002,
177288,
177289,
},
["Carapace du Vide"] = {
445262,
},
["Décharge chaotique"] = {
157240,
407399,
},
["Réverbérations"] = {
431615,
},
["Charge de déplaceur"] = {
157254,
},
["Réveil de pierre runique"] = {
157278,
158025,
},
["Nova de force"] = {
157316,
157327,
157349,
157353,
203090,
203139,
},
["Nova de force : Réplication"] = {
157357,
164240,
178416,
},
["Éclairs des Arcanes"] = {
157505,
157506,
157507,
157508,
169614,
169615,
271694,
},
["Domination de la terre"] = {
157548,
},
["Activation de rune de déplacement"] = {
157819,
},
["Guérison ango’rosh"] = {
157864,
157865,
},
["Chevaucher un brise-bête"] = {
158184,
},
["Couard"] = {
158263,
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
["Éclair aveuglant"] = {
324205,
364905,
},
["Explosion de cristal"] = {
158444,
243689,
396861,
432364,
},
["Marque du Chaos"] = {
158605,
158609,
},
["Fers"] = {
158619,
},
["Dissipation arcanique"] = {
1236627,
},
["Orbe du Chaos"] = {
158648,
},
["Réinitialisation"] = {
409349,
},
["Effondrement d’entité"] = {
158703,
158705,
},
["Entropie"] = {
1261684,
},
["Torsion de l’ombre"] = {
159145,
},
["Cyclone arcanique"] = {
159163,
167004,
},
["Démêler"] = {
1264378,
1264379,
},
["Assaut accéléré"] = {
159515,
},
["Vagues explosives"] = {
221235,
249403,
},
["Voie des Masse-Sanglante"] = {
159895,
},
["Voie de la Proue de fer"] = {
159896,
},
["Voie du vigilant"] = {
159897,
},
["Voie des cieux"] = {
159898,
},
["Voie du croissant de lune"] = {
159899,
},
["Voie du Rail sombre"] = {
159900,
},
["Voie de la verdure"] = {
159901,
},
["Voie de la Montagne brûlante"] = {
159902,
},
["Campagne de seigneur de guerre"] = {
159907,
159908,
159909,
159910,
159911,
159912,
159913,
159914,
},
["Célérité tellurique"] = {
160230,
160234,
},
["Déplacement oculaire"] = {
160252,
160258,
},
["Puissance tellurique"] = {
160267,
},
["Réplication"] = {
160324,
160341,
178406,
178407,
372425,
372426,
372429,
410026,
411659,
},
["Vortex arcanique"] = {
163321,
400576,
400577,
},
["Impulsion percutante"] = {
160367,
178418,
},
["Larry Test Polymorph Ancient"] = {
160396,
},
["Vents du Néant"] = {
160452,
277055,
381585,
},
["Larry Test Polymorph Portal"] = {
160660,
},
["Énergie caustique"] = {
161242,
},
["Vulnérabilité"] = {
383891,
},
["Corrosion rapide"] = {
160818,
},
["Sentinelle des Arcanes"] = {
193933,
382102,
},
["Fissure arcanique"] = {
161096,
388537,
388545,
388546,
388653,
454314,
},
["Siphon arcanique"] = {
224934,
227073,
1228100,
1228103,
1231540,
1231543,
1269151,
1269162,
},
["Marque d’annulation"] = {
161252,
172886,
},
["Crachat explosif"] = {
405599,
405601,
413068,
},
["Exterminer"] = {
196142,
203649,
},
["Lumière de la vérité"] = {
335059,
},
["Énergie débordante"] = {
161574,
161576,
161612,
163471,
173029,
},
["Portail"] = {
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
["Projection de magie : Arcanes"] = {
162186,
162397,
162398,
},
["Annihiliation astrale"] = {
162599,
},
["Pureté lunaire"] = {
282773,
282774,
},
["No'losh Spawn Cosmetics"] = {
162677,
},
["Arcana sauvage"] = {
162679,
162686,
162688,
},
["Cristallisation"] = {
162992,
396361,
402798,
402819,
433549,
439045,
450041,
450043,
},
["Imprégnation d’arme"] = {
327332,
327403,
327404,
327655,
327660,
327662,
},
["Distordu par les Arcanes"] = {
163289,
},
["Fragment arcanique"] = {
163359,
163360,
163365,
163382,
166192,
166194,
166195,
166196,
443763,
},
["Volatilité arcanique"] = {
163372,
163374,
163378,
166199,
166200,
166201,
166202,
},
["Pouvoir de domination"] = {
163472,
},
["Transfert de pouvoir"] = {
163517,
},
["Téléportation de l’Alliance"] = {
163627,
},
["Prisme"] = {
163686,
},
["Poussière scintillante"] = {
163706,
},
["Tir scintillant"] = {
163710,
},
["Colère des Arcanes : Déplacement"] = {
163988,
},
["Colère des Arcanes : Fortification"] = {
163989,
},
["Colère des Arcanes : Réplication"] = {
163990,
},
["Marqué : Déplacement"] = {
164004,
},
["Marqué : Fortification"] = {
164005,
},
["Marqué : Réplication"] = {
164006,
},
["Marque du Chaos : Déplacement"] = {
164176,
},
["Marque du Chaos : Fortification"] = {
164178,
},
["Marque du Chaos : Réplication"] = {
164191,
},
["Voile illusoire"] = {
164226,
},
["Nova de force : Déplacement"] = {
164232,
},
["Nova de force : Fortification"] = {
164235,
},
["Invocation d’une aberration des Arcanes déplacée"] = {
164299,
},
["Invocation d’une aberration des Arcanes fortifiée"] = {
164301,
},
["Invocation d’une aberration des Arcanes réplicante"] = {
164303,
},
["Détruire le portail"] = {
164541,
},
["Collapse Portal Force Cast"] = {
164555,
},
["Désintégration électromagnétique"] = {
164594,
164596,
},
["Frappe gangrenée"] = {
239276,
},
["Anomalie arcanique"] = {
165414,
1225330,
1225332,
1225563,
1225586,
},
["Larry Test Polymorph Turret"] = {
165444,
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
["Égide arcanique"] = {
165667,
214089,
},
["Sol instable"] = {
211750,
},
["Ride Vehicle (garrison toy)"] = {
166052,
},
["Polymorph"] = {
240134,
},
["Radiance aveuglante"] = {
166138,
},
["Attaque arcanique éclair"] = {
166397,
166398,
166399,
166404,
197797,
200248,
219536,
235833,
236704,
241069,
},
["Evolution parasitaire : Arcanes"] = {
166469,
},
["Faille démoniaque"] = {
214631,
},
["Floraison arcanique"] = {
166751,
},
["Frappe sauvage"] = {
277593,
},
["Torrent du néant"] = {
166797,
},
["Démon intérieur"] = {
390137,
},
["Instabilité arcanique"] = {
166872,
},
["Rayon-psy"] = {
167286,
},
["Lame d’exarque"] = {
166978,
},
["Fracassement"] = {
1235554,
},
["Coup des Arcanes"] = {
167186,
},
["Blessure arcanique"] = {
167200,
225857,
},
["Chevaucher la mère des couvées des ravageurs"] = {
167307,
},
["Aura d’illumination"] = {
167342,
203834,
203836,
},
["Passive Uber DoT"] = {
167347,
},
["Interagir avec le cristal de Vide"] = {
167462,
},
["Aux fers"] = {
167513,
167515,
167524,
},
["Frappe résonnante"] = {
167616,
204159,
204170,
},
["Projectile des Arcanes"] = {
167669,
},
["Infusion d’âme"] = {
317103,
317104,
},
["Chaîne-harpon"] = {
167882,
},
["Puissance"] = {
1249169,
},
["Atterrissage"] = {
377135,
},
["Revitalisation"] = {
358954,
368910,
397363,
},
["Mur des Arcanes"] = {
168089,
168098,
168099,
},
["Quête - Explosion de portail de mage, partie 2"] = {
168529,
},
["Force destructrice"] = {
168770,
175061,
},
["Portail : Bouclier-des-Tempêtes"] = {
168900,
176246,
176247,
},
["Larry Test Polymorph Saberon"] = {
168949,
},
["Prison temporelle"] = {
169235,
},
["Géode de puissance"] = {
169281,
172062,
},
["Portail : Fer-de-Lance"] = {
169294,
176243,
176244,
},
["Explosion de brise-siège"] = {
288372,
288374,
288379,
288380,
},
["Dévorer l’essence"] = {
198251,
367428,
},
["Téléportation : quais de Fer"] = {
169763,
},
["Téléportation : Auchindoun"] = {
169764,
},
["Téléportation : Orée-du-Ciel"] = {
169765,
},
["Téléportation : dépôt de Tristerail"] = {
169766,
},
["Téléportation : avant-poste envahi par la végétation"] = {
169767,
},
["Téléportation : terres sacrées d’Ombrelune"] = {
169768,
396131,
},
["Téléportation : sommet du pic Rochenoire"] = {
169769,
},
["Téléportation : Cognefort"] = {
169770,
},
["Téléportation : fonderie des Rochenoires"] = {
169771,
},
["Éclair des Arcanes d’Oru’kai"] = {
170212,
},
["Aura temporelle d’Oru’kai"] = {
170213,
},
["Désertion de mascotte"] = {
170616,
},
["Orbe du Vide"] = {
1236786,
},
["Éclair de Néant ardent"] = {
171030,
},
["Prison arcanique"] = {
171368,
171369,
171370,
174850,
238318,
238320,
238321,
238322,
238323,
},
["Croissant de lune"] = {
171592,
},
["Lecture"] = {
215272,
215278,
},
["Incantation de rapidité"] = {
382294,
},
["Costume de gelée"] = {
172003,
},
["Costume de goule"] = {
172008,
},
["Costume d’abomination"] = {
172010,
},
["Costume de geist"] = {
172015,
},
["Costume d’araignée"] = {
172020,
},
["Déflagration cristalline"] = {
172077,
172108,
172109,
},
["Salve de mana"] = {
172111,
172112,
1245611,
1245612,
1245615,
1245618,
},
["Chevaucher le Rylakinator de Sombreflux-3000"] = {
172326,
},
["Vents furieux"] = {
221204,
},
["Utiliser les commandes du canon"] = {
172340,
},
["Stérilisation"] = {
208501,
214583,
},
["Monter l’étoile de Fer"] = {
283274,
},
["Annulation"] = {
404705,
},
["Tremblement"] = {
1287402,
},
["Fil de détente"] = {
1242834,
},
["Portail : Talador"] = {
173163,
},
["Zap !"] = {
247424,
1294992,
1294995,
},
["Décharge volatile"] = {
277511,
},
["Sol chargé"] = {
368476,
368715,
},
["Renversement d’anneau"] = {
173500,
174144,
},
["Pluie de gangrefeu"] = {
1215200,
},
["Alignement céleste"] = {
194223,
383410,
390381,
},
["Marque de sentinelle"] = {
173641,
},
["FRAPPE DE ROLKOR"] = {
173834,
},
["Cristal runique : Arcanes"] = {
173948,
173955,
},
["Cristal runique : âmes"] = {
173989,
},
["Cristal runique : nova des arcanes"] = {
174019,
},
["Gangrenova"] = {
474240,
},
["Fontaine du néant"] = {
174434,
174437,
},
["Téléportation de transcendance (visuel uniquement)"] = {
174542,
},
["Dégâts arcaniques"] = {
174576,
},
["Invoquer une arme fantasmatique"] = {
174608,
},
["Sphères arcaniques"] = {
174755,
174756,
},
["Griffe noire de Sethe"] = {
174822,
},
["Collier en dents de garn"] = {
174823,
},
["Tempête instable"] = {
174976,
174981,
},
["Arme enchantée"] = {
175007,
},
["Lacération des Arcanes"] = {
175270,
},
["Suppression en arc"] = {
175279,
},
["Guérison arcanique"] = {
175535,
},
["Epuisée !"] = {
175602,
},
["Flèche arcanique"] = {
175641,
399033,
417699,
},
["Rune de désintégration"] = {
175648,
175654,
1236711,
},
["Rune de déconstruction"] = {
175899,
},
["Triple frappe"] = {
413487,
413489,
},
["Brise-volonté"] = {
1264367,
},
["Sables piquants"] = {
176119,
176461,
177462,
},
["Téléportation : Fer-de-Lance"] = {
176242,
},
["Téléportation : Bouclier-des-Tempêtes"] = {
176248,
},
["Fin des temps"] = {
176439,
},
["Une anomalie du temps"] = {
176459,
},
["Ondulations temporelles"] = {
176464,
},
["Supernova des Arcanes"] = {
176642,
},
["Attraction du Néant"] = {
176646,
176647,
176684,
},
["Champ d’énergie"] = {
176778,
},
["Champ de douleur"] = {
176784,
},
["Portail : A’shran"] = {
176792,
},
["Folie de Flopboum"] = {
176903,
},
["Bracelet de Bajheric"] = {
176912,
},
["Hibiscus épineux sempervirent"] = {
176914,
},
["Enigme perpétuelle de Pajeet-Nov"] = {
176917,
},
["Statue d’elekk en bronze"] = {
176928,
},
["Croc formidable"] = {
176935,
},
["Relique de sang formidable"] = {
176937,
},
["Réceptacle de fatalité formidable"] = {
176939,
},
["Orbe de putrescence formidable"] = {
176941,
},
["Encensoir de foi formidable"] = {
176943,
},
["Granule de la montagne"] = {
176974,
},
["Champignon vivant immaculé"] = {
176978,
},
["Cœur de la fureur"] = {
176980,
},
["Idole du cœur de pierre"] = {
176982,
},
["Médaillon de massacreur de Cœur-Noir"] = {
176984,
},
["Trophée charnu de l’Epine-de-Dragon"] = {
177035,
},
["Destin équilibré"] = {
177038,
},
["Battement de cœur de Tectus"] = {
177040,
},
["Esprits hurleurs"] = {
177042,
},
["Ame hurlante"] = {
177046,
},
["Œil scrutateur"] = {
177053,
},
["Haut-fourneau"] = {
177056,
},
["Couine couine"] = {
177060,
},
["Scorie torrentielle"] = {
177083,
},
["Vapeur purificatrice"] = {
177087,
},
["Coups de marteau"] = {
177099,
},
["Ca craque !"] = {
177103,
},
["Incandescence de l’archimage"] = {
177159,
177160,
177161,
},
["Incandescence supérieure de l’archimage"] = {
177172,
177175,
177176,
},
["Défenseur sha’tari"] = {
177193,
177194,
},
["Marque de chasseur de têtes"] = {
177203,
},
["Tissemâne"] = {
1219037,
1219040,
1219052,
1219053,
1239988,
},
["Tremblement de la caméra - Grand"] = {
177317,
},
["Costume de fantassin kor’kron"] = {
177656,
177657,
},
["Costume d’orc chanteguerre"] = {
178306,
178307,
},
["Énergie du Néant"] = {
178468,
224154,
224155,
},
["Invocation d’armement des Arcanes"] = {
178582,
},
["Retraite arcanique"] = {
178590,
178591,
},
["Aura affaiblissante"] = {
178596,
},
["Téléportation changeante"] = {
178769,
},
["Consumer l’âme"] = {
1266301,
},
["Ride Vehicle [DNT]"] = {
354239,
355216,
},
["Protection radieuse"] = {
179005,
179015,
},
["Rune d’empressement"] = {
179092,
179093,
388334,
388335,
},
["Jaillissement d’énergie"] = {
195516,
195523,
365835,
},
["Tourbillon de glaives"] = {
179225,
},
["Faille de mana"] = {
179500,
235903,
235904,
235905,
},
["Recherche de magie"] = {
179751,
},
["Commandes du canon du port"] = {
179666,
},
["Énergie de la ligne tellurique"] = {
231950,
},
["Afflux des Arcanes"] = {
179678,
},
["Gangre-immunité : Magie"] = {
179752,
},
["Prison des Arcanes"] = {
179809,
},
["Rayon de mana focalisé"] = {
179818,
},
["Siphon de mana"] = {
179996,
1255199,
1255209,
},
["Téléportation - Caveau"] = {
180029,
},
["Absorption de mana"] = {
230218,
},
["Larry Test Polymorph Dreadlord"] = {
180427,
},
["Fléau de la Légion"] = {
180707,
},
["Trahison"] = {
457030,
},
["Larry Test Polymorph High Arakkoa Warrior"] = {
180772,
},
["Éruption d’arcanes"] = {
180816,
216946,
216948,
216960,
365265,
365350,
365362,
453326,
474338,
1227550,
},
["Barrage gangrené"] = {
192991,
211052,
211053,
222703,
222707,
258925,
258926,
},
["Énergie déchaînée"] = {
180908,
180909,
},
["Transfert de phase"] = {
181138,
1218148,
1220679,
},
["Sables instables"] = {
393043,
},
["Traquenard instable"] = {
181378,
181379,
181380,
},
["Croc de mana"] = {
181383,
209515,
209516,
},
["Surplus de mana"] = {
181438,
181439,
},
["Toucher résonnant"] = {
181442,
},
["Tempête lunaire"] = {
181445,
181446,
181449,
298992,
298993,
1253733,
1253734,
},
["Noyau exposé"] = {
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
["Drain d’énergie"] = {
181500,
181502,
181503,
212103,
},
["Enchantement glorieux !"] = {
181551,
},
["Visée gangrenée"] = {
434404,
438973,
},
["Larry Test Polymorph - Iskar - Outcast"] = {
181762,
},
["Festin d’âmes"] = {
1232310,
1237270,
},
["Orbe instable"] = {
303118,
303132,
},
["Charge de gangrebrasier"] = {
182051,
182997,
184247,
190161,
},
["Lien temporel"] = {
419511,
419512,
},
["Appel de la Légion"] = {
1237707,
1249771,
},
["Morsure des Arcanes"] = {
182566,
232971,
},
["Game Object Despawn Periodic"] = {
182641,
},
["Manavore"] = {
278326,
338834,
1277738,
1295135,
},
["Game Object Despawn Effect"] = {
182669,
},
["Éclairer"] = {
182756,
},
["Vol d’énergie"] = {
182835,
},
["Extraire le mana"] = {
182837,
},
["Regard des Arcanes"] = {
182894,
},
["Dures leçons"] = {
182952,
},
["Discipline stricte"] = {
182960,
},
["Emprisonnement gangrené"] = {
226382,
},
["Arcanum de force"] = {
183098,
183099,
},
["Vigueur de l’augure"] = {
183120,
},
["Torrent déchaîné"] = {
346411,
346413,
},
["Défense arcanique"] = {
183409,
197868,
},
["Modification des dégâts infligés de -25%"] = {
183467,
},
["Vivacité d’esprit"] = {
183495,
},
["Puissance contrariante"] = {
183497,
},
["Tonique mystère pétillant"] = {
183503,
},
["Larry Test Polymorph Fel Siege Cannon"] = {
183530,
},
["Zapotron 9000"] = {
183621,
},
["Etoiles filantes"] = {
202497,
},
["Anti-matière"] = {
364904,
},
["Signe de l’Étoile noire"] = {
183924,
},
["Contenance de la tyrannie"] = {
183926,
},
["Vol d'Anzu"] = {
183931,
},
["Coups dévorants"] = {
183941,
},
["Explosion de cauchemar"] = {
277588,
},
["Énergie résiduelle"] = {
298220,
},
["Éclat lunaire primordial"] = {
184196,
},
["Météores primordiaux"] = {
184207,
},
["Lame du chaos"] = {
184236,
},
["Miroir brûlant"] = {
184271,
184272,
184273,
184274,
},
["Consumer l’esprit"] = {
1226303,
1226306,
1226355,
1226436,
1248698,
1248699,
1248701,
},
["Coercition"] = {
348096,
},
["Ame instable"] = {
201521,
},
["Chute de météores"] = {
1253391,
},
["Déflagration oculaire"] = {
359359,
},
["Marque du pisteur"] = {
184969,
},
["Éruption instable"] = {
359689,
360730,
360734,
360737,
367109,
},
["Chains of Despair Vehicle Detector"] = {
185516,
},
["Présence imposante"] = {
185541,
185544,
185610,
},
["Violente éruption"] = {
405383,
407507,
},
["Dissipation de chaînes de désespoir"] = {
185624,
},
["Eternuement des Arcanes"] = {
185755,
},
["Écrasement de mana"] = {
185761,
},
["Mana imprégné"] = {
185765,
},
["Faim de mana"] = {
185863,
185864,
},
["Soif de mana"] = {
185868,
},
["Souffle de Sénégos"] = {
186071,
186074,
186078,
186120,
},
["Champion de Sénégos"] = {
186083,
},
["Hyper-charge"] = {
186229,
},
["Afflux de Vide"] = {
1243637,
1246160,
},
["Téléportation des joueurs à la victoire"] = {
186426,
},
["Lanceur de glaives"] = {
186495,
},
["Explosion de charge"] = {
186513,
203706,
241984,
},
["Tir de baliste"] = {
1266387,
},
["Flammes d'Argus"] = {
253097,
},
["Chaos accablant"] = {
187204,
},
["Énergie crépitante"] = {
246224,
},
["Téléportation : citadelle des Flammes infernales"] = {
187328,
},
["Téléportation : jungle de Tanaan (Alliance)"] = {
187329,
},
["Téléportation : jungle de Tanaan (Horde)"] = {
187330,
},
["Frapper l’âme en peine"] = {
187334,
},
["Barrage du chaos"] = {
187394,
387985,
1230298,
},
["Gangrechaos"] = {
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
["Ascendance d’Aegwynn"] = {
187677,
},
["NLC Fight Pacing Tester"] = {
187712,
},
["Flamme chaotique"] = {
187773,
},
["Effondrement catastrophique"] = {
337337,
},
["Rebond des Arcanes"] = {
196028,
210817,
},
["Projectile faë"] = {
188046,
},
["Grâce mortelle"] = {
188091,
},
["Ruée fulgurante"] = {
192611,
223107,
290323,
290332,
394564,
418625,
1223076,
1223080,
},
["Téléportation vers le bastion Gangrâme"] = {
210920,
},
["Tempête spectrale"] = {
189726,
},
["Retraite vengeresse"] = {
218205,
},
["Costume de gargouille"] = {
191210,
},
["Costume de nérubien"] = {
191211,
},
["Costume de nécrophage"] = {
191208,
},
["Décharge d’énergie des Arcanes"] = {
191343,
},
["Attraction gravitationnelle"] = {
205984,
214167,
214335,
},
["Chatoiement"] = {
191738,
212653,
228524,
236645,
1294067,
},
["Ames tourbillonnantes"] = {
192032,
},
["Explosion d’âme"] = {
1226091,
1226095,
1226117,
1297432,
1297433,
},
["Tornade mystique"] = {
192675,
304172,
304175,
304176,
},
["Jaillissement"] = {
213979,
221209,
221210,
221211,
},
["Coup double"] = {
413473,
413474,
},
["Teleport: Stormshield Hold (PvP Zone)"] = {
193626,
},
["Teleport: Warspear Outpost (PvP Zone)"] = {
193627,
},
["Malédiction de la sorcière"] = {
193698,
193700,
193712,
193716,
193717,
193720,
194197,
},
["Égide d’Aggramar"] = {
194043,
},
["Téléportation : hall du Gardien"] = {
214991,
216920,
},
["Téléportation : vendeurs JcJ de Bouclier-des-Tempêtes"] = {
193807,
},
["Téléportation : vendeurs JcJ de Fer-de-Lance"] = {
193808,
},
["Perdu dans le temps"] = {
203935,
},
["Flaque de limon"] = {
193942,
194006,
},
["7.0 Stalker's Mark Special Loot - JPCH"] = {
194028,
},
["Gravité"] = {
213038,
213039,
213040,
},
["Faux cosmique"] = {
194216,
194218,
},
["Eliminer"] = {
244994,
245525,
},
["Piège d’énergie"] = {
194845,
194848,
194863,
194867,
},
["Lâche"] = {
194958,
},
["Tour de garde d’A’shran"] = {
194961,
},
["Piège gangrené"] = {
235959,
},
["Puissant heurtoir"] = {
277648,
},
["Contre-mesure"] = {
1298988,
},
["Larry Test Polymorph Blue Jewel"] = {
195257,
},
["Énergie du Puits de la nuit"] = {
195362,
214572,
},
["Rune brisée"] = {
195474,
228391,
},
["Téléportation à la Couronne"] = {
195549,
},
["Invocation de portail de mage"] = {
195555,
},
["Quarantaine"] = {
195791,
195804,
195808,
195820,
195846,
},
["Fin de quarantaine"] = {
195826,
},
["7.0 Stalker's Mark Special Loot Bomb- JPCH"] = {
195990,
},
["Protocole de suppression"] = {
196047,
196068,
196070,
196072,
196074,
196213,
},
["Appel des âmes"] = {
1235213,
},
["Force de purification"] = {
196088,
196115,
},
["Pile de tambours du tonnerre"] = {
196131,
},
["Trait démoniaque"] = {
196300,
},
["[PH] Mana Missile"] = {
196336,
},
["Sort-lié"] = {
196347,
},
["[PH] Arcane Nova"] = {
196359,
},
["Contrecoup des Arcanes"] = {
211773,
},
["Surcharge de mana"] = {
196392,
1237718,
},
["Eradication"] = {
224943,
},
["Lien magique"] = {
196515,
},
["Consomption de flétrissement"] = {
196549,
215884,
},
["Magie volatile"] = {
196562,
196570,
196764,
215859,
444966,
},
["Explosion d’âmes"] = {
307023,
},
["Bélier de combat"] = {
196641,
},
["Kodo de combat"] = {
196642,
},
["Résonance magique"] = {
196665,
},
["Lien du Néant"] = {
196789,
196804,
196805,
196824,
},
["Désolation des Arcanes"] = {
196807,
217986,
217995,
218000,
},
["Pas de quartier"] = {
196885,
198324,
198330,
228631,
228632,
228633,
},
["Métamorphose : poisson"] = {
197105,
197109,
197110,
254177,
},
["Trait de mana"] = {
197397,
389583,
},
["Siphon tellurique"] = {
197413,
197417,
1285925,
},
["Activation d’urgence"] = {
197440,
197441,
},
["Protection de gardien"] = {
197456,
},
["Morsure de la reine"] = {
197493,
},
["Influence astrale"] = {
197524,
},
["Éruption gangrenée"] = {
211881,
},
["Auspice funeste"] = {
1253676,
1264087,
1265768,
},
["Regard du prédateur"] = {
197736,
},
["Sursis"] = {
392663,
},
["Marque runique"] = {
1224801,
1225792,
1225796,
},
["Bouclier temporel"] = {
198111,
},
["Ondes temporelles"] = {
198116,
},
["Tourment des faibles"] = {
198151,
},
["Puissance concentrée"] = {
198155,
},
["Invisibilité de masse"] = {
198158,
327659,
327872,
327876,
328503,
333103,
414664,
},
["Réveil de la foudre"] = {
198186,
},
["Indigne"] = {
355951,
},
["Trait gangrené"] = {
240921,
},
["Crachat gangrené"] = {
1214545,
},
["Téléportation : la Sylverêve"] = {
199549,
204983,
},
["Orbe de protection"] = {
412997,
412999,
},
["Frappes de transfert"] = {
199812,
},
["Fortification arcanique"] = {
199861,
199865,
},
["Venin du Néant"] = {
200024,
200040,
},
["Boulet de gangrecanon"] = {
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
["Emprisonnement"] = {
1233620,
1234547,
},
["Téléportation : Chemin du Rêve"] = {
200083,
200085,
205045,
206989,
213309,
},
["Téléportation vers le rivage"] = {
234325,
234328,
},
["Téléportation : tanière d’Ursoc"] = {
200117,
},
["Téléportation : sanctuaire d’Ursoc"] = {
200164,
},
["Ange gardien"] = {
345201,
},
["Toile enchevêtrée"] = {
200227,
200237,
200284,
248588,
248590,
248591,
},
["Explosion phasée"] = {
200256,
219534,
235836,
},
["Invocation d’un serviteur arcanique"] = {
200260,
230931,
231261,
},
["Pluie d’étoiles"] = {
204402,
213632,
278120,
1299372,
1299375,
1299376,
},
["Bouclier de mana volé"] = {
200773,
},
["Sorcelame sacrenuit"] = {
200779,
},
["Bâton sacrenuit"] = {
200795,
},
["Bouclier sacrenuit"] = {
200797,
200823,
},
["Entaille du chaos"] = {
200930,
222623,
},
["Zap arcanique"] = {
201021,
420138,
1215977,
1236263,
1249818,
1250553,
1278882,
},
["Digne"] = {
355794,
},
["Excès d’énergie"] = {
201416,
1254596,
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
["Téléportation à Niskara"] = {
201674,
201678,
},
["Sigil de supplice"] = {
1225303,
},
["Ciel"] = {
280528,
281433,
},
["Seigneur des étoiles"] = {
279709,
},
["Flamboiement stellaire"] = {
202347,
1223420,
},
["Communion astrale"] = {
202359,
400636,
450598,
},
["Bénédiction des anciens"] = {
202360,
},
["Guerrier d’Elune"] = {
202425,
},
["Ether énergique"] = {
202611,
},
["Téléportation au Trône de glace"] = {
202645,
205923,
},
["Bénédiction d’Elune"] = {
202737,
},
["Demi-lune"] = {
202768,
274282,
373255,
},
["Fureur d’Élune"] = {
202770,
281871,
365640,
373269,
394111,
},
["Pleine lune"] = {
202771,
274283,
373258,
1283447,
1283448,
1327569,
},
["Vivacité de velours"] = {
202836,
},
["Désespérance"] = {
202866,
},
["Puissance de l’étoile"] = {
202942,
},
["Bombe de force"] = {
202974,
202975,
},
["Puissance de Goldrinn"] = {
394046,
},
["Eradication arcanique"] = {
202998,
210025,
},
["Croc de Goldrinn"] = {
203001,
394047,
},
["Division arcanique"] = {
203011,
210026,
},
["Conduite personnalisée de véhicule"] = {
203032,
},
["Détonation de force"] = {
203087,
},
["Larry Test Polymorph Morag Brute"] = {
203113,
281383,
},
["Mana instable"] = {
203148,
220871,
220872,
220875,
227502,
},
["Destruction du conduit"] = {
1239141,
},
["Déflagration accélérée"] = {
203176,
},
["Éclats de temps"] = {
203254,
},
["Rupture de mana"] = {
203704,
206749,
},
["Dissipation d’illusions"] = {
203750,
},
["Piloter le bateau de Jandvik"] = {
203764,
},
["Scission du temps"] = {
203833,
},
["Siphon d’esprit"] = {
319563,
},
["Téléportation : domaine des moines"] = {
203876,
},
["Invocation d’éclat de temps"] = {
203881,
},
["Terre consacrée"] = {
402254,
403724,
414554,
414555,
419277,
419280,
419281,
},
["Arcanentaille"] = {
204275,
205200,
},
["Fragments cristallins"] = {
204292,
},
["Morsure déchaînée"] = {
204339,
},
["Déflagration runique"] = {
204351,
},
["Longe arcanique"] = {
204529,
204531,
211659,
214966,
214977,
},
["Fragments acides"] = {
214654,
},
["Téléportation : hydromellerie d’Aegira"] = {
204401,
},
["Drain d’orbe"] = {
204487,
},
["Voltigeur"] = {
221171,
},
["Ride Vehicle (Cancel Shapeshift)"] = {
204749,
},
["Vague d’énergie"] = {
204766,
1237011,
1237725,
},
["Ride Sea Giant Vehicle"] = {
204821,
},
["Protection des Arcanes"] = {
204870,
240706,
},
["Furie arcanique"] = {
204935,
304180,
},
["Familier arcanique"] = {
205022,
210126,
},
["Chargé à bloc"] = {
205032,
216933,
},
["Erosion"] = {
205039,
210134,
},
["Tourbillon destructeur"] = {
232208,
232211,
},
["Lance gangrenée"] = {
206966,
},
["Téléportation : bastion du Freux"] = {
205373,
426400,
},
["Téléportation : fourré Sombrecœur"] = {
205374,
},
["Téléportation : Œil d’Azshara"] = {
205376,
},
["Téléportation : salles des Valeureux"] = {
205377,
},
["Téléportation : repaire de Neltharion"] = {
205379,
},
["Téléportation : catacombes de Suramar"] = {
205390,
},
["Téléportation : Gueule des âmes"] = {
205392,
},
["Téléportation : fort Pourpre"] = {
205394,
},
["Téléportation : caveau des Gardiennes"] = {
205395,
},
["Téléportation : palais de Suramar"] = {
205397,
},
["Téléportation : Cauchemar d’émeraude"] = {
205399,
},
["Conjonction majeure"] = {
205408,
},
["Signe astrologique : crabe"] = {
205429,
},
["Signe astrologique : loup"] = {
205445,
},
["Explosion stellaire"] = {
205486,
},
["Miasme"] = {
358634,
},
["Enchaînement gangrâme"] = {
205646,
},
["Orbe temporel"] = {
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
["Déchargé"] = {
205886,
},
["Exosquelette imprégné"] = {
205947,
},
["Larry Test Polymorph Nymph"] = {
206098,
},
["Possession de Jeremy"] = {
206124,
},
["Champ d’arrêt du temps"] = {
206228,
211832,
},
["Nova d’énergie"] = {
206358,
},
["Gangreflamme"] = {
403273,
},
["Enchaînement du chaos"] = {
236237,
},
["Ecoulement arcanique"] = {
206488,
208875,
},
["Entaille résonnante"] = {
206574,
206580,
207261,
219617,
},
["Particules chronométriques"] = {
206607,
},
["Libération temporelle"] = {
206608,
206609,
206610,
},
["Explosion temporelle"] = {
206612,
206613,
206614,
214049,
214050,
219982,
219984,
376679,
385476,
431695,
431698,
},
["Résonance du Puits de la nuit"] = {
211452,
},
["Summon Haste Add"] = {
206697,
206699,
},
["Summon Slow Add"] = {
206698,
206700,
},
["Pluie cinglante"] = {
206959,
},
["Rage purificatrice"] = {
206821,
},
["Tir de barrage inconstant"] = {
206912,
208839,
209279,
},
["Armure des Arcanes"] = {
206952,
221510,
},
["Téléportation : mont Hyjal"] = {
206987,
206988,
228274,
},
["Vitesse : réduite"] = {
207011,
},
["Vitesse : normale"] = {
207012,
},
["Vitesse : élevée"] = {
207013,
},
["Projection de tachyons"] = {
207063,
},
["Vie écourtée"] = {
207100,
},
["Déclin"] = {
207108,
323438,
},
["Destruction purificatrice"] = {
207141,
207328,
},
["Distorsion du Puits de la nuit"] = {
207228,
207234,
220925,
228335,
},
["Dernier acte de Belo’vir"] = {
207283,
},
["Entrave des Arcanes"] = {
207278,
},
["Regard immobilisant"] = {
207488,
},
["Décalage temporel"] = {
207300,
225766,
225767,
225768,
225769,
225770,
225771,
225772,
419596,
},
["Essence volée"] = {
1248061,
},
["Décret de la reine"] = {
299250,
},
["Pierre de sort de Kel’danath"] = {
207404,
224552,
224553,
},
["Nova du Vide"] = {
1234195,
},
["Temp Cleansing Orb Visual"] = {
207435,
},
["Surcharge chronométrique"] = {
207491,
},
["Expulsion d’énergie"] = {
216763,
216779,
},
["Initialize - Normal"] = {
207821,
},
["Trigone majeur"] = {
207831,
},
["Conjonction"] = {
207832,
},
["Libération chronométrique"] = {
208061,
},
["Couvre-bras d’assaut de Rhonin"] = {
208081,
},
["Percée"] = {
277571,
1239405,
},
["Invocation d’un vortex"] = {
208554,
},
["Téléportation : boss changeforme"] = {
208587,
},
["Téléportation : boss arbre maléfique"] = {
208588,
},
["Téléportation : boss dragon de pestilence"] = {
208591,
},
["Téléportation : boss des dragons du Cauchemar"] = {
208592,
},
["Téléportation : boss Xavius"] = {
208593,
},
["Téléportation : boss Cénarius"] = {
208594,
},
["Téléportation : boss Ursoc"] = {
208595,
},
["Écho"] = {
364343,
364446,
384092,
},
["Anneau arcanétique"] = {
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
["Téléportation : scorpion de cristal"] = {
208660,
},
["Téléportation : anomalie chronomatique"] = {
208661,
},
["Téléportation : sentinelle des Arcanes"] = {
208662,
},
["Téléportation : sorcelame"] = {
208663,
},
["Téléportation : seigneur de l’effroi"] = {
208664,
},
["Téléportation : astromancien"] = {
208665,
},
["Téléportation : botaniste"] = {
208667,
},
["Téléportation : seigneur funeste"] = {
208668,
},
["Téléportation : magistrice"] = {
208669,
},
["Téléportation : Gul’dan"] = {
208670,
},
["Aura de distorsion"] = {
208801,
208835,
},
["Gravé dans le temps"] = {
208861,
210745,
},
["Quitter le Puits de la nuit"] = {
208863,
208865,
208866,
208867,
225485,
},
["Invocation d’élémentaire du temps - lente"] = {
208885,
211614,
},
["Invocation d’élémentaire du temps - rapide"] = {
208886,
211616,
},
["Invocation d’élémentaires du temps"] = {
208887,
},
["Mort d’élémentaire du temps - lente"] = {
208906,
},
["Liens en arc de cercle"] = {
208918,
},
["Mort d’élémentaire du temps - rapide"] = {
208911,
},
["Changement de mode - Élémentaire du temps - lent"] = {
208914,
},
["Changement de mode - Élémentaire du temps - rapide"] = {
208916,
},
["Summon Time Elemental - Slow"] = {
209005,
},
["Summon Time Elemental - Fast"] = {
209007,
},
["Frappe de refoulement"] = {
209027,
},
["Changement de couche temporelle"] = {
209030,
},
["Fortification"] = {
209033,
},
["Détonation chimérique"] = {
209083,
209084,
209120,
},
["Trouble arcanique"] = {
209085,
},
["Couche temporelle supérieure"] = {
209123,
},
["Temps ralenti"] = {
361426,
},
["Pris dans la vague"] = {
209167,
},
["Singularité chronique"] = {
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
["Rayon delphurique"] = {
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
["Kilt mystique du maître des runes"] = {
209302,
},
["Duplication"] = {
1259171,
1259173,
1259174,
1259175,
},
["Écho temporel"] = {
435263,
},
["Lame-Néant"] = {
209308,
},
["Corde d’infinité"] = {
209316,
},
["Magie pure"] = {
209359,
},
["Magie scellée"] = {
209404,
225803,
},
["Intuition d’Oneth"] = {
209406,
},
["Suffisance d’Oneth"] = {
209407,
},
["Orbe tombe-nuit"] = {
209410,
},
["Supprimer"] = {
209413,
},
["Se faire ramasser par Grash"] = {
209457,
},
["Détonation sauvage"] = {
209477,
},
["Drain de magie"] = {
209485,
209490,
},
["Énergie disruptrice"] = {
209512,
224572,
},
["Brûlure persistante"] = {
209549,
},
["Libération exothermique"] = {
209568,
209571,
},
["Temps compressé"] = {
209590,
209591,
209594,
},
["Temporalysie"] = {
209595,
209596,
209623,
},
["Explosion convergente"] = {
209597,
209598,
209599,
},
["Ablation"] = {
209615,
},
["Cadence infernale"] = {
209617,
209618,
226067,
},
["Récurrence"] = {
209620,
209621,
},
["Confession forcée"] = {
328330,
328331,
},
["Vent de travers"] = {
209867,
209868,
216748,
216749,
},
["Time Elemental Dies - Slow"] = {
209881,
},
["Time Elemental Dies - Fast"] = {
209882,
},
["Impulsion ablative"] = {
209971,
},
["Explosion ablative"] = {
209973,
211799,
},
["Orbe percetrame"] = {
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
["Téléportation : Féralas"] = {
210073,
},
["Énergie ancienne"] = {
210075,
},
["Balayage mortel"] = {
393054,
393055,
},
["Téléportation vers Niskara"] = {
210180,
},
["Rémanence"] = {
210238,
},
["Téléportation vers Ulduar"] = {
210240,
},
["Tourment récurrent"] = {
211260,
211261,
225653,
},
["Capture de mana"] = {
210516,
},
["Perte d’efficacité d’Orbe percetrame"] = {
210546,
},
["Plaie arcanique"] = {
210645,
},
["Flux instable"] = {
210662,
232072,
},
["Toucher des magi"] = {
210824,
210833,
321507,
},
["Marque d’Aluneth"] = {
211056,
211076,
211088,
224968,
},
["Irrégularité temporelle"] = {
210805,
383243,
},
["Irrégularité temporelle !"] = {
210808,
371736,
},
["Blessure du Néant"] = {
211000,
},
["Œil du Vortex"] = {
211007,
},
["Zone de célérité"] = {
211037,
211064,
215131,
215132,
},
["Démarrage"] = {
365637,
},
["Renforcement lunaire"] = {
292664,
},
["Brèche de phase"] = {
211115,
},
["Dimension parallèle"] = {
211125,
},
["Poussière de fée"] = {
284260,
},
["Figé dans le temps"] = {
417587,
},
["Sillage destructeur"] = {
211191,
211198,
1277955,
1277956,
},
["Faille arcanique"] = {
388901,
},
["Invocation d’étincelle astrale"] = {
211202,
},
["Tranchoir des Arcanes"] = {
211205,
211209,
},
["Arcane Barrage (cosmetic)"] = {
211434,
},
["Fureur d’Elune"] = {
211545,
211547,
},
["Rayon de stabilisation"] = {
1234009,
},
["Lames du chaos"] = {
211796,
211797,
},
["Fragments volatils"] = {
214662,
},
["Ablati"] = {
211887,
},
["Invocation de piège à rune de sort"] = {
211922,
263087,
},
["Piège à rune de sort"] = {
211928,
263089,
},
["Lien"] = {
1226440,
},
["Explosion chargée"] = {
212031,
370454,
},
["Renforcement temporel"] = {
392659,
},
["Dévastation gangrenée"] = {
1227119,
},
["Charge temporelle"] = {
212099,
226845,
},
["Crémation"] = {
1303163,
},
["Volatilité temporelle"] = {
212302,
},
["Portail arcanique"] = {
212328,
},
["Projectile sacré"] = {
212548,
},
["Téléportation : cauchemar de Malorne"] = {
212581,
},
["Soumettre"] = {
212773,
},
["Balise de déplacement"] = {
212799,
},
["Impulsion de tachyons"] = {
212831,
},
["Réabsorption"] = {
382998,
},
["Portail : retraite de l’archimage Vargoth"] = {
213075,
},
["Portal: Archmage Vargoth's Retreat (Teleport)"] = {
213076,
},
["Téléportation : sanctuaire de Malorne"] = {
213176,
},
["Explosion : orbe arcanique"] = {
213328,
},
["Déflagration circulaire"] = {
360172,
},
["Brouillard arcanique"] = {
213504,
},
["Animation : orbe arcanique"] = {
213564,
},
["Explosion d’arbrisseau"] = {
375591,
},
["Barrière d’énergie arcanique"] = {
213655,
},
["Eléments instables"] = {
213806,
},
["Jaillissement de magie"] = {
213808,
213809,
},
["Duplication : orbe arcanique"] = {
213852,
},
["Animation : Marque de givre"] = {
213853,
},
["Décharge d’énergie"] = {
213855,
213863,
},
["Enchantement magique"] = {
213869,
},
["Puissance accrue"] = {
213889,
},
["Expulsion de puissance"] = {
213900,
},
["Rafale captivante"] = {
213975,
},
["Chargé arcaniquement"] = {
214034,
214035,
},
["Mana volatil"] = {
214039,
214040,
214041,
214042,
214044,
1215904,
},
["Néant crépitant"] = {
214058,
214061,
214072,
214173,
},
["Invocation de sorcépée"] = {
214068,
214069,
214070,
214071,
214087,
},
["Blizzard de remplissage rect"] = {
214088,
},
["Marque du Puits de la nuit"] = {
214104,
},
["Champ de transposition"] = {
214122,
214123,
},
["Antitoxine du Néant"] = {
214142,
},
["Bombe de vortex"] = {
214178,
224161,
224162,
},
["Initialisation - Mythique"] = {
214209,
},
["Initialize - LFR"] = {
214210,
},
["Lame arquée"] = {
214226,
224511,
},
["Suppression du Néant"] = {
214286,
218287,
225243,
},
["Taillade crépitante"] = {
214301,
224510,
},
["Décharge de mana"] = {
214394,
},
["Anomalie gênante"] = {
214489,
214491,
},
["Ricochet stellaire"] = {
226104,
},
["Essence des bleus"] = {
214653,
},
["Etoile naissante"] = {
214747,
214748,
214749,
214757,
},
["Vol d’avenir"] = {
214834,
},
["Arrêter le temps"] = {
215005,
},
["Lancer de javelot"] = {
351082,
},
["Jeté de lance"] = {
215187,
259609,
},
["Contretemps"] = {
215204,
},
["Parchemin de rune tellurique"] = {
215246,
215249,
},
["Toucher du Néant"] = {
215334,
254066,
},
["Malheur de flétri"] = {
215369,
},
["Souffle de cristal"] = {
215450,
},
["Projection des ombres"] = {
234529,
},
["Énergie volatile"] = {
215902,
215913,
215917,
1255489,
},
["Nova gardienne"] = {
215921,
},
["Piqûre de mana"] = {
215993,
235992,
},
["Blessure instable"] = {
216024,
},
["Zone de Néant"] = {
216027,
465284,
},
["Explosion incontrôlée"] = {
216110,
216111,
},
["Distorsion infinie"] = {
216146,
},
["Téléportation vers le terrain d’Oculus"] = {
216163,
},
["Focalisateur de rituel"] = {
216215,
216223,
216226,
216529,
},
["Puissance cristalline"] = {
216252,
},
["Signe astrologique : dragon"] = {
216344,
},
["Signe astrologique : chasseur"] = {
216345,
},
["Bombardement arcanique"] = {
216349,
216350,
216351,
384581,
424953,
458433,
472723,
472734,
},
["Choc d’énergie"] = {
216478,
216485,
216495,
216498,
},
["Excédent de puissance"] = {
216745,
},
["Noctose"] = {
216878,
219334,
},
["Pulvériser"] = {
216891,
},
["Prendre le noyau d’énergie"] = {
216932,
},
["Explosion de mana"] = {
217085,
225404,
227364,
405870,
1226383,
1226431,
},
["Frappe des lames jumelles"] = {
217087,
},
["Rembobinage des blessures"] = {
217178,
},
["Tourbillon des Arcanes"] = {
217414,
225091,
225094,
225095,
},
["Fonts volatiles"] = {
217553,
},
["Tourment arcanique"] = {
217583,
395650,
},
["Fonts du Puits de la nuit"] = {
217617,
},
["Apparition de lapin du Puits de la nuit"] = {
217656,
},
["Devoirs supplémentaires"] = {
217704,
217821,
},
["En retenue !"] = {
217707,
},
["Expulsé !"] = {
217710,
},
["Déchirure arcanique"] = {
217739,
},
["Impulsion volatile"] = {
217826,
217940,
},
["Baguette de siphonnage"] = {
225104,
},
["Compréhension des runes"] = {
217857,
},
["Énergies pures"] = {
217892,
217899,
},
["Transfert d’énergie"] = {
217933,
},
["Impulsion des Arcanes"] = {
218003,
218005,
218012,
},
["Invocation de rune des Arcanes"] = {
218128,
},
["Costume de banshee"] = {
218132,
},
["Barrage de givre"] = {
264972,
264973,
264986,
264988,
264990,
264998,
},
["Déchaînement d’énergie"] = {
439488,
},
["Égide hardie"] = {
218329,
},
["Siphon de magie"] = {
218427,
218429,
218432,
},
["Violente décharge"] = {
218435,
},
["Chaos contrôlé"] = {
218438,
218463,
218466,
218470,
219950,
},
["Souffle d’azur"] = {
218498,
218500,
411657,
},
["Tourbillon gangrené"] = {
241098,
},
["Appel de la nuit"] = {
218807,
218809,
},
["Eclipse arcanique"] = {
218838,
},
["Veille lancétoile"] = {
218845,
},
["Déflagration illusoire"] = {
218862,
},
["Champ affaiblissant"] = {
219038,
219042,
219043,
219044,
},
["Sécrétion des ombres"] = {
219178,
249070,
},
["Balayeur"] = {
219488,
219498,
},
["Infusion tellurique"] = {
225976,
226002,
},
["Glyphe de métamorphose monumentale"] = {
219630,
},
["Allumer la mèche"] = {
219631,
223215,
},
["Métamorphose monumentale"] = {
219641,
},
["Destruction !"] = {
219642,
226243,
},
["DESTRUCTIOOOOON !!!"] = {
219649,
},
["Initialisation - Héroïque"] = {
219806,
},
["Chronomate"] = {
219808,
},
["Orbes temporels"] = {
219815,
},
["Marque explosive"] = {
374570,
374582,
},
["Décharge d’énergie tellurique"] = {
220027,
},
["Téléportation : cour des Etoiles"] = {
220052,
},
["Grondement de tonnerre"] = {
358637,
},
["Malédiction d’Ursaaj"] = {
220084,
},
["Taillade en spirale"] = {
220192,
},
["Entaille croisée"] = {
220191,
220220,
},
["Rembobinage"] = {
220207,
220214,
296101,
363534,
363558,
384089,
395012,
395013,
},
["Invocation d’Astrix"] = {
220235,
},
["Chute arc-en-ciel"] = {
220255,
},
["Munition arcanique"] = {
220297,
220298,
},
["Barrière d’énergie gangrenée"] = {
220324,
},
["Orbe déstabilisé"] = {
220481,
220500,
},
["Toucher occulte"] = {
220492,
},
["Lecture dans les astres"] = {
220618,
},
["Rayon d’éradication"] = {
220639,
},
["Célérité de l’ombre"] = {
220765,
220894,
},
["Libération accablante"] = {
220918,
220919,
220922,
},
["Souffle de mana"] = {
220980,
},
["Surcharge des Arcanes"] = {
221131,
221132,
222215,
222216,
470010,
470012,
470014,
470020,
470059,
},
["Mana résiduel"] = {
230144,
357749,
357750,
357751,
},
["Déflagration de mana"] = {
221174,
},
["Rect Area Fill Bug"] = {
221167,
},
["Tempête temporelle"] = {
221185,
221192,
221194,
435367,
},
["Téléportation : Shal’Aran"] = {
221260,
222816,
},
["Flux de temps"] = {
221261,
395024,
395025,
395064,
395311,
414086,
414090,
414096,
415851,
},
["Bouclier nocturne"] = {
221292,
},
["Siphon du Puits de la nuit"] = {
221340,
},
["Intelligence des Arcanes de l’archimage Vargoth"] = {
221335,
},
["Libération d’énergie du Puits de la nuit"] = {
221347,
},
["Invocation de rats pestiférés"] = {
221377,
},
["Énergies chaotiques"] = {
221460,
221464,
221465,
},
["Convocation des étoiles"] = {
221487,
},
["Appel de la magie"] = {
221511,
277056,
},
["Trait arqué"] = {
221554,
},
["Toucher affaiblissant"] = {
221563,
225201,
},
["Maîtrise magique"] = {
221564,
},
["Moulinet"] = {
221591,
221604,
221614,
},
["Évacuation de mana"] = {
226057,
},
["Déluge arcanique"] = {
221697,
1253614,
1291020,
1293598,
},
["Transfert de mana"] = {
221739,
},
["Traversée du Néant"] = {
221875,
},
["Renifle"] = {
222003,
222007,
222009,
},
["Pollen vivifiant"] = {
222114,
},
["Faille du Néant"] = {
232692,
},
["Barricade tellurique"] = {
222174,
222176,
},
["Hébétement de rune piège"] = {
222218,
},
["Expulsion"] = {
362173,
362316,
374045,
449413,
},
["Esprit de vengeance"] = {
227747,
},
["Bûcher du chaos"] = {
222629,
222631,
},
["Charme de joueur de flûte"] = {
222641,
},
["Téléportation : caveau d’Eyir"] = {
222967,
},
["Invocation de sphères du chaos"] = {
223034,
},
["Frappe de réfraction"] = {
223047,
},
["Invocation de sphères chaotiques naturelles"] = {
223219,
},
["Affinité avec le Néant"] = {
223371,
223372,
},
["Effondrement de la nuit"] = {
223437,
},
["Elekk de guerre vicieux"] = {
279155,
},
["Déflagration mystique"] = {
223585,
223588,
396812,
1278011,
1278012,
},
["Cordes de mana"] = {
223598,
},
["Présence flétrie"] = {
223632,
},
["Traits transnocturnes"] = {
223623,
223624,
223627,
223628,
223634,
223646,
223708,
},
["Bouclier de la Légion"] = {
227142,
},
["Énergie nocte-stabilisée"] = {
223685,
223686,
223688,
223689,
},
["Encore… ENCORE, ENCORE, ENCORE !"] = {
223715,
223723,
223725,
223737,
},
["Détonation de piège arcanique"] = {
235918,
},
["Branche de l’arcan’dor"] = {
223826,
},
["Téléportation à Karazhan"] = {
223838,
},
["Projectiles de feu-sorcier"] = {
223866,
223869,
},
["Rayon ultrasombre"] = {
224039,
224040,
},
["Jardinage (cosmétique)"] = {
224124,
},
["Arcanum du puits de la Nuit"] = {
224146,
224147,
},
["Stratagème de Jacin"] = {
224148,
224149,
},
["Serment du traître"] = {
224150,
224151,
},
["Écrasement stellaire"] = {
224181,
224194,
},
["Chaton de mana"] = {
261366,
261367,
261368,
261369,
},
["Arc fracassant"] = {
224205,
226066,
},
["Décision du destin"] = {
224229,
},
["Sort funeste"] = {
224234,
},
["Arquepuits"] = {
224246,
},
["Téléportation : creuset Lunaire"] = {
224273,
},
["Solennité"] = {
224346,
224347,
},
["Rayon de Chronos"] = {
224359,
224366,
224383,
},
["Trait lumineux"] = {
224378,
},
["Frappe stellaire"] = {
224387,
225374,
},
["Bombe arquée"] = {
224390,
224394,
},
["Arc explosif"] = {
224436,
},
["Inversion des blessures"] = {
224488,
},
["Éclair déformé"] = {
224515,
},
["Marque céleste"] = {
224561,
},
["Suppression de masse"] = {
224568,
},
["Choc des cieux"] = {
224638,
},
["Téléportation : Lune descendante"] = {
228971,
},
["Énergie gangrenée condensée"] = {
224679,
},
["Drain du temps"] = {
224731,
},
["Frappe réverbérante"] = {
224738,
},
["Enchanter : Vent"] = {
224739,
},
["Grands livres vivants"] = {
224745,
224746,
},
["Fissure tellurique"] = {
224762,
},
["Frappe astrale"] = {
224795,
},
["Souffle astral"] = {
224801,
374361,
454361,
},
["Portail : hall du Gardien (téléportation)"] = {
224836,
},
["Emprisonnement du Néant"] = {
224892,
},
["Téléportation : Dalaran - Les îles Brisées"] = {
224869,
},
["Portail : Dalaran - Îles Brisées"] = {
224871,
224873,
},
["Fracasser la prison gangrenée"] = {
224890,
},
["Volonté de la Légion"] = {
224944,
},
["Énergie ardente"] = {
225019,
},
["Focalisation des sens"] = {
225049,
},
["Sens focalisés"] = {
225051,
},
["Elaguer"] = {
225052,
},
["Armure améliorée"] = {
225059,
225060,
},
["Portail : quitter Ulduar (téléportation)"] = {
225097,
},
["Station de recharge"] = {
225100,
},
["Libération arcanique"] = {
225105,
225583,
},
["Assaut arcanique"] = {
225119,
},
["Balayage des Arcanes"] = {
225721,
},
["Tranquillité du Puits de la nuit"] = {
225725,
},
["Prescience"] = {
244642,
409311,
410089,
},
["Terreur persistante"] = {
225263,
},
["Bouclier du protecteur"] = {
225389,
225391,
},
["Poussière stellaire"] = {
225390,
},
["Siphon de masse"] = {
225412,
},
["Chevaucher le gangrecanon"] = {
225477,
},
["Invocation d’eau des glaciers"] = {
225586,
},
["Signe de l'hippopotame"] = {
225749,
},
["Signe du lièvre"] = {
225752,
},
["Signe du dragon"] = {
225753,
},
["Météore du Néant"] = {
225764,
},
["Sorcéclat"] = {
225781,
225784,
},
["Distorsion temporelle supérieure"] = {
225800,
},
["Piliers de la nuit"] = {
225804,
225807,
},
["Inversion temporelle"] = {
225809,
},
["Catalyseur de mana"] = {
225818,
},
["Etincelant"] = {
225822,
},
["Invocation d’une anomalie astrale"] = {
225825,
},
["Reflet chatoyant"] = {
225840,
},
["Force de répulsion"] = {
225851,
},
["Ronces toxiques"] = {
225858,
},
["Essence absorbée"] = {
225953,
},
["Création de tigre à dents de sabre"] = {
226095,
},
["Création d’hippogriffe"] = {
226097,
},
["Trait de la nuit"] = {
226102,
},
["Reconstitution des Arcanes"] = {
226206,
},
["Manifestation"] = {
1286140,
1286141,
1286219,
1286642,
},
["Espoir ténu"] = {
226231,
},
["Vide de flétrissement"] = {
226246,
},
["Sabre-de-mana amical"] = {
226306,
},
["Malédiction de la nuit"] = {
226407,
},
["Flambenuit"] = {
226408,
357454,
422536,
},
["Nuit dévorante"] = {
226687,
262809,
},
["Décharge gangrenée"] = {
1253497,
},
["Orage infernal"] = {
227047,
},
["Portail de Suramar"] = {
227049,
},
["Essence des Arcanes"] = {
227077,
227387,
227608,
227609,
227705,
},
["Chute de la lune"] = {
227082,
},
["Bombe à sort chargée"] = {
227088,
},
["Hurlorage"] = {
227104,
},
["Lâcher d'œuf de lapin du Jardin des nobles"] = {
227112,
},
["Arcanes surpuissantes +4"] = {
227144,
},
["Arcanes surpuissantes +12"] = {
227145,
},
["Arcanes surpuissantes +30"] = {
227146,
228207,
},
["Zone sécurisée"] = {
227147,
},
["Déviation focalisée"] = {
227153,
},
["Fureur du cosmos"] = {
227232,
},
["Arcanes surpuissantes +16"] = {
227159,
},
["Faucon de guerre"] = {
227231,
},
["Effondrement d’étoile"] = {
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
["En phase avec le Néant"] = {
227162,
},
["Arcanes surpuissantes +8"] = {
227165,
},
["Invocation d'énergie volatile"] = {
227267,
},
["Décharge fulgurante"] = {
227278,
227279,
227285,
227289,
227465,
},
["Éruption arcanétique"] = {
227300,
},
["Énergie tellurique"] = {
227305,
},
["Éclair éblouissant"] = {
227341,
},
["Fantasmagique !"] = {
227776,
},
["Sublime éclat"] = {
227416,
},
["Essence de décimation"] = {
227507,
},
["Bouclier ablatif"] = {
227548,
},
["Bouclier plaie-des-mages"] = {
227553,
},
["Projectiles perforants"] = {
227628,
227641,
227644,
},
["Explosion imparable"] = {
303878,
},
["Ame d'Illidan"] = {
227674,
227677,
231213,
231226,
231256,
231262,
231263,
231264,
},
["Vulnérabilité percetrame"] = {
227856,
},
["Projection explosive"] = {
228320,
228333,
},
["Image du Gardien"] = {
228334,
228338,
228339,
},
["Déluge d'essence"] = {
228337,
230239,
},
["Robustesse des Sacrenuit"] = {
228448,
228449,
},
["Channel Bug"] = {
228711,
},
["Cosmetic Mana Drain"] = {
228840,
},
["Inversion des Arcanes"] = {
229145,
},
["Écran"] = {
229156,
229893,
},
["Orbe à gravitons"] = {
229192,
},
["Illumination de dalle"] = {
229202,
229289,
229295,
229296,
229297,
},
["Illumination des dalles noires"] = {
229204,
},
["Illumination des dalles blanches"] = {
229210,
},
["Initialisation des dalles"] = {
229214,
},
["Déplacement du cavalier"] = {
229292,
},
["Déplacement de la tour"] = {
229329,
229331,
229335,
229568,
},
["Déplacement du fou"] = {
229371,
229372,
},
["Déplacement de la reine"] = {
229380,
229382,
229384,
229392,
229411,
},
["[DNT] Withered Drain Andaris"] = {
229409,
},
["Déplacements du roi"] = {
229423,
},
["Déplacement du roi"] = {
229424,
},
["Taillade régalienne"] = {
229425,
229426,
},
["Pièce d’échecs"] = {
229467,
},
["Déplacer la pièce"] = {
229468,
},
["Minuit"] = {
1242486,
1250088,
1250094,
1266382,
1266622,
},
["[DNT] Shield Link"] = {
229514,
},
["Cascade d'étoiles"] = {
229738,
229741,
},
["Saut céleste vers Helheim"] = {
229808,
},
["Rayon mortel arcanique"] = {
229838,
},
["Contrôler le mortier gangrené"] = {
229995,
},
["Engloutissement de la corruption"] = {
230845,
230971,
},
["Lame de force"] = {
230050,
},
["Lance d’énergie"] = {
230057,
},
["Élan de puissance"] = {
230160,
},
["Mana absorbé"] = {
230221,
},
["Faucheur des Arcanes"] = {
230244,
232665,
},
["Générateur d'écran"] = {
230366,
230369,
},
["Arc-garde"] = {
231948,
},
["C’était une mine"] = {
230386,
},
["Vous avez gagné"] = {
230406,
230448,
230449,
230450,
230451,
320672,
},
["Lancement d’une partie de Démaléficieur"] = {
230459,
230461,
230462,
230463,
293516,
},
["Empressement temporel"] = {
230975,
},
["Émanations arcaniques"] = {
231005,
},
["Langueur arcanique"] = {
231174,
},
["Ruée arcanique"] = {
231208,
231209,
297909,
},
["Frappes entrecroisées"] = {
231225,
231233,
231518,
},
["Météore des Arcanes"] = {
231258,
231406,
231407,
231408,
},
["Coup de fouet arcanétique"] = {
231316,
},
["Accès de flatterie"] = {
231315,
231331,
},
["Séjour céleste"] = {
231335,
},
["Chevaucher le sabre-de-nuit"] = {
231347,
},
["Éruption du Puits de la nuit"] = {
231737,
231741,
231742,
233545,
},
["Feu nocturne"] = {
231436,
},
["Barrage irradiant"] = {
231455,
},
["Lame divine"] = {
251605,
},
["Rupture de concentration"] = {
231559,
231563,
231920,
243820,
243821,
243822,
},
["Évocation améliorée"] = {
231565,
},
["Portail : rivage Brisé"] = {
231757,
},
["Paré pour le rivage Brisé"] = {
231760,
},
["Portal: The Broken Shore (Teleport)"] = {
231762,
},
["Choc prismatique"] = {
231914,
},
["Accélération temporelle"] = {
231980,
376908,
467768,
},
["Cape de runes scintillantes"] = {
241048,
241062,
},
["Éruption arcanique"] = {
232080,
440357,
441312,
},
["Attaque de magie gangrenée"] = {
232259,
},
["Ouvrir"] = {
1231763,
},
["Téléportation : palais Sacrenuit"] = {
232457,
232539,
},
["Puissance phénoménale"] = {
232656,
361364,
},
["Téléportation : Jugement des Valeureux"] = {
232892,
},
["Bombardement de gangrefeu"] = {
232898,
233743,
233751,
},
["Étreinte de l'éclipse"] = {
233263,
233264,
},
["Restauration de puissance"] = {
233492,
},
["Pierre d'âme sacrenuit"] = {
233595,
},
["Infusion de puissance gangrenée"] = {
233601,
},
["Renouveau des Gangrenuit"] = {
233645,
},
["Rage des Gangrenuit"] = {
233648,
},
["Protocole de purification"] = {
316970,
316971,
319349,
319350,
319351,
},
["Élimination"] = {
365298,
},
["Rejet de corruption"] = {
234005,
},
["Chaos délié"] = {
234059,
234062,
275148,
},
["Intro Start"] = {
234181,
},
["Flux temporel"] = {
234302,
},
["Scénario achevé"] = {
234324,
},
["Serres psychiques"] = {
234461,
},
["Rivage Brisé (téléportation)"] = {
234642,
235553,
},
["Portal: Crimson Thicket (Teleport)"] = {
234742,
},
["Portail : fourré Cramoisi"] = {
234744,
},
["Suffusion lunaire"] = {
234995,
},
["Purge astrale"] = {
234998,
},
["Furoncle fermentant"] = {
235018,
},
["Singularité de rupture"] = {
235058,
235059,
},
["Énergies ténébreuses"] = {
235091,
},
["Portal: The Dalaran Spire (Teleport)"] = {
235116,
},
["Portail : flèche de Dalaran"] = {
235124,
236231,
},
["Aura Test"] = {
235200,
},
["Bourrasque gangrenée"] = {
235230,
},
["Barrière prismatique"] = {
235450,
414663,
1239672,
1240881,
},
["Renforcement titanesque"] = {
384999,
408183,
},
["Lapin explosif !"] = {
235669,
235792,
},
["Choisissez une carte !"] = {
235689,
235790,
},
["Carte chargée"] = {
235709,
},
["Translation temporelle"] = {
235711,
236298,
236299,
},
["Invocation d'un serviteur arcanique"] = {
235834,
},
["Abolir la corruption"] = {
236024,
236643,
},
["Leçons de l'espace-temps"] = {
236176,
},
["Barre de puissance de l'Égide"] = {
236421,
},
["Profusion de glaives"] = {
236480,
},
["Brûlure lunaire"] = {
236519,
},
["Balise lunaire"] = {
236712,
},
["Barrage lunaire"] = {
236717,
237351,
},
["Glaive spectral"] = {
237633,
},
["Grenade étourdissante arcanique"] = {
237711,
237714,
},
["Détonation lunaire"] = {
237782,
},
["Rage du berserker"] = {
237947,
},
["Invocation circadienne"] = {
240606,
},
["Espace-temps"] = {
240689,
240692,
},
["Création d'objet"] = {
238223,
238224,
},
["Appel"] = {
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
["Fiction obstructive"] = {
238480,
},
["Biographie captivante"] = {
238483,
238484,
},
["Marche des flétris"] = {
238509,
238510,
238512,
},
["Éclats de mana ancestral"] = {
238546,
},
["Satire étouffante"] = {
238678,
},
["Dissonance"] = {
364447,
1249584,
1249585,
1295191,
},
["Lancer de tome des Arcanes"] = {
239101,
239113,
240429,
242836,
242837,
},
["Téléportation vers la grotte super secrète"] = {
239218,
},
["Téléportation depuis la grotte super secrète"] = {
239219,
},
["Feu de la lune"] = {
239264,
},
["Frappe tellurique"] = {
239657,
},
["Rune mystique"] = {
240000,
},
["Counterspell"] = {
240029,
},
["Trait tellurique"] = {
240050,
},
["Grâce d'Élune"] = {
241204,
},
["Flammes du Chaos"] = {
240213,
},
["Invocation d'une monstruosité"] = {
240439,
242942,
242944,
243107,
},
["Rayon de clair de lune"] = {
240532,
},
["Agitation sauvage"] = {
240547,
},
["Piège d'Aegwynn"] = {
240690,
},
["Bombe de métamorphose"] = {
240735,
240737,
},
["Magie dissonante"] = {
240766,
},
["Zone de destruction du Sentinax"] = {
240865,
},
["Téléportation : Cathédrale de la Nuit éternelle"] = {
240988,
},
["Téléportation : Tombe de Sargeras"] = {
240991,
},
["Téléportation : Harjatan l'Écraseur"] = {
240992,
},
["Téléportation : maîtresse Sassz'ine"] = {
240993,
},
["Téléportation : Sœurs de la Lune"] = {
240994,
},
["Téléportation : L'Hôte désolé"] = {
240995,
},
["Téléportation : inquisition démoniaque"] = {
240996,
},
["Téléportation : Damoiselle de vigilance"] = {
240997,
},
["Téléportation : Avatar déchu"] = {
240998,
},
["Téléportation : Kil'jaeden"] = {
240999,
},
["Imprégner"] = {
241007,
},
["Déflagration lunaire"] = {
241043,
},
["Détonation toroïdale"] = {
241044,
},
["Barrage stellaire"] = {
241059,
},
["Disque de vol de Khadgar"] = {
241084,
},
["Frappe de la lune"] = {
241105,
273901,
},
["Destruction ombreuse"] = {
1238909,
},
["Bombe lunaire"] = {
241170,
241172,
},
["Blessure astrale"] = {
241175,
},
["Grâce d'Elune"] = {
241206,
},
["Tir astral"] = {
241213,
},
["Crescendo"] = {
328214,
328217,
336396,
336444,
351734,
},
["Protection de la cour"] = {
241699,
},
["Purge arcanique"] = {
241700,
},
["Œil du Kirin Tor"] = {
241911,
},
["Accélération astrale"] = {
242232,
1299501,
},
["Présence meurtrière"] = {
242247,
},
["Portal: Darnassus (Sarah's Test Teleport)"] = {
242365,
},
["Cri des âmes perdues"] = {
242494,
},
["Infusion lunaire"] = {
242543,
},
["Focalisation gangrenée"] = {
1215708,
},
["Profusion de glaives ombreux"] = {
242556,
},
["Glaives ombreux fracassants"] = {
242557,
},
["Trait du spectre"] = {
242571,
},
["Vigueur démoniaque"] = {
242612,
},
["Découverte !"] = {
242826,
},
["Fureur arquée"] = {
242905,
},
["Arcane Blast"] = {
242957,
},
["Tempête gangrenée foudroyante"] = {
242982,
243869,
243886,
243889,
},
["Tranchoir gangrené"] = {
243293,
},
["Portail vers le quartier général avancé"] = {
243340,
},
["Marquage à la hulotte"] = {
243655,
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
["Recommencer"] = {
243865,
},
["Glaive insatiable"] = {
244785,
257938,
},
["Noyau du Vide"] = {
1282247,
1282248,
1282250,
},
["Portail : Temple noir"] = {
245111,
},
["Déflagration entropique"] = {
1269378,
},
["L’heure du thé"] = {
1229293,
},
["Rayon éthéré"] = {
1227305,
},
["Téléportation : retour à Karazhan"] = {
245588,
},
["Taillade du Vide"] = {
277525,
},
["Résidu sombre"] = {
1233105,
},
["Armée spectrale de Norgannon"] = {
245921,
},
["Attaque tellurique éclair"] = {
246169,
},
["Invocation d’eau"] = {
424318,
},
["Arcane Shot"] = {
246362,
},
["Orbe de déviation"] = {
246775,
},
["Lien rompu"] = {
246916,
246927,
246930,
},
["Larry Test Shake"] = {
246991,
},
["Kate's test spell"] = {
247248,
},
["Force létale"] = {
355480,
355487,
},
["Ether rémanent"] = {
247788,
},
["Protocole de purge"] = {
350534,
352538,
},
["Clair de lune radieux"] = {
394121,
},
["Métamorphose critique"] = {
248888,
},
["Réaction - Singularité arcanique"] = {
249017,
},
["Porte de l'armurerie ouverte"] = {
249444,
},
["Déverrouiller l'armurerie du triumvirat"] = {
249446,
},
["Charge explosive"] = {
1233259,
},
["Machinations d'Aman'Thul"] = {
250095,
},
["Machinations d’Aman’Thul"] = {
250097,
},
["Grenade d’azérite"] = {
274686,
},
["Chute astrale"] = {
250228,
},
["Accumulation des Arcanes"] = {
250693,
},
["Métamorphose : talbuk"] = {
251073,
},
["Fissure en éruption"] = {
386660,
394154,
},
["Déchirement arcanétique"] = {
251125,
},
["Whououou !"] = {
251148,
251149,
275326,
275327,
275328,
},
["Trait indicible"] = {
251601,
},
["Surcharge du familier"] = {
252147,
},
["Garde arcanétique"] = {
252178,
},
["Frappe indicible"] = {
252181,
},
["Éclair arcanétique"] = {
252189,
},
["Gardien du mage supérieur"] = {
252198,
},
["Barrage mystique"] = {
252204,
252205,
},
["Armes en acier"] = {
252214,
},
["Matrice défensive"] = {
368021,
},
["Matrice offensive"] = {
252247,
},
["Célérité du vizir"] = {
252278,
},
["Grande nova"] = {
252279,
},
["Familiers déchaînés"] = {
252281,
},
["Déchaînement d'énergie"] = {
252283,
},
["Chevaucher le canon corsandre"] = {
252288,
},
["Impact indicible"] = {
252313,
},
["Brèche d'énergie"] = {
252316,
},
["Paradoxe temporel"] = {
252487,
},
["Énergie tumultueuse"] = {
252625,
},
["Téléportation : Siège du triumvirat"] = {
252631,
},
["Ecart indicible"] = {
252659,
},
["Rayon cosmique"] = {
252707,
252729,
},
["Pas du Vide"] = {
1223157,
1237205,
1239520,
1239526,
},
["L’inévitable"] = {
253021,
},
["Retardement de l'inévitable"] = {
253026,
},
["Déflagration stellaire"] = {
253061,
},
["Boucle vertueuse"] = {
253269,
},
["Garde-temps du Patriarche"] = {
253287,
253288,
},
["Téléportation : molosses de Sargeras"] = {
253374,
},
["Téléportation : conseil de guerre"] = {
253377,
},
["Téléportation : Hasabel la Garde-portail"] = {
253378,
},
["Téléportation : Eonar"] = {
253379,
},
["Téléportation : Imonar le Chasseur d'âmes"] = {
253380,
},
["Drain d'essence de Titan"] = {
253405,
},
["Téléportation : Kin'garoth"] = {
253421,
},
["Téléportation : Sabbat des shivarra"] = {
253422,
},
["Téléportation : Varimathras"] = {
253423,
},
["Téléportation : Aggramar"] = {
253424,
},
["Téléportation : Argus l'Annihilateur"] = {
253425,
},
["Téléportation : Antorus, le Trône ardent"] = {
253524,
},
["Fin inéluctable"] = {
1261409,
},
["Vision supérieure"] = {
355991,
},
["Esprit de Khaz'goroth"] = {
253881,
},
["Révéler"] = {
333677,
},
["Esprit d'Aman'Thul"] = {
253949,
},
["Esprit de Norgannon"] = {
253950,
},
["Esprit de Golganneth"] = {
253951,
},
["Nuage de confusion"] = {
254122,
254125,
},
["Surpuissance du voile des échos arcaniques"] = {
254161,
},
["Gueule acérée"] = {
277309,
},
["Conduire le Radinax"] = {
254372,
},
["Frappes sectionnantes"] = {
277312,
},
["Don de la reine"] = {
302269,
302271,
},
["Métamorphosé"] = {
255228,
},
["Spellsteal"] = {
255361,
},
["Vulnérabilité aux Arcanes"] = {
302999,
323692,
326127,
340533,
362837,
},
["Sortilèges"] = {
255661,
},
["Puissance cosmique"] = {
255935,
},
["Barrage d’âmes"] = {
1277099,
1280307,
1292384,
1292391,
},
["Dissiper le déguisement"] = {
309749,
339783,
},
["Séquence d'initialisation"] = {
256397,
},
["Impulsion de réorigination"] = {
256393,
256396,
},
["Lance-corde"] = {
256450,
},
["Armure en acier"] = {
256454,
},
["Conduire le véhicule (corde)"] = {
256491,
},
["Matraque électrique"] = {
358766,
},
["Cristal de focalisation"] = {
461257,
},
["Commandement de Norgannon"] = {
256836,
},
["Numéro 7"] = {
257117,
},
["Entaille maudite"] = {
257168,
},
["Tempête sauvage"] = {
257170,
275775,
},
["Ouste"] = {
1271142,
},
["Griffe épineuse"] = {
277395,
},
["Projectile des Arcanes de Norgannon"] = {
257243,
},
["Pourriture terrestre"] = {
277649,
277650,
},
["Dés pipés : Navire de guerre"] = {
257458,
},
["Sillage des Éperonneurs"] = {
257491,
},
["Zone apocalyptique"] = {
258034,
},
["Œil de Vol’jamba"] = {
258106,
},
["Piquants perforants"] = {
277415,
},
["_JKL - Live Update Test 01"] = {
258385,
},
["Défenses résistantes"] = {
258387,
},
["Hautes-terres du Crépuscule"] = {
1219112,
},
["Énergisé"] = {
362326,
},
["Tranchant d’annihilation"] = {
328880,
328971,
},
["Dégradation d’essence"] = {
258860,
320338,
1245759,
},
["Sillage de ruines"] = {
258883,
},
["Brise-vague"] = {
277216,
},
["Barrière vaudou"] = {
259233,
},
["Chevaucher le canon de la colline de la Vigie"] = {
259311,
},
["Zone de sable"] = {
413329,
413332,
},
["Téléportation : faille de Telogrus"] = {
259377,
},
["Téléportation : les terres Fantômes"] = {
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
["Chute en douceur de Pied-Plume"] = {
259658,
},
["Glaive colossal"] = {
277373,
},
["Perte de confiance"] = {
322818,
},
["Punition"] = {
277208,
},
["Pas de triche !"] = {
259977,
},
["Frappe sagace"] = {
259990,
},
["Arcane Cosmetic"] = {
260259,
},
["Bouclier de force"] = {
260371,
260506,
},
["Fuse-Étoiles"] = {
282766,
},
["Iris de focalisation"] = {
370843,
370844,
1232411,
1232412,
1244514,
1250185,
},
["Téléportation : île du Voile du destin 1"] = {
260866,
260867,
},
["Putréfaction insidieuse"] = {
261497,
},
["Jouet pour chat perdu"] = {
261361,
261362,
},
["Griffure de mana"] = {
261365,
},
["Orbe inquiétant"] = {
261370,
},
["Sables décapants"] = {
387217,
},
["Taillade de sabre"] = {
277399,
},
["Frappe chargée"] = {
365572,
},
["Conduire le démolisseur"] = {
262376,
},
["Épanouissement"] = {
373628,
},
["Burning Adrenaline"] = {
262666,
},
["Montée d’adrénaline"] = {
262690,
304007,
},
["Assaut de ténèbres"] = {
277523,
},
["Lancer de plume"] = {
262890,
},
["Lancer de papier"] = {
262894,
},
["No Movement Spell Aura"] = {
262923,
},
["No Arc Blade Spell Aura"] = {
262943,
},
["Fléchette paralysante"] = {
277356,
},
["Déflagration violente"] = {
365680,
365681,
365682,
369184,
369268,
},
["Matrice de puissance"] = {
263372,
263420,
263426,
263433,
},
["Lancer la matrice de puissance"] = {
263416,
},
["Physiologie lacunaire"] = {
263436,
},
["Ping mannequin"] = {
263451,
},
["Explosion de réorigination"] = {
263503,
273251,
281444,
},
["Peau d’obsidienne"] = {
306005,
306070,
314803,
314907,
},
["Tourbillon élémentaire"] = {
268956,
},
["Anabolisation"] = {
264351,
264352,
264353,
},
["Soif du prédateur"] = {
1213511,
1215617,
1220714,
},
["Arcana antique"] = {
264672,
264673,
304048,
},
["Etincelle de Titan"] = {
264954,
},
["Vents de l’hiver"] = {
357348,
},
["Étincelle chaotique"] = {
325427,
326386,
},
["Infusion : intelligence"] = {
266488,
},
["Power Bar Test"] = {
267021,
},
["Puissance du Vide"] = {
1241715,
},
["Conduire le méca"] = {
267443,
},
["Krolusk de bataille"] = {
267456,
272731,
},
["Portail : Zuldazar"] = {
267663,
268778,
271204,
299895,
},
["Grille de défense"] = {
267821,
},
["Portail : Boralus"] = {
267877,
268969,
281400,
288621,
299651,
},
["Siphonner un urtijet"] = {
267917,
267918,
},
["Rayon défensif d’Uldir"] = {
268253,
275432,
275445,
284631,
},
["Salve effroyable"] = {
268443,
268940,
281393,
},
["Protocole de réparation d’urgence"] = {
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
["Munition instable"] = {
268774,
269015,
},
["Portail : salle de la Communion"] = {
268780,
},
["Canon de souffle"] = {
268865,
268872,
},
["Esprit stimulé"] = {
268880,
},
["Munition lourde"] = {
273716,
273718,
273720,
273721,
280934,
},
["Bouclier plasma miniaturisé"] = {
269120,
},
["Soumission au Vide"] = {
1261423,
1261442,
},
["Collecte de la matrice"] = {
269455,
},
["Triklomoteur de guerre"] = {
269564,
269868,
},
["Déflagration d’azérite"] = {
272343,
282694,
283363,
283367,
},
["Portail : siège de Lordaeron"] = {
269811,
},
["Rayon de métamorphose"] = {
269903,
},
["Déplacement vertical"] = {
269925,
276722,
},
["Portail : Silithus"] = {
270193,
305296,
},
["Conduire un chariot"] = {
319356,
},
["Phase de mortalité"] = {
270429,
},
["Projectile d’esprit"] = {
1215038,
},
["Effusion d’azérite"] = {
302799,
302800,
},
["Barrage d’azérite"] = {
271933,
271934,
},
["Correction arcanique"] = {
425706,
},
["Kodo de guerre"] = {
270984,
},
["Portail : Kul Tiras"] = {
271210,
282609,
},
["Heurt élémentaire"] = {
271713,
},
["Canon d’azérite"] = {
277751,
277752,
284577,
286915,
286916,
304188,
304200,
},
["Téléportation : Atal’Dazar"] = {
272256,
},
["Téléportation : Repos des rois"] = {
272261,
1289778,
},
["Téléportation : Port-Liberté"] = {
272262,
},
["Téléportation : sanctuaire des Tempêtes"] = {
272263,
},
["Téléportation : siège de Boralus"] = {
272264,
272265,
},
["Téléportation : temple de Sephraliss"] = {
272267,
1289782,
},
["Téléportation : Le Filon"] = {
272268,
},
["Téléportation : tréfonds Putrides"] = {
272269,
},
["Téléportation : Tol Dagor"] = {
272270,
},
["Téléportation : manoir Malvoie"] = {
272271,
},
["Téléportation : Uldir"] = {
272280,
},
["Téléportation : D.A.M.E."] = {
272288,
},
["Téléportation : élémentaire de sang"] = {
272289,
},
["Téléportation : Zek’voz"] = {
272290,
},
["Téléportation : dévoreur fétide"] = {
272291,
},
["Téléportation : Zul"] = {
272292,
},
["Téléportation : Mythrax"] = {
272293,
},
["Téléportation : G’huun"] = {
272294,
},
["Expulsion d’azérite"] = {
272342,
},
["Ventilation d’azérite"] = {
272350,
},
["Marquage d’artillerie"] = {
272421,
272422,
272426,
471578,
471580,
},
["Ruine imminente"] = {
364348,
387158,
},
["Voie étoilée"] = {
272873,
},
["Azérite"] = {
275760,
275762,
295051,
296707,
302867,
},
["Matrice instable"] = {
273203,
},
["Aura de haut fait"] = {
273224,
},
["Seat 1 Bunny Bubble"] = {
273304,
},
["Tempête mentale"] = {
273329,
288466,
},
["Pouvoir de la lune"] = {
288216,
},
["Téléportation : Boralus"] = {
281403,
},
["Profondeurs déferlantes"] = {
277601,
277603,
},
["Seat 1 Boat (Horde)"] = {
274160,
},
["Sables changeants"] = {
413984,
},
["Seat 1 Boat (Alliance)"] = {
274491,
},
["Éruption de la matrice"] = {
274534,
274536,
},
["Potion d’azérite"] = {
274688,
},
["Piétinement rageur"] = {
368376,
368377,
},
["Armure d’esprit"] = {
274969,
},
["Interruption du combat"] = {
274985,
274988,
},
["Peau runique"] = {
275140,
},
["Souffle de fée"] = {
280620,
280621,
},
["Seat 1 Void Bunny"] = {
275275,
},
["Fumée d’azérite"] = {
275613,
},
["Tirs nourris"] = {
275884,
275885,
},
["Chevaucher Vol-au-Vent"] = {
276761,
},
["Dissipation de camouflage"] = {
276679,
},
["Arc fulgurant"] = {
276791,
276829,
276834,
},
["Clarté"] = {
1216178,
},
["Portail : Strangleronce"] = {
277125,
},
["Portail : fjord Hurlant"] = {
277126,
},
["Insigne de gladiateur"] = {
277181,
345230,
},
["Trait givre-sort"] = {
277218,
},
["Frappe-sort"] = {
277221,
},
["Balles en azérite"] = {
277251,
277252,
280610,
280611,
288142,
288143,
},
["Destruction arcanétique"] = {
277281,
},
["Trait sorcesang"] = {
277308,
},
["Soulagement"] = {
312749,
333724,
333756,
333757,
},
["Souffle tempête-de-sort"] = {
277361,
},
["Subjugation surpuissante"] = {
277365,
},
["Trap - Ride"] = {
277377,
},
["Fracasse-sort"] = {
277391,
},
["Piquants d’azérite perforants"] = {
277414,
},
["Tir d’azérite"] = {
277441,
299723,
},
["Artillerie d’azérite"] = {
277465,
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
["Rune d’accélération"] = {
277484,
277485,
},
["Nova sorcesang"] = {
277633,
},
["Fureur infinie"] = {
413622,
413623,
},
["Tremblement d’écran"] = {
278233,
},
["Fragments lunaires"] = {
279641,
},
["Deadliest Cache: Summon Sinker"] = {
278522,
},
["Lancer de grog"] = {
283138,
},
["Savoir interdit"] = {
371352,
371356,
371357,
371358,
389842,
394766,
},
["Portail : Hurlevent, quais"] = {
278851,
},
["Armement mystique animé"] = {
279057,
279059,
},
["Accélération du temps"] = {
279067,
403912,
405671,
},
["Backup Spell [DNT]"] = {
358668,
358669,
359066,
359067,
359068,
},
["Portail : Astranaar"] = {
279624,
},
["Destin expéditif"] = {
279787,
279794,
279801,
279805,
},
["Dans Bulbo"] = {
279819,
},
["Dans la main de Bourrique"] = {
279832,
},
["Renforcement du Cœur"] = {
279990,
280025,
280442,
280584,
},
["Renforcer le Cœur"] = {
280028,
280102,
},
["Écho du temps"] = {
280057,
281224,
281225,
281629,
},
["Apocalypse efficace"] = {
280267,
280268,
280269,
},
["Prompte vengeance"] = {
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
["Étourdissement"] = {
1245280,
},
["Salve d’azérite"] = {
280418,
280612,
288144,
},
["Matrice laser"] = {
280705,
},
["Vision du temps"] = {
280641,
},
["Connaissances de l’almanach du mielénaire"] = {
280670,
},
["Œil critique de Landoi"] = {
280672,
},
["Esprit des Kaldorei"] = {
281126,
},
["Portail : Dazar’alor"] = {
281402,
},
["Téléportation : Dazar’alor"] = {
281404,
},
["Regard scrutateur de Landoi"] = {
281545,
},
["Épiphanie de Landoi"] = {
281546,
},
["Module de précision"] = {
281791,
},
["Condensateur à itérations"] = {
281792,
},
["Rouage d’efficacité"] = {
281794,
},
["Circuit adaptatif"] = {
281795,
},
["Charge d’azérite"] = {
454439,
},
["Brouilleur de robots"] = {
281944,
290091,
},
["Chimère kaldorei"] = {
282301,
},
["Utiliser les canons du vaisseau"] = {
282357,
},
["Rappel temporel"] = {
282506,
},
["Portail : ancienne route marchande"] = {
282603,
},
["Étincelle de l’ancien"] = {
282622,
},
["Déflagration d’azérite instable"] = {
282624,
},
["Crachat lunaire"] = {
282763,
},
["Peau de Naga"] = {
282771,
298461,
},
["Lumière féerique"] = {
282798,
},
["Teleport: Horde Duo"] = {
283971,
},
["Teleport: Alliance Duo"] = {
283972,
},
["Teleport: Monkey Boss"] = {
283973,
283974,
},
["Épreuve du feu"] = {
284058,
},
["Changement temporel instable"] = {
284206,
},
["Redirection magique"] = {
284264,
},
["Lien d’âmes"] = {
1231130,
},
["Luminescence tombale"] = {
284796,
},
["Cadence des sans-os"] = {
284797,
},
["Lumière stellaire pétrifiante"] = {
285441,
},
["Éclat de Vesara"] = {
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
["Caravane en route"] = {
286224,
},
["Bijou maudit du gladiateur"] = {
363715,
},
["Tenu par un moissonneur"] = {
286406,
},
["Téléportation : Mekkanivelle"] = {
286519,
},
["Teleport: Zuldazar Raid"] = {
286635,
},
["Teleport: Crucible of Storms"] = {
286637,
},
["Munitions d’azérite"] = {
286801,
},
["Renforcement du sceptre"] = {
286849,
},
["Portail : port de Zuldazar"] = {
286854,
},
["Cascade résonante"] = {
368742,
368751,
},
["Drew Test"] = {
286914,
},
["Fissure de givre"] = {
287084,
},
["Générateur de tunnel spatiotemporel"] = {
287098,
287226,
287952,
288232,
},
["Discombobulation"] = {
287167,
},
["Evil Twin Force Cast"] = {
287222,
},
["Source de mana"] = {
287261,
},
["Déplacement chaotique"] = {
289383,
},
["Aspirateur à azérite"] = {
287635,
},
["Éclats de chaos"] = {
387387,
},
["Faille de la mort"] = {
360702,
360742,
},
["Météore chaotique"] = {
288081,
288082,
},
["Présence d’esprit"] = {
288126,
},
["Ralentissement supérieur"] = {
288599,
},
["Image prismatique"] = {
288715,
288734,
288747,
289589,
},
["Frappe écliptique"] = {
288891,
},
["Drain arcanique"] = {
1246233,
1295980,
},
["Explosion chaotique"] = {
289393,
290358,
1214959,
},
["Chevaucher avec classe"] = {
289433,
1213951,
},
["Volée"] = {
448891,
},
["Issue de secours"] = {
309963,
321335,
},
["Générateur de champ défensif"] = {
289737,
},
["Champ défensif"] = {
357738,
},
["Clair de lune incendiaire"] = {
289774,
},
["Frappe décroissante"] = {
289822,
},
["Fureur de la nuit"] = {
289823,
},
["Décret de la reine : Renvoi"] = {
290027,
},
["Noyau purifié"] = {
361489,
},
["Fureur de la guerrière de la Nuit"] = {
290285,
},
["Coup de foudre 5000"] = {
290525,
},
["Arme 4"] = {
290588,
290638,
},
["Déflagration indicible"] = {
291406,
},
["Brûlure arcanique"] = {
1222202,
},
["Égide Nano-arcanique à Neutralisation Ultrasonique Ypérisée"] = {
291838,
},
["Livraison spéciale de Riquette"] = {
292672,
},
["Champ d’annulation"] = {
303848,
303850,
},
["Barrage d’énergie"] = {
292713,
368076,
368077,
},
["Portail : ambassade de Hurlevent"] = {
293013,
1242136,
},
["Protection inébranlable"] = {
293030,
296003,
296004,
296031,
296032,
310422,
310426,
},
["Impulsion incapacitante"] = {
293031,
296203,
300009,
300010,
},
["Explosion énergétique"] = {
360644,
385959,
448219,
1242273,
},
["Dématérialisateur harmonique"] = {
293512,
306393,
312058,
},
["Explosion d’essence"] = {
359618,
361519,
369299,
392268,
417402,
430835,
},
["Excédent d’énergie"] = {
1297960,
},
["Exsanguiné"] = {
356372,
},
["Portail vers la réalité"] = {
300584,
302219,
},
["Désynchronisation"] = {
362313,
},
["Sable phasé"] = {
294493,
},
["Vol de temps"] = {
294499,
294500,
294502,
},
["Main de Navarogg"] = {
294729,
},
["Pétoire de force"] = {
294897,
},
["Sphère incapacitante"] = {
294909,
294912,
},
["Dés magiqués"] = {
295062,
},
["Galaxie cérébrale"] = {
295064,
},
["Jet lent"] = {
295109,
295150,
},
["Esquive artistique"] = {
295110,
},
["Trophées étincelants"] = {
295112,
},
["Lame étincelante"] = {
295113,
},
["Nerfs solides"] = {
295127,
},
["Neutralisation de la menace"] = {
350496,
350498,
350502,
356090,
356103,
},
["Bracelet-bouclier"] = {
295145,
},
["Téléportation aux salles Écarlates"] = {
295330,
},
["Fantasme protecteur"] = {
295969,
295971,
},
["Écho d’Azeroth"] = {
295980,
},
["Coque de protection"] = {
296038,
296104,
310425,
310442,
310443,
},
["Impulsion noire"] = {
328137,
},
["Artifice du temps"] = {
296081,
296089,
296091,
296102,
296103,
299885,
299887,
},
["Statu quo"] = {
296094,
299882,
299883,
},
["Longe d’énergie"] = {
330884,
},
["Piège de vent"] = {
296506,
296508,
296509,
300098,
},
["Explosion - A.T.O.M.I.Q. Mod. II"] = {
296533,
296541,
304719,
},
["Séparation des pouvoirs"] = {
296704,
296716,
},
["Disque du gardien"] = {
296721,
},
["Module de piège A.T.O.M.I.Q."] = {
296801,
296803,
},
["Déchaînement de puissance"] = {
296894,
302465,
},
["Poudre aux yeux A.T.O.M.I.Q."] = {
296925,
296927,
296928,
},
["Arc d’azérite"] = {
296944,
},
["Azérite apparente"] = {
297201,
297203,
297206,
},
["En formation"] = {
303227,
},
["Boumeur de Fourbidubas"] = {
297974,
},
["Rayon chaotique"] = {
298079,
},
["Fuites d’énergie"] = {
298159,
298171,
298214,
298236,
298322,
298323,
},
["Lance chargée"] = {
321034,
322137,
},
["KRISPYR"] = {
298326,
},
["Pouvoir de l’essence"] = {
298423,
},
["Âme drainée"] = {
335550,
},
["Larry Test Polymorph Centaur"] = {
298575,
},
["Repoussement"] = {
435265,
435291,
435294,
435297,
1256558,
1257615,
1287986,
1319824,
},
["Orbes arcaniques"] = {
298787,
},
["Fantasme astral"] = {
298789,
},
["Pilotage de modèle W"] = {
299134,
},
["Insensible"] = {
299144,
},
["Arcana instable"] = {
1232900,
},
["Avancez !"] = {
303480,
305399,
},
["Sanction"] = {
299276,
},
["Rayon d’eau"] = {
367557,
368149,
368172,
368308,
},
["Portail : Nazjatar"] = {
299873,
300292,
},
["Explosion d’annulation"] = {
299925,
},
["Siège"] = {
333176,
},
["Surtension"] = {
391977,
},
["Défaillance catastrophique"] = {
385572,
},
["Téléportation de Chromie"] = {
343942,
},
["Téléportation : Opération Mécagone"] = {
300433,
},
["Téléportation : sortie du donjon de Mécagone"] = {
300481,
},
["Téléportation : Radiance d’Azshara"] = {
300710,
},
["Téléportation : béhémoth des flots noirs"] = {
300711,
},
["Téléportation : dame Corsandre"] = {
300712,
},
["Téléportation : la Frayère"] = {
300713,
},
["Téléportation : Conseil naga"] = {
300720,
},
["Téléportation : Za’qul"] = {
300723,
},
["Téléportation : Azshara"] = {
300724,
},
["Téléportation : raid de Nazjatar"] = {
300775,
},
["[DNT] Knockback"] = {
1231114,
},
["Répétition de la performance"] = {
301169,
304410,
},
["Décharge contrôlée"] = {
301424,
301425,
305787,
},
["Longe de l’âme"] = {
1243162,
},
["Fusée de Norbis"] = {
302022,
302147,
},
["[DNT] Teleport"] = {
467226,
470798,
470860,
472066,
},
["Effluence arcanique déchaînée"] = {
302171,
302176,
302177,
},
["Chaos proximal"] = {
302191,
302193,
302203,
302207,
},
["Image instable"] = {
302280,
},
["Trait scindé"] = {
302282,
},
["Image des Arcanes"] = {
302410,
},
["Socle de présentation utilisé pour figurine d’Azeroth"] = {
302414,
},
["Téléportation : Palais Éternel"] = {
302415,
},
["Apparitions de Thalyssra"] = {
302492,
},
["Figurine d’Azeroth - Seconde chance"] = {
302501,
},
["Derrière la protection"] = {
302761,
302762,
},
["Éclats d’azérite"] = {
302816,
302819,
},
["Bouclier inexhaustible"] = {
302878,
},
["Toute-puissance du prodige"] = {
302995,
303017,
303018,
},
["Cœur des Arcanes"] = {
303209,
303210,
},
["Royaume de la fantaisie"] = {
303266,
},
["Résonance gênante"] = {
303316,
303318,
},
["Transport d’azérite brute"] = {
303408,
303423,
},
["Lancer d’azérite brute"] = {
303427,
},
["Tempête de l’éternelle"] = {
303722,
303725,
303726,
303731,
},
["Pluie arcanique"] = {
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
["Anneau d’amant maudit"] = {
304924,
304925,
},
["Pointe arcanique"] = {
304186,
},
["Épuisement arcanique"] = {
304482,
},
["Surcharge magique"] = {
304738,
},
["Étincelle arcanique"] = {
304810,
304811,
},
["Étreinte d’Élune"] = {
304843,
},
["Échos de Mardivas"] = {
304927,
},
["Glas divin"] = {
304971,
},
["Parchemin d’Elchaver"] = {
305006,
305007,
},
["Lentille d’Elchaver"] = {
305052,
305053,
308193,
352072,
352099,
355698,
355699,
},
["Accord du prisonnier"] = {
305293,
305295,
},
["Verrou arcanique"] = {
305885,
1293530,
},
["Rituel interdit"] = {
306290,
},
["Mana interdit"] = {
306295,
306296,
310611,
315305,
315306,
},
["Célérité spectrale"] = {
306538,
},
["Plongeon furieux"] = {
306642,
306644,
},
["Val de la pureté"] = {
306701,
307065,
},
["Décret élyséen"] = {
306830,
307046,
327839,
339893,
339894,
394985,
},
["Don du Vide"] = {
1272847,
},
["Expulsion d’anima"] = {
339768,
},
["Potion de lucidité temporaire"] = {
307423,
},
["Étincelle radieuse"] = {
307443,
307747,
314450,
376103,
376105,
},
["Vulnérabilité à l’Étincelle radieuse"] = {
307454,
376104,
},
["Lance du Bastion"] = {
307865,
307871,
307954,
307961,
307963,
},
["Carapace fissurée"] = {
1279516,
},
["Spear of Bastion Visual"] = {
308062,
358785,
358789,
},
["Flèche résonnante"] = {
308491,
308495,
308498,
314559,
},
["Super soutien"] = {
308791,
},
["Champ de projection mentale"] = {
308973,
},
["Lance agthiane"] = {
309555,
},
["Vigueur transcendée"] = {
383892,
},
["Éclair illusoire"] = {
373932,
433029,
},
["Security Bypassed Visual"] = {
310328,
},
["Armes de l’Ordre"] = {
310454,
311054,
311075,
311123,
314473,
387181,
387184,
},
["Bottes à redistribution inertielle"] = {
322227,
},
["Canon de brouillage gravimétrique"] = {
321635,
},
["Déphaseur dimensionnel"] = {
321405,
321422,
},
["Électro-saut"] = {
321419,
},
["Mesure de rétorsion"] = {
321473,
},
["Radiance d’Azeroth"] = {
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
["Afflux d’anima"] = {
323373,
331997,
},
["Heurt chargé"] = {
368465,
368712,
382768,
382780,
382783,
},
["Supplanter l’affichage de la puissance"] = {
394104,
},
["Trait d’anima"] = {
343622,
364236,
364241,
},
["Téléportation : raid de N’Zoth"] = {
311219,
},
["Téléportation : Irion"] = {
311227,
},
["Téléportation : Maut"] = {
311228,
},
["Téléportation : prophète Skitra"] = {
311230,
},
["Téléportation : Ka’zir et Zek’tix"] = {
311232,
},
["Téléportation : sombre inquisitrice Xanesh"] = {
311233,
},
["Téléportation : Vexiona"] = {
311234,
},
["Téléportation : Shad’har l’Insatiable"] = {
311235,
},
["Téléportation : Il’gynoth, la Corruption ressuscitée"] = {
311236,
},
["Téléportation : Ra Den le Spolié"] = {
311237,
},
["Téléportation : Drest’agath"] = {
311238,
},
["Téléportation : carapace de N’Zoth"] = {
311239,
},
["Téléportation : esprit de N’Zoth"] = {
311240,
},
["Totem carillonneur"] = {
311293,
324386,
324519,
324520,
324522,
324549,
356790,
356791,
},
["Intention fluctuante"] = {
311638,
},
["Saut céleste vers les clairières de Tirisfal"] = {
311695,
},
["La Barrière éternelle"] = {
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
["Sombre pouls"] = {
312183,
},
["Cœur assombri"] = {
312186,
},
["Entrave d’indignité"] = {
312202,
},
["Dîme spoliatrice"] = {
312321,
312379,
312397,
312420,
314462,
},
["Réappropriation"] = {
362052,
},
["Âmes sœurs"] = {
326434,
326967,
327097,
},
["Faveur des transcendés"] = {
325013,
},
["Réprimande retentissante"] = {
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
["Crachat d’anima"] = {
313031,
},
["Bombardement kyrian"] = {
323518,
},
["Javelot d’anima"] = {
313338,
352117,
},
["Échappement d’anima"] = {
313439,
335158,
335159,
335160,
335161,
344421,
344422,
},
["Orbe chargé"] = {
384651,
},
["Bombe d’anima déclenchée à la mort"] = {
313576,
},
["Un noble destrier"] = {
313715,
},
["Salve noire"] = {
327693,
},
["Prière du sorcier"] = {
335752,
},
["Briseur d’esprit"] = {
417569,
417577,
417582,
417590,
},
["Doute persistant"] = {
322817,
},
["Puissance fluctuante"] = {
382440,
382445,
},
["Miroirs de tourment"] = {
345417,
},
["Explosion de pouvoir"] = {
314823,
},
["Explosion lumineuse"] = {
314935,
361316,
},
["Couronne des moissonneurs"] = {
332853,
},
["Trait vaillant"] = {
315454,
342168,
348019,
},
["Renvoi astral"] = {
316367,
},
["Renvoi d’Ombreflamme"] = {
316386,
},
["[DNT] Ride Vehicle"] = {
1281731,
1296129,
},
["Charge tonitruante"] = {
316499,
316503,
},
["Barrage d’anima"] = {
316886,
337970,
339025,
},
["Portail : la Couronne de glace"] = {
316980,
},
["Étoiles infinies"] = {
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
["Venin touché par l’Antre"] = {
317626,
},
["Venin insidieux"] = {
317661,
323636,
357532,
},
["Flagellation sombre"] = {
317959,
338917,
},
["Fardeau de connaissance"] = {
317963,
},
["Frappe déferlante"] = {
317985,
335531,
336447,
},
["Horizon des évènements"] = {
362206,
363735,
411164,
1233968,
},
["Sphère purifiante"] = {
319142,
},
["Calice débordant"] = {
357747,
},
["Piège téléporteur"] = {
320834,
},
["Tourbillon d’anima"] = {
319623,
},
["Afflux d’essence"] = {
320862,
},
["Souffle d’anima"] = {
319910,
},
["Projection d’anima"] = {
339346,
343415,
},
["Anima crépitant"] = {
319995,
320006,
},
["Portail : étages d’Oribos"] = {
320076,
},
["Portal: Oribos Floors - Down"] = {
320082,
},
["Portail : Oribos"] = {
320160,
344597,
344598,
359102,
359473,
},
["Portail : sanctum de Sylvarden"] = {
320166,
},
["Évocation"] = {
320218,
424354,
},
["Dispositif explosif"] = {
320230,
320232,
},
["Onde explosive déplacée"] = {
320329,
320723,
320727,
320730,
},
["Stupéfaction !"] = {
320640,
},
["Révélation !"] = {
320641,
},
["Invocation de cristal de puissance"] = {
320787,
326899,
},
["Paradoxe du briseur temporel"] = {
356346,
},
["Âme brisée"] = {
340786,
},
["Ingestion"] = {
473662,
1222244,
1222307,
1235158,
1261710,
},
["Champ d’anima"] = {
323792,
333153,
345535,
345536,
},
["Focalisation magique"] = {
321358,
321363,
334180,
},
["Recharger l’anima"] = {
327416,
},
["Adepte du mana"] = {
321526,
},
["Trait de fée"] = {
337406,
},
["Poursuite du porteur"] = {
321759,
329779,
},
["Munition empyréenne"] = {
323372,
345540,
},
["Dispositif explosif localisé"] = {
342961,
342962,
},
["Lame d’anima"] = {
322146,
},
["Javelot chargé"] = {
322193,
325359,
327135,
337484,
338352,
},
["Course de brouettes"] = {
337338,
},
["[DNT] Periodic Dummy Ping + Threat Mod"] = {
322349,
353080,
},
["Soutien aérien"] = {
322435,
},
["Charge onirique"] = {
322745,
338800,
},
["Barrage fervent"] = {
322772,
},
["Aile-furie"] = {
324919,
},
["Lance de l’Archonte"] = {
351488,
352719,
352720,
},
["Rune d’anima"] = {
322940,
323002,
323050,
338803,
340731,
340732,
340740,
345463,
},
["Anima déchaîné"] = {
323011,
323060,
327274,
327275,
},
["Résonance maléfique"] = {
323096,
},
["[DNT] Missile"] = {
323094,
323099,
},
["Tempête stellaire d’anima"] = {
323123,
323133,
323136,
345493,
345498,
345504,
},
["Tonalité parfaite"] = {
323132,
},
["Empalement d’anima"] = {
323155,
},
["Renouveau d’anima"] = {
323229,
338802,
},
["Sentence de Xandria"] = {
323366,
},
["Colère de Xandria"] = {
323367,
},
["Dévitaliser"] = {
323531,
},
["Portail de la nécropole"] = {
323585,
},
["La traque"] = {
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
["Bave touchée par l’Antre"] = {
323642,
},
["Impact résiduel"] = {
323739,
},
["Visage éphémère"] = {
323741,
},
["Chercheur sombre"] = {
323804,
},
["Barre de charge de Dispositif explosif"] = {
323812,
},
["Barre d’énergie de Dispositif explosif"] = {
323815,
},
["Mort d’un progéniteur"] = {
323995,
},
["Portail de Sylvarden"] = {
324015,
},
["Cellule de confinement"] = {
345990,
348006,
},
["Saturation d’anima"] = {
324307,
},
["Kill Credit [DNT]"] = {
420957,
472258,
472974,
472975,
1220630,
},
["Barrage atténué"] = {
324370,
342654,
},
["Fontaine d’anima"] = {
328472,
},
["Lance chargée d’anima"] = {
324483,
},
["Marcheur préhensile"] = {
324509,
324510,
324512,
},
["Flèches d’anima"] = {
324541,
},
["Piétinement chargé"] = {
324608,
},
["Flèche d’anima"] = {
324661,
324664,
},
["Plasma ionisé"] = {
324662,
},
["Nova transcendée"] = {
325020,
325041,
},
["Flamme vaillante"] = {
325119,
327131,
342543,
},
["Glyphe de destruction"] = {
325236,
325324,
325331,
325361,
},
["Tir d’anima"] = {
325233,
},
["Explosion ralentissante"] = {
325256,
},
["Déflagration d’ascension"] = {
325283,
325315,
},
["Tir entravant"] = {
325312,
325336,
325362,
325369,
325425,
327806,
345045,
},
["Éruption d’ascension"] = {
325326,
347625,
},
["Fragments destructeurs"] = {
325351,
325357,
},
["Fardeau de rage"] = {
325385,
},
["Ralentissement cumulable de Tir entravant"] = {
325397,
},
["Étincelle hyperluminique"] = {
325399,
350796,
355922,
},
["Dévoration"] = {
1288123,
},
["Libération de fardeaux"] = {
325498,
},
["Libération de fardeau"] = {
325544,
},
["Volonté éternelle"] = {
325564,
325568,
325570,
},
["Javelots fidèles"] = {
325591,
327132,
},
["Effondrement cosmique"] = {
1234265,
1234269,
},
["Téléportation : salles de l’Expiation"] = {
348534,
},
["Picked Up Orb Cosmetics"] = {
325954,
},
["Souvenirs brisés"] = {
326123,
326124,
},
["Souvenir perçant"] = {
329437,
},
["Chaotic Spark Proc Aura"] = {
326391,
},
["Salve de javelots fidèles"] = {
326392,
326393,
},
["Renforcement de lien"] = {
326446,
326462,
326647,
},
["Téléportation d’Oribos"] = {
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
["Timbre apaisant"] = {
326552,
326555,
},
["Vol de souvenirs"] = {
326619,
326633,
},
["Renforcement lié"] = {
327022,
327139,
338411,
338525,
344991,
},
["Protection liée"] = {
327037,
},
["Concentration liée"] = {
327071,
327148,
327149,
},
["Charge d’anima"] = {
327246,
327247,
327248,
327249,
327251,
327252,
327253,
},
["Marque de pénitence"] = {
327255,
},
["Évacuation d’anima"] = {
327256,
},
["Déflagration d’anima chargé"] = {
327262,
},
["Arme imprégnée"] = {
327331,
327653,
},
["Déformation temporelle"] = {
327355,
386540,
},
["Poing rebelle"] = {
327413,
},
["Lance noire"] = {
327481,
},
["Lutte interne"] = {
327647,
327648,
},
["Crystal of Phantasms Cosmetics"] = {
327886,
},
["Cristal des fantasmes"] = {
327887,
328133,
},
["Esprits fugaces"] = {
340758,
},
["Oribos Intro - Teleport to Arbiter's Room"] = {
328075,
},
["Oribos Intro - Teleport From Arbiter's Room"] = {
328076,
},
["Explosion de mort de l’âme"] = {
328092,
328822,
},
["Offrande aux flammes"] = {
342357,
},
["Renvoyer le cristal des fantasmes"] = {
328134,
},
["Renoncement au passé"] = {
328868,
328900,
},
["Proactivité"] = {
328258,
328925,
328926,
},
["Mantra de concentration"] = {
328261,
328738,
},
["Habits purifiés"] = {
328263,
},
["Lien d’amitié"] = {
328265,
},
["Méditation de combat"] = {
328908,
328913,
328917,
345861,
},
["Bénédiction d’arme"] = {
328288,
328292,
328293,
},
["Arme bénie"] = {
328289,
328290,
},
["Cinglage"] = {
328302,
},
["Invocation du tunnel spatiotemporel A"] = {
328308,
},
["Wormhole A Area Trigger"] = {
328309,
},
["Wormhole B Area Trigger"] = {
328310,
},
["Invocation de tunnel spatiotemporel B"] = {
328312,
},
["Téléportation de tunnel spatiotemporel A à B"] = {
328313,
},
["Téléportation du tunnel spatiotemporel B à A"] = {
328315,
},
["Frappe furieuse"] = {
328318,
},
["Anima revigorant"] = {
328328,
},
["Sombres secrets"] = {
328332,
328336,
},
["Anima déchargé"] = {
328404,
328406,
},
["Déchirure dimensionnelle"] = {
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
["Oppression"] = {
328453,
},
["Grâce de l’archonte"] = {
332645,
},
["Ascension divine"] = {
329541,
},
["Transfert fracassant"] = {
328750,
},
["Âmes brisées"] = {
1227619,
},
["Renvoyer le martelet du Brise-Monde"] = {
328972,
329775,
},
["Téléportation de miroir"] = {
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
["Ralentissement d’orbe récupéré"] = {
329137,
},
["Racine d’extinction"] = {
329773,
329832,
},
["Faille explosive"] = {
329256,
329458,
329459,
335013,
355306,
355307,
355308,
362841,
},
["Phalangiste invincible"] = {
329352,
},
["Dissonance planaire"] = {
329589,
},
["Ébranler la faille"] = {
329763,
},
["Flasque d’ascendant"] = {
329776,
330752,
},
["Flasque de patience"] = {
329777,
330749,
},
["Courage exemplaire"] = {
330511,
},
["Accolades résonnantes"] = {
329781,
330859,
},
["Faille des dévoreurs"] = {
356018,
356020,
},
["Rites purificatoires"] = {
329784,
330921,
330927,
},
["Frappes vaillantes"] = {
329791,
330942,
330943,
330944,
330945,
331449,
347664,
},
["Graines d’extinction"] = {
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
["Ruse hystérique"] = {
330003,
},
["Appareil quantique insondable"] = {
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
["Crachat de dévoreur"] = {
330510,
},
["Secourir l’âme"] = {
330515,
330517,
331581,
},
["Javelot kyrian"] = {
330530,
342762,
},
["Mojo du tisse-sort"] = {
330556,
},
["Détonation de mouton"] = {
330675,
},
["Grâce kyriane"] = {
330833,
},
["Intermédiaires surchargés"] = {
330849,
},
["GGO - Test Spell - Vertical Impact"] = {
331124,
},
["Connexion profonde"] = {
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
["Charge valeureuse"] = {
331498,
},
["Cachet de clarté"] = {
331551,
},
["EXPLOSION !"] = {
331543,
},
["Filtre du forgelite"] = {
331609,
332328,
},
["Additif chargé"] = {
331610,
332336,
},
["Pinces en acier d’âme"] = {
331611,
332505,
332507,
},
["Noyau de globe de poussée étincelant"] = {
331612,
332423,
},
["Tir disruptif"] = {
331717,
331719,
},
["Plumage résistant"] = {
331725,
337697,
},
["Régénération des matériaux"] = {
331726,
332744,
332766,
},
["Épreuve de foi"] = {
331754,
331843,
342932,
342945,
},
["Assaut funèbre"] = {
331781,
},
["Essence dévorée"] = {
332291,
},
["Faim grandissante"] = {
367110,
},
["Téléportation vers Orgrimmar (Oribos)"] = {
332475,
1282337,
},
["Téléportation vers Hurlevent (Oribos)"] = {
332487,
},
["Appel à l’action de Bron"] = {
332514,
333961,
334048,
358136,
359384,
},
["Armure de centurion en anima"] = {
332516,
},
["Canon d’anima"] = {
332525,
},
["Trait revitalisant"] = {
332526,
},
["Teleport: Waiter Vehicle [DNT]"] = {
332767,
},
["Harmonie arcanique"] = {
332777,
384455,
1244328,
},
["Siphon tempétueux"] = {
332929,
384187,
384265,
},
["Éclats fracassants"] = {
371007,
371021,
},
["[DNT] Ping Rift"] = {
333611,
334379,
},
["Chevaucher Balthazar"] = {
333824,
},
["Marteau de la genèse"] = {
333935,
333943,
347685,
},
["Réinitialisation du marqueur"] = {
334001,
},
["Liens de l’aspirant"] = {
334040,
},
["Mentorat"] = {
334066,
334067,
334068,
334069,
},
["Détonation abyssale"] = {
334625,
},
["Conduits brisés"] = {
334718,
},
["Tourment de l’âme"] = {
1253703,
},
["Frappe de Xandria"] = {
334904,
},
["Ego boursouflé"] = {
335019,
},
["Spectacle outrecuidant"] = {
335020,
},
["Anima volatil"] = {
335021,
341215,
},
["Fierté toxique"] = {
335030,
335031,
},
["Puissance accablante !"] = {
335072,
},
["Souvenirs constricteurs"] = {
335251,
},
["Trait de désavoué"] = {
335268,
},
["Anima dévoré"] = {
350010,
},
["Âme éreintée"] = {
335737,
},
["Étoile polaire de l’ascendant"] = {
335576,
},
["Protection du sage"] = {
335577,
335704,
335839,
347580,
347581,
},
["Bourdon de clarté"] = {
335578,
335812,
347628,
},
["Marque de récupération"] = {
335606,
},
["Anima récupéré"] = {
335610,
},
["Charme de discorde"] = {
338129,
},
["Autre moitié"] = {
335691,
},
["Bastion de l’Archonte"] = {
335806,
335809,
335816,
},
["Tonalité limpide"] = {
335820,
335821,
335826,
},
["Courroux de la reine"] = {
336003,
},
["Cocon d’anima instable"] = {
336108,
},
["Faille dévorante"] = {
336837,
358085,
358086,
358091,
358105,
},
["Ride Runestag (DNT)"] = {
336644,
},
["Flèche imprégnée"] = {
336729,
},
["Précision du Néant"] = {
336889,
383783,
},
["Derviche d’anima"] = {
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
["Graine d’anima"] = {
337015,
337024,
337175,
},
["Vortex d’anima"] = {
337036,
337115,
337118,
},
["Tempête d’anima"] = {
337116,
337117,
362132,
362135,
364868,
365180,
365181,
365191,
},
["Nouvelle recrue"] = {
337129,
},
["Énergie déviée"] = {
337137,
382270,
382272,
},
["Artifice de l’archimage"] = {
337244,
},
["Barrière tempétueuse"] = {
337299,
382289,
382290,
},
["Cri du guetteur"] = {
337520,
},
["Expulsion chargée"] = {
359313,
},
["Rayon hyperluminique"] = {
346639,
},
["Protection solitaire"] = {
338018,
},
["Méditation solitaire"] = {
338035,
},
["Esprit solitaire"] = {
338041,
},
["Doute concentré"] = {
338080,
},
["Renforcement solitaire"] = {
338142,
},
["Bombardement magique"] = {
338382,
339221,
},
["Vision claire d’Oneth"] = {
339797,
},
["Anima chargé"] = {
338731,
},
["Échappement de forge"] = {
338789,
338790,
},
["Hâte de gangrefeu"] = {
338804,
389847,
},
["Régurgitation instable"] = {
338844,
},
["Marteau de vindicte"] = {
338925,
},
["Énergies curatives"] = {
338927,
},
["Dissipation de protection"] = {
338954,
},
["Parole démoniaque"] = {
339051,
},
["Jaillissement d’anima"] = {
339080,
},
["Anima incendiaire"] = {
339103,
339107,
},
["Blessure ouverte"] = {
339229,
},
["Glaive dentelé"] = {
390155,
},
["Muselière démoniaque"] = {
1266616,
},
["Perception d’Oneth"] = {
339800,
},
["Équilibre de toutes choses"] = {
339946,
394050,
},
["Morsure de phalynx"] = {
339947,
},
["Lacération métallique"] = {
339954,
},
["Irrévocabilité"] = {
395721,
395722,
},
["Conduits de purification"] = {
340095,
340098,
},
["Tourbillon lamevent"] = {
340144,
},
["Attaques chargées"] = {
340148,
},
["Éclair d’anima"] = {
340207,
},
["Âme paisible"] = {
340222,
},
["Dîme d’âme"] = {
340238,
},
["Cœur affamé"] = {
340325,
340335,
},
["Timbre purificateur"] = {
340592,
},
["Mot de désavoué : Bouclier"] = {
340885,
},
["Exonération"] = {
341079,
342508,
},
["Éclipse totale"] = {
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
["Charge astrale"] = {
341107,
},
["Déluge cosmique"] = {
341116,
341120,
341122,
341126,
},
["Défi de Kalisthène"] = {
341348,
},
["Éclaboussure d’Éclair de sang"] = {
341877,
},
["(DNT) Kindred Spirits"] = {
341982,
},
["Marteau de forgelite"] = {
343068,
},
["Pluie de sagesse"] = {
342150,
},
["Écho arcanique"] = {
342231,
342232,
464515,
},
["Maître du temps"] = {
342249,
},
["Piège à tunnel spatiotemporel"] = {
342338,
342339,
342340,
},
["Augmentation de la vitesse de déplacement de l’esprit fugace"] = {
342364,
},
["Poudre de perlimpinpin"] = {
373573,
},
["Éclaboussure de vent chargé d’anima"] = {
342428,
},
["Atténuation stygienne"] = {
342485,
},
["Conduire le véhicule"] = {
344851,
346805,
356815,
365854,
365902,
365910,
422195,
430390,
436078,
459291,
1232799,
1233892,
1236204,
1270680,
1287915,
1299045,
},
["Tempête de glaives"] = {
342817,
342857,
},
["Déchaîner la puissance"] = {
342854,
},
["Bouclier de stase"] = {
342874,
},
["Histornade"] = {
342880,
},
["Détonation de charge"] = {
368958,
370380,
},
["Explosion colossale"] = {
342911,
},
["Fils de pureté"] = {
342983,
342993,
},
["Réprimande du guetteur"] = {
342987,
},
["Arcanes déchaînées"] = {
343041,
},
["Canon purificateur"] = {
343056,
354667,
},
["Torche explosive"] = {
343112,
},
["Hache sombre"] = {
343138,
},
["Chronomètre soigneusement calibré"] = {
343378,
},
["Coupures de pénitence"] = {
343413,
343437,
},
["Liens incorporels"] = {
343501,
},
["Miroir lié au mana"] = {
344244,
},
["Édit des Éternels"] = {
344530,
344532,
344536,
344537,
},
["Téléportation : Oribos"] = {
344587,
},
["Anneau de sauvegarde"] = {
345027,
345028,
},
["Champ d’anima stoïque"] = {
345076,
345084,
},
["Poussière de Chatoyaile"] = {
345169,
},
["Spell Reflect Test"] = {
345127,
},
["Faveur du champion"] = {
345323,
},
["Émetteur de champ d’anima"] = {
345531,
345534,
},
["Afflux empyréen"] = {
345541,
345544,
},
["Bénédiction de sérénité"] = {
345620,
345634,
},
["Toucher de l’aspirant"] = {
345667,
345668,
},
["Armure de négociant"] = {
347993,
},
["Confisquer la contrebande"] = {
345770,
},
["Prédestination"] = {
1224865,
1225003,
1228380,
},
["Mesures de sécurité"] = {
363164,
363165,
},
["Sécurité armée"] = {
346204,
},
["Enlevé."] = {
346176,
},
["Acheminement prioritaire"] = {
346371,
},
["Distribution de courrier"] = {
346289,
346291,
},
["Brûlure de lanterne"] = {
346318,
},
["Piège entravant"] = {
346323,
},
["Liquides répandus"] = {
346329,
},
["Vague de désintégration"] = {
360998,
360999,
361001,
},
["Marchandise instable"] = {
352542,
},
["Manigances magiques"] = {
346649,
},
["Talisman de défiance destinée"] = {
346841,
346849,
346864,
},
["Résidu alchimique"] = {
346844,
},
["Défense renforcée"] = {
1234686,
},
["Mot de rappel"] = {
358713,
},
["Infuseur fantasmagorique"] = {
347234,
347235,
347236,
347237,
347238,
347239,
347240,
},
["Sort d’apparition des progéniteurs"] = {
347304,
},
["Drain d’énergie du gardien des progéniteurs"] = {
347305,
},
["Flammes de fusion"] = {
347314,
},
["Réfraction d’énergie : attaque"] = {
347321,
},
["Energy Core Cosmetics A"] = {
347328,
},
["Rayon amplificateur : attaque"] = {
347330,
347331,
},
["Impulsion disruptive"] = {
347337,
},
["Réalité désintégrée"] = {
347361,
},
["Furtivité dimensionnelle"] = {
347407,
347408,
347410,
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
["Expédié en courrier prioritaire"] = {
347771,
},
["Filtre anti-spam"] = {
347775,
},
["Armure rotative"] = {
347964,
},
["Séquestration"] = {
348003,
},
["Amplification : matrice de défense"] = {
348082,
},
["À bras le corps"] = {
348372,
},
["Dilatation temporelle"] = {
357170,
},
["Valeur inerte"] = {
348236,
},
["Champ de réfraction"] = {
348334,
348339,
348340,
348353,
},
["Mirror Teleport"] = {
348362,
},
["Sort d’invocation de noyau d’énergie"] = {
348378,
},
["Rayon amplificateur : défense"] = {
348379,
348380,
},
["Missiles de matrice de défense"] = {
348382,
348383,
},
["Cape rémanente de Ve’nari"] = {
348464,
},
["Dysfonctionnement de réanimateur spectrophasique"] = {
348478,
},
["Téléportation : Sillage nécrotique"] = {
348529,
},
["Téléportation : Malepeste"] = {
348531,
},
["Téléportation : Brumes de Tirna Scithe"] = {
348533,
},
["Téléportation : flèches de l’Ascension"] = {
348535,
},
["Téléportation : théâtre de la Souffrance"] = {
348536,
},
["Téléportation : l’Autre côté"] = {
348537,
},
["Téléportation : profondeurs Sanguines"] = {
348538,
},
["Interlude infini"] = {
348568,
},
["Broker Curator Teleport Impact [DNT]"] = {
348641,
},
["Évaluation de la menace"] = {
348784,
},
["GGO - Test - Line Attack"] = {
349795,
},
["DNT - Test Spell for Descriptions"] = {
349856,
},
["Invocation d’assassins"] = {
351124,
351125,
351126,
351127,
},
["Âme fracturée"] = {
1221010,
},
["Précognition"] = {
377362,
},
["Protection d’incantateur"] = {
350269,
},
["Décharge à fragmentation"] = {
350389,
350391,
350492,
},
["Amplification offensive"] = {
350444,
350445,
},
["Réfraction d’énergie : défense"] = {
350450,
350513,
},
["Surcharge instable"] = {
350457,
},
["Chronodoublement"] = {
1240213,
1240214,
},
["Chase with Danica (DNT)"] = {
350626,
350755,
},
["Monture visqueuse"] = {
350715,
350718,
},
["Énergie d’effondrement"] = {
350804,
},
["Dernière heure"] = {
1253805,
},
["Décharge hyperluminique"] = {
350858,
350875,
350885,
351080,
},
["Contrôle des foules"] = {
350921,
},
["Frappe par procuration"] = {
352796,
},
["Lien de relique"] = {
351088,
},
["Fragmentation énergétique"] = {
351095,
351096,
351099,
351101,
},
["Phase Transition"] = {
351104,
},
["Shurikens éclairs"] = {
351122,
},
["Voie des fidèles"] = {
351147,
352874,
352875,
352876,
},
["Nouvelle résolution"] = {
351149,
352916,
352917,
352918,
},
["Rearm Aura Check"] = {
351289,
},
["Chevaucher le centurion"] = {
351467,
},
["Espoir d’éternité"] = {
351489,
353192,
},
["Éclairer le chemin"] = {
351491,
352981,
},
["Charge surnaturelle"] = {
351531,
351561,
},
["Nova hyperluminique"] = {
351646,
},
["Ruée temporelle"] = {
395972,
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
["Technique secrète de So’leah"] = {
351952,
351953,
368510,
368512,
},
["Masse statique"] = {
351961,
},
["Accréditation frauduleuse"] = {
351987,
},
["Lien d’énergie"] = {
352020,
352547,
},
["Active Energy Core A Player Trigger"] = {
352053,
},
["Protocole de surveillance"] = {
352054,
354245,
},
["Accréditation acceptable"] = {
352091,
},
["Spectromètre brillâme"] = {
352186,
352938,
352939,
352940,
358379,
},
["Modernisation réactive"] = {
352187,
352789,
352790,
352791,
352792,
},
["Accélérateur d’anima jaillissant"] = {
352188,
353248,
353349,
360277,
},
["Soins de première classe"] = {
352273,
},
["Livraison de première classe"] = {
352274,
},
["Unstable Energy Trigger A"] = {
352376,
},
["Lien énergisant"] = {
352385,
},
["Énergie rayonnante"] = {
352386,
352394,
},
["Failles explosives"] = {
352390,
352393,
355331,
},
["Ralliement de guetteurs"] = {
352391,
},
["Postier-lémentaire miniature dans une enveloppe"] = {
352436,
352452,
352540,
},
["Puissance inexplicable"] = {
352601,
352603,
352604,
352605,
352606,
},
["Création de sentinelle"] = {
352660,
355150,
},
["Attack Sentry Creature Visuals"] = {
352661,
},
["Tirs de sentinelle"] = {
352664,
352665,
365305,
365307,
},
["Redirection fortuite"] = {
352705,
},
["Téléportation de Tal-Galan"] = {
352822,
},
["Météores cosmiques"] = {
360890,
360892,
360893,
360894,
},
["Ride with Danica to Korthia (DNT)"] = {
353113,
},
["Arcanosphère"] = {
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
["Entraves explosives"] = {
353133,
},
["Champ de communication contrôlée"] = {
353262,
353340,
},
["Communication contrôlée"] = {
353269,
},
["Rêve des Arcanes"] = {
353360,
},
["Mesure de sécurité"] = {
353424,
},
["Template Trinket Proc Trigger"] = {
353463,
},
["Brûlure de nova"] = {
353481,
},
["<DNT> Kel'Thuzad Mage Cheat Death"] = {
353495,
},
["Queue Jump"] = {
353634,
},
["Champ revigorant"] = {
353642,
354175,
},
["Repoussement d’Effondrement d’étoile"] = {
353647,
},
["Trait hyperluminique"] = {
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
["Affinité spirituelle"] = {
354115,
355435,
355779,
357564,
},
["Écho harmonique"] = {
354189,
384685,
},
["Voie des braves"] = {
354462,
},
["Voie des pestiférés"] = {
354463,
},
["Voie de la forêt brumeuse"] = {
354464,
},
["Voie de l’âme impénitente"] = {
354465,
},
["Voie de l’ascendant"] = {
354466,
},
["Voie des invaincus"] = {
354467,
},
["Voie du Loa comploteur"] = {
354468,
},
["Voie du gardien de pierre"] = {
354469,
},
["Faille du chaos"] = {
354642,
354849,
},
["Impulsion renforcée"] = {
354677,
},
["Voie du héros"] = {
354714,
354715,
354716,
354717,
354718,
354719,
354720,
354721,
367414,
},
["Champ de radiation"] = {
354741,
},
["Batterie de portails déchaînés"] = {
354786,
354824,
},
["Rayon de vigilance"] = {
354858,
},
["Résonance divine"] = {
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
["Clouage"] = {
356942,
356943,
},
["Félin spectral"] = {
356134,
356140,
358247,
358716,
},
["Anticipation effrontée"] = {
355985,
},
["Réécrire le destin"] = {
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
["Matrice de défense réactive"] = {
356813,
356857,
},
["Faille d’essence"] = {
355349,
355351,
355355,
366326,
366329,
},
["Énergie titanesque"] = {
381820,
381826,
381838,
381865,
},
["Réaction runique"] = {
355360,
},
["Effondrement d’essence"] = {
355395,
355396,
},
["Étincelle exterminatrice"] = {
355440,
},
["Mines étourdissantes"] = {
355476,
},
["Barrière de lumière foudroyante"] = {
355502,
},
["Protocole de suppression : 6"] = {
355679,
},
["Immolation chaotique"] = {
418578,
418582,
},
["Essaim endormi"] = {
358802,
},
["Langueur déconcentrée"] = {
355566,
},
["Travail de précision"] = {
355569,
},
["Amplification de fusion"] = {
355605,
},
["Frappe d’azur"] = {
355627,
362969,
430844,
1237211,
},
["Voile éolien"] = {
355634,
},
["Scintiller"] = {
355641,
1231309,
},
["Salve hyperluminique"] = {
355642,
355644,
366938,
},
["Assaut de précision"] = {
355744,
},
["Éclat de Bek"] = {
355721,
},
["Éclat de Jas"] = {
355731,
},
["Éclat de Rev"] = {
355739,
},
["Assujettissement runique"] = {
355752,
},
["Sacrifier"] = {
355944,
},
["Bâton de lumière opaque"] = {
355888,
355889,
355963,
355964,
},
["Grenade disruptive"] = {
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
["Glyphe d’entrave"] = {
355915,
},
["Brûlure d’étincelle"] = {
355930,
},
["Barrière de lumière opaque"] = {
355934,
364422,
366185,
},
["Bouclier réfracteur"] = {
355980,
356549,
},
["Explosion miroitante"] = {
355986,
},
["Faisceau segmenteur"] = {
356001,
356011,
},
["Munitions corrompues"] = {
356094,
356095,
356096,
356097,
356123,
},
["Explosion de laquais"] = {
356108,
},
["Toucher spectral"] = {
356136,
356143,
356184,
},
["Frappe profanatrice"] = {
365686,
},
["Facette d’emplacement sacrâme"] = {
356242,
},
["Intermédiaire focalisé"] = {
356271,
356602,
358316,
366177,
},
["Éradiquer"] = {
1225826,
1225827,
1226033,
1239524,
1245726,
1279200,
},
["Éruption hyperluminique"] = {
356308,
},
["Glyphe d’entrave renforcé"] = {
356324,
},
["Harmonie des sphères"] = {
356395,
},
["Explosion sidérale"] = {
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
["Impulsion irradiante"] = {
356548,
},
["Marque du chaos - Arcanes"] = {
356632,
},
["Impression chaotique - Arcanes"] = {
356658,
},
["Éclat réfringent"] = {
356663,
},
["Chaîne de garde à vue"] = {
356929,
356930,
},
["Revers hyperluminique"] = {
356967,
},
["Retraite d’éclats de lumière"] = {
357019,
357197,
},
["Bombe hyperluminique"] = {
357042,
},
["Éclat sinistre de Bek"] = {
357031,
},
["Éclat sinistre de Jas"] = {
357032,
},
["Éclat sinistre de Rev"] = {
357033,
},
["Éclat désolant de Bek"] = {
357049,
},
["Éclat désolant de Jas"] = {
357050,
},
["Éclat désolant de Rev"] = {
357051,
},
["Éclat menaçant de Bek"] = {
357058,
},
["Éclat menaçant de Jas"] = {
357060,
},
["Éclat menaçant de Rev"] = {
357061,
},
["Éclat prémonitoire de Bek"] = {
357069,
},
["Éclat prémonitoire de Jas"] = {
357071,
},
["Éclat prémonitoire de Rev"] = {
357072,
},
["Portail de raid : Oribos"] = {
357102,
},
["Onde statique des Arcanes"] = {
357109,
},
["Vulnérabilité stellaire"] = {
357190,
},
["Étoile à la dérive"] = {
357226,
357228,
},
["Pulsar errant"] = {
357238,
357256,
},
["Contemplation des étoiles"] = {
357276,
},
["Entaille énergétique"] = {
1231315,
},
["Proie isolée"] = {
357305,
357323,
},
["Secrets dévoilés"] = {
357385,
357386,
},
["Explosion éprouvante"] = {
357396,
357398,
},
["Convocation d’Élune"] = {
357479,
},
["REUSE ME - Unused Spell"] = {
357501,
},
["Jugement d’Élune"] = {
357597,
},
["Sword of Severing (Sound Only)"] = {
357680,
},
["Forge des Progéniteurs"] = {
362388,
362389,
364125,
365287,
},
["Faille mange-monde"] = {
358374,
358375,
358996,
},
["Orbe mange-monde"] = {
358370,
},
["Épreuve du doute"] = {
358404,
},
["Cavaliers déchus"] = {
359018,
},
["Lumière explosive"] = {
358535,
},
["Déguisement acceptable"] = {
358541,
358626,
},
["Bombe d’essence"] = {
358587,
1236792,
1236803,
},
["Décharge d’anima"] = {
358604,
},
["Morsure subite"] = {
358730,
},
["Destin brisé"] = {
1237188,
},
["Afflux d’éternité"] = {
359073,
359077,
359090,
382411,
387839,
431191,
431192,
431238,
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
["[DNT] Test Sound Progenitor Bolt"] = {
359428,
},
["Allonge de phase"] = {
359459,
},
["Derviche danseur"] = {
359469,
},
["Dispersion émergente"] = {
359474,
},
["[DNT] Test Sound Progenitor Big Bolt"] = {
359499,
},
["[DNT] Broker Flare Area Trigger"] = {
359506,
},
["Interférences statiques"] = {
359525,
},
["Dérésolution"] = {
359608,
359686,
366365,
368741,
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
["Chevaucher Kbato"] = {
359726,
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
["Éclair de mélancolie"] = {
364240,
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
["Appel de l’ascension"] = {
361066,
},
["Réminiscence"] = {
1255183,
1255184,
},
["Rafale réfractée"] = {
366691,
366692,
366693,
},
["Libération d’éphémères"] = {
361004,
},
["Perception de puissance"] = {
361021,
361022,
},
["Chevaucher un nématracien accéléré"] = {
361071,
361174,
},
["Hâte hyperluminique"] = {
361088,
367222,
},
["Pylône de confluence renforcé"] = {
361101,
361109,
361121,
},
["Retour au sommet"] = {
361164,
},
["Calamité contrôlée"] = {
361201,
},
["Rappel de masse"] = {
361178,
461528,
},
["Volée ancrée"] = {
365894,
},
["Étincelles de puissance"] = {
361293,
361295,
},
["Ruée sauvage"] = {
361604,
362381,
367357,
},
["Noyaux de destruction"] = {
361341,
},
["Arc d’oblitération"] = {
361367,
},
["Fardeau de vie"] = {
361433,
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
["Graines desséchées"] = {
361566,
361567,
},
["Nova flétrissante"] = {
361581,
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
374788,
406313,
},
["Imprégnation déchaînée"] = {
361967,
},
["Hymne des Éternels"] = {
365382,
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
["Cadavres explosifs"] = {
362124,
},
["Abri d’anima"] = {
362133,
362134,
362270,
364870,
364899,
},
["Frappes corrompues"] = {
362171,
},
["Blessure corrompue"] = {
362172,
},
["Potion de bouclier"] = {
362197,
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
["Floraison mange-vice"] = {
362328,
362329,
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
["Teleport (INTERNAL)"] = {
362502,
362519,
362522,
},
["Volée de plumes"] = {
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
["Fragments de tunnel spatiotemporel"] = {
362690,
362691,
},
["Tunnel spatiotemporel interdimensionnel"] = {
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
["Résolution de gladiateur"] = {
362699,
},
["Éjection de tachyons"] = {
362768,
362769,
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
["Glyphe de transfert"] = {
362801,
362802,
362803,
362833,
362834,
362835,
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
["Explosions de faille fracturante"] = {
362838,
362839,
362840,
362842,
363691,
365615,
365617,
},
["Nova éclair hyperluminique"] = {
362849,
362850,
},
["Projectiles arcaniques"] = {
362916,
373326,
387974,
387975,
396390,
404901,
404902,
},
["Écrasement de l’infini"] = {
362985,
362992,
},
["Summon Orb [DNT]"] = {
362997,
},
["Zèle éphémère"] = {
363036,
363037,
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
["Aéronef"] = {
460140,
460142,
460221,
460222,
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
["Maître des sauts de sphère"] = {
363171,
},
["Réacteur de l’éternité"] = {
368146,
},
["Sceau mystérieux"] = {
363311,
363345,
363347,
363348,
},
["[DNT] Console 1 - Is Deactivated - Set Auto Reopen Console Timer"] = {
363316,
},
["Auto-reconstruction"] = {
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
["[DNT] Energy Wall - Maintain Area Trigger for Active Wall Gossip"] = {
363423,
},
["Rayon éphémère"] = {
363514,
363515,
},
["Téléportation : boss des remparts"] = {
363457,
},
["Téléportation : Dausegne"] = {
363460,
},
["Téléportation : Conseil de la mort"] = {
363463,
},
["Téléportation : Lihuvim"] = {
363464,
},
["Téléportation : Skolex"] = {
363465,
},
["Téléportation : artificier Xy’mox"] = {
363477,
},
["Résonateur du gladiateur"] = {
363491,
},
["Téléportation : Halondrus"] = {
363493,
},
["Aligneur de l’architecte"] = {
363789,
363793,
},
["Téléportation : Anduin"] = {
363499,
},
["Téléportation : Zovaal"] = {
363501,
},
["Téléportation : seigneurs de l’effroi"] = {
363504,
},
["Téléportation : Rygelon"] = {
363505,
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
["[DNT] Broker X - Maintain Area Trigger for Enter Cave/Area One Liner"] = {
363588,
},
["Explosion de faille fracturante"] = {
363639,
363643,
363651,
363692,
363694,
363695,
},
["Énergie déconstructrice"] = {
363676,
363795,
},
["Explosion déconstructrice"] = {
363681,
},
["Rayon de coupe"] = {
363780,
},
["Âme sanglante"] = {
363831,
},
["Maître de l’approche des reliques"] = {
363958,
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
["Renforts hyperluminiques"] = {
364018,
364021,
364047,
364049,
364052,
369626,
},
["Ascension hyperluminique"] = {
367509,
},
["Réaction statique"] = {
364074,
374633,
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
},
["Bénédiction du bronze"] = {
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
["Rituel de ruine"] = {
364349,
387156,
387157,
},
["Barrage de canonnière"] = {
364373,
},
["Tir de barrage"] = {
364375,
},
["Barrage hyperluminique"] = {
364376,
},
["Pilier céleste"] = {
365478,
},
["Connaissance"] = {
469926,
},
["Éclair hyperluminique"] = {
366189,
},
["Fusion de noyau d’antimatière"] = {
364432,
},
["Frappe hyperluminique"] = {
364442,
},
["Téléportation : centre Cosmique"] = {
364475,
},
["Résonance de Pocopoc"] = {
365159,
},
["Noyau fracturé"] = {
364845,
},
["Assaut illusoire"] = {
364888,
364889,
},
["Puissance ombreuse"] = {
364920,
365097,
},
["Chevaucher la Jiro primordiale"] = {
364946,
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
["Floraison revigorante"] = {
365037,
365038,
365306,
365308,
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
["Frappes protectrices"] = {
365175,
},
["Création d’Automa sentinelle"] = {
365257,
366026,
368868,
},
["Automa sentinelle"] = {
365258,
},
["Frappes d’humilité"] = {
365270,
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
["Caresse ombreuse"] = {
365473,
},
["Soleil assombri"] = {
365475,
},
["Lune assombrie"] = {
365476,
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
["Ordres du surveillant"] = {
365700,
365701,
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
["Explosion d’artéfact"] = {
365847,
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
["Matrice étincelante"] = {
366121,
},
["Décodé"] = {
366122,
},
["Réversion"] = {
366155,
367364,
},
["Émanation toxiciale"] = {
366184,
},
["Frappes de lumière opaque"] = {
366193,
366194,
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
420236,
420237,
424580,
1246948,
1295133,
},
["Amas de gravitons"] = {
366217,
},
["[DNT] Visual"] = {
463824,
},
["Frappe vorace"] = {
366227,
366228,
},
["Protocole de sécurité"] = {
366277,
},
["Suppression en chaîne"] = {
366287,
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
["Broyeur de mondes"] = {
366377,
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
["Déferlement d’azérite"] = {
366405,
366408,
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
["Téléportation : foyer Immortel"] = {
366611,
},
["[DNT] Set Achievement State"] = {
366642,
},
["Fendeur de mondes"] = {
366776,
},
["Radiation d’azérite"] = {
366703,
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
["Portail vers Tourment"] = {
366748,
},
["Continuum de pièges de stase"] = {
366752,
},
["Assaut hyperluminique"] = {
366758,
366759,
},
["Azérite consommée"] = {
366777,
},
["Azérite viciée"] = {
366782,
},
["Noyau radioactif"] = {
366943,
},
["Disloqueur de mondes"] = {
367053,
367054,
},
["Piège primitif"] = {
367077,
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
["Chemin du Marchand dégourdi"] = {
367416,
},
["Instrument de dispersion du protecteur"] = {
367472,
},
["Vague de poussière"] = {
367486,
},
["Explosion hyperluminique"] = {
1231674,
},
["Rafale réformatrice"] = {
367549,
},
["Rafale cosmique"] = {
367760,
},
["Rayon d’eau 2"] = {
367773,
},
["Éclat de faille palpitant"] = {
368747,
},
["Noyau d’intensité du récupérateur"] = {
367836,
368932,
},
["Infusion céleste"] = {
367907,
},
["Sinistre éclipse"] = {
369287,
369318,
},
["Singularité suprême"] = {
368845,
368863,
368865,
},
["Jugement altéré"] = {
369165,
},
["Amorcé"] = {
367965,
368074,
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
["Faim saisissante"] = {
368374,
},
["Sol dévoré"] = {
368378,
},
["Heures difficiles"] = {
368412,
368415,
368435,
},
["Étincelle de puissance"] = {
368430,
},
["Marées cosmiques"] = {
368445,
},
["Jumeau dimensionnel"] = {
368450,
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
["Téléportation : Emprise de la domination"] = {
368563,
},
["Explosion de lumière foudroyante"] = {
368580,
368582,
368584,
},
["Pylône de lumière foudroyante"] = {
368607,
},
["Reliques de contrebande"] = {
368627,
},
["Faveur de l’Éternel"] = {
368687,
368688,
},
["Bénédiction du commandement divin"] = {
368694,
368699,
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
["Contrebande de reliques"] = {
368909,
},
["Collection de reliques"] = {
368911,
},
["Charge instable"] = {
368959,
368960,
},
["Rayon brise-planète"] = {
369207,
},
["Œil de l’infini"] = {
369375,
397565,
411165,
},
["Cape rémanente de l’Exil"] = {
369379,
},
["Cristaux de ralentissement temporel"] = {
369436,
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
["Attaque de chaloupe !"] = {
375072,
375074,
375075,
},
["Blast"] = {
369863,
},
["Portail : Lune-d’Argent"] = {
369902,
1248490,
1259194,
1259200,
},
["Relic Keeper"] = {
369964,
370017,
},
["Maillage imprégné d’éphémères"] = {
370353,
},
["Imprégnation fatidique : Étincelle de création"] = {
370404,
},
["Teleport: Tazavesh"] = {
370469,
},
["Téléportation vers Hurlevent (Valdrakken)"] = {
370477,
},
["Téléportation vers Orgrimmar (Valdrakken)"] = {
370493,
},
["Fidèle d’Élune"] = {
370588,
},
["Rupture cristalline"] = {
370766,
},
["Montée de puissance"] = {
376850,
},
["Saturation arcanique"] = {
370862,
},
["Catastrophe récente"] = {
371001,
},
["Teleport (Cosmetic)"] = {
371139,
},
["Training - Kill Credit Spell"] = {
371165,
},
["Émetteur de reconfiguration"] = {
371226,
371254,
371273,
371697,
371840,
373233,
},
["Furie à huit pattes"] = {
372501,
},
["Raid fatidique"] = {
371278,
},
["Éclair des arcanes"] = {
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
["Training - Conversation Spell"] = {
371307,
},
["Éruption de reconfiguration"] = {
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
["Explosion de barrière protoformelle"] = {
371720,
},
["Échos arcaniques"] = {
423640,
423642,
423643,
},
["Essence réplicante"] = {
372286,
372287,
372343,
372359,
372443,
372445,
},
["Désintégration totale"] = {
411354,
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
["[DNT] Lathos zapped"] = {
372569,
},
["Rune de guérison"] = {
382721,
382728,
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
["Training - Spell Visual (YGR)"] = {
372774,
},
["Affinité d’azur"] = {
376890,
},
["[DNT] Lathos sacrifice"] = {
373186,
},
["Voie de sire Denathrius"] = {
373190,
},
["Voie de l’âme tourmentée"] = {
373191,
},
["Voie des Fondateurs"] = {
373192,
},
["Voie héroïque"] = {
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
["Malédiction"] = {
1283470,
1283474,
},
["Voie du gardien déchu"] = {
373262,
},
["Voie du prince ferrailleur"] = {
373274,
},
["Graine de feu semperardent"] = {
373523,
373529,
},
["Invocation d’image draconique"] = {
384223,
},
["Frappe draconique"] = {
384978,
},
["Jeune Dragonnet vicieux"] = {
373751,
},
["Weakening Poison"] = {
373784,
},
["Brûlure céleste"] = {
373908,
},
["Énergie céleste"] = {
373910,
},
["Extraction de tempête"] = {
374132,
},
["Rayon des arcanes"] = {
1282050,
1282051,
},
["Arcane Crystal Channel [DNT]"] = {
374189,
378878,
},
["Bombe d’énergie"] = {
374350,
374352,
454366,
},
["Bond arcanique"] = {
383960,
},
["Monture de médaillon stratifiée"] = {
376381,
},
["Sève urticante"] = {
374523,
},
["Éblouissement"] = {
374563,
},
["Piétinement dévorant"] = {
374731,
},
["Pouvoir des arcanes"] = {
452548,
},
["Écailles brillantes"] = {
374778,
},
["Frappe imprégnée"] = {
374789,
375296,
375363,
},
["Spirale temporelle"] = {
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
["Fers arcaniques"] = {
375237,
392337,
},
["[DNT] Close Rift"] = {
435396,
},
["Tranchant gravé"] = {
375289,
},
["Croissance erratique"] = {
375596,
375602,
},
["Esquille"] = {
1241149,
},
["Éruption sauvage"] = {
375650,
},
["Terre imprégnée"] = {
375649,
},
["Magie incendiaire"] = {
375684,
},
["Éruption des arcanes"] = {
385037,
385075,
385078,
398978,
398980,
474414,
1246208,
},
["Tranche d’éternité"] = {
375757,
},
["Causalité"] = {
375777,
},
["Lien de la garde-couvée"] = {
375809,
396175,
396177,
},
["Fureur de la garde-couvée"] = {
375879,
},
["Souffle de vent"] = {
463135,
},
["Gueule colossale"] = {
376156,
},
["Zone d’éternité"] = {
376325,
},
["Orbe d’éternité"] = {
376188,
376194,
376292,
376293,
376319,
376321,
},
["Inverser le cours du temps"] = {
376208,
376209,
455346,
},
["Déflagration des arcanes"] = {
377269,
378314,
382639,
382872,
394569,
400569,
427885,
1239718,
},
["Amict des bleus"] = {
387143,
},
["Jambards des possibles ardents"] = {
387318,
387324,
},
["Bandelettes de bronze"] = {
388081,
388083,
},
["Arcanobombe"] = {
376607,
},
["Baguette de négation"] = {
376773,
379020,
},
["Explosion des arcanes"] = {
376831,
394411,
405062,
406554,
424314,
461508,
1261262,
1278269,
1285445,
1285450,
1293828,
},
["Essence manifeste"] = {
376833,
},
["Laser de sécurité"] = {
376857,
},
["Salve instable"] = {
376860,
},
["Célérité de marcheur du temps"] = {
376926,
385482,
},
["Entrain des marcheurs du temps"] = {
376939,
},
["Barrage des arcanes"] = {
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
["Puits temporel"] = {
377395,
377405,
},
["Flamme bleue incendiaire"] = {
377420,
},
["Promesse de la garde-couvée"] = {
394457,
},
["Éruption temporelle"] = {
377561,
393044,
393045,
394137,
},
["Fated Raid"] = {
377593,
},
["Lecture des tablettes"] = {
377687,
},
["Barrière arcanique"] = {
382143,
405929,
463905,
1231726,
1243656,
1250927,
1258558,
1262564,
},
["Heure dorée"] = {
378213,
},
["Voile d’annulation"] = {
378464,
1241352,
},
["Sectionnement magique"] = {
378832,
},
["Salve arcanique"] = {
378850,
378851,
384452,
1216250,
1216253,
1242974,
1293512,
1293513,
},
["Barrière de la console principale"] = {
378976,
},
["Bulle de console arcanique"] = {
379016,
},
["Anomalie fantasque des ruines de Karnthar"] = {
379398,
},
["Anomalie des ruines de Karnthar"] = {
379424,
},
["Déchirure de magie"] = {
381582,
},
["Collecteur d’énergie"] = {
381858,
},
["Dans une tempête de vent vorace"] = {
381909,
},
["Rannan améliore le S.U.P.E.R."] = {
382031,
},
["Cœur fissuré de Krânombrel"] = {
382052,
},
["Arcanes instables"] = {
382055,
},
["Ancien tome noir"] = {
384144,
},
["Gangue vitale débordante"] = {
384646,
385999,
},
["Trait de sentinelle"] = {
382111,
},
["Vol de pouvoir"] = {
382126,
},
["Écrasement arcanique"] = {
382179,
388332,
423688,
},
["Orbe de dévastation"] = {
382261,
382262,
418112,
},
["Vol temporel"] = {
382264,
},
["Piétinement renforcé"] = {
382308,
},
["Frappe d’interruption"] = {
382454,
1320361,
},
["Contournement de mécanisme"] = {
382501,
382502,
},
["Réduplication"] = {
382569,
},
["Tir fulgurant"] = {
382617,
},
["Arcane Explosion - Rannan"] = {
382606,
},
["Soin des écailles"] = {
382704,
},
["Épuration des arcanes"] = {
382829,
},
["Chrono-boucle"] = {
383005,
},
["Remonter les dégâts"] = {
383033,
},
["Bien armé"] = {
383257,
},
["Reconstruction accélérée"] = {
383836,
},
["Barrière ablative"] = {
383840,
384020,
},
["Étincelle réactive"] = {
383952,
383955,
},
["Brûlure lente"] = {
393036,
393037,
},
["Déferlement statique"] = {
384014,
384015,
384016,
384021,
},
["Fragmentation d’essence"] = {
384048,
384251,
},
["Prix du pouvoir"] = {
384050,
},
["Choc de cristal"] = {
450037,
},
["Déflagration de précision"] = {
384114,
},
["Restauration de précision"] = {
384126,
},
["Énergie accablante"] = {
384132,
384625,
},
["Poudre revigorante"] = {
384280,
},
["Ultime surtension"] = {
384329,
384332,
384333,
},
["Rat-é !"] = {
384383,
},
["Renforcement de barrière"] = {
384478,
},
["Bombe anti-magie"] = {
384601,
},
["Génie d’exception"] = {
384612,
},
["Surnaturel"] = {
384658,
},
["Rugissement cristallin"] = {
384696,
384699,
},
["Miroitement"] = {
384763,
384807,
},
["Fin des temps de recharge"] = {
385034,
417703,
},
["Imprégnation d’énergie des Titans"] = {
385049,
},
["Vortex crépitant"] = {
385153,
385159,
385267,
},
["Caveau des Incarnations"] = {
385182,
},
["Déferlement violent"] = {
385329,
},
["Detonating Crystal Near Death Cosmetic"] = {
385332,
},
["Balayage arcanique"] = {
1239766,
},
["Fléchette curative"] = {
385375,
},
["Stase arcanique"] = {
393321,
393442,
393446,
},
["Bond temporel"] = {
385384,
404977,
},
["Destruction déchaînée"] = {
385399,
388804,
},
["Ouille, ouille, ouille !"] = {
385409,
},
["Image rémanente"] = {
431875,
},
["[DNT] Position Script"] = {
385499,
},
["Miasme étrangleur"] = {
385527,
},
["Cristaux explosifs"] = {
385530,
},
["Orbe ancien"] = {
385578,
385579,
},
["État de grâce"] = {
1249540,
},
["Écho de tempête"] = {
1238873,
1238874,
1238878,
},
["Renversement de table"] = {
386214,
},
["Maladie de cristal"] = {
385903,
433522,
},
["Destruction des cristaux"] = {
385906,
},
["Invocation de nourriture draconique"] = {
386072,
},
["Mana corrompu"] = {
386201,
},
["Combustion d’âme"] = {
386265,
},
["Bénédiction de Mérithra"] = {
1256581,
1256688,
},
["Regard de l’inquisitrice"] = {
386401,
386402,
386448,
},
["Vertex Color Black (100%) [DNT]"] = {
386359,
},
["Œil de l’inquisitrice"] = {
386389,
},
["Yeux de l’inquisitrice"] = {
386393,
386396,
},
["Iridescence : bleue"] = {
386399,
399370,
},
["Consommation arcanique"] = {
386516,
},
["Assez !"] = {
386518,
386520,
},
["Bond d’effacement"] = {
386526,
386536,
},
["Fléau en éveil"] = {
386546,
386549,
},
["Chronoéclair"] = {
386675,
},
["Hyper impact"] = {
386808,
},
["Coup des arcanes"] = {
387067,
422813,
},
["Étoffe-du-temps tissée"] = {
387140,
393993,
},
["Fragment temporel"] = {
387141,
},
["Faveur des congrégations"] = {
387168,
387169,
},
["Frappe d’enracinement"] = {
387192,
},
["Prélèvement"] = {
1244511,
},
["Vent soigneur"] = {
387224,
391542,
394806,
},
["Vapeurs mystiques"] = {
387564,
},
["Cape des maints visages"] = {
395130,
},
["Trait électromagnétique 2000"] = {
387694,
},
["Bombe astrale"] = {
387843,
},
["Nova astrale"] = {
387848,
},
["Catastrophe"] = {
1253769,
1256676,
},
["Tourbillon astral"] = {
387932,
1270346,
1270349,
1279630,
},
["Habit en trame-d’azur"] = {
388055,
393987,
},
["Rune du caveau"] = {
388072,
},
["Balafre d’âme"] = {
390181,
},
["Bouclier d’éclat"] = {
388192,
},
["Shard Shield Periodic [DNT]"] = {
388194,
},
["Shard Shield Death [DNT]"] = {
388200,
},
["Énergisation de Vexamus"] = {
388462,
},
["Cours monotone"] = {
388392,
},
["Tome de pouvoir instable"] = {
388560,
388583,
389343,
},
["Miasme oppressant"] = {
388770,
388773,
388777,
},
["Aspiration de puissance"] = {
388820,
388822,
454362,
},
["Embuscade vicieuse"] = {
388940,
},
["Soufflefaille"] = {
388957,
388958,
388976,
},
["Éruption d’énergie"] = {
388996,
},
["Invocation de fragments de géode"] = {
389041,
},
["Ensemble d’équipement de chevaucheur de dragon"] = {
389102,
},
["Éclair des arcanes maudit"] = {
389098,
},
["Arcane Mana [DNT]"] = {
389248,
389252,
},
["Pulsation annulatrice"] = {
389446,
454600,
},
["Étincelle primordiale"] = {
390546,
},
["Proie affaiblie"] = {
1247415,
},
["Tome lourd"] = {
389804,
},
["Cachet de dépit"] = {
389815,
389858,
389860,
390163,
},
["Convergence arcanique"] = {
1226260,
},
["Déflagration convergente"] = {
390208,
},
["Surcharge sanglante"] = {
390211,
},
["Forme décroissante"] = {
390300,
},
["Écailles endurcies"] = {
390301,
397516,
},
["Disjonction arcanique"] = {
390305,
},
["Fragment d’orbe ancien"] = {
390461,
390462,
},
["Fureur des Aspects"] = {
390386,
397744,
431286,
},
["Arcana explosive"] = {
390660,
},
["Souffle de givre-sort"] = {
391118,
391120,
},
["Roule ma boule"] = {
391157,
391360,
},
["Énergie débridée"] = {
1293612,
},
["Salve des arcanes"] = {
392082,
392083,
392085,
1244985,
1258452,
1258453,
},
["Cellule arcanique instable"] = {
392104,
},
["Sables érosifs"] = {
392097,
},
["Sables rugissants"] = {
392106,
},
["Boule arcanique instable"] = {
392136,
392137,
392138,
},
["Pierre de puissance azur"] = {
392166,
},
["Rose du val"] = {
392171,
},
["[DNT] Blue Dragon Missile Low"] = {
392240,
},
["Râtelier à parchemins"] = {
392397,
},
["[DNT] Flying from Archives to Assembly"] = {
392658,
392664,
392667,
},
["Bulles gastriques"] = {
393003,
393015,
},
["Peau sensible"] = {
393008,
},
["Absolument fabuleux"] = {
393021,
},
["[DNT] Stalker: Achievement Visual"] = {
393214,
},
["Voie de l’héritage du gardien"] = {
393222,
},
["Voie du défenseur du nid"] = {
393256,
},
["Voie des plaines du vent"] = {
393262,
},
["Voie des Bois pourrissants"] = {
393267,
},
["Voie du diplôme draconique"] = {
393273,
},
["Voie du trésor d’obsidienne"] = {
393276,
},
["Voie des secrets arcaniques"] = {
393279,
},
["Voie du réservoir titanesque"] = {
393283,
},
["[DNT] Achievement: Vista 10"] = {
393287,
},
["[DNT] Achievement: Vista 01"] = {
393288,
},
["Piège inversé"] = {
393507,
},
["Voie de la valeur"] = {
393764,
},
["Voie de la grande magistrice"] = {
393766,
},
["Affranchissement"] = {
393884,
},
["Distorsion de Tissétoile"] = {
393942,
},
["Trame de Tissétoile"] = {
393944,
},
["Ami des Faë"] = {
394081,
394083,
},
["Firmament fracturé"] = {
394094,
394103,
394106,
394108,
},
["Mélodies oubliées"] = {
394392,
},
["Cieux divisés"] = {
395110,
},
["Pouic !"] = {
395179,
},
["Offensive arcanique"] = {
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
["Téléportation : Valdrakken"] = {
395277,
},
["Portail : Valdrakken"] = {
395286,
395289,
},
["Heurtoir titanesque"] = {
395299,
},
["Catastrophe d’Azur"] = {
395300,
395304,
},
["Émanation arcanique"] = {
395319,
395343,
395348,
395597,
395740,
395741,
},
["Identité fragmentée"] = {
395352,
395353,
},
["Crapauds visqueux"] = {
395440,
395444,
395445,
},
["Condamner"] = {
395485,
},
["Hâte méprisante"] = {
395492,
395495,
395498,
},
["Adoration lénifiante"] = {
395505,
395516,
395517,
395518,
395532,
395535,
},
["Trait temporel"] = {
395507,
},
["Temps de préparation"] = {
395602,
395603,
},
["Arcane Energy [DNT]"] = {
395607,
},
["Invocation terrifiante"] = {
395639,
395640,
395641,
395642,
395649,
},
["Brute Energize Aura [DNT]"] = {
395689,
},
["Brutalité débridée"] = {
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
["Retour de l’Irrévocabilité"] = {
395739,
},
["Tissage de mana"] = {
395954,
395955,
395956,
395957,
},
["Bénédiction de chronomancien"] = {
395971,
},
["Téléportation : Grim Batol"] = {
396121,
},
["Téléportation : l’offensive nokhud"] = {
396123,
},
["Téléportation : caveau d’Azur"] = {
396125,
},
["Téléportation : académie d’Algeth’ar"] = {
396126,
},
["Téléportation : Uldaman – l’héritage de Tyr"] = {
396127,
},
["Téléportation : Neltharus"] = {
396128,
},
["Téléportation : creux des Fougerobes"] = {
396129,
},
["Téléportation : salles de l’Imprégnation"] = {
396130,
},
["Téléportation : temple du Serpent de jade"] = {
396132,
},
["Métamorphose : siège raffiné"] = {
396623,
},
["Métamorphose : réverbère"] = {
396693,
},
["Métamorphose – proto-dragonnet"] = {
396815,
},
["Larme d’essence"] = {
396854,
},
["Décharge dissuasive"] = {
396969,
396971,
},
["Alignement matériel"] = {
397036,
},
["Déchirure corporelle"] = {
397041,
},
["Sortie de stase"] = {
398617,
399717,
},
["Recalibrage atomique"] = {
399502,
},
["Enchantement défensif"] = {
399666,
},
["Transformation en Olie"] = {
399697,
},
["Bombardement d’azur"] = {
399721,
399722,
399739,
},
["Invocation d’un cristal transdimensionnel"] = {
399744,
},
["Renforts transdimensionnels"] = {
399746,
399750,
},
["Creuser plus profond"] = {
400025,
},
["Souffle des arcanes"] = {
406345,
1237937,
1240884,
},
["Trait d’époque"] = {
400165,
1254720,
1254721,
},
["Volée corrodante"] = {
400180,
413606,
413607,
},
["Nuit sans lune"] = {
400278,
400360,
},
["10.1 Ch.2 - Kill Credit Conversation - opening conversation"] = {
400343,
},
["Anneau de force unifiée"] = {
400364,
},
["Notes d’expédition de la Flamme fracturée"] = {
400550,
},
["Spéléo !"] = {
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
["Retour spéléo !"] = {
400565,
},
["Annihilation infinie"] = {
400597,
401463,
401482,
},
["Frappe diviseuse"] = {
400641,
408239,
408242,
},
["Siphon de pierre de vœu"] = {
400642,
402070,
408768,
408782,
},
["Etincelle de Tyr"] = {
400649,
400679,
400680,
400681,
400683,
},
["[DNT] In Imbu"] = {
400750,
},
["Détection !"] = {
401087,
1277033,
},
["Égide réflectrice des arcanes"] = {
401090,
401091,
},
["Reflet de cristal"] = {
401211,
},
["Flux d’énergie"] = {
401357,
401359,
},
["Récupération d’époque"] = {
401365,
416141,
416241,
},
["Hurlement oppressant"] = {
401384,
401386,
},
["Piétinement de sable"] = {
401420,
405813,
405817,
412907,
},
["Bassin de sable flétri"] = {
401425,
401794,
412944,
418420,
},
["Ratissé"] = {
401505,
},
["Désintégration de masse"] = {
401642,
401680,
401704,
402600,
403067,
436335,
436336,
},
["Image des arcanes"] = {
1297745,
},
["Stase temporelle"] = {
401667,
},
["Intensification scintillante"] = {
401810,
401819,
403047,
},
["Désagrégation"] = {
435028,
1248123,
},
["Éon fracassé"] = {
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
["Tissage paralysant"] = {
402769,
},
["Énergie corrosive"] = {
402812,
402815,
},
["Effet de disparition d’objet de jeu"] = {
402892,
469129,
470621,
},
["Pierre de magma déchaîné"] = {
404741,
},
["Pierre gangrenée instable"] = {
402934,
},
["Pierre de mana étincelante"] = {
402943,
403503,
},
["Pierre arcanique vrombissante"] = {
402947,
405206,
405209,
},
["Pierre de musique harmonique"] = {
402948,
405236,
},
["Pierre pastel sombre"] = {
402955,
405257,
},
["Résidu d’éon"] = {
403106,
403255,
403486,
},
["Explosion de résidu"] = {
403259,
417480,
},
["Harmonisation avec le Vol de bronze"] = {
403265,
403296,
},
["Afflux déchaîné"] = {
403275,
},
["Fumée chaotique"] = {
403321,
},
["Vase expérimentale"] = {
403682,
},
["Clairvoyance de Nasz’uro"] = {
403477,
403500,
405065,
},
["Pièges de stase"] = {
403567,
403568,
403569,
},
["Confinement total"] = {
403576,
403577,
403580,
},
["Souffle des présages"] = {
403631,
403755,
409632,
409990,
},
["Réaction violente"] = {
403845,
},
["Temps en décomposition"] = {
403910,
405672,
},
["Chrono-effacé"] = {
404141,
405478,
405696,
},
["Chrono-effacement"] = {
404142,
404193,
405448,
},
["Défi au destin"] = {
404196,
404381,
},
["Tempête de sorcellerie"] = {
404216,
404266,
404619,
1241108,
1241113,
},
["Rafale arcanique"] = {
404220,
1241107,
},
["Essence temporelle"] = {
404315,
406523,
406528,
},
["Sablier vide"] = {
404369,
},
["Fragments du temps"] = {
404544,
404650,
405431,
},
["[DNT] Snowball - Critter Ride Vehicle"] = {
404618,
},
["Hurlement détonant"] = {
404754,
},
["Protocole de reconstruction"] = {
404779,
404799,
},
["Salve d’énergie"] = {
404807,
},
["Miroir de destin"] = {
404908,
412774,
413786,
},
["Essence instable"] = {
405074,
405077,
407327,
407499,
408462,
408486,
1232577,
},
["Cœur d’orbe bourdonnant"] = {
405211,
},
["[DNT] Critter Ping"] = {
405144,
},
["Portail : siège des Aspects"] = {
405193,
},
["Faisceau des arcanes"] = {
405315,
},
["Désertion"] = {
405692,
},
["Cisaille temporelle"] = {
406408,
},
["Contrecoup temporel"] = {
405946,
406100,
429363,
},
["[DNT] Bronk ride cart"] = {
405959,
},
["Fragments d’éon"] = {
405965,
405968,
405970,
406179,
},
["Sables nourrissants"] = {
406041,
406043,
406054,
},
["Selon sa volonté"] = {
406378,
},
["Zone de puissance d’azur"] = {
406399,
},
["Puissance d’azur"] = {
406414,
},
["Tombeau de larmes"] = {
406426,
},
["Essence volatile"] = {
406460,
},
["10.1 Campaign - Ch2 - Q1 - Kill Credit - Talk to Sabellian and Wrathion (YGR)"] = {
406469,
},
["10.1 Campaign -  Ch2 - Q1 - Kill Credit - Kickoff conversation"] = {
406505,
},
["Rempart arcanique de Khadgar"] = {
406524,
},
["Paradoxe spatial"] = {
406732,
406789,
407497,
415305,
},
["Cône de destruction"] = {
406752,
},
["Soumettre la volonté"] = {
406771,
},
["Voies temporelles"] = {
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
["Faveur de l’Aspect du Vol de bronze"] = {
407244,
},
["Explosion imprégnée"] = {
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
["Embrasement astral"] = {
407576,
},
["Cave C Avoidance [DNT]"] = {
407625,
},
["Ombre fracturée"] = {
1244302,
1244303,
},
["Changement d’élan"] = {
408005,
},
["Ferveur de changeforme"] = {
408071,
},
["Conférer la pierre de weyrn"] = {
408233,
410318,
410334,
410502,
410508,
410513,
},
["Étoile déferlante"] = {
408310,
468981,
},
["Téléportation : cime du Vortex"] = {
408371,
},
["Renfort de Transfert"] = {
408408,
},
["État de rêve"] = {
424248,
450346,
},
["Décharge erratique"] = {
408476,
1257099,
1257105,
},
["Téléportation vers l’Ombreflamme vivante"] = {
408596,
},
["Téléportation vers l’évolution des Dracthyrs"] = {
408598,
},
["Téléportation vers l’invasion zaqali"] = {
408599,
},
["Téléportation vers Rashok"] = {
408600,
},
["Téléportation vers Zskarn"] = {
408601,
},
["Téléportation vers Magmorax"] = {
408602,
},
["Téléportation vers Neltharion"] = {
408603,
},
["Téléportation vers le squammandant Sarkareth"] = {
408604,
},
["-"] = {
408638,
},
["Paradoxe"] = {
417543,
417792,
},
["Trait de déplacement"] = {
410776,
},
["Trait d’azur"] = {
409216,
},
["Prouesse d’azur"] = {
409217,
},
["Particules de possibilité"] = {
409267,
409274,
419934,
419954,
},
["Blessure temporelle"] = {
409560,
409722,
409992,
409993,
409994,
},
["Chrono-protection"] = {
409676,
409678,
},
["Voie du flibustier"] = {
410071,
},
["Voie de la putrescence"] = {
410074,
},
["Voie du Gardeterre"] = {
410078,
},
["Voie du domaine des Vents"] = {
410080,
},
["Protection de ligne temporelle"] = {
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
["Maître berger"] = {
410248,
410259,
},
["Barrière radieuse"] = {
414493,
415828,
},
["Destin périlleux"] = {
439606,
},
["Accélération de ligne temporelle"] = {
410327,
410332,
410394,
414496,
},
["Rejet de ligne temporelle"] = {
410349,
410356,
410359,
413976,
},
["Étirement du temps"] = {
410352,
410355,
414356,
},
["Faveur de ligne temporelle"] = {
410407,
410411,
410413,
410415,
410416,
},
["Griffes d’azur"] = {
410655,
},
["Imprégnation des arcanes"] = {
1226950,
1226951,
1244355,
1245322,
1245430,
},
["Gel du temps"] = {
410783,
},
["Trait de temps"] = {
410819,
},
["[DNT] Ollie cast visual"] = {
410866,
},
["Frappe de déplacement"] = {
410890,
},
["[DNT] ping ollie"] = {
410880,
},
["Orbe d’infinité"] = {
410904,
410905,
410906,
410907,
},
["Nova d’infinité"] = {
410908,
},
["Présence de Malygos"] = {
411081,
411089,
},
["Crachat de sable"] = {
411158,
},
["[DNT] Bolt Ride Peeved Vehicle"] = {
411419,
},
["Orbe des Titans"] = {
411512,
},
["Explosion infinie"] = {
411763,
},
["Téléportation vers Sarkareth"] = {
411861,
},
["Élévation cosmique"] = {
411928,
},
["Sables revigorants"] = {
411937,
},
["Aide millénaire"] = {
411952,
412029,
},
["Tisseportail"] = {
411954,
},
["Défense millénaire"] = {
411969,
},
["Chrono-fonte"] = {
411994,
412393,
},
["Entaille cadencée"] = {
412012,
412044,
},
["Brûlure chronologique"] = {
412027,
},
["Déchirure temporelle"] = {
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
["Lien infini"] = {
412061,
},
["Orbe de contemplation"] = {
412128,
412129,
412130,
412131,
},
["Frappe temporelle"] = {
419737,
420144,
},
["Tempête de sable enveloppante"] = {
412246,
414922,
},
["Soulèvement des arcanes"] = {
412284,
412289,
},
["Foreuse arcanique"] = {
412455,
412457,
412461,
},
["Flaque stagnante"] = {
412497,
412498,
},
["Intemporalité"] = {
412710,
412712,
1289631,
},
["Fils entremêlés"] = {
412713,
},
["Demain aujourd’hui"] = {
412723,
},
["Décomposition anachronique"] = {
412769,
},
["Emprise aveuglante"] = {
412922,
},
["Espérance de vie cisaillée"] = {
413041,
416716,
},
["Salve temporelle"] = {
413194,
413222,
},
["Antiphase"] = {
413205,
},
["Alignement des phases"] = {
413209,
},
["Chrono-jaillissement"] = {
413219,
413315,
415554,
415769,
},
["Nova tombe-ciel"] = {
413264,
},
["[DNT] Ride Urantwo"] = {
413412,
},
["Rayon temporel"] = {
413427,
413428,
},
["[DNT] Exit Urantwo"] = {
413435,
},
["Sables déphasés"] = {
413444,
},
["Détortiller"] = {
413529,
413532,
413536,
},
["Malédiction intemporelle"] = {
413618,
413619,
413620,
413621,
},
["Chromiestase"] = {
417460,
},
["Confluence de ligne temporelle"] = {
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
["Saper l’énergie"] = {
413813,
},
["Temps errant"] = {
414031,
414032,
414033,
421012,
},
["Transcendance de ligne temporelle"] = {
414178,
414293,
417384,
417385,
},
["[DNT] Ride Vehicle - Invisible Man"] = {
414283,
},
["Dérouler"] = {
414303,
414304,
414305,
},
["Barrière de masse"] = {
414660,
},
["Tombelune"] = {
415190,
},
["Cadavre touché par la magie gangrenée purifié"] = {
415212,
},
["Temps chaotique"] = {
415357,
415359,
},
["Trait infini"] = {
415435,
},
["Sables corrompus"] = {
415436,
},
["Lames astrales"] = {
415455,
415458,
415463,
415464,
},
["Vigilance des Gardiennes"] = {
415597,
},
["Meule à fumée"] = {
415692,
},
["Salve de traits infinis"] = {
415770,
},
["Détonation temporelle"] = {
415773,
1240105,
},
["L’inquiétude de Lysander"] = {
416061,
416070,
},
["Surcharge d’éon"] = {
416096,
},
["Souffle temporel"] = {
416139,
},
["Radiance de ligne temporelle"] = {
416182,
416184,
416185,
},
["Ténèbres asphyxiantes"] = {
416238,
416857,
},
["Effondrement de faille temporelle"] = {
416261,
},
["Corruption infinie"] = {
416263,
416264,
416265,
416266,
416290,
},
["Console de la Légion neutralisée"] = {
416701,
},
["Éclipse lunaire"] = {
416827,
416833,
416845,
416855,
},
["Marque du chaos – Copie"] = {
416830,
},
["Métamorphose en seigneur de l’effroi"] = {
416862,
},
["Pierre-écaille prophétique"] = {
417049,
417069,
417290,
},
["Chevauchée d’un homme et de son cheval"] = {
417055,
},
["Sablier imprégné"] = {
417124,
417144,
417153,
417154,
417156,
},
["Placer le sablier"] = {
417137,
},
["Sable de sablier imprégné"] = {
417160,
},
["Temps en pause"] = {
418718,
},
["Tourbillon humide"] = {
417314,
},
["Esprit disjoint"] = {
417354,
417357,
417361,
417600,
},
["Esprit disjoint prend la fuite"] = {
417364,
},
["Cicatrice temporelle"] = {
417412,
417413,
417414,
},
["Sable vitrifié d’accélération"] = {
417456,
},
["Barrière de déplacement"] = {
417474,
417475,
},
["Déplacement de chronoséquence"] = {
417481,
},
["Déflagration de rayon"] = {
417780,
},
["Épée quantique"] = {
417968,
},
["Masse quantique"] = {
417969,
},
["Hache quantique"] = {
417973,
},
["Estramaçon quantique"] = {
417974,
},
["Bardiche quantique"] = {
417975,
},
["Grand marteau quantique"] = {
417976,
},
["Bâton quantique"] = {
417978,
},
["Arme d’hast quantique"] = {
417979,
},
["Arc quantique"] = {
417982,
},
["Arbalète quantique"] = {
417983,
},
["Arme à feu quantique"] = {
417984,
},
["Couteau quantique"] = {
417985,
},
["Coup de poing quantique"] = {
417987,
},
["Baguette quantique"] = {
417989,
},
["Focalisateur quantique"] = {
417990,
},
["Bouclier quantique"] = {
417991,
},
["Voies temporelles tordues"] = {
418083,
418092,
},
["Gruge temporelle"] = {
418103,
},
["Brûlure infinie"] = {
418200,
},
["Chronodécalage"] = {
418204,
},
["Enchaîneur gangrené"] = {
418257,
},
["Emprise du Vide"] = {
1250055,
},
["Superfloraison"] = {
418272,
},
["Chronovolée"] = {
418328,
418331,
418338,
},
["Bond du chaos"] = {
418553,
},
["Métamorphose – Exemplaire d’Alex S."] = {
418583,
},
["Défenseur de la vraie voie temporelle"] = {
418806,
},
["Artéfact perdu dans le temps"] = {
418832,
418840,
418959,
},
["Entaille chaotique"] = {
419174,
},
["Battement gangrené"] = {
419241,
},
["Bulle courageuse"] = {
419272,
419947,
419950,
},
["Brèche chaotique"] = {
419289,
},
["Gouffre d’infinité"] = {
419327,
419328,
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
["Gouffre radieux"] = {
419339,
},
["Expiration de bronze"] = {
419351,
},
["Radiance de bronze"] = {
419447,
},
["Radiance infinie"] = {
419448,
421057,
},
["Chapel quantique en plaques"] = {
419476,
},
["Chapel quantique en mailles"] = {
419477,
},
["Chapel quantique en cuir"] = {
419478,
},
["Chapel quantique en tissu"] = {
419479,
},
["Épaulières quantiques en plaques"] = {
419480,
},
["Épaulières quantiques en mailles"] = {
419481,
},
["Épaulières quantiques en cuir"] = {
419482,
},
["Épaulières quantiques en tissu"] = {
419483,
},
["Gants quantiques en plaques"] = {
419486,
},
["Gants quantiques en mailles"] = {
419487,
},
["Gants quantiques en cuir"] = {
419488,
},
["Gants quantiques en tissu"] = {
419489,
},
["Plastron quantique en plaques"] = {
419490,
},
["Plastron quantique en mailles"] = {
419491,
},
["Plastron quantique en cuir"] = {
419492,
},
["Plastron quantique en tissu"] = {
419493,
},
["Jambes quantiques en plaques"] = {
419494,
},
["Jambes quantiques en mailles"] = {
419496,
},
["Jambes quantiques en cuir"] = {
419498,
},
["Jambes quantiques en tissu"] = {
419499,
},
["Éruption chronologique"] = {
419516,
419517,
},
["Temps résiduel"] = {
419523,
419524,
419526,
419527,
},
["Gourde"] = {
419830,
},
["Animation inactive"] = {
419599,
},
["Désastre de la mode"] = {
419807,
},
["Bombe de téléportation"] = {
419856,
419857,
},
["Tir imprégné : bronze"] = {
419966,
},
["Tir résonnant"] = {
420055,
},
["Lancer de vêtements !"] = {
420174,
},
["Génie de la mode"] = {
420150,
},
["Invention instable"] = {
420191,
},
["Fragments d’étoile"] = {
422503,
1240204,
},
["Monter Ronce de bouleau"] = {
420288,
},
["Morsure gangrimprégnée"] = {
420613,
},
["Explosion féerique"] = {
422375,
},
["[DNT] Cosmetic: Lysander Idle"] = {
422599,
},
["Débordement arcanique"] = {
422979,
422980,
422981,
1231469,
1253648,
},
["Confluence de feu-sorcier"] = {
423044,
},
["Cascade d’étoiles"] = {
423617,
},
["Barrière prismatique de masse de Khadgar"] = {
423821,
},
["Métamorphose de démangeaison de Khadgar"] = {
423831,
},
["Rune de Criniombre"] = {
424173,
424175,
424177,
},
["Clair de lune infini"] = {
425206,
425217,
425219,
428682,
},
["Lune éternelle"] = {
424113,
},
["Voie du chasseur des marées"] = {
424142,
},
["Voie des horreurs antiques"] = {
424153,
},
["Voie du seigneur du Cauchemar"] = {
424163,
},
["Voie du Fléau du cœur"] = {
424167,
},
["Voie du tombeau doré"] = {
424187,
},
["Voie du temps détourné"] = {
424197,
},
["Mauvaise image"] = {
424229,
},
["Bonne image"] = {
424230,
},
["[DNT] Eject Player"] = {
424298,
},
["Artillerie arcanique"] = {
424331,
},
["Batterie arcanique"] = {
424334,
},
["Tourbillon des arcanes"] = {
424359,
},
["Lune mineure"] = {
424588,
},
["Dragon de choc"] = {
424955,
},
["Transform into sprite [DNT]"] = {
425125,
},
["Fondu au Rêve"] = {
425699,
},
["Téléportation : Aube de l’Infini"] = {
426121,
},
["Téléportation : Trône des marées"] = {
426132,
426464,
},
["Rêve endormi"] = {
426388,
},
["Téléportation : la Flore éternelle"] = {
426410,
},
["Attache verdoyante"] = {
426554,
},
["Dépose"] = {
426657,
},
["Perturbation spatiale"] = {
426974,
426982,
},
["Barrière des arcanes"] = {
427479,
427480,
},
["Compression spatiale"] = {
428139,
428148,
},
["Humeur chaotique"] = {
428493,
},
["La lumière d’Élune"] = {
428655,
},
["Épreuve des Loas"] = {
429013,
448476,
},
["Téléportation vers le campement Central (Valdrakken)"] = {
429033,
},
["Lame d’arcaniste"] = {
429273,
},
["Gardien lunaire"] = {
429520,
430581,
},
["Perspective lunaire"] = {
429530,
},
["Exposition atmosphérique"] = {
429532,
430589,
},
["Fourrure scintillante"] = {
429533,
},
["Lunaison"] = {
429539,
},
["Commandement stellaire"] = {
429668,
},
["Ruse de Tisserande"] = {
430831,
},
["Téléportation de faille du Vide"] = {
431081,
431082,
431083,
431084,
431085,
431104,
431107,
456364,
},
["Fusée du Vide"] = {
434211,
},
["Flamme temporelle"] = {
431442,
431483,
431582,
431583,
431584,
},
["Flammes temporelles"] = {
431443,
},
["Matrice d’instabilité"] = {
431484,
},
["Sphère de mana"] = {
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
["Primauté"] = {
431654,
431657,
},
["Disciple de Nozdormu"] = {
431715,
},
["Fil du destin"] = {
431716,
432895,
432896,
443515,
443519,
},
["11.0 Z1 - Q02 - Accept - Korgran (YGR)"] = {
431786,
},
["Maîtrise du destin"] = {
431840,
431846,
436156,
},
["Temporalité"] = {
431872,
431873,
},
["Tempo doublé"] = {
431874,
460688,
},
["Convergence temporelle"] = {
431984,
431991,
},
["Occasion en or"] = {
432004,
},
["Granules d’accélération"] = {
432008,
432060,
432061,
432101,
},
["Voie de la prison primordiale"] = {
432254,
},
["Voie de l’héritage amer"] = {
432257,
},
["Voie du Rêve brûlant"] = {
432258,
},
["Intelligence des arcanes"] = {
432778,
},
["Fente phasique"] = {
432969,
},
["Téléportation d’Amirdrassil vers Hurlevent"] = {
433012,
},
["Téléportation d’Amirdrassil vers Hyjal"] = {
433017,
},
["Téléportation d’Amirdrassil vers Sombrivage"] = {
433021,
433022,
},
["Téléportation d’Amirdrassil vers Val’sharah"] = {
433024,
},
["Téléportation de Sombrivage vers Bel’ameth"] = {
433037,
444643,
},
["Pas d’illusion"] = {
444920,
},
["Téléportation de Hyjal vers Bel’ameth"] = {
433050,
444646,
},
["Téléportation de Val’sharah vers Bel’ameth"] = {
433055,
444654,
},
["Erreur de mélange"] = {
433063,
},
["[DNT] Magni's Mystery Blast"] = {
433149,
},
["Téléportation d’Amirdrassil vers Pennelune"] = {
433171,
},
["Téléportation de Pennelune vers Bel’ameth"] = {
433174,
444662,
},
["Nérubien"] = {
456681,
456683,
},
["Eau de source primordiale"] = {
433726,
},
["Eau de source purifiée"] = {
433734,
434218,
},
["Énergie erratique"] = {
433796,
1246224,
},
["Téléportation de Hurlevent vers Bel’ameth"] = {
433910,
444656,
},
["Téléportation : chemin du Rêve"] = {
433913,
},
["Téléportation : Amirdrassil"] = {
433914,
},
["Tir de barrage instable"] = {
434021,
434022,
434070,
434071,
434072,
},
["Rapide comme l’éclair"] = {
433946,
},
["Raid éveillé"] = {
434417,
},
["Marque lunaire"] = {
434499,
},
["[DNT] Spark"] = {
1285712,
},
["Bougie parfumée au café"] = {
435885,
435889,
},
["Déchirure de causalité"] = {
436117,
},
["Fragmentation inexplicable"] = {
436122,
},
["Écho infini"] = {
436292,
},
["Bonus de lumière"] = {
436305,
455669,
},
["Présence masquée"] = {
436366,
},
["Monture vicieuse de joaillier"] = {
436700,
1261765,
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
1219223,
1225445,
},
["Renforcement de porteur"] = {
438253,
440978,
},
["Duplication arcanique"] = {
439189,
439190,
},
["Projectiles des arcanes"] = {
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
["Conduire le véhicule et changer la réaction"] = {
439550,
},
["Chaos intemporel"] = {
440916,
},
["Chute entoilée"] = {
441715,
},
["Faim ancienne"] = {
1233464,
},
["Toile réactive"] = {
442230,
},
["Fils de protection"] = {
442489,
},
["Teleport and sound Only [DNT]"] = {
442610,
},
["Révélation de phéromones"] = {
442618,
},
["Imprégnation cristalline"] = {
442682,
},
["Proie blessée"] = {
442808,
},
["Téléportation : prieuré de la Flamme sacrée"] = {
442923,
},
["Téléportation : la colonie"] = {
442925,
},
["Téléportation : la Cavepierre"] = {
442926,
},
["Téléportation : cité des Fils"] = {
442927,
},
["Téléportation : Ara-Kara, la cité des Échos"] = {
442929,
},
["Téléportation : faille de Flamme-Noire"] = {
442930,
},
["Téléportation : le Brise-Aube"] = {
442931,
},
["Téléportation : hydromellerie de Brassecendre"] = {
442932,
},
["[DNT] Bronze Channeling"] = {
442979,
},
["Grâce d’Élune"] = {
443046,
},
["Siège du pouvoir"] = {
443389,
443408,
443410,
443413,
1316427,
1316430,
1316431,
},
["Enveloppe arcanique"] = {
443985,
},
["Monture blafarde"] = {
444936,
},
["Instincts maîtrisés"] = {
444720,
454214,
},
["Trait de plasma titanesque"] = {
444638,
},
["Courroux de l’archimage"] = {
444968,
},
["Voie de la fonderie corrompue"] = {
445269,
},
["Maîtrise maudite"] = {
448331,
448332,
448333,
},
["Polyvalence maudite"] = {
448326,
448327,
448328,
},
["Hâte maudite"] = {
448334,
448335,
448336,
},
["Coups critiques maudits"] = {
448337,
448338,
448339,
},
["Voie du vaisseau amiral arathi"] = {
445414,
},
["Voie de la Sublimation nérubienne"] = {
445416,
},
["Voie de la ville en ruine"] = {
445417,
},
["Voie du port assiégé"] = {
445418,
464256,
},
["Voie de la forteresse du Crépuscule"] = {
445424,
},
["Voie de l’hydromellerie enflammé"] = {
445440,
},
["Voie des bougies de protection"] = {
445441,
},
["Voie des chevaucheurs de tempête déchus"] = {
445443,
},
["Voie de la révérence de la Lumière"] = {
445444,
},
["Essence fragmentée"] = {
445798,
1235733,
},
["Essence fragmentée : Ingéniosité"] = {
445802,
1239983,
},
["Essence fragmentée : Inventivité"] = {
445852,
1239986,
},
["Essence fragmentée : Fabrication multiple"] = {
445857,
1239984,
},
["Forgotten Shadecaster"] = {
445989,
445997,
446014,
},
["Dirigeable des archéologues"] = {
455563,
},
["Portail : Dornogal"] = {
446534,
446538,
},
["Téléportation : Dornogal"] = {
446540,
},
["Retour aux îles de l’Écho"] = {
447083,
},
["Balise de redistribution d’énergie"] = {
455227,
455228,
},
["Cauchemar fatal"] = {
462435,
},
["Phénix arcanique"] = {
448659,
},
["Renforcement de bougie"] = {
448918,
},
["Ride Vehicle (DNT)"] = {
449079,
},
["Instructions cryptiques"] = {
449948,
},
["Émission de manaforge errante"] = {
449952,
},
["Étincelle des magi"] = {
450004,
453898,
453911,
453912,
453925,
454016,
},
["Collecteur d’énergon : transporteur normalisant"] = {
450025,
},
["Ne regardez jamais derrière vous"] = {
451447,
},
["Ligne latérale"] = {
450845,
},
["Arsenal symphonique"] = {
451194,
},
["Inspiration ombreuse"] = {
450419,
},
["Trait entropique"] = {
1254928,
},
["Portail d’Immol’thar"] = {
451123,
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
["Pris sur le fait"] = {
451517,
451519,
},
["Vigie de sentinelle"] = {
451564,
},
["Scanner Teleport [DNT]"] = {
451768,
451942,
451992,
},
["Ponction tellurique"] = {
452196,
453758,
},
["Eurêka"] = {
452198,
},
["Élève de la souffrance"] = {
453236,
},
["Volée de barrage des arcanes"] = {
452438,
},
["Regard abyssal"] = {
452497,
},
["Sphère éthérée"] = {
452535,
452547,
452554,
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
["Pièce prédestinée (face)"] = {
452923,
456479,
},
["Familier dynamisé"] = {
454020,
},
["Toucher des magi amélioré"] = {
453002,
},
["Téléportation : Machine d’éveil"] = {
453336,
460387,
},
["Téléportation : vestibule de l’Éveil"] = {
453337,
},
["Souvenir de mort trompée"] = {
453490,
453492,
},
["Apathie arcanique"] = {
453599,
},
["Harmonisation de l’éther"] = {
453601,
458388,
},
["Écho de ponction tellurique"] = {
453770,
457507,
},
["Mini ToS [DNT]"] = {
453952,
},
["Jusqu’à annulation des dégâts sur la durée"] = {
455320,
},
["[DNT] Read Scroll Statue"] = {
455684,
},
["Dôme des arcanes"] = {
1293036,
1293038,
1293039,
},
["Tripotée de balles"] = {
456627,
},
["Massacre du Macro-missile"] = {
456935,
456944,
457138,
457141,
},
["Souffrance d’Azeroth"] = {
456890,
},
["Tunnel kobold détruit"] = {
456909,
457047,
},
["Rage d’Azeroth"] = {
457277,
457279,
},
["Voici un petit coup de pouce !"] = {
467063,
},
["Cataplasme de métamorphose"] = {
458162,
},
["Lasers surchargés"] = {
458220,
},
["Protector's Bolt [DNT]"] = {
458227,
},
["Impact titanesque"] = {
458319,
},
["Écho d’étincelle des magi"] = {
458375,
},
["Intelligence inspirée"] = {
458437,
},
["Déchirure cosmique"] = {
1231097,
},
["Terre surchargée"] = {
458799,
},
["Invocation d’une table de rafraîchissements"] = {
1284108,
},
["Tir des arcanes"] = {
459844,
},
["Conduire véhicule – Siège 2 – Sombrefer venant d’en haut"] = {
460333,
},
["Ride Vehicle - Seat 3 - Dark Iron from Above [DNT]"] = {
460336,
},
["Tremblement de la caméra – Petit"] = {
460795,
},
["Tremblement de la caméra – Petit, plus subtil"] = {
460797,
},
["Projectiles chargés"] = {
461251,
1221926,
},
["Babiole du Consortium"] = {
461260,
},
["Tempête cérébrale"] = {
461261,
461531,
473304,
473307,
473309,
1214748,
1215424,
},
["Flux du Néant"] = {
461264,
1233443,
1233452,
},
["Orbes de résonances"] = {
461453,
},
["Reconstitution de l’énergie"] = {
461457,
},
["Nuage statique"] = {
461515,
},
["Baguette mitrailleuse"] = {
461774,
},
["Envoi de signaux"] = {
461816,
},
["Piège phasique"] = {
1246724,
},
["Prière sombre"] = {
462663,
},
["Portail vers Lune-d’Argent"] = {
1278017,
},
["Bombardement de masse"] = {
463185,
},
["Emballement de golem"] = {
463852,
463853,
},
["[DNT] RTC + Teleport"] = {
463902,
},
["[DNT] Light"] = {
1286632,
},
["Protection du garde du corps"] = {
465310,
},
["Destruction de magie"] = {
465805,
},
["Imprégnation d’énergie"] = {
467068,
},
["Destruction de masse"] = {
1249433,
},
["Voie du moulin à eau"] = {
467546,
},
["Voie de la raffinerie d’azérite"] = {
467553,
467555,
},
["Vision éthérée"] = {
467633,
467634,
467636,
},
["Téléportation : le moulin à eau"] = {
467798,
},
["Étoiles tourbillonnantes"] = {
468743,
},
["Canon ombre-garde"] = {
469003,
},
["Esquif ombre-garde"] = {
469011,
},
["Effet périodique de disparition d’objet de jeu"] = {
469130,
470622,
},
["Épines arcaniques"] = {
470628,
},
["Nova des arcanes"] = {
471136,
473251,
1270012,
},
["Métamorphose du Vide"] = {
471306,
473671,
1217607,
1225789,
},
["Plaque de portation de Ve’nari"] = {
1249518,
},
["Module de redéploiement"] = {
472219,
},
["Radiation des arcanes"] = {
472589,
472767,
1219248,
},
["Éruption d’azérite"] = {
473198,
},
["Dispersion de foule"] = {
473258,
},
["Conduire le Transperceciel"] = {
473503,
},
["Chuuuuuuut !"] = {
473518,
},
["[DNT] Arathi Sprinter"] = {
473543,
},
["Lance du Vide"] = {
473661,
1223889,
},
["Poursuite gangrenée"] = {
473928,
1223664,
},
["Ruse"] = {
1223171,
},
["Heurtoir repoussant"] = {
474496,
},
["Évacuation de foule"] = {
474517,
},
["Azérite battante"] = {
1213142,
},
["Possibilité de métamorphose"] = {
1213809,
},
["Entraves éthérées"] = {
1214032,
1214038,
1282054,
1282055,
},
["Puissance en hausse"] = {
1214123,
1220717,
},
["Écho d’azérite"] = {
1214673,
},
["Transmogrifier"] = {
1214783,
1214790,
1214794,
},
["Manifestation violente"] = {
1214874,
},
["Invocation d’esprit"] = {
1226308,
1248700,
},
["Hover Cosmetic"] = {
1215224,
},
["Regobelination atomique"] = {
1215363,
},
["Bouches d’aération à mana"] = {
1215573,
},
["Cycle de prédation"] = {
1215601,
},
["Afflux erratique"] = {
1215855,
1237099,
1257103,
},
["Roman d’amour torride non publié"] = {
1216424,
1216427,
},
["Roman d’amour torride divulgâché !"] = {
1216428,
1216429,
},
["Déplacement spatial"] = {
1216559,
},
["Lance de Shahata"] = {
1216645,
},
["Voie du Disjoncteur"] = {
1216786,
},
["Fauchage éthéré"] = {
1223417,
},
["Reconstitution éthérée"] = {
1223446,
},
["Conduit du Néant"] = {
1217199,
},
["Un petit selfie !"] = {
1217326,
},
["Choix du filtre"] = {
1217354,
},
["Appelez mon agent"] = {
1217418,
1217433,
},
["Appelez mon courtier"] = {
1217435,
1217449,
},
["Appelez ma mère"] = {
1217437,
1217452,
},
["Appel rapide"] = {
1217510,
},
["Convulsion des arcanes"] = {
1217556,
},
["Lance du Vide surpuissante"] = {
1217611,
},
["Trait de frénésie"] = {
1217634,
},
["{DNT} Arcaneform"] = {
1217777,
},
["Téléportation : Opération Vannes ouvertes"] = {
1218105,
},
["Fracture du nexus"] = {
1226341,
},
["Fendage de foule"] = {
1218353,
1218354,
1218355,
1218356,
},
["Festin d’essence"] = {
1218534,
1218538,
1221013,
},
["Zone d’expulsion"] = {
1219471,
},
["Découpeur énergétique"] = {
1218668,
1237084,
},
["Matrice de déplacement"] = {
1218625,
1218626,
},
["Dés enflammés"] = {
1219035,
},
["Brèche abyssale"] = {
1219074,
1219075,
1219078,
1219210,
},
["Abysses perpétuels"] = {
1219171,
},
["Brèche de l’âme"] = {
1219212,
},
["Arcanocanon d’oblitération"] = {
1219263,
1219346,
1219347,
},
["Soundwave Cosmetic"] = {
1219268,
},
["Résidu de mana puissant"] = {
1219354,
},
["Matrices manifestes"] = {
1219450,
1219459,
1226752,
},
["Griffes de faille"] = {
1219482,
},
["Volée d’éradication"] = {
1219532,
1219611,
1241142,
},
["Javelot de lien"] = {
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
["Frappe de téléportation"] = {
1219542,
1220390,
1227148,
1227152,
1239281,
1240810,
},
["Automate activé"] = {
1223364,
},
["Assaut surchargé"] = {
1220485,
},
["Protocole : épuration"] = {
1224305,
},
["Glyphe arcanique volatil"] = {
1220727,
},
["Barrière surpuissante"] = {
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
["Éruption k’areshi"] = {
1221478,
},
["Rituel erratique"] = {
1221532,
1221533,
1221536,
1244468,
},
["Mitraille d’âme"] = {
1221559,
},
["Lacis de l’âme"] = {
1236376,
},
["Bond de traque-loin"] = {
1222183,
},
["Tornade arc-en-ciel"] = {
1222133,
},
["Colère dévorante"] = {
1222232,
1226330,
1226539,
},
["Torrent instable"] = {
1222329,
},
["Désintégration en cascade"] = {
1222999,
},
["Surcharge de golem"] = {
1231176,
},
["[Do not use]Soul Eruption"] = {
1223152,
1223153,
1223495,
1223502,
1225607,
},
["Arrachage du câblage"] = {
1223188,
},
["Oubli envahissant"] = {
1223202,
1235045,
},
["Vase arcanique"] = {
1223234,
1223235,
},
["Grande explosion de tourelle"] = {
1223239,
},
["Soif de puissance"] = {
1283393,
1283522,
},
["[DNT]Soul Eruption"] = {
1223500,
},
["Passage en phase"] = {
1285379,
},
["Déflexion énergisée"] = {
1223597,
},
["Rebond des arcanes"] = {
1223801,
},
["[Do not use]Whip of the Soul"] = {
1223866,
1223868,
},
["Extraction spirituelle"] = {
1223884,
},
["Aucun gaspillage"] = {
1223918,
},
["Coalescence d’essence"] = {
1223967,
},
["Acrimonie"] = {
1223976,
},
["Déphasage temporel"] = {
1246797,
},
["Fouet mystique"] = {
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
["Décharge des arcanes"] = {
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
["Choc purificateur"] = {
1224733,
},
["Noyau protégé"] = {
1224736,
1224749,
},
["Lien par serment"] = {
1239997,
},
["Déluges des arcanes"] = {
1224762,
1224763,
1224765,
},
["Murmures du destin"] = {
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
["Images fractales"] = {
1227760,
},
["Fragments de destin"] = {
1224868,
1237184,
},
["Zone de suppression"] = {
1224903,
1225015,
},
["Arc de mana"] = {
1224913,
1224977,
1224980,
1225106,
1249800,
1249801,
1249803,
1249806,
},
["Vol cosmique"] = {
1224975,
},
["Ordre : assiéger"] = {
1225016,
},
["Décharge énergisante"] = {
1225113,
1225125,
},
["Dague de cérémonie"] = {
1225162,
1225175,
1225179,
},
["Décharge anormale"] = {
1225163,
1225166,
1225167,
1225172,
},
["Vague de silence"] = {
1225193,
1225201,
1225205,
},
["Âme expulsée"] = {
1225199,
},
["Bouche d’aération à mana"] = {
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
["Crainte de l’inconnu"] = {
1225218,
1225221,
1225226,
1225308,
1239691,
},
["Échappement de mana"] = {
1225219,
},
["Bond cosmique"] = {
1225305,
},
["Anomalie stable"] = {
1225309,
1225569,
},
["Choc galactique"] = {
1225331,
1234817,
1234896,
},
["Réappropriation du destin"] = {
1225440,
1225450,
1226848,
},
["Distorsion phasique"] = {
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
["Rayon d’échappement"] = {
1225613,
1225617,
1225627,
1225630,
1225639,
1225657,
1225698,
},
["Convergence de feu d’âmes"] = {
1225616,
1225624,
1225626,
1225629,
1249065,
1249068,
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
["Protection de bronze"] = {
1225990,
},
["Frappe de fléau stellaire"] = {
1226360,
1226449,
},
["Nova de fléau stellaire"] = {
1226042,
},
["Runes d’éveil"] = {
1226252,
1227667,
1227750,
},
["Attache d’imprégnation"] = {
1226311,
1238197,
1238751,
1243776,
},
["Arc long brins-de-Néant"] = {
1242285,
},
["Ichor arcanique"] = {
1235797,
1243771,
},
["Mort tournoyante"] = {
1226339,
1226587,
1226605,
1226610,
1226641,
},
["Cicatrice du Crépuscule"] = {
1226363,
},
["Orbite sombre"] = {
1226384,
},
["Éclair errant"] = {
1226398,
1237734,
},
["Explosion de surinfusion"] = {
1226394,
1226395,
},
["Lien de masse"] = {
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
["Image souveraine"] = {
1226404,
},
["Brisure stellaire"] = {
1226420,
},
["Destin blessé"] = {
1226444,
},
["Renforcement maléfique"] = {
1226469,
},
["Chemin de la main pleine"] = {
1226482,
},
["Rituel interrompu"] = {
1226492,
},
["Entrave soyeuse"] = {
1226721,
},
["[Do not use]Astral Infusion Burst"] = {
1226821,
1226824,
},
["Orbe déchiqueteur d’âme"] = {
1226827,
1241090,
},
["Rejet du nexus"] = {
1226859,
},
["Tempête-de-sort primordiale"] = {
1226877,
},
["Collision d’étoiles"] = {
1226879,
},
["Morsure des arcanes"] = {
1226954,
1226955,
},
["Flambée abyssale"] = {
1226962,
1226964,
1226967,
1226968,
1226979,
},
["Cultivation arcanique"] = {
1227031,
1231542,
1231699,
1231702,
},
["Fil transperçant"] = {
1227261,
1227742,
},
["Démolition d’âme usée"] = {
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
["Infusion arcanorunique"] = {
1227284,
1227329,
1237103,
},
["Apocalypse en vue"] = {
1227338,
1227707,
},
["Cataclysme astral"] = {
1227348,
},
["Résonance arcanique"] = {
1227377,
1227379,
},
["Renforcement fugace"] = {
1227413,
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
1239525,
1239541,
},
["Oubli instable"] = {
1227767,
1229335,
},
["[DNT] Ethereal Arcane Cloak"] = {
1227712,
},
["Fusionner l’aile du Vide"] = {
1227715,
1227897,
},
["Portail d’accès"] = {
1227727,
},
["Outrage des arcanes"] = {
1227782,
1227784,
1243908,
},
["Implosion d’essence"] = {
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
["Ralliement de l’Ombre-Garde"] = {
1228065,
},
["Tempête de silence"] = {
1228161,
1228168,
1228188,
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
["Moisson astrale"] = {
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
["Manifestation arcanique"] = {
1228211,
1229160,
},
["Oblitération arcanique"] = {
1228215,
1228216,
1228217,
1228218,
1232775,
},
["Marque astrale"] = {
1228219,
},
["Collector Energy Progress 02"] = {
1228247,
},
["Collector Energy Progress 03"] = {
1228254,
},
["Marque de puissance"] = {
1228450,
1228454,
},
["Lunettes teintées au mana"] = {
1232228,
},
["Bout-de-rang"] = {
1233111,
1233141,
1233146,
1233148,
1233155,
},
["Stabilisation d’entrée"] = {
1229394,
1242143,
},
["[Do not use]Soulflare Sacrifice"] = {
1230236,
},
["Sacrifice brûlâme"] = {
1230237,
1230240,
},
["[Do not use]Mega Arcane Transformation"] = {
1230265,
1230369,
},
["Iris de focalisation prismatique"] = {
1252389,
},
["Sacrifice de mana"] = {
1230513,
1230529,
},
["Écrasement cosmique"] = {
1230690,
1230691,
},
["Nova éthérée"] = {
1230921,
1233699,
1233700,
1233701,
},
["Awakening Runes"] = {
1230925,
},
["Onde éthérée"] = {
1230929,
},
["Manifestation générique"] = {
1230993,
1230994,
1230995,
},
["Fission"] = {
1231194,
},
["Afflux astral"] = {
1231009,
1236207,
},
["Conduite du véhicule"] = {
1231054,
},
["Champion d’Azmerloth"] = {
1231072,
},
["Batterie k’areshi épuisée"] = {
1231104,
},
["Linceul de voile de mana"] = {
1231221,
},
["Gavage de mana"] = {
1231363,
},
["Copier le visage"] = {
1231374,
},
["Séquence principale"] = {
1231567,
1231568,
1231569,
1237322,
},
["Essaim du Vide"] = {
1272955,
1272957,
1273027,
},
["Charge détachée"] = {
1231691,
},
["Invocation du collecteur"] = {
1231719,
1231720,
1254321,
},
["Console d’activation du collecteur"] = {
1231721,
1231722,
1231723,
},
["Embrouillamini de mana"] = {
1231760,
1231761,
},
["Entrave arcanique"] = {
1231799,
},
["Apparition de dryade"] = {
1231815,
},
["Retour vers le futur"] = {
1231881,
},
["Empalement noyétincelle"] = {
1231923,
},
["Harmonisation des bandelettes"] = {
1231954,
1237240,
},
["Marque de la traque"] = {
1231992,
},
["Représailles temporelles"] = {
1232262,
},
["Sceller la forge"] = {
1232327,
1232388,
1232392,
1234728,
1234732,
1234746,
},
["Afflux instable"] = {
1232407,
1232408,
1232409,
1232410,
},
["Remixage temporel"] = {
1236723,
},
["Surcharge d’énergie"] = {
1235545,
1235816,
},
["Énergie fugace"] = {
1232724,
},
["Soutien de Lindormi"] = {
1278156,
},
["Piqûre sombre"] = {
1244879,
},
["Fauche-bandelettes"] = {
1232929,
},
["Sang de K’aresh"] = {
1232940,
},
["Image phasique"] = {
1239920,
},
["Murmures du Vide"] = {
1233630,
1233639,
},
["Apparition de personnage druide elfe de la nuit"] = {
1233242,
},
["Apparition de personnage paladin elfe de sang"] = {
1233252,
},
["Disque d’accrétion"] = {
1252456,
},
["Déchirure des bandelettes"] = {
1233352,
},
["Éclat de mana"] = {
1233415,
1233422,
1233423,
},
["Invocation de tapis"] = {
1233538,
},
["Invocation du tapis à histoires"] = {
1233544,
},
["Ranger le tapis à histoires"] = {
1233548,
},
["Prisme néantin inflexible"] = {
1239674,
},
["Flèche de frappe-argent"] = {
1233602,
1233617,
1233649,
1235356,
1257544,
1257574,
1259870,
},
["Résidu d’argent"] = {
1233689,
},
["Disque éternel de Naran"] = {
1233783,
},
["Bénédiction de Naran"] = {
1233808,
},
["Du futur"] = {
1233932,
},
["Alimentation périodique"] = {
1233969,
},
["Apparition de personnage guerrier worgen"] = {
1234115,
},
["Apparition de personnage mage nain"] = {
1234222,
},
["Gravité écrasante"] = {
1234248,
},
["Inversion de la gravité"] = {
1234249,
},
["Rituel sacrenuit"] = {
1234260,
1247803,
},
["Déflagration photonique"] = {
1234310,
1234316,
1234324,
1234579,
1235346,
},
["Cicatrices singulières"] = {
1242022,
},
["Toucher de malveillance"] = {
1242992,
},
["Protection des arcanes"] = {
1296546,
1296948,
},
["Sortilèges instables"] = {
1234774,
1234775,
},
["Gueule cosmique"] = {
1234902,
},
["Regard dimensionnel"] = {
1234541,
},
["Barrage de frappe-argent"] = {
1234564,
1235553,
1235617,
1243981,
1243982,
},
["Pylône d’attaque éthérien"] = {
1234674,
},
["Antenne astrale"] = {
1239641,
},
["[DNT] Teleport To Ethereal"] = {
1234776,
},
["Effondrement du nexus"] = {
1234906,
},
["Fissuration dimensionnelle"] = {
1234907,
},
["Assimilation de mana"] = {
1235191,
1235223,
1235233,
},
["Étreinte de la lieuse d’âmes"] = {
1235633,
},
["Fouet mystique de Naazindhri"] = {
1239810,
},
["Projection astrophysique"] = {
1237097,
1237098,
},
["Projecteur perfide"] = {
1235566,
1244444,
},
["Traque sans répit"] = {
1235614,
},
["Monde brisé"] = {
1237080,
},
["Éjection d’âme"] = {
1236127,
},
["Rune de force explosive"] = {
1236192,
},
["Arcanorépulseur"] = {
1236228,
1236229,
},
["Distorsion temporelle inférieure"] = {
1236231,
1260277,
},
["Bond brise-dune"] = {
1236251,
},
["Rempart arcanique"] = {
1293661,
},
["Bénédiction de Nalorakk"] = {
1236351,
},
["Tranchant enchanté de contrebande"] = {
1237009,
1237010,
1237012,
1237013,
},
["Souffle cosmique"] = {
1236548,
},
["Restauration arcanique"] = {
1236600,
},
["Collector Energy Progress 01"] = {
1236646,
},
["Trame éternelle"] = {
1236910,
},
["Geyser arcanique"] = {
1236778,
},
["Faveur de dryade"] = {
1236851,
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
["[Do not use]Arcane Armor"] = {
1236882,
},
["Renforcement éthérien"] = {
1237082,
1237142,
1237202,
1237208,
1245763,
1251149,
},
["Énergie de phase"] = {
1237094,
1237095,
1238017,
},
["Téléportation : écodôme Al’dani"] = {
1237124,
},
["[DNT] Ping Nearby Summon"] = {
1237136,
},
["Destins brisés"] = {
1237186,
},
["Soif accablante"] = {
1237193,
},
["Voie de l’écodôme"] = {
1237215,
},
["Lancer neutralisant"] = {
1237256,
},
["Cycle temporel"] = {
1237269,
},
["Emprunt de puissance"] = {
1237293,
1237298,
},
["Explosion gamma"] = {
1237325,
},
["Volée d’assemblage arcanique"] = {
1237381,
1237598,
1237600,
},
["Bande dévorante"] = {
1259213,
1259216,
1259229,
},
["[DNT] Ping Nearby Monster"] = {
1237590,
},
["Marque de capitaine des forestiers"] = {
1237614,
1259856,
1260100,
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
["11.2 Delves - Ethereals01 - V03 - Energy Pipe: Explosion (Hufton)"] = {
1237714,
},
["Ricochet de frappe-argent"] = {
1237729,
1259869,
},
["[PH] Pitlord AoE"] = {
1237722,
},
["Âme de Velaryn"] = {
1237743,
},
["Âme d’Adarus"] = {
1237767,
},
["Âme d’llyssa"] = {
1237760,
},
["Invocation à échos"] = {
1237769,
1238867,
},
["[DNT] Ping Nearby Cave Draenei"] = {
1237840,
1239602,
},
["Étreinte de l’âme brisée"] = {
1237859,
},
["[Do not use]Precast missile from tubes"] = {
1237870,
},
["[Do not use]Precast missile"] = {
1237872,
1240059,
},
["Puissance montante"] = {
1238266,
},
["Période de fringale"] = {
1238488,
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
["Frappe fractionnée"] = {
1238840,
},
["Calme cosmique"] = {
1239134,
},
["Voie de l’Omni-dévoreur"] = {
1239155,
},
["Assaut cosmique"] = {
1239401,
1239494,
},
["Apparition de Chromie"] = {
1239496,
},
["Déchets cosmiques"] = {
1239533,
},
["Départ de Chromie"] = {
1239534,
},
["Deuxième ration"] = {
1239537,
},
["Dévorer : Cachet de feu"] = {
1239540,
},
["[DNT] Ping Mean Summon"] = {
1239670,
},
["Frappe mystique"] = {
1239773,
},
["Choc mystique"] = {
1239792,
},
["Explosion déliée"] = {
1239963,
},
["Focalisation détachée"] = {
1239973,
1239974,
},
["[Do not use]Essence Implosion"] = {
1239989,
},
["Bienfait des assermentés"] = {
1240000,
1240578,
},
["Barrière des serments"] = {
1240002,
},
["Bombes à retardement"] = {
1240102,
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
["[Do not use]Living Silk Barrier"] = {
1240383,
},
["Afflux volatil"] = {
1240434,
1240437,
1240440,
},
["Cancel Volatile Surge"] = {
1240564,
},
["Brûlure astrale"] = {
1240705,
1240708,
1251092,
},
["Cancel Astral Burn"] = {
1240713,
},
["Brûlesort"] = {
1240754,
1240756,
1240763,
1240765,
},
["[Do not use]Breath Noose"] = {
1240766,
},
["Heurtoir énergisé"] = {
1240811,
1240820,
1240821,
},
["Invocation de phase"] = {
1240915,
1241174,
},
["Météorites"] = {
1240913,
},
["Vague arcanique d’éradication"] = {
1240916,
},
["Barrage erratique"] = {
1240925,
1241000,
},
["Effet de disparition de la boule de neige"] = {
1241006,
},
["Ultime avertissement"] = {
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
["Fouissement arcanique"] = {
1241312,
},
["Arcanobouclier"] = {
1241303,
1255450,
},
["[DNT]cosmic missile"] = {
1241381,
},
["[DNT]Power up"] = {
1241407,
},
["Intuition adroite"] = {
1241530,
},
["Crachat arcanique"] = {
1241596,
},
["Infusion de portail"] = {
1241753,
1241777,
},
["Don de sagacité"] = {
1241759,
},
["Précision du faucon-dragon"] = {
1241761,
},
["Focalisation frénétique"] = {
1241762,
},
["Ténacité de la nature"] = {
1241764,
},
["Canalisation de mana"] = {
1241765,
1241787,
1241790,
1241791,
1241793,
1241795,
1241796,
},
["Immolation de l’âme"] = {
1242475,
},
["Bombe à retardement kareshi"] = {
1242033,
},
["Échos du destin"] = {
1242000,
1242006,
},
["Conséquences brûlantes"] = {
1242208,
1242212,
1242222,
},
["Mal de la téléportation"] = {
1242233,
},
["Appel de la Légion : inquisiteur infernal"] = {
1242276,
},
["Tsunami arcanique"] = {
1242357,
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
["Saut phasique"] = {
1242414,
1242432,
},
["[DNT]DO not target me if I have this Soulfire Convergence"] = {
1242429,
},
["[DNT]DO not target me if I have Soulfray Annihilation"] = {
1242434,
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
["Griffes fantômes"] = {
1242547,
},
["Sculpte-âme amélioré"] = {
1242763,
},
["Douce délivrance"] = {
1242768,
1244307,
},
["Âme éthérienne ingérée"] = {
1242777,
1242780,
},
["Fouet arcanique"] = {
1242784,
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
["Techniques interdites"] = {
1242917,
},
["Furie du Vide"] = {
1242956,
},
["Piqûre détachée"] = {
1243010,
1243019,
1243023,
1243027,
},
["Frappe dimensionnelle incorporelle"] = {
1243133,
},
["Rupture de confinement"] = {
1243165,
1243272,
},
["Technique de Khadgar"] = {
1243492,
},
["Technique d’Aegwynn"] = {
1243507,
},
["Perspicacité inépuisable"] = {
1243542,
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
["Suppression d’orbe d’énergie"] = {
1243882,
},
["Philtre de puissance"] = {
1243926,
},
["Singularité arcanique"] = {
1244001,
},
["Portail du Néant chaotique"] = {
1246637,
},
["Tazavesh, le marché dissimulé (mode difficile)"] = {
1244018,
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
["Déflagration de siège arcanique"] = {
1244255,
},
["Fosse de la voracité"] = {
1244262,
1244263,
},
["Douce souffrance"] = {
1244295,
},
["Énergie torrentielle"] = {
1244311,
},
["Projectiles surpuissants"] = {
1244329,
1277009,
},
["Gazéther symbiotique"] = {
1245429,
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
["Écho forgé"] = {
1244502,
},
["Blessure runique"] = {
1244910,
},
["Glaive runique"] = {
1244907,
},
["Gangrœil persistant"] = {
1245122,
1245166,
1246915,
},
["Dispositif arcanique improvisé"] = {
1245137,
1283877,
},
["Abattage sélectif"] = {
1245453,
1245455,
},
["Glas de la Faucheuse"] = {
1245470,
1245523,
},
["Flot du Néant"] = {
1245498,
},
["Pouvoir manifesté"] = {
1245640,
},
["[Do not use]Soulweave Chrysalis"] = {
1245670,
},
["Sphères explosives"] = {
1246002,
},
["Fuite harmonisée"] = {
1246022,
},
["Omégacharge"] = {
1246053,
},
["Crépitement de mana"] = {
1246217,
},
["Découpeur phasique"] = {
1246328,
},
["Explosion galvanique"] = {
1246359,
},
["Réaction de vacuité"] = {
1246446,
},
["[DNT]Ok to break the machine"] = {
1246538,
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
["Mana sauvage"] = {
1246733,
},
["Écharde d’énergie"] = {
1246754,
},
["Pulséclate"] = {
1246775,
1250008,
},
["Pylônes d’imprégnation"] = {
1246993,
1250103,
1252185,
},
["Surtension arcanique"] = {
1246947,
},
["Nova de surcharge"] = {
1247029,
},
["Hyper imprégnation"] = {
1247045,
},
["Griffe fractale"] = {
1247212,
1247213,
},
["Sorcellerie sphérique"] = {
1247525,
},
["Glouton d’âmes"] = {
1247534,
},
["Instinct démoniaque"] = {
1247538,
},
["Clarté d’Akil’zon"] = {
1301768,
},
["Piège téléporteur artisanal"] = {
1247690,
},
["Voies temporelles matérialisées"] = {
1247757,
1247760,
1247761,
},
["Déstabiliser les voies temporelles"] = {
1247762,
},
["Déstabiliser le temps"] = {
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
["Temps stabilisé"] = {
1247901,
},
["Portail vers la flèche de la Haine"] = {
1247959,
},
["Reflets crépusculaires"] = {
1248053,
1249912,
},
["Essence fusionnée"] = {
1248064,
},
["Amélioration de transposition"] = {
1248066,
},
["Portail vers la flèche du Deuil"] = {
1248075,
},
["Portail vers la fosse de la Rancune (donjon : arène de la Cicatrice du Vide)"] = {
1248117,
},
["Téléportation : Allée du meurtre"] = {
1248186,
1289775,
},
["Toucher des arcanes"] = {
1248435,
1248447,
},
["Surcharge stellaire"] = {
1248479,
},
["Exosquelette cosmique"] = {
1248666,
1248667,
1265844,
},
["Protection accélérante"] = {
1271317,
},
["Protection spirituelle"] = {
1248702,
},
["Lance fielleuse corrosive"] = {
1295761,
},
["Dissipation absolue"] = {
1248975,
},
["Projectiles des arcanes surpuissants"] = {
1249258,
},
["Nocturne"] = {
1329629,
1329637,
1329642,
1329643,
1329646,
1329657,
1329660,
},
["Phalènes lunaires"] = {
1332253,
1332257,
1332258,
},
["Présage nocturne"] = {
1316428,
1316429,
1328480,
1328500,
},
["Nova d’éclat stellaire"] = {
1249454,
},
["Éclat stellaire"] = {
1249456,
1254385,
},
["Rite de chasse"] = {
1249812,
},
["Frappe plaie-des-ombres"] = {
1249996,
1259220,
},
["Brise-esprit"] = {
1250010,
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
["Extralucide"] = {
1250914,
},
["Matrice de lignes telluriques"] = {
1251626,
},
["Téléportation du Vide"] = {
1293823,
1300994,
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
["La douleur est une faiblesse"] = {
1332063,
},
["Illumination arcanique"] = {
1251594,
1284782,
},
["[DNT] Active Conduit"] = {
1251634,
1265868,
},
["Charge de reflux"] = {
1251772,
1257836,
1282915,
},
["Fracture cosmique"] = {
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
["Nova de prodige"] = {
1252416,
},
["Émetteur cosmique illégal"] = {
1252705,
1252710,
},
["Multi-rayon réducteur"] = {
1252868,
},
["Lune rouge"] = {
1252871,
1253582,
},
["Lame des arcanes"] = {
1252909,
1252910,
1265561,
},
["[DNT] Impact Visual"] = {
1326582,
},
["Barrière d’aubastres"] = {
1253770,
},
["Projectiles d’annulation magique"] = {
1253230,
1253237,
},
["Heurt vorpal"] = {
1253254,
1281756,
},
["Entaille vorpale"] = {
1253269,
},
["Mini-broyeur 9000"] = {
1253296,
1253301,
},
["Précurseur du Vide"] = {
1253304,
1256301,
1256302,
1256322,
},
["Spécialiste de l’encouragement"] = {
1253319,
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
["Courroux lunaire"] = {
1253600,
1253609,
},
["Occultation subite"] = {
1253668,
},
["Protection de paresort"] = {
1253683,
1253686,
1278049,
1284466,
},
["Focalisation surnaturelle"] = {
1253817,
},
["Armes sanctifiées"] = {
1253836,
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
["Effondrement de singularité"] = {
1254411,
},
["Voie des Coursevent"] = {
1254400,
},
["Rasement de la Cicatrice du Vide"] = {
1254561,
1254769,
},
["Orbe de ravitaillement"] = {
1254534,
1254570,
1254577,
},
["Voie du sombre abandon"] = {
1254551,
},
["Voie de la peste inflexible"] = {
1254555,
},
["Voie de la cime suprême"] = {
1254557,
},
["Voie des profondeurs caverneuses"] = {
1254559,
},
["Voie du noyau fracturé"] = {
1254563,
},
["Voie de la dévotion à la magie"] = {
1254572,
},
["Libération d’énergie"] = {
1254595,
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
["Rempart du Crépuscule"] = {
1254715,
},
["Voile de la tombée du jour"] = {
1254722,
1254929,
},
["Dévotion du Crépuscule"] = {
1254891,
},
["Salve de traits d’époque"] = {
1254761,
1255423,
},
["Téléportation : flèche de Coursevent"] = {
1254840,
},
["Nova dévorante"] = {
1254856,
},
["Entaille du Crépuscule"] = {
1254886,
},
["Puissance crépusculaire"] = {
1254890,
},
["Vertical Beam Cosmetic"] = {
1255157,
},
["Téléportation vers les cavernes de Maisara"] = {
1255247,
},
["Téléportation : fosse de Saron"] = {
1255366,
},
["Téléportation : point-nexus Xenas"] = {
1255391,
},
["Téléportation : terrasse des Magistères"] = {
1255433,
},
["Expérience d’alchimie estudiantine"] = {
1255598,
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
["Dévoration arcanique"] = {
1256691,
1256693,
},
["Courroux céleste"] = {
1256894,
},
["Surcharge de noyétincelle"] = {
1257126,
},
["Afflux de noyétincelle"] = {
1257079,
1257091,
1265334,
1284664,
},
["Empalement de noyétincelle"] = {
1257114,
},
["Impact astral"] = {
1257216,
1257220,
1257221,
},
["Détonation de noyétincelle"] = {
1257509,
1257526,
},
["Accès refusé !"] = {
1257539,
},
["Nova de noyétincelle"] = {
1257752,
},
["Toucher de l’archimage"] = {
1258036,
1258134,
},
["Bâtonnet à maléfice vilebranche"] = {
1258247,
},
["Zap de Zed !"] = {
1259087,
},
["Téléportation : Lune-d’Argent"] = {
1259190,
1264716,
1289674,
1306553,
1312050,
},
["Trait dévorant"] = {
1259218,
},
["Arcanocristal légèrement stabilisé"] = {
1259273,
1259503,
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
1259438,
1259440,
},
["Ombre du requiem empyréen"] = {
1264325,
1268775,
},
["Concentration sinistre"] = {
1260008,
1260013,
},
["Protection de Jaina"] = {
1260225,
1260233,
1260242,
},
["Vivre l’histoire dans la peau d’un individu troll"] = {
1261109,
1281858,
},
["Entaille dimensionnelle"] = {
1260448,
},
["Chronochance"] = {
1260484,
},
["Cycles d’énergie"] = {
1260568,
},
["Annulation d’Afflux volatil"] = {
1260587,
},
["Progression du portail"] = {
1261252,
},
["Armure d’âmes"] = {
1261414,
},
["Règne du déchu"] = {
1261460,
},
["Os"] = {
1261760,
},
["Dans l’ombre de l’éclipse"] = {
1262055,
},
["Rupture de flux"] = {
1262084,
1262088,
1262089,
1264029,
1264037,
1264040,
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
["Déversement arcanique"] = {
1262630,
1264042,
},
["Heurtoir répressif"] = {
1262661,
},
["Rossée spirituelle"] = {
1269144,
},
["Calcination astrale"] = {
1263250,
},
["Feux ascendants"] = {
1263363,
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
["Ruée phasique"] = {
1284778,
1284792,
},
["Éclair révélateur"] = {
1264182,
},
["Barrière d’énergie"] = {
1291278,
},
["Chakram du clair de lune"] = {
1264949,
},
["Requiem du Crépuscule"] = {
1266096,
},
["Crescendo cosmique"] = {
1264948,
},
["Bourbier désacralisé"] = {
1265329,
},
["Bourbier consacré"] = {
1265370,
},
["Prise d’énergie"] = {
1265380,
1265404,
1265408,
1279965,
},
["Écorchage d’esprit"] = {
1265495,
1265496,
},
["Étoiles fracassantes"] = {
1265802,
},
["Étoile fracassante"] = {
1265804,
},
["Salve stellaire"] = {
1265826,
},
["Balayage d’azur"] = {
1265867,
1265871,
1265872,
1279796,
},
["Horizontal Beam Cosmetic [DNT]"] = {
1265879,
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
["Pont de puissance"] = {
1266614,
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
["Répulsion du bouclier de Vide"] = {
1268837,
},
["Défi au destin amélioré"] = {
1268881,
},
["Hurlement cosmique"] = {
1268948,
},
["Fracassement du cosmos"] = {
1269397,
1269398,
1269399,
1269405,
},
["Éjection ombreuse"] = {
1269408,
1270212,
},
["Impulsion de ligne tellurique"] = {
1269768,
},
["Interconnect Complete Beam [DNT]"] = {
1269863,
1269896,
1269925,
},
["Regard diabolique"] = {
1269885,
1269886,
1269892,
},
["Emprise du cosmos"] = {
1270011,
},
["Arme envoûtée"] = {
1270098,
},
["Invocation d’une étincelle arcanique"] = {
1270247,
1285716,
},
["Marque mystique"] = {
1270294,
},
["Fracas arcanique"] = {
1270356,
},
["Corruption artérielle"] = {
1270430,
},
["Consumation contrôlée"] = {
1270580,
1270582,
},
["[DNT]Cynosure Teleport"] = {
1270606,
},
["Barrière déformée"] = {
1270697,
},
["Réponse d’Élune"] = {
1270774,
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
["Choc explosif"] = {
1271079,
1271080,
},
["Gavage de Vide"] = {
1271193,
1271197,
},
["Couinement isolant"] = {
1271209,
1271210,
},
["Flétrissure du Vide"] = {
1271355,
},
["Décharge de Néant"] = {
1271479,
1295237,
1295243,
},
["Ombre du Vide"] = {
1271653,
},
["Fureur stellaire"] = {
1271663,
},
["Faim maudite"] = {
1271681,
},
["Pluie entropique"] = {
1281957,
},
["Étoiles filantes"] = {
1272339,
1282909,
1283436,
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
["Requiem mortel"] = {
1273158,
1273375,
1286915,
},
["Lien dimensionnel"] = {
1276062,
},
["Réintégration"] = {
1276276,
1276278,
1276369,
1276435,
1276440,
},
["Étincelle brûlante"] = {
1276485,
},
["Paradis et enfer"] = {
1276524,
1276525,
1276526,
1276527,
1287445,
},
["Boss Beam Cosmetic [DNT]"] = {
1277688,
1277689,
},
["[DNT] Toss Battery - Impact Damage"] = {
1277803,
},
["Épuisement d’énergie"] = {
1277875,
},
["Invocation d’une étincelle d’ombre"] = {
1277954,
},
["Tranchoir des arcanes"] = {
1277981,
1277982,
},
["Conduit d’énergie : explosion"] = {
1278890,
},
["Mancie tellurique"] = {
1279026,
},
["Carapace de grès"] = {
1279185,
1280163,
},
["Maîtrise du cosmos"] = {
1279247,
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
["Projectiles divins"] = {
1280062,
},
["Coup d’épingle !"] = {
1280668,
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
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - Interact"] = {
1282002,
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
["Noyaux du Vide"] = {
1282246,
},
["Fission cosmique"] = {
1282249,
1282372,
1282390,
},
["Déflagration astrale"] = {
1282251,
1282252,
},
["Moisson de noyau"] = {
1282412,
1282423,
1282425,
1282428,
1284580,
},
["Perturbation de mana"] = {
1282605,
1282610,
},
["Corbeaux du clair de lune"] = {
1282647,
1282762,
1282764,
1283965,
1284448,
},
["Communion féline"] = {
1282885,
},
["Dégurgitation de mana"] = {
1283392,
1283398,
},
["Rayon de déplacement"] = {
1283394,
},
["Chemin tortueux"] = {
1283435,
},
["Réaction du Nexus"] = {
1283538,
},
["Déplacement détonant"] = {
1284552,
1284554,
1284592,
},
["Bloodsoaked FX"] = {
1284653,
},
["Bombe de mana bondissante"] = {
1284713,
1284717,
},
["Flaque de mana"] = {
1284716,
},
["Conduit instable"] = {
1284738,
1285414,
1285417,
},
["Déluge des arcanes"] = {
1284739,
1284740,
},
["Ordre : Ruée phasique"] = {
1284791,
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
["Décharge instable"] = {
1285388,
1285446,
},
["Voile obscur"] = {
1285685,
},
["Minuit perpétuel"] = {
1285722,
1285723,
1287447,
},
["[DNT] Arcane Spark Periodic"] = {
1285793,
},
["Courant meurtrier"] = {
1285827,
},
["Repli de la conscience collective"] = {
1287531,
},
["Teleport to Dalaran [DNT]"] = {
1285931,
},
["Projectiles de poison"] = {
1285981,
1291588,
1291668,
},
["Éruption de pylône"] = {
1286009,
},
["Téléportation : arène de la Cicatrice du Vide"] = {
1286119,
1289777,
},
["Souvenirs d’Alleria"] = {
1286142,
1286143,
},
["Étincelle du vide"] = {
1286408,
},
["[DNT] March of Time"] = {
1286615,
1286616,
},
["[DNT] Void Torch"] = {
1286633,
},
["Voie de la végétation florissante"] = {
1286801,
},
["Voie du combat impitoyable"] = {
1286804,
},
["Voie de l’aspiration digne"] = {
1286807,
},
["Voie de la contrebande rusée"] = {
1286809,
},
["Voie de l’évolution venimeuse"] = {
1286812,
},
["Voie du temple sacré"] = {
1286828,
},
["Voie du conquérant endormi"] = {
1286831,
},
["Retraite hal’hadar"] = {
1286938,
},
["Explosion de machine enragée"] = {
1287422,
},
["Explosion principale de machine enragée"] = {
1287431,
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
["Forme d’amitié de Philippa"] = {
1288207,
},
["Téléportation spectrale"] = {
1289568,
},
["Téléportation : Autel des crochets"] = {
1289772,
},
["Téléportation : antre de Nalorakk"] = {
1289773,
},
["Téléportation : val Aveuglant"] = {
1289776,
},
["Téléportation : bassins de l’Essence rubis"] = {
1289780,
},
["Nova de transfert"] = {
1294334,
},
["Noyau d’énergie instable"] = {
1290715,
1290718,
},
["Explosion mégatonne"] = {
1290751,
1290777,
},
["Déviation arcanique"] = {
1290802,
1290806,
},
["Ondulation siphoïde"] = {
1290935,
1290949,
},
["Barrière temporelle"] = {
1291636,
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
["Équilibre d’essence"] = {
1297831,
},
["Pluie vaporeuse"] = {
1292480,
1292481,
1292484,
1292485,
},
["Propulsion arcanique"] = {
1292703,
},
["Bombe stimulante"] = {
1293094,
1293099,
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
["Lame arcanique"] = {
1293508,
},
["Fracture mystique"] = {
1293511,
},
["Onde de choc galactique"] = {
1294951,
},
["Cri retentissant"] = {
1294861,
},
["Angoisse arcanique"] = {
1294902,
},
["Visuel d’explosion de batterie arcanique"] = {
1295018,
},
["Essence rétablie"] = {
1295134,
1295164,
},
["Bouclier collectif"] = {
1295136,
},
["Vapeur coupe-attaches"] = {
1295552,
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
["Trait prismatique"] = {
1295923,
1295924,
1295939,
},
["Trait prismatique !"] = {
1295942,
},
["Dissolution arcanique"] = {
1295990,
1295994,
},
["Protocole de volée"] = {
1296088,
},
["Invocation de protocole de pare-feu hal’hadar"] = {
1296292,
},
["Protocole de pare-feu hal'hadar"] = {
1296750,
1296755,
},
["Pylône de soins"] = {
1296319,
1297058,
},
["Âme détramée"] = {
1296420,
},
["Angoisse d’Astalor"] = {
1296470,
},
["Rayon réparateur"] = {
1296543,
},
["Déliement d’âme"] = {
1296563,
},
["Invocation d’un siphonneur arcanique"] = {
1296679,
},
["Vapeur curative"] = {
1297050,
},
["Rite de Jan’alai"] = {
1297655,
},
["Rite d’Halazzi"] = {
1297663,
},
["Rite d’Akil’zon"] = {
1297664,
},
["Rite de Nalorakk"] = {
1297665,
},
["Lieur de joyaux miasmatique"] = {
1297709,
},
["Images des arcanes"] = {
1297741,
},
["Jet courbé"] = {
1299073,
1299074,
},
["Impact chaotique"] = {
1299079,
},
["Poing arcanique"] = {
1299087,
},
["Fusillade arcanique"] = {
1299307,
1299308,
1299309,
1299310,
},
["Vague astrale"] = {
1299406,
},
["Domination de la matière noire"] = {
1299498,
},
["Crachat énergisé"] = {
1300408,
1300411,
1300420,
},
["Hash’ey menu"] = {
1305610,
},
["Invisibilité d’hash’ey"] = {
1304904,
},
["Angoisse erratique"] = {
1305727,
},
["Foulée du Vide"] = {
1307163,
1307217,
},
["Annihilation de voile du Vide"] = {
1307283,
1307323,
},
["Laser tellurique"] = {
1307304,
1307434,
},
["Suppression de fatigue"] = {
1308938,
},
["Images réfractives"] = {
1309497,
},
["Réfraction"] = {
1309786,
1309787,
},
["Réfraction amplifiée"] = {
1309793,
},
["Siphon de barrière"] = {
1313803,
},
["Rune de masse critique"] = {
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
