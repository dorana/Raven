local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Descarga de Escarcha de las Eras"] = {
11,
},
["Cadenas de hielo"] = {
113,
512,
22744,
22745,
29991,
39268,
45524,
53534,
58464,
61077,
65173,
65174,
66020,
72171,
79899,
96294,
283558,
304831,
444826,
1256884,
},
["Descarga de Escarcha"] = {
116,
9672,
11538,
12675,
13322,
15043,
15497,
15530,
16249,
17503,
20297,
20792,
20806,
20819,
20822,
21369,
23102,
23412,
24942,
28478,
28479,
29926,
29954,
30942,
31296,
31622,
32364,
32984,
34347,
35316,
36279,
36710,
36990,
37930,
38238,
38534,
38645,
38826,
39064,
40429,
40430,
41384,
41486,
42719,
42803,
43083,
43428,
44606,
44843,
46035,
46987,
49037,
50378,
50721,
55802,
55807,
56775,
56837,
57665,
57825,
58457,
58535,
59017,
59251,
59280,
59638,
59855,
61087,
61461,
61590,
61730,
61747,
62583,
62601,
63913,
65172,
65807,
68209,
68263,
69274,
69573,
70327,
71318,
71420,
72166,
74277,
74724,
76067,
76508,
79336,
79858,
86912,
90273,
96089,
99117,
99376,
100032,
102266,
109334,
110050,
120149,
121138,
129032,
133063,
133654,
135285,
136952,
138782,
141619,
143854,
144249,
146781,
155360,
162608,
164378,
166465,
166991,
168895,
169824,
169840,
170028,
171858,
176268,
178702,
183081,
188764,
191764,
195063,
201102,
204735,
209851,
211578,
212987,
220138,
222320,
222472,
223329,
227314,
227382,
228597,
},
["Cono de frío"] = {
120,
12557,
12611,
15244,
20828,
22746,
29717,
30095,
34325,
37265,
38384,
38644,
43066,
46984,
58463,
59258,
64645,
64655,
79571,
82488,
85786,
90052,
150452,
162120,
164297,
167668,
167678,
212792,
248347,
279565,
292294,
292297,
343180,
350003,
1289722,
1290633,
},
["Nova de Escarcha"] = {
122,
9915,
11831,
12674,
12748,
14907,
15063,
15531,
15532,
22645,
29849,
30094,
31250,
32192,
32365,
34326,
36989,
38033,
39035,
39063,
43426,
44177,
45905,
46555,
57629,
57668,
58458,
59253,
59995,
61376,
61462,
62597,
62605,
63912,
65792,
68198,
69060,
69571,
71320,
71929,
75062,
76509,
79850,
100033,
107112,
134466,
145532,
155589,
157563,
164067,
164436,
165741,
176276,
176327,
215664,
215904,
218253,
220128,
235235,
},
["Invocar esqueleto"] = {
261,
411195,
},
["Provocar"] = {
263739,
},
["Purificar"] = {
76952,
76953,
},
["Enseña del caos"] = {
1490,
},
["Traslación"] = {
230079,
230081,
230082,
},
["Fogonazo"] = {
177286,
},
["Disparar"] = {
69276,
},
["Toque de la muerte"] = {
460365,
},
["Descarga de Fuego"] = {
94473,
},
["Aliento de Escarcha"] = {
3129,
3131,
16094,
16099,
16340,
21099,
22479,
28524,
29318,
30930,
31688,
43562,
44799,
45065,
45199,
45200,
46802,
46886,
47425,
47842,
48766,
49111,
49317,
49342,
50505,
52973,
54644,
60667,
65248,
66514,
67575,
69151,
69527,
69649,
69771,
69772,
70116,
71386,
73061,
74541,
83385,
95970,
97226,
99744,
105461,
159586,
161459,
161887,
174049,
190780,
201380,
220850,
235612,
},
["Garra de hielo"] = {
3130,
},
["Aliento escalofriante"] = {
3132,
88308,
88322,
163320,
163329,
388925,
394356,
394357,
411012,
},
["Rugido glacial"] = {
3143,
},
["Trabazón helado"] = {
3145,
136177,
188292,
},
["Trampa congelante"] = {
3355,
27753,
31933,
32419,
37368,
41085,
43414,
43415,
43447,
43448,
44136,
55040,
55041,
173866,
203337,
204460,
212365,
278468,
321177,
1219222,
1219224,
1219247,
1219266,
1219321,
1243741,
1271225,
},
["Vapulear"] = {
242323,
300109,
},
["Peste vagante"] = {
184899,
},
["Frío de Safirdrang"] = {
4020,
4307,
},
["Resistencia a la Escarcha"] = {
27534,
28766,
},
["Toque gélido de Trelane"] = {
4320,
},
["Teletransporte"] = {
39700,
},
["Limpiar"] = {
384441,
},
["Toque de la tumba"] = {
111224,
111606,
189233,
189234,
},
["Retén de hielo"] = {
5249,
22856,
71614,
},
["Deflagración"] = {
64626,
65333,
123054,
},
["Congelar"] = {
5276,
16350,
18763,
18798,
27868,
33395,
37871,
38035,
40875,
62469,
127111,
135145,
175426,
175427,
226839,
231596,
},
["Tótem Corriente de sanación"] = {
35199,
65995,
70517,
71984,
75368,
87732,
148819,
237943,
273846,
},
["Colisión de olas"] = {
5403,
},
["Enfriado"] = {
6136,
15850,
18101,
20005,
31257,
137483,
204206,
205708,
287295,
322686,
},
["Escalofrío hediondo"] = {
6873,
},
["Descarga débil de hielo"] = {
6949,
},
["Disparo de Escarcha"] = {
6984,
12551,
18802,
139304,
},
["Pisotón vil"] = {
417640,
},
["Encoger"] = {
54297,
101271,
},
["Burbuja de agua"] = {
7383,
54399,
106079,
144444,
},
["Explotar"] = {
200614,
},
["Invocar a terror de agua"] = {
7855,
},
["Delirio"] = {
233397,
},
["Desenfreno"] = {
139549,
},
["Ventisca"] = {
8364,
12486,
15783,
19099,
20680,
21096,
21367,
25019,
26607,
27618,
29951,
30093,
31266,
31581,
33418,
33624,
33634,
34167,
34183,
34356,
37263,
37671,
38646,
39416,
41382,
41482,
44178,
46195,
47727,
49034,
50715,
56936,
58693,
59278,
59369,
59854,
61085,
62576,
62602,
62706,
64642,
64653,
70362,
70421,
79860,
81165,
100034,
102267,
105486,
109360,
125160,
131555,
135502,
138778,
141379,
141424,
146782,
147431,
162122,
162610,
164428,
165742,
173009,
173010,
183096,
183097,
190356,
190357,
198525,
204737,
204739,
207084,
207087,
216476,
218494,
237326,
245285,
251127,
251682,
263871,
263874,
263881,
271632,
271633,
271634,
276777,
278598,
278599,
278600,
284968,
285101,
287289,
287294,
287296,
303421,
303422,
322685,
322789,
322790,
322793,
327868,
327870,
327875,
335947,
335948,
335951,
335953,
345865,
345866,
345867,
362186,
362193,
374377,
376250,
378899,
378927,
417018,
417026,
429750,
450668,
464337,
464338,
464339,
464932,
1248829,
1286706,
1322912,
},
["Agua pura"] = {
8384,
84037,
},
["Salva de descarga de Escarcha"] = {
8398,
22643,
29923,
29957,
36741,
37262,
38837,
58532,
61594,
62580,
62604,
63758,
69273,
70759,
72905,
81440,
101810,
141425,
141620,
176273,
},
["Bendición de Brazanegra"] = {
8733,
153272,
},
["Escudo"] = {
217727,
308705,
308709,
308717,
},
["Roca"] = {
66248,
},
["Retención de Escarcha"] = {
10017,
},
["Nova de rata"] = {
10018,
},
["Corteza química"] = {
10253,
},
["Granizo"] = {
10734,
10737,
},
["Llamas del Caos"] = {
39055,
},
["Géiser"] = {
10987,
37427,
37478,
40089,
75699,
75700,
91347,
91349,
91350,
94046,
144433,
147572,
147573,
250214,
303693,
303716,
427767,
427768,
427769,
},
["Candelizo"] = {
11131,
62236,
62453,
62460,
63545,
69426,
69428,
92201,
92202,
198545,
263040,
},
["Explosión de hielo"] = {
11264,
15876,
15878,
41579,
76825,
107789,
109869,
109870,
373528,
395905,
395908,
},
["Restauración"] = {
197502,
197504,
},
["Resistencia"] = {
1249542,
},
["Barrera de hielo"] = {
11426,
33245,
69787,
198094,
201565,
262251,
264458,
284882,
414661,
},
["Solidificación gélida"] = {
11836,
76615,
141407,
141410,
},
["Ola de sanación"] = {
76813,
106710,
106711,
},
["Cadena de relámpagos"] = {
368547,
},
["Venas heladas"] = {
12472,
54792,
428329,
},
["Toque escalofriante"] = {
12529,
12531,
18146,
35188,
38240,
46744,
46745,
221567,
285215,
287644,
287657,
287993,
288536,
288562,
289943,
324501,
},
["Flaqueza"] = {
1241946,
1254762,
},
["Armadura de Escarcha"] = {
12544,
12556,
15784,
18100,
31256,
77977,
79865,
122950,
164068,
165743,
198470,
198473,
211582,
},
["Choque de Escarcha"] = {
12548,
15089,
15499,
19133,
21030,
21401,
22582,
23115,
29666,
34353,
37332,
37865,
38234,
39062,
41116,
43524,
46180,
79925,
196840,
},
["Pisotón"] = {
64639,
64652,
223082,
},
["Drenar vida"] = {
1214949,
},
["Salva de descarga de escarcha"] = {
12737,
269770,
270089,
277137,
322493,
328667,
333623,
333624,
340794,
351174,
405361,
405362,
457334,
1216910,
},
["Destrozar"] = {
77715,
109331,
109393,
135146,
137709,
206938,
231582,
304231,
1246949,
1313456,
},
["Explosión de Fuego"] = {
148112,
},
["Aspersión"] = {
13586,
21790,
79566,
},
["Trampa de hielo"] = {
13809,
13810,
41086,
63487,
71249,
71647,
102977,
132723,
135309,
162761,
},
["Resguardo contra la Escarcha"] = {
15044,
25641,
320802,
},
["Aluvión"] = {
44614,
228354,
228596,
228671,
228672,
228673,
284858,
284860,
},
["Aura de inmolación"] = {
1225155,
},
["Viento de escalofríos"] = {
15849,
},
["Empalar"] = {
104019,
},
["Cristalizar"] = {
48179,
122244,
},
["Explosión de Escarcha"] = {
18276,
29879,
44872,
45201,
45203,
60814,
71361,
72123,
177573,
209919,
216296,
216304,
},
["Forma de las Sombras"] = {
34205,
},
["Congelación apresurada"] = {
16803,
61170,
61968,
61969,
61990,
62148,
64141,
64175,
77699,
77711,
77712,
77716,
93159,
136124,
175433,
175434,
175436,
175437,
175664,
261182,
268337,
275809,
288788,
368541,
368543,
368544,
379993,
379994,
386995,
386999,
387002,
387004,
},
["Tumba de hielo"] = {
16869,
29670,
69675,
69712,
70157,
71330,
104448,
104449,
104451,
133636,
211589,
303747,
},
["Garra congelante"] = {
17010,
17011,
},
["Invocar elemental de agua"] = {
31687,
361069,
372332,
417486,
},
["Disminuir coste de maná: Escarcha"] = {
17914,
},
["Nova de escalofrío"] = {
18099,
36148,
},
["Adrenalina ardiente"] = {
262666,
262681,
262690,
304010,
},
["Invocar tótem de hielo"] = {
18975,
},
["Escarcha"] = {
18977,
43569,
396252,
396253,
396254,
},
["Tótem de hielo"] = {
18978,
},
["Descarga tormentosa"] = {
38032,
217742,
},
["Oleada"] = {
287562,
371422,
},
["Terremoto"] = {
237950,
},
["Escalofrío gélido"] = {
152048,
},
["Sumergir"] = {
234231,
241433,
241434,
387585,
},
["Tormenta de maná"] = {
21097,
243751,
243903,
243920,
243921,
243922,
243923,
},
["Escalofrío"] = {
21098,
28547,
55699,
62381,
202065,
243805,
428646,
},
["Bola de nieve"] = {
44858,
118338,
121291,
},
["Poder de Escarcha"] = {
43576,
},
["Poderío invernal"] = {
21930,
},
["Haz azul"] = {
72598,
87967,
},
["Poder del linaje: azul"] = {
22290,
22559,
39037,
},
["Descarga de hielo"] = {
22357,
28522,
28526,
31249,
33463,
430010,
1258436,
1277180,
},
["Mareas Vivas"] = {
22419,
90399,
90914,
130824,
224687,
},
["Inmersión"] = {
22420,
},
["Géiser monumental"] = {
22422,
453484,
},
["Nova de hielo"] = {
22519,
47772,
56935,
64919,
66309,
66346,
157997,
293985,
},
["Invocar hidrizo"] = {
22714,
},
["Hidropropulsión"] = {
22715,
},
["Furia de los Lobo Gélido"] = {
159242,
},
["Lanzar roca"] = {
282431,
},
["Aflicción del linaje: azul"] = {
23153,
},
["Marca de Escarcha"] = {
23182,
23184,
209948,
212531,
212587,
212646,
212649,
212738,
213624,
220104,
233195,
},
["Aura de Escarcha"] = {
23186,
28531,
55799,
70084,
71387,
},
["Quemadura de Escarcha"] = {
23187,
23189,
80336,
80338,
},
["Tótem Corriente de sanación corrupto"] = {
23422,
32135,
},
["Energía helada"] = {
24405,
},
["Debilitar"] = {
139966,
140046,
},
["Niebla envolvente"] = {
231605,
},
["Miedo de Halloween"] = {
25022,
25023,
},
["Aura de la Naturaleza"] = {
25043,
},
["Tumba de Escarcha"] = {
42672,
48400,
},
["Congelación víscida"] = {
25937,
},
["Soledad del enigma"] = {
26132,
},
["Haz ocular"] = {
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
["Excavar"] = {
1304972,
},
["Bloque de hielo"] = {
27619,
36911,
41590,
45438,
65802,
121548,
145533,
172987,
211011,
211014,
251345,
262192,
271527,
290049,
304344,
304463,
322683,
341857,
413889,
418647,
424487,
428944,
1295916,
},
["Carga negativa"] = {
440390,
},
["Ascensión"] = {
386733,
},
["Invocar a Ventisca"] = {
28560,
},
["Tunda exánime"] = {
60924,
},
["Disparar arco"] = {
74278,
},
["Veneno escalofriante"] = {
29290,
29291,
},
["Bruma de Escarcha"] = {
29292,
105464,
},
["Flecha de Escarcha"] = {
29502,
35964,
35965,
38942,
38952,
44639,
47059,
56095,
59897,
84465,
},
["Ciclón"] = {
203562,
},
["Armadura elemental"] = {
29718,
34880,
},
["Sobrecarga"] = {
394597,
},
["Magia inestable"] = {
157976,
157978,
},
["Ventisca circular"] = {
29952,
},
["Lanza de hielo"] = {
30455,
43427,
43571,
44176,
45906,
46194,
46588,
49906,
54261,
79859,
81167,
100035,
105287,
105313,
105316,
106740,
162609,
195064,
211581,
228598,
247067,
250184,
267253,
279567,
284871,
284874,
304235,
343175,
},
["Moco pegajoso"] = {
278814,
},
["Escalofrío de Norgannon"] = {
30609,
},
["Danza de hojas"] = {
391374,
391378,
1227059,
1241306,
},
["Nova de las Sombras"] = {
34725,
},
["Descarga de agua"] = {
31012,
32010,
32011,
34425,
37054,
37138,
37252,
38669,
39412,
42561,
42574,
46983,
56862,
60869,
61375,
64954,
68178,
73555,
76535,
76720,
78801,
78926,
79054,
83669,
85209,
85211,
87180,
99733,
101104,
122890,
122912,
124654,
124854,
125995,
139231,
139251,
155585,
168092,
168286,
173165,
195232,
215870,
218239,
222692,
225514,
228488,
241033,
244844,
262958,
270603,
274731,
275574,
275847,
277822,
278219,
281420,
284288,
289647,
299746,
303299,
317249,
342765,
371584,
373483,
377338,
390988,
394959,
426731,
428263,
458278,
461884,
1250127,
1250128,
1259148,
1295638,
},
["Golpe de agua"] = {
31275,
107046,
1297602,
},
["Fresco de Bruma de Sangre"] = {
31280,
},
["Espíritu feral"] = {
469330,
469331,
},
["Reparar"] = {
308716,
},
["Descarga acuática"] = {
31707,
147398,
180448,
218437,
226840,
355225,
},
["Congelación"] = {
31932,
231412,
401297,
},
["Tótem de aire corrupto"] = {
32137,
},
["Rebote"] = {
230672,
},
["Ice Cast Visual"] = {
32992,
},
["Fire Cast Visual"] = {
32993,
},
["Consumir esencia"] = {
79213,
79224,
},
["Sacudida de Escarcha"] = {
33528,
38142,
58025,
},
["Lluvia de caos"] = {
40948,
220943,
},
["Unirse"] = {
92042,
},
["Orbe Arcano"] = {
213316,
213326,
213510,
213511,
213519,
213565,
215455,
215456,
},
["Forma de Escarcha"] = {
34202,
},
["Forma de Fuego"] = {
34203,
},
["Forma Arcana"] = {
34204,
},
["Toque de Escarcha"] = {
34214,
160693,
},
["Salva de descarga de agua"] = {
34449,
37924,
38335,
38623,
54241,
59266,
59521,
147344,
245142,
275853,
275861,
277823,
290084,
303284,
304187,
304822,
458161,
},
["Tierra gélida"] = {
34571,
},
["Círculo de Escarcha"] = {
34740,
34746,
},
["Toque congelante"] = {
34752,
},
["Círculo congelante"] = {
34779,
34787,
69574,
141383,
},
["Escudo de agua"] = {
34828,
37432,
276774,
277976,
412687,
},
["Bloque de hielo de Ravandwyr"] = {
34973,
},
["Flema de agua"] = {
35008,
40086,
147425,
244808,
260652,
260654,
473200,
},
["Ataque de Escarcha"] = {
35263,
39087,
45195,
},
["Sangre gélida"] = {
35317,
245520,
245532,
245586,
256356,
},
["Estasis"] = {
36527,
},
["Chorro de agua"] = {
35499,
35735,
37250,
39207,
40141,
76794,
89909,
110262,
118081,
131544,
131801,
135029,
138437,
138438,
167190,
181270,
224556,
226838,
231598,
258744,
396615,
456723,
1258901,
1260637,
1268562,
1271458,
1272287,
1281951,
},
["Llama fría"] = {
35848,
69138,
69140,
69146,
71580,
72701,
72702,
72703,
72704,
72705,
102466,
},
["Salpicadura de agua"] = {
36005,
67403,
118034,
171107,
},
["Nova de caos"] = {
179057,
190246,
222826,
292224,
344867,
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
["Crecimiento"] = {
356305,
},
["Profanación"] = {
418265,
418266,
},
["Explosión de muerte"] = {
92490,
},
["Alma helada"] = {
36786,
38843,
},
["Choque eléctrico"] = {
244554,
},
["Marca de muerte"] = {
455863,
},
["Aura de la Muerte"] = {
37131,
},
["Chorro"] = {
37433,
42584,
42835,
179503,
263536,
},
["Explosión elemental"] = {
37462,
117014,
159544,
344645,
429674,
447427,
463638,
465717,
1295952,
},
["Sumersión"] = {
172189,
172190,
172191,
},
["Explosión de Caos"] = {
76674,
76681,
},
["Maremoto"] = {
37730,
62654,
62936,
192801,
233970,
233971,
233976,
233977,
233996,
234186,
258736,
258738,
},
["Sepultura de agua"] = {
37850,
38023,
38024,
38025,
38028,
38049,
},
["Explosión de Sepultura de agua"] = {
37852,
},
["Liquid Blast Visual"] = {
37993,
},
["Escudo viscoso"] = {
38026,
},
["Marca de Hydross"] = {
38215,
38216,
38217,
38218,
38231,
40584,
},
["Tumba de agua"] = {
38235,
45574,
50732,
59261,
},
["Nova de agua"] = {
38237,
372495,
397337,
456716,
},
["Fuerza del oleaje"] = {
38353,
38357,
38358,
76133,
76155,
267977,
276042,
276068,
280403,
280404,
428952,
454519,
},
["Bendición de las Mareas"] = {
38449,
},
["Ataque Estigma de Escarcha"] = {
38617,
54609,
},
["Proc de Estigma de Escarcha"] = {
54608,
153614,
},
["Destrucción de Escarcha"] = {
38649,
},
["Cuchilla vil"] = {
418256,
418257,
},
["Aliento Arcano"] = {
56272,
56279,
60072,
61079,
},
["Inestabilidad elemental"] = {
411127,
},
["Toque frío"] = {
39230,
},
["Rachas de viento"] = {
198134,
199446,
},
["Lanzar guja"] = {
188667,
211813,
1222967,
},
["Escudo de marea"] = {
39872,
},
["Ráfaga de marea"] = {
39878,
286998,
356225,
356260,
397889,
},
["Trampa de Escarcha de Rizzle"] = {
39900,
39902,
},
["Deflagración de espinazo de agujas"] = {
39968,
},
["Fuego demoníaco"] = {
1232640,
1232704,
},
["Invocar géiser"] = {
40091,
75722,
},
["Ola aplastante"] = {
55909,
68828,
78802,
79539,
191919,
216504,
216507,
216517,
232827,
236549,
},
["Lanza de Espíritu"] = {
40157,
},
["Cadenas del Espíritu"] = {
40175,
},
["Salva de espíritu"] = {
40314,
},
["Escudo de espíritu"] = {
40322,
},
["Golpe de espíritu"] = {
40325,
},
["Nova azul"] = {
40333,
},
["Embate de caos"] = {
197599,
},
["Granada de Escarcha de Rizzle"] = {
40525,
},
["Granada de Escarcha de Rizzle (auto)"] = {
40590,
},
["Salto helado"] = {
40727,
258677,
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
["Aura centelleante: Escarcha"] = {
40896,
},
["Equilibrio de poder"] = {
1290872,
},
["Demencia"] = {
139382,
},
["Hipotermia"] = {
41425,
96332,
212307,
228322,
},
["Escalofríos"] = {
41631,
},
["Zancada tenebrosa"] = {
41632,
},
["Jinete decapitado - Dim Fire"] = {
42154,
},
["Ram - Knockup Trap"] = {
42159,
},
["Ram - Slowdown Trap"] = {
42160,
},
["Ram Slowdown Trap Effect"] = {
42161,
},
["Protección"] = {
406435,
},
["Jinete decapitado - Fire Extinguish (guard)"] = {
42228,
},
["Sofocar llamas"] = {
42484,
},
["Invocar elemental de hielo"] = {
42618,
},
["Ejército de muertos"] = {
362862,
},
["Invocar tumba de Escarcha"] = {
42714,
},
["Llamas caóticas"] = {
240213,
},
["Cosmetic - Ready Spell Directed State (Frost)"] = {
43085,
},
["Quebrantahuesos"] = {
1299495,
},
["Golpe de Escarcha"] = {
43568,
49143,
60951,
66047,
79895,
172742,
213793,
222026,
},
["Mirada fría"] = {
43594,
43613,
},
["¡Eres un zombi!"] = {
43869,
},
["La pelota rebota"] = {
44014,
},
["Descarga de Escarcha desdichada"] = {
44504,
},
["Relámpagos viles"] = {
66528,
67888,
},
["Dedos de Escarcha"] = {
44544,
126084,
},
["Erupción vil"] = {
211881,
},
["Golpe letal"] = {
196752,
},
["Golpe sangriento"] = {
240939,
},
["Energía negativa"] = {
230329,
},
["Bofetada de frío"] = {
46198,
},
["Explosión amarga"] = {
46406,
60542,
},
["Escalofrío de granizo"] = {
46576,
},
["Aura gélida"] = {
46542,
236589,
236590,
373817,
},
["Escarcha letal"] = {
46579,
46629,
},
["Guadaña de Escarcha"] = {
207230,
},
["Bola de Fuego de Dragón"] = {
46900,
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
386992,
392281,
397048,
415055,
466560,
},
["Aliento de vermis de escarcha"] = {
47421,
},
["Gran azul"] = {
47438,
},
["Helada mental"] = {
47528,
53550,
173047,
},
["Nube helada"] = {
47563,
47574,
47579,
47594,
60020,
},
["Potenciar arma de runas"] = {
47568,
392962,
392963,
1230959,
1231100,
},
["Congelado"] = {
79335,
82772,
134334,
159257,
159283,
159350,
174050,
174955,
207074,
212647,
251709,
285704,
285708,
287490,
289963,
295807,
298018,
314884,
335952,
372517,
373022,
373593,
373933,
390532,
466571,
1259638,
},
["Freezing Cloud Periodic (Left)"] = {
47590,
},
["Freezing Cloud Periodic (Right)"] = {
47592,
},
["Cadenas de cristal"] = {
47698,
50997,
57050,
},
["Pincho de hielo"] = {
47729,
56937,
441382,
},
["Púa de cristal"] = {
57616,
},
["Frío intenso"] = {
48095,
464340,
464341,
466326,
},
["Aliento de Fuego de cristal"] = {
48096,
57091,
},
["Asolar"] = {
1264082,
1264084,
},
["Exánime nato"] = {
287081,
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
314864,
315937,
},
["Cañón de hielo"] = {
49315,
49316,
},
["Explosión de mina de proximidad"] = {
49321,
},
["Prisión de hielo"] = {
49333,
},
["Lanzar bola de nieve"] = {
175261,
175262,
1235404,
},
["Rayo de hielo"] = {
49549,
59211,
299748,
299801,
},
["Toque helado"] = {
49723,
50349,
52372,
53549,
55313,
55331,
59011,
59131,
60952,
66021,
67718,
69916,
79897,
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
["Púa de hielo"] = {
50094,
54532,
57454,
69134,
},
["Ice Spike Trigger"] = {
50097,
},
["Golpe de vapor"] = {
419771,
},
["Cuchilla de hielo"] = {
50401,
51714,
},
["Arma Congelamiento"] = {
50484,
61166,
},
["Fragmento de hielo"] = {
50578,
55046,
61269,
166869,
169384,
258076,
298021,
298246,
375950,
376885,
},
["Roca de hielo"] = {
54673,
386222,
386264,
406432,
406434,
},
["Estalagmitas de hielo"] = {
50597,
},
["Ruptura de maná"] = {
203704,
},
["Crear copo de nieve"] = {
50719,
},
["Bomba de Escarcha"] = {
51103,
69845,
69846,
70521,
76682,
},
["Bomba de tiempo"] = {
177618,
},
["Máquina de matar"] = {
51124,
438833,
1250715,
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
["Torrente helado"] = {
51584,
209692,
},
["Embestir"] = {
93492,
},
["Domadora de elementos Dagoda: canal de Escarcha"] = {
51754,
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
["Crecimiento cristalino"] = {
309456,
},
["Explosión de viento frío"] = {
191038,
},
["Tajo de hielo"] = {
51878,
},
["Fragmentos pulsantes"] = {
52117,
52118,
},
["Tumba del Sin Corazón"] = {
52182,
},
["El aliento de Har'koa"] = {
52219,
},
["Desvío"] = {
256711,
},
["Supresión de regeneración de salud de vehículo JcJ"] = {
52455,
},
["Carámbano"] = {
148017,
148018,
148019,
148020,
148021,
148022,
159356,
214752,
214753,
214754,
214755,
214756,
1258082,
1258110,
1271155,
1271164,
},
["Dispersar"] = {
123610,
},
["Vientos árticos"] = {
162319,
162320,
},
["Diseminación"] = {
52972,
},
["Absorción frígida"] = {
52979,
52980,
},
["Compulsión de Har'koa"] = {
53004,
},
["Enfoque rúnico"] = {
139497,
},
["Descarga de muerte congelada"] = {
53115,
},
["Disparo de quimera"] = {
171454,
344121,
},
["Trampa para osos"] = {
53432,
},
["Aparecer"] = {
120458,
},
["Aparición de Púa de hielo"] = {
53539,
},
["Frío hambriento"] = {
53570,
61058,
79092,
},
["Explosión de agua"] = {
54237,
59520,
90524,
148111,
172186,
241509,
267969,
270811,
299747,
388944,
389401,
400078,
414038,
449709,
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
["Burbuja protectora"] = {
54306,
},
["Ráfaga"] = {
54379,
},
["Muro de agua"] = {
301802,
},
["Garras de hielo"] = {
54632,
},
["Pies fríos"] = {
54687,
},
["Aliento de Tormenta de Escarcha"] = {
54689,
92380,
95725,
},
["Marea de hielo"] = {
54996,
},
["Fiebre de Escarcha"] = {
55095,
67719,
67767,
69917,
195617,
195621,
},
["Avalancha"] = {
55216,
69455,
165424,
207150,
219542,
219553,
219691,
237057,
237059,
237063,
237375,
237376,
258084,
258085,
258087,
285254,
287565,
287585,
288262,
288263,
288284,
386295,
419980,
420124,
},
["Impacto de porrazo"] = {
55295,
},
["Flema de Escarcha"] = {
55510,
55511,
57833,
57834,
201493,
},
["Disparo gélido"] = {
55736,
},
["Arremetida escalofriante"] = {
55756,
},
["Chispazo"] = {
368430,
},
["Vórtice"] = {
147304,
147305,
147308,
147321,
},
["Orbe de Escarcha"] = {
55889,
},
["Hielo fragmentado"] = {
56377,
},
["Vientos helados"] = {
56716,
},
["Vendaval"] = {
183274,
183277,
183290,
183292,
},
["Zarcillos de Escarcha"] = {
56925,
},
["Cuerno de invierno"] = {
362079,
},
["Mordisquielo"] = {
57456,
61572,
68246,
201957,
220107,
227592,
395797,
1263716,
1265400,
},
["Exterminar"] = {
441378,
441416,
441424,
441426,
447954,
},
["Congelación profunda"] = {
58534,
70380,
70381,
73986,
79130,
79465,
81429,
162614,
176278,
247684,
341936,
341937,
354629,
354631,
354635,
354638,
354639,
361158,
389762,
391026,
391035,
391068,
},
["Glifo de Cadenas de hielo"] = {
58621,
},
["Helada blanca"] = {
59052,
300701,
1262754,
},
["Salpicadura"] = {
59516,
78542,
141357,
171394,
222475,
241394,
289545,
397886,
417843,
1258121,
},
["Planchazo"] = {
256502,
},
["Mordedura helada"] = {
61186,
},
["Chillido de hielo"] = {
61211,
61881,
},
["Zombi muere"] = {
61454,
},
["Calado"] = {
82762,
171061,
228013,
228209,
296693,
299152,
387359,
},
["Invocar Congelación apresurada"] = {
61970,
61989,
},
["Frío cortante"] = {
62039,
62188,
136917,
136991,
136992,
137579,
356666,
356667,
413331,
},
["Furia de Hodir"] = {
62297,
62533,
},
["Quebradizo"] = {
62382,
214964,
436580,
436581,
1244248,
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
["Ventisquero"] = {
389794,
389823,
389831,
390171,
398722,
398734,
398736,
398738,
433365,
433376,
433377,
433378,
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
["Hacer añicos cofre"] = {
62501,
62502,
65272,
},
["Entereza de Escarcha"] = {
62650,
},
["Flash Freeze Initial Aggro Hodir"] = {
62878,
62879,
},
["Lanza de Escarcha"] = {
63111,
63562,
},
["Congelamiento"] = {
63118,
63563,
72004,
72120,
136922,
136937,
136990,
152041,
152042,
198120,
198121,
233583,
239639,
372514,
378756,
378760,
391419,
396050,
404161,
411308,
463426,
1221389,
},
["Abrazo del invierno"] = {
63136,
63564,
},
["Efecto de agro de Falla caótica"] = {
63576,
},
["Proc de agro de Falla caótica"] = {
63577,
},
["Embestida"] = {
66513,
},
["Mirada protectora de Hodir"] = {
64174,
},
["Explosión sobrecargada"] = {
370454,
},
["Partículas de montículo de nieve"] = {
64615,
},
["Pulverizador de agua"] = {
64619,
},
["Torreta de hielo"] = {
64966,
},
["Torre de Escarcha"] = {
65079,
},
["Escarcha permanente"] = {
65872,
68786,
86081,
86082,
341933,
372736,
},
["Trampa de Escarcha"] = {
65880,
72215,
80018,
128951,
165769,
},
["Persecución de púas"] = {
66181,
},
["Atracción de marea"] = {
286991,
},
["Tajo congelante"] = {
66012,
},
["Frío penetrante"] = {
66013,
1290934,
1295954,
1310662,
},
["Golpe de Escarcha de mano izquierda"] = {
66196,
},
["Insignia Lobo Gélido"] = {
66213,
},
["Reiniciar limpieza"] = {
66508,
},
["Choque vil"] = {
66533,
},
["Colisión monumental"] = {
182359,
235581,
271832,
},
["Aliento ártico"] = {
66688,
66689,
72847,
72848,
},
["Abrasión de Escarcha"] = {
66731,
},
["Ráfaga de Escarcha"] = {
66743,
69168,
69169,
161816,
1313450,
},
["Suelo helado"] = {
66757,
},
["Drenaje de espíritu"] = {
67576,
337709,
},
["Destroy all Frost Patches"] = {
67732,
},
["Picadura de la Muerte"] = {
67808,
67820,
},
["Pisoteado"] = {
289212,
},
["Hacer añicos escombros"] = {
68182,
},
["Misil de agua"] = {
68250,
396783,
},
["Absorber elemental de agua"] = {
68411,
},
["Absorb Water Elemental Channel"] = {
68419,
},
["Forjar hoja gélida"] = {
68774,
},
["Ola escalofriante"] = {
68778,
405412,
405415,
405416,
},
["Semblante congelado"] = {
68780,
68781,
},
["Forjar maza Natoescarcha"] = {
68785,
},
["Tótem Corriente de sanación inestable"] = {
68874,
},
["Nova de agua inestable"] = {
68881,
},
["Invierno sin remordimientos"] = {
68981,
68983,
69781,
163326,
184637,
184639,
196770,
196771,
211793,
283559,
283560,
283561,
362543,
362545,
391934,
391946,
417338,
417411,
417419,
459190,
1233152,
1240265,
1243159,
},
["Teletransporte de cadáver"] = {
69016,
},
["Descarga de friosombra"] = {
69058,
1294811,
1294815,
},
["Esencia de eliminación de hielo"] = {
69084,
},
["Pulso de hielo"] = {
69092,
69099,
},
["Ráfaga de hielo"] = {
69108,
213796,
213807,
},
["Buscar objetivo de Ráfaga de hielo"] = {
69109,
69110,
},
["Escalofrío del trono"] = {
69127,
},
["Aura de Aliento de Escarcha"] = {
69150,
},
["Aura de Ráfaga de Escarcha"] = {
69170,
},
["Púas de hielo"] = {
69184,
76876,
132980,
141416,
},
["Armadura de púas de Escarcha"] = {
69187,
},
["Activar Púas de hielo"] = {
69199,
},
["Lente de congelación 16 criomática"] = {
69202,
},
["Explosión helada"] = {
69232,
69233,
69238,
71376,
71377,
71380,
160089,
160090,
1271074,
},
["Triza de Escarcha"] = {
69245,
69246,
312839,
},
["Deflagración de Escarcha"] = {
69252,
153618,
},
["Segador de almas"] = {
343294,
343295,
362773,
362775,
362777,
448229,
469180,
},
["Lanzar agua"] = {
322891,
331255,
361921,
365330,
365433,
},
["Water Splash (Self)"] = {
69657,
},
["Mini Explosión de Escarcha"] = {
69681,
},
["Bajo cero"] = {
195752,
380154,
},
["Aliento de Pirofrío"] = {
69841,
150101,
150102,
284911,
},
["Helado hasta los huesos"] = {
70106,
195446,
205027,
205766,
216291,
216294,
288980,
386855,
},
["Escalofrío penetrante"] = {
370898,
381773,
431145,
},
["Frío virulento"] = {
70123,
},
["Ventisca potenciada"] = {
70132,
},
["Vínculo oscuro"] = {
139358,
},
["Filoescarcha"] = {
70305,
},
["Golpe glacial"] = {
70292,
71316,
},
["Forjar llama azul"] = {
70367,
},
["Invocar horror desgarbado"] = {
191759,
},
["Lanzamiento de Escarcha"] = {
70452,
},
["Aspersores de Llama fría"] = {
70460,
99286,
},
["Trampa de Llama fría"] = {
70461,
},
["Salva de lanzas de hielo"] = {
70464,
},
["Descarga de escalofrío mortal"] = {
70594,
70599,
},
["Furia de Sindragosa"] = {
70598,
70608,
190778,
},
["Columna de Escarcha"] = {
70702,
70715,
},
["Teletransporte a Martillo de la Luz"] = {
70781,
},
["Efecto de Trampa congelante"] = {
70794,
},
["Ira elemental"] = {
400473,
},
["Teletransporte al Oratorio de los Malditos"] = {
70856,
},
["Teletransporte a la Aguja Superior"] = {
70859,
},
["Teletransporte al Trono Helado"] = {
70860,
},
["Teletransporte a la Guarida de Sindragosa"] = {
70861,
},
["Explosión de escalofrío mortal"] = {
70905,
70906,
357653,
},
["Explosión glacial"] = {
71029,
368640,
424120,
},
["Escalofrío ártico"] = {
71270,
71271,
},
["Orbe congelado"] = {
71274,
71286,
72068,
72082,
72091,
82736,
84714,
84721,
92303,
99250,
195643,
198149,
289308,
362625,
397645,
397709,
397711,
1322163,
1322164,
},
["Explosión vengativa"] = {
71544,
},
["Visual de portal pesadilla"] = {
76714,
},
["Tormenta de nieve"] = {
72034,
198483,
381522,
381706,
},
["Tierra helada"] = {
72090,
335960,
},
["Aura de Trampa de Escarcha"] = {
72217,
80019,
},
["Disparo de hielo"] = {
72268,
},
["Infusión de Escarcha"] = {
72292,
},
["Hielo asesino"] = {
72531,
},
["Oleada de Escarcha"] = {
73014,
},
["Ráfaga helada"] = {
321893,
},
["Tótem de Corriente de maná"] = {
73393,
},
["Escape de vapor"] = {
83382,
83383,
},
["Resguardo de fuego de emergencia"] = {
73668,
},
["Falla del Vacío"] = {
73699,
},
["Acumulación de tormentas"] = {
194912,
211805,
},
["Haz de agua"] = {
74375,
299749,
299800,
304221,
},
["Cosmetic - Ready Spell Directed State (Nature)"] = {
74428,
},
["Trance"] = {
74494,
},
["Invocar espíritu de agua"] = {
74561,
},
["Refrigerar"] = {
232226,
},
["Mirada prismática"] = {
75021,
},
["Tajo"] = {
387238,
},
["Tsunami"] = {
75311,
76045,
76560,
},
["Derribo de tsunami"] = {
75312,
},
["Ascender"] = {
389496,
},
["Marea alta"] = {
75683,
},
["Aspersor"] = {
75690,
90479,
90495,
90497,
120519,
120520,
120521,
120556,
124648,
124651,
124652,
375422,
388941,
1261283,
1261284,
},
["Explosión de burbujas"] = {
75761,
79765,
86412,
220422,
227420,
227434,
256458,
304907,
304908,
389257,
389279,
400864,
400878,
400887,
400889,
},
["Herida ardiente"] = {
346278,
391191,
1222970,
},
["Absorber truenos"] = {
76095,
},
["Escalofrío de la Corona de Hielo"] = {
76251,
76253,
76395,
77812,
77813,
},
["Fuga de agua"] = {
76345,
76347,
},
["Portal a la Fauce Abisal"] = {
76353,
},
["Cohete de agua"] = {
150504,
176028,
},
["Púa de Gahz'rilla"] = {
76525,
},
["Aliento de candelizo"] = {
76533,
},
["Glaciar de Gahz'rilla"] = {
76568,
},
["Maestría: Carámbanos"] = {
76613,
},
["Explosión azur"] = {
403601,
},
["Freeze Solid Missile Visual"] = {
76632,
},
["Quemadura de Caos"] = {
76684,
77128,
},
["Escudo de burbujas"] = {
76790,
76793,
84507,
106720,
147340,
181372,
196031,
200884,
224717,
242533,
382125,
},
["Géiser enfocado"] = {
76797,
76798,
},
["Encantamiento de hielo"] = {
213864,
216389,
},
["Semilla de Caos"] = {
76874,
},
["Haz congelante"] = {
76889,
77055,
78178,
78179,
},
["Prisión antimagia"] = {
76903,
},
["Reino del Caos"] = {
77030,
77061,
77213,
},
["Atadura de burbuja"] = {
77336,
},
["Bomba acuática"] = {
77351,
145206,
145208,
},
["Suministro de aire"] = {
77362,
},
["Portal de Caos"] = {
77607,
},
["Escalofrío cortante"] = {
77760,
77763,
207072,
373678,
373679,
373681,
},
["Corriente de agua"] = {
131950,
181361,
195541,
215666,
},
["Tormenta de relámpagos"] = {
382174,
},
["Filogolpe"] = {
77921,
},
["Lanzar botella azul"] = {
77932,
},
["Lanzar botella verde"] = {
77937,
},
["Cero absoluto"] = {
78201,
78206,
78208,
78223,
206585,
258660,
334693,
372458,
372990,
373004,
377047,
377048,
388008,
396722,
},
["Remolino"] = {
78732,
78733,
167207,
167208,
167210,
168226,
168228,
168229,
394439,
394467,
394475,
456889,
456893,
},
["Haz de burbujas"] = {
78742,
78743,
78744,
93500,
93501,
96996,
96997,
101683,
101684,
106717,
106718,
446222,
1261775,
},
["Imbuido en Escarcha"] = {
78895,
82666,
},
["Torrente"] = {
124935,
195525,
197805,
198495,
201991,
201992,
228514,
267101,
267105,
267110,
267111,
267112,
275849,
1264307,
},
["Fatalidad de agua"] = {
78968,
},
["Cólera de Neptulon"] = {
79091,
},
["Encogimiento"] = {
79129,
},
["Explosión acuática"] = {
79222,
167199,
170874,
},
["Sin Caída de pluma"] = {
79636,
},
["Muerte instantánea"] = {
233218,
},
["Marca de los Zarparrío"] = {
80475,
},
["Salpicadura de mar"] = {
81026,
},
["Crecimiento fúngico"] = {
164717,
},
["Corazón helado"] = {
81430,
235599,
248397,
248406,
281209,
281210,
299819,
342905,
356364,
358109,
},
["Machaque frontal"] = {
82376,
},
["Corazón de hielo"] = {
82665,
82667,
299818,
1247799,
},
["Anillo de Escarcha"] = {
82691,
91264,
96197,
96369,
113724,
136511,
140376,
140384,
221701,
},
["Bomba de agua"] = {
82699,
82700,
},
["Ojo de la tormenta"] = {
295919,
296393,
372963,
},
["Helar"] = {
82746,
92548,
388379,
388459,
},
["Hidrolanza"] = {
82752,
396906,
397801,
397888,
},
["Represalia helada"] = {
82817,
},
["Ráfaga de nubes"] = {
88170,
},
["Vientos espirales"] = {
296389,
},
["Espuma resbaladiza"] = {
83643,
},
["Empapado"] = {
84305,
231770,
241511,
1282404,
1307352,
},
["Empapar"] = {
84306,
375249,
458290,
458292,
},
["Corriente propulsora"] = {
405113,
405125,
},
["Empedrado"] = {
84597,
},
["Viento arremolinado"] = {
84598,
},
["Salva de descarga acuática"] = {
84618,
84623,
},
["Tormenta de granizo"] = {
86367,
258754,
258755,
1286760,
1286762,
1286788,
},
["Viento escalofriante"] = {
84645,
239549,
},
["Pudrir"] = {
1247378,
},
["Hielo líquido"] = {
84915,
84917,
},
["Aura criogénica"] = {
84918,
},
["Vendaval aullante"] = {
217966,
217967,
217968,
},
["Prefight Visual: North"] = {
85532,
},
["Vientos escalofriantes"] = {
85578,
89135,
93163,
198348,
198484,
326788,
},
["Zona de hielo"] = {
86107,
86111,
86122,
},
["Tormenta de hielo"] = {
87470,
91020,
159475,
190203,
190204,
301737,
301742,
376657,
376658,
376659,
393914,
393915,
393917,
397023,
1243575,
1243596,
},
["Puños de Escarcha"] = {
87861,
87899,
87901,
},
["Haz de Escarcha Arcano"] = {
88093,
},
["Flor de Escarcha"] = {
88177,
},
["Asfixiar"] = {
1250129,
1250130,
1250131,
1250132,
1250133,
},
["Sacudida de hielo"] = {
88194,
},
["A contraviento de Altairus"] = {
413319,
},
["Desechos"] = {
220354,
},
["Niebla"] = {
126435,
},
["Invocar vapor"] = {
88831,
},
["Bien armado"] = {
383257,
},
["Golpe de relámpagos apabullante"] = {
89507,
},
["Ciclón de mar"] = {
89530,
},
["Oleaje"] = {
101687,
},
["Golpe lunar"] = {
90439,
},
["Caparazón acuático"] = {
90522,
124653,
},
["Escudo acuático"] = {
90677,
},
["Invocar flor de escarcha"] = {
91302,
},
["¡Agua!"] = {
442366,
},
["Vapor espiral"] = {
92007,
},
["Vapor condensador"] = {
92008,
},
["Vapor congelante"] = {
92011,
},
["Condensación"] = {
171060,
},
["Condensar"] = {
92014,
92018,
92031,
},
["Caparazón endurecido"] = {
1279185,
1280163,
},
["Explosión de frisia"] = {
92441,
},
["Haz de muerte"] = {
134223,
134233,
136172,
136173,
},
["Lanzar botella negra"] = {
92831,
},
["Romance salobre"] = {
92895,
},
["Babosa imbuida"] = {
92917,
},
["Remolino de Escarcha"] = {
93331,
93340,
},
["Embozo helado"] = {
388716,
388717,
},
["Tacto frío"] = {
93381,
},
["Carga de burbujas"] = {
93497,
},
["Crear mezcla de Escarcha"] = {
93505,
},
["Ruptura de hielo"] = {
93552,
},
["Invocación de Escarcha"] = {
93780,
93782,
},
["Burbuja"] = {
469819,
1217453,
1244250,
},
["Bendición de Cho'gall"] = {
93835,
},
["Bendición de Cho\"Gall"] = {
94491,
},
["Emergency Fire Ward [INTERNAL ONLY]"] = {
95730,
},
["Pulverizador de trineo"] = {
96194,
},
["Impacto de trineo"] = {
96195,
},
["Fórmula de Abrasión de Escarcha"] = {
96325,
96331,
96449,
96844,
},
["Ojos de serpiente"] = {
141967,
},
["Runa de Escarcha de Xylem"] = {
96813,
96814,
},
["Sanar escuadrón"] = {
96898,
96902,
},
["Trampa de cadenas de celador"] = {
97564,
},
["Trampa de cadenas"] = {
97565,
},
["Objetivo de Congelación apresurada"] = {
97693,
},
["Sigilo de Escarcha"] = {
98015,
},
["Destrozar sigilo"] = {
98024,
98037,
},
["Flame Protection Rune Burst"] = {
98085,
},
["Canción escalofriante"] = {
99108,
},
["Rabieta"] = {
185733,
185734,
},
["Erupción de hielo"] = {
99407,
99408,
},
["Haz de Escarcha"] = {
99490,
},
["Reflejo de la Luna"] = {
99619,
},
["Mareas turbias"] = {
286680,
},
["Efecto de trampa de prisión de cristal"] = {
99837,
},
["Extensión de Escarcha"] = {
100479,
100503,
100567,
},
["Inundación"] = {
137088,
378411,
393115,
456262,
},
["Dolor de corazón"] = {
100993,
},
["Invocar vórtice"] = {
101020,
},
["Hojas de Escarcha"] = {
101337,
},
["El códice de Xerrath"] = {
101508,
},
["Colisión de nieve"] = {
101907,
387683,
},
["Tumba helada"] = {
102122,
103251,
},
["Lluvia de corazones"] = {
102179,
},
["Roca helada"] = {
102198,
102199,
105433,
391203,
},
["Hojas de hielo"] = {
102468,
178420,
178421,
178424,
},
["Arrojar hielo"] = {
102478,
},
["Cadenas de Escarcha"] = {
102582,
},
["Mano de Escarcha"] = {
102593,
},
["Icy Tomb Removed"] = {
102722,
},
["Torrente de Escarcha"] = {
103904,
104055,
104058,
},
["Aguas de la Eternidad"] = {
103952,
103954,
},
["Aguas de sanación"] = {
303437,
},
["Vientos aterrorizados"] = {
104332,
},
["Frightened Winds Aura"] = {
104333,
},
["Fuerza elemental"] = {
116616,
},
["Canto del río"] = {
116660,
},
["Fragmento de alma"] = {
1231086,
},
["Tumba exánimes"] = {
105086,
},
["Tempestad helada"] = {
105256,
213083,
213085,
213130,
213131,
214191,
230330,
1235656,
1235658,
1235684,
1297749,
},
["Atrincheramiento acuático"] = {
105259,
110317,
113836,
},
["Ola de hielo"] = {
105314,
120036,
120037,
},
["Hielo destrozado"] = {
105289,
396667,
408763,
},
["Fuente de magia"] = {
1289630,
},
["Descarga de agua corruptora"] = {
106104,
},
["Descarga de agua corrupta"] = {
106105,
},
["Lluvia erosiva"] = {
106544,
},
["Pulso de Hidrolanza"] = {
106267,
106319,
},
["Arrastrar"] = {
106334,
220440,
227783,
227790,
227799,
267973,
289690,
397783,
397785,
},
["Invocar agua"] = {
195234,
},
["Brebaje chorreante"] = {
106560,
},
["Reventar burbuja"] = {
106612,
},
["Residuo de sha"] = {
395828,
395829,
},
["Corrupted Waters NOT READY"] = {
106778,
},
["Gauntlet Spell Right"] = {
106792,
},
["Gauntlet Spell Left"] = {
106815,
},
["Cerveza de apagón"] = {
106851,
},
["Ilusión acuática"] = {
107044,
},
["Regadera"] = {
282241,
},
["Succión mortal"] = {
108196,
},
["Flecha de hielo"] = {
108443,
110695,
126111,
126113,
126114,
126115,
},
["Lanzar zanahoria"] = {
429970,
},
["Témpanos de hielo"] = {
108839,
},
["Garra helada"] = {
109296,
},
["Copo de Escarcha"] = {
109325,
},
["Corrupción de Escarcha"] = {
109333,
},
["Trampa de Copo de Escarcha"] = {
109337,
110316,
},
["Grilletes de hielo"] = {
109423,
},
["Reventar burbuja de Eddy"] = {
110199,
},
["Yugo gélido"] = {
114886,
},
["Muro de hielo"] = {
250732,
353703,
354036,
},
["Cólera de hielo"] = {
111616,
},
["Tinta"] = {
195107,
},
["Explosión de glóbulo de agua"] = {
111689,
},
["Atiborrado"] = {
139037,
},
["Cosmetic Channel"] = {
147392,
147449,
287547,
},
["Carbonación"] = {
114386,
115003,
116168,
116170,
},
["Burbujas gaseosas"] = {
193018,
},
["Muro de espuma"] = {
114466,
},
["Descarga de cerveza"] = {
114548,
115650,
115651,
115652,
116155,
118104,
147345,
},
["Watery Illusion Removed"] = {
114655,
},
["Rocío de burbujas"] = {
114811,
},
["Cerveza burbujeante"] = {
140393,
},
["Extraer agua"] = {
170840,
},
["Aguas corruptas"] = {
115167,
},
["Alma expulsada"] = {
1225199,
},
["Descarga vil"] = {
1242355,
},
["Furia del Tigre Blanco"] = {
115960,
},
["Rugido devastador"] = {
115990,
},
["Espuma"] = {
116182,
},
["Angustia"] = {
202443,
202446,
},
["Té de enfoque del trueno"] = {
231876,
},
["Aviso de chorro de agua"] = {
116695,
118029,
},
["Gas titánico"] = {
116779,
116782,
116803,
118320,
118327,
},
["Crisálida vital"] = {
343744,
},
["Pelea de agua"] = {
118279,
},
["Vientos congelantes"] = {
118441,
136260,
192033,
192037,
192038,
192052,
382103,
382106,
1216953,
1247554,
},
["Explosión elemental: Golpe crítico"] = {
118522,
},
["Colisión de ira"] = {
118525,
},
["Las aguas tranquilas son profundas"] = {
119078,
132225,
},
["Meteorito vil"] = {
187121,
1322286,
1322288,
1322290,
},
["Ataque amplio"] = {
290437,
},
["Tempestad"] = {
179417,
179514,
374145,
374146,
374147,
},
["Sobrecarga de Explosión elemental"] = {
120588,
429697,
},
["Golpe implacable"] = {
120672,
},
["Cascada"] = {
375250,
375274,
375275,
456274,
456277,
456280,
458452,
},
["Conducto de ventilación"] = {
121029,
},
["Escorbuto"] = {
141962,
},
["Salvaguarda"] = {
1251390,
1285978,
},
["Liberarse"] = {
203219,
},
["Pulverizador"] = {
123121,
123249,
141355,
141426,
141492,
141493,
141494,
},
["Proteger"] = {
123250,
},
["Resaca"] = {
179480,
182667,
195284,
195288,
195396,
264144,
264166,
265366,
299777,
299805,
299900,
388529,
389872,
389875,
389876,
396869,
1298212,
},
["Danza de la lluvia"] = {
124860,
124864,
124866,
124867,
1264306,
1264316,
1264317,
1264318,
},
["Escupitajo"] = {
242324,
382542,
392671,
},
["Tajo aplastante"] = {
125568,
},
["Trampa de ámbar"] = {
278818,
279558,
},
["Berrido de caos"] = {
243011,
387547,
},
["Flor de agua"] = {
125980,
125981,
125982,
125984,
147439,
147440,
147441,
147442,
},
["Explotar barril"] = {
130834,
},
["Golpe dominante"] = {
126189,
},
["Destrucción elemental"] = {
126281,
126282,
},
["Agua helada"] = {
126285,
},
["Flechas congeladas"] = {
126321,
},
["Congelación instantánea"] = {
245518,
},
["Púa mental"] = {
145550,
154415,
157043,
175812,
},
["Gota"] = {
127291,
},
["Destrucción helada"] = {
127463,
1263590,
},
["Congelación total"] = {
127465,
378886,
391446,
458741,
},
["Destino compartido"] = {
387471,
},
["Aguas contaminadas"] = {
128028,
},
["Vientos del norte"] = {
222935,
},
["Repeler"] = {
387579,
},
["Mogu Rune Prison"] = {
129039,
},
["Mina de cobalto"] = {
129426,
129428,
129455,
},
["Ryan's Test Spell"] = {
129756,
},
["Ligereza de espíritu"] = {
276266,
},
["Apagar llamas"] = {
417330,
},
["Descuidado"] = {
130836,
},
["Turnip Splat"] = {
130878,
},
["Rechazo"] = {
149483,
},
["Escupir agua"] = {
131315,
},
["Fragmentos helados"] = {
131545,
131546,
375876,
375877,
375878,
},
["Rayo"] = {
411550,
},
["Columna de hielo"] = {
131559,
},
["Ahogado"] = {
204773,
204774,
428171,
},
["Chorros de agua"] = {
133121,
},
["Machaque azul"] = {
133263,
},
["¡Fatalidad!"] = {
219642,
226243,
},
["Rayos azules"] = {
133677,
133678,
},
["Nova de muerte"] = {
1215096,
},
["Salvaje"] = {
137751,
},
["Death Beam Visual"] = {
134238,
136217,
},
["Baboso"] = {
154241,
},
["Rayo de Escarcha"] = {
134313,
134316,
205021,
208141,
},
["Suelo de hielo"] = {
134341,
134694,
139909,
139922,
216310,
372053,
372055,
372545,
374466,
},
["Vientos aulladores"] = {
288169,
288199,
290053,
290284,
290535,
},
["Temple congelado"] = {
135142,
135144,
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
["Zona muerta: derecha"] = {
135223,
},
["Zona muerta: atrás"] = {
135225,
159723,
},
["Prisión de Escarcha"] = {
135289,
},
["Zona muerta: delante"] = {
135361,
},
["Mal aliento"] = {
253679,
},
["Sangre congelada"] = {
136452,
137664,
},
["Descarga congelada"] = {
136573,
},
["Asalto glacial"] = {
136903,
136904,
136910,
136911,
279856,
378947,
379024,
379029,
},
["Efecto de pantalla de Congelamiento"] = {
136926,
},
["Jugadores cercanos"] = {
136936,
},
["Luz del día"] = {
138801,
138823,
},
["Cometa de hielo"] = {
137418,
137419,
137420,
137495,
137722,
137723,
138795,
138797,
138798,
138799,
170032,
217919,
217921,
217922,
217925,
217928,
217929,
218390,
231413,
231414,
231419,
},
["Fuerza de la marea"] = {
137716,
138688,
140863,
},
["Interrumpir"] = {
183752,
218903,
},
["Tormenta, Tierra y Fuego"] = {
231627,
},
["Vómito de Escarcha."] = {
137733,
137734,
},
["Baluarte de Escarcha"] = {
138668,
},
["Congelación glacial"] = {
138678,
138687,
142321,
142322,
},
["Tótem de Congelación glacial"] = {
138690,
142320,
},
["Poderoso"] = {
1249169,
},
["Aliento de llama vil"] = {
1216512,
},
["Violetas y arándanos"] = {
139031,
139033,
},
["Ruina"] = {
434635,
434636,
},
["Púa de Escarcha"] = {
139177,
139180,
},
["Tormenta de meteoritos"] = {
139443,
139447,
},
["Gorggggotear"] = {
139525,
139526,
},
["Silbido"] = {
139527,
139528,
},
["Shpshhh"] = {
139529,
},
["Ira de Megaera"] = {
139816,
139817,
},
["Frío ártico"] = {
139841,
139842,
139843,
139844,
},
["Torrente de hielo"] = {
139889,
},
["Oscuridad sobrecogedora"] = {
139964,
},
["Invocar sha parasitante"] = {
139990,
},
["Fuente de calaveras"] = {
140281,
},
["Water Splash (Self) - Aura"] = {
140332,
},
["Pica glacial"] = {
140377,
199509,
199786,
284840,
284844,
338560,
338561,
338622,
346529,
346531,
346534,
346544,
346578,
388033,
1236209,
1236211,
1262860,
1262862,
1294152,
1294156,
},
["Flema vil"] = {
1214545,
},
["Mirada de titán"] = {
140754,
140755,
},
["Explosión volátil"] = {
300095,
},
["Tótem de Escarcha"] = {
141386,
},
["Viento congelante"] = {
141397,
},
["Congelar invocación sólida"] = {
141409,
},
["Ventisca estremecedora"] = {
141428,
},
["Explosión de descarga de Escarcha"] = {
141621,
},
["Enfriamiento"] = {
420170,
},
["Marca negra"] = {
142037,
},
["Cursed Pirate Visuals"] = {
142114,
},
["Calar"] = {
142326,
},
["Tótem de descarga de veneno"] = {
142339,
},
["Reacción: Azul"] = {
142735,
},
["Fragmentos de Escarcha"] = {
142825,
159032,
178520,
},
["Abyssal Hellfire Color Override"] = {
143325,
},
["Residuo purificado"] = {
143524,
},
["Sangre helada"] = {
143800,
289387,
440470,
441298,
441433,
},
["Erradicar"] = {
224943,
269456,
269484,
},
["Agua de pureza"] = {
144013,
},
["Fuego de los espíritus"] = {
144014,
},
["Conjuro de Akolik"] = {
144016,
},
["Agua restauradora"] = {
150020,
},
["Descarga de tormenta de Escarcha"] = {
144214,
},
["Golpe de tormenta de Escarcha"] = {
144215,
},
["Estallido de burbuja"] = {
144443,
147444,
147445,
},
["Encarcelar"] = {
1233620,
1234547,
},
["Terremoto masivo"] = {
195832,
},
["Runa fantasmal"] = {
144806,
},
["Colisión de elemental de cerveza apestosa"] = {
144882,
146590,
},
["Efecto de aliento de Escarcha cortante"] = {
144968,
},
["Aliento de Escarcha cortante"] = {
144995,
},
["Baile de relámpagos"] = {
145105,
},
["Explosión gélida"] = {
145264,
297208,
329158,
1287324,
},
["Favor de Exurotus"] = {
145342,
},
["Agua en erupción"] = {
145377,
},
["Tótem de resistencia"] = {
145730,
},
["Miedo helado"] = {
145733,
145735,
},
["Impaciente"] = {
146497,
},
["Aniquilación"] = {
201427,
201428,
227518,
},
["Corrientes de agua"] = {
147213,
149164,
415158,
431623,
},
["Residuo purificado inferior"] = {
147155,
},
["Olas aplastantes"] = {
186540,
186543,
455155,
},
["Salpicadura furiosa"] = {
147335,
},
["Lluvia de cerveza apestosa"] = {
147347,
147348,
},
["Agua corrupta"] = {
147351,
},
["Carga de profundidad"] = {
182706,
182709,
},
["Mod Damage Done 100%"] = {
147617,
},
["Poder congelado"] = {
147620,
},
["Estigma de Escarcha"] = {
147732,
},
["Asfixia acuática"] = {
147834,
},
["Fauce Efusiva"] = {
147844,
},
["Flagelo aplastante"] = {
222452,
},
["Fin de juego"] = {
177634,
},
["Espumas apestosas"] = {
148586,
},
["Llamada del río"] = {
149346,
},
["Garra de nieve"] = {
149349,
},
["Nube de escarcha"] = {
149453,
149454,
},
["Ráfaga de agua"] = {
150025,
},
["Choque de Pirofrío"] = {
150410,
},
["Salva caótica"] = {
150441,
},
["Aguas revueltas"] = {
150509,
},
["Elementos tejidos"] = {
150774,
},
["Fragmento cristalino"] = {
151093,
},
["Orden cristalina"] = {
152035,
},
["Tempestad de marea"] = {
151564,
},
["Vínculo elemental"] = {
151583,
151606,
},
["Bomba congelada"] = {
151810,
152267,
},
["Lluvia lacerante"] = {
151815,
},
["Mirada congelante"] = {
152096,
},
["Aliento de Sindragosa"] = {
152279,
155166,
155168,
174552,
175796,
1226969,
1231316,
1249658,
},
["Magnavacío"] = {
152752,
},
["Pulso gélido"] = {
152746,
153173,
194909,
195750,
216697,
460623,
},
["Tormenta de cometas"] = {
153595,
153596,
167352,
167361,
216316,
216330,
216332,
223330,
223331,
228601,
242208,
242210,
242216,
285120,
285126,
285127,
287309,
287313,
287325,
287405,
320772,
320775,
320784,
321949,
321953,
321956,
322478,
326674,
326675,
438609,
1247777,
},
["Sin escapatoria"] = {
435215,
},
["Choque de marea"] = {
154206,
259370,
259373,
},
["Salpicadura de látigo"] = {
154224,
167439,
188281,
},
["Biosporas"] = {
154611,
},
["Vacío térmico"] = {
1247730,
},
["Tocado por hielo"] = {
155335,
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
["Embate de pantano"] = {
157528,
},
["Aguas benditas de pureza"] = {
158061,
},
["Marca del Señor del Trueno"] = {
159234,
},
["Explosión escalofriante"] = {
159322,
337049,
337053,
371976,
},
["Hacha trovaescarcha ligada al hielo"] = {
159354,
},
["Marca de Grito de guerra"] = {
159675,
},
["Marca de Lobo Gélido"] = {
159676,
},
["Giro voraz"] = {
160126,
},
["Ola de choque congelada"] = {
160290,
},
["Escarcha Cinérea"] = {
160383,
},
["Llamada de las mareas"] = {
163798,
},
["Embate cinélido"] = {
160438,
},
["Oscuridad invasora"] = {
436704,
},
["Escarcha inestable"] = {
160534,
341897,
394819,
394820,
394821,
},
["Colmillo perforante"] = {
161117,
},
["Flema pegajosa"] = {
396819,
},
["Expulsar magia: Escarcha"] = {
161411,
172747,
177709,
},
["Veneno de Escarcha"] = {
161809,
},
["Tierra escarchada"] = {
161894,
178583,
},
["Cepo congelante"] = {
162059,
162062,
162065,
162066,
162080,
},
["Colmillos gélidos"] = {
162079,
162081,
},
["Congelar pulmones"] = {
162339,
},
["Munición congelada"] = {
162546,
205784,
},
["Suelo congelado"] = {
163409,
300961,
303567,
387149,
387150,
1306353,
},
["Mordedura fría"] = {
163760,
},
["Muerte tentacular"] = {
163877,
},
["Ráfaga acuosa"] = {
164538,
164990,
177713,
181357,
231729,
231754,
},
["Golpe vil"] = {
239276,
},
["Vida hendiente"] = {
164943,
164964,
},
["Aliento robado"] = {
181366,
},
["Estornudo gélido"] = {
165034,
},
["Congelación cerebral"] = {
190446,
190447,
231584,
278813,
280605,
},
["Fragmentos candelizos"] = {
165085,
165086,
},
["Tempestad tormentosa"] = {
165330,
},
["Soplo helado"] = {
165416,
},
["Hojarruna congelada"] = {
165569,
170202,
178808,
},
["Evolución parasitaria: escarcha"] = {
166468,
},
["Afinidad de escarcha"] = {
166476,
},
["Lluvia congelada"] = {
166726,
},
["Demonio interno"] = {
390137,
},
["Passive Uber DoT"] = {
167347,
},
["Item - Death Knight T17 Frost 4P Driver"] = {
167655,
170205,
},
["Hoja de destrucción"] = {
207057,
},
["Mordisco congelado"] = {
169850,
},
["Aura de Escarcha de Oru'kai"] = {
170203,
},
["Descarga de Escarcha de Oru'kai"] = {
170209,
},
["Item - Mage T17 Frost 4P Proc Driver"] = {
170408,
},
["Escalofrío de Oru'kai"] = {
170434,
},
["Destreza de Ashran"] = {
170532,
170535,
170536,
170537,
170538,
},
["Visual de Hojarruna congelada"] = {
170575,
},
["Vorágine"] = {
299785,
},
["Deshidratado"] = {
170842,
},
["Erupción acuática"] = {
170872,
},
["Globo de agua"] = {
171102,
171106,
},
["Invocar espíritus acuáticos"] = {
171498,
171499,
},
["Detonación acuática"] = {
171504,
},
["Pelota de agua"] = {
247041,
257968,
258050,
},
["Jettison"] = {
172192,
172195,
},
["Vientos furiosos"] = {
198133,
},
["Gotas trepadoras"] = {
172612,
},
["Aguas torrenciales"] = {
172622,
231768,
},
["Tormenta de escarcha"] = {
233579,
233584,
233585,
233586,
},
["Explosión elemental: Celeridad"] = {
173183,
},
["Explosión elemental: Maestría"] = {
173184,
},
["Bomba de hielo"] = {
201960,
201961,
},
["Frío como la piedra"] = {
173365,
175397,
},
["Núcleo helado"] = {
174404,
174405,
1293883,
},
["Protocolo Sublimega-Z"] = {
174506,
},
["Explosión profunda"] = {
174793,
},
["Rayo de rocío"] = {
175099,
},
["Chorro burbujeante"] = {
175161,
},
["Lluvia de lanzas"] = {
1235596,
1235597,
},
["Colmihielo"] = {
175617,
},
["Ira demoníaca"] = {
474197,
},
["Campo de congelamiento"] = {
176169,
},
["Vientos Rasganorte"] = {
176267,
},
["Hechizo de selección de trampa congelante"] = {
177419,
},
["Invocar arenas del tiempo"] = {
177620,
},
["Invocar fragmento de hielo"] = {
177598,
},
["Arenas del tiempo inferiores"] = {
177619,
},
["Aguas agitadas"] = {
177731,
177734,
},
["Bombardeo gélido"] = {
178579,
178580,
178581,
178585,
},
["Cristal encantado de congelación"] = {
178652,
},
["Erupción de Escarcha"] = {
179156,
},
["Giro con guja"] = {
179225,
},
["Granizada"] = {
179400,
179411,
179447,
180046,
334196,
384550,
386757,
436566,
436567,
436568,
436569,
454670,
1316440,
1316441,
1316444,
},
["Invocar huevo de rafaescarcha"] = {
179404,
},
["Marea aplastante"] = {
179415,
179416,
257862,
257868,
261563,
261565,
},
["Frostburst Egg Area Trigger Setup"] = {
179489,
},
["Falla de maná"] = {
235903,
235904,
235905,
},
["Icor de Escarcha"] = {
179507,
},
["Invocar zángano muelehielo"] = {
179528,
},
["Invocar múrlocs"] = {
428088,
},
["Nova de Jeremy"] = {
180697,
},
["Hielo resbaladizo"] = {
180724,
180740,
382144,
382148,
382151,
},
["Traición"] = {
457030,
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
["Salpicadura de marea"] = {
181265,
181267,
181450,
181452,
},
["La furia de la Maretista"] = {
181402,
},
["Lágrimas congeladas"] = {
181468,
181469,
},
["Marea destructora"] = {
181535,
},
["Buscador vil"] = {
434404,
438973,
},
["Maldito"] = {
1283470,
1283474,
},
["Activar portal"] = {
358845,
},
["¡Mrgggrrrll!"] = {
182327,
},
["Poder temerario"] = {
182367,
},
["Palabra de angustia"] = {
182384,
},
["Llamada de la Legión"] = {
1237707,
1249771,
},
["Desaparición periódica de objetos del juego"] = {
182641,
469130,
470622,
},
["Consumir magia"] = {
278326,
338834,
},
["Efecto de desaparición de objetos del juego"] = {
182669,
402892,
470621,
},
["Infundir muerte"] = {
182710,
},
["Torrente enfurecido"] = {
183249,
},
["Mod de daño infligido -25%"] = {
183467,
},
["Estrellas fugaces"] = {
183745,
211285,
211286,
},
["Espada del caos"] = {
184236,
},
["Fisura del alma"] = {
338599,
338601,
},
["Congelada"] = {
184641,
184799,
187776,
202037,
},
["Desintegración congelada"] = {
184982,
},
["¡Por la Alianza!"] = {
185265,
},
["Armadura de la marea"] = {
185843,
},
["Machaque de ola"] = {
185850,
185851,
185853,
212113,
212195,
212197,
212199,
212200,
},
["Descarga salobre"] = {
299781,
356843,
},
["Machaque de la marea"] = {
186344,
286992,
388540,
455277,
},
["Detonar carga"] = {
186513,
203706,
241984,
},
["Crecimiento salobre"] = {
186529,
186536,
},
["Alma de la niebla"] = {
186553,
188271,
217140,
277040,
},
["Llamas de Argus"] = {
253097,
},
["Potenciación elemental"] = {
303320,
303322,
},
["Vientos viles"] = {
193908,
216681,
},
["Caos abrumador"] = {
187204,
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
},
["Rescate"] = {
455967,
},
["NLC Fight Pacing Tester"] = {
187712,
},
["Llama caótica"] = {
187773,
},
["Nova de Pirofrío"] = {
187789,
},
["Descongelar catapultas"] = {
187794,
},
["Salpicadura de agua (Auto)"] = {
188229,
},
["Chirrido amargo"] = {
188270,
},
["Disparo espectral"] = {
188279,
},
["Estocada etérea"] = {
188291,
},
["Brillo refrescante"] = {
188519,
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
["Frío como el hielo"] = {
241554,
242151,
245025,
245026,
},
["Tajo amargo"] = {
189108,
},
["Muerte del invierno"] = {
287254,
289959,
},
["Alma gélida"] = {
204959,
},
["Espadas cristalinas"] = {
205164,
205165,
243122,
},
["Hielo cortante"] = {
189510,
232659,
232661,
},
["Ola enorme"] = {
189492,
},
["Tortura"] = {
1283029,
},
["Acuabomba"] = {
189865,
257880,
374332,
374342,
378943,
378949,
},
["Trampa abisal"] = {
441228,
441229,
},
["Globo de nieve"] = {
1216698,
},
["Estallido níveo"] = {
191181,
},
["Toque podrido"] = {
390276,
},
["Elementalista"] = {
1260667,
},
["Estallido congelante"] = {
191990,
285177,
336047,
336149,
352379,
352381,
},
["Tormenta estruendosa"] = {
372524,
},
["Inundación masiva"] = {
192617,
192619,
},
["Aguas turbulentas"] = {
192633,
197752,
197858,
216197,
288068,
314154,
314162,
394493,
394495,
394497,
394507,
},
["Tormentas iracundas"] = {
192696,
},
["Torrente de almas"] = {
199514,
199515,
199516,
199519,
},
["Grito de cólera"] = {
192985,
},
["Explosión gaseosa"] = {
193047,
214972,
},
["Invocar a los mares"] = {
193051,
193054,
193055,
},
["Conducto de tormenta"] = {
193196,
},
["Mareas aplastantes"] = {
264657,
264658,
},
["Salpicadura acuosa"] = {
193636,
233371,
241514,
241989,
},
["Llamar tormenta"] = {
193682,
193683,
},
["Golpe de Caos"] = {
222031,
},
["Vientos de Rasganorte"] = {
193977,
},
["Barril de tres kilos"] = {
194442,
194443,
},
["Mancha del Mar"] = {
197262,
197264,
197517,
198110,
215672,
215695,
228054,
228088,
228515,
231329,
231459,
},
["Garras heladas"] = {
194878,
194879,
241267,
},
["Avance glacial"] = {
194913,
195975,
232752,
281491,
391892,
394500,
},
["Aguas rejuvenecedoras"] = {
195046,
195060,
},
["Tridente de Sashj'tar"] = {
195179,
},
["Borbotón de agua"] = {
195212,
195217,
254173,
254175,
},
["Burbuja de encarcelamiento"] = {
195253,
},
["Agua turbulenta"] = {
195309,
},
["Machaque ahogante"] = {
195575,
},
["Bola de agua"] = {
195595,
1297596,
},
["Carámbano negro"] = {
195609,
195611,
},
["Marea frenética"] = {
473051,
},
["Armazón protector"] = {
196175,
},
["Descarga demoníaca"] = {
196300,
},
["Helya"] = {
228546,
231269,
232229,
232230,
},
["Magia volátil"] = {
444967,
},
["Falla dimensional"] = {
196586,
387976,
1280868,
},
["Resonancia de escarcha"] = {
196666,
},
["Profundidades destructoras"] = {
428542,
},
["Paliza infernal"] = {
197857,
},
["Vientos sacudidores"] = {
251884,
251889,
},
["Forma de hielo"] = {
198144,
},
["Chorros aplastantes"] = {
198146,
},
["Barrera necrótica"] = {
328445,
},
["Champiñón vil"] = {
198799,
},
["Ráfaga vil"] = {
1253497,
},
["Torbellino de almas"] = {
199589,
199594,
199595,
199596,
},
["¡Pica glacial!"] = {
199844,
1222865,
},
["Bala de cañón vil"] = {
200009,
203701,
234527,
234546,
},
["Estallido de agua estancada"] = {
200208,
201397,
},
["Tajo de caos"] = {
200930,
222623,
},
["Vientos fuertes"] = {
1252825,
},
["Tempestad iracunda"] = {
201119,
},
["Ataque sangriento"] = {
201227,
},
["Escudo acuoso"] = {
201268,
298826,
},
["Detonación acuosa"] = {
201293,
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
["Embate de escarcha"] = {
201625,
1249695,
},
["Tormenta incansable"] = {
201672,
201852,
201865,
},
["Bola de fuego"] = {
343194,
},
["Llamado de las profundidades"] = {
270187,
270484,
},
["Vientos frígidos"] = {
202062,
235224,
},
["Tromba de agua estancada"] = {
202088,
202098,
},
["Esencia mácula"] = {
202470,
202472,
228051,
228052,
232679,
232681,
},
["Invierno repentino"] = {
202864,
},
["Descarga de aguafría"] = {
203200,
},
["Púa vil"] = {
1242909,
1242997,
1250630,
},
["Impacto fluvial"] = {
203548,
203549,
},
["Perdido en el tiempo"] = {
1246797,
},
["Escalofrío mortal"] = {
204085,
233395,
269973,
},
["Máquina asesina"] = {
204143,
},
["Seguidilla escalofriante"] = {
204167,
305392,
},
["Tomado"] = {
204171,
},
["Descarga de Escarcha (Misil de prueba de Sarah)"] = {
204342,
},
["Explosión de runa"] = {
469131,
},
["Oscuridad escalofriante"] = {
204472,
204479,
},
["Alejándose"] = {
204779,
},
["Maldición de las Nieblas"] = {
204795,
204802,
},
["Vorágine giratoria"] = {
205318,
},
["Machaque helado"] = {
204989,
},
["Invierno solitario"] = {
205024,
},
["Toque congelado"] = {
205030,
},
["Quemazón controlada"] = {
205033,
},
["Resguardo de hielo"] = {
205036,
},
["Vendaval ártico"] = {
205038,
},
["Lanza vil"] = {
206966,
},
["Carámbanos"] = {
205473,
},
["Rajar de alma vil"] = {
205646,
},
["Fragmento de escarcha de las Sombras"] = {
205660,
},
["Viaje de Zann'esu"] = {
226852,
},
["Llama vil"] = {
403273,
},
["Ráfaga de frío"] = {
206431,
206432,
228365,
228366,
},
["Hendimiento de caos"] = {
236237,
},
["Mirada helada"] = {
206565,
206569,
},
["Lluvia de lo alto"] = {
206959,
},
["Ralentizado"] = {
255304,
},
["Estallido de hielo"] = {
206921,
},
["Eyección de hielo"] = {
206936,
},
["Nova gélida"] = {
206949,
206953,
206954,
231205,
},
["Vientos silbadores"] = {
207055,
207056,
},
["Niebla congelante"] = {
222537,
},
["Eficacia asesina"] = {
207062,
},
["Carámbano cegador"] = {
207167,
317898,
},
["Se acerca el invierno"] = {
211794,
},
["Escudo de escarcha"] = {
207203,
},
["Mirada inmovilizante"] = {
207488,
},
["Nube de Sombras"] = {
207986,
207987,
},
["Cadenas glaciales"] = {
414191,
414192,
},
["Cuchilla de Friosombra"] = {
208088,
},
["Agarre de Lady Vashj"] = {
208147,
},
["Sombra volátil"] = {
208405,
208409,
},
["Fragmento de Friosombra"] = {
208414,
},
["Ídolo de las sombras"] = {
208463,
},
["Corazón de escarcha"] = {
209707,
209721,
287460,
287461,
289220,
289221,
},
["Flecha congelante"] = {
209789,
209790,
},
["Tromba de candelizos"] = {
209847,
209848,
211001,
211003,
},
["Glóbulos acuosos"] = {
209929,
209931,
209935,
209937,
209938,
209939,
209998,
},
["Conjurar Glóbulos acuosos"] = {
209934,
},
["Barrido mortal"] = {
393054,
393055,
},
["Hielofuria"] = {
210714,
462816,
462818,
},
["Furia de la fauce"] = {
228027,
228032,
228055,
228291,
228300,
228313,
230356,
},
["Aguas fluidas"] = {
211084,
},
["Ritual de agua"] = {
211779,
},
["Hojas de caos"] = {
211796,
211797,
},
["Devastación vil"] = {
1227119,
},
["Mareas captivas"] = {
212091,
212095,
212096,
212097,
212098,
212101,
212201,
},
["Furia de la marea"] = {
212165,
212177,
212184,
212185,
},
["Cremación"] = {
1303163,
},
["Replicar: Marca de Escarcha"] = {
212530,
},
["Misil sagrado"] = {
212548,
},
["Marca de Deflagración de Escarcha"] = {
212648,
},
["Nubes crecientes"] = {
215294,
},
["Detonar: Marca de Escarcha"] = {
212734,
212735,
},
["Charco de escarcha"] = {
212736,
222138,
},
["Caminante blanco"] = {
212764,
212765,
},
["Blandón de Armonía acuática"] = {
212945,
212946,
},
["Mirada glacial"] = {
213126,
},
["Tumbas de hielo"] = {
213621,
213622,
},
["Aguas de la vida"] = {
213713,
213714,
213722,
},
["Canción de las profundidades"] = {
213728,
264241,
},
["Ráfaga de Escarcha periódica de Kalecgos"] = {
213817,
},
["Amplificado"] = {
1269360,
},
["Armadura gélida"] = {
214589,
},
["Descarga de Ébano"] = {
214634,
228599,
257537,
257538,
},
["Fragmento dentado"] = {
214777,
},
["Pergamino de runaescarcha"] = {
215208,
},
["Ataque de vuelco"] = {
215236,
},
["Volcar"] = {
215283,
},
["Tormenta iracunda"] = {
215314,
},
["Olas crecientes"] = {
215874,
218554,
268027,
440293,
},
["Poder de Cristal"] = {
216252,
},
["Restringir visión"] = {
216277,
216289,
},
["Puño de Hielo"] = {
216432,
},
["Burbuja salobre"] = {
216456,
297396,
303272,
},
["Crea la nieve"] = {
216467,
},
["Torrente Furioso"] = {
217229,
},
["Chorro masivo"] = {
217249,
217277,
},
["Vórtice Turbulento"] = {
217360,
217361,
217362,
},
["Arrojar pez"] = {
430332,
},
["Descarga de salmuera"] = {
217884,
298820,
},
["Corriente destructora"] = {
217926,
},
["Bramido de aguas profundas"] = {
218090,
218112,
},
["Tromba de Escarcha"] = {
218206,
218207,
},
["Torrente ártico"] = {
218246,
258747,
258748,
},
["Aliento azur"] = {
411657,
},
["Aguas destructoras"] = {
218555,
268028,
287522,
440297,
},
["Sobrecarga de Hielofuria"] = {
219271,
},
["Rayo de escarcha vil"] = {
219341,
},
["Ventisca escarcha vil"] = {
219505,
219506,
},
["Descarga mortal de escarcha vil"] = {
219571,
},
["¡¡¡¡¡FATALIDAAAAAAAAAAAAAAD!!!!!"] = {
219649,
},
["Marcha de los Malditos"] = {
363233,
364020,
},
["Lanzamiento de hielo"] = {
219803,
},
["Embate ártico"] = {
220197,
220200,
392709,
},
["Golpe de desechos"] = {
220340,
220367,
1247653,
},
["Bendición de Helya"] = {
277064,
356897,
},
["Niebla corrupta"] = {
397795,
},
["Furia de Kalecgos"] = {
220912,
},
["Golpe de marea"] = {
221287,
},
["Semilla del caos"] = {
221317,
221326,
221336,
221337,
221382,
},
["Tromba piroclasta vil"] = {
230114,
},
["Escarcha aullante"] = {
221443,
},
["Llamado de hielo"] = {
221446,
},
["Energías caóticas"] = {
221460,
221464,
221465,
},
["Géiser torrencial "] = {
221685,
},
["Disparo de agua"] = {
221698,
},
["Puños de fragmento de hielo"] = {
222243,
222244,
},
["Vindicatividad"] = {
227747,
},
["Machaque de Escarcha"] = {
222282,
},
["Géiser explosivo"] = {
222528,
},
["Pira del caos"] = {
222629,
222631,
},
["Filo gélido"] = {
224126,
},
["Pez"] = {
443066,
},
["Charco gélido"] = {
224558,
224559,
},
["Aliento astral"] = {
374361,
454361,
},
["¡Por la Horda!"] = {
224811,
},
["La voluntad de la Legión"] = {
224944,
},
["Regalo de los elementos"] = {
225506,
},
["Torrente liberado"] = {
226177,
},
["Esputo salado"] = {
227566,
228768,
232798,
357620,
357636,
357644,
},
["Elementos combinados"] = {
227720,
227735,
},
["Invierno incesante"] = {
227779,
227806,
228222,
228232,
228588,
},
["Aliento de aguabilis"] = {
227967,
230216,
230229,
},
["Fango de aguabilis"] = {
227970,
227972,
},
["Reducción de aguabilis"] = {
227982,
},
["Licuefacción de aguabilis"] = {
227990,
227992,
227993,
228984,
},
["Corrosión de aguabilis"] = {
227998,
},
["Aerosol de sopa"] = {
228011,
},
["Infusión de niebla"] = {
228627,
228854,
},
["Explosión manchada"] = {
228053,
},
["Orbe de Corrosión"] = {
228056,
228058,
228060,
228062,
228063,
230267,
232496,
},
["Lengüetazo de escarcha"] = {
228246,
228247,
228248,
},
["Alivio abisal"] = {
1258347,
},
["Escalofrío invernal"] = {
228358,
361156,
},
["Horror de los ahogados"] = {
228374,
},
["Punta glacial"] = {
228600,
},
["Fluido de poder"] = {
270641,
},
["Tormenta en formación"] = {
228803,
},
["Espuma volátil salobre"] = {
228810,
228811,
},
["Nova corrosiva"] = {
228872,
},
["Resaca oscura"] = {
228889,
},
["Pulverizador gélido"] = {
228891,
},
["Lanzar orbe de agua"] = {
228982,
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
["Relámpago vil"] = {
1214650,
},
["Marca de la presa"] = {
1231992,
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
["Impacto congelante"] = {
231029,
},
["Descarga de escarcha"] = {
231411,
242316,
245291,
248487,
259015,
266974,
270606,
271485,
271816,
276162,
277733,
279564,
284703,
284705,
288548,
291343,
295011,
300609,
300616,
303300,
303756,
304189,
315952,
317792,
318141,
318162,
318163,
320008,
320336,
321139,
326429,
328496,
329202,
333602,
340768,
341882,
343177,
351173,
362843,
371383,
371984,
382597,
400079,
405366,
427863,
428103,
432151,
439545,
442636,
455058,
1219634,
1281762,
1289724,
1290634,
1292107,
1305340,
1322115,
},
["Cercenador corrosivo"] = {
231418,
231420,
},
["Lluvia de granizos"] = {
231464,
231467,
231469,
231552,
},
["Aliento de draco"] = {
231570,
231571,
},
["Vivificar mejorado"] = {
231602,
},
["Cuerno del vermis de escarcha"] = {
231628,
},
["Fuente de esencia"] = {
231633,
},
["Erupción sombría"] = {
231862,
231863,
},
["Descarga helada"] = {
232174,
},
["Rayo de escarcha"] = {
269748,
377112,
377114,
377115,
377116,
},
["Ventisquero aguijonante"] = {
232373,
},
["Ola glacial"] = {
232376,
},
["Tornado cortante"] = {
232722,
234547,
},
["Fauces devoradoras"] = {
234621,
},
["Llamar a Sarukel"] = {
232746,
},
["Bombardeo de fuego vil"] = {
232898,
233743,
233751,
},
["Estrella destrozadora"] = {
1265804,
},
["Nova destrozadora"] = {
304228,
304229,
},
["Golpes gélidos"] = {
233520,
},
["Ciénaga torrencial"] = {
233530,
},
["Barrera glacial"] = {
233667,
},
["Saeta glacial"] = {
233760,
259324,
},
["TEST DNT"] = {
233811,
},
["Frostbolt"] = {
234014,
},
["Caos desatado"] = {
234059,
234062,
275148,
},
["Hendidura profunda"] = {
234129,
},
["Escupitajo helado"] = {
234194,
271858,
275973,
277826,
341883,
},
["Energías sombrías"] = {
235091,
},
["Orbe de corrosión"] = {
235206,
},
["Mordedura de frío"] = {
235219,
269771,
358894,
358897,
},
["Aislamiento glacial"] = {
235297,
},
["Potenciamiento titánico"] = {
384999,
},
["Lecciones sobre lo espaciotemporal"] = {
236176,
},
["Frost Nova"] = {
236601,
},
["Invocahielo"] = {
236662,
},
["Pat Test Frostbolt"] = {
236977,
},
["Lanza glacial"] = {
237004,
237005,
237012,
237026,
},
["Fragmento cortante"] = {
237033,
},
["Invocar chispas"] = {
237040,
237044,
},
["Mareas vivas"] = {
241892,
},
["Ira del rabioso"] = {
237947,
},
["Choque de escarcha"] = {
237948,
258690,
270499,
289439,
290441,
385963,
404437,
429659,
},
["Lluvia helada"] = {
270232,
270233,
},
["Erupción glacial"] = {
242851,
},
["Aguas profundas"] = {
301875,
301877,
301879,
301882,
},
["Libro del invierno eterno"] = {
239145,
239156,
242838,
},
["Arrojar tomo de escarcha"] = {
239146,
240380,
240384,
242839,
},
["Torrente rugiente"] = {
239277,
239279,
},
["Lanzar glóbulo"] = {
239286,
},
["Puñetazo torrencial"] = {
239310,
},
["Ice Lance"] = {
239335,
},
["Pez globo delicioso"] = {
239362,
239375,
},
["Tempestad de escarcha"] = {
239595,
239640,
239641,
239896,
},
["Vendaval helado"] = {
239451,
239452,
239527,
},
["Sin aliento"] = {
431958,
},
["Granadas Brebaje de tormenta"] = {
239906,
},
["Aliento de escarcha"] = {
239993,
240281,
243789,
259336,
271764,
282404,
294266,
296568,
300548,
325831,
325834,
329211,
329212,
337578,
337579,
370072,
388696,
392484,
394070,
394816,
1278984,
1278985,
1278986,
},
["Ice Barrier"] = {
240074,
},
["Hypothermia"] = {
240132,
},
["Ice Block"] = {
240133,
},
["Mrrgrlrgr agresivo"] = {
240540,
},
["Freezing Trap"] = {
240574,
},
["Abrazo de las mareas"] = {
240599,
240604,
},
["Explosión de escarcha"] = {
240611,
257784,
265175,
304645,
308689,
338604,
338612,
348759,
348760,
357928,
394676,
415142,
415143,
427758,
464527,
},
["Salpicaduras"] = {
240850,
},
["Zona de destrucción del Sentinax"] = {
240865,
},
["Dedos gélidos terroríficos"] = {
241254,
241258,
},
["Niebla persistente"] = {
241259,
241261,
},
["Tumba gélida"] = {
241276,
},
["Pozo lleno de niebla"] = {
241281,
241286,
},
["Pozos llenos de niebla"] = {
241289,
},
["Frozen"] = {
241392,
},
["Invocar elemental de vapor"] = {
361083,
361123,
},
["Explosión de vapor"] = {
419823,
},
["Aguas salpicadas"] = {
241680,
},
["Hielahuesos"] = {
241943,
},
["Lluvia de fuego vil"] = {
1215200,
},
["Nova de friosombra"] = {
242021,
242023,
},
["Masa gélida"] = {
242253,
},
["Tromba salada"] = {
242311,
242312,
242314,
},
["Abrazo del océano"] = {
303301,
},
["Foco vil"] = {
1215708,
},
["Invocar elemental de tierra"] = {
361551,
361552,
},
["Agua limpia"] = {
243440,
},
["Garras oscuras"] = {
436687,
443586,
443595,
},
["Velonieve"] = {
396514,
},
["Aura de escarcha"] = {
243897,
243898,
243899,
243900,
},
["Marca de escarcha"] = {
243901,
294711,
302588,
},
["Tormento de escarcha"] = {
243977,
},
["Guja hambrienta"] = {
244785,
257938,
},
["Trampa de escarcha"] = {
252265,
252266,
282414,
341919,
},
["Ráfaga congelante"] = {
246265,
},
["Granadas de cohete"] = {
246723,
},
["Ruptura de vínculo"] = {
246916,
246927,
246930,
},
["Familiar de escarcha"] = {
247042,
257933,
},
["Éter persistente"] = {
247788,
},
["Aguas peligrosas"] = {
278817,
},
["Aguas vinculantes"] = {
248596,
},
["Canción de los mares"] = {
248695,
},
["Prueba 01"] = {
249166,
},
["Acuanado"] = {
249992,
257864,
387732,
389745,
},
["Pulverizador de descarga de agua"] = {
250359,
},
["Blizzard"] = {
250423,
250424,
},
["Frozen Orb"] = {
250440,
250441,
},
["Escudo de exánime"] = {
419539,
},
["Nova de escarcha"] = {
250729,
265584,
268762,
270613,
271817,
278968,
279549,
284879,
287456,
289219,
290356,
290357,
303308,
385700,
1271623,
1308990,
1308993,
},
["Esfera glacial"] = {
251130,
},
["Frío incapacitante"] = {
251564,
397644,
397700,
397729,
397730,
397761,
},
["Armadura congelada"] = {
251941,
},
["Armas de acero"] = {
252214,
},
["Orbe de nieve"] = {
252267,
},
["Muerte gélida"] = {
253590,
},
["Asalto implacable"] = {
253595,
253597,
},
["Orbe de escarcha"] = {
253649,
253650,
253690,
288619,
288629,
288647,
288651,
1313402,
1313448,
},
["Brisagélida"] = {
256537,
},
["Faro de la Legión"] = {
254757,
},
["Mordisco triple"] = {
254928,
266122,
},
["Cone of Cold"] = {
255360,
},
["Tromba de agua"] = {
255499,
429766,
429768,
},
["Vinculación entrópica"] = {
256374,
259756,
259760,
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
["Sobrecarga de Choque de escarcha"] = {
256561,
},
["Orden de Norgannon"] = {
256836,
},
["Pergamino de refrigeración"] = {
256966,
},
["Pergamino de aceleración"] = {
256968,
},
["Descarga de escarcha de Norgannon"] = {
257242,
},
["Ira abrasadora"] = {
377384,
},
["Rompeaguas"] = {
257882,
257883,
395167,
395169,
},
["Charco de salmuera"] = {
257886,
},
["Remolino de agua salada"] = {
258054,
},
["Saeta de agua marina"] = {
258142,
},
["Domo acuático"] = {
258153,
},
["Defensas templadas"] = {
258387,
},
["Hielo vigorizante"] = {
258697,
},
["Descarga acuosa"] = {
258713,
},
["Tromba marina"] = {
258778,
258779,
},
["Bloque de hielo regenerativo"] = {
258794,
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
["Flagelo gélido"] = {
259264,
},
["Puño gélido"] = {
259323,
},
["Torrente álgido"] = {
259329,
},
["Bloodbound Ledger - Missile - Left Hand - SCS"] = {
259588,
},
["Bloodbound Ledger - Missile - Right Hand - SCS"] = {
259591,
},
["Boleadora ártica"] = {
390232,
},
["Iris de enfoque"] = {
370843,
370844,
},
["Golpe de escarcha"] = {
261211,
283527,
283528,
284226,
303409,
325464,
330736,
400515,
1305762,
},
["Extinguiendo..."] = {
262609,
},
["Trofeo más preciado: Invocar a Cebo"] = {
278522,
},
["Convoca la marea"] = {
262945,
262953,
262957,
262959,
},
["Remolino elemental"] = {
268955,
},
["Torrente fluido"] = {
264015,
454526,
454528,
454529,
454530,
454531,
},
["Vaina de las mareas"] = {
264025,
268280,
},
["Carga ascendiente"] = {
264101,
264155,
313170,
318068,
},
["Aguas corrosivas"] = {
264187,
},
["Agarre de las profundidades"] = {
264477,
264526,
},
["Fragmento destrozado"] = {
264551,
},
["Salmuera asfixiante"] = {
264560,
264773,
},
["Aguas en erupción"] = {
264903,
},
["Tromba de escarcha"] = {
264972,
264973,
264986,
264988,
264990,
264998,
387652,
387655,
449871,
1257608,
1257644,
1260307,
1273024,
1280118,
},
["Azote marino"] = {
265001,
},
["Hidroplaneo"] = {
265051,
},
["Susurros de las profundidades"] = {
265077,
},
["Munición escarchada"] = {
265096,
},
["Explosión invernal"] = {
396447,
},
["Vientos de invierno"] = {
355724,
355733,
355735,
359387,
359423,
359424,
359425,
},
["Descarga de burbujas"] = {
265581,
440501,
440502,
},
["Tromba de burbujas"] = {
265582,
440506,
440508,
440509,
445415,
456780,
456783,
456784,
1243790,
1243792,
1243794,
},
["Barrido dentado"] = {
265618,
},
["Escalofrío incapacitante"] = {
265942,
},
["Bomba de escarcha"] = {
266155,
266156,
266158,
314874,
386781,
386881,
386910,
390612,
390614,
1260171,
1260194,
},
["Aura protectora"] = {
267981,
},
["Mirada protectora"] = {
267982,
},
["Mareas de alivio"] = {
268030,
},
["Ancla de vinculación"] = {
268050,
268059,
},
["Refresco Kaja'Cola"] = {
268129,
},
["Spritzer helado"] = {
268185,
280604,
1214776,
},
["Machaque profundo"] = {
268273,
268276,
},
["Cólera de Viq'Goth"] = {
277527,
277535,
},
["Aluvión gélido"] = {
269768,
},
["Esporas gélidas"] = {
269881,
},
["Espías gélidos"] = {
269910,
269912,
},
["Erupción gélida"] = {
270023,
},
["Tótem de burbujas"] = {
270366,
297742,
},
["Vínculos elementales"] = {
270196,
},
["Golpe de hendimiento"] = {
372158,
},
["Aguas espirituales"] = {
270397,
270398,
297862,
297873,
},
["Colmillos escarchados"] = {
270465,
},
["Aullido gélido"] = {
270467,
275040,
},
["Congelamiento de Caricia invernal"] = {
270577,
},
["Abrazo aplastante"] = {
292571,
292572,
},
["Oleada congelada"] = {
270705,
},
["Hidroerupción"] = {
270814,
},
["Fuerza de oleada"] = {
270815,
},
["Tajo borrascoso"] = {
270816,
},
["Barrera de agua"] = {
391793,
400077,
},
["Invocar elementales de escarcha"] = {
271637,
271638,
271641,
271643,
271644,
},
["Embate elemental"] = {
271713,
},
["Colmillos de escarcha"] = {
271765,
},
["Tromba abisal"] = {
271891,
},
["Ruina inminente"] = {
364348,
387158,
},
["Trampa de burbuja"] = {
272982,
},
["Aguas calmantes"] = {
404313,
404318,
},
["Contagio glacial"] = {
274074,
},
["Puños cubiertos de escarcha"] = {
274888,
},
["Puños escarchados"] = {
274889,
},
["Aliento glacial"] = {
274892,
393451,
458168,
},
["Tempestad congelante"] = {
274895,
374624,
374625,
1297365,
},
["Púa de permaescarcha"] = {
274900,
},
["Aguas pútridas"] = {
274991,
275014,
275051,
},
["Mordedura gélida"] = {
275037,
},
["Zarpa gélida"] = {
275038,
1223078,
},
["Lanzamareas zeth'jir"] = {
275041,
},
["Lanzamiento gélido"] = {
275659,
},
["Expulsión gélida"] = {
275675,
304213,
},
["Derretir"] = {
275810,
},
["Aullido resonante"] = {
275918,
},
["Pulverización gélida"] = {
275923,
},
["Hidroexplosión"] = {
289479,
289482,
},
["Arrojar repollo"] = {
429919,
},
["Tormenta de lava"] = {
376768,
},
["Explosión de cavitación"] = {
276785,
},
["Pisotón pegajoso"] = {
387481,
},
["Oscuridad susurrante"] = {
277150,
},
["Niebla fétida"] = {
277167,
},
["Saeta frioarcana"] = {
277218,
},
["Cólera de Vig'Goth"] = {
277537,
},
["Orbe ártico"] = {
277825,
},
["Dagas escarchadas"] = {
277862,
},
["Veneno gélido"] = {
277870,
},
["Rajadura torrencial"] = {
277917,
},
["Rajadura nociva"] = {
277996,
},
["Charco paralizante"] = {
278816,
},
["Borrasca embotellada"] = {
278898,
},
["Furia de vermis de escarcha"] = {
279302,
279303,
371747,
410790,
1265384,
},
["Acechador de tundra"] = {
279942,
},
["Eco del tiempo"] = {
280057,
281224,
281225,
281629,
},
["Inundación fugaz"] = {
390290,
},
["Visión en el tiempo"] = {
280641,
},
["Dominio de la niebla"] = {
281231,
},
["Brisamarina"] = {
281724,
},
["Mareas del alivio"] = {
281999,
},
["Golpe desvestidor"] = {
282081,
},
["Drew's Test Spell"] = {
282246,
},
["Orbe mareaoscura"] = {
282294,
},
["Armadura de escarcha"] = {
282692,
303400,
431771,
433212,
433213,
},
["Custodia de las profundidades"] = {
282750,
284804,
286704,
},
["Colapso abisal"] = {
282886,
284809,
},
["Chapoteo"] = {
1217496,
},
["Arrojar grog"] = {
283138,
},
["Fermentación"] = {
283199,
286167,
},
["Fiebre de escarcha"] = {
283499,
292493,
314859,
1235371,
},
["Asolar de mano izquierda"] = {
1264083,
},
["Golpe de escarcha de mano izquierda"] = {
283530,
},
["Guadaña de escarcha"] = {
283556,
1237388,
1237652,
},
["Púa de escarcha"] = {
283889,
283891,
372314,
372315,
},
["Destello voltaico"] = {
284285,
287184,
288943,
},
["Salva de las mareas"] = {
284316,
},
["Tormenta marina"] = {
284362,
284365,
284369,
},
["Elementos desatados"] = {
434276,
},
["Descarga de ébano"] = {
284752,
284815,
},
["Ira de las profundidades"] = {
285040,
285064,
288115,
},
["Charco agitado congelante"] = {
285075,
},
["Mar de fondo"] = {
285125,
290693,
},
["Invocar elemental de las mareas"] = {
285257,
},
["Olas abrasadoras"] = {
285280,
285281,
},
["Mareas gélidas"] = {
285292,
},
["Anillo de hielo"] = {
285459,
287198,
287199,
290036,
},
["Frozen Solid Summon"] = {
285709,
},
["Retroalimentación: Océano"] = {
286457,
},
["Velo de las mareas"] = {
286558,
},
["Marejada torrencial"] = {
286633,
},
["Fisura congelada"] = {
287082,
287083,
287084,
},
["Indignación de criafría"] = {
287320,
287321,
287338,
},
["Haz congelado"] = {
287437,
375401,
391825,
},
["Chilling Touch Exclusion Aura"] = {
287508,
},
["Yugo de escarcha"] = {
287626,
},
["Fragmentos de caos"] = {
387387,
},
["Vinculación de agua"] = {
287927,
},
["Embozo eléctrico"] = {
287995,
},
["Descarga mareal"] = {
288040,
},
["Meteoro de caos"] = {
288081,
288082,
},
["Ráfaga impetuosa"] = {
288086,
},
["Hielo refractivo"] = {
288219,
},
["Suelo ártico"] = {
288297,
},
["Esquirlas glaciales de prueba"] = {
288322,
},
["Esquirlas glaciales"] = {
288325,
303781,
303782,
},
["Rayo glacial"] = {
288345,
288363,
298269,
303575,
303576,
303577,
340769,
340770,
1280958,
},
["Mares vengativos"] = {
288392,
289905,
},
["Mano de escarcha"] = {
288412,
288416,
288419,
288434,
288569,
1262769,
1263263,
},
["Caída de hielo"] = {
288441,
288475,
288507,
303569,
303571,
},
["Tornado sofocante"] = {
288526,
288534,
},
["Jaina Skybox"] = {
288662,
},
["Lanza devastadora"] = {
288666,
288671,
298270,
337120,
337126,
339724,
},
["Jaina Transition to Iceberg"] = {
289077,
290346,
},
["Tromba de hielo"] = {
375716,
375717,
375718,
1276948,
1276959,
1276967,
1276973,
},
["Ventisca en ciernes"] = {
289379,
},
["Ráfaga caótica"] = {
1214959,
},
["Nieve recolectada"] = {
289405,
289408,
289411,
},
["Asedio congelado"] = {
289855,
},
["Escalofrío perpetuo"] = {
289526,
},
["Profundidades agitadas"] = {
289600,
289617,
289618,
289619,
289621,
},
["Polvo cristalino"] = {
289940,
1292553,
1298109,
},
["Haz de elemental de las mareas"] = {
289966,
},
["Escarcha replicante"] = {
290087,
290166,
},
["Caja celeste de Jaina"] = {
290269,
},
["Vientos frígidos de la comandante"] = {
290366,
},
["Escape ligado al hielo"] = {
290878,
},
["Furia de tempestad"] = {
388424,
388425,
},
["Frost Bolt - Sound Test - (TEMP)"] = {
292275,
},
["Piso de friosombra"] = {
292939,
},
["Hysteria Exclusion Aura"] = {
292976,
},
["Erupción enloquecedora"] = {
316308,
},
["Escupitajo congelado"] = {
293055,
},
["Esencia oceánica"] = {
293488,
},
["Resonancia inestable: Océano"] = {
293662,
},
["Exposición gélida"] = {
294265,
296570,
300549,
},
["Marea ahogante"] = {
295257,
},
["Helada rebosante"] = {
295415,
},
["Estigma de escarcha"] = {
295576,
295577,
},
["Saeta de escarcha"] = {
295702,
295704,
303401,
},
["Tempestad ancestral"] = {
295907,
295916,
295920,
296341,
296342,
},
["Eco de Azeroth"] = {
295980,
},
["Runa de tormenta"] = {
296245,
},
["Ánima de tormenta"] = {
296408,
},
["Arcanado"] = {
296419,
296421,
304068,
304070,
},
["Explosión de arcanado"] = {
296428,
296430,
296449,
304065,
304066,
304067,
},
["Flotabilidad"] = {
296648,
},
["Onda expansiva"] = {
296688,
404821,
404830,
},
["Ventarrón"] = {
296701,
304098,
},
["Invocar tormentilla"] = {
304193,
},
["En soledad"] = {
297672,
297673,
312811,
312824,
312826,
},
["Pulverizador desinfectante"] = {
297901,
297904,
298133,
},
["Aumento de corriente"] = {
298054,
298055,
298056,
},
["Combatiendo incendios"] = {
298101,
},
["Orbe mareal"] = {
298115,
},
["Apagando incendios"] = {
298118,
},
["Explosión de las mareas"] = {
298356,
},
["Lanza congelada"] = {
298574,
299222,
299235,
356414,
},
["Marea de restauración"] = {
298641,
},
["Llamar"] = {
299094,
302141,
303797,
303799,
342187,
343423,
},
["Llamado del océano"] = {
299418,
299421,
299427,
299555,
},
["Tromba gélida"] = {
299423,
299424,
299425,
299426,
299532,
300556,
392493,
392496,
392498,
1223020,
1223021,
1223024,
},
["Cántico ankoano"] = {
299744,
},
["Vórtice de tifón"] = {
299755,
299804,
304222,
},
["Tormenta de las mareas"] = {
299778,
299881,
},
["Lluvia de las mareas"] = {
299779,
299880,
299899,
},
["Gran salpicadura"] = {
299780,
},
["Estallido glacial"] = {
299828,
299844,
1280780,
},
["Púa congelada"] = {
299850,
},
["Carga feroz"] = {
300550,
},
["Explosión salobre"] = {
299965,
},
["Cordura temporal"] = {
300100,
},
["Burbuja reactiva"] = {
300440,
300493,
},
["Erupción ferviente"] = {
301808,
},
["Ruptura poderosa"] = {
300545,
},
["Géiser efusivo"] = {
300590,
300593,
300595,
},
["Pulverizador purificador"] = {
300894,
},
["Naga Spawn Visual"] = {
300973,
},
["Vínculo esencial"] = {
1243162,
},
["Temblores venenosos"] = {
305290,
},
["Aguas profundas potenciadas"] = {
301883,
301885,
},
["Vejiga llena de agua"] = {
301987,
301988,
302635,
},
["Resistencia a la escarcha"] = {
390528,
},
["Imagen acuosa"] = {
302412,
},
["Decreto de la reina: Imparable"] = {
302417,
302418,
},
["Fragmento de escarcha corrupta"] = {
302454,
},
["Inundación creciente"] = {
302550,
302580,
},
["Mareas ondulantes"] = {
303389,
},
["Azote mareal"] = {
303167,
398796,
},
["Furia del océano"] = {
303302,
303303,
303304,
303305,
},
["¡Plop!"] = {
449859,
449862,
471711,
1258154,
1266340,
1298878,
},
["Lanza temblorosa"] = {
303560,
},
["Mareas rugidoras"] = {
303532,
303536,
},
["Salva de saetas de escarcha"] = {
303550,
},
["Saeta temblorosa"] = {
303559,
},
["Invocar elemental glaciar"] = {
303738,
303739,
314602,
},
["Escarcha abrumadora"] = {
303875,
},
["Vejiga llena de pintura"] = {
304103,
304104,
},
["Terror del mar"] = {
304725,
},
["Tromba glacial"] = {
304403,
304406,
304476,
1239746,
1297730,
},
["Torrente de escarcha"] = {
304507,
304508,
304509,
304512,
304514,
},
["Maldición de las mareas: Agua oscura"] = {
304619,
},
["Gota de las mareas"] = {
304716,
305286,
},
["Tridente de escarcha"] = {
304827,
},
["Ecos de Mardivas"] = {
304927,
},
["Escarchadora"] = {
304996,
304997,
},
["Bendición de la reina"] = {
305010,
},
["Canal de agua (cosmético)"] = {
305033,
},
["Toque de furia congelada"] = {
305042,
305043,
308194,
},
["[DNT] Orange Paint Filled Bladder"] = {
305193,
305304,
},
["[DNT] Green Paint Filled Bladder"] = {
305194,
305305,
},
["[DNT] Blue Paint Filled Bladder"] = {
305195,
305303,
},
["Acuerdo de prisionero"] = {
305295,
},
["Tajo marino"] = {
456302,
},
["Test Sound Frostbolt [DNT]"] = {
305783,
},
["Furia abrumadora"] = {
374037,
},
["Caparazón agrietado"] = {
1279516,
},
["Escudar a Chichón"] = {
308654,
},
["Tormenta congelada"] = {
309400,
309451,
309572,
309573,
},
["Lapislázuli inestable"] = {
309427,
},
["Impulsor aéreo"] = {
388569,
},
["Flor de aguas profundas"] = {
310226,
310228,
310230,
},
["Resolución volátil"] = {
311638,
},
["Mirada de inquisidor"] = {
386401,
386402,
386448,
},
["Ventisca aullante"] = {
354198,
354206,
354208,
354212,
354529,
359397,
362494,
362495,
362499,
362893,
362898,
},
["Bomba de ánima activada al morir"] = {
313576,
313578,
},
["Quemadura de escarcha"] = {
314856,
},
["Invocación de Congelado"] = {
314873,
},
["Oleada de almas"] = {
434711,
435802,
439851,
442664,
443404,
455804,
455857,
},
["Corona de los cosechadores"] = {
332853,
},
["Varita de congelación"] = {
315288,
315289,
315293,
337194,
},
["Coraza de corazón gélida"] = {
315300,
315312,
315313,
},
["Avena espectral"] = {
315319,
347978,
},
["Pasos cautos"] = {
315700,
315702,
315709,
},
["Desprecio"] = {
315710,
315715,
315718,
},
["Derrame rúnico"] = {
440097,
},
["Parca de escarcha"] = {
1233351,
1233609,
1233619,
1233621,
},
["Infundir"] = {
387618,
387619,
454691,
},
["Constricción helada"] = {
320788,
323730,
357298,
397385,
},
["Anillo de escarcha"] = {
321329,
},
["Égida ligada al hielo"] = {
321368,
321370,
321754,
321755,
},
["Púas óseas"] = {
321652,
1305702,
1305766,
},
["Presencia hipotérmica"] = {
321995,
},
["Alafuria"] = {
324919,
},
["Infundido"] = {
384264,
463944,
},
["La cacería"] = {
370965,
370966,
370969,
370970,
370971,
1227823,
1227846,
},
["Semblante efímero"] = {
323741,
},
["Vientos segadores"] = {
324362,
324372,
},
["Púas frígidas"] = {
324391,
},
["[DNT] Test Sound Anima Bastion Bolt"] = {
324389,
},
["[DNT] Test Sound Anima Bastion Nova"] = {
324420,
},
["[DNT] Test Sound Anima Bastion Bolt Heavy"] = {
324654,
},
["[DNT] Test Sound Anima Bastion Nova Heavy"] = {
325079,
},
["[DNT] Test Sound Anima Bastion Forsworn Bolt"] = {
325373,
},
["Ola primordial"] = {
375982,
375984,
375985,
428332,
},
["Furia de las sombras"] = {
326475,
},
["Tormenta helada"] = {
326588,
},
["Frente frío"] = {
382110,
382113,
413275,
436574,
436575,
451989,
},
["Fragmentos glaciales"] = {
327498,
},
["Carne de cañón para la llama"] = {
342357,
},
["Frío inclemente"] = {
328179,
328181,
},
["Hielo navaja"] = {
328211,
328212,
},
["Bendición de invierno"] = {
328506,
388012,
},
["Ascensión divina"] = {
329541,
},
["Helado"] = {
328664,
},
["Les advertí…"] = {
329174,
},
["¡Enfrenta las consecuencias!"] = {
329175,
},
["Helar sangre"] = {
329728,
},
["Mojo del tejehechizos"] = {
330560,
},
["Esquirla helada"] = {
330553,
},
["GGO - Test Spell - Aura"] = {
330588,
},
["Congelación acechante"] = {
330858,
330888,
},
["Escarcha espiritual"] = {
330875,
},
["Falla gélida"] = {
330953,
330956,
341854,
},
["Fragmento de escarcha de alma"] = {
330958,
},
["Lubricar"] = {
331379,
},
["Resbalón"] = {
331381,
},
["Potenciar guardaalmas"] = {
331516,
331571,
},
["Supercepa"] = {
331959,
1242078,
},
["Aliento de draco ancestral"] = {
332365,
332531,
332773,
},
["Conjuro de escarcha"] = {
332652,
332653,
},
["Burbuja ligera"] = {
333692,
403077,
},
["Mordedura elemental"] = {
333931,
},
["Cabezazo aplastante"] = {
445581,
},
["Actualizar marcador"] = {
334001,
},
["Destrozar prisión"] = {
334389,
},
["Fragmentos empaladores"] = {
334394,
334489,
},
["Estallido congelado"] = {
334418,
334419,
},
["Pies helados"] = {
334845,
334866,
407581,
407582,
407648,
},
["Jump [DNT]"] = {
400951,
},
["Talismán de discordia"] = {
338129,
},
["Fractura de alma"] = {
348072,
348076,
},
["Pulso congelante"] = {
335956,
},
["Extremidades congeladas"] = {
335946,
},
["Tormenta congelante"] = {
336316,
336318,
336319,
336321,
},
["Frío implacable"] = {
336460,
},
["Núcleo tembloroso"] = {
336472,
},
["Reflejo cristalino"] = {
1247544,
},
["Cascada de hielo"] = {
337416,
337417,
337418,
},
["Siemprescarcha"] = {
337989,
376974,
},
["Figurilla de carnepétrea"] = {
338066,
347984,
},
["Vientos glaciales"] = {
338412,
355058,
},
["Frenesí desatado"] = {
338501,
376907,
},
["Cadenas espectrales"] = {
338509,
338514,
},
["Celeridad de fuego vil"] = {
338804,
389847,
},
["Libertad demoníaca"] = {
339051,
},
["Herida expuesta"] = {
339229,
},
["Guja dentada"] = {
390155,
},
["Zarzas de escalofrío perpetuo"] = {
339301,
339309,
},
["Bozal de demonio"] = {
1266616,
},
["Erupción de cristal"] = {
340165,
},
["[DNT] Test Sound Anima Ardenweald"] = {
340878,
},
["Fragmento de friosombra"] = {
341852,
},
["Aliento de friosombra"] = {
341856,
},
["Barrido congelante"] = {
341871,
},
["Golpe helado"] = {
342240,
384357,
466467,
466469,
470194,
},
["Atenuación de estigia"] = {
342485,
},
["Tempestad de gujas"] = {
342817,
342857,
},
["Tajo helado"] = {
342922,
},
["Runa hielaalmas"] = {
343172,
},
["Nova de escarcha mejorada"] = {
343183,
},
["Llamado del Rey del Sol"] = {
343222,
},
["Lich Boss Shortcut [DNT]"] = {
343799,
},
["Escalofrío sepulcral"] = {
344715,
},
["Ruptura de alma"] = {
437161,
439143,
440772,
},
["Armadura de negociante"] = {
347993,
},
["Cólera glacial"] = {
346469,
353808,
1239874,
1297723,
},
["Destrucción gélida"] = {
346530,
356957,
},
["Invocar a la tierra"] = {
354575,
354576,
354577,
},
["Canalizar hielo"] = {
348147,
348148,
351837,
351838,
352843,
354476,
354573,
354574,
},
["Eliminar fragmento de alma"] = {
348431,
},
["Código de anulación: Fryse"] = {
348450,
},
["GGO - Test Spell - Shield"] = {
348637,
},
["Esquirla glacial"] = {
348777,
},
["Suelo gélido"] = {
349050,
349053,
349139,
349150,
},
["Saeta de hielo"] = {
350002,
},
["Mirada aplastante de Arthura"] = {
350040,
356075,
},
["Glacial Spike Near Death Cosmetic"] = {
350273,
},
["Procesión afligida"] = {
350388,
},
["Tormento implacable"] = {
350520,
},
["Fragmentos de destino"] = {
350541,
350542,
352744,
},
["Esquirla del destino"] = {
350553,
350555,
357159,
},
["Chilled Damage OR Damage against Frozen Targets"] = {
351635,
},
["Caparazón congelado"] = {
351762,
},
["Poder inexplicable"] = {
352601,
352603,
352604,
352605,
352606,
},
["Golpe entumecedor"] = {
413538,
416809,
},
["Baldíos Helados"] = {
354033,
},
["Falla de caos"] = {
354642,
354849,
},
["[DNT] Test Sound - Cry Emote Sound"] = {
354784,
},
["Glifo de desintegración"] = {
355020,
},
["Esquirlas frígidas"] = {
354933,
354934,
354935,
},
["Tromba de cometas"] = {
354936,
354937,
354938,
},
["Límite de Espacio de lucha"] = {
355142,
355143,
355144,
},
["Test Weather"] = {
355196,
},
["Pisotón de las mareas"] = {
355429,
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
["Presencia escalofriante"] = {
355711,
375825,
396207,
396212,
},
["Fragmento de Cor"] = {
355741,
},
["Fragmento de Kyr"] = {
355743,
},
["Fragmento de Tel"] = {
355748,
},
["Corazón congelado"] = {
355759,
},
["Escarcha gélida"] = {
356257,
1313393,
},
["Marca caótica - Escarcha"] = {
356659,
},
["Colmillo goteante"] = {
356831,
},
["Vientos de Corona de Hielo"] = {
356941,
356986,
},
["Fragmento siniestro de Cor"] = {
357034,
},
["Fragmento siniestro de Kyr"] = {
357035,
},
["Fragmento siniestro de Tel"] = {
357036,
},
["Fragmento desolado de Cor"] = {
357052,
},
["Fragmento desolado de Kyr"] = {
357053,
},
["Fragmento desolado de Tel"] = {
357054,
},
["Fragmento premonitorio de Cor"] = {
357062,
},
["Fragmento premonitorio de Kyr"] = {
357063,
},
["Fragmento premonitorio de Tel"] = {
357064,
},
["Fragmento ominoso de Cor"] = {
357073,
},
["Fragmento ominoso de Kyr"] = {
357074,
},
["Fragmento ominoso de Tel"] = {
357075,
},
["Brisa letal"] = {
357278,
357279,
},
["Presa aislada"] = {
357305,
357323,
},
["Ventilación de calor"] = {
357321,
},
["Torrente de alma de llamas"] = {
357331,
357333,
},
["Púas de caparazón teñidas de escarcha"] = {
357409,
},
["Aplauso hielahuesos"] = {
357510,
},
["Rasgadura gélida"] = {
357591,
},
["Aliento de la guardiana"] = {
358834,
358835,
},
["Corriente de escalofrío mortal"] = {
357638,
},
["Resguardo almaescarcha"] = {
357641,
},
["Campo defensivo"] = {
357738,
},
["Forja de los progenitores"] = {
362389,
},
["Icenado"] = {
358179,
358180,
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
["Derresolución"] = {
359686,
366365,
368741,
},
["Égida de la Devoratormentas"] = {
359655,
},
["Crecimiento progenitor"] = {
362574,
},
["Varita de escarcha"] = {
360872,
},
["Explosión refractada"] = {
366691,
},
["Ola de desintegración"] = {
360998,
},
["Invocar elemental de algas"] = {
361070,
361087,
},
["Invocar elemental de lava"] = {
361549,
361550,
},
["Escarcha mordaz"] = {
362059,
388924,
},
["Volver a Agonía de Reyes"] = {
363021,
},
["Ataque ártico"] = {
364384,
},
["Retroalimentación de estasis"] = {
364074,
374633,
},
["Ritual de ruina"] = {
364349,
387156,
387157,
},
["Temporizador de restos"] = {
365291,
},
["Sentencia retorcida"] = {
369165,
},
["Destrucción de vanguardia de Jaina"] = {
368489,
},
["Favor de inminencia invernal"] = {
368693,
368698,
},
["Romper el sello"] = {
368948,
},
["Ojo de infinidad"] = {
369375,
397565,
411165,
},
["Manantial de magia"] = {
369459,
372571,
372581,
},
["Ampolla de preservación gélida"] = {
371036,
},
["Ampolla de furia glacial"] = {
374241,
},
["Ampolla de delicadeza humeante"] = {
393717,
395805,
},
["Ampolla de percepción cristalina"] = {
393714,
395804,
},
["Escarchispa persistente"] = {
370794,
},
["Helada despierta"] = {
370880,
},
["Tumba de escarcha"] = {
371591,
},
["Catástrofe reciente"] = {
371001,
},
["Emisor de reconfiguración"] = {
371275,
},
["Preservación gélida"] = {
371251,
},
["Preservación devastada"] = {
371253,
},
["Iced Phial of Corrupting Rage (OLD DNT)"] = {
371260,
},
["Caos elemental: Escarcha"] = {
371353,
},
["Frío entumecedor"] = {
371489,
436576,
},
["Nevasca primigenia"] = {
371836,
391599,
},
["Infusión de escarcha"] = {
371887,
372565,
372568,
373727,
463408,
1308625,
},
["Impulsor de Congelación profunda"] = {
371938,
},
["Oleada elemental"] = {
371971,
371977,
371981,
397528,
},
["Expulsión de escarcha"] = {
371979,
},
["Glaciar aplastante"] = {
372310,
},
["Desintegración en masa"] = {
411354,
},
["Púa de carámbano"] = {
372448,
},
["Aluvión de nieve"] = {
372452,
},
["Vértice helado"] = {
372539,
372540,
},
["Frío invasivo"] = {
372648,
},
["Escalofrío primigenio"] = {
372682,
373589,
},
["Garras frías"] = {
1305233,
1305234,
},
["Escudo de hielo"] = {
372743,
372749,
384933,
},
["Tormenta gélida"] = {
372851,
372961,
383925,
383984,
384001,
384002,
384097,
385518,
385621,
395186,
397076,
397077,
401848,
1307308,
},
["Burbuja sofocante"] = {
372862,
454524,
},
["Afinidad azur"] = {
376890,
},
["Baluarte de hielo"] = {
372988,
},
["Despertar crías"] = {
373037,
373046,
374016,
374035,
384346,
385641,
396065,
},
["Amarre de hielo"] = {
397252,
397253,
397254,
397255,
397256,
397257,
397259,
397260,
},
["Furia glacial"] = {
373265,
374087,
},
["Pluma glacial"] = {
373556,
373559,
},
["Paso de ráfaga"] = {
373592,
373600,
373604,
},
["Sobrecarga de escarcha"] = {
373680,
373686,
373688,
},
["[DNT] Gelikyr Overlook Water Beam"] = {
373687,
},
["Vástago sañoso"] = {
373751,
},
["Weakening Poison"] = {
373784,
},
["Ira corruptora"] = {
374002,
},
["Escalofrío de las profundidades"] = {
374249,
374250,
},
["[DNT] Gelikyr Overlook Arcane Beam"] = {
374274,
},
["Bomba de energía"] = {
374341,
374343,
},
["Restauración del cuidaescamas"] = {
374392,
},
["Disminución de temperatura"] = {
374399,
},
["Convergence Energize"] = {
374433,
},
["Gargantilla de protección"] = {
375285,
},
["Ataduras de escarcha"] = {
374623,
},
["Barrera primigenia"] = {
374779,
},
["Cambio primigenio"] = {
374861,
},
["Ruptura primigenia"] = {
374864,
},
["Dominación de la escarcha"] = {
374916,
396072,
396074,
396108,
396109,
},
["Elementos en letargo"] = {
375233,
},
["Lazo elemental - Escarcha potenciada"] = {
375343,
},
["Aliento oceánico"] = {
375351,
375353,
376670,
456135,
456136,
},
["Rabieta gélida"] = {
375457,
375458,
},
["Intensidad arcana"] = {
375618,
},
["Grillete de hielo"] = {
375671,
},
["Trecho de la eternidad"] = {
375757,
},
["Ira de la guardiana de la nidada"] = {
375829,
},
["Oleada glacial"] = {
375951,
375952,
375954,
386559,
386562,
386612,
454671,
},
["Escalofriante"] = {
375967,
375969,
375970,
},
["Fauces expansivas"] = {
376156,
},
["Mareas refrescantes"] = {
376171,
},
["Afinidad primigenia"] = {
376578,
},
["El poder del agua"] = {
376206,
376226,
},
["Dardo de agua"] = {
376426,
1240178,
},
["Bola de nieve mágica"] = {
376918,
376932,
376944,
393982,
},
["Cortahielo"] = {
377105,
},
["Dominio congelado"] = {
377253,
},
["Ayuda de criafría"] = {
377243,
377245,
},
["Marea refrescante"] = {
448441,
},
["Divergencia mareal"] = {
377341,
377348,
377370,
},
["Barrera acuosa"] = {
377402,
},
["Globo gélido conjurado"] = {
377451,
381824,
},
["Trampa mortal de sangrehielo"] = {
382131,
},
["Ataduras gélidas"] = {
377488,
},
["Vínculo de escarcha"] = {
377501,
},
["Escarcha condensada"] = {
377503,
},
["Golpe de tsunami"] = {
377570,
},
["Erupción de escarcha"] = {
377608,
},
["Rápidos de sanación superior"] = {
377947,
377950,
},
["Salto gélido"] = {
378113,
},
["Embate de la marea"] = {
378128,
378129,
455304,
},
["Furia primordial"] = {
378193,
388845,
},
["Explosión dracónica"] = {
391424,
},
["Período invernal"] = {
378406,
},
["Tormenta de nieve intensa"] = {
378731,
378754,
},
["Inundar"] = {
388882,
},
["Criofilia"] = {
378849,
},
["Golpe escalofriante"] = {
378873,
},
["Frío desgarrador"] = {
378919,
},
["Perforación ártica"] = {
378922,
},
["Frío astillante"] = {
379049,
},
["Barrera congelante"] = {
379080,
381590,
},
["Escalofrío intenso"] = {
381006,
391634,
},
["Piedras de granizo"] = {
381244,
386118,
386120,
386131,
386134,
1247742,
},
["Aguas de las cascadas"] = {
381312,
},
["Púas gélidas"] = {
381408,
},
["Moco frígido"] = {
381537,
381538,
},
["Remolino viviente"] = {
381685,
384327,
},
["Maldición de permaescarcha"] = {
381765,
},
["Red cristalina"] = {
382130,
394618,
},
["Trampa mortal de diamante"] = {
397405,
397407,
397510,
397511,
397746,
},
["Postura elemental: Hielo"] = {
382133,
},
["Despertar helado"] = {
384694,
385811,
},
["Hielo rígido"] = {
382481,
},
["Anulación de mecanismo"] = {
382501,
382502,
},
["Barrera de hielo masiva"] = {
382561,
},
["Oleada de agua"] = {
383084,
},
["Golpe de fango"] = {
383097,
},
["Tsunami devastador"] = {
383159,
383204,
387357,
387599,
387634,
388712,
427888,
427893,
},
["Salva de saliva"] = {
383236,
383238,
383240,
450428,
450430,
},
["Bombas de granizo"] = {
383972,
383982,
384022,
384024,
396042,
},
["Descarga de cenizas"] = {
1305860,
},
["Flagelo helado"] = {
384385,
},
["Burbuja potenciadora"] = {
384475,
},
["Hambre frenética"] = {
455281,
},
["Mirada desgarradora"] = {
384993,
},
["Infundido con escarcha"] = {
385001,
},
["Estado de flujo"] = {
1249540,
},
["Tormenta pluvial"] = {
434288,
434289,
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
["Iridiscencia: Azul"] = {
386399,
399370,
},
["Convocatoria glacial"] = {
386440,
},
["¡Basta!"] = {
386518,
386520,
},
["Llamar carámbano"] = {
386602,
},
["Helada del despertar"] = {
386623,
},
["Carámbano frío"] = {
386625,
},
["Convocación glacial"] = {
386661,
},
["Hielo pulverizador"] = {
386700,
1291706,
},
["[DNT] 10FX Ice Beam"] = {
386703,
},
["Convocatoria primigenia"] = {
386766,
},
["Vientos polares"] = {
386741,
386743,
},
["Frío congelante"] = {
386770,
394255,
431772,
},
["Transferencia primigenia"] = {
386795,
},
["Devastación helada"] = {
387151,
387152,
},
["Invocar tsunami"] = {
387253,
},
["Glóbulo infundido"] = {
387362,
387363,
387466,
387469,
387472,
387474,
},
["Golpe de borrasca"] = {
387504,
454687,
},
["Glóbulos infundidos"] = {
387559,
388610,
},
["Inundación concentrada"] = {
387571,
},
["Confluencia elemental inestable"] = {
387863,
},
["Escudo glacial"] = {
388084,
},
["Cicatriz de alma"] = {
390181,
},
["Bola de nieve gigante"] = {
388225,
},
["Atropello congelado"] = {
388305,
},
["Puñetazo colmillarr"] = {
388383,
},
["Naufragio"] = {
388420,
},
["Gran bola de nieve"] = {
388573,
},
["Hielo inmovilizante"] = {
388767,
},
["Colmillos congelados"] = {
388669,
},
["Olas violentas"] = {
388758,
388760,
388786,
388788,
},
["Vivificación vivaz"] = {
388812,
392883,
},
["Embozo congelado"] = {
388918,
388920,
388949,
},
["Frío paralizador"] = {
388929,
389058,
389278,
389285,
389286,
},
["Romper el hielo"] = {
388948,
389317,
389319,
389323,
},
["Descarga de escarcha maldita"] = {
389096,
},
["Tormenta glacial"] = {
389287,
389289,
},
["Descongelamiento veloz"] = {
389204,
389205,
},
["Aquanova"] = {
389474,
389475,
},
["Inundación gélida"] = {
389482,
},
["Devoción congelada"] = {
390350,
},
["Hielo intenso"] = {
389560,
},
["[DNT] Primalist Tomorrow Wave 01 Start"] = {
389744,
},
["[DNT] Primalist Tomorrow Wave 02 Start"] = {
389758,
},
["[DNT] Primalist Tomorrow Wave 03 Start"] = {
389759,
},
["[DNT] Primalist Tomorrow Wave 04 Start"] = {
389760,
},
["[DNT] Dissolve"] = {
389772,
},
["Sigilo de la miseria"] = {
1225303,
},
["Sigilo de maldad"] = {
389815,
389860,
390163,
},
["Ciclón de escarcha"] = {
390006,
390111,
390118,
},
["Sobrecarga de sangre"] = {
390211,
},
["Garras congelantes"] = {
390223,
},
["Explosión de vísceras"] = {
1280645,
},
["Géiseres gélidos"] = {
390327,
390334,
},
["Baño gélido"] = {
390326,
},
["Aniquilación glacial"] = {
390431,
394474,
},
["Domatorrentes"] = {
390459,
},
["Garras glaciales"] = {
390469,
394479,
},
["Marca del Ártico"] = {
390471,
},
["Afluencia helada"] = {
390473,
},
["Tromba fluvial"] = {
390560,
},
["Mirada de Diurna"] = {
390561,
390569,
},
["La Guarida de la Nidada"] = {
390573,
394212,
},
["Overload - Frozen (DNT)"] = {
390748,
},
["Escarcha sobrecargada"] = {
390758,
},
["Primal Avatar Cosmetic"] = {
390796,
},
["Torrente gélido"] = {
391019,
391021,
391022,
395873,
},
["Aliento frioarcano"] = {
391118,
391120,
},
["[DNT] Icy Boulder"] = {
391207,
},
["Tempestad frígida"] = {
391425,
},
["[DNT] Gelikyr Overlook Ice Beam"] = {
391442,
},
["[DNT] Elemental Spawn"] = {
391655,
394534,
},
["Flujo de hielo"] = {
391659,
},
["Clima gélido"] = {
392044,
},
["Flema de escarcha"] = {
392482,
411159,
1262739,
1277000,
},
["Vórtice de hielo"] = {
392681,
392684,
},
["Cadenas heladas"] = {
392695,
},
["Escupitajo frígido"] = {
392724,
},
["Vendaval glacial"] = {
392773,
392774,
392804,
},
["Marea agresiva"] = {
393011,
393012,
393033,
393046,
},
["Punición de escarcha"] = {
393296,
393297,
},
["Escarcha maldita"] = {
393326,
},
["Aliento congelado"] = {
393327,
},
["Deshidratación"] = {
393366,
},
["Atmósfera congelante"] = {
393544,
},
["Water Missile [DNT]"] = {
393726,
},
["Rocío congelante"] = {
393810,
396738,
},
["Telaraña congelada"] = {
393813,
},
["Veneno congelante"] = {
393835,
393843,
},
["Caracola asfixiante"] = {
393836,
395652,
395655,
},
["Trampa para cangrejos"] = {
394272,
},
["Drenar agua"] = {
394345,
},
["Zarpa helada"] = {
394355,
},
["Arroyo impetuoso"] = {
394525,
394530,
},
["Furia frígida"] = {
394708,
},
["Embate congelado"] = {
394641,
},
["Escarcha rebosante"] = {
394686,
394710,
394711,
394712,
},
["Detonación de escarcha"] = {
394705,
394706,
},
["Ira del río"] = {
394717,
},
["Aplastadiques"] = {
394721,
},
["Ráfaga fluida"] = {
394764,
},
["Desestabilización de escarcha"] = {
394818,
394825,
396898,
},
["Desestabilización de tormenta"] = {
396905,
},
["Erupción escalofriante"] = {
394912,
},
["Explosión de carámbano"] = {
394977,
},
["Catástrofe azur"] = {
395300,
395304,
},
["Forjado en la escarcha"] = {
395646,
},
["Estallido acuático"] = {
395648,
},
["Barrera de escarcha"] = {
395817,
395820,
396005,
},
["Bendición de escarcha"] = {
395821,
395898,
},
["Soliloquio soporífero"] = {
395872,
},
["Pisotón helado"] = {
395899,
},
["Corte congelante"] = {
395924,
},
["Escarcha lúcida"] = {
395940,
},
["Colisión torrencial"] = {
395991,
},
["Lágrimas de dolor"] = {
396008,
396010,
},
["Explosión de granizo"] = {
396044,
1307297,
},
["Edema elemental"] = {
396084,
},
["Lluvia fétida"] = {
396116,
396117,
},
["Armonización primigenia"] = {
396241,
396242,
396243,
397532,
},
["Enterramiento de escarcha"] = {
396335,
},
["Tormento frígido"] = {
396366,
},
["Destrucción glacial"] = {
396370,
},
["Granizo glacial"] = {
396394,
},
["Ventisca frígida"] = {
396399,
},
["Rocío cristalizador"] = {
396454,
},
["Colisión de burbujas"] = {
396486,
396492,
},
["Escarcha convocada"] = {
396494,
},
["Garra glacial"] = {
396708,
},
["Colmillos glaciales"] = {
396751,
396759,
},
["Escudo congelado"] = {
396780,
},
["Persecución escalofriante"] = {
396786,
396797,
396810,
397088,
397089,
397090,
},
["Escarcha rafagosa"] = {
396795,
},
["Agresión congelada"] = {
396820,
},
["Moco congelante"] = {
396828,
396829,
},
["Descarga del invierno"] = {
396825,
},
["Explosión de burbuja de agua"] = {
396874,
},
["Tormenta de hielo inestable"] = {
397019,
397021,
},
["Primal Blizzard [DNT]"] = {
397124,
397127,
},
["Velo destructor"] = {
397382,
},
["Velo destruido"] = {
397384,
},
["Charco de olas"] = {
397784,
397787,
},
["Géiser corrupto"] = {
397788,
397789,
397790,
397793,
},
["Vórtice corrupto"] = {
397796,
397797,
397798,
397799,
},
["Aplastamiento de avalancha"] = {
397806,
397809,
397811,
397813,
397814,
397869,
398256,
398257,
398258,
398260,
398261,
398265,
398682,
398683,
398684,
398685,
398686,
398687,
398688,
398689,
},
["Cascada glacial"] = {
397874,
397896,
397900,
397901,
398211,
398212,
},
["Ola corrupta"] = {
397878,
},
["Inundación impetuosa"] = {
397881,
},
["Primacía invernal"] = {
398276,
398317,
398321,
398546,
398547,
398691,
398692,
398693,
398694,
398695,
399225,
399793,
400744,
},
["Deber del guardián"] = {
398324,
398666,
398668,
398672,
398673,
399785,
400741,
},
["Tromba amarga"] = {
398581,
398582,
398583,
398584,
398586,
},
["Quebrar estasis"] = {
398617,
399717,
},
["Agarre del invierno"] = {
398681,
},
["Contracorriente congelada"] = {
398690,
},
["Glakis Spawn Viz [DNT]"] = {
398843,
},
["Combo destructor"] = {
399335,
399343,
},
["Salva frígida"] = {
399504,
},
["Bombardeo azur"] = {
399721,
399722,
399739,
},
["Cavar más profundo"] = {
400025,
},
["Banda de fuerza amalgamada"] = {
400364,
},
["Invocación descontrolada"] = {
400583,
400584,
400607,
400611,
400612,
},
["Dominio del mar"] = {
400631,
400633,
400664,
400793,
},
["Lanzamiento de atormentador"] = {
400662,
400663,
},
["Poder fluyente"] = {
400835,
},
["Crecimiento de marea"] = {
400896,
400906,
},
["Espuma sofocante"] = {
400908,
400946,
400947,
},
["Death Message [DNT]"] = {
400949,
},
["Knockdown [DNT]"] = {
400981,
},
["Destruir bastón"] = {
400984,
},
["Hielo ancestral"] = {
401136,
},
["Oleada relumbrante"] = {
403047,
},
["Piedra de magma enfurecido"] = {
404741,
},
["Piedra vil entrópica"] = {
402934,
},
["Piedra de agua torrentosa"] = {
402939,
403381,
},
["Piedra de hielo congelante"] = {
402940,
403391,
},
["Piedra de escarcha helada"] = {
402941,
403392,
403393,
405273,
},
["Piedra de vapor rebosante"] = {
402942,
403408,
405118,
},
["Piedra pastel difuminada"] = {
402955,
405257,
},
["[DNT] Test Sound Infinite Dragon Bolt"] = {
403124,
405018,
405019,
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
["Introspección de Nasz'uro"] = {
403477,
403500,
405065,
},
["Liquidar"] = {
1284932,
},
["Bendición de la escarcha y la tierra"] = {
404078,
},
["Tromba salobre"] = {
404738,
404739,
},
["Fluir del agua"] = {
404818,
404824,
404826,
404914,
},
["Congelación estancada"] = {
404831,
},
["Andanada de géiseres"] = {
404928,
},
["Maleficio carcinológico"] = {
405115,
405122,
405137,
405143,
405283,
},
["Traslación de escarcha"] = {
405117,
},
["Dummy Channel Aura [DNT]"] = {
405294,
},
["Crabby Totem Spawn [DNT]"] = {
405297,
405298,
405299,
},
["Protección del mar"] = {
405331,
},
["Torbellino mareal"] = {
405893,
456320,
},
["Grieta de vapor"] = {
406724,
406727,
412979,
},
["Comentarios negativos"] = {
410934,
},
["Roca de tierra"] = {
407865,
407868,
},
["Necroescarcha"] = {
408026,
408029,
408038,
408044,
408051,
408084,
413605,
415448,
},
["10GFX_VoidCosmic_Shader"] = {
408232,
},
["[DNT] Test Sound Infinite Dragon Nova Heavy"] = {
408237,
},
["[DNT] Test Sound Shadowflame Bolt"] = {
408630,
408720,
408721,
},
["[DNT] Test Sound Shadowflame Nova Heavy"] = {
408725,
},
["[DNT] Test Sound Shadowlava Nova Heavy"] = {
408728,
},
["[DNT] Test Sound Shadowlava Bolt"] = {
408731,
408732,
408734,
},
["FX Test Shader [DNT]"] = {
409531,
422531,
1249816,
},
["Esencia de escarcha"] = {
409684,
},
["Congelación de las sombras"] = {
411579,
},
["Temperamento glacial"] = {
411551,
},
["Campo de Escarcha"] = {
409850,
440747,
455090,
},
["Infusión de dentealma"] = {
410007,
},
["Build"] = {
410293,
},
["Zarpas azures"] = {
410655,
},
["Escalofrío persistente"] = {
410879,
},
["Frost Breath [DNT]"] = {
410896,
},
["Presencia de Malygos"] = {
411081,
411089,
},
["Invocar materia viscosa"] = {
411183,
},
["¡Helado!"] = {
411243,
},
["Salva de rayo de pez"] = {
411300,
},
["Escupitajo de agua"] = {
411393,
},
["Ráfaga salobre"] = {
411399,
},
["Tromba espumosa"] = {
411407,
411610,
},
["[DNT] Test Spell: Missile"] = {
411462,
},
["Capón empapado"] = {
411644,
},
["Muuurrrrrrrrrrrrrrrrgle"] = {
411765,
},
["Calor sanador"] = {
413348,
},
["Frío polar"] = {
414658,
},
["Forma de exánime"] = {
415033,
415133,
415170,
},
["Toque de exánime"] = {
415052,
},
["Escarcha de exánime"] = {
415132,
},
["General de la Plaga"] = {
415172,
415195,
},
["Orden directa: “Acábalo”."] = {
415200,
},
["Recuperación fúngica"] = {
416108,
},
["[DNT] Test Sound Titan Nova Heavy"] = {
416755,
},
["[DNT] Test Sound Titan Bolt"] = {
416757,
416758,
416759,
},
["Travesura de Menethil"] = {
416766,
},
["Turbas congeladas"] = {
416773,
},
["Enseña del caos - Copia"] = {
416830,
},
["Remolino húmedo"] = {
417313,
},
["Bendición del invierno"] = {
417489,
},
["Criopatía"] = {
417492,
},
["Ventisca ferviente"] = {
418161,
418163,
},
["Vileza frígida"] = {
418188,
},
["Corte de la Plaga"] = {
418225,
},
["Enjambre amargo"] = {
418233,
418234,
},
["Poder del Rey"] = {
418333,
},
["Ruina de Ymiron"] = {
418335,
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
["Rayo astillante"] = {
418735,
1281789,
},
["Tajo caótico"] = {
419174,
},
["Paliza vil"] = {
419241,
},
["Brecha caótica"] = {
419289,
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
["Cantimplora"] = {
419830,
},
["Hidrocañón"] = {
419960,
419962,
419964,
419976,
1257190,
1257191,
1257193,
1257195,
},
["Mareaespada"] = {
420162,
},
["Ola turbulenta"] = {
420165,
},
["Tormenta de nieve furiosa"] = {
420169,
},
["Max A Shader Test Spell - Shader"] = {
420427,
},
["Aluvión glacial"] = {
420444,
},
["Mordedura imbuida de energía vil"] = {
420613,
},
["Estallo"] = {
433830,
},
["Deshilvanar"] = {
1264378,
1264379,
},
["10FX - Raid3 - KeeperOfFlame - Ash Shader"] = {
421607,
},
["Frozenheart's Wrath - 3 [DNT]"] = {
422974,
},
["Frozenheart's Wrath - 2 [DNT]"] = {
422984,
},
["Cólera del Almahelada"] = {
422988,
},
["Baluarte del invierno"] = {
423903,
},
["Flujo congelante"] = {
424379,
424384,
},
["Latigazo frenético"] = {
424584,
1258391,
},
["[DNT] Cone Attack"] = {
426141,
},
["Sueño aletargado"] = {
426388,
},
["Fusión fría"] = {
426845,
426849,
},
["Furia torrencial"] = {
427498,
427500,
},
["Furia terrestre"] = {
427509,
},
["Oleada del invierno"] = {
427759,
427760,
427762,
},
["Géiseres"] = {
427771,
},
["Fusión glacial"] = {
428082,
428084,
},
["Sofocando"] = {
428168,
},
["Disposición caótica"] = {
428493,
},
["Bombacuática"] = {
429176,
},
["[DNT] Elemental Barrage - Water"] = {
429767,
},
["Tromba de tierra"] = {
429774,
},
["[DNT] Elemental Barrage - Earth"] = {
429775,
},
["Pila de repollos"] = {
429920,
},
["Repollo"] = {
429928,
429957,
},
["Pila de zanahorias"] = {
429971,
},
["Arrojar almeja"] = {
430333,
},
["Pila de peces"] = {
430335,
},
["Pila de almejas"] = {
430336,
},
["Caparazón del Vacío"] = {
445262,
},
["Zambullida semiprofunda"] = {
430755,
},
["Descarga de pirofrío"] = {
431044,
468655,
1295919,
1295925,
},
["Infusión de pirofrío"] = {
431171,
},
["Potenciación de pirofrío"] = {
431186,
},
["Pirocongelación apresurada"] = {
1278079,
},
["Vil"] = {
431470,
},
["Extremidades paralizadas"] = {
431773,
},
["Tajo frígido"] = {
432141,
},
["Error de mezcla"] = {
433063,
},
["Marea oscura"] = {
455175,
},
["Agua de manantial primigenia"] = {
433726,
},
["Agua de manantial purificada"] = {
433734,
434218,
},
["Escarcha del manantial"] = {
433826,
433829,
},
["Salpicadura de ánade"] = {
434268,
434269,
},
["Banda del despertar"] = {
434417,
},
["Soltar bebidas"] = {
470007,
},
["Marca de la parca"] = {
434765,
436304,
439594,
439843,
448473,
},
["Parca macabra"] = {
434905,
441733,
443761,
},
["Rápido y doloroso"] = {
443560,
469169,
},
["Ofensiva asfixiante"] = {
435005,
},
["Torrente de muerte glacial"] = {
435010,
439539,
},
["Flecha escarchada"] = {
435278,
435287,
435289,
435293,
},
["Potenciación lumínica"] = {
436305,
455669,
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
["Mensajero de la muerte"] = {
437122,
440447,
},
["Elementos mutables"] = {
438005,
438120,
438384,
438389,
},
["Portador potenciado"] = {
438253,
440978,
},
["Respuesta helada"] = {
439840,
},
["Escudo de expulsión"] = {
439948,
440739,
},
["Siega de almas"] = {
440002,
469172,
},
["Fiebre de sangre"] = {
440005,
440769,
},
["Atado a la oscuridad"] = {
440031,
443532,
},
["Agarre tenaz"] = {
440033,
440035,
},
["Hoces gélidas"] = {
440135,
440238,
},
["¡Choca esos cinco!"] = {
447505,
},
["Terror de la muerte"] = {
440466,
440469,
},
["Daga de helada blanca"] = {
441305,
},
["Un festín de almas"] = {
440861,
},
["Caos intemporal"] = {
440916,
},
["Campo de hielo"] = {
440933,
},
["Atracción gélida"] = {
440939,
},
["Frío concentrado"] = {
441402,
},
["Caída en red"] = {
441715,
},
["¡Marchítate!"] = {
441894,
},
["Torrente acuoso"] = {
442095,
442098,
442100,
1272335,
1280112,
},
["Extracción acuática"] = {
442183,
},
["Red reactiva"] = {
442229,
},
["Resguardando hilos"] = {
442489,
},
["Presa herida"] = {
442808,
},
["[DNT] Test Sound Honey Bolt"] = {
442985,
442991,
442993,
},
["Almeja"] = {
443097,
},
["Presteza ancestral"] = {
443454,
},
["Ciclo de la muerte"] = {
443488,
},
["Muerte dolorosa"] = {
443564,
},
["Dolor predestinado"] = {
443585,
},
["Astilla de escarcha"] = {
443722,
},
["Tormenta de astillas"] = {
1247908,
},
["Toxina congelasangre"] = {
443981,
445974,
},
["Furia helada de Aterratrols"] = {
444834,
},
["Vial escarchado"] = {
444308,
},
["Instintos controlados"] = {
444487,
463192,
},
["No-muerte"] = {
444633,
444634,
},
["¡Explosión de agua!"] = {
445248,
},
["Cañón de agua eXtremo A. Z."] = {
445249,
},
["¡Mojado al eXtremo!"] = {
445306,
},
["¡Maestría en cañón de agua eXtremo!"] = {
445408,
},
["Oleada de burbujas"] = {
445772,
445776,
470590,
},
["Azote furioso"] = {
445805,
},
["Cañón de agua eXtremo R. S."] = {
445874,
},
["Cañón de agua eXtremo P. P."] = {
445919,
},
["Cañón de agua eXtremo A. M."] = {
445924,
},
["Selector de cañón de agua eXtremo"] = {
445930,
},
["Mininevera goblin"] = {
446042,
},
["Dirigible de surcabismos"] = {
455563,
},
["Explosión repelente"] = {
446232,
},
["Toxina hielasangre"] = {
447062,
447070,
},
["Pesadilla fatal"] = {
462435,
},
["Detonación glacial"] = {
448347,
449015,
},
["Tajo helado de Vx"] = {
450158,
450340,
},
["Frialdad de la muerte"] = {
454371,
454379,
},
["Oleada demoníaca"] = {
452416,
452435,
452489,
1245496,
},
["Efectos de fuego rápido"] = {
451272,
451502,
},
["Holy Fire Flashbang - 2 [DNT]"] = {
451286,
},
["¡Murgle-remolino!"] = {
451461,
451464,
},
["¡Purgle-purga!"] = {
451474,
451475,
},
["Pasos fluidos"] = {
451608,
},
["Estudiante del sufrimiento"] = {
453236,
},
["Mirada abisal"] = {
452497,
},
["Inyector de salud buscacorazones"] = {
452833,
},
["Inyector de salud buscacorazones {TEST}"] = {
452891,
},
["Inyector de salud buscacorazones {TEST2}"] = {
452900,
},
["Combustión helada"] = {
453432,
},
["Recuerdo de muerte burlada"] = {
453490,
453492,
},
["Alarido escalofriante"] = {
453577,
},
["Vómito salado"] = {
453732,
453733,
453747,
453748,
453757,
453760,
453761,
},
["Salva de descargas de escarcha"] = {
455093,
},
["Lanzas de permaescarcha"] = {
455122,
},
["Hasta que se cancele Uber DoT"] = {
455320,
},
["Escarcha de Kx"] = {
455351,
},
["Guadaña purulenta"] = {
1241719,
1241732,
},
["Azote de escarcha"] = {
455993,
1228433,
1228436,
1228440,
1228443,
1229279,
1229310,
1229311,
1229520,
1264028,
},
["Escarcha destrozada"] = {
455996,
},
["Aparición de ilusiones"] = {
456130,
456131,
456132,
},
["Marejada oceánica"] = {
456229,
},
["Cámara criogénica"] = {
456371,
},
["Hiperpirexia"] = {
458169,
},
["Puño de algas"] = {
456269,
},
["Trampa gélida"] = {
456722,
},
["Regeneración de hidrocaparazón"] = {
456735,
},
["Bombas de escarcha"] = {
456871,
},
["Tormentas de la marea"] = {
457442,
},
["Protección del clamamareas"] = {
457481,
457493,
457496,
},
["Confinamiento congelado"] = {
457567,
},
["Triturador de agua"] = {
458058,
},
["Arte de la espada del acechador"] = {
458097,
},
["Tajo glacial"] = {
458106,
},
["Paso del cazador"] = {
458122,
},
["Géiser cascada"] = {
458157,
},
["Furia mareal"] = {
458206,
},
["Pulverizador espumoso"] = {
458256,
458260,
},
["Marejada mortal"] = {
458289,
},
["Masacre de Val'kyr"] = {
459490,
},
["Lente de enfoque elemental"] = {
461193,
},
["Saeta de trocescarcha"] = {
462016,
},
["Guijarro de marea oscura"] = {
462060,
},
["Rezo oscuro"] = {
462663,
},
["Citrino de reina de la guerra rugiente"] = {
462964,
469397,
},
["Citrino de leviatán del fondo marino"] = {
468990,
},
["Citrino rúnico de vientocantor"] = {
465963,
},
["Citrino rúnico de morafosas"] = {
465962,
},
["Citrino rúnico de portador de tormentas"] = {
465961,
},
["Citrino de sobrestante submarino"] = {
462953,
},
["Frío atrapante"] = {
1258862,
},
["Tormenta de nieve ártica"] = {
462765,
},
["Pegote de escarcha"] = {
463418,
463419,
463420,
},
["Protección de guardaespaldas"] = {
465310,
},
["Botas destrozaescarcha"] = {
466470,
466476,
1221079,
1232971,
},
["Lanza destrozaescarcha"] = {
466477,
466480,
1224674,
},
["Frío de hidra"] = {
466495,
},
["Orbe del dominaolas mareaoscura"] = {
472337,
},
["Mojado"] = {
468573,
},
["Carnicería elemental"] = {
468660,
},
["Calamidad elemental"] = {
468663,
468665,
},
["Sombras congeladas"] = {
469072,
},
["Game Object Despawn Effect"] = {
469129,
},
["Escupida"] = {
469811,
},
["Embate de la parca"] = {
469870,
},
["Fragmento de pirofrío"] = {
469890,
},
["Salpicón tropical"] = {
470008,
},
["Bendición del habitante del mar"] = {
470197,
},
["Ráfaga de pirofrío"] = {
470596,
},
["Metamorfosis del Vacío"] = {
1217607,
},
["[DNT] Test Sound Gold Bolt Small"] = {
471712,
},
["[DNT] Test Sound Gold Bolt Medium"] = {
471713,
},
["[DNT] Test Sound Gold Bolt"] = {
471735,
},
["Armazón pacifista"] = {
472351,
},
["¡Plof!"] = {
1215908,
},
["[DNT] INSTANT Power Burn Test AreaTrigger"] = {
473256,
},
["Persecución vil"] = {
473928,
1223664,
},
["Lanzamiento de hacha"] = {
1214647,
1214663,
},
["[DNT] Test Sound Goblin Energy Large"] = {
474693,
},
["[DNT] Test Sound Goblin Energy Medium"] = {
474694,
},
["[DNT] Test Sound Goblin Energy Small"] = {
474695,
},
["FX Testing - Player Shader [DNT]"] = {
1213793,
},
["Detonación de gelibum"] = {
1214870,
},
["Misil antianticongelante"] = {
1214877,
},
["Pasos congelados"] = {
1214889,
},
["Bebida derramada"] = {
1215154,
1215158,
},
["Blue Nova - Transmitting"] = {
1215237,
},
["Sortija de Cyrce"] = {
1281243,
},
["Desplazamiento espacial"] = {
1216559,
},
["Recientemente dañado por Ventisca"] = {
1216988,
},
["Fragmento de alma de K'aresh"] = {
1216999,
},
["Escarcha primordial"] = {
1218116,
},
["Festín de esencia"] = {
1218538,
1221013,
},
["Revelación caótica"] = {
1220388,
},
["Barrera superpoderosa"] = {
1220758,
},
["[DNT] Ready Spellcast"] = {
1252370,
},
["Lazoescarcha"] = {
1220993,
},
["Tornado arcoíris"] = {
1222133,
},
["Diente de skrog"] = {
1223604,
},
["Potenciación maléfica"] = {
1226469,
},
["Cosecha astral"] = {
1231015,
},
["Hojas aullantes"] = {
1231082,
1231083,
},
["Grilletes congelados"] = {
1231016,
},
["Lanzador de sangre negra"] = {
1231232,
},
["[DNT] Entropic Embrace NPC"] = {
1232010,
},
["Transposición temporal"] = {
1236723,
},
["Vacío enfurecido"] = {
1233931,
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
["Cometa del Vacío"] = {
1235201,
1249141,
},
["Tormento glacial"] = {
1235549,
},
["Ráfaga arrasadora"] = {
1235635,
1235641,
},
["Sudario del invierno"] = {
1235829,
},
["Cólera de ventisca"] = {
1236289,
},
["Bendición de Nalorakk"] = {
1236351,
},
["Erupción de orbe del Vacío"] = {
1236788,
},
["[DNT] Test Sound Void Bolt Large"] = {
1237037,
},
["[DNT] Test Sound Void Bolt Medium"] = {
1237042,
},
["[DNT] Test Sound Void Bolt Small"] = {
1237043,
},
["Restauración del río"] = {
1237225,
},
["Fuerza torrencial"] = {
1237246,
},
["Tótem torrencial"] = {
1237262,
},
["[DNT] Test Sound Holy Retribution Bolt Stereo"] = {
1237329,
},
["[DNT] Test Sound Holy Retribution Bolt"] = {
1237333,
1237341,
1237343,
},
["[DNT] Test Sound Holy Retribution Nova Heavy"] = {
1237356,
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
["Alma de Velaryn"] = {
1237743,
},
["Alma de Ilyssa"] = {
1237760,
},
["Hoja de hechizo abrasadora"] = {
1238015,
},
["Bola de nieve rodante"] = {
1255501,
},
["Tormenta frenética"] = {
1239226,
},
["Erupción cromática"] = {
1239370,
1239371,
1239392,
},
["Incursión caótica"] = {
1239493,
},
["Faucescarcha"] = {
1239722,
},
["Crioleada"] = {
1239860,
1239871,
},
["Snowball Despawn Effect"] = {
1241006,
},
["Tumba glacial"] = {
1241464,
},
["Celaescarcha"] = {
1242228,
},
["Llamada de la Legión: Inquisidor infernal"] = {
1242276,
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
["Añublo enfermizo"] = {
1272116,
},
["[DNT] Test Sound Water Boiling Bolt"] = {
1242741,
1244595,
},
["Oleada de inundación"] = {
1242785,
},
["[DNT] Test Sound Water Underwater Bolt Large"] = {
1242771,
},
["Mancha gélida"] = {
1243752,
},
["Tazavesh, el Mercado Velado, modo difícil"] = {
1244018,
},
["[DNT] Test Sound Water Nova Large"] = {
1244361,
},
["[DNT] Test Sound Water Bubbling Bolt Medium"] = {
1244593,
},
["VO Testing"] = {
1244904,
},
["Mirada vil persistente"] = {
1245122,
1245166,
1246915,
},
["Destrozo congelado"] = {
1246216,
},
["Helada desgarradora"] = {
1246232,
},
["Congelación repentina"] = {
1246732,
},
["Maestría: Congelamiento y Destrozar"] = {
1246752,
},
["Presa debilitada"] = {
1247415,
},
["Hechicería esférica"] = {
1247525,
},
["Invocaheladas"] = {
1247743,
},
["Clima inclemente"] = {
1247744,
},
["Armonización glacial"] = {
1247759,
},
["Fin del invierno"] = {
1280757,
},
["¡Tormenta de cometas!"] = {
1247778,
},
["[DNT] Test Sound Lightbloom Bolt Stereo"] = {
1249672,
},
["[DNT] Test Sound Lightbloom Bolt"] = {
1249673,
1249677,
1249683,
},
["[DNT] Test Sound Lightbloom Nova Heavy"] = {
1249717,
},
["Matriz de salvaguarda"] = {
1251388,
1251389,
1294321,
},
["Tajo de ola"] = {
1252798,
},
["[DNT] Impact Visual"] = {
1291135,
1292456,
1304571,
1308785,
1313575,
1326582,
},
["Barrera albaluz"] = {
1253770,
},
["Elíxir evasivo"] = {
1254699,
},
["Experimento de alquimia estudiantil"] = {
1255598,
},
["[DNT] Summon Domanaar Brute"] = {
1255664,
},
["Glóbulos a la deriva"] = {
1257651,
1281393,
1282537,
1309527,
},
["Salva de friosombra"] = {
1257653,
},
["Escarcha persistente"] = {
1257654,
},
["Trozo de hielo"] = {
1258099,
},
["Frío envolvente"] = {
1258437,
1283767,
},
["Tajo escarchado"] = {
1258445,
},
["Maldición de friosombra"] = {
1258609,
},
["Remolinos turbulentos"] = {
1258677,
},
["Mareas ecoicas"] = {
1258894,
1271380,
},
["[DNT] Murloc Wave Heroic"] = {
1259018,
},
["¡Zas de Zed!"] = {
1259087,
},
["[DNT][No Visual]Water Jet"] = {
1259160,
1280320,
},
["Crioestallido"] = {
1259185,
1259187,
1259188,
1259198,
1259199,
1259202,
},
["Crioparche"] = {
1259205,
1264695,
},
["Guardia concentrada"] = {
1278754,
},
["[Not Show]Water Jet"] = {
1260073,
},
["Lluvia abisal"] = {
1260843,
},
["Acribillador invernal eXtremo"] = {
1260869,
},
["Oleada de humedales"] = {
1260870,
},
["¡Diversión invernal!"] = {
1260871,
1260882,
},
["Reino de los caídos"] = {
1261460,
},
["Rompemenas"] = {
1261680,
},
["Escalofrío absorbente"] = {
1261806,
1261808,
},
["Criofragmentos"] = {
1261915,
1261916,
1261921,
},
["Sobrecarga glacial"] = {
1262022,
1262029,
1262043,
1275679,
1275687,
},
["Explosión de helada"] = {
1262745,
1262750,
1262772,
1262842,
1263119,
1276239,
},
["Detonación helada"] = {
1263597,
},
["Explosión de friosombra"] = {
1264327,
},
["Crioescalofrío"] = {
1264697,
},
["Elegido de los Razaescarcha"] = {
1265630,
1265632,
1265633,
1265635,
1265637,
1265639,
1265640,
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
["Oleada serena"] = {
1266734,
1266735,
},
["Golpes potenciados"] = {
1269300,
},
["Camino del vidente"] = {
1269364,
},
["Trampa congelante masiva"] = {
1269519,
},
["Mirada diabólica"] = {
1269885,
1269886,
1269892,
},
["Barrera deforme"] = {
1270697,
},
["[DNT] Player Immune"] = {
1271018,
},
["Espuma primordial"] = {
1280096,
},
["Poder de clamaolas"] = {
1277386,
},
["Frío glacial"] = {
1280779,
},
["[DNT] One Health"] = {
1280900,
},
["[DNT] Kill Self"] = {
1280959,
},
["Palidecer"] = {
1281638,
},
["Haz gélido"] = {
1293929,
},
["Escudo torrencial"] = {
1281803,
},
["Aluvión criofilo"] = {
1282945,
1282947,
},
["Arañas invernales"] = {
1283304,
1283305,
1283306,
1283307,
1283308,
1283363,
1284010,
},
["Bloodsoaked FX"] = {
1284653,
},
["Matriz de ejecución"] = {
1284933,
},
["Ice Block {DNT}"] = {
1286787,
},
["Tejido tembloroso"] = {
1286790,
},
["Infestación glacial"] = {
1286847,
1286854,
},
["Llamas ligadas al hielo"] = {
1286922,
},
["Torbellino de hielo"] = {
1292798,
},
["Fisura de escarcha"] = {
1287347,
1287351,
},
["Invocaciones oscuras"] = {
1287564,
},
["Marea fantasmal"] = {
1288373,
},
["Frío gélido"] = {
1290892,
},
["Anillos de tormenta"] = {
1291134,
},
["Toque gélido"] = {
1293536,
1293538,
},
["Estallido de hielo subterráneo"] = {
1292816,
1292818,
},
["Toxina escarchada"] = {
1292842,
1292843,
},
["Colmillos de cristal"] = {
1292870,
},
["[DNT] Murloc Wave Normal"] = {
1293626,
},
["[DNT] Murloc Wave World"] = {
1293678,
},
["[DNT] Test Sound Massive - Large Stone"] = {
1293739,
},
["[DNT] Test Sound Massive - Medium Stone"] = {
1293747,
},
["[DNT] Test Sound Massive - Short Stone"] = {
1293748,
},
["[DNT] Test Sound Massive - Scifi Rattle - Large"] = {
1293750,
},
["[DNT] Test Sound Massive - Scifi Rattle - Medium"] = {
1293751,
},
["[DNT] Test Sound Massive - Medium Wood"] = {
1293774,
},
["Petrificación cristalina"] = {
1294805,
1294821,
},
["Zarpa glacial"] = {
1294850,
},
["Mareas interminables"] = {
1294867,
1294869,
1295086,
},
["Perspicacia del oleaje"] = {
1295057,
},
["Vapor inyectado con escarcha"] = {
1295564,
},
["Ahogar"] = {
1295664,
1295665,
1295666,
1295667,
1295668,
},
["Fragmentos desgarradores"] = {
1295858,
1310616,
},
["Magullar helado"] = {
1296520,
},
["Parche de escarcha"] = {
1297648,
},
["Marea arrasadora"] = {
1298152,
1298154,
},
["Espiral de escarcha"] = {
1298250,
1298251,
},
["Tromba de cristales"] = {
1298266,
1298268,
},
["Congelamiento gástrico"] = {
1298763,
1298764,
},
["Armadura de hielo"] = {
1299546,
},
["Gran oleada"] = {
1307045,
1307062,
},
["Congelahuesos"] = {
1308659,
},
["Escalofrío enervante"] = {
1308699,
},
["Rugido frígido"] = {
1309919,
},
["Invierno crudo"] = {
1309947,
1309951,
1309964,
},
["Escarcha paralizadora"] = {
1316448,
1332196,
},
["Coven's Spider"] = {
1318991,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
