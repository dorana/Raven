local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "itIT" then return end

local spells = {
["Tonico Instabile del Soldato"] = {
40575,
40587,
},
["Tonico Instabile dell'Occultista"] = {
40576,
40588,
40763,
},
["Sbarramento Oscuro"] = {
40585,
133343,
133344,
148168,
},
["Granata di Gelo di Rizzle (auto)"] = {
40590,
},
["Folgore di Guerra"] = {
40592,
},
["Vilrabbia"] = {
40594,
40604,
40617,
46787,
184358,
184359,
184360,
184363,
241932,
241933,
1214922,
},
["Velocità di Nuoto (auto)"] = {
40596,
},
["Frantumazione Vilarcuata"] = {
40599,
},
["Provoca Gurtogg"] = {
40603,
},
["Cosmetic - Legion Ring - Eredar Pre-Gate Beam"] = {
40605,
},
["Puntamento Vilgeyser"] = {
40606,
},
["Cosmetic - Legion Ring Purple Lightning"] = {
40608,
},
["Willy"] = {
40613,
40619,
40663,
},
["Egbert"] = {
40614,
40669,
40670,
},
["Consumo Cristallo Focalizzante Caricato"] = {
40615,
},
["Vilrabbia 2"] = {
40616,
},
["Irrilevanza"] = {
40618,
},
["Salto Negativo"] = {
40622,
},
["Vibrazioni Apexis"] = {
40623,
},
["Emanazioni Apexis"] = {
40625,
},
["Illuminazione Apexis"] = {
40626,
},
["Evocazione: Gezzarak la Cacciatrice"] = {
40632,
},
["Nocciolina"] = {
40634,
41013,
41019,
},
["Gezzarak Trigger"] = {
40635,
},
["Focus di Willy"] = {
40638,
},
["Raggio Arcano"] = {
40639,
51021,
178632,
178636,
199802,
200635,
222438,
225826,
247718,
247734,
300297,
300363,
301891,
314394,
374150,
385745,
396545,
398667,
1214224,
1282050,
1282051,
},
["Evocazione: Karrog"] = {
40640,
},
["Attivatore Karrog"] = {
40641,
},
["Evocazione: Stridente Oscuro Akkarai"] = {
40642,
},
["Attivatore Stridente Oscuro Akkarai"] = {
40643,
},
["Evocazione: Vakkiz lo Sfuriavento"] = {
40644,
},
["Attivatore Vakkiz lo Sfuriavento"] = {
40645,
},
["Cosmetic - Legion Ring Eredar Lightning"] = {
40646,
},
["Legion Ring - Wrath Hound Transform"] = {
40648,
},
["Barilotto di Caffè Veramente Forte degli Ogre"] = {
40651,
},
["Bengala dei Guardacieli"] = {
40655,
40656,
45039,
},
["Fiamme Antiche"] = {
40657,
138015,
391158,
391743,
},
["Assorbimento Carica del Cristallo"] = {
40660,
},
["Controllo Cristallo Focalizzante Caricato"] = {
40661,
},
["Cooldown: Creature Special 1 (60s)"] = {
40662,
},
["Baffo"] = {
40667,
40668,
},
["Legion Ring - Fel Cannon Transform"] = {
40673,
},
["Funzionamento Emote"] = {
40674,
106508,
},
["Costruisci Vilcannone Portatile"] = {
40675,
40676,
},
["Evocazione: Furial"] = {
40681,
},
["Evocazione: Obsidia"] = {
40682,
},
["Carrello Minerario"] = {
40684,
52406,
266500,
420283,
420284,
423363,
423364,
423365,
423366,
423367,
423509,
423520,
423521,
423527,
423605,
438998,
},
["5% Resistenza allo Stordimento"] = {
40691,
40706,
},
["Transform Greater Slime"] = {
40692,
},
["Trappola della Gabbia"] = {
40693,
40760,
40761,
},
["Cage Trap - Summon"] = {
40694,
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
40704,
40707,
40708,
40709,
40710,
40711,
40712,
40713,
},
["Stordito e Frastornato"] = {
40714,
},
["Legion Ring - Shield Breach"] = {
40715,
},
["Evocazione: Noctor"] = {
40716,
},
["Volontà del Dio Arakkoa"] = {
40722,
},
["Prescelto"] = {
40726,
164863,
220803,
220807,
220839,
220840,
},
["Balzo Ghiacciato"] = {
40727,
258675,
258677,
258678,
},
["Raffica Furiosa"] = {
40728,
200753,
200755,
},
["Riflessi Affinati"] = {
40729,
64937,
401474,
1292198,
},
["Pigro e Buono a Nulla"] = {
40732,
},
["Ethereal Ring Cannon: Cannon Aura"] = {
40734,
},
["Insolente e Arrabbiato"] = {
40735,
},
["Legion Ring - Shield Destroyed"] = {
40738,
},
["Ombre Ardenti"] = {
40739,
403779,
404722,
404724,
405868,
426734,
426735,
},
["Assalto del Caos"] = {
40741,
41964,
162794,
189747,
190220,
193840,
197125,
197639,
199547,
204317,
222031,
222971,
290278,
290281,
290282,
344862,
472561,
472562,
472563,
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
["Ethereal Ring Cannon, The Bolt Bunny"] = {
40750,
},
["Ethereal Ring: The Bolt"] = {
40758,
},
["Peon Clear All"] = {
40762,
},
["Scaglie Cucite"] = {
40764,
40765,
40766,
40767,
},
["Purificazione Shivan"] = {
40769,
},
["Aura Riflesso Incantesimo"] = {
40771,
},
["Pelle di Frammenti"] = {
40773,
},
["Impulso Stordente"] = {
40774,
},
["Zona Stordente"] = {
40775,
},
["Summon Stun Zone Graphic"] = {
40776,
40783,
},
["Sintonia Corda Stordente"] = {
40777,
},
["Corda Stordente"] = {
40778,
},
["Evocazione: Corda Stordente Nord"] = {
40779,
},
["Evocazione: Corda Stordente Sud"] = {
40780,
},
["Evocazione: Corda Stordente Est"] = {
40781,
},
["Evocazione: Corda Stordente Ovest"] = {
40782,
},
["Evocazione: Trappola Stordente"] = {
40784,
},
["Cannon - Summon Mortar Target"] = {
40786,
},
["Colpiscimi"] = {
40788,
65600,
65620,
100446,
120678,
121098,
},
["Riduci"] = {
40789,
40791,
},
["Bersaglio Marchiato"] = {
40790,
288037,
288038,
},
["Ingrandisci"] = {
40792,
40793,
},
["Evocazione: Reticolo"] = {
40794,
},
["Knockback Immune Fly"] = {
40795,
},
["Possiede il Reticolo di Tiro"] = {
40796,
},
["Evocazione: Cannone"] = {
40797,
248679,
267200,
268169,
268201,
},
["Controllo PvP"] = {
40798,
},
["Esplosione Disintegrante"] = {
40799,
},
["Ethereal Ring: The Bolt Burst"] = {
40801,
},
["Generatore della Fortuna di Mingo"] = {
40802,
},
["Sferzata di Sciabola"] = {
40810,
40816,
43267,
43268,
43690,
71021,
324405,
324406,
},
["Alleato Alafatua"] = {
40811,
40815,
},
["Istruttore di Volo delle Fauci di Drago"] = {
40812,
},
["Evocazione: Stivale Rotante"] = {
40814,
},
["Evocazione: Portale dell'Esilio"] = {
40817,
},
["Lancio Bomba Incendiaria delle Fauci di Drago"] = {
40819,
},
["Tocco della Pazzia"] = {
40821,
},
["ZoomTemp"] = {
40822,
},
["Grido Interrompente"] = {
40823,
},
["Fenditura della Pazzia"] = {
40824,
},
["Legion Ring - Eye Stalk Transform"] = {
40826,
},
["Raggio Peccatore"] = {
40827,
81650,
},
["Banish the Demons: Cast Kill Credit on Master"] = {
40828,
},
["Banish the Demons: Banishment Beam Periodic Aura Effect"] = {
40830,
},
["Scelta Luogo Istruttore di Volo delle Fauci di Drago"] = {
40831,
},
["Impatto delle Fiamme"] = {
40832,
40836,
40841,
168350,
168352,
171056,
227071,
227094,
227095,
227096,
227100,
227103,
227106,
227107,
227114,
227322,
241268,
},
["Fiamme Agonizzanti"] = {
40834,
40932,
207548,
209252,
},
["Bomba Incendiaria delle Fauci di Drago"] = {
40838,
},
["Lancio Piccone"] = {
40844,
133627,
460288,
460289,
460290,
},
["Atterramento delle Fauci di Drago: Aura Controllo Minaccia"] = {
40847,
40984,
40992,
41006,
41014,
41020,
},
["Atterramento delle Fauci di Drago: Controllo Minaccia"] = {
40848,
40985,
40993,
41007,
41015,
41022,
},
["Banish the Demons: Banishment Periodic Aura"] = {
40849,
},
["Atterramento delle Fauci di Drago: Getto Minaccia"] = {
40850,
40986,
40994,
41008,
41016,
41023,
},
["Scontento"] = {
40851,
},
["Atterramento delle Fauci di Drago Scegli Loc"] = {
40852,
40987,
40995,
41010,
41017,
41024,
},
["Recupero dell'Anima di Akama"] = {
40854,
},
["Espulsione dell'Anima di Akama"] = {
40855,
},
["Cattura"] = {
40856,
65125,
84743,
97372,
97383,
97388,
97389,
98322,
98323,
98324,
112934,
124491,
124492,
133444,
138627,
156098,
166018,
184226,
184227,
184275,
184276,
190009,
190016,
191246,
191273,
208159,
223600,
244197,
248965,
253820,
253821,
253823,
253824,
254316,
255257,
255988,
256486,
256505,
258306,
290695,
295903,
298558,
312508,
317224,
317255,
318148,
318207,
319460,
321450,
332571,
334675,
334690,
334940,
334950,
335011,
336121,
336122,
336187,
339745,
343564,
345178,
357094,
360720,
363307,
365846,
369947,
374651,
381562,
396205,
417358,
417894,
443468,
451402,
463043,
470702,
471344,
1224403,
1231088,
1239174,
1249075,
1253891,
1267204,
1269002,
1280652,
},
["Banish the Demons: Banishment Beam Periodic Aura"] = {
40857,
},
["Ethereal Ring, Cannon Visual"] = {
40858,
},
["Raggio Sinistro"] = {
40859,
},
["Raggio Vile"] = {
40860,
81651,
},
["Raggio Malvagio"] = {
40861,
},
["Peccatore Periodico"] = {
40862,
},
["Sinistro Periodico"] = {
40863,
},
["Stordimento Pulsante"] = {
40864,
},
["Vile Periodic"] = {
40865,
},
["Perversione Periodica"] = {
40866,
},
["Periodico Casuale"] = {
40867,
},
["Ethereal Ring, Cannon Death Visual, end"] = {
40868,
},
["Attrazione Fatale"] = {
40869,
40870,
40871,
41001,
175871,
175873,
},
["Veleno Distruttivo"] = {
40874,
},
["Dardo della Rovina"] = {
40876,
85692,
138753,
153323,
261020,
360525,
360589,
453616,
1258419,
1258420,
},
["Detonazione della Rovina"] = {
40878,
400407,
400411,
401198,
},
["Aura Prismatica: Ombra"] = {
40880,
},
["Aura Prismatica: Fuoco"] = {
40882,
},
["Aura Prismatica: Natura"] = {
40883,
},
["Radice"] = {
40885,
75215,
105451,
130924,
130964,
265689,
265690,
265691,
275802,
366704,
437961,
445628,
1226623,
1241153,
1261914,
1263474,
1264171,
1286028,
},
["Creazione Rimpiazzo per Fischietto"] = {
40886,
},
["Collaborazione"] = {
40887,
333676,
352645,
352646,
467002,
1227813,
1232135,
},
["Forza Cooperazione"] = {
40888,
},
["Richiamo del Falcorosso di Arthorn"] = {
40889,
},
["Zucca Marcia del Vecchio"] = {
40890,
},
["Aura Prismatica: Arcano"] = {
40891,
},
["Raffica del Teschio di Corlok"] = {
40894,
},
["Diretto"] = {
40895,
108967,
109079,
119007,
120799,
127727,
128630,
130257,
145746,
148196,
271291,
272240,
342000,
454883,
470696,
},
["Aura Prismatica: Gelo"] = {
40896,
},
["Aura Prismatica: Sacro"] = {
40897,
},
["Vilfuoco Proc"] = {
40899,
},
["Atterramento Raffica del Teschio di Corlok"] = {
40900,
},
["Canalizzazione Recupero dell'Anima di Akama"] = {
40902,
},
["Anima Attirata"] = {
40903,
61091,
319537,
},
["Trazione dell'Anima"] = {
40904,
61090,
168387,
168388,
168527,
224450,
319521,
319531,
319535,
473959,
473960,
473962,
474114,
474141,
474298,
},
["Atterramento Zucca Marcia del Vecchio"] = {
40905,
},
["Wrangle Aether Rays: Summon Wrangled Aether Ray"] = {
40907,
},
["Cannone delle Melme di Trope"] = {
40909,
},
["Wrangle Aether Rays: Character Force Cast"] = {
40917,
},
["Wrangle Aether Rays: Wrangling Rope Channel"] = {
40926,
},
["Canalizzazione Espulsione dell'Anima di Akama"] = {
40927,
},
["Palla di Fuoco Incendiaria di Ichman"] = {
40928,
},
["Atterramento della Palla di Fuoco Incendiaria di Ichman"] = {
40929,
},
["Grandi Sfere di Fulmini di Mulverick"] = {
40930,
40931,
},
["Armatura Smaterializzata"] = {
40935,
},
["Fiamme degli Illidari"] = {
40938,
40939,
},
["Spacca Cielo"] = {
40945,
41064,
182337,
},
["Ethereal Ring, Cannon Death Visual, start"] = {
40952,
},
["Summon Shade of Akama Trigger"] = {
40955,
},
["Evocazione: Boss Demone Terrazza di Spinaguzza 1"] = {
40957,
},
["Attivatore Evocazione: Boss Demone Terrazza di Spinaguzza"] = {
40958,
},
["Evocazione: Boss Demone Terrazza di Spinaguzza 2"] = {
40959,
},
["Evocazione: Boss Demone Terrazza di Spinaguzza 3"] = {
40960,
},
["Evocazione: Boss Demone Terrazza di Spinaguzza 4"] = {
40961,
},
["Evocazione: Boss Demone Terrazza di Spinaguzza Ramo"] = {
40962,
},
["Vilforgia di Cristallo: Crea 1 Tonico"] = {
40964,
},
["Vilforgia di Cristallo: Crea 5 Tonici"] = {
40965,
},
["Evocazione: Proto-Draghetto Domato"] = {
40967,
},
["Forgia di Cristallo Bash'ir: Crea 1 Tonico"] = {
40968,
},
["Bacchetta del Gelo di Malister"] = {
40969,
},
["Forgia di Cristallo Bash'ir: Crea 5 Tonici"] = {
40970,
},
["Bonus alla Guarigione"] = {
40971,
},
["Nightmare Stone State"] = {
40974,
},
["Scaracchio Viscido"] = {
40976,
},
["Petardi di Feknut"] = {
40978,
},
["Periodic Lightning Zap"] = {
40981,
},
["Resonant Feedback Cancel"] = {
40983,
},
["Impulso Fulminante della Pietra"] = {
40989,
},
["Puzzetta"] = {
40990,
},
["Ethereal Ring - Eat Friend"] = {
40991,
},
["Delirante"] = {
40997,
105225,
},
["Cleptomania"] = {
40998,
198100,
},
["Megalomania"] = {
40999,
315184,
315186,
315197,
318392,
318393,
319694,
319695,
319701,
357701,
357710,
},
["Paranoia"] = {
41002,
208329,
208332,
232658,
233291,
233292,
290021,
309978,
309980,
315927,
316504,
316541,
316542,
316543,
316544,
316545,
316546,
316550,
316676,
316878,
317293,
317294,
318439,
318440,
318441,
318442,
318443,
318444,
318445,
320346,
320349,
320351,
320352,
320353,
320354,
320355,
320356,
320357,
341777,
341781,
341795,
341801,
341802,
341807,
341810,
341822,
341829,
343426,
343427,
343428,
343429,
343430,
343431,
343432,
343433,
343434,
360418,
360419,
361284,
},
["Attivatore Terokk"] = {
41003,
},
["Evocazione: Terokk"] = {
41004,
},
["Mania"] = {
41005,
},
["Narcisismo"] = {
41009,
145861,
208349,
},
["Complesso del Martire"] = {
41011,
},
["BET boss spews, aura"] = {
41028,
},
["BET boss spews, effect"] = {
41029,
},
["Succo di Terocone Arricchito"] = {
41031,
42207,
},
["Recisione"] = {
41032,
60742,
203782,
203783,
223473,
224276,
234395,
241484,
253076,
263333,
1254380,
},
["Carica Caotica"] = {
41033,
},
["Assorbimento Magico"] = {
41034,
51250,
},
["Four Dragons: Force Cast - Obsidia"] = {
41035,
},
["Four Dragons: Reagents - Obsidia"] = {
41036,
},
["Castigo Caotico"] = {
41039,
},
["Four Dragons: Force Cast - Rivendark"] = {
41044,
},
["Four Dragons: Reagents - Rivendark"] = {
41045,
},
["Summon Bash'ir Boss East"] = {
41046,
},
["Risonanza dell'Ombra"] = {
41047,
41961,
71822,
71891,
71943,
72980,
},
["Four Dragons: Reagents - Furywing"] = {
41049,
},
["Four Dragons: Force Cast - Furywing"] = {
41050,
},
["Four Dragons: Reagents - Insidion"] = {
41051,
},
["Four Dragons: Force Cast - Insidion"] = {
41052,
},
["Lama Turbinante"] = {
41053,
91294,
91295,
121896,
121897,
121898,
122083,
124850,
124851,
127941,
127946,
127949,
196829,
196830,
198641,
198781,
198782,
227463,
227469,
227472,
227473,
285020,
327315,
336995,
336996,
337000,
337005,
337037,
338875,
338953,
338956,
338957,
338958,
339052,
339053,
339054,
344549,
344550,
344552,
344553,
344567,
1235113,
},
["Copia Arma"] = {
41054,
41055,
63416,
63418,
209022,
209025,
213029,
216224,
},
["Invio"] = {
41060,
128033,
233864,
},
["Luce Caotica"] = {
41063,
},
["Lontano dalla Corona di Ghiaccio!"] = {
41066,
},
["Spruzzo di Sangue"] = {
41067,
185017,
185167,
185168,
185170,
258804,
274321,
274324,
386187,
417596,
420061,
465856,
465859,
465860,
},
["Controllo Rianima Cadavere"] = {
41073,
},
["Trasporto di Cavafatua"] = {
41075,
},
["Bombardamento"] = {
41076,
82921,
106729,
106866,
106885,
116633,
119512,
119798,
120199,
120200,
120202,
120559,
126824,
126826,
126827,
126828,
126829,
126830,
126831,
126837,
129244,
129612,
133556,
133557,
147088,
147122,
147131,
147132,
147133,
147135,
147138,
147139,
147140,
148301,
148302,
148310,
148311,
156640,
156641,
156657,
156659,
156660,
156821,
165855,
165857,
165858,
171876,
171879,
178103,
180282,
180285,
180358,
180359,
184281,
197786,
197787,
197788,
229283,
229285,
229286,
229287,
229288,
229290,
229291,
235077,
235078,
240230,
249666,
249667,
249668,
249671,
251624,
253913,
253915,
254996,
262521,
262548,
265918,
265919,
265921,
265922,
265925,
265926,
265930,
267271,
267447,
269144,
275471,
275588,
275591,
275592,
275656,
275657,
275658,
275663,
275664,
275668,
275669,
279616,
279617,
280631,
284724,
284726,
285826,
285827,
285828,
286279,
286281,
286292,
286299,
286300,
286329,
286360,
286362,
286383,
286384,
286385,
289779,
290030,
290233,
290236,
290237,
290239,
327757,
327760,
327763,
327764,
327789,
333003,
355167,
355173,
356200,
378880,
386875,
404443,
405804,
412156,
412165,
412169,
412178,
412181,
412182,
412251,
430222,
430228,
468131,
468135,
468136,
473714,
1243313,
1288342,
1288347,
1288348,
1296949,
1296951,
},
["Teletrasporto Akama"] = {
41077,
},
["Demone dell'Ombra (Passivo)"] = {
41079,
},
["Consumo Anima"] = {
41080,
68858,
68861,
96758,
97248,
178963,
202644,
203794,
204257,
208014,
208015,
210042,
210047,
210049,
210050,
214261,
219715,
219729,
219740,
219742,
223474,
228532,
228540,
228542,
228556,
234822,
235985,
247463,
247464,
247465,
247466,
320342,
320343,
328952,
328953,
328959,
328960,
336772,
336779,
337754,
348337,
1223423,
1223628,
1238742,
1238743,
1266301,
},
["Trova Bersaglio"] = {
41081,
71848,
},
["Bersaglio Trovato"] = {
41082,
},
["Tiro Silenziante"] = {
41084,
42671,
248919,
248920,
},
["Simon Game - Port Bunny Large"] = {
41090,
},
["Tempo di Recupero Postura"] = {
41102,
59526,
},
["Aura Difensiva"] = {
41105,
},
["Aura del Berserker"] = {
41107,
369617,
369634,
},
["Evocazione: Torkus Jr."] = {
41108,
},
["Periodic - Summon Torkus Jr."] = {
41109,
},
["Simon Game pre-game Begin, yellow Large"] = {
41110,
},
["Simon Game pre-game Begin, red Large"] = {
41111,
},
["Simon Game pre-game Begin, green Large"] = {
41112,
},
["Simon Game pre-game Begin, blue Large"] = {
41113,
},
["Evocazione: Demoni dell'Ombra"] = {
41117,
},
["Evocazione: Demone dell'Ombra"] = {
41118,
41119,
41120,
},
["Una Mano"] = {
41121,
},
["Legion Ring - Shartuul Death"] = {
41122,
},
["Evocazione: Bronco"] = {
41123,
},
["Apexis Summoning"] = {
41124,
},
["Legion Ring - Dreadmaw Death"] = {
41125,
},
["Attraverso gli Occhi di Toranaku"] = {
41128,
},
["Legion Ring - Beholder Death"] = {
41129,
},
["Toranaku - Character Invis and Immune"] = {
41130,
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
["Quest - Port Skettis Prisoner - Location 01"] = {
41136,
},
["Simon Game, begin game, solo"] = {
41137,
},
["Quest - Port Skettis Prisoner - Location 02"] = {
41138,
},
["Simon Game, begin game, group"] = {
41139,
},
["Quest - Port Skettis Prisoner - Location 03"] = {
41141,
},
["Aura del Terrore"] = {
41142,
78494,
78495,
83970,
83971,
268085,
268086,
268088,
272619,
340870,
340872,
},
["Simon Game, begin game, solo (Get Reagents)"] = {
41145,
},
["Simon Game, begin game, group (Get Reagents)"] = {
41146,
},
["Quest - Skettis Prisoner Cage Summon"] = {
41147,
},
["Lancio Pugnale"] = {
41152,
42772,
59685,
177273,
186256,
255887,
272379,
1283300,
},
["Simon Game, suppress Mobs"] = {
41153,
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
["Assalto Sonico"] = {
41168,
},
["Tiro dello Scheletro"] = {
41171,
},
["Tiro Celere"] = {
41172,
41173,
48191,
49474,
49475,
71250,
71251,
83013,
83014,
88678,
88679,
96258,
96259,
142475,
142476,
142570,
142571,
162666,
162667,
219659,
219661,
236596,
236598,
236600,
236603,
236672,
},
["Ladro Linguamorta"] = {
41175,
},
["Maldestro Travestimento Arakkoa"] = {
41181,
},
["Lancio Tramortente"] = {
41182,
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
["Lancio Scudo"] = {
41213,
41214,
43416,
69222,
69241,
174401,
174406,
238038,
238152,
238251,
238303,
238304,
263586,
293894,
1262503,
1262504,
1262505,
1281705,
1287838,
1288901,
1289316,
},
["Evocazione: Boss di Bash'ir Nord"] = {
41215,
},
["Evocazione: Boss di Bash'ir Sud"] = {
41216,
},
["Evocazione: Boss di Bash'ir Ovest"] = {
41217,
},
["Morte"] = {
41218,
41220,
50438,
98391,
99430,
110101,
138969,
148480,
164231,
184692,
185536,
191271,
191730,
196888,
205499,
207652,
209124,
250622,
251517,
265998,
266001,
274047,
303294,
304953,
312331,
318225,
322494,
322496,
322497,
327095,
332360,
333018,
333445,
339369,
339795,
374489,
374491,
430106,
430158,
1264194,
},
["Boss Approdo di Bash'ir: Reagente - Est"] = {
41219,
},
["Teletrasporta Maiev"] = {
41221,
},
["Boss Approdo di Bash'ir: Reagente - Nord"] = {
41222,
},
["Boss Approdo di Bash'ir: Reagente - Sud"] = {
41223,
},
["Boss Approdo di Bash'ir: Reagente - Ovest"] = {
41224,
},
["Boss Approdo di Bash'ir: Forza Incantesimo - Est"] = {
41225,
},
["Boss Approdo di Bash'ir: Forza Incantesimo - Nord"] = {
41226,
},
["Boss Approdo di Bash'ir: Forza Incantesimo - Sud"] = {
41227,
},
["Boss Approdo di Bash'ir: Forza Incantesimo - Ovest"] = {
41228,
},
["Profezia del Sangue"] = {
41230,
41231,
52468,
},
["Visuale Teletrasporto"] = {
41232,
41236,
48335,
51347,
64446,
83369,
87459,
164259,
167050,
},
["Colonia Bruta"] = {
41233,
},
["Teletrasporto: Tempio Nero"] = {
41234,
41256,
1248491,
},
["Simon Game - Visual - Level Start Offset"] = {
41235,
},
["Cristallo Focalizzante Caricato"] = {
41237,
},
["Risucchio di Sangue"] = {
41238,
139707,
139714,
140069,
241716,
251296,
253941,
257182,
274276,
274277,
274278,
274279,
278123,
305525,
306631,
450501,
450504,
461869,
461872,
1297970,
},
["Simon Game - Bad Press"] = {
41241,
},
["Sparizione Akama"] = {
41242,
},
["Detonazione dell'Anima"] = {
41245,
50992,
199663,
200720,
260162,
260572,
264158,
335720,
356622,
363306,
365824,
365841,
},
["Sofferenza Condivisa"] = {
41246,
41247,
72368,
72373,
228852,
324982,
324983,
324988,
325004,
325005,
325038,
325059,
325062,
326454,
332562,
339603,
339606,
339607,
339608,
339684,
339685,
339701,
341941,
345134,
351816,
351825,
355553,
},
["Assalti Logoranti"] = {
41248,
41249,
333600,
333601,
334246,
334247,
1216003,
1216004,
1221130,
1221131,
},
["Benedizione dei Salsaforte"] = {
41250,
},
["Rabbia di Combattimento"] = {
41251,
},
["Signore dei Corvi"] = {
41252,
},
["Teletrasporto: Caverne del Tempo, Hyjal"] = {
41255,
},
["Simon Game - Visual - Game Failed (Large)"] = {
41257,
},
["Simon Game, Reward Offset"] = {
41259,
},
["Intento di Aviana"] = {
41260,
},
["Valore in Combattimento"] = {
41261,
},
["Volontà di Aviana"] = {
41262,
},
["Galanteria in Combattimento"] = {
41263,
},
["Quest - Black Temple - Akama - Door Open"] = {
41268,
},
["Quest - Black Temple - Deathsworn - Door Open"] = {
41269,
},
["Impulso Terra-Aria di Reth'hedron"] = {
41270,
},
["Quest - Black Temple - Akama - Door Fail"] = {
41271,
},
["Carica del Behemoth"] = {
41272,
},
["Perla del Palombaro"] = {
41273,
},
["Ethereal Ring, Summon Boss 3 Lieutenant"] = {
41275,
},
["Cometa Ardente"] = {
41277,
},
["Taxi - Skyguard Outpost to Skettis"] = {
41278,
},
["Taxi - Skettis to Skyguard Outpost"] = {
41279,
},
["Lancio Abissale"] = {
41283,
},
["Impatto Abissale"] = {
41284,
},
["Atterramento di Reth'hedron: Controllo Minaccia"] = {
41285,
},
["Atterramento di Reth'hedron: Getto Minaccia"] = {
41286,
},
["Atterramento di Reth'hedron Scegli Loc"] = {
41287,
},
["Ethereal Ring, Signal Flare"] = {
41289,
},
["Cannone dell'Anima"] = {
41291,
},
["Aura della Sofferenza"] = {
41292,
42017,
303623,
303625,
},
["Ethereal Ring, Signal Flare Burst"] = {
41293,
},
["Essenza della Sofferenza Passiva"] = {
41296,
41623,
},
["Scorda la Sartoria dell'Incanto"] = {
41299,
},
["Statuetta Preistorica"] = {
41301,
},
["Cosmetic - Bash'ir Spawn Lightning"] = {
41302,
},
["Infuso Blu"] = {
41304,
},
["Infuso Rosso"] = {
41306,
},
["Distruttore di Korio Girobilanciato"] = {
41307,
},
["Immunità a Stordimento/Rallentamento/Metamorfosi"] = {
41310,
},
["Visori della Giustizia 2000"] = {
41311,
},
["Visori Protettronici"] = {
41312,
},
["Immunità a Paura/Stordimento/Rallentamento"] = {
41313,
},
["Visori a Colpo Sicuro v2.0"] = {
41314,
},
["Visori Tempestoridi"] = {
41315,
},
["Visori Replicanti"] = {
41316,
},
["Visori Semplici X11"] = {
41317,
},
["Visori Ultraguaritori XT40"] = {
41318,
},
["Visori Lunari a Ingrandimento"] = {
41319,
},
["Visori della Distruzione"] = {
41320,
},
["Lente Curapotente 4000"] = {
41321,
},
["Blade's Edge - Bash'ir Materialization Beam 01"] = {
41332,
},
["Equivalenza Empirea"] = {
41333,
},
["Blade's Edge - Bash'ir Materialization Beam 02"] = {
41335,
},
["Blade's Edge - Bash'ir Materialization Beam 03"] = {
41336,
},
["Aura della Rabbia"] = {
41337,
},
["Buffetto Affettuoso"] = {
41338,
231303,
},
["Cosmetic - Legion Ring Purple Lightning (Self)"] = {
41339,
},
["Reth'hedron Quest Complete"] = {
41340,
},
["Equilibrio di Potere"] = {
41341,
152220,
296795,
296797,
1287063,
1287075,
1287076,
1287096,
1290872,
1290936,
1293956,
1293957,
1293967,
1294229,
1294230,
1294283,
1294284,
},
["Regola Condivisa"] = {
41342,
41343,
41344,
},
["Lancio Velenoso"] = {
41346,
},
["Carica Arcana L4"] = {
41348,
41349,
},
["Aura del Desiderio"] = {
41350,
41352,
},
["Maledizione della Vitalità"] = {
41351,
121245,
},
["Carica Arcana L1"] = {
41357,
41359,
},
["Carica Arcana L5"] = {
41360,
},
["Agitazione"] = {
41364,
41520,
90094,
101114,
118546,
118547,
119487,
171014,
184793,
184807,
184808,
184811,
184814,
184815,
184816,
193090,
193109,
231823,
255615,
258203,
275168,
289539,
299067,
299107,
307345,
314878,
317511,
333431,
335091,
335092,
390938,
456109,
472291,
1214164,
1238623,
1250178,
1259830,
},
["Blade's Edge - Bash'ir Materialization Beam 00"] = {
41365,
},
["Rabbia Dolorosa"] = {
41369,
},
["Guscio del Dolore"] = {
41371,
},
["Perfidia"] = {
41376,
41377,
68895,
258913,
354479,
354486,
354510,
354519,
354531,
354532,
354533,
354534,
354626,
354628,
354634,
354636,
354749,
354863,
354864,
354865,
354866,
356974,
356977,
358976,
358977,
358978,
358979,
362096,
364262,
382425,
383852,
},
["Guscio della Vita"] = {
41381,
},
["Confusione"] = {
41397,
167440,
181470,
220410,
323565,
323571,
385511,
386116,
},
["Rigenerazione di Xi'ri"] = {
41402,
},
["Pazzia"] = {
41404,
41406,
41409,
57496,
57508,
57509,
57510,
57511,
57512,
63120,
64464,
74962,
82812,
139381,
139382,
150362,
150469,
150471,
150472,
175714,
175828,
175829,
175831,
188541,
190669,
194251,
312678,
397527,
466821,
472320,
472440,
472443,
472507,
472518,
472713,
472766,
},
["Luce di Xi'ri"] = {
41405,
},
["Simon Game, Audible Offset"] = {
41407,
},
["Devitalizzazione"] = {
41410,
323531,
},
["Cloak Exchange: Force Cast"] = {
41411,
},
["Cloak Exchange: Reagent"] = {
41412,
},
["Cloak Exchange: Create 1 Apexis Crystal"] = {
41413,
},
["Vera con Perla Brillante"] = {
41414,
},
["Fede con Perla Nera"] = {
41415,
},
["Corona della Strega del Mare"] = {
41418,
41419,
},
["Perla Selvaggia Purificata"] = {
41420,
},
["Stordimento Breve"] = {
41421,
},
["Rilascia Lucilla"] = {
41423,
},
["Ipotermia"] = {
41425,
96332,
189185,
212307,
228322,
240132,
},
["Lucille Feed Credit Trigger"] = {
41427,
48981,
},
["Summon Lucille Credit"] = {
41428,
},
["Perla d'Ombra Purificata"] = {
41429,
},
["Scudo delle Rune"] = {
41431,
48325,
62274,
62277,
63489,
63967,
163155,
},
["Lame Gemelle di Azzinoth"] = {
41433,
41434,
41435,
},
["Pozione Maggiore della Resistenza all'Arcano"] = {
41442,
},
["Calderone della Difesa dall'Arcano Maggiore"] = {
41443,
41458,
},
["Nether Ray Desummoner"] = {
41449,
},
["Benedizione di Difesa Magica"] = {
41451,
},
["Aura di Resistenza Cromatica"] = {
41453,
},
["Quest Complete Dragonmaw Raid"] = {
41454,
},
["Ethereal Ring Visual, Lightning Start (DND)"] = {
41457,
},
["Ricetta: Calderone della Difesa dall'Arcano Maggiore"] = {
41460,
},
["Giudizio del Sangue"] = {
41461,
},
["Evocazione: Lancialame"] = {
41466,
282490,
},
["Punizione Potenziata"] = {
41471,
97510,
},
["Primer Giudizio"] = {
41473,
},
["Ethereal Ring Visual, Lightning Aura"] = {
41477,
},
["Riduzione Magica"] = {
41478,
},
["Evocazione: Essenza della Sofferenza"] = {
41488,
},
["Pozione Maggiore della Resistenza al Fuoco"] = {
41489,
},
["Pozione Maggiore della Resistenza al Gelo"] = {
41490,
},
["Pozione Maggiore della Resistenza alla Natura"] = {
41491,
},
["Pozione Maggiore della Resistenza all'Ombra"] = {
41492,
},
["Evocazione: Essenza del Desiderio"] = {
41493,
},
["Calderone della Difesa dal Fuoco Maggiore"] = {
41494,
41500,
},
["Calderone della Difesa dal Gelo Maggiore"] = {
41495,
41501,
},
["Evocazione: Essenza della Rabbia"] = {
41496,
},
["Calderone della Difesa dalla Natura Maggiore"] = {
41497,
41502,
},
["Calderone della Difesa dall'Ombra Maggiore"] = {
41498,
41503,
},
["Equilibrio Empireo"] = {
41499,
},
["Ricetta: Calderone della Difesa dal Fuoco Maggiore"] = {
41504,
},
["Ricetta: Calderone della Difesa dal Gelo Maggiore"] = {
41505,
},
["Ricetta: Calderone della Difesa dalla Natura Maggiore"] = {
41506,
},
["Ricetta: Calderone della Difesa dall'Ombra Maggiore"] = {
41507,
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
["Marchio di Grantempesta"] = {
41519,
41526,
41528,
},
["Effetto Aura Osannato"] = {
41522,
},
["Aura Riverito da Ogri'la"] = {
41523,
},
["Ethereal Ring Visual, Lightning Aura (Fork)"] = {
41525,
},
["Volo degli Alafatua"] = {
41533,
41540,
},
["Anima Schiavizzata Passivo"] = {
41535,
},
["Evocazione: Anima Schiavizzata"] = {
41537,
41538,
},
["Rilascio dell'Anima"] = {
41542,
252544,
256593,
256605,
256723,
256724,
256803,
256805,
257522,
305107,
},
["Evocazione: Redini (Jorus)"] = {
41543,
},
["Evocazione: Redini (Malfas)"] = {
41544,
},
["Evocazione: Redini (Onyxien)"] = {
41546,
},
["Evocazione: Redini (Suraku)"] = {
41547,
},
["Evocazione: Redini (Voranaku)"] = {
41548,
},
["Evocazione: Redini (Zoya)"] = {
41549,
},
["Raggio del Disfacimento"] = {
41550,
},
["Revered Ogri'la Aura Effect"] = {
41557,
},
["Scorda la Sartoria della Luna"] = {
41558,
},
["Scorda la Sartoria dell'Ombra"] = {
41559,
},
["Ethereal Ring Visual, Lightning Jumper (DND)"] = {
41560,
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
["Scorda la Maestria nelle Pozioni"] = {
41563,
},
["Scorda la Maestria negli Elisir"] = {
41564,
},
["Scorda la Maestria nella Trasmutazione"] = {
41565,
},
["Teleport to Ashtongue NPC's"] = {
41566,
},
["Ethereal Ring Visual, Lightning Jumper Aura"] = {
41567,
},
["Teleport to Ashtongue NPC Trigger"] = {
41568,
},
["Ethereal Ring, Boss 3 spawn-in"] = {
41569,
},
["Teletrasporto: Concilio"] = {
41570,
186905,
},
["Teleport to Council Trigger"] = {
41571,
},
["Revered Skyguard Aura"] = {
41574,
},
["Revered Skyguard Aura Effect"] = {
41575,
},
["Detonazione Gelata"] = {
41579,
107789,
109869,
109870,
},
["Fuoco degli Illidari"] = {
41583,
41584,
},
["Brindisi della Festa della Birra"] = {
41586,
},
["Fiamma Purificatrice"] = {
41589,
118940,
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
250825,
251509,
251510,
251699,
251700,
254651,
254652,
267795,
267802,
267803,
267887,
268173,
268176,
268277,
268392,
268393,
268789,
269921,
269922,
270292,
274192,
286466,
286467,
346976,
346978,
346983,
387317,
393434,
412900,
425261,
425262,
1286776,
1299023,
1299201,
1299208,
1299228,
1299247,
1299249,
1299407,
1300597,
1304640,
1320584,
},
["Canalizzazione Spirito"] = {
41592,
172932,
},
["Aspetto del Fuoco"] = {
41593,
},
["Aspetto del Ghiaccio"] = {
41594,
},
["Aspetto dell'Ombra"] = {
41595,
},
["Atterramento Vilcannone: Dardo"] = {
41598,
},
["Marchio del Sole"] = {
41601,
},
["Potenza Suprema di Shattrath"] = {
41604,
41611,
},
["Rigenerazione Vigorosa di Shattrath"] = {
41605,
41610,
},
["Assalto Implacabile di Shattrath"] = {
41606,
41608,
},
["Fortificazione di Shattrath"] = {
41607,
41609,
},
["Emote Talk Question"] = {
41616,
},
["Rete per Wolpertinger"] = {
41621,
},
["Creazione Oggetto Wolpertinger Stordito"] = {
41622,
},
["Vilrabbia 3"] = {
41625,
},
["Distruzione Spirito"] = {
41626,
},
["Forma del Caos"] = {
41629,
42006,
},
["Celerità Fiammeggiante"] = {
41630,
43242,
},
["Afflizione Gelida"] = {
41631,
},
["Passo Ombroso"] = {
41632,
},
["Creazione Rimpiazzo per Insegna degli Illidari"] = {
41633,
},
["Intelletto Migliorato 06"] = {
41636,
},
["Tempra Migliorata 05"] = {
41638,
41639,
41640,
41848,
41849,
41851,
41852,
41853,
41855,
41865,
41866,
41867,
41868,
},
["Schivata Migliorata"] = {
41641,
41642,
41671,
41681,
41726,
41774,
41847,
41864,
},
["Guarigione Migliorata 11"] = {
41644,
},
["Attack Power 10"] = {
41645,
41672,
41733,
41861,
},
["Attack Power 26"] = {
41646,
41892,
},
["Potenza d'Attacco 28"] = {
41647,
},
["Danni Magici Migliorati 71"] = {
41648,
},
["Potenza d'Attacco 40"] = {
41649,
41689,
41755,
41844,
41888,
},
["Impatto Migliorato"] = {
41650,
},
["Danni Magici Migliorati 28"] = {
41651,
},
["Tempra Migliorata 20"] = {
41652,
41688,
41691,
41694,
41696,
41699,
41704,
41706,
41712,
41747,
41754,
41756,
41757,
41759,
41761,
41764,
41765,
41767,
41788,
41791,
41794,
41797,
41798,
41801,
41806,
41809,
41886,
41887,
41889,
41896,
41898,
41899,
41901,
41903,
41906,
41908,
},
["Tempra Migliorata 15"] = {
41653,
41692,
41700,
41702,
41708,
41710,
41714,
41716,
41786,
41792,
41802,
41804,
41810,
41812,
41814,
41816,
},
["Danni Magici Migliorati 18"] = {
41657,
41834,
},
["Probabilità d'Impatto Magico Migliorata 16"] = {
41658,
41841,
},
["Armatura Migliorata 200"] = {
41661,
41665,
41720,
41727,
41750,
41781,
41840,
41842,
41858,
41881,
41882,
},
["Tutte le Resistenze Migliorate 08"] = {
41662,
41664,
41666,
41668,
41721,
41728,
41737,
41751,
41819,
41822,
41836,
41839,
41843,
41857,
41859,
41880,
41883,
41893,
},
["Attack Power 40"] = {
41667,
41693,
41707,
41711,
41713,
41722,
41763,
41768,
41796,
41808,
41813,
41832,
41895,
41904,
41907,
},
["Resistenza al Fuoco Migliorata 10"] = {
41669,
41871,
},
["Tutte le Resistenze Migliorate 15"] = {
41673,
41680,
41724,
41826,
},
["Parata Migliorata 20"] = {
41674,
41690,
41701,
41717,
41723,
41742,
41769,
41793,
41803,
41817,
},
["Tutte le Resistenze Migliorate 04"] = {
41677,
},
["Indice d'Impatto Migliorato 10"] = {
41683,
},
["Resistenza all'Ombra Migliorata 05"] = {
41685,
},
["Armatura Migliorata 10"] = {
41686,
41731,
},
["Agility 20"] = {
41695,
},
["Agilità Migliorata 20"] = {
41698,
41758,
41800,
41897,
},
["Guarigione Migliorata 22"] = {
41718,
},
["Potenza d'Attacco 50"] = {
41719,
71850,
},
["Armatura Migliorata 50"] = {
41725,
41873,
},
["Perizia"] = {
41730,
41739,
41874,
61317,
},
["Resistenza all'Arcano Migliorata 05"] = {
41732,
},
["Danni Magici Migliorati 12"] = {
41734,
41777,
41872,
},
["Armatura Migliorata 200 Brumafunesta"] = {
41738,
},
["Danni da Natura Migliorati 7"] = {
41740,
},
["Intelletto Migliorato 10"] = {
41741,
41869,
},
["Forza Migliorata 25"] = {
41743,
},
["Forza Migliorata 20"] = {
41744,
41846,
},
["Armatura Migliorata 150"] = {
41745,
41773,
},
["Schivata Migliorata 20"] = {
41746,
},
["Critici Migliorati 15"] = {
41748,
41877,
},
["Danni Magici Migliorati 15"] = {
41752,
41875,
41891,
},
["Tempra Migliorata 18"] = {
41778,
},
["Armatura Migliorata 100"] = {
41779,
},
["Danni Magici Migliorati 20"] = {
41780,
},
["Danni Magici Migliorati 47"] = {
41782,
},
["Guarigione Migliorata 55"] = {
41783,
},
["Forza 20"] = {
41790,
},
["Potenza d'Attacco 40 - Forgia della Luce"] = {
41818,
},
["Attack Power 20"] = {
41821,
41831,
},
["Intelletto Migliorato 05"] = {
41827,
},
["Guarigione Migliorata 33"] = {
41830,
41890,
},
["Attack Power 40 - Shadowcraft"] = {
41835,
},
["Tutte le Resistenze Migliorate 10"] = {
41838,
},
["Attack Power 14"] = {
41845,
},
["Danni Magici Migliorati 23 - Elementi"] = {
41856,
},
["Armatura Migliorata 20"] = {
41863,
},
["Resistenza all'Arcano Migliorata 10"] = {
41870,
},
["Resilienza PvP"] = {
41876,
},
["Indice d'Impatto Migliorato 15"] = {
41878,
42155,
51223,
51262,
},
["Danni Magici Migliorati 23 - Devoto"] = {
41879,
},
["Blocco Migliorato 10"] = {
41885,
},
["Danni Magici Migliorati 6"] = {
41894,
},
["Hell Hath a Fury: Hex of Air Knockback"] = {
41909,
},
["Cosmetic - Legion Ring Degrader"] = {
41911,
},
["Spirito d'Ombra Parassitico (Passivo)"] = {
41913,
},
["Spirito d'Ombra Parassitico"] = {
41914,
41917,
},
["Evocazione: Spiriti d'Ombra Parassitici"] = {
41915,
},
["Cosmetic - Legion Ring Shield Lightning"] = {
41916,
},
["Cosmetic - Legion Ring Shield Explode"] = {
41918,
},
["Utilizzo Boccale della Festa della Birra Pieno"] = {
41921,
41943,
41944,
41945,
41946,
},
["Autotrappola"] = {
41922,
1216942,
1265925,
1284440,
1285179,
1285193,
1285452,
},
["Trasformazione del Boccale"] = {
41931,
},
["Carica Sfrenata"] = {
41939,
234446,
234451,
267408,
272732,
1240060,
1240108,
1240109,
1240114,
1241360,
1241361,
1241362,
1241363,
},
["Morso Lacerante"] = {
41940,
148136,
172139,
},
["Ripristina a Boccale"] = {
41942,
},
["Ossessione"] = {
41951,
111723,
111725,
118303,
118448,
118964,
120434,
120831,
120837,
120839,
122477,
125390,
125393,
125895,
125896,
129149,
132760,
132984,
133042,
133112,
133196,
133843,
136594,
137686,
137687,
138486,
139034,
140189,
140547,
141918,
142097,
142388,
142870,
143292,
143445,
143682,
143864,
144036,
146540,
146581,
147665,
147712,
148243,
149337,
150702,
152310,
153787,
154769,
154952,
155196,
155207,
156652,
156653,
156665,
157168,
157625,
157763,
158702,
159373,
167757,
172866,
173079,
173080,
174627,
176544,
177643,
178139,
186572,
186574,
187621,
197849,
197850,
198161,
198477,
199618,
199619,
200349,
201015,
202081,
202453,
202480,
203983,
204873,
205011,
205054,
206364,
207168,
208739,
210099,
213205,
213466,
216115,
217508,
218368,
218369,
224072,
224307,
224532,
225388,
226044,
226088,
227221,
229593,
234189,
238674,
239280,
239556,
241657,
243461,
243590,
243613,
244653,
244657,
244860,
245406,
253001,
254491,
255860,
256311,
257858,
262240,
262241,
262242,
262243,
262244,
262245,
264215,
264219,
267406,
269103,
269936,
270509,
272427,
272482,
275269,
275270,
276020,
277556,
285694,
285696,
285697,
285702,
285703,
285813,
286135,
286539,
286974,
287845,
288390,
288623,
289925,
291917,
296524,
299484,
304298,
305699,
306957,
307260,
308360,
309859,
314729,
315093,
315094,
318059,
318078,
318540,
319781,
320740,
326082,
326892,
327902,
330115,
330966,
330967,
331343,
337617,
340797,
340827,
343496,
350089,
357161,
360178,
374610,
376330,
401197,
401200,
412440,
425020,
428898,
428993,
439830,
439884,
439886,
440189,
442250,
442251,
445553,
445554,
446268,
446271,
455010,
461705,
464383,
464981,
465365,
465967,
465992,
466258,
466259,
472354,
472356,
472447,
1221638,
1234101,
1234102,
1243594,
1243601,
1246882,
1251698,
1251699,
1252046,
1252048,
1254112,
1254113,
1263339,
1263775,
1263788,
1265018,
1265820,
1277139,
1280470,
1282536,
1282941,
1283506,
1287696,
1291775,
1292782,
1292783,
1300704,
1300705,
1300723,
1302262,
1302295,
1302302,
1304433,
1304434,
1317528,
},
["Simon Game, Group Reward pre-spell , Apexis Summoning 1"] = {
41952,
},
["Luce Corrotta"] = {
41965,
184629,
},
["Veleno Debilitante"] = {
41978,
43133,
74121,
118316,
182717,
182720,
261921,
326092,
353107,
358447,
391833,
424614,
1283005,
1295123,
1318893,
},
["dd0"] = {
41980,
},
["Raggio di Dispersione degli Elekk"] = {
41985,
},
["Pugni della Furia"] = {
41989,
41990,
106853,
106854,
113656,
117418,
119014,
120086,
125958,
125960,
126648,
128634,
128635,
165143,
165144,
178345,
203854,
203856,
207376,
209180,
227381,
232055,
242000,
242003,
282293,
282299,
283773,
283778,
306655,
315940,
315941,
330898,
345714,
458575,
458576,
1251001,
1251115,
},
["Vomito"] = {
41995,
42364,
43327,
43391,
69525,
89632,
126126,
127883,
150247,
159144,
209545,
231305,
231308,
248934,
255051,
267607,
271174,
274104,
297982,
315850,
328963,
329078,
329139,
360092,
360093,
360448,
360449,
360450,
360451,
364906,
366086,
366087,
374765,
377966,
401232,
416143,
1219404,
},
["Marcatore Portata"] = {
41997,
56911,
},
["Rimozione Ombra di Morte"] = {
41999,
},
["Apexis Enlightenment (DND)"] = {
42004,
},
["Ebollizione del Sangue"] = {
42005,
50842,
55974,
65658,
92025,
172676,
184355,
190553,
282152,
290538,
316634,
331962,
},
["Comando del Cronista"] = {
42009,
394683,
},
["Doomguard Spawn (DND)"] = {
42010,
},
["Guida Canoa Tauren"] = {
42018,
64119,
},
["Simon Game - Visual - Game Tick Large"] = {
42019,
},
["Cura Spirituale"] = {
42025,
90361,
125629,
},
["Elementalista Linguamorta"] = {
42028,
},
["Vincolaspiriti Linguamorta"] = {
42029,
},
["Ondata Linguamorta B"] = {
42035,
},
["Incantesimo Portale: Rosso"] = {
42042,
},
["Incantesimo Portale: Viola"] = {
42043,
},
["Incantesimo Portale: Sacro"] = {
42044,
},
["Incantesimo Portale: Natura"] = {
42045,
199298,
},
["Incantesimo Portale: Gelo"] = {
42046,
},
["Stato Portale Arcano Boss"] = {
42047,
},
["Stato Portale Fuoco Boss"] = {
42048,
101580,
},
["Stato Portale Gelo Boss"] = {
42049,
},
["Stato Portale Natura Boss"] = {
42050,
},
["Stato Portale Sacro Boss"] = {
42051,
},
["Penetrazione Magica Migliorata 23"] = {
42056,
},
["Ottimo"] = {
42069,
468315,
},
["Ondata Linguamorta A"] = {
42073,
},
["Cavaliere Senza Testa - Fuoco"] = {
42074,
},
["Cavaliere Senza Testa - Visuale - Grande Fuoco"] = {
42075,
},
["Cavaliere Senza Testa - Diffondi Fuoco"] = {
42079,
},
["Cavaliere Senza Testa - Generazione Fuoco"] = {
42080,
},
["Furia delle Onde"] = {
42083,
42084,
},
["Cavaliere Senza Testa - Dimensione Fuoco"] = {
42091,
},
["Cavaliere Senza Testa - Generazione Fuoco, Dimensione"] = {
42096,
},
["Cavaliere Senza Testa - Aggiorna Dimensione"] = {
42112,
},
["Cavaliere Senza Testa - Spegni Fuoco (con Missile)"] = {
42114,
},
["Cavaliere Senza Testa - Crea Nodo Fuoco"] = {
42118,
},
["Visuale in Prima Persona"] = {
42129,
},
["Cavaliere Senza Testa - Accendi Fuoco"] = {
42132,
},
["Fanatico della Festa della Birra"] = {
42138,
},
["Cavaliere Senza Testa - Accendi Fuoco, Aura Periodica"] = {
42140,
},
["Cavaliere Senza Testa - Accendi Pista di Fuoco"] = {
42142,
},
["Cavaliere Senza Testa - Accendi Fuoco Bersaglio Test"] = {
42143,
},
["Cavaliere Senza Testa - Crea Secchio d'Acqua"] = {
42144,
},
["Visuale Soldato Zucca"] = {
42145,
},
["Brewfest Racing Ram Aura [DND]"] = {
42146,
},
["Attivatore Montone da Corsa della Festa della Birra"] = {
42149,
},
["Furgone della Festa della Birra"] = {
42150,
},
["Cavaliere Senza Testa - Test Tutti i Fuochi Spenti"] = {
42151,
},
["Scatto del Montone"] = {
42152,
},
["Cavaliere Senza Testa - Fuoco Debole"] = {
42154,
},
["Occhiali a Raggi X"] = {
42156,
43944,
54844,
},
["Montone - Trappola Lancio in Aria"] = {
42159,
},
["Montone - Trappola Rallentante"] = {
42160,
},
["Effetto della Trappola Rallentante del Montone"] = {
42161,
},
["Montone - Effetto Trappola Lancio in Aria"] = {
42165,
},
["Esplosione del Sangue Infetto"] = {
42166,
42167,
},
["Controllo dell'Abominio Decerebrato"] = {
42168,
},
["Polvere Riflettente"] = {
42169,
},
["Indicatore Indizio"] = {
42171,
},
["Evidence Marker Invis"] = {
42175,
},
["Cavaliere Senza Testa - Fuoco da Campo Invisibile, Crea"] = {
42176,
},
["Tamburi dell'Avvertimento"] = {
42177,
136838,
138163,
1237275,
},
["Cavaliere Senza Testa - Fuoco da Campo Invisibile, Cancella"] = {
42178,
},
["Evocazione: Avvistatori Amani'shi"] = {
42179,
42180,
42181,
42182,
42183,
},
["Pezzo di Controllo della Festa della Birra"] = {
42185,
},
["Silenzio Eterno"] = {
42201,
},
["Scoperto"] = {
42203,
1226632,
},
["Residuo dell'Eternità"] = {
42205,
},
["Protezione"] = {
42206,
53763,
74207,
74234,
123250,
123493,
123494,
123505,
130589,
130590,
130592,
154592,
182740,
197129,
198011,
221521,
221524,
221528,
223841,
226352,
345402,
361836,
387899,
406435,
},
["Quest - Plagued Blood Cosmetic + Stun"] = {
42217,
},
["Discovered (Sub)"] = {
42219,
},
["Pranzo per Kyle"] = {
42222,
},
["Cavaliere Senza Testa - Spegni Fuoco (Guardia)"] = {
42228,
},
["Cavaliere Senza Testa - Crea Secchio d'Acqua (Cosmetico)"] = {
42229,
},
["Cavaliere Senza Testa - Fuochi Spenti Aura Vittoria"] = {
42235,
},
["Headless Horseman - Quest Credit, 1"] = {
42242,
},
["Informato!"] = {
42246,
42734,
},
["Salsiccia della Festa della Birra A"] = {
42248,
},
["Salsiccia della Festa della Birra B"] = {
42249,
},
["Salsiccia della Festa della Birra C"] = {
42250,
},
["Salsiccia della Festa della Birra D"] = {
42251,
},
["Vittoria!"] = {
42265,
173881,
395888,
436266,
457584,
457585,
},
["Random Circumference Point Poison"] = {
42266,
42279,
},
["Random Circumference Point Bone"] = {
42267,
80703,
},
["Quest - Mindless Abomination Explosion FX Master"] = {
42268,
},
["Trappola dello Strillone della Festa della Birra B"] = {
42269,
},
["Trappola dello Strillone della Festa della Birra A"] = {
42271,
},
["Trappola dello Strillone della Festa della Birra C"] = {
42272,
},
["Headless Horseman - Fire, non-growing, onSpawn"] = {
42273,
},
["Random Circumference Point Bone 2"] = {
42274,
},
["Attrezzatura da Immersione Riparata"] = {
42275,
},
["Evocazione: Zucca"] = {
42277,
},
["Suicide, No Blood"] = {
42278,
},
["Ciclo di Vita della Zucca"] = {
42280,
},
["Germoglio"] = {
42281,
411225,
},
["Evocazione: Macerie"] = {
42282,
63633,
63634,
68190,
85115,
320807,
},
["Evocazione: Barile Galleggiante"] = {
42283,
},
["Germoglia Corpo"] = {
42285,
},
["Recupera Relitto"] = {
42287,
},
["Evocazione: Cassetta di Sicurezza Recuperata"] = {
42288,
},
["Evocazione: Scavaterra Pinnamota"] = {
42289,
},
["Headless Horseman - Summon Pumpkin, Pulse"] = {
42290,
},
["Headless Horseman - Pumpkin Life Cycle Death"] = {
42291,
},
["Monile PvP"] = {
42292,
65547,
97403,
97404,
97979,
283167,
},
["Headless Horseman - Pumpkin Aura"] = {
42294,
},
["Perlustrazione dell'Isola di Alcaz"] = {
42295,
},
["Trota Stufata"] = {
42296,
},
["Brewfest - Dark Iron Knockback"] = {
42299,
},
["Brewfest - Throw Mug"] = {
42300,
},
["Combina Appunti dei Totem Truce"] = {
42301,
},
["Gran Frittura del Pescatore"] = {
42302,
},
["Trota alla Mugnaia"] = {
42305,
},
["Brewfest - Wallop"] = {
42313,
42434,
},
["Carica Sollevante"] = {
42315,
},
["Alcaz Survey Credit"] = {
42316,
},
["Lancio Secchio"] = {
42321,
42340,
257171,
268448,
298791,
313251,
313252,
},
["Dai Secchio d'Acqua"] = {
42322,
},
["Apertura Gabbia di Zoccolo Nero"] = {
42323,
},
["Resa della Forza della Festa della Birra dei Ferroscuro"] = {
42324,
},
["Cattura Raptor"] = {
42325,
},
["Secchio d'Acqua"] = {
42336,
43646,
114591,
114594,
192335,
},
["Raptor Capture Credit"] = {
42337,
},
["Esca per Raptor"] = {
42338,
},
["Secchio Atterra"] = {
42339,
},
["Ritirata Ferroscuro"] = {
42341,
},
["Cosmetic - Flame Patch 0.5"] = {
42344,
},
["Cosmetic - Flame Patch"] = {
42345,
},
["Cosmetic - Flame Patch 2.0"] = {
42346,
},
["Cavaliere Senza Testa - Spegni Fuoco (Solo Spruzzo)"] = {
42348,
},
["Dai Secchio d'Acqua (Senza Missile)"] = {
42349,
},
["Lancio Teschio"] = {
42350,
42351,
42379,
211975,
255271,
261883,
271205,
276057,
280987,
334786,
1273036,
1291574,
},
["Lancio Teschio (Inizio)"] = {
42352,
},
["Cavaliere Senza Testa - Fumo"] = {
42355,
},
["Brucia Accampamento Corno Furente"] = {
42356,
},
["Raffica di Asce"] = {
42357,
42359,
53239,
53240,
},
["Fiamme della Nascita"] = {
42358,
42362,
52793,
},
["Fiamma della Nascita"] = {
42360,
52791,
52792,
},
["Forma Carro a Vapore di Dan"] = {
42363,
},
["Costume da Murloc"] = {
42365,
190824,
},
["Break the Blockade: Petrov's Cluster Bombs Instakill"] = {
42366,
},
["Esplosione di Terra"] = {
42373,
85766,
197688,
359041,
383754,
406871,
436179,
460449,
1242556,
1242587,
1242588,
},
["Sembianze dell'Orso"] = {
42377,
42594,
},
["Pirocombustione del Cavaliere"] = {
42381,
},
["Teschio Vudù"] = {
42383,
},
["Assalto Brutale"] = {
42384,
46393,
58460,
88188,
98507,
107567,
176152,
198259,
201139,
201141,
270295,
270986,
276712,
276717,
276720,
316981,
317383,
378847,
397014,
451364,
451365,
},
["Aura Perlustrazione Isola di Alcaz"] = {
42385,
},
["Forma Carro a Vapore di Dan (auto)"] = {
42387,
},
["Evocazione: Germoglio Scarlatto"] = {
42388,
},
["Deposita Corona"] = {
42390,
},
["Lancio Alcolico"] = {
42391,
},
["Brewfest - Attack Keg"] = {
42393,
},
["Evocazione: Cavaliere Senza Testa"] = {
42394,
},
["Sfregio Lacerante"] = {
42395,
},
["Headless Horseman Climax - Send Head"] = {
42399,
},
["Headless Horseman Climax - Head Lands"] = {
42400,
},
["Headless Horseman Climax - Return Head"] = {
42401,
},
["Headless Horseman Climax - Body Regen"] = {
42403,
},
["Uovo di Proto-Draco - Evocazione: Cucciolo di Proto-Draco"] = {
42404,
},
["Headless Horseman Climax - Command Return Head"] = {
42405,
},
["Esplosivi di Petrov"] = {
42406,
},
["Pranzo della Festa della Birra"] = {
42407,
},
["Headless Horseman Climax - Head Stun"] = {
42408,
},
["Headless Horseman Climax - Head Repositions"] = {
42409,
},
["Headless Horseman Climax - Command, Head Repositions"] = {
42410,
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
["Lancio Armato"] = {
42412,
},
["Headless Horseman Climax - Head Visual"] = {
42413,
},
["Brewfest - Create Portable Brewfest Keg"] = {
42414,
},
["Apexis Mob Faction Check"] = {
42415,
},
["Richiamo Spiriti"] = {
42418,
173254,
173255,
},
["Evocazione: Spirito Mazzapietra"] = {
42421,
},
["Evocazione: Manny"] = {
42422,
},
["Brewfest - Daily - Relay Race Accept - DND"] = {
42424,
},
["Creazione Collare di Draghetto Fatuo"] = {
42426,
},
["Earth Explosion, rumble visual"] = {
42427,
},
["Headless Horseman Climax - Head Is Dead"] = {
42428,
42566,
},
["Headless Horseman Climax - Body Death"] = {
42429,
},
["Timer dell'Urlo del Cavaliere Senza Testa"] = {
42432,
},
["Soffio di Fuoco di Alacalda"] = {
42433,
},
["Festa della Birra - Stordisci"] = {
42435,
},
["Bevi!"] = {
42436,
158535,
158584,
},
["Headless Horseman Climax - Enraged Visual"] = {
42438,
},
["Consumo di Birra Gratis"] = {
42440,
},
["Fuoco di Cannone dell'Attracco della Vendetta"] = {
42442,
43078,
43079,
},
["Bomba di Fuoco Scorticadraghi"] = {
42443,
},
["Fiammata della Bomba di Fuoco Scorticadraghi"] = {
42444,
},
["Brewfest - Dark Iron Signal"] = {
42448,
},
["Fiammata Scorticadraghi"] = {
42450,
42460,
},
["Pianta Totem Rubato"] = {
42452,
},
["Evocazione: Attaccante Ferroscuro"] = {
42453,
},
["Totem Rubato"] = {
42454,
},
["Captured Totem Test Credit"] = {
42455,
},
["Summon Blockade Explosion Smoke"] = {
42456,
},
["Blockade Explosion Bunny - Water"] = {
42457,
},
["Blockade Explosion Bunny - Fire"] = {
42458,
},
["Captured Totem Periodic"] = {
42464,
},
["Visuale Spirito"] = {
42466,
},
["Summon Blockade Explosion Fire"] = {
42467,
},
["Break the Blockade: Cannon (Cannonball Fire)"] = {
42468,
},
["Antico di Selvardente: Fuoco"] = {
42469,
},
["Antico di Selvardente: Fumo"] = {
42470,
},
["Lancio Bomba di Fuoco Scorticadraghi"] = {
42472,
42473,
42474,
42475,
},
["Guardia Protettiva"] = {
42478,
42479,
42481,
},
["Guardia Protettiva (Passivo)"] = {
42480,
},
["Canale della Melma"] = {
42483,
},
["Spegnimento Fiamme"] = {
42484,
65232,
74359,
103160,
169833,
243429,
419872,
420360,
},
["Fine Canalizzazione della Melma"] = {
42485,
},
["Ooze Channel Credit"] = {
42486,
},
["Folgora Melma se Energizzato"] = {
42489,
},
["Energizzato!"] = {
42490,
},
["Energized Periodic"] = {
42491,
},
["Lancio Energizzato"] = {
42492,
},
["Evocazione: Cucciolo di Dragofalco"] = {
42493,
},
["Ruggito Furioso"] = {
42496,
83710,
159479,
159748,
185350,
200929,
223007,
},
["Brewfest - Dark Iron - Go To New Target"] = {
42498,
},
["L70ETC Earthquake"] = {
42499,
},
["L70ETC Lightning Cloud"] = {
42500,
},
["L70ETC Rain of Fire"] = {
42501,
},
["Dardo d'Ombra (Copia)"] = {
42502,
},
["Headless Horseman Climax - Head: Pause"] = {
42504,
},
["L70ETC Flare Effect"] = {
42505,
},
["L70ETC Call Lightning OLD"] = {
42507,
},
["L70ETC Call Lightning"] = {
42510,
},
["Evocazione: Apparizione Irrequieta"] = {
42511,
},
["Witch Hill Information Credit"] = {
42512,
},
["Schiaccianima"] = {
42514,
},
["Raggio dello Jarl"] = {
42515,
},
["Raggio verso Zelfrax"] = {
42517,
},
["Brewfest - Create Complimentary Brewfest Sampler"] = {
42518,
},
["Evocazione: Combattente dell'Attracco della Vendetta"] = {
42519,
},
["Risucchio dello Spirito - Completato"] = {
42520,
},
["Accensione Torcia Sfatastrega"] = {
42521,
},
["Force Cast Blessed Vial Cleanup DND"] = {
43090,
},
["Brewfest - Throw Brewfest Mug Bounce"] = {
42522,
},
["Visuale Spora"] = {
42525,
},
["Critici in Mischia Migliorati 14"] = {
42528,
},
["Has Brewfest Mug"] = {
42533,
},
["Pupa della Festa della Birra Lancia un Boccale"] = {
42535,
},
["Brewfest Request Chick Chuck Mug"] = {
42536,
},
["Brewfest Request Chick Chuck Mug Aura"] = {
42537,
},
["Avvertimento"] = {
42539,
82052,
82851,
149814,
250221,
300694,
},
["Creazione Camuffamento"] = {
42540,
134731,
203449,
},
["Risucchio dello Spirito - In Corso"] = {
42542,
},
["Mantello dell'Oscurità"] = {
42546,
70188,
223896,
1250769,
1250770,
1250825,
},
["Headless Horseman Climax, Body Stage 1"] = {
42547,
},
["Headless Horseman Climax, Body Stage 2"] = {
42548,
},
["Headless Horseman Climax, Body Stage 3"] = {
42549,
},
["Brewfest - Dark Iron - Spawn AoE Small"] = {
42550,
},
["Evocazione: Missile Zucca"] = {
42552,
},
["Bandiera dei Reietti"] = {
42554,
},
["Headless Horseman Climax - Body Regen (removed on death)"] = {
42556,
},
["Cuore di Don Julio"] = {
42558,
},
["Prendi Veicolo"] = {
42560,
},
["Torcia Eterna"] = {
42564,
},
["Fossa di Fiamme"] = {
42565,
65778,
},
["Incinerate Blue Visual"] = {
42567,
},
["Budd - Lancia Fiala"] = {
42570,
},
["Cosmetic - Blue Flame Patch 1.0"] = {
42571,
},
["Headless Horseman Climax Ghost Visual"] = {
42575,
},
["Colpo di Cannone"] = {
42576,
42578,
68397,
69399,
69400,
70172,
70173,
72207,
89786,
93728,
93729,
93731,
93732,
102121,
102227,
102228,
111522,
111569,
113719,
125452,
130264,
130265,
130583,
132811,
132814,
141812,
142450,
142451,
142452,
142464,
143796,
143802,
146389,
146390,
146738,
149445,
149467,
151045,
153124,
154178,
164207,
171044,
171046,
171418,
171950,
171952,
173481,
173574,
173575,
175107,
175108,
175110,
175111,
177310,
177311,
178615,
178616,
180844,
180846,
228812,
228815,
230252,
243472,
243473,
249596,
251402,
254543,
255435,
255437,
255438,
255488,
256446,
256447,
256954,
258810,
258863,
258879,
258987,
260168,
260695,
261591,
261592,
261671,
261693,
261704,
262365,
262366,
263193,
263197,
263198,
263207,
263216,
263399,
263855,
263859,
263860,
263862,
265561,
265562,
267004,
267127,
267129,
267152,
267181,
267789,
268388,
268971,
271743,
271744,
271746,
272036,
272166,
272171,
274372,
274697,
274698,
275311,
275747,
276255,
277239,
279717,
279718,
280166,
280382,
280387,
280690,
280695,
282364,
283215,
283218,
283219,
283272,
283276,
283280,
285207,
285915,
285916,
285917,
285918,
285919,
286508,
286518,
286521,
286531,
294984,
295162,
295536,
295542,
295552,
295639,
295640,
299946,
299947,
300075,
302035,
302098,
302100,
314660,
314708,
352903,
352906,
352907,
363483,
398632,
403005,
430636,
430967,
435423,
435442,
435449,
435451,
457570,
458846,
471926,
472239,
472244,
1292607,
1292608,
1292618,
1292626,
1292628,
1298923,
},
["Tempesta di Energia"] = {
42577,
43983,
},
["Rabbia dell'Artiglio"] = {
42583,
43149,
43150,
1242090,
},
["Inizio Attacco Ferroscuro, Festaiolo Spaventato"] = {
42585,
},
["Cosmetic - Blue Flame Patch 2.0"] = {
42586,
},
["Fendente del Cavaliere"] = {
42587,
},
["Rosa di Kailee"] = {
42588,
},
["Sole Cremisi"] = {
42589,
},
["Stella Cadente"] = {
42590,
202445,
223679,
223694,
224484,
366211,
366213,
407003,
420236,
420237,
423017,
424580,
1246948,
1295133,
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
42596,
42598,
42609,
},
["Headless Horseman Climax, Head: Periodic"] = {
42603,
},
["Cosmetic - Blue Fireball to Random Target"] = {
42604,
},
["Fine Attacco Ferroscuro, Festaiolo Normale"] = {
42605,
},
["Sembianze dell'Aquila"] = {
42606,
},
["Sembianze della Lince"] = {
42607,
},
["Sembianze del Dragofalco"] = {
42608,
},
["Cosmetic - Blue Flame Patch 0.2"] = {
42610,
},
["Frammento Prismatico Piccolo"] = {
42615,
},
["Vertex Color Blu L1"] = {
42617,
},
["Evocazione: Elementale del Ghiaccio"] = {
42618,
},
["Mission: Eternal Flame: Bunny 01 Kill Credit"] = {
42632,
},
["Mission: Eternal Flame: Bunny 02 Kill Credit"] = {
42633,
},
["Mission: Eternal Flame: Bunny 03 Kill Credit"] = {
42634,
},
["Mission: Eternal Flame: Bunny 04 Kill Credit"] = {
42635,
},
["Headless Horseman - Conflagrate, Periodic Aura"] = {
42637,
},
["Headless Horseman - Conflagrate Target Test"] = {
42638,
},
["Colla di Pesce di Nat Pagle"] = {
42644,
},
["Brewfest - Dark Iron - Marching"] = {
42647,
},
["Armata dei Morti"] = {
42650,
42651,
45486,
45487,
45493,
45494,
49099,
49100,
61382,
61383,
67761,
67762,
183990,
183992,
183995,
205491,
221180,
233112,
245162,
280312,
280313,
280440,
280447,
357890,
357891,
362862,
391802,
418189,
1263406,
1263477,
1263478,
1263480,
1263481,
1276821,
1276823,
1276927,
},
["Trasformazione Scopa"] = {
42652,
},
["Cosmetic - Budd Nedreck - Throw Vial Rebound"] = {
42654,
},
["Brewfest - Dark Iron - Report Death"] = {
42655,
},
["Cosmetic - Zul'Jin Essence Spawn-in"] = {
42656,
},
["Cosmetic - Zul'Jin Event - Blue Smoke Flare"] = {
42657,
},
["Mordi!"] = {
42658,
42767,
42782,
43948,
322503,
333412,
},
["Cosmetic - Zul'Jin Essence"] = {
42659,
},
["Gavis Greyshield Credit"] = {
42660,
},
["Spallacci di Rabbiacciaio"] = {
42662,
},
["Evocazione: Trivella dei Ferroscuro"] = {
42665,
43561,
},
["The Shadow Vault: See Vaelen's Invisibility"] = {
42666,
},
["Scopa Volante"] = {
42667,
42673,
},
["Scopa Volante Rapida"] = {
42668,
42679,
},
["Sostituisci Attrezzatura da Immersione Riparata"] = {
42670,
},
["Holiday - Brewfest - Dark Iron Knockback Target Test"] = {
42674,
},
["Holiday - Brewfest - Dark Iron Knockback Aura"] = {
42676,
},
["Headless Horseman Attack - Victory Event"] = {
42682,
},
["Catena per Arma d'Adamantite"] = {
42687,
42688,
},
["Pace di Ogri'la"] = {
42691,
},
["Cosmetic - Zul'aman Climax - Skull Missile"] = {
42694,
},
["Holiday - Brewfest - Dark Iron Knock-down Power-up"] = {
42695,
},
["Maestro dell'Ubriacatura"] = {
42696,
},
["Danger! Explosive!: Ore Trap"] = {
42697,
},
["Decrepitezza"] = {
42702,
59397,
256890,
256895,
1257666,
1257680,
1257707,
},
["Dinamite Infallibile di Duranello"] = {
42703,
},
["Resurrezione del Flagello"] = {
42704,
42857,
42862,
42863,
},
["Cosmetic - Tiny Blue Fireball to Random Loc"] = {
42706,
},
["Bomba Incendiaria"] = {
42707,
217874,
217877,
217879,
256798,
},
["Ruggito Sbilanciante"] = {
42708,
59708,
64825,
64944,
185728,
256661,
454905,
},
["Cosmetic - Blue Flame Patch 0.5"] = {
42709,
},
["Teletrasporto da Acquemorte a Roccavento"] = {
42710,
},
["Teletrasporto da Roccavento a Acquemorte"] = {
42711,
},
["Summon Dark Iron Mug Power-Up"] = {
42712,
},
["Brewfest Request Chick Chuck Power-Up"] = {
42713,
},
["Evocazione: Tomba del Gelo"] = {
42714,
},
["Brewfest Chick Chuck Power-Up"] = {
42715,
},
["Self Root Forever (No Visual)"] = {
42716,
},
["Apparato Natatorio"] = {
42717,
},
["Cosmetic - Zul'aman Quest - Zul'jin Spirit Beam"] = {
42720,
},
["Send Them Packing: On Successful Dummy Spell Kill Credit"] = {
42721,
},
["Frantumazione Oscura"] = {
42723,
59709,
220115,
220116,
296718,
296733,
305612,
},
["Volantino Alterato"] = {
42725,
},
["Cosmetic - Immolation (Whole Body)"] = {
42726,
},
["Ruggito Tremendo"] = {
42728,
42729,
59734,
61485,
163771,
275671,
321104,
341886,
341887,
390115,
456835,
1222247,
},
["Assalto della Sofferenza"] = {
42730,
42739,
59735,
59736,
},
["Corazza Foderata del Predatore dell'Ombra"] = {
42731,
},
["Volantino A"] = {
42733,
},
["Runa della Protezione di Njord"] = {
42740,
59616,
},
["Pompato!"] = {
42741,
},
["Cosmetic - Zul'aman - Budd - Spirit Particles"] = {
42744,
},
["Spezzarmatura"] = {
42747,
52581,
63355,
64002,
76703,
121185,
196194,
275597,
277307,
357107,
357370,
1256561,
},
["Ascia dell'Ombra"] = {
42748,
42751,
59720,
},
["Pentola di Gumbo dei Goblin"] = {
42753,
},
["Creazione Dolcetti alla Zucca"] = {
42754,
},
["Gumbo dei Goblin"] = {
42755,
42760,
},
["Uccisione Razael"] = {
42756,
},
["Headless Horseman - Force Cast - Create Pumpkin Treats"] = {
42757,
},
["Brewfest - Dark Iron Attack - Keg Marker"] = {
42761,
},
["Creazione Gumbo dei Goblin"] = {
42762,
},
["Sedia da Pesca"] = {
42766,
},
["Rilascia Segugio Infetto"] = {
42769,
},
["Headless Horseman - Create Pumpkin Treats Aura"] = {
42774,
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
["Schiaffo Sonoro"] = {
42780,
57845,
59606,
},
["Mazzo superiore - Tigre Spettrale Cavalcabile"] = {
42781,
},
["Plaguehound Dummy"] = {
42785,
},
["Eco di Ymiron"] = {
42786,
43466,
},
["Nutrimento Segugio Infetto"] = {
42788,
},
["Ping Master"] = {
42789,
43393,
44159,
},
["Ammaliamento Segugio Infetto"] = {
42790,
},
["Bandiera Abbandonata di Recente"] = {
42792,
50326,
50327,
},
["Cremazione Cadavere"] = {
42793,
45474,
48974,
58515,
85555,
86601,
122523,
136711,
145949,
146516,
155298,
155377,
155379,
155731,
166401,
169811,
170933,
179801,
180071,
194065,
194067,
194068,
194069,
244037,
252452,
443881,
},
["Holiday - Brewfest - Random Mug Fling"] = {
42794,
},
["Morte Apparente di Ingvar"] = {
42795,
},
["Trasformazione di Ingvar"] = {
42796,
},
["Brewfest - Dark Iron - Get Active Number"] = {
42797,
},
["Brewfest - Dark Iron - Get Active Number Aura"] = {
42798,
},
["Uccisione Lyana"] = {
42799,
},
["Evocazione: Flusso di Vermi"] = {
42800,
},
["Marchio degli Illidari"] = {
42801,
},
["Queen Angerboda's On Reaction 2 Beam"] = {
42808,
},
["Queen Angerboda Soul Absorption"] = {
42809,
},
["Necrolord Cosmetic Purple Glow"] = {
42810,
},
["Teletrasporta Bersaglio"] = {
42811,
},
["Razzo Blu di Theramore"] = {
42813,
},
["Razzo Giallo di Theramore"] = {
42815,
},
["Razzo Viola di Theramore"] = {
42816,
},
["Corno dell'Invocatore dei Dragoni"] = {
42817,
},
["Headless Horseman - Wisp Flight Port"] = {
42818,
},
["Headless Horseman - Wisp Flight Missile"] = {
42821,
},
["Apertura Gabbia di Gjalerbron"] = {
42822,
},
["Headless Horseman - Wisp Invis"] = {
42823,
},
["Risultato: Rimpicciolimento"] = {
42824,
},
["Risultato: Divisione"] = {
42827,
},
["Risultato: Crescita ed Esplosione"] = {
42828,
},
["Fiamme Caotiche"] = {
42829,
249224,
253092,
254106,
},
["Risultato: Crescita"] = {
42830,
},
["Risultato: Rimpicciolito e Scomparso"] = {
42831,
},
["Apertura Grande Gabbia di Gjalerbron"] = {
42836,
},
["Totem dello Spirito (Fuoco)"] = {
42837,
},
["Totem dello Spirito (Acqua)"] = {
42838,
},
["Headless Horseman - Wisp Port to Horseman"] = {
42839,
},
["Minaccia Scorticadraghi"] = {
42864,
42865,
},
["Lancio Arpione Scorticadraghi"] = {
42870,
},
["Cosmetic - Drink Tankard"] = {
42871,
},
["Headless Horseman Climax - Summoning Rhyme"] = {
42878,
},
["Headless Horseman Climax - Summoning Rhyme Aura"] = {
42879,
},
["Cosmetic - Combat Attack 1H"] = {
42880,
44078,
1266199,
},
["Messaggio di Valguardia 001"] = {
42881,
},
["Messaggio di Valguardia 002"] = {
42882,
},
["Messaggio di Valguardia 003"] = {
42883,
},
["Messaggio di Valguardia 004"] = {
42884,
},
["Valgarde Broadcast 004-1"] = {
42885,
},
["Valgarde Broadcast 004-2"] = {
42886,
},
["Valgarde Broadcast 004-3"] = {
42887,
},
["Valgarde Broadcast 004-4"] = {
42888,
},
["Cosmetic - Combat Attack 2H"] = {
42889,
},
["Cosmetic - Combat Knockdown Foe"] = {
42895,
},
["Cosmetic - Combat Whirlwind"] = {
42901,
},
["Cosmetic - Combat Attack Offhand"] = {
42902,
},
["Cosmetic - Combat Special Attack 1H"] = {
42903,
44079,
88124,
},
["Cosmetic - Combat Special Attack 2H (Whirlwind SFX)"] = {
42904,
},
["Tiro Distorto"] = {
42905,
},
["Cosmetic - Combat Shield Block"] = {
42906,
},
["Cosmetic - Combat Shield Bash"] = {
42907,
},
["Cosmetic - Combat Kick"] = {
42908,
80930,
124287,
},
["Headless Horseman Climax - Summoning Rhyme, Shake, Medium"] = {
42909,
},
["Headless Horseman Climax - Summoning Rhyme, Shake, Small"] = {
42910,
},
["Evocazione: Banshee"] = {
42912,
283782,
397479,
397480,
421088,
421089,
421091,
421092,
421093,
421094,
},
["In sella!"] = {
42924,
75275,
},
["Montone Irascibile"] = {
42936,
},
["Blocco Messaggio di Valguardia"] = {
42948,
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
236768,
428908,
},
["Cosmetic - Combat Knockdown Self"] = {
42963,
79304,
1244554,
},
["Mal di Pancia"] = {
42966,
43049,
114448,
217869,
217870,
},
["Rimozione Arpione Scorticadraghi"] = {
42968,
},
["Dissipazione Esplosione"] = {
42969,
},
["Headless Horseman - Burning (Cosmetic)"] = {
42971,
},
["Carnefice"] = {
42974,
42976,
187431,
372261,
445584,
},
["Teletrasporto del Principe Vampiro"] = {
42982,
},
["Evocazione: Guerriero di Valguardia"] = {
42984,
},
["Montone - Trotto"] = {
42992,
},
["Montone - Piccolo Galoppo"] = {
42993,
},
["Montone - Galoppo"] = {
42994,
},
["Prigioniero di Valguardia Libero"] = {
43006,
},
["Despawn Self"] = {
43014,
168169,
168649,
},
["Evocazione: Mago di Valguardia"] = {
43028,
},
["Evocazione: Sacerdote di Valguardia"] = {
43030,
},
["Evocazione: Paladino di Valguardia"] = {
43032,
},
["Dardo Oscuro di Gelo"] = {
43033,
},
["Headless Horseman - Wisp Escape Missile"] = {
43034,
},
["Dardo Oscuro di Gelo - Gelo"] = {
43035,
},
["Smembramento Cadavere"] = {
43036,
},
["Terribile, Ma Necessario: Uccisione"] = {
43037,
},
["Fregio del Comando di Guardia dell'Ovest"] = {
43042,
},
["Cannocchiale"] = {
43051,
80676,
80681,
83847,
104945,
130432,
133716,
141528,
146005,
155411,
156009,
156011,
159494,
172660,
202133,
220252,
268438,
275706,
277884,
288062,
372457,
396292,
401431,
401432,
401536,
},
["Fatica del Montone"] = {
43052,
},
["Espulsione dell'Anima Vampira"] = {
43053,
},
["Canalizzazione Espulsione Anima Vampira"] = {
43054,
},
["Recupero dell'Anima Vampira"] = {
43055,
},
["Canalizzazione Recupero dell'Anima Vampira"] = {
43056,
},
["Burn Skorn, Burn!: NW Kill Credit"] = {
43058,
},
["Terribile, Ma Necessario: Vrykul su Smembramento"] = {
43059,
},
["Occhi dell'Aquila"] = {
43060,
376185,
1236700,
1236701,
},
["Burn Skorn, Burn!: NE Kill Credit"] = {
43061,
},
["Burn Skorn, Burn!: SW Kill Credit"] = {
43063,
},
["Eyes of the Eagle: Player Force Cast"] = {
43064,
},
["Burn Skorn, Burn!: Barracks Kill Credit"] = {
43065,
},
["Towers of Certain Doom: NW Kill Credit"] = {
43067,
},
["Effetto Fumogeno del Sergente"] = {
43068,
},
["Towers of Certain Doom: Skorn Cannonfire"] = {
43069,
},
["Invisibilità della Val'kyr Tipo 1"] = {
43070,
},
["Invisibilità della Val'kyr Tipo 1 (Individua)"] = {
43071,
},
["Towers of Certain Doom: Tower Caster Instakill"] = {
43072,
},
["Bersaglio di Prova del Boccale"] = {
43073,
43126,
},
["Trasporto per Ventolesto"] = {
43074,
},
["Giudizio delle Val'kyr"] = {
43075,
},
["Marchia Cannone"] = {
43076,
},
["Towers of Certain Doom: E Kill Credit"] = {
43077,
},
["Quest - Howling Fjord - Guide Our Sights - FX Master"] = {
43080,
},
["Random Circumference Point Cannon Part 01"] = {
43081,
},
["Random Circumference Point Cannon Part 02"] = {
43082,
},
["Prestito Cannocchiale"] = {
43084,
43103,
},
["Cosmetic - Ready Spell Directed State (Frost)"] = {
43085,
},
["Towers of Certain Doom: SW Kill Credit"] = {
43086,
},
["Towers of Certain Doom: SE Kill Credit"] = {
43087,
},
["Rotolo dell'Ascesa Vrykul"] = {
43089,
},
["Stop the Ascension!: Summon Halfdan's Soul"] = {
43091,
},
["Stop the Ascension!: Halfdan's Soul Destruction"] = {
43092,
},
["Lancio Atroce"] = {
43093,
},
["Valgarde Prisoner Credit"] = {
43094,
},
["Paralisi Progressiva"] = {
43095,
},
["Evocazione: Tutti i Personaggi"] = {
43096,
43097,
},
["Teletrasporto: Centro"] = {
43098,
185454,
187744,
411860,
},
["Headless Horseman Climax - Command, Head Requests Body"] = {
43101,
},
["Emblema degli Zoccolo Artico"] = {
43102,
},
["Ferita Profonda"] = {
43104,
270488,
278733,
311744,
314568,
320965,
1294936,
},
["Headless Horseman Climax - Body Regen (confuse only - removed on death)"] = {
43105,
},
["Effetto Fumogeno del Guerriero"] = {
43106,
},
["Ossa Rotte"] = {
43108,
62354,
62356,
149537,
157354,
170650,
170652,
170658,
171799,
338200,
345128,
},
["Evocazione: Lupo Spirituale"] = {
43110,
147071,
147794,
154438,
},
["Headless Horseman Climax - Command, Body Tells Body to Move"] = {
43111,
},
["Muro di Fuoco"] = {
43113,
43114,
91328,
91329,
91337,
91397,
91398,
123961,
128517,
128518,
128540,
128541,
128542,
128543,
132661,
132662,
132663,
132664,
132665,
132666,
413891,
413892,
413893,
413894,
463487,
463488,
463489,
463490,
463492,
},
["Fiala di Piaga"] = {
43115,
},
["Turbine del Cavaliere"] = {
43116,
43118,
},
["Ciclone Piumato"] = {
43120,
97835,
},
["Tempesta"] = {
43121,
119875,
136799,
136812,
136826,
156515,
156840,
156841,
179417,
179514,
183084,
188369,
192234,
196870,
196871,
199920,
199948,
200198,
210770,
210774,
210822,
210838,
272331,
274435,
274437,
274438,
286452,
286453,
343516,
343517,
343520,
343522,
343533,
343732,
343733,
344429,
345898,
386024,
386025,
396249,
396250,
396251,
418784,
452201,
454009,
454015,
466921,
466931,
466940,
466947,
466950,
1218182,
1218183,
1223147,
1241106,
1287059,
1287072,
1287073,
1287078,
1287083,
1307324,
},
["Operation: Skornful Wrath: Create Insignia"] = {
43122,
},
["Skorn Must Fall!: Create Token"] = {
43123,
},
["Furto della Vita"] = {
43124,
43125,
},
["Carica del Raptor"] = {
43128,
},
["Headless Horseman - Speaks"] = {
43129,
},
["Viticci Striscianti"] = {
43130,
},
["Viticci Persistenti"] = {
43131,
},
["Getto di Veleno"] = {
43132,
297477,
446700,
458814,
1221714,
1299902,
1300044,
1300107,
1300147,
},
["Genera Ragnetti"] = {
43134,
},
["Melma Ribollente"] = {
43135,
201716,
201949,
201950,
223710,
223712,
223714,
223716,
223718,
320113,
320115,
334579,
341593,
341595,
343999,
344000,
427449,
427559,
},
["Test at Sea Taxi"] = {
43136,
},
["North Fleet Reservist Kill Credit"] = {
43138,
},
["Apparente e Annegato"] = {
43141,
66419,
},
["Trasfigurazione"] = {
43142,
43573,
44054,
},
["Trasformazione di Halazzi"] = {
43143,
43145,
43271,
43272,
43293,
43311,
43615,
},
["Eyes of the Eagle: Send Event to Talonshrike"] = {
43146,
},
["Visuale Piuma"] = {
43147,
},
["Headless Horseman - Fire Size BIG"] = {
43148,
},
["Necrosignore: Raggio Viola"] = {
43151,
},
["Scatto della Lince"] = {
43152,
43153,
120699,
},
["Protettore del Barilotto della Festa della Birra"] = {
43156,
},
["Contenitore della Piaga di Falciaspettri"] = {
43157,
},
["Ha l'Archibugio per Tiro al Bersaglio"] = {
43158,
},
["Infusione dell'Anima"] = {
43159,
167752,
167770,
171378,
234141,
317103,
317104,
325665,
329184,
339232,
339243,
339244,
339281,
345805,
345806,
345807,
348407,
348412,
348413,
348414,
348415,
},
["Green Eggs and Whelps: Summon Plagued Proto-Whelp"] = {
43160,
},
["Particelle Spiritiche (Verdi - Torso)"] = {
43161,
},
["Visuale Impatto Elementale Veleno"] = {
43166,
},
["Redenzione Protettore del Barilotto della Festa della Birra"] = {
43168,
},
["Presenza dello Scorticadraghi"] = {
43170,
43171,
},
["Carne Infetta di Falciaspettri"] = {
43172,
},
["Draconis Gastritis: Kill Credit"] = {
43174,
},
["Draconis Gastritis: Script Effect to Master"] = {
43175,
},
["Stomaco in Subbuglio"] = {
43176,
87352,
346115,
1290109,
},
["Draconis Gastritis: Proto-Drake Vomit Effect"] = {
43177,
},
["Headless Horseman - Burning (Cosmetic), Base"] = {
43184,
},
["Prova Corno"] = {
43189,
},
["Apertura Gabbia di Oluf"] = {
43190,
},
["Ulf Credit"] = {
43191,
},
["Oric Credit"] = {
43192,
},
["Gunnar Credit"] = {
43193,
},
["Decomponi"] = {
43200,
43201,
},
["Luce Brillante"] = {
43202,
43203,
43235,
182104,
260475,
321136,
327510,
442168,
},
["Redenzione Protettore del Barilotto della Festa della Birra (Forza)"] = {
43206,
},
["Turbinio Fiammeggiante"] = {
43208,
43213,
44090,
166085,
198607,
198608,
396856,
},
["Piazzamento Carne di Montone"] = {
43209,
},
["Archibugio per Tiro al Bersaglio"] = {
43210,
43211,
},
["Combina Carne di Montone"] = {
43214,
},
["Pilastro di Fuoco"] = {
43216,
43218,
151601,
151602,
},
["Invisibilità di Ares"] = {
43221,
43222,
43229,
},
["Benedizione Superiore dei Re"] = {
43223,
},
["Servitore della Luce"] = {
43227,
},
["Guidato dal Giurato QC"] = {
43228,
},
["Servitor Aggro Aura"] = {
43230,
43231,
},
["Evocazione: Segugio Infetto Braccatore"] = {
43232,
},
["Brucia Struttura"] = {
43233,
},
["Evocazione: Worg Furtivo"] = {
43237,
},
["Sparizione Creatura Catturata"] = {
43239,
},
["Dissoluzione di Massa - Cosmetico"] = {
43241,
},
["Headless Horseman - Create Water Bucket, Barrel Splash"] = {
43244,
},
["Ruggito Sorprendente"] = {
43249,
53048,
},
["Zul'aman - Rottura Cassa"] = {
43255,
},
["Raffica della Lince"] = {
43256,
43257,
43290,
97922,
},
["Cosmetic - Zul'aman - Dust Cloud"] = {
43258,
},
["Brewfest  - Barker Bunny 1"] = {
43259,
},
["Brewfest  - Barker Bunny 2"] = {
43260,
},
["Brewfest  - Barker Bunny 3"] = {
43261,
},
["Brewfest  - Barker Bunny 4"] = {
43262,
},
["Provocazione del Ghoul"] = {
43263,
},
["Provocazione Periodica"] = {
43264,
319545,
},
["Gjalerbron Warrior: Mount Speed 100%"] = {
43266,
},
["Evocazione: Gigante della Pietra"] = {
43269,
},
["Vincola Gigante della Pietra"] = {
43270,
},
["Scendi dall'Orso"] = {
43274,
},
["Evocazione: Piccole Vedove Cupe"] = {
43275,
},
["Evocazione: Pipistrello Morsoscuro"] = {
43276,
},
["Evocazione: Worg Zannasangue"] = {
43277,
43542,
},
["Evocazione: Lanciarune di Gjalerbron"] = {
43278,
},
["Evocazione: Guardiasonno di Gjalerbron"] = {
43279,
},
["Evocazione: Guerriero di Gjalerbron"] = {
43280,
},
["Evocazione: Orrore Putrido"] = {
43281,
},
["Evocazione: Berserker Geloskorn"] = {
43282,
},
["Evocazione: Carpentiere Geloskorn"] = {
43283,
},
["Evocazione: Membro della Tribù Geloskorn"] = {
43284,
},
["Evocazione: Oracolo Geloskorn"] = {
43285,
},
["Usa Segaossa di Grick"] = {
43286,
},
["Rivenwood Captives: Player On Quest"] = {
43287,
},
["Rivenwood Captives: Player Not On Quest"] = {
43288,
},
["Evocazione: Esploratore Liberato di Brumavoce"] = {
43289,
},
["Lancio Bottiglia"] = {
43291,
51661,
68552,
262164,
317675,
317676,
382038,
1215825,
1215826,
1215828,
1215829,
},
["Fallen Combatant Credit"] = {
43297,
},
["Centro!"] = {
43300,
62173,
65591,
},
["Headless Horseman Climax - Heal Body"] = {
43306,
},
["Scare the Guano Out of Them!: Summon Darkclaw Guano"] = {
43307,
},
["Trova Pesci"] = {
43308,
1306122,
},
["Livello Montone - Neutrale"] = {
43310,
},
["Elemental Prison (Cosmetic)"] = {
43312,
},
["Indicatore del Bersaglio"] = {
43313,
45723,
46901,
},
["Scare the Guano Out of Them!: Firecracker Visual"] = {
43314,
},
["Insulto per Vrykul"] = {
43315,
},
["Windwarden Channeling"] = {
43320,
},
["Risata del Bambino Umano"] = {
43321,
},
["Set Malacrass Adds"] = {
43322,
},
["Pianto del Bambino Umano"] = {
43323,
},
["Risata del Bambino Orco"] = {
43324,
},
["Arpione di Oluf"] = {
43325,
48282,
},
["Lascia Antico Cifrario"] = {
43326,
},
["Cosmetic - Stun"] = {
43328,
},
["Evocazione: Anima Elementale"] = {
43329,
},
["Evocazione: Destinazione dell'Anima"] = {
43331,
},
["Montone Esausto"] = {
43332,
},
["Tiro della Piaga"] = {
43333,
44005,
72205,
194430,
341775,
},
["Sovrintendente del Giudizio delle Val'kyr"] = {
43334,
},
["Pendente di Lurielle"] = {
43340,
49624,
},
["Fjord Sprite Redemption Credit"] = {
43341,
},
["Pioggia di Dolcetti"] = {
43344,
},
["[DND] Brewfest - Quest - Speed Bunny Green"] = {
43345,
},
["[DND] Brewfest - Quest - Speed Bunny Yellow"] = {
43346,
},
["[DND] Brewfest - Quest - Speed Bunny Red"] = {
43347,
},
["Colpo di Testa"] = {
43348,
},
["Anima Purificante"] = {
43351,
},
["Nucleo di Ghiaccio Incantato"] = {
43354,
},
["Vertex Color Grigio"] = {
43355,
77131,
},
["Spazzata Ferina"] = {
43357,
191153,
202045,
440143,
},
["Richiamo della Bestia"] = {
43359,
136483,
136776,
137428,
270987,
},
["Righello"] = {
43363,
},
["The Cleansing: Shrine Cast"] = {
43365,
},
["Animazione Magica Personalizzata Vrykul"] = {
43366,
43367,
},
["Fascio della Fune"] = {
43368,
43785,
43834,
46674,
63413,
63605,
66206,
70153,
72664,
73113,
75221,
84167,
84168,
84171,
84172,
87490,
96190,
104884,
115048,
146113,
146126,
150725,
152312,
152315,
152316,
152317,
152876,
155760,
163315,
163610,
163611,
172527,
172528,
172551,
185355,
185356,
194305,
198194,
220958,
226884,
228846,
234103,
234112,
302230,
308574,
311829,
337285,
370168,
383663,
383673,
405398,
445314,
446742,
449148,
453241,
453280,
460129,
460130,
1237260,
},
["Travestimento da Worg"] = {
43369,
68347,
},
["Provocazione di Gorth"] = {
43370,
},
["Uccisione Bjorn"] = {
43371,
},
["Riempimento Bottiglia"] = {
43373,
43973,
},
["Miscela Sangue"] = {
43374,
43972,
},
["Miscela Sangue Vrykul"] = {
43375,
},
["Miscela Fallita"] = {
43376,
43378,
43970,
},
["Miscela Riuscita"] = {
43377,
},
["The Cleansing: Create Worg Disguise"] = {
43379,
},
["Mission: Pack Retrieval: Create Apothecary's Pack"] = {
43380,
},
["Spruzzo Pestilenziale"] = {
43381,
54495,
174593,
},
["Dardi Spirituali"] = {
43382,
43383,
139004,
139005,
140288,
140289,
245384,
245385,
259128,
},
["Spray Credit"] = {
43384,
},
["Plagued Vrykul Dummy"] = {
43385,
},
["Intruglio Speciale di Peppy"] = {
43386,
},
["Evocazione: Barbo del Nord"] = {
43387,
},
["Evocazione: Spia Reietta"] = {
43389,
},
["Evocazione: Morsicatore di Caldemere"] = {
43390,
},
["Assembla Abominio"] = {
43392,
},
["Invisibilità Bersaglio"] = {
43396,
45720,
},
["Bersaglio Individua Invisibilità"] = {
43398,
45725,
},
["Plagued Vrykul Force Credit"] = {
43399,
},
["Plagued Vrykul Explode Credit"] = {
43400,
},
["Cosmetic - Blood Explosion Green - Large"] = {
43401,
},
["Bombe di Precisione di Battiori"] = {
43403,
},
["Mission: Plague This!: Orehammer's Precision Bombs Dummy"] = {
43404,
},
["Aspetto PNG Parlante - Elfa del Sangue Femmina, Veglia delle Ombre"] = {
43405,
},
["Aspetto PNG Parlante - Elfo del Sangue Maschio, Veglia delle Ombre"] = {
43406,
},
["Taglio Netto"] = {
43410,
129636,
129859,
224667,
260716,
260717,
279039,
284232,
321874,
332836,
429910,
},
["Tiro a Segno!"] = {
43411,
43469,
43470,
43471,
},
["Cosmetic - Explosive Charge w AOE Knockback"] = {
43418,
},
["Mission: Plague This!: Kill Credit"] = {
43419,
},
["Paralizzato"] = {
43437,
129553,
133309,
163568,
213443,
444018,
},
["Anatema della Rovina"] = {
43439,
},
["Successo al Tutorial del Tiro a Segno"] = {
43445,
},
["Effetto di Trappola Esplosiva"] = {
43446,
80595,
128961,
},
["Trappola di Serpi"] = {
43449,
43485,
45145,
57879,
80004,
80007,
128952,
128960,
},
["Brewfest - apple trap - friendly DND"] = {
43450,
},
["Cosmetic - Small White Smoke Flare"] = {
43452,
},
["Difesa delle Rune"] = {
43453,
},
["Attacco Quasi Superpotente"] = {
43456,
},
["Proiettile d'Energia"] = {
43457,
137057,
137212,
},
["Segreti di Cranio del Drago"] = {
43458,
},
["Rag Doll Visual"] = {
43463,
},
["Cosmetic - White Smoke"] = {
43467,
94423,
122100,
},
["Segreti di Nifflevar"] = {
43468,
},
["Successo Facile al Tiro a Segno"] = {
43472,
},
["Successo Medio al Tiro a Segno"] = {
43473,
},
["Successo Difficile al Tiro a Segno"] = {
43474,
},
["Completamento Missione Giornaliera nella Valle d'Alterac"] = {
43475,
69160,
69501,
},
["Completamento Missione Giornaliera nell'Occhio del Ciclone"] = {
43477,
69156,
},
["Completamento Missione Giornaliera nella Forra dei Cantaguerra"] = {
43483,
69158,
69496,
69497,
69498,
},
["Completamento Missione Giornaliera nel Bacino d'Arathi"] = {
43484,
69153,
69499,
69500,
},
["Evocazione: Guerrieri Amani'shi"] = {
43486,
},
["Evocazione: Aquila Amani"] = {
43487,
},
["Ira del Re dei Lich"] = {
43488,
50156,
},
["Presa del Re dei Lich"] = {
43489,
},
["Creazione Libro delle Rune"] = {
43490,
},
["Brewfest - apple trap - Unfriendly DND"] = {
43492,
},
["Talasite Stabile"] = {
43493,
},
["Teletrasporto: Zul'aman"] = {
43495,
44985,
},
["Torre dello Zeppelin Teletrasporto per Sepulcra"] = {
43496,
},
["BG Reinforcements - OnDeath Proc Aura"] = {
43504,
},
["Morbo Pestilenziale"] = {
43505,
43506,
},
["Magia Corrotta"] = {
43507,
43508,
330920,
},
["Forza Congeda Segugio Infetto"] = {
43511,
},
["Cosmetic - Ashli's Fireball"] = {
43515,
},
["Cosmetic - Ashli's Fireball 01"] = {
43520,
},
["Creazione Runa Oscura"] = {
43521,
},
["Cosmetic - Ashli's Fireball 02"] = {
43525,
},
["Murdis Channel"] = {
43531,
},
["Brewfest - Daily - Relay Race - Force - Summon Ram"] = {
43533,
},
["Lavorando per l'Uomo"] = {
43534,
},
["Relay Race - Delivered Package - DND"] = {
43535,
},
["Risveglio Spora"] = {
43539,
},
["Cosmetic - Pillar of Fire"] = {
43541,
},
["Lancio Ghiaccio"] = {
43543,
56099,
219803,
275659,
1294649,
1294651,
1294653,
},
["Globo Runico"] = {
43546,
},
["Spada Lunga di Rame Pesante"] = {
43549,
},
["Cosmetic - Zul'aman - Jar Explosion"] = {
43552,
},
["Evocazione: Crescita d'Edera"] = {
43554,
43555,
},
["Maledizione di Mausolea"] = {
43556,
},
["Collera di Gjalerbron"] = {
43560,
},
["Generazione Trivella"] = {
43563,
267935,
},
["Captive Stone Giant Kill Credit"] = {
43564,
},
["Runa del Comando"] = {
43565,
49859,
},
["Evocazione: Gigante Ammaliato"] = {
43566,
},
["Attivatore Evocazione: Gigante"] = {
43567,
},
["Assalto del Gelo"] = {
43568,
49143,
60951,
66047,
79895,
172742,
213793,
222026,
261211,
283527,
283528,
284226,
303409,
321633,
325464,
330736,
400515,
1305700,
1305762,
},
["Stato Gelo"] = {
43570,
325847,
},
["Send Them Packing: On /Raise Emote Dummy to Player"] = {
43572,
},
["Vuoto"] = {
43589,
132976,
170969,
211657,
244624,
286449,
286451,
294152,
325967,
450007,
453620,
1223198,
1232175,
1241892,
1244253,
1244254,
1244291,
1244296,
1244319,
1245052,
1253220,
},
["Gemito Psichico"] = {
43590,
420027,
420030,
},
["Sguardo Freddo"] = {
43593,
43594,
43613,
},
["Detonazione Ventosa"] = {
43620,
77500,
85480,
85483,
86193,
87923,
89972,
93106,
115418,
124966,
124981,
127947,
131534,
138698,
164888,
173906,
251333,
251335,
370141,
370144,
371565,
392318,
393804,
396802,
397329,
436180,
443345,
471594,
1255922,
1255923,
1255925,
1255926,
},
["Disfacimento Statico"] = {
43622,
44008,
61911,
61912,
63494,
63495,
64641,
1275864,
},
["Aspetto PNG Parlante - Draenei Femmina, Veglia delle Ombre"] = {
43623,
},
["Aspetto PNG Parlante - Draenei Maschio, Veglia delle Ombre"] = {
43625,
},
["Aspetto PNG Parlante - Nana Femmina, Veglia delle Ombre"] = {
43626,
},
["Aspetto PNG Parlante - Nano Maschio, Veglia delle Ombre"] = {
43627,
},
["Aspetto PNG Parlante - Gnoma Femmina, Veglia delle Ombre"] = {
43628,
},
["Aspetto PNG Parlante - Gnomo Maschio, Veglia delle Ombre"] = {
43629,
},
["Aspetto PNG Parlante - Goblin Femmina, Veglia delle Ombre"] = {
43630,
},
["Aspetto PNG Parlante - Goblin Maschio, Veglia delle Ombre"] = {
43631,
},
["Aspetto PNG Parlante - Umana Femmina, Veglia delle Ombre"] = {
43632,
},
["Aspetto PNG Parlante - Umano Maschio, Veglia delle Ombre"] = {
43633,
},
["Aspetto PNG Parlante - Elfa della Notte Femmina, Veglia delle Ombre"] = {
43634,
},
["Aspetto PNG Parlante - Elfo della Notte Maschio, Veglia delle Ombre"] = {
43635,
},
["Aspetto PNG Parlante - Orchessa Femmina, Veglia delle Ombre"] = {
43636,
},
["Aspetto PNG Parlante - Orco Maschio, Veglia delle Ombre"] = {
43637,
},
["Aspetto PNG Parlante - Tauren Femmina, Veglia delle Ombre"] = {
43638,
},
["Aspetto PNG Parlante - Tauren Maschio, Veglia delle Ombre"] = {
43639,
},
["Aspetto PNG Parlante - Troll Femmina, Veglia delle Ombre"] = {
43640,
},
["Aspetto PNG Parlante - Troll Maschio, Veglia delle Ombre"] = {
43641,
},
["Aspetto PNG Parlante - Non Morta Femmina, Veglia delle Ombre"] = {
43642,
},
["Aspetto PNG Parlante - Non Morto Maschio, Veglia delle Ombre"] = {
43643,
},
["Cosmetic - Spear Throw"] = {
43647,
},
["Tempesta Elettrica"] = {
43648,
43657,
44007,
137300,
137301,
162653,
162657,
162663,
212867,
212872,
212877,
212884,
212885,
384620,
384628,
384644,
394974,
1216443,
1216446,
1225207,
1262566,
1275868,
1286001,
},
["Indebolimento Anima"] = {
43650,
208165,
1253842,
1253844,
},
["Arco del Sovraccarico Elettrico"] = {
43652,
},
["Arco Elettrico"] = {
43653,
43654,
43655,
43656,
43659,
},
["Impulso del Sovraccarico Elettrico"] = {
43658,
},
["Brewfest - Throw Keg - DND"] = {
43660,
},
["Brewfest - Throw Keg - Player - DND"] = {
43662,
},
["Brewfest - Daily - Relay Race - Player - Turn In - DND"] = {
43663,
},
["Marchio Empio"] = {
43664,
},
["Disattivazione Rune"] = {
43666,
235052,
278035,
402881,
},
["Holiday - Brewfest - Dark Iron - Get Region - Spawn"] = {
43668,
},
["Holiday - Brewfest - Dark Iron - Get Region - Is ORG"] = {
43669,
},
["Holiday - Brewfest - Dark Iron - Get Region - Is IF"] = {
43670,
},
["Utilizzo Veicolo"] = {
43671,
43695,
47020,
47084,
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
61421,
61791,
63112,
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
76546,
77419,
77901,
78360,
78667,
78739,
78749,
78752,
78759,
78760,
78762,
78764,
83910,
84361,
84436,
84495,
84499,
84896,
85380,
86826,
87088,
87171,
87338,
87716,
87749,
88066,
88360,
89397,
89731,
89743,
93970,
94507,
94586,
94587,
94654,
94672,
94996,
95727,
95733,
96160,
96209,
96812,
98297,
98360,
98509,
98691,
98750,
98843,
98853,
99099,
99372,
99421,
99444,
101905,
101906,
102717,
103030,
106287,
107049,
107123,
108699,
110257,
113336,
114046,
115019,
115560,
115631,
119940,
120059,
121302,
127740,
127827,
129862,
130210,
130811,
132618,
134145,
137253,
137338,
144706,
144707,
144781,
148764,
149494,
153154,
153749,
154608,
155700,
160488,
161545,
161567,
161571,
162738,
163906,
164314,
164848,
173372,
173426,
173437,
178671,
178677,
178807,
183363,
183944,
183982,
184568,
188403,
188424,
188533,
188718,
188730,
190262,
190316,
192056,
192550,
193555,
198178,
204749,
205064,
207433,
211025,
211702,
213173,
215636,
215637,
218009,
218573,
224773,
224979,
225192,
225451,
226759,
227140,
227274,
229435,
232721,
234082,
240676,
243683,
245830,
248547,
250616,
250637,
250673,
251347,
252149,
253291,
253301,
253312,
253313,
253314,
254301,
254304,
254333,
254334,
254379,
254381,
256857,
256881,
256929,
257799,
257816,
260342,
261371,
261381,
263610,
263670,
263671,
264320,
264321,
264323,
266183,
266204,
268221,
268394,
268757,
270231,
270272,
270273,
272858,
272962,
273368,
275076,
275201,
275701,
278246,
279440,
279845,
279949,
280294,
280929,
280930,
280945,
280946,
280947,
280948,
280949,
280950,
280951,
280952,
280953,
280954,
280955,
280956,
280957,
280958,
280959,
280961,
280962,
281058,
281059,
281314,
281587,
281691,
281700,
288633,
289030,
291544,
292243,
294743,
295571,
296747,
297724,
300024,
300820,
304227,
305367,
305386,
305389,
307416,
308606,
308607,
308608,
317119,
317591,
319571,
320832,
328161,
330654,
330992,
332636,
332758,
333644,
333706,
333968,
334764,
335272,
335880,
338482,
340663,
342518,
344851,
345273,
346805,
355241,
355869,
356815,
356880,
364984,
365029,
365854,
365902,
365910,
371056,
374909,
381248,
387931,
396462,
396464,
400594,
407857,
415472,
415801,
417472,
419579,
421644,
422195,
426813,
427336,
427345,
427350,
427426,
427526,
427528,
430116,
430213,
430390,
431395,
432281,
432589,
434061,
436078,
438449,
438450,
438451,
438452,
438453,
438454,
438455,
438456,
438457,
438458,
438459,
438493,
443717,
445780,
452513,
452803,
459291,
464176,
1215210,
1215239,
1223660,
1225956,
1231054,
1232799,
1233892,
1236204,
1237719,
1243087,
1252122,
1256030,
1270680,
1271207,
1282528,
1285748,
1285900,
1287915,
1299045,
1325690,
},
["Creatore di Frecce d'Adamantite"] = {
43676,
},
["Inattivo"] = {
43680,
43681,
78726,
94028,
95784,
106187,
138089,
139352,
139752,
139767,
139769,
186596,
187959,
219003,
219004,
249642,
261066,
264052,
264304,
267775,
269088,
269457,
283153,
291256,
295540,
295557,
295558,
295559,
295560,
295561,
296741,
296742,
296743,
403954,
464696,
1311953,
},
["Alpha Worg: On Quest Accept Force Cast"] = {
43682,
},
["Canalizzazione Immagine Non Eroica"] = {
43685,
},
["Quest - Dismiss Plaguehound"] = {
43687,
},
["Orso da Guerra Amani"] = {
43688,
55293,
},
["+20% Probabilità d'Impatto"] = {
43689,
},
["Canale dell'Immagine Eroica"] = {
43691,
49515,
49517,
49519,
49524,
49525,
},
["Compara Rune"] = {
43692,
},
["Image of Megalith Kill Credit"] = {
43693,
},
["Dentone"] = {
43697,
142995,
},
["Fiatolordo"] = {
43698,
142993,
},
["Esca del Cappello da Pesca"] = {
43699,
128587,
},
["Nave degli Elfi del Sangue"] = {
43700,
},
["Controllo Barca del Ghiaccio"] = {
43701,
},
["Guida Motoscafo"] = {
43702,
},
["Sinistra"] = {
43703,
261067,
334305,
334372,
1240838,
},
["Centro"] = {
43704,
204089,
204090,
},
["Destra"] = {
43705,
261068,
334367,
334373,
1240839,
},
["Zuppa di Pesceteschio"] = {
43707,
},
["General Trigger 1"] = {
43709,
136195,
136683,
141482,
144752,
145317,
147025,
151307,
167447,
199762,
210121,
251024,
258187,
258227,
258269,
259212,
262782,
267341,
270162,
271545,
271974,
275436,
275804,
278868,
281179,
281180,
283306,
284657,
295143,
316761,
334264,
},
["Rimedio Diabolico"] = {
43710,
},
["Headless Horseman - Start Fire Target Test (Guard)"] = {
43711,
},
["Mojo della Follia"] = {
43712,
},
["Pelle Indurita"] = {
43713,
71586,
388825,
465534,
1216757,
},
["Brewfest - Relay Race - Intro - Force - Player to throw- DND"] = {
43714,
},
["Headless Horseman - Start Fire (Guard)"] = {
43715,
},
["Chiamata del Berserker"] = {
43716,
},
["Determinazione Grezza"] = {
43717,
},
["Stufato di Kaliri"] = {
43718,
},
["Consegna Apprendista"] = {
43719,
},
["Trigger Brewfest Racing Ram - Relay Race - Intro"] = {
43720,
},
["Illuminato"] = {
43722,
287307,
321387,
321388,
321390,
358441,
1217242,
1236652,
1273512,
},
["Fantasia Demoniaca"] = {
43723,
43753,
},
["Zuppa Spirituale"] = {
43724,
},
["Elettrificato"] = {
43730,
64930,
136615,
138788,
138821,
200445,
291258,
300952,
303864,
394826,
1216461,
},
["Rimozione Maledizione degli Amani"] = {
43732,
},
["Grazia Lunare"] = {
43740,
},
["Force Cast Quest - Super Hot Stew"] = {
43746,
},
["Brewfest - Daily - Relay Race - Player - Increase Mount Duration - DND"] = {
43755,
},
["Evocazione: Baule del Fascino degli Amani"] = {
43756,
43824,
43825,
43826,
43835,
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
["Controllo Macchina Volante"] = {
43767,
},
["Controlli Macchina Volante"] = {
43768,
},
["Razzi"] = {
43769,
49688,
},
["Rampino"] = {
43770,
125623,
145027,
158666,
164957,
167769,
172908,
173953,
176010,
176011,
181145,
181168,
181174,
182468,
183304,
183327,
195457,
201669,
218234,
218235,
218236,
218240,
218241,
219378,
219379,
219381,
219383,
219384,
219385,
219386,
219387,
219389,
219390,
227180,
230148,
230149,
268431,
286595,
286596,
286605,
286613,
286615,
286621,
286622,
286623,
286624,
286625,
291506,
292714,
292717,
292718,
292720,
292721,
292722,
295024,
308846,
308847,
308848,
308849,
311764,
311765,
313061,
313062,
313063,
319600,
319672,
324239,
324240,
324247,
324295,
324301,
324314,
324315,
324335,
324351,
333850,
335208,
335210,
347315,
347316,
347317,
347318,
347320,
347323,
347324,
347325,
347326,
347333,
347341,
352421,
352423,
352424,
404206,
404213,
404217,
404241,
406258,
406840,
406863,
407116,
408009,
408744,
412025,
413679,
413684,
413688,
413689,
413944,
414430,
414431,
414449,
431348,
439630,
441186,
441189,
441191,
441192,
441748,
458196,
458201,
458246,
459343,
464410,
470109,
474539,
1227011,
1241672,
1247581,
1259932,
},
["Integratore"] = {
43771,
142205,
},
["Crocchette alla Kibler"] = {
43772,
},
["Evocazione: Borsa dei Soldi"] = {
43774,
},
["Molto Felice"] = {
43776,
},
["Channel Cast Directed (no effects)"] = {
43778,
45220,
},
["Deliziosa Torta al Cioccolato"] = {
43779,
},
["Teletrasporto: Trasporto del Maestro"] = {
43781,
},
["Penetrazione Magica 14"] = {
43782,
},
["Genera Guardia"] = {
43783,
},
["Teletrasporto: Maestro come Trasporto"] = {
43784,
},
["Teletrasporto: Trasporto dell'Incantatore"] = {
43786,
},
["Colpo Mancato del Rampino"] = {
43787,
43788,
},
["Raggio Catturante"] = {
43789,
364950,
364951,
364953,
364954,
},
["Visuale Sacca"] = {
43790,
92373,
},
["Colpo Rampino"] = {
43791,
},
["Innesco Colpo Rampino"] = {
43792,
},
["Teletrasporto: Trasporto del Bersaglio"] = {
43794,
43795,
},
["Uccisione: Consegna Sacca"] = {
43796,
43806,
},
["Teletrasporto: Bersaglio"] = {
43797,
43798,
79383,
102818,
222356,
222956,
226068,
231020,
233097,
256734,
},
["Headless Horseman Climax - Body Leaves Combat"] = {
43805,
},
["Barile della Festa della Birra"] = {
43808,
},
["Creazione Boccale della Festa della Birra"] = {
43809,
100967,
},
["Dragone del Gelo"] = {
43810,
},
["Trasformazione Re dei Lich"] = {
43811,
},
["Attenzione"] = {
43812,
48206,
48366,
48694,
49086,
50065,
103536,
235767,
239023,
265750,
274800,
288906,
288907,
289944,
289945,
305413,
306541,
306585,
313270,
326155,
332966,
333238,
337377,
353845,
370437,
370580,
371319,
371321,
402708,
1214676,
1238836,
1257667,
},
["Epurazione Controllo Veicolo"] = {
43813,
48205,
48367,
48706,
49087,
50068,
},
["Evocazione: Bersaglio 1"] = {
43814,
},
["Evocazione: Bersaglio 2"] = {
43815,
},
["Talismano dello Spargisangue"] = {
43816,
},
["Assalto Concentrato"] = {
43817,
46392,
82615,
107850,
107851,
116525,
116990,
206891,
212625,
245331,
265371,
472047,
},
["Talismano del Mojo Poderoso"] = {
43818,
},
["Lucidità Mentale"] = {
43819,
137247,
137288,
137323,
137326,
137331,
336067,
},
["Cure del Taumaturgo"] = {
43820,
},
["Sangue di Troll"] = {
43821,
},
["Talismano del Difensore Furente"] = {
43822,
},
["Gelidanima"] = {
43827,
189001,
376213,
470122,
},
["Dynamite Bundle Visual"] = {
43828,
},
["Emote State Work (Sheathed)"] = {
43831,
},
["Skorn: Skorn Guardian Aura"] = {
43832,
},
["Salute Aumentata"] = {
43833,
},
["Martello del Vigore Virtuoso"] = {
43846,
},
["Cosmetic - Snow Mist Pulse Channel"] = {
43863,
},
["Blue Floating Rune Bunny: Snow Mist Pulse"] = {
43865,
},
["Blue Floating Rune Bunny: Rune Aura"] = {
43866,
},
["Blue Floating Rune Bunny: Channel"] = {
43867,
},
["Blue Floating Rune Bunny: Summon Bunny 02"] = {
43868,
},
["Sei uno Zombi!"] = {
43869,
322502,
},
["Scourge Mur'gul Camp: Purple Fire Force Shield"] = {
43870,
},
["Raggio del Flagello"] = {
43872,
47850,
},
["Risata del Cavaliere Senza Testa"] = {
43873,
},
["Scourge Mur'gul Camp: Force Shield Arcane Purple x3"] = {
43874,
},
["Scendi dal Montone"] = {
43876,
},
["Headless Horseman Climax - OnKill Proc"] = {
43877,
},
["Controllo del Cristallo del Flagello"] = {
43878,
50133,
},
["Montone da lavoro rapido di Ramstein"] = {
43880,
},
["Headless Horseman - Horseman Laugh"] = {
43881,
},
["Scourging Crystal Controller Dummy"] = {
43882,
},
["Noleggia Montone da Corsa"] = {
43883,
},
["Headless Horseman - Maniacal Laugh, Maniacal, Delayed 17"] = {
43884,
},
["Headless Horseman - Horseman Laugh, Maniacal"] = {
43885,
},
["Headless Horseman - Maniacal Laugh, Maniacal, Delayed 9"] = {
43886,
},
["Steel Gate Relic Drop-Off Zone Buff"] = {
43889,
},
["Invisibilità Macchina Volante"] = {
43890,
},
["Drop-Off Periodic"] = {
43891,
},
["Steel Gate Drop Off Check"] = {
43892,
},
["Headless Horseman - Maniacal Laugh, Maniacal, Delayed 8"] = {
43893,
},
["Headless Horseman - Horseman Laugh, Low Key"] = {
43894,
},
["Veleno di Lydell"] = {
43895,
},
["Montone della Festa della Birra"] = {
43899,
50870,
},
["Montone della Festa della Birra Rapido"] = {
43900,
},
["Headless Horseman Shade Visual"] = {
43904,
},
["Completely Hammered"] = {
43905,
},
["Ranosità"] = {
43906,
331533,
445769,
},
["Festaiolo della Festa della Birra - Elfo del Sangue"] = {
43907,
},
["Festaiolo della Festa della Birra - Draenei"] = {
43908,
},
["Festaiolo della Festa della Birra - Nano"] = {
43909,
},
["Festaiolo della Festa della Birra - Gnomo"] = {
43910,
},
["Festaiolo della Festa della Birra - Goblin"] = {
43911,
},
["Festaiolo della Festa della Birra - Umano"] = {
43912,
},
["Festaiolo della Festa della Birra - Elfo della Notte"] = {
43913,
},
["Festaiolo della Festa della Birra - Orco"] = {
43914,
},
["Festaiolo della Festa della Birra - Tauren"] = {
43915,
},
["Festaiolo della Festa della Birra - Troll"] = {
43916,
},
["Festaiolo della Festa della Birra - Non Morto"] = {
43917,
},
["Cosmetic - Zul'aman - Seduction Visual"] = {
43919,
},
["Stuzzica Mojo"] = {
43923,
},
["Ippogrifo da Guerra Cenariano"] = {
43927,
},
["Cauterizzazione"] = {
43930,
60211,
78183,
86949,
87023,
99618,
105565,
105569,
106860,
106886,
106888,
106889,
108840,
109045,
147997,
155419,
160097,
166661,
174104,
175557,
175558,
175620,
175906,
179735,
284481,
373856,
374699,
389487,
423131,
1286444,
1290199,
},
["Atterramento Rotante"] = {
43935,
43936,
},
["Preghiera di Fermezza"] = {
43939,
},
["Valle d'Alterac - Conquista Miniera"] = {
43941,
},
["Trappola dello Strillone della Festa della Birra D"] = {
43942,
},
["Trappola dello Strillone della Festa della Birra E"] = {
43943,
},
["Sei un...! (Effetti 1)"] = {
43945,
},
["Barcolla!"] = {
43949,
55743,
},
["Vomito!"] = {
43950,
43953,
43954,
48318,
51230,
323158,
323160,
},
["Rompiossa"] = {
43951,
43952,
377098,
377101,
377103,
},
["Esca Fresca di Barbi"] = {
43955,
},
["Aura della Radice"] = {
43956,
},
["Sei Infetto!"] = {
43958,
},
["Evocazione: Incubatore Amani'shi"] = {
43962,
45340,
},
["Vomitato!"] = {
43963,
},
["Sei un...!"] = {
43964,
43966,
43967,
43968,
},
["Talismano Piumato"] = {
43969,
},
["Infetta!"] = {
43974,
48953,
},
["Cambia Visuale"] = {
43975,
43980,
},
["Lancia Arpioni Vrykul"] = {
43976,
43977,
44216,
44217,
},
["Steelfeather Quest Credit"] = {
43984,
},
["Arpione Ardente"] = {
43986,
43990,
44213,
44214,
49727,
49728,
49756,
},
["Creazione Tavolo del Rinfresco"] = {
43987,
120053,
120054,
120055,
120056,
167145,
309495,
309497,
309499,
309500,
309501,
459085,
1284108,
},
["Squadra di Allestimento della Festa della Birra - Goblin"] = {
43992,
},
["Morte per Mano dello Gnomo Vudù"] = {
43995,
98275,
138941,
},
["Lancia Ardente"] = {
43997,
43998,
44282,
44283,
241422,
},
["Headless Horseman - Maniacal Laugh, Maniacal, other, Delayed 17"] = {
44000,
},
["Penetrazione Magica Migliorata 35"] = {
44001,
},
["Utilizzo Lancia Arpioni Vrykul"] = {
44002,
},
["Festaiolo della Festa della Birra - Goblin - Maschio"] = {
44003,
},
["Festaiolo della Festa della Birra - Goblin - Femmina"] = {
44004,
},
["Propulsori"] = {
44009,
49700,
55279,
55286,
84880,
150433,
315642,
316042,
},
["Raccoglitore di Stelle"] = {
44010,
},
["Atterraggi della Palla"] = {
44013,
},
["Rimbalzi della Palla"] = {
44014,
},
["Presa Palla"] = {
44015,
},
["Has Pumpkin Head"] = {
44016,
},
["Reazione Forzata del Mare del Nord"] = {
44017,
},
["Travestimento Pirata"] = {
44018,
},
["Trasporto Palla"] = {
44021,
},
["Lancio Tracciamento"] = {
44022,
},
["Lancio Passaggio Corto"] = {
44023,
},
["Passaggio Lungo"] = {
44024,
},
["Lancio Puntamento (Visuale)"] = {
44025,
},
["Rimozione Bersaglio Nemico"] = {
44026,
},
["Lancio Passaggio Lungo"] = {
44027,
},
["Lancio Puntamento"] = {
44028,
},
["Ritorno al reame degli spiriti"] = {
44035,
},
["Fermezza Notevole"] = {
44055,
55915,
55917,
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
["Aggiornamento Veloce 010"] = {
44056,
},
["Aggiornamento Veloce 001"] = {
44057,
},
["Aggiornamento Veloce 002"] = {
44058,
},
["Aggiornamento Veloce 003"] = {
44059,
},
["Player Farm - Tutorial Complete Criteria Fix"] = {
44060,
},
["Aggiornamento Veloce 005"] = {
44061,
},
["Aggiornamento Veloce 006"] = {
44062,
},
["Aggiornamento Veloce 007"] = {
44063,
},
["Aggiornamento Veloce 008"] = {
44064,
},
["Aggiornamento Veloce 009"] = {
44065,
},
["Relay Race - Has Portable Keg"] = {
44066,
},
["Marchio del Fornitore"] = {
44067,
},
["Marchio del Campo Base"] = {
44068,
},
["Guarda Marchio del Fornitore"] = {
44069,
},
["Guarda Marchio del Campo Base"] = {
44070,
},
["Teletrasporto: Istanza Zul'aman"] = {
44080,
},
["Fenditura del Ritorno"] = {
44082,
},
["X"] = {
44084,
},
["Y"] = {
44085,
},
["Z"] = {
44086,
},
["ID Mappa"] = {
44087,
},
["Teletrasporto: Fenditura del Ritorno"] = {
44088,
},
["Effetto del Portale: Forgiardente"] = {
44089,
},
["Arpione Vrykul QC"] = {
44091,
44092,
44093,
44095,
44126,
44127,
44128,
44129,
},
["Brewfest Reveler - Drunk Dwarf"] = {
44094,
},
["Brewfest Reveler - Drunk Goblin"] = {
44096,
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
419309,
},
["Evocazione: Destinazione della Sorella"] = {
44108,
},
["Incanta Bracciali - Esempio"] = {
44119,
},
["Pugni della Furia Arcana"] = {
44120,
},
["Risucchio del Chakra"] = {
44121,
},
["Essenza Cosmica Inferiore"] = {
44122,
},
["Essenza Cosmica Superiore"] = {
44123,
},
["Dominio dell'Alleanza"] = {
44124,
},
["Arco"] = {
44125,
264135,
264138,
264151,
264162,
264163,
267792,
1215002,
},
["Totem dell'Elementale della Terra"] = {
44130,
73903,
},
["Prosciugamento Potenza"] = {
44131,
44132,
52884,
54314,
54315,
59354,
59355,
272149,
272186,
272312,
272445,
1241720,
1270267,
},
["Lancio del Razzo"] = {
44137,
44138,
46187,
46188,
46567,
53305,
53306,
71590,
71591,
71786,
135240,
},
["Surf con l'Arpione"] = {
44140,
},
["Flaming State"] = {
44143,
},
["Cavalca Arpione"] = {
44145,
44149,
44162,
44165,
44215,
44247,
62503,
},
["Riflesso Fiammeggiante"] = {
44147,
44148,
},
["Macchina Volante Turbo"] = {
44151,
44157,
},
["Ammaliamento Gigante della Pietra"] = {
44152,
},
["Macchina Volante"] = {
44153,
44155,
401638,
415693,
415766,
},
["Pring Master"] = {
44156,
},
["ID Impostazione Riflessi"] = {
44160,
},
["Evocazione: Specchio"] = {
44161,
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
57292,
57324,
57326,
57328,
57331,
57333,
57335,
57338,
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
57398,
58067,
58467,
58477,
58503,
58648,
59227,
61828,
62351,
64354,
66622,
84353,
92726,
92738,
92798,
92801,
92804,
95197,
104261,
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
124238,
124239,
124240,
124241,
124242,
124243,
124244,
124245,
124246,
124247,
124248,
124249,
124250,
125073,
125074,
125103,
125105,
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
148727,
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
160828,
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
174061,
174072,
174073,
174074,
174075,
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
192006,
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
225619,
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
296197,
296200,
296201,
296453,
297042,
297043,
297044,
297045,
297050,
299529,
299932,
299933,
302119,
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
382421,
382422,
383202,
398453,
403012,
426000,
427522,
428639,
428654,
428657,
454087,
454093,
454095,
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
457303,
461815,
467270,
473166,
1217216,
1219187,
1227060,
1232068,
1232070,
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
1232920,
1232921,
1232925,
1232926,
1232927,
1232928,
1259662,
1269305,
1280485,
1283374,
1305158,
},
["Visuale Cavalca Arpione"] = {
44167,
},
["Marchio dell'Arpione"] = {
44179,
},
["Jack Lanternato!"] = {
44185,
44212,
},
["Aspetto PNG Parlante - Tutti, Festa della Birra"] = {
44186,
},
["Raffica di Arpioni"] = {
44187,
217160,
246286,
276198,
276252,
},
["Lancio dell'Arpione"] = {
44188,
48283,
77917,
77941,
296770,
343058,
},
["Esempio Beneficio Festivo"] = {
44193,
},
["Ritiro Trivella"] = {
44204,
},
["Effetto Ritiro Trivella"] = {
44210,
},
["Anomalia Gravitazionale - Teletrasporto Centrale"] = {
44218,
},
["Gjalerbron Prisoner Soul Relay"] = {
44229,
},
["Evocazione: Grande Jack Lanterna"] = {
44231,
},
["Rimuovi Volo"] = {
44232,
},
["Ritorno Energetico"] = {
44233,
47109,
},
["Headless Horseman Climax - Head Visual (other)"] = {
44241,
},
["Depreda Jack Lanterna"] = {
44242,
},
["Has Large Jack-o'-Lantern LOOT"] = {
44245,
},
["Has LOOTED Large Jack-o'-Lantern"] = {
44246,
},
["Innesco Tiro di Corda"] = {
44248,
},
["Tiro di Corda"] = {
44249,
169310,
461503,
},
["Tubo per Respirare"] = {
44250,
44258,
44270,
50002,
50003,
},
["Gravity Lapse Beam Visual Periodic"] = {
44251,
},
["Boa di Segnalazione"] = {
44253,
208890,
281247,
},
["Headless Horseman - Summon Large Jack-o'-Lantern, Missile"] = {
44255,
},
["Diving Helm Ping"] = {
44259,
44260,
},
["Sleeping Giants: Awakening Rod Effect"] = {
44261,
},
["Brewfest - Create Ram Racing Crop"] = {
44262,
},
["Sfera Arcana (Passivo)"] = {
44263,
105216,
},
["Sfera Arcana"] = {
44264,
90698,
170352,
170354,
170355,
},
["Evocazione: Sfera Arcana"] = {
44265,
90700,
105240,
},
["Gran Pecora Esplosiva"] = {
44276,
44279,
},
["Trasporto per la Lega degli Esploratori"] = {
44280,
},
["Corda"] = {
44284,
69701,
69702,
72687,
167927,
167928,
171135,
171935,
208176,
233525,
247028,
248882,
250704,
252051,
255794,
259499,
272766,
278172,
285021,
285029,
285031,
301627,
301633,
421490,
421492,
464516,
1233231,
1256548,
1256572,
},
["Radici Avvolgenti Migliorate"] = {
44293,
},
["Folgori Migliorate"] = {
44295,
},
["Urlo Psichico Migliorato"] = {
44297,
196699,
},
["Parola d'Ombra Migliorata: Morte"] = {
44298,
},
["Totem dell'Adescamento Migliorato"] = {
44299,
},
["Assalto del Crociato Migliorato"] = {
44300,
383254,
},
["Reduced Blink GCD"] = {
44301,
},
["Reduced Spam Nuke Cast Time"] = {
44302,
},
["Slitta per Cani"] = {
44303,
},
["Fondo Fune Slitta per Cani"] = {
44304,
},
["Sei un...! (Effetti 2)"] = {
44305,
},
["Evocazione: Worg da Slitta"] = {
44306,
},
["Via!"] = {
44307,
388690,
1252079,
1252081,
1252085,
},
["Fune Slitta per Cani"] = {
44308,
},
["Controlla Slitta per Cani"] = {
44309,
},
["Quest - LAB - Generic Short Range Flavor Ping"] = {
44310,
},
["Testa del Cavaliere Invisibile"] = {
44312,
},
["Morso Devastante"] = {
44313,
79560,
80362,
80604,
123918,
131226,
147430,
153697,
206795,
343722,
393411,
},
["Vilesplosione"] = {
44314,
154221,
158260,
167092,
178837,
179623,
179662,
180432,
182290,
189075,
191101,
192342,
197222,
200600,
209017,
217013,
222156,
226018,
226491,
229330,
233542,
237742,
239580,
240120,
241295,
250268,
250899,
386609,
1216572,
1289665,
},
["Stomaco Incontenibile"] = {
44315,
},
["Draco Fatuo Spietato"] = {
44317,
44744,
},
["Rabbia del Mana"] = {
44320,
44321,
204337,
},
["Evocazione: Energia Pura"] = {
44322,
46154,
46159,
},
["Rilascio del Falcone"] = {
44323,
44325,
44327,
44407,
44408,
44412,
44419,
44420,
50019,
},
["Salto"] = {
44324,
47018,
71809,
71811,
72431,
81973,
81976,
81982,
82929,
86215,
86859,
101083,
101517,
101527,
101528,
102337,
107214,
109070,
116572,
143448,
143942,
143950,
143952,
148845,
148878,
148879,
148880,
148882,
148887,
149418,
149419,
154052,
163036,
164103,
168479,
178262,
190857,
190862,
198211,
199132,
200948,
200972,
203329,
203332,
213699,
213701,
218382,
218584,
220985,
229445,
238661,
238662,
245833,
246042,
248225,
260415,
265670,
267058,
267059,
267380,
268761,
268767,
268775,
268777,
274956,
275564,
281076,
285736,
287804,
296887,
296888,
297198,
297199,
297200,
297210,
300476,
300486,
305089,
320569,
320664,
320958,
326590,
338712,
347550,
348277,
348517,
348530,
355450,
370165,
370333,
372020,
386569,
392299,
392300,
397493,
397500,
399748,
405378,
405474,
415845,
415846,
425692,
427316,
427933,
427934,
427945,
427963,
427975,
427976,
429198,
429281,
429282,
430573,
431092,
431613,
431862,
433234,
437116,
438678,
438680,
441302,
443079,
449881,
457187,
1238166,
1238859,
1241151,
1243092,
1282099,
1290318,
1290320,
1310154,
1311657,
},
["Energia Pura (Passivo)"] = {
44326,
},
["Ritorno d'Energia"] = {
44328,
44335,
44339,
},
["Fel Crystal Dummy"] = {
44329,
},
["Excelsior Seduto"] = {
44330,
},
["Rocce Smosse"] = {
44331,
},
["Brewfest Reveler - Dwarf - Male"] = {
44337,
},
["Brewfest Reveler - Dwarf - Female"] = {
44338,
},
["Dardo d'Energia"] = {
44342,
},
["Stato Arcano"] = {
44347,
},
["Scatto Casuale Periodico"] = {
44350,
},
["Kyle Radue Taxi"] = {
44351,
},
["Visuale Vilcristallo"] = {
44355,
},
["Dismount Ram - Quest"] = {
44358,
},
["Faretra delle Mille Frecce"] = {
44359,
},
["Aura del Frustino da Corsa"] = {
44360,
},
["Face Me!"] = {
44361,
},
["Face StringID - Facing Bunny"] = {
44362,
225923,
},
["Nutrire Falcone della Roccia"] = {
44363,
},
["Rock Falcon Primer"] = {
44364,
},
["Howling Fjord - Quest - Predator Dummy - LAB"] = {
44365,
},
["Howling Fjord - Quest - Predator Dummy Periodic"] = {
44366,
},
["Predator Pursuit Dummy"] = {
44367,
},
["Brewfest - Daily - Relay Race Accept - QUEST - DND"] = {
44368,
},
["Pachiderma Rosa in Miniatura"] = {
44369,
},
["Chiamata dell'Elekk Rosa"] = {
44370,
},
["Brewfest - Create Ram Racing Crop (self)"] = {
44371,
},
["Squadra di Allestimento della Festa della Birra - Nano"] = {
44372,
},
["Fel Crystal Cosmetic"] = {
44374,
},
["Influenza Draghetto"] = {
44375,
},
["Lascia Bengala"] = {
44381,
},
["Spara Proiettile di Fuoco"] = {
44382,
},
["Avvertimento del Gigante della Tempesta"] = {
44385,
44386,
},
["Imboscata dello Scorticadraghi"] = {
44387,
},
["Robot di Riparazione 110G"] = {
44389,
44391,
},
["Esplosione Impatto Infuocato"] = {
44392,
},
["Infusione d'Energia"] = {
44406,
467068,
467098,
},
["Headless Horseman - Just Looted Water Barrel"] = {
44410,
},
["Raggio Cubo"] = {
44411,
},
["Oscuramento"] = {
44415,
46025,
86673,
86788,
86825,
91202,
118261,
134112,
136630,
207702,
213535,
219694,
240183,
286481,
287706,
319678,
319679,
335500,
},
["Ruba Uova"] = {
44422,
},
["Volteggio"] = {
44423,
50024,
50325,
54170,
56712,
98027,
99321,
100957,
266954,
267153,
283677,
328595,
333837,
342977,
343931,
344995,
367961,
369536,
373646,
381322,
381437,
381553,
393513,
423066,
430747,
430833,
441313,
1259709,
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
159338,
159339,
163151,
166604,
166617,
170365,
178023,
178024,
178025,
178026,
180739,
183108,
189358,
194548,
199751,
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
263163,
263578,
270542,
272449,
279546,
289984,
289985,
289986,
289987,
289998,
290000,
290001,
290007,
291318,
295676,
304049,
321529,
337437,
377324,
377325,
377326,
387300,
419165,
450499,
450500,
472785,
473222,
473223,
473226,
473230,
1239671,
1250934,
1250935,
1250936,
1250952,
1284060,
1284061,
1284062,
1284063,
},
["Esplosione Zombi!"] = {
44426,
56528,
322781,
},
["Lunar Festival Cluster Credit Marker"] = {
44429,
},
["Lunar Festival Rocket Credit Marker"] = {
44430,
},
["Cube Ground State"] = {
44432,
},
["Evocazione: Scope e Secchi"] = {
44433,
},
["Esplosione Cubo"] = {
44434,
},
["Swabbin' Soap: Drunken Northsea Pirate Throws Bottle"] = {
44435,
},
["Uovo Raccolto"] = {
44437,
393317,
},
["Zuppa di Zannapiatta"] = {
44438,
},
["Controllo Lancio Istintivo di Pirosfera"] = {
44448,
},
["Stato Esilio Viola"] = {
44451,
45325,
59055,
61014,
98224,
},
["Pesce Tropicale Saporito"] = {
44454,
},
["The Way to His Heart...: Character Script Effect Reverse Cast"] = {
44455,
},
["The Way to His Heart...: Summon Attracted Reef Bull"] = {
44456,
},
["Hozzer si Nutre"] = {
44458,
},
["Vero Amore"] = {
44460,
228233,
},
["The Way to His Heart...: Cast Quest Complete on Master"] = {
44462,
},
["The Way to His Heart...: Quest Complete"] = {
44463,
},
["Costrutto del Ferro Runico"] = {
44464,
44465,
44553,
44554,
44564,
44565,
44602,
44603,
44685,
49984,
49985,
49986,
49988,
49989,
49990,
49991,
49992,
},
["Evocazione: Cubo di Energia Fatua"] = {
44466,
},
["Pozione del Sommozzatore"] = {
44467,
},
["Dust Cloud Ground Impact"] = {
44468,
283149,
},
["Queen Angerboda: Soul Beam"] = {
44473,
},
["Campo d'Indebolimento Magico"] = {
44475,
456680,
},
["Sigillo d'Ira"] = {
44480,
44481,
45095,
45096,
46030,
46031,
386901,
386905,
386911,
},
["Giudizio dell'Ira"] = {
44482,
45337,
46033,
},
["Salute Vigorosa"] = {
44492,
},
["Salto Propulsivo"] = {
44498,
44608,
44626,
44687,
48030,
69070,
142512,
143312,
177632,
177633,
185366,
257764,
326799,
326804,
408034,
465996,
1216202,
1221050,
},
["Iron Rune Construct Credit 01"] = {
44499,
},
["Holiday - Brewfest - Daily - Relay Race - Create Tickets - DND"] = {
44501,
},
["Iron Rune Construct Flight Visual"] = {
44502,
},
["Palla di Fuoco Miserabile"] = {
44503,
},
["Dardo di Gelo Miserabile"] = {
44504,
},
["Consumo della Vilinfusione"] = {
44505,
},
["Raccolta"] = {
44506,
44507,
73123,
86855,
143394,
149927,
155095,
160333,
160349,
160470,
162411,
170102,
170122,
170161,
173973,
173984,
173987,
173991,
174001,
175606,
180123,
182302,
188791,
188951,
197697,
200098,
205190,
205192,
205676,
205677,
205679,
205680,
205681,
205682,
205683,
205684,
213393,
214697,
214766,
215338,
218934,
220364,
221238,
221250,
233060,
233885,
238572,
238573,
238575,
243708,
243709,
243710,
245269,
246731,
250662,
252179,
252180,
252532,
252557,
252665,
254800,
256161,
256492,
257831,
258249,
258250,
258252,
258288,
258290,
259055,
259057,
260488,
261857,
262151,
262751,
262752,
262767,
262820,
262823,
263030,
263032,
263723,
263876,
265253,
265610,
267328,
267985,
268054,
269490,
269638,
270057,
272498,
272612,
272615,
272616,
275196,
275197,
275279,
275280,
277093,
277303,
277304,
278063,
278103,
278104,
278722,
278723,
279588,
279674,
279680,
280378,
280859,
282183,
282616,
284400,
284559,
284565,
284682,
284683,
284766,
284767,
285494,
285503,
285600,
286685,
286686,
286751,
286752,
286767,
286768,
289021,
290581,
291485,
291920,
292180,
295877,
296433,
298960,
298985,
301108,
301161,
301658,
303470,
305151,
310335,
311162,
311583,
311674,
312244,
312290,
312291,
312292,
312293,
312294,
312295,
312296,
312297,
312298,
312299,
312300,
312301,
312302,
312303,
312304,
312305,
312306,
312307,
312308,
312942,
313052,
314724,
315433,
315455,
315457,
315458,
318682,
320827,
320847,
320848,
321890,
323328,
324033,
328639,
328994,
329193,
332129,
333938,
333989,
334828,
334855,
334857,
335400,
335479,
335502,
335530,
335784,
335798,
335837,
336188,
336199,
336203,
336271,
336272,
336273,
338268,
338755,
338757,
339961,
339965,
340591,
340822,
342275,
342293,
342833,
343139,
346449,
346732,
348492,
348493,
349292,
353079,
355140,
355152,
355178,
355182,
355193,
355213,
355227,
355242,
355443,
356345,
356349,
356350,
357299,
357301,
357307,
357319,
358928,
361728,
361757,
361814,
361821,
361827,
362113,
362297,
365598,
365599,
365763,
365920,
365938,
365945,
366819,
368334,
368483,
368486,
368487,
369822,
369896,
370440,
370443,
370480,
371684,
374373,
374579,
374608,
375310,
375491,
375858,
377924,
383927,
384768,
385211,
386739,
386777,
386974,
387177,
387435,
387540,
387794,
388711,
388727,
389120,
389150,
389899,
391134,
394442,
396468,
399000,
399001,
399015,
400125,
405056,
405471,
405911,
405947,
406306,
407417,
407741,
408064,
408789,
409086,
409680,
410726,
410809,
411452,
411785,
411996,
416681,
419824,
420810,
421886,
422475,
422938,
424381,
426537,
428336,
431489,
433042,
433978,
434065,
434534,
434643,
434644,
439016,
439017,
448404,
449771,
451190,
452228,
452312,
452315,
452698,
453234,
453260,
454453,
456758,
456927,
457319,
457914,
457919,
458911,
458983,
458989,
459247,
461181,
461361,
461493,
462691,
464304,
464709,
465893,
468174,
469037,
470131,
474250,
474270,
474508,
474518,
474558,
474631,
1213605,
1213606,
1213999,
1216847,
1216849,
1216850,
1217112,
1217707,
1217781,
1217820,
1219563,
1221103,
1223540,
1223541,
1224360,
1224362,
1226259,
1226375,
1226430,
1226433,
1226434,
1226435,
1226438,
1226481,
1226490,
1226495,
1230794,
1231449,
1231508,
1231621,
1233199,
1239068,
1239073,
1240806,
1241211,
1241888,
1241889,
1242423,
1242586,
1242639,
1242671,
1242673,
1242679,
1242680,
1243407,
1243414,
1243436,
1243440,
1243468,
1243469,
1243490,
1243565,
1243810,
1243812,
1243820,
1243913,
1243992,
1244003,
1244027,
1244041,
1244047,
1244052,
1244060,
1244063,
1244072,
1244086,
1245140,
1245660,
1245766,
1245781,
1245785,
1245973,
1245977,
1246000,
1246007,
1246012,
1246014,
1246043,
1246045,
1246046,
1246049,
1246050,
1246051,
1246052,
1246054,
1246055,
1246454,
1246632,
1246641,
1246661,
1246710,
1246719,
1246789,
1248480,
1248482,
1248484,
1248485,
1248486,
1250115,
1250116,
1250117,
1250118,
1250124,
1250180,
1251312,
1253756,
1256061,
1257321,
1258229,
1258359,
1258366,
1258748,
1258766,
1258846,
1258936,
1259065,
1259092,
1259445,
1260304,
1260761,
1265473,
1265477,
1265506,
1265508,
1265623,
1270167,
1270168,
1275597,
1275599,
1275624,
1275627,
1275661,
1275755,
1276333,
1277248,
1277858,
1279395,
1282377,
1283568,
1283683,
1283698,
1286607,
1286668,
1286671,
1286986,
1287241,
1289501,
1290282,
1290975,
1294043,
1294428,
1294625,
1295889,
1299132,
1299250,
1299380,
1299548,
1300039,
1302186,
1303020,
1306080,
1306085,
1306088,
1306089,
1306374,
1306701,
1307416,
1307770,
1308133,
1308936,
1309429,
1310407,
1310788,
1310823,
1311631,
1312747,
1313453,
1314198,
1315312,
1315317,
1315318,
1315319,
1317829,
1318729,
},
["Versatilità Eccezionale"] = {
44510,
74231,
74237,
},
["Scuola di Magia"] = {
44511,
},
["Creazione Lingotti di Ferroscuro"] = {
44512,
},
["Assalto Superiore"] = {
44513,
44575,
60763,
},
["Evocazione: Imp Lamasole"] = {
44517,
48320,
},
["Armatura Vile"] = {
44520,
44977,
79954,
104938,
165735,
386124,
387846,
387847,
418611,
1257302,
},
["Preparazione"] = {
44521,
253231,
258649,
359626,
361332,
361416,
361468,
361647,
399076,
405326,
1227656,
1277933,
1287235,
1287236,
},
["Spezzaghiaccio"] = {
44524,
44525,
392950,
1285778,
},
["Hate Monster (Spar) (30 sec)"] = {
44526,
},
["Hate Monster (Spar Buddy) (30 sec)"] = {
44527,
},
["Fermezza Superiore"] = {
44528,
},
["Pugnalata Miserabile"] = {
44533,
},
["Assalto Miserabile"] = {
44534,
},
["Vilfulmine"] = {
44536,
44537,
46048,
46049,
46478,
46479,
46480,
66528,
67888,
102361,
180262,
181266,
183271,
183272,
183273,
184436,
184439,
185127,
193738,
193739,
193740,
218338,
218940,
229121,
229122,
229359,
229360,
231526,
239953,
243233,
247439,
247442,
248700,
248769,
1214650,
},
["Alcol dei Ferroscuro"] = {
44540,
},
["Cartoccio"] = {
44541,
},
["Picchiata Rapace"] = {
44542,
44732,
97315,
},
["Dita di Gelo"] = {
44544,
112965,
126084,
},
["Abbraccio Mortale"] = {
44547,
},
["Raccolta Dati"] = {
44550,
44610,
359462,
},
["Collect Data Credit"] = {
44551,
44611,
},
["Intelletto Eccezionale"] = {
44555,
},
["Inganno"] = {
44562,
44609,
76151,
166878,
168948,
202755,
202757,
242651,
242653,
1223171,
1285692,
},
["Bluff Quest Credit"] = {
44563,
44569,
},
["Fel Energy Cosmetic"] = {
44574,
},
["Protezione Vitale"] = {
44576,
44578,
413443,
423459,
425794,
428983,
428984,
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
["Sacrificale del Non Morto"] = {
44594,
},
["Malflagello"] = {
44595,
1226491,
1239184,
1239197,
1239201,
1239205,
1259089,
},
["Iniezione di Veleno"] = {
44599,
44600,
46046,
46047,
237254,
378014,
393949,
},
["Brewfest - Relay Race - Intro - Assign Kill Credit"] = {
44601,
},
["Incantamento di Celerità Magica"] = {
44604,
},
["Celerità Magica"] = {
44605,
},
["Detonazione Superiore"] = {
44612,
},
["Calcaghiacci"] = {
44615,
60623,
},
["Controllo di Volo"] = {
44617,
44618,
44619,
44620,
44641,
44642,
},
["Ammazzagiganti"] = {
44621,
},
["Attributi Eccellenti"] = {
44623,
44624,
114524,
},
["Milite"] = {
44625,
},
["+4 Tutti gli Attributi"] = {
44627,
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
["Reputazione e Linguaggio"] = {
44643,
},
["Aura del Ferro Runico"] = {
44652,
44653,
},
["Elekk Dispersion Ray - Kill Credit"] = {
44654,
},
["Renna Volante"] = {
44655,
44824,
44825,
44827,
},
["Nano del Ferro Investiga"] = {
44656,
},
["Distruzione Spiriti"] = {
44659,
},
["KalecgosTransform into Kalec"] = {
44670,
},
["Camera Shake (No Sound)"] = {
44681,
136286,
136289,
},
["Delicate Sound of Thunder Credit"] = {
44682,
},
["Decollo"] = {
44686,
61516,
98737,
125572,
139021,
139022,
168253,
169803,
184194,
282205,
287441,
301177,
374763,
383363,
384752,
404191,
1227919,
1243349,
},
["Errore di Sistema"] = {
44688,
44741,
88853,
381652,
},
["Relay Race Accept Hidden Debuff - DND"] = {
44689,
},
["Electrical Overload Primer"] = {
44735,
},
["Effetto del Salto Propulsivo"] = {
44737,
},
["Headless Horseman Shade Duration (DND)"] = {
44738,
},
["Caramella della Veglia delle Ombre, Femmina DND"] = {
44742,
},
["Caramella della Veglia delle Ombre, Maschio DND"] = {
44743,
},
["Crystal Tractor"] = {
44749,
},
["Trasformazione Visual (Large)"] = {
44750,
},
["Dragon Skull Test"] = {
44754,
},
["Fiocchi di Neve"] = {
44755,
},
["Camera Shake - Med"] = {
44762,
},
["Rinforzi per Guanti"] = {
44769,
44770,
},
["Vertex Color Giallo"] = {
44772,
284282,
},
["Vertex Rosso Scuro"] = {
44773,
},
["Vertex Color Marrone"] = {
44774,
},
["Evocazione: Super Proto-Draco"] = {
44775,
},
["Folgore della Morte"] = {
44776,
},
["Silenziosa Ma Mortale"] = {
44777,
},
["Prigione di Isuldof"] = {
44778,
},
["Aura di Korf"] = {
44784,
},
["Aura di Fengir"] = {
44785,
},
["Aura di Rodin"] = {
44786,
},
["Dardo Fulminante di Rodin (Testa)"] = {
44787,
},
["Dardo Fulminante di Rodin (Torso)"] = {
44788,
},
["Dardo Fulminante di Rodin (Mano Sinistra)"] = {
44789,
},
["Dardo Fulminante di Rodin (Base)"] = {
44790,
},
["Dardo Fulminante di Rodin (Mano Destra)"] = {
44791,
},
["Chiamata dei Kvaldir"] = {
44792,
},
["Diamante Fuoco Celeste Caotico"] = {
44794,
},
["3% Aumento Effetti Critici"] = {
44797,
},
["Lancio Palla"] = {
44798,
110557,
110558,
110559,
110576,
110577,
110579,
188393,
191266,
191274,
191278,
191317,
191429,
191430,
253418,
266135,
279690,
279691,
279693,
366940,
366950,
366951,
366953,
371517,
371586,
376310,
388323,
396322,
408121,
465265,
465274,
465277,
465301,
465306,
465308,
473390,
1276702,
1277120,
1277128,
},
["Visuale Demoniaca"] = {
44800,
},
["Invisibilità Spettrale"] = {
44801,
},
["General Trigger 7 Cone"] = {
44804,
},
["Rabbia Frenetica"] = {
44806,
44807,
},
["Raggio di Cristallo Verde"] = {
44808,
},
["Reame Spettrale"] = {
44811,
44845,
44852,
46021,
},
["Esaurisci Montone"] = {
44812,
},
["Consumo Cibo"] = {
44813,
87351,
117705,
134321,
161715,
192410,
192418,
192419,
213306,
213392,
215357,
217242,
236747,
243647,
248211,
250264,
250438,
250439,
250493,
254929,
255124,
255474,
255477,
255481,
255778,
255779,
255859,
256394,
257823,
258168,
258270,
263160,
263557,
263834,
265362,
267585,
267631,
267840,
269655,
270392,
270678,
271042,
272045,
274636,
274639,
276030,
280927,
283383,
295751,
311325,
315112,
333793,
344208,
360693,
392481,
405450,
407750,
411802,
411803,
413736,
416237,
427853,
427856,
444653,
455289,
1216742,
1217108,
1232891,
1309724,
},
["Cuore Gelido di Isuldof"] = {
44814,
},
["Lancio Proiettile"] = {
44817,
},
["Raccolta Proiettile"] = {
44818,
},
["Hate Monster (Spar Buddy) (>30% Health)"] = {
44819,
},
["Hate Monster (Spar) (<30%)"] = {
44820,
},
["Rimbalzi della Palla dal Personaggio"] = {
44821,
},
["Furia dei Cieli"] = {
44826,
55461,
55462,
56277,
56485,
76232,
88132,
95723,
204450,
232859,
232860,
232861,
255740,
340708,
384656,
449100,
},
["Autocrescita"] = {
44834,
62559,
77354,
139217,
179049,
},
["Menomazione Interrotta"] = {
44835,
},
["Tumbling"] = {
44848,
},
["Snowball Snag"] = {
44849,
},
["Auto Grow + Speed Boost"] = {
44850,
69020,
},
["Crescita Celere"] = {
44851,
},
["Fuori dalla Realtà"] = {
44855,
},
["Apparecchio Fasico di Bash'ir"] = {
44856,
},
["Snowball Spray"] = {
44857,
},
["Canalizzazione di Vilsangue"] = {
44864,
46319,
65427,
},
["Detonazione Spettrale"] = {
44866,
44869,
46648,
85536,
246442,
},
["Sfinimento Spettrale"] = {
44867,
},
["Scryer Portal Master Beam"] = {
44868,
},
["Effetto del Portale: Approdo del Sole"] = {
44870,
},
["Sunwell Isle Mana Cell to Portal Beam"] = {
44871,
},
["Completa Cattura del Raptor"] = {
44875,
},
["Force Cast - Portal Effect: Sunwell Isle"] = {
44876,
},
["Maestro del Bengala Vivente"] = {
44877,
},
["Fiammella Vivente"] = {
44879,
},
["Living Flare Cosmetic"] = {
44880,
},
["Ammaliamento Devastatore"] = {
44881,
},
["Razorthorn Ravager Charm State"] = {
44882,
},
["Incapsulamento"] = {
44883,
45063,
45661,
45662,
45665,
},
["Evocazione: Felblaze Pre-visual"] = {
44885,
46350,
},
["Bastone della Furia della Tempesta"] = {
44886,
},
["Pioggia"] = {
44933,
235781,
252154,
381489,
},
["Sunwell Portal Quests Flag"] = {
44934,
},
["Espone Radice di Tranciaspina"] = {
44935,
},
["Quest - Fel Siphon Dummy"] = {
44936,
},
["Vilaspiratore"] = {
44937,
133588,
212673,
217104,
220144,
240952,
1289901,
},
["Assalto del Macigno"] = {
44938,
44946,
44965,
44966,
58858,
},
["Assalto del Cannone"] = {
44939,
45008,
52541,
},
["[DNT] Lovely Fireworks"] = {
44940,
},
["Evocazione: Radice di Tranciaspina"] = {
44941,
},
["Piazzamento Bandiera Privata"] = {
44942,
},
["Quest - Living Flare - Unstable"] = {
44943,
},
["Figura Rimovente"] = {
44945,
},
["Quest - Living Flare - Credit"] = {
44947,
},
["Quest - Living Flare Detonator"] = {
44948,
},
["Turbine (Mano Secondaria)"] = {
44949,
199851,
347362,
385234,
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
["Soulbinder Beam"] = {
44963,
},
["Fuoco dell'Assalto del Macigno"] = {
44967,
},
["Missione - Giornaliera Pozzo Solare - Cristallo Difensivo Credit"] = {
44969,
},
["Potenziamento d'Armatura di Cuoio Nodoso Pesante"] = {
44970,
},
["Celerità Leggendaria dell'Arco"] = {
44972,
},
["Attivazione Cristallo Difensivo"] = {
44981,
},
["Condensatore Rotto"] = {
44986,
},
["Scarica del Condensatore"] = {
44993,
52494,
136668,
295168,
295169,
295170,
295182,
295183,
295225,
295226,
295228,
295229,
295396,
295397,
295398,
295399,
299102,
300606,
314684,
1215417,
},
["Autoriparazione"] = {
44994,
62705,
64383,
354668,
},
["Conversione Avvistatore"] = {
44997,
},
["Danni Personali"] = {
44998,
},
["Evocazione: Avvistatore Convertito"] = {
44999,
},
["Effetto Riparatore"] = {
45000,
},
["Ping Avvistatore Convertito"] = {
45005,
},
["Converted Sentry Credit"] = {
45009,
},
["Detonazione Difensiva"] = {
45012,
45076,
},
["Assalto del Bombardone"] = {
45013,
},
["Sovraccarico del Condensatore"] = {
45014,
},
["Bevanda della Festa"] = {
45019,
45020,
},
["Sidro Brulé"] = {
45022,
},
["Vil Consunzione"] = {
45023,
222958,
223056,
223064,
},
["Assalto Corruttore"] = {
45029,
},
["Impala Emissario"] = {
45030,
},
["Maledizione dell'Agonia Infinita"] = {
45032,
45034,
45050,
45083,
45084,
45085,
},
["Abyssal Transformation"] = {
45033,
},
["Creazione Fiocchi di Neve"] = {
45036,
},
["Teletrasporto della Legione"] = {
45038,
418557,
},
["Trance di Combattimento"] = {
45040,
148561,
213857,
213858,
280748,
342139,
1262232,
1262233,
1279777,
},
["Consapevolezza di Combattimento"] = {
45041,
74002,
},
["Circolo del Potere"] = {
45042,
45043,
161333,
161547,
},
["Potenza Illimitata"] = {
45044,
},
["Big Cannon Assault Primer"] = {
45045,
},
["Fiamme della Rovina"] = {
45046,
406151,
406152,
406153,
406322,
406851,
408857,
},
["Pozione dell'Alchimista Pazzo"] = {
45051,
45061,
},
["Disprezzo"] = {
45053,
45354,
315710,
315715,
315718,
},
["Aumento del Dolore"] = {
45054,
},
["HolidayRobot Faction Override"] = {
45056,
},
["Manovre Evasive"] = {
45057,
45058,
50240,
74160,
287751,
373549,
377067,
457533,
1251526,
},
["Ricettacolo dei Naaru"] = {
45059,
45064,
},
["Visuale Vilfiamma"] = {
45068,
},
["Evocazione: Vilfiamma"] = {
45069,
},
["Il tesoro di Sorlof"] = {
45070,
},
["Quest - Sunwell Daily - Dead Scar Bombing Run"] = {
45071,
},
["Cariche Arcane"] = {
45072,
},
["Sporofago Piccino"] = {
45082,
},
["Exalted Shattered Sun Offensive Aura Effect"] = {
45086,
},
["Exalted Shattered Sun Offensive Aura"] = {
45087,
},
["Emissary of Hate Credit"] = {
45088,
},
["Emissary of Despair Credit"] = {
45089,
},
["Emissary of Dread Credit"] = {
45090,
},
["Faction, Spar"] = {
45091,
},
["Ombrellone Romantico"] = {
45093,
},
["Picnic Romantico"] = {
45094,
45102,
45123,
},
["Sacca del Conciatore"] = {
45100,
},
["Freccia Infuocata"] = {
45101,
54381,
54897,
55417,
64439,
74944,
82708,
99058,
111700,
111717,
111761,
120512,
120524,
126304,
128913,
135650,
167230,
167699,
177641,
177642,
177644,
224682,
224683,
224684,
254374,
254734,
1225864,
1225865,
1226280,
1226281,
1226621,
},
["Festività - Amore nell'Aria - Picnic Romantico Carne Periodica"] = {
45103,
},
["Canalizzazione delle Ombre"] = {
45104,
46757,
51733,
74036,
75129,
155802,
173746,
189202,
201032,
206888,
213984,
246434,
262394,
264838,
275020,
286727,
},
["Joust"] = {
45105,
},
["Showdown: Goc Kill Credit"] = {
45106,
},
["Globo del Controllo del Murloc"] = {
45109,
},
["Schiavi Branchiaverde Liberati"] = {
45110,
},
["Quest - Sunwell Daily - Ship Bombing Run"] = {
45113,
},
["Festività - Amore nell'Aria - Picnic Romantico Particella di Carne"] = {
45114,
},
["Quest - Sunwell Daily - Ship Bombing Run Bomb"] = {
45115,
},
["Sacca di Molte Pelli"] = {
45117,
},
["Festività - Amore nell'Aria - Picnic Romantico Vicino al Cestino"] = {
45119,
},
["Holiday - Love is in the Air - Romantic Picnic Meal Eat Visual"] = {
45120,
},
["Holiday - Love is in the Air - Romantic Picnic Drink Visual"] = {
45121,
},
["In Cerca di Amore"] = {
45124,
61738,
},
["Gallina a Reazione"] = {
45125,
45202,
45252,
45255,
},
["Aquilone a Forma di Drago"] = {
45127,
96863,
96866,
266210,
},
["Lancio Zeppelin di Carta"] = {
45129,
65349,
65351,
65357,
281169,
},
["Throw Paper Airplane Impact, Zeppelin"] = {
45130,
65350,
},
["Zeppelin di Carta"] = {
45131,
},
["Lancio Girocottero di Carta"] = {
45133,
},
["Throw Paper Airplane Impact, Flying Machine"] = {
45134,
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
["Sfregio Meteorico"] = {
45150,
88942,
217949,
233484,
},
["[DNT] Firework"] = {
45152,
},
["Lancio Fuochi d'Artificio"] = {
45153,
104856,
469308,
},
["Quest - Lose All Hit"] = {
45173,
},
["Maiale d'Oro"] = {
45174,
},
["Maiale d'Argento"] = {
45175,
},
["Morte Ingannata"] = {
45181,
},
["Attacco della Lama d'Aurora"] = {
45187,
45188,
45189,
},
["Campiona Linea di Faglia"] = {
45191,
},
["Filo dell'Aquilone"] = {
45192,
149049,
},
["Evocazione: Dragofalco"] = {
45193,
270965,
270967,
270968,
},
["Kite - Lightning Strike Kite Aura"] = {
45197,
},
["Clonami!"] = {
45204,
126240,
188600,
282453,
321748,
434650,
1223732,
},
["Copia Arma Secondaria"] = {
45205,
45206,
149319,
216225,
},
["Upper Deck - Kite - Lightning Periodic Aura"] = {
45207,
},
["Summon Lightning Bunny"] = {
45208,
},
[".Kite - Lightning Strike Player"] = {
45209,
},
["Attivatore 000 (Solo se Evocato)"] = {
45211,
},
["Nube della Morte di Brutallus"] = {
45212,
},
["Lightning Stormcloud Visual"] = {
45213,
},
["Spaccasole"] = {
45215,
},
["Rituale del Potere"] = {
45217,
45218,
},
["Raggio della Porta"] = {
45221,
},
["Visuale Oggetto di Zul'aman"] = {
45222,
},
["Rintocco del Gong"] = {
45225,
45226,
},
["Caduta Meteora Abissale"] = {
45227,
},
["Pirogenia"] = {
45230,
76158,
76159,
216259,
218637,
248757,
387095,
387096,
},
["Volontà Focalizzata"] = {
45242,
45243,
426401,
},
["Lame d'Ombra"] = {
45248,
121471,
245281,
245290,
246329,
246374,
253263,
253264,
253265,
255819,
255846,
255847,
255856,
255857,
255870,
255880,
255881,
255882,
255883,
255884,
255903,
255904,
255905,
255906,
255907,
257702,
258932,
273547,
279043,
},
["Kite -Sky  Lightning Strike Kite Aura"] = {
45251,
},
["Summon Sky Lightning Bunny"] = {
45253,
},
["Colpo Disorientante"] = {
45256,
216246,
216247,
216270,
218262,
},
["Karazhan - Scacchi - Uccidi Coniglietto"] = {
45259,
},
["Karazhan - Chess - Force Player to Kill Bunny"] = {
45260,
},
["Visuale Immagine dell'Ombra"] = {
45263,
},
["Cleaver Bmrglbrm's Whale Dissection"] = {
45264,
},
["Visuale Disfacimento Statico"] = {
45265,
},
["Robot a Razzo"] = {
45266,
407464,
},
["Concentrazione del Robot a Razzo"] = {
45267,
407465,
},
["Guscio di Lumaca Vuoto"] = {
45274,
},
["Hai Torcia Fiammeggiante"] = {
45275,
},
["Caduta Torcia"] = {
45277,
},
["Travestimento di Ricambio del Re Mrgl-Mrgl"] = {
45278,
},
["Winterfin Tadpole Cage Opened - Player Cast"] = {
45279,
},
["Give Torch (without missile)"] = {
45280,
},
["Sovraccarico Dardo Fulminante"] = {
45284,
214816,
290405,
290406,
429711,
},
["Sovraccarico Catena di Fulmini"] = {
45297,
218558,
290415,
290417,
429654,
},
["Borean Tundra - Valiance Keep Flavor - Queue Global Ping"] = {
45307,
},
["Anchor Here"] = {
45313,
178822,
},
["Torcia - Crea Torcia"] = {
45314,
},
["Surrender... Not!: Cancel Disguise Aura"] = {
45316,
},
["10% Danneggiamento Integrità"] = {
45317,
},
["Nebbia dei Kvaldir"] = {
45319,
45636,
50203,
54119,
68085,
228967,
231190,
233887,
240172,
},
["Sei Ri-Infetto!"] = {
45320,
},
["Restituzione Manufatto"] = {
45323,
},
["Comprensione Infusa"] = {
45324,
},
["Immobilizzato"] = {
45334,
135484,
203239,
213150,
325933,
394498,
428852,
430160,
431769,
1213157,
1250253,
},
["Pezzo d'Armatura Pesante"] = {
45335,
},
["Sovraccarico Elettrico"] = {
45336,
52341,
52492,
59038,
78999,
391967,
394890,
},
["Inciter Trigger Threat Trigger"] = {
45339,
},
["Aura della Fiamma Oscura"] = {
45343,
47300,
},
["Winterfin Tadpole Cage Opened - Cage Cast"] = {
45344,
},
["Fiamma Oscura"] = {
45345,
111585,
111587,
111609,
111628,
},
["Tocco Oscuro"] = {
45347,
91522,
},
["Tocco delle Fiamme"] = {
45348,
46080,
},
["Quest - Sunwell Daily - Ship Bombing Run Return"] = {
45353,
},
["Item - T7 Melee Trinket Base"] = {
45355,
},
["Runografia"] = {
45357,
45358,
45359,
45360,
45361,
45363,
86008,
90441,
110417,
113011,
158748,
195115,
264494,
264495,
},
["Sputa Fuoco"] = {
45369,
},
["Trasformazione di Dama Liadrin"] = {
45372,
},
["Elisir di Baccasangue"] = {
45373,
45374,
},
["Apprendista Runografo"] = {
45375,
},
["Runografo Praticante"] = {
45376,
},
["Runografo Esperto"] = {
45377,
},
["Runografo Specialista"] = {
45378,
},
["Maestro Runografo"] = {
45379,
},
["Gran Maestro Runografo"] = {
45380,
},
["Penna d'Argento"] = {
45381,
},
["Pergamena della Tempra"] = {
45382,
},
["Soffio di Fiamma di Mezza Estate"] = {
45385,
},
["Attivatore Generazione Vapore Demoniaco"] = {
45388,
},
["Visuale Raggio Vapore Demoniaco"] = {
45389,
},
["Ribbon Pole Dancer Check Aura"] = {
45390,
},
["Evocazione: Vapore Demoniaco"] = {
45391,
45392,
},
["Olio dell'Arma Benedetta"] = {
45395,
},
["Olio dell'Arma Virtuosa"] = {
45397,
},
["Demonic Vapor Trail Periodic"] = {
45399,
},
["Evocazione: Morto Fiammeggiante"] = {
45400,
},
["Rettitudine"] = {
45401,
},
["Vapore Demoniaco"] = {
45402,
46931,
},
["Beatitudine"] = {
45403,
},
["Schiacciati Sotto i Piedi"] = {
45404,
},
["Ribbon Pole Dancer Check"] = {
45405,
},
["Holiday - Midsummer, Ribbon Pole Periodic Visual"] = {
45406,
},
["Festaiolo - Applaude/Saluta"] = {
45407,
},
["Risposta Festaiolo - Applaude/Saluta"] = {
45409,
},
["Evocazione: Vapore (Traccia) Demoniaco"] = {
45410,
},
["Vapore Demoniaco Periodico"] = {
45411,
},
["Calcolo Letture Sismiche"] = {
45414,
},
["Blazing Dead Passive"] = {
45415,
},
["Piedi delle Fiamme"] = {
45416,
},
["Pioggia di Fiori Estivi"] = {
45417,
},
["Danza del Fuoco"] = {
45418,
66212,
},
["Ragnatela Avvolgente Nerub'ar"] = {
45419,
},
["Ribbon Pole Fire Spiral Visual"] = {
45421,
},
["Summon Ribbon Pole Fire Spiral Visual"] = {
45422,
},
["Evocazione: Braciere delle Fiamme Danzanti"] = {
45423,
},
["Braciere delle Fiamme Danzanti"] = {
45426,
},
["Danza del Braciere"] = {
45427,
408393,
},
["Consapevolezza Arcana"] = {
45431,
293705,
},
["Difesa della Luce"] = {
45432,
},
["Spegni Falò"] = {
45437,
},
["Apertura Prigione Arcana"] = {
45441,
46760,
},
["Flagello dell'Anima"] = {
45442,
47106,
50319,
230367,
306225,
306228,
306311,
306315,
306319,
328414,
358079,
},
["Evento Spegni Falò"] = {
45443,
},
["Benedizione del Falò"] = {
45444,
46366,
},
["Evocazione: Prigioniero Arcano"] = {
45446,
45448,
},
["Player Force-Cast Summon Arcane Prisoner"] = {
45447,
},
["Salvataggio del Prigioniero Arcano"] = {
45449,
},
["Bandiera dei Cantaguerra"] = {
45450,
168531,
},
["Cosmetic Hearthstone"] = {
45451,
83889,
101188,
181040,
},
["Arcane Prisoner Kill Credit"] = {
45456,
},
["Fireform"] = {
45457,
},
["Holiday - Midsummer, Stamp Out Bonfire, Quest Complete"] = {
45458,
},
["Visuale Canale del Fuoco"] = {
45461,
},
["Canalizzazione Cacciatore di Maghi"] = {
45465,
},
["Assalto della Morte"] = {
45470,
49998,
53639,
71489,
196752,
278223,
282160,
282751,
283525,
283526,
290550,
295906,
},
["[PH] Holiday - Midsummer - Spike - Shake"] = {
45473,
},
["[PH] Holiday - Midsummer - Spike - Summon"] = {
45475,
},
["[PH] Holiday - Midsummer - Defense"] = {
45476,
},
["Salvezza della Luce"] = {
45478,
425518,
431562,
433674,
433732,
},
["Ira della Luce"] = {
45479,
134768,
207946,
207947,
207948,
208011,
208039,
214858,
215795,
219016,
219017,
219070,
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
["Amuleto dell'Incantatore Osannato del Pozzo Solare"] = {
45481,
46569,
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
["Presa Passeggero"] = {
45485,
61178,
98869,
139012,
139715,
177133,
178405,
193710,
},
["Uovo Bruciato"] = {
45490,
},
["Raggio Viola Necrotico"] = {
45491,
47848,
145872,
},
["Web Beam"] = {
45497,
66325,
69887,
69986,
210550,
},
["Esplosione Carica di Profondità di Nitronite"] = {
45502,
},
["Posizionamento Carica di Profondità di Nitronite"] = {
45503,
},
["Liberazione Spirito di Kaskala"] = {
45504,
},
["Nerub'ar Sinkhole Credit (SW)"] = {
45505,
45506,
},
["Nerub'ar Sinkhole Credit (SE)"] = {
45507,
45508,
},
["Nerub'ar Sinkhole Credit (NW)"] = {
45509,
45510,
},
["Nerub'ar Sinkhole Credit (NE)"] = {
45511,
45512,
},
["Guerriero Cantaguerra Liberato"] = {
45514,
},
["Unità Casuale nella Ragnatela Nerub'ar"] = {
45515,
45516,
45534,
45535,
},
["Urlo di Comando"] = {
45517,
78823,
79733,
80983,
82061,
165750,
225998,
277466,
1295671,
},
["Rimuovi Penalità Soldato Liberato"] = {
45522,
},
["Penalità Soldato Liberato"] = {
45523,
},
["Mago Cantaguerra Liberato"] = {
45526,
},
["Sciamano Cantaguerra Liberato"] = {
45527,
},
["Infezione Nerub'ar"] = {
45530,
},
["Afflizione Divoratrice"] = {
45531,
},
["Peone Cantaguerra Liberato"] = {
45532,
},
["Completa Rituale dell'Antenato"] = {
45536,
},
["Cosmetic - Lightning Beam Channel"] = {
45537,
234430,
240106,
},
["Benda di Telafredda"] = {
45545,
},
["Benda Pesante di Telafredda"] = {
45546,
},
["Stufato d'Orca Succulento"] = {
45547,
},
["Cosciotto di Mammut"] = {
45549,
},
["Bistecca di Zannapiatta"] = {
45550,
},
["Spiedino di Verme"] = {
45551,
},
["Worg Arrosto"] = {
45552,
},
["Salsiccia di Rinoceronte"] = {
45553,
},
["Grigliata Mista"] = {
45554,
57301,
57337,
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
["Pinnadura Affumicata"] = {
45560,
},
["Barracuda alla Griglia"] = {
45561,
},
["Ghiozzo Gratinato"] = {
45562,
},
["Dragonetto alla Griglia"] = {
45563,
},
["Salmone Affumicato"] = {
45564,
},
["Ragnolo al Cartoccio"] = {
45565,
},
["Aringa in Salamoia"] = {
45566,
},
["Dragonetto Nordico al Cartoccio"] = {
45567,
},
["Salmone Scoppiettante"] = {
45568,
},
["Manta Impanata"] = {
45569,
},
["Trancio di Manta Imperiale"] = {
45570,
},
["Ragnolo Blu alle Spezie"] = {
45571,
},
["Totem del Fuoco di Magmoth"] = {
45575,
},
["Cosmetic - New Fire Beam Channel (Mouth)"] = {
45576,
},
["Spirit Shackle"] = {
45581,
},
["Nebbia della Corruzione"] = {
45582,
45714,
45717,
45726,
45782,
46411,
},
["Lancio Granata Gnomesca"] = {
45583,
},
["Spostamento Laterale"] = {
45585,
45633,
45635,
86140,
86143,
86144,
149871,
149964,
149965,
195462,
195465,
195467,
195486,
195491,
195495,
331387,
331388,
366223,
366224,
366279,
375319,
375689,
375690,
375691,
375768,
376609,
395421,
395423,
398944,
398945,
399044,
399045,
406110,
406705,
406706,
406784,
411732,
411733,
419181,
419182,
423574,
423575,
423669,
423738,
423739,
423741,
424095,
424124,
},
["Trigger Top Strafe"] = {
45586,
86139,
92751,
},
["Dardo Telato"] = {
45587,
45588,
431459,
431552,
431645,
434786,
443427,
449251,
449568,
451113,
457183,
457447,
458226,
},
["Carapace di Ith'rix"] = {
45593,
},
["Essenza Primordiale di Imperean"] = {
45594,
},
["Boiling Point: Churn On Health Range"] = {
45596,
},
["Boiling Point: Simmer On Health Range"] = {
45597,
},
["Boiling Point: Churn Kill Credit"] = {
45598,
},
["Boiling Point: Simmer Kill Credit"] = {
45599,
},
["Chiamata del Tappeto"] = {
45600,
45601,
},
["Cavalca Tappeto"] = {
45602,
45603,
},
["Rimuovi Chiamata del Tappeto"] = {
45604,
},
["Visione dell'Aria: Uccisione"] = {
45605,
},
["Feticcio di Kaganishu"] = {
45606,
},
["Kaganishu's Fetish Trigger"] = {
45607,
},
["Raggio della Necropoli"] = {
45609,
45612,
45613,
45615,
},
["Polline"] = {
45610,
},
["Catene Arcane"] = {
45611,
84368,
210603,
399025,
452448,
452451,
},
["Mantello del Flagello"] = {
45614,
},
["Detect Shrouded Player"] = {
45617,
},
["Trigger Middle Strafe"] = {
45622,
86138,
},
["Trigger Bottom Strafe"] = {
45623,
86136,
92750,
},
["Arcane Chains: Character Force Cast"] = {
45625,
},
["Arcane Chains: Summon Chained Mage Hunter"] = {
45626,
},
["Temple A Credit"] = {
45627,
},
["Temple B Credit"] = {
45628,
},
["Temple C Credit"] = {
45629,
},
["Arcane Chains: Chain Channel"] = {
45630,
},
["Cosmetic - Enslave Chains Self"] = {
45631,
},
["Enslaved Arcane Chains: Character Force Cast"] = {
45632,
},
["Ago Neurale"] = {
45634,
},
["Nebbia Marina"] = {
45637,
49907,
},
["Rotea Torcia"] = {
45638,
},
["Passo Laterale"] = {
45639,
},
["Visioni d'Ombra"] = {
45640,
},
["Fioritura di Fuoco"] = {
45641,
45642,
},
["Cosmetic - Create Engineering Item"] = {
45643,
},
["Juggle Torch (Catch)"] = {
45644,
},
["Rapimento: Completamento Missione"] = {
45651,
},
["Piazzamento Totem della Saggia Aeire"] = {
45653,
},
["Purificazione del Calderone"] = {
45655,
},
["Cauldron Purification (Periodic)"] = {
45656,
},
["Oscurità delle Mille Anime"] = {
45657,
46605,
238999,
239112,
239129,
239216,
243949,
},
["Richiamo della Nebbia"] = {
45658,
66308,
209154,
},
["Throw Torch OLD"] = {
45660,
},
["Geyser Pestilenziale"] = {
45663,
},
["Fulmine della Legione"] = {
45664,
191472,
},
["Torcia sul Cadavere"] = {
45667,
},
["Fulminatore Riducente Prototipo Super Avanzato di Crafty"] = {
45668,
51912,
},
["Juggle Torch (Catch, Quest)"] = {
45671,
},
["Più Grande!"] = {
45673,
45674,
1289455,
},
["Juggle Torch (Quest, Missed)"] = {
45676,
},
["Giallo"] = {
45677,
45678,
243762,
261137,
291527,
},
["Polymorph: Crafty Wobblesprocket"] = {
45683,
45684,
},
["Hah... : Magnataur On Death 2"] = {
45685,
},
["Hah... : Magnataur Kill Credit"] = {
45686,
},
["Juggle Torch (Quest, Missed, Explosion Visual)"] = {
45690,
},
["Hah... : Magnataur On Death 1"] = {
45691,
},
["Utilizzo Torcia Tuskarr"] = {
45692,
},
["Presa Torcia"] = {
45693,
},
["Birra di Capitan Rumsey"] = {
45694,
45695,
},
["Give Torch (without missile, Quest)"] = {
45696,
},
["Lenza di Verargento"] = {
45697,
},
["Fiamme del Fallimento"] = {
45699,
},
["Nebbia del Vecchio Marinaio"] = {
45700,
},
["Neural Needle Impact"] = {
45702,
},
["Chiamata del Vecchio Marinaio"] = {
45703,
},
["Guardia della Carovana Nuda - Maestro Trasformazione"] = {
45713,
},
["Allenamento di Lancio delle Torce"] = {
45716,
46630,
},
["Successo dell'Allenamento di Lancio delle Torce"] = {
45719,
46651,
},
["Hai Torcia d'Allenamento"] = {
45722,
},
["Bracieri colpiti!"] = {
45724,
},
["Display Blood Globe"] = {
45727,
},
["Evocazione: Fiore di Terra"] = {
45728,
},
["Lancio Fiore di Terra"] = {
45729,
},
["Amo Affilato"] = {
45731,
},
["Arcane Chains: Chain Channel II"] = {
45735,
},
["Incontra Mootoo"] = {
45736,
},
["Dardo delle Fiamme"] = {
45737,
45740,
45741,
75540,
77370,
144568,
144570,
162351,
162369,
219202,
246923,
262166,
289357,
376063,
377447,
383224,
383225,
428563,
456772,
},
["Abduction: Quest Complete (Force Cast)"] = {
45739,
},
["Supremazia di Battaglia"] = {
45743,
},
["It Was The Orcs, Honest!: Plant Banner Kill Credit"] = {
45744,
},
["Cannone dei Cantaguerra"] = {
45745,
45747,
},
["Esplosione Dardo delle Fiamme"] = {
45746,
},
["Lascia Mina dei Cantaguerra"] = {
45749,
45751,
45752,
45753,
45754,
45755,
45756,
45757,
},
["Barriera di Mine di Terra"] = {
45750,
},
["Camuffamento da Orco Cantaguerra"] = {
45759,
45760,
45762,
},
["Cristallo del Vuoto Distrutto"] = {
45765,
},
["Detonazione Mina"] = {
45768,
49330,
82702,
262348,
275096,
279826,
440519,
463740,
470687,
},
["Radiosità del Pozzo Solare"] = {
45769,
},
["Infezione del Flagello"] = {
45771,
46708,
},
["Infusione d'Ombra"] = {
45772,
71516,
92048,
92050,
170180,
184237,
251587,
271814,
308083,
440626,
1277554,
1293968,
1298490,
},
["Cosmetic - Divine Shield Blue"] = {
45775,
},
["Raggio di Salrand"] = {
45777,
},
["Fissione di Vilfuoco"] = {
45779,
},
["Lancio Detonatore dello Scudo di Beryl"] = {
45780,
},
["Evocazione: Demonio del Vilfuoco"] = {
45781,
46464,
174750,
},
["Clone del Riflesso Sinistro"] = {
45785,
},
["Catene dell'Angoscia"] = {
45788,
332216,
332217,
332223,
332951,
365209,
365212,
365219,
365221,
365222,
366946,
366947,
369808,
},
["Test Evocazione: Incantesimo"] = {
45789,
},
["Evocazione: Detonatore di Beryl"] = {
45791,
},
["Juggle Torch (Other, Slow)"] = {
45792,
196714,
},
["Rema"] = {
45795,
},
["Esplosione dello Scudo di Beryl"] = {
45796,
},
["Radiazione Arancione"] = {
45797,
45857,
},
["Custom 04 State"] = {
45798,
},
["Custom 05 State"] = {
45799,
},
["Custom 08 State"] = {
45800,
},
["Soldato Morto"] = {
45801,
},
["Aberrazione Evocata"] = {
45802,
},
["Custom Impact 06"] = {
45803,
},
["Custom Impact 07"] = {
45804,
},
["Rilascio Aberrazione"] = {
45805,
45949,
},
["Juggle Torch (Other, Medium)"] = {
45806,
196716,
},
["Apertura Gabbia del Flagello"] = {
45807,
},
["Catene di Har'koa"] = {
45808,
51577,
51579,
1261793,
1261794,
1261795,
},
["Evocazione: Cassetta di Sicurezza di Salrand"] = {
45809,
},
["Cosmetic - Egg State"] = {
45814,
},
["Juggle Torch (Other, Fast)"] = {
45816,
196717,
},
["Raggio del Calderone della Piaga"] = {
45820,
},
["Maestro di Guerra Brinarossa"] = {
45822,
},
["Maestro di Guerra della Torre Granguardia"] = {
45823,
},
["Maestro di Guerra Occidentale dei Lupi Bianchi"] = {
45824,
},
["Anello della Fiamma Blu"] = {
45825,
},
["Maestro di Guerra Orientale dei Lupi Bianchi"] = {
45826,
},
["Maresciallo di Dun Baldar Settentrionale"] = {
45828,
},
["Maresciallo di Dun Baldar Meridionale"] = {
45829,
},
["Maresciallo Cordipietra"] = {
45830,
},
["Maresciallo Algidala"] = {
45831,
},
["Arcaneform"] = {
45832,
48019,
},
["Potenza dello Stormo Blu"] = {
45833,
224119,
},
["Semi Purificatori di Alta Mesa"] = {
45834,
},
["Polvere Inibitoria di Bixie"] = {
45835,
},
["Evocazione: Draco Blu"] = {
45836,
},
["Stop the Plague/There's Something...: Kill Credit"] = {
45837,
},
["Immunità Possessione Draco"] = {
45838,
},
["Vendetta dello Stormo Blu"] = {
45839,
},
["Guida la Nave del Timoniere (Capitano)"] = {
45841,
},
["Imprisoned Sorcerer (Quest Invis)"] = {
45842,
},
["Imprisoned Sorcerer (Detect Quest Invis)"] = {
45844,
},
["Canalizzazione del Gelo"] = {
45846,
75427,
110492,
117435,
176071,
192353,
194346,
258684,
369405,
374813,
384966,
1221449,
1303852,
},
["Scudo del Blu"] = {
45848,
47314,
},
["Scossa Visuale - Tremore"] = {
45849,
},
["Evocazioni Ghoul"] = {
45850,
45861,
},
["Cosmetic - Dragon's Breath"] = {
45852,
389126,
},
["Rilevazione Depressione"] = {
45853,
},
["Prigioniero al Seguito"] = {
45854,
},
["Esplosione di Gas"] = {
45855,
151735,
},
["Soffio: Celerità"] = {
45856,
49725,
},
["Soffio: Rivitalizzazione"] = {
45860,
},
["Cosmetic - Incinerate to Random Target"] = {
45863,
},
["Missile d'Anima"] = {
45864,
72585,
127642,
306872,
352700,
},
["Corrosione"] = {
45866,
70749,
70751,
313461,
406891,
406895,
406902,
406946,
407406,
407413,
407433,
407697,
407714,
407806,
419315,
419358,
434579,
439785,
},
["Ripetitore d'Anima di Talramas"] = {
45867,
},
["Fulmini Casuali Periodici (20 m, 1 s)"] = {
45869,
386106,
},
["Arcane / Lightning Charge Power State"] = {
45870,
},
["Arcane / Lightning Charge Power State (0.1 scale)"] = {
45871,
},
["Mount Main State"] = {
45873,
},
["Discesa dalla Cavalcatura"] = {
45874,
49249,
162175,
162570,
164493,
165505,
175755,
316404,
371419,
377042,
442986,
443007,
443012,
473551,
1246642,
1258776,
1294988,
},
["Impeto"] = {
45876,
45901,
46384,
46385,
55218,
55219,
55220,
55221,
59823,
81022,
91813,
100803,
121818,
130201,
131538,
149957,
150912,
150914,
150917,
150948,
151357,
151358,
151359,
151361,
155247,
155248,
155416,
155531,
157411,
165622,
165625,
165631,
165635,
166646,
178875,
193923,
193924,
198099,
198108,
198905,
201430,
201591,
201594,
201610,
201631,
223242,
226728,
229696,
229697,
229698,
234053,
234060,
234488,
234490,
234491,
234496,
261515,
261518,
261519,
261522,
261523,
263587,
263590,
322331,
340416,
362410,
362411,
364944,
365080,
373347,
375541,
383825,
395217,
458365,
458368,
458377,
458384,
458387,
460478,
463578,
463579,
463580,
463582,
1250068,
1254944,
1258344,
1258345,
1262010,
1262064,
1262090,
1288472,
1288476,
1290695,
1290696,
1301392,
1301395,
},
["Rilascio del Kodo"] = {
45877,
},
["Gemello Molto Malvagio"] = {
45878,
},
["Scogliera d'Ambra verso Promontorio di Beryl"] = {
45883,
},
["Evocazione: Nube della Morte di Brutallus"] = {
45884,
},
["Fiammetta"] = {
45887,
236884,
},
["Concentrazione della Fiammetta"] = {
45888,
},
["Detonazione della Fiammetta"] = {
45889,
},
["Fiammetta Rovente"] = {
45890,
},
["Evocazione: Riflesso Sinistro"] = {
45891,
},
["Riflesso Sinistro"] = {
45892,
330939,
332909,
333979,
339178,
366166,
},
["Classe del Riflesso Sinistro"] = {
45893,
},
["Penalità Danni Aggiuntivi"] = {
45899,
},
["Assalto di Sangue"] = {
45902,
52374,
52377,
59130,
60945,
61696,
220890,
},
["Scelta Bersaglio della Torcia"] = {
45907,
},
["Scudo della Sofferenza"] = {
45908,
50329,
},
["Palla di Fuoco del Drago Mago da Guerra"] = {
45913,
},
["Rimuovi Bandiere Trasportate"] = {
45919,
},
["On Getry's Quest"] = {
45924,
},
["Ahune - Summoning Rhyme Aura"] = {
45926,
},
["Evocazione: Amico"] = {
45927,
},
["Ahune - Summoning Rhyme Spell 1"] = {
45928,
},
["Ahune - Summoning Rhyme Spell 3"] = {
45929,
},
["Ahune - Summoning Rhyme Spell, make bonfire"] = {
45930,
},
["Apertura Ninnolo"] = {
45932,
45933,
},
["Demonio Oscuro"] = {
45934,
45936,
45943,
45944,
},
["Cosmetic - Chain Lightning (Impact - Self only)"] = {
45935,
},
["Ahune - Summoning Visual 1"] = {
45937,
},
["Ahune - Summoning Visual 1.5"] = {
45938,
},
["Summon Ahune's Loot"] = {
45939,
},
["Catene della Prigione di Evanor"] = {
45940,
},
["Summon Ahune's Loot Missile"] = {
45941,
},
["Evocazione: Alluvius"] = {
45942,
},
["Ahune - Slippery Floor"] = {
45945,
},
["Scivolato!"] = {
45946,
127558,
245008,
},
["Scivolata"] = {
45947,
61174,
110207,
134535,
142752,
191556,
191557,
214548,
214549,
214550,
229142,
229144,
229148,
230040,
230041,
230042,
230043,
283275,
301217,
301227,
301611,
301612,
360868,
},
["Rivestimento d'Olio"] = {
45948,
},
["Evocazione: Servitore 1"] = {
45951,
},
["Evocazione: Servitore 2"] = {
45952,
},
["Evocazione: Servitore 3"] = {
45953,
},
["Scudo di Ahune"] = {
45954,
},
["Aura di Controllo della Sparizione del Servitore"] = {
45955,
},
["Avverti Alleanza"] = {
45956,
45958,
},
["Scorta Disertore dell'Alleanza"] = {
45957,
45961,
45981,
},
["Tempesta Astrale"] = {
45959,
},
["Fulmine del Vapore Fatuo"] = {
45960,
},
["Aura di Sporasangue"] = {
45962,
},
["Richiamo Disertore dell'Alleanza"] = {
45963,
45975,
},
["Find Opening Visual"] = {
45964,
},
["Raggio degli Acchiappafantasmi"] = {
45967,
},
["Plane Spot Taken -> Potential Advance Message"] = {
45968,
},
["Plane Spot Available -> Potential Message"] = {
45969,
},
["Plane Check for Available"] = {
45970,
},
["Razzi Terra-Terra"] = {
45971,
74284,
131000,
},
["Esplosione Bomba"] = {
45972,
273209,
275558,
},
["Evocazione: Macchina Volante della Chiusa d'Acciaio"] = {
45973,
},
["Apertura Portale"] = {
45976,
45977,
46811,
67864,
200596,
318897,
327154,
327625,
327626,
327627,
327628,
327629,
327630,
327631,
352404,
413969,
419600,
421205,
423825,
440131,
456358,
473417,
1239175,
1241170,
1247317,
1278761,
1293106,
},
["Evocazione: Evocatore delle Sentinelle del Vuoto"] = {
45978,
},
["Raggio Elementale"] = {
45979,
},
["Iniezione Rimaledicente"] = {
45980,
},
["Evocazione: Padre Rifugiato"] = {
45982,
},
["Player Force Cast"] = {
45983,
46486,
},
["Mani Calde"] = {
45984,
},
["Tocco Fiammeggiante"] = {
45985,
160111,
160112,
160354,
330397,
},
["Arrosto di Spore"] = {
45986,
},
["Malattia di Sporasangue"] = {
45987,
},
["Evocazione: Sentinella del Vuoto"] = {
45988,
},
["Evocazione: Void Sentinel Summoner Visual"] = {
45989,
},
["Raccolta del Petrolio"] = {
45990,
},
["Evocazione: Raccoglitore di Petrolio"] = {
45991,
},
["Trasporto - da Scogliera d'Ambra a Piattaforma Promontorio di Beryl"] = {
45992,
},
["Raggio del Meccano-Ragno"] = {
45993,
},
["Open Portal Periodic"] = {
45994,
},
["Rovina di Sporasangue"] = {
45995,
45997,
46010,
},
["Oscurità"] = {
45996,
46268,
46269,
109413,
116575,
117701,
137382,
137393,
138682,
138683,
138684,
184674,
184682,
184902,
196718,
203130,
203131,
207759,
209426,
228383,
232006,
232007,
278372,
285477,
288557,
307807,
309906,
311657,
312160,
320420,
336254,
339511,
340334,
347403,
348426,
360163,
360167,
361628,
397309,
397310,
397311,
398130,
398131,
398132,
444413,
457443,
457504,
462021,
473435,
1271537,
1271605,
1271606,
1271649,
1271809,
1276793,
1277239,
1279379,
1279380,
},
["Oscurità Periodica"] = {
45998,
},
["Darkness Pre-effect"] = {
45999,
},
["Evocazione: Demonio Oscuro"] = {
46000,
46001,
46002,
46003,
46004,
46005,
46006,
46007,
46263,
},
["Energia Negativa"] = {
46008,
46285,
46289,
230329,
},
["Energia Negativa Periodica"] = {
46009,
46284,
},
["Oil Coat (small)"] = {
46011,
},
["Veleno di Sporasangue"] = {
46012,
},
["Evocazione: Dama Evanor"] = {
46013,
},
["In Aria"] = {
46014,
406073,
406074,
412473,
430865,
1243609,
1243617,
1243621,
1243662,
1243665,
1243666,
1243670,
},
["Raggio Nero"] = {
46015,
46016,
72735,
},
["Evocazione: Tremazinga"] = {
46017,
},
["Teletrasporto: Reame Spettrale"] = {
46019,
},
["Teletrasporto: Reame Normale"] = {
46020,
},
["Evocazione: Sopravvissuto di Frizzapistone"] = {
46022,
},
["Riprogrammazione"] = {
46023,
66778,
},
["Robot Reprogrammed Kill Credit"] = {
46027,
},
["Player Force Cast - 55-D Collect-a-tron"] = {
46032,
},
["Evocazione: Raccoglitron 55-D Riprogrammato"] = {
46034,
},
["Evocazione: Berserker"] = {
46037,
46040,
83701,
},
["Evocazione: Mago delle Furie"] = {
46038,
46039,
},
["Evocazione: Elfi del Sangue"] = {
46041,
},
["Evocazione: Blood Elves Script"] = {
46050,
},
["Torch Toss (land)"] = {
46054,
},
["Penetrazione Magica Migliorata 43"] = {
46055,
},
["Player Force Cast - Defendo-tank 66D"] = {
46057,
},
["Evocazione: Meccano-Ragno 66D Riprogrammato"] = {
46058,
},
["Penetrazione Magica Migliorata 40"] = {
46060,
},
["Player Force Cast - Scavenge-bot 004-A8"] = {
46062,
},
["Evocazione: Saprobot 004-A8 Riprogrammato"] = {
46063,
},
["Scogliera d'Ambra verso Ibernia"] = {
46064,
},
["Player Force Cast - Scavenge-bot 005-B6"] = {
46065,
},
["Evocazione: Saprobot 005-B6 Riprogrammato"] = {
46066,
},
["Player Force Cast - Sentry Bot 57-K"] = {
46067,
},
["Evocazione: Avvistabot 57-K Riprogrammato"] = {
46068,
},
["Fallimento dell'Allenamento di Lancio delle Torce"] = {
46070,
},
["Evocazione: Creatura del Vuoto"] = {
46071,
145901,
},
["Piazzamento Esca per Lupi"] = {
46072,
},
["Rimozione Torce"] = {
46074,
46084,
},
["Evocazione: Escrementi di Lupo"] = {
46075,
},
["Archmage Evanor (Quest Invis)"] = {
46076,
},
["Manto del Cultista della Morte"] = {
46077,
},
["Visione Virtuosa"] = {
46078,
},
["Detect Archmage Evanor (Detect Quest Invis)"] = {
46079,
},
["Successo dell'Allenamento di Afferrare al Volo le Torce"] = {
46081,
46654,
},
["Juggle Torch (Catch, Quest Accepted)"] = {
46083,
},
["Piazzamento Pelliccia Finta"] = {
46085,
},
["Impulso dell'Ombra Periodico"] = {
46086,
},
["Impulso dell'Ombra"] = {
46087,
78649,
78650,
183173,
1231341,
},
["Evocazione: Rifugiato Solitario"] = {
46094,
},
["Furia Magica"] = {
46102,
},
["Midsummer - Ahune - Summon Minion, Lower"] = {
46103,
},
["In Trappola!"] = {
46104,
121970,
125822,
125824,
218191,
277421,
356336,
356340,
378456,
389570,
431950,
},
["Lancio Torcia (Ombra)"] = {
46105,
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
["Lancio Torcia (Ombra), Veloce"] = {
46117,
},
["Lancio Torcia (Ombra), Medio"] = {
46118,
},
["Benedizione dei V.V.F."] = {
46119,
},
["Lancio Torcia (Ombra), Lento"] = {
46120,
},
["Lancio Torcia (Ombra), Auto"] = {
46121,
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
["Summon Minion Missile, Minion 2"] = {
46143,
},
["Corazza Feroce di Korio Duro"] = {
46144,
},
["Schiaffo Freddo"] = {
46145,
46198,
},
["[PH] Ahune  Spanky Hands"] = {
46146,
},
["Karen Mangia"] = {
46147,
},
["Dardo d'Energia Periodico"] = {
46156,
},
["Inceneritore V.V.F."] = {
46157,
46158,
},
["Evocazione: Fregi del Pilota"] = {
46166,
},
["Planning for the Future: Create Snowfall Glade Pup Cover"] = {
46167,
},
["Biscotto per Mascotte"] = {
46168,
},
["Distruzione Rottami"] = {
46171,
},
["Summon Minion Missile, Higher"] = {
46176,
},
["Apertura Tutti i Portali"] = {
46177,
},
["Trasformazione Visuale Missile"] = {
46178,
46208,
},
["Unstable Living Flare Cosmetic"] = {
46196,
},
["Razzo Fatuo X-51"] = {
46197,
},
["Razzo Fatuo X-51 X-TREME"] = {
46199,
},
["Mammoth Calf Credit"] = {
46200,
},
["Distruzione Trappola per Mammut"] = {
46201,
},
["Generatore Meteorologico dei Goblin"] = {
46203,
},
["Trasformazione Visuale Missile Periodica"] = {
46205,
},
["Mazzo superiore - Razzo Cavalcabile"] = {
46206,
},
["Evocazione: Entropius"] = {
46217,
46818,
},
["Distruzione Ardente"] = {
46218,
47287,
130083,
418217,
},
["Sangue Animale"] = {
46221,
46222,
},
["Entropius Cosmetic Spawn"] = {
46223,
},
["TempSmite"] = {
46224,
},
["Cosmetic - Huge Explosion - Test"] = {
46225,
},
["Medaglione dell'Immunità"] = {
46227,
},
["Buco Nero (Passivo)"] = {
46228,
},
["Evocazione: Infernale Fiammeggiante"] = {
46229,
},
["Effetto Buco Nero"] = {
46230,
},
["Mammoth Calf Escort Credit"] = {
46231,
},
["Chiama Orfano di Mammut"] = {
46232,
46233,
},
["Empatia Bestiale"] = {
46234,
},
["Black Hole Visual 2"] = {
46235,
},
["Close Opening Visual"] = {
46236,
},
["Congeda Mammut Orfano"] = {
46237,
},
["Singolarità"] = {
46238,
171346,
171350,
171355,
186549,
362207,
362213,
363634,
363773,
365667,
1217454,
1217457,
},
["Carica Fiera"] = {
46239,
218890,
},
["Evocazione: Vilguardia Assassina"] = {
46241,
},
["Black Hole Summon Visual"] = {
46242,
},
["Evocazione: Araldo della Morte della Spada d'Ombra"] = {
46245,
46246,
},
["Black Hole Summon Visual 2"] = {
46247,
},
["Cavalca Mammut Lanoso Adulto"] = {
46260,
},
["Void Zone Periodic"] = {
46262,
},
["Void Zone Effect"] = {
46264,
},
["Void Zone Pre-effect Visual"] = {
46265,
},
["Brucia Mana"] = {
46266,
46267,
},
["Oshu'gun Cloud Invisibility"] = {
46272,
},
["Occhiali Multifase"] = {
46273,
46808,
},
["Provocazione del Devastatore"] = {
46276,
},
["Dolore Crescente"] = {
46277,
46278,
},
["Lettura Multifase"] = {
46281,
},
["Buco Nero"] = {
46282,
62168,
62169,
138601,
138605,
169851,
172610,
183790,
186546,
186547,
229042,
229044,
371919,
371920,
371921,
419754,
419761,
419970,
419989,
420104,
420107,
420184,
1214719,
1222199,
1222274,
1222305,
1224400,
1230169,
1232987,
1233399,
1241228,
1246786,
1247807,
1262283,
1290082,
1296955,
1298741,
},
["Battito del Congedo del Famiglio Tranciaspina"] = {
46286,
},
["Difesa Infernale"] = {
46287,
},
["Spazzata del Tentacolo"] = {
46290,
93708,
},
["Soffio del Cataclisma"] = {
46292,
},
["Canzone della Vittoria di K'iru"] = {
46302,
},
["Rabbia Vendicatrice"] = {
46305,
},
["Creazione Frammento del Fuoco della Rovina"] = {
46306,
},
["Uccisione Sfera della Chiaroveggenza"] = {
46307,
},
["Find Opening Impact Visual"] = {
46309,
},
["Lascia Alabarda da Guerra"] = {
46310,
},
["NPC Juggle Torch (Catch)"] = {
46313,
},
["Ahune - Slippery Floor Ambient"] = {
46314,
},
["Carica del Mammut"] = {
46315,
55982,
390778,
390780,
391735,
392589,
394014,
},
["Ruggito Tonante"] = {
46316,
254872,
322093,
},
["Calpestamento del Mammut"] = {
46317,
55980,
457660,
},
["Captured Totem Credit Master"] = {
46318,
},
["Slippery Floor Ambient Periodic"] = {
46320,
},
["NPC Juggle Torch"] = {
46321,
102882,
102888,
},
["NPC Juggle Torch (Juggling)"] = {
46322,
},
["Captured Totem (Aux)"] = {
46323,
},
["NPC Juggle Torch (No Catch)"] = {
46325,
},
["NPC Juggle Torch II"] = {
46326,
},
["Captured Totem (Aux2)"] = {
46328,
},
["Sunwell Camera Bind Sight"] = {
46330,
},
["Istruttore: Disimpara Talenti"] = {
46331,
},
["Alito di Fuoco di Mezza Estate"] = {
46332,
},
["Find Opening Beam End"] = {
46333,
},
["Evocazione: Nedar"] = {
46335,
},
["Beam Attack against Ahune"] = {
46336,
},
["Travestimento da Granchio"] = {
46337,
},
["Evocazione: Jenny"] = {
46338,
},
["Camuffamento da Falò"] = {
46339,
},
["Casse Trasportate"] = {
46340,
},
["Find Opening Visual Trigger"] = {
46341,
},
["Abbandono Cassa"] = {
46342,
},
["Teletrasporto: Caverne del Tempo"] = {
46343,
},
["Find Opening Visual Trigger (Channel)"] = {
46345,
},
["Esca Irresistibile"] = {
46346,
48580,
},
["Creatura Lenta"] = {
46348,
},
["Fondi Korio Indurito"] = {
46353,
},
["Trigger Jenny Credit"] = {
46357,
},
["Give Jenny Credit"] = {
46358,
},
["Summon Ice Spear Bunny"] = {
46359,
},
["Respinta della Lancia di Ghiaccio"] = {
46360,
},
["Rete Rinforzata"] = {
46361,
},
["Consegna Kit d'Emergenza"] = {
46362,
},
["Beam Attack against Ahune 2"] = {
46363,
},
["Prigione di Anveena"] = {
46367,
},
["Suona il Corno Cenariano"] = {
46368,
},
["Evocazione: Oggetto Lancia di Ghiaccio"] = {
46369,
},
["Ice Spear Control Aura"] = {
46371,
},
["Ice Spear Target Picker"] = {
46372,
},
["Windsoul Totem Periodic"] = {
46373,
},
["Aura Totem dell'Anima Ventosa"] = {
46374,
},
["An Innocent Disguise: Quest Complete"] = {
46375,
},
["Anima Ariosa"] = {
46376,
},
["Uccisione Totem"] = {
46377,
},
["Windsoul Credt"] = {
46378,
},
["Piazzamento Totem dell'Anima Ventosa"] = {
46379,
},
["Summon Minion Missile, Minion 3"] = {
46382,
},
["Stordimento Cenariano"] = {
46383,
},
["Trattamento Pelle di Caribù"] = {
46387,
},
["Vigore della Torre Orientale dei Lupi Bianchi"] = {
46388,
},
["Vigore dei Lupi Bianchi"] = {
46389,
350607,
},
["Onore dei Piccatonante"] = {
46390,
46391,
},
["Bombardamento di Ghiaccio"] = {
46396,
},
["Ice Bombard"] = {
46397,
},
["Ice Bombardment Dest Picker"] = {
46398,
},
["Trasferimento Energetico"] = {
46399,
217933,
263336,
263349,
263350,
311264,
311265,
450631,
1236240,
1236243,
1236252,
},
["Arma a Vapore"] = {
46400,
},
["Cosmetic - Cannon Impact"] = {
46401,
78227,
},
["Riapparizioni di Ahune"] = {
46402,
},
["Pietraurora Rapida"] = {
46403,
},
["Talasite Vigorosa"] = {
46405,
},
["Detonazione Rigida"] = {
46406,
46887,
60542,
},
["Minion 2 Beam, Self Root"] = {
46408,
},
["Risucchio Energetico di Anveena"] = {
46410,
},
["Stordimento Personale di Ahune"] = {
46416,
},
["Master the Storm: Storm Tempest On Health Range"] = {
46417,
},
["Master the Storm: Storm Tempest Kill Credit"] = {
46418,
},
["Cosmetic - Explosion"] = {
46419,
60081,
64079,
76841,
290828,
290829,
294893,
},
["Evento - FINE"] = {
46420,
},
["Evento - Sciamani trovano apertura"] = {
46421,
},
["Evento - Sciamani cercano apertura"] = {
46422,
},
["Nevoso"] = {
46423,
},
["Potere della Tempesta"] = {
46424,
46432,
139188,
266162,
266479,
266480,
274824,
285247,
285434,
285435,
304889,
304890,
385793,
},
["Dentino"] = {
46425,
},
["Chuck"] = {
46426,
},
["Weakness to Lightning: Quest Accept Force Cast"] = {
46429,
},
["Sincronizza Salute"] = {
46430,
59413,
},
["Respinta di Ahune e Neve"] = {
46433,
},
["Display Transport Globe"] = {
46439,
},
["Lampo di Oscurità"] = {
46442,
49668,
59004,
170784,
},
["Weakness to Lightning: Kill Credit Direct to Player"] = {
46443,
},
["Weakness to Lightning: Cast on Master Script Effect"] = {
46444,
},
["Weakness to Lightning: Kill Credit from Pet"] = {
46445,
},
["Weakness to Lightning: Cancel Power of the Storm Aura"] = {
46446,
},
["Effetto del Portale: Naxxanar Inferiore"] = {
46447,
},
["Effetto del Portale: Naxxanar Superiore"] = {
46448,
47277,
},
["Effetto del Portale: Acropoli"] = {
46449,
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
["Gelo Roccioso"] = {
46458,
46576,
},
["Marchio dell'Assassino"] = {
46459,
143480,
145561,
},
["Gelo Roccioso, Interno"] = {
46465,
},
["Teletrasporto e Trasformazione"] = {
46473,
},
["Sacrificio di Anveena"] = {
46474,
},
["Attivazione Protettore Lamasole"] = {
46475,
},
["Protettore Lamasole Attivato"] = {
46476,
},
["Raggio di Naxxanar 1"] = {
46477,
},
["Folata di Malattia"] = {
46481,
},
["Raggio di Naxxanar 2"] = {
46482,
},
["Malattia Instabile"] = {
46483,
46484,
},
["Liberazione Anima"] = {
46485,
173803,
182355,
327185,
364592,
412592,
413009,
413032,
1296563,
},
["Evocazione: Anima di Gnomo"] = {
46488,
},
["Raggio di Naxxanar 3"] = {
46521,
},
["Scarica Gelida"] = {
46541,
},
["Aura Gelida"] = {
46542,
46885,
236589,
236590,
373817,
395953,
},
["Evocazione: Carrello"] = {
46545,
},
["Attivazione Rifabbricatore"] = {
46547,
},
["Colpo Secco"] = {
46548,
46566,
181305,
185780,
187165,
187167,
236367,
236368,
},
["Chill, Internal Shifter"] = {
46549,
},
["Weakness to Lightning: On Quest Complete"] = {
46550,
},
["Tiro Assassino"] = {
46557,
},
["Forma Sacra"] = {
46565,
248948,
},
["[DND] Ribbon Pole Dancer XP"] = {
46570,
},
["Brucia Grano"] = {
46574,
},
["Evocazione: Grano di Borgoardito"] = {
46575,
},
["Ferito"] = {
46577,
77619,
96691,
97424,
119812,
120151,
130763,
130851,
138919,
138920,
145350,
146635,
148128,
155569,
163790,
168215,
170027,
182726,
186049,
189201,
190251,
191344,
191483,
197704,
198115,
200536,
208619,
209720,
214528,
218268,
219413,
224111,
224547,
227009,
229079,
233061,
233537,
233839,
235560,
245970,
246309,
250085,
253801,
255521,
255800,
258141,
261835,
267154,
273873,
279598,
282382,
284887,
284888,
297249,
297945,
298676,
298686,
298687,
300342,
303714,
309890,
310672,
316842,
330726,
336702,
342271,
346304,
350661,
352852,
352980,
354060,
355453,
365354,
370226,
373659,
376708,
377142,
377945,
384892,
400221,
400363,
403831,
405388,
406717,
421805,
423371,
425050,
426863,
429895,
430252,
431433,
432546,
434087,
434094,
439663,
449762,
450011,
450014,
457023,
463181,
464179,
464180,
469737,
471685,
1213275,
1213280,
1225980,
1231078,
1232107,
1232120,
1237385,
1239143,
1241225,
1254652,
1254653,
1254654,
1265409,
1267027,
1277862,
1289046,
1300800,
1300807,
1303807,
1303841,
},
["Mortefredda"] = {
46578,
46579,
46629,
46662,
},
["Cosmetic - Eat"] = {
46581,
394615,
},
["Cosmetic - Drink"] = {
46583,
70620,
},
["Rianimazione Cadavere"] = {
46585,
114262,
165765,
250454,
250487,
257846,
257855,
257867,
258309,
272183,
295947,
317006,
319992,
323252,
323838,
324000,
324009,
324016,
324023,
324025,
324066,
325009,
328974,
372826,
372831,
372844,
391761,
391909,
391918,
1217833,
1235369,
1242866,
},
["Quasi Morto"] = {
46586,
312356,
1250012,
1253905,
},
["Ninja Grenade [PH]"] = {
46590,
},
["Espressione Eroica"] = {
46591,
},
["Summon Ahune Lieutenant"] = {
46592,
},
["Missile e Raggio del Combattimento dei Fuochi Fatui"] = {
46593,
},
["Summon Ice Stone Lieutenant, Trigger"] = {
46595,
},
["Scudo Eterno"] = {
46596,
},
["Diamante Terra Tempestosa Perpetuo"] = {
46597,
},
["Utilizzo Veicolo Hardcoded"] = {
46598,
86319,
125095,
125684,
237873,
292280,
305112,
},
["Cucciolo di Fenice"] = {
46599,
179160,
375084,
},
["Mana del Fuoco Celeste Cinereo"] = {
46600,
},
["Diamante Fuoco Celeste Cinereo"] = {
46601,
},
["Force Wisp Flight Missile"] = {
46603,
},
["Tillinghast's Plague Canister Dummy"] = {
46606,
},
["Arpione del Draco"] = {
46607,
156973,
},
["Sangue di Drago Rosso"] = {
46620,
},
["Trasporto Worg"] = {
46621,
},
["Summon Ahune's Loot, Heroic"] = {
46622,
},
["Summon Ahune's Loot Missile, Heroic"] = {
46623,
},
["Green Tendril Beam"] = {
46624,
},
["Spazzata Alata"] = {
46625,
46626,
46627,
373725,
373734,
373737,
},
["Zampalesta Bianco"] = {
46628,
},
["Cavalcatura Worg"] = {
46631,
},
["Ghiaccio Spezzato"] = {
46637,
46638,
47030,
204710,
212525,
},
["Player Dummy to Blue Drake"] = {
46641,
},
["5.000 monete d'oro"] = {
46642,
},
["Falce del Signore del Gelo"] = {
46643,
207230,
283556,
372331,
1230930,
1230933,
1237388,
1237652,
},
["Massimizza Lealtà e Felicità del Famiglio"] = {
46649,
},
["Apertura Porta Posteriore Brutallus"] = {
46650,
46652,
},
["Campione di Malogrido"] = {
46655,
46656,
},
["Profugo di Taunka'le"] = {
46657,
46658,
},
["Richiama Profugo"] = {
46659,
46667,
},
["Fiammetta Estinta"] = {
46660,
},
["Palla di Neve Enorme"] = {
46661,
},
["Azione Casuale Profugo"] = {
46663,
46669,
},
["Cosmetic - Portal Beam"] = {
46664,
},
["Nexus Portal Beam"] = {
46665,
},
["WHEE!"] = {
46668,
98842,
134815,
290058,
290167,
423942,
},
["Mostro Transboreale"] = {
46670,
},
["Capture Trigger"] = {
46673,
},
["Soggiogato"] = {
46675,
75039,
254703,
291289,
339408,
339843,
436142,
441439,
1289624,
},
["Across Transborea Complete"] = {
46676,
},
["Profugo Raggiunge Dracombra"] = {
46677,
},
["Drake Vomit, Periodic"] = {
46678,
},
["Cosmetic - Low Poly Blue Fire"] = {
46679,
},
["Kebab d'Orso"] = {
46684,
},
["Borean Tundra - Quest - Thassarian Flay"] = {
46685,
},
["Create Tamed Warp Stalker"] = {
46686,
},
["Polpette d'Orso"] = {
46688,
},
["Creazione Fiamma di Lunargenta"] = {
46689,
},
["Creazione Fiamma di Exodar"] = {
46690,
},
["Cucciolo di Draco Soggiogato"] = {
46691,
},
["Sparizione Profugo"] = {
46692,
},
["Auree Stringa"] = {
46693,
84680,
},
["Separazione dell'Anima"] = {
46695,
},
["Drake Turn-in"] = {
46696,
},
["Stivali Razzo Extremi Leggeri"] = {
46697,
},
["Non Richiede Munizioni"] = {
46699,
},
["Rottura"] = {
46700,
144229,
151482,
173533,
186538,
187068,
210028,
210989,
217073,
252320,
269677,
270539,
277476,
284290,
311972,
312001,
312003,
317649,
344424,
366402,
374424,
417201,
433144,
1266675,
1266676,
1266946,
1274455,
1275057,
1275429,
1275539,
1276173,
1276202,
1286897,
},
["Drake Completion Ping"] = {
46702,
},
["Completa Rogo"] = {
46703,
},
["Palla di Fuoco di Raelorasz"] = {
46704,
},
["Distruzione Drachi"] = {
46707,
},
["Has Completed all Torch Quests"] = {
46709,
},
["Set Flag: all torch returning quests are complete"] = {
46711,
},
["Trasmutazione Metalli"] = {
46713,
},
["Trasmutazione Elementi"] = {
46714,
},
["Trasmutazione Gemme"] = {
46715,
},
["Famiglio - Segugio Distorcente"] = {
46716,
},
["Famiglio - Pipistrello"] = {
46717,
},
["Famiglio - Cinghiale"] = {
46718,
46758,
},
["Famiglio - Mangiacarogne"] = {
46719,
},
["Famiglio - Felino"] = {
46720,
},
["Famiglio - Dragofalco"] = {
46721,
},
["Famiglio - Manta Fatua"] = {
46722,
},
["Famiglio - Rapace"] = {
46723,
},
["Famiglio - Raptor"] = {
46724,
},
["Famiglio - Devastatore"] = {
46725,
},
["Famiglio - Scorpide"] = {
46726,
},
["Famiglio - Serpente"] = {
46727,
},
["Famiglio - Ragno"] = {
46728,
},
["Famiglio - Serpente Volante"] = {
46729,
},
["Famiglio - Lupo"] = {
46730,
325767,
},
["Cosmetic - Punch"] = {
46731,
},
["Tap Check"] = {
46732,
46733,
},
["Spank - Knock To"] = {
46734,
},
["Spank - Force Bunny To Knock You To"] = {
46735,
},
["Tempo Personalizzato"] = {
46736,
46737,
46738,
46739,
46740,
},
["Aura di Teletrasporto"] = {
46750,
},
["Borean Tundra - Quest - Transform to Valanar"] = {
46753,
},
["Faction - Hates Self (10 sec.)"] = {
46761,
},
["Spingi Prigione Arcana"] = {
46764,
},
["Cosmetic - Underwater Blood"] = {
46767,
},
["Soldato Dormiente"] = {
46769,
},
["Fuoco Liquido di Elune"] = {
46770,
},
["Bruciatura Fiammeggiante"] = {
46771,
},
["Planning for the Future: Create Snowfall Glade Pup"] = {
46773,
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
48983,
},
["Travestimento da Fantasma di Ahune"] = {
46786,
},
["Focalizzatore del Potere Blu"] = {
46789,
},
["Slay Loguhn: Quest Complete"] = {
46791,
},
["Slay Loguhn: Quest Completion Script"] = {
46792,
},
["Attivazione Focalizzatore del Potere"] = {
46793,
},
["NPC Appearance - Earthen Ring Alliance"] = {
46794,
},
["NPC Appearance - Earthen Ring Horde"] = {
46795,
},
["Scudo della Fiamma Blu"] = {
46796,
},
["Quest - Borean Tundra - Set Explosives Cart"] = {
46797,
},
["Quest - Borean Tundra - Summon Explosives Cart"] = {
46798,
},
["Quest - Borean Tundra - Summon Explosives Cart - Fire"] = {
46799,
},
["Quest - Borean Tundra - Summon Scourge Burrower"] = {
46800,
},
["Apertura Portale da Shattrath"] = {
46801,
},
["Talasite Regale"] = {
46803,
},
["Dark Fire Shield State"] = {
46804,
},
["Debolezza di Madrigos"] = {
46805,
},
["Trasformazione di Madregos"] = {
46806,
},
["Make Ahune's Ghost Burst"] = {
46809,
},
["Frozen Core Gets Hit"] = {
46810,
},
["Trasporto - da Ibernia a Cupola di Transito"] = {
46813,
},
["Ibernia verso Transito"] = {
46814,
},
["Lancio Macigno"] = {
46815,
47005,
48431,
52272,
52338,
55811,
55818,
57618,
59464,
59733,
62245,
62306,
63484,
65966,
67440,
72768,
78371,
79671,
81632,
82394,
82546,
82547,
83946,
83947,
83948,
84562,
84662,
84769,
85589,
93763,
114906,
124993,
125000,
133008,
139279,
139280,
145569,
148717,
148751,
148752,
148753,
148767,
149042,
149043,
149451,
149831,
150883,
150887,
150894,
150899,
160142,
167680,
167683,
167719,
167723,
168270,
168279,
176225,
177290,
213803,
218588,
220160,
220524,
226228,
232232,
232233,
240018,
244890,
244893,
244988,
244989,
258180,
258181,
258182,
264252,
264259,
269793,
269794,
270663,
270825,
271009,
271915,
274521,
275313,
275314,
276061,
276116,
279436,
279437,
279824,
279992,
280111,
280478,
280481,
280482,
282424,
282425,
282431,
282679,
282680,
282815,
282816,
287705,
288095,
288278,
288529,
288530,
310768,
320210,
323336,
355464,
355465,
383232,
383233,
399062,
399063,
403283,
406669,
407131,
412416,
412418,
412475,
412477,
412589,
422796,
454815,
468959,
468965,
468969,
468974,
},
["Creazione Totem di Issliruk"] = {
46816,
},
["Corpo di Entropius"] = {
46819,
},
["Lancio Albero"] = {
46820,
203400,
1276505,
},
["Luce Fiammeggiante"] = {
46821,
67247,
67254,
413403,
},
["Accensione del Pozzo Solare!"] = {
46822,
71183,
},
["Aura Fine di Madregos"] = {
46823,
},
["Transizione del Custode delle Fiamme"] = {
46825,
},
["Transizione del Guardiano delle Fiamme"] = {
46826,
},
["Gran Danzatore del Fuoco"] = {
46827,
},
["Danza del Braciere, Grande"] = {
46828,
},
["Ribbon Pole Firework and Flame Patch"] = {
46829,
},
["Ribbon Pole Firework Launcher Aura, Long"] = {
46830,
},
["Mana Venefico"] = {
46831,
},
["Eclissi Improvvisa"] = {
46832,
},
["Ira di Elune"] = {
46833,
64823,
103919,
105073,
105075,
202911,
202912,
202916,
202917,
238519,
241243,
357439,
422534,
},
["Ribbon Pole Firework Launcher Aura"] = {
46835,
},
["Pura Morte di Shattrath"] = {
46837,
46838,
},
["Luce Accecante di Shattrath"] = {
46839,
46840,
},
["Uscita per l'Isola di Quel'Danas"] = {
46841,
},
["Sparizione del Servitore"] = {
46843,
},
["Fuoco d'Artificio dell'Albero della Cuccagna"] = {
46847,
},
["Bengala di Raelorasz"] = {
46849,
},
["Bonus di Folgore Sacra"] = {
46851,
58000,
},
["Musica dell'Albero della Cuccagna"] = {
46852,
46896,
},
["Malygos a Ibernia"] = {
46853,
},
["Portale di Vilfuoco"] = {
46875,
},
["Teletrasporto: Apogeo"] = {
46877,
},
["Evocazione: Ritardo della Respinta Lancia di Ghiaccio"] = {
46878,
},
["Teletrasporto: Santuario delle Streghe"] = {
46879,
46883,
},
["Teletrasporto: Cittadella del Pozzo Solare"] = {
46880,
46884,
},
["Teletrasporto per l'Apogeo"] = {
46881,
},
["Summon Ahune's Bottle"] = {
46888,
},
["Summon Ahune's 6-Pack"] = {
46889,
},
["Error - Not While Mounted"] = {
46890,
},
["Summon Ahune's Loot, Bottles"] = {
46891,
},
["Summon Ahune's Loot, Heroic, Bottles"] = {
46892,
},
["Impatto del Macigno"] = {
46895,
47007,
80054,
139281,
1306192,
},
["Palla di Fuoco del Drago"] = {
46900,
},
["Teletrasporto di Malygos"] = {
46902,
},
["Stamp Out Bonfire (Art Kit)"] = {
46903,
},
["Light Bonfire (Art Kit)"] = {
46904,
},
["Summon Collision Object"] = {
46905,
},
["Raggio della Guglia Tellurica"] = {
46906,
},
["Boss Fel Portal State"] = {
46907,
},
["Presa dei Titani"] = {
46917,
49152,
},
["Fiato Gelido"] = {
46925,
49888,
131084,
386992,
392281,
},
["Respiro Gelido!"] = {
46926,
49886,
},
["Cosmetic - Tranquility"] = {
46928,
234571,
},
["Chiamata del Fiascatauro"] = {
46929,
},
["Cosmetic - Arcane Force Shield (Blue)"] = {
46933,
},
["Cosmetic - Arcane Force Shield (Blue x2)"] = {
46934,
},
["Pesca nel Ghiaccio"] = {
46935,
377895,
},
["Controllo Cattura Bandiere"] = {
46936,
46937,
},
["Poltiglia di Sangue"] = {
46940,
},
["OCW Silvermoon L70ETC Quest Complete NEW"] = {
46956,
},
["Cosmetic - Stun (Permanent)"] = {
46957,
54852,
68352,
68369,
1234700,
},
["Raggio del Dragone Arcano"] = {
46960,
},
["Summon Ice Chest Bunny"] = {
46961,
},
["OCW Silvermoon L70ETC Dummy NEW"] = {
46962,
},
["Lancio Camicia"] = {
46963,
69593,
283434,
283451,
285329,
},
["Kill Ice Chest Bunny"] = {
46964,
},
["Force Players to Kill Ice Chest Bunny"] = {
46965,
},
["Purple Banish State - Breath"] = {
46967,
},
["Fiore di Terra dell'Albero della Cuccagna"] = {
46969,
},
["OCW Silvermoon L70ETC On Quest Check"] = {
46970,
},
["Fiore di Terra dell'Albero della Cuccagna (Anello)"] = {
46971,
},
["Evocazione: Fiammetta Estiva"] = {
46972,
},
["OCW Silvermoon L70ETC Cheer"] = {
46974,
},
["Scavo nella Neve"] = {
46976,
46977,
},
["Quest - Borean Tundra - Dusk Taxi"] = {
46978,
},
["Resta Sommerso"] = {
46981,
},
["Tiro del Fulminatore"] = {
46982,
},
["Cosmetic - Talk - Test"] = {
46990,
},
["Random Circumference Point Tree Trunk"] = {
46992,
},
["Random Circumference Point Tree Leaf"] = {
46993,
},
["Random Circumference Point Small Tree"] = {
46994,
},
["Quest - Tree Explosion FX Master"] = {
46995,
},
["Invisibilità dei Taunka"] = {
46996,
},
["Individua l'Invisibilità dei Taunka"] = {
46997,
},
["Maestro d'Invisibilità di Dracombra"] = {
46998,
},
["Individua l'Invisibilità di Dracombra"] = {
46999,
},
["Fumi Nocivi"] = {
47002,
110292,
110295,
162501,
162903,
176371,
176373,
176374,
270030,
441653,
},
["Creazione Macigno"] = {
47003,
},
["Razzo Fuoco d'Artificio Rosso"] = {
47004,
},
["Boulder Toss Credit"] = {
47009,
},
["Giuramento di Sangue dell'Orda"] = {
47010,
},
["Force Cast Budd Summon"] = {
47011,
},
["Dono dei Giganti"] = {
47012,
},
["Evocazione: Budd"] = {
47013,
96605,
},
["Periodo dell'Attenzione di Budd"] = {
47014,
},
["Carica del Dracombra"] = {
47015,
47016,
},
["Trasformazione di Taunka"] = {
47022,
47023,
47024,
},
["Periodo di Attenzione"] = {
47025,
},
["Budd Dummy 01"] = {
47027,
},
["Taunka Face Me"] = {
47028,
},
["Taunka Sworn In"] = {
47029,
},
["Marchia Troll"] = {
47031,
},
["Circospezione di Budd"] = {
47032,
},
["Alleato dei Denterosso"] = {
47033,
},
["Alleato degli Zampagelida"] = {
47034,
},
["Incosciente"] = {
47035,
80959,
141985,
197827,
200565,
213899,
217749,
217750,
218231,
218298,
234263,
235596,
244177,
244180,
244195,
259263,
261652,
268615,
281146,
449661,
457094,
1224526,
},
["Elekk da Guerra Rapido"] = {
47037,
},
["Anima Incorporea Catturata"] = {
47038,
},
["Ricostruisci Diario"] = {
47039,
},
["Assembla Gabbia"] = {
47042,
},
["Flauto degli Antichi"] = {
47043,
},
["Cosmetic - Confused State Visual (Big)"] = {
47044,
},
["Evocazione: Gabbia del Cacciatore di Taglie"] = {
47045,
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
["Seduzione Ardente"] = {
47057,
},
["Chiave di Pietrarunica"] = {
47058,
},
["Moonrest Highborne: Aggro Archer"] = {
47060,
},
["Profezia della Piastra della Runa"] = {
47062,
47063,
47064,
},
["Annullamento Seduzione Ardente"] = {
47065,
},
["Who Are They: Shadowy Initiate Kill Credit"] = {
47068,
},
["Who Are They: Shadowy Laborer Kill Credit"] = {
47069,
},
["Who Are They: Shadowy Advisor Kill Credit"] = {
47070,
},
["Sostituzione Giuramento di Sangue"] = {
47093,
},
["Rifle the Bodies: Create Mage Hunter Personal Effects"] = {
47096,
},
["Teletrasporto per la Guglia Tellurica"] = {
47097,
47324,
47325,
},
["Ordine di Oacha'noa"] = {
47098,
},
["Morso dello Jormungar"] = {
47099,
56103,
},
["Fiammetta Estiva Riceve Incenso"] = {
47104,
},
["Consegna Incenso alla Fiammetta Estiva"] = {
47107,
},
["Rimuovi Ritorno d'Energia"] = {
47108,
},
["Evocazione: Immagine di Drakuru"] = {
47110,
},
["Crescita della Fiammetta"] = {
47114,
},
["Script Cast Summon Image of Drakuru"] = {
47117,
},
["Visione di Drakuru"] = {
47118,
47150,
47317,
47406,
50440,
},
["Drakuru (Quest Invis)"] = {
47119,
},
["Evocazione: Fuoco Fatuo di Ragnaros"] = {
47120,
},
["Strip Detect Drakuru"] = {
47122,
},
["Evocazione: Fiammetta di Mezza Estate"] = {
47123,
},
["Emote State: Swim Run"] = {
47127,
},
["Emberwyrm Core"] = {
47128,
},
["Totemico Luminoso"] = {
47129,
},
["Piazzamento Sismografo"] = {
47130,
},
["Totem Luminoso"] = {
47131,
},
["Completamento Missione"] = {
47134,
65561,
65670,
67149,
67597,
96795,
96846,
115952,
137887,
161822,
161870,
162463,
165885,
165887,
165888,
167134,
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
192689,
192692,
192693,
192697,
192698,
192700,
192704,
192707,
192712,
193689,
198172,
200877,
200968,
201168,
201281,
202733,
203855,
204549,
232623,
247289,
255197,
261514,
274764,
274765,
274766,
274767,
274768,
290060,
290061,
290062,
290063,
295644,
302646,
302885,
320815,
321033,
323455,
323456,
323457,
342884,
344543,
344972,
345266,
347486,
347487,
348033,
348034,
348035,
348036,
348037,
348038,
453167,
1301639,
1301640,
},
["Moonrest Highborne Beam to Arcanimus"] = {
47137,
},
["Handle: Not on Quest but has Torch Tossing Aura"] = {
47143,
},
["[PH] Teleport: Valgarde -> Menethil"] = {
47144,
},
["[PH] Teleport to Theramore Dock"] = {
47145,
},
["[PH] Teleport: Stormwind -> Valiance Keep"] = {
47146,
},
["[PH] Teleport: Menethil -> Valgarde"] = {
47148,
},
["Script Cast Summon Image of Drakuru 02"] = {
47149,
},
["[PH] Teleport: Valiance Keep -> Stormwind"] = {
47151,
},
["[PH] Teleport: Valiance Keep -> Westguard"] = {
47152,
},
["[PH] Teleport: Westguard -> Valiance Keep"] = {
47153,
},
["Frantumato!"] = {
47154,
167348,
167357,
167847,
167862,
172129,
172130,
172131,
254876,
446139,
},
["[PH] Teleport: Durotar -> Warsong Hold"] = {
47155,
},
["[PH] Teleport: Warsong Hold -> Durotar"] = {
47156,
},
["[PH] Teleport: Vengeance Landing -> Warsong Hold"] = {
47157,
},
["[PH] Teleport: Warsong Hold -> Vengeance Landing"] = {
47158,
},
["Esca di Tu'u'gwar"] = {
47159,
},
["[PH] Teleport: Tirisfal -> Vengeance Landing"] = {
47160,
},
["[PH] Teleport: Vengeance Landing -> Tirisfal"] = {
47161,
},
["[PH] Teleport: Unu'pe -> Moa'ki"] = {
47162,
},
["[PH] Teleport: Moa'ki -> Unu'pe"] = {
47163,
},
["[PH] Teleport: Moa'ki -> Kamagua"] = {
47164,
},
["[PH] Teleport: Kamagua -> Moa'ki"] = {
47165,
},
["Conversione Golem"] = {
47166,
},
["Evocazione: Collezionista Convertito"] = {
47167,
},
["Force Prison (Blue)"] = {
47169,
},
["Impala Leviroth"] = {
47170,
},
["Brewfest - Dark Iron Attack - Assign Kill Credit"] = {
47171,
},
["Cosmetic - Underwater Blood (no sound)"] = {
47172,
},
["Brewfest - Dark Iron Attack - Intro -  Assign Kill Credit"] = {
47173,
},
["Infetta Troll dei Ghiacci"] = {
47176,
},
["Plague Effect Self"] = {
47178,
},
["Ser Flaccidino Diventa Pranzo"] = {
47184,
},
["Consapevolezza Spirituale"] = {
47189,
},
["[UNUSED]Toalu'u's Spiritual Incense"] = {
47190,
},
["Ardirabbia"] = {
47207,
},
["Uccisione Ardirabbia"] = {
47208,
},
["Ricerca di Cibo"] = {
47209,
47210,
47211,
},
["Evocazione: Cucciolo"] = {
47212,
283159,
383320,
},
["Evocazione: Lepre delle Nevi"] = {
47213,
},
["Effetto di Ardirabbia"] = {
47214,
},
["Infusione Runica"] = {
47215,
48846,
},
["Zanne Perforanti"] = {
47216,
330391,
392053,
392054,
461850,
},
["Rabbia Schiumante"] = {
47217,
66759,
86872,
111405,
182666,
228174,
278143,
},
["Cleared for Teleport"] = {
47219,
},
["Ribbon Pole Channel Trigger ERROR msg"] = {
47227,
},
["Paracadute da Esercitazione di Frizzapistone"] = {
47228,
},
["Creazione Grog Scuro di Mack"] = {
47244,
},
["Escremento"] = {
47254,
47255,
},
["Distruzione Lettera"] = {
47256,
},
["Prigione di Anub'ar"] = {
47272,
},
["Prigione di Fosco Gelo"] = {
47273,
},
["Evocazione: Lurido"] = {
47276,
},
["Portale: Naxxanar Superiore (Alleanza)"] = {
47278,
},
["Borean Tundra - Quest - Last Rites Credit"] = {
47279,
},
["Vetro Brillante"] = {
47280,
},
["Tsunami di Oacha'noa"] = {
47281,
},
["Smoulder"] = {
47285,
},
["Trincabirra"] = {
47290,
},
["Raccolta Sangue Nero di Yogg-Saron"] = {
47291,
},
["Creazione Occhio dei Profeti"] = {
47293,
},
["Evocazione: Ragni dell'Antro delle Tele"] = {
47302,
},
["Evocazione: Invasore di Anub'ar"] = {
47303,
},
["Stendardo da Battaglia dei Cantaguerra"] = {
47304,
},
["Potente Carica Esplosiva"] = {
47305,
47306,
},
["Strip Detect Drakuru 02"] = {
47308,
},
["Quest - Jormungar Explosion Summon Object"] = {
47309,
47924,
47925,
},
["Disarmo della Birranera"] = {
47310,
},
["Quest - Jormungar Explosion Spell Spawner"] = {
47311,
},
["Evocazione: Carne Jormungar"] = {
47315,
},
["Script Cast Summon Image of Drakuru 03"] = {
47316,
},
["Evocazione: Mammut Ferito"] = {
47318,
},
["Lancio Macigno 2"] = {
47320,
},
["Dragonblight Test Spell 01"] = {
47321,
},
["Generic Dummy  - (10y) - LAB"] = {
47323,
},
["Create Item - Fizzcrank Practice Parachute"] = {
47326,
},
["Piedistallo - Armature, Stoffa e Cuoio"] = {
47327,
},
["Colpo Diretto!"] = {
47328,
},
["Costrizione Runica"] = {
47329,
},
["Giant Aura (Visual)"] = {
47330,
},
["Hai la Scura dell'Ancella della Birra"] = {
47331,
},
["Lancio Macigno 3"] = {
47332,
},
["Manda Primo Boccale"] = {
47333,
176346,
},
["Ley Line Beam (no cast kit)"] = {
47334,
},
["Cyclone Impact Visual (Blue)"] = {
47335,
},
["Crystal Handler Death"] = {
47336,
},
["Summon Fizzcrank Bomber Escort"] = {
47337,
},
["Fizzcrank Parachute Teleport Target"] = {
47338,
},
["Manda Secondo Boccale"] = {
47339,
},
["Stordimento della Scura dell'Ancella della Birra"] = {
47340,
},
["Richiedi Secondo Boccale"] = {
47344,
},
["Creazione Scura dell'Ancella della Birra"] = {
47345,
},
["Campo Arcano"] = {
47346,
},
["Piedistallo - Accessori"] = {
47347,
},
["Piedistallo - Incantamenti"] = {
47348,
},
["Piedistallo - Gemme"] = {
47349,
},
["Piedistallo - Beni Generici"] = {
47350,
},
["Piedistallo - Armature, Maglia e Piastre"] = {
47351,
},
["Piedistallo - Glifo, Stoffa e Cuoio"] = {
47352,
},
["Piedistallo - Glifo, Maglia e Piastre"] = {
47353,
},
["Piedistallo - Armi"] = {
47354,
},
["Piedistallo - Organizzatore Arena"] = {
47355,
},
["Piedistallo - Maestro delle Bestie"] = {
47356,
},
["Piedistallo - Contabile"] = {
47357,
},
["Piedistallo - Teletrasporto"] = {
47358,
},
["Piedistallo - Istruttore, Druido"] = {
47359,
},
["Piedistallo - Istruttore, Cacciatore"] = {
47360,
},
["Piedistallo - Istruttore, Mago"] = {
47361,
},
["Piedistallo - Istruttore, Paladino"] = {
47362,
},
["Piedistallo - Istruttore, Sacerdote"] = {
47363,
},
["Piedistallo - Istruttore, Ladro"] = {
47364,
},
["Piedistallo - Istruttore, Sciamano"] = {
47365,
},
["Piedistallo - Istruttore, Stregone"] = {
47366,
},
["Piedistallo - Istruttore, Guerriero"] = {
47367,
},
["Piedistallo - Promotore di Combattimenti"] = {
47368,
},
["Send Mug Control Aura"] = {
47369,
},
["Send Mug Target Picker"] = {
47370,
176341,
},
["Scura dell'Ancella della Birra"] = {
47371,
47376,
},
["Send Mug Foam DISABLED"] = {
47372,
},
["Dusk Shaman Ritual State"] = {
47373,
},
["Anello di Controllo della Linea di Faglia"] = {
47374,
},
["Evocazione: Servitore di Birranera"] = {
47375,
},
["Dark Brewmaiden's Stun (consume brew)"] = {
47377,
},
["Gloria degli Antenati"] = {
47378,
},
["Benedizione di Fosco Gelo"] = {
47379,
},
["Balzo di Fosco Gelo"] = {
47380,
},
["Reagent Check (Frozen Mojo)"] = {
47381,
},
["Evocazione: Trivella di Thor Modan"] = {
47384,
47385,
},
["Reagent Check (Zim'Bo's Mojo)"] = {
47386,
},
["Evocazione: Attaccante Nano del Ferro"] = {
47387,
},
["Reagent Check (Desperate Mojo)"] = {
47389,
},
["The Focus on the Beach: Ley Line Focus Bunny Beam"] = {
47390,
},
["Informazioni della Linea di Faglia"] = {
47391,
47473,
47636,
},
["The Focus on the Beach: Quest Complete"] = {
47392,
},
["The Focus on the Beach: Quest Completion Script"] = {
47393,
},
["Benedizione di Kurun"] = {
47394,
},
["Invisibilità Fosco Gelo"] = {
47395,
},
["Individua Invisibilità Fosco Gelo"] = {
47396,
},
["Evocazione: Guscio"] = {
47400,
},
["Apertura della Prigione di Fosco Gelo"] = {
47402,
},
["Strip Detect Drakuru 03"] = {
47403,
},
["Trivella di Thor Modan (Alt)"] = {
47404,
},
["Script Cast Summon Image of Drakuru 04"] = {
47405,
},
["Direbrew's Disarm (precast)"] = {
47407,
},
["Reagent Check (Sacred Mojo)"] = {
47408,
},
["Disarmo della Birranera (Crescita)"] = {
47409,
},
["Trigger Thor Modan Mole"] = {
47410,
},
["Disarmo della Birranera (Rotazione)"] = {
47411,
},
["Apertura della Prigione di Anub'ar"] = {
47412,
},
["Evocazione: Volo del Bombardiere di Frizzapistone 01"] = {
47413,
},
["Evocazione: Volo del Bombardiere di Frizzapistone 02"] = {
47414,
},
["Soffio Ghiacciato"] = {
47415,
57477,
64640,
64649,
143773,
154524,
166636,
223084,
374112,
374166,
374169,
374170,
397048,
415054,
415055,
466560,
},
["Invisibilità di Agmar"] = {
47417,
47418,
},
["Soffio del Dragone del Gelo"] = {
47420,
47421,
174092,
},
["Evocazione: Calcaguerra Kor'kron"] = {
47423,
},
["Comandante di Squadriglia Kor'kron"] = {
47424,
},
["Frost Wyrm Hunter Visual"] = {
47428,
},
["Non Digeribile"] = {
47430,
},
["Cattura Discendente Jormungar"] = {
47431,
},
["Vendetta del Minatore"] = {
47432,
},
["Immenso Blu"] = {
47434,
47438,
},
["Raccolta Sputo Corrosivo"] = {
47435,
},
["Rovina della Bestia Infetta"] = {
47441,
63507,
},
["Imbarilato!"] = {
47442,
51413,
},
["Grido Infetto"] = {
47443,
47444,
},
["Sbarilato"] = {
47445,
},
["Sputo Corrosivo"] = {
47447,
47611,
222473,
222474,
238666,
387012,
391800,
394620,
394622,
1217633,
1218066,
1218067,
1228198,
1237245,
1291405,
1291478,
1293292,
1293295,
1293979,
1294089,
1295193,
},
["Risen Ghoul Spawn-In"] = {
47448,
},
["Generazione Forzata Discendente Jormungar"] = {
47451,
},
["Dusk Shaman Ritual Channel"] = {
47452,
},
["Evocazione: Combattente di Frizzapistone"] = {
47453,
},
["Soccorso Medico da Campo"] = {
47454,
},
["Evocazione: Membro della Tribù Tuskarr"] = {
47455,
},
["Incantesimo di Trasformazione del Worgen"] = {
47456,
},
["Trasformazione del Worgen - Maschio"] = {
47457,
},
["Trasformazione del Worgen - Femmina"] = {
47458,
},
["Blue Force Shield State"] = {
47459,
},
["Fizzcrank Pilot - Gett Off Plane"] = {
47460,
},
["Canale del Mistico della Runa del Ferro"] = {
47463,
},
["Risen Ghoul Self Stun"] = {
47466,
},
["Amuleto di Controllo della Linea di Faglia"] = {
47469,
},
["Atop the Woodlands: Ley Line Focus Bunny Beam"] = {
47472,
},
["Strangolamento"] = {
47476,
51131,
55314,
55334,
66018,
68265,
69413,
70569,
91791,
101385,
155614,
155615,
155618,
187749,
265639,
320601,
1306144,
},
["Rosicchiamento"] = {
47481,
91800,
116069,
260563,
263856,
295953,
346848,
},
["Rannicchiamento"] = {
47484,
83010,
91838,
},
["Mole Machine Port Schedule"] = {
47489,
},
["Siphon Life Visual"] = {
47503,
},
["Summon Mole Machine PoV Bunny"] = {
47512,
},
["Evocazione: Trivella"] = {
47514,
62899,
62919,
265404,
267936,
},
["Egida Divina"] = {
47515,
47753,
},
["Mole Machine Player Hide and Root"] = {
47521,
},
["Mole Machine Port to Grim Guzzler"] = {
47523,
},
["Percepisci Demoni"] = {
47524,
},
["Gelo Mentale"] = {
47528,
53550,
173047,
282151,
283490,
413672,
},
["Corteccia dei Camminatori"] = {
47530,
},
["Camera Shake - Small"] = {
47533,
143583,
203288,
203289,
203746,
},
["Tremori di Paura"] = {
47534,
54196,
72321,
342900,
},
["Estasi"] = {
47536,
1256849,
1256851,
1256853,
1257067,
1257068,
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
171130,
171131,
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
197419,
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
47542,
48508,
48627,
118018,
119355,
119360,
119387,
122547,
122551,
124014,
124967,
180185,
196090,
216976,
216977,
216978,
216983,
227503,
227961,
227963,
227973,
227974,
227975,
227976,
229576,
229577,
231522,
231541,
231610,
242734,
269116,
332372,
332373,
332376,
332387,
332388,
332403,
332432,
332433,
},
["Prigione Congelata"] = {
47543,
47854,
287496,
},
["Utgarde Pinnacle Gauntlet Periodic"] = {
47546,
},
["Utgarde Pinnacle Gauntlet Effect"] = {
47547,
},
["Creazione Corteccia dei Camminatori"] = {
47550,
},
["Nube Ghiacciata"] = {
47563,
47574,
47579,
47593,
47594,
60020,
},
["Attivazione Runica"] = {
47568,
89831,
172986,
317230,
392962,
392963,
1230959,
1231100,
},
["Strengthen the Ancients: On Interact Dummy to Woodlands Walker"] = {
47575,
},
["Dispersione"] = {
47585,
52770,
52972,
65544,
79811,
83078,
83087,
88097,
88098,
88100,
88101,
106824,
106837,
106838,
120044,
123610,
129042,
129043,
139991,
139992,
139993,
139994,
156868,
164444,
165766,
173206,
201250,
201251,
201257,
209725,
209831,
209832,
209838,
209841,
221172,
221173,
221189,
221191,
233261,
237127,
237129,
237131,
237134,
247073,
270322,
286894,
307746,
307771,
312799,
326890,
373016,
397275,
397276,
397278,
411006,
411007,
440874,
445951,
},
["Freezing Cloud Periodic (Left)"] = {
47590,
},
["Freezing Cloud Periodic (Right)"] = {
47592,
},
["Cosmetic - Tecahuna Spirit Beam"] = {
47601,
},
["Evocazione: Re Drakkari Antico"] = {
47602,
},
["Spezzarune di Gavrock"] = {
47604,
},
["Atop the Woodlands: Quest Complete"] = {
47614,
},
["Atop the Woodlands: Quest Completion Script"] = {
47615,
},
["Vaccinazione Selvatica"] = {
47627,
47628,
},
["Sputo Venefico di Tecahuna"] = {
47629,
},
["Talismano di Controllo della Linea di Faglia"] = {
47634,
},
["The End of the Line: Ley Line Focus Bunny Beam"] = {
47635,
},
["The End of the Line: Quest Complete"] = {
47637,
},
["The End of the Line: Quest Completion Script"] = {
47638,
},
["Spirit Particles (purple), super big"] = {
47651,
},
["Snowfall Elk Credit"] = {
47664,
},
["Arctic Grizzly Credit"] = {
47665,
},
["Awaken Subboss"] = {
47669,
},
["Risveglio Gortok"] = {
47670,
},
["Tempra Vigorosa"] = {
47672,
},
["Blocca Visuale"] = {
47673,
},
["Accedi alla Console di Comando"] = {
47674,
},
["Vaccinato di Recente"] = {
47675,
},
["Mole Machine Player Land"] = {
47676,
},
["Jormungar Tunnel Passive"] = {
47677,
},
["Ice Bore Passive"] = {
47678,
},
["Aggro Ancient Drakkari"] = {
47681,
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
["Chaotic Rift Aura"] = {
47687,
47733,
},
["Scarica di Energia Caotica"] = {
47688,
},
["Servitore Evocatore dell'Evocazione: Trivella"] = {
47690,
},
["Scelta del Bersaglio dell'Evocazione: Trivella"] = {
47691,
},
["Evocazione: Presenza Arcana"] = {
47692,
},
["Spawn - Blue Lightning"] = {
47693,
227547,
},
["Catene di Cristallo"] = {
47698,
50997,
57050,
},
["Corteccia di Cristallo"] = {
47699,
},
["Congelamento di Cristallo"] = {
47700,
},
["Suona Gong"] = {
47701,
79512,
},
["Unione Empia"] = {
47702,
47703,
50254,
},
["Visuale Gran Magus Telestra (Arcano)"] = {
47704,
},
["Visuale Gran Magus Telestra (Fuoco)"] = {
47705,
},
["Visuale Gran Magus Telestra (Gelo)"] = {
47706,
},
["Evocazione: Clone di Telestra (Fuoco)"] = {
47707,
},
["Evocazione: Clone di Telestra (Arcano)"] = {
47708,
},
["Evocazione: Clone di Telestra (Gelo)"] = {
47709,
},
["Evocazione: Cloni di Telestra"] = {
47710,
},
["Clone di Telestra Muore (Fuoco)"] = {
47711,
},
["Clone di Telestra Muore (Gelo)"] = {
47712,
},
["Clone di Telestra Muore (Arcano)"] = {
47713,
},
["Telestra Spawns Back In"] = {
47714,
},
["Incanta Esempio"] = {
47715,
},
["Carica di Birranera"] = {
47718,
},
["Versa Gelo"] = {
47722,
47724,
50239,
},
["Daga di Ghiaccio"] = {
47729,
56937,
},
["Effetto Gong"] = {
47730,
},
["Chaotic Rift Summon Aura"] = {
47732,
47742,
},
["Scarica di Energia Caotica Caricata"] = {
47737,
},
["Danza del Cavaliere della Morte"] = {
47739,
},
["Mondo delle Ombre"] = {
47740,
},
["Creatura dell'Ombra"] = {
47741,
47749,
},
["Rabbia di Jin'arrak"] = {
47744,
},
["Chiudi Fenditure"] = {
47745,
},
["Maledizione di Jin'arrak"] = {
47746,
},
["Fenditure Cariche"] = {
47747,
},
["Scudo della Fenditura"] = {
47748,
},
["Combina Progetti"] = {
47752,
},
["Disciplina degli Scudi"] = {
47755,
197045,
},
["Pozzo Gravitazionale"] = {
47756,
47765,
79244,
79245,
79249,
79251,
79332,
79333,
83572,
83578,
89496,
92475,
95760,
132965,
175931,
175932,
186085,
225927,
225929,
225938,
246333,
246334,
246335,
246336,
246338,
246339,
249468,
395771,
396051,
396052,
396460,
396477,
396478,
1232394,
1255851,
1255854,
1255855,
1285488,
1285591,
1285594,
1285595,
1285630,
1285936,
1285937,
1285938,
},
["Aura di Luce Ferroscuro, Blu"] = {
47759,
},
["Aura di Luce Ferroscuro, Rossa"] = {
47760,
},
["Effetto del Pozzo Gravitazionale"] = {
47764,
},
["Cosmetic - Gan'Jo Spirit Beam"] = {
47767,
},
["Headless Horseman Matron Quest Accepted"] = {
47768,
},
["Tiro di Dadi"] = {
47770,
47776,
95214,
237270,
237273,
237274,
237275,
251841,
},
["Matron Event"] = {
47771,
},
["Fuocobomba"] = {
47773,
54684,
56934,
59234,
102263,
102482,
114696,
181887,
181888,
181999,
182005,
182281,
182516,
183821,
188697,
188698,
188699,
190377,
245316,
256375,
256377,
256381,
257006,
257008,
263167,
263176,
263177,
263178,
263179,
263378,
455052,
},
["Headless Horseman - Quest Credit, 2"] = {
47775,
},
["Spara Neve"] = {
47778,
},
["Teletrasporto Forte dei Cantaguerra - Ultimo Piano"] = {
47783,
},
["Teletrasporto Forte dei Cantaguerra - Piano Terra"] = {
47785,
},
["Eminenza del Supremo"] = {
47786,
47787,
},
["Spirito Custode"] = {
47788,
48153,
97983,
122845,
255312,
1247928,
},
["Trappola Arcana"] = {
47789,
47790,
199765,
207137,
223784,
223785,
223787,
232986,
232987,
232988,
235914,
235917,
235922,
287411,
1238301,
},
["Lancio Passeggero"] = {
47792,
62324,
195628,
},
["Evocazione: Golem da Guerra"] = {
47794,
},
["Purificazione Fredda"] = {
47795,
},
["War Golem Charge Credit"] = {
47797,
},
["Evocazione: Resti di Mummia"] = {
47798,
},
["Carica Golem da Guerra"] = {
47799,
},
["Passenger Proxy Test"] = {
47803,
},
["Rabbia Enorme"] = {
47806,
},
["Concentrazione di Guarigione"] = {
47807,
1247166,
},
["Mina dei Cantaguerra"] = {
47839,
},
["Cosmetic - Purple Ghost Aura"] = {
47840,
},
["Tritacarne"] = {
47849,
47909,
52054,
52055,
76411,
76413,
175665,
175666,
176157,
176158,
198518,
198519,
220966,
220967,
269846,
269848,
280392,
453740,
453746,
},
["Percorso Aereo - da Cupola di Transito a Scogliera d'Ambra"] = {
47851,
},
["Percorso Aereo - da Cupola di Transito a Forte dei Cantaguerra"] = {
47852,
},
["Percorso Aereo - da Cupola di Transito a Forte degli Arditi"] = {
47853,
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
["Sangue e Tuono"] = {
47902,
128206,
128207,
128210,
384277,
},
["Olio di Mana Eccezionale"] = {
47904,
},
["Evocazione: Golem da Guerra Carico"] = {
47910,
},
["EMP"] = {
47911,
},
["Sei un...! (Genitore)"] = {
47912,
},
["Sei un...! (PNG)"] = {
47913,
55720,
55721,
55722,
55723,
55724,
55725,
55726,
55727,
},
["Cavala lo Zombi"] = {
47914,
},
["Creazione Zombi della Piaga"] = {
47915,
},
["Benzina"] = {
47916,
},
["Controllo del Carro d'Assedio"] = {
47917,
47963,
},
["Chiama Segatronchi di Xink"] = {
47919,
},
["Segatronchi di Xink"] = {
47920,
},
["Lancio Lame Seghettate"] = {
47921,
},
["Immunità di Furiamartello"] = {
47922,
},
["NON sei un...! (Personaggio)"] = {
47926,
},
["[DND] Force Response - Salute (2. Emote)"] = {
47928,
},
["[DND] Force Response - Salute (1. Target)"] = {
47933,
},
["[DND] Force Response - Salute (0. Aura)"] = {
47934,
},
["Distruzione Nucleo Energetico"] = {
47935,
},
["Punta di Cristallo"] = {
47936,
47941,
47942,
47943,
47944,
47947,
57067,
57616,
195320,
201953,
201959,
221312,
394037,
},
["Lama Distorta"] = {
47938,
416996,
416998,
417003,
426114,
426253,
427430,
429398,
1240684,
1240709,
},
["Raccolta Legname"] = {
47939,
66795,
160906,
161011,
275164,
},
["Cosmetic - Acid Burn"] = {
47946,
241314,
},
["Evocazione: Punta di Cristallo"] = {
47954,
47955,
47956,
47957,
57077,
57078,
57080,
57081,
},
["Punte di Cristallo"] = {
47958,
57082,
57083,
140619,
200338,
200551,
200571,
224900,
},
["Salvataggio Soldato Ferito"] = {
47962,
},
["Kit per Riparazioni d'Emergenza"] = {
47966,
291601,
},
["Soldato Salvato"] = {
47967,
47968,
},
["Rapidità!"] = {
47969,
},
["Sangue di Loguhn"] = {
47970,
},
["The Liquid Fire of Elune: Blue Fire"] = {
47972,
},
["Scudo Barricata del Signore della Guerra"] = {
47975,
},
["Raggio di Conversione del Flagello"] = {
47976,
},
["Scopa Magica"] = {
47977,
},
["Apertura Gabbia di Dun Argol"] = {
47978,
},
["Richiamo Passeggeri"] = {
47980,
},
["Trasporto Ippogrifo a Guardia Invernale"] = {
48013,
},
["Circolo Demoniaco"] = {
48018,
60854,
62037,
104163,
149989,
227724,
227725,
227726,
227732,
237249,
268358,
1213640,
},
["Teletrasporto: Circolo Demoniaco"] = {
48020,
1213645,
1262866,
},
["Cristallo della Sintonia della Linea di Faglia"] = {
48021,
},
["Rilascia Anima"] = {
48022,
},
["Cavalcatura del Cavaliere Senza Testa"] = {
48025,
},
["Elekk da Guerra Nero"] = {
48027,
},
["Reclusive Runemaster Quest Complete"] = {
48028,
},
["Zona di Luce dell'Ancella della Birra"] = {
48032,
},
["Zona di Luce dell'Ancella Nera della Birra"] = {
48033,
},
["Distruzione Struttura di Guardia Invernale"] = {
48034,
48035,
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
["Visuale Globo"] = {
48044,
},
["Utilizzo Macchina Fotografica"] = {
48046,
},
["Iron Dwarf Snapshot Credit"] = {
48047,
},
["Canalizzazione Globo"] = {
48048,
},
["Sei un...! (Effetti 3)"] = {
48050,
},
["Infusione Offerta"] = {
48052,
},
["Intralciamento"] = {
48053,
99800,
},
["Start Gortok Event"] = {
48055,
},
["Spirito della Competizione: Partecipante (Effetto)"] = {
48056,
},
["Spirito della Competizione: Vincitore (Effetto)"] = {
48057,
},
["Fioritura di Cristallo"] = {
48058,
},
["Piazzamento Offerta"] = {
48059,
50564,
121172,
179799,
179800,
325839,
325842,
},
["Jin'arrak si Nutre"] = {
48060,
},
["Evocazione: Offerta Infusa"] = {
48061,
},
["Travestimento da Sovrintendente del Ferro Runico"] = {
48064,
},
["Baccello di Semi"] = {
48082,
96278,
},
["Raven Priest Visual"] = {
48083,
},
["Freddo Intenso"] = {
48094,
48095,
},
["Soffio di Fuoco Cristallino"] = {
48096,
57091,
},
["Riscaldamento"] = {
48107,
56489,
158849,
173425,
179365,
179366,
183103,
195989,
200981,
201157,
224586,
224588,
273331,
273332,
273333,
308487,
346513,
369512,
423896,
1234200,
1261048,
},
["Serie Bollente"] = {
48108,
195283,
371924,
1224108,
1224110,
},
["Nature's Swiftness Cooldown Reduction (Shaman)"] = {
48109,
},
["Pergamena dell'Intelletto"] = {
48114,
},
["Pergamena della Versatilità"] = {
48116,
},
["Pergamena del Richiamo"] = {
48129,
48248,
60320,
60321,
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
["Soffio di Veleno"] = {
48133,
59271,
63226,
63551,
144892,
454831,
454832,
470826,
470827,
1307204,
},
["Diffusione Acida"] = {
48136,
59272,
183401,
183407,
183417,
202447,
202448,
},
["Cannibalize Meat Visual"] = {
48141,
},
["Aura Dimenticata"] = {
48143,
},
["Players Won - A - Summon Dark Iron Dwarf Plans"] = {
48145,
},
["Cambio di Suono della Pirocombustione del Cavaliere"] = {
48148,
},
["Suono della Pirocombustione del Cavaliere"] = {
48149,
},
["Bunny Immolation"] = {
48150,
},
["Guardia Corvo"] = {
48154,
220982,
},
["Spirito della Competizione: Partecipante"] = {
48163,
},
["Spirito della Competizione: Vincitore"] = {
48164,
},
["Fuoco Interiore"] = {
48168,
165720,
375577,
387017,
423539,
423543,
423547,
427346,
427347,
427775,
427918,
428916,
428932,
429091,
429103,
429158,
429159,
430189,
444608,
1224451,
1240031,
},
["Tormento"] = {
48181,
54526,
99253,
99254,
99255,
99256,
99258,
136885,
139550,
142934,
142942,
142983,
158338,
169900,
170176,
171788,
178393,
178442,
183349,
183357,
185245,
186454,
187553,
189963,
196778,
202615,
202634,
202635,
206470,
206472,
206483,
206485,
208109,
213527,
213528,
226269,
233103,
233104,
234406,
235020,
236548,
241858,
249155,
249156,
263037,
267427,
267430,
272890,
280943,
297912,
298669,
298671,
305907,
305912,
305916,
306197,
306208,
311332,
311368,
311369,
311383,
314026,
314075,
321048,
325121,
328593,
329305,
334282,
344908,
344911,
349873,
349893,
349974,
349976,
349977,
350071,
350072,
350073,
350217,
351194,
351580,
351581,
351582,
351583,
352158,
352209,
352631,
352655,
353023,
353087,
353800,
354488,
355909,
356571,
356573,
356576,
356599,
356605,
356695,
358435,
358452,
358524,
362401,
362415,
363710,
363724,
365182,
365183,
365184,
365185,
365436,
370071,
450094,
1238499,
1238607,
1238767,
1238768,
1238918,
1239196,
1245521,
1245522,
1245570,
1245574,
1245576,
},
["Canale di Arugal"] = {
48185,
},
["Aura di Controllo Sparizione dell'Ancella della Birra"] = {
48186,
286718,
},
["Sei un...! (Personaggio Test n. 2)"] = {
48187,
},
["Fiala di Morbo"] = {
48188,
},
["Sei un...! (Personaggio Test n. 2 possesso)"] = {
48192,
},
["Uccisione Jin'arrak"] = {
48194,
},
["Emersione della Pianta Sferzante di Smeraldo"] = {
48195,
},
["Ammorbato"] = {
48196,
178175,
268452,
268459,
289012,
290224,
323292,
1242597,
1271199,
},
["Fuoco Virtuoso"] = {
48198,
334936,
335481,
338556,
1227162,
1248715,
1307443,
1307446,
1307447,
1307449,
1316402,
1316403,
1316404,
1316405,
1320624,
1320642,
},
["Trova Zombi"] = {
48199,
},
["Aura Guaritrice"] = {
48200,
1246184,
1246221,
},
["Lancio Morbo"] = {
48201,
287540,
287541,
287542,
},
["Canale di Uscita di Arugal"] = {
48202,
},
["Consegna Kodo"] = {
48203,
48204,
},
["Birra Amara"] = {
48208,
68272,
110168,
118256,
},
["Bomba del Morbo"] = {
48211,
48212,
69582,
71088,
83021,
289897,
289898,
},
["Fuoco Scorticadraghi"] = {
48213,
},
["Analisi Energetica"] = {
48218,
},
["Mazzo dei Ladri"] = {
48221,
48234,
48235,
48236,
48238,
92241,
},
["Schiacciamento"] = {
48222,
48223,
48224,
49639,
50234,
59330,
64146,
64147,
65038,
65201,
73166,
106382,
106384,
106385,
121883,
122082,
122774,
123848,
124068,
137504,
138765,
150660,
151446,
151447,
151963,
152417,
152486,
152489,
165783,
165956,
165957,
166839,
175012,
180183,
180184,
187819,
188081,
188887,
192373,
195350,
208116,
208118,
208119,
208123,
213144,
216348,
220626,
226287,
229024,
235935,
250685,
250686,
251450,
254093,
254094,
257254,
258890,
258891,
258892,
258893,
259242,
259243,
260282,
260508,
270818,
272348,
272746,
273664,
278193,
283604,
283606,
283609,
283610,
289906,
295063,
296613,
296614,
297301,
299041,
299308,
303165,
303820,
307471,
307476,
313033,
313938,
317027,
326399,
334961,
356888,
358784,
358968,
358969,
372056,
401361,
429021,
435794,
445879,
446131,
446136,
450100,
450101,
450102,
450103,
450104,
455975,
456649,
1213850,
1213852,
1213853,
1213854,
1215267,
1239360,
1249707,
1258260,
1258264,
1258474,
1266814,
1266957,
1266964,
1266985,
1267026,
1320888,
1320889,
},
["Esecuzione Prigioniero Reietto"] = {
48227,
},
["Presa Scheletro"] = {
48232,
48285,
},
["Mazzo delle Spade"] = {
48239,
48240,
48242,
48244,
92242,
},
["Taglio Cranico"] = {
48245,
},
["Proiettile di Fiamme"] = {
48246,
71714,
},
["Tarocco Misterioso"] = {
48247,
},
["Lancio del Boccale della Festa della Birra"] = {
48249,
},
["Finta Rischiosa"] = {
48250,
},
["Ago Neurale Prototipo"] = {
48252,
},
["Impatto dell'Ago Neurale Prototipo"] = {
48254,
},
["Ruggito Indebolente"] = {
48256,
59267,
183270,
241962,
253433,
253787,
330118,
},
["Richiamo delle Fiamme"] = {
48258,
76325,
95855,
102153,
102156,
129566,
138607,
221493,
251411,
251412,
251413,
},
["Runa di Asvior"] = {
48262,
},
["Veterano della Terza Guerra"] = {
48263,
316714,
},
["Runa di Ubbi"] = {
48264,
},
["Ineluttabilità della Morte"] = {
48265,
124285,
245256,
311984,
343257,
441749,
441751,
441752,
},
["Preparazione del Rituale"] = {
48267,
459296,
},
["Contenitore di Ratti"] = {
48268,
},
["Evocazione: Salmodiante del Rituale 1"] = {
48271,
},
["Let Them Not Rise!: Summon Rat"] = {
48272,
},
["Evocazione: Salmodiante del Rituale 2"] = {
48274,
},
["Evocazione: Salmodiante del Rituale 3"] = {
48275,
},
["Rituale della Spada"] = {
48276,
54148,
54159,
},
["Assalto Rituale"] = {
48277,
48331,
59930,
},
["Velocità Turbinante"] = {
48279,
},
["Lancio Scheletro"] = {
48284,
},
["Taglio Atroce"] = {
48286,
224701,
},
["Morso Potente"] = {
48287,
59840,
135340,
153769,
153770,
167945,
210575,
270595,
},
["Frantumazione con Mazza"] = {
48288,
50731,
123649,
},
["Frustino della Furia"] = {
48290,
},
["Marciume Fetido"] = {
48291,
59300,
193367,
204910,
204911,
228397,
228838,
232408,
},
["Fendente Oscuro"] = {
48292,
169621,
193211,
247157,
},
["Catena del Portatore delle Fiamme"] = {
48293,
},
["Controlla Spargitore Ammorbato"] = {
48296,
},
["Consegna Redini"] = {
48297,
49285,
},
["Fresh Remounts: Plague Spigot"] = {
48298,
},
["Fresh Remounts: Skeletal Warhorse Transform"] = {
48304,
},
["Gossip NPC Appearance - All, Spirit of Competition"] = {
48305,
},
["Scegli Spirito"] = {
48306,
},
["Channel Ymiron -> Spirit"] = {
48307,
},
["Visuale Spirito Re 01"] = {
48308,
},
["Cura Infezione"] = {
48309,
334204,
},
["Raggio Cupola di Transito"] = {
48310,
},
["Visuale Spirito Re 02"] = {
48311,
},
["Visuale Spirito Re 03"] = {
48312,
},
["Visuale Spirito Re 04"] = {
48313,
},
["Hyena Stalking Search Periodic"] = {
48314,
},
["Hyena Stalking Search Effect"] = {
48315,
},
["Channel Spirit -> Ymiron"] = {
48316,
},
["Incubo"] = {
48319,
96670,
109955,
151174,
162802,
200180,
209769,
209911,
210314,
233168,
373391,
373394,
386648,
},
["Latrina"] = {
48321,
48339,
},
["Indisposto"] = {
48323,
},
["Indisposto II"] = {
48324,
},
["Evocazione: Grom'thar l'Araldo del Tuono"] = {
48328,
},
["Creazione Frutto d'Ibisco"] = {
48330,
},
["Scimmiamento!"] = {
48332,
},
["Scimmiamento"] = {
48333,
120210,
120213,
121513,
289050,
},
["Catene di Tur"] = {
48334,
48398,
48399,
},
["Latrina II"] = {
48340,
},
["Indisposto III"] = {
48341,
},
["Lamento"] = {
48343,
198442,
239668,
288019,
338468,
344438,
356671,
356673,
356674,
356675,
1252796,
},
["Transitus Shield Beam Branch (L to R)"] = {
48344,
},
["Bombe dei Fabbri d'Assedio"] = {
48345,
},
["A Means to an End: Summon Levine Family Termite"] = {
48346,
},
["Bombard the Ballistae: FX Master"] = {
48347,
},
["Emote Esclama"] = {
48348,
},
["Emote Indica"] = {
48349,
},
["Bombard the Ballistae: Ballista Bow"] = {
48351,
},
["Bombard the Ballistae: Ballista Frame"] = {
48352,
},
["Bombard the Ballistae: Ballista Missile"] = {
48353,
},
["Bombard the Ballistae: Ballista Wheel"] = {
48354,
},
["Wintergarde Invisibility Type A"] = {
48355,
},
["See Wintergarde Invisibility"] = {
48356,
},
["Wintergarde Invisibility Type B"] = {
48357,
},
["See Wintergarde Invisibility Type B"] = {
48358,
},
["Vescica di Respiro di Tua'kea"] = {
48359,
},
["Danno"] = {
48360,
106550,
},
["Helpless Wintergarde Villager Aggro Aura"] = {
48361,
48362,
},
["Salvataggio Abitante"] = {
48363,
},
["Comandante del Grifone di Guardia Invernale"] = {
48365,
},
["Albero della Vita"] = {
48371,
53691,
180987,
193180,
282298,
282976,
},
["Ferita Crudele"] = {
48374,
70278,
81087,
175987,
184252,
191231,
222786,
},
["Transitus Shield Beam Branch (R to L)"] = {
48375,
},
["Colpo Martello"] = {
48376,
52773,
},
["Effetto Incubo"] = {
48379,
},
["Fonte Spirituale"] = {
48380,
48381,
59320,
59321,
241576,
241577,
},
["Lamenti Latrina"] = {
48382,
},
["Creazione Raggio Spirituale"] = {
48385,
},
["Evocazione: Fonte Spirituale"] = {
48386,
},
["Transitus Shield Beam Impact Center"] = {
48387,
},
["Evocazione: Grifone di Guardia Invernale"] = {
48388,
},
["Fa' Scendere Abitante"] = {
48397,
},
["Bastone e Carota"] = {
48401,
48534,
48556,
},
["Velocità del Corvo"] = {
48403,
},
["Indicatore Stazione del Grifone di Guardia Invernale"] = {
48404,
},
["Spirito della Competizione"] = {
48406,
},
["Essenza della Competizione"] = {
48408,
},
["Detonazione delle Rune"] = {
48416,
48419,
55030,
55031,
62526,
62527,
},
["Strip Detect Drakuru 04"] = {
48417,
},
["Termiti della Famiglia Levine"] = {
48427,
},
["Lancio Macigno d'Ossa"] = {
48430,
},
["Fiamme Infuocate"] = {
48454,
48460,
288924,
},
["Acqua Incendiaria della Speziale"] = {
48455,
},
["Fumo del Segatronchi"] = {
48456,
},
["Scintille del Segatronchi"] = {
48457,
},
["Shredder Sparks Periodic"] = {
48458,
},
["Aura del Segatronchi"] = {
48471,
},
["Transform - Stabled Pet Appearance"] = {
48478,
},
["Torcia Verdeggiante"] = {
48481,
},
["Ferite Infette"] = {
48484,
58180,
172733,
177144,
177335,
177336,
202214,
345208,
345209,
354571,
1259113,
},
["Mozzo della Furia Scarlatta: Secchio d'Acqua"] = {
48490,
},
["Freccia Magica"] = {
48497,
48530,
},
["Transform - Valiance Keep Footman Spectator"] = {
48498,
},
["Eclissi (Solare)"] = {
48517,
},
["Eclissi (Lunare)"] = {
48518,
},
["Sinner's Folly Fire Bunny: Periodic Fire Aura"] = {
48522,
},
["Utilizza Segatronchi"] = {
48533,
60944,
65765,
},
["Corto Circuito"] = {
48548,
51832,
52177,
61513,
65865,
257879,
266031,
266032,
266034,
267068,
267069,
277318,
277334,
277338,
291169,
299822,
300879,
301155,
301158,
361544,
393815,
397918,
430120,
474487,
474490,
474492,
1299991,
},
["Ceneri di Vordrassil"] = {
48549,
},
["Evocazione: Spirito di Ursoc"] = {
48550,
},
["Martello della Tempesta Vendicativo"] = {
48551,
48552,
48553,
},
["Frusta della Spaccacieli"] = {
48555,
},
["Ritorno di Fiamma"] = {
48558,
79617,
98839,
98972,
117828,
137188,
138619,
151501,
152208,
169129,
169131,
169132,
196406,
284516,
295419,
322908,
377014,
460386,
460388,
465910,
467249,
1234014,
1234027,
1234029,
},
["Visuale Furia dell'Ombra"] = {
48582,
},
["Assalto Roccioso"] = {
48583,
126218,
317877,
},
["Evocazione: Evocatore dello Spirito Vendicatore"] = {
48586,
48587,
48588,
48589,
},
["Spiriti Vendicatori"] = {
48590,
},
["Periodic Heal Full Health Self"] = {
48591,
468568,
},
["Evocazione: Spirito Vendicatore"] = {
48592,
48593,
},
["Evocazione: Araldo delle Fiamme"] = {
48595,
},
["Morte dello Spirito"] = {
48596,
},
["Cavalca Portatore delle Fiamme"] = {
48598,
48600,
},
["Runa del Vincolo"] = {
48599,
48601,
},
["Ferro per Marchiare del Gran Esecutore"] = {
48603,
},
["Overclock"] = {
48604,
},
["Flamebringer Summon Cue"] = {
48606,
},
["Consegna del Segatronchi"] = {
48610,
},
["Evocazione: Fantasma di Dalronn"] = {
48612,
},
["Evocazione: Skarvald Spettro"] = {
48613,
},
["Torture the Torturer: High Executor's Branding Iron Impact"] = {
48614,
},
["Essenza d'Ossidiana"] = {
48616,
},
["Sparizione Segatronchi"] = {
48617,
},
["Log Ride Alliance 01"] = {
48621,
},
["Alliance Log Ride 01 Begin"] = {
48622,
},
["Birth Dead Visual"] = {
48624,
},
["Estrazione di Minerale Strano"] = {
48625,
},
["Evocazione: Gauntlet Mobs Periodic"] = {
48630,
59275,
},
["Evocazione: Ramponiere Ymirjar - O"] = {
48631,
48632,
48633,
},
["Evocazione: Ramponiere Ymirjar - E"] = {
48634,
},
["Evocazione: Taumaturgo Ymirjar - O"] = {
48635,
},
["Evocazione: Taumaturgo Ymirjar - E"] = {
48636,
},
["Attivatore Lancia Arpione"] = {
48641,
},
["Lancio Arpione"] = {
48642,
51368,
70885,
76859,
87937,
203298,
213118,
282887,
292968,
294434,
298490,
298493,
354032,
354039,
1253023,
1256708,
},
["Pet Toy - Fetch Ball - Change Action Trigger"] = {
48646,
},
["Specchio Magico della Banshee"] = {
48648,
48679,
},
["Pet Toy - Fetch Ball - Come Here"] = {
48649,
244349,
},
["Pet Toy - Fetch Ball - Throw Ball"] = {
48650,
173368,
173388,
173409,
},
["Evocazione: Cavallo di Ducal"] = {
48651,
},
["Ducal's Horse Trigger"] = {
48652,
},
["Horse Trigger - NPC"] = {
48653,
},
["The Perfect Dissemblance: Summon Priest's Footman"] = {
48654,
},
["The Perfect Dissemblance: Summon Player's Footman & Credit Credit"] = {
48655,
},
["Olio Incendiario"] = {
48677,
48764,
125427,
125428,
126528,
132737,
262612,
278119,
295347,
417499,
417500,
},
["Monta Cavallo di Ducal"] = {
48678,
},
["Evocazione: Worgen di Rioargento"] = {
48681,
},
["Escape from Silverbrook - Periodic Dummy"] = {
48682,
},
["Escape from Silverbrook Periodic"] = {
48683,
},
["Infusione Potenza"] = {
48685,
300968,
},
["Bloody Explosion Breath"] = {
48686,
56840,
},
["The Perfect Dissemblance: Quest Completion Script"] = {
48692,
},
["The Perfect Dissemblance: Quest Completion"] = {
48693,
},
["Stato Infusione Potenza Scudo"] = {
48695,
},
["Evocazione: Spirito della Competizione"] = {
48704,
},
["Pet Toy - Fetch Ball - Has Ball"] = {
48708,
},
["Spirit of Competition Despawn Control Aura"] = {
48709,
},
["Evocazione: Esploratore dell'Alleanza Liberato"] = {
48710,
},
["Protezione Distruttiva"] = {
48711,
},
["Verga della Costrizione"] = {
48712,
},
["Costretto"] = {
48714,
},
["Evocazione: Scheletro Infuocato"] = {
48715,
},
["Evocazione: Costrutto Infuocato"] = {
48718,
},
["Guinzaglio per Mascotte"] = {
48722,
},
["The Denouncement: Commander Jordan Kill Credit"] = {
48723,
},
["The Denouncement: Commander Jordan On Death"] = {
48724,
},
["The Denouncement: Lead Cannoneer Zierhut Kill Credit"] = {
48725,
},
["The Denouncement: Lead Cannoneer Zierhut On Death"] = {
48726,
},
["The Denouncement: Blacksmith Goodman Kill Credit"] = {
48727,
},
["The Denouncement: Blacksmith Goodman On Death"] = {
48728,
},
["The Denouncement: Stable Master Mercer Kill Credit"] = {
48729,
},
["The Denouncement: Stable Master Mercer On Death"] = {
48730,
},
["Robot Teleguidato di Spezzaluce"] = {
48731,
},
["Esplosione della Mina"] = {
48732,
},
["Impulso Distruttivo"] = {
48733,
271163,
286388,
},
["Sbarramento Distruttivo"] = {
48734,
},
["Potenziamento della Protezione Distruttiva"] = {
48735,
},
["Robot di Ricambio"] = {
48737,
},
["Distruzione Runa del Negromante"] = {
48738,
},
["Primo Membro dei Rinforzi Pinnafredda"] = {
48739,
},
["Colloca Dinamite"] = {
48740,
},
["Posizionamento Mina di Guardia Invernale"] = {
48741,
},
["Esplosione della Miniera di Guardia Invernale"] = {
48742,
},
["Upper Wintergarde Mine Credit"] = {
48744,
},
["Lower Wintergarde Mine Credit"] = {
48745,
},
["Tocca Mina Superiore"] = {
48746,
},
["Tocca Mina Inferiore"] = {
48747,
},
["Assorbimento Immagine"] = {
48748,
},
["Alliance Log Ride Begin"] = {
48749,
},
["Immagine del Necrolita delle Profondità Ardenti"] = {
48750,
},
["Log Ride Alliance 00"] = {
48751,
},
["Pesca dell'Orso"] = {
48752,
224216,
245603,
},
["A Fall from Grace: Bell Rung Dummy Aura"] = {
48753,
},
["Teletrasporto: Anelli del Nexus DND"] = {
48755,
},
["A Fall from Grace: Ring Kissed Dummy Aura"] = {
48756,
},
["A Fall from Grace: Summon High Abbot Landgren"] = {
48757,
},
["Evocazione: Bersaglio di Pesca"] = {
48758,
224214,
},
["A Fall from Grace: Bunny Force Cast"] = {
48759,
},
["Teletrasporto: Ibernia DND"] = {
48760,
},
["Immagine del Sacerdote dei Corvi Scarlatto"] = {
48761,
48763,
},
["A Fall from Grace: Scarlet Raven Priest Image - Master"] = {
48762,
},
["A Fall from Grace: Quest Completion"] = {
48765,
},
["A Fall from Grace: Quest Completion Script"] = {
48769,
},
["Visione di Serinar"] = {
48770,
},
["A Fall from Grace: Kill Credit"] = {
48771,
},
["Rimozione Camuffamento e Visione di Serinar"] = {
48772,
},
["A Fall from Grace: High Abbot Ride Vehicle"] = {
48773,
},
["A Fall from Grace: Quest Accept"] = {
48774,
},
["Raggio Curativo"] = {
48775,
52011,
98319,
98320,
98321,
98325,
98326,
98327,
261540,
262631,
1296543,
},
["Nerodestriero di Acherus"] = {
48778,
445194,
},
["Inizio Segatronchi"] = {
48779,
},
["Piccolo Fuoco"] = {
48780,
151561,
174148,
},
["Neltharion's Flame Fire Bunny: Periodic Fire Aura"] = {
48786,
},
["Fiamma di Neltharion"] = {
48790,
},
["Missile della Falena Mangiafelci"] = {
48791,
},
["Fermezza Glaciale"] = {
48792,
58130,
58837,
66023,
292152,
},
["Effetto di Missile della Falena Mangiafelci"] = {
48793,
},
["Rete da Lancio"] = {
48794,
54997,
66474,
77682,
118558,
122254,
127667,
127668,
133308,
184433,
204790,
213977,
274502,
1258139,
},
["Visuale Falena Mangiafelci"] = {
48795,
},
["Wintergarde Invisibility Type C"] = {
48796,
},
["See Wintergarde Invisibility Type C"] = {
48797,
},
["Invisible Stalker Fern Feeder Missile"] = {
48798,
},
["Invisible Stalker Fern Feeder Missile Effect"] = {
48799,
},
["Iniettore Runico di Cure"] = {
48807,
67489,
},
["Morte Vincolante"] = {
48808,
},
["Vita Vincolante"] = {
48809,
},
["Sparizione Anima Dimenticata"] = {
48811,
},
["Rinnova Schermagliatore"] = {
48812,
},
["Uccisione"] = {
48813,
51111,
52030,
52039,
52220,
52224,
52228,
52253,
52346,
52590,
52675,
52680,
53101,
55960,
59591,
59876,
60040,
60042,
63566,
64096,
64506,
65184,
66028,
66788,
67776,
68331,
68663,
70010,
70582,
70584,
70615,
71012,
71451,
73118,
74898,
75081,
75385,
75515,
76131,
77422,
77550,
77572,
77683,
78014,
78108,
78282,
78304,
78513,
83996,
84187,
84196,
84203,
84345,
84565,
85362,
85363,
85364,
85366,
85595,
85946,
88127,
88241,
88266,
88270,
88617,
88618,
88817,
88818,
89096,
89179,
89193,
89324,
89407,
89563,
89576,
89694,
90430,
91122,
91883,
92439,
93107,
93694,
94439,
94534,
94671,
97409,
97663,
97929,
97938,
98157,
98436,
98548,
98824,
99065,
102384,
102469,
102725,
102732,
102772,
102786,
102932,
103449,
103746,
103810,
104326,
104902,
104983,
105189,
105675,
106032,
106033,
106482,
106703,
114437,
149127,
213381,
254982,
273567,
278790,
280088,
280089,
281341,
282780,
282923,
284314,
317584,
317585,
317586,
318447,
319926,
321172,
347866,
347867,
348067,
348440,
360749,
368717,
368727,
368730,
368833,
368836,
368877,
370395,
371819,
470483,
470501,
},
["Guarda Portale della Morte"] = {
48814,
},
["Creazione Elisir di Erbanotte"] = {
48828,
},
["Forgotten Peasant Credit"] = {
48829,
},
["Forgotten Rifleman Credit"] = {
48830,
},
["Forgotten Knight Credit"] = {
48831,
},
["Forgotten Captain Credit"] = {
48832,
},
["Guarigione Gregario"] = {
48845,
},
["Furia Ferina"] = {
48848,
144865,
324835,
324836,
327144,
327146,
},
["Ruggito Temibile"] = {
48849,
59422,
143426,
380730,
1245765,
1254373,
},
["Morso Vendicativo"] = {
48850,
},
["Assalto Tombale"] = {
48851,
48852,
59079,
59080,
},
["Purezza di Guarigione"] = {
48855,
},
["Fendente Multiplo"] = {
48856,
},
["High Commander Halford Wyrmbane: Westguard Keep to Wintergarde Keep Taxi"] = {
48862,
},
["Splendore di Guarigione"] = {
48863,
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
["Vendetta di Bambina"] = {
48869,
},
["Evocazione: Draknid Spiders Trigger"] = {
48870,
},
["Sfregio Storpiante"] = {
48873,
},
["Marchio della Bestia"] = {
48876,
48877,
59233,
59237,
},
["Fendente Penetrante"] = {
48878,
},
["Chiave del Segatronchi Riparato"] = {
48881,
},
["Spiriti Redenti"] = {
48882,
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
["Runed Giant Run Pulse"] = {
48903,
},
["Runed Giant Run Pulse Effect"] = {
48904,
},
["Who Are They: Cast from Questgiver"] = {
48917,
},
["Posizione Muro Geist"] = {
48918,
},
["Salto Muro Geist"] = {
48919,
},
["Morso Atroce"] = {
48920,
279362,
1214068,
},
["Camminata Muro Geist"] = {
48930,
},
["Zevra Rapida"] = {
48954,
49322,
},
["Effetto Evocazione: Amico"] = {
48955,
},
["Horde Log Ride 01 Begin"] = {
48960,
},
["Log Ride Horde 00"] = {
48961,
},
["Dardo di Braci Periodico"] = {
48964,
},
["Chiamata dell'Araldo del Vespro"] = {
48966,
48967,
48968,
48969,
48970,
48971,
48973,
140453,
},
["Dardo di Braci"] = {
48972,
},
["Lancio Sega Circolare"] = {
48984,
},
["Sorriso Smagliante"] = {
49007,
114480,
},
["Disintegrazione"] = {
49020,
56061,
67725,
72360,
137747,
146406,
148785,
149312,
153267,
153273,
159335,
166002,
171715,
171716,
185173,
193019,
193023,
193024,
196316,
204042,
222024,
229151,
229153,
229933,
250443,
276113,
283520,
283521,
285060,
295604,
325461,
350733,
352833,
355352,
355357,
356292,
356995,
358619,
358622,
358640,
358965,
358966,
358982,
359338,
360246,
362355,
362357,
366738,
366739,
369093,
369503,
369694,
369787,
369819,
369841,
369842,
376852,
377214,
387189,
405391,
405392,
405413,
405423,
405457,
424128,
430825,
445507,
1215568,
1236949,
1239288,
1251649,
1264082,
1264084,
1264151,
1264159,
1264196,
1293553,
1293554,
1293555,
1293556,
1293557,
1293558,
},
["Fauci Idrofobe"] = {
49021,
},
["trapdooropen"] = {
49022,
},
["Arma Runica Danzante"] = {
49028,
81256,
192566,
377671,
1237032,
1237128,
1264353,
},
["trapdoorclose"] = {
49030,
1318374,
},
["Self Destruct Effect"] = {
49033,
},
["Essenza del Lich"] = {
49039,
50397,
287081,
},
["Espulsione del Maestro"] = {
49057,
},
["Attacco del Robot a Razzo"] = {
49058,
},
["Horde, Hate Monster (Spar Buddy) (>30% Health)"] = {
49059,
},
["Sermone di Hallard"] = {
49061,
49062,
},
["Incendia Combustibile"] = {
49063,
135862,
135868,
135872,
},
["Evocazione: Ghoul Gelato"] = {
49068,
},
["Controlla Carro a Vapore"] = {
49078,
},
["Evocazione: Nuvola di Fumo"] = {
49079,
},
["Inferno di Rubino"] = {
49080,
49426,
},
["Discesa Soldato"] = {
49081,
},
["Ruby Inferno Strafe Spawn"] = {
49082,
},
["Ruby Inferno Strafe Effect"] = {
49083,
},
["Venture Straggler Credit"] = {
49093,
},
["Visione del Passato"] = {
49097,
79586,
79620,
268209,
268369,
268370,
268371,
},
["Grizzly Hills - Quest - Arugal Teleport Back"] = {
49098,
},
["Evocazione: Cadavere Fetido di Troll"] = {
49103,
},
["Evocazione: Cadavere Torreggiante"] = {
49104,
},
["Evocazione: Mago d'Ombra Risorto"] = {
49105,
},
["Vehicle: Warhead Fuse"] = {
49107,
},
["Discesa Gnomo"] = {
49109,
},
["Piazzamento Ricombinatore del Flagello"] = {
49114,
},
["Sovraccarico dello Gnomo"] = {
49117,
},
["Gnomesplosione"] = {
49118,
},
["Raggio di Fuoco"] = {
49119,
170509,
184699,
246536,
419300,
420234,
421398,
423258,
423649,
423653,
423656,
428886,
1291473,
},
["Plague Wagon Credit"] = {
49122,
},
["Plague Wagon Kill Credit"] = {
49123,
},
["Test Quest Credit - Exit Vehicle Spell"] = {
49124,
},
["Infetta Troll"] = {
49125,
},
["Rianima Ghoul"] = {
49126,
},
["Canale Evento di Arugal"] = {
49128,
},
["Canale Rotazione di Arugal"] = {
49129,
},
["Arugal Event Invisibility"] = {
49130,
},
["Out of Body Experience Quest Credit"] = {
49131,
},
["Fiamma delle Braci (Cadavere Bruciato)"] = {
49132,
},
["Sparizione Passeggeri 2, 3, 4"] = {
49133,
},
["Dardo Soporifero"] = {
49134,
137238,
286378,
465183,
468009,
474272,
1217095,
1292893,
1293370,
1293459,
1293461,
},
["Ping Tatjana"] = {
49135,
},
["Monta Cavallo di Tatjana"] = {
49138,
},
["Incantesimo d'Uscita del Cavallo di Tatjana"] = {
49159,
},
["Evocazione: Tatjana"] = {
49162,
},
["Instabilità Perpetua"] = {
49163,
459376,
459461,
},
["Licantropia"] = {
49170,
},
["Instabilità Violenta"] = {
49171,
},
["Lupo Spiritico"] = {
49172,
49173,
49180,
},
["Cavalca Testata a Razzo"] = {
49177,
},
["Summon Crystal Handler"] = {
49179,
},
["Miccia della Testata"] = {
49181,
},
["Cannone della VII Legione"] = {
49190,
49191,
},
["Draco Fatuo Vendicativo"] = {
49193,
},
["Freccia di Rubino"] = {
49197,
},
["Freccia di Rubino Periodica"] = {
49199,
},
["Evocazione: Gargoyle"] = {
49206,
52602,
61777,
317250,
1242147,
},
["Defending Wyrmrest Temple: Summon Wyrmrest Defender"] = {
49207,
},
["Ember Flame Strafe Spawn"] = {
49209,
},
["Ember Flame Strafe Effect"] = {
49210,
},
["Fiamma delle Braci"] = {
49211,
},
["Defending Wyrmrest Temple: Character Script Cast From Gossip"] = {
49213,
},
["Avvia Sequenza di Autodistruzione"] = {
49218,
},
["Creazione Aria Eterna"] = {
49234,
},
["Detonazione di Rubino"] = {
49241,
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
["Espulsione della Testata"] = {
49251,
},
["Fondi Cobalto"] = {
49252,
},
["Cavalcatura Difensore della Lega dei Draghi"] = {
49256,
},
["Alliance Boat to Torpedo"] = {
49257,
},
["Fondi Saronite"] = {
49258,
},
["Sparizione Guidatore"] = {
49259,
},
["Fa' Scendere Passeggero"] = {
49261,
50077,
50078,
50079,
50080,
50081,
},
["Warhead Eject Kill Credit"] = {
49262,
},
["Velocità Fiammeggiante"] = {
49264,
57092,
66179,
101483,
108843,
116592,
126305,
255718,
307055,
389178,
},
["Carota Selvatica Penzolante"] = {
49266,
},
["Mount Mustang Cue"] = {
49267,
},
["Cavalca Mustang delle Alture"] = {
49282,
},
["Passeggero del Grifone di Guardia Invernale"] = {
49288,
},
["Evocazione: Meccanorazzo"] = {
49289,
},
["Esplosione del Siluro"] = {
49290,
},
["Corruzione di Rubino"] = {
49292,
101732,
},
["Scatto Violento"] = {
49293,
},
["Slam to ME"] = {
49294,
49298,
},
["Slam Hit"] = {
49296,
},
["Scatto Violento del Meccanorazzo"] = {
49297,
},
["Racer Slam, find Target"] = {
49299,
},
["Racer Slam Hit Destination"] = {
49302,
},
["Volo + Velocità"] = {
49303,
},
["Evocazione: Negromante Gelido"] = {
49304,
},
["Teletrasporto: Boss 1 DND"] = {
49305,
},
["Rigenerazione Mana Piena"] = {
49307,
},
["Utgarde Pinnacle Guantlet Reset Check"] = {
49308,
},
["Proximity Mine Visual"] = {
49310,
},
["Proximity Mine Pulse Visual"] = {
49311,
},
["Tame Shoveltusk"] = {
49312,
},
["Proximity Mine Area Aura"] = {
49313,
},
["Chiamata del Difensore della Lega dei Draghi"] = {
49314,
},
["Cannone di Ghiaccio"] = {
49315,
49316,
},
["Players Won - H - Summon Dark Iron Dwarf Plans"] = {
49318,
},
["Spaventa Mustang delle Alture"] = {
49319,
},
["Remove Proximity Visual Aura"] = {
49320,
},
["Esplosione Mina di Prossimità"] = {
49321,
156380,
167308,
},
["Highland Mustang Spooking Credit"] = {
49323,
},
["Racer Slam Hit (Timing Missile)"] = {
49324,
},
["Racer Slam, resolve"] = {
49325,
},
["Racer Slam, death scene: Driver"] = {
49326,
},
["Racer Slam, death scene: debris"] = {
49327,
},
["Racer Slam, death scene, Driver Over"] = {
49328,
},
["Evocazione: Ghoul Attaccante Gelato"] = {
49329,
},
["Testata Cerca Mina"] = {
49332,
},
["Visuale Cannibalismo"] = {
49334,
},
["Wyrmrest Defender version 2: Transform into Dragon form"] = {
49335,
},
["Racer Slam, death scene: car flip"] = {
49336,
},
["Racer Slam, death scene: car flip Parent"] = {
49337,
},
["Racer Slam, death scene: car flip fire"] = {
49338,
},
["Horde Kill Credit Torpedo"] = {
49340,
},
["Spostamento Soffio di Ghiaccio"] = {
49343,
99745,
},
["Evocazione: Draco di Smeraldo"] = {
49345,
74730,
75638,
},
["Sella del Draco di Smeraldo"] = {
49346,
},
["Posizionamento Ghianda di Rubino"] = {
49349,
},
["Telecomando del Meccanorazzo"] = {
49352,
},
["Racer Slam, death scene: car flip Get Dest"] = {
49353,
},
["Perpetual Instability Proc"] = {
49355,
},
["Decadenza della Carne"] = {
49356,
320390,
327548,
327549,
327550,
327551,
},
["Trasformazione Cavalcatura della Festa della Birra"] = {
49357,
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
["Effetto del Portale: Theramore"] = {
49362,
},
["Effetto del Portale: Pietrachiusa"] = {
49363,
},
["Ritorno alla Terra"] = {
49364,
85390,
85454,
85456,
157554,
157555,
},
["Destabilizza Santuario dei Draghi di Zaffiro"] = {
49367,
},
["Racer Slam, death scene, Summon Driver and Flames"] = {
49368,
},
["Wyrmrest Defender: Destabilize Azure Dragonshrine Effect"] = {
49370,
},
["Horde Boat to Torpedo"] = {
49372,
},
["Kodo della Festa della Birra Cavalcabile"] = {
49378,
},
["Kodo della Festa della Birra Grande"] = {
49379,
},
["RC Car (Red) Look and Pacify"] = {
49384,
},
["Scambio di Biglietti della Festa della Birra"] = {
49387,
},
["Testata dei Goblin"] = {
49389,
},
["Skeleton Invis"] = {
49399,
},
["Evocazione: Personaggio Scheletro"] = {
49400,
},
["Lancio Palla di Neve"] = {
49404,
56753,
128173,
145361,
175261,
175262,
191476,
275631,
383353,
383354,
385143,
1235404,
},
["Invader Taunt Trigger"] = {
49405,
},
["Invader Taunt Effect"] = {
49406,
},
["Arcane Power State"] = {
49411,
},
["Generic Quest Invisibility 1"] = {
49414,
382756,
},
["Generica Invisibilità Missione 2"] = {
49415,
},
["Missione Generica Individua Invisibilità 1"] = {
49416,
},
["Missione Generica Individua Invisibilità 2"] = {
49417,
},
["Ride Emerald Drake Que"] = {
49427,
},
["Controlla Cane"] = {
49428,
},
["Force Cast Control Dog"] = {
49429,
},
["Skeleton Summon Cue"] = {
49430,
},
["Ride Skeleton Cue"] = {
49433,
},
["Cavalca Scheletro"] = {
49434,
},
["Racer Slam, death: root and pacify"] = {
49439,
},
["Racer Slam, Slamming"] = {
49440,
},
["Contatore Meccanorazzi Colpiti"] = {
49444,
},
["Racer Kill Counter Reset"] = {
49446,
},
["Rete dei Volvar"] = {
49453,
},
["Evocazione: Invasore A"] = {
49456,
},
["Evocazione: Invasore B"] = {
49457,
},
["Evocazione: Invasore C"] = {
49458,
},
["Ride Amber Drake Que"] = {
49459,
},
["Sella del Draco d'Ambra"] = {
49460,
},
["Evocazione: Draco d'Ambra"] = {
49461,
},
["Evocazione: Draco di Rubino"] = {
49462,
},
["Ride Ruby Drake Que"] = {
49463,
},
["Sella del Draco di Rubino"] = {
49464,
},
["Mole Machine Portal Schedule"] = {
49466,
},
["Usa il Telecomando di Birranera"] = {
49468,
},
["Summon Mole Machine Hearth PoV Bunny"] = {
49469,
},
["Consumo Cioccolata"] = {
49472,
1224602,
1224604,
},
["Mole Machine Hearth Aura Already Porting"] = {
49476,
},
["Mole Machine Port to Hearth"] = {
49493,
},
["Smaltimento della Sbornia"] = {
49494,
177784,
},
["Alliance Kill Credit Torpedo"] = {
49510,
},
["Trasporto Grifone al Rifugio delle Stelle"] = {
49511,
},
["RC Car (Any) Look, Vibration"] = {
49516,
},
["Maledizione della Vita"] = {
49527,
59972,
83562,
},
["Raffica d'Ombra"] = {
49528,
51074,
59973,
85482,
102992,
148515,
148516,
165418,
196659,
222939,
231443,
231444,
231445,
231447,
232675,
232739,
232740,
232741,
232742,
234452,
241014,
241015,
242469,
243389,
243390,
253235,
253236,
253509,
253510,
254261,
254262,
269056,
270930,
270931,
270932,
272388,
273359,
281190,
281191,
319277,
319282,
394237,
395758,
395761,
397672,
397673,
397674,
397675,
397676,
397677,
404747,
404748,
404750,
429631,
429651,
440202,
1213791,
1213792,
1213795,
1213804,
1305982,
1305983,
1316577,
1316578,
1316702,
1316703,
},
["Condanna Improvvisa"] = {
49530,
81340,
461135,
},
["Vista d'Aquila"] = {
49546,
},
["Manovra Cannone di Guardia Invernale"] = {
49547,
},
["Raggio di Ghiaccio"] = {
49549,
59211,
299748,
299801,
398874,
1250168,
1250170,
1250382,
},
["Richiamo del Soldato Ferito"] = {
49550,
},
["Mindless Ghoul Aggro"] = {
49552,
49553,
},
["Evocazione: Soldato Ferito"] = {
49554,
},
["Raccolta Soldato Ferito"] = {
49556,
},
["Ping Fuciliere"] = {
49557,
},
["Elisir del Sangue di Worg"] = {
49559,
},
["Trasformazione del Worgen"] = {
49561,
81908,
84798,
189626,
199240,
199241,
199256,
204638,
249098,
304954,
},
["Penne di Artiglio dei Cieli"] = {
49566,
},
["Presa Mortale"] = {
49575,
49576,
51399,
53276,
55719,
57602,
57603,
57604,
61094,
64429,
64430,
64431,
66017,
70564,
75814,
79894,
99123,
101397,
101987,
113021,
117757,
117758,
136934,
143403,
143404,
143405,
168562,
168563,
191650,
214455,
228348,
243487,
243912,
246250,
247679,
278284,
282126,
284345,
284346,
311977,
313629,
313636,
313641,
313642,
359098,
361126,
397224,
397225,
397226,
404852,
404854,
1233502,
1265009,
1265014,
1265314,
},
["Circle of Life: Summon Reincarnated Skytalon"] = {
49581,
},
["Comandante del Cannone"] = {
49584,
},
["Semi dell'Ira Naturale"] = {
49587,
},
["Tocco della Vita"] = {
49617,
},
["That Which Creates Can Also Destroy: Target Banish"] = {
49620,
},
["Fermento"] = {
49623,
},
["Fumogeno del Guerriero"] = {
49625,
},
["Fumogeno del Sergente"] = {
49634,
},
["Reazione Forzata del Mastro Bracconiere"] = {
49640,
},
["Grifone della Furia Scarlatta"] = {
49641,
},
["Redini del Grifone della Furia"] = {
49642,
},
["Runa Guardiana"] = {
49643,
},
["Assalto del Guardiano"] = {
49644,
119843,
218109,
254325,
368459,
368460,
},
["Presenza di Yogg-Saron"] = {
49646,
},
["Evocazione: Fessura"] = {
49648,
},
["Evocazione: Effetto Fessura"] = {
49649,
},
["Fessura"] = {
49656,
76785,
76786,
161596,
161597,
161598,
161600,
161605,
162404,
162406,
192522,
193238,
193355,
213214,
213217,
213219,
248583,
364380,
381405,
381440,
381446,
381454,
381597,
381679,
406484,
},
["Visuale Portale dell'Ombra"] = {
49666,
},
["Esplosione della Fenditura"] = {
49667,
83992,
},
["Evocazione: Spirito d'Ombra"] = {
49671,
135511,
},
["BOTM - Vendor - Transform -  Alliance"] = {
49672,
},
["BOTM - Vendor - Transform -  Horde"] = {
49673,
},
["Filatterio di Thel'zan"] = {
49674,
},
["Urto Roccioso"] = {
49675,
306203,
338863,
},
["Pugno Roccioso"] = {
49676,
338858,
342425,
342599,
357218,
1237071,
},
["Scarpe da Completo"] = {
49677,
},
["Catena dell'Arpione"] = {
49679,
49682,
49683,
49684,
},
["Veicolo da Combattimento di Lungoinverno"] = {
49680,
},
["Veicolo di Lungoinverno 2"] = {
49681,
},
["Mystery of the Infinite: Script Effect Player Cast Mirror Image"] = {
49686,
},
["Fascio di Razzi"] = {
49687,
135574,
136109,
136110,
136284,
136297,
},
["Cannone Frontale"] = {
49691,
49692,
49693,
},
["Evocazione: Filatterio di Thel'zan"] = {
49695,
},
["Infected (Visual Only) (Through Death)"] = {
49702,
},
["Cosmetic: Arcane Barrage"] = {
49705,
},
["Cosmetic: Arcane Barrage Impact"] = {
49706,
224254,
},
["Veleno Instabile"] = {
49709,
99276,
99278,
99280,
160642,
412333,
423522,
1282288,
1282419,
1292156,
1292157,
1292287,
1292289,
1292576,
1301476,
1301478,
1301481,
1301484,
1310005,
},
["Arma Oscura Proc"] = {
49713,
},
["Razzo Incendiario"] = {
49714,
49716,
53420,
63666,
63667,
64539,
65026,
66186,
66195,
66541,
66542,
147136,
159100,
159315,
164788,
164789,
164790,
164879,
164882,
246445,
246446,
273727,
273728,
280140,
280142,
},
["Arma Oscura"] = {
49715,
},
["Pugno delle Rune"] = {
49717,
49729,
52702,
53068,
59151,
64874,
64967,
},
["Veicolo di Lungoinverno (Bombardiere)"] = {
49719,
},
["Fuga di Thel'zan"] = {
49726,
},
["Ortica Contorta"] = {
49730,
},
["Projections and Plans: Kill Credit"] = {
49731,
},
["Morte dello Scarafaggio"] = {
49732,
},
["Infected (Visual Only) (Small) (Through Death)"] = {
49733,
},
["Thel'zan Intro Beams"] = {
49734,
},
["Espressione Terrificante"] = {
49735,
},
["Mistura Sperimentale"] = {
49736,
269045,
327740,
327741,
376193,
},
["BOTM - Fire Brew - Belch Fire Visual"] = {
49737,
},
["Combustione Interna"] = {
49738,
266134,
266136,
457787,
457788,
457792,
},
["Richiamo Macigno"] = {
49742,
},
["Evocazione: Fiori di Rubino"] = {
49743,
49744,
49745,
57584,
},
["Evocazione: Generatore di Fiori di Rubino"] = {
49746,
},
["Create Experimental Mixture"] = {
49747,
},
["Colpo Penetrante"] = {
49749,
277116,
},
["Tocco Mieloso"] = {
49750,
},
["Martello del Virtuoso"] = {
49751,
53595,
54423,
66867,
66903,
66904,
66905,
88263,
150627,
150628,
171922,
177896,
221647,
249690,
249691,
317854,
339091,
},
["Runa della Distruzione"] = {
49753,
49755,
52715,
56036,
56037,
126943,
126944,
126945,
172910,
172912,
175636,
175642,
204379,
204386,
360312,
360459,
360482,
362504,
},
["Osservato"] = {
49754,
304795,
335401,
463658,
},
["BOTM - Woodland Brew - Squirrel Love Aura"] = {
49757,
},
["Granata dei Goblin con Propulsione a Razzo"] = {
49760,
49761,
49769,
311205,
},
["Instabilità della Mistura Sperimentale"] = {
49763,
},
["BOTM - Woodland Brew - Squirrel Hate"] = {
49764,
},
["Risolutezza di Domadraghi"] = {
49765,
},
["Telecamera a Lunga Distanza"] = {
49770,
},
["Controllo Cannone Antiaereo"] = {
49771,
49797,
},
["Cower + Fear Visual"] = {
49774,
49775,
},
["Forza il Maestro per la Corsa Automatica"] = {
49776,
},
["BOTM - Flowery Brew - Summon Flowers"] = {
49798,
},
["BOTM - Flowery Brew - Grow"] = {
49801,
},
["Servitori di Thel'zan"] = {
49808,
49809,
},
["Mine"] = {
49811,
},
["Mine Aeree"] = {
49814,
},
["Mina"] = {
49815,
230386,
258210,
305083,
},
["Nebbia dello Strangolamento"] = {
49816,
67022,
},
["Visione di Zelig"] = {
49817,
},
["Figlio dei Fiori"] = {
49818,
},
["Incastonamento Gelidanima"] = {
49820,
},
["Rigonfio"] = {
49822,
106549,
180171,
},
["BOTM - Bubble Brew - Summon Bubble"] = {
49823,
},
["Chiamata degli Spiriti di Arthas"] = {
49824,
49825,
},
["BOTM - Bubble Brew - Bubble Pulse"] = {
49826,
},
["BOTM - Bubble Brew - Bubble Self Aura"] = {
49827,
},
["Ingrandisci Bolla"] = {
49828,
},
["Frostmourne Cavern Quest Credit"] = {
49829,
},
["BOTM - Bubble Brew - Pop"] = {
49830,
},
["Carica Folgorante"] = {
49836,
62493,
},
["BOTM - Bubble Brew - Pop Visual"] = {
49837,
},
["Mine di Prossimità"] = {
49839,
63016,
63027,
65347,
},
["Lancia Folgorante"] = {
49840,
219551,
247367,
251032,
355645,
},
["Assalto Perturbante"] = {
49841,
},
["Mente Turbata"] = {
49842,
229961,
},
["Sangue Tormentato degli Antenati"] = {
49843,
},
["Usare il Telecomando di Birranera"] = {
49844,
},
["Chiama Grifone di Valguardia"] = {
49845,
49848,
},
["Mole Machine Port to Grim Guzzler (Portal)"] = {
49846,
},
["Spinta a Razzo"] = {
49847,
79430,
142005,
142015,
142016,
142018,
165445,
},
["Test Velocità"] = {
49851,
},
["Frenesia Segatronchi"] = {
49857,
},
["Make Bunny Summon Mole Machine"] = {
49858,
},
["BOTM - Belch Brew - Belch Visual"] = {
49860,
},
["Lezzo Intenso"] = {
49862,
},
["Flatulento"] = {
49864,
158357,
158358,
1230575,
},
["BOTM - Vomit Brew - Vomit Visual"] = {
49867,
},
["Lordato!"] = {
49870,
194440,
257707,
},
["Runa del Castigo"] = {
49871,
52628,
},
["Autoimpalamento di Leviroth"] = {
49882,
},
["Mystery of the Infinite: Future You's Mirror Image Aura"] = {
49889,
},
["Clessidra dell'Eternità"] = {
49890,
60808,
},
["d"] = {
49891,
},
["Acquisizione Bersaglio"] = {
49897,
79499,
79501,
88492,
229241,
473379,
},
["Attivazione Armi Robotiche"] = {
49899,
},
["Evocazione: Assalitore dell'Infinito"] = {
49900,
},
["Evocazione: Distruttore dell'Infinito"] = {
49901,
},
["Evocazione: Cronomagus dell'Infinito"] = {
49902,
},
["Evocazione: Squartatempo dell'Infinito"] = {
49905,
60887,
},
["Elekk Rosa"] = {
49908,
},
["Schianto dell'Onda"] = {
49922,
78799,
79831,
234654,
257598,
257600,
381521,
},
["Mystery of the Infinite: Future You's Mirror Class Aura"] = {
49925,
},
["Mystery of the Infinite: Summon Future You"] = {
49931,
},
["Maleficio del Murloc"] = {
49935,
},
["Mystery of the Infinite: Force Cast to Player of Summon Future You"] = {
49942,
},
["Strip Master's Aura"] = {
49944,
},
["Laser Tagliente"] = {
49945,
49947,
49957,
73867,
73873,
146001,
167118,
167216,
},
["Pagliuzze"] = {
49946,
},
["BOTM - Jungle Brew - Jungle Madness Summon Aura"] = {
49949,
},
["BOTM - Jungle Brew - Jungle Madness Summon"] = {
49950,
},
["Evocazione: Kurzel"] = {
49952,
},
["BOTM - Jungle Brew - Jungle Madness Summon More"] = {
49954,
},
["Ferita Rovente"] = {
49956,
211756,
},
["Evocazione: Sciamano Drakkari"] = {
49958,
},
["Evocazione: Guardiano Drakkari"] = {
49959,
},
["Evocazione: Drakkari Casuale"] = {
49960,
},
["Follia della Giungla!"] = {
49962,
},
["BOTM - Jungle Brew - Jungle Madness Music"] = {
49963,
},
["Commerciante d'Anime Etereo"] = {
49964,
},
["BOTM - Jungle Brew - Jungle Madness Scared"] = {
49965,
},
["Botta"] = {
49966,
262944,
316218,
319843,
338005,
345627,
363377,
381237,
409281,
415753,
},
["Iron Rune Construct Taxi"] = {
49975,
49976,
},
["Kyle's Test Spell (Internal Only)"] = {
49977,
},
["Patogeno Vorace"] = {
49980,
49983,
},
["Effetto del Portale: Valguardia"] = {
49993,
},
["Effetto del Portale: Forte degli Arditi"] = {
49994,
},
["Effetto del Portale: Attracco della Vendetta"] = {
49995,
},
["Effetto del Portale: Forte dei Cantaguerra"] = {
49996,
},
["Effetto del Portale: Ritorno a Shattrath"] = {
49997,
},
["Taglio del Patto"] = {
50001,
50141,
},
["Canoa di Lou"] = {
50004,
50005,
},
["Dragonflayer Harpoon Ride"] = {
50006,
50007,
},
["BOTM - Jungle Brew - Jungle Invisibility Aura"] = {
50008,
},
["Occhiali da Sole Stravaganti"] = {
50009,
},
["BOTM - Jungle Brew - Jungle Madness Vision Effect"] = {
50010,
},
["Dragonflayer Harpoon Sounds"] = {
50011,
},
["Individua Invisibilità di Nozdormu"] = {
50012,
},
["Invisibilità di Nozdormu"] = {
50013,
},
["Mystery of the Infinite: Future You's Whisper to Controller - Nozdormu"] = {
50014,
},
["Sei un...! (PNG) Scena della Morte"] = {
50015,
},
["Handshake Kill Credit"] = {
50016,
},
["Mystery of the Infinite: Hourglass cast See Invis on Master"] = {
50020,
},
["Rimpiazza l'Elisir di Drakuru"] = {
50021,
},
["Mystery of the Infinite: Future You's Despawn Timer"] = {
50022,
},
["Mystery of the Infinite: Future You's Whisper to Controller - Farewell"] = {
50023,
},
["Barile di Piaga"] = {
50025,
57606,
59761,
84804,
85147,
85846,
89463,
91689,
188508,
282902,
282903,
283636,
283638,
286726,
287558,
301557,
301562,
327178,
327179,
329142,
340439,
340675,
341564,
},
["Fanghiglia della Piaga"] = {
50026,
57607,
61858,
84802,
84803,
85145,
85146,
85844,
85845,
89461,
89462,
282904,
},
["Traino dell'Anima"] = {
50027,
},
["Trasporto Grifone per il Forte di Guardia dell'Ovest"] = {
50028,
},
["Lascia Mummia"] = {
50032,
},
["Uccisione Carcassa Mummificata di Troll"] = {
50035,
},
["Nexus Energy Cosmetic"] = {
50036,
51518,
},
["Mystery of the Infinite: Future You's Whisper to Controller - Random"] = {
50037,
},
["Traghetto di Harry"] = {
50038,
50039,
},
["Colpi Potenziati"] = {
50044,
50045,
59213,
59214,
79329,
},
["Rosicchiaossa"] = {
50046,
},
["Osso Rotto"] = {
50047,
},
["BOTM - Jungle Brew - Jungle Gnome Vanish Aura"] = {
50048,
},
["Ethereal Pet Aura OnKill"] = {
50050,
},
["Aura Eterea della Mascotte"] = {
50051,
},
["Ethereal Pet onSummon"] = {
50052,
},
["Scudo Roteante"] = {
50053,
},
["Piedi Veloci"] = {
50054,
201198,
201201,
388809,
1261543,
},
["Ethereal Pet Aura Remove"] = {
50055,
},
["Stomaco di Ferro"] = {
50056,
193546,
},
["Mystery of the Infinite: Hourglass of Eternity Visual/Sound Aura"] = {
50057,
},
["Pet OnKill Steal Essence - Get Target"] = {
50059,
},
["Soldato Zucca"] = {
50062,
177946,
},
["Ethereal Pet OnKill Give Token (Missile)"] = {
50063,
},
["Trasporto di Orf"] = {
50064,
},
["Detonazione Zucca"] = {
50066,
},
["Ethereal Pet OnKill Give Token"] = {
50067,
},
["Wyrmrest Defender: Flight Aura"] = {
50069,
},
["Evocazione: Soldati Zucca"] = {
50070,
177944,
},
["Evocazione: Missile Soldato Zucca"] = {
50071,
177945,
},
["BOTM - Bubble Brew - Trigger Missile"] = {
50072,
},
["Wyrmrest Defender: Force Player to Ride Wyrmrest Defender"] = {
50073,
},
["Menoma Carne"] = {
50075,
},
["Montante Ingombrante"] = {
50084,
},
["Legame d'Energia"] = {
50087,
50088,
296450,
330884,
330894,
352020,
352547,
},
["Ira della Miseria"] = {
50089,
59856,
},
["Tocco della Miseria"] = {
50090,
},
["Punta di Ghiaccio"] = {
50094,
54532,
57454,
69134,
141413,
},
["[DND] BOTM - Honey Brew - Rooted"] = {
50095,
},
["Attivatore Punta di Ghiaccio"] = {
50097,
},
["Scatenare la Bestia"] = {
50099,
206910,
},
["Ethereal Pet OnKill Steal Essence"] = {
50101,
},
["Ulfang: Force Cast Player Eyes of the Eagle"] = {
50102,
},
["Alpha Worg: Quest Completion Script"] = {
50103,
},
["Alpha Worg: Quest Complete"] = {
50104,
},
["Violento Uragano"] = {
50105,
},
["Estrazione Magica"] = {
50131,
50132,
58185,
100394,
100395,
},
["Teletrasporto - Ibernia, da Cupola di Transito a Scogliera d'Ambra"] = {
50135,
},
["Visuale Emersione"] = {
50142,
274948,
},
["Epurazione Virtuosa"] = {
50146,
},
["Ricordi Infestanti"] = {
50153,
},
["Sfera di Protezione"] = {
50161,
},
["Fuel Tank Aggro"] = {
50162,
},
["Verga del Risveglio"] = {
50165,
},
["Sangue di Worg"] = {
50166,
},
["The Cleansing: Summon Your Inner Turmoil"] = {
50167,
},
["Percossa Pinnata"] = {
50169,
227185,
},
["Evocazione: Guardiano dell'Elekk Rosa"] = {
50180,
},
["Aura di Celerità Arcana"] = {
50182,
56827,
76591,
},
["Aura Vitale degli Elekk Rosa Sfilanti"] = {
50186,
},
["Sacca Botanica di Mycah"] = {
50194,
},
["Tocco Marcio"] = {
50196,
50197,
191442,
194982,
390275,
390276,
},
["Combustione Magica"] = {
50198,
56860,
},
["Cosmetic - Right Hand Sparkle"] = {
50200,
},
["Spotlight (Small)"] = {
50201,
},
["Morsa d'Acciaio"] = {
50204,
},
["Vapore Cocente"] = {
50206,
396877,
},
["Zefiro"] = {
50215,
50216,
84638,
84651,
85734,
85740,
89813,
124087,
124089,
142521,
142525,
142844,
142850,
166778,
166795,
176257,
176263,
177135,
177137,
240954,
374227,
},
["The Cleansing: Script Effect Player Cast Mirror Image"] = {
50217,
},
["The Cleansing: Your Inner Turmoil's Mirror Image Aura"] = {
50218,
},
["The Cleansing: Your Inner Turmoil's Whisper to Controller - Spawn 01"] = {
50219,
},
["The Cleansing: Your Inner Turmoil's Whisper to Controller - Spawn 02"] = {
50221,
},
["The Cleansing: Your Inner Turmoil's Whisper to Controller - On Health 50%"] = {
50222,
},
["The Cleansing: Your Inner Turmoil's Whisper to Controller - On Death"] = {
50223,
},
["Visione Zombi!"] = {
50224,
},
["Invisibilità di Dracombra"] = {
50225,
50226,
},
["Minaccia Casuale (Provocazione)"] = {
50230,
50231,
},
["Ira Rovente"] = {
50232,
209287,
219548,
254026,
254027,
254028,
254029,
421987,
421992,
422000,
423301,
},
["Spotlight (Scaled to Creature)"] = {
50236,
},
["The Cleansing: Your Inner Turmoil's On Death Cast on Master"] = {
50238,
},
["Cariche Evasive"] = {
50241,
},
["1000001"] = {
50242,
},
["Impara Lingua"] = {
50243,
},
["01001000"] = {
50246,
},
["Sentiero di Illidan"] = {
50247,
89733,
},
["Aura Evasiva"] = {
50248,
},
["Sentiero delle Fiamme di Illidan"] = {
50249,
},
["Martire"] = {
50253,
},
["Lancia Avvelenata"] = {
50255,
50258,
53059,
54630,
55521,
58967,
59178,
59331,
59334,
60988,
76516,
81249,
197959,
198904,
205736,
273671,
278178,
374221,
413814,
427376,
1283001,
},
["Detonazione Cocente"] = {
50257,
},
["Dita Veloci"] = {
50261,
92680,
341311,
378427,
1267210,
},
["Assalto Scattante"] = {
50262,
},
["Rapidità del Marinaio"] = {
50263,
},
["Mmmrrrggglll Demoralizzante"] = {
50267,
80522,
},
["Perdita d'Olio"] = {
50269,
},
["Magia Stabilizzata"] = {
50275,
},
["Lancio Boccale"] = {
50276,
140391,
140392,
146213,
146214,
146217,
},
["Aura di Controllo Imbarilato"] = {
50278,
},
["Copia di Scudo Elementale"] = {
50279,
},
["Rivestimento Oleoso"] = {
50280,
},
["Segugio Distorcente Nero"] = {
50281,
},
["Lancio della Reliquia"] = {
50282,
},
["Sciame Accecante"] = {
50283,
50284,
},
["Azure Dragon: On Death Force Cast Wyrmrest Defender to Whisper to Controller - Random"] = {
50287,
},
["Argent Crusade, We Are Leaving!: Argent Soldier Quest Credit"] = {
50289,
},
["Fire Upon the Waters: Sail Burning Kill Credit"] = {
50290,
},
["Bersaglio Volante Aquila Imperiale"] = {
50292,
},
["Ragnatela Appiccicosa"] = {
50295,
75530,
99219,
99223,
99230,
99231,
224457,
246855,
341750,
372030,
372160,
372680,
378232,
397123,
446344,
446349,
446365,
456212,
456213,
},
["Lancio Macigno Mancato"] = {
50298,
},
["Gran Maestro in Primo Soccorso"] = {
50299,
},
["Gran Maestro Erbalista"] = {
50301,
},
["Spruzzo di Frammenti"] = {
50302,
57051,
},
["Influenza Suina"] = {
50303,
},
["Contagio"] = {
50304,
77575,
196105,
196780,
196782,
267242,
337959,
337961,
453096,
},
["Calcio Falciante"] = {
50306,
50311,
},
["Gran Maestro Scuoiatore"] = {
50307,
},
["Gran Maestro Minatore"] = {
50309,
},
["Emersione Trivella"] = {
50313,
},
["Sfera da Ballo"] = {
50314,
50315,
124526,
473080,
},
["Evocazione: Sfera da Ballo"] = {
50317,
},
["Disco Volante Dimostrativo"] = {
50320,
},
["Osso Affilato"] = {
50323,
},
["Controllo dell'Arpione Vrykul"] = {
50331,
},
["Flagello dello Stolto"] = {
50332,
},
["Uncino del Flagello"] = {
50335,
71140,
326480,
},
["Arpione Scorticadraghi"] = {
50337,
50338,
50339,
},
["Tocco dell'Incubo"] = {
50341,
206855,
},
["Combina Progetti del Golem"] = {
50342,
},
["Comandante della Lega dei Draghi"] = {
50343,
},
["Trasfusione del Sogno"] = {
50344,
},
["Furia delle Fiamme"] = {
50348,
50350,
50351,
50353,
50354,
50355,
50357,
196438,
},
["Iniezione della Piaga"] = {
50356,
},
["Trappola della Fossa"] = {
50360,
},
["Armatura Marcia"] = {
50361,
137737,
139838,
139839,
139840,
},
["Scudo di Roccia"] = {
50363,
50364,
175058,
257567,
},
["Mutazione del Liquore Etereo"] = {
50368,
},
["Liquore Etereo"] = {
50369,
},
["Getto di Vapore"] = {
50375,
52531,
59141,
66203,
93655,
128408,
147863,
157971,
157974,
157975,
160431,
173169,
213046,
216194,
248781,
288277,
336394,
336395,
396302,
396879,
419771,
442487,
442488,
},
["Foschia Sporasangue"] = {
50380,
},
["Cosmetic - Stun (no anim)"] = {
50381,
},
["Risveglio Antichi"] = {
50382,
50383,
},
["Flesh Construct Test"] = {
50389,
50390,
},
["Psicosi"] = {
50396,
63795,
65301,
},
["Pubblicità Istruttore di Equitazione"] = {
50398,
},
["Effetto Pubblicità Istruttore di Equitazione"] = {
50399,
67109,
67110,
67111,
},
["Lama di Ghiaccio"] = {
50401,
51714,
281425,
},
["Lancio d'Ossa"] = {
50403,
82625,
115082,
221314,
267672,
372226,
372955,
},
["Tuono Forgiato"] = {
50405,
},
["Fiamma Avvolgente"] = {
50407,
50408,
412872,
},
["Assalto della Zanna"] = {
50410,
},
["Carica del Magnatauro"] = {
50413,
52088,
52167,
52169,
},
["Incantesimo della Morte"] = {
50415,
331676,
331677,
},
["Arma della Morsa Gelida"] = {
50416,
50484,
61165,
61166,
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
["Wyrmrest Vanquisher Dummy"] = {
50428,
50429,
},
["Divora Ghoul"] = {
50430,
50431,
50432,
50437,
},
["Spezzagambe"] = {
50433,
86977,
174438,
},
["Script Cast Summon Image of Drakuru 05"] = {
50439,
},
["Reagent Check (Survival Mojo)"] = {
50441,
},
["Crystal Spike Pre-visual"] = {
50442,
},
["Evocazione: Drakuru"] = {
50446,
},
["Dardo della Tempesta di Thiassi"] = {
50456,
},
["Area Antimagia"] = {
50461,
50462,
51052,
52893,
52894,
53636,
53637,
79907,
135233,
145629,
162624,
162625,
164065,
164225,
165775,
222791,
332829,
332831,
357030,
361629,
384595,
384596,
384601,
396883,
397303,
397304,
397305,
397306,
397307,
397308,
401390,
401391,
401392,
401393,
},
["Nutrizione"] = {
50464,
52554,
57765,
59991,
63242,
63556,
66066,
93332,
289022,
422090,
423612,
423618,
428004,
},
["Maestro PvP di Tetrorivo"] = {
50467,
},
["Blackriver Kill Credit"] = {
50468,
},
["Ritmo del Caduto"] = {
50470,
52579,
52621,
},
["Escape from Silverbrook Credit Master"] = {
50471,
},
["Lascia Falce di Antiok"] = {
50472,
},
["Escape from Silverbrook Credit"] = {
50473,
},
["Evocazione: Serraglio"] = {
50476,
50495,
50496,
},
["Sfera dell'Essenza Eterea"] = {
50477,
},
["Impatto della Sfera dell'Essenza Eterea"] = {
50478,
},
["Presa dei Titani (Scudo)"] = {
50483,
},
["Creazione Visuale Oggetto Sfera da Ballo"] = {
50487,
},
["Discesa Passeggeri 1 e 2"] = {
50491,
},
["Listening to Music CHECK"] = {
50492,
279071,
},
["Ascolto Musica"] = {
50493,
},
["Manto di Fulmini"] = {
50494,
},
["Urlo del Caos"] = {
50497,
50513,
},
["Listening to Music (Parent)"] = {
50499,
},
["Carica del Rinoceronte"] = {
50500,
55193,
},
["Mieticarne"] = {
50501,
},
["Stato dell'Oracolo Cantapioggia"] = {
50503,
},
["Scossa Arcana"] = {
50504,
226332,
226339,
304475,
1217556,
},
["Congedo: Gargoyle"] = {
50515,
},
["Corsaro del Terrore"] = {
50517,
215841,
304062,
},
["Draga Profonda"] = {
50520,
},
["Urto di Gorloc"] = {
50522,
},
["Melma Paralizzante"] = {
50523,
51137,
277106,
277107,
365020,
365225,
},
["Raffica di Fuochi d'Artificio"] = {
50530,
},
["Gossip NPC Appearance - All, Pirate Day"] = {
50531,
},
["Questgiver Loves Direbrew's Brew"] = {
50532,
},
["Attacco Inverso"] = {
50533,
},
["Estrazione di Potere"] = {
50534,
50535,
50537,
50572,
182567,
425325,
},
["Scoppio Eruttante"] = {
50538,
},
["Cosmetic - Parachute Stuck"] = {
50544,
},
["The Focus on the Beach: Ley Line Focus Control Ring Effect"] = {
50546,
},
["Atop the Woodlands: Ley Line Focus Control Amulet Effect"] = {
50547,
},
["The End of the Line: Ley Line Focus Control Talisman Effect"] = {
50548,
},
["Carving Stone Visual"] = {
50549,
},
["Horde Questgiver Takes a drink"] = {
50551,
},
["Horde Questgiver Tries Dire Brew"] = {
50552,
},
["Incidi Pietra"] = {
50554,
50562,
50563,
50568,
50569,
},
["Questgiver Finishes Drinking"] = {
50555,
},
["Cavalca Wilhelm"] = {
50556,
},
["Grifone verso Rifugio di Pinambrato"] = {
50557,
50559,
50629,
},
["Summon Conquest War Rider"] = {
50560,
},
["Taglio Arcano"] = {
50573,
204275,
205200,
225096,
},
["Frammento di Ghiaccio"] = {
50578,
55046,
61269,
166869,
169384,
258076,
285253,
290621,
298021,
298246,
348953,
375950,
},
["Sfera Congelata"] = {
50579,
50580,
},
["Evocazione: Sfere Congelate"] = {
50583,
50584,
50586,
},
["Macigno di Ghiaccio"] = {
50588,
52613,
54673,
386222,
386264,
389683,
389900,
406432,
406434,
},
["Evocazione: Serfex il Razziatore"] = {
50595,
},
["Spirit Particles (purple) + Dead"] = {
50596,
},
["Stalagmite di Ghiaccio"] = {
50597,
},
["Pergamena dell'Intelletto II"] = {
50598,
},
["Pergamena dell'Intelletto III"] = {
50599,
},
["Pergamena dell'Intelletto IV"] = {
50600,
},
["Pergamena dell'Intelletto V"] = {
50601,
},
["Pergamena dell'Intelletto VI"] = {
50602,
},
["Pergamena dell'Intelletto VII"] = {
50603,
},
["Pergamena dell'Intelletto VIII"] = {
50604,
},
["Pergamena della Versatilità II"] = {
50605,
},
["Pergamena della Versatilità III"] = {
50606,
},
["Pergamena della Versatilità IV"] = {
50607,
},
["Pergamena della Versatilità V"] = {
50608,
},
["Pergamena della Versatilità VI"] = {
50609,
},
["Pergamena della Versatilità VII"] = {
50610,
},
["Pergamena della Versatilità VIII"] = {
50611,
},
["Pergamena della Tempra II"] = {
50612,
},
["Pergamena della Tempra III"] = {
50614,
},
["Pergamena della Tempra IV"] = {
50616,
},
["Pergamena della Tempra V"] = {
50617,
},
["Pergamena della Tempra VI"] = {
50618,
},
["Pergamena della Tempra VII"] = {
50619,
},
["Pergamena della Tempra VIII"] = {
50620,
},
["Canale Fulminante"] = {
50626,
50639,
50640,
64768,
99410,
134995,
138911,
138912,
140573,
140839,
185633,
199682,
254369,
258205,
262995,
265515,
265673,
269382,
272175,
314987,
390777,
},
["Cavalca Rinoceronte"] = {
50628,
},
["Espulsione di Tutti i Passeggeri"] = {
50630,
63109,
68576,
99792,
104321,
104325,
104327,
104328,
104329,
104331,
133664,
140641,
158747,
},
["Il Birraio Ferroscuro Beve"] = {
50631,
},
["Collegamento con il Piano dell'Acqua"] = {
50632,
},
["Crusade Recruit Kill Credit"] = {
50633,
},
["Captain Rupert Kill Credit"] = {
50634,
},
["Ruggito Tormentato"] = {
50636,
},
["Rottura del Mana"] = {
50637,
50638,
203704,
},
["Bolero da Mariachi"] = {
50644,
},
["Pantaloni da Mariachi"] = {
50647,
},
["Il Birraio Ferroscuro sta Dormendo"] = {
50650,
},
["Il Birraio Ferroscuro si Pavoneggia"] = {
50651,
},
["Taglio Gelido"] = {
50654,
50655,
},
["Cosmetic - Shadow Fissure"] = {
50657,
155854,
},
["Raggio Concentrato"] = {
50658,
63346,
63368,
63976,
174107,
360155,
360323,
360873,
362870,
},
["Raggio di Conversione"] = {
50659,
54491,
69578,
69856,
},
["Risolutezza Indebolita"] = {
50661,
147207,
310562,
331440,
},
["Forza Evocazione: Crociato Jonathan"] = {
50663,
},
["Evocazione: Crociato Jonathan"] = {
50664,
},
["Sanguinamento"] = {
50665,
50681,
50695,
167596,
203204,
222061,
341863,
1221097,
},
["Jonathan Morente"] = {
50666,
},
["Crociato Scade"] = {
50667,
},
["Quest Credit"] = {
50669,
72934,
73906,
167577,
207140,
207224,
232612,
292030,
302671,
316857,
406300,
426034,
426094,
426130,
426149,
426166,
432018,
432023,
433196,
436874,
},
["Aura Periodica"] = {
50670,
187687,
240788,
},
["Kill Credit Jonathan 01"] = {
50671,
},
["Demoralizzatore"] = {
50672,
50674,
},
["Forza Evocazione: Crociato Lamoof"] = {
50673,
},
["Martellacarne"] = {
50676,
50677,
},
["Evocazione: Crociato Lamoof"] = {
50678,
},
["Lamoof Morente"] = {
50679,
},
["Jonathan Kill Credit"] = {
50680,
},
["Voce Rauca"] = {
50682,
},
["Kill Credit Lamoof 01"] = {
50683,
},
["Lamoof Kill Credit"] = {
50684,
},
["Assalto Pestilenziale"] = {
50688,
52373,
52379,
53694,
54469,
55255,
55321,
56361,
57599,
58839,
58843,
59133,
59985,
60186,
61109,
61600,
67724,
69912,
71924,
79902,
164063,
178277,
222465,
271139,
},
["Presenza Sanguigna"] = {
50689,
54476,
55212,
},
["Campo Immobilizzante"] = {
50690,
},
["Forza Evocazione: Crociata Josephine"] = {
50691,
},
["Evocazione: Crociata Josephine"] = {
50692,
},
["Josephine Morente"] = {
50693,
},
["Birraio Lancia Boccale"] = {
50696,
},
["Kill Credit Jospehine 01"] = {
50698,
},
["Josephine Kill Credit"] = {
50699,
},
["Lancio Malta"] = {
50701,
},
["Carica Fulminante"] = {
50703,
62279,
62466,
91871,
91872,
93959,
116374,
121689,
123940,
123941,
136495,
138249,
356746,
376315,
377467,
377755,
377881,
377885,
377886,
377888,
377889,
377893,
378829,
399346,
434432,
434439,
434466,
457347,
457352,
1287980,
},
["Mojo Modificato"] = {
50706,
},
["Congeda Arma Runica"] = {
50707,
},
["Stringa Aura Jonathan 01"] = {
50709,
},
["Stringa Aura Jonathan"] = {
50710,
},
["Stringa Aura Josephine 01"] = {
50711,
},
["Stringa Aura Josephine"] = {
50712,
},
["Massacro Inarrestabile"] = {
50713,
50714,
444780,
},
["Pelle Caricata"] = {
50717,
50718,
59276,
59277,
},
["Evocazione: Fiocco di Neve"] = {
50719,
},
["Stringa Aura Lamoof"] = {
50722,
},
["Stringa Aura Lamoof 01"] = {
50723,
},
["Stato dell'Oracolo Toccaluce"] = {
50726,
},
["Stato dell'Oracolo Soffiabruma"] = {
50727,
},
["Frenzyheart Chicken: Invisibility"] = {
50734,
},
["Frenzyheart Chicken: See Invisibility"] = {
50735,
},
["Evocazione: Guerrero"] = {
50736,
},
["Creazione Medaglione dei Drakkari"] = {
50737,
},
["Don Carlos Hatless Transform"] = {
50738,
},
["Stormo del Corvo"] = {
50740,
223952,
232321,
232322,
},
["Combinazione Melma"] = {
50741,
50742,
},
["Evocazione: Poltiglia Ferrosa"] = {
50747,
},
["Apple Crush"] = {
50749,
},
["Cura del Corvo"] = {
50750,
223953,
},
["Corri alla Postazione 01"] = {
50751,
},
["Tempesta della Pena"] = {
50752,
59772,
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
["Folgore del Dolore"] = {
50760,
59726,
},
["Pilastro della Sofferenza"] = {
50761,
59727,
},
["Lightning Arc State"] = {
50771,
},
["Visuale Evocazione: Cavalcatura Empia"] = {
50772,
},
["Urto Tonante"] = {
50774,
59370,
60925,
68771,
80835,
86089,
121238,
121239,
172454,
173135,
195129,
222016,
240126,
271582,
276754,
286321,
287973,
303135,
336418,
396344,
396346,
396347,
},
["[ph] exploding barrel trigger"] = {
50775,
},
["Poltiglia Ferrosa Visuale"] = {
50777,
},
["Visuale Zona del Vuoto"] = {
50778,
69422,
82397,
},
["Runa del Fato dell'Energia Primordiale"] = {
50781,
},
["Energizzazione Nuclei"] = {
50785,
54069,
56251,
59372,
61407,
62136,
},
["Evocazione: Nano del Ferro"] = {
50789,
50790,
50791,
50794,
56243,
59860,
},
["Evocazione: Trogg del Ferro"] = {
50792,
50793,
59859,
},
["Varco di Zul'drak"] = {
50795,
},
["Nucleo Roteante Passivo"] = {
50798,
},
["Evocazione: Melma Malformata"] = {
50801,
50802,
50803,
59858,
},
["Visuale Nucleo Roteante"] = {
50805,
},
["Olio di Fegato di Murloc"] = {
50809,
},
["Cura Unità Vicine"] = {
50817,
},
["Rimozione Caverna del Sussurro di Serinar"] = {
50818,
},
["Rimozione Runa del Sussurro di Serinar"] = {
50820,
},
["Rimozione Camera del Sussurro di Serinar"] = {
50821,
},
["Evocazione: Nano Terrigeno"] = {
50824,
50825,
50826,
},
["Presa Pietrificante"] = {
50836,
},
["Anello Fulminante"] = {
50840,
50841,
51849,
59848,
59849,
59861,
},
["Lancio del Macigno"] = {
50843,
59742,
75023,
150918,
166197,
166198,
166205,
166207,
167722,
177116,
177122,
186148,
190601,
226232,
257656,
257657,
257658,
269124,
269652,
275778,
275829,
341463,
358228,
358229,
358230,
388182,
388183,
388843,
420497,
420499,
420648,
426613,
428893,
440452,
450338,
450452,
470050,
470054,
1270550,
1270551,
1270552,
1270848,
1292233,
1305947,
1305948,
1305949,
},
["Specchio di Sangue"] = {
50844,
50845,
70445,
70450,
70451,
70821,
70837,
70838,
71510,
206977,
221847,
264603,
264609,
264704,
272385,
},
["Danni Specchio di Sangue"] = {
50846,
},
["Trapassamento"] = {
50853,
105859,
208224,
208225,
261231,
261232,
273301,
277571,
301525,
301530,
301536,
301580,
301581,
323943,
341178,
341185,
1239396,
1239405,
1239407,
},
["Calcio Laterale"] = {
50854,
81001,
189469,
197250,
},
["Maestro PvP di Ciel Sereno"] = {
50855,
},
["Blue Sky Kill Credit"] = {
50856,
},
["Maestro PvP della Baia della S.P.R. & Co."] = {
50857,
},
["Venture Bay Kill Credit"] = {
50858,
},
["Volo verso Sholazar"] = {
50859,
50860,
50861,
},
["Volo per Sholazar (Trasporto)"] = {
50863,
},
["Clessidra dell'Eternità Vicina"] = {
50867,
},
["Kodo della Festa della Birra"] = {
50869,
},
["Squartamento Selvaggio"] = {
50871,
126668,
263854,
279527,
},
["Carica Cavalcante"] = {
50876,
},
["Rocket (Always Misses)"] = {
50878,
},
["Blood Mirror (Target Picker)"] = {
50883,
},
["Rocket (Hits Target)"] = {
50892,
},
["Precious Elemental Fluids: Summon Water Rift"] = {
50893,
},
["Ratto di Zul'drak"] = {
50894,
},
["Folgore di Fulmini"] = {
50900,
59852,
62017,
93278,
171727,
178018,
},
["Protezioni di Jormungar"] = {
50901,
50964,
},
["Protezioni di Nerubiano"] = {
50902,
50966,
},
["Giudizio del Massacro"] = {
50905,
},
["Sigillo di Furia"] = {
50907,
50908,
},
["Blood Mirror (Transition Visual)"] = {
50910,
},
["Protezioni di Scaglie di Dragone"] = {
50913,
},
["Validazione Trasporto a Guardia Invernale"] = {
50914,
},
["Consacrazione Furente"] = {
50915,
},
["Gluttonous Lurkers: Create Basilisk Crystals Cover"] = {
50918,
},
["Creazione Cristalli di Basilisco"] = {
50919,
},
["Furia Sprezzante"] = {
50920,
50921,
},
["Avvoltoio di Sangue"] = {
50922,
},
["Dash Gash PreSpell"] = {
50923,
},
["Dash Gash ReturnToTank"] = {
50924,
},
["Gluttonous Lurkers: Create Zul'drak Rat Cover"] = {
50926,
},
["Creazione Ratto di Zul'drak"] = {
50927,
},
["Gluttonous Lurkers: Summon Gorged Lurking Basilisk"] = {
50928,
},
["Protezione della Bestia"] = {
50929,
},
["L70ETC Earthquake SMALLER"] = {
50934,
},
["Cuoio Boreale Pesante"] = {
50936,
},
["Corazza Foderata della Genia Glaciale"] = {
50938,
},
["Gambiere della Genia Glaciale"] = {
50939,
},
["Spalletti della Genia Glaciale"] = {
50940,
},
["Guanti della Genia Glaciale"] = {
50941,
},
["Stivali della Genia Glaciale"] = {
50942,
},
["Cintura della Genia Glaciale"] = {
50943,
},
["Corazza Artica"] = {
50944,
},
["Gambiere Artiche"] = {
50945,
},
["Spalletti Artici"] = {
50946,
},
["Guanti Artici"] = {
50947,
},
["Stivali Artici"] = {
50948,
},
["Cintura Artica"] = {
50949,
},
["Corazza Foderata del Freddo Selvaggio"] = {
50950,
},
["Gambiere del Freddo Selvaggio"] = {
50951,
},
["Spallacci del Freddo Selvaggio"] = {
50952,
},
["Guanti del Freddo Selvaggio"] = {
50953,
},
["Stivali del Freddo Selvaggio"] = {
50954,
},
["Cintura del Freddo Selvaggio"] = {
50955,
},
["Corazza Foderata di Nerubiano"] = {
50956,
},
["Gambali Foderati di Nerubiano"] = {
50957,
},
["Spallacci di Nerubiano"] = {
50958,
},
["Guanti di Nerubiano"] = {
50959,
},
["Stivali di Nerubiano"] = {
50960,
},
["Cintura di Nerubiano"] = {
50961,
},
["Potenziamento d'Armatura Boreale"] = {
50962,
},
["Potenziamento d'Armatura Boreale Pesante"] = {
50963,
},
["Protezioni di Pellefredda"] = {
50965,
60581,
},
["Protezioni di Scaglie Gelide"] = {
50967,
60582,
},
["Zaino da Viaggio del Mastro Bracconiere"] = {
50970,
},
["Sacco da Minatore di Mammut"] = {
50971,
},
["Cappello Selvaggio"] = {
50972,
55248,
},
["Elmo del Nord"] = {
50973,
55247,
},
["Cappello Comodo di Pelle di Procione"] = {
50974,
55246,
},
["Tiratore dalla Pelle Dura"] = {
50975,
55245,
},
["Aura Gola Infiammata"] = {
50976,
},
["Assalto Colossale"] = {
50978,
151854,
220145,
},
["Noccamorbida Spaventato"] = {
50979,
},
["Cataclisma"] = {
50980,
68707,
68953,
80133,
80134,
100761,
102111,
106523,
106527,
106538,
138564,
138565,
152108,
157745,
195815,
237883,
237889,
237933,
237935,
237936,
242943,
},
["Conversione Energetica"] = {
50982,
79729,
},
["Impeto Titanico"] = {
50983,
278067,
},
["Ardibudella di Sulfuron"] = {
50986,
},
["Teletrasporto: Sholazar"] = {
50987,
},
["Bagliore del Tribunale"] = {
50988,
59870,
},
["Aura Spirito Sanguigno"] = {
50993,
},
["Pelle Rinforzata"] = {
50994,
280541,
},
["Presenza Sanguigna Potenziata"] = {
50995,
},
["Evocazione: Spirito Sanguigno"] = {
50998,
51204,
},
["Materia Oscura"] = {
51000,
51001,
51012,
59868,
65025,
248227,
254612,
255514,
255515,
318971,
318972,
318973,
318974,
319259,
1230978,
1230979,
1230988,
1230989,
1230999,
1231003,
1253616,
1256307,
1256308,
1269587,
1269588,
1269589,
},
["Richiamo del Capitano dell'Anello di Zaffiro"] = {
51002,
51006,
51007,
51008,
},
["Evocazione: Bersaglio Materia Oscura"] = {
51003,
51004,
},
["Pestatura"] = {
51005,
169106,
210219,
295356,
301999,
302001,
302697,
302698,
302700,
302701,
302703,
302704,
},
["Deviazione dell'Anima"] = {
51009,
51011,
},
["Birra Nera"] = {
51010,
},
["Dissanguamento"] = {
51013,
136978,
136979,
136981,
137689,
137690,
137691,
137692,
137696,
425748,
1300791,
1300792,
1300793,
1300795,
1300806,
1301035,
1301397,
1313778,
1313783,
1313789,
1315736,
1315737,
},
["Evocazione: Raggio Arcano"] = {
51014,
51017,
},
["Aura Ingrediente Casuale Facile"] = {
51015,
},
["Dardo Vampirico"] = {
51016,
},
["Raccolta Radiciaccia"] = {
51018,
},
["Raggio Arcano Periodico"] = {
51019,
},
["Attivatore Generazione Raggio Arcano"] = {
51022,
},
["Documento di Finkle"] = {
51023,
},
["Visuale Raggio Arcano"] = {
51024,
},
["Lancio Ingrediente"] = {
51025,
407047,
1276072,
},
["Creazione Copertura del Medaglione dei Drakkari"] = {
51026,
},
["Evocazione: Pattuglia Aerea della S.P.R. & Co."] = {
51036,
},
["Cattura Gallina Fuggiasca"] = {
51037,
},
["Volo per Sholazar Periodico"] = {
51038,
},
["Thassarian Fail Dummy"] = {
51039,
},
["Venture Co. Air Patrol Periodic (Kill Shot)"] = {
51043,
},
["Razzi Pattuglia Aerea della S.P.R. & Co."] = {
51044,
},
["Controllo Pentolone"] = {
51046,
},
["Disponibilità Radiciaccia"] = {
51047,
},
["Ingrediente Successivo"] = {
51049,
},
["Evocazione: Mago d'Ombra Runa Oscura"] = {
51050,
},
["Evocazione: Golem di Ferro Custode"] = {
51051,
},
["Amplificazione Magica"] = {
51054,
59371,
70408,
120828,
120845,
120846,
120847,
},
["Raccolta Uovo di Aquila in Salamoia"] = {
51055,
},
["Disponibilità Uovo di Aquila in Salamoia"] = {
51056,
},
["Raccolta Guano Screziato"] = {
51057,
},
["Disponibilità Guano Screziato"] = {
51058,
},
["Raccolta Ala di Pipistrello Disidratata"] = {
51059,
},
["Disponibilità Ala di Pipistrello Disidratata"] = {
51060,
},
["Armata Scheletrica"] = {
51061,
},
["Raccolta Scioltarello Stagionato"] = {
51062,
},
["Disponibilità Scioltarello Stagionato"] = {
51063,
},
["Raccolta Dente di Gargoyle Polverizzato"] = {
51064,
},
["Disponibilità Dente di Gargoyle Polverizzato"] = {
51065,
},
["Insegnamento Ninja"] = {
51066,
},
["Raccolta Verme della Palude Fangosa"] = {
51067,
},
["Disponibilità Verme della Palude Fangosa"] = {
51068,
},
["Raccolta Uovo di Ragno Puntuto"] = {
51069,
},
["Disponibilità Uovo di Ragno Puntuto"] = {
51070,
},
["Flight to Sholazar (Missile Warning)"] = {
51071,
},
["Raccolta Testa di Aringa Pelosa"] = {
51072,
},
["Disponibilità Testa di Aringa Pelosa"] = {
51075,
},
["Flight to Sholazar (Trigger Warning)"] = {
51076,
},
["Raccolta Sudore di Pirata Putrido"] = {
51077,
},
["Disponibilità Sudore di Pirata Putrido"] = {
51078,
},
["Raccolta Bottiglia d'Acqua della Corona di Ghiaccio"] = {
51079,
},
["Disponibilità Bottiglia d'Acqua della Corona di Ghiaccio"] = {
51080,
},
["Raccolta Ali di Vespa"] = {
51081,
},
["Disponibilità Ali di Vespa"] = {
51082,
},
["Raccolta Mojo Prismatico"] = {
51083,
},
["Disponibilità Mojo Prismatico"] = {
51084,
},
["Raccolta Artigli di Raptor"] = {
51085,
},
["Disponibilità Artigli di Raptor"] = {
51086,
},
["Raccolta Frutti di Ibisco"] = {
51087,
},
["Disponibilità Frutti di Ibisco"] = {
51088,
},
["Raccolta Ghiaccio Bollente"] = {
51089,
},
["Disponibilità Ghiaccio Bollente"] = {
51090,
},
["Raccolta Artiglio di Drago Rimpicciolito"] = {
51091,
},
["Disponibilità Artiglio di Drago Rimpicciolito"] = {
51092,
},
["Raccolta Muco di Serpente Ghiacciato"] = {
51093,
},
["Disponibilità Muco di Serpente Ghiacciato"] = {
51094,
},
["Raccolta Mucosnaso Cristallizzato"] = {
51095,
},
["Disponibilità Mucosnaso Cristallizzato"] = {
51096,
},
["Raccolta Cristalli di Basilisco Frantumati"] = {
51097,
},
["Disponibilità Cristalli di Basilisco Frantumati"] = {
51098,
},
["Raccolta Cacciatroll"] = {
51100,
},
["Disponibilità Cacciatroll"] = {
51101,
},
["Raccolta Icore di Ragno Congelato"] = {
51102,
},
["Bomba del Gelo"] = {
51103,
64623,
64624,
64625,
64627,
69845,
69846,
70521,
76682,
266155,
266156,
266158,
314869,
314874,
386781,
386881,
386910,
390612,
390614,
1260171,
1260194,
},
["Disponibilità Icore di Ragno Congelato"] = {
51104,
},
["Ingrediente Casuale Medio"] = {
51105,
},
["Ingrediente Casuale Difficile"] = {
51107,
},
["Esplosione Arcana Potenziata"] = {
51110,
59377,
},
["Monte Muzzleshot's Invisibility (Mangal)"] = {
51113,
},
["Monte Muzzleshot's Invisibility (Camp)"] = {
51114,
},
["Detect Monte's Invis (Mangal)"] = {
51115,
},
["Detect Monte's Invis (Camp)"] = {
51116,
},
["Tinnitus"] = {
51120,
},
["Bomba a Tempo"] = {
51121,
59376,
65130,
176362,
176363,
176364,
176365,
176366,
176367,
177618,
206615,
206617,
206618,
212845,
294508,
1240097,
1240099,
},
["Colpo del Fulmine Furioso"] = {
51122,
},
["Arma Letale"] = {
51124,
51128,
438833,
1250715,
},
["Sguardo Rovente"] = {
51125,
51136,
59866,
59867,
188513,
214415,
214419,
214421,
214422,
242711,
247320,
259133,
259136,
308945,
308962,
},
["New Shadowform"] = {
51126,
55086,
},
["Detonazione della Bomba a Tempo"] = {
51132,
},
["Ingrediente Casuale Facile"] = {
51134,
},
["Rianimazione del Flagello"] = {
51139,
},
["Evocazione: Bersaglio Sguardo Rovente"] = {
51146,
51147,
},
["Coscritto d'Argento Sconfitto - Evocazione: Coscritto d'Argento Contagiato"] = {
51148,
},
["Evocazione: Spirito di Coyote"] = {
51149,
},
["Visuale Frantumazione di Cristallo"] = {
51150,
},
["Posizionamento Cristalli del Cielo"] = {
51151,
},
["Aura Ingrediente Casuale Medio"] = {
51154,
},
["Calcio di Cristallo"] = {
51156,
},
["Aura Ingrediente Casuale Difficile"] = {
51157,
},
["Mutamento Planare"] = {
51162,
153623,
},
["Lancia Matasse Ingarbugliate"] = {
51165,
},
["Generazione del Fulmine Furioso"] = {
51169,
},
["Aggressione Rabbiosa"] = {
51170,
},
["Sparizione Spirito di Coyote"] = {
51171,
},
["Fulmine alla Nube"] = {
51172,
},
["A Tangled Skein: Encasing Webs - Effect"] = {
51173,
},
["Evocazione: Draghetto della Faglia"] = {
51175,
},
["Aura Sparizione Spirito di Coyote"] = {
51176,
},
["Evocazione: Goregek il Cacciatore di Pinomanto"] = {
51186,
},
["Forcecast Summon Goregek"] = {
51187,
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
["Cosmetic - Fire Force Shield (Red)"] = {
51193,
},
["Cosmetic - Low Poly Fire"] = {
51195,
56274,
57931,
},
["Forcecast Summon Dajik"] = {
51196,
},
["Forcecast Summon Zepik"] = {
51197,
},
["Forcecast Summon Lafoo"] = {
51198,
},
["Forcecast Summon Jaloot"] = {
51199,
},
["Forcecast Summon Moodle"] = {
51200,
},
["Cosmetic - Smoking Corpse"] = {
51201,
250883,
},
["Distruzione Ghoul"] = {
51202,
},
["Mente Corrosa"] = {
51203,
},
["Summon Sanguine Spirit onKill"] = {
51205,
},
["Summon Sanguine Spirit (Missile Burst)"] = {
51208,
},
["Usa Incenso di Soo-Rahm"] = {
51210,
},
["Despawn Sanguine Spirits"] = {
51212,
},
["Aura del Santuario delle Tempeste Attivo"] = {
51213,
},
["Despawn Sanguine Spirit (visual)"] = {
51214,
},
["Sparizione Soldati di Valguardia"] = {
51215,
},
["Alchemist's Apprentice Invisbuff"] = {
51216,
},
["Schiavo di Goregek"] = {
51217,
51624,
},
["Kyle's Test Spell 2(Internal Only)"] = {
51220,
},
["Trasporto per l'Avamposto della Lega degli Esploratori"] = {
51221,
},
["Percorso Trasporto Flavor"] = {
51222,
80010,
},
["Evocazione: Raptor"] = {
51224,
},
["Potenza d'Attacco Migliorata 30"] = {
51225,
},
["Withered Batwing Kill Credit"] = {
51226,
},
["Muddy Mire Maggot Kill Credit"] = {
51227,
},
["Amberseed Kill Credit"] = {
51228,
},
["Chilled Serpent Mucus Kill Credit"] = {
51229,
},
["Alchemist Finklestein Kill Credit"] = {
51232,
},
["Captain Grondel Kill Credit"] = {
51233,
},
["Aura della Collina dei Cuorferoce"] = {
51234,
},
["Dan's Passenger 1 - Abandon"] = {
51238,
},
["Aura del Rifugio dei Soffiabruma"] = {
51239,
},
["ZP - Retch! (Bunny Aura)"] = {
51241,
},
["ZP - Retch! (Bunny)"] = {
51242,
},
["Evocazione: Stendardo della Crociata d'Argento"] = {
51249,
},
["Dan's Eject All Passengers"] = {
51254,
},
["Smoldering Flames, Giest"] = {
51255,
},
["Catene del Crocolisco Prigioniero"] = {
51256,
},
["Evocazione: Crocolisco Impossessato"] = {
51257,
},
["Forcecast Summon Crocolisk"] = {
51258,
},
["Attenzione Sconfinamento"] = {
51259,
51272,
56966,
1290514,
},
["Tempra Migliorata 25"] = {
51263,
55596,
},
["Benedizione di Zim'Abwa"] = {
51265,
},
["Pilastro di Ghiaccio"] = {
51271,
167171,
281214,
316849,
},
["Critico Migliorato 15"] = {
51273,
},
["Agilità Migliorata 15"] = {
51274,
},
["Coscritto d'Argento Sconfitto KC"] = {
51279,
},
["Summon Sanguine Spirit (Short Missile Burst)"] = {
51280,
},
["Sanguine Spirit Pre-Aura"] = {
51282,
},
["Sanguine Spirit Pre-Aura2"] = {
51283,
},
["Visuale di Nutri Famiglio"] = {
51284,
},
["Assalto Sanguigno"] = {
51285,
156601,
156610,
262683,
445791,
},
["Evocazione: Servo di Freya"] = {
51286,
},
["Dardo del Caos"] = {
51287,
69576,
77069,
79939,
116858,
135664,
138559,
156975,
161142,
163308,
164846,
170435,
170442,
170446,
178076,
183227,
183346,
185812,
186523,
186947,
189992,
192956,
193022,
196670,
205121,
211571,
213229,
215279,
215409,
216095,
230852,
235951,
243300,
295420,
394244,
394246,
418558,
434589,
474375,
1217169,
1240170,
1257298,
1275781,
},
["Kill Tribunal Add"] = {
51288,
51289,
},
["Sete dell'Anima"] = {
51290,
51291,
51292,
179870,
},
["Gran Maestro Pescatore"] = {
51293,
64484,
},
["Gran Maestro Cuoco"] = {
51295,
},
["Gran Maestro Fabbro"] = {
51298,
},
["Gran Maestro Conciatore"] = {
51301,
},
["Gran Maestro Alchimista"] = {
51303,
},
["Gran Maestro Ingegnere"] = {
51305,
},
["Volontà Incrollabile"] = {
51307,
182234,
182496,
182497,
182531,
216693,
216699,
216700,
216701,
216702,
216703,
216704,
216705,
216706,
216707,
217042,
335629,
335635,
373456,
384073,
384074,
},
["Gran Maestro Sarto"] = {
51308,
},
["Gran Maestro Orefice"] = {
51310,
},
["Gran Maestro Incantatore"] = {
51312,
},
["A Tangled Skein: Summon Broken Plague Sprayer"] = {
51314,
},
["Tocco Lebbroso"] = {
51315,
},
["Lobotomia"] = {
51316,
163615,
},
["Evocazione: Crocolisco Gigante"] = {
51317,
},
["Freya Dummy"] = {
51318,
},
["Travestimento da Felcesabbia"] = {
51319,
},
["Evocazione: Sciamano Vekjik"] = {
51321,
},
["Ragnatele"] = {
51322,
157317,
433853,
1266741,
},
["Injured Rainspeaker Quest Countdown"] = {
51323,
},
["Spara RJR"] = {
51330,
},
["Colpisci Mela"] = {
51331,
},
["Manca Mela"] = {
51332,
},
["Scavo per il Tesoro"] = {
51333,
},
["Freya Trigger Dummy"] = {
51335,
},
["Inizio Scorta dell'Oracolo Ferito"] = {
51341,
},
["Summon Critter Test"] = {
51342,
},
["Razorpine's Fear Effect"] = {
51343,
},
["Aura della Paura di Pinofine"] = {
51344,
},
["Evocazione: Antica Cassa Drakkari"] = {
51345,
},
["Mazzata della S.P.R. & Co.!"] = {
51346,
51348,
51351,
51352,
51353,
},
["Mazzata della S.P.R. & Co."] = {
51349,
51359,
51360,
},
["Sholazar Basin - Freya's Vines"] = {
51354,
},
["Lancia Arpioni"] = {
51355,
},
["Vomito Vile"] = {
51356,
54340,
},
["Evocazione: Ragno"] = {
51357,
149990,
183394,
200739,
309984,
1315902,
},
["Slitta"] = {
51358,
},
["Canalizzazione Sacra"] = {
51361,
118247,
148466,
231825,
235056,
245688,
248351,
279250,
301178,
315366,
319931,
428789,
468602,
1227023,
1270886,
},
["Onda della Natura"] = {
51365,
},
["Miss Apple, Hit Bird"] = {
51366,
},
["Pure Evil: Entangling Roots Visual"] = {
51367,
},
["Segnale di Caduta del Falchetto"] = {
51369,
},
["Evocazione: Spettro Drakkari"] = {
51370,
},
["Mela Cade a Terra"] = {
51371,
},
["Lightning & Ice Channeling"] = {
51380,
},
["Lancio Granata"] = {
51381,
62486,
62487,
108298,
114152,
131414,
131415,
156294,
156655,
171720,
174530,
181987,
197699,
197706,
255011,
255248,
1307121,
1307126,
1307128,
1307137,
1309741,
},
["Forcecast Summon Huge Crocolisk"] = {
51382,
},
["Arma Runica Gelida 2"] = {
51385,
},
["Arma Runica Gelida 3"] = {
51386,
},
["Arma Runica Gelida 4"] = {
51387,
},
["Arma Runica Gelida 5"] = {
51388,
},
["Pure Evil: Saronite Knockback"] = {
51393,
},
["Decimate State"] = {
51394,
},
["Forza della Vita"] = {
51395,
75026,
},
["Pure Evil: Korfax's Cleave"] = {
51396,
},
["Scava Cristallo Lucente"] = {
51397,
},
["Scava Armatura Scintillante"] = {
51398,
},
["Scava Gemma Luminosa"] = {
51400,
},
["Scava Piatto Lucido"] = {
51401,
},
["Scava Tesoro Luccicante"] = {
51402,
},
["Despawn Crystal Handlers"] = {
51403,
},
["Chiave di Cristallo Rituale"] = {
51404,
},
["In cerca del Tesoro"] = {
51405,
},
["Aura In cerca del Tesoro"] = {
51407,
},
["Grande Orso da Battaglia"] = {
51412,
},
["Aura del Soffio Venefico"] = {
51414,
},
["Soffio Venefico"] = {
51415,
1290171,
1290174,
1293336,
1293337,
1299064,
1299065,
},
["Ping In cerca del Tesoro"] = {
51420,
},
["Assalto Distruttivo"] = {
51430,
155673,
169158,
280155,
},
["Rilascio di Potere"] = {
51431,
},
["Evocazione: Servo Decerebrato"] = {
51433,
51436,
},
["Evocazione: Metaragno"] = {
51435,
},
["Ossa Infuocate"] = {
51437,
51438,
228829,
228830,
228844,
246917,
246918,
289352,
289353,
},
["Scava Lepre Sfavillante"] = {
51441,
},
["Benedizione della Lepre Sfavillante"] = {
51442,
},
["Scava Insetto Luccicante"] = {
51443,
},
["Scintillio dell'Insetto Luccicante"] = {
51444,
},
["Check in With Bixie: Fizzcrank Airstrip to Dens of Dying Taxi"] = {
51446,
},
["Forcecast Set Oracle Friendly"] = {
51447,
},
["Oracle Intro Quest Complete"] = {
51448,
},
["Corruzione Runica"] = {
51460,
51462,
},
["Visione Glaciale"] = {
51461,
53274,
53275,
},
["Furia dei Cuorferoce"] = {
51469,
59755,
59818,
59821,
},
["Vigore di Ferro"] = {
51484,
},
["Pelle di Terra"] = {
51489,
},
["Esplosione Tonante"] = {
51490,
52717,
53071,
55825,
57784,
59154,
60010,
71935,
77556,
79797,
80068,
204406,
204408,
221092,
222883,
227509,
228947,
284120,
284121,
},
["Assalto Inarrestabile"] = {
51491,
59039,
},
["Pugno di Ferro"] = {
51494,
126307,
134832,
134833,
134859,
},
["Mazzo superiore - Orso Cavalcabile"] = {
51495,
},
["Raggio Cesellante"] = {
51496,
59034,
75184,
},
["Fiamma Ardente"] = {
51500,
58579,
86087,
99917,
99918,
122012,
131781,
183396,
183399,
206224,
228193,
228197,
228200,
247912,
288494,
427247,
},
["Clear Patrol Quests"] = {
51506,
},
["Evocazione: Frammento"] = {
51507,
192211,
192487,
192490,
},
["B.O.M.B.A. da Festa"] = {
51508,
51510,
},
["Clear Patrol Quests II"] = {
51509,
},
["Lancio Macigno di Ghiaccio"] = {
51511,
51590,
54539,
},
["Difesa di Neltharion"] = {
51512,
},
["Clear Troll Patrol Quests"] = {
51515,
},
["Visuale Iniziato Cavaliere della Morte"] = {
51519,
},
["Iniziato Cavaliere della Morte (Maschio, Umano)"] = {
51520,
},
["Iniziato Cavaliere della Morte (Femmina, Umana)"] = {
51534,
},
["Iniziato Cavaliere della Morte (Maschio, Elfo della Notte)"] = {
51535,
},
["Iniziato Cavaliere della Morte (Femmina, Elfa della Notte)"] = {
51536,
},
["Iniziato Cavaliere della Morte (Femmina, Nana)"] = {
51537,
},
["Iniziato Cavaliere della Morte (Maschio, Nano)"] = {
51538,
},
["Iniziato Cavaliere della Morte (Maschio, Gnomo)"] = {
51539,
},
["Iniziato Cavaliere della Morte (Femmina, Gnoma)"] = {
51540,
},
["Iniziato Cavaliere della Morte (Maschio, Draenei)"] = {
51541,
},
["Iniziato Cavaliere della Morte (Femmina, Draenei)"] = {
51542,
},
["Iniziato Cavaliere della Morte (Maschio, Orco)"] = {
51543,
},
["Iniziato Cavaliere della Morte (Femmina, Orchessa)"] = {
51544,
},
["Iniziato Cavaliere della Morte (Femmina, Troll)"] = {
51545,
},
["Iniziato Cavaliere della Morte (Maschio, Troll)"] = {
51546,
},
["Iniziato Cavaliere della Morte (Maschio, Tauren)"] = {
51547,
},
["Dardo Mortale"] = {
51854,
51855,
220101,
264106,
289429,
324589,
330926,
340678,
340773,
340783,
341105,
344938,
361215,
387613,
430168,
440195,
453179,
1278893,
1278894,
},
["Iniziato Cavaliere della Morte (Femmina, Tauren)"] = {
51548,
},
["Iniziato Cavaliere della Morte (Maschio, Reietto)"] = {
51549,
},
["Iniziato Cavaliere della Morte (Femmina, Reietta)"] = {
51550,
},
["Iniziato Cavaliere della Morte (Maschio, Elfo del Sangue)"] = {
51551,
},
["Iniziato Cavaliere della Morte (Femmina, Elfa del Sangue)"] = {
51552,
},
["Afferra la Carne con gli Artigli"] = {
51553,
},
["Onde di Marea"] = {
51564,
53390,
211991,
231785,
412471,
},
["Stivali di Guardiachitina Nera"] = {
51568,
},
["Gambiere Artiche Scure"] = {
51569,
},
["Corazza Artica Scura"] = {
51570,
},
["Polsiere Foderate Artiche"] = {
51571,
},
["Elmo Artico"] = {
51572,
},
["In Pattugliamento"] = {
51573,
},
["Stringa Aura In Pattugliamento"] = {
51580,
},
["[DND] Creature Random Size (0 - 50)"] = {
51583,
},
["Torrente Ghiacciato"] = {
51584,
209692,
},
["Stato dell'Evocanebbie"] = {
51589,
},
["Raccolta Prole Primordiale"] = {
51592,
51593,
},
["Evocazione: Prole Primordiale"] = {
51595,
},
["Cocooned: Player Not On Quest"] = {
51596,
},
["Evocazione: Prigioniero Ammorbato"] = {
51597,
},
["Cocooned: Player On Quest"] = {
51598,
},
["Evocazione: Coscritto Prigioniero"] = {
51599,
},
["Botta in Testa"] = {
51601,
80146,
91050,
100080,
100089,
120738,
127433,
133160,
163126,
217490,
220956,
244888,
249864,
316068,
338004,
342248,
},
["Catene di Rhunok"] = {
51606,
51607,
},
["Arresto Statico"] = {
51612,
59033,
},
["Sacerdote di Rhunok: Canalizza verso Profeta"] = {
51616,
},
["Cosmetic - Arcane Force Shield (Yellow - Chest x1.25)"] = {
51619,
},
["Ombre Furenti"] = {
51622,
57854,
},
["Battito del Guardiano di Sholazar"] = {
51623,
},
["Miscela Letale"] = {
51626,
197044,
},
["Energia Venefica"] = {
51637,
1284728,
},
["Elemental Rift: Air Rift Visual"] = {
51638,
},
["Aura del Villaggio di Cantapioggia"] = {
51639,
},
["Bersaglio della Bandiera della Provocazione"] = {
51640,
},
["Aura del Rifugio dei Toccaluce"] = {
51641,
},
["Aura dell'Accampamento di Lancia Selvaggia"] = {
51642,
},
["Aura della Palizzata di Kartak"] = {
51643,
},
["Aura di Muschiovivo"] = {
51644,
},
["Aura del Pilastro del Cielo"] = {
51645,
},
["Aura del Pilastro della Vita"] = {
51649,
},
["Aura del Covo dei Pinomanto"] = {
51650,
},
["Aura dell'Alveare Zaffiro"] = {
51651,
},
["Aura di Cuordifiume"] = {
51652,
},
["Aura del Guardiano Volvar"] = {
51653,
},
["Aura del Guardiano Gorloc"] = {
51654,
},
["BOTM - Create Empty Brew Bottle"] = {
51655,
},
["Cavalca Mammut"] = {
51656,
61423,
},
["Bandiera della Provocazione"] = {
51657,
52605,
177735,
177736,
177740,
177741,
177760,
177761,
396061,
396063,
457161,
457165,
1272185,
1272188,
},
["Cavalcatura Mammut Zannarotta"] = {
51658,
},
["Indossa Briglie"] = {
51659,
},
["Consegna Mammut"] = {
51660,
},
["Har'koa at the Altar of Har'koa: Invisibility"] = {
51666,
},
["Prontezza in Mischia"] = {
51667,
197020,
197023,
},
["Bridle Channel"] = {
51670,
},
["Speronata"] = {
51678,
54107,
54109,
59730,
60206,
61757,
62308,
62345,
67441,
67796,
73740,
78372,
81888,
93492,
142665,
149417,
151686,
160147,
160193,
183922,
213805,
248780,
256228,
264254,
275568,
279800,
287099,
327098,
},
["Urto Profondo"] = {
51681,
1231329,
},
["Furia Omicida"] = {
51690,
57840,
57841,
57842,
61851,
133009,
133010,
163287,
163288,
170687,
194364,
305356,
305359,
305360,
307207,
318541,
319107,
385813,
385814,
424556,
424562,
424564,
470786,
474478,
474483,
1235074,
1235097,
1235100,
1248011,
1248012,
1248032,
1248035,
1248065,
1248603,
1249937,
1259915,
1263280,
},
["BOTM - Empty Bottle Throw - Resolve"] = {
51694,
},
["BOTM - Empty Bottle Throw - Impact Creature"] = {
51695,
},
["BOTM - Empty Bottle Throw - Impact Ground"] = {
51697,
},
["Onore tra i Ladri"] = {
51699,
198031,
198032,
},
["Altare del Varco di Quetz'lun"] = {
51715,
},
["Piccola Manta Fatua"] = {
51716,
},
["Altar of Quetz'lun: Summon Material You"] = {
51717,
},
["Altar of Quetz'lun: Script Effect Player Cast Mirror Image"] = {
51718,
},
["Altar of Quetz'lun: Material You's Mirror Image Aura"] = {
51719,
},
["Dominio su Acherus"] = {
51721,
54055,
},
["Complete Tenris Mirkblood Quest (TRAP)"] = {
51728,
},
["Benedizione di Zim'Torga"] = {
51729,
51749,
},
["Tiro (Hemet Nesingwary)"] = {
51736,
},
["Blasona Lama Runica"] = {
51737,
51762,
51769,
51770,
51771,
},
["Rotea"] = {
51739,
51767,
},
["Effetto della Trappola Incendiaria"] = {
51740,
},
["Suicide (No Log)"] = {
51744,
63417,
},
["Segnala a Hemet di Attaccare"] = {
51748,
},
["Urla dei Morti"] = {
51750,
193364,
214798,
214817,
},
["Zampata Zamposa di Zampy"] = {
51752,
},
["Element-Tamer Dagoda: Frost Channel"] = {
51754,
},
["Cavalca Zampy"] = {
51757,
},
["Riflesso di Fuoco"] = {
51758,
},
["Evocazione: Zampy"] = {
51759,
},
["Pioggia di Oscurità"] = {
51761,
52149,
52152,
52171,
52180,
157772,
157773,
157780,
157785,
178517,
178518,
},
["Riflesso Arcano"] = {
51766,
},
["Scourge Invasion Blood Vat Bunny"] = {
51773,
},
["Brewfest - Relay Race - Intro - Fail Quest"] = {
51778,
},
["Palla di Fuocogelo"] = {
51779,
69869,
69984,
70616,
88079,
146762,
164313,
167677,
199219,
431044,
468655,
1295919,
1295925,
},
["Evocazione: Protettore della Runa Oscura"] = {
51780,
},
["Eccesso d'Ira Squilibrato"] = {
51781,
51782,
},
["Scarica Statica"] = {
51783,
140472,
140474,
140475,
220227,
245745,
270610,
296518,
298675,
298682,
298683,
302384,
303366,
303367,
303370,
342243,
391717,
473983,
474174,
474179,
474189,
1218189,
1219504,
1251783,
},
["Dardo Mistico"] = {
51787,
337344,
},
["Anima Perduta"] = {
51788,
184646,
195268,
213407,
304043,
333801,
362055,
362342,
362472,
365641,
365650,
365652,
367770,
415007,
},
["Creazione Trappola Incendiaria"] = {
51790,
},
["Ping Locazione Volvar"] = {
51791,
},
["Wolvar Location Periodic"] = {
51792,
},
["Gorloc Location Periodic"] = {
51793,
},
["Ping Locazione Gorloc"] = {
51794,
},
["Canalizzazione Ombra (10 s)"] = {
51795,
},
["Brewfest - Relay Race - Intro - Quest Complete"] = {
51798,
},
["Intelletto Runico"] = {
51799,
},
["Vigore di Malygos"] = {
51800,
},
["Crescita Cristallina"] = {
51805,
196776,
196783,
201165,
309442,
309456,
},
["Flusso di Potere"] = {
51806,
385923,
462309,
1262719,
1262720,
},
["Portale di Arthas"] = {
51807,
},
["Furia del Blu"] = {
51808,
},
["Verifica Salute di Brann"] = {
51810,
},
["Complete Tenris Mirkblood Quest (ITEM)"] = {
51812,
},
["The Leaders at Jin'Alai: Summon the Treasure of Chulo the Mad"] = {
51813,
},
["The Leaders at Jin'Alai: Summon the Treasure of Gawanil"] = {
51814,
},
["The Leaders at Jin'Alai: Summon the Treasure of Kutube'sa"] = {
51815,
},
["Tifone"] = {
51817,
55087,
61391,
88074,
88075,
91341,
97636,
97637,
132469,
144205,
162631,
164337,
292155,
292156,
371793,
421636,
421647,
424373,
},
["Scossa Potente"] = {
51819,
61514,
},
["Rimozione Oggetti del Lacchè"] = {
51822,
},
["Arthas Flagello Drakuru"] = {
51825,
},
["Trasformazione di Drakuru"] = {
51834,
},
["Cosmetic - Channel Omni"] = {
51835,
405243,
424449,
},
["Banane Cadono a Terra"] = {
51836,
},
["Arancia Cade a Terra"] = {
51837,
},
["Papaia Cade a Terra"] = {
51839,
},
["Sparizione Lanciatore di Frutta"] = {
51840,
},
["Portapiaga"] = {
51841,
},
["Ping Locazione Gallina"] = {
51843,
},
["Force Cast Fruit Drop Trigger"] = {
51844,
},
["Protezione di Freya"] = {
51845,
62906,
62907,
62947,
},
["Gallina Spaventata"] = {
51846,
},
["Benedizione dell'Ancella della Birra"] = {
51847,
68269,
110167,
286589,
},
["Calderone Disturbato"] = {
51848,
},
["Nottola Vampirica"] = {
51851,
},
["Occhio di Acherus"] = {
51852,
57532,
},
["Ascia dell'Ammazzamostri"] = {
51853,
},
["Castigo Settuplo"] = {
51856,
},
["Fendente Gelido"] = {
51857,
79093,
79810,
152432,
155289,
159240,
},
["Sifone di Acherus"] = {
51858,
51859,
},
["Breaking Through Jin'Alai: Summon Akil'zon"] = {
51861,
},
["Breaking Through Jin'Alai: Summon Zul'aman Gods Master"] = {
51862,
},
["Breaking Through Jin'Alai: Quest Complete Force Cast"] = {
51863,
},
["Personaggio Evocazione: Nass"] = {
51864,
},
["Evocazione: Nass"] = {
51865,
},
["Calcia Nass"] = {
51866,
},
["Parola di Nass"] = {
51867,
},
["Nass Periodic Say"] = {
51868,
},
["Summon Nass Target Bunny"] = {
51869,
},
["Raccolta Capello"] = {
51870,
},
["Nass Kill Credit"] = {
51871,
},
["Capello Raccolto"] = {
51872,
},
["Verme del Sangue"] = {
51873,
79893,
165763,
196361,
197509,
282186,
},
["Detonazione Ventogelida"] = {
51877,
191038,
},
["Fendente di Ghiaccio"] = {
51878,
},
["Corrodi Carne"] = {
51879,
55856,
57076,
72728,
},
["Purificazione dello Spirito"] = {
51886,
66056,
82341,
103550,
234893,
426213,
440012,
},
["Ritorno ad Acherus"] = {
51887,
52694,
241483,
},
["Evocazione: Occhio di Acherus"] = {
51888,
416753,
},
["Quest Accept Summon Nass"] = {
51889,
},
["Volo dell'Occhio di Acherus"] = {
51890,
},
["Prima la Mia Discendenza: Evocazione: Discendente di Har'koa Rilasciato"] = {
51891,
},
["Visuale Occhio di Acherus"] = {
51892,
},
["Baffo di Har'koa"] = {
51895,
},
["Strillo delle Banshee"] = {
51897,
75438,
},
["Chiamata dei Morti"] = {
51900,
195585,
195587,
195588,
195589,
202441,
202442,
267958,
267959,
346084,
357205,
},
["Sferzata del Sogno"] = {
51901,
78921,
249237,
},
["Caos"] = {
51902,
51903,
288020,
},
["Evocazione: Ghoul Difensori"] = {
51904,
54522,
},
["Death Knight Rune Weapon Scaling"] = {
51906,
},
["Spara Pinofine"] = {
51907,
},
["Cosmetic - Shadowstep"] = {
51908,
127511,
137091,
1242215,
},
["Kickin' Nass and Takin' Manes: Quest Complete (Force Cast)"] = {
51909,
},
["Kickin' Nass: Quest Completion"] = {
51910,
},
["Risolutezza Imperitura"] = {
51915,
180718,
185561,
191239,
1257914,
},
["Undying Resolve (MAKE VISIBLE TO SUMMONER ONLY)"] = {
51916,
},
["Cosmetic Steam Blast"] = {
51920,
},
["Sogno Rilassante"] = {
51922,
51928,
},
["Volo dell'Occhio di Acherus (Turbo)"] = {
51923,
},
["Costume da Corsaro"] = {
51926,
403606,
},
["Visuale Morte e Distruzione"] = {
51927,
},
["Bloody Explosion (Green)"] = {
51929,
},
["Trasformazione in Troll del Flagello"] = {
51930,
},
["Lancio Arancia"] = {
51931,
102865,
115678,
121903,
},
["Lancio Banana"] = {
51932,
110216,
110217,
110220,
110221,
263700,
271645,
370998,
370999,
371043,
374095,
393945,
},
["Lancio Papaia"] = {
51933,
},
["Attivatore Lancio Arancia"] = {
51934,
},
["Attivatore Lancio Banana"] = {
51935,
},
["Attivatore Lancio Papaya"] = {
51936,
},
["Lampo Visuale"] = {
51939,
},
["Passi della Distillazione Completati"] = {
51941,
},
["Distillazione Completa"] = {
51943,
},
["Manovra Evasiva"] = {
51946,
173302,
},
["Margarita Kill Credit"] = {
51949,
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
["Dragone del Gelo Cavalcabile"] = {
51960,
},
["Copertura della Gallina Catturata"] = {
51961,
},
["Offri Punch della Giungla"] = {
51962,
},
["Incenso del Tormentatore"] = {
51964,
},
["Travestimento del Flagello"] = {
51966,
52191,
52192,
52842,
},
["Mojo della Divinità Orso Artico"] = {
51967,
},
["An End to the Suffering: Quest Accept/Gossip Option"] = {
51968,
},
["Instabilità del Travestimento del Flagello"] = {
51971,
},
["Forge Credit"] = {
51973,
51974,
},
["Town Hall Credit"] = {
51976,
51977,
},
["Melma Jormungar"] = {
51978,
},
["Rocca Scarlatta"] = {
51979,
},
["Scarlet Hold Credit"] = {
51980,
},
["Chapel Credit"] = {
51981,
51982,
},
["Sguardo Lungimirante"] = {
51985,
},
["Cavalcata Inesorabile"] = {
51986,
391817,
392096,
},
["Fulmini e Saette"] = {
51995,
140177,
1288049,
1288074,
1288087,
1288092,
1288235,
1292518,
1314051,
},
["Manto"] = {
52006,
195517,
195519,
},
["Agente Mutante Etereo"] = {
52009,
},
["Fine Travestimento del Flagello"] = {
52010,
},
["Ringhio Dinamico"] = {
52021,
},
["Forma del Ferro"] = {
52022,
},
["Evocazione: Ciotola"] = {
52023,
},
["Attrazione Ghoul"] = {
52037,
},
["Kill Credit Script Effect"] = {
52038,
68330,
78281,
78512,
},
["Freya Conversation Credit"] = {
52045,
},
["Benedizione di Zim'Rhuk"] = {
52051,
},
["Missile a Ricerca"] = {
52053,
67192,
260811,
260813,
260815,
260829,
260835,
260836,
260837,
260838,
287575,
287576,
312108,
312109,
312126,
1227441,
1227442,
1228335,
},
["Teletrasporto da Sholazar a Un'Goro"] = {
52056,
},
["Teletrasporto da Un'Goro a Sholazar"] = {
52057,
},
["Paura del Fulmine"] = {
52061,
},
["Lancio in Aria"] = {
52063,
171664,
341470,
1243610,
},
["Throw Bomb Periodic Aura"] = {
52065,
},
["Richiamo dell'Etimidiano"] = {
52066,
52081,
52082,
},
["Aura di Rigenerazione"] = {
52067,
57056,
},
["Blightguard Trigger Remove Disguise"] = {
52068,
},
["Rimozione Travestimento da Guardia Ammorbata"] = {
52069,
},
["Evocazione: Nano Avventuroso"] = {
52070,
},
["Rabbia Omicida"] = {
52071,
},
["Nano Consegna Arancia"] = {
52073,
},
["Nano Consegna Banane"] = {
52074,
},
["Immunità del Cavaliere dell'Etimidiano"] = {
52075,
},
["Nano Consegna Papaya"] = {
52076,
},
["Fiamme Infuocate Persistenti"] = {
52077,
},
["Trigger Spawn Dwarf"] = {
52078,
},
["Impatto del Fulmine Furioso"] = {
52079,
},
["Spaccaossa"] = {
52080,
143638,
145568,
192538,
211936,
211941,
269188,
1220869,
},
["Coltello di Ahunae"] = {
52083,
52090,
},
["Script Drakuramas Teletrasporto 01"] = {
52089,
},
["Drakuramas Teletrasporto 01"] = {
52091,
},
["Carica Elettrica Temporanea"] = {
52092,
52097,
},
["Cosmetic Teleport Effect"] = {
52096,
199497,
},
["Evocazione: Tracciatore Cuorferoce"] = {
52100,
},
["Pugni Brucianti"] = {
52101,
76086,
175593,
272668,
272669,
},
["Sonno di Gorloc"] = {
52102,
},
["Stealth Walk Animation"] = {
52103,
},
["Colpo Ardente"] = {
52105,
195789,
204669,
204694,
270368,
},
["Canale Raggio"] = {
52106,
},
["Dominatori di Lungoinverno"] = {
52108,
},
["Piazzamento Tronchi"] = {
52115,
},
["Frammenti Pulsanti"] = {
52117,
52118,
},
["Intensità di Jaloot"] = {
52119,
},
["Camola del Sangue"] = {
52121,
249251,
},
["Raggio Macchina del Sangue"] = {
52122,
},
["Assalto dell'Oscuracieli"] = {
52124,
52125,
52147,
},
["Vermi Spronati"] = {
52126,
249249,
},
["Colpo Gigantesco"] = {
52139,
173942,
173943,
173944,
},
["Catene di Muschiovivo"] = {
52140,
},
["Occhio di Lunacupa"] = {
52141,
132789,
},
["Evocazione: Vittima Muschiovivo"] = {
52142,
},
["Evocazione: Runa Esplosiva"] = {
52144,
249268,
},
["Cosmetic - Love"] = {
52148,
62011,
111786,
129486,
372036,
},
["Rete per Pipistrelli"] = {
52151,
},
["Autocannone Montato"] = {
52153,
},
["Evocazione: Brillanti"] = {
52156,
},
["Mosswalker Quest Credit"] = {
52157,
},
["Ping Muschiovivo"] = {
52159,
},
["Tracce Corrette"] = {
52160,
},
["Gekgek's Say Trigger"] = {
52161,
},
["Gekgek's Say Periodic"] = {
52162,
},
["Tracce Incorrette"] = {
52163,
},
["Scourge Invasion Blood Machine Beam, Vat"] = {
52164,
},
["Cosmetic - Stun Permanent (no anim)"] = {
52165,
},
["Tuono"] = {
52166,
53630,
59507,
74021,
75033,
128999,
244939,
375907,
375908,
375909,
390792,
395250,
395253,
396363,
396402,
396414,
396428,
396429,
397359,
397398,
445822,
1250726,
},
["Blood Machine Bunny Dest Machine OnSpawn"] = {
52168,
},
["Devasta Vittima Muschiovivo"] = {
52170,
},
["Famoso Cappello di Don Carlos"] = {
52172,
},
["Coyote Spirit Despawn"] = {
52173,
},
["Decifra"] = {
52175,
},
["Tomba del Senzacuore"] = {
52182,
},
["Manette della Sottomissione"] = {
52185,
},
["I Sense a Disturbance: Summon Har'koa's Kitten"] = {
52186,
},
["I Sense a Disturbance: Character Force Cast From Gossip"] = {
52187,
},
["I Sense a Disturbance: Abandon Vehicle"] = {
52189,
},
["Evocazione: Veicolo Gargoyle"] = {
52190,
},
["Force Cast Scourge Disguise"] = {
52193,
},
["Force Cast Summon Gargoyle"] = {
52194,
},
["Dominatore della Progenie del Gelo"] = {
52196,
},
["Scroll in Chest"] = {
52198,
},
["Vic's Plane Dummy"] = {
52199,
},
["Evocazione: Macchina Volante di Vic"] = {
52200,
},
["Colpo di Gundam"] = {
52201,
52202,
},
["Gargoyle Flight: Abandon Vehicle"] = {
52203,
},
["Espelli Passeggero 3"] = {
52205,
64631,
94673,
95204,
},
["Sfregio al Volto Improvviso"] = {
52206,
52631,
69504,
71164,
83008,
},
["Divora Umanoide"] = {
52207,
52632,
53110,
53111,
69503,
71163,
83007,
},
["Rainspeaker Treasures: Invisibility"] = {
52213,
},
["Rainspeaker Treasures: See Invisibility"] = {
52214,
},
["Kartak and Sparktouched: Invisibility"] = {
52215,
},
["Kartak and Sparktouched: See Invisibility"] = {
52217,
},
["Macchina Volante di Vic"] = {
52218,
},
["Il Soffio di Har'koa"] = {
52219,
},
["Vuoto della Fonte delle Anime"] = {
52222,
},
["Cosmetic - Infected Wounds"] = {
52225,
},
["Atterraggio Macchina Volante"] = {
52226,
56793,
},
["Calderone della Piaga Diluita"] = {
52227,
},
["Infezione Pestilenziale"] = {
52230,
},
["Cauldron Diluted Effect"] = {
52231,
},
["Evocazione: Guardia Ammorbata Allarmata"] = {
52232,
},
["Teleport Visual (Evil)"] = {
52233,
52235,
},
["Ritardo dell'Evocazione: Zucca"] = {
52236,
},
["Urto Frantumante"] = {
52237,
59529,
142771,
157291,
157307,
157308,
157310,
157311,
211785,
269674,
275552,
319188,
322978,
445559,
1257502,
1264344,
},
["Tempratura"] = {
52238,
52654,
52661,
308452,
308468,
1247244,
1247247,
1247251,
1247514,
1268828,
},
["Script Drakuramas Teletrasporto 02"] = {
52239,
},
["Drakuramas Teletrasporto 02"] = {
52240,
},
["Stato Esilio Scuro"] = {
52241,
},
["Foundation for Revenge: Soul Font Void Channel"] = {
52242,
},
["Radiazione Arancione (Piccola)"] = {
52243,
},
["Malia Geist"] = {
52244,
},
["Raccolta del Cristallo del Morbo"] = {
52245,
},
["Dan's Passenger 2 - Abandon"] = {
52246,
},
["Cristallo Bersaglio"] = {
52247,
},
["Kill Credit - Blighted Geist"] = {
52248,
},
["Maleficio dell'Aria di Quetz'lun"] = {
52249,
},
["Maleficio di Quetz'lun"] = {
52250,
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
["Missili Aria-Aria"] = {
52254,
},
["Motore in fiamme"] = {
52255,
},
["Valida Macchina Volante di Vic"] = {
52256,
},
["Evocazione: Cristallo del Morbo Raccolto"] = {
52258,
},
["Vic's Flying Machine Aggro Dummy"] = {
52259,
},
["Vic's Flying Machine Aggro Periodic"] = {
52260,
},
["Trappola Cristallo del Morbo Raccolto"] = {
52261,
},
["Spalle al Muro e Rabbia!"] = {
52262,
},
["Cavallo Rubato"] = {
52263,
},
["Consegna Cavallo Rubato"] = {
52264,
},
["Furto Equino"] = {
52265,
},
["Chiama Cavaliere Oscuro"] = {
52266,
},
["Sparizione Cavallo"] = {
52267,
},
["Scarica di Fulmini"] = {
52269,
54916,
137233,
138196,
224128,
},
["Impatto Violento"] = {
52271,
83339,
168944,
168951,
168959,
168961,
279696,
279697,
},
["Consuma Gorloc"] = {
52274,
},
["Regno delle Ombre"] = {
52275,
52357,
52359,
52693,
260542,
441868,
1266188,
},
["Evocazione: Kartak"] = {
52276,
},
["Evocazione: Nerodestriero"] = {
52277,
52291,
52382,
},
["Maleficio del Fuoco di Quetz'lun"] = {
52278,
},
["Hell Hath a Fury: High Priestess Tua-Tua on Burn"] = {
52279,
},
["Nerodestriero Selvaggio"] = {
52280,
},
["Fiamma del Veggente"] = {
52281,
},
["Ruggito del Signore della Guerra"] = {
52283,
},
["Maleficio del Gelo di Quetz'lun"] = {
52287,
},
["Evocazione: Cavaliere Oscuro di Acherus"] = {
52289,
},
["Elementi Dominati"] = {
52290,
},
["Sparizione Cavaliere Oscuro di Acherus"] = {
52294,
},
["DK 1"] = {
52298,
52299,
52300,
52301,
52312,
},
["Hell Hath a Fury: High Priest Hawinni on Frozen"] = {
52303,
},
["Carica Furiosa"] = {
52305,
52311,
101025,
138062,
138063,
202224,
202225,
227510,
272646,
364133,
364180,
364183,
364187,
392233,
392235,
392236,
392597,
418637,
418639,
418640,
418642,
419877,
419879,
425029,
425031,
455846,
455848,
455851,
455853,
},
["Saliva Raccolta"] = {
52306,
},
["Saliva di Idra"] = {
52307,
},
["Prendi Campione di Saliva"] = {
52308,
},
["Volontà del Guerriero"] = {
52309,
},
["Inizia Gara con il Nerodestriero"] = {
52313,
52360,
},
["Piazzamento Cariche"] = {
52315,
},
["Colpo del Boscaiolo"] = {
52318,
},
["Requiem del Cavaliere"] = {
52319,
},
["Hell Hath a Fury: Random Circumference Point Ice Chunk"] = {
52320,
},
["Perseveranza degli Dei"] = {
52321,
52323,
},
["Esplosione Cariche"] = {
52322,
},
["Esplosione Carro del Flagello"] = {
52324,
},
["Explode Scourgewagon:Roller"] = {
52325,
},
["Agguato dell'Ombra"] = {
52327,
183742,
183758,
189187,
245738,
245741,
245742,
254143,
254144,
254151,
254585,
254586,
254587,
387673,
387680,
387693,
387698,
1234231,
1234232,
1234235,
},
["Melma Malleabile"] = {
52328,
},
["Explode Scourgewagon:Frame"] = {
52329,
},
["Explode Scourgewagon:Grill"] = {
52330,
},
["Explode Scourgewagon:Wheel"] = {
52332,
},
["Evocazione: Soo-Holu"] = {
52333,
},
["Melma Grezza"] = {
52334,
},
["Sparizione Travestimento del Flagello"] = {
52335,
},
["DK 1 Trigger Missile"] = {
52336,
52337,
},
["Spirito di Har'koa"] = {
52340,
},
["Male Ribollente"] = {
52342,
},
["Krik'Thir Subboss Aggro Trigger"] = {
52343,
},
["Male Antico"] = {
52345,
},
["Abilità del Cavaliere"] = {
52347,
},
["Inizia Gara"] = {
52348,
},
["Sorpasso"] = {
52349,
52350,
},
["Protezione di Quetz'lun"] = {
52351,
},
["Divoracarne"] = {
52352,
52467,
58758,
58762,
70393,
245101,
323696,
330586,
337943,
},
["Script Effect - Creature Capture GUID to Dot Variable"] = {
52353,
},
["Script Effect - Creature Attack GUID from Dot Variable"] = {
52354,
},
["Quest Complete Credit Credit"] = {
52355,
},
["Artigli Rapidi"] = {
52358,
},
["Corsa della Morte Completata"] = {
52361,
},
["Richiamo del Cavaliere"] = {
52362,
},
["Chiama Salanar"] = {
52363,
},
["Teletrasporta i Difensori"] = {
52364,
},
["Split Teleport (Horde) (Boat 1)"] = {
52365,
},
["Rituale di Quetz'lun"] = {
52366,
},
["You Reap What You Sow: Quetz'lun's Ritual 02"] = {
52367,
},
["Detonazione Esplosivi"] = {
52369,
52371,
},
["Periodic Despawn Check"] = {
52370,
},
["Rivendicazione Potere"] = {
52381,
265578,
},
["Cosmetic - Periodic Cower Effect"] = {
52384,
},
["Cosmetic - Periodic Cower"] = {
52385,
},
["You Reap What You Sow: Ritual Bunny Channel"] = {
52388,
},
["Malia Servo di Drakuru"] = {
52390,
},
["Terra Bruciata"] = {
52392,
52393,
78904,
84324,
114460,
114461,
114463,
114464,
114465,
126856,
126858,
126859,
126862,
126865,
129243,
146221,
146223,
146225,
146228,
146402,
146404,
151766,
151767,
151775,
194324,
227481,
227482,
247135,
247136,
283833,
283834,
283836,
294563,
294709,
294904,
295664,
296375,
370468,
372820,
372825,
373139,
373152,
377542,
401167,
401168,
401170,
401237,
401244,
401249,
402401,
402431,
402437,
402444,
403808,
405887,
406988,
406989,
413326,
417610,
417631,
417632,
421788,
426629,
426630,
429265,
430532,
},
["Rabbia Feroce"] = {
52400,
},
["Forza Stordente"] = {
52402,
},
["Evocazione: Golem Fuso"] = {
52405,
},
["WotLK Prologue Light Beam"] = {
52407,
},
["Esplosione della Bomba di Nitronite"] = {
52408,
66676,
},
["Destructive Ward Kill Credit"] = {
52409,
},
["Piazzamento Carica di Nitronite"] = {
52410,
54026,
468724,
468726,
},
["Darmuk Kill Credit Pulse"] = {
52412,
},
["Darmuk Kill Credit to Master"] = {
52413,
},
["Tira Carrello Minerario"] = {
52414,
52465,
52595,
},
["Trasporto Bomba di Nitronite"] = {
52415,
52418,
66271,
},
["Evocazione: Carrello Minerario"] = {
52416,
141550,
141554,
},
["Lascia Carica di Nitronite"] = {
52417,
},
["Deviazione"] = {
52419,
52420,
52879,
59181,
92614,
92615,
114274,
128346,
184778,
256711,
363567,
},
["Wyrmrest Defender: On Low Health Boss Emote to Controller - Random"] = {
52421,
},
["Script Battito del Cuore Tolleranza Zero"] = {
52422,
},
["Trauma Cranico"] = {
52425,
149179,
},
["Servant of Drakuru Heartbeat Periodic"] = {
52426,
},
["WotLK Prologue Light Beam, minor"] = {
52427,
},
["Force Unit to cast Light Beam, minor"] = {
52428,
},
["Mente Distorta"] = {
52430,
187076,
307785,
},
["Corpo Distorto"] = {
52431,
},
["Assalto dell'Immolazione"] = {
52433,
59530,
},
["Colpo di Cannone Scarlatto"] = {
52435,
},
["Assalto del Cannone Scarlatto"] = {
52436,
},
["Evocazione: Brulicatore Strisciante"] = {
52438,
52439,
},
["Sciame"] = {
52440,
56158,
56159,
56281,
157920,
157921,
157936,
214450,
214456,
225202,
310414,
446272,
1266549,
1266553,
},
["Raffreddamento"] = {
52441,
52443,
101357,
101512,
155211,
163183,
183018,
219090,
260498,
265357,
279531,
279532,
374399,
398845,
453118,
},
["Comandante del Cannone Scarlatto"] = {
52447,
},
["Evocazione: Skittering Infector Periodic"] = {
52448,
},
["Evocazione: Infettatore Brulicante"] = {
52449,
52450,
},
["Evocazione: Ghoul"] = {
52451,
52478,
57913,
70612,
70617,
101198,
101200,
102603,
102604,
102607,
150736,
150739,
150740,
245067,
245168,
306097,
},
["Breaking Through Jin'alai: Summon Jan'Alai"] = {
52452,
},
["Breaking Through Jin'Alai: Summon Halazzi"] = {
52453,
},
["Breaking Through Jin'Alai: Summon Nalorakk"] = {
52454,
},
["Soppressione della Rigenerazione Salute Veicolo PvP"] = {
52455,
},
["Soldati di Drak'aguul"] = {
52457,
},
["Ordini di Drak'aguul"] = {
52458,
},
["Fine del Turno"] = {
52459,
},
["Rabbia Inarrestabile"] = {
52461,
53172,
54356,
},
["Nascondiglio Carrello Minerario"] = {
52462,
52463,
},
["Evocazione: Minatore Scarlatto"] = {
52464,
},
["Maledizione dei Drakkari"] = {
52466,
},
["Dono del Falciatore"] = {
52479,
52481,
52482,
},
["Ghoul Esplosivo"] = {
52480,
58825,
},
["Har'koa at Zim'Torga: Invisibility & Mod Scale"] = {
52483,
},
["Zim'Torga: See Har'koa at Zim'Torga Invisibility"] = {
52484,
},
["Altar of Har'koa: See Har'koa at the Altar of Har'koa Invisibility"] = {
52485,
},
["You Reap What You Sow: Quest Complete Force Cast"] = {
52486,
},
["Malia Abominio Rigonfio"] = {
52488,
},
["You Reap What You Sow: Respawn Chain Bunnies"] = {
52489,
},
["Trasformazione Ghoul Minatore Scarlatto"] = {
52490,
},
["Illuminazione Elementale"] = {
52495,
},
["Flatulenza"] = {
52497,
59564,
},
["Scarlet Ghoul Counter"] = {
52500,
},
["Aura del Lunagufo Potenziata"] = {
52503,
},
["Trasformazione Fantasma Minatore Scarlatto"] = {
52505,
},
["Presenza di Zamparabbia"] = {
52507,
},
["Pieno Zeppo"] = {
52508,
52510,
52811,
59576,
59579,
59580,
},
["Dono di Tharon'ja"] = {
52509,
},
["Oracle Faction Tracking Quest"] = {
52511,
},
["Ragnatela Avvolgente - Uccidi Ragnatele"] = {
52512,
},
["Gothik Ghoul Ping"] = {
52513,
52514,
},
["Wolvar Faction Tracking Quest"] = {
52515,
},
["Burst at the Seams:Bone"] = {
52516,
},
["Scarlet Ghoul Credit"] = {
52517,
},
["Summon Artruis Quest Complete"] = {
52518,
},
["Esplosione Ghoul"] = {
52519,
52672,
53278,
53632,
58137,
67751,
67754,
70787,
},
["Explode Abomination:Meat"] = {
52520,
},
["Fulminaghoul"] = {
52521,
},
["Emotossina"] = {
52522,
52871,
58781,
58782,
354124,
1291471,
},
["Explode Abomination:Bloody Meat"] = {
52523,
},
["Ragnatele Accecanti"] = {
52524,
59365,
85826,
},
["Bile Miserabile"] = {
52527,
58810,
245119,
},
["Split Teleport (Horde) (Boat 2)"] = {
52528,
},
["Evocazione: Murena Viscida"] = {
52533,
},
["Attivazione Mira"] = {
52536,
74926,
},
["Forza Oggetto Goregek"] = {
52542,
},
["Forza Oggetto Dajik"] = {
52544,
},
["Forza Oggetto Zepik"] = {
52545,
},
["Controllo delle Uccisioni degli Iniziati"] = {
52546,
},
["Forza Oggetto Lafoo"] = {
52547,
},
["Forza Oggetto Jaloot"] = {
52548,
},
["Forza Oggetto Moodle"] = {
52549,
},
["Sonno del Volvar"] = {
52550,
},
["Albero della Vita Potenziato"] = {
52553,
},
["Dispel Scarlet Ghoul Credit Counter"] = {
52555,
},
["Evocazione: Drostan"] = {
52556,
},
["Forza il Maestro a Lanciare l'Evocazione"] = {
52559,
},
["Evocazione: Sangue del Dio Antico"] = {
52560,
},
["Copertura di Petrolio"] = {
52561,
},
["Arthas Acchiappazombi"] = {
52562,
},
["Corruzione del Dio Antico"] = {
52564,
82361,
82363,
},
["Esplosione Troll"] = {
52565,
252291,
},
["Gambali Corazzati di Cobalto"] = {
52567,
},
["Cintura di Cobalto"] = {
52568,
},
["Stivali di Cobalto"] = {
52569,
},
["Corazza di Cobalto"] = {
52570,
},
["Elmo di Cobalto"] = {
52571,
},
["Spallacci di Cobalto"] = {
52572,
},
["Generazione di Drostan"] = {
52573,
},
["Fuel for the Fire:Troll Explosion"] = {
52575,
},
["Impulso Elettromagnetico"] = {
52576,
1213380,
},
["Explode Troll:Meat"] = {
52578,
},
["Explode Troll:Bloody Meat"] = {
52580,
},
["Visuale Carne"] = {
52582,
},
["Influenza del Dio Antico"] = {
52583,
52584,
},
["Cue Drostan Response Set 1"] = {
52585,
},
["Assign Kill Credit to Master"] = {
52587,
64095,
},
["Fuga sul Grifone del Flagello"] = {
52588,
52589,
},
["Forcecast See Chicken Invis"] = {
52591,
},
["Maledizione della Fatica"] = {
52592,
59368,
76094,
},
["Morte Apparente dell'Abominio Rigonfio"] = {
52593,
},
["Forcecast See Treasure Invis"] = {
52594,
},
["Medaglione di Mam'toth"] = {
52596,
},
["Capitolo II"] = {
52597,
},
["Ebon Hold: Chapter II, Skybox"] = {
52598,
},
["Fuori dai Confini"] = {
52599,
94754,
109432,
118397,
118399,
128795,
128796,
142149,
152374,
152375,
156738,
156739,
166613,
166614,
218436,
225470,
228160,
232719,
266308,
266312,
266314,
267186,
267187,
273157,
274142,
274144,
276744,
281599,
281610,
287713,
287714,
287901,
296303,
297458,
327419,
327420,
330262,
332967,
335858,
339747,
372535,
377810,
377868,
382607,
382609,
382612,
382613,
431390,
442297,
460058,
1226971,
1226974,
1235107,
1235109,
1240191,
1240196,
1248155,
1254406,
1254407,
1277739,
1278913,
},
["Mammut Rabbioso"] = {
52600,
},
["Enraged Mammoth: Trample Aura for On Death Kill Credit"] = {
52607,
},
["Lancio Lanterna"] = {
52608,
81764,
341689,
},
["Ruggito Selvaggio"] = {
52610,
62071,
1303951,
},
["Guerriero Tiki Incantato: Guerriero Tiki Incantato Visuale 01"] = {
52614,
},
["Gelino"] = {
52615,
},
["Evocazione: Capo Tribù Drakkari"] = {
52616,
},
["Guerriero Tiki Incantato: Guerriero Tiki Incantato Visuale 02"] = {
52617,
},
["Guerriero Tiki Incantato: Guerriero Tiki Incantato Visuale 03"] = {
52618,
},
["Guerriero Tiki Incantato: Guerriero Tiki Incantato Visuale Luce"] = {
52619,
},
["Drakkari Chieftain Kill Credit"] = {
52620,
},
["Stampo della Runa"] = {
52622,
},
["Potenza della Runa"] = {
52623,
},
["Fuocospinta"] = {
52624,
59183,
279655,
},
["Spada nel Petto"] = {
52625,
},
["Freccia in Faccia"] = {
52627,
},
["Rune di Battaglia"] = {
52630,
},
["Assalto del Vuoto"] = {
52633,
60590,
102598,
186292,
190224,
236992,
430157,
472271,
1226803,
1231882,
1240853,
1240854,
1269926,
},
["Scudo del Vuoto"] = {
52634,
58813,
102599,
115236,
115240,
132711,
146789,
146790,
157425,
177268,
202455,
286310,
302322,
314035,
316785,
443254,
457969,
1213562,
1215567,
1220595,
1252511,
1253593,
1253828,
1265994,
1293007,
},
["Accelerazione"] = {
52635,
55742,
58820,
65163,
82560,
96980,
97142,
138703,
143411,
198923,
198924,
206825,
209006,
209617,
209618,
214120,
214128,
215996,
216715,
216831,
216908,
220186,
220188,
221296,
225125,
225719,
226067,
227380,
231421,
260943,
278253,
281258,
294701,
296086,
314489,
372702,
372703,
1246836,
1285691,
},
["Sfasamento Temporale"] = {
52636,
61084,
102602,
207300,
225138,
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
["Individua Invisibilità di Acherus"] = {
52637,
},
["Cowardly Peasant Trigger"] = {
52638,
},
["Forza della Forgia"] = {
52640,
},
["Cappa a Molla"] = {
52641,
},
["Armi Spuntate"] = {
52642,
52643,
59143,
59144,
},
["Hexed Caches: Hex Master"] = {
52644,
},
["Aura Area Breccia Gelata"] = {
52646,
},
["Maledizione d'Agonia"] = {
52647,
},
["Guaritore dal Maleficio Tiki"] = {
52655,
},
["Cosmetic - Stun Permanent (Freeze Anim)"] = {
52656,
},
["Vortice Temporale"] = {
52657,
58816,
102600,
245089,
374811,
374822,
374836,
374837,
424144,
},
["Sovraccarico Statico"] = {
52658,
52659,
53337,
76650,
92067,
92068,
135596,
136036,
191602,
},
["Ondata Arcana"] = {
52660,
58817,
102601,
245090,
1239716,
},
["Visuale Scintilla di Ionar"] = {
52662,
},
["Random Lightning Visual"] = {
52663,
56914,
},
["Random Lightning Visual Effect"] = {
52664,
56328,
56915,
64784,
449847,
},
["Espulsione di Malattia"] = {
52666,
58824,
},
["Attivatore Visuale Scintilla di Ionar"] = {
52667,
59833,
},
["Spada di Yara"] = {
52668,
},
["Cerimonia del Derviscio Tiki"] = {
52669,
},
["Derviscio Tiki Incantato: Derviscio Tiki Incantato Visuale Luce"] = {
52670,
},
["Vampata Arcuata"] = {
52671,
59834,
},
["Tiki di Drek'maz"] = {
52673,
},
["Incanto Magico di Tiri"] = {
52674,
},
["Script Drakuramas Teletrasporto 03"] = {
52676,
},
["Drakuramas Teletrasporto 03"] = {
52677,
},
["Aura Scettro del Teletrasporto"] = {
52678,
},
["Radiazione Rossa"] = {
52679,
54189,
76013,
},
["Raggio del Morbo di Voltarus RH"] = {
52681,
},
["Honor Challenge: Summon Challenge Flag Object"] = {
52682,
},
["Ghoul Scarlatto"] = {
52683,
},
["Grifone del Flagello"] = {
52685,
},
["Raggio del Morbo di Voltarus LH"] = {
52686,
},
["Bombard the Ballistae: Knockback"] = {
52687,
},
["Raggio del Morbo di Voltarus 02"] = {
52688,
},
["Salto del Ghoul"] = {
52689,
52690,
},
["Cavaliere Ucciso"] = {
52692,
},
["Bambola Vudù"] = {
52695,
122151,
285402,
289948,
},
["Catene della Costrizione"] = {
52696,
58823,
79589,
139647,
},
["Mistura speciale di Noth"] = {
52697,
},
["Runa di Tordon"] = {
52698,
},
["Runa Fusa"] = {
52699,
},
["Caricato Elettricamente"] = {
52700,
52701,
52710,
64889,
64975,
140268,
198733,
198734,
202886,
202887,
},
["Totem Avvistatore Carico"] = {
52703,
},
["Folgore dell'Avvistatore"] = {
52705,
},
["Creazione Calderone della Piaga"] = {
52706,
},
["Individua Invisibilità di Noth"] = {
52707,
},
["Ruba Carne"] = {
52708,
52709,
52711,
52712,
},
["Intreccio delle Rune"] = {
52713,
},
["Runa della Rivitalizzazione"] = {
52714,
},
["Terrorizzato"] = {
52716,
133494,
134544,
134863,
135079,
156645,
187463,
209349,
240278,
265350,
274190,
290022,
343024,
346308,
432663,
466943,
466945,
},
["Suggerimento Risposta di Drostan Set 2"] = {
52725,
},
["Suggerimento Risposta di Drostan Set 3"] = {
52726,
},
["Suggerimento Risposta di Drostan Set 4"] = {
52727,
},
["Suggerimento Risposta di Drostan Set 5"] = {
52728,
},
["Suggerimento Risposta di Drostan Set 6"] = {
52729,
},
["Suggerimento Risposta di Drostan Set 7"] = {
52730,
},
["Suggerimento Risposta di Drostan Set 8"] = {
52731,
},
["Cowardly Citizen Trigger"] = {
52732,
},
["Bracciali delle Anime Incatenate"] = {
52733,
},
["Equilibrio di Dajik"] = {
52734,
52735,
},
["Vello da Incantatore"] = {
52739,
},
["Scaglia Arma"] = {
52740,
59259,
158659,
158660,
158662,
},
["Pozione del Guaritore Oscuro"] = {
52741,
},
["Colpo alla Testa"] = {
52743,
152530,
242277,
471363,
1277558,
},
["Evocazione: Scintilla"] = {
52746,
},
["Appetito Vorace"] = {
52748,
52749,
326054,
},
["Tiro d'Impatto"] = {
52754,
59148,
346832,
},
["Tiro Multiplo d'Impatto"] = {
52755,
59147,
},
["Evocazione: Sedia da Pesca di Drostan"] = {
52757,
},
["Freccia Perforante"] = {
52758,
113479,
113559,
113564,
206061,
},
["Rete Spinosa"] = {
52761,
146774,
259220,
303396,
414463,
414464,
414465,
415037,
1250189,
1250191,
},
["Saldatura ad Arco"] = {
52762,
52763,
59085,
59086,
59097,
217725,
413818,
},
["Freccia Dentellata"] = {
52764,
},
["Distorsione Temporale"] = {
52766,
80353,
96794,
121546,
145534,
158372,
158382,
158432,
162128,
173106,
189359,
227665,
244645,
250240,
252456,
267575,
287925,
327351,
327355,
342242,
350249,
386539,
386540,
390627,
395980,
397571,
428941,
456662,
459065,
459070,
459074,
},
["Sindaco Quimby"] = {
52768,
},
["Assalto Straziante"] = {
52771,
58830,
69651,
75571,
140049,
239811,
330457,
},
["Maledizione dello Sforzo"] = {
52772,
},
["Rinnovamento Metallico"] = {
52774,
59160,
},
["Evocazione: Scorta"] = {
52775,
243696,
1289982,
},
["Sparizione Scintilla"] = {
52776,
},
["Assalto Persuasivo"] = {
52781,
},
["Teletrasporto: Roccaforte d'Ebano"] = {
52782,
},
["Teletrasporto: Terre Infette Orientali"] = {
52784,
},
["Interrogation Quest Credit"] = {
52794,
},
["Evocazione: Baccello di Semi"] = {
52796,
},
["Interrogatorio"] = {
52805,
52806,
211955,
217807,
220447,
224026,
231637,
247396,
295773,
295775,
295776,
295816,
295826,
295827,
345598,
345989,
346028,
347949,
348350,
353414,
440301,
1216647,
1216737,
1244409,
1244418,
1282106,
},
["Furia Lavica"] = {
52812,
60430,
77777,
96917,
103905,
141532,
141534,
388721,
388724,
457803,
458910,
},
["Venti Polari"] = {
52814,
162319,
162320,
386741,
386743,
},
["Chiave del Signore della Guerra Zol'Maz"] = {
52815,
},
["Rampage: Akali Chain Anchor On Disturb"] = {
52816,
},
["Glifo"] = {
52817,
},
["Goccia del Morbo"] = {
52822,
},
["Crescita Fiori di Dalaran"] = {
52828,
},
["Dalaran Flower Grow - Summon Flowers"] = {
52832,
},
["Rampage: Akali's Chains - Left Front Paw"] = {
52833,
},
["Rampage: Akali's Chains - Right Front Paw"] = {
52834,
},
["Rampage: Akali's Chains - Right Rear Paw"] = {
52837,
},
["Rampage: Akali's Chains - Left Rear Paw"] = {
52838,
},
["Aura Evocazione: Scorta"] = {
52839,
},
["Rampage: Akali's Aura Counter"] = {
52841,
},
["Inchiostro di Lunafulgida"] = {
52843,
},
["Rampage: Rear Paw Invisible Stun Channel"] = {
52844,
},
["Brewfest Mount Transformation (Faction Swap)"] = {
52845,
},
["Teletrasporto per Coren"] = {
52850,
},
["Escort Dummy 00"] = {
52851,
},
["Vittoria"] = {
52852,
96908,
97121,
106564,
109234,
109382,
144477,
148512,
170975,
178821,
216434,
246910,
247202,
298477,
298566,
298596,
298597,
298656,
298658,
298660,
298662,
298664,
298666,
300497,
300861,
300928,
302285,
304097,
311273,
333428,
333429,
333430,
333433,
350254,
404560,
419571,
419582,
419589,
420417,
420431,
420443,
420470,
420471,
420473,
422702,
422703,
422704,
423796,
429790,
429792,
429793,
429794,
429804,
429805,
429806,
429807,
429808,
429809,
429845,
429846,
429847,
429980,
430413,
430414,
431672,
431711,
1221275,
1238518,
1245928,
1266474,
1266475,
1283254,
},
["Wolvar Bowing"] = {
52853,
52854,
},
["Cosmetic - Low Poly Fire (with Sound)"] = {
52855,
71597,
},
["Rampage: Drain Power Effect"] = {
52860,
},
["Divoramento della Tempesta"] = {
52862,
},
["Teletrasporto Tradimento di Drakuru"] = {
52863,
},
["Divoramento dell'Acqua"] = {
52864,
},
["Impulso di Combattimento"] = {
52865,
},
["Tagliavento"] = {
52870,
317258,
},
["Forza Oggetto Segatronchi di Xink"] = {
52872,
},
["Ferita Aperta"] = {
52873,
1266488,
},
["Oracle Flip"] = {
52876,
52877,
},
["Contrattacco"] = {
52881,
52883,
106522,
213386,
213389,
401296,
},
["Trappola a Spuntoni"] = {
52886,
52887,
189222,
189223,
324305,
324343,
331321,
331341,
331349,
331353,
400340,
},
["Colpo Avvelenato"] = {
52889,
},
["Canzone d'Aria e d'Acqua"] = {
52892,
},
["Smorzamento Magico"] = {
52896,
52898,
59176,
59177,
},
["Trasformazione di Koltira"] = {
52899,
},
["Dardo del Tuono"] = {
52905,
52906,
52907,
59167,
151153,
151154,
151160,
390449,
415901,
416557,
416729,
417210,
444407,
444418,
444420,
452335,
},
["Scava Insetto Scontento"] = {
52917,
},
["Barriera Antimagia"] = {
52918,
205725,
205727,
},
["Nube Velenosa"] = {
52919,
361343,
361368,
438825,
438826,
438827,
438832,
},
["Schiaccia Insetti Velenosi"] = {
52920,
},
["Fulmine Continuo"] = {
52921,
52924,
63749,
105404,
107220,
107222,
107264,
107265,
111205,
111259,
115025,
115026,
115032,
115033,
185973,
195109,
218532,
227269,
227270,
229430,
235762,
251524,
251525,
255586,
255773,
255810,
261792,
263607,
278465,
459358,
1297778,
1297790,
1305810,
},
["Contrizione dell'Inquisitore"] = {
52922,
52923,
},
["Punizione di Valroth"] = {
52926,
},
["Scava Copertura dell'Insetto Scontento"] = {
52928,
},
["Evocazione: Resti di Valroth"] = {
52929,
},
["Rampage: Quest Complete Force Cast"] = {
52932,
},
["Rampage: Summon Zul'aman Gods Master"] = {
52933,
},
["Rampage: Summon Akil'zon"] = {
52934,
},
["Rampage: Summon Halazzi"] = {
52935,
},
["Rampage: Summon Jan'alai"] = {
52936,
},
["Rampage: Summon Nalorakk"] = {
52937,
},
["Melma Pungente"] = {
52938,
},
["Vomito della Melma Pungente"] = {
52939,
},
["È l'ora della nanna!"] = {
52940,
},
["Canzone di Purificazione"] = {
52941,
},
["Onda d'Urto Pulsante"] = {
52942,
52961,
59836,
59837,
},
["Turbinio di Fulmini"] = {
52943,
54429,
61915,
61916,
63482,
63483,
126522,
309666,
},
["See Chapel Invisibility"] = {
52950,
},
["Invisibilità della Cappella"] = {
52951,
},
["Cosmetic - Fire Force Shield Dark State"] = {
52952,
},
["Convocazione del Profeta di Akali"] = {
52956,
},
["Esplosione Fulminante"] = {
52960,
56495,
56502,
57322,
59835,
64216,
65279,
77601,
84544,
136489,
136490,
140574,
140628,
160860,
160863,
220106,
235766,
235874,
270957,
278458,
358131,
},
["Raccolta Acqua del Bacino del Sole"] = {
52963,
},
["Frenesia Scintillante"] = {
52964,
52965,
52966,
56322,
56323,
56324,
},
["Creazione Cuorsangue del Bacino del Sole"] = {
52967,
},
["Rabbia del Cuorsangue"] = {
52968,
},
["Ruggito Feroce"] = {
52974,
89599,
89600,
259913,
285994,
285996,
285998,
290574,
290575,
456146,
},
["Assorbimento Frigido"] = {
52979,
52980,
},
["Insanguina Lama di Rejek"] = {
52981,
52992,
},
["Immunità di Akali"] = {
52982,
},
["Stordimento di Akali"] = {
52989,
},
["Bandiera del Duello"] = {
52991,
88371,
192125,
275889,
303758,
1269623,
1277757,
},
["Rituale dell'Annientamento di Akali"] = {
52993,
},
["Vittoria nel Duello"] = {
52994,
88372,
},
["Duello!"] = {
52996,
88369,
447171,
},
["Costrizione di Har'koa"] = {
53004,
},
["Glifo - Spine"] = {
53008,
},
["Convocation at Zol'Heb: Removef Akali's Stun"] = {
53010,
},
["Glifo - Vigore Selvaggio"] = {
53013,
},
["Evocazione: Campione di Anub'ar"] = {
53014,
53064,
53090,
53826,
},
["Evocazione: Negromante di Anub'ar"] = {
53015,
53066,
53092,
53827,
},
["Evocazione: Ragno delle Cripte di Anub'ar"] = {
53016,
53065,
53091,
53828,
},
["Indisposta"] = {
53017,
},
["Stretta della Terra"] = {
53019,
56425,
},
["Corno della Fertilità"] = {
53020,
},
["Sfida di Har'koa"] = {
53029,
},
["Paracadute del Crociato"] = {
53031,
},
["Raffica di Artigli"] = {
53032,
53033,
76490,
76491,
80365,
80367,
92796,
97776,
97777,
147557,
147558,
147559,
147560,
219858,
219859,
317846,
317847,
454367,
454370,
1320835,
1320837,
},
["Imposta Salute Casuale"] = {
53034,
},
["Evocazione: Campione di Anub'ar Periodico"] = {
53035,
},
["Evocazione: Negromante di Anub'ar Periodico"] = {
53036,
},
["Evocazione: Ragno delle Cripte di Anub'ar Periodico"] = {
53037,
},
["Didgeridoo della Contemplazione"] = {
53038,
},
["Apertura Paracadute"] = {
53039,
75741,
},
["Mescologia"] = {
53042,
},
["Grido Tempestoso"] = {
53047,
},
["Raffica Caricata"] = {
53049,
53051,
54025,
61581,
61583,
61584,
368166,
368167,
368168,
368169,
377765,
433861,
},
["Sbrogliabudella"] = {
53056,
53285,
},
["Essenza Cristallina"] = {
53058,
},
["Piazzamento Albero"] = {
53063,
},
["Creazione Vero Potere della Tempesta"] = {
53067,
},
["Concentrazione Runica"] = {
53069,
59153,
61579,
61596,
139497,
},
["Ordine dei Worgen"] = {
53070,
},
["Sangue dei Worgen"] = {
53073,
53087,
53088,
53089,
},
["Bombapunta"] = {
53074,
53075,
132712,
132715,
285275,
285276,
285285,
},
["Trappola Instabile"] = {
53076,
53079,
248411,
248412,
248413,
254595,
254596,
254597,
286911,
334558,
334559,
334561,
334563,
},
["Trappola Intrappolante"] = {
53077,
53078,
383974,
383979,
383986,
384148,
385356,
385359,
391226,
396124,
},
["Travestimento della Crociata Scarlatta"] = {
53081,
53083,
},
["Mini Tyrael"] = {
53082,
},
["Respinta della Trappola Volante"] = {
53084,
},
["Creazione Elsa di Tyrael"] = {
53085,
},
["Tiro di Verargento"] = {
53093,
53193,
},
["Morso Infetto di Worgen"] = {
53094,
53174,
},
["Chiamata dei Worgen"] = {
53095,
},
["Giudizio di Quetz'lun"] = {
53096,
},
["Portale: Acherus"] = {
53097,
},
["Portal Effect: Acherus"] = {
53098,
53099,
},
["Escort Dummy 01"] = {
53100,
},
["Malia del Troll Sanguepiaga"] = {
53103,
},
["Riflettore del Flagello"] = {
53104,
},
["Acherus Portal Dummy"] = {
53105,
},
["Champion Reaction Trigger"] = {
53106,
},
["Capitolo III"] = {
53107,
},
["Dusk Dummy"] = {
53108,
},
["Dusk Enter Dummy"] = {
53109,
},
["Volo del Dominatore della Progenie del Gelo"] = {
53112,
},
["Dardo Mortale Congelato"] = {
53114,
53115,
55414,
},
["Presa Volante"] = {
53116,
},
["Assalto della Balista"] = {
53117,
53118,
},
["Cosmetic Flame Dart"] = {
53119,
},
["Teletrasporto: Dalaran - Nordania"] = {
53140,
},
["Effetto del Portale: Dalaran"] = {
53141,
},
["Portale: Dalaran - Nordania"] = {
53142,
121847,
},
["Cosmetic - Arcane Force Shield Dark State (x2.00)"] = {
53143,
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
["Raccolta Interiora di Abominio"] = {
53150,
},
["Raccolta Bava di Ghoul"] = {
53153,
},
["Raccolta Cristallo del Morbo"] = {
53158,
},
["Visuale di Arma Runica Danzante"] = {
53160,
},
["Evocazione: Testa del Guardiatempesta"] = {
53162,
},
["Lacchè Dessawn"] = {
53163,
},
["Elmetto del Guardiatempesta"] = {
53166,
},
["Cavalca Rejek"] = {
53170,
},
["Evocazione: Testa Guardiatempesta"] = {
53171,
},
["Richiamo della Progenie del Gelo"] = {
53173,
},
["Porte d'Ingresso di Ragnatela"] = {
53177,
},
["Porta Laterale di Ragnatela"] = {
53185,
},
["Aggro Sasha"] = {
53206,
},
["Tiro della Chimera"] = {
53209,
53353,
80012,
171454,
171457,
204304,
342049,
344120,
344121,
},
["Apocalisse"] = {
53210,
53745,
99232,
183329,
183330,
202618,
202690,
214839,
220143,
256479,
275699,
316961,
343755,
343758,
374386,
374391,
374400,
375054,
1252004,
},
["Post Apocalisse"] = {
53211,
53212,
},
["Vertex Color Pink"] = {
53213,
},
["Assassinare"] = {
53214,
60045,
60046,
60047,
64063,
},
["Presa Congelata"] = {
53218,
53219,
},
["Tempesta Violenta"] = {
53229,
53250,
},
["Tiri Penetranti"] = {
53234,
459783,
},
["Energia Instabile"] = {
53235,
62217,
62451,
62454,
62865,
62922,
116994,
116997,
215902,
215908,
215913,
215917,
227529,
227532,
230236,
230241,
230242,
242894,
247644,
247645,
247646,
295579,
295587,
295613,
350455,
365229,
365255,
420275,
423572,
435813,
438583,
438751,
451303,
464980,
1243905,
1255489,
1262535,
1262536,
},
["Spargitore di Piaga: Grande Esplosione"] = {
53236,
},
["Mira Precisa"] = {
53238,
63468,
260228,
393952,
},
["Rimuovi Dono di Tharon'ja"] = {
53242,
},
["Generatore di Energia Instabile"] = {
53247,
},
["Invigorimento"] = {
53253,
53397,
53398,
71881,
71882,
71883,
71884,
71885,
71886,
71887,
71888,
},
["Check Reset"] = {
53255,
},
["Granata di Saronite"] = {
53261,
54466,
},
["Bestie Esotiche"] = {
53270,
},
["Richiamo del Padrone"] = {
53271,
54216,
62305,
272682,
308060,
357148,
384633,
384638,
387788,
387802,
387803,
1224810,
1241871,
},
["Esplosivo Esca"] = {
53273,
},
["Cristallo della Presa Congelata"] = {
53279,
},
["Attivatore Esplosivo Instabile"] = {
53281,
},
["Cristallo del Violento Temporale"] = {
53286,
},
["Cristallo dell'Energia Instabile"] = {
53287,
},
["Volo - da Onequah alla Breccia della Luce"] = {
53288,
53289,
},
["Morsi Velenosi"] = {
53295,
53296,
},
["Volo - dalle Marche Occidentali alla Breccia della Luce"] = {
53310,
53311,
},
["Apparenza Teschio Famiglio"] = {
53315,
},
["Teschio Fantasma"] = {
53316,
},
["Ragnatele Devastanti"] = {
53322,
59347,
},
["SelfSheep"] = {
53325,
},
["Lancio Esca per Lupi"] = {
53326,
},
["Land Flying Machine Credit"] = {
53328,
56794,
},
["Punisci Non Morto"] = {
53329,
},
["Anima Ossa"] = {
53334,
53336,
78122,
78123,
90768,
90769,
466100,
},
["Stormwind Harbor Flight - Peaceful"] = {
53335,
},
["Shoot Primer"] = {
53340,
},
["Runa della Lama di Ghiaccio"] = {
53343,
332944,
},
["Runa del Crociato Caduto"] = {
53344,
},
["Assalto delle Frecce"] = {
53345,
53348,
53349,
},
["Indicatore di Uccisioni Cuorferoce"] = {
53346,
},
["Frenzyheart Kill Credit"] = {
53347,
},
["Nebbia Raffreddante"] = {
53350,
},
["Tiro Mortale"] = {
53351,
79525,
79526,
173642,
317004,
319274,
320976,
435162,
435163,
1232550,
},
["Forza dei Cuorferoce"] = {
53355,
53357,
},
["Etymidian Exit Dummy"] = {
53364,
},
["Forza Empia"] = {
53365,
},
["Potere dei Grandi"] = {
53371,
53372,
},
["Birra Forte dei Birratuono"] = {
53373,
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
66006,
79970,
107107,
111338,
135404,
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
1272311,
1272317,
1272332,
1272333,
1272334,
},
["GPS (Gestore di Posizionamento drachesco Supremo)"] = {
53389,
},
["Mescola la Forza Segreta dei Cuorferoce"] = {
53392,
},
["Forza Oggetto Birra Forte dei Birratuono"] = {
53396,
},
["Nuvola Acida"] = {
53400,
59419,
86071,
244742,
321225,
321227,
462283,
},
["Volo - da Zim'Torga alla Breccia della Luce"] = {
53402,
53404,
},
["Capitolo IV (Epilogo)"] = {
53405,
},
["Presa Telata"] = {
53406,
56640,
57731,
59106,
59420,
59421,
202462,
263996,
374713,
374716,
374733,
384991,
416746,
436353,
},
["Anchor Here New"] = {
53415,
},
["Energizzazione Cristallo Lucidato"] = {
53416,
},
["Teletrasporto: Sale della Pietra"] = {
53422,
53423,
288106,
},
["Lancio Pelle d'Orso"] = {
53425,
},
["Forgiarune"] = {
53428,
53431,
53441,
},
["Trappola per Orsi"] = {
53432,
61385,
191031,
191033,
199333,
199337,
199340,
199341,
199343,
203493,
203494,
216143,
220075,
282843,
282845,
},
["Teleport to CoT Stratholme Phase 4"] = {
53435,
53436,
},
["Spaccaschiena"] = {
53437,
82036,
82040,
199541,
},
["Orrore Infuso"] = {
53438,
},
["Chitascia d'Arcanite"] = {
53440,
57361,
},
["WotLK Prologue Frozen Shade Visual"] = {
53444,
},
["WotLK Prologue Frozen Shade, Summon"] = {
53447,
},
["WotLK Prologue Frozen Shade, Face Player"] = {
53449,
},
["WotLK Prologue Frozen Shade Summon Aura"] = {
53459,
},
["WotLK Prologue Frozen Shade Speech"] = {
53460,
},
["Inchiostro di Mezzanotte"] = {
53462,
},
["Ritorno della Carne"] = {
53463,
},
["Split Teleport (Alliance) (Boat 1)"] = {
53464,
},
["Split Teleport (Alliance) (Boat 2)"] = {
53465,
},
["Mescola Calderone"] = {
53466,
54510,
},
["Sciame Ronzante"] = {
53467,
53468,
59430,
59431,
66118,
66125,
66240,
259885,
259886,
276669,
276671,
450632,
450634,
450636,
450637,
},
["Imposta Fazione Oracoli Amichevole"] = {
53475,
},
["Ruggito di Sacrificio"] = {
53480,
67481,
278454,
},
["Sangue del Rinoceronte"] = {
53482,
280069,
},
["Imposta Fazione Volvar Onorato"] = {
53487,
},
["Ostinazione"] = {
53490,
63896,
295998,
},
["Forcecast Set Wolvar Honored"] = {
53492,
},
["Fiamme Guizzanti"] = {
53496,
},
["Spalle al Muro"] = {
53497,
161128,
},
["Fiamme Lampeggianti"] = {
53504,
},
["Brandicenere VO"] = {
53510,
},
["Frozen Shade, Climax Spawn"] = {
53513,
},
["WotLK - Summon Frozen Shade, Climax"] = {
53518,
},
["Scarabei Carogna"] = {
53520,
53521,
431734,
461134,
},
["Evocazione: Ossa Gelate"] = {
53525,
},
["Generazione Punta di Ghiaccio"] = {
53539,
},
["Faro di Luce"] = {
53563,
53652,
88852,
177168,
177174,
214926,
295724,
295725,
1279302,
},
["Freddo Pungente"] = {
53570,
61058,
62038,
62039,
62188,
79092,
136917,
136991,
136992,
137579,
137580,
166057,
334678,
343101,
356666,
356667,
356668,
377056,
388929,
389058,
389278,
389285,
389286,
413330,
413331,
},
["Infusione di Luce"] = {
53576,
54149,
216418,
234281,
235213,
235214,
240218,
241315,
242621,
250389,
251479,
253093,
253098,
253099,
356717,
458213,
1230304,
1258661,
1266837,
},
["Evocazione: Pipistrello di Anub'ar"] = {
53599,
},
["Scudo del Virtuoso"] = {
53600,
132403,
264112,
290491,
415091,
420094,
1230795,
1251859,
1270616,
1270617,
},
["Guizzo"] = {
53602,
59349,
120142,
120143,
259758,
288006,
307335,
332598,
354760,
441762,
1255530,
1255531,
1255533,
1255550,
1255556,
1269039,
1269222,
1271951,
1272852,
1291873,
},
["Degenerazione"] = {
53605,
107558,
364073,
364092,
369668,
},
["Luce dell'Alba"] = {
53606,
53644,
53645,
53658,
85222,
185984,
200920,
210376,
295710,
295712,
295736,
},
["Evocazione: Assassino di Anub'ar"] = {
53609,
53610,
},
["Anub'ar Assasssin Visual Passive"] = {
53611,
},
["Evocazione: Anub'ar Guardian Trigger"] = {
53613,
},
["Evocazione: Guardiano di Anub'ar"] = {
53614,
},
["Evocazione: Venomante di Anub'ar"] = {
53615,
},
["Scourge Aggro Aura"] = {
53623,
53624,
},
["Hero Aggro Aura"] = {
53627,
53628,
},
["Sciame Empio"] = {
53640,
53641,
115989,
115994,
460448,
},
["Vigore di Mograine"] = {
53642,
58361,
444047,
444505,
},
["Seme di Fuoco"] = {
53649,
99026,
357434,
357583,
},
["Faro della Luce"] = {
53651,
177173,
465402,
},
["Generazione di Alexandros Mograine"] = {
53667,
},
["Zanne Avvelenate Proc"] = {
53668,
53703,
},
["Zanne Avvelenate"] = {
53669,
53704,
275752,
275753,
276216,
276217,
472525,
472539,
},
["Banchetto d'Anime"] = {
53677,
53685,
71203,
256577,
259147,
346157,
},
["Protezione dell'Erbalista"] = {
53678,
},
["Carica di Mograine"] = {
53679,
53683,
},
["Predica"] = {
53680,
96231,
134008,
173085,
250288,
277600,
283616,
420090,
451441,
},
["Battaglia di Garok"] = {
53681,
},
["Cintura della Tundra Verdeggiante"] = {
53686,
},
["Berretto della Tundra Verdeggiante"] = {
53687,
},
["Stivali della Tundra Verdeggiante"] = {
53688,
},
["Bracciali della Tundra Verdeggiante"] = {
53689,
},
["Spalletti della Tundra Verdeggiante"] = {
53690,
},
["Vic Dummy"] = {
53697,
},
["Venti Feroci"] = {
53699,
53700,
210934,
210942,
210975,
210976,
210977,
210978,
251069,
268664,
},
["Rinascita di Brandicenere"] = {
53702,
},
["Carica di Tirion"] = {
53705,
53706,
},
["Script Battito del Cuore in Pattugliamento"] = {
53707,
},
["Visuale Evocazione: Ombra"] = {
53708,
},
["Clear DAILY Patrol SUBQuests 00"] = {
53712,
},
["Clear DAILY Patrol SUBQuests 01"] = {
53713,
},
["Clear DAILY Patrol SUBQuests 02"] = {
53715,
},
["Clear DAILY Patrol SUBQuests 03"] = {
53716,
},
["Respinta dell'Esplosione del Cadavere"] = {
53730,
},
["Elisir dell'Ira"] = {
53746,
53841,
},
["Elisir della Versatilità"] = {
53747,
53847,
},
["Forza Vigorosa"] = {
53748,
74254,
},
["Elisir del Guru"] = {
53749,
53848,
},
["Pozione dell'Alchimista Matto"] = {
53750,
53895,
},
["Elisir della Fermezza Vigorosa"] = {
53751,
53898,
},
["Tonico Inferiore della Robustezza"] = {
53752,
53899,
},
["Sopore dell'Incubo"] = {
53753,
},
["Tonico del Dragone del Gelo"] = {
53755,
53901,
},
["Immunità al Frastornamento"] = {
53757,
},
["Tonico del Sangue di Pietra"] = {
53758,
53902,
},
["Tonico della Rabbia Infinita"] = {
53760,
53903,
},
["Indistruttibilità"] = {
53762,
},
["Apertura Portale dell'Ombra"] = {
53765,
200603,
},
["Scourge Haunt Visual"] = {
53770,
},
["Trasmutazione: Vita Eterna in Ombra"] = {
53771,
},
["Scourge Haunt Visual, Face Player and give GUID"] = {
53772,
},
["Trasmutazione: Vita Eterna in Fuoco"] = {
53773,
},
["Trasmutazione: Fuoco Eterno in Acqua"] = {
53774,
},
["Trasmutazione: Fuoco Eterno in Vita"] = {
53775,
},
["Trasmutazione: Aria Eterna in Acqua"] = {
53776,
},
["Trasmutazione: Aria Eterna in Terra"] = {
53777,
},
["Trasmutazione: Ombra Eterna in Terra"] = {
53779,
},
["Trasmutazione: Ombra Eterna in Vita"] = {
53780,
},
["Trasmutazione: Terra Eterna in Aria"] = {
53781,
},
["Trasmutazione: Terra Eterna in Ombra"] = {
53782,
},
["Trasmutazione: Acqua Eterna in Aria"] = {
53783,
},
["Trasmutazione: Acqua Eterna in Fuoco"] = {
53784,
},
["Force player to Summon Scourge Haunt"] = {
53786,
},
["Drake Flag Visual"] = {
53797,
},
["Olio di Lampreda Pigmea"] = {
53805,
53806,
53808,
53812,
},
["Injured Oracle Quest Ready"] = {
53807,
},
["Spingi Girocollo Stregato"] = {
53810,
},
["Forcecast Summon Shaman"] = {
53815,
},
["Insegna: Portale della Morte"] = {
53821,
58351,
317557,
},
["Passaggio alla Luce"] = {
53823,
},
["Risposta Attivatore"] = {
53829,
},
["Rubino Scarlatto Ardito"] = {
53830,
},
["Sanguinite Ardita"] = {
53831,
},
["Sanguinite Delicata"] = {
53832,
},
["Pozione Runica di Cura"] = {
53836,
},
["Pozione Runica di Mana"] = {
53837,
},
["Pozione Ricostitutente di Cura"] = {
53838,
},
["Pozione di Mana Ghiacciata"] = {
53839,
},
["Elisir dell'Agilità Vigorosa"] = {
53840,
},
["Cristallo Solare Scaltro"] = {
53843,
},
["Sanguinite Sfolgorante"] = {
53844,
},
["Cristallo Solare Liscio"] = {
53845,
},
["Sanguinite Brillante"] = {
53852,
},
["Calcedonio Rigido"] = {
53854,
},
["Cristallo Solare Rapido"] = {
53856,
},
["Cristallo Solare Mistico"] = {
53857,
},
["Cristallo d'Ombra Assoluto"] = {
53859,
},
["Cristallo d'Ombra Mutevole"] = {
53860,
},
["Cristallo d'Ombra Scintillante"] = {
53861,
},
["Cristallo d'Ombra Misterioso"] = {
53865,
},
["Cristallo d'Ombra del Difensore"] = {
53869,
},
["Giada Oscura Scheggiata"] = {
53870,
},
["Cristallo d'Ombra del Guardiano"] = {
53871,
},
["Citrino Gigante Inciso"] = {
53872,
},
["Cristallo d'Ombra Intagliato"] = {
53873,
},
["Citrino Gigante del Campione"] = {
53874,
},
["Citrino Gigante Risplendente"] = {
53875,
},
["Citrino Gigante Feroce"] = {
53876,
},
["Citrino Gigante Mortale"] = {
53877,
},
["Citrino Gigante Lucente"] = {
53879,
},
["Citrino Gigante Abile"] = {
53880,
},
["Citrino Gigante Possente"] = {
53882,
},
["Cristallo d'Ombra Velato"] = {
53883,
},
["Citrino Gigante Caparbio"] = {
53884,
},
["Citrino Gigante Sprezzante"] = {
53885,
},
["Citrino Gigante Animoso"] = {
53891,
},
["Cristallo d'Ombra Accurato"] = {
53892,
},
["Citrino Gigante Risoluto"] = {
53893,
},
["Cristallo d'Ombra Eterno"] = {
53894,
},
["Pozione degli Incubi"] = {
53900,
},
["Pozione Potente del Rinvigorimento"] = {
53904,
},
["Pozione dell'Indistruttibilità"] = {
53905,
},
["Giada Oscura Svelta"] = {
53917,
},
["Giada Oscura Regale"] = {
53918,
},
["Giada Oscura Stabile"] = {
53919,
},
["Giada Oscura Vigorosa"] = {
53920,
},
["Cristallo d'Ombra Purificato"] = {
53921,
},
["Giada Oscura Nebbiosa"] = {
53922,
},
["Giada Oscura Fulminea"] = {
53923,
},
["Giada Oscura Torbida"] = {
53924,
},
["Giada Oscura Energizzata"] = {
53925,
},
["Giada Oscura Radiosa"] = {
53932,
},
["Giada Oscura Infranta"] = {
53933,
},
["Calcedonio Solido"] = {
53934,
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
["Calcedonio Sfavillante"] = {
53941,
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
53979,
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
["Imposta Fazione Oracoli Onorato"] = {
54015,
},
["Forcecast Set Oracle Honored"] = {
54016,
},
["Sanguinite Precisa"] = {
54017,
},
["Topazio Monarca Feroce"] = {
54019,
},
["Trasmutazione: Forza Eterna"] = {
54020,
},
["Topazio Monarca Risoluto"] = {
54023,
},
["Ebon Hold Spirit Healer Res"] = {
54027,
},
["Intrusione!"] = {
54028,
54029,
63986,
63987,
63990,
63991,
225512,
225574,
},
["Unsummon Scourge Haunt"] = {
54035,
},
["Lancio Ricordo Infestato"] = {
54039,
},
["[PH] Dalaran Lamp Lighter"] = {
54040,
},
["Rimozione Ricordo Infestato"] = {
54041,
},
["Accensione Luce"] = {
54047,
60535,
223388,
},
["Morso d'Ombra"] = {
54049,
138750,
169883,
251423,
270599,
272944,
272945,
278732,
285239,
287974,
313929,
360861,
360874,
387322,
387327,
1217881,
1231356,
1231366,
1293101,
1296896,
},
["Locate Mistwhisper Quest Complete"] = {
54056,
},
["Locate Mosswalker Quest Complete"] = {
54057,
},
["Sei un...! (Effetti 4)"] = {
54059,
},
["Test - Get Attack Power"] = {
54060,
},
["Simbolo dell'Ammazzamostri"] = {
54063,
},
["Forcecast Remove Retainer Items"] = {
54068,
},
["Ritorno del Simbolo dell'Ammazzamostri"] = {
54070,
},
["Pugnale dell'Ammazzamostri"] = {
54071,
},
["Respinta Palla Passivo"] = {
54072,
54075,
54077,
54078,
54079,
54080,
},
["Validazione Trasporto al Rifugio delle Stelle"] = {
54076,
},
["Acqua Santa dell'Ammazzamostri"] = {
54086,
},
["Lancio Cristallo del Morbo"] = {
54087,
},
["Sparizione Travestimento"] = {
54089,
},
["Kit dell'Ammazzamostri"] = {
54092,
},
["Amicizia con Draghetto di Zaffiro"] = {
54101,
},
["Evocazione: Sfera Eterea"] = {
54102,
54137,
54138,
61337,
61338,
61339,
},
["Nebbia del Morbo"] = {
54104,
54105,
},
["Chiama Draghetto di Zaffiro"] = {
54106,
},
["Chiamata del Teletrasporto della Guardia dell'Alleanza di Dalaran"] = {
54108,
},
["Evocazione: Visuale Puntamento"] = {
54111,
},
["Get the Key: Vaelen's Chains - Left Hand"] = {
54112,
},
["Cuore della Fenice"] = {
54114,
55709,
},
["Esplosione del Cristallo del Morbo"] = {
54115,
},
["Mana Basso"] = {
54116,
227089,
227091,
},
["Trappola del Teletrasporto della Guardia dell'Alleanza di Dalaran"] = {
54126,
},
["Dalaran Horde Guard Teleport Call"] = {
54128,
},
["Trappola del Teletrasporto della Guardia dell'Orda di Dalaran"] = {
54129,
},
["Image of Arthas Visual Effect"] = {
54134,
},
["Assalto Potente"] = {
54135,
},
["Infusione di Sanguepiaga"] = {
54136,
},
["Power Ball Visual"] = {
54139,
54141,
},
["Trasformazione di Svala"] = {
54140,
54205,
},
["Arthas Trasformazione Svala"] = {
54142,
},
["Westfall Brigade Scout Size"] = {
54144,
},
["Sei un...! (Effetti 5)"] = {
54145,
},
["Sei un...! (Effetti 6)"] = {
54147,
},
["You're a ...! (Effects7)"] = {
54162,
},
["Evocazione: Players"] = {
54164,
},
["Santuario del Creatore"] = {
54166,
},
["Controllo Tira Carrello Minerario"] = {
54173,
},
["Esortazione"] = {
54174,
54175,
186885,
250829,
},
["Zelo di Zepik"] = {
54176,
54177,
},
["Vigore di Goregek"] = {
54178,
54179,
},
["An End to the Suffering: Quest Completion Script"] = {
54182,
},
["An End to the Suffering: Quest Complete"] = {
54183,
},
["Fendente Artigliato"] = {
54185,
131133,
431640,
},
["Robottino Spaziale a Molla"] = {
54187,
},
["Lifeblood Dummy"] = {
54190,
},
["Aspirazione del Sangue Vitale"] = {
54191,
},
["Ira della Terra"] = {
54195,
},
["Volo in Ambienti Gelidi"] = {
54197,
54198,
227026,
},
["Vulnerabilità all'Incubo"] = {
54199,
},
["Raffica di Sbarramento Arcano"] = {
54202,
59483,
452438,
},
["Power Ball Damage Trigger"] = {
54207,
59476,
},
["Lancio Cristallo del Portale"] = {
54209,
},
["Tonico di Mojo Puro"] = {
54212,
54213,
},
["Di fronte al Re dei Lich"] = {
54215,
},
["Elisir della Forza Vigorosa"] = {
54218,
},
["Elisir della Protezione"] = {
54220,
},
["Pozione della Rapidità"] = {
54221,
},
["Pozione della Magia Selvaggia"] = {
54222,
},
["Scoperta di Alchimia"] = {
54225,
},
["Scoppio d'Acqua"] = {
54237,
59520,
77571,
148111,
172186,
195378,
241509,
267969,
270811,
299747,
307732,
388944,
389401,
400078,
414038,
443596,
449709,
450908,
},
["Duel Aura Check 01"] = {
54238,
},
["Zampe di Ghiaccio"] = {
54240,
60915,
},
["Basta"] = {
54245,
468979,
468989,
468991,
468995,
470973,
},
["Morte di Drakuru"] = {
54248,
},
["Vampata di Lava"] = {
54249,
54251,
59470,
59594,
175294,
},
["Missile a Teschio di Drakuru"] = {
54250,
},
["Generazione Teschio di Drakuru"] = {
54253,
},
["Globulo d'Acqua"] = {
54258,
54260,
54264,
54265,
54266,
54267,
54268,
},
["Spruzzo"] = {
54259,
75449,
123121,
123249,
133825,
141355,
141415,
141426,
141492,
141493,
141494,
160932,
180070,
180136,
180137,
180138,
180215,
180216,
180217,
181091,
181092,
181093,
181202,
181203,
181204,
185692,
185693,
185694,
185695,
190021,
190022,
207667,
209138,
216118,
222475,
231856,
247834,
247838,
247839,
265326,
277407,
277448,
284215,
289540,
289541,
289543,
289544,
289545,
289546,
297975,
297976,
297985,
297986,
298238,
298240,
298958,
299792,
326672,
335674,
378979,
391230,
395878,
397886,
417843,
441256,
441259,
453100,
1220877,
1220881,
1258121,
1280427,
},
["Generazione Tomo d'Argento"] = {
54270,
54418,
},
["Riduzione Tempo di Recupero di Presa Mortale"] = {
54271,
},
["Danni Magici sui Non Morti Migliorati 100"] = {
54288,
},
["Undead Slayer 170"] = {
54289,
},
["Tiro Telato"] = {
54290,
59362,
86834,
99847,
},
["WotLK Prologue Dual-plagued Brain Summon Aura"] = {
54295,
},
["Summon Argent Knight (Alliance)"] = {
54296,
},
["WotLK Prologue Dual-plagued Brain, Summon"] = {
54298,
},
["WotLK Prologue Dual-plagued Brain Speech"] = {
54299,
},
["Evocazione: Matriarca degli Orsi da Guerra"] = {
54301,
56345,
},
["Argent Knight Despawn Control Aura"] = {
54302,
},
["Force Player Stance"] = {
54304,
},
["Fiamme Devastanti"] = {
54305,
171331,
171332,
171335,
},
["Bolla Protettiva"] = {
54306,
},
["Summon Argent Knight (Horde)"] = {
54307,
},
["Evocazione: Cavaliere d'Argento"] = {
54308,
},
["Marchio dell'Oscurità"] = {
54309,
54310,
59352,
59353,
},
["Sciame di Scarabei delle Cripte"] = {
54313,
54317,
},
["Cosmetic Chains"] = {
54319,
54321,
54324,
54327,
54328,
54549,
65612,
68341,
71211,
73964,
75843,
75844,
76489,
77531,
88964,
103875,
103876,
103877,
111350,
141553,
141693,
141694,
141712,
147363,
214055,
214056,
230352,
303684,
372544,
372546,
},
["Unarmed Attack Visual"] = {
54325,
},
["Stendardo dell'Alba d'Argento"] = {
54329,
54471,
},
["Ride TEST Skater"] = {
54335,
},
["Zuramat Add"] = {
54341,
54351,
},
["Zuramat Add 2"] = {
54342,
54358,
59747,
},
["Coesione del Vuoto"] = {
54343,
54361,
59743,
155524,
157036,
157037,
201382,
207714,
207716,
208438,
278998,
302884,
309492,
309493,
316662,
},
["Cosmetic 1h Attack"] = {
54350,
},
["Cannalunga Classe S"] = {
54353,
},
["Esca Esplosiva"] = {
54359,
56463,
206396,
226650,
},
["Detonatore a Distanza"] = {
54360,
157267,
1296191,
},
["Evocazione: Avvistatore del Vuoto"] = {
54369,
},
["Reazione Forzata di Sybil"] = {
54376,
},
["Grizzly Hills - Pit Fighting Spectator - Say"] = {
54377,
},
["Scarica"] = {
54379,
105219,
118023,
118299,
122532,
125054,
136692,
136935,
137166,
137172,
138820,
139398,
139399,
161629,
173081,
179579,
193263,
213979,
221209,
221210,
221211,
223579,
240443,
243237,
260262,
260267,
261714,
267778,
269002,
283005,
291540,
299986,
309703,
314357,
324210,
332196,
334335,
336351,
336352,
344334,
355798,
355801,
357440,
357450,
366566,
368956,
372130,
374569,
375614,
378055,
378057,
388635,
404188,
412430,
441005,
454388,
466183,
1217872,
1217884,
1217998,
1248453,
1278010,
1284965,
},
["Copia di Tiro"] = {
54380,
},
["Missile di Arcieria"] = {
54383,
},
["Tiro Medio"] = {
54384,
},
["Vigilanza di Darmuk"] = {
54386,
},
["Level 1 Optic Link"] = {
54393,
},
["Level 2 Optic Link"] = {
54394,
},
["Level 3 Optic Link"] = {
54395,
},
["Legame Oculare"] = {
54396,
84298,
},
["Danza di Tyrael"] = {
54398,
},
["Muro d'Acqua"] = {
54400,
277612,
301109,
301802,
396743,
},
["Respinta della Mina"] = {
54402,
69725,
},
["Pietra del Flagello"] = {
54403,
},
["Freccia di Pratica"] = {
54405,
},
["Archery Dummy"] = {
54407,
},
["From Their Corpses, Rise!: Summon Corrupted Scarlet Onslaught"] = {
54415,
},
["Raggio del Dolore"] = {
54416,
54438,
59523,
59525,
},
["Raggio della Sofferenza"] = {
54417,
54442,
59524,
},
["Saggezza d'Argento"] = {
54419,
},
["Consegna Grifone"] = {
54420,
},
["Raggio di Forgiatuono"] = {
54430,
},
["Sparksocket AA: Aggro Check"] = {
54432,
},
["Spazio Aereo Ostile"] = {
54433,
},
["Sparksocket AA: Periodic Aura"] = {
54434,
},
["Random Circumference Point Feather Brown"] = {
54455,
},
["Random Circumference Point Feather Red"] = {
54456,
},
["Random Circumference Point Feather Blue"] = {
54457,
},
["Travestimento di Brunnhildar"] = {
54461,
},
["Raggio dell'Ingegnere"] = {
54464,
},
["Frantumazione al Volto Improvvisa"] = {
54468,
},
["Sangue di Sseratus"] = {
54482,
},
["Vigore di Sseratus"] = {
54483,
},
["Evocazione: Serpente Drakkari"] = {
54484,
},
["Magnetic Pull Alt"] = {
54485,
},
["Attacco in Salto"] = {
54487,
56113,
61227,
64953,
84815,
164889,
172603,
172604,
172616,
},
["Gloria d'Argento"] = {
54492,
},
["Evocazione: Spruzzo Pestilenziale"] = {
54496,
},
["Armatura Inferiore"] = {
54497,
},
["Invisibilità Missione 1"] = {
54500,
57744,
65050,
84346,
84762,
},
["Individua Invisibilità Missione 1"] = {
54502,
57745,
65051,
68653,
69723,
69949,
73147,
75577,
77639,
77650,
77667,
78038,
78526,
78944,
78946,
79229,
79771,
80438,
80759,
80831,
80915,
81802,
82210,
82225,
83303,
83723,
83850,
84021,
84347,
84435,
84595,
84637,
84892,
84893,
85001,
85002,
85087,
86637,
88176,
88507,
88583,
89974,
92359,
92430,
92896,
97741,
98536,
98605,
98675,
99150,
226041,
},
["Invisibilità Missione 2"] = {
54503,
65052,
},
["Individua Invisibilità Missione 2"] = {
54504,
65053,
69141,
69948,
73148,
75344,
77640,
77652,
77668,
78039,
79772,
81803,
82272,
83306,
83823,
83882,
84909,
85015,
87403,
88474,
88585,
89011,
92431,
92897,
94554,
97742,
98537,
98728,
99151,
106858,
196902,
},
["Scudo della Piaga"] = {
54512,
},
["Evocazione: Cavalcatura Proto-Draco"] = {
54513,
},
["Estremità Gelata"] = {
54514,
54515,
},
["Loken Sit"] = {
54519,
},
["Manto dell'Oscurità"] = {
54524,
54525,
59745,
59746,
220110,
220111,
220112,
220113,
275007,
330466,
330467,
339128,
},
["Saliva Corrosiva"] = {
54527,
84297,
174628,
1295097,
},
["Mina Migliorata"] = {
54536,
},
["Allarme di Prossimità della Mina"] = {
54538,
},
["Apertura Baule della Furia Scarlatta"] = {
54544,
},
["Evocazione: Incursore Forgiatuono"] = {
54547,
},
["Colpo d'Arco Vrykul"] = {
54548,
},
["Scudo a Triangolo di Cobalto"] = {
54550,
},
["Cintura di Saronite Temprata"] = {
54551,
},
["Stivali di Saronite Temprati"] = {
54552,
},
["Pettorale Corazzato di Saronite Temprato"] = {
54553,
},
["Gambali Corazzati di Saronite Temprati"] = {
54554,
},
["Elmo di Saronite Temprato"] = {
54555,
},
["Spallacci di Saronite Temprati"] = {
54556,
},
["Scudo Difensore di Saronite"] = {
54557,
},
["Vrykul Bowshot Periodic Trigger"] = {
54558,
},
["Self-Immolation and Knockdown (Short)"] = {
54561,
},
["Occhio Maligno"] = {
54565,
},
["Trasporto verso Breccia della Morte"] = {
54567,
54568,
},
["Controllo Postura"] = {
54569,
54570,
54571,
},
["Teach Summon Miniwing"] = {
54573,
},
["Trasporto verso Roccaforte d'Ebano"] = {
54574,
54575,
},
["Forza Oggetto D.I.E.D."] = {
54576,
},
["Lancio D.I.E.D."] = {
54577,
},
["Death Coil Cosmetic"] = {
54578,
},
["Coagulazione"] = {
54580,
114176,
143538,
143540,
1304656,
1304666,
},
["Generatore dell'Esplosione del Mammut"] = {
54581,
},
["Plasma"] = {
54582,
54583,
},
["Esplosivo Instabile"] = {
54584,
},
["Runeforging Credit"] = {
54586,
},
["Lurker Spawn Trigger"] = {
54587,
},
["Venti Turbinanti"] = {
54589,
77316,
77321,
77333,
83500,
139166,
139167,
139172,
158087,
160948,
165513,
167203,
201117,
201118,
296389,
328576,
359592,
391380,
},
["Assalto della Serpe"] = {
54593,
54594,
106823,
128409,
270872,
398253,
1293825,
1294982,
1306761,
1306763,
},
["Controllo Forma"] = {
54595,
54596,
54597,
54598,
54599,
54600,
},
["Chained Peasant (LH)"] = {
54602,
},
["Agilità del Serpente"] = {
54603,
},
["Dardo Mentale: Teletrasporto per Meccania"] = {
54605,
},
["Presenza Persistente di Quetz'lun"] = {
54606,
},
["Chained Peasant (RH)"] = {
54610,
},
["Teach Summon Jubling"] = {
54611,
},
["Chained Peasant (Chest)"] = {
54612,
},
["Chained Peasant (Breath)"] = {
54613,
},
["Banditore d'Asta a Vapore"] = {
54614,
},
["WotLK - Pick up Victim"] = {
54618,
},
["Teach Summon Sprite Darter"] = {
54619,
},
["Teleport Crystal: Teleport to Dalaran AICast Script"] = {
54620,
},
["Sedile Eiettabile"] = {
54621,
133037,
169031,
},
["WotLK - Get Picked Up"] = {
54622,
},
["Quest - Mammoth Explosion Summon Object"] = {
54623,
54627,
54628,
},
["WotLK - Pick Me Up!"] = {
54624,
},
["Evocazione: Carne di Mammut"] = {
54625,
},
["Teach Summon Worg Pup"] = {
54631,
},
["Artigli di Ghiaccio"] = {
54632,
194878,
194879,
198364,
198365,
241267,
},
["Teach Summon Smolderweb Hatchling"] = {
54634,
},
["Phase Shift: Garm Assault"] = {
54635,
},
["Colpo Casuale Vrykul"] = {
54645,
},
["Vampata Spirituale"] = {
54647,
54651,
1258502,
1258503,
},
["WotLK - Frost Wyrm - Find Victim"] = {
54656,
},
["Incorporeità"] = {
54657,
158943,
167012,
206566,
408801,
410500,
410501,
410503,
410705,
410708,
410709,
412127,
},
["WotLK - Frost Wyrm - Drop Victim"] = {
54660,
},
["Uccisione Vittima"] = {
54662,
},
["Colpo Vrykul Mancato"] = {
54664,
},
["Carica del Geniere"] = {
54666,
73457,
82867,
271437,
},
["Carica del... Geniere"] = {
54667,
},
["Apertura delle Catene dell'Anima"] = {
54669,
},
["Generazione del Teletrasporto"] = {
54674,
},
["Teach Summon Prairie Chicken"] = {
54677,
},
["Forza Bruta"] = {
54678,
179141,
1261046,
1261148,
},
["WotLK - Frost Wyrm - Get Dropped"] = {
54679,
},
["Morso Mostruoso"] = {
54680,
125096,
127905,
269349,
},
["A Fuoco"] = {
54683,
},
["Schianto Razzo"] = {
54685,
},
["WotLK - Frost Wyrm - Frost Blast"] = {
54686,
},
["Fifa"] = {
54687,
91978,
},
["Teach Summon Wolpertinger"] = {
54688,
},
["Soffio della Tempesta"] = {
54689,
92380,
95725,
138539,
138573,
138583,
139605,
139613,
188404,
192959,
192961,
192984,
192992,
192993,
212513,
212852,
213058,
231009,
237913,
311163,
311168,
311173,
371951,
376134,
391726,
391727,
392701,
394988,
394993,
},
["Cosmetic - Immolation (Whole Body) 6 Sec"] = {
54690,
},
["WotLK - Frost Wyrm - Frost Blast Timer"] = {
54691,
},
["Vrykul Bowshot Missed Visual"] = {
54692,
},
["Garm Attacker Kill Credit"] = {
54693,
},
["Dummy Effect"] = {
54694,
139965,
},
["Item - Death Knight's Anguish Base"] = {
54695,
},
["Ferita Colante"] = {
54697,
388963,
},
["WotLK - Frost Wyrm - Shoot Wurm"] = {
54698,
},
["Teletrasporto: Cuore di Acherus"] = {
54699,
54700,
54742,
54744,
215792,
},
["WotLK - Frost Wyrm - Shoot Wurm Timer"] = {
54702,
},
["Individua Unità Meccaniche"] = {
54705,
229533,
},
["Coscienza Sonica (DND)"] = {
54707,
},
["P.O.S.T.A."] = {
54710,
56472,
},
["Scartobot"] = {
54711,
},
["Bomba di Cobalto"] = {
54712,
},
["WotLK - Frost Wyrm - Shoot Wurm, Find Loc"] = {
54713,
},
["Assalti Mortali"] = {
54715,
54716,
59454,
59455,
60341,
418058,
418059,
418060,
418061,
},
["Snow Storm State"] = {
54717,
},
["WotLK - Frost Wyrm - Shoot Wurm Anim"] = {
54720,
},
["Teletrasporto: Salone del Comando"] = {
54724,
54725,
54745,
54746,
},
["Destriero Alato della Spada d'Ebano"] = {
54726,
54727,
54729,
},
["WotLK - Frost Wyrm - Shoot Wurm, find Shooters"] = {
54728,
},
["Elettroimpulso"] = {
54735,
54750,
467559,
},
["Generatore di Elettroimpulsi Personale"] = {
54736,
},
["Trigger Dust Cloud Impact"] = {
54737,
},
["Stella di Luce"] = {
54738,
54739,
},
["Dust Cloud Impact (Bigger)"] = {
54740,
},
["Glifo - Ricrescita"] = {
54743,
},
["Scarica Elettromagnetica"] = {
54751,
},
["WotLK - Frost Wyrm - Shoot Wurm, find Shooters Timer"] = {
54752,
},
["Orso Polare Bianco"] = {
54753,
},
["Glifo - Ira Silvana"] = {
54756,
},
["Pirorazzo"] = {
54757,
},
["Evocazione: Grinfiagelo"] = {
54768,
},
["Segaossa"] = {
54770,
54771,
163607,
163608,
233441,
233444,
234550,
248741,
335009,
345105,
345172,
345175,
},
["Electromagnetic Pulse (DND)"] = {
54773,
},
["Abbandono Veicolo"] = {
54775,
92678,
112953,
116559,
153217,
159424,
161563,
165117,
169643,
182693,
218832,
250663,
252301,
253317,
254375,
264313,
266208,
267445,
270238,
270369,
305390,
319374,
1213659,
},
["Bagno Pestilenziale"] = {
54780,
56538,
313176,
},
["Reazione ai Vrykul del Gelo"] = {
54784,
},
["Grinfiagelo Inizia a Camminare"] = {
54788,
},
["Carica per Cintura"] = {
54793,
},
["Fiamme Vudù"] = {
54795,
},
["FLAMING Arrow Triggered Effect"] = {
54798,
},
["Frost Giant Kill Credit (Thru Vehicle)"] = {
54799,
},
["Frostworg Kill Credit (Thru Vehicle)"] = {
54804,
},
["Attivatore Potere Arcano"] = {
54806,
},
["Scudo Sonico"] = {
54808,
55019,
125001,
},
["Glifo - Squarcio"] = {
54818,
},
["Fradicio di Mojo"] = {
54819,
59461,
},
["Frost Giant Kill Credit 01"] = {
54822,
},
["Frostworg Kill Credit 01"] = {
54823,
},
["Glifo - Fuoco Lunare"] = {
54829,
},
["Shartuul Kill Credit"] = {
54837,
},
["Spirito Purificato"] = {
54838,
54839,
450805,
450820,
450867,
},
["Condensatore Tonante"] = {
54841,
1262635,
},
["Carica Tonante"] = {
54842,
316499,
316503,
316508,
},
["Glifo - Fuoco Stellare"] = {
54845,
},
["Raffica di Mojo"] = {
54847,
54849,
59452,
59453,
},
["Evocazione: Emergente"] = {
54851,
},
["Acceleratori Nitrogeni"] = {
54861,
55004,
55016,
133022,
142568,
289777,
},
["Evocazione: Costrutto Appestato"] = {
54862,
},
["Marchio dell'Orca"] = {
54872,
},
["Creazione Chiave per la Gorgia Rovente"] = {
54880,
},
["Creazione Chiave di Arcatraz"] = {
54881,
},
["Creazione Chiave per Forgiascura"] = {
54882,
},
["Creazione Chiave Universale"] = {
54883,
},
["Creazione Chiave delle Sale della Devastazione"] = {
54884,
},
["Creazione Chiave del Maestro"] = {
54885,
},
["Creazione Chiave del Saltabot 4000"] = {
54886,
},
["Generazione degli Elementali"] = {
54888,
},
["Esplosione Esplosivo Instabile"] = {
54892,
},
["Frost Giant Kill Credit (on Self)"] = {
54893,
},
["Imprigionamento Gelido"] = {
54894,
55045,
},
["Frostworg Kill Credit (on Self)"] = {
54896,
},
["In volo DND"] = {
54898,
},
["Respinta 15"] = {
54899,
91593,
},
["Missili"] = {
54900,
54901,
183426,
324718,
328721,
328722,
328732,
328733,
},
["Completo Meccanico ZX-5103"] = {
54903,
},
["Lama Rotante"] = {
54904,
76764,
164603,
175005,
175006,
286302,
294649,
294663,
307018,
319690,
319822,
324048,
350617,
470149,
},
["Proto-Drake Ejection"] = {
54906,
},
["Cavalca Grinfiagelo"] = {
54908,
},
["WotLK - Frost Wyrm - Slow following Wyrm"] = {
54914,
},
["WotLK - Frost Wyrm - Slow following Wyrm Timer"] = {
54915,
},
["Elmo di Cobalto Chiodato"] = {
54917,
},
["Stivali di Cobalto Chiodati"] = {
54918,
},
["Balzo Aereo"] = {
54932,
},
["Arpione Hyldnir"] = {
54933,
},
["Spallacci di Cobalto Chiodati"] = {
54941,
},
["Cosmetic Orange Cloud"] = {
54942,
},
["Corazza di Cobalto Chiodata"] = {
54944,
},
["Guanti Lunghi di Cobalto Chiodati"] = {
54945,
},
["Cintura di Cobalto Chiodata"] = {
54946,
},
["Gambali Corazzati di Cobalto Chiodati"] = {
54947,
},
["Bracciali di Cobalto Chiodati"] = {
54948,
},
["Elmo di Cobalto Cornuto"] = {
54949,
},
["Ali Rapide"] = {
54950,
296128,
},
["Spiedo"] = {
54951,
104936,
115330,
115376,
193576,
193577,
227837,
249919,
},
["Proto-Draco Iniziale"] = {
54952,
},
["Carica Impalante"] = {
54956,
54958,
59827,
},
["Urto Infausto"] = {
54959,
},
["WotLK - Frost Wyrm - Drop Victim, Damage"] = {
54960,
},
["Razzo"] = {
54961,
150097,
166493,
171948,
195410,
195412,
231293,
286297,
302595,
},
["Bomba Ticchettante"] = {
54962,
61393,
64068,
104781,
175631,
},
["Batteria del Teletrasporto"] = {
54963,
},
["Evocazione: Segugio del Gelo"] = {
54964,
},
["Runa delle Fiamme di Bolthorn"] = {
54965,
54966,
59617,
59618,
},
["WotLK City Attacks Ice Block"] = {
54967,
},
["Fiamma Divina"] = {
54968,
},
["Evocazione: Costrittore"] = {
54969,
270430,
},
["Dardo Venefico"] = {
54970,
59839,
124955,
305236,
305238,
1310680,
1310683,
1315829,
},
["Creazione Insegna da Battaglia degli Arathor"] = {
54971,
},
["Creazione Insegna da Battaglia dei Profanatori"] = {
54973,
},
["Creazione Insegna del Cavaliere del Sangue"] = {
54974,
},
["Creazione Insegna dell'Alba d'Argento"] = {
54975,
},
["Creazione Insegna della Mano"] = {
54976,
},
["Creazione Insegna Trofeo degli Illidari Verde"] = {
54977,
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
["Creazione Insegna Trofeo degli Illidari Viola"] = {
54982,
},
["Heart Beam Visual"] = {
54988,
},
["Catene del Flagello"] = {
54990,
55009,
},
["Face Me"] = {
54991,
},
["Shartuul Kill Credit Script Effect"] = {
54992,
},
["Frosthound Periodic"] = {
54993,
},
["Evocazione: Inseguitore Forgiatuono"] = {
54994,
},
["Delizioso Cinghiale Arrosto"] = {
54995,
},
["Ghiaccio Scivoloso"] = {
54996,
180724,
180740,
327508,
327509,
327511,
368849,
382144,
382148,
382151,
},
["Abito di Grande Inverno"] = {
55000,
},
["Sottotela Flessibile"] = {
55002,
},
["Abiti della Festa della Birra"] = {
55005,
},
["Creazione Insegna delle Imprese"] = {
55006,
},
["Creazione Insegna del Protettore"] = {
55008,
},
["Accordo di Lok'lira"] = {
55012,
72914,
},
["Scudo Protettore di Saronite"] = {
55013,
},
["Scudo Barricata di Saronite"] = {
55014,
},
["Guanti Lunghi di Saronite Temprati"] = {
55015,
},
["Bracciali di Saronite Temprati"] = {
55017,
},
["Coscienza Sonica"] = {
55018,
},
["Piss off Enemy"] = {
55025,
},
["Emote Boss Segugio del Gelo"] = {
55026,
},
["Piss off Enemy Timer"] = {
55027,
},
["Evocazione: Proto-Draco Liberato"] = {
55028,
},
["Cavalca Proto-Draco Liberato"] = {
55029,
},
["Hyldsmeet Proto-Drake No Rider"] = {
55032,
},
["Despawn Hyldsmeet Proto-Drake"] = {
55033,
},
["Estintore"] = {
55035,
55037,
80209,
471345,
},
["Emote Boss Segugio del Gelo 2"] = {
55036,
},
["Contatto con Brann"] = {
55038,
61122,
},
["Generatore di Fulmini Gnomesco"] = {
55039,
55069,
56469,
},
["Despawn Hyldsmeet Proto-Drake Master"] = {
55042,
},
["Hyldsmeet Proto-Drake No Rider Master"] = {
55043,
},
["Cold Hearted: Ice Shard Impact"] = {
55047,
},
["Liberazione Prigioniera di Brunnhildar"] = {
55048,
},
["Crush Victim, NPC (DND)"] = {
55051,
},
["Balzo di Varian"] = {
55054,
55365,
55367,
},
["Gambali Corazzati di Saronite Brillanti"] = {
55055,
},
["Guanti Lunghi di Saronite Brillanti"] = {
55056,
},
["Stivali di Saronite Brillanti"] = {
55057,
},
["Pettorale Corazzato di Saronite Brillante"] = {
55058,
},
["Custom Walk"] = {
55059,
},
["Giudizio del Giudice"] = {
55063,
},
["Revenge for the Vargul: Summon Thane Illskar the Damned"] = {
55064,
},
["Torre Barcollante"] = {
55065,
},
["Potere ai Fiori"] = {
55067,
1258018,
},
["Ser Freddolino"] = {
55068,
},
["Shadow Cultist: Blue Smoke Beam"] = {
55070,
},
["Evocazione: Brunnhildar Liberato"] = {
55073,
},
["Cavalca Proto-Draco"] = {
55074,
},
["Ping Proto-Drake"] = {
55075,
},
["Mirino Solare"] = {
55076,
56470,
},
["Piaga del Sangue"] = {
55078,
55264,
55322,
55973,
57601,
58840,
58844,
59984,
60950,
61111,
61601,
67722,
69911,
71923,
79901,
164327,
222466,
271140,
282129,
290539,
1235372,
},
["Esplosione Venefica"] = {
55081,
59842,
68989,
184380,
220267,
267273,
343038,
426581,
455892,
1254304,
1254305,
},
["Incursione Volatile"] = {
55082,
},
["Liberazione"] = {
55083,
67252,
102724,
103878,
103879,
103880,
145671,
150043,
153952,
155103,
159378,
175051,
178389,
180442,
180444,
181547,
182682,
188455,
188462,
189457,
190979,
193017,
194321,
195039,
202595,
203219,
207930,
222387,
222693,
230905,
231196,
233758,
233792,
234025,
236723,
245621,
247890,
251546,
251744,
252674,
252830,
253096,
254830,
254869,
254972,
254991,
255889,
256330,
257256,
257322,
257991,
258632,
258654,
260624,
263850,
264017,
264831,
272857,
273219,
276750,
276760,
291308,
296317,
297416,
302375,
312749,
312914,
314342,
317764,
319761,
321046,
321052,
321054,
323953,
323993,
324053,
324056,
324060,
327913,
327914,
330821,
332317,
333724,
333751,
333756,
333757,
335683,
336250,
338710,
340096,
342127,
345965,
348559,
348919,
352607,
354178,
360445,
362196,
369194,
369389,
369390,
369440,
369914,
370089,
370488,
371064,
372301,
374541,
374888,
374951,
375292,
376242,
385177,
386807,
388558,
399291,
400409,
430638,
430809,
433001,
433596,
441163,
441164,
441165,
441166,
445796,
449497,
457538,
461070,
461287,
461471,
468614,
470895,
473832,
474643,
474646,
1222952,
1225692,
1234215,
1235167,
1242230,
1254397,
1256761,
1257538,
1259357,
1272843,
1280243,
1287193,
1288072,
1313207,
},
["Barile Esplosivo"] = {
55084,
55088,
127858,
128274,
142262,
146981,
149330,
149338,
156283,
222667,
246893,
386312,
400977,
400978,
400979,
400980,
1232846,
},
["Senza catene!"] = {
55085,
},
["Guida Macchina Volante di Brann"] = {
55089,
56603,
290838,
},
["Presa di Slad'ran"] = {
55093,
},
["Febbre del Gelo"] = {
55095,
67719,
67767,
69917,
195617,
195621,
283499,
292493,
314859,
1235371,
},
["Frenesia Mojo"] = {
55096,
55163,
},
["Evocazione: Fantasma"] = {
55097,
55205,
102200,
133465,
177813,
229050,
},
["Bozzolo di Serpi"] = {
55099,
55126,
55128,
},
["Ruggito Stordente"] = {
55100,
},
["Sbudellamento Determinato"] = {
55102,
59444,
},
["Pugnalata Determinata"] = {
55104,
},
["Urlo Stordente"] = {
55106,
},
["Gran Destriero Sacro"] = {
55115,
},
["Bozzolo di Serpi - Uccidi Serpenti"] = {
55127,
},
["Flusso di Dati"] = {
55134,
},
["Mirino Centracuori"] = {
55135,
56478,
},
["Inizia Approccio A"] = {
55137,
},
["Frost Blast Find Loc (DND)"] = {
55138,
},
["Pre-eiezione di Brunnhildar"] = {
55141,
},
["ProtoDrakeKill Credit"] = {
55143,
},
["Liberated Vrykul Kill Credit"] = {
55144,
},
["Liberated Kill Credit Script"] = {
55145,
},
["Dummy - LAB"] = {
55160,
55168,
},
["Recupero Dati"] = {
55161,
},
["L'Oculare: Trasformazione"] = {
55162,
},
["Grifone Spettrale Rapido"] = {
55164,
1289395,
},
["Combinazione Frammenti"] = {
55165,
113282,
411729,
411838,
},
["Periodic Proto-Landing A"] = {
55167,
},
["Fuoco Fatuo Volante Rapido"] = {
55173,
},
["Mannaia Affilata di Cobalto"] = {
55174,
},
["Fendicarne di Cobalto Selvaggio"] = {
55177,
},
["Aggressore di Saronite"] = {
55179,
},
["Daghetta di Saronite"] = {
55181,
},
["Mazza Chiodata Furiosa di Saronite"] = {
55182,
},
["Incisore di Saronite Corrosa"] = {
55183,
},
["Spada Curva di Saronite Corrosa"] = {
55184,
},
["Frangicranio di Saronite"] = {
55185,
},
["Cotta della Conquista"] = {
55186,
},
["Gambali Corazzati della Conquista"] = {
55187,
},
["Utilizzo Disco"] = {
55197,
},
["Mantello dei Cieli Tormentati"] = {
55199,
},
["Gladio di Cobalto Resistente"] = {
55200,
},
["Batticarne di Cobalto"] = {
55201,
},
["Spadone di Cobalto Fucinato"] = {
55203,
},
["Ascia da Guerra di Cobalto Dentellata"] = {
55204,
},
["Stiletto di Saronite Mortale"] = {
55206,
},
["Fondi Titanacciaio"] = {
55208,
},
["Fondi Titanio"] = {
55211,
},
["Isteria"] = {
55213,
55975,
201146,
223894,
250505,
292971,
294670,
312677,
456707,
},
["Slavina"] = {
55216,
69455,
74196,
74197,
164919,
164921,
164922,
164923,
165424,
183088,
183092,
183094,
183095,
183100,
207142,
207150,
219542,
219553,
219555,
219559,
219683,
219687,
219689,
219691,
237057,
237059,
237063,
237375,
237376,
257575,
257577,
257578,
258084,
258085,
258086,
258087,
285254,
287565,
287580,
287585,
288262,
288263,
288284,
288742,
375812,
375820,
375821,
386295,
419978,
419980,
419983,
419988,
420124,
},
["Presenza Empia"] = {
55222,
},
["Scansione dell'Archivista"] = {
55224,
},
["Salvataggio Prigioniero Liberato"] = {
55227,
},
["Periodic Proto-Landing B"] = {
55228,
},
["Inizia Approccio B"] = {
55229,
},
["Periodic Proto-Landing C"] = {
55230,
},
["Inizia Approccio C"] = {
55231,
},
["Sangue Vampirico"] = {
55233,
},
["Transizione di Volo"] = {
55238,
},
["Catene Enormi"] = {
55240,
},
["Catene Enormi ME"] = {
55241,
},
["Canale della Catena del Proto-Draco"] = {
55244,
},
["Fendente Turbinante"] = {
55249,
55250,
59824,
59825,
158101,
},
["Towering Horror Knockback, Self Stun"] = {
55251,
},
["Kit di Costruzione per Scartobot"] = {
55252,
55254,
},
["Force Cast Initial Proto-Drake"] = {
55253,
},
["Effetti Critici di Cura Migliorati 3%"] = {
55256,
},
["Despawn Bunny"] = {
55257,
},
["Picchiata dell'Arpia"] = {
55263,
},
["Sguardo Fisso della Morte"] = {
55269,
},
["Proiettile d'Assedio"] = {
55274,
59392,
171605,
171606,
171641,
246826,
246837,
},
["2% del Mana Massimo"] = {
55275,
},
["Bassa Potenza"] = {
55280,
338134,
},
["Toy Plane Cable"] = {
55281,
},
["+1% Indice di Blocco"] = {
55283,
},
["Ariete d'Assedio"] = {
55284,
},
["Autokill Hawk"] = {
55287,
},
["It's All Fun and Games: The Ocular On Death"] = {
55288,
},
["It's All Fun and Games: The Ocular Kill Credit"] = {
55289,
},
["Scaglia Mazza di Ghiaccio"] = {
55290,
},
["Periodic Club Throw"] = {
55291,
},
["Scendi dal Nerodestriero"] = {
55294,
},
["Impatto della Mazza"] = {
55295,
},
["Vino da Tavola"] = {
55296,
205641,
222930,
228114,
235276,
281705,
},
["Polsiere Vendicative"] = {
55298,
},
["Guanti Lunghi Virtuosi"] = {
55300,
},
["Guardamani Foderati dello Spavento"] = {
55301,
},
["Elmo del Comando"] = {
55302,
139002,
139011,
139937,
139939,
139940,
139941,
},
["Gambali Corazzati dello Spavento"] = {
55303,
},
["Gambiere Rinforzate Virtuose"] = {
55304,
},
["Bracciali di Saronite Selvaggi"] = {
55305,
},
["Paraspalle di Saronite Selvaggi"] = {
55306,
},
["Cintura Foderata di Saronite Selvaggia"] = {
55307,
},
["Scarpe di Saronite Selvagge"] = {
55308,
},
["Guanti Lunghi di Saronite Selvaggi"] = {
55309,
},
["Gambali Corazzati di Saronite Selvaggi"] = {
55310,
},
["Usbergo di Saronite Selvaggio"] = {
55311,
},
["Elmo Bicorne di Saronite Selvaggio"] = {
55312,
},
["Fame Vorace"] = {
55316,
331624,
338050,
338078,
342741,
343276,
361923,
361935,
361943,
361951,
363737,
444947,
445017,
445263,
445264,
445265,
445270,
},
["Spazzata Brutale"] = {
55319,
55324,
56586,
1275810,
},
["Scendi dal Rinoceronte"] = {
55325,
},
["+2% Mana"] = {
55337,
},
["Rigenerazione della Terra Bruciata Corroborante"] = {
55341,
},
["2% Aumento Armatura dagli Oggetti"] = {
55344,
},
["Danni Magici Subiti Ridotti del 2%"] = {
55345,
},
["Lenti di Giada Oscura"] = {
55346,
56205,
},
["Assorbimento di Potere"] = {
55349,
57863,
79319,
186244,
186245,
218910,
299104,
299115,
360928,
376706,
376716,
376727,
389056,
389092,
389486,
389490,
454606,
1236189,
1236193,
1236215,
1236811,
},
["Potere Aspirato"] = {
55350,
57864,
71605,
71636,
218561,
218713,
218714,
218715,
368792,
368796,
1249041,
1249044,
},
["Summon Lo'Gosh"] = {
55352,
},
["WotLK Prolgoue - Lo'Gosh Ghost Effect"] = {
55353,
},
["Durata Paura Ridotta del 10%"] = {
55357,
},
["Durata Stordimento Ridotta del 10%"] = {
55358,
},
["Creazione Bava di Ghoul"] = {
55363,
},
["Creazione Copertura Bava di Ghoul"] = {
55364,
},
["Durata Silenziamento Ridotta del 10%"] = {
55366,
},
["Evocazione: Stefan"] = {
55368,
},
["Distruttore di Titanacciaio"] = {
55369,
},
["Spaccaossa di Titanacciaio"] = {
55370,
},
["Guardiano di Titanacciaio"] = {
55371,
},
["Elmo di Titanacciaio Chiodato"] = {
55372,
},
["Elmo di Titanacciaio Temprato"] = {
55373,
},
["Elmo di Titanacciaio Brillante"] = {
55374,
},
["Stivaletti di Titanacciaio Chiodati"] = {
55375,
},
["Stivaletti di Titanacciaio Temprati"] = {
55376,
},
["Stivaletti di Titanacciaio Brillanti"] = {
55377,
},
["Riduzione Rallentamento 10%"] = {
55378,
},
["Rapidità Aria Fulgida"] = {
55379,
55380,
},
["Evocazione: Maestro d'Asce del Figli del Gelo"] = {
55383,
56116,
},
["Diamante Aria Fulgida Scudato"] = {
55384,
},
["Evocazione: Tappa della Persistenza 00"] = {
55385,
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
["Evocazione: Tappa della Persistenza 01"] = {
55391,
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
["Sparizione Stefan"] = {
55406,
},
["Diamante Aria Fulgida Rivitalizzante"] = {
55407,
},
["Navarius CustomSpell01"] = {
55408,
},
["The Shadow Vault: Phase Shift II"] = {
55409,
},
["Clearquests"] = {
55410,
56518,
},
["Clearquest"] = {
55411,
55412,
55413,
},
["Su Voltarus"] = {
55415,
},
["Leggero come una Piuma"] = {
55416,
217228,
},
["Kill Credit Aura"] = {
55418,
88271,
},
["Dardo della Piaga di Vargul"] = {
55419,
},
["Fuoco d'Artificio di Dalaran"] = {
55420,
243501,
},
["Lancio di Gymer"] = {
55421,
},
["Sussurro Cromie"] = {
55423,
60499,
60507,
60508,
},
["Afferrato"] = {
55424,
98169,
205044,
217969,
366082,
430209,
},
["Schianto di Gymer"] = {
55426,
55427,
},
["Ruggito di Gymer"] = {
55429,
},
["Compagno di Gymer"] = {
55430,
},
["Evocazione: Gymer"] = {
55431,
},
["Uccidi Fiori"] = {
55432,
},
["Evocazione: Fiore"] = {
55433,
61818,
130647,
221909,
},
["Zul'drak Invisibility Master (NPC)"] = {
55434,
},
["Zul'drak Invisibility Master (PC)"] = {
55435,
},
["Primer Cavalcatura Morsa Gelida"] = {
55457,
},
["Cavalcatura Morsa Gelida"] = {
55460,
},
["Ping Locazione Fioca"] = {
55465,
},
["Dim Location Periodic"] = {
55466,
},
["Ping Gnoll di Collefreddo"] = {
55468,
},
["Kill Credit Test"] = {
55469,
370263,
371939,
},
["Salto!"] = {
55473,
97442,
97456,
137263,
194864,
194874,
194908,
194934,
194944,
194950,
207917,
207923,
207925,
207926,
365365,
365367,
365375,
367214,
367215,
1236831,
1238951,
1239382,
},
["Cosmetic - Sleep Zzz"] = {
55474,
66111,
84186,
110165,
145953,
171172,
172852,
178450,
222124,
246849,
246865,
257448,
266099,
302892,
308936,
323771,
327881,
330271,
425026,
425028,
425359,
},
["Creazione Giardinetto"] = {
55475,
130648,
},
["Emote Boss Morsa Gelida"] = {
55476,
},
["Emote Boss Morsa Gelida 2"] = {
55477,
},
["Penetrazione Magica Migliorata 9"] = {
55478,
},
["Obbedienza Forzata"] = {
55479,
},
["Collasso della Caverna"] = {
55486,
407708,
407734,
407735,
407738,
407739,
407776,
407777,
407897,
407899,
407900,
},
["Sputo Gelido"] = {
55510,
55511,
57833,
57834,
137733,
137734,
201493,
293055,
392482,
411159,
1262735,
1262739,
1277000,
},
["Richiamo della Terra"] = {
55512,
60207,
89513,
172911,
175827,
175834,
178202,
299393,
348092,
348093,
351840,
351841,
352842,
354575,
354576,
354577,
355064,
},
["Presa di Gymer"] = {
55516,
},
["Schiaccia Ghoul"] = {
55517,
55519,
},
["Catene dell'Obbedienza"] = {
55520,
},
["Carica esplosiva piazzata"] = {
55522,
},
["Scaglia Mazza di Ghiaccio 2"] = {
55524,
},
["Esplosione del Lucchetto di Gymer"] = {
55525,
},
["Viaggio del Rinoceronte"] = {
55526,
},
["Rhino Ride Effect"] = {
55527,
},
["Evocazione: Terrigeno"] = {
55528,
465448,
465449,
466594,
466595,
},
["Esplosione Lucchetto di Gymer"] = {
55529,
},
["Meccanomoto"] = {
55531,
58961,
59100,
60866,
433865,
433875,
},
["Rifinitura Gemme"] = {
55534,
55790,
},
["Rete di Telafredda"] = {
55536,
55898,
},
["Trascendenza Curativa"] = {
55549,
195380,
195381,
373660,
450559,
450560,
},
["Coltello Seghettato"] = {
55550,
},
["Contusione Terrestre"] = {
55563,
180868,
187032,
187035,
188160,
223963,
394765,
394770,
410219,
},
["Versatilità Migliorata 15"] = {
55564,
},
["Potenza Magica Migliorata 15"] = {
55565,
55595,
},
["Colpo Potente"] = {
55567,
58612,
210635,
},
["Evocazione: Gymer (Forza)"] = {
55568,
},
["Esplosione Vargul"] = {
55569,
55571,
},
["Segnale di Brann a sé"] = {
55578,
},
["Trigger Brann Signal"] = {
55579,
},
["Legame del Mana"] = {
55580,
55581,
55582,
},
["WotLK - Frost Wyrm - Shoot Wurm, Rifle"] = {
55586,
},
["Tuskarr Turtle Rider CustomSpell01"] = {
55587,
},
["WotLK - Frost Wyrm - Shoot Wurm, Find Loc, Rifle"] = {
55588,
},
["Brann: Force player to speak 1"] = {
55589,
},
["Brann: Force player to speak 2"] = {
55590,
},
["Pulito"] = {
55592,
330275,
},
["Aura Necrotica"] = {
55593,
199642,
201752,
201753,
214968,
228583,
305621,
},
["Purificazione Magica"] = {
55598,
},
["Assalto Perforante"] = {
55603,
55605,
59022,
59023,
172361,
242376,
},
["Piaga della Morte"] = {
55604,
55645,
72864,
72865,
72867,
72879,
72929,
},
["Inizio Scorta del Minatore Goblin"] = {
55611,
},
["Goblin Miner Quest Ready"] = {
55612,
},
["Goblin Miner Quest Complete"] = {
55616,
},
["Ondata di Mojo"] = {
55626,
58993,
},
["Pozzanghera di Mojo"] = {
55627,
58994,
59451,
459168,
},
["Primo Tenente"] = {
55629,
},
["Ornamento Magico Lucente"] = {
55630,
56008,
},
["Ornamento Magico Brillante"] = {
55631,
56009,
},
["Ornamento Magico Azzurro"] = {
55632,
56010,
},
["Corpo di Pietra"] = {
55633,
},
["Ornamento Magico di Zaffiro"] = {
55634,
56011,
},
["Gymer 50%"] = {
55639,
},
["Rigurgito"] = {
55643,
134385,
147551,
148252,
156411,
180411,
222389,
222390,
237600,
237601,
260200,
264177,
264184,
264185,
264188,
287030,
308927,
308928,
308931,
310969,
313093,
333895,
1276185,
1276193,
1276220,
1278054,
1278055,
1278056,
1296050,
1296058,
1296067,
1296069,
1304491,
},
["Impeto!"] = {
55644,
174785,
174786,
472741,
1258338,
},
["Gymer 15%"] = {
55649,
},
["Molla"] = {
55652,
},
["Dust Cloud Impact (Bigger) Loop"] = {
55653,
},
["Fibbia Eterna"] = {
55655,
55656,
},
["Navarius Kill Credit"] = {
55660,
},
["Algar Kill Credit"] = {
55661,
},
["Thrym Kill Credit"] = {
55662,
},
["Cosmetic - Drunken Intoxication (Visual Only)"] = {
55664,
104186,
},
["Urlo Pietrificante"] = {
55676,
},
["Rimuovi Aura della Caverna Collassante"] = {
55693,
},
["Goblin Teleporter: to K3"] = {
55695,
},
["Cosmetic - Sleep Zzz Breakable"] = {
55701,
78677,
96007,
106562,
120703,
131727,
133131,
140387,
159510,
159689,
185095,
261948,
265075,
273800,
281690,
371465,
381960,
382051,
432356,
1253974,
1301067,
1304131,
},
["Affondo del Cobra"] = {
55703,
59020,
61550,
},
["Estrazione Terra Incantata"] = {
55705,
},
["Scudo Funesto"] = {
55706,
},
["Evocazione: Aereo Controllato a Distanza"] = {
55707,
},
["Visuale Nube della Tempesta"] = {
55708,
},
["Cuore Indebolito"] = {
55711,
},
["Evocazione: Script dell'Aquila"] = {
55712,
},
["Terra Lacerata"] = {
55715,
55800,
61897,
},
["Victorious Challenger Dummy"] = {
55716,
},
["Grinfie della Morte"] = {
55718,
},
["Pet Toy - Pet Grooming Kit - Sparkle Hand (L)"] = {
55731,
},
["Tiro Ghiacciato"] = {
55735,
55736,
},
["Pet Toy - Pet Grooming Kit - Sparkle Hand (R)"] = {
55738,
},
["Pet Toy - Pet Grooming Kit - Sparkle Breath"] = {
55739,
},
["Entrata Spettro del Fuoco"] = {
55745,
},
["Furia d'Argento"] = {
55747,
55748,
},
["Colpo Gelido"] = {
55755,
55756,
},
["Entrata Spettro della Terra"] = {
55759,
},
["Entrata Spettro dell'Acqua"] = {
55760,
},
["Entrata Spettro dell'Aria"] = {
55761,
},
["Balzo di Orinoko"] = {
55762,
55930,
},
["Frantumazione di Tuskarr"] = {
55763,
384530,
},
["Cosmetic - Boulder State"] = {
55766,
},
["Terrigeno - Lancio Macigno"] = {
55770,
},
["Terrigeno - Lancio Macigno (Carica)"] = {
55771,
},
["Terrigeno - Lancio Macigno (Respinta)"] = {
55772,
},
["Fase di Controllo dell'Orda"] = {
55773,
60028,
295832,
},
["Fase di Controllo dell'Alleanza"] = {
55774,
60027,
295830,
},
["Clearquests Aura"] = {
55778,
55781,
56517,
},
["Clearquest Aura"] = {
55779,
55780,
},
["Phase Shift 1: Foote Steppes"] = {
55782,
},
["Phase Shift 2: Foote Steppes"] = {
55783,
},
["Dirottamento Mammut"] = {
55785,
},
["Insegna"] = {
55787,
},
["Drago Cadente"] = {
55788,
},
["Morte Apparente del Drago Cadente"] = {
55795,
},
["Get the Key: Vaelen's Chains - Right Hand"] = {
55796,
},
["Bendaggio Tellurico"] = {
55797,
},
["Morte dell'Addestratore di Cristallo"] = {
55801,
55803,
55805,
},
["Guarigione Completata"] = {
55804,
},
["Aiuto del Terrigeno"] = {
55808,
},
["Attivatore Aiuto del Terrigeno"] = {
55809,
},
["Boss Light Fire Portal State"] = {
55810,
},
["Arpione Fiammeggiante"] = {
55812,
61588,
},
["Morso di Eck"] = {
55813,
},
["Sputo di Eck"] = {
55814,
},
["Balzo di Eck"] = {
55815,
55837,
},
["Eck Berserk"] = {
55816,
},
["Residuo di Eck"] = {
55817,
},
["Summon Iron Golem (Phase 1)"] = {
55819,
},
["Eliminazione del Guardiano"] = {
55820,
},
["Urto Massiccio"] = {
55821,
55826,
71114,
122408,
139262,
164587,
175301,
216480,
253731,
277446,
282676,
286397,
288339,
288344,
298399,
306629,
355050,
373920,
373928,
455877,
1218117,
1290578,
},
["Summon Stormforged Warrior (Phase 1)"] = {
55822,
},
["Force Cast Dispose of Guardian"] = {
55823,
},
["Red Wyrmrest Warden Beam"] = {
55824,
},
["Atterraggio Salto"] = {
55832,
},
["Earthen Spawn Effect"] = {
55833,
},
["Bracciali di Cobalto"] = {
55834,
},
["Guanti Lunghi di Cobalto"] = {
55835,
},
["Catena per Arma di Titanio"] = {
55836,
55839,
},
["Green Wyrmrest Warden Beam"] = {
55838,
},
["Blue Wyrmrest Warden Beam"] = {
55840,
},
["Bronze Wyrmrest Warden Beam"] = {
55841,
},
["Manichino d'Allenamento"] = {
55842,
55843,
},
["End Fight, Garrosh"] = {
55844,
},
["Scintilla di Potenza"] = {
55845,
55849,
55852,
56152,
368429,
368430,
},
["Vortice"] = {
55853,
55873,
55883,
56105,
56237,
56256,
56263,
56264,
56265,
56266,
59666,
59668,
61068,
61071,
61072,
61073,
61074,
61075,
68446,
73040,
78972,
128078,
143309,
143410,
143412,
143413,
143415,
147304,
147305,
147308,
147321,
147515,
161035,
161038,
162432,
162548,
207868,
207871,
208550,
208551,
214183,
214184,
214185,
214239,
261832,
261833,
355901,
363524,
363610,
398870,
1282863,
1282877,
1282879,
1282894,
1284997,
1285008,
},
["Phase Shift 1: Frost Giants"] = {
55857,
},
["Phase Shift 2: Frost Giants"] = {
55858,
},
["Generazione Jormungar"] = {
55859,
},
["Carica dello Zannapiatta"] = {
55860,
},
["Ruota di 360 Gradi (Veloce)"] = {
55861,
},
["Lama del Tuono"] = {
55864,
55866,
},
["Copia del Cataclisma"] = {
55865,
},
["Barba Lercia"] = {
55867,
},
["WotLK - Frost Wyrm - Frost Blast Frost Ground"] = {
55868,
},
["Globo Fiammeggiante"] = {
55872,
239253,
239254,
239256,
244856,
250723,
250746,
250754,
250760,
},
["Trigger Captive Mechagnome Signal"] = {
55874,
},
["Segnale del Meccanognomo Prigioniero"] = {
55875,
},
["Contaminazione Pestilenziale"] = {
55876,
},
["Mercante - Lancio Sacco Aperto in Alto"] = {
55877,
},
["Mercante - Lancio Sacco Chiuso"] = {
55880,
},
["Globo delle Tempeste"] = {
55882,
},
["Globo del Fulmine"] = {
55885,
},
["Globo d'Acqua"] = {
55888,
171102,
171106,
225183,
228975,
228977,
},
["Globo del Gelo"] = {
55889,
253649,
253650,
253690,
253697,
288617,
288618,
288619,
288629,
288647,
288651,
},
["Mercante - Lancio - Richiesta - Sacco Chiuso"] = {
55890,
},
["Flame Sphere Spawn Effect"] = {
55891,
},
["Mercante - Lancio - Richiesta - Sacco Aperto in Alto"] = {
55894,
},
["Evocazione: Sfera di Fiamme"] = {
55895,
55931,
59511,
59512,
},
["Rotolo di Telafredda"] = {
55899,
},
["Rotolo di Telafredda Infusa"] = {
55900,
},
["Gambiere di Tessuto del Crepuscolo"] = {
55901,
},
["Spallacci del Freddo Intrecciato"] = {
55902,
},
["Tonaca del Freddo Intrecciato"] = {
55903,
},
["Guanti del Freddo Intrecciato"] = {
55904,
},
["Stivali del Freddo Intrecciato"] = {
55906,
},
["Copricapo del Freddo Intrecciato"] = {
55907,
},
["Cintura del Freddo Intrecciato"] = {
55908,
},
["Spallacci del Freddo Intrecciato Mistici"] = {
55910,
},
["Tonaca del Freddo Intrecciato Mistica"] = {
55911,
},
["Detonazione d'Aria"] = {
55912,
75079,
81181,
83492,
},
["Bracciali Leggeri del Freddo Intrecciato Mistici"] = {
55913,
},
["Cintura di Tessuto del Crepuscolo"] = {
55914,
},
["Ondata di Magma"] = {
55916,
83018,
166988,
200404,
200418,
209947,
217090,
345454,
358747,
373742,
373756,
373762,
373767,
400950,
462987,
462988,
463057,
463145,
},
["Copricapo di Tessuto del Crepuscolo"] = {
55919,
},
["Bracciali Leggeri di Tessuto del Crepuscolo"] = {
55920,
},
["Tonaca di Tessuto del Crepuscolo"] = {
55921,
},
["Guanti di Tessuto del Crepuscolo"] = {
55922,
},
["Spallacci di Tessuto del Crepuscolo"] = {
55923,
},
["Stivali di Tessuto del Crepuscolo"] = {
55924,
},
["Gambiere di Tessuto del Crepuscolo Nero"] = {
55925,
},
["Sfera di Fiamme Periodica"] = {
55926,
59508,
},
["Raggio della Bruciatura"] = {
55927,
57748,
58938,
59509,
},
["Visuale Sfera di Fiamme"] = {
55928,
},
["Mercante - Lancio Sacco - Ricevuto"] = {
55932,
},
["Say your line!"] = {
55933,
},
["Fuoco di Valkyrion"] = {
55934,
},
["Yell your line!"] = {
55935,
},
["Aroma di Pesce"] = {
55937,
457450,
457452,
},
["Pinguini Affamati"] = {
55938,
},
["Clear your line!"] = {
55939,
},
["Tonaca di Tessuto del Crepuscolo Nero"] = {
55941,
},
["Evocazione: Aquila da Battaglia"] = {
55942,
},
["Bracciali Leggeri di Tessuto del Crepuscolo Nero"] = {
55943,
},
["Spettatore - Aura Saluto"] = {
55944,
},
["Spettatore - Attivatore Saluto"] = {
55945,
},
["Richiamo di Baffo"] = {
55946,
455029,
},
["Flame Sphere Death Effect"] = {
55947,
},
["Visuale Portale (Chiuso)"] = {
55949,
},
["Pressione Oculare"] = {
55951,
55955,
82766,
83863,
86068,
90913,
115007,
116543,
117507,
120471,
183651,
183672,
185093,
258208,
},
["Phase Shift 3: Fjorn's Anvil"] = {
55952,
},
["Reazione ai Figli di Hodir"] = {
55953,
},
["Cavalca Snorri"] = {
55957,
},
["Abbraccio del Vampiro"] = {
55959,
59513,
},
["Guida Snorri"] = {
55962,
},
["Canale della Catena di Veranus"] = {
55963,
},
["Volo dell'Aquila"] = {
55971,
},
["Deviazione Magica"] = {
55976,
63077,
63089,
},
["Assalto al Cuore"] = {
55978,
79885,
165760,
206930,
222418,
228645,
270133,
270151,
282134,
282611,
282613,
282618,
282625,
282629,
290534,
316575,
317090,
328287,
445504,
460501,
},
["Barrito del Mammut"] = {
55981,
},
["Riposa in Pace"] = {
55983,
103897,
},
["Evocazione: Spirito di Gigante del Gelo"] = {
55986,
},
["Palla di Fuoco Avvolgente"] = {
55987,
55988,
},
["Particelle Spiritiche (Cadavere)"] = {
55989,
},
["Evocazione: Spirito di Nano del Gelo"] = {
55991,
},
["Evocazione: Spirito di Nano del Gelo 01"] = {
55992,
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
["Mantello della Luna"] = {
56014,
},
["Mantello degli Spiriti Congelati"] = {
56015,
},
["Mantello del Fuoco Fatuo"] = {
56016,
59817,
},
["Mantello di Mortegelida"] = {
56017,
59841,
},
["Cappello del Destino Invernale"] = {
56018,
},
["Stivali Setosi di Scheggiafredda"] = {
56019,
},
["Cinta Congelata"] = {
56020,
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
["Gambiere del Freddo Intrecciato"] = {
56030,
},
["Bracciali Leggeri del Freddo Intrecciato"] = {
56031,
},
["Ornamento Magico del Maestro"] = {
56034,
75154,
125496,
},
["Dardo della Piaga"] = {
56038,
1277184,
},
["Ornamento Magico Consacrato"] = {
56039,
75155,
125497,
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
["Raggio del Portale"] = {
56046,
160020,
192578,
194560,
},
["Portale Casuale"] = {
56047,
},
["Occhio di Drago Ardito"] = {
56049,
},
["Summon Iron Warrior (Phase 1)"] = {
56050,
},
["Summon Iron Caster (Phase 1)"] = {
56051,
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
["Savage Ledge: See Instructor Hroegar's Invisibility"] = {
56057,
},
["Get the Key: Instructor Hroegar's Invisibility"] = {
56058,
},
["Spettatore - Attivatore Richiesta Cibo"] = {
56059,
},
["Spettatore - Aura Richiesta Cibo"] = {
56060,
},
["Zoccolata Tonante"] = {
56062,
118973,
392406,
455028,
},
["Spettatore - Parlato"] = {
56066,
63812,
63813,
},
["Evocazione: Drago Rosso Amico"] = {
56070,
58846,
},
["Cavalca Drago Rosso Amico"] = {
56071,
56072,
},
["Evocazione: Scarti Infuocati"] = {
56073,
},
["Visuale Sfera"] = {
56075,
56102,
},
["Occhio di Drago Mistico"] = {
56079,
},
["Evocazione: Nikita"] = {
56080,
},
["Occhio di Drago Preciso"] = {
56081,
},
["Evocazione: Billie"] = {
56082,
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
["Cosmetic - Parachute"] = {
56093,
74401,
76403,
131372,
141430,
371726,
},
["Mercante - Aura Strillo"] = {
56094,
},
["Mercante - Attivatore Strillo"] = {
56096,
},
["Caduta Sospesa"] = {
56100,
56157,
60425,
255001,
},
["Evocazione: Scarto di Ferro Congelato"] = {
56101,
},
["Morso del Worg"] = {
56114,
},
["End Fight, Thrall is wounded"] = {
56115,
},
["End Fight, Thrall"] = {
56117,
},
["Fumo Infuocato"] = {
56118,
},
["Evocazione: Brulicatori"] = {
56119,
},
["Evocazione: Sciame Guardiano"] = {
56120,
},
["Lepre di Rubino"] = {
56121,
},
["Mercante - Lancio Sacco Aperto a Personaggio"] = {
56122,
},
["Mercante - Lancio Sacco a Personaggio - Crea Popcorn"] = {
56123,
},
["Mercante - Lancio Sacco a Personaggio - Crea Noccioline"] = {
56125,
},
["Mercante - Lancio Sacco Chiuso a Personaggio"] = {
56127,
},
["Ale - Drink Tracker"] = {
56128,
},
["Eccesso del Bevitore"] = {
56129,
},
["Piaga della Stirpe"] = {
56130,
59467,
341959,
},
["Reazione Forzata Orsoguerra"] = {
56132,
56351,
},
["Visuale Sacrificio"] = {
56133,
},
["Salta dall'Uovo"] = {
56134,
},
["Frost Nova Effect"] = {
56135,
},
["Caviglia Distorta"] = {
56138,
},
["Mercante - Lancio Birra a Personaggio - Crea Birra"] = {
56139,
},
["Evocazione: Scintilla di Potenza"] = {
56140,
56142,
},
["Mercante - Lancio Birra a Personaggio - Lancio"] = {
56141,
},
["Vomito Acido"] = {
56143,
66818,
66819,
166381,
166382,
275966,
291380,
},
["Mercante - Lancio Birra a Personaggio - Controllo"] = {
56144,
},
["Ossa Indolenzite"] = {
56147,
},
["Raggio del Sacrificio"] = {
56150,
},
["Aura Guardiana"] = {
56151,
56153,
66160,
},
["Begin Armor Test"] = {
56173,
},
["Serpente Crepuscolare"] = {
56184,
},
["Force Cast Begin Armor Test"] = {
56185,
},
["Gufo di Zaffiro"] = {
56186,
56187,
},
["Cinghiale di Smeraldo"] = {
56188,
},
["Utilizzo Corno da Guerra"] = {
56189,
282610,
},
["Lenti di Cristallo d'Ombra"] = {
56190,
56206,
},
["Lenti di Giada d'Ombra"] = {
56191,
56208,
},
["Apertura Gabbia Jotunheim"] = {
56192,
},
["Vera con Sanguinite"] = {
56193,
},
["Anello della Roccia del Sole"] = {
56194,
},
["Pendente di Giada a Pugnale"] = {
56195,
},
["Collana del Sole Insanguinato"] = {
56196,
},
["Anello con Sigillo Onirico"] = {
56197,
},
["Gadgetzan Teleport"] = {
56198,
},
["Statuetta - Lepre di Rubino"] = {
56199,
},
["Toro Infuriato"] = {
56200,
},
["Statuetta - Serpente Crepuscolare"] = {
56201,
},
["Statuetta - Gufo di Zaffiro"] = {
56202,
},
["Statuetta - Cinghiale di Smeraldo"] = {
56203,
},
["Ebon Blade Prisoners: Summon Ebon Blade Knight - Human)"] = {
56207,
},
["Ebon Blade Prisoners: Summon Ebon Blade Knight - Night Elf)"] = {
56209,
},
["Ebon Blade Prisoners: Summon Ebon Blade Knight - Orc)"] = {
56212,
},
["Ebon Blade Prisoners: Summon Ebon Blade Knight - Troll)"] = {
56214,
},
["Dono dell'Alfiere"] = {
56219,
},
["Canale di Valduran"] = {
56220,
},
["Comando Oscuro"] = {
56222,
75823,
172962,
222409,
327528,
355492,
},
["Corda Telata"] = {
56223,
372137,
398274,
398895,
401024,
434868,
438871,
},
["Evocazione: Punto di Respinta"] = {
56225,
},
["Estrazione Occhi"] = {
56227,
},
["Creazione Occhi Forgiati dal Fuoco"] = {
56230,
},
["Daga di Titanacciaio"] = {
56234,
},
["Creazione Fetta di Torta al Cioccolato"] = {
56236,
},
["Inorridimento"] = {
56244,
},
["Torta Celebrativa al Cioccolato"] = {
56245,
},
["Glifo - Vilguardia"] = {
56246,
57263,
},
["Vehicle Exit Dummy - LAB"] = {
56252,
},
["End Fight, Thrall recovers"] = {
56253,
},
["Creazione Fetta di Torta Deliziosa"] = {
56254,
},
["Torta Deliziosa"] = {
56255,
},
["Creazione Fetta di Torta ai Mirtilli"] = {
56260,
},
["Grossa Torta ai Mirtilli"] = {
56261,
},
["AV Quest Invis Type A"] = {
56267,
56269,
},
["Tunnel Spaziotemporale: Meccania"] = {
56273,
},
["Bomba di Spaccaroccia"] = {
56275,
},
["Leggi Annuncio"] = {
56278,
},
["Mazza Ferrata di Saronite della Giustizia"] = {
56280,
},
["Vilguardia"] = {
56285,
},
["Thrall's Big Hit, Lightning Bolt"] = {
56287,
},
["Thrall's Big Hit, Lightning Bolt, Summon"] = {
56300,
},
["Hodir's Helm Bunny: Invisibility"] = {
56304,
},
["See Quest Invisibility 1 (Ice Spike Bunny)"] = {
56305,
},
["Giuramento Infranto"] = {
56310,
1272327,
1272338,
1272355,
1272365,
1272382,
1272430,
1272431,
1272434,
1272779,
1272789,
},
["Apprendi Tunnel Spaziotemporale: Meccania"] = {
56311,
},
["Visuale Raggio"] = {
56312,
60342,
124978,
},
["Evocazione: Worg del Gelo Etereo"] = {
56313,
},
["Spiriti Affini"] = {
56315,
88680,
312946,
326434,
326967,
327097,
},
["Sparksocket AA: Positive Response"] = {
56320,
},
["Evocazione: Infiltrato"] = {
56325,
},
["Visuale Fulmini Casuali"] = {
56327,
64785,
},
["Say your line! Post Attack"] = {
56329,
},
["Flagello del Ferro"] = {
56330,
},
["Egg Open Visual"] = {
56335,
},
["Balza sulla Piattaforma"] = {
56346,
56347,
},
["Manciata di Viti di Cobalto"] = {
56349,
},
["Bomba di Saronite"] = {
56350,
61766,
},
["Pugno della Tempesta"] = {
56352,
},
["Chiodatura di Titanio per Scudo"] = {
56353,
56355,
56357,
},
["Rivestimento di Lanadura"] = {
56356,
},
["Scissione di Ghiaccio"] = {
56377,
},
["Evocazione: Disco"] = {
56378,
},
["Raggio della Catena della Lancia"] = {
56379,
},
["Glifo - Animalmorfosi"] = {
56382,
56986,
},
["Momentum Arcano"] = {
56384,
232062,
232063,
},
["Bomba delle Profondità Dimenticate"] = {
56385,
},
["WMO Rebuild Test"] = {
56389,
},
["Penetrazione Magica Migliorata 24"] = {
56390,
},
["Penetrazione Magica Migliorata 26"] = {
56391,
},
["Penetrazione Magica Migliorata 34"] = {
56392,
},
["Nutrimento Aquila Crestavento"] = {
56393,
},
["Penetrazione Magica Migliorata 36"] = {
56394,
},
["Penetrazione Magica Migliorata 48"] = {
56395,
},
["Penetrazione Magica Migliorata 53"] = {
56396,
},
["Penetrazione Magica Migliorata 61"] = {
56398,
},
["Penetrazione Magica Migliorata 68"] = {
56399,
},
["Scudo Muraglia di Titanacciaio"] = {
56400,
},
["Impedisci Uso della Cavalcatura"] = {
56401,
},
["Urto Schiacciante"] = {
56402,
393876,
},
["Iniettore Runico di Mana"] = {
56403,
67490,
},
["Fumogeno Sorprendente"] = {
56404,
},
["Muro di Tela Nerubiano"] = {
56406,
},
["Richiamo dei Terrigeni"] = {
56409,
},
["Fede Cieca"] = {
56410,
307411,
307419,
314416,
314418,
314437,
355893,
355894,
356070,
364828,
},
["Forcecast Summon Scripted Eagle"] = {
56411,
},
["Emerge From Snow"] = {
56418,
},
["Immersione Nerubiana"] = {
56422,
},
["Evocazione: Crociato Immobilizzato"] = {
56423,
},
["Evocazione: Bomba Arcana"] = {
56429,
176471,
},
["Sovraccarico Arcano"] = {
56432,
56435,
56438,
88183,
88185,
90520,
91879,
110004,
138715,
138716,
221131,
221132,
222215,
222216,
388284,
388288,
388291,
404634,
404636,
404651,
404667,
404673,
409022,
470010,
470012,
470014,
470020,
470059,
1220497,
1220511,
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
["City Attacks Defender onSpawn"] = {
56433,
},
["Become Stormwind Harbor Defender"] = {
56434,
},
["Summon Stormwind Harbor Defender"] = {
56437,
},
["Harbor Defender onDismount"] = {
56440,
},
["Request Stormwind Harbor Defender"] = {
56442,
},
["Stormwind Harbor Defender, Shield Bash"] = {
56447,
},
["Lancio Tuonmartello"] = {
56448,
60930,
87997,
87998,
89705,
90145,
185574,
185575,
185739,
190218,
224004,
},
["Resilienza PvP Migliorata 100"] = {
56449,
56450,
56509,
},
["Phase Me"] = {
56452,
},
["Dardo d'Assedio Congelato"] = {
56454,
57534,
57650,
57666,
57667,
},
["Piccomartello"] = {
56459,
},
["Bomba a Frammentazione di Cobalto"] = {
56460,
67769,
67890,
},
["Piccolama"] = {
56461,
},
["Coltellino Multiuso degli Gnomi"] = {
56462,
},
["Condensatore Sovraccaricato"] = {
56464,
422368,
422380,
},
["Visori Meccanici Nevosi"] = {
56465,
61481,
61482,
61483,
},
["Amplificatore Sonico"] = {
56466,
188262,
},
["Generatore Frastuonico"] = {
56467,
},
["Scatola di Bombe"] = {
56468,
447374,
},
["Tubo di Freddacciaio"] = {
56471,
},
["Occhiali a Raggi X Gnomeschi"] = {
56473,
},
["Kit per Iniettore di Cure"] = {
56476,
},
["Kit per Iniettore di Mana"] = {
56477,
},
["Cannone Armato da Combattimento"] = {
56479,
},
["Visori di Titanio Corazzati"] = {
56480,
},
["Visori Spettrometrici"] = {
56481,
},
["Visori di Titanio Energizzati"] = {
56483,
},
["Visori Liquificatori"] = {
56484,
},
["Visori Luceverde"] = {
56486,
},
["Visori Elettrofluidi"] = {
56487,
},
["Carica Esplosiva del Riscaldamento Globale"] = {
56488,
56514,
61765,
},
["Cavalca Jormungar Domato"] = {
56493,
},
["Scintilla dell'Elmo"] = {
56494,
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
["Impeto di Potere"] = {
56505,
56548,
57407,
60936,
60939,
71601,
71644,
215414,
382628,
385026,
394875,
400474,
400475,
},
["Helm Sparkle, Large"] = {
56507,
},
["Evocazione: Banca Dati Mobile"] = {
56510,
},
["Towers of Certain Doom: Tower Bunny Smoke Flare Effect"] = {
56511,
},
["Submerged State Aura"] = {
56512,
96725,
},
["Assalto di Jormungar"] = {
56513,
},
["Evocazione: Crociato Liberato"] = {
56515,
56516,
},
["Elisir del Sangue Magico Vigoroso"] = {
56519,
},
["Benedizione del Vigore"] = {
56520,
79977,
93744,
133535,
165747,
329096,
1286273,
},
["Benedizione della Saggezza"] = {
56521,
175365,
266502,
},
["Scansione Dati"] = {
56523,
},
["Benedizione dei Re"] = {
56525,
58054,
72043,
79968,
165713,
189928,
211283,
237400,
242740,
332083,
351292,
},
["Phase Shift (Iron Colossus Battle)"] = {
56526,
},
["Attributi Maggiori"] = {
56529,
},
["Perla Incantata"] = {
56530,
},
["Lacrima Incantata"] = {
56531,
},
["Temple of Invention Kill Credit"] = {
56532,
},
["Temple of Winter Kill Credit"] = {
56533,
},
["Temple of Life Kill Credit"] = {
56534,
},
["Temple of Order Kill Credit"] = {
56535,
},
["Forza Incantesimo Cavalca Jormungar Domato"] = {
56537,
},
["Evocazione: Jokkum"] = {
56541,
},
["Wretched! IsIn Fog Checker"] = {
56543,
},
["Jokkum Kill Credit"] = {
56545,
},
["Bracciali di Saronite Preziosi"] = {
56549,
},
["Paraspalle di Saronite Preziosi"] = {
56550,
},
["Cintura Foderata di Saronite Preziosa"] = {
56551,
},
["Scarpe di Saronite Preziose"] = {
56552,
},
["Guanti Lunghi di Saronite Preziosi"] = {
56553,
},
["Gambali Corazzati di Saronite Preziosi"] = {
56554,
},
["Usbergo di Saronite Prezioso"] = {
56555,
},
["Elmo Bicorne di Saronite Prezioso"] = {
56556,
},
["Forcecast Phase Shift 2: Foote Steppes"] = {
56557,
},
["Evocazione: Macchina Volante"] = {
56558,
196793,
196794,
},
["Lamento Richiamante"] = {
56560,
322777,
},
["Taglio del Costato d'Orso"] = {
56562,
},
["Sparizione Maestro d'Asce dei Figli del Gelo"] = {
56563,
},
["Forcecast Summon Frostborn Axemaster"] = {
56564,
},
["Costato d'Orso Principale"] = {
56565,
},
["Creazione Costato d'Orso"] = {
56566,
},
["Cooling Breath"] = {
56567,
56568,
},
["Costato d'Orso Fallisce"] = {
56569,
},
["Arpione a Ripetizione"] = {
56570,
56578,
},
["Aura Oscura"] = {
56572,
},
["Esca di Jorcuttar"] = {
56573,
},
["Visori Ghiacciferi"] = {
56574,
},
["Costruzione Demolitore"] = {
56575,
},
["Uova di Quaglia Selvatica"] = {
56576,
},
["Evocazione: Costato"] = {
56577,
},
["Veleno Colloso"] = {
56580,
59108,
},
["Vedi Brann Barbabronzea"] = {
56582,
},
["Tossine Combinate"] = {
56583,
56584,
},
["Riserva d'Energia"] = {
56585,
},
["Animalmorfosi"] = {
56599,
},
["Cavalca Jokkum"] = {
56606,
},
["Flying Machine Dummy"] = {
56607,
},
["Richiamato"] = {
56608,
335477,
1247019,
},
["Player Cast Jokkum Summon"] = {
56609,
},
["Cambio Fase di Controllo della Fabbrica dell'Alleanza"] = {
56617,
},
["Cambio Fase di Controllo della Fabbrica dell'Orda"] = {
56618,
},
["Fiamme Ribollenti"] = {
56620,
56647,
56657,
405355,
417953,
437721,
437733,
453909,
453989,
454318,
454319,
},
["Globo del Tuono"] = {
56621,
56622,
},
["Ragnatele Ingarbugliate"] = {
56632,
217952,
217982,
217983,
},
["Tiro Stabilizzato"] = {
56641,
65867,
77443,
80015,
128957,
131991,
132031,
153677,
177113,
190115,
294572,
295324,
295325,
414634,
},
["Fendente Triplo"] = {
56643,
56645,
203195,
279459,
},
["Fungo Potente"] = {
56648,
},
["Evocazione: Veranus e Thorim"] = {
56649,
},
["Player Cast Veranus Summon"] = {
56650,
},
["Flying Machine Jump Trigger"] = {
56652,
},
["Flying Machine Jump Periodic"] = {
56655,
},
["Build Demolisher (Force)"] = {
56659,
},
["Rivela Krolmir"] = {
56660,
},
["Costruzione Macchina d'Assedio"] = {
56661,
61408,
},
["Build Siege Vehicle (Force)"] = {
56662,
61409,
},
["Costruzione Catapulta"] = {
56663,
},
["Build Catapult (Force)"] = {
56664,
},
["Costruzione Aereo da Caccia"] = {
56665,
},
["Build Fighter Jet (Force)"] = {
56666,
},
["Costruzione Bombardiere"] = {
56667,
},
["Build Bomber (Force)"] = {
56668,
},
["Costruzione Segatronchi"] = {
56669,
},
["Build Shredder (Force)"] = {
56670,
},
["Utilizzo Lancia"] = {
56671,
},
["Player Mount Wyrm"] = {
56672,
},
["Combatti Dragone"] = {
56673,
60863,
},
["Evocazione: Brann Barbabronzea"] = {
56675,
94575,
191561,
226782,
},
["Evocazione: Yorg Cuortonante"] = {
56676,
},
["Respinta di Loken"] = {
56677,
},
["Comando Artiglio dei Cieli d'Argento"] = {
56678,
},
["Chiamata dell'Artiglio dei Cieli d'Argento"] = {
56679,
56922,
},
["Riunione di Barbabronzea 1"] = {
56680,
},
["Campione d'Argento"] = {
56681,
57819,
},
["Volo dell'Artiglio dei Cieli d'Argento"] = {
56682,
},
["Recupero Crociato Catturato"] = {
56683,
},
["Scarica Crociato Catturato"] = {
56684,
},
["CSA Dummy Effect 1"] = {
56685,
},
["Blocco Temporale"] = {
56686,
56691,
56693,
101592,
101593,
147813,
147841,
203957,
232636,
375500,
375604,
375616,
417866,
419163,
424609,
},
["Respinta di Thorim"] = {
56688,
},
["Presa"] = {
56689,
62707,
62708,
62711,
62712,
63535,
64552,
74633,
122415,
151098,
151100,
153731,
153733,
153736,
153739,
181356,
217970,
224108,
234703,
234704,
242675,
242676,
246598,
251346,
258124,
258125,
259037,
259038,
261509,
261512,
268781,
281472,
316448,
335962,
342440,
342441,
342442,
342443,
346808,
357070,
361898,
366681,
374588,
387987,
387988,
387990,
387992,
400672,
403009,
436968,
437491,
437581,
437653,
437732,
437810,
438131,
446073,
446075,
468963,
468964,
1270563,
1270824,
1281793,
1282839,
1296150,
},
["Colpo di Lancia"] = {
56690,
120775,
269096,
294326,
294327,
},
["Fauci della Morte"] = {
56692,
60864,
151182,
},
["Martello di Thorim"] = {
56695,
62911,
62912,
},
["Loken - Defeat Thorim"] = {
56696,
},
["Evocazione: Magni Barbabronzea"] = {
56697,
199587,
},
["Controlli Nergeld"] = {
56699,
},
["Wyrm Kill Credit"] = {
56703,
},
["Schiva Artigli"] = {
56704,
},
["Spalanca Fauci"] = {
56706,
},
["Aura della Speranza Perduta"] = {
56709,
56710,
61459,
61460,
},
["Canalizzazione Immagine"] = {
56711,
56713,
},
["Saccheggia Salute"] = {
56715,
59114,
},
["Venti Ghiacciati"] = {
56716,
},
["Visuale Canale"] = {
56717,
},
["CSA Dummy Effect 2"] = {
56718,
},
["CSA Dummy Effect 3"] = {
56719,
},
["CSA Dummy Effect 4"] = {
56720,
},
["CSA Dummy Effect 5"] = {
56721,
},
["Riunione di Barbabronzea 2"] = {
56722,
},
["Riunione di Barbabronzea 3"] = {
56723,
},
["Riunione di Barbabronzea 4"] = {
56724,
},
["Riunione di Barbabronzea 5"] = {
56725,
},
["Tele Nerubiane"] = {
56726,
},
["Dente di Arngrim"] = {
56727,
},
["Sguardo nel Buio"] = {
56728,
},
["Balzo Furioso"] = {
56729,
305966,
},
["Controincantesimo Oscuro"] = {
56730,
59111,
},
["Disembodied Jormungar Kill Credit"] = {
56731,
},
["Evocazione: Arngrim"] = {
56732,
},
["Forcecast Bronzebeard Reunion"] = {
56734,
},
["Ping Jormungar"] = {
56738,
},
["Visuale Fungo Potente"] = {
56740,
},
["Visuale Fungo Velenoso"] = {
56741,
61566,
},
["Riunione di Barbabronzea Completa"] = {
56742,
},
["Drink Alcohol"] = {
56745,
58952,
91292,
},
["Ruggito"] = {
56748,
66736,
140459,
172025,
188832,
226056,
286046,
286056,
286318,
288769,
338366,
374631,
454610,
454611,
454612,
466500,
470778,
1214669,
1231044,
1231939,
1231940,
1231941,
1231942,
1240905,
1242637,
1264632,
1267112,
1311659,
},
["Chiamata del Flagello"] = {
56749,
},
["Raccolta Neve"] = {
56750,
289405,
289408,
289411,
},
["Sveglia Snorri"] = {
56752,
},
["Kill Credit, Seething Revenant"] = {
56754,
},
["KC toTarget Master"] = {
56755,
},
["Dormi in Piedi"] = {
56756,
},
["Incantesimo Casuale del Sonno di Knut"] = {
56757,
},
["Knut Sleep Periodic"] = {
56758,
},
["Mordi Knut"] = {
56759,
},
["Trigger Swiftspear Signal"] = {
56760,
},
["Segnale di Freccia Lesta"] = {
56761,
},
["Chieftain's Totem State"] = {
56762,
},
["Chiudi Fenditura"] = {
56763,
333605,
},
["Close Rift Periodic"] = {
56764,
},
["Venti Lamentosi"] = {
56766,
56767,
83066,
83089,
83094,
83566,
329526,
},
["Quest Invis Tier 1"] = {
56768,
},
["Frenesia Rossa"] = {
56769,
},
["Wailing Winds Beam"] = {
56770,
},
["Individua Invisibilità Tier 1"] = {
56771,
56780,
},
["Individua Invisibilità Tier 2"] = {
56772,
},
["Individua Invisibilità Tier 3"] = {
56773,
},
["Individua Invisibilità Tier 4"] = {
56774,
},
["Invisibilità Missione Tier 1"] = {
56779,
},
["Wretched, Infect."] = {
56781,
},
["Aura Principale dell'Area di Dun Niffelem"] = {
56782,
},
["Quest Invis Tier 4"] = {
56783,
},
["Summon Disturbed Ancestor"] = {
56784,
},
["ZP - You're a ...! (NPC) Death Scene, Spawn-in"] = {
56787,
},
["Posizionamento Uova"] = {
56788,
},
["Evocazione: Arpione"] = {
56789,
295404,
},
["Creazione Arpione"] = {
56790,
389030,
},
["Valida Macchina Volante di Zak"] = {
56791,
},
["Macchina Volante di Zak"] = {
56792,
},
["Matriarca Gelafauci Bardata"] = {
56795,
},
["Periodo Temporale Corretto"] = {
56796,
},
["Periodo Temporale Sbagliato"] = {
56797,
},
["Individuazione"] = {
56814,
130315,
134637,
150428,
155182,
160080,
168805,
210108,
221846,
256977,
376345,
401077,
1261946,
},
["Per Aeronave Corona di Ghiaccio (A) - Evocazione: Veicolo"] = {
56839,
},
["Per Corona di Ghiaccio - Aeronave (A) - Aura - Avvicinamento"] = {
56852,
},
["Evocazione: Veicolo a Razzo"] = {
56859,
56899,
},
["Burrasca"] = {
56861,
56907,
171398,
177460,
183274,
183277,
183290,
183292,
269926,
382171,
383944,
383951,
452221,
},
["Diventa Zoccolo Tempestoso"] = {
56863,
},
["Stato di Emersione"] = {
56864,
},
["Per Corona di Ghiaccio - Aeronave (A) - Aura - Attivatore Avvicinamento"] = {
56865,
},
["Colonna della Tempesta"] = {
56868,
},
["Lascia il Corno della Furia Elementale"] = {
56890,
56892,
},
["Corno della Furia Elementale"] = {
56893,
},
["Evocazione: Indovina di Lunacupa"] = {
56894,
},
["Assalto del Rinoceronte"] = {
56896,
},
["Chiamata della Tempesta"] = {
56897,
134060,
190863,
190865,
190881,
266977,
266978,
278582,
285259,
289593,
289594,
289595,
377167,
377183,
392382,
},
["Potere del Martello della Tradizione"] = {
56900,
},
["Vittoria a Lungoinverno"] = {
56902,
},
["Per Corona di Ghiaccio - Personaggio (A) - Aura - Scendi"] = {
56904,
},
["Per Corona di Ghiaccio - Personaggio - Aura (A) - Attivatore Discesa"] = {
56905,
},
["Scion of Storm Beam"] = {
56906,
},
["CSA Dummy Effect Self"] = {
56913,
},
["Pirofolata"] = {
56916,
57557,
58903,
58907,
},
["Per Aeronave Corona di Ghiaccio - Teletrasporto per l'Aeronave (A)"] = {
56917,
},
["Per Corona di Ghiaccio - Aura - Risposta Avvicinamento"] = {
56918,
},
["Per Corona di Ghiaccio - Aura - Risposta Discesa"] = {
56921,
},
["Cancella Comando dell'Artiglio dei Cieli d'Argento"] = {
56923,
},
["Tentacoli del Gelo"] = {
56925,
},
["Thorim Story Kill Credit"] = {
56940,
},
["Assistito alla resa dei conti"] = {
56941,
},
["Glifo - Orca"] = {
56948,
},
["Glifo - Stelle"] = {
56965,
114301,
},
["Glifo - Gran Destriero Sacro"] = {
57032,
89401,
126666,
},
["Sparizione Segnale per Hemet"] = {
57042,
},
["Reazione Forzata Incontro di Hyld"] = {
57048,
},
["Forcecast Summon Battle Eagle"] = {
57049,
},
["Mini"] = {
57055,
},
["Prevenzione di Torvald"] = {
57057,
},
["Attrazione Arcana"] = {
57063,
},
["Impresa della Respinta delle Mine"] = {
57064,
},
["Cosmetic - Fire Beam Mammoth"] = {
57068,
},
["Cosmetic - Fire Beam Snake"] = {
57071,
},
["Cosmetic - Fire Beam Elemental"] = {
57072,
},
["Raffica di Dardi Venefici"] = {
57088,
136587,
147713,
},
["Ragnatela Malvagia"] = {
57089,
},
["Rivivificazione"] = {
57090,
228171,
},
["Aura dell'Impresa della Respinta delle Mine"] = {
57099,
},
["Scudo di Fiamme"] = {
57108,
75563,
75926,
99687,
99691,
100060,
131666,
169665,
395610,
397387,
470643,
},
["Spira Malvagia"] = {
57118,
},
["Scarica di Vita"] = {
57143,
277667,
278564,
286276,
287472,
399226,
399230,
},
["Glifo - Geist"] = {
57209,
58640,
},
["Glifo - Legione dei Morti"] = {
57224,
58642,
},
["Rimozione Potenza Fungina"] = {
57283,
},
["Occhi Infranti"] = {
57290,
},
["Point"] = {
57305,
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
["Test Attivatore"] = {
57323,
},
["Corno Invernale"] = {
57330,
79891,
165762,
224678,
362079,
1229709,
1230243,
},
["Carta di Lunacupa: Superiorità"] = {
57345,
},
["Recupero"] = {
57347,
57380,
125367,
125368,
134070,
175024,
189687,
195028,
215656,
234399,
250958,
259224,
259368,
260491,
265502,
272614,
272686,
284151,
298674,
303591,
307315,
312459,
328421,
329453,
338026,
346221,
352820,
360115,
360204,
360205,
360208,
360965,
361580,
362052,
362453,
362456,
364966,
365970,
365973,
365974,
368684,
368691,
368692,
378146,
390752,
412642,
413961,
420034,
422993,
423164,
440976,
441032,
441033,
468749,
471432,
471433,
471438,
1228148,
1236722,
1238220,
1238222,
1238223,
1238224,
1238225,
1238226,
1254960,
1255183,
1255184,
1261420,
1282865,
1287700,
},
["Trasporto GG-PR"] = {
57348,
296054,
},
["Lascia GG-PR"] = {
57349,
},
["Barriera Illusoria"] = {
57350,
},
["Berserker!"] = {
57351,
60196,
},
["Carta di Lunacupa: Morte"] = {
57352,
60203,
},
["Esperienza del Cimelio Bonus +10%"] = {
57353,
},
["Mine di Terra"] = {
57375,
},
["Condanna"] = {
57377,
312122,
317320,
317349,
317483,
317485,
317488,
317497,
326679,
326680,
330325,
330334,
331550,
334017,
337056,
339521,
1290151,
1290155,
1290156,
1290157,
},
["Trasporto MTG"] = {
57378,
},
["Lascia ILMs"] = {
57379,
},
["Dolore Implacabile"] = {
57381,
},
["Cannone d'Argento"] = {
57382,
57385,
},
["Assalto Cannone d'Argento"] = {
57383,
57387,
57542,
},
["Bolla 55 m"] = {
57384,
},
["Bocconcino Nordico"] = {
57388,
},
["Attacco Disperato"] = {
57395,
},
["Grigliata di Pesce"] = {
57397,
57423,
57426,
},
["Trasparente"] = {
57400,
},
["Proto-Draco di Njorndar"] = {
57401,
},
["Proto-Draco di Jotunheim"] = {
57402,
},
["Fuori da Jotunheim!"] = {
57404,
57611,
},
["Ondata"] = {
57405,
76634,
76636,
},
["Nube della Tempesta"] = {
57408,
57411,
62797,
65123,
65133,
83003,
83004,
92310,
135234,
135235,
136419,
136420,
136421,
136425,
137657,
137669,
213239,
213240,
414538,
414541,
414542,
414548,
1241131,
1241132,
1241133,
1241134,
1296168,
1296169,
},
["Fallimento Ultima Linea"] = {
57409,
},
["Last Line Success"] = {
57410,
},
["Bomba del Regolamento di Conti"] = {
57412,
57414,
},
["Sogno Agitato"] = {
57413,
},
["Regolamento di Conti"] = {
57415,
173313,
175366,
211348,
247676,
247677,
284449,
343724,
392885,
},
["Immunità: Frastornamento"] = {
57416,
},
["Per Aeronave Corona di Ghiaccio - Teletrasporto per l'Aeronave (O)"] = {
57417,
},
["Per Aeronave Corona di Ghiaccio (O) - Evocazione: Veicolo"] = {
57418,
},
["Per Corona di Ghiaccio - Personaggio (O) - Aura - Scendi"] = {
57419,
},
["Corona di Ghiaccio - Personaggio - Aura (O) - Attivatore Discesa"] = {
57420,
},
["Stufato Nordico"] = {
57421,
57582,
},
["Per Corona di Ghiaccio - Aeronave (O) - Aura - Attivatore Avvicinamento"] = {
57422,
},
["Per Corona di Ghiaccio - Aeronave (O) - Aura - Avvicinamento"] = {
57424,
},
["Trasmutazione: Diamante Aria Fulgida"] = {
57425,
},
["Trasmutazione: Diamante Terra Bruciata"] = {
57427,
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
299580,
299581,
423607,
1241462,
1243460,
1295977,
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
["Evocazione: Carne del Mammut Principale"] = {
57444,
},
["Cosmetic - Spike State"] = {
57446,
},
["Morsa Gelida"] = {
57455,
57456,
61572,
63118,
63563,
68246,
72004,
72120,
136922,
136937,
136990,
137575,
152038,
152041,
152042,
198120,
198121,
201957,
220107,
227592,
372514,
378756,
378760,
395797,
404161,
470208,
1248825,
1263716,
1265400,
1265402,
},
["Tempesta Arcana"] = {
57459,
57473,
61693,
61694,
77896,
77908,
89160,
89161,
139594,
139596,
139607,
139609,
139620,
139624,
139625,
157857,
387111,
387112,
397653,
397654,
397655,
397656,
397657,
397658,
412814,
412815,
412816,
1227785,
},
["Per Corona di Ghiaccio Aeronave - Personaggio - Aura - Teletrasporto per Dalaran"] = {
57460,
},
["Per Corona di Ghiaccio Aeronave - Personaggio - Aura - Attivatore Teletrasporto per Dalaran"] = {
57461,
},
["Sapper Charge Periodic"] = {
57462,
},
["Urto Scatenato"] = {
57468,
},
["Vile Like Fire!: Spread the Fire"] = {
57469,
},
["Sapper Charge Trigger"] = {
57471,
},
["Per Corona di Ghiaccio - Dragone del Gelo - Attacco"] = {
57474,
},
["Per Corona di Ghiaccio - Dragone del Gelo - Evocazione"] = {
57476,
},
["Per Corona di Ghiaccio - Dragone del Gelo - Aura Attacco"] = {
57478,
},
["Per Corona di Ghiaccio - Dragone del Gelo - Attivatore Aura Attacco"] = {
57479,
},
["Raggio Cinetico"] = {
57480,
},
["Irruenza"] = {
57481,
57486,
57487,
57488,
181689,
182552,
182560,
},
["Bomba Nuda"] = {
57489,
},
["Autorità del Bibliotecario"] = {
57490,
},
["Tsunami delle Fiamme"] = {
57491,
60241,
76430,
},
["Aura Danni dello Tsunami delle Fiamme"] = {
57492,
76431,
},
["Visuale Tsunami delle Fiamme"] = {
57494,
},
["Per Corona di Ghiaccio Aeronave - Dragone del Gelo - Attesa Evocazione: - Aura"] = {
57498,
},
["Evocazione: Visione Distorta (Fase 1)"] = {
57500,
},
["Evocazione: Visione Distorta (Fase 2)"] = {
57501,
},
["Evocazione: Visione Distorta (Fase 3)"] = {
57502,
},
["Evocazione: Visione Distorta (Fase 4)"] = {
57503,
},
["Evocazione: Visione Distorta (Fase 5)"] = {
57504,
},
["Evocazione: Creatura della Visione Distorta"] = {
57506,
59982,
},
["Evocazione: Twisted Visage Spawn Effect"] = {
57507,
},
["Risveglio da un Sogno Agitato"] = {
57515,
57517,
},
["Guaritore Zombi Vomitato"] = {
57523,
},
["Metanoia"] = {
57524,
},
["Per Corona di Ghiaccio - Dragone del Gelo - Aura Ritiro"] = {
57525,
},
["Lurch! Immunity Effect"] = {
57526,
},
["Per Corona di Ghiaccio - Dragone del Gelo - Attivatore Aura Ritiro"] = {
57527,
},
["Immagine Speculare dell'Allucinazione dell'Incubo"] = {
57528,
},
["Nightmare Figment Mirror Image Forcecast"] = {
57530,
},
["Dardo d'Assedio"] = {
57533,
383745,
383956,
},
["Portale: Radaluna"] = {
57535,
},
["Forcecast Portal: Moonglade"] = {
57536,
},
["Essenza Turbata"] = {
57537,
71906,
},
["Alternanza di Pazzia"] = {
57538,
},
["Portale: Effetto Ritorno da Radaluna"] = {
57539,
},
["Portale: Ritorno da Radaluna"] = {
57541,
},
["Cosmetic - SpecialUnarmed"] = {
57543,
370716,
},
["Repulsione del Male Superiore"] = {
57546,
},
["Tocco delle Val'kyr"] = {
57547,
57548,
67892,
288998,
289051,
},
["Minaccia di Tirion"] = {
57549,
57550,
},
["Twisted Visage Visual Passive"] = {
57551,
},
["Cosmetic - Channel Omni (Cast)"] = {
57552,
},
["Fuga da Voltarus"] = {
57553,
},
["Per Aeronave Corona di Ghiaccio - Teletrasporto per l'Aeronave (A) Obbliga Personaggio"] = {
57554,
},
["Twisted Visage Death Visual"] = {
57555,
},
["Per Aeronave Corona di Ghiaccio - Teletrasporto per l'Aeronave (O) Obbliga Personaggio"] = {
57556,
},
["Rimuovi Pazzia"] = {
57558,
63122,
},
["Aura del Ciclone"] = {
57560,
},
["Insanity Channel Visual"] = {
57561,
},
["Argent Vanguard Chapter II"] = {
57569,
},
["Soffio dell'Ombra"] = {
57570,
59126,
80213,
92173,
95536,
109667,
109669,
109673,
122752,
183710,
305515,
391625,
403836,
466868,
467218,
467220,
472217,
1231277,
1231287,
1307494,
1307501,
1307518,
1308214,
1308238,
},
["Assalto di Lava"] = {
57571,
57572,
57578,
57591,
57697,
74852,
74906,
76134,
76135,
76156,
76385,
80601,
81884,
82536,
98276,
98489,
98491,
126934,
155909,
155963,
},
["Artigliere Cannone d'Argento"] = {
57573,
},
["Torre Distrutta"] = {
57575,
59136,
},
["Infusione Fulminante"] = {
57580,
381935,
},
["Icecrown Airship - H - Attack - 03 Cannon Fire"] = {
57583,
},
["Ripara Edificio"] = {
57586,
57592,
},
["Furto a Distanza"] = {
57587,
57590,
},
["Aura Fiore di Rubino"] = {
57588,
},
["Copia Arma a Distanza"] = {
57593,
57594,
},
["Dilaniamento!"] = {
57596,
322775,
357860,
},
["Evocazione: Lacrime di Dahlia"] = {
57597,
},
["Aura del Ciclone 2"] = {
57598,
58964,
},
["Attivazione Nucleo"] = {
57608,
},
["Icecrown Airship - N - Attack - Target Smoking Aura"] = {
57613,
},
["Controlli un Terrore dell'Acqua"] = {
57615,
},
["Veleno Puntafredda"] = {
57617,
},
["Mutamento Crepuscolare"] = {
57620,
57874,
61187,
61190,
75328,
85556,
86202,
86293,
86360,
88436,
89684,
92850,
93051,
93053,
93064,
106368,
106369,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire"] = {
57625,
},
["Visuale Portale"] = {
57630,
57872,
79754,
82847,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire - Evens"] = {
57632,
},
["Magma"] = {
57634,
81114,
81118,
97151,
98472,
99907,
101619,
101819,
108773,
152343,
1239177,
1241095,
1241096,
1241098,
1241099,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire - Odds"] = {
57637,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire - All"] = {
57638,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire - Random"] = {
57639,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire - Single (AoE)"] = {
57642,
},
["Creazione Succosa Mela di Dalaran"] = {
57651,
},
["Cesta di Mele di Dalaran"] = {
57653,
},
["Portale: Effetto Radaluna"] = {
57654,
},
["Totem dell'Ira"] = {
57658,
63283,
204330,
208963,
208964,
460697,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire - Single Start A"] = {
57659,
},
["The Art of Being a Water Terror: Mod Health Regen %"] = {
57664,
},
["Ripristino"] = {
57669,
71566,
178654,
322074,
322076,
322078,
388615,
},
["Forcecast Portal: Return from Moonglade"] = {
57670,
},
["The Art of Being a Water Terror: Quest Complete Script Effect"] = {
57671,
},
["Runa del Fato dell'Intento Rovinoso"] = {
57672,
},
["Argent Vanguard Chapter I"] = {
57673,
},
["Argent Vanguard Chapter III"] = {
57674,
},
["Argent Vanguard Chapter IV"] = {
57675,
},
["Emerald Acorn Effect"] = {
57678,
},
["Breath of Alexstrasza Effect"] = {
57679,
},
["Forcecast Breath of Alexstrasza"] = {
57680,
},
["Respiro di Fiori di Alexstrasza"] = {
57681,
},
["Chapter III Periodic Trigger"] = {
57682,
},
["Polpettone di Funghi Umidi"] = {
57686,
},
["Teleportation Portal Visual"] = {
57687,
201859,
},
["Collera Concentrata"] = {
57688,
57689,
104543,
},
["Inchiostro del Cacciatore"] = {
57703,
},
["Inchiostro del Leone"] = {
57704,
},
["Inchiostro di Albastella"] = {
57706,
},
["Inchiostro di Giadafulgida"] = {
57707,
},
["Inchiostro Reale"] = {
57708,
},
["Inchiostro Celestiale"] = {
57709,
},
["Inchiostro Ardente"] = {
57710,
},
["Inchiostro Rilucente"] = {
57711,
},
["Inchiostro del Cielo"] = {
57712,
},
["Inchiostro Etereo"] = {
57713,
},
["Inchiostro di Fiammoscura"] = {
57714,
},
["Inchiostro del Mare"] = {
57715,
},
["Inchiostro di Nevealta"] = {
57716,
},
["Harpoon Loot Sparkles"] = {
57718,
},
["Sfinito"] = {
57723,
233455,
233509,
1271205,
},
["Esausto"] = {
57724,
109891,
160455,
192423,
299863,
336650,
375330,
463981,
},
["Icecrown Airship - A - Attack - Alert Aura"] = {
57726,
},
["Runa del Fato del Piede Veloce"] = {
57727,
},
["Tagliere di Formaggi e Vino"] = {
57729,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire"] = {
57730,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire - All"] = {
57732,
},
["Rabbia Draconica"] = {
57733,
58942,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire - Random"] = {
57734,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire - Odds"] = {
57735,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire - Evens"] = {
57736,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire - Single (AoE)"] = {
57737,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire - Single Start A"] = {
57738,
},
["Icecrown Airship - H - Attack - Alert Aura"] = {
57739,
},
["Furia Vendicatrice"] = {
57742,
},
["Evocazione: A'dal"] = {
57746,
},
["Evocazione: Spirito di Bridenbrad"] = {
57747,
},
["Globo delle Fiamme Periodico"] = {
57750,
58937,
},
["Evocazione: Globo delle Fiamme"] = {
57752,
57753,
},
["Lancio Eroico"] = {
57755,
134967,
174529,
187895,
191523,
267801,
311696,
457977,
},
["Martellata"] = {
57759,
164102,
170099,
228164,
232207,
259899,
287712,
295992,
361399,
368662,
386532,
418566,
1313630,
},
["Cestino di Salsicce alla Senape"] = {
57760,
},
["Hover (Anim Override)"] = {
57764,
},
["Stufato di Verdure"] = {
57768,
},
["Raggio di Luce"] = {
57772,
114382,
154150,
179147,
179171,
286147,
334360,
1224345,
1233876,
1287905,
},
["Summon Light Bunny"] = {
57773,
},
["Evocazione: M'ori"] = {
57782,
},
["Evocazione: K'uri"] = {
57786,
},
["Forcecast Bridenbrad Ascension"] = {
57787,
},
["Canalizzazione Crepuscolare"] = {
57797,
78198,
88113,
293044,
},
["Icecrown Airship - N - Attack - Target Knockback Pulse"] = {
57800,
},
["Controlla Attivazione Cristallo"] = {
57804,
},
["Spargimento Acqua Santa"] = {
57806,
},
["Anima del Crociato Liberato"] = {
57808,
},
["Morte del Cavaliere di Drachi Vrykul"] = {
57809,
},
["Icecrown Airship - N - Attack - Target Fire Aura"] = {
57816,
},
["Ha una Insegna"] = {
57818,
},
["Campione d'Ebano"] = {
57820,
},
["Campione del Kirin Tor"] = {
57821,
138636,
},
["Campione della Lega dei Draghi"] = {
57822,
},
["Icecrown Airship - N - Attack - Cannoneer - Work on Cannon"] = {
57824,
},
["Icecrown Airship - H - Attack - Forward Cannon Fire"] = {
57828,
},
["Dono del Crepuscolo"] = {
57835,
58766,
},
["Canale di Evocazione"] = {
57836,
},
["Trasformazione Succube"] = {
57837,
},
["Force Cast Summon Skeletal Constructor"] = {
57838,
},
["Evocazione: Costruttore Scheletrico"] = {
57839,
},
["Guardia di Fuoco Potenziata al Mojo"] = {
57843,
},
["Bivalve Acquascura"] = {
57844,
},
["Icecrown Airship - A - Attack - Cannon Ball Drop"] = {
57848,
},
["Distruzione Altare"] = {
57852,
1251022,
},
["Bastone del Maestro Evocatore"] = {
57853,
},
["Teletrasporto: Sale del Fulmine"] = {
57859,
57860,
},
["Ruggito di Rhunok"] = {
57861,
},
["Glifo - Proporzioni Ridotte"] = {
57870,
58301,
},
["Icecrown Airship - H - Attack - 02 Cannon Fire at Shield"] = {
57871,
},
["Leap Effect"] = {
57883,
},
["Through the Eye: Kill Credit to Master"] = {
57884,
},
["Through the Eye: Summon Image of a Shadow Cultist"] = {
57885,
},
["Defense System Spawn Effect"] = {
57886,
},
["Visuale Sistema di Difesa"] = {
57887,
},
["Through the Eye: Eye of the Lich King Gossip Force Cast"] = {
57888,
},
["Stai usando l'Occhio del Re dei Lich"] = {
57889,
},
["Through the Eye: Summon Image of Vardmadra"] = {
57891,
},
["Proporzioni Ridotte"] = {
57894,
58188,
},
["Dummy Gate"] = {
57895,
},
["Portale: Valle degli Echi"] = {
57896,
57897,
},
["Portale per la Valle degli Echi"] = {
57899,
},
["Visuale Dono dei Naaru"] = {
57901,
163439,
},
["Corno da Guerra di Acherus"] = {
57906,
},
["Macchiatura Stoffa"] = {
57908,
},
["Creazione Cloth AICast"] = {
57914,
},
["Creazione Stoffa"] = {
57915,
257992,
},
["Razzo a Ricerca"] = {
57922,
93480,
93482,
},
["Sintonizzazione Martello"] = {
57923,
57939,
},
["Trucchi del Mestiere"] = {
57934,
59628,
70804,
212059,
212155,
221630,
1224098,
},
["Tormento Crepuscolare"] = {
57935,
57938,
57948,
57988,
58835,
58853,
},
["Essenza di Lungoinverno"] = {
57940,
58045,
},
["Danni Migliorati 1"] = {
57943,
},
["Danni Migliorati 3"] = {
57944,
},
["Icecrown Airship - A - Attack - 03 Cannon Fire"] = {
57945,
},
["Brivido"] = {
57949,
57951,
57952,
59978,
59979,
},
["Icecrown Airship - N - Attack - 03b Cannon Explosion"] = {
57953,
},
["Glifo - Fuoco dai Cieli"] = {
57954,
58316,
},
["Posizionamento Sfera dello Sguardo della Morte"] = {
57957,
},
["Anomalie Planari"] = {
57959,
57963,
},
["Icecrown Airship - A - Attack - 01 Target Check"] = {
57962,
},
["Planar Anomaly Aggro"] = {
57971,
},
["Detonazione Planare"] = {
57976,
},
["Glifo - Vendetta Alata"] = {
57979,
58312,
},
["Catene Mano Sinistra"] = {
57980,
329760,
},
["Catene Mano Destra"] = {
57983,
329761,
},
["Glifo - Incatena Non Morto"] = {
57986,
58320,
},
["Morte dello Spirito d'Ombra"] = {
57989,
},
["Raffica di Vento"] = {
57994,
77334,
83005,
95038,
128136,
173090,
254410,
262074,
290439,
410998,
420320,
},
["Portal Periodic"] = {
58008,
201901,
},
["Canalizzazione del Portale"] = {
58012,
168650,
187028,
187029,
202268,
299303,
},
["Scourge Package Visual"] = {
58016,
58020,
58022,
58023,
69703,
443887,
},
["Icecrown Airship - A - Attack - 02 Cannon Shield Fire"] = {
58021,
},
["Icecrown Airship - A - Attack - 02b Cannon Explosion, Shield"] = {
58024,
},
["Benedizione della Crociata"] = {
58026,
60597,
},
["Evocazione: Draghetto del Crepuscolo"] = {
58035,
},
["Vile Geist Rope"] = {
58036,
},
["Controlla Inseguitore Scarno"] = {
58037,
},
["Distruzione Chiusura della Porta"] = {
58040,
202708,
},
["Scintillio dei Tesori"] = {
58042,
},
["Evocazione: Equipaggio"] = {
58046,
170082,
},
["Evocazione: Muratore"] = {
58047,
58048,
58049,
58050,
},
["Evocazione: Pacco del Flagello"] = {
58051,
69690,
443886,
},
["Evocazione: Scudiero"] = {
58052,
},
["Forcecast Summon Rocket (Alliance)"] = {
58061,
},
["Forcecast Summon Rocket (Horde)"] = {
58062,
},
["Sparizione Equipaggio"] = {
58064,
},
["Guazzetto di Bivalve alla Dalaran"] = {
58065,
},
["Amuleto di Giada Sanguinosa"] = {
58069,
},
["Circolo d'Evocazione"] = {
58071,
58072,
215388,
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
["Scaltrezza di Kilrogg"] = {
58081,
},
["Eye of Kilrogg (DND)"] = {
58083,
},
["Vittoria al Torrione dei Crociati"] = {
58084,
},
["Fusione Frammenti"] = {
58085,
},
["Glifo - Pozzo dell'Anima"] = {
58094,
58341,
},
["Glifo - Ferita Zampillante"] = {
58099,
58345,
},
["Catena Geist"] = {
58103,
},
["Glifo - Vittoria Vigorosa"] = {
58104,
58347,
},
["Potenza di Shadron"] = {
58105,
},
["Forcecast: Control Lithe Stalker"] = {
58106,
},
["Incatenamento"] = {
58108,
317081,
317094,
},
["Crates Kill Credit"] = {
58109,
},
["Pulsazione Minaccia"] = {
58110,
58111,
58113,
58114,
},
["Icecrown Airship - H - Attack - 01 Target Check"] = {
58112,
},
["Collana di Calcedonio Meravigliosa"] = {
58115,
},
["Force Reaction: Scourge"] = {
58117,
},
["Vendetta di Spezzatino"] = {
58118,
},
["Fine Controllo Geist"] = {
58119,
},
["Inizio Controllo Geist"] = {
58120,
},
["Summon Player Mirror"] = {
58122,
},
["Despawn Player Mirror"] = {
58123,
},
["Mal'Ganis Kill Credit"] = {
58124,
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
["Glifo - Gran Lupo Spettrale"] = {
58135,
58332,
},
["Fase dell'Officina della Carne"] = {
58139,
},
["Collana di Cristallo di Citrino"] = {
58141,
},
["Amuleto di Cristallo di Calcedonio"] = {
58142,
},
["Anello di Terrombra"] = {
58143,
},
["Anello di Giada del Massacro"] = {
58144,
},
["Vera della Guardia di Pietra"] = {
58145,
},
["Anello del Vigore dell'Ombra"] = {
58146,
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
["Luce Empia"] = {
58153,
},
["Martello dell'Ingiustizia"] = {
58154,
},
["Grazia di Solarian"] = {
58157,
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
["Wintergrasp PvP Drop - 5 Stack"] = {
58167,
},
["Bivalve Robusto"] = {
58168,
},
["Wintergrasp PvP Drop - 6 Stack"] = {
58169,
},
["Piccolo Bivalve"] = {
58172,
},
["Wintergrasp PvP Drop - 7 Stack"] = {
58174,
},
["Wintergrasp PvP Drop - 8 Stack"] = {
58175,
},
["Wintergrasp PvP Drop - 9 Stack"] = {
58176,
},
["Wintergrasp PvP Drop - 10 Stack"] = {
58177,
},
["CSA Dummy Effect (25 yards)"] = {
58178,
},
["Frostworg Kill Credit 02"] = {
58183,
},
["Frost Giant Kill Credit 02"] = {
58184,
},
["Potere Trasferito"] = {
58187,
58270,
},
["Geist Return Kill Credit"] = {
58190,
},
["Create Loremaster's Colors"] = {
58194,
},
["Impulso Osservatorio Glaciale di Malykriss"] = {
58195,
},
["Impulso Altare del Sacrificio di Malykriss"] = {
58196,
},
["Impulso Cantiere delle Rune di Malykriss"] = {
58197,
},
["Impulso Forgia del Sangue di Malykriss"] = {
58198,
},
["Catena di Ferro"] = {
58203,
},
["LK Intro VO"] = {
58204,
58205,
},
["Aura Trascinamento Bomba del Flagello"] = {
58206,
},
["Lich King VO Blocker"] = {
58207,
},
["Re dei Lich Cavaliere della Morte 001"] = {
58208,
},
["Re dei Lich Cavaliere della Morte 002"] = {
58209,
},
["Re dei Lich Cavaliere della Morte 003"] = {
58210,
},
["Re dei Lich Cavaliere della Morte 004"] = {
58211,
},
["Re dei Lich Cavaliere della Morte 005"] = {
58212,
},
["Re dei Lich Cavaliere della Morte 006"] = {
58213,
},
["Re dei Lich Cavaliere della Morte 007"] = {
58214,
},
["Re dei Lich Cavaliere della Morte 008"] = {
58215,
},
["Re dei Lich Cavaliere della Morte 009"] = {
58216,
},
["Re dei Lich Cavaliere della Morte 010"] = {
58217,
},
["Re dei Lich Cavaliere della Morte 011"] = {
58218,
},
["Re dei Lich Cavaliere della Morte 012"] = {
58219,
},
["Re dei Lich Cavaliere della Morte 013"] = {
58220,
},
["Re dei Lich Cavaliere della Morte 014"] = {
58221,
},
["Re dei Lich Cavaliere della Morte 015"] = {
58222,
},
["Re dei Lich Cavaliere della Morte 016"] = {
58223,
},
["Creazione Insegna dell'Esploratore"] = {
58224,
},
["Attivatore Bomba del Flagello"] = {
58225,
},
["Aura Bomba del Flagello"] = {
58226,
},
["Creazione Insegna della Forza Bruta"] = {
58230,
},
["Abominio Esplosivo"] = {
58231,
},
["Vendetta Alata"] = {
58244,
},
["Fuoco dai Cieli"] = {
58247,
115995,
},
["Gran Lupo Spettrale"] = {
58261,
92232,
160942,
173883,
173891,
174572,
},
["Magia Aspirata"] = {
58268,
},
["Forma di Pietra Pellefredda"] = {
58269,
},
["Pozzo dell'Anima"] = {
58275,
154507,
154509,
154510,
464920,
},
["Vittoria Vigorosa"] = {
58281,
},
["Spinta"] = {
58282,
81020,
82617,
83368,
83386,
85257,
91314,
136833,
162083,
167592,
218614,
222012,
237328,
247481,
249261,
249717,
253675,
253676,
255321,
255322,
258846,
259729,
264459,
279678,
302668,
302676,
312417,
317354,
321085,
323151,
345848,
356711,
359132,
362165,
362166,
372998,
373002,
429733,
429969,
443076,
1309457,
},
["Esplosione Gargoyle"] = {
58285,
186068,
},
["Glifo - Camaleonte di Ursol"] = {
58287,
107059,
},
["Disfacimento di Scudo"] = {
58291,
},
["Icecrown Airship - H - Shield Caster Aura"] = {
58292,
},
["Volo - Per Aeronave Corona di Ghiaccio (A) - Obbliga - Evocazione: Veicolo"] = {
58349,
},
["Per Aeronave Corona di Ghiaccio (N) - Obbliga Risposta - Saluto (1. Bersaglio)"] = {
58350,
},
["Flight - Per Aeronave Corona di Ghiaccio(O) - Obbliga - Evocazione: Veicolo"] = {
58352,
},
["Capitolo V"] = {
58354,
},
["Vendetta della Banshee: Evocazione: Dama Selvanotte"] = {
58359,
},
["Ucciso recentemente"] = {
58371,
},
["Pat's Glyph Eraser"] = {
58401,
},
["Patchwerk Credit"] = {
58416,
},
["Portale per Orgrimmar"] = {
58418,
58419,
59064,
60900,
60901,
60904,
},
["Portale per Roccavento"] = {
58420,
58421,
59065,
60898,
169147,
},
["Affondi Implacabili"] = {
58423,
98440,
},
["Iperattività"] = {
58426,
58427,
129794,
},
["Shandaral Visual State"] = {
58429,
},
["Birra Chiara di Nevealta"] = {
58441,
},
["Birra Chiara delle Cime"] = {
58442,
58443,
},
["Birra Scura \"Dente di Worg\""] = {
58444,
58445,
},
["Birra Sputafuoco"] = {
58446,
58447,
58454,
},
["Gran Grigliata Mari e Monti"] = {
58465,
58466,
58527,
},
["Estremamente Ben Nutrito"] = {
58468,
},
["Potenziamento Arcano"] = {
58469,
155911,
177603,
220094,
241460,
241462,
263941,
276741,
290532,
290579,
298375,
382554,
382558,
382591,
474407,
1254550,
1286727,
},
["Traslazione Tattica"] = {
58470,
69584,
},
["Pergamena dell'Agilità"] = {
58472,
},
["Pergamena dell'Agilità II"] = {
58473,
},
["Piccola Grigliata Mari e Monti"] = {
58474,
58475,
58528,
},
["Pergamena dell'Agilità III"] = {
58476,
},
["Pergamena dell'Agilità IV"] = {
58478,
},
["Quasi Ben Nutrito"] = {
58479,
},
["Pergamena dell'Agilità V"] = {
58480,
},
["Pergamena dell'Agilità VI"] = {
58481,
},
["Pergamena dell'Agilità VII"] = {
58482,
},
["Pergamena dell'Agilità VIII"] = {
58483,
},
["Pergamena della Forza"] = {
58484,
},
["Pergamena della Forza II"] = {
58485,
},
["Pergamena della Forza III"] = {
58486,
},
["Pergamena della Forza IV"] = {
58487,
},
["Pergamena della Forza V"] = {
58488,
},
["Pergamena della Forza VI"] = {
58489,
},
["Pergamena della Forza VII"] = {
58490,
},
["Pergamena della Forza VIII"] = {
58491,
},
["Anello di Titanio Selvaggio"] = {
58492,
},
["Moicanato!"] = {
58493,
69285,
},
["Sconfitta a Lungoinverno"] = {
58494,
},
["Triste"] = {
58496,
125036,
125258,
226032,
},
["Suonare il Tamburo di Heb'jin"] = {
58498,
},
["Felice"] = {
58499,
438543,
439953,
},
["Arrabbiato"] = {
58500,
118429,
118433,
123936,
131910,
156720,
160248,
241708,
1217803,
},
["Tonico dello Stivale di Ferro"] = {
58501,
},
["Spaventato"] = {
58502,
65575,
120065,
151104,
218958,
221147,
240028,
294404,
294931,
294933,
336649,
361179,
410289,
1247701,
1256201,
},
["Assalto Agonizzante"] = {
58504,
},
["Vera di Titanio Selvaggio"] = {
58507,
},
["Spazzata Laterale"] = {
58508,
271886,
},
["Lancio della Mela Marcia"] = {
58509,
},
["Impedenza Magica"] = {
58510,
},
["Aroma di Mela Marcia"] = {
58511,
},
["Tortino Goloso"] = {
58512,
},
["Lancio della Banana Marcia"] = {
58513,
},
["Aroma di Banana Marcia"] = {
58514,
},
["Ahn'kahet Brazier Kill Credit"] = {
58518,
},
["Mammut della Settimana Scorsa"] = {
58521,
},
["Ahn'kahet Brazier Effect"] = {
58522,
},
["Bivalve Avariato"] = {
58523,
194983,
195040,
},
["Controlla Guardiano di Eidolon"] = {
58524,
},
["Aringa Tormentata"] = {
58525,
},
["Vincoli Azzurri"] = {
58526,
},
["Ritorno a Roccavento"] = {
58530,
58533,
},
["Gelo Profondo"] = {
58534,
60511,
61224,
70380,
70381,
73986,
79130,
79465,
81429,
82107,
82140,
88000,
162614,
176278,
247680,
247683,
247684,
247685,
336977,
341936,
341937,
354629,
354631,
354635,
354638,
354639,
361158,
373931,
373934,
380717,
381006,
381064,
389492,
389587,
389762,
390258,
390322,
391026,
391035,
391068,
391634,
},
["Cadavere del Guardiano"] = {
58539,
},
["Prigione di Eidolon"] = {
58540,
},
["Salto di Fase"] = {
58541,
},
["Defasamento"] = {
58543,
},
["Egg Marker"] = {
58547,
},
["Etereo"] = {
58548,
163671,
265591,
384443,
},
["Ritorno a Orgrimmar"] = {
58551,
58552,
60699,
},
["Onorevole"] = {
58553,
},
["Lok-Regar"] = {
58554,
},
["Grande Onore"] = {
58555,
},
["Onore Superiore"] = {
58556,
},
["Onore Massimo"] = {
58557,
},
["Lok Narash!"] = {
58558,
},
["Lok'tar"] = {
58559,
},
["Lok'tar ogar!"] = {
58560,
},
["Orgoglio Infranto"] = {
58561,
376601,
},
["Nutrimento Segugio Infetto Famelico"] = {
58562,
},
["Assassinio Vedetta"] = {
58563,
},
["Feed Hungering Plaguehound Credit"] = {
58564,
},
["Tomo Mistico"] = {
58565,
},
["Force Cast Summon Burning Skeleton"] = {
58566,
},
["Scheletro Ardente"] = {
58569,
},
["Magia Attirata"] = {
58592,
},
["Controllo Scheletro"] = {
58593,
},
["Controllo Scheletro Master"] = {
58594,
},
["Esplosione Abominio"] = {
58596,
},
["Abom Credit"] = {
58599,
},
["Area di Volo Limitata"] = {
58600,
83100,
91604,
},
["Rimozione Aura di volo"] = {
58601,
},
["Trigger Abom Credit to Master"] = {
58602,
},
["Autointrappolamento"] = {
58606,
},
["Draco Fatuo Brutale"] = {
58615,
},
["Glifo - Catene di Ghiaccio"] = {
58621,
},
["Teletrasporto: Lago Lungoinverno"] = {
58622,
58632,
58633,
58681,
59096,
},
["Rinvigorimento Corrotto"] = {
58624,
},
["Torcia di Olakin"] = {
58641,
444035,
444036,
},
["Evocazione: Sfera Avvistatore del Vuoto"] = {
58650,
},
["Esilio Cristallo del Flagello"] = {
58658,
},
["Attivatore Esilio Cristallo del Flagello"] = {
58662,
},
["Fine Controllo dell'Ombra"] = {
58664,
},
["Forcecast: Control Eidolon Watcher"] = {
58665,
},
["Maledizione della Faglia"] = {
58667,
},
["Trasformazione Cyanigosa"] = {
58668,
},
["Feed Hungering Plaguehound Credit Trigger"] = {
58674,
},
["Frammenti di Roccia"] = {
58678,
58689,
58692,
58695,
58696,
58941,
60883,
60884,
86771,
},
["Effetto Uova Schiuse"] = {
58685,
59190,
},
["Energia Incontrollabile"] = {
58688,
59281,
229571,
232687,
382630,
383685,
383687,
},
["Grifone d'Assalto Scheletrico Posseduto"] = {
58698,
},
["Geist"] = {
58707,
219157,
219158,
219160,
},
["Visuale Scudo"] = {
58712,
94588,
198138,
},
["Legione dei Morti"] = {
58723,
},
["Immunità Spirituale"] = {
58729,
95332,
},
["Permanent Feign Death (Freeze Jumpend)"] = {
58768,
},
["Pura Magnificenza"] = {
58783,
},
["Permanent Feign Death (Drowned Anim)"] = {
58806,
},
["Ghoul Aura"] = {
58812,
},
["Orfano Fuori"] = {
58818,
},
["Evocazione: Draghetto del Crepuscolo di Sartarion"] = {
58826,
},
["Inherit Master's Threat List"] = {
58838,
},
["Distruzione Platform Channel"] = {
58842,
},
["Maledizione della Carne Contorta"] = {
58845,
},
["Raggio verde del Cultista"] = {
58847,
327279,
},
["Rianimazione Crociato Olakin"] = {
58856,
},
["Icecrown Airship - A - Shield Caster Aura"] = {
58860,
},
["Phase Shift 2: Malykriss"] = {
58863,
},
["Phase Shift 1: Malykriss"] = {
58865,
},
["Phase Shift 2: Icecrown Citadel"] = {
58866,
},
["Balzo Spirituale"] = {
58867,
385412,
385434,
385825,
},
["Pozione Infinita di Mana"] = {
58868,
},
["Phase Shift 1: Weeping Quarry"] = {
58869,
},
["Pozione Infinita di Cura"] = {
58871,
},
["Movimento Spirituale"] = {
58875,
58876,
90328,
273062,
273719,
296637,
441574,
441576,
441577,
441578,
1288761,
1288764,
1292540,
1310216,
1316746,
},
["Caccia del Lupo Spirituale"] = {
58877,
58879,
},
["Piss off Enemy, Far"] = {
58895,
},
["Piss off Enemy Timer, Far"] = {
58897,
},
["Lacrime del Tormento"] = {
58901,
58904,
},
["Echi dal Passato"] = {
58902,
61623,
61624,
},
["Contusione dell'Assaltatore"] = {
58905,
},
["Creatura - Sussurro di Yogg-Saron"] = {
58906,
58908,
58909,
58910,
},
["La Guida Prodiga"] = {
58911,
},
["Tempesta Mortale"] = {
58912,
},
["Fendente d'Anima"] = {
58913,
179406,
195574,
223630,
228477,
228478,
247410,
303611,
321021,
387502,
1303106,
},
["Dono del Re dei Lich"] = {
58915,
58916,
},
["Consuma Servitori"] = {
58917,
58919,
},
["Post-Wrath Gate Invisibility Detect"] = {
58918,
},
["Horde Quest Aura"] = {
58922,
},
["Use Wrench"] = {
58925,
},
["Cosmetic - Custom 02 State (Self)"] = {
58930,
},
["Post-Wrath Gate Phase"] = {
58932,
},
["Completo di Mezza Estate"] = {
58933,
},
["Sparizione PNG Morente"] = {
58935,
},
["Evocazione: Darion Mograine"] = {
58939,
221764,
325165,
325166,
},
["Passo Vudù"] = {
58943,
},
["Hate Dummy"] = {
58945,
},
["Aura d'Odio"] = {
58946,
},
["Cavalca Morbosus"] = {
58949,
},
["Anello Guardiagelo di Titanio"] = {
58954,
},
["Alliance Quest Aura"] = {
58955,
},
["Presenza del Maestro"] = {
58958,
},
["Sparizione Soldato Morente"] = {
58959,
},
["Balzo Devastante"] = {
58960,
58963,
58974,
60894,
60895,
64819,
64820,
64942,
64943,
68506,
68507,
68508,
108474,
108479,
126902,
126903,
135003,
135005,
135006,
150745,
150746,
150751,
150818,
151270,
152176,
164817,
164818,
164819,
202910,
202934,
211835,
211852,
211863,
211953,
211957,
211964,
257662,
257679,
257688,
263043,
263046,
271175,
271178,
284719,
284725,
284730,
313733,
313734,
333739,
333742,
340305,
340310,
340311,
378222,
378223,
397897,
397898,
397903,
398676,
398678,
398829,
398938,
406287,
406289,
406291,
406363,
406382,
408117,
408959,
410417,
410418,
413114,
418125,
418126,
420960,
420961,
442592,
448863,
448864,
448865,
458676,
458677,
458679,
1266181,
1266183,
1279156,
1279158,
1306166,
1306168,
1306177,
1315571,
1315572,
},
["Evocazione: Adepto Cavaliere della Morte"] = {
58962,
232724,
232725,
},
["Nube Soffocante"] = {
58965,
61672,
204707,
204708,
222189,
222190,
222193,
458678,
459545,
},
["Assaulter Slam, Throw Axe Disarm"] = {
58976,
},
["Grande Orso della Blizzard"] = {
58983,
58997,
58999,
64992,
64993,
},
["Fondersi nelle Ombre"] = {
58984,
59646,
59721,
59722,
62196,
62199,
101675,
133929,
135201,
185087,
277806,
280643,
},
["Trasformazione Cromie"] = {
58986,
},
["Skeletal Footsoldier Kill Credit"] = {
58987,
},
["Skeletal Footsoldier Kill Credit Base"] = {
58988,
},
["Prodigal Leader Force Cast"] = {
58989,
},
["Despawn Above Water (NYI)"] = {
58998,
},
["Sgozzamento"] = {
59008,
},
["Evocazione: Manichino"] = {
59036,
},
["The Sum is Greater than the Parts: Nergeld's Freeze Anim"] = {
59037,
},
["Campione Prescelto"] = {
59041,
},
["Elisir dell'Ira Incompleto"] = {
59042,
},
["Notte Cupa"] = {
59043,
457058,
457280,
469637,
},
["Cosmetic - Crystalsong Tree Beam"] = {
59044,
},
["Guida Bombardiere"] = {
59050,
},
["Bomber onSpawn"] = {
59051,
},
["Brina"] = {
59052,
59057,
415645,
422856,
1262754,
},
["Sgancia Bomba"] = {
59059,
},
["Sedile Aggiuntivo"] = {
59060,
},
["Innalza Scudo"] = {
59061,
},
["WGH Phase"] = {
59062,
},
["Elisir della Potenza Magica Incompleto"] = {
59066,
},
["Post-Wrathgate Invisibility Detect"] = {
59068,
},
["Cosmetic - Azure Manashaper Channel"] = {
59069,
},
["Elisir di Granstrippo Incompleto"] = {
59070,
},
["Fase - Missione Specifico per Zona 01"] = {
59073,
78321,
},
["Fase - Missione Specifico per Zona 02"] = {
59074,
78318,
78644,
},
["Scourge Bomb Dragging Trigger"] = {
59075,
},
["Aura Trascinamento Bomba del Flagello Fuori Tempo"] = {
59076,
},
["Esplosione Bomba del Flagello"] = {
59078,
},
["Distruzione Platform Boom Visual"] = {
59084,
},
["Fase - Missione Specifico per Zona 03"] = {
59087,
},
["Spuntino del Famiglio Felice"] = {
59090,
},
["Cavalca Alaspettrale"] = {
59091,
},
["Scourge Bomb Kill Credit"] = {
59098,
},
["Distruzione Platform Event"] = {
59099,
},
["Morso del Mana"] = {
59105,
},
["Ceffone"] = {
59110,
163375,
},
["Patches Credit"] = {
59115,
},
["Scourge Fight Kill Credit"] = {
59120,
},
["Scourge Fight Kill Credit Dummy"] = {
59121,
},
["Fiala del Morbo"] = {
59122,
286260,
286263,
286267,
},
["Cosmetic - Stun + Immune Permanent (Freeze Anim)"] = {
59123,
},
["Legami Cristallini"] = {
59124,
},
["Fortuna"] = {
59125,
150689,
160454,
259792,
1233389,
1233573,
1296680,
},
["Scourge Fight Kill Credit For Real"] = {
59129,
},
["Gargoyle Kill Credit"] = {
59132,
},
["Danneggiamento Torre"] = {
59135,
},
["Gargoyle Kill Credit For Real"] = {
59137,
},
["Lancio Arma"] = {
59138,
118225,
135676,
135691,
135878,
138775,
138785,
138793,
138993,
138996,
138999,
139000,
166081,
176805,
1263448,
},
["Shadow Vault Assaulter Knockback, Self Stun"] = {
59145,
},
["Assaulter Throws at ME"] = {
59150,
},
["Icecrown Bomber, Far Sight"] = {
59184,
},
["Icecrown Bomber,Request Bind Sight"] = {
59185,
},
["Cambio Sedile"] = {
59186,
229451,
229454,
229455,
229456,
249695,
287125,
322449,
},
["Forcecast: See Quest Invis 1"] = {
59187,
82271,
},
["+1.000 Competenza in Pesca"] = {
59188,
170052,
},
["Regalità"] = {
59191,
229489,
303348,
458027,
464941,
464942,
},
["Baia del Bombardiere"] = {
59194,
},
["Torretta Terra-Aria"] = {
59196,
},
["Ricompensa Edifici Danneggiati"] = {
59201,
},
["Edificio Intatto Difeso"] = {
59203,
},
["Essenza Famelica del Dio Antico"] = {
59206,
},
["Infuriato"] = {
59208,
114582,
142708,
155628,
155633,
161601,
165657,
169303,
173950,
208829,
225087,
241587,
247781,
247782,
266267,
294519,
296199,
300428,
310613,
312790,
321861,
324737,
342449,
374082,
381275,
406772,
1214623,
1214630,
1235879,
1258891,
1292688,
1295511,
1301389,
1307104,
},
["Incenerimento Cadavere"] = {
59216,
151807,
151808,
},
["Vigore della Montagna"] = {
59224,
393041,
},
["Falla Finita"] = {
59226,
},
["Force Cast:Finish It"] = {
59235,
},
["Nube di Morbo"] = {
59236,
59238,
287214,
287215,
},
["Pantegana Gigante"] = {
59250,
},
["Barile del Morbo"] = {
59284,
247425,
247426,
251816,
255844,
262206,
284897,
284898,
286732,
286733,
286736,
286741,
287720,
287721,
287724,
287733,
288521,
288523,
315070,
315072,
315073,
315074,
},
["Scudo a Infraverdi"] = {
59288,
},
["Scudo Aeronave recentemente Colpito"] = {
59290,
},
["Fake Soldier Freeze Anim"] = {
59292,
},
["Caduta rapida"] = {
59293,
},
["Script Caduta rapida"] = {
59294,
},
["Espulsione!"] = {
59299,
60959,
74153,
75572,
102212,
102551,
280602,
296308,
366479,
387989,
471468,
1304110,
},
["Evocazione: Dragone del Gelo"] = {
59303,
},
["Teleport Violet Citadel Spire Up - Northrend"] = {
59314,
},
["Teleport Violet Citadel Spire Down - Northrend"] = {
59316,
},
["Afferra Soldato Fasullo"] = {
59318,
},
["Cavalca Dragone del Gelo"] = {
59319,
},
["Teletrasporto delle Fogne 01"] = {
59324,
},
["Forcecast Summon Assault Grypgon"] = {
59325,
},
["Fake Soldier Kill Credit"] = {
59329,
},
["Esplosione Dragone del Gelo"] = {
59335,
},
["Sincronizza Nave con Sedile"] = {
59341,
},
["Danneggia Aeronave"] = {
59342,
},
["Umiliazione"] = {
59345,
},
["Script Fine Controllo dell'Ombra"] = {
59361,
},
["Geist Control End Script"] = {
59373,
},
["Distruzione del Mana"] = {
59374,
},
["Ping Explosion Bunny"] = {
59375,
},
["Scheggia d'Osso"] = {
59378,
228833,
303678,
},
["Distorsione Planare"] = {
59379,
59380,
},
["Esplosione della Caverna"] = {
59383,
77417,
},
["Certificato di Proprietà"] = {
59385,
59387,
},
["Ricerca di Tessuti"] = {
59390,
59423,
},
["Fuoco di Soppressione"] = {
59391,
61103,
160681,
160683,
160684,
160685,
161220,
229701,
258864,
265624,
278012,
},
["Battito del Guardiano dei Figli del Gelo"] = {
59393,
},
["Gancio d'Abominio"] = {
59395,
224806,
289570,
},
["Icecrown - Pit Fall"] = {
59396,
},
["Pit Fall Force Cast"] = {
59398,
},
["Teletrasporto delle Fogne 02"] = {
59399,
},
["Teletrasporto delle Fogne 03"] = {
59400,
},
["Teletrasporto delle Fogne 04"] = {
59401,
},
["Teletrasporto delle Fogne"] = {
59402,
},
["Chiave Universale di Titanio"] = {
59403,
59406,
},
["Chiave Universale di Cobalto"] = {
59404,
59405,
},
["Ombre nell'Oscurità"] = {
59407,
59408,
},
["Controllo dei Danni"] = {
59411,
205932,
},
["Brann Flight Phase Marker"] = {
59412,
},
["Aura di Onda d'Urto Pulsante"] = {
59414,
},
["Richiamo del Raptor"] = {
59416,
98280,
98281,
},
["Vigore di Varimathras"] = {
59424,
},
["Cintura di Saronite Brillante"] = {
59436,
},
["Bracciali di Saronite Brillanti"] = {
59438,
},
["Portale per Sepulcra"] = {
59439,
59448,
60940,
60941,
},
["Paraspalle di Saronite Brillanti"] = {
59440,
},
["Elmo di Saronite Brillante"] = {
59441,
},
["Lama Incantata di Saronite"] = {
59442,
},
["Munizioni per Bombardiere"] = {
59443,
},
["Putress C_C_O"] = {
59447,
},
["Potenziamento del Morbo"] = {
59449,
},
["Putress Tesla Aura"] = {
59456,
59457,
},
["Munizioni per Torretta"] = {
59458,
},
["Lancio Barile del Morbo"] = {
59460,
},
["Risveglio Abominio"] = {
59462,
},
["Vincoli Nulli"] = {
59463,
},
["Rabbia della Stirpe"] = {
59465,
},
["Tomo dell'Alba"] = {
59475,
},
["Libro della Sopravvivenza"] = {
59478,
},
["Tarocco Strano"] = {
59480,
},
["Necrotic Aura Warning"] = {
59481,
},
["Tomo dei Re"] = {
59484,
},
["Guida Reale alle Vie di Fuga"] = {
59486,
},
["Tarocco Arcano"] = {
59487,
},
["Guida del Mangiatore di Fuoco"] = {
59489,
},
["Libro delle Stelle"] = {
59490,
},
["Tarocco d'Ombra"] = {
59491,
},
["Tomo Tempestoso"] = {
59493,
},
["Manuale delle Nuvole"] = {
59494,
},
["Tomo del Fuoco Infernale"] = {
59495,
},
["Libro dei Trucchetti"] = {
59496,
},
["Tomo Rilegato in Ferro"] = {
59497,
},
["Volti del Fato"] = {
59498,
},
["Carta di Lunacupa"] = {
59502,
},
["Carta di Lunacupa Superiore"] = {
59503,
},
["Carta di Lunacupa Nordica"] = {
59504,
},
["Avanguardia Eroica"] = {
59506,
60966,
},
["Grido dell'Alta Nobile"] = {
59514,
70512,
101412,
},
["Ignore Shadow/Nature School Absorb"] = {
59531,
},
["Abandon Passengers on Poly"] = {
59532,
},
["Naz'anak Screen Filter"] = {
59533,
},
["Effetto Avanguardia Eroica"] = {
59534,
60967,
},
["Transport Ship UD FX"] = {
59546,
},
["Visuale Turbine"] = {
59551,
},
["Evocazione: Aeronave"] = {
59552,
59780,
},
["Richiede Aeronave"] = {
59554,
59781,
},
["Annulla Immunità al Frastornamento"] = {
59556,
},
["Telluric Poultice Periodic Heal"] = {
59557,
},
["Summon Airship, Cooldown"] = {
59558,
},
["Cosmetic - Breath Bubbles"] = {
59562,
},
["In Attesa del Bombardiere"] = {
59563,
59779,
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
["Cintura del Freddo Feroce"] = {
59582,
},
["Bracciali del Freddo Feroce"] = {
59583,
},
["Spallacci del Freddo Feroce"] = {
59584,
},
["Stivali del Freddo Feroce"] = {
59585,
},
["Guanti del Freddo Feroce"] = {
59586,
},
["Tonaca del Freddo Feroce"] = {
59587,
},
["Gambiere del Freddo Feroce"] = {
59588,
},
["Copricapo del Freddo Feroce"] = {
59589,
},
["Assign Ghoul Kill Credit to Master"] = {
59590,
},
["Entra nel Saltabot di Pestaruote"] = {
59592,
},
["Saltabot di Pestaruote"] = {
59593,
},
["Icecrown Bomber - Bindsight, Opening"] = {
59595,
},
["Accuratezza"] = {
59619,
60340,
104398,
1285688,
},
["Razzo Terra-Aria"] = {
59622,
59624,
60287,
61496,
62359,
62363,
64979,
88669,
92443,
459838,
},
["Attivazione Missile AA"] = {
59623,
62362,
},
["Magia Nera"] = {
59625,
59626,
59630,
},
["Furia Mareale"] = {
59629,
59631,
212165,
212177,
212184,
212185,
212186,
260599,
260691,
265235,
272960,
388532,
},
["Scaglia Arpione"] = {
59633,
76881,
99861,
195475,
197751,
209476,
},
["Elisir dei Sotterranei"] = {
59640,
59645,
59831,
59843,
},
["King of the Mountain: Horde Battle Standard State"] = {
59642,
},
["Creazione Liquido Cerebrospinale Pustoloso"] = {
59648,
},
["Icecrown Bomber - Cloak Dome Bunny"] = {
59649,
},
["Draco Nero"] = {
59650,
},
["Visione a Infraverdi"] = {
59651,
61352,
},
["Meccanismo d'Occultamento Interno"] = {
59652,
},
["Entra nel Saltabot di Bombatuono"] = {
59654,
},
["Neutralizza Piaga"] = {
59655,
},
["Saltabot di Bombatuono"] = {
59656,
},
["Valore Argenteo"] = {
59657,
},
["Eroismo Argenteo"] = {
59658,
},
["Dose Neutralizzante Versata"] = {
59659,
},
["Inside Cloak Dome, Individual"] = {
59660,
},
["Raggio Viola della Corona di Ghiaccio"] = {
59661,
326893,
},
["Potenziamento Mortegelida"] = {
59663,
},
["Fuori da Ymirheim!"] = {
59664,
},
["Generazione Vortice"] = {
59670,
},
["Residuo del Nexus"] = {
59675,
},
["Residuo dell'oscurità"] = {
59676,
},
["Alliance Ground Troop Kill Credit"] = {
59677,
},
["Bomba a Tempo Ticchettante"] = {
59686,
60227,
79726,
79727,
141600,
141601,
141602,
141604,
},
["Spawn See Inviso Bunny"] = {
59693,
},
["Rabbia Empia"] = {
59694,
69053,
},
["Cloak Dome NPCs Become Visible"] = {
59704,
},
["Cloak Dome Inviso Bunny Logic"] = {
59714,
},
["Cloak Dome Enter Trap"] = {
59718,
},
["Dolore della Separazione"] = {
59723,
},
["Demolitore Riparato"] = {
59724,
},
["Retrieve Data Credit"] = {
59728,
},
["Corrompi Uovo"] = {
59729,
},
["+13 Competenza in Pesca"] = {
59731,
},
["Doppia Velocità"] = {
59737,
154616,
},
["Cloak Dome NPCs Become Visible Effect"] = {
59749,
},
["Aculeo Terreno"] = {
59750,
81361,
142481,
213509,
257192,
257193,
257195,
261673,
275822,
275823,
302277,
302278,
302281,
},
["Evocazione: Draghetto del Flagello"] = {
59751,
},
["Volontà di Sopravvivenza"] = {
59752,
188683,
295164,
295309,
295339,
295343,
295349,
295353,
299989,
299991,
312920,
312922,
},
["Conversione Runica"] = {
59754,
194679,
208339,
},
["Canzone di Sylvanas"] = {
59756,
85874,
},
["Statuetta - Granchio Monarca"] = {
59757,
59759,
},
["Teletrasporto: Cimitero della Fortezza"] = {
59760,
},
["Teletrasporto: Anello Infossato"] = {
59762,
},
["Teletrasporto: Tempio in Rovina"] = {
59763,
},
["Horde Ground Troop Kill Credit"] = {
59764,
},
["Teletrasporto: Approdo dell'Orda"] = {
59765,
},
["Teletrasporto: Cimitero della Fabbrica Scintilla dell'Ovest"] = {
59766,
},
["Teletrasporto: Cimitero della Fabbrica Scintilla dell'Est"] = {
59767,
},
["Teletrasporto: Zona d'Atterraggio Alleanza"] = {
59769,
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
["Arcanum dell'Esultanza"] = {
59777,
},
["Arcanum della Dominazione"] = {
59778,
59784,
},
["Summoning Stone Effect"] = {
59782,
},
["Colpo al cuore"] = {
59783,
59790,
59792,
84182,
},
["Mammut da Guerra Nero"] = {
59785,
59788,
},
["Abluzioni dell'Oracolo"] = {
59787,
59789,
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
59802,
59804,
61469,
61470,
},
["Abluzioni"] = {
59812,
59813,
96370,
},
["Abluzione"] = {
59814,
59815,
},
["Colpo al cuore Rimosso"] = {
59816,
},
["Prosciugato"] = {
59820,
146639,
225247,
246046,
247785,
248941,
253552,
291530,
293028,
294980,
302333,
319735,
321355,
321753,
322695,
324004,
325448,
327624,
327960,
329307,
338215,
352911,
360931,
429843,
1237046,
1238013,
1244463,
1268827,
1269141,
},
["Lama Falciata"] = {
59830,
182395,
},
["Agganciato"] = {
59832,
236145,
269032,
321768,
371314,
},
["Caduta Ciclone"] = {
59838,
59892,
},
["Cloak Dome Bunny Visual"] = {
59862,
},
["Onore +25"] = {
59869,
},
["Summon PC Bunny"] = {
59871,
},
["Evento Timer Buff"] = {
59872,
},
["Fluido Timer Buff"] = {
59873,
},
["Evento Calderone Fallito"] = {
59874,
},
["Evento Calderone Completato"] = {
59875,
},
["Player Summon Bunny"] = {
59877,
},
["Carica di Occultamento"] = {
59880,
},
["Richiamo dell'Aria"] = {
59898,
89630,
},
["Effetto del Portale: Caverne del Tempo"] = {
59901,
282905,
},
["Rapida Mano della Giustizia"] = {
59906,
59913,
},
["Ebon Blade Marker Visual"] = {
59908,
},
["Evocazione: Servitori"] = {
59910,
87366,
87367,
165583,
165584,
165585,
165587,
165589,
165591,
1277644,
1277691,
1277692,
1277754,
1277756,
1277770,
},
["Occhio Perspicace della Bestia"] = {
59914,
59915,
},
["Evocazione: Trasporto Orda"] = {
59918,
},
["Ebon Blade Marker Periodic"] = {
59919,
},
["Evocazione: Barricata A"] = {
59922,
},
["Evocazione: Barricata B"] = {
59923,
},
["Evocazione: Barricata C"] = {
59924,
},
["Costruzione Barricata"] = {
59925,
372742,
},
["Cuoio Boreale"] = {
59926,
64661,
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
["Evocazione: Troll Fetido"] = {
59935,
59938,
59939,
59940,
59943,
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
["Porta Vessillo del Flagello"] = {
59942,
},
["Arcanum dell'Anima di Ghiaccio"] = {
59944,
},
["Arcanum della Protezione dal Tossico"] = {
59945,
},
["Arcanum dell'Ombra in Fuga"] = {
59946,
},
["Arcanum dell'Eclissi di Luna"] = {
59947,
},
["Arcanum dell'Anima di Fuoco"] = {
59948,
},
["Verifica Colori Draco"] = {
59949,
},
["Mind Trick: Chains - Left Hand"] = {
59951,
},
["Mind Trick: Chains - Right Hand"] = {
59952,
},
["Mazzo dei Maghi"] = {
59953,
59956,
59957,
59958,
59959,
92243,
},
["Arcanum della Vessazione"] = {
59954,
},
["Arcanum del Difensore Animoso"] = {
59955,
},
["Arcanum della Protezione Felice"] = {
59960,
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
92244,
},
["Arcanum dei Misteri Ardenti"] = {
59970,
},
["Proto-Draco Nero"] = {
59976,
},
["Horde Air Dropoff Kill Credit"] = {
59977,
},
["Guida Pratica alle Scuole della Magia Arcana - Maestria"] = {
59983,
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
["Rimuovi Perforazione"] = {
60022,
},
["Aura Stendardo del Flagello"] = {
60023,
},
["Proto-Draco Violaceo"] = {
60024,
},
["Draco Albino"] = {
60025,
},
["Fumo"] = {
60034,
167729,
174149,
243049,
250356,
260159,
288373,
382436,
441247,
},
["Teletrasporto - da Dalaran a Lungoinverno"] = {
60035,
},
["Runa della Distorsione"] = {
60036,
},
["Assign Skeleton Kill Credit to Master"] = {
60039,
},
["Assign Geist Kill Credit to Master"] = {
60041,
},
["Cosmetic - Wintergrasp Victory Aura"] = {
60044,
},
["Medaglia al Valore della Prima Guerra"] = {
60054,
194625,
},
["Evocazione: Ghoul Inzuppato di Piaga"] = {
60055,
},
["Evocazione: Ghoul Sfrenato"] = {
60056,
},
["Evocazione: Pestilenza Vivente"] = {
60058,
},
["Grosso Splash Verde"] = {
60059,
},
["Testa tra le Nuvole"] = {
60060,
},
["Flusso del Tempo"] = {
60061,
234786,
336636,
382268,
},
["Il Momento è Giunto!"] = {
60063,
60064,
101291,
101292,
127923,
127924,
194626,
},
["Stendardo, Orda"] = {
60070,
},
["Folgore Temporale"] = {
60076,
377840,
},
["Veicolo - Salute Torretta Condivisa"] = {
60078,
},
["Fuoco SGM-3"] = {
60079,
},
["Cosmetic - Explosion (Target)"] = {
60080,
},
["Campo d'Indebolimento del Flagello"] = {
60082,
},
["Velo delle Ombre"] = {
60084,
163120,
163133,
163135,
163137,
},
["Spear Trigger"] = {
60088,
},
["Detonazione Demoniaca"] = {
60094,
168986,
168987,
175891,
175892,
183199,
},
["Demonic Blast Trigger"] = {
60095,
},
["Evocazione: Grifone del Prestatore"] = {
60099,
},
["Lanciadardi"] = {
60100,
},
["Sala Esplosa"] = {
60101,
},
["Sferzata Lavica"] = {
60103,
65974,
78146,
105792,
146475,
147093,
209914,
218170,
295574,
404426,
407055,
420285,
1249149,
},
["Presa dell'Oscurità"] = {
60104,
60105,
151313,
},
["Vecchie Spezie"] = {
60106,
},
["Grifone Prestato"] = {
60107,
64681,
64749,
},
["Kill Credit South"] = {
60111,
},
["Kill Credit Central"] = {
60112,
},
["Orso Bruno Corazzato"] = {
60114,
60116,
},
["Kill Credit North"] = {
60115,
},
["Kill Credit Northwest"] = {
60117,
},
["Orso da Guerra Nero"] = {
60118,
60119,
},
["Evocazione: Viverna dei Venti"] = {
60120,
65478,
333254,
398238,
403029,
},
["Maledizione Antica"] = {
60121,
314337,
314390,
315025,
315083,
316334,
316349,
316358,
316362,
},
["Minispezia"] = {
60122,
},
["Invia Odio"] = {
60124,
},
["Send Hate Aura"] = {
60125,
},
["Creazione Redini del Grifone Prestato"] = {
60126,
},
["Loaned Gryphon Reins Force Cast"] = {
60127,
},
["Creazione Redini della Viverna dei Venti Prestata"] = {
60128,
},
["Loaned Wind Rider Reins Force Cast"] = {
60129,
},
["Critico di Assalto Pestilenziale Migliorato"] = {
60130,
},
["Potenza Runica di Disintegrazione e Assalti"] = {
60132,
},
["Durata di Fermezza Glaciale Migliorata"] = {
60133,
},
["Critico di Disintegrazione e Assalti Migliorato"] = {
60134,
},
["Reduced Lifebloom Cost"] = {
60135,
},
["Gran Mammut da Soma"] = {
60136,
60140,
},
["Healing Touch Heal Boost"] = {
60137,
},
["Danni di Sciame d'Insetti Migliorati"] = {
60138,
},
["Critico di Ira Silvana e Fuoco Stellare Migliorato"] = {
60139,
},
["Danni di Lacerazione e Durata di Squarcio Migliorati"] = {
60141,
},
["Durata di Pelledura Migliorata"] = {
60142,
},
["Item - Naxxramas T7 Hunter 2P Set Bonus"] = {
60143,
},
["Velocità a Distanza Migliorata"] = {
60144,
},
["Monile della Gemma di Mana"] = {
60145,
},
["Beneficio Critico Migliorato"] = {
60146,
},
["Critico di Folgore Sacra Migliorato"] = {
60147,
},
["Ribasso della Luce Sacra"] = {
60148,
},
["Potenza di Martello del Virtuoso"] = {
60149,
},
["Durata di Protezione Divina Migliorata"] = {
60150,
},
["Banner, Side, Horde"] = {
60151,
},
["Danni di Tempesta Divina Migliorati"] = {
60152,
},
["Riduzione Tempo di Giudizio"] = {
60153,
},
["Preghiera di Guarigione Continua"] = {
60154,
},
["Riduzione Costo delle Cure"] = {
60155,
},
["Ribasso di Detonazione Mentale"] = {
60156,
},
["Critico di Parola d'Ombra Migliorata: Morte"] = {
60157,
},
["Stendardo, Alleanza"] = {
60161,
},
["Danni di Perforazione Migliorati"] = {
60162,
},
["Ribasso delle Mosse Risolutive"] = {
60163,
},
["Ribasso del Dardo Fulminante"] = {
60164,
},
["Critico di Getto di Lava Migliorato"] = {
60165,
},
["Scudo d'Acqua Potenziato"] = {
60166,
},
["Cure a Catena Migliorate"] = {
60167,
},
["Danni di Scudo di Fulmini Migliorati"] = {
60168,
},
["Velocità di Raffica di Colpi Migliorata"] = {
60169,
},
["Corruzione Critica"] = {
60170,
},
["Spirito di Conversione Vitale"] = {
60172,
},
["Danni di Colpo di Scudo Migliorati"] = {
60173,
},
["Mortal Strike and Bloodthirst Damage Up"] = {
60174,
},
["Muro di Scudi Continuo"] = {
60175,
},
["Ribasso di Sanguinamento"] = {
60176,
},
["Voglia di Sangue"] = {
60177,
},
["Teletrasporta gli Attaccanti"] = {
60178,
},
["Risolutezza"] = {
60180,
234793,
330136,
431868,
1222417,
1227958,
1246354,
},
["Flusso Arcano"] = {
60181,
60204,
},
["Furia Elementale"] = {
60188,
172869,
343190,
400120,
1249539,
},
["Banner, Side, Alliance"] = {
60189,
},
["Glifo - Non Morte Runica"] = {
60201,
},
["Ally Air Dropoff Kill Credit"] = {
60208,
},
["Durata di Silenzio Ridotta"] = {
60209,
},
["Presa del Flagello"] = {
60212,
60231,
},
["Evocazione: Trasporto Alleato"] = {
60213,
},
["Sigillo del Pantheon"] = {
60214,
},
["Talismano di Lavanthor"] = {
60215,
},
["Essenza di Stoffa Finissima"] = {
60218,
60221,
},
["Portal: <Any>"] = {
60223,
},
["Apertura Portali della Legione"] = {
60224,
60298,
},
["Toy - Race Car Speed Aura"] = {
60225,
60228,
60230,
60232,
60237,
60238,
},
["Superiorità"] = {
60235,
68130,
},
["Assalto dell'Aggressore Gargoyle"] = {
60239,
},
["Carta di Lunacupa: Illusione"] = {
60242,
},
["Blood Parrot Despawn"] = {
60243,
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
["Portale del Mondo della Legione"] = {
60284,
},
["Collasso Portale"] = {
60285,
164541,
1226741,
1226742,
1226744,
1226786,
1226838,
1226861,
1226863,
1226866,
1226870,
},
["Codice del Difensore"] = {
60286,
},
["Colpo da Cecchino"] = {
60288,
65951,
88570,
103621,
103866,
104024,
104384,
104682,
143216,
143217,
166420,
178634,
178640,
203155,
257440,
257450,
348320,
348321,
464655,
1217719,
},
["Aura di Varimathras"] = {
60289,
},
["Volazj Whisper: Aggro"] = {
60291,
},
["Volazj Whisper: Insanity"] = {
60292,
},
["Volazj Whisper: Slay 01"] = {
60293,
},
["Volazj Whisper: Slay 02"] = {
60294,
},
["Volazj Whisper: Slay 03"] = {
60295,
},
["Volazj Whisper: Death 01"] = {
60296,
},
["Volazj Whisper: Death 02"] = {
60297,
},
["Frammento dell'Incisore"] = {
60299,
},
["Cote di Meteorite"] = {
60301,
60302,
},
["Copia di Canalizzazione Verde"] = {
60303,
},
["Combina Essenza"] = {
60304,
381273,
},
["Cuor di Drago"] = {
60305,
},
["Vestigia di Haldor"] = {
60306,
60307,
},
["Channel Souls"] = {
60309,
},
["Scaglia Massa Informe"] = {
60310,
},
["Discernimento Oscuro"] = {
60311,
},
["Furia dei Cinque Stormi"] = {
60313,
60314,
},
["Canalizzazione Immagine Non Eroica di Nordania"] = {
60315,
},
["Canalizzazione Immagine Eroica di Nordania"] = {
60316,
},
["Anello con Sigillo di Edoardo Stranamore"] = {
60317,
},
["Consapevolezza di Edward"] = {
60318,
},
["Marchio di Norgannon"] = {
60319,
256827,
},
["Pergamena del Richiamo II"] = {
60336,
},
["Pergamena del Richiamo III"] = {
60337,
},
["Airship Shield Recently Hit, small"] = {
60339,
},
["Difesa Vigorosa"] = {
60343,
},
["Logica Vigorosa"] = {
60347,
},
["Trasmutazione: Titanio"] = {
60350,
},
["Mirror Image Forcecast"] = {
60351,
},
["Azioni Pilota"] = {
60353,
},
["Elisir dell'Accuratezza"] = {
60354,
},
["Elisir degli Assalti Mortali"] = {
60355,
},
["Elisir della Difesa Vigorosa"] = {
60356,
},
["Elisir dell'Intelletto Vigoroso"] = {
60357,
},
["Elisir della Perforazione Armatura"] = {
60365,
},
["Elisir della Velocità Fulminea"] = {
60366,
},
["Elisir della Logica Vigorosa"] = {
60367,
},
["Pietra Alchemica Mercuriale"] = {
60396,
},
["Pietra Alchemica Indistruttibile"] = {
60403,
},
["Pietra Alchemica Vigorosa"] = {
60405,
},
["Corruzione del Tempo"] = {
60422,
60451,
},
["Dueruote del Mekgeniere"] = {
60424,
60867,
61666,
61667,
114330,
},
["Stato Fantasma"] = {
60426,
195299,
1239978,
},
["Teleport Visual (Legion)"] = {
60427,
},
["Acido Volatile"] = {
60428,
325413,
325415,
325418,
426688,
447471,
},
["Rituale dell'Anima"] = {
60429,
1289045,
1289051,
1289056,
1289068,
1292466,
1293196,
1293198,
},
["Pedaggio Torvo"] = {
60436,
60437,
},
["Pozza di Fiamma Blu"] = {
60438,
},
["Ombra di Loatheb"] = {
60439,
},
["Fregio del Bandito"] = {
60442,
60443,
},
["Perduto!"] = {
60444,
},
["Lancio della Moneta"] = {
60450,
81273,
84309,
84766,
145552,
214726,
255523,
255639,
255640,
280148,
},
["Tirion Frantuma Cuore"] = {
60456,
},
["Tenta la Fortuna!"] = {
60458,
60476,
},
["Ascensione"] = {
60461,
115396,
161862,
205287,
205299,
205321,
232330,
361044,
361065,
385541,
385547,
451387,
451389,
455394,
455482,
457801,
457878,
457880,
458502,
458525,
459687,
463059,
1239336,
},
["Vedi Sguardo dell'Alleanza Nascosta"] = {
60462,
},
["Vedi Sguardo dell'Orda Nascosta"] = {
60463,
},
["Sguardo dell'Alleanza Nascosta"] = {
60464,
},
["Cloaked Peeps Visual"] = {
60469,
},
["Tomo del Fenomeno Arcano"] = {
60471,
},
["Tizzone della Forgia"] = {
60473,
60479,
},
["Portale di Uscita"] = {
60474,
339945,
422532,
422533,
},
["Marchio del Prigioniero di Guerra"] = {
60480,
},
["Sguardo dell'Orda Nascosta"] = {
60481,
},
["Pendolo delle Correnti Telluriche"] = {
60482,
60483,
},
["Immagine dell'Anima del Drago"] = {
60485,
60486,
},
["Estratto di Potenza Negromantica"] = {
60487,
60488,
},
["Horde Paint Job"] = {
60489,
},
["Abbraccio del Ragno"] = {
60490,
60492,
},
["Alliance Paint Job"] = {
60491,
},
["Maledizione Morente"] = {
60493,
60494,
},
["Ruota la Testa di Putress"] = {
60496,
61219,
},
["Testa di Putress Tagliata"] = {
60497,
60498,
},
["Agonia del Cultista Caduto"] = {
60504,
},
["Furia del Cultista Caduto"] = {
60505,
},
["Sangue del Cultista Caduto"] = {
60506,
},
["Forza di Wrynn"] = {
60509,
60964,
73762,
73824,
73825,
73826,
73827,
73828,
},
["Preservatore delle Anime"] = {
60510,
},
["Teletrasporto di Massa Superiore"] = {
60516,
61225,
61239,
82104,
87999,
243495,
243496,
},
["Talismano della Divinità Troll"] = {
60517,
},
["Tocco del Troll"] = {
60518,
},
["Scintilla di Vita"] = {
60519,
60520,
142676,
142694,
142695,
144876,
394552,
396306,
443176,
443177,
},
["Talismano Alato"] = {
60521,
},
["Alexstrasza - Sussurro"] = {
60522,
},
["Detonazione Bomba"] = {
60523,
137473,
},
["Statuetta Ieratica del Drago"] = {
60524,
60525,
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
60530,
},
["Creazione Materia Oscura"] = {
60531,
},
["Heart Explosion Effects"] = {
60532,
},
["Aggrappati"] = {
60533,
},
["Furia del Re dei Lich"] = {
60536,
},
["Anima dei Morti"] = {
60537,
60538,
},
["Sapphiron Achievement Check"] = {
60539,
},
["Presa Incatenata"] = {
60540,
170574,
180880,
320678,
},
["Instakill Chosen Zealot"] = {
60541,
},
["Vendetta di Koltira"] = {
60545,
},
["Evocazione: Raggio Messaggero Oscuro"] = {
60561,
},
["Evocazione: Messaggero Oscuro"] = {
60563,
},
["Summoning Stone Force Cast"] = {
60578,
},
["Summon Bunny"] = {
60579,
153766,
158465,
159082,
247290,
295023,
344206,
},
["Incantato"] = {
60580,
303631,
303632,
1292195,
},
["Portal Effect: Shadow Vault Escape"] = {
60585,
},
["Colpo di Lancia Vendicativa"] = {
60586,
},
["Colpo Fatale"] = {
60587,
60881,
127243,
127245,
127246,
138334,
142990,
1259197,
1265090,
},
["Morbo Corruttore"] = {
60588,
},
["Marcatore Impalato di Recente"] = {
60592,
},
["Recently Impaled Marker Clear"] = {
60594,
},
["Battle at Valhalas: Thane Banahogg's Leap Effect"] = {
60595,
},
["Attivatore Salute Bassa"] = {
60596,
},
["Impresa di Brann - FALLIMENTO!"] = {
60598,
},
["Bracciali del Freddo Selvaggio"] = {
60599,
},
["Elmo del Freddo Selvaggio"] = {
60600,
},
["Gambiere Oscure del Freddo Selvaggio"] = {
60601,
},
["Arthas 1"] = {
60602,
},
["Espelli Passeggero 1"] = {
60603,
64629,
68183,
77946,
80743,
125681,
130861,
},
["Pettorale Corazzato Oscuro del Freddo Selvaggio"] = {
60604,
},
["Stivalacci di Drago"] = {
60605,
},
["Polsiere Foderate della Genia Glaciale"] = {
60607,
},
["Elmo della Genia Glaciale"] = {
60608,
},
["Gambiere Oscure della Genia Glaciale"] = {
60611,
},
["Dalaran - Sewer Arena - Team Green Death Aura"] = {
60612,
},
["Corazza Foderata Oscura della Genia Glaciale"] = {
60613,
},
["Dalaran - Sewer Arena - Team Gold Death Aura"] = {
60614,
},
["Schiaccia Insetti"] = {
60620,
},
["Efficacia Superiore"] = {
60621,
},
["Bracciali di Nerubiano"] = {
60622,
},
["Elmo di Nerubiano"] = {
60624,
},
["Dalaran - Sewer Arena - Death Auras Maxed Out"] = {
60625,
},
["Assalto Necrotico"] = {
60626,
70659,
71951,
73975,
115803,
223829,
233408,
246248,
350508,
350509,
350510,
352848,
},
["Gambiere Oscure di Nerubiano"] = {
60627,
},
["Corazza Oscura di Nerubiano"] = {
60629,
},
["Calcaghiacci di Scaglie"] = {
60630,
},
["Mantello dei Venti Avversi"] = {
60631,
},
["Mantello dell'Assalitore del Ghiaccio"] = {
60637,
},
["Rivincita del Crepuscolo"] = {
60639,
},
["Cappa di Pelle di Nerub Durevole"] = {
60640,
},
["Sacca Milletasche"] = {
60643,
},
["Assaltamorte"] = {
60644,
},
["Pettorale Corazzato dell'Assalto Affilato"] = {
60649,
},
["Moneta di Titanio di Dalaran"] = {
60650,
},
["Guardaspalle Virulenti"] = {
60651,
},
["Bracciali dell'Anatema dell'Aquila"] = {
60652,
},
["Cancel Ride Vehicle Aura"] = {
60654,
},
["Cappuccio della Folgore Nera"] = {
60655,
},
["Cinturone della Folgore Nera"] = {
60658,
},
["Gambiere degli Assalti Viscerali"] = {
60660,
},
["Guanti Lunghi di Schiuma Marina"] = {
60665,
},
["Calzature di Scaglie di Jormungar"] = {
60666,
},
["Frantumatore"] = {
60668,
445861,
},
["Pettorale Corazzato di Scaglie Brade"] = {
60669,
},
["Spallacci di Cornopuro"] = {
60671,
},
["Icecrown Bomber. Airship Shield, on self"] = {
60674,
},
["Morso Pestilenziale"] = {
60678,
90789,
182888,
197358,
236810,
319370,
},
["Creazione Studio"] = {
60679,
60680,
60681,
},
["Scarica Infetta"] = {
60684,
},
["Massacro"] = {
60691,
82848,
114056,
114084,
160247,
206315,
253384,
315720,
320013,
320455,
320456,
323765,
323785,
324425,
324429,
330049,
330068,
330077,
330089,
330116,
330137,
330138,
330263,
333111,
336163,
336164,
339326,
396718,
397474,
441245,
1258602,
},
["Attributi Potenti"] = {
60692,
60694,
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
["Armatura Sbiadita"] = {
60708,
},
["MOTI, Redux: Past You's Whisper to Controller - Random"] = {
60709,
},
["Gambali Foderati dello Sventratore"] = {
60711,
},
["Stivaletti dello Sventratore"] = {
60712,
},
["Visual: Grab On"] = {
60713,
259039,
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
["Invia Odio all'Unità"] = {
60753,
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
["Salto a Sud"] = {
60783,
},
["Rescue Craft - Pick up Fallen Pilot"] = {
60784,
60817,
},
["Board Rescue Craft"] = {
60785,
},
["MOTI, Redux: Force Cast to Player of Summon Past You"] = {
60790,
},
["MOTI, Redux: Summon Past You"] = {
60791,
},
["Balzo alle Spalle"] = {
60793,
},
["Cloaked Peeps Visual Aura"] = {
60796,
},
["Velocità della Scimmia"] = {
60798,
},
["Summon Rescue Craft, Alliance"] = {
60801,
},
["Morsa Mandibolare"] = {
60802,
90908,
},
["Eject From Craft, Alliance"] = {
60805,
},
["MOTI, Redux: Past You's Whisper to Controller - Nozdormu"] = {
60807,
},
["Boarded Rescue Craft"] = {
60809,
},
["Visual: Thrust Spear"] = {
60810,
},
["MOTI, Redux: Past You's Whisper to Controller - Farewell"] = {
60811,
},
["MOTI, Redux: Past You's Despawn Timer"] = {
60812,
},
["WGA Phase"] = {
60815,
},
["Eject Player From Craft"] = {
60816,
},
["Creazione Resti di Alumeth"] = {
60820,
60822,
60823,
60824,
},
["Vincolato"] = {
60830,
77555,
151820,
162671,
193585,
263330,
274603,
285689,
288790,
312113,
317763,
327797,
333229,
337114,
337466,
337601,
337727,
347929,
347930,
350440,
469263,
1226440,
1231169,
1248669,
1251028,
1295456,
1312429,
1312464,
1312486,
1312488,
},
["Resti di Alumeth"] = {
60831,
},
["Gorilla Giocattolo"] = {
60832,
},
["Schianto d'Ombra"] = {
60833,
60835,
60848,
60849,
62659,
62660,
63277,
63721,
63722,
65269,
75902,
75903,
79056,
79117,
79118,
82755,
82756,
122744,
122753,
128203,
128205,
129132,
134251,
134260,
138862,
138863,
139312,
139351,
139353,
158819,
158821,
179524,
179525,
179527,
183164,
183165,
185046,
185047,
185048,
185059,
190817,
190819,
197783,
199915,
199916,
199917,
199918,
201120,
201121,
201920,
224177,
227383,
227384,
233217,
236445,
236790,
236792,
236806,
236807,
240015,
240017,
242633,
242635,
242636,
244974,
260306,
260308,
260310,
260311,
260313,
262903,
262904,
263108,
263109,
263110,
275410,
277233,
277235,
277540,
277545,
277584,
277585,
277586,
284411,
284412,
288894,
288896,
288897,
288898,
293776,
293777,
294220,
294221,
294224,
296972,
296974,
296975,
308466,
308467,
310124,
312682,
312683,
312684,
312687,
312688,
314754,
314755,
314759,
329606,
361441,
361987,
425364,
1240715,
1240716,
1240719,
1240728,
1240729,
1240731,
1256530,
1256533,
1259126,
},
["Ping Alumeth Summon Bunny"] = {
60834,
},
["Reset Alumeth Bunny"] = {
60836,
},
["Razzomobilina da Corsa Affidabile"] = {
60838,
},
["Mystery of the Infinite: Hourglass of Eternity Dies"] = {
60839,
},
["Mystery of the Infinite: Hourglass of Eternity Dies - Quest Fails"] = {
60840,
},
["Smantella Armatura"] = {
60842,
158686,
1214733,
},
["Summon Rescue Craft, Horde"] = {
60843,
},
["Eject From Craft, Horde"] = {
60844,
},
["Fiala Corrosiva"] = {
60846,
313108,
},
["Sequenza Esplosioni Aeronave"] = {
60852,
},
["Esplosioni Aeronave"] = {
60853,
},
["Airship Explodes, BIG"] = {
60855,
},
["Torretta Lanciarazzi TF-Xplosiva"] = {
60856,
},
["Visuale Risucchio d'Anima"] = {
60857,
},
["Airship Explodes, HUGE"] = {
60860,
},
["Esplosioni Aeronave con Palla di Fuoco"] = {
60861,
},
["Fly State Visual"] = {
60865,
},
["Frantumazione Potente"] = {
60868,
212337,
},
["Mirapulita Nesingwary 4000"] = {
60874,
},
["Punta Scheggiata"] = {
60876,
},
["WGA Detect Invis"] = {
60877,
},
["WGA Invis"] = {
60878,
},
["Cosmetic Enchant Cast"] = {
60888,
},
["Tiro delle Fiamme"] = {
60890,
142449,
},
["Ricerca Alchemica - Nordania"] = {
60893,
},
["Schiacciamento di Scudo"] = {
60897,
60899,
},
["Portal Effect: Naz'anak Exit"] = {
60905,
},
["[DND] Dalaran - Shop Keeper Greeting"] = {
60909,
60912,
60913,
60917,
61354,
},
["Assalto Terminato"] = {
60918,
},
["Pioggia di Rocce"] = {
60919,
60923,
82738,
},
["Player Finished Sortie (DND)"] = {
60920,
},
["Generic Quest Invisibility 3"] = {
60921,
},
["Generic Quest Invisibility Detection 3"] = {
60922,
},
["Necrotic Aura Pre Warning"] = {
60929,
},
["Infuocato"] = {
60935,
102045,
102056,
102057,
134647,
202169,
219589,
219594,
238150,
244473,
248815,
269943,
371875,
372450,
411754,
413488,
1257343,
1257348,
1257349,
1257350,
1271320,
},
["Stendardo Infuocato"] = {
60938,
},
["Icecrown Airship - H - Attack - 02b Cannon Explosion, Shield"] = {
60942,
},
["WGA Invis Portal"] = {
60943,
},
["Aura Colpo di Precisione"] = {
60948,
},
["Cosmetic Fire Cast"] = {
60958,
},
["Quest Credit - Bombardment Infantry"] = {
60961,
},
["Utilizza Cannone della Torre"] = {
60962,
},
["See Quest Brann Bronzebeard (TOI)"] = {
60963,
},
["Quest Credit to Player - Bombardment Infantry"] = {
60965,
},
["Utilizza Veicolo di Lungoinverno"] = {
60968,
},
["Tappeto Volante"] = {
60969,
61451,
},
["Tappeto Volante Magnifico"] = {
60971,
61309,
},
["Quest Credit - Bombardment Captain"] = {
60972,
},
["Quest Credit to Player - Bombardment Captain"] = {
60973,
},
["Nube Minacciosa"] = {
60977,
60978,
60984,
},
["Quest Credit - Bombardment Gargoyle"] = {
60979,
},
["Quest Credit - Bombardment Frost Wyrm"] = {
60980,
},
["Quest Credit to Player - Bombardment Gargoyle"] = {
60981,
},
["Quest Credit to Player - Bombardment Frost Wyrm"] = {
60982,
},
["Bengala Luminoso"] = {
60983,
},
["Folgore Oscura"] = {
60985,
223939,
223944,
223946,
},
["Medaglione dell'Eroismo"] = {
60986,
},
["Evocazione: Nube Minacciosa"] = {
60987,
},
["Fusciacca Glaciale"] = {
60990,
},
["Tonaca Glaciale"] = {
60993,
},
["Pianelle Glaciali"] = {
60994,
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
["Player Summon Bunny 01"] = {
61001,
},
["Stivali di Scaglie Ghiacciate"] = {
61002,
},
["Chiave dell'Iride Focalizzante"] = {
61003,
},
["Chiave Eroica dell'Iride Focalizzante"] = {
61004,
},
["Summon PC Bunny 01"] = {
61007,
},
["Corazza Foderata della Rovina dei Ghiacci"] = {
61008,
},
["Cinturone della Rovina dei Ghiacci"] = {
61009,
},
["Stivaletti della Rovina dei Ghiacci"] = {
61010,
},
["Aura dell'Acume Migliorata"] = {
61011,
},
["Iride Aperta"] = {
61012,
},
["Potenzia Lama Runica"] = {
61015,
336894,
},
["Lama Runica Potenziata"] = {
61016,
},
["Player Summon Bunny 02"] = {
61018,
},
["Razzomobilina da Corsa Rapida"] = {
61021,
},
["Razzomobilina da Corsa Pesante"] = {
61022,
},
["Visuale Dono di Alexstrasza"] = {
61023,
},
["Summon PC Bunny 02"] = {
61026,
},
["Icecrown Airship - H - Attack - Cannon Ball Drop"] = {
61027,
},
["Raggio Dono di Alexstrasza"] = {
61028,
},
["Camera Shake - Tremor (Short)"] = {
61029,
},
["Trenino Giocattolo"] = {
61031,
61551,
},
["Forma di Fontina Stagionata di Dalaran"] = {
61033,
},
["Creazione Fontina Stagionata di Dalaran"] = {
61034,
},
["Forma di Emmental di Dalaran"] = {
61035,
},
["Creazione Emmental di Dalaran"] = {
61036,
},
["Pane Fresco di Dalaran"] = {
61038,
},
["Creazione Fetta di Pane Fresco di Dalaran"] = {
61039,
},
["Dita dei Dannati"] = {
61040,
},
["Pugno Brutale"] = {
61041,
},
["Frantumazione Mortale"] = {
61042,
},
["Il Ritorno di Sindragosa"] = {
61043,
},
["Bottiglia di Rosso di Dalaran"] = {
61045,
},
["Creazione Bicchiere di Rosso di Dalaran"] = {
61046,
},
["Bottiglia di Bianco di Dalaran"] = {
61047,
},
["Creazione Bicchiere di Bianco di Dalaran"] = {
61048,
},
["Bottiglia di Rosso di Dalaran Invecchiato"] = {
61050,
},
["Creazione Bicchiere di Rosso Invecchiato di Dalaran"] = {
61051,
},
["Barile di Bianco di Dalaran"] = {
61052,
},
["Barile di Rosso di Dalaran"] = {
61053,
},
["Aura dell'Occhio dell'Eternità"] = {
61054,
},
["Evocazione: Ragni delle Ossa"] = {
61055,
61056,
},
["Barile di Rosso di Dalaran Invecchiato"] = {
61057,
},
["Bottiglia di Rosso di Dalaran Barricato"] = {
61063,
},
["Creazione Bicchiere di Rosso di Dalaran Barricato"] = {
61064,
},
["Barile di Rosso di Dalaran Barricato"] = {
61067,
},
["Calcio Puntato Putrido"] = {
61080,
},
["Spiriti dei Dannati"] = {
61082,
126420,
},
["Arthas 1 Forcecast"] = {
61083,
},
["Evocazione: Arma Runica Danzante"] = {
61086,
},
["Orda di Zombi"] = {
61088,
61089,
61098,
61099,
},
["Combatti il Fuoco"] = {
61093,
},
["Detonazione della Piaga"] = {
61095,
73079,
78367,
194425,
},
["Incarnazione"] = {
61097,
61108,
117679,
412761,
421830,
421831,
431905,
},
["Uccisioni Confermate"] = {
61100,
},
["Cuore Trafitto"] = {
61101,
},
["Calcio Meccanico"] = {
61110,
65071,
133169,
},
["Pierced Heart Dummy"] = {
61113,
},
["Sparizione Arthas"] = {
61114,
},
["Panciata Piumata"] = {
61115,
125384,
130677,
131089,
146450,
146458,
256500,
256502,
},
["Iscrizione Magistrale dell'Ascia"] = {
61117,
},
["Iscrizione Magistrale delle Rupi"] = {
61118,
},
["Iscrizione Magistrale del Pinnacolo"] = {
61119,
},
["Iscrizione Magistrale della Tempesta"] = {
61120,
},
["Sparizione Brann"] = {
61121,
},
["Ingestione"] = {
61123,
61124,
},
["Respiro del Morbo"] = {
61125,
},
["Esplosione del Morbo"] = {
61126,
},
["Uccisioni Riportate"] = {
61127,
},
["Cappuccio del Cultista"] = {
61131,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
