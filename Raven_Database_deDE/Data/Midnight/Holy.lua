local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Todesberührung"] = {
292368,
},
["Machtwort: Schild"] = {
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
["Blocken"] = {
210223,
},
["Langsamer Fall"] = {
88473,
},
["Erneuerung"] = {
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
["Spott"] = {
263739,
},
["Mana wiederherstellen"] = {
39556,
},
["Heiltrank"] = {
40535,
},
["Aura der Hingabe"] = {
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
["Göttlicher Schutz"] = {
498,
13007,
27779,
174967,
174968,
174987,
403876,
1261559,
},
["Läutern"] = {
527,
216200,
216220,
216221,
216384,
232084,
232087,
251657,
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
["Magiebannung"] = {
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
["Heilige Pein"] = {
585,
9481,
9734,
15238,
15498,
20695,
20696,
20820,
25054,
31740,
35155,
36176,
38582,
41370,
47077,
59703,
61923,
62335,
62443,
66536,
67289,
69967,
71546,
71778,
71841,
71842,
85562,
88959,
104503,
111010,
114848,
114855,
117935,
123260,
128233,
134004,
136098,
138695,
153309,
157332,
162220,
168380,
172673,
183555,
192178,
194547,
196991,
197428,
202705,
214288,
215599,
220120,
222090,
222253,
224024,
227542,
239688,
239736,
248468,
255057,
255467,
258640,
262307,
266146,
266970,
273768,
277204,
280939,
286432,
289635,
290097,
291349,
291463,
291464,
291465,
294341,
295678,
314658,
315416,
332705,
413939,
419880,
423536,
427357,
431075,
451771,
451811,
1240745,
1258856,
1271090,
1278766,
},
["Verblassen"] = {
327821,
},
["Gebet der Heilung"] = {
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
["Handauflegung"] = {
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
["Gottesschild"] = {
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
["Erste Hilfe"] = {
7162,
},
["Spalten"] = {
148234,
},
["Hammer der Gerechtigkeit"] = {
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
["Segen des Schutzes"] = {
1022,
41450,
},
["Segen der Freiheit"] = {
1044,
262618,
299256,
305395,
},
["Opferung"] = {
1050,
},
["Arkane Intelligenz"] = {
367803,
},
["Zerschmettern"] = {
362056,
},
["Kreissäge des Aschenbringers"] = {
1609,
},
["Levitieren"] = {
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
["Verschwinden"] = {
140617,
141024,
},
["Auferstehung"] = {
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
["Segenswort: Epiphanie"] = {
2050,
222088,
243272,
265173,
267570,
290111,
430546,
},
["Heilung"] = {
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
258617,
262309,
277193,
332706,
384319,
413938,
451773,
466096,
1240324,
1247740,
1286146,
},
["Blitzheilung"] = {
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
["Besserung"] = {
36968,
74194,
},
["Schock"] = {
362317,
},
["Denunzierung"] = {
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
["Kampfrausch"] = {
37472,
},
["Schießen"] = {
245328,
250390,
253332,
366406,
1248261,
},
["Berührung des Todes"] = {
460365,
},
["Sol L"] = {
3120,
},
["Weisheit"] = {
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
["Trank trinken"] = {
3359,
9956,
321257,
},
["Schwachen Trank trinken"] = {
3368,
},
["Hauen"] = {
300110,
},
["Manatrank"] = {
32453,
},
["Detonation"] = {
364330,
366014,
},
["Rekonstruktion"] = {
50985,
61315,
},
["Jeff Dummy 1"] = {
4504,
},
["Jeff Dummy 2"] = {
4505,
},
["Massenbannung"] = {
32375,
32592,
38082,
39897,
72734,
311663,
},
["Neulieferung"] = {
4961,
},
["Läuterung"] = {
4987,
28788,
29380,
32400,
39078,
57767,
66116,
173167,
196440,
311715,
413393,
448787,
},
["Detonieren"] = {
360528,
363723,
},
["Krümels Kochkunst"] = {
5174,
},
["Zorn"] = {
305773,
},
["Explosion"] = {
233015,
360176,
360177,
366566,
},
["Totem des heilenden Flusses"] = {
87736,
145388,
195024,
},
["Untote spüren"] = {
5502,
},
["Heilender Fluss"] = {
227578,
},
["Segen von Aman"] = {
5862,
},
["Einäscherung"] = {
1303163,
},
["Rache"] = {
37517,
39445,
66865,
66889,
},
["Überlebensinstinkt"] = {
37501,
},
["Geschwächte Seele"] = {
6788,
72232,
},
["Segen der Aufopferung"] = {
6940,
199448,
},
["Einsperren"] = {
7081,
},
["Prachtmeers Verteidigung"] = {
7120,
},
["Teufelsstampfen"] = {
417640,
},
["Erlösung"] = {
7328,
39794,
290784,
355729,
428233,
461534,
},
["Aura der Heilung (TEST)"] = {
7331,
},
["Überwältigen"] = {
37529,
},
["Leerenblitz"] = {
231688,
1228330,
1251883,
1253748,
1260196,
1307151,
},
["Trankwurf"] = {
7638,
},
["Heilende Woge"] = {
343883,
344427,
},
["Stärken"] = {
8065,
443979,
},
["Intelligenz"] = {
60234,
},
["Beweglichkeit"] = {
60233,
},
["Stärke"] = {
60229,
},
["Eifer"] = {
269571,
269937,
305771,
429409,
1329430,
},
["Manastachel"] = {
8358,
},
["Reinheit"] = {
8361,
},
["Uthers Licht"] = {
10368,
},
["Heilsprache"] = {
8595,
},
["Heilen Bild (DND)"] = {
8596,
},
["Phasenverschiebung"] = {
1256245,
},
["Blitzschlagschild"] = {
28820,
},
["Aura der Vergeltung"] = {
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
["Schild"] = {
217727,
},
["Selbstheilung"] = {
9777,
39321,
},
["Heiliges Zerreißen"] = {
9176,
},
["Schrecken fesseln"] = {
9484,
},
["Klingensturm"] = {
189300,
},
["Freiheit"] = {
429023,
429024,
429025,
},
["Heiliger Schild"] = {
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
["Selbstzerstörung"] = {
367201,
},
["Echtsilberchampion"] = {
414694,
414697,
},
["Seele der Macht"] = {
10060,
37274,
54521,
122860,
173040,
265314,
},
["Böses vertreiben"] = {
10326,
145067,
},
["Erwachen"] = {
248033,
414193,
414195,
414196,
},
["Maschinengewehr"] = {
311579,
311596,
},
["Seelenexplosion"] = {
1297432,
1297433,
},
["Arkanschlag"] = {
378314,
},
["Tuch des Todes"] = {
10848,
27978,
33900,
},
["Geist von Kirith"] = {
10853,
},
["Flammen des Chaos"] = {
39055,
},
["Schweben"] = {
138951,
},
["Thunds Ruf"] = {
11024,
},
["Wiederherstellung"] = {
23396,
40097,
374290,
374295,
374300,
374302,
},
["Widerstand"] = {
1249542,
},
["Untote fesseln"] = {
11444,
40135,
},
["Antu'suls Schlag"] = {
11891,
},
["Welle der Heilung von Antu'sul"] = {
11895,
},
["Entkräften"] = {
139966,
140046,
},
["Unterdrückung"] = {
360332,
},
["Zertrümmern"] = {
231016,
},
["Willenskraft"] = {
365177,
365217,
365228,
366848,
},
["Einschlag"] = {
1261330,
},
["Schlachtross beschwören"] = {
13819,
},
["Machtwort: Seelenstärke"] = {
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
["Siegel der Aufopferung"] = {
13903,
},
["Dämon zerschmettern"] = {
13907,
},
["Heiliges Licht"] = {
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
["Heiliger Stoß"] = {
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
["Gegenstand - Läutern"] = {
14129,
},
["Kreuzfahrerstoß"] = {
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
["Sengendes Licht"] = {
63018,
63023,
65120,
65121,
67247,
67254,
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
["Heiliges Feuer"] = {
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
["Lebenskraft"] = {
274149,
278891,
},
["Siegel der Abrechnung"] = {
15277,
15278,
15346,
15347,
},
["Heiltrank trinken"] = {
15503,
15504,
54633,
62822,
97689,
262635,
320229,
326087,
},
["Schildansturm"] = {
31863,
},
["Lichtbarriere"] = {
423588,
469312,
},
["Hammer des Richters"] = {
149962,
154218,
157796,
157797,
},
["Dunkle Besserung"] = {
16588,
17613,
30528,
41938,
49204,
59252,
71020,
},
["Selbst-Unverwundbarkeit"] = {
16621,
},
["Verfall"] = {
1284531,
1284638,
},
["Exorzismus"] = {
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
["Schicksal"] = {
157465,
},
["Siegel des Schutzes"] = {
17177,
283709,
283780,
},
["Kreuzfahrerhammer"] = {
17286,
},
["Domination"] = {
133633,
},
["Vergeltung"] = {
1256133,
1278108,
1278109,
},
["Wappen der Vergeltung"] = {
17496,
},
["Verändertes Kesseltoxin"] = {
17650,
},
["Brennendes Licht"] = {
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
["Vollständige Heilung"] = {
142621,
},
["Manakosten senken - Schatten"] = {
17916,
},
["Brennendes Adrenalin"] = {
262692,
262700,
},
["Berserkerwut"] = {
237947,
},
["Heiliges Spalten"] = {
18819,
96097,
},
["Dunkle Energie"] = {
229854,
1231002,
},
["Heilen nach Töten"] = {
18984,
},
["Verzweifeltes Gebet"] = {
19236,
290109,
},
["Aura des Widerstands"] = {
19726,
},
["Lichtblitz"] = {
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
["Rückstoß"] = {
237722,
248812,
},
["Arkane Bombe"] = {
102460,
113848,
},
["Buße"] = {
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
["Richturteil"] = {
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
422950,
1246736,
1251857,
1253283,
1295029,
},
["Windsor liest Schrifttafeln DND"] = {
20358,
},
["Heiliger Schock"] = {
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
["Ansturm"] = {
362318,
},
["Regeneration"] = {
37460,
},
["Gerechtigkeit des Hochlords"] = {
20683,
},
["Heilige Nova"] = {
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
["Machtwort: Schild 500"] = {
20706,
},
["Geist der Erlösung"] = {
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
["Geheiligter Schild"] = {
20925,
145766,
1248674,
1248738,
1255737,
},
["Geist der großen Heilung"] = {
20936,
},
["Hyper-Auferstehung 4 Sek."] = {
20937,
},
["Schadensschild"] = {
295027,
},
["Kritisch Heilig erhöht"] = {
21092,
},
["Berserker"] = {
59620,
},
["Geist des Segens"] = {
21744,
},
["Rechtbringer"] = {
165909,
216527,
246807,
246867,
},
["Richturteil schmettern"] = {
21889,
},
["Große Heilung"] = {
22009,
23954,
24208,
24209,
25807,
28306,
29564,
33387,
34119,
35096,
38580,
41378,
49348,
54337,
57775,
60003,
61965,
62334,
62442,
62809,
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
["Kanalisierte Geistheilung"] = {
22011,
},
["Geistheilung"] = {
22012,
42025,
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
["Kreis der Heilung"] = {
22458,
41455,
49306,
61964,
125291,
204883,
252920,
},
["Blutrausch der Frostwölfe"] = {
22751,
},
["Fiebernde Erschöpfung"] = {
22752,
},
["Sternensplitter"] = {
1249456,
1254385,
1279512,
1279581,
1281466,
1281473,
1282441,
1285510,
},
["Refugium"] = {
87441,
208771,
208772,
231682,
379021,
414136,
},
["Streitross beschwören"] = {
23214,
183822,
250385,
},
["Segnung"] = {
288856,
1262755,
1262758,
1262760,
1262763,
1262766,
},
["Feurige Aura"] = {
38841,
39839,
},
["Heiliger Schlag"] = {
23269,
59700,
198033,
224025,
241470,
448150,
},
["Verbesserter Segen des Schutzes"] = {
23415,
},
["Blutheilung"] = {
36476,
},
["Heldentum"] = {
23682,
37471,
},
["Erlösung der Sturmlanzen"] = {
23693,
},
["Blendendes Licht"] = {
105421,
115750,
215260,
216692,
219075,
219077,
219100,
428169,
428170,
1258514,
1313376,
},
["Aegis-Heilung"] = {
23781,
},
["Requiem des Blutrünstigen"] = {
23964,
},
["Sofortige Heilung"] = {
23965,
},
["Uralte Kraft"] = {
23979,
},
["Reinigende Nova"] = {
24022,
},
["Köpfen"] = {
1224840,
},
["Hammer des Zorns"] = {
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
["Wiederbelebung"] = {
24341,
},
["Chaosfeuer"] = {
222629,
222631,
},
["Kanone"] = {
1233990,
},
["Mächtige Magiebannung"] = {
24997,
},
["Quest - Self Healing from resurrect"] = {
25155,
},
["Schild von Rajaxx"] = {
25282,
},
["Verzehren"] = {
473662,
},
["Hieb"] = {
25515,
},
["Aura des Befehls"] = {
25516,
},
["Vorahnung"] = {
25771,
188779,
428924,
443056,
450796,
1246391,
1258978,
},
["Zorn der Gerechtigkeit"] = {
25780,
25781,
178395,
187218,
},
["Bannen"] = {
25808,
253525,
253526,
},
["Elunes Gebet"] = {
25841,
},
["Auge um Auge"] = {
25997,
469311,
},
["Rechtschaffene Schwächung"] = {
26017,
36002,
},
["Streben nach Gerechtigkeit"] = {
199570,
},
["Feger"] = {
1239088,
},
["Augenstrahl"] = {
190231,
202774,
202777,
210055,
},
["Schlachtrüstung der ewigen Gerechtigkeit"] = {
26975,
},
["Orakelheilung"] = {
26170,
},
["Eingraben"] = {
1304972,
},
["Neutralisieren"] = {
239544,
},
["Gefolgsleute heilen"] = {
26565,
},
["Weihe"] = {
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
["Blutkrone"] = {
26606,
},
["Energieentzug"] = {
365009,
365016,
365192,
},
["Entschlossenheit des Kriegers"] = {
27418,
27419,
},
["Zorn des Kreuzfahrers"] = {
27499,
},
["Eisengewebte Kampfrüstung"] = {
27733,
},
["Der wilde Sturm"] = {
27775,
},
["Energiegeladene Rüstung des Jägers"] = {
27786,
},
["Energiegeladene Rüstung des Schurken"] = {
27788,
},
["Leerenschlag"] = {
1269613,
},
["Willensbrecher"] = {
227672,
1264367,
},
["Dunkelrune"] = {
1249550,
1249558,
1249562,
1249565,
1249566,
1249594,
1249609,
1273133,
},
["Seelenstärke"] = {
109723,
},
["Schwebend"] = {
27985,
},
["Krankheit heilen"] = {
28133,
},
["Kraftwoge"] = {
453109,
453112,
454342,
467824,
},
["Aschenbringer"] = {
57544,
180324,
},
["Kriegsruf des Generals"] = {
28418,
28419,
28420,
},
["Zerstörung"] = {
366199,
},
["Lebensentzug"] = {
133807,
},
["Sprung"] = {
230672,
},
["Furor des Aschenbringers"] = {
43225,
181758,
181759,
181777,
181778,
},
["Richturteil des Lichts"] = {
57774,
183778,
183811,
196941,
},
["Heilige Kraft"] = {
28790,
28791,
28793,
28795,
},
["Offenbarung"] = {
28804,
},
["Rüstung des Glaubens"] = {
28810,
},
["Gabe der Naaru"] = {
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
["Heiliger Zorn"] = {
28883,
32445,
52836,
53638,
57466,
69934,
227823,
343154,
},
["Geringe Heilung"] = {
29170,
},
["Großer Segen der Macht"] = {
29381,
33564,
43940,
},
["Siegel des Befehls"] = {
29385,
41469,
42058,
57769,
57770,
66004,
},
["Richturteil des Befehls"] = {
29386,
32778,
33554,
41368,
41470,
66005,
71551,
},
["Heiliger Boden"] = {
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
["Überladung"] = {
365596,
365600,
},
["Sengen"] = {
367571,
},
["Instabile Magie"] = {
1234774,
},
["Segen von Lordaeron"] = {
30238,
},
["Netherstrahl"] = {
1223539,
},
["Verzauberter Helm des Vorarbeiters"] = {
30515,
},
["Erlösung des Gefallenen"] = {
30553,
228858,
},
["Vermächtnis des Bergkönigs"] = {
30559,
},
["Klingentanz"] = {
391374,
391378,
},
["Wagemutig"] = {
30841,
},
["Ewige Zuneigung"] = {
30878,
},
["Hingabe"] = {
30887,
},
["Blinde Leidenschaft"] = {
30890,
},
["Hammer der Verteidigung"] = {
31008,
},
["Kernüberladung"] = {
364963,
},
["Rettung"] = {
31745,
33790,
35360,
399291,
},
["Heiliger Blitz"] = {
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
["Rechtschaffene Verteidigung"] = {
31789,
},
["Richturteil der Wahrheit"] = {
31804,
},
["Aurenmeisterschaft"] = {
31821,
317929,
412629,
},
["Unermüdlicher Verteidiger"] = {
66235,
},
["Zornige Vergeltung"] = {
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
["Schild des Rächers"] = {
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
["Aura des Kreuzfahrers"] = {
32223,
328557,
374269,
},
["Selbst wiederbeleben"] = {
32343,
},
["Verbindende Heilung"] = {
32546,
290112,
368276,
},
["Kralle der Gerechtigkeit"] = {
32654,
39229,
},
["Segen des Lichts"] = {
32770,
48183,
54323,
71870,
71872,
},
["Chance, bei einem Treffer Gesundheit zu regenerieren"] = {
32844,
},
["Geringes Heldentum"] = {
32845,
},
["Rückkopplung"] = {
198412,
},
["Richturteil der Abrechnung"] = {
32917,
},
["Wasserelementar"] = {
375049,
},
["Gebet der Besserung"] = {
33076,
33110,
41635,
225275,
},
["Wachsamkeit des Kolosses"] = {
33090,
},
["Großes Machtwort: Schild"] = {
33147,
},
["Schmerzunterdrückung"] = {
33206,
69910,
122844,
129035,
},
["Erhebliche Heilung"] = {
33324,
},
["Schattenheilung"] = {
37456,
195591,
202440,
},
["Zorn von Murmur"] = {
33329,
33331,
},
["Unterdrückungsschlag"] = {
33332,
},
["Heiliger Funke"] = {
131567,
},
["Mal der Eroberung"] = {
33504,
39557,
39599,
},
["Gesundheit wiederherstellen"] = {
39867,
},
["Mal der Herausforderung"] = {
33513,
},
["Mal der Gegenwehr"] = {
33523,
},
["Reflektierender Schild"] = {
33619,
41475,
345122,
428150,
428151,
464240,
},
["Resonanz"] = {
1249582,
},
["Richturteil der Flamme"] = {
33731,
},
["Felshülle"] = {
33810,
},
["Andere Heilen"] = {
33910,
183323,
},
["Regen des Chaos"] = {
40948,
},
["Gebundene Seele"] = {
34020,
},
["Instabilität"] = {
362584,
},
["Glutexplosion"] = {
343540,
343541,
347562,
347563,
},
["Wildwuchs"] = {
264126,
},
["Segen der Sonnensucher"] = {
34222,
},
["Heilige Berührung"] = {
34218,
},
["Kraft des Blutjuwels"] = {
34379,
},
["Ehre"] = {
1269179,
},
["Thalassisches Streitross beschwören"] = {
34767,
},
["Thalassisches Schlachtross beschwören"] = {
34769,
},
["Gemeinsame Bande"] = {
34788,
41363,
},
["Entmaterialisieren"] = {
1239327,
},
["Segenswort: Heiligung"] = {
34861,
243283,
265177,
},
["Stärkung von Umbrafenn"] = {
34871,
},
["Segen von A'dal"] = {
175442,
},
["Sonnenbrand"] = {
431413,
431414,
431415,
},
["Zerstören"] = {
254279,
254380,
1246720,
},
["Chaosnova"] = {
190246,
},
["Luftangriff"] = {
360391,
},
["Metamorphose"] = {
162264,
187827,
189743,
223903,
226681,
},
["Todesstrahl"] = {
134223,
134233,
136172,
136173,
},
["Elementar läutern"] = {
36461,
},
["Energie"] = {
188544,
1263873,
1263875,
1285714,
1287446,
},
["Verbannung aus Shattrath"] = {
36642,
36671,
},
["Heilige Blitzsalve"] = {
36743,
38838,
},
["Schockbarriere"] = {
337824,
},
["Für immer betäubt"] = {
36877,
},
["Zorn von Xi'ris"] = {
36944,
},
["Umhüllung des Todes"] = {
36978,
71913,
},
["Überladen"] = {
367316,
},
["Mal des Todes"] = {
455863,
},
["Heiligschadensbonus 40"] = {
37139,
},
["Verbessertes Richturteil"] = {
405461,
},
["Göttliches Licht"] = {
37196,
135403,
216008,
},
["Energiegeladen"] = {
362326,
},
["Heilen"] = {
180412,
248467,
283628,
303205,
437615,
1270812,
},
["Gesundheitsverbindung"] = {
37382,
},
["Heilige Lanze"] = {
37459,
},
["Klingenparade"] = {
37515,
},
["Mal des Lichts"] = {
37555,
37557,
1258226,
},
["Erneuern"] = {
37563,
},
["Flexibilität"] = {
37565,
},
["Heiliges Zerschmettern"] = {
37572,
},
["Chaosschlag"] = {
76674,
76681,
},
["Knochenwüste - Auferstehung"] = {
37755,
},
["Karazhan - Chess NPC Action - Shadow Mend"] = {
37824,
},
["Heilige Vision"] = {
37959,
},
["Siegel des Blutes"] = {
38008,
41459,
111348,
111351,
},
["Woge"] = {
363743,
364058,
},
["Unterwerfung"] = {
1239762,
},
["Bravade"] = {
38349,
},
["Essenz entziehen"] = {
38395,
},
["Verbesserter Gedankenschlag"] = {
319899,
},
["Elunes Schutz"] = {
218798,
218804,
},
["Schleier des Hochverderbers"] = {
38577,
},
["Teuflisches Spalten"] = {
418256,
},
["Monströses Elixier"] = {
38871,
},
["Verschlingen"] = {
366190,
366191,
368464,
1217610,
1222244,
1222307,
1235158,
1261710,
1288123,
},
["Elementare Instabilität"] = {
411127,
},
["Schachbrett"] = {
39390,
},
["Aura des Zorns"] = {
1248449,
1248450,
},
["Manawiederherstellung"] = {
39598,
},
["Gleve werfen"] = {
188667,
211813,
},
["Licht der Naaru"] = {
39831,
39832,
41394,
151257,
183943,
183963,
184395,
222122,
},
["Schnelligkeit des Himmelsfeuers"] = {
39958,
39959,
},
["Cosmetic - Ghost Visual Dummy(JZB)"] = {
40131,
},
["Tiefe Meditation"] = {
193754,
},
["Göttlicher Zorn"] = {
41472,
},
["Tankschmuckstück des Schwarzen Tempels"] = {
40444,
},
["Lebenskraft des Beschützers"] = {
40456,
},
["Andauerndes Richturteil"] = {
40472,
},
["Chaotisches Schmettern"] = {
197599,
},
["Chaosstoß"] = {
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
["Selbstreinigung der Shivan"] = {
40769,
},
["Prismatische Aura: Heilig"] = {
40897,
},
["Zurückkehren"] = {
366150,
369500,
},
["Schallstoß"] = {
41168,
},
["Hülle des Lebens"] = {
41381,
},
["Segen des Zauberschutzes"] = {
41451,
204018,
},
["Aura des chromatischen Widerstands"] = {
41453,
},
["Richturteil des Blutes"] = {
41461,
},
["Machterfüllte göttliche Pein"] = {
41471,
97510,
},
["Seelenbefreiung"] = {
41542,
},
["Willenskanalisierung"] = {
41592,
},
["Teufelswut 3"] = {
41625,
},
["Verderbtes Licht"] = {
41965,
},
["Schutz"] = {
154592,
1251390,
1251392,
1285978,
},
["Sternschnuppe"] = {
366211,
366213,
},
["Friede von Ogri'la"] = {
42691,
},
["Strahlendes Licht"] = {
158611,
158612,
182104,
327510,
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
["Großer Segen der Könige"] = {
43223,
},
["Mass Dispel - Cosmetic"] = {
43241,
},
["Klarheit"] = {
137288,
137323,
137331,
},
["Trollblut"] = {
43821,
},
["Ihr seid ein Zombie!"] = {
43869,
},
["Gebet der Seelenstärke"] = {
43939,
},
["Feuer"] = {
268332,
},
["Verbesserter Kreuzfahrerstoß"] = {
383254,
},
["Siegel des Zorns"] = {
44480,
44481,
45095,
45096,
46030,
46031,
386905,
386911,
},
["Richturteil des Zorns"] = {
44482,
45337,
46033,
},
["Lebensschutz"] = {
44578,
},
["Teufelsflamme"] = {
403273,
},
["Von der Schippe gesprungen"] = {
45181,
},
["Fokussierter Wille"] = {
45242,
426401,
},
["Gesegnet"] = {
45403,
},
["Schutz des Lichts"] = {
45432,
414397,
414399,
416806,
},
["Erlösung des Lichts"] = {
45478,
},
["Zorn des Lichts"] = {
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
["Stärke des Lichts"] = {
45480,
},
["Negative Energie"] = {
230329,
},
["Anveenas Opferung"] = {
46474,
},
["Lichtgestalt"] = {
46565,
1241878,
1244536,
},
["Überwältigt"] = {
429099,
451896,
},
["Zorn der Elune"] = {
202912,
202917,
},
["Göttliche Aegis"] = {
47753,
},
["Euphorie"] = {
47536,
1256849,
1256851,
1256853,
1257128,
1286687,
1286688,
},
["Sühne"] = {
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
["Schilddisziplin"] = {
47755,
197045,
},
["Schutzgeist"] = {
47788,
48153,
97983,
122845,
289623,
289626,
},
["Inneres Feuer"] = {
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
["Rechtschaffenes Feuer"] = {
335481,
1227162,
1307443,
1307446,
1307447,
},
["Manabrecher"] = {
203704,
},
["Wiederbeleben"] = {
93799,
96484,
228171,
351245,
},
["Grimmige Weihe"] = {
50915,
},
["Dunkle Materie"] = {
1256307,
1256308,
},
["Banner platzieren"] = {
1277187,
},
["Segen von Zim'Abwa"] = {
51265,
},
["Chaosblitz"] = {
77069,
156975,
163308,
205121,
211571,
235951,
},
["Standhafter Wille"] = {
373456,
},
["Segen von Zim'Torga"] = {
51729,
51749,
},
["Erneuernder Strahl"] = {
52011,
},
["Segen von Zim'Rhuk"] = {
52051,
},
["Verteidigen"] = {
254738,
},
["PvP Vehicle Health Regen Suppression"] = {
52455,
},
["Arthas' Zombiefänger"] = {
52562,
},
["Leerenschild"] = {
443254,
},
["Stahl erneuern"] = {
52774,
59160,
},
["Valroths Pein"] = {
52926,
},
["Akalis Immunität"] = {
52982,
},
["Akalis Betäubung"] = {
52989,
},
["Akalis Ritual der Vernichtung"] = {
52993,
},
["Convocation at Zol'Heb: Removef Akali's Stun"] = {
53010,
},
["Instabile Energie"] = {
365229,
365255,
},
["Geweihter Zorn"] = {
53376,
171648,
317866,
326731,
},
["Göttlicher Sturm"] = {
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
["Flamme des Glaubens"] = {
53563,
53652,
177168,
177174,
295724,
295725,
},
["Lichtinfusion"] = {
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
["Hammer der Rechtschaffenen"] = {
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
["Schild der Rechtschaffenen"] = {
53600,
132403,
264112,
290491,
415091,
420094,
1251859,
1270616,
},
["Glaubensflamme"] = {
53651,
177173,
465402,
},
["Symbol des Monsterjägers"] = {
54063,
},
["Heiliges Wasser des Monsterjägers"] = {
54086,
},
["Heiligtum des Schöpfers"] = {
54166,
},
["Argentumweisheit"] = {
54419,
},
["Argentumglorie"] = {
54492,
},
["Qual"] = {
202443,
202446,
},
["Schnelle Flügel"] = {
296128,
},
["Heilige Flamme"] = {
54968,
279434,
451604,
451605,
451606,
},
["Fear Duration Reduced by 10%"] = {
55357,
},
["Silence Duration Reduced by 10%"] = {
55366,
},
["Polarlichtgeschwindigkeit"] = {
55379,
55380,
},
["Beschleunigt"] = {
55742,
},
["Argentumfuror"] = {
55748,
},
["Segen der Macht"] = {
56520,
79977,
93744,
133535,
165747,
},
["Segen der Weisheit"] = {
56521,
175365,
266502,
},
["Segen der Könige"] = {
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
["Lodernde Flammen"] = {
405355,
},
["Geißelung"] = {
57377,
},
["Die Abrechnung"] = {
57415,
},
["Wahnsinn"] = {
139382,
},
["Großes Böses vertreiben"] = {
57546,
},
["Zwielichtverschiebung"] = {
106368,
},
["Lichtstrahl"] = {
57772,
179147,
},
["Gift of the Naaru Visual"] = {
57901,
163439,
},
["Unheiliges Licht"] = {
58153,
},
["Hammer der Ungerechtigkeit"] = {
58154,
},
["Seelenbrunnen"] = {
1247178,
},
["Dunkle Rückstände"] = {
1233105,
},
["Überlebenswille"] = {
295339,
},
["Geißelbanneraura"] = {
60023,
},
["Samtige Essenz"] = {
60218,
},
["Grandeur"] = {
60235,
},
["Dunkelmond-Karte: Illusion"] = {
60242,
},
["Aufstieg"] = {
161862,
205287,
232330,
},
["Lebensfunke"] = {
64210,
},
["Heart Explosion Effects"] = {
60532,
},
["Rache des Zwielichts"] = {
60639,
},
["Zombie stirbt"] = {
61454,
},
["Wütendes Starren"] = {
61695,
},
["Überwältigende Kraft"] = {
425017,
425018,
425022,
},
["Kernschmelze"] = {
363408,
364038,
366309,
366312,
},
["Hand der Abrechnung"] = {
62124,
210487,
},
["Kosmischer Schlag"] = {
364902,
366689,
},
["Geschosssalve"] = {
303156,
},
["Machtwort: Barriere"] = {
62618,
81782,
204756,
204760,
},
["Sonnenstrahl"] = {
295521,
295532,
295533,
300660,
300678,
},
["Erfüllen"] = {
62993,
},
["Gerechtigkeit"] = {
181708,
},
["Verwüstung"] = {
434635,
434636,
},
["Körper und Geist"] = {
65081,
224098,
441470,
},
["Segen der Uralten Könige"] = {
186515,
},
["Erste-Hilfe-Kasten"] = {
64660,
},
["Das Herz des Generals"] = {
64765,
},
["Elunes Zorn"] = {
238519,
},
["Gotteshymne"] = {
64843,
64844,
},
["Aegis"] = {
67631,
},
["Heilige Besserung"] = {
64891,
196781,
391154,
391156,
},
["Symbol der Hoffnung"] = {
64901,
265144,
},
["Verteidigungsmatrix"] = {
245259,
368021,
},
["Lichtbombe"] = {
65598,
},
["Gütig"] = {
65628,
},
["Woge des Lichts"] = {
176640,
176666,
179112,
179113,
283617,
283619,
},
["Lichtwoge"] = {
452339,
452340,
1251621,
},
["Entfesseltes Licht"] = {
68997,
68999,
264652,
264654,
},
["Heilungsbombe"] = {
69361,
69554,
88394,
88395,
},
["Mondlicht"] = {
425004,
425006,
},
["Berührung des Lichts"] = {
385352,
385354,
},
["Hand des Schutzes"] = {
66009,
87772,
150630,
151703,
},
["Hand der Freiheit"] = {
66115,
},
["Massives Schmettern"] = {
365870,
1230144,
1231195,
1242095,
1242097,
},
["Ruf der Elemente"] = {
172830,
},
["Strahlen"] = {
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
["Argentumschlachtross"] = {
66907,
},
["Springbrunnen des Lichts"] = {
67194,
71864,
71866,
102405,
},
["Lichtregen"] = {
67196,
67197,
102406,
102407,
1240152,
1260612,
},
["Finale Meditation"] = {
67255,
},
["Mana Mana"] = {
67666,
},
["Vorbild"] = {
67703,
67708,
67772,
67773,
},
["Regenerate Vortex"] = {
67707,
},
["Niedergetrampelt"] = {
289212,
},
["Glyphe 'Donnerschlag'"] = {
115942,
},
["Dans Schild des Rächers"] = {
68551,
},
["Stärke des Roggens"] = {
68578,
},
["Instabiler Lichtbrunnen"] = {
68993,
},
["Aufgespießt"] = {
1253879,
1265842,
1266621,
},
["Segen der Vergessenen Könige"] = {
69378,
72586,
},
["Gunst des Lichts"] = {
69382,
},
["Kauterisierende Heilung"] = {
69733,
69734,
284973,
285026,
},
["Kodo der Sonnenläufer beschwören"] = {
69820,
},
["Großen Kodo der Sonnenläufer beschwören"] = {
69826,
},
["1% Threat Aura"] = {
70115,
74500,
79233,
},
["Durchbohrender Speer"] = {
71443,
},
["Schwarzes Mal"] = {
142037,
},
["Lichträcher"] = {
251080,
288631,
1251666,
1251670,
1251671,
},
["Errettung"] = {
70760,
441163,
441164,
1316490,
1316491,
1316492,
1316493,
},
["Göttlicher Sturm!"] = {
70769,
},
["Gesegnete Heilung"] = {
70772,
},
["Rasender Blutdurst"] = {
70877,
202792,
},
["Göttliche Eingebung"] = {
71166,
},
["Ätherschild"] = {
71463,
},
["Heilige Woge"] = {
71464,
71465,
393811,
456100,
456940,
},
["Ätherschlag"] = {
71468,
},
["Echos des Lichts"] = {
71610,
71641,
},
["Lichtsegen"] = {
71773,
71797,
},
["Hammer des Verrats"] = {
71784,
},
["Herzbrecher"] = {
75924,
},
["Heiliger Champion"] = {
71954,
},
["Nightmare Portal Visual"] = {
76714,
},
["Seelenbeschuss"] = {
1277099,
1280307,
1292384,
1292391,
},
["Hoffnungslosigkeit"] = {
365971,
},
["Massenwiederbelebung"] = {
72423,
72429,
113134,
212036,
461532,
1215250,
},
["Seele wiederherstellen"] = {
72595,
73650,
},
["Glaubenssprung"] = {
73325,
95751,
97640,
336471,
440206,
441467,
449003,
},
["Elekk des Exarchen beschwören"] = {
73629,
120123,
},
["Großen Elekk des Exarchen beschwören"] = {
73630,
250373,
},
["Rune der Heilung"] = {
73695,
89548,
198934,
198936,
372591,
},
["Heilender Regen"] = {
127363,
},
["Seele vernichten"] = {
74086,
},
["Alle Spieler töten"] = {
74090,
},
["Supernova"] = {
1232986,
},
["Gesang des Herzens"] = {
74224,
},
["Machtstrom"] = {
74241,
},
["Windlauf"] = {
74243,
},
["Zwielichtermächtigung"] = {
373179,
},
["Kraftschild XL-1"] = {
74458,
},
["Lichtschild"] = {
192018,
228162,
249711,
},
["Inspiration"] = {
215962,
361950,
},
["Zorn des Schattenhammers"] = {
75019,
75020,
},
["Schallendes Stampfen"] = {
360213,
},
["Gellende Hymne"] = {
75322,
75323,
},
["Stimme der Geister"] = {
75333,
},
["Zwielichterneuerung"] = {
75493,
75494,
},
["Göttliche Abrechnung"] = {
75591,
75592,
},
["Zwielichtbeschuss"] = {
1281579,
},
["Evolution"] = {
454986,
},
["Auslöschung"] = {
368962,
368963,
368964,
1249077,
},
["Erblühen"] = {
90159,
},
["Meisterschaft: Göttliches Bollwerk"] = {
317907,
},
["Chaosbrand"] = {
76684,
77128,
},
["Saat des Chaos"] = {
76874,
},
["Antimagisches Gefängnis"] = {
76903,
},
["Seele verschlingen"] = {
1266301,
},
["Herrschaft des Chaos"] = {
77030,
77061,
77213,
1237721,
1240126,
},
["Geistreinigung"] = {
173153,
262350,
},
["Blendende Lichter"] = {
196810,
},
["Echo des Lichts"] = {
77489,
1252851,
1252854,
1252855,
1252899,
},
["Chaosportal"] = {
77607,
},
["Wunde kauterisieren"] = {
78183,
},
["Heilung des Goblinsanitäters"] = {
78901,
},
["Strom"] = {
368453,
},
["Goblin Nurse Healing Spell"] = {
78962,
},
["Zarte Berührung"] = {
78965,
},
["Siegel der Rechtschaffenheit"] = {
79962,
81454,
130433,
130434,
283682,
343110,
343111,
},
["Aura der Konzentration"] = {
79963,
81455,
317920,
},
["Siegel der Wahrheit"] = {
79972,
165745,
},
["Bürde der Krone"] = {
80722,
},
["Todesurteil"] = {
80728,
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
["Heftiger Stoß"] = {
81460,
},
["Erzengel"] = {
81700,
197862,
},
["Abbitte"] = {
81751,
94472,
194384,
292011,
451577,
451769,
},
["Himmelszorn"] = {
81942,
},
["Visionen von Agamaggan"] = {
82846,
},
["Spirit of Agamaggan"] = {
82971,
},
["Ewige Flamme"] = {
156322,
461432,
},
["Glitzernder Sand"] = {
83567,
},
["Unheilige Finsternis"] = {
84013,
},
["Flug der Val'kyr"] = {
1252192,
1252516,
},
["Zwielichtschild"] = {
84052,
},
["Unermüdlichkeit"] = {
269267,
278982,
278989,
},
["Zerlegen"] = {
359282,
},
["Goldener Bolzen"] = {
84869,
},
["Inquisition"] = {
84963,
111341,
},
["Licht der Morgendämmerung"] = {
85222,
185984,
210376,
295710,
295712,
295736,
},
["Urteil des Templers"] = {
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
["Geschwindigkeit des Lichts"] = {
85499,
},
["Lichtschlag"] = {
85634,
},
["Vextuls Stärke"] = {
85635,
},
["Ruhe des Erdgeists"] = {
85636,
},
["Wort der Herrlichkeit"] = {
85673,
150631,
280098,
315921,
},
["Seelenzertrümmerung"] = {
1218620,
},
["Selbstloser Heiler"] = {
114250,
128863,
469435,
},
["Wasser des Lebens"] = {
128292,
},
["Uralter Wächter"] = {
86657,
97978,
97980,
},
["Wächter der Uralten Könige"] = {
86659,
174535,
212641,
337851,
393108,
},
["Licht der Uralten Könige"] = {
86678,
},
["Uralter Kreuzfahrer"] = {
86701,
86703,
},
["Uralter Furor"] = {
86704,
},
["Der lange Arm des Gesetzes"] = {
87173,
205280,
},
["Kollabierender Stern"] = {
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
["Verzweifeltes Tempo"] = {
87780,
},
["Wieder im Spiel"] = {
88323,
},
["Ernten"] = {
364319,
1223840,
1225823,
1226019,
1261679,
},
["Segenswort: Züchtigung"] = {
88625,
200196,
200200,
290110,
},
["Zamaels Gebet"] = {
88663,
},
["Schnelle Behandlung"] = {
88788,
88789,
},
["Geheiligter Boden"] = {
88814,
154171,
154526,
155646,
174212,
216861,
},
["Läuterndes Licht"] = {
183962,
236186,
368428,
419672,
419695,
},
["Segen der brennenden Wildnis"] = {
89049,
89050,
},
["Zermürben"] = {
1283029,
},
["Fluch des Runenmagiers"] = {
89551,
},
["Runisches Spalten"] = {
89554,
},
["Richturteile des Wagemutigen"] = {
89906,
},
["Chakrenfluss"] = {
89912,
},
["Mildheit den Sündern"] = {
89913,
},
["Unbezähmbar"] = {
108008,
},
["Leuchtend"] = {
90311,
},
["Janets Heilung"] = {
90694,
},
["Janets Erneuerung"] = {
90696,
},
["Janets heilige Pein"] = {
90702,
},
["Verderbnis läutern"] = {
269406,
},
["Brennende Klingen"] = {
1245654,
},
["Todesexplosion"] = {
92490,
},
["Segen der Lebensbinderin"] = {
254042,
254097,
},
["Umarmung des Lichts"] = {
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
["Hinrichtungsaufschub"] = {
93468,
93706,
},
["Faulendes Fleisch heilen"] = {
93654,
},
["Gesegneter Met"] = {
93794,
},
["Katastrophe"] = {
1253769,
1256676,
},
["Singing Sunflower (DND)"] = {
93972,
},
["Aerie Determination"] = {
94203,
},
["Beschützer der Unschuldigen"] = {
94289,
},
["Säule des Lichts"] = {
1258597,
1273074,
},
["Sengende Worte"] = {
223956,
},
["Diamantseele"] = {
96219,
},
["Run Speed Marker"] = {
96223,
},
["Rache des Geistes"] = {
96493,
96494,
},
["Schlangenaugen"] = {
141967,
},
["Spirit's Vengeance Cancel"] = {
96821,
},
["Truppen heilen"] = {
96888,
96893,
},
["Drohendes Schicksal"] = {
96945,
97129,
},
["Lohe des Lebens"] = {
96966,
97136,
},
["Kesselneutralisierer"] = {
97337,
},
["Verbrannt"] = {
1227622,
},
["Geistheilungskanalisierung"] = {
97717,
},
["Instabiler Kern"] = {
360334,
360458,
369404,
},
["Ruhm der Zandalari"] = {
97969,
97970,
97971,
97972,
},
["Heiligen"] = {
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
["Segen von Zandalar"] = {
97977,
},
["Herzensfeuer"] = {
408399,
408400,
408461,
},
["Kauterisierende Flamme"] = {
99136,
99153,
102129,
},
["Aufladungen der kauterisierenden Flamme"] = {
99326,
},
["Reflexion des Mondes"] = {
99619,
},
["Holy Nova Visual (Base)"] = {
99634,
},
["Spirit's Vengeance Pet Saver"] = {
101349,
},
["Kodex von Xerrath"] = {
101508,
},
["Schimmernder Stoß"] = {
102257,
248494,
},
["Klinge der Königin"] = {
102260,
248496,
},
["Teufelsblitz"] = {
1242355,
},
["Hammer der Abrechnung"] = {
204939,
204940,
},
["Heiliger Wall"] = {
102629,
},
["Rechtschaffenes Scheren"] = {
103149,
},
["Rechtschaffene Scherung"] = {
103151,
103161,
},
["Stunde des Zwielichts"] = {
106174,
106371,
106389,
},
["Zwielichtscherung"] = {
103362,
},
["Läuternde Druckwelle"] = {
103648,
103651,
303765,
1247922,
},
["Geläutert"] = {
103653,
412101,
},
["Welle der Tugend"] = {
103684,
},
["Zwielichtepiphanie"] = {
103754,
},
["Jadegeist"] = {
104993,
},
["Koloss"] = {
116631,
},
["Sickerndes Licht"] = {
104528,
},
["Gabe von Sargeras"] = {
180106,
},
["Unsterbliche Flamme"] = {
1243320,
},
["Lebenskraft des Heiligen"] = {
105742,
},
["Rechtschaffene Machterfüllung"] = {
105767,
},
["Verzögertes Richturteil"] = {
105801,
},
["Schild des Furors"] = {
105909,
},
["Schwindendes Licht"] = {
405790,
},
["Zeitschleife"] = {
105984,
105992,
},
["Nichts"] = {
1242492,
1242504,
},
["Instabile Monstrosität"] = {
106372,
106376,
106377,
106378,
106379,
106380,
},
["Zwielichteruption"] = {
106388,
},
["Dräuende Dunkelheit"] = {
106498,
109231,
},
["Läuternde Flammen"] = {
107835,
109847,
109849,
192563,
192565,
192569,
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
["Phantom"] = {
114239,
335986,
},
["Engelsgleiches Bollwerk"] = {
114214,
114216,
},
["Calm Maelstrom Skybox"] = {
109480,
},
["Geisthülle"] = {
109964,
114908,
},
["Göttlicher Stern"] = {
110744,
110745,
122128,
},
["Fanatismus"] = {
111376,
1237886,
},
["Aufopferung"] = {
111398,
},
["Schildwurf"] = {
238038,
238251,
238303,
293894,
},
["Blendgranate"] = {
465375,
},
["Aszendenz"] = {
463003,
},
["Hammer des Lichts"] = {
114158,
114919,
160420,
160426,
427453,
429826,
1217116,
1235934,
},
["Heiliges Prisma"] = {
114165,
114852,
114862,
114870,
114871,
121551,
121552,
},
["Aura der Hoffnung"] = {
1289629,
},
["Lodernde Fäuste"] = {
452134,
452136,
},
["Schadensumleitung"] = {
122400,
},
["Schadensverzögerung"] = {
115155,
},
["Undurchdringlicher Schild der Zornmesa"] = {
115789,
},
["Geschützt"] = {
229584,
},
["Feuern"] = {
263701,
271926,
},
["Aufgeladen"] = {
151226,
365637,
},
["Energie der Schöpfung"] = {
176794,
},
["Vormachtstellung"] = {
144569,
},
["Champion des Lichts"] = {
117866,
120268,
},
["Knisternder Jadeblitz"] = {
117953,
},
["Lichtwand"] = {
117964,
117999,
},
["Teich der Harmonie"] = {
118224,
118321,
},
["Abbrechen"] = {
215606,
232606,
},
["Teufelsmeteor"] = {
187121,
},
["Belagern"] = {
1227331,
1227384,
1227472,
},
["Erstklassige Bandagen"] = {
119564,
},
["Schild des Schutzes"] = {
422943,
},
["Überspringendes Licht"] = {
119952,
158409,
158410,
},
["Lichttransfer"] = {
120285,
},
["Reines Licht"] = {
442960,
442961,
},
["Reinigung"] = {
350468,
},
["Strahlenkranz"] = {
120517,
120692,
120696,
157762,
157795,
161172,
449840,
},
["Glyphe 'Jindujun'"] = {
124433,
},
["Kaskade"] = {
120786,
121135,
121146,
121148,
},
["Engelsfeder"] = {
121536,
121557,
158624,
},
["Skorbut"] = {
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
["Destabilisieren"] = {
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
["Chaosregen"] = {
220943,
},
["Leuchtgarn"] = {
125487,
},
["Dunkles Glühen"] = {
125488,
},
["Dispel Magic Test"] = {
126070,
},
["Lichtbrunnen"] = {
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
["Aura des rasenden Angriffs"] = {
127423,
},
["Geteiltes Schicksal"] = {
387471,
},
["Flammenbräus Sommerbier"] = {
127787,
},
["Angemalte Rübe"] = {
127820,
},
["Surging Light Visual"] = {
129392,
},
["Hoffnungsvolle Stärke"] = {
129794,
},
["Zorn von Chi-Ji"] = {
129917,
},
["Segen von Chi-Ji"] = {
129919,
},
["Gabe von Chi-Ji"] = {
129926,
129929,
},
["Ruhige Reflexion"] = {
130436,
},
["[DNT] Dummy Heal"] = {
130612,
},
["Kreuzzug"] = {
131634,
1253598,
},
["Abgeschirmt"] = {
412754,
434396,
},
["Destabilisiert"] = {
1265412,
},
["Heilende Kugel"] = {
274151,
},
["Herrschaftsaura"] = {
133629,
},
["Sanistrahl"] = {
133889,
},
["Schutzfeld"] = {
133890,
285339,
},
["Panzer treten"] = {
134030,
},
["Gebräustärke"] = {
134033,
},
["Death Beam Visual"] = {
134238,
136217,
},
["Ketten des Glaubens"] = {
134767,
247702,
247730,
},
["Entziehen"] = {
455471,
},
["Klingenschwung"] = {
248606,
},
["Willensstärke"] = {
368913,
},
["Vom Leutnant inspiriert"] = {
136542,
},
["Kosmischer Beschuss"] = {
1263393,
1263632,
},
["Gefressenwerden"] = {
136946,
},
["Lichtexplosion"] = {
191508,
194445,
228216,
235877,
358410,
361316,
427601,
1246549,
},
["Gesegneter Loageist"] = {
137203,
},
["Feuer und Schwefel"] = {
348519,
348528,
348532,
348539,
},
["Saurok Despawn Trigger"] = {
137327,
},
["Saurok Death Trigger"] = {
137335,
},
["Zorn der Loa"] = {
137344,
},
["Geladener Blitz"] = {
368294,
},
["Unterbrechen"] = {
218903,
291253,
},
["Heal"] = {
235092,
},
["Meteorschauer"] = {
1264126,
1264129,
},
["Goldene Erscheinung"] = {
138302,
},
["Machtwort: Dinosaurier"] = {
138493,
165169,
},
["Göttliche Erneuerung"] = {
138669,
},
["Mächtig"] = {
1249169,
},
["Lichtpunkt"] = {
138802,
},
["Racheengel beschwören"] = {
138810,
},
["Göttliches Bollwerk"] = {
160638,
160644,
},
["Visionen der Herrlichkeit"] = {
139205,
},
["Mal des Loas"] = {
139213,
},
["Richturteil der Loa"] = {
139223,
271689,
287882,
},
["Licht der Loa"] = {
139228,
271668,
271670,
},
["Kraftfeld"] = {
360403,
360404,
367354,
367356,
},
["Dunkle Fesseln"] = {
139358,
},
["Meteoritensturm"] = {
139443,
139447,
},
["Latente Energie"] = {
1239675,
},
["Überwältigende Dunkelheit"] = {
139964,
},
["Schröpfendes Sha beschwören"] = {
139990,
},
["Knochen heilen"] = {
140290,
},
["Hymne der Stille"] = {
140315,
},
["Geisterblick"] = {
140322,
140669,
140675,
},
["Funken des Arkanitals"] = {
140324,
},
["Wellen des Lichts"] = {
140327,
},
["Geistermaskentod"] = {
140518,
},
["Moiras Besserung"] = {
140614,
448092,
448093,
448531,
},
["Barriere des Arkanitals"] = {
140661,
140662,
},
["Grummelpackexplosion"] = {
140950,
298063,
},
["Katastrophalisman"] = {
140954,
},
["Vielglücksbringer"] = {
140955,
},
["Flütengesang"] = {
140982,
},
["Flütenkantate"] = {
140983,
},
["Glücksflüte werfen"] = {
140988,
},
["Hekimas Weisheit"] = {
141423,
},
["Spaltzungenbalsam"] = {
141746,
},
["Machtwort: Arrrr"] = {
141929,
141959,
},
["Cursed Pirate Visuals"] = {
142114,
},
["Wiederbelebung der ungeborenen Val'kyr"] = {
142255,
},
["Geist der Eroberung"] = {
142535,
},
["Göttlicher Zirkel"] = {
142585,
},
["Instabiler Umschlag"] = {
142897,
},
["Jeremy's Test Visual"] = {
143052,
},
["Abyssal Hellfire Color Override"] = {
143325,
},
["Besudelung"] = {
365300,
},
["Heilende Wasser"] = {
260874,
},
["Stolz"] = {
305539,
},
["Gabe der Titanen"] = {
146595,
},
["Macht der Titanen"] = {
406120,
},
["Inspirierender Gesang"] = {
144468,
},
["Flamme der Hoffnung"] = {
362702,
365823,
365872,
},
["Schockimpuls"] = {
453848,
453852,
},
["Schildwache"] = {
389539,
},
["Segen der Wächter"] = {
144581,
},
["Krieger des Lichts"] = {
144587,
},
["Unerschütterlicher Glaube"] = {
144624,
},
["Titanischer Hieb"] = {
394876,
400461,
},
["Infusion"] = {
235271,
},
["Kugel des Lichts"] = {
145345,
149008,
},
["Devotion"] = {
145327,
},
["Frommer Heiler"] = {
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
["Gabe von Exurotus"] = {
145342,
},
["Entschlossener Wille"] = {
145374,
},
["Rolle der Auferstehung"] = {
145728,
},
["Übermut"] = {
361992,
},
["Mehrfachschlag"] = {
146177,
},
["Eminenz"] = {
228729,
},
["Desintegration"] = {
1251649,
},
["Ungeduldig"] = {
146497,
},
["Vernichtung"] = {
201427,
201428,
227518,
},
["Leerenkugel"] = {
1236786,
},
["Leerenklinge"] = {
1245414,
},
["Herrlichkeit der Naaru"] = {
147414,
147428,
147432,
147443,
147504,
},
["Mod Damage Done 100%"] = {
147617,
},
["Barriere des Glaubens"] = {
148039,
388536,
395180,
},
["Teleport"] = {
366327,
},
["Mut"] = {
148983,
},
["Zuversicht"] = {
148994,
},
["Hoffnung"] = {
149004,
},
["Prophetische Vision"] = {
149119,
},
["Erschüttern"] = {
181470,
},
["Elekkansturm"] = {
1249130,
},
["Macht der Naaru"] = {
149694,
},
["Güte der Naaru"] = {
149736,
},
["Create Sigil of Karabor"] = {
150318,
},
["Chaossalve"] = {
150441,
},
["Mächtiger Segen der Könige"] = {
150629,
},
["Leerenstrahl"] = {
304216,
1213649,
1214595,
1242157,
},
["Wildes Wachstum"] = {
359945,
},
["Klarheit des Willens"] = {
152118,
},
["Heilendes Licht"] = {
196809,
196817,
198930,
198931,
1224761,
},
["Leerensingularität"] = {
152752,
},
["Geheiligter Stoß"] = {
152954,
163559,
165064,
165065,
},
["Letzte Riten"] = {
218425,
218604,
245622,
},
["Geheiligtes Licht"] = {
153006,
153024,
156746,
},
["Gesegneter Boden"] = {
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
["Abschirmen"] = {
369019,
},
["Teufelsschlag"] = {
239276,
1253497,
},
["Strahlende Wut"] = {
154261,
154262,
154264,
154301,
157786,
157787,
157788,
157789,
},
["Licht des Kristalls"] = {
154472,
},
["Wärme"] = {
441112,
441118,
},
["Biosporen"] = {
154611,
},
["Erlösung beschwören"] = {
250859,
},
["Gebrandmarkt"] = {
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
["Beschädigter Panzer"] = {
1279516,
},
["Dunkler Stern"] = {
1225452,
},
["Nekrotischer Ausbruch"] = {
349861,
},
["Flamme der Zuversicht"] = {
156910,
295722,
},
["Berührung des Chaos"] = {
156967,
156968,
169028,
174754,
},
["Chaoswelle"] = {
157002,
177288,
177289,
},
["Solarzorn"] = {
264125,
283386,
},
["Heiliger Strahl"] = {
372969,
1234583,
1234897,
1235193,
},
["Letztes Urteil"] = {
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
["Ehrgeiz"] = {
305772,
},
["Leerenhülle"] = {
445262,
},
["Gleichmut"] = {
221476,
},
["Seele läutern"] = {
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
["Entropie"] = {
1261684,
},
["Divine Star area trigger test"] = {
159263,
},
["Artefaktexplosion"] = {
365847,
},
["Solarschauer"] = {
160275,
},
["Solardetonation"] = {
314721,
314722,
},
["Schild der Vergeltung"] = {
160387,
184662,
184689,
},
["Furchtlose Wut"] = {
160538,
},
["Umarmung der Hoffnung"] = {
160580,
160583,
},
["Urteil der Hoffnung"] = {
160584,
},
["Aeluun-Laser"] = {
160699,
},
["Verwundbarkeit"] = {
383891,
},
["Gotteswort: Barriere"] = {
160912,
160993,
},
["K'aras Essenz"] = {
160972,
160974,
},
["K'aras Verteidigung"] = {
161048,
161154,
},
["Gotteswort: Barriere - Effekt"] = {
161217,
},
["Ogerimmunität"] = {
161417,
},
["Blinde Vergeltung"] = {
161474,
161479,
161502,
176776,
249681,
249682,
249684,
249852,
},
["Licht der Wahrheit"] = {
161513,
161515,
209196,
},
["Wut des Verteidigers"] = {
161919,
326470,
},
["Urteil des Gefängniswärters"] = {
162056,
},
["Geodenkraft"] = {
162560,
},
["Richtspruch"] = {
163250,
},
["Prisma"] = {
235460,
235461,
235462,
235473,
235474,
235475,
},
["Transzendieren"] = {
164009,
},
["Liadrins Zorn"] = {
383361,
383362,
},
["Feueransturm"] = {
296177,
},
["Brennender Glanz"] = {
1277557,
},
["Lodernde Entschlossenheit"] = {
166831,
},
["Innerer Dämon"] = {
390137,
},
["Erneuerung des Lichtbrunnens"] = {
166879,
302500,
},
["Lodernder Angriff"] = {
435148,
435165,
456275,
},
["Wiedervereinigung des Lichts"] = {
166933,
166939,
168035,
},
["Zornige Winde"] = {
221204,
},
["Zerreißen"] = {
1235554,
},
["Zerquetscht"] = {
1234251,
},
["Passive Uber DoT"] = {
167347,
},
["Sonnenwind"] = {
1242138,
},
["Glitzernder Splitter"] = {
1257714,
1257718,
1257725,
1257731,
1257735,
1257794,
1257825,
},
["Teufelsstachel"] = {
1242909,
1242997,
1250630,
},
["Segen der Naaru"] = {
169365,
},
["Essenz verschlingen"] = {
367428,
},
["Züchtigen"] = {
169601,
},
["Teilnehmer"] = {
178857,
},
["Rechtschaffener Griff"] = {
169754,
},
["Kowalskis Spieluhr"] = {
170410,
},
["Fauliger Blitz"] = {
366710,
},
["Rachegeist"] = {
185304,
},
["Ausradieren"] = {
1225827,
1226033,
1245726,
1279200,
},
["Gottesschildbolzen"] = {
172755,
},
["Regelmäßig Leuchtfeuer wirken"] = {
172896,
},
["Abrechnung"] = {
173313,
175366,
247676,
247677,
284449,
343724,
392885,
},
["Geladener Boden"] = {
368476,
368715,
},
["Heiliges Strahlen"] = {
173379,
215433,
349929,
424431,
424432,
1259212,
},
["Göttliche Bitte"] = {
173521,
415246,
},
["Teufelsfeuerbombardement"] = {
232898,
233743,
233751,
},
["Leitendes Licht"] = {
181197,
293726,
293727,
1248423,
},
["Inspirierende Schlachtstandarte"] = {
176252,
176303,
},
["Phönixflammen"] = {
1251908,
},
["Berührung der Naaru"] = {
180670,
},
["Geheiligte Nova"] = {
176617,
176636,
1295033,
},
["Geheiligter Ansturm"] = {
176637,
176638,
},
["Tropfen des Himmels"] = {
176675,
176677,
176680,
},
["Schild der Naaru"] = {
176679,
},
["Lebensenergie"] = {
176783,
},
["Verjüngungsenergie"] = {
176793,
},
["Zorn des Himmels"] = {
176866,
176867,
176868,
176870,
176871,
421558,
},
["Siegesflagge der Allianz"] = {
176895,
},
["Siegesflagge der Horde"] = {
176896,
},
["Taunt Flag Targeting Alliance"] = {
177197,
},
["Taunt Flag Targeting Horde"] = {
177198,
},
["Taunt Flag Targeting Warlord"] = {
177199,
},
["Schleier des Todes"] = {
282114,
315065,
},
["Zerschmetterte Seelen"] = {
1227619,
},
["Glevenwirbel"] = {
179225,
},
["Manariss"] = {
235903,
235905,
},
["Siegel des Aschenbringers"] = {
179564,
},
["Asche zu Asche"] = {
383276,
},
["Zorn des Aschenbringers"] = {
179560,
183649,
},
["Infusion des Templers"] = {
179586,
},
["Aschenschlag"] = {
180290,
193984,
193985,
193986,
193987,
},
["Verrat"] = {
457030,
},
["Glaubensbunker"] = {
180767,
},
["Teufelsbeschuss"] = {
192991,
222703,
222707,
},
["Vom Licht gesegnet"] = {
245272,
},
["Rechtschaffene Stärke"] = {
181328,
181337,
181352,
},
["Das Licht offenbart"] = {
181387,
},
["Offenbarendes Licht"] = {
181388,
181389,
181764,
181766,
182506,
182508,
215385,
215386,
},
["Freigelegter Kern"] = {
360409,
360412,
367224,
},
["Teufelssucher"] = {
434404,
438973,
},
["Festmahl der Seelen"] = {
1232310,
},
["Unbeugsamer Wille"] = {
182496,
182497,
182531,
},
["Ruf der Legion"] = {
1237707,
1249771,
},
["Gul'dans Verderbnis"] = {
182537,
},
["Machtentzug"] = {
362205,
},
["Game Object Despawn Periodic"] = {
182641,
},
["Magie aufzehren"] = {
1277738,
1295135,
},
["Game Object Despawn Effect"] = {
182669,
},
["Hand der Hinderung"] = {
183218,
},
["Consecrate Prototype Effect"] = {
183255,
},
["Göttliche Inspiration"] = {
183262,
432964,
},
["Gnädige Auren"] = {
210291,
},
["Segen des Morgens"] = {
210372,
210380,
210383,
1266116,
},
["Modifizierter verursachter Schaden -25%"] = {
183467,
},
["Göttliches Gebet"] = {
183474,
},
["Elementarinfusion"] = {
183508,
},
["Antimaterie"] = {
364904,
1243702,
1243704,
},
["Heiliger Wirbel"] = {
184960,
185016,
},
["Meisterschaft: Lichtbringer"] = {
183997,
},
["Licht des Märtyrers"] = {
183998,
196917,
219562,
448005,
},
["Chaosklinge"] = {
184236,
},
["Klinge der Gerechtigkeit"] = {
184575,
327981,
357786,
404358,
},
["Besudeltes Licht"] = {
184629,
},
["Rechtschaffene Klinge"] = {
251628,
},
["Geweihte Klinge"] = {
382275,
382522,
404834,
407475,
462970,
},
["Gunst des Retters"] = {
185101,
},
["Gebündelte Rache"] = {
185102,
},
["Okularstrahl"] = {
359359,
},
["Teufelsrausch"] = {
192611,
223107,
290323,
290332,
394564,
418625,
1223076,
},
["Gnadenheilung"] = {
185207,
},
["Artifact Weapon Visual Copy"] = {
185402,
},
["Instabiler Ausbruch"] = {
286907,
},
["Tribut der Flamme"] = {
185576,
},
["Gnade des Rächers"] = {
185676,
},
["Erfüllende Besserung"] = {
186367,
},
["Entschädigung"] = {
186478,
},
["Fracht detonieren"] = {
186513,
203706,
},
["Vrykulseele"] = {
186565,
186567,
},
["Richturteil des Aschenbringers"] = {
186744,
},
["Göttliches Gewitter"] = {
1272324,
},
["Echo des Hochlords"] = {
186811,
186825,
186878,
186902,
},
["Gnade des Lichts"] = {
216328,
249891,
295706,
},
["Urteil des Hochlords"] = {
383921,
},
["Eyirs Urteil"] = {
186973,
},
["Heilige Macht"] = {
414214,
},
["Reinigende Aura"] = {
239814,
},
["Überwältigendes Chaos"] = {
187204,
},
["Strahlen des Lichts"] = {
187268,
251644,
},
["Band des Lichts"] = {
187407,
187428,
},
["Macht des Aschenbringers"] = {
187350,
192716,
192718,
192720,
},
["Chaossperrfeuer"] = {
187394,
387985,
},
["Teufelschaos"] = {
187436,
},
["NLC Fight Pacing Tester"] = {
187712,
},
["Chaotische Flamme"] = {
187741,
187773,
},
["Aufheben"] = {
1217707,
1217820,
},
["Zorn der Legion"] = {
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
["Protokoll: Kontrollverlust"] = {
189595,
189596,
},
["Himmelssprung"] = {
222057,
222058,
},
["Sofort töten"] = {
233218,
},
["Göttliches Ross"] = {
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
["Wächterkugeln"] = {
190919,
},
["Echo der Titanen"] = {
191103,
},
["Echo von Helheim"] = {
191106,
},
["Echo des Sturms"] = {
191108,
},
["Mystische Machterfüllung: Heilig"] = {
191924,
192152,
},
["Mystische Machterfüllung: Donner"] = {
192008,
},
["Lichtspeer"] = {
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
["Licht ausstoßen"] = {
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
["Blitzschläge"] = {
473333,
},
["Heilender Sturm"] = {
215257,
},
["Schützendes Licht"] = {
193065,
198745,
},
["Klinge des Lichts"] = {
193115,
288791,
},
["Aggramars Zorn"] = {
193735,
193736,
},
["Aegis von Aggramar"] = {
193743,
193983,
234083,
234104,
234114,
},
["Lichtverschiebung der Naaru"] = {
193757,
},
["Segen des Hochvaters"] = {
193837,
},
["Eonars Gnade"] = {
193857,
},
["Scheibe von Norgannon"] = {
193880,
},
["Zorn des Golganneth"] = {
193960,
},
["Bollwerk von Khaz'goroth"] = {
193993,
194012,
},
["Eyirs Speer"] = {
194444,
194454,
},
["Heilige Rune"] = {
194475,
},
["Machtwort: Glanz"] = {
194509,
218589,
},
["Fokussiertes Licht"] = {
194513,
},
["Sprung des Aspiranten"] = {
194515,
194516,
},
["Ausmerzen"] = {
1245453,
1245455,
},
["Beschützer der Schwachen"] = {
373035,
373036,
},
["Energieausbruch"] = {
365835,
381308,
},
["Läuternder Schuss"] = {
195764,
195770,
218842,
},
["Wächterkugel aktivieren"] = {
195765,
},
["Lichtgeschmiedete Verteidigungsmatrix"] = {
195799,
195807,
195811,
195824,
},
["Unterdrückungsprotokoll"] = {
245276,
},
["Seelenreinigung"] = {
196257,
},
["Dämonenblitz"] = {
196300,
},
["Göttliches Wunder"] = {
196409,
},
["Ausrottung"] = {
224943,
1238773,
},
["Licht im Dunkeln"] = {
471668,
},
["Fokussierung des Lichts"] = {
210979,
210980,
},
["Geläuterte Erneuerung"] = {
196488,
},
["Stärkung des Glaubens"] = {
196532,
},
["Rettung der Gefallenen"] = {
196548,
196551,
},
["Dimensionsriss"] = {
196586,
1280868,
},
["Erneuerter Glaube"] = {
341997,
},
["Göttliches Abbild"] = {
392990,
405963,
409387,
409395,
},
["Lichteruption"] = {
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
["Gesegnetes Licht"] = {
196813,
},
["Beruhigendes Licht"] = {
196816,
},
["Hoffnungsstrahl"] = {
197268,
197336,
197341,
232707,
232708,
},
["Schwerelosigkeit"] = {
197443,
},
["Flamme des Lichtbringers"] = {
197446,
},
["Kraftvolle Seele"] = {
197470,
197548,
},
["Heldenmut des Rächers"] = {
197561,
290495,
},
["Zeit schinden"] = {
221723,
},
["Verbreitung des Lichts"] = {
210027,
},
["Hellste Lichter"] = {
197918,
},
["Runenbrandmal"] = {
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
["Göttlicher Hammer"] = {
198034,
198137,
282074,
282077,
1236942,
1249047,
},
["Templerstoß"] = {
198036,
407480,
444722,
},
["Sünden der Vielen"] = {
280391,
280398,
},
["Speere zertrümmern"] = {
198077,
231013,
231019,
},
["Leuchtendes Fragment"] = {
198078,
198088,
227781,
227782,
},
["Massenunsichtbarkeit"] = {
327872,
},
["Ehrengebunden"] = {
198187,
198188,
},
["Unwürdig"] = {
414022,
},
["Strahlender Orkan"] = {
198263,
201008,
},
["Irdener Wall"] = {
201633,
},
["Vorstoß der Valkyra"] = {
199033,
199034,
241840,
358411,
358412,
358423,
},
["Läutert die Schwachen"] = {
199360,
199427,
228473,
},
["Lebensinfusion"] = {
315603,
326683,
356188,
},
["Heiliges Ritual"] = {
199423,
},
["Lumineszenz"] = {
199435,
355575,
},
["Rächendes Licht"] = {
199443,
},
["Ultimative Aufopferung"] = {
199450,
},
["Frohe Kunde des Schutzes"] = {
199507,
},
["Frohe Kunde der Freiheit"] = {
199508,
},
["Zorn des Ritters"] = {
199521,
},
["Glorreiches Ross"] = {
199545,
},
["Ahnen herbeirufen"] = {
199741,
200969,
},
["Macht des Ahnen"] = {
199747,
},
["Teufelskanonenkugel"] = {
200009,
203701,
234527,
234546,
},
["Leuchtfeuer der Tugend"] = {
200025,
},
["Spur des Lichts"] = {
234946,
},
["Apotheose"] = {
200183,
},
["Verbannt die Dunkelheit"] = {
1305429,
},
["Obhut des Lichts"] = {
220073,
220103,
220108,
},
["Macht der Silbernen Hand"] = {
200656,
200657,
},
["Zweiter Sonnenaufgang"] = {
431474,
456766,
},
["Lodernde Klinge"] = {
403594,
},
["Tyrs Errettung"] = {
200654,
1241275,
},
["Leerenschritt"] = {
1223157,
1237205,
1239520,
1239526,
1307163,
1307217,
},
["Bittgebet"] = {
200829,
},
["Chaosschneide"] = {
200930,
222623,
},
["Göttliches Urteil"] = {
271581,
448515,
},
["Dämonenschrecken"] = {
201405,
},
["Leerensicht"] = {
201410,
},
["Zorn der Illidari"] = {
201628,
201789,
},
["Innere Dämonen"] = {
202388,
337550,
},
["Wut der Illidari"] = {
217070,
226948,
},
["Qual des Betrügers"] = {
201473,
},
["Kolben des Lichts"] = {
201645,
},
["Himmel"] = {
280528,
281433,
},
["Holy Wrath <NYI>"] = {
202275,
},
["Sterneneruption"] = {
1223420,
},
["Segen von An'she"] = {
445200,
445206,
},
["Uriahs Segen"] = {
202899,
},
["Läuterung der Flussmähnen"] = {
202908,
},
["Faols Lebensgriff"] = {
202982,
},
["Feuer der Gerechtigkeit"] = {
203316,
209785,
},
["Besudelte Eruption"] = {
365853,
},
["Segen der Rettung"] = {
204013,
},
["Gesegneter Hammer"] = {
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
["Richturteil des Kreuzfahrers"] = {
343113,
},
["Geweihter Boden"] = {
268918,
268923,
343095,
343096,
343097,
436980,
},
["Glanzstunde"] = {
204079,
326329,
},
["Aegis des Lichts"] = {
204150,
204335,
241186,
358934,
},
["Läuterung des Bösen"] = {
204197,
204213,
451738,
451740,
1250218,
1307439,
1307452,
},
["Strahlende Kraft"] = {
204263,
},
["Geringes Bollwerk"] = {
1239002,
},
["KI-Zauber"] = {
216206,
216219,
216222,
234122,
236735,
236736,
236738,
},
["Segen der Seraphim"] = {
205069,
},
["Aschewelle"] = {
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
["Odyns Zorn"] = {
227625,
},
["Teufelsseelenspalten"] = {
205646,
},
["Teuflischer Niederschlag"] = {
206959,
},
["PH - Denounce Increases Damage"] = {
207359,
207367,
},
["Leerennova"] = {
1234195,
},
["Energie ausstoßen"] = {
393602,
},
["Schutz der Ahnen"] = {
207498,
},
["Uthers Schutz"] = {
207559,
},
["Ilterendi, Kronjuwel von Silbermond"] = {
207589,
},
["Unsterbliches Object"] = {
207603,
},
["Gabe der goldenen Val'kyr"] = {
393879,
},
["Flüstern der Nathrezim"] = {
207635,
},
["Trennung"] = {
1266946,
1274455,
1275057,
1275429,
1275539,
1276173,
1276202,
1286897,
},
["PH - Radiance Heals More and Applies Full Duration Atonement"] = {
207898,
},
["Zurechtweisende Flammen"] = {
207960,
},
["Licht von T'uure"] = {
208065,
},
["Liadrins entfesselter Zorn"] = {
208410,
},
["Auge von Tyr"] = {
387174,
},
["Lichtstreuung"] = {
209293,
},
["Schmerzhafte Wahrheiten"] = {
209331,
},
["Die Val'kyr rufen"] = {
209364,
},
["Bollwerk des Ordens"] = {
209388,
},
["Vollstrecker von Tyr"] = {
209478,
378286,
420426,
},
["Licht der Titanen"] = {
209540,
378412,
},
["Todesfeger"] = {
393054,
393055,
},
["Segen des Refugiums"] = {
210256,
},
["Ansturm des Lichts"] = {
212629,
},
["Obsidiansteinschiftung"] = {
210999,
},
["Tröstendes Licht"] = {
211080,
},
["Sengendes Starren"] = {
410126,
410201,
},
["Erzbischof Benedictus' Entschädigung"] = {
211336,
},
["Wiedergutmachung"] = {
211319,
384914,
384965,
385093,
397191,
},
["Al'maiesh, der Faden der Hoffnung"] = {
211440,
211442,
211443,
},
["Stabilisierungsstrahl"] = {
452989,
},
["Blick der Gerechtigkeit"] = {
243573,
},
["Leere"] = {
1244291,
},
["Chaosklingen"] = {
211796,
211797,
},
["Auge des Inquisitors"] = {
386389,
},
["Geladener Schlag"] = {
365572,
368465,
368712,
},
["PH Barrier Applies Atonement"] = {
212486,
},
["Heiliges Geschoss"] = {
212548,
},
["Flackern"] = {
1255533,
1255550,
1269222,
1271951,
},
["Überschreiben von Auferstehung"] = {
213094,
317433,
},
["Blick des Richturteils"] = {
213221,
213222,
314647,
314656,
317595,
},
["Zone der Wahrheit"] = {
213236,
213237,
},
["Dämonisch"] = {
431470,
},
["Fegender Schlag"] = {
360172,
},
["Heiliger Zauberschutz"] = {
213610,
233473,
234682,
240521,
},
["Zwielichtfuror"] = {
213627,
},
["Krankheit läutern"] = {
213634,
440006,
},
["Toxine läutern"] = {
213644,
426184,
440013,
},
["Energieexplosion"] = {
360644,
},
["Grog werfen"] = {
283138,
},
["PH - Beacons Get Full Mastery Lightbringer Benefit"] = {
214135,
},
["Herrschaft des Gesetzes"] = {
214202,
},
["Dreifaltigkeit"] = {
290793,
},
["Cosmetic Holy Cast"] = {
214252,
},
["Dejahnas Inspiration"] = {
214637,
},
["Gesegneter Verband"] = {
227820,
228760,
259484,
},
["Phyrix' Umarmung"] = {
214694,
214705,
234693,
},
["Chaosriss"] = {
354642,
354849,
},
["Schutz des Wächters"] = {
215435,
215448,
},
["Heilige Verzauberung"] = {
215598,
215601,
},
["Schild der Tugend"] = {
217824,
},
["Rache des Rechtsprechers"] = {
215661,
408394,
},
["Doppelstrahl"] = {
361890,
},
["Heilige Barriere"] = {
260585,
279035,
427468,
427474,
},
["Startgebietmarkierung (H)"] = {
216079,
},
["Kristallmacht"] = {
216252,
},
["Kreuzzug der Vergeltung"] = {
216331,
216371,
281465,
},
["Geläuterte Rune"] = {
216403,
251665,
},
["Hand des Richturteils"] = {
216444,
},
["Restlicht"] = {
216837,
},
["Heilige Pflicht"] = {
1266403,
},
["Vom Licht behütet"] = {
216857,
},
["Richturteile des Reinen"] = {
216869,
355867,
356047,
},
["Säulen des Dunklen Portals"] = {
346500,
},
["Großes Richturteil"] = {
231644,
231663,
},
["Ruf des Lichts"] = {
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
["Hellseherei"] = {
428940,
},
["Smaragdgrüner Sturmangriff"] = {
219373,
},
["Untergang!"] = {
219642,
},
["UUUUUNTERGAAAAANG!!!!!"] = {
219649,
},
["Lichtschlitzer"] = {
220283,
},
["Segen des Großverteidigers"] = {
220785,
},
["Velen hält das Herz des Lichts"] = {
221152,
},
["Streuung"] = {
286894,
289170,
},
["Wiederherstellen"] = {
1217907,
},
["Chaossaat"] = {
221317,
221326,
221336,
221337,
221382,
},
["Chaotische Energien"] = {
221460,
221464,
221465,
},
["Geläuterte Essenz"] = {
221486,
227013,
},
["Richtender Blick"] = {
221743,
221745,
221747,
},
["Das Geschenk des Propheten"] = {
222014,
222137,
233796,
},
["Ausstoßen"] = {
362316,
403309,
403371,
},
["Rachsüchtigkeit"] = {
227747,
},
["Segen"] = {
287643,
},
["Morgenlicht"] = {
431377,
431380,
431381,
431382,
431399,
431460,
431522,
431581,
},
["Machtwort: Aegis"] = {
222403,
},
["Essenzkugel"] = {
222593,
222595,
},
["Triumph des Lichts"] = {
222992,
},
["Mit Licht überladen"] = {
223166,
},
["Zuversicht verleihen"] = {
223306,
},
["Eine Sternschnuppe"] = {
223679,
223694,
},
["Eine Sternschnuppe für Dan"] = {
223690,
},
["Göttliche Bestimmung"] = {
223819,
408458,
},
["Düstermund hält das Herz des Lichts"] = {
223942,
},
["Entfesseltes Vitriol"] = {
223957,
},
["Rasches Urteil"] = {
224704,
},
["Glanz des Lichts"] = {
224874,
},
["Überwältigende Brillanz"] = {
224882,
},
["Trol'kalars Macht"] = {
224886,
},
["Wille der Legion"] = {
224944,
},
["Aegisjalmur, die Armschützer der Anbetung"] = {
225056,
},
["Marsch des Hochlords"] = {
225455,
},
["Manifestieren"] = {
1286140,
1286141,
1286219,
1286642,
},
["Verdammnis!!!"] = {
226243,
},
["Macht sammeln"] = {
227503,
227961,
227973,
227974,
227975,
227976,
229577,
},
["Massenbuße"] = {
227508,
},
["Runischer Schild"] = {
227594,
227595,
227596,
227597,
227598,
},
["Erstarkte Waffen"] = {
227616,
},
["Odyns Probe"] = {
227626,
228911,
},
["Unfehlbarer Schlag"] = {
227629,
229644,
230989,
230990,
231277,
231278,
},
["Lichtgebunden"] = {
227656,
227822,
228900,
},
["Heiliges Bollwerk"] = {
227817,
253072,
432459,
432496,
432607,
432800,
},
["Garderobenwechsel"] = {
227832,
227851,
},
["Blitzlicht"] = {
227966,
227977,
},
["Sterntaler"] = {
228001,
},
["Wächter der vergessenen Königin"] = {
228048,
228049,
},
["Beschützendes Licht"] = {
228223,
},
["Unstete Ladung"] = {
368959,
368960,
},
["Springerzug"] = {
229563,
},
["Läuferzug"] = {
229545,
},
["Pfad der Verzweiflung"] = {
229926,
},
["Hoch zu Ross"] = {
230332,
},
["Mal der Beute"] = {
1231992,
},
["Strahlende Pein"] = {
231350,
231355,
},
["Strahlendes Echo"] = {
231357,
},
["Macht des Hochlords"] = {
231372,
},
["Göttliche Vergeltung"] = {
231383,
},
["Göttlicher Blitz"] = {
231385,
},
["Züchtigender Stoß"] = {
231535,
},
["Göttliche Klinge"] = {
231547,
251605,
},
["Turm der Strahlen"] = {
231642,
},
["Strahlender Ansturm"] = {
231667,
},
["Dämonenwut"] = {
474197,
},
["Klinge des Zorns"] = {
231832,
},
["Kunst des Krieges"] = {
267344,
317912,
406064,
406086,
1299636,
},
["Phänomenale Macht"] = {
361364,
},
["Weihen"] = {
233903,
236730,
236731,
236732,
},
["Kam Xi'raff"] = {
233997,
},
["Verschonung"] = {
234193,
},
["Hungernde Flamme"] = {
234284,
},
["Erholen"] = {
234399,
},
["Heilige Kluft"] = {
234408,
},
["Rammals Hintergedanke"] = {
234711,
},
["Maraads letzter Atemzug"] = {
234862,
340459,
388018,
388019,
},
["Zorn der Schöpfer"] = {
234891,
234896,
234917,
},
["Titanisches Bollwerk"] = {
235028,
},
["Schattenhafte Energien"] = {
235091,
},
["Dispel Magic"] = {
235101,
},
["Masseninstabilität"] = {
235267,
243266,
},
["Überrest der Hoffnung"] = {
235293,
241604,
},
["Der Gefangene der Legion"] = {
235305,
247174,
},
["Steal Aegis RP Finale"] = {
235472,
},
["Titanische Ermächtigung"] = {
384999,
},
["Anmut des Schöpfers"] = {
235534,
},
["Hammer der Schöpfung"] = {
235569,
},
["Velens Blick in die Zukunft"] = {
235967,
},
["Asche zu Staub"] = {
383300,
},
["Lehren der Raumzeit"] = {
236176,
},
["Avatar von Eyir"] = {
236390,
},
["Aegis entladen"] = {
236424,
},
["Fesseln der Illidari"] = {
236559,
},
["Pfad von Eyir"] = {
236834,
236835,
236836,
237094,
},
["Weitreichender Speer"] = {
238449,
238450,
},
["Uralte Besserung"] = {
236982,
},
["Sengende Verwundung"] = {
1255335,
1257745,
},
["Lichtremanenz"] = {
237994,
238028,
},
["Lichtechos"] = {
238035,
238037,
238041,
238311,
},
["Rechtschaffenes Urteil"] = {
267611,
},
["Segen des Aschenbringers"] = {
242981,
},
["Tyrannei der Schmerzen"] = {
242094,
},
["Kosmische Welle"] = {
243241,
},
["Dissonanz"] = {
364447,
1249584,
1249585,
1295191,
},
["Fragmentexplosion"] = {
239069,
},
["Spontane Fragmentierung"] = {
239153,
239158,
241697,
},
["Alpträume bannen"] = {
239334,
},
["Lichtberührt"] = {
239408,
},
["Erlöste Essenz"] = {
239757,
},
["Ho-zen-Stabsprung"] = {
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
["Vernichtungszone der Sentinax"] = {
240865,
},
["Lichtsturz"] = {
240890,
1241291,
1241292,
1241293,
},
["Blutschlag"] = {
240939,
},
["Velens Flugkugel"] = {
241078,
},
["Läuternde Explosion"] = {
241345,
},
["Lumineszente Barriere"] = {
241374,
241379,
},
["Rekonstitutionsmatrix"] = {
241468,
241469,
},
["Traumsedierungsprotokoll"] = {
241845,
},
["Mephistroth Dissolve Out"] = {
243384,
},
["Sprengladung detonieren"] = {
241984,
},
["Fegendes Licht"] = {
242185,
250340,
},
["Schutz des Rächers"] = {
242265,
},
["Lodernde Teilung"] = {
242358,
},
["Solarinfusion"] = {
303234,
},
["Anmut der Schöpfer"] = {
242617,
},
["Ergiebige Intrigen"] = {
242623,
},
["Heiliges Leuchtfeuer"] = {
242715,
},
["Großer Schild des Rächers"] = {
242757,
},
["Geheiligtes Sperrfeuer"] = {
242785,
242786,
},
["Velens Licht"] = {
243267,
},
["Segen von Karabor"] = {
244386,
},
["Durchbohrendes Licht"] = {
244739,
254302,
278237,
},
["Leerenkern"] = {
1282247,
1282248,
1282250,
},
["Sonnenfeuersturzflug"] = {
251219,
},
["Heiliges Bombardement"] = {
245336,
},
["Naarutrauer"] = {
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
["Power Word: Radiance (Sarah's Precast Missile Test)"] = {
246097,
},
["Heiliges Sperrfeuer"] = {
246213,
},
["Urteil des Lichts"] = {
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
["Verflucht"] = {
1283470,
1283474,
},
["Holy Word: Chastise"] = {
247587,
},
["Lichtblutelixier"] = {
252258,
},
["Aura der Abrechnung"] = {
247675,
},
["Verweilender Äther"] = {
247788,
},
["Urteilsschlag"] = {
248291,
248292,
249981,
249993,
250433,
250889,
},
["Tarnung der Vindikaar"] = {
248778,
248820,
},
["Kreuzfahrerrausch"] = {
248803,
},
["Mitternacht"] = {
1242486,
1250088,
1250094,
1266382,
1266622,
},
["Heiliger Brunnen"] = {
249676,
249677,
250707,
},
["Machterfüllter Lichtschild"] = {
249715,
},
["Heilige Vergeltung"] = {
249896,
249901,
249903,
250702,
},
["Heilige Waffe"] = {
432472,
432502,
432616,
432757,
441590,
},
["Lichtgeschmiedeter Sprengsatz"] = {
250176,
},
["Refraktionshülle"] = {
252207,
252208,
},
["Kreuzfahrersprung"] = {
250434,
251484,
251485,
251691,
},
["Leerenentzug"] = {
250767,
},
["L'uras Wort"] = {
250781,
},
["Läuternde Flamme"] = {
250823,
251509,
251510,
251699,
251700,
254651,
254652,
269921,
},
["Zorn der Großlektorin"] = {
251075,
251103,
251111,
},
["Gerechter Schild"] = {
251134,
},
["Klinge des Hochexarchen"] = {
251150,
268742,
268753,
343088,
},
["Heiliger Ansturm"] = {
251522,
},
["Göttliche Faust"] = {
251532,
269919,
},
["Rechtschaffene Stärkung"] = {
251569,
441090,
441091,
},
["Gespenstischer Blitz"] = {
251601,
},
["Göttlicher Schmettersprung"] = {
251631,
},
["Uralter Segen"] = {
251728,
},
["Lichtgeschwindigkeit"] = {
252088,
},
["Stahlwaffen"] = {
252214,
},
["Strahlender Ausbruch"] = {
1223414,
1225621,
},
["Lichtaegis"] = {
252725,
},
["Lodernde Aegis"] = {
252727,
},
["Beharrlichkeit"] = {
362479,
},
["Schocklicht"] = {
252799,
252801,
},
["Lichtschein"] = {
252844,
252850,
252854,
},
["Faust des Verteidigers"] = {
252885,
},
["Im Schoß des Lichts"] = {
253070,
253073,
},
["Schlüsselstein von Tarratus"] = {
253282,
256046,
256092,
},
["Erfrischende Agonie"] = {
255981,
},
["Heilendes Wort"] = {
253512,
253517,
},
["Bwonsamdis Mantel"] = {
253544,
253548,
},
["Sengende Wut"] = {
254026,
254029,
},
["Welle der Vergeltung"] = {
254032,
254034,
254035,
254038,
284488,
},
["Schriftrolle des heiligen Ansturms"] = {
254039,
254040,
},
["Heiligen Ansturm unterbrechen"] = {
254051,
},
["Abwehrschilde"] = {
254327,
254331,
254494,
},
["Reinheit des Lichts"] = {
254332,
},
["Großer gesegneter Verband"] = {
254534,
},
["Novafehlfunktion"] = {
254719,
},
["Ansturmfehlfunktion"] = {
254725,
},
["T'paartos befreien"] = {
255085,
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
["Schmiede des Lichts"] = {
259930,
},
["Heilige Vorsehung"] = {
255651,
},
["Abrechnung des Lichts"] = {
256896,
},
["Stahlrüstung"] = {
256454,
},
["Hauende Klaue"] = {
256619,
},
["Norgannons Befehl"] = {
256836,
},
["Aimed Sjot"] = {
257311,
257312,
},
["Norgannons heilige Pein"] = {
257532,
},
["Abgehärtete Verteidigung"] = {
258387,
},
["Superheilung"] = {
258644,
},
["Essenzbruch"] = {
258860,
1245759,
},
["Sternenverfluchter Leerenschreiter"] = {
1272855,
},
["Abgründiges Leuchtfeuer"] = {
264868,
},
["Bloodbound Ledger - Missile - Left Hand - SCS"] = {
259588,
},
["Bloodbound Ledger - Missile - Right Hand - SCS"] = {
259591,
},
["Göttlicher Schlag"] = {
259777,
259778,
259782,
},
["Schimmernde Stöße"] = {
261216,
261218,
},
["Silberbolzen"] = {
261429,
},
["Versilberter Schlag"] = {
261443,
},
["Silberschrapnell"] = {
261482,
},
["Segen der Hingabe"] = {
261492,
},
["Vom Licht geblendet"] = {
262250,
},
["Geistheilung kanalisieren - Brodelnde Küste"] = {
262582,
},
["Kreuzfahrerschild"] = {
262617,
},
["Burning Adrenaline"] = {
262666,
},
["Verbesserte heilige Pein"] = {
262861,
},
["Dummy anpingen"] = {
263451,
},
["Verzweifelte Maßnahmen"] = {
300088,
458718,
},
["Azeritbestäubte Klinge"] = {
263919,
},
["Verlagern"] = {
417944,
418020,
},
["Segen von Kimbul"] = {
264189,
},
["Entfesselte Gerechtigkeit"] = {
264687,
},
["Heilungssalve des A.F.M.O.D."] = {
264754,
},
["Gebet der Loa: Barriere"] = {
287465,
},
["Segenswort: Erlösung"] = {
265202,
},
["Gebet der Loa: Regeneration"] = {
265647,
},
["Azeritenergie"] = {
265703,
298761,
299677,
300061,
302923,
},
["Galvanisieren"] = {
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
["Vergessene Signallampe"] = {
266249,
},
["Infusion: Seelenstärke"] = {
266490,
},
["Infusion: Weisheit"] = {
266496,
},
["Licht des Beschützers"] = {
267461,
},
["Segen der Natur"] = {
267530,
},
["Göttliche Rache"] = {
267620,
267621,
267975,
},
["Wundenbinder"] = {
269085,
},
["Konzentrierte Heilung"] = {
272260,
},
["Retter"] = {
269108,
441149,
},
["Kräftigende Kühle"] = {
272276,
272428,
272436,
},
["Gesegnete Omen"] = {
271843,
280052,
},
["Azeritunterdrückung"] = {
268345,
},
["NOT USED"] = {
423037,
},
["Spiritueller Hammer"] = {
268825,
},
["Verderbtes läutern"] = {
269418,
},
["Blasentotem"] = {
270195,
},
["Lichtkristall"] = {
270387,
270390,
297224,
},
["Azeritstrom"] = {
270513,
},
["Azeritbeschuss"] = {
270515,
271707,
271933,
271934,
},
["Widder der Dunkelschmiede beschwören"] = {
270562,
},
["Widder der Dämmerschmiede beschwören"] = {
270564,
},
["Leuchtende Barriere"] = {
271466,
},
["Elementarschmettern"] = {
271713,
},
["Instabiler Ausstoß"] = {
271715,
271716,
},
["Anhaltendes Licht"] = {
272072,
},
["Existenzfragment"] = {
272467,
272480,
272487,
},
["Moment der Rast"] = {
272776,
},
["Durchdringendes Leuchten"] = {
272782,
272783,
},
["Macht des Rächers"] = {
272903,
272904,
},
["Bollwerk des Lichts"] = {
272979,
},
["Atem des Märtyrers"] = {
273035,
},
["Gesegneter Sprung"] = {
273173,
},
["Gesegnete Weihe"] = {
273178,
},
["Gesegnetes Spalten"] = {
273181,
273182,
},
["Wohl und Wehe"] = {
273308,
390787,
},
["Wohl"] = {
273310,
},
["Wehe"] = {
273312,
},
["Ausmerzung"] = {
273476,
273481,
344067,
383346,
},
["Moment des Mitgefühls"] = {
387786,
},
["Unerschrockene Göttlichkeit"] = {
273555,
},
["Heilige Feuersalve"] = {
273616,
},
["Flammeneruption"] = {
1251724,
},
["Energiefragment"] = {
274153,
278894,
},
["Tapferer Beschützer"] = {
274388,
274391,
274395,
},
["Göttliche Offenbarungen"] = {
275466,
275468,
275469,
387808,
387810,
387812,
},
["Inneres Licht"] = {
275481,
275483,
355897,
386553,
386556,
386568,
451894,
},
["Energiematrix wiederherstellen"] = {
275492,
},
["Tiefe der Schatten"] = {
275542,
},
["Sicherungssysteme neustarten"] = {
275913,
},
["Neuerschaffungsantrieb wiederherstellen"] = {
275914,
},
["Templar's Verdict - DO NOT USE"] = {
276033,
},
["Lichtsturm"] = {
276050,
276060,
},
["Verjüngende Gezeiten"] = {
276146,
},
["Strahlende Nova"] = {
277195,
430218,
430224,
},
["Bebender Stampfer"] = {
365961,
},
["Strahlende Inkandeszenz"] = {
278138,
278142,
278145,
278147,
},
["Gerechtfertigte Verteidigung"] = {
278573,
278574,
278642,
},
["Göttliches Recht"] = {
278519,
278523,
},
["Segen der Ewigkeit"] = {
278285,
},
["Deadliest Cache: Summon Sinker"] = {
278522,
},
["Gnade des Justiziars"] = {
278784,
278785,
},
["Anbrechender Morgen"] = {
279406,
387879,
},
["Segelnder Schild"] = {
278951,
278954,
},
["Inspirierender Tatendrang"] = {
279387,
279397,
393019,
393020,
},
["Unnachgiebiger Inquisitor"] = {
279201,
279204,
337315,
383388,
383389,
},
["Verächtliche Predigt"] = {
278904,
313267,
},
["Ausdauerndes Leuchten"] = {
279245,
},
["Blut gurgeln"] = {
278783,
},
["[DNT] Kill Credit"] = {
1225566,
},
["Verwirrende Fratze"] = {
279462,
},
["Prometheusstrahl"] = {
279870,
279871,
279932,
},
["Lichtschauer"] = {
279872,
279873,
279874,
},
["Edles Ross"] = {
280017,
280189,
280191,
280192,
},
["Ruhmreicher Moment"] = {
327193,
393899,
},
["Echo der Zeit"] = {
280057,
281224,
281225,
281629,
},
["Eiserner Stern der Kor'kron"] = {
280075,
},
["Heilige Welle"] = {
280462,
},
["Vision der Zeit"] = {
280641,
},
["Azeritsprengladung"] = {
283371,
},
["Avatar des Lichts"] = {
282078,
282091,
},
["Hammer der Rache"] = {
282096,
282127,
282132,
},
["Ausdauernde Rache"] = {
282112,
},
["Ausgebrannt"] = {
369571,
369576,
},
["Mirjams mystisches Elixier"] = {
282368,
},
["CK Test Heartbeat Buff"] = {
282510,
},
["Stärke des Grufthauchs"] = {
283140,
},
["Heilige Klinge"] = {
283572,
283573,
383342,
},
["Göttliche Entladung"] = {
283626,
},
["Blendender Glaube"] = {
283650,
283651,
},
["Siegel der Reinheit"] = {
283686,
},
["Richturteil: Rechtschaffenheit"] = {
283933,
},
["Segen der Keuschheit"] = {
283934,
283936,
},
["Schutzsegen"] = {
283940,
},
["Siegel entfesseln"] = {
283955,
},
["Siegel der Vergeltung"] = {
284469,
348506,
348507,
},
["Richturteil: Abrechnung"] = {
284474,
},
["Aura of Krag'wa"] = {
284647,
},
["Siegel der Läuterung"] = {
284662,
284676,
290448,
290450,
},
["Strahlende Aura"] = {
447250,
},
["Den Weg erleuchten"] = {
452895,
452903,
452905,
},
["Vitalität wiederherstellen"] = {
285966,
},
["Erlass des Lichts"] = {
286232,
},
["Himmlische Macht"] = {
286393,
326733,
},
["Wut des Lichts"] = {
286447,
286740,
415732,
},
["Resonanter Impuls"] = {
286840,
},
["Resonanzschlag"] = {
286842,
286843,
1237117,
1237125,
},
["Resonanzfokus"] = {
286844,
286848,
1237122,
1237123,
},
["Resonanzkaskade"] = {
286862,
368742,
368751,
},
["Resonanzschild"] = {
286900,
},
["Resonanzrückstoß"] = {
286901,
},
["Flüchtige Verlangsamung"] = {
286911,
},
["Frostriss"] = {
287084,
},
["Lichtschimmer"] = {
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
["Unausweichliches Ende"] = {
1261409,
},
["Versprechen der Rettung"] = {
287337,
287340,
},
["Plötzliche Offenbarung"] = {
287356,
287360,
},
["Himmlische Erneuerung"] = {
287419,
},
["Umhüllender Schutz"] = {
287566,
},
["Chaossplitter"] = {
387387,
},
["Himmlischer Schutz"] = {
287730,
287731,
387791,
387792,
},
["Antiker Ankhtalisman"] = {
287775,
},
["Ultimative Vergeltung"] = {
355718,
355772,
},
["Chaosmeteor"] = {
288081,
288082,
},
["Gletschersplitter"] = {
288324,
},
["Shadow Resistance Aura"] = {
288477,
},
["Lichtbeschuss"] = {
455906,
1271229,
1271233,
1271234,
},
["Aura des Schattenwiderstands"] = {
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
["Lichtneutralisierung"] = {
290107,
},
["Geläuterter Kern"] = {
361489,
},
["Hand des Beschützers"] = {
290492,
315924,
},
["Terrorhorn des Kreuzfahrers"] = {
290608,
},
["Erlöst"] = {
290792,
},
["Erhellen"] = {
431423,
},
["Führung der Vorfahren"] = {
305140,
},
["Umarmung von Akunda"] = {
292474,
},
["Reinigungsmittel"] = {
292507,
},
["Nullifikationsfeld"] = {
292693,
292695,
292719,
303141,
304374,
},
["Energiesperrfeuer"] = {
368076,
368077,
},
["Invokation der Lebensbinderin"] = {
293032,
299943,
299944,
},
["Verstärkungsfeld"] = {
293874,
293886,
},
["Desynchronisieren"] = {
362313,
},
["Berührung des Ewigwährenden"] = {
295047,
},
["Phantasmawolke"] = {
295085,
},
["Überwältigendes Sperrfeuer"] = {
295144,
295159,
},
["Unsterblicher Pakt"] = {
295199,
},
["Reinigungsprotokoll"] = {
349954,
},
["Aura der Gnade"] = {
295655,
},
["Azeritsprengstoff"] = {
295867,
},
["Echo von Azeroth"] = {
295980,
},
["Erobererblitz"] = {
296033,
},
["Archon der Gerechtigkeit"] = {
296034,
},
["Ausrüstung herbeirufen"] = {
296035,
},
["Bezwingender Feger"] = {
296040,
},
["Fundament der Gerechtigkeit"] = {
296053,
},
["Schwingen der Gerechtigkeit"] = {
296079,
},
["Erneuernder Feger"] = {
296082,
},
["Resonanz: Beharrlichkeit des Judikars"] = {
296092,
},
["Resonanz: Umhüllung des Judikars"] = {
296127,
},
["Ausdauernder Feger"] = {
296129,
},
["Resonanz: Meisterschaft des Judikars"] = {
296132,
},
["Erdrückende Schwingen"] = {
296133,
},
["Rachsüchtiger Speer"] = {
296151,
},
["Resonanz: Wille der Imperatorin"] = {
296152,
},
["Flinker Speer"] = {
296156,
},
["Aufladender Speer"] = {
296157,
},
["Resonanz: Bosheit der Imperatorin"] = {
296160,
},
["Heilender Speer"] = {
296161,
},
["Seelenspeer"] = {
296170,
},
["Ausweichender Ansturm"] = {
296179,
},
["Schimmernder Ansturm"] = {
296181,
},
["Resonanz: Pfad des Eroberers"] = {
296183,
},
["Austeilender Ansturm"] = {
296185,
},
["Wildheit des Exekutors"] = {
296186,
},
["Resonanz: Vielseitigkeit des Archons"] = {
296277,
},
["Ewiger Archon"] = {
296280,
},
["Flammender Archon"] = {
296282,
},
["Langlebiger Archon"] = {
296284,
},
["Rasender Archon"] = {
296288,
},
["Resonanz: Flug des Archons"] = {
296290,
},
["Umarmung der Gerechtigkeit"] = {
296291,
},
["Resonanz: Zerschmetternder Schritt"] = {
296683,
},
["Feuriges Richturteil"] = {
296684,
},
["Heilige Feuersbrunst"] = {
296702,
},
["Wachst über Euch hinaus"] = {
296755,
},
["Zorn des Sonnenkönigs"] = {
296778,
321866,
},
["Behandeln"] = {
354278,
},
["Anlocken"] = {
299094,
302141,
303797,
303799,
342187,
343423,
1261697,
1261702,
},
["Ausstoß"] = {
362173,
},
["Aura der Sonne"] = {
302721,
317445,
},
["Gazlowe Spezial"] = {
303153,
},
["Azerothmini - Eichhörnchenverwandlung"] = {
303154,
},
["Mecherschaffer"] = {
303155,
},
["Segen der Tiefen"] = {
303187,
303189,
},
["Läuternde Vernichtung"] = {
303760,
},
["Azerothmini - Wissenschaft (Verwandlung)"] = {
304002,
},
["Verstandsfragment"] = {
304549,
304551,
304552,
},
["Göttlicher Glockenschlag"] = {
314594,
375576,
1248652,
1248655,
},
["Worte unbegreiflicher Herrlichkeit"] = {
305004,
},
["Unbegreifliche Herrlichkeit"] = {
305005,
},
["Wachsame Lichtfliege"] = {
305050,
305051,
},
["Gefangeneneintracht"] = {
305295,
},
["Geschenk der Leere"] = {
1272847,
},
["9.0 Hearthstone Test"] = {
307397,
},
["Härten"] = {
1268828,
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
["Instabile Eruption"] = {
359689,
360730,
360734,
360737,
367109,
},
["Aufgestiegene Lebenskraft"] = {
383892,
},
["Leerengriff"] = {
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
["Ring der Läuterung"] = {
311226,
},
["Wechselhafte Absichten"] = {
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
["Verurteilen"] = {
1290151,
1290155,
1290156,
1290157,
},
["Fürbitte"] = {
390947,
391054,
428227,
461622,
1270818,
},
["Blick des Inquisitors"] = {
386401,
386402,
386448,
},
["Animaschuppen"] = {
312586,
},
["Unerschütterliche Anima"] = {
312695,
312709,
},
["Befreiung"] = {
1242230,
},
["Abomination - Visual - Extra - Maps"] = {
313127,
},
["Unbeugsamer Schild"] = {
313440,
},
["Todesgesteuerte Animabombe"] = {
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
["Mächtiger Klöppel"] = {
314590,
},
["Konzentriertes Sonnenlicht"] = {
314709,
314711,
314718,
},
["Abomination - Visual - Prop - Weapon Pack"] = {
315177,
},
["Krone der Ernter"] = {
332853,
},
["Emeni"] = {
315680,
},
["Daelos"] = {
315794,
},
["Heiliges Relikt"] = {
315879,
317829,
1245872,
},
["Quelle des Lebens"] = {
316773,
316774,
356794,
},
["'Gottesschild' erlernen"] = {
317130,
},
["'Auferstehung' erlernen"] = {
317429,
},
["Strahlende Klinge"] = {
317857,
317862,
317863,
},
["Doktrin der Verschmähten"] = {
317936,
331213,
},
["Anima speien"] = {
318181,
},
["Ereignishorizont"] = {
362206,
363735,
1233968,
},
["Heiliger Ausbruch"] = {
318201,
318208,
1246213,
},
["Essenzabsorption"] = {
319688,
},
["Schattenbeute"] = {
321179,
},
["Zenturio heilen"] = {
321025,
},
["Sengendes Leuchten"] = {
321156,
},
["Freezing Trap Override (DNT)"] = {
321163,
},
["Tod und Wahnsinn"] = {
322098,
390628,
},
["Zornschwinge"] = {
324919,
},
["Reinigendes Speien"] = {
321703,
321705,
339389,
339390,
},
["Wirbelnde Anima"] = {
321777,
},
["Liebkosung des Lichts"] = {
322103,
},
["Göttliches Erwachen"] = {
321958,
},
["Balliste laden"] = {
1254325,
},
["[DNT] Mograine: Barrier"] = {
321984,
},
["Versprechen des Lichts"] = {
322115,
},
["Heiliges Versengen"] = {
323018,
},
["Die Jagd"] = {
1246167,
1246168,
1246169,
},
["Flüchtiges Antlitz"] = {
323741,
},
["Glänzendes Strahlen"] = {
324086,
325742,
},
["Vom Licht verbrannt"] = {
324834,
},
["Erschöpfte Essenz"] = {
372427,
372428,
},
["Animadetonation"] = {
349999,
},
["Geladene Runenklinge"] = {
352725,
},
["Kosmischer Kollaps"] = {
1234265,
1234269,
},
["Frömmigkeit"] = {
443126,
1246802,
},
["Heiliger Speer"] = {
326686,
},
["Glorreiches Gebet"] = {
327562,
},
["Segen des Sommers"] = {
328123,
388007,
388009,
448227,
},
["Futter für die Flamme"] = {
342357,
},
["Hammer des Bezwingers"] = {
375884,
},
["Segen des Winters"] = {
432602,
},
["Segen des Frühlings"] = {
388013,
},
["Große Besserung"] = {
328295,
},
["Großes Segenswort: Refugium"] = {
328492,
328493,
},
["Göttlicher Aufstieg"] = {
328530,
329541,
},
["Fragment des Strahlens"] = {
328735,
328737,
},
["Große blaue Faust"] = {
339391,
339392,
},
["Leuchtende Explosion"] = {
331812,
},
["Göttlicher Ansturm"] = {
331813,
331814,
331817,
},
["Strahlende Explosion"] = {
331845,
},
["Kaltherzfeder"] = {
333107,
},
["Hoffnungsbrecher"] = {
357727,
},
["Amulett der Zwietracht"] = {
338129,
},
["Staubschlag"] = {
359902,
359904,
},
["Blitzkonzentration"] = {
336267,
373475,
},
["Pulsierender Lichtschild"] = {
336850,
},
["Kristalline Reflexion"] = {
336509,
},
["Blendende Falle"] = {
336991,
},
["Einhüllende Resonanz"] = {
337082,
},
["Eurydeas Amulett"] = {
337143,
},
["Klagelied von Orophea"] = {
337485,
},
["Schwung des Frontkämpfers"] = {
403081,
},
["Anmutige Bewegung"] = {
343988,
},
["Großzügige Seele"] = {
337716,
373453,
},
["Geladener Ausstoß"] = {
359313,
},
["Inspiration des Lichts"] = {
337749,
},
["Lichtsplitterexplosion"] = {
337768,
},
["Schmerztransformation"] = {
337787,
372994,
},
["Verherrlichung"] = {
373042,
},
["Herrschaft der Uralten Könige"] = {
337852,
},
["Schnelle Buße"] = {
372997,
},
["Fokussierte Besserung"] = {
372354,
},
["Resonierende Worte"] = {
337948,
372309,
372313,
},
["Heilige Ansprache"] = {
372345,
},
["Symbiotische Beziehung"] = {
474754,
},
["Abschirmende Worte"] = {
338788,
358829,
},
["Teufelsfeuertempo"] = {
338804,
389847,
},
["Goldener Pfad"] = {
339119,
377129,
},
["Entblößte Wunde"] = {
339229,
},
["Gezackte Gleve"] = {
390155,
},
["Abomination - Visual - Prop - Engineer Pack"] = {
339233,
},
["Abomination - Visual - Prop - Wing Pack"] = {
339236,
},
["Widerhallende Freiheit"] = {
339321,
394454,
},
["Widerhallender Schutz"] = {
339324,
387804,
},
["Nachstrom der Wahrheit"] = {
339376,
383351,
403695,
},
["Tugendhafter Befehl"] = {
339664,
339669,
383305,
383307,
},
["Entflammter Geist"] = {
341741,
},
["Dämonenmaulkorb"] = {
1266616,
},
["Prächtiges Licht"] = {
339744,
392903,
},
["Ungezügelte Hingabe"] = {
339990,
},
["Rachsüchtiger Schock"] = {
340007,
},
["Königlicher Erlass"] = {
340147,
},
["Geblendete Fixierung"] = {
340032,
},
["Goldene Habsucht"] = {
340331,
340422,
340423,
},
["Glänzende Raserei"] = {
340333,
},
["Seelenfresser"] = {
1247534,
},
["Kraftvolles Brüllen"] = {
340816,
},
["Totale Finsternis"] = {
1255743,
1260261,
1260599,
1260778,
1261871,
1270125,
1285562,
1285563,
},
["Moment der Brillanz"] = {
341296,
},
["Bedächtiges Nachsinnen"] = {
343290,
},
["Abomination - Visual - Prop - Operational Instructions"] = {
342422,
},
["Abomination - Visual - Prop - Flower Crown"] = {
342431,
},
["Verbleibendes Sonnenpartikel"] = {
342434,
},
["Umarmung der Sonne"] = {
342435,
344412,
},
["Abomination - Visual - Prop - Red Eye Lens"] = {
342479,
},
["Stygische Dämpfung"] = {
342485,
},
["Glevenorkan"] = {
342817,
342857,
},
["Stränge der Reinheit"] = {
342996,
},
["Göttlicher Sturmangriff"] = {
343071,
},
["Siegel des Kreuzfahrers"] = {
343115,
385723,
416771,
},
["Richturteil der Rechtschaffenheit"] = {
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
["Erholsame Resonanz"] = {
343580,
},
["Letzte Abrechnung"] = {
343721,
343723,
},
["Machtvolle Schnellklinge"] = {
344130,
},
["Dankbarer Segen"] = {
345155,
},
["Sicherheitsvorkehrungen"] = {
363164,
},
["Titanische Einsicht"] = {
346427,
},
["Rachsüchtige Seele"] = {
346460,
},
["Sterilisierungszyklus"] = {
366827,
},
["Sterilisierendes Feld"] = {
346828,
},
["Läuterung durch Feuer"] = {
346959,
346960,
},
["Läuterndes Feld"] = {
346961,
},
["Monstrosität - Mama Tomalin"] = {
347169,
},
["Wespagantua"] = {
347491,
},
["Schutz des Hüters"] = {
347958,
},
["Gesangbuch des Pfades"] = {
348140,
348141,
},
["Heilige Glocke des Ausbilders"] = {
348139,
},
["Umgehungscode: Lys"] = {
348447,
},
["Bogenstrahlen"] = {
349101,
},
["Animablüte"] = {
350417,
350430,
350432,
350434,
},
["Geißelungsprotokoll"] = {
349933,
},
["Trotzige Seele"] = {
350011,
},
["Ätzende Anima"] = {
350045,
},
["Seele eines Archons"] = {
350119,
},
["Letzte Stunde"] = {
1253805,
},
["Balsam für die Seele"] = {
350910,
},
["Belüftende Erschütterung"] = {
351070,
},
["Speer des wahrhaftigen Herzens"] = {
351188,
358878,
},
["Zenturioschuss"] = {
351494,
351508,
},
["Animaweitschuss"] = {
351553,
351622,
},
["Animabombardement"] = {
351609,
},
["Heal Self Max (DNT)"] = {
351705,
430004,
},
["Geschwader der Kyrianer"] = {
352111,
},
["Tapferkeitsblitz"] = {
352347,
},
["Unerklärliche Macht"] = {
352601,
352603,
352604,
352605,
352606,
},
["Spähdrohnenfeuer"] = {
365307,
},
["Schleiergefangen"] = {
352829,
},
["Devotion Aura"] = {
353101,
},
["Läuternder Ausbruch"] = {
353312,
1253638,
},
["Gesegneter Blitz"] = {
372847,
},
["Endlose Pflicht"] = {
356511,
356526,
356535,
359045,
},
["Annhyldes Aegis"] = {
355316,
},
["Essenzriss"] = {
366326,
366329,
},
["Runische Rückkopplung"] = {
356796,
},
["Strahlende Glut"] = {
1258426,
},
["Windschleier"] = {
355634,
},
["Inneres Licht und innerer Schatten"] = {
356085,
},
["Verschmolzener Zorn"] = {
356385,
},
["Sternenstoß"] = {
1254384,
},
["Heiliger Lichtläufer"] = {
356802,
},
["Relikt abgeben"] = {
1245757,
},
["Isolierte Beute"] = {
357305,
357323,
},
["Selbsteinbalsamierset"] = {
357556,
},
["Bürde der Göttlichkeit"] = {
357589,
},
["Blasphemie"] = {
357728,
357729,
357730,
357731,
361989,
361990,
361999,
366933,
},
["Defensives Feld"] = {
357738,
},
["Worte der Reinheit"] = {
357836,
},
["Diamantalembik"] = {
357853,
357855,
},
["Podest des blanken Hochmuts"] = {
357889,
357892,
359119,
},
["In der Gegenwart des Hochmuts"] = {
357895,
},
["Progenitorschmiede"] = {
362388,
362389,
364125,
},
["Verwünschung des Gladiators"] = {
363715,
},
["Explodierendes Licht"] = {
450923,
450926,
450928,
},
["Tapfere Lanzen"] = {
358530,
358799,
},
["Rückgewinnungsform"] = {
368835,
},
["Fokussierte Desintegration"] = {
359265,
359269,
},
["Rekonstitutionsblitz"] = {
359334,
},
["Dekonstruktionsstern"] = {
359337,
},
["Dekonstruktion"] = {
359338,
},
["Negationsschutz"] = {
359374,
359375,
359414,
},
["Negationszone"] = {
359410,
},
["Phasenreichweite"] = {
359459,
},
["Aufkommende Dispersion"] = {
359474,
},
["Deresolution"] = {
359608,
},
["Dispersionssperrfeuer"] = {
359653,
359684,
},
["Aegis der Sturmfresserin"] = {
359655,
},
["Vernichtungswelle"] = {
359698,
359704,
},
["Lichtsplitterstrahl"] = {
359720,
361309,
361312,
364231,
373760,
},
["Kraterexplosion"] = {
359734,
},
["Divergente Energie"] = {
359752,
359940,
},
["Kbatos Schlag"] = {
359764,
359765,
},
["Ephemerastaub"] = {
359778,
360106,
},
["Progenitorgewächs"] = {
362574,
},
["Doppelstrahlentzünden"] = {
359946,
},
["Protoformkaskade"] = {
363018,
},
["Kosmisches Protogewebe"] = {
361394,
},
["Ephemerer Bereich"] = {
360025,
},
["Explosives Wachstum"] = {
364347,
},
["Kraftschmettern"] = {
366288,
366289,
},
["Magisch regulierte Detonation"] = {
360075,
},
["Ephemerer Riss"] = {
360114,
361002,
367838,
},
["Zurückgewinnen"] = {
362052,
},
["Instabiles Partikel"] = {
360159,
364485,
},
["Dichteumkehr"] = {
360160,
360169,
360170,
},
["Geteilte Resolution"] = {
360162,
360257,
},
["Kosmische Überladung"] = {
360185,
},
["Spitze der Schöpfung"] = {
360202,
},
["Gestalt auflösen"] = {
360993,
361026,
362890,
362900,
},
["Kosmischer Blitz"] = {
360228,
366387,
366685,
1228167,
1281764,
},
["Kollabierte Gestalt"] = {
360240,
},
["Konfluxpylon"] = {
360264,
},
["Automaüberladung"] = {
360280,
},
["Kanalisierte Auslöschung"] = {
360273,
},
["Unterdrückungsdrohne"] = {
360320,
},
["Kosmische Eruption"] = {
360335,
365882,
},
["Energiekonversion"] = {
360355,
360357,
360361,
360362,
},
["Pneumatischer Einschlag"] = {
360414,
},
["Prägen"] = {
361587,
},
["Kosmische Verzehrung"] = {
360721,
},
["Kosmische Instabilität"] = {
365383,
},
["Gebrochene Explosion"] = {
366692,
366693,
},
["Welle der Desintegration"] = {
360999,
361001,
},
["Ephemerafreisetzung"] = {
361004,
},
["Ermächtigter Konfluxpylon"] = {
361101,
361109,
361121,
},
["Kontrollierte Katastrophe"] = {
361201,
},
["Festsetzende Salve"] = {
365894,
},
["Funken der Macht"] = {
361293,
361295,
},
["Zerstörungskerne"] = {
361341,
},
["Auslöschungsbogen"] = {
361367,
},
["Feld des kollabierenden Quasars"] = {
361462,
},
["Beißende Spucke"] = {
361556,
362851,
},
["Kosmischer Kern"] = {
366614,
},
["Ephemeraausbruch"] = {
361588,
},
["Ephemere Eruption"] = {
361597,
},
["Seismische Ladung"] = {
368670,
368746,
},
["Entzogene Barriere"] = {
363779,
},
["Erdbrechergeschosse"] = {
361677,
369648,
369649,
},
["Blitz der Inspiration"] = {
361761,
361964,
},
["Kosmischer Ausstoß"] = {
361833,
361835,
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
368097,
370159,
},
["Stechender Schutz"] = {
361868,
361896,
},
["Vierfingerstrahl"] = {
361885,
361894,
},
["Ephemere Ladung"] = {
362051,
},
["Erfüllte Schläge"] = {
361966,
},
["Entfesselte Erfüllung"] = {
361967,
},
["Hymne der Ewigen"] = {
365382,
},
["Erdspaltergeschosse"] = {
362048,
369652,
369653,
369654,
369655,
369656,
369657,
},
["Explosives Wissen"] = {
362084,
},
["Kosmische Unregelmäßigkeit"] = {
362088,
},
["Cosmic Energy Pool R8 (DNT)"] = {
362110,
},
["Add Aura Stacks - Progenitor Power +3 (TAP LIST) [DNT]"] = {
362112,
},
["Supererhitzte Ephemera"] = {
362114,
365994,
},
["Ephemere Fragmente"] = {
362116,
362117,
},
["Verderbte Stöße"] = {
362171,
},
["Verderbte Wunde"] = {
362172,
},
["Machtfusion"] = {
362204,
},
["Die Singularität"] = {
362207,
362213,
363773,
365667,
},
["Quasarstrahlung"] = {
362271,
362272,
362273,
362274,
},
["Himmlischer Kollaps"] = {
362275,
},
["Geofusionierter Ausstoß"] = {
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
["Ewige Strahlung"] = {
362382,
362384,
364701,
},
["Kosmos manifestieren"] = {
362390,
},
["Kollabierte Barriere"] = {
362432,
},
["Federfeuer"] = {
362562,
362594,
},
["Add Aura Stacks - Progenitor Power +8 (TAP LIST) [DNT]"] = {
362688,
},
["Add Aura Stacks - Progenitor Power +5 (TAP LIST) [DNT]"] = {
362689,
},
["Entschlossenheit des Gladiators"] = {
362699,
},
["Kosmische Strahlung"] = {
362797,
362798,
364977,
1228368,
1232895,
1237775,
1239403,
},
["Poco-Präzisionsschuss"] = {
362812,
363387,
},
["Poco-Bumm!"] = {
363684,
},
["Gewaltiger Knall"] = {
362836,
363527,
363531,
363533,
},
["Dornenstachel"] = {
1247685,
},
["Zerschmettern des Unendlichen"] = {
362985,
362992,
},
["Summon Orb [DNT]"] = {
362997,
},
["Ephemerer Eifer"] = {
363100,
363111,
},
["Add Aura Stacks - Progenitor Power +1 (TAP LIST) [DNT]"] = {
363087,
},
["Kosmische Verschiebung"] = {
363088,
369005,
},
["Himmlischer Terminator"] = {
363108,
363109,
363110,
},
["Supernova der Genesis"] = {
363114,
},
["Instabiles Materiefeld"] = {
363115,
365563,
371168,
},
["Urzeitlicher Ausstoß"] = {
363118,
},
["Ewigkeitsantrieb"] = {
368146,
},
["Automatische Wiederherstellung"] = {
363429,
},
["Genesisringe"] = {
363413,
364604,
},
["Fraktalhülle"] = {
363414,
},
["Fraktalenergie"] = {
363416,
},
["Ephemerastrahl"] = {
363514,
363515,
},
["Resonator des Gladiators"] = {
363491,
},
["Winkel des Architekten"] = {
363789,
363793,
},
["Instabile Materie"] = {
363518,
366607,
},
["Verschlingende Verwünschung des Gladiators"] = {
363581,
367746,
},
["Protoformstrahlen"] = {
363538,
},
["Ermächtigtes Bollwerk"] = {
411378,
},
["Lichtgeschmiedeten Ruinprescher beschwören"] = {
363613,
},
["Die Dämmerung wird kommen"] = {
364306,
364851,
},
["Glorreiche Vorsehung"] = {
364305,
},
["Dekonstruktionsenergie"] = {
363676,
363795,
},
["Dekonstruktionsschlag"] = {
363681,
},
["Göttliches Gespräch"] = {
363727,
},
["Schneidender Strahl"] = {
363780,
},
["Blutende Seele"] = {
363831,
},
["Manifestation des Zwielichts"] = {
363943,
},
["Terraforming"] = {
363967,
363974,
363980,
364051,
},
["Terraformingblitz"] = {
363975,
363979,
364050,
},
["Gesegnete Seele"] = {
363995,
},
["Degenerieren"] = {
364073,
364092,
},
["Vorteil entziehen"] = {
364355,
},
["Kosmischer Knall"] = {
364467,
},
["Degenerationsstrahl"] = {
364096,
},
["Sphäre zerschmettern"] = {
364111,
364114,
},
["Partikel katalysieren"] = {
364191,
},
["Ewiges Grab"] = {
364244,
364245,
},
["Neugeschmiedete Natur"] = {
364291,
364313,
},
["Bevorstehender Ruin"] = {
364348,
387158,
},
["Ritual des Ruins"] = {
364349,
387156,
387157,
},
["Antimateriekernschmelze"] = {
364432,
},
["Pocopocresonanz"] = {
365159,
},
["Gebrochener Kern"] = {
364845,
},
["Umbralmacht"] = {
364920,
365097,
},
["Dekonstruktor"] = {
364971,
},
["Partikel abfeuern"] = {
364997,
364998,
},
["Kosmischer Funke"] = {
365011,
},
["Wort der Herrschaft: Schild"] = {
365013,
},
["Tückischer Stern"] = {
365021,
365024,
365030,
365112,
},
["Ephemeres Partikel"] = {
365117,
},
["Ephemeres Wesen"] = {
365119,
},
["Kosmisches Schmettern"] = {
365168,
365251,
},
["Besudelte Barriere"] = {
365173,
365293,
},
["Schützende Schläge"] = {
365175,
},
["Inversionsprisma"] = {
365202,
},
["Spähautoma erschaffen"] = {
365257,
366026,
368868,
},
["Erdrückendes Prisma"] = {
365297,
},
["Eliminieren"] = {
365298,
},
["Phasenwunde"] = {
367176,
},
["Kosmisches Raubtier"] = {
365334,
},
["Nebulawolke"] = {
365381,
},
["Fluktuierende Instabilität"] = {
365384,
},
["Moorodem"] = {
365399,
},
["Ephemerer Ausstoß"] = {
365421,
},
["Deflektialisch"] = {
367265,
},
["Absorbialisch"] = {
367264,
},
["Reflektialisch"] = {
366056,
367268,
},
["Fortialisch"] = {
366130,
},
["Mortisregen"] = {
365557,
365558,
365698,
},
["Reliktkollaps"] = {
365608,
365613,
365622,
365801,
},
["Kosmisches Sengen"] = {
365645,
},
["Entweihtes Schmettern"] = {
365686,
},
["Reflexionsbollwerk"] = {
365719,
},
["Uralter Ausstoß"] = {
365752,
},
["Konstrukte beschwören"] = {
365771,
},
["Ermächtigter Hoffnungsbrecher"] = {
365805,
},
["Fragment der Hoffnung"] = {
365827,
365828,
365829,
365990,
},
["Rückgewinnung"] = {
415388,
},
["Waffen produzieren"] = {
365851,
365858,
},
["Bestäubungsprotokoll"] = {
365859,
365860,
},
["Explosive Waffen"] = {
365866,
},
["Verworfene Schöpfungen"] = {
365880,
},
["Photonenausstoß"] = {
365886,
365887,
},
["Realität formen"] = {
365921,
365924,
},
["Kollabierende Realität"] = {
365942,
365948,
365949,
365952,
365953,
365954,
},
["Ephemerer Ausbruch"] = {
365975,
365976,
366639,
367100,
367119,
},
["Ephemerer Regen"] = {
366013,
},
["Ephemere Maschine"] = {
366366,
},
["Retter des Mausoleums"] = {
366071,
366072,
366088,
},
["Verschlüsselte Chiffre Vy"] = {
366060,
},
["Verschlüsselte Chiffre Wo"] = {
366063,
},
["Verschlüsselte Chiffre Urh"] = {
366064,
},
["Entschlüsselt"] = {
366122,
},
["Toxialische Strahlung"] = {
366184,
},
["Herold des Kosmos"] = {
366195,
366311,
},
["Kosmisches Bombardement"] = {
366203,
366206,
},
["Gravitonformation"] = {
366217,
},
["Unersättliches Schmettern"] = {
366227,
366228,
},
["Essenzfessel"] = {
366307,
366310,
},
["Geborstener Kern"] = {
366342,
},
["Stellarschleier"] = {
366379,
},
["Gezielte Explosion"] = {
366391,
366392,
},
["Sengende Ablation"] = {
366393,
},
["Zerstörtes Andenken"] = {
366400,
},
["Fusionsstrahl"] = {
366409,
},
["Ephemere Effusion"] = {
366438,
366466,
366467,
366469,
366470,
366471,
366472,
},
["Uralte Nova"] = {
366858,
366859,
},
["Strahlendes Plasma"] = {
366606,
368075,
},
["Raumkollaps"] = {
366716,
},
["Übersprungsausstoß"] = {
366731,
},
["Radioaktiver Kern"] = {
366943,
},
["Zunehmender Hunger"] = {
367110,
},
["Instabile Ephemera"] = {
367220,
},
["Lähmende Ephemera"] = {
367275,
},
["Schwächende Ephemera"] = {
367278,
},
["Kosmische Implosion"] = {
367298,
},
["Einfallsreichtum des Architekten"] = {
368976,
},
["Schimmerndes Bombardement"] = {
367314,
},
["Taschenprotoschmiede"] = {
368710,
},
["Staubwelle"] = {
367486,
},
["Rekonstitutionsstoß"] = {
367549,
},
["Ermächtigter tückischer Stern"] = {
367621,
367631,
367632,
367634,
369353,
},
["Kosmischer Flügelschlag"] = {
367760,
},
["Ranseur erheben"] = {
367787,
},
["Pulsierender Kluftsplitter"] = {
368747,
},
["Intensitätskern des Rückgewinners"] = {
367836,
368932,
},
["Grimmige Finsternis"] = {
369318,
},
["Hoffnung des Löwen"] = {
368689,
},
["Verdrehtes Richturteil"] = {
369165,
},
["Zerschlagende Resonanz"] = {
368025,
},
["Treibendes Feld"] = {
368078,
},
["Beschleunigendes Feld"] = {
368079,
},
["Dunkler Quasar"] = {
1279420,
1279436,
1281484,
1282469,
1282470,
1285559,
1285560,
1285561,
},
["Beschleunigungsfeld"] = {
368103,
368104,
},
["Relikt Vy (A) beschwören"] = {
368106,
369306,
},
["Relikt Wo (B) beschwören"] = {
368115,
369307,
},
["Relikt Urh (C) beschwören"] = {
368117,
369308,
},
["Wo-Tarnfeld"] = {
368162,
368244,
370448,
},
["Geladenes Sperrfeuer"] = {
368169,
},
["Verteidigungsfeger"] = {
368175,
},
["Fragmente abbrechen"] = {
368180,
},
["Vy-Verstärkungsprotokoll"] = {
368183,
},
["Wo-Regenerationsmuster"] = {
368184,
},
["Entschlüsselte Chiffre Urh"] = {
368239,
},
["Entschlüsselte Chiffre Vy"] = {
368240,
368495,
368496,
368499,
},
["Entschlüsselte Chiffre Wo"] = {
368241,
},
["Ewigkeitsturbogang"] = {
368530,
},
["Relikthüter"] = {
368268,
369304,
},
["Von Gespinst vergiftet"] = {
368341,
},
["Omegaglyphe"] = {
368350,
368351,
},
["Omegadetonation"] = {
368356,
368361,
368362,
},
["Kosmische Gezeiten"] = {
368445,
},
["Wächterangriff"] = {
368460,
},
["Verbannungsprotokoll"] = {
368478,
},
["Urh-Wiederherstellung"] = {
368494,
},
["Göttliche Rüstung"] = {
368548,
368549,
368550,
},
["Protogeschmiedete Verteidigung"] = {
368722,
},
["Dissonanzkaskade"] = {
368750,
},
["Geplünderte Barriere"] = {
368810,
},
["Kollabierendes Partikel"] = {
368820,
},
["Lichtsplitterecho"] = {
368821,
},
["Genesisrelikt"] = {
368891,
368900,
},
["Ladungsdetonation"] = {
368958,
370380,
},
["Planetenknackerstrahl"] = {
369207,
},
["Schöpfungsfunke"] = {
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
["Schicksalhafte Infusion: Schöpfungsfunke"] = {
370404,
},
["Kürzliche Katastrophe"] = {
371001,
},
["Rekonfigurationsemitter"] = {
371226,
371254,
371273,
371697,
371840,
373233,
},
["Schicksalhafter Schlachtzug"] = {
371278,
377593,
},
["Rekonfigurationseruption"] = {
371317,
},
["Schicksalhafte Infusion: Rekonfigurationsemitter"] = {
371381,
},
["Protoformbarriere"] = {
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
["Hingerichtet"] = {
1249010,
1249022,
},
["Schicksalhafte Infusion: Protoformbarriere"] = {
371703,
},
["Geheiligter"] = {
371708,
},
["Protoformbarrierenexplosion"] = {
371720,
},
["Replizierende Essenz"] = {
372286,
372287,
372343,
372359,
372443,
372445,
},
["Brennende Vehemenz"] = {
372307,
400370,
},
["Heiliger Leiter"] = {
372350,
},
["Frömmigkeit des Manas"] = {
372358,
372362,
},
["Schallender Gesang"] = {
372370,
},
["Richturteilstreiber"] = {
372417,
},
["Schicksalhafte Macht: Protoformbarriere"] = {
372418,
},
["Schicksalhafte Macht: Rekonfigurationsemitter"] = {
372419,
},
["Schicksalhafte Infusion: Replizierende Essenz"] = {
372423,
},
["Schicksalhafte Macht: Replizierende Essenz"] = {
372424,
},
["Replikation"] = {
372425,
372426,
372429,
},
["Heiliger Foliant"] = {
372515,
},
["Rune der Besserung"] = {
372599,
},
["Rune des Feuers"] = {
372602,
},
["Himmlische Lohe"] = {
372616,
372617,
},
["Resonanzkugel"] = {
372623,
372650,
372652,
372684,
},
["Chaotische Essenz"] = {
372630,
372631,
372633,
372634,
372641,
},
["Chaotisches Partikel"] = {
372635,
372636,
},
["Chaotische Zerstörung"] = {
372638,
},
["Schicksalhafte Infusion: Chaotische Essenz"] = {
372639,
},
["Schicksalhafte Macht: Chaotische Essenz"] = {
372642,
},
["Schicksalhafte Macht: Schöpfungsfunke"] = {
372647,
},
["Gotteswort"] = {
372760,
},
["Göttliche Gunst: Züchtigung"] = {
372761,
},
["Göttliche Gunst: Refugium"] = {
372783,
},
["Gotteswort: Refugium"] = {
372784,
372787,
},
["Göttliche Gunst: Epiphanie"] = {
372791,
},
["Lichtbrunnenschöpfer"] = {
372840,
},
["Lichtbrunnenauslöser"] = {
372845,
},
["Geheiligte Bastion"] = {
373038,
},
["Indemnität"] = {
373049,
},
["Lektion in Demut"] = {
373052,
},
["Tücke"] = {
374358,
},
["Strenge Disziplin"] = {
373180,
},
["Abenddämmerung"] = {
373188,
},
["Heiliger Drachenschlag"] = {
373236,
397647,
397649,
397651,
},
["Machtwort: Leben"] = {
373481,
400054,
440678,
},
["Weakening Poison"] = {
373784,
},
["Tyrs Urteil"] = {
456115,
456118,
},
["Himmlisches Sengen"] = {
373908,
},
["Himmlische Energie"] = {
373910,
},
["Kopfgeldbezahlung"] = {
373981,
373982,
},
["Titanisches Urteil"] = {
377155,
},
["Waffen des Klerikers"] = {
377436,
},
["Worte der Frommen"] = {
377438,
390933,
},
["Uthers Rat"] = {
378425,
},
["Bastion des Lichts"] = {
378974,
},
["Kraft der Überzeugung"] = {
379008,
},
["Entschlossenheit des Kreuzfahrers"] = {
383843,
},
["Ungezügelte Energie"] = {
381306,
},
["Inneres Strahlen"] = {
450720,
},
["Heiligung"] = {
382430,
382492,
424616,
424622,
},
["Mechanismusumgehung"] = {
382501,
382502,
},
["Ächtung von Tyr"] = {
382576,
},
["Göttlicher Funke"] = {
383153,
},
["Gut bewaffnet"] = {
383257,
},
["Strahlender Erlass"] = {
383469,
384052,
},
["Allumfassendes Urteil"] = {
383970,
405278,
1246488,
},
["Siegel der Wohltätigkeit"] = {
384810,
},
["Siegel der Gnade"] = {
384906,
},
["Beschleunigte Heilung"] = {
385015,
},
["Seal of the Crusader [NYI]"] = {
385165,
},
["Nachbild"] = {
385414,
391309,
},
["Göttliches Streben"] = {
385417,
},
["Gleißendes Strahlen"] = {
385464,
385752,
385816,
456992,
},
["Wartung"] = {
385883,
392331,
1227334,
1227335,
},
["Gabe des Kindes"] = {
386054,
},
["Seelenverbrennung"] = {
386265,
},
["Augen des Inquisitors"] = {
386393,
386396,
},
["Genug!"] = {
386518,
386520,
},
["Negativ aufgeladen"] = {
440390,
},
["Himmlisches Erbe"] = {
387170,
387178,
387441,
1241358,
},
["Zorn des Scharfrichters"] = {
387196,
},
["Tyrs Zorn"] = {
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
["Bollwerk der Ordnung"] = {
387740,
453043,
},
["Göttlicher Einblick"] = {
387805,
},
["Illumination"] = {
387993,
},
["Unendliches Licht"] = {
387998,
1271221,
},
["Strahlender Retter"] = {
388005,
},
["Avenging Wrath: Might (NYI)"] = {
388006,
},
["Flammenwerferfackel"] = {
433178,
},
["Böses vernichten"] = {
389737,
},
["Blutüberladung"] = {
390211,
},
["Licht aus der Dunkelheit"] = {
390615,
},
["Rhapsodie"] = {
390622,
390636,
425500,
},
["Ausdauernder Glanz"] = {
390685,
},
["Gesegnete Erholung"] = {
390771,
},
["Heilender Chor"] = {
390885,
},
["Krisenmanagement"] = {
390954,
},
["Prismatische Echos"] = {
390967,
},
["Gebete der Tugendhaften"] = {
390977,
},
["Pontifex"] = {
390980,
390989,
},
["Lichtweber"] = {
390992,
390993,
},
["Belebende Gebete"] = {
391208,
},
["Machterfüllte Erneuerung"] = {
430538,
},
["Verehrung"] = {
392939,
414407,
414408,
},
["Verbesserte Blitzheilung"] = {
393870,
},
["Titanische Fragmentierung"] = {
393907,
393908,
393910,
393912,
},
["Fehlerhafte Barriere"] = {
393937,
},
["Schaltkreiszusammenbruch"] = {
393998,
},
["Gebietender Gesang"] = {
396001,
396003,
},
["Odyns Gunst"] = {
396908,
},
["Finsterer Fokus"] = {
1260008,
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
["Licht von Tyr"] = {
399294,
},
["Wahrheitshüter"] = {
399295,
406385,
406395,
},
["[DNT] - Unused Tyr Ability 5"] = {
399296,
},
["Tiefer graben"] = {
400025,
},
["Amalgamiertes Kraftband"] = {
400364,
},
["Eifernde Hinrichtung"] = {
404271,
404277,
404301,
408659,
},
["Kristallene Reflexion"] = {
401211,
},
["Isolation"] = {
1259440,
},
["Spielobjekt, Despawn-Effekt"] = {
402892,
469129,
470621,
},
["Rechtschaffene Sache"] = {
402912,
402916,
},
["Tobender Magmastein"] = {
404741,
},
["Entropischer Teufelsstein"] = {
402934,
},
["Unergründlicher Pastellstein"] = {
402955,
405257,
},
["Prophetischer Zwielichtstein"] = {
402959,
},
["Begnadigung des Kreuzfahrers"] = {
403042,
403044,
},
["Welle des Urteils"] = {
403169,
},
["Ausstoßdrohnen"] = {
403201,
},
["Entropisches Magma"] = {
403311,
},
["Chaotischer Rauch"] = {
403321,
},
["Fokusbarriere"] = {
403441,
},
["Lichtgeschmiedeter Segen"] = {
403460,
403479,
406468,
407467,
},
["Urteil der Gerechtigkeit"] = {
408383,
},
["Verbesserte Klinge der Gerechtigkeit"] = {
403745,
},
["Hammer und Amboss"] = {
433717,
433718,
433722,
1271674,
},
["Gesegnete Hämmer"] = {
404047,
404139,
404140,
},
["Göttlicher Richter"] = {
406975,
406983,
1306161,
1306162,
1306923,
1310461,
},
["Kreuzfahrerschläge"] = {
404542,
406833,
406834,
1226662,
1307499,
},
["Zorn der Ordnung"] = {
405020,
},
["Richter, Geschworener und Henker"] = {
1253174,
},
["Innerstes Licht"] = {
405757,
},
["Rechtschaffenheit des Titanenhüters"] = {
405761,
},
["Göttliche Hilfstruppe"] = {
408386,
},
["Läuternde Kugel"] = {
406641,
406642,
406643,
406644,
},
["Templerschlitzer"] = {
406647,
447142,
},
["Templerfeger"] = {
406661,
},
["Gegner ausradieren"] = {
406671,
457048,
},
["Zum Ausradieren markiert"] = {
406690,
},
["Sternschnuppengeschoss"] = {
1246948,
},
["Lichtrausch"] = {
1263803,
1263805,
},
["Überschatteter Einschlagsrundschild"] = {
410228,
},
["Absoluter Glaube"] = {
410183,
},
["Strahlende Barriere"] = {
1248847,
1248865,
1249595,
1261023,
},
["Pferdegroße Entenattrappe"] = {
410269,
},
["Tyrs Kraft"] = {
411353,
411371,
},
["Läuterungssphäre"] = {
412090,
412093,
412095,
},
["Abschirmend"] = {
412132,
434394,
},
["Blendendes Tiefenlicht"] = {
412368,
},
["Bindendes Licht"] = {
412747,
},
["Uraltes Strahlen"] = {
413023,
},
["Zeitverschobene Sande"] = {
413444,
},
["Tapferkeit"] = {
432919,
},
["Überzeugung des Lichts"] = {
414073,
},
["Rechtschaffenes Richturteil"] = {
414113,
},
["Überfließendes Licht"] = {
414133,
461499,
},
["Funkelndes Strahlen"] = {
1241866,
},
["Tagesanbruch"] = {
414170,
},
["Hand der Göttlichkeit"] = {
414273,
1242008,
},
["Feurige Rechtschaffenheit"] = {
414444,
414445,
414448,
},
["Echtsilberchampion ausrüsten"] = {
414669,
414670,
},
["Segen der Ewigen Könige"] = {
414873,
},
["Berührung des Fragments von Val'anyr"] = {
414875,
414912,
},
["Königsschlag"] = {
414955,
},
["Urteil"] = {
415309,
1313375,
},
["Segen der Lichtschmiede"] = {
416871,
},
["Lichtschmiede"] = {
416876,
},
["Nasser Wirbel"] = {
417314,
},
["Vergeltung der Lichtschmiede"] = {
417747,
},
["Ehrfurcht"] = {
417855,
},
["Ordnungserfüllter Schlag"] = {
417926,
417936,
},
["Widerhallender Tyrstein"] = {
417957,
417960,
417961,
417967,
418080,
},
["Fremdlinge ausmerzen"] = {
417955,
418010,
},
["Spiegel der gebrochenen Morgen"] = {
418076,
},
["Teuflisches Spaltbeil"] = {
418257,
},
["Chaossprung"] = {
418553,
},
["Chaosfeuerbrand"] = {
418578,
418582,
},
["Machtwort: Mrglmrrge"] = {
419150,
},
["Teufelsdresche"] = {
419241,
},
["Löwenlicht"] = {
419268,
},
["Ultimative Bußfertigkeit"] = {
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
["Bollwerk der Unordnung"] = {
419337,
419338,
},
["Ewiges Reich"] = {
419423,
},
["Feldflasche"] = {
419830,
},
["Urteil des Kreuzfahrers"] = {
419876,
},
["Sternfragmente"] = {
1240204,
},
["Kerzenschein"] = {
424721,
435270,
},
["Eichelsalve"] = {
420377,
420382,
420446,
},
["Perfekter Schild"] = {
420579,
459279,
},
["Relikt von Uldum"] = {
449326,
462761,
464467,
},
["Wundersame Barriere"] = {
421557,
421676,
},
["Erholung des Monds"] = {
422371,
424424,
},
["Rachsüchtige Wut"] = {
422969,
},
["Schild des Züchtigers"] = {
423015,
444731,
444732,
446649,
},
["Detonation des Züchtigers"] = {
423018,
423019,
},
["Hammer der Reinheit"] = {
423062,
423076,
423121,
446598,
458280,
},
["Heiliger Nachhall"] = {
423377,
423379,
},
["Heilige Ehrerbietung"] = {
423510,
427810,
},
["Echos des Zorns"] = {
423590,
},
["Consecrating Light [DNT]"] = {
424332,
},
["Zornerfüllte Sanktion"] = {
424590,
},
["Verzauberte Kerze"] = {
424956,
438363,
},
["Velens Zuflucht"] = {
425049,
1240363,
},
["Die Heilige Flamme"] = {
425544,
},
["Wachs sammeln"] = {
425577,
},
["Schlummernder Traum"] = {
426388,
},
["Siegel der Wut des Lichts"] = {
427596,
427597,
},
["Lichtbrand"] = {
428011,
448158,
1264696,
},
["Überbrückungskabel der Expedition"] = {
428256,
},
["Vorahnung der Einsicht"] = {
428933,
438734,
},
["Vorahnung des Trostes"] = {
428934,
438854,
443526,
459971,
},
["Ewiger Brand"] = {
1244344,
},
["Kerzenflamme"] = {
431203,
},
["Eifrige Läuterung"] = {
430247,
430248,
430250,
430267,
430272,
430548,
},
["Brennende Läuterung"] = {
430291,
430292,
},
["Fassbier der schockierenden Offenbarungen"] = {
431438,
},
["Licht der Kerze"] = {
431200,
},
["Himmelshammer"] = {
431398,
431625,
},
["Leuchtkraft"] = {
431402,
},
["Solaranmut"] = {
431404,
},
["Wille der Morgendämmerung"] = {
431406,
431462,
431752,
456779,
},
["Anhaltendes Strahlen"] = {
431407,
},
["Avatar der Sonne"] = {
431425,
431907,
431910,
431911,
431939,
463073,
463074,
463075,
},
["Schockierend aufgedeckt"] = {
431444,
},
["Ewige Sonne"] = {
431452,
},
["Gleißende Strahlen"] = {
431480,
431481,
},
["Morgenstern"] = {
431482,
431539,
431568,
},
["Schicksalsfaden"] = {
443515,
443519,
},
["Hochheiliger Kreuzzug"] = {
461867,
461885,
},
["Heilung des Lampenanzünders"] = {
431953,
},
["Kerzenerhellte Besserung"] = {
432037,
},
["Endloser Zorn"] = {
452244,
},
["Solidarität"] = {
432802,
},
["Vorwarnung"] = {
432804,
},
["Geteilte Entschlossenheit"] = {
432821,
},
["Fürchtet nicht das Böse"] = {
432834,
},
["Waffen niederlegen"] = {
432866,
},
["Phasenvorstoß"] = {
432969,
},
["Unerbittliches Streitross"] = {
442221,
442264,
},
["Band der Gemeinschaft"] = {
433710,
},
["Segen der Schmiede"] = {
433011,
434132,
},
["Gesegnete Sicherheit"] = {
433015,
433019,
},
["Mischungs-Missgeschick"] = {
433063,
},
["Göttliche Führung"] = {
433106,
433807,
433808,
460822,
1228455,
1310389,
},
["Ritus der Heiligung"] = {
433568,
},
["Ritus der Vereidigung"] = {
433583,
433682,
},
["Aegis von Eisenschmiede"] = {
433720,
463154,
},
["Missbilligung"] = {
433896,
439632,
},
["Wille des Propheten"] = {
433905,
},
["Erweckter Schlachtzug"] = {
434417,
},
["Segen der Heiligen Flamme"] = {
435088,
435093,
},
["Lichtausstoß"] = {
435156,
},
["Kristallisiertes Licht"] = {
435269,
},
["Elementarfokuslinse"] = {
461185,
},
["Lichtverstärkung"] = {
436305,
455669,
},
["Lichtschmettern"] = {
436316,
},
["Gegenwart verborgen"] = {
436366,
},
["Inaktive Edelsteine"] = {
436875,
},
["Machterfüllter Smaragd"] = {
436878,
},
["Machterfüllter Onyx"] = {
436879,
},
["Machterfüllter Rubin"] = {
436880,
},
["Machterfüllter Saphir"] = {
436881,
},
["Atomisiert"] = {
1225445,
},
["Verstärkter Träger"] = {
438253,
440978,
},
["Vorahnung der Frömmigkeit"] = {
438733,
},
["Vorahnung der Hellseherei"] = {
438855,
440725,
},
["Lichtberührter Götze"] = {
439329,
458966,
458969,
458972,
},
["Heiligfeuerbeschuss"] = {
439554,
1312162,
1312202,
},
["Aurora"] = {
439760,
},
["Bootsschuss"] = {
440819,
},
["Rechtschaffene Raserei"] = {
441197,
},
["Heiliger Märtyrer"] = {
441207,
441208,
},
["Lanze des Lichts"] = {
442124,
448054,
},
["Gesegneter Waffengriff"] = {
447005,
},
["Eingesponnenes Fallen"] = {
441715,
},
["Exorzieren"] = {
442179,
},
["Reaktive Spinnweben"] = {
442232,
},
["Schutzfäden"] = {
442489,
},
["Hochverehrtes Emblem der Irdenen"] = {
443238,
},
["Siegel der algarischen Einigkeit"] = {
452318,
},
["Mereldars Tribut"] = {
443539,
},
["Heilender Einschlag"] = {
443628,
},
["Abgeschirmter Einschlag"] = {
443629,
},
["Vereinigende Glut"] = {
447303,
},
["Funke von Beledar"] = {
446224,
446234,
},
["Gereinigte Luft"] = {
443860,
},
["Heilige Brigade"] = {
443962,
450909,
},
["Flamme schüren"] = {
444609,
444610,
444611,
444612,
460838,
460871,
460872,
},
["Ermächtigtes läuterndes Licht"] = {
444617,
444618,
},
["Schutz der Errettung"] = {
444622,
444628,
444693,
},
["Zorn des Templers"] = {
444728,
},
["Segen der Flamme"] = {
444912,
444914,
},
["Autorität der strahlenden Macht"] = {
448730,
448744,
},
["Autorität der feurigen Entschlossenheit"] = {
449209,
},
["Luftschiff des Tiefenforschers"] = {
455563,
},
["Beledars Einfluss"] = {
452526,
},
["Opferscheiterhaufen"] = {
1218149,
},
["Lodernder Funke von Beledar"] = {
446402,
},
["Opferflamme"] = {
446403,
},
["Entfesselter Flammenherd"] = {
446525,
},
["Heiliges Wort"] = {
447246,
},
["Abrechnung der Schmiede"] = {
447258,
},
["Fataler Alptraum"] = {
462435,
},
["Licht verleihen"] = {
448086,
448087,
},
["Heiliger Tribut"] = {
448791,
1246749,
},
["[DNT]Braunpyke Resurrection"] = {
448808,
},
["Schutz der Sturmwehr"] = {
449724,
},
["Göttlicher Strahlenkranz"] = {
449806,
},
["Energiekompression"] = {
449874,
},
["Strahlende Überzeugung"] = {
450179,
},
["Geweihte Schritte"] = {
455214,
},
["Innere Abhärtung"] = {
450706,
},
["Schutz der Hingabe"] = {
450719,
},
["Zorn der Hingabe"] = {
450721,
},
["Dämonenwoge"] = {
452416,
452435,
452489,
1245496,
},
["Lichtquell"] = {
451592,
451597,
},
["Strahlende Flamme"] = {
451763,
451764,
},
["Anmut Beladars"] = {
451929,
451930,
451931,
},
["Lichtfragment"] = {
451999,
452001,
454051,
454299,
1248740,
},
["Gesegnete Klingenkunst"] = {
452309,
},
["Lehren des Leids"] = {
453236,
},
["Schicksalsgebundene Münze (Zahl)"] = {
452538,
452917,
},
["Schicksalsgebundene Münze"] = {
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
["Strahlender Hieb"] = {
452764,
},
["Schicksalsgebundene Münze (Kopf)"] = {
452923,
456479,
},
["Erinnerung an einen vorgetäuschten Tod"] = {
453490,
453492,
},
["Wort der Vorherrschaft"] = {
453726,
},
["Verstärkte Zustandsveränderung"] = {
453729,
},
["Heiligfeuerpein"] = {
453763,
},
["Heiligfeuernova"] = {
453766,
},
["Manifestierte Macht"] = {
453783,
},
["Ramolith des irdenen Weihekandidaten"] = {
453785,
},
["Ermächtigte Wogen"] = {
453799,
},
["Energiezyklus"] = {
453828,
},
["Konzentrierte Infusion"] = {
453844,
},
["Resonanzenergie"] = {
453845,
453846,
},
["Perfektionierte Form"] = {
453917,
},
["Unaufhörliche Schreie"] = {
453918,
453936,
453943,
},
["Anhaltende Kraft"] = {
454001,
454002,
},
["Glücksbringer der Flamme"] = {
454354,
454356,
},
["Lebhafte Rache"] = {
455163,
},
["Gabe der reinen Flamme"] = {
455429,
},
["Bis Abbruch Über-DoT"] = {
455320,
},
["Leuchtende Arathorinsignie"] = {
455433,
455434,
},
["Resonierender Strom"] = {
455879,
455883,
},
["Azeritstoß"] = {
455893,
},
["Viele Kugeln"] = {
456627,
},
["Kosmischer Riss"] = {
1231097,
},
["Den Tag retten"] = {
458650,
},
["Sengende Zurechtweisung"] = {
458804,
},
["Flammen des Ruhms"] = {
1269224,
1269225,
1271943,
},
["Genutztes Sternenlicht"] = {
460531,
},
["Wahrheit obsiegt"] = {
461529,
461546,
},
["Dunkles Gebet"] = {
462663,
},
["Machtwort: Erholung"] = {
464344,
},
["[DNT] Light"] = {
1286632,
},
["Leibwachenschutz"] = {
465310,
},
["[DNT] Ground Pick Up"] = {
465670,
465678,
},
["Machtschmettern"] = {
466836,
466837,
},
["Siegel des Zauberbrechers"] = {
467248,
},
["Massenvernichtung"] = {
1249433,
},
["Rechtschaffener Stoß"] = {
467717,
},
["Kanonisiert"] = {
467759,
467761,
},
["Tugendhafte Tatkraft"] = {
467771,
},
["Fromme Verfolgung"] = {
467780,
1224540,
},
["Büßender Ansturm"] = {
467890,
},
["Läuternder Sturm"] = {
468546,
},
["Eisenhöllenschlag"] = {
468569,
},
["Geplante Katastrophe"] = {
468820,
470484,
},
["[DNT] Cone Slash"] = {
468583,
},
["Kristalline Kraft"] = {
468745,
},
["Spielobjekt, regelmäßiger Despawn"] = {
469130,
470622,
},
["Auslöschende Lohe"] = {
469318,
469572,
},
["Gerechte Belohnung"] = {
469413,
},
["Lichtbringer"] = {
469421,
},
["Rechtschaffenes Schlitzen"] = {
469564,
469568,
},
["Im Kampf gestählt"] = {
469703,
469704,
469814,
469822,
},
["Feuer verfeinern"] = {
469882,
469883,
},
["Autoritäre Zurechtweisung"] = {
469886,
},
["Verweilende Anmut"] = {
469948,
},
["Züchtiger Stoß"] = {
470116,
},
["Unheiliger Sturz"] = {
470137,
470138,
},
["Strahlende Infusion"] = {
470605,
470606,
470607,
470623,
},
["Strahlendes Verbrennen"] = {
470608,
},
["Leerenmetamorphose"] = {
473671,
1217607,
},
["Prediger"] = {
472433,
},
["Verstärkter Blitzangriff"] = {
473335,
},
["Leerenspeer"] = {
473661,
},
["Aura des Zeloten"] = {
473815,
473820,
473824,
473827,
},
["Zelotenpein"] = {
473816,
473817,
473821,
473825,
},
["Kernwiederverwertungseinheit"] = {
1214741,
},
["Heilendes Gebet"] = {
1214471,
},
["Göttlichkeit"] = {
1215241,
1216314,
},
["Ewige Heiligkeit"] = {
1215245,
},
["Zerstreuendes Licht"] = {
1215266,
},
["Ermächtigter Leerenspeer"] = {
1217611,
},
["Rasereiblitz"] = {
1217634,
},
["Lichtdurchdrungen"] = {
1258659,
1258662,
},
["Nexusfraktur"] = {
1226341,
},
["Wirbelnder Abgrund"] = {
1219078,
1219210,
},
["Leerenfall"] = {
1253304,
1256301,
1256302,
1256322,
},
["Speer der Lichtspitze"] = {
1221705,
1221706,
},
["Regenbogentornado"] = {
1222133,
},
["Zorn des Verschlingers"] = {
1222232,
1226330,
1226539,
},
["Drohendes Vergessen"] = {
1223202,
1235045,
},
["Heilende Strahlung"] = {
1223415,
},
["Fackelträger"] = {
1266113,
1266627,
},
["Fackel ablegen"] = {
1223622,
},
["[DNT]Hammer of Justice"] = {
1223648,
},
["Erzwungener Sonnenschein"] = {
1223736,
},
["[DNT]Power Word: Shield"] = {
1223748,
},
["[DNT]Consecration"] = {
1223756,
1223757,
},
["Geheiligter Foliant des Abtes"] = {
1223887,
},
["Geheiligter Foliant des Zeloten"] = {
1223898,
},
["Geheiligter Foliant des Kreuzfahrers"] = {
1223901,
},
["Geheiligter Foliant des Klerikers"] = {
1223903,
},
["Reinigender Blitz"] = {
1224018,
1241680,
1242130,
1251721,
},
["Wirbelndes Licht"] = {
1224821,
},
["Faols Segen"] = {
1228382,
1284956,
1291029,
},
["Fraktalbilder"] = {
1227760,
},
["Befehl: Belagern"] = {
1225016,
},
["Läuternder Blitz"] = {
1225025,
},
["Galaktisches Schmettern"] = {
1225331,
1234817,
1234896,
},
["[DNT] Empower Arator Visual"] = {
1225571,
},
["Welt im Zwielicht"] = {
1249203,
1249213,
1249216,
1249217,
},
["Zwielichtstacheln"] = {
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
["Nähen"] = {
1225992,
1232549,
},
["Sternentöterschwinger"] = {
1226360,
1226449,
},
["Sternentöternova"] = {
1226042,
},
["Fanatismus des Lichts"] = {
1226256,
},
["Kreisender Tod"] = {
1226587,
1226641,
},
["Zwielichtnarbe"] = {
1226363,
},
["Dunkler Orbit"] = {
1226384,
},
["Stattliches Bild"] = {
1226404,
},
["Sternenzerschmettert"] = {
1226420,
},
["Hallende Aegis"] = {
1226505,
},
["Bösartige Ermächtigung"] = {
1226469,
},
["Summon Flying Mount [DNT]"] = {
1226818,
1285487,
1285492,
},
["Nexusrückschlag"] = {
1226859,
},
["Sternenkollision"] = {
1226879,
},
["Krabblerins Sicherheitskerze"] = {
1226910,
1226914,
},
["Abyssisches Auflodern"] = {
1226968,
},
["Zorn der Leere"] = {
1232838,
},
["Schutz der Heiligen Flamme"] = {
1227124,
},
["Astraler Kataklysmus"] = {
1227348,
},
["Fäuste des Leerenfürsten"] = {
1244609,
1244610,
},
["Hungernder Hieb"] = {
1227685,
1239123,
1239127,
1239507,
1239519,
1239541,
},
["Instabile Auslöschung"] = {
1227767,
1229335,
},
["Verdichtete Leerenschwinge"] = {
1227715,
1227897,
},
["Dimensionsatem"] = {
1228163,
1228164,
1228196,
1228197,
1236872,
1237068,
},
["Flüssige Wahrsagung"] = {
1228333,
1229230,
},
["Sonnenfeuerschärpe"] = {
1241522,
},
["Holy Fire Funeral Rites [DNT]"] = {
1229034,
},
["Ramponierte Aegis"] = {
1230151,
},
["Kosmisches Zerschmettern"] = {
1230690,
1230691,
},
["Heilige Ausrüstung"] = {
1230810,
1230813,
},
["[DNT] Sacred Armament"] = {
1230894,
},
["Spaltung"] = {
1231194,
},
["Leerenschwarm"] = {
1272955,
1272957,
1273027,
},
["Licht des Erlösers"] = {
1231808,
},
["Absorb Test"] = {
1231870,
},
["Remixzeit"] = {
1236723,
},
["Säule der Lichter"] = {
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
["Akkretionsscheibe"] = {
1252456,
},
["Unnachgiebiges Netherprisma"] = {
1239674,
},
["Xe'ras Umarmung"] = {
1233613,
1253136,
},
["Zermalmende Schwerkraft"] = {
1234248,
},
["Gravitation umkehren"] = {
1234249,
},
["Ich bin meine Narben!"] = {
1242022,
},
["Berührung der Bosheit"] = {
1242992,
},
["Kosmischer Schlund"] = {
1234902,
},
["Dimensionsstrahlen"] = {
1234541,
},
["Astrale Antenne"] = {
1239641,
},
["Lichtsäerspurt"] = {
1235546,
},
["Nexuskollaps"] = {
1234906,
},
["Dimensionsspalten"] = {
1234907,
},
["Astrophysischer Strahl"] = {
1237097,
1237098,
},
["Hinterhältiger Projektor"] = {
1235566,
1244444,
},
["Lichtblumenstrahl"] = {
1235574,
},
["Heiligblitz"] = {
1235616,
1238063,
1263697,
},
["Zerbrochene Welt"] = {
1237080,
},
["Lichtblütenüberwucherung"] = {
1235752,
},
["Lichtverbrannte Erde"] = {
1235828,
},
["Segen von Nalorakk"] = {
1236351,
},
["Kosmischer Atem"] = {
1236548,
},
["Erschöpfter Kern"] = {
1236835,
1237766,
1259146,
1259147,
},
["Schutz der Morgendämmerung"] = {
1237015,
1237017,
},
["Lichtwutraserei"] = {
1237075,
1263420,
},
["Ausbrechender Fanatismus"] = {
1237158,
},
["Überwältigender Durst"] = {
1237193,
},
["Übersprießen"] = {
1237210,
1265302,
},
["Gammaexplosion"] = {
1237325,
},
["Verschlingende Bänder"] = {
1259213,
1259216,
1259229,
},
["Schutz der Palisade"] = {
1237611,
},
["Massenauswurf"] = {
1237694,
},
["Sternenstaubnova"] = {
1237695,
},
["Trümmerfeld"] = {
1237696,
},
["Entropischer Zorn"] = {
1237700,
},
["Verdrehter Kreuzzug"] = {
1237711,
1257606,
},
["[PH] Pitlord AoE"] = {
1237722,
},
["Sühne der Palisade"] = {
1237736,
},
["Adarus' Seele"] = {
1237767,
},
["Umarmung der gesplitterten Seele"] = {
1237859,
},
["Lichtschlundstrahlen"] = {
1238368,
1238463,
},
["Moment des Verlangens"] = {
1238495,
},
["Leerenglassplitter"] = {
1238693,
},
["Leerenglasbarriere"] = {
1238697,
},
["Seelenformer"] = {
1238739,
},
["11.2 Delves - Ethereals - AI Behavior: Levitate (Hufton)"] = {
1238786,
},
["Zersplitterter Stoß"] = {
1238840,
},
["Geringe Waffe"] = {
1239091,
1239276,
1239282,
},
["Axt gefällig?"] = {
1239147,
},
["Zauberschutz der Raserei"] = {
1239216,
},
["Sturm der Raserei"] = {
1239224,
},
["Kosmische Offensive"] = {
1239401,
1239494,
},
["Nachschlag"] = {
1239537,
},
["Verschlingen: Zeichen der Flamme"] = {
1239540,
},
["Schnelle Prognose"] = {
1239608,
1246798,
},
["Visionäre Geschwindigkeit"] = {
1239609,
},
["Lichterfüllt"] = {
1239622,
},
["Lichtwahn"] = {
1247981,
},
["Lichtbrand des Vortex"] = {
1239806,
},
["Lichtfeuer"] = {
1239825,
},
["Lichtfeuerstrahlen"] = {
1239919,
},
["Ungebundener Ausbruch"] = {
1239967,
},
["Brennende Ehre"] = {
1239970,
},
["Gesegneter Klingensturm"] = {
1240034,
},
["Soul Shear - NYI"] = {
1240192,
},
["Biss des Verschlingers"] = {
1240201,
1241532,
1241534,
},
["Leerenblicksegen"] = {
1240202,
1241922,
},
["Fokussierter Strahl"] = {
1240203,
},
["Schneeball, Despawn-Effekt"] = {
1241006,
},
["Lichtfeder"] = {
1241162,
1243559,
1270306,
},
["Leerenlichtwut"] = {
1241267,
1241268,
},
["Glut von Belo'ren"] = {
1241282,
},
["Strahlende Feuersbrunst"] = {
1241502,
},
["Ruf der Rechtschaffenen"] = {
1241511,
},
["Brennender Glaube"] = {
1241531,
},
["Läuten der Himmel"] = {
1241542,
},
["Segen des Sonnenbrunnens"] = {
1241653,
},
["Sonnenfeuerseidener Zierrat"] = {
1241632,
},
["Leerenlichtedikt"] = {
1241640,
1241678,
},
["Lichtedikt"] = {
1241646,
1261217,
},
["Seraphimbarriere"] = {
1241714,
1241717,
},
["Lichtgesegnete Klaue"] = {
1241783,
1241799,
},
["Lichtfeld"] = {
1241838,
1241840,
},
["Leerenlichtkonvergenz"] = {
1241932,
1242515,
1242517,
1261446,
},
["Seelenimmolation"] = {
1242475,
},
["Lichtfederkiel"] = {
1241992,
1242093,
1242232,
1263430,
},
["Seuche des Lichthüters"] = {
1242200,
1254046,
},
["Erfüllte Federkiele"] = {
1242260,
},
["Ruf der Legion: Höllischer Inquisitor"] = {
1242276,
},
["Portal: Voidstorm Muster Point [DNT]"] = {
1242359,
1285019,
},
["Ruf der Legion: Höllische Schinderin"] = {
1242368,
},
["Höllischer Sprung"] = {
1242378,
1277094,
},
["Höllischer Seelenraub"] = {
1242390,
},
["Ruf der Legion: Höllischer Kerkermeister"] = {
1242391,
},
["Leerendurchströmte Schneide"] = {
1242465,
1242466,
},
["Verhängnisvoll"] = {
1242495,
},
["Katastrophal"] = {
1242496,
},
["Lichtblütenatem"] = {
1242664,
},
["Verbesserter Seelenformer"] = {
1242763,
},
["Süße Freiheit"] = {
1242768,
1244307,
},
["Flammeninkubation"] = {
1242792,
},
["Lichtflammen"] = {
1242803,
},
["Schreie eines vergessenen Himmels: An'xoth"] = {
1242875,
},
["Abgrundgravitation"] = {
1242881,
},
["Schreie eines vergessenen Himmels: An'zuq"] = {
1242895,
},
["Schreie eines vergessenen Himmels: An'shuul"] = {
1242897,
},
["Abgrundimplosion"] = {
1242901,
},
["Seelennova"] = {
1242903,
},
["Der Segen der Kaplanin"] = {
1242914,
1243075,
},
["Verbotene Techniken"] = {
1242917,
},
["Leerenwut"] = {
1242956,
},
["Strahlende Echos"] = {
1242981,
},
["Lichtecho"] = {
1242991,
1243021,
1243022,
1245974,
},
["Strahlende Klauen"] = {
1243131,
},
["Blühender Sturzflug"] = {
1243149,
},
["Lichtblütensucher"] = {
1243258,
1243260,
1243261,
},
["Qual des Lichts"] = {
1243342,
1254235,
},
["LSH Test Heal Absorb"] = {
1243499,
},
["Zerbrochener Raum"] = {
1243693,
1243694,
},
["Raumfragment"] = {
1243699,
},
["Lichtpfeil"] = {
1243733,
},
["Leerenlichtausbruch"] = {
1243866,
},
["Strahlendes Reißen"] = {
1243963,
1243967,
},
["Strahlender Riss"] = {
1243987,
},
["Blendender Riss"] = {
1243988,
},
["Tazavesh, der Verhüllte Markt, Schwerer Modus"] = {
1244018,
},
["Unvergängliche Glut"] = {
1244019,
1244022,
},
["Sengendes Sonnenlicht"] = {
1244070,
},
["Leerenreinigung"] = {
1244220,
},
["Klinge des Verschlingers"] = {
1244222,
},
["Dunkles Ultimatum"] = {
1244229,
},
["Rollende Qual"] = {
1244235,
1244237,
1277769,
},
["Giergrube"] = {
1244262,
1244263,
},
["Splitterschatten"] = {
1244302,
1244303,
},
["Fäulnis"] = {
1244332,
1244334,
},
["Lichtverbrennung"] = {
1244345,
1244348,
},
["Ballistenbolzen"] = {
1254318,
1254320,
1254322,
},
["Klagelied des Todes"] = {
1244412,
1249615,
1249618,
1249620,
1249663,
},
["Schattenwache, zu mir!"] = {
1244448,
},
["Blühendes Licht"] = {
1244628,
},
["Strahlende Sucher"] = {
1244660,
},
["Leuchtfeuer des Retters"] = {
1244878,
1244893,
1245367,
1245368,
1245369,
1270083,
1270102,
1280173,
},
["Verweilender Teufelsblick"] = {
1245122,
1245166,
1246915,
},
["Glorreiche Rechtschaffenheit"] = {
1245332,
1245339,
1245353,
},
["Vision der Heiligkeit"] = {
1245354,
},
["Tribut des Schnitters"] = {
1245470,
},
["Linderung"] = {
1245891,
1245923,
},
["Tapferer Kreuzzug"] = {
1245979,
1246042,
1246142,
},
["Lichtglut"] = {
1246008,
},
["Tadelung des Lichts"] = {
1246121,
},
["Leerenwoge"] = {
1246160,
},
["Aura der Besserung"] = {
1246184,
1246221,
},
["Autorität des Himmels"] = {
1246481,
},
["Ultimative Klarheit"] = {
1246517,
1250548,
1250581,
},
["Gemäßigte Seele"] = {
1246555,
},
["Spontane Immolation"] = {
1246556,
},
["Umarmung der Sense"] = {
1246558,
},
["Ewige Pflicht"] = {
1246562,
},
["Konzentrierter Lichtstrahl"] = {
1246751,
},
["Tiefgrüner Befehl"] = {
1255371,
1255372,
1280661,
},
["Lichtsaft"] = {
1246753,
},
["Hammer of Justice [DNT]"] = {
1246667,
},
["Blühende Dornenranken"] = {
1246849,
1246852,
},
["Essenz der Lichtblüte"] = {
1247160,
},
["Strahlender Nebel"] = {
1246910,
},
["Flusszustand"] = {
1249540,
},
["Blühende Galle"] = {
1246952,
1246953,
1260800,
1260801,
1285838,
1285883,
},
["Floreszenzausbruch"] = {
1247039,
},
["Macht der Lichtblüte"] = {
1247052,
},
["Fraktalklaue"] = {
1247212,
1247213,
},
["Schleimiges Xylem"] = {
1247377,
1247644,
},
["Untergangsprophet"] = {
1253676,
1264087,
1265768,
},
["Lichtblütenstrahl"] = {
1247513,
1260803,
1285894,
},
["Lichtblütenexplosion"] = {
1247536,
},
["Dämonischer Instinkt"] = {
1247538,
},
["Blütendornensalve"] = {
1247641,
1260790,
},
["Lichtsporenschuss"] = {
1247669,
},
["Lichtgezeichnete Flamme"] = {
1247975,
1264429,
1265960,
1265984,
1271433,
},
["[DNT] Lightbloom Beam"] = {
1248020,
},
["Aura des Friedens"] = {
1248451,
1248452,
1250812,
},
["Sternenüberladung"] = {
1248479,
},
["Lichtfragmente"] = {
1248743,
},
["Erlass des Sanktums"] = {
1265780,
},
["Mandat des heiligen Todes"] = {
1261341,
},
["Blühender Biss"] = {
1248950,
},
["Blühendes Schwingen"] = {
1248982,
1260797,
},
["Wiederhergestellte Hoffnung"] = {
1249220,
},
["Schuld"] = {
1316458,
1316459,
1316460,
},
["Sternensplitternova"] = {
1249454,
},
["Erbauliche Worte"] = {
1250562,
},
["Engelsgleiche Berührung"] = {
1250565,
},
["Flüstern des Dämmergespensts"] = {
1263445,
},
["Strahlende Bitte"] = {
1250684,
},
["Aura des Scharfsinns"] = {
1250745,
1250746,
},
["Der dunkle Erzengel"] = {
1250898,
1251080,
1251331,
1251343,
1263266,
1276051,
1276052,
},
["Richturteil des Verteidigers"] = {
1251045,
1251046,
1251049,
1251427,
},
["Seuchenharz"] = {
1251345,
},
["Schutzprisma"] = {
1251386,
1266508,
},
["Schutzmatrix"] = {
1251388,
1251389,
1294321,
},
["Strahlende Erleuchtung"] = {
1251613,
},
["Zwielichtkristall"] = {
1251653,
1251654,
1251655,
},
["Kosmische Fraktur"] = {
1251789,
1251807,
},
["Richturteil der Rechtschaffenen"] = {
1251840,
},
["Auserwählter Odyns"] = {
1252193,
},
["Himmlische Befehle"] = {
1252198,
},
["Ins Getümmel"] = {
1252685,
1252686,
1252687,
1252688,
},
["Illegaler kosmischer Emitter"] = {
1252705,
1252710,
},
["Lichtgebundene Passage"] = {
1252764,
1252808,
1252810,
1252838,
},
["Dämmerkristall"] = {
1253022,
1253050,
1266624,
1266628,
1266732,
1266945,
1285070,
1288058,
},
["Glimmernd"] = {
1253031,
1254398,
},
["[DNT] Impact Visual"] = {
1326582,
},
["Morgenlichtbarriere"] = {
1253103,
1253104,
1253770,
1253771,
1262751,
},
["Weihe des heiligen Vergelters"] = {
1260076,
1260079,
},
["Vorpalschmettern"] = {
1281756,
},
["Strahlendes Florett"] = {
1266012,
},
["Kometenhafter Aufstieg"] = {
1253377,
},
["Meteorischer Absturz"] = {
1253391,
},
["Pfad der Vernichtung"] = {
1253399,
},
["Aggregatzustand"] = {
1253402,
},
["Himmlische Echos"] = {
1253415,
1256312,
},
["Meistert die Dunkelheit"] = {
1253590,
1253591,
1253827,
},
["Rasche Auslöschung"] = {
1253668,
},
["Andersweltlicher Fokus"] = {
1253817,
},
["Strahlende Zerstreuung"] = {
1253864,
1255503,
1282790,
},
["Leichenblüte"] = {
1253850,
},
["Lanze des Himmels"] = {
1253878,
1263970,
1266620,
1267049,
1286577,
},
["Gleven des Himmels"] = {
1253915,
1253984,
1254076,
1254077,
},
["Tränen von L'ura"] = {
1254250,
1254257,
1254258,
1254259,
1254262,
},
["Leerennarbenauslöschung"] = {
1254561,
1254769,
},
["Schwarze Flut"] = {
1254635,
1263253,
1263255,
1263256,
1285719,
1287074,
},
["Donnernder Brunnen"] = {
1254642,
1254644,
},
["Verschlingende Nova"] = {
1254856,
},
["Entropischer Blitz"] = {
1254928,
},
["Strahlende Narbe"] = {
1255310,
1257746,
1277597,
},
["Eifernder Hammer"] = {
1255452,
},
["Drohende Gerechtigkeit"] = {
1255466,
1255469,
},
["Kreuzfahrersturm"] = {
1255567,
},
["Alchemieexperiment eines Studenten"] = {
1255598,
},
["Strahlende Morgendämmerung"] = {
1255627,
},
["Versengendes Strahlen"] = {
1255738,
1255739,
1258599,
1258603,
1258606,
1273073,
1276639,
},
["Strahlender Sonnenstein"] = {
1255947,
},
["Begrüßt das Ende"] = {
1256294,
1256309,
},
["Massenbeschleunigung"] = {
1256295,
},
["Leerenfallmeteor"] = {
1256304,
1256305,
},
["Weltenmörder"] = {
1256353,
1256618,
1256619,
},
["Lichtgesegneter Bolzen"] = {
1256559,
},
["Glanz der Rechtschaffenen"] = {
1257064,
},
["Leuchtpartikel"] = {
1257320,
1257323,
1257325,
},
["Blendendes Strahlen"] = {
1257367,
1257618,
},
["Göttliche List"] = {
1257613,
},
["Splittereruption"] = {
1257737,
},
["Litanei des lichtblinden Zorns"] = {
1263727,
},
["Leuchtfeuer des lichtblinden Zorns"] = {
1263725,
},
["Strahlende Leuchtkugel"] = {
1258423,
1258424,
1258425,
1258427,
},
["[DNT]Light Infused"] = {
1258664,
},
["Strom der Heiligen Pein"] = {
1258853,
},
["Zedschock!"] = {
1259087,
},
["Verschlingender Blitz"] = {
1259218,
},
["Kosmische Injektion"] = {
1259291,
},
["Sternenzone"] = {
1259328,
},
["Jagdschneise"] = {
1259431,
},
["Schatten des himmlischen Requiems"] = {
1264325,
1268775,
},
["Edikt des Wächters"] = {
1260763,
1260826,
1260832,
},
["Ende des Lichts"] = {
1284699,
},
["Innewohnendes Licht"] = {
1261160,
},
["Windgepeitschter Sturzflug"] = {
1261345,
1261346,
},
["Rüstung der Seelen"] = {
1261414,
},
["Lichtblütensalve"] = {
1261419,
},
["Der Leere hingeben"] = {
1261423,
1261442,
},
["[DNT] RP Approach - Clone Attack"] = {
1261471,
},
["Herrschaft der Gefallenen"] = {
1261460,
},
["Heiliger Tod"] = {
1261555,
},
["Tithe"] = {
1333146,
},
["Verdunkelt"] = {
1262055,
},
["Heiliger Einschlag"] = {
1289366,
},
["Dunkle Konstellation"] = {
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
["Gekonnter Lichtblütenbeschuss"] = {
1262709,
},
["Ausbrechendes Lichtecho"] = {
1262736,
},
["Harziger Untergang"] = {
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
["Infusion des Dämmergespensts"] = {
1263446,
},
["Speiende Blüte"] = {
1263628,
1271385,
},
["Ins Licht gehen"] = {
1263782,
},
["Heiliges Echo"] = {
1263785,
1266724,
},
["Endloser Schimmer"] = {
1263787,
},
["In Sonnenlicht geboren"] = {
1263920,
1264050,
},
["Letztes Licht"] = {
1305425,
1305427,
1311977,
},
["Ewige Eierschale"] = {
1264144,
},
["Bombing Run Complete: Vehicle Exit [DNT]"] = {
1264312,
},
["Luzifarns Leuchtfeuer"] = {
1264354,
},
["Kosmisches Crescendo"] = {
1264948,
},
["Strahlender Befehl"] = {
1264966,
1264969,
},
["Blitzschritt"] = {
1265008,
},
["Blendender Ausbruch"] = {
1265317,
1265320,
},
["Blütendorn"] = {
1265326,
},
["Entweihter Morast"] = {
1265329,
},
["Geweihter Morast"] = {
1265370,
},
["Heimtückischer Schimmer"] = {
1265511,
},
["Zum Licht geführt"] = {
1265595,
},
["Netherentropie"] = {
1265941,
},
["Gleve des Himmels"] = {
1266592,
},
["Widerhallende Leerenexplosion"] = {
1266333,
1266341,
},
["Heilige Schrift"] = {
1266394,
},
["Schrift entzünden"] = {
1266407,
},
["Gespiegeltes Verwunden"] = {
1269218,
1269220,
1271956,
},
["Lichtentzug"] = {
1266808,
1266809,
1266810,
1266897,
},
["Stellarimplosion"] = {
1266898,
1266903,
},
["Ruhm der Vorhut"] = {
1267228,
1269142,
1269175,
},
["Vorhut"] = {
1268810,
},
["Leerenschildabstoßung"] = {
1268837,
},
["Kosmisches Kreischen"] = {
1268948,
},
["Diabolischer Blick"] = {
1269885,
1269886,
1269892,
},
["Griff des Kosmos"] = {
1270011,
},
["Kontrollierte Verzehrung"] = {
1270580,
1270582,
},
["Missgestaltete Barriere"] = {
1270697,
},
["Kollabierende Konvergenz"] = {
1270887,
1270888,
},
["Sternensplittereinschlag"] = {
1270921,
1283590,
},
["[DNT] Player Immune"] = {
1271018,
},
["Leerengebundener Himmel"] = {
1271041,
1271042,
1271043,
1271046,
1271052,
},
["Leerenverschlinger"] = {
1271193,
1271197,
},
["Kernbelastung"] = {
1271511,
},
["Zorn der Sterne"] = {
1271663,
},
["Entropischer Regen"] = {
1281957,
},
["Geweihte Berührung"] = {
1271945,
},
["Energieerhaltung"] = {
1272308,
},
["Konzentrierter Ausbruch"] = {
1272320,
},
["Entfaltetes Potenzial"] = {
1272326,
},
["Worte des Weisen"] = {
1272352,
},
["Einsicht des Propheten"] = {
1272359,
},
["Entfaltende Vision"] = {
1272363,
},
["Eifernder Geist"] = {
1272380,
1272423,
1272425,
1276243,
1276476,
1276713,
1276719,
},
["Ein Blick in den Abgrund"] = {
1272416,
},
["Leerenrausch"] = {
1272422,
1272778,
},
["Seelengeschmiedete Klingen"] = {
1272432,
},
["Kosmischer Glockenschlag"] = {
1272479,
},
["Heilige Inbrunst"] = {
1272666,
},
["Einzelne Hiebe"] = {
1272770,
},
["Verbessertes Verschlingen"] = {
1272817,
},
["Versengter Geist"] = {
1272832,
},
["Umbraklinge"] = {
1272842,
},
["Kronsteiggreif"] = {
1272853,
},
["[dnt] Dispel Magic Visuals"] = {
1272938,
},
["12.0.0 [BEH] Holy Bolt Volley - IGC"] = {
1272992,
},
["Requiem des Todes"] = {
1273158,
1273375,
1286915,
},
["Dimensionsbande"] = {
1276062,
},
["Morgenfeueratem"] = {
1276247,
1276373,
},
["Reintegration"] = {
1276276,
1276278,
1276369,
1276435,
1276440,
},
["Strahlenkranz der Morgenraserei"] = {
1276399,
1276427,
1276436,
1276468,
1276470,
},
["Das letzte Licht"] = {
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
["Himmel & Hölle"] = {
1276524,
1276525,
1276526,
1276527,
1287445,
},
["Dimensionsbruch"] = {
1276529,
1276531,
},
["Göttliche Weihe"] = {
1276981,
1276982,
1287730,
1287733,
1287734,
},
["Banner aufsammeln"] = {
1277040,
},
["Zerschlissenes Banner"] = {
1277041,
},
["Bannerplatzierung"] = {
1277100,
},
["Bannerzelle durch Funktion gewählt"] = {
1277111,
},
["Bannerzellenbeschwörung"] = {
1277113,
},
["Platziertes Banner"] = {
1277188,
},
["Benthars scharlachrote Spitze"] = {
1278765,
1287462,
},
["[DNT] Chloe Test 2"] = {
1278889,
},
["Sandsteinpanzer"] = {
1279185,
1280163,
},
["Den Kosmos nutzen"] = {
1279247,
},
["Pilzgebräu"] = {
1279443,
},
["Iris der Auslöschung"] = {
1279463,
1280914,
1282016,
1282017,
1286407,
},
["Rune der leerenberührten Kugeln"] = {
1279596,
1286716,
1286721,
},
["Rune der Selbstheilung"] = {
1287908,
},
["Rune der leerenbesudelten Hülle"] = {
1287955,
},
["Rune der Echos"] = {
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
["Dunkle Schmelze"] = {
1281123,
1281131,
1281194,
},
["Kritikalität"] = {
1281178,
1281184,
1284702,
},
["Blitzsturzflug"] = {
1281605,
},
["Sengende Pein"] = {
1281657,
},
["Der Abyssische Sturz"] = {
1282004,
1282006,
1282008,
},
["Der Düsterbrunnen"] = {
1282027,
1282028,
},
["In den Düsterbrunnen"] = {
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
["Blick von Ula'tek"] = {
1282080,
},
["Blühender Ausbruch"] = {
1282162,
},
["Leerenkerne"] = {
1282246,
},
["Kosmische Spaltung"] = {
1282249,
1282372,
1282390,
},
["Geladener Kern"] = {
1282269,
1282373,
1282375,
},
["Kernernte"] = {
1282412,
1282423,
1282425,
1282428,
1284580,
},
["Verachtung des Wächters"] = {
1282750,
1282751,
},
["Lichtdetonation"] = {
1282868,
},
["Fragmentierter Lichtsplitter"] = {
1283379,
},
["Bloodsoaked FX"] = {
1284653,
},
["Eliminierungsprisma"] = {
1284931,
},
["Eliminierung"] = {
1284932,
1284934,
1286276,
},
["Eliminierungsmatrix"] = {
1284933,
},
["Grausige Symphonie"] = {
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
["Göttliche Strafe"] = {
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
["Schwarzer Schleier"] = {
1285685,
},
["Ewigkeit von Midnight"] = {
1285722,
1285723,
},
["Überlastungsladung"] = {
1285827,
},
["Erinnerungen an Alleria"] = {
1286142,
1286143,
},
["Segen des Elans"] = {
1286273,
},
["[DNT] March of Time"] = {
1286615,
1286616,
},
["[DNT] Void Torch"] = {
1286633,
},
["Geliehene Macht des Geschichtenerzählers"] = {
1286661,
},
["Endlose Mitternacht"] = {
1287447,
},
["Rune des Nachklangs"] = {
1287663,
1287665,
},
["Abgetrennte Woge"] = {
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
["Abbeißen"] = {
1290110,
},
["[DNT] Domanaar Boss - Escape"] = {
1291073,
},
["Strahlungsschild"] = {
1294857,
},
["Leerenschilde"] = {
1293851,
},
["Gravitationsfesseln"] = {
1293567,
},
["Kosmische Verbindungen"] = {
1294041,
},
["Wirbelnder Quasar"] = {
1294750,
1294751,
},
["Schwärmende Sande"] = {
1292992,
1292993,
},
["Entführungsvortex"] = {
1293219,
1293220,
},
["Verschlingendes Sperrfeuer"] = {
1293243,
},
["Wiederherstellender Ausfluss"] = {
1293274,
1293280,
},
["Galaktische Schockwelle"] = {
1294951,
},
["Schallender Ruf"] = {
1294861,
},
["Fallender Stern"] = {
1295133,
},
["Essenz wiederherstellen"] = {
1295134,
1295164,
},
["Massenschild"] = {
1295136,
},
["Galaktischer Umbruch"] = {
1295460,
},
["Galaktische Rückstände"] = {
1295465,
},
["Leerenbeschleuniger"] = {
1295475,
1295477,
},
["Hinderlicher Schlag"] = {
1295601,
},
["Nebelbombardement"] = {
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
["Sengendes Lichtholz"] = {
1296735,
},
["Sengender Lichtschlag"] = {
1296876,
1296979,
},
["Strahlender Pfeil"] = {
1296960,
1300187,
},
["Beherrschung Dunkler Materie"] = {
1299498,
},
["Machtwort: Schild (Entfaltende Vision)"] = {
1300008,
},
["Unerbittlicher Erlass"] = {
1300662,
},
["Lichtbolzensalve"] = {
1301834,
},
["Göttliche Strahlen"] = {
1303188,
},
["Tortollan Eating Fish [DNT]"] = {
1304482,
},
["Göttliche Macht"] = {
1305230,
},
["Erneuerter Elan"] = {
1306118,
},
["Göttliche Macht: Sturm"] = {
1306159,
},
["Leerenschleiervernichtung"] = {
1307283,
1307323,
},
["Hitziger Ansturm"] = {
1307540,
1312373,
},
["Hymne der Unverwüstlichen"] = {
1307441,
1307523,
1307524,
},
["Schildfragment des Lichtbringers"] = {
1309526,
1309682,
},
["Gerechtigkeit des Lichts"] = {
1309766,
1309782,
},
["Leuchtende Phönixklinge"] = {
1310255,
1310258,
},
["Jan'alais Licht"] = {
1312018,
},
["Göttliche Klingen"] = {
1312377,
1312379,
1312382,
},
["Heilige Anmut"] = {
1313377,
1313427,
1313430,
},
["Aura der Autorität"] = {
1316391,
},
["Heiliger Sturm"] = {
1316510,
1316512,
},
["Göttliches Stampfen"] = {
1316821,
},
["Welle der Überzeugung"] = {
1316822,
1316823,
1316824,
1316854,
},
["Zorniges Gebet"] = {
1317884,
},
["Rechtschaffener Pfad"] = {
1318019,
},
["Aegis der Blutritter"] = {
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
["Rune der kritischen Masse"] = {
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
