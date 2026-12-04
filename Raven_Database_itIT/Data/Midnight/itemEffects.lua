local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Tocco della Morte"] = {
5,
},
["Suicidio"] = {
7,
},
["Stordimento"] = {
56,
17308,
23454,
63124,
308811,
},
["Celerità"] = {
13533,
21165,
28507,
44484,
44598,
74198,
74199,
107983,
107984,
107987,
107989,
109710,
109712,
109743,
109745,
109775,
109777,
109788,
109790,
109803,
109805,
144238,
165531,
245705,
},
["Invisibilità"] = {
4079,
11392,
155167,
168223,
175833,
},
["Avanguardia"] = {
395117,
},
["Schivata"] = {
13931,
25086,
44489,
46594,
},
["Smembramento"] = {
70813,
310689,
},
["Carica"] = {
1538,
},
["Dardo di Gelo"] = {
13439,
144251,
},
["Metamorfosi"] = {
28271,
61025,
61305,
61721,
61780,
126819,
161353,
161354,
161355,
277787,
277792,
389324,
391622,
460392,
},
["Esplosione Gelida"] = {
363355,
397236,
397237,
397238,
},
["Occhio di Kilrogg"] = {
145731,
},
["Caduta Lenta"] = {
12438,
220485,
},
["Palla di Fuoco"] = {
133,
10578,
13438,
16413,
16415,
18082,
18199,
21162,
49512,
},
["Scudo di Fuoco"] = {
11350,
},
["Cura Famiglio"] = {
18386,
},
["Corruzione"] = {
13530,
16985,
17510,
18656,
},
["Difesa"] = {
3220,
13635,
},
["Evocazione: Scheletro"] = {
17490,
69206,
},
["Area Death (TEST)"] = {
265,
},
["Scudo di Terra"] = {
377874,
},
["Consumo di Bevanda"] = {
430,
431,
432,
1133,
1135,
1137,
22734,
24355,
27089,
29007,
34291,
43154,
43182,
43183,
43706,
52911,
74431,
80166,
80167,
94468,
105209,
105221,
105232,
113703,
118358,
148922,
160599,
172786,
192001,
192128,
201312,
215753,
225738,
227227,
236393,
236817,
236819,
236820,
236823,
236824,
236825,
236826,
236827,
236879,
},
["Cibo"] = {
433,
434,
435,
1127,
1129,
1131,
2639,
5004,
5005,
5006,
5007,
6410,
7737,
10256,
10257,
18229,
18230,
18232,
18233,
18234,
22731,
24005,
24707,
24800,
24869,
25660,
27094,
29008,
29073,
32112,
33253,
33255,
33258,
33260,
33262,
33264,
33266,
33269,
33725,
35270,
35271,
40543,
40768,
41030,
43180,
43763,
43777,
45548,
46683,
46812,
46898,
53283,
58886,
61874,
64056,
65418,
65419,
65420,
65421,
65422,
71068,
71071,
71073,
71074,
80168,
80169,
87544,
87566,
87567,
87568,
87570,
87571,
87572,
87573,
87577,
87584,
87586,
87587,
87588,
87594,
87595,
87597,
87599,
87601,
87602,
87604,
87636,
87637,
104235,
105233,
108029,
108033,
108034,
114726,
160598,
182080,
185785,
191876,
192000,
192126,
215752,
217878,
225737,
226803,
226806,
227229,
254065,
262265,
262569,
274910,
274911,
281605,
281606,
314648,
348439,
359070,
369156,
369159,
396917,
410668,
427553,
452276,
452319,
1269922,
1286535,
1290925,
1290926,
1291822,
1291825,
1291827,
1291838,
1291839,
1291840,
1291841,
1291842,
1291843,
1291844,
1291845,
1291847,
1291848,
},
["Recupero Mana"] = {
437,
438,
2023,
11903,
17530,
17531,
21395,
21396,
28499,
41617,
41618,
43186,
78990,
105709,
},
["Pozione di Cura"] = {
439,
440,
441,
2024,
4042,
17534,
28495,
41619,
41620,
43185,
53670,
78989,
105708,
139493,
388620,
1251230,
},
["Cavallo Bruno"] = {
458,
},
["Lupo Grigio"] = {
459,
},
["Spine"] = {
15438,
429001,
},
["Stallone Bianco"] = {
16083,
},
["Stallone Nero"] = {
470,
},
["Palomino"] = {
16082,
},
["Pinto"] = {
472,
},
["Rimozione Maledizione"] = {
192438,
},
["Apprendimento"] = {
483,
55884,
152461,
155868,
155870,
155872,
156520,
156521,
156522,
156523,
156524,
156769,
161384,
161386,
161387,
161388,
161389,
161390,
161391,
161392,
161825,
161854,
161855,
161856,
161857,
161996,
161997,
162001,
162002,
162003,
162005,
162006,
162007,
162008,
162009,
162010,
162012,
162013,
162014,
162015,
162016,
162017,
162018,
162019,
162020,
162021,
162022,
162023,
162024,
162025,
162030,
162031,
162032,
162033,
162034,
162035,
162036,
162037,
162038,
162039,
162040,
162041,
162042,
162043,
162044,
162045,
162046,
162047,
162048,
162049,
162050,
165730,
171206,
171210,
171211,
171212,
171213,
171214,
171215,
171216,
171217,
171218,
171219,
171220,
171544,
171546,
171547,
185609,
186228,
186230,
186231,
186232,
186233,
213820,
341427,
354484,
397825,
397826,
409007,
412282,
425955,
469627,
1295508,
},
["Dissoluzione Magica"] = {
16908,
},
["Cammino Acquatico"] = {
11319,
391890,
},
["Lupo Nero"] = {
64658,
},
["Lupo Rosso"] = {
16080,
},
["Lupo della Foresta"] = {
580,
},
["Lupo Invernale"] = {
581,
},
["Trasparenza"] = {
12685,
},
["Difesa Minore"] = {
673,
},
["Dardo d'Ombra"] = {
7617,
7619,
13480,
14106,
18138,
18205,
18214,
18217,
29626,
69211,
69212,
144246,
144250,
144258,
144268,
144271,
144272,
144320,
},
["Evocazione: Imp"] = {
188728,
},
["Evocazione: Vilsegugio"] = {
691,
8176,
8712,
},
["Evocazione: Ombra del Vuoto"] = {
697,
7728,
9221,
9222,
25112,
30208,
317536,
},
["Rituale d'Evocazione"] = {
67829,
74793,
},
["Sonno"] = {
700,
1090,
9160,
},
["Evocazione: Succube"] = {
712,
8674,
9223,
9224,
},
["Polverizzazione"] = {
379492,
},
["Veleno"] = {
13518,
16400,
16401,
17330,
18077,
18197,
18208,
38615,
144248,
144265,
},
["Primo Soccorso"] = {
746,
1159,
3267,
3268,
7926,
7927,
10838,
10839,
18608,
18610,
23567,
23568,
23569,
23696,
24412,
24413,
24414,
27030,
27031,
45543,
45544,
51809,
51827,
74553,
74554,
74555,
102694,
102695,
161255,
170401,
202850,
202852,
221409,
232495,
267198,
267199,
310944,
310945,
410220,
430836,
462162,
462167,
1229384,
1293411,
},
["Squartamento"] = {
13318,
17153,
17504,
18078,
18200,
144263,
144264,
472175,
},
["Rinvigorimento"] = {
8070,
93932,
330615,
},
["Disimpegno"] = {
361151,
396706,
441303,
441304,
},
["Zelo"] = {
806,
8191,
429389,
436460,
},
[""] = {
242131,
242132,
242133,
242134,
242135,
242136,
242137,
242138,
242139,
242140,
242141,
242142,
242150,
243394,
243997,
250401,
250402,
250403,
250405,
250406,
250407,
250408,
250409,
250410,
250413,
250414,
250415,
250416,
250417,
250418,
250419,
250420,
250421,
253837,
253838,
253839,
253840,
253841,
253842,
253843,
253844,
253845,
253846,
258407,
269873,
269874,
269875,
272920,
272926,
280737,
280740,
281878,
282465,
238308,
242121,
242122,
242123,
242124,
242125,
242126,
242128,
233865,
233875,
285631,
289369,
295515,
295516,
295996,
297205,
301205,
301206,
301207,
},
["Tè Verde"] = {
833,
},
["Ammaliamento Mareale"] = {
835,
},
["Muro di Scudi"] = {
372406,
},
["Borseggio"] = {
192986,
},
["Sacrificio"] = {
140271,
},
["Catena di Guarigione"] = {
1064,
},
["Evocazione: Infernale"] = {
182831,
},
["Indice di Critico"] = {
74201,
74230,
165540,
165542,
},
["Occhiofreddo"] = {
1139,
},
["Joe's God Mode"] = {
1234,
},
["Bengala"] = {
10113,
183685,
},
["Frastornato"] = {
13496,
},
["Furtività"] = {
25083,
70456,
1224598,
},
["Scasso"] = {
370545,
},
["Sparizione"] = {
131364,
361061,
397209,
397301,
397302,
441490,
441491,
},
["Lancio Razzo"] = {
1940,
},
["Perforazione"] = {
277673,
},
["Fuoco Infernale"] = {
376361,
397667,
397669,
397671,
},
["Traslazione"] = {
361137,
427053,
436455,
439081,
},
["Tiro alla Testa"] = {
201360,
},
["Resurrezione"] = {
50662,
},
["Cura"] = {
10577,
14053,
59195,
62352,
181867,
},
["Resistenza alla Natura"] = {
243815,
},
["Colonna di Fuoco"] = {
18816,
145727,
},
["Controincantesimo"] = {
29443,
},
["Guarigione"] = {
74195,
},
["Stivali di Cuoio Pregiato"] = {
2158,
},
["Giaco di Cuoio Bianco"] = {
2163,
},
["Guanti di Cuoio Pregiato"] = {
2164,
},
["Giubba di Cuoio Scuro"] = {
2169,
},
["Elisir dell'Agilità Inferiore"] = {
2333,
},
["Pozione della Velocità"] = {
2335,
},
["Elisir delle Lingue"] = {
2336,
},
["Erbalismo"] = {
13617,
},
["Forza del Leone"] = {
2367,
278819,
},
["Pozione del Rinvigorimento"] = {
2370,
22729,
28517,
53761,
78992,
},
["Agilità Minore"] = {
2374,
7779,
7867,
13419,
},
["Fermezza Minore"] = {
2378,
},
["Velocità"] = {
2379,
14530,
53908,
60609,
74193,
126599,
},
["Tonaca di Lino Rossa"] = {
2389,
},
["Tonaca di Lana Grigia"] = {
2403,
},
["Trova Tesori"] = {
166352,
},
["Pasticcio di Fegato di Cinghiospino"] = {
2542,
},
["Stufato delle Marche Occidentali"] = {
2543,
},
["Chela Cotta di Crostaceo"] = {
2545,
},
["Gulasch alla Crestarossa"] = {
2547,
},
["Costolette di Cinghiale Succulente"] = {
2548,
},
["Kebab Speziato di Lupo"] = {
2549,
},
["Cucina"] = {
109659,
113957,
},
["Scudo Saldo"] = {
394809,
},
["Estrazione"] = {
13612,
170978,
186839,
239181,
239183,
239195,
259523,
339586,
407051,
407054,
},
["Trova Minerali"] = {
2580,
},
["Folgore"] = {
26415,
},
["Lupo Spettrale"] = {
361620,
},
["Pettorale Corazzato di Rame Runico"] = {
2667,
},
["Bracciali di Bronzo Grezzo"] = {
2671,
},
["Pettorale Corazzato di Bronzo Argentato"] = {
2673,
},
["Lancio"] = {
44012,
291514,
291624,
291784,
291786,
295851,
298979,
303328,
320670,
324357,
351306,
353878,
359951,
361739,
364685,
399007,
448217,
},
["Costolette di Cinghiale alla Birra"] = {
2795,
},
["Lama Affilata"] = {
2828,
29452,
29453,
},
["Lama Affilata II"] = {
2829,
},
["Lama Affilata III"] = {
2830,
},
["Applicazione Potenziamento"] = {
2831,
2832,
2833,
10344,
19057,
32397,
44968,
50906,
50909,
78165,
324064,
324068,
},
["Cuoio Leggero"] = {
163206,
},
["Pacificazione"] = {
32599,
32641,
35352,
},
["Bruciatura"] = {
428661,
},
["Scatto"] = {
177217,
427030,
436458,
439083,
},
["Tiro"] = {
262125,
302571,
},
["Frenesia"] = {
340053,
},
["Pietra dell'Anima"] = {
20707,
},
["Rivelazione"] = {
331998,
},
["Maledizione di Stalvan"] = {
13524,
},
["Dardo di Fuoco"] = {
9233,
13442,
18086,
18833,
23267,
},
["Potenzia Arma Contundente"] = {
3112,
34339,
},
["Potenzia Arma Contundente II"] = {
3113,
},
["Potenzia Arma Contundente III"] = {
3114,
},
["Parata"] = {
27946,
},
["Soffio di Ghiaccio"] = {
261558,
},
["Agilità Inferiore"] = {
3160,
13637,
13882,
},
["Forza degli Ogre"] = {
3164,
},
["Saggezza"] = {
3166,
47899,
},
["Invulnerabilità"] = {
3169,
},
["Pozione dell'Antidoto"] = {
3174,
},
["Pozione dell'Invulnerabilità Limitata"] = {
3175,
},
["Elisir Forte del Sangue di Troll"] = {
3222,
},
["Elisir della Forza degli Ogre"] = {
3188,
},
["Sangue di Troll Debole"] = {
3219,
},
["Elisir Maggiore del Sangue di Troll"] = {
3223,
3451,
},
["Elisir dell'Agilità Minore"] = {
3230,
},
["Vincolo"] = {
281423,
},
["Pugnale Mortale di Bronzo"] = {
3295,
},
["Martello di Ferro Vigoroso"] = {
3297,
},
["Veste Inanellata di Rame"] = {
3321,
},
["Guanti Lunghi di Rame Gemmati"] = {
3325,
},
["Spallacci di Bronzo Argentato"] = {
3330,
},
["Stivali di Ferro Verdi"] = {
3334,
},
["Guanti Lunghi di Ferro Verdi"] = {
3336,
},
["Sferzata Fiammeggiante"] = {
27656,
},
["Consumo di Pozione"] = {
220939,
},
["Draco Fatuo"] = {
3363,
},
["Apertura"] = {
3366,
6478,
6527,
6658,
8917,
10738,
39220,
39264,
45137,
54530,
77533,
91261,
103864,
117500,
143917,
144528,
145690,
171051,
176342,
178134,
178964,
181952,
188889,
208057,
210002,
227022,
227316,
229273,
231495,
231932,
242113,
242317,
242318,
242319,
242320,
242321,
242322,
243126,
243127,
243128,
243131,
243132,
243133,
243134,
243135,
245414,
246394,
246755,
246756,
246757,
246758,
246759,
246760,
246761,
246762,
247060,
249084,
249085,
249086,
249087,
249088,
249090,
249091,
252080,
252694,
253747,
253748,
254385,
254386,
257232,
257630,
257631,
257632,
257633,
257634,
257635,
257636,
257637,
257638,
257639,
263148,
263149,
263150,
263151,
263152,
263153,
263154,
263155,
263156,
263157,
263315,
265685,
268310,
274612,
288658,
291198,
292445,
300415,
300464,
302865,
303579,
307596,
308036,
310142,
311333,
311806,
316387,
316390,
316391,
316392,
316393,
318045,
320139,
328630,
328634,
328635,
329044,
329997,
331656,
331657,
332171,
332582,
334725,
337509,
340291,
344498,
346000,
351857,
353227,
354767,
354851,
355192,
355776,
356030,
356539,
358761,
359911,
361695,
361696,
361697,
361698,
361699,
361700,
361702,
361703,
361704,
361705,
361707,
361839,
361864,
362293,
363989,
366949,
367879,
368069,
368089,
368090,
368092,
368093,
368094,
368095,
368096,
368098,
368099,
368100,
368867,
368920,
368921,
376196,
376635,
376808,
383606,
387538,
393518,
393536,
398409,
401840,
404320,
404574,
405269,
405669,
405674,
405680,
405682,
405683,
405684,
405687,
407192,
409451,
412574,
412740,
421833,
421860,
421862,
426196,
426293,
432479,
436324,
438787,
439051,
440078,
440081,
442490,
445454,
457036,
461223,
465320,
467241,
467260,
468888,
1237086,
1260504,
1265461,
1268983,
1289856,
1293532,
1294017,
1307536,
1308284,
1313734,
},
["Bistecca di Crocolisco"] = {
3370,
},
["Sanguinaccio d'Orso"] = {
3371,
},
["Zuppa di Pinne di Murloc"] = {
3372,
},
["Gumbo di Crocolisco"] = {
3373,
},
["Omelette Stranamente Saporita"] = {
3376,
},
["Torta Viscosa di Ragno"] = {
3377,
},
["Bistecca d'Orso Adulto"] = {
3397,
},
["Bocconcini Piccanti di Leone"] = {
3398,
},
["Bistecca Saporita di Leone"] = {
3399,
},
["Zuppa Cremosa di Tartaruga"] = {
3400,
},
["Runa dell'Apertura"] = {
3407,
},
["Veleno Paralizzante"] = {
3408,
},
["Piaga Errante"] = {
184983,
},
["Olio d'Ombra"] = {
3449,
3594,
},
["Elisir della Fermezza"] = {
3450,
3593,
},
["Elisir Individua Invisibilità Inferiore"] = {
3453,
},
["Olio del Freddo"] = {
3454,
3595,
55647,
},
["Spada Corta di Ferro Indurito"] = {
3492,
},
["Spada della Serpe di Giada"] = {
3493,
},
["Maglio di Ferro Solido"] = {
3494,
},
["Distruttore Dorato di Ferro"] = {
3495,
},
["Spadone d'Acciaio Lunare"] = {
3496,
},
["Lama della Tigre del Freddo"] = {
3497,
},
["Ascia Massiva di Ferro"] = {
3498,
},
["Ascia dell'Ombra Crescente"] = {
3500,
},
["Camaglio di Scaglie d'Oro"] = {
3503,
},
["Spallacci di Ferro Verdi"] = {
3504,
},
["Spallacci di Scaglie d'Oro"] = {
3505,
},
["Gambiere di Scaglie d'Oro"] = {
3507,
},
["Corazza di Scaglie d'Oro"] = {
3511,
},
["Stivali d'Acciaio Lucidi"] = {
3513,
},
["Stivali di Scaglie d'Oro"] = {
3515,
},
["Teletrasporto: Roccavento"] = {
89157,
197107,
1221359,
1221360,
},
["Teletrasporto: Orgrimmar"] = {
89158,
197104,
1221356,
1221357,
},
["Pelle di Pietra"] = {
313060,
},
["Teletrasporto: Dalaran"] = {
54406,
220989,
223352,
239570,
240913,
},
["Benedizione della Sorgente Sacra"] = {
3591,
},
["Cura Disturbi"] = {
3592,
},
["Totem delle Fiamme"] = {
3599,
},
["Liberazione di Yenniku"] = {
3607,
},
["Focalizzazione"] = {
3678,
},
["Invisibilità Inferiore"] = {
3680,
},
["Sacca di Lana Verde"] = {
3758,
},
["Veste di Cuoio di Collealto"] = {
3762,
},
["Guanti di Cuoio Scuro"] = {
3765,
},
["Cintura di Collealto"] = {
3767,
},
["Spallacci di Cuoio Scuro"] = {
3769,
},
["Guanti della Barbarie"] = {
3771,
},
["Armatura di Cuoio Verde"] = {
3772,
},
["Armatura del Guardiano"] = {
3773,
},
["Cintura del Guardiano"] = {
3775,
},
["Bracciali di Cuoio del Guardiano"] = {
3777,
},
["Cintura di Cuoio Borchiata di Gemme"] = {
3778,
},
["Cintura della Barbarie"] = {
3779,
},
["Nube di Veleno"] = {
12766,
93740,
245749,
},
["Mantello di Lana Pesante"] = {
3844,
},
["Stivali di Lana Rossi"] = {
3847,
},
["Spallacci di Lana Rinforzati"] = {
3849,
},
["Pantaloni della Fenice"] = {
3851,
},
["Guanti di Seta Azzurri"] = {
3854,
},
["Pianelle di Seta di Ragno"] = {
3856,
},
["Copricapo da Incantatore"] = {
3857,
},
["Cappuccio d'Ombra"] = {
3858,
},
["Stivali dell'Incantatore"] = {
3860,
},
["Mantello Gelido"] = {
3862,
},
["Cintura di Ragno"] = {
3863,
},
["Cintura della Stella"] = {
3864,
},
["Guanti della Fenice"] = {
3868,
},
["Camicia Gialla"] = {
3869,
},
["Camicia di Seta Nera"] = {
3870,
},
["Camicia di Seta Viola Sfarzosa"] = {
3872,
},
["Camicia da Spadaccino Nera"] = {
3873,
},
["Dinamite Grezza"] = {
4054,
},
["Amuleto dello Stregone d'Ossa"] = {
3921,
},
["Bomba di Rame Grezza"] = {
4064,
},
["Scatola per Scoiattolo Meccanico"] = {
3928,
},
["Dinamite Comune"] = {
4061,
},
["Manichino a Molla"] = {
4071,
154490,
},
["Carica Piccola di Nitronite"] = {
3933,
4056,
},
["Bomba Grande di Rame"] = {
4065,
},
["Cannalunga Artigianale"] = {
3939,
},
["Occhiali d'Ombra"] = {
3940,
},
["Bomba di Bronzo Piccola"] = {
4066,
},
["Deflettore di Fiamme"] = {
3944,
},
["Dinamite Pesante"] = {
4062,
},
["Grande Bomba di Bronzo"] = {
4067,
},
["Tecno-Ricostituente Minore"] = {
3952,
},
["Archibugio Lunarmato"] = {
3954,
},
["Pecora Esplosiva"] = {
4074,
},
["Deflettore Antigelo"] = {
3957,
},
["Raggio Ricombinante"] = {
3959,
},
["Mortaio Portatile di Bronzo"] = {
3960,
},
["Granata di Ferro"] = {
4068,
},
["Manichino a Molla Avanzato"] = {
4072,
},
["Monocolo dell'Artigiano"] = {
3966,
},
["Grande Bomba di Ferro"] = {
4069,
},
["Mina dei Goblin"] = {
3968,
4100,
390580,
},
["Minidrago Meccanico"] = {
3969,
4073,
},
["Dispositivo di Occultamento Gnomesco"] = {
3971,
253513,
},
["Carica Grande di Nitronite"] = {
3972,
4075,
},
["Mirino Grezzo"] = {
3974,
},
["Mirino Standard"] = {
3975,
},
["Mirino Accurato"] = {
3976,
3979,
},
["Detonazione"] = {
5140,
33993,
163886,
189134,
},
["Scoiattolo Meccanico"] = {
4055,
},
["Resistenza al Fuoco"] = {
4057,
},
["Ricombinazione"] = {
4060,
},
["Guardiano"] = {
4070,
382416,
},
["Resistenza al Gelo"] = {
4077,
302357,
},
["Mietitore Portatile"] = {
4078,
},
["Ricostruzione"] = {
353590,
353650,
357775,
375361,
399324,
},
["Ala di Condor alla Griglia"] = {
4094,
},
["Imbracatura di Pelle di Raptor"] = {
4096,
},
["Cintura di Pelle di Raptor"] = {
4097,
},
["Esilia Esiliato del Fuoco"] = {
4130,
},
["Esilia Esiliato dell'Acqua"] = {
4131,
},
["Esilia Esiliato del Tuono"] = {
4132,
},
["Evocazione: Myzrael"] = {
4141,
},
["Rilevazione Gemme Elfiche"] = {
4152,
},
["Ingegno dei Raptor"] = {
4318,
},
["Attivazione Difese"] = {
4239,
},
["Razzetti Saltatori"] = {
4336,
},
["Piazzamento Stendardo"] = {
23301,
30988,
32205,
32307,
32314,
42425,
43178,
44740,
45742,
51247,
58013,
65740,
78395,
83934,
143414,
151088,
156222,
272019,
292178,
375846,
1218068,
},
["Rogo"] = {
21142,
144317,
211918,
},
["Pozione Scolorita di Cura"] = {
4508,
},
["Teletrasporto"] = {
59317,
63826,
216138,
231054,
361475,
361616,
361748,
418322,
},
["Scudosaldo"] = {
4941,
},
["Pozione Inferiore dello Scudosaldo"] = {
4942,
},
["Evocazione: Dagun"] = {
4945,
},
["Rompi Attrezzo"] = {
4954,
},
["Pugno di Roccia"] = {
258993,
},
["Create Fervor Potion (New)"] = {
4960,
},
["Purificazione Pozzo"] = {
4975,
4977,
4978,
},
["Riempimento"] = {
4976,
6609,
6610,
6611,
6803,
14929,
16073,
16077,
18397,
22562,
25855,
41920,
301275,
336506,
339799,
},
["Visione"] = {
4981,
},
["Profondità del Pilastro"] = {
4982,
},
["Invisibile"] = {
250873,
307195,
},
["Purificazione"] = {
190608,
},
["Teletrasporto: Baia del Bottino"] = {
71436,
},
["Birra Triplo Malto"] = {
5020,
},
["Birra dei Trogg"] = {
5021,
},
["Fuga"] = {
5024,
},
["Disfacimento"] = {
5099,
},
["Getto di Spore"] = {
5100,
},
["Apertura Baule del Bottino"] = {
5107,
},
["Bomba Sfollabestie"] = {
5134,
8243,
},
["Trasformazione Renna"] = {
25860,
},
["Rianima Ratto di Fossa"] = {
5161,
},
["Atterramento"] = {
1222739,
},
["Raccolta Uovo di Silitide"] = {
5166,
},
["Ira Silvana"] = {
18104,
},
["Semina"] = {
5206,
68355,
336256,
430927,
},
["Sacca di Pelle di Kodo"] = {
5244,
},
["Urlo Intimidatorio"] = {
372405,
397242,
397243,
397244,
},
["Birra dei Birratuono"] = {
5257,
},
["Congelamento"] = {
18799,
27867,
},
["Posizionamento Piuma"] = {
5316,
},
["Morte Apparente"] = {
361063,
397279,
397280,
397281,
},
["Totem del Flusso Vitale"] = {
5394,
220170,
},
["Ripristino Mana"] = {
5405,
},
["Falcia Armatura"] = {
15280,
},
["Riempimento Fiala"] = {
89402,
115029,
385010,
427351,
427628,
427630,
427631,
427632,
427633,
},
["Globo dell'Illusione"] = {
5513,
},
["Ferocia"] = {
27971,
33667,
144074,
},
["Furia del Paludino"] = {
5665,
},
["Evocazione: Alberiano"] = {
5666,
},
["Rigenerazione della Pietra Vitale"] = {
5707,
},
["Colpo Stordente"] = {
15283,
},
["Creazione Scodella della Chiaroveggenza"] = {
5809,
9489,
},
["Tentativo Maldestro"] = {
5917,
},
["Evocazione: Fiera Spettrale"] = {
6084,
},
["Punch del Raptor"] = {
6114,
},
["Raggelato"] = {
16927,
},
["Sguardo Lontano"] = {
6196,
},
["Incenerimento"] = {
6234,
},
["Forma del Braccaluna"] = {
6298,
},
["Cannonata"] = {
17199,
},
["Lancio Torcia"] = {
35724,
45732,
45819,
46747,
69228,
72940,
85600,
214114,
254058,
265957,
268665,
273646,
273860,
331621,
430764,
443565,
1227633,
},
["Pietra della Salute"] = {
6262,
},
["Muffa Strisciante"] = {
18289,
},
["Brezzardente"] = {
6296,
},
["Incantesimo della Pergamena Divinatoria"] = {
6310,
},
["Forma del Mezzorso"] = {
6405,
},
["Spiedino di Ragno alla Kaldorei"] = {
6412,
},
["Sformato di Scorpide"] = {
6413,
},
["Carne di Kodo Arrosto"] = {
6414,
},
["Filetto di Piranha"] = {
6415,
},
["Stufato di Zampalunga"] = {
6416,
},
["Stufato di Ratto di Fossa"] = {
6417,
},
["Coda Croccante di Sauro"] = {
6418,
},
["Tagliata di Cervo"] = {
6419,
},
["Guazzetto di Bivalve"] = {
6501,
},
["Vescica di Sangue"] = {
6509,
},
["Individua Invisibilità Inferiore"] = {
6512,
},
["Martello Iridescente"] = {
6518,
},
["Rete"] = {
342261,
},
["Balzo Eroico"] = {
361141,
427033,
436456,
439054,
},
["Pugno Diversivo"] = {
13491,
},
["Rabbia"] = {
6612,
12686,
67695,
194618,
236326,
},
["Gran Rabbia"] = {
6613,
},
["Libertà d'Azione"] = {
6615,
172160,
},
["Pozione della Rabbia"] = {
6617,
},
["Pozione della Gran Rabbia"] = {
6618,
},
["Piazzamento Nebulizzatore Tossico"] = {
6620,
},
["Pozione della Libertà d'Azione"] = {
6624,
},
["Piazzamento Carica di NG-5 (Blu)"] = {
6626,
},
["Detonazione a Distanza"] = {
6627,
6656,
},
["Piazzamento Carica di NG-5 (Rossa)"] = {
6630,
},
["Giumenta Castana"] = {
6648,
},
["Metalupo"] = {
6653,
},
["Lupo Bruno"] = {
6654,
},
["Fuoco d'Artificio Rosso"] = {
6668,
23066,
},
["Sacca di Lino Rossa"] = {
6686,
},
["Sacca di Lana Rossa"] = {
6688,
},
["Vesti Arcane"] = {
6692,
},
["Sacca di Seta Verde"] = {
6693,
},
["Sacca di Seta Nera"] = {
6695,
},
["Cintura di Scaglie di Murloc"] = {
6702,
},
["Pettorale Corazzato di Scaglie di Murloc"] = {
6703,
},
["Armatura di Murloc Spessa"] = {
6704,
},
["Bracciali di Scaglie di Murloc"] = {
6705,
},
["Esplorazione"] = {
374678,
},
["Piazzamento Carcassa di Leone"] = {
6717,
},
["Luce di Elune"] = {
6724,
215648,
},
["Silenzio"] = {
18278,
},
["Funghi Velenosi"] = {
6727,
},
["Febbre del Sabato Sera"] = {
6758,
},
["Montone Grigio"] = {
6777,
},
["Spira Letale"] = {
334949,
361064,
},
["Installazione"] = {
6802,
299676,
472615,
472616,
472617,
472618,
472619,
472620,
1220584,
1220586,
1220588,
1220591,
},
["Doma Fiamme"] = {
6805,
},
["Caduta"] = {
226812,
},
["Montone Nero"] = {
6896,
17461,
},
["Montone del Gelo"] = {
6897,
17460,
},
["Montone Bianco"] = {
6898,
},
["Montone Bruno"] = {
6899,
},
["Buono per Starnutire"] = {
6902,
},
["Evocazione: Tartasniffo"] = {
6918,
},
["Nascondiglio"] = {
53061,
},
["Fuoco Fatato"] = {
13424,
13752,
},
["Forza Decaduta"] = {
13528,
},
["Folata di Vento"] = {
361149,
},
["Circospezione"] = {
28492,
},
["Salviettina Umidificata"] = {
7108,
},
["Pantaloni di Cuoio Pregiato"] = {
7133,
},
["Gambiere della Barbarie"] = {
7149,
},
["Mantello del Guardiano"] = {
7153,
},
["Respiro Acquatico"] = {
7178,
11789,
44235,
48719,
},
["Daga del Gigantosauro"] = {
7211,
},
["Capesante Piccanti"] = {
7213,
},
["Speroni di Mithril"] = {
9783,
9964,
},
["Chiodatura di Ferro per Scudo"] = {
7216,
7221,
},
["Contrappeso per Arma"] = {
7218,
322761,
322763,
},
["Catena per Arma"] = {
7220,
},
["Contrappeso di Ferro"] = {
7222,
},
["Catena per Arma d'Acciaio"] = {
7224,
},
["Difesa dal Fuoco"] = {
7233,
12561,
17543,
28511,
29432,
53911,
},
["Difesa dal Gelo"] = {
7239,
17544,
28512,
53913,
},
["Difesa dall'Ombra"] = {
7242,
17548,
28537,
53915,
},
["Difesa dal Sacro"] = {
7245,
17545,
28538,
},
["Difesa dalla Natura"] = {
7254,
17546,
28513,
53914,
},
["Pozione della Difesa dal Sacro"] = {
7255,
},
["Pozione della Difesa dall'Ombra"] = {
7256,
},
["Pozione della Difesa dal Fuoco"] = {
7257,
},
["Pozione della Difesa dal Gelo"] = {
7258,
},
["Pozione della Difesa dalla Natura"] = {
7259,
},
["Suona Corno di Maraudon"] = {
7285,
},
["Aspirazione dell'Anima"] = {
334295,
},
["Risucchio d'Anima"] = {
266467,
},
["Tecno-Ricostituzione"] = {
18805,
23064,
},
["Luce del Fuoco"] = {
7363,
},
["Torcia di Luce"] = {
7364,
133564,
},
["Dominazione"] = {
326260,
345180,
},
["Attacco"] = {
176468,
},
["Olio di Fegato di Pesce"] = {
7396,
},
["Terrore"] = {
341492,
},
["Salute Minore"] = {
7418,
7420,
},
["Assorbimento Minore"] = {
7426,
},
["Schivata Minore"] = {
7428,
},
["Chiave ad Arco"] = {
401219,
},
["Cacciatore di Bestie Minore"] = {
7786,
},
["Runa del Fato del Vigore Insuperabile"] = {
7434,
},
["Mana Minore"] = {
7443,
},
["Assorbimento Inferiore"] = {
13538,
},
["Tempra Minore"] = {
7457,
7863,
13378,
},
["Pesca"] = {
13620,
},
["Veste di Lino Rossa"] = {
7629,
},
["Veste di Lino Blu"] = {
7630,
},
["Tonaca di Lino Blu"] = {
7633,
},
["Tonaca di Lana Verde"] = {
7636,
},
["Salopette Blu"] = {
7639,
},
["Tonaca dell'Adepto Superiore"] = {
7643,
},
["Pozione di Bethor"] = {
7669,
},
["Trasformazione"] = {
418584,
},
["Add Fire Dam - Weap 02"] = {
7711,
},
["Add Fire Dam - Weap 04"] = {
7721,
},
["Impatto Minore"] = {
7745,
},
["Salute Inferiore"] = {
7748,
},
["Pesciolino Brillante al Vapore"] = {
7751,
},
["Sgombro Squamalesta Marinato"] = {
7752,
},
["Barracuda di Palude Ripieno"] = {
7753,
},
["Zuppa di Piranha del Loch"] = {
7754,
},
["Pescegatto Irsuto alla Pizzaiola"] = {
7755,
},
["Versatilità Minore"] = {
7766,
},
["Protezione Minore"] = {
7771,
},
["Mana Inferiore"] = {
7776,
},
["Forza Minore"] = {
7782,
},
["Aggressione Minore"] = {
7788,
},
["Intelletto Inferiore"] = {
7793,
13622,
},
["+5 Competenza in Pesca"] = {
7823,
8083,
174479,
},
["+7 Competenza in Pesca"] = {
7825,
},
["Alborella Iridata in Carpione"] = {
7827,
},
["Merluzzo Squamadura al Sale"] = {
7828,
},
["Velocità di Nuoto"] = {
7840,
8747,
},
["Potenza del Fuoco"] = {
7844,
25078,
},
["Assorbimento"] = {
255110,
255112,
280636,
290822,
291566,
},
["Salute"] = {
7857,
},
["Versatilità Inferiore"] = {
7859,
13380,
13485,
13687,
},
["Runa del Fato della Quasi-Invulnerabilità"] = {
7865,
},
["Camicia Blu Stilosa"] = {
7892,
},
["Camicia Verde Stilosa"] = {
7893,
},
["Calore"] = {
441110,
441115,
},
["Cattura Spirito"] = {
7914,
},
["Benda Pesante di Seta"] = {
7929,
},
["Antiveleno"] = {
7932,
},
["Antiveleno Potenziato"] = {
7933,
7935,
},
["Pausa"] = {
96104,
},
["Mantello di Scaglie Degeneri"] = {
7953,
},
["Guanti di Scaglie Degeneri"] = {
7954,
},
["Cintura di Scaglie Degeneri"] = {
7955,
},
["Bomba Fumogena"] = {
49075,
361150,
397312,
397313,
397314,
437229,
},
["Lancio Dinamite"] = {
267895,
273385,
429418,
443259,
},
["Posizionamento Pendente"] = {
8001,
},
["Pesce Mutante"] = {
8063,
},
["+3 Competenza in Pesca"] = {
15956,
},
["Esca Lucente"] = {
8087,
},
["Lombrichi"] = {
8088,
},
["Esca Idrodinamica"] = {
8089,
},
["Esche Brillanti"] = {
8090,
},
["Armatura"] = {
8091,
8094,
8095,
12175,
33079,
43196,
44383,
58452,
58453,
89344,
},
["Intelletto"] = {
8096,
8097,
8098,
12176,
13822,
27945,
33078,
43195,
48099,
48100,
74202,
89347,
},
["Tempra"] = {
8099,
8100,
8101,
12178,
13648,
13817,
13836,
33081,
43198,
48101,
48102,
74200,
89345,
},
["Versatilità"] = {
8112,
8113,
8114,
12177,
13642,
13659,
20024,
33080,
43197,
48103,
48104,
89342,
165534,
165543,
},
["Agilità"] = {
8115,
8116,
8117,
11328,
12174,
13815,
13935,
23800,
27837,
33077,
43194,
58450,
58451,
89343,
96264,
},
["Forza"] = {
8118,
8119,
8120,
12179,
13661,
13887,
23799,
33082,
43199,
58448,
58449,
89346,
},
["Viticci Ghermitori"] = {
327827,
},
["Totem dell'Adescamento Magico"] = {
372519,
397324,
397325,
397326,
},
["Visione del Medium"] = {
8202,
8898,
8899,
8900,
33019,
},
["Crescita Gigante"] = {
8212,
},
["Pesce Mutante Cotto"] = {
8213,
},
["Morte Fasulla"] = {
209997,
1222737,
},
["Pesce Mutante all'Acquapazza"] = {
8238,
},
["Elisir della Crescita Gigante"] = {
8240,
},
["Dardo Fulminante"] = {
13527,
23592,
59199,
308688,
},
["Malocchio Vudù"] = {
8277,
24165,
},
["Individuazione della Furtività"] = {
12418,
23217,
38551,
},
["Comando di Tartasniffo"] = {
8283,
},
["Trappola"] = {
8312,
},
["Giaco del Bagliore Lunare"] = {
8322,
},
["Dinamite Maneggevole"] = {
8331,
8339,
23000,
},
["Defibrillazione"] = {
8342,
22999,
54732,
89022,
164729,
},
["Telecomando Universale"] = {
8344,
},
["Benedizione di Julie"] = {
8348,
},
["Purezza"] = {
335056,
},
["Corazza di Maglia di Forgiardente"] = {
8366,
},
["Pettorale Corazzato di Forgiardente"] = {
8367,
},
["Guanti Lunghi di Forgiardente"] = {
8368,
},
["Fiera Glaciale Striata"] = {
8394,
},
["Raptor di Smeraldo"] = {
8395,
},
["Luce di Uther"] = {
8397,
},
["Apertura Forziere"] = {
8517,
13564,
26587,
26588,
37452,
39040,
139770,
},
["Periscopio Acquadinamico"] = {
8532,
},
["Maledizione di Debolezza"] = {
8552,
},
["Simbolo della Vita"] = {
8593,
},
["Vendetta"] = {
351195,
},
["Uovo Strapazzato alle Erbe"] = {
8604,
},
["Carne d'Orso Affumicata"] = {
8607,
},
["Scuoiatura"] = {
13698,
253059,
262315,
},
["Imboscata"] = {
436626,
},
["Pietra del Ritorno"] = {
8690,
401802,
},
["Evocazione: Cibo"] = {
8736,
},
["Stivali dell'Oscurità"] = {
8778,
},
["Guanti dell'Oscurità"] = {
8780,
},
["Guanti della Pura Verità"] = {
8782,
},
["Armatura di Seta Verde"] = {
8784,
},
["Mantello di Seta Azzurro"] = {
8786,
},
["Scudo di Fulmini"] = {
82910,
},
["Mantello di Seta Cremisi"] = {
8789,
},
["Spallacci di Seta Cremisi"] = {
8793,
},
["Spallacci Azzurri"] = {
8795,
},
["Cintura di Seta Terrigena"] = {
8797,
},
["Tonaca di Seta Cremisi"] = {
8802,
},
["Osso Flessibile"] = {
8856,
},
["Stivali Razzo dei Goblin"] = {
8892,
},
["Purificazione Sacra"] = {
8913,
82130,
},
["Riempi Bottiglietta di Jennea"] = {
8919,
},
["Cavallo Scheletrico"] = {
8980,
},
["Riempi Fiasca di Deino"] = {
9052,
},
["Creazione Mucchio di Bastoni Totemici degli Scorzasecca"] = {
9055,
},
["Pantaloni di Cuoio Duro"] = {
9064,
},
["Mantello di Draghetto Nero"] = {
9070,
},
["Guanti di Draghetto Rosso"] = {
9072,
},
["Creazione Forziere di Contenimento"] = {
9082,
},
["Verme Carnivoro"] = {
9092,
},
["Canto della Manifestazione"] = {
9095,
},
["Scasso 5"] = {
9133,
},
["Guanti da Erbalista"] = {
9146,
},
["Spallacci di Cuoio Terrigeni"] = {
9147,
},
["Guanti del Ladruncolo"] = {
9148,
},
["Guanti Terrigeni Pesanti"] = {
9149,
},
["Cura Personale"] = {
9163,
},
["Alza Sigillo"] = {
9172,
},
["Energizzazione"] = {
9174,
59198,
70537,
},
["Velocità di Corsa"] = {
9175,
},
["Gambiere di Cuoio Fosche"] = {
9195,
},
["Armatura di Draghetto Verde"] = {
9197,
},
["Bracciali di Draghetto Verde"] = {
9202,
},
["Stivali Foschi"] = {
9207,
},
["Stivali della Rapidità"] = {
9208,
},
["Ripristina Mana I"] = {
9252,
},
["Ripristina Mana II"] = {
9253,
},
["Controllo Universale Gnomesco"] = {
9269,
},
["Defibrillatore dei Goblin"] = {
9273,
},
["Posizionamento Trappola"] = {
9437,
},
["Bolla Arcana"] = {
397038,
},
["Punizione Sacra"] = {
13519,
},
["Lettura Pergamena"] = {
334036,
430024,
},
["Energizzante"] = {
9512,
},
["Tè di Sboccialesto"] = {
9513,
220668,
},
["Evocazione: Segugio da Punta"] = {
9515,
},
["Fiamme Ustionanti"] = {
318293,
},
["Bastone Chiave di Uldaman"] = {
9577,
},
["Campione d'Acqua"] = {
9583,
9584,
9586,
},
["Attacca Medaglione a Staffa"] = {
9594,
},
["Attacca Bastone a Medaglione"] = {
9595,
},
["Tempesta di Lame"] = {
9632,
35131,
222634,
},
["Canalizzazione di Taumaturgia"] = {
9712,
},
["Libertà"] = {
9774,
429026,
444082,
},
["Guarigione Personale +22"] = {
9778,
},
["Chiodatura di Mithril per Scudo"] = {
9781,
9939,
},
["Morbo"] = {
9796,
10011,
},
["Scudo Benedetto"] = {
9800,
433380,
433472,
433473,
433474,
},
["Assalto Fantasma"] = {
9806,
},
["Spallacci di Ferro della Barbarie"] = {
9811,
},
["Pettorale Corazzato di Ferro della Barbarie"] = {
9813,
},
["Copricapo di Ferro della Barbarie"] = {
9814,
},
["Stivali di Ferro della Barbarie"] = {
9818,
},
["Guanti di Ferro della Barbarie"] = {
9820,
},
["Lama Affilata IV"] = {
9900,
},
["Potenzia Arma Contundente IV"] = {
9903,
},
["Pantaloni Pesanti di Mithril"] = {
9933,
},
["Bracciali di Scaglie di Mithril"] = {
9937,
},
["Guanti di Scaglie di Mithril"] = {
9942,
},
["Rifletti Incantesimo"] = {
361062,
397294,
397295,
397296,
},
["Pantaloni di Mithril Preziosi"] = {
9945,
},
["Guanti di Mithril Preziosi"] = {
9950,
},
["Spallacci di Mithril Preziosi"] = {
9952,
},
["Gambiere da Guerra Orchesche"] = {
9957,
},
["Spallacci di Scaglie di Mithril"] = {
9966,
},
["Elmo Pesante di Mithril"] = {
9970,
},
["Pettorale Corazzato di Mithril Prezioso"] = {
9972,
},
["Polly mangia l'E.C.A.C."] = {
9976,
},
["Stivali di Mithril Preziosi"] = {
9979,
},
["Elmo di Mithril Prezioso"] = {
9980,
},
["Ascia Splendente Blu"] = {
9995,
},
["Lama di Mithril Perversa"] = {
9997,
},
["Cura Tocco di Zanzil"] = {
10723,
},
["Sbriciolatore"] = {
10003,
},
["Stocco di Mithril Luccicante"] = {
10005,
},
["Lama Fantasma"] = {
10007,
},
["Martello di Mithril Runico"] = {
10009,
},
["Daghetta d'Ebano"] = {
10013,
},
["Spadone Campione di Verargento"] = {
10015,
},
["Ripristina Mana"] = {
18385,
71565,
71574,
},
["Infusione di Potere"] = {
187958,
},
["Follia di Fizzule"] = {
10137,
},
["Pietrificazione"] = {
17624,
240888,
},
["Rapidità"] = {
191644,
},
["Pelle di Basilisco"] = {
10351,
},
["Effetto Spuntino Rapido"] = {
10369,
},
["Lacerazioni"] = {
10370,
},
["Ferita Fatale"] = {
10373,
16411,
21140,
454794,
},
["Ghiandola Sacrificale"] = {
10459,
},
["Cappello di Cuoio Confortevole"] = {
10490,
},
["Guanti di Scaglie di Tartaruga"] = {
10509,
},
["Spallacci Notturni"] = {
10516,
},
["Tonaca del Grande Vudù"] = {
10520,
},
["Pettorale Corazzato di Scorpide Indurito"] = {
10525,
},
["Spallacci di Cuoio Selvatico"] = {
10529,
},
["Maschera del Grande Vudù"] = {
10531,
},
["Bracciali di Scorpide Induriti"] = {
10533,
},
["Guanti di Scorpide Induriti"] = {
10542,
},
["Veste di Cuoio Selvatico"] = {
10544,
},
["Elmetto di Cuoio Selvatico"] = {
10546,
},
["Mantello della Fuga Notturna"] = {
10550,
},
["Stivali di Scorpide Induriti"] = {
10554,
},
["Pantaloni del Grande Vudù"] = {
10560,
},
["Mantello del Grande Vudù"] = {
10562,
},
["Spallacci di Scorpide Induriti"] = {
10564,
},
["Stivali di Cuoio Selvatico"] = {
10566,
},
["Gambiere di Scorpide Indurite"] = {
10568,
},
["Elmo di Scorpide Indurito"] = {
10570,
},
["Gambiere di Cuoio Selvatico"] = {
10572,
},
["Mantello di Cuoio Selvatico"] = {
10574,
},
["Liberazione Malartiglio"] = {
10617,
},
["Protezione Elementale"] = {
10618,
},
["Elmo Testa di Lupo"] = {
17768,
},
["Rabbia delle Ere"] = {
10667,
},
["Spirito del Cinghiale"] = {
10668,
},
["Assalto dello Scorpok"] = {
10669,
},
["Gatto Nero"] = {
10673,
},
["Gatto Rosso"] = {
10674,
},
["Gatto Soriano Nero"] = {
10675,
},
["Gatto Soriano Arancione"] = {
10676,
},
["Gatto Siamese"] = {
10677,
},
["Gatto Soriano Grigio"] = {
10678,
},
["Micio Bianco"] = {
10679,
},
["Calopsite"] = {
10680,
},
["Macao Giacinto"] = {
10682,
},
["Macao Ala Verde"] = {
10683,
},
["Senegal"] = {
10684,
},
["Pollo Ancona"] = {
10685,
},
["Scarafaggio di Sepulcra"] = {
10688,
},
["Mente Infallibile"] = {
10692,
},
["Dominio Spirituale"] = {
10693,
},
["Draghetto Oscuro"] = {
10695,
},
["Draghetto di Zaffiro"] = {
10696,
},
["Draghetto Cremisi"] = {
10697,
},
["Draghetto di Smeraldo"] = {
10698,
},
["Draghetto Bronzeo"] = {
10699,
},
["Rana del Legno"] = {
10703,
},
["Rana degli Alberi"] = {
10704,
},
["Gufo Reale"] = {
10706,
},
["Gufo Cornuto Grande"] = {
10707,
},
["Gufo Nevoso"] = {
172053,
},
["Cane della Prateria Bruno"] = {
10709,
},
["Coniglio delle Nevi"] = {
10711,
},
["Serpente Albino"] = {
10713,
},
["Re Serpente Nero"] = {
10714,
},
["Serpente Bruno"] = {
10716,
},
["Serpente Cremisi"] = {
10717,
46783,
},
["Tempesta di Grandine"] = {
436565,
436571,
},
["Piazzamento Esplosivi"] = {
10772,
91787,
115437,
187547,
},
["Fiera della Notte Nera"] = {
16055,
},
["Leopardo"] = {
10788,
},
["Fiera Glaciale Maculata"] = {
10789,
},
["Tigre"] = {
10790,
},
["Pantera Maculata"] = {
10792,
},
["Fiera della Notte Striata"] = {
10793,
},
["Raptor d'Avorio"] = {
17450,
},
["Raptor Turchese"] = {
10796,
},
["Raptor Violaceo"] = {
10799,
},
["Detonazione Arcana"] = {
20883,
227171,
},
["Benda di Telamagica"] = {
10840,
},
["Tecnostruzzo Rosso"] = {
10873,
},
["Tecnostruzzo Blu"] = {
10969,
},
["Alcol Debole"] = {
11007,
42254,
42255,
42256,
42257,
42258,
42259,
42260,
42261,
42263,
42264,
43864,
43959,
43961,
305433,
},
["Alcol Standard"] = {
11008,
236818,
305436,
305438,
},
["Alcol Forte"] = {
11009,
46927,
279600,
305431,
305432,
},
["Evocazione: Martello della Perizia"] = {
11209,
},
["Agilità Superiore"] = {
11334,
20012,
20023,
34004,
42620,
104391,
},
["Difesa Pregevole"] = {
11348,
20015,
},
["Difesa Superiore"] = {
11349,
13746,
},
["Rigenerazione"] = {
11359,
38325,
168935,
},
["Dono di Arthas"] = {
11371,
11466,
},
["Pozione della Vite Selvaggia"] = {
11387,
11458,
},
["Rivela Non Morti"] = {
11389,
},
["Elisir Arcano"] = {
11390,
},
["Intelletto Superiore"] = {
11396,
20008,
60653,
74240,
},
["Campana di Shay"] = {
11402,
},
["Visione Onirica"] = {
11403,
},
["Elisir dei Giganti"] = {
11405,
11472,
},
["Elisir della Caccia ai Demoni"] = {
11406,
11477,
},
["Rivela Demoni"] = {
11407,
},
["Creazione Martello di Zul'farrak"] = {
11435,
},
["Apertura Baule"] = {
11437,
},
["Storpiatura"] = {
18381,
},
["Incatena Non Morto"] = {
58251,
},
["Armatura d'Ossa"] = {
19409,
},
["Cilindro di Mithril Intarsiato"] = {
11454,
},
["Carburante Razzo dei Goblin"] = {
11456,
},
["Pietra Filosofale"] = {
11459,
},
["Pozione dell'Invisibilità"] = {
11464,
},
["Elisir della Visione Onirica"] = {
11468,
},
["Tintura Spettrale"] = {
11473,
},
["Potere dell'Ombra"] = {
11474,
25073,
},
["Elisir del Potere dell'Ombra"] = {
11476,
},
["Trasmutazione: Ferro in Oro"] = {
11479,
},
["Trasmutazione: Mithril in Verargento"] = {
11480,
},
["Fiala Vuota"] = {
11513,
},
["Carica Bastone di Equinex"] = {
11537,
},
["Fuoco d'Artificio Blu"] = {
11540,
23067,
},
["Fuoco d'Artificio Verde"] = {
11541,
23068,
},
["Fuoco d'Artificio a Strisce Rosso"] = {
11542,
},
["Fuoco d'Artificio Rosso, Bianco e Blu"] = {
11543,
},
["Fuoco d'Artificio a Rosa Giallo"] = {
11544,
},
["Conficca Picca di Nimboya Carica"] = {
11547,
},
["Evocazione: Dio Ragno"] = {
11548,
},
["Fotocamera della Gammerita"] = {
11610,
},
["Alcol Potente"] = {
11629,
305434,
305435,
},
["Maleficio"] = {
210873,
211004,
211010,
211015,
269352,
277778,
277784,
309328,
1265382,
},
["Guanti Lunghi di Scaglie d'Oro"] = {
11643,
},
["Chiamata di Sul'thraze"] = {
11654,
},
["Jang'thraze"] = {
258907,
},
["Sul'thraze"] = {
11658,
258933,
472302,
},
["Estrazione Cobalto"] = {
11757,
},
["Rabdomanzia"] = {
11758,
},
["Perforarmatura"] = {
11791,
17315,
144260,
},
["Apertura Gabbia"] = {
11792,
30406,
30767,
},
["Armamento Mina"] = {
77976,
},
["Riattivatore Gigaflusso Elettromagnetico"] = {
245708,
},
["Evocazione: Edana Bramartiglio"] = {
11840,
},
["Cattura Treant"] = {
11885,
},
["Cattura Bestia"] = {
11886,
},
["Cattura Ippogrifo"] = {
11887,
},
["Cattura Drago Fatato"] = {
11888,
},
["Cattura Gigante di Montagna"] = {
11889,
},
["Ripara la Lama degli Eroi"] = {
11923,
},
["Assalto"] = {
33996,
60606,
60616,
},
["Rilevazione Gahz'ridian"] = {
11992,
},
["Cappello da Ammiraglio"] = {
12022,
12081,
},
["Kilt Colorato"] = {
12047,
},
["Evocazione"] = {
1315377,
45052,
168459,
1295724,
},
["Veste di Telamagica Rossa"] = {
12056,
},
["Catena di Fulmini"] = {
16921,
21179,
144230,
144240,
},
["Maschera del Bandito Bianca"] = {
12059,
},
["Pantaloni di Telamagica Rossi"] = {
12060,
},
["Pantaloni di Stoffa Tempestosa"] = {
12062,
},
["Guanti di Stoffa Tempestosa"] = {
12063,
},
["Camicia Marziale Arancione"] = {
12064,
},
["Guanti di Telamagica Rossi"] = {
12066,
},
["Veste di Stoffa Tempestosa"] = {
12068,
},
["Camicia di Telamagica Lavanda"] = {
12075,
},
["Spallacci di Telamagica Rossi"] = {
12078,
},
["Camicia di Telamagica Rosa"] = {
12080,
},
["Banda di Stoffa Tempestosa"] = {
12083,
},
["Bandana di Telamagica Rossa"] = {
12084,
},
["Camicia da Smoking"] = {
12085,
},
["Maschera di Stoffa dell'Ombra"] = {
12086,
},
["Spallacci di Stoffa Tempestosa"] = {
12087,
},
["Pantaloni da Smoking"] = {
12089,
},
["Stivali di Stoffa Tempestosa"] = {
12090,
},
["Abito Nuziale Bianco"] = {
12091,
},
["Giacca da Smoking"] = {
12093,
},
["Evocazione: Echeyakee"] = {
12189,
},
["Evocazione: Ishamuhale"] = {
12199,
},
["Gallina Meccanica"] = {
12243,
},
["Soffio di Fuoco"] = {
12257,
59197,
},
["Gambiere di Bronzo Argentato"] = {
12259,
},
["Bengala di Segnalazione di Xiggs"] = {
12283,
},
["Corredo da Disegno"] = {
12304,
},
["Risveglio dello Scortica Anime"] = {
12346,
},
["Attacco di Raze"] = {
12347,
},
["Dinamite Solida"] = {
12419,
},
["Bomba a Frammentazione di Mithril"] = {
12421,
},
["Mirino Mortale"] = {
12459,
12597,
},
["Mirino da Cecchino"] = {
12460,
12620,
},
["Fragilità"] = {
436578,
436582,
},
["Fiamme del Castigo"] = {
12534,
},
["Bomba ad Alto Potenziale"] = {
12543,
},
["Armatura Gelida"] = {
433214,
436528,
},
["Bombone"] = {
12562,
},
["Occhiali Brillanti"] = {
12587,
},
["Occhiali Ultrafelini"] = {
12607,
},
["Occhio Felino"] = {
12608,
},
["Archibugio di Mithril Pesante"] = {
12614,
},
["Mega Occhiali della Potenza Magica"] = {
12615,
},
["Mantello Paracadute"] = {
12616,
},
["Casco da Palombaro"] = {
12617,
},
["Minidrago Meccanico di Mithril"] = {
12624,
12749,
},
["Illuminazione"] = {
29601,
291372,
303992,
},
["Bandiera di Kadrak"] = {
12684,
},
["Risucchio di Vita"] = {
16375,
18815,
21170,
24585,
26693,
29155,
34696,
71838,
71839,
144231,
144237,
144241,
358831,
},
["Evocazione: Spirito Stridente"] = {
12699,
},
["Raccolta della Ricaduta"] = {
12709,
},
["Mortaio dei Goblin"] = {
13237,
},
["Fregio di Mithril"] = {
12733,
},
["Riempi Uovo di Hakkar"] = {
12735,
},
["Raggio Mortale Gnomesco"] = {
13278,
},
["Carica Esplosiva dei Goblin"] = {
13241,
},
["Raccolta Campione della Pozza di Mare #1"] = {
12802,
},
["Raccolta Campione della Pozza di Mare #2"] = {
12805,
},
["Raccolta Campione della Pozza di Mare #3"] = {
12806,
},
["Raccolta Campione della Pozza di Mare #4"] = {
12808,
},
["Liberazione dei Segugi"] = {
12851,
},
["Vistalunga"] = {
12883,
25247,
321547,
},
["Stivali Razzo Gnomeschi"] = {
13141,
},
["Gallina da Battaglia Gnomesca"] = {
23133,
},
["Cappello Controlla-Pensiero Gnomesco"] = {
13180,
},
["Archibugio del Drago dei Goblin"] = {
13183,
},
["Vilmaledizione"] = {
12938,
},
["Frantumazione"] = {
434651,
454609,
454683,
454684,
454685,
},
["Raggio Riduttore"] = {
13006,
},
["Tè di Orospino"] = {
13028,
},
["Chiamata del Drago"] = {
250093,
},
["Rete-matica"] = {
13120,
},
["Disco di Amplificazione Mentale"] = {
67799,
},
["Cintura di Protezione"] = {
13234,
},
["Disincantamento"] = {
101985,
424039,
},
["Carica Sprezzante"] = {
22641,
},
["Detonazione di Fuoco"] = {
29633,
60871,
},
["Essenza Magica Superiore"] = {
13361,
},
["Essenza Magica Inferiore"] = {
13362,
},
["Spirito"] = {
419273,
},
["Tempra Inferiore"] = {
13501,
13631,
13644,
},
["Forza Inferiore"] = {
13536,
},
["Torcia"] = {
43057,
1280636,
},
["Coltiva Pacchetto di Semi"] = {
13399,
},
["Protezione Inferiore"] = {
13421,
13464,
},
["Apertura Reliquiario"] = {
13478,
},
["Ferita"] = {
13486,
14126,
16405,
17407,
18107,
144244,
454667,
},
["Lama Ululante"] = {
13490,
},
["Aggressione Inferiore"] = {
13503,
},
["Impatto Inferiore"] = {
13529,
},
["Gallina delle Marche Occidentali"] = {
13548,
},
["Velocità su Cavalcatura"] = {
48776,
48777,
377117,
},
["Mana"] = {
13607,
},
["Attributi Minori"] = {
13626,
},
["Attributi Inferiori"] = {
13700,
},
["Raschiatura"] = {
13630,
},
["Salute Superiore"] = {
13640,
},
["Schivata Inferiore"] = {
13646,
27944,
},
["Cacciatore di Bestie Inferiore"] = {
13653,
},
["Cacciatore di Elementali Inferiore"] = {
13655,
},
["Mana Superiore"] = {
13663,
},
["Parata Inferiore"] = {
13689,
},
["Aggressione"] = {
13693,
},
["Impatto"] = {
13695,
},
["Creazione Manuale"] = {
13714,
14199,
},
["Emblema Fiammeggiante"] = {
13744,
},
["Granata M73"] = {
13808,
},
["Tempra Superiore"] = {
13945,
20017,
20020,
74251,
},
["Forza Superiore"] = {
13939,
20013,
},
["Estrazione Avanzata"] = {
13841,
},
["Versatilità Superiore"] = {
13846,
13905,
28509,
44508,
44509,
},
["Salute Pregevole"] = {
13858,
},
["Erbalismo Avanzato"] = {
13868,
},
["Velocità Minore"] = {
13890,
},
["Armardente"] = {
13898,
},
["Tempesta di Fuoco"] = {
333097,
},
["Caccia ai Demoni"] = {
13915,
},
["Mana Pregevole"] = {
13917,
},
["Celerità Minore"] = {
13948,
},
["Impatto Superiore"] = {
13937,
},
["Stats"] = {
13941,
27905,
},
["Aggressione Superiore"] = {
13943,
},
["Competenza Equitazione"] = {
13947,
},
["Carica Elettrostatica"] = {
13959,
245739,
},
["Evocazione: Aquementas"] = {
13978,
},
["Essenza Ardente di Bael'gar"] = {
13982,
},
["Missione Suicidio"] = {
14050,
},
["Massacro Demoniaco"] = {
14097,
14098,
18079,
18087,
18212,
37651,
37652,
},
["Apertura Cassaforte Segreta"] = {
14125,
},
["Item - Purify"] = {
14134,
},
["Firma"] = {
14209,
14210,
14227,
},
["Dissoluzione di Fiammafulgida"] = {
14247,
},
["Cattura Grark"] = {
14250,
},
["Abolizione del Veleno"] = {
14253,
},
["Sacca dei Sei Demoni"] = {
14537,
},
["Folgoratore di Petalorosso"] = {
14806,
},
["Lancio Birra dei Ferroscuro"] = {
14814,
},
["Luce Rovente"] = {
220164,
436586,
436589,
},
["Vigore"] = {
428914,
},
["Evocazione: Spiriti Antichi"] = {
15033,
},
["Robobomba da Compagnia"] = {
15048,
15628,
},
["Fumetto Furbetto"] = {
15049,
15633,
},
["Primo Soccorso Meccanico"] = {
15057,
},
["Creazione PX83-Enigmatron"] = {
15066,
},
["Cucciolo di Drago Fatato"] = {
15067,
},
["Raffica di Colpi"] = {
454844,
},
["Piazzamento Carcassa di Plesiosauro"] = {
15118,
},
["Applica Ghiandola della Seduzione"] = {
15119,
},
["Guarigione del Cristallo"] = {
15229,
},
["Forza del Cristallo"] = {
15231,
},
["Difesa del Cristallo"] = {
15233,
},
["Resa del Cristallo"] = {
15235,
},
["Carica del Cristallo"] = {
15239,
},
["Apertura Porta della Taverna"] = {
15276,
},
["Spira del cristallo"] = {
15279,
},
["Polverizzatore di Ferroscuro"] = {
15292,
},
["Corazza di Maglia di Ferroscuro"] = {
15293,
},
["Fenditore di Ferroscuro"] = {
15294,
},
["Spallacci di Ferroscuro"] = {
15295,
},
["Corazza a Piastre di Ferroscuro"] = {
15296,
},
["Amalgama Arcano Inferiore"] = {
15340,
15389,
15391,
15397,
15400,
15402,
15404,
15406,
},
["Raccolta Acqua Benedetta"] = {
15491,
},
["Spruzza Ringo"] = {
15591,
},
["Forza di Volontà"] = {
15594,
469932,
},
["Cuore della Montagna Fumante"] = {
15596,
},
["Mano della Giustizia"] = {
15600,
469927,
},
["Spada del Signor Generale"] = {
248278,
470639,
},
["Alambicco del Potere Infernale"] = {
15603,
},
["Aria di Sfida"] = {
15604,
469930,
},
["Applicazione Esca"] = {
15627,
},
["Scarica di Conoscenza"] = {
15646,
469925,
},
["Evocazione: Micio Comune"] = {
15647,
},
["Micio Corrotto"] = {
15648,
},
["Raccolta Acqua Contaminata"] = {
15649,
},
["Riempimento Giara Vuota"] = {
15698,
15699,
15702,
},
["Tubero Sferzarapa"] = {
15700,
},
["Mentina all'Alito di Drago"] = {
15701,
},
["Boomerang di Linken"] = {
15712,
},
["Carica di Scudo"] = {
177259,
},
["Tecnostruzzo Bianco Mod B"] = {
15779,
},
["Tecnostruzzo Verde"] = {
17453,
},
["Tecnostruzzo d'Acciaio"] = {
153982,
},
["Sonno Senza Sogni"] = {
15822,
},
["Chili alla Ruttafuoco"] = {
15852,
15906,
},
["Controfiletto di Lupo"] = {
15853,
},
["Raptor Arrosto"] = {
15855,
},
["Costolette di Lupo Piccanti"] = {
15856,
},
["Impalamento"] = {
34580,
},
["Stufato della Giungla"] = {
15861,
},
["Salame di Carogna"] = {
15863,
},
["Stufato Misterioso"] = {
15865,
},
["Stufato Denso di Kodo"] = {
15910,
},
["Granchio Piccante al Chili"] = {
15915,
},
["Omelette Mostruosa"] = {
15933,
},
["Ala Croccante di Pipistrello"] = {
15935,
},
["Raccolta Uova della Colonia"] = {
15958,
},
["Lama d'Oro Rovente"] = {
15973,
},
["Cattura Cucciolo di Worg"] = {
15998,
},
["Cucciolo di Worg"] = {
15999,
},
["Draco-Incarcinatrix 900"] = {
16007,
},
["Congelamento Uovo della Colonia - Prototipo"] = {
16028,
},
["Rilascio Melma Corrotta"] = {
16031,
},
["Dominio dell'Anima"] = {
16053,
},
["Fiera Glaciale Antica"] = {
16056,
},
["Piazzamento Sigillo dell'Ascesa"] = {
16057,
},
["Leopardo Primordiale"] = {
16058,
},
["Fiera Fulva"] = {
16059,
},
["Fiera Dorata"] = {
16060,
},
["Purifica e Offri Cibo"] = {
16072,
},
["Lupo Artico"] = {
16081,
},
["Raptor Rosso Chiazzato"] = {
16084,
},
["Cristallizzazione"] = {
453250,
},
["Lama Affilata V"] = {
16138,
},
["Creazione Sacca di Nocche"] = {
16195,
},
["Svuota Sacca di Talismani"] = {
16197,
},
["Olio di Juju"] = {
16321,
},
["Raffica di Juju"] = {
16322,
},
["Potere di Juju"] = {
16323,
},
["Ghiacciolo di Juju"] = {
16325,
},
["Tizzone di Juju"] = {
16326,
},
["Astuzia di Juju"] = {
16327,
},
["Vigore di Juju"] = {
16329,
},
["Protezione Cromatica"] = {
16372,
},
["Rilevazione Temperatura"] = {
16378,
},
["Invisibilità Superiore"] = {
203613,
},
["Detonazione del Gelo"] = {
16407,
18092,
18204,
18398,
19260,
20869,
144254,
304640,
308690,
},
["Genera Sfida per Urok"] = {
16447,
},
["Ragnetto Bruciatela"] = {
16450,
},
["Detonazione Rovente"] = {
16454,
},
["Dono della Pietra"] = {
16470,
309411,
470645,
},
["Sacca di Veleno Immatura"] = {
16537,
},
["Trafiggiossa"] = {
16550,
},
["Ira delle Fiamme"] = {
248175,
470641,
},
["Lamento della Banshee"] = {
17639,
353511,
},
["Elisir di Granstrippo"] = {
16589,
},
["Forma d'Ombra"] = {
107905,
},
["Shahram"] = {
345875,
},
["Arpione Demoniaco"] = {
16603,
},
["Pettorale Corazzato Forgiato dal Demone"] = {
16611,
16667,
},
["Fenditura Temporale Sfasante"] = {
16613,
},
["Assalto Folgorante"] = {
23686,
107995,
109722,
109725,
193883,
},
["Danni da Fulmine Aggiuntivi"] = {
16615,
},
["Cuor di Leone"] = {
34513,
144232,
},
["Invulnerabilità Personale"] = {
16620,
},
["Potenzia Arma Contundente V"] = {
16622,
},
["Chiodatura di Torio per Scudo"] = {
16623,
16651,
},
["Cattura Spirito di Vilsegugio"] = {
16627,
},
["Cattura Spirito di Infernale"] = {
16628,
},
["Attenuatore Sintonizzato"] = {
16629,
},
["Armatura di Torio"] = {
16642,
},
["Cintura di Torio"] = {
16643,
},
["Bracciali di Torio"] = {
16644,
},
["Cintura Radiosa"] = {
16645,
},
["Spallacci a Piastre Imperiali"] = {
16646,
},
["Cintura a Piastre Imperiale"] = {
16647,
},
["Pettorale Corazzato Radioso"] = {
16648,
},
["Bracciali a Piastre Imperiali"] = {
16649,
},
["Pettorale di Maglia Selvaggia"] = {
16650,
},
["Stivali di Torio"] = {
16652,
},
["Elmo di Torio"] = {
16653,
},
["Guanti Radiosi"] = {
16654,
},
["Guanti Lunghi a Piastre Ardenti"] = {
16655,
},
["Stivali Radiosi"] = {
16656,
},
["Stivali a Piastre Imperiali"] = {
16657,
},
["Elmo a Piastre Imperiale"] = {
16658,
},
["Tiara Radiosa"] = {
16659,
},
["Spallacci dell'Araldo dell'Alba"] = {
16660,
},
["Guanti Lunghi della Tempesta"] = {
16661,
},
["Gambiere di Torio"] = {
16662,
},
["Corazza a Piastre Imperiale"] = {
16663,
},
["Spallacci Runici a Piastre"] = {
16664,
},
["Stivali Runici a Piastre"] = {
16665,
},
["Runa Demoniaca"] = {
16666,
},
["Elmo Biancanima"] = {
16724,
},
["Gambiere Radiose"] = {
16725,
},
["Elmo Runico a Piastre"] = {
16726,
},
["Elmo del Capo Superiore"] = {
16728,
},
["Elmo Cuor di Leone"] = {
16729,
},
["Gambiere a Piastre Imperiali"] = {
16730,
},
["Pettorale Corazzato Runico"] = {
16731,
},
["Gambiere Runiche a Piastre"] = {
16732,
},
["Globo dell'Inganno"] = {
16739,
},
["Guanti Lunghi della Roccaforte"] = {
16741,
},
["Elmo di Torio Incantato"] = {
16742,
},
["Gambiere di Torio Incantate"] = {
16744,
},
["Pettorale Corazzato di Torio Incantato"] = {
16745,
},
["Corazza di Maglia Invulnerabile"] = {
16746,
},
["Combinazione Talismani"] = {
16781,
},
["Evocazione: Shy-Rotam"] = {
16796,
},
["Prigione di Ghiaccio"] = {
288164,
},
["Fiammata"] = {
16898,
266949,
},
["Uragano"] = {
74223,
89086,
},
["Forza del Campione"] = {
16916,
144239,
},
["Frantumazione dell'Armatura"] = {
16928,
},
["Vendetta dell'Antenato"] = {
144243,
},
["Granspada di Torio"] = {
16960,
},
["Grandascia Spaccalegna"] = {
16965,
},
["Martello di Torio Intarsiato"] = {
16967,
},
["Ascia Maneggevole di Torio Decorata"] = {
16969,
},
["Incisore dell'Alba"] = {
16970,
},
["Ascia Feroce Gigante di Torio"] = {
16971,
},
["Martello Feroce Incantato"] = {
16973,
},
["Stocco Fiammeggiante"] = {
16978,
},
["Carica Selvaggia"] = {
441560,
441561,
},
["Ascia Affilata Runica"] = {
16980,
},
["Globo del Fuoco"] = {
16982,
},
["Serenità"] = {
16983,
},
["Martello Vulcanico"] = {
16984,
},
["Artigli di Sangue"] = {
16986,
},
["Puntascura"] = {
16987,
},
["Martello dei Titani"] = {
16988,
},
["Posizionamento Stendardo"] = {
16989,
44117,
},
["Spadone d'Arcanite"] = {
16990,
},
["Annientatore"] = {
16991,
},
["Guardiagelo"] = {
16992,
},
["Martello della Tempesta Capolavoro"] = {
16993,
},
["Mietimorte d'Arcanite"] = {
16994,
},
["Centracuori"] = {
16995,
},
["Polvere Incendiaria"] = {
16996,
},
["Distruzione Tenda"] = {
17015,
},
["Posizionamento Torcia"] = {
17016,
},
["Corroborante dei Freddinverno"] = {
17038,
},
["La trappola di Alexi"] = {
17045,
},
["Aumenta Reputazione"] = {
17047,
24226,
},
["Rivendicazione dell'Anima"] = {
17048,
},
["Creazione Bambola di Pamela"] = {
17133,
},
["Affondo Cerebrale"] = {
17148,
},
["Vigore Arcano"] = {
32980,
},
["Destino"] = {
17152,
},
["Torre Verde"] = {
18097,
},
["Spruzza Acqua Purificata"] = {
17155,
},
["Raccolta Campione di Acqua"] = {
17161,
},
["Liberazione Yeti di Umi"] = {
17166,
},
["Tiro dell'Ombra"] = {
29632,
},
["Chiave della Gabbia della Pantera"] = {
17176,
},
["Dono della Vita"] = {
17179,
23725,
339643,
378283,
},
["Trasmutazione: Arcanite"] = {
17187,
},
["Fiera Glaciale di Fontefredda"] = {
17229,
449133,
},
["Marchio del Signore dei Draghi"] = {
17252,
},
["Prova Teschio Nauseabondo"] = {
17271,
},
["Cuore dell'Equilibrio"] = {
17275,
},
["Accendino di Smokey"] = {
17283,
},
["Acqua Santa di Stratholme"] = {
17291,
},
["Fuori Combattimento"] = {
149813,
},
["Uccisore di Non Morti"] = {
17319,
},
["Zanna del Ragno di Cristallo"] = {
17331,
},
["Bacio del Ragno"] = {
28866,
},
["Alba d'Argento"] = {
17350,
},
["Spada Vendicativa d'Argento"] = {
265167,
},
["Fucile di Egan"] = {
17368,
},
["Dominio"] = {
359526,
359593,
},
["Circolo delle Fiamme"] = {
17447,
},
["Testamento di Speranza"] = {
17448,
},
["Tecnostruzzo Sverniciato"] = {
17454,
},
["Tecnostruzzo Viola"] = {
17455,
},
["Tecnostruzzo Rosso e Blu"] = {
17456,
},
["Tecnostruzzo Verde Fluorescente"] = {
17458,
},
["Tecnostruzzo Blu Ghiaccio Mod A"] = {
17459,
},
["Cavallo Scheletrico Rosso"] = {
17462,
},
["Cavallo Scheletrico Blu"] = {
17463,
},
["Cavallo Scheletrico Bruno"] = {
17464,
},
["Cavallo da Guerra Scheletrico Verde"] = {
17465,
},
["Aura Empia"] = {
17625,
},
["Pesce Famiglio"] = {
17468,
},
["Famiglio di Pietra"] = {
17469,
},
["Scoperta Frammento della Reliquia"] = {
17474,
},
["Nerodestriero di Fieramorte"] = {
17481,
},
["Castigo"] = {
17495,
},
["Urto di Malown"] = {
364917,
472303,
},
["Spezzanima"] = {
177262,
472174,
},
["Pozione Vigorosa della Rabbia"] = {
17552,
},
["Rabbia Vigorosa"] = {
17528,
},
["Elisir dei Saggi"] = {
17535,
17555,
},
["Sveglia Kerlonian"] = {
17536,
},
["Elisir della Forza Bruta"] = {
17537,
17557,
},
["Elisir della Mangusta"] = {
17538,
17571,
},
["Elisir Arcano Superiore"] = {
17539,
17573,
},
["Scudosaldo Superiore"] = {
17540,
},
["Difesa dall'Arcano"] = {
17549,
28536,
53910,
},
["Purezza Interiore"] = {
17550,
},
["Pozione Pregevole di Mana"] = {
17553,
},
["Elisir della Difesa Pregevole"] = {
17554,
},
["Pozione Maggiore di Cura"] = {
17556,
},
["Trasmutazione: Aria in Fuoco"] = {
17559,
},
["Trasmutazione: Fuoco in Terra"] = {
17560,
},
["Trasmutazione: Terra in Acqua"] = {
17561,
},
["Trasmutazione: Acqua in Aria"] = {
17562,
},
["Trasmutazione: Non Morte in Acqua"] = {
17563,
},
["Trasmutazione: Acqua in Non Morte"] = {
17564,
},
["Trasmutazione: Vita in Terra"] = {
17565,
},
["Trasmutazione: Terra in Vita"] = {
17566,
},
["Evocazione: Pappagallo di Sangue"] = {
17567,
},
["Pozione Superiore dello Scudosaldo"] = {
17570,
},
["Pozione della Purezza"] = {
17572,
},
["Pozione Superiore della Difesa dal Fuoco"] = {
17574,
},
["Pozione Superiore della Difesa dal Gelo"] = {
17575,
},
["Pozione Superiore della Difesa dalla Natura"] = {
17576,
},
["Pozione Superiore della Difesa dall'Arcano"] = {
17577,
},
["Pozione Superiore della Difesa dall'Ombra"] = {
17578,
},
["Pozione Superiore della Difesa dal Sacro"] = {
17579,
},
["Pozione Maggiore di Mana"] = {
17580,
},
["Esplosione di Cadaveri"] = {
127344,
},
["Pietra Alchemica"] = {
17619,
17632,
},
["Visioni del Passato"] = {
17623,
1257698,
},
["Tonico dei Titani"] = {
17626,
17635,
},
["Saggezza Distillata"] = {
17627,
},
["Potenza Suprema"] = {
17628,
},
["Pozione della Pietrificazione"] = {
17634,
},
["Tonico della Saggezza Distillata"] = {
17636,
},
["Tonico della Potenza Suprema"] = {
17637,
},
["Accensione Fuoco"] = {
118103,
},
["Dardi Fulminanti di Ramstein"] = {
17668,
},
["Distintivo dell'Alba d'Argento"] = {
17670,
},
["Cucciolo di Panda"] = {
17707,
},
["Mini Diablo"] = {
17708,
},
["Zergling"] = {
17709,
},
["Guarigione della Pietra Vitale"] = {
17712,
},
["Furtività 5"] = {
17746,
},
["Moda senza Segreti"] = {
17816,
},
["Illusione Scarlatta"] = {
19690,
},
["Biscotto Ricostituente Arricchito"] = {
18071,
},
["Undead Slayer 30"] = {
18074,
},
["Undead Slayer 45"] = {
18098,
},
["Solarancia Benedetta"] = {
18124,
},
["Spremuta di Solarancia Benedetta"] = {
18140,
},
["Kodoambulatore"] = {
18153,
},
["Undead Slayer 66"] = {
18198,
},
["Beast Slaying 60"] = {
18207,
},
["Pinnagialla Maculato al Vapore"] = {
18238,
},
["Pescetoro Lucente Lessato"] = {
18239,
},
["Calamaro alla Griglia"] = {
18240,
},
["Filetto di Branchiarossa"] = {
18241,
},
["Branzino Piccante Affumicato"] = {
18242,
},
["Zuppa di Pinnanera"] = {
18243,
},
["Salmone Scagliagialla al Cartoccio"] = {
18244,
},
["Stufato d'Aragosta"] = {
18245,
},
["Trancio di Pescetoro"] = {
18246,
},
["Salmone Impanato"] = {
18247,
},
["Cuoco Specialista"] = {
19887,
},
["Carica del Direttore"] = {
18264,
},
["Evocazione: Grifone d'Ossa"] = {
18277,
},
["Morte Servile"] = {
18307,
18308,
93742,
},
["Infestazione"] = {
53768,
170950,
},
["Kodo Cavalcabile"] = {
18363,
45875,
},
["Mantello di Fuoco"] = {
18364,
18422,
},
["Trasparenza Rapida"] = {
18388,
},
["Giubba di Telafredda"] = {
18403,
},
["Tonaca di Telafredda"] = {
18404,
},
["Sacca di Telarunica"] = {
18405,
},
["Giubba di Telarunica"] = {
18407,
},
["Veste di Stoffa Carbonizzata"] = {
18408,
},
["Guanti di Telafredda"] = {
18411,
},
["Guanti di Stoffa Carbonizzata"] = {
18412,
},
["Mantello di Stoffa Carbonizzata"] = {
18418,
},
["Pantaloni di Telavile"] = {
18419,
},
["Stivali di Telarunica"] = {
18423,
},
["Pantaloni di Telafredda"] = {
18424,
},
["Pantaloni di Stoffa Carbonizzata"] = {
18434,
},
["Tonaca della Notte Invernale"] = {
18436,
},
["Stivali di Telavile"] = {
18437,
},
["Pantaloni di Stoffa Luminosa"] = {
18439,
},
["Gambiere di Telaluna"] = {
18440,
},
["Cappuccio di Telavile"] = {
18442,
},
["Sacca di Telaluna"] = {
18445,
},
["Veste di Telaluna"] = {
18447,
},
["Spallacci di Telaluna"] = {
18448,
},
["Tonaca di Telavile"] = {
18451,
},
["Tiara di Telaluna"] = {
18452,
},
["Spallacci di Telavile"] = {
18453,
},
["Guanti della Maestria Magica"] = {
18454,
},
["Sacca Senza Fondo"] = {
18455,
},
["Paramento della Pura Verità"] = {
18456,
},
["Tonaca dell'Arcimago"] = {
18457,
},
["Tonaca del Vuoto"] = {
18458,
},
["Evocazione: Servitore"] = {
180284,
463942,
},
["Furia del Berserker"] = {
184926,
},
["Battito d'Ali"] = {
164862,
},
["Piccone Demoniaco"] = {
18559,
},
["Telaluna"] = {
18560,
},
["Malattia Indebolente"] = {
18633,
},
["Salute Aspirata"] = {
18652,
},
["Forgia"] = {
18711,
},
["Mano di Iruxos"] = {
18762,
},
["Benedizione del Paradiso"] = {
18787,
},
["Concentrazione"] = {
78993,
90900,
},
["Consapevolezza"] = {
18820,
},
["Sacrificio del Salvatore"] = {
18826,
},
["Evocazione: Radice di Giglio"] = {
18831,
},
["Radice di Giglio"] = {
18832,
},
["Creazione Picca di Nimboya Carica"] = {
18887,
},
["Corno Leonino di Roccavento"] = {
20847,
},
["Ripristino Vitale"] = {
18956,
18957,
},
["Evocazione: Lunagrinfia"] = {
18974,
19138,
},
["Gelo"] = {
428644,
},
["Resistenza al Silenzio"] = {
42184,
},
["Posizionamento Reliquie"] = {
18987,
},
["Kodo Grigio"] = {
18989,
},
["Kodo Bruno"] = {
18990,
},
["Kodo Verde"] = {
18991,
},
["Kodo Verde Acqua"] = {
18992,
},
["Creazione Putridume Coagulato"] = {
19029,
},
["Bracciali Pesanti di Scorpide"] = {
19048,
},
["Guanti Lunghi di Cuoio Perverso"] = {
19049,
},
["Pettorale Corazzato di Scaglie di Drago Verde"] = {
19050,
},
["Veste Pesante di Scorpide"] = {
19051,
},
["Bracciali di Cuoio Perverso"] = {
19052,
},
["Guanti della Chimera"] = {
19053,
},
["Pettorale Corazzato di Scaglie di Drago Rosso"] = {
19054,
},
["Guanti Lunghi di Cuoio Runico"] = {
19055,
},
["Gambiere Vulcaniche"] = {
19059,
},
["Gambiere di Scaglie di Drago Verde"] = {
19060,
},
["Spallacci Viventi"] = {
19061,
},
["Spallacci di Piume di Ferro"] = {
19062,
},
["Stivali della Chimera"] = {
19063,
},
["Guanti Lunghi Pesanti di Scorpide"] = {
19064,
},
["Bracciali di Cuoio Runico"] = {
19065,
},
["Stivali della Fiera Glaciale"] = {
19066,
},
["Pantaloni del Manto Tempestoso"] = {
19067,
},
["Imbracatura dell'Orsoguerra"] = {
19068,
},
["Semina dei Semi Magici"] = {
19069,
},
["Cintura Pesante di Scorpide"] = {
19070,
},
["Banda di Cuoio Perverso"] = {
19071,
},
["Cintura di Cuoio Runico"] = {
19072,
},
["Gambiere della Chimera"] = {
19073,
},
["Gambiere della Fiera Glaciale"] = {
19074,
},
["Gambiere Pesanti di Scorpide"] = {
19075,
},
["Pettorale Corazzato Vulcanico"] = {
19076,
},
["Pettorale Corazzato di Scaglie di Drago Blu"] = {
19077,
},
["Gambiere Viventi"] = {
19078,
},
["Armatura del Manto Tempestoso"] = {
19079,
},
["Pantaloncini di Lana dell'Orsoguerra"] = {
19080,
},
["Veste della Chimera"] = {
19081,
},
["Banda di Cuoio Runico"] = {
19082,
},
["Pantaloni di Cuoio Perverso"] = {
19083,
},
["Guanti Lunghi di Gigantosauro"] = {
19084,
},
["Pettorale Corazzato di Scaglie di Drago Nero"] = {
19085,
},
["Pettorale Corazzato di Piume di Ferro"] = {
19086,
},
["Guanti della Fiera Glaciale"] = {
19087,
},
["Elmo Pesante di Scorpide"] = {
19088,
},
["Spallacci di Scaglie di Drago Blu"] = {
19089,
},
["Spallacci del Manto Tempestoso"] = {
19090,
},
["Pantaloni di Cuoio Runico"] = {
19091,
},
["Cintura di Cuoio Perverso"] = {
19092,
},
["Mantello di Scaglie di Onyxia"] = {
19093,
22683,
},
["Spallacci di Scaglie di Drago Nero"] = {
19094,
},
["Pettorale Corazzato Vivente"] = {
19095,
},
["Gambiere di Gigantosauro"] = {
19097,
},
["Armatura di Cuoio Perverso"] = {
19098,
},
["Spallacci Pesanti di Scorpide"] = {
19100,
},
["Spallacci Vulcanici"] = {
19101,
},
["Armatura di Cuoio Runico"] = {
19102,
},
["Spallacci di Cuoio Runico"] = {
19103,
},
["Giubba della Fiera Glaciale"] = {
19104,
},
["Pettorale Corazzato di Scaglie di Onyxia"] = {
19106,
},
["Gambiere di Scaglie di Drago Nero"] = {
19107,
},
["Precisione"] = {
44488,
74232,
74236,
177269,
},
["Tè Zuccherato"] = {
19199,
},
["Posizionamento Esplosivi"] = {
19250,
},
["Passo Sicuro"] = {
27954,
},
["Evocazione: Yeti Meccanico"] = {
19363,
},
["Beast Slaying 33"] = {
19380,
},
["Gemma del Serpente"] = {
19470,
},
["Applicazione Unguento"] = {
19512,
32578,
62644,
220415,
246085,
376906,
1226636,
},
["Addomesticamento Orso dalle Zampe di Ghiaccio"] = {
19548,
},
["Estrazione Campione d'Acqua"] = {
19564,
19565,
},
["Piazzamento Magnete Fantasma"] = {
19588,
},
["Velocità del Cinghiale"] = {
34008,
},
["Rinvigorimento del Mana"] = {
19634,
},
["Pietra Prismatica"] = {
19638,
},
["Chiave Universale d'Argento"] = {
19646,
},
["Chiave Universale d'Oro"] = {
19649,
},
["Chiave Universale di Verargento"] = {
19651,
},
["Chiave Universale d'Arcanite"] = {
20709,
},
["Addomesticamento Grande Cinghiale delle Rupi"] = {
19674,
},
["Addomesticamento Leopardo delle Nevi"] = {
19687,
},
["Addomesticamento Zampalunga delle Pianure Adulto"] = {
19688,
},
["Addomesticamento Inseguitore delle Praterie"] = {
19689,
},
["Addomesticamento Avvoltoio"] = {
19692,
},
["Addomesticamento Cinghiale Chiazzato Feroce"] = {
19694,
},
["Addomesticamento Crostaceo delle Onde"] = {
19696,
},
["Addomesticamento Scorpide Corazzato"] = {
19697,
},
["Addomesticamento Ragno Guardingo Telalegno"] = {
19693,
},
["Addomesticamento Fiera della Notte Inseguitrice"] = {
19699,
},
["Addomesticamento Strigido Stridente"] = {
19700,
},
["Beast Slaying 18"] = {
19691,
144340,
},
["Ben Nutrito"] = {
134094,
165802,
168349,
174062,
174077,
174078,
174079,
174080,
267948,
267949,
267950,
267951,
308629,
327707,
327714,
327860,
327877,
340111,
},
["Usa Bolla"] = {
19719,
},
["Combina Pendenti"] = {
19720,
},
["Artiglio della Paura"] = {
19755,
},
["Granata di Torio"] = {
19769,
19790,
},
["Rospo Meccanico"] = {
19772,
19793,
},
["Ispirazione"] = {
227098,
325942,
},
["Bomba dei Ferroscuro"] = {
19784,
19799,
},
["Meccanismo di Torio"] = {
19791,
},
["Archibugio di Torio"] = {
19792,
},
["Giga Occhiali della Potenza Magica"] = {
19794,
},
["Tubo di Torio"] = {
19795,
},
["Archibugio dei Ferroscuro"] = {
19796,
},
["Tiro Tranquillizzante"] = {
19801,
},
["Minidrago d'Arcanite"] = {
19804,
19830,
},
["Manichino a Molla di Precisione"] = {
19805,
19814,
},
["Respinta"] = {
435286,
435292,
435296,
435298,
},
["Convertitore d'Arcanite Delicato"] = {
19815,
},
["Modulatore d'Amplificazione Vocale"] = {
19819,
},
["Bomba Arcana"] = {
19821,
19831,
},
["Occhiali da Maestro Ingegnere"] = {
19825,
},
["Archibugio d'Arcanite Perfetto"] = {
19833,
},
["Cuoco Esperto"] = {
19886,
},
["Illusione: Dragoide Nero"] = {
19937,
},
["Sveglia Peone"] = {
19938,
},
["Forza Pregevole"] = {
20010,
},
["Tempra Pregevole"] = {
20011,
104397,
},
["Intelletto Pregevole"] = {
74235,
104403,
},
["Attributi Superiori"] = {
20025,
44616,
},
["Agilità Pregevole"] = {
25080,
44500,
44589,
},
["Salute Maggiore"] = {
20026,
},
["Mana Maggiore"] = {
20028,
},
["Versatilità Pregevole"] = {
20009,
},
["Vitalità"] = {
20016,
20885,
21593,
21595,
21596,
21599,
27948,
},
["Toccogelido"] = {
20029,
},
["Impatto Pregevole"] = {
20030,
},
["Aggressione Pregevole"] = {
20031,
},
["Rubavita"] = {
20032,
},
["Arma Empia"] = {
20033,
},
["Crociato"] = {
20034,
},
["Versatilità Maggiore"] = {
20035,
33990,
44593,
},
["Intelletto Maggiore"] = {
20036,
27968,
34001,
104445,
},
["Essenza Eterna Superiore"] = {
20039,
},
["Essenza Eterna Inferiore"] = {
20040,
},
["Abolitore dell'Alto Comandante"] = {
20211,
},
["Seme di Gaea Incantato"] = {
20269,
},
["Cattura Termiti"] = {
20274,
},
["Seppellisci Resti di Samuel"] = {
20364,
},
["Cristallo di Resonite Incantato"] = {
20513,
},
["Rilega Capitolo 1"] = {
20529,
},
["Rilega Capitolo 2"] = {
20530,
},
["Rilega Capitolo 3"] = {
20531,
},
["Furia Sanguinaria"] = {
24571,
273420,
},
["Resistenza all'Ombra"] = {
302356,
},
["Mietivento"] = {
265236,
},
["Boccale Senzafondo di John il Malconcio"] = {
20587,
},
["Guazzetto di Bivalve Piccante"] = {
20626,
},
["Sacca Medicinale del Mezzorso"] = {
20631,
},
["Freccia Rovente"] = {
29624,
},
["Evocazione: Stendardo di Karang"] = {
20737,
},
["Triage"] = {
20804,
},
["Aura Vampirica"] = {
225130,
334547,
443855,
445046,
},
["Raccolta Acqua Infausta"] = {
20814,
},
["Coprispalle del Nucleo di Fiamme"] = {
20848,
},
["Guanti del Nucleo di Fiamme"] = {
20849,
},
["Stivali del Segugio del Nucleo"] = {
20853,
},
["Elmo Fuso"] = {
20854,
},
["Stivali di Scaglie di Drago Nero"] = {
20855,
},
["Cinturone Inanellato Ardente"] = {
20872,
},
["Spallacci Inanellati Ardenti"] = {
20873,
},
["Bracciali di Ferroscuro"] = {
20874,
},
["Rum di Rumsey"] = {
20875,
},
["Gambiere di Ferroscuro"] = {
20876,
},
["Thorns Dmg +1"] = {
20888,
},
["Razziatore di Ferroscuro"] = {
20890,
},
["Distruttore di Ferroscuro"] = {
20897,
},
["Trota Iridea in Bellavista"] = {
20916,
},
["Rete di Anuniaq"] = {
21014,
},
["Estasi Melodiosa"] = {
21050,
},
["Cattura Anima"] = {
290219,
},
["Spacca Armatura"] = {
77231,
},
["Dardo di Veleno"] = {
264402,
},
["Eco di Archimonde"] = {
21079,
},
["Pan di Zenzero"] = {
21143,
},
["Zabaione del Grande Inverno"] = {
21144,
},
["Zabaione"] = {
21149,
},
["Squartatore Fulminante"] = {
21151,
69180,
69181,
},
["Scuotiterra"] = {
21152,
375366,
},
["Spadone del Mietiossa"] = {
21153,
},
["Occhio di Sulfuras"] = {
21160,
},
["Martello di Sulfuron"] = {
21161,
265240,
},
["Palla di Neve"] = {
21343,
25677,
401751,
},
["Occhio di Ryson"] = {
21171,
21425,
},
["Evocazione: Tuonassalto"] = {
21180,
},
["Evocazione: Ombrafuria"] = {
21181,
},
["Mietitore Spinale"] = {
21185,
},
["Aspetto di Neptulon"] = {
21332,
},
["Posizionamento Faro di Guse"] = {
21355,
},
["Quintessenza Acquea - Estingui Runa del Nucleo Ardente"] = {
21358,
},
["Posizionamento Faro di Jeztor"] = {
21370,
},
["Posizionamento Faro di Mulverick"] = {
21371,
},
["Syndicate Tracker (MURP) DND"] = {
21391,
},
["Fiasca di Cura"] = {
21393,
21394,
},
["Posizionamento Faro di Ryson"] = {
21537,
21538,
},
["Creazione Segatronchi"] = {
21544,
21565,
},
["Nube di Spore"] = {
32642,
},
["Posizionamento Faro di Ichman"] = {
21728,
},
["Posizionamento il Faro di Slidore"] = {
21729,
},
["Posizionamento Faro di Vipore"] = {
21730,
},
["Museruola dei Lupi Bianchi"] = {
21794,
},
["Valanga"] = {
74246,
214396,
},
["Pupazzo di Neve"] = {
21848,
},
["Lancio Bandiera"] = {
21855,
},
["Collare del Montone di Alterac"] = {
21866,
},
["Mutaforma Druidica Facile"] = {
38314,
},
["Raccolta Liquido di Cristalli Arancioni"] = {
21884,
},
["Cura Vite Gamboatroce"] = {
21885,
},
["Meditazione"] = {
104973,
343141,
},
["Incisore dell'Inverno"] = {
21913,
},
["Potere del Freddo"] = {
21920,
25074,
},
["Elisir del Potere del Freddo"] = {
21923,
},
["Vigore dell'Inverno"] = {
21931,
},
["Creaneve 9000"] = {
21935,
21940,
},
["Renna"] = {
25675,
},
["Guanti del Nonno"] = {
21943,
},
["Camicia Verde della Festa"] = {
21945,
},
["Pronuncia Parole di Celebras"] = {
21950,
},
["Dissoluzione Venefica"] = {
21954,
},
["Radice di Ramospino"] = {
21955,
},
["Protezione Fisica"] = {
21956,
},
["Creazione Amuleto dell'Unione"] = {
21957,
},
["Manifestazione degli Spiriti"] = {
21960,
},
["Marchio del Prescelto"] = {
21969,
},
["Furiatonante"] = {
21992,
},
["Filetto di Lupo"] = {
22480,
},
["Richiamo"] = {
196079,
196080,
262100,
},
["Evocazione: Ar'lia"] = {
22567,
},
["Luce (Nero)"] = {
22578,
},
["Riparo dell'Alba Ardente"] = {
22593,
},
["Riparo dell'Alba Gelido"] = {
22594,
},
["Riparo dell'Alba Cupo"] = {
22596,
},
["Riparo dell'Alba Naturale"] = {
22597,
},
["Riparo dell'Alba Arcano"] = {
22598,
},
["Riparo dell'Alba Cromatico"] = {
22599,
},
["Disco Elettroreattivo"] = {
22618,
22620,
22797,
},
["Graffio di Eskhandar"] = {
22639,
244041,
},
["Rabbia di Eskhandar"] = {
22640,
},
["Indebolimento"] = {
75192,
},
["Robot di Riparazione 74A"] = {
22700,
22704,
},
["Guanti di Pelle d'Ombra"] = {
22711,
},
["Destriero da Guerra Nero"] = {
22717,
},
["Kodo da Guerra Nero"] = {
22718,
},
["Calcaguerra Nero"] = {
22719,
},
["Montone da Guerra Nero"] = {
22720,
},
["Raptor da Guerra Nero"] = {
22721,
},
["Cavallo da Guerra Scheletrico Rosso"] = {
22722,
},
["Tigre da Guerra Nera"] = {
22723,
},
["Lupo da Guerra Nero"] = {
22724,
},
["Potenziamento d'Armatura del Nucleo"] = {
22725,
22727,
},
["Pozione Maggiore del Rinvigorimento"] = {
22732,
},
["Completo da Ogre Gordok"] = {
22736,
},
["Riduzione Durata di Disarmo"] = {
43588,
},
["Potenza Magica"] = {
22749,
27917,
32956,
35337,
36432,
39201,
47816,
48875,
51984,
62959,
144130,
},
["Potere di Guarigione"] = {
22750,
23802,
25079,
28491,
36347,
},
["Furia del Lupo Bianco"] = {
175618,
},
["Pietra da Affilatura Elementale"] = {
22756,
22757,
},
["Abito del Nucleo di Fiamme"] = {
22759,
},
["Sformato di Tubero Runn Tum"] = {
22761,
},
["Riduzione Rabbia di Azzoppamento"] = {
22778,
},
["Ultramirino Bizz 247x128"] = {
22779,
22793,
},
["Grog Verde di Gordok"] = {
22789,
},
["Mazzata Scura di Kreeg"] = {
22790,
},
["Posizionamento Spinino"] = {
22792,
},
["Archibugio del Tiratore Scelto"] = {
22795,
},
["Velocità del Lupo Spettrale"] = {
22801,
},
["Respiro Acquatico Superiore"] = {
22807,
175844,
},
["Schegge Stellari"] = {
184876,
},
["Arcanum della Rapidità"] = {
22840,
},
["Arcanum del Focus"] = {
22844,
},
["Arcanum della Protezione"] = {
22846,
},
["Danni Magici sui Non Morti Migliorati 35"] = {
22849,
},
["Danni del Famiglio del Cacciatore Aumentati"] = {
22854,
},
["Danni di Dardo di Fuoco dell'Imp Aumentati"] = {
22855,
},
["Rappresaglia"] = {
52423,
335718,
},
["Cintura dell'Arcimago"] = {
22866,
},
["Guanti di Telavile"] = {
22867,
},
["Guanti Infernali"] = {
22868,
},
["Guanti di Telaluna"] = {
22869,
},
["Mantello della Protezione"] = {
22870,
},
["Annulla Controllo delle Creature del Ladro"] = {
22891,
},
["Tonaca di Telaluna"] = {
22902,
},
["Penetrazione Onyxia"] = {
22906,
},
["Cinturone della Consapevolezza"] = {
22921,
},
["Stivali della Mangusta"] = {
22922,
},
["Bracciali del Volo Rapido"] = {
22923,
},
["Mantello Cromatico"] = {
22926,
},
["Mantello delle Terre Selvagge"] = {
22927,
},
["Mantello Mutevole"] = {
22928,
},
["Sigilla Frammento di Vil Vite"] = {
22949,
},
["Fondi Elementio Incantato"] = {
22967,
},
["Furia di Illidan"] = {
22988,
},
["La Rottura"] = {
22989,
},
["L'Unione"] = {
22990,
},
["Stendardo da Battaglia"] = {
23034,
23035,
23538,
23539,
170479,
170482,
},
["Allarm-Bot Gnomesco"] = {
23096,
},
["Evocazione: Allarm-Bot Gnomesco"] = {
23004,
},
["Carica Potente di Nitronite"] = {
23008,
23080,
},
["Evocazione: Orfano"] = {
23012,
23013,
282839,
283612,
1228497,
1230155,
1230183,
1230185,
},
["Prigione di Cristallo"] = {
23015,
},
["Assorbimento dello Scudo di Mana Migliorato"] = {
23037,
144318,
144319,
},
["Richiamo Anatema"] = {
23041,
},
["Richiamo Benedizione"] = {
23042,
},
["Resistenza al Ritardo di Detonazione Mentale"] = {
23043,
},
["Durata di Urlo Psichico Migliorata"] = {
23044,
},
["Resistenza al Ritardo di Dolore Ustionante"] = {
23046,
},
["Durata di Scatto Aumentata"] = {
23049,
},
["Accensione di Kroshius"] = {
23054,
},
["Fissazione Campana Rituale"] = {
23058,
},
["Fissazione Nodo Rituale"] = {
23061,
},
["Fissazione Candela Rituale"] = {
23062,
},
["Dinamite Densa"] = {
23063,
},
["Lancio Sasso"] = {
23065,
},
["Dinamite Maneggevole II"] = {
23069,
},
["Trasformatore di Verargento"] = {
23071,
},
["Riflettore Girogelido"] = {
23077,
},
["Defibrillatore dei Goblin XL"] = {
23078,
},
["Tecno-Ricostituente Maggiore"] = {
23079,
},
["Riflettore Radiante Antifuoco"] = {
23081,
},
["Riflettore Antiombrico"] = {
23082,
},
["Riflessione del Fuoco"] = {
23097,
},
["Occhio della Divinità"] = {
23101,
},
["Allargamondo"] = {
23126,
23129,
},
["Portale della Morte"] = {
48810,
},
["Riflessione del Gelo"] = {
23131,
},
["Riflesso dell'Ombra"] = {
23132,
172691,
},
["Bomba dei Goblin"] = {
23134,
},
["Palla di Cuoio Pesante"] = {
23135,
23190,
},
["Rilascia J'eevee"] = {
23136,
},
["Equilibrio di Luce e Ombra"] = {
23151,
},
["Evocazione: Maldestriero Xorotiano"] = {
23152,
},
["Riduzione Focus di Tiro Arcano"] = {
23157,
},
["Contaminazione dell'Ombra"] = {
23179,
},
["Rilascia Imp"] = {
23180,
},
["Rhok'delar"] = {
23192,
},
["Piazzamento Scrutatore"] = {
23204,
},
["Esorcizza Spiriti"] = {
23208,
},
["Fiera della Nebbia Rapida"] = {
23219,
},
["Fiera dell'Alba Rapida"] = {
23220,
},
["Fiera Glaciale Rapida"] = {
23221,
},
["Tecnostruzzo Giallo Rapido"] = {
23222,
},
["Tecnostruzzo Bianco Rapido"] = {
23223,
},
["Tecnostruzzo Verde Rapido"] = {
23225,
},
["Palomino Rapido"] = {
23227,
},
["Destriero Bianco Rapido"] = {
23228,
},
["Destriero Bruno Rapido"] = {
23229,
},
["Benedizione"] = {
23236,
222275,
},
["Montone Bruno Rapido"] = {
23238,
},
["Montone Grigio Rapido"] = {
23239,
},
["Montone Bianco Rapido"] = {
23240,
},
["Raptor Blu Rapido"] = {
23241,
},
["Raptor Oliva Rapido"] = {
23242,
},
["Raptor Arancio Rapido"] = {
23243,
},
["Cavallo da Guerra Scheletrico Viola"] = {
23246,
},
["Kodo Bianco Grande"] = {
23247,
},
["Kodo Grigio Grande"] = {
23248,
},
["Kodo Bruno Grande"] = {
23249,
},
["Lupo Bruno Rapido"] = {
23250,
},
["Lupo della Foresta Rapido"] = {
23251,
},
["Lupo Grigio Rapido"] = {
23252,
},
["Redenzione dell'Anima"] = {
23254,
},
["Aura Ardente"] = {
23266,
},
["Potere Effimero"] = {
23271,
},
["Aumento del Giudizio di Sigillo del Crociato"] = {
23300,
144306,
144307,
144308,
144309,
144310,
144311,
},
["Fiera della Tempesta Rapida"] = {
23338,
},
["Trasmogrifica!"] = {
23359,
},
["Bracciali della Barbarie"] = {
23399,
},
["Magia Selvaggia"] = {
53909,
},
["Tartarabbia Albina"] = {
23428,
},
["Tartarabbia Marina"] = {
23429,
},
["Tartarabbia Oliva"] = {
23430,
},
["Tartarabbia dal Guscio Molle"] = {
23431,
},
["Tartarabbia Embricata"] = {
23432,
},
["Trasportatore di Lungavista"] = {
23442,
},
["Trasportatore Gnomesco"] = {
23453,
},
["Berserker"] = {
59621,
},
["Aura di Protezione"] = {
23506,
},
["Fuoco d'Artificio a Spirale Giallo"] = {
23507,
},
["Belva dei Lupi Bianchi"] = {
23509,
},
["Gran Montone da Guerra dei Piccatonante"] = {
23510,
},
["Posizionamento Messaggio"] = {
23514,
},
["Piccola Serpe Rossa"] = {
23530,
},
["Piccola Serpe Verde"] = {
23531,
},
["Razione Arricchita della Forra dei Cantaguerra"] = {
23540,
},
["Razione Ferrea della Forra dei Cantaguerra"] = {
23541,
},
["Razione da Campo della Forra dei Cantaguerra"] = {
23542,
},
["Scaltrezza"] = {
25084,
59202,
},
["Luffa"] = {
23595,
},
["Tiro Disorientante"] = {
191164,
},
["Minaccia Ridotta"] = {
23604,
},
["Vulnerabilità Magica"] = {
23605,
},
["Cintura Pesante dei Mordilegno"] = {
23628,
},
["Stivali Pesanti dei Mordilegno"] = {
23629,
},
["Cinturone dell'Alba"] = {
23632,
},
["Guanti dell'Alba"] = {
23633,
},
["Elmo di Ferroscuro"] = {
23636,
},
["Guanti di Ferroscuro"] = {
23637,
},
["Amnistia Nera"] = {
23638,
},
["Furianera"] = {
23639,
},
["Sabbia della Clessidra"] = {
23645,
},
["Martello d'Ebano"] = {
23650,
265270,
},
["Guardianera"] = {
23652,
},
["Notte Fonda"] = {
23653,
213782,
},
["Cintura della Saggezza dei Mordilegno"] = {
23662,
},
["Coprispalle dei Mordilegno"] = {
23663,
},
["Stivali d'Argento"] = {
23664,
},
["Spallacci d'Argento"] = {
23665,
},
["Tonaca del Nucleo di Fiamme"] = {
23666,
},
["Gambiere del Nucleo di Fiamme"] = {
23667,
},
["Mazzo delle Bestie"] = {
23677,
},
["Mazzo dei Signori della Guerra"] = {
23678,
},
["Mazzo degli Elementali"] = {
23679,
},
["Mazzo dei Portali"] = {
23680,
},
["Eroismo"] = {
23689,
32955,
39200,
},
["Distorsione Fatua"] = {
23701,
},
["Aura del Drago Blu"] = {
23688,
},
["Biscotto Ricostituente d'Alterac"] = {
23692,
},
["Acqua Sorgiva d'Alterac Imbottigliata"] = {
23698,
},
["Cinta Vigorosa dei Mordilegno"] = {
23703,
},
["Guanti Attaccabrighe dei Mordilegno"] = {
23704,
},
["Stivali dell'Alba"] = {
23705,
},
["Coprispalle d'Oro dell'Alba"] = {
23706,
},
["Cintura Lavica"] = {
23707,
},
["Guanti Lunghi Cromatici"] = {
23708,
},
["Cintura del Segugio del Nucleo"] = {
23709,
},
["Cintura Fusa"] = {
23710,
},
["Furia Indomabile"] = {
23719,
},
["Benedizione del Libro Nero"] = {
23720,
},
["Infusione Arcana"] = {
23721,
51987,
},
["Rapidità Mentale"] = {
23723,
},
["Runa della Metamorfosi"] = {
23724,
},
["Totem Venefico"] = {
23726,
},
["Luce Accecante"] = {
23733,
},
["Allineamento con la Natura"] = {
23734,
},
["Scudo della Conservazione"] = {
23780,
},
["Antiveleno Estremo"] = {
23786,
23787,
},
["Versatilità d'Argento"] = {
23801,
},
["Versatilità Vigorosa"] = {
23803,
53764,
104393,
},
["Intelletto Vigoroso"] = {
23804,
60344,
96262,
},
["Pincopallina"] = {
23811,
},
["Cova Uovo"] = {
23851,
},
["Tempo di Recupero Pincopallina"] = {
23853,
},
["Sete di Sangue"] = {
183846,
},
["Sigillo dell'Alba"] = {
23930,
},
["Lancio Fuoco Liquido"] = {
260728,
},
["Potere Antico"] = {
35733,
},
["Item - Minor Run Speed"] = {
23990,
},
["Assorbimento Danni"] = {
23991,
25746,
25747,
25750,
},
["Bottino della Raccolta"] = {
24006,
},
["Veste della Vite del Sangue"] = {
24091,
},
["Gambiere della Vite del Sangue"] = {
24092,
},
["Stivali della Vite del Sangue"] = {
24093,
},
["Giaco di Pelle di Pipistrello Primordiale"] = {
24121,
},
["Guanti di Pelle di Pipistrello Primordiale"] = {
24122,
},
["Bracciali di Pelle di Pipistrello Primordiale"] = {
24123,
},
["Pettorale Corazzato della Tigre del Sangue"] = {
24124,
},
["Spallacci della Tigre del Sangue"] = {
24125,
},
["Pettorale Corazzato dell'Anima del Sangue"] = {
24136,
},
["Spallacci dell'Anima del Sangue"] = {
24137,
},
["Guanti Lunghi dell'Anima del Sangue"] = {
24138,
},
["Pettorale Corazzato dell'Animanera"] = {
24139,
},
["Gambiere dell'Animanera"] = {
24140,
},
["Spallacci dell'Animanera"] = {
24141,
},
["Presenza del Vigore"] = {
24149,
},
["Sigillo del Sincretista"] = {
24160,
},
["Abbraccio della Morte"] = {
24161,
334728,
},
["Richiamo del Falcone"] = {
24162,
},
["Abbraccio Vigilante di Vodouisant"] = {
24163,
},
["Presenza Visiva"] = {
24164,
},
["Aura Profetica"] = {
24167,
},
["Carezza dell'Animista"] = {
24168,
},
["Martello della Giustizia Migliorato"] = {
24188,
},
["Parola del Potere Migliorata: Scudo"] = {
24191,
},
["Tributo di Uther"] = {
24194,
},
["Tributo a Grommash"] = {
24195,
},
["Danni Magici sui Non Morti Migliorati 48"] = {
24197,
},
["Runa dell'Alba"] = {
24198,
},
["Decapitazione"] = {
25669,
},
["Raptor Razzashi"] = {
24242,
},
["Unisci Teste"] = {
24245,
},
["Taglio Zuliano"] = {
24251,
},
["Tigre Zuliana"] = {
24252,
},
["Sibilo della Serpe"] = {
24254,
},
["Colpo Devastante di Jeklik"] = {
24257,
},
["Spegnimento"] = {
24264,
68283,
},
["Potenziamento Mentale di Mar'li"] = {
24268,
},
["Punctured Voodoo Doll DRU DND"] = {
24279,
},
["Punctured Voodoo Doll HUN DND"] = {
24280,
},
["Punctured Voodoo Doll ROG DND"] = {
24281,
},
["Punctured Voodoo Doll MAG DND"] = {
24282,
},
["Punctured Voodoo Doll PRT DND"] = {
24284,
},
["Punctured Voodoo Doll PAL DND"] = {
24285,
},
["Punctured Voodoo Doll SHM DND"] = {
24288,
},
["Punctured Voodoo Doll WAR DND"] = {
24289,
},
["Punctured Voodoo Doll WLK DND"] = {
24290,
},
["Uccisione dei Draghi 48"] = {
24291,
},
["Uccisione dei Draghi 117"] = {
24292,
},
["+14 Competenza in Pesca"] = {
24301,
174481,
},
["Lenza d'Eternio"] = {
24302,
},
["Ombra"] = {
246105,
},
["Ghigliottina"] = {
1291728,
},
["Aspirazione del Sangue"] = {
264108,
273516,
},
["Pagle's Point Cast - Create Mudskunk Lure"] = {
24325,
},
["Sangue Corrotto"] = {
253927,
},
["Mojo"] = {
24346,
43918,
},
["Maestro Pescatore"] = {
24347,
},
["Resistenza alla Paura 4"] = {
24351,
},
["Furia del Gigantosauro"] = {
24352,
},
["Istinto Primordiale"] = {
50708,
273987,
},
["Benedizione delle Perle della Preghiera"] = {
24354,
},
["Occhiali della Vite del Sangue"] = {
24356,
},
["Lente della Vite del Sangue"] = {
24357,
},
["Sonno Senza Sogni Superiore"] = {
24360,
},
["Elisir Vigoroso del Sangue di Troll"] = {
24361,
24368,
},
["Sangue Magico"] = {
24363,
},
["Libertà d'Azione Vivente"] = {
24364,
},
["Elisir del Sangue Magico"] = {
24365,
},
["Pozione Superiore del Sonno Senza Sogni"] = {
24366,
},
["Pozione dell'Azione Continua"] = {
24367,
},
["Spirito di Zanza"] = {
24382,
},
["Rapidità di Zanza"] = {
24383,
},
["Essenza di Mango"] = {
24384,
},
["Danni al Cervello"] = {
24388,
35409,
308776,
},
["Fuoco del Caos"] = {
24389,
},
["Scossa Gelata"] = {
24392,
},
["Stivali di Ferroscuro"] = {
24399,
},
["Razione da Campo del Bacino d'Arathi"] = {
24409,
},
["Razione Ferrea del Bacino d'Arathi"] = {
24410,
},
["Razione Arricchita del Bacino d'Arathi"] = {
24411,
},
["Bagliore di Zanza"] = {
24417,
},
["Stufato Denso di Crocolisco"] = {
24418,
},
["Sigillo della Serenità degli Zandalari"] = {
24420,
},
["Sigillo del Mojo degli Zandalari"] = {
24421,
},
["Sigillo del Vigore degli Zandalari"] = {
24422,
},
["Tonico del Diamante"] = {
24427,
},
["Azzoppamento Migliorato"] = {
24428,
},
["Controincantesimo Migliorato"] = {
24429,
},
["Pioggia di Fuoco e Fuoco Infernale Migliorati"] = {
24430,
},
["Morte Apparente Migliorata"] = {
24432,
},
["Calcio Migliorato"] = {
24434,
},
["Scaltrezza Luminosa"] = {
24498,
},
["Scudo Energizzato"] = {
24499,
},
["Rifocus"] = {
24531,
},
["Scarica di Energia"] = {
24532,
},
["Tocco Curativo Svelto"] = {
24542,
},
["Distruzione Massiccia"] = {
24543,
},
["Potenza Arcana"] = {
24544,
},
["Guarigione Rapida"] = {
24546,
},
["Armatura Fragile"] = {
24574,
},
["Ipnosi"] = {
313532,
},
["Mulinello Rotto di Pagle"] = {
24610,
},
["Potenza Instabile"] = {
24658,
67736,
67744,
},
["Forza Irrequieta"] = {
24661,
},
["Fosky"] = {
24696,
},
["Pettorale Corazzato di Scaglie di Sogno"] = {
24703,
},
["Lancio Bomba Puzzolente"] = {
24706,
},
["Costume da Pirata"] = {
24717,
},
["Costume da Ninja"] = {
24718,
},
["Costume da Gnomo Contaminato"] = {
24719,
},
["Dolcetto"] = {
44436,
354058,
},
["Costume Casuale"] = {
24720,
},
["Costume da Scheletro"] = {
24724,
},
["Nomina Agente di Nozdormu"] = {
24726,
},
["Costume da Pipistrello"] = {
24733,
},
["Costume da Fantasma"] = {
24737,
},
["Costume da Fuoco Fatuo"] = {
24741,
},
["Travestimento da Cultista del Crepuscolo"] = {
1242307,
},
["Disegna Antichi Glifi"] = {
24815,
95168,
},
["Pietragrossa Sacra"] = {
24833,
},
["Bracciali Sputafuoco"] = {
24846,
},
["Guanti Lunghi Sputafuoco"] = {
24847,
},
["Pettorale Corazzato Sputafuoco"] = {
24848,
},
["Bracciali dell'Inseguitore delle Sabbie"] = {
24849,
},
["Guanti Lunghi dell'Inseguitore delle Sabbie"] = {
24850,
},
["Pettorale Corazzato dell'Inseguitore delle Sabbie"] = {
24851,
},
["Totem del Flusso di Mana"] = {
24854,
},
["Globo Consacrato"] = {
24865,
},
["Creazione Insegna del Richiamo: Fuoco"] = {
24874,
},
["Suggello Terrigeno"] = {
24884,
},
["Creazione Insegna del Richiamo: Aria"] = {
24885,
},
["Creazione Insegna del Richiamo: Terra"] = {
24887,
},
["Creazione Insegna del Richiamo: Acqua"] = {
24888,
},
["Creazione Tavoletta del Richiamo: Fuoco"] = {
24889,
},
["Creazione Tavoletta del Richiamo: Aria"] = {
24890,
},
["Creazione Tavoletta del Richiamo: Terra"] = {
24891,
},
["Creazione Tavoletta del Richiamo: Acqua"] = {
24892,
},
["Creazione Scettro del Richiamo: Fuoco"] = {
24895,
},
["Creazione Scettro del Richiamo: Aria"] = {
24896,
},
["Creazione Scettro del Richiamo: Terra"] = {
24897,
},
["Creazione Scettro del Richiamo: Acqua"] = {
24898,
},
["Gambiere Stigie Runiche"] = {
24901,
},
["Cintura Stigia Runica"] = {
24902,
},
["Stivali Stigi Runici"] = {
24903,
},
["Guanti della Runa Oscura"] = {
24912,
},
["Elmo della Runa Oscura"] = {
24913,
},
["Pettorale Corazzato della Runa Oscura"] = {
24914,
},
["Caramella della Veglia delle Ombre"] = {
24930,
},
["Giubba di Draghetto Nero"] = {
24940,
},
["Pulisci Bomba Puzzolente"] = {
24973,
96030,
97187,
100052,
},
["Quatty"] = {
24988,
},
["Cacciatore di Elementali"] = {
74211,
},
["Detonazione Acida"] = {
24993,
},
["Guarigione delle Ere"] = {
24998,
},
["Totem dello Spirito"] = {
79614,
},
["Foski"] = {
25018,
},
["Piazzamento Mina"] = {
66165,
},
["Lanciafiamme"] = {
65308,
76420,
78141,
273279,
417740,
472625,
},
["Rum Chiaro di Rumsey"] = {
25037,
},
["Minaccia"] = {
25072,
},
["Olio Magico Minore"] = {
25117,
25124,
},
["Olio di Mana Minore"] = {
25118,
25125,
},
["Olio Magico Inferiore"] = {
25119,
25126,
},
["Olio di Mana Inferiore"] = {
25120,
25127,
},
["Olio Magico"] = {
25121,
25128,
},
["Olio Magico Brillante"] = {
25122,
25129,
},
["Olio di Mana Brillante"] = {
25123,
25130,
},
["Trasmutazione: Fuoco Elementale"] = {
25146,
},
["Melmina Disgustosa"] = {
25162,
},
["Amuleto della Luna"] = {
25207,
25339,
},
["Collana d'Oro Pesante della Battaglia"] = {
25211,
25320,
},
["Anello con Pietraluna Malvagia"] = {
25323,
},
["Fuoco d'Artificio"] = {
25465,
},
["Pendente dello Scudo d'Agata"] = {
25606,
25610,
},
["Pendente di Giada della Detonazione"] = {
25607,
25618,
},
["Pendente con Citrino della Guarigione Dorata"] = {
25608,
25622,
},
["Paranocche di Ferro Pesante"] = {
25612,
},
["Pendente con Rosa d'Argento"] = {
25614,
},
["Anello con Citrino Fiammeggiante"] = {
25617,
},
["Anello Occhio di Giada"] = {
25619,
},
["Braciole Caustiche alla Dirge"] = {
25659,
},
["Narain!"] = {
25688,
},
["Cibo per la Mente"] = {
25690,
25691,
25692,
25693,
42309,
},
["Pescesalvia Affumicato"] = {
25704,
},
["Rilega Draconico per Negati"] = {
25719,
},
["Piazzamento Bottino"] = {
25720,
},
["Nutrimento"] = {
96087,
123803,
255363,
280093,
359936,
367764,
377990,
},
["Rum Scuro di Rumsey"] = {
25722,
},
["Energia Primordiale"] = {
1225835,
},
["Disgiunzione Mistica"] = {
25767,
},
["Piazzamento Boa d'Arcanite"] = {
25783,
},
["Torcia dell'Evocazione: Demone"] = {
25793,
},
["Rum di Rumsey Etichetta Nera"] = {
25804,
},
["Dissoluzione"] = {
335910,
441153,
},
["Petardi"] = {
25822,
},
["Riflettore"] = {
25823,
467730,
},
["Piccolo Squalo"] = {
25849,
},
["Testa Leggera"] = {
25851,
},
["Boccale Festivo Vuoto"] = {
25853,
},
["Insetto da Guerra Qiraji Nero"] = {
26656,
},
["Assalto Terrestre"] = {
25891,
},
["Grazia della Terra"] = {
25892,
},
["Danni dell'Arma"] = {
25901,
26596,
26598,
33488,
40723,
},
["Detonazione Magica"] = {
25906,
},
["Insetto da Guerra Qiraji Blu"] = {
25953,
},
["Pescesalvia all'Isolana"] = {
25954,
},
["Pasticcio Agrodolce di Graccu"] = {
25990,
},
["Vischio"] = {
26004,
},
["Brindisi"] = {
26008,
1251943,
},
["Yeti Meccanico Pacifico"] = {
26010,
26011,
},
["Rivendicazione"] = {
441092,
441093,
},
["In Cerca di Giustizia"] = {
441564,
441565,
441566,
},
["Bacche di Sbocciavento"] = {
26030,
},
["Pupazzo di Neve Piccino"] = {
26045,
},
["Insetto da Guerra Qiraji Rosso"] = {
26054,
},
["Insetto da Guerra Qiraji Giallo"] = {
26055,
},
["Insetto da Guerra Qiraji Verde"] = {
26056,
},
["Difensore dei Mordilegno"] = {
26066,
},
["Evocazione: Greench Meccanico"] = {
26067,
},
["Allegria Festiva"] = {
26074,
},
["Borsa dell'Anima"] = {
26085,
},
["Sacca di Telavile"] = {
26086,
},
["Sacca di Telavile del Nucleo"] = {
26087,
},
["Barlume della Follia"] = {
26108,
},
["Reputazione con Roccavento"] = {
420226,
},
["Reputazione con Orgrimmar"] = {
420225,
},
["Consapevolezza d'Ossidiana"] = {
26166,
},
["Aculei Chitinosi"] = {
26168,
},
["Involtini"] = {
26263,
},
["Creazione Pietra di Elune"] = {
26265,
},
["Potenza del Fuoco Superiore"] = {
26276,
},
["Elisir della Potenza del Fuoco Superiore"] = {
26277,
},
["Guanti del Manto Tempestoso"] = {
26279,
},
["Razzo Piccolo Rosso"] = {
26286,
26418,
},
["Razzo Piccolo Blu"] = {
26291,
26416,
},
["Razzo Piccolo Verde"] = {
26292,
26417,
},
["Razzo Piccolo Viola"] = {
26293,
},
["Razzo Piccolo Bianco"] = {
26294,
},
["Razzo Piccolo Giallo"] = {
26295,
},
["Mortaio per Fuochi d'Artificio"] = {
26298,
26442,
129586,
},
["Mortaio per Fasci Pirotecnici"] = {
26299,
26443,
},
["Fascio di Fuochi d'Artificio Blu"] = {
26304,
},
["Fascio di Fuochi d'Artificio Verde"] = {
26325,
},
["Fascio di Fuochi d'Artificio Viola"] = {
26326,
},
["Fascio di Fuochi d'Artificio Rosso"] = {
26327,
},
["Fascio di Fuochi d'Artificio Bianco"] = {
26328,
},
["Fascio di Fuochi d'Artificio Giallo"] = {
26329,
},
["Razzo Blu Grande"] = {
26333,
26420,
},
["Razzo Verde Grande"] = {
26334,
26421,
},
["Razzo Viola Grande"] = {
26335,
},
["Razzo Rosso Grande"] = {
26336,
26422,
},
["Razzo Bianco Grande"] = {
26337,
},
["Razzo Giallo Grande"] = {
26338,
},
["Invito alla Celebrazione della Luna"] = {
26373,
},
["La Candela di Elune"] = {
26374,
},
["Alcol del Bagliore Lunare"] = {
26389,
},
["Evocazione: Tentacolo Dominato"] = {
26391,
463301,
},
["Benedizione di Elune"] = {
247066,
},
["Manto Arcano"] = {
26400,
},
["Vestito della Celebrazione"] = {
26403,
},
["Completo della Celebrazione"] = {
26407,
},
["Spruzzo Acido"] = {
397455,
},
["Fascio di Razzi Blu"] = {
26423,
},
["Fascio di Razzi Verdi"] = {
26424,
},
["Fascio di Razzi Rossi"] = {
26425,
},
["Fascio di Razzi Blu Grandi"] = {
26426,
},
["Fascio di Razzi Verdi Grandi"] = {
26427,
},
["Fascio di Razzi Rossi Grandi"] = {
26428,
},
["Scudo Mercuriale"] = {
26463,
},
["Scudo Persistente"] = {
26467,
},
["Distintivo della Guardia dello Sciame"] = {
26480,
},
["Fascio di Fuochi d'Artificio Blu Grande"] = {
26488,
},
["Fascio di Fuochi d'Artificio Verde Grande"] = {
26490,
},
["Fascio di Fuochi d'Artificio Viola Grande"] = {
26516,
},
["Fascio di Fuochi d'Artificio Rosso Grande"] = {
26517,
},
["Fascio di Fuochi d'Artificio Bianco Grande"] = {
26518,
},
["Fascio di Fuochi d'Artificio Giallo Grande"] = {
26519,
},
["Razzo Lunare Fortunato"] = {
26521,
},
["Renna Invernale"] = {
26529,
},
["Aiutante di Babbo Inverno"] = {
26533,
},
["Piccola Aiutante di Babbo Inverno"] = {
26541,
},
["Gufo di Giada"] = {
26551,
120501,
131897,
},
["Evocazione: Portale di Arete"] = {
26560,
},
["Pendente d'Acquamarina del Guerriero"] = {
26562,
},
["Lepre Dorata"] = {
26571,
},
["Pantera di Perla Nera"] = {
26576,
},
["Furtività 3"] = {
26578,
},
["Granchio di Verargento"] = {
26581,
},
["Cinghiale di Verargento"] = {
26593,
},
["Serpe di Rubino"] = {
26599,
},
["Gufo di Smeraldo"] = {
26600,
},
["Corona di Sangue"] = {
26605,
26920,
},
["Granchio di Diamante Nero"] = {
26609,
},
["Scorpide Ferroscuro"] = {
26614,
},
["Cura dei Veleni"] = {
26677,
},
["Creazione Caramella Cuoricino"] = {
26678,
},
["Acqua di Colonia"] = {
26681,
},
["Profumo"] = {
26682,
},
["Rotolo di Telafatua Infusa"] = {
26747,
},
["Sacca di Telafatua Infusa"] = {
26749,
},
["Rotolo di Telanima"] = {
26750,
},
["Telaluna Primordiale"] = {
26751,
},
["Cintura di Fuocoincanto"] = {
26752,
},
["Guanti di Fuocoincanto"] = {
26753,
},
["Tonaca di Fuocoincanto"] = {
26754,
},
["Sacca di Fuocoincanto"] = {
26755,
},
["Spallacci di Stoffa dell'Ombra Congelati"] = {
26756,
},
["Stivali di Stoffa dell'Ombra Congelati"] = {
26757,
},
["Tonaca di Stoffa dell'Ombra Congelata"] = {
26758,
},
["Sacca d'Ombra d'Ebano"] = {
26759,
},
["Cintura di Telaluna Primordiale"] = {
26760,
},
["Spallacci di Telaluna Primordiali"] = {
26761,
},
["Tonaca di Telaluna Primordiale"] = {
26762,
},
["Sacca di Telaluna Primordiale"] = {
26763,
},
["Tonaca di Telafatua"] = {
26773,
},
["Giubba di Telafatua"] = {
26774,
},
["Pantaloni di Telafatua Infusi"] = {
26775,
},
["Stivali di Telafatua Infusi"] = {
26776,
},
["Tonaca di Telafatua Infusa"] = {
26777,
},
["Giubba di Telafatua Infusa"] = {
26778,
},
["Guanti di Telanima"] = {
26779,
},
["Spallacci di Telanima"] = {
26780,
},
["Veste di Telanima"] = {
26781,
},
["Bracciali di Tramarcana"] = {
26782,
},
["Stivali di Tramarcana"] = {
26783,
},
["Tonaca di Tramarcana"] = {
26784,
},
["Frammento della Stella Caduta"] = {
26789,
},
["Tovaglia da Pic Nic"] = {
26846,
},
["Statuetta - Lepre d'Oro"] = {
26873,
},
["Statuetta - Pantera di Perla Nera"] = {
26875,
},
["Corona con Rubino della Rigenerazione"] = {
26878,
},
["Statuetta - Granchio di Verargento"] = {
26881,
},
["Statuetta - Cinghiale di Verargento"] = {
26882,
},
["Anello di Acquamarina"] = {
26887,
},
["Vera Tempestata di Gemme"] = {
26896,
},
["Collana con Opale dell'Impatto"] = {
26897,
},
["Cuore Infranto"] = {
71909,
},
["Dona Braccialetto dell'Amicizia"] = {
26899,
},
["Statuetta - Serpente di Rubino"] = {
26900,
},
["Corona con Smeraldo della Distruzione"] = {
26906,
},
["Statuetta - Gufo di Smeraldo"] = {
26909,
},
["Anello delle Ombre Amare"] = {
26910,
},
["Statuetta - Granchio di Diamante Nero"] = {
26912,
},
["Statuetta - Scorpide di Ferroscuro"] = {
26914,
},
["Collana della Torre di Diamante"] = {
26915,
},
["Pendente con Spada d'Arcanite"] = {
26918,
},
["Benda di Telafatua"] = {
27032,
},
["Benda Pesante di Telafatua"] = {
27033,
},
["Furtività +8"] = {
27037,
},
["Salute del Famiglio +3%"] = {
27038,
},
["Critici del Famiglio +2%"] = {
27043,
},
["Frammento Sinistro dell'Amuleto di Sire Valthalak"] = {
27146,
},
["Evocazione: Mor Zoccolo Grigio DND"] = {
27184,
},
["Evocazione: Isalien DND"] = {
27190,
},
["Evocazione: Jarien e Sothos DND"] = {
27191,
},
["Evocazione: Kormok DND"] = {
27201,
},
["Evocazione: Sire Valthalak DND"] = {
27202,
},
["Evocazione: Varie DND"] = {
27203,
},
["Danni del Famiglio +3%"] = {
27206,
},
["Armatura del Famiglio +10%"] = {
27225,
},
["Gurky"] = {
27241,
},
["Instilla Spirito di Sire Valthalak DND"] = {
27360,
},
["Distillatore Ectoplasmatico"] = {
27433,
},
["Evocazione: Thelrin DND"] = {
27517,
},
["Riduzione Danni Magici"] = {
27518,
},
["Attivazione del Risucchio di Mana"] = {
27522,
},
["Armatura d'Ossidiana"] = {
27539,
},
["Attivazione del Silenzio"] = {
27561,
},
["Stupìdo"] = {
27570,
},
["Cascata di Rose"] = {
27571,
},
["Innamorato"] = {
374906,
},
["Cintura d'Ossidiana Pesante"] = {
27585,
},
["Scudo d'Ossidiana Scheggiata"] = {
27586,
},
["Pettorale Corazzato d'Ossidiana Spessa"] = {
27587,
},
["Cintura d'Ossidiana Leggera"] = {
27588,
},
["Guanti Neri del Distruttore"] = {
27589,
},
["Tunica di Maglia d'Ossidiana"] = {
27590,
},
["Rivelatore di Fantasmi Extradimensionale"] = {
27616,
},
["Blocco di Ghiaccio"] = {
361059,
397291,
397292,
397293,
},
["Elisir della Resistenza"] = {
27652,
},
["Elisir della Schivata"] = {
27653,
},
["Borsa di Telamagica Incantata"] = {
27658,
},
["Sacca di Telarunica Incantata"] = {
27659,
},
["Sacca Grande da Incantatore"] = {
27660,
},
["Pazzo d'Amore"] = {
27661,
},
["Lancio Freccia di Cupido"] = {
27662,
},
["Regalo d'Amicizia di Roccavento"] = {
27664,
},
["Regalo d'Amicizia di Forgiardente"] = {
27665,
},
["Regalo d'Amicizia di Darnassus"] = {
27666,
},
["Creazione Collezione di Doni dell'Alleanza"] = {
27667,
},
["Creazione Collezione di Doni dell'Orda"] = {
27668,
},
["Regalo d'Amicizia di Orgrimmar"] = {
27669,
},
["Regalo d'Amicizia di Picco del Tuono"] = {
27670,
},
["Regalo d'Amicizia di Sepulcra"] = {
27671,
},
["Infusione Cromatica"] = {
27675,
},
["Creazione Sacco di Pane Artigianale di Roccavento"] = {
27700,
},
["Creazione Mucchio di Biglietti di Roccavento"] = {
27701,
},
["Creazione Raccolta di Patti di Roccavento"] = {
27702,
},
["Creazione Risma di Biglietti di Forgiardente"] = {
27703,
},
["Creazione Raccolta di Patti di Forgiardente"] = {
27704,
},
["Creazione Cassa di Birra Artigianale di Forgiardente"] = {
27706,
},
["Creazione Scatola di Artigianato in Legno di Darnassus"] = {
27708,
},
["Creazione Pila di Biglietti di Darnassus"] = {
27709,
},
["Creazione Raccolta di Patti di Darnassus"] = {
27710,
},
["Creazione Pacco di Biglietti di Orgrimmar"] = {
27711,
},
["Creazione Scatola di Dolci Freschi di Orgrimmar"] = {
27712,
},
["Creazione Raccolta di Patti di Orgrimmar"] = {
27713,
},
["Creazione Cesto di Fiori di Picco del Tuono"] = {
27714,
},
["Creazione Sacca di Biglietti di Picco del Tuono"] = {
27715,
},
["Creazione Raccolta di Patti di Picco del Tuono"] = {
27716,
},
["Creazione Libro dei Poemi Romantici di Sepulcra"] = {
27717,
},
["Creazione Faldone di Biglietti di Sepulcra"] = {
27718,
},
["Creazione Raccolta di Patti di Sepulcra"] = {
27719,
},
["Sacca per Erbe Cenariana"] = {
27724,
},
["Sacco Cenariano"] = {
27725,
},
["Frammento Destro dell'Amuleto di Sire Valthalak"] = {
27738,
},
["Frammento Superiore dell'Amuleto di Sire Valthalak"] = {
27739,
},
["Detonazione del Mana"] = {
92601,
},
["Gambiere Titaniche"] = {
27829,
},
["Persuasore"] = {
27830,
},
["Lama Saggia"] = {
27832,
},
["Runa Oscura"] = {
27869,
},
["Forza Muscolare"] = {
27899,
},
["Schivata Superiore"] = {
27906,
47051,
47766,
},
["Verga Correttiva"] = {
27907,
56033,
},
["Guarigione Pregevole"] = {
27911,
},
["Versatilità Ottima"] = {
27913,
33991,
},
["Fermezza"] = {
27914,
27950,
67699,
67753,
},
["Ottieni Emblema"] = {
27922,
},
["Destrezza"] = {
27951,
},
["Salute Eccezionale"] = {
27957,
},
["Mana Eccezionale"] = {
27958,
},
["Attributi Eccezionali"] = {
27960,
},
["Difesa Maggiore"] = {
27961,
28502,
},
["Aggressione Maggiore"] = {
27967,
},
["Efficacia"] = {
27972,
},
["Potenza Magica Maggiore"] = {
27975,
33997,
},
["Agilità Maggiore"] = {
27977,
44529,
54494,
60663,
74213,
},
["Fuoco Solare"] = {
27981,
},
["Freddanima"] = {
27982,
},
["Mangusta"] = {
27984,
},
["Vampamagica"] = {
28003,
},
["Maestro di Guerra"] = {
28004,
},
["Olio di Mana Pregevole"] = {
28013,
28016,
},
["Olio Magico Pregevole"] = {
28017,
28019,
},
["Polvere Arcana"] = {
28021,
},
["Frammento Prismatico Grande"] = {
28022,
},
["Velocità Fulminea"] = {
60346,
},
["Creazione Aria Primordiale"] = {
28100,
},
["Creazione Terra Primordiale"] = {
28101,
},
["Creazione Fuoco Primordiale"] = {
28102,
},
["Creazione Acqua Primordiale"] = {
28103,
},
["Creazione Ombra Primordiale"] = {
28104,
},
["Creazione Mana Primordiale"] = {
28105,
},
["Creazione Vita Primordiale"] = {
28106,
},
["Lampo"] = {
333976,
452222,
},
["Picco Energetico"] = {
29271,
29308,
},
["Potenza del Guardiano"] = {
28142,
28143,
28144,
28145,
},
["Portale: Karazhan"] = {
28148,
},
["Guardia Selvaggia"] = {
28161,
},
["Guardia di Ghiaccio"] = {
28163,
},
["Guardia d'Ombra"] = {
28165,
},
["Ascesa"] = {
28200,
458573,
463095,
},
["Guanti Glaciali"] = {
28205,
},
["Veste Glaciale"] = {
28207,
},
["Mantello Glaciale"] = {
28208,
},
["Polsiere Glaciali"] = {
28209,
},
["Abbraccio di Gaea"] = {
28210,
},
["Giubba Polare"] = {
28219,
},
["Guanti Polari"] = {
28220,
},
["Bracciali Polari"] = {
28221,
},
["Pettorale Corazzato di Scaglie Ghiacciate"] = {
28222,
},
["Guanti Lunghi di Scaglie Ghiacciate"] = {
28223,
},
["Bracciali di Scaglie Ghiacciate"] = {
28224,
},
["Evocazione: Aquantion"] = {
28226,
},
["Pettorale Corazzato della Rovina dei Ghiacci"] = {
28242,
},
["Guanti Lunghi della Rovina dei Ghiacci"] = {
28243,
},
["Bracciali della Rovina dei Ghiacci"] = {
28244,
},
["Colloca Cristallo Infuso"] = {
28247,
},
["Sformato di Ragno Croccante"] = {
28267,
},
["Cardosangue"] = {
28273,
},
["Brandicenere"] = {
28282,
265170,
},
["Corpo di Atiesh"] = {
28324,
},
["Telecomando Carro Giocattolo"] = {
28327,
45440,
},
["Aspirazione Dimensionale"] = {
28347,
},
["Esorcizza Atiesh"] = {
28354,
},
["Brucia Resti Mummificati di Troll"] = {
28451,
},
["Detonazione Oscura"] = {
215444,
},
["Pettorale Corazzato di Ferrofoglia"] = {
28461,
},
["Guanti di Ferrofoglia"] = {
28462,
},
["Cintura di Ferrofoglia"] = {
28463,
},
["Elmo della Foresta di Rovi"] = {
28472,
},
["Stivali della Foresta di Rovi"] = {
28473,
},
["Cintura della Foresta di Rovi"] = {
28474,
},
["Veste Silvana"] = {
28480,
},
["Corona Silvana"] = {
28481,
},
["Spallacci Silvani"] = {
28482,
},
["Fiasca del Malflagello"] = {
28486,
},
["Terky"] = {
28487,
},
["Infusione del Malflagello"] = {
28488,
},
["Mimetizzazione"] = {
28489,
},
["Forza Maggiore"] = {
28490,
33995,
96261,
},
["Potere del Freddo Maggiore"] = {
28493,
},
["Pozione della Forza Folle"] = {
28494,
28550,
},
["Vista Acuta"] = {
28496,
},
["Agilità Vigorosa"] = {
28497,
95471,
},
["Potenza del Fuoco Maggiore"] = {
28501,
},
["Potere dell'Ombra Maggiore"] = {
28503,
},
["Sonno Senza Sogni Maggiore"] = {
28504,
},
["Poley"] = {
28505,
},
["Pozione degli Eroi"] = {
28506,
},
["Distruzione"] = {
28508,
347129,
433080,
1270421,
1289909,
},
["Potenziamento"] = {
134870,
180733,
180734,
180735,
180736,
190668,
247249,
247251,
278427,
293779,
293780,
361234,
361235,
404501,
404504,
},
["Scudo di Ferro"] = {
28515,
},
["Torrente del Pozzo Solare"] = {
28516,
},
["Tonico della Fortificazione"] = {
28518,
},
["Tonico della Versatilità Vigorosa"] = {
28519,
},
["Tonico dell'Assalto Implacabile"] = {
28520,
},
["Tonico della Luce Accecante"] = {
28521,
},
["Vil Bocciolo"] = {
28527,
},
["Aumento Danni di Tiro Multiplo"] = {
28539,
},
["Tonico della Pura Morte"] = {
28540,
},
["Elisir della Mimetizzazione"] = {
28543,
},
["Pozione della Circospezione"] = {
28546,
},
["Dissimulazione"] = {
28548,
},
["Elisir del Potere del Freddo Maggiore"] = {
28549,
},
["Elisir della Vista Acuta"] = {
28552,
},
["Elisir dell'Agilità Maggiore"] = {
28553,
},
["Pozione della Dissimulazione"] = {
28554,
79528,
},
["Pozione Eccellente di Mana"] = {
28555,
},
["Elisir della Potenza del Fuoco Maggiore"] = {
28556,
},
["Elisir della Difesa Maggiore"] = {
28557,
},
["Elisir del Potere dell'Ombra Maggiore"] = {
28558,
},
["Pozione Maggiore del Sonno Senza Sogni"] = {
28562,
},
["Pozione Eroica"] = {
28563,
},
["Pozione della Celerità"] = {
28564,
},
["Pozione della Distruzione"] = {
28565,
},
["Trasmutazione: Aria Primordiale in Fuoco"] = {
28566,
},
["Trasmutazione: Terra Primordiale in Acqua"] = {
28567,
},
["Trasmutazione: Fuoco Primordiale in Terra"] = {
28568,
},
["Trasmutazione: Acqua Primordiale in Aria"] = {
28569,
},
["Elisir del Sangue Magico Maggiore"] = {
28570,
},
["Pozione Maggiore della Difesa dal Fuoco"] = {
28571,
},
["Pozione Maggiore della Difesa dal Gelo"] = {
28572,
},
["Pozione Maggiore della Difesa dalla Natura"] = {
28573,
},
["Pozione Maggiore della Difesa dall'Arcano"] = {
28575,
},
["Pozione Maggiore della Difesa dall'Ombra"] = {
28576,
},
["Pozione Maggiore della Difesa dal Sacro"] = {
28577,
},
["Elisir del Potenziamento"] = {
28578,
},
["Pozione dello Scudo di Ferro"] = {
28579,
},
["Cura Sopravvissuto Draenei"] = {
28624,
},
["Spargimento Reagente"] = {
28700,
},
["Corolla Infernale"] = {
28714,
},
["Seme dell'Incubo"] = {
28726,
},
["Rapidino"] = {
28738,
},
["Ser Pancetta"] = {
28739,
},
["Baffo il Ratto"] = {
28740,
},
["Missione - Prepara Assegnamenti Militari"] = {
28745,
},
["Infusione di Mana"] = {
28760,
227414,
},
["Giudizio della Luce"] = {
247427,
},
["Amuleto dell'Omicida"] = {
28777,
},
["Riflesso di Loatheb"] = {
28778,
},
["Essenza di Zaffirion"] = {
28779,
},
["Occhio del Morto"] = {
28780,
},
["Parola del Disgelo"] = {
28800,
},
["Lancio Combustibile sul Falò"] = {
28806,
},
["Marchio"] = {
192411,
},
["Occhio della Diminuzione"] = {
28862,
},
["Consunzione"] = {
214837,
},
["Undead Slayer 60"] = {
28870,
},
["Spirito dell'Estate"] = {
28871,
},
["Increase Spell Dam Undead 26"] = {
28876,
},
["Arma Consacrata"] = {
28891,
37360,
},
["Olio Magico Benedetto"] = {
28898,
},
["Granato Sanguigno Brillante"] = {
28903,
},
["Granato Sanguigno Ardito"] = {
28905,
},
["Spessartina Luminosa Incisa"] = {
28910,
},
["Spessartina Luminosa Sprezzante"] = {
28912,
},
["Draenite d'Ombra Scintillante"] = {
28914,
},
["Spessartina Luminosa Possente"] = {
28915,
},
["Olivina Scura Radiosa"] = {
28916,
},
["Olivina Scura Scheggiata"] = {
28917,
},
["Olivina Scura Regale"] = {
28918,
},
["Draenite d'Ombra Eterna"] = {
28925,
},
["Draenite d'Ombra Purificata"] = {
28927,
},
["Draenite d'Ombra Mutevole"] = {
28933,
},
["Draenite d'Ombra Assoluta"] = {
28936,
},
["Draenite Dorata Liscia"] = {
28944,
},
["Draenite Dorata Scaltra"] = {
28947,
},
["Pietraluna Azzurra Rigida"] = {
28948,
},
["Pietraluna Azzurra Solida"] = {
28950,
},
["Pietraluna Azzurra Sfavillante"] = {
28953,
},
["Pietraluna Azzurra Tempestosa"] = {
28955,
},
["Trasformazione Danzante"] = {
29004,
},
["Rinfresco Spumeggiante"] = {
29006,
},
["Bevanda Frizzante Energetica"] = {
29029,
},
["Gustoso Dolcetto Estivo"] = {
29041,
},
["Disattivazione Cristallo della Luna"] = {
29049,
},
["Mela Rossa Gustosa"] = {
29055,
},
["Nerodestriero di Naxxramas"] = {
29059,
},
["Arruolamento"] = {
29070,
},
["Campione dell'Alba"] = {
29112,
29113,
},
["Tosta Toffolette"] = {
29116,
},
["Fulminatore della Mostruosità"] = {
30740,
},
["Scarica Elettrica"] = {
29150,
},
["Stretta dello Stige"] = {
29162,
},
["Purificazione Carne di Cinghiale Infernale"] = {
29200,
},
["Vinbrulé di Mezza Estate"] = {
47175,
},
["Scura Brillante"] = {
29236,
217498,
},
["Radice Sferzante Arricchita"] = {
29251,
},
["Residuo di Mana Cristallizzato"] = {
29276,
},
["Item - Place Signaling Gem DND"] = {
29279,
},
["Fiala di Depurazione"] = {
29297,
},
["Evocazione: Elementale delle Braci"] = {
29305,
},
["Polvere di Mana Condensata"] = {
29312,
},
["Missione - Balsamo Curativo"] = {
29314,
},
["Test Sapper Charge"] = {
29324,
},
["Panino Arrostito"] = {
29332,
},
["Salsicciotto di Mezza Estate"] = {
29333,
},
["Toffolette Tostate"] = {
29334,
},
["Torta di Vecchiebacche"] = {
29335,
},
["Congeda Cristallo Santificato"] = {
29343,
},
["Mistura Speciale di Brumadoro"] = {
29348,
},
["Incapsula Ombra del Vuoto"] = {
29364,
},
["Accensione Faro"] = {
29384,
},
["Cattura il Cucciolo di Kaliri Femmina"] = {
29435,
},
["Invito alla Festa di Saltheril"] = {
29451,
},
["Chiodatura di Vilacciaio per Scudo"] = {
29454,
29657,
},
["Potenza del Flagello"] = {
29467,
},
["Resilienza del Flagello"] = {
29475,
},
["Fermezza del Flagello"] = {
29480,
},
["Vigore del Flagello"] = {
29483,
},
["Freccia del Gelo"] = {
29501,
},
["Guscio dello Scavaterra"] = {
29506,
},
["Runa dello Scudo Inferiore"] = {
29507,
29728,
},
["Veleno dello Speziale"] = {
29517,
},
["Vaccina Gufoide Legnocelato"] = {
29528,
},
["Riempimento Fiala Azzurra"] = {
29542,
},
["Maglio d'Adamantite"] = {
29566,
},
["Mannaia d'Adamantite"] = {
29568,
},
["Pugnale d'Adamantite"] = {
29569,
},
["Stocco d'Adamantite"] = {
29571,
},
["Jom Gabbar"] = {
29602,
},
["Bracciali a Piastre d'Adamantite"] = {
29603,
},
["Guanti a Piastre d'Adamantite"] = {
29605,
},
["Pettorale Corazzato d'Adamantite"] = {
29606,
},
["Cintura d'Adamantite Incantata"] = {
29608,
},
["Pettorale Corazzato d'Adamantite Incantato"] = {
29610,
},
["Stivali d'Adamantite Incantati"] = {
29611,
},
["Gambiere d'Adamantite Incantate"] = {
29613,
},
["Bracciali dell'Anatema delle Fiamme"] = {
29614,
},
["Elmo dell'Anatema delle Fiamme"] = {
29615,
},
["Guanti dell'Anatema delle Fiamme"] = {
29616,
},
["Pettorale Corazzato dell'Anatema delle Fiamme"] = {
29617,
},
["Guanti di Vilacciaio"] = {
29619,
},
["Gambiere di Vilacciaio"] = {
29620,
},
["Elmo di Vilacciaio"] = {
29621,
},
["Guanti Lunghi della Torre di Ferro"] = {
29622,
},
["Palla di Cannone Fiammeggiante"] = {
29625,
},
["Cintura di Korio"] = {
29628,
},
["Pantaloni di Korio"] = {
29629,
},
["Stivali di Korio"] = {
29630,
},
["Tiro Piumato"] = {
29634,
},
["Bossolo Fiammeggiante"] = {
29635,
},
["Morso del Protettore"] = {
29637,
},
["Guanti di Rabbiacciaio"] = {
29642,
},
["Elmo di Rabbiacciaio"] = {
29643,
},
["Pettorale Corazzato di Rabbiacciaio"] = {
29645,
},
["Guanti di Rapidacciaio"] = {
29648,
},
["Pettorale Corazzato della Pace Terrena"] = {
29649,
},
["Pietra da Affilatura Vile"] = {
194484,
},
["Pietra da Affilatura d'Adamantite"] = {
29656,
},
["Guanti Lunghi della Vilfuria"] = {
29658,
},
["Guanti Lunghi della Presa d'Acciaio"] = {
29662,
},
["Elmo della Tempesta"] = {
29663,
},
["Elmo del Difensore Animoso"] = {
29664,
},
["Elmo della Granpromessa"] = {
29668,
},
["Bracciali di Vilacciaio Nero"] = {
29669,
},
["Bracciali della Fortezza Verde"] = {
29671,
},
["Bracciali Benedetti"] = {
29672,
},
["Trasmutazione: Forza Primordiale"] = {
29688,
},
["Lama Lunga di Vilacciaio"] = {
29692,
},
["Spadone di Korio"] = {
29693,
},
["Ascia Feroce Vile Affilata"] = {
29694,
},
["Mietitrice di Vilacciaio"] = {
29695,
},
["Martello Runico"] = {
29696,
},
["Vilmaglio Indurito"] = {
29697,
},
["Lama Runica d'Eternio"] = {
29698,
},
["Canto Funebre"] = {
29699,
},
["Mano del Fato"] = {
29700,
},
["Protezione Superiore"] = {
104401,
},
["Runa dello Scudo Superiore"] = {
29720,
29729,
},
["Richiamo del Lupo Spirituale Ancestrale"] = {
29731,
},
["Il Globo di Avruu"] = {
29764,
},
["Sovraccarico"] = {
84973,
},
["Posizionamento Seme d'Albero"] = {
29773,
},
["Usa Cappello Portabevande di Mirren"] = {
29830,
},
["Presenza Intangibile"] = {
230080,
},
["Fiore Mortale"] = {
275974,
},
["Rete da Pesca da Lancio"] = {
29866,
},
["Mana Libero"] = {
230140,
},
["Magia Instabile"] = {
215857,
},
["Manette Elfiche"] = {
29909,
},
["Nutrimento Animale Catturato"] = {
29917,
},
["Fauci Spalancate"] = {
275968,
},
["Ghirlanda di Fiamme"] = {
230257,
},
["Metamorfosi di Massa"] = {
361095,
},
["Soffio del Drago"] = {
149023,
371846,
397233,
397234,
397235,
},
["Evocazione: Robot"] = {
30009,
},
["Evocazione: Naias"] = {
30015,
},
["Castigo di Carinda"] = {
30077,
},
["Marchio Inferiore dell'Alba"] = {
30088,
},
["Marchio dell'Alba"] = {
30089,
},
["Marchio Maggiore dell'Alba"] = {
30090,
},
["Profana Sepolcro di Uther"] = {
30098,
},
["Addomesticamento Dragofalco Frenetico"] = {
30099,
},
["Addomesticamento Verartiglio Anziana"] = {
30102,
},
["Addomesticamento Pipistrello delle Nebbie"] = {
30105,
},
["Ash'ana"] = {
30152,
},
["Cucciolo di Ippogrifo"] = {
30156,
},
["Fuoco d'Artificio Viola"] = {
30161,
},
["Costume Rosso di Ogre"] = {
30167,
},
["Tartaruga Cavalcabile"] = {
30174,
},
["Brucia Effige dell'Uomo di Paglia"] = {
30212,
},
["Bomba di Vilferro"] = {
30216,
},
["Granata d'Adamantite"] = {
30217,
},
["Campione d'Acqua Puro"] = {
30226,
},
["Recupero Brace Vile"] = {
30230,
},
["Ipervista"] = {
30249,
},
["Mirino d'Adamantite"] = {
30250,
30329,
},
["Mirino di Korio"] = {
30252,
30332,
},
["Mirino d'Eternio Stabilizzato"] = {
30260,
30334,
},
["Evocazione: Robot Combattente"] = {
30261,
},
["Fumogeno Bianco"] = {
30262,
30341,
},
["Fumogeno Rosso"] = {
30263,
30342,
},
["Fumogeno Verde"] = {
30264,
30344,
},
["Fumogeno Blu"] = {
30265,
30343,
},
["Sensi Affinati"] = {
30297,
221748,
},
["Travestimento da Albero"] = {
30298,
},
["Archibugio d'Adamantite"] = {
30313,
},
["Cannalunga di Vilacciaio"] = {
30314,
},
["Archibugio di Korio Prezioso"] = {
30315,
},
["Visori di Ruotastretta"] = {
30316,
},
["Occhiali d'Ultra Amplificazione"] = {
30317,
},
["Visori Rivelatori Ultra-Spectropic"] = {
30318,
},
["Visori dell'Ultravista"] = {
30325,
},
["Robot Radiocomandato"] = {
30337,
},
["Cassetta degli Attrezzi di Vilferro"] = {
30348,
},
["Cassetta degli Attrezzi di Titanio"] = {
30349,
},
["Versa Acqua Purissima"] = {
30408,
},
["Lettura Lingua dei Mezzorsi"] = {
30419,
},
["Estrazione Gas"] = {
30427,
48929,
},
["Carica Elementale di Nitronite"] = {
30434,
30547,
},
["Espandi Animale"] = {
30435,
},
["Stivali Razzo Attivati"] = {
51582,
},
["Quasi-Invulnerabilità"] = {
30458,
},
["Mega Bombone"] = {
30461,
},
["Carica Esplosiva Ultra"] = {
30486,
},
["Visione del Veggente"] = {
30489,
},
["Pollizzatore"] = {
30507,
},
["Elmetto Rinforzato del Caposquadra"] = {
30519,
},
["Torretta delle Fiamme"] = {
30526,
},
["Estrattore di Granuli Ultraccelerato"] = {
30548,
},
["Redenzione del Caduto"] = {
30550,
228859,
},
["Iniettore di Pozioni di Cura"] = {
30551,
67486,
},
["Iniettore di Pozioni di Mana"] = {
30552,
67487,
},
["Ira dei Titani"] = {
30557,
228916,
},
["Stivali Razzo Extremi"] = {
30556,
},
["Eredità del Re della Montagna"] = {
30562,
228807,
},
["Tormento del Worgen"] = {
30567,
228849,
},
["Creazione Calco del Monumento"] = {
30602,
},
["Estrazione Campione"] = {
30611,
30612,
30617,
},
["Piazzamento Cibo"] = {
30635,
312271,
312272,
312273,
312274,
312275,
312276,
312277,
312278,
312279,
312280,
312281,
312282,
312283,
312284,
312285,
312286,
312287,
312288,
312289,
},
["Individuazione Nuvola di Gas"] = {
30645,
},
["Addomesticamento Crostaceo Pungente"] = {
30646,
},
["Addomesticamento Zampalunga Superiore dei Boschi"] = {
30653,
},
["Addomesticamento Cacciatore Furtivo"] = {
30654,
},
["Vilinfusione"] = {
40396,
244176,
},
["Morso Rabbioso"] = {
328273,
},
["Attivatore Evocazione: Elekk di Kessel"] = {
30840,
},
["Vitalità del Braccatore"] = {
30845,
},
["Consapevolezza del Braccatore"] = {
30847,
},
["Ferocia del Braccatore"] = {
30848,
},
["Marchia Murloc"] = {
30877,
},
["Evocazione: Aspetto di Keanna"] = {
30978,
},
["Assorbimento del Gelo"] = {
30994,
232499,
},
["Assorbimento del Fuoco"] = {
30997,
},
["Assorbimento della Natura"] = {
30999,
},
["Assorbimento dell'Ombra"] = {
31000,
},
["Assorbimento dell'Arcano"] = {
31002,
232500,
},
["Apertura della Gabbia"] = {
31003,
42981,
76734,
76762,
},
["Collana Spessa di Vilacciaio"] = {
31023,
31067,
},
["Pendente di Rubino Vivente"] = {
31024,
31068,
},
["Catenina d'Eternio Intrecciata"] = {
31025,
31070,
},
["Abbraccio dell'Aurora"] = {
31026,
31072,
},
["Occhio della Notte"] = {
31033,
31071,
},
["Catenina del Gufo del Crepuscolo"] = {
31035,
31076,
},
["Fiamma Verdeggiante"] = {
32981,
},
["Cinghiale di Vilacciaio"] = {
31038,
},
["Granchio di Pietraurora"] = {
31039,
},
["Serpente di Rubino Vivente"] = {
31040,
},
["Gufo di Talasite"] = {
31045,
},
["Pantera con Occhi Notturni"] = {
31047,
},
["Vera delle Ombre di Korio"] = {
31053,
},
["Vera del Gelo di Korio"] = {
31054,
},
["Vera Infernale di Korio"] = {
31055,
},
["Vera delle Foglie di Korio"] = {
31056,
},
["Vera Arcana di Korio"] = {
31057,
},
["Anello di Vilacciaio Pesante"] = {
31058,
},
["Anello d'Eternio Delicato"] = {
31060,
},
["Vera d'Eternio Fiammeggiante"] = {
31061,
},
["Pendente della Fiamma Congelata"] = {
31062,
},
["Pendente del Disgelo"] = {
31063,
},
["Pendente dell'Inaridimento"] = {
31064,
},
["Pendente della Fine dell'Ombra"] = {
31065,
},
["Pendente della Runa dell'Annullamento"] = {
31066,
},
["Diadema della Fiamma Verdeggiante"] = {
31077,
},
["Tiara del Vigore Arcano"] = {
31078,
},
["Statuetta - Cinghiale di Vilacciaio"] = {
31079,
},
["Statuetta - Granchio di Pietraurora"] = {
31080,
},
["Statuetta - Serpente di Rubino Vivente"] = {
31081,
},
["Statuetta - Gufo di Talasite"] = {
31082,
},
["Statuetta - Pantera con Occhi Notturni"] = {
31083,
},
["Rubino Vivente Ardito"] = {
31084,
},
["Rubino Vivente Delicato"] = {
31085,
},
["Rubino Vivente Brillante"] = {
31088,
},
["Pietraurora Scaltra"] = {
31090,
},
["Rubino Vivente Sfolgorante"] = {
31091,
},
["Stella di Elune Solida"] = {
31092,
},
["Stella di Elune Tempestosa"] = {
31095,
},
["Pietraurora Liscia"] = {
31097,
},
["Stella di Elune Rigida"] = {
31098,
},
["Pietraurora Mistica"] = {
31101,
},
["Occhio Notturno Assoluto"] = {
31102,
},
["Occhio Notturno Mutevole"] = {
31103,
},
["Occhio Notturno Eterno"] = {
31104,
},
["Topazio Nobile Inciso"] = {
31106,
},
["Topazio Nobile Possente"] = {
31107,
},
["Topazio Nobile Sprezzante"] = {
31108,
},
["Occhio Notturno Scintillante"] = {
31109,
},
["Talasite Radiosa"] = {
31111,
},
["Occhio Notturno Purificato"] = {
31112,
},
["Talasite Scheggiata"] = {
31113,
},
["Diario di Medivh"] = {
31114,
},
["Segna Eclittica"] = {
31118,
},
["Mappa Costellazioni"] = {
31120,
},
["Calcola Orbite"] = {
31121,
},
["Stella di Elune Sfavillante"] = {
31149,
},
["Raccolta Energia Luminosa"] = {
45351,
},
["Ampolla Scintillante"] = {
31225,
},
["Incenerimento Ossa di Drago"] = {
31268,
},
["Sciame Necrofago"] = {
225131,
},
["Bengala di Segnalazione"] = {
31333,
77488,
163878,
195071,
},
["Rete di Telafatua"] = {
31367,
},
["Rete di Telafatua Pesante"] = {
31368,
31461,
},
["Ornamento Magico Argenteo"] = {
31369,
31431,
},
["Ornamento Magico Dorato"] = {
31370,
31433,
},
["Ornamento Magico Mistico"] = {
31371,
31430,
},
["Ornamento Magico Runico"] = {
31372,
31432,
},
["Telaincantata"] = {
31373,
},
["Morso della Vipera"] = {
258972,
},
["Bracciali dell'Inflessibilità"] = {
31434,
},
["Bracciali della Distruzione"] = {
31435,
},
["Bracciali dell'Assalto Nero"] = {
31437,
},
["Mantello del Vuoto Nero"] = {
31438,
},
["Mantello dell'Eternità"] = {
31440,
},
["Cappa del Rimedio Bianca"] = {
31441,
},
["Cinturone dell'Inflessibilità"] = {
31442,
},
["Cinturone della Rovina"] = {
31443,
},
["Cintura Nera della Conoscenza"] = {
31444,
},
["Mantello Risoluto"] = {
31448,
},
["Mantello della Vendetta"] = {
31449,
},
["Mantello di Manatrama"] = {
31450,
},
["Pantaloni della Curabianca"] = {
31451,
},
["Pantaloni di Furiaincanto"] = {
31452,
},
["Pantaloni Incantati da Battaglia"] = {
31453,
},
["Cappuccio della Curabianca"] = {
31454,
},
["Cappuccio di Furiaincanto"] = {
31455,
},
["Cappuccio Incantato da Battaglia"] = {
31456,
},
["Borsa di Gioielli"] = {
31459,
},
["Evocazione: Aiutante Drago Palude Nera"] = {
31479,
},
["Estingui Fiamma Eterna"] = {
31497,
},
["Riparazione"] = {
239187,
239189,
250209,
316364,
316372,
316373,
316374,
316375,
333306,
333690,
333725,
404322,
},
["Raccolta Campione"] = {
31549,
60256,
89752,
228271,
},
["Amuleto Corvotonante"] = {
31606,
},
["Ritorno da Temper"] = {
31613,
},
["Disattivazione Fonte di Potere"] = {
31614,
},
["Forza della Terra"] = {
273461,
},
["Scudo Antimagia"] = {
371909,
397272,
397273,
397274,
},
["Strana Sensazione"] = {
31694,
193841,
},
["Lettura Decreto"] = {
31696,
},
["Carica Statica"] = {
136082,
443663,
443670,
},
["Semi di Ferrofoglia"] = {
31736,
},
["Salvezza"] = {
267883,
441150,
441151,
},
["Tiro Lancia"] = {
71466,
137660,
156304,
231976,
},
["Dardo Sacro"] = {
230015,
},
["Guscio della Prevenzione"] = {
31771,
},
["Concentrazione Mentale"] = {
31794,
},
["Visuale Atiesh"] = {
31796,
},
["Ciliegia di Nagrand"] = {
31920,
},
["Fuoco Vivente"] = {
31927,
},
["Evocazione: Gabbia di Murloc"] = {
31949,
},
["Attivatore Bomba di Fuoco"] = {
31958,
},
["Bomba di Fuoco"] = {
314806,
},
["Lancio Macigno di Gordag"] = {
32001,
},
["Sbudellamento"] = {
266937,
},
["Bengala di Segnalazione della Spedizione"] = {
32027,
},
["Abbraccio di Elune"] = {
32028,
},
["Evocazione: Gurok"] = {
32036,
},
["Posizionamento Totem Limofurioso"] = {
32037,
},
["Uccello Illusorio Spiritico"] = {
32038,
},
["Cristallo della Chiaroveggenza Violaceo"] = {
32042,
},
["Favore della Rocca dell'Onore"] = {
32098,
},
["Favore di Thrallmar"] = {
32096,
},
["Muschio Medicinale della Palude"] = {
32125,
},
["Talismano dell'Orda"] = {
32140,
},
["Accensione Fuoco Liquido"] = {
32146,
},
["Elusione"] = {
32600,
146343,
},
["Grifone Dorato"] = {
32235,
},
["Grifone d'Ebano"] = {
32239,
},
["Grifone Nevoso"] = {
32240,
},
["Grifone Blu Rapido"] = {
32242,
},
["Viverna dei Venti Fulva"] = {
32243,
},
["Viverna dei Venti Blu"] = {
32244,
},
["Viverna dei Venti Verde"] = {
32245,
},
["Viverna dei Venti Rossa Rapida"] = {
32246,
},
["Apertura Gabbia di Corki"] = {
32249,
32255,
32384,
},
["Statua di Pietra Grezza"] = {
32254,
},
["Runa di Protezione Inferiore"] = {
32274,
},
["Runa di Protezione Superiore"] = {
32282,
32285,
},
["Grifone Rosso Rapido"] = {
32289,
},
["Grifone Verde Rapido"] = {
32290,
},
["Grifone Viola Rapido"] = {
32292,
},
["Viverna dei Venti Verde Rapida"] = {
32295,
},
["Viverna dei Venti Gialla Rapida"] = {
32296,
},
["Viverna dei Venti Viola Rapida"] = {
32297,
},
["Draghetto Fatuo"] = {
32298,
},
["Fungo Altostelo"] = {
32304,
},
["Tossina del Fungo"] = {
32305,
},
["Apertura Gabbia dei Fortemaglio"] = {
32347,
},
["Potenza Concentrata"] = {
32355,
},
["Odio Ardente"] = {
32362,
},
["Potenza della Preghiera"] = {
32367,
},
["Potenziamento d'Armatura del Vendicatore"] = {
32398,
32457,
},
["Potenziamento d'Armatura del Magistro"] = {
32399,
32458,
},
["Segnali di Fumo"] = {
32408,
},
["Solette Confortevoli"] = {
32426,
32482,
},
["Neutralizza le Difese di Vol Shalas"] = {
32446,
},
["Cuoio Nodoso"] = {
163205,
},
["Cuoio Nodoso Pesante"] = {
32455,
},
["Frustino"] = {
32461,
47103,
},
["Fedora Viola"] = {
32485,
},
["Fedora Zebrato"] = {
32487,
},
["Fedora Rosso"] = {
32488,
},
["Fedora Leopardato"] = {
32489,
},
["Guanti di Vilcuoio"] = {
32490,
},
["Stivali di Vilcuoio"] = {
32493,
},
["Gambiere di Vilcuoio"] = {
32494,
},
["Veste di Mammuceronte Pesante"] = {
32495,
},
["Gambiere di Mammuceronte Pesanti"] = {
32496,
},
["Stivali di Mammuceronte Pesanti"] = {
32497,
},
["Cintura del Vilpredatore"] = {
32498,
},
["Bracciali del Vilpredatore"] = {
32499,
},
["Pettorale Corazzato del Vilpredatore"] = {
32500,
},
["Cintura della Furia Fatua"] = {
32501,
},
["Gambiere della Furia Fatua"] = {
32502,
},
["Stivali della Furia Fatua"] = {
32503,
},
["Schema Bomba Arcana - Pagina 1 (Alleanza)"] = {
32574,
},
["Schema Bomba Arcana - Pagina 2 (Alleanza)"] = {
32575,
},
["Schema Bomba Arcana - Pagina 3 (Alleanza)"] = {
32576,
},
["Schema Bomba Arcana - Pagina 4 (Alleanza)"] = {
32577,
},
["Evocazione Spirito"] = {
32580,
},
["Purificazione Altare"] = {
32633,
},
["Incantesimo Veggente"] = {
34717,
},
["Estratto dell'Aldilà"] = {
32646,
},
["Comunione con gli Antenati"] = {
32649,
},
["Posizionamento Bomba"] = {
32744,
},
["Trasmutazione: Diamante Terra Tempestosa"] = {
32765,
},
["Trasmutazione: Diamante Fuoco Celeste"] = {
32766,
},
["Benedizione della Luce"] = {
220058,
241712,
},
["Statua di Pietra Comune"] = {
32802,
},
["Statua di Pietra Pesante"] = {
32803,
},
["Statua di Pietra Solida"] = {
32804,
},
["Statua di Pietra Densa"] = {
32805,
},
["Statua di Pietra Primordiale"] = {
32806,
32810,
},
["Fumogeno Viola"] = {
32812,
32814,
},
["Purificazione Resti Draenei"] = {
32834,
},
["Ripristino del Mana"] = {
33511,
},
["Diamante Terra Tempestosa Potente"] = {
32866,
},
["Diamante Terra Tempestosa Tonificante"] = {
32867,
},
["Diamante Terra Tempestosa Tenace"] = {
32868,
},
["Diamante Terra Tempestosa Brutale"] = {
32869,
},
["Diamante Terra Tempestosa Perspicace"] = {
32870,
},
["Diamante Fuoco Celeste Distruttivo"] = {
32871,
},
["Diamante Fuoco Celeste Spirituale"] = {
32872,
},
["Diamante Fuoco Celeste Celere"] = {
32873,
},
["Diamante Fuoco Celeste Enigmatico"] = {
32874,
},
["Stoicismo"] = {
32957,
},
["Portata di Folgore e Raffica di Vento Migliorata"] = {
32973,
},
["Essenza Planare Superiore"] = {
32977,
},
["Essenza Planare Inferiore"] = {
32978,
},
["Macchina d'Assedio in Fiamme"] = {
32979,
},
["Consuma Essenza"] = {
33012,
},
["Consumo Energia"] = {
33014,
},
["Bonus di Scudo di Fulmini"] = {
33020,
},
["Astice Magico"] = {
33050,
},
["Esprimi un Desiderio"] = {
33060,
},
["Riduzione Tempo di Recupero di Circolo Demoniaco"] = {
33063,
},
["Bonus di Portata di Detonazione di Fuoco"] = {
33066,
},
["Incendia Macchina d'Assedio dell'Alleanza"] = {
33067,
},
["Vigilanza del Colosso"] = {
33089,
},
["Determinazione"] = {
411126,
},
["Bistecca di Lince"] = {
33276,
},
["Filetto Arrosto di Selvaluna"] = {
33277,
},
["Bocconcini di Pipistrello"] = {
33278,
},
["Bocconcini di Condor"] = {
33279,
},
["Salsiccia di Devastatore"] = {
33284,
},
["Basilisco Affumicato"] = {
33286,
},
["Mammuceronte Arrosto"] = {
33287,
},
["Polpette Distorte"] = {
33288,
},
["Bistecca di Talbuk"] = {
33289,
},
["Trota Affumicata"] = {
33290,
},
["Vilcoda Saporito"] = {
33291,
},
["Pescespora Affumicato"] = {
33292,
},
["Pescefango alla Griglia"] = {
33293,
},
["Pesce Azzurro al Cartoccio"] = {
33294,
},
["Bastoncini Panati di Pesci Rossi"] = {
33295,
},
["Astice Speziato"] = {
33296,
},
["Frenesia Fungina"] = {
33297,
},
["Maestro Cuoco"] = {
33361,
},
["Guarigione Accelerata"] = {
33400,
},
["Protezione Adamantina"] = {
33479,
},
["Mistica del Cuore"] = {
33486,
},
["Velocità Abbagliante"] = {
33489,
},
["Ripristino della Salute"] = {
33510,
},
["Ripristino del Mana 2"] = {
33522,
},
["Sblocco Vilcannone"] = {
33531,
33532,
},
["Riflesso del Tormento"] = {
33648,
101288,
127926,
194607,
},
["Rabbia del Dipanatore"] = {
60066,
},
["Lascia Modulatore Fatuo"] = {
33655,
},
["Risonanza"] = {
351340,
},
["Zampalesta Rosa Rapido"] = {
33660,
},
["Energia Arcana"] = {
33662,
144073,
144108,
},
["Tenacia"] = {
33668,
40538,
45049,
},
["Lancio Esplosivi"] = {
33670,
},
["Teletrasporto: Shattrath"] = {
46149,
},
["Chiave di Nekrogg"] = {
33715,
},
["Elisir delle Furie"] = {
33720,
},
["Elisir della Potenza Magica"] = {
33721,
},
["Elisir della Maestria"] = {
33726,
},
["Elisir dell'Adepto"] = {
54452,
},
["Fungo Umido Potente"] = {
33759,
},
["Sgancio Bomba Agnomica"] = {
33744,
},
["Fungo Umido d'Essenza"] = {
33746,
},
["Foglie di Sottospora Perpetua"] = {
33770,
},
["Baccello di Sottospora"] = {
33772,
},
["Vampata"] = {
206680,
302242,
},
["Abaco delle Probabilità Violente"] = {
33807,
},
["Lancio Sparamissili Robusto"] = {
33824,
},
["Talismano dell'Alleanza"] = {
33828,
},
["Ciclone Espanso"] = {
33830,
},
["Lancio Bomba Pesante"] = {
33836,
},
["Utilizza Telecomando Carro Giocattolo"] = {
45257,
},
["Strinatura"] = {
345705,
},
["Essenza della Vita"] = {
33953,
101290,
127914,
195008,
},
["Rinforzo"] = {
336010,
},
["Seppellisci Pendente"] = {
33980,
},
["Armatura Maggiore"] = {
33992,
},
["Assalti Precisi"] = {
33994,
48847,
},
["Guarigione Maggiore"] = {
33999,
34010,
},
["Pietra dell'Arcanista"] = {
34000,
},
["Assalto Inferiore"] = {
34002,
},
["Potenza PvP"] = {
34003,
},
["Rapidità del Felino"] = {
34007,
},
["Tempra Maggiore"] = {
34009,
62256,
},
["Specchio dell'Anima"] = {
34063,
95007,
},
["Mente Dubbiosa"] = {
273559,
},
["Coraggio Implacabile"] = {
34106,
},
["Pozione della Fuga Codarda"] = {
194076,
},
["Detonazione delle Braci"] = {
343538,
},
["Piazzamento Tomo di Belmara"] = {
34140,
},
["Piazzamento Lama di Dathric"] = {
34141,
},
["Piazzamento Mantello di Luminrath"] = {
34142,
},
["Piazzamento Cappello di Cohlien"] = {
34144,
},
["Protezione Infelice"] = {
34199,
},
["Benedizioni Infinite"] = {
34210,
},
["Ricarica Batteria"] = {
34219,
},
["Collasso"] = {
234142,
},
["Chiamata del Nexus"] = {
34320,
},
["Appesantisci Arma"] = {
34340,
},
["Aspirazione Gemma del Sangue"] = {
34367,
},
["Parla con l'Arcimago Vargoth"] = {
34372,
},
["Detonazione delle Pietre Runiche"] = {
34387,
},
["Elekk Bruno"] = {
34406,
},
["Elekk Élite Grande"] = {
34407,
},
["Armatura d'Ombra"] = {
44631,
},
["Dislocazione"] = {
38351,
225823,
},
["Maestro Tattico"] = {
92188,
},
["Valore"] = {
34511,
40724,
144300,
},
["Resistenza alla Paura 5"] = {
34514,
},
["Resistenza alla Paura 8"] = {
34515,
},
["Difesa del Fatuo"] = {
34518,
},
["Favore del Tempo"] = {
34519,
},
["Estrazione Energia"] = {
34520,
},
["Equipaggiamento in Fiamme"] = {
34526,
},
["Pugno del Drago"] = {
265274,
},
["Fauce del Drago"] = {
265276,
},
["Fragore della Tempesta"] = {
265278,
},
["Colpo di Fulmine"] = {
34584,
},
["Veleno di Romulo"] = {
34586,
},
["Granato Sanguigno Delicato"] = {
34590,
},
["Vesti da Incantatore di Karazhan"] = {
34598,
},
["Travestimento da Furia del Sole"] = {
34603,
},
["Pietra da Contrappeso d'Adamantite"] = {
34608,
},
["Soffia Corno degli Inflessibili"] = {
34622,
},
["Razziascorie X6000"] = {
34630,
},
["Attivazione Runa di Kirin'Var"] = {
34646,
},
["Somministrazione Antidoto"] = {
34665,
154883,
269938,
},
["Visione d'Ombra"] = {
170183,
283372,
},
["Potenza Ricorrente"] = {
34749,
},
["Distintivo del Protettore"] = {
34750,
},
["Monile da Mischia di Magtheridon"] = {
34774,
},
["Talbuk da Guerra Oscuro"] = {
34790,
},
["Zampalesta Rosso"] = {
34795,
},
["Vortice Arcano"] = {
273265,
},
["Triangolazione"] = {
34830,
34857,
},
["Evocazione: Varco Dimensionale"] = {
34888,
},
["Varchi Dimensionali - Raccolta Distorsione Fatua"] = {
34893,
},
["Sfida Veraku"] = {
34895,
},
["Talbuk da Guerra di Cobalto"] = {
34896,
},
["Talbuk da Guerra Bianco"] = {
34897,
},
["Talbuk da Guerra d'Argento"] = {
34898,
},
["Talbuk da Guerra Beige"] = {
34899,
},
["Creazione Amuleto dell'Inquisitore"] = {
34990,
},
["Evocazione: Ekkorash"] = {
34992,
},
["Zampalesta Viola"] = {
35018,
1250370,
},
["Zampalesta Blu"] = {
35020,
},
["Zampalesta Nero"] = {
35022,
},
["Zampalesta Verde Rapido"] = {
35025,
},
["Zampalesta Viola Rapido"] = {
35027,
},
["Calcaguerra Rapido"] = {
35028,
},
["Evocazione: Fenditura Distorcente nella Cresta del Vuoto"] = {
35036,
},
["Vera del Difensore Eterno"] = {
35077,
},
["Vera del Campione Eterno"] = {
35080,
},
["Vera del Saggio Eterno"] = {
35083,
},
["Vera del Guaritore Eterno"] = {
35086,
},
["Misurazione Distorsione"] = {
35113,
},
["Resistenza al Silenzio 20%"] = {
35126,
},
["Birra Ammazzabruti dei Magliorosso"] = {
35129,
},
["Lancio DumBoomBombe"] = {
35139,
},
["Dragoserpe di Mana"] = {
35156,
},
["Benedizione della Falce d'Argento"] = {
35163,
194645,
},
["Essenza del Martire"] = {
35165,
194637,
},
["Brama di Battaglia"] = {
35166,
194632,
194638,
},
["Cacciatore di Demoni"] = {
35175,
},
["Bende"] = {
72925,
},
["Ondata di Calore"] = {
1315083,
},
["Coniglio Bruno"] = {
35239,
},
["Piazzamento Rilevatore"] = {
35246,
},
["Vil Folgoratore"] = {
35282,
},
["Ferita Zampillante"] = {
58279,
318272,
1227291,
},
["Apertura Prigione degli Etereum"] = {
35349,
},
["Fenditura Temporale"] = {
35353,
},
["Iscrizione della Protezione"] = {
35355,
},
["Cremazione"] = {
35372,
51276,
128275,
241992,
250353,
},
["Iscrizione Superiore della Protezione"] = {
35402,
},
["Iscrizione della Fede"] = {
35403,
},
["Iscrizione Superiore della Fede"] = {
35404,
},
["Iscrizione della Disciplina"] = {
35405,
},
["Iscrizione Superiore Disciplina"] = {
35406,
},
["Iscrizione della Vendetta"] = {
35407,
},
["Seme della Rivitalizzazione"] = {
35413,
},
["Iscrizione Superiore della Vendetta"] = {
35417,
},
["Iscrizione del Cavaliere"] = {
35432,
},
["Iscrizione Superiore del Cavaliere"] = {
35433,
},
["Iscrizione dell'Oracolo"] = {
35434,
},
["Iscrizione Superiore dell'Oracolo"] = {
35435,
},
["Iscrizione del Globo"] = {
35436,
},
["Iscrizione Superiore del Globo"] = {
35437,
},
["Iscrizione della Lama"] = {
35438,
},
["Iscrizione Superiore della Lama"] = {
35439,
},
["Iscrizione della Resistenza"] = {
35441,
},
["Furia degli Anziani di Cappalercia"] = {
35460,
},
["Infusione"] = {
329328,
329337,
417962,
},
["Tamburi del Panico"] = {
35474,
35538,
},
["Tamburi della Guerra"] = {
35475,
310463,
},
["Tamburi della Battaglia"] = {
35476,
35543,
},
["Tamburi della Velocità"] = {
35477,
35544,
},
["Tamburi della Rigenerazione"] = {
35478,
35539,
},
["Protezioni di Pelle di Cobra"] = {
35488,
35549,
},
["Protezioni di Pelle di Mammuceronte"] = {
35489,
35555,
},
["Protezioni di Scaglie di Cobra Fatuo"] = {
35490,
35554,
},
["Protezioni di Pelle di Mammuceronte Fatuo"] = {
35495,
35557,
},
["Getto d'Acqua"] = {
213385,
},
["Gambiere di Vilscaglie Incantate"] = {
35525,
},
["Guanti di Vilscaglie Incantati"] = {
35526,
},
["Stivali di Vilscaglie Incantati"] = {
35527,
},
["Stivali di Scaglie Infiammate"] = {
35528,
},
["Gambiere di Scaglie Infiammate"] = {
35529,
},
["Sacco da Minatore Rinforzato"] = {
35530,
},
["Cintura di Scaglie Infiammate"] = {
35531,
},
["Gambiere di Mammuceronte Incantate"] = {
35532,
},
["Guanti di Mammuceronte Incantati"] = {
35533,
},
["Stivali di Mammuceronte Incantati"] = {
35534,
},
["Pantaloni della Difesa Esplosiva"] = {
35535,
},
["Stivali della Difesa Esplosiva"] = {
35536,
},
["Cintura della Difesa Esplosiva"] = {
35537,
},
["Cappuccio di Scaglie di Cobra"] = {
35558,
},
["Guanti di Scaglie di Cobra"] = {
35559,
},
["Cappuccio di Scaglie di Vento"] = {
35560,
},
["Cappuccio delle Terre Selvagge"] = {
35561,
},
["Guanti del Tocco Vivente"] = {
35562,
},
["Mitene dell'Assassino del Vento"] = {
35563,
},
["Elmo di Scaglie di Drago Vivente"] = {
35564,
},
["Stivali di Scaglie Fatue Terrigeni"] = {
35567,
},
["Guanti Sferzabrezza"] = {
35568,
},
["Elmo del Draco Fatuo"] = {
35572,
},
["Guanti del Draco Fatuo"] = {
35573,
},
["Pettorale Corazzato di Scaglie Fatue"] = {
35574,
},
["Frusta Demonio del Terrore"] = {
35673,
},
["Posizionamento Distruttore"] = {
35683,
},
["Terapia con Elettroshock"] = {
35685,
},
["Apertura Prigione del Capitano"] = {
35707,
},
["Elekk Grigio"] = {
35710,
},
["Elekk Viola"] = {
35711,
},
["Elekk Verde Grande"] = {
35712,
},
["Elekk Blu Grande"] = {
35713,
},
["Elekk Viola Grande"] = {
35714,
},
["Apertura Camera di Stasi"] = {
35725,
39629,
39640,
39677,
41267,
},
["Lancio Interruttore di Fase"] = {
35734,
},
["Detonazione Vilcannone"] = {
35738,
},
["Chiusura Portale della Legione Infuocata"] = {
35739,
},
["Pietra di Socrethar"] = {
35745,
},
["Esecuzione Diagnosi"] = {
35755,
},
["Marca Talbuk Sottomesso"] = {
35771,
},
["Modulatore di Campo Energetico"] = {
35772,
},
["Temporale Arcano"] = {
304471,
},
["Falena Blu"] = {
35907,
279226,
},
["Falena Rossa"] = {
35909,
},
["Falena Gialla"] = {
35910,
},
["Falena Bianca"] = {
35911,
},
["Inserimento Codice Finale"] = {
35936,
},
["Cucciolo di Dragofalco Dorato"] = {
36027,
},
["Cucciolo di Dragofalco Rosso"] = {
36028,
},
["Cucciolo di Dragofalco Argentato"] = {
36029,
},
["Accelerazione Crescita"] = {
36030,
},
["Cucciolo di Dragofalco Blu"] = {
36031,
},
["Lucciola"] = {
36034,
},
["Cuoraguzzo"] = {
36041,
},
["Potenza del Re del Sole"] = {
36070,
},
["Chiama Totem degli Spiriti"] = {
36107,
},
["Spezzamondo"] = {
36111,
},
["Lama Leggera Terraforgiata"] = {
36125,
},
["Stocco Plasmavento"] = {
36131,
},
["Spadone Plasmapietra"] = {
36133,
},
["Ascia dei Forgiatuono"] = {
36134,
},
["Grandascia Plasmaria"] = {
36135,
},
["Martello da Guerra Plasmalava"] = {
36136,
},
["Martello Terraforgiato"] = {
36137,
},
["Dummy"] = {
279418,
},
["Barretta di Bivalve"] = {
36210,
},
["Assalto Aereo"] = {
244161,
},
["Ruggito della Tempesta"] = {
265282,
},
["Scansione"] = {
381410,
},
["In Fiamme"] = {
335099,
},
["Riduzione Aggressività"] = {
36310,
},
["Presenza del Veggente"] = {
36314,
},
["Cintura della Detonazione"] = {
36315,
},
["Cintura della Lunga Strada"] = {
36316,
},
["Stivali della Detonazione"] = {
36317,
},
["Stivali della Lunga Strada"] = {
36318,
},
["Lancio del Super Razzo"] = {
36342,
},
["Cintura del Potere Naturale"] = {
36349,
},
["Cintura dell'Ombra Profonda"] = {
36351,
},
["Cintura dell'Aquila Nera"] = {
36352,
},
["Cintura del Monsone"] = {
36353,
},
["Stivali della Grazia Naturale"] = {
36355,
},
["Stivali dell'Oscurità Totale"] = {
36357,
},
["Stivali del Falco Cremisi"] = {
36358,
},
["Stivali dell'Uragano"] = {
36359,
},
["Falange"] = {
36372,
},
["Evocazione: Segnale Fumogeno"] = {
36374,
},
["Cintura da Guardiano"] = {
36389,
},
["Cintura Feroce Rossa"] = {
36390,
},
["Stivali del Protettore"] = {
36391,
},
["Stivali della Distruzione Scuri"] = {
36392,
},
["Tiri Mortali"] = {
36413,
},
["Deconsolidazione"] = {
36460,
},
["Infusione di Velocità"] = {
36479,
},
["Campo di Protezione Mentale"] = {
36480,
},
["Barriera Arcana"] = {
36481,
378019,
},
["Disfacimento dell'Armatura"] = {
36482,
},
["Protezione Infernale"] = {
36488,
},
["Stendardo del Clan Lamacurva"] = {
36532,
},
["Ebollizione del Sangue dei Guerci Insanguinati"] = {
36546,
},
["Apertura Cassa"] = {
36548,
155038,
168128,
170675,
411436,
1277169,
},
["Combinazione di Cristallo"] = {
36565,
},
["Incubazione"] = {
318542,
},
["Distruzione Infernale"] = {
37055,
},
["Occhio Cieco"] = {
254568,
},
["Lancio Roccia"] = {
409277,
462168,
},
["Fischio del Tubero"] = {
36652,
},
["Tonaca della Fiamma Fatua"] = {
36665,
},
["Cintura della Fiamma Fatua"] = {
36667,
},
["Stivali della Fiamma Fatua"] = {
36668,
},
["Gambiere del Sangue Vitale"] = {
36669,
},
["Cintura del Sangue Vitale"] = {
36670,
},
["Bracciali del Sangue Vitale"] = {
36672,
},
["Teladombra"] = {
36686,
},
["Cavallo da Guerra Ardente"] = {
36702,
},
["Folgore Elettrica"] = {
450902,
},
["Barriera Folgorante"] = {
337825,
},
["Disfacimento Arcano"] = {
49590,
},
["Sfida della Spada di Bethod"] = {
36851,
},
["Furia Adirata"] = {
278364,
},
["Trasportatore dell'Area 52"] = {
36890,
},
["Canalizzazione di Lashh'an"] = {
36904,
},
["Firma della Liberatoria"] = {
36923,
},
["Trasportatore della Stazione di Toshley"] = {
36941,
},
["Draco Fatuo Rapido"] = {
37015,
},
["Attivazione Comunicatore della Legione"] = {
37020,
},
["Whisky Halaani"] = {
37058,
},
["Posizionamento Cardosangue"] = {
37062,
},
["Carcassa di Trachela"] = {
37065,
},
["Illusione da Elfo del Sangue"] = {
37096,
160331,
},
["Travestimento"] = {
37097,
},
["Potenza Maggiore"] = {
291068,
},
["Campo Magnetico"] = {
37136,
},
["Caricamento Cristallo"] = {
37172,
},
["Penetrazione dell'Armatura"] = {
37173,
},
["Danni Magici"] = {
37197,
},
["Decapitatore"] = {
37208,
},
["Energizzato"] = {
38553,
},
["Consumo Cristallo"] = {
37221,
37320,
37322,
37323,
},
["Eruzione Benefica Migliorata"] = {
298690,
},
["Recita Dannazione"] = {
37236,
},
["Recupero del Mana"] = {
37247,
},
["Interruzione Rituale"] = {
37285,
38482,
},
["Monile delle Forme Druidiche"] = {
37336,
},
["Convertitore di Potenza"] = {
37346,
},
["Misuratore di Frequenze Oscillanti"] = {
37390,
},
["Assalto dell'Ombra"] = {
253323,
},
["Evocazione: Araldo del Corvo"] = {
37426,
},
["Gemme di Mana Migliorate"] = {
37447,
},
["Cure"] = {
1223190,
},
["Lenti Spiritate"] = {
37468,
37495,
39841,
},
["Attrazione dell'Anima"] = {
37475,
},
["Tiri Migliorati"] = {
37507,
},
["Lame Rotanti"] = {
279581,
},
["Urlo di Battaglia Migliorato"] = {
37536,
},
["Marchio della Luce"] = {
1250582,
},
["Modulazione Fase Temporale"] = {
37573,
},
["Flagello degli Illidari"] = {
37649,
},
["Rigenerazione Mana Bonus"] = {
37655,
49622,
},
["Condensatore Fulminante"] = {
37657,
},
["Elisir delle Ombre"] = {
37678,
162358,
},
["Evocazione: Vilsegugio da Guardia"] = {
1269298,
},
["Ribasso di Guarigione"] = {
37705,
},
["Controlla Sterco"] = {
37822,
},
["Campo Magnetico Polarizzato"] = {
37830,
},
["Dissoluzione Anatema"] = {
37834,
},
["Pan Speziato"] = {
99512,
},
["Anello della Protezione Arcana"] = {
37855,
},
["Mantello dell'Evasione Arcana"] = {
37873,
},
["Benedizione della Fede"] = {
37877,
},
["Bracciali Cuorfiamma"] = {
37882,
},
["Guanti Cuorfiamma"] = {
37883,
},
["Veste Cuorfiamma"] = {
37884,
},
["Paracadute"] = {
55001,
},
["Versamento Sangue"] = {
37898,
50251,
},
["Trappola di Luce Multispettro"] = {
37899,
},
["Piazzamento Lancia"] = {
37904,
404841,
},
["Distruzione Libro"] = {
37906,
},
["Turbo"] = {
278864,
},
["Forgiatura Lama"] = {
37984,
},
["Sangue Ribollente"] = {
229102,
},
["Lanciarazzo"] = {
273417,
},
["Chiama Cavalcavento Kor'kron"] = {
38119,
},
["Lancio Chiave"] = {
38134,
},
["Creazione Travestimento"] = {
38156,
164321,
},
["Travestimento da Sovrintendente"] = {
38157,
},
["Cavalieri Implacabili"] = {
38164,
},
["Gira Banderuola Segna-Ventofatuo"] = {
38170,
},
["Evocazione: Spirito"] = {
38173,
272707,
},
["Rete per Draghetti Neri"] = {
38177,
},
["Scalda Stampo"] = {
38202,
},
["Apertura Saracinesca"] = {
38214,
},
["Chiama Cavaliere di Grifoni dei Granmartello"] = {
38249,
},
["Apertura Baule dell'Eclisse"] = {
38273,
},
["Melodia della Lama"] = {
38282,
},
["Destino Compiuto"] = {
38284,
},
["Benedizione di Santos"] = {
38290,
},
["Cure Continue"] = {
38299,
},
["Oscurità della Notte"] = {
38307,
},
["Conoscenza Dimenticata"] = {
38319,
},
["Trasformazione - Draghetto Nero"] = {
38318,
},
["Riduzione Minaccia Critica in Mischia"] = {
38326,
},
["Riduzione Minaccia Critica Magica"] = {
38327,
},
["Benedizione della Vita"] = {
38332,
},
["Ciondolo delle Benedizioni Infinite"] = {
38334,
},
["Posizionamento Incenso Cerimoniale"] = {
38336,
},
["Accensione Torcia dei Guerci Insanguinati"] = {
38345,
},
["Danni Magici Critici"] = {
38347,
},
["Inoculazione Mareale"] = {
280402,
},
["Fischietto di Huffer"] = {
38362,
},
["Aspirazione d'Essenza"] = {
40291,
101140,
244330,
},
["Posizionamento Carcassa"] = {
38439,
},
["Energizzazione Pomolo"] = {
38444,
},
["Maschera Antigas dei Vilfedeli"] = {
38448,
},
["Carcassa di Scorticatore"] = {
38453,
},
["Pettorale Corazzato della Guardiabrada"] = {
38473,
},
["Gambiere della Guardiabrada"] = {
38475,
},
["Elmo della Guardiabrada"] = {
38476,
},
["Pettorale Corazzato della Guardia dei Ghiacci"] = {
38477,
},
["Gambiere della Guardia dei Ghiacci"] = {
38478,
},
["Elmo della Guardia dei Ghiacci"] = {
38479,
},
["Critico di Eruzione Benefica Migliorato"] = {
38501,
},
["Occhio Congelato"] = {
38503,
},
["Protezione Naturale"] = {
38504,
},
["Polvere Soporifera di Nerocrine"] = {
38510,
},
["Probabilità Critica di Lampo di Luce Aumentata"] = {
38522,
},
["Essenza di Draco"] = {
38543,
},
["Persuasione Marmotta"] = {
38544,
},
["Furtività Migliorata"] = {
38552,
},
["Assorbimento Occhio di Grillok"] = {
38554,
},
["Piuma per Esorcismo"] = {
38606,
},
["Metapiuma - Crea Piuma per Esorcismo"] = {
38612,
},
["Sfera di Grishna - Crea Piuma per Esorcismo"] = {
38613,
},
["Creazione Campione di Telaluna Primordiale"] = {
38614,
},
["Sintonizzazione"] = {
38707,
254714,
373966,
},
["Verga della Purificazione"] = {
38736,
},
["Vilfendente"] = {
265083,
},
["Chiave del Campo Collera"] = {
38746,
},
["Forza di Neltharaku"] = {
38762,
},
["Apertura Gabbia di Vol Skith"] = {
38779,
},
["Totem dell'Invocazione dello Spirito"] = {
38780,
},
["Segnale del Druido"] = {
38782,
},
["Apertura Catene di Zuluhed"] = {
38790,
},
["Mortaio Giocattolo Radiocomandato"] = {
38842,
},
["Totem dell'Attrazione dei Globi"] = {
38862,
},
["Costine dei Mok'Nathal"] = {
38867,
},
["Serpente Croccante"] = {
38868,
},
["Voracità"] = {
345595,
},
["Sblocco Arcano"] = {
1226724,
},
["Pozione di Vil Rigenerazione"] = {
38908,
38962,
},
["Interferenza Mentale"] = {
38915,
},
["Vil Mana"] = {
38929,
},
["Elisir della Vil Forza"] = {
38954,
38960,
},
["Pozione di Vil Mana"] = {
38961,
},
["Sfida dell'Orda"] = {
39010,
},
["Ondata d'Ombra"] = {
215089,
},
["Cristallo delle Ombre Profonde"] = {
39094,
},
["Attivazione Richiamo della Presenza Fatua"] = {
39105,
},
["Marchio di Vashj"] = {
320291,
},
["Stivale Rotante"] = {
40742,
},
["Piazzamento Totem"] = {
39161,
},
["[DND]Rescue Wyvern"] = {
39163,
},
["Alino"] = {
39181,
},
["Piazzamento Reliquia"] = {
39183,
},
["Torcia Sha'tari"] = {
39189,
},
["Vilcannone del Portale della Morte"] = {
39219,
},
["Richiamo di Rexxar"] = {
39223,
},
["Richiamo di Nerocrine"] = {
39224,
},
["Evocazione: Antichi Boscovivo"] = {
39226,
},
["Bussola Argussiana"] = {
39228,
},
["Tamburo Battente"] = {
39238,
39246,
},
["Evocazione: Drago Non Morto"] = {
39239,
},
["Evocazione: Zeppit"] = {
39242,
},
["Talbuk Cavalcabile di Cobalto"] = {
39315,
},
["Talbuk Cavalcabile Oscuro"] = {
39316,
},
["Talbuk Cavalcabile d'Argento"] = {
39317,
},
["Talbuk Cavalcabile Beige"] = {
39318,
},
["Talbuk Cavalcabile Bianco"] = {
39319,
},
["Tempesta Tonante"] = {
372532,
397265,
397266,
397267,
},
["Perle della Preghiera"] = {
39371,
},
["Aura della Crociata"] = {
39438,
39440,
},
["Aura dell'Ira"] = {
39442,
},
["Aura della Vendetta"] = {
39444,
},
["Aura della Follia"] = {
39446,
},
["Draenite d'Ombra Velata"] = {
39466,
},
["Spessartina Luminosa Mortale"] = {
39467,
},
["Occhio Notturno Velato"] = {
39470,
},
["Topazio Nobile Mortale"] = {
39471,
},
["Chiama Salandria"] = {
39478,
},
["Chiama Dornaa"] = {
39479,
},
["Mazzo delle Benedizioni"] = {
39480,
},
["Mazzo delle Tempeste"] = {
39481,
},
["Mazzo delle Furie"] = {
39483,
},
["Mazzo della Follia"] = {
39484,
},
["Stratagemma dei Linguamorta"] = {
39527,
},
["Elisir della Fermezza Maggiore"] = {
39625,
},
["Elisir della Terra"] = {
39626,
39637,
},
["Elisir della Saggezza Draenoriana"] = {
39627,
},
["Elisir della Scorza d'Acciaio"] = {
39628,
39639,
},
["Evocazione: Carro Giocattolo Goblin"] = {
39681,
},
["Evocazione: Carro Giocattolo Gnomesco"] = {
39684,
},
["Spinello Cremisi Ardito"] = {
39705,
},
["Spinello Cremisi Delicato"] = {
39706,
},
["Wolpertinger"] = {
39709,
},
["Spinello Cremisi Brillante"] = {
39711,
},
["Occhio di Leone Scaltro"] = {
39713,
},
["Spinello Cremisi Sfolgorante"] = {
39714,
},
["Zaffiro Empireo Solido"] = {
39715,
},
["Zaffiro Empireo Sfavillante"] = {
39716,
},
["Zaffiro Empireo Tempestoso"] = {
39718,
},
["Occhio di Leone Liscio"] = {
39720,
},
["Zaffiro Empireo Rigido"] = {
39721,
},
["Occhio di Leone Mistico"] = {
39724,
},
["Ametista Cantombroso Assoluta"] = {
39727,
},
["Ametista Cantombroso Mutevole"] = {
39728,
},
["Ametista Cantombroso Eterna"] = {
39731,
},
["Pietrapira Incisa"] = {
39733,
},
["Pietrapira Possente"] = {
39734,
},
["Ametista Cantombroso Scintillante"] = {
39736,
},
["Ametista Cantombroso Velata"] = {
39737,
},
["Pietrapira Mortale"] = {
39738,
},
["Smeraldo Brumarino Regale"] = {
39739,
},
["Smeraldo Brumarino Radioso"] = {
39740,
},
["Ametista Cantombroso Purificata"] = {
39741,
},
["Smeraldo Brumarino Scheggiato"] = {
39742,
},
["Potenzia Vista"] = {
39750,
},
["Richiamo del Falcorosso Cenariano"] = {
39793,
},
["Manta Fatua Cavalcabile Verde"] = {
39798,
},
["Manta Fatua Cavalcabile Rossa"] = {
39800,
},
["Manta Fatua Cavalcabile Viola"] = {
39801,
},
["Manta Fatua Cavalcabile d'Argento"] = {
39802,
},
["Manta Fatua Cavalcabile Blu"] = {
39803,
},
["Rete per Falchirossi"] = {
39810,
},
["Carica Esplosiva dei Guardacieli"] = {
39844,
},
["Bobina di Fusione"] = {
39895,
},
["Aria di Casa"] = {
39937,
},
["Lancio Spina"] = {
39948,
69466,
},
["Diamante Terra Tempestosa Implacabile"] = {
39961,
},
["Diamante Fuoco Celeste Tonante"] = {
39963,
},
["Granata di Gelo"] = {
39965,
},
["Barilotto di Birra degli Ogre di Spinaguzza"] = {
39980,
},
["Stivali delle Anime Incatenate"] = {
39997,
},
["Gambiere Rinforzate delle Anime Incatenate"] = {
40001,
},
["Cintura Foderata delle Anime Incatenate"] = {
40002,
},
["Mocassini dell'Anima Redenta"] = {
40003,
},
["Polsiere Foderate dell'Anima Redenta"] = {
40004,
},
["Gambali Foderati dell'Anima Redenta"] = {
40005,
},
["Cinturone dell'Anima Redenta"] = {
40006,
},
["Pianelle Guardianima"] = {
40020,
},
["Bracciali Guardianima"] = {
40021,
},
["Gambiere Guardianima"] = {
40023,
},
["Cinturone Guardianima"] = {
40024,
},
["Stivali d'Ombracciaio"] = {
40033,
},
["Bracciali d'Ombracciaio"] = {
40034,
},
["Schinieri d'Ombracciaio"] = {
40035,
},
["Cinturone d'Ombracciaio"] = {
40036,
},
["Introspezione"] = {
307531,
},
["Mantello della Fine della Notte"] = {
40060,
},
["Evocazione: Dio dei Corvi"] = {
40098,
},
["Unione"] = {
176482,
176483,
176484,
176485,
176486,
176487,
176488,
176489,
176490,
176491,
176934,
1276358,
},
["Pugno Fuso"] = {
163762,
},
["Lancio Bomba"] = {
40160,
71024,
89892,
},
["Evocazione: Feticcio"] = {
40164,
},
["Ceneri di Al'ar"] = {
40192,
},
["Possiedi Demone"] = {
40309,
},
["Fortunello"] = {
40319,
40405,
},
["Canto di Vim'gol"] = {
40328,
},
["Increased Stun Resist +10%"] = {
40386,
},
["Ribasso del Corvo"] = {
40389,
},
["Braci di Azzinoth"] = {
40393,
244193,
},
["Meditazione Profonda"] = {
40402,
},
["Scudo del Difensore di Illidan"] = {
40407,
},
["Indistruttibile"] = {
244292,
},
["Monile del Sacerdote Livello 6"] = {
40438,
},
["Monile del Druido Livello 6"] = {
40442,
},
["Benedizione di Cenarius"] = {
420830,
},
["Vigore del Difensore"] = {
40464,
244189,
},
["Monile del Guerriero Livello 6"] = {
40458,
},
["Monile del Ladro Livello 6"] = {
40460,
},
["Monile dello Sciamano Livello 6"] = {
40463,
},
["Servi Montone Avvelenato"] = {
40468,
},
["Monile del Paladino Livello 6"] = {
40470,
},
["Monile da Mischia del Tempio Nero"] = {
40475,
},
["Monile dello Stregone Livello 6"] = {
40478,
},
["Monile del Mago Livello 6"] = {
40482,
},
["Monile del Cacciatore Livello 6"] = {
40485,
},
["Imp in una Bottiglia (Oggetto)"] = {
40527,
},
["Picnic"] = {
40530,
},
["Creazione Cristallo Focalizzante Caricato"] = {
40548,
},
["Banana"] = {
40549,
},
["Tonico Instabile del Bandito"] = {
40567,
},
["Tonico Instabile dell'Anziano"] = {
40568,
},
["Tonico Instabile della Bestia"] = {
40572,
},
["Tonico Instabile del Medico"] = {
40573,
},
["Tonico Instabile del Soldato"] = {
40575,
},
["Tonico Instabile dell'Occultista"] = {
40576,
},
["Willy"] = {
40613,
},
["Egbert"] = {
40614,
},
["Nocciolina"] = {
40634,
},
["Raggio Arcano"] = {
225826,
},
["Riflessi Affinati"] = {
40729,
},
["Infusione di Cristallo Apexis"] = {
40744,
40747,
40748,
40749,
40752,
40753,
40754,
40755,
40756,
40757,
},
["Scaglie Cucite"] = {
40764,
40765,
40766,
40767,
},
["Alleato Alafatua"] = {
40811,
40815,
},
["Evocazione: Portale dell'Esilio"] = {
40817,
},
["Cattura"] = {
40856,
317224,
332571,
365846,
1231088,
1280652,
},
["Richiamo del Falcorosso di Arthorn"] = {
40889,
},
["Diretto"] = {
454883,
470696,
},
["Bacchetta del Gelo di Malister"] = {
40969,
},
["Bonus alla Guarigione"] = {
40971,
},
["Petardi di Feknut"] = {
40978,
},
["Puzzetta"] = {
40990,
},
["Succo di Terocone Arricchito"] = {
41031,
},
["Bracciali di Rapidacciaio"] = {
41132,
},
["Spallacci di Rapidacciaio"] = {
41133,
},
["Bracciali dell'Alba d'Acciaio"] = {
41134,
},
["Spallacci dell'Alba d'Acciaio"] = {
41135,
},
["Lancio Pugnale"] = {
177273,
},
["Bracciali della Vita Rinnovata"] = {
41156,
},
["Spalletti della Vita Rinnovata"] = {
41157,
},
["Bracciali dell'Assalto Rapido"] = {
41158,
},
["Spallacci dell'Assalto Rapido"] = {
41160,
},
["Bracciali dei Riflessi Fulminei"] = {
41161,
},
["Spallacci dei Riflessi Fulminei"] = {
41162,
},
["Manette della Terra Vivente"] = {
41163,
},
["Spallacci della Terra Vivente"] = {
41164,
},
["Maldestro Travestimento Arakkoa"] = {
41181,
},
["Bracciali del Pensiero Veloce"] = {
41205,
},
["Coprispalle del Pensiero Veloce"] = {
41206,
},
["Polsiere della Cura Rapida"] = {
41207,
},
["Coprispalle della Cura Rapida"] = {
41208,
},
["Colonia Bruta"] = {
41233,
},
["Teletrasporto: Tempio Nero"] = {
41234,
1248491,
},
["Cristallo Focalizzante Caricato"] = {
41237,
},
["Signore dei Corvi"] = {
41252,
},
["Intento di Aviana"] = {
41260,
},
["Volontà di Aviana"] = {
41262,
},
["Cannone dell'Anima"] = {
41291,
},
["Statuetta Preistorica"] = {
41301,
},
["Infuso Blu"] = {
41304,
},
["Infuso Rosso"] = {
41306,
},
["Rilascia Lucilla"] = {
41423,
},
["Calderone della Difesa dall'Arcano Maggiore"] = {
41443,
},
["Calderone della Difesa dal Fuoco Maggiore"] = {
41494,
},
["Calderone della Difesa dal Gelo Maggiore"] = {
41495,
},
["Calderone della Difesa dalla Natura Maggiore"] = {
41497,
},
["Calderone della Difesa dall'Ombra Maggiore"] = {
41498,
},
["Draco Alafatua d'Onice"] = {
41513,
},
["Draco Alafatua di Zaffiro"] = {
41514,
},
["Draco Alafatua di Cobalto"] = {
41515,
},
["Draco Alafatua Viola"] = {
41516,
},
["Draco Alafatua Veridiano"] = {
41517,
},
["Draco Alafatua Violaceo"] = {
41518,
},
["Potenza Suprema di Shattrath"] = {
41611,
},
["Rigenerazione Vigorosa di Shattrath"] = {
41610,
},
["Assalto Implacabile di Shattrath"] = {
41608,
},
["Fortificazione di Shattrath"] = {
41609,
},
["Rete per Wolpertinger"] = {
41621,
},
["Utilizzo Boccale della Festa della Birra Pieno"] = {
41921,
41943,
41944,
41945,
41946,
},
["Raggio di Dispersione degli Elekk"] = {
41985,
},
["Furia delle Onde"] = {
42083,
},
["Cavaliere Senza Testa - Spegni Fuoco (con Missile)"] = {
42114,
},
["Cavaliere Senza Testa - Crea Nodo Fuoco"] = {
42118,
},
["Cavaliere Senza Testa - Accendi Fuoco"] = {
42132,
},
["Occhiali a Raggi X"] = {
42156,
43944,
54844,
},
["Polvere Riflettente"] = {
42169,
},
["Protezione"] = {
53763,
74207,
74234,
},
["Pranzo per Kyle"] = {
42222,
},
["Attrezzatura da Immersione Riparata"] = {
42275,
},
["Recupera Relitto"] = {
42287,
},
["Monile PvP"] = {
42292,
},
["Combina Appunti dei Totem Truce"] = {
42301,
},
["Lancio Secchio"] = {
42340,
257171,
},
["Apertura Gabbia di Zoccolo Nero"] = {
42323,
},
["Cattura Raptor"] = {
42325,
},
["Secchio d'Acqua"] = {
42336,
},
["Esca per Raptor"] = {
42338,
},
["Lancio Teschio"] = {
276057,
334786,
},
["Brucia Accampamento Corno Furente"] = {
42356,
},
["Costume da Murloc"] = {
42365,
190824,
},
["Teschio Vudù"] = {
42383,
},
["Deposita Corona"] = {
42390,
},
["Lancio Alcolico"] = {
42391,
},
["Esplosivi di Petrov"] = {
42406,
},
["Posizionamento Totem"] = {
42411,
56765,
74994,
75089,
75090,
75091,
118330,
118527,
},
["Richiamo Spiriti"] = {
42418,
},
["Bevi!"] = {
42436,
},
["Pianta Totem Rubato"] = {
42452,
},
["Spegnimento Fiamme"] = {
74359,
103160,
},
["Folgora Melma se Energizzato"] = {
42489,
},
["Accensione Torcia Sfatastrega"] = {
42521,
},
["Has Brewfest Mug"] = {
42533,
},
["Creazione Camuffamento"] = {
134731,
203449,
},
["Mantello dell'Oscurità"] = {
42546,
},
["Cuore di Don Julio"] = {
42558,
},
["Torcia Eterna"] = {
42564,
},
["Rosa di Kailee"] = {
42588,
},
["Sole Cremisi"] = {
42589,
},
["Stella Cadente"] = {
42590,
},
["Pietra di Lame"] = {
42591,
},
["Sangue di Ambra"] = {
42592,
},
["Aspetto dell'Eternità"] = {
42593,
},
["Zucca Malefica"] = {
42609,
},
["Colla di Pesce di Nat Pagle"] = {
42644,
},
["Spallacci di Rabbiacciaio"] = {
42662,
},
["Catena per Arma d'Adamantite"] = {
42687,
42688,
},
["Dinamite Infallibile di Duranello"] = {
42703,
},
["Frantumazione Oscura"] = {
220115,
},
["Corazza Foderata del Predatore dell'Ombra"] = {
42731,
},
["Pentola di Gumbo dei Goblin"] = {
42753,
},
["Gumbo dei Goblin"] = {
42760,
},
["Sedia da Pesca"] = {
42766,
},
["Rilascia Segugio Infetto"] = {
42769,
},
["Create Pumpkin Treats (stackable)"] = {
42775,
},
["Tigre Spettrale"] = {
42776,
},
["Tigre Spettrale Rapida"] = {
42777,
},
["Eco di Ymiron"] = {
42786,
43466,
},
["Nutrimento Segugio Infetto"] = {
42788,
},
["Cremazione Cadavere"] = {
42793,
45474,
48974,
58515,
85555,
122523,
136711,
194067,
},
["Marchio degli Illidari"] = {
42801,
},
["Corno dell'Invocatore dei Dragoni"] = {
42817,
},
["Apertura Gabbia di Gjalerbron"] = {
42822,
},
["Apertura Grande Gabbia di Gjalerbron"] = {
42836,
},
["In sella!"] = {
42924,
},
["Carnefice"] = {
42974,
},
["Smembramento Cadavere"] = {
43036,
},
["Fregio del Comando di Guardia dell'Ovest"] = {
43042,
},
["Cannocchiale"] = {
43051,
401432,
},
["Marchia Cannone"] = {
43076,
},
["Rotolo dell'Ascesa Vrykul"] = {
43089,
},
["Emblema degli Zoccolo Artico"] = {
43102,
},
["Fiala di Piaga"] = {
43115,
},
["Contenitore della Piaga di Falciaspettri"] = {
43157,
},
["Infusione dell'Anima"] = {
345806,
345807,
},
["Carne Infetta di Falciaspettri"] = {
43172,
},
["Prova Corno"] = {
43189,
},
["Piazzamento Carne di Montone"] = {
43209,
},
["Archibugio per Tiro al Bersaglio"] = {
43210,
},
["Combina Carne di Montone"] = {
43214,
},
["Evocazione: Segugio Infetto Braccatore"] = {
43232,
},
["Brucia Struttura"] = {
43233,
},
["Usa Segaossa di Grick"] = {
43286,
},
["Lancio Bottiglia"] = {
51661,
382038,
},
["Trova Pesci"] = {
43308,
},
["Insulto per Vrykul"] = {
43315,
},
["Tiro della Piaga"] = {
43333,
},
["Pendente di Lurielle"] = {
49624,
},
["Nucleo di Ghiaccio Incantato"] = {
43354,
},
["Richiamo della Bestia"] = {
136483,
},
["Travestimento da Worg"] = {
43369,
},
["Riempimento Bottiglia"] = {
43373,
43973,
},
["Miscela Sangue"] = {
43972,
},
["Miscela Sangue Vrykul"] = {
43375,
},
["Spruzzo Pestilenziale"] = {
43381,
},
["Intruglio Speciale di Peppy"] = {
43386,
},
["Assembla Abominio"] = {
43392,
},
["Bombe di Precisione di Battiori"] = {
43403,
},
["Creazione Libro delle Rune"] = {
43490,
},
["Talasite Stabile"] = {
43493,
},
["Creazione Runa Oscura"] = {
43521,
},
["Lancio Ghiaccio"] = {
56099,
},
["Spada Lunga di Rame Pesante"] = {
43549,
},
["Runa del Comando"] = {
49859,
},
["Vuoto"] = {
1244254,
1245052,
1253220,
},
["Disattivazione Rune"] = {
43666,
},
["Orso da Guerra Amani"] = {
43688,
},
["Compara Rune"] = {
43692,
},
["Dentone"] = {
43697,
},
["Fiatolordo"] = {
43698,
},
["Esca del Cappello da Pesca"] = {
43699,
128587,
},
["Zuppa di Pesceteschio"] = {
43707,
},
["Rimedio Diabolico"] = {
43710,
},
["Mojo della Follia"] = {
43712,
},
["Pelle Indurita"] = {
43713,
71586,
},
["Chiamata del Berserker"] = {
43716,
},
["Stufato di Kaliri"] = {
43718,
},
["Illuminato"] = {
1236652,
},
["Fantasia Demoniaca"] = {
43723,
},
["Zuppa Spirituale"] = {
43724,
},
["Elettrificato"] = {
43730,
},
["Rimozione Maledizione degli Amani"] = {
43732,
},
["Braciola Tempestosa"] = {
43758,
},
["Pinnarossa Arrostito"] = {
43761,
},
["Talbuk alla Diavola"] = {
43765,
},
["Rampino"] = {
268431,
291506,
458201,
},
["Integratore"] = {
43771,
142205,
},
["Crocchette alla Kibler"] = {
43772,
},
["Deliziosa Torta al Cioccolato"] = {
43779,
},
["Barile della Festa della Birra"] = {
43808,
},
["Talismano dello Spargisangue"] = {
43816,
},
["Talismano del Mojo Poderoso"] = {
43818,
},
["Lucidità Mentale"] = {
336067,
},
["Cure del Taumaturgo"] = {
43820,
},
["Talismano del Difensore Furente"] = {
43822,
},
["Gelidanima"] = {
43827,
},
["Martello del Vigore Virtuoso"] = {
43846,
},
["Risata del Cavaliere Senza Testa"] = {
43873,
},
["Controllo del Cristallo del Flagello"] = {
50133,
},
["Montone della Festa della Birra"] = {
43899,
},
["Montone della Festa della Birra Rapido"] = {
43900,
},
["Ippogrifo da Guerra Cenariano"] = {
43927,
},
["Esca Fresca di Barbi"] = {
43955,
},
["Talismano Piumato"] = {
43969,
},
["Morte per Mano dello Gnomo Vudù"] = {
43995,
98275,
},
["Utilizzo Lancia Arpioni Vrykul"] = {
44002,
},
["Propulsori"] = {
316042,
},
["Raccoglitore di Stelle"] = {
44010,
},
["Travestimento Pirata"] = {
44018,
},
["Trasporto Palla"] = {
44021,
},
["Fermezza Notevole"] = {
44055,
55915,
67596,
84960,
92223,
99714,
99737,
102438,
105144,
126697,
137211,
144129,
},
["Relay Race - Has Portable Keg"] = {
44066,
},
["Bevanda della Festa della Birra"] = {
44107,
44109,
44110,
44111,
44112,
44113,
44114,
44115,
44116,
65363,
69560,
69561,
},
["Essenza Cosmica Inferiore"] = {
44122,
},
["Essenza Cosmica Superiore"] = {
44123,
},
["Lancio del Razzo"] = {
46567,
},
["Macchina Volante Turbo"] = {
44151,
},
["Macchina Volante"] = {
44153,
},
["Rinfresco"] = {
44166,
57070,
57085,
57096,
57098,
57101,
57106,
57110,
57138,
57285,
57287,
57289,
57324,
57326,
57328,
57331,
57333,
57335,
57341,
57343,
57344,
57354,
57355,
57357,
57359,
57362,
57364,
57366,
57370,
57372,
58067,
59227,
64354,
95197,
104263,
104266,
104284,
104285,
104286,
104287,
104288,
104289,
104290,
104291,
104292,
104293,
104294,
104295,
104296,
124239,
124240,
124241,
124242,
124243,
124245,
124246,
124247,
124248,
124249,
125073,
125074,
125107,
125109,
125114,
125116,
128701,
130359,
130360,
130361,
130362,
130363,
130364,
130365,
130366,
130367,
130368,
130369,
130370,
130371,
130372,
131829,
142273,
142281,
142287,
145266,
145267,
145300,
145301,
145302,
145303,
148720,
148744,
148745,
148747,
148749,
160506,
160723,
160725,
160727,
160777,
160794,
160830,
160840,
160846,
160865,
160867,
160869,
160872,
160877,
160879,
160880,
160881,
160884,
160887,
160890,
160894,
160896,
160898,
160901,
160903,
167152,
174303,
174304,
174305,
174306,
174307,
174665,
177934,
180751,
180752,
180753,
180754,
180755,
180756,
188536,
188841,
193397,
201213,
201329,
201331,
201333,
201335,
201349,
225607,
225608,
225609,
225610,
225611,
225613,
225614,
225615,
225616,
225617,
230058,
232419,
232493,
232494,
257409,
257411,
257414,
257417,
257419,
257421,
257423,
257425,
272818,
286124,
288073,
288076,
294361,
296453,
297042,
297043,
297044,
297045,
297050,
308431,
308435,
308475,
308489,
308505,
308507,
308510,
308515,
308521,
308526,
382218,
382221,
382222,
382223,
382224,
382225,
382226,
382227,
382228,
382229,
382237,
382239,
382240,
382241,
382242,
382243,
382250,
382252,
382312,
398453,
403012,
428639,
428654,
428657,
454087,
454149,
454495,
455318,
455368,
456405,
456409,
456968,
457136,
457282,
457286,
457287,
457288,
457289,
457290,
457291,
457292,
457293,
457294,
457295,
457296,
457297,
457298,
457299,
457300,
473166,
1219187,
1227060,
1232246,
1232249,
1232250,
1232251,
1232252,
1232253,
1232256,
1232257,
1232481,
1232483,
1232484,
1232485,
1232486,
1232487,
1232488,
1232489,
1232901,
1232902,
1232903,
1232905,
1232906,
1232907,
1232908,
1232909,
1232910,
1232913,
1232914,
1232915,
1232916,
1232917,
1232919,
1232925,
1232926,
1232927,
1232928,
1269305,
},
["Jack Lanternato!"] = {
44212,
},
["Has Large Jack-o'-Lantern LOOT"] = {
44245,
},
["Tubo per Respirare"] = {
50002,
},
["Boa di Segnalazione"] = {
208890,
},
["Urlo Psichico Migliorato"] = {
44297,
},
["Assalto del Crociato Migliorato"] = {
44300,
},
["Reduced Blink GCD"] = {
44301,
},
["Draco Fatuo Spietato"] = {
44744,
},
["Rilascio del Falcone"] = {
44323,
44407,
50019,
},
["Pachiderma Rosa in Miniatura"] = {
44369,
},
["Robot di Riparazione 110G"] = {
44389,
44391,
},
["Oscuramento"] = {
219694,
},
["Zuppa di Zannapiatta"] = {
44438,
},
["Pesce Tropicale Saporito"] = {
44454,
},
["Pozione del Sommozzatore"] = {
44467,
},
["Salute Vigorosa"] = {
44492,
},
["Raccolta"] = {
44506,
218934,
262151,
278104,
291485,
301161,
474631,
1315312,
1315317,
1315318,
1315319,
},
["Versatilità Eccezionale"] = {
44510,
74231,
74237,
},
["Assalto Superiore"] = {
44513,
44575,
60763,
},
["Spezzaghiaccio"] = {
44524,
},
["Fermezza Superiore"] = {
44528,
},
["Alcol dei Ferroscuro"] = {
44540,
},
["Intelletto Eccezionale"] = {
44555,
},
["Protezione Vitale"] = {
44576,
},
["Potenza Minore"] = {
44582,
},
["Vitalità Superiore"] = {
44584,
},
["Armatura Eccezionale"] = {
44588,
},
["Schivata Pregevole"] = {
44591,
74229,
},
["Potenza Magica Eccezionale"] = {
44592,
44629,
},
["Malflagello"] = {
44595,
},
["Detonazione Superiore"] = {
44612,
},
["Calcaghiacci"] = {
60623,
},
["Ammazzagiganti"] = {
44621,
},
["Attributi Eccellenti"] = {
44623,
},
["Milite"] = {
44625,
},
["Ferocia Superiore"] = {
44630,
},
["Agilità Eccezionale"] = {
44633,
},
["Potenza Magica Superiore"] = {
44635,
62948,
},
["Renna Volante"] = {
44655,
},
["Fiocchi di Neve"] = {
44755,
},
["Rinforzi per Guanti"] = {
44769,
},
["Diamante Fuoco Celeste Caotico"] = {
44794,
},
["Lancio Palla"] = {
110557,
465265,
},
["Consumo Cibo"] = {
213306,
213392,
276030,
455289,
},
["Apparecchio Fasico di Bash'ir"] = {
44856,
},
["Fiammella Vivente"] = {
44879,
},
["Ammaliamento Devastatore"] = {
44881,
},
["Vilaspiratore"] = {
44937,
},
["Piazzamento Bandiera Privata"] = {
44942,
},
["Giacca di Grande Inverno Verde"] = {
44950,
},
["Stivali di Grande Inverno"] = {
44953,
},
["Giacca di Grande Inverno Rossa"] = {
44958,
},
["Missione - Giornaliera Pozzo Solare - Cristallo Difensivo Credit"] = {
44969,
},
["Conversione Avvistatore"] = {
44997,
},
["Bevanda della Festa"] = {
45019,
45020,
},
["Sidro Brulé"] = {
45022,
},
["Impala Emissario"] = {
45030,
},
["Teletrasporto della Legione"] = {
45038,
},
["Circolo del Potere"] = {
45042,
},
["Pozione dell'Alchimista Pazzo"] = {
45051,
45061,
},
["Disprezzo"] = {
45354,
},
["Aumento del Dolore"] = {
45054,
},
["Manovre Evasive"] = {
45057,
},
["Ricettacolo dei Naaru"] = {
45059,
45064,
},
["Cariche Arcane"] = {
45072,
},
["Sporofago Piccino"] = {
45082,
},
["Picnic Romantico"] = {
45094,
},
["Globo del Controllo del Murloc"] = {
45109,
},
["Quest - Sunwell Daily - Ship Bombing Run Bomb"] = {
45115,
},
["Sacca di Molte Pelli"] = {
45117,
},
["Gallina a Reazione"] = {
45125,
},
["Aquilone a Forma di Drago"] = {
45127,
},
["Lancio Zeppelin di Carta"] = {
45129,
65357,
},
["Zeppelin di Carta"] = {
45131,
},
["Lancio Girocottero di Carta"] = {
45133,
},
["Girocottero di Carta"] = {
45135,
},
["Creazione Aeroplanino di Carta"] = {
45136,
},
["Purifica Armamento di Ata'mal"] = {
45149,
},
["Lancio Fuochi d'Artificio"] = {
45153,
},
["Maiale d'Oro"] = {
45174,
},
["Maiale d'Argento"] = {
45175,
},
["Campiona Linea di Faglia"] = {
45191,
},
["Lame d'Ombra"] = {
253263,
},
["Guscio di Lumaca Vuoto"] = {
45274,
},
["Travestimento di Ricambio del Re Mrgl-Mrgl"] = {
45278,
},
["Restituzione Manufatto"] = {
45323,
},
["Item - T7 Melee Trinket Base"] = {
45355,
},
["Elisir di Baccasangue"] = {
45373,
},
["Soffio di Fiamma di Mezza Estate"] = {
45385,
},
["Olio dell'Arma Benedetta"] = {
45395,
},
["Olio dell'Arma Virtuosa"] = {
45397,
},
["Calcolo Letture Sismiche"] = {
45414,
},
["Piedi delle Fiamme"] = {
45416,
},
["Pioggia di Fiori Estivi"] = {
45417,
},
["Danza del Fuoco"] = {
45418,
},
["Braciere delle Fiamme Danzanti"] = {
45426,
},
["Apertura Prigione Arcana"] = {
45441,
46760,
},
["Ira della Luce"] = {
208011,
214858,
},
["Amuleto dell'Incantatore Osannato del Pozzo Solare"] = {
45481,
},
["Amuleto dell'Assaltatore Osannato del Pozzo Solare"] = {
45482,
},
["Amuleto del Difensore Osannato del Pozzo Solare"] = {
45483,
},
["Amuleto del Guaritore Osannato del Pozzo Solare"] = {
45484,
},
["Posizionamento Carica di Profondità di Nitronite"] = {
45503,
},
["Liberazione Spirito di Kaskala"] = {
45504,
},
["Completa Rituale dell'Antenato"] = {
45536,
},
["Benda Pesante di Telafredda"] = {
45546,
},
["Stufato d'Orca Succulento"] = {
45547,
},
["Grigliata Mista"] = {
57301,
},
["Megacosciotto di Mammut"] = {
45555,
},
["Controfiletto di Zannapiatta"] = {
45556,
},
["Polpettone di Verme Speziato"] = {
45557,
},
["Cosciotto di Worg Carbonizzato"] = {
45558,
},
["Megasalsiccia di Rinoceronte"] = {
45559,
},
["Dragonetto Nordico al Cartoccio"] = {
45567,
},
["Salmone Scoppiettante"] = {
45568,
},
["Trancio di Manta Imperiale"] = {
45570,
},
["Ragnolo Blu alle Spezie"] = {
45571,
},
["Lancio Granata Gnomesca"] = {
45583,
},
["Essenza Primordiale di Imperean"] = {
45594,
},
["Feticcio di Kaganishu"] = {
45606,
},
["Catene Arcane"] = {
45611,
},
["Mantello del Flagello"] = {
45614,
},
["Ago Neurale"] = {
45634,
},
["Piazzamento Totem della Saggia Aeire"] = {
45653,
},
["Fulminatore Riducente Prototipo Super Avanzato di Crafty"] = {
51912,
},
["Utilizzo Torcia Tuskarr"] = {
45692,
},
["Birra di Capitan Rumsey"] = {
45694,
45695,
},
["Lenza di Verargento"] = {
45697,
},
["Chiamata del Vecchio Marinaio"] = {
45703,
},
["Lancio Fiore di Terra"] = {
45729,
},
["Amo Affilato"] = {
45731,
},
["Camuffamento da Orco Cantaguerra"] = {
45759,
},
["Cristallo del Vuoto Distrutto"] = {
45765,
},
["Infusione d'Ombra"] = {
251587,
},
["Lancio Detonatore dello Scudo di Beryl"] = {
45780,
},
["Apertura Gabbia del Flagello"] = {
45807,
},
["Semi Purificatori di Alta Mesa"] = {
45834,
},
["Polvere Inibitoria di Bixie"] = {
45835,
},
["Rilevazione Depressione"] = {
45853,
},
["Fiammetta Rovente"] = {
45890,
},
["Apertura Ninnolo"] = {
45932,
45933,
},
["Evocazione: Alluvius"] = {
45942,
},
["Avverti Alleanza"] = {
45958,
},
["Iniezione Rimaledicente"] = {
45980,
},
["Raccolta del Petrolio"] = {
45990,
},
["Rovina di Sporasangue"] = {
45995,
46010,
},
["Oscurità"] = {
184902,
361628,
397309,
397310,
397311,
},
["Evocazione: Tremazinga"] = {
46017,
},
["Riprogrammazione"] = {
46023,
},
["Visione Virtuosa"] = {
46078,
},
["Piazzamento Pelliccia Finta"] = {
46085,
},
["Visori Ultraguaritori XT68"] = {
46106,
},
["Visori della Giustizia 3000"] = {
46107,
},
["Lente Curapotente 9000"] = {
46108,
},
["Visori a Iperingrandimento"] = {
46109,
},
["Visori Primordio-Conformi"] = {
46110,
},
["Visori dell'Annientamento"] = {
46111,
},
["Visori Intagliati Fulminati"] = {
46112,
},
["Visori a Colpo Sicuro v3.0"] = {
46113,
},
["Occhiali della Mutilazione"] = {
46114,
},
["Visori di Korio Duro"] = {
46115,
},
["Visori Quadrupli X44"] = {
46116,
},
["Fede del Potere Forgiato"] = {
46122,
},
["Anello della Vita Fluente"] = {
46123,
},
["Vera di Korio Indurito"] = {
46124,
},
["Pendente del Fuoco Solare"] = {
46125,
},
["Amuleto della Vita Fluente"] = {
46126,
},
["Girocollo di Korio Indurito"] = {
46127,
},
["Mitene del Fuoco Solare"] = {
46128,
},
["Guanti della Luce Eterna"] = {
46129,
},
["Tonaca del Fuoco Solare"] = {
46130,
},
["Tonaca della Luce Eterna"] = {
46131,
},
["Guanti Lunghi di Cuoio del Sole"] = {
46132,
},
["Guanti della Fenice da Arciere"] = {
46133,
},
["Guanti del Vespro Immortale"] = {
46134,
},
["Guanti Solari di Scaglie Fatue"] = {
46135,
},
["Corazza Foderata di Cuoio del Sole"] = {
46136,
},
["Abbraccio della Fenice"] = {
46137,
},
["Carapace del Sole e dell'Ombra"] = {
46138,
},
["Corazza Foderata Solare di Scaglie Fatue"] = {
46139,
},
["Guanti Lunghi Benedetti dal Sole"] = {
46140,
},
["Guanti Feroci di Korio Duro"] = {
46141,
},
["Pettorale Corazzato Benedetto dal Sole"] = {
46142,
},
["Corazza Feroce di Korio Duro"] = {
46144,
},
["Biscotto per Mascotte"] = {
46168,
},
["Distruzione Rottami"] = {
46171,
},
["Razzo Fatuo X-51"] = {
46197,
},
["Razzo Fatuo X-51 X-TREME"] = {
46199,
},
["Distruzione Trappola per Mammut"] = {
46201,
},
["Generatore Meteorologico dei Goblin"] = {
46203,
},
["Occhiali Multifase"] = {
46273,
},
["Lettura Multifase"] = {
46281,
},
["Travestimento da Granchio"] = {
46337,
},
["Evocazione: Jenny"] = {
46338,
},
["Fondi Korio Indurito"] = {
46353,
},
["Rete Rinforzata"] = {
46361,
},
["Suona il Corno Cenariano"] = {
46368,
},
["Piazzamento Totem dell'Anima Ventosa"] = {
46379,
},
["Trattamento Pelle di Caribù"] = {
46387,
},
["Pietraurora Rapida"] = {
46403,
},
["Talasite Vigorosa"] = {
46405,
},
["Potere della Tempesta"] = {
46432,
},
["Dentino"] = {
46425,
},
["Chuck"] = {
46426,
},
["Liberazione Anima"] = {
46485,
},
["Attivazione Rifabbricatore"] = {
46547,
},
["Brucia Grano"] = {
46574,
},
["Mortefredda"] = {
46578,
},
["Rianimazione Cadavere"] = {
372826,
},
["Ninja Grenade [PH]"] = {
46590,
},
["Diamante Terra Tempestosa Perpetuo"] = {
46597,
},
["Cucciolo di Fenice"] = {
46599,
375084,
},
["Diamante Fuoco Celeste Cinereo"] = {
46601,
},
["Arpione del Draco"] = {
46607,
},
["Zampalesta Bianco"] = {
46628,
},
["Ghiaccio Spezzato"] = {
212525,
},
["Falce del Signore del Gelo"] = {
46643,
372331,
},
["Palla di Neve Enorme"] = {
46661,
},
["Kebab d'Orso"] = {
46684,
},
["Polpette d'Orso"] = {
46688,
},
["Stivali Razzo Extremi Leggeri"] = {
46697,
},
["Non Richiede Munizioni"] = {
46699,
},
["Rottura"] = {
46700,
},
["Fuoco Liquido di Elune"] = {
46770,
},
["Statuetta - Tartaruga Empirea"] = {
46775,
},
["Statuetta - Cinghiale di Korio"] = {
46776,
},
["Statuetta - Serpente Cremisi"] = {
46777,
},
["Statuetta - Pantera Cantombroso"] = {
46778,
},
["Statuetta - Albatros Brumarino"] = {
46779,
},
["Tartaruga Empirea"] = {
46780,
},
["Cinghiale di Korio"] = {
46782,
},
["Pantera Cantombroso"] = {
46784,
},
["Albatros Brumarino"] = {
46785,
},
["Attivazione Focalizzatore del Potere"] = {
46793,
},
["Quest - Borean Tundra - Set Explosives Cart"] = {
46797,
},
["Talasite Regale"] = {
46803,
},
["Lancio Macigno"] = {
47005,
55818,
},
["Ira di Elune"] = {
202911,
202916,
},
["Pura Morte di Shattrath"] = {
46837,
},
["Luce Accecante di Shattrath"] = {
46839,
},
["Bengala di Raelorasz"] = {
46849,
},
["Razzo Fuoco d'Artificio Rosso"] = {
47004,
},
["Ricostruisci Diario"] = {
47039,
},
["Assembla Gabbia"] = {
47042,
},
["Pietra Alchemica del Guardiano"] = {
47046,
},
["Pietra Alchemica dell'Occultista"] = {
47048,
},
["Pietra Alchemica del Redentore"] = {
47049,
},
["Pietra Alchemica dell'Assassino"] = {
47050,
},
["Smeraldo Brumarino Vigoroso"] = {
47053,
},
["Smeraldo Brumarino Stabile"] = {
47054,
},
["Pietrapira Sprezzante"] = {
47055,
},
["Occhio di Leone Rapido"] = {
47056,
},
["Chiave di Pietrarunica"] = {
47058,
},
["Teletrasporto per la Guglia Tellurica"] = {
47097,
},
["Evocazione: Immagine di Drakuru"] = {
47110,
},
["Totemico Luminoso"] = {
47129,
},
["Piazzamento Sismografo"] = {
47130,
},
["Completamento Missione"] = {
185907,
186143,
186169,
187300,
187316,
187317,
188386,
188490,
188753,
191660,
191692,
191693,
191694,
192238,
192693,
192697,
192698,
192700,
192704,
192707,
192712,
198172,
200877,
202733,
203855,
295644,
},
["Esca di Tu'u'gwar"] = {
47159,
},
["Conversione Golem"] = {
47166,
},
["Impala Leviroth"] = {
47170,
},
["Ardirabbia"] = {
47207,
},
["Infusione Runica"] = {
47215,
48846,
},
["Rabbia Schiumante"] = {
47217,
},
["Paracadute da Esercitazione di Frizzapistone"] = {
47228,
},
["Distruzione Lettera"] = {
47256,
},
["Evocazione: Lurido"] = {
47276,
},
["Raccolta Sangue Nero di Yogg-Saron"] = {
47291,
},
["Stendardo da Battaglia dei Cantaguerra"] = {
47304,
},
["Potente Carica Esplosiva"] = {
47305,
},
["Hai la Scura dell'Ancella della Birra"] = {
47331,
},
["Scura dell'Ancella della Birra"] = {
47371,
},
["Anello di Controllo della Linea di Faglia"] = {
47374,
},
["Benedizione di Kurun"] = {
47394,
},
["Apertura della Prigione di Anub'ar"] = {
47412,
},
["Evocazione: Calcaguerra Kor'kron"] = {
47423,
},
["Non Digeribile"] = {
47430,
},
["Cattura Discendente Jormungar"] = {
47431,
},
["Raccolta Sputo Corrosivo"] = {
47435,
},
["Evocazione: Membro della Tribù Tuskarr"] = {
47455,
},
["Amuleto di Controllo della Linea di Faglia"] = {
47469,
},
["Evocazione: Trivella"] = {
265404,
},
["Percepisci Demoni"] = {
47524,
},
["Corteccia dei Camminatori"] = {
47530,
},
["Estrazione di Potenza"] = {
47542,
},
["Dispersione"] = {
373016,
397275,
397276,
397278,
},
["Spezzarune di Gavrock"] = {
47604,
},
["Vaccinazione Selvatica"] = {
47627,
},
["Talismano di Controllo della Linea di Faglia"] = {
47634,
},
["Tempra Vigorosa"] = {
47672,
},
["Suona Gong"] = {
47701,
},
["Unione Empia"] = {
47702,
},
["Versa Gelo"] = {
47722,
},
["Pozzo Gravitazionale"] = {
89496,
},
["Tiro di Dadi"] = {
47770,
47776,
95214,
},
["Spara Neve"] = {
47778,
},
["Evocazione: Golem da Guerra"] = {
47794,
},
["Rabbia Enorme"] = {
47806,
},
["Concentrazione di Guarigione"] = {
47807,
},
["Velocità Superiore"] = {
47898,
74256,
},
["Salute Eccellente"] = {
47900,
},
["Vitalità dei Tuskarr"] = {
47901,
},
["Olio di Mana Eccezionale"] = {
47904,
},
["Evocazione: Golem da Guerra Carico"] = {
47910,
},
["Chiama Segatronchi di Xink"] = {
47919,
},
["Distruzione Nucleo Energetico"] = {
47935,
},
["Sangue di Loguhn"] = {
47970,
},
["Scopa Magica"] = {
47977,
},
["Apertura Gabbia di Dun Argol"] = {
47978,
},
["Cristallo della Sintonia della Linea di Faglia"] = {
48021,
},
["Cavalcatura del Cavaliere Senza Testa"] = {
48025,
},
["Elekk da Guerra Nero"] = {
48027,
},
["Evocazione: l'Ancella della Birra"] = {
48041,
68270,
101286,
178422,
},
["Evocazione: l'Ancella Nera della Birra"] = {
48042,
68271,
101285,
},
["Utilizzo Macchina Fotografica"] = {
48046,
},
["Infusione Offerta"] = {
48052,
},
["Piazzamento Offerta"] = {
50564,
121172,
},
["Evocazione: Offerta Infusa"] = {
48061,
},
["Travestimento da Sovrintendente del Ferro Runico"] = {
48064,
},
["Riscaldamento"] = {
273331,
},
["Pergamena del Richiamo"] = {
48129,
60320,
60321,
},
["Fiala di Morbo"] = {
48188,
},
["Analisi Energetica"] = {
48218,
},
["Mazzo dei Ladri"] = {
48221,
48234,
48235,
},
["Schiacciamento"] = {
313033,
},
["Mazzo delle Spade"] = {
48239,
48240,
48242,
48244,
},
["Ago Neurale Prototipo"] = {
48252,
},
["Ineluttabilità della Morte"] = {
441751,
441752,
},
["Contenitore di Ratti"] = {
48268,
},
["Frustino della Furia"] = {
48290,
},
["Evocazione: Grom'thar l'Araldo del Tuono"] = {
48328,
},
["Scimmiamento!"] = {
48332,
},
["Bombe dei Fabbri d'Assedio"] = {
48345,
},
["Vescica di Respiro di Tua'kea"] = {
48359,
},
["Evocazione: Grifone di Guardia Invernale"] = {
48388,
},
["Bastone e Carota"] = {
48401,
},
["Spirito della Competizione"] = {
48406,
},
["Essenza della Competizione"] = {
48408,
},
["Termiti della Famiglia Levine"] = {
48427,
},
["Acqua Incendiaria della Speziale"] = {
48455,
},
["Torcia Verdeggiante"] = {
48481,
},
["Ceneri di Vordrassil"] = {
48549,
},
["Ferro per Marchiare del Gran Esecutore"] = {
48603,
},
["Estrazione di Minerale Strano"] = {
48625,
},
["Lancio Arpione"] = {
70885,
87937,
},
["Specchio Magico della Banshee"] = {
48679,
},
["Pet Toy - Fetch Ball - Throw Ball"] = {
48650,
173368,
173388,
173409,
},
["Infusione Potenza"] = {
300968,
},
["Protezione Distruttiva"] = {
48711,
},
["Verga della Costrizione"] = {
48712,
},
["Guinzaglio per Mascotte"] = {
48722,
},
["Robot Teleguidato di Spezzaluce"] = {
48731,
},
["Primo Membro dei Rinforzi Pinnafredda"] = {
48739,
},
["Posizionamento Mina di Guardia Invernale"] = {
48741,
},
["Fiamma di Neltharion"] = {
48790,
},
["Rete da Lancio"] = {
48794,
66474,
77682,
},
["Iniettore Runico di Cure"] = {
48807,
67489,
},
["Rinnova Schermagliatore"] = {
48812,
},
["Uccisione"] = {
319926,
},
["Guarigione Gregario"] = {
48845,
},
["Furia Ferina"] = {
48848,
},
["Purezza di Guarigione"] = {
48855,
},
["Aura dei Dimenticati"] = {
48864,
},
["Grazia Fragrante"] = {
48865,
},
["Canto di Orik"] = {
48866,
},
["Ripetizione Impazzita"] = {
48867,
},
["Rapidità dell'Invocatore dei Cieli"] = {
48868,
48874,
},
["Caramella Piroclastica alla Cannella"] = {
48889,
},
["N.E.R.D."] = {
48890,
},
["Caramella Rinfrescante alla Menta Piperita"] = {
48891,
},
["Vilcaramello Gommoso"] = {
48892,
},
["Zevra Rapida"] = {
48954,
49322,
},
["Chiamata dell'Araldo del Vespro"] = {
140453,
},
["Sorriso Smagliante"] = {
49007,
},
["Visione del Passato"] = {
49097,
79586,
268209,
268370,
},
["Dardo Soporifero"] = {
49134,
286378,
465183,
474272,
1217095,
},
["Instabilità Perpetua"] = {
49163,
},
["Draco Fatuo Vendicativo"] = {
49193,
},
["Creazione Aria Eterna"] = {
49234,
},
["Creazione Fuoco Eterno"] = {
49244,
},
["Creazione Acqua Eterna"] = {
49245,
},
["Creazione Ombra Eterna"] = {
49246,
},
["Creazione Vita Eterna"] = {
49247,
},
["Creazione Terra Eterna"] = {
49248,
},
["Carota Selvatica Penzolante"] = {
49266,
},
["Spaventa Mustang delle Alture"] = {
49319,
},
["Evocazione: Draco di Smeraldo"] = {
49345,
},
["Posizionamento Ghianda di Rubino"] = {
49349,
},
["Telecomando del Meccanorazzo"] = {
49352,
},
["Kodo della Festa della Birra Cavalcabile"] = {
49378,
},
["Kodo della Festa della Birra Grande"] = {
49379,
},
["Evocazione: Draco d'Ambra"] = {
49461,
},
["Evocazione: Draco di Rubino"] = {
49462,
},
["Smaltimento della Sbornia"] = {
177784,
},
["Raffica d'Ombra"] = {
395758,
397673,
397675,
397677,
},
["Vista d'Aquila"] = {
49546,
},
["Penne di Artiglio dei Cieli"] = {
49566,
},
["Presa Mortale"] = {
361126,
397224,
397225,
397226,
},
["Semi dell'Ira Naturale"] = {
49587,
},
["Fumogeno del Guerriero"] = {
49625,
},
["Fumogeno del Sergente"] = {
49634,
},
["Redini del Grifone della Furia"] = {
49642,
},
["Scarpe da Completo"] = {
49677,
},
["Razzo Incendiario"] = {
246445,
273728,
},
["Mistura Sperimentale"] = {
49736,
},
["Granata dei Goblin con Propulsione a Razzo"] = {
49761,
},
["Visione di Zelig"] = {
49817,
},
["Usare il Telecomando di Birranera"] = {
49844,
},
["Clessidra dell'Eternità"] = {
49890,
60808,
},
["Commerciante d'Anime Etereo"] = {
49964,
},
["Taglio del Patto"] = {
50141,
},
["Occhiali da Sole Stravaganti"] = {
50009,
},
["Lascia Mummia"] = {
50032,
},
["Evocazione: Soldati Zucca"] = {
50070,
177944,
},
["Verga del Risveglio"] = {
50165,
},
["Sangue di Worg"] = {
50166,
},
["Sacca Botanica di Mycah"] = {
50194,
},
["Cosmetic - Right Hand Sparkle"] = {
50200,
},
["Sentiero di Illidan"] = {
50247,
},
["Lancia Avvelenata"] = {
205736,
},
["Dita Veloci"] = {
50261,
},
["Rapidità del Marinaio"] = {
50263,
},
["Lancio della Reliquia"] = {
50282,
},
["Ragnatela Appiccicosa"] = {
341750,
},
["Evocazione: Sfera da Ballo"] = {
50317,
},
["Controllo dell'Arpione Vrykul"] = {
50331,
},
["Combina Progetti del Golem"] = {
50342,
},
["Liquore Etereo"] = {
50369,
},
["Essenza Eterea Diluita"] = {
50425,
},
["Evocazione: Dominatore della Lega dei Draghi"] = {
50426,
},
["Legame Elementale dell'Acqua"] = {
50427,
},
["Area Antimagia"] = {
361629,
397306,
397307,
397308,
},
["Sfera dell'Essenza Eterea"] = {
50477,
},
["Collegamento con il Piano dell'Acqua"] = {
50632,
},
["Bolero da Mariachi"] = {
50644,
},
["Pantaloni da Mariachi"] = {
50647,
},
["Mojo Modificato"] = {
50706,
},
["Apple Crush"] = {
50749,
},
["Runa del Fato dell'Energia Primordiale"] = {
50781,
},
["Olio di Fegato di Murloc"] = {
50809,
},
["Squartamento Selvaggio"] = {
279527,
},
["Ratto di Zul'drak"] = {
50894,
},
["Protezioni di Jormungar"] = {
50901,
},
["Protezioni di Nerubiano"] = {
50902,
},
["Protezioni di Scaglie di Dragone"] = {
50913,
},
["Protezione della Bestia"] = {
50929,
},
["Protezioni di Pellefredda"] = {
60581,
},
["Protezioni di Scaglie Gelide"] = {
60582,
},
["Zaino da Viaggio del Mastro Bracconiere"] = {
50970,
},
["Sacco da Minatore di Mammut"] = {
50971,
},
["Cappello Selvaggio"] = {
55248,
},
["Elmo del Nord"] = {
55247,
},
["Cappello Comodo di Pelle di Procione"] = {
55246,
},
["Tiratore dalla Pelle Dura"] = {
55245,
},
["Noccamorbida Spaventato"] = {
50979,
},
["Impeto Titanico"] = {
278067,
},
["Ardibudella di Sulfuron"] = {
50986,
},
["Materia Oscura"] = {
65025,
},
["Pestatura"] = {
210219,
295356,
},
["Birra Nera"] = {
51010,
},
["Lancio Ingrediente"] = {
1276072,
},
["Disponibilità Radiciaccia"] = {
51047,
},
["Disponibilità Uovo di Aquila in Salamoia"] = {
51056,
},
["Disponibilità Guano Screziato"] = {
51058,
},
["Disponibilità Ala di Pipistrello Disidratata"] = {
51060,
},
["Disponibilità Scioltarello Stagionato"] = {
51063,
},
["Disponibilità Dente di Gargoyle Polverizzato"] = {
51065,
},
["Disponibilità Verme della Palude Fangosa"] = {
51068,
},
["Disponibilità Uovo di Ragno Puntuto"] = {
51070,
},
["Disponibilità Testa di Aringa Pelosa"] = {
51075,
},
["Disponibilità Sudore di Pirata Putrido"] = {
51078,
},
["Disponibilità Bottiglia d'Acqua della Corona di Ghiaccio"] = {
51080,
},
["Disponibilità Ali di Vespa"] = {
51082,
},
["Disponibilità Mojo Prismatico"] = {
51084,
},
["Disponibilità Artigli di Raptor"] = {
51086,
},
["Disponibilità Frutti di Ibisco"] = {
51088,
},
["Disponibilità Ghiaccio Bollente"] = {
51090,
},
["Disponibilità Artiglio di Drago Rimpicciolito"] = {
51092,
},
["Disponibilità Muco di Serpente Ghiacciato"] = {
51094,
},
["Disponibilità Mucosnaso Cristallizzato"] = {
51096,
},
["Disponibilità Cristalli di Basilisco Frantumati"] = {
51098,
},
["Disponibilità Cacciatroll"] = {
51101,
},
["Disponibilità Icore di Ragno Congelato"] = {
51104,
},
["Evocazione: Spirito di Coyote"] = {
51149,
},
["Posizionamento Cristalli del Cielo"] = {
51151,
},
["Lancia Matasse Ingarbugliate"] = {
51165,
},
["Evocazione: Goregek il Cacciatore di Pinomanto"] = {
51186,
},
["Evocazione: Dajik il Cacciatore di Vespe"] = {
51188,
},
["Evocazione: Zepik il Cacciatore di Gorloc"] = {
51189,
},
["Evocazione: Lafoo"] = {
51190,
},
["Evocazione: Jaloot"] = {
51191,
},
["Evocazione: Moodle"] = {
51192,
},
["Usa Incenso di Soo-Rahm"] = {
51210,
},
["Volontà Incrollabile"] = {
335629,
},
["Travestimento da Felcesabbia"] = {
51319,
},
["Spara RJR"] = {
51330,
},
["Scavo per il Tesoro"] = {
51333,
},
["Mazzata della S.P.R. & Co.!"] = {
51346,
51352,
},
["Mazzata della S.P.R. & Co."] = {
51349,
51359,
},
["Lancia Arpioni"] = {
51355,
},
["Slitta"] = {
51358,
},
["Lancio Granata"] = {
51381,
181987,
255011,
255248,
},
["Chiave di Cristallo Rituale"] = {
51404,
},
["Grande Orso da Battaglia"] = {
51412,
},
["Aura del Soffio Venefico"] = {
51414,
},
["Furia dei Cuorferoce"] = {
59755,
59818,
},
["Pugno di Ferro"] = {
134832,
},
["B.O.M.B.A. da Festa"] = {
51510,
},
["Gambiere Artiche Scure"] = {
51569,
},
["Corazza Artica Scura"] = {
51570,
},
["Bersaglio della Bandiera della Provocazione"] = {
51640,
},
["Indossa Briglie"] = {
51659,
},
["Piccola Manta Fatua"] = {
51716,
},
["Blasona Lama Runica"] = {
51737,
51769,
},
["Urla dei Morti"] = {
214798,
214817,
},
["Scarica Statica"] = {
245745,
},
["Anima Perduta"] = {
333801,
},
["Crescita Cristallina"] = {
196783,
},
["Complete Tenris Mirkblood Quest (ITEM)"] = {
51812,
},
["Tifone"] = {
91341,
144205,
371793,
},
["Protezione di Freya"] = {
51845,
},
["Nottola Vampirica"] = {
51851,
},
["Calcia Nass"] = {
51866,
},
["Baffo di Har'koa"] = {
51895,
},
["Fortuna dei Ferroscuro"] = {
51952,
},
["Erba da Pipa dei Ferroscuro"] = {
51953,
},
["Potere del Luppolo"] = {
51954,
},
["Infame Ubriacone"] = {
51955,
},
["Chiamata del Custode della Vita"] = {
51957,
},
["Teletrasporto: Zul'farrak"] = {
51958,
},
["Rete per Galline"] = {
51959,
},
["Offri Punch della Giungla"] = {
51962,
},
["Incenso del Tormentatore"] = {
51964,
},
["Travestimento del Flagello"] = {
51966,
},
["Melma Jormungar"] = {
51978,
},
["Sguardo Lungimirante"] = {
51985,
},
["Agente Mutante Etereo"] = {
52009,
},
["Evocazione: Ciotola"] = {
52023,
},
["Richiamo dell'Etimidiano"] = {
52066,
},
["Coltello di Ahunae"] = {
52090,
},
["Occhio di Lunacupa"] = {
132789,
},
["Rete per Pipistrelli"] = {
52151,
},
["Tuono"] = {
445822,
},
["Famoso Cappello di Don Carlos"] = {
52172,
},
["Calderone della Piaga Diluita"] = {
52227,
},
["Tempratura"] = {
1247244,
},
["Bastone Malefico di Quetz'lun"] = {
52251,
},
["Canalizzazione Malia"] = {
52252,
52389,
52487,
53102,
},
["Evocazione: Kartak"] = {
52276,
},
["Prendi Campione di Saliva"] = {
52308,
},
["Piazzamento Cariche"] = {
52315,
},
["Evocazione: Soo-Holu"] = {
52333,
},
["Rituale di Quetz'lun"] = {
52366,
},
["Piazzamento Carica di Nitronite"] = {
52410,
},
["Trasporto Bomba di Nitronite"] = {
52418,
66271,
},
["Deviazione"] = {
52420,
},
["Raffreddamento"] = {
279531,
},
["Dono del Falciatore"] = {
52481,
},
["Medaglione di Mam'toth"] = {
52596,
},
["Gelino"] = {
52615,
},
["Scudo del Vuoto"] = {
177268,
},
["Accelerazione"] = {
214120,
225125,
},
["Sfasamento Temporale"] = {
225138,
},
["Guaritore dal Maleficio Tiki"] = {
52655,
},
["Spada di Yara"] = {
52668,
},
["Cerimonia del Derviscio Tiki"] = {
52669,
},
["Tiki di Drek'maz"] = {
52673,
},
["Incanto Magico di Tiri"] = {
52674,
},
["Aura Scettro del Teletrasporto"] = {
52678,
},
["Mistura speciale di Noth"] = {
52697,
},
["Caricato Elettricamente"] = {
202887,
},
["Bracciali delle Anime Incatenate"] = {
52733,
},
["Pozione del Guaritore Oscuro"] = {
52741,
},
["Distorsione Temporale"] = {
327351,
},
["Assalto Persuasivo"] = {
52781,
},
["Chiave del Signore della Guerra Zol'Maz"] = {
52815,
},
["Vittoria"] = {
96908,
97121,
},
["Canzone d'Aria e d'Acqua"] = {
52892,
},
["Canzone di Purificazione"] = {
52941,
},
["Convocazione del Profeta di Akali"] = {
52956,
},
["Raccolta Acqua del Bacino del Sole"] = {
52963,
},
["Creazione Cuorsangue del Bacino del Sole"] = {
52967,
},
["Insanguina Lama di Rejek"] = {
52992,
},
["Bandiera del Duello"] = {
1269623,
},
["Corno della Fertilità"] = {
53020,
},
["Paracadute del Crociato"] = {
53031,
},
["Didgeridoo della Contemplazione"] = {
53038,
},
["Sbrogliabudella"] = {
53056,
},
["Bombapunta"] = {
53075,
},
["Trappola Instabile"] = {
53079,
},
["Trappola Intrappolante"] = {
53078,
},
["Mini Tyrael"] = {
53082,
},
["Lancio Esplosivi della S.P.R. & Co."] = {
53145,
},
["Disponibilità Bava di Ghoul"] = {
53146,
},
["Disponibilità Interiora di Abominio"] = {
53147,
},
["Disponibilità Cristallo del Morbo"] = {
53149,
},
["Richiamo della Progenie del Gelo"] = {
53173,
},
["Apocalisse"] = {
202618,
214839,
},
["Energia Instabile"] = {
230236,
},
["Granata di Saronite"] = {
54466,
},
["Cristallo della Presa Congelata"] = {
53279,
},
["Cristallo del Violento Temporale"] = {
53286,
},
["Cristallo dell'Energia Instabile"] = {
53287,
},
["Teschio Fantasma"] = {
53316,
},
["Lancio Esca per Lupi"] = {
53326,
},
["Forza dei Cuorferoce"] = {
53355,
},
["Potere dei Grandi"] = {
53371,
},
["Birra Forte dei Birratuono"] = {
53373,
},
["Mescola la Forza Segreta dei Cuorferoce"] = {
53392,
},
["Energizzazione Cristallo Lucidato"] = {
53416,
},
["Chitascia d'Arcanite"] = {
53440,
},
["WotLK Prologue Frozen Shade Summon Aura"] = {
53459,
},
["Freddo Pungente"] = {
334678,
},
["Infusione di Luce"] = {
251479,
},
["Guizzo"] = {
259758,
288006,
1272852,
},
["Elisir dell'Ira"] = {
53746,
},
["Elisir della Versatilità"] = {
53747,
},
["Forza Vigorosa"] = {
53748,
74254,
},
["Elisir del Guru"] = {
53749,
},
["Pozione dell'Alchimista Matto"] = {
53750,
},
["Elisir della Fermezza Vigorosa"] = {
53751,
},
["Tonico Inferiore della Robustezza"] = {
53752,
},
["Sopore dell'Incubo"] = {
53753,
},
["Tonico del Dragone del Gelo"] = {
53755,
},
["Tonico del Sangue di Pietra"] = {
53758,
},
["Tonico della Rabbia Infinita"] = {
53760,
},
["Indistruttibilità"] = {
53762,
},
["Olio di Lampreda Pigmea"] = {
53808,
},
["Rubino Scarlatto Ardito"] = {
53830,
},
["Cristallo Solare Mistico"] = {
53857,
},
["Cristallo d'Ombra Misterioso"] = {
53865,
},
["Cristallo d'Ombra del Difensore"] = {
53869,
},
["Citrino Gigante Risplendente"] = {
53875,
},
["Citrino Gigante Mortale"] = {
53877,
},
["Citrino Gigante Lucente"] = {
53879,
},
["Citrino Gigante Caparbio"] = {
53884,
},
["Citrino Gigante Sprezzante"] = {
53885,
},
["Giada Oscura Svelta"] = {
53917,
},
["Giada Oscura Stabile"] = {
53919,
},
["Cristallo d'Ombra Purificato"] = {
53921,
},
["Giada Oscura Torbida"] = {
53924,
},
["Giada Oscura Radiosa"] = {
53932,
},
["Giada Oscura Infranta"] = {
53933,
},
["Pozione Vigorosa della Difesa dall'Arcano"] = {
53936,
},
["Pozione Vigorosa della Difesa del Gelo"] = {
53937,
},
["Pozione Vigorosa della Difesa dall'Ombra"] = {
53938,
},
["Pozione Vigorosa della Difesa dal Fuoco"] = {
53939,
},
["Pozione Vigorosa della Difesa della Natura"] = {
53942,
},
["Calcedonio Tempestoso"] = {
53943,
},
["Rubino Scarlatto Delicato"] = {
53945,
},
["Rubino Scarlatto Brillante"] = {
53946,
},
["Bagliore Autunnale Scaltro"] = {
53948,
},
["Rubino Scarlatto Sfolgorante"] = {
53949,
},
["Rubino Scarlatto Preciso"] = {
53951,
},
["Zaffiro Celestiale Solido"] = {
53952,
},
["Zaffiro Celestiale Sfavillante"] = {
53954,
},
["Zaffiro Celestiale Tempestoso"] = {
53955,
},
["Bagliore Autunnale Liscio"] = {
53957,
},
["Zaffiro Celestiale Rigido"] = {
53958,
},
["Bagliore Autunnale Mistico"] = {
53960,
},
["Bagliore Autunnale Rapido"] = {
53961,
},
["Opale Crepuscolare Assoluto"] = {
53962,
},
["Opale Crepuscolare Mutevole"] = {
53963,
},
["Opale Crepuscolare Eterno"] = {
53965,
},
["Opale Crepuscolare Purificato"] = {
53966,
},
["Opale Crepuscolare Misterioso"] = {
53968,
},
["Opale Crepuscolare del Difensore"] = {
53972,
},
["Opale Crepuscolare del Guardiano"] = {
53974,
},
["Topazio Monarca Inciso"] = {
53975,
},
["Opale Crepuscolare Intagliato"] = {
53976,
},
["Topazio Monarca del Campione"] = {
53977,
},
["Topazio Monarca Risplendente"] = {
53978,
},
["Topazio Monarca Mortale"] = {
53988,
},
["Opale Crepuscolare Scintillante"] = {
53980,
},
["Topazio Monarca Lucente"] = {
53981,
},
["Topazio Monarca Possente"] = {
53984,
},
["Opale Crepuscolare Velato"] = {
53985,
},
["Topazio Monarca Caparbio"] = {
53986,
},
["Topazio Monarca Sprezzante"] = {
53987,
},
["Topazio Monarca Abile"] = {
53991,
},
["Topazio Monarca Animoso"] = {
53993,
},
["Opale Crepuscolare Accurato"] = {
53994,
},
["Smeraldo Silvano Scheggiato"] = {
53996,
},
["Smeraldo Silvano Svelto"] = {
53997,
},
["Smeraldo Silvano Regale"] = {
53998,
},
["Smeraldo Silvano Stabile"] = {
54000,
},
["Smeraldo Silvano Vigoroso"] = {
54001,
},
["Smeraldo Silvano Nebbioso"] = {
54003,
},
["Smeraldo Silvano Torbido"] = {
54005,
},
["Smeraldo Silvano Fulmineo"] = {
54009,
},
["Smeraldo Silvano Energizzato"] = {
54011,
},
["Smeraldo Silvano Radioso"] = {
54012,
},
["Smeraldo Silvano Infranto"] = {
54014,
},
["Topazio Monarca Feroce"] = {
54019,
},
["Topazio Monarca Risoluto"] = {
54023,
},
["Accensione Luce"] = {
60535,
},
["Morso d'Ombra"] = {
272944,
},
["Kit dell'Ammazzamostri"] = {
54092,
},
["Robottino Spaziale a Molla"] = {
54187,
},
["Aspirazione del Sangue Vitale"] = {
54191,
},
["Volo in Ambienti Gelidi"] = {
54197,
},
["Tonico di Mojo Puro"] = {
54212,
},
["Scoppio d'Acqua"] = {
77571,
450908,
},
["Generazione Tomo d'Argento"] = {
54418,
},
["WotLK Prologue Dual-plagued Brain Summon Aura"] = {
54295,
},
["Evocazione: Matriarca degli Orsi da Guerra"] = {
54301,
56345,
},
["Evocazione: Cavaliere d'Argento"] = {
54308,
},
["Stendardo dell'Alba d'Argento"] = {
54329,
},
["Esca Esplosiva"] = {
54359,
},
["Pietra del Flagello"] = {
54403,
},
["Armatura Inferiore"] = {
54497,
},
["Manto dell'Oscurità"] = {
220110,
},
["Mina Migliorata"] = {
54536,
},
["Apertura Baule della Furia Scarlatta"] = {
54544,
},
["Lancio D.I.E.D."] = {
54577,
},
["Esplosivo Instabile"] = {
54584,
},
["Banditore d'Asta a Vapore"] = {
54614,
},
["Apertura delle Catene dell'Anima"] = {
54669,
},
["Item - Death Knight's Anguish Base"] = {
54695,
},
["Individua Unità Meccaniche"] = {
229533,
},
["Coscienza Sonica (DND)"] = {
54707,
},
["P.O.S.T.A."] = {
54710,
},
["Scartobot"] = {
54711,
},
["Assalti Mortali"] = {
60341,
},
["Destriero Alato della Spada d'Ebano"] = {
54729,
},
["Generatore di Elettroimpulsi Personale"] = {
54736,
},
["Stella di Luce"] = {
54738,
},
["Orso Polare Bianco"] = {
54753,
},
["Reazione ai Vrykul del Gelo"] = {
54784,
},
["Scudo Sonico"] = {
54808,
},
["Spirito Purificato"] = {
54838,
},
["Condensatore Tonante"] = {
54841,
},
["Acceleratori Nitrogeni"] = {
55016,
},
["Marchio dell'Orca"] = {
54872,
},
["Completo Meccanico ZX-5103"] = {
54903,
},
["Arpione Hyldnir"] = {
54933,
},
["Bomba Ticchettante"] = {
175631,
},
["Batteria del Teletrasporto"] = {
54963,
},
["Evocazione: Segugio del Gelo"] = {
54964,
},
["Spallacci di Cobalto Rinforzati"] = {
54978,
},
["Elmo di Cobalto Rinforzato"] = {
54979,
},
["Gambali Corazzati di Cobalto Rinforzati"] = {
54980,
},
["Corazza di Cobalto Rinforzata"] = {
54981,
},
["Ghiaccio Scivoloso"] = {
327508,
},
["Sottotela Flessibile"] = {
55002,
},
["Estintore"] = {
55037,
},
["Contatto con Brann"] = {
61122,
},
["Generatore di Fulmini Gnomesco"] = {
55039,
},
["Ser Freddolino"] = {
55068,
},
["Mirino Solare"] = {
55076,
},
["Liberazione"] = {
55083,
103878,
103879,
103880,
254830,
340096,
441165,
441166,
},
["Barile Esplosivo"] = {
127858,
128274,
222667,
},
["Gran Destriero Sacro"] = {
55115,
},
["Mirino Centracuori"] = {
55135,
},
["Recupero Dati"] = {
55161,
},
["Combinazione Frammenti"] = {
55165,
113282,
411729,
},
["Utilizzo Disco"] = {
55197,
},
["Slavina"] = {
74197,
},
["Vino da Tavola"] = {
55296,
},
["Fame Vorace"] = {
331624,
363737,
},
["Lenti di Giada Oscura"] = {
55346,
},
["Assorbimento di Potere"] = {
299104,
},
["Evocazione: Stefan"] = {
55368,
},
["Diamante Aria Fulgida Scudato"] = {
55384,
},
["Diamante Aria Fulgida Indefesso"] = {
55386,
},
["Diamante Aria Fulgida Misero"] = {
55387,
},
["Diamante Aria Fulgida Impassibile"] = {
55388,
},
["Diamante Aria Fulgida Caotico"] = {
55389,
},
["Diamante Aria Fulgida Distruttivo"] = {
55390,
},
["Diamante Aria Fulgida Cinereo"] = {
55392,
},
["Diamante Aria Fulgida Enigmatico"] = {
55393,
},
["Diamante Aria Fulgida Celere"] = {
55394,
},
["Diamante Aria Fulgida Tonante"] = {
55395,
},
["Diamante Terra Bruciata Perspicace"] = {
55396,
},
["Diamante Terra Bruciata Tonificante"] = {
55397,
},
["Diamante Terra Bruciata Perpetuo"] = {
55398,
},
["Diamante Terra Bruciata Potente"] = {
55399,
},
["Diamante Terra Bruciata Implacabile"] = {
55400,
},
["Diamante Terra Bruciata Austero"] = {
55401,
},
["Diamante Terra Bruciata Persistente"] = {
55402,
},
["Diamante Terra Bruciata Tagliente"] = {
55403,
},
["Diamante Terra Bruciata Corroborante"] = {
55404,
},
["Diamante Terra Bruciata Raggiante"] = {
55405,
},
["Diamante Aria Fulgida Rivitalizzante"] = {
55407,
},
["Fuoco d'Artificio di Dalaran"] = {
55420,
},
["Evocazione: Fiore"] = {
61818,
},
["Richiamo della Terra"] = {
299393,
},
["Carica esplosiva piazzata"] = {
55522,
},
["Esplosione del Lucchetto di Gymer"] = {
55525,
},
["Meccanomoto"] = {
55531,
60866,
433865,
},
["Rete di Telafredda"] = {
55536,
},
["Pulito"] = {
55592,
},
["Ornamento Magico Lucente"] = {
55630,
},
["Ornamento Magico Brillante"] = {
55631,
56009,
},
["Ornamento Magico Azzurro"] = {
55632,
},
["Ornamento Magico di Zaffiro"] = {
55634,
56011,
},
["Fibbia Eterna"] = {
55655,
},
["Estrazione Terra Incantata"] = {
55705,
},
["Tiro Ghiacciato"] = {
55735,
},
["Furia d'Argento"] = {
55747,
},
["Colpo Gelido"] = {
55755,
},
["Bendaggio Tellurico"] = {
55797,
},
["Catena per Arma di Titanio"] = {
55836,
},
["Vortice"] = {
398870,
},
["Globo d'Acqua"] = {
225183,
},
["Reazione ai Figli di Hodir"] = {
55953,
},
["Riposa in Pace"] = {
55983,
},
["Camicia da Boscaiolo Rossa"] = {
55993,
},
["Camicia da Boscaiolo Blu"] = {
55994,
},
["Camicia da Boscaiolo Gialla"] = {
55995,
},
["Camicia da Boscaiolo Verde"] = {
55996,
},
["Camicia da Lavoratore Rossa"] = {
55997,
},
["Camicia da Lavoratore Blu"] = {
55998,
},
["Camicia da Lavoratore Rustica"] = {
55999,
},
["Camicia da Lavoratore Verde"] = {
56000,
},
["Stoffalunare"] = {
56001,
},
["Stoffaoscura"] = {
56002,
},
["Stoffaincantata"] = {
56003,
},
["Sacca Abissale"] = {
56004,
},
["Sacca Glaciale"] = {
56005,
},
["Sacca Misteriosa"] = {
56006,
},
["Sacca di Telafredda"] = {
56007,
},
["Mantello del Fuoco Fatuo"] = {
56016,
},
["Mantello di Mortegelida"] = {
56017,
},
["Cappello del Destino Invernale"] = {
56018,
},
["Stivali Setosi di Scheggiafredda"] = {
56019,
},
["Pantaloni di Lunafredda"] = {
56021,
},
["Guanti Benedetti Leggeri"] = {
56022,
},
["Pianelle dell'Aurora"] = {
56023,
},
["Tonaca di Stoffalunare"] = {
56024,
},
["Guanti di Stoffalunare"] = {
56025,
},
["Tonaca di Stoffaoscura"] = {
56026,
},
["Guanti di Stoffaoscura"] = {
56027,
},
["Tonaca di Stoffaincantata"] = {
56028,
},
["Guanti di Stoffaincantata"] = {
56029,
},
["Acqua Cristallizzata"] = {
56040,
},
["Terra Cristallizzata"] = {
56041,
},
["Fuoco Cristallizzato"] = {
56042,
},
["Vita Cristallizzata"] = {
56043,
},
["Ombra Cristallizzata"] = {
56044,
},
["Aria Cristallizzata"] = {
56045,
},
["Occhio di Drago Ardito"] = {
56049,
},
["Occhio di Drago Delicato"] = {
56052,
},
["Occhio di Drago Brillante"] = {
56053,
},
["Occhio di Drago Scaltro"] = {
56055,
},
["Occhio di Drago Sfolgorante"] = {
56056,
},
["Occhio di Drago Mistico"] = {
56079,
},
["Occhio di Drago Preciso"] = {
56081,
},
["Occhio di Drago Rapido"] = {
56083,
},
["Occhio di Drago Rigido"] = {
56084,
},
["Occhio di Drago Liscio"] = {
56085,
},
["Occhio di Drago Solido"] = {
56086,
},
["Occhio di Drago Sfavillante"] = {
56087,
},
["Occhio di Drago Tempestoso"] = {
56088,
},
["Lepre di Rubino"] = {
56121,
},
["Ale - Drink Tracker"] = {
56128,
},
["Serpente Crepuscolare"] = {
56184,
},
["Gufo di Zaffiro"] = {
56186,
},
["Cinghiale di Smeraldo"] = {
56188,
},
["Utilizzo Corno da Guerra"] = {
56189,
},
["Lenti di Cristallo d'Ombra"] = {
56190,
},
["Lenti di Giada d'Ombra"] = {
56191,
},
["Apertura Gabbia Jotunheim"] = {
56192,
},
["Estrazione Occhi"] = {
56227,
},
["Torta Celebrativa al Cioccolato"] = {
56245,
},
["Torta Deliziosa"] = {
56255,
},
["Grossa Torta ai Mirtilli"] = {
56261,
},
["Bomba di Spaccaroccia"] = {
56275,
},
["Leggi Annuncio"] = {
56278,
},
["Vilguardia"] = {
56285,
},
["Evocazione: Worg del Gelo Etereo"] = {
56313,
},
["Bomba di Saronite"] = {
56350,
},
["Chiodatura di Titanio per Scudo"] = {
56353,
},
["Nutrimento Aquila Crestavento"] = {
56393,
},
["Iniettore Runico di Mana"] = {
56403,
67490,
},
["Richiamo dei Terrigeni"] = {
56409,
},
["Fede Cieca"] = {
355893,
364828,
},
["Lancio Tuonmartello"] = {
56448,
},
["Bomba a Frammentazione di Cobalto"] = {
67769,
},
["Amplificatore Sonico"] = {
188262,
},
["Carica Esplosiva del Riscaldamento Globale"] = {
56488,
},
["Vera di Titanio dell'Impatto"] = {
56496,
},
["Anello di Titanio Scudo della Terra"] = {
56497,
},
["Anello Folgorincanto di Titanio"] = {
56498,
},
["Girocollo dell'Impatto di Titanio"] = {
56499,
},
["Catenina Guardiaterra di Titanio"] = {
56500,
},
["Collana Folgorincanto di Titanio"] = {
56501,
},
["Evocazione: Banca Dati Mobile"] = {
56510,
},
["Taglio del Costato d'Orso"] = {
56562,
},
["Esca di Jorcuttar"] = {
56573,
},
["Uova di Quaglia Selvatica"] = {
56576,
},
["Animalmorfosi"] = {
56599,
},
["Utilizzo Lancia"] = {
56671,
},
["Campione d'Argento"] = {
57819,
},
["Presa"] = {
335962,
},
["Dente di Arngrim"] = {
56727,
},
["Drink Alcohol"] = {
91292,
},
["Posizionamento Uova"] = {
56788,
},
["Individuazione"] = {
210108,
},
["Burrasca"] = {
452221,
},
["Diventa Zoccolo Tempestoso"] = {
56863,
},
["Corno della Furia Elementale"] = {
56893,
},
["Evocazione: Indovina di Lunacupa"] = {
56894,
},
["Scarica di Vita"] = {
277667,
},
["Mazzo dei Signori"] = {
57310,
57311,
57312,
57313,
57314,
57315,
57316,
57317,
},
["Corno Invernale"] = {
224678,
},
["Carta di Lunacupa: Superiorità"] = {
57345,
},
["Recupero"] = {
303591,
441033,
},
["Trasporto GG-PR"] = {
57348,
},
["Barriera Illusoria"] = {
57350,
},
["Berserker!"] = {
57351,
},
["Carta di Lunacupa: Morte"] = {
57352,
},
["Esperienza del Cimelio Bonus +10%"] = {
57353,
},
["Mine di Terra"] = {
57375,
},
["Trasporto MTG"] = {
57378,
},
["Bocconcino Nordico"] = {
57388,
},
["Grigliata di Pesce"] = {
57423,
57426,
},
["Aringa Fritta Speziata"] = {
57433,
},
["Rinobistecca al Verme"] = {
57434,
},
["Bocconcini Nordici"] = {
57435,
},
["Rinoceronte in Salmì"] = {
57436,
},
["Barracuda in Agrodolce"] = {
57437,
},
["Bistecca di Worg Affumicata"] = {
57438,
},
["Seppia in Umido"] = {
57439,
},
["Involtino di Mammut Speziato"] = {
57440,
},
["Pinnadrago Affumicato"] = {
57441,
},
["Filetto di Pinnadrago"] = {
57442,
},
["Spuntino del Cacciatore"] = {
57443,
},
["Tempesta Arcana"] = {
387111,
397654,
397656,
397658,
},
["Bomba Nuda"] = {
57489,
},
["Fuga da Voltarus"] = {
57553,
},
["Cesta di Mele di Dalaran"] = {
57653,
},
["Runa del Fato dell'Intento Rovinoso"] = {
57672,
},
["Polpettone di Funghi Umidi"] = {
57686,
},
["Esausto"] = {
375330,
},
["Runa del Fato del Piede Veloce"] = {
57727,
},
["Tagliere di Formaggi e Vino"] = {
57729,
},
["Cestino di Salsicce alla Senape"] = {
57760,
},
["Stufato di Verdure"] = {
57768,
},
["Controlla Attivazione Cristallo"] = {
57804,
},
["Spargimento Acqua Santa"] = {
57806,
},
["Ha una Insegna"] = {
57818,
},
["Campione d'Ebano"] = {
57820,
},
["Campione del Kirin Tor"] = {
57821,
},
["Campione della Lega dei Draghi"] = {
57822,
},
["Bivalve Acquascura"] = {
57844,
},
["Bastone del Maestro Evocatore"] = {
57853,
},
["Proporzioni Ridotte"] = {
58188,
},
["Corno da Guerra di Acherus"] = {
57906,
},
["Macchiatura Stoffa"] = {
57908,
},
["Sintonizzazione Martello"] = {
57939,
},
["Posizionamento Sfera dello Sguardo della Morte"] = {
57957,
},
["Amuleto di Giada Sanguinosa"] = {
58069,
},
["Statuetta d'Avorio Luminosa"] = {
58073,
},
["Spilla Solare Perversa"] = {
58074,
},
["Statuetta d'Osso Intricata"] = {
58075,
},
["Reliquia dell'Armatura Luminosa"] = {
58076,
},
["Stranezza Solare Mutevole"] = {
58077,
},
["Fusione Frammenti"] = {
58085,
},
["Collana di Calcedonio Meravigliosa"] = {
58115,
},
["Iscrizione della Disciplina Superiore"] = {
58126,
},
["Iscrizione di Gelalama"] = {
58128,
},
["Iscrizione dei Re"] = {
58129,
},
["Anello della Forza Terrestre"] = {
58147,
},
["Anello delle Ombre Scarlatte"] = {
58148,
},
["Vera del Vento Infuocato"] = {
58149,
},
["Anello delle Lacrime Nordiche"] = {
58150,
},
["Inseguitore Scarno Sottomesso"] = {
58151,
},
["Camaleonte di Ursol"] = {
58158,
},
["Bivalve Selvaggio"] = {
58160,
},
["Bivalve Gigante"] = {
58165,
},
["Bivalve Robusto"] = {
58168,
},
["Piccolo Bivalve"] = {
58172,
},
["Vendetta Alata"] = {
58244,
},
["Fuoco dai Cieli"] = {
58247,
},
["Gran Lupo Spettrale"] = {
58261,
92232,
},
["Pozzo dell'Anima"] = {
58275,
},
["Vittoria Vigorosa"] = {
58281,
},
["Birra Chiara di Nevealta"] = {
58441,
},
["Birra Chiara delle Cime"] = {
58442,
},
["Birra Scura \"Dente di Worg\""] = {
58444,
},
["Birra Sputafuoco"] = {
58454,
},
["Gran Grigliata Mari e Monti"] = {
58465,
58527,
},
["Piccola Grigliata Mari e Monti"] = {
58474,
58528,
},
["Anello di Titanio Selvaggio"] = {
58492,
},
["Moicanato!"] = {
58493,
},
["Triste"] = {
58496,
},
["Felice"] = {
58499,
438543,
},
["Arrabbiato"] = {
58500,
},
["Tonico dello Stivale di Ferro"] = {
58501,
},
["Spaventato"] = {
58502,
},
["Vera di Titanio Selvaggio"] = {
58507,
},
["Tortino Goloso"] = {
58512,
},
["Mammut della Settimana Scorsa"] = {
58521,
},
["Bivalve Avariato"] = {
58523,
},
["Aringa Tormentata"] = {
58525,
},
["Gelo Profondo"] = {
380717,
381064,
},
["Cadavere del Guardiano"] = {
58539,
},
["Draco Fatuo Brutale"] = {
58615,
},
["Torcia di Olakin"] = {
58641,
},
["Geist"] = {
58707,
},
["Legione dei Morti"] = {
58723,
},
["Pura Magnificenza"] = {
58783,
},
["Rianimazione Crociato Olakin"] = {
58856,
},
["Movimento Spirituale"] = {
441577,
441578,
},
["Lacrime del Tormento"] = {
58901,
},
["Anello Guardiagelo di Titanio"] = {
58954,
},
["Grande Orso della Blizzard"] = {
58983,
},
["Evocazione: Manichino"] = {
59036,
},
["Elisir dell'Ira Incompleto"] = {
59042,
},
["Notte Cupa"] = {
59043,
},
["Elisir della Potenza Magica Incompleto"] = {
59066,
},
["Elisir di Granstrippo Incompleto"] = {
59070,
},
["Spuntino del Famiglio Felice"] = {
59090,
},
["Fortuna"] = {
59125,
},
["+1.000 Competenza in Pesca"] = {
59188,
},
["Regalità"] = {
59191,
303348,
},
["Pantegana Gigante"] = {
59250,
},
["Umiliazione"] = {
59345,
},
["Certificato di Proprietà"] = {
59387,
},
["Ricerca di Tessuti"] = {
59390,
},
["Chiave Universale di Titanio"] = {
59403,
},
["Chiave Universale di Cobalto"] = {
59404,
},
["Evocazione: Abominio Rianimato"] = {
59565,
},
["Draco di Zaffiro"] = {
59567,
},
["Draco Blu"] = {
59568,
},
["Draco Bronzeo"] = {
59569,
246836,
},
["Draco Rosso"] = {
59570,
},
["Draco del Crepuscolo"] = {
59571,
},
["Orso Polare Nero"] = {
59572,
},
["Orso Polare Bruno"] = {
59573,
},
["Accuratezza"] = {
59619,
60340,
104398,
},
["Razzo Terra-Aria"] = {
459838,
},
["Magia Nera"] = {
59625,
},
["Elisir dei Sotterranei"] = {
59640,
},
["Creazione Liquido Cerebrospinale Pustoloso"] = {
59648,
},
["Draco Nero"] = {
59650,
},
["Neutralizza Piaga"] = {
59655,
},
["Valore Argenteo"] = {
59657,
},
["Eroismo Argenteo"] = {
59658,
},
["+13 Competenza in Pesca"] = {
59731,
},
["Statuetta - Granchio Monarca"] = {
59757,
},
["Iscrizione dell'Esultanza"] = {
59771,
},
["Iscrizione della Dominazione"] = {
59773,
},
["Benedizione dell'Oracolo"] = {
59776,
},
["Mammut da Guerra Nero"] = {
59785,
59788,
},
["Abluzioni dell'Oracolo"] = {
59787,
},
["Mammut Lanoso"] = {
59791,
59793,
},
["Mammut del Ghiaccio"] = {
59797,
59799,
},
["Gran Mammut del Ghiaccio"] = {
61469,
61470,
},
["Lama Falciata"] = {
182395,
},
["Rapida Mano della Giustizia"] = {
59906,
},
["Occhio Perspicace della Bestia"] = {
59915,
},
["Costruzione Barricata"] = {
59925,
},
["Cuoio Boreale"] = {
59926,
},
["Iscrizione della Tempesta"] = {
59927,
},
["Iscrizione delle Rupi"] = {
59928,
},
["Iscrizione dell'Ascia"] = {
59929,
},
["Iscrizione del Pinnacolo"] = {
59932,
},
["Iscrizione Superiore dell'Ascia"] = {
59934,
},
["Iscrizione Superiore delle Rupi"] = {
59936,
},
["Iscrizione Superiore della Tempesta"] = {
59937,
},
["Iscrizione Superiore del Pinnacolo"] = {
59941,
},
["Mazzo dei Maghi"] = {
59953,
59956,
59957,
59958,
59959,
},
["Proto-Draco Rosso"] = {
59961,
},
["Mazzo dei Demoni"] = {
59962,
59964,
59966,
59967,
59968,
},
["Proto-Draco Nero"] = {
59976,
},
["Proto-Draco Blu"] = {
59996,
},
["Proto-Draco Senza Tempo"] = {
60002,
},
["Proto-Draco Appestato"] = {
60021,
},
["Proto-Draco Violaceo"] = {
60024,
},
["Draco Albino"] = {
60025,
},
["Runa della Distorsione"] = {
60036,
},
["Medaglia al Valore della Prima Guerra"] = {
60054,
194625,
},
["Testa tra le Nuvole"] = {
60060,
},
["Flusso del Tempo"] = {
60061,
},
["Il Momento è Giunto!"] = {
60063,
101292,
127924,
194626,
},
["Fuoco SGM-3"] = {
60079,
},
["Lanciadardi"] = {
60100,
},
["Vecchie Spezie"] = {
60106,
},
["Grifone Prestato"] = {
64749,
},
["Orso Bruno Corazzato"] = {
60114,
60116,
},
["Orso da Guerra Nero"] = {
60118,
60119,
},
["Minispezia"] = {
60122,
},
["Risolutezza"] = {
60180,
234793,
},
["Sigillo del Pantheon"] = {
60214,
},
["Talismano di Lavanthor"] = {
60215,
},
["Essenza di Stoffa Finissima"] = {
60221,
},
["Blood Parrot Despawn Aura"] = {
60244,
},
["Mazzo dei Prismi"] = {
60245,
},
["Mazzo dei Nobili"] = {
60255,
},
["Runa della Repulsione"] = {
60258,
},
["Mazzo del Caos"] = {
60265,
},
["Mazzo della Non Morte"] = {
60276,
},
["Codice del Difensore"] = {
60286,
},
["Frammento dell'Incisore"] = {
60299,
},
["Cote di Meteorite"] = {
60301,
},
["Combina Essenza"] = {
60304,
},
["Cuor di Drago"] = {
60305,
},
["Vestigia di Haldor"] = {
60306,
},
["Scaglia Massa Informe"] = {
60310,
},
["Discernimento Oscuro"] = {
60311,
},
["Furia dei Cinque Stormi"] = {
60313,
},
["Anello con Sigillo di Edoardo Stranamore"] = {
60317,
},
["Marchio di Norgannon"] = {
60319,
256827,
},
["Difesa Vigorosa"] = {
60343,
},
["Logica Vigorosa"] = {
60347,
},
["Dueruote del Mekgeniere"] = {
60424,
60867,
},
["Acido Volatile"] = {
60428,
},
["Pedaggio Torvo"] = {
60436,
},
["Ombra di Loatheb"] = {
60439,
},
["Fregio del Bandito"] = {
60442,
},
["Tenta la Fortuna!"] = {
60458,
},
["Ascensione"] = {
455394,
455482,
},
["Tomo del Fenomeno Arcano"] = {
60471,
},
["Tizzone della Forgia"] = {
60473,
},
["Marchio del Prigioniero di Guerra"] = {
60480,
},
["Pendolo delle Correnti Telluriche"] = {
60482,
},
["Immagine dell'Anima del Drago"] = {
60485,
},
["Estratto di Potenza Negromantica"] = {
60487,
},
["Abbraccio del Ragno"] = {
60490,
},
["Maledizione Morente"] = {
60493,
},
["Preservatore delle Anime"] = {
60510,
},
["Talismano della Divinità Troll"] = {
60517,
},
["Scintilla di Vita"] = {
60519,
},
["Talismano Alato"] = {
60521,
},
["Statuetta Ieratica del Drago"] = {
60524,
},
["Cristalli di Ghiaccio Viventi"] = {
60526,
},
["Flusso dell'Essenza"] = {
60527,
},
["Verga dell'Aspirazione"] = {
60528,
},
["Talismano della Precauzione"] = {
60529,
},
["Anima dei Morti"] = {
60537,
},
["Efficacia Superiore"] = {
60621,
},
["Frantumatore"] = {
60668,
},
["Creazione Studio"] = {
60679,
60680,
60681,
},
["Massacro"] = {
60691,
},
["Attributi Potenti"] = {
60692,
},
["Maschera dello Sventratore"] = {
60697,
},
["Spalletti dello Sventratore"] = {
60702,
},
["Corazza Foderata dello Sventratore"] = {
60703,
},
["Manette dello Sventratore"] = {
60704,
},
["Guanti Lunghi dello Sventratore"] = {
60705,
},
["Cintura Foderata dello Sventratore"] = {
60706,
},
["Efficacia Pregevole"] = {
60707,
},
["Gambali Foderati dello Sventratore"] = {
60711,
},
["Stivaletti dello Sventratore"] = {
60712,
},
["Potenza Magica Vigorosa"] = {
60714,
},
["Copricapo Foderato dell'Ultramagia"] = {
60715,
},
["Guardaspalle dell'Ultramagia"] = {
60716,
},
["Corazza Foderata dell'Ultramagia"] = {
60718,
},
["Bracciali dell'Ultramagia"] = {
60720,
},
["Guanti dell'Ultramagia"] = {
60721,
},
["Cintura dell'Ultramagia"] = {
60723,
},
["Gambiere dell'Ultramagia"] = {
60725,
},
["Stivali dell'Ultramagia"] = {
60727,
},
["Elmo della Freccia Veloce"] = {
60728,
},
["Spallacci Foderati della Freccia Veloce"] = {
60729,
},
["Usbergo della Freccia Veloce"] = {
60730,
},
["Bracciali della Freccia Veloce"] = {
60731,
},
["Guanti Lunghi della Freccia Veloce"] = {
60732,
},
["Cintura della Freccia Veloce"] = {
60734,
},
["Gambiere della Freccia Veloce"] = {
60735,
},
["Stivali della Freccia Veloce"] = {
60737,
},
["Corona di Pelle Tempestosa"] = {
60743,
},
["Spallacci di Pelle Tempestosa"] = {
60746,
},
["Usbergo di Pelle Tempestosa"] = {
60747,
},
["Polsiere Foderate di Pelle Tempestosa"] = {
60748,
},
["Paramani di Pelle Tempestosa"] = {
60749,
},
["Cintura di Pelle Tempestosa"] = {
60750,
},
["Gambali Foderati di Pelle Tempestosa"] = {
60751,
},
["Stivalacci di Pelle Tempestosa"] = {
60752,
},
["Gambali Foderati dello Storpiagiganti"] = {
60754,
},
["Bracciali dello Storpiagiganti"] = {
60755,
},
["Pettorale Corazzato dello Spettro"] = {
60756,
},
["Stivaletti dello Spettro"] = {
60757,
},
["Guardaspalle Intrecciati da Troll"] = {
60758,
},
["Cinturone Intrecciato da Troll"] = {
60759,
},
["Gambali Foderati della Terra Generosa"] = {
60760,
},
["Stivali della Terra Generosa"] = {
60761,
},
["Potenza Magica Pregevole"] = {
60767,
},
["Creazione Resti di Alumeth"] = {
60820,
60822,
60823,
60824,
},
["Resti di Alumeth"] = {
60831,
},
["Gorilla Giocattolo"] = {
60832,
},
["Razzomobilina da Corsa Affidabile"] = {
60838,
},
["Infuocato"] = {
219594,
},
["Tappeto Volante"] = {
61451,
},
["Tappeto Volante Magnifico"] = {
61309,
},
["Bengala Luminoso"] = {
60983,
},
["Medaglione dell'Eroismo"] = {
60986,
},
["Maglia Polare"] = {
60996,
},
["Cintura Polare"] = {
60997,
413498,
},
["Stivali Polari"] = {
60998,
},
["Corazza Foderata di Scaglie Ghiacciate"] = {
60999,
},
["Cintura di Scaglie Ghiacciate"] = {
61000,
},
["Stivali di Scaglie Ghiacciate"] = {
61002,
},
["Razzomobilina da Corsa Rapida"] = {
61021,
},
["Razzomobilina da Corsa Pesante"] = {
61022,
},
["Trenino Giocattolo"] = {
61031,
},
["Forma di Fontina Stagionata di Dalaran"] = {
61033,
},
["Forma di Emmental di Dalaran"] = {
61035,
},
["Pane Fresco di Dalaran"] = {
61038,
},
["Bottiglia di Rosso di Dalaran"] = {
61045,
},
["Bottiglia di Bianco di Dalaran"] = {
61047,
},
["Bottiglia di Rosso di Dalaran Invecchiato"] = {
61050,
},
["Barile di Bianco di Dalaran"] = {
61052,
},
["Barile di Rosso di Dalaran"] = {
61053,
},
["Barile di Rosso di Dalaran Invecchiato"] = {
61057,
},
["Bottiglia di Rosso di Dalaran Barricato"] = {
61063,
},
["Barile di Rosso di Dalaran Barricato"] = {
61067,
},
["Cappuccio del Cultista"] = {
61131,
},
["Spegnimento Fuoco"] = {
78369,
119443,
},
["Grifone Nevoso Corazzato"] = {
61229,
},
["Viverna dei Venti Blu Corazzata"] = {
61230,
},
["Pozione Intravenosa di Cura"] = {
61247,
},
["Menomazione Dannosa"] = {
61252,
},
["Riduzione Tempo di Recupero della Trappola"] = {
61255,
},
["Scopa in Prestito"] = {
61289,
},
["Proto-Draco Verde"] = {
61294,
},
["Distintivo d'Encomio del Kirin Tor"] = {
61306,
},
["Distintivo d'Encomio della Lega dei Draghi"] = {
61308,
},
["Distintivo d'Encomio della Crociata d'Argento"] = {
61311,
},
["Distintivo d'Encomio della Spada d'Ebano"] = {
61312,
420223,
},
["Birra dei Cuorferoce"] = {
61340,
},
["Falchetto"] = {
61348,
},
["Falchetto Bianco"] = {
61349,
},
["Cucciolo di Proto-Draco"] = {
61350,
},
["Cucciolo di Cobra"] = {
61351,
},
["Pengu"] = {
61357,
},
["Cascata di Petali d'Ebano"] = {
61415,
},
["Fonditura"] = {
312692,
332413,
},
["Mammut del Viaggiatore della Tundra"] = {
61425,
61447,
},
["Spirito Infinito"] = {
61426,
},
["Velocità Infinita"] = {
61427,
},
["Potenza Infinita"] = {
61428,
1250552,
1250717,
1250750,
1250751,
1250753,
1250757,
1250760,
1257586,
},
["Famiglio del Kirin Tor"] = {
61472,
},
["Gran Mammut da Guerra Nero"] = {
61465,
61467,
},
["Mirino Rifrangente Diamantato"] = {
61468,
},
["Increased Frost Resist 20"] = {
61477,
},
["Stendardo dell'Alleanza"] = {
133808,
},
["Stendardo dell'Orda"] = {
133801,
},
["Bagliore Intenso"] = {
61617,
},
["Tentacoli"] = {
61618,
},
["Cuore Sanguinante"] = {
61620,
},
["Aspetto del Camaleonte"] = {
61648,
},
["Ramo in Fiore"] = {
61717,
},
["Coniglio Primaverile"] = {
61725,
},
["Coniglio di Nobiluova"] = {
227113,
},
["Creazione Frammento Onirico"] = {
61755,
},
["Tacchino Paffuto"] = {
61773,
},
["Artigli Mietitori"] = {
61778,
},
["Piume di Tacchino"] = {
61781,
},
["Corsa all'Uovo!"] = {
61810,
},
["Inconigliato!"] = {
61815,
},
["Manabottato!"] = {
61819,
},
["Uovo Decorato"] = {
61820,
1216789,
},
["Cucciolo d'Orso della Blizzard"] = {
61855,
},
["Guinzaglio Rosso per Mascotte"] = {
61856,
},
["Spara con la Carabina"] = {
67533,
},
["[PH] Squirt Gun"] = {
61868,
},
["Potenza Opprimente"] = {
266180,
},
["Bivalve dal Guscio Morbido"] = {
61898,
},
["Vestito Elegante"] = {
61980,
},
["Piccolo Cerbiatto"] = {
61991,
},
["Dragofalco Blu"] = {
61996,
},
["Dragofalco Rosso"] = {
61997,
},
["Richiamo per Tacchini"] = {
62012,
},
["Pupazzo Verde Piccino"] = {
62040,
},
["Torta di Zucca"] = {
62044,
66036,
},
["Stracotto di Tacchino"] = {
62045,
66037,
},
["Creazione Tacchino Intero"] = {
62047,
},
["Falco della Rovina degli Illidari"] = {
62048,
},
["Salsa di Mirtilli"] = {
62049,
66035,
},
["Ripieno di Pan Speziato"] = {
62050,
66038,
},
["Patata Dolce Candita"] = {
62051,
66034,
},
["Cavalcatura Festiva"] = {
62061,
},
["Cavalcatura Festiva della Festa della Birra"] = {
62062,
},
["Evocazione: Mulo Fedele"] = {
62067,
},
["Mulo da Soma"] = {
62076,
},
["Distruzione Bracciali"] = {
62081,
},
["Ingegno dell'Infiltrato"] = {
62088,
},
["Creazione Mazzo d'Erba Benedetta"] = {
62090,
},
["Usa Erba Benedetta"] = {
62092,
},
["Cerbottana di To'kini"] = {
62105,
},
["Flusso di Conoscenza"] = {
62114,
},
["Forza dei Titani"] = {
62115,
},
["Stelle"] = {
62134,
},
["Apertura Gabbia per Animali"] = {
62143,
},
["Stivali Squarciavento"] = {
62176,
},
["Gambiere Squarciavento"] = {
62177,
},
["Placca di Titanio"] = {
62201,
62202,
},
["Guardia Titanica"] = {
62257,
},
["Scintilla di Raelorasz"] = {
62272,
},
["Tartara di Worg"] = {
62350,
},
["Fusione"] = {
393995,
},
["Inseguito"] = {
1305858,
1306258,
1306275,
},
["Iscrizione Superiore del Gladiatore"] = {
62384,
},
["Olio Etereo"] = {
62408,
},
["Alimenta le Fiamme"] = {
102522,
},
["Assorbimento Fuoco"] = {
62430,
},
["Protezioni di Terra"] = {
62447,
},
["Potenza Runica delle Catene di Ghiaccio"] = {
62459,
},
["Cumulo di Neve"] = {
398721,
398735,
398737,
398739,
433364,
433373,
433374,
433375,
},
["Ricarica Munizioni"] = {
67538,
},
["Alberello di Teldrassil"] = {
62491,
},
["Bottiglia di Fuocobrado"] = {
62506,
},
["Cucciolo di Dun Morogh"] = {
62508,
},
["Nottola di Tirisfal"] = {
62510,
},
["Scorpione di Durotar"] = {
62513,
},
["Robosveglia"] = {
62514,
},
["Agnello di Elwynn"] = {
62516,
},
["Presenza di Elune"] = {
62517,
},
["Cucciolo di Mulgore"] = {
62542,
},
["Crostaceo del Lido degli Antichi"] = {
62561,
},
["Fiorellino della Valle di Ammen"] = {
62562,
},
["Scopa Incantata"] = {
62564,
},
["Balsamo per Labbra Antiverruche"] = {
62574,
},
["Furia della Natura"] = {
65455,
248083,
354161,
364931,
},
["Lancia della Driade"] = {
62599,
},
["Raggio di Sole"] = {
333570,
},
["Distruzione Rifornimenti"] = {
62624,
133406,
},
["Dono Cortese"] = {
62629,
},
["Catene"] = {
88797,
},
["Meccanopulcino"] = {
62674,
},
["Stendardo di Roccavento"] = {
62736,
},
["Stendardi di Forgiardente"] = {
62737,
},
["Stendardo di Sen'jin"] = {
62738,
},
["Stendardo di Darnassus"] = {
62739,
},
["Stendardo di Exodar"] = {
62740,
},
["Stendardo di Gnomeregan"] = {
62741,
},
["Stendardo di Orgrimmar"] = {
62742,
},
["Stendardo di Sepulcra"] = {
62743,
},
["Stendardo di Lunargenta"] = {
62744,
},
["Stendardo di Picco del Tuono"] = {
62745,
},
["Spezza Maledizione del Ghiaccio"] = {
62767,
},
["Evocazione: Spirito di Gorat"] = {
62772,
},
["Evocazione: Gran Destriero del Torneo"] = {
62774,
},
["Lancio Giavellotto"] = {
311792,
373924,
},
["Evocazione: Montone del Torneo"] = {
62779,
},
["Evocazione: Tecnostruzzo del Torneo"] = {
62780,
},
["Evocazione: Elekk del Torneo"] = {
62781,
},
["Evocazione: Fiera della Notte del Torneo"] = {
62782,
},
["Evocazione: Lupo del Torneo"] = {
62783,
},
["Evocazione: Raptor del Torneo"] = {
62784,
},
["Evocazione: Kodo del Torneo"] = {
62785,
},
["Evocazione: Zampalesta del Torneo"] = {
62786,
},
["Evocazione: Cavallo da Guerra del Torneo"] = {
62787,
},
["Luce Stellare"] = {
1238333,
},
["Val'anyr, Martello degli Antichi Re"] = {
62812,
64415,
},
["Mantello di Cenarius"] = {
62817,
},
["Apertura Gabbia del Torturatore"] = {
62820,
},
["Lancia Equipaggiata"] = {
62853,
},
["Felino a Molla"] = {
62857,
},
["Spaccatreni a Molla"] = {
62949,
},
["IN GUARDIA!"] = {
62972,
},
["Attacco con la Spada Giocattolo"] = {
62973,
},
["Preparato Imbevuto di Luce"] = {
62981,
},
["Rastrelliera Giocattolo"] = {
62985,
},
["Taglio Albero"] = {
62990,
64605,
},
["Indaga Tomba"] = {
63070,
},
["Applicazione Briglia"] = {
63163,
},
["Maestria del Sarto"] = {
63166,
},
["Cintura dei Titani"] = {
63187,
},
["Stivali a Piastre del Signore della Battaglia"] = {
63188,
},
["Cinturone a Piastre della Rettitudine"] = {
63189,
},
["Stivaletti del Destino"] = {
63190,
},
["Cinturone a Piastre Indistruttibile"] = {
63191,
},
["Stivalacci Chiodati Venditori di Morte"] = {
63192,
},
["Cintura dei Draghi"] = {
63194,
},
["Stivali di Scaglie Viventi"] = {
63195,
},
["Cintura Blu del Caos"] = {
63196,
},
["Stivali Solidi Fulminanti"] = {
63197,
},
["Cintura Fresca di Cimitero"] = {
63198,
},
["Calzature del Silenzio"] = {
63199,
},
["Cintura della Vita Polare"] = {
63200,
},
["Stivali del Vigore Invernale"] = {
63201,
},
["Fascia dell'Antico Potere"] = {
63203,
},
["Pianelle del Cantamagie"] = {
63204,
},
["Fascione dell'Alba Bianca"] = {
63205,
},
["Stivali del Salvatore"] = {
63206,
},
["Destriero di Roccavento"] = {
63232,
},
["Evocazione: Gran Destriero di Roccavento"] = {
63234,
},
["Gloria del Giostriere"] = {
63251,
},
["Zaino Razzo"] = {
68645,
73077,
77814,
},
["Foskimus il Gladiatore"] = {
63318,
},
["Scalpello dei Goblin"] = {
63381,
},
["Caricamento"] = {
1238250,
1238251,
1238252,
1238256,
1238257,
1238258,
1238259,
},
["Aspirazione Vilfuoco"] = {
63565,
},
["Chiusura Portale"] = {
63578,
},
["Camicia Attillata Viola Epica"] = {
63604,
},
["Raptor Lanciascura"] = {
63635,
},
["Montone di Forgiardente"] = {
63636,
},
["Fiera della Notte Darnassiana"] = {
63637,
},
["Tecnostruzzo di Gnomeregan"] = {
63638,
},
["Elekk di Exodar"] = {
63639,
},
["Lupo di Orgrimmar"] = {
63640,
},
["Kodo di Picco del Tuono"] = {
63641,
},
["Zampalesta di Lunargenta"] = {
63642,
},
["Cavallo da Guerra dei Reietti"] = {
63643,
},
["Evocazione: Gran Destriero del Torneo d'Argento"] = {
63663,
},
["Evocazione: Nerodestriero del Torneo"] = {
63664,
},
["Combinazione Spiriti Incontaminati"] = {
63682,
},
["Raccolta del Cuore della Foresta"] = {
63697,
},
["Feticcio di Sen'jin"] = {
63712,
},
["Accuratezza Minore"] = {
63729,
},
["Accuratezza Inferiore"] = {
63746,
},
["Bellezza"] = {
63751,
},
["Testa di Mimiron"] = {
63796,
},
["Lancio Sangue"] = {
63797,
},
["Setting a Slobberfang Trap"] = {
63828,
},
["Lancio Polvere di Segnalazione"] = {
63829,
},
["Distintivo d'Encomio di Darnassus"] = {
63832,
},
["Distintivo d'Encomio di Exodar"] = {
63833,
},
["Distintivo d'Encomio di Gnomeregan"] = {
63834,
},
["Distintivo d'Encomio di Forgiardente"] = {
63835,
},
["Distintivo d'Encomio di Roccavento"] = {
63836,
},
["Distintivo d'Encomio di Orgrimmar"] = {
63837,
},
["Distintivo d'Encomio di Sen'jin"] = {
63838,
},
["Distintivo d'Encomio di Lunargenta"] = {
63839,
},
["Distintivo d'Encomio di Picco del Tuono"] = {
63840,
},
["Distintivo d'Encomio di Sepulcra"] = {
63841,
},
["Ippogrifo d'Argento"] = {
63844,
},
["Camuffamento"] = {
63899,
259332,
},
["Sacca di Smeraldo"] = {
63924,
},
["Esilio Cremisi"] = {
63943,
},
["Proto-Draco Ferroso"] = {
63956,
},
["Proto-Draco Rugginoso"] = {
63963,
},
["Quest Phase 1"] = {
64000,
},
["Luna Nuova"] = {
64046,
64047,
64048,
64049,
64052,
214842,
419393,
},
["Rituali della Luna Nuova"] = {
64051,
},
["Lancio Minerale Maledetto"] = {
64074,
},
["Tra le Fauci del Dio Antico"] = {
64184,
},
["Bivalve Acquascura Gigante"] = {
64202,
},
["Quest Phase 2"] = {
64504,
},
["Chiama Ent Avvizzito"] = {
64306,
},
["Libro della Maestria dei Glifi"] = {
64323,
},
["Sforzi Combinati"] = {
64347,
},
["Robot Costruttore XS-001"] = {
64351,
},
["Pesce Fantasma"] = {
64366,
},
["Rotazione"] = {
64385,
290247,
290267,
308596,
},
["Verme Luminescente"] = {
64401,
},
["Nucleo Magnetico"] = {
64444,
},
["Guardialama"] = {
64441,
},
["Dischi di Platino della Battaglia"] = {
64524,
},
["Dischi di Platino della Magia"] = {
64525,
},
["Dischi di Platino della Rapidità"] = {
64527,
},
["Lancio Secchio d'Acqua"] = {
64558,
113949,
},
["Succhiasangue"] = {
64579,
},
["Cavallo da Guerra Scheletrico Blu"] = {
64656,
},
["Kodo Bianco"] = {
64657,
},
["Devasauro Malapelle"] = {
64659,
},
["Viverna dei Venti Prestata"] = {
64762,
},
["Scaglia dei Destini"] = {
64707,
},
["Fiamma Vivente"] = {
64712,
},
["Fiamme dei Cieli"] = {
64714,
},
["Tartaruga di Mare"] = {
64731,
},
["Icona della Fede"] = {
64738,
},
["Canto di Pandora"] = {
64742,
},
["Cuore di Ferro"] = {
64763,
},
["Cuore del Generale"] = {
64764,
},
["Coda della Cometa"] = {
64786,
},
["Sangue del Dio Antico"] = {
64792,
},
["Pietra dell'Ira"] = {
64800,
},
["Dragone del Gelo del Gladiatore Letale"] = {
64927,
},
["Cavallo Scheletrico Nero"] = {
64977,
},
["Evocazione: Tentacolo Dominato Casuale"] = {
64981,
282131,
},
["Ispirazione Meteorica"] = {
64999,
},
["Treccia di Capelli d'Orco"] = {
65001,
},
["Ricordo di Sif"] = {
65002,
},
["Alacrità degli Elementi"] = {
65005,
},
["Occhio della Madre della Stirpe"] = {
65007,
},
["Risucchio Energetico"] = {
65008,
},
["Ribasso Magico"] = {
65010,
91171,
},
["Pietra della Fornace"] = {
65011,
},
["Sigillo Reale di Re Llane"] = {
65012,
},
["Infusione di Pirite"] = {
65013,
},
["Pietra Runica di Mjolnir"] = {
65020,
},
["[DND] Tournament Brew Aura"] = {
65041,
},
["Avvizzino"] = {
65046,
},
["Dono della Terra"] = {
65115,
},
["Evocazione: Cucciolo di Malapelle"] = {
65183,
},
["Protezione di Rivafosca"] = {
65188,
},
["Creazione Olio Sferzanebbia"] = {
65196,
},
["Nutrimento Cucciolo di Malapelle"] = {
65200,
65258,
65265,
},
["Distruzione del Manufatto"] = {
65207,
},
["Davvero Ben Nutrito"] = {
65247,
},
["Tunnel Spaziotemporale"] = {
67833,
163830,
},
["Mistura della Rabbia Infinita"] = {
65252,
},
["Mistura del Dragone del Gelo"] = {
65253,
},
["Mistura di Mojo Puro"] = {
65254,
},
["Mistura del Sangue di Pietra"] = {
65255,
},
["Costruzione"] = {
65273,
190713,
191189,
191190,
191191,
},
["Ricerca del Manufatto"] = {
65300,
},
["Chiama Orfano degli Oracoli"] = {
65352,
},
["Chiama Orfano dei Volvar"] = {
65353,
},
["Gatto Calico"] = {
65358,
},
["Evocazione: Totem del Sollievo Energizzato"] = {
65361,
},
["Cucciolo Curioso di Oracolo"] = {
65381,
},
["Cucciolo Curioso di Volvar"] = {
65382,
},
["Fiori dei Morti"] = {
65393,
},
["A Caccia"] = {
65426,
440340,
},
["Lancio Esplosivo di Strimpello"] = {
65433,
},
["Ricostruzione del Manufatto"] = {
65435,
},
["Dragone del Gelo del Gladiatore Furioso"] = {
65439,
},
["Utilizzo Telecomando del Minizeppelin"] = {
65451,
},
["Pane dei Morti"] = {
65454,
},
["Candela Spirituale"] = {
65460,
},
["Lancio Esplosivo"] = {
117631,
},
["Purifica Lacrima di Elune"] = {
65514,
},
["Evocazione: Cacciatrice Sentinella"] = {
65517,
},
["Fare il Morto"] = {
65535,
},
["Rete di Grol'dom"] = {
65580,
},
["Evocazione: Chiomaguzza Legato"] = {
65595,
},
["Occhiali Fantabirra"] = {
65607,
},
["Cuore Corrotto"] = {
396046,
},
["Verga di Dartol"] = {
65622,
65752,
},
["Elekk Rosso Grande"] = {
65637,
},
["Fiera della Luna Rapida"] = {
65638,
},
["Zampalesta Rosso Rapido"] = {
65639,
},
["Destriero Grigio Rapido"] = {
65640,
},
["Kodo Dorato Grande"] = {
65641,
},
["Turbostruzzo"] = {
65642,
},
["Montone Violaceo Rapido"] = {
65643,
},
["Raptor Viola Rapido"] = {
65644,
},
["Cavallo da Guerra Scheletrico Bianco"] = {
65645,
},
["Lupo Bordeaux Rapido"] = {
65646,
},
["Carburante da Guerra Blu"] = {
65673,
},
["Robot da Guerra"] = {
65682,
},
["Carburante da Guerra Rosso"] = {
65683,
},
["The Last Stand: Quest Complete"] = {
65731,
},
["Raggio Individua-Elfi di Malocchio"] = {
65739,
},
["Sentiero di Cenarius"] = {
65745,
},
["Evocazione: Occhi di Tonga"] = {
65751,
},
["Gomma da Masticare Rosa"] = {
65780,
},
["Pignatta Ogre"] = {
65783,
},
["Lancio Lama Rotante"] = {
1218412,
},
["Utilizzo Coltura Fungina"] = {
65849,
},
["Chiaro di Luna"] = {
299283,
},
["Gallo Magico"] = {
65917,
},
["Evocazione: Segugio del Sangue di Gilneas"] = {
65953,
},
["Esperienza"] = {
180419,
225517,
255249,
347495,
347496,
347497,
347498,
347499,
357445,
357447,
357448,
362986,
},
["Grugny"] = {
66030,
},
["Luppoli Nanici Freschi"] = {
66050,
},
["Luppoli dei Goblin Freschi"] = {
66051,
},
["Luppoli della Festa della Birra Freschi"] = {
66052,
},
["Ippogrifo del Patto d'Argento"] = {
66087,
},
["Dragofalco dei Predatori del Sole"] = {
66088,
},
["Destriero Quel'dorei"] = {
66090,
},
["Zampalesta dei Predatori del Sole"] = {
66091,
},
["Dragoserpe Scintillante"] = {
66096,
},
["Marionetta Macabra"] = {
66175,
},
["Dai il Segnale dei Pirati"] = {
66204,
},
["Fregio dei Lupi Bianchi"] = {
66214,
},
["Teletrasporto: Torneo d'Argento"] = {
66238,
},
["Stendardo della Crociata d'Argento"] = {
66241,
},
["Piazzamento Bomba di Nitronite"] = {
66268,
},
["Posizionamento Trappola per Raptor"] = {
66280,
},
["Costume da Pellegrino"] = {
66303,
},
["Cappello del Pellegrino"] = {
66304,
},
["Occhio di Zul Regale"] = {
66338,
},
["Leggi l'Estrema Unzione"] = {
66390,
},
["Spassandosela con gli Amici - Evocazione: Razzomobile"] = {
66393,
},
["Occhio di Zul Stabile"] = {
66428,
},
["Occhio di Zul Svelto"] = {
66429,
},
["Occhio di Zul Scheggiato"] = {
66431,
},
["Pietracupa Eterna"] = {
66432,
},
["Occhio di Zul Vigoroso"] = {
66434,
},
["Occhio di Zul Nebbioso"] = {
66435,
},
["Occhio di Zul Fulmineo"] = {
66439,
},
["Occhio di Zul Radioso"] = {
66441,
},
["Occhio di Zul Energizzato"] = {
66442,
},
["Occhio di Zul Infranto"] = {
66443,
},
["Occhio di Zul Torbido"] = {
66445,
},
["Rubino Cardinale Brillante"] = {
66446,
},
["Rubino Cardinale Ardito"] = {
66447,
},
["Rubino Cardinale Delicato"] = {
66448,
},
["Rubino Cardinale Preciso"] = {
66450,
},
["Ambra Regale Scaltra"] = {
66452,
},
["Rubino Cardinale Sfolgorante"] = {
66453,
},
["Gran Menu del Ringraziamento"] = {
66476,
66486,
},
["Banchetto"] = {
290464,
},
["Zircone Ieratico Solido"] = {
66497,
},
["Zircone Ieratico Sfavillante"] = {
66498,
},
["Zircone Ieratico Tempestoso"] = {
66499,
},
["Zircone Ieratico Rigido"] = {
66501,
},
["Ambra Regale Liscia"] = {
66502,
},
["Ambra Regale Mistica"] = {
66505,
},
["Ambra Regale Rapida"] = {
66506,
},
["Batti il Tamburo"] = {
66512,
},
["Tigre di Giada"] = {
66520,
},
["Apertura Gabbia Nera"] = {
66531,
},
["Confessione"] = {
126123,
},
["Pietracupa Assoluta"] = {
66554,
},
["Pietracupa Purificata"] = {
66556,
},
["Pietracupa Mutevole"] = {
66557,
},
["Pietracupa del Difensore"] = {
66560,
},
["Pietracupa del Guardiano"] = {
66561,
},
["Pietracupa Misteriosa"] = {
66562,
},
["Ametrina Incisa"] = {
66567,
},
["Ametrina Mortale"] = {
66568,
},
["Ametrina Possente"] = {
66569,
},
["Pietracupa Velata"] = {
66570,
},
["Ametrina Caparbia"] = {
66571,
},
["Pietracupa Intagliata"] = {
66572,
},
["Pietracupa Scintillante"] = {
66573,
},
["Ametrina Sprezzante"] = {
66574,
},
["Pietracupa Accurata"] = {
66576,
},
["Ametrina del Campione"] = {
66579,
},
["Ametrina Animosa"] = {
66581,
},
["Ametrina Risplendente"] = {
66582,
},
["Ametrina Feroce"] = {
66583,
},
["Ametrina Abile"] = {
66584,
},
["Ametrina Lucente"] = {
66585,
},
["Ametrina Risoluta"] = {
66586,
},
["Lancia Fiammeggiante"] = {
66588,
},
["Evocazione: l'Evocanebbie"] = {
66621,
},
["Corno da Guerra dei Kvaldir"] = {
66642,
},
["Mostra lo Stendardo Catturato"] = {
66661,
},
["Piazzamento Bomba di Nitronite Gigante"] = {
66674,
},
["Benedizione di Pace"] = {
66719,
},
["Interiora nell'Acqua"] = {
66741,
},
["Cavallo da Guerra Scheletrico Ocra"] = {
66846,
},
["Fiera dell'Alba Striata"] = {
66847,
},
["Radiosità"] = {
455393,
},
["Gran Destriero d'Argento"] = {
66906,
},
["Cavallo da Guerra d'Argento"] = {
67466,
},
["Bollicine"] = {
301975,
},
["Fuochi d'Artificio"] = {
127933,
},
["Applica Pony d'Argento"] = {
67056,
},
["Tonaca di Stoffalunare Reale"] = {
67064,
67144,
},
["Bracciali di Stoffalunare Reale"] = {
67065,
67147,
},
["Tonaca di Merlino"] = {
67066,
67146,
},
["Bracciali del Mago Ingioiellati"] = {
67079,
67145,
},
["Pettorale Corazzato Nerubiano Stregato"] = {
67080,
67136,
},
["Bracciali di Chitina Nera"] = {
67081,
67137,
},
["Pettorale Corazzato di Scaglie di Drago del Crociato"] = {
67082,
67138,
},
["Bracciali di Scaglie di Drago del Crociato"] = {
67083,
67143,
},
["Vesti dell'Eclissi Lunare"] = {
67084,
67140,
},
["Bracciali Foderati di Lunascura"] = {
67085,
67141,
},
["Corazza dell'Anatema del Cavaliere"] = {
67086,
67142,
},
["Bracciali della Morte Veloce"] = {
67087,
67139,
},
["Pettorale Corazzato del Cavaliere Bianco"] = {
67091,
67130,
},
["Bracciali Spezzalame di Saronite"] = {
67092,
67131,
},
["Corazza di Titanio"] = {
67093,
67132,
},
["Polsiere con Aculei di Titanio"] = {
67094,
67133,
},
["Pettorale Corazzato di Forgiasole"] = {
67095,
67134,
},
["Bracciali di Forgiasole"] = {
67096,
67135,
},
["Vigore Empio"] = {
428921,
},
["Saldatore a Raggio dei Goblin"] = {
67324,
},
["Dragone del Gelo del Gladiatore Implacabile"] = {
67336,
},
["Ricarnificazione"] = {
67362,
},
["Spremi Meloni"] = {
67402,
},
["Evocazione: Vortice Sinuoso"] = {
67410,
},
["Miniraptor"] = {
67413,
},
["Prole Degenere"] = {
67414,
},
["Prole di Gundrak"] = {
67415,
},
["Cucciolo Saltante"] = {
67416,
},
["Prole d'Ossidiana"] = {
67417,
},
["Cucciolo di Devasauro"] = {
67418,
},
["Cucciolo di Boccaguzza"] = {
67419,
},
["Prole Razzashi"] = {
67420,
},
["Cappello Imbrogliatore di Buttafuori di Hobart"] = {
67435,
},
["Evocazione: Vortice Furente"] = {
67501,
},
["Pantera d'Onice"] = {
67527,
},
["Cappello da Chef"] = {
67556,
},
["Evocazione: Allieva Ispettrice Goblin"] = {
67569,
},
["Monile da Difensore Colosseo 5"] = {
67653,
},
["Monile da Guaritore Colosseo 5"] = {
67667,
},
["Potenza Inafferrabile"] = {
71579,
},
["Monile da Incantatore Colosseo 5"] = {
67670,
},
["Monile da Mischia Colosseo 5"] = {
67672,
},
["Bombe Kaboom"] = {
67682,
},
["Fluidità"] = {
67683,
91173,
166354,
340087,
},
["Ospitalità"] = {
67684,
},
["Tattiche Difensive"] = {
67694,
},
["Item - Coliseum 25 Normal Healer Trinket"] = {
67698,
},
["Item - Coliseum 25 Normal Melee Trinket"] = {
67702,
},
["Item - Coliseum 25 Normal Caster Trinket"] = {
67712,
},
["Potenza Intensificata"] = {
67726,
67740,
},
["Armatura Indurita"] = {
67728,
67742,
},
["Offri Sacrificio"] = {
67733,
},
["Furia Crescente"] = {
67738,
67747,
},
["Item - Coliseum 25 Heroic Healer Trinket"] = {
67752,
},
["Item - Coliseum 25 Heroic Caster Trinket"] = {
67758,
},
["Item - Coliseum 25 Heroic Melee Trinket"] = {
67771,
},
["Rituale della Guerra di Elune"] = {
67785,
},
["Evocazione: Mastino di Gilneas"] = {
67807,
},
["Alfred"] = {
67826,
68067,
},
["Piazzamento Uovo di Avvoltoio"] = {
94215,
},
["Banane alla Nitroglicerina"] = {
67917,
},
["Evocazione: Carica Arcana"] = {
67922,
},
["Punta Raffica di Mortaio"] = {
67923,
},
["Lancio Sacerdote"] = {
68007,
},
["Lupo dell'Orda Rapido"] = {
68056,
},
["Destriero dell'Alleanza Rapido"] = {
68057,
},
["Travestimento da Naga"] = {
68167,
},
["Assalto del Tuono"] = {
68163,
},
["Aura Tridente Lamesalmastre"] = {
68171,
},
["Aura Bastone Lamesalmastre"] = {
68181,
},
["Guardiatempesta"] = {
416686,
},
["Cavallo da Guerra Bianco del Crociato"] = {
68187,
},
["Cavallo da Guerra Nero del Crociato"] = {
68188,
},
["Creazione Tavoletta di Neptulon"] = {
68201,
},
["Tagliaerba"] = {
68211,
},
["Lacrima d'Incubo"] = {
68253,
},
["SCK Scattolampo"] = {
68280,
},
["Infestazione di Sanguisughe"] = {
68290,
},
["Evocazione: Mistura dei Kodo"] = {
68304,
},
["Occhiali a Infrarossi"] = {
69303,
77396,
78049,
},
["Trasporto Bomba di Nitronite Gigante"] = {
68377,
},
["Surriscaldamento"] = {
220280,
},
["Spugna!"] = {
68413,
},
["Wrapping Paper - Dummy Spell"] = {
68417,
},
["Empty Wrapper - Dummy Spell"] = {
68418,
},
["Evocazione: Signore dell'Acqua Cocente"] = {
68422,
},
["Elusività Ebbra"] = {
68443,
101293,
127967,
},
["Spirito della Tempesta"] = {
363668,
364473,
},
["Distruzione Reliquie Corrotte"] = {
68490,
},
["Domina Demone"] = {
68524,
},
["Immune al Profumo"] = {
68529,
},
["Immune all'Acqua di Colonia"] = {
68530,
},
["Cappello Magico Scuro"] = {
68531,
},
["Richiama Mastini d'Attacco"] = {
68682,
},
["Aquilone dei Tuskarr"] = {
68767,
},
["Stallone Bianco Piccolo"] = {
68768,
},
["Raptor d'Avorio Piccolo"] = {
68769,
},
["Evocazione: Tuonassalto Rivendicata"] = {
68787,
},
["Cucciolo di Tigre Spettrale"] = {
68810,
},
["Ricucitura"] = {
239197,
},
["Anime Lamentose"] = {
242609,
},
["Evocazione: Moicano Elfo della Notte"] = {
68887,
},
["Luce Scatenata"] = {
177264,
334447,
},
["Draghetto di Onyxia"] = {
69002,
},
["Sbarramento Esplosivo"] = {
432333,
433361,
},
["Travestimento da Ambasciatore"] = {
69054,
},
["Cimitero di Aculei Ossei"] = {
273088,
},
["Tempesta d'Ossa"] = {
343411,
},
["Lancio Barilotto"] = {
69094,
},
["Lente Criomatica 16"] = {
69230,
},
["Apertura Gabbia del Crepuscolo"] = {
69217,
},
["Bengala di Segnalazione della Squadra Gob"] = {
69310,
},
["Evocazione: Spirito dell'Aquila"] = {
69340,
},
["Barca dell'Amore"] = {
227150,
},
["Evocazione: Lupo Spiritico"] = {
69390,
},
["Draco di Onyxia"] = {
69395,
},
["Evocazione: Tuonassalto Rinforzata"] = {
69419,
},
["Cuore di Arkkoroc"] = {
69437,
},
["Spruzzo di Profumo"] = {
69445,
},
["Cucciolo di Segugio del Nucleo"] = {
69452,
},
["Percussione Tamburo"] = {
69453,
},
["Campione di Cioccolato"] = {
69489,
},
["Collezionista Ammaliante"] = {
69510,
},
["Creazione Braccialetto Portafortuna Amoroso"] = {
69531,
},
["Cucciolo di Grifone"] = {
69535,
},
["Cucciolo di Viverna dei Venti"] = {
69536,
},
["Tigre Zipao"] = {
69539,
},
["Monaco Pandaren"] = {
69541,
},
["Spruzzo di Acqua di Colonia"] = {
69563,
},
["Lancio Acqua"] = {
401112,
},
["Evocazione: Sacerdote Aviotrasportato"] = {
69624,
},
["Reclama Aree Edificabili sulla Spiaggia"] = {
69648,
},
["Pece Ardente"] = {
71030,
},
["Piccolo K.T."] = {
69677,
},
["LTF"] = {
69743,
},
["Generatore del Campo di Invisibilità"] = {
69744,
},
["Distintivo d'Encomio dei Figli di Hodir"] = {
69757,
},
["Creazione Fuoco d'Artificio Perpetuo Viola"] = {
69773,
},
["Creazione Idolo di Ogre Scolpito"] = {
69777,
},
["Riforgiatura della Quel'Delar"] = {
69838,
},
["Cura Montanaro Ferito"] = {
69855,
},
["Stendardo di Koroth Abbattuto"] = {
69858,
},
["Lancio Manufatto Inestimabile"] = {
434661,
},
["Tempra Quel'Delar"] = {
69922,
},
["Evocazione: Roccetta Basaltica"] = {
69947,
},
["Acume"] = {
429007,
444109,
},
["Costrizione di Quel'Delar"] = {
70013,
},
["Gelo Permanente"] = {
170225,
170293,
},
["Soffia Corno della Sfida"] = {
70155,
},
["Analisi della Fragranza dell'Aria"] = {
70192,
},
["Val'kyr"] = {
126695,
},
["Profumo \"Vittoria\""] = {
70233,
},
["Profumo \"Incantatrice\""] = {
70234,
},
["Profumo \"Per Sempre\""] = {
70235,
},
["Colonia \"Bravado\""] = {
70242,
},
["Colonia \"Maliziosa\""] = {
70243,
},
["Colonia \"Erudizione Magica\""] = {
70244,
},
["Mantello di Catenaccio"] = {
70287,
},
["Assalto Glaciale"] = {
279854,
},
["Catturato!"] = {
370823,
},
["Gabbia Cerebrale"] = {
70313,
},
["Coccarda d'Eccellenza"] = {
72968,
},
["Semi Curativi"] = {
70458,
},
["Esegui Rito Funebre"] = {
70476,
},
["Purificazione della Quel'Delar"] = {
70477,
70548,
},
["Kaja'Cola"] = {
70478,
201134,
},
["Gambiere della Morte Intrecciata"] = {
70550,
},
["Stivali di Mortefredda"] = {
70551,
},
["Gambiere di Fontemagica"] = {
70552,
},
["Grancalzari della Consacrazione"] = {
70553,
},
["Pantaloni della Natura Incontenibile"] = {
70554,
},
["Stivali Benedetti Cenariani"] = {
70555,
},
["Gambiere Lamardita"] = {
70556,
},
["Calzature della Morte Imminente"] = {
70557,
},
["Gambiere Infuse di Fulmini"] = {
70558,
},
["Stivali della Terranima"] = {
70559,
},
["Gambali Foderati Draconici Scheggiaossa"] = {
70560,
},
["Stivali Solidi Rocciosi"] = {
70561,
},
["Kilt Corazzato d'Acciaio Puro"] = {
70562,
},
["Stivali Protettori della Vita"] = {
70563,
},
["Gambali Corazzati della Morte Dolorosa"] = {
70565,
},
["Tritaossa dell'Inferno di Ghiaccio"] = {
70566,
},
["Pilastri del Vigore"] = {
70567,
},
["Stivali della Rappresaglia Reale"] = {
70568,
},
["Caramella Cuoricino"] = {
70574,
70575,
70576,
70577,
70578,
70579,
70580,
70581,
},
["Vendetta della Luce"] = {
1253867,
1253868,
1253869,
1253870,
},
["Carlino Carino"] = {
70613,
},
["Agita Torcia"] = {
70631,
},
["Stendardo delle Lame Ardenti"] = {
295037,
},
["Biglietto Amoroso"] = {
70771,
70774,
70777,
70779,
},
["Talismano di Belysra"] = {
70797,
},
["Richiamo dei Grinfiarossa"] = {
70874,
},
["Scuola del Famiglio"] = {
70884,
},
["Corda del Raptor"] = {
70927,
},
["Corno di Tal'doren"] = {
71061,
},
["Rosa Amorosa"] = {
71087,
},
["Bramosia Insoddisfatta"] = {
71168,
},
["Fuochi d'Artificio Controllati a Distanza"] = {
71170,
},
["Sabotaggio"] = {
149511,
},
["Globo Congelato"] = {
361372,
397646,
397710,
397712,
},
["Spezzacuori X-45"] = {
71342,
},
["Cattura Seme di Pianta Sferzante"] = {
71349,
},
["Esperienza del Cimelio Bonus +5%"] = {
71354,
},
["Stocco dei Patrioti Gilneani"] = {
71388,
},
["Item - Icecrown 25 Emblem Melee Trinket"] = {
71397,
},
["Item - Icecrown 10 Normal Melee Trinket"] = {
71402,
},
["Item - Icecrown Dungeon Melee Trinket"] = {
71404,
},
["Condensatore della Furia"] = {
71406,
71545,
348249,
},
["Apertura Noce di Cocco"] = {
71421,
},
["+10 Competenza in Pesca"] = {
71435,
},
["Item - Icecrown 25 Normal Melee Trinket"] = {
71519,
},
["Item - Icecrown 10 Heroic Melee Trinket"] = {
71540,
},
["Item - Icecrown 25 Heroic Melee Trinket"] = {
71562,
},
["Precisione Mortale"] = {
71563,
},
["Item - Icecrown Dungeon Healer Trinket"] = {
71567,
},
["Urgenza"] = {
71568,
},
["Fermezza Aumentata"] = {
71569,
},
["Item - Icecrown 10 Normal Caster Trinket"] = {
71571,
},
["Item - Icecrown 10 Heroic Caster Trinket"] = {
71573,
},
["Item - Icecrown 10 Normal Tank Trinket"] = {
71576,
},
["Item - Icecrown 10 Heroic Tank Trinket"] = {
71578,
},
["Icecrown - Reputation Ring - Caster Path"] = {
71581,
},
["Item - Icecrown 25 Emblem Healer Trinket"] = {
71585,
},
["Item - Icecrown 25 Normal Caster Trinket 1 Base"] = {
71602,
},
["Item - Icecrown 25 Normal Caster Trinket 2"] = {
71606,
},
["Rilascio della Luce"] = {
71607,
71646,
},
["Item - Icecrown 25 Normal Healer Trinket 2"] = {
71611,
},
["Item - Icecrown 25 Normal Tank Trinket 1"] = {
71634,
},
["Difesa di Dalaran"] = {
71635,
71638,
},
["Item - Icecrown 25 Heroic Caster Trinket 2"] = {
71637,
},
["Item - Icecrown 25 Heroic Tank Trinket 1"] = {
71640,
},
["Item - Icecrown 25 Heroic Healer Trinket 2"] = {
71642,
},
["Item - Icecrown 25 Heroic Caster Trinket 1 Base"] = {
71645,
},
["Meccanosqualo a Vapore"] = {
71648,
},
["Icecrown - Reputation Ring - Melee Path"] = {
71650,
},
["Icecrown - Reputation Ring - Tank Path"] = {
71653,
},
["Icecrown - Reputation Ring - Healer Path"] = {
71655,
},
["Scovafossili 3000"] = {
71684,
},
["Pescatore"] = {
71692,
},
["Scava Osso Enorme di Dinosauro"] = {
71697,
},
["Bomba Intelligente"] = {
71755,
},
["Lancio Carne"] = {
71775,
},
["Dragone del Gelo del Gladiatore Infuriato"] = {
71810,
},
["Item - Icecrown 25 Normal Ranged Weapon Proc"] = {
71835,
},
["Item - Icecrown 25 Heroic Ranged Weapon Proc"] = {
71836,
},
["Melmina Tossica"] = {
71840,
},
["Item - Icecrown 25 Normal Caster Weapon Proc"] = {
71845,
},
["Item - Icecrown 25 Heroic Caster Weapon Proc"] = {
71846,
},
["Stendardo del Cartello degli Acqualorda"] = {
1218159,
},
["Item - Icecrown 25 Normal Healer Weapon Proc"] = {
71865,
},
["Item - Icecrown 25 Heroic Healer Weapon Proc"] = {
71868,
},
["Item - Icecrown 25 Normal Tank Weapon Proc"] = {
71871,
},
["Item - Icecrown 25 Heroic Tank Weapon Proc"] = {
71873,
},
["Item - Icecrown 25 Normal Dagger Proc"] = {
71880,
},
["Item - Icecrown 25 Heroic Dagger Proc"] = {
71892,
},
["Offerte Funebri"] = {
71898,
},
["Item - Shadowmourne Legendary"] = {
71903,
},
["Pony Gonfiabile Irresistibile"] = {
71914,
},
["Visuale Maschera Antigas (Viola)"] = {
71947,
},
["Raschiatura Pece"] = {
71969,
71978,
},
["Odori Vili"] = {
71988,
},
["Incubo Bianco"] = {
278541,
},
["Sistema Feticcio Territoriale"] = {
72070,
},
["Invincibile"] = {
72286,
},
["Item - Icecrown Reputation Ring Melee"] = {
72413,
},
["Item - Icecrown Reputation Ring Tank Trigger"] = {
72415,
},
["Item - Icecrown Reputation Ring Caster Trigger"] = {
72417,
},
["Item - Icecrown Reputation Ring Healer Trigger"] = {
72419,
},
["Infusione Vitale"] = {
72424,
},
["Lancio Rum Incendiario"] = {
72520,
},
["Richiamo di Megs"] = {
72547,
},
["Body And Soul: Yngwie's Body - Master"] = {
72652,
},
["Lancio Carne di Iena"] = {
72659,
},
["Odore del Sangue"] = {
213887,
277679,
},
["Abracadavere!"] = {
72770,
},
["Dominatore della Progenie del Gelo Glaciale"] = {
72807,
},
["Dominatore della Progenie del Gelo Insanguinato"] = {
72808,
},
["Colloca le Offerte Consacrate"] = {
72853,
},
["Stivali Razzo Superpotenziati"] = {
72891,
},
["Impresa"] = {
171631,
},
["Stivali Razzo Infusi di Polverina Divertente"] = {
72971,
},
["Completo da Ogre Restaurato"] = {
72984,
},
["Lama dell'Ombra"] = {
413523,
},
["Scarpzooka"] = {
73066,
},
["Lancio Bocconcino"] = {
73068,
},
["Rilascia Radiageigatron"] = {
73082,
},
["Guinzaglio per Murloc"] = {
73108,
95847,
},
["Bastonpruno"] = {
73141,
},
["Vigilanza"] = {
454679,
},
["Corniola Sfolgorante"] = {
73224,
},
["Zefirite Tempestosa"] = {
73229,
},
["Alicite Scaltra"] = {
73231,
},
["Pietra Notturna del Difensore"] = {
73242,
},
["Pietra Notturna del Guardiano"] = {
73244,
},
["Pietra Notturna Purificata"] = {
73245,
},
["Pietra Notturna Astiosa"] = {
73248,
},
["Essonite Lucida"] = {
73258,
},
["Essonite Incisa"] = {
73260,
},
["Essonite Mortale"] = {
73262,
},
["Essonite Possente"] = {
73263,
},
["Essonite Feroce"] = {
73264,
},
["Essonite Abile"] = {
73265,
},
["Essonite Sprezzante"] = {
73266,
},
["Essonite Eccellente"] = {
73269,
},
["Essonite Affilata"] = {
73271,
},
["Diaspro Regale"] = {
73272,
},
["Diaspro Svelto"] = {
73273,
},
["Diaspro Penetrante"] = {
73275,
},
["Diaspro Stabile"] = {
73276,
},
["Diaspro Vigoroso"] = {
73277,
},
["Diaspro Fulmineo"] = {
73278,
},
["Diaspro Zen"] = {
73280,
},
["Piazzamento Candela del Richiamo"] = {
73287,
},
["Nerodestriero Cremisi"] = {
73313,
},
["Illusione dei Nani del Gelo"] = {
73320,
},
["Portale: Dalaran"] = {
73324,
},
["Balzo della Fede"] = {
384975,
441471,
441472,
},
["Insegna dell'Araldo della Luce"] = {
73326,
},
["Lamento degli Alti Nobili"] = {
73331,
},
["Rubino Infernale Ardito"] = {
73335,
},
["Rubino Infernale Delicato"] = {
73336,
},
["Rubino Infernale Sfolgorante"] = {
73337,
},
["Rubino Infernale Brillante"] = {
73338,
},
["Rubino Infernale Preciso"] = {
73339,
},
["Zaffiro Oceanico Solido"] = {
73340,
},
["Zaffiro Oceanico Sfavillante"] = {
73341,
},
["Zaffiro Oceanico Tempestoso"] = {
73343,
},
["Zaffiro Oceanico Rigido"] = {
73344,
},
["Ambra Pregiata Scaltra"] = {
73345,
},
["Ambra Pregiata Liscia"] = {
73346,
},
["Ambra Pregiata Mistica"] = {
73347,
},
["Ambra Pregiata Rapida"] = {
73348,
},
["Ambra Pregiata Fratturata"] = {
73349,
},
["Occhio Demoniaco Assoluto"] = {
73350,
},
["Occhio Demoniaco Mutevole"] = {
73351,
},
["Occhio Demoniaco del Difensore"] = {
73352,
},
["Occhio Demoniaco Eterno"] = {
73353,
},
["Occhio Demoniaco del Guardiano"] = {
73354,
},
["Occhio Demoniaco Purificato"] = {
73355,
},
["Occhio Demoniaco Intagliato"] = {
73356,
},
["Occhio Demoniaco Scintillante"] = {
73357,
},
["Occhio Demoniaco Astioso"] = {
73358,
},
["Occhio Demoniaco Velato"] = {
73359,
},
["Occhio Demoniaco Accurato"] = {
73360,
},
["Topazio Ardente Lucido"] = {
73361,
},
["Topazio Ardente Risoluto"] = {
73362,
},
["Topazio Ardente Inciso"] = {
73364,
},
["Topazio Ardente Mortale"] = {
73365,
},
["Topazio Ardente Possente"] = {
73366,
},
["Topazio Ardente Feroce"] = {
73367,
},
["Topazio Ardente Abile"] = {
73368,
},
["Topazio Ardente Sprezzante"] = {
73369,
},
["Topazio Ardente Esperto"] = {
73370,
},
["Topazio Ardente Capace"] = {
73371,
},
["Topazio Ardente Eccellente"] = {
73372,
},
["Topazio Ardente Astuto"] = {
73373,
},
["Topazio Ardente Affilato"] = {
73374,
},
["Smeraldo Onirico Regale"] = {
73375,
},
["Smeraldo Onirico Svelto"] = {
73376,
},
["Smeraldo Onirico Scheggiato"] = {
73377,
},
["Smeraldo Onirico Penetrante"] = {
73378,
},
["Smeraldo Onirico Stabile"] = {
73379,
},
["Smeraldo Onirico Vigoroso"] = {
73380,
},
["Smeraldo Onirico Fulmineo"] = {
73381,
},
["Smeraldo Onirico Poderoso"] = {
73382,
},
["Smeraldo Onirico Zen"] = {
73383,
},
["Smeraldo Onirico del Sensei"] = {
73384,
},
["Arresto"] = {
73387,
},
["Occhio di Chimera Ardito"] = {
73396,
},
["Occhio di Chimera Delicato"] = {
73397,
},
["Occhio di Chimera Sfolgorante"] = {
73398,
},
["Occhio di Chimera Brillante"] = {
73399,
},
["Occhio di Chimera Preciso"] = {
73400,
},
["Occhio di Chimera Solido"] = {
73401,
},
["Occhio di Chimera Sfavillante"] = {
73402,
},
["Occhio di Chimera Tempestoso"] = {
73403,
},
["Occhio di Chimera Rigido"] = {
73404,
},
["Occhio di Chimera Scaltro"] = {
73405,
},
["Occhio di Chimera Liscio"] = {
73406,
},
["Occhio di Chimera Mistico"] = {
73407,
},
["Occhio di Chimera Rapido"] = {
73408,
},
["Occhio di Chimera Fratturato"] = {
73409,
},
["Sacchetto di Granate"] = {
73417,
},
["Addomesticamento Pipistrello Vampirico del Vespro"] = {
73461,
},
["Addomesticamento Orso Appestato"] = {
73462,
},
["Addomesticamento Ragno Telanotte Malvagio"] = {
73463,
},
["Diamante Spirito Tenebroso Lesto"] = {
73464,
},
["Diamante Spirito Tenebroso Caotico"] = {
73465,
},
["Diamante Spirito Tenebroso Tonificante"] = {
73466,
},
["Diamante Spirito Tenebroso Perpetuo"] = {
73467,
},
["Diamante Spirito Tenebroso Austero"] = {
73468,
},
["Diamante Spirito Tenebroso Fulgente"] = {
73469,
},
["Diamante Spirito Tenebroso Cinereo"] = {
73470,
},
["Diamante Spirito Tenebroso Rivitalizzante"] = {
73471,
},
["Diamante Spirito Tenebroso Distruttivo"] = {
73472,
},
["Diamante Spirito Tenebroso Potente"] = {
73473,
},
["Diamante Spirito Tenebroso Enigmatico"] = {
73474,
},
["Diamante Spirito Tenebroso Impassibile"] = {
73475,
},
["Diamante Spirito Tenebroso Misero"] = {
73476,
},
["Vera delle Lame"] = {
73498,
},
["Bivalve Abissale"] = {
73500,
},
["Anello degli Elementi Combattenti"] = {
73502,
},
["Vera di Moebius d'Elementio"] = {
73503,
},
["Girocollo d'Elementio Attorcigliato"] = {
73504,
},
["Occhio delle Molte Morti"] = {
73505,
},
["Custode d'Elementio"] = {
73506,
},
["Raggio della Pietra Notturna"] = {
73507,
},
["Anello del Distruttore d'Elementio"] = {
73520,
},
["Medaglione d'Elementio Ardente"] = {
73521,
},
["Re dei Cinghiali"] = {
73522,
},
["Pantera Demoniaca"] = {
73549,
},
["Guardiano Terrigeno"] = {
73550,
},
["Serpente Ingioiellato"] = {
73551,
},
["Gufo Onirico"] = {
73552,
},
["Kaja'Cola Zero-Uno"] = {
73583,
},
["Polvere Stellare"] = {
73619,
},
["Occhiali da Sole con Strass"] = {
73623,
},
["Monocolo di Zaffiro dell'Orefice"] = {
73624,
73626,
},
["Monocolo di Rubino dell'Orefice"] = {
73625,
},
["Monocolo d'Ambra dell'Orefice"] = {
73627,
},
["Polvere Stellare n. 2"] = {
73667,
},
["Totem dell'Estrazione del Veleno"] = {
73673,
},
["Pietra dell'Anima di Scoppiaombra"] = {
73702,
},
["Cannocchiale di Thonk"] = {
73817,
},
["Caccia"] = {
1245050,
1245054,
1253219,
},
["Motivazione"] = {
74035,
},
["Icecrown - Reputation Ring - Strength Path"] = {
73961,
},
["Addestramento Mentale"] = {
73984,
},
["Affissione Manifesto"] = {
74033,
74098,
},
["Incenso Acceso"] = {
74075,
},
["Evocazione: Spirito di Lo'gosh"] = {
74475,
},
["Evocazione: Spirito di Goldrinn"] = {
74474,
},
["Stordimento Recluta"] = {
74087,
},
["Maestria"] = {
74132,
74226,
74238,
104338,
165485,
165535,
},
["Evocazione: il Figlio di Smolderos"] = {
74138,
},
["Nutrimento del Figlio di Smolderos"] = {
74142,
},
["Effettua Discorso"] = {
74148,
74222,
},
["Bolla d'Aria"] = {
74151,
77825,
},
["Schiera Robomacellaio"] = {
74175,
},
["Lancia di Fuoco Crepuscolare Equipaggiata"] = {
74180,
},
["Essenza Celestiale Superiore"] = {
74186,
},
["Essenza Celestiale Inferiore"] = {
74187,
},
["Creazione Frammento Divino"] = {
74188,
},
["Vitalità della Terra"] = {
74189,
},
["Attributi Vigorosi"] = {
74191,
},
["Potenza Inferiore"] = {
74192,
},
["Forza Eccezionale"] = {
74212,
104390,
130749,
},
["Armatura Vigorosa"] = {
74214,
},
["Celerità Superiore"] = {
74220,
74239,
104407,
104416,
104417,
},
["Cantacuore"] = {
74225,
},
["Torrente di Potere"] = {
74242,
},
["Calcaventi"] = {
74244,
},
["Colpo Critico Superiore"] = {
74247,
74248,
},
["Attributi Impareggiabili"] = {
74250,
},
["Passo dell'Assassino"] = {
74252,
},
["Calcalava"] = {
74253,
},
["Maestria Superiore"] = {
74255,
},
["Camuffamento del Culto"] = {
74267,
},
["Conchiglia a Spirale"] = {
76350,
},
["Chiusura Portale del Sogno"] = {
74409,
},
["Cattura Anima Gordok"] = {
74415,
},
["Messaggero del Giorno del Giudizio"] = {
74491,
},
["Cuoio Selvaggio"] = {
74493,
},
["Nutrimento con Bacche"] = {
74513,
},
["Crisi d'Identità"] = {
74589,
},
["Salvataggio"] = {
254276,
},
["Richiamo dell'Ippogrifo"] = {
74674,
},
["Lazo"] = {
173686,
174070,
1218551,
},
["Richiamo del Fuoco Fatuo"] = {
74738,
},
["Richiamo del Treant"] = {
74756,
},
["Bottiglia di Grog"] = {
75541,
75542,
},
["Asservimento"] = {
74763,
},
["Bomba di Vernice"] = {
74797,
},
["Evocazione: Verinias"] = {
74804,
},
["Coprimantello di Gnomeregan"] = {
74842,
},
["Ippogrifo Fiammeggiante"] = {
74856,
},
["Statua Istantanea"] = {
74890,
},
["Sintonizza"] = {
74903,
},
["Rinoceronte Bianco Lanoso"] = {
74918,
},
["Gelotto"] = {
74932,
},
["Ping"] = {
294447,
},
["Via, rane, via!"] = {
74977,
},
["Pinzata"] = {
345669,
},
["Sottometti Naga"] = {
75005,
},
["Tamburi della Guerra di Vol'jin"] = {
75102,
},
["Telecomando del Meccanorazzo Blu"] = {
75111,
},
["Robottino Spaziale a Molla Blu"] = {
75134,
},
["Pupazzo Blu Piccino"] = {
75135,
},
["Portale Etereo"] = {
75136,
},
["Rete di Telardente"] = {
75148,
},
["Ornamento Magico Spettrale"] = {
75149,
},
["Ornamento Magico Spettrale Potente"] = {
75150,
75310,
},
["Ornamento Magico Incantato"] = {
75151,
},
["Ornamento Magico Incantato Potente"] = {
75152,
75309,
},
["Cavalca Tartaruga di Mare"] = {
75189,
},
["Domatore delle Fiamme"] = {
75206,
},
["Cavalluccio Marino di Vashj'ir"] = {
75207,
},
["Taglio"] = {
258657,
289597,
},
["Veste da Camera Nera di Telardente"] = {
75288,
},
["Cilindro d'Alta Società"] = {
75289,
},
["Cintura delle Profondità"] = {
75298,
},
["Cintura Senza Sogni"] = {
75299,
},
["Brachette degli Incubi Svaniti"] = {
75300,
},
["Brache dell'Ascensione di Fuoco"] = {
75301,
},
["Pantaloni di Stoffardente Malvagi"] = {
75302,
},
["Tonaca di Stoffardente Malvagia"] = {
75303,
},
["Copricapo di Stoffardente Malvagio"] = {
75304,
},
["Tonaca di Telardente Malvagia"] = {
75305,
},
["Copricapo di Telardente Malvagio"] = {
75306,
},
["Pantaloni di Telardente Malvagi"] = {
75307,
},
["Sacca dell'Illusione"] = {
75308,
},
["Tsunami"] = {
89183,
},
["Lancia da Caccia di Toshe"] = {
75342,
},
["Gonfia Palloncino"] = {
75346,
},
["Cazzotti"] = {
394019,
},
["Esca per squali"] = {
75400,
},
["Adunata"] = {
433115,
},
["Item - Chamber of Aspects 25 Melee Trinket"] = {
75455,
},
["Item - Chamber of Aspects 25 Heroic Melee Trinket"] = {
75457,
},
["Item - Chamber of Aspects 25 Nuker Trinket"] = {
75465,
},
["Item - Chamber of Aspects 25 Heroic Nuker Trinket"] = {
75474,
},
["Item - Chamber of Aspects 25 Tank Trinket"] = {
75475,
},
["Item - Chamber of Aspects 25 Heroic Tank Trinket"] = {
75481,
},
["Occhi del Crepuscolo"] = {
75490,
75495,
},
["Orgoglio di Gnomeregan"] = {
75531,
},
["Orgoglio dei Lanciascura"] = {
75532,
},
["Lascia Esca"] = {
75535,
},
["Ascendenza delle Fiamme"] = {
75554,
},
["Lancio Globo d'Acqua"] = {
75564,
},
["Spezza Magnetite"] = {
75594,
},
["Tappeto Volante Gelato"] = {
75596,
75597,
},
["Drago Celestiale"] = {
75613,
},
["Destriero Celestiale"] = {
75614,
},
["Casco da Immersione della Turbochiatta"] = {
75651,
},
["Ping Guardia"] = {
75682,
},
["Palanchino del Pirata"] = {
75689,
},
["Coprimantello dei Lanciascura"] = {
75693,
},
["Semi della Discordia"] = {
75724,
},
["Crescita Sfrenata"] = {
278515,
},
["Barca"] = {
76203,
},
["Estrattore per Anemoni"] = {
75868,
},
["Piccolo XT"] = {
75906,
},
["Razzo da Viaggio X-53"] = {
75973,
},
["Zaino Razzo d'Emergenza"] = {
162896,
},
["Infiorescenza"] = {
184879,
},
["Applica Sostanze Chimiche degli Anemoni"] = {
76033,
},
["Ferita Bruciante"] = {
346279,
},
["Trasporto Orso"] = {
76119,
},
["Potenziato a fuoco"] = {
76139,
},
["Potenziato a terra"] = {
76142,
},
["Potenziato a vento"] = {
76145,
},
["Potenziato ad acqua"] = {
76148,
},
["Fibbia d'Ebanacciaio"] = {
76168,
76439,
},
["Guanti Lunghi d'Obsidio Indurito"] = {
76180,
},
["Cintura d'Obsidio Indurito"] = {
76181,
},
["Stivali d'Obsidio Indurito"] = {
76182,
},
["Furia del Lupo"] = {
76201,
97498,
97605,
},
["Evocazione: Mistico delle Fiamme di Smeraldo"] = {
76212,
},
["Distruzione Nucleo"] = {
76241,
},
["Spallacci d'Obsidio Indurito"] = {
76258,
},
["Gambali Foderati d'Obsidio Indurito"] = {
76259,
},
["Elmo d'Obsidio Indurito"] = {
76260,
},
["Pettorale Corazzato d'Obsidio Indurito"] = {
76261,
},
["Bracciali d'Acciaio Rosso"] = {
76262,
},
["Guanti Lunghi d'Acciaio Rosso"] = {
76263,
},
["Cintura d'Acciaio Rosso"] = {
76264,
},
["Stivali d'Acciaio Rosso"] = {
76265,
},
["Spallacci d'Acciaio Rosso"] = {
76266,
},
["Gambali Foderati d'Acciaio Rosso"] = {
76267,
},
["Elmo d'Acciaio Rosso"] = {
76269,
},
["Pettorale Corazzato d'Acciaio Rosso"] = {
76270,
},
["Bracciali dei Forgiatuono"] = {
76280,
},
["Guanti Lunghi dei Forgiatuono"] = {
76281,
},
["Cintura dei Forgiatuono"] = {
76283,
},
["Stivali dei Forgiatuono"] = {
76285,
},
["Spallacci dei Forgiatuono"] = {
76286,
},
["Gambali Foderati dei Forgiatuono"] = {
76287,
},
["Elmo dei Forgiatuono"] = {
76288,
},
["Pettorale Corazzato dei Forgiatuono"] = {
76289,
},
["Scudo d'Obsidio Indurito"] = {
76291,
},
["Scudo dei Forgiatuono"] = {
76293,
},
["Spaccaterra"] = {
375685,
389113,
397639,
397641,
397643,
435018,
435021,
435023,
435025,
},
["Esca per Orca"] = {
76382,
},
["Corno di Cenarius"] = {
76421,
},
["Rasoio del Decapitatore"] = {
76433,
},
["Daga Geloforgiata"] = {
76434,
},
["Pugnale Forgiato nel Fuoco"] = {
76435,
},
["Martello della Forza della Vita"] = {
76436,
},
["Spadone del Boia d'Obsidio"] = {
76437,
},
["Chiave Universale d'Obsidio"] = {
76438,
94574,
},
["Chiodatura di Pirio per Scudo"] = {
76440,
92437,
},
["Chiodatura d'Elementio per Scudo"] = {
76441,
92433,
},
["Catena per Arma di Pirio"] = {
76442,
93448,
},
["Usbergo d'Elementio Indurito"] = {
76443,
},
["Cinturone d'Elementio Indurito"] = {
76444,
},
["Corazza Mortale d'Elementio"] = {
76445,
},
["Cinturone della Pena d'Elementio"] = {
76446,
},
["Corazza Foderata d'Elementio Leggero"] = {
76447,
},
["Cintura d'Elementio Leggero"] = {
76448,
},
["Lama Incantata d'Elementio"] = {
76449,
},
["Martello d'Elementio"] = {
76450,
},
["Falce d'Elementio"] = {
76451,
},
["Rompiossa d'Elementio"] = {
76452,
},
["Daga d'Elementio"] = {
76453,
},
["Scudo della Terra d'Elementio"] = {
76454,
},
["Scudo della Tempesta d'Elementio"] = {
76455,
},
["Bracciali di Pirio Malvagi"] = {
76456,
},
["Guanti Lunghi di Pirio Malvagi"] = {
76457,
},
["Cintura di Pirio Malvagia"] = {
76458,
},
["Stivali di Pirio Malvagi"] = {
76459,
},
["Spallacci di Pirio Malvagi"] = {
76461,
},
["Gambali Foderati di Pirio Malvagi"] = {
76462,
},
["Elmo di Pirio Malvagio"] = {
76463,
},
["Pettorale Corazzato di Pirio Malvagio"] = {
76464,
},
["Bracciali di Pirio Preziosi Malvagi"] = {
76465,
},
["Guanti Lunghi di Pirio Preziosi Malvagi"] = {
76466,
},
["Cintura di Pirio Preziosa Malvagia"] = {
76467,
},
["Stivali di Pirio Preziosi Malvagi"] = {
76468,
},
["Spallacci di Pirio Preziosi Malvagi"] = {
76469,
},
["Gambali Foderati di Pirio Preziosi Malvagi"] = {
76470,
},
["Elmo di Pirio Prezioso Malvagio"] = {
76471,
},
["Pettorale Corazzato di Pirio Prezioso Malvagio"] = {
76472,
},
["Guisarma d'Obsidio"] = {
76474,
},
["Tesoro Finto"] = {
76488,
},
["Lancio Barile"] = {
434376,
},
["Creazione Spuntino Marino Incantato"] = {
76536,
},
["Lancio Spuntino Marino"] = {
76550,
},
["Piazzamento Teschio di Draco"] = {
76559,
},
["Visceri di Granchio"] = {
76581,
},
["Squarcio del Vuoto"] = {
472696,
472852,
472859,
472866,
},
["Tamburi della Divinità Tartaruga"] = {
76607,
},
["Creazione Medaglione di Dama Ga-Ga"] = {
76644,
},
["Rilascia Esca"] = {
76694,
},
["Offerta"] = {
76724,
},
["Chiamata di Blaithe"] = {
76759,
},
["Fissaggio Catena"] = {
76795,
},
["Bastone dell'Anima"] = {
76873,
},
["Dissolvi Minerale"] = {
76958,
},
["Raschietto di Incendicite"] = {
77020,
},
["Rituale Interrotto"] = {
87026,
87142,
},
["Martello di Peltro"] = {
77275,
},
["Lama della Vegliante Naz'jar"] = {
77292,
},
["Corredo da Calco Rudimentale"] = {
77295,
},
["Prigione degli Alti Nobili"] = {
77306,
},
["Rifornimenti di Munizioni"] = {
77313,
},
["Incenerimento Totem"] = {
77314,
},
["Vera di Zoccolo Spezzato"] = {
77327,
},
["Razzo di Segnalazione"] = {
77346,
},
["Veggenza"] = {
86382,
},
["Pugnale di Pietra"] = {
77380,
},
["Allestisci un Impianto di Trivellazione"] = {
77390,
},
["Una Preghiera per Aviana"] = {
77394,
},
["Piazzamento Dinamite"] = {
77416,
},
["Raccolta Granito Carbonizzato"] = {
77420,
},
["Rifornimento Armi"] = {
77526,
},
["Rituale del Sangue"] = {
187395,
},
["Sovraccarico della Pompa"] = {
77585,
},
["Fischietto dell'Ippogrifo di Thal'darah"] = {
77631,
},
["Ping Bunny"] = {
122816,
},
["Lancio Fune"] = {
77664,
398591,
},
["Turbinio di Fuoco"] = {
361451,
397207,
397715,
397717,
431777,
432746,
432748,
432750,
},
["Pietrafiato"] = {
77671,
},
["Bengala d'Emergenza"] = {
77741,
342909,
},
["Ruggito Impetuoso"] = {
441497,
441498,
},
["Guscio di Tortolla"] = {
77770,
},
["Consegna Runa del Ritorno"] = {
77819,
},
["Estrazione Manufatti"] = {
77821,
},
["Vessillo dell'Alleanza"] = {
77935,
},
["Vessillo dell'Orda"] = {
77951,
},
["Esca"] = {
78047,
81945,
377850,
},
["Tracciamento"] = {
474095,
},
["Intoccabile"] = {
295277,
},
["Potenziamento d'Armatura Selvaggio Pesante"] = {
78166,
78437,
},
["Protezioni Strinate"] = {
78169,
78419,
},
["Protezioni del Crepuscolo"] = {
78170,
78420,
},
["Protezioni di Scaglie di Drago"] = {
78171,
78477,
},
["Protezioni di Scaglianera"] = {
78172,
78478,
},
["Zero Assoluto"] = {
334692,
},
["Evocazione: Bombanguilla"] = {
78277,
78514,
},
["Dominio Creatura"] = {
78287,
},
["Frustali"] = {
78315,
},
["Potenza Vudù"] = {
78336,
},
["Soffia Corno da Guerra dei Coboldi"] = {
78341,
},
["Bomba a Gas Naturale"] = {
78348,
},
["Attrezzatura Antincendio"] = {
78363,
},
["Totem di Confinamento di Erunak"] = {
78365,
},
["Mantello Selvaggio"] = {
78380,
},
["Mini Thor"] = {
78381,
},
["Bracciali dello Tsunami"] = {
78388,
},
["Cintura dello Tsunami"] = {
78396,
},
["Bracciali del Marchio Oscuro"] = {
78398,
},
["Guanti del Marchio Oscuro"] = {
78399,
},
["Bracciali Rinforzati dal Vento"] = {
78400,
},
["Guanti Rinforzati dal Vento"] = {
78401,
},
["Bracciali di Guscio Tagliente"] = {
78402,
},
["Spallacci di Guscio Tagliente"] = {
78404,
},
["Mantello di Scaglie Indurite"] = {
78405,
},
["Guanti dello Tsunami"] = {
78406,
},
["Stivali del Marchio Oscuro"] = {
78407,
},
["Stivali Rinforzati dal Vento"] = {
78408,
},
["Stivali di Guscio Tagliente"] = {
78409,
},
["Stivali dello Tsunami"] = {
78410,
},
["Spallacci del Marchio Oscuro"] = {
78411,
},
["Cintura Rinforzata dal Vento"] = {
78413,
},
["Guanti di Guscio Tagliente"] = {
78414,
},
["Spallacci dello Tsunami"] = {
78415,
},
["Cintura del Marchio Oscuro"] = {
78416,
},
["Spallacci Rinforzati dal Vento"] = {
78417,
},
["Cintura di Guscio Tagliente"] = {
78418,
},
["Corazza Foderata dello Tsunami"] = {
78423,
},
["Elmo del Marchio Oscuro"] = {
78424,
},
["Gambiere Rinforzate dal Vento"] = {
78425,
},
["Elmo di Guscio Tagliente"] = {
78426,
},
["Gambiere dello Tsunami"] = {
78427,
},
["Corazza Foderata del Marchio Oscuro"] = {
78428,
},
["Armatura Rinforzata dal Vento"] = {
78429,
},
["Gambiere di Guscio Tagliente"] = {
78430,
},
["Elmo dello Tsunami"] = {
78432,
},
["Gambiere del Marchio Oscuro"] = {
78433,
},
["Elmo Rinforzato dal Vento"] = {
78434,
},
["Maglia di Guscio Tagliente"] = {
78435,
},
["Cuoio Selvaggio Pesante"] = {
78436,
},
["Mantello delle Bestie"] = {
78438,
},
["Mantello della Guerra"] = {
78439,
},
["Bracciali di Dragonpelle Malvagi"] = {
78444,
},
["Cintura di Dragonpelle Malvagia"] = {
78445,
},
["Bracciali di Cuoio Malvagi"] = {
78446,
},
["Guanti di Cuoio Malvagi"] = {
78447,
},
["Bracciali di Scaglianera Malvagi"] = {
78448,
},
["Guanti di Scaglianera Malvagi"] = {
78449,
},
["Bracciali di Scaglie di Drago Malvagi"] = {
78450,
},
["Spallacci di Scaglie di Drago Malvagi"] = {
78451,
},
["Guanti di Dragonpelle Malvagi"] = {
78452,
},
["Stivali di Dragonpelle Malvagi"] = {
78453,
},
["Stivali di Cuoio Malvagi"] = {
78454,
},
["Spallacci di Cuoio Malvagi"] = {
78455,
},
["Stivali di Scaglianera Malvagi"] = {
78456,
},
["Cintura di Scaglianera Malvagia"] = {
78457,
},
["Stivali di Scaglie di Drago Malvagi"] = {
78458,
},
["Guanti di Scaglie di Drago Malvagi"] = {
78459,
},
["Cinturone Fulminante"] = {
78460,
},
["Cintura dei Sospiri Malvagia"] = {
78461,
},
["Fascia di Cuoio Tempestoso"] = {
78462,
},
["Cintura a Coste di Vipera"] = {
78463,
},
["Spallacci di Dragonpelle Malvagi"] = {
78464,
},
["Armatura di Dragonpelle Malvagia"] = {
78467,
},
["Cintura di Cuoio Malvagia"] = {
78468,
},
["Elmo di Cuoio Malvagio"] = {
78469,
},
["Spallacci di Scaglianera Malvagi"] = {
78470,
},
["Gambali di Scaglianera Malvagi"] = {
78471,
},
["Cintura di Scaglie di Drago Malvagia"] = {
78473,
},
["Elmo di Scaglie di Drago Malvagio"] = {
78474,
},
["Mantello del Rasoio Tagliente"] = {
78475,
},
["Mantello di Scaglie di Drago del Crepuscolo"] = {
78476,
},
["Gambali di Dragonpelle Malvagi"] = {
78479,
},
["Elmo di Dragonpelle Malvagio"] = {
78480,
},
["Armatura di Cuoio Malvagia"] = {
78481,
},
["Gambali di Cuoio Malvagi"] = {
78482,
},
["Armatura di Scaglianera Malvagia"] = {
78483,
},
["Elmo di Scaglianera Malvagio"] = {
78484,
},
["Gambali di Scaglie di Drago Malvagi"] = {
78485,
},
["Armatura di Scaglie di Drago Malvagia"] = {
78486,
},
["Corazza Foderata della Furia della Natura"] = {
78487,
},
["Cotta dell'Assassino"] = {
78488,
},
["Corazza Foderata di Scaglie del Crepuscolo"] = {
78489,
},
["Giubba dell'Ammazzadraghi"] = {
78490,
},
["Bombe Martello di Ferro"] = {
78499,
},
["Estrazione Olio"] = {
78547,
},
["Lazo per Cavalluccio Marino"] = {
78612,
},
["Olio Pietrificante"] = {
78640,
},
["Arresta"] = {
78628,
},
["Mini Giostriere Blu"] = {
78683,
},
["Mini Giostriere Dorato"] = {
78685,
},
["Attivazione"] = {
302513,
302624,
309460,
312743,
335664,
351760,
352830,
386198,
390961,
},
["Pozione Enigmatica"] = {
78778,
},
["Granata di Salice McKittrick"] = {
78811,
},
["Vomito Proiettile"] = {
78830,
},
["Freccia Esplosiva di Enohar"] = {
78838,
},
["Evocazione: Infermiera Goblin"] = {
78922,
},
["Sacca di Pelle Corrotta"] = {
78978,
},
["Zampa di Cacciatore Furtivo Rotta"] = {
78979,
},
["Impasto di Cervello di Stridente"] = {
78980,
},
["Mescolanza Demoniaca"] = {
78981,
78983,
},
["Ricettacolo Demoniaco"] = {
78982,
78984,
},
["Spezza Torpore di Marl"] = {
78985,
},
["Pietra Runica del Vincolo Attivata"] = {
79045,
},
["Totem della Contrazione di Valoren"] = {
79127,
},
["Stivali Ali"] = {
79160,
},
["Taglia e Affetta"] = {
131585,
},
["Grazia dello Spiritista"] = {
441619,
441620,
},
["Sandbag Visual [DND]"] = {
79252,
},
["Evocazione: Casa di Lou"] = {
79262,
},
["Evocazione: Figura Ombrosa"] = {
167449,
},
["Tamburi degli Zannatorta"] = {
79402,
},
["Lancio Paracadute"] = {
374817,
},
["Risveglio Golem Mietitore"] = {
79436,
},
["Offerta Stufato delle Marche Occidentali"] = {
79450,
},
["Pancia Piena"] = {
377087,
},
["Elisir Fantasma"] = {
79468,
},
["Tonico della Scorza d'Acciaio"] = {
79469,
},
["Tonico della Mente Draconica"] = {
79470,
},
["Tonico dei Venti"] = {
79471,
},
["Tonico della Forza Titanica"] = {
79472,
},
["Elisir dei Naga"] = {
79474,
},
["Armatura Terrigena"] = {
79475,
},
["Potenza Vulcanica"] = {
79476,
},
["Elisir del Cobra"] = {
79477,
},
["Elisir della Terra Profonda"] = {
79480,
},
["Accuratezza Impossibile"] = {
79481,
},
["Controllo Akil'darah"] = {
79500,
},
["Torcia Tiki"] = {
79513,
},
["Ispezione"] = {
1245439,
1246358,
},
["Lancia"] = {
79572,
},
["Veleno Sangue Mortale"] = {
79625,
},
["Velocità Vigorosa"] = {
79632,
},
["Agilità dei Tol'vir"] = {
79633,
},
["Sangue di Golem"] = {
79634,
},
["Elisir del Maestro"] = {
79635,
},
["Cucciolo di Codafrusta: Evocazione: Cucciolo di Codafrusta"] = {
79648,
},
["Rampino d'Elementio"] = {
79688,
},
["Proclamazione del Circolo della Terra"] = {
79715,
},
["Distruzione Tecnoragno"] = {
79751,
},
["Acceca Sentinella"] = {
79781,
},
["Lucido da Scarpe"] = {
192930,
},
["Bersaglio"] = {
80101,
},
["Rametto Ardente"] = {
80108,
},
["Teschio dei Gurubashi"] = {
80114,
},
["Manichetta"] = {
430811,
},
["Acqua Nebulizzata"] = {
80199,
},
["Sacchetto di Cibo dei Raptor"] = {
80210,
},
["Corno degli Antichi"] = {
80230,
},
["Teletrasporto: Rocciafonda"] = {
80256,
},
["Pozione della Ricerca di Tesori"] = {
80263,
},
["Pozione dell'Illusione"] = {
80265,
},
["Spezza Catena"] = {
80351,
},
["Illusione"] = {
131784,
},
["Applicazione Composto"] = {
80413,
},
["Composizione di Cristalli di Giada"] = {
80462,
},
["Rituale di Shadra"] = {
80469,
},
["Elisir Prismatico"] = {
134873,
},
["Pozione Mitica di Cura"] = {
80498,
},
["Evocazione: Composizione di Cristalli di Giada"] = {
80524,
},
["Perforazione Armatura"] = {
80532,
},
["Verme Esca"] = {
80534,
1250232,
},
["Evocazione: Sfidante Gurubashi"] = {
80598,
82594,
},
["Sfiletta Persico Reale"] = {
80615,
},
["Stonefather's Boon: Stonefather's Banner - Cover"] = {
80670,
},
["Reagente della Frana"] = {
80675,
},
["Controlla Ettin"] = {
80704,
},
["Torta Fangosa delle Marche Occidentali"] = {
80760,
},
["Sfama Beccolesto Addestrato"] = {
80782,
},
["Esca dell'Occhio di Cervo"] = {
80868,
},
["Liberazione Danforth"] = {
80887,
},
["Sfilettatore di Razgar"] = {
80948,
},
["Uccidi Scorpena Dorata"] = {
80962,
},
["Feticcio di Chabal"] = {
80985,
},
["Applicazione Primo Soccorso"] = {
80987,
},
["Richiamo del Drago Fatato"] = {
80989,
},
["Richiamo del Gigante di Montagna"] = {
80995,
},
["Vello di Ferro"] = {
426512,
},
["Efflorescenza"] = {
220184,
},
["Attrezzatura da Campo della Compagnia Bravo"] = {
82580,
82587,
},
["Cuore di Ghiaccio"] = {
288424,
},
["I Nostri Nemici Mortali: Evocazione: Occhio di Falco"] = {
81490,
},
["Apertura del Recinto"] = {
81515,
},
["Lancio Osso"] = {
279786,
},
["Apertura Protezione di Ilgalar"] = {
81776,
},
["Evocazione: Ippogrifo"] = {
311750,
},
["Update Interactions"] = {
81882,
107829,
161006,
},
["Mirino a Raggi X Gnomesco"] = {
81932,
},
["Mirino Professionale R19"] = {
81933,
},
["Kit Rimozione Sistema di Sicurezza"] = {
81934,
},
["Distruttore di Mondi Personale"] = {
81937,
},
["Chiama Stalvan"] = {
82029,
},
["Totem del Fuoco di Minadoro"] = {
82044,
},
["Ampolla di Harris"] = {
82058,
},
["Mascotte Meccanica Disarmata"] = {
82173,
},
["Nuvola di Incenso Mitigante"] = {
82194,
},
["Giovane Ingegnere Rampante"] = {
82204,
},
["Dardi Esplosivi"] = {
82207,
},
["Cambio Aggiornamento Fase"] = {
82238,
},
["Colpisci Cristallo Echeggiante"] = {
82260,
},
["Evocazione: Emerine"] = {
82269,
},
["Felicità"] = {
291561,
},
["Evocazione: Barca"] = {
258829,
},
["Feticcio di Maywiki"] = {
82540,
},
["Strappacarne"] = {
82563,
},
["Minidrago d'Elementio"] = {
82645,
},
["Teletrasporto con Errore"] = {
82674,
},
["Ascia della Separazione della Terra"] = {
82747,
},
["Scaltro Travestimento da Pianta"] = {
82788,
},
["Potente Feromone di Murloc"] = {
82799,
},
["Parafulmine"] = {
443471,
443498,
},
["Granata"] = {
83108,
},
["Posizionamento Bidone"] = {
83176,
},
["Soffio di Vapore"] = {
452882,
},
["Liberazione Schiavo"] = {
83522,
},
["Evocazione: Draconica"] = {
83660,
},
["Cassa dei Trogg"] = {
83699,
},
["Riempi una Borsa di Crescita Miracolosa dei Verlok"] = {
83792,
},
["Piazzamento Carne di Basilisco"] = {
83851,
},
["Distruzione Porta"] = {
83883,
},
["Rilascia Pollo Ruspante Mutante"] = {
83902,
},
["Fiamme Danzanti"] = {
246654,
},
["Rilascio Gargoyle d'Ebano"] = {
84009,
},
["Chiamata alle Armi"] = {
356684,
364858,
},
["Evocazione: Totem Esaurito"] = {
84169,
},
["Mazzo della Sorte"] = {
84193,
},
["Glifo - Deviazione"] = {
84212,
},
["Ingegno Gnomesco"] = {
84213,
194543,
},
["Artiglio Strisciante"] = {
84263,
},
["Carica Esplosiva di Nitronite Volatile"] = {
84340,
},
["Depredatore di Bottino Automatico"] = {
84342,
225762,
},
["Raggio Relazionale"] = {
84343,
},
["Fiamme Crepitanti"] = {
219832,
},
["Turibolo Sacro"] = {
84375,
},
["Benedizione di Uther"] = {
85752,
},
["Assassino Cartonizzato"] = {
84425,
},
["Lenza Rinforzata al Calorbianco"] = {
95244,
},
["Creazione Lancia delle Stelle"] = {
84446,
},
["Ciottolo"] = {
84492,
243631,
},
["Barile di Birra Esplosiva"] = {
84514,
},
["Fanatismo"] = {
278615,
},
["Raptor Fossilizzato"] = {
84751,
},
["Cucciolo di Raptor Fossilizzato"] = {
84752,
},
["Maestria nello Scudo"] = {
184927,
},
["Manufatti degli Shu'halo"] = {
84925,
},
["Seme di Rayne"] = {
84964,
},
["Chiamata della Vittoria"] = {
84966,
92224,
99713,
99740,
102434,
105133,
126679,
},
["Chiamata della Dominazione"] = {
84968,
92225,
99712,
99741,
102437,
105134,
126683,
},
["Chiamata della Conquista"] = {
84969,
92226,
99711,
99739,
102441,
105132,
126690,
},
["Eruzione della Conquista"] = {
85011,
92221,
99718,
99749,
102440,
105136,
126708,
182060,
190028,
},
["Impeto della Dominazione"] = {
85024,
92219,
99720,
99743,
102436,
105138,
126706,
182058,
190030,
},
["Impeto della Vittoria"] = {
85034,
92217,
99722,
99747,
102433,
105140,
126702,
182063,
190029,
},
["Travestimento da Cultista della Morte"] = {
85141,
},
["Preleva Campione di Liquido"] = {
85144,
},
["Conficca Lama"] = {
85252,
},
["Prova della Cripta"] = {
85308,
},
["Evocazione: Portale"] = {
389588,
},
["Sorpresa del Pacco Dono di Landro"] = {
85325,
},
["Distruzione Cadavere di Thresh'jin"] = {
85327,
},
["Respiro del Pesce Palla"] = {
91722,
},
["Posizionamento Seme di Rubino"] = {
85389,
},
["Bengala di Alascura"] = {
85431,
},
["Fumogeno d'Artiglieria"] = {
85478,
85481,
},
["Evocazione: Crescita Asfissiante"] = {
85551,
},
["Venti Gelidi"] = {
327364,
},
["Evocazione: Pozzo di Luce d'Argento"] = {
85590,
},
["Pietra del Ritorno di Gidwin"] = {
85609,
},
["Tarocco dell'Alchimia"] = {
85621,
85857,
85858,
85859,
85860,
},
["Polpetta Speciale di Yance"] = {
85624,
},
["Vista dello Zaffiro"] = {
85697,
},
["Segnalatore d'Attacco"] = {
85720,
243345,
243350,
243351,
243352,
243353,
},
["Evocazione: Heth'Jatar"] = {
85784,
},
["Anima Infranta"] = {
218886,
},
["Mazzo del Vulcano"] = {
86043,
},
["Brezza Leggera"] = {
184907,
},
["Mazzo dell'Uragano"] = {
86217,
},
["Mazzo del Terremoto"] = {
86229,
},
["Mazzo dello Tsunami"] = {
86241,
},
["Attivazione Segnalatore"] = {
86264,
},
["Decostruzione"] = {
86416,
},
["Botto del Caprone"] = {
86425,
},
["Tempesta di Vento"] = {
433256,
433263,
433264,
433265,
},
["Ascia d'Elementio"] = {
86466,
},
["Acqua della Vita"] = {
86499,
},
["Melma di Origami"] = {
86644,
89211,
},
["Roccia di Origami"] = {
86645,
89201,
},
["Scarabeo di Origami"] = {
86646,
89188,
},
["Leggi Proclamazione del Re"] = {
86767,
},
["Energia Selvaggia"] = {
1225834,
},
["Accensione"] = {
432442,
433362,
},
["Arresta Cultista"] = {
86839,
87355,
},
["Iscrizione del Quarzo Infrangibile"] = {
86847,
},
["Iscrizione Superiore del Quarzo Infrangibile"] = {
86854,
},
["Controllo del Portale del Fuoco"] = {
86873,
},
["Iscrizione della Magnetite Energizzata"] = {
86898,
},
["Iscrizione Superiore della Magnetite Energizzata"] = {
86899,
},
["Iscrizione della Pietra Scheggiata"] = {
86900,
},
["Iscrizione Superiore della Pietra Scheggiata"] = {
86901,
},
["Iscrizione del Cristallo Infranto"] = {
86909,
},
["Iscrizione Superiore del Cristallo Infranto"] = {
86907,
},
["Diario"] = {
86939,
},
["Rituale dei Portali"] = {
86986,
87149,
},
["Evocazione: Proiettore Olografico"] = {
87020,
},
["Treruote Goblin"] = {
87090,
},
["Treruote Turbo Goblin"] = {
87091,
},
["Leggi Proclamazione del Capoguerra"] = {
87140,
},
["Doma Incendio"] = {
87250,
161761,
},
["Hai Secchio d'Acqua"] = {
87268,
},
["Marchiato per il Recupero"] = {
87293,
87296,
},
["Corno di Ramkahen"] = {
87298,
},
["Piccolo Alamorte"] = {
87344,
},
["Disturbatore dei Controlli Robotici"] = {
87368,
},
["Estrema Unzione"] = {
304129,
},
["Creazione Strumento di Attivazione dei Titani"] = {
87585,
},
["Attivazione Guardiano"] = {
87623,
},
["Biscotti della Fortuna"] = {
88019,
},
["Tripudio di Drago Arrosto"] = {
87643,
88011,
},
["Brodetto Imperiale di Pesce"] = {
87644,
88036,
},
["Esca Piumata"] = {
87646,
88017,
},
["Cioccolata Calda"] = {
87648,
88045,
},
["Soddisfatto"] = {
87649,
},
["Totem della Tempesta"] = {
304673,
},
["Mangia Uovo"] = {
87863,
},
["Vento Impetuoso"] = {
235019,
288391,
},
["Festa Barbecue dei Goblin"] = {
87915,
},
["Spara CAPA"] = {
87996,
},
["Scorfano Impanato"] = {
88003,
},
["Fegatelli di Basilisco"] = {
88004,
},
["Crocolisco alla Birra"] = {
88005,
},
["Tonico per Nuoto di Schioccargento"] = {
88026,
},
["Trota Fario alla Piastra"] = {
88012,
},
["Biscotti al Cioccolato"] = {
88013,
},
["Crocolisco Gratinato"] = {
88014,
},
["Carpaccio di Pescesalvia"] = {
88016,
},
["Frittura di Pesce"] = {
88018,
},
["Drago alla Griglia"] = {
88020,
},
["Brodetto ai Frutti di Mare"] = {
88021,
},
["Liquore delle Alture"] = {
88022,
},
["Filetto di Pescegatto Vulcanico"] = {
88024,
},
["Minestrone Vulcanico"] = {
88025,
},
["Fritturina di Pescatrice"] = {
88028,
},
["Pescatrice in Umido"] = {
88030,
},
["Pescefango ai Funghi"] = {
88031,
},
["Bavosa in Salamoia"] = {
88033,
},
["Tagliata di Ventrenero"] = {
88034,
},
["Occhio Sotto Sale"] = {
88035,
},
["Granchio Marinato"] = {
88037,
},
["Testa di Pescesalvia ai Ferri"] = {
88039,
},
["Spiedino di Anguilla"] = {
88042,
},
["Tè Freddo all'Isolana"] = {
88044,
},
["Tartaruga Salmistrata"] = {
88046,
},
["Gumbo Crestabianca"] = {
88047,
},
["Pulizia"] = {
303509,
355046,
},
["Utilizzo Uniforme Restaurata"] = {
88236,
},
["Richiamo del Vento"] = {
278385,
},
["Prendi Miele"] = {
88254,
},
["Creazione Tripetricina Crepuscolare"] = {
88259,
},
["Sacco Incantato per Imp"] = {
88354,
},
["Draco di Pietra Vulcanica"] = {
88331,
},
["Draco del Vento dell'Est"] = {
88335,
},
["Teletrasporto: Tol Barad"] = {
89597,
89598,
},
["Riempi Bottiglia da Fornace"] = {
88418,
},
["Raccoglitore Magnetico di Rottami"] = {
88434,
},
["Nel Vuoto"] = {
88438,
},
["Brandello"] = {
240064,
},
["Posizionamento Esca"] = {
88449,
123799,
},
["Criocannone Gel Ato"] = {
88452,
},
["Freezing the Pipes: I-Scream Cryocannon Backpack"] = {
88454,
},
["Tripetricina Consacrata"] = {
88547,
},
["Apertura Cassa della Carovana"] = {
88553,
},
["Brucia Fieno"] = {
88646,
},
["Dissoluzione Barriera"] = {
88697,
},
["Mimetizzerba"] = {
88728,
},
["Draco di Pietra Fosforescente"] = {
88718,
},
["Draco del Vento dell'Ovest"] = {
88741,
},
["Draco del Vento del Nord"] = {
88742,
},
["Draco del Vento del Sud"] = {
88744,
},
["Draco di Pietra Vetrosa"] = {
88746,
},
["Fungo Selvaggio"] = {
361724,
},
["Dromedario Cavalcabile Bruno"] = {
88748,
},
["Dromedario Cavalcabile Beige"] = {
88749,
},
["Dromedario Cavalcabile Grigio"] = {
88750,
},
["In Catene"] = {
255898,
},
["Camuffamento del Baluardo"] = {
88796,
},
["Assassinio"] = {
429378,
436464,
},
["Estrazione Veleno"] = {
88882,
},
["Uncini del Cacciatore di Dragoni"] = {
88914,
},
["Abolitore Elementale"] = {
88928,
},
["Reame degli Spiriti"] = {
188023,
},
["Luce Purificante"] = {
88983,
},
["Fenice Oscura"] = {
88990,
},
["Fiamma della Madre"] = {
89008,
},
["Cucciolo di Fenice Oscura"] = {
89039,
},
["Lacrima di Alexstrasza"] = {
89040,
},
["Riflettore di Tol Barad"] = {
89054,
},
["Pozione di Cura di Baradin"] = {
89078,
},
["Pozione di Mana di Baradin"] = {
89083,
},
["Vulcano"] = {
89088,
},
["Badile"] = {
89089,
},
["Scheda 7 della Banca di Gilda"] = {
89145,
},
["Scheda 8 della Banca di Gilda"] = {
89146,
},
["Benda di Granvizio"] = {
89151,
},
["Terremoto Vigoroso"] = {
89181,
},
["Travestimento da Roccianera"] = {
89261,
},
["Sazio"] = {
1239149,
},
["Mostra Targhetta"] = {
89297,
},
["Globo delle Stelle"] = {
89314,
},
["Ripara Vello"] = {
89375,
},
["Versa Acqua del Pozzo Lunare"] = {
89406,
},
["Martello!"] = {
89431,
},
["Pungiglione di Scorpide Affilato"] = {
89447,
},
["Gabbiano di Porto Ruggine"] = {
89472,
},
["Corno degli Invocatori"] = {
89477,
},
["Stendardo da Battaglia di Gilda"] = {
89479,
90626,
90628,
90631,
90632,
90633,
},
["Impaladraghi a Spalla"] = {
89557,
},
["Mazza Ferrata Punitiva dei Roccianera"] = {
89562,
},
["Benda di Tol Barad"] = {
89595,
},
["Evocazione: Arcobaleno"] = {
89622,
132610,
},
["Bomba Paparino"] = {
89637,
},
["Cucciolo di Armadillo"] = {
89670,
},
["Candela Accesa"] = {
1280853,
1281709,
},
["Sega per Worg"] = {
89776,
},
["Brucia Libro del Crepuscolo"] = {
89777,
},
["Frammento di Meteora"] = {
245729,
265353,
},
["Razzo Gigante"] = {
89809,
},
["Bacchetta di Helcular"] = {
89821,
},
["Afferra Aerostato di Petrolio"] = {
89822,
},
["Lubrificazione Segatronchi"] = {
89828,
},
["Distintivo d'Encomio dei Custodi di Baradin"] = {
89835,
},
["Encomio dell'Avanguardia di Malogrido"] = {
89836,
},
["Soffio di Cenarius"] = {
89914,
},
["Indomabile"] = {
108007,
109785,
109786,
},
["Richiamo dello Stormo Rosso"] = {
90079,
},
["Cattura Fuoco Fatuo"] = {
90114,
90156,
},
["Attivazione Sudario"] = {
90139,
},
["Rigoglio"] = {
176160,
},
["Send Event 27246"] = {
90283,
},
["Liberazione Guardia del Fuoco"] = {
90292,
},
["Distruzione Arma"] = {
90332,
},
["Avvelena Scorte di Grano"] = {
90417,
},
["Maree Eruttanti"] = {
278713,
},
["Gnomo Meccanico"] = {
90523,
},
["Re Dorato"] = {
90621,
},
["Volpina"] = {
90637,
},
["Benedizione di Albavespro"] = {
90679,
},
["Stendardo da Battaglia dei Custodi di Baradin"] = {
90687,
},
["Stendardo da Battaglia dell'Avanguardia di Malogrido"] = {
90688,
},
["Mente Svelta"] = {
90842,
},
["Item - Proc Spell Power"] = {
90848,
90897,
90990,
90993,
91048,
},
["Item - Stacking Spell Power"] = {
90855,
},
["Richiamo della Banshee"] = {
90976,
},
["Item - Proc Haste Rating"] = {
90886,
91142,
91822,
92044,
92125,
92343,
92350,
},
["Clessidra delle Streghe"] = {
90888,
},
["Furia del Terrigeno"] = {
90889,
},
["Item - Proc Crit Rating"] = {
90892,
92054,
92127,
92353,
144202,
},
["Bacio della Morte"] = {
336133,
},
["Tentacoli dell'Oscurità"] = {
90899,
},
["Item - Proc Stacking Spell Power"] = {
90943,
91031,
92326,
},
["Venti Contrari"] = {
90986,
},
["Arrivo dei Naaru"] = {
91752,
},
["Crescendo di Sofferenza"] = {
91003,
},
["Melodia della Sofferenza"] = {
90998,
},
["Item - Proc Spell Power On Dmg"] = {
91011,
92319,
},
["Forza d'Animo"] = {
91019,
309525,
},
["Item - Proc Mastery"] = {
91025,
92322,
177085,
177098,
},
["Giudizio del Cuore"] = {
91041,
92328,
},
["Evocazione: Mau'ari"] = {
91073,
},
["Item - Proc Wandering DoT"] = {
91080,
},
["Piazzamento Bomba Tascabile dei Goblin"] = {
91085,
},
["Leviatano"] = {
91135,
179830,
},
["Saggezza del Leviatano"] = {
91136,
},
["Item - Proc Versatility On Crit"] = {
91137,
},
["Lacrime di Purificazione"] = {
91140,
},
["Canto della Pioggia"] = {
91144,
},
["Item - Proc Versatility"] = {
91148,
91150,
91186,
92333,
146316,
},
["Apertura d'Animo"] = {
91155,
},
["Item - Proc Intellect"] = {
91193,
126268,
138896,
146183,
},
["Benedizione del Dio Antico"] = {
91754,
},
["Figlia del Locandiere"] = {
94719,
},
["Anima Ardente"] = {
337547,
},
["Distintivo del Valore di Ramkahen"] = {
91290,
},
["Guscio d'Uovo"] = {
91296,
91308,
},
["Item - Proc Stacking Versatility"] = {
91321,
92330,
},
["Punto Cieco"] = {
91322,
92331,
},
["Carico Pesante"] = {
91336,
},
["Item - Proc Stacking Strength"] = {
91339,
91811,
138758,
},
["Benedizione del Cacciatore delle Maree"] = {
91340,
},
["Piccolo Ragno Roccioso"] = {
91343,
},
["Alla Battaglia!"] = {
91344,
},
["Favore"] = {
91345,
},
["Polarizzazione"] = {
91351,
91352,
},
["Item - Proc Haste On Crit"] = {
91353,
92056,
},
["Item - Proc Strength"] = {
91361,
91817,
92346,
126583,
138701,
138871,
146247,
146251,
148901,
},
["Fierezza"] = {
91365,
},
["Item - Proc Strength On Crit"] = {
91366,
91369,
},
["Abilità di Battaglia"] = {
91374,
91376,
},
["Offri Acqua"] = {
91400,
},
["Sovraccarico Totem"] = {
91647,
},
["Fontana della Conoscenza"] = {
91743,
},
["Campana del Vento"] = {
91749,
},
["Sussurro"] = {
91756,
},
["Trasformazione Naga"] = {
91760,
},
["Forma di Fuoco Fatuo"] = {
91771,
},
["Brivido della Vittoria"] = {
91828,
},
["Item - Proc Stacking Activator (5)"] = {
91833,
},
["Furia Forgiata"] = {
91836,
},
["Bengala di Segnalazione Ping"] = {
91957,
},
["Piazzamento Bomba"] = {
91976,
},
["Cancel Trap Aura"] = {
92028,
},
["Potenza del Focus"] = {
92045,
},
["Chiave Finale"] = {
92093,
},
["Item - Proc Agility"] = {
92070,
126552,
138700,
146309,
146311,
148895,
148904,
226990,
},
["Sveltezza"] = {
92071,
},
["Grazia"] = {
92090,
},
["Item - Proc Stacking Agility"] = {
92086,
92105,
138757,
},
["Grazia dell'Araldo"] = {
92088,
},
["Item - Proc Agility On Crit"] = {
92095,
92097,
},
["Velocità di Pensiero"] = {
92098,
92099,
},
["Oggetto - Proc Potenza d'Attacco Aumentato"] = {
92114,
},
["Enigma"] = {
92123,
},
["Fendente Bruciante"] = {
1249338,
},
["Sciame di Scarabei"] = {
92146,
},
["Insetto da Guerra Qiraji Ultramarino"] = {
92155,
},
["Preparazione Mentale"] = {
92162,
},
["Item - Proc Mastery Rating"] = {
92164,
95878,
144204,
},
["Guscio Rinforzato"] = {
129787,
},
["Grande Fermezza"] = {
92172,
},
["Adattamento Carcinizzato"] = {
92175,
},
["Placcatura Vantaggiosa"] = {
92185,
},
["Item - Proc Armor"] = {
92180,
126237,
126534,
},
["Fantastica Fermezza"] = {
92186,
92187,
1256126,
},
["Maestro di Spade"] = {
92199,
92200,
},
["Duellante"] = {
92207,
},
["Item - Proc Dodge"] = {
92209,
},
["Ricordo d'Invincibilità"] = {
92213,
92357,
},
["Immagine d'Immortalità"] = {
92222,
},
["Creazione Aberrazione"] = {
224813,
},
["Destriero Spettrale"] = {
92231,
},
["Item - Proc Dodge Below 35%"] = {
92234,
},
["Item - Proc Mastery Below 35%"] = {
92236,
92356,
},
["Nastro Esplosivo"] = {
92245,
},
["Item - Collecting Mana"] = {
92272,
},
["Kill Credit"] = {
156630,
228175,
314808,
331854,
345728,
369381,
369383,
372732,
},
["Pony Gonfiabile d'Emergenza"] = {
92317,
},
["Evocazione: Coscritto Caduto"] = {
92336,
},
["Evocazione: Grunt Caduto"] = {
92337,
},
["Paggio di Gilda"] = {
92395,
92396,
},
["Alfiere di Gilda"] = {
92397,
92398,
},
["Calderone da Battaglia"] = {
92643,
92649,
},
["Gran Calderone da Battaglia"] = {
92688,
92712,
},
["Tonico da Battaglia"] = {
92679,
},
["Piazzamento Bomba di Ricket"] = {
92786,
},
["Copricapo Elegante di Burgy Cuornero"] = {
93095,
},
["Abbraccio della Luce"] = {
95216,
},
["Mulinamento"] = {
93225,
},
["Soffio Morente"] = {
93229,
},
["Corno del Traditore"] = {
93248,
},
["Draco di Arenaria"] = {
93326,
},
["Fiala delle Sabbie"] = {
93328,
},
["Campione dei Ramkahen"] = {
93337,
},
["Campione del Circolo della Terra"] = {
93339,
},
["Campione dei Guardiani di Hyjal"] = {
93341,
},
["Campione di Therazane"] = {
93347,
},
["Campione del Clan Granmartello"] = {
93368,
},
["Disattivazione Tesseratto"] = {
93392,
},
["Aggiorna Aure Zona"] = {
93425,
},
["Ritorno da Haleh"] = {
93445,
},
["Piccolo XT di Landro"] = {
93624,
},
["Sospensione della Condanna"] = {
96988,
97145,
},
["Sabbie del Tempo"] = {
225124,
246822,
246874,
},
["Draco Chiazzato"] = {
93623,
},
["Triste Fuoco da Campo"] = {
93636,
},
["Annientatore Kor'kron"] = {
93644,
},
["Ser Vermino"] = {
93739,
},
["Complimenti di Lunk"] = {
93749,
},
["Recinto per Pigmei di Sullah"] = {
93753,
},
["Esca per Iene"] = {
93770,
},
["Equalizzazione Punto di Vista"] = {
93773,
},
["Cuscino"] = {
93791,
},
["Campione di Roccavento"] = {
93795,
},
["Campione di Forgiardente"] = {
93805,
},
["Campione di Darnassus"] = {
93806,
},
["Generatore d'Arcobaleno"] = {
203534,
},
["Campione di Exodar"] = {
93811,
},
["Piccola Fiammola"] = {
93813,
},
["Bollicino"] = {
93815,
},
["Campione di Gilneas"] = {
93816,
},
["Scooter la Lumaca"] = {
93817,
},
["Lizzy"] = {
93818,
},
["Campione di Gnomeregan"] = {
93821,
},
["Girasole Canterino"] = {
93823,
},
["Campione di Orgrimmar"] = {
93825,
},
["Campione dei Lanciascura"] = {
93827,
},
["Campione di Lunargenta"] = {
93828,
},
["Campione degli Acqualorda"] = {
93830,
},
["Lanterna Incantata"] = {
93836,
93841,
},
["Lampada Magica"] = {
93837,
93843,
},
["Geode d'Elementio"] = {
93838,
},
["Dummy Self"] = {
294870,
},
["Api!"] = {
441135,
},
["Morty"] = {
94070,
},
["Campione del Clan Fauci di Drago"] = {
94158,
},
["Tonico dell'Acqua Fluente"] = {
94160,
},
["Incatena Dromedario"] = {
94428,
},
["Campione di Sepulcra"] = {
94462,
},
["Campione di Picco del Tuono"] = {
94463,
},
["Condensatore Elettrostatico"] = {
94559,
},
["Danza delle Spade"] = {
94690,
},
["Tagliagola d'Elementio"] = {
94718,
},
["Frangicranio d'Elementio Forgiato"] = {
94732,
},
["Fiasca del Signore del Fuoco"] = {
94826,
},
["Travestimento da Uovo"] = {
95035,
},
["Oltresguardo"] = {
95061,
},
["Evocazione: Draghetto di Rhea"] = {
95185,
},
["Riduttore di Chiavetorta"] = {
95227,
},
["+3 Competenza in Estrazione"] = {
95521,
},
["Danni di Paura Aumentati"] = {
95677,
},
["Notte Insondabile"] = {
95678,
127890,
},
["Topazio Ardente Caparbio"] = {
95754,
},
["Topazio Ardente Lucente"] = {
95755,
},
["Topazio Ardente Risplendente"] = {
95756,
},
["Cucciolo di Lunagufo"] = {
95786,
95909,
247429,
},
["Piccolo Ragnaros"] = {
95787,
},
["Elimina Caramella"] = {
95853,
},
["Apertura Cassa Sommersa dell'Orda"] = {
95864,
},
["Fulmine in Bottiglia"] = {
95870,
},
["Magnete Meteorico"] = {
95871,
},
["Fiamme Imperiture"] = {
95872,
},
["Parole di Fuoco"] = {
95874,
235007,
},
["Cuorescintilla"] = {
95875,
},
["Melodia di La-La"] = {
95877,
},
["Stomaco del Divoratore"] = {
95879,
},
["Orologio dell'Emissario"] = {
95880,
},
["Dono di Omarion"] = {
95881,
},
["Mandibola del Signore delle Profondità"] = {
95882,
},
["Cancel See Invis"] = {
99648,
},
["Sostanza Ignifuga"] = {
95964,
96022,
},
["Nutrimento Cucciolo di Fiera Glaciale"] = {
95968,
95994,
},
["Evocazione: Cucciolo di Fiera Glaciale"] = {
95971,
},
["+12 Competenza in Pesca"] = {
96043,
},
["Assembla Giocattolo"] = {
96048,
},
["Gioca"] = {
96059,
},
["Aspirazione Petrolio"] = {
96107,
},
["Schiera Congegno Salvavita"] = {
96125,
},
["Carpaccio di Pesce Grugnitore"] = {
96133,
},
["Portata di Radici Avvolgenti"] = {
96148,
},
["Guscio d'Uovo Corrotto"] = {
96173,
},
["Smeraldo Onirico Vivido"] = {
96226,
},
["Iscrizione Superiore dell'Intelletto Malvagio"] = {
96249,
},
["Iscrizione Superiore della Forza Malvagia"] = {
96250,
},
["Iscrizione Superiore dell'Agilità Malvagia"] = {
96251,
},
["Diamante Spirito Tenebroso Agile"] = {
96255,
},
["Diamante Spirito Tenebroso Riverberante"] = {
96256,
},
["Diamante Spirito Tenebroso Ardente"] = {
96257,
},
["+1 Pesca"] = {
96285,
},
["Lenza Rinforzata"] = {
96286,
},
["Medaglione Infestato di Kalytha"] = {
96312,
},
["Pietra del Ritorno dell'Eroe"] = {
96333,
},
["Pietra del Ritorno del Veterano"] = {
96334,
},
["Evocazione: Firebeak Enabler"] = {
96352,
},
["Redini Ignifughe"] = {
96354,
},
["Raptor Razzashi Corazzato"] = {
96491,
},
["Pantera Zuliana"] = {
96499,
},
["Dragofalco Amani"] = {
96503,
},
["Cucciolo di Pantera"] = {
96571,
},
["Evocazione: Turbine"] = {
199307,
},
["Mondo degli Spiriti"] = {
155161,
},
["Fuocobrado"] = {
288755,
398872,
432445,
433356,
},
["Lancio Veleno"] = {
196039,
298209,
},
["Mini Lich di Landro"] = {
96817,
},
["Cucciolo di Fiera della Notte"] = {
96819,
},
["Utilizzo Aquilone"] = {
96864,
97584,
},
["Fuoco Concentrato"] = {
278531,
},
["Peso della Piuma"] = {
96879,
97117,
},
["Equilibrio Vitale"] = {
96880,
},
["Condensatore Variabile a Luce Pulsata"] = {
96887,
97119,
},
["Smania"] = {
96910,
97126,
},
["Carapace di Tooga"] = {
96919,
},
["Apparato di Khaz'goroth"] = {
96924,
},
["Benedizione di Khaz'goroth"] = {
96934,
97127,
},
["Telaio del Fato"] = {
96947,
97130,
},
["Focalizzatore Negromantico"] = {
96963,
97132,
},
["Occhio del Potere Splendente"] = {
96967,
97137,
},
["Ristabilizzatore della Matrice"] = {
96976,
97138,
},
["Vaso dell'Accelerazione"] = {
96981,
97143,
},
["Marchio del Signore del Fuoco"] = {
97007,
97146,
},
["Quintessenza Ardente"] = {
97008,
97176,
},
["Antico Seme Pietrificato"] = {
97009,
97177,
},
["Essenza della Fiamma Eterna"] = {
97010,
97179,
},
["Bastone del Guardiano"] = {
97012,
},
["Mangia Cono di Freddo"] = {
97020,
97602,
},
["Maschera da Elfa del Sangue"] = {
97026,
},
["Maschera da Elfo del Sangue"] = {
97030,
},
["Maschera da Draenei Femmina"] = {
97033,
},
["Maschera da Draenei Maschio"] = {
97034,
},
["Maschera da Nana"] = {
97035,
},
["Maschera da Nano"] = {
97054,
},
["Maschera da Gnoma"] = {
97055,
},
["Maschera da Gnomo"] = {
97056,
},
["Maschera da Goblin Femmina"] = {
97057,
},
["Maschera da Goblin Maschio"] = {
97058,
},
["Maschera da Umana"] = {
97059,
},
["Maschera da Umano"] = {
97061,
},
["Maschera da Elfa della Notte"] = {
97062,
},
["Maschera da Elfo della Notte"] = {
97063,
},
["Temperamento"] = {
410530,
},
["Maschera da Orchessa"] = {
97096,
},
["Maschera da Orco"] = {
97097,
},
["Maschera da Tauren Femmina"] = {
97107,
},
["Maschera da Tauren Maschio"] = {
97108,
},
["Maschera da Troll Femmina"] = {
97109,
},
["Maschera da Troll Maschio"] = {
97111,
},
["Maschera da Non Morta"] = {
97112,
},
["Maschera da Non Morto"] = {
97113,
},
["Maschera da Worgen Femmina"] = {
97115,
},
["Maschera da Worgen Maschio"] = {
97116,
},
["Maschera da Murloc Femmina"] = {
97150,
},
["Maschera da Murloc Maschio"] = {
97159,
},
["Maschera da Naga Femmina"] = {
97162,
},
["Maschera da Naga Maschio"] = {
97163,
},
["Maschera da Ogre Femmina"] = {
97165,
},
["Maschera da Ogre Maschio"] = {
97166,
},
["Maschera da Vrykul Femmina"] = {
97167,
},
["Maschera da Vrykul Maschio"] = {
97169,
},
["Penna della Regina Alata"] = {
97241,
97324,
},
["Campione di Gilda"] = {
97340,
97341,
},
["HMC - Test Spell"] = {
97343,
},
["Ippogrifo Guardiafuoco"] = {
97359,
},
["Steccato del Gruppo da Guerra"] = {
97394,
},
["Falco di Fuoco Purosangue"] = {
97493,
},
["Falco del Vilfuoco"] = {
97501,
},
["Benedizione di Aessina"] = {
97517,
},
["Pirite"] = {
97555,
},
["Falco di Fuoco Corrotto"] = {
97560,
},
["Raptor Selvaggio"] = {
97581,
},
["Cucciolo di Fiera Glaciale"] = {
97638,
},
["Balsamo Incantato"] = {
97670,
},
["Occhio Eterno"] = {
97708,
},
["Cucciolo di Codafrusta"] = {
97779,
},
["Spararazzi"] = {
230007,
230342,
268951,
},
["[DND] Ring Master"] = {
97866,
},
["Gambetta"] = {
98079,
},
["Lancio Ratto"] = {
98181,
},
["Orso da Battaglia Amani"] = {
98204,
},
["Has Rat"] = {
98208,
},
["Frenesia del Sangue"] = {
268605,
},
["Pillola Amara"] = {
98261,
},
["Fame Bruciante"] = {
364454,
},
["[DND] Has Direhammer's Boots"] = {
98356,
},
["Testa Mozzata di Pinnazzurra"] = {
98414,
},
["Corno per Libagioni dei Vrykul"] = {
98444,
},
["Intrappolato nell'Ambra"] = {
98445,
},
["Tamburo di Guerra Infestato"] = {
98447,
},
["Termometro di Tholo"] = {
98511,
},
["Cucciolo di Pterrordattilo"] = {
98571,
},
["Statuetta Vudù"] = {
98587,
},
["Raccolta Essenza di Alafatua"] = {
98592,
},
["Ferrospiedo"] = {
98628,
},
["Uovo di Falco di Fuoco"] = {
98638,
},
["Scatola Cinguettante"] = {
98681,
},
["Cavalluccio Marino Sottomesso"] = {
98718,
},
["Guardiano Alato"] = {
98727,
},
["Cucciolo Guardiano"] = {
98736,
},
["Galleggiante di Vetro"] = {
98849,
},
["Vera del Punitore"] = {
98921,
},
["Tormento Fiammeggiante"] = {
389144,
},
["Evocazione: Palloncino Verde"] = {
99104,
},
["Melodia Oscura"] = {
334080,
},
["Fiamma Cauterizzante"] = {
405068,
405098,
},
["Evocazione: Palloncino Giallo"] = {
99159,
},
["Druido delle Fiamme"] = {
99245,
99246,
},
["Macigno Fuso"] = {
402380,
402436,
402442,
402449,
},
["Nutrimento Baco da Seta"] = {
99294,
},
["Offri Costolette"] = {
99307,
},
["Cuoci Costolette"] = {
99309,
},
["Esca di Cagnotto"] = {
99315,
},
["Sfiletta Pescegatto Gigante"] = {
99334,
},
["Rigenerazione Crepuscolare"] = {
339547,
},
["Mostra Giovane Boccaferro"] = {
99429,
},
["Nutrimento Stramby"] = {
99431,
},
["Intensità Bruciante"] = {
215813,
},
["Esca di Grimnur"] = {
99435,
},
["Sfilettamento Pesce"] = {
99438,
},
["Guanti della Furia"] = {
99439,
},
["Guardamani Foderati d'Elementio Eterno"] = {
99440,
},
["Guanti Lunghi della Fiamma Sacra"] = {
99441,
},
["Guanti di Dragonfuoco"] = {
99443,
},
["Guanti della Fiamma Inclemente"] = {
99445,
},
["Guanti Maligni"] = {
99446,
},
["Guanti Celestiali della Luna"] = {
99447,
},
["Paramani della Realtà Alterata"] = {
99448,
},
["Guardamani Infernali di Don Tayo"] = {
99449,
},
["Stivali da Guerra dei Potenti"] = {
99452,
},
["Stivali Riflettenti"] = {
99453,
},
["Stivali d'Elementio Plasmabraci"] = {
99454,
},
["Calzari di Scaglie Terrigeni"] = {
99455,
},
["Calzari del Fuoco Estinto"] = {
99456,
},
["Stivali d'Artigianato"] = {
99457,
},
["Calzari Eterei"] = {
99458,
},
["Stivali del Sogno Infinito"] = {
99459,
},
["Stivali della Fiamma Nera"] = {
99460,
},
["Creazione Esca-matic Gnomesca"] = {
99474,
},
["Offri Razione"] = {
99479,
},
["Apertura Pigna di Mulgore"] = {
99500,
},
["Lancio Rana"] = {
99508,
},
["Simula Presenza Alleanza"] = {
99511,
},
["Prole Cenariana"] = {
99578,
},
["Spararatti di Spezzaselce"] = {
99623,
100587,
},
["Apricervelli"] = {
99652,
},
["Lama Incantata d'Elementio Capolavoro"] = {
99653,
},
["Martello d'Elementio Forgiato nella Luce"] = {
99654,
},
["Scotennatore Affilato d'Elementio"] = {
99655,
},
["Lama Incantata di Pirio"] = {
99656,
},
["Spada Guardiana Indistruttibile"] = {
99657,
},
["Lama Mortale d'Elementio Capolavoro"] = {
99658,
},
["Sedia Fungo"] = {
99659,
},
["Falce del Cacciatore di Streghe"] = {
99660,
},
["Cucciolo d'Orso di Hyjal"] = {
99663,
},
["Pianta Sferzante Cremisi"] = {
99668,
},
["Ora di Cena"] = {
335105,
},
["Richiamo di Mylune"] = {
99732,
},
["Piccolo Uomo di Paglia"] = {
99767,
},
["Lancio del Tronco"] = {
99915,
193346,
203689,
400788,
},
["Costume da Zucca Malefica"] = {
99976,
},
["Baneling"] = {
131650,
},
["Trampolino"] = {
99985,
},
["Effetto Pompato"] = {
100309,
},
["Famiglio Felino"] = {
100330,
},
["Destriero da Guerra Malvagio"] = {
100332,
},
["Lupo da Guerra Malvagio"] = {
100333,
349823,
349824,
},
["Canzone Festiva"] = {
100343,
},
["Cibo dell'Abbondanza"] = {
100365,
100374,
100376,
100379,
},
["Evocazione: Pozzo Lunare"] = {
100612,
},
["Focalizzatore di Piroguscio Smussato"] = {
100463,
},
["Focalizzatore di Rhyolite Smussato"] = {
100464,
},
["Focalizzatore Chitinoso Smussato"] = {
100465,
},
["Focalizzatore di Pietrardente Smussato"] = {
100466,
},
["Piazzamento Focalizzatore di Rhyolite Cupo"] = {
100475,
},
["Piazzamento Focalizzatore di Pietrardente Cupo"] = {
100488,
},
["Piazzamento Focalizzatore Chitinoso Cupo"] = {
100489,
},
["Piazzamento Focalizzatore di Piroguscio Smussato"] = {
100491,
},
["Apertura Portale del Fuoco"] = {
100528,
101067,
101068,
101069,
},
["Piccola Tarecgosa"] = {
100576,
},
["Cartella dello Scriba Reale"] = {
100583,
},
["Sacca da Orafo di Seta di Lusso"] = {
100585,
},
["Sacco da Minatore con Triplo Rinforzo"] = {
100586,
},
["Ferocia Famelica"] = {
278529,
},
["Cassa Inquietante"] = {
100684,
},
["Foratore ad Alto Impatto"] = {
100687,
},
["Credito Raccolta Arma"] = {
100706,
},
["Main Hand Weapon Equipped Credit"] = {
100707,
},
["Encomio di Gilneas"] = {
100764,
},
["Encomio degli Acqualorda"] = {
100765,
},
["Collezionista di Trofei"] = {
100775,
},
["Master Whisper Aura"] = {
100785,
},
["Master Whisper Aura II"] = {
100873,
},
["Ottavo Anniversario di Wow"] = {
100951,
},
["Pony Portabarili"] = {
100959,
},
["Nocciolino"] = {
100970,
},
["Ira di Tarecgosa"] = {
101056,
},
["Master Whisper Aura FINAL"] = {
101151,
},
["Medaglione di Leyara"] = {
101184,
},
["Rabbia Ribollente"] = {
278757,
},
["Draco del Crepuscolo del Gladiatore Malvagio"] = {
101282,
},
["Kaliri Brillante"] = {
101424,
},
["Evocazione: Velo d'Acqua"] = {
101492,
},
["Pesce Palla Viola"] = {
101493,
},
["Stella Marina da Lancio"] = {
101498,
},
["Creazione Stella Marina da Lancio"] = {
101500,
},
["Colpi Caricati"] = {
101515,
},
["Rapace Ardente di Alysrazor"] = {
101542,
},
["Calcio Volante della Serpe"] = {
373231,
397680,
397683,
397686,
},
["Calcacoste Rapido"] = {
101573,
},
["Gustandone una Fredda"] = {
101582,
},
["Trampolino MII"] = {
101586,
},
["Riavvolgimento Temporale"] = {
361147,
397315,
397316,
397317,
},
["Protezioni di Pelle di Draco"] = {
101598,
101599,
},
["Diably"] = {
101606,
},
["Pesta-lo-Gnoll"] = {
101612,
},
["Visione di Tarecgosa"] = {
101641,
407555,
},
["Lancio degli Anelli"] = {
102058,
},
["Scimmia di Lunacupa"] = {
101733,
},
["Iolite di Rocciafonda Rigida"] = {
101735,
},
["Iolite di Rocciafonda Tempestosa"] = {
101740,
},
["Iolite di Rocciafonda Sfavillante"] = {
101741,
},
["Iolite di Rocciafonda Solida"] = {
101742,
},
["Olivina Elfica Nebbiosa"] = {
101743,
},
["Olivina Elfica Penetrante"] = {
101744,
},
["Olivina Elfica Fulminea"] = {
101745,
},
["Olivina Elfica del Sensei"] = {
101746,
},
["Olivina Elfica Infusa"] = {
101747,
},
["Olivina Elfica Zen"] = {
101748,
},
["Olivina Elfica Bilanciata"] = {
101749,
},
["Olivina Elfica Vivida"] = {
101750,
},
["Olivina Elfica Torbida"] = {
101751,
},
["Olivina Elfica Radiosa"] = {
101752,
},
["Olivina Elfica Infranta"] = {
101753,
},
["Olivina Elfica Energizzata"] = {
101754,
},
["Olivina Elfica Scheggiata"] = {
101755,
},
["Olivina Elfica Regale"] = {
101756,
},
["Olivina Elfica Vigorosa"] = {
101757,
},
["Olivina Elfica Svelta"] = {
101758,
},
["Olivina Elfica Poderosa"] = {
101759,
},
["Olivina Elfica Stabile"] = {
101760,
},
["Corallo di Lava Mortale"] = {
101761,
},
["Corallo di Lava Furbo"] = {
101762,
},
["Corallo di Lava Possente"] = {
101763,
},
["Corallo di Lava Inciso"] = {
101764,
},
["Corallo di Lava Lucido"] = {
101765,
},
["Corallo di Lava Risoluto"] = {
101766,
},
["Corallo di Lava Animoso"] = {
101767,
},
["Corallo di Lava del Campione"] = {
101768,
},
["Corallo di Lava Abile"] = {
101769,
},
["Corallo di Lava Malvagio"] = {
101770,
},
["Corallo di Lava Sprezzante"] = {
101771,
},
["Corallo di Lava Feroce"] = {
101772,
},
["Corallo di Lava Capace"] = {
101773,
},
["Corallo di Lava Affilato"] = {
101774,
},
["Corallo di Lava Astuto"] = {
101775,
},
["Corallo di Lava Eccellente"] = {
101776,
},
["Corallo di Lava Esperto"] = {
101777,
},
["Corallo di Lava Lucente"] = {
101778,
},
["Corallo di Lava Tenue"] = {
101779,
},
["Corallo di Lava Caparbio"] = {
101780,
},
["Corallo di Lava Splendido"] = {
101781,
},
["Corallo di Lava Risplendente"] = {
101782,
},
["Spinello d'Ombra Scintillante"] = {
101783,
},
["Spinello d'Ombra Accurato"] = {
101784,
},
["Spinello d'Ombra Velato"] = {
101785,
},
["Spinello d'Ombra Astioso"] = {
101786,
},
["Spinello d'Ombra Intagliato"] = {
101787,
},
["Spinello d'Ombra Misterioso"] = {
101788,
},
["Spinello d'Ombra Purificato"] = {
101789,
},
["Spinello d'Ombra Mutevole"] = {
101790,
},
["Spinello d'Ombra del Guardiano"] = {
101791,
},
["Spinello d'Ombra Eterno"] = {
101792,
},
["Spinello d'Ombra del Difensore"] = {
101793,
},
["Spinello d'Ombra Assoluto"] = {
101794,
},
["Granato Regio Delicato"] = {
101795,
},
["Granato Regio Preciso"] = {
101796,
},
["Granato Regio Brillante"] = {
101797,
},
["Granato Regio Sfolgorante"] = {
101798,
},
["Granato Regio Ardito"] = {
101799,
},
["Pietraluce Liscia"] = {
101800,
},
["Pietraluce Scaltra"] = {
101801,
},
["Pietraluce Rapida"] = {
101802,
},
["Pietraluce Fratturata"] = {
101803,
},
["Pietraluce Mistica"] = {
101804,
},
["Tomo della Scoperta"] = {
101805,
},
["Draco del Crepuscolo del Gladiatore Crudele"] = {
101821,
},
["Riparazione Carro Giocattolo"] = {
101838,
},
["Creazione Ferro di Cavallo"] = {
101845,
},
["Ferri di Baby"] = {
101847,
},
["Pestatura Erbe Esotiche"] = {
101863,
},
["Biglietto della Fortuna"] = {
101868,
},
["Premio di Lunacupa"] = {
101874,
},
["Medicazione Giostraio"] = {
101883,
},
["Pantaloni del Guaritore del Mondo"] = {
101920,
},
["Stivali della Scossa di Lava"] = {
101921,
},
["Polsiere del Sogno di Luce"] = {
101922,
},
["Bracciali del Potere Indomito"] = {
101923,
},
["Gambali Corazzati di Pirio della Malvagità Purificata"] = {
101924,
},
["Gambali Corazzati del Distruttore Inarrestabile"] = {
101925,
},
["Fondamenta del Coraggio"] = {
101928,
},
["Bracciali del Redentore d'Anime"] = {
101929,
},
["Bracciali della Forza Distruttiva"] = {
101931,
},
["Parapolsi della Guardia Titanica"] = {
101932,
},
["Gambiere del Campione della Natura"] = {
101933,
},
["Gambiere di Scagliamorta"] = {
101934,
},
["Gambiere Sferzaombra"] = {
101935,
},
["Gambiere della Terra Squarciata"] = {
101936,
},
["Bracciali della Serenità Fluente"] = {
101937,
},
["Polsiere Foderate della Morte Tonante"] = {
101939,
},
["Polsiere Sferzaombra"] = {
101940,
},
["Bracciali del Cacciatore Spietato"] = {
101941,
},
["Palloncino dell'Alleanza"] = {
101986,
},
["Baccaluna Frizzante"] = {
101988,
},
["Palloncino dell'Orda"] = {
101989,
},
["Innalzamento Stendardo"] = {
101992,
},
["Stendardo di Lunacupa"] = {
101993,
},
["Impanatura Rane"] = {
102050,
},
["Cucina Rana Croccante"] = {
102053,
},
["Evocazione: Aria Vivente"] = {
106299,
},
["Gemma Sfavillante"] = {
102221,
},
["Grell Socievole"] = {
102317,
},
["Marchiato!"] = {
264919,
},
["Zampalunga Rapido delle Foreste"] = {
102346,
},
["Zampalunga Rapido"] = {
102349,
},
["Struzzo Rosa Rapido"] = {
102350,
},
["Scarabeo delle Sabbie"] = {
102353,
},
["Costume da Mago Ogre"] = {
102362,
},
["Sarcofago Fittizio"] = {
102365,
},
["Cuoio Toccato dalla Nebbia"] = {
102366,
},
["Sputo di Sidro"] = {
102375,
},
["Lancio Missione"] = {
274509,
275199,
275431,
275648,
275697,
276227,
276927,
277228,
277455,
277684,
277998,
278264,
278481,
278945,
279019,
279026,
279179,
279248,
279477,
279521,
286356,
286414,
286670,
286757,
287033,
287115,
},
["Dromedario Cavalcabile Bianco"] = {
102488,
},
["Ippogrifo Corrotto"] = {
102514,
},
["Freccia del Tempo"] = {
102658,
},
["Rosario della Luce"] = {
102661,
110008,
203691,
},
["Dono Infetto"] = {
102663,
109908,
},
["Spilla di Varo'then"] = {
102665,
},
["Velo delle Menzogne"] = {
102666,
},
["Forza del Coraggio"] = {
102775,
},
["Elusione della Serpe"] = {
102778,
},
["Maestria della Sveltezza"] = {
102776,
},
["Agilità della Tigre"] = {
102743,
},
["Celerità della Mangusta"] = {
102745,
102777,
},
["Spirito della Saggezza"] = {
102780,
},
["Intelletto del Saggio"] = {
102779,
},
["Corruzione di Alamorte"] = {
102797,
},
["Nella Rissa"] = {
102953,
},
["Tartaruga di Lunacupa"] = {
103074,
},
["Palloncino di Lunacupa"] = {
103076,
140218,
},
["Orso Danzante di Lunacupa"] = {
103081,
},
["Costringi Spirito dell'Acqua"] = {
103116,
},
["Grumolo"] = {
103125,
},
["Riempimento Barile"] = {
103126,
134641,
396616,
396698,
396699,
},
["Cavallo di Montagna"] = {
103195,
},
["Cavallo di Montagna Rapido"] = {
103196,
},
["Evocazione: Dinamite Improvvisata"] = {
103205,
},
["Update Zone Auras, Phase Shift, and Interactions"] = {
103261,
},
["Attivazione Dispensatore di Droni"] = {
103366,
},
["Carro Giocattolo di Lunacupa"] = {
103544,
},
["Zeppelin di Lunacupa"] = {
103549,
},
["Pony Marino"] = {
103588,
},
["Purificato"] = {
310362,
},
["Magicassalto"] = {
109888,
},
["Fuoco d'Artificio di Lunacupa"] = {
103740,
},
["Crepuscolo"] = {
243499,
},
["Creazione Frammento Etereo"] = {
103850,
},
["Piano Cottura Cranico"] = {
103977,
},
["Lanterna Lunare"] = {
104047,
},
["Lanterna della Celebrazione"] = {
104049,
},
["Lancio Veleno di Kiryn"] = {
104238,
},
["Effetto Erbe Risananti"] = {
104244,
},
["Costata di Tigre alla Griglia"] = {
104298,
},
["Pesce Primavera"] = {
104299,
},
["Mare e Monti al Pepe Nero"] = {
104300,
},
["Carote Trifolate"] = {
104301,
},
["Spadellata della Valle"] = {
104302,
},
["Spaghetti di Riso \"Nebbia Marina\""] = {
104303,
},
["Zuppa \"Nebbia Vorticante\""] = {
104304,
},
["Brasato di Tartaruga"] = {
104305,
},
["Zuppa di Pesce dei Mogu"] = {
104306,
},
["Ravioli di Gamberetti"] = {
104307,
},
["Salmone allo Spirito di Fuoco"] = {
104308,
},
["Sorpresa di Granchio al Vapore"] = {
104309,
},
["Arrosto di Uccello Selvatico"] = {
104310,
},
["Trote Gemelle in Bellavista"] = {
104311,
},
["Involtini Primavera di Tian"] = {
104312,
},
["Schivata Maggiore"] = {
104385,
},
["Intelletto Eccellente"] = {
104389,
},
["Armatura Eccellente"] = {
104392,
},
["Attributi Gloriosi"] = {
104395,
},
["Colpo Critico Pregevole"] = {
104404,
},
["Precisione Superiore"] = {
104408,
},
["Velocità Smodata"] = {
104409,
},
["Passo del Pandaren"] = {
104414,
},
["Forza Eccellente"] = {
104419,
},
["Maestria Pregevole"] = {
104420,
},
["Soffiavento"] = {
104425,
},
["Spirito di Giada"] = {
104427,
},
["Forza Elementale"] = {
104430,
},
["Acciaio Danzante"] = {
104434,
},
["Colosso"] = {
104440,
},
["Canto del Fiume"] = {
104442,
},
["Lancio Stella"] = {
372092,
},
["Decifrazione"] = {
104581,
373854,
380552,
380553,
380554,
380555,
380556,
380558,
380559,
380560,
380561,
380562,
380563,
380564,
380565,
380566,
380567,
380568,
380569,
380570,
380571,
380572,
380573,
380574,
380575,
380576,
380577,
380578,
380579,
380580,
380581,
380582,
380583,
380584,
380585,
380586,
380587,
380588,
380589,
380590,
380591,
380592,
380593,
380594,
380595,
380596,
380597,
380598,
380599,
380600,
380601,
380602,
380603,
380604,
380605,
380606,
380607,
380608,
380609,
380610,
380611,
380612,
380613,
380614,
380615,
380683,
380684,
380686,
380687,
380688,
380689,
380690,
380691,
380692,
380693,
380694,
380695,
380696,
380697,
380698,
380699,
380700,
380701,
380702,
380703,
380704,
380705,
380706,
380707,
380708,
380709,
380710,
380711,
380712,
380713,
380714,
380715,
380716,
380718,
380719,
380720,
380721,
380722,
380723,
380724,
380725,
380726,
380727,
380728,
380729,
380731,
380732,
380733,
380734,
380735,
380736,
380737,
380738,
380739,
380740,
380741,
380742,
380743,
380744,
380745,
380746,
380747,
380748,
380749,
380750,
380752,
380943,
380944,
380945,
380946,
380947,
380948,
380949,
380950,
380951,
380952,
380953,
380954,
380955,
380956,
380957,
380958,
380959,
380960,
380961,
380962,
380963,
380964,
380965,
380966,
380967,
380968,
380969,
380970,
380971,
380972,
380973,
380974,
380975,
380976,
380977,
380978,
380979,
380980,
380981,
380982,
380983,
380984,
380985,
380986,
380987,
380988,
380989,
380990,
380991,
380992,
380993,
380994,
380995,
380996,
380997,
380998,
380999,
381000,
381001,
381002,
381003,
381004,
381005,
381176,
381177,
381178,
381179,
381180,
381181,
381182,
381183,
381184,
381185,
381186,
381187,
381188,
381189,
381190,
381191,
381192,
381193,
381194,
381195,
381196,
381197,
381198,
381199,
381200,
381201,
381202,
381203,
381204,
381205,
381206,
381207,
381208,
381209,
381210,
381211,
381212,
381213,
381214,
381215,
381216,
381217,
381218,
381219,
381220,
381221,
381222,
381223,
381224,
381225,
381226,
381227,
381228,
381229,
381233,
381234,
381235,
394780,
394789,
398365,
398368,
398369,
398371,
398372,
398374,
398375,
399865,
399866,
399867,
399868,
399869,
399870,
399871,
399872,
399873,
399874,
399875,
399876,
399877,
399878,
399879,
399880,
399881,
399882,
399883,
399884,
399885,
399886,
399887,
399888,
399889,
399890,
399891,
399892,
399893,
399894,
399895,
399896,
399897,
399898,
399899,
399900,
399901,
399902,
399903,
399904,
399905,
399906,
399907,
399908,
399909,
399910,
399911,
399912,
399913,
399914,
399915,
399916,
399917,
399918,
399919,
399920,
399921,
399922,
399924,
399925,
399926,
399927,
399928,
399929,
399930,
399931,
399932,
409482,
410722,
410775,
417096,
417097,
417098,
417099,
417100,
417101,
417102,
417103,
417104,
417105,
417106,
417107,
417108,
417110,
417111,
417112,
417113,
417114,
417115,
417116,
417117,
417118,
417119,
417877,
417879,
417880,
417882,
417883,
418518,
419941,
420460,
420708,
421623,
421628,
425647,
425815,
425817,
425835,
425844,
425845,
425862,
425863,
425865,
425866,
425868,
425869,
425870,
426085,
426087,
429005,
429027,
430348,
430506,
431005,
434849,
437075,
451741,
},
["Richiamo del Saggio degli Spiriti"] = {
104596,
},
["Lancio Spirito Imbottigliato"] = {
104737,
},
["Intruglio Schifoso"] = {
104895,
},
["Tripudio alla Pandaren"] = {
104958,
105190,
},
["Lazo per Panda Rossi"] = {
104962,
},
["Evocazione: Elementale"] = {
267535,
},
["Odio Ribollente"] = {
444410,
},
["Tigrotto di Lunacupa"] = {
105122,
},
["Specchio del Verosguardo"] = {
105147,
},
["Gran Tripudio alla Pandaren"] = {
105193,
105194,
},
["Bere"] = {
105222,
},
["Palloncino Verde"] = {
105228,
},
["Palloncino Giallo"] = {
105229,
},
["Tempesta Congelata"] = {
278487,
},
["Lazo del Fattore"] = {
105355,
},
["Elettroconduzione"] = {
275388,
},
["Pulizia Orchidea"] = {
105383,
},
["Olio Elettrificato"] = {
105406,
},
["Piazzamento Trappola"] = {
105447,
189038,
},
["Apertura Scatola"] = {
105518,
},
["Consegna Semi di Loto"] = {
105553,
},
["Pietra Alchemica Zen"] = {
105574,
},
["Tonico dell'Alchimista"] = {
105617,
},
["Sciamano Feticcio"] = {
105633,
},
["Elisir dei Mantid"] = {
105681,
},
["Elisir dell'Hozen Folle"] = {
105682,
},
["Elisir delle Armi"] = {
105683,
},
["Elisir delle Rapide"] = {
105684,
},
["Elisir della Quiete"] = {
105685,
},
["Elisir della Perfezione"] = {
105686,
},
["Elisir degli Specchi"] = {
105687,
},
["Elisir del Monaco"] = {
105688,
},
["Tonico dei Boccioli Primaverili"] = {
105689,
},
["Stendardo di Theramore"] = {
129624,
},
["Tonico del Calore del Sole"] = {
105691,
},
["Tonico delle Foglie Cadenti"] = {
105693,
},
["Tonico della Terra"] = {
105694,
},
["Tonico della Morsa dell'Inverno"] = {
105696,
},
["Morso del Leproratto"] = {
105697,
},
["Pozione delle Montagne"] = {
105698,
},
["Pozione del Focus"] = {
105701,
1246673,
},
["Pozione della Serpe di Giada"] = {
105702,
},
["Rinvigorimento dell'Alchimista"] = {
105704,
},
["Pozione del Potere dei Mogu"] = {
105706,
},
["Pozione d'Acquascura"] = {
105707,
},
["Taglio delle Ali"] = {
105759,
},
["Tempo Rubato"] = {
246834,
247006,
247007,
},
["Cuore Nebbioso"] = {
105815,
},
["Inizializza Bengala di Segnalazione"] = {
105960,
},
["Lancia \"Canna da Pesca\" dei Goblin"] = {
105999,
},
["Evocazione: Bandiera"] = {
129336,
129435,
},
["Grog di Nazgrim"] = {
106243,
},
["Lancio Rapa Dipinta d'Arancione"] = {
106263,
},
["Marchio dell'Artiglio"] = {
190892,
191006,
191023,
},
["Giorno Libero di Li Li - Evocazione: Li Li"] = {
106276,
},
["Raccolta Acqua Fangosa"] = {
106318,
},
["Oscurità Minacciosa"] = {
1253327,
},
["Esplosione Alcolica"] = {
239177,
},
["Abbraccio del Distruttore"] = {
107082,
},
["Gran Destriero di Tyrael"] = {
107203,
},
["Aspirazione d'Energia"] = {
406981,
},
["Sole"] = {
171891,
},
["Capriola"] = {
361138,
427026,
436457,
439082,
},
["Grifone Spettrale"] = {
107516,
},
["Viverna dei Venti Spettrale"] = {
107517,
},
["Diamante Primordiale Agile"] = {
107753,
},
["Diamante Primordiale Austero"] = {
107754,
},
["Diamante Primordiale Ardente"] = {
107756,
},
["Diamante Primordiale Distruttivo"] = {
107757,
},
["Diamante Primordiale Fulgente"] = {
107758,
},
["Diamante Primordiale Cinereo"] = {
107759,
},
["Diamante Primordiale Enigmatico"] = {
107760,
},
["Diamante Primordiale Perpetuo"] = {
107762,
},
["Diamante Primordiale Lesto"] = {
107763,
},
["Diamante Primordiale Misero"] = {
107764,
},
["Diamante Primordiale Impassibile"] = {
107765,
},
["Diamante Primordiale Potente"] = {
107766,
},
["Diamante Primordiale Risonante"] = {
107767,
},
["Diamante Primordiale Rivitalizzante"] = {
107768,
},
["Lancio Fuoco d'Artificio"] = {
336211,
},
["Oggetto - Anima del Drago - Proc - Agi Mischia 1H Ascia"] = {
107786,
},
["Oggetto - Anima del Drago - Proc - Int Versatile Bastone"] = {
107805,
},
["Oggetto - Anima del Drago - Proc - For Mischia 2H Spada"] = {
107810,
},
["Oggetto - Anima del Drago - Proc - Agi a Distanza Arma da Fuoco"] = {
107822,
},
["Oggetto - Anima del Drago - Proc - Agi Mischia Arma ad Asta"] = {
107824,
},
["Oggetto - Anima del Drago - Proc - Int Hit Pugnale"] = {
107832,
},
["Oggetto - Anima del Drago - Proc - Int Spirito Mazza 1H"] = {
107836,
},
["Draco Fiammeggiante"] = {
107842,
},
["Araldo del Crepuscolo"] = {
107844,
},
["Ancella della Protettrice della Vita"] = {
107845,
},
["Oggetto - Anima del Drago - Proc - For Tank Spada"] = {
107895,
},
["Tigre Spettrale di Lunacupa a Molla"] = {
107926,
},
["Agile"] = {
107947,
109714,
109715,
},
["Potere Supremo"] = {
107948,
109791,
109792,
},
["Forza Titanica"] = {
107949,
109746,
109747,
},
["Inafferrabilità"] = {
107951,
109778,
109779,
},
["Oggetto - Monile Agilità Accumulante Anima del Drago"] = {
107961,
109718,
109720,
},
["Oggetto - Monile Guaritore Accumulante Anima del Drago"] = {
107963,
109812,
109814,
},
["Oggetto - Monile Forza Accumulante Anima del Drago"] = {
107967,
109749,
109751,
},
["Oggetto - Monile Schivata Accumulante Anima del Drago"] = {
107969,
109781,
109783,
},
["Oggetto - Monile Incantatore Accumulante Anima del Drago"] = {
107971,
109794,
109796,
},
["Fauci Turbinanti"] = {
107998,
109753,
109755,
},
["Giusto in tempo"] = {
108002,
109823,
109826,
},
["Sventagliata di Dardi d'Ombra"] = {
108006,
109799,
109801,
},
["Arpione"] = {
212355,
377081,
},
["Incanta Arma - Ninja - Test"] = {
108115,
},
["Innaffiatura Piante"] = {
108129,
},
["Presa di Malacarne"] = {
374050,
397268,
397269,
397270,
},
["Patto Oscuro"] = {
441744,
441745,
},
["Disperazione"] = {
202863,
},
["Liberazione Cacciafalene"] = {
108811,
},
["Lancio Mantra"] = {
108863,
},
["Minidrago dei Pandaren"] = {
109078,
},
["Mirino Fatale di Ser Nerofumo"] = {
109086,
},
["Mirino Speculare"] = {
109093,
},
["Barile di Polvere da Sparo del Mastro di Chiavi"] = {
109094,
},
["Bombasqualo G91"] = {
124199,
},
["Off Hand Weapon Equipped Credit"] = {
109239,
},
["Maschera del Dubbio"] = {
109705,
148365,
},
["Oggetto - Dragon Soul - Proc - Str Tank Sword LFR"] = {
109829,
},
["Oggetto - Anima del Drago - Proc - For Tank Spada Eroica"] = {
109832,
},
["Oggetto - Anima del Drago - Proc - For Mischia 2H Spada LFR"] = {
109839,
},
["Oggetto - Anima del Drago - Proc - For Mischia 2H Spada Eroica"] = {
109841,
},
["Oggetto - Anima del Drago - Proc - Int Versatile Bastone LFR"] = {
109843,
},
["Oggetto - Anima del Drago - Proc - Int Versatile Bastone Eroica"] = {
109846,
},
["Oggetto - Anima del Drago - Proc - Int Spirito Mazza 1H LFR"] = {
109848,
},
["Oggetto - Anima del Drago - Proc - Int Spirito Mazza 1H Eroica"] = {
109850,
},
["Oggetto - Anima del Drago - Proc - Int Hit Pugnale LFR"] = {
109853,
},
["Oggetto - Anima del Drago - Proc - Int Hit Pugnale Eroica"] = {
109855,
},
["Oggetto - Anima del Drago - Proc - Agi a Distanza Arma da Fuoco LFR"] = {
109857,
},
["Oggetto - Anima del Drago - Proc - Agi a Distanza Arma da Fuoco Eroica"] = {
109859,
},
["Oggetto - Anima del Drago - Proc - Agi Mischia Arma ad Asta LFR"] = {
109862,
},
["Oggetto - Anima del Drago - Proc - Agi Mischia Arma ad Asta Eroica"] = {
109865,
},
["Oggetto - Anima del Drago - Proc - Agi Mischia 1H Ascia LFR"] = {
109866,
},
["Oggetto - Anima del Drago - Proc - Agi Mischia 1H Ascia Eroica"] = {
109873,
},
["Corroborante di Lunacupa"] = {
109933,
185562,
},
["Geode Cristallino"] = {
109946,
},
["Geode Ricoperto d'Elementio"] = {
109947,
},
["Geode Perfetto"] = {
109948,
},
["Rivela le Ombre"] = {
109954,
},
["Gran Combattente della Fossa"] = {
109996,
},
["Combattente della Fossa"] = {
109995,
},
["Fiamma del Baluardo di Zhu"] = {
110027,
},
["Anima degli Aspetti"] = {
110029,
},
["Esperimento 12-B"] = {
110039,
},
["Cuore degli Aspetti"] = {
110051,
},
["Applicazione Maschera"] = {
110169,
110697,
115092,
},
["Corda di Seta"] = {
110171,
},
["Lame Piombate"] = {
110211,
},
["Seme Misterioso DND"] = {
110366,
},
["Creazione Foglia di Tè Verde"] = {
141656,
},
["Creazione Pettine di Falco Pescatore"] = {
110434,
},
["Respiro del Branzino"] = {
110450,
},
["Nutrimento Cucciolo"] = {
110455,
264559,
},
["Creazione Carne di Dorsosalino"] = {
110456,
},
["Maschera da Teschio Bizzarra"] = {
110648,
},
["Semina del Cavolo Verde"] = {
111102,
},
["Innaffiatura"] = {
111108,
},
["Presa Frigida"] = {
278542,
},
["Muro di Ghiaccio"] = {
352278,
397239,
397240,
397241,
},
["Salvataggio Inviato"] = {
111446,
},
["Ombroso"] = {
316646,
},
["Varco Demoniaco"] = {
113902,
},
["Cibo Rinfrescante"] = {
111842,
},
["Mazzo della Tigre"] = {
111860,
},
["Mazzo dello Yak"] = {
111868,
},
["Mazzo della Gru"] = {
111876,
},
["Mazzo della Serpe"] = {
111884,
},
["Fuoco d'Artificio per la Raccolta di Pomi"] = {
111915,
},
["Nuvole"] = {
112660,
},
["Stormo di Falchi Famelici"] = {
112792,
},
["Rabbia Ardente"] = {
112793,
},
["Occhio della Legione"] = {
112994,
193456,
230150,
},
["Lancio Secchio di Cibo per Cani"] = {
113029,
},
["Iscrizione Segreta della Perla di Serpe"] = {
113044,
},
["Iscrizione Segreta della Gru Selvaggia"] = {
113045,
},
["Iscrizione Segreta dell'Artiglio della Tigre"] = {
113046,
},
["Iscrizione Segreta della Zanna della Tigre"] = {
113047,
},
["Iscrizione Segreta del Corno di Yak"] = {
113048,
},
["Aspetto del Cacciatore di Demoni"] = {
113095,
},
["Vildraco"] = {
113120,
},
["Serpe delle Nubi di Giada"] = {
113199,
},
["Balsamo di Tigre"] = {
113285,
},
["Scoppio Lampo"] = {
219679,
},
["Piazzamento Fuochi d'Artificio"] = {
113897,
},
["Statuetta Quilen"] = {
130486,
},
["Maschera di Qu Mo"] = {
114033,
},
["Grindelia"] = {
114060,
},
["Coniglio di Lunacupa"] = {
114090,
},
["Studio"] = {
353692,
371146,
375086,
375750,
375805,
375806,
375813,
375819,
375827,
375835,
376061,
376067,
376068,
377674,
377675,
377677,
377678,
377682,
377683,
377684,
377685,
377686,
377688,
384364,
384369,
384370,
384371,
384372,
384373,
384375,
384418,
384421,
384422,
384423,
384424,
384426,
384427,
384428,
384891,
385483,
386533,
386534,
386535,
391591,
392923,
393123,
393125,
393129,
393133,
393135,
393141,
393144,
393153,
393154,
393155,
393156,
393157,
393158,
393159,
393160,
393161,
393162,
393163,
393224,
393225,
393226,
393227,
393228,
393229,
393230,
393231,
393232,
393233,
393234,
393235,
393236,
393237,
393238,
393239,
393240,
393241,
393242,
393243,
393244,
393245,
393328,
394217,
394221,
394222,
394223,
394224,
394225,
394226,
394227,
394228,
394229,
394230,
394232,
394233,
394234,
409559,
409561,
409562,
409563,
409566,
409567,
409568,
409570,
409571,
409573,
409575,
410035,
410036,
410037,
410038,
410039,
410040,
410041,
410042,
410043,
410044,
410045,
410046,
410047,
410048,
410049,
410050,
410051,
410052,
410053,
410054,
410055,
410056,
450698,
450793,
450818,
450819,
450821,
450824,
450827,
450828,
450835,
450836,
450840,
452259,
452260,
453371,
453372,
453440,
453443,
453444,
453447,
453448,
453450,
453452,
453453,
453454,
453455,
453456,
453880,
454023,
454355,
454358,
457715,
457717,
457718,
457719,
457720,
457721,
457722,
457723,
457724,
457725,
457726,
458432,
458477,
458681,
458690,
458719,
458722,
458726,
458728,
458729,
458731,
458733,
458734,
458738,
459885,
459886,
459887,
459888,
459889,
459890,
459891,
459892,
459893,
459894,
459895,
459896,
459897,
459898,
459899,
459900,
459901,
459902,
459903,
459904,
459905,
459906,
459907,
459908,
459909,
459910,
459911,
459912,
459913,
459914,
459915,
459916,
459917,
460234,
460240,
460258,
462138,
462141,
462142,
462143,
462144,
462146,
462902,
462903,
462904,
462905,
462906,
462907,
462908,
462909,
462910,
462911,
462912,
462913,
462914,
462915,
462916,
462917,
463199,
463200,
463201,
463202,
463203,
463204,
463205,
470728,
470729,
470730,
470731,
470732,
470733,
470735,
470736,
470737,
470738,
470739,
1215496,
1218643,
1218644,
1218645,
1218646,
1218647,
1218648,
1218649,
1218650,
1218651,
1218652,
1218653,
1223243,
1223324,
1225342,
1225344,
1225358,
1225644,
1225646,
1225652,
1225655,
1225656,
1225658,
1225660,
1225662,
1225666,
1225667,
1225668,
1225669,
1241733,
1241734,
1241735,
1241736,
1241737,
1241738,
1241739,
1241740,
1241741,
1241742,
1241743,
1241745,
1241747,
1241748,
1241749,
1241751,
1250888,
1251165,
1251166,
1251168,
1251672,
1251673,
1251674,
1251675,
1261784,
1261829,
1263262,
1263265,
1264572,
1264601,
1264602,
1264604,
1264607,
1264608,
1264609,
1264610,
1269210,
1269211,
1269212,
1270530,
1270531,
1270532,
1270533,
1270534,
1270535,
1270536,
1270537,
1270538,
1270539,
1270540,
1280988,
1280992,
1282284,
1282300,
1282301,
1282302,
1282303,
1282304,
1282305,
1282306,
1282307,
1282308,
1282309,
1294335,
1294806,
1294808,
1294809,
1294810,
1294812,
1294813,
1294818,
1294819,
1309200,
1309202,
},
["Posizionamento Cimelio"] = {
114245,
},
["Richiamo del Segugio"] = {
124927,
},
["Forma di Treant"] = {
114282,
},
["Energia Pura"] = {
114297,
},
["Tentacoli del Vuoto"] = {
189421,
},
["Semina delle Spore"] = {
114430,
},
["Cura Mal di Pancia"] = {
114450,
},
["Benedizione della iuta"] = {
128081,
},
["Fiamma del Maestro"] = {
114610,
},
["Incenso di Gelsomino"] = {
114612,
},
["Incenso di Ramargento"] = {
114619,
127771,
},
["Rimedio della Foresta"] = {
114648,
},
["Nuova Granata Sacra della Resistenza"] = {
114706,
},
["Olio Sconsacrato"] = {
127563,
},
["Ira Naturale"] = {
423862,
},
["Uovo Intatto di Gru"] = {
115027,
},
["Forma di Cavalcatura"] = {
210053,
},
["Viaggio da Erbalista di Ling-Ting"] = {
115037,
},
["Uccisione - Uovo Intatto di Gru"] = {
115044,
},
["Coraggio Bruciante"] = {
115079,
},
["Deposizione Uovo"] = {
340188,
},
["Guardia"] = {
385212,
},
["Semina del Cavolo Verde Autofiorente"] = {
115347,
},
["Pesca con Lancia"] = {
115369,
},
["Repellente d'Annata"] = {
115481,
},
["Assalti Sbilancianti"] = {
273464,
},
["Piazzamento Esplosivo"] = {
115550,
},
["Barrels of Fun: Wear Barrel Visual"] = {
115553,
},
["Apertura Zipolo"] = {
115732,
},
["Rianimazione"] = {
426874,
},
["Fuoco Purificatore"] = {
252066,
},
["Saggezza dei Quattro Venti"] = {
115913,
},
["Preda"] = {
1235030,
},
["Bomba da Pesca dei Goblin"] = {
116111,
},
["Pugni Fulminanti"] = {
124643,
},
["Lancio Semi di Cavolo Verde"] = {
116356,
},
["Super Aratro"] = {
116357,
},
["Medaglione del Grillo Canterino"] = {
117652,
},
["Medaglione della Vipera del Bosco"] = {
117653,
},
["Medaglione del Serpente Corallo"] = {
117654,
},
["Medaglione dei Birra Calda"] = {
117655,
},
["Idolo di Vespa d'Ambra"] = {
117656,
},
["Emblema dal Guscio Perlato"] = {
117657,
},
["Emblema del Gerride Lacustre"] = {
117658,
},
["Colpi della Vita"] = {
117660,
},
["Idolo di Giada Nebbiosa"] = {
117661,
},
["Banana Dorata"] = {
116484,
},
["Disinnesco Trappola"] = {
116500,
},
["Aura Spingi Margherita"] = {
116684,
},
["Medaglione dell'Usurpatore"] = {
116763,
},
["Emblema dell'Usurpatore"] = {
116764,
},
["Medaglia dell'Usurpatore"] = {
116765,
},
["Fregio dell'Usurpatore"] = {
116766,
},
["Distintivo dell'Usurpatore"] = {
116767,
},
["Regaining Honor: Carrying Zhen's Banner"] = {
116800,
},
["Botta di Kafa"] = {
117164,
},
["Casco Avanzato da Palombaro"] = {
117053,
},
["Folgora Anguilla Dojan"] = {
117434,
},
["Fiasca di Cura dei Pandaren"] = {
117472,
},
["Idolo degli Zampaverde"] = {
117659,
},
["Gerride Azzurro"] = {
118089,
},
["Incenso al Giglio della Neve"] = {
127772,
},
["Lancio Perla"] = {
118222,
},
["Grandy"] = {
118276,
},
["Istrice"] = {
118414,
},
["Lancio Moneta"] = {
138170,
173930,
345053,
},
["Occhio Malvagio"] = {
161940,
},
["Da Carne in Pietra"] = {
127249,
},
["Liberazione Spirito"] = {
245096,
},
["Medaglione dell'Incarnazione della Nebbia"] = {
118616,
},
["Medaglione Blu"] = {
118617,
},
["Medaglione Distintivo"] = {
118618,
},
["Medaglione del Mazzuolatore"] = {
118619,
},
["Medaglione della Gru Canterina delle Radure"] = {
118620,
},
["Intaglio della Creatura della Seta"] = {
118621,
},
["Emblema dell'Archivista"] = {
118622,
},
["Piuma della Gru Cacciatrice di Carpe"] = {
118623,
},
["Piuma delle Radure"] = {
118624,
},
["Idolo della Cacciatrice della Giungla"] = {
118625,
},
["Aquilone dei Pandaren"] = {
118737,
130985,
},
["Medaglione della Foresta Scomparsa"] = {
118762,
},
["Emblema della Foresta Scomparsa"] = {
118763,
},
["Medaglia della Foresta Scomparsa"] = {
118764,
},
["Fregio della Foresta Scomparsa"] = {
118765,
},
["Distintivo della Foresta Scomparsa"] = {
118766,
},
["Update Zone Auras"] = {
305124,
344479,
},
["Zampa di Codalesta Portafortuna"] = {
118876,
},
["Foglia di Folletto del Grano"] = {
118877,
},
["Coda di Volpe delle Ombre"] = {
118878,
},
["Corno di Mushan"] = {
118879,
},
["Dente di Zannalunga"] = {
118880,
},
["Ala di Creatura della Seta"] = {
118881,
},
["Piuma di Falco delle Pianure"] = {
118882,
},
["Zampa di \"Lepre\" Portafortuna"] = {
118883,
},
["Carapace di Mordichela"] = {
118884,
},
["Corna di Mantofulvo"] = {
118885,
},
["Totem della Condensazione Elettrica"] = {
362919,
397230,
397231,
397232,
},
["Conversazione con lo Spirito"] = {
118927,
},
["Trappola della Rabbia Cieca"] = {
118938,
},
["Protezione di Ferro"] = {
235003,
},
["Giara di Polvere da Sparo"] = {
119033,
},
["Vilmeteora"] = {
214054,
214057,
},
["Torcia dello Sfidante"] = {
119303,
},
["Bengala degli Shandaren"] = {
119431,
123193,
},
["It Takes A Village Quest Credit"] = {
119636,
},
["Vaso di Fuoco"] = {
119743,
},
["Latte di Yak"] = {
119892,
},
["Ordine Demoniaco"] = {
214038,
},
["Pozza della Vita"] = {
119920,
119921,
},
["Evocazione: Ruthers"] = {
120108,
},
["Pantera d'Onice Ingioiellata"] = {
120043,
120045,
},
["Lazo per Yak"] = {
120084,
},
["Teletrasporto: Dalaran - Antica"] = {
120145,
120146,
},
["Moneta delle Benedizioni"] = {
120181,
},
["Moneta della Serendipità"] = {
120182,
},
["Moneta della Fortuna"] = {
120183,
},
["Moneta della Speranza"] = {
120184,
},
["Moneta Portabene"] = {
120185,
},
["Marchio del Ramingo della Sapienza"] = {
120186,
},
["Emblema del Ramingo della Sapienza"] = {
120187,
},
["Sigillo del Ramingo della Sapienza"] = {
120188,
},
["Medaglione del Ramingo della Sapienza"] = {
120189,
},
["Fregio del Ramingo della Sapienza"] = {
120190,
},
["Marchio dello Scalatore"] = {
120259,
},
["Medaglia dello Scalatore"] = {
120260,
},
["Emblema dello Scalatore"] = {
120261,
},
["Fregio dello Scalatore"] = {
120262,
},
["Distintivo dello Scalatore"] = {
120263,
},
["Testuggine Draconica Verde"] = {
120395,
},
["Lancio Globo Instabile"] = {
128225,
},
["Prosciugamento"] = {
322065,
352909,
},
["Cucciolo di Zaffiro"] = {
120507,
131898,
},
["Bende Intrise di Limone"] = {
120573,
},
["Bronzo"] = {
1254431,
},
["Archibugio del Drago degli Shandaren"] = {
120754,
129115,
},
["Amplificazione"] = {
146051,
},
["Implacabilità"] = {
336128,
},
["Testuggine Draconica Maestosa Rossa"] = {
120822,
},
["Taglio!"] = {
458424,
},
["Contemplazione"] = {
121183,
},
["Iscrizione Superiore della Zanna della Tigre"] = {
121192,
},
["Iscrizione Superiore dell'Artiglio della Tigre"] = {
121193,
},
["Iscrizione Superiore del Corno di Yak"] = {
121194,
},
["Iscrizione Superiore della Gru Selvaggia"] = {
121195,
},
["Benedizione dell'Oratore dell'Acqua"] = {
216528,
},
["Diapason dei Klaxxi"] = {
121527,
122779,
126372,
},
["Azzurro"] = {
121717,
},
["Alanotte d'Ossidiana"] = {
121820,
},
["Posizionamento Cristallo Echeggiante dei Klaxxi"] = {
121833,
},
["Pantera di Zaffiro"] = {
121836,
121842,
},
["Pantera di Giada"] = {
121837,
121844,
},
["Pantera di Rubino"] = {
121838,
121841,
},
["Pantera di Pietrasole"] = {
121839,
121843,
},
["Prigione d'Ambra"] = {
127266,
},
["Tazza Raccolta"] = {
121906,
},
["Bomba da Spiaggia"] = {
122080,
},
["Bambuzzato"] = {
122099,
},
["Bengala da Cannone"] = {
122101,
},
["Aiuto di Rikkitun"] = {
122153,
},
["Artigli d'Acciaio"] = {
122157,
},
["Zaino Birra dei Pandaren"] = {
122159,
},
["Antico Rimedio degli Hozen"] = {
122190,
},
["Reliquia della Terra Desolata"] = {
122273,
},
["Suggello della Terra Desolata"] = {
122274,
},
["Emblema della Terra Desolata"] = {
122275,
},
["Fregio della Terra Desolata"] = {
122276,
},
["Distintivo della Terra Desolata"] = {
122277,
},
["Marchio delle Catacombe"] = {
122319,
},
["Sigillo delle Catacombe"] = {
122320,
},
["Emblema delle Catacombe"] = {
122321,
},
["Medaglione delle Catacombe"] = {
122322,
},
["Simbolo delle Catacombe"] = {
122323,
},
["Sigillo della Compassione"] = {
122324,
},
["Sigillo della Fedeltà"] = {
122325,
},
["Sigillo della Grazia"] = {
122326,
},
["Sigillo della Pazienza"] = {
122327,
},
["Sigillo della Devozione"] = {
122328,
},
["Protezioni di Scaglie Ferrose"] = {
122386,
124128,
},
["Protezioni di Cuoio d'Ombra"] = {
122387,
124129,
},
["Protezioni di Pelle dell'Armonia"] = {
122388,
124127,
},
["Ornamento Magico Ceruleo Superiore"] = {
122392,
125555,
},
["Ornamento Magico Perlescente Superiore"] = {
122393,
125554,
},
["Ingrandimento"] = {
303011,
},
["Elmo della Guardia Spiritica Impeccabile"] = {
122592,
},
["Spallacci della Guardia Spiritica Impeccabili"] = {
122593,
},
["Pettorale Corazzato della Guardia Spiritica Impeccabile"] = {
122594,
},
["Guanti Lunghi della Guardia Spiritica Impeccabili"] = {
122595,
},
["Gambali Corazzati della Guardia Spiritica Impeccabili"] = {
122596,
},
["Bracciali della Guardia Spiritica Impeccabili"] = {
122597,
},
["Stivali della Guardia Spiritica Impeccabili"] = {
122598,
},
["Cintura della Guardia Spiritica Impeccabile"] = {
122599,
},
["Elmo Spettrale del Contendente"] = {
122616,
},
["Spallacci Spettrali del Contendente"] = {
122617,
},
["Pettorale Corazzato Spettrale del Contendente"] = {
122618,
},
["Guanti Lunghi Spettrali del Contendente"] = {
122619,
},
["Gambali Corazzati Spettrali del Contendente"] = {
122620,
},
["Bracciali Spettrali del Contendente"] = {
122621,
},
["Stivali Spettrali del Contendente"] = {
122622,
},
["Cintura Spettrale del Contendente"] = {
122623,
},
["Elmo Spirituale del Contendente"] = {
122624,
},
["Spallacci Spirituali del Contendente"] = {
122625,
},
["Pettorale Corazzato Spirituale del Contendente"] = {
122626,
},
["Guanti Lunghi Spirituali del Contendente"] = {
122627,
},
["Gambali Corazzati Spirituali del Contendente"] = {
122628,
},
["Bracciali Spirituali del Contendente"] = {
122629,
},
["Stivali Spirituali del Contendente"] = {
122630,
},
["Cintura Spirituale del Contendente"] = {
122631,
},
["Fibbia Rinforzata d'Acciaio Vivente"] = {
122632,
131467,
},
["Chiave Universale Ectoforgiata"] = {
130100,
},
["Scudo d'Acciaio Leggero Impeccabile"] = {
122642,
},
["Scudo della Guardia Spiritica Impeccabile"] = {
122643,
},
["Ascia di Filo Forgiato Impeccabile"] = {
122644,
},
["Lama Ectoforgiata Impeccabile"] = {
122645,
},
["Martello Ectoplasmico Impeccabile"] = {
122646,
},
["Lama Spiritica della Decimazione Impeccabile"] = {
122647,
},
["Scheggia Fantasma Impeccabile"] = {
122648,
},
["Pettorale Corazzato del Razziatore Fantasma"] = {
122649,
},
["Guanti Lunghi del Razziatore Fantasma"] = {
122650,
},
["Pettorale Corazzato d'Acciaio Vivente"] = {
122651,
},
["Guanti Lunghi d'Acciaio Vivente"] = {
122652,
},
["Pettorale Corazzato d'Acciaio Antico"] = {
122653,
},
["Guanti Lunghi d'Acciaio Antico"] = {
122654,
},
["Reliquia del Verme del Terrore"] = {
122696,
},
["Talismano dei Dieci Canti"] = {
122697,
},
["Treccia dei Dieci Canti"] = {
122698,
},
["Cappio dei Dieci Canti"] = {
122699,
},
["Distintivo del Verme del Terrore"] = {
122700,
},
["Reliquia di Kypari Zar"] = {
122701,
},
["Sigillo di Kypari Zar"] = {
122702,
},
["Emblema di Kypari Zar"] = {
122703,
},
["Fregio di Kypari Zar"] = {
122704,
},
["Distintivo di Kypari Zar"] = {
122705,
},
["Yak della Grande Spedizione"] = {
122708,
},
["Jade Raccoon Despawn Aura - HW"] = {
122732,
},
["Pesciolino"] = {
122748,
},
["Benda degli Shandaren"] = {
122829,
},
["Reliquia del Brulichio"] = {
122901,
},
["Suggello del Brulichio"] = {
122902,
},
["Emblema del Brulichio"] = {
122903,
},
["Fregio del Brulichio"] = {
122904,
},
["Distintivo del Brulichio"] = {
122905,
},
["Reliquia del Sogno Dorato"] = {
122922,
},
["Suggello del Sogno Dorato"] = {
122923,
},
["Emblema del Sogno Dorato"] = {
122924,
},
["Fregio del Sogno Dorato"] = {
122925,
},
["Distintivo del Sogno Dorato"] = {
122926,
},
["Linguista Arcano"] = {
210086,
},
["Birra del Terrore"] = {
123145,
},
["Gru Cavalcabile Cremisi"] = {
123160,
},
["Yak di Kafa"] = {
123182,
},
["Lancio Barile Esplosivo"] = {
123199,
},
["Forca della Rovina"] = {
123226,
},
["Incenerimento Stendardo"] = {
123301,
},
["Libera Mascotte"] = {
123302,
},
["Semina della Carota Croccosuccosa"] = {
123361,
},
["Lancio Semi di Carota Croccosuccosa"] = {
123362,
},
["Semina dello Scalogno"] = {
123388,
},
["Lancio Semi di Scalogno"] = {
123389,
},
["Semina della Zucca dei Mogu"] = {
123485,
},
["Lancio Semi di Zucca dei Mogu"] = {
123486,
},
["Ambra Vivente"] = {
123498,
291556,
},
["Getto di Vento"] = {
214812,
},
["Emissione Sonica"] = {
124729,
},
["Semina del Porro Rosso"] = {
123535,
},
["Lancio Semi di Porro Rosso"] = {
123537,
},
["Semina della Rapa"] = {
123565,
},
["Lancio Semi di Rapa"] = {
123566,
},
["Lancio Semi di Rapa Bianca"] = {
123567,
},
["Semina della Rapa Bianca"] = {
123568,
},
["+4 Competenza in Scuoiatura"] = {
124181,
},
["Riformazione"] = {
260384,
},
["Semina del Seme di Radiserpe"] = {
123773,
},
["Semina del Seme dell'Enigma"] = {
123774,
},
["Semina del Seme di Magibulbo"] = {
123775,
},
["Semina del Seme Inquietante"] = {
123777,
},
["Rapa Malefica"] = {
123778,
},
["Scia Fiammeggiante"] = {
123780,
},
["Piantumazione Albero del Bocciolo Autunnale"] = {
123782,
},
["Grillo Rosso"] = {
123784,
},
["Incenerimento Bozzoli"] = {
123873,
},
["Scorpione d'Ambra"] = {
123886,
},
["Piantumazione Albero del Bocciolo Primaverile"] = {
123890,
},
["Piantumazione Albero del Bocciolo Invernale"] = {
123891,
},
["Piantumazione Arboscello del Bocciolo Autunnale"] = {
123892,
},
["Piantumazione Arboscello del Bocciolo Invernale"] = {
123894,
},
["Trappola della Serpe Mangiafaccia"] = {
123913,
},
["Trappola dei Fumi Indolenti"] = {
123917,
},
["Serpe delle Nubi Azzurra"] = {
123992,
},
["Serpe delle Nubi Dorata"] = {
123993,
},
["Fulmine della Tigre Crepitante"] = {
125932,
},
["Piccolo Pesciolino"] = {
124000,
},
["Zuppa di Mordichela"] = {
124029,
},
["Frittelle di Krasarang"] = {
124032,
},
["+8 Competenza in Pesca"] = {
124034,
},
["Zattera da Pesca dei Lancialenza"] = {
124036,
},
["Potenziamento d'Armatura Sha"] = {
124091,
},
["Protezioni Indurite"] = {
124116,
},
["Protezioni Infestate dallo Sha"] = {
124118,
},
["Protezioni Brutali"] = {
124119,
},
["Leproratto Ferino"] = {
124152,
},
["Incenerimento Tenda degli Shao-Tien"] = {
124174,
},
["Apertura Gabbia degli Shao-Tien"] = {
124178,
},
["Contenimento"] = {
124281,
},
["Consumo Fiala"] = {
124282,
124298,
124299,
},
["Piazzamento Bomba a Gas"] = {
124301,
},
["Raccolta Occhio"] = {
124323,
},
["+4 Competenza in Estrazione"] = {
124349,
},
["+4 Competenza in Erbalismo"] = {
124353,
},
["Serpe delle Nubi Tonante di Giada"] = {
124408,
},
["Estinzione Fuochi dei Bracieri"] = {
124528,
},
["Draco del Crepuscolo del Gladiatore Cataclismico"] = {
124550,
},
["Elmo di Dragonpelle del Contendente"] = {
124587,
},
["Spallacci di Dragonpelle del Contendente"] = {
124588,
},
["Corazza Foderata di Dragonpelle del Contendente"] = {
124589,
},
["Guanti di Dragonpelle del Contendente"] = {
124590,
},
["Gambiere di Dragonpelle del Contendente"] = {
124591,
},
["Bracciali di Dragonpelle del Contendente"] = {
124592,
},
["Stivali di Dragonpelle del Contendente"] = {
124593,
},
["Cintura di Dragonpelle del Contendente"] = {
124594,
},
["Elmo di Scaglie del Contendente"] = {
124595,
},
["Spallacci di Scaglie del Contendente"] = {
124596,
},
["Corazza Foderata di Scaglie del Contendente"] = {
124597,
},
["Guanti di Scaglie del Contendente"] = {
124598,
},
["Gambiere di Scaglie del Contendente"] = {
124599,
},
["Bracciali di Scaglie del Contendente"] = {
124600,
},
["Stivali di Scaglie del Contendente"] = {
124601,
},
["Cintura di Scaglie del Contendente"] = {
124602,
},
["Elmo di Cuoio del Contendente"] = {
124603,
},
["Spallacci di Cuoio del Contendente"] = {
124604,
},
["Corazza Foderata di Cuoio del Contendente"] = {
124605,
},
["Guanti di Cuoio del Contendente"] = {
124606,
},
["Gambiere di Cuoio del Contendente"] = {
124607,
},
["Bracciali di Cuoio del Contendente"] = {
124608,
},
["Stivali di Cuoio del Contendente"] = {
124609,
},
["Cintura di Cuoio del Contendente"] = {
124610,
},
["Elmo di Scaglie di Drago del Contendente"] = {
124611,
},
["Spallacci di Scaglie di Drago del Contendente"] = {
124612,
},
["Corazza Foderata di Scaglie di Drago del Contendente"] = {
124613,
},
["Guanti di Scaglie di Drago del Contendente"] = {
124614,
},
["Gambiere di Scaglie di Drago del Contendente"] = {
124615,
},
["Bracciali di Scaglie di Drago del Contendente"] = {
124616,
},
["Stivali di Scaglie di Drago del Contendente"] = {
124617,
},
["Cintura di Scaglie di Drago del Contendente"] = {
124618,
},
["Corazza Foderata dell'Ombra Grigia"] = {
124619,
},
["Guanti dell'Ombra Grigia"] = {
124620,
},
["Giubba del Sangue Selvatico"] = {
124621,
},
["Guanti del Sangue Selvatico"] = {
124622,
},
["Tonaca del Custode della Vita"] = {
124623,
},
["Guanti del Custode della Vita"] = {
124624,
},
["Corazza Foderata dell'Armonia Terrestre"] = {
124625,
},
["Guanti dell'Armonia Terrestre"] = {
124626,
},
["Corazza Foderata della Nemesi"] = {
124638,
},
["Guanti dell'Omicida"] = {
124639,
},
["Tonaca di Fuoconero"] = {
124640,
},
["Guanti di Cuoio Runografati"] = {
124641,
},
["Corazza Foderata del Solcatempeste"] = {
124642,
},
["Maglia di Sangue e Ossa"] = {
124644,
},
["Guanti del Signore dei Corvi"] = {
124645,
},
["Pozione del Soffio di Mazu"] = {
124657,
},
["Quilen Imperiale"] = {
124659,
},
["Cucciolo di Quilen Portafortuna"] = {
124660,
},
["Estratto d'Ambra"] = {
124679,
},
["Barile di Fuochi d'Artificio"] = {
443465,
},
["Estinzione Incendio Tetto"] = {
124907,
},
["Birra dei Pandaren"] = {
124950,
131798,
},
["Collegamento Boa"] = {
124960,
218377,
},
["Impulso"] = {
215264,
},
["Riporto"] = {
125050,
},
["Tiro Denti di Squalo"] = {
125055,
},
["Lanciarete"] = {
172775,
},
["Salmone Piccante"] = {
125120,
},
["Patatine di Verdure Piccanti"] = {
125123,
},
["Banchetto alla Griglia"] = {
125141,
126492,
},
["Gran Banchetto alla Griglia"] = {
125142,
126494,
},
["Calcio della Tigre Nascente"] = {
125152,
},
["Antico Talismano da Pesca dei Pandaren"] = {
125167,
},
["Raccolta Pressa per Kafa"] = {
1244104,
},
["Potenziamento Kafa"] = {
125282,
450669,
1289374,
},
["Resuscita Mascotte"] = {
133994,
},
["Copricapo di Seta del Contendente"] = {
125531,
},
["Amitto di Seta del Contendente"] = {
125532,
},
["Divisa di Seta del Contendente"] = {
125533,
},
["Mitene di Seta del Contendente"] = {
125534,
},
["Pantaloni di Seta del Contendente"] = {
125535,
},
["Polsiere di Seta del Contendente"] = {
125536,
},
["Calzari di Seta del Contendente"] = {
125537,
},
["Cintura di Seta del Contendente"] = {
125538,
},
["Copricapo di Raso del Contendente"] = {
125539,
},
["Amitto di Raso del Contendente"] = {
125540,
},
["Divisa di Raso del Contendente"] = {
125541,
},
["Mitene di Raso del Contendente"] = {
125542,
},
["Pantaloni di Raso del Contendente"] = {
125543,
},
["Polsiere di Raso del Contendente"] = {
125544,
},
["Calzari di Raso del Contendente"] = {
125545,
},
["Cintura di Raso del Contendente"] = {
125546,
},
["Grantonaca del Tornado Magico"] = {
125547,
},
["Guanti del Tornado Magico"] = {
125548,
},
["Vesti della Creazione"] = {
125549,
},
["Guanti della Creazione"] = {
125550,
},
["Ornamento Magico Perlescente"] = {
131863,
},
["Ornamento Magico Ceruleo"] = {
131862,
},
["Sacca Reale"] = {
125556,
},
["Tonaca della Legge Eterna"] = {
125558,
},
["Guanti di Seta Imperiale"] = {
125559,
},
["Eredità dell'Imperatore"] = {
125560,
},
["Tocco della Luce"] = {
125561,
},
["Banchetto al Wok"] = {
125594,
126495,
},
["Gran Banchetto al Wok"] = {
125595,
126496,
},
["Banchetto alla Pentola"] = {
125596,
126497,
},
["Gran Banchetto alla Pentola"] = {
125597,
126498,
},
["Banchetto alla Vaporiera"] = {
125598,
126499,
},
["Gran Banchetto alla Vaporiera"] = {
125599,
126500,
},
["Banchetto al Forno"] = {
125600,
126501,
},
["Gran Banchetto al Forno"] = {
125601,
126502,
},
["Banchetto alla Birra"] = {
125602,
126503,
},
["Gran Banchetto alla Birra"] = {
125603,
126504,
},
["Richiamo per Nomi"] = {
125634,
},
["Evocazione: Kovok"] = {
125989,
},
["Rum alla Banana"] = {
125686,
126655,
},
["Fuochi d'Artificio di Cho"] = {
125700,
125923,
},
["Finto Morto"] = {
279843,
},
["Onore"] = {
125739,
},
["Travestimento da Pecora"] = {
125748,
},
["test"] = {
127469,
},
["Posizione di Combattimento"] = {
125874,
},
["Pane Fresco"] = {
125879,
},
["Volo Zen"] = {
125883,
},
["Ricettario per Apprendisti"] = {
125889,
},
["Ira del Manipolatore"] = {
128853,
},
["Filetto Delizioso!"] = {
126058,
},
["Moneta Distraente"] = {
126109,
},
["Dardo Letargico"] = {
126118,
},
["Birra dei Quattro Sensi"] = {
126144,
126654,
},
["Frammenti Celesti Fusi"] = {
126180,
},
["Rimozione Protezioni"] = {
126182,
},
["Martello dei Dieci Tuoni"] = {
126207,
},
["Lama Infusa di Giada"] = {
126208,
},
["Fuoco degli Yaungol"] = {
126212,
},
["Cucciolo di Leproratto"] = {
126247,
},
["Gerride Acquatico"] = {
126249,
},
["Tritaterra"] = {
126251,
},
["Cuore di Fuoco"] = {
126260,
},
["Fiala di Sangue di Icore"] = {
126270,
},
["Quest - Townlong Steppes - Flag Wu Kao Loot Tracking Quest"] = {
126286,
},
["Archibugio del Drago dei Goblin, Modello II"] = {
126294,
},
["Suono del Corno"] = {
126318,
197828,
},
["Maestro Raccoglitore"] = {
126342,
},
["Aliante dei Goblin"] = {
126389,
},
["Campione Tushui"] = {
126434,
},
["Campione Huojin"] = {
126436,
},
["Soffio del Principe Nero"] = {
126448,
},
["Antinebbia"] = {
126457,
},
["Orotron 4000"] = {
126459,
},
["Incudine Termica"] = {
126462,
},
["Price of Progress - Item - Proc Mana Energize"] = {
126468,
},
["Predazione"] = {
126473,
190809,
190810,
299843,
},
["Intelletto Affinato"] = {
126478,
},
["Item - Attacks Proc Haste"] = {
126482,
165821,
},
["Acciaio Lampeggiante"] = {
126484,
245998,
},
["Item - Attack Crits Proc Agi"] = {
126490,
250075,
},
["Razzo Kyparium Scarico"] = {
126507,
},
["Giramondo Geosincronizzato"] = {
126508,
},
["Item - Attacks Proc Crit"] = {
126516,
},
["Lezioni del Maestro Oscuro"] = {
126519,
250047,
},
["Avanzi Perpetui"] = {
126547,
},
["Prontezza"] = {
145955,
146019,
146025,
},
["Campana del Vento degli Yaungol"] = {
126555,
},
["Evocazione: Pietra dell'Elmion Arcano"] = {
126589,
},
["Evocazione: Pietra dell'Elmion Ardente"] = {
126587,
},
["Evocazione: Pietra dell'Elmion Gelido"] = {
126586,
},
["Evocazione: Pietra dell'Elmion"] = {
126578,
},
["Item - Periodics Proc Int"] = {
126579,
},
["Item - Heals Proc Int"] = {
126590,
146315,
148912,
},
["Statuetta di Giada: Signore della Guerra"] = {
126597,
},
["Bocciolo"] = {
126605,
},
["Pergamena degli Antenati Onorati"] = {
126606,
},
["Item - Heals Proc Versatility"] = {
126641,
},
["Item - Hits Proc Dodge"] = {
126647,
},
["Item - Hits Proc Critical Strike"] = {
126650,
},
["Item - Hits Proc Haste"] = {
126658,
146295,
},
["Item - Spell Hits Proc Haste"] = {
126660,
138704,
},
["Tunnel Spaziotemporali: Pandaria"] = {
126755,
},
["Lame del Consacrato"] = {
126787,
126843,
},
["Amici dell'Ombra"] = {
126797,
},
["Canto"] = {
257795,
347182,
},
["Campo d'Indebolimento"] = {
407428,
},
["Dissonanza Sonica"] = {
126825,
},
["Campione di Linfa di Shek'zeer"] = {
126845,
},
["Corazza del Sangue Implacabile"] = {
126850,
},
["Guanti Lunghi del Comando della Battaglia"] = {
126851,
},
["Corazza Feroce Ornata del Maestro"] = {
126852,
},
["Pugni Feroci Forgiati nel Sangue"] = {
126853,
},
["Cotta della Fede Illimitata"] = {
126854,
},
["Guanti Lunghi della Devozione Libera"] = {
126855,
},
["Miniserpe Volante Meccanica"] = {
126885,
},
["Antichi Insegnamenti del Monastero"] = {
337172,
},
["Richiamo del Fulmine"] = {
299392,
},
["Imballaggio Manufatto Restaurato"] = {
126935,
196451,
196452,
},
["Magnetite del Ramingo della Sapienza"] = {
126956,
},
["Mappa del Ramingo della Sapienza"] = {
126957,
},
["Dono del Potere"] = {
1266972,
1279740,
},
["Birra di Ella"] = {
126987,
127141,
},
["Gru di Origami"] = {
130918,
},
["Rana di Origami"] = {
130957,
},
["Aquilone di Yu'lon"] = {
127006,
},
["Aquilone di Chi-Ji"] = {
127008,
},
["Iscrizione del Corno di Yak"] = {
127012,
},
["Iscrizione della Gru Selvaggia"] = {
127013,
},
["Iscrizione dell'Artiglio della Tigre"] = {
127014,
},
["Iscrizione della Zanna della Tigre"] = {
127015,
},
["Cesto di Cibo Pieno"] = {
127031,
127032,
127033,
127034,
127035,
127036,
127037,
127038,
127039,
127040,
127042,
127043,
127044,
127045,
127046,
127051,
127052,
127053,
127054,
127055,
127056,
127057,
127058,
127059,
127060,
127062,
},
["Barile del Mastro Birraio Onorario"] = {
127145,
},
["Serpe delle Nubi d'Onice"] = {
127154,
},
["Serpe delle Nubi Cremisi"] = {
127156,
},
["Serpe delle Nubi Celestiale d'Onice"] = {
127158,
},
["Serpe delle Nubi Celestiale Cremisi"] = {
127161,
},
["Serpe delle Nubi Celestiale Dorata"] = {
127164,
},
["Yu'lei, Figlia della Giada"] = {
127165,
},
["Serpe delle Nubi Celestiale Azzurra"] = {
127169,
},
["Serpe delle Nubi Astrale"] = {
127170,
},
["Apertura Antica Cassa di Guo-Lai"] = {
127173,
},
["Gru Cavalcabile Azzurra"] = {
127174,
},
["Gru Cavalcabile Dorata"] = {
127176,
},
["Gru Cavalcabile Regale"] = {
127177,
},
["Gru Cavalcabile della Giungla"] = {
127178,
},
["Gru Cavalcabile Albina"] = {
127180,
},
["Ricordo di Ser Torello"] = {
127207,
},
["Yak Cavalcabile Nero"] = {
127209,
},
["Yak della Modesta Spedizione"] = {
127213,
},
["Yak Cavalcabile Grigio"] = {
127216,
},
["Yak Cavalcabile Chiaro"] = {
127220,
},
["Visioni della Pazzia"] = {
127230,
},
["Rilascio Cuccioli"] = {
127233,
},
["Evocazione: Guerriero di Terracotta"] = {
127247,
},
["Legapietra"] = {
127261,
},
["Antico Rituale"] = {
129861,
},
["Evocazione: Turbine di Lame"] = {
127265,
},
["Frenesia Perpetua"] = {
127269,
},
["Gerride Cremisi"] = {
127271,
},
["Gerride Arancione"] = {
127272,
},
["Gerride di Giada"] = {
127274,
},
["Gerride Dorato"] = {
127278,
},
["Liberazione Tornado"] = {
127282,
},
["Acqua Scintillante"] = {
127285,
},
["Testuggine Draconica Nera"] = {
127286,
},
["Testuggine Draconica Blu"] = {
127287,
},
["Testuggine Draconica Bruna"] = {
127288,
},
["Testuggine Draconica Viola"] = {
127289,
},
["Testuggine Draconica Rossa"] = {
127290,
},
["Vista Acquatica"] = {
127292,
},
["Testuggine Draconica Maestosa Verde"] = {
127293,
},
["Testuggine Draconica Maestosa Nera"] = {
127295,
},
["Testuggine Draconica Maestosa Blu"] = {
127302,
},
["Testuggine Draconica Maestosa Bruna"] = {
127308,
},
["Testuggine Draconica Maestosa Viola"] = {
127310,
},
["Visuale Immagine"] = {
129803,
},
["Brezza Gentile"] = {
127318,
},
["Banana Magica"] = {
127320,
},
["Offerta di Pace"] = {
127322,
},
["Bagnante"] = {
127323,
},
["Evocazione: Wikky l'Aiutante"] = {
127325,
},
["Evocazione: Ragnetti Morsofervido"] = {
127326,
},
["Pietra del Gerride"] = {
127354,
},
["Siero Instabile"] = {
170336,
},
["Esplosivi Improvvisati"] = {
264955,
468988,
},
["Evocazione: Martar"] = {
127464,
},
["Inchiostro Rosso Sangue"] = {
127475,
},
["Granata Sperimentale di Korven"] = {
127506,
},
["Munificenza"] = {
127549,
},
["Riflettente"] = {
127569,
},
["Sussurro degli Spiriti"] = {
127570,
177592,
},
["Item - Healing Proc Spellpower"] = {
127573,
},
["Perfezione"] = {
127575,
},
["Ultima Parola"] = {
127577,
},
["Anguria Bomba"] = {
127721,
128520,
},
["Ammaliamento Creatura"] = {
127757,
},
["Avvolto da Ragnatele"] = {
127763,
},
["Potenziamento Kafa Cuor Contento"] = {
127770,
},
["Torta dei Grumyan"] = {
127843,
},
["Barile Estivo dei Birra Calda"] = {
127789,
},
["Barile di Riserva di Birra Furiosa"] = {
127793,
},
["Rapa da Allenamento"] = {
127800,
},
["Spruzzavernice Arancione"] = {
127803,
},
["Cucciolo di Serpe Tonante"] = {
127813,
},
["Grillo Canterino"] = {
127815,
},
["Cucciolo di Gru di Giada"] = {
127816,
},
["Rapa Dipinta"] = {
127819,
128522,
},
["Marmotta da Lancio"] = {
127829,
},
["Aura del Taumaturgo"] = {
127850,
},
["Barile Calciabile"] = {
127864,
},
["Sputacchiera di Shushen"] = {
127874,
},
["Zuppa Deliziosa"] = {
127882,
},
["Sguardo Rovente del Gug"] = {
128018,
},
["Alterazioni Chirurgiche"] = {
129023,
},
["Conchiglia di Gokk'lok"] = {
128150,
},
["Totem dell'Armonia"] = {
128180,
},
["Colpo di Pistola di Nurong"] = {
128191,
},
["Fuoco d'Artificio del Cuore della Serpe"] = {
128227,
128262,
},
["Fuoco d'Artificio della Grande Celebrazione"] = {
128228,
128261,
},
["Fuoco d'Artificio Celestiale"] = {
128229,
128260,
1246888,
},
["Catena per Arma d'Acciaio Vivente"] = {
128286,
131929,
},
["Picnic dei Pandaren"] = {
128321,
},
["Birra degli Sgugga Cattivi"] = {
128290,
},
["Birra a Tripla Fermentazione"] = {
128295,
},
["Birra di Jin Pinta Calda"] = {
128320,
},
["Bevanda Effervescente"] = {
128307,
},
["Acqua Frizzante"] = {
128308,
},
["Lancio Alcolico di Panza Forte"] = {
128327,
},
["Maschera di Ghen-Ghen"] = {
128328,
},
["Evocazione: Lancia da Pesca dei Tuskarr"] = {
128329,
},
["Tazza di Kafa"] = {
128337,
},
["Energia del Vuoto"] = {
1225836,
},
["Lupo Sazio"] = {
128363,
},
["Volpe Sazia"] = {
128364,
},
["Bomba di Ban"] = {
128365,
},
["Cronache di Pesca di Nat"] = {
128366,
},
["Biscotti di Chao"] = {
128367,
},
["Veleno dei Mantid"] = {
128387,
},
["Vegetron 4000"] = {
128507,
},
["Giorno Soleggiato"] = {
128396,
},
["Sputafuoco"] = {
263401,
373272,
397625,
397626,
397627,
},
["Reliquia di Xuen"] = {
128445,
128989,
},
["Ghiandola di Falenian"] = {
128525,
},
["Flamelager Kegwell Despawn Aura"] = {
128529,
},
["Scorte Rubate"] = {
438517,
},
["Ribaltamento"] = {
129339,
},
["Evocazione: Volpottero"] = {
128797,
},
["Velocità del Custode dello Sciame"] = {
128887,
},
["Furia del Bramasangue"] = {
128896,
},
["Apertura Volta Antica"] = {
128908,
},
["Tintura di Sangue di Tigre"] = {
128940,
},
["Portatore della Fiamma"] = {
419127,
},
["Protezioni dei Celestiali"] = {
128988,
},
["Reliquia di Yu'lon"] = {
128990,
},
["Reliquia di Chi-Ji"] = {
128991,
},
["Misurazione Livello di Sha"] = {
129089,
},
["Salto negli Anelli"] = {
129312,
},
["Evocazione: Traguardo"] = {
129337,
129436,
},
["Posizionamento Miele"] = {
129350,
},
["Creazione Spirito dell'Armonia"] = {
129352,
},
["Piazzamento Esplosivo di Wu Kao"] = {
129362,
},
["Catena per Mascotte"] = {
129417,
},
["Ambra Ristoratrice"] = {
129498,
},
["Fenice Cremisi dei Pandaren"] = {
129552,
},
["Runa della Paralisi dei Mogu"] = {
129554,
},
["Semina del Seme di Cactus di Tagliavento"] = {
129623,
},
["Semina del Seme di Foglia Carnivora"] = {
129628,
},
["Mini Bomba di Mana"] = {
129635,
},
["Evocazione: Mortaio per Fuochi d'Artificio"] = {
129694,
},
["Vello d'Oro Principale"] = {
129737,
},
["Fame"] = {
129812,
},
["Melodia del Flauto di Pan"] = {
129836,
},
["Semina del Seme di Fiorsonoro"] = {
129863,
},
["Distrazione di Salyis"] = {
129864,
},
["Tavole di Legno Fragili"] = {
129892,
},
["Tavole di Bambù Fragili"] = {
129893,
},
["Mucchio di Blocchi Fragili"] = {
129894,
},
["Serpe delle Nubi Tonante Maestosa"] = {
129918,
},
["Tigre Cavalcabile Verde degli Shandaren"] = {
129932,
},
["Tigre Cavalcabile Blu degli Shandaren"] = {
129934,
},
["Tigre Cavalcabile Rossa degli Shandaren"] = {
129935,
},
["Semina delle Stregobacche"] = {
129974,
},
["Semina dello Zucchino di Giada"] = {
129976,
},
["Semina del Melone Striato"] = {
129978,
},
["Terracotta Warrior Despawn Aura"] = {
130067,
},
["Whirlwind of Blades Despawn Aura"] = {
130070,
},
["Caprone Cavalcabile Bruno"] = {
130086,
},
["Nuvoletta Rossa"] = {
130092,
},
["Martar Despawn Aura"] = {
130108,
},
["Feverbite Despawn Aura"] = {
130112,
},
["Kidnapped Puppies Despawn Aura"] = {
130119,
},
["Moneta della Fortuna di Scotty"] = {
130121,
},
["Caprone Cavalcabile Bianco"] = {
130137,
},
["Caprone Cavalcabile Nero"] = {
130138,
},
["+10 Competenza in Cucina di Pandaria"] = {
130145,
130147,
},
["Evocazione: Germoglio Tranquillo"] = {
130146,
},
["Tranquil Sprout Despawn Aura"] = {
130156,
},
["Raccolta Albero del Bocciolo Primaverile"] = {
1270358,
},
["Piantumazione Arboscello del Bocciolo Primaverile"] = {
130170,
},
["Attacco Aereo"] = {
130373,
},
["Spararazzi di Nazgrim"] = {
130415,
130871,
},
["Spararazzi di Sully"] = {
130469,
130546,
},
["Quilen Statuette Despawn Aura"] = {
130484,
},
["Manichino Anatomico"] = {
130505,
},
["Spirito della Vita"] = {
130649,
},
["Spirito dell'Acqua"] = {
130650,
},
["Behemoth Ribelle"] = {
130678,
},
["Tentacolo di Giada"] = {
130726,
},
["Caprone Assuefatto al Kafa"] = {
130730,
},
["Trying to Equip Bag"] = {
130747,
},
["Parata Superiore"] = {
130758,
},
["Venus"] = {
130759,
},
["Estinzione Fiamme"] = {
258814,
},
["Rilassato"] = {
415842,
},
["Yak Furioso"] = {
130895,
},
["Figlio di Galeone"] = {
130965,
},
["Possesso Repellente d'Annata"] = {
131063,
},
["Possesso Innaffiatoio"] = {
131064,
},
["Possesso Aratro"] = {
131065,
},
["Lancio Semi di Stregobacca"] = {
131093,
},
["Lancio Semi di Zucchino di Giada"] = {
131094,
},
["Lancio Semi di Melone Striato"] = {
131095,
},
["Morso di Squalo"] = {
268624,
},
["Marchio del Ghepardo"] = {
131151,
},
["Spaventapasseri dei Pandaren"] = {
131171,
},
["Sradicamento"] = {
131187,
},
["Possesso Badile"] = {
131188,
},
["Fuoco d'Artificio a Bocciolo di Giada"] = {
131200,
131258,
},
["Fuoco d'Artificio a Fiore Autunnale"] = {
131210,
131256,
},
["Raccolta Acqua Millenaria"] = {
131230,
},
["Dolcetto Magico per Mascotte"] = {
131307,
},
["Fuoco d'Artificio dell'Alleanza"] = {
131317,
171072,
},
["Fuoco d'Artificio dell'Orda"] = {
131318,
171073,
},
["Chiodatura di Ectoferro per Scudo"] = {
131464,
131928,
},
["TVTB"] = {
131493,
},
["Esilio Incontrollato"] = {
131510,
},
["Fascia di Gusci di Bivalve"] = {
131582,
},
["Evocazione: Signore delle Chele"] = {
131583,
},
["Spirito dell'Acqua dei Pandaren"] = {
131590,
},
["Occhio della Serpe"] = {
131776,
},
["Birrelmo"] = {
131785,
},
["Serpe delle Nubi Tonante di Rubino"] = {
132036,
},
["Fenice Cinerea dei Pandaren"] = {
132117,
},
["Fenice di Smeraldo dei Pandaren"] = {
132118,
},
["Fenice Viola dei Pandaren"] = {
132119,
},
["Reliquia di Guo-Lai"] = {
132278,
},
["Reliquia del Re del Tuono"] = {
132279,
},
["Canzone del Liuto Solare"] = {
132452,
},
["Lancio Pallone Ovale"] = {
132480,
},
["Calcio al Pallone"] = {
132563,
1221338,
},
["Soffio del Fischietto di Lunacupa"] = {
132568,
},
["Falena Imperiale"] = {
132574,
},
["Baco da Seta Imperiale"] = {
132580,
},
["Increased PVP Power (2H PVP Weapon Budget)"] = {
132586,
},
["Sha-dowfiend"] = {
132602,
},
["Frutto Marcio"] = {
132690,
},
["Nono Anniversario di Wow"] = {
132700,
},
["Cucciolo Spettrale"] = {
132759,
},
["Zampalunga di Lunacupa"] = {
132762,
},
["Lame Affilate"] = {
272911,
},
["Lucciola di Lunacupa"] = {
132785,
},
["Evocazione: Ogudei"] = {
132826,
},
["Bomba Appiccicosa"] = {
220931,
},
["Aquilone di Giada dei Pandaren"] = {
133023,
},
["Tubero Energetico"] = {
133024,
},
["Semina del Frammento"] = {
133036,
},
["Teletrasporto d'Emergenza"] = {
466946,
},
["Frammento del Portale di Orgrimmar"] = {
136259,
},
["Frammento del Portale di Roccavento"] = {
136258,
},
["Frammento del Portale di Picco del Tuono"] = {
136257,
},
["Frammento del Portale di Sepulcra"] = {
136256,
},
["Frammento del Portale di Lunargenta"] = {
136253,
},
["Frammento del Portale di Forgiardente"] = {
136255,
},
["Frammento del Portale di Darnassus"] = {
136254,
},
["Frammento del Portale di Exodar"] = {
136252,
},
["Fiamme Instabili"] = {
279899,
},
["Evocazione: Cervo Impilabile"] = {
133371,
},
["Potere Travolgente"] = {
329831,
},
["Ben Equipaggiato"] = {
134104,
},
["Supremazia dell'Orda"] = {
134956,
},
["Supremazia dell'Alleanza"] = {
134946,
},
["Robot Scavatore Modificato"] = {
133476,
},
["Bomba Incendiaria degli Acqualorda"] = {
133505,
},
["Piazzamento Sentinella"] = {
344266,
464277,
},
["Reclutamento Mago"] = {
133574,
133781,
},
["Reclutamento Paladino"] = {
133575,
133782,
},
["Reclutamento Sacerdote"] = {
133577,
133783,
},
["Reclutamento Druido"] = {
133579,
133784,
},
["Reclutamento Guerriero"] = {
133580,
133785,
},
["Reclutamento Ladro"] = {
133581,
133786,
},
["Reclutamento Sciamano"] = {
133582,
133787,
},
["Propellente per Portale: Avamposto di Brillarazzo"] = {
133584,
},
["Propellente per Portale: Orgrimmar"] = {
133585,
},
["Propellente per Portale: Santuario delle Due Lune"] = {
133586,
},
["Banchetto del Presidio del Dominio"] = {
133590,
},
["Item - Attacks Proc Mastery"] = {
133631,
146313,
165825,
},
["Lavoro Manuale"] = {
133632,
},
["Reclutamento Guardie"] = {
133695,
133696,
133697,
133698,
134404,
134405,
},
["Banchetto dell'Approdo del Leone"] = {
133791,
},
["Evocazione Portale: Fuoco Celeste"] = {
133788,
},
["Evocazione Portale: Santuario delle Sette Stelle"] = {
133789,
},
["Evocazione Portale: Roccavento"] = {
133790,
},
["Apertura Tomo"] = {
133806,
},
["Stendardi dell'Alleanza"] = {
134147,
},
["Occhiali a Infrarossi \"Nuovi\" e \"Migliorati\""] = {
133937,
},
["Telecomando Esplosivo Universale"] = {
133955,
},
["Ricordo di Torvaluna"] = {
134013,
140217,
},
["Ricordo di Spinaguzza"] = {
134023,
140216,
},
["Pietra del Ritorno di Vol'jin"] = {
134026,
},
["Ricordo di Landa Fatua"] = {
134039,
140215,
},
["Stendardi dell'Orda"] = {
134141,
},
["Cassa di Roditori"] = {
134142,
134148,
},
["Obelisco dell'Inganno"] = {
134143,
134149,
},
["Altare della Visione Mentale"] = {
134144,
134150,
},
["Robot Scavatori Modificati"] = {
134146,
134151,
},
["Carico per l'Orso"] = {
134155,
},
["Golem dei Cieli"] = {
134359,
139192,
},
["Corrente Discendente"] = {
214340,
},
["Pietra Evolutiva Rara Elementale"] = {
134448,
},
["Pietra Evolutiva Rara Bestiale"] = {
134482,
},
["Pietra Evolutiva Rara Animale"] = {
134484,
},
["Pietra Evolutiva Rara Volante"] = {
134486,
},
["Pietra Evolutiva Rara Magica"] = {
134487,
},
["Pietra Evolutiva Rara Acquatica"] = {
134488,
},
["Pietra Evolutiva Rara Meccanica"] = {
134489,
},
["Pietra Evolutiva Rara Non Morta"] = {
134490,
},
["Pietra Evolutiva Rara Umanoide"] = {
134491,
},
["Pietra Evolutiva Rara Dragoide"] = {
134492,
},
["Pietra Evolutiva Pregiata Elementale"] = {
134494,
},
["Pietra Evolutiva Pregiata Bestiale"] = {
134495,
},
["Pietra Evolutiva Pregiata"] = {
134496,
},
["Pietra Evolutiva Pregiata Volante"] = {
134497,
},
["Pietra Evolutiva Pregiata Magica"] = {
134498,
},
["Pietra Evolutiva Pregiata Acquatica"] = {
134499,
},
["Pietra Evolutiva Pregiata Meccanica"] = {
134501,
},
["Pietra Evolutiva Pregiata Non Morta"] = {
134502,
},
["Pietra Evolutiva Pregiata Umanoide"] = {
134503,
},
["Pietra Evolutiva Pregiata Dragoide"] = {
134504,
},
["Micio Cinereo"] = {
134538,
},
["Destriero del Vento Rapido"] = {
134573,
},
["Pietra Evolutiva Rara"] = {
134644,
},
["Fornitura di Ingredienti del Calderone"] = {
134673,
134684,
134923,
},
["Camuffamento da Kor'kron"] = {
134734,
141886,
},
["Pietra Evolutiva Pregiata Animale"] = {
134761,
},
["Risucchio"] = {
181068,
365614,
},
["Test"] = {
210215,
},
["Memory Wine Scene: Init"] = {
134868,
},
["Travestimento da Grumyan"] = {
134886,
},
["Spirito del Fuoco dei Pandaren"] = {
134892,
},
["Spirito dell'Aria dei Pandaren"] = {
134894,
},
["Spirito della Terra dei Pandaren"] = {
134895,
},
["Risolutezza del Coscritto"] = {
134944,
},
["Addestramento IR:7"] = {
134945,
},
["Tenacia del Grunt"] = {
134953,
},
["Élite Kor'kron"] = {
134954,
},
["Microspia Ben Camuffata"] = {
134970,
},
["Pozione della Potenza del Combattente"] = {
134986,
},
["Pozione della Scaltrezza del Combattente"] = {
134987,
},
["Pozione dell'Abilità del Combattente"] = {
134989,
},
["Decodifica"] = {
134993,
167981,
303556,
},
["Pozione di Cura del Combattente"] = {
134998,
},
["Iniziatore dell'Incorporeità Incompleto"] = {
135002,
},
["Leopardo delle Nevi di Lunacupa a Molla"] = {
135007,
},
["Fiera della Notte di Lunacupa a Molla"] = {
135008,
},
["Puma di Lunacupa a Molla"] = {
135009,
},
["Soluzione Chimica di Kafa Accelerante di Helix"] = {
135011,
},
["Lancio Frutti Marci"] = {
135014,
},
["Drago della Giostra"] = {
135022,
},
["Grifone della Giostra"] = {
135023,
},
["Murloc della Giostra"] = {
135025,
},
["Razzo della Giostra"] = {
135026,
},
["Viverna della Giostra"] = {
135027,
},
["Pozione di Cura Ultra Potente del Combattente"] = {
135081,
},
["Incitamento Amichevole"] = {
135082,
},
["Generatore d'Algoritmi Anti Attacchi"] = {
135088,
},
["Fragore del Tuono"] = {
376238,
},
["Motore a Combustione Esterna"] = {
135149,
},
["Lo Spalmatore"] = {
135156,
},
["Campo di Invisibilità"] = {
156136,
},
["Insetticida Spruzza Via"] = {
135224,
},
["Ragno delle Ossa Gigante"] = {
135254,
},
["Abominio Fungino"] = {
135255,
},
["Signor Bigolo"] = {
135256,
},
["Cucciolo Ricucito"] = {
135257,
},
["Araldo delle Fiamme"] = {
135258,
},
["Imp del Nucleo Infuocato"] = {
135259,
},
["Nucleo di Pietra Cinerea"] = {
135261,
},
["Cucciolo Indomito"] = {
135263,
},
["Crominius"] = {
135264,
},
["Draconide dell'Artiglio della Morte"] = {
135265,
},
["Globulo di Viscidus"] = {
135266,
},
["Idolo Anubisath"] = {
135267,
},
["Mini Disfamenti"] = {
135268,
},
["Riempimento Secchio"] = {
421030,
},
["Lacrima dei Sin'dorei"] = {
135330,
},
["Bottigliata"] = {
135376,
},
["Polvere del Sonno Incantata"] = {
135388,
},
["Grifone Grande Corazzato"] = {
135416,
},
["Viverna Grande Corazzata"] = {
135418,
},
["Folgore del Telecomando Riconfigurato"] = {
135422,
},
["Lancio Mela Marcia"] = {
135445,
},
["Lancio Anguria Marcia"] = {
135446,
},
["Lancio Banana Marcia"] = {
135447,
},
["Lancio Esplosivo Instabile"] = {
135458,
},
["Giochi Mentali"] = {
440339,
},
["Bomba Fulminante"] = {
257531,
},
["Pierre"] = {
138824,
139196,
},
["Grand'Encomio dei Lancialenza"] = {
135704,
},
["Laborer's Tool Boss Emote"] = {
135708,
},
["Grand'Encomio dell'Operazione Baluardo"] = {
135710,
},
["Grand'Encomio dell'Offensiva del Dominio"] = {
135711,
},
["Grand'Encomio dei Raminghi della Sapienza"] = {
135712,
},
["Grand'Encomio dell'Ordine della Serpe delle Nubi"] = {
135713,
},
["Grand'Encomio dei Coltivatori"] = {
135714,
},
["Grand'Encomio degli Shandaren"] = {
135715,
},
["Grand'Encomio dei Venerabili Celestiali"] = {
135716,
},
["Grand'Encomio del Loto Dorato"] = {
135717,
},
["Grand'Encomio dei Klaxxi"] = {
135719,
},
["Battle Rations Boss Emote"] = {
135721,
},
["Brittle Roots Boss Emote"] = {
135724,
},
["Jungle Hops Boss Emote"] = {
135729,
},
["Krasari Iron Boss Emote"] = {
135736,
},
["Liquid Fire Boss Emote"] = {
135740,
},
["Meaty Haunch Boss Emote"] = {
135744,
},
["Misplaced Keg Boss Emote"] = {
135747,
},
["Snake Oil Boss Emote"] = {
135751,
},
["Spirit-Kissed Water Boss Emote"] = {
135756,
},
["Unexploded Cannonball Boss Emote"] = {
135761,
},
["Adorned Sceptre Boss Emote"] = {
135765,
},
["Soggy Journal Boss Emote"] = {
135768,
},
["Inevitabilità"] = {
278683,
},
["Scavo"] = {
370349,
455799,
},
["Evocazione: Fennie"] = {
135912,
},
["Spuntini per Parassiti di Ella"] = {
135935,
},
["Ago e Filo"] = {
136083,
},
["Percezione Debolezza"] = {
136084,
},
["Protezione del Vapore"] = {
136085,
},
["Grazia dell'Arciere"] = {
136086,
},
["Cuore Caldo"] = {
136087,
},
["Mira Sanguinaria"] = {
136088,
175633,
},
["Vista Arcana"] = {
136089,
},
["Spirito del Curatore"] = {
136090,
},
["Valore Potente"] = {
136091,
},
["Resistenza Superiore"] = {
136092,
},
["Invito Macchiato di Sangue"] = {
136149,
},
["Grifone Grande"] = {
136163,
},
["Viverna Grande"] = {
136164,
},
["Wrathion - OCL - Add Prismatic Socket Effect"] = {
136213,
},
["Urlacieli Corazzato"] = {
136400,
},
["Metamorfosi: Caprone"] = {
136426,
},
["Prole di Horridon"] = {
136471,
},
["Grimorio Vorticoso"] = {
136484,
},
["Destriero dell'Oltretomba"] = {
136505,
},
["Portale Oscuro"] = {
136508,
},
["Cilindro di Lunacupa"] = {
136583,
},
["Cappello da Pesca di Lunacupa"] = {
136600,
},
["Rubanima"] = {
166353,
},
["Emancipazione Arcana"] = {
136798,
},
["Incanto di Gura"] = {
136909,
},
["Lancio dello Strisciatore"] = {
136950,
},
["Cristallo Risonante"] = {
136970,
147055,
},
["Fulmine Concentrato"] = {
215630,
},
["Maschera Spiritica"] = {
245469,
},
["Moganite Carica"] = {
137257,
},
["Panda Rosso"] = {
137568,
},
["Sabbia Vivente"] = {
137977,
},
["Mappa Stellare"] = {
177938,
},
["Esecuzione Rituale"] = {
423935,
423936,
423937,
},
["Aspirazione"] = {
138072,
324003,
363374,
1244510,
1245248,
},
["Microsentinella dei Predatori"] = {
138082,
},
["Mordirotule Zandalari"] = {
138087,
},
["Incanto di Haqin"] = {
138110,
},
["Figlio dell'Animus"] = {
138161,
},
["Sacca del Sopravvissuto"] = {
138215,
},
["Purificatore"] = {
300990,
},
["Istrice Spettrale"] = {
138285,
},
["Piccolo Cornofurente"] = {
138287,
},
["Alter Item Test"] = {
138369,
},
["Panda del Sole"] = {
138380,
},
["Panda delle Nevi"] = {
138381,
},
["Panda di Montagna"] = {
138382,
},
["Fregio degli Shandaren Rubato"] = {
138417,
},
["Fregio dei Klaxxi Rubato"] = {
138418,
},
["Fregio dei Venerabili Celestiali Rubato"] = {
138419,
},
["Fregio del Loto Dorato Rubato"] = {
138420,
},
["Cornofurente Primordiale di Cobalto"] = {
138423,
},
["Cornofurente Primordiale d'Ambra"] = {
138424,
},
["Cornofurente Primordiale d'Ardesia"] = {
138425,
},
["Cornofurente Primordiale di Giada"] = {
138426,
},
["Antica Conoscenza degli Zandalari"] = {
138430,
},
["Lancio Rete"] = {
298559,
343565,
385850,
},
["Altalena Basculante"] = {
144399,
},
["Incanto di Deng"] = {
138487,
},
["Rare Drop Tracking Quest"] = {
138545,
},
["Teletrasporto: Arena dei Combattenti"] = {
139432,
},
["Raptor Primordiale Bianco"] = {
138640,
},
["Raptor Primordiale Rosso"] = {
138641,
},
["Raptor Primordiale Nero"] = {
138642,
},
["Raptor Primordiale Verde"] = {
138643,
},
["Lingotto d'Acciaio Fulminante"] = {
138646,
},
["Rare Ritual Stone Flagquest, OnLoot"] = {
138670,
},
["Camuffamento da Cornofurente"] = {
138686,
},
["Sangue Vitale"] = {
138724,
295078,
295165,
},
["Cambio Tattico"] = {
138728,
},
["Item - Proc Stacking Intellect"] = {
138790,
},
["Cornofurente Pigmeo"] = {
138825,
},
["Item - Proc Mana Per Time"] = {
138849,
},
["Item - Proc Mastery On Dodge"] = {
138865,
},
["Ascia Planare Affilata Perfezionata"] = {
138876,
},
["Luna Crescente Perfezionata"] = {
138877,
},
["Pugno del Drago Perfezionato"] = {
138882,
},
["Eco della Tempesta Perfezionata"] = {
138883,
},
["Guardiafuoco Perfezionata"] = {
138888,
},
["Lama Cuor di Leone Perfezionata"] = {
138889,
},
["Item - Proc Haste"] = {
138894,
177090,
177104,
},
["Prole di G'nathus"] = {
138913,
},
["Item - Proc Absorb"] = {
138924,
},
["Scudo degli Zandalari"] = {
138925,
},
["Essenza Bruciante"] = {
138927,
},
["Item - Attacks Proc Agility and Voodoo Gnomes"] = {
138939,
},
["Item - Proc Charges For Strength Transform"] = {
138957,
},
["Item - Spell Damage Proc 100% Critical Strike"] = {
138964,
},
["Item - Proc Charges For Use Absorb"] = {
138968,
},
["Item - Proc Heal Below 35%"] = {
138972,
},
["Barriera d'Anima"] = {
138979,
},
["Item - Attacks Proc Highest Rating"] = {
139116,
},
["Item - Crits Proc Intellect"] = {
139134,
},
["Cucciolo di Ji-Kun"] = {
139148,
},
["Cornofurente Giovane"] = {
139153,
},
["Item - Crits Proc Stacking Crit"] = {
139171,
},
["Fonte d'Energia Peculiare di Jard"] = {
139176,
143743,
},
["Esilio Eterno"] = {
228196,
},
["Item - Proc Charges For Smart Heal"] = {
139190,
},
["Frigorifero Avanzato"] = {
139197,
},
["Apertura Porta"] = {
139274,
163381,
},
["Carpa Rossa Piccina"] = {
139361,
},
["Carpa Blu Piccina"] = {
139362,
},
["Carpa Verde Piccina"] = {
139363,
},
["Carpa Bianca Piccina"] = {
139365,
},
["Serpe delle Nubi del Gladiatore Malevolo"] = {
139407,
},
["Teletrasporto: Club dei Combattenti di Bizmo"] = {
139437,
},
["Serpe delle Nubi Tonante di Cobalto"] = {
139442,
},
["Tempesta di Meteore"] = {
432402,
433358,
},
["Grinfia di Ji-Kun"] = {
139448,
},
["Propellente Arcano"] = {
139459,
},
["Polvere del Sonno"] = {
139488,
},
["Apertura Porta Antica"] = {
139489,
},
["Trappola della Runa del Gelo"] = {
139490,
},
["Pozione dei Passi Leggeri"] = {
139492,
},
["Sasso Comune"] = {
139495,
},
["Lancia da Pesca dei Lamalercia"] = {
139505,
},
["Alacremisi Corazzato"] = {
139595,
},
["Distruzione Collettore di Mana"] = {
139603,
},
["Incanta Arma - Tirannia Gloriosa"] = {
139631,
},
["Incanto di Vu"] = {
139657,
},
["Distruzione Focus di Mana"] = {
139736,
},
["Tranciacaviglie Zandalari"] = {
139932,
},
["Falciapiedi Zandalari"] = {
139933,
},
["Mordidita Zandalari"] = {
139934,
},
["Lancio Semi di Fiorsonoro"] = {
139975,
},
["Lancio Semi di Radiserpe"] = {
139977,
},
["Lancio Semi di Enigma"] = {
139978,
},
["Lancio Semi di Magibulbo"] = {
139981,
},
["Lancio Semi di Cactus di Tagliavento"] = {
139983,
},
["Lancio Semi di Foglia Carnivora"] = {
139986,
},
["Magnificenza del Cuoio"] = {
140040,
},
["Magnificenza delle Scaglie"] = {
140041,
},
["Cuore della Serpe"] = {
140050,
},
["Diamante Primordiale"] = {
140060,
},
["Fregio della Furia dei Predatori del Sole"] = {
140143,
},
["Fregio Superiore della Furia dei Predatori del Sole"] = {
140144,
},
["Fregio della Rivalsa del Kirin Tor"] = {
140145,
},
["Fregio Superiore della Rivalsa del Kirin Tor"] = {
140147,
},
["Fregio dell'Avanzata degli Shandaren"] = {
140152,
},
["Apertura Tesoro Ritrovato"] = {
140156,
},
["Evocazione: Immagine di Irathion"] = {
140195,
},
["Grand'Encomio della Rivalsa del Kirin Tor"] = {
140226,
},
["Grand'Encomio della Furia dei Predatori del Sole"] = {
140228,
},
["Grand'Encomio dell'Avanzata degli Shandaren"] = {
140235,
},
["Cornofurente Primordiale Dorato"] = {
140249,
},
["Cornofurente Primordiale Cremisi"] = {
140250,
},
["Faro del Kirin Tor"] = {
140295,
},
["Faro dei Predatori del Sole"] = {
140300,
},
["Barile di Birra"] = {
422465,
},
["Stendardo della Rivalsa del Kirin Tor"] = {
140365,
},
["Stendardo della Furia dei Predatori del Sole"] = {
140370,
},
["Ritorno"] = {
292764,
},
["Creazione Minerale di Ectoferro"] = {
141363,
},
["Creazione Kyparite"] = {
141406,
},
["Piccolo Lupo Cattivo"] = {
141433,
},
["Custode del Serraglio"] = {
141434,
},
["Abissale dello Spaziofatuo"] = {
141435,
},
["Plasmamaree"] = {
141436,
},
["Ondina Corrotta"] = {
141437,
},
["Inseguitore Spiraguzza"] = {
141446,
},
["Razziatore Tascabile"] = {
141447,
},
["Invocatore del Vuoto Minore"] = {
141448,
},
["Cucciolo di Dragofalco Fenice"] = {
141449,
},
["Tito"] = {
141450,
},
["Imp Demoniaco"] = {
141451,
},
["Evaporazione"] = {
147971,
},
["Arma"] = {
423956,
423957,
423958,
423959,
423960,
},
["Creazione Papavero"] = {
141657,
},
["Creazione Erbaseta"] = {
141658,
},
["Creazione Giglio della Neve"] = {
141659,
},
["Creazione Fungo del Folle"] = {
141660,
},
["Creazione Erba Sconsacrata"] = {
141661,
},
["Rabbia Primordiale"] = {
289520,
},
["Gahz'rooki"] = {
141789,
},
["Infusione Armatura - Cintura"] = {
141843,
},
["Scienziato Pazzo"] = {
433079,
},
["Infusione Armatura - Pettorale Corazzato"] = {
141861,
},
["Infusione Armatura - Stivali"] = {
141863,
},
["Infusione Armatura - Guanti"] = {
141864,
},
["Infusione Armatura - Elmo"] = {
141865,
},
["Infusione Armatura - Gambiere"] = {
141866,
},
["Infusione Armatura - Spallacci"] = {
141867,
},
["Riduttore Corporeo"] = {
141917,
},
["Rivelazione Colori"] = {
141930,
},
["Doppio Uno"] = {
275846,
},
["Tamburi Spirituali di Sen'jin"] = {
141970,
},
["Fluido Vivente"] = {
142028,
},
["Orrore Viscoso"] = {
142029,
},
["Fecciola"] = {
142030,
},
["Destriero di Hearthstone"] = {
142073,
},
["5.3 Heroic Scenario Loot"] = {
142116,
},
["Integratore Inferiore"] = {
142204,
},
["Campione dei Combattenti"] = {
143625,
},
["Val'kyr Impura"] = {
1294046,
},
["Dragofalco Corazzato Rosso"] = {
142266,
},
["Gonfiore da Orobirra"] = {
142278,
},
["Sparageyser degli Shandaren"] = {
142325,
},
["Controllo Jerry"] = {
142372,
},
["Otto"] = {
376873,
},
["5.3 Scenario - Heroic - Push Loot"] = {
142397,
},
["Incanta Arma - Acciaio Danzante Sanguinario"] = {
142468,
},
["Incanta Arma - Spirito della Conquista"] = {
142469,
},
["Dragofalco Corazzato Blu"] = {
142478,
},
["Carovana Ambulante del Custode del Focolare"] = {
142515,
},
["Mushan Massiccio dei Combattenti"] = {
142641,
},
["Nova"] = {
1272755,
},
["Drago Fatato Incantato"] = {
142878,
},
["Antico Fiorente"] = {
142880,
},
["5.3 Scenario - Heroic - Push Loot (Guaranteed Loot)"] = {
142901,
},
["Palo di Ferro per Cavalli"] = {
142905,
},
["Destriero Spettrale di Ferro"] = {
142910,
},
["Stendardo da Battaglia dei Lanciascura"] = {
142915,
},
["Flauto di Xan'tish"] = {
142917,
},
["Tubo della Pioggia"] = {
142920,
},
["Posizionamento Cassa di Rifornimenti"] = {
142933,
},
["Tessuto Celestiale e Sue Applicazioni"] = {
143626,
},
["Zeradar"] = {
143637,
},
["Pelle Magnifica Indurita e Sue Applicazioni"] = {
143644,
},
["Lingotto di Trillio Bilanciato e Sue Applicazioni"] = {
143646,
},
["Lancio Torcia della Fiamma Selvaggia"] = {
143654,
},
["Canagliabot"] = {
143703,
143714,
},
["Crafty"] = {
143732,
},
["Pira Funeraria"] = {
447565,
447567,
},
["Thunderlord Cache Quest Credit"] = {
143926,
},
["Propagazione"] = {
146136,
148233,
},
["Acqua Rigenerativa"] = {
405097,
},
["Riconoscimento"] = {
303522,
},
["Orgoglio"] = {
166361,
},
["Marchio dell'Arroganza"] = {
429241,
436461,
},
["Quest - Default Interact Objective Placement Visual State"] = {
144373,
},
["Spaccarocce"] = {
405075,
},
["Difesa Sprezzante"] = {
335582,
},
["Zannina"] = {
144761,
},
["Manto di Zannastrale"] = {
144787,
},
["Guardiano Quilen"] = {
435115,
},
["Araldo della Morte"] = {
413750,
},
["Zuppa di Spaghetti di Riso"] = {
149026,
},
["Zuppa di Spaghetti di Riso del Drago"] = {
144959,
},
["Zuppa di Spaghetti di Riso del Tesoro"] = {
144960,
},
["Kit per Carretto degli Spaghetti"] = {
145038,
},
["Kit per Carretto degli Spaghetti del Drago"] = {
145061,
},
["Kit per Carretto degli Spaghetti del Tesoro"] = {
145062,
},
["Carretto degli Spaghetti"] = {
145166,
},
["Carretto degli Spaghetti del Drago"] = {
145169,
},
["Carretto degli Spaghetti del Tesoro"] = {
145196,
},
["Zannastrale"] = {
145133,
},
["Kit per Gran Carretto degli Spaghetti"] = {
145167,
},
["Kit per Gran Carretto degli Spaghetti del Drago"] = {
145170,
},
["Kit per Gran Carretto degli Spaghetti del Tesoro"] = {
145197,
},
["Aspetto di Zannastrale"] = {
145255,
},
["Fette di Pomo d'Oro Marinato"] = {
145305,
},
["Zuppa di Boccioli Speziati"] = {
145307,
},
["Gelato al Mango"] = {
145308,
},
["Delizia del Contadino"] = {
145309,
},
["Fungoli Ripieni"] = {
145310,
},
["Omelette Morbida con Piume Setose"] = {
145311,
},
["Raccolta Birra"] = {
145333,
},
["Chiamata delle Nebbie"] = {
145430,
},
["Xu-Fu, Cucciolo di Xuen"] = {
145696,
},
["Chi-Chi, Prole di Chi-Ji"] = {
145697,
},
["Yu'la, Stirpe di Yu'lon"] = {
145698,
},
["Zao, Figlio di Niuzao"] = {
145699,
},
["Glifo - Angeli"] = {
148275,
},
["Pergamena della Resurrezione"] = {
442201,
},
["Item - Attacks Proc Intellect"] = {
146047,
148898,
148907,
},
["Vigore di Niuzao"] = {
146193,
},
["Raffica di Xuen"] = {
146195,
},
["Essenza di Yu'lon"] = {
146197,
440836,
},
["Spirito di Chi-Ji"] = {
146199,
},
["Item - Spells Proc Crit"] = {
146219,
},
["Creazione Cintura"] = {
146236,
146259,
146268,
146276,
168682,
168705,
168718,
168731,
168744,
168757,
181719,
185216,
187906,
187918,
187926,
187934,
240417,
242854,
252887,
254631,
254632,
254633,
254778,
294412,
400676,
421766,
469455,
},
["Creazione Stivali"] = {
146237,
146260,
146269,
146277,
168687,
168710,
168723,
168736,
168749,
168762,
181720,
185210,
187901,
187913,
187921,
187929,
240413,
242855,
252884,
254624,
254625,
254626,
254780,
294416,
400678,
421756,
469460,
},
["Creazione Corazza"] = {
146238,
146261,
146270,
168688,
168711,
168724,
168737,
168750,
168763,
181722,
185209,
187900,
187912,
187920,
187928,
240412,
242856,
252891,
254641,
254642,
254645,
254775,
400668,
421761,
},
["Creazione Guanti"] = {
146239,
146263,
146271,
146279,
168115,
168686,
168709,
168722,
168735,
168748,
168761,
181724,
185212,
187902,
187914,
187922,
187930,
240422,
242858,
252889,
254634,
254635,
254636,
254777,
294406,
400682,
421758,
469459,
},
["Creazione Elmo"] = {
146240,
146264,
146272,
146280,
168685,
168708,
168721,
168734,
168747,
168760,
181725,
185213,
187903,
187915,
187923,
187931,
240414,
242859,
252895,
254646,
254648,
254649,
254783,
400665,
421763,
469458,
},
["Creazione Gambiere"] = {
146241,
146265,
146273,
146281,
400671,
421764,
},
["Creazione Spallacci"] = {
146242,
146266,
146274,
146282,
168683,
168706,
168719,
168732,
168745,
168758,
181731,
185215,
187905,
187917,
187925,
187933,
189834,
240416,
242863,
252893,
254637,
254638,
254639,
254773,
400673,
421765,
469456,
},
["Creazione Bracciali"] = {
146243,
146267,
146275,
146283,
168084,
168712,
168725,
168738,
168751,
168764,
181721,
185205,
187899,
187911,
187919,
187927,
240411,
242842,
252890,
254617,
254622,
254623,
254776,
294418,
400674,
421760,
469454,
},
["Creazione Anello"] = {
146244,
168103,
168681,
168704,
168717,
168730,
168743,
168756,
181730,
185217,
187907,
240418,
242862,
252883,
254781,
400686,
421773,
},
["Creazione Mantello"] = {
146246,
168679,
168702,
168715,
168728,
168741,
168754,
181723,
185219,
187909,
240420,
242857,
252892,
254774,
294408,
400684,
421753,
},
["Creazione Vesti"] = {
146278,
},
["Item - Proc Critical Strike"] = {
146286,
177071,
},
["Contemplazione Interiore"] = {
146323,
},
["Manovre Difensive"] = {
146344,
},
["Raccolta Grano"] = {
146349,
},
["Tatticismo"] = {
146395,
},
["Inizio Lavoro"] = {
460922,
1224372,
},
["Essenza di Irathion"] = {
146428,
},
["Tamburi della Rabbia"] = {
146555,
146613,
},
["Chiave Universale"] = {
146589,
1237238,
},
["Esplosione Arcuata"] = {
389082,
},
["Shadowmoonwell: Quest Completion"] = {
146611,
},
["Fiera da Guerra Malvagia Kaldorei"] = {
146615,
},
["Cavallo da Guerra Scheletrico Malvagio"] = {
146622,
},
["Medaglione della Tenacia Artigianale del Gladiatore Malevolo"] = {
146638,
},
["Glifo - Scheletro"] = {
148266,
},
["Glifo - Evaporazione"] = {
148271,
},
["Totem del Vuoto"] = {
176274,
},
["Sferzata del Vuoto"] = {
317290,
},
["Trappola per l'Anima di Gul'dan"] = {
146915,
},
["Elisir della Saggezza Duraturo"] = {
146939,
},
["Glifo - Colonna di Luce"] = {
148274,
},
["Glifo - Mastro d'Armi"] = {
148292,
},
["Glifo - Elementale Indomabile"] = {
148270,
},
["Forgiatura Trappola"] = {
147002,
},
["Glifo - Inno Ispirato"] = {
148278,
},
["Brillo"] = {
147124,
},
["Libro delle Ere"] = {
147226,
},
["Saggezza delle Ere"] = {
243877,
},
["Protezione Spirituale"] = {
1294330,
},
["Fermezza di Niuzao"] = {
440838,
},
["Avvio Sfida"] = {
147286,
},
["Piuma Ariosa"] = {
148521,
},
["Fardello dell'Eternità"] = {
147343,
},
["Mastro d'Armi"] = {
148114,
},
["Elisir degli Spiriti Erranti"] = {
147412,
},
["Amante della Natura"] = {
147420,
},
["Creazione Elmo di Classe"] = {
147433,
147434,
147435,
},
["Rugiada del Mattino Eterno"] = {
147476,
},
["Corvotonante"] = {
147595,
},
["Apertura Cassa d'Armature"] = {
147597,
148099,
148103,
148104,
},
["Sacchettino di Monete Senza Tempo"] = {
147598,
},
["Apertura Tesoro Sommerso"] = {
147604,
},
["Elmetto da Sgobbone Maledetto"] = {
147643,
},
["Pioggia di Rane"] = {
147709,
},
["Testa Mozzata di Scagliacremisi"] = {
147728,
},
["Glifo - Spirito Sha"] = {
148276,
},
["Glifo - Raptor Spirituali"] = {
148281,
},
["Glifo - Presenze Ancestrali"] = {
148282,
},
["Scheletro"] = {
147963,
},
["Elementale Indomabile"] = {
147970,
},
["Colonna di Luce"] = {
147974,
},
["Fermatempo di Bronzo"] = {
147985,
147988,
},
["Evocazione: Nave Fantasma Vazuvius"] = {
148026,
},
["Spiritello Fogliacinerea"] = {
148046,
},
["Cucciolo di Gru Azzurra"] = {
148047,
},
["Robobomba di Miccianera"] = {
148049,
},
["Goccia di Rubino"] = {
148050,
},
["Tarassaco Giocherellone"] = {
148051,
},
["Cucciolo di Serpente della Morte"] = {
148052,
},
["Lacrima di Y'shaarj"] = {
148058,
},
["Shaolino Viscido"] = {
148059,
},
["Danzatore Giadanube"] = {
148060,
},
["Kovok"] = {
148061,
},
["Fiamma Inquietante"] = {
148062,
},
["Elementale Alcolico Puzzolente"] = {
148063,
},
["Granchio Spinartiglio"] = {
148066,
},
["Ranetta Famelica"] = {
148067,
},
["Spirito Sha"] = {
148071,
},
["Inno Ispirato"] = {
148074,
},
["Raptor Spirituali"] = {
148079,
},
["Presenze Ancestrali"] = {
148080,
},
["Evocazione: Elmion Elementale"] = {
148118,
},
["\"Elegantone\""] = {
148206,
},
["Consumo Squisito Manicaretto Ogre"] = {
148238,
},
["\"Piccola Principessa\""] = {
148244,
},
["\"Temibile Pirata\""] = {
148245,
},
["Grande Fiocco Rosa"] = {
148246,
},
["Maschera della Rabbia"] = {
148361,
},
["Maschera della Paura"] = {
148366,
},
["Maschera dell'Odio"] = {
148367,
},
["Maschera della Violenza"] = {
148368,
},
["Difensore Celestiale"] = {
149228,
},
["Babbo"] = {
148373,
},
["Incensiere dell'Agonia Eterna"] = {
148385,
},
["Cenere Nera"] = {
148386,
},
["Cenere Bianca"] = {
148388,
},
["Prole di Galakras"] = {
148392,
},
["Lupo da Guerra Kor'kron"] = {
148396,
},
["Mastodonte Kor'kron"] = {
148417,
},
["Istrice Vendicativa"] = {
148427,
},
["Mushan Mantocinereo"] = {
148428,
},
["Giuramento del Guardiano del Fuoco"] = {
148429,
},
["Venti del Tempo"] = {
148446,
},
["Serpe delle Nubi Tonante d'Onice"] = {
148476,
},
["Nebbia di Giada"] = {
148523,
},
["Erba Debolmente Luminosa"] = {
148525,
},
["Seta Appiccicosa"] = {
148526,
},
["Brulicatore Gu'chi"] = {
148527,
},
["Guscio di Frettolino"] = {
148528,
},
["Ballata del Vecchio Marinaio Senza Tempo"] = {
148529,
},
["Istrice Armonioso"] = {
148530,
},
["Parola Ardente di Ordos"] = {
148533,
},
["Rintocco di Morte degli Ordon"] = {
148534,
},
["Fiamma Cadente"] = {
148537,
},
["Pugnali della Fiamma Nera"] = {
148538,
},
["Tempesta di Neve"] = {
341821,
},
["Pietra della Pioggia"] = {
148547,
},
["Pietra della Tempesta"] = {
148548,
},
["Pietra della Cenere"] = {
148549,
},
["Pietra del Vespro"] = {
148550,
},
["Spirito di Giadafulgida"] = {
148552,
},
["Fornace Eterna"] = {
148553,
},
["Strane Spore"] = {
148554,
},
["Muschio d'Oro"] = {
148558,
},
["Grog Spettrale"] = {
148565,
},
["Piccolo Aiutante Putrido"] = {
148567,
},
["Utilizzo Telecomando dell'Aeroplano Radiocomandato"] = {
148577,
},
["Going Undercover: Force Reaction"] = {
148593,
},
["Barnacle Crew Despawn Aura"] = {
148596,
},
["Evocazione: Ciurma del Cirripede"] = {
148597,
},
["Serpe delle Nubi del Gladiatore Tirannico"] = {
148618,
},
["Serpe delle Nubi del Gladiatore Temibile"] = {
148619,
},
["Serpe delle Nubi del Gladiatore Orgoglioso"] = {
148620,
},
["Nucleo Cauterizzante"] = {
148623,
},
["Mushan Mantocinereo Furioso"] = {
148626,
},
["Segnale di Pericolo"] = {
148627,
},
["Lanterna Volante"] = {
148684,
},
["Evocazione: Mastro Birraio Spettrale"] = {
148732,
},
["Evocazione: Adepto dell'Impeto Spettrale"] = {
148733,
},
["Evocazione: Adepto del Misticismo Spettrale"] = {
148734,
},
["Creazione Lavalliere"] = {
148740,
},
["Tutti per Uno"] = {
271546,
},
["Creazione Curio"] = {
148746,
},
["Aliante Dorato"] = {
148773,
},
["Force Cast - Journal 1 Response"] = {
148863,
},
["Force Cast - Journal 2 Response"] = {
148864,
},
["Force Cast - Journal 3 Response"] = {
148866,
},
["Scintille"] = {
219574,
},
["Item - Heals Proc Intellect"] = {
148909,
},
["Coraggio"] = {
345743,
},
["Consumo Birra Arzilla"] = {
305441,
},
["Rilevamento Pericoli - Salto"] = {
149013,
},
["Slancio Pericoloso"] = {
149018,
},
["Evocazione: Cuore di Fernus"] = {
149073,
},
["Creazione Cristallo Sha"] = {
149087,
},
["Sacca della Saggezza Duratura"] = {
149222,
},
["Sacca Enorme della Saggezza Duratura"] = {
149223,
},
["Vision of Time Scene 1"] = {
149370,
},
["Vision of Time Scene 2"] = {
149371,
},
["Vision of Time Scene 3"] = {
149372,
},
["Vision of Time Scene 4"] = {
149373,
},
["Vision of Time Scene 5"] = {
149374,
},
["Vision of Time Scene 6"] = {
149375,
},
["Sabotaggio Cannone"] = {
149517,
},
["Corsa"] = {
149821,
},
["Cucciolo d'Alterac"] = {
149787,
},
["Bengala di D'kaan"] = {
149791,
},
["Foskillotto"] = {
149792,
},
["Ascia di Garloc"] = {
149797,
},
["Ippogrifo di Smeraldo"] = {
149801,
},
["Goblin Predone"] = {
149810,
},
["Ali d'Acqua"] = {
149855,
},
["Lama di Kroga"] = {
149882,
},
["Martello di Rakish"] = {
149926,
},
["Assorbimento Danni - Aumento di Velocità"] = {
149935,
},
["Far From Invulnerable: Garloc's Axe Picked Up"] = {
150065,
},
["Far From Invulnerable: Kroga's Blade Picked Up"] = {
150066,
},
["Make Powerup Near Mineral Nodes"] = {
150081,
},
["Far From Invulnerable: Rakish's Hammer Picked Up"] = {
150093,
},
["Cancel Aura"] = {
272922,
},
["Rampino degli Spaccatuono"] = {
150258,
},
["Sigillo di Karabor"] = {
150317,
},
["OnDamage Proc Detector"] = {
150355,
},
["Assorbimento Fiamme"] = {
232498,
},
["Spirito di Fuocofuria"] = {
150806,
},
["QA Test Spell -  [DNT]"] = {
150808,
},
["Prigione del Vuoto"] = {
181098,
},
["Spruzzamento Cinghiale"] = {
150916,
},
["Power Lobber Missile - Tripwire"] = {
150929,
},
["Toccato dal Vuoto"] = {
1264426,
},
["Raggio del Cristallo di Mellosite"] = {
151050,
151536,
151724,
},
["10° Anniversario di WoW"] = {
150986,
},
["Vincolamento Talismani"] = {
151085,
},
["Amputazione"] = {
162618,
},
["Uovo Vuoto"] = {
456505,
},
["Vincolo Elementale"] = {
399242,
400128,
},
["Anime Vincolate"] = {
288802,
},
["Teletrasporto: Miniere dei Magliorosso"] = {
151895,
},
["Adattamento"] = {
274072,
336135,
},
["Sabotaggio Macchina da Guerra"] = {
152324,
},
["Iceberg Galleggiante di Bipsi"] = {
152421,
},
["Armi dell'Orda di Ferro"] = {
152666,
152675,
},
["Send Event"] = {
222304,
222429,
222435,
225475,
225483,
225490,
228544,
234832,
},
["Rapimento del Gronn di Ferro"] = {
152823,
},
["Potenziamento al Lazo"] = {
316043,
},
["Attivazione Ordigno"] = {
152958,
156075,
},
["RRP Test Spell"] = {
153061,
193616,
},
["Aculeo della Morte"] = {
354731,
364926,
},
["Piume Strappate"] = {
370150,
},
["Evocazione: Antenati"] = {
1264356,
},
["Aura"] = {
425472,
},
["Razziacieli di Ferro"] = {
153489,
},
["Rinforzo Armatura"] = {
153674,
},
["Creazione Minerale di Ferro Draenoriano"] = {
153702,
},
["Creazione Minerale d'Argento"] = {
153811,
},
["Creazione Minerale di Stagno"] = {
153812,
},
["Creazione Minerale d'Oro"] = {
153813,
},
["Creazione Minerale di Ferro"] = {
153814,
},
["Creazione Minerale di Torio"] = {
153815,
},
["Creazione Minerale di Verargento"] = {
153816,
},
["Creazione Minerale di Mithril"] = {
153817,
},
["Creazione Minerale di Vilferro"] = {
153818,
},
["Creazione Minerale d'Adamantite"] = {
153819,
},
["Creazione Minerale d'Eternio"] = {
153820,
},
["Creazione Minerale di Korio"] = {
153821,
},
["Creazione Minerale di Cobalto"] = {
153822,
},
["Creazione Minerale di Saronite"] = {
153823,
},
["Creazione Minerale d'Obsidio"] = {
153824,
},
["Creazione Minerale d'Elementio"] = {
153825,
},
["Creazione Minerale di Pirite"] = {
153826,
},
["Granata Appiccicosa"] = {
168655,
},
["Creazione Lingua di Vipera"] = {
153838,
},
["Creazione Lichene Antico"] = {
153839,
},
["Creazione Velo di Azshara"] = {
153841,
},
["Creazione Erbacieca"] = {
153842,
},
["Creazione Grandespina"] = {
153843,
},
["Creazione Erbalivida"] = {
153844,
},
["Creazione Sbocciacenere"] = {
153845,
},
["Creazione Ortica Contorta"] = {
153846,
},
["Creazione Dente di Drago"] = {
153847,
},
["Creazione Foglia Onirica"] = {
153848,
},
["Creazione Gloria d'Oro"] = {
153849,
},
["Creazione Bulboterro"] = {
153850,
},
["Creazione Foglia Eterea"] = {
153851,
},
["Creazione Erbavile"] = {
153852,
},
["Creazione Fogliafiamma"] = {
153853,
},
["Creazione Sbocciafuoco"] = {
153854,
},
["Creazione Fungo Fantasma"] = {
153855,
},
["Creazione Trifoglio d'Oro"] = {
153856,
},
["Creazione Sansam Dorato"] = {
153857,
},
["Creazione Orospino"] = {
153858,
},
["Creazione Muschio di Tomba"] = {
153859,
},
["Creazione Sangue di Grommash"] = {
153860,
},
["Creazione Cuorfiorito"] = {
153861,
},
["Creazione Corolla Invernale"] = {
153862,
},
["Creazione Gelaspina"] = {
153863,
},
["Creazione Ciuffo di Khadgar"] = {
153864,
},
["Creazione Sanguesacro"] = {
153865,
},
["Creazione Fiore del Lich"] = {
153866,
},
["Creazione Bulbovivo"] = {
153867,
},
["Creazione Magareale"] = {
153868,
},
["Creazione Cardomana"] = {
153869,
},
["Creazione Ramargento Montano"] = {
153870,
},
["Creazione Fiorfatuo"] = {
153871,
},
["Creazione Vite dell'Incubo"] = {
153872,
},
["Creazione Loto Purpureo"] = {
153873,
},
["Creazione Velorotto"] = {
153874,
},
["Creazione Muschiocupo"] = {
153875,
},
["Creazione Vite Tempestosa"] = {
153876,
},
["Creazione Algatorta"] = {
153877,
},
["Creazione Erbasole"] = {
153878,
},
["Creazione Sboccialesto"] = {
153879,
},
["Creazione Rosa di Talandra"] = {
153880,
},
["Creazione Terocone"] = {
153881,
},
["Creazione Giglio Tigrato"] = {
153882,
},
["Creazione Gelsomino del Crepuscolo"] = {
153883,
},
["Creazione Frustaliana"] = {
153884,
},
["Creazione Fiordiferro Selvatico"] = {
153885,
},
["Creazione Minerale di Titanio"] = {
153890,
},
["Debug - Garrison - Spellbar- Parent"] = {
153915,
},
["Spirito Ribelle"] = {
291515,
},
["Richiamo Thaelin Forgiacupa"] = {
154042,
},
["Creazione Lingotti d'Acciaio Draenoriano"] = {
154161,
},
["Specializzazione Guarnigione: Portale del Richiamo"] = {
154471,
},
["Update Player Phase/Auras After 0.5 Sec"] = {
154665,
},
["Seguace: Fabbro d'Armi Na'shra"] = {
154672,
},
["Rotolatore Radiocomandato"] = {
154694,
},
["Spezzatutto Radiocomandato"] = {
154696,
},
["Cannone Radiocomandato"] = {
154697,
},
["Mortaio Radiocomandato"] = {
154698,
},
["Lanciafiamme Radiocomandato"] = {
154699,
},
["Creazione Carro Giocattolo Infernale"] = {
154701,
},
["Sale di Rocciafonda"] = {
154807,
},
["Evocazione: Portale Oscuro in Miniatura"] = {
154919,
},
["Corno da Guerra del Signore dell'Arena"] = {
155042,
},
["Ologramma Personale"] = {
155111,
162214,
},
["Tonico dell'Agilità Draenoriano"] = {
156073,
156561,
},
["Affinamento Meteorite"] = {
155445,
},
["Zanna di Elekk Corazzata"] = {
155447,
},
["Fungo del Destino"] = {
155449,
},
["Accensione d'Anima"] = {
345214,
345251,
423611,
},
["Scoiattolo Bollito dal Vuoto"] = {
155485,
},
["Siero Rinvigorente"] = {
326376,
},
["enchant gloves - test"] = {
155692,
},
["Corvo del Terrore"] = {
155741,
},
["Cucciolo del Terrore"] = {
155748,
},
["Pirostellina di Ferro"] = {
155838,
},
["Casco da Immersione di Pelle di Rana"] = {
155853,
},
["Mine dell'Orda di Ferro"] = {
155918,
},
["Richiamo delle Ombre"] = {
331993,
},
["Spaccamissile di Oglethorpe"] = {
156050,
162202,
},
["Filamento di Megawatt"] = {
156061,
162203,
},
["Tonico Superiore dell'Agilità Draenoriano"] = {
156064,
156569,
},
["Tonico della Versatilità Draenoriano"] = {
156067,
156072,
},
["Tonico della Celerità Draenoriano"] = {
156069,
},
["Tonico dell'Intelletto Draenoriano"] = {
156070,
156563,
},
["Tonico della Forza Draenoriano"] = {
156071,
156564,
},
["Tonico dell'Armatura Draenoriano"] = {
156074,
156567,
},
["Tonico della Tempra Draenoriano"] = {
156077,
156568,
},
["Tonico Superiore della Celerità Draenoriano"] = {
156078,
},
["Tonico Superiore dell'Intelletto Draenoriano"] = {
156079,
156571,
},
["Tonico Superiore della Forza Draenoriano"] = {
156080,
156572,
},
["Tonico Superiore della Versatilità Draenoriano"] = {
156081,
},
["Tonico Superiore dello Spirito Draenoriano"] = {
156082,
},
["UNUSED"] = {
156083,
156481,
156562,
156565,
156566,
156570,
156573,
156574,
156575,
},
["Tonico Superiore della Tempra Draenoriano"] = {
156084,
156576,
},
["Esplosione Bomba Incendiaria"] = {
156101,
},
["Ombre Agitate"] = {
176874,
},
["Restringimondo"] = {
156132,
162206,
},
["Lancio Campione"] = {
469242,
},
["Folgore di Lava"] = {
273448,
},
["Pozione dell'Agilità Draenoriana"] = {
156423,
156577,
},
["Pozione dell'Intelletto Draenoriana"] = {
156426,
156578,
},
["Pozione della Forza Draenoriana"] = {
156428,
156579,
},
["Pozione della Versatilità Draenoriana"] = {
156430,
156580,
},
["Pozione del Mana Canalizzato Draenoriana"] = {
156432,
156581,
},
["Pozione del Mana Draenoriana"] = {
156436,
156582,
},
["Tonico Curativo"] = {
156438,
172540,
1246659,
},
["Pozione del Rinvigorimento Draenoriana"] = {
156445,
156584,
},
["Stella Oscura"] = {
369774,
397632,
397634,
397636,
},
["Pietra Filosofale Draenoriana"] = {
156560,
157136,
},
["Olio Falciforme"] = {
156585,
},
["Calderone Alchemico"] = {
160434,
},
["Catalizzatore Alchemico"] = {
156587,
},
["Catalizzatore Alchemico - Erba del Fuoco"] = {
156588,
},
["Catalizzatore Alchemico - Acchiappamosche"] = {
156589,
},
["Catalizzatore Alchemico - Stellaria"] = {
156590,
},
["Alchimia Primordiale"] = {
156591,
},
["Catalizzatore Alchemico - Orchidea"] = {
156592,
},
["Catalizzatore Alchemico - Loto"] = {
156593,
},
["Alchimia di Draenor"] = {
156614,
},
["Siero della Mutazione"] = {
156624,
},
["Pegno del Veterano dei Lupi Bianchi"] = {
156654,
},
["P.O.S.T.A. per Tutti"] = {
156756,
},
["Silenziatore Neurale"] = {
156779,
},
["Newer Holy Hand Grenade of the Resistance"] = {
156899,
},
["Rottura Sigillo"] = {
356221,
},
["template"] = {
157016,
},
["Stelo di Erba del Gelo"] = {
157022,
},
["Stelo di Erba del Fuoco"] = {
157023,
},
["Icore di Acchiappamosche di Gorgrond"] = {
157024,
},
["Petalo di Stellaria"] = {
157025,
},
["Petalo di Fogliaspina di Nagrand"] = {
157027,
},
["Petalo di Orchidea di Talador"] = {
157028,
},
["Verdetto Finale"] = {
337247,
},
["Walter"] = {
157066,
},
["Nitronite di Roccianera"] = {
157067,
},
["Teletrasporto: Tunnel Spaziotemporale"] = {
250796,
299083,
299084,
324031,
},
["Scheggia di Roccianera"] = {
157516,
},
["Pepita di Puroferro"] = {
157517,
},
["Cappello di Frutta Ipnotizzante"] = {
157737,
},
["Esca per Ratti"] = {
157933,
},
["Mola delle Anime"] = {
176602,
},
["Esca per Pescecauti Sdentati"] = {
158031,
},
["Rilevamento Temperatura"] = {
158033,
},
["Esca per Eleotridi Grassi"] = {
158034,
},
["Esca per Storioni di Lago Ciechi"] = {
158035,
},
["Esca per Ammoniti del Fuoco"] = {
158036,
},
["Esca per Scorpioni di Mare"] = {
158037,
},
["Esca per Anguille Abissali delle Profondità"] = {
158038,
},
["Esca per Frustaliane Nere"] = {
158039,
},
["Mascottstein"] = {
158261,
},
["Purificazione Anima"] = {
158278,
323436,
},
["Item - Dummy - 6.0 Ilvl Example Aura"] = {
158316,
},
["Item - Dummy - 6.0 Ilvl Example Aura [Wordy]"] = {
158352,
},
["Cappello da Safari Selvaggio"] = {
158474,
},
["Scagnozzo della Festa"] = {
158483,
},
["Patata che Scotta dei Goblin"] = {
158484,
},
["Cappello da Safari"] = {
158486,
},
["Gara di Body-Building dei Goblin"] = {
158490,
},
["Pallone da Spiaggia di Cuoio"] = {
158515,
},
["Sorpresa dell'Orso Polare"] = {
158526,
},
["Trasformazione in Libellula"] = {
158533,
},
["Controllore Mentale"] = {
158581,
},
["Dissipazione Arcana"] = {
158647,
},
["Liberazione Fiamme"] = {
158653,
},
["Debug - Garrison - Attack Event - Spellbar"] = {
158680,
},
["Feromoni di Pesce"] = {
158693,
},
["Incantamento di Draenor"] = {
161788,
},
["Forgiatura di Draenor"] = {
169923,
},
["Ingegneria di Draenor"] = {
161787,
},
["Runografia di Draenor"] = {
161789,
},
["Oreficeria di Draenor"] = {
169926,
},
["Conciatura di Draenor"] = {
169925,
},
["Sartoria di Draenor"] = {
169924,
},
["Cucina di Draenor"] = {
160360,
},
["Pietra del Ritorno alla Guarnigione"] = {
171253,
},
["Soffio del Colpo Critico"] = {
158877,
158880,
158892,
158907,
},
["Soffio della Celerità"] = {
158878,
158893,
158895,
158908,
},
["Soffio della Maestria"] = {
158879,
158894,
158909,
158910,
},
["Soffio della Versatilità"] = {
158881,
158896,
158911,
},
["Dono del Colpo Critico"] = {
158884,
158887,
158899,
158914,
},
["Dono della Celerità"] = {
158885,
158900,
158902,
158915,
},
["Dono della Maestria"] = {
158886,
158901,
158916,
158917,
},
["Dono della Versatilità"] = {
158889,
158903,
158918,
},
["Frammenti di Pelle Grezza di Bestia"] = {
159069,
},
["Marchio degli Spaccatuono"] = {
159235,
},
["Marchio dei Manomozza"] = {
159236,
},
["Rimasuglio"] = {
159296,
},
["Cavalcare il Vento"] = {
390783,
},
["Carota Pazza"] = {
159581,
},
["Fame Insaziabile"] = {
353699,
364752,
},
["Marchio dei Cantaguerra"] = {
159671,
},
["Marchio dei Lupi Bianchi"] = {
159672,
},
["Marchio dei Torvaluna"] = {
159673,
},
["Marchio dei Roccianera"] = {
159674,
},
["Cuore del Leone"] = {
364416,
},
["Vortice Gelato"] = {
159904,
},
["Mappa del Tesoro: Landa di Fuocogelo"] = {
159960,
},
["Fiori Misteriosi"] = {
160093,
},
["Seguace: Lokra"] = {
160096,
},
["Evocazione: Segatronchi"] = {
265293,
},
["Evocazione: Squadra del Mortaio Nanico"] = {
160178,
},
["Potenziamento Armatura"] = {
225158,
225160,
225161,
239242,
},
["Trattato sull'Estrazione su Draenor"] = {
160315,
},
["Compendio delle Erbe di Draenor"] = {
160319,
},
["Guida alla Scuoiatura su Draenor"] = {
160321,
},
["Prontuario di Pesca su Draenor"] = {
160326,
},
["Sussurri Esasperanti"] = {
222046,
},
["Fendibecco Meccanico"] = {
160403,
162209,
},
["Anima Tormentata"] = {
1306916,
},
["Stivali Fumanti"] = {
160688,
},
["Garrison - Event - Roll Random Event, Stage 1 (Force Alternate Stage 1 Attack)"] = {
160713,
},
["Banchetto al Sangue"] = {
160740,
173978,
},
["Alcol Eccezionale"] = {
160748,
},
["Item - Attacks Proc Critical Strike"] = {
160819,
165835,
},
["Garrison Attack - Debug Event - Begin"] = {
160870,
},
["Garrison Attack - Debug Event - Start Stage 1"] = {
160871,
},
["Garrison - Attack - Attack Cleanup"] = {
160875,
},
["Garrison Attack - Debug Event - Progress - Stage 1 and 2"] = {
160876,
},
["Debug - Garrison - Spellbar - Attack Debug Event"] = {
160878,
},
["Banchetto Salmastro"] = {
160914,
173979,
},
["Bistecca di Elekk"] = {
160958,
},
["Prosciutto dei Roccianera"] = {
160962,
},
["Talbuk Scottato in Padella"] = {
160966,
},
["Brasato di Bestia dei Fiumi"] = {
160968,
},
["Frittelle di Rylak"] = {
160969,
},
["Salsicce di Mammuceronte"] = {
160971,
},
["Scorpione al Vapore"] = {
160973,
},
["Anguilla alla Griglia"] = {
160978,
},
["Zuppa di Storione"] = {
160979,
},
["Crocchette di Eleotride Grasso"] = {
160981,
},
["Calamari Flambé"] = {
160982,
},
["Zuppa di Pescecauto"] = {
160983,
},
["Spadellata di Talador"] = {
160984,
},
["Barbecue dei Roccianera"] = {
160986,
},
["Zuppa Gelata"] = {
160987,
},
["Eleotride Ripieno"] = {
160989,
},
["Frittelle di Calamari"] = {
160999,
},
["Guazzetto di Gorgrond"] = {
161000,
},
["Piccolo Pinnamozza Falciforme"] = {
161131,
},
["Elisir della Lucidità"] = {
161135,
},
["Pinnamozza Falciforme"] = {
161225,
},
["Enorme Pinnamozza Falciforme"] = {
161226,
},
["Piccolo Pescecauto Sdentato"] = {
161230,
},
["Piccolo Storione di Lago Cieco"] = {
161231,
},
["Piccolo Eleotride Grasso"] = {
161232,
},
["Piccola Ammonite del Fuoco"] = {
161234,
},
["Piccolo Scorpione di Mare"] = {
161237,
},
["Piccola Anguilla Abissale delle Profondità"] = {
161241,
},
["Piccola Frustaliana Nera"] = {
161261,
},
["Frustaliana Nera"] = {
161266,
},
["Anguilla Abissale delle Profondità"] = {
161267,
},
["Scorpione di Mare"] = {
161269,
},
["Ammonite del Fuoco"] = {
161270,
},
["Storione di Lago Cieco"] = {
161272,
},
["Eleotride"] = {
161273,
},
["Pescecauto Sdentato"] = {
161274,
},
["Enorme Frustaliana Nera"] = {
161275,
},
["Enorme Anguilla Abissale delle Profondità"] = {
161276,
},
["Enorme Scorpione di Mare"] = {
161277,
},
["Enorme Ammonite del Fuoco"] = {
161279,
},
["Enorme Storione di Lago Cieco"] = {
161281,
},
["Enorme Eleotride Grasso"] = {
161283,
},
["Enorme Pescecauto Sdentato"] = {
161284,
},
["Pistola S.N.U.R.F."] = {
161398,
},
["Scambio"] = {
161399,
},
["Orotron 5000"] = {
161414,
162218,
},
["Tubero di Radice di Stella"] = {
161495,
},
["Cucciolo di Pavone Regale"] = {
161643,
},
["Estrazione di Gas"] = {
161775,
},
["Forniture d'Ingegneria"] = {
161836,
},
["Weapon Visual"] = {
377318,
},
["Guida: Disimpegno"] = {
162116,
},
["Cinghiale del Gelo Meccanico"] = {
162135,
162210,
},
["Meccavisori Cibernetici"] = {
162195,
},
["Meccavisori Crepuscolari"] = {
162196,
},
["Meccavisori al Plasma"] = {
162197,
},
["Meccavisori Acuminati"] = {
162198,
},
["Segatronchi di Straziaferro"] = {
162199,
},
["Kit dell'Aliante dei Goblin"] = {
162204,
},
["Depredatore di Findle"] = {
162205,
},
["NasconDinamo 54"] = {
162207,
},
["Coltellino Multiuso Definitivo degli Gnomi"] = {
162208,
},
["Centrifuga del Tunnel Spaziotemporale"] = {
162216,
},
["Fulminatore a Scambio"] = {
162217,
},
["Armatura Rovente"] = {
334456,
},
["Mutato"] = {
162313,
},
["Granata Fumogena"] = {
162334,
},
["Conversione in Risorse per la Guarnigione"] = {
162367,
170888,
175836,
176549,
189386,
},
["Perla Graziosa"] = {
162402,
},
["Tintura Mutagena"] = {
162403,
},
["Shiny Bauble Buff TEST"] = {
162426,
},
["Feticcio di Samedi"] = {
162495,
},
["Apprendi Specializzazione Guarnigione: Spedizione di Pesce"] = {
162527,
},
["Elisir delle Ombre Maggiore"] = {
162565,
},
["Pergamena del Teletrasporto di Massa"] = {
162568,
164202,
164203,
},
["Pietra Evolutiva d'Addestramento"] = {
162784,
},
["Mazzo del Ferro"] = {
162887,
},
["Mazzo della Luna"] = {
162889,
},
["Mazzo della Guerra"] = {
162890,
},
["Mazzo delle Visioni"] = {
162891,
},
["Polvere Incantata"] = {
162906,
},
["Clessidra Alata"] = {
162914,
},
["Teschio della Guerra"] = {
162916,
},
["Distintivo del Cavaliere"] = {
162918,
},
["Sacca dell'Uomo del Sonno"] = {
162920,
},
["Palo del Destriero dell'Incubo"] = {
162979,
},
["Pietra Evolutiva Bestiale"] = {
162984,
370240,
},
["Destriero dell'Incubo Guerraforgiato"] = {
163024,
},
["Razziatore Ghignante"] = {
163025,
},
["Flagellazione"] = {
440334,
},
["Lancio delle Rocce"] = {
163085,
185980,
},
["Scaglie di Drago Annerite"] = {
163164,
},
["Scaglie del Mare Profondo"] = {
163168,
},
["Scaglie Prismatiche"] = {
163171,
},
["Scaglie di Drago del Gelo"] = {
163179,
},
["Chitina di Nerubiano"] = {
163186,
214492,
},
["Scaglie di Jormungar"] = {
163188,
},
["Cuoio di Mammuceronte"] = {
163190,
},
["Cuoio Infuso di Cristalli"] = {
163191,
},
["Vilscaglie"] = {
163193,
},
["Vilpelle"] = {
163195,
},
["Scaglie di Drago Fatuo"] = {
163202,
},
["Scaglie di Cobra"] = {
163203,
},
["Scaglie del Vento"] = {
163204,
},
["Scrittura Note"] = {
314224,
},
["Prisma Riflettente"] = {
163219,
170731,
},
["Urto Colossale"] = {
225132,
},
["Carta di Lunacupa di Draenor"] = {
163294,
},
["Accensione Pira"] = {
163349,
},
["Garrison Ambient, Axe Sticks, For Players, Check Target"] = {
163427,
},
["Lenti Prismatiche"] = {
163441,
170732,
},
["Bomba della Tenebra Puzzolente"] = {
163522,
},
["Suono Arpa"] = {
346012,
},
["Item - 2H Weapon Proc Instant Damage"] = {
163721,
},
["Item - 2H Weapon Proc Instant AoE Damage"] = {
163722,
},
["Item - Trinket Proc Summon Guardian"] = {
163727,
},
["Apprendi Specializzazione Guarnigione: Pesca di Esche"] = {
163738,
},
["Apprendi Specializzazione Guarnigione: Cavernicolo"] = {
163739,
},
["Morso Gelido"] = {
163759,
},
["Guardiano di Brina Gelata"] = {
163764,
},
["Lancio Pesce"] = {
163769,
},
["Bendaggio"] = {
258650,
267467,
297415,
303713,
354656,
372009,
401534,
436889,
},
["Distruzione Totem"] = {
211828,
},
["C5"] = {
163879,
},
["Raggio Scintillante"] = {
163909,
},
["Lanciafiamme QR58"] = {
163949,
},
["Stordito"] = {
1222735,
},
["Razzo Demolitore G-14"] = {
164197,
},
["Cucciolo di Grinfiafurente"] = {
164212,
},
["Assunzione Ka'la dei Lupi Bianchi"] = {
164268,
},
["Assunzione Daleera Zannastrale"] = {
164316,
},
["Comunione con Drek'thar"] = {
164326,
},
["Travestimento da Goren"] = {
172033,
175832,
},
["Travestimento da Sargerei"] = {
164352,
176567,
},
["Evocazione: Vexin"] = {
164433,
},
["Artigli Affilati"] = {
268517,
},
["Inizio Conversazione"] = {
262222,
262258,
323934,
},
["Soffio Rubato"] = {
169291,
},
["Anello di Spine"] = {
164987,
},
["Piazzamento Effige dell'Illusione"] = {
165110,
},
["Abito di Goren"] = {
165120,
},
["Talismano dei Mantorosso"] = {
165185,
},
["Comunione con Nobundo"] = {
165306,
},
["Evocazione: Rexxar"] = {
460306,
},
["Egida Arcana"] = {
1234424,
1234425,
1234426,
},
["Item - 1H Weapon Proc Instant Damage"] = {
165678,
},
["Apprendi Specializzazione Guarnigione: Guardie Minerarie"] = {
165728,
},
["Runa della Voracità Interminabile"] = {
165787,
},
["Sputafuoco del Maestro di Guerra"] = {
165804,
},
["Item - Attacks Proc Versatility"] = {
165840,
},
["Apprendi Specializzazione Guarnigione: Carri Minerari"] = {
165930,
},
["Perla di Lucifrium"] = {
165988,
},
["Riparazione Oggetto"] = {
166030,
166153,
166156,
166460,
166481,
166487,
166507,
166509,
166513,
166520,
166526,
166529,
166531,
166574,
166578,
166582,
166586,
166589,
166593,
166599,
166600,
166606,
166611,
166619,
166739,
166744,
166764,
166770,
166788,
166796,
166800,
166801,
166900,
166905,
166909,
166915,
166980,
166985,
167089,
167096,
},
["Mappa del Tesoro: Valle di Torvaluna"] = {
170681,
},
["Mappa del Tesoro: Gorgrond"] = {
170682,
},
["Mappa del Tesoro: Talador"] = {
170683,
},
["Mappa del Tesoro: Guglie di Arakk"] = {
170684,
},
["Elekk di Peluche"] = {
166071,
168849,
},
["Posizionamento Segnalatore"] = {
166074,
},
["Macellaio"] = {
200554,
},
["Pietra Ghiacciata"] = {
166301,
},
["Guardingo del Vuoto"] = {
408063,
},
["Apprendi Specializzazione Guarnigione: Frantumatore di Roccia"] = {
166323,
},
["Potenza Sotto Controllo"] = {
166355,
},
["Bastone Magico di Fuoco Cristallino"] = {
166356,
},
["Sangue degli Ogre"] = {
166357,
},
["Bastone da Guerra Inciso"] = {
166359,
},
["Tomo dell'Ombra"] = {
166363,
},
["Cristallo dell'Arma"] = {
166366,
},
["Bombardamento Arcano"] = {
332892,
},
["Cristallo Inciso"] = {
166430,
},
["Cristallo Instabile"] = {
166432,
},
["Mostra Carta"] = {
166550,
},
["Lucidante d'Armatura del Vendicatore"] = {
166592,
},
["Evocazione: Rana Panzuta"] = {
166717,
},
["Spettrogrificatore 12000"] = {
166806,
},
["Rovistamento"] = {
304621,
},
["Chiave delle Catene"] = {
167020,
},
["Cremazione Cadavere Antico"] = {
169216,
},
["Ceneri di A'kumbo"] = {
167253,
},
["Petroglifo d'Ossidiana dei Lupi Bianchi"] = {
167262,
},
["Bocciolo dell'Abbondanza di Ba'ruun"] = {
167268,
},
["Sussurri di Rai'vosh"] = {
167273,
},
["Spirito di Shinri"] = {
174004,
},
["Aragomanzia"] = {
167326,
},
["Morso di Zannariosa"] = {
167329,
},
["Zomstrok"] = {
167336,
},
["Pirostella in Miniatura"] = {
167362,
},
["Sporoide Autunnale"] = {
167389,
},
["Sporoide della Foresta"] = {
167390,
},
["Sporoide di Alghe"] = {
167392,
},
["Sporoide Ombranera"] = {
167394,
},
["Sporoide Audace"] = {
167395,
},
["Sporoide Solare"] = {
167397,
},
["Come un Albero"] = {
167399,
},
["Veleno Devastante"] = {
167569,
},
["Trappola di Ferro"] = {
180609,
},
["Capra dell'Oltretomba"] = {
167731,
},
["Ipnotizzazione Animale"] = {
167839,
},
["Pianto di Murmur"] = {
167865,
},
["Potenza"] = {
268523,
},
["Ricerca: Inchiostro del Vincolaguerra"] = {
167948,
},
["Birra Deliziosa"] = {
167982,
},
["Montaggio Delicato di Didi"] = {
168121,
169078,
},
["Carica!"] = {
1259633,
},
["Impostazione Livello"] = {
168143,
168150,
168151,
168242,
168243,
168244,
168389,
},
["Aumento Livello"] = {
168154,
168155,
168157,
168235,
168236,
168238,
189387,
},
["Riciclaggio"] = {
168178,
168179,
168180,
174798,
220971,
220972,
220973,
},
["Razzo Guidato XD-57 \"Occhio di Falco\""] = {
168207,
378089,
},
["Raggio Ricombinante Conservato"] = {
168224,
},
["Evocazione: Macchina Volante Tascabile Usa e Getta"] = {
168232,
170407,
},
["Mantice Elementale"] = {
184919,
},
["Creazione Monile"] = {
168339,
168678,
168701,
168714,
168727,
168740,
168753,
181732,
185220,
240421,
242864,
252882,
254782,
400691,
421775,
},
["Sistema di Consegne Personale \"Terrore dei Cieli\""] = {
168343,
},
["Micro-Zaino a Reazione GG-117"] = {
168362,
378090,
},
["Pesce Catturato"] = {
1239108,
},
["Robo-Gallo"] = {
168407,
},
["Signore della Guerra"] = {
278752,
},
["Esca di Pungiglioni di Spinagelida"] = {
168448,
},
["Torrette di Sentinella"] = {
168551,
},
["Guantone Pneumatico"] = {
168555,
168653,
},
["Reclutamento Ulna Spezzaflagello"] = {
168643,
},
["Reclutamento Bruma Pietrarapida"] = {
168645,
},
["Bacchetta Crea Bolle"] = {
168657,
},
["Cucciolo di Calcaradure"] = {
168668,
},
["Creazione Arma"] = {
168677,
168700,
168713,
168726,
168739,
168752,
181733,
185222,
187910,
400693,
421776,
},
["Creazione Collana"] = {
168680,
168703,
168716,
168729,
168742,
168755,
181729,
185218,
187908,
240419,
242861,
252894,
254784,
400690,
421772,
},
["Creazione Gambali"] = {
168684,
168707,
168720,
168733,
168746,
168759,
181726,
185214,
187904,
187916,
187924,
187932,
240415,
242860,
252886,
254628,
254629,
254630,
254779,
294414,
469457,
},
["Biscotto per Rooby"] = {
168697,
},
["Trigger Conversation"] = {
294854,
},
["Sigillo della Presa Mortale"] = {
168793,
},
["Tomo della Traslazione"] = {
168795,
},
["Libro della Forma Volante"] = {
168796,
},
["Pergamena del Tocco della Fatalità"] = {
168797,
},
["Manuale del Borseggiatore"] = {
168798,
},
["Tavoletta del Lupo Spettrale"] = {
168799,
},
["Libro Arcano della Conversione Demoniaca"] = {
168800,
},
["Manuale di Balzo Eroico"] = {
168801,
},
["Compendio del Carceriere"] = {
168802,
},
["Codice dell'Ascensione"] = {
168803,
},
["Tessuto di Malastoffa"] = {
168835,
},
["Ricamo di Malastoffa"] = {
168836,
168864,
},
["Coprispalle di Malastoffa"] = {
168837,
},
["Copricapo di Malastoffa"] = {
168838,
},
["Gambiere di Malastoffa"] = {
168839,
},
["Guanti di Malastoffa"] = {
168840,
},
["Tonaca di Malastoffa"] = {
168841,
},
["Bracciali di Malastoffa"] = {
168842,
},
["Calzari di Malastoffa"] = {
168843,
},
["Cintura di Malastoffa"] = {
168844,
},
["Mantello di Malastoffa Potente"] = {
168845,
},
["Mantello di Malastoffa Svelto"] = {
168846,
},
["Mantello di Malastoffa Brillante"] = {
168847,
},
["Borsa di Malastoffa"] = {
168848,
},
["Tappeto Strisciante"] = {
168850,
169952,
},
["Tappeto Volante in Miniatura"] = {
168851,
},
["Copricapo Splendido"] = {
168852,
},
["Vesti Splendide"] = {
168853,
},
["Gambiere Splendide"] = {
168854,
},
["Essenza di Malastoffa"] = {
168855,
},
["Esca di Chele di Scorzalunare"] = {
168868,
},
["Foca"] = {
168977,
},
["Prototipo di Dueruote del Mekgeniere"] = {
169029,
},
["Prototipo di Meccanomoto"] = {
169037,
},
["Ingranaggio Oliosaldo"] = {
169076,
},
["Parti di Ingranaggio a Molla"] = {
169080,
},
["Scheggia Luminosa"] = {
169091,
},
["Cristallo Temporale Spaccato"] = {
169092,
},
["Sorgente di Vita"] = {
279875,
},
["Cucciolo di Guardamorte"] = {
169220,
},
["Flag Tanaan Boots"] = {
169254,
},
["Flag Tanaan Ring"] = {
169255,
},
["Flag Tanaan Hands"] = {
169256,
},
["Flag Tanaan Wrist"] = {
169257,
},
["Recupero Armatura"] = {
169335,
},
["Pura Serenata di Fiorcanto"] = {
169356,
},
["REUSE"] = {
256010,
},
["Trappola di Ferro Migliorata"] = {
180610,
},
["Trappola di Ferro Letale"] = {
180606,
},
["Lettera della Legione Infuocata"] = {
169464,
},
["Zaino Razzo dei Goblin"] = {
169489,
},
["Infusione Stoffa"] = {
169508,
170566,
},
["Interruzione Incanto del Gelo"] = {
169515,
},
["Barile di Veleno"] = {
173793,
},
["Micro Difensore Draenei"] = {
169666,
},
["Elekk Intero Arrostito"] = {
169692,
},
["Corgi Ardente"] = {
169695,
},
["Bistecca di Elekk Marinata"] = {
169697,
},
["Costata di Elekk Speziata"] = {
169701,
},
["Apertura Cassa di Provviste dell'Alleanza"] = {
169760,
},
["Apertura Cassa di Provviste dell'Orda"] = {
169761,
},
["Interruzione Bersaglio Incanto del Tempo"] = {
169973,
},
["Frammento Elementale"] = {
170221,
},
["Boccastretta"] = {
170267,
},
["Brillaodio il Piccino"] = {
170268,
},
["Netherspawn, Spawn of Netherspawn"] = {
170269,
},
["Ikky"] = {
170270,
},
["Friggicieli"] = {
170271,
},
["Tarassaco del Terrore"] = {
170272,
},
["Idralina"] = {
170273,
},
["Cucciolo Spettrale di Lupo Bianco"] = {
170274,
},
["Occhio dell'Osservazione"] = {
170275,
},
["Anima della Forgia"] = {
170276,
177169,
},
["Figlio di Sethe"] = {
170277,
},
["Servitore di Demidos"] = {
170278,
},
["Terrore della Pozza"] = {
170279,
},
["Mangiatore di Minerali"] = {
170280,
},
["Cucciolo di Lupo Bianco"] = {
170281,
},
["Tritarocce"] = {
170282,
},
["Cucciolo di Kaliri Guardiano"] = {
170283,
},
["Cacciatore di Frutta"] = {
170285,
},
["Vespa d'Ossa"] = {
170286,
},
["Cucciolo dei Fiumi Albino"] = {
170287,
},
["Scorpione Meccanico"] = {
170288,
176732,
},
["Alatonante"] = {
170289,
},
["Alardente"] = {
170291,
},
["Segacieli"] = {
170292,
},
["Sfasato"] = {
170295,
170298,
},
["Creazione Stereo"] = {
170296,
},
["Segugio del Nucleo"] = {
170347,
},
["Adattamento Rapido"] = {
170397,
182073,
},
["Carillon di Kowalski"] = {
170398,
},
["Pozione della Salute di Ashran"] = {
170403,
},
["Corriere Razzo Personale"] = {
170406,
},
["Completo da Albero Assassino"] = {
170425,
},
["Creazione Scheggia Luminosa"] = {
170440,
},
["Creazione Cristallo Temporale"] = {
170443,
},
["Flauto di LeBlanc"] = {
170453,
178408,
},
["Combinazione Rune Elementali"] = {
170470,
},
["Vincolo Onorifico"] = {
170493,
},
["Frustino Rapido"] = {
170495,
},
["Visori a Raggi X Fragili"] = {
170522,
},
["Lancio N.U.C.U.L.A.R.E."] = {
170526,
466882,
},
["Pozione Turbinante di Ashran"] = {
170530,
},
["Siero Raffinato di Krixel"] = {
170554,
},
["Bengala di Penny"] = {
170555,
},
["Bengala S.O.S."] = {
226748,
285052,
},
["Summon Peons/Lumberjacks Master"] = {
170612,
},
["Gloria degli Spaccatuono"] = {
170627,
},
["Gloria dei Torvaluna"] = {
170628,
},
["Gloria dei Roccianera"] = {
170629,
},
["Gloria dei Cantaguerra"] = {
170630,
},
["Gloria dei Lupi Bianchi"] = {
170631,
},
["Sgretolamento"] = {
170648,
},
["Ricristallizzatore di Taladite"] = {
170701,
173016,
},
["Taladite dell'Amplificazione"] = {
170702,
},
["Vera di Ferro Brillante"] = {
170704,
},
["Vera di Ferro Mutevole"] = {
170705,
},
["Vera di Ferro Sussurrante"] = {
170706,
},
["Girocollo di Ferro Brillante"] = {
170707,
},
["Girocollo di Ferro Mutevole"] = {
170708,
},
["Girocollo di Ferro Sussurrante"] = {
170709,
},
["Vera di Roccianera Brillante"] = {
170710,
},
["Vera di Roccianera Mutevole"] = {
170711,
},
["Vera di Roccianera Sussurrante"] = {
170712,
},
["Anello di Taladite Brillante"] = {
170713,
},
["Anello di Taladite Mutevole"] = {
170714,
},
["Anello di Taladite Sussurrante"] = {
170715,
},
["Pendente di Taladite Brillante"] = {
170716,
},
["Pendente di Taladite Mutevole"] = {
170717,
},
["Pendente di Taladite Sussurrante"] = {
170718,
},
["Taladite del Colpo Critico"] = {
170719,
},
["Taladite della Celerità"] = {
170720,
},
["Taladite della Maestria"] = {
170721,
},
["Taladite della Versatilità"] = {
170723,
},
["Taladite della Tempra"] = {
170724,
},
["Taladite del Colpo Critico Superiore"] = {
170725,
},
["Taladite della Celerità Superiore"] = {
170726,
},
["Taladite della Maestria Superiore"] = {
170727,
},
["Taladite della Versatilità Superiore"] = {
170729,
},
["Taladite della Tempra Superiore"] = {
170730,
},
["Potenziamenti"] = {
246711,
},
["Camuffamento da Strisciatore del Magma"] = {
170755,
},
["Syd il Calamaro"] = {
170774,
},
["Anello delle Promesse Infrante"] = {
170788,
},
["Paranoia di Zorkra"] = {
170830,
},
["Soffio di Talador"] = {
170833,
},
["Illusione Strisciatore del Magma"] = {
170839,
},
["Ali Fiammeggianti"] = {
170869,
},
["Grasso Incendiario"] = {
170876,
},
["Lenza Fortunata di Rook"] = {
170886,
},
["Pietra dell'Occultista Ango'rosh"] = {
170895,
},
["Cibo e Bevande"] = {
192002,
257427,
257428,
279739,
308429,
308433,
360640,
369166,
396921,
452389,
460938,
462179,
470480,
1290927,
1290928,
1291851,
1291855,
1291857,
1291859,
},
["Pasto Delizioso di Talador"] = {
170908,
},
["Completamente Avvolto"] = {
170932,
},
["Veleno di Talador"] = {
170935,
},
["Latte di Saberon"] = {
170937,
},
["Ira"] = {
454795,
},
["Fuoco d'Artificio a Spirale"] = {
171074,
171083,
},
["Fusione del Vuoto"] = {
242538,
},
["Cucciolo di Struzzo Rosa"] = {
171118,
},
["Slitta di Legno Rosso"] = {
171164,
192060,
},
["Fulminatore Giocattolo"] = {
171182,
},
["Rimozione Pelle"] = {
171204,
},
["Bouquet Primaverile Mistico"] = {
171222,
},
["Pergamena dei Racconti"] = {
171234,
},
["Pergamena dell'Invisibilità"] = {
171245,
},
["Pergamena del Portale Cittadino"] = {
171247,
259731,
278212,
1263901,
},
["Pergamena della Difesa"] = {
171249,
},
["Pergamena della Velocità"] = {
171250,
},
["Elmo da Viaggio"] = {
171260,
},
["Veste da Viaggio"] = {
171261,
},
["Pantaloni da Viaggio"] = {
171262,
},
["Elmo Mobile"] = {
171263,
},
["Giubba Mobile"] = {
171264,
},
["Gambiere Mobili"] = {
171265,
},
["Kit per Riparazioni di Cuoio"] = {
171266,
173362,
},
["Mantello Brunito Potente"] = {
171267,
},
["Mantello Brunito Svelto"] = {
171268,
},
["Mantello Brunito Brillante"] = {
171269,
},
["Spallacci Foderati Duttili"] = {
171270,
},
["Elmo Duttile"] = {
171271,
},
["Gambiere Duttili"] = {
171272,
},
["Guanti Duttili"] = {
171273,
},
["Giubba Duttile"] = {
171274,
},
["Bracciali Duttili"] = {
171275,
},
["Stivali Duttili"] = {
171276,
},
["Cintura Foderata Duttile"] = {
171277,
},
["Spallacci Foderati da Viaggiatore"] = {
171278,
},
["Elmo da Viaggiatore"] = {
171279,
},
["Gambiere da Viaggiatore"] = {
171280,
},
["Guanti da Viaggiatore"] = {
171281,
},
["Giubba da Viaggiatore"] = {
171282,
},
["Bracciali da Viaggiatore"] = {
171283,
},
["Stivali da Viaggiatore"] = {
171284,
},
["Cintura da Viaggiatore"] = {
171285,
},
["Essenza Bruciata"] = {
171286,
},
["Sacca da Conciatore Brunita"] = {
171288,
},
["Sacca da Minatore Brunita"] = {
171289,
},
["Sacca da Runografo Brunita"] = {
171290,
},
["Sella"] = {
171291,
},
["Sentiero Fuso"] = {
171352,
},
["Uovo Dipinto"] = {
171361,
171363,
171376,
},
["Prigione Arcana"] = {
171366,
},
["Bomba del Bottino"] = {
171439,
},
["Protogronn Calcamorte"] = {
171436,
},
["Costume da \"Alchimista Pazzo\""] = {
171470,
},
["Costume da \"Piccola Star\""] = {
171479,
},
["Pollo Ruspante"] = {
171500,
},
["6.0 Pet Battles - Pet Supplies"] = {
171513,
178508,
},
["Pietra Evolutiva Acquatica"] = {
171515,
},
["Pietra Evolutiva Dragoide"] = {
171516,
},
["Pietra Evolutiva Umanoide"] = {
171517,
},
["Pietra Evolutiva Volante"] = {
171518,
},
["Pietra Evolutiva Non Morta"] = {
171519,
},
["Pietra Evolutiva Animale"] = {
171520,
},
["Pietra Evolutiva Magica"] = {
171521,
},
["Pietra Evolutiva Elementale"] = {
171522,
},
["Pietra Evolutiva Meccanica"] = {
171523,
},
["Pietra Evolutiva Perfetta"] = {
171525,
},
["Falò Accogliente"] = {
171549,
},
["Calcabraci Ardente"] = {
171552,
},
["Difensore Ardente"] = {
171554,
},
["Spirito della Vendetta"] = {
171567,
},
["Trappola a Spuntoni a Molla"] = {
171571,
},
["Spirito della Tristezza"] = {
171573,
},
["Spirito della Pace"] = {
171574,
},
["Spirito dell'Impazienza"] = {
171575,
},
["Smontaggio Rapido"] = {
171604,
},
["Raggio dell'Amore"] = {
171607,
},
["Fuochi d'Artificio Amorosi"] = {
171615,
},
["Pestacolli Mantosfolto"] = {
171616,
},
["Zoccolofreddo Addestrato"] = {
171617,
},
["Mammuceronte Pelleferrea Antico"] = {
171618,
},
["Zoccolofreddo della Tundra"] = {
171619,
},
["Zoccolorosso Adulto"] = {
171620,
},
["Zoccoloferreo Distruttore"] = {
171621,
},
["Calcaradure Chiazzato"] = {
171622,
},
["Calcaradure Addestrato"] = {
171623,
},
["Zannaperlacea Mantombroso"] = {
171624,
},
["Scagliadura Polveroso"] = {
171625,
},
["Zannaferrea Corazzato"] = {
171626,
},
["Cinghiale da Guerra d'Acciaio Nero"] = {
171627,
},
["Cinghiale da Guerra Zannapietra"] = {
171628,
},
["Cinghiale del Gelo Corazzato"] = {
171629,
},
["Mantospino Corazzato"] = {
171630,
},
["Cinghiale da Guerra delle Pianure Gelide"] = {
171632,
},
["Cinghiospino Selvaggio"] = {
171633,
},
["Mantospino Addomesticato"] = {
171634,
},
["Grugnofreddo Gigante"] = {
171635,
},
["Zannagrigia Maestoso"] = {
171636,
},
["Zannapietra Addestrato"] = {
171637,
},
["Sguazzafiumi Addestrato"] = {
171638,
},
["Elmo Infuocato"] = {
171691,
},
["Pettorale Corazzato Infuocato"] = {
171692,
},
["Schinieri Infuocati"] = {
171693,
},
["Grandascia di Forgiacciaio"] = {
171694,
},
["Sciabola di Forgiacciaio"] = {
171695,
},
["Pugnale di Forgiacciaio"] = {
171696,
},
["Martello di Forgiacciaio"] = {
171697,
},
["Scudo di Forgiacciaio"] = {
171698,
},
["Mola di Veracciaio"] = {
171699,
},
["Paraspalle di Veracciaio"] = {
171700,
},
["Elmo di Veracciaio"] = {
171701,
},
["Schinieri di Veracciaio"] = {
171702,
},
["Guanti Lunghi di Veracciaio"] = {
171703,
},
["Pettorale Corazzato di Veracciaio"] = {
171704,
},
["Bracciali Foderati di Veracciaio"] = {
171705,
},
["Stivali di Veracciaio"] = {
171706,
},
["Cintura Foderata di Veracciaio"] = {
171707,
},
["Essenza di Veracciaio"] = {
171708,
},
["Essenza di Forgiacciaio"] = {
171710,
},
["Bacchetta della Neutralizzazione"] = {
171722,
},
["Bacchetta del Furto di Mana"] = {
171723,
},
["Bacchetta dello Scudo di Fulmini"] = {
171725,
},
["Esca Arpione di Nat"] = {
171740,
},
["Rituale del Vuoto"] = {
318286,
318479,
318480,
1227314,
},
["Elementale Alcolico"] = {
171758,
},
["Griglia per Salsicce dello Spargivapore"] = {
171760,
},
["Stendardo della Festa della Birra"] = {
171761,
},
["Lettura"] = {
172694,
278436,
303993,
343890,
353824,
354222,
356203,
356208,
356214,
356215,
356216,
356258,
356373,
356615,
359657,
359658,
359706,
366983,
383901,
383902,
383903,
383904,
383905,
383906,
383907,
383908,
383909,
383910,
383911,
450934,
450935,
450936,
450937,
450938,
450940,
450942,
450943,
450944,
450945,
450947,
470494,
1259300,
1259301,
1259302,
1259303,
1259305,
1259306,
1259307,
1259308,
1259309,
1259310,
1259313,
},
["Cannone di Blixthraz"] = {
171772,
},
["Cuscino da Salotto con Ananas"] = {
171775,
},
["Cuscino da Salotto Verde Peloso"] = {
171776,
},
["Cuscino da Salotto Zebrato"] = {
171779,
},
["Cuscino da Salotto Maculato"] = {
171780,
},
["Telecomando del Segatronchi Radiocomandato"] = {
171782,
},
["Positivo"] = {
171804,
},
["Bestia dei Fiumi di Zaffiro"] = {
171824,
},
["Sguazzafiumi Pelomusco"] = {
171825,
},
["Bestia dei Fiumi Dorsolimoso"] = {
171826,
},
["Infernale del Fuoco Infernale"] = {
171827,
},
["Falco delle Guglie Solare"] = {
171828,
},
["Destriero Crinecupo"] = {
171829,
},
["Calcabrezza Agile"] = {
171830,
},
["Mantoargenteo Addestrato"] = {
171831,
},
["Stallone Calcabrezza"] = {
171832,
},
["Brucaspine Pallido"] = {
171833,
},
["Montone da Guerra Malvagio"] = {
171834,
},
["Raptor da Guerra Malvagio"] = {
171835,
},
["Garn Fauciferree"] = {
171836,
},
["Zannafurente Cantaguerra"] = {
171837,
},
["Lupo Bianco Corazzato"] = {
171838,
},
["Lupo da Guerra Mantoferreo"] = {
171839,
},
["Infernale Fiammafredda"] = {
171840,
},
["Ringhiatore Addestrato"] = {
171841,
},
["Lupo Bianco Agile"] = {
171842,
},
["Metalupo Fumoso"] = {
171843,
},
["Metalupo Pelocinereo"] = {
171844,
},
["Tritastrade da Guerra"] = {
171845,
},
["Monocingolo dei Campioni"] = {
171846,
},
["Destriero Ardimanto"] = {
171847,
},
["Yeti da Guerra dello Sfidante"] = {
171848,
},
["Protogronn Mantosolare"] = {
171849,
},
["Predatore di Llothien"] = {
171850,
},
["Garn Urlocupo"] = {
171851,
},
["Gatto Esotico Maledetto"] = {
171912,
},
["Widget il Defunto"] = {
171915,
},
["Costume da \"Yogurt-Saron\""] = {
171930,
},
["Apprendimento Progetti"] = {
171936,
},
["Finalizzazione Edifici"] = {
171942,
},
["Costume Formidabile da Re dei Lich"] = {
171958,
},
["Costume da Melma"] = {
172004,
},
["Costume da Ghoul"] = {
172006,
},
["Costume da Abominio"] = {
172009,
},
["Costume da Geist"] = {
172017,
},
["Veleno di Ardipaludi"] = {
172023,
},
["Costume da Ragno"] = {
172022,
},
["Bocciolo di Rosa"] = {
172027,
},
["Fantasma Viola"] = {
172047,
},
["Sole Santo"] = {
172049,
},
["Demone della Notte"] = {
172052,
},
["Sparo di Cannalunga"] = {
172074,
},
["Piccone da Minatore del Peone"] = {
172100,
},
["Attivazione Ziri'ak"] = {
172102,
},
["Presa Gentile di Fiorletale"] = {
172107,
},
["Schegge di Vuoto"] = {
176875,
},
["Occhio di Anzu"] = {
172318,
172665,
},
["Venti Furiosi"] = {
184920,
},
["Antiveleno di Acquanera"] = {
172368,
172541,
},
["Olio di Ammonite del Fuoco"] = {
172376,
172542,
},
["Manuale: Sparizione"] = {
172399,
},
["Infusione di Vuoto"] = {
220335,
},
["Tenda"] = {
172413,
172501,
172502,
172503,
172504,
172505,
172507,
172508,
172509,
172510,
172511,
172512,
172513,
172514,
172515,
172516,
172517,
172518,
172519,
172520,
172521,
172522,
172523,
},
["Uovo di Dragone del Gelo"] = {
172445,
},
["Guardiano del Nido Antico"] = {
172632,
},
["Pergamena del Ripristino"] = {
172548,
},
["Infestazione Sovversiva"] = {
172609,
},
["Bacchetta della Morte"] = {
172641,
},
["Magnetite da Archeologo Draenoriana"] = {
172644,
},
["Mappa da Archeologo Draenoriana"] = {
172645,
},
["Bordo Seghettato"] = {
344311,
},
["Riflettore di Fuocogelo"] = {
172693,
},
["Pesce \"Cane\""] = {
172695,
},
["Pepe"] = {
181943,
242014,
},
["Accensione Falò"] = {
172809,
},
["Reliquia di Rukhmar"] = {
172929,
},
["Assalto Frantumante"] = {
278751,
},
["Cucciolo di Lanticora"] = {
172998,
},
["Api! API! APIIII!"] = {
173102,
},
["Tempesta del Gelo"] = {
173120,
363535,
364544,
},
["AUGH"] = {
173125,
},
["Tremori Rombanti"] = {
278709,
},
["Kill Credit to Player Only"] = {
345526,
},
["Scudo Scudotronico"] = {
173260,
173309,
},
["Meccanorazzo Esplosivo"] = {
173266,
173308,
},
["Centracuori di Hemet"] = {
173287,
173289,
},
["Marchio dei Guerci Insanguinati"] = {
173323,
},
["Mola di Forgiacciaio"] = {
173347,
},
["Bicornia di Veracciaio"] = {
173353,
173355,
},
["Bomba di Ghiaccio"] = {
173357,
214584,
},
["Ogre Spaventoso"] = {
173359,
},
["Pet Toy - Fetch Ball - Throw Ball (Murloc Plush)"] = {
173397,
},
["Piccola Palla"] = {
173416,
},
["Aumento di Livello!"] = {
173490,
},
["Spilla del Comandante della Guardia Branson"] = {
173520,
},
["Spora di Zangar"] = {
173532,
},
["Spora Cremisi"] = {
173542,
},
["Spora di Limombroso"] = {
173543,
},
["Spora Marina"] = {
173544,
},
["Spora Brillante"] = {
173547,
},
["Marchio della Sentinella"] = {
219064,
},
["Stendardo da Battaglia Temibile"] = {
173703,
175087,
},
["Illusione: Agilità"] = {
173716,
},
["Illusione: Maestro di Guerra"] = {
173717,
},
["Illusione: Berserker"] = {
173718,
},
["Illusione: Potenza Magica Superiore"] = {
173719,
},
["Illusione: Crociato"] = {
173720,
},
["Illusione: Forza Elementale"] = {
173721,
},
["Illusione: Carnefice"] = {
173722,
217253,
},
["Illusione: Armardente"] = {
173723,
},
["Illusione: Nascosto"] = {
173724,
},
["Illusione: Valanga"] = {
173725,
},
["Illusione: Rubavita"] = {
173726,
},
["Illusione: Mangusta"] = {
173727,
217255,
},
["Illusione: Veleno"] = {
173728,
217768,
},
["Illusione: Torrente di Potere"] = {
173729,
217263,
},
["Illusione: Vampamagica"] = {
173730,
},
["Illusione: Aggressione"] = {
173731,
},
["Illusione: Empietà"] = {
173732,
},
["Aluneth Scroll Text 01"] = {
173767,
},
["Aluneth Scroll Text 02"] = {
173774,
},
["Aluneth Scroll Text 03"] = {
173775,
},
["Aluneth Scroll Text 04"] = {
173776,
},
["Aluneth Scroll Text 05"] = {
173777,
},
["ROLKOR SPACCA"] = {
173835,
},
["Compendio dei Progetti per le Guarnigioni"] = {
173838,
},
["Pietrificazione Animale"] = {
173893,
},
["Spirito di Bashiok"] = {
173895,
},
["Kit da Birra degli Ogre"] = {
173910,
},
["Mazzalupagus"] = {
173914,
},
["Costume da Pirata dell'Orda di Ferro"] = {
173956,
},
["Richiamo della Madre dei Lupi"] = {
173982,
},
["Scheggia del Vuoto"] = {
174014,
1248973,
},
["Pozione della Visione dei Pallidi"] = {
174018,
},
["Tradimento Echeggiante"] = {
174021,
},
["Offerte della Madre dei Corvi"] = {
174031,
},
["Evocazione: Ringhiatore in Addestramento"] = {
174216,
},
["Evocazione: Zoccolofreddo in Addestramento"] = {
174218,
},
["Evocazione: Calcaradure in Addestramento"] = {
174219,
},
["Evocazione: Sguazzafiumi in Addestramento"] = {
174220,
},
["Evocazione: Zannapietra in Addestramento"] = {
174221,
},
["Evocazione: Mantoargenteo in Addestramento"] = {
174222,
},
["Riaddestramento Seguace"] = {
174254,
},
["Tiro Letale"] = {
272935,
},
["Creazione Modulo del Cristallo Arcano"] = {
174418,
},
["Verme Supremo"] = {
174471,
},
["Creazione Modulo di Controllo dell'Asta"] = {
174513,
},
["Creazione Modulo del Linguaggio Universale"] = {
174515,
},
["Creazione Modulo del Sistema di Raffreddamento"] = {
174521,
},
["Creazione Modulo di Potenza Ciclica"] = {
174522,
},
["Bel Pescetto!"] = {
174524,
},
["Pescepena"] = {
174528,
},
["Uova di Pesce"] = {
174551,
},
["Stimolazione Commerciante"] = {
174569,
},
["Corno Perduto di Nesingwary"] = {
174650,
},
["Pergamena di Invocazione: Yu'lon, la Serpe di Giada"] = {
174662,
},
["Chili della Legione"] = {
174707,
},
["Corno da Segnalazione"] = {
174760,
},
["Manuale: Ballerino"] = {
174828,
},
["Manuale: Esperto di Hearthstone"] = {
174829,
},
["Grazie!"] = {
174841,
},
["Piranha Selvaggio Crudo"] = {
174862,
},
["Accensione!"] = {
174914,
},
["Illusione: Succhiasangue"] = {
174979,
217262,
},
["Test Flask"] = {
175021,
},
["Illusione: Spirito di Giada"] = {
175070,
217266,
},
["Illusione: Marchio del Gelo"] = {
175071,
217448,
},
["Illusione: Lingua di Fuoco"] = {
175072,
217447,
},
["Illusione: Furia del Vento"] = {
175074,
217450,
},
["Illusione: Terra Benefica"] = {
175076,
217446,
},
["Illusione: Roccia Dura"] = {
175078,
217449,
},
["Illusione: Guarigione"] = {
175085,
217264,
},
["Illusione: Canto del Fiume"] = {
175086,
},
["Illusione: Fiamme di Ragnaros"] = {
217451,
},
["Banchetto Selvaggio"] = {
175215,
},
["Lusinga di Nat"] = {
175369,
},
["Potenziamento Solido"] = {
175439,
},
["Potenziamento Iperattivo"] = {
175456,
},
["Potenziamento Concentrato"] = {
175457,
},
["Carta di Hearthstone Autografata"] = {
175513,
},
["Salita a Lamacurva"] = {
175604,
},
["Salita a Karabor"] = {
175608,
},
["Valore del Concilio"] = {
175623,
},
["Artiglio degli Esiliati"] = {
175630,
},
["Teschio Beffardo"] = {
175632,
},
["Stendardo da Battaglia Motivante"] = {
175637,
176300,
},
["Draco di Smeraldo"] = {
175700,
},
["Item - 6.0 Reputation - Frostwolf Orcs - Honored - Trinket Proc Summon Guardian"] = {
175724,
},
["Item - 6.0 Reputation - Council of Exarchs - Honored - Trinket Proc Summon Guardian"] = {
175732,
},
["Item - 6.0 Reputation - Outcast Arakkoa - Honored - Trinket Proc Summon Guardian"] = {
175734,
},
["Item - 6.0 Reputation - Steamwheedle Preservation Society - Honored - Trinket Proc Summon Guardian"] = {
175736,
},
["Item - 6.0 Reputation - Laughing Skull Orcs - Honored - Trinket Proc Summon Guardian"] = {
175738,
},
["Item - 6.0 Reputation - Sha'tari Defense - Honored - Trinket Proc Summon Guardian"] = {
175740,
},
["Corsa di Ser Chelotto"] = {
175754,
},
["Suono Ticchettante"] = {
175759,
},
["Idolo degli Arakkoa"] = {
175761,
},
["Note Cartografiche di Draenor"] = {
175764,
},
["6.0 Pet Battles - Pet Supplies (Bulging)"] = {
175767,
},
["Ali degli Esiliati"] = {
175771,
},
["Pozione della Velocità Draenoriana"] = {
175790,
},
["Pozione dell'Azione Continua Draenoriana"] = {
175817,
},
["Rabbia Pura"] = {
175821,
},
["Cammino Acquatico Draenoriano"] = {
175841,
},
["Ladro di Sangue"] = {
175877,
},
["Segreto dell'Alchimia di Draenor"] = {
175880,
},
["Acquisizione Mappa del Tesoro: Landa di Fuocogelo"] = {
175887,
},
["Acquisizione Mappa del Tesoro: Valle di Torvaluna"] = {
175894,
},
["Acquisizione Mappa del Tesoro: Gorgrond"] = {
175895,
},
["Acquisizione Mappa del Tesoro: Talador"] = {
175896,
},
["Acquisizione Mappa del Tesoro: Guglie di Arakk"] = {
175897,
},
["Acquisizione Mappa del Tesoro: Nagrand"] = {
175898,
},
["Fischietto del Capitano"] = {
175914,
},
["Zanne Velenose"] = {
274590,
},
["Libro della Rinascita"] = {
176021,
},
["Caffè del Minatore"] = {
176049,
},
["Birra Stravagante di Grob"] = {
176057,
},
["Segreto della Sartoria di Draenor"] = {
176058,
},
["Mania Instabile"] = {
176059,
},
["Piccone da Minatore Conservato"] = {
176061,
},
["Spore Funeste"] = {
176064,
},
["Segreto dell'Oreficeria di Draenor"] = {
176087,
},
["Segreto della Conciatura di Draenor"] = {
176089,
},
["Segreto della Forgiatura di Draenor"] = {
176090,
},
["Pozione dell'Agilità Draenoriana del Combattente"] = {
176107,
},
["Pozione dell'Intelletto Draenoriana del Combattente"] = {
176108,
},
["Pozione della Forza Draenoriana del Combattente"] = {
176109,
},
["Tonico Curativo del Combattente"] = {
176114,
230038,
},
["Cucciolo di Pavone di Verdeterno"] = {
176137,
},
["Compagno della Sentinella"] = {
176140,
},
["Sussurri della Pazzia"] = {
176151,
},
["Evocazione: Invocatore del Vuoto"] = {
176166,
},
["Voidcaller Despawn Aura"] = {
176168,
},
["Spirito Eroico di Gamon"] = {
176179,
},
["Duplicazione Millhouse"] = {
176180,
},
["Barile Misterioso"] = {
176212,
},
["Piuma di Aviana"] = {
176282,
},
["Segnale di Pericolo di Lilian"] = {
176310,
},
["Elisir della Testa Annebbiata"] = {
176372,
},
["Consumo Birra della Testa Annebbiata"] = {
176378,
},
["[DND]Upgrade Ring"] = {
176394,
176906,
177059,
177068,
177072,
177073,
178030,
178031,
178032,
178033,
178034,
178035,
178036,
178037,
178038,
},
["Cera Famosa di Moroes"] = {
176438,
},
["Lancio Mela"] = {
176457,
},
["Perseveranza Folle di Kyb"] = {
176460,
},
["Dalle Ombre"] = {
184918,
},
["Tocco dei Naaru"] = {
176594,
},
["Totem di Fuocofuria"] = {
176595,
},
["Teschio Divertente"] = {
176665,
},
["Totem del Solletico"] = {
176669,
},
["Inalazione Anima"] = {
176681,
},
["Evocazione: Cristallo Difensivo di Shattrath"] = {
176706,
},
["Turbine Nero"] = {
176750,
},
["Goren Rotolante"] = {
176759,
},
["Pirostella Rotolante"] = {
176762,
},
["Richiamo Rischioso"] = {
176766,
},
["Salvezza dell'Anima"] = {
176785,
},
["Terrore del Tenditoio"] = {
176873,
},
["Visione dei Ciclopi"] = {
176876,
},
["Tum Tum"] = {
176878,
},
["Cura Corrosiva"] = {
176879,
},
["Emblema Tumultuoso"] = {
176881,
},
["Cristallo della Concentrazione Tumultuoso"] = {
176882,
},
["Fiala di Tossina Tumultuosa"] = {
176883,
},
["Reliquia della Mendacità Tumultuosa"] = {
176884,
},
["Sigillo della Sfida Tumultuoso"] = {
176885,
},
["Lettera Infuriata della Festa della Birra"] = {
176887,
},
["Tabellone di Hearthstone"] = {
176888,
},
["Carta di Hearthstone Dorata: Sire Jaraxxus"] = {
176889,
},
["Mano Vincente"] = {
176890,
},
["Evocazione: Spuntone"] = {
176893,
},
["Diario di Farondis"] = {
176894,
},
["Bandiera della Vittoria del Signore della Guerra"] = {
176897,
},
["Gnomambulatore"] = {
176898,
},
["Stendardo del Gladiatore"] = {
176899,
176900,
},
["Item - Attacks Proc Mastery [Fizzlebang's Folly]"] = {
176904,
},
["Bomba di Brillantini Superappiccicosi"] = {
176905,
},
["Item - Attacks Proc Strength [Bajheric Bangle]"] = {
176913,
},
["Item - Attacks Proc Haste [Everblooming Thorny Hibiscus]"] = {
176915,
},
["Item - Attacks Proc Agility [Pajeet-Nov's Perpetual Puzzle]"] = {
176918,
},
["Item - Attacks Proc Versatility [Bronzed Elekk Statue]"] = {
176930,
},
["Item - Attacks Proc Mastery [Formidable Fang]"] = {
176936,
},
["Item - Attacks Proc Haste [Formidable Relic of Blood]"] = {
176938,
},
["Item - Attacks Proc Mastery [Formidable Jar of Doom]"] = {
176940,
},
["Item - Attacks Proc Mastery [Formidable Orb of Putrescence]"] = {
176942,
},
["Item - Attacks Proc Haste [Formidable Censer of Faith]"] = {
176944,
},
["Delvar Pugnoferreo"] = {
176948,
},
["Guardaselve Kaalya"] = {
176949,
},
["Guardaselve Chel"] = {
176950,
},
["Roona"] = {
176951,
},
["Artigiano Romuul"] = {
176952,
},
["Vendicatrice Onaala"] = {
176953,
},
["Ingegnere Andren"] = {
176954,
},
["Shelly Hamby"] = {
176955,
},
["Qiana Lunascura"] = {
176956,
},
["Daleera Zannastrale"] = {
176957,
},
["Rulkan"] = {
176958,
},
["Fiona"] = {
176959,
},
["Ammiraglio Taylor"] = {
176960,
},
["Difensore Illona"] = {
176961,
},
["Polpetta"] = {
176962,
},
["Dagg"] = {
176963,
},
["Nat Pagle"] = {
176964,
},
["Arcimago Vargoth"] = {
176965,
},
["Filark il Sempreverde"] = {
176966,
},
["Aknor Grandacciaio"] = {
176967,
},
["Tormmok"] = {
176969,
},
["Blook"] = {
176970,
},
["Millhouse Manalampo"] = {
176971,
},
["Lantresor della Lama"] = {
176972,
},
["Mantodoro"] = {
176973,
},
["Abu'gar"] = {
176975,
},
["Item - Attacks Proc Versatility [Mote of the Mountain]"] = {
176976,
},
["Croman"] = {
176977,
},
["Item - Attacks Proc Critical Strike [Immaculate Living Mushroom]"] = {
176979,
},
["Item - Attacks Proc Haste [Heart of the Fury]"] = {
176981,
},
["Item - Attacks Proc Critical Strike [Stoneheart Idol]"] = {
176983,
},
["Kimzee Brillabotti"] = {
176985,
},
["Kurekk"] = {
176986,
},
["Item - Attacks Proc Haste [Blackheart Enforcer's Medallion]"] = {
176987,
},
["Sacerdote dell'Artiglio Ishaal"] = {
176988,
},
["Ziri'ak"] = {
176990,
},
["Leorajh"] = {
176991,
},
["Sollazzo-Bot 8000"] = {
176992,
},
["Vincolatrice d'Anime Tuulani"] = {
176993,
},
["Ahm"] = {
176994,
},
["Leeroy Jenkins"] = {
176996,
},
["Choluna"] = {
176997,
},
["Thisalee Alacorvina"] = {
176998,
},
["Alexi Barov"] = {
176999,
},
["Weldon Barov"] = {
177000,
},
["Penny Mordichiappe"] = {
177002,
},
["Glirin"] = {
177003,
},
["Bruto"] = {
177004,
},
["Combattente delle Fosse Vaandaam"] = {
177005,
},
["Spirito di Xazz l'Ossuto"] = {
177006,
},
["Guardaselve Erdanii"] = {
177007,
},
["Chierico Maluuf"] = {
177008,
},
["Karg Furiarossa"] = {
177009,
},
["Professoressa Fiammavile"] = {
177010,
},
["Rukaryx Albafurente"] = {
177011,
},
["Ghignaossa"] = {
177012,
},
["Vendicatrice Heluun"] = {
177013,
},
["Guardaboschi Oscura Velonara"] = {
177014,
},
["Hulda Lamaombra"] = {
177015,
},
["Magistro Krelas"] = {
177017,
},
["Magistra Serena"] = {
177018,
},
["Vivianne"] = {
177019,
},
["Lokra"] = {
177020,
},
["Maestra di Spade Na'shra"] = {
177021,
},
["Cacciagronn Rokash"] = {
177022,
},
["Mulverick"] = {
177024,
},
["Ka'la"] = {
177025,
},
["Olin Manto Ombroso"] = {
177027,
},
["Cacciatore dell'Ombra Rala"] = {
177028,
},
["Kaz l'Urlatrice"] = {
177029,
},
["Benjamin Gibb"] = {
177030,
},
["Aeda Albaluce"] = {
177031,
},
["Item - Attacks Proc Haste [Meaty Dragonspine Trophy]"] = {
177036,
},
["Item - Attacks Proc Mastery [Balanced Fate]"] = {
177039,
},
["Item - Attacks Proc Critical Strike [Tectus' Beating Heart]"] = {
177041,
},
["Segreto dell'Incantamento di Draenor"] = {
177043,
},
["Item - Attacks Proc Mastery [Screaming Spirits]"] = {
177044,
},
["Segreto della Runografia di Draenor"] = {
177045,
},
["Item - Attacks Proc Critical Strike [Howling Soul]"] = {
177047,
},
["Item - Attacks Proc Haste [Instability]"] = {
177052,
},
["Segreto dell'Ingegneria di Draenor"] = {
177054,
},
["Item - Attacks Proc Versatility [Gazing Eye]"] = {
177055,
},
["Item - Attacks Proc Mastery [Blast Furnace]"] = {
177057,
},
["Item - Attacks Proc Spirit [Squeak Squeak]"] = {
177062,
},
["Item - Attacks Proc Critical Strike [Elemental Shield]"] = {
177064,
},
["Rimedio Selvaggio"] = {
177154,
},
["Item - Attacks Proc Archmage's Incandescence"] = {
177163,
},
["Item - Attacks Proc Archmage's Greater Incandescence"] = {
177171,
},
["Tecnica con la Spada"] = {
177189,
},
["Morketh Urlalame"] = {
177190,
},
["Miall"] = {
177191,
},
["Medaglione del Difensore Sha'tari"] = {
177192,
},
["Sentiero del Vuoto"] = {
177206,
},
["Travestimento da Botani"] = {
177207,
},
["Chimera Giovane Albina"] = {
177212,
},
["Sentiero del Fuoco"] = {
177214,
},
["Cucciolo di Kaliri"] = {
177215,
},
["Mucca Pigmea"] = {
177216,
},
["Talbuk Giovane"] = {
177218,
},
["Zoccolino"] = {
177219,
},
["Zefiro Malizioso"] = {
177221,
},
["Gelino Scherzoso"] = {
177222,
},
["Murena Scagliafolgore"] = {
177223,
},
["Pietroide Ridente"] = {
177224,
},
["Fiamma Ridacchiante"] = {
177225,
},
["Bocciolo Spazzacardi"] = {
177226,
},
["Kaliri del Fuoco Solare"] = {
177227,
},
["Scorpide Pungimorte"] = {
177228,
},
["Scarabeo Gusciosabbioso"] = {
177229,
},
["Cucciolo Fiammeggiante"] = {
177230,
},
["Urtanocche Sintetico"] = {
177231,
},
["Argi"] = {
177232,
},
["Barrito"] = {
177233,
},
["Grommloc"] = {
177234,
},
["Capretto Zoccoloduro"] = {
177235,
},
["Ragnetto Telafiamma"] = {
177236,
},
["Crostaceo Gusciobrillante"] = {
177237,
},
["Serpente d'Ossa"] = {
177238,
},
["Polipotto"] = {
177239,
},
["Polpetto"] = {
177240,
},
["Poro"] = {
177241,
},
["Barnaby"] = {
177242,
},
["Capitano Nibs"] = {
177243,
},
["Capitan Oblò"] = {
177244,
},
["Macchina d'Assedio Sovraccarica"] = {
177246,
},
["Demolitore Sovraccarico"] = {
177247,
},
["Pugno in Pancia"] = {
177248,
},
["Scarpe da Allenamento"] = {
177250,
},
["Ruote da Allenamento"] = {
177257,
},
["Testa di Ogre Gigante"] = {
177258,
},
["Acido Orribile"] = {
177260,
},
["Depistaggio Magico"] = {
177261,
},
["Intreccio d'Anime"] = {
177263,
},
["Agilità degli Arakkoa"] = {
177265,
},
["Pugnalata alle Spalle Migliorata"] = {
177266,
},
["Proclamazione Eroica"] = {
177267,
},
["Fiore Eterno"] = {
177270,
},
["Spezzarti"] = {
177271,
},
["Difesa Titanica"] = {
177272,
},
["Utilizzo Effige"] = {
177301,
},
["Creazione Effige"] = {
177302,
},
["Succo di Ombrobacche"] = {
177304,
},
["Lanterna del Vuoto"] = {
177305,
},
["Cannone Anti-animale"] = {
177309,
},
["Grilletto di Puroferro"] = {
177363,
},
["Lucidità Improvvisa"] = {
177594,
},
["Colpo di Fortuna"] = {
177597,
367464,
},
["Travestimento da Guerriero Kor'kron"] = {
177655,
},
["Bandiera della Vittoria"] = {
177739,
177759,
},
["Fregio della Lancia di Vol'jin"] = {
177780,
},
["Fregio dell'Avanguardia di Wrynn"] = {
177781,
},
["Apertura Porta Arrugginita"] = {
177956,
},
["Potere Accumulato"] = {
178122,
},
["Scarica d'Esperienza"] = {
178188,
223985,
227183,
227184,
227186,
227187,
227188,
227189,
227190,
227191,
227192,
227193,
227194,
227196,
227197,
227198,
227199,
227200,
233567,
241413,
286218,
287057,
1303631,
},
["Tamburi della Furia"] = {
178207,
178208,
},
["Corazza di Ferro"] = {
178209,
178217,
178225,
178227,
},
["Gambali di Ferro"] = {
178210,
178218,
178221,
178228,
},
["Guanti di Ferro"] = {
178211,
178219,
178222,
178229,
},
["Elmo di Ferro"] = {
178212,
178216,
178224,
178226,
},
["Spallacci di Ferro"] = {
178213,
178220,
178223,
178230,
},
["Ascia di Forgiacciaio"] = {
178243,
},
["Scudo Difesa di Forgiacciaio"] = {
178245,
},
["Tarocco Stregato"] = {
178248,
},
["Rimescolamento dello Spirito"] = {
178251,
178252,
178253,
178254,
},
["Costume da Orco Cantaguerra"] = {
178305,
},
["Illusione: Tirannia Gloriosa"] = {
217454,
},
["Illusione: Vittoria Primordiale"] = {
217455,
},
["What Must Be Done: Collect Remains Item Pickup Kill Credit"] = {
178397,
},
["Brodo di Arrosto di Yak"] = {
178398,
},
["Creazione Incantamento per Armatura"] = {
178444,
212000,
240860,
},
["Creazione Incantamento per Arma"] = {
178445,
},
["Energia Fatua"] = {
224153,
},
["Potenziamento Seguace"] = {
178473,
},
["Cibo del Combattente"] = {
193399,
201514,
201541,
201561,
},
["Guida: Tiratore Scelto"] = {
178545,
},
["Cristallo Incantato del Congelamento"] = {
178651,
},
["Cristallo Incantato del Ripristino"] = {
178653,
},
["Fiala Duratura della Rapidità"] = {
178660,
},
["Gemma dell'Anima"] = {
178787,
},
["Evocazione: Barile di Bandane"] = {
179001,
},
["Pila di Armi"] = {
179071,
281937,
},
["Tonaca dell'Accademia di Nar'thalas"] = {
179186,
},
["Cappello dell'Accademia di Nar'thalas"] = {
179187,
},
["Bacchetta Tonaca dell'Accademia di Nar'thalas"] = {
179188,
},
["Libro dell'Accademia di Nar'thalas"] = {
179189,
},
["\"Nitroglicerina\" di Brillabotti"] = {
179198,
},
["Evocazione: Meccanomoto con Conducente"] = {
179244,
},
["Evocazione: Dueruote con Conducente"] = {
179245,
},
["Credit"] = {
179340,
179708,
179722,
179723,
179726,
179728,
179729,
179730,
179736,
179754,
179757,
179759,
179789,
179931,
179932,
179933,
179940,
180027,
180095,
180096,
180097,
},
["Graffiavuoto della Stella Oscura"] = {
179478,
},
["Sigillare la Fenditura"] = {
179501,
},
["Cenere alla Cenere"] = {
179546,
363677,
364370,
},
["Sostituzione Attacco Disarmato"] = {
189023,
},
["Grotesque"] = {
179811,
},
["Abissius"] = {
179831,
},
["Frammento della Rabbia"] = {
179832,
},
["Frammento della Sofferenza"] = {
179833,
},
["Frammento del Desiderio"] = {
179834,
},
["Sorella della Tentazione"] = {
179835,
},
["Puzzomarcio"] = {
179836,
},
["Fuoco Fatuo di Hyjal"] = {
179837,
},
["Microdifensore Lamasolare"] = {
179838,
},
["Cucciolo del Caos"] = {
179839,
},
["Servitore Miserabile"] = {
179840,
},
["K'rino"] = {
179841,
},
["Cancel Backup Aura"] = {
179856,
},
["Sguardo di Lunacupa"] = {
179869,
},
["Piuma di Arakkoa Doppiamente Maledetta"] = {
179872,
},
["Scrutatore di Lunacupa"] = {
179873,
},
["Lancio Anelli"] = {
179880,
},
["Telecomando del Giocattolo Radiocomandato"] = {
179892,
},
["Madre Anziana Geyah"] = {
179922,
},
["Kal'gor l'Onorevole"] = {
179923,
},
["Bruma Pietrarapida"] = {
179925,
},
["Insegna dell'Attrazione"] = {
179942,
},
["Cura delle Ferite"] = {
240165,
342600,
},
["Fiala del Mangiafuoco"] = {
179950,
},
["Minizeppelin da Corsa"] = {
179954,
},
["Bandiera a Scacchi"] = {
179969,
},
["Cannone di Lunacupa"] = {
179971,
},
["Spasmi di Morte"] = {
278659,
},
["Piuma Solare di Rukhmar"] = {
180420,
},
["Ricordo Sacro di Rukhmar"] = {
180441,
},
["Fiera delle Rune Mistica"] = {
180545,
},
["Stimolatore da Combattimento"] = {
180550,
},
["Benedizione di Aggramar"] = {
197102,
},
["Miniaturizzatore per Guardia del Corpo"] = {
181642,
},
["Sblocco \"Leggende di Azeroth\""] = {
180698,
},
["Riaddestramento Abilità Seguace"] = {
180702,
},
["Riaddestramento Caratteristiche Seguace"] = {
180703,
},
["Sblocco \"La Legione Infuocata\""] = {
180706,
},
["Ordini per la Missione Perduta"] = {
180744,
},
["Rotolo di Calamaro Salato"] = {
180757,
},
["Anguilla Sottaceto"] = {
180758,
},
["Lupo di Mare Jumbo"] = {
180759,
},
["Filetto di Frustaliana Nera"] = {
180760,
},
["Storione al Burro"] = {
180761,
},
["Sushi di Eleotride"] = {
180762,
},
["Richiamo del Fuoco"] = {
299391,
},
["Rapporto dell'Esploratore della Guarnigione"] = {
180833,
},
["Recupero Brandicenere"] = {
180850,
225110,
},
["Commissione: Stalla"] = {
180905,
},
["Commissione: Segheria"] = {
180906,
},
["Sangue di Malinoth"] = {
180953,
},
["Cure Ricevute Migliorate"] = {
180959,
},
["Salute Migliorata"] = {
180960,
},
["Rigenerazione della Salute Migliorata"] = {
180961,
},
["Probabilità di Critico Migliorata"] = {
180962,
},
["Celerità Migliorata"] = {
180963,
},
["Danni Critici Migliorati"] = {
180964,
},
["Velocità di Movimento Migliorata"] = {
180965,
},
["Danni Fisici Subiti Ridotti"] = {
180966,
},
["Reduced CC"] = {
180967,
},
["Danni Periodici Migliorati"] = {
180968,
},
["Danni del Famiglio Migliorati"] = {
180969,
},
["Potenza Migliorata"] = {
180970,
},
["Pietra Evolutiva Definitiva"] = {
181062,
370183,
},
["Mistura Instabile di Reshad"] = {
181071,
},
["Cuore di Quercia"] = {
181072,
},
["Granpietra Runica"] = {
181083,
},
["Stendardo dell'Orda di Ferro Insanguinato"] = {
181084,
},
["Tumulotto"] = {
181086,
},
["Faro della Legione"] = {
181088,
},
["Reliquia Arcana di Altomaglio"] = {
181095,
},
["Commissione: Fortilizio dei Nani"] = {
181215,
},
["Commissione: Fucina di Guerra"] = {
181217,
},
["Commissione: Giardino d'Erbalismo"] = {
181219,
181220,
},
["Commissione: Miniera"] = {
181221,
181222,
},
["Commissione: Laboratorio Alchemico"] = {
181228,
181229,
181507,
},
["Commissione: Forgia"] = {
181230,
181231,
181520,
},
["Commissione: Studio d'Incantamento"] = {
181232,
181233,
181524,
},
["Commissione: Bottega d'Ingegneria"] = {
181234,
181235,
181525,
},
["Commissione: Ateneo di Runografia"] = {
181236,
181237,
181519,
},
["Commissione: Boutique d'Oreficeria"] = {
181238,
181239,
181522,
},
["Commissione: Conceria"] = {
181240,
181241,
181518,
},
["Commissione: Atelier di Sartoria"] = {
181242,
181243,
181521,
},
["Commissione: Santuario del Gladiatore"] = {
181244,
},
["Commissione: Emporio"] = {
181245,
181246,
},
["Commissione: Stabilimento degli Gnomi"] = {
181249,
},
["Commissione: Officina dei Goblin"] = {
181250,
},
["Ordini per il Completamento delle Missioni"] = {
181253,
},
["Sblocco \"L'ira del Re dei Lich\""] = {
181277,
},
["Sblocco \"La Devastazione\""] = {
181280,
},
["Rivelazione della Luce"] = {
430551,
},
["6.1 Pet Battles - Pet Supplies (Traveler's)"] = {
181405,
},
["Oscurità Crescente"] = {
443760,
},
["Manuale: Amico Ogre"] = {
181523,
},
["Manuale: Ornitologo"] = {
181529,
},
["Manuale: Compagnia Selvaggia"] = {
181530,
},
["Manuale: Virtù Meccaniche"] = {
181531,
},
["Sblocco \"Cuore di Pandaria\""] = {
181570,
},
["Sblocco \"Mondi assediati\""] = {
181575,
},
["Sblocco \"Roccavento\""] = {
181576,
},
["Sblocco \"Mare aperto\""] = {
181577,
},
["Sblocco \"Forgiardente\""] = {
181578,
},
["Sblocco \"Montagna fredda\""] = {
181579,
},
["Sblocco \"Canto notturno\""] = {
181580,
},
["Sblocco \"Gnomeregan\""] = {
181581,
},
["Sblocco \"Rabberciopoli\""] = {
181583,
},
["Sblocco \"Exodar\""] = {
181584,
},
["Sblocco \"Maledizione dei Worgen\""] = {
181585,
},
["Sblocco \"Orgrimmar\""] = {
181586,
},
["Sblocco \"Marcia di guerra\""] = {
181587,
},
["Sblocco \"Sepulcra\""] = {
181588,
},
["Sblocco \"Picco del Tuono\""] = {
181589,
},
["Sblocco \"Pianure di Mulgore\""] = {
181590,
},
["Sblocco \"Vudù di Zul'gurub\""] = {
181591,
},
["Sblocco \"Gli Zandalari\""] = {
181592,
},
["Sblocco \"Lunargenta\""] = {
181596,
},
["Sblocco \"Salviamo il Capoguerra\""] = {
181598,
},
["Sblocco \"Sentiero del Monaco\""] = {
181599,
},
["Sblocco \"Canzone di Liu Lang\""] = {
181600,
},
["Sblocco \"Angelico\""] = {
181601,
},
["Sblocco \"Fantasma\""] = {
181602,
},
["Sblocco \"Montagne\""] = {
181603,
},
["Sblocco \"Magia\""] = {
181604,
},
["Sblocco \"Il Tempio Nero\""] = {
181605,
},
["Sblocco \"Invincibile\""] = {
181607,
},
["Sblocco \"L'opera di Karazhan\""] = {
181609,
},
["Sblocco \"Il Torneo d'Argento\""] = {
181611,
},
["Evocazione: Spirito del Sangue"] = {
181626,
},
["Tomo degli Iperelementi"] = {
181638,
},
["Trasmutazione: Sangue Selvaggio"] = {
181643,
},
["Tomo delle Pietre"] = {
181651,
},
["Missione Esplorativa"] = {
181652,
},
["Sblocco \"Lamento degli Alti Nobili\""] = {
181654,
},
["Sblocco \"Drago Fatato\""] = {
181655,
},
["Sblocco \"Totem di Faucebigia\""] = {
181656,
},
["Sblocco \"Montagne del tuono\""] = {
181657,
},
["Sblocco \"Giostra di Lunacupa\""] = {
181658,
},
["Sblocco \"Isola di Shalandis\""] = {
181659,
},
["Camuffamento da Kvaldir"] = {
193226,
},
["Fermezza Selvaggia"] = {
181706,
},
["Fotocamera S.E.L.F.I.E."] = {
181765,
},
["Lanterna di Helira"] = {
181790,
},
["Forza d'Ombra"] = {
308914,
},
["Kit di Lenti per Fotocamera S.E.L.F.I.E."] = {
181883,
},
["Fotocamera S.E.L.F.I.E. v2"] = {
181884,
},
["Santuario Benedetto"] = {
273313,
},
["Audiofono Portatile"] = {
182015,
},
["Benedizione di Elothir"] = {
182111,
},
["Forgiatura Primordiale"] = {
182116,
},
["Ingegneria Primordiale"] = {
182120,
},
["Conciatura Primordiale"] = {
182121,
},
["Sartoria Primordiale"] = {
182123,
},
["Runografia Primordiale"] = {
182125,
},
["Oreficeria Primordiale"] = {
182127,
},
["Vincolo Temporale"] = {
182129,
},
["Vilcucciolo"] = {
184480,
},
["Amo Tagliente"] = {
182226,
},
["Murloc del Profondo"] = {
182284,
},
["Ottavino del Fuoco Focoso"] = {
182346,
},
["Foto B.O.M.B."] = {
182512,
},
["Camuffamento da Orsocorvo"] = {
192999,
},
["Acqua di Pozzo Lunare"] = {
182536,
},
["Richiamo di Odyn"] = {
182568,
},
["Aspetto di Ursol"] = {
182665,
},
["Aspetto di Shakama"] = {
182723,
},
["Aspetti di Elune"] = {
182724,
},
["_JKL Test Item In Spell Cast"] = {
182810,
},
["Annientatore di Vilacciaio"] = {
182912,
},
["Antibracci di Fagliaroccia"] = {
182928,
182962,
182970,
},
["Cintura Foderata di Fagliaroccia"] = {
182929,
182963,
182971,
},
["Spallacci di Fagliaroccia"] = {
182930,
182964,
182972,
},
["Gambiere di Fagliaroccia"] = {
182931,
182965,
191931,
},
["Elmo di Fagliaroccia"] = {
182932,
182966,
191929,
},
["Guanti Lunghi di Fagliaroccia"] = {
182933,
182967,
191930,
},
["Stivali di Fagliaroccia"] = {
182934,
182968,
191928,
},
["Pettorale Corazzato di Fagliaroccia"] = {
182935,
182969,
182973,
},
["7.0 Vignette PH Fake Rares"] = {
182939,
},
["Bracciali Foderati di Demonacciaio"] = {
182944,
182974,
182982,
},
["Cintura Foderata di Demonacciaio"] = {
182945,
182975,
182983,
},
["Paraspalle di Demonacciaio"] = {
182946,
182976,
182984,
},
["Gambiere Rinforzate di Demonacciaio"] = {
182947,
182977,
182985,
},
["Elmo di Demonacciaio"] = {
182948,
182978,
182986,
},
["Guanti Lunghi di Demonacciaio"] = {
182949,
182979,
182987,
},
["Stivali di Demonacciaio"] = {
182950,
182980,
182988,
},
["Pettorale Corazzato di Demonacciaio"] = {
182951,
182981,
182989,
},
["Tesori di Stromheim"] = {
182957,
},
["Tesori di Azsuna"] = {
182958,
},
["Parazoccoli di Fagliaroccia"] = {
182993,
182999,
},
["Alatorva Corrotto"] = {
183117,
},
["Utilizzo Forgia"] = {
183149,
},
["Set d'Armatura di Fagliaroccia"] = {
183359,
},
["Globo della Distruzione"] = {
225133,
},
["Infusione Elementale"] = {
218295,
},
["Prosciugamento Essenza"] = {
444401,
1224458,
},
["Dissolvimento"] = {
265007,
},
["Adescamento Alfa degli Alafuriosa"] = {
183546,
},
["Pergamena Runica"] = {
183614,
},
["Rabbia degli Eredar"] = {
183617,
},
["Guardia di Sargeras"] = {
183650,
},
["Infusione di Vileffetti"] = {
183659,
},
["Nell'Ombra"] = {
183666,
},
["Fregio di Torvaluna Dissacrato"] = {
183775,
},
["Tecnostruzzo da Guerra Malvagio"] = {
183889,
},
["Sfida agli Artiglionero!"] = {
183918,
183973,
183975,
},
["Incensiere Maligno"] = {
183927,
},
["Intuizione Improvvisa"] = {
183929,
},
["Piuma Maledetta di Anzu"] = {
183932,
},
["Fame Interminabile"] = {
183942,
242536,
},
["Sguardo Aspro di Sethe"] = {
183951,
},
["Fiala di Acqualuna"] = {
183959,
},
["Profezia della Paura"] = {
184066,
},
["Lancio Tentacolo"] = {
356439,
},
["Frammento di Spirito"] = {
221873,
},
["Follia Ululante"] = {
184249,
},
["Spruzzo di Sangue del Signore delle Fosse"] = {
184257,
},
["Specchio Ardente"] = {
184270,
},
["Condensatore d'Anima"] = {
184291,
},
["Lingotto di Demonacciaio"] = {
184442,
},
["Deposito di Fagliaroccia"] = {
184454,
184456,
184457,
},
["Cucciolo Fatuo Perduto"] = {
184481,
},
["Cucciolo delle Ceneri"] = {
184482,
},
["Vena di Fagliaroccia"] = {
184484,
184485,
184486,
},
["Fagliaroccia Vivente"] = {
184488,
184489,
184490,
},
["Deposito di Vilardesia"] = {
184492,
184493,
184494,
},
["Vena di Vilardesia"] = {
184496,
184497,
184498,
},
["Vilardesia Vivente"] = {
184500,
184501,
184502,
},
["Zolfo Infernale"] = {
184504,
184505,
},
["Vilscudo"] = {
253277,
256055,
},
["Fusione degli Spiriti"] = {
184618,
},
["Emissione di Vilombra"] = {
184670,
},
["Fiala della Vilpurificazione"] = {
184727,
},
["Occhio Morto di Kilrogg"] = {
184762,
},
["Decreto della Despota"] = {
184767,
},
["Celerità Felina"] = {
184877,
},
["Guardiano Animoso"] = {
184878,
},
["Spira Empia"] = {
184897,
},
["Annientamento Congelato"] = {
184898,
},
["Signore delle Bestie"] = {
184900,
},
["Vista Lunga"] = {
184901,
},
["Arcanista Selvaggio"] = {
184903,
},
["Piroimpeto"] = {
184904,
},
["Lancia Frantumante"] = {
184905,
},
["Elusione Movimenti"] = {
184906,
},
["Sole Furioso"] = {
184908,
},
["Luce Amplificata"] = {
184909,
},
["Dono del Salvatore"] = {
184910,
},
["Focus della Vendetta"] = {
184911,
},
["Disciplina del Naaru"] = {
184912,
},
["Guarigione Completa"] = {
184914,
},
["Fatica Mentale"] = {
184915,
},
["Mutilatore Tossico"] = {
184916,
},
["Lama Sbudellante"] = {
184917,
},
["Bassa Marea"] = {
184921,
},
["Epidemia"] = {
184922,
},
["Sciame di Gul'dan"] = {
184923,
},
["Lambito dalle Fiamme"] = {
184924,
},
["Impeto Tattico"] = {
184925,
},
["Kodo da Guerra Malvagio"] = {
185052,
},
["Campana dell'Incubo"] = {
185055,
},
["Torcia Accesa"] = {
185109,
244846,
1281488,
1281490,
1281518,
1299520,
1299521,
},
["Fiala Cremisi"] = {
212198,
224557,
},
["Avventuriero di Lunacupa"] = {
185381,
},
["Oscurità Inchiostrata"] = {
185394,
},
["Scossa Nitroelettronica"] = {
185443,
},
["Fiasca della Supremazia"] = {
185464,
},
["Tintura della Supremazia"] = {
185470,
},
["Fiasca della Flessibilità"] = {
185471,
},
["Tintura della Flessibilità"] = {
185472,
},
["Fiasca della Deviazione"] = {
185474,
},
["Tintura della Deviazione"] = {
185475,
},
["Tintura della Destrezza"] = {
185476,
},
["Fiasca della Destrezza"] = {
185477,
},
["Fiasca della Difesa"] = {
185478,
},
["Tintura della Difesa"] = {
185479,
},
["Fiasca della Divergenza"] = {
185480,
},
["Tintura della Divergenza"] = {
185481,
},
["Fiasca dell'Alacrità"] = {
185482,
},
["Tintura dell'Alacrità"] = {
185483,
},
["Fiasca della Precisione"] = {
185484,
},
["Tintura della Precisione"] = {
185485,
},
["Tonico Curativo di Lunacupa"] = {
185490,
},
["Pozione di Cura del Gladiatore"] = {
185491,
},
["Ciambella di Lunacupa di Ieri"] = {
185587,
},
["Granchio Fantaguscio"] = {
185591,
},
["Blorp"] = {
185601,
},
["Costruzione Fregata"] = {
185603,
189658,
},
["Pompa di Sentina"] = {
185606,
},
["Grosso Razzo Rosso"] = {
185696,
},
["Filetto alle Foglie di Limone"] = {
185703,
185704,
},
["Banchetto Fantasia di Lunacupa"] = {
185705,
185706,
},
["Banchetto di Pesce in Crosta"] = {
185708,
185709,
},
["Fischietto da Marinaio"] = {
185712,
},
["Tesori di Val'sharah"] = {
185719,
},
["Richiamo Selvaggio"] = {
206332,
336742,
},
["Costruzione Sottomarino"] = {
185842,
189660,
},
["Bracciali di Fildiseta"] = {
185934,
185942,
},
["Cintura di Fildiseta"] = {
185935,
185943,
},
["Spalline di Fildiseta"] = {
185936,
185944,
},
["Pantaloni di Fildiseta"] = {
185937,
208353,
},
["Cappuccio di Fildiseta"] = {
185938,
208351,
},
["Guanti di Fildiseta"] = {
185939,
208350,
},
["Calzari di Fildiseta"] = {
185940,
208352,
},
["Tonaca di Fildiseta"] = {
185941,
185945,
},
["Bracciali di Fildiseta Infusa"] = {
185946,
185954,
},
["Cintura di Fildiseta Infusa"] = {
185927,
185947,
185955,
},
["Spalline di Fildiseta Infusa"] = {
185928,
185948,
185956,
},
["Pantaloni di Fildiseta Infusa"] = {
185929,
185949,
185957,
},
["Cappuccio di Fildiseta Infusa"] = {
185930,
185950,
185958,
},
["Guanti di Fildiseta Infusa"] = {
185931,
185951,
185959,
},
["Calzari di Fildiseta Infusa"] = {
185932,
185952,
185960,
},
["Tonaca di Fildiseta Infusa"] = {
185933,
185953,
185961,
},
["Marchio sul Bersaglio"] = {
186052,
300618,
416112,
},
["Ombra di Fildiseta"] = {
186091,
},
["Manto di Fildiseta"] = {
186094,
},
["Mantella di Fildiseta"] = {
186097,
},
["Drappo di Fildiseta"] = {
186100,
},
["Ombra di Fildiseta Infusa"] = {
186106,
186107,
186108,
},
["Manto di Fildiseta Infusa"] = {
186109,
186110,
186111,
},
["Mantella di Fildiseta Infusa"] = {
186112,
186113,
186114,
},
["Drappo di Fildiseta Infusa"] = {
186115,
186116,
186117,
},
["Lame del Principe Caduto"] = {
190435,
},
["Costruzione Galeone"] = {
186222,
189659,
},
["Costruzione Caravella"] = {
186223,
},
["Costruzione Portaerei"] = {
186225,
},
["Rude"] = {
186299,
},
["Metalupo Infernale"] = {
186305,
},
["Gran Maestro delle Arene"] = {
186318,
},
["Fermezza del Campione"] = {
186323,
},
["Diligenza del Campione"] = {
186325,
},
["Eruzione del Vuoto"] = {
1310208,
},
["Borsa di Fildiseta"] = {
186388,
},
["Set d'Armatura di Fildiseta"] = {
186514,
},
["Aliante Sgangherato"] = {
186530,
},
["Barile di Piaga Ardente"] = {
186745,
},
["Conversazione"] = {
363492,
},
["Protogronn Vilsangue del Gladiatore Primordiale"] = {
186828,
},
["Raffinatura Cristallo"] = {
186840,
},
["Camuffamento da Sporoide"] = {
186842,
},
["Marchia Bersaglio"] = {
186851,
252103,
},
["Vigore Sacro"] = {
186987,
},
["Antinebbia Abbaglianti"] = {
187001,
},
["Squali Addestrati"] = {
187002,
},
["Tomo dei Segreti"] = {
187146,
},
["Gioiello del Fuoco Infernale"] = {
187150,
},
["Esame"] = {
214263,
},
["Manto dello Spirito"] = {
187349,
},
["Segnalazione Cannoni"] = {
187352,
},
["Immagine Mistica"] = {
187356,
},
["Sporofago Luminoso"] = {
187376,
},
["Odyn's Horn - \"Defeat the Gatekeeper:Awaken the Gatekeeper\""] = {
187378,
},
["Alaspora Polveroso"] = {
187383,
},
["Cucciolo di Spinarossa"] = {
187384,
},
["Osso Indistruttibile"] = {
187399,
},
["Teschio del Capo Pazzo"] = {
187451,
},
["Essenza Bruciata Poderosa"] = {
187489,
},
["Essenza di Forgiacciaio Poderosa"] = {
187490,
},
["Essenza di Veracciaio Poderosa"] = {
187491,
},
["Essenza di Malastoffa Poderosa"] = {
187492,
},
["Taladite dell'Amplificazione Poderosa"] = {
187493,
},
["Cristallo dell'Arma Poderoso"] = {
187494,
},
["Tarocco Stregato Poderoso"] = {
187495,
},
["Termoattivatore Avanzato"] = {
187496,
},
["Silenziatore Bidirezionale"] = {
187497,
},
["Essenza Bruciata Indomita"] = {
187513,
},
["Essenza di Forgiacciaio Indomita"] = {
187514,
},
["Essenza di Veracciaio Indomita"] = {
187515,
},
["Essenza di Malastoffa Indomita"] = {
187516,
},
["Taladite dell'Amplificazione Indomita"] = {
187517,
},
["Cristallo dell'Arma Indomito"] = {
187518,
},
["Tarocco Stregato Indomito"] = {
187519,
},
["Percussore di Taladite"] = {
187520,
},
["Lenti Bloccaspettro"] = {
187521,
},
["Scoperta"] = {
205253,
216767,
319244,
319246,
319247,
},
["Guardiano del Nido Corrotto"] = {
187532,
},
["6.2 Pet Battles - Pet Supplies (Fel-Touched)"] = {
187534,
},
["Cucciolo di Pervinca"] = {
187555,
},
["Pietra Evolutiva Viltoccata"] = {
187567,
},
["Maalus"] = {
187605,
187615,
},
["Nithramus"] = {
187607,
187611,
},
["Thorasus"] = {
187608,
187614,
},
["Sanctus"] = {
187609,
187613,
},
["Etheralus"] = {
187610,
187612,
},
["Taladite del Colpo Critico Immacolata"] = {
187750,
},
["Taladite della Celerità Immacolata"] = {
187754,
},
["Taladite della Maestria Immacolata"] = {
187755,
},
["Taladite della Tempra Immacolata"] = {
187757,
},
["Bomb Collected Credit"] = {
187657,
},
["Bocciolo Perfetto"] = {
187676,
},
["Vilpetalo"] = {
187681,
},
["Braciere del Risveglio"] = {
187748,
},
["Dardo Abbagliante"] = {
187892,
},
["Verga Abbagliante"] = {
187935,
},
["Pozione di Cura Antica"] = {
188016,
188297,
188299,
188300,
},
["Pozione di Mana Antica"] = {
188017,
188301,
188302,
188303,
},
["Pozione del Rinvigorimento Antica"] = {
188018,
188304,
188305,
188306,
},
["Fiasca di Magia Grezza"] = {
188019,
188307,
188308,
188309,
},
["Elisir Silvano"] = {
188020,
188310,
188311,
188312,
},
["Elisir della Valanga"] = {
188021,
188313,
188314,
188315,
},
["Pozione del Passo Celeste"] = {
188024,
188319,
188320,
188321,
},
["Pietra Alchemica Infernale"] = {
188026,
188322,
188323,
188324,
},
["Pozione della Grazia Letale"] = {
188027,
188325,
188326,
188327,
},
["Pozione della Vecchia Guerra"] = {
188028,
188328,
188329,
188330,
},
["Pozione Inflessibile"] = {
188029,
188331,
188332,
188333,
},
["Pozione del Torrente di Faglia"] = {
188030,
188334,
188335,
188336,
},
["Tonico del Patto Sussurrato"] = {
188031,
188337,
188338,
188339,
},
["Tonico del Settimo Demone"] = {
188033,
188340,
188341,
188342,
},
["Tonico degli Eserciti Innumerevoli"] = {
188034,
188343,
188344,
188345,
},
["Tonico delle Mille Cicatrici"] = {
188035,
188346,
188347,
188348,
},
["Calderone dello Spirito"] = {
188036,
188349,
188350,
188351,
},
["Squalo Abbandonato"] = {
188084,
},
["Tonico dello Spirito"] = {
188116,
},
["Luce Personale"] = {
188172,
},
["Clue 3"] = {
188193,
},
["Sedia a Fungo Luminoso"] = {
188194,
},
["Piccolo Elmetto da Vichingo"] = {
188226,
},
["Cappello del Bucaniere"] = {
188228,
},
["Piccolo Mantello da Ninja"] = {
188230,
},
["Spada della Verità"] = {
188232,
},
["Spaccottino"] = {
188235,
},
["Piccolo Elmo da Cavaliere"] = {
188239,
},
["Piccolo Cappello da Pirata"] = {
188241,
},
["Munizioni di Riserva"] = {
188250,
},
["Radar Aereo Automatico"] = {
188251,
},
["Caldaia Potenziata"] = {
188252,
},
["Quartieri Aggiuntivi"] = {
188253,
},
["Spargifumo Vile"] = {
188254,
},
["Cambusa Aggiuntiva"] = {
188255,
},
["Cannocchiale Spettrale"] = {
188256,
},
["Stabilizzatore Giroscopico"] = {
188257,
},
["Rompighiaccio"] = {
188258,
},
["Serbatoi di Nitrocarburante"] = {
188259,
},
["Mine Soniche Q-43"] = {
188260,
},
["Lupi di Mare"] = {
188261,
},
["Timone in Puroferro"] = {
188263,
},
["Rete da Pesca dei Tuskarr"] = {
188264,
},
["Scudo Antiaffondamento"] = {
188265,
},
["Modulo di Recupero Relitti"] = {
188266,
},
["Skaggl Potabile"] = {
188316,
188317,
188318,
},
["Vilfiamma del Fuoco da Campo"] = {
188401,
},
["Corazza del Fuoco Infernale"] = {
188421,
},
["Guanti del Fuoco Infernale"] = {
188422,
},
["Elmo del Fuoco Infernale"] = {
188423,
},
["Gambiere del Fuoco Infernale"] = {
188425,
},
["Spallacci del Fuoco Infernale"] = {
188426,
},
["Distintivo del Fuoco Infernale"] = {
188427,
},
["11° Anniversario di WoW"] = {
188454,
},
["Spruzzatore per Insetti"] = {
188466,
},
["Robustezza"] = {
194286,
},
["Fame Eterna"] = {
208985,
287662,
},
["Muschio di Pipistrello"] = {
188696,
},
["Ombre Letali"] = {
340092,
},
["Tesori di Alto Monte"] = {
188741,
},
["Essenza di Zanzil Distillata"] = {
188756,
},
["Presa Candela"] = {
188769,
},
["Trasmutazione Selvaggia"] = {
188800,
188801,
188802,
},
["Ricerca di Tesori"] = {
188843,
},
["Potenziamento Oggetto"] = {
188845,
},
["Esca per Vildenti Frenetici"] = {
188904,
},
["Segreto della Melma"] = {
189016,
},
["Protogronn Vilsangue del Gladiatore Indomito"] = {
189043,
},
["Protogronn Vilsangue del Gladiatore Guerrafondaio"] = {
189044,
},
["Ambidestria"] = {
287803,
},
["Spade Cristalline"] = {
214838,
},
["Accordo Commerciale: Esiliati Arakkoa"] = {
189205,
},
["Corno di Havi"] = {
189244,
},
["Obelisco Primordiale Corrotto"] = {
189269,
},
["Frammento di Cyrukh"] = {
189357,
},
["Lama Ardente"] = {
189363,
},
["Protogronn Spezzabracieri"] = {
189364,
},
["Medaglione della Legione"] = {
189389,
},
["Conversione in Petrolio"] = {
189419,
},
["Evocazione: Scialuppa del Capitano"] = {
189439,
},
["Lame Gemelle dell'Ingannatore"] = {
189916,
},
["Borsa di Skoller con Noccioline per Scoiattoli"] = {
189561,
},
["Bruciatore di Fuocofaglia"] = {
189624,
},
["Ghianda Magica"] = {
189664,
},
["Hai Preso la Candela"] = {
189807,
},
["Teletrasporto: Cantiere Navale"] = {
189838,
},
["Ricordo dell'Albero Madre"] = {
339064,
},
["Commissione: Cantiere Navale"] = {
189962,
},
["Vilpredatore Illidari"] = {
189998,
},
["Custode del Bosco"] = {
189999,
},
["Vilmordino"] = {
190020,
},
["Zampa Radiosa"] = {
190035,
},
["Foskidan"] = {
190036,
},
["Acquisizione Mappa del Tesoro: Giungla di Tanaan"] = {
190180,
},
["Evocazione: Cucciolo Salvato"] = {
190288,
},
["Rarità di Helbrim"] = {
190337,
},
["Granpestatura di Erba del Gelo"] = {
190381,
},
["Granpestatura di Erba del Fuoco"] = {
190382,
},
["Granpestatura di Acchiappamosche di Gorgrond"] = {
190383,
},
["Granpestatura di Stellaria"] = {
190384,
},
["Granpestatura di Fogliaspina di Nagrand"] = {
190385,
},
["Granpestatura di Orchidea di Talador"] = {
190386,
},
["Pozione delle Pustole Ribollenti"] = {
190532,
},
["Pallas"] = {
190583,
},
["Rabdomante Buonpozzo"] = {
190584,
},
["Sacerdote del Sole Vayx"] = {
190585,
},
["Costruzione Torre Petrolifera"] = {
190606,
},
["Creazione Fascio"] = {
190626,
},
["Rabdomante Granscossa"] = {
190631,
},
["Apripista"] = {
441348,
441355,
441357,
},
["Insegnamenti dei Saberon: Gli Apripista"] = {
190633,
},
["Stendardo da Battaglia dei Cacciatori di Teste di Vol'jin"] = {
190634,
},
["Stendardo da Battaglia della Mano del Profeta"] = {
190639,
},
["Stendardo da Battaglia dei Bracconieri Selvaggi"] = {
190640,
},
["Stendardo da Battaglia dell'Ordine dei Risvegliati"] = {
190641,
},
["Travestimento Cerimoniale di Karabor"] = {
190653,
},
["Tenuta Feroce del Grunt dei Lupi Bianchi"] = {
190655,
},
["Falco di Fuoco Fiammeggiante"] = {
190681,
},
["Cucciolo Selvaggio"] = {
190682,
},
["Cinghiale Infernale Setoloso"] = {
190690,
},
["Ashbringer Credit"] = {
190777,
},
["Viluova e Vilprosciutto"] = {
190788,
190829,
},
["Costume da Gnoll"] = {
190826,
},
["Furiatonante Gonfiabile"] = {
190831,
},
["Costume Formidabile da \"Edwin VanCleef\""] = {
190837,
},
["Malia del Colpo Critico"] = {
190866,
190992,
191009,
},
["Malia della Celerità"] = {
190867,
190993,
191010,
},
["Malia della Maestria"] = {
190868,
190994,
191011,
},
["Malia della Versatilità"] = {
190869,
190995,
191012,
211546,
},
["Vincolo del Colpo Critico"] = {
190870,
190996,
191013,
},
["Vincolo della Celerità"] = {
190871,
190997,
191014,
},
["Vincolo della Maestria"] = {
190872,
190998,
191015,
},
["Vincolo della Versatilità"] = {
190873,
190999,
191016,
},
["Malia della Forza"] = {
190874,
191000,
191017,
},
["Malia dell'Agilità"] = {
190875,
191001,
191018,
},
["Malia dell'Intelletto"] = {
190876,
191002,
191019,
},
["Vincolo della Forza"] = {
190877,
191003,
191020,
},
["Vincolo dell'Agilità"] = {
190878,
191004,
191021,
},
["Vincolo dell'Intelletto"] = {
190879,
191005,
191022,
},
["Marchio degli Arcieri di Supporto"] = {
190893,
191007,
191024,
},
["Marchio del Satiro Nascosto"] = {
190894,
191008,
191025,
},
["Dono del Depredatore"] = {
190954,
},
["Dono del Trovagemme"] = {
190955,
},
["Dono del Raccoglitore"] = {
190956,
},
["Dono del Macellaio"] = {
190957,
},
["Infuso Misterioso"] = {
190968,
},
["Vilcinghiale Zannaletale"] = {
190977,
},
["Erbalismo di Legion"] = {
190988,
},
["Estrazione di Legion"] = {
190989,
},
["Scuoiatura di Legion"] = {
190990,
},
["Rilevamento di Legion"] = {
190991,
},
["Richiamo del Cacciatore"] = {
210642,
},
["Calderone Incantato"] = {
191071,
191074,
},
["Torcia Incantata"] = {
191072,
191075,
},
["Penna Incantata"] = {
191073,
191076,
},
["Braciere di Faglialuce"] = {
191078,
223297,
},
["Palla di Neve Selvaggia"] = {
191135,
},
["Fulminatore Endotermico"] = {
191176,
},
["Costume Formidabile da \"Alamorte\""] = {
191194,
},
["Costume da Gargoyle"] = {
191204,
},
["Costume da Nerubiano"] = {
191205,
},
["Costume da Wight"] = {
191206,
},
["Sidro di Mele Gasato"] = {
191212,
},
["Palla di Neve Gialla"] = {
191214,
},
["Illusione: Stretta dell'Inverno"] = {
217452,
},
["\"Piccino Festivo\""] = {
191219,
},
["Attivazione Combattenti Festivi"] = {
191300,
},
["Attivazione Luci della Veglia"] = {
191301,
},
["Attivazione Visitatori dell'Oltretomba"] = {
191302,
},
["Attivazione Birra della Strega"] = {
191303,
},
["Attivazione Striscianti Inquietanti"] = {
191304,
},
["Pacchetto di Luminarie"] = {
191305,
},
["Alberi e Regali"] = {
191306,
},
["Slitta e Combattenti della Neve"] = {
191307,
},
["Guardie e Criswold"] = {
191308,
},
["Vischio e Calzini"] = {
191309,
},
["Servitore di Brontolus"] = {
191314,
},
["Bomba Festiva"] = {
191332,
},
["Convocazione Reale"] = {
191405,
191467,
},
["Cucciolo di Fauciacri"] = {
191425,
},
["Runa Vantus - Ursoc"] = {
191464,
192808,
192860,
192891,
},
["Mazzo del Dominio di Lunacupa"] = {
191563,
191654,
},
["Mazzo del Fuoco Infernale di Lunacupa"] = {
191611,
191655,
},
["Mazzo delle Promesse di Lunacupa"] = {
191623,
191656,
},
["Mazzo dell'Immortalità"] = {
191632,
191657,
},
["Terrore dei Cieli Volteggiante"] = {
191633,
},
["Custode della Tempesta"] = {
214864,
},
["Ricognizione di Draenor"] = {
191645,
},
["Carta di Lunacupa della Legione"] = {
192859,
192890,
},
["Aura del Mazziere"] = {
191661,
},
["Fiore Commemorativo"] = {
191846,
},
["Piccone di Ronos"] = {
191910,
},
["Zucchero Kandinsky"] = {
191920,
},
["Assalti Oscuri"] = {
215658,
},
["Brontolino"] = {
191967,
},
["Ritorno Spirito"] = {
191993,
},
["Lancia di Luce"] = {
214203,
},
["Espulsione Luce"] = {
214198,
},
["Consumo Razioni"] = {
192119,
},
["Sacca di Ragni"] = {
192165,
},
["Sacca di Ragni Spettrali"] = {
192166,
},
["Mescolatura"] = {
259929,
},
["Moneta dalle Mille Facce"] = {
192225,
},
["Pozione della Vilprotezione"] = {
192233,
},
["Marchio del Predatore"] = {
195696,
},
["Piccolo Costume da Spaventapasseri"] = {
192472,
},
["Costato Putrefatto"] = {
192475,
},
["Acque Crescenti"] = {
289885,
},
["Pergamena della Conoscenza Perduta"] = {
192729,
192802,
},
["Travestimento da Animale Convincente"] = {
195427,
},
["Rovina dei Re"] = {
214320,
},
["Runa Vantus - Nythendra"] = {
192761,
192809,
192861,
192892,
},
["Runa Vantus - Il'gynoth, Cuore della Corruzione"] = {
192762,
192810,
192862,
192893,
},
["Runa Vantus - Draghi dell'Incubo"] = {
192763,
192811,
192863,
192894,
},
["Runa Vantus - Xavius"] = {
192764,
192812,
192864,
192895,
},
["Runa Vantus - Elerethe Renferina"] = {
192765,
192813,
192865,
192896,
},
["Runa Vantus - Cenarius"] = {
192766,
192814,
192866,
192897,
},
["Runa Vantus - Skorpiron"] = {
192767,
192815,
192867,
192898,
},
["Runa Vantus - Anomalia Cronomatica"] = {
192768,
192816,
192868,
192899,
},
["Runa Vantus - Trilliax"] = {
192769,
192817,
192869,
192900,
},
["Runa Vantus - Aluriel la Lama Incantata"] = {
192770,
192818,
192870,
192901,
},
["Runa Vantus - Tichondrius"] = {
192771,
192819,
192871,
192902,
},
["Runa Vantus - Mastro Botanico Tel'arn"] = {
192772,
192820,
192872,
192903,
},
["Runa Vantus - Krosus"] = {
192773,
192821,
192873,
192904,
},
["Runa Vantus - Astromante Etraeus"] = {
192774,
192822,
192874,
192905,
},
["Runa Vantus - Gran Magistra Elisande"] = {
192775,
192823,
192875,
192906,
},
["Runa Vantus - Gul'dan"] = {
192776,
192824,
192876,
192907,
},
["Kit per Romanzo Rosa"] = {
211981,
},
["Glifo - Trasparenza Spettrale"] = {
192838,
},
["Rito del Vilimp"] = {
192839,
219425,
},
["Glifo - Scintille"] = {
192840,
},
["Glifo - Oscuramento"] = {
192841,
},
["Glifo - Sentinella"] = {
192842,
},
["Glifo - Fulmine della Gru Crepitante"] = {
192843,
},
["Glifo - Raptor Spettrale"] = {
192844,
},
["Glifo - Bengala Sospeso"] = {
192845,
},
["Glifo - Antica Regina"] = {
192846,
},
["Glifo - Anime Viltoccate"] = {
192849,
},
["Glifo - Fiamme Crepitanti"] = {
192850,
},
["Glifo - Ali Paglierine"] = {
192851,
},
["Glifo - Ali Lacere"] = {
192852,
},
["Tarocco della Profezia"] = {
192855,
192856,
},
["10 Mana Antico"] = {
192922,
},
["Firma del Contratto"] = {
192924,
},
["Lancio Frisbee"] = {
192968,
},
["Profanatore del Bosco"] = {
193007,
},
["Tempesta Imminente"] = {
1258768,
1258769,
1258770,
1258771,
},
["Bendaggio Ferite"] = {
193077,
},
["30 Mana Antico"] = {
193080,
},
["70 Mana Antico"] = {
193081,
},
["TBC Timewalking Marker"] = {
196969,
},
["WLK Timewalking Marker"] = {
196970,
},
["7.0 Item - Vignette - Stormheim - Wolf Pack Proc"] = {
193179,
},
["Credit - Shard Collected"] = {
193253,
},
["Figlio di Spaccacorna"] = {
193279,
},
["Visione dei Vrykul"] = {
193287,
},
["7.0 Stormheim - Vignette Reward - Head Squid - BJI"] = {
193291,
},
["Lancio Barca Giocattolo Vrykul"] = {
193310,
},
["Richiamo di Vethir"] = {
193327,
},
["Ricordo dello Spirito di Helheim"] = {
193333,
},
["Morso di Fenri"] = {
193339,
},
["Gemma Incrostata di Conchiglie"] = {
193345,
},
["Carboncin"] = {
193368,
},
["Emmigosa"] = {
193388,
},
["Fune del Giocatore"] = {
193407,
},
["Gelatina Acquatetra"] = {
193434,
},
["Richiamo Eterno del Vuoto"] = {
336214,
},
["Vilbombardamento"] = {
337775,
},
["Draghetto Tempestoso"] = {
193514,
},
["Infusione Vilcristallo"] = {
193547,
},
["Demone del Mana Energizzato"] = {
193572,
},
["Demone del Mana Potenziato"] = {
193588,
},
["Demone del Mana Empireo"] = {
193589,
},
["Varchi Dimensionali di Base"] = {
193669,
},
["Tsunami di Acquebianche"] = {
193679,
},
["Cucciolo di Cornoceleste"] = {
193680,
},
["Spettro"] = {
468317,
},
["Evocazione: Scolopacide"] = {
193687,
},
["Destriero da Guerra Prestigioso"] = {
193695,
},
["Recupero Martelfato"] = {
193749,
},
["Teletrasporto: Sale dei Guardiani"] = {
193759,
},
["Estrazione Campioni"] = {
201044,
},
["Semina Aethril"] = {
193795,
},
["Semina Erbonirica"] = {
193797,
},
["Semina Fiorvolpe"] = {
193798,
},
["Semina Fjarnskaggl"] = {
193799,
},
["Semina Rosa Lucestellare"] = {
193800,
},
["Semina Vilpianta"] = {
193801,
},
["Stivale Rotante Appuntito"] = {
193832,
},
["Broot"] = {
193943,
},
["Creazione Trappola con Campo Statico"] = {
193945,
},
["Trappola per Orsi Kvaldir"] = {
193958,
},
["Dente Intatto"] = {
194170,
},
["Artiglio Intatto"] = {
194171,
},
["Massacro di Legion"] = {
194173,
},
["Squartamento di Legion"] = {
194203,
},
["Specchio Fuoritempo"] = {
194812,
},
["Vilmaialino"] = {
194294,
},
["Gelatina Paffuta"] = {
194330,
},
["Smantellamento"] = {
314081,
},
["Ragno della Culla"] = {
194357,
},
["Gufo Guardanotte"] = {
194393,
},
["Infusione di Saylanna"] = {
194418,
},
["Dragofalco dell'Eclisse"] = {
194464,
},
["Marchio dei Linguamorta"] = {
194481,
},
["Volontà di Nordania"] = {
194544,
},
["Encomio del Kirin Tor"] = {
194553,
},
["Encomio della Spada d'Ebano"] = {
194558,
},
["Encomio della Crociata d'Argento"] = {
194559,
},
["Encomio dei Figli di Hodir"] = {
194561,
},
["Encomio della Lega dei Draghi"] = {
194562,
},
["Sedile Doppio"] = {
194623,
},
["Encomio del Consorzio"] = {
194568,
},
["Encomio degli Sha'tar"] = {
194569,
},
["Encomio di Thrallmar"] = {
194570,
},
["Encomio della Rocca dell'Onore"] = {
194574,
},
["Encomio della Spedizione Cenariana"] = {
194575,
},
["Encomio dei Custodi del Tempo"] = {
194576,
},
["Encomio della Città Bassa"] = {
194578,
},
["Item - Hourglass of Eternity Summon"] = {
194579,
},
["Contaminazione del Mare"] = {
215670,
},
["Lancia dell'Angoscia"] = {
242605,
},
["Encomio della Spedizione dell'Orda"] = {
194609,
},
["Encomio dell'Avanguardia dell'Alleanza"] = {
194613,
},
["Viaggio Spirituale"] = {
214147,
256697,
},
["Manette di Pellefiera"] = {
194703,
194711,
},
["Cintura di Pellefiera"] = {
194704,
194716,
},
["Spallacci di Pellefiera"] = {
194705,
194717,
},
["Pantaloni di Pellefiera"] = {
194706,
194712,
},
["Maschera di Pellefiera"] = {
194707,
194713,
},
["Guanti di Pellefiera"] = {
194708,
194714,
},
["Calzature di Pellefiera"] = {
194709,
194715,
},
["Giaco di Pellefiera"] = {
194710,
194718,
},
["Bracciali di Cuoio del Terrore"] = {
194719,
194727,
194787,
},
["Cintura di Cuoio del Terrore"] = {
194720,
194728,
194788,
},
["Spallacci di Cuoio del Terrore"] = {
194721,
194729,
194789,
},
["Pantaloni di Cuoio del Terrore"] = {
194722,
194730,
194786,
},
["Maschera di Cuoio del Terrore"] = {
194723,
194731,
194784,
},
["Guanti di Cuoio del Terrore"] = {
194724,
194732,
194790,
},
["Calzature di Cuoio del Terrore"] = {
194725,
194733,
194785,
},
["Giaco di Cuoio del Terrore"] = {
194726,
194734,
194791,
},
["Antibracci del Battagliero"] = {
194743,
194751,
},
["Cinturone del Battagliero"] = {
194744,
194756,
},
["Guardaspalle del Battagliero"] = {
194745,
194757,
},
["Gambiere del Battagliero"] = {
194746,
194752,
},
["Elmo del Battagliero"] = {
194739,
194747,
194753,
},
["Paramani del Battagliero"] = {
194748,
194754,
},
["Stivaletti del Battagliero"] = {
194741,
194749,
194755,
},
["Usbergo del Battagliero"] = {
194750,
194758,
},
["Antibracci di Scaglie Sepolcrali"] = {
194759,
194767,
194796,
},
["Cinturone di Scaglie Sepolcrali"] = {
194760,
194768,
194797,
},
["Guardaspalle di Scaglie Sepolcrali"] = {
194761,
194769,
194798,
},
["Gambiere di Scaglie Sepolcrali"] = {
194762,
194770,
194792,
},
["Elmo di Scaglie Sepolcrali"] = {
194763,
194771,
194794,
},
["Paramani di Scaglie Sepolcrali"] = {
194764,
194772,
194799,
},
["Stivaletti di Scaglie Sepolcrali"] = {
194765,
194773,
194793,
},
["Usbergo di Scaglie Sepolcrali"] = {
194766,
194774,
194795,
},
["Cerchio Fiammeggiante"] = {
194775,
213325,
},
["Materassino per Mascotte di Cuoio"] = {
194776,
},
["Guinzaglio per Mascotte di Cuoio"] = {
194778,
213314,
},
["Sedile Doppio di Cuoio"] = {
194779,
},
["Sella per Grancorno"] = {
194780,
},
["Zanna di Musofrigno"] = {
194807,
},
["Tempesta Incombente"] = {
273409,
},
["Creazione Modello di Conciatura"] = {
195093,
},
["Riparazione Nucleo"] = {
195130,
},
["Push Item - Hide of Icehowl"] = {
195157,
},
["Push Item - Hide of Occu'thar"] = {
195158,
},
["Push Item - Hide of Horridon"] = {
195159,
},
["Push Item - Hide of Fenryr"] = {
195160,
},
["Push Item - Scale of Drakol'nir"] = {
195161,
},
["Push Item - Scale of Netherspite"] = {
195162,
},
["Push Item - Scale of Sartharion"] = {
195163,
},
["Push Item - Scale of Garalon"] = {
195164,
},
["Push Item - Scale of Serpentrix"] = {
195165,
},
["Push Item - Enormous Hippogryph Scale"] = {
195166,
},
["Dialogo con un Prigioniero Naufragato"] = {
195183,
},
["Coltello da Scuoiatore della Madre"] = {
195258,
},
["Evocazione: Arcimaga Modera"] = {
195264,
},
["Armatura Rinforzata"] = {
253084,
},
["Energia del Pozzo Oscuro"] = {
214571,
214577,
},
["Furia Furente"] = {
222266,
},
["Ondina Fetida"] = {
195368,
},
["Avventuriero Sferzafoglie"] = {
195369,
},
["Cucciolo di Fiera Rianimato"] = {
195370,
},
["Incastonatore di Faglialuce"] = {
195379,
},
["Favorito del Torneo"] = {
195386,
},
["Monile PvP da Mercenario"] = {
195405,
},
["Effetti della Verga di Syxsehnz"] = {
195461,
},
["Dispiegamento Cassa Intrappolata"] = {
195470,
},
["Cibi e Bevande"] = {
195472,
},
["Spilla d'Argento Gilneana"] = {
195498,
},
["Sguardo Maledetto"] = {
195503,
},
["Camuffamento da Sferzafoglie"] = {
195509,
},
["Mini Totem dell'Incubo"] = {
195545,
},
["Apertura Portale della Legione"] = {
195604,
},
["Dispiegamento Tesoro Interminabile"] = {
195692,
},
["Visione dell'Aspetto Verde"] = {
195708,
},
["Imbracatura da Guerra dei Chioma Ricca"] = {
223498,
},
["Evocazione: Bambola Consumata"] = {
195753,
},
["Evocazione: Statua dei Lunapiuma"] = {
195782,
},
["Dono del Vigilante"] = {
195806,
},
["Grimaldello Ingioiellato"] = {
195809,
},
["Ambra Profonda Letale"] = {
195848,
},
["Azsunite Rapida"] = {
195849,
},
["Opale Magistrale della Regina"] = {
195851,
},
["Occhio della Profezia Letale"] = {
195852,
},
["Albaluce Rapida"] = {
195853,
},
["Rubino d'Ombra Magistrale"] = {
195855,
},
["Anello di Ambra Profonda"] = {
195856,
195902,
195923,
},
["Anello di Pietraceleste"] = {
195857,
195903,
195924,
},
["Anello di Azsunite"] = {
195858,
195904,
195925,
},
["Pendente di Ambra Profonda"] = {
195859,
195905,
195926,
},
["Pendente di Pietraceleste"] = {
195860,
195906,
195927,
},
["Pendente di Azsunite"] = {
195861,
195907,
195928,
},
["Vera Profetica"] = {
195862,
195908,
195929,
},
["Vera del Maelstrom"] = {
195863,
195909,
195930,
},
["Vera di Albaluce"] = {
195864,
195910,
195931,
},
["Pendente con Rubino d'Ombra Incantato"] = {
195865,
195911,
195932,
},
["Medaglione Benedetto di Albaluce"] = {
195866,
195912,
195933,
},
["Girocollo di Pandemonite Contorto"] = {
195867,
195913,
195934,
},
["Pendente con Rubino d'Ombra Scaltro"] = {
195868,
195914,
195935,
},
["Collana della Profezia Tranquilla"] = {
195869,
195915,
195936,
},
["Girocollo di Pandemonite Vendicativo"] = {
195870,
195916,
195937,
},
["Amuleto del Maelstrom Silvestre"] = {
195871,
195917,
195938,
},
["Collana della Profezia Intrepida"] = {
195872,
195918,
195939,
},
["Amuleto Antico del Maelstrom"] = {
195873,
195919,
195940,
},
["Medaglione Virtuoso di Albaluce"] = {
195874,
195920,
195941,
},
["Gorgiera di Pietrafuria Furente"] = {
195875,
195921,
195942,
},
["Gorgiera di Pietrafuria Tetra"] = {
195876,
195922,
195943,
},
["Occhio della Fiera"] = {
195877,
},
["Occhio della Forza della Fiera"] = {
195878,
},
["Occhio dell'Agilità della Fiera"] = {
195879,
},
["Occhio dell'Intelletto della Fiera"] = {
195880,
},
["JewelCraft"] = {
196067,
},
["Sentiero di Elothir"] = {
195949,
},
["Amico Tascabile"] = {
195991,
},
["Amicizia Tascabile"] = {
195994,
},
["Vero Ladro"] = {
196000,
},
["Felo'melorn"] = {
196023,
},
["Controllo"] = {
196184,
251385,
263791,
272689,
},
["Tempesta Torbida"] = {
278719,
},
["Abbraccio di Zanzil"] = {
196342,
},
["Incanto"] = {
221628,
},
["Bardatura di Cuoio Pellesalda"] = {
196648,
208705,
},
["Miracolo Divino"] = {
226277,
},
["Luce nell'Oscurità"] = {
196415,
},
["Rimozione Tracciamento"] = {
196417,
},
["Cammino nel Sole"] = {
196420,
},
["Sacrificio Eterno"] = {
196423,
},
["Rimozione Tomi"] = {
196431,
196433,
196435,
196436,
},
["Manotagliente"] = {
196446,
},
["Corno d'Argento dello Scudiero"] = {
196454,
},
["Perforazione Bolla dei Sashj'tar"] = {
196494,
},
["Faro di Lucestellare"] = {
196535,
},
["Occhio Cristallino di Undravius"] = {
196583,
},
["Fenditura Dimensionale"] = {
214869,
},
["Epurazione della Corruzione"] = {
196669,
},
["Spirito di Eche'ro"] = {
196681,
},
["Immagine Divina"] = {
336400,
},
["Creazione Aquilone dei Corno Celeste"] = {
196757,
},
["Aquilone dei Corno Celeste Abbandonato"] = {
196759,
},
["Aquilone dei Corno Celeste di Piume di Grifalco"] = {
196768,
},
["Generatore di Imp"] = {
196777,
},
["Piazzamento Carpa"] = {
196792,
},
["Maestria dei Grancorno"] = {
196847,
},
["Aura della Pietra Demoniaca"] = {
196904,
},
["Bacchetta di Khadgar"] = {
215910,
},
["Tiro d'Animale"] = {
196974,
},
["Afflizione"] = {
352426,
},
["Launch Mardum Scenario"] = {
197118,
},
["Send Rune Game Event and Destroy"] = {
197136,
},
["Piede di Porco"] = {
197257,
},
["Vincolo di Hati"] = {
197344,
},
["Speciale del Tuono"] = {
197373,
},
["Armi Levigate"] = {
197382,
},
["Atto Finale"] = {
340089,
},
["Vate della Rovina"] = {
205755,
},
["7.0 Artifacts - All Weapons - General Weapon Equipped Passive (CSA)"] = {
197886,
},
["Gancio Brutale"] = {
214168,
},
["Dardo Necrotico"] = {
329041,
},
["Postura della Montagna"] = {
214423,
},
["Granbanchetto del Valhalla"] = {
198643,
},
["Occhiali Sputapiombo dal Grilletto Facile"] = {
198991,
199005,
},
["Intaglio"] = {
272502,
},
["Tramortimento Anima"] = {
215936,
},
["Occhiali Sputapiombo Tattici"] = {
198992,
199006,
},
["Occhiali Sputapiombo ad Azione Rapida"] = {
198993,
199007,
},
["Occhiali Sputapiombo Rinforzati"] = {
198994,
199008,
},
["Cannone Craniale Semiautomagico"] = {
198968,
198995,
199009,
},
["Cannone Craniale a Canne Mozze"] = {
198969,
198996,
199010,
},
["Cannone Craniale a Doppia Canna"] = {
198970,
198997,
199011,
},
["Cannone Craniale di Occhioferreo"] = {
198971,
198998,
199012,
},
["Dispensatore di Proiettili Semovente"] = {
198999,
199013,
200271,
},
["Carica di Polvere da Sparo"] = {
199000,
199014,
200285,
202039,
},
["Pistola Curativa a Pompa"] = {
199001,
199015,
200287,
},
["Sprintazaino"] = {
199002,
199016,
199059,
},
["Automartello"] = {
199003,
199017,
199109,
},
["Pilone d'Individuazione Fallimenti"] = {
199004,
199018,
199115,
},
["Scarpe Esplosive"] = {
202844,
},
["Generatore di Tunnel Spaziotemporali di Dalaran"] = {
198979,
},
["Progetto Tutorial dei Circuiti di Orotron"] = {
198980,
200015,
},
["Grilletto"] = {
210696,
},
["Modulo di Razzy - Tunnel Spaziotemporali"] = {
198983,
200149,
},
["Modulo di Razzy - Riparazioni"] = {
198984,
200087,
},
["Modulo di Razzy - Individuazione Fallimenti"] = {
198985,
200106,
},
["Modulo di Razzy - Fuochi d'Artificio"] = {
200144,
},
["Modulo di Razzy - Distributore di Cibo"] = {
200145,
},
["Modulo di Razzy - Orotron"] = {
198989,
200146,
},
["Modulo di Razzy - Combattimento Pilotato"] = {
200148,
},
["Scettro di Toryl"] = {
199200,
},
["Pietraluna Superiore"] = {
199296,
},
["Creazione Pietra del Portale della Legione Superiore"] = {
199300,
},
["Attivazione Portale Superiore"] = {
222032,
},
["Assorbimento Carica"] = {
199404,
},
["Tesori di Suramar"] = {
199416,
},
["Ira della Consunzione"] = {
337128,
},
["Al'burq"] = {
199502,
},
["[DNT] Literally Jurassic Ping"] = {
199763,
},
["Recupero Armi della Tempesta"] = {
199859,
},
["Recupero Artigli di Ursoc"] = {
199963,
},
["Tunnel Spaziotemporale di Dalaran"] = {
199978,
},
["Occhio di Azzorok"] = {
200060,
},
["Evocazione: Razzy"] = {
200061,
},
["Sangue"] = {
1245001,
1245053,
1253221,
},
["Morso del Dannato"] = {
200152,
},
["Emblema del Primo Arcanista"] = {
200170,
},
["Icore dell'Incubo"] = {
222015,
},
["Censura"] = {
273473,
},
["Consumo dei Deboli"] = {
214224,
},
["Districamento"] = {
217165,
303515,
428913,
428974,
428977,
428979,
},
["Thas'dorah"] = {
200279,
},
["Pietra della Salute della Legione"] = {
200452,
},
["Eviscerazione"] = {
200454,
1251228,
},
["Miglioratore Sonoro Ambientale"] = {
200466,
210563,
},
["Ricalibrazione"] = {
303521,
363152,
},
["Salvezza di Tyr"] = {
200652,
214855,
},
["Encomio dei Vendicatori di Hyjal"] = {
200706,
},
["Encomio del Clan Fauci di Drago"] = {
200708,
},
["Encomio dei Guardiani di Hyjal"] = {
200709,
},
["Encomio dei Ramkahen"] = {
200711,
},
["Encomio del Circolo della Terra"] = {
200712,
},
["Encomio di Therazane"] = {
200713,
},
["Encomio del Clan Granmartello"] = {
200714,
},
["Indicatore Viaggio nel Tempo di Cataclysm"] = {
200812,
},
["Fuoco Lunare Gemello"] = {
200818,
},
["Rabbia dei Valarjar"] = {
200845,
},
["Rabbia del Dormiente"] = {
214844,
},
["Sovraccarico Scudo"] = {
200858,
},
["Pietra della Morte"] = {
324346,
324365,
},
["Bolla Riflettente di Branchiabigia"] = {
201072,
},
["Razziatempo dell'Infinito"] = {
201098,
},
["Tempesta Furente"] = {
215293,
215296,
},
["Seguace: Ritssyn Cigliardenti"] = {
201163,
},
["Seguace: Lulubelle Frizzabotti"] = {
201166,
},
["Mission Complete"] = {
201170,
204553,
},
["Simulatore di Alamorte"] = {
201179,
},
["Apertura..."] = {
382212,
},
["Lettera Sigillata"] = {
201253,
},
["Dignitoso"] = {
201314,
},
["Punta della Spada di Brutarg"] = {
201348,
},
["Banchetto Abbondante"] = {
201351,
201515,
201542,
201562,
},
["Banchetto Sontuoso di Suramar"] = {
201352,
201516,
201543,
201563,
},
["Posizionamento Seme"] = {
201353,
},
["Giudizio Divino"] = {
201371,
},
["Flagellademoni"] = {
201404,
201407,
},
["Visione del Vuoto"] = {
201409,
},
["Stinco Sale e Pepe"] = {
201413,
201524,
201544,
},
["Baluardo della Purezza"] = {
201414,
},
["Demoni Interiori"] = {
337548,
},
["Branchiaverde Fritto"] = {
201496,
201525,
201545,
},
["Razza Sottaceto"] = {
201497,
201526,
201546,
},
["Spumante di Faronaar"] = {
201498,
201527,
201547,
},
["Arrosto Speziato"] = {
201499,
201528,
201548,
},
["Costolette di Faglia"] = {
201500,
201529,
201549,
},
["Mare e Monti di Suramar"] = {
201501,
201530,
201550,
},
["Barracuda Mrglgagh"] = {
201502,
201531,
201551,
},
["Razza al Profumo di Carpa"] = {
201503,
201532,
201552,
},
["Salmone alla Drogbar"] = {
201504,
201533,
201553,
},
["Polpettone del Maestro"] = {
201505,
201534,
201554,
},
["Insalata di Azshara"] = {
201506,
201535,
201555,
},
["Piatto di Leccornie dei Nobili Oscuri"] = {
201507,
201536,
201556,
},
["Piatto di Pesce in Pastella"] = {
201508,
201537,
201557,
},
["Speciale di Lenzabrul"] = {
201511,
201538,
201558,
},
["Fette di Sgombro Essiccate"] = {
201512,
201539,
201559,
},
["Tartare d'Orso"] = {
201513,
201540,
201560,
},
["Applicazione Balsamo di Fogliavento"] = {
201583,
},
["Teletrasporto: Niskara"] = {
220767,
},
["Pancetta"] = {
201676,
},
["Pancetta Croccante"] = {
201683,
201684,
201685,
},
["Riapprendimento Estrazione"] = {
201696,
280519,
},
["Archeologia di Legion"] = {
201709,
},
["Chiavi dell'Accademia"] = {
201712,
},
["Equipaggiamento da Esplorazioni Subacquee"] = {
201721,
},
["Galleggiante Rimorchiatore"] = {
201741,
231338,
},
["Lama dell'Impero Nero"] = {
201780,
},
["Fungo Gambocorto"] = {
201798,
},
["Fungo Testagrossa"] = {
201799,
},
["Pietrafungo"] = {
201800,
},
["Fungo Vermogambo"] = {
201801,
},
["Fungo Galleggiante"] = {
201803,
},
["Unghia di Skrog"] = {
201804,
},
["Melma di Murloc Aromatica"] = {
201805,
},
["Conchiglia Perlescente"] = {
201806,
},
["Spilla di Scienide Arrugginita"] = {
201807,
},
["Lisca di Pesce Marcia"] = {
201808,
},
["Miao"] = {
201809,
},
["Striscianotte dell'Incubo"] = {
201810,
},
["Sferzafoglie Annegato"] = {
201811,
},
["Lumaca Marina Bizzarra"] = {
201812,
},
["Esca per Salmone"] = {
201813,
},
["Uovo di Murloc Gonfio"] = {
201814,
},
["Verme Gelato"] = {
201815,
},
["Amo in Corno d'Alce"] = {
201816,
},
["Pesciolino Scagliargento"] = {
201817,
},
["Anello Antico dei Vrykul"] = {
201818,
},
["Scaglia di Draco Fradicia"] = {
201819,
},
["Esca Incantata"] = {
201820,
},
["Schiaffo al Murloc Addormentato"] = {
201821,
},
["Detrito Demoniaco"] = {
201822,
},
["Esca per Pesce Ascia"] = {
201823,
},
["Squalo Arrabbiato e Stordito"] = {
201824,
},
["Grasso di Balena Putrefatto"] = {
201825,
},
["Rilancio in Acqua"] = {
201826,
221474,
228539,
240138,
241501,
241504,
241515,
241516,
241517,
},
["Insetticida"] = {
201854,
},
["Richiamo dello Sciame"] = {
1310082,
},
["Richiamo delle Profondità"] = {
290183,
},
["Tensione di Superficie"] = {
1303626,
},
["Mucchio di Carne Fresca"] = {
201958,
},
["Prototipo di Occhiali Sputapiombo di Spezzaselce"] = {
201963,
},
["Riattivazione"] = {
201976,
},
["Competenza in Pesca"] = {
456078,
1258847,
1258989,
1269417,
1290196,
},
["Lame dell'Oscurità"] = {
232684,
},
["Vilsquarcio"] = {
202610,
},
["Pesca con Mosca Famelica"] = {
202131,
},
["Metamorfosi Spaventosa"] = {
202135,
},
["Equilibrio della Natura"] = {
304124,
},
["Calcio Potente dello Yak"] = {
361618,
397248,
397249,
397250,
},
["Popcorn"] = {
202432,
},
["Recupero Sheilun, Bastone delle Nebbie"] = {
202435,
},
["Travestimento da Nobile Oscuro"] = {
202477,
},
["Segnalatore Telemantico"] = {
202489,
230914,
298713,
},
["Evocazione: Nomi"] = {
202510,
},
["Mappa del Tesoro"] = {
202554,
277457,
277460,
277506,
277513,
286788,
286792,
286793,
286794,
286795,
286796,
286797,
286798,
286830,
291150,
},
["Carica Cristallo"] = {
202594,
},
["Gabbia del Carceriere"] = {
357363,
},
["Prototipo di Pistola Curativa a Pompa"] = {
202686,
},
["Bacio del Vampiro"] = {
215206,
},
["Maledizione delle Lame dell'Oscurità"] = {
214862,
},
["Fermezza Maledetta"] = {
202745,
},
["Morbo della Banshee"] = {
202762,
357595,
359180,
},
["Uggo Dugga"] = {
202811,
},
["Cadavernet Vellutato"] = {
202838,
},
["Respiro di Stellagosa"] = {
202840,
},
["Impulso di Draco Fatuo"] = {
202847,
},
["Prototipo di Scarpe Esplosive"] = {
202851,
},
["Evocazione: Scheggia della Rabbia"] = {
202868,
},
["Impeto della Faglia"] = {
202874,
},
["Baluardo del Solcatempeste"] = {
202889,
},
["Benedizione di Uriah"] = {
202898,
},
["Guida di Navarrogg"] = {
202904,
},
["Purificazione dei Chioma Ricca"] = {
202909,
},
["Terreno Infestato"] = {
221803,
},
["Distruzione Frammenti"] = {
203051,
},
["Evocazione: Collezionista Drachilingua"] = {
203101,
},
["Lancio Fiala"] = {
203104,
},
["Sfogo"] = {
364002,
364639,
},
["Furia dell'Aquila"] = {
214848,
},
["Drog Pesante"] = {
203441,
},
["Latte di Mammut"] = {
203443,
},
["Drog Blu"] = {
203451,
},
["Evocazione: Compagno di Bevute"] = {
203472,
},
["Chiave Raccolta"] = {
203475,
},
["Drogzero"] = {
203491,
},
["Fiasca di Drog"] = {
203501,
},
["Furia di Neltharion"] = {
214872,
},
["Brillantezza di Ghiaccio Nero"] = {
203533,
},
["Cuore dello Sciame"] = {
364152,
},
["Energia Caotica"] = {
214829,
},
["Anello con Sigillo d'Elementio da Nobile"] = {
203657,
},
["Uomo Razzo"] = {
203711,
},
["Dissoluzione Illusioni"] = {
230392,
},
["Bandiera dell'Onore"] = {
203808,
},
["Sonnolenza"] = {
427044,
},
["Coniglio nel Cappello"] = {
239560,
},
["Anello con Diamante Nero Eterno"] = {
203820,
},
["Bandiera del Prestigio"] = {
203843,
},
["Bandiera d'Élite"] = {
203844,
},
["Bandiera della Stima"] = {
203845,
},
["Prototipo F"] = {
383668,
},
["Penalità di Grinfiartiglio"] = {
203919,
},
["Martello Benedetto"] = {
362914,
397661,
397663,
397665,
},
["Piccolo Winston"] = {
204148,
},
["Lupo da Guerra Prestigioso"] = {
204166,
},
["Evocazione: Trappola Runica"] = {
204192,
},
["Seguace: Mog'dorg il Corrugato"] = {
204547,
},
["Seguace: Akazamzarak il Grande"] = {
204570,
},
["Schegge Crepitanti"] = {
217611,
},
["Ulthalesh"] = {
204819,
},
["Unione Pagine"] = {
204888,
},
["Unione Capitoli"] = {
204890,
},
["Venti del Fato"] = {
214284,
335902,
},
["Apertura Cassa dei Sashj'tar"] = {
204992,
},
["Torrente del Vuoto"] = {
214860,
},
["Rimozione Controllo"] = {
205072,
},
["DW Weapon Equipped Passive"] = {
205075,
},
["2H Weapon Equipped Passive"] = {
205076,
},
["1H Weapon Equipped Passive"] = {
205077,
},
["Mano Pesante di Archavon"] = {
205144,
},
["Meccamatrice di Stampa"] = {
205154,
209646,
},
["Scia di Ceneri"] = {
209122,
214083,
},
["Assalto del Signore del Vento"] = {
214854,
},
["Scaglia del Custode della Terra"] = {
208571,
},
["Evocazione: Guardiano - Luron"] = {
205381,
},
["Falce di Elune"] = {
205387,
},
["Dono di Sheilun"] = {
214483,
},
["Spadoni dei Valarjar"] = {
205443,
},
["Riapprendimento Scuoiatura"] = {
205500,
280520,
},
["Riapprendimento Erbalismo"] = {
205501,
280517,
},
["Riapprendimento Alchimia"] = {
205502,
},
["Riapprendimento Forgiatura"] = {
205503,
},
["Riapprendimento Incantamento"] = {
205504,
},
["Riapprendimento Ingegneria"] = {
205505,
},
["Riapprendimento Runografia"] = {
205507,
},
["Riapprendimento Oreficeria"] = {
205508,
},
["Riapprendimento Conciatura"] = {
205509,
},
["Riapprendimento Sartoria"] = {
205510,
},
["Bendaggio da Campo"] = {
205522,
},
["Furia di Odyn"] = {
214871,
},
["Grinfiartiglio"] = {
208602,
},
["Vilespulsione"] = {
234003,
},
["Vincoli Bianchi di Toravon"] = {
205658,
},
["Pirogenia di Alythess"] = {
205678,
},
["Feritoia delle Anime"] = {
205702,
},
["Rituale Ricorrente"] = {
205721,
},
["Costume da \"Ser Carletto\""] = {
205751,
},
["Vincolo del Potere di Lethtendris"] = {
205753,
},
["Cappuccio del Disprezzo Eterno"] = {
205797,
},
["Barretta Energetica Ultradensa"] = {
205798,
},
["Gambali Corazzati d'Ossa di Scuotiossa"] = {
205816,
},
["Ben Lucidato"] = {
205929,
},
["Navigazione"] = {
234449,
},
["Disarmamento"] = {
278927,
},
["Catena di Thrayn"] = {
206338,
},
["Mano della Fede di Tyr"] = {
206380,
},
["Viaggio degli Zann'esu"] = {
206397,
},
["Spezzaguerra"] = {
206429,
214870,
},
["Fiala di Gas Anestetico"] = {
206494,
},
["Bevuta"] = {
206548,
206807,
},
["Oscuramento Anima"] = {
222207,
},
["Squarto d'Essenza"] = {
278501,
},
["Loot Corrupted G'Hanir"] = {
206859,
},
["Racchette da Neve Pesopiuma di Ullr"] = {
206889,
},
["Profumo di Pioggia Omaggio"] = {
206902,
},
["TEST - Color Grading Aura"] = {
206926,
},
["Consiglio del Titano Oscuro"] = {
207271,
},
["Difesa Finale di Belo'vir"] = {
207277,
},
["Ruggito dei Sette Leoni"] = {
207280,
},
["Pietra della Magia di Kel'danath"] = {
207862,
},
["Intagliatore d'Anime"] = {
214740,
},
["Magnum Opus di Xavaric"] = {
207428,
},
["Calzari di Aggramar"] = {
207438,
1221407,
},
["Anello con Sigillo a Occhio di Gatto"] = {
207523,
},
["Diadema di Dragonfuoco di Darckli"] = {
207547,
},
["Trance di An'juna"] = {
207555,
},
["Guardia di Uther"] = {
207558,
},
["G'hanir, l'Albero Madre"] = {
207560,
},
["Aumento Conoscenza Artefatto"] = {
207586,
236302,
},
["Ilterendi, Corona Ingioiellata di Lunargenta"] = {
207587,
},
["Immortalità di Heathcliff"] = {
207599,
},
["Forza di Ferren Marcus"] = {
207614,
},
["Dono della Val'kyr Dorata"] = {
207628,
},
["Sussurro del Nathrezim"] = {
207633,
},
["Cinidaria, il Simbionte"] = {
207692,
},
["Galleggiante in Scatola"] = {
207695,
231291,
},
["Galleggiante Felino"] = {
207696,
231319,
},
["Galleggiante Anatroccolo"] = {
207698,
231341,
},
["Galleggiante Murloc"] = {
207699,
231349,
},
["Galleggiante Eccessivo"] = {
207700,
},
["Follia di Mangaza"] = {
207701,
},
["Sanguinite"] = {
207757,
209984,
1218128,
},
["Incremento Livello Oggetti"] = {
208142,
211996,
211997,
240855,
240857,
240858,
},
["Tocco Doloroso delle Gemelle"] = {
207721,
},
["Chiave di Kalyndras"] = {
207745,
},
["Cuore di Pietra di Ayala"] = {
207767,
},
["Furia di Fujieda"] = {
207775,
},
["Rabbia di Ceann-Ar"] = {
207779,
},
["Rituale dei Venti"] = {
207781,
},
["Tonico della Notte Solenne"] = {
215224,
},
["Guanti Lunghi di Elettroscaglie di Kakushan"] = {
207841,
},
["Pietralacrima di Elune"] = {
207932,
},
["Edraith, Vincoli di Aglaya"] = {
207943,
},
["Assalto Oscuro di Sacrolash"] = {
207952,
337111,
},
["Scheggia di Exodar"] = {
207970,
},
["Occhio della Distorsione Fatua"] = {
207994,
},
["Eclissi di Katsuo"] = {
208045,
},
["Segreto di Sephuz"] = {
208051,
234867,
},
["Fasciature d'Assalto di Rhonin"] = {
208080,
},
["Stratagemma Senza Tempo"] = {
208091,
},
["Immagine di Kalec"] = {
208097,
},
["Tocco Bruciante di Koralon"] = {
208099,
},
["Presa di Dama Vashj"] = {
208146,
},
["Draugr, Cinturone del Re Imperituro"] = {
208161,
},
["Peso della Terra"] = {
208177,
},
["Acchiappasogni di Smeraldo"] = {
208190,
},
["Essenza dell'Infusione"] = {
208191,
},
["Energia Vile Manipolata"] = {
208199,
},
["Muta Intatta di Nazjatar"] = {
208207,
},
["Stivali di Ailuro"] = {
208209,
},
["Previdenza di Norgannon"] = {
236373,
1221409,
},
["Presa di Arisec"] = {
208219,
},
["Saggezza di Aman'thul"] = {
208220,
},
["Doppia Determinazione"] = {
208228,
},
["Essenza di G'hanir"] = {
214845,
},
["Promessa di Elune, Dea della Luna"] = {
208283,
},
["Lame da Guerra degli Aldrachi"] = {
225107,
},
["Bracciali del Selvatico"] = {
208319,
},
["Incastonamento Eterno di Elize"] = {
208342,
},
["Volontà di Valeera"] = {
208402,
},
["Furia Scatenata di Liadrin"] = {
208408,
},
["Passo del Satiro d'Ombra"] = {
208436,
},
["Push Item - Hide of Dresaron"] = {
208677,
},
["Fasce di Luffa"] = {
208681,
},
["Medaglione del Gladiatore"] = {
277179,
336126,
},
["Inganno del Signore del Terrore"] = {
208692,
},
["Acrimonia di Al'Akir"] = {
208699,
},
["Servitù di Malacarne"] = {
208706,
},
["Lezione di Razuvious"] = {
208713,
},
["Echi della Grande Separazione"] = {
208722,
336215,
},
["Nucleo Caricato di Emalon"] = {
208741,
},
["Redenzione di Nobundo"] = {
208763,
},
["Ribilanciatori Elementali"] = {
208776,
},
["Volontà Rinnovata di Koltira"] = {
208782,
},
["Uvanimor, l'Anello Non Bello"] = {
208786,
},
["Maschera della Festa Incantata"] = {
208824,
},
["Pazzia di Streten"] = {
208821,
},
["Stabilizzatori Bionici dei Mo'arg"] = {
208826,
},
["Rabbia dei Mezzo-Giganti"] = {
208827,
},
["Birra Imperiale di Gai Plin"] = {
208837,
},
["Cenedril, Specchio dell'Odio"] = {
208842,
},
["Perfidia dei Sin'dorei"] = {
208868,
},
["Osservazione Fondamentale"] = {
208878,
},
["Dono di Veri'thas"] = {
208881,
},
["Rimozione Pietrificazione"] = {
208883,
},
["Maschera Vudù della Cacciatrice dell'Ombra"] = {
208884,
},
["Creazione Polvere del Tradimento"] = {
208889,
},
["Ripudio dei Mezzo-Giganti"] = {
208892,
},
["Passi Vespertini"] = {
208895,
},
["Manette dell'Emosuzione di Mannoroth"] = {
208908,
},
["Vista della Sentinella"] = {
208912,
},
["Radici di Shaladrassil"] = {
233665,
},
["Sacrificio di Loramus Thalipedes"] = {
209002,
},
["Insegna di Corvolesto"] = {
209041,
},
["Consunzione di Thal'kiel"] = {
209046,
},
["Tempo Rapido"] = {
361428,
},
["Occhio di Tyr"] = {
209202,
214856,
},
["Manette di Bryndaor"] = {
209228,
},
["Copertura del Corno per Libagioni"] = {
209256,
},
["Kilt Mistico del Maestro delle Rune"] = {
209280,
},
["Fascione dell'Infinito"] = {
209311,
281263,
},
["Purchase the Book Credit"] = {
209321,
},
["Manie di Grandezza"] = {
209354,
},
["Intuizione di Oneth"] = {
209405,
},
["Rimedio dei Chioma Ricca"] = {
209418,
},
["Polsiere Fradice di Pelleverde"] = {
209420,
},
["Manette del Re del Sole"] = {
209450,
},
["Punta di Terrore"] = {
209496,
},
["Chiodatura di Ferro Riflettente"] = {
209497,
},
["Aculeo Consacrato"] = {
209498,
},
["Punta di Fuoco"] = {
209499,
},
["Vileriquia"] = {
209501,
},
["Scioccatore"] = {
209502,
},
["Fibrilla dell'Anima"] = {
209507,
},
["Fibrilla Immacolata"] = {
209509,
},
["Marchio Acqueo"] = {
209510,
},
["Marchio di Straszan"] = {
209511,
},
["Segnale della Nave"] = {
245437,
},
["Staffe di Demonacciaio"] = {
209563,
209564,
},
["Anello con Opale della Regina"] = {
209603,
209606,
209609,
},
["Pendente con Opale della Regina"] = {
209604,
209607,
209610,
},
["Vera con Rubino d'Ombra"] = {
209605,
209608,
209611,
},
["Boa di Fagliaroccia"] = {
209645,
},
["Maelstrom Tagliente"] = {
214980,
},
["Sharas'dal, Scettro delle Maree"] = {
209684,
},
["Zanne del Divoratore"] = {
209816,
},
["Individua Bestie"] = {
210065,
},
["Chiave della Porta della Cella"] = {
210097,
},
["Scudo della Verità"] = {
210132,
},
["Glifo - Sparizione"] = {
210212,
},
["Creazione Pigmento"] = {
210267,
},
["Polvere Paralizzante"] = {
210276,
},
["Glifo - Camaleonte Ferino"] = {
225532,
},
["Camaleonte Ferino"] = {
210334,
},
["Bocciolo Autunnale"] = {
210343,
},
["Follow Me, Sweet Wee Creature"] = {
210390,
},
["Fiasca del Sogno di Ysera"] = {
210427,
},
["Holy Paladin Temp Libram Passive"] = {
210510,
},
["Energizzazione Guardiano"] = {
210523,
},
["Invocatori delle Maree del Pretoriano"] = {
210604,
},
["Focalizzatore di Jonat, l'Anziano"] = {
210606,
},
["Canti della Battaglia"] = {
210608,
210653,
},
["Canti della Pace"] = {
210626,
210654,
},
["Canti della Legione"] = {
210628,
210656,
},
["Volontà Incrollabile di Muze"] = {
210632,
},
["Gufo Reale del Nord"] = {
210665,
},
["Ekoporter, Creatore di Mondi"] = {
210667,
},
["Gufo Guardiano Immaturo"] = {
210669,
},
["Occhio Estinto"] = {
210671,
},
["Occhio Perfido"] = {
210672,
},
["Occhio dell'Inquisizione"] = {
210673,
},
["Draghetto del Sogno"] = {
210674,
},
["Draghetto dell'Incubo"] = {
210675,
},
["Gelatina delle Fogne"] = {
210677,
},
["Maialino Crestamanto"] = {
210678,
},
["Maialino Bruno"] = {
210679,
},
["Maialino Nero"] = {
210680,
},
["Maialino Taumaturgico"] = {
210681,
},
["Allarm-Bot"] = {
210682,
},
["Orotron d'Imitazione"] = {
210683,
},
["Progenie Rossa"] = {
210690,
},
["Progenie delle Linee di Faglia"] = {
210691,
},
["Cucciolo di Grancorno"] = {
210694,
},
["Val'kyr Illuminata"] = {
210695,
},
["Dragony Tunkins"] = {
210697,
},
["Cucciolo Celestiale"] = {
210698,
},
["Cucciolo di Vilpipistrello"] = {
210699,
},
["Cucciolo di Corgi"] = {
210701,
},
["Frenesia di Grigiomanto"] = {
214843,
},
["Marchio di Aluneth"] = {
214849,
},
["T'uure"] = {
210733,
},
["Baccello dell'Incubo"] = {
210766,
},
["Profanazione di Razelikh"] = {
210840,
337544,
},
["Paramenti di Acherus"] = {
210852,
},
["Protezione del Serpente di Vol'jin"] = {
210858,
},
["Paraspalle del Maestro Runico"] = {
210867,
},
["Kirel Narak"] = {
210970,
},
["Guardaspalle di Pietra d'Ossidiana"] = {
210992,
},
["Maschera dell'Immagine Speculare"] = {
211006,
},
["Polvere Fatata"] = {
323695,
},
["50 Mana Antico"] = {
211161,
222929,
},
["Bicchiere di Arcavino"] = {
211171,
},
["Risarcimento dell'Arcivescovo Benedictus"] = {
211317,
},
["Al'maiesh, Fascia della Speranza"] = {
211435,
},
["Solitudine"] = {
221837,
},
["Sguardo della Giustizia"] = {
211557,
},
["Petardi Incantati"] = {
211613,
},
["Recupero Teschio dei Man'ari"] = {
211766,
},
["Lame del Caos"] = {
214796,
},
["Creazione Inchiostro"] = {
211808,
},
["Glifo - Salvatore Sfolgorante"] = {
225560,
},
["Salvatore Sfolgorante"] = {
211830,
},
["Mano d'Argento"] = {
211838,
216318,
},
["Glifo - Occhio dell'Inquisitore"] = {
225554,
},
["Occhio dell'Inquisitore"] = {
211900,
},
["Occhio del Demone"] = {
211911,
},
["Aluneth"] = {
211954,
},
["Kit da Birraio"] = {
211972,
},
["Lancio Torta"] = {
370616,
370937,
},
["Titanassalto"] = {
212009,
},
["Unisono"] = {
212123,
},
["Marcia della Legione"] = {
212132,
},
["Odr, Scialle degli Ymirjar"] = {
212172,
337163,
},
["Sigillo della Necrofantasia"] = {
212216,
},
["Qa'pla, Ordine di Guerra in Eredun"] = {
212278,
336830,
},
["Artiglio del Grande Predatore"] = {
212329,
},
["Glifo - Arpione a Tridente"] = {
225543,
},
["Arpione a Tridente"] = {
212343,
},
["Glifo - Arpione a Rampino"] = {
225541,
},
["Birra di Hiro"] = {
212400,
},
["Glifo - Aracnofobia"] = {
225535,
},
["Aracnofobia"] = {
212408,
},
["Glifo - Nemesi di Nesingwary"] = {
225536,
},
["Nemesi di Nesingwary"] = {
212411,
},
["Glifo - Bengala Goblin Anti-Gravitazionale"] = {
225539,
},
["Bengala Goblin Anti-Gravitazionale"] = {
212452,
},
["Bengala Sospeso"] = {
212463,
},
["Creazione Vilruna Empirea"] = {
212510,
},
["Glifo - Ghiaccio Spezzato"] = {
225522,
},
["Ghiaccio Secco"] = {
212527,
},
["Stivaletti Astuti di Thraxi"] = {
212539,
},
["Stivaletti da Bracconaggio di Nesingwary"] = {
212574,
},
["Raptor Spettrale"] = {
212633,
},
["Sassolini"] = {
212634,
},
["Glifo - Sassolini"] = {
225552,
},
["Glifo - Lampeggio"] = {
225551,
},
["Lampeggio"] = {
212637,
},
["Antica Regina"] = {
212643,
},
["Acume di Dalaran"] = {
212660,
292849,
},
["Zoom"] = {
212749,
},
["Uccidi Corriere"] = {
212750,
},
["Offerta di Vino"] = {
212781,
},
["Granata del Clone"] = {
212849,
},
["Pietra Evolutiva Immacolata Animale"] = {
212856,
},
["Pietra Evolutiva Immacolata Elementale"] = {
212857,
370241,
},
["Pietra Evolutiva Immacolata Magica"] = {
212858,
},
["Pietra Evolutiva Immacolata Dragoide"] = {
212859,
},
["Pietra Evolutiva Immacolata Volante"] = {
212860,
},
["Pietra Evolutiva Immacolata Meccanica"] = {
212861,
},
["Pietra Evolutiva Immacolata Bestiale"] = {
212862,
},
["Pietra Evolutiva Immacolata Acquatica"] = {
212863,
},
["Pietra Evolutiva Immacolata Non Morta"] = {
212864,
},
["Pietra Evolutiva Immacolata Umanoide"] = {
212866,
},
["Artigliatori Rossi Ardenti"] = {
212875,
},
["Campo Scintillante"] = {
212908,
},
["Forza di Sal'salabim"] = {
212935,
},
["Marchio dell'Assassinio"] = {
212952,
},
["Lamento di Lana'thel"] = {
212974,
},
["Recupero Zanne di Grigiomanto"] = {
212994,
},
["Costrizione di Varo'then"] = {
213014,
},
["Cassa di Vestiti: Cittadini di Dalaran"] = {
213031,
213035,
},
["Cassa di Vestiti: Nucleo Ardente"] = {
213032,
213037,
},
["Cassa di Vestiti: Opera di Karazhan"] = {
213033,
213036,
},
["Tocco Proibito del Maestro Nascosto"] = {
213112,
},
["Vedova Zannacremisi"] = {
213115,
},
["Infernale di Vilfiamma"] = {
213134,
},
["Helbrine, Corda del Predone delle Nebbie"] = {
213154,
},
["Scrutasangue Predatoria"] = {
213158,
},
["Cacciatrice Piumanevosa"] = {
213163,
},
["Beccotruce Brillante"] = {
213164,
},
["Grinfiafina Verdastra"] = {
213165,
},
["Vilsegugio del Nucleo"] = {
213209,
},
["Reclutamento della Società Empirea"] = {
213226,
},
["Roccia della Spaccatura Instabile"] = {
213258,
},
["Lettiera"] = {
213337,
},
["Grancorno Nordico Maestoso"] = {
213339,
},
["Infernale del Nucleo di Fiamme"] = {
213349,
},
["Infernale Geloatroce"] = {
213350,
},
["Giustizia Assoluta di Akainu"] = {
213359,
},
["Avvelenamento Cibo"] = {
213416,
217846,
},
["Rilascio Imp"] = {
213451,
},
["Dominazione Demone"] = {
213463,
},
["Lancio Ghiandola di Filatela"] = {
213481,
},
["Creazione Grimaldelli"] = {
213485,
},
["Pietra Evolutiva Immacolata"] = {
213521,
},
["Birra Evasiva"] = {
213664,
224551,
},
["Affondo Preciso"] = {
213712,
},
["Creazione Mastodonte Blu"] = {
213792,
},
["Creazione Mastodonte Verde Acqua"] = {
213799,
},
["Creazione Mastodonte Verde"] = {
213800,
},
["Creazione Mastodonte Grigio"] = {
213802,
},
["Evocazione: Mastodonte Blu"] = {
213810,
},
["Evocazione: Mastodonte Verde"] = {
213812,
},
["Evocazione: Mastodonte Verde Acqua"] = {
213813,
},
["Evocazione: Mastodonte Grigio"] = {
213814,
},
["Bardatura del Vilsegugio del Nucleo"] = {
213916,
},
["Offerta di Sangue"] = {
213918,
},
["Sblocco Portale"] = {
214008,
214009,
214010,
214011,
214012,
214013,
},
["Bomba Pestapeste"] = {
214066,
},
["Messaggio in Codice"] = {
214079,
218892,
},
["Patto di Sangue dell'Ingannatore"] = {
214131,
},
["Antitossina Fatua"] = {
214140,
},
["Bomba del Vortice"] = {
224158,
},
["Visione Spettrale"] = {
279977,
},
["Maledizione Finale di Kazzak"] = {
214225,
},
["Bracciali delle Tempeste"] = {
214260,
},
["Sigillo di Wilfred dell'Evocazione Superiore"] = {
214345,
337020,
},
["Essenza dell'Incubo"] = {
214349,
},
["Lancio Bolas"] = {
251902,
},
["Corpo Cristallino"] = {
214366,
},
["Vigore di Magtheridon"] = {
214403,
},
["Fiamme Soffocanti"] = {
214449,
},
["Cristallo di Faglia Radioso"] = {
214482,
},
["Fascione di Maiev, Sacerdotessa della Luna"] = {
214484,
},
["Catene da Allenamento della Famiglia Zodyck"] = {
214569,
},
["Skjoldr, Santuario di Ivagont"] = {
214576,
},
["Presa di Xalan il Temuto"] = {
214620,
},
["Fermezza del Signore della Guerra"] = {
214622,
},
["Ispirazione di Dejahna"] = {
214633,
281456,
},
["Dardo d'Ebano"] = {
214851,
},
["Benda Benedetta"] = {
214689,
259483,
},
["Abbraccio di Phyrix"] = {
234689,
},
["Gelonero"] = {
214775,
},
["Pesce di Fondale Brinafonda"] = {
214791,
},
["Pony d'Artificio"] = {
214814,
},
["Barile Fiammeggiante"] = {
214852,
},
["Dummy Tooltip and General Passive"] = {
214859,
214863,
214866,
214867,
},
["Bocciolo di G'hanir"] = {
223670,
},
["Rito di Liberazione"] = {
214953,
},
["Infoderata nel Gelo"] = {
214962,
},
["Bolla Gassosa"] = {
214971,
},
["Resti Magici"] = {
215043,
},
["Crollo del Muro"] = {
215057,
},
["Ordine di Tak'theritrix"] = {
215068,
},
["Manipolatore del Destino"] = {
215090,
},
["Vertebra di Naj'entus"] = {
215096,
},
["Lame Sterminatrici di Re"] = {
215112,
},
["Poltiglia Coagulante"] = {
215120,
},
["Rigurgito Fetido"] = {
215127,
},
["Stabilizzazione"] = {
247414,
435393,
},
["Kaskata Oculare di Raddon"] = {
215149,
},
["Ippogrifo del Passato"] = {
215159,
},
["Vigore della Divinità del Tuono"] = {
215176,
},
["Gemma Strana"] = {
215193,
},
["Ragnatela di Fase"] = {
215196,
},
["Raccolta Acqua Arcana"] = {
215207,
},
["Ultimo Respiro di Anund"] = {
215209,
},
["Manto della Naglfar"] = {
215247,
},
["Seduzione di Madre Shahraz"] = {
236523,
},
["Echi Delicati"] = {
215266,
},
["Applicazione"] = {
298668,
},
["Cassa Incospicua"] = {
215329,
},
["Fauci Rancide"] = {
215404,
},
["Ombra Collassante"] = {
215467,
},
["Set: Piastre del Gladiatore Brutale"] = {
215490,
238953,
},
["Attesa"] = {
288079,
},
["Armamenti dello Sfidante di Draenor"] = {
215536,
},
["Alagreve Capolavoro"] = {
215545,
},
["Rattostallone"] = {
215558,
},
["Gufo Pigmeo"] = {
215560,
},
["Creazione Potenziatore Arcano"] = {
215740,
},
["Prole di Serpentrix"] = {
215745,
},
["Organizzatore Particellare"] = {
215751,
},
["Petey"] = {
215757,
},
["Scagliafiamma"] = {
215767,
},
["Maree Crescenti"] = {
242458,
},
["Matrona degli Imp - Richiamo Imp Casuale"] = {
215892,
},
["Pietra della Salute di Iranima"] = {
215909,
},
["Stivali dell'Efficienza"] = {
215915,
},
["Travestimento da Pirata d'Emergenza"] = {
215916,
},
["Libro di Insulti Mangiucchiato"] = {
215935,
},
["Sentiero dei Valarjar"] = {
215956,
},
["Curiosità di Xavier"] = {
215957,
},
["Item Aura"] = {
216042,
},
["Set: Maglia della Crociata Scarlatta"] = {
216045,
},
["Set: Piastre della Crociata Scarlatta"] = {
216046,
},
["Perseveranza del Martire d'Ebano"] = {
216059,
},
["Bomba Scoiattolo Meccanica"] = {
216085,
},
["Focus Rituale"] = {
346447,
},
["Pietra dell'Anima dei Nobili Oscuri"] = {
233621,
},
["Stufato con Patate"] = {
216333,
},
["Carré di Costine"] = {
216347,
},
["Terzo Vento"] = {
216431,
},
["Pozione d'Acqua Salata"] = {
216468,
},
["Scommessa della Fiamma Nera"] = {
216506,
},
["Occhiali Fantabirra XL"] = {
216526,
},
["Set: Piastre del Gladiatore Guerrafondaio"] = {
216541,
216542,
},
["Set: Piastre Oscure del Gladiatore Guerrafondaio"] = {
216543,
216544,
},
["Set: Scaglie del Gladiatore Guerrafondaio"] = {
216545,
216546,
},
["Set: Maglia Rinforzata del Gladiatore Guerrafondaio"] = {
216547,
216548,
},
["Set: Maglia Inanellata del Gladiatore Guerrafondaio"] = {
216549,
216550,
},
["Set: Pelle di Drago del Gladiatore Guerrafondaio"] = {
216551,
216552,
},
["Set: Cuoioferro del Gladiatore Guerrafondaio"] = {
216553,
216554,
},
["Set: Cuoio del Gladiatore Guerrafondaio"] = {
216555,
216556,
},
["Set: Seta del Gladiatore Guerrafondaio"] = {
216557,
216558,
},
["Set: Raso del Gladiatore Guerrafondaio"] = {
216559,
216560,
},
["Set: Viltela del Gladiatore Guerrafondaio"] = {
216561,
216562,
},
["Set: Maglia Inanellata del Combattente Primordiale"] = {
216565,
216566,
},
["Set: Pelle di Drago del Combattente Primordiale"] = {
216567,
216568,
},
["Set: Piastre Oscure del Combattente Primordiale"] = {
216569,
216570,
},
["Set: Viltela del Combattente Primordiale"] = {
216571,
216572,
},
["Set: Cuoioferro del Combattente Primordiale"] = {
216573,
216574,
},
["Set: Cuoio del Combattente Primordiale"] = {
216575,
216576,
},
["Set: Piastre del Combattente Primordiale"] = {
216577,
216578,
},
["Set: Maglia Rinforzata del Combattente Primordiale"] = {
216579,
216580,
},
["Set: Raso del Combattente Primordiale"] = {
216581,
216582,
},
["Set: Scaglie del Combattente Primordiale"] = {
216583,
216584,
},
["Set: Seta del Combattente Primordiale"] = {
216585,
216586,
},
["Set: Maglia Inanellata del Gladiatore Primordiale"] = {
216587,
216588,
},
["Set: Pelle di Drago del Gladiatore Primordiale"] = {
216589,
216590,
},
["Set: Piastre Oscure del Gladiatore Primordiale"] = {
216591,
216592,
},
["Set: Viltela del Gladiatore Primordiale"] = {
216593,
216594,
},
["Set: Cuoioferro del Gladiatore Primordiale"] = {
216595,
216596,
},
["Set: Cuoio del Gladiatore Primordiale"] = {
216597,
216598,
},
["Set: Piastre del Gladiatore Primordiale"] = {
216599,
216600,
},
["Set: Maglia Rinforzata del Gladiatore Primordiale"] = {
216601,
216602,
},
["Set: Raso del Gladiatore Primordiale"] = {
216603,
216604,
},
["Set: Scaglie del Gladiatore Primordiale"] = {
216605,
216606,
},
["Set: Seta del Gladiatore Primordiale"] = {
216607,
216608,
},
["Set: Maglia Inanellata del Combattente Guerrafondaio"] = {
216610,
216611,
},
["Set: Pelle di Drago del Combattente Guerrafondaio"] = {
216612,
216613,
},
["Set: Piastre Oscure del Combattente Guerrafondaio"] = {
216614,
216615,
},
["Set: Viltela del Combattente Guerrafondaio"] = {
216616,
216617,
},
["Set: Cuoioferro del Combattente Guerrafondaio"] = {
216618,
216619,
},
["Set: Cuoio del Combattente Guerrafondaio"] = {
216620,
216621,
},
["Set: Piastre del Combattente Guerrafondaio"] = {
216622,
216623,
},
["Set: Maglia Rinforzata del Combattente Guerrafondaio"] = {
216624,
216625,
},
["Set: Raso del Combattente Guerrafondaio"] = {
216626,
216627,
},
["Set: Scaglie del Combattente Guerrafondaio"] = {
216628,
216629,
},
["Set: Seta del Combattente Guerrafondaio"] = {
216630,
216631,
},
["Set: Maglia Inanellata del Combattente Indomito"] = {
216632,
216633,
},
["Set: Pelle di Drago del Combattente Indomito"] = {
216634,
216635,
},
["Set: Piastre Oscure del Combattente Indomito"] = {
216636,
216637,
},
["Set: Viltela del Combattente Indomito"] = {
216638,
216639,
},
["Set: Cuoioferro del Combattente Indomito"] = {
216640,
216641,
},
["Set: Cuoio del Combattente Indomito"] = {
216642,
216643,
},
["Set: Piastre del Combattente Indomito"] = {
216644,
216645,
},
["Set: Maglia Rinforzata del Combattente Indomito"] = {
216646,
216647,
},
["Set: Raso del Combattente Indomito"] = {
216648,
216649,
},
["Set: Scaglie del Combattente Indomito"] = {
216650,
216651,
},
["Set: Seta del Combattente Indomito"] = {
216652,
216653,
},
["Set: Maglia Inanellata del Gladiatore Indomito"] = {
216654,
216655,
},
["Set: Pelle di Drago del Gladiatore Indomito"] = {
216656,
216657,
},
["Set: Piastre Oscure del Gladiatore Indomito"] = {
216658,
216659,
},
["Set: Viltela del Gladiatore Indomito"] = {
216660,
216661,
},
["Set: Cuoioferro del Gladiatore Indomito"] = {
216662,
216663,
},
["Set: Cuoio del Gladiatore Indomito"] = {
216664,
216665,
},
["Set: Piastre del Gladiatore Indomito"] = {
216666,
216667,
},
["Set: Maglia Rinforzata del Gladiatore Indomito"] = {
216668,
216669,
},
["Set: Raso del Gladiatore Indomito"] = {
216670,
216671,
},
["Set: Scaglie del Gladiatore Indomito"] = {
216672,
216673,
},
["Set: Seta del Gladiatore Indomito"] = {
216674,
216675,
},
["Arsenale: Armi del Combattente Primordiale"] = {
216729,
216730,
},
["Arsenale: Armi del Combattente Guerrafondaio"] = {
216731,
216732,
},
["Arsenale: Armi del Combattente Indomito"] = {
216733,
216734,
},
["Arsenale: Armi del Gladiatore Primordiale"] = {
216735,
216736,
},
["Arsenale: Armi del Gladiatore Indomito"] = {
216738,
216739,
},
["Arsenale: Armi del Gladiatore Guerrafondaio"] = {
216740,
216741,
},
["Pozione della Sfida"] = {
216802,
},
["Pozione dell'Invisibilità Irrilevante"] = {
216805,
},
["Pozione dei Sensi Affinati"] = {
216810,
},
["Carico di Mele"] = {
216827,
},
["Sedativo Temporale"] = {
216867,
},
["Fiasca di Mana di Kel'danath"] = {
216918,
},
["Internal Only - Create Warlock Troops"] = {
216989,
},
["Rianimazione Ghoul"] = {
217050,
},
["Tomo delle Illusioni - Azeroth"] = {
217151,
},
["Planata Lunare"] = {
217153,
281521,
},
["Tomo delle Illusioni - Terre Esterne"] = {
217171,
},
["Tomo delle Illusioni - Nordania"] = {
217172,
},
["Tomo delle Illusioni - Cataclysm"] = {
217173,
},
["Tomo delle Illusioni - Signori Elementali"] = {
217174,
},
["Tomo delle Illusioni - Pandaria"] = {
217175,
},
["Tomo delle Illusioni - Segreti degli Shandaren"] = {
217177,
217651,
},
["Tomo delle Illusioni - Draenor"] = {
217180,
217655,
},
["Pastinaca Giovane"] = {
217218,
},
["Illusione: Fuoco Solare"] = {
217257,
},
["Illusione: Freddanima"] = {
217258,
},
["Illusione: Guardialama"] = {
217261,
},
["Illusione: Colosso"] = {
217265,
},
["Illusione: Marchio dei Torvaluna"] = {
217267,
},
["Illusione: Marchio dei Manomozza"] = {
217269,
},
["Illusione: Marchio dei Guerci Insanguinati"] = {
217270,
},
["Illusione: Marchio dei Roccianera"] = {
217271,
},
["Illusione: Incubo"] = {
217435,
},
["Illusione: Cronos"] = {
217440,
},
["Illusione: Mortefredda"] = {
217453,
},
["Spiriti dello Spirito"] = {
217461,
},
["Sguardo di Collidus il Guardiano Distorcente"] = {
217473,
},
["Birra Stagionale Tempestosa"] = {
217481,
},
["Birra Scura di Gordok"] = {
217489,
},
["Frammento della Prigione del Traditore"] = {
217496,
},
["Birra Rosso Sangue di Mannoroth"] = {
217504,
},
["Pilastri del Portale Oscuro"] = {
217519,
337065,
},
["Cappello Mistico da Matricola"] = {
217597,
},
["Molatura Cristallo"] = {
217613,
},
["Cinta Invernale di Ovyd"] = {
217634,
},
["Chiamata del Maestro"] = {
217668,
},
["Lancio Salsiccia"] = {
217685,
},
["Rinfresco di Meryl"] = {
217687,
},
["Famoso Cappello a Salsiccia di Gravil Trecciadoro"] = {
217708,
},
["Mantello delle Vilfiamme"] = {
217735,
},
["Illusione: Runa della Lama di Ghiaccio"] = {
217776,
},
["Ritrovamento Fu Zan"] = {
217814,
},
["Esca Ipermagnetica"] = {
217835,
},
["Sardina Aurifaga"] = {
217836,
},
["Globo di Colla Attaccatutto"] = {
217837,
},
["Generatore di Microvortici"] = {
217838,
},
["Cristallo del Desiderio"] = {
217839,
},
["Agente Legante Alchemico"] = {
217840,
},
["Bacchetta dell'Assorbimento"] = {
217841,
299101,
},
["Stella Marina con Filo"] = {
217842,
},
["Piccolo Apparato Afferrante"] = {
217844,
},
["Bevanda"] = {
262568,
274913,
274914,
348436,
396919,
396920,
452382,
452384,
1269919,
1290929,
1291791,
1291831,
1291949,
1291950,
},
["Costume Formidabile da \"Grommash\""] = {
217917,
},
["Portale Tascabile delle Mascotte"] = {
218078,
},
["Costume da Banshee"] = {
218131,
},
["Collasso Solare"] = {
225134,
},
["Aumento Salute"] = {
218194,
},
["Sblocco Avvizzito Berserker"] = {
218195,
},
["Risucchio Energia"] = {
293024,
},
["Scheggia Lenitiva di Fagliaroccia"] = {
218252,
},
["Vera dei Sussurri Calmanti"] = {
218254,
},
["Sblocco Furioso di Mana"] = {
218259,
},
["Sblocco Veggente della Magia"] = {
218270,
},
["Sblocco Invocatore delle Stelle"] = {
218271,
},
["Integratore Inquietante"] = {
218279,
},
["Richiamo della Luce"] = {
248851,
},
["Contenuto"] = {
406069,
},
["Assalti Ricorrenti"] = {
225135,
},
["Spirito dell'Aquila"] = {
218513,
},
["Colpo sull'Incudine"] = {
288452,
401306,
},
["Ho un Artiglio!"] = {
218538,
},
["Ho un Guscio!"] = {
218540,
},
["Ho l'Olio!"] = {
218541,
},
["Ho la Sabbia!"] = {
218542,
},
["Set: Armatura Vilforgiata"] = {
218766,
},
["Set: Armatura di Vilmaglia"] = {
218767,
},
["Set: Armatura di Cuoio di Vilmanto"] = {
218768,
},
["Set: Armatura di Stoffa Vilinfusa"] = {
218769,
},
["Vilforgiatura"] = {
218772,
},
["Presidio dei Lanciastellare"] = {
218844,
},
["Esca Arcana"] = {
218861,
},
["Glifo - Scudo Cremisi"] = {
225525,
},
["Scudo Cremisi"] = {
218983,
},
["Glifo - Scudo Congelato"] = {
225524,
},
["Guscio Congelato"] = {
218991,
},
["Glifo - Sentiero della Foresta"] = {
225533,
},
["Sentiero della Foresta"] = {
219094,
},
["12° anniversario di WoW"] = {
219159,
},
["Glifo - Stalla Feroce"] = {
225538,
},
["Stalla Feroce"] = {
219184,
},
["Glifo - Maleficio Animale"] = {
225550,
},
["Maleficio Animale"] = {
219214,
},
["Picchiata d'Aquila"] = {
390241,
},
["Rito della Shivarra"] = {
219437,
225556,
},
["Rito del Signore del Vuoto"] = {
219446,
225558,
},
["Rito dell'Abissale"] = {
219460,
225553,
},
["Rito della Guardia dell'Ira"] = {
219468,
225559,
},
["Fulmine dello Yak Crepitante"] = {
219511,
},
["Glifo - Fulmine dello Yak Crepitante"] = {
232274,
},
["Fulmine della Gru Crepitante"] = {
219514,
},
["Fregio dei Valarjar"] = {
219527,
228617,
240032,
241226,
1249738,
},
["Fregio dei Plasmasogni"] = {
219528,
228614,
240033,
241223,
1249744,
},
["Fregio della Corte di Farondis"] = {
219529,
228613,
240034,
241222,
1249745,
},
["Fregio della Tribù Alto Monte"] = {
219530,
228615,
240035,
241224,
1249742,
},
["Fregio delle Custodi"] = {
219531,
228618,
240036,
241221,
1249736,
},
["Fregio degli Esuli Oscuri"] = {
219532,
228616,
240037,
241225,
1249739,
},
["Glifo - Grazia di Yu'lon"] = {
225547,
},
["Grazia di Yu'lon"] = {
219558,
},
["Glifo - Infuocato"] = {
225546,
},
["Glifo - Proporzioni Metamorfiche"] = {
225545,
},
["Proporzioni Metamorfiche"] = {
219632,
},
["Trasparenza Spettrale"] = {
219670,
},
["Glifo - Scoppio Lampo"] = {
225549,
},
["Teschio del Demone"] = {
219708,
},
["Anime Viltoccate"] = {
219714,
},
["Glifo - Anime Toccate dal Mana"] = {
225529,
},
["Anime Toccate dal Mana"] = {
219746,
},
["Crystallized Bough Cover Spell"] = {
219773,
},
["Banane Dorate"] = {
220181,
},
["Scettro di Sargeras"] = {
219839,
},
["Luce di A'dal"] = {
219840,
},
["Cristallo del Vilfocus"] = {
219871,
},
["Semina Seme del Sogno"] = {
224471,
},
["Banchetto dei Sotterranei"] = {
220021,
},
["Bardatura per Rattostallone"] = {
220123,
},
["Ali Paglierine"] = {
220158,
},
["Evocazione: Prole della Luce"] = {
220193,
},
["Piano Generale"] = {
220195,
},
["Bardature per Rattostalloni"] = {
220229,
},
["Glifo - Vilali"] = {
225527,
},
["Vilali"] = {
220230,
},
["Ali Lacere"] = {
220231,
},
["Tartarughe da Guerra Mutanti Giovani"] = {
220236,
},
["Vilinteriora"] = {
220237,
},
["Glifo - Vilnemici"] = {
225528,
},
["Vilnemici"] = {
220241,
},
["Glifo - Nemici d'Ombra"] = {
225530,
},
["Nemici d'Ombra"] = {
220245,
},
["Sciacquone per Crocolischi"] = {
220253,
},
["Fischietto Stridente"] = {
220260,
},
["Contratto Vincolaimp"] = {
220265,
},
["Contratto della Sorella Vedova"] = {
220266,
},
["Bacchetta del Mana Selvaggio"] = {
220273,
},
["Glifo - Surriscaldamento"] = {
225548,
},
["Evocazione: Senzavolto"] = {
220287,
},
["Essenza della Luce"] = {
220356,
},
["Visione di Velen"] = {
235966,
},
["Esca di Jorhuttam"] = {
220497,
},
["7.0 DK Order Hall Mount Dummy"] = {
220499,
},
["7.0 Paladin Order Hall Mount Dummy"] = {
220508,
},
["Coperta da Sella dei Totem Sanguinario"] = {
220510,
220511,
},
["Emanazioni dei Venti"] = {
220584,
},
["Rimozione"] = {
315240,
},
["Crogiolo Vorticoso di Anime"] = {
220645,
},
["Rune dell'Oscuramento"] = {
220651,
},
["Gancio dello Spezzaossa"] = {
220655,
},
["Maschera del Calcamorte"] = {
220658,
},
["Baluardo della Custode di Ferro"] = {
220662,
},
["Fiorsole"] = {
220663,
224301,
},
["Scarpe Scivolose"] = {
220664,
},
["Polvere di Fumo"] = {
220665,
},
["Piuma dello Spirito Lunare"] = {
220670,
},
["Marchio del Guardiano della Selva"] = {
220676,
},
["Ghianda dell'Eternità"] = {
220679,
},
["Progetti del Grande Architetto"] = {
220681,
},
["Coltelli Debilitanti"] = {
220682,
},
["Note di Syriel Lunacrescente: Guardiacorvo"] = {
220683,
},
["Ultimo Soffio della Foresta"] = {
220684,
},
["Carica del Tritalana"] = {
220688,
},
["Progetto delle Stelle"] = {
220690,
},
["Cristallo Inestinguibile"] = {
220691,
},
["Leggenda del Signore delle Scimmie"] = {
220692,
},
["Soffio della Serpe Immortale"] = {
220693,
},
["Mano della Tempesta"] = {
220694,
},
["Segreti Perduti del Guardiano"] = {
220696,
},
["Scintilla dell'Esarca Caduto"] = {
220699,
},
["Cuore della Corruzione"] = {
220701,
},
["Scritti sulla Fine"] = {
220703,
},
["Bastone della Genia della Luce"] = {
220705,
224310,
},
["Artiglio di N'zoth"] = {
220706,
},
["Codice Cifrato dell'Osso Rotto"] = {
220708,
},
["Tomo dei Veleni Ultraterreni"] = {
220709,
},
["Codice Perduto degli Amani"] = {
220710,
},
["Mazza da Guerra di Shirvallah"] = {
220712,
},
["Spira della Regina Annegata"] = {
220715,
},
["Rito dell'Esecutore"] = {
220718,
},
["Volto del Primo Risvegliatore"] = {
220724,
},
["(Replace Name)"] = {
220726,
},
["Gioielli Ardenti di Sargeras"] = {
220729,
},
["Strom'kar, la Spezzalame"] = {
220731,
},
["Ammazzadraghi"] = {
220732,
228132,
},
["Sangue Ardente del Devastamondi"] = {
220734,
},
["Pergamena del Teletrasporto: Corvolesto"] = {
220746,
},
["Cassa Sospetta"] = {
220856,
},
["Flag Rogue Vault Looted Quest"] = {
220965,
221763,
221765,
},
["Evocazione: Timolain"] = {
221259,
},
["Paio di Occhialetti"] = {
221346,
},
["Sottoluce"] = {
221477,
},
["Urlo dei Morti - Creazione Truppa Casuale"] = {
221518,
},
["Birra del Palmo Rapido"] = {
221526,
},
["Birra del Pungitore Volante"] = {
221543,
},
["Birra del Cuoreduro"] = {
221544,
},
["Birra Ribollipancia"] = {
221545,
},
["Birra Riempipolmoni"] = {
221547,
},
["Birra del Calcamari"] = {
221548,
},
["Birra di Piede Morbido"] = {
221549,
},
["Birra del Capitombolo"] = {
221550,
},
["Birra del Talismano"] = {
221558,
},
["Venti di Smeraldo"] = {
221585,
},
["Fanatico dell'Orda"] = {
221683,
},
["Entusiasta dell'Alleanza"] = {
221684,
},
["Unguento Argentato"] = {
221690,
},
["Furia del Dio Selvatico"] = {
221695,
},
["Tagliacarne"] = {
221767,
},
["Scrivere una Leggenda"] = {
221777,
},
["Istinto Assetato di Sangue"] = {
221786,
},
["Sciame di Piaga"] = {
221811,
},
["Consegna"] = {
311517,
},
["Ciclone del Tormento"] = {
221845,
},
["Fuoco Fatuo Purificatore"] = {
221992,
},
["Trasmutante"] = {
221906,
},
["Dragoserpe Randagio"] = {
221907,
},
["Miciogufo Guardingo"] = {
221908,
},
["7.0 Follower Equipment - All - Green - Order Hall Resources"] = {
221914,
},
["7.0 Follower Equipment - All - Blue - Order Hall Resources"] = {
221915,
},
["7.0 Follower Equipment - All - Purple - Order Hall Resources"] = {
221916,
},
["7.0 Follower Equipment - All - Green - World Quest Gold"] = {
221917,
},
["7.0 Follower Equipment - All - Blue - World Quest Gold"] = {
221918,
},
["7.0 Follower Equipment - All - Purple - World Quest Gold"] = {
221919,
},
["7.0 Follower Equipment - All - Green - Mission Duration"] = {
221920,
},
["7.0 Follower Equipment - All - Blue - Mission Duration"] = {
221921,
},
["7.0 Follower Equipment - All - Purple - Mission Duration"] = {
221922,
},
["7.0 Follower Equipment - All - Green - Success Chance"] = {
221923,
},
["7.0 Follower Equipment - All - Blue - Success Chance"] = {
221924,
},
["7.0 Follower Equipment - All - Purple - Success Chance"] = {
221925,
},
["7.0 Follower Equipment - All - Legendary - Order Hall Resources World Quest Gold"] = {
221926,
},
["7.0 Follower Equipment - All - Legendary - Order Hall Resources Mission Duration"] = {
221927,
},
["7.0 Follower Equipment - All - Legendary - Order Hall Resources Success Chance"] = {
221928,
},
["7.0 Follower Equipment - All - Legendary - World Quest Gold Order Hall Resources"] = {
221929,
},
["7.0 Follower Equipment - All - Legendary - World Quest Gold Mission Duration"] = {
221930,
},
["7.0 Follower Equipment - All - Legendary - World Quest Gold Success Chance"] = {
221931,
},
["7.0 Follower Equipment - All - Legendary - Mission Duration Order Hall Resources"] = {
221932,
},
["7.0 Follower Equipment - All - Legendary - Mission Duration World Quest Gold"] = {
221933,
},
["7.0 Follower Equipment - All - Legendary - Mission Duration Success Chance"] = {
221934,
},
["7.0 Follower Equipment - All - Legendary - Success Chance Order Hall Resources"] = {
221935,
},
["7.0 Follower Equipment - All - Legendary - Success Chance World Quest Gold"] = {
221936,
},
["7.0 Follower Equipment - All - Legendary - Success Chance Mission Duration"] = {
221937,
},
["7.0 Follower Equipment - Rogue - Green - Troop Affinity A"] = {
221938,
},
["7.0 Follower Equipment - Rogue - Purple - Troop Affinity A"] = {
221939,
},
["7.0 Follower Equipment - Rogue - Blue - Troop Affinity B"] = {
221940,
},
["7.0 Follower Equipment - Rogue - Purple - Troop Affinity B"] = {
221941,
},
["7.0 Follower Equipment - Demon Hunter - Green - Troop Affinity A"] = {
221942,
},
["7.0 Follower Equipment - Demon Hunter - Purple - Troop Affinity A"] = {
221943,
},
["7.0 Follower Equipment - Demon Hunter - Blue - Troop Affinity B"] = {
221944,
},
["7.0 Follower Equipment - Demon Hunter - Purple - Troop Affinity B"] = {
221945,
},
["7.0 Follower Equipment - Shaman - Green - Troop Affinity A"] = {
221946,
},
["7.0 Follower Equipment - Shaman - Purple - Troop Affinity A"] = {
221947,
},
["7.0 Follower Equipment - Shaman - Blue - Troop Affinity B"] = {
221948,
},
["7.0 Follower Equipment - Shaman - Purple - Troop Affinity B"] = {
221949,
},
["7.0 Follower Equipment - Mage - Green - Troop Affinity A"] = {
221950,
},
["7.0 Follower Equipment - Mage - Purple - Troop Affinity A"] = {
221951,
},
["7.0 Follower Equipment - Mage - Blue - Troop Affinity B"] = {
221952,
},
["7.0 Follower Equipment - Mage - Purple - Troop Affinity B"] = {
221953,
},
["7.0 Follower Equipment - Hunter - Green - Troop Affinity A"] = {
221954,
},
["7.0 Follower Equipment - Hunter - Purple - Troop Affinity A"] = {
221955,
},
["7.0 Follower Equipment - Hunter - Blue - Troop Affinity B"] = {
221956,
},
["7.0 Follower Equipment - Hunter - Purple - Troop Affinity B"] = {
221957,
},
["7.0 Follower Equipment - Warrior - Green - Troop Affinity A"] = {
221958,
},
["7.0 Follower Equipment - Warrior - Purple - Troop Affinity A"] = {
221959,
},
["7.0 Follower Equipment - Warrior - Blue - Troop Affinity B"] = {
221960,
},
["7.0 Follower Equipment - Warrior - Purple - Troop Affinity B"] = {
221961,
},
["7.0 Follower Equipment - Warlock - Green - Troop Affinity A"] = {
221962,
},
["7.0 Follower Equipment - Warlock - Purple - Troop Affinity A"] = {
221963,
},
["7.0 Follower Equipment - Warlock - Blue - Troop Affinity B"] = {
221964,
},
["7.0 Follower Equipment - Warlock - Purple - Troop Affinity B"] = {
221965,
},
["7.0 Follower Equipment - Monk - Green - Troop Affinity A"] = {
221966,
},
["7.0 Follower Equipment - Monk - Purple - Troop Affinity A"] = {
221968,
},
["7.0 Follower Equipment - Monk - Blue - Troop Affinity B"] = {
221969,
},
["7.0 Follower Equipment - Monk - Purple - Troop Affinity B"] = {
221970,
},
["7.0 Follower Equipment - Druid - Green - Troop Affinity A"] = {
221971,
},
["7.0 Follower Equipment - Druid - Purple - Troop Affinity A"] = {
221972,
},
["7.0 Follower Equipment - Druid - Blue - Troop Affinity B"] = {
221973,
},
["7.0 Follower Equipment - Druid - Purple - Troop Affinity B"] = {
221974,
},
["7.0 Follower Equipment - Paladin - Green - Troop Affinity A"] = {
221975,
},
["7.0 Follower Equipment - Paladin - Purple - Troop Affinity A"] = {
221976,
},
["7.0 Follower Equipment - Paladin - Blue - Troop Affinity B"] = {
221977,
},
["7.0 Follower Equipment - Paladin - Purple - Troop Affinity B"] = {
221978,
},
["7.0 Follower Equipment - Priest - Green - Troop Affinity A"] = {
221979,
},
["7.0 Follower Equipment - Priest - Purple - Troop Affinity A"] = {
221981,
},
["7.0 Follower Equipment - Priest - Blue - Troop Affinity B"] = {
221982,
},
["7.0 Follower Equipment - Priest - Purple - Troop Affinity B"] = {
221983,
},
["7.0 Follower Equipment - Death Knight - Green - Troop Affinity A"] = {
221984,
},
["7.0 Follower Equipment - Death Knight - Purple - Troop Affinity A"] = {
221985,
},
["7.0 Follower Equipment - Death Knight - Blue - Troop Affinity B"] = {
221986,
},
["7.0 Follower Equipment - Death Knight - Purple - Troop Affinity B"] = {
221987,
},
["Grugno"] = {
280333,
},
["Intrepido"] = {
222040,
},
["Appendici Orrorifiche"] = {
222167,
},
["Icore Instabile"] = {
222187,
},
["Corsiero Prestigioso Bronzeo"] = {
222202,
},
["Giocare coi Fiammiferi"] = {
222206,
},
["Corsiero Prestigioso Reale"] = {
222236,
},
["Corsiero Prestigioso di Foresta"] = {
222237,
},
["Corsiero Prestigioso d'Avorio"] = {
222238,
},
["Corsiero Prestigioso Azzurro"] = {
222240,
},
["Corsiero Prestigioso della Mezzanotte"] = {
222241,
},
["Risolutezza Tetra"] = {
222267,
},
["Rettitudine di Albaluce"] = {
222268,
},
["Guida del Maelstrom"] = {
222269,
},
["Passo Silvano"] = {
222270,
},
["Spirito di Vendetta"] = {
222271,
},
["Presenza Tranquilla"] = {
222272,
},
["Vantaggio Sottile"] = {
222273,
},
["Contorcimento Totale"] = {
222274,
},
["Stregoneria Irriguardosa"] = {
222276,
},
["Cristallo di Mana Antico"] = {
222333,
},
["Frammenti di Mana Antico"] = {
222334,
},
["Gemma di Mana Antico"] = {
222335,
222336,
233126,
},
["Cassa di Vestiti: Completi della Festa Usa e Getta"] = {
222367,
},
["Leggenda Non Scritta"] = {
222408,
},
["Riflesso Ombroso"] = {
222478,
},
["Alleati della Natura"] = {
222512,
},
["7.0 - Class Hall - Monk - Troop Unlock - Ox Initiate - Destroy Item Creator"] = {
222539,
},
["7.0 - Class Hall - Rogue - Troop Unlock - Lonika Stillblade - Destroy Item Creator"] = {
222551,
},
["7.0 - Class Hall - Demon Hunter - Tech Tree Unlock - Destroy Item Creator"] = {
222553,
},
["7.0 - Class Hall - Shaman - Troop Unlock - Elementals - Destroy Item Creator"] = {
222555,
},
["7.0 - Class Hall - Shaman - Tech Tree Unlock - Destroy Item Creator"] = {
222556,
227784,
},
["7.0 - Class Hall - Mage - Troop Unlock - Archmage Omniara - Destroy Item Creator"] = {
222557,
},
["7.0 - Class Hall - Mage - Tech Tree Unlock - Destroy Item Creator"] = {
222558,
},
["7.0 - Class Hall - Hunter - Troop Unlock - Troop A - Destroy Item Creator"] = {
222559,
},
["7.0 - Class Hall - Warrior - Troop Unlock - Troop A - Destroy Item Creator"] = {
222560,
},
["7.0 - Class Hall - Warrior - Tech Tree Unlock - Destroy Item Creator"] = {
222561,
},
["7.0 - Class Hall - Druid - Troop Unlock - Troop A - Destroy Item Creator"] = {
222562,
},
["7.0 - Class Hall - Druid - Tech Tree Unlock - Destroy Item Creator"] = {
222563,
},
["7.0 - Class Hall - Paladin - Troop Unlock - Troop A - Destroy Item Creator"] = {
222564,
},
["7.0 - Class Hall - Paladin - Tech Tree Unlock - Destroy Item Creator"] = {
222565,
},
["7.0 - Class Hall - Priest - Troop Unlock - Troop A - Destroy Item Creator"] = {
222566,
},
["7.0 - Class Hall - Priest - Tech Tree Unlock - Destroy Item Creator"] = {
222567,
},
["7.0 - Class Hall - Death Knight - Troop Unlock - Troop A - Destroy Item Creator"] = {
222568,
},
["7.0 - Class Hall - Death Knight - Tech Tree Unlock - Destroy Item Creator"] = {
222569,
},
["Benedizione dell'Ordine"] = {
222578,
},
["Corno dei Vrykul Forgiatuono"] = {
222630,
},
["Thal'kiel Main Area Talk Buff"] = {
222649,
},
["Pietra del Ritorno di Dalaran"] = {
222695,
450410,
1245828,
},
["Sogni Avvelenati"] = {
222705,
},
["All'Inseguimento"] = {
222898,
},
["Dono del Recuperatore"] = {
222851,
},
["Dono del Cercamana"] = {
222852,
},
["Dono del Cacciatore del Sangue"] = {
222853,
},
["Specchio di Narcissa"] = {
222907,
},
["Danza della Morte"] = {
274441,
},
["100 Mana Antico"] = {
222942,
},
["300 Mana Antico"] = {
222945,
},
["150 Mana Antico"] = {
222947,
},
["200 Mana Antico"] = {
222950,
},
["Segnalatore Telemantico Avanzato"] = {
222978,
},
["Abitante delle Profondità"] = {
223018,
},
["Tentacolo Famelico"] = {
223027,
},
["Resti Arcani di Falanaar"] = {
223041,
241232,
},
["Cucciolo dei Fiumi"] = {
223110,
},
["Ninnolo Prismatico"] = {
223143,
},
["7.0 - Class Hall - Warrior - Loyalty of the Valarjar Troop Grant"] = {
223224,
},
["Daga da Granchio"] = {
223303,
},
["Cucciolo di Pipistrello Ardente"] = {
223339,
},
["Cavallo da Guerra di Gilneas Malvagio"] = {
223341,
},
["Treruote da Guerra Malvagia"] = {
223354,
},
["Corgnelius"] = {
223359,
},
["Calcaguerra Malvagio"] = {
223363,
},
["Lagan"] = {
223409,
},
["Ritorno al Segnalatore Telemantico Mobile"] = {
223444,
},
["Maschere Festive Fatte in Casa"] = {
223446,
},
["Totem della Bonaccia"] = {
223493,
},
["Imbracatura da Guerra dei Corno Celeste"] = {
223497,
},
["Imbracatura da Guerra dei Totem Sanguinario"] = {
223499,
},
["Imbracatura da Guerra di Alto Monte"] = {
223500,
},
["Idolo di Alzabrul"] = {
223594,
},
["Lancio Arcafiamma"] = {
223549,
},
["Bacche dello Spirito"] = {
223573,
},
["Elekk da Guerra Malvagio"] = {
223578,
},
["Solarancia"] = {
223595,
},
["Bacche Oniriche"] = {
223602,
},
["Vilspargitore Tascabile"] = {
223639,
},
["Occhiali da Spia Stilosi"] = {
223665,
},
["Gambo Ritorto"] = {
223667,
},
["Bocciolo Perfetto del Bosco dei Sogni"] = {
223676,
},
["75 Mana Antico"] = {
223677,
},
["Polline di Bocciolo di Sole"] = {
223722,
},
["Ramo di Antico"] = {
223733,
},
["Aumento Danni"] = {
223740,
},
["Emblema dell'Eroismo"] = {
223753,
223756,
},
["Emblema della Carneficina"] = {
223754,
223757,
},
["Emblema della Devastazione"] = {
223755,
223758,
},
["Varchi Dimensionali Avanzati"] = {
223805,
},
["Estrattore di Legna Meccanizzato"] = {
223814,
},
["Sassolino"] = {
223839,
},
["Richiamo degli Assassini"] = {
223874,
},
["Rituale della Rovina"] = {
364433,
},
["Canti dell'Orda"] = {
223937,
223940,
},
["Canti dell'Alleanza"] = {
223938,
223941,
},
["7.0 Follower Equipment - All - Blue - Short Duration"] = {
223959,
},
["7.0 Follower Equipment - All - Green - Short Duration"] = {
223960,
},
["7.0 Follower Equipment - All - Purple - Short Duration"] = {
223961,
},
["7.0 Follower Equipment - All - Green - Long Duration"] = {
223978,
},
["7.0 Follower Equipment - All - Blue - Long Duration"] = {
223979,
},
["7.0 Follower Equipment - All - Purple - Long Duration"] = {
223980,
},
["Potenziamento Profanato"] = {
224001,
284307,
},
["7.0 - Class Hall - Hunter - Tech Tree Unlock - Destroy Item Creator"] = {
224034,
},
["7.0 - Class Hall - Warlock - Tech Tree Unlock - Destroy Item Creator"] = {
224038,
},
["Impeto del Gigantosauro"] = {
224059,
},
["Luce di Candela"] = {
441994,
},
["Morso del Gigantosauro"] = {
224073,
},
["Guinzaglio Folgorante per Gigantosauro"] = {
224076,
},
["Marchio della Cerbiatta"] = {
224123,
},
["Muscoli di Ettin"] = {
224164,
},
["Infusione del Mastro Cacciatore"] = {
224169,
},
["Medusa"] = {
1272858,
},
["Frantumazione di Faglia"] = {
224199,
},
["Owen Test"] = {
224300,
},
["Push Item - Pestilential Hide of Nythendra"] = {
224308,
},
["Totem Incompiuto"] = {
224309,
},
["Scheggia d'Anima"] = {
334432,
},
["Urna Funeraria Incantata"] = {
224379,
},
["Appunti sulla Ricerca di Kyrtos"] = {
224380,
},
["Cristallo della Linea di Faglia Instabile"] = {
224381,
},
["Pietra Infinita"] = {
224382,
},
["Elekk di Pezza Souvenir"] = {
224397,
},
["Raptor di Pezza Souvenir"] = {
224401,
},
["Scriba di Corte"] = {
224403,
},
["Pasto del Gigantosauro"] = {
224412,
},
["Birra d'Annata della Pietrafuoco"] = {
224489,
},
["1 Mana Antico"] = {
224531,
224533,
},
["3 Mana Antico"] = {
224534,
},
["5 Mana Antico"] = {
224535,
},
["Pianta Sferzante dell'Incubo"] = {
224536,
},
["Creazione Armamenti"] = {
224540,
},
["Fame di Zevrim"] = {
224550,
},
["Fontana di Lava"] = {
224702,
},
["Analisi"] = {
370874,
},
["Mare"] = {
224753,
},
["+15 Competenza in Pesca"] = {
224781,
},
["Treant dell'Incubo"] = {
224786,
},
["Libram della Verità"] = {
224791,
},
["Cinturone di Protoscaglie Originale"] = {
224837,
},
["Credit - Essence of the Executioner"] = {
224875,
},
["Eco di Falanaar"] = {
224989,
},
["Proiezione Fal'dorei Futuro"] = {
224992,
},
["Potenziamento di Iridi"] = {
224999,
},
["Lancio Ragno"] = {
225000,
},
["Ragni!"] = {
329177,
},
["Vedere Ciò che si Vuole"] = {
225021,
},
["Folgorazione Insetti"] = {
225022,
},
["Carapace Vivente"] = {
225033,
},
["Aegisjalmur, Antibracci dell'Ammirazione"] = {
225036,
},
["Onda d'Urto Cristallina"] = {
225123,
},
["Torta Deliziosa!"] = {
225126,
},
["Spazzata Arcana"] = {
225127,
},
["Tranquillità del Pozzo Oscuro"] = {
225128,
229670,
},
["Triumvirato"] = {
225129,
},
["Costellazioni"] = {
225136,
},
["Varco Stellare"] = {
225137,
},
["Prescienza"] = {
225139,
},
["Costrutto Infernale"] = {
225140,
},
["Rabbia Vilfrenetica"] = {
225141,
},
["Patto Nefasto"] = {
225142,
},
["Vedere Ciò che Non si Vuole"] = {
225151,
},
["Trappola di Frizzo"] = {
225155,
281262,
},
["Imp-patto"] = {
225167,
},
["Lapide del Ghoul"] = {
225173,
},
["Segnalatore dei Linguamorta"] = {
225179,
},
["Pelledura Incantata"] = {
225181,
},
["Ordini degli Arcieri"] = {
225182,
},
["Promessa dell'Iniziato dello Yak"] = {
225185,
},
["Giuramento dello Scudiero"] = {
225186,
},
["Voti dell'Accolito"] = {
225187,
},
["Manifesto dei Banditi Ricercati"] = {
225188,
},
["Marchio Terrestre"] = {
225189,
},
["Vera dell'Aspirante Runica"] = {
225190,
},
["Benax"] = {
225200,
},
["Fusione Cibo"] = {
225405,
225406,
},
["Portale Cittadino: Shala'nir"] = {
225428,
},
["Portale Cittadino: Sashj'tar"] = {
225434,
},
["Portale Cittadino: Kal'delar"] = {
225435,
},
["Portale Cittadino: Faronaar"] = {
225436,
},
["Portale Cittadino: Lian'tril"] = {
225440,
},
["Estrazione Sangue di Sargeras"] = {
225443,
},
["Carica Bomba Magica"] = {
225513,
},
["Glifo - Cerbiatto"] = {
225531,
},
["Glifo - Bocciolo Autunnale"] = {
225534,
},
["Distintivo d'Onore"] = {
225567,
},
["Thal'kiel's Chatter - Skull Summon"] = {
225633,
225634,
225636,
225639,
225640,
225641,
},
["Stramby"] = {
225663,
1294165,
},
["Qualità Migliorata"] = {
225669,
},
["Promesse di N'ero"] = {
225683,
},
["Murloc di Pezza Souvenir"] = {
225688,
},
["Birba"] = {
225761,
},
["Ippogrifo Fagliapiuma"] = {
225765,
},
["Mojo Super Denso"] = {
225798,
},
["Creazione Ricettacolo di Mana"] = {
225819,
},
["Creazione Doccia Arcana"] = {
225821,
},
["Scintillante"] = {
245987,
},
["Piazzamento Globo di Luce"] = {
225824,
},
["Apertura Scatola di Polvere"] = {
225828,
},
["Fuoco Fatuo di Miranotte"] = {
225832,
},
["Sogno a Occhi Aperti"] = {
278513,
},
["Prospezione di Massa della Fagliaroccia"] = {
225902,
},
["Prospezione di Massa della Vilardesia"] = {
225904,
},
["Messaggio Infuriato"] = {
226040,
},
["Simmetria delle Shivarra"] = {
226045,
},
["Messaggio Felice"] = {
226047,
},
["Messaggio Pensieroso"] = {
226048,
},
["Fiala di Viscidume Verde"] = {
226175,
},
["Codice della Mente Tranquilla"] = {
226241,
226248,
227239,
227240,
},
["Rimuovicaos Massiccio"] = {
226267,
},
["Appunti sulla Ricerca Perduta"] = {
226297,
},
["Modulo Potenziato"] = {
226310,
},
["Fiamma dell'Anima della Fortificazione"] = {
226322,
},
["Fiamma dell'Anima dell'Alacrità"] = {
226325,
},
["Fiamma dell'Anima della Consapevolezza"] = {
226326,
},
["Fiamma dell'Anima del Rinvigorimento"] = {
226327,
},
["Fiamma dell'Anima del Castigo"] = {
226329,
},
["Globo della Saggezza Incredibile"] = {
226682,
},
["Cerbiatto Salvato"] = {
226813,
},
["Lanciatore del Detonatore Magnetizzato"] = {
226841,
},
["Tomo del Vuoto Mentale"] = {
227561,
},
["Scintilla di Faglia"] = {
231941,
},
["Neutralizzazione Energie Anomale"] = {
227039,
},
["Tomo della Mente Tranquilla"] = {
227043,
},
["Fosky Legionario"] = {
227051,
},
["Fosky Cavalier Capitano"] = {
227052,
},
["Bomba Magica Caricata"] = {
227092,
},
["Zannagelida"] = {
227093,
},
["Fischietto del Maestro di Volo"] = {
248906,
253937,
},
["Mano d'Apertura"] = {
227388,
233428,
},
["Nuova Crescita"] = {
227409,
},
["Pozione d'Amore N° 13"] = {
227412,
},
["Sferzata di Fuoco"] = {
231952,
},
["Codice del Vuoto Mentale"] = {
227562,
227564,
},
["Pietra Divinatoria di Mana"] = {
227723,
},
["Antica Formazione di Mana Scintillante"] = {
227729,
},
["Rituale del Tuono"] = {
230222,
},
["Ventaglio a Sei Piume"] = {
227868,
},
["Corno di Gjallar"] = {
227953,
},
["Tartaruga da Guerra Arcadica"] = {
227956,
},
["Fiammella Ignea"] = {
227964,
},
["Drago della Tempesta del Gladiatore Astioso"] = {
227986,
},
["Drago della Tempesta del Gladiatore Temerario"] = {
227988,
},
["Drago della Tempesta del Gladiatore Maligno"] = {
227989,
},
["Drago della Tempesta del Gladiatore Feroce"] = {
227991,
},
["Drago della Tempesta del Gladiatore Violento"] = {
227994,
},
["Drago della Tempesta del Gladiatore Dominante"] = {
227995,
},
["Dono del Vagafatuo"] = {
228139,
},
["Osservazione del Cosmo"] = {
228140,
},
["Incensiere Gigante di Marfisi"] = {
228141,
},
["Tavoletta Arcana di Falanaar"] = {
228211,
241228,
},
["Risoluzione Enigma"] = {
228214,
},
["Uovo Personale"] = {
228290,
},
["Scudo di Krota"] = {
228323,
},
["Glifo - Tuono Improvviso"] = {
228381,
},
["Tuono Improvviso"] = {
228379,
},
["Marchio della Pelle Pesante"] = {
228402,
228403,
228404,
},
["Marchio dell'Antica Sacerdotessa"] = {
228408,
228409,
228410,
},
["Marchio del Soldato Addestrato"] = {
228405,
228406,
228407,
},
["Accesso alle Rovine di Falanaar"] = {
228411,
},
["Energia Stabilizzata"] = {
228450,
},
["Assaggio di Mana"] = {
228461,
},
["Anello con Sigillo di Melandrus"] = {
228462,
},
["Brysngamen, Torcia di Helheim"] = {
228463,
},
["Schegge di Potere"] = {
228467,
228468,
},
["Cuore Demoniaco Infuocato"] = {
228483,
},
["Cuore Demoniaco Oscuro"] = {
228484,
},
["Cuore Demoniaco Coercitivo"] = {
228485,
},
["Cuore Demoniaco Sussurrante"] = {
228486,
},
["Cuore Demoniaco Immenso"] = {
228487,
},
["Visualizzazione Sigillo"] = {
228886,
},
["Razza Acquascura"] = {
228919,
},
["Aargoss Talking Head"] = {
229016,
},
["Borsa di Fildiseta Infusa"] = {
229041,
229043,
229045,
},
["Magmalingua"] = {
229090,
},
["Neboldo Randagio"] = {
229091,
},
["Brulicatore Nerubiano"] = {
229092,
},
["Furioso di Magma"] = {
229093,
},
["Proto-Draghetto Ferroso"] = {
229094,
},
["Servitore Runaforgiato"] = {
229095,
},
["Cucciolo del Santuario"] = {
229096,
},
["Furioso dell'Inverno"] = {
229097,
},
["Schioccafrusta"] = {
229098,
},
["Ultracarro G0-R41-0N"] = {
229099,
},
["Tentacolo Inquietante"] = {
229100,
},
["Scheggia Ossea"] = {
229101,
},
["Fiato Putrido"] = {
229103,
},
["Draghetto dall'Anima Infranta"] = {
229104,
},
["Ghoul Sgobbone"] = {
229105,
},
["Anima Malvagia"] = {
229106,
},
["Cosmoniglio"] = {
229110,
},
["Mezzogiorno di Fuoco"] = {
278505,
},
["Posizionamento Difesa"] = {
229170,
},
["Runa Vantus - Odyn"] = {
229174,
229177,
229180,
229183,
},
["Runa Vantus - Guarm"] = {
229175,
229178,
229181,
229184,
},
["Runa Vantus - Helya"] = {
229176,
229179,
229182,
229185,
},
["Pozione del Potere Prolungato"] = {
229206,
229217,
229218,
229220,
},
["Lancio Globo Telemantico"] = {
229213,
230839,
231094,
},
["Grant Order Resources (200)"] = {
229238,
},
["Camuffamento da Drachilingua"] = {
229332,
231046,
},
["7.1 - Class Hall - Build Troop - Moroes - Random Dinner Guest"] = {
229338,
},
["Ban-Lu, Famiglio del Gran Maestro"] = {
229385,
},
["Falcolupo Leale del Mastro Cacciatore"] = {
229386,
},
["Dominatore Stirpevile del Signore della Morte"] = {
229387,
},
["Draco da Guerra Sanguinario del Signore della Battaglia"] = {
229388,
},
["Armamento Cittadino"] = {
233234,
},
["Falcolupo Feroce del Mastro Cacciatore"] = {
229438,
},
["Falcolupo Atroce del Mastro Cacciatore"] = {
229439,
},
["Orso da Guerra Malvagio"] = {
229486,
229487,
},
["Mezzanotte"] = {
229499,
},
["Leone da Guerra Malvagio"] = {
229512,
},
["Extend Hatchling Duration"] = {
229709,
},
["Nullificazione Arcana"] = {
229751,
},
["Attivazione Aracnodrone"] = {
229833,
},
["Sporco d'Olio"] = {
229868,
},
["Fluido del Servitore"] = {
229836,
},
["Grossi Raggi Rossi"] = {
229837,
},
["Set: Armatura dei Defias Annerita"] = {
229863,
},
["Carta Rissa: Guardiano del Dolore"] = {
229936,
},
["Carta Rissa: Impeto di Pinguini"] = {
229955,
},
["Carta Rissa: Battaglia della Birra"] = {
229956,
},
["Carta Rissa: Senya"] = {
229957,
},
["Carta Rissa: Rissa 05"] = {
229959,
},
["Carta Rissa: Rissa 06"] = {
229960,
},
["Carta Rissa: Rissa 07"] = {
229962,
},
["Carta Rissa: Rissa 08"] = {
229963,
},
["Corno di Helya"] = {
229991,
},
["Garrota Crudele"] = {
230011,
},
["Pozione del Potere Prolungato del Combattente"] = {
230039,
},
["Frittata Speziata di Falcosauro"] = {
230046,
},
["Luffa Piumata"] = {
230047,
},
["Strofinamento Luffa"] = {
230048,
},
["Frenesia del Falcosauro"] = {
230400,
},
["Campanella della Cena"] = {
230101,
239990,
},
["Famiglio del Guardiano"] = {
230121,
},
["Inizializzazione Prova"] = {
230193,
230492,
},
["Creazione Rubino di Roccianera"] = {
230264,
},
["Pelle di Lava"] = {
230286,
},
["Sfarzo di Braci Fiammeggianti"] = {
230295,
},
["Artiglio d'Avorio"] = {
230357,
},
["Marchio della Preda"] = {
230381,
},
["Costruzione Nido"] = {
230387,
},
["Foglia Rigurgitata"] = {
230396,
},
["Piuma d'Avorio"] = {
230398,
},
["Zampalesta d'Avorio"] = {
230401,
},
["Scudiero Disciplinato"] = {
230443,
},
["Peone Disciplinato"] = {
230444,
},
["Scomposizione Puntascura"] = {
230467,
},
["Basilisco Massiccio dei Combattenti"] = {
230844,
},
["Tamburi della Montagna"] = {
230935,
230936,
230954,
230955,
},
["Manafiera dell'Arcanista"] = {
230987,
},
["Scorpione da Guerra Malvagio"] = {
230988,
},
["Occhiali da Vista di Faglia"] = {
230998,
},
["Sacca Strappata di Provviste delle Mascotte"] = {
231015,
},
["Condor Albino"] = {
231017,
},
["Fiore Viola"] = {
231129,
},
["Borsettina"] = {
231142,
},
["Cucchiaio Sporco"] = {
231143,
},
["Denti Finti"] = {
231144,
},
["Comando Avvizziti"] = {
231207,
},
["Cucciolo di Drago Fatato Solare"] = {
231215,
},
["Evocazione: Cubo della Memoria"] = {
231375,
},
["Piccolo Talismano della Vita"] = {
231415,
1239923,
},
["Piccolo Talismano dell'Inerzia"] = {
231422,
1239918,
},
["Talismano della Forza"] = {
231423,
1239916,
},
["Talismano della Destrezza"] = {
231424,
1239914,
},
["Dragone delle Braci Infuocato"] = {
231428,
},
["Presagio Assassino di Lamaombra"] = {
231434,
},
["Gran Destriero Dorato del Gran Signore"] = {
231435,
},
["Forma di Gufo Alalunare dell'Arcidruido"] = {
231437,
},
["Tempesta Furente del Chiaroveggente"] = {
231442,
},
["Class Hall - Brawlers - Fight 01 - Overmax Reward Credit"] = {
231494,
},
["Gran Talismano del Serpente"] = {
231502,
1239911,
},
["Gran Talismano dell'Animoso"] = {
231503,
1239905,
},
["Portale Cittadino"] = {
231504,
231505,
350944,
471236,
1277185,
},
["Talismano del Veleno"] = {
231510,
},
["Presagio Letale di Lamaombra"] = {
231523,
},
["Presagio Rovinoso di Lamaombra"] = {
231524,
},
["Presagio Cremisi di Lamaombra"] = {
231525,
},
["Gran Destriero Vendicativo del Gran Signore"] = {
231587,
},
["Gran Destriero Vigile del Gran Signore"] = {
231588,
},
["Gran Destriero Valoroso del Gran Signore"] = {
231589,
},
["Bonus Armatura da Torso"] = {
231626,
},
["Corno dei Dragoni del Gelo"] = {
363344,
},
["Set: Paramenti del Defunto Prescelto"] = {
231638,
231671,
231672,
231673,
},
["Simulazione Vita"] = {
231649,
},
["Set: Abiti del Defunto Prescelto"] = {
231674,
231675,
231676,
231677,
1218722,
1218723,
1218724,
1218725,
},
["Set: Catene del Defunto Prescelto"] = {
231678,
231679,
231680,
231681,
1218726,
1218727,
1218728,
1218729,
},
["Set: Piastre Funerarie del Defunto Prescelto"] = {
231683,
231684,
231685,
231686,
1218730,
1218731,
1218732,
1218733,
},
["Tonico \"Kuratutto\" dei F.lli Corona"] = {
231784,
},
["Scintilla di Mana"] = {
231939,
},
["Condensatore ad Arco Fluttuante"] = {
231943,
},
["Corazza dell'Atteso"] = {
231953,
},
["Guanti dell'Atteso"] = {
231954,
},
["Elmo dell'Atteso"] = {
231955,
},
["Gambiere dell'Atteso"] = {
231956,
},
["Spallacci dell'Atteso"] = {
231957,
},
["Mantello dell'Atteso"] = {
231958,
},
["Class Hall - Brawlers - Fight 02 - Overmax Reward Credit"] = {
231979,
},
["Class Hall - Brawlers - Fight 03 - Overmax Reward Credit"] = {
231991,
},
["Glifo - Destriero Fidato"] = {
232275,
},
["Acciaio Fidato"] = {
231997,
},
["Class Hall - Brawlers - Fight 04 - Overmax Reward Credit"] = {
232002,
},
["Class Hall - Brawlers - Intro - Reward Credit"] = {
232010,
},
["Risolutezza Eroica"] = {
232043,
},
["Consegna Frutto"] = {
232112,
},
["Proiettile d'Energia Strano"] = {
232195,
},
["Seppellimento"] = {
463196,
},
["Chitarra a Dodici Corde"] = {
232592,
},
["Tomo Diabolico Vincolante"] = {
232323,
},
["Fiera delle Fiamme Primordiale"] = {
232405,
},
["Suonare il Mrgrglhjorn"] = {
232454,
},
["Increspatura Temporale"] = {
232491,
},
["Inseguitore dell'Abisso"] = {
232519,
},
["Tartaruga da Guerra Malvagia"] = {
232523,
232525,
},
["Prisma dell'Anima degli Illidari"] = {
232607,
},
["Galleggiante Pepe di Legno"] = {
232613,
},
["Roditore di Dimensioni Normali"] = {
232648,
},
["Cracker"] = {
232867,
},
["Mignolo Alzato"] = {
233027,
},
["Contenimento Cadavere"] = {
233029,
},
["Saluto del Campione"] = {
233069,
},
["Promemoria Incerto"] = {
234814,
},
["Carpa Koi di Falia"] = {
233232,
},
["Glifo - Bocciolo Crepuscolare"] = {
233278,
},
["Bocciolo Crepuscolare"] = {
233277,
},
["Provviste delle Mascotte Roride"] = {
233325,
},
["Spora Sempreverde"] = {
233331,
},
["Mocassino di Caverna"] = {
233333,
},
["Zannavenefica Giovane"] = {
233335,
},
["Tappeto Volante di Faglia"] = {
233364,
},
["Applicazione Antidoto"] = {
233438,
},
["Mists Timewalking Marker"] = {
233495,
},
["Set: Maglia Inanellata del Gladiatore Truce"] = {
233578,
},
["Set: Pelle di Drago del Gladiatore Truce"] = {
233580,
},
["Set: Piastre Oscure del Gladiatore Truce"] = {
233588,
},
["Parte Anteriore del Costume da Drago Rosso"] = {
233594,
},
["Corpo del Costume da Drago Rosso"] = {
233598,
},
["Parte Posteriore del Costume da Drago Rosso"] = {
233599,
},
["Set: Viltela del Gladiatore Truce"] = {
233602,
},
["Set: Cuoioferro del Gladiatore Truce"] = {
233603,
},
["Set: Cuoio del Gladiatore Truce"] = {
233604,
},
["Set: Piastre del Gladiatore Truce"] = {
233605,
},
["Set: Maglia Rinforzata del Gladiatore Truce"] = {
233606,
},
["Set: Raso del Gladiatore Truce"] = {
233607,
},
["Set: Scaglie del Gladiatore Truce"] = {
233608,
},
["Set: Seta del Gladiatore Truce"] = {
233609,
},
["Set: Maglia Inanellata del Gladiatore Temibile"] = {
233610,
233611,
},
["Set: Pelle di Drago del Gladiatore Temibile"] = {
233612,
233651,
},
["Set: Piastre Oscure del Gladiatore Temibile"] = {
233613,
233653,
},
["Set: Viltela del Gladiatore Temibile"] = {
233615,
233654,
},
["Set: Cuoioferro del Gladiatore Temibile"] = {
233617,
233655,
},
["Set: Cuoio del Gladiatore Temibile"] = {
233618,
233656,
},
["Set: Piastre del Gladiatore Temibile"] = {
233624,
233657,
},
["Set: Maglia Rinforzata del Gladiatore Temibile"] = {
233625,
233658,
},
["Set: Raso del Gladiatore Temibile"] = {
233628,
233659,
},
["Set: Scaglie del Gladiatore Temibile"] = {
233630,
233660,
},
["Set: Seta del Gladiatore Temibile"] = {
233632,
233662,
},
["M0R-D1K-K10"] = {
233647,
},
["Naxxy"] = {
233649,
},
["Pietrolino"] = {
233650,
},
["Procy"] = {
233805,
},
["Horde War Effort Credit"] = {
233814,
},
["Protocollo di Purificazione"] = {
299316,
299317,
299318,
299320,
},
["Zampa di Lepre Portafortuna"] = {
233893,
},
["Kam Xi'raff"] = {
233978,
281457,
},
["Lancio Amuleto Abissale"] = {
234024,
},
["Caos Indomabile"] = {
275144,
},
["Predica Uncinata"] = {
234106,
},
["Vergogna"] = {
234109,
},
["Caldo Torrido"] = {
234110,
},
["Arroganza"] = {
234113,
},
["Tonaca del Cultista del Crepuscolo"] = {
234182,
},
["Copricapo del Cultista del Crepuscolo"] = {
234184,
},
["Coprispalle del Cultista del Crepuscolo"] = {
234185,
},
["Scatto di Zucchero"] = {
306453,
},
["Apertura Gabbia della Legione"] = {
234410,
},
["Encomio dei Klaxxi"] = {
234502,
},
["Encomio degli Shandaren"] = {
234503,
},
["Encomio del Loto Dorato"] = {
234504,
},
["Encomio dei Venerabili Celestiali"] = {
234505,
},
["Encomio della Furia dei Predatori del Sole"] = {
234506,
},
["Encomio della Rivalsa del Kirin Tor"] = {
234507,
},
["Encomio dei Coltivatori"] = {
234509,
},
["Encomio dell'Ordine della Serpe delle Nubi"] = {
234510,
},
["Encomio dell'Offensiva del Dominio"] = {
234511,
},
["Encomio dell'Operazione Baluardo"] = {
234512,
},
["Encomio dell'Avanzata degli Shandaren"] = {
234513,
},
["Encomio dei Lancialenza"] = {
234514,
},
["Encomio dell'Imperatore Shaohao"] = {
234515,
},
["Cucciolo dell'Infinito"] = {
234555,
},
["Spirito del Paradosso"] = {
234556,
},
["Liberazione Cuccioli"] = {
234639,
},
["Carpenteria Navale"] = {
234647,
},
["Risolutezza di Saruan"] = {
234653,
},
["Secondo Fine di Rammal"] = {
234710,
},
["Set: Maglia Inanellata del Gladiatore Orgoglioso"] = {
234729,
234753,
},
["Set: Pelle di Drago del Gladiatore Orgoglioso"] = {
234732,
234754,
},
["Set: Piastre Oscure del Gladiatore Orgoglioso"] = {
234733,
234757,
},
["Set: Viltela del Gladiatore Orgoglioso"] = {
234735,
234759,
},
["Set: Cuoioferro del Gladiatore Orgoglioso"] = {
234738,
234760,
},
["Set: Cuoio del Gladiatore Orgoglioso"] = {
234739,
234766,
},
["Set: Piastre del Gladiatore Orgoglioso"] = {
234748,
234767,
},
["Set: Maglia Rinforzata del Gladiatore Orgoglioso"] = {
234749,
234768,
},
["Set: Raso del Gladiatore Orgoglioso"] = {
234750,
234769,
},
["Set: Scaglie del Gladiatore Orgoglioso"] = {
234751,
234770,
},
["Set: Seta del Gladiatore Orgoglioso"] = {
234752,
234771,
},
["Mojo Preistorico"] = {
234781,
},
["Ultimo Respiro di Maraad"] = {
234848,
340458,
},
["Set: Maglia Inanellata del Gladiatore Tirannico"] = {
234883,
234924,
},
["Set: Pelle di Drago del Gladiatore Tirannico"] = {
234887,
234925,
},
["Set: Piastre Oscure del Gladiatore Tirannico"] = {
234907,
234926,
},
["Set: Viltela del Gladiatore Tirannico"] = {
234909,
234927,
},
["Set: Raso del Gladiatore Tirannico"] = {
234910,
234934,
},
["Set: Cuoioferro del Gladiatore Tirannico"] = {
234911,
234928,
},
["Set: Cuoio del Gladiatore Tirannico"] = {
234912,
234930,
},
["Set: Piastre del Gladiatore Tirannico"] = {
234918,
234932,
},
["Set: Maglia Rinforzata del Gladiatore Tirannico"] = {
234919,
234933,
},
["Set: Scaglie del Gladiatore Tirannico"] = {
234921,
234935,
},
["Set: Seta del Gladiatore Tirannico"] = {
234923,
234936,
},
["Set: Seta del Gladiatore Malevolo"] = {
234940,
},
["Set: Scaglie del Gladiatore Malevolo"] = {
234942,
},
["Set: Piastre del Gladiatore Malevolo"] = {
234943,
},
["Set: Cuoioferro del Gladiatore Malevolo"] = {
234945,
},
["Set: Cuoio del Gladiatore Malevolo"] = {
234948,
},
["Set: Pelle di Drago del Gladiatore Malevolo"] = {
234949,
},
["Set: Raso del Gladiatore Malevolo"] = {
234950,
},
["Set: Viltela del Gladiatore Malevolo"] = {
234951,
},
["Set: Maglia Rinforzata del Gladiatore Malevolo"] = {
234952,
},
["Set: Piastre Oscure del Gladiatore Malevolo"] = {
234953,
},
["Set: Maglia Inanellata del Gladiatore Malevolo"] = {
234954,
},
["Bacchetta della Dissoluzione"] = {
234966,
},
["Prezzo del Progresso"] = {
235011,
},
["Melonconia"] = {
235015,
},
["Foruncolo in Fermentazione"] = {
235017,
},
["Iniziativa del Maestro Assassino"] = {
235022,
},
["Carezza di X'oni"] = {
235039,
},
["Condensatore dell'Imperatore"] = {
235053,
},
["Arsenale: Armi del Gladiatore Malevolo"] = {
235129,
},
["Arsenale: Armi del Gladiatore Tirannico"] = {
235134,
235135,
},
["Arsenale: Armi del Gladiatore Orgoglioso"] = {
235137,
235141,
},
["Arsenale: Armi del Gladiatore Temibile"] = {
235142,
235144,
},
["Odio Rinato di Archimonde"] = {
235169,
},
["Tempo di Ghiaccio"] = {
235227,
},
["Sporeggium"] = {
235258,
},
["Tartufo Pungente"] = {
235260,
1232260,
},
["Rubavita Fungino"] = {
235265,
},
["Cappelbrino"] = {
235269,
},
["Spirale Gravitazionale"] = {
235273,
},
["Sacca di Spore Curative"] = {
235292,
},
["Incudine e Martello"] = {
235300,
},
["Spirito delle Fiamme Oscure"] = {
235524,
337541,
},
["Marcia della Morte"] = {
235556,
},
["Emostasi di Fiorteschio"] = {
235558,
},
["Cavalcatura Bruto"] = {
235570,
},
["Cuore Ghiacciato"] = {
235592,
},
["Nucleo Freddo della Consorte"] = {
235605,
},
["Chiave"] = {
235627,
},
["Stabilizzatore Giroscopico v2"] = {
235691,
},
["Marchio del Padrone"] = {
235695,
235699,
235703,
},
["Marchio del Versatile"] = {
235696,
235700,
235704,
},
["Marchio del Rapido"] = {
235697,
235701,
235705,
},
["Marchio del Letale"] = {
235698,
235702,
235706,
},
["Riparo di Rin"] = {
235719,
281301,
},
["Manto del Comando"] = {
235721,
},
["Dono del Costruttore"] = {
235731,
},
["Tecnoelmo di Stoffa"] = {
235753,
},
["Tecnoelmo di Cuoio"] = {
235754,
},
["Tecnoelmo di Maglia"] = {
235755,
},
["Tecnoelmo Pesante"] = {
235756,
},
["Manichino Pazzo d'Amore"] = {
235759,
},
["Manta del Mana Sporascura"] = {
235764,
},
["Batteria di Razzy Ricaricabile"] = {
235775,
},
["Dono dell'Animalista"] = {
235794,
},
["Stoffa a Iniezione Pirotecnica"] = {
235940,
},
["Desiderio Ardente di Kil'jaeden"] = {
235991,
236062,
},
["Cenere in Polvere"] = {
236106,
},
["Semina e Raccogli"] = {
236114,
281494,
},
["Lezioni sullo Spazio-Tempo"] = {
236174,
281496,
},
["Lealtà del Risvegliatore"] = {
236199,
281495,
},
["Putrefazione d'Anima"] = {
440348,
},
["Yaklavaggio Portatile"] = {
236284,
},
["Tylarr Covagronn"] = {
236285,
},
["Grembiule d'Ossa del Macellaio"] = {
236447,
},
["Protezioni Inconsistenti di Cuorquercia"] = {
236478,
},
["Scoperta della Storia di Odyn"] = {
236495,
},
["Scoperta della Storia dei Valarjar"] = {
236508,
},
["Sterminio di Zek"] = {
236545,
},
["7.2 Class Hall - Maximillian - Aqcuisition - Kickoff - Pickup Item"] = {
236779,
},
["Draghetto della Progenie del Sangue"] = {
237250,
},
["Draghetto della Progenie del Gelo"] = {
237251,
},
["Draghetto Stirpevile"] = {
237252,
},
["Saprofago delle Dune"] = {
237286,
},
["Iena d'Alabastro"] = {
237287,
},
["Redini della Iena da Guerra d'Onice"] = {
237288,
},
["Set: Seta del Combattente Astioso"] = {
237402,
237404,
},
["Set: Scaglie del Combattente Astioso"] = {
237405,
237406,
},
["Set: Raso del Combattente Astioso"] = {
237407,
237408,
},
["Set: Maglia Rinforzata del Combattente Astioso"] = {
237409,
237410,
},
["Set: Piastre del Combattente Astioso"] = {
237411,
237412,
},
["Set: Cuoio del Combattente Astioso"] = {
237413,
237414,
},
["Set: Cuoioferro del Combattente Astioso"] = {
237415,
237416,
},
["Set: Viltela del Combattente Astioso"] = {
237417,
237418,
},
["Set: Piastre Oscure del Combattente Astioso"] = {
237419,
237420,
},
["Set: Pelle di Drago del Combattente Astioso"] = {
237421,
237422,
},
["Set: Maglia Inanellata del Combattente Astioso"] = {
237423,
237424,
},
["Set: Viltela del Gladiatore Astioso"] = {
237425,
237426,
},
["Set: Raso del Gladiatore Astioso"] = {
237427,
237428,
},
["Set: Seta del Gladiatore Astioso"] = {
237429,
237430,
},
["Set: Cuoio del Gladiatore Astioso"] = {
237431,
237432,
},
["Set: Cuoioferro del Gladiatore Astioso"] = {
237433,
237434,
},
["Set: Pelle di Drago del Gladiatore Astioso"] = {
237435,
237436,
},
["Set: Maglia Inanellata del Gladiatore Astioso"] = {
237437,
237438,
},
["Set: Maglia Rinforzata del Gladiatore Astioso"] = {
237439,
237440,
},
["Set: Scaglie del Gladiatore Astioso"] = {
237441,
237442,
},
["Set: Piastre Oscure del Gladiatore Astioso"] = {
237443,
237444,
},
["Set: Piastre del Gladiatore Astioso"] = {
237445,
237446,
},
["Set: Stoffa del Combattente Temerario"] = {
237451,
237452,
},
["Set: Piastre del Combattente Temerario"] = {
237455,
237456,
},
["Set: Cuoio del Combattente Temerario"] = {
237457,
237458,
},
["Set: Maglia del Combattente Temerario"] = {
237467,
237468,
},
["Set: Viltela del Gladiatore Temerario"] = {
237469,
237470,
},
["Set: Raso del Gladiatore Temerario"] = {
237471,
237472,
},
["Set: Seta del Gladiatore Temerario"] = {
237473,
237474,
},
["Set: Cuoio del Gladiatore Temerario"] = {
237475,
237476,
},
["Set: Cuoioferro del Gladiatore Temerario"] = {
237477,
237478,
},
["Set: Pelle di Drago del Gladiatore Temerario"] = {
237479,
237480,
},
["Set: Maglia Inanellata del Gladiatore Temerario"] = {
237481,
237482,
},
["Set: Maglia Rinforzata del Gladiatore Temerario"] = {
237483,
237484,
},
["Set: Scaglie del Gladiatore Temerario"] = {
237485,
237486,
},
["Set: Piastre Oscure del Gladiatore Temerario"] = {
237487,
237488,
},
["Set: Piastre del Gladiatore Temerario"] = {
237489,
237490,
},
["Set: Viltela Élite del Gladiatore Temerario"] = {
237491,
237492,
},
["Set: Raso Élite del Gladiatore Temerario"] = {
237493,
237494,
},
["Set: Seta Élite del Gladiatore Temerario"] = {
237495,
237496,
},
["Set: Cuoio Élite del Gladiatore Temerario"] = {
237497,
237498,
},
["Set: Cuoioferro Élite del Gladiatore Temerario"] = {
237499,
237500,
},
["Set: Pelle di Drago Élite del Gladiatore Temerario"] = {
237501,
237502,
},
["Set: Maglia Inanellata Élite del Gladiatore Temerario"] = {
237503,
237504,
},
["Set: Maglia Rinforzata Élite del Gladiatore Temerario"] = {
237505,
237506,
},
["Set: Scaglie Élite del Gladiatore Temerario"] = {
237507,
237508,
},
["Set: Piastre Oscure Élite del Gladiatore Temerario"] = {
237509,
237510,
},
["Set: Piastre Élite del Gladiatore Temerario"] = {
237511,
237512,
},
["Set: Pelle Vile Élite del Gladiatore Temerario"] = {
237513,
237514,
},
["Set: Viltela Élite del Gladiatore Astioso"] = {
237515,
237516,
},
["Set: Raso Élite del Gladiatore Astioso"] = {
237517,
237518,
},
["Set: Seta Élite del Gladiatore Astioso"] = {
237519,
237520,
},
["Set: Cuoio Élite del Gladiatore Astioso"] = {
237521,
237522,
},
["Set: Cuoioferro Élite del Gladiatore Astioso"] = {
237523,
237524,
},
["Set: Pelle di Drago Élite del Gladiatore Astioso"] = {
237525,
237526,
},
["Set: Maglia Inanellata Élite del Gladiatore Astioso"] = {
237527,
237528,
},
["Set: Maglia Rinforzata Élite del Gladiatore Astioso"] = {
237529,
237530,
},
["Set: Scaglie Élite del Gladiatore Astioso"] = {
237531,
237532,
},
["Set: Piastre Oscure Élite del Gladiatore Astioso"] = {
237533,
237534,
},
["Set: Piastre Élite del Gladiatore Astioso"] = {
237535,
237536,
},
["Set: Pelle Vile Élite del Gladiatore Astioso"] = {
237537,
237538,
},
["Set: Pelle Vile del Combattente Astioso"] = {
237539,
237540,
},
["Set: Pelle Vile del Gladiatore Astioso"] = {
237541,
237542,
},
["Set: Pelle Vile del Gladiatore Temerario"] = {
237545,
237546,
},
["Runa Vantus - Avatar Caduto"] = {
237820,
},
["Runa Vantus - Goroth"] = {
237821,
},
["Runa Vantus - Sorelle della Luna"] = {
237822,
},
["Runa Vantus - Ancella della Vigilanza"] = {
237823,
},
["Runa Vantus - Harjatan"] = {
237824,
},
["Runa Vantus - Kil'jaeden"] = {
237825,
},
["Runa Vantus - Signora Sassz'ine"] = {
237826,
},
["Runa Vantus - Ospite della Disperazione"] = {
237827,
},
["Runa Vantus - Inquisizione Demoniaca"] = {
237828,
},
["Pozione di Cura Valorosa"] = {
237875,
},
["Pozione dell'Armatura Valorosa"] = {
237876,
},
["Precisione dell'Esecutore"] = {
272866,
},
["Creazione Oggetto"] = {
238151,
238153,
238154,
238155,
238156,
238157,
238158,
238159,
238160,
238161,
238162,
238163,
238164,
238165,
238166,
238167,
238168,
238169,
238170,
238171,
238172,
238173,
238174,
238175,
238176,
238177,
238178,
238179,
238180,
238181,
238182,
238183,
238184,
238185,
238186,
238187,
238188,
238189,
238190,
238191,
238192,
238193,
238194,
238195,
238196,
238197,
238198,
238199,
238200,
238201,
238202,
238203,
238204,
238205,
238206,
238207,
238208,
238209,
238210,
238211,
238212,
238213,
238214,
238219,
238220,
238221,
238222,
238227,
238228,
238229,
238230,
238231,
238232,
238236,
238237,
238238,
238239,
238242,
238243,
238254,
238255,
238256,
238257,
238258,
238259,
238260,
238261,
238262,
238263,
238264,
238265,
238266,
238267,
238268,
238269,
238270,
238271,
238272,
238273,
238274,
238275,
238276,
238277,
238279,
238281,
238282,
238283,
238284,
238285,
238286,
238287,
238288,
238289,
238292,
238296,
238297,
238298,
239581,
239583,
239584,
239586,
239587,
239589,
239590,
239591,
239592,
239596,
239597,
239598,
239599,
239600,
239601,
239602,
239603,
239604,
239605,
239606,
239607,
239608,
239609,
239610,
239611,
239612,
239613,
239614,
239615,
239616,
239617,
239618,
239619,
239620,
239621,
239622,
243727,
243728,
243729,
243730,
243731,
243732,
243733,
243734,
243735,
243736,
243738,
243740,
243741,
243742,
243743,
243744,
243745,
243746,
244352,
244353,
244354,
244355,
244356,
244357,
244358,
244359,
244360,
244363,
244365,
244367,
244369,
244370,
244372,
244374,
244375,
244376,
244377,
244378,
244379,
244423,
244424,
244425,
244426,
244427,
244428,
244429,
244430,
244431,
244432,
244434,
244435,
244436,
244437,
244438,
449788,
},
["Destriero dell'Ira Sulfureo del Signore del Fatuo"] = {
238452,
},
["Destriero dell'Ira Maledetto del Signore del Fatuo"] = {
238454,
},
["Pietracupa"] = {
238498,
},
["Vilbarbigli"] = {
238524,
},
["Oliare gli Ingranaggi"] = {
238534,
},
["Runa Vantus - Tomba di Sargeras"] = {
238555,
238577,
238578,
238579,
},
["IAQ Looting"] = {
238640,
},
["Grido Selvaggio"] = {
334452,
},
["Set: Viltela del Gladiatore Cataclismico"] = {
238704,
},
["Set: Raso del Gladiatore Cataclismico"] = {
238706,
},
["Set: Seta del Gladiatore Cataclismico"] = {
238708,
},
["Set: Cuoio del Gladiatore Cataclismico"] = {
238710,
},
["Set: Pelle di Drago del Gladiatore Cataclismico"] = {
238712,
},
["Set: Maglia Inanellata del Gladiatore Cataclismico"] = {
238714,
},
["Set: Maglia Rinforzata del Gladiatore Cataclismico"] = {
238716,
},
["Set: Scaglie del Gladiatore Cataclismico"] = {
238718,
},
["Set: Piastre Oscure del Gladiatore Cataclismico"] = {
238720,
},
["Set: Piastre del Gladiatore Cataclismico"] = {
238722,
},
["Set: Viltela Élite del Gladiatore Cataclismico"] = {
238724,
},
["Set: Raso Élite del Gladiatore Cataclismico"] = {
238726,
},
["Set: Seta Élite del Gladiatore Cataclismico"] = {
238728,
},
["Set: Cuoio Élite del Gladiatore Cataclismico"] = {
238730,
},
["Set: Pelle di Drago Élite del Gladiatore Cataclismico"] = {
238732,
},
["Set: Maglia Inanellata Élite del Gladiatore Cataclismico"] = {
238734,
},
["Set: Maglia Rinforzata Élite del Gladiatore Cataclismico"] = {
238736,
},
["Set: Scaglie Élite del Gladiatore Cataclismico"] = {
238738,
},
["Set: Piastre Oscure Élite del Gladiatore Cataclismico"] = {
238740,
},
["Set: Piastre Élite del Gladiatore Cataclismico"] = {
238742,
},
["Set: Viltela del Gladiatore Crudele"] = {
238744,
},
["Set: Raso del Gladiatore Crudele"] = {
238746,
},
["Set: Seta del Gladiatore Crudele"] = {
238748,
},
["Set: Cuoio del Gladiatore Crudele"] = {
238750,
},
["Set: Pelle di Drago del Gladiatore Crudele"] = {
238752,
},
["Set: Maglia Inanellata del Gladiatore Crudele"] = {
238754,
},
["Set: Maglia Rinforzata del Gladiatore Crudele"] = {
238756,
},
["Set: Scaglie del Gladiatore Crudele"] = {
238758,
},
["Set: Piastre Oscure del Gladiatore Crudele"] = {
238760,
},
["Set: Piastre del Gladiatore Crudele"] = {
238762,
},
["Set: Viltela Élite del Gladiatore Crudele"] = {
238764,
},
["Set: Raso Élite del Gladiatore Crudele"] = {
238766,
},
["Set: Seta Élite del Gladiatore Crudele"] = {
238768,
},
["Set: Cuoio Élite del Gladiatore Crudele"] = {
238770,
},
["Set: Pelle di Drago Élite del Gladiatore Crudele"] = {
238772,
},
["Set: Maglia Inanellata Élite del Gladiatore Crudele"] = {
238774,
},
["Set: Maglia Rinforzata Élite del Gladiatore Crudele"] = {
238776,
},
["Set: Scaglie Élite del Gladiatore Crudele"] = {
238778,
},
["Set: Piastre Oscure Élite del Gladiatore Crudele"] = {
238780,
},
["Set: Piastre Élite del Gladiatore Crudele"] = {
238782,
},
["Set: Viltela del Gladiatore Malvagio"] = {
238784,
},
["Set: Raso del Gladiatore Malvagio"] = {
238786,
},
["Set: Seta del Gladiatore Malvagio"] = {
238788,
},
["Set: Cuoio del Gladiatore Malvagio"] = {
238790,
},
["Set: Pelle di Drago del Gladiatore Malvagio"] = {
238792,
},
["Set: Maglia Inanellata del Gladiatore Malvagio"] = {
238794,
},
["Set: Maglia Rinforzata del Gladiatore Malvagio"] = {
238796,
},
["Set: Scaglie del Gladiatore Malvagio"] = {
238798,
},
["Set: Piastre Oscure del Gladiatore Malvagio"] = {
238800,
},
["Set: Piastre del Gladiatore Malvagio"] = {
238802,
},
["Set: Viltela del Gladiatore Sanguinario"] = {
238804,
},
["Set: Raso del Gladiatore Sanguinario"] = {
238806,
},
["Set: Seta del Gladiatore Sanguinario"] = {
238808,
},
["Set: Cuoio del Gladiatore Sanguinario"] = {
238810,
},
["Set: Pelle di Drago del Gladiatore Sanguinario"] = {
238812,
},
["Set: Maglia Inanellata del Gladiatore Sanguinario"] = {
238814,
},
["Set: Maglia Rinforzata del Gladiatore Sanguinario"] = {
238816,
},
["Set: Scaglie del Gladiatore Sanguinario"] = {
238818,
},
["Set: Piastre Oscure del Gladiatore Sanguinario"] = {
238820,
},
["Set: Piastre del Gladiatore Sanguinario"] = {
238822,
},
["Set: Viltela del Gladiatore Infuriato"] = {
238824,
},
["Set: Raso del Gladiatore Infuriato"] = {
238826,
},
["Set: Seta del Gladiatore Infuriato"] = {
238828,
},
["Set: Cuoio del Gladiatore Infuriato"] = {
238830,
},
["Set: Pelle di Drago del Gladiatore Infuriato"] = {
238832,
},
["Set: Maglia Inanellata del Gladiatore Infuriato"] = {
238834,
},
["Set: Maglia Rinforzata del Gladiatore Infuriato"] = {
238836,
},
["Set: Scaglie del Gladiatore Infuriato"] = {
238838,
},
["Set: Piastre Oscure del Gladiatore Infuriato"] = {
238840,
},
["Set: Piastre del Gladiatore Infuriato"] = {
238842,
},
["Set: Viltela del Gladiatore Implacabile"] = {
238844,
},
["Set: Raso del Gladiatore Implacabile"] = {
238846,
},
["Set: Seta del Gladiatore Implacabile"] = {
238848,
},
["Set: Cuoio del Gladiatore Implacabile"] = {
238850,
},
["Set: Pelle di Drago del Gladiatore Implacabile"] = {
238852,
},
["Set: Maglia Inanellata del Gladiatore Implacabile"] = {
238854,
},
["Set: Maglia Rinforzata del Gladiatore Implacabile"] = {
238856,
},
["Set: Scaglie del Gladiatore Implacabile"] = {
238858,
},
["Set: Piastre Oscure del Gladiatore Implacabile"] = {
238860,
},
["Set: Piastre del Gladiatore Implacabile"] = {
238862,
},
["Set: Viltela del Gladiatore Furioso"] = {
238864,
},
["Set: Raso del Gladiatore Furioso"] = {
238866,
},
["Set: Seta del Gladiatore Furioso"] = {
238868,
},
["Set: Cuoio del Gladiatore Furioso"] = {
238870,
},
["Set: Pelle di Drago del Gladiatore Furioso"] = {
238872,
},
["Set: Maglia Inanellata del Gladiatore Furioso"] = {
238874,
},
["Set: Maglia Rinforzata del Gladiatore Furioso"] = {
238876,
},
["Set: Scaglie del Gladiatore Furioso"] = {
238878,
},
["Set: Piastre Oscure del Gladiatore Furioso"] = {
238880,
},
["Set: Piastre del Gladiatore Furioso"] = {
238882,
},
["Set: Viltela del Gladiatore Mortale"] = {
238884,
},
["Set: Raso del Gladiatore Mortale"] = {
238886,
},
["Set: Seta del Gladiatore Mortale"] = {
238888,
},
["Set: Cuoio del Gladiatore Mortale"] = {
238890,
},
["Set: Pelle di Drago del Gladiatore Mortale"] = {
238892,
},
["Set: Maglia Inanellata del Gladiatore Mortale"] = {
238894,
},
["Set: Maglia Rinforzata del Gladiatore Mortale"] = {
238896,
},
["Set: Scaglie del Gladiatore Mortale"] = {
238898,
},
["Set: Piastre Oscure del Gladiatore Mortale"] = {
238900,
},
["Set: Piastre del Gladiatore Mortale"] = {
238902,
},
["Set: Viltela del Gladiatore Perfido"] = {
238904,
},
["Set: Raso del Gladiatore Perfido"] = {
238906,
},
["Set: Seta del Gladiatore Perfido"] = {
238908,
},
["Set: Cuoio del Gladiatore Perfido"] = {
238910,
},
["Set: Pelle di Drago del Gladiatore Perfido"] = {
238912,
},
["Set: Maglia Inanellata del Gladiatore Perfido"] = {
238914,
},
["Set: Maglia Rinforzata del Gladiatore Perfido"] = {
238916,
},
["Set: Scaglie del Gladiatore Perfido"] = {
238918,
},
["Set: Piastre Oscure del Gladiatore Perfido"] = {
238920,
},
["Set: Piastre del Gladiatore Perfido"] = {
238922,
},
["Set: Viltela del Gladiatore Selvaggio"] = {
238924,
},
["Set: Raso del Gladiatore Selvaggio"] = {
238926,
},
["Set: Seta del Gladiatore Selvaggio"] = {
238928,
},
["Set: Cuoio del Gladiatore Selvaggio"] = {
238930,
},
["Set: Pelle di Drago del Gladiatore Selvaggio"] = {
238932,
},
["Set: Maglia Inanellata del Gladiatore Selvaggio"] = {
238934,
},
["Set: Maglia Rinforzata del Gladiatore Selvaggio"] = {
238936,
},
["Set: Scaglie del Gladiatore Selvaggio"] = {
238938,
},
["Set: Piastre Oscure del Gladiatore Selvaggio"] = {
238940,
},
["Set: Piastre del Gladiatore Selvaggio"] = {
238942,
},
["Set: Viltela del Gladiatore Brutale"] = {
238944,
},
["Set: Raso del Gladiatore Brutale"] = {
238945,
},
["Set: Seta del Gladiatore Brutale"] = {
238946,
},
["Set: Cuoio del Gladiatore Brutale"] = {
238947,
},
["Set: Pelle di Drago del Gladiatore Brutale"] = {
238948,
},
["Set: Maglia Inanellata del Gladiatore Brutale"] = {
238949,
},
["Set: Maglia Rinforzata del Gladiatore Brutale"] = {
238950,
},
["Set: Scaglie del Gladiatore Brutale"] = {
238951,
},
["Set: Piastre Oscure del Gladiatore Brutale"] = {
238952,
},
["Set: Viltela del Gladiatore Vendicativo"] = {
238954,
},
["Set: Raso del Gladiatore Vendicativo"] = {
238955,
},
["Set: Seta del Gladiatore Vendicativo"] = {
238956,
},
["Set: Cuoio del Gladiatore Vendicativo"] = {
238957,
},
["Set: Pelle di Drago del Gladiatore Vendicativo"] = {
238958,
},
["Set: Maglia Inanellata del Gladiatore Vendicativo"] = {
238959,
},
["Set: Maglia Rinforzata del Gladiatore Vendicativo"] = {
238960,
},
["Set: Scaglie del Gladiatore Vendicativo"] = {
238961,
},
["Set: Piastre Oscure del Gladiatore Vendicativo"] = {
238962,
},
["Set: Piastre del Gladiatore Vendicativo"] = {
238963,
},
["Set: Viltela del Gladiatore Spietato"] = {
238964,
},
["Set: Raso del Gladiatore Spietato"] = {
238965,
},
["Set: Seta del Gladiatore Spietato"] = {
238966,
},
["Set: Cuoio del Gladiatore Spietato"] = {
238967,
},
["Set: Pelle di Drago del Gladiatore Spietato"] = {
238968,
},
["Set: Maglia Inanellata del Gladiatore Spietato"] = {
238969,
},
["Set: Maglia Rinforzata del Gladiatore Spietato"] = {
238970,
},
["Set: Scaglie del Gladiatore Spietato"] = {
238971,
},
["Set: Piastre Oscure del Gladiatore Spietato"] = {
238972,
},
["Set: Piastre del Gladiatore Spietato"] = {
238973,
},
["Set: Viltela del Gladiatore"] = {
238974,
},
["Set: Raso del Gladiatore"] = {
238975,
},
["Set: Seta del Gladiatore"] = {
238976,
},
["Set: Cuoio del Gladiatore"] = {
238977,
},
["Set: Pelle di Drago del Gladiatore"] = {
238978,
},
["Set: Maglia Inanellata del Gladiatore"] = {
238979,
},
["Set: Maglia Rinforzata del Gladiatore"] = {
238980,
},
["Set: Scaglie del Gladiatore"] = {
238981,
},
["Set: Piastre Oscure del Gladiatore"] = {
238982,
},
["Set: Piastre del Gladiatore"] = {
238983,
},
["Corazza da Guerra Forgialuce"] = {
239013,
},
["Arsenale: Armi del Gladiatore"] = {
239038,
},
["Arsenale: Armi del Gladiatore Spietato"] = {
239039,
},
["Arsenale: Armi del Gladiatore Vendicativo"] = {
239040,
},
["Arsenale: Armi del Gladiatore Brutale"] = {
239041,
},
["Arsenale: Armi del Gladiatore Selvaggio"] = {
239043,
},
["Krolusk di Ossidiana"] = {
239049,
},
["Scucitura"] = {
239184,
239186,
},
["Tintura"] = {
239185,
},
["Lucidatura"] = {
239188,
258630,
},
["Disassemblamento"] = {
239190,
239194,
303378,
304000,
},
["Forgiatura Martello"] = {
239191,
239192,
239193,
},
["Lubrificazione"] = {
239196,
},
["Rifugio Eterno della Sentinella"] = {
241331,
},
["Trespolo della Vigilanza"] = {
241332,
},
["Coraggio Incessante di Rethu"] = {
241330,
},
["Evocazione: Visione Guida"] = {
239466,
},
["Rilascio Spirito"] = {
239475,
},
["Ingredienti Preparati"] = {
239550,
},
["Insetto da Battaglia Qiraji Blu"] = {
239766,
},
["Insetto da Battaglia Qiraji Rosso"] = {
239767,
},
["Ali Lacere di Vilpipistrello"] = {
239826,
},
["Bastone del Salto degli Hozen"] = {
239905,
},
["Fregio degli Spezzalegione"] = {
240039,
1249740,
},
["Creazione Fildistelle e Teladombra"] = {
240094,
},
["Portale del Dominio"] = {
240123,
},
["Creazione Pellemaggiore Fuocofatua"] = {
240220,
},
["Cattura Gufo"] = {
240257,
},
["Globo della Viltentatrice"] = {
240268,
},
["Rito della Succube d'Ombra"] = {
240271,
240272,
},
["Spirito Patriarca dei Gufi Catturato"] = {
240284,
},
["Portale del Dominio Superiore"] = {
240297,
},
["Evocazione: Than'otalion"] = {
240298,
},
["Portale della Tempesta di Fuoco"] = {
240299,
},
["Portale della Tempesta di Fuoco Superiore"] = {
240300,
},
["Evocazione: Skulguloth"] = {
240301,
},
["Portale della Carneficina"] = {
240302,
},
["Portale della Carneficina Superiore"] = {
240303,
},
["Evocazione: Generale Xillious"] = {
240304,
},
["Portale della Bestia da Guerra"] = {
240305,
},
["Portale della Bestia da Guerra Superiore"] = {
240306,
},
["Evocazione: An'thyna"] = {
240307,
},
["Portale dell'Ingegneria"] = {
240308,
},
["Portale dell'Ingegneria Superiore"] = {
240309,
},
["Evocazione: Vilannientatore"] = {
240310,
},
["Portale del Tormento"] = {
240311,
},
["Portale del Tormento Superiore"] = {
240312,
},
["Evocazione: Illisthyndria"] = {
240313,
},
["Creazione Martello degli Eroi Dimenticati"] = {
240353,
},
["Creazione Scagliaguardia Originale"] = {
240386,
},
["Creazione Leggendario"] = {
240485,
240487,
240508,
240509,
240510,
240511,
240512,
240513,
240514,
240515,
240516,
240518,
},
["Portabene di Puzzino"] = {
240713,
},
["Corazza del Previsto"] = {
240716,
},
["Guanti del Previsto"] = {
240717,
},
["Elmo del Previsto"] = {
240718,
},
["Gambiere del Previsto"] = {
240719,
},
["Spallacci del Previsto"] = {
240720,
},
["Mantello del Previsto"] = {
240721,
},
["Ban-Fu, Cucciolo di Ban-Lu"] = {
240794,
},
["Statuetta Elfica"] = {
240800,
},
["Testolina Demoniaca"] = {
240801,
},
["Totem Galleggiante"] = {
240802,
},
["Elmo di Legno Intagliato"] = {
240803,
},
["Replica di Gondola"] = {
240804,
},
["Volto della Foresta"] = {
240806,
},
["Flail Applicator"] = {
240856,
240863,
},
["Vilcrescita"] = {
240924,
},
["Assalto Sanguinoso"] = {
240936,
},
["Dicotomia della Notte"] = {
241334,
},
["7.2 Broken Shore - Buildings - Command Center - Buff - Follower Token - Tracking Quest"] = {
241421,
},
["Su Argus!"] = {
241454,
},
["Arsenale: Armi del Gladiatore Cataclismico"] = {
241527,
},
["Arsenale: Armi del Gladiatore Mortale"] = {
241528,
},
["Arsenale: Armi del Gladiatore Furioso"] = {
241529,
},
["Arsenale: Armi del Gladiatore Perfido"] = {
241530,
},
["Arsenale: Armi del Gladiatore Implacabile"] = {
241531,
},
["Arsenale: Armi del Gladiatore Crudele"] = {
241532,
},
["Arsenale: Armi del Gladiatore Malvagio"] = {
241533,
},
["Arsenale: Armi del Gladiatore Infuriato"] = {
241534,
},
["Recupero Informazioni"] = {
241567,
},
["Pietra d'Acqua"] = {
241710,
},
["Gelaossa"] = {
1233542,
},
["Utilizzo Simulatore d'Invasione della Legione"] = {
241968,
},
["Figlio di Skum"] = {
242047,
},
["Affinità Ibrida"] = {
242155,
},
["Pelle Infernale"] = {
242207,
},
["Braci Infernali"] = {
242215,
},
["Calcarovina Zibellino"] = {
242305,
},
["Coscienza Sporca"] = {
242325,
},
["Set: Piastre Oscure Élite del Gladiatore Maligno"] = {
242408,
242409,
},
["Set: Piastre Oscure del Gladiatore Maligno"] = {
242410,
242411,
},
["Set: Pelle Vile Élite del Gladiatore Maligno"] = {
242412,
242413,
},
["Set: Pelle Vile del Gladiatore Maligno"] = {
242414,
242415,
},
["Set: Pelle di Drago Élite del Gladiatore Maligno"] = {
242416,
242417,
},
["Set: Pelle di Drago del Gladiatore Maligno"] = {
242418,
242419,
},
["Set: Maglia Inanellata Élite del Gladiatore Maligno"] = {
242420,
242421,
},
["Set: Maglia Inanellata del Gladiatore Maligno"] = {
242422,
242423,
},
["Set: Seta Élite del Gladiatore Maligno"] = {
242424,
242425,
},
["Set: Seta del Gladiatore Maligno"] = {
242426,
242427,
},
["Set: Cuoioferro Élite del Gladiatore Maligno"] = {
242428,
242429,
},
["Set: Cuoioferro del Gladiatore Maligno"] = {
242430,
242431,
},
["Set: Scaglie Élite del Gladiatore Maligno"] = {
242432,
242433,
},
["Set: Scaglie del Gladiatore Maligno"] = {
242434,
242435,
},
["Set: Raso Élite del Gladiatore Maligno"] = {
242436,
242437,
},
["Set: Raso del Gladiatore Maligno"] = {
242438,
242439,
},
["Set: Cuoio Élite del Gladiatore Maligno"] = {
242440,
242441,
},
["Set: Cuoio del Gladiatore Maligno"] = {
242442,
242443,
},
["Set: Maglia Rinforzata Élite del Gladiatore Maligno"] = {
242444,
242445,
},
["Set: Maglia Rinforzata del Gladiatore Maligno"] = {
242446,
242447,
},
["Set: Viltela Élite del Gladiatore Maligno"] = {
242448,
242449,
},
["Set: Viltela del Gladiatore Maligno"] = {
242450,
242451,
},
["Set: Piastre Élite del Gladiatore Maligno"] = {
242452,
242453,
},
["Set: Piastre del Gladiatore Maligno"] = {
242454,
242455,
},
["Abbraccio dell'Oceano"] = {
242459,
},
["Biscotto a Forma d'Animale"] = {
242473,
},
["Tossina Incessante"] = {
242497,
},
["Set: Piastre Oscure del Combattente Maligno"] = {
242498,
242499,
},
["Set: Pelle Vile del Combattente Maligno"] = {
242500,
242501,
},
["Set: Pelle di Drago del Combattente Maligno"] = {
242502,
242503,
},
["Set: Maglia Inanellata del Combattente Maligno"] = {
242504,
242505,
},
["Set: Seta del Combattente Maligno"] = {
242506,
242507,
},
["Set: Cuoioferro del Combattente Maligno"] = {
242508,
242509,
},
["Set: Scaglie del Combattente Maligno"] = {
242510,
242511,
},
["Set: Raso del Combattente Maligno"] = {
242512,
242513,
},
["Set: Cuoio del Combattente Maligno"] = {
242514,
242515,
},
["Set: Maglia Rinforzata del Combattente Maligno"] = {
242516,
242517,
},
["Set: Viltela del Combattente Maligno"] = {
242518,
242519,
},
["Set: Piastre del Combattente Maligno"] = {
242520,
242521,
},
["Terrore dagli Abissi"] = {
242524,
1234398,
1234399,
1234400,
1234401,
},
["Salvataggio Cuccioli"] = {
242727,
},
["Calice del Chiaro di Luna"] = {
242541,
},
["Vilfocus"] = {
242551,
},
["Tempesta di Lame Ombrose"] = {
242553,
242561,
364271,
},
["Cambio Parziale di Mondo"] = {
242569,
},
["Gufo Spettrale"] = {
242570,
},
["Fascio Fatuo"] = {
242598,
242627,
},
["Fregio Superiore degli Spezzalegione"] = {
242603,
},
["Vigore Demoniaco"] = {
242611,
},
["Grazia dei Creatori"] = {
242616,
},
["Matrice Purificante"] = {
242619,
},
["Mano Guida"] = {
242622,
248747,
},
["Scaltrezza dell'Ingannatore"] = {
242628,
242629,
},
["Sforzo di Volontà"] = {
242640,
},
["Dissoluzione Manifestazione"] = {
242689,
},
["Illusione: Tirannia Demoniaca"] = {
242806,
},
["Grancorno di Alto Monte"] = {
242874,
},
["Calcasogni Selvaggio"] = {
242875,
},
["Ippogrifo Alanube"] = {
242881,
},
["Alatempestosa dei Valarjar"] = {
242882,
},
["Volpe da Guerra Malvagia"] = {
242896,
242897,
},
["Spore Degeneri"] = {
242916,
},
["Camuffato"] = {
294043,
306920,
397488,
},
["Disco Volante Magico"] = {
242975,
},
["Psicoverme dell'Enigmista"] = {
243025,
},
["Guscio Indurito dal Sale"] = {
243055,
},
["Creazione Reliquia"] = {
243074,
253033,
254785,
254786,
254787,
254788,
254789,
254790,
254791,
254792,
254793,
254794,
},
["Vilpipistrello Orfano"] = {
243136,
},
["Travestimento da Custode"] = {
243139,
},
["Drago della Tempesta del Gladiatore Demoniaco"] = {
243201,
},
["Pietraluna Crescente"] = {
243208,
},
["Ripulitore Derubato"] = {
243209,
},
["Elisir Superiore della Caccia ai Demoni"] = {
243227,
},
["Vilmeteorite"] = {
243232,
},
["Stendardo degli Spezzalegione"] = {
243240,
},
["Strano Frammento Dimensionale"] = {
243246,
},
["Evocazione: Barile di Bende per Occhi"] = {
243248,
},
["Pietra della Rovina"] = {
243265,
},
["13° anniversario di WoW"] = {
243305,
},
["Costume da Trogg"] = {
243317,
},
["Costume da Verrospino"] = {
243319,
},
["Costume da Yeti Meccanico Pacifico"] = {
243321,
},
["Affilatura Lama"] = {
322749,
322762,
},
["Lancio Gettone"] = {
243325,
},
["Incoraggiamento di Guerra"] = {
243327,
},
["Portale: Comando Avanzato"] = {
243338,
},
["Arsenale: Armamenti della Spada d'Ebano"] = {
243366,
},
["Arsenale: Armamenti della Mano d'Argento"] = {
243367,
},
["Evocazione: Cucciolo di Cornofurente"] = {
274348,
},
["Cercastelle Luminoso"] = {
243512,
},
["Ur'zul Incatenato"] = {
243651,
},
["Demonio Vile"] = {
243652,
},
["Angeli"] = {
243677,
},
["Comprensione del Lunagufo"] = {
243697,
},
["Arsenale: Lame da Guerra di Azzinoth"] = {
243721,
},
["Cercavene Guizzante"] = {
243795,
},
["Nutrimento..."] = {
243833,
},
["Larva di Zecca del Terrore"] = {
243902,
},
["REUSE ME"] = {
307198,
},
["Corruzione Insidiosa"] = {
243941,
},
["Tomo della Sanità Svanente"] = {
243952,
250998,
},
["Possente Pirata"] = {
243955,
},
["Medaglione di Furiafiamma"] = {
243988,
},
["Demolitore Empireo"] = {
243994,
},
["Bastoncini Fluo Verdi"] = {
244014,
246229,
},
["Bastoncini Fluo Viola"] = {
244015,
246228,
},
["Pietraguida del Profeta"] = {
244018,
},
["Zannascura di Smeraldo"] = {
244034,
},
["Creazione Equipaggiamento"] = {
244052,
285433,
},
["Follia del Traditore"] = {
244066,
},
["Memento di Tyrande"] = {
244134,
},
["Rifornimento Aereo"] = {
244174,
},
["Nutrimento Cucciolo di Lunagufo"] = {
244188,
},
["Set: Piastre Oscure Élite del Gladiatore Violento"] = {
244210,
244211,
},
["Set: Piastre Oscure del Combattente Violento"] = {
244212,
244213,
},
["Set: Piastre Oscure del Gladiatore Violento"] = {
244214,
244215,
},
["Set: Pelle Vile Élite del Gladiatore Violento"] = {
244216,
244217,
},
["Set: Pelle Vile del Combattente Violento"] = {
244218,
244219,
},
["Set: Pelle Vile del Gladiatore Violento"] = {
244220,
244221,
},
["Set: Pelle di Drago Élite del Gladiatore Violento"] = {
244222,
244223,
},
["Set: Pelle di Drago del Combattente Violento"] = {
244224,
244225,
},
["Set: Pelle di Drago del Gladiatore Violento"] = {
244226,
244227,
},
["Set: Maglia Inanellata Élite del Gladiatore Violento"] = {
244228,
244229,
},
["Set: Maglia Inanellata del Combattente Violento"] = {
244230,
244231,
},
["Set: Armatura Inanellata del Gladiatore Violento"] = {
244232,
244233,
},
["Set: Seta Élite del Gladiatore Violento"] = {
244234,
244235,
},
["Set: Seta del Combattente Violento"] = {
244236,
244237,
},
["Set: Seta del Gladiatore Violento"] = {
244238,
244239,
},
["Set: Cuoioferro Élite del Gladiatore Violento"] = {
244240,
244241,
},
["Set: Cuoioferro del Combattente Violento"] = {
244242,
244243,
},
["Set: Cuoioferro del Gladiatore Violento"] = {
244244,
244245,
},
["Set: Scaglie Élite del Gladiatore Violento"] = {
244246,
244247,
},
["Set: Scaglie del Combattente Violento"] = {
244248,
244249,
},
["Set: Scaglie del Gladiatore Violento"] = {
244250,
244251,
},
["Set: Raso Élite del Gladiatore Violento"] = {
244252,
244253,
},
["Set: Raso del Combattente Violento"] = {
244254,
244255,
},
["Set: Raso del Gladiatore Violento"] = {
244256,
244257,
},
["Set: Cuoio del Combattente Violento"] = {
244258,
244259,
},
["Set: Cuoio Élite del Gladiatore Violento"] = {
244260,
244261,
},
["Set: Cuoio del Gladiatore Violento"] = {
244262,
244263,
},
["Set: Maglia Rinforzata Élite del Gladiatore Violento"] = {
244264,
244265,
},
["Set: Maglia Rinforzata del Combattente Violento"] = {
244266,
244267,
},
["Set: Maglia Rinforzata del Gladiatore Violento"] = {
244268,
244269,
},
["Set: Viltela Élite del Gladiatore Violento"] = {
244270,
244271,
},
["Set: Viltela del Combattente Violento"] = {
244272,
244273,
},
["Set: Viltela del Gladiatore Violento"] = {
244274,
244275,
},
["Set: Piastre del Combattente Violento"] = {
244276,
244279,
},
["Set: Piastre Élite del Gladiatore Violento"] = {
244277,
244278,
},
["Set: Piastre del Gladiatore Violento"] = {
244280,
244281,
},
["Risorse per l'Enclave (4.000)"] = {
244301,
},
["Lancio Gioco"] = {
296983,
},
["Cannone Portatile"] = {
244345,
},
["Benedizione di Karabor"] = {
244381,
},
["Tricorno"] = {
244440,
},
["Minimietitore 50"] = {
244466,
},
["Antidoto al Bacio della Luna"] = {
244493,
244495,
244496,
},
["Q: 47248 Chipped Urn"] = {
244566,
},
["Q: 47248 Weathered"] = {
244567,
},
["Applicazione Balsamo"] = {
244636,
},
["Pterrordattilo Spettrale"] = {
244712,
},
["TBC Timewalking RAID Marker"] = {
244735,
},
["Tentacolo del Vuoto"] = {
250846,
},
["Buccia Scivolosa"] = {
245012,
},
["Anima della Lama dell'Ombra"] = {
245011,
247509,
},
["Fuoco Indebolente"] = {
353513,
},
["Portale: Tempio Nero"] = {
245173,
},
["Q: 47248 Battered"] = {
245214,
},
["Q: 47248 Broken Urn"] = {
245217,
},
["Q: 47248 Dusty Urn"] = {
245220,
},
["Q: 47248 Waterlogged"] = {
245223,
},
["Soulbound - Gee'dae"] = {
245233,
},
["Q: 47248 Ancient Urn"] = {
245313,
},
["Disperazione Crescente"] = {
336182,
},
["Raccolta Lucciole"] = {
246096,
},
["Forgiatura del Cristallo d'Anima"] = {
245537,
},
["Monete d'Aria"] = {
245616,
},
["Set: Vessillo Intessuto di Mana"] = {
245680,
},
["Set: Abiti del Predatore d'Ossidiana"] = {
245683,
},
["Set: Armatura di Der'izu"] = {
245684,
},
["Set: Tenuta da Battaglia Virtuosa"] = {
245685,
},
["Elegante!"] = {
245686,
},
["Predacieli di Roccavento"] = {
245723,
},
["Intercettore di Orgrimmar"] = {
245725,
},
["Emergenza di Stile"] = {
245730,
},
["Merendine di Nomi"] = {
245760,
},
["Pergamena dell'Invocatore del Vuoto"] = {
245805,
},
["Acchiappaincubi"] = {
245863,
245865,
},
["Dissoluzione Illusione"] = {
351205,
},
["Lucentezza Vigorosa"] = {
245988,
},
["Ancora di Vilardesia"] = {
246098,
247700,
},
["Visioni di Zannadoro"] = {
263442,
},
["Note di Morte Riecheggianti"] = {
246193,
},
["Eco dello Spettacolo"] = {
246216,
},
["Costume Formidabile da \"Xavius\""] = {
246237,
},
["Parte Posteriore del Costume da Cavallo"] = {
246241,
},
["Parte Anteriore del Costume da Cavallo"] = {
246242,
},
["Ondata di Grog"] = {
246282,
},
["Hearthstation"] = {
246289,
246351,
},
["Bastoncini Fluo Perpetui"] = {
246327,
},
["Pagina del Diario di Rakera"] = {
246378,
},
["Set d'Armi Giocattolo"] = {
246407,
246413,
},
["Legame del Vilcuore"] = {
248011,
},
["Regalo Perfetto"] = {
246422,
},
["Lancio Bacchetta da Batterista"] = {
246438,
},
["Evocazione: Riflesso del Terrore"] = {
246461,
},
["Riflessi del Terrore"] = {
246466,
},
["Musica"] = {
246479,
246750,
246767,
},
["Reagente Sperimentale d'Alchimia"] = {
246551,
},
["Capsula d'Assorbimento dei Fulmini"] = {
246554,
},
["Esplosivi Militari"] = {
246556,
},
["Qualcosa di Potente"] = {
246710,
},
["Zaino Razzo di Cora"] = {
246716,
},
["Lancio della Sfera"] = {
246809,
363403,
},
["Reputazione con Cromie"] = {
246819,
246827,
246828,
},
["Zanne dello Stormo dei Draghi di Bronzo"] = {
246830,
},
["Pelle dello Stormo dei Draghi di Bronzo"] = {
246831,
},
["Ali dello Stormo dei Draghi di Bronzo"] = {
246832,
},
["Favore dello Stormo dei Draghi di Bronzo"] = {
246835,
},
["Maledetto"] = {
341767,
},
["Glifo - Frammenti Sospesi"] = {
246984,
},
["Glifo - Frammenti di Brace"] = {
246982,
},
["Frammenti di Brace"] = {
246981,
},
["Frammenti Fluttuanti"] = {
246983,
},
["Glifo - Frammenti Viltoccati"] = {
246999,
},
["Frammenti Viltoccati"] = {
246998,
},
["Faro di Zolfo"] = {
247063,
},
["Marmotta Furtiva"] = {
247123,
},
["Ottenimento Chiave"] = {
247151,
},
["Ottenimento Faro"] = {
247152,
},
["Ottenimento Pietraluna"] = {
247153,
},
["Ottenimento Documenti"] = {
247154,
},
["Maschera Sconvolta degli Impestati"] = {
247219,
},
["Maschera Moicana degli Impestati"] = {
247220,
},
["Maschera Romero degli Impestati"] = {
247221,
},
["Maschera Elettrizzata degli Impestati"] = {
247222,
},
["Maschera Sorridente degli Impestati"] = {
247223,
},
["Maschera Ferita degli Impestati"] = {
247224,
},
["Maschera di Devlynn Styx"] = {
247225,
},
["Punto di Pressione"] = {
278577,
},
["Incubo Lucido"] = {
247402,
},
["Dirigibile di Lunacupa"] = {
247448,
},
["Scimmia Minatrice"] = {
247452,
},
["Ratto di Fossa"] = {
247474,
},
["Anima dell'Arcidruido"] = {
247503,
247505,
247506,
247507,
247508,
},
["Anima del Signore della Morte"] = {
247518,
247523,
247524,
247525,
},
["Anima del Flagello dei Demoni"] = {
247520,
247521,
247786,
},
["Anima del Maestro Cacciatore"] = {
247529,
247530,
247531,
247533,
},
["Anima dell'Arcimago"] = {
247553,
247554,
247555,
247556,
},
["Anima del Gran Maestro"] = {
247558,
247559,
247560,
247561,
},
["Anima del Gran Signore"] = {
247566,
247578,
247579,
247580,
},
["Anima del Gran Sacerdote"] = {
247591,
247593,
247594,
247595,
},
["Anima del Chiaroveggente"] = {
247598,
247600,
247601,
247602,
},
["Anima del Signore del Fatuo"] = {
247603,
247605,
247607,
247608,
},
["Anima del Signore della Battaglia"] = {
247610,
247611,
247612,
247618,
},
["Runa Vantus - Antorus, il Trono Infuocato"] = {
247614,
247615,
247616,
247617,
},
["Elisir di Sangue della Luce"] = {
247619,
247620,
247622,
247625,
},
["Set: Abiti del Cronoveggente"] = {
247627,
},
["Set: Paramenti Sfregiati dalle Fenditure"] = {
247628,
},
["Set: Maglia della Sentinella delle Ere"] = {
247629,
},
["Set: Piastre del Custode del Tempo"] = {
247630,
},
["Camuffamento da Bracescura"] = {
247642,
247648,
},
["Lacrime dei Naaru"] = {
247686,
247688,
247690,
247691,
},
["Pietra Alchemica Astrale"] = {
247694,
247695,
247696,
},
["Trasmutazione: Sargerite Primordiale"] = {
247701,
},
["Pettorale Corazzato d'Empirio"] = {
247710,
247713,
247714,
},
["Stivali della Riduzione Gravitazionale"] = {
247717,
247732,
},
["Generatore di Tunnel Spaziotemporali: Argus"] = {
247744,
},
["Corona d'Empirio del Cosmo"] = {
247751,
247754,
247755,
},
["Corona d'Empirio delle Profondità"] = {
247756,
247757,
247758,
},
["Prospezione di Massa d'Empirio"] = {
247761,
},
["Corona d'Empirio degli Elementi"] = {
247762,
247763,
247764,
},
["Corona d'Empirio dei Titani"] = {
247765,
247766,
247767,
},
["Chemirina Profonda Letale"] = {
247771,
},
["Titanite della Luce Rapida"] = {
247772,
},
["Argulite Magistrale"] = {
247773,
},
["Labradorite Versatile"] = {
247774,
},
["Spallacci Foderati Demoniaci"] = {
247800,
247801,
247802,
},
["Guardaspalle Demoniaci"] = {
247803,
247804,
247805,
},
["Calzoni di Fontemagica"] = {
247807,
247808,
247809,
},
["Granpestatura di Gloria Astrale"] = {
247861,
},
["Creazione Ricetta di Cucina"] = {
247875,
},
["Trappola per Granchi"] = {
247876,
},
["Girocollo Ammantato di Mana"] = {
248012,
},
["Manacatenina Appariscente"] = {
248013,
},
["Catenella Manaforgiata"] = {
248014,
},
["Manatreccia Elegante"] = {
248015,
},
["Medaglione dei Ricordi Magici"] = {
248016,
},
["Cronometro Discreto"] = {
248017,
},
["Carta con Managrafica"] = {
248018,
},
["Evocazione: Proto-Draghetto di Bronzo"] = {
248025,
},
["Cuore Infuocato"] = {
248029,
},
["Canzone del Camaleonte"] = {
248034,
},
["Passaggio per Nessun luogo"] = {
248035,
},
["Fuoco in Profondità"] = {
248036,
},
["Alone Interiore"] = {
248037,
},
["Ultimo Respiro di Triplo Malto"] = {
248044,
},
["Corruzione dello Scortica Anime"] = {
248066,
},
["Teoria del Caos"] = {
248072,
337551,
},
["Abbraccio dell'Oblio"] = {
248074,
},
["Copricapo del Behemoth"] = {
248081,
},
["Lingua di Serpe"] = {
248084,
},
["Celerità dei Ventolesto"] = {
248087,
281297,
},
["Mantello del Predatore Invisibile"] = {
248089,
},
["Arcane Barrage Procs Arcane Orb"] = {
248098,
},
["Nucleo Infernale Contenuto"] = {
248099,
},
["Frammenti della Fossa di Sindragosa"] = {
248100,
},
["Soffi di Vento"] = {
248101,
281452,
},
["Pilastri della Luce Interiore"] = {
248102,
281291,
},
["Censura dell'Inquisitore Scarlatto"] = {
248103,
},
["Piazzamento Stendardo dell'Orda"] = {
248105,
},
["Corona Vuota"] = {
248106,
281492,
},
["Maledizione dell'Irrequietezza"] = {
248107,
281493,
},
["Primo dei Morti"] = {
248110,
},
["Mietitore Supremo"] = {
248113,
},
["Specchio di Sangue di Ararat"] = {
248117,
},
["Grande Occhio della Tempesta"] = {
248118,
},
["Gambiere dei Berserker Valarjar"] = {
248120,
},
["Evocazione: Inseguitori delle Rupi"] = {
248136,
},
["Chiaro di Luna Irradiante"] = {
248163,
},
["Forza del Magma"] = {
248168,
470647,
},
["Artiglio Infuocato"] = {
248171,
},
["Dracartiglio del Macello"] = {
248173,
},
["Pergamena dell'Inferno"] = {
248193,
},
["Spaccapietre"] = {
248198,
},
["Falciademoni"] = {
248199,
},
["Naglanello"] = {
248200,
470627,
},
["Armi del Maestro dei Segugi"] = {
248218,
470629,
},
["Cuore del Vuoto"] = {
248296,
},
["Piattaforma di Salto"] = {
361937,
},
["Evocazione: Draco Bronzeo Senza Età"] = {
248240,
},
["Spada Sputafuoco"] = {
248256,
},
["Pugno Sanguinoso"] = {
248257,
470637,
},
["Bottiglia Rotta del Barista"] = {
248260,
},
["Spada del Teschio Forgiato"] = {
248262,
},
["Kris di Zul'serak"] = {
248264,
},
["Tocco Crudele di Timmy"] = {
248265,
},
["Pugno del Dannato"] = {
248266,
},
["Falce della Presenza"] = {
248267,
},
["Lama della Disgrazia"] = {
248269,
},
["Evocazione: Corazza da Guerra Forgialuce"] = {
250436,
},
["Martello Infuocato di Galgann"] = {
248274,
},
["Sputaveleno"] = {
248276,
},
["Daga Uncino"] = {
248277,
},
["Dama d'Alabastro"] = {
248295,
},
["Talismano del Profeta"] = {
248345,
252295,
},
["Impostazione Livello Oggetto"] = {
248384,
248385,
248386,
248387,
254483,
},
["Pergamena dell'Illusione"] = {
248495,
},
["Sembianze di Gral"] = {
248527,
},
["Canzone del Mare"] = {
289971,
},
["Manto degli Echi Arcani"] = {
248779,
},
["Prototype Gravitational Reduction Slippers - Cover"] = {
248872,
},
["Pozione del Potenziamento"] = {
248921,
},
["Olio per Tannatura di Enstraa"] = {
248914,
},
["Truppe di Argus: Recluta Vilcorrotti"] = {
248970,
},
["Truppe di Argus: Recluta Corrotti dal Vuoto"] = {
248972,
},
["Truppe di Argus: Recluta Armata della Luce"] = {
248974,
},
["Dissoluzione Debole"] = {
249115,
},
["Micronax"] = {
249870,
},
["Talismano del Controincantesimo"] = {
250023,
},
["Arsenale: Armi Forgialuce"] = {
250032,
},
["Cannone Tascabile"] = {
250091,
},
["Libro Evocatore dei Morti"] = {
250092,
},
["Tocco di Krag'wa"] = {
250127,
},
["Granata d'Azerite"] = {
282553,
282894,
383675,
},
["Pergamena dell'Illusione: Canaglia"] = {
250337,
},
["Evocazione: Forgialuce"] = {
250531,
},
["Balsamo del Capoclan"] = {
250647,
},
["Animazione Sfera"] = {
255732,
},
["Registrazione Geografia"] = {
250734,
},
["Crog Rigonfio di Sangue"] = {
250735,
},
["Applicazione Balsamo di Sbocciatomba"] = {
250736,
},
["Vuoto Gocciolante"] = {
250765,
250896,
},
["Sussurri di L'ura"] = {
250768,
},
["Utilizzo del Collegamento alla Matrice"] = {
250779,
},
["Pozione Costiera di Cura"] = {
250870,
252384,
},
["Pozione Costiera di Mana"] = {
250871,
252387,
},
["Pozione Costiera del Rinvigorimento"] = {
250872,
252390,
},
["Pozione del Piè Veloce"] = {
250878,
252396,
},
["Richiamo dell'Inseguitore del Vuoto"] = {
250908,
250966,
},
["Pozione dell'Occultamento"] = {
250956,
252402,
},
["Mantello degli Antoran"] = {
251104,
},
["Corazza degli Antoran"] = {
251105,
},
["Spallacci degli Antoran"] = {
251107,
},
["Elmo degli Antoran"] = {
251108,
},
["Gambiere degli Antoran"] = {
251109,
},
["Guanti degli Antoran"] = {
251110,
},
["Pozione della Bruma Marina"] = {
251143,
252399,
},
["Squalo Fantasma"] = {
251191,
},
["Totem del Peschereccio"] = {
251211,
},
["Pozione della Scorza d'Acciaio"] = {
251231,
252336,
},
["Cornucopia di Pesci"] = {
251254,
251258,
},
["Fischietto per Nutrimento Alpaca"] = {
251267,
},
["Obbedienza"] = {
354703,
364927,
},
["Arco Affidabile d'Avvoltoio di Sezahjin"] = {
251288,
},
["Evocazione: Corbyn"] = {
251291,
},
["Smeraldo di Sottoluce"] = {
251315,
},
["Pozione del Sangue Detonante"] = {
251316,
252343,
},
["Bastone del Cavernicolo Gelido"] = {
253085,
},
["Set: Armatura Brunita del Triumvirato"] = {
251449,
},
["Set: Vessillo Intrecciato di Luce del Triumvirato"] = {
251451,
},
["Set: Maglia Inanellata Eccellente del Triumvirato"] = {
251453,
},
["Set: Corazza Feroce Onorata del Triumvirato"] = {
251454,
},
["Assorbimento Forza Vitale"] = {
268180,
},
["Rampino di Sur'jan"] = {
251559,
},
["Bruciatura Totem"] = {
251584,
},
["Pozione di Cura Astrale"] = {
251645,
251646,
251651,
251658,
},
["Totem di Loti"] = {
251685,
},
["Fregio della Grande Armata"] = {
251977,
},
["Innaffiatoio Arrugginito"] = {
251780,
},
["Travestimento da Troll del Sangue"] = {
251811,
},
["Tonico delle Correnti"] = {
251836,
252350,
},
["Tonico degli Abissi Infiniti"] = {
251837,
252353,
},
["Tonico dell'Orizzonte Vasto"] = {
251838,
252356,
},
["Tonico della Risacca"] = {
251839,
252359,
},
["Portali Instabili"] = {
251925,
},
["Nova Gelida"] = {
251940,
},
["Barricata di Fuoco"] = {
251946,
255587,
},
["Forgiato a Martellate"] = {
251949,
251952,
},
["Occhi dei Segugi"] = {
251963,
255768,
255769,
},
["Trasporto Palla di Cannone d'Azerite"] = {
251982,
},
["Scambio Segugi"] = {
252075,
255770,
255771,
},
["Creazione Quintetto"] = {
252089,
},
["Frantumazione del Caos"] = {
252106,
},
["Creazione Travestimento da Troll del Sangue"] = {
252296,
},
["Pozione del Ripristino"] = {
252340,
252753,
},
["Pozione della Morte Nascente"] = {
252346,
269853,
},
["Tintura Infinita del Combattimento Rinnovato"] = {
252363,
265477,
},
["Pietra Alchemica della Sirena"] = {
252370,
},
["Tintura Infinita del Potere Infinitesimale"] = {
252378,
},
["Pietra Alchemica Eruttante"] = {
252381,
},
["Fiasca dell'Inganno di Demitri"] = {
252393,
},
["Forza Oscura"] = {
309620,
},
["Riempimento Borraccia"] = {
252541,
276940,
},
["Distruzione Mucchio"] = {
252718,
},
["Totem di Sumber"] = {
252754,
},
["Vudù Indebolito"] = {
252804,
},
["Concentrazione Radiante"] = {
454558,
463108,
},
["Esilio del Vuoto"] = {
255879,
},
["Calcarovina d'Ametista"] = {
253004,
},
["Calcarovina di Berillo"] = {
253005,
},
["Calcarovina Rugginoso"] = {
253006,
},
["Calcarovina Ceruleo"] = {
253007,
},
["Calcarovina Ombroso"] = {
253008,
},
["Dissacramento Santuario"] = {
253029,
},
["Galoppacaos Impazzito"] = {
253058,
},
["Mastino Tenebroso degli Antoran"] = {
253087,
},
["Mastino Ardente degli Antoran"] = {
253088,
},
["Manta del Mana Vivace"] = {
253106,
},
["Manta del Mana Tremolante"] = {
253107,
},
["Manta del Mana Villucente"] = {
253108,
},
["Manta del Mana Scintillante"] = {
253109,
},
["Parazoccoli Rinforzati di Monelite"] = {
267558,
286016,
},
["Staffe Rinforzate di Monelite"] = {
267560,
},
["Scudo di Tempestacciaio"] = {
253118,
},
["Cinturone Rinforzato"] = {
253119,
332618,
},
["Lama Incantata del Combattente Onorevole"] = {
253144,
253149,
},
["Martello da Forgiatore Khaz'goriano"] = {
253145,
},
["Correttore d'Assetto di Precisione"] = {
253152,
},
["Pugnale di Tempestacciaio"] = {
253158,
},
["Lancia di Tempestacciaio"] = {
253161,
},
["Gambali Foderati di Tempestacciaio Infusi"] = {
253187,
},
["Gambali Foderati di Tempestacciaio Blasonati"] = {
253188,
},
["Cinturone di Tempestacciaio Infuso"] = {
253191,
},
["Cinturone di Tempestacciaio Blasonato"] = {
253192,
},
["Telebomba Gnomesca"] = {
253200,
},
["Khaz'gorian Hammer - Repair"] = {
253201,
},
["Khaz'gorian Hammer - Aura"] = {
253205,
},
["Prototipo del Decimatore Personale"] = {
253242,
},
["Bombardamento della Legione"] = {
255724,
256325,
},
["Vitalità Riverberante"] = {
253258,
},
["Ciclo della Legione"] = {
253259,
},
["Ciclo di Retroazione"] = {
253268,
},
["Chiave di Tarratus"] = {
255924,
},
["Agonia Ristoratrice"] = {
253284,
255980,
},
["Precisione del Sommo Padre"] = {
253285,
255932,
},
["Corruzione di Shatug"] = {
253304,
},
["Fiamme di F'harg"] = {
253305,
},
["Scossa Fulminante"] = {
256067,
},
["Accensione Mine"] = {
253310,
253322,
},
["Eco di Gorshalach"] = {
253326,
},
["Costruzione Diga di Rocciarossa"] = {
253373,
},
["Parola di Guarigione"] = {
278645,
},
["Alamagica Violacea"] = {
253639,
},
["Masticatore Dentebilioso"] = {
253660,
},
["Faucischiave Cremisi"] = {
253661,
},
["Sputacido"] = {
253662,
},
["Ortica di Stagno"] = {
253711,
},
["Camuffamento da Collezionista Drachilingua"] = {
253784,
},
["Minitron"] = {
253788,
},
["Esperimento Scartato"] = {
253790,
},
["Artiglio del Vuoto"] = {
253793,
},
["Tremafauci"] = {
253799,
},
["Cacciatore del Vuoto"] = {
253802,
},
["Sorella della Covata del Crepuscolo"] = {
253805,
},
["Abbraccio del Vuoto"] = {
253807,
295174,
},
["Flusso Vincolato"] = {
253809,
},
["Servitore Senzavolto"] = {
253813,
},
["Principe Zefirian"] = {
253816,
},
["Brezzolo"] = {
253818,
},
["Cambiamento Ombroso"] = {
1290152,
},
["Folgore Rovente"] = {
269891,
},
["Corno da Battaglia della Montagna"] = {
253855,
},
["Riparazione Generatore di Portali"] = {
253871,
},
["Fregio dei Redentori di Argus"] = {
253894,
253895,
1249746,
},
["Fregio dell'Armata della Luce"] = {
253896,
253897,
1249734,
},
["Mastino Ardente"] = {
253916,
},
["Reclusa Cinertela"] = {
253918,
},
["Eruttore"] = {
253924,
},
["Pirochela Infernale"] = {
253925,
},
["Sferzamenti Senzavolto"] = {
253926,
},
["Tentacolo Instabile"] = {
253928,
},
["Amalgama della Distruzione"] = {
253929,
},
["Segnale Argussiano dei Krokul"] = {
253938,
},
["Emettitore del Portale Instabile"] = {
253977,
},
["Nutrimento Re Gnam Gnam"] = {
253998,
},
["Pugnalata Avvelenata"] = {
254011,
},
["Intaglio Barca Giocattolo Vrykul"] = {
254050,
},
["Frantumavile Glorioso"] = {
254069,
},
["Fiasca di Mojo Velenoso"] = {
254104,
},
["Creazione Banchetto Disgustoso"] = {
254105,
},
["Scatola di Entità Corrotte dal Vuoto"] = {
254107,
},
["Piazzamento Banchetto Disgustoso"] = {
254108,
},
["Agente dell'Onnisciente"] = {
254174,
},
["Pergamena della Combustione"] = {
254180,
},
["Pergamena della Purificazione"] = {
254185,
272476,
},
["Scrutatore Ibrido"] = {
254196,
},
["Marsuul Orfano"] = {
254197,
},
["Prole della Luce"] = {
254226,
},
["Glifo - Prole della Luce"] = {
254227,
},
["Genia del Vuoto"] = {
254230,
254234,
},
["Glifo - Genia del Vuoto"] = {
254231,
},
["Glifo - Assoluzione Oscura"] = {
254238,
},
["Assoluzione Oscura"] = {
254237,
},
["Fuoco da Campo Cristallino"] = {
254240,
},
["Marsuul Vilartiglio"] = {
254255,
},
["Frantumavile Benedetto"] = {
254258,
},
["Frantumavile Vendicativo"] = {
254259,
},
["Calcarovina Zoccolotetro"] = {
254260,
},
["Vilpianta Sferzante"] = {
254271,
},
["Pinnaceleste Docile"] = {
254295,
},
["Pinnaceleste Vilafflitto"] = {
254296,
},
["Manifestazione Ghermitrice"] = {
254297,
},
["Larva della Bile Scavatrice"] = {
254298,
},
["Pietra dell'Anima del Demone"] = {
254344,
},
["Tomo Nathrezim della Manipolazione"] = {
254346,
},
["Gemma di Controllo Spaccata di Radinax"] = {
254365,
},
["Guglia della Perfidia"] = {
254376,
},
["Pergamena dell'Eterno Ritorno"] = {
254396,
},
["Microartiglieria Vilscarica"] = {
254397,
},
["Cubo della Scoperta"] = {
254405,
},
["Amuleto d'Addestramento dei Man'ari"] = {
254409,
},
["Briglia del Gran Destriero Valoroso"] = {
254466,
},
["Briglia del Gran Destriero Vendicativo"] = {
254468,
},
["Briglia del Gran Destriero Vigile"] = {
254470,
},
["Briglia del Gran Destriero Dorato"] = {
254476,
},
["Runa Rossa del Potere"] = {
254481,
},
["Runa Blu del Potere"] = {
254485,
},
["Runa Gialla del Potere"] = {
254486,
},
["Lancio Sferaluce"] = {
254503,
},
["Generatore di Barriere"] = {
254513,
},
["Visione dell'Onnisciente"] = {
254533,
},
["Benda Benedetta Superiore"] = {
254535,
},
["Spadaluce Spezzata"] = {
254537,
},
["Irasolare"] = {
254544,
},
["Turbotalbuk"] = {
254545,
},
["Dono del Risoluto"] = {
254584,
},
["Lenza Antica"] = {
254607,
},
["Portale: Locus dell'Osservatore"] = {
254667,
},
["Occhio di Demone Schiacciato"] = {
254670,
},
["Dono del Portaluce"] = {
254706,
},
["Carne di Talbuk Fresca"] = {
254742,
},
["Imp Ribelle"] = {
254749,
},
["Intercettore V.M.S."] = {
254752,
},
["Globo delle Comunicazioni della Legione"] = {
254756,
},
["Uuna"] = {
254763,
},
["Piccone da Minatore dei Krokul"] = {
254767,
},
["Gracchino"] = {
254811,
},
["Piumarina Reale"] = {
254812,
},
["Evocazione: Skipper"] = {
254813,
},
["Formaggio Stagionato"] = {
408036,
},
["Reclutamento Marferreo"] = {
254873,
},
["Incenerimento Effige"] = {
255030,
},
["Erbalismo di Kul Tiras"] = {
255035,
},
["Estrazione di Kul Tiras"] = {
255040,
},
["Scuoiatura di Kul Tiras"] = {
255065,
},
["Rilevamento di Kul Tiras"] = {
255066,
},
["Ritorno Rapido"] = {
255068,
267495,
},
["Artigianato di Kul Tiras"] = {
255070,
},
["Suggello del Colpo Critico"] = {
255071,
255094,
},
["Suggello della Celerità"] = {
255072,
255095,
},
["Suggello della Maestria"] = {
255073,
255096,
},
["Suggello della Versatilità"] = {
255074,
255097,
},
["Patto del Colpo Critico"] = {
255075,
255098,
},
["Patto della Celerità"] = {
255076,
255099,
},
["Patto della Maestria"] = {
255077,
255100,
},
["Patto della Versatilità"] = {
255078,
255101,
},
["Impeto delle Coste"] = {
255103,
255105,
},
["Torrente degli Elementi"] = {
255129,
255131,
},
["Assalto della Burrasca"] = {
255141,
255143,
},
["Dono della Regina"] = {
374546,
},
["F.R.I.T.T.O."] = {
255252,
255394,
},
["Spargipiaga Accelerato"] = {
255319,
},
["Zaino Razzo di Ferriny"] = {
255388,
},
["Spargipiaga Termoaccelerato"] = {
255397,
},
["Granata Organica Ricombinante"] = {
255409,
},
["Distruttore di Tempestacciaio Ben Calibrato"] = {
255459,
},
["Rifugio per Famigli Interdimensionale"] = {
255473,
256084,
},
["Metagerride di Superficie XA-1000"] = {
255491,
256075,
},
["Somministrazione Tonico"] = {
255525,
},
["Fischietto Teschio dei Rastari"] = {
255588,
},
["Detonazione Tonante"] = {
280380,
},
["Tuono Condensato"] = {
255631,
},
["Stallone Marino"] = {
255695,
},
["Devasauro Dorato"] = {
255696,
},
["Tarta"] = {
255702,
},
["Visione Elementale"] = {
255825,
},
["Totem della Nullificazione"] = {
255876,
},
["Utilizzo Antidoto"] = {
255911,
},
["Incantamento Cintura - Proiettore Olografico Orrorifico"] = {
255936,
},
["Incantamento Cintura - Amplificatore Spaziale Personale"] = {
255940,
},
["Veleno dei Cacciatori del Sangue"] = {
256003,
},
["Elettromotivatore per Cavalcature"] = {
256008,
256072,
},
["Aeroscafo Xiwyllag"] = {
256123,
},
["Motore Supercaricato"] = {
256132,
},
["Pozione della Rapidità Fantasmatica"] = {
307501,
},
["Pozione della Purezza Spirituale"] = {
307199,
},
["Riarrangiatore Stilistico Portatile"] = {
256153,
256156,
},
["Birra Chiara del Morto"] = {
256190,
},
["Latte di Capra"] = {
256192,
},
["Latte di Capra in una Tazza a Teschio"] = {
256195,
},
["Codice della Mente Quieta"] = {
256230,
256234,
},
["Tomo della Mente Quieta"] = {
256237,
},
["Carta di Lunacupa Battagliera"] = {
256246,
},
["Vaso Inciso del Misticismo"] = {
256249,
},
["Bastone dell'Alacrità con Laribolo"] = {
256257,
},
["Bastone dell'Intuizione con Diamante Scarlatto"] = {
256260,
},
["Contratto - Ammiragliato dei Marefiero"] = {
256276,
256277,
256434,
},
["Contratto - Ordine delle Braci"] = {
256279,
256280,
256451,
},
["Contratto - Destatempesta"] = {
256282,
256283,
256452,
},
["Contratto - Impero degli Zandalari"] = {
256285,
256286,
256453,
},
["Contratto - Spedizione di Talanji"] = {
256288,
256289,
256455,
},
["Contratto - Voldunai"] = {
256291,
256293,
256456,
},
["Contratto - Cercatori Tortolliani"] = {
256295,
256296,
256459,
},
["Contratto - Campioni di Azeroth"] = {
256298,
256299,
256460,
},
["Runa Vantus - Uldir"] = {
256302,
256303,
256304,
256305,
},
["Pergamena del Rovesciamento"] = {
256310,
},
["Rasatura"] = {
256323,
},
["Campione di Sangue"] = {
256411,
},
["Legaccio"] = {
256465,
262101,
},
["Fede con Ambralume"] = {
256515,
},
["Fede con Occhio di Gufo"] = {
256517,
},
["Fede con Ametista Marina"] = {
256519,
},
["Fede con Quarzo Regale"] = {
256521,
},
["Totem Ghermitore di Anime"] = {
256659,
},
["Focus di Martelgemma"] = {
256703,
},
["Punzecchiamento"] = {
256738,
279508,
},
["Bardatura di Cuoio Grezzo"] = {
256739,
286019,
286021,
},
["Tamburi del Maelstrom"] = {
256740,
},
["Tuta da Immersione di Scaglialucida"] = {
256742,
},
["Casco da Immersione di Scaglialucida"] = {
256745,
},
["Stivali della Tempesta Infusi"] = {
256766,
},
["Stivali della Tempesta Blasonati"] = {
256767,
},
["Gambiere della Tempesta Infuse"] = {
256769,
},
["Gambiere della Tempesta Blasonate"] = {
256770,
},
["Stivali di Scaglianebbiosa Infusi"] = {
256772,
},
["Stivali di Scaglianebbiosa Blasonati"] = {
256773,
},
["Gambiere di Scaglianebbiosa Infuse"] = {
256775,
},
["Gambiere di Scaglianebbiosa Blasonate"] = {
256776,
},
["Paranocche di Scaglianebbiosa"] = {
256781,
},
["Paranocche della Tempesta Induriti"] = {
256784,
},
["Arco Ricurvo delle Spiagge"] = {
256789,
},
["Marchio del Pantheon"] = {
256814,
},
["Marchio di Aggramar"] = {
256815,
},
["Marchio di Aman'thul"] = {
256817,
},
["Marchio di Golganneth"] = {
256819,
},
["Marchio di Eonar"] = {
256822,
},
["Marchio di Khaz'goroth"] = {
256825,
},
["Dardo Rovinoso"] = {
273150,
},
["Pergamena dei Perduti"] = {
256886,
},
["Krolusk Liberato"] = {
256943,
},
["Recisione dello Stomaco"] = {
257035,
},
["Mantello del Mare Profondo Ricamato"] = {
257116,
},
["Guanti del Mare Profondo Infusi"] = {
257120,
},
["Guanti del Mare Profondo Blasonati"] = {
257121,
},
["Brachette del Mare Profondo Infuse"] = {
257123,
},
["Brachette del Mare Profondo Blasonate"] = {
257124,
},
["Borsa del Mare Profondo"] = {
257127,
},
["Borsa del Mare Profondo Ricamata"] = {
257128,
257129,
257130,
},
["Bandiera di Guerra - Spirito della Libertà"] = {
257133,
274827,
},
["Bandiera di Guerra - Difesa a Falange"] = {
257136,
274836,
},
["Bandiera di Guerra - Incoraggiamento alla Rapidità"] = {
257139,
},
["Nutrimento Macao"] = {
257294,
},
["Essenza Risvegliata"] = {
257327,
},
["Guardianima"] = {
274458,
},
["Tiro Lancia Caricata"] = {
257490,
},
["Pappagallo Peculiare di Perculia"] = {
257603,
},
["Fotocamera S.E.L.F.I.E. in Prestito"] = {
257750,
262333,
},
["Idratazione"] = {
1280336,
},
["Frantumavile Forgialuce"] = {
258022,
},
["Bellificato"] = {
258053,
},
["Zoccolo Tonante di Alto Monte"] = {
258060,
},
["Dardo di Spine Soporifero"] = {
258235,
},
["Qui, Ragazzo!"] = {
258242,
},
["Bomba di Spine"] = {
258257,
},
["Repellente Viscoso per Spine"] = {
258278,
},
["Evocazione: Piccola Tika"] = {
274202,
},
["Kill Credit (DNT)"] = {
1227765,
1238464,
1243907,
1243954,
},
["Palla di Neve Ghiacciata"] = {
258342,
},
["Chiave di Primordio"] = {
258417,
},
["Ricordo"] = {
279486,
},
["Acquamarea Infusa"] = {
258638,
},
["Fischietto Militare"] = {
258737,
},
["Manafiera dei Nobili Oscuri"] = {
258845,
},
["Zanna di Gahz'rilla"] = {
258885,
},
["Morso di Serra'kis"] = {
258896,
},
["Uovoso"] = {
258904,
},
["Mano di Antu'sul"] = {
258942,
},
["Squarciasega"] = {
258946,
},
["Talwar dell'Acquascura"] = {
258954,
},
["Mannaia di Ghiotton"] = {
258969,
},
["Sciabola Diabolica"] = {
258976,
},
["Vilspada Sanguinaria"] = {
258981,
},
["Incarico Speciale"] = {
258982,
259025,
259077,
259079,
},
["Guanti Lunghi Taglienti"] = {
258984,
},
["Ascia del Morso dell'Alligatore"] = {
258989,
},
["Artiglio di Celebras"] = {
259003,
},
["Scettro della Principessa Theradras"] = {
259004,
},
["Lama dell'Oscurità Eterna"] = {
259005,
},
["Arco Venefico"] = {
259006,
},
["Pugnale Rabbiafredda"] = {
259007,
},
["Sferza del Satiro"] = {
259008,
},
["Assalto dell'Idra"] = {
259009,
},
["Piazzamento Totem del Vudù di Jangalar"] = {
259041,
},
["Pedaggio Infausto"] = {
259044,
259575,
270149,
279223,
},
["Accensione..."] = {
275677,
},
["Riduzione..."] = {
259144,
},
["Assorbimento Mojo"] = {
259194,
},
["Calcavuoto Malastella"] = {
259202,
},
["Stallone dell'Ammiragliato"] = {
259213,
},
["Stendardo da Battaglia dei Marefiero"] = {
259357,
},
["Sanguine Feather Quill of Lana'thel - Inventory Buff"] = {
259358,
},
["Chele Dominate di Yogg-Saron"] = {
259384,
282121,
},
["Shu-Zen, la Sentinella Divina"] = {
259395,
},
["Banchetto di Bordo"] = {
259409,
259420,
},
["Banchetto Abbondante del Capitano"] = {
259410,
259422,
259423,
},
["Tiramisù di Kul Tiras"] = {
259413,
},
["Cosciotti Glassati"] = {
259416,
},
["Crostatine di Bacche"] = {
259426,
},
["Fritto Misto di Palude"] = {
259429,
},
["Pescegatto Grigliato"] = {
259432,
},
["Lonza Stagionata"] = {
259435,
},
["Pane dei Loa"] = {
259438,
},
["Torta del Marinaio"] = {
259441,
},
["Cumpàsticcio"] = {
259444,
},
["Barracuda Speziato"] = {
259447,
},
["Kris Mareale"] = {
265333,
},
["Segnalatore Abissale"] = {
264859,
},
["Presentazione Paramenti"] = {
259502,
278549,
},
["Risveglio Peone"] = {
268033,
},
["Sigillo"] = {
259527,
},
["Offerta..."] = {
259546,
},
["Scritti del Sacrificio"] = {
259612,
},
["Avatar del Sacrificio"] = {
259664,
},
["Lancio Frutta"] = {
356403,
},
["Saltatore del Pantano Verde"] = {
259740,
},
["Raccoglitore Dolcedorso"] = {
259741,
},
["Fiasca di Fuoco dei Vulpera"] = {
259806,
},
["Evocazione: Ripulitore"] = {
263033,
},
["Evocazione: Winston"] = {
259937,
},
["Rilegatura"] = {
458507,
},
["Rapporto Informativo dell'IR: 7"] = {
260012,
},
["Insetticida per Zecche del Terrore"] = {
260060,
},
["Cavallo Pomellato"] = {
260172,
},
["Gran Destriero Fumoso"] = {
260173,
},
["Mulo da Soma Terrorizzato"] = {
260174,
},
["Mantodorato"] = {
260175,
},
["Follia M.O.J.O."] = {
260277,
},
["Punta della Lancia"] = {
381653,
},
["Tiro Demolitore"] = {
289391,
},
["Sfera della Trasmutazione di Silus"] = {
260385,
},
["Sfera della Trasmutazione di Silas"] = {
260403,
},
["Doppiassalto"] = {
384157,
},
["Istinti Primordiali"] = {
279806,
},
["Evocazione: Totem dell'Invulnerabilità"] = {
260482,
},
["Evocazione: Protezione Sauride"] = {
260485,
},
["Evocazione: Fiamma Eterna"] = {
260486,
},
["Evocazione: Spiriti Sussurranti"] = {
260487,
},
["Non è Azerite!"] = {
260490,
},
["Amuleto con Effige Zandalari"] = {
260593,
},
["Sparizione Globo"] = {
260774,
},
["Occultamento Cespuglio"] = {
260776,
},
["Sciame di Api"] = {
260787,
},
["Sprinkling - Cover Spell"] = {
260851,
},
["Elementale della Posta"] = {
260887,
},
["Tempesta d'Acciaio"] = {
273452,
},
["Credit - Chest Looted"] = {
267259,
},
["Mente Alveare"] = {
261395,
},
["Borsa di Pietre della Trasmutazione"] = {
261416,
261594,
},
["Pozione del Rinvigorimento Spirituale"] = {
307194,
354568,
},
["Basilisco da Guerra Malvagio"] = {
261433,
261434,
},
["Meca-Trucirazzi V2"] = {
261437,
274621,
},
["Straziastreghe"] = {
261479,
},
["Attivazione Raccolta Melma"] = {
261546,
},
["Essenza Coagulata"] = {
278224,
},
["Fischietto di Katy"] = {
261602,
},
["Ubriaco di Miele"] = {
261620,
},
["Lancio Granata Fumogena"] = {
261695,
},
["Mini-Silitide Corazzato"] = {
261755,
},
["Lancio Trappola"] = {
377852,
},
["Furia del Vudù..."] = {
261926,
},
["Pista da Ballo della Prova dello Stile"] = {
261935,
},
["Riflettore della Prova dello Stile"] = {
261938,
},
["Fiamme della Prova dello Stile"] = {
261939,
},
["Veleno di Crog"] = {
261951,
},
["Bavosina"] = {
261981,
},
["Proto-Draco del Gladiatore Terrificante"] = {
262022,
},
["Proto-Draco del Gladiatore Sinistro"] = {
262023,
},
["Proto-Draco del Gladiatore Famigerato"] = {
262024,
},
["Proto-Draco Pallido del Gladiatore"] = {
262025,
},
["Proto-Draco Verde del Gladiatore"] = {
262026,
},
["Proto-Draco del Gladiatore Corrotto"] = {
262027,
},
["Proto-Draco Dorato del Gladiatore"] = {
262028,
},
["Credit - Gun Looted"] = {
262037,
},
["Polvere Illusoria Ricca"] = {
262119,
},
["Polvere Illusoria Leggera"] = {
262120,
},
["Pergamena di Guarigione"] = {
262194,
},
["Stivali delle Sette Leghe"] = {
262195,
},
["Tracciamento Missione"] = {
1221476,
},
["Teletrasporto: Avamposto dei Cercatori"] = {
262312,
},
["Invocatempeste Parziale"] = {
262324,
},
["Percussore Terrestre"] = {
262420,
},
["Set: Divisa della Rovina Mentale"] = {
262431,
},
["Set: Armatura della Malatundra"] = {
262432,
},
["Set: Abiti della Sentinella Cremisi"] = {
262433,
},
["Set: Piastre di Spine Dorate"] = {
262434,
},
["Folgorainsetti"] = {
269305,
},
["Purificazione Corruzione"] = {
262558,
},
["Evocazione: Gemello"] = {
354305,
},
["Sintetizzazione Leggendaria"] = {
262946,
},
["Bacio di Alabile"] = {
262960,
},
["Barriera di Sangue"] = {
329840,
329852,
},
["Dinamite Infusa d'Azerite"] = {
262990,
},
["Torcia Bruciante"] = {
268808,
},
["Manipolatore Titanico"] = {
263088,
},
["Falconeria"] = {
263343,
},
["Raccolta Inchiostro"] = {
263538,
},
["Ripristino Gemma dell'Invocatore Celeste"] = {
263619,
},
["Cornofurente degli Zandalari"] = {
263707,
},
["Dardo per Inoculazione"] = {
263762,
},
["Presenza Intimidatoria"] = {
288641,
},
["Pelle d'Ossidiana"] = {
316651,
},
["Lama Impolverata d'Azerite"] = {
263909,
},
["Turbine Elementale"] = {
263984,
},
["Ascolto della Chiamata"] = {
263987,
},
["Francois"] = {
264001,
},
["Stabilizzazione Elementale del Magma"] = {
264046,
},
["Brutosauro Carovana Possente"] = {
264058,
},
["Pergamena Misteriosa"] = {
265708,
},
["Occhiali da Corgi Troppo Potenti"] = {
264091,
},
["Fascinazione"] = {
279366,
},
["Pergamena della Registrazione"] = {
264149,
},
["A Ritmo"] = {
264198,
},
["Pozione Indebolente"] = {
264217,
},
["Pozione dell'Acume del Combattimento"] = {
264276,
},
["Contrappeso"] = {
286027,
},
["Consumo Totale"] = {
274106,
},
["Pergamena da Guerra dell'Intelletto"] = {
264760,
},
["Pergamena da Guerra dell'Urlo di Battaglia"] = {
264761,
},
["Munizione Incendiaria"] = {
264762,
265099,
},
["Pergamena da Guerra della Fermezza"] = {
264764,
},
["Set: Piastre del Difensore Sha'tari"] = {
264826,
},
["Set: Tenuta Feroce dei Lupi Bianchi"] = {
264835,
},
["Set: Abiti Cerimoniali di Karabor"] = {
264837,
},
["Mirino della Coffa"] = {
264877,
264962,
},
["Raccoglitore Magnetico di Monete"] = {
264894,
},
["Trigger Raimond Conversation"] = {
264914,
},
["Visione del Mojo di Talanji"] = {
264922,
},
["Mirino di Monelite dell'Alacrità"] = {
264959,
264967,
},
["Ascia Ardente"] = {
265000,
},
["Bastone di Boscovespro Nero"] = {
265003,
},
["Archeus"] = {
265025,
},
["Fitolama"] = {
265027,
},
["Lamanera Runica"] = {
265034,
},
["Artiglio dell'Ombromante"] = {
265036,
},
["Ascia Sanguinaria"] = {
265057,
},
["Truceartiglio"] = {
265066,
},
["Minaccia Nera"] = {
265071,
},
["Saettatore"] = {
265072,
},
["Squartatore di Silitide"] = {
265073,
},
["Attrezzo del Disarmo di Shoni"] = {
265078,
},
["Martello della Tempesta del Cavaliere di Grifoni"] = {
265079,
},
["Spada Magistrale di Linken"] = {
265082,
},
["Munizione Gelida"] = {
265095,
265102,
},
["Scettro Magico dell'Incantatore"] = {
265112,
},
["Sfasatore Temporale Instabile"] = {
265116,
283915,
283916,
},
["Modalità Indagine di Earl-E"] = {
265141,
},
["Spadaraldo della Rovina"] = {
265162,
},
["Punta di Darrow"] = {
265174,
},
["Martello Gelaossa"] = {
265176,
},
["Utilizzo Rimedio"] = {
265199,
},
["Martello da Guerra di Platino Scintillante"] = {
265230,
},
["Storcibudella"] = {
265233,
},
["Lamassassina di Hameya"] = {
265234,
},
["Incidicore"] = {
265238,
},
["Quel'Serrar"] = {
265255,
},
["Spada del Velocista"] = {
265266,
},
["Lama dell'Infinito"] = {
265285,
},
["Vis'kag, la Spargisangue Bruciata"] = {
265310,
},
["Quel'Serrar Luccicante"] = {
265317,
},
["Quel'Serrar Brunita"] = {
265327,
},
["Vis'kag, la Spargisangue Temprata"] = {
265331,
},
["Sacrificio Rituale"] = {
279966,
},
["Salice Infrangente"] = {
265408,
},
["Salice Pietrificato"] = {
292824,
},
["Squarciadestino di Manonera"] = {
292975,
},
["Spadone dell'Apocalisse di Manonera"] = {
265416,
},
["Lama Nera di Shahram"] = {
292991,
},
["Salice Gocciolante"] = {
265421,
},
["Tintura del Potere Infinitesimale"] = {
265440,
},
["Serpente Affascinante"] = {
265447,
},
["Credit - Ring Looted"] = {
265457,
},
["Vapori di Rabbia Caustici"] = {
265508,
},
["Somministrazione Antiveleno"] = {
265510,
},
["Target Painter"] = {
265593,
},
["Apertura Gabbia Improvvisata"] = {
265784,
},
["Erbalismo di Zandalar"] = {
267458,
},
["Estrazione di Zandalar"] = {
267482,
},
["Scuoiatura di Zandalar"] = {
267486,
},
["Creazione Aeroscafo Xiwyllag"] = {
265935,
},
["Telaio Rinforzato di Monelite"] = {
265937,
},
["Bende Rituali"] = {
265946,
},
["Tocco d'Oro"] = {
265954,
},
["Tocco del Vudù"] = {
266018,
},
["Ululato Motivante"] = {
266047,
},
["Inseguitore delle Tombe"] = {
266058,
},
["Raptor Zombificato di Zany"] = {
266229,
},
["Lanciafiamme Brevettato degli Acqualorda"] = {
266310,
},
["Albatros Alalimosa"] = {
266925,
},
["Globuli d'Azerite"] = {
266936,
},
["Fiala del Richiamo Olfattivo"] = {
266966,
},
["Mazzo delle Maree"] = {
267081,
276135,
},
["Mazzo delle Burrasche"] = {
267083,
276123,
},
["Mazzo degli Abissi"] = {
267085,
276176,
},
["Mazzo delle Barricate"] = {
267087,
276202,
},
["Piccolo Elementale in Vaso"] = {
267177,
},
["Esplosione Barile Rosso"] = {
267193,
},
["Talismano Calmante"] = {
267224,
},
["Raccolta Pergamena"] = {
403400,
},
["Kua'fon"] = {
267270,
},
["Sussurro di Jani"] = {
267272,
},
["Metalupo dei Mag'har"] = {
267274,
},
["Dado Svelto di Sweete"] = {
274835,
},
["Pietra del Ritorno di Zuldazar"] = {
267381,
},
["Ghiandola Velenifera Nociva"] = {
267402,
},
["Rilevamento di Zandalar"] = {
267490,
},
["Artigianato di Zandalar"] = {
267498,
},
["Consegna Arma"] = {
267594,
326069,
},
["Teletrasporto: Silitus"] = {
267619,
460271,
},
["Velocità Vitale"] = {
267665,
},
["Venti di Guerra"] = {
267671,
},
["Vene d'Azerite"] = {
267683,
},
["Impostazione Mappa Chiave del Potere: Boschetto Cuortetro"] = {
267835,
},
["Impostazione Mappa Chiave del Potere: Forte Corvonero"] = {
267846,
},
["Impostazione Mappa Chiave del Potere: Cattedrale della Notte Eterna"] = {
267847,
},
["Impostazione Mappa Chiave del Potere: Corte delle Stelle"] = {
267848,
},
["Impostazione Mappa Chiave del Potere: Occhio di Azshara"] = {
267849,
},
["Impostazione Mappa Chiave del Potere: Sale del Valore"] = {
267850,
},
["Impostazione Mappa Chiave del Potere: Fauci delle Anime"] = {
267851,
},
["Impostazione Mappa Chiave del Potere: Karazhan Inferiore"] = {
267852,
},
["Impostazione Mappa Chiave del Potere: Karazhan Superiore"] = {
267853,
},
["Impostazione Mappa Chiave del Potere: Seggio del Triumvirato"] = {
267854,
},
["Impostazione Mappa Chiave del Potere: Arcavia"] = {
267855,
},
["Impostazione Mappa Chiave del Potere: Segrete delle Custodi"] = {
267856,
},
["Impostazione Livello Chiave del Potere: 15"] = {
267857,
},
["Impostazione Livello Chiave del Potere: 16"] = {
267858,
},
["Impostazione Livello Chiave del Potere: 17"] = {
267860,
},
["Impostazione Livello Chiave del Potere: 18"] = {
267861,
},
["Impostazione Livello Chiave del Potere: 19"] = {
267862,
},
["Impostazione Livello Chiave del Potere: 20"] = {
267863,
},
["Impostazione Livello Chiave del Potere: 21"] = {
267864,
},
["Impostazione Livello Chiave del Potere: 22"] = {
267865,
},
["Impostazione Livello Chiave del Potere: 23"] = {
267866,
},
["Impostazione Livello Chiave del Potere: 24"] = {
267867,
},
["Impostazione Livello Chiave del Potere: 25"] = {
267868,
},
["Impostazione Livello Chiave del Potere: 26"] = {
267869,
},
["Impostazione Livello Chiave del Potere: 27"] = {
267870,
},
["Impostazione Livello Chiave del Potere: 28"] = {
267871,
},
["Impostazione Livello Chiave del Potere: 29"] = {
267872,
},
["Impostazione Livello Chiave del Potere: 30"] = {
267873,
},
["Sulla Strada"] = {
267879,
},
["Periglio"] = {
267880,
},
["Cura Concentrata"] = {
267882,
},
["Brivido Corroborante"] = {
267884,
},
["Recupero Effimero"] = {
267886,
},
["Portenti Benedetti"] = {
267889,
},
["Crescita Sinergica"] = {
267892,
},
["Cuore di Azeroth"] = {
267913,
268338,
277253,
301991,
302908,
},
["Baccelli di Spore Persistenti"] = {
268035,
},
["Aggiunta Modificatore Chiave del Potere: Tirannia"] = {
268036,
},
["Aggiunta Modificatore Chiave del Potere: Potenziamento"] = {
268037,
},
["Aggiunta Modificatore Chiave del Potere: Sciame"] = {
268038,
},
["Aggiunta Modificatore Chiave del Potere: Eruzione"] = {
268039,
},
["Aggiunta Modificatore Chiave del Potere: Vivacità"] = {
268040,
},
["Aggiunta Modificatore Chiave del Potere: Rabbia"] = {
268041,
},
["Aggiunta Modificatore Chiave del Potere: Necrosi"] = {
268042,
},
["Aggiunta Modificatore Chiave del Potere: Rinforzo"] = {
268049,
},
["Aggiunta Modificatore Chiave del Potere: Atrocità"] = {
268051,
},
["Aggiunta Modificatore Chiave del Potere: Rosso Sangue"] = {
268052,
},
["Aggiunta Modificatore Chiave del Potere: Sisma"] = {
268053,
},
["Aggiunta Modificatore Chiave del Potere: Detonazione"] = {
268055,
},
["Aggiunta Modificatore Chiave del Potere: Esplosione"] = {
268056,
},
["X-P100D"] = {
268128,
},
["Cirripede Salmastro"] = {
268191,
},
["Dono dell'Invocabrezza"] = {
268314,
281651,
},
["Pesca nella Sabbia"] = {
268395,
},
["Cuore Elementale Risonante"] = {
268441,
},
["Pozione Instabile"] = {
284059,
},
["Seme Tempestoso dell'Anziano"] = {
268503,
},
["Ora del Tè!"] = {
268504,
},
["Campane del Vento Burrascoso"] = {
268506,
},
["Patto del Potere"] = {
268507,
},
["Reliquia dei Creatori"] = {
268508,
},
["Picchiata nel Fango"] = {
268526,
},
["Melodia della Sirena"] = {
268512,
},
["Servo Civile"] = {
268514,
},
["Spora del Terrore"] = {
268516,
},
["Alghetta del Primalista"] = {
325687,
},
["Barriera del Suono"] = {
268531,
},
["Nessun Desiderio"] = {
268533,
},
["Campione di Razza"] = {
268535,
},
["Fulmine in Scatola"] = {
268544,
},
["Esposizione"] = {
268546,
1266346,
},
["Orgoglio dei Grifoni"] = {
268550,
},
["Contenitore d'Olio Vivente"] = {
268553,
},
["Vaso di Miele Luminoso"] = {
268557,
},
["Perle Rituali di Rikal"] = {
268566,
},
["Baluardo delle Masse"] = {
268595,
},
["Sguardo del Padrone"] = {
268603,
},
["PH Crit Buff - Nazmir"] = {
268608,
},
["Manipolatore della Potenza"] = {
268610,
},
["Ondata di Vudù"] = {
268617,
},
["Frenesia del Diemetradonte"] = {
268620,
},
["PH Verse Buff - Zuldazar"] = {
268621,
},
["Offerta Dolcetto"] = {
417648,
},
["Prossimo a Morire"] = {
268758,
},
["Cannocchiale del Capitano Fantasma"] = {
268771,
},
["Sangue dei Nemici"] = {
268828,
297969,
297970,
297971,
299039,
},
["Raccolta Latte"] = {
268830,
},
["Navigazione Versatile"] = {
268852,
268879,
},
["Navigazione Rapida"] = {
268894,
268897,
},
["Navigazione Magistrale"] = {
268901,
268903,
},
["Navigazione Mortale"] = {
268907,
268909,
},
["Navigazione Animosa"] = {
268913,
268915,
},
["Balzo Sismico"] = {
435454,
435510,
435729,
435757,
},
["Rete di Lino Spruzzato di Mare"] = {
268965,
},
["Rete di Profondità con Ganci"] = {
268966,
},
["Pozione della Carnificazione"] = {
268985,
},
["Ramo della Maestra della Pira"] = {
268999,
},
["Chiave Universale di Monelite"] = {
269062,
},
["Pergamena dell'Apertura"] = {
280493,
},
["Bomba di Mojo di Bomb-samdi"] = {
269068,
},
["Incantamento Cintura - Scudo al Plasma Miniaturizzato"] = {
269123,
},
["Muschio Stellare In Fiamme"] = {
269229,
271196,
},
["Guanti Lunghi a Piastre del Combattente Onorevole"] = {
269422,
269423,
},
["Stivali a Piastre del Combattente Onorevole"] = {
269425,
269426,
},
["Gambiere Rinforzate a Piastre del Combattente Onorevole"] = {
269446,
269447,
},
["Cintura Foderata a Piastre del Combattente Onorevole"] = {
269449,
269450,
},
["Bracciali Foderati a Piastre del Combattente Onorevole"] = {
269452,
269453,
},
["Scudo del Combattente Onorevole"] = {
269459,
269460,
},
["Sciabola del Combattente Onorevole"] = {
269465,
269466,
},
["Sfondaponte del Combattente Onorevole"] = {
269471,
269472,
},
["Daga del Combattente Onorevole"] = {
269477,
269478,
},
["Arma ad Asta del Combattente Onorevole"] = {
269480,
269481,
},
["Cacciatore di Fluttuole"] = {
277396,
},
["Metamorfosi: Pianta"] = {
269485,
271013,
},
["Stivaletti di Cuoio del Combattente Onorevole"] = {
269517,
269518,
},
["Guanti Lunghi di Cuoio del Combattente Onorevole"] = {
269520,
269521,
},
["Gambiere di Cuoio del Combattente Onorevole"] = {
269523,
269524,
},
["Cintura Foderata di Cuoio del Combattente Onorevole"] = {
269526,
269527,
},
["Bracciali Foderati di Cuoio del Combattente Onorevole"] = {
269529,
269530,
},
["Stivaletti di Maglia del Combattente Onorevole"] = {
269532,
269533,
},
["Guanti Lunghi di Maglia del Combattente Onorevole"] = {
269535,
269536,
},
["Gambiere di Maglia del Combattente Onorevole"] = {
269538,
269539,
},
["Cintura Foderata di Maglia del Combattente Onorevole"] = {
269541,
269542,
},
["Bracciali Foderati di Maglia del Combattente Onorevole"] = {
269544,
269545,
},
["Arco del Combattente Onorevole"] = {
269553,
269554,
},
["Ornamento Magico Piumato"] = {
269558,
},
["Mantello di Raso del Combattente Onorevole"] = {
269597,
269598,
},
["Stivali di Raso del Combattente Onorevole"] = {
269600,
269601,
},
["Mitene di Raso del Combattente Onorevole"] = {
269603,
269604,
},
["Pantaloni di Raso del Combattente Onorevole"] = {
269606,
269607,
},
["Cintura di Raso del Combattente Onorevole"] = {
269609,
269610,
},
["Bracciali di Raso del Combattente Onorevole"] = {
269612,
269613,
},
["Birra della Vigoria"] = {
269621,
},
["Ping Golems"] = {
269705,
},
["Scettro Magico del Combattente Onorevole"] = {
269716,
269719,
},
["PH Crit Buff - Zuldazar 2"] = {
269718,
},
["Ricombinatore del Combattente Onorevole"] = {
269725,
269726,
},
["Distruttore di Tempestacciaio del Combattente Onorevole"] = {
269728,
269729,
},
["Bastone dell'Intuito del Combattente Onorevole"] = {
269735,
269736,
},
["Teschio Intagliato del Combattente Onorevole"] = {
269741,
269742,
},
["Impostazione Mappa Chiave del Potere: Antro di Neltharion"] = {
269876,
},
["Potere Sconfinato di Zem'lan"] = {
269884,
},
["Malevolenza Residua"] = {
269886,
},
["Tempo di Bollitura"] = {
269888,
},
["Bum"] = {
400190,
},
["Hut C Credit"] = {
269962,
},
["Assemblamento Telescopio"] = {
269971,
},
["Bomba di Farina"] = {
270020,
},
["Potenziamento Sfregiato dalla Battaglia"] = {
270058,
317065,
},
["Apertura Ratti"] = {
270163,
},
["Miniaturizzatore"] = {
428792,
},
["Pizza con Ananas"] = {
270372,
},
["Bacca Spinosa"] = {
270395,
},
["Specchio Oscuro"] = {
270413,
},
["Specchio Arcano"] = {
270417,
},
["Mammuceronte da Guerra Malvagio"] = {
270560,
},
["Campione di Azeroth"] = {
280710,
},
["Semina Arboscello di Morso di Akunda"] = {
270585,
},
["Destatempesta"] = {
289354,
},
["Percussione Arcana"] = {
270669,
},
["Teletrasporto: Xibala"] = {
270721,
},
["Gemma dell'Anima del Mistico delle Tele"] = {
270809,
},
["Nautilus di Hadal"] = {
270921,
},
["R.A.D.A.R."] = {
270949,
},
["Robobomba a Grappolo"] = {
271011,
},
["Rapidamorte di Nathanos"] = {
271012,
279403,
},
["Conchiglia dei Sussurri Oscuri"] = {
271072,
},
["Occhio del Macellaio"] = {
271104,
},
["Lustro Dorato"] = {
271107,
},
["Miccia della Maga dell'Ignizione"] = {
271117,
},
["Cannone Tascabile di Kul Tiras"] = {
271190,
},
["Maleficio Maestro"] = {
271249,
},
["Ritorno Sicuro"] = {
271366,
},
["Grosso Pulsante Rosso di Trucirazzi"] = {
271374,
286603,
358833,
},
["Ritorno Rilassato"] = {
271433,
},
["Colpo di Fucile"] = {
271480,
},
["Bambola Vudù Incrostata di Marcio"] = {
271462,
},
["Carapace Cristallino"] = {
271536,
},
["Protezione Ablativa"] = {
271540,
},
["Oasi Scintillante"] = {
271557,
},
["Carillon di Dama Crestabianca"] = {
271631,
271683,
},
["Segugio del Nucleo dei Ferroscuro"] = {
271646,
},
["Lama di Vol'jin"] = {
271795,
275713,
},
["Fusione Argento della Tempesta"] = {
271802,
},
["Occhiali Sintetici AZ3-R1-T3"] = {
272057,
272058,
},
["Visori Meccanici AZ3-R1-T3"] = {
272060,
272061,
},
["Bifocali Bioniche AZ3-R1-T3"] = {
272063,
272064,
},
["Lenti Ortogonali AZ3-R1-T3"] = {
272066,
272067,
},
["Ruggito di Rezan"] = {
272071,
},
["Attenuatore Magico d'Intrusioni"] = {
272126,
},
["Sfera dell'Oblio"] = {
435313,
435854,
436724,
},
["Sblocco"] = {
363810,
},
["Testa di Tongo"] = {
272310,
},
["Sigillo del Fato Implacabile"] = {
363804,
},
["Ira di Zul"] = {
363806,
},
["Estinzione Fiamma"] = {
272332,
},
["Lancio Cipolla"] = {
272442,
},
["Pipistrello Infetto di Sepulcra"] = {
272472,
},
["Bestia dei Fiumi da Guerra Malvagia"] = {
272481,
},
["Tagli Profondi"] = {
272684,
},
["Morsa Seghettata"] = {
272717,
},
["Cittadella Ghiacciata"] = {
272718,
},
["Rovina Putrescente"] = {
272738,
},
["Fascio di Fuocobrado"] = {
272742,
336895,
},
["Destamorte"] = {
272770,
},
["Evocazione: Zampone"] = {
272771,
},
["Evocazione: Capitano Cracker"] = {
272772,
},
["Momento di Quiete"] = {
272775,
},
["Bagliore Penetrante"] = {
272780,
},
["Dialogo Rovente"] = {
272788,
},
["Miscuglio Bollente"] = {
272792,
},
["Essenza Fungina"] = {
272802,
},
["Pugni di Ferro"] = {
272804,
},
["Schianto Assordante"] = {
272824,
},
["Calpestamento dei Deboli"] = {
272836,
},
["Scia di Stelle"] = {
272871,
},
["Acume Devastante"] = {
272891,
},
["Vigore del Vendicatore"] = {
272898,
},
["Fiamme dell'Alacrità"] = {
272932,
},
["Accelerante"] = {
272955,
},
["Ghiaccio Carico"] = {
272968,
},
["Baluardo della Luce"] = {
272976,
},
["Fulmine Vulcanico"] = {
272978,
},
["Piacere del Dolore"] = {
272983,
},
["Acque del Sollievo"] = {
272989,
},
["Innesco Primario"] = {
272992,
},
["Doppia Dose"] = {
273007,
},
["Respiro del Martire"] = {
273027,
},
["Brivido Latente"] = {
273093,
},
["Esperimento Orrido"] = {
273095,
},
["Furia di Rezan"] = {
273790,
429228,
},
["Evocazione: Prole di Merektha"] = {
273159,
},
["Evocazione: Melma Lurida"] = {
273184,
},
["Evocazione: Poda"] = {
273195,
},
["Evocazione: Tenerone"] = {
273215,
},
["Sguardo Furioso"] = {
273231,
},
["Armatura Infernale"] = {
273236,
},
["Totem Ribollente"] = {
273256,
},
["Corno della Val'kyr"] = {
273258,
},
["Annebbiamento Rabbioso"] = {
273262,
},
["Veleno Latente"] = {
273283,
},
["Tecnica dell'Alba"] = {
273291,
},
["Olio di Pesce Aromatico"] = {
273293,
},
["Nel Bene e Nel Male"] = {
273307,
},
["Raccoglitore di Pensieri"] = {
273319,
288340,
},
["Colpo di Genio"] = {
273326,
},
["Nebbie Traboccanti"] = {
273328,
},
["Ferocia Indomabile"] = {
273338,
},
["Istinti Magistrali"] = {
273344,
},
["Presa dell'Inverno"] = {
273346,
},
["Potenza della Luna"] = {
273367,
},
["Vendetta della Notte"] = {
273418,
},
["Evocazione: Rane"] = {
273478,
},
["Distorsione del Coltello"] = {
273488,
},
["Evocazione: Strega Danzante"] = {
273491,
},
["Momento di Compassione"] = {
273513,
},
["Disfatta Inevitabile"] = {
273521,
},
["Fiammata Ombrosa"] = {
273523,
},
["Crog di Grottamarcia"] = {
273541,
},
["Divinità Intrepida"] = {
273553,
},
["Flusso e Riflusso"] = {
273597,
},
["Evocazione: Cucciolo di Cobra Guardiano"] = {
273839,
},
["Cadavere"] = {
388370,
},
["Evocazione: Crog"] = {
274790,
},
["Intrigo Meticoloso"] = {
273682,
},
["Teletrasporto: Boralus"] = {
289284,
},
["Intaglio di Maokka"] = {
273799,
},
["Infusione della Piaga Nascente"] = {
273823,
},
["Segreti del Profondo"] = {
273829,
},
["Trasfusione Sudicia"] = {
273834,
},
["Evocazione: Pollo Vendicativo"] = {
273869,
},
["Vero Nord"] = {
273935,
},
["Spiriti Incoraggiati"] = {
273942,
},
["Vista col Cannocchiale"] = {
273955,
},
["Volontà del Loa"] = {
273975,
},
["Velocità degli Spiriti"] = {
273991,
},
["Sangue di Midollo"] = {
274057,
},
["Contagio Glaciale"] = {
274070,
},
["Morbo Putrido"] = {
274081,
},
["Anello di Faucighiotte"] = {
274086,
},
["Evocazione: Contadibecco"] = {
274145,
},
["Cintura Borchiata di Cornofurente"] = {
274155,
},
["Evocazione: Caramellino"] = {
274353,
},
["Biscotti Appena Sfornati di Marie"] = {
276214,
},
["Evocazione: Spettro Ripristinato"] = {
274380,
},
["Fiammata Solare"] = {
274397,
},
["Furia della Giungla"] = {
274424,
},
["Orologio del Ticchettio Incessante"] = {
274429,
},
["Foglie Autunnali"] = {
274432,
},
["Visione Precisa"] = {
274444,
},
["Frenesia del Berserker"] = {
274472,
},
["Evocazione: Raptor Scheletrico"] = {
274477,
},
["Banana Kajata"] = {
274484,
},
["Pressione Arcana"] = {
274594,
},
["Esperto in Esplosioni"] = {
274596,
},
["Ippogrifo di Teldrassil"] = {
274610,
},
["Ispir-A-Genio"] = {
274644,
},
["Bomba Demolitrice"] = {
274754,
},
["Evocazione: Maschera Tiki Incantata"] = {
274760,
},
["Evocazione: Mummia"] = {
274776,
},
["Incoraggiamento alla Rapidità"] = {
274847,
},
["Ornamento Magico Resiliente"] = {
274973,
},
["Lancia delle Maree degli Zeth'jir"] = {
275042,
},
["Lazo per Alpaca Elettrificato Supersicuro"] = {
275066,
},
["Gemma dell'Acquiescenza"] = {
275089,
},
["Combinazione Frammenti Abissali"] = {
275121,
},
["Fiasca dell'Invisibilità"] = {
275122,
},
["Lancio nel Vuoto"] = {
275265,
},
["Carapace Rigido"] = {
275350,
},
["Piccola Maschera Vudù"] = {
275369,
},
["Calamità a Cascata"] = {
275372,
},
["Eco degli Elementali"] = {
275381,
},
["Potenziale Esplosivo"] = {
275395,
},
["Punto di Rottura"] = {
275425,
},
["Piccolo Casco da Immersione"] = {
275446,
},
["Rivelazioni Divine"] = {
275463,
},
["Luce Interiore"] = {
275477,
},
["Flusso in Crescita"] = {
275488,
},
["Giustizia Indomabile"] = {
275496,
},
["Prova del Vigore"] = {
275529,
},
["Profondità delle Ombre"] = {
275541,
},
["Litania Devota"] = {
275602,
},
["Serpente del Sangue di Nazjatar"] = {
275623,
},
["Colpi Polverizzanti"] = {
275632,
},
["Sussurri dei Dannati"] = {
275722,
},
["Oculare Rivelatore Portatile"] = {
275755,
},
["Pterrordattilo Blu"] = {
275837,
},
["Predapalude Catturato"] = {
275838,
},
["Graffiadune Voldunai"] = {
275840,
},
["Brulicasangue della Spedizione"] = {
275841,
},
["Grifone Fosco dei Crestabianca"] = {
275859,
},
["Placche Rinforzate"] = {
275860,
},
["Guardacoste dei Sacraonda"] = {
275866,
},
["Ricognitore Marittimo dei Marefiero"] = {
275868,
},
["Pronto per Esplodere"] = {
275892,
},
["Lame nell'Ombra"] = {
275896,
},
["Muso di Maiale"] = {
275903,
},
["Artigli Distorti"] = {
275906,
},
["Patto di Bwonsamdi"] = {
364915,
},
["Ululato Echeggiante"] = {
275917,
},
["Abbraccio dei Caduti Oscuri"] = {
275924,
},
["Decadimento Straziante"] = {
275929,
},
["Potere Ribollente"] = {
275934,
},
["Picchi Nebbiosi"] = {
275975,
},
["Fauci di Ferro"] = {
276021,
},
["Tartufo Viola"] = {
276024,
},
["Tartufo Delizioso"] = {
276041,
},
["Marchio del Delfino"] = {
276058,
},
["Glifo - Delfino"] = {
276059,
},
["Filo Avvelenato"] = {
276072,
},
["Marchio del Saltaonde"] = {
276087,
},
["Glifo - Saltaonde"] = {
276088,
},
["Marchio del Volatile Umile"] = {
276120,
},
["Glifo - Volatile Umile"] = {
276121,
},
["Sole dell'Alba"] = {
276152,
},
["Corteccia Rocciosa"] = {
276155,
},
["Applicazione Equipaggiamento"] = {
276177,
276178,
276179,
276180,
276181,
276182,
276183,
276184,
276185,
276186,
276228,
276230,
285840,
285842,
},
["Benedizione delle Acque"] = {
276226,
},
["Pozione di Ristoro"] = {
276263,
},
["Stivali da Salto di Kelsey"] = {
276421,
},
["Stivali da Acqua di Kelsey"] = {
276442,
},
["Rimozione Residuo Abissale"] = {
276654,
},
["Adunata Tempesta"] = {
276674,
},
["8.0 Missions - Troop Unlock - Destroy item Creator - Alliance"] = {
276681,
},
["8.0 Missions - Troop Unlock - Destroy item Creator - Horde"] = {
276682,
},
["Creazione Fenditura del Vuoto"] = {
276689,
},
["Demolizione Barriera"] = {
276769,
},
["Tonico Mistico"] = {
276970,
},
["Calderone Mistico"] = {
276972,
276976,
276977,
},
["Offerta Essenza Ripugnante"] = {
277122,
},
["Rapporto Esplorativo"] = {
277149,
277151,
277152,
277153,
277154,
277157,
277158,
278587,
278589,
278591,
278607,
278610,
278612,
},
["Fregio del Gladiatore"] = {
277182,
345229,
},
["Distintivo del Gladiatore"] = {
277185,
345228,
},
["Emblema del Gladiatore"] = {
277187,
345231,
357596,
},
["Ancora Personale"] = {
277425,
},
["Baa'l"] = {
277461,
},
["Somministrazione Rimedio"] = {
277546,
},
["Set: Paramento dei Saggi delle Maree"] = {
277554,
311272,
},
["Chili di Haw'li"] = {
277572,
},
["Pronto all'Impatto"] = {
277636,
},
["Furia Infinita"] = {
277638,
},
["Onda Sismica"] = {
277639,
},
["Caos Dirompente"] = {
277644,
},
["Mira Ferma"] = {
277651,
},
["Turbinio d'Artigli"] = {
277653,
},
["Traccia di Braci"] = {
277656,
},
["Spiagge Traboccanti"] = {
277658,
},
["Tunnel di Ghiaccio"] = {
277663,
},
["Benedizione di Niuzao"] = {
277665,
},
["Risonanza Ancestrale"] = {
277666,
},
["Calcio Rotante Rapido"] = {
277669,
},
["Folgore delle Sinapsi"] = {
277671,
},
["Incandescenza Irradiante"] = {
277674,
},
["Difesa Prudente"] = {
277675,
},
["Incursione del Brigante"] = {
277676,
},
["Diritto Divino"] = {
277678,
},
["Dono del Perdono"] = {
277680,
},
["Luce Perpetua"] = {
277681,
},
["Apparizioni Adirate"] = {
277682,
},
["14° anniversario di WoW"] = {
277952,
},
["Set d'Armature Giocattolo"] = {
277955,
277956,
},
["Possesso Arpione"] = {
277962,
},
["Plasmazione del Sangue"] = {
278053,
},
["Stivali Razzo"] = {
456028,
},
["Sovraccarico Titanico"] = {
382822,
},
["Inoculazione Anticorpi Mutageni"] = {
278081,
},
["Abilità Critica"] = {
278109,
},
["Siringa dell'Infermità del Sangue"] = {
278112,
},
["Sciabola di Tempestacciaio"] = {
278133,
},
["Corpuscolo Frenetico"] = {
278140,
},
["Regressione Sistematica"] = {
278152,
},
["Potere Persistente"] = {
278154,
},
["Sguardo di Xalzaix"] = {
278158,
},
["Tentacolo Sconfitto di G'huun"] = {
278161,
},
["Schegge di Corteccia"] = {
278227,
},
["Furia del Signore della Foresta"] = {
278231,
},
["Mela Amara"] = {
278234,
},
["Pietra del Ritorno di Babbo Inverno"] = {
278244,
},
["Tempesta di Fogliafina"] = {
278248,
},
["Tempesta Rapace"] = {
278251,
},
["Potenziatore Vibrante"] = {
278260,
},
["Saggezza del Signore della Foresta"] = {
278267,
},
["Forza di Kraulok"] = {
278287,
},
["Mela Marcia"] = {
317252,
},
["Risveglio della Condanna"] = {
278317,
},
["Contaminazione Vile"] = {
471316,
},
["Odio di Sangue"] = {
278356,
},
["Torcia Intrisa di Pece"] = {
278367,
},
["Rimolato"] = {
278376,
},
["Spietatezza Accresciuta"] = {
278831,
},
["Intensità Oscura"] = {
278378,
},
["Tempesta Marina"] = {
278382,
},
["Tempesta Increspante"] = {
278383,
},
["Istinti Senza Scrupoli"] = {
278389,
},
["Rivelatore d'Azerite Improvvisato"] = {
278411,
},
["Arma Runica Eterna"] = {
278479,
},
["Sicario del Gelo"] = {
278480,
},
["Ferite Ulcerose"] = {
278482,
},
["Ossa dei Dannati"] = {
278484,
},
["Ultima Sorpresa"] = {
278489,
},
["Lame Assetate"] = {
278493,
},
["Aliante della Tempesta"] = {
278499,
},
["Occhi della Rabbia"] = {
278500,
},
["Ciclo del Vincolo"] = {
278502,
},
["Scheggia Lunare"] = {
278507,
},
["Lacerazioni Zampillanti"] = {
278509,
},
["Rigenerazione Sanguinaria"] = {
278510,
},
["Ira del Guardiano"] = {
278511,
},
["Salmone di Mezzanotte"] = {
278512,
},
["Alfa del Branco"] = {
278528,
},
["Ricarica Rapida"] = {
278530,
},
["Sopravvivenza nella Selva"] = {
278532,
},
["Da Vicino e Personalmente"] = {
278533,
},
["Scintilla Galvanizzante"] = {
278536,
},
["Eco Esplosiva"] = {
278537,
},
["Incenerimento Duplicativo"] = {
278538,
},
["Mente Infuocata"] = {
278539,
},
["Pietra del Ritorno del Cavaliere Senza Testa"] = {
278559,
},
["Addestramento di Niuzao"] = {
278569,
},
["Movimenti Inafferrabili"] = {
278571,
},
["Spiriti Sollevati"] = {
278576,
},
["Assalti Meridiani"] = {
278580,
},
["Grazia del Giustiziere"] = {
278593,
},
["Distruzione dell'Alba"] = {
278594,
},
["Scudo Crescente"] = {
278605,
},
["Avanguardia Motivante"] = {
278609,
},
["Inquisitore Implacabile"] = {
278617,
337297,
},
["Sermone Sprezzante"] = {
278629,
},
["Luminescenza Persistente"] = {
278643,
},
["Fiamma Sacra"] = {
278655,
},
["Fenice Spettrale"] = {
278656,
},
["Coro della Follia"] = {
278661,
},
["Soffocamento Silenzioso"] = {
278666,
},
["Paradiso Perduto"] = {
278675,
},
["Asso nella Manica"] = {
278676,
},
["Prima Danza"] = {
278681,
},
["Armonia Naturale"] = {
278697,
},
["Chiamata di Wa'mundi"] = {
278712,
},
["Spiriti Zampillanti"] = {
278715,
},
["Inizio Improvviso"] = {
278721,
},
["Richiamo Truce"] = {
278727,
},
["Meteora Demoniaca"] = {
278737,
},
["Conoscenza Proibita"] = {
278738,
},
["Rovina Graduale"] = {
278747,
},
["Inferno Caotico"] = {
278748,
},
["Raffica Avventata"] = {
278758,
},
["Rappresaglia Spietata"] = {
278760,
},
["Fortezza di Ferro"] = {
278765,
},
["Razza del Grande Mare"] = {
278803,
},
["Astuzia del Leone"] = {
278806,
},
["Grazia del Leone"] = {
278815,
},
["Gelo delle Rune"] = {
278859,
},
["Pilone d'Utilità a Carica Manuale"] = {
278869,
},
["Lancio Bicchiere Tiki"] = {
278872,
278879,
},
["Velo Spettrale"] = {
278873,
},
["Antenna Conduttiva"] = {
278874,
},
["Tentacolo Venefico"] = {
278876,
},
["Rugiada Ronzante"] = {
278878,
},
["Petalo Aguzzo"] = {
278880,
},
["Burrasca Imbottigliata"] = {
278897,
},
["Addome di Lucciola"] = {
278903,
},
["Scaglia Spaccapietra"] = {
278907,
},
["Piumaggio di Verovolo"] = {
278908,
},
["Dente Finemente Seghettato"] = {
278911,
},
["Lancio Pesce Palla Luminoso"] = {
278913,
291110,
291112,
291114,
291117,
291119,
},
["Polvere Luccicante"] = {
278917,
339517,
346438,
},
["Destriero di Hearthstone Ardente"] = {
278966,
},
["Medusa Schiumosa"] = {
278979,
},
["Visione Maledetta"] = {
279058,
},
["Barile Bersaglio degli Gnoll"] = {
279063,
},
["Biscotto per Mascotte Spettrale"] = {
279065,
},
["Ritorno del Vincolo Spirituale Logoro"] = {
279066,
},
["Evocazione: Totem di Gruppo"] = {
279072,
},
["Discomedusa"] = {
279073,
},
["Fossa Infuocata di Akunda"] = {
279076,
},
["Affondo Purificante"] = {
279078,
},
["Teschio del Viaggiatore"] = {
279083,
},
["Combustione Animale"] = {
279092,
},
["Lancio Dispositivo Esplosivo"] = {
279100,
},
["Radicus"] = {
279129,
},
["Pozione da Battaglia dell'Intelletto"] = {
279151,
279164,
},
["Pozione da Battaglia dell'Agilità"] = {
279152,
279161,
},
["Pozione da Battaglia della Forza"] = {
279153,
279170,
},
["Pozione da Battaglia della Tempra"] = {
279154,
279167,
},
["Brutus"] = {
279171,
},
["Sport Mortale"] = {
279172,
},
["Anguilla Abissale"] = {
279205,
},
["Calabrone di Brezzamarina"] = {
279206,
},
["Falcone di Corlain"] = {
279207,
},
["Maialino di Drustvar"] = {
279208,
},
["Coniglio Frenetico"] = {
279209,
},
["Saltatore Zannabile"] = {
279210,
},
["Macao Alamaestosa"] = {
279211,
},
["Cane della Prateria Meccanico"] = {
279212,
},
["Cucciolo di Vimini"] = {
279213,
},
["Cornofurente in Miniatura"] = {
279214,
},
["Mordistinchi Zandalari"] = {
279215,
},
["Larva Mangiasangue"] = {
279216,
},
["Tragg il Curioso"] = {
279217,
},
["Piccolo Ben'fon"] = {
279218,
},
["Ranishu Piccolo"] = {
279219,
},
["Figlio di Jani"] = {
279220,
},
["Rana di Palude"] = {
279221,
},
["Malefico Maledetto"] = {
279224,
},
["Cucciolo di Saurolisco"] = {
279225,
},
["Pinzatore d'Acqua Dolce"] = {
279227,
},
["Rana Cremisi"] = {
279228,
},
["Paguro Eremita Incrostato"] = {
279230,
},
["Vespa Pungisabbia"] = {
279231,
},
["Cou'pa"] = {
279232,
},
["Pianta Sferzante Carnivora"] = {
279233,
},
["Azeriti"] = {
279234,
},
["Fianchi d'Argento"] = {
279266,
},
["Mascella"] = {
279268,
},
["Affascinante"] = {
279270,
},
["[DNT] Kill Credit"] = {
315139,
320384,
321418,
321730,
321733,
385080,
432324,
432325,
433943,
446511,
459811,
460383,
460413,
463245,
463261,
464466,
464625,
464689,
464958,
465088,
465090,
465092,
465132,
465135,
465141,
465146,
468705,
474280,
1246148,
1273041,
1311702,
},
["[DNT] Cancel Aura"] = {
1235598,
},
["Brutosauro Nutrito con Crostata"] = {
279312,
},
["+20 Competenza in Ingegneria di Kul Tiras"] = {
279347,
},
["Assistente Digitale"] = {
279359,
},
["Guantino Perfettino"] = {
279361,
},
["Bomba di Sporonite"] = {
279367,
},
["Goccia di Azerite"] = {
279365,
},
["Rana Meccanizzata"] = {
279368,
},
["Tarantola Gigante"] = {
279371,
},
["Cobra Reale"] = {
279372,
},
["Armatura di Scarti dei Vulpera"] = {
279407,
},
["Stendardo da Battaglia dei Voldunai"] = {
279408,
},
["Taglio del Macellaio"] = {
279426,
},
["Platisauro Perduto"] = {
279433,
},
["Cucciolo di Crog"] = {
279435,
},
["Quest Launch"] = {
279445,
279446,
279497,
285877,
285965,
},
["Zampafalce del Conquistatore"] = {
279454,
},
["Mustang delle Alture"] = {
279456,
},
["Mustang delle Alture Addomesticato"] = {
279457,
},
["Vendicatore del Crepuscolo"] = {
279466,
},
["Saltabaratri Cornosaldo"] = {
279467,
},
["Segugio Eterno di Qinsho"] = {
279469,
},
["Cornofurente Pallido"] = {
279474,
},
["Rete-matica 5000"] = {
279490,
},
["Nebbia del Sangue"] = {
279524,
},
["Manto a Strati"] = {
279552,
},
["Raptor Albino Rapido"] = {
279569,
},
["Zecca del Terrore Succhiasangue"] = {
279576,
},
["Asinello"] = {
279608,
},
["Strappateschi"] = {
279611,
},
["Ragnetto Peloso"] = {
279631,
},
["Linfina Aldrusiana"] = {
279638,
},
["Spirito Vivace"] = {
279642,
},
["Ondulavuoto"] = {
279643,
},
["Globo Titanico Piccino"] = {
279657,
},
["Crostino"] = {
279686,
},
["Puntatore Laser"] = {
279704,
},
["Pigolafuria"] = {
279723,
},
["Pennamarcia"] = {
279724,
},
["Essenza delle Evocazioni"] = {
279740,
279758,
279764,
279792,
},
["Pergamena del Richiamo Lussuoso"] = {
279741,
},
["Verità Interiore"] = {
279742,
},
["Topo Robot"] = {
279765,
},
["Cura della Selva"] = {
279778,
},
["Potenziale Igneo"] = {
279829,
},
["Impatto Anomalo"] = {
279867,
},
["Alafuriosa Scorzasecca"] = {
279868,
},
["Comandante Supremo"] = {
279878,
},
["Rapidità di Torga"] = {
279882,
},
["Bengala Detonante"] = {
279909,
},
["Colpo di Palmo Aperto"] = {
279918,
},
["Legame Terrestre"] = {
279926,
},
["Fozrolino"] = {
279929,
},
["Squaccolo"] = {
279930,
},
["Copertura del Braciere"] = {
279934,
},
["Ventre Infetto"] = {
279963,
},
["Maschera della Lega dei Tagliagole"] = {
279983,
},
["Lancio Sassolino Divertente Magico"] = {
279989,
},
["Maledizione delle Frangicuore"] = {
279997,
},
["Ghermitore di Anime dei Drust"] = {
280007,
},
["Brutosauro Nutrito con Anguria Primitiva"] = {
280050,
},
["Brutosauro Nutrito con Serpente su un Bastone"] = {
280051,
},
["Rinfrescante di Rabbiafredda"] = {
280053,
},
["Placcatura Forgiata nelle Profondità"] = {
280058,
},
["Placcatura dei Roccianera"] = {
280059,
},
["Portabene di Peli di Ratto"] = {
280064,
},
["Talismano del Coniglio"] = {
280065,
},
["Cola di Zampaflorida"] = {
280070,
},
["Barretta di Semi"] = {
280071,
},
["Gomma alla Menta"] = {
280073,
},
["Patatine \"Salutari\""] = {
280074,
},
["Armatura Non Forgiata"] = {
280080,
},
["Gong degli Scorzasecca"] = {
280084,
},
["Cannocchiale Ingegneristico"] = {
280091,
},
["Tracciamento Bandiera"] = {
280114,
1298345,
1320592,
},
["Costume da Kovork"] = {
280121,
},
["Maschera di Molok"] = {
280133,
},
["Birra di Vampafiamma"] = {
280134,
},
["Bombo"] = {
280157,
},
["Piccola Torre d'Assedio"] = {
280185,
},
["Piccola Macchina da Guerra"] = {
280188,
},
["Torre d'Assedio Giocattolo"] = {
280190,
},
["Macchina da Guerra Giocattolo"] = {
280196,
},
["Malowurstel delle Frangicuore"] = {
280276,
280282,
},
["Pugnalata alla Schiena"] = {
280284,
},
["Tamburo Rituale di Trincabudella"] = {
280308,
},
["Creazione Cucciolo di Vimini"] = {
280310,
},
["Cucciolo di Squamalume"] = {
280331,
},
["Scavatore Pietrasangue"] = {
280332,
},
["Piccolo di Fiancomuschiato"] = {
280334,
},
["Cucciolo di Gusciosalmastro"] = {
280335,
},
["Cucciolo di Kunchong"] = {
280336,
},
["Sfrecciaonde Lucefredda"] = {
280337,
},
["Succhiasangue Voru'kar"] = {
280338,
},
["Rito del Sangue"] = {
280407,
},
["Incitamento del Branco"] = {
280410,
},
["Sabbie Vorticanti"] = {
280429,
},
["Archivio dei Titani"] = {
280555,
},
["Matrice Laser"] = {
280559,
},
["Gloria in Battaglia"] = {
280577,
},
["Furia di Rappresaglia"] = {
280579,
},
["Vigore Combinato"] = {
280580,
},
["Volontà Collettiva"] = {
280581,
},
["Focus del Campo di Battaglia"] = {
280582,
},
["Risolutezza di Sylvanas"] = {
280598,
},
["Controllo Unicità"] = {
280608,
352230,
},
["Ranocchia a Molla"] = {
280617,
},
["Trincasangue Rigonfio"] = {
280618,
},
["Sgusciolo"] = {
280619,
},
["Vigore del Liberatore"] = {
280623,
},
["Ultimo Dono"] = {
280624,
},
["Uniti si Vince"] = {
280625,
},
["Combattere Uniti"] = {
280626,
},
["Precisione del Campo di Battaglia"] = {
280627,
},
["Devozione di Anduin"] = {
280628,
},
["Candela di Cera per Baffi"] = {
280632,
},
["Secchiello"] = {
280727,
},
["Ser Taglietto"] = {
280728,
},
["Vilartiglio Furioso"] = {
280729,
},
["Corsiero Cuore Puro"] = {
280730,
},
["Stendardo di Guerra dell'Eroe di Orgrimmar"] = {
280827,
},
["Stendardo di Guerra del Campione di Roccavento"] = {
280828,
},
["Corsiero Prestigioso Forgiato nel Sangue"] = {
281044,
},
["Vessillo Glorioso"] = {
281194,
},
["Ambasciatore Ogre"] = {
281266,
},
["Travestimento da Trogg"] = {
281298,
},
["Hozen Tutt'Intorno"] = {
281302,
},
["Maschera da Scimmia Scheletrica"] = {
281303,
},
["Ammiratore"] = {
281372,
},
["Teletrasporto: Dazar'alor"] = {
289283,
},
["Miglioramento Processo"] = {
281543,
281797,
},
["Sguardo Indagatore di Landoi"] = {
281544,
},
["Gran Collezione della Folgore di Faglia"] = {
281547,
},
["Carro dei Morti"] = {
281554,
},
["Aggiunta"] = {
456535,
456550,
456551,
456552,
456553,
456554,
456555,
456556,
456557,
456558,
456559,
456560,
456561,
456957,
456958,
456959,
456960,
456962,
456963,
456965,
456966,
456967,
456969,
456970,
456971,
456972,
456979,
456980,
456981,
456982,
456983,
456984,
456987,
456988,
456989,
456990,
456991,
456993,
456994,
456995,
456996,
456997,
456998,
456999,
457001,
457002,
457003,
457004,
457005,
457006,
457007,
457008,
464659,
464725,
464726,
464727,
474559,
474561,
474562,
474563,
474572,
474573,
474574,
474576,
474577,
474578,
474579,
474580,
474581,
474582,
474583,
474584,
474585,
474586,
474587,
474588,
474589,
474590,
474591,
474592,
474593,
474594,
474595,
474596,
474599,
474600,
474601,
474605,
474606,
474607,
474608,
474609,
474610,
474611,
474612,
474613,
474614,
474615,
474616,
474617,
474618,
474619,
474620,
474621,
474622,
474623,
474624,
474625,
474626,
474627,
474628,
474629,
1224959,
1224961,
1224962,
1224963,
1224964,
1224965,
1224967,
1224968,
1224970,
1224972,
1224973,
1224974,
1224978,
1224979,
1224981,
1224982,
1224983,
1224985,
1224988,
1224989,
1224990,
1224991,
1224993,
1224994,
1224995,
1224996,
1224998,
1225000,
1225001,
1225061,
1225062,
1225063,
1225064,
1225065,
1225066,
1225067,
1225068,
1225069,
1225070,
1225072,
1225073,
1225076,
1225077,
1225079,
1225080,
1225081,
1225082,
1225083,
1225084,
1225085,
1225087,
1225088,
1225089,
1225090,
1225091,
1225092,
1225093,
1248523,
1248525,
1248526,
1248527,
1248529,
1248531,
1248532,
1248551,
1248552,
1248553,
1248554,
1248555,
1248556,
1248557,
1248558,
1248559,
1248560,
1248561,
1248562,
1248564,
1248565,
1248566,
1248577,
1248578,
1248579,
1248580,
1248581,
1248582,
1248583,
1248584,
1248585,
1248586,
1248587,
1248588,
1248589,
1248590,
1248591,
1248592,
1248593,
1248594,
1261812,
1261816,
1261817,
1261818,
1262069,
1262070,
1262071,
1262072,
1262113,
1262186,
1262188,
1262189,
1262268,
1262270,
1262271,
1262272,
1288603,
1288604,
1288605,
1288606,
1288609,
1288610,
1288611,
1288612,
1288613,
1288614,
1288615,
1288616,
1288617,
1288618,
1288619,
1288620,
1314571,
1314982,
1315161,
1315163,
1315173,
1315184,
1315186,
1315188,
},
["Torre Senza Cima"] = {
281613,
},
["Taglio di Morte"] = {
281712,
},
["Bile Vile"] = {
281720,
},
["Bastone Brezzamarina"] = {
281723,
},
["Guanti Bianchi del Capitano"] = {
281725,
},
["Cinturone di Catena d'Ancora"] = {
281726,
},
["Irrequietezza"] = {
281735,
},
["Ventisaldi"] = {
281841,
},
["Fiera da Guerra Malvagia Nera"] = {
281887,
},
["Fiera da Guerra Malvagia Bianca"] = {
281888,
},
["Destriero d'Ossa Malvagio Bianco"] = {
281889,
},
["Destriero d'Ossa Malvagio Nero"] = {
281890,
},
["Pesce Segreto"] = {
281910,
},
["BOOM-O-MATIC 9000"] = {
377680,
},
["Dono del Vento"] = {
288304,
},
["Infiltrazione"] = {
282119,
},
["Bracciali di Raso del Combattente Sinistro"] = {
282165,
282166,
},
["Cintura di Raso del Combattente Sinistro"] = {
282169,
282170,
},
["Pantaloni di Raso del Combattente Sinistro"] = {
282176,
282177,
},
["Mitene di Raso del Combattente Sinistro"] = {
282192,
282193,
},
["Stivali di Raso del Combattente Sinistro"] = {
282195,
282196,
},
["Mantello di Raso del Combattente Sinistro"] = {
282275,
282276,
},
["Arco del Combattente Sinistro"] = {
282278,
282281,
},
["Bracciali Foderati di Maglia del Combattente Sinistro"] = {
282288,
282289,
},
["Cintura Foderata di Maglia del Combattente Sinistro"] = {
282291,
282292,
},
["Gambiere di Maglia del Combattente Sinistro"] = {
282303,
282305,
},
["Guanti Lunghi di Maglia del Combattente Sinistro"] = {
282307,
282308,
},
["Stivaletti di Maglia del Combattente Sinistro"] = {
282310,
282311,
},
["Bracciali Foderati di Cuoio del Combattente Sinistro"] = {
282313,
282314,
},
["Cintura Foderata di Cuoio del Combattente Sinistro"] = {
282319,
282320,
},
["Gambiere di Cuoio del Combattente Sinistro"] = {
282322,
282323,
},
["Guanti Lunghi di Cuoio del Combattente Sinistro"] = {
282325,
282326,
},
["Stivaletti di Cuoio del Combattente Sinistro"] = {
282328,
282329,
},
["Bastone dell'Intuito del Combattente Sinistro"] = {
282344,
282345,
},
["Evocazione: Robobombe a Miccia Corta"] = {
282460,
},
["Ora della Riparazione"] = {
282473,
},
["Evocazione: Manichino d'Allenamento Ultr4-Potenziato"] = {
282485,
},
["Evocazione: Ultr4-S3nt1n3114 vX8.0"] = {
282519,
},
["Idea!"] = {
298196,
298221,
},
["Destriero di Kul Tiras"] = {
282682,
},
["Scudo Ombroso"] = {
295271,
},
["Verga Runica di Iwen"] = {
282748,
287494,
},
["Detenzione del Profondo"] = {
292650,
},
["Abbraccio Oceanico"] = {
282788,
},
["Pelle di Naga"] = {
298441,
298442,
300789,
},
["Placcatura in Platino"] = {
299869,
},
["Teschio Intagliato del Combattente Sinistro"] = {
282804,
282805,
},
["Ricombinatore del Combattente Sinistro"] = {
282807,
282808,
},
["Distruttore di Tempestacciaio del Combattente Sinistro"] = {
282810,
282811,
},
["Scettro Magico del Combattente Sinistro"] = {
282855,
282857,
},
["Arma ad Asta del Combattente Sinistro"] = {
282860,
282861,
},
["Daga del Combattente Sinistro"] = {
282863,
282864,
},
["Lama Incantata del Combattente Sinistro"] = {
282866,
282867,
},
["Sfondaponte del Combattente Sinistro"] = {
282869,
282870,
},
["Sciabola del Combattente Sinistro"] = {
282872,
282873,
},
["Scudo del Combattente Sinistro"] = {
282878,
282879,
},
["Bracciali Foderati a Piastre del Combattente Sinistro"] = {
283237,
283238,
},
["Esempio"] = {
282930,
},
["Modulo Ultr4 - Manichino d'Allenamento"] = {
283094,
},
["Modulo Ultr4 - Robobombe a Miccia Corta"] = {
283098,
},
["Modulo Ultr4 - Ultr4-S3nt1n3114 vX8.0"] = {
283100,
},
["Testa di Tridente"] = {
283101,
},
["Impugnatura di Tridente"] = {
283102,
},
["Cintura Foderata a Piastre del Combattente Sinistro"] = {
283240,
283241,
},
["Gambiere Rinforzate a Piastre del Combattente Sinistro"] = {
283243,
283244,
},
["Guanti Lunghi a Piastre del Combattente Sinistro"] = {
283247,
283248,
},
["Stivali a Piastre del Combattente Sinistro"] = {
283250,
283251,
},
["Evocazione: Cartello"] = {
283455,
291486,
},
["Lancio Panino di Frutti di Ibisco"] = {
283511,
},
["Cavallo Gonfiabile"] = {
283740,
},
["Murloc Gonfiabile"] = {
283741,
},
["Lupo Gonfiabile"] = {
283744,
},
["Piano di Fuga di Rhan'ka"] = {
283910,
},
["Scossa!"] = {
456414,
},
["Bicchiere di Vino"] = {
1264653,
},
["Accordo di Bwonsamdi"] = {
288186,
},
["Contratto - VII Legione"] = {
284275,
284293,
284294,
},
["Contratto - Brigata dell'Onore"] = {
284277,
284296,
284297,
},
["Parole di Akunda"] = {
284357,
},
["Raccolta Anime"] = {
284447,
},
["Trappola con Ciocco di Legno Duro"] = {
284729,
},
["Reclamo Avamposto"] = {
284919,
284920,
284921,
284922,
284923,
284924,
284925,
284926,
284927,
284928,
284929,
284930,
284932,
},
["Dono di N'zoth"] = {
295689,
},
["Brachette del Mare Profondo Irrobustite"] = {
285085,
},
["Guanti del Mare Profondo Irrobustiti"] = {
285086,
},
["Stivali di Scaglianebbiosa Irrobustiti"] = {
285087,
},
["Gambiere Rinforzate di Scaglianebbiosa Irrobustite"] = {
285088,
},
["Cinturone di Tempestacciaio Irrobustito"] = {
285089,
},
["Gambali Foderati di Tempestacciaio Irrobustiti"] = {
285090,
},
["Stivali della Tempesta Irrobustiti"] = {
285091,
},
["Gambiere della Tempesta Irrobustite"] = {
285092,
},
["Brachette del Mare Profondo Temprate"] = {
285093,
},
["Guanti del Mare Profondo Temprati"] = {
285094,
},
["Stivali di Scaglianebbiosa Temprati"] = {
285095,
},
["Gambiere Rinforzate di Scaglianebbiosa Temprate"] = {
285096,
},
["Cinturone di Tempestacciaio Temprato"] = {
285097,
},
["Gambali Foderati di Tempestacciaio Temprati"] = {
285098,
},
["Stivali della Tempesta Temprati"] = {
285099,
},
["Gambiere della Tempesta Temprate"] = {
285100,
},
["Pozione Umanizzante"] = {
285343,
},
["Fanatico delle Camicie"] = {
285357,
},
["Pietra del Ritorno dell'Anziano della Luna"] = {
285362,
},
["Pietra del Ritorno Amorosa di Stupìdo"] = {
285424,
},
["Scossa Tonante"] = {
285469,
},
["Flusso Congelato"] = {
285471,
},
["Impeto di Kaja'mite"] = {
285475,
},
["Ferocia degli Skrog"] = {
285482,
},
["Vigore degli Zannanera"] = {
285489,
},
["Toccato dalla Luna"] = {
285495,
},
["Orgoglio dei Gurubashi"] = {
285499,
},
["Parte Anteriore del Costume da Drago Blu"] = {
285519,
},
["Parte Anteriore del Costume da Drago Verde"] = {
285520,
},
["Corpo del Costume da Drago Blu"] = {
285521,
},
["Corpo del Costume da Drago Verde"] = {
285522,
},
["Parte Posteriore del Costume da Drago Blu"] = {
285523,
},
["Parte Posteriore del Costume da Drago Verde"] = {
285524,
},
["Bile Corrosiva"] = {
1292185,
},
["Runa Vantus - Battaglia di Dazar'alor"] = {
285591,
285639,
285640,
285641,
},
["Maschera Tiki Incantata"] = {
285644,
},
["Esca di Aringhe Rosse"] = {
285706,
},
["Frammento di Vesara"] = {
285730,
},
["Tarantola di Crestarossa"] = {
285843,
},
["Potenziamento Avamposto"] = {
285881,
285962,
286355,
286412,
286668,
286756,
},
["Runa Vantus - Crogiolo delle Tempeste"] = {
285902,
285925,
285926,
285927,
},
["Sapore Fiero"] = {
285958,
},
["Pietra del Ritorno del Vero Gentiluovo"] = {
286031,
},
["Banchetto Insanguinato"] = {
286050,
287110,
287112,
},
["Ombre Replicanti"] = {
286121,
},
["Calibrazione"] = {
286178,
},
["Ingrossamento"] = {
286559,
},
["Decreto della Luce"] = {
286229,
},
["Mantella Consumata"] = {
286277,
},
["Pietra del Ritorno del Mangiatore di Fuoco"] = {
286331,
},
["Salvaguardia del Gladiatore"] = {
286341,
},
["Maledizione del Gladiatore"] = {
286349,
305251,
305252,
},
["Pietra del Ritorno del Festaiolo della Festa della Birra"] = {
286353,
},
["Potenza Empirea"] = {
286390,
},
["Portale Interdimensionale per Mascotte"] = {
286438,
},
["Meccanantola"] = {
286472,
286478,
286514,
},
["Piumotto"] = {
286474,
},
["Cucciolo di Sauro del Tuono"] = {
286482,
},
["Figlio di Pa'ku"] = {
286483,
},
["Prole di Krag'wa"] = {
286484,
},
["Evocazione: Ancella Nera della Birra"] = {
286542,
},
["Niente di Personale"] = {
286573,
},
["Scarafaggio Meccanico"] = {
286574,
},
["Ratto Contaminato"] = {
286576,
},
["Evocazione: Ancella della Birra"] = {
286577,
},
["Allarm-o-Cane"] = {
286582,
},
["Danza di Chi-Ji"] = {
286585,
},
["Minicarroragno Gnomesco"] = {
286790,
},
["Catene Infernali"] = {
286832,
},
["Spettro di Vimini"] = {
286837,
},
["Focus Risonante"] = {
374543,
},
["Bifocali Bioniche SP1-R1-71CH3"] = {
286865,
},
["Bifocali Bioniche SP1-R1-71CH3 Caricate"] = {
286866,
},
["Visori Meccanici SP1-R1-71C1"] = {
286868,
},
["Visori Meccanici SP1-R1-71C1 Caricati"] = {
286869,
},
["Lenti Ortogonali SP1-R1-71CH3"] = {
286871,
},
["Lenti Ortogonali SP1-R1-71CH3 Caricate"] = {
286872,
},
["Occhiali Sintetici SP1-R1-71C1"] = {
286874,
},
["Occhiali Sintetici SP1-R1-71C1 Caricati"] = {
286875,
},
["Pietra Alchemica Spiritica"] = {
286922,
},
["Pietra Alchemica Eterna"] = {
286923,
},
["Tuono Tettonico"] = {
286949,
},
["Contrabbandiere"] = {
287028,
287113,
},
["Ri-Ricombinatore"] = {
287052,
},
["Furia di Xuen"] = {
287055,
440837,
},
["Invocazione Bieca"] = {
287059,
},
["Fischietto della Brigata di Cittadini"] = {
287080,
},
["Conseguenze Infauste"] = {
287093,
},
["Riparazioni d'Emergenza"] = {
291077,
},
["Convinzione Virtuosa"] = {
287126,
},
["Raccolta Anticipata"] = {
287251,
},
["Barlume di Luce"] = {
287268,
},
["Indignazione di Alagelida"] = {
287283,
},
["Cristallo di Mana Recuperato"] = {
287287,
},
["Cambio della Marea"] = {
287300,
},
["Promessa di Salvezza"] = {
287336,
},
["Rivelazione Improvvisa"] = {
287355,
},
["Bastione del Vigore"] = {
287377,
},
["Pozione dell'Occhio Rivelatore"] = {
287443,
287448,
287449,
},
["Ombra di Elune"] = {
287467,
},
["Pacco di Esplosivi"] = {
290190,
},
["Protezione Avvolgente"] = {
287568,
287603,
},
["Baluardo degli Antichi"] = {
287604,
},
["Aspirizzatore d'Azerite"] = {
287634,
},
["Misture dello Speziale"] = {
287631,
},
["Schegge del Caos"] = {
287637,
},
["Lame Echeggianti"] = {
287649,
},
["Per il Dio del Sangue!"] = {
287688,
},
["Stratagemma Superiore"] = {
287699,
},
["Tiri Crescenti"] = {
287707,
336867,
},
["Morte Rifiutata"] = {
287717,
},
["Protezione Empirea"] = {
287729,
},
["Furia di Tuonelaar"] = {
287768,
},
["Pulsazione Arcanica"] = {
287773,
},
["Talismano dell'Ankh Antico"] = {
287774,
},
["Utilizzo Sparafuoco Improvvisato"] = {
287816,
},
["Combattimento o Fuga"] = {
287818,
},
["Terrore della Mente"] = {
287822,
},
["Infusione Segreta"] = {
287829,
},
["V.I.G.O.R.E. Ingaggiato"] = {
287915,
},
["Sovraccarico Oscillante"] = {
287917,
},
["Balsamo della Natura"] = {
287938,
},
["Scattino"] = {
287997,
},
["Specchio del Destino Intrecciato"] = {
287999,
},
["Tanzil"] = {
288009,
},
["Barriera di Diamanti"] = {
288034,
},
["Pane Dolce Selvaggio"] = {
288029,
},
["Bistecca Marinata e Patate"] = {
288033,
},
["Elementale Eruttante"] = {
288046,
},
["Pappagallo Appropriato"] = {
288054,
},
["Ferocia Sfrenata"] = {
288056,
},
["Acciaio Freddo, Sangue Caldo"] = {
288080,
},
["Rapidità di Pensiero"] = {
288121,
},
["R.A.B.B.I.A."] = {
288173,
},
["Impostazione Livello Chiave del Potere: 14"] = {
288227,
},
["Impostazione Livello Chiave del Potere: 13"] = {
288228,
},
["Impostazione Livello Chiave del Potere: 12"] = {
288229,
},
["Impostazione Livello Chiave del Potere: 11"] = {
288230,
},
["Impostazione Livello Chiave del Potere: 10"] = {
288231,
},
["Impostazione Mappa Chiave del Potere: Atal'dazar"] = {
288235,
},
["Impostazione Mappa Chiave del Potere: Covo della Libertà"] = {
288237,
},
["Impostazione Mappa Chiave del Potere: Requie dei Re"] = {
288239,
},
["Impostazione Mappa Chiave del Potere: Santuario della Tempesta"] = {
288241,
},
["Impostazione Mappa Chiave del Potere: Assedio di Boralus"] = {
288242,
},
["Impostazione Mappa Chiave del Potere: Tempio di Sethraliss"] = {
288243,
},
["Impostazione Mappa Chiave del Potere: Vena Madre"] = {
288244,
},
["Impostazione Mappa Chiave del Potere: Grottamarcia"] = {
288246,
},
["Impostazione Mappa Chiave del Potere: Tol Dagor"] = {
288247,
},
["Impostazione Mappa Chiave del Potere: Maniero dei Crestabianca"] = {
288248,
},
["Aggiunta Modificatore Chiave del Potere: Infestazione"] = {
288250,
},
["Invocazione: Yu'lon"] = {
289521,
},
["Artiglio Affilato di Kimbul"] = {
288328,
},
["Magus dei Morti"] = {
288417,
},
["Zampanera"] = {
288438,
},
["Sentinella di Rivafosca"] = {
288486,
},
["Chimera di Valtetra"] = {
288495,
},
["Kodo Spaventato"] = {
288499,
},
["Fiera della Notte Ombrosa"] = {
288503,
},
["Fiera della Notte dei Kaldorei"] = {
288505,
},
["Fiera della Notte Sabbiosa"] = {
288506,
},
["Cibo per Devasauri"] = {
288515,
},
["Vita Magica"] = {
288555,
},
["Intuizione Primeva"] = {
288570,
},
["Raffica di Ciclarus"] = {
288582,
},
["Saltatore del Pantano Blu"] = {
288587,
},
["Saltatore del Pantano Giallo"] = {
288589,
},
["Investigatore Ray"] = {
288592,
},
["Goccia d'Acqua di Idrath"] = {
288595,
},
["Treant Inestinguibile"] = {
288597,
},
["Medusa del Vuoto"] = {
288598,
},
["Zur'aj l'Esaurito"] = {
288600,
},
["Mappa d'Esplorazione della VII Legione"] = {
288601,
},
["Mappa d'Esplorazione della Brigata dell'Onore"] = {
288602,
},
["Gloria dell'Alba"] = {
288634,
},
["Cavalluccio Marino d'Acqua Salata"] = {
288711,
},
["Grancorno Pellesalda"] = {
288712,
},
["Alatorva Sanguinario"] = {
288714,
},
["Cacciatore Rigonfio di Sangue"] = {
288720,
},
["Scagliatonante delle Isole"] = {
288721,
},
["Giumenta Risorta"] = {
288722,
},
["Krolusk dal Guscio Rosso"] = {
288735,
},
["Krolusk dal Guscio Azzurro"] = {
288736,
},
["Fiera della Luna della Sacerdotessa"] = {
288740,
},
["Potere della Seduzione"] = {
288749,
},
["Trasformazione Caotica"] = {
288754,
},
["Tavola di Legnocurvo"] = {
288758,
},
["Lama Runica Insanguinata"] = {
289339,
},
["Musicofono di Meerah"] = {
288851,
},
["Cucciolo di Pellesalda"] = {
288867,
},
["Stridente Alacuoio"] = {
288868,
},
["Ghoul Marcescente"] = {
288870,
},
["Cucciolo di Dorsospino"] = {
288875,
},
["Ora della Mietitura"] = {
288878,
},
["Cucciolo di Ombropiuma"] = {
288889,
},
["Guardia del Vespro Albina"] = {
288890,
},
["Vespa Pungifuoco"] = {
288895,
},
["Ser Bauington"] = {
288901,
},
["Sferzalingua"] = {
288910,
},
["Furbola"] = {
288914,
},
["Cucciolo di Scagliatonante"] = {
288916,
},
["Piovra Cremisi"] = {
288919,
},
["Patto Infido"] = {
288953,
},
["Tomo Insanguinato dei Sussurri Oscuri"] = {
288956,
},
["Sopravvivenza nel Caos"] = {
288973,
},
["Occhi Aperti"] = {
288979,
},
["M.IM.MO.G."] = {
289083,
},
["Razziatore del Vento di Dazar'alor"] = {
289101,
},
["Anello dell'Occhio del Kraken Infuso"] = {
289174,
},
["Anello dell'Occhio del Kraken Blasonato"] = {
289175,
},
["Anello dell'Occhio del Kraken Spiritico"] = {
289180,
},
["Anello dell'Occhio del Kraken Eterno"] = {
289181,
},
["Copricapo Abbandonato della Guardaboschi Oscura"] = {
291148,
},
["Gas di Alg'thar"] = {
289209,
},
["Spirito Guaritore: Brynja"] = {
289277,
},
["RPPM Debug 1"] = {
289281,
},
["RPPM Debug 2"] = {
289285,
},
["RPPM Debug 3"] = {
289287,
},
["RPPM Debug 4"] = {
289289,
},
["Glifo - Maree"] = {
289312,
289313,
},
["Scarica della Ferocia"] = {
289314,
},
["Strategia di Fuga"] = {
289322,
},
["Granchio Irritato"] = {
289330,
},
["Arma ad Ancora"] = {
289337,
},
["Glifo - Destatempesta"] = {
289356,
},
["Guardiano Avvolto dalla Notte"] = {
289359,
},
["Invocazione della Pandemia"] = {
289364,
},
["Eco di Elune"] = {
289474,
},
["Lustro Incandescente"] = {
289522,
},
["Brivido Eterno"] = {
289525,
},
["Carillon dei Marefiero"] = {
289531,
},
["Colazione Smodata di Zannadoro"] = {
289533,
},
["Scodella di Pesce Palla Luminoso"] = {
289536,
},
["Tempesta Mareale Glaciale"] = {
289555,
},
["Gorilla Robot Ricostruito"] = {
289604,
},
["Ragno Meccanico Ricostruito"] = {
289605,
},
["Cucciolo di Albatross"] = {
289606,
},
["Cucciolo di Pipistrello Cremisi"] = {
289622,
},
["Corvo di Cobalto"] = {
289629,
},
["Anguilla Abissale Violetta"] = {
289633,
},
["Bruce"] = {
289639,
},
["Creazione Ragno Meccanico"] = {
289815,
},
["Creazione Gorilla Meccanico"] = {
289816,
},
["Passeggiata dello Spirito"] = {
289849,
},
["Bombardiere della Piaga"] = {
289887,
},
["Scaglialame"] = {
289888,
},
["Fiasca delle Dieci Terre"] = {
289982,
},
["Incantamento Primordiale"] = {
290028,
},
["Polvere Crepuscolare"] = {
290031,
},
["Inno dello Zelo"] = {
290032,
},
["Grido Incoraggiante"] = {
290033,
298719,
},
["Aspirazione Inchiostro"] = {
290118,
},
["Estrazione Gioiello"] = {
290119,
},
["Concentrazione Luce"] = {
290120,
},
["Ultr4-Costruzione"] = {
290121,
},
["Sognatore Silveriano"] = {
290132,
},
["Famiglio Volpino"] = {
290133,
},
["Porcus, Suino della Buona Sorte"] = {
290134,
},
["Fuoco d'Artificio Potente dell'Orda"] = {
290151,
},
["Fuoco d'Artificio del Fiero Leone"] = {
290152,
},
["Trasmutante Etereo"] = {
290154,
},
["Granata di Morbo Atossico"] = {
290225,
},
["Conio"] = {
290234,
},
["Perizia del Gran Meccanista"] = {
290240,
},
["Sentiero Dorato"] = {
290243,
},
["Luce del Mare"] = {
290249,
},
["Meccafantino"] = {
290255,
},
["Ricordo degli Alti Nobili"] = {
290280,
},
["Magicala 2.0"] = {
290328,
},
["Estrazione Gemma"] = {
290333,
},
["Sapore della Vittoria"] = {
292137,
},
["Ambra del Tramonto"] = {
290364,
},
["Zaffiro dell'Acume"] = {
290365,
},
["Smeraldo del Vigore"] = {
290367,
},
["Diamante del Sostentamento"] = {
290370,
},
["Topazio Stellare"] = {
290371,
},
["Tormalina Crepitante"] = {
290372,
},
["Sanguinaccio d'Orso di Boralus"] = {
290472,
290473,
},
["Servizio da Tè Incantevole"] = {
290483,
},
["Gioco dei Gusci di Kojo"] = {
290618,
},
["Mortaio per Fuochi d'Artificio d'Azerite"] = {
290627,
},
["Ricezione Spada"] = {
292237,
},
["Stendardo di Guerra dell'Adunata"] = {
290636,
},
["Luminosità Dorata"] = {
455486,
},
["Unità Aerea R-21/X"] = {
290718,
},
["Incisione"] = {
296625,
},
["Pietra Alchemica Infusa"] = {
291085,
},
["Pietra Alchemica Incisa"] = {
291086,
},
["Occhiali Sintetici Incisi"] = {
291090,
},
["Visori Meccanici Incisi"] = {
291092,
},
["Bifocali Bioniche Incise"] = {
291094,
},
["Lenti Ortogonali Incise"] = {
291096,
},
["Signor Paguro"] = {
291203,
},
["Beccbert"] = {
291214,
},
["Ranetta"] = {
291215,
},
["Scagliola"] = {
291223,
},
["Trigger Event: Quest \"Tooling Around Vol'dun\""] = {
291242,
},
["Salmastrite Ardente"] = {
291301,
},
["Salmastrite Ambrata"] = {
291304,
},
["Salmastrite di Giada"] = {
291305,
},
["Salmastrite Azzurra"] = {
291309,
},
["Salmastrite Viola"] = {
291310,
},
["Incensiere Benedetto dello Spiritista"] = {
291371,
},
["Warlords Timewalking Marker"] = {
295950,
},
["Meccaracnide Arrugginito"] = {
291492,
},
["Zampadura"] = {
291513,
},
["Cometor"] = {
291517,
},
["Trappola di Scarti"] = {
291552,
378041,
},
["Baoh-Xi"] = {
291533,
},
["Cercaventi di Zaffiro"] = {
291537,
},
["Manta delle Onde dei Liberti"] = {
291538,
},
["Spirito della Primavera"] = {
291547,
},
["Cucciolo di Brulicatore Kor'thik"] = {
291548,
},
["Pungitore del Bagliore d'Ambra"] = {
291549,
},
["Prole di Garalon"] = {
291553,
},
["Cucciolo dell'Orgoglio Vorace"] = {
291560,
},
["Ri-Incantamento"] = {
291620,
},
["Liberazione dalle Catene"] = {
291851,
},
["Lancio Meccadolcetto"] = {
291863,
},
["Detonazione EMP"] = {
291961,
},
["Teletrasporto Ultrasicuro: Meccagon"] = {
291981,
},
["Trappola di Grasso"] = {
292061,
},
["Alga Tigre"] = {
292187,
},
["Amalgamazione"] = {
359977,
},
["Manta delle Onde degli Ankoan"] = {
292407,
},
["Bocciolo di Roccia"] = {
292408,
},
["Bacio del Serpente"] = {
292409,
},
["Bocciolo del Re"] = {
292410,
},
["Manta Rigonfia Azshariana"] = {
292419,
},
["Radice di Fango"] = {
292423,
},
["Foglia di Mare"] = {
292424,
},
["Fiormarea"] = {
292425,
},
["Kill Credit: Find a Recipe"] = {
292440,
},
["Tempesta dei Nembi"] = {
295812,
},
["Martello delle Pelli Tonanti"] = {
292677,
292686,
293076,
},
["Ricucire il tempo: Filo Sincronico di Delormi"] = {
292767,
},
["Filo Sincronico"] = {
292946,
},
["Dono Imperituro di Azeroth"] = {
294951,
298278,
298279,
298280,
},
["Resistenza di Obleron"] = {
293025,
298370,
298383,
},
["Resistenza di Obleron x2"] = {
293026,
},
["Protezione Incrollabile"] = {
299538,
299539,
299540,
299541,
},
["Invocazione della Protettrice della Vita"] = {
299510,
299511,
299512,
299513,
},
["Giudizio di Meccagon"] = {
301013,
},
["Ipnosi Prismatica"] = {
293404,
},
["Puzza di Pesce"] = {
293511,
},
["Pietra del Trasporto di Silas"] = {
293642,
},
["Tentacoli Elettrici"] = {
452883,
},
["Occhiali dei Pesci Segreti"] = {
293671,
},
["Fiala delle Cure Continue di Silas"] = {
293795,
},
["Glifo - Acume di Dalaran"] = {
293801,
},
["Velocizzazione"] = {
446764,
},
["Pozione della Prosperità di Silas"] = {
293945,
293946,
},
["Carillon del Cercatore"] = {
294001,
},
["Drago Carnivoro Reale"] = {
294038,
},
["Granchio Vilschiocco"] = {
294039,
},
["Pietra degli Elementi"] = {
294117,
},
["Meccafelino X-995"] = {
294143,
},
["Spezzamondi d'Ossidiana"] = {
294197,
},
["Fiala Disintossicante"] = {
294202,
},
["Piccolo Nefarian"] = {
294206,
},
["Tintinno"] = {
294211,
},
["Dottie"] = {
294231,
},
["Carne Essiccata Elettrificata"] = {
294253,
},
["Pietra Scintillante Carica"] = {
294254,
},
["Protocollo dei Ferrospina"] = {
294255,
},
["Palla di Gomma"] = {
294256,
},
["Fez Elettrotessuto"] = {
294257,
},
["Lumaca di Mare Viscida"] = {
294274,
},
["Lontra Viscida"] = {
294275,
},
["Piovra Viscida"] = {
294276,
},
["Aringa Viscida"] = {
294277,
},
["Anguilla Viscida"] = {
294278,
},
["Cacciacupa Viscido"] = {
294279,
},
["Paguro Eremita Viscido"] = {
294280,
},
["Spezie Segrete"] = {
295694,
298397,
},
["Immersione Schegge"] = {
294350,
},
["Talismano Antico dei Tauren"] = {
294378,
},
["Aliante dell'Alleanza"] = {
294383,
},
["Aliante dell'Orda"] = {
294384,
},
["Bombasqualo G99.99"] = {
302861,
},
["Carne Rigonfia"] = {
294422,
298372,
},
["Deterioramento da Immersione"] = {
294462,
},
["Lama Rotante Equipaggiata"] = {
294703,
},
["Set: Abiti dei Combattenti"] = {
294522,
294523,
},
["Zannaferrea del Signore delle Bestie"] = {
294568,
},
["Lupo da Guerra del Signore delle Bestie"] = {
294569,
},
["Aculei di Obleron"] = {
294578,
298363,
298379,
},
["Aculei di Obleron x2"] = {
294587,
},
["Aculei di Obleron x3"] = {
294588,
},
["Venti di Obleron"] = {
294592,
298368,
298381,
},
["Venti di Obleron x2"] = {
294593,
},
["Venti di Obleron x3"] = {
294594,
},
["Talismano di Obleron"] = {
294597,
298369,
298382,
},
["Talismano di Obleron x2"] = {
294600,
},
["Talismano di Obleron x3"] = {
294601,
},
["Effimero di Obleron"] = {
294602,
298371,
298384,
},
["Effimero di Obleron x2"] = {
294603,
},
["Veleno di Obleron"] = {
294609,
298365,
298380,
},
["Veleno di Obleron x2"] = {
294610,
},
["Pozione Costiera di Cura dei Combattenti"] = {
294622,
},
["Pozione da Battaglia dell'Agilità dei Combattenti"] = {
294625,
},
["Pozione da Battaglia della Forza dei Combattenti"] = {
294626,
},
["Pozione da Battaglia dell'Intelletto dei Combattenti"] = {
294627,
},
["Avatar della Carneficina"] = {
294632,
},
["Avatar dell'Oblio"] = {
294633,
},
["Avatar della Guardia del Sangue"] = {
294634,
},
["Encomio degli Esiliati Arakkoa"] = {
294666,
},
["Encomio dell'Ordine dei Risvegliati"] = {
294671,
},
["Encomio della Società di Preservazione degli Spargifumo"] = {
294675,
},
["Encomio dei Bracconieri Selvaggi"] = {
294678,
},
["Encomio degli Orchi Lupi Bianchi"] = {
294680,
},
["Creazione Calzino di Murloc Pulito"] = {
294692,
},
["Encomio del Concilio degli Esarchi"] = {
294702,
},
["Encomio degli Orchi Teschio Ridente"] = {
294704,
},
["Encomio dei Protettori Sha'tari"] = {
294705,
},
["Scoreggia"] = {
294717,
},
["Infusione Cuore di Azeroth"] = {
300948,
},
["Stivali a Piastre del Combattente Famigerato"] = {
294749,
294750,
},
["Guanti Lunghi a Piastre del Combattente Famigerato"] = {
294752,
294753,
},
["Gambiere Rinforzate a Piastre del Combattente Famigerato"] = {
294755,
294756,
},
["Scudo del Combattente Famigerato"] = {
294758,
294759,
},
["Cintura Foderata a Piastre del Combattente Famigerato"] = {
294761,
294762,
},
["Bracciali Foderati a Piastre del Combattente Famigerato"] = {
294764,
294765,
},
["Sciabola del Combattente Famigerato"] = {
294767,
294768,
},
["Sfondaponte del Combattente Famigerato"] = {
294770,
294771,
},
["Lama Incantata del Combattente Famigerato"] = {
294773,
294774,
},
["Daga del Combattente Famigerato"] = {
294776,
294777,
},
["Arma ad Asta del Combattente Famigerato"] = {
294779,
294780,
},
["Scettro Magico del Combattente Famigerato"] = {
294782,
294783,
},
["Ricombinatore del Combattente Famigerato"] = {
294785,
294786,
},
["Distruttore di Tempestacciaio del Combattente Famigerato"] = {
294788,
294789,
},
["Teschio Intagliato del Combattente Famigerato"] = {
294791,
294792,
},
["Bastone dell'Intuito del Combattente Famigerato"] = {
294794,
294795,
},
["Stivaletti di Cuoio del Combattente Famigerato"] = {
294797,
294798,
},
["Guanti Lunghi di Cuoio del Combattente Famigerato"] = {
294800,
294801,
},
["Gambiere di Cuoio del Combattente Famigerato"] = {
294803,
294804,
},
["Cintura Foderata di Cuoio del Combattente Famigerato"] = {
294806,
294807,
},
["Bracciali Foderati di Cuoio del Combattente Famigerato"] = {
294809,
294810,
},
["Stivaletti di Maglia del Combattente Famigerato"] = {
294812,
294813,
},
["Guanti Lunghi di Maglia del Combattente Famigerato"] = {
294815,
294816,
},
["Gambiere di Maglia del Combattente Famigerato"] = {
294818,
294819,
},
["Cintura Foderata di Maglia del Combattente Famigerato"] = {
294821,
294822,
},
["Bracciali Foderati di Maglia del Combattente Famigerato"] = {
294824,
294825,
},
["Arco del Combattente Famigerato"] = {
294827,
294828,
},
["Mantello di Raso del Combattente Famigerato"] = {
294830,
294831,
},
["Stivali di Raso del Combattente Famigerato"] = {
294833,
294834,
},
["Mitene di Raso del Combattente Famigerato"] = {
294836,
294837,
},
["Pantaloni di Raso del Combattente Famigerato"] = {
294839,
294840,
},
["Cintura di Raso del Combattente Famigerato"] = {
294842,
294843,
},
["Bracciali di Raso del Combattente Famigerato"] = {
294845,
294846,
},
["Sfera della Soppressione"] = {
298292,
298418,
298419,
298420,
},
["Perla di Mana Instabile"] = {
294930,
},
["Dispositivo di Propulsione Sommergibile"] = {
294985,
},
["Gelatina Gelatinosa"] = {
294994,
},
["Scheggia di Focus Apexis"] = {
295017,
},
["Ricettacolo Vilcorrotto"] = {
295042,
},
["Evocazione: Oceano Ultra Compresso"] = {
295044,
},
["Tocco dell'Eterno"] = {
298412,
298414,
298415,
298416,
},
["Fantaplasma Aumentato"] = {
295070,
},
["Fantaplasma Significativo"] = {
295071,
},
["Encomio dei Cacciatori di Teste di Vol'jin"] = {
295101,
},
["Encomio della Mano del Profeta"] = {
295102,
},
["Vitalità Riesumata"] = {
295131,
},
["Scia Setacciante"] = {
295133,
},
["Passo del Profondo"] = {
295154,
},
["Risonanza della Vena del Mondo"] = {
295160,
295186,
295208,
295209,
298606,
298607,
298609,
298611,
},
["Vincolo dell'Ira"] = {
295175,
},
["Bardatura del Rattofauce"] = {
342780,
},
["Patto Imperituro"] = {
295193,
295198,
},
["Essenza dell'Iride Focalizzante"] = {
298618,
298620,
298621,
298623,
},
["Marea Soffocante"] = {
295254,
},
["Granata di Scarti"] = {
295294,
},
["Psiche Infranta"] = {
344662,
},
["Lancio Spazzatura"] = {
465406,
},
["Gelartigli Scorzaferrea"] = {
295386,
},
["Gran Destriero Fianchirossi"] = {
295387,
},
["Lancia dell'Oblio"] = {
295391,
},
["Spiedino di Unagi"] = {
295402,
303788,
},
["Dono Insidioso"] = {
295501,
295508,
295513,
},
["Protezione del Marinaio"] = {
295411,
296456,
},
["Angoscia Smodata"] = {
295427,
},
["Vigore Effimero"] = {
295430,
},
["Consunzione Indiscriminata"] = {
295440,
295962,
},
["Dolore Immaginario"] = {
295446,
},
["Set: Armatura del Sentiero Amaranto"] = {
295447,
},
["Set: Maglia della Caccia Senza Tempo"] = {
295464,
},
["Set: Tenuta Feroce del Vincolasogni Irrequieto"] = {
295471,
},
["Coperta di Hati"] = {
295523,
},
["Set: Vessillo del Vincolaspiriti Quieto"] = {
295589,
},
["Baccello di Corallo delle Profondità"] = {
295610,
},
["Equipaggiamento Scudo"] = {
295646,
},
["Equipaggiamento Guanti"] = {
295662,
},
["Idolo d'Oro"] = {
295732,
},
["Forza Vitale Condensata"] = {
299312,
299313,
299314,
299315,
},
["Carapace di Muta"] = {
295858,
},
["Lezione del Chiaroveggente"] = {
295948,
},
["Egida Sgretolata"] = {
295963,
298391,
},
["Miasma Strano"] = {
295965,
298393,
},
["Eco di Azeroth"] = {
295978,
},
["Marea Infinita"] = {
299514,
299515,
299516,
299517,
},
["Artificio del Tempo"] = {
299506,
299507,
299508,
299509,
},
["Potenziamento di Smeraldo"] = {
296126,
},
["Pozzo dell'Esistenza"] = {
299524,
299526,
299527,
299528,
},
["Raccoglitore di Metalli Rari"] = {
296137,
},
["Vena di Osmenite"] = {
296144,
},
["Deposito di Osmenite"] = {
296148,
},
["Lancio Bacca"] = {
1249627,
},
["Luccichio Scaglia d'Angelo"] = {
296206,
},
["Condotto della Vitalità"] = {
299550,
299551,
299552,
299554,
},
["Sassolino Prismatico"] = {
296307,
},
["Anima Prismatica"] = {
296309,
},
["Cella d'Animum Saccheggiata"] = {
296316,
},
["Visione della Perfezione"] = {
298084,
299296,
299297,
299298,
299299,
},
["Retaggio del Gran Sacerdote"] = {
296485,
},
["Retaggio di Lama dell'Ombra"] = {
296499,
},
["Retaggio del Gran Signore"] = {
296502,
},
["Retaggio del Signore della Battaglia"] = {
296503,
},
["Retaggio dell'Assassino"] = {
296504,
},
["Retaggio del Signore della Morte"] = {
296507,
},
["GIULIACC-371"] = {
296597,
},
["Amo delle Profondità"] = {
296623,
},
["Assemblamento"] = {
296635,
298060,
299619,
307281,
359607,
359716,
366956,
370298,
401085,
417775,
471342,
1213755,
1213756,
1214328,
1214329,
1272083,
},
["Dislocazione Temporale"] = {
299894,
},
["Corallo Tagliente"] = {
303564,
303573,
304877,
},
["Disassemblamento Pesce"] = {
296750,
},
["Falco dei Toccasole"] = {
296759,
},
["Summon Mechaspider - Test Drive"] = {
296787,
},
["Meccaciclo Modello W"] = {
296788,
},
["Calzature Gonfiabili per Cavalcature"] = {
299971,
},
["Stendardo da Battaglia dei Ramkahen"] = {
296806,
},
["Bardatura Confortevole per Cavaliere"] = {
300027,
},
["Arcana Latente"] = {
296971,
305190,
},
["Inchiostro Conduttivo"] = {
296963,
},
["Catena della Sofferenza"] = {
297104,
305188,
},
["BAsta Non CHiedere E Trangugiare Tutte le Ordinazioni"] = {
297048,
297106,
297107,
},
["Occhio di Theras"] = {
297061,
},
["Kakavia Fragrante"] = {
297074,
},
["Meccaburger di Mek Dowel"] = {
297080,
},
["Patata Cotta col Teletrasporto"] = {
297083,
},
["Crocchetta Fritta degli Abissi"] = {
297086,
},
["Bil'tong"] = {
297089,
},
["Paracadute da Sella"] = {
300031,
},
["Motoruota delle Discariche"] = {
297157,
},
["Anima della Vita e della Morte"] = {
297365,
298286,
298287,
298288,
},
["Spirito della Conservazione"] = {
297961,
297964,
297965,
299149,
},
["Dinamo della Nullificazione"] = {
297384,
298281,
298282,
298284,
},
["Figlia di Torcali"] = {
297560,
},
["Sentenza Rinviata"] = {
302645,
},
["Parazoccoli del Passo Leggero"] = {
299712,
},
["Zainorazzo di Bullonaccio"] = {
1299345,
},
["Gerridi dei Lancialenza"] = {
299583,
},
["Orbis di Cristallo"] = {
297849,
},
["Bombone di Mordichiappe"] = {
297860,
},
["Getto Natatorio"] = {
297891,
},
["Lancio Spugna"] = {
297894,
},
["Bacchetta della Diluvione"] = {
297977,
},
["Accordo della Celerità"] = {
297989,
298016,
},
["Accordo della Versatilità"] = {
297993,
297999,
},
["Accordo della Maestria"] = {
297995,
298002,
},
["Accordo del Colpo Critico"] = {
298009,
298011,
},
["8.2 Missions - Horde - Troops Unlocked"] = {
298041,
},
["8.2 Missions - Alliance - Troops Unlocked"] = {
298042,
},
["Pietra del Ritorno Digitale Olografica"] = {
298068,
},
["Isolante Bentico"] = {
298109,
},
["Gallina a Reazione d'Emergenza"] = {
299099,
},
["Fregio della Resistenza di Bullonaccio"] = {
298151,
420222,
},
["Zin'anthid"] = {
298143,
},
["Pozione da Battaglia Superiore dell'Agilità"] = {
298146,
298731,
},
["Pozione da Battaglia Superiore dell'Intelletto"] = {
298152,
298743,
},
["Pozione da Battaglia Superiore della Tempra"] = {
298153,
298749,
},
["Pozione da Battaglia Superiore della Forza"] = {
298154,
298752,
},
["Pozione Superiore della Scorza d'Acciaio"] = {
298155,
298736,
},
["Pozione della Ricostruzione"] = {
298157,
298740,
},
["Egida del Profondo"] = {
299237,
299238,
299239,
299240,
},
["Modulo Ultr4: P.O.G.O."] = {
298188,
298255,
},
["Modulo Ultr4: Ultr4-Bobina"] = {
298189,
298257,
},
["Modulo Ultr4: Cannone di Scarti"] = {
298191,
298256,
},
["Trasferimento Protocollo"] = {
298208,
},
["Compressione Veleno"] = {
298210,
},
["Pozione della Prossimità Potenziata"] = {
298225,
298728,
},
["Pozione della Risolutezza Concentrata"] = {
298317,
298746,
},
["Memoria dei Sogni Lucidi"] = {
299300,
299302,
299304,
299305,
},
["Luce Bioluminescente"] = {
298358,
},
["Mollie"] = {
298367,
},
["Aggiunta Modificatore Chiave del Potere: Mietitura"] = {
298378,
},
["Linfa Vivente"] = {
298429,
},
["Acume del Macchinista"] = {
298431,
298433,
300770,
},
["Rigenerazione Oceanica"] = {
298438,
298515,
},
["Moltiplicatore di Forza"] = {
298439,
298440,
300788,
},
["Forza Indomabile"] = {
299321,
299322,
299323,
299324,
},
["Riverberi Persistenti"] = {
298561,
},
["Fessura Frammentata"] = {
298562,
},
["Tremori Violenti"] = {
298563,
},
["Forza dello Spezzamondi"] = {
298564,
},
["Crogiolo delle Fiamme"] = {
298601,
298603,
298604,
298605,
},
["Runa Vantus - Palazzo Eterno"] = {
298625,
298639,
298647,
298648,
},
["Inno di Battaglia"] = {
298717,
},
["Polvere del Crepuscolo"] = {
298721,
},
["Incantamento Mareale"] = {
298722,
},
["Tonico Superiore delle Correnti"] = {
298836,
298845,
},
["Tonico Superiore degli Abissi Infiniti"] = {
298837,
298848,
},
["Tonico Superiore dell'Orizzonte Vasto"] = {
298839,
298852,
},
["Tonico Superiore della Risacca"] = {
298841,
298855,
},
["Tonico Superiore Mistico"] = {
298859,
},
["Calderone Superiore Mistico"] = {
298861,
298864,
},
["Simulatore Oceanico"] = {
298869,
},
["Dono del Chiaroveggente"] = {
298884,
},
["Fiamma Pervasiva"] = {
298891,
},
["Camuffamento Necrotico"] = {
306095,
},
["Orotron 7000"] = {
298926,
298930,
},
["Camuffamento Economico da K'thir"] = {
298948,
},
["Oblazione Ignan"] = {
298952,
},
["Riserva d'Aria"] = {
298955,
},
["Spunta Tracciamento Missione"] = {
346867,
},
["Pietra Alchemica Devastante"] = {
298996,
},
["Pietra Alchemica Ascesa"] = {
298997,
},
["Gambali Foderati Rinforzati di Osmenite"] = {
298999,
},
["Gambali Foderati a Bande di Osmenite"] = {
299000,
},
["Cinturone Rinforzato di Osmenite"] = {
299002,
},
["Cinturone a Bande di Osmenite"] = {
299003,
},
["Occhiali Sintetici A5C-35-1"] = {
299005,
},
["Occhiali Sintetici A5C-35-1 Caricati"] = {
299006,
},
["Visori Meccanici A5C-35-1"] = {
299008,
},
["Visori Meccanici A5C-35-1 Caricati"] = {
299009,
},
["Bifocali Bioniche A5C-35-3"] = {
299011,
},
["Bifocali Bioniche A5C-35-3 Caricate"] = {
299012,
},
["Lenti Ortogonali A5C-35-3"] = {
299014,
},
["Lenti Ortogonali A5C-35-3 Caricate"] = {
299015,
},
["Anello dell'Occhio del Leviatano Devastante"] = {
299017,
},
["Anello dell'Occhio del Leviatano Asceso"] = {
299018,
},
["Stivali Rinforzati di Cuoio Riesumato"] = {
299020,
},
["Stivali a Bande Riesumati"] = {
299021,
},
["Gambiere Rinforzate di Cuoio Riesumato"] = {
299023,
},
["Gambiere a Bande Riesumate"] = {
299024,
},
["Stivali Rinforzati di Scagliarupe"] = {
299026,
},
["Stivali a Bande di Scagliarupe"] = {
299027,
},
["Gambali Rinforzati di Scagliarupe"] = {
299029,
},
["Gambali a Bande di Scagliarupe"] = {
299030,
},
["Guanti Rinforzati di Tessuto Mareale Dorato"] = {
299032,
},
["Guanti a Bande di Tessuto Mareale Dorato"] = {
299033,
},
["Brache Rinforzate di Tessuto Mareale Dorato"] = {
299035,
},
["Brache a Bande di Tessuto Mareale Dorato"] = {
299036,
},
["Efficacia Scioccante"] = {
299087,
},
["Radio Criptata del Mercato Nero"] = {
299127,
},
["Scansione Banche Dati"] = {
299140,
},
["Pacificatore di Meccagon"] = {
299158,
},
["Meccaragno di Scarti"] = {
299159,
},
["Resistore di Bullonaccio"] = {
299170,
},
["Consumo Bevanda"] = {
303634,
303680,
314646,
369161,
369162,
394350,
428659,
},
["Increspatura Spaziale"] = {
299306,
299307,
299309,
299310,
},
["Nimbus Galvanizzante"] = {
299388,
},
["Occhiali per Apivedenti"] = {
299445,
},
["Pergamena del Potere Esplosivo"] = {
300366,
300384,
},
["Contratto - Ankoan"] = {
299661,
299665,
},
["Contratto - Liberti"] = {
299662,
299668,
},
["Contratto - Resistenza di Bullonaccio"] = {
299664,
299671,
},
["Contratto - Rajani"] = {
299672,
308188,
},
["Contratto - Coalizione di Uldum"] = {
299673,
308189,
},
["Stendardo di Bullonaccio"] = {
299846,
},
["Magnete di Pappa"] = {
299858,
},
["Bruciatura di Fusione"] = {
299906,
},
["Anello Logico della Manutenzione"] = {
299909,
},
["Vera del Riavvio del Programma"] = {
299910,
},
["Interruttore"] = {
299945,
},
["Vescica Piena d'Aria"] = {
303326,
},
["Resistenza Acida"] = {
300025,
},
["Mantello Colorato del Ciarlatano"] = {
300047,
},
["Stendardo di Guerra dell'Alleanza"] = {
300104,
},
["Vessillo di Guerra dell'Alleanza"] = {
300108,
},
["Anello Logico della Sinergia"] = {
300123,
},
["Anello Logico della Divisione"] = {
300124,
},
["Anello Logico della Ripetizione"] = {
300125,
},
["Vera delle Modifiche al Programma"] = {
300126,
},
["Vera della Riduzione del Programma"] = {
300127,
},
["Vera delle Protezioni del Programma"] = {
300128,
},
["Signore della Spazzatura"] = {
300134,
},
["Pietra Rivelatrice"] = {
300539,
},
["Deflettori Anodizzati"] = {
300140,
},
["Vessillo di Guerra dell'Orda"] = {
300141,
},
["Bracciali Leggeri di Iperfilo"] = {
300142,
301564,
},
["Superconduttori Dorati"] = {
300143,
},
["Stendardo di Guerra dell'Orda"] = {
300144,
},
["Induzione Elettrostatica"] = {
300145,
},
["Drago Carnivoro Cacciatore d'Alghe"] = {
300146,
},
["Drago Carnivoro dei Coralli delle Profondità"] = {
300147,
},
["Planafosse Silente"] = {
300149,
},
["Favolus"] = {
300150,
},
["Cercafondo Scaglianera"] = {
300151,
},
["Destriero Mareale Cremisi"] = {
300153,
},
["Destriero Mareale Argentato"] = {
300154,
},
["Meccartiglio Funzionale"] = {
301054,
},
["Microbot XD"] = {
301055,
},
["Zaino Antigravità"] = {
302677,
},
["Torretta Tascabile di Bullonaccio"] = {
302841,
},
["Squadra di Fastidiobot"] = {
302882,
378032,
},
["Draghetto Spettrale"] = {
300367,
},
["Viaggio alla Baia di Tiragarde"] = {
300372,
},
["Minimante"] = {
300387,
},
["Manto della Risolutezza"] = {
300470,
317388,
317389,
317407,
317408,
317409,
317410,
317411,
317412,
317413,
317414,
317415,
317416,
317417,
317418,
317419,
},
["Potenziamento Sinapsi"] = {
300612,
},
["Creazione Fior di Gloria"] = {
300692,
},
["Anima Resiliente"] = {
300695,
},
["Pozione della Furia Sfrenata"] = {
300714,
300751,
},
["Porta delle Ombre"] = {
441570,
441571,
},
["Pozione della Cura Selvaggia"] = {
300741,
300754,
},
["Creazione Bulbosso"] = {
300798,
},
["Maree Turbinanti"] = {
300805,
},
["Baluardo Mistico"] = {
300813,
},
["Compendio degli Alti Nobili sulla Separazione"] = {
300830,
},
["Potenza Melmosa"] = {
300835,
},
["Compendio degli Alti Nobili sulle Tempeste"] = {
300913,
},
["Leproratto Avventuroso"] = {
300934,
},
["Ruggy"] = {
408106,
},
["Batteria di Mana Ingegnosa"] = {
300969,
},
["Pungolatore Zanj'ir"] = {
301015,
},
["Algapinna"] = {
301020,
},
["Diamanguscio Splendente"] = {
301021,
},
["Cercareti Sferzasabbia"] = {
301022,
},
["Brillaguscio Perlescente"] = {
301023,
},
["Brillaguscio Lucente"] = {
301024,
},
["Brillaguscio Splendente"] = {
301025,
},
["Pungitore Strillaspine"] = {
301026,
},
["Incubo di Cavatetra"] = {
301027,
},
["Divoratore Strillaspine"] = {
301028,
},
["Aggressore Senzaluce"] = {
301029,
},
["Prole di Nalaada"] = {
301030,
},
["Sangueduro Senzamente"] = {
301031,
},
["Frenetico Zannaguzza"] = {
301032,
},
["Piovra Senza Nome"] = {
301033,
},
["Gusciomolle di Ametista"] = {
301034,
},
["Gusciomolle Prismatico"] = {
301035,
},
["Lumacone di Lucefioca"] = {
301036,
},
["Lumacos"] = {
301037,
},
["Furia Marina"] = {
301038,
},
["Ira della Tempesta"] = {
301039,
},
["Bramasabbia"] = {
301040,
},
["Idra Prolescaglia"] = {
301041,
},
["Murgle"] = {
301042,
},
["Girino Malapinna"] = {
301043,
},
["Algan di Salmastrite"] = {
301044,
},
["Algan Germogliante"] = {
301045,
},
["Fiorellino Corallino"] = {
301046,
},
["Anguilla Brulicante"] = {
301047,
},
["Cucciolo Annegato"] = {
301048,
},
["Cucciolo Dorato"] = {
301049,
},
["Mordicchio Nevesoffice"] = {
301050,
},
["Annusatore Pelostantio"] = {
301051,
},
["OOX-35/MG"] = {
301052,
},
["Robomano Perduta"] = {
301053,
},
["Microbot 8D"] = {
301056,
},
["Mordiossa"] = {
301136,
},
["Ragnobot Aracnoide"] = {
301137,
},
["Zefiro della Sommità"] = {
301157,
},
["Fanghiglietta Echeggiante"] = {
301162,
},
["Pozione di Cura Abissale"] = {
301308,
301312,
},
["Meccavitamine Arrugginite Scheggiate"] = {
301358,
},
["Coperta da Sella dei Brezzamarina"] = {
301367,
},
["Meccabocconcini"] = {
301392,
},
["Barbiglio Penetrante"] = {
379983,
},
["Reclamo Scaglia Carica"] = {
301522,
},
["Brividi Velenosi"] = {
301576,
301834,
},
["Pozione di Cura Spirituale"] = {
307192,
},
["Reliquia dell'Impero Nero"] = {
301628,
},
["Echi Gladiatoriali"] = {
301641,
},
["Legame d'Anima"] = {
444666,
444667,
},
["Pozione di Mana Spirituale"] = {
307193,
},
["Fulmine a Incastro"] = {
301753,
},
["Verniciabot Arancione"] = {
301892,
},
["Verniciabot Blu"] = {
301893,
},
["Verniciabot Verde"] = {
301894,
},
["Pozione della Mente Lucida"] = {
301981,
},
["Vescica Piena d'Acqua"] = {
301984,
},
["Sputatore Raccapricciante"] = {
301985,
},
["Ziggy"] = {
301992,
},
["Ragno delle Cripte"] = {
301996,
},
["Strillatore"] = {
302003,
},
["Cuoio Riesumato"] = {
302010,
},
["Scagliarupe"] = {
302015,
},
["BOOM-TASTICO 3000"] = {
302021,
},
["Ala del Vuoto Incorrotta"] = {
302143,
},
["Mappa del Tesoro Perduto di Zem'lan"] = {
302150,
302933,
},
["Compendio degli Alti Nobili sulle Maree Turbinanti"] = {
302187,
},
["Scudo del Meccaciclo Recuperato"] = {
302258,
},
["Cuore di un Campione"] = {
302273,
},
["Dispositivo di Guida Remota"] = {
302307,
302308,
},
["Scatola Ingegneristica del Potenziamento Perfetto"] = {
302348,
},
["Nemici Ittici"] = {
302358,
},
["Acrobata del Fondale Marino"] = {
302359,
},
["Navigazione Inter-Oceanica"] = {
302360,
},
["Ghermilampo d'Alabastro"] = {
302361,
},
["Alatuono d'Alabastro"] = {
302362,
},
["Fauci del Vuoto"] = {
1235531,
},
["Scorta del Commerciante"] = {
302380,
},
["Istinti Elementali"] = {
302381,
},
["Danni alle Aberrazioni"] = {
302382,
},
["Corridore del Fondale Marino"] = {
302383,
},
["Salute di Resurrezione"] = {
302385,
},
["Miniatura di Azeroth: Izira Giurabulloni"] = {
303052,
},
["Miniatura di Azeroth: Bondo Granblocco"] = {
303058,
},
["Miniatura di Azeroth: Robochiave"] = {
303144,
},
["Miniatura di Azeroth: Roadtrogg"] = {
303035,
},
["Base delle Miniature di Azeroth: Meccagon"] = {
302445,
},
["Miniatura di Azeroth: Granfavilla"] = {
303054,
},
["Miniatura di Azeroth: Sparachiodi"] = {
303053,
},
["Miniatura di Azeroth: HK-8"] = {
303057,
},
["Miniatura di Azeroth: Re Meccagon"] = {
303055,
},
["Miniatura di Azeroth: Erazmin"] = {
303056,
},
["Miniatura di Azeroth: Cork Guardiagoffa"] = {
303060,
},
["Miniatura di Azeroth: Sgranastelle"] = {
303062,
},
["Gambe da Nuotatore"] = {
302459,
},
["Navigazione Intra-Oceanica"] = {
302467,
},
["Scansionatore Semi-piatto"] = {
302476,
},
["Kill Credit: Scrying Stone used"] = {
302481,
},
["Reliquiario Acqueo"] = {
304545,
},
["Sangue del Dominato Coagulante"] = {
302498,
},
["Ambientalista Bentico"] = {
302502,
},
["Miniatura di Azeroth: Naeno Megaschianto"] = {
303059,
},
["Flusso Crescente"] = {
302579,
306146,
},
["Miniatura di Azeroth: Detonatron"] = {
303061,
},
["Negoziazione del Vuoto"] = {
302696,
},
["Trofeo dell'Ingozzatutto della Festa della Birra"] = {
362988,
},
["Masticamento del Leviatano"] = {
302773,
},
["Alghe Luminose"] = {
302776,
},
["Miniatura di Azeroth: Saffronetta"] = {
303063,
},
["Bocciolo Irresistibile"] = {
302906,
},
["Evocazione: Zoatroide"] = {
302918,
},
["Efficacia del Prodigio"] = {
302986,
302988,
},
["Rigenerazione Instabile"] = {
302987,
},
["Manto Irradiato"] = {
303003,
},
["Cuore Arcano"] = {
303006,
},
["Leale Fino alla Fine"] = {
303007,
},
["Maree Ondeggianti"] = {
303008,
},
["Corallo delle Profondità Germogliante"] = {
303020,
},
["Spruzzabot 0D"] = {
303023,
},
["Emanazione dell'Editto"] = {
303028,
},
["Editti dei Senzafede"] = {
303036,
},
["Espansione Pezzi di Ricambio"] = {
303112,
},
["Pesce Palla Esplosivo"] = {
303133,
},
["Cacciatore d'Incubi"] = {
303134,
},
["Resource Proc Spell (DNT)"] = {
303137,
},
["Miniatura di Azeroth: Pascal-R3"] = {
303169,
},
["Miniatura di Azeroth: Robobestia"] = {
303172,
},
["Visione di Disfatta"] = {
303277,
303455,
},
["Fodero Cerimoniale Ankoan"] = {
303325,
},
["Bocciolo di Mare Fremente"] = {
303334,
},
["Eleganza"] = {
303346,
},
["Spine Paralizzanti"] = {
303350,
305191,
},
["Fez"] = {
303352,
},
["Carica Bioelettrica"] = {
303353,
},
["Frenesia Delirante"] = {
303356,
},
["Dardo Velenoso"] = {
303358,
},
["Lancia Tremante"] = {
303361,
},
["Esperienza dei Guardiani Liberti"] = {
303362,
},
["Esperienza dei Guardiani Ankoan"] = {
303426,
},
["Maschera Senza Volto del Temerario"] = {
303459,
},
["Corallo Sanguinario"] = {
303499,
444435,
444455,
},
["Paguro Eremita Stranamente Saggio"] = {
303541,
},
["Maschera Senza Volto dell'Afflitto"] = {
303600,
},
["Elementalino Irradiato"] = {
303608,
},
["Riempimento..."] = {
303688,
},
["Alga Gelatinosa Luminosa"] = {
303696,
},
["Tempesta dell'Eterno"] = {
303718,
303732,
303733,
303734,
303735,
},
["Fuco Dolcedorso"] = {
303766,
},
["Madre dell'Alveare Dolcedorso"] = {
303767,
},
["Robobanca Corazzata"] = {
303784,
},
["Lotta e Conflitto"] = {
303834,
303835,
303836,
303837,
},
["Anello degli Amanti Maledetti"] = {
303854,
304922,
},
["Conchiglia Abissale"] = {
303856,
303857,
},
["Odio della Corte"] = {
303872,
},
["Ricompensa Rara Acquistata"] = {
303882,
},
["Flag Tracking Quest [DNT]"] = {
455457,
455458,
455459,
455460,
455462,
455463,
1255976,
1305952,
},
["Carnivoro del Profondo"] = {
303893,
},
["Tizzone"] = {
303899,
},
["Difese Anguilettrificate"] = {
303919,
},
["Influenza dello Schiavista"] = {
303937,
},
["Morso della Folgore"] = {
303953,
},
["Mappa dell'Ultima Vena del Mondo"] = {
303988,
303989,
},
["Piccola Chiave Meccanica"] = {
303990,
},
["Libro dei Liberti"] = {
303994,
},
["Talismano Ankoan Intagliato"] = {
303995,
},
["Setacciamento"] = {
303998,
},
["Glifo - Profondità Oscure"] = {
304029,
304030,
},
["Glifo - Furia Fumante"] = {
304032,
304033,
},
["Glifo - Onde Gelide"] = {
304035,
304036,
},
["Pesce Mutante Fermentato"] = {
304037,
},
["Glifo - Api Feroci"] = {
304042,
},
["Api Feroci"] = {
304041,
},
["Vescica Piena di Vernice"] = {
304102,
},
["Esilio Marino"] = {
304108,
},
["Vigore Battagliero"] = {
304109,
},
["Pezzo Arrugginito"] = {
304110,
},
["Scintilla degli Elementi"] = {
304112,
},
["Spore Cancrenose"] = {
304114,
},
["Nebbia in Muscoli"] = {
304115,
},
["Combatti-o-Telabatti"] = {
304116,
},
["Cote Avvelenata"] = {
304117,
},
["Trivella d'Estrazione Potenziata"] = {
304118,
},
["Paracolpi"] = {
304119,
},
["Velocità Liquida"] = {
304120,
},
["Epurazione Naturale"] = {
304122,
},
["Medicina d'Erbe"] = {
304126,
},
["Difensore di Pandaria"] = {
304134,
},
["Riposo della Natura"] = {
304139,
},
["Distintivo dell'Ammazza-Maghi"] = {
304146,
},
["Svolta Magica"] = {
304151,
},
["Ricordo delle Profondità"] = {
304550,
},
["Stivali a Piastre del Combattente Prodigioso"] = {
306086,
306087,
},
["Guanti Lunghi a Piastre del Combattente Prodigioso"] = {
306084,
306085,
},
["Gambiere Rinforzate a Piastre del Combattente Prodigioso"] = {
306082,
306083,
},
["Scudo del Combattente Prodigioso"] = {
306310,
306312,
},
["Cintura Foderata a Piastre del Combattente Prodigioso"] = {
306080,
306081,
},
["Bracciali Foderati a Piastre del Combattente Prodigioso"] = {
306078,
306079,
},
["Sciabola del Combattente Prodigioso"] = {
305852,
305853,
},
["Sfondaponte del Combattente Prodigioso"] = {
305850,
305851,
},
["Lama Incantata del Combattente Prodigioso"] = {
305848,
305849,
},
["Daga del Combattente Prodigioso"] = {
305846,
305847,
},
["Arma ad Asta del Combattente Prodigioso"] = {
305844,
305845,
},
["Sabbia Scaldata dal Sole"] = {
304369,
},
["Ombroscaglia"] = {
304370,
},
["Simbolo di Gral"] = {
304372,
},
["Set da Cena del Palazzo Eterno"] = {
304373,
},
["Stivaletti di Cuoio del Combattente Prodigioso"] = {
304413,
304414,
},
["Guanti Lunghi di Cuoio del Combattente Prodigioso"] = {
304416,
304417,
},
["Gambiere di Cuoio del Combattente Prodigioso"] = {
304419,
304420,
},
["Cintura Foderata di Cuoio del Combattente Prodigioso"] = {
304422,
304423,
},
["Bracciali Foderati di Cuoio del Combattente Prodigioso"] = {
304425,
304426,
},
["Stivaletti di Maglia del Combattente Prodigioso"] = {
304428,
304429,
},
["Guanti Lunghi di Maglia del Combattente Prodigioso"] = {
304431,
304432,
},
["Gambiere di Maglia del Combattente Prodigioso"] = {
304434,
304435,
},
["Cintura Foderata di Maglia del Combattente Prodigioso"] = {
304437,
304438,
},
["Bracciali Foderati di Maglia del Combattente Prodigioso"] = {
304440,
304441,
},
["Arco del Combattente Prodigioso"] = {
304443,
304444,
},
["Pesce Flaccido"] = {
304502,
},
["Rastrelliera delle Armi degli Zanj'ir"] = {
304504,
},
["Segnale di Pericolo degli Shirakess"] = {
304505,
},
["Kill Credit: Third Page Found"] = {
304518,
},
["Kill Credit: Second Page Found"] = {
304519,
},
["Kill Credit: First Page Found"] = {
304520,
},
["Guanti di Tessuto Mareale Inquietanti"] = {
304559,
},
["Guanti di Tessuto Mareale Esasperanti"] = {
304560,
},
["Guanti di Tessuto Mareale Sinistri"] = {
304561,
},
["Brache di Tessuto Mareale Inquietanti"] = {
304562,
},
["Brache di Tessuto Mareale Esasperanti"] = {
304563,
},
["Brache di Tessuto Mareale Sinistre"] = {
304564,
},
["Mantello di Raso del Combattente Prodigioso"] = {
304566,
304567,
},
["Stivali di Raso del Combattente Prodigioso"] = {
304569,
304570,
},
["Mitene di Raso del Combattente Prodigioso"] = {
304572,
304573,
},
["Pantaloni di Raso del Combattente Prodigioso"] = {
304575,
304576,
},
["Cintura di Raso del Combattente Prodigioso"] = {
304578,
304579,
},
["Bracciali di Raso del Combattente Prodigioso"] = {
304581,
304582,
},
["Lampada Marina di Sottoluce"] = {
304620,
},
["Disciplina dei Lamaonda"] = {
304628,
},
["Caccia delle Profondità"] = {
304637,
},
["Utilizzo Ascensore: Livello 05"] = {
304641,
},
["Chiave dell'Ascensore: Livello 10"] = {
304642,
},
["Chiave dell'Ascensore: Livello 15"] = {
304643,
},
["Chiave dell'Ascensore: Livello 20"] = {
304644,
},
["Guscio di Spinaluce"] = {
304660,
},
["Balsamo Fangoso"] = {
304662,
},
["Melma di Fango"] = {
304663,
},
["Scudo Elettroscaglia"] = {
304665,
},
["Guardia Mareale"] = {
304668,
},
["Totem del Mare"] = {
304672,
},
["Totem della Tempesta Marina"] = {
304675,
},
["Ghiandola Odorosa di Drago Carnivoro"] = {
304692,
},
["Pinna Alfa"] = {
304696,
},
["Assalto della Conchiglia"] = {
304697,
},
["Perla dell'Abisso"] = {
304699,
},
["Guscio Tagliente"] = {
304701,
},
["Pinne Affilate"] = {
304711,
},
["Goccia Mareale"] = {
304715,
305271,
},
["Cella di Animum Vorace"] = {
304898,
},
["Bardatura del Segugio Animamorta"] = {
343635,
},
["Bardatura del Cercatore della Fauce"] = {
343632,
},
["Rintocco Divino"] = {
440337,
},
["Trans-Mogu-Rificatore"] = {
305123,
},
["Globo della Rigenerazione della Sanità Mentale"] = {
307870,
},
["Bastone dell'Intuito del Combattente Prodigioso"] = {
305170,
305171,
},
["Serpe Nera di N'zoth"] = {
305182,
},
["Tracciamento Anima"] = {
305453,
},
["Creazione Vedovia"] = {
305580,
},
["Tecnostruzzo di Meccagon"] = {
305592,
},
["Ridimensionamento"] = {
305716,
325346,
},
["Creazione Torcia della Veglia"] = {
305761,
},
["Creazione Bocciolo di Morte"] = {
305764,
},
["Stivali di Cuoio Riesumato Esasperanti"] = {
305795,
},
["Stivali di Cuoio Riesumato Inquietanti"] = {
305796,
},
["Gambiere di Cuoio Riesumato Esasperanti"] = {
305798,
},
["Gambiere di Cuoio Riesumato Sinistre"] = {
305799,
},
["Gambali di Scagliarupe Inquietanti"] = {
305800,
},
["Stivali di Scagliarupe Sinistri"] = {
305801,
},
["Stivali di Scagliarupe Esasperanti"] = {
305802,
},
["Stivali di Scagliarupe Inquietanti"] = {
305803,
},
["Gambiere di Cuoio Riesumato Inquietanti"] = {
305804,
},
["Stivali di Cuoio Riesumato Sinistri"] = {
305805,
},
["Gambali di Scagliarupe Esasperanti"] = {
305806,
},
["Gambali di Scagliarupe Sinistri"] = {
305807,
},
["Guardamorte Necrotico"] = {
305824,
306200,
},
["Cinturone di Osmenite Sinistro"] = {
305838,
},
["Cinturone di Osmenite Esasperante"] = {
305839,
},
["Cinturone di Osmenite Inquietante"] = {
305840,
},
["Gambali Foderati di Osmenite Sinistri"] = {
305841,
},
["Gambali Foderati di Osmenite Esasperanti"] = {
305842,
},
["Gambali Foderati di Osmenite Inquietanti"] = {
305843,
},
["Distruttore di Tempestacciaio del Combattente Prodigioso"] = {
305858,
305859,
},
["Ricombinatore del Combattente Prodigioso"] = {
305861,
305862,
},
["Scettro Magico del Combattente Prodigioso"] = {
305937,
305938,
},
["Visori Meccanici Fondamentali"] = {
305940,
},
["Visori Meccanici Superiori"] = {
305941,
},
["Visori Meccanici A-N0M-A-L1"] = {
305942,
},
["Occhiali Sintetici Fondamentali"] = {
305943,
},
["Occhiali Sintetici Superiori"] = {
305944,
},
["Occhiali Sintetici A-N0M-A-L1"] = {
305945,
},
["Lenti Ortogonali Fondamentali"] = {
305946,
},
["Lenti Ortogonali Superiori"] = {
305947,
},
["Lenti Ortogonali A-N0M-A-L3"] = {
305948,
},
["Bifocali Bioniche Fondamentali"] = {
305949,
},
["Bifocali Bioniche Superiori"] = {
305950,
},
["Bifocali Bioniche A-N0M-A-L3"] = {
305951,
},
["Teschio Intagliato del Combattente Prodigioso"] = {
305953,
305954,
},
["Anello dell'Occhio del Leviatano Impareggiabile"] = {
305980,
},
["Anello dell'Occhio del Leviatano Risvegliato"] = {
305981,
},
["Anello dell'Occhio del Leviatano Indomabile"] = {
305982,
},
["Pietra Alchemica Impareggiabile"] = {
305992,
},
["Pietra Alchemica Risvegliata"] = {
305993,
},
["Pietra Alchemica Indomabile"] = {
305994,
},
["Lettura Pietra del Peccato"] = {
306069,
},
["Corazzatura Personale X-52"] = {
306131,
313633,
},
["Globo d'Animateria"] = {
306318,
},
["Ringhiatore dei Lupi Bianchi"] = {
306421,
},
["Iena della Carovana"] = {
306423,
},
["[DNT] Start Conversation"] = {
331128,
331135,
331137,
331139,
},
["Caramella Eterea"] = {
306426,
},
["Elisir Sguggafrugghe"] = {
306464,
},
["Runa Vantus - Ny'alotha, la Città Risvegliata"] = {
306481,
306482,
306483,
306506,
},
["Frenesia Schiumante"] = {
306548,
},
["[DNT] Dark Sermon Cover"] = {
306619,
},
["Decreto Elisio"] = {
440341,
},
["Prosciugamento Animum"] = {
310984,
},
["Potenziamento Ashjra'kamas"] = {
307026,
},
["Calderone Eterno"] = {
307087,
307151,
307153,
307154,
307157,
},
["Pozione dell'Agilità Spettrale"] = {
307159,
},
["Pozione delle Ombre Indurite"] = {
307160,
},
["Pozione della Lucidità Spirituale"] = {
307161,
},
["Pozione dell'Intelletto Spettrale"] = {
307162,
},
["Pozione della Tempra Spettrale"] = {
307163,
},
["Pozione della Forza Spettrale"] = {
307164,
},
["Antiveleno Spirituale"] = {
307165,
},
["Tonico del Potere Spettrale"] = {
307185,
},
["Tonico della Tempra Spettrale"] = {
307187,
},
["Olio di Nucleombra"] = {
320798,
},
["Olio dell'Imbalsamatore"] = {
321389,
},
["Apprendimento Segreti di N'zoth"] = {
315104,
},
["Pietrombra"] = {
307143,
},
["Pietre in Minerali"] = {
307144,
},
["Tonico Eterno"] = {
307166,
},
["Pozione della Visione d'Ombra"] = {
307196,
},
["Vuoto Riecheggiante"] = {
318280,
318485,
318486,
1225880,
},
["Saltatore della Giungla dell'Esploratore"] = {
307256,
},
["Calcadune dell'Esploratore"] = {
307263,
},
["Rikki"] = {
307264,
},
["Totem Ingrandente"] = {
307378,
},
["Pozione degli Esorcismi Potenziati"] = {
307494,
},
["Pozione del Fuoco Fantasma"] = {
307495,
},
["Pozione del Risveglio Divino"] = {
307496,
},
["Pozione della Fissazione Letale"] = {
307497,
},
["Assemblamento Martello Tonale"] = {
307426,
},
["Scintilla Radiante"] = {
440336,
},
["Rimozione Campana"] = {
307486,
},
["Branchianas"] = {
307654,
},
["Pinnduin"] = {
307655,
},
["Chiave Universale di Laestrite"] = {
346245,
},
["Servitore di N'zoth"] = {
313172,
},
["EotJ: Add Points (200)"] = {
307836,
},
["EotJ: Add Points (300)"] = {
307838,
},
["Lancia del Bastione"] = {
440331,
},
["Dragone Eterno Stregato"] = {
307932,
},
["Set: Tenuta Feroce del Valore"] = {
308006,
},
["Set: Divisa di Brumafunesta"] = {
308007,
},
["Set: Completo Elementale"] = {
308008,
},
["Set: Armatura del Creatore d'Ombra"] = {
308009,
},
["Set: Paramenti del Devoto"] = {
308010,
},
["Set: Armatura della Forgia della Luce"] = {
308011,
},
["Set: Vessillo del Magistro"] = {
308012,
},
["Set: Armatura del Predatore di Bestie"] = {
308013,
},
["Set: Divisa del Cuorselvaggio"] = {
308014,
},
["Documenti Acquisiti"] = {
308022,
},
["Localizzatore di Risonanza"] = {
308023,
},
["Dragoserpe dell'Anima"] = {
308067,
},
["Dispersione Spore"] = {
308071,
},
["Squittino il Dispettoso"] = {
308078,
},
["Yun il Fortunato"] = {
308087,
},
["Fuoco d'Artificio Festivo"] = {
308211,
},
["15° anniversario di WoW"] = {
308212,
},
["Palloncini da Anniversario Rossi"] = {
308217,
},
["Palloncini da Anniversario Blu"] = {
308218,
},
["Spilla Affilata"] = {
308219,
},
["Montone da Battaglia dei Piccatonante"] = {
308250,
},
["Daisy"] = {
308369,
},
["Banchetto Incredibilmente Gustoso"] = {
308458,
},
["Banchetto dell'Edonismo Ingordo"] = {
308403,
308462,
},
["Kill Credit: Fragment Collected"] = {
308551,
319846,
319847,
},
["Illusione: Sabbie Pungenti"] = {
308594,
},
["Ronzio"] = {
359366,
},
["Illusione: Brivido Fantasma"] = {
308706,
},
["Pietra del Ritorno del Viandante Eterno"] = {
308742,
},
["Onniveggente di Ny'alotha"] = {
308814,
},
["Ape in Bottiglia"] = {
308817,
},
["Ritorno a Tranquillien"] = {
308841,
},
["Aggiunta Modificatore Chiave del Potere: Inganno"] = {
308844,
},
["Formazione Costrutto"] = {
308879,
},
["Pelle Callosa Pesante"] = {
308897,
},
["[DNT]"] = {
1271534,
1271535,
},
["Tocco di Therazane"] = {
308911,
},
["Tocco del Signore del Ghiaccio"] = {
308912,
},
["Arcano Ardente"] = {
308913,
},
["Tocco dell'Arcano"] = {
308915,
},
["Mazzo del Portatore di Vita"] = {
308917,
},
["Corazzata Radiocomandata"] = {
308921,
},
["Ammiraglia Radiocomandata"] = {
308922,
},
["Agrifoglio Selvatico"] = {
308923,
},
["Bomba d'Animum"] = {
329037,
},
["Tamburi della Ferocia Letale"] = {
309658,
},
["Cintura Allentata"] = {
309222,
},
["Applicazione Argilla"] = {
309343,
},
["Dita Appiccicose"] = {
309429,
},
["Glifo - Porzioni Sontuose"] = {
309443,
},
["Porzioni Sontuose"] = {
309441,
},
["Papi"] = {
309516,
},
["Falena Assolata"] = {
309519,
},
["Farfallina Cremisi"] = {
309522,
},
["Raccolta di Shadowlands"] = {
309524,
},
["Forza Eterna"] = {
309526,
},
["Velocità Rinforzata"] = {
309528,
},
["Elusione Rinforzata"] = {
309530,
},
["Ritorno Vitale Rinforzato"] = {
309531,
},
["Calcanime Agile"] = {
309532,
},
["Agilità Eterna"] = {
309534,
},
["Baluardo Eterno"] = {
309535,
},
["Prosciugamento dell'Animum"] = {
315393,
},
["Laceratore Nero"] = {
309563,
},
["Anima Illuminata"] = {
309608,
},
["Intelletto Eterno"] = {
309609,
},
["Ritorno Ombroso"] = {
309610,
},
["Intesa del Colpo Critico"] = {
309612,
},
["Intesa della Celerità"] = {
309613,
},
["Intesa della Maestria"] = {
309614,
},
["Intesa della Versatilità"] = {
309615,
},
["Principio del Colpo Critico"] = {
309616,
},
["Principio della Celerità"] = {
309617,
},
["Principio della Maestria"] = {
309618,
},
["Principio della Versatilità"] = {
309619,
},
["Grazia Eterna"] = {
309621,
},
["Vigore Asceso"] = {
309622,
},
["Rivelazione Peccaminosa"] = {
309623,
},
["Guida Celestiale"] = {
309627,
},
["Lingotto di Elezio Incantato"] = {
309636,
},
["Scheggia Sacra"] = {
309644,
},
["Attivazione Scelta Aggiuntiva"] = {
309670,
},
["Utilizzo Flauti"] = {
309678,
},
["Maschera Senza Volto del Ponte Bruciato"] = {
310007,
},
["Maschera Senza Volto della Lunga Notte"] = {
310008,
},
["Maschera Senza Volto della Fantasia Oscura"] = {
310010,
},
["Eruzione di Spine"] = {
313113,
},
["Profitto: Più 200"] = {
310089,
},
["Ramo dello Sciame di Gorm"] = {
310105,
311721,
},
["Guscio Psichico"] = {
314585,
314621,
},
["Animorfosi"] = {
441764,
441765,
},
["Vistacupa"] = {
310195,
},
["Kill Credit - Codex Looted"] = {
310223,
},
["Profitto: Più 100"] = {
310242,
},
["Profitto: Più 50"] = {
310243,
},
["Conversation - Decipher Lens"] = {
310313,
},
["Conversation - Make Connections"] = {
310316,
},
["Conversation - Get Notcied"] = {
310318,
},
["Camuffamento di D'yet"] = {
310339,
},
["Armi dell'Ordine"] = {
440345,
},
["Granata Spaccanoci"] = {
321271,
},
["Mina d'Ombra"] = {
321283,
},
["Stivali Ridistributori dell'Impeto"] = {
330914,
},
["Trappola 4N1M4"] = {
330338,
},
["Microcondensatore Necrostatico"] = {
332979,
332992,
},
["Ingrossatore Ottico del Bersaglio"] = {
321536,
},
["Mirino a Raggi Infraverdi"] = {
321535,
},
["Generatore di Tunnel Spaziotemporali: Terretetre"] = {
310535,
},
["Esca per Sogliole Perdute"] = {
331688,
},
["Esca per Ricciole Iridescenti"] = {
331692,
},
["Esca per Lucci Branchiargento"] = {
331690,
},
["Esca per Pesci Ossei Butterati"] = {
331695,
},
["Esca per Piranha Pinnaspina"] = {
331699,
},
["Esca per Pesci Elisi"] = {
331698,
},
["The Brokers Angle'r - Bait Aura"] = {
310674,
},
["Spargimento Polvere Fatata"] = {
310677,
},
["Strappo d'Animum"] = {
310724,
},
["Fiala di Viscidume Caustico"] = {
310763,
},
["Paramenti Rituali dei Kyrian"] = {
310863,
314669,
},
["Mantello con Lacci d'Ombra"] = {
310898,
},
["Sacchetto dell'Artigiano"] = {
332684,
},
["Ali di Dicchiupo"] = {
341685,
},
["Respiro dei Morenti"] = {
311185,
311186,
311187,
311188,
},
["Vigore Elisio"] = {
357996,
364930,
},
["Scintilla dell'Ispirazione"] = {
311214,
311215,
311216,
311217,
},
["Fiala dell'Autoconservazione"] = {
311248,
},
["Certificato dell'Esploratore"] = {
311270,
},
["Forza del Custode"] = {
311308,
311309,
311310,
311311,
},
["Kill Credit: Calibrated Mawstone Used"] = {
311381,
},
["Lancio Polvere di Sbuffopetalo"] = {
311385,
},
["Contratto - Ascesi"] = {
311409,
311458,
},
["Contratto - Caccia Selvaggia"] = {
311410,
311459,
},
["Contratto - Armata Imperitura"] = {
311411,
311460,
},
["Contratto - Corte dei Mietitori"] = {
311412,
311457,
},
["Ordinanza del Saccheggio delle Tombe"] = {
311649,
},
["Codice della Mente Ferma"] = {
311424,
324029,
},
["Mazzo dell'Indomabile"] = {
311444,
},
["Runa Vantus - Castello di Nathria"] = {
311453,
311685,
},
["Ordinanza della Resistenza Ultraterrena"] = {
311461,
},
["Ordinanza delle Urla di Battaglia Ultraterrene"] = {
311462,
},
["Visioni Coalescenti"] = {
311600,
},
["Kill Credit -Latchpick Looted"] = {
311607,
},
["Kill Credit - Lens Looted"] = {
311608,
},
["Mazzo del Riposo"] = {
311625,
},
["Creazione Mazzo dell'Indomabile"] = {
311626,
},
["Creazione Mazzo della Voracità"] = {
311628,
},
["Mazzo della Putrescenza"] = {
311629,
},
["Ritorno al Sepolcro di Faol"] = {
311643,
},
["Fregio dei Rajani"] = {
311646,
},
["Fregio della Coalizione di Uldum"] = {
311647,
},
["Pietra della Purificazione"] = {
311651,
},
["Poltiglia della Piaga"] = {
312833,
},
["Pergamena del Teletrasporto del Nexus"] = {
311678,
},
["Pergamena delle Radure di Tirisfal"] = {
311681,
},
["Pergamena di Caer Darrow"] = {
311703,
},
["Pergamena di Boscovespro"] = {
311704,
311709,
},
["Ritorno a Baia del Bottino"] = {
311705,
},
["Pergamena delle Terre Devastate"] = {
311711,
311800,
},
["Pergamena della Foresta di Elwynn"] = {
311712,
},
["Encomio del Campo di Battaglia"] = {
311724,
},
["Ritorno al Sepolcro di Uther"] = {
311749,
},
["Vermi dello Scarico"] = {
311786,
},
["Pergamena di Karazhan"] = {
311798,
},
["Brocca della Purezza"] = {
311850,
},
["Brocca del Granaio"] = {
311857,
},
["Brocca di Giada"] = {
311861,
},
["Coppia di Gioielli Rivitalizzanti"] = {
311870,
},
["Ritorno a Radaluna"] = {
311897,
},
["Rospo Sfregiato dal Vuoto"] = {
312029,
},
["Cucciolo Sfregiato dal Vuoto"] = {
312030,
},
["Riserva di Nomi"] = {
312049,
},
["Cancel Aura [DNT]"] = {
454716,
},
["Retro-Estimatore"] = {
312169,
},
["Trasformazione Malefica"] = {
312455,
},
["Ebbrezza nella Violenza"] = {
312643,
},
["Vuoto Informe"] = {
312793,
312794,
312795,
312796,
},
["Grinfia di Ha-Li"] = {
312751,
},
["Gargon Spezzasperanze"] = {
312753,
},
["Gargon da Battaglia Vrednic"] = {
312754,
},
["Cervo delle Rune della Luce dei Sogni"] = {
312759,
},
["Cervo delle Rune della Luce dei Sogni Incantato"] = {
312761,
},
["Cacciatore d'Anime dei Giurafauce"] = {
312762,
},
["Guscioduro Antronero"] = {
312763,
},
["Ballasole"] = {
312765,
},
["Zoccolotetro Rapido"] = {
312767,
},
["Predatore Dorato"] = {
342334,
},
["Acaro dell'Animum Stridente"] = {
312776,
},
["Alatorva Puntargento"] = {
312777,
},
["Lancio Poltiglia"] = {
336253,
},
["Sacrificio Altruista"] = {
312813,
},
["Rimprovero Rimbombante"] = {
440333,
},
["Ali Fatate"] = {
331311,
},
["Esca d'Animum"] = {
313058,
},
["Tormento in Vitro"] = {
313087,
},
["Artiglio d'Ossidiana"] = {
313148,
313194,
},
["Conchiglia Abissale Splendente"] = {
313157,
313158,
},
["Furia Spontanea"] = {
313168,
},
["Masochistico"] = {
313211,
},
["Arrogante"] = {
313216,
},
["Ultimo Tentativo"] = {
313246,
},
["Creatura dell'Aldilà"] = {
313301,
},
["Verità Ineluttabile"] = {
313377,
},
["Bevanda Purificante"] = {
313397,
},
["Immunità a Calaverna"] = {
317426,
},
["Campana Tubolare"] = {
313480,
},
["Pulvilume"] = {
313483,
},
["Campana Tubolare della Velocità"] = {
313506,
},
["Catene del Rimpianto"] = {
313512,
},
["Stormo del Drago - Copertura"] = {
313568,
},
["Squarciapsiche"] = {
313640,
},
["Spargimento Polvere di Alinth"] = {
313712,
},
["[DNT] Dummy"] = {
1256799,
},
["Manifesto della Follia: Capitolo Uno"] = {
313948,
},
["Abbattimento Porta"] = {
313978,
},
["Manifesto della Follia"] = {
314042,
},
["Send Event [DNT]"] = {
403036,
},
["Coagulo Melmoso"] = {
314070,
},
["Frantumazione Filatterio"] = {
314080,
},
["Campana della Rimembranza"] = {
315988,
},
["Polvere di Loto della Morte"] = {
314360,
315150,
},
["Patto degli Inseguitori d'Anime"] = {
356262,
364739,
},
["Detrito d'Anima Stagnante"] = {
356254,
364937,
},
["Protezione dell'Avarizia"] = {
314359,
},
["Cancel Scene Auras"] = {
314407,
},
["Osso Saporito"] = {
314497,
},
["Breccia del Gladiatore"] = {
314572,
314576,
},
["Moscorrenda della Rabbia"] = {
314605,
},
["Rituale del Vuoto di Ny'alotha"] = {
314631,
},
["Scintilla della Forza Incrollabile"] = {
314671,
},
["Respiro dello Spirito Eterno"] = {
314689,
},
["Creatura del Vuoto"] = {
1250138,
},
["Campane Tubolari Armoniose"] = {
314737,
},
["Potere Mutevole"] = {
440344,
},
["Prosciugamento Nucleo d'Animum"] = {
314924,
},
["Sintonizzazione del Cuore"] = {
314940,
},
["Eco degli Eoni"] = {
314988,
},
["Serpe delle Nubi d'Avorio"] = {
315014,
},
["Grrloc Gigantesco"] = {
315132,
1305612,
},
["Infusione della Fiamma Eterna"] = {
315152,
},
["Occhio della Corruzione"] = {
315270,
},
["Muar"] = {
315221,
},
["Anubisath Sfregiato dal Vuoto"] = {
315225,
},
["Prole dell'Alveare Aqir"] = {
315229,
},
["Ra'kim"] = {
315231,
},
["Cancellante"] = {
315277,
315281,
315282,
},
["Muco"] = {
315285,
},
["Aggiunta Modificatore Chiave del Potere: Risveglio"] = {
315287,
},
["C'thuffer"] = {
315290,
},
["Lepre Sfregiata dal Vuoto"] = {
315297,
},
["Gatto Sfregiato dal Vuoto"] = {
315298,
},
["Ratto Sfregiato dal Vuoto"] = {
315301,
},
["Anomalus"] = {
315302,
},
["Scarabeo Sfregiato dal Vuoto"] = {
315303,
},
["Tanfo"] = {
315304,
},
["Briglie Spettrali"] = {
315315,
},
["K'arin"] = {
315339,
},
["Tentacolo Corrotto"] = {
315353,
},
["Fiatomarcio"] = {
315355,
},
["Perforatore Aqir"] = {
315360,
},
["Perfidia del Gladiatore"] = {
315362,
316008,
},
["Cammello Pigmeo"] = {
315363,
},
["Guardiano delle Dune Maledetto"] = {
315367,
},
["Guardingo Malvagio"] = {
315370,
},
["Difensore di Giada"] = {
315371,
},
["Gru Piumariosa"] = {
315372,
},
["Serpe da Guerra dei Rajani"] = {
315427,
},
["Tomo delle Prelibatezze Indicibili"] = {
316389,
},
["Arto di Abominio"] = {
440346,
},
["Magistrale"] = {
315529,
315530,
315531,
},
["Espediente"] = {
315544,
315545,
315546,
},
["Versatile"] = {
315549,
315552,
315553,
},
["Criticità"] = {
315554,
315557,
315558,
},
["Barlume di Lucidità"] = {
315574,
318239,
},
["Vita Caricata"] = {
315586,
},
["Aspirante"] = {
315590,
315591,
315592,
},
["Elusivo"] = {
315607,
315608,
315609,
},
["Lacrima di Azeroth"] = {
315613,
315629,
},
["Gioielli Adornati dei Voldunai"] = {
315616,
},
["Carota con Spezie Esotiche"] = {
315623,
},
["Rame di Guerra dei Marefiero"] = {
315627,
},
["Tomo dell'Oratore delle Maree"] = {
315628,
},
["Fregio del Soldato Caduto"] = {
315638,
315649,
},
["Statuetta di Jani"] = {
315663,
},
["Verdastri Colline di Rovostrozzo"] = {
315682,
},
["Vuoto Caricato"] = {
315736,
},
["Trasmutazione Cristallo"] = {
315756,
},
["Draco dei Quattro Venti"] = {
315847,
},
["Mangialettere"] = {
315987,
},
["Impostazione Mappa Chiave del Potere: Operazione: Meccagon - Discarica"] = {
316052,
},
["Impostazione Mappa Chiave del Potere: Operazione: Meccagon - Officina"] = {
316053,
},
["Predone delle Distese"] = {
316275,
},
["Terrore dei Cieli dei Nomadi"] = {
316276,
},
["Dondolamento Mordicchio Succoso"] = {
316317,
},
["Drone Malevolo"] = {
316337,
},
["Fuco Barbigliombra"] = {
316339,
},
["Brulicatore Malvagio"] = {
316340,
},
["Parassita Semovente"] = {
316343,
},
["Zoccolorapido Elusivo"] = {
316493,
},
["Divoramento Vitalità"] = {
318294,
},
["Pianta Sferzante Lamentosa"] = {
316627,
},
["Minizanna"] = {
316628,
},
["Esperimento 13"] = {
316629,
},
["Trapanamente Risvegliato"] = {
316637,
},
["Nucleo di Fusione Collassato"] = {
316706,
},
["Lampo di Consapevolezza"] = {
318299,
},
["Segugio Animoso di Ren"] = {
316722,
},
["Xinlao"] = {
316723,
},
["R'nfrsc"] = {
316736,
316738,
316739,
316740,
316741,
},
["Verità Sussurrate"] = {
316780,
},
["Verità Ineffabile"] = {
318303,
318484,
},
["Alpaca Primopelo"] = {
316802,
},
["Appendice Distorta"] = {
318481,
318482,
318483,
1227297,
},
["Suono della Chiamata"] = {
316914,
},
["Combinamente della Confusione"] = {
316937,
},
["Berrettino di Grande Inverno"] = {
316934,
},
["Discesa Draconica"] = {
316944,
},
["Occhio Cavato di N'zoth"] = {
316985,
},
["Obelisco del Sole"] = {
316991,
},
["Assalto Lampo"] = {
429373,
436463,
},
["Reclutamento: Lancieri Ramkahen Veterani"] = {
317057,
},
["Reclutamento: Invocascintille Rajani Veterani"] = {
317059,
},
["8.3 Missions - Uldum Accord - Troops Unlocked"] = {
317063,
},
["8.3 Missions - Rajani  - Troops Unlocked"] = {
317064,
},
["Devastazione del Crepuscolo"] = {
318276,
318477,
318478,
1225045,
},
["Sofficiotto Caldomanto"] = {
317177,
},
["Kit da Barba di Bebri"] = {
317204,
},
["Teschio Toccato dal Vuoto"] = {
317210,
318407,
},
["Elisir di Stagnofosco"] = {
317216,
},
["Totem Souvenir Toccato dal Vuoto"] = {
317938,
},
["Guinzaglio per Mascotte Tentacolo del Vuoto"] = {
317219,
},
["Occhiali del Vuoto Ultrasensibili"] = {
317222,
},
["Stelle Infinite"] = {
318274,
318487,
318488,
1227211,
},
["Illusione: Confine del Vuoto"] = {
317273,
},
["Lancio Pozione"] = {
333213,
},
["Veleno Insidioso"] = {
1302568,
},
["Fiorriposo"] = {
317741,
},
["Croccosuccoso Maturo"] = {
317742,
},
["Potenziamento Draconico"] = {
317860,
393438,
},
["Codice del Districamento"] = {
317978,
},
["Falena Brillante Setosa"] = {
318051,
},
["Alalacera dell'Araldo della Morte"] = {
318052,
},
["Vespro dello Stormo del Velo"] = {
318107,
},
["Dissolutore d'Insetti"] = {
318164,
331009,
331015,
},
["[DNT] Credit - Chunk of Meat"] = {
318170,
},
["[DNT] Credit - Bug Meat"] = {
318173,
},
["[DNT] Credit - Void Meat"] = {
318180,
},
["Vitalità Crescente"] = {
318270,
318495,
318499,
},
["Mente Concentrata"] = {
318269,
318494,
318498,
},
["Impeto Letale"] = {
318268,
318493,
318497,
},
["Impulso di Corsa"] = {
318266,
318492,
318496,
},
["Cucciolo di Barbigliombra"] = {
318300,
318321,
318333,
},
["Risolutezza Determinata"] = {
318378,
},
["Reclutamento: Truppa di Veterani da Mischia"] = {
318427,
},
["Reclutamento: Truppa di Veterani da Distanza"] = {
318428,
},
["Reclutamento: Truppa di Veterani in Sella"] = {
318429,
},
["Reclutamento: Truppa di Veterani Figli dell'Acqua"] = {
318430,
},
["Ammasso di Uova di Aqir"] = {
318453,
},
["Spettacolo Privato"] = {
318593,
},
["Occhi Onniscienti"] = {
318571,
},
["Renny"] = {
318876,
},
["Creazione Pergamena della Putrefazione d'Anima Sigillata"] = {
319035,
},
["Combinazione"] = {
319109,
363809,
420286,
463482,
1254539,
1255825,
1255826,
1255827,
1255828,
},
["Dono della Luce"] = {
1253116,
},
["Campo di Boccioli"] = {
319191,
},
["Cristallo d'Animum Spaccato"] = {
319892,
},
["Proprietà della Terra Desolata"] = {
319983,
},
["Ricoperto di Poltiglia"] = {
378423,
379011,
},
["Prosciugamento della Poltiglia"] = {
320616,
},
["Attrezzi di Niya: Ricci"] = {
320659,
},
["Attrezzi di Niya: Veleno"] = {
320660,
},
["Scuotimento Vigoroso"] = {
320669,
},
["Salmo Alleviante"] = {
336165,
},
["Stalattite Spaventosa"] = {
333393,
},
["Protezione della Trinità"] = {
333373,
},
["Artiglio di Endereth"] = {
337038,
},
["Bolas a Bomba"] = {
321295,
},
["RSVP: Baronessa Vashj"] = {
321317,
321546,
},
["Gancio Raccoglitore"] = {
330485,
},
["Libro dell'Organizzazione delle Feste di Temel"] = {
321443,
},
["Player Choice Window: Guests [DNT]"] = {
321451,
},
["RSVP: Dama Baccaluna"] = {
321484,
321551,
},
["RSVP: La Contessa"] = {
321485,
321584,
},
["RSVP: Mikanikos"] = {
321486,
321555,
},
["RSVP: Onore 5"] = {
321487,
},
["RSVP: Onore 6"] = {
321488,
},
["Visione Ingannatrice"] = {
321578,
},
["RSVP: Alexandros Mograine"] = {
321586,
},
["RSVP: Capitano della Caccia Korayn"] = {
321589,
},
["RSVP: Polemarco Adrestes"] = {
321591,
},
["RSVP: Squartacus e Mazzafaccia"] = {
321593,
},
["RSVP: Chufa"] = {
321597,
},
["RSVP: Custode delle Cripte Kassir"] = {
321599,
},
["RSVP: Droman Aliothe"] = {
321601,
},
["RSVP: Gran Maestro Vole"] = {
321603,
},
["RSVP: Kleia e Pelagos"] = {
321605,
},
["RSVP: Architetto della Piaga Marileth"] = {
321607,
},
["RSVP: Sika"] = {
321609,
},
["Contratto - Decorazioni Tradizionali"] = {
321611,
},
["Contratto - Specchi del Mistero"] = {
321613,
},
["Contratto - Ricordi Mortali"] = {
321615,
},
["Contratto - Decorazione 4"] = {
321617,
},
["Contratto - Rituali di Redenzione"] = {
321619,
},
["Contratto - Scorci Selvaggi"] = {
321621,
},
["[DNT] First Letter"] = {
321623,
},
["[DNT] Second Letter"] = {
321624,
},
["[DNT] Third Letter"] = {
321625,
},
["[DNT] Fourth Letter"] = {
321626,
},
["Contratto - Caliceamaro"] = {
321637,
},
["Contratto - Intrattenimento 4"] = {
321639,
},
["Contratto - Ora del Tè di Tubbins"] = {
321641,
},
["Contratto - Dolci Divini"] = {
321643,
},
["Contratto - Funghi a Sorpresa"] = {
321645,
},
["Contratto - Rinfresco 4"] = {
321647,
},
["Contratto - Venthyr Volontari"] = {
321649,
},
["Contratto - Riserve Litogene"] = {
321651,
},
["Contratto - Armata di Maldraxxus"] = {
321656,
},
["Contratto - Sicurezza 4"] = {
321658,
},
["Palo di Animum"] = {
326980,
},
["Pozione dell'Essenza Oscurante"] = {
321899,
},
["Ordigno Empireo"] = {
345539,
345542,
345543,
},
["Fumo Accecante"] = {
321985,
},
["Camuffamento: Rattofauce"] = {
322006,
},
["Frenesia Sfuggente"] = {
322013,
},
["Pozione dell'Animum Sacrificale"] = {
322302,
},
["Posizionamento Bocciolo d'Animum"] = {
322325,
},
["Elmo di Ombracciaio"] = {
322590,
},
["Paraspalle di Ombracciaio"] = {
322593,
},
["Invigorimento del Bosco"] = {
322721,
},
["Stratagemma Vile"] = {
336747,
},
["Dono dell'Arconte"] = {
345474,
345502,
},
["Infusione Catalizzatore"] = {
323169,
},
["Beneficio: Acqua Infusa d'Animum"] = {
323208,
},
["Beneficio: Corona dell'Onore"] = {
323289,
},
["Beneficio: Guardaroba Stregato"] = {
323290,
},
["Beneficio: Funghi Vincolanti"] = {
323291,
},
["Beneficio: Campana del Raduno"] = {
323293,
},
["Beneficio: Teiera Fortunata di Tubbins"] = {
323294,
},
["Beneficio: Osso di Ossoduro"] = {
323295,
},
["Beneficio: Festa nella Pozza dei Dragatori"] = {
323296,
},
["Beneficio: Beneficio 9"] = {
323297,
},
["Beneficio: Permesso di Correre"] = {
323298,
},
["Beneficio: Beneficio 11"] = {
323299,
},
["Beneficio: Beneficio 14"] = {
323300,
},
["Beneficio: Beneficio 13"] = {
323301,
},
["Beneficio: Beneficio 12"] = {
323302,
},
["Beneficio: Beneficio 15"] = {
323303,
},
["Chiave del Piano 6"] = {
323596,
},
["Chiave del Piano 11"] = {
323598,
},
["Chiave del Piano 16"] = {
323600,
},
["Chiave del Piano 21"] = {
323601,
},
["Pulizia Mani"] = {
323602,
},
["Stivaletti dell'Anima"] = {
323609,
},
["Infusione Spirito"] = {
323617,
},
["Vitalità dell'Anima"] = {
323755,
},
["Schermaglia Eterna"] = {
323760,
},
["Vincoli Eterni"] = {
323761,
},
["Attributi Sacri"] = {
323762,
},
["Convocazione degli Spiriti"] = {
440335,
},
["Melma Vorace"] = {
323826,
},
["Spargimento Polvere da Sparo"] = {
323836,
},
["Giavellotto Perforatore di Ali"] = {
323925,
},
["Rimozione Testa"] = {
323959,
},
["Tonico dello Spirito di Squadra"] = {
324038,
},
["Potenziamento d'Armatura Desolato Pesante"] = {
324088,
},
["Chiave del Piano 26"] = {
324179,
},
["Chiave del Piano 31"] = {
324180,
},
["Chiave del Piano 36"] = {
324181,
},
["Chiave del Piano 41"] = {
324182,
},
["Raccolta Fiamma Eterna"] = {
324280,
},
["Kill Credit [DNT]"] = {
345283,
345284,
371173,
379042,
382910,
383711,
383720,
383721,
398425,
401143,
404863,
404886,
453108,
463341,
1237190,
1270789,
1286182,
},
["Longevità Alchemica"] = {
324375,
},
["Longevità Culinaria"] = {
324376,
},
["Bardatura di Cuoio Desolato"] = {
324454,
},
["Lumiole Legate"] = {
343958,
},
["Corruzione - Impeto Letale 1"] = {
324680,
},
["Attributi Eterni"] = {
324773,
},
["Dismiss [DNT]"] = {
358933,
},
["Chakram della Morte"] = {
440343,
},
["Tattiche della Caccia Selvaggia"] = {
325066,
},
["Campana Tubolare Untrice"] = {
325142,
},
["Aculei di Ferro"] = {
351867,
},
["250 Stigia"] = {
325275,
},
["3 Anime Liberate"] = {
325318,
},
["Kill Credit - Construct Parts"] = {
325387,
},
["Estrazione Ricordo"] = {
336571,
336679,
337132,
337365,
337487,
339388,
339569,
339821,
340373,
340386,
},
["Codice del Riposizionamento"] = {
325624,
},
["Risonatore Arcontico"] = {
325651,
},
["Tranquillizzazione Passosetoso"] = {
325722,
326008,
},
["Sciame Adattivo"] = {
440342,
},
["Fregio dell'Armata dell'Oscurità"] = {
325776,
},
["Rilascio Offerta"] = {
325786,
},
["Gloria"] = {
353577,
364934,
},
["Ondata Primordiale"] = {
440347,
},
["Pietra del Ritorno di Selvarden"] = {
326064,
},
["Corno da Guerra del Barone"] = {
326315,
},
["Inceneritore Scagliabollente"] = {
326390,
},
["16° anniversario di WoW"] = {
326396,
},
["Tortina con Sorpresa Ricucita"] = {
326411,
},
["Ping Stoneborn [DNT]"] = {
326442,
},
["Lancio Corona"] = {
326457,
},
["Richiamo di Accordino"] = {
326525,
},
["Arsenale di Heirmir: Gemma Midollare"] = {
326572,
},
["Lama Runica di Kein"] = {
326741,
},
["Borsa di Insetti Raccapriccianti"] = {
326750,
},
["Armamenti dei Kyrian"] = {
326813,
},
["Armamenti di Maldraxxus"] = {
326814,
},
["Armamenti dei Silfi"] = {
326815,
},
["Armamenti dei Venthyr"] = {
326816,
},
["Tessibosco Intricato dei Silfi"] = {
326818,
},
["Difensore Kyrian Venerabile"] = {
326819,
},
["Lama d'Ossa Storica di Maldraxxus"] = {
326820,
},
["Reliquia Antica dei Venthyr"] = {
326821,
},
["Tentacolo di Poltiglia"] = {
336022,
},
["Fede Spinosa"] = {
338388,
},
["Richiamo Acchiappamosche"] = {
327002,
},
["Ripristino Costrutto"] = {
329065,
},
["Urto di Silfaglia"] = {
440196,
},
["Cattura dei Sogni"] = {
327166,
},
["Richiamo di Atticus"] = {
327203,
},
["Lancio Gormino"] = {
327259,
339634,
346010,
},
["Trappola d'Animum"] = {
327271,
},
["Reindirizzamento Elementale"] = {
327273,
},
["Fronte Gelido"] = {
327284,
436573,
436577,
},
["RSVP: Testaroccia"] = {
327299,
},
["RSVP: VIP 17"] = {
327303,
},
["RSVP: VIP 18"] = {
327308,
},
["RSVP: VIP 19"] = {
327313,
},
["RSVP: VIP 20"] = {
327318,
},
["Evocazione: Fiutacadaveri"] = {
327360,
},
["Comando Disciplinare"] = {
327365,
},
["Trinary Efflux"] = {
327372,
},
["Star Shower"] = {
327374,
},
["Chase the Sun"] = {
327376,
},
["Dark Star"] = {
327377,
},
["Steel Leaves"] = {
327378,
},
["Ethereal Shape"] = {
327379,
},
["Personal Growth"] = {
327380,
},
["Master of Shapes"] = {
327381,
},
["Continuing Stampede"] = {
327382,
},
["Controlled Affinity"] = {
327383,
},
["High Winds"] = {
327384,
},
["Artigliamassacro Colossale"] = {
327405,
},
["Ragno da Guerra Malvagio"] = {
327407,
327408,
},
["Potenziale Esteso"] = {
327489,
},
["Frammenti Glaciali"] = {
327492,
},
["Richiamo di Marz"] = {
327556,
},
["Richiamo di Bollirose"] = {
327580,
},
["Fischio"] = {
327618,
},
["Decreto: Favore della Baronessa Vashj"] = {
327766,
},
["Decreto: Stima della Baronessa Vashj"] = {
327767,
},
["Decreto: Dono della Baronessa Vashj"] = {
327769,
},
["Risolutezza Incrollabile"] = {
327782,
327783,
327785,
},
["Germoglio di Treant"] = {
327824,
},
["Carne Pepata in Decomposizione"] = {
327829,
},
["Ramoscello Rinvigorente"] = {
343656,
},
["Intrappolamento Mefil"] = {
327923,
},
["Visione Cieca"] = {
328141,
},
["Corno di Chirorrore Cavo"] = {
328192,
},
["[PH] Potency Conduit - Class - Spec - Potency Trait 1"] = {
328242,
},
["Il Passato è Passato"] = {
328257,
},
["Meditazione in Combattimento"] = {
328266,
},
["Rigenerazione Sacra"] = {
328301,
},
["Sepsi"] = {
440332,
},
["Zannavenefica"] = {
402124,
1291718,
},
["Offerta Pietra del Peccato"] = {
328524,
},
["Venti Taglienti"] = {
433082,
433184,
433185,
433186,
},
["Assorbimento di Ultimo Limo"] = {
328603,
},
["Mazzo dell'Indomabile di Lunacupa"] = {
328741,
},
["Prospettiva Dorata"] = {
328891,
},
["Ambizione Smisurata"] = {
328902,
},
["Barlume Invidioso"] = {
328906,
},
["Evocazione: Fiore Spriggan 02"] = {
328939,
},
["Summon Spriggan [DNT]"] = {
328942,
342036,
},
["Peccati d'Orgoglio"] = {
329012,
},
["Tela di Ragno Molto Appiccicosa"] = {
329023,
},
["Resistenza al Sacro Limitata"] = {
329028,
},
["Piuma Lussuosa"] = {
329049,
},
["Zampa di Coniglio Ombroso"] = {
329058,
},
["Squartamento dell'Idra"] = {
329074,
},
["Acceleratore Idrodinamico"] = {
329169,
},
["Specchio Deformato"] = {
335253,
},
["Musica del Bastione"] = {
329289,
344873,
344912,
},
["Anello con Sigillo dei Re Tormentati"] = {
335266,
},
["Mazzo della Voracità di Lunacupa"] = {
329446,
},
["Vera del Legno del Riposo"] = {
329490,
},
["Germoglio di Rovomarcio"] = {
329536,
},
["Lancio Frammento"] = {
329582,
},
["Scodella di Pretzel della Festa della Birra"] = {
329585,
},
["Pretzel alla Birra della Festa della Birra"] = {
329593,
},
["Combinazione Granuli"] = {
329634,
},
["[DNT] Kill Credit: Throwin Skull"] = {
329660,
},
["Corno da Battaglia di Draka"] = {
329690,
350532,
},
["Disturbatore Gravimetrico"] = {
330744,
},
["Coro Cremisi"] = {
344806,
},
["Liquido Caustico"] = {
329756,
},
["Catene della Devastazione"] = {
336735,
},
["Coraggio Acuto"] = {
329778,
},
["Pietra del Tremore Profondo"] = {
336739,
},
["Totem della Stretta d'Ombra"] = {
329878,
331523,
},
["Glimr"] = {
329900,
},
["+ 20 Ingegneria di Shadowlands"] = {
329998,
},
["Ocarina dell'Evocanebbie"] = {
330067,
332299,
332300,
332301,
332304,
332305,
332306,
332307,
},
["Servan Svincolato"] = {
330080,
330733,
330734,
330747,
330765,
},
["Occhio Sinistro"] = {
330127,
},
["Occhio Destro"] = {
330128,
},
["Dolce di Riso Lunare"] = {
330129,
},
["Dispositivo Quantico Imperscrutabile"] = {
330323,
348098,
},
["Posizionamento Equalizzatore d'Animum"] = {
330548,
},
["Maschera del Dio della Morte"] = {
330596,
},
["Galleggiante di Oribos"] = {
330634,
},
["Set: Stoffa del Pretendente Terrificante"] = {
330794,
330798,
},
["Set: Cuoio del Pretendente Terrificante"] = {
330801,
330802,
},
["Set: Maglia del Pretendente Terrificante"] = {
330803,
330805,
},
["Set: Piastre del Pretendente Terrificante"] = {
330806,
330807,
},
["Set: Piastre del Pretendente Sinistro"] = {
330823,
330824,
},
["Set: Maglia del Pretendente Sinistro"] = {
330825,
330826,
},
["Set: Cuoio del Pretendente Sinistro"] = {
330827,
330828,
},
["Set: Stoffa del Pretendente Sinistro"] = {
330829,
330830,
},
["Set: Piastre del Pretendente Famigerato"] = {
330835,
330836,
},
["Set: Maglia del Pretendente Famigerato"] = {
330837,
330838,
},
["Set: Cuoio del Pretendente Famigerato"] = {
330839,
330840,
},
["Set: Stoffa del Pretendente Famigerato"] = {
330841,
330842,
},
["Attivazione Custode delle Anime"] = {
330929,
},
["Set: Piastre del Gladiatore Corrotto"] = {
330932,
},
["Set: Maglia del Gladiatore Corrotto"] = {
330933,
},
["Set: Cuoio del Gladiatore Corrotto"] = {
330934,
},
["Set: Stoffa del Gladiatore Corrotto"] = {
330935,
},
["FA7-INC3"] = {
330997,
331007,
},
["Infuriamorbo"] = {
331011,
},
["Bomba delle Radici"] = {
331150,
},
["Braci della Forgia dell'Anima"] = {
336745,
},
["Individuatore dei Demoni di Pietra"] = {
331263,
},
["Riserva dell'Ambasciatore"] = {
331354,
},
["Rinforzo Abominevole"] = {
331389,
},
["Piccolo Eddie"] = {
331427,
},
["Camuffamento da Costrutto"] = {
331630,
},
["Puzzolente"] = {
331462,
},
["Ora Più Oscura"] = {
337539,
},
["Preparazione Impegnativa"] = {
331580,
},
["Duellante Impavido"] = {
331584,
},
["Cercaguai"] = {
331586,
},
["Distruzione Nucleo Forgianima"] = {
331674,
},
["Teach Legendary Powers (DNT)"] = {
331736,
},
["Fregio dei Silfi della Notte"] = {
331869,
},
["Supersforzo"] = {
334974,
},
["Amalgama del Peccato"] = {
331938,
331940,
331941,
331943,
331944,
331945,
331948,
331949,
331950,
332085,
332086,
332087,
332088,
332089,
332090,
332091,
332092,
332093,
332103,
332104,
332105,
332106,
332107,
332108,
332109,
332110,
332111,
332122,
},
["Pozione di Cura dell'Anima"] = {
331974,
},
["Pozione di Mana dell'Anima"] = {
331978,
},
["Blocco Sacro"] = {
332121,
},
["Pietra del Peccato Sgretolata"] = {
332134,
},
["Equipaggiamento dell'Isola dell'Esilio"] = {
332194,
},
["Morte e Disperazione"] = {
335177,
},
["Catena di Gargon Arrugginita"] = {
332211,
},
["Crema da Viso Luccicante"] = {
332214,
},
["Squeak!"] = {
332235,
},
["Cervo delle Rune Foglialosca"] = {
332243,
},
["Cervo delle Rune del Risvegliatore"] = {
332244,
},
["Cervo delle Rune Invernale"] = {
332245,
},
["Cervo delle Rune Foglialosca Incantato"] = {
332246,
},
["Cervo delle Rune del Risvegliatore Incantato"] = {
332247,
},
["Cervo delle Rune Invernale Incantato"] = {
332248,
},
["Cavalcatore Brumaluce"] = {
332252,
},
["Falenarden Battivespro"] = {
332256,
},
["Aliante dello Struzzo dei Cieli"] = {
332308,
},
["Mangiatore di Anime del Gladiatore Peccatore"] = {
332400,
},
["Tauralus da Guerra"] = {
332455,
},
["Tauralus della Piaga Corrotta"] = {
332456,
},
["Tauralus Zoccolo Osseo"] = {
332457,
},
["Tauralus Prescelto"] = {
332460,
},
["Tauralus da Guerra Corazzato"] = {
332462,
},
["Tauralus della Piaga Corrotta Corazzato"] = {
332464,
},
["Tauralus Zoccolo Osseo Corazzato"] = {
332466,
},
["Tauralus Prescelto Corazzato"] = {
332467,
},
["Zannacruenta Dorsoinfermo"] = {
332478,
},
["Squartaspine"] = {
332480,
},
["Cinghiale Scheletrico della Fendiossa"] = {
332482,
},
["Zannacruenta Vivace"] = {
332484,
},
["Chiamata all'Azione di Bron"] = {
333950,
},
["Pietre del Peccato"] = {
332563,
},
["Cassa Manomessa"] = {
437334,
},
["Armonia Arcana"] = {
332769,
},
["Pulizia Energica"] = {
332770,
},
["Alatorva Orrido"] = {
332882,
},
["Stridente dei Bastioni"] = {
332903,
},
["Alatorva del Mietitore"] = {
332904,
},
["Volatile di Ultimo Limo"] = {
332905,
},
["Gargon dell'Inquisizione"] = {
332923,
},
["Gargon di Oblio del Peccato"] = {
332927,
},
["Tempesta d'Aspirazione"] = {
332928,
},
["Gargon della Cripta"] = {
332932,
},
["Gargon da Battaglia del Desiderio"] = {
332949,
},
["Fire Proc (DNT)"] = {
332950,
},
["Gargon da Battaglia della Lapide"] = {
333021,
},
["Gargon da Battaglia Silessa"] = {
333023,
},
["Divoratore Leale"] = {
333027,
},
["Incantamento Febbrile"] = {
333030,
},
["Esplosione Perpetua Contenuta"] = {
356259,
364938,
},
["Del Tramonto e dell'Alba"] = {
337746,
},
["Cielo Fuso"] = {
333167,
},
["Talismano della Fermezza"] = {
337260,
},
["Rabbia Imperitura"] = {
355297,
},
["Apprendimento Progetto"] = {
335623,
},
["Benedizione del Re del Sole"] = {
333313,
},
["Semi della Crescita Sfrenata"] = {
356218,
364735,
},
["Condotto Elementale"] = {
356250,
364734,
},
["Camuffamento della Casata Landalivida"] = {
333367,
},
["Polvere d'Ombra Rinvigorente"] = {
340080,
},
["Camuffamento Posseduto"] = {
333625,
},
["TEST - Optional Reagent Messaging (DNT)"] = {
333658,
333659,
333660,
},
["Mazzo del Riposo di Lunacupa"] = {
333721,
},
["Ragnatela del Riposo"] = {
333734,
},
["Ragnetto Arrossito"] = {
333794,
},
["Iralino"] = {
333795,
},
["Prole della Luce Vincolata"] = {
333796,
},
["Tomo Animato"] = {
333797,
},
["Paludino Primordiale"] = {
333799,
},
["Anima Oppressa"] = {
333800,
},
["Emozione Grezza"] = {
333802,
},
["Bestiaroccia Intrappolata"] = {
333803,
},
["Messaggero di Corte"] = {
333804,
},
["Kop"] = {
333819,
},
["Cucciolo di Alatorva Cremisi"] = {
333865,
},
["Cucciolo di Alatorva Violetto"] = {
333868,
},
["Mazzo della Putrescenza di Lunacupa"] = {
333885,
},
["Esplosione Putrida"] = {
347047,
},
["Potenza PvP 9.0"] = {
334108,
},
["Trampoliere Sereno"] = {
334138,
},
["Airone Alaperlacea"] = {
334139,
},
["Acaro dell'Animum Divorante"] = {
334141,
},
["Predatore Gorm"] = {
334142,
},
["Pungitore Gorm"] = {
334143,
},
["Pungiradice Gorm"] = {
334144,
},
["Larvy"] = {
334145,
},
["Melmalercia, nel Ruolo di G'huun"] = {
334146,
},
["Scavaterra Affamato"] = {
334149,
},
["Brezza di Salice"] = {
334150,
},
["Puledro Onirico Stellare"] = {
334151,
},
["Falena Brillante Lanuginosa"] = {
334153,
},
["Falena delle Spore Polverosa"] = {
334154,
},
["Alalucente d'Ambra"] = {
334155,
},
["Fuffola"] = {
334156,
},
["Cucciolo di Piumanube"] = {
334157,
},
["Riecheggiatore Gioioso"] = {
334158,
},
["Rocco"] = {
334159,
},
["Schivio"] = {
334160,
},
["Creazione Acchiappasogni dei Silfi"] = {
334176,
},
["Icore Cristallizzato"] = {
334271,
},
["Avvizziluce"] = {
334292,
},
["Metamorfosi Imperfetta"] = {
334307,
},
["Afflizione Nefanda"] = {
334311,
},
["Umpfazione!"] = {
334340,
},
["Fiducioso"] = {
334341,
},
["Prestanza Marziale Limitata"] = {
334343,
},
["Prestanza Marziale Estesa"] = {
334345,
},
["Ghianda Beccata"] = {
334348,
},
["Lettura Diario"] = {
334349,
336076,
336077,
336078,
336079,
336080,
336082,
336083,
336084,
336085,
336086,
336087,
336088,
},
["Culla di Semebrado"] = {
334352,
},
["Masticaradure Spinafauce"] = {
334364,
},
["Acidalingua Pallido"] = {
334365,
},
["Predatore Mantolume Selvaggio"] = {
334366,
},
["Falince della Lealtà"] = {
334382,
},
["Falince dell'Umiltà"] = {
334386,
},
["Falince del Coraggio"] = {
334391,
},
["Unione Attrezzi"] = {
334397,
},
["Falince della Purezza"] = {
334398,
},
["Falince Eterna della Purezza"] = {
334403,
},
["Falince Eterna del Coraggio"] = {
334406,
},
["Compito Nobile"] = {
334407,
},
["Falince Eterna della Lealtà"] = {
334408,
},
["Falince Eterna dell'Umiltà"] = {
334409,
},
["Candela Testa Rossa"] = {
334413,
},
["Barriera del Guardiano"] = {
334428,
},
["Barriera della Sentinella"] = {
334431,
},
["Larion di Vento Argentato"] = {
334433,
},
["Pozione della Forza Inusuale"] = {
334436,
},
["Pietra dell'Anima \"In Prestito\""] = {
334438,
},
["Residuo d'Animum"] = {
334443,
},
["Balsamo di Ultimo Limo"] = {
334448,
},
["Riparazione sul Campo"] = {
334453,
},
["Braci Tascabili"] = {
334458,
},
["Calcamorte della Rigenerazione"] = {
334482,
},
["Cappello da Festa Rosa"] = {
334499,
},
["Vigore di Bryndaor"] = {
334501,
},
["Vincolo del Predatore"] = {
344384,
344400,
},
["Organo Tisico Viscido"] = {
334512,
},
["Arma Runica Cremisi"] = {
334525,
},
["Maschera da Festa dei Silfi"] = {
334537,
},
["Corona del Virtuoso"] = {
334548,
},
["Dominio di Malacarne"] = {
334580,
},
["Favore di Koltira"] = {
334583,
},
["Nube di Cenere"] = {
334647,
},
["Cenere Oscurante"] = {
334667,
},
["Lancio Trappola dell'Inseguitore d'Anime"] = {
334670,
},
["Cronache Cicloniche"] = {
334680,
},
["Stretta dell'Imperituro"] = {
334724,
},
["Tomo del Potere"] = {
334768,
386859,
},
["Coesione Alare"] = {
334776,
},
["Piumanube Dorato"] = {
334789,
},
["Evocazione: Grinfiafurente Argenteo"] = {
334793,
},
["Zibellino"] = {
334796,
},
["Cucciolo di Scagliachiara"] = {
334798,
},
["Presenza Ispiralitrice"] = {
334802,
},
["Fibra Arricchita"] = {
334833,
},
["Errante Rianimato"] = {
334836,
},
["Addestramento dei Gargon"] = {
334850,
},
["Fango Corrosivo"] = {
334863,
},
["Fango Appiccicoso"] = {
347411,
},
["Richiamo della Guerra"] = {
334885,
},
["Riflesso Disperante"] = {
334886,
},
["Mostruosità Frenetica"] = {
334888,
},
["Certezza della Morte"] = {
334898,
},
["Vibrante d'Ira"] = {
334935,
},
["Fiamme del Coraggio"] = {
334962,
},
["Evocazione: Lumiola Blu"] = {
334982,
},
["Evocazione: Dragone dell'Etere Blu"] = {
334985,
},
["Lumiola Benevola"] = {
334987,
},
["Evocazione: Lumiola Rosa"] = {
334989,
},
["Evocazione: Testuggine Draconica Olivastra"] = {
334991,
},
["Evocazione: Morsicatore della Conchiglia Argentea"] = {
335050,
},
["Cucciolo di Zampadoro"] = {
335053,
},
["Evocazione: Volpino Arancione"] = {
335060,
},
["Evocazione: Volpino Rosso"] = {
335062,
},
["Trampoliere Dorato"] = {
335076,
},
["Evocazione: Gru Argentea"] = {
335080,
},
["Trampoliere Divorato"] = {
335083,
},
["Indaco"] = {
335085,
},
["Puledro Celeste Vivace"] = {
335087,
},
["Mangiatore Suggestionabile"] = {
335102,
},
["Raccolta Poltiglia"] = {
335123,
},
["Saltatore"] = {
335214,
1305392,
},
["Briglie"] = {
335216,
},
["Spaccatuono"] = {
335229,
},
["Muro"] = {
335239,
},
["Signore della Battaglia"] = {
335274,
},
["Collettore di Tributi"] = {
335276,
},
["Squilibrato"] = {
335282,
},
["Lira Eoniana"] = {
335437,
},
["Sfruttatore"] = {
335451,
},
["Colpo Duraturo"] = {
335458,
},
["Testa di Pipistrello"] = {
335484,
},
["Cadenza di Fujieda"] = {
335555,
},
["Borsa di Munizioni"] = {
356264,
364741,
},
["Portatore di Morte"] = {
335567,
},
["Vespro della Lucidità"] = {
356503,
},
["Talismano dell'Alacrità"] = {
338127,
1239929,
},
["Volontà del Berserker"] = {
335594,
},
["Talismano della Persistenza"] = {
338075,
},
["Talismano della Discordia"] = {
338130,
},
["Talismano del Beneficio 5"] = {
335624,
},
["Talismano della Concentrazione"] = {
335845,
},
["Pergamena del Teletrasporto: Teatro del Dolore"] = {
335671,
},
["Braccio di Oonar"] = {
335698,
},
["Sigillo dei Ricordi Infestanti"] = {
335700,
},
["Convergenza Armonica"] = {
335714,
},
["Zannaossea Corpulento"] = {
335753,
},
["Zannaossea Funesto"] = {
335755,
},
["Riverbero Sismico"] = {
335758,
},
["Filatela Luminoso"] = {
335762,
},
["Cucciolo di Plasmaossa"] = {
335764,
},
["Sputaveleno Brulicante"] = {
335765,
},
["Alla Ricerca di Darion"] = {
335785,
},
["Tormento d'Angoscia"] = {
335840,
},
["Talismano del Beneficio 7"] = {
335852,
},
["Olio della Forza Eterea"] = {
335861,
},
["Distruzione Pietra del Peccato"] = {
335862,
},
["Armonia Terrestre"] = {
335886,
},
["Nucleo della Marea Primordiale"] = {
335889,
},
["Totem della Marea dello Spiritista"] = {
335891,
},
["Focus Naturale di Jonat"] = {
335893,
},
["Attuatori della Lava Primordiale"] = {
335895,
},
["Ossa di Lupo del Taumaturgo"] = {
335897,
},
["Retaggio della Megera del Gelo"] = {
335899,
},
["Pustola Ribollente"] = {
335966,
},
["Timido Melvin"] = {
335969,
},
["Larva di Pidocchio della Piaga"] = {
335972,
},
["Larva di Necropidocchio"] = {
335974,
},
["Larva Banchettante"] = {
335977,
},
["Spina Turbinante"] = {
335979,
},
["Dorsosso"] = {
335980,
},
["Il Penitente"] = {
336011,
},
["Micromante"] = {
336020,
},
["Olio Invertebrato"] = {
336021,
},
["Unghia del Piede"] = {
336024,
},
["Mu'dud"] = {
336030,
},
["Vespa Alamarcia"] = {
336031,
},
["Ossazanna"] = {
336036,
},
["Alalacera Immaturo"] = {
336038,
},
["Alalacera Raccapricciante"] = {
336039,
},
["Grifalco d'Ossa Ricucite"] = {
336041,
},
["Grifalco della Morte Gigantesco"] = {
336042,
},
["Grifalco della Piaga Predatore"] = {
336045,
},
["Abilità di sopravvivenza"] = {
336055,
},
["Rinascita di Lava dell'Oratore del Vento"] = {
336063,
},
["Calcavespro Impavido"] = {
336064,
},
["Nube Riflettente"] = {
336069,
},
["Prisma d'Ombrofuoco"] = {
336143,
},
["Trasporto Celere"] = {
336159,
},
["Vesti del Collaboratore"] = {
336178,
},
["Richiesta di Duello"] = {
336219,
},
["Pettegolezzi Dilaganti"] = {
336238,
},
["Ombra Rassicurante"] = {
336239,
},
["Palato Raffinato"] = {
336243,
},
["Concentrazione Rapida"] = {
336266,
},
["Ragnetto Mangiasangue"] = {
336311,
},
["Apparato Armonioso"] = {
336314,
},
["Deposito d'Animum"] = {
336327,
336456,
345706,
347555,
},
["Ombre Cauterizzanti"] = {
336370,
},
["Resistenza Critica"] = {
336371,
},
["Scudo di Luce Pulsante"] = {
336465,
},
["Volta dei Cieli"] = {
336470,
},
["Riflesso Cristallino"] = {
336507,
},
["Beneficio: Specchio della Vanità"] = {
336527,
},
["Beneficio: Manichini d'Allenamento"] = {
336528,
},
["Beneficio: Beneficio 18"] = {
336529,
},
["Beneficio: Beneficio 19"] = {
336530,
},
["Beneficio: Slips"] = {
336531,
},
["Beneficio: Beneficio 21"] = {
336532,
},
["Visioni di Sire Denathrius"] = {
336533,
},
["Beneficio: Cappello da Festa dell'Alfiere della Festa"] = {
336534,
},
["Beneficio: Beneficio 24"] = {
336535,
},
["Beneficio: Beneficio 25"] = {
336536,
},
["Beneficio: Beneficio 26"] = {
336537,
},
["Beneficio: Beneficio 27"] = {
336538,
},
["Beneficio: Beneficio 28"] = {
336539,
},
["Beneficio: Beneficio 29"] = {
336540,
},
["Beneficio: Beneficio 30"] = {
336541,
},
["Scheggiola di Avvizzibosco"] = {
336586,
},
["Fronda del Risvegliatore"] = {
336588,
},
["Vigilanza della Guardia della Regina"] = {
336592,
},
["Radice del Setacciatore d'Anime"] = {
336606,
},
["Equilibrio Elementale"] = {
336730,
},
["Disfatta Ardente della Spaccacieli"] = {
336734,
},
["Elementi Profondamente Radicati"] = {
336738,
},
["Promemoria Ancestrale"] = {
336741,
},
["Apparato da Bracconaggio di Nesingwary"] = {
336743,
},
["Chiave dei Necroratori"] = {
336784,
},
["Comando Feroce"] = {
336819,
},
["Morso del Cobra del Destafiamme"] = {
336822,
},
["Fiamma della Battaglia"] = {
336841,
346746,
},
["Zanne Perforanti del Predatore di Rylak"] = {
336844,
},
["Focus Preciso dell'Artiglio dell'Aquila"] = {
336849,
},
["Nucleo Pulsante d'Abominio"] = {
336865,
},
["Focus della Brace"] = {
336866,
},
["Astuzia dell'Inseguitore di Serpenti"] = {
336870,
},
["Segreti della Veglia Impassibile"] = {
336878,
},
["Gemelli delle Sacerdotesse del Sole"] = {
336897,
},
["Assalti Frustranti del Predatore di Rylak"] = {
336901,
},
["Iniettori di Veleno Latente"] = {
336902,
},
["Frammenti d'Ossa del Macellaio"] = {
336907,
},
["Edificio: Pozza dei Dragatori"] = {
336912,
},
["Edificio: Sala del Corpo di Guardia"] = {
336913,
347294,
},
["Personale: Decoratori Dragatori"] = {
336914,
},
["Personale: Tecnici di Scena"] = {
336916,
},
["Personale: Ambasciatore"] = {
336918,
336937,
339146,
339147,
},
["Personale: Camerieri"] = {
336925,
},
["Personale: Buttafuori"] = {
336932,
},
["Beneficio: Anfitrioni"] = {
336980,
},
["Beneficio: Antipasto"] = {
336981,
},
["Beneficio: Assaggio d'Animum"] = {
336982,
},
["Beneficio: Sedie Comode"] = {
336983,
},
["Potenziamento: Lista degli Ospiti"] = {
336986,
336987,
336988,
},
["Cuorpeccato"] = {
337031,
},
["Aumento Conoscenza"] = {
337039,
},
["Reliquia della Sinergia Demoniaca"] = {
337057,
},
["Decreto: Dono di Mikanikos"] = {
337086,
},
["Decreto: Stima di Mikanikos"] = {
337088,
},
["Decreto: Favore di Mikanikos"] = {
337089,
},
["Decreto: Dono di Baccaluna"] = {
337103,
},
["Decreto: Stima di Baccaluna"] = {
337104,
},
["Decreto: Favore di Baccaluna"] = {
337105,
},
["Agonia Perpetua di Azj'aqir"] = {
337106,
},
["Ira Malefica"] = {
337122,
},
["Potenziale Implosivo"] = {
337135,
},
["Evocazione del Terrore dell'Inquisitore Tetro"] = {
337141,
},
["Forze dell'Incubo Cornuto"] = {
337146,
},
["Decreto: Dono della Contessa"] = {
337151,
},
["Decreto: Stima della Contessa"] = {
337152,
},
["Decreto: Favore della Contessa"] = {
337153,
},
["Nucleo Ardente della Pena del Ragno"] = {
337159,
},
["Braci degli Azj'aqir"] = {
337166,
},
["Follia degli Azj'aqir"] = {
337169,
},
["Sussurro di Yu'lon"] = {
337225,
},
["Tempesta dell'Araldo della Luce"] = {
337257,
},
["Braci della Divisa del Diabolico"] = {
337272,
},
["Ultimo Barilotto di Triplo Malto"] = {
337288,
},
["Mescita Vigorosa"] = {
337290,
},
["Condensatore dell'Ultimo Imperatore"] = {
337292,
},
["Ricapriola"] = {
337294,
},
["Tocco Fatale"] = {
337296,
},
["Delizia dell'Invocatore"] = {
337298,
},
["Scarica Proteica dei Gorm"] = {
337317,
},
["Piatto di Quiche di Gorm"] = {
337319,
},
["Tattiche Magistrali"] = {
337322,
337323,
337324,
},
["Fluorescenza"] = {
337327,
},
["Poltiglia Irradiata"] = {
337328,
},
["Poltiglia Iperreattiva"] = {
337329,
},
["Altocielo di Keefer"] = {
337334,
},
["Focus Torbido"] = {
337343,
},
["Lacrima del Mattino"] = {
337473,
},
["X'anshi, Ritorno dell'Arcivescovo Benedictus"] = {
337477,
},
["Tenuta Feroce di Xuen"] = {
337481,
},
["Accensione di Giada"] = {
337483,
},
["Canto Funebre di Orofea"] = {
337486,
},
["Angoscia Collettiva"] = {
337504,
},
["Lanterna Inestinguibile"] = {
435473,
},
["Potenziamento del Mezzo-Gigante"] = {
337532,
},
["Dono Lumenero"] = {
337534,
},
["Fortificazione di Vilfiamma"] = {
337545,
},
["Vigore di Shaohao"] = {
337570,
},
["Eletto Pazzo"] = {
337594,
},
["Devozione di Uther"] = {
337600,
},
["Impeto dell'Avanguardia"] = {
337638,
},
["Giudizio del Magistrato"] = {
337681,
},
["Vilnucleo Erratico"] = {
337685,
},
["Contratto del Maggiordomo"] = {
337694,
},
["Zolfo Ardente"] = {
345154,
},
["Talismano della Rapidità"] = {
337766,
},
["Inflorescenza del Pozzo Solare"] = {
337777,
},
["Spezzaombre, Alba del Sole"] = {
337812,
},
["Sigillo Inciso del Vendicatore Sacro"] = {
337831,
},
["Impostazione Mappa Chiave del Potere: Scia Necrotica"] = {
337836,
},
["Santuario del Protettore Ardente"] = {
337838,
},
["Impostazione Mappa Chiave del Potere: Piagafunesta"] = {
337839,
},
["Impostazione Mappa Chiave del Potere: Nebbie di Tirna Falcis"] = {
337840,
},
["Impostazione Mappa Chiave del Potere: Sale della Redenzione"] = {
337841,
},
["Impostazione Mappa Chiave del Potere: Guglie dell'Ascensione"] = {
337843,
},
["Impostazione Mappa Chiave del Potere: Teatro del Dolore"] = {
337844,
},
["Impostazione Mappa Chiave del Potere: L'Aldilà"] = {
337845,
},
["Impostazione Mappa Chiave del Potere: Profondità Sanguigne"] = {
337846,
},
["Baluardo della Giusta Furia"] = {
337847,
},
["Regno dei Re Eterni"] = {
337850,
},
["Vacanza Mattanza"] = {
337921,
},
["Passioni Carbonizzate"] = {
338138,
},
["Forza del Sangue"] = {
338385,
},
["Servizio Factotum: Deposito di Reagenti"] = {
338386,
},
["Utilizzo Flauto"] = {
338397,
339737,
346059,
},
["Specchio della Vanità"] = {
338414,
338585,
},
["Rinfresco d'Anime"] = {
338447,
358523,
},
["Eco di Eonar"] = {
338477,
},
["Bagliore di Sprizzaluce in Bottiglia"] = {
338502,
},
["Relazione Simbiotica"] = {
338506,
338507,
},
["Illusione: Ira del Peccato"] = {
338542,
},
["Illusione: Lama del Peccato"] = {
338554,
},
["Giuramento del Druido Anziano"] = {
338608,
},
["Circolo della Vita e della Morte"] = {
338657,
},
["Fiasca del Focus Profondo"] = {
338658,
},
["Visione Limpida di Oneth"] = {
338661,
},
["Pulsazione Arcanica Primordiale"] = {
338668,
},
["Raccomandazione: Ottimo Organizzatore di Feste"] = {
338674,
},
["Kaja'mente!"] = {
338715,
},
["Piccola Spezia Frizzante"] = {
338736,
},
["Promozione del Gruppo Locale"] = {
338740,
},
["Sacrificio della Vitalità"] = {
338743,
},
["Mantello Spirituale dell'Assassino"] = {
338784,
},
["Infusione Verdeggiante"] = {
338829,
},
["Lezione del Titano Oscuro"] = {
338831,
},
["Visione della Crescita Eterna"] = {
338832,
},
["Creazione Richiamo del Dominio"] = {
339047,
},
["Rinomata Furia di Ursoc"] = {
339056,
},
["Terzo Occhio del Carceriere"] = {
339058,
},
["Abbraccio Infuso di Luffa"] = {
339060,
},
["Retaggio del Dormiente"] = {
339062,
},
["Volontà dell'Ordine Naturale"] = {
339063,
},
["Bramosia del Grande Predatore"] = {
339139,
},
["Occhio della Simmetria Spaventosa"] = {
339141,
},
["Ninnolo Occhio Felino"] = {
339144,
},
["Tonico della Resistenza Vile"] = {
339227,
},
["[DNT] Combine Scrolls"] = {
339296,
},
["Rovi del Brivido Eterno"] = {
339303,
},
["Sagacia di Norgannon"] = {
339340,
},
["Mormorii nell'Oscurità"] = {
339343,
},
["Giudizio dell'Arbiter"] = {
339344,
},
["Proclamazione di Sephuz"] = {
339348,
},
["Esca di Fantaplasma Stabile"] = {
339351,
},
["Richiamo di Sabrina"] = {
339451,
},
["Richiamo del Dominio"] = {
339536,
},
["Calcapeccati Blanchy"] = {
339588,
},
["Cucciolo di Alatorva Pellepietrosa"] = {
339590,
},
["Penna Perduta"] = {
339593,
},
["Rana Arborea"] = {
339632,
},
["Conte"] = {
339668,
},
["Stridente di Oblio del Peccato"] = {
339670,
},
["Pipy"] = {
339671,
},
["Pietro"] = {
339674,
},
["Larva di Pidocchio del Sangue"] = {
339677,
},
["Luce Luccicante"] = {
339700,
},
["Lanterna Stellare"] = {
339723,
},
["Cura del Sognatore"] = {
339735,
},
["Equilibrio di Tutte le Cose"] = {
339942,
},
["Vincolasogni Logoro"] = {
339949,
},
["Dolcetto per Larion"] = {
339950,
},
["Destriero dei Giurafauce"] = {
339956,
},
["Mano di Hrestimorak"] = {
339957,
},
["Ruggito Dominante"] = {
339960,
},
["Buffofungo"] = {
339976,
},
["Librofilo"] = {
339979,
},
["Verafoglia"] = {
339981,
},
["Radicina"] = {
339982,
},
["Gambetto"] = {
339983,
},
["Saltatore della Luce Runica"] = {
339997,
},
["Saltatore Nebbioso"] = {
339998,
},
["Accaparratore di Bosco Luminoso"] = {
339999,
},
["Ser Reginald"] = {
340002,
},
["Codice dell'Offuscamento"] = {
340046,
},
["Barlume Sfuggente di Lycara"] = {
340059,
},
["Fischio!"] = {
340067,
},
["Calcamorte Toccato dal Peccato"] = {
340068,
},
["Marchio del Maestro Assassino"] = {
340076,
},
["Piuma di Drago Vigorosa"] = {
340077,
},
["Piccola Lama Tossica"] = {
340078,
},
["Essenza di Zannacremisi"] = {
340079,
},
["Farabutto Ardito"] = {
340081,
},
["Lama Spietata"] = {
340082,
},
["Fregio di Zoldyck"] = {
340083,
},
["Pezza del Calcavespro"] = {
340084,
},
["Vimini di Pelleverde"] = {
340085,
},
["Talismano dell'Astuzia"] = {
340086,
},
["Schioppo Nascosto"] = {
340088,
},
["Frammento d'Anima di Akaari"] = {
340090,
},
["Il Marcio"] = {
340091,
},
["Necronom-i-nom"] = {
340110,
},
["[DNT] Credit: Domination Blade"] = {
340131,
},
["Kit per Riparazioni da Cintura"] = {
340145,
344041,
},
["Ali di Kyrian Rigurgitate"] = {
340153,
},
["Ferita Esanimante"] = {
340190,
},
["Rantolo della Fauce"] = {
340197,
},
["Pietra del Ritorno dei Necrosignori"] = {
340200,
},
["Lucidità Risonante"] = {
354837,
364925,
},
["Pentola di Pozza di Fango"] = {
340241,
},
["Recita Rapida"] = {
340276,
},
["Codice dell'Indebolimento"] = {
340284,
},
["Richiamo di Phillip il Ferreo"] = {
340340,
},
["Richiamo di Stecchino"] = {
340465,
},
["Lenitura"] = {
340484,
},
["Cornofalce Ombroso"] = {
340503,
},
["Verga del Tormentatore"] = {
340554,
},
["Carbonella"] = {
340710,
},
["Dare una Mano"] = {
340714,
},
["Carpo"] = {
340717,
},
["Scarafaggio della Morte della Torre"] = {
340721,
},
["Scarafaggio della Morte Sibilante"] = {
340722,
},
["Squarcino"] = {
340723,
},
["Mantello della Morte"] = {
340766,
},
["Pergamena del Teletrasporto di Cromie"] = {
341154,
341259,
},
["Tomo Semplice del Vincolo d'Ossa"] = {
340825,
},
["Come Istruire la Tua Serpe"] = {
340826,
},
["Richiamo di Ghigliottina"] = {
340839,
},
["Richiamo di Naxx"] = {
340841,
},
["Ancora di Stigia"] = {
340845,
},
["Illusione: Favore della Caccia"] = {
340881,
},
["Richiamo di Gassino"] = {
340882,
},
["Evocazione dei Caduti"] = {
340883,
},
["Rattofauce Incendiario"] = {
341081,
},
["Stabilizzatore del Flusso d'Animum"] = {
341097,
},
["Magma di Stigia"] = {
341155,
},
["Grimorio Scartato"] = {
341169,
},
["Camuffamento dell'Accolito"] = {
341175,
},
["Richiamo del Professore"] = {
341181,
},
["Balestra dei Giurafauce"] = {
341220,
},
["Lente per Nidore"] = {
341228,
},
["Incanto del Tessiombre"] = {
341267,
},
["Illusione: Spirito Imperituro"] = {
341276,
},
["Codice di Oublion"] = {
341286,
},
["Strisciatore della Fauce"] = {
341289,
},
["Masticatore Cinereo"] = {
341292,
},
["Rattofauce Frenetico"] = {
341293,
},
["Inseguitore della Fauce"] = {
341295,
},
["Guardingo di Torgast"] = {
341298,
},
["Mordicchio Lavanda"] = {
341301,
},
["Volontà di Remornia"] = {
341302,
},
["Lama dell'Occultista"] = {
341420,
},
["Anime Gemelle"] = {
341423,
},
["Coprispalle del Ritualista"] = {
341424,
},
["Tintura di Ametista"] = {
341428,
},
["Scarafaggio della Morte Imperituro"] = {
341493,
},
["Rattofauce Decadente"] = {
341494,
},
["Unghiafina"] = {
341495,
},
["Set: Autorità Ricucita di Maldraxxus"] = {
341496,
},
["Cercamorte"] = {
341497,
},
["Set: Alacrità Ricucita di Maldraxxus"] = {
341499,
},
["Set: Astuzia Ricucita di Maldraxxus"] = {
341501,
},
["Set: Razionalità Ricucita di Maldraxxus"] = {
341503,
},
["Coppia Riunita"] = {
341505,
341506,
341507,
341508,
},
["Arruffotto"] = {
341515,
},
["Tino"] = {
341516,
},
["Gormino Spinafauce"] = {
341519,
},
["Illusione: Risolutezza Indistruttibile"] = {
341598,
},
["Parasole della Contessa"] = {
341624,
},
["Melma Iridescente"] = {
341635,
},
["Calcapeccati di Corte"] = {
341639,
},
["Pagina 76 del Necronom-i-nom"] = {
341641,
},
["Infusione Seme Catalizzatore"] = {
341670,
},
["Filatterio Miniaturizzato"] = {
341674,
},
["Parasole Nero Stiloso"] = {
341678,
},
["Parasole Viola Logoro"] = {
341682,
},
["Testa Lanciabile"] = {
341698,
},
["Rabbia del Campione Ghiacciato"] = {
341724,
},
["Segugio Oscuro Ricucito in Guerra"] = {
341766,
},
["Messaggio Antico"] = {
341773,
},
["Mantonero Fortevento"] = {
341776,
},
["Contemplazione Moderata"] = {
341804,
},
["Geist Putrido"] = {
341825,
},
["Illusione: Anima Trascendente"] = {
341842,
},
["Illusione: Anima Selvaggia"] = {
341849,
},
["Inchiostro Cinereo"] = {
341908,
},
["Pigmento Mucoso"] = {
341909,
},
["Segaossa Scheggiato"] = {
341911,
},
["Maschera del Dottore della Piaga"] = {
341912,
},
["Cann-occhi-ale"] = {
342032,
},
["Ripristino Ricordo"] = {
342040,
367716,
},
["Pietra del Peccato dei Venthyr"] = {
342122,
},
["Esempio Guida"] = {
342156,
},
["Porcheria di Gorm Super Appiccicosa"] = {
342216,
},
["Lancio Nettare"] = {
342279,
},
["Estrazione Stigia"] = {
342285,
347666,
347667,
347669,
},
["Consapevolezza Eterna"] = {
342316,
},
["Pelolustro Asceso"] = {
342335,
},
["Ricerca di Funghi"] = {
342337,
},
["Stratagemma di Talbadar"] = {
342415,
},
["Spruzzo di Vento Carico d'Animum"] = {
342427,
},
["Granulo del Sole Persistente"] = {
342432,
342433,
},
["Attenuatore Stigio"] = {
342478,
},
["Stue il Maestro dei Piatti"] = {
342487,
},
["Rinfresco Empireo"] = {
342520,
},
["Catalizzatore Mutevole"] = {
342634,
},
["Falenarden Ambrata"] = {
342666,
},
["Alasalda Vivace"] = {
342667,
},
["Cacciatore del Deserto"] = {
342668,
},
["Cervide Regale Tenue"] = {
342671,
},
["Vespide Svolazzatore"] = {
342678,
},
["Aurelide Stellafonda"] = {
342680,
},
["Aggiunta Modificatore Chiave del Potere: Orgoglio"] = {
342699,
},
["Coercizione Stigia"] = {
342725,
},
["Tributo del Margravio Krexus"] = {
342785,
},
["Miniatura delle Terretetre: Gran Maestro Vole"] = {
342791,
},
["Miglior Amico del Costrutto"] = {
342811,
},
["Matrice di Possibilità"] = {
342815,
},
["Passaggio Agevole"] = {
342890,
},
["Flag Quest - Great Luckydo Found"] = {
343042,
},
["Marchio dell'Artigiano III"] = {
343102,
343186,
343192,
343201,
343677,
},
["Forza del Fuoco"] = {
343191,
},
["Fuga dalla Realtà"] = {
343250,
},
["Dettatura Lettera"] = {
343305,
},
["Gabbia dell'Animum Traboccante"] = {
343385,
343387,
},
["Squarcio d'Animum"] = {
343393,
343397,
},
["Cuore di un Gargoyle"] = {
343399,
343401,
},
["Set da Tè di Peccavyr"] = {
343403,
},
["Seme Debolmente Luminoso"] = {
343441,
},
["Aquilon Temprato dalla Battaglia"] = {
343550,
},
["Acqua Santa Imbottigliata con Cura"] = {
343562,
},
["Affermati"] = {
343563,
},
["Recupero Acqua Limpida"] = {
343579,
},
["Aggiunta Modificatore Chiave del Potere: Tempesta"] = {
343700,
},
["Aggiunta Modificatore Chiave del Potere: Malvagità"] = {
343701,
},
["Aggiunta Modificatore Chiave del Potere: Ispirazione"] = {
343702,
},
["[DNT] Kill Credit: Words have Power"] = {
343717,
},
["Tesoro di Testaroccia"] = {
343719,
},
["Invito: Chufa"] = {
343780,
},
["Invito: Gran Maestro Vole"] = {
343781,
},
["Anima della Vita Concentrata"] = {
343816,
},
["Talismano dell'Inverno Eterno"] = {
343817,
},
["Gelatina Puzzolente"] = {
343827,
},
["Vincolo della Pietra del Peccato"] = {
343960,
},
["Vincolo della Val'kyr"] = {
343963,
},
["Punta Ingorda"] = {
344063,
},
["Retroazione Sinaptica"] = {
344117,
},
["Portabene Contraffatto"] = {
344177,
},
["Infusione Tisica"] = {
344221,
},
["Segugio da Guerra Vincolato dalla Battaglia"] = {
344228,
},
["Monile del Passato Sanguigno"] = {
344231,
},
["Specchio Vincolato dal Mana"] = {
344243,
344245,
},
["Pozione della Velocità dello Psicopompo"] = {
344314,
},
["[DNT] Animacones Collected"] = {
344326,
},
["Glifo - Camaleonte Celere"] = {
344335,
},
["Camaleonte Celere"] = {
344337,
},
["Glifo - Camaleonte Acquatico"] = {
344340,
},
["Camaleonte Acquatico"] = {
344339,
},
["Glifo - Camaleonte Volante"] = {
344341,
},
["Camaleonte Volante"] = {
344343,
},
["Cuore di Ricambio"] = {
344508,
},
["Cervello di Ricambio"] = {
344509,
},
["Occhio di Ricambio"] = {
344511,
},
["Piede di Ricambio"] = {
344512,
},
["Stomaco di Ricambio"] = {
344513,
},
["Set: Piastre da Guerra dell'Inverno"] = {
344518,
},
["Set: Completo dell'Inverno"] = {
344519,
},
["Set: Divisa dell'Inverno"] = {
344520,
},
["Set: Vessillo dell'Inverno"] = {
344521,
},
["Set: Piastre da Guerra del Conservatore"] = {
344522,
},
["Set: Completo del Conservatore"] = {
344523,
},
["Set: Divisa del Conservatore"] = {
344524,
},
["Set: Vessillo del Conservatore"] = {
344525,
},
["Arsenale: Armi dell'Inverno"] = {
344526,
},
["Poliedro Metamorfico"] = {
344531,
},
["Necromanta Bulbosa"] = {
344574,
},
["Necromanta Pestilenziale"] = {
344575,
},
["Necromanta Infestata"] = {
344576,
},
["Segugio d'Ombra Vincolato"] = {
344577,
},
["Orrore dei Cunicoli"] = {
344578,
},
["Carriola da Corsa"] = {
344646,
},
["Divoratore Vorace"] = {
344659,
},
["Legionario di Pietra"] = {
344686,
},
["Ricettacolo del Fuoco del Terrore"] = {
349857,
},
["Draghetto Fatuo Toccato dalla Luna"] = {
344755,
},
["Arbiter di Cattivo Gusto"] = {
344785,
},
["Acquisizione della Pietra del Peccato"] = {
344791,
},
["Penna dell'Archivista"] = {
344792,
},
["Esternalizzazione Pietra del Peccato"] = {
344793,
},
["Elmo del Dominato"] = {
344795,
},
["Astuzia Angelica"] = {
344802,
},
["Cuore di Al'ar Spezzato"] = {
344900,
},
["Ciuffo di Piumaggio Infuocato"] = {
344915,
344916,
},
["Predatore Furtivo"] = {
345019,
345113,
},
["Arsenale: Armi dei Maestri delle Suture"] = {
345098,
},
["Amici Piumati"] = {
426328,
},
["Rianimatore Spettrofasico Usa e Getta"] = {
345130,
},
["Tributo a Krexus"] = {
345256,
},
["Attraversamento: Cantina Radice"] = {
345294,
},
["Attraversamento: Grotta Lontana"] = {
345295,
},
["Attraversamento: Pozze Distanti"] = {
345296,
},
["Attraversamento: Conforto di Arkelios"] = {
345297,
},
["Attraversamento: Ritiro Dimenticato"] = {
345298,
},
["Attraversamento: Sottobosco"] = {
345299,
345300,
345301,
},
["Glifo dell'Assimilazione"] = {
345319,
345500,
},
["Catena d'Odio"] = {
345357,
},
["Illusione: Spirito Devoto"] = {
345392,
},
["Pietra del Ritorno dei Kyrian"] = {
345393,
},
["Valzer di Sangue"] = {
345431,
345432,
},
["Fiala della Putrefazione"] = {
345465,
},
["Realtà Svincolata"] = {
345482,
},
["Apparato di Riallineamento Spaziale"] = {
345487,
},
["Melma Infinitamente Divisibile"] = {
345490,
},
["Batteria di Animum Sovraccaricata"] = {
345530,
},
["Emettitore del Campo dell'Animum"] = {
345533,
},
["Tossina di Alalacera"] = {
345545,
345547,
},
["Gancio per Carne di Riserva"] = {
345548,
},
["Filatterio Caricato"] = {
345549,
},
["Filatterio Turbinante"] = {
345551,
},
["Scudo Stigio"] = {
413760,
},
["Borsa dei Servitori Sbagliati"] = {
345567,
},
["Fiala di Essenza Spettrale"] = {
345695,
},
["Viscere d'Odio Condensato"] = {
345697,
},
["Falce Spettrale"] = {
345739,
},
["Factotum Piumino"] = {
345740,
},
["Piumino Perduto"] = {
345741,
},
["Larion Saltatore"] = {
345742,
},
["Cucciolo di Larion"] = {
345744,
},
["Focolare Sovrabbondante"] = {
345745,
},
["Spiegamento Lettiga"] = {
345753,
},
["Scrutatore"] = {
345780,
1315275,
},
["Set: Stoffa del Gladiatore Terrificante"] = {
345794,
345796,
},
["Set: Cuoio del Gladiatore Terrificante"] = {
345797,
345798,
},
["[DNT] Summon Soothing Vesper"] = {
345799,
},
["Set: Maglia del Gladiatore Terrificante"] = {
345800,
345831,
},
["Rubino del Liberanime"] = {
345801,
},
["Codice Tetro"] = {
345877,
},
["Set: Piastre del Gladiatore Terrificante"] = {
345833,
345835,
},
["Set: Piastre del Gladiatore Sinistro"] = {
345836,
345838,
},
["Richiamo Factotum"] = {
345837,
},
["Set: Maglia del Gladiatore Sinistro"] = {
345840,
345841,
},
["Set: Cuoio del Gladiatore Sinistro"] = {
345842,
345843,
},
["Set: Stoffa del Gladiatore Sinistro"] = {
345844,
345845,
},
["Set: Piastre del Gladiatore Famigerato"] = {
345846,
345847,
},
["Set: Maglia del Gladiatore Famigerato"] = {
345849,
345850,
},
["Set: Cuoio del Gladiatore Famigerato"] = {
345851,
345852,
},
["Set: Stoffa del Gladiatore Famigerato"] = {
345853,
345854,
},
["Marchio della Purezza"] = {
345863,
},
["Giocattolo Preferito di Tino"] = {
345897,
},
["Rifornimenti da Festa di Kevin"] = {
345899,
},
["Vespro del Richiamo"] = {
345912,
},
["Fiala di Poltiglia Rigenerante"] = {
345939,
},
["Arsenale: Scorta di Armi del Dubbio"] = {
345956,
},
["Arsenale: Scorta di Armi della Saggezza"] = {
345958,
},
["Estrattore d'Essenza"] = {
345981,
},
["Armi Forgiate nella Fauce"] = {
354538,
},
["[DNT] Place Egg"] = {
346120,
},
["Set: Paramenti del Discordante"] = {
346126,
},
["Set: Abito del Discordante"] = {
346128,
},
["Set: Catena del Discordante"] = {
346129,
},
["Set: Piastre Feroci del Discordante"] = {
346131,
},
["Cacciatore Fasico Verdastro"] = {
346136,
},
["Portale Tascabile dell'Attendente: Bastione"] = {
346167,
},
["Portale Tascabile dell'Attendente: Oribos"] = {
346168,
},
["Portale Tascabile dell'Attendente: Selvarden"] = {
346170,
},
["Portale Tascabile dell'Attendente: Maldraxxus"] = {
346171,
},
["Portale Tascabile dell'Attendente: Revendreth"] = {
346173,
},
["\"Adorabile Asceso\""] = {
346181,
},
[" \"Silfide Svolazzante\""] = {
346182,
},
["Lucy"] = {
346192,
},
["Guinzaglio per Mascotte dei Giurafauce"] = {
346226,
},
["Ingannatore Spriggan"] = {
346236,
},
["Foglinvernale Spriggan"] = {
346260,
},
["Natura Oscura"] = {
346264,
},
["Dummy (DNT)"] = {
347299,
},
["Globo di Contenimento"] = {
346276,
},
["Cura dell'Anima"] = {
363672,
364470,
},
["Meccaliante di Tazavesh"] = {
346554,
},
["PH Wolf Serpent"] = {
346718,
},
["Serenata"] = {
346719,
},
["Piazzamento Catene Celesti"] = {
346772,
},
["Talismano Stabilizzante d'Anime"] = {
346917,
},
["Sigillo dell'Invisibile"] = {
347020,
},
["Cucitura Stretta"] = {
347050,
},
["Essenza del Calcavarchi Intrappolata"] = {
347080,
},
["Parola del Richiamo"] = {
355318,
357919,
},
["Tasche Extradimensionali"] = {
347107,
},
["Ciondolo dell'Anzianità di Servizio"] = {
347108,
},
["Lente del Talismano Inusuale"] = {
347109,
},
["Grado Fregio: Acquisizionista"] = {
347110,
},
["Ricettacolo degli Spiriti Sfortunati"] = {
347111,
},
["Prisma della Fortuna Rituale"] = {
347113,
},
["Grigliata di Pesce Extra Dolce"] = {
347175,
347176,
},
["Sacrificio dell'Anziano"] = {
347193,
},
["Rattofauce della Velocità Inusuale"] = {
347231,
},
["Miasma Toccato dalla Fauce"] = {
347232,
},
["Instillatore Fantasmatico"] = {
347233,
},
["Catena Levitante Animata"] = {
347241,
},
["Signore degli Insetti Necrofagi"] = {
347250,
},
["Alafina Planante"] = {
347251,
},
["Rospo da Guerra Malvagio"] = {
347255,
347256,
},
["Mano Scheletrica dalle Dita Appiccicose"] = {
347378,
},
["Ricerca dei Ricordi Perduti"] = {
347413,
},
["Arsenale: Armi del Gladiatore Terrificante"] = {
347437,
347438,
},
["Arsenale: Armi del Pretendente Terrificante"] = {
347439,
347440,
},
["Arsenale: Armi del Pretendente Sinistro"] = {
347441,
347442,
},
["Arsenale: Armi del Gladiatore Sinistro"] = {
347443,
347444,
},
["Arsenale: Armi del Pretendente Famigerato"] = {
347445,
347446,
},
["Arsenale: Armi del Gladiatore Famigerato"] = {
347447,
347448,
},
["Arsenale: Armi del Pretendente Corrotto"] = {
347449,
347450,
},
["Arsenale: Armi del Gladiatore Corrotto"] = {
347451,
347452,
},
["Superfiletto alle Foglie di Limone"] = {
347455,
347457,
},
["Superbanchetto Fantasia di Lunacupa"] = {
347509,
347510,
},
["Mazzuolatore Addomesticato"] = {
347536,
},
["Neutralizzatore di Sentinelle"] = {
347596,
},
["Tracciamento di Rubini Infusi"] = {
347600,
347601,
},
["Privilegio di Denathrius"] = {
347649,
},
["Reliquia dei Primi"] = {
347760,
},
["Pellescheggia di Berillo"] = {
347810,
},
["Ardicieli di Zaffiro"] = {
347812,
},
["Potenziamento Velato"] = {
347901,
},
["Tempo Accelerato"] = {
415089,
},
["Innario della Via"] = {
348135,
},
["Lira del Sacro Scopo"] = {
348136,
348137,
},
["Campana Divina dell'Istruttore"] = {
367896,
},
["Antico Errante"] = {
348162,
},
["Borsa dei Grumyan"] = {
348560,
},
["Cocoribot"] = {
348561,
},
["Rabdomanzia Stigia"] = {
348628,
},
["Aspirazione Stigia"] = {
348633,
},
["Soul Ignition (Test)"] = {
348718,
},
["Gorm da Guerra Malvagio"] = {
348769,
348770,
},
["Coesione Necrotica"] = {
348867,
},
["Looted Antonement Crypt Key [DNT]"] = {
348982,
},
["Confirmation Check [DNT]"] = {
348992,
349002,
349003,
349005,
349006,
349007,
349008,
349009,
349010,
349011,
},
["Potenziatore di Traversata degli Alienatori"] = {
349397,
},
["Catene del Dominio"] = {
367931,
},
["Bruffalo Nobile"] = {
349935,
},
["Svolazzina d'Ambra"] = {
349943,
},
["Inserimento Pagina"] = {
349982,
349983,
349984,
},
["Precognizione"] = {
377360,
},
["Restituzione Fantaplasma"] = {
350266,
},
["Gusciomagma"] = {
350219,
},
["Lumacone di Magma Liquido Caldo"] = {
350220,
},
["Pozione della Purificazione"] = {
350233,
},
["Evocazione: Segugio d'Ombra Ferino"] = {
350274,
},
["Individuazione Inganno"] = {
350591,
},
["Catene Potenziate"] = {
350702,
},
["Codice del Vigore Rinnovato"] = {
351138,
},
["Lancia del Cuorsincero"] = {
351170,
356552,
},
["Infuriato!"] = {
351211,
},
["Prima Tecnica"] = {
351308,
},
["Capobranco degli Spinatonante Insigne"] = {
351408,
},
["17° anniversario di WoW"] = {
351490,
},
["Carica Sovrannaturale"] = {
351527,
},
["Trucco di Baccaluna"] = {
352729,
},
["[DNT] Use Item"] = {
351627,
351882,
351883,
351884,
351885,
351886,
351887,
351888,
351889,
},
["Sbrilloverme Perfetto d'Ametista"] = {
351636,
},
["Borsa Instabile"] = {
351679,
367901,
},
["Favori della Festa"] = {
359040,
},
["Matrix Beacon (DNT)"] = {
387759,
},
["Dinaratti Codalunga"] = {
351847,
},
["Assalti Prosciuganti"] = {
351871,
},
["Lancia di Korayn"] = {
351878,
},
["Scatto Temporale"] = {
351896,
},
["Pelle Spinosa"] = {
351897,
},
["Tecnica Segreta di So'leah"] = {
351926,
351927,
368509,
368513,
},
["Credenziali False"] = {
351986,
},
["Push Cash"] = {
352058,
},
["Credenziali Passabili"] = {
352081,
},
["Travestimento Debole"] = {
352115,
},
["Pane Raffermo"] = {
1280854,
},
["Volo di Shadowlands"] = {
352177,
},
["Cure di Prima Classe"] = {
352270,
},
["Chiamata di Chufa"] = {
352289,
},
["Mano di Bahmethra"] = {
352309,
},
["Vincoli di Bahmeht"] = {
352310,
},
["Minuscolo Elementale della Posta in Busta"] = {
352429,
},
["Spezzagambe della Caccia Selvaggia"] = {
352441,
},
["Bastone di Niya"] = {
352583,
},
["Siphon Fury (DNT)"] = {
352626,
},
["Carica della Lama Runica"] = {
352696,
},
["Segugio Oscuro Imperituro"] = {
352742,
},
["Pietra della Fenditura Sbilanciata"] = {
352795,
352915,
},
["Cornolesto Celeste"] = {
352926,
},
["Summon Hostile"] = {
353031,
},
["Mangiatore di Anime del Gladiatore Liberato"] = {
353036,
},
["Arcanosfera"] = {
361382,
397622,
397623,
397624,
},
["Taccheggiatore"] = {
353208,
},
["Abominietto"] = {
353204,
},
["Piccolo Abominio"] = {
353206,
},
["Dragone dell'Etere Infuso"] = {
353230,
},
["Meccaliante del Maestro del Cartello"] = {
353263,
},
["Meccaliante dell'Amministratore Xy"] = {
353264,
},
["Meccaliante del Vandalo"] = {
353265,
},
["Tè del Duca Folle"] = {
353266,
354016,
354017,
354018,
},
["Trucco di Baccaluna: Lumaca"] = {
353333,
},
["Furbix"] = {
353450,
},
["Minidrago Meccanico Senza Tempo"] = {
353442,
},
["Frenesia dell'Abominio"] = {
353447,
364754,
},
["Dragone dell'Etere Mantoramato"] = {
353451,
},
["Sbrilloverme di Rubino"] = {
353456,
},
["Sbrilloverme di Turchese"] = {
353457,
},
["Sbrilloverme di Topazio"] = {
353458,
},
["Gorgolo"] = {
353460,
},
["Allegria Sadica"] = {
359168,
},
["Tomo Necromantico Proibito"] = {
353492,
356351,
},
["Alienamicio"] = {
353525,
},
["Rattità"] = {
353528,
},
["Biadino"] = {
353529,
},
["Vespa Invasiva"] = {
353569,
},
["Pungitore Amaranto"] = {
353570,
},
["Guanto a Rampino"] = {
353638,
},
["Manoferrea"] = {
353639,
},
["Occhio Dorato"] = {
353644,
},
["Gnammi"] = {
353645,
},
["Occhio dell'Onniveggenza"] = {
353648,
},
["Occhio dello Sterminio"] = {
353649,
},
["Scuranotte Dorato"] = {
353656,
},
["Servitore Giurafauce"] = {
353658,
},
["Mord'al Stellasera"] = {
353659,
},
["Ruc"] = {
353661,
},
["Esemplare di Korthia"] = {
353663,
},
["Gromit Muschioso"] = {
353664,
},
["Aunian Addomesticato"] = {
353665,
},
["Dentestridulo"] = {
353666,
},
["Riforgiatura"] = {
354232,
},
["Puntini di Lava"] = {
353713,
},
["Tracciamento Animum degli Archivi"] = {
353737,
},
["Sentenza Finale"] = {
353822,
364748,
},
["Fuochi Fatui dei Ricordi"] = {
353852,
},
["Bastone Invernale Piccolino"] = {
353855,
},
["Selvante di Selvarden"] = {
353856,
},
["Selvante Autunnale"] = {
353857,
},
["Selvante Invernale"] = {
353858,
},
["Selvante Estivo"] = {
353859,
},
["Selvante Primaverile"] = {
353860,
},
["Alagreve d'Ossidiana"] = {
353866,
},
["Alagreve di Oblio del Peccato"] = {
353872,
},
["Alagreve Pallido"] = {
353873,
},
["Aquilon Elisio"] = {
353875,
},
["Aquilon Indegno"] = {
353877,
},
["Aquilon dell'Ascendente"] = {
353880,
},
["Trasferimento Dilagante"] = {
353882,
364755,
},
["Insetto Necrofago di Maldraxxus"] = {
353883,
},
["Insetto Necrofago Regale"] = {
353884,
},
["Brulicatore del Campo di Battaglia"] = {
353885,
},
["Set: Abiti della Vista Pura"] = {
353899,
},
["Set: Abiti del Bosco del Crepuscolo"] = {
353901,
},
["Set: Abiti della Promessa Autunnale"] = {
353902,
},
["Set: Abiti del Vespro Azzurro"] = {
353903,
},
["Supporto per Trofeo del Calcarovina"] = {
353904,
},
["Set: Paramenti dell'Assistente di Marileth"] = {
353907,
},
["Set: Paramenti Necrotici dell'Iniziato"] = {
353909,
},
["Set: Paramenti del Necromante del Fronte"] = {
353910,
},
["Set: Paramenti del Ladro Necromante"] = {
353912,
},
["Set: Completo della Corte del Mietitore"] = {
353914,
},
["Set: Paramenti dell'Inquisitore di Corte"] = {
353915,
},
["Set: Completo dei Venthyr di Oblio del Peccato"] = {
353916,
},
["Set: Paramenti dell'Inquisitore Peccaminoso"] = {
353917,
},
["Set: Completo da Campo di Battaglia di Renathal"] = {
353918,
},
["Set: Paramenti dell'Inquisitore da Campo di Renathal"] = {
353920,
},
["Set: Completo della Corte Radiosa"] = {
353921,
},
["Set: Paramenti dell'Inquisitore Redento"] = {
353922,
},
["Set: Vessillo dell'Aspirante Ambizioso"] = {
353923,
},
["Set: Vessillo dell'Aspirante Devoto"] = {
353924,
},
["Set: Vessillo del Messaggero del Campo di Battaglia"] = {
353925,
},
["Set: Vessillo dell'Aspirante Indegno"] = {
353926,
},
["Creazione Oggetti Essenziali"] = {
353944,
442459,
},
["Attribuzione Fama"] = {
353960,
},
["Attribuzione Condotti"] = {
353962,
},
["Contratto - Marcia della Morte"] = {
353999,
354000,
},
["Fiala di Poltiglia Piccolina"] = {
354019,
},
["Indulgenza Peccaminosa"] = {
364816,
},
["Affinità tra Simili"] = {
364815,
},
["Spiriti Celestiali"] = {
364819,
},
["Sciame Sfrenato"] = {
364818,
},
["Impeto Peccaminoso"] = {
354131,
364933,
},
["Nido di Pungitore Arrabbiato"] = {
354171,
},
["Eco Armonica"] = {
354186,
364853,
},
["Pietra del Peccato Piccolina"] = {
354188,
},
["Coppia di Ali Piccoline"] = {
354214,
},
["Liberazione Fantasma"] = {
354282,
},
["Profondità della Morte"] = {
354294,
364855,
},
["Delizia Peccaminosa"] = {
354333,
364854,
},
["Prole di Rattofauce"] = {
354336,
},
["Destriero Tenebroso del Sanctum"] = {
354351,
},
["Destriero Tenebroso Vincolato all'Anima"] = {
354352,
},
["Destriero Caduto"] = {
354353,
},
["Mano di Nilganihmaht"] = {
354354,
},
["Mano di Salaranga"] = {
354355,
},
["Pellescheggia d'Ambra"] = {
354356,
},
["Pellescheggia Cremisi"] = {
354357,
},
["Zampaoscura"] = {
354358,
},
["Alafina Audace"] = {
354359,
},
["Alafina Granato"] = {
354360,
},
["Alafina di Albascura"] = {
354361,
},
["Unicorno Girovago"] = {
354362,
},
["Runa Vantus - Sanctum del Dominio"] = {
354383,
354394,
},
["Ali Effimere"] = {
354411,
},
["Massacro Tossico"] = {
354473,
364928,
},
["Runa del Dominio"] = {
354544,
},
["Scorta di Animum"] = {
354965,
},
["Ricordi di Tempi Migliori"] = {
354583,
},
["Consultazione delle Ossa"] = {
354603,
},
["Elementi Scheggiati"] = {
354647,
364736,
},
["Scarica di Bocciolo"] = {
354681,
354885,
},
["Flauto d'Osso Pallido"] = {
354692,
354800,
},
["Lampeggino"] = {
354743,
},
["Caramella Dura Porosa"] = {
354759,
354768,
},
["Tè del Crepuscolo"] = {
354764,
},
["Pane d'Ossa"] = {
354766,
},
["Cacciatore di Reliquie delle Terretetre"] = {
354790,
},
["Occhio d'Animum"] = {
354792,
},
["Pietra della Fenditura Riparata"] = {
354795,
},
["Ossa dell'Oracolo Pallide"] = {
354797,
},
["Scarica di Torcia"] = {
354872,
354884,
},
["Scarica di Vedovia"] = {
354873,
354882,
},
["Scarica di Gloria"] = {
354875,
354881,
},
["Scarica di Bulbosso"] = {
354877,
354880,
},
["Guinzaglio d'Animum"] = {
354888,
355184,
},
["Scintilla di Consapevolezza"] = {
355023,
},
["Soppressione Uditiva"] = {
355065,
},
["Penna di Alafina Eccellente"] = {
355085,
},
["Risonanza Divina"] = {
364724,
},
["Martellaccio Obbligato"] = {
364719,
},
["Stagioni Abbondanti"] = {
364715,
},
["Statua di Pietra Porosa"] = {
355159,
355187,
},
["Statua di Pietra Oscurata"] = {
355175,
355189,
},
["Asciugamano Ammantato"] = {
355183,
},
["Dolcetto per Mascotte Elusivo"] = {
355215,
355354,
},
["Dovere Infinito"] = {
355298,
},
["Reliquia delle Distese Ghiacciate"] = {
355301,
},
["Richiamo del Signore del Gelo"] = {
355303,
},
["Felino Spettrale"] = {
355304,
},
["Previdenza Invasiva"] = {
355305,
},
["Disfacimento del Destino"] = {
368205,
},
["Necromanzia Proibita"] = {
356212,
},
["Ghiandola Oculare Titanica"] = {
355313,
},
["Egida di Annhylde"] = {
358712,
359152,
},
["Voce nell'Oscurità"] = {
355319,
},
["Consapevolezza Tormentata"] = {
355321,
356334,
},
["Caraffa dell'Ululato Interminabile"] = {
355323,
},
["Frammento di Rastrelliera del Tormentatore"] = {
355324,
},
["Morsa dell'Anima Nera"] = {
355327,
357558,
},
["Matrice di Difesa Reattiva"] = {
355329,
},
["Amplificatore di Fusione Recuperato"] = {
355333,
},
["Catene dei Giurafauce"] = {
355441,
},
["Braci Radiose"] = {
364722,
},
["Piuma Dimenticata"] = {
355582,
},
["Scatola di Catene Risonanti"] = {
355760,
},
["Sguardo dell'Agonia"] = {
355886,
364827,
},
["Massacro Fiammeggiante"] = {
355890,
364825,
},
["Editto del Mietitore"] = {
451055,
},
["Soffio del Sogno"] = {
425847,
},
["Palla con Catena Personale"] = {
355953,
},
["Giuramento Demoniaco"] = {
355996,
364826,
},
["Trova-la-Spia"] = {
356054,
},
["Portale della Fenditura"] = {
356497,
},
["Anello della Doppiezza"] = {
356199,
},
["Avvoltoio di Stigia"] = {
356226,
},
["Rune Antiche di Korthia"] = {
356229,
},
["DNT - Shards of Domination - Tuning Buff"] = {
356245,
},
["Vincolo dall'Aldilà"] = {
356248,
},
["Maschera del Servan"] = {
356284,
},
["Penzolamento Fungofauce Appetitoso"] = {
356287,
},
["Scheggia dell'Annientamento"] = {
356344,
364936,
},
["Kill Credit: Key [DNT]"] = {
356348,
},
["Sensi Sincronizzati"] = {
356354,
},
["Spada della Recisione"] = {
356360,
},
["Borsa d'Anime Decadente"] = {
356362,
364935,
},
["Frammenti delle Corna Antiche"] = {
356375,
364742,
},
["Ordine Pallido"] = {
364916,
},
["Parola d'Ombra: Manipolazione"] = {
364914,
},
["Armonia delle Sfere"] = {
364913,
},
["Giudizio dell'Anima"] = {
356419,
},
["Vespro dell'Armonia"] = {
356451,
},
["Lancio Giocattolo"] = {
356487,
},
["Storia di Burba"] = {
356488,
},
["Lancio Bastoncino Fluorescente"] = {
356496,
},
["Mazzuolatore Sfrenato"] = {
356501,
},
["Vespro della Fede"] = {
356505,
},
["Impostore"] = {
356516,
},
["Catene della Maledizione"] = {
356565,
356566,
},
["Birra Copiosa"] = {
356592,
364860,
},
["Energia Disfacente"] = {
356593,
},
["Sfaccettatore Modellalega"] = {
356613,
},
["Sacchetto di Frammenti Taglienti"] = {
356618,
364740,
},
["Potere: Assalto Calcolato"] = {
356628,
},
["Potere: Scudo di Rifrazione"] = {
356672,
},
["Caraffa Oscura di Zovaal"] = {
356688,
},
["Armonia di Silfaglia"] = {
356705,
364861,
},
["Funghifauce Dubbi"] = {
356708,
},
["Modifica Arma"] = {
356750,
},
["Vortice del Vespro Furioso"] = {
356789,
364733,
},
["Insegnamenti Sinistri"] = {
356818,
364859,
},
["Cuore dei Silfi"] = {
356877,
364856,
},
["Consegna Reliquia"] = {
356933,
356934,
356936,
356938,
356939,
356940,
},
["Fischietto Acuto"] = {
357012,
},
["Preparazione Kit dell'Offerta"] = {
357020,
},
["Cuore Scaldato"] = {
357044,
},
["Spruzzo di Tè"] = {
357079,
},
["[DNT] Kill Credit: Tea"] = {
357088,
},
["Tomo delle Costruzioni Mostruose"] = {
357169,
},
["Borsa di Sicurezza"] = {
357287,
},
["Spirito di Ka-Sha"] = {
357293,
},
["Cella di Lusso del Carceriere"] = {
357381,
},
["Funghifauce Evoluti"] = {
357433,
},
["Prima Piuma del Factotum"] = {
357437,
},
["Visione Oculare della Fauce"] = {
357459,
},
["Linimento Cinereo"] = {
357489,
},
["Personalizzatore Pilota 19.9.3"] = {
357546,
},
["Offerta Tributo"] = {
357585,
358607,
358617,
358618,
358620,
358621,
},
["Fardello della Divinità"] = {
357773,
359003,
},
["Armamenti Dormienti"] = {
357590,
},
["Vigore Torturatore"] = {
357672,
},
["Gromit Sniffone"] = {
357998,
},
["Tormenta Vincolata"] = {
358072,
},
["Tomo dei Peccatucci"] = {
358092,
},
["Tè Preferito di Teotar"] = {
358111,
},
["Spillatura"] = {
358165,
},
["Aggiunta Modificatore Chiave del Potere: Tormento"] = {
358284,
},
["Calcamorte dall'Anima Corrotta"] = {
358319,
},
["Estrazione Scheggia"] = {
358498,
},
["Tutela Severa"] = {
358562,
358565,
358567,
358569,
358571,
},
["[DNT] Update Interactions (Self) (Aura Applied/Removed)"] = {
358675,
},
["Jaithys, Lama della Prigione"] = {
358682,
},
["Replicazione Personale"] = {
358714,
},
["Veglia della Guardia Nobile Oscura"] = {
358927,
},
["Tendine di Fuoco Fatuo Spettrale"] = {
358958,
},
["Piumaggio Etereo"] = {
358959,
},
["Ippogrifo di Val'sharah"] = {
359013,
},
["Motivatore di Firim"] = {
359037,
359089,
},
["Legion Timewalking Marker"] = {
359069,
363386,
},
["Vombatide Cuordiluce"] = {
359229,
},
["Annusacristalli Curioso"] = {
359230,
},
["Vombatide Oscuro"] = {
359231,
},
["Vombatide Adornato"] = {
359232,
},
["Proto-Cervo Consacrato"] = {
359276,
},
["Destriero di Zereth Spezzato"] = {
359277,
},
["Mortelesta"] = {
359278,
},
["Zaino di Navarro"] = {
359307,
},
["Wen Lo, la Riva del Fiume"] = {
359317,
},
["Tomo Magico Volteggiante"] = {
359318,
},
["Pentola di Zuppa di Sassi Vuota"] = {
359333,
},
["Preparazione Pentola di Zuppa di Sassi"] = {
359336,
},
["Vespide Alabronzea"] = {
359364,
},
["Volarabbia Forgiato"] = {
359367,
},
["Falconide Adattato alla Fauce"] = {
359372,
},
["Falconide Predatore"] = {
359373,
},
["Elicide Bronzeo"] = {
359376,
},
["Prototipo di Turbolumaca Fallito"] = {
359377,
},
["Elicide Scarlatto"] = {
359378,
},
["Aurelide Scintillante"] = {
359379,
},
["Inseguitore delle Profondità"] = {
359380,
},
["Aurelide Criptico"] = {
359381,
},
["Strisciatore della Genesi"] = {
359401,
},
["Camminatore Taracnide"] = {
359402,
},
["Saltatore Ineffabile"] = {
359403,
},
["Calcamorte Distorto"] = {
359407,
},
["Bacio Divino di Ohn'ahra"] = {
359408,
},
["Lontruk del Commerciante Iskaara"] = {
359409,
},
["Bufonide Placcato in Oro"] = {
359413,
},
["Trappola di Contenimento"] = {
359426,
359717,
1218997,
},
["Macchina da Ballo"] = {
359464,
},
["Vincolo Stigio"] = {
359493,
},
["Smantellatore"] = {
359507,
},
["18° anniversario di WoW"] = {
359530,
},
["Destriero di Zereth Carcinizzato"] = {
359545,
},
["Esca di Placoderma Precursore"] = {
359558,
},
["Evocazione: Archetipo della Concentrazione"] = {
359559,
},
["Evocazione: Eco Risonante"] = {
359604,
},
["Evocazione: Nucleo Omnipotenziale"] = {
359605,
},
["Evocazione: Geordy"] = {
359606,
},
["Vivolpe Liberata"] = {
359622,
},
["Contratto - Illuminati"] = {
359731,
},
["[DNT] Kill Credit to Player"] = {
466468,
},
["Evocazione: Archetipo della Scoperta"] = {
359760,
},
["Contratto - Alienatori Illuminati"] = {
359786,
},
["Foskystrasza"] = {
359805,
},
["Evocazione: Vombatide Scavatore"] = {
359813,
},
["Plasmasogni Aggrovigliato"] = {
359843,
},
["Drakks"] = {
359855,
},
["Evocazione: Archetipo del Movimento"] = {
359863,
},
["Pozione di Cura Cosmica"] = {
359867,
},
["Runa Vantus - Sepolcro dei Primi"] = {
359889,
359890,
},
["Evocazione: Archetipo dell'Animazione"] = {
359898,
},
["Rivelazione Verità"] = {
359944,
},
["Nucleo di Automa Magicamente Regolato"] = {
360007,
360072,
},
["Proto-Trama Cosmica"] = {
360013,
361020,
},
["Infusione - Purificazione di Cadavere"] = {
360014,
360046,
},
["Pietra Armonizzante Aealica"] = {
360016,
},
["Estensioni con Vele di Aria Pura"] = {
360088,
360367,
360975,
},
["Stendardo Tormentato dell'Opportunismo"] = {
360123,
},
["Matrice della Genesi Erratica"] = {
360126,
360370,
361287,
},
["Ali Luccicanti"] = {
360184,
},
["Pietra dell'Essenza del Divoratore"] = {
360317,
360980,
368212,
},
["Lucido per Armature Conservante"] = {
360318,
361118,
},
["Evocazione: Archetipo della Serenità"] = {
360389,
},
["Trasportatore di Mortis"] = {
360463,
},
["Semi Magici"] = {
360464,
},
["Protorete Chiodata"] = {
360508,
},
["Tendini Acceleranti"] = {
360511,
},
["Exo-Muco Evoluto"] = {
360514,
},
["Mappa d'Esplorazione delle Terretetre"] = {
360518,
},
["Mappa d'Esplorazione delle Isole Disperse"] = {
360532,
},
["Marchio del Cervo delle Rune del Crepuscolo"] = {
360539,
360541,
},
["Marchio del Chirorrore Calcaombra"] = {
360542,
360543,
},
["Marchio della Falenarden Luccicante"] = {
360547,
},
["Mappa d'Esplorazione di Draenor"] = {
360578,
},
["Mappa d'Esplorazione di Pandaria"] = {
360579,
},
["Mappa d'Esplorazione del Cataclisma"] = {
360581,
},
["Mappa d'Esplorazione di Nordania"] = {
360582,
},
["Mappa d'Esplorazione delle Terre Esterne"] = {
360583,
},
["Mappa d'Esplorazione di Zandalar e Kul Tiras"] = {
360593,
},
["Mappa d'Esplorazione di Kalimdor"] = {
360598,
},
["Mappa d'Esplorazione dei Regni Orientali"] = {
360599,
},
["Stivali dell'Apprendista Tritamelma"] = {
360686,
},
["Evocazione: Archetipo della Molteplicità"] = {
360691,
},
["[DNT] Fishing AI Cast"] = {
360718,
},
["Evocazione: Archetipo della Metamorfosi"] = {
360800,
},
["Marchio del Chirorrore Regale"] = {
360880,
360881,
},
["Marchio del Corvo Alascura"] = {
360882,
360883,
},
["Marchio del Cervo delle Rune di Mezzanotte"] = {
360885,
360895,
},
["Marchio della Falenarden Nera"] = {
360899,
360900,
},
["Utilizzo Rete dei Silfi"] = {
360936,
},
["Draco delle Alture"] = {
360954,
},
["Evocazione: Archetipo della Predazione"] = {
360986,
},
["Stendardo Codificato dell'Opportunismo"] = {
361085,
},
["Stendardo Ammantato dell'Opportunismo"] = {
361090,
},
["PH - Banner of the Opportune"] = {
361091,
},
["Evocazione: Archetipo della Sopravvivenza"] = {
361157,
},
["Richiamo del Bufonide Saltellante"] = {
361171,
},
["Mina Punitrice"] = {
367999,
},
["Portale di Pesca"] = {
361264,
},
["Percettialico"] = {
361356,
},
["Rigialico"] = {
361357,
},
["Alacrialico"] = {
361358,
},
["Evocazione: Archetipo della Scaltrezza"] = {
361400,
},
["Evocazione: Archetipo della Malizia"] = {
361572,
},
["[DNT] Summon Beetles"] = {
361612,
},
["Pugni della Furia Terrigena"] = {
361622,
398378,
398383,
398389,
},
["Kill Credit: E'rnee"] = {
361725,
},
["Infusione della Fama"] = {
361734,
370359,
},
["Aureola Disintegrante"] = {
367236,
368794,
368943,
369322,
},
["Avviatore di Portali"] = {
361754,
},
["10 Offerte Grate"] = {
361886,
},
["1.000 Animum"] = {
361952,
},
["Set: Tenuta da Battaglia di Crinocorvo"] = {
362169,
},
["Pozione dello Scudo"] = {
372010,
},
["pscar test trinket"] = {
362332,
},
["Granspada delle Visioni Infelici"] = {
362616,
},
["Boss Esterno"] = {
1298539,
1298541,
},
["Vendicatrice"] = {
362629,
},
["Evocazione: Archetipo della Soddisfazione"] = {
362640,
},
["[DNT] Use Lure AI Cast"] = {
362793,
},
["Bagliore Mistico"] = {
362867,
},
["Compressione Temporale"] = {
377781,
},
["Tormentatore Senzaluce"] = {
363086,
},
["Risolutezza Scrupolosa del Gladiatore"] = {
363117,
},
["Risolutezza Echeggiante del Gladiatore"] = {
363121,
},
["Rattofauce Zannanera Colossale"] = {
363136,
},
["Rattofauce Mantombroso Colossale"] = {
363178,
},
["Rattofauce Strazianime Colossale"] = {
363297,
},
["Traslatori Dimensionali"] = {
363327,
363328,
},
["Pura Velocità"] = {
363329,
},
["Autoricostruzione"] = {
363330,
},
["Pocopoc in Ghingheri"] = {
366698,
},
["Assalto Artico"] = {
363411,
364383,
},
["Ombra Vivente"] = {
363469,
},
["Risonatore del Gladiatore"] = {
363481,
},
["All'Alba"] = {
363494,
},
["Incarnazione Effimera"] = {
363495,
},
["Allineatore dell'Architetto"] = {
363496,
},
["Infusione Ombrale"] = {
363497,
},
["Falce del Leone"] = {
363498,
},
["Impeto Ardente"] = {
363500,
364476,
},
["Egida Eterna del Gladiatore"] = {
363522,
},
["Maledizione Divorante del Gladiatore"] = {
363532,
},
["Ruggito del Leone"] = {
363557,
363572,
},
["Tempo di Raccolta"] = {
363560,
364392,
},
["Valzer Runico Infinito"] = {
363590,
364399,
},
["Resa dei Conti"] = {
363591,
364667,
},
["Attivatore del Tornado"] = {
363592,
364555,
},
["Sintonia del Codice"] = {
363655,
},
["Frenesia Omicida"] = {
363665,
364492,
},
["Astuzia Concentrata"] = {
363666,
364491,
},
["Bombardiere Impazzito"] = {
363667,
364490,
},
["Fiammacuore"] = {
363671,
364472,
},
["Avvento dell'Alba"] = {
363674,
364468,
},
["Scopo Glorioso"] = {
363675,
364304,
},
["Lucidità Arcana"] = {
363682,
364539,
},
["Bufonide Paziente"] = {
363701,
},
["Saltatore Prototipo"] = {
363703,
},
["Bufonide Rugginoso"] = {
363706,
},
["Tè del Grande Benessere"] = {
363733,
},
["Potenziale Primordiale"] = {
363734,
},
["Ballo Letale"] = {
363736,
364438,
},
["Distruzione Frenetica"] = {
363738,
364554,
},
["Pietra del Ritorno Dominata"] = {
363799,
},
["Imposizione"] = {
363913,
364553,
},
["Caccia al Tesoro"] = {
370090,
370304,
},
["Tecnica Immortale"] = {
363949,
364557,
},
["Avatar della Distruzione"] = {
363950,
},
["Imp-Patto Maligno"] = {
363951,
},
["Crescendo Funesto"] = {
363953,
},
["Rimozione Vantaggio"] = {
364086,
},
["Esplosione Cosmica"] = {
364087,
},
["Evocazione: Ambistomide Sfrecciante"] = {
364174,
},
["Evocazione: Scarabeide Feroce"] = {
364176,
},
["Evocazione: Fasianide Violento"] = {
364178,
},
["Evocazione: Multipollo"] = {
364181,
},
["Evocazione: Geomentale Stabilizzato"] = {
364182,
},
["Evocazione: Medusa del Terrore"] = {
364184,
},
["[DNT] Kill Credit: Orb Picked Up"] = {
364186,
},
["Evocazione: Protolletico"] = {
364193,
},
["Evocazione: Leporide Saltellante"] = {
364251,
},
["Evocazione: Microelicide"] = {
364252,
},
["Evocazione: Archetipo della Vigilanza"] = {
364254,
},
["Evocazione: Guscy"] = {
364255,
},
["Evocazione: Viperide Minaccioso"] = {
364256,
},
["Evocazione: Archetipo del Rinnovamento"] = {
364259,
},
["Progetto dell'Architetto"] = {
364362,
},
["Bocciolo Curativo"] = {
364365,
},
["Soffio del Cosmo"] = {
364415,
},
["Fonte Grandiosa"] = {
364417,
},
["Pugni di Primordio"] = {
364418,
},
["Pilastro Celestiale"] = {
364423,
},
["Mente Oscurata"] = {
364424,
},
["Conoscenza"] = {
364427,
},
["Dal Tramonto"] = {
364428,
},
["Strappato dal Portale"] = {
364436,
},
["Malvagità Intenzionale"] = {
364437,
},
["Gnomelia Cuorbullone"] = {
364451,
},
["Risonanza di Pocopoc"] = {
364477,
},
["Trovatesori"] = {
364478,
},
["Visione di Zereth"] = {
364480,
},
["Kill Credit: Find a Schematic"] = {
364521,
},
["Unità"] = {
364642,
364738,
364743,
364758,
364814,
364824,
364852,
364857,
364911,
364922,
364929,
364939,
387431,
},
["Rivelazione Anomalia"] = {
364871,
},
["Cristallizzato"] = {
364999,
},
["Pocopoc Cuoco"] = {
366694,
},
["Pocopoc Ammiraglio"] = {
366699,
},
["Evocazione: E'rnee"] = {
366069,
},
["Pietra Armonizzante di Effimero"] = {
365457,
},
["Osmosialico"] = {
365522,
},
["Flexialico"] = {
365524,
},
["Focialico"] = {
365527,
},
["Velocialico"] = {
365528,
},
["Oscurialico"] = {
365539,
},
["Potenzialico"] = {
365540,
},
["Costialico"] = {
365541,
},
["Ealialico"] = {
365542,
},
["Tossicialico"] = {
365543,
},
["Deflettialico"] = {
365544,
},
["Assorbitalico"] = {
365545,
},
["Reflettialico"] = {
365546,
},
["Extrattalico"] = {
365547,
},
["Fortialico"] = {
365548,
},
["Robustialico"] = {
365549,
},
["Relialico"] = {
365550,
},
["Efficialico"] = {
365551,
},
["Mangiatore di Anime del Gladiatore Cosmico"] = {
365559,
},
["Livello Chiave del Potere Impostato: 31"] = {
365654,
},
["Livello Chiave del Potere Impostato: 32"] = {
365656,
},
["Livello Chiave del Potere Impostato: 33"] = {
365658,
},
["Livello Chiave del Potere Impostato: 34"] = {
365659,
},
["Livello Chiave del Potere Impostato: 35"] = {
365660,
},
["Aggiunta Modificatore Chiave del Potere: Inferno"] = {
365664,
},
["Lama da Guerra Fusa Primordiale"] = {
365729,
},
["Lama Corta Fusa Primordiale"] = {
365730,
},
["Lama Incantata Fusa Primordiale"] = {
365731,
},
["Grandascia Fusa Primordiale"] = {
365734,
},
["Pocopoc Pirata"] = {
366696,
},
["Pocopoc Avventuroso"] = {
366697,
},
["Addomesticamento Supremo: Orixal"] = {
365881,
},
["Addomesticamento Supremo: Hadeon lo Spaccapietra"] = {
365941,
},
["Addomesticamento Supremo: Garudeon"] = {
365956,
},
["Salvatore del Sepolcro"] = {
366057,
366061,
},
["Pocopoc Malvagio"] = {
366700,
},
["Pocopoc Pacifico"] = {
366695,
},
["Purify (Cast)"] = {
366386,
},
["Corpo di Pocopoc di Bronzo e Oro"] = {
366270,
},
["Corpo di Pocopoc di Berillio e Argento"] = {
366280,
},
["Corpo di Pocopoc di Cobalto e Rame"] = {
366281,
},
["Corpo di Pocopoc di Rubino e Platino"] = {
366282,
},
["Componenti di Pocopoc di Oro e Rubino"] = {
366283,
},
["Fotocamera del Catalogatore"] = {
372822,
406237,
1221728,
},
["Componenti di Pocopoc d'Argento e Berillio"] = {
366291,
},
["Componenti di Pocopoc di Rame e Cobalto"] = {
366292,
},
["Avambracci di Diamante di Pocopoc"] = {
366293,
},
["Decorazione Viso di Pocopoc"] = {
366298,
},
["Nucleo Protetto di Pocopoc"] = {
366299,
},
["Nucleo Potenziato di Pocopoc"] = {
366300,
},
["Componenti di Pocopoc di Platino e Smeraldo"] = {
366301,
},
["Sayaad Casuale"] = {
366330,
},
["[DNT] Consume Enhancement"] = {
366333,
},
["Tornio della Genesi"] = {
366436,
},
["Aggiunta Modificatore Chiave del Potere: Ammantatura"] = {
366563,
},
["Set: Esopiastre del Vilautomatron"] = {
366626,
},
["Serpe delle Nubi Magenta"] = {
366647,
},
["Assistente Prefabbricato"] = {
366656,
},
["Pocoboldo"] = {
366718,
},
["Set: Paramenti dei Valarjar Onorevoli"] = {
366715,
},
["Pepepec"] = {
366735,
},
["Arsenale: Armi dei Ferroscuro"] = {
366756,
},
["Arsenale: Lame di Elune"] = {
366786,
},
["Set: Vessillo d'Arcanum Corrotto"] = {
366787,
},
["Set: Fili di Mezzanotte del Vagabondo"] = {
366788,
},
["Crostaceo Incrostato"] = {
366789,
},
["Sgracchio"] = {
366790,
},
["Tremolo Senior"] = {
366791,
},
["Barilotto dei Cieli"] = {
366792,
},
["Piccolo Maka'jin"] = {
366833,
},
["Pippin"] = {
366841,
},
["Drazka'zet l'Iraconda"] = {
366842,
},
["Sfera della Meditazione Illuminata"] = {
366861,
},
["Pocopoc Regale Amorevole"] = {
366883,
},
["Incenso d'Infinito"] = {
366882,
},
["Pietra del Ritorno degli Illuminati"] = {
366945,
},
["Ash'adar, Araldo dell'Alba"] = {
366962,
},
["Matrice di Traslocazione degli Alienatori"] = {
367013,
},
["Cassa Esplosiva di Xy'rath"] = {
367021,
},
["Completo di Scorta di Xy'rath"] = {
367036,
},
["Delizia di Velluto Rosso"] = {
367052,
},
["Creazione Terra Risvegliata"] = {
367152,
},
["Percezione!"] = {
367155,
},
["Pieno di Risorse!"] = {
367158,
},
["Creazione Fuoco Risvegliato"] = {
367161,
},
["Utilizzo Dispositivo"] = {
367162,
},
["Creazione Ordine Risvegliato"] = {
367163,
},
["Creazione Aria Risvegliata"] = {
367165,
},
["Creazione Gelo Risvegliato"] = {
367166,
},
["Creazione Decadimento Risvegliato"] = {
367167,
},
["Robot da Officina Utile"] = {
367189,
},
["Sciabola Distintiva di Xy'rath"] = {
367191,
},
["Cerchia Musicale dei Jiro"] = {
367202,
},
["Primo Sigillo"] = {
367241,
},
["Elegia degli Eterni"] = {
367246,
},
["Offerte ai Primi"] = {
367293,
},
["Ingegno dell'Architetto"] = {
367307,
368203,
},
["Acume Prismatico"] = {
367325,
},
["Protoforgia Tascabile"] = {
367333,
},
["Covata del Banchetto Interminabile"] = {
367336,
},
["Set: Ornamenti di Mezzanotte del Viandante"] = {
367350,
},
["Pocopoc"] = {
367376,
},
["Glifo - Lupino Spettrale"] = {
367389,
},
["Lupino Spettrale"] = {
367388,
},
["Glifo - Volpino Spettrale"] = {
367393,
},
["Volpino Spettrale"] = {
367392,
},
["Potenziamento Eterno"] = {
367405,
},
["Condotti Gratuiti"] = {
367421,
},
["Strumento di Diffusione del Protettore"] = {
367470,
},
["Creazione Ira Risvegliata"] = {
367567,
},
["Trasformazione Protopologica"] = {
367568,
},
["Set: Campane di Arlecchino di Lunacupa"] = {
367579,
},
["Set: Fili Viola del Vagabondo"] = {
367582,
},
["Set: Ornamenti Viola del Viandante"] = {
367583,
},
["Spada Lunga Fusa Primordiale"] = {
367585,
},
["Mazza Fusa Primordiale"] = {
367586,
},
["Spada Malefica d'Ossidiana Ardente"] = {
367587,
},
["Alabarda d'Ossidiana Ardente"] = {
367588,
},
["Sfondafaccia d'Ossidiana Ardente"] = {
367589,
},
["Spadone d'Ossidiana Ardente"] = {
367590,
},
["Frantumatore d'Ossidiana Ardente"] = {
367591,
},
["Invocatore d'Ossidiana Ardente"] = {
367592,
},
["Fendicarne d'Ossidiana Ardente"] = {
367593,
},
["Ascia Runica d'Ossidiana Ardente"] = {
367594,
},
["Avambracci Fusi Primordiali"] = {
367601,
},
["Grancintura Fusa Primordiale"] = {
367602,
},
["Paraspalle Fusi Primordiali"] = {
367603,
},
["Gambali Corazzati Fusi Primordiali"] = {
367604,
},
["Elmo Fuso Primordiale"] = {
367605,
},
["Guanti Lunghi Fusi Primordiali"] = {
367606,
},
["Calzari Fusi Primordiali"] = {
367607,
},
["Pettorale Corazzato Fuso Primordiale"] = {
367608,
},
["Polsiere Foderate della Compagnia degli Alleati"] = {
367614,
395959,
},
["Cotta della Generosità degli Alleati"] = {
367615,
},
["Stivali da Guerra Impetuosi dell'Impunità"] = {
367616,
},
["Elmo Impetuoso della Vendetta"] = {
367617,
},
["Cintura di Fuocogelo Instabile"] = {
367618,
},
["Gambali Foderati di Fuocogelo della Preparazione"] = {
367619,
},
["Manta delle Onde dei Coralli"] = {
367620,
},
["Scudo Difensore Fuso Primordiale"] = {
367622,
},
["Scudo del Focolare"] = {
367623,
372031,
},
["Set: Munizioni del Bracconiere"] = {
367627,
},
["Set: Catene dei Valarjar Onorevoli"] = {
367633,
},
["Set: Ornamenti Azzurri del Viandante"] = {
367637,
},
["Set: Fili Azzurri del Vagabondo"] = {
367638,
},
["Lupino Vincolato al Cuore"] = {
367673,
},
["Grandragone Mangiafatuo"] = {
367676,
},
["Testata di Vombatide"] = {
367682,
},
["Ichabod"] = {
367696,
},
["Impostazione Mappa Chiave del Potere: Tazavesh: Azzardo di So'leah"] = {
367697,
},
["Impostazione Mappa Chiave del Potere: Tazavesh: Strade delle Meraviglie"] = {
367698,
},
["Piccolo Ursoc"] = {
367702,
},
["Lega d'Ossidiana Ardente"] = {
367713,
},
["Lega Impetuosa"] = {
367714,
},
["Squarcio di Lupino"] = {
367722,
},
["Egbob"] = {
367732,
},
["Saggezza di Falconide"] = {
367733,
},
["Buzzone"] = {
367748,
},
["Garrlok"] = {
367768,
},
["Sfondazoccoli"] = {
367778,
},
["Guardiano della Cacciatrice"] = {
367800,
},
["Scheggia di Fenditura Pulsante"] = {
367802,
368775,
},
["Scrigno di Tesori Acquisiti"] = {
367804,
367805,
},
["Impatto dello Spaccaterra"] = {
367808,
},
["Tartaruga da Battaglia Verde Selvaggia"] = {
367826,
},
["Nucleo d'Intensità del Rivendicatore"] = {
367835,
368894,
},
["Kodo da Assedio Corazzato"] = {
367875,
},
["Gabbia Intricata del Pensiero"] = {
367885,
},
["Lontano dagli Oc-Xy"] = {
367891,
},
["Fonte di Potere Effimero"] = {
367894,
},
["Ricettacolo delle Possibilità Profonde"] = {
367898,
},
["Rabbia Risonante"] = {
367937,
},
["Tessuto Risonante"] = {
367938,
},
["Carapace Risonante"] = {
367939,
},
["Muco Risonante"] = {
367940,
},
["Ricrescita Risonante"] = {
367941,
},
["Eclissi Tetra"] = {
367924,
},
["Cicatrici del Conflitto Fraterno"] = {
367929,
367930,
},
["Speranza del Leone"] = {
367950,
},
["Disperazione del Residuo"] = {
367951,
},
["Singolarità Suprema"] = {
367952,
},
["Giudizio Distorto"] = {
367953,
369238,
},
["Set: Tenuta dei Valarjar Onorevoli"] = {
367967,
},
["Sabbie Prodigiose"] = {
367973,
},
["Annullamento Sicurezza"] = {
367983,
},
["Bufonide Rimbalzante"] = {
368029,
},
["Cera di Provis"] = {
368038,
},
["Integrazione degli Automa"] = {
368050,
},
["Contenitore di Esemplari di Firim"] = {
368121,
},
["Rattofauce Sputapiaga Colossale"] = {
368105,
},
["Pterrordattilo Dorato Corazzato"] = {
368126,
},
["Rattofauce Spettrale Colossale"] = {
368128,
},
["Sovrintendente di Zereth"] = {
368158,
},
["Set: Vincoli di Corteccia dell'Incubo dell'Arcidruido"] = {
368236,
},
["Set: Vessillo della Caldera Dormiente"] = {
368248,
},
["Set: Ossa del Cacciatore del Sangue"] = {
368249,
},
["Set: Stracci del Bucaniere Spaccone"] = {
368250,
},
["Set: Ornamenti Cremisi del Viandante"] = {
368270,
},
["Set: Fili Cremisi del Vagabondo"] = {
368272,
},
["Carico di Frutta Misteriosa"] = {
368278,
},
["Set: Tenuta da Battaglia dei Valarjar Onorevoli"] = {
368301,
},
["Set: Ornamenti Nevosi del Viandante"] = {
368305,
},
["Set: Fili Nevosi del Vagabondo"] = {
368306,
},
["Set: Stracci del Bucaniere Ardito"] = {
368307,
},
["Arsenale: Armamenti di Vilfuoco di Rubino"] = {
368312,
},
["Alcettino"] = {
368314,
},
["Nucleo di Automa Infestato"] = {
368316,
},
["Aggiunta Modificatore Chiave del Potere: Codifica"] = {
368328,
},
["Insegnamenti degli Anziani"] = {
368389,
},
["Caraffa di Potenziale Inutilizzato"] = {
368491,
},
["Modulo: Spalle del Sepolcro"] = {
368663,
},
["Modulo: Torso del Sepolcro"] = {
368664,
},
["Modulo: Testa del Sepolcro"] = {
368665,
},
["Modulo: Gambe del Sepolcro"] = {
368666,
},
["Modulo: Mani del Sepolcro"] = {
368667,
},
["Travestimento da Strillastormo Im-BECC-abile"] = {
368743,
},
["Ritorno a Brill"] = {
368788,
},
["Dracondoso Serpeggiante"] = {
368893,
},
["Proto-Draco Rinnovato"] = {
368896,
},
["Velocidraco del Vento"] = {
368899,
},
["Dracobrado della Rupe"] = {
368901,
},
["Dispersione d'Infusione"] = {
369106,
},
["Creazione Mappa del Tesoro"] = {
369177,
375917,
375923,
375927,
},
["Essenza del Risveglio"] = {
369277,
},
["Richiamo Alanera d'Ossidiana"] = {
369293,
},
["Venti di Ohn'ahra"] = {
381996,
},
["Protezione Terrigena"] = {
375270,
},
["Mappa del Tesoro: Pianure di Ohn'ahra"] = {
369403,
378946,
},
["Giada, Veggente Luminosa"] = {
369451,
},
["Amalgama della Rabbia"] = {
369476,
},
["Saltatore del Pantano Ceruleo"] = {
369480,
},
["Urlotorvo"] = {
369666,
},
["Pozione dell'Esperienza"] = {
369707,
},
["Draghetto d'Onice Ingioiellato"] = {
369723,
374514,
},
["Rete Lunga Versatile"] = {
369814,
},
["Medicina Ornitologica"] = {
369991,
},
["Azzeramento Corsa"] = {
370007,
},
["Unione Parti"] = {
370098,
},
["Setaccio col Fuoco"] = {
370274,
},
["Mangiatore di Anime del Gladiatore Eterno"] = {
370346,
},
["Tributo agli Illuminati"] = {
370356,
},
["Attrezzi"] = {
370384,
},
["Compagnia"] = {
370433,
},
["Fiala dell'Occhio nel Ciclone"] = {
370438,
371354,
},
["Fiala dell'Aria Immobile"] = {
370453,
371204,
},
["Fiala della Conservazione Gelida"] = {
370456,
370653,
370661,
370662,
},
["Fiala Ghiacciata della Rabbia Corrompente"] = {
370457,
374000,
},
["Fiala dell'Isolamento Caricato"] = {
370460,
371386,
},
["Fiala della Furia Glaciale"] = {
370462,
373257,
},
["Fiala del Potenziamento Statico"] = {
370463,
370652,
},
["Fiala della Versatilità Tiepida"] = {
370465,
371172,
},
["Fiala della Destrezza Aerata"] = {
370472,
371458,
393712,
393713,
},
["Fiala della Precisione Fumante"] = {
370473,
371457,
393719,
393721,
},
["Fiala Caricata dell'Alacrità"] = {
370476,
371186,
},
["Pozione della Fatalità Congelata"] = {
370478,
371646,
371651,
371653,
},
["Fiala Cristallina della Percezione"] = {
370483,
371454,
393715,
393716,
},
["Fiala di Caos Elementale"] = {
370504,
371339,
},
["Pozione di Cura Rinfrescante"] = {
370511,
370539,
},
["Putrescenza Imbottigliata"] = {
370521,
372046,
},
["Pozione del Focus Congelato"] = {
370524,
371033,
},
["Pozione della Lucidità Raggelata"] = {
370525,
371149,
371151,
371152,
},
["Pozione della Vitalità Avvizzita"] = {
370528,
371039,
},
["Agente di Canalizzazione Neurale Residua"] = {
370533,
371622,
},
["Sospensione di Spore Delicata"] = {
370536,
371055,
},
["Pozione Elementale della Potenza Suprema"] = {
370543,
371028,
},
["Pozione di Mana Aerata"] = {
370547,
370607,
},
["Pozione Elementale del Potere"] = {
370551,
371024,
},
["Pozione dello Zefiro Silenzioso"] = {
370556,
371125,
371133,
371134,
},
["Pozione delle Raffiche"] = {
370558,
371164,
371166,
371167,
},
["Pozione della Rivelazione Folgorante"] = {
370561,
},
["Auricolari della Concentrazione Tranquilla"] = {
370568,
},
["Zampalesta di Smeraldo Elusivo"] = {
370620,
},
["Calderone di Pozioni della Potenza"] = {
370668,
371515,
371519,
371521,
},
["Calderone di Pozioni della Potenza Suprema"] = {
370672,
},
["Calderone di Pooka"] = {
370673,
},
["Pietra Alchemica Sostenitrice"] = {
370676,
375844,
},
["Pietra Alchemica Alacre"] = {
370677,
375626,
},
["Set: Dedizione dei Cavalieri del Sangue"] = {
370686,
},
["Rilevatore di Metalli della Spedizione"] = {
370687,
},
["Trasmutazione - Fuoco Risvegliato"] = {
370707,
},
["Trasmutazione - Gelo Risvegliato"] = {
370708,
},
["Trasmutazione - Terra Risvegliata"] = {
370710,
},
["Trasmutazione - Aria Risvegliata"] = {
370711,
},
["Trasmutazione - Decadimento in Elementi"] = {
370714,
},
["Trasmutazione - Ordine in Elementi"] = {
370715,
},
["Convergente Primordiale"] = {
370717,
},
["Omnium Draconis"] = {
370722,
},
["Incenso Sagace"] = {
370723,
371233,
371282,
371283,
},
["Incenso Sonnolento"] = {
370724,
371239,
371299,
371301,
},
["Incenso Gioioso"] = {
370725,
371467,
371493,
371494,
371497,
371500,
},
["Incenso Fervido"] = {
370728,
},
["Draconium Fluidico Stabile"] = {
370729,
},
["Sale della Stirpe"] = {
370730,
},
["Olio di Fuocotorto"] = {
370731,
},
["Pozione del Potenziamento Agitante"] = {
370732,
},
["Fiala Reattiva dell'Abbellimento"] = {
370733,
},
["Consapevolezza Illustre"] = {
370735,
},
["Inibitore d'Assorbimento di Pozioni"] = {
370738,
371700,
},
["Pozione Sperimentale Base"] = {
370743,
},
["Pozione Sperimentale Avanzata"] = {
370745,
},
["Fiala Sperimentale Base"] = {
370746,
},
["Fiala Sperimentale Avanzata"] = {
370747,
},
["Sorvolacoste dei Tuskarr"] = {
370770,
},
["Fuocogelo Instabile"] = {
370788,
},
["Rivelazione Folgorante"] = {
370816,
},
["Set: Completo dei Guardaboschi Oscuri"] = {
370822,
},
["Antidoto per Tossina"] = {
371045,
407187,
},
["Elisir Magico del Peone Nauseato"] = {
371050,
},
["Travestimento da Strillastormo Im-BECC-abile V2"] = {
371103,
},
["Magmammut Sotterraneo"] = {
371176,
},
["Fusione di Draconium"] = {
371224,
},
["Fusione di Serevite"] = {
371225,
},
["Bottiglia di Acqua di Mare Salata"] = {
371279,
371323,
},
["Serbatoio Auto-Raccoglitore del Professor Cinguetti"] = {
371300,
},
["Collegamento Filo"] = {
371303,
},
["Spuntoni per Armatura"] = {
371349,
372528,
396581,
},
["Falcetto di Khaz'gorite"] = {
371365,
},
["Piccone di Khaz'gorite"] = {
371366,
},
["Coltello da Scuoiatura di Khaz'gorite"] = {
371367,
},
["Set di Aghi di Khaz'gorite"] = {
371368,
},
["Coltello da Conciatore di Khaz'gorite"] = {
371369,
},
["Attrezzi da Conciatore di Khaz'gorite"] = {
371371,
},
["Martello del Drago Nero Toccato"] = {
371372,
},
["Attrezzi da Fabbro di Khaz'gorite"] = {
371374,
},
["Chiave Universale di Serevite"] = {
371394,
371811,
},
["Martello per Riparazioni di Serevite"] = {
371768,
},
["Kudine l'Incudine"] = {
371403,
378738,
},
["Martello da Fabbro di Khaz'gorite"] = {
371412,
},
["Travestimento da Arpia Im-BECC-abile del Professor Cinguetti"] = {
371470,
},
["Decifrazione dei Codici Antichi"] = {
371525,
371574,
},
["Sbiru"] = {
371534,
},
["Preparazione Calderone di Pozioni della Potenza Suprema"] = {
406963,
406964,
406965,
},
["Bevanda Sospettosamente Ambigua"] = {
371541,
371546,
371547,
},
["[DNT] Summon Brena's Totem"] = {
371593,
},
["Risveglina"] = {
371594,
},
["Martello e Chiodo"] = {
371603,
},
["Evocazione: Violenza Viola"] = {
371621,
},
["Evocazione: Rananatra Segreta"] = {
371636,
},
["D. E. R."] = {
371637,
},
["Attrezzo Primordiale Potenziato"] = {
371641,
371680,
371681,
},
["Cote Primordiale"] = {
371650,
},
["Evocazione: Mini-Mostro Cristallino"] = {
371655,
},
["Private Conversation [DNT]"] = {
411154,
},
["Pietra da Contrappeso Primordiale"] = {
371674,
},
["Evocazione: Signor Muschioxeles"] = {
371675,
},
["Arma con Contrappeso Primordiale"] = {
371676,
371677,
371678,
},
["Pietra Tagliente Primordiale"] = {
371682,
},
["Scettro della Faglia"] = {
371689,
},
["Ricerca nella Borsa"] = {
371831,
},
["Cave In Clear [DNT]"] = {
371707,
},
["Preparazione Calderone di Pooka"] = {
371723,
371724,
371725,
},
["Vendetta Impetuosa"] = {
371886,
},
["Evocazione: Yipper"] = {
371925,
},
["Vivolpe Perduta nel Tempo"] = {
371930,
},
["D. E. R. A. P. S."] = {
372084,
},
["Proto-Draco Rinnovato: Scaglie Rosse"] = {
372091,
},
["Tasca di Sapori Alchemici"] = {
372120,
},
["Lancio Rete da Pesca"] = {
393734,
},
["Colpo Stella 2"] = {
372282,
},
["Stendardo del Torneo"] = {
372403,
},
["Ritirata Rapida"] = {
372409,
},
["Raggio Destabilizzatore Temporale"] = {
372959,
373029,
},
["Lancia di Rubino"] = {
372533,
},
["Casco Infuso di Elementi"] = {
372573,
382371,
},
["Pescebalza di Zaffiro"] = {
372585,
},
["Carica dell'Esca"] = {
372666,
390568,
},
["Infusione Primordiale"] = {
405452,
},
["Evocazione: Pesce Fortunato di Jean"] = {
372750,
},
["Utilizzo Cristallo Azzurro Esaurito"] = {
372762,
},
["Individuatore Totem Equipaggiato"] = {
372848,
},
["Vivacità"] = {
454857,
455391,
463611,
},
["Potenziamento Difenditrice Azzurra"] = {
373031,
},
["D. E. R. A. P. O. N. E."] = {
373061,
},
["Sferzata di Corda"] = {
373112,
},
["[PH] Primalist Keystone"] = {
373127,
},
["Assorbimento Elementi"] = {
373160,
},
["Dispositivo di Conservazione della Saggezza"] = {
373230,
},
["Pugno del Drago Sacro"] = {
373235,
397648,
397650,
397652,
},
["Vincolo Gelido"] = {
373239,
397258,
397261,
397262,
},
["Potenziale Predestinato"] = {
373264,
},
["Destino Predestinato"] = {
373266,
},
["Black Dragon Touched Hammer Bonus (DNT)"] = {
373288,
},
["NasconDinamo 54 Malfunzionante"] = {
373351,
},
["Essenza d'Acqua Concentrata"] = {
373463,
},
["Fusione dei Frammenti di Fiamma"] = {
373564,
},
["Prosciugamento Granulo Temporale"] = {
373569,
},
["Soffio in Prestito"] = {
373629,
},
["Magmammut Leale"] = {
373859,
},
["Benedizione di Tyr"] = {
394716,
},
["Svolazzina Addomesticata"] = {
374032,
},
["Svolazzina Azzurra"] = {
374034,
},
["Svolazzina Verdeggiante"] = {
374048,
},
["Sfiorasabbia Insigne"] = {
374071,
},
["Salamantera Antica"] = {
374090,
},
["Salamantera Corallina"] = {
374097,
},
["Salamantera Scagliatuono"] = {
374098,
},
["Lumacone Ribollente"] = {
374138,
},
["Gusciack"] = {
374155,
},
["Lumaca Elementale Appiccicosa"] = {
374157,
},
["Lumaca di Mondo Scarty"] = {
374162,
},
["Mammut da Pesca Insigne"] = {
374172,
},
["Mammut Muscoso"] = {
374194,
},
["Portatore Calcapianure"] = {
374196,
},
["Fiasca Rinvigorente"] = {
374203,
375881,
},
["Pellesalda da Soma dell'Esploratore"] = {
374204,
},
["Gelo delle Profondità"] = {
374233,
},
["Purificazione di Tyr"] = {
374243,
},
["Lizi, Pestatrice Spinatonante"] = {
374247,
},
["Cornolesto Irrequieto"] = {
374263,
},
["Magmammut Furente"] = {
374275,
},
["Magmammut Rinnovato"] = {
374278,
},
["Rubino della Regina Competente"] = {
374437,
},
["Zaffiro Mistico Zen"] = {
374438,
},
["Smeraldo Vibrante Energizzato"] = {
374439,
},
["Onice Frammentato del Sensei"] = {
374440,
},
["Ambra dell'Eternità Solida"] = {
374441,
},
["Alexstraszite Competente"] = {
374442,
},
["Alexstraszite del Sensei"] = {
374443,
},
["Alexstraszite Radiosa"] = {
374444,
},
["Alexstraszite Letale"] = {
374445,
},
["Malygosite Radiosa"] = {
374446,
},
["Malygosite Energizzata"] = {
374447,
},
["Malygosite Zen"] = {
374448,
},
["Malygosite Tempestosa"] = {
374449,
},
["Ysemeraldo Competente"] = {
374450,
},
["Ysemeraldo Affilato"] = {
374453,
},
["Ysemeraldo Energizzato"] = {
374454,
},
["Ysemeraldo Rapido"] = {
374455,
},
["Neltharite del Sensei"] = {
374456,
},
["Neltharite Affilata"] = {
374457,
},
["Neltharite Zen"] = {
374458,
},
["Neltharite Fratturata"] = {
374459,
},
["Nozdormite Scheggiata"] = {
374460,
},
["Nozdormite Vigorosa"] = {
374461,
},
["Nozdormite Poderosa"] = {
374462,
},
["Nozdormite Stabile"] = {
374463,
},
["Diamante Illimitato Iscritto"] = {
374465,
},
["Diamante Illimitato Feroce"] = {
374467,
},
["Diamante Illimitato Esperto"] = {
374468,
},
["Prova del Globo della Pietra Primordiale"] = {
374469,
},
["Diamante Illimitato Risplendente"] = {
374470,
},
["Castone a Strati per Medaglione"] = {
374472,
},
["Fermaglio Scintillante"] = {
374475,
},
["Fiala Draconica"] = {
374477,
},
["Lenti Senza Montatura"] = {
374478,
},
["Pietra Lucida"] = {
374480,
},
["Sabbia Assorbente"] = {
374483,
},
["Polverino"] = {
374484,
},
["Idolo della Protettrice della Vita"] = {
374486,
376642,
},
["Idolo del Plasmamagie"] = {
374488,
376640,
},
["Idolo della Sognatrice"] = {
374490,
376638,
},
["Idolo del Custode della Terra"] = {
374493,
376636,
},
["Pendente dei Pericoli Imminenti"] = {
374494,
},
["Amuleto Ingioiellato del Combattente Cremisi"] = {
374495,
},
["Anello con Sigillo Ingioiellato del Combattente Cremisi"] = {
374496,
},
["Anello con Sigillo della Consapevolezza Titanica"] = {
374497,
},
["Clessidra ad Anelli"] = {
374498,
376300,
},
["Lazo Elementale"] = {
374499,
375323,
},
["Girocollo della Protezione"] = {
374501,
375218,
},
["Scultura del Narcisista"] = {
374502,
376585,
},
["Intaglio Rosso Rivitalizzante"] = {
374506,
376020,
},
["Statua dell'Alfiere di Tyr"] = {
374508,
376955,
},
["\"Pignatta\" dei Djaradin"] = {
374509,
376953,
377084,
377085,
},
["Draghetto di Rubino Ingioiellato"] = {
374510,
375711,
},
["Draghetto di Smeraldo Ingioiellato"] = {
374511,
375712,
},
["Draghetto di Zaffiro Ingioiellato"] = {
374512,
375709,
},
["Draghetto d'Ambra Ingioiellato"] = {
374516,
375710,
},
["Prisma della Proiezione"] = {
374518,
374957,
},
["Offerta in Gioielli"] = {
374522,
},
["Prisma Convergente"] = {
374525,
376088,
},
["Bifocali per Titoli"] = {
374530,
},
["Lente d'Ingrandimento per Mancini"] = {
374531,
},
["Lente d'Ingrandimento d'Onice Frammentato"] = {
374532,
},
["Focus Cromatico"] = {
374537,
},
["Trifocali per Clausole"] = {
374538,
},
["Amplificatore di Margini Magnifico"] = {
374540,
},
["Lenti d'Ingrandimento di Alexstraszite"] = {
374542,
},
["Visione della Sognatrice"] = {
374547,
},
["Gloria del Custode"] = {
374548,
},
["Premio del Custode della Terra"] = {
374549,
},
["Pazienza del Guardiano del Tempo"] = {
374550,
},
["Cuore del Drago Ingioiellato"] = {
374551,
},
["Armonia Elementale"] = {
374553,
},
["Castagna"] = {
374600,
},
["Diffusore per Fumo"] = {
374604,
},
["Creazione Calco della Tavoletta"] = {
374629,
},
["Saltalberi Perduto nel Tempo"] = {
374710,
},
["Pistacchio"] = {
374734,
},
["Spirito della Marea"] = {
374751,
},
["Spirito di Polvere"] = {
374755,
},
["Spirito Infiammato"] = {
374840,
},
["Spirito della Burrasca"] = {
374883,
},
["Orsacchiottino"] = {
374887,
},
["Baffuk"] = {
374889,
},
["Beni Più che Preziosi"] = {
374893,
},
["Amio"] = {
374895,
},
["Impostazione Mappa Chiave del Potere: Darsena di Ferro"] = {
374925,
},
["Impostazione Mappa Chiave del Potere: Deposito del Frecciacupa"] = {
374926,
},
["Tempesta della Forgia"] = {
381698,
},
["Signor Nota"] = {
374998,
},
["Fiamma Fantasma"] = {
375035,
},
["Tomo Turbato"] = {
375036,
},
["Rosapiuma"] = {
375043,
},
["Bunbo"] = {
375045,
},
["Sciattino"] = {
375047,
},
["Occhiali da Sole \"con Strass\""] = {
375063,
},
["Alacinerea"] = {
375085,
},
["Gerald"] = {
375089,
},
["Iggy"] = {
375090,
},
["Maschera Resiliente del Combattente Cremisi"] = {
375126,
},
["Corazza Resiliente del Combattente Cremisi"] = {
375127,
},
["Calzoni Resilienti del Combattente Cremisi"] = {
375128,
},
["Spalletti Resilienti del Combattente Cremisi"] = {
375129,
},
["Guanti Resilienti del Combattente Cremisi"] = {
375130,
},
["Stivali Resilienti del Combattente Cremisi"] = {
375131,
},
["Bracciali Leggeri Resilienti del Combattente Cremisi"] = {
375132,
},
["Cintura Resiliente del Combattente Cremisi"] = {
375133,
},
["Copricapo Adamantino del Combattente Cremisi"] = {
375134,
},
["Cotta di Maglia Adamantina del Combattente Cremisi"] = {
375135,
},
["Gambiere Adamantine del Combattente Cremisi"] = {
375136,
},
["Spalline Adamantine del Combattente Cremisi"] = {
375137,
},
["Guanti Lunghi Adamantini del Combattente Cremisi"] = {
375138,
},
["Stivaletti Adamantini del Combattente Cremisi"] = {
375139,
},
["Polsiere Adamantine del Combattente Cremisi"] = {
375140,
},
["Cinturone Adamantino del Combattente Cremisi"] = {
375141,
},
["Stivali dell'Espulsione Viscida"] = {
375142,
},
["Calzari della Spina Tossica"] = {
375143,
},
["Mantello di Pelliccia Calda degli Alleati"] = {
375144,
},
["Bracciali Leggeri del Vecchio Spirito"] = {
375145,
},
["Guanti per le Palle di Neve"] = {
375146,
},
["Cinta con Ninnoli Spirituali"] = {
375147,
},
["Cappuccio dello Spirito Impetuoso"] = {
375148,
},
["Calzari Impetuosi dell'Indennità"] = {
375149,
},
["Stivalacci Intrisi di Veleno"] = {
375150,
},
["Stivaletti Rocciosi Acidi"] = {
375151,
},
["Lazo dello Spirito Selvatico"] = {
375152,
},
["Sgocciolatori di Rugiada dell'Antenato"] = {
375153,
},
["Paramani per Redini di Scaglie"] = {
375154,
},
["Stivali dell'Indulto Impetuosi"] = {
375155,
},
["Cimiero Protettivo Impetuoso"] = {
375156,
},
["Gambali Foderati della Khan Sansok degli Alleati"] = {
375157,
},
["Ornamenti con Zanne"] = {
377708,
},
["Potenziamento d'Armatura Congelato"] = {
375161,
},
["Potenziamento d'Armatura Feroce"] = {
375162,
},
["Tenda degli Gnoll"] = {
375171,
},
["Poltrona a Sacco dei Tuskarr"] = {
375172,
376751,
},
["Pelle Impetuosa"] = {
375176,
},
["Scaglie Impetuose"] = {
375180,
},
["Zaino di Fiori di Sontuoso"] = {
375189,
},
["Zaino Rinforzato"] = {
375190,
},
["Cappello dello Scuoiatore Esperto"] = {
375191,
},
["Copricapo Risplendente"] = {
375192,
},
["Guanti a Prova di Folgore"] = {
375193,
},
["Camice Capolavoro"] = {
375194,
},
["Grembiule a Prova di Fiamma"] = {
375195,
},
["Cappello dell'Alchimista Esperto"] = {
375196,
},
["Copricapo Sfolgorante"] = {
381424,
},
["Petalo"] = {
375223,
},
["Salamantera Perduta nel Tempo"] = {
375235,
},
["Salamantera Rosa"] = {
375242,
},
["Pilota"] = {
375266,
},
["Punta Incisa"] = {
375293,
},
["Fiasca d'Acqua"] = {
375295,
},
["Zaino Alato dei Grinfianera"] = {
375298,
},
["Anatroccolo di Germano Reale"] = {
375312,
},
["Anatrobot"] = {
375321,
382332,
},
["Anatra Viridescente"] = {
375344,
},
["Anatra Perduta nel Tempo"] = {
375355,
},
["Pietra del Ritorno dei Viaggiatori nel Tempo"] = {
375357,
},
["Anello Cambiacolore delle Meraviglie"] = {
375369,
},
["Reggizoccolo"] = {
375378,
},
["Kit Medico"] = {
375381,
},
["Nidificatore Piumanera"] = {
375413,
},
["Piumachiara"] = {
375448,
},
["Dentelegno Nuotatore"] = {
375473,
},
["Somnius"] = {
414994,
},
["Venti Incantati"] = {
375497,
},
["Castor"] = {
375499,
},
["Emmah"] = {
375511,
},
["Patos"] = {
375536,
},
["Berillomanto"] = {
375553,
},
["Puledro Vorquin Perduto nel Tempo"] = {
375567,
},
["Lancio Rastrello"] = {
375570,
},
["Pallibrius"] = {
414979,
},
["Magia Blu Ribollente"] = {
375607,
},
["Kobaldt"] = {
375642,
},
["Spyragos"] = {
375707,
},
["Prole Tempestosa Primordiale"] = {
375713,
},
["Esca per Sgombro Panzascaglia"] = {
375779,
},
["Esca per Piranha Millemorsi"] = {
375781,
},
["Esca per Testa di Drago Temporale"] = {
375784,
},
["Esca per Pesce Scorpione Ceruleo"] = {
375785,
},
["Lapis Cristallino"] = {
375845,
},
["Vaso d'Insetti di Keshki"] = {
375855,
},
["Mappa del Tesoro: Sponde del Risveglio"] = {
375918,
},
["Mappa del Tesoro: Thaldraszus"] = {
375920,
},
["Mappa del Tesoro: Vastità Azzurra"] = {
375926,
},
["Feromoni Imbottigliati"] = {
375935,
},
["Vera dei Nuovi Inizi"] = {
376233,
},
["Evocazione: Ser Basilton"] = {
376302,
},
["Corno del Cacciatore Vigoroso"] = {
376438,
},
["Open Garrision Tree [DNT]"] = {
376443,
378853,
},
["Cappuccio del Tempo Crescente"] = {
376492,
},
["Amitto dei Blu"] = {
376493,
387144,
},
["Fascione Impetuoso della Gesticolazione"] = {
376494,
},
["Coprigambe Impetuosi della Possibilità"] = {
376495,
387307,
},
["Calzature dei Draghi Blu"] = {
376496,
383200,
},
["Polsiere Foderate della Dilatazione Temporale degli Alleati"] = {
376497,
},
["Pianelle di Telazzurra"] = {
376501,
},
["Fascia di Cronostoffa"] = {
376505,
},
["Mantello di Stoffabrada del Combattente Cremisi"] = {
376519,
},
["Tunica di Stoffabrada del Combattente Cremisi"] = {
376520,
},
["Stivaletti di Stoffabrada del Combattente Cremisi"] = {
376521,
},
["Guanti di Stoffabrada del Combattente Cremisi"] = {
376522,
},
["Cappuccio di Stoffabrada del Combattente Cremisi"] = {
376523,
},
["Gambiere di Stoffabrada del Combattente Cremisi"] = {
376524,
},
["Spalletti di Stoffabrada del Combattente Cremisi"] = {
376525,
},
["Fascia di Stoffabrada del Combattente Cremisi"] = {
376526,
},
["Fasce di Stoffabrada del Combattente Cremisi"] = {
376527,
},
["Zaino della Spedizione di Telazzurra"] = {
376529,
},
["Stendardo di Erbologia dell'Esploratore"] = {
376531,
387218,
387255,
387257,
},
["Stendardo di Geologia dell'Esploratore"] = {
376532,
387911,
387935,
387937,
},
["Stoffa per Lucidatura Vibrante"] = {
376534,
},
["Filo per Ricami Cromatico"] = {
376536,
},
["Filo per Ricami Scintillante"] = {
376537,
},
["Ornamento Magico Vibrante"] = {
387284,
387285,
387286,
},
["Ornamento Magico Gelido"] = {
376539,
387291,
387293,
387294,
},
["Ornamento Magico Temporale"] = {
376540,
387295,
387296,
387298,
},
["Imbottitura di Seta Blu"] = {
376541,
387335,
},
["Fasce Avvolgenti di Bronzo"] = {
376542,
396442,
},
["Tonaca dell'Alchimista di Stoffabrada Magistrale"] = {
376544,
},
["Cappello da Chef di Stoffabrada Magistrale"] = {
376548,
},
["Cappello da Incantatore di Stoffabrada Magistrale"] = {
376550,
},
["Cappello da Pesca di Stoffabrada Magistrale"] = {
376552,
},
["Cappello da Giardinaggio di Stoffabrada Magistrale"] = {
376554,
},
["Rotolo di Stoffabrada Impetuosa"] = {
376559,
},
["Borsa dei Reagenti di Cronostoffa"] = {
376561,
},
["Dispositivo con Forbici per Tessuto di Draconium"] = {
376563,
},
["Dispositivo con Forbici per Tessuto di Khaz'gorite"] = {
376564,
},
["Paperella Pelusciosa"] = {
376565,
},
["Drappo Funebre Misero"] = {
376566,
383503,
},
["Cuscino del Viaggio nel Tempo"] = {
376567,
387288,
},
["Cuscino Freddo"] = {
376568,
387381,
},
["Tenda della Spedizione delle Scaglie di Drago"] = {
376570,
},
["Diamante Illimitato Transzonale"] = {
376582,
},
["Arcanobomba"] = {
376600,
},
["Bracciali Foderati di Draconium del Combattente Cremisi"] = {
376617,
},
["Pettorale Corazzato di Draconium del Combattente Cremisi"] = {
376618,
},
["Guanti Lunghi di Draconium del Combattente Cremisi"] = {
376619,
},
["Gambiere Rinforzate di Draconium del Combattente Cremisi"] = {
376620,
},
["Elmo di Draconium del Combattente Cremisi"] = {
376621,
},
["Paraspalle di Draconium del Combattente Cremisi"] = {
376622,
},
["Calzari di Draconium del Combattente Cremisi"] = {
376623,
},
["Cintura Foderata di Draconium del Combattente Cremisi"] = {
376624,
},
["Mela Acida"] = {
376662,
},
["Trespolo di Ohuna"] = {
376664,
},
["Scudo di Magma"] = {
379420,
},
["Zanna Colorata di Ekrazathal"] = {
376801,
},
["Coraggio liquido"] = {
376814,
},
["Applicazione Potenziamento d'Armatura Congelato"] = {
376819,
376845,
376847,
},
["Applicazione Potenziamento d'Armatura Feroce"] = {
376822,
376844,
376848,
},
["Applicazione Potenziamento d'Armatura Rinforzato"] = {
376839,
376843,
376849,
},
["Terreno Diffuso"] = {
376868,
},
["Lontruk da Ricognizione Marrone"] = {
376875,
},
["Gabbia dell'Anima Elementale"] = {
376878,
},
["Lontruk del Commerciante d'Avorio"] = {
376879,
},
["Lontruk da Ricognizione Gialla"] = {
376880,
},
["Lontruk d'Avanguardia Insigne"] = {
376898,
},
["Lontruk da Guerra Marrone"] = {
376910,
},
["Lontruk da Trasporto Lontrannaturale"] = {
376912,
},
["Lontruk da Guerra Gialla"] = {
376913,
},
["Palla di Neve Magica"] = {
393620,
},
["Lancio Elementale dell'Acqua Imbottigliato"] = {
376948,
},
["Attivazione Mappa: Giungla Apicale"] = {
376949,
},
["Draco del Gladiatore Cremisi"] = {
377071,
},
["Rapidità del Calcaorizzonte"] = {
393762,
},
["Decollo dei Draghi"] = {
377178,
421948,
},
["Tregua Ripristinata"] = {
377229,
},
["Struttura per Imbracatura Regale Prototipo"] = {
377280,
},
["Struttura per Imbracatura dell'Esploratore Prototipo"] = {
377281,
},
["Note dell'Armaiolo Nokhud"] = {
377327,
},
["Cucciolo di Graffianeve"] = {
377361,
},
["Tartaruga Mordinsetti"] = {
377392,
},
["Granchio di Zaffiro"] = {
377407,
},
["Mangiaserpi Striato"] = {
377417,
},
["Saltatore Rosato"] = {
377423,
},
["Decorazione di Fiamma"] = {
377449,
394393,
},
["Globo di Gelo Evocato"] = {
377450,
396391,
},
["Icona dell'Incarnazione Sussurrante"] = {
377452,
},
["Dono della Mangiatempeste"] = {
377453,
382092,
},
["Rubino Tremante"] = {
377454,
},
["Trappola Mortale di Brinarossa"] = {
377455,
},
["Via delle Correnti controllate"] = {
377456,
},
["Totem Totale del Maestro"] = {
377457,
},
["Promessa della Custode della Progenie"] = {
377462,
382280,
},
["Fiocaluce Frenetica"] = {
377463,
394954,
},
["Invocazione Disperata"] = {
377464,
377465,
},
["Tempesta Adirata"] = {
377466,
},
["Fede Fortunata Esageratamente Lussuosa"] = {
377638,
},
["Piazzamento Trappola per Anatre"] = {
377679,
},
["Mina Strisciante Riciclata"] = {
377690,
},
["Costruzione Trappola"] = {
377752,
},
["Nutrimento Fruttafronda Selvatica"] = {
377869,
},
["Nutrito di Recente"] = {
1282987,
},
["Statuetta di Kalu'ak"] = {
377804,
377823,
378091,
378092,
},
["Congelamento Lava"] = {
377892,
},
["Puntatore di Gulchak"] = {
377953,
},
["Occhiali con Lenti Separate"] = {
377960,
},
["Gancio Arcano"] = {
378061,
},
["Cioccolatino"] = {
378093,
},
["Incoraggiato alla Vittoria"] = {
378134,
},
["Saltarazzo Rubato"] = {
378171,
},
["Intossicato"] = {
378758,
},
["Aiuto dello Spirito Anziano"] = {
378225,
},
["Tenacia di Basran"] = {
378233,
398064,
},
["Riprova"] = {
378452,
},
["Cioccolato Appiccicoso"] = {
378302,
},
["Ispirazione Selvaggia"] = {
378315,
},
["Tomo Forgiato nel Marciume"] = {
378391,
},
["Dono del Devastamondi"] = {
378461,
},
["Dardo Titanico"] = {
378733,
},
["Guida del Proto-Draco"] = {
378778,
},
["Sogno Lucido"] = {
378935,
},
["Birra Draconica Finemente Invecchiata"] = {
379076,
},
["Spine Fiorenti"] = {
379396,
379422,
},
["Veleno Potente"] = {
379985,
380148,
},
["Summon Massive Lunker (cap)"] = {
380168,
},
["Forgiapietra delle Spalle delle Segrete"] = {
380183,
},
["Forgiapietra del Torso delle Segrete"] = {
380184,
},
["Forgiapietra delle Mani delle Segrete"] = {
380185,
},
["Forgiapietra delle Gambe delle Segrete"] = {
380186,
},
["Forgiapietra della Testa delle Segrete"] = {
380187,
},
["Pergamena dei Saldi"] = {
381258,
384486,
384487,
385197,
},
["Insegna degli Artigiani"] = {
381262,
381547,
},
["Fiala della Rapidità di Mano Aerata"] = {
381264,
381270,
393689,
393692,
},
["Artiglio Arricciato di Squarciamorte"] = {
381274,
},
["Tamburi di Pelle Ferina"] = {
381301,
},
["Acque delle Cascate"] = {
381304,
},
["Imbrigliamento Energia"] = {
381319,
},
["Sali Minerali"] = {
381363,
},
["Spezie Esotiche Assortite"] = {
381364,
},
["Patata Doppiamente Arrosto"] = {
381365,
},
["Formaggio e Quaccherini"] = {
381367,
},
["Merenda di Sgombro"] = {
381368,
},
["Proteina Probabile"] = {
381369,
},
["Guazzetto di Bivalve Agrodolce"] = {
381370,
},
["Colazione dei Campioni Draconici"] = {
381371,
},
["Contorno di Insalata"] = {
381373,
},
["Coltello Incredibilmente Affilato"] = {
381375,
},
["Cono di Neve"] = {
381376,
382729,
},
["Muffin Gelatinoso"] = {
381377,
382761,
},
["Torta Celebrativa"] = {
381378,
382880,
},
["Dolcetto Saporito dei Cuccioli"] = {
381380,
382909,
},
["Acqua Acidula"] = {
381381,
},
["Sputo di Drago Delizioso"] = {
381382,
},
["Tè Spumoso"] = {
381383,
},
["Bistecche di Drospo Cornuto Carbonizzate"] = {
381385,
},
["Uova di Basilisco Strapazzate"] = {
381386,
},
["Kebab di Mammut Superspeziato"] = {
381388,
},
["Cibo Ottimisticamente Sano"] = {
381389,
},
["Disfatta Tempestiva"] = {
381391,
},
["Filetto di Zanne"] = {
381392,
},
["Sorpresa di Mare"] = {
381393,
},
["Tortino di Pesce in Crosta di Sale"] = {
381395,
},
["Bastoncini di Pesce Energetici"] = {
381396,
},
["Piatto di Pesce Aromatico"] = {
381397,
},
["Mistura di Pesce di Mare Sfrigolante"] = {
381398,
},
["Vendetta, Servire Fredda"] = {
381399,
},
["Taglialingua Milleossa"] = {
381400,
},
["Grande Mare Ceruleo"] = {
381402,
},
["Arrosto di Bruffalon Brasato"] = {
381403,
},
["Picnic di Rivalunga"] = {
381404,
},
["Anatra Arrosto Deliziosa"] = {
381407,
},
["Misto di Carni Salate"] = {
381411,
},
["Biscotto della Fortuna Predestinato"] = {
381412,
},
["Stufato Abbondante di Yusa"] = {
381413,
382423,
},
["Riverenza di Gral"] = {
381415,
},
["Venerazione di Gral"] = {
381417,
},
["Devozione di Gral"] = {
381418,
},
["Scorta di Delizie Draconiche"] = {
381420,
},
["Frammento di Lancia Dirompente"] = {
381471,
381484,
},
["Telix Corno Tempestoso"] = {
381529,
},
["Accelerazione dell'Orologio da Tasca"] = {
381609,
},
["Dragon Orb Tracker (DNT)"] = {
381643,
},
["Scaglia di Mammut Mutato"] = {
381705,
},
["Dragon Orb Tracker 2H (DNT)"] = {
381712,
},
["Cappello Moderno"] = {
381716,
},
["Pietra del Protettore Ancestrale"] = {
381734,
},
["Draghetti Legati"] = {
381736,
},
["Spoglie di Neltharus"] = {
381766,
381768,
},
["Imbracatura Regale Prototipo Rifinita"] = {
381848,
},
["Imbracatura dell'Esploratore Prototipo Finita"] = {
381849,
},
["Murocchiali"] = {
381856,
},
["Perdita di Inibizione"] = {
381879,
},
["Fornitore di Biscotti"] = {
381902,
},
["TDY Test Spell (DNT)"] = {
381912,
},
["Inalatore d'Anima Ultraccelerato"] = {
381924,
387246,
},
["Nebulizzatore Disinfestante"] = {
392625,
},
["Baccello di Vita Vibrante"] = {
382108,
},
["Idolo del Decadimento Puro"] = {
388603,
},
["Bengala di Segnollazione"] = {
382119,
},
["Trappola Mortale di Diamante"] = {
382132,
},
["Esca per Creature Elusive"] = {
382134,
442680,
},
["Corno d'Incursione della Patria"] = {
382139,
387777,
},
["Mazzo dell'Inferno di Lunacupa"] = {
382147,
382957,
},
["Richiamo Animaletto Riconoscente"] = {
382159,
},
["Veglia dell'Assistente"] = {
382161,
},
["Arcanocristallizzato"] = {
382307,
},
["Estensori di Maniche Sovraccaricati"] = {
382317,
},
["Polsiere Foderate Inutilmente Complesse"] = {
382318,
},
["Polsiere Complesse"] = {
382319,
},
["Guardapolsi Ardui"] = {
382320,
},
["Vecchio Fumetto"] = {
382321,
},
["Carica di Disintegrazione Primordiale"] = {
382322,
384382,
},
["Granata Oleosa"] = {
382323,
384141,
392612,
392613,
},
["Modifica: Soffio di Neltharion"] = {
382324,
},
["Blocco di Propulsione dei Proiettili"] = {
382325,
385775,
},
["Scansionatore Termico ad Alta Intensità"] = {
382326,
386152,
386153,
386154,
},
["Catasta di Fuochi d'Artificio"] = {
382327,
},
["S.A.L.V.A.T.O.R.E."] = {
382328,
},
["Canna da Pesca di Khaz'gorite"] = {
382329,
},
["Recipiente di Combustione delle Creature"] = {
382330,
386690,
386835,
386837,
},
["A.N.A.T.R.A."] = {
382331,
386279,
},
["Granata Fasica Appiccicosa"] = {
382333,
384534,
384607,
384608,
},
["Modifica: Torrettabot d'Allarme"] = {
382334,
},
["Fuoco d'Artificio dello Stormo Verde"] = {
382335,
383731,
},
["A.I.U.T.O."] = {
382336,
},
["Tavolo da Meccanista Portatile"] = {
382337,
384908,
},
["Tavolo dell'Alchimista Portatile"] = {
382338,
384907,
},
["Borsa per Minerali in Pelle Rigogliosa Senza Fondo"] = {
382339,
},
["Forbici per Tessuto di Khaz'gorite a Molla"] = {
382340,
},
["Elmo dello Scavatore di Khaz'gorite"] = {
382341,
},
["Morse di Khaz'gorite di Lapidario"] = {
382342,
},
["Distorsore Gravitazionale"] = {
382343,
384495,
384515,
384518,
},
["Modifica: Circuito a Terra"] = {
382344,
},
["Fili Collegati a Caso"] = {
382346,
},
["Velocizzatore Sovraccaricato"] = {
382348,
},
["Unità di Prevenzione dei Fallimenti Critici"] = {
382349,
384341,
},
["Interruttore di Sicurezza Calibrato"] = {
382350,
},
["Caricatore di Guizzi Curativi"] = {
382351,
415446,
},
["Bottone I.O.V.I.N.C.O. v10"] = {
382353,
384068,
},
["Cassa Sospettosamente Ticchettante"] = {
382354,
},
["Recipiente di Combustione delle Creature Maneggevole"] = {
382355,
386839,
386841,
386843,
},
["Distorsore Gravitazionale Maneggevole"] = {
382356,
386582,
386585,
386588,
},
["Carica di Disintegrazione Primordiale Maneggevole"] = {
382357,
386521,
},
["Cassa Sospettosamente Silenziosa"] = {
382358,
},
["Modifica: Supercollisorebot"] = {
382359,
},
["Ingranaggio Affilato"] = {
382361,
},
["Ingranaggio che Ticchetta Rapidamente"] = {
382362,
},
["Ingranaggio Meticolosamente Calibrato"] = {
382363,
},
["Ingranaggio Taglia Unica"] = {
382364,
},
["Razzi Assolutamente Sicuri"] = {
382365,
386243,
386245,
386246,
},
["Pila di Aghi Interminabile"] = {
382366,
386252,
386254,
386255,
},
["Generatore di Dragoni Spaziotemporali: Isole dei Draghi"] = {
382367,
},
["Emettitore del Precipizio Centrale"] = {
382368,
},
["Emulatore Ambientale"] = {
382369,
},
["Occhiali Sghignazzanti"] = {
382370,
384585,
},
["Ottiche di Qualità Garantita"] = {
382383,
},
["Lenti del Traguardo"] = {
382384,
},
["Visori della Precisione Letale"] = {
382385,
},
["Occhiali Stabilizzati della Sentinella"] = {
382386,
},
["B.A.N.G. x2"] = {
382387,
},
["Lenti Oculari Leggere"] = {
382388,
},
["Proiettori della Visione Periferica"] = {
382389,
},
["Ottiche Selvagge Oscillanti"] = {
382390,
},
["Binocolo Pronto alla Battaglia"] = {
382391,
},
["Elmo dello Scavatore di Draconium"] = {
382392,
},
["Borsa per Minerali in Pelle Petrosa Senza Fondo"] = {
382393,
},
["Canna da Pesca di Draconium"] = {
382394,
},
["Morse di Draconium di Lapidario"] = {
382395,
},
["Forbici per Tessuto di Draconium a Molla"] = {
382396,
},
["Samoflago Rivestito di Draconium"] = {
382397,
},
["Amplificatore Cerebrale di Draconium"] = {
382398,
},
["Samoflago Rivestito di Khaz'gorite"] = {
382399,
},
["Amplificatore Cerebrale di Khaz'gorite"] = {
382400,
},
["Modifica: Distorsore Planare"] = {
382401,
},
["Caleidoscopio Giroscopico"] = {
382402,
},
["Fuoco d'Artificio dello Stormo Blu"] = {
382403,
383728,
},
["Fuoco d'Artificio dello Stormo Rosso"] = {
382404,
383730,
},
["Scarpe Esplosive Draconiche"] = {
382405,
},
["Silenziatore Neurale V3"] = {
382407,
384129,
},
["Ricalibratore Atomico"] = {
382408,
384911,
},
["Brivido Risvegliato"] = {
382414,
},
["Danza Rinfrescante"] = {
382415,
384615,
},
["Gran Banchetto dei Kalu'ak"] = {
382427,
},
["Vaso di Poltiglia in Eccesso"] = {
382452,
},
["Inferno Infuocato"] = {
382455,
},
["Sgranocchiatore"] = {
471899,
},
["[DNT] Kill Credit Artisan's Flyer 1"] = {
382724,
},
["[DNT] Kill Credit Artisan's Flyer 2"] = {
382725,
},
["[DNT] Kill Credit Artisan's Flyer 3"] = {
382726,
},
["Energia del Frutto del Drago"] = {
392721,
},
["Progenie Brivitela"] = {
382811,
},
["Scatola di Carte di Scaglie di Bronzo"] = {
382913,
},
["Dragonflight Darkmoon Deck Shuffler (DNT)"] = {
382958,
},
["Bivalve con Aculei Sottili"] = {
383026,
},
["Pacco di Potenziamenti di Lunacupa"] = {
383058,
},
["Preparazione Scorta Crescente di Delizie Draconiche"] = {
383063,
},
["Sonnellino con Anatra"] = {
383065,
},
["Conferimento Abilità della Riga"] = {
383077,
},
["Pentolone da Cucina dei Maruuk"] = {
383081,
},
["Esca per Falena di Mare"] = {
383093,
},
["Esca per Corifena delle Isole"] = {
383095,
},
["Amplificatore Arcanico Azzurro"] = {
383166,
},
["Ferro di Cavallo Fortunato"] = {
383169,
},
["Guscio Personale"] = {
383188,
},
["\"Rinfresco\""] = {
383213,
},
["Scialuppa dei Tuskarr"] = {
383268,
},
["Scatola del Mazzo dell'Inferno di Lunacupa"] = {
383325,
},
["Scatola di Carte di Scaglie Ardenti"] = {
383333,
},
["Scatola di Carte di Scaglie Azzurre"] = {
383336,
},
["Scatola di Carte di Scaglie Travolgenti"] = {
383337,
},
["Scatola di Carte di Scaglie Sagge"] = {
383339,
},
["Rimpiccolitore di Trottapantano"] = {
383416,
},
["Arachnophobia Accessibility Test (DNT)"] = {
383463,
},
["Tartufo Selvatico"] = {
392749,
},
["Pacchetto di Carte - Isole dei Draghi"] = {
383512,
},
["Trattato Draconico sull'Erbalismo"] = {
383515,
},
["Trattato Draconico sull'Estrazione"] = {
383516,
},
["Trattato Draconico sulla Forgiatura"] = {
383517,
},
["Trattato Draconico sulla Conciatura"] = {
383519,
},
["Trattato Draconico sulla Sartoria"] = {
383520,
},
["Trattato Draconico sull'Alchimia"] = {
383522,
},
["Trattato Draconico sull'Incantamento"] = {
383523,
},
["Trattato Draconico sull'Oreficeria"] = {
383524,
},
["Runa Cinguettante"] = {
383525,
385330,
396147,
396148,
},
["Runa Ronzante"] = {
383527,
385325,
385326,
385327,
},
["Runa Ululante"] = {
383529,
385575,
385576,
385577,
},
["Scorzatorta Runica"] = {
383530,
},
["Runa Raggelata"] = {
383531,
},
["Sigillo di Scaglie Azzurre"] = {
383533,
},
["Sigillo di Scaglie Sagge"] = {
383534,
},
["Sigillo di Scaglie Ardenti"] = {
383535,
},
["Sigillo di Scaglie di Bronzo"] = {
383536,
},
["Sigillo di Scaglie Travolgenti"] = {
383538,
},
["Compendio dell'Esploratore del Nucleo"] = {
383539,
},
["Codice delle Isole Crepitante"] = {
383540,
},
["Pilastro Illuminante delle Isole"] = {
383541,
},
["Pilastro Cinetico delle Isole"] = {
383542,
},
["Bastone di Scorzatorta del Sovrintendente"] = {
383543,
},
["Bastone di Scorzatorta del Pioniere"] = {
383544,
},
["Bastone dell'Esploratore Logoro"] = {
383545,
},
["Runa Vantus - Segrete delle Incarnazioni"] = {
383546,
384154,
384248,
384306,
},
["Penna Fasciata dello Scriba"] = {
383547,
},
["Penna Risplendente dello Scriba"] = {
383548,
},
["Verga da Mescolatura Solida dell'Alchimista"] = {
383549,
},
["Verga da Mescolatura Geniale dell'Alchimista"] = {
383550,
},
["Mattarello Liscio dello Chef"] = {
383551,
},
["Mattarello Splendido dello Chef"] = {
383552,
},
["Missiva Draconica dell'Aurora"] = {
383554,
},
["Missiva Draconica della Bramosia"] = {
383555,
},
["Missiva Draconica della Folgore"] = {
383556,
},
["Missiva Draconica dell'Armonia"] = {
383560,
},
["Missiva Draconica dell'Impareggiabile"] = {
383561,
},
["Missiva Draconica della Lama Veloce"] = {
383562,
},
["Destino Fiammeggiante"] = {
383563,
},
["Cartapecora Illusoria - Missile di Magma"] = {
383565,
},
["Cartapecora Illusoria - Torrente d'Acqua"] = {
383567,
},
["Cartapecora Illusoria - Brezza Turbinante"] = {
383569,
},
["Cartapecora Illusoria - Scarica Arcana"] = {
383570,
},
["Cartapecora Illusoria - Vento Gelido"] = {
383571,
},
["Cartapecora Illusoria - Scudo Magico"] = {
383572,
},
["Cartapecora Illusoria - Globo d'Ombra"] = {
383573,
},
["Dracobrado della Rupe: Testa Conica"] = {
383574,
},
["Dracobrado della Rupe - Pelo Rosso"] = {
383575,
},
["Dracobrado della Rupe: Corna Frontali Triple"] = {
383576,
},
["Draco delle Alture: Pelo Nero"] = {
383577,
},
["Draco delle Alture: Testa con Aculei"] = {
383578,
},
["Draco delle Alture: Collo con Aculei"] = {
383579,
},
["Proto-Draco Rinnovato: Schema da Predatore"] = {
383580,
},
["Proto-Draco Rinnovato - Corna Bovine"] = {
383581,
},
["Proto-Draco Rinnovato: Cresta con Aculei"] = {
383582,
},
["Velocidraco del Vento: Pelliccia Nera"] = {
383583,
},
["Velocidraco del Vento: Testa con Aculei"] = {
383584,
},
["Velocidraco del Vento - Schema da Scompigliato"] = {
383585,
},
["Proto-Draco Rinnovato: Armatura Argento e Blu"] = {
383586,
},
["Proto-Draco Rinnovato: Armatura Acciaio e Giallo"] = {
383587,
},
["Contratto - Tuskarr di Iskaara"] = {
383588,
},
["Contratto - Accordo di Valdrakken"] = {
383590,
},
["Contratto - Centauri Maruuk"] = {
383591,
},
["Contratto - Consorzio degli Artigiani"] = {
383592,
384317,
384320,
384321,
},
["Contratto - Spedizione delle Scaglie di Drago"] = {
383593,
384468,
384469,
384470,
},
["STRAPPA SCHIENA"] = {
383611,
},
["Supercollisorebot"] = {
384044,
454749,
},
["Cavalletto dell'Artista"] = {
384131,
},
["Bottiglia di Venti a Spirale"] = {
383751,
},
["Trattato Draconico sulla Runografia"] = {
383759,
},
["Fiamma Vitale Scatenata"] = {
383761,
},
["Scatola del Mazzo della Brina di Lunacupa"] = {
383767,
},
["Scatola del Mazzo della Danza di Lunacupa"] = {
383770,
},
["Scatola del Mazzo del Guardiano di Lunacupa"] = {
383772,
},
["Rompicapo di Algeth'ar"] = {
383781,
},
["Inchiostro Fiammeggiante"] = {
383786,
},
["Inchiostro Rigoglioso"] = {
383787,
},
["Inchiostro Sereno"] = {
383788,
},
["Aliante di Scaglie di Vento"] = {
383789,
},
["Inchiostro Cosmico"] = {
383790,
},
["Inchiostro Brunito"] = {
383791,
},
["Fischietto dell'Allenatore di Smeraldo"] = {
383798,
398396,
},
["Guscio di Draghetto di Rubino"] = {
383812,
389843,
},
["Prisma Onirico"] = {
383815,
},
["Bussola di Sfasciasiepi"] = {
383817,
},
["Trattato Draconico sull'Ingegneria"] = {
383844,
},
["Piumadura Furioso"] = {
383920,
},
["Vincolato da Fuoco e Fiamme"] = {
383926,
},
["Torcia di Ferro del Vagabondo"] = {
383929,
},
["Globo di Ghiaccio Scheggiato"] = {
383931,
388931,
433824,
},
["Cuore Pulsante dell'Acqua"] = {
383934,
432692,
},
["Potere Sgretolante"] = {
383941,
},
["Equipaggiamento da Gioco delle Isole dei Draghi"] = {
383950,
386692,
},
["Peperoncino degli Zandalari Crudo"] = {
384009,
},
["Distorsore Planare"] = {
384081,
454748,
},
["Torrettabot d'Allarme"] = {
384098,
454747,
},
["Calibri del Cartografo"] = {
384112,
},
["Sferzatempesta"] = {
384113,
},
["Respiro delle Pianure"] = {
384163,
},
["Punta di Freccia della Cacciatrice Shikaar"] = {
384191,
},
["Pena di Smeraldo"] = {
384270,
},
["Fuoco d'Artificio dello Stormo Nero"] = {
384310,
384313,
},
["Fuoco d'Artificio dello Stormo di Bronzo"] = {
384311,
384314,
},
["Fusibili di Sicurezza del Meccanista"] = {
384338,
},
["Accumulo Statico"] = {
391612,
},
["Contratto - Tuskarr"] = {
384459,
384460,
384461,
},
["Contratto - Valdrakken"] = {
384462,
384463,
384464,
},
["Contratto - Centauri"] = {
384465,
384466,
384467,
},
["Rivestimento Condensatore a Molla"] = {
384489,
384491,
},
["Benedizione del Guardiano"] = {
384532,
},
["Tromba di Taivan"] = {
384539,
},
["Folate Letali"] = {
384580,
},
["Sangue della Guardia del Khan"] = {
384594,
},
["Statua di Drago Adornata"] = {
384614,
},
["Consumo Baccelli"] = {
384636,
},
["Braci Roventi di Kyrakka"] = {
384649,
},
["Scaglia Duratura di Granyth"] = {
384661,
433000,
434064,
},
["Scudo Magico Illusorio"] = {
384710,
},
["Pergamena Magica Illusoria - Missile di Magma"] = {
384711,
},
["Lancio Erbagatta"] = {
384825,
},
["Borsa del Reliquiario Senza Fondo"] = {
384849,
},
["Spolvero"] = {
384855,
},
["Cartapecora Illusoria - Talismano dell'Amore"] = {
384869,
},
["Cuscino Viola Soffice"] = {
384870,
},
["Cuscino del Reliquiario di Pelle"] = {
384871,
},
["Cuscino Triangolare Piccolo"] = {
384872,
},
["Marmosona Grigia"] = {
384874,
},
["Stendardo della Lega degli Esploratori"] = {
384875,
},
["Stendardo del Reliquiario"] = {
384876,
},
["Set: Armature di Stoffa della Spedizione Rinomata"] = {
384877,
},
["Set: Armature di Cuoio della Spedizione Rinomata"] = {
384878,
},
["Set: Armature di Maglia della Spedizione Rinomata"] = {
384879,
},
["Set: Armature a Piastre della Spedizione Rinomata"] = {
384880,
},
["Cambiale"] = {
384890,
},
["Defibrillatore Realistico Convincente"] = {
384895,
384902,
384903,
},
["Destino Rigoglioso"] = {
384948,
},
["Destino Sereno"] = {
384949,
},
["Vorquin Guardiano"] = {
384963,
},
["Addestrato sul Campo"] = {
385071,
},
["Evocazione: Emulatore Ambientale"] = {
385085,
},
["Vorquin Corazzato Maestoso"] = {
385115,
},
["Calcafaglia Vorquin Corazzato"] = {
385131,
},
["Vorquin Corazzato Rapido"] = {
385134,
},
["Ricognitrice Ohuna Insigne"] = {
385260,
},
["Ohuna Alascura"] = {
385262,
},
["Cucciolo di Zenet"] = {
385266,
},
["Slitta Magica"] = {
385297,
},
["Spazio per il Dolce"] = {
385336,
},
["Correttori Vitali di Arciluce"] = {
385404,
},
["Frenesia dello Spezzatore"] = {
385420,
},
["Creazione Mappa del Tesoro: Pianure di Ohn'ahra"] = {
385500,
},
["Soffio di Neltharion"] = {
385520,
},
["Pergamena Magica Illusoria - Vento Gelido"] = {
385584,
},
["Pergamena Magica Illusoria - Scarica Arcana"] = {
385585,
},
["Lancio Bengala di Segnalazione"] = {
385602,
},
["Pergamena Magica Illusoria - Brezza Turbinante"] = {
385615,
},
["Creazione Mappa del Tesoro: Thaldraszus"] = {
385708,
386308,
386311,
},
["Cielartiglio Instabile"] = {
385738,
},
["Creazione Mappa del Tesoro: Sponde del Risveglio"] = {
385763,
386262,
386268,
391957,
},
["Applicazione Caleidoscopio Giroscopico"] = {
385766,
385768,
385770,
},
["Applicazione Blocco di Propulsione dei Proiettili"] = {
385772,
385773,
},
["Evocazione: Emettitore Precipitazioni Centralizzato"] = {
385792,
},
["Arco da Caccia"] = {
385804,
},
["Evocazione: S.A.L.V.A.T.O.R.E."] = {
385809,
385968,
385969,
},
["Pergamena Magica Illusoria - Talismano dell'Amore"] = {
385822,
},
["Pergamena Magica Illusoria - Globo d'ombra"] = {
385823,
},
["Artiglio Squarciatempo"] = {
385884,
},
["Cuore Spezzato di Umbrelskul"] = {
385902,
432699,
},
["Scorta Anatra Fortunata"] = {
385941,
},
["Occhio di Drago Rivelatore"] = {
385996,
},
["Risonanza Inesorabile"] = {
386000,
},
["Risonatore Inesorabile"] = {
432995,
},
["Idolo degli Zoccoli Calpestanti"] = {
386175,
},
["Tritatura d'Incenso"] = {
386212,
},
["Frammenti di Pesce Salato"] = {
386267,
},
["Creazione Mappa del Tesoro: Vastità Azzurra"] = {
386300,
386303,
386307,
},
["Benedizione di Merithra"] = {
394704,
},
["Ninnolo"] = {
386356,
},
["Generazione Dragone Spaziotemporale"] = {
386379,
},
["Pesce Piccante"] = {
386413,
},
["Alghe Assortite"] = {
386414,
},
["Pezzo di Grasso"] = {
386415,
},
["Tè Famoso di Nappa"] = {
386416,
},
["Latte di Orca Bollente"] = {
386417,
},
["Acciughe"] = {
386418,
},
["Osso di Leviatano Piccino"] = {
386419,
},
["Proto-Dragone della Progenie del Gelo"] = {
386452,
},
["Mazzo del Destino"] = {
386497,
},
["Pezzo Meccanico del Direttanatra d'Orchestra"] = {
386508,
},
["Orchestrina del Direttanatra d'Orchestra"] = {
386522,
},
["Frattalizzatore della Materia Predestinata"] = {
386528,
},
["Bastone dell'Esploratore Logoro Attivazione"] = {
386572,
},
["Lubbins"] = {
386575,
},
["Amuleto di Piume Cineree"] = {
386599,
},
["Brina del Risveglio"] = {
386624,
},
["Pergamena Magica Illusoria - Torrente d'Acqua"] = {
386638,
},
["Modifica: Amplificatore di Polarità"] = {
386667,
},
["Granata Oleosa Maneggevole"] = {
386670,
387903,
392614,
392615,
},
["Punte di Acciaio della Penitente"] = {
388400,
},
["Scrutaspiriti Frantumato"] = {
388403,
},
["Morsa della Regina Condannata"] = {
388408,
},
["Iscrizione del Devastamondi"] = {
386848,
},
["Succhiamana"] = {
386886,
},
["Dragonetto Dorsogelo"] = {
386888,
},
["Grogglo"] = {
386889,
},
["Pesceclava"] = {
386890,
},
["Blennioideo di Lakkamuk"] = {
386891,
},
["Svuotamento Scatola"] = {
386906,
},
["Kip"] = {
386985,
},
["Borsa di Venti Furiosi"] = {
387068,
},
["Tonno Pinnabrina Marcio"] = {
387136,
},
["Cronostoffa Intrecciata"] = {
393818,
},
["Coraceronte Gettagrandine"] = {
387231,
},
["Recuperatore di Stoffe Draconiche delle Isole dei Draghi"] = {
387313,
},
["S.I.E.D.I.T.I."] = {
387447,
},
["Esca della Tempesta Versatile"] = {
387459,
},
["Mantello dalle Mille Facce"] = {
387661,
},
["Fregio del Cacciatore della Tempesta"] = {
387671,
},
["Fanatico della Corsa di Bronzo"] = {
387685,
},
["Incantesimo dell'Oscurità di Steria"] = {
387686,
},
["Confluenza Elementale Instabile"] = {
387690,
388242,
},
["Ping sheep and summon dog - player uses whistle [DNT]"] = {
387745,
},
["Spruzzo!"] = {
1215906,
},
["Destroy Item if Item Cast [DND]"] = {
387829,
},
["Paramenti di Telazzurra"] = {
393768,
},
["Set: Vestiti di Valdrakken Cremisi"] = {
388075,
},
["Set: Vestiti di Valdrakken Azzurri"] = {
388076,
},
["Set: Vestiti di Valdrakken Neri"] = {
388077,
},
["Set: Vestiti di Valdrakken Verdi"] = {
388079,
},
["Set: Vestiti di Valdrakken di Bronzo"] = {
388080,
},
["Mordicchio Magico"] = {
388085,
},
["Proto-Draghetto Cremisi"] = {
388086,
},
["Stendardo dei Draghi Rossi"] = {
388088,
},
["Stendardo dei Draghi Neri"] = {
388089,
},
["Stendardo dei Draghi Blu"] = {
388090,
},
["Stendardo dei Draghi di Bronzo"] = {
388091,
},
["Stendardo dei Draghi Verdi"] = {
388092,
},
["[DNT] Start Conversation Page 1"] = {
388124,
},
["[DNT] Start Conversation Page 2"] = {
388130,
},
["[DNT] Start Conversation Page 3"] = {
388136,
},
["[DNT] Start Conversation Page 4"] = {
388138,
},
["[DNT] Start Conversation Page 5"] = {
388139,
},
["[DNT] Start Conversation Page 6"] = {
388140,
},
["[DNT] Start Conversation Page 7"] = {
388141,
},
["Cespuglio d'Occultamento"] = {
388214,
},
["Manichino d'Allenamento dei Tuskarr"] = {
388229,
},
["Set: Armature di Cuoio del Mercante Tuskarr"] = {
388257,
},
["Pentolone di Zuppa da Viaggio dei Tuskarr"] = {
388258,
},
["Follia del Pescatore"] = {
388259,
},
["Testa di Pesce Gommosa"] = {
388261,
},
["Poltrona a Sacco Coperta di Blu"] = {
388262,
},
["Attrezzi per Rilevamenti di Seconda Mano"] = {
388267,
},
["Scarabeo Saltatore Nero"] = {
388268,
},
["Bussola del Trovavie"] = {
388275,
},
["Badile della Spedizione Robusto"] = {
388279,
},
["Accendifiamma"] = {
388319,
},
["Torcia Lanciafiamme"] = {
388465,
},
["Scheggia Putrescente di Ramobocca"] = {
395175,
},
["Tomo del Potere Instabile"] = {
388559,
391290,
432777,
},
["Lancio \"Dolcetto\" dell'Enigma"] = {
388590,
},
["Mescolatura \"Dolcetto\" dell'Enigma"] = {
388591,
},
["Tonno Pinnabrina Congelato"] = {
388640,
},
["Mrgrglhjorn Superiore"] = {
396963,
},
["Pietra Risonante in Miniatura"] = {
388881,
396588,
},
["Kill Credit: Water Vial [DNT]"] = {
388892,
},
["Cleanup: Coneflower [DNT]"] = {
388907,
},
["Cleanup: Shallowlily [DNT]"] = {
388908,
},
["Tempestria"] = {
388913,
},
["Encomio del Colpo Critico"] = {
388930,
},
["Corno Perpetuo di Lava"] = {
388966,
},
["Kill Credit: Stone With Hole [DND]"] = {
389026,
},
["Kill Credit: Strong Sea Kelp [DND]"] = {
389027,
},
["Fortuna del Principiante"] = {
389051,
},
["Collezione di Me"] = {
389072,
},
["Granata dei Goblin Generosa"] = {
389074,
},
["Zombificato"] = {
389075,
},
["Puzzo Insostenibile"] = {
389090,
},
["Talismano Fendivento"] = {
389116,
},
["Tosatura"] = {
389123,
},
["Encomio della Celerità"] = {
389135,
},
["Encomio della Maestria"] = {
389136,
},
["Prigione dei Primalisti"] = {
389140,
},
["Eco della Caverna"] = {
389143,
},
["Encomio della Versatilità"] = {
389151,
},
["Creazione Tenuta Feroce dei Nokhud"] = {
389162,
397802,
397803,
},
["Marziale Nokhud"] = {
389168,
},
["Copricapo dello Sputafuoco"] = {
389171,
},
["Essenza Fiammeggiante"] = {
389175,
},
["Cristalli dei Gorloc"] = {
389199,
},
["Pigmento di Campanula Bianca"] = {
389200,
},
["Chiavi della Meccanomoto"] = {
389290,
},
["Devozione del Colpo Critico"] = {
389292,
},
["Devozione della Celerità"] = {
389293,
},
["Devozione della Maestria"] = {
389294,
},
["Devozione della Versatilità"] = {
389295,
},
["Encomio dell'Elusione"] = {
389297,
389397,
},
["Encomio del Ritorno Vitale"] = {
389298,
389398,
},
["Encomio della Velocità"] = {
389300,
389400,
},
["Devozione dell'Elusione"] = {
389301,
},
["Ricordo di Nulltheria"] = {
389302,
},
["Devozione del Ritorno Vitale"] = {
389303,
},
["Devozione della Velocità"] = {
389304,
},
["Eco dell'Inferno"] = {
389363,
},
["Eco delle Profondità"] = {
389378,
},
["Eco delle Vette"] = {
389384,
},
["Fortunato"] = {
389402,
},
["Elusione Leggiadra"] = {
389403,
},
["Ritorno Vitale Rigenerativo"] = {
389404,
},
["Velocità di Casa"] = {
389405,
},
["Attributi Risvegliati"] = {
389410,
},
["Agilità Accelerata"] = {
389416,
},
["Riserva d'Intelletto"] = {
389417,
},
["Forza Persistente"] = {
389419,
},
["Compagno Ohuna"] = {
389429,
},
["Creazione Scintilla d'Ingegno"] = {
391331,
},
["Sintonizzazione Nucleo Energetico"] = {
389437,
},
["Brezza del Vagapianure"] = {
389479,
},
["Sicurezza del Cavaliere"] = {
389480,
},
["Terriccio del Guardiano"] = {
389484,
},
["Scintilla dei Primordiali"] = {
389498,
},
["Fregio della Spedizione delle Scaglie di Drago"] = {
389500,
389664,
395658,
396830,
},
["Fregio dei Tuskarr di Iskaara"] = {
389502,
389667,
395659,
396832,
},
["Famiglio Bakar"] = {
389503,
},
["Fregio dei Centauri Maruuk"] = {
389504,
389668,
395660,
396835,
},
["Fregio dell'Accordo di Valdrakken"] = {
389506,
389669,
395661,
396834,
},
["Destrezza Draconica"] = {
389508,
},
["Precisione Draconica"] = {
389513,
},
["Ingegno Draconico"] = {
389519,
},
["Percezione Draconica"] = {
389525,
},
["Parsimonia Draconica"] = {
389530,
},
["Encomio Bruciante"] = {
389537,
},
["Encomio Terrigeno"] = {
389540,
},
["Encomio Sofico"] = {
389542,
},
["Encomio Gelido"] = {
389543,
},
["Encomio Aleggiante"] = {
389546,
},
["Devozione Bruciante"] = {
389547,
},
["Devozione Terrigena"] = {
389549,
},
["Devozione Sofica"] = {
389550,
},
["Devozione Gelida"] = {
389551,
},
["Devozione Aleggiante"] = {
389558,
},
["[DNT] Allow Shikaar Enabler"] = {
389712,
},
["[DNT] Flag Quest"] = {
389746,
389747,
389749,
389750,
389751,
389752,
389753,
389754,
389755,
},
["Illusione - Maestria Primordiale"] = {
389768,
390839,
},
["Disincantamento Personaggio"] = {
389769,
},
["Ornamento Illusorio - Fuoco"] = {
390951,
},
["Evento Privato"] = {
389793,
},
["Amalgama Sofico"] = {
389801,
},
["Potere primordiale"] = {
389987,
},
["+4 Competenza in Forgiatura"] = {
390067,
},
["Scettro dello Spettacolo: Fuoco"] = {
390124,
},
["Scettro dello Spettacolo: Gelo"] = {
390235,
},
["Addestramento Aquila"] = {
390240,
},
["A Riposo con l'Aquila"] = {
390282,
},
["Compagno Ventoso"] = {
390363,
},
["Manufatto dei Titani Restaurato"] = {
390420,
},
["Pelliccia Molto Comoda"] = {
390444,
},
["Pila di Pelli Confortevoli"] = {
390453,
},
["Portatore Torrenziale"] = {
390458,
},
["Nettare di Pantis"] = {
390466,
},
["Testa di Gorcino Oleoso"] = {
390467,
},
["Semi Infernali"] = {
390468,
},
["Pietra Rituale del Monarca"] = {
390643,
390764,
},
["Gambo Carnoso"] = {
390703,
},
["Idroseme della Vita"] = {
390704,
},
["Missiva Draconica dell'Ingegno"] = {
390847,
},
["Missiva Draconica della Parsimonia"] = {
390848,
},
["Missiva Draconica della Creazione Multipla"] = {
390849,
},
["Missiva Draconica della Velocità di Creazione"] = {
390850,
},
["Missiva Draconica della Precisione"] = {
390851,
},
["Missiva Draconica della Percezione"] = {
390852,
},
["Missiva Draconica della Destrezza"] = {
390853,
},
["Apertura Borsa"] = {
390875,
},
["Lancio Bouquet"] = {
390907,
427700,
},
["Invocazione Primordiale"] = {
390975,
391075,
391076,
391122,
},
["Arcano Abbastanza Stabilizzato"] = {
391023,
},
["Pietra del Ritorno del Saggio delle Nubi Ohn'ir"] = {
391042,
},
["Ultrapalooza dei Tuskarr"] = {
391048,
},
["Gruppo di Uova d'Ossidiana"] = {
391148,
},
["Artiglio della Breccia Temporale"] = {
391293,
},
["Livello Chiave del Potere Impostato: 36"] = {
391388,
},
["Livello Chiave del Potere Impostato: 37"] = {
391390,
},
["Livello Chiave del Potere Impostato: 38"] = {
391391,
},
["Livello Chiave del Potere Impostato: 39"] = {
391392,
},
["Livello Chiave del Potere Impostato: 40"] = {
391393,
},
["Loreweaver's Shield TBD"] = {
391420,
},
["Fauci Spalancate di Algeti"] = {
391525,
},
["Costolette alla Brace"] = {
391589,
},
["Scura Carbonizzata"] = {
391590,
},
["Tè al Limone di Fogliargenta"] = {
391594,
},
["Tè alla Cannellacenere"] = {
391596,
},
["Torta di Bacche di Aruunem"] = {
391603,
},
["Creazione Infusione Primordiale Concentrata"] = {
391609,
},
["Spiedino di Boccioli di Petrartiglio"] = {
391615,
},
["Insalata di Sogni Druidica"] = {
391618,
},
["Punch di Frutto del Drago"] = {
391619,
},
["Aragosta di Azsuna"] = {
391620,
},
["Nube di Veleno Antico"] = {
391621,
},
["Arcavino d'Annata Rara"] = {
391624,
},
["Pescegatto Caramellizzato del Capitano"] = {
391626,
},
["Cocktail di Gamberi Mantide"] = {
391628,
},
["Latte di Capra di Venrik"] = {
391635,
},
["Essenza dell'Ombra di Solethus"] = {
391637,
},
["Spaghetti di Riso alla Nebbia Marina"] = {
391641,
},
["Piadine Fritte dell'Imperatore"] = {
391643,
},
["Peperoni Ripieni di Formaggio"] = {
391645,
},
["Torta di Pomo d'Oro Piccante"] = {
391653,
},
["Panacea di Pannacotta alle Bacche"] = {
391657,
},
["Espresso Preferito di Moira"] = {
391664,
},
["Bussola Incantata"] = {
391679,
},
["Creazione Infusione Primordiale"] = {
391682,
},
["Tagliere di Formaggi Raffinati Taladoriano"] = {
391693,
},
["Petali di Ritherem"] = {
391747,
},
["Barbigli di Cardartiglio"] = {
391748,
},
["Dono del Boschetto"] = {
391749,
},
["Foglie di Terata"] = {
391750,
},
["Bulbi di Campanule dei Fiumi"] = {
391751,
},
["Petali di Dentacuto"] = {
391752,
},
["Bacche Invernali"] = {
391753,
},
["Fungo del Morbo"] = {
391754,
},
["Globo della Faglia"] = {
391756,
},
["Fibre di Asclepiade"] = {
391758,
},
["Bacche di Cipresso"] = {
391759,
},
["Estratto di Orchidea Tiziano"] = {
391763,
},
["Estratto di Orchidea Tiziano Magenta"] = {
391764,
},
["Fibre Floreali di Viticci"] = {
391766,
},
["Seme di Gratona"] = {
391767,
},
["Radice di Thaldraszus"] = {
391768,
},
["Comò dei Mantelli Infiniti"] = {
391776,
},
["Scettro dello Spettacolo: Aria"] = {
393356,
},
["Scettro dello Spettacolo: Terra"] = {
393370,
},
["Scettro dello Spettacolo: Ordine"] = {
393375,
},
["Ornamento Illusorio - Gelo"] = {
391809,
},
["Ornamento Illusorio - Aria"] = {
391810,
},
["Ornamento Illusorio - Terra"] = {
391811,
},
["Ornamento Illusorio - Ordine"] = {
391812,
},
["Illusione - Aria Primordiale"] = {
391813,
392448,
},
["Illusione - Terra Primordiale"] = {
391814,
392469,
},
["Illusione - Fuoco Primordiale"] = {
391815,
392473,
},
["Illusione - Gelo Primordiale"] = {
391816,
392475,
},
["Velocidraco del Vento: Armatura Argento e Blu"] = {
391832,
},
["Draco delle Alture: Armatura Argento e Blu"] = {
391834,
},
["Dracobrado della Rupe: Armatura Argento e Blu"] = {
391836,
},
["Draco delle Alture: Armatura Acciaio e Giallo"] = {
391845,
},
["Dracobrado della Rupe: Armatura Acciaio e Giallo"] = {
391846,
},
["Velocidraco del Vento: Armatura Acciaio e Arancione"] = {
391848,
},
["Fiore Fatato Magicamente Incantato"] = {
391949,
},
["Lancio Trappola d'Acqua"] = {
392244,
},
["Pendente Prestigioso della Protezione di Sbrillpip"] = {
391968,
},
["Corno Ammaccato di Gruffy"] = {
392008,
},
["Cella Arcana Instabile"] = {
392090,
},
["Cosciotto Molto Speziato"] = {
392123,
},
["Talismano di Sargha"] = {
392210,
},
["Piuma dei Dimenticati"] = {
392208,
},
["[DNT] Duckling"] = {
392219,
},
["Trofeo del Cacciatore Esperto"] = {
392237,
},
["Alla Ricerca di Colossali"] = {
392270,
},
["Trascinamento Slittino"] = {
392311,
},
["Cazzotto Cataclismico"] = {
392359,
},
["Consumo Bevanda Ohn alla Goccia"] = {
392343,
},
["Maschera di Fango Vivente"] = {
392351,
},
["Dama Piumadegna"] = {
392380,
},
["Capsula di Mana Sigillata dal Vento"] = {
392409,
},
["Telecomando della Barca Galleggiante con Ruote"] = {
392427,
},
["Set: Maglia del Cavalcadraghi Glorioso"] = {
392450,
},
["Set: Vessillo del Signore Runico Corrotto"] = {
392499,
},
["Set: Tenuta da Battaglia del Protettore di Val'sharah"] = {
392500,
},
["Set: Cuoio del Predatore Silvano"] = {
392502,
},
["Set: Maglia Inanellata dell'Invocatore delle Maree"] = {
392522,
},
["Set: Divisa Vincolata dal Vuoto"] = {
392526,
},
["Set: Tenuta Feroce Vincolata dal Vuoto"] = {
392551,
},
["Set: Abiti del Sorvegliante Solenne"] = {
392601,
},
["Compendio dell'Amore"] = {
392603,
},
["Nettare Luminoso"] = {
392647,
},
["Maschera Trofeo dei Djaradin"] = {
392690,
},
["Seme delle Anime Rinnovate"] = {
392700,
},
["Set: Maglia della Tenuta Feroce dei Dracthyr d'Ossidiana"] = {
392707,
},
["Set: Paramenti di Stoffa di Sabellian"] = {
392747,
},
["Frantumazione Elementale: Aria"] = {
392761,
},
["Frantumazione Elementale: Terra"] = {
392812,
},
["Frantumazione Elementale: Fuoco"] = {
392819,
},
["Frantumazione Elementale: Gelo"] = {
392820,
},
["Frantumazione Elementale: Ordine"] = {
392821,
},
["Gang del Super Shellkhan"] = {
392825,
},
["Set: Catene Vincolate dal Vuoto"] = {
392850,
},
["Set: Tenuta da Guerra Vincolata dal Vuoto"] = {
392868,
},
["Trattato Draconico sulla Scuoiatura"] = {
392944,
},
["[DNT] Spawn Enkine"] = {
392974,
},
["Esca Piccante"] = {
392978,
},
["Provviste Arcanostabilizzate"] = {
392998,
},
["Set: Cuoio dell'Esploratore Kvaldir"] = {
393028,
},
["Set: Tenuta da Guerra del Berserker Helarjar"] = {
393032,
},
["Potenziamento Equipaggiamento PvP"] = {
393073,
},
["Proto-Draghetto d'Ossidiana"] = {
393330,
},
["Tempo del Sogno di Smeraldo"] = {
393455,
},
["Impostazione Mappa Chiave del Potere: Bastioni di Roccianera Superiori"] = {
393481,
},
["Impostazione Mappa Chiave del Potere: Verdeterno"] = {
393482,
},
["Impostazione Mappa Chiave del Potere: Necropoli dei Torvaluna"] = {
393483,
},
["Impostazione Mappa Chiave del Potere: Auchindoun"] = {
393484,
},
["Impostazione Mappa Chiave del Potere: Miniere dei Magliorosso"] = {
393485,
},
["Impostazione Mappa Chiave del Potere: Vetta dei Cieli"] = {
393486,
},
["Impostazione Mappa Chiave del Potere: Tempio della Serpe di Giada"] = {
393487,
},
["Impostazione Mappa Chiave del Potere: Birrificio Triplo Malto"] = {
393488,
},
["Impostazione Mappa Chiave del Potere: Porta del Sole Calante"] = {
393489,
},
["Impostazione Mappa Chiave del Potere: Monastero degli Shandaren"] = {
393490,
},
["Impostazione Mappa Chiave del Potere: Assedio al Tempio di Niuzao"] = {
393491,
},
["Impostazione Mappa Chiave del Potere: Palazzo Mogu'shan"] = {
393492,
},
["Impostazione Mappa Chiave del Potere: Scholomance"] = {
393493,
},
["Impostazione Mappa Chiave del Potere: Sale Scarlatte"] = {
393494,
},
["Impostazione Mappa Chiave del Potere: Monastero Scarlatto"] = {
393495,
},
["Impostazione Mappa Chiave del Potere: Accademia di Algeth'ar"] = {
393496,
},
["Impostazione Mappa Chiave del Potere: Sale dell'Infusione"] = {
393497,
},
["Impostazione Mappa Chiave del Potere: Conca dei Felcepelle"] = {
393498,
},
["Impostazione Mappa Chiave del Potere: Cripta Azzurra"] = {
393499,
},
["Impostazione Mappa Chiave del Potere: Offensiva dei Nokhud"] = {
393500,
},
["Impostazione Mappa Chiave del Potere: Neltharus"] = {
393501,
},
["Impostazione Mappa Chiave del Potere: Pozze della Vita di Rubino"] = {
393502,
},
["Impostazione Mappa Chiave del Potere: Uldaman: Eredità di Tyr"] = {
393503,
},
["Colata Ardente"] = {
409091,
},
["Ispirazione Primordiale"] = {
393549,
},
["Martello del Maestro"] = {
393583,
455533,
1224093,
},
["Cavaliere della Morte del Sangue, Set di Classe, 2 Pezzi"] = {
393621,
},
["Cavaliere della Morte del Sangue, Set di Classe, 4 Pezzi"] = {
393622,
},
["Cavaliere della Morte del Gelo, Set di Classe, 2 Pezzi"] = {
393623,
},
["Cavaliere della Morte del Gelo, Set di Classe, 4 Pezzi"] = {
393624,
},
["Cavaliere della Morte dell'Empietà, Set di Classe, 2 Pezzi"] = {
393626,
},
["Cavaliere della Morte dell'Empietà, Set di Classe, 4 Pezzi"] = {
393627,
},
["Cacciatore di Demoni della Rovina, Set di Classe, 2 Pezzi"] = {
393628,
},
["Cacciatore di Demoni della Rovina, Set di Classe, 4 Pezzi"] = {
393629,
},
["Cacciatore di Demoni della Vendetta, Set di Classe, 2 Pezzi"] = {
393630,
},
["Cacciatore di Demoni della Vendetta, Set di Classe, 4 Pezzi"] = {
393631,
},
["Druido dell'Equilibrio, Set di Classe, 2 Pezzi"] = {
393632,
},
["Druido dell'Equilibrio, Set di Classe, 4 Pezzi"] = {
393633,
},
["Druido Aggressore Ferino, Set di Classe, 2 Pezzi"] = {
393635,
},
["Druido Aggressore Ferino, Set di Classe, 4 Pezzi"] = {
393636,
},
["Druido Guardiano Ferino, Set di Classe, 2 Pezzi"] = {
393637,
},
["Druido Guardiano Ferino, Set di Classe, 4 Pezzi"] = {
393638,
},
["Druido della Rigenerazione, Set di Classe, 2 Pezzi"] = {
393639,
},
["Druido della Rigenerazione, Set di Classe, 4 Pezzi"] = {
393641,
},
["Evocatore della Devastazione, Set di Classe, 2 Pezzi"] = {
393642,
},
["Evocatore della Devastazione, Set di Classe, 4 Pezzi"] = {
393643,
},
["Evocatore della Conservazione, Set di Classe, 2 Pezzi"] = {
393644,
},
["Evocatore della Conservazione, Set di Classe, 4 Pezzi"] = {
393645,
},
["Cacciatore dell'Affinità Animale, Set di Classe, 2 Pezzi"] = {
393646,
},
["Cacciatore dell'Affinità Animale, Set di Classe, 4 Pezzi"] = {
393647,
},
["Cacciatore della Precisione di Tiro, Set di Classe, 2 Pezzi"] = {
393648,
},
["Cacciatore della Precisione di Tiro, Set di Classe, 4 Pezzi"] = {
393649,
},
["Cacciatore della Sopravvivenza, Set di Classe, 2 Pezzi"] = {
393650,
},
["Cacciatore della Sopravvivenza, Set di Classe, 4 Pezzi"] = {
393652,
},
["Mago Arcano, Set di Classe, 2 Pezzi"] = {
393653,
},
["Mago Arcano, Set di Classe, 4 Pezzi"] = {
393654,
},
["Mago del Fuoco, Set di Classe, 2 Pezzi"] = {
393655,
},
["Mago del Fuoco, Set di Classe, 4 Pezzi"] = {
393656,
},
["Mago del Gelo, Set di Classe, 2 Pezzi"] = {
393657,
},
["Mago del Gelo, Set di Classe, 4 Pezzi"] = {
393658,
},
["Monaco Mastro Birraio, Set di Classe, 2 Pezzi"] = {
393659,
},
["Monaco Mastro Birraio, Set di Classe, 4 Pezzi"] = {
393660,
},
["Monaco del Misticismo, Set di Classe, 2 Pezzi"] = {
393661,
},
["Monaco del Misticismo, Set di Classe, 4 Pezzi"] = {
393663,
},
["Monaco dell'Impeto, Set di Classe, 2 Pezzi"] = {
393666,
},
["Monaco dell'Impeto, Set di Classe, 4 Pezzi"] = {
393668,
},
["Paladino Sacro, Set di Classe, 2 Pezzi"] = {
393670,
},
["Paladino Sacro, Set di Classe, 4 Pezzi"] = {
393672,
},
["Paladino della Protezione, Set di Classe, 2 Pezzi"] = {
393673,
},
["Paladino della Protezione, Set di Classe, 4 Pezzi"] = {
393674,
},
["Paladino del Castigo, Set di Classe, 2 Pezzi"] = {
393675,
},
["Paladino del Castigo, Set di Classe, 4 Pezzi"] = {
393677,
},
["Sacerdote della Disciplina, Set di Classe, 2 Pezzi"] = {
393679,
},
["Sacerdote della Disciplina, Set di Classe, 4 Pezzi"] = {
393681,
},
["Sacerdote Sacro, Set di Classe, 2 Pezzi"] = {
393682,
},
["Sacerdote Sacro, Set di Classe, 4 Pezzi"] = {
393683,
},
["Sacerdote dell'Ombra, Set di Classe, 2 Pezzi"] = {
393684,
},
["Sacerdote dell'Ombra, Set di Classe, 4 Pezzi"] = {
393685,
},
["Sciamano Elementale, Set di Classe, 2 Pezzi"] = {
393688,
},
["Sciamano Elementale, Set di Classe, 4 Pezzi"] = {
393690,
},
["Sciamano del Potenziamento, Set di Classe, 2 Pezzi"] = {
393691,
},
["Sciamano del Potenziamento, Set di Classe, 4 Pezzi"] = {
393693,
},
["Sciamano della Rigenerazione, Set di Classe, 2 Pezzi"] = {
393695,
},
["Sciamano della Rigenerazione, Set di Classe, 4 Pezzi"] = {
393697,
},
["Stregone dell'Afflizione, Set di Classe, 2 Pezzi"] = {
393698,
},
["Stregone dell'Afflizione, Set di Classe, 4 Pezzi"] = {
393699,
},
["Stregone della Demonologia, Set di Classe, 2 Pezzi"] = {
393701,
},
["Stregone della Demonologia, Set di Classe, 4 Pezzi"] = {
393702,
},
["Stregone della Distruzione, Set di Classe, 2 Pezzi"] = {
393703,
},
["Stregone della Distruzione, Set di Classe, 4 Pezzi"] = {
393704,
},
["Guerriero Armi, Set di Classe, 2 Pezzi"] = {
393705,
},
["Guerriero della Furia, Set di Classe, 2 Pezzi"] = {
393708,
},
["Guerriero della Furia, Set di Classe, 4 Pezzi"] = {
393709,
},
["Guerriero della Protezione, Set di Classe, 2 Pezzi"] = {
393710,
},
["Guerriero della Protezione, Set di Classe, 4 Pezzi"] = {
393711,
},
["Ladro dell'Assassinio, Set di Classe, 2 Pezzi"] = {
393724,
},
["Ladro dell'Assassinio, Set di Classe, 4 Pezzi"] = {
393725,
},
["Ladro Fuorilegge, Set di Classe, 2 Pezzi"] = {
393727,
},
["Ladro Fuorilegge, Set di Classe, 4 Pezzi"] = {
393728,
},
["Ladro della Scaltrezza, Set di Classe, 2 Pezzi"] = {
393729,
},
["Ladro della Scaltrezza, Set di Classe, 4 Pezzi"] = {
393730,
},
["Straziapiume dei Qalashi"] = {
393839,
},
["Globo della Scaglia d'Ossidiana"] = {
393866,
},
["Elmo della Veglia"] = {
393900,
},
["Sabbie Sfuggenti"] = {
393977,
},
["Sabbie d'Argentovivo"] = {
393979,
},
["Sabbie Trascinanti"] = {
393985,
},
["Sabbie Chiuse dal Tempo"] = {
393989,
},
["Sabbie Sfinite"] = {
393994,
},
["Paracadute di Carne"] = {
394041,
},
["[DNT] Kill Credit - Cirrus Flower"] = {
394064,
},
["Piantumazione Seme delle Isole dei Draghi"] = {
394170,
},
["Sanguinaccio di Bivigosa"] = {
394174,
},
["Boccale di Birra dell'Asilo"] = {
394197,
},
["Piantumazione Seme Decaduto delle Isole dei Draghi"] = {
394188,
},
["Piantumazione Seme Propagante delle Isole dei Draghi"] = {
394208,
},
["Vorquin Cremisi"] = {
394216,
},
["Vorquin di Zaffiro"] = {
394218,
},
["Vorquin Bronzeo"] = {
394219,
},
["Vorquin d'Ossidiana"] = {
394220,
},
["Piantumazione Seme Agitato delle Isole dei Draghi"] = {
394273,
},
["Creazione Terra Stimolante"] = {
394276,
},
["Creazione Fuoco Stimolante"] = {
394277,
},
["Creazione Aria Stimolante"] = {
394278,
},
["Creazione Ordine Stimolante"] = {
394280,
},
["Creazione Gelo Stimolante"] = {
394284,
},
["Creazione Decadimento Stimolante"] = {
394285,
},
["Creazione Ira Stimolante"] = {
394286,
},
["Servizio da Tè d'Ossa di Balena"] = {
394317,
},
["Servizio da Tè dei Draghi"] = {
394318,
},
["Esplosivi per la Spedizione"] = {
394322,
},
["Fiammata della Custode della Progenie"] = {
394452,
},
["Barriera della Custode della Progenie"] = {
394455,
},
["Codice Elementale della Potenza Suprema"] = {
394505,
},
["Ricordo di Tyr"] = {
394713,
},
["Encomio di Tutaqan"] = {
394718,
},
["Tigre dai Denti a Sciabola Malvagia"] = {
394737,
394738,
},
["Come Addestrare un Dragoide"] = {
394788,
},
["Mining Tool Equipped (DNT)"] = {
394872,
},
["Mining Gear Equipped (DNT)"] = {
394914,
},
["Luce della Creazione"] = {
394927,
},
["Nemesi del Paradiso"] = {
394928,
},
["QA Combat Test Trinket 2 (On Use Effect)"] = {
394995,
},
["Spada dell'Avanguardia"] = {
395014,
},
["Herbalism Tool Equipped (DNT)"] = {
395185,
},
["Competenza Professione: 100"] = {
395235,
450951,
1260024,
},
["Globo Tonante"] = {
436789,
436794,
},
["Skinning Tool Equipped (DNT)"] = {
395335,
},
["Fishing Tool Equipped (DNT)"] = {
395369,
},
["Aggiunta Modificatore Chiave del Potere: Tuono"] = {
395388,
},
["Blacksmithing Tool Equipped (DNT)"] = {
395392,
},
["Leatherworking Tool Equipped (DNT)"] = {
395393,
},
["Alchemy Tool Equipped (DNT)"] = {
395394,
},
["Cooking Tool Equipped (DNT)"] = {
395395,
},
["Tailoring Tool Equipped (DNT)"] = {
395396,
},
["Engineering Tool Equipped (DNT)"] = {
395397,
},
["Enchanting Tool Equipped (DNT)"] = {
395398,
},
["Jewelcrafting Tool Equipped (DNT)"] = {
395399,
},
["Inscription Tool Equipped (DNT)"] = {
395400,
},
["Grand Theft Mammut"] = {
395425,
},
["Inscription Gear Equipped (DNT)"] = {
395467,
},
["Jewelcrafting Gear Equipped (DNT)"] = {
395468,
},
["Enchanting Gear Equipped (DNT)"] = {
395469,
},
["Engineering Gear Equipped (DNT)"] = {
395470,
},
["Tailoring Gear Equipped (DNT)"] = {
395471,
},
["Cooking Gear Equipped (DNT)"] = {
395472,
},
["Alchemy Gear Equipped (DNT)"] = {
395473,
},
["Leatherworking Gear Equipped (DNT)"] = {
395474,
},
["Blacksmithing Gear Equipped (DNT)"] = {
395475,
},
["Fishing Gear Equipped (DNT)"] = {
395476,
},
["Skinning Gear Equipped (DNT)"] = {
395477,
},
["Herbalism Gear Equipped (DNT)"] = {
395478,
},
["Set: Piastre del Pretendente Cosmico"] = {
395515,
},
["Set: Maglia del Pretendente Cosmico"] = {
395520,
},
["Set: Cuoio del Pretendente Cosmico"] = {
395522,
},
["Set: Stoffa del Pretendente Cosmico"] = {
395523,
},
["Set: Armatura da Guerriero del Gladiatore Cosmico"] = {
395524,
},
["Set: Armatura da Stregone del Gladiatore Cosmico"] = {
395525,
},
["Set: Armatura da Sciamano del Gladiatore Cosmico"] = {
395526,
},
["Set: Armatura da Ladro del Gladiatore Cosmico"] = {
395527,
},
["Set: Armatura da Sacerdote del Gladiatore Cosmico"] = {
395528,
},
["Set: Armatura da Paladino del Gladiatore Cosmico"] = {
395529,
},
["Set: Armatura da Monaco del Gladiatore Cosmico"] = {
395530,
},
["Set: Armatura da Mago del Gladiatore Cosmico"] = {
395533,
},
["Set: Armatura da Cacciatore del Gladiatore Cosmico"] = {
395534,
},
["Set: Armatura da Druido del Gladiatore Cosmico"] = {
395536,
},
["Set: Armatura da Cacciatore di Demoni del Gladiatore Cosmico"] = {
395537,
},
["Set: Armatura da Cavaliere della Morte del Gladiatore Cosmico"] = {
395538,
},
["Set: Piastre del Pretendente Liberato"] = {
395539,
},
["Set: Maglia del Pretendente Liberato"] = {
395575,
},
["Set: Cuoio del Pretendente Liberato"] = {
395576,
},
["Set: Stoffa del Pretendente Liberato"] = {
395577,
},
["Set: Piastre del Gladiatore Liberato"] = {
395579,
},
["Set: Maglia del Gladiatore Liberato"] = {
395580,
},
["Set: Cuoio del Gladiatore Liberato"] = {
395581,
},
["Set: Stoffa del Gladiatore Liberato"] = {
395583,
},
["Set: Piastre del Pretendente Peccatore"] = {
395585,
},
["Set: Maglia del Pretendente Peccatore"] = {
395587,
},
["Set: Cuoio del Pretendente Peccatore"] = {
395588,
},
["Set: Stoffa del Pretendente Peccatore"] = {
395589,
},
["Set: Piastre del Gladiatore Peccatore"] = {
395590,
},
["Set: Maglia del Gladiatore Peccatore"] = {
395591,
},
["Set: Cuoio del Gladiatore Peccatore"] = {
395592,
},
["Set: Stoffa del Gladiatore Peccatore"] = {
395593,
},
["Arsenale: Armi del Gladiatore Cosmico"] = {
395595,
},
["Tempo Predisposto"] = {
395601,
},
["Arsenale: Armi del Pretendente Cosmico"] = {
395614,
},
["Arsenale: Armi del Gladiatore Liberato"] = {
395615,
},
["Arsenale: Armi del Pretendente Liberato"] = {
395616,
},
["Arsenale: Armi del Pretendente Peccatore"] = {
395617,
},
["Arsenale: Armi di Revendreth del Gladiatore Peccatore"] = {
395618,
},
["Arsenale: Armi di Maldraxxus del Gladiatore Peccatore"] = {
395619,
},
["Arsenale: Armi del Bastione del Gladiatore Peccatore"] = {
395620,
},
["Arsenale: Armi di Selvarden del Gladiatore Peccatore"] = {
395621,
},
["Shatter Illustrious Insight (DNT)"] = {
395662,
},
["Combine Lesser Illustrious Insight (DNT)"] = {
395663,
},
["Arcanocristalli Assortiti"] = {
395705,
},
["Cannone ad Arco"] = {
395724,
},
["Anim Replacement Set"] = {
395731,
395733,
395748,
},
["Black Dragon's Challenge Dummy"] = {
395752,
},
["Ingranaggio ad Arco"] = {
395770,
},
["Prospezione Nucleo Runico"] = {
395772,
},
["Pietra del Ritorno di Thrall"] = {
395792,
},
["Bandiera della Vittoria della Demolizione"] = {
396058,
},
["Razioni Autoriscaldanti"] = {
396133,
},
["Arma Affilata Primordiale"] = {
396155,
396156,
396157,
},
["Per Finta con Grinta"] = {
396172,
},
["Sabbie della Perfezione Temporale"] = {
396176,
},
["Tempesta Inseguitrice"] = {
396219,
},
["Aquilone di Yennu"] = {
396236,
},
["Fabbrica Portatile"] = {
1216352,
},
["Migliore di Te"] = {
396358,
},
["Salmone Scivoloso"] = {
396381,
},
["Pozione della Velocità Smodata"] = {
396457,
},
["Brandelli di Benda Primordiale"] = {
396481,
},
["Esperienza Deossigenata"] = {
396509,
},
["Borsellino Smarrito"] = {
396543,
},
["Stendardo di Guerra dell'Ira"] = {
396555,
},
["Teletrasporto: Costa Ingioiellata"] = {
396591,
},
["Echi della Tempesta"] = {
396597,
},
["Tilapia Flaccida"] = {
396621,
},
["Ricerca nella Borsa di Oggetti Utili"] = {
396627,
},
["Capsula d'Alacrità Offensiva"] = {
396700,
},
["Offerta Barile"] = {
396703,
},
["Rimozione Modifica"] = {
396767,
},
["Tonico del Rinnovamento Potente"] = {
396776,
},
["Unità a Trasposizione Plenaria"] = {
396781,
},
["Sorgente Congelata"] = {
432775,
},
["Armamenti Distruttivi della Scaglia"] = {
396896,
},
["Spigola Rimbalzante"] = {
397012,
},
["Allineamento Materia"] = {
397035,
},
["Strappo Corporeo"] = {
397040,
},
["Set: Ornamenti Rosei del Viandante"] = {
397368,
},
["Set: Fili Rosei del Vagabondo"] = {
397371,
},
["Gemma d'Ombra del Curavuoto"] = {
397399,
},
["Alluce di Fauci d'Ossa"] = {
397400,
},
["Battionde Straordinario"] = {
397406,
},
["Set: Ornamenti Arancioni del Viandante"] = {
397413,
},
["Set: Fili Arancioni del Vagabondo"] = {
397414,
},
["Transoculare Celestiale"] = {
397719,
},
["Manipolatore Caricato dalla Tempesta"] = {
397767,
},
["Galleggianti Eccessivi"] = {
397827,
},
["Essenza di Forgiacciaio Notevole"] = {
397853,
},
["Essenza di Forgiacciaio Rimarchevole"] = {
397855,
},
["Essenza di Veracciaio Notevole"] = {
397856,
},
["Essenza di Veracciaio Rimarchevole"] = {
397857,
},
["Ingranaggio Oliosaldo Notevole"] = {
397858,
},
["Ingranaggio Oliosaldo Rimarchevole"] = {
397859,
},
["Grilletto di Puroferro Notevole"] = {
397860,
},
["Grilletto di Puroferro Rimarchevole"] = {
397861,
},
["Essenza Bruciata Notevole"] = {
397862,
},
["Essenza Bruciata Rimarchevole"] = {
397863,
},
["Essenza di Malastoffa Notevole"] = {
397864,
},
["Essenza di Malastoffa Rimarchevole"] = {
397865,
},
["Cristallo dell'Arma Notevole"] = {
397866,
},
["Cristallo dell'Arma Rimarchevole"] = {
397867,
},
["Mote Conversation [DNT]"] = {
397877,
},
["Tecnovisori"] = {
398013,
417726,
},
["Forma di Mezzorso Mantogelido"] = {
398168,
},
["Piazzamento Tenda degli Gnoll"] = {
398159,
},
["Spiffero"] = {
398170,
},
["Summon Convo NPC [DNT]"] = {
398405,
},
["Difensore dei Mantogelido"] = {
398250,
},
["Totem dei Mantogelido"] = {
398292,
398322,
},
["Piazzamento Tenda del Mercato"] = {
398329,
},
["Piazzamento Tenda della Spedizione delle Scaglie di Drago"] = {
398334,
},
["Lancio Monete d'Oro"] = {
398341,
},
["Urto del Totem Curativo"] = {
398393,
},
["Ipercorretto"] = {
398404,
},
["+10 Scuoiatura Classica"] = {
398413,
},
["+10 Scuoiatura di Cataclysm"] = {
398414,
},
["+10 Scuoiatura di Draenor"] = {
398416,
},
["+5 Estrazione Classica"] = {
398424,
},
["+4 Estrazione di Pandaria"] = {
398426,
},
["+10 Raccolta di Nordania"] = {
398432,
},
["+10 Raccolta di Draenor"] = {
398434,
},
["+5 Erbalismo Classico"] = {
398436,
},
["Sorbetto all'Acquavite"] = {
398438,
},
["Lancio Giocattolo 01 T1"] = {
398485,
},
["Lancio Giocattolo 01 T2"] = {
398489,
},
["Lancio Giocattolo 01 T3"] = {
398490,
},
["Lancio Giocattolo 02 T1"] = {
398491,
},
["Lancio Giocattolo 02 T2"] = {
398492,
},
["Lancio Giocattolo 02 T3"] = {
398493,
},
["Rusziona è Vicina"] = {
398502,
},
["Dispositivo dell'Apocalisse Difettoso"] = {
398572,
},
["Lancio Dispositivo dell'Apocalisse"] = {
398573,
},
["Trasporto Dispositivo dell'Apocalisse"] = {
398576,
},
["Ecolocalizzatore"] = {
398593,
},
["Nuovo Giocattolo"] = {
398642,
},
["\"Pesca\""] = {
398703,
},
["Dispositivo ad Arco"] = {
398714,
},
["+15 Pesca delle Isole dei Draghi"] = {
398763,
},
["Cibo..."] = {
398851,
},
["Zalethgos è Vicino"] = {
398866,
},
["Flux"] = {
398871,
},
["Tremblor"] = {
398873,
},
["Dadi di Lunacupa"] = {
398932,
},
["Fluido di Corruzione Aberrante"] = {
398948,
},
["Fluido di Raffreddamento Aberrante"] = {
398949,
},
["Fluido di Fusione Aberrante"] = {
398950,
},
["Fluido di Mescolatura Aberrante"] = {
398951,
},
["Fluido di Ventilazione Aberrante"] = {
398952,
},
["Zhusadormu è Vicino"] = {
398967,
},
["Posidriss è Vicino"] = {
398993,
},
["Belastrasza è Vicina"] = {
398995,
},
["Bussola Perduta"] = {
399041,
},
["Gioco per Mascotte - Pesce di Gomma - Lancio Pallina"] = {
399046,
},
["Carica Disintossicante"] = {
399084,
},
["Throw Toy 03 T1"] = {
399232,
},
["Throw Toy 03 T2"] = {
399235,
},
["Throw Toy 03 T3"] = {
399236,
},
["Throw Toy 04 T1"] = {
399247,
},
["Throw Toy 04 T2"] = {
399260,
},
["Throw Toy 04 T3"] = {
399261,
},
["Throw Toy 05 T1"] = {
399262,
},
["Throw Toy 05 T2"] = {
399263,
},
["Throw Toy 05 T3"] = {
399264,
},
["Throw Toy 06 T1"] = {
399265,
},
["Throw Toy 06 T2"] = {
399266,
},
["Throw Toy 06 T3"] = {
399267,
},
["Throw Toy 07 T1"] = {
399268,
},
["Throw Toy 07 T2"] = {
399269,
},
["Throw Toy 07 T3"] = {
399270,
},
["Segnale del Guaritore"] = {
399300,
},
["Lazo per Lumaca"] = {
399344,
},
["Annusata Profonda"] = {
399500,
},
["Lancio Cibo per Pesci"] = {
399695,
},
["Salamantera Tuonofusa"] = {
399708,
},
["Retaggio del Leone"] = {
399729,
399730,
399731,
},
["Retaggio di Draenor"] = {
399732,
399734,
399735,
},
["Medaglione del Combattente Cremisi"] = {
400026,
},
["Fregio dell'Alacrità del Combattente Cremisi"] = {
400027,
},
["Emblema del Combattente Cremisi"] = {
400028,
},
["Discussione Diplomatica"] = {
400115,
},
["Polvere di Soppressione Draconica"] = {
400270,
},
["Diapason Cristallino"] = {
400812,
},
["Borsello di Spezie Scintillante"] = {
400807,
},
["Segnalibro di Cristallo Luminoso"] = {
400809,
},
["Cuoio Intatto Rinforzato"] = {
400814,
},
["Runa Dissolvente Arcana"] = {
400811,
},
["Tridente Cerimoniale Antico"] = {
400808,
},
["Scatola Vocale Gnomesca"] = {
400810,
},
["Razioni Cronologicamente Ridistribuite"] = {
400379,
},
["Aquilone di Morqut Tradizionale"] = {
400815,
},
["Rottura Sigillo della Pergamena"] = {
400399,
400401,
400402,
400403,
},
["Fornace Fusa"] = {
469813,
},
["Piazzamento Stendardi"] = {
407453,
},
["Pozione Purificante"] = {
400537,
},
["Fonte di Calore"] = {
400568,
},
["Polvere d'Abbellimento Multiuso di Griftah"] = {
400698,
463429,
},
["[DNT] Grab Heat Source"] = {
400705,
},
["Armamenti della Scaglia"] = {
400722,
},
["Razzo Tritatutto 9001"] = {
400733,
},
["[DNT] Refresh Antidote"] = {
400755,
},
["Frizione del Tempo"] = {
400813,
},
["Orologio d'Argento"] = {
400913,
},
["Pozione dell'Invisibilità in Prestito"] = {
400915,
},
["Ancora del Caos degli Zaqali"] = {
400955,
},
["Ancora Impalante"] = {
400956,
},
["Piastre Oscure Resistenti"] = {
400962,
},
["Bestia Lunare Lucente"] = {
400976,
},
["Rivestimento d'Inferacciaio"] = {
400986,
},
["Set: Armatura del Diavolo di Sabbia"] = {
401039,
},
["Set: Tenuta Feroce Ciclonica"] = {
401041,
},
["Set: Vessillo del Nubifragio"] = {
401042,
},
["Set: Armatura della Tempesta di Fuoco"] = {
401044,
},
["Dissolutore di Pietra"] = {
401093,
},
["Sovraccarico della Tempesta"] = {
401100,
443772,
443834,
},
["Evocazione: Viscidone"] = {
401118,
},
["Cuore Fuso di Rashok"] = {
401183,
},
["Distributore di Bombe di Dragonfuoco"] = {
408667,
408671,
},
["Protezione Inquieta"] = {
401238,
},
["Protezione dell'Ira Senzavolto"] = {
401239,
},
["Oro Melmoso"] = {
401246,
},
["Stendardo Tonante degli Aspetti"] = {
401253,
},
["Incudine da Tasca d'Elementio"] = {
401303,
},
["Pistola dell'Assalto Infuocato"] = {
401321,
},
["Zaino dei Draghi Sperimentale"] = {
401375,
},
["Ricettacolo delle Ombre Roventi"] = {
401395,
},
["Volo Urlante"] = {
401468,
},
["Fiala delle Fiamme"] = {
401470,
},
["Rete Catturalumache"] = {
401485,
},
["Globo Cromatico Luccicante"] = {
401513,
},
["Risonanza Cromatica"] = {
401515,
},
["Razzo Assolutamente Sicuro"] = {
401538,
},
["Ripristino Bijou degli Hakkari"] = {
401544,
},
["Chiavi del Girocottero"] = {
401654,
},
["Braciere della Follia"] = {
401672,
},
["Pietra Scolpita dal Vento"] = {
401678,
},
["Glifo - Lama Prescelta"] = {
408277,
},
["Lama Prescelta"] = {
401758,
},
["Armamento Scagliato"] = {
401772,
},
["Glifo - Armamento Scagliato"] = {
408273,
},
["Copricapo a Piastre dei Gurubashi"] = {
402118,
},
["Ascia Intagliatrice dei Gurubashi"] = {
402123,
},
["Pungolatore dei Gurubashi"] = {
402125,
},
["Tritacarne dei Gurubashi"] = {
402126,
},
["Mazza Maledetta dei Gurubashi"] = {
402128,
},
["Scettro del Maleficio"] = {
402129,
},
["Frantumatore dei Gurubashi"] = {
402130,
},
["Forcone del Mojo della Follia"] = {
402131,
},
["Razziaveleni"] = {
402133,
},
["Araldo del Sangue"] = {
402134,
},
["Razziatrice del Signore del Sangue"] = {
402135,
},
["Vendetta Ardente"] = {
402136,
},
["Lame Ostili degli Hakkari, Rinate"] = {
402137,
},
["Fendicarne dei Gurubashi"] = {
402138,
},
["Bacchetta della Schiavitù Mentale"] = {
402139,
},
["Bastone Vudù dei Gurubashi"] = {
402140,
},
["Giudizio dei Gurubashi"] = {
402141,
},
["Bastone Cerimoniale dei Gurubashi"] = {
402142,
},
["Calzari dell'Animista"] = {
402143,
},
["Gambali Foderati dell'Animista"] = {
402144,
},
["Guanti del Tormentatore"] = {
402146,
},
["Guanti Lunghi della Furia della Giungla"] = {
402147,
},
["Gambiere della Furia della Giungla"] = {
402148,
},
["Tirapugni dei Gurubashi"] = {
402150,
},
["Abbraccio del Signore del Sangue"] = {
402151,
},
["Mantello di Pelle di Tigre Gurubashi"] = {
402152,
},
["Copricapo dei Gurubashi"] = {
402155,
},
["Scaldagambe Rituali"] = {
402156,
},
["Pepita d'Oro"] = {
402218,
},
["Urna della Conoscenza"] = {
402238,
},
["An'shuul, il Viandante Cosmico"] = {
402574,
402583,
},
["Fascione delle Teste Avvizzite"] = {
402615,
},
["Set: Aruspice degli Zandalari"] = {
402640,
},
["Essenza di Spore"] = {
402642,
},
["Set: Predatore degli Zandalari"] = {
402650,
},
["Set: Illusionista degli Zandalari"] = {
402651,
},
["Set: Libero Pensatore degli Zandalari"] = {
402652,
},
["Set: Confessore degli Zandalari"] = {
402653,
},
["Set: Scriteriati degli Zandalari"] = {
402654,
},
["Set: Profeta degli Zandalari"] = {
402655,
},
["Set: Demoniaco degli Zandalari"] = {
402656,
},
["Set: Vendicatore degli Zandalari"] = {
402657,
},
["Set: Stoffa Tinta di Sangue"] = {
402658,
},
["Set: Cuoio Imbevuto di Sangue"] = {
402659,
},
["Set: Maglia Macchiata di Sangue"] = {
402660,
},
["Set: Piastre Inzuppate di Sangue"] = {
402661,
},
["Pesce Palla di Lava Infuocato"] = {
402666,
},
["Pirosi Vulcanica"] = {
402685,
},
["Pietra delle Maree Ignea"] = {
402813,
},
["Focus Cristallino"] = {
403011,
},
["Uova Diabolicamente Piccanti"] = {
403018,
},
["Meccarana Dorata"] = {
403072,
},
["Stendardo del Clan"] = {
403127,
},
["Amuleto Ingioiellato del Combattente d'Ossidiana"] = {
403131,
},
["Anello con Sigillo Ingioiellato del Combattente d'Ossidiana"] = {
403132,
},
["Maschera Resiliente del Combattente d'Ossidiana"] = {
403133,
},
["Corazza Resiliente del Combattente d'Ossidiana"] = {
403134,
},
["Calzoni Resilienti del Combattente d'Ossidiana"] = {
403135,
},
["Spalletti Resilienti del Combattente d'Ossidiana"] = {
403136,
},
["Guanti Resilienti del Combattente d'Ossidiana"] = {
403137,
},
["Stivali Resilienti del Combattente d'Ossidiana"] = {
403138,
},
["Bracciali Leggeri Resilienti del Combattente d'Ossidiana"] = {
403139,
},
["Cintura Resiliente del Combattente d'Ossidiana"] = {
403140,
},
["Copricapo Adamantino del Combattente d'Ossidiana"] = {
403141,
},
["Cotta di Maglia Adamantina del Combattente d'Ossidiana"] = {
403142,
},
["Gambiere Adamantine del Combattente d'Ossidiana"] = {
403143,
},
["Spalline Adamantine del Combattente d'Ossidiana"] = {
403144,
},
["Guanti Lunghi Adamantini del Combattente d'Ossidiana"] = {
403145,
},
["Stivaletti Adamantini del Combattente d'Ossidiana"] = {
403146,
},
["Polsiere Adamantine del Combattente d'Ossidiana"] = {
403147,
},
["Cinturone Adamantino del Combattente d'Ossidiana"] = {
403148,
},
["Mantello di Stoffabrada del Combattente d'Ossidiana"] = {
403149,
},
["Tunica di Stoffabrada del Combattente d'Ossidiana"] = {
403150,
},
["Stivaletti di Stoffabrada del Combattente d'Ossidiana"] = {
403151,
},
["Guanti di Stoffabrada del Combattente d'Ossidiana"] = {
403152,
},
["Cappuccio di Stoffabrada del Combattente d'Ossidiana"] = {
403153,
},
["Gambiere di Stoffabrada del Combattente d'Ossidiana"] = {
403154,
},
["Spalletti di Stoffabrada del Combattente d'Ossidiana"] = {
403155,
},
["Fascia di Stoffabrada del Combattente d'Ossidiana"] = {
403156,
},
["Fasce di Stoffabrada del Combattente d'Ossidiana"] = {
403157,
},
["Bracciali Foderati di Draconium del Combattente d'Ossidiana"] = {
403158,
},
["Pettorale Corazzato di Draconium del Combattente d'Ossidiana"] = {
403159,
},
["Guanti Lunghi di Draconium del Combattente d'Ossidiana"] = {
403160,
},
["Gambiere Rinforzate di Draconium del Combattente d'Ossidiana"] = {
403161,
},
["Elmo di Draconium del Combattente d'Ossidiana"] = {
403162,
},
["Paraspalle di Draconium del Combattente d'Ossidiana"] = {
403163,
},
["Calzari di Draconium del Combattente d'Ossidiana"] = {
403164,
},
["Cintura Foderata di Draconium del Combattente d'Ossidiana"] = {
403165,
},
["Medaglione del Combattente d'Ossidiana"] = {
403166,
},
["Fregio dell'Alacrità del Combattente d'Ossidiana"] = {
403167,
},
["Emblema del Combattente d'Ossidiana"] = {
403168,
},
["Cassetta degli Attrezzi Instabile a Guida Autonoma"] = {
403243,
},
["Summon Monster [DNT]"] = {
403294,
},
["[DNT] 10.1 UG - Ch01 - C3 - A - Earth Key"] = {
403317,
},
["[DNT] 10.1 UG - Ch01 - C3 - A - Fire Key"] = {
403320,
},
["Richiamo del Caos di Neltharion"] = {
403366,
},
["Richiamo della Supremazia di Neltharion"] = {
403368,
},
["Richiamo della Sofferenza di Neltharion"] = {
403385,
},
["Polverizzazione Primordiale"] = {
403464,
},
["Consapevolezza di Nasz'uro"] = {
405061,
},
["Elementio Instabile"] = {
403483,
},
["Volontà Incrollabile di Hraxian"] = {
403491,
},
["Scheda Perforata Prismatica"] = {
403541,
},
["Fiamma Anziana"] = {
403545,
408821,
},
["Acquisizione Glifi"] = {
403610,
},
["Preparazione Calderone di Fiale Draconiche"] = {
403613,
406000,
406001,
},
["Evocazione: Azshara Meccanica"] = {
403635,
},
["Magia dell'Ombra del Sorbianime"] = {
403620,
},
["Magia dello Spirito del Sorbianime"] = {
403637,
},
["Ferocia Magica del Sorbianime"] = {
403638,
},
["La Regina Scarlatta"] = {
403711,
},
["La Dama dei Sogni"] = {
403733,
},
["L'Eterno"] = {
403770,
},
["Darkmoon Deck Dance - Passive Aura (DNT)"] = {
403777,
},
["Razzo Incendiario dei Grinfianera"] = {
403906,
},
["Dolcetto per Draghetto di Rubino"] = {
404012,
},
["Bakar Pelonero"] = {
404018,
},
["Collare di Piranha Millemorsi"] = {
404089,
},
["Pezzettini di Colossale"] = {
404090,
},
["Olio di Fegato di Skrog"] = {
404091,
},
["Polvere di Pesce \"Multiuso\" di Norukk"] = {
404092,
},
["Colla di Sgombro Fermentato"] = {
404093,
},
["Inchiostro di Calamaro delle Profondità"] = {
404094,
},
["Carne Secca di Granchio Insulare"] = {
404095,
},
["Occhio di Spigola"] = {
404096,
},
["Bruffalo alle Sette Spezie"] = {
404097,
},
["Argali della Fiamma Draconica"] = {
404098,
},
["Costolette di Mammut Triplamente Carbonizzate"] = {
404099,
},
["Anatra \"Vulcano\""] = {
404100,
},
["Baccaverde"] = {
404101,
},
["Frutto del Drago Fresco"] = {
404102,
},
["Succo di Fruttafronda"] = {
404103,
},
["Sagittata Freddogelo Secca"] = {
404104,
},
["Patata di Ohn'ahra Eccellente"] = {
404105,
},
["Impasto per Pasta Sfoglia"] = {
404106,
},
["Polvere di Cacao Thaldrasziana Scura"] = {
404107,
},
["Miscela di Quattro Formaggi"] = {
404108,
},
["Razioni: Sformato di Scorpide"] = {
404109,
},
["Razioni: Guazzetto di Bivalve Piccante"] = {
404110,
},
["Razioni: Stufato delle Marche Occidentali"] = {
404111,
},
["Razioni: Chili alla Ruttafuoco"] = {
404112,
},
["Arma Base"] = {
404459,
},
["Pietre Primordiali"] = {
404518,
404864,
404865,
404866,
404867,
404868,
404869,
404870,
404871,
404872,
404873,
404874,
404875,
404876,
404877,
404878,
404879,
404880,
404881,
404882,
404883,
404884,
404885,
},
["Carne Secca di Dubbia Origine"] = {
404578,
},
["Negoziazione"] = {
404583,
},
["Unione Frammenti di Ricetta"] = {
404592,
407373,
},
["Foglio Bottino, Esterno"] = {
404641,
},
["Aspirazione Potere Elementale"] = {
404696,
},
["Srotolamento Foglio d'Argento"] = {
404670,
},
["Unione Poltiglia"] = {
404680,
},
["Destroy [DNT]"] = {
1213650,
1235837,
1235838,
1235839,
},
["Pozione Puzzolente Luminosa"] = {
404840,
405832,
},
["Cura di Spore"] = {
404859,
},
["Nucleo Elementale Oscurato"] = {
405064,
},
["Nucleo di Globo Ronzante"] = {
405066,
},
["Viluppo d'Ombrofuoco"] = {
405076,
},
["Nucleo Elementale Tascabile"] = {
405165,
},
["Orso di Pezza"] = {
405203,
},
["Supporti Quadrati"] = {
405205,
},
["Adattabilità Sporadica"] = {
405226,
},
["Pietra Primordiale Rinforzata"] = {
405335,
},
["Bastone di Azuregos"] = {
405346,
},
["Infusione di Smeraldo"] = {
405351,
},
["Paramenti dello Stormo dei Draghi Neri"] = {
405356,
},
["Infusione Cremisi"] = {
405420,
},
["Aspirazione Elementi"] = {
405424,
},
["Infusione Temporale"] = {
405444,
},
["Infusione Prismatica"] = {
405449,
},
["Infusione di Pietra"] = {
405454,
},
["Death Knight Blood 10.1 Class Set 2pc"] = {
405499,
},
["Death Knight Blood 10.1 Class Set 4pc"] = {
405500,
},
["Death Knight Frost 10.1 Class Set 2pc"] = {
405501,
},
["Death Knight Frost 10.1 Class Set 4pc"] = {
405502,
},
["Death Knight Unholy 10.1 Class Set 2pc"] = {
405503,
},
["Death Knight Unholy 10.1 Class Set 4pc"] = {
405504,
},
["Demon Hunter Havoc 10.1 Class Set 2pc"] = {
405505,
},
["Demon Hunter Havoc 10.1 Class Set 4pc"] = {
405507,
},
["Demon Hunter Vengeance 10.1 Class Set 2pc"] = {
405508,
},
["Demon Hunter Vengeance 10.1 Class Set 4pc"] = {
405509,
},
["Druid Balance 10.1 Class Set 2pc"] = {
405510,
},
["Druid Balance 10.1 Class Set 4pc"] = {
405511,
},
["Druid Feral 10.1 Class Set 2pc"] = {
405512,
},
["Druid Feral 10.1 Class Set 4pc"] = {
405513,
},
["Druid Guardian 10.1 Class Set 2pc"] = {
405514,
},
["Druid Guardian 10.1 Class Set 4pc"] = {
405515,
},
["Druid Restoration 10.1 Class Set 2pc"] = {
405516,
},
["Druid Restoration 10.1 Class Set 4pc"] = {
405517,
},
["Evoker Devastation 10.1 Class Set 2pc"] = {
405518,
},
["Evoker Devastation 10.1 Class Set 4pc"] = {
405519,
},
["Evoker Preservation 10.1 Class Set 2pc"] = {
405520,
},
["Totem del Focolare di Morqut"] = {
405521,
},
["Evoker Preservation 10.1 Class Set 4pc"] = {
405522,
},
["Hunter Beast Mastery 10.1 Class Set 2pc"] = {
405524,
},
["Hunter Beast Mastery 10.1 Class Set 4pc"] = {
405525,
},
["Hunter Marksmanship 10.1 Class Set 2pc"] = {
405526,
},
["Hunter Marksmanship 10.1 Class Set 4pc"] = {
405527,
},
["Hunter Survival 10.1 Class Set 2pc"] = {
405528,
},
["Hunter Survival 10.1 Class Set 4pc"] = {
405530,
},
["Mage Arcane 10.1 Class Set 2pc"] = {
405532,
},
["Mage Arcane 10.1 Class Set 4pc"] = {
405533,
},
["Mage Fire 10.1 Class Set 2pc"] = {
405534,
},
["Mage Fire 10.1 Class Set 4pc"] = {
405535,
},
["Mage Frost 10.1 Class Set 2pc"] = {
405536,
},
["Mage Frost 10.1 Class Set 4pc"] = {
405538,
},
["Monk Brewmaster 10.1 Class Set 2pc"] = {
405539,
},
["Monk Brewmaster 10.1 Class Set 4pc"] = {
405540,
},
["Monk Mistweaver 10.1 Class Set 2pc"] = {
405541,
},
["Monk Mistweaver 10.1 Class Set 4pc"] = {
405542,
},
["Monk Windwalker 10.1 Class Set 2pc"] = {
405543,
},
["Paladin Holy 10.1 Class Set 2pc"] = {
405545,
},
["Paladin Holy 10.1 Class Set 4pc"] = {
405546,
},
["Paladin Protection 10.1 Class Set 2pc"] = {
405547,
},
["Paladin Protection 10.1 Class Set 4pc"] = {
405548,
},
["Paladino del Castigo Set di Classe 10.1 2 Pezzi"] = {
405549,
},
["Paladino del Castigo Set di Classe 10.1 4 Pezzi"] = {
405550,
},
["Priest Discipline 10.1 Class Set 2pc"] = {
405551,
},
["Priest Discipline 10.1 Class Set 4pc"] = {
405553,
},
["Priest Holy 10.1 Class Set 2pc"] = {
405554,
},
["Priest Holy 10.1 Class Set 4pc"] = {
405556,
},
["Priest Shadow 10.1 Class Set 2pc"] = {
405557,
},
["Priest Shadow 10.1 Class Set 4pc"] = {
405558,
},
["Rogue Assassination 10.1 Class Set 2pc"] = {
405559,
},
["Rogue Assassination 10.1 Class Set 4pc"] = {
405560,
},
["Rogue Outlaw 10.1 Class Set 2pc"] = {
405561,
},
["Rogue Outlaw 10.1 Class Set 4pc"] = {
405562,
},
["Rogue Subtlety 10.1 Class Set 2pc"] = {
405563,
},
["Rogue Subtlety 10.1 Class Set 4pc"] = {
405564,
},
["Shaman Elemental 10.1 Class Set 2pc"] = {
405565,
},
["Shaman Elemental 10.1 Class Set 4pc"] = {
405566,
},
["Shaman Enhancement 10.1 Class Set 2pc"] = {
405567,
},
["Shaman Enhancement 10.1 Class Set 4pc"] = {
405568,
},
["Shaman Restoration 10.1 Class Set 2pc"] = {
405569,
},
["Shaman Restoration 10.1 Class Set 4pc"] = {
405570,
},
["Warlock Affliction 10.1 Class Set 2pc"] = {
405571,
},
["Warlock Affliction 10.1 Class Set 4pc"] = {
405572,
},
["Warlock Demonology 10.1 Class Set 2pc"] = {
405573,
},
["Warlock Demonology 10.1 Class Set 4pc"] = {
405574,
},
["Warlock Destruction 10.1 Class Set 2pc"] = {
405575,
},
["Warlock Destruction 10.1 Class Set 4pc"] = {
405576,
},
["Guerriero Armi Set di Classe 10.1 2 Pezzi"] = {
405577,
},
["Guerriero Armi Set di Classe 10.1 4 Pezzi"] = {
405578,
},
["Guerriero Furia Set di Classe 10.1 2 Pezzi"] = {
405579,
},
["Guerriero Furia Set di Classe 10.1 4 Pezzi"] = {
405580,
},
["Guerriero Protezione Set di Classe 10.1 2 Pezzi"] = {
405581,
},
["Guerriero Protezione Set di Classe 10.1 4 Pezzi"] = {
405582,
},
["Uoveccellenza del Volo Draconico"] = {
405634,
},
["Pergamena della Percezione del Reliquiario"] = {
405637,
},
["Essenza della Divinazione"] = {
405638,
},
["Cristallo della Chiaroveggenza Azzurro"] = {
405639,
},
["Ornamento Illusorio - Spore"] = {
405650,
},
["Create Test Ring Test"] = {
405667,
},
["Pietrificazione Inversa"] = {
405737,
},
["Uovo da Incantamento"] = {
405747,
},
["Uovo Schiudente"] = {
405750,
},
["Invecchiamento Rapido"] = {
405783,
},
["Risveglio Mammut"] = {
405795,
},
["Bacchetta del Custode delle Spore"] = {
405803,
},
["Trasmutazione - Dracotista"] = {
405847,
},
["Primo Foglio"] = {
405852,
},
["Calderone di Putrescenza Estratta"] = {
405879,
405892,
},
["Matrice d'Addestramento dei Titani V"] = {
405937,
},
["Discesa Ribollente"] = {
405940,
},
["Borsa dei Reagenti di Pelle di Mantogelido"] = {
405974,
},
["Corno da Battaglia d'Ossidiana"] = {
406077,
},
["[DNT] Consume Buff"] = {
406099,
},
["Calderone di Fiale Draconiche"] = {
406106,
},
["Emblema d'Ombrofuoco del Draghetto Incantato"] = {
406108,
},
["Potenziamento d'Armatura Tremolante"] = {
406214,
},
["Pietrascaglie Adattive"] = {
406219,
406928,
},
["Arfus"] = {
406225,
},
["Spore del Decadimento Eterno"] = {
406244,
},
["Ombrofuoco Torbido"] = {
406254,
},
["Spallacci Foderati della Colonia delle Spore"] = {
406266,
},
["Bracciali Foderati di Dracotista Adattivi"] = {
406267,
},
["Toppa per Armatura Temprata d'Ombrofuoco"] = {
406275,
},
["Applicazione Potenziamento d'Armatura Tremolante"] = {
406295,
406298,
406299,
},
["Creazione Scintilla d'Ombrofuoco"] = {
406381,
},
["Individuatore Ricompensa Obiettivo Pubblico"] = {
406397,
406443,
406444,
406445,
406446,
406447,
},
["Emblema d'Ombrofuoco del Dragone Incantato"] = {
406413,
},
["Emblema d'Ombrofuoco dell'Aspetto Incantato"] = {
406418,
},
["Borsa di Spore Curative"] = {
406448,
406823,
},
["Amicizia Incensata"] = {
406459,
},
["Incensiere dell'Amicizia"] = {
406477,
},
["Tavolette della Vanteria dei Djaradin"] = {
406610,
},
["Coraceronte Infernale"] = {
406637,
},
["Pergamena del Teletrasporto: Cripte di Zskera"] = {
406714,
},
["Goccia Solforica Sospesa"] = {
406743,
},
["Spara Germani Reali"] = {
406870,
408230,
},
["Bomba a Polarità"] = {
406905,
407005,
},
["Bomba a Polarità Maneggevole"] = {
407019,
},
["Rocce con Ghiaccio"] = {
407063,
407066,
},
["Formaggio di Beneficenza"] = {
407089,
407100,
},
["Servilismo"] = {
407366,
},
["Set: Vessillo del Diplomatico delle Onde"] = {
407401,
},
["Attrezzo per Estrazione dei Titani"] = {
407410,
},
["Scheda di Controllo Titanica"] = {
407418,
},
["Disgregazione dei Macigni"] = {
407422,
},
["Frammento di Brace Instabile"] = {
407431,
},
["Attenuazione del Fuoco"] = {
407434,
},
["Anelli Vincolanti"] = {
407440,
},
["Frammento di Brace Temprata"] = {
407446,
},
["Roland"] = {
407492,
},
["Rilascio Botta di Calore"] = {
407512,
},
["Focus dell'Invocatore del Fuoco"] = {
407523,
},
["[DNT] Aggro Sporemoths"] = {
407773,
},
["Fotocamera di Eric"] = {
407886,
},
["Rocce dei Drogbar"] = {
407895,
},
["Pietre dei Drogbar"] = {
407903,
},
["Vigore dei Drogbar"] = {
407939,
},
["Blaise"] = {
407918,
},
["Ambar"] = {
407921,
},
["Drospetto Azzurro"] = {
407926,
},
["Drospetto di Smeraldo"] = {
407930,
},
["Annuna"] = {
407932,
},
["Drospetto Cremisi"] = {
407933,
},
["Drospetto Bronzeo"] = {
407935,
},
["Lattughio"] = {
407946,
},
["Razzi d'Ombrofuoco"] = {
407949,
454750,
},
["Byrn"] = {
407955,
},
["Coleobellula di Giada"] = {
408023,
},
["Ser Stantley"] = {
408027,
},
["Aragoide Selvaggio"] = {
408032,
},
["Aragoide Divoratore"] = {
408039,
},
["Guardingo Abissale"] = {
408048,
},
["Modifica: Razzi d'Ombrofuoco"] = {
408052,
},
["[DNT] Update Interactions"] = {
408061,
429044,
},
["Guardingo Tartarabbia"] = {
408062,
},
["Pugno T.V.B."] = {
408067,
408231,
},
["Paulie"] = {
408081,
},
["Rango"] = {
408088,
},
["Miloh"] = {
408100,
},
["Amador"] = {
408108,
},
["Brul"] = {
408110,
},
["Jerrie"] = {
408130,
},
["Diamanguscio"] = {
408150,
},
["Ritrosia"] = {
408153,
},
["Sbavaditale"] = {
408158,
},
["Scherzuccio"] = {
408161,
},
["Rosaguscio"] = {
408163,
},
["Brulee"] = {
408165,
},
["Dracondoso Serpeggiante: Armatura Blu e Argento"] = {
408218,
},
["Dracondoso Serpeggiante: Armatura Giallo e Argento"] = {
408220,
},
["Dracondoso Serpeggiante: Pelo Bianco"] = {
408221,
},
["Dracondoso Serpeggiante: Corno Curvato sul Mento"] = {
408222,
},
["Dracondoso Serpeggiante: Gola Pinnata Piccola"] = {
408223,
},
["Conferimento Pietra del Weyrn"] = {
410504,
},
["Attivazione Pietra del Weyrn"] = {
408234,
},
["Alaroccia Increspato"] = {
408251,
},
["Alaroccia Macchiato di Fuliggine"] = {
408252,
},
["Alaroccia Vorace"] = {
408253,
},
["Divoratore Alaroccia"] = {
408254,
},
["Cartidis"] = {
408257,
},
["Skaarn"] = {
408264,
},
["Vipera delle Rupi di Giada"] = {
408265,
},
["Runa Sibilante"] = {
408271,
409654,
409659,
409660,
},
["Runa Vantus - Aberrus, il Crogiolo d'Ombra"] = {
408272,
409611,
410290,
410291,
},
["Contratto - Niffen di Loamm"] = {
408278,
409664,
409665,
409666,
},
["Lega Adombrata"] = {
408282,
},
["Annichilitore Tagliente Adombrato"] = {
408283,
408711,
},
["Fermaglio Adombrato"] = {
408288,
},
["Anello di Salvataggio Resistente al Calore"] = {
408299,
},
["Paracadute di Riserva"] = {
408304,
409838,
},
["Acquapor"] = {
408308,
},
["Falena Centracuori"] = {
408311,
},
["Viscidone Cittadino"] = {
408313,
},
["Sottofalena"] = {
408314,
},
["Falena a Goccia"] = {
408317,
},
["Mantello di Spore Ondeggiante"] = {
408318,
410230,
},
["Rithro"] = {
408323,
},
["Nelthara"] = {
408325,
},
["Brocchiero d'Impatto Adombrato"] = {
408326,
408392,
},
["Senega"] = {
408328,
},
["Axel"] = {
408330,
},
["Kromos"] = {
408332,
},
["Statuetta del Potere Atteso"] = {
408397,
},
["Statuetta della Tempesta Crescente"] = {
408398,
},
["Spostatore dei Niffen"] = {
408467,
},
["Anello di Salvataggio"] = {
409286,
},
["Combinazione Schegge di Dracotista"] = {
408595,
},
["Globo di Sottoluce"] = {
408607,
},
["Scheggia di Cristallo Instabile"] = {
408609,
},
["Squama di Fondovolo Robusto"] = {
408612,
},
["Spina di Vetraculeo Fratturata"] = {
408625,
},
["Alaroccia Ignea"] = {
408627,
},
["Talismano di Magma Forgiato dai Drachi"] = {
408631,
},
["Brace Crepuscolare Vivace"] = {
408641,
408644,
},
["Alaroccia di Cobalto"] = {
408647,
},
["Alaroccia Coalescente"] = {
408648,
},
["Alaroccia d'Ombrofuoco"] = {
408649,
},
["Alaroccia Catalogato"] = {
408651,
},
["Ululato Infuocato"] = {
408652,
},
["Trasportamassi"] = {
408653,
},
["Alaroccia Sabbioso"] = {
408654,
},
["Bestia da Fiuto"] = {
408655,
},
["Ashkandur, Caduta della Fratellanza"] = {
408790,
},
["Esca di Magma Anziana"] = {
408913,
},
["Esca di Magma"] = {
408915,
},
["Roggy"] = {
408949,
},
["Dracondoso del Gladiatore d'Ossidiana"] = {
408977,
},
["Lumaca da Guerra Malvagia"] = {
409032,
409034,
},
["Preziosi dei Niffen di Loamm"] = {
409074,
},
["Ricordo dei Vincoli Ristabiliti"] = {
409092,
},
["Bussola dell'Esploratore Onorario"] = {
409125,
},
["Mezziguanti da Scavo dei Niffen"] = {
409147,
},
["Dono dei Ricordi Antichi"] = {
409218,
},
["Esca per Magmagrinfia"] = {
409265,
409269,
},
["Detonazione dello Sterminio"] = {
419278,
419282,
},
["Esca per Fondovolo"] = {
409308,
409309,
},
["Occhiali di Stoffa del Combattente d'Ossidiana"] = {
409351,
},
["Occhiali di Cuoio del Combattente d'Ossidiana"] = {
409353,
},
["Occhiali di Maglia del Combattente d'Ossidiana"] = {
409355,
},
["Occhiali a Piastre del Combattente d'Ossidiana"] = {
409356,
},
["Stella Silente"] = {
409434,
},
["Anima Afflitta"] = {
1306913,
},
["Convo [DNT]"] = {
409484,
409485,
},
["Fregio dei Niffen di Loamm"] = {
409490,
409643,
411580,
425591,
},
["Set: Completo da Laboratorio Decorato dei Draghi Neri"] = {
409603,
},
["Corredo da Bendaggio Medico"] = {
409839,
409923,
},
["Brace d'Ombrofuoco Fiammeggiante"] = {
409891,
},
["Tamburo di Dinn"] = {
410127,
},
["Carriola dei Ricercatori"] = {
410132,
},
["Scaglia di Drago Perduta"] = {
410137,
410148,
},
["Rituale Fuso"] = {
410172,
},
["Rinfresco Agonizzante"] = {
410267,
},
["Chela Schioccante"] = {
410288,
},
["Globo di Scaglialuce Appiccicosa"] = {
410322,
},
["Sacca di Lava Fusa"] = {
410610,
},
["Tremori della Terra"] = {
410792,
},
["Chela Schioccante Vibrante"] = {
410931,
},
["Pietra dell'Anima di Dama Ombra"] = {
412234,
},
["Invocazione della Saggezza di Senegos"] = {
410944,
},
["Aggiunta Modificatore Chiave del Potere: Intrappolamento"] = {
411013,
},
["Aggiunta Modificatore Chiave del Potere: Afflizione"] = {
411014,
},
["Aggiunta Modificatore Chiave del Potere: Incorporeità"] = {
411015,
},
["Nuovo Tonico Antifiuto dei Niffen"] = {
411060,
},
["Notizy"] = {
411110,
},
["Esame Dispositivo"] = {
411137,
},
["Set: Abiti del Rinnovamento Azzurro"] = {
411139,
},
["Sali da Fiuto"] = {
411211,
},
["Monaco dell'Impeto Set di Classe 10.1 4 Pezzi"] = {
411375,
},
["Ysergle"] = {
411448,
},
["Disinnesco Elementi"] = {
411472,
},
["Scarto Ciottolo"] = {
411474,
},
["Mappa per Myrrit"] = {
411553,
414403,
},
["Scorpide di Vilcristallo"] = {
411565,
},
["Simbolo dell'Amicizia"] = {
411602,
},
["Impostazione Mappa Chiave del Potere: Pinnacolo del Vortice"] = {
411613,
},
["Scultore Vulcanico"] = {
411634,
},
["Stendardo da Incubo"] = {
411653,
},
["Recupero Progetti"] = {
411656,
411662,
411663,
411665,
},
["Baa'lial"] = {
411791,
},
["Formazione di Cartidis"] = {
411706,
},
["Set: Cappuccio e Mantello dell'Ostilità"] = {
411727,
},
["Visione Assoluta"] = {
420845,
},
["[DNT] Wrathion Tome - Player Has"] = {
411772,
},
["Cancel Fire Charge [DNT]"] = {
411781,
},
["Cancel Frost Charge [DNT]"] = {
411782,
},
["Anello dell'Appariscenza Fiammeggiante"] = {
411794,
},
["Granulo di Nasz'uro"] = {
411800,
},
["Frenesia di Fyrakk"] = {
411812,
},
["Applicazione Fermaglio Adombrato"] = {
411897,
411898,
411899,
},
["Vessillo d'Ossidiana"] = {
412015,
},
["Draco Alafatua della Grotta"] = {
412088,
},
["Aggiunta Modificatore Chiave del Potere: Scudo"] = {
412150,
},
["Ragnatela Temporale Potenziata"] = {
412350,
},
["Blub"] = {
412389,
},
["Vessillo della Leggenda d'Ossidiana"] = {
412530,
},
["Sentiero dei Naaru"] = {
412555,
},
["Trasmogrificatore Etereo"] = {
412643,
},
["5 Emblemi d'Ombrofuoco del Draghetto"] = {
412767,
},
["10 Emblemi d'Ombrofuoco del Draghetto"] = {
412773,
},
["15 Emblemi d'Ombrofuoco del Draghetto"] = {
412776,
},
["10 Emblemi d'Ombrofuoco del Draco"] = {
412779,
},
["5 Emblemi d'Ombrofuoco del Draco"] = {
412780,
},
["15 Emblemi d'Ombrofuoco del Draco"] = {
412786,
},
["Talismano dell'Intelligenza"] = {
412909,
1239890,
},
["Vessillo della Leggenda Cremisi"] = {
412912,
},
["Set: Fili Solari del Vagabondo"] = {
412949,
},
["Set: Fili Acquatici del Vagabondo"] = {
412950,
},
["Set: Fili Color Prugna del Vagabondo"] = {
412951,
},
["Set: Fili Sbiaditi del Vagabondo"] = {
412952,
},
["Set: Fili Color Mattone del Vagabondo"] = {
412953,
},
["Set: Fili Mimetici del Vagabondo"] = {
412954,
},
["Set: Fili Profondi del Vagabondo"] = {
412955,
},
["Set: Fili Nebulosi del Vagabondo"] = {
412956,
},
["Set: Fili Erbosi del Vagabondo"] = {
412957,
},
["Set: Fili Vivaci del Vagabondo"] = {
412958,
},
["Set: Fili Color Seppia del Vagabondo"] = {
412960,
},
["Set: Ornamenti Solari del Viandante"] = {
412966,
},
["Set: Ornamenti Acquatici del Viandante"] = {
412967,
},
["Set: Ornamenti Color Prugna del Viandante"] = {
412968,
},
["Set: Ornamenti Sbiaditi del Viandante"] = {
412969,
},
["Set: Ornamenti Color Mattone del Viandante"] = {
412970,
},
["Set: Ornamenti Mimetici del Viandante"] = {
412971,
},
["Set: Ornamenti Profondi del Viandante"] = {
412973,
},
["Set: Ornamenti Nebulosi del Viandante"] = {
412974,
},
["Set: Ornamenti Erbosi del Viandante"] = {
412975,
},
["Set: Ornamenti Vivaci del Viandante"] = {
412976,
},
["Set: Ornamenti Color Seppia del Viandante"] = {
412977,
},
["Talismano del Manichino"] = {
413025,
},
["Combinazione Fiamma"] = {
413033,
},
["Fischietto della Sentinella"] = {
413061,
},
["Potenziamento Essenza di Spettro"] = {
413086,
},
["Trappola Temporale!"] = {
413111,
},
["Celebrazione Rituale"] = {
413113,
417799,
},
["Riparazione Distintivo dell'Alba d'Argento"] = {
413253,
},
["Distruzione Guardia di Naxxramas"] = {
413328,
},
["[DNT] Say to Player"] = {
413359,
},
["Glifo - Shath'yar"] = {
416125,
416137,
},
["Cuore di Tuono"] = {
413419,
},
["Cappello Glaciale"] = {
413490,
},
["Spalline Glaciali"] = {
413491,
},
["Cintura Glaciale"] = {
413492,
},
["Gambiere Glaciali"] = {
413494,
},
["Scarpe Glaciali"] = {
413495,
},
["Elmo Polare"] = {
413496,
},
["Guardaspalle Polari"] = {
413497,
},
["Gambiere Polari"] = {
413499,
},
["Stivali Imbottiti Polari"] = {
413500,
},
["Corona di Scaglie Ghiacciate"] = {
413501,
},
["Spalletti di Scaglie Ghiacciate"] = {
413502,
},
["Fusciacca di Scaglie Ghiacciate"] = {
413503,
},
["Gambiere di Scaglie Ghiacciate"] = {
413504,
},
["Stivalacci di Scaglie Ghiacciate"] = {
413505,
},
["Camaglio della Rovina dei Ghiacci"] = {
413506,
},
["Coprispalle della Rovina dei Ghiacci"] = {
413507,
},
["Cintura Foderata della Rovina dei Ghiacci"] = {
413508,
},
["Gambiere della Rovina dei Ghiacci"] = {
413509,
},
["Stivalacci della Rovina dei Ghiacci"] = {
413510,
},
["Spada Ostile di Caer Darrow"] = {
413511,
},
["Dirk di Darrow"] = {
413512,
},
["Protettore del Borgo di Darrow"] = {
413513,
},
["Ninna Nanna di Mirah"] = {
413514,
},
["Argento Mutevole"] = {
413515,
},
["Elmo del Potere Persistente"] = {
413516,
},
["Copricapo della Furia Celeste"] = {
413517,
},
["Vigore dei Menethil"] = {
413518,
},
["Cerca-Anime"] = {
413519,
},
["Graffio di Mezzanotte"] = {
413520,
},
["Zanna della Tessitrice"] = {
413521,
},
["Pianto della Vedova"] = {
413522,
},
["Editto del Crociato Redento"] = {
413524,
},
["Creazione Rampino"] = {
413666,
},
["Conservazione Rampino"] = {
413668,
},
["Frammento Imprevedibile di Seschenal"] = {
413711,
418896,
},
["Distribuzione Equipaggiamento"] = {
413724,
},
["Persuasore Nerubiano"] = {
413738,
},
["Lama del Vigore Empio"] = {
413739,
},
["Ascia delle Ossa Spezzate"] = {
413740,
},
["Sputapiaga"] = {
413741,
},
["Bracciali della Vendetta"] = {
413742,
},
["Gemma dei Nerubiani"] = {
413743,
},
["Fine del Sogno"] = {
413744,
},
["Cassa Toracica a Piastre dell'Abominio"] = {
413745,
},
["Lama del Serafino Caduto"] = {
413746,
},
["Manette dell'Anima Mietuta"] = {
413747,
},
["Cuore Frigido Rivestito"] = {
413748,
},
["Volto della Rovina"] = {
413749,
},
["Sguardo Gelido del Dragone del Gelo"] = {
413751,
},
["Sguardo Frigido del Dragone del Gelo"] = {
413752,
},
["Alba della Sconfitta"] = {
413753,
},
["Abito Necrotico"] = {
413754,
},
["Guanti Lunghi dell'Inarrestabile"] = {
413755,
},
["Stivali della Dislocazione"] = {
413756,
},
["Azzardo della Morte"] = {
413757,
},
["Cintura del Mentore"] = {
413758,
},
["Braccio Meccanico Sostituito"] = {
413759,
},
["Suole Perdute di Lucien"] = {
413761,
},
["Manto della Magia Proibita"] = {
413788,
},
["Grano Infetto"] = {
413824,
},
["Pterrordattilo Scarlatto"] = {
413825,
},
["Grifone del Porto"] = {
413827,
},
["Rivelazione Pergamena Antica"] = {
413869,
413906,
},
["Identificazione Elmetto"] = {
413876,
},
["Identificazione Spallacci"] = {
413877,
},
["Identificazione Corazza"] = {
413878,
},
["Identificazione Bracciali"] = {
413879,
},
["Identificazione Guanti"] = {
413880,
},
["Identificazione Cintura"] = {
413881,
},
["Identificazione Gambiere"] = {
413882,
},
["Identificazione Stivali"] = {
413883,
},
["Coprispalle Glaciali Peculiari"] = {
413903,
},
["Estrazione Essenza Perduta nel Tempo"] = {
413920,
},
["Arditezza"] = {
413922,
},
["Dissacrazione con la Stoffa Maledetta"] = {
414097,
},
["Dissacrazione con il Cuoio Illanguidito"] = {
414098,
},
["Dissacrazione con le Scaglie del Flagello"] = {
414099,
},
["Dissacrazione con il Metallo della Non Morte"] = {
414100,
},
["Cappello Pensante Addobbato"] = {
414103,
},
["Purificazione Elmo"] = {
414105,
},
["Purificazione Spallacci"] = {
414106,
},
["Purificazione Corazza"] = {
414107,
},
["Purificazione Bracciali"] = {
414108,
},
["Purificazione Guanti"] = {
414109,
},
["Purificazione Cintura"] = {
414110,
},
["Purificazione Gambiere"] = {
414111,
},
["Purificazione Stivali"] = {
414112,
},
["Guanti di Cepposcuro"] = {
414250,
},
["Lupo da Guerra Bianco"] = {
414316,
},
["Grifone Nero Vorace"] = {
414323,
},
["Albatros dalle Zampe Dorate"] = {
414324,
418938,
},
["Drago della Viltempesta"] = {
414326,
418941,
},
["Segugio Sulfureo"] = {
414327,
},
["Mastodonte Perfetto"] = {
414328,
418890,
},
["Dominatore della Genia del Flagello"] = {
414334,
},
["Idolo di Ohn'ahra"] = {
414338,
},
["Rusziona"] = {
414377,
},
["Pietra dello Stormo della Tempesta Echeggiante"] = {
414380,
},
["Belastrasza"] = {
414428,
},
["Esplodino"] = {
414533,
},
["Metronografo di Melly"] = {
414551,
},
["Stoffa Maledetta"] = {
414564,
},
["Cuoio Illanguidito"] = {
414565,
},
["Scaglie del Flagello"] = {
414566,
},
["Metallo della Non Morte"] = {
414567,
},
["Calciasecchi"] = {
414590,
},
["Frammento Imprevedibile di Sulfuras"] = {
414856,
418894,
},
["Frammento Imprevedibile di Val'anyr"] = {
414872,
418892,
},
["Frammento Imprevedibile di Martelfato"] = {
414928,
418898,
},
["Principessa Vorquistrasza"] = {
414934,
},
["Assalti di Guerra"] = {
414936,
},
["Ornamento Illusorio - Sogni"] = {
414946,
},
["Zhusadormu"] = {
414962,
},
["Frammento Imprevedibile di Azzinoth"] = {
414968,
418899,
},
["Zalethgos"] = {
414973,
},
["Emblema Onirico del Draghetto Incantato"] = {
414985,
},
["Brulicatore Reale"] = {
414986,
},
["Emblema Onirico del Dragone Incantato"] = {
414988,
},
["Emblema Onirico dell'Aspetto Incantato"] = {
414989,
},
["Posidriss"] = {
414991,
},
["Frammento Imprevedibile di Gelidanima"] = {
415006,
418897,
},
["Morte Incarnata"] = {
415130,
},
["Occhiali da Sole Dorati Periodici"] = {
415163,
},
["Metronografo di Melly ++"] = {
415175,
},
["Rituale dell'Incanto"] = {
415213,
},
["Frammento Imprevedibile di Pinnatonante, Lama Umida del Cercamaree"] = {
415284,
418893,
},
["Paramenti del Guariscifaglia"] = {
415497,
},
["Pozione di Cura del Vagasogni"] = {
415569,
415628,
},
["Destino Incapsulato"] = {
421662,
},
["Destino Incapsulato Superiore"] = {
415613,
},
["Come era Previsto"] = {
415646,
},
["Pozione dei Sogni Avvizziti"] = {
423414,
},
["Armatura Cerimoniale di Valhalas"] = {
415811,
},
["Usbergo della Disciplina"] = {
415814,
},
["Vesti del Dono di Vita"] = {
415823,
},
["Indumenti Decorosi"] = {
415824,
},
["Dono del Lupo da Guerra Bianco"] = {
415887,
},
["Tè di Sbocciapace Dormiente"] = {
416001,
},
["Devozione Sognante"] = {
416047,
},
["Dono del Grifone Nero Vorace"] = {
416104,
},
["Piatto di Gruppo Portatile"] = {
416145,
416149,
},
["Pietra dell'Anima di Sire Sacramorte"] = {
416229,
},
["Rito del Vilimp di Fuoco Infernale"] = {
416330,
},
["Rito del Vilimp Toccato dal Vuoto"] = {
416336,
},
["Rito del Vilimp Ingannatore"] = {
416339,
},
["Rito dell'Imp Demoniaco"] = {
416344,
},
["Rito dell'Imp di Fuocoscuro"] = {
416352,
},
["Rito dell'Imp di Vilgelo"] = {
416360,
},
["Rito dell'Imp Malofuoco"] = {
416364,
},
["Rito dell'Imp Vincolafatuo"] = {
416366,
},
["Rito dell'Imp di Vilfiamma"] = {
416368,
},
["Cuore del Sogno Infuocato"] = {
416560,
},
["Cuore del Sogno Cinereo"] = {
416561,
},
["Cuore del Sogno Fiammeggiante"] = {
416562,
},
["Cuore del Sogno Tormentato"] = {
416563,
},
["Cuore del Sogno Verdeggiante"] = {
416565,
},
["Spada Corta Intrepida"] = {
416682,
},
["Spada Corta Valorosa"] = {
416683,
},
["Nexus della Rovina Magica"] = {
416684,
},
["Sparafuoco di Smokey"] = {
416685,
},
["Guardiano Sacro"] = {
416687,
},
["Fendicore"] = {
416688,
},
["Mazzuola di Pietra Teschiata"] = {
416689,
},
["Guida del Viandante"] = {
416690,
},
["Purificatore Rinnovato"] = {
416691,
},
["Cappello di Cuoio Consacrato"] = {
416692,
},
["Piazzamento Torcia del Raccolto"] = {
416791,
},
["Sintonia del Sogno"] = {
416877,
426871,
426931,
426932,
426933,
},
["Fyr'alath, la Squarciasogni"] = {
417000,
420248,
},
["Scagliapietra Profetico"] = {
417050,
417356,
},
["Rabbia di Fyr'alath"] = {
417131,
},
["Mammuceronte Ancestrale"] = {
417245,
},
["Clessidra Accelerante"] = {
417449,
},
["Vivolpy"] = {
417464,
},
["Semonirico Gigante"] = {
425848,
},
["Rituale del Vilsegugio Faucivuote"] = {
417510,
},
["Rito del Vilsegugio Xorotiano"] = {
417529,
},
["Azzardo del Ladro di Tempo"] = {
417534,
417545,
},
["Rito del Vilsegugio Antoran"] = {
417546,
},
["Rito delle Vilfauci Voraci"] = {
417547,
},
["Stendardo Ardente degli Aspetti"] = {
417591,
},
["Clessidra con Minutaggio"] = {
417592,
},
["Cimiero Quantico"] = {
417639,
},
["Semonirico Piccolo"] = {
425872,
},
["Semonirico Maturo"] = {
425871,
},
["Cavalcatempesta di Algar"] = {
417888,
},
["Pietra di Tyr Echeggiante"] = {
417939,
417959,
},
["Spallacci Quantici"] = {
417963,
},
["Guanti Quantici"] = {
417964,
},
["Corazza Quantica"] = {
417965,
},
["Gambiere Quantiche"] = {
417966,
},
["Spada Quantica"] = {
1286293,
},
["Mazza Quantica"] = {
1286292,
},
["Ascia Quantica"] = {
1286291,
},
["Granspada Quantica"] = {
1286290,
},
["Grandascia Quantica"] = {
1286289,
},
["Granmartello Quantico"] = {
1286288,
},
["Bastone Quantico"] = {
1286287,
},
["Arma ad Asta Quantica"] = {
1286277,
},
["Arco Quantico"] = {
1286286,
},
["Balestra Quantica"] = {
1286285,
},
["Arma da Fuoco Quantica"] = {
1286284,
},
["Coltello Quantico"] = {
1286283,
},
["Paranocche Quantici"] = {
1286282,
},
["Lame da Guerra Quantiche"] = {
417988,
1286281,
},
["Bacchetta Quantica"] = {
1286280,
},
["Focus Quantico"] = {
1286279,
},
["Scudo Quantico"] = {
1286278,
},
["Cucciolo di Cornospina"] = {
418029,
},
["Pinn'dan"] = {
418036,
},
["Jeepers"] = {
418038,
},
["Pietrovina"] = {
418039,
},
["Mortebot 9000"] = {
418041,
},
["Draghetto da Guerra d'Ossidiana"] = {
418045,
},
["Rubi'no"] = {
418050,
},
["Specchio dei Domani Infranti"] = {
418527,
},
["Pattie"] = {
418078,
},
["Tobias"] = {
418079,
},
["Palla di Cannone di Kul Tiras"] = {
418088,
},
["Piastre del Vendicatore della Luce"] = {
418179,
},
["Armamenti del Vendicatore della Luce"] = {
418181,
},
["Segreti del Culto Senza Nome"] = {
418182,
},
["Lame d'Onice di Sangue"] = {
418183,
},
["Arbodragone Propizio"] = {
418286,
},
["Polvere Sognante"] = {
418336,
},
["Bullone"] = {
418357,
},
["Condotto Verdeggiante"] = {
418410,
418579,
},
["Creazione Tavoletta"] = {
418446,
},
["Mazzuolo Meccanico"] = {
418448,
},
["Tradimento Lacerante"] = {
418454,
},
["Teletrasporto sulla Vindicaar"] = {
418549,
},
["19° Anniversario di WoW"] = {
418563,
},
["Redini Quantiche"] = {
418593,
},
["Con gli Occhiali da Sole di Pedgi"] = {
418826,
},
["Copritesta del Guerrafondaio"] = {
418848,
418866,
},
["Tonaca del Guerrafondaio"] = {
418849,
},
["Squartatore del Guerrafondaio"] = {
418850,
},
["Gambali Corazzati del Guerrafondaio"] = {
418859,
},
["Gambali Foderati del Guerrafondaio"] = {
418860,
},
["Gambiere del Guerrafondaio"] = {
418861,
},
["Grandelmo del Guerrafondaio"] = {
418867,
},
["Cotta di Maglia del Guerrafondaio"] = {
418871,
},
["Casco del Guerrafondaio"] = {
418872,
},
["Pettorale Corazzato del Guerrafondaio"] = {
418874,
},
["Pacificatore di Valhalas"] = {
418876,
},
["Perforacuori di Valhalas"] = {
418877,
},
["Insegna Utopica"] = {
418878,
},
["Lapide Sollevata"] = {
418879,
},
["Braccio dell'Orrore Sconosciuto"] = {
418880,
},
["Clessidra Titanica"] = {
418881,
},
["Spada Corta del Guardiano dei Titani"] = {
418882,
},
["Guinzaglio del Segugio Sulfureo"] = {
418883,
},
["Scudo del Soggiogatore"] = {
418884,
},
["Sistema di Blocco d'Acciaio"] = {
418885,
},
["Parassita Dentellato"] = {
418886,
},
["Redini del Dominatore della Genia del Flagello"] = {
418887,
},
["Redini del Grifone Nero Vorace"] = {
418888,
},
["Paraspalle del Signore del Fuoco"] = {
418891,
421695,
421697,
421698,
421699,
421706,
421707,
421708,
421710,
421711,
421712,
421714,
421715,
421716,
421717,
421718,
421719,
421720,
421721,
421722,
421723,
421724,
421725,
421726,
421728,
421729,
421731,
421732,
421733,
421734,
421736,
421737,
421738,
421739,
},
["Frammento Imprevedibile di Shalamayne"] = {
418895,
},
["Fucile Velocizzato"] = {
418900,
},
["Balestra Settentrionale"] = {
418903,
},
["Fendicarne dello Sciovinista"] = {
418906,
},
["Tonaca dello Sciovinista"] = {
418907,
},
["Gambali Corazzati dello Sciovinista"] = {
418916,
},
["Gambali Foderati dello Sciovinista"] = {
418917,
},
["Gambiere dello Sciovinista"] = {
418918,
},
["Cappuccio dello Sciovinista"] = {
418922,
},
["Copritesta dello Sciovinista"] = {
418923,
},
["Grandelmo dello Sciovinista"] = {
418924,
},
["Corazza dello Sciovinista"] = {
418925,
},
["Casco dello Sciovinista"] = {
418929,
},
["Pettorale Corazzato dello Sciovinista"] = {
418930,
},
["Corno del Lupo da Guerra Bianco"] = {
418934,
},
["Martellaccio Eretico"] = {
418935,
},
["Fendicuore"] = {
418936,
},
["Mano dell'Ordine"] = {
418937,
},
["Ascia Divisoria Viloppressa"] = {
418942,
},
["Arma ad Asta Vilinfusa"] = {
418943,
},
["Set: Armatura Cerimoniale di Valhalas"] = {
418944,
},
["Set: Vesti del Dono di Vita"] = {
418945,
},
["Set: Usbergo della Disciplina"] = {
418946,
},
["Set: Indumenti Decorosi"] = {
418947,
},
["Regolatore di Proiezione Energetica"] = {
418948,
},
["Coltello Energetico"] = {
418949,
},
["Spaccaossa Demoniaco"] = {
418951,
},
["Strumento per la Rimozione dei Difetti"] = {
421659,
},
["Lama Maledetta del Flagello"] = {
418953,
},
["Artigli Logoranti"] = {
418954,
},
["Granmazza Marchiata"] = {
418956,
},
["Grandascia della Burrasca Ossea"] = {
418957,
},
["Grandarco Ammorbato"] = {
418958,
},
["Vessillo del Corridore Bronzeo"] = {
419002,
},
["Amuleto Ingioiellato del Combattente Verdeggiante"] = {
419004,
},
["Anello con Sigillo Ingioiellato del Combattente Verdeggiante"] = {
419005,
},
["Maschera Resiliente del Combattente Verdeggiante"] = {
419006,
},
["Corazza Resiliente del Combattente Verdeggiante"] = {
419007,
},
["Calzoni Resilienti del Combattente Verdeggiante"] = {
419008,
},
["Spalletti Resilienti del Combattente Verdeggiante"] = {
419009,
},
["Guanti Resilienti del Combattente Verdeggiante"] = {
419010,
},
["Stivali Resilienti del Combattente Verdeggiante"] = {
419011,
},
["Bracciali Leggeri Resilienti del Combattente Verdeggiante"] = {
419012,
},
["Cintura Resiliente del Combattente Verdeggiante"] = {
419013,
},
["Copricapo Adamantino del Combattente Verdeggiante"] = {
419014,
},
["Cotta di Maglia Adamantina del Combattente Verdeggiante"] = {
419015,
},
["Gambiere Adamantine del Combattente Verdeggiante"] = {
419016,
},
["Spalline Adamantine del Combattente Verdeggiante"] = {
419017,
},
["Guanti Lunghi Adamantini del Combattente Verdeggiante"] = {
419018,
},
["Stivaletti Adamantini del Combattente Verdeggiante"] = {
419019,
},
["Polsiere Adamantine del Combattente Verdeggiante"] = {
419020,
},
["Cinturone Adamantino del Combattente Verdeggiante"] = {
419021,
},
["Mantello di Stoffabrada del Combattente Verdeggiante"] = {
419022,
},
["Tunica di Stoffabrada del Combattente Verdeggiante"] = {
419023,
},
["Stivaletti di Stoffabrada del Combattente Verdeggiante"] = {
419024,
},
["Guanti di Stoffabrada del Combattente Verdeggiante"] = {
419025,
},
["Cappuccio di Stoffabrada del Combattente Verdeggiante"] = {
419026,
},
["Gambiere di Stoffabrada del Combattente Verdeggiante"] = {
419027,
},
["Spalletti di Stoffabrada del Combattente Verdeggiante"] = {
419028,
},
["Cintura di Stoffabrada del Combattente Verdeggiante"] = {
419029,
},
["Fasce di Stoffabrada del Combattente Verdeggiante"] = {
419030,
},
["Bracciali Foderati di Draconium del Combattente Verdeggiante"] = {
419031,
},
["Pettorale Corazzato di Draconium del Combattente Verdeggiante"] = {
419032,
},
["Guanti Lunghi di Draconium del Combattente Verdeggiante"] = {
419033,
},
["Gambiere Rinforzate di Draconium del Combattente Verdeggiante"] = {
419034,
},
["Elmo di Draconium del Combattente Verdeggiante"] = {
419035,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
