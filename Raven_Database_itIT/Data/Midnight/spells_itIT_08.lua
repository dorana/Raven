local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "itIT" then return end

local spells = {
["Area Scoperta di Arnokk"] = {
161410,
},
["Espulsione Magia: Gelo"] = {
161411,
172747,
172813,
177709,
},
["Garrison - Fishing Shack - Create Fish Shipment"] = {
161412,
},
["Orotron 5000"] = {
161414,
162218,
},
["Inizio Combattimento"] = {
161415,
161426,
306793,
317307,
317319,
},
["Immunità Ogre"] = {
161417,
},
["Teach Taxi Node: Wor'gol"] = {
161419,
},
["Evocazione: Morketh"] = {
161420,
162188,
162189,
162192,
162331,
},
["Nella Fossa"] = {
161423,
178129,
1308041,
},
["Tubero di Radice di Stella"] = {
161427,
161495,
},
["No Mirror Image Test"] = {
161434,
},
["Creazione Giglio Stella Intatto"] = {
161435,
},
["Poison Spit Periodic Buff"] = {
161436,
},
["Missione: Pattugliamento di Fuocogelo"] = {
161438,
},
["Illusione di Torvaluna"] = {
161440,
},
["Minion Proc Spell"] = {
161441,
163410,
},
["Cancel Minion Proc Spell"] = {
161442,
163411,
},
["Sputo Rimbalzante"] = {
161443,
161444,
161451,
161453,
161462,
},
["Sputo Indebolente"] = {
161445,
},
["Test for Jon"] = {
161454,
},
["<Recipe Template>"] = {
161455,
},
["AI Minion Clear Target"] = {
161456,
},
["Poltiglia Rimbalzante"] = {
161465,
161466,
161467,
161468,
161470,
},
["Melma Rimbalzante"] = {
161471,
161472,
161473,
161475,
161476,
161478,
},
["Ricompensa Cieca"] = {
161474,
161479,
161502,
176773,
176776,
249681,
249682,
249684,
249852,
},
["Instabilità Rimbalzante"] = {
161480,
161481,
161482,
161483,
161485,
},
["Difensore Zelante"] = {
161493,
},
["Garrison Building Skip Construction Time - Large Plot 1"] = {
161494,
},
["Seme Rimbalzante"] = {
161503,
161504,
161505,
161507,
},
["Soffio Mefitico"] = {
161509,
215820,
215825,
251355,
261716,
290241,
},
["Soffio Fetido"] = {
161510,
161511,
161512,
},
["Luce della Verità"] = {
161513,
161515,
209196,
335059,
},
["Verticle Hang"] = {
161514,
161516,
},
["Soffio Putrido"] = {
161517,
161519,
161520,
},
["Soffio Persistente"] = {
161521,
161524,
161525,
161526,
161528,
171233,
},
["Manichino d'Allenamento Meccanico"] = {
161522,
},
["Shooting Gallery Client Scene"] = {
161523,
278470,
},
["Abbandono Torretta"] = {
161529,
},
["Spora Instabile"] = {
161532,
},
["Clear Tiger Pits Teleport"] = {
161536,
161537,
178130,
178131,
},
["Spawn K'ara Visual"] = {
161538,
},
["Malattia d'Ombra"] = {
161542,
170694,
170695,
},
["Evocazione: Nadur"] = {
161546,
},
["Elisir di Dragolosa"] = {
161548,
},
["Garrison - Orc Male - Carrying Stone"] = {
161555,
},
["Spiumatura"] = {
161556,
196672,
386066,
},
["Energia Diffusa"] = {
161558,
161588,
161589,
},
["Ping Peon"] = {
161566,
},
["Soffio Caricato"] = {
161569,
161572,
162239,
162254,
},
["Ping Peasant"] = {
161573,
},
["Energia Traboccante"] = {
161574,
161576,
161612,
161700,
163471,
163473,
173029,
263972,
390218,
394195,
},
["Impatto Caricato"] = {
161575,
161579,
161580,
},
["Razzia del Vuoto"] = {
161590,
},
["Apparizione Spore"] = {
161593,
424005,
424008,
},
["Urto di Ferro"] = {
161602,
161603,
161604,
161615,
161616,
161617,
},
["Scodella di Sangue"] = {
161606,
},
["Fessura: Scintille"] = {
161607,
},
["Incantesimo del Fiore"] = {
161609,
165960,
165966,
165973,
165976,
},
["Pylon Spell Effect"] = {
161614,
161638,
},
["Altar Altercation: Summon Aura"] = {
161625,
},
["Saberon Follower - Interaction Spell"] = {
161628,
},
["Bomba Fusa"] = {
161630,
161631,
161634,
161635,
},
["Ping Pylon - Insert Crystal [INTERNAL ONLY]"] = {
161636,
},
["Sull'Altare"] = {
161637,
},
["Comparsa Frammento"] = {
161639,
},
["Scaglie Elettrificate"] = {
161640,
214480,
214481,
256111,
256113,
272658,
272659,
},
["Cucciolo di Pavone Regale"] = {
161643,
},
["Trasporto Cristallo"] = {
161644,
164379,
179875,
250309,
369753,
369769,
369797,
371552,
408554,
408568,
},
["Camaleonte"] = {
161645,
163702,
163703,
163704,
165400,
165453,
165454,
165457,
},
["Glowy (Red)"] = {
161646,
},
["Evocazione: Frammento di Geode"] = {
161649,
},
["Summon Root Effect Bunny"] = {
161657,
},
["Trigger Multi Spells - Clip King Deathbloom Complete"] = {
161658,
},
["Tuono Risonante"] = {
161659,
161660,
161662,
161663,
},
["The Chase Continues: Summon Aura (H)"] = {
161666,
},
["The Chase Continues: Summon Aura (A)"] = {
161667,
},
["Shields Down!: Arkonite Crystal Explosion"] = {
161669,
},
["Evocazione: Hataaru"] = {
161671,
165611,
},
["Mo'mor Might Know: Rappelling Rope - Up"] = {
161672,
},
["Lancia Esplosiva"] = {
161675,
163445,
189460,
189463,
229052,
229053,
229055,
},
["A Choice to Make: Stables Tracking Event Quest Complete - Horde 01"] = {
161681,
},
["A Choice to Make: Workshop Tracking Event Quest Complete - Horde 01"] = {
161682,
},
["A Choice to Make: Choice - Stables/Workshop - Horde"] = {
161683,
},
["Sparizione Hataaru"] = {
161685,
},
["Evocazione: Arcimago Khadgar"] = {
161686,
161737,
161749,
161752,
161753,
180394,
182193,
199896,
},
["Ping Tiger"] = {
161687,
161688,
},
["Gemito Lugubre"] = {
161689,
},
["Abilità della Guarnigione"] = {
161691,
},
["Garrison Ability Override"] = {
161693,
161694,
162130,
162131,
166498,
166499,
166500,
166502,
168474,
168478,
170098,
170109,
171333,
171334,
},
["Bleeding Hollow: Khadgar Leaves"] = {
161695,
},
["Moltenrock Cosmetic Statue"] = {
161696,
161698,
},
["Fratelli nella Pietra"] = {
161697,
},
["Evocazione: Guardiano del Kirin Tor"] = {
161704,
161751,
},
["Primary Pylon Powerup Effects"] = {
161706,
},
["Disenchant Helper (DO NOT DISPLAY)"] = {
161710,
},
["Merenda"] = {
161711,
},
["Occhio della Tigre"] = {
161716,
196607,
196608,
282716,
284678,
},
["Secondary Pylon Powerup Effects"] = {
161720,
},
["Tertiary Pylon Powerup Effects"] = {
161721,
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
183009,
183010,
185996,
200886,
213358,
216299,
220365,
222425,
229136,
232642,
233343,
239123,
245804,
250590,
255746,
282722,
282987,
303468,
303469,
306515,
312176,
312178,
326775,
326776,
326777,
326778,
329244,
329246,
329248,
333060,
334109,
334415,
334427,
335564,
341125,
342643,
343140,
344641,
362779,
369903,
389545,
416102,
416761,
448197,
448199,
448210,
460053,
460382,
462501,
471271,
1224043,
1227635,
1231036,
1233921,
1233934,
1233971,
1233975,
1235241,
1235242,
1237150,
1239596,
1241418,
1245598,
1247033,
1259858,
1259884,
1266015,
1266194,
1266198,
1266202,
1268894,
1268909,
1268911,
1268927,
1270119,
1270127,
1270128,
1275544,
1283520,
1283521,
1284540,
1284545,
1290753,
1311052,
1311728,
1311749,
1311753,
1311770,
1311779,
1311789,
1319653,
1320019,
1320547,
1320621,
1321347,
1324000,
1324047,
1324129,
1324275,
},
["Sintonia con l'Essenza"] = {
161724,
375722,
},
["Evocazione: Pilone Primario"] = {
161725,
},
["Evocazione: Pilone Secondario"] = {
161726,
},
["Evocazione: Pilone Terziario"] = {
161728,
},
["Depredabile"] = {
161733,
},
["Pack Boar"] = {
161734,
},
["Evocazione: Razziacieli Spinaferrea"] = {
161738,
},
["Grant Alchemy Mission"] = {
161739,
},
["Cosmetic - SitChairLow and Eat Meat Breakable"] = {
161740,
},
["Evocazione: Luminrath"] = {
161741,
162384,
},
["Hold Picket Sign"] = {
161764,
},
["Ascia di Ferro"] = {
161765,
},
["6FX Falò"] = {
161766,
252723,
},
["Globo Guardiano"] = {
161767,
161768,
215900,
215901,
},
["Bleeding Hollow: Kilrogg Reveal"] = {
161771,
},
["Gas Putrido"] = {
161774,
240870,
240871,
},
["Estrazione di Gas"] = {
161775,
},
["Evocazione: Evocatore Luminrath"] = {
161776,
161777,
161897,
162326,
162327,
162328,
},
["Sguardo del Principe Nero"] = {
161780,
},
["Felbark Spawn Cosmetics"] = {
161782,
},
["Void Precast Omni"] = {
161783,
},
["Bagno di Fiamme"] = {
161784,
209250,
378066,
378067,
},
["Punto d'Attacco della Mano"] = {
161785,
},
["Debug - Garrison - Impose Need, Enemy Objective (Run) Self"] = {
161786,
},
["Garrison - Attack - Lightning Strike - Cosmetic"] = {
161790,
283299,
},
["Evocazione: Servitore Astrale"] = {
161793,
},
["Cuore del Valoroso"] = {
161795,
},
["Soffio Tonante"] = {
161796,
161801,
165817,
171900,
171902,
171914,
196198,
371276,
},
["Evocazione: Scrutastelle di Lunacerea"] = {
161799,
},
["Veleno del Gelo"] = {
161809,
},
["Sputo Nocivo"] = {
161811,
161824,
161827,
161833,
176035,
176037,
204970,
204973,
204974,
204976,
474069,
474072,
},
["Tuono Crepitante"] = {
161814,
161815,
161817,
161819,
197324,
197326,
203201,
409834,
},
["Evocazione: Scavatore Goblin"] = {
161829,
161830,
161831,
161832,
},
["Forniture d'Ingegneria"] = {
161836,
},
["Rete di Fili di Ghiaccio"] = {
161844,
161852,
},
["Rombo del Tuono"] = {
161845,
161848,
161849,
161871,
273076,
273077,
280400,
392640,
392641,
392642,
454026,
1316716,
},
["Rapporto d'Inventario di Spaccabrugole"] = {
161864,
},
["Rapporto d'Inventario di Skaggit"] = {
161866,
},
["Pesky Imp Summon"] = {
161872,
},
["Tuono a Cascata"] = {
161873,
161874,
161875,
161876,
},
["Garrison - Cosmetic - Orc - Accessory"] = {
161885,
},
["Validate"] = {
161888,
161941,
162187,
162193,
162194,
162329,
162782,
162933,
162934,
162936,
},
["Campo d'Interruzione"] = {
161889,
161934,
162325,
162779,
254771,
},
["Terreno Gelato"] = {
161894,
178583,
},
["Eruzione di Gelo"] = {
161895,
161896,
179156,
377608,
},
["Evocazione: Khadgar"] = {
161898,
161916,
189902,
191739,
202367,
230064,
},
["Take the Hill: Summon Aura"] = {
161899,
},
["Runa Spezzavile"] = {
161901,
},
["Garrison - Force Banter"] = {
161908,
},
["Generic - Face Random StringID (100 yds)"] = {
161917,
},
["Terreno Ardente"] = {
161918,
163422,
},
["Furia del Vendicatore"] = {
161919,
165903,
326470,
},
["Generic - Burning Blade Blademaster Back Banner (Orc Male)"] = {
161926,
},
["Generic - Burning Blade Blademaster Back Banner (Orc Female)"] = {
161927,
},
["Not Without My Honor: Horde - Open Fake Chest Kill Credit"] = {
161928,
},
["Masticazione Penetrante"] = {
161932,
161933,
170487,
170489,
171231,
},
["Evocazione: Abiuratrice Belmara"] = {
161935,
161936,
161942,
162780,
162781,
162786,
},
["Masticazione Travolgente"] = {
161937,
161939,
},
["Disciplina Sotto Tiro"] = {
161945,
},
["The Crone: Summon Reshad Actor Outro"] = {
161951,
},
["Shadow Terror Arrival"] = {
161954,
},
["Masticazione Divorante"] = {
161955,
161967,
},
["Evocazione: Dimostrante Goblin"] = {
161958,
161959,
161960,
161961,
161962,
161964,
},
["Evocazione: Apparizione Oscura"] = {
161963,
},
["Evocazione: Caposquadra Thazwix"] = {
161965,
},
["The Crone: Summon Percy Actor Outro"] = {
161966,
},
["Clear All Shapeshifts, Transforms and Mirror Images"] = {
161969,
},
["Morso Penetrante"] = {
161970,
161971,
1290565,
},
["Morso Travolgente"] = {
161973,
161975,
270424,
270425,
270427,
},
["Sergeant Create Area Trigger"] = {
161976,
},
["Strike Broken Scene"] = {
161977,
},
["Morso Divorante"] = {
161979,
161982,
278671,
},
["Weapon Visual"] = {
161983,
161991,
161992,
161994,
161998,
161999,
174112,
174113,
174114,
175311,
175312,
175316,
177850,
377318,
383160,
},
["Rabbia di Ferro"] = {
161985,
},
["Razziatore di Ferro"] = {
161987,
161989,
162000,
162458,
162459,
169087,
186246,
},
["Cosmetic Green Fire - MRN"] = {
161988,
179802,
},
["Hataaru Tracking Aura"] = {
161993,
},
["Cosmetic Fel Fireball"] = {
161995,
},
["Nastri Trasportatori"] = {
162011,
},
["Ispirazione Eroica"] = {
162026,
184264,
234042,
299825,
},
["Captain Create Area Trigger"] = {
162027,
},
["Infusione d'Anima"] = {
162028,
309768,
313830,
},
["Lunarblossom Visual"] = {
162029,
},
["Despawn All Pylons"] = {
162053,
},
["Evocazione: Zukaza"] = {
162054,
},
["Giudizio del Carceriere"] = {
162056,
},
["Coda"] = {
162073,
255372,
255373,
296796,
306470,
306471,
306473,
1305941,
1305942,
},
["Spira Fiammeggiante"] = {
162078,
175371,
},
["Zanne Fredde"] = {
162079,
162081,
},
["Impatto profondo"] = {
162082,
162101,
162102,
162104,
},
["Permanent Feign Death (Burned)"] = {
162084,
166794,
301208,
301421,
301422,
302713,
},
["Ascia di Ferro Infusa"] = {
162085,
162090,
162091,
162092,
162097,
},
["Garrison - Attack - Assign Invasion Kill Credit"] = {
162094,
},
["Scene: Gyrocopter Carry Crate"] = {
162103,
},
["Torcia Fiammeggiante"] = {
162110,
},
["Colpo Fenditerra"] = {
162111,
},
["Vediamoci nella Caverna"] = {
162115,
167925,
},
["Guida: Disimpegno"] = {
162116,
},
["Arrived at Gormaul"] = {
162117,
},
["Cosmetic - Fire FX - Smoldering"] = {
162121,
180075,
},
["Stampo Intelligente"] = {
162123,
},
["Presse Intelligenti"] = {
162124,
162223,
162690,
162730,
},
["Pavimento Collassato"] = {
162125,
},
["Scene: Recovercopter Carry Crate"] = {
162126,
},
["Warm Up Fate of Karabor Scenario"] = {
162129,
},
["Scelta Maestro"] = {
162134,
171738,
183257,
},
["Cinghiale del Gelo Meccanico"] = {
162135,
162210,
},
["Despawn Self and Summons"] = {
162159,
},
["Fase 2 - Balzo"] = {
162161,
},
["Punto Strategico"] = {
162162,
},
["Trigger Borka to Charge"] = {
162164,
},
["Fioritura di Razzi"] = {
162167,
162385,
162386,
},
["Gancio e Fune"] = {
162168,
162169,
162173,
162330,
},
["Riposizionamento"] = {
162171,
162571,
263992,
263997,
264298,
264300,
309322,
317259,
344929,
347427,
351057,
354263,
354264,
367351,
417944,
417952,
417954,
418020,
418021,
418022,
427812,
461092,
461097,
461116,
461117,
463022,
463053,
466604,
1217879,
1252702,
1266207,
1266214,
},
["Root Between Position Changes"] = {
162172,
},
["Rintracciamento Recupero Rifornimenti"] = {
162176,
162177,
162931,
162932,
},
["Prized Repossessions Tracking"] = {
162178,
162179,
162928,
162929,
},
["Punching Through Tracking"] = {
162180,
162181,
162926,
162927,
},
["Espulsione Magia: Ombra"] = {
162184,
163580,
},
["Espulsione Magia: Fuoco"] = {
162185,
163582,
172685,
},
["Espulsione Magia: Arcano"] = {
162186,
162397,
162398,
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
169140,
},
["Centrifuga del Tunnel Spaziotemporale"] = {
162216,
},
["Fulminatore a Scambio"] = {
162217,
},
["Spazzata Vincolante"] = {
162227,
},
["Armatura Rovente"] = {
162231,
177704,
177705,
306015,
334456,
},
["Evocazione: Guardiano del Rospo"] = {
162241,
},
["Morso del Demone"] = {
162243,
190226,
344859,
472554,
},
["Armatura Cauterizzata"] = {
162249,
},
["Pergamena"] = {
162250,
174779,
275480,
275628,
},
["Manufatto degli Altomaglio"] = {
162253,
162255,
162266,
},
["Scene: Morketh Runs Off"] = {
162260,
},
["Congedo Rospo Fangoso"] = {
162262,
},
["Quest - Mage Portal Explosion Part 1"] = {
162267,
},
["Distruzione del Portale"] = {
162268,
164131,
},
["Scene: Morketh Scale Wall"] = {
162269,
},
["Sfondaterra"] = {
162271,
162304,
162467,
162472,
162972,
163933,
170573,
1213694,
1213695,
1215850,
1215852,
},
["Challenge of the Masters: Blade Pulled Horde Kill Credit"] = {
162272,
},
["Dimostrazione di \"Pietà\""] = {
162273,
170792,
},
["Montagna Vivente"] = {
162287,
},
["Accrescimento"] = {
162288,
162893,
356305,
364569,
407876,
411932,
},
["Armamento Potenziato"] = {
162293,
162336,
162337,
},
["Pietra Vivente"] = {
162302,
162303,
162305,
162307,
},
["Mutato"] = {
162313,
290218,
290886,
290908,
290911,
290918,
290921,
290924,
290927,
290930,
290933,
290936,
290939,
290942,
290945,
290948,
290951,
290954,
290958,
290961,
290964,
290967,
290970,
290976,
290979,
290982,
290985,
290988,
290991,
290994,
290997,
291000,
291003,
291006,
291009,
291012,
291015,
291018,
291021,
291024,
291027,
291030,
291033,
291036,
291039,
291042,
291045,
291048,
291051,
291054,
291057,
291631,
291632,
291633,
291634,
291635,
291636,
291637,
291638,
291639,
291640,
291642,
291643,
291644,
291645,
291646,
291647,
291648,
291649,
291650,
291651,
291652,
291653,
291654,
291655,
291656,
291657,
291658,
291659,
291661,
291662,
291663,
291664,
291665,
291666,
291667,
291668,
291669,
291670,
291671,
291672,
291673,
291674,
291675,
291676,
291677,
291678,
291679,
1237987,
1237988,
},
["Passaggio Sicuro"] = {
162315,
},
["Distruzione Cristallo Astrale"] = {
162316,
},
["Quest Complete - Tracking Quest - Stealthed Rangari"] = {
162317,
},
["Ruggito Potenziante"] = {
162321,
312428,
},
["Permanent Feign Death (Untrackable, Uninteractible, Immune)"] = {
162323,
},
["Bomba di Giovite"] = {
162332,
177455,
},
["Granata Fumogena"] = {
162334,
},
["Congela Polmoni"] = {
162339,
},
["Nube Cristallina"] = {
162346,
162347,
162370,
162371,
452205,
452210,
452934,
454011,
},
["Segnalazione Lanciamacigni"] = {
162352,
162354,
162376,
162430,
162515,
162550,
},
["Conversione in Risorse per la Guarnigione"] = {
162367,
170888,
175836,
176549,
189386,
},
["Garrison - Cosmetic - Added Currency"] = {
162368,
},
["Missile Pods"] = {
162372,
},
["Ritorno a Terra"] = {
162373,
162374,
203379,
},
["Flagquest"] = {
162389,
},
["Consume Astrapi Cluster"] = {
162401,
},
["Perla Graziosa"] = {
162402,
},
["Tintura Mutagena"] = {
162403,
},
["Raffica di Missili X21-01A"] = {
162407,
162422,
162423,
},
["Sollevato"] = {
162410,
},
["Spruzzo Rovente"] = {
162421,
},
["TEST SPELL"] = {
162425,
316945,
},
["Shiny Bauble Buff TEST"] = {
162426,
},
["Nella Distorsione Fatua"] = {
162427,
170305,
172082,
172330,
230298,
},
["Mod Scale -50%"] = {
162428,
},
["Evocazione: Melma di Lava"] = {
162429,
162453,
162454,
162456,
170117,
},
["Ga'nar Shovel Visual"] = {
162431,
},
["Cosmetic - Shadowy Windwalk State"] = {
162436,
163728,
},
["I Help Ya Kill Dem: Kajassa Summon Controller"] = {
162441,
},
["Cosmetic - Sit and Drink Breakable Effect"] = {
162442,
265885,
280986,
1249255,
},
["Cosmetic - SitGround and Drink Breakable"] = {
162443,
},
["I Help Ya Kill Dem: Summon Shadow Hunter Kajassa"] = {
162444,
},
["Generic - 1H Melee Instakill"] = {
162445,
},
["Shadow Hunter Kajassa: Hex Instakill"] = {
162446,
},
["Shadow Hunter Kajassa: Lightning Instakill"] = {
162447,
},
["Evocazione: Gruppo di Astrapi"] = {
162449,
},
["Mod Scale -70%"] = {
162457,
},
["Cosmetic - Spirit Rises from the Corpse (Not on player)"] = {
162462,
},
["Ammasso Instabile"] = {
162465,
162466,
},
["Evocazione: Vulaa"] = {
162470,
},
["Trigger Multi Spells - Loola's Love Complete"] = {
162471,
},
["Garrison - Goblin Explosive Charge"] = {
162473,
},
["Garrison - Goblin Explosive Charge - Detonate"] = {
162474,
},
["Sconvolgimento Tettonico"] = {
162475,
162510,
178568,
},
["Trappola d'Acciaio"] = {
162480,
162487,
162488,
162496,
287194,
287209,
287218,
432625,
432627,
432783,
432784,
432786,
432787,
432790,
432791,
},
["Garrison - Goblin Explosive Charge, Self"] = {
162481,
},
["Composizione Schema dello Spaccaborghi"] = {
162483,
162484,
162485,
162486,
},
["Acquisizione Bersagli"] = {
162489,
162491,
162507,
},
["Eliminatore VX18-B"] = {
162494,
162500,
162509,
162513,
},
["Feticcio di Samedi"] = {
162495,
},
["The Blessing of Samedi: Shadow Hunter J'wan - Play Scene"] = {
162503,
},
["The Blessing of Samedi: Shadow Hunter Maloa - Play Scene"] = {
162504,
},
["The Blessing of Samedi: Shadow Hunter Spar'kuhl - Play Scene"] = {
162505,
},
["Raccolta Larva"] = {
162517,
},
["Pilastro di Terra"] = {
162518,
162519,
162520,
162522,
166024,
171045,
370991,
371187,
372322,
372323,
373055,
396343,
397130,
397134,
},
["Uovo di Ikky Schiuso"] = {
162521,
},
["Guerriero Colossale di Ferro"] = {
162523,
162547,
},
["Guarnigione: Capanno da Pesca"] = {
162524,
},
["Apprendi Specializzazione Guarnigione: Spedizione di Pesce"] = {
162527,
},
["Tornado di Giada Rinfrescante"] = {
162530,
196725,
457397,
},
["Munizioni Esotiche"] = {
162534,
},
["Warm Up Battle for Shattrath Scenario"] = {
162535,
162733,
},
["Munizioni Incendiarie"] = {
162536,
162541,
173832,
},
["Munizioni Avvelenate"] = {
162537,
162543,
170661,
173831,
},
["Munizioni Gelide"] = {
162539,
162546,
173833,
205784,
205785,
},
["Blackrock: Blackhand Reveal"] = {
162540,
},
["Periodic Taunt Impact (Head - Orange - No Sound)"] = {
162542,
162544,
},
["TEMPLATE - Gender Specific Transform"] = {
162549,
},
["Trasformazione Troll"] = {
162551,
},
["Notte Eterna"] = {
162552,
440689,
442275,
442276,
442277,
442278,
442584,
464923,
},
["Trasformazione Agrea"] = {
162553,
},
["Potenza del Geode"] = {
162560,
},
["Dietro il Velo"] = {
162563,
},
["Elisir delle Ombre Maggiore"] = {
162565,
},
["Trillium Geode Death Tracker"] = {
162566,
281709,
},
["Evocazione: Maghi del Kirin Tor"] = {
162567,
162643,
162646,
184950,
},
["Pergamena del Teletrasporto di Massa"] = {
162568,
164202,
164203,
},
["Forza dello Spezzatore"] = {
162569,
},
["Fumo del Missile"] = {
162572,
},
["Consegna Schemi"] = {
162573,
},
["Aiuto Nani"] = {
162575,
},
["Garrison Activate Building Test"] = {
162582,
},
["Annientamento Astrale"] = {
162586,
162597,
162599,
},
["AICast Targetting Template"] = {
162587,
170119,
},
["Salva di Fumi Tossici"] = {
162589,
162600,
162644,
},
["Consume Spore"] = {
162592,
},
["Cosmetic - Archimonde Fire (Sha)"] = {
162598,
},
["Prize Visual"] = {
162601,
},
["Ashran Horde QA Test Area Trigger"] = {
162603,
},
["Ashran Alliance QA Test Area Trigger"] = {
162607,
},
["Temp Earth Fury Wall Spawn"] = {
162613,
},
["Purezza Lunare"] = {
162620,
162652,
282773,
282774,
282786,
},
["Pressione Detonatore"] = {
162626,
},
["Vertex Shade Black (Allow While Dead)"] = {
162629,
},
["Consume Prey"] = {
162636,
},
["Evocazione: Gar'rok"] = {
162645,
},
["Shields Up!: Telaari Crystal Glow"] = {
162648,
},
["Evocazione: Agrea"] = {
162650,
},
["Evocazione: Aura Agrea"] = {
162654,
},
["Ashran Currency Reset"] = {
162656,
},
["Frammento della Montagna"] = {
162658,
},
["Liquefazione"] = {
162661,
164459,
265217,
277765,
321786,
321813,
321814,
321815,
436799,
436800,
440899,
440900,
450518,
452395,
453608,
453609,
1285423,
},
["Debug - Garrison - Push Need - Skaggit Becomes a Townie"] = {
162669,
},
["Granulo della Montagna"] = {
162674,
176974,
},
["Barilotto Bucato"] = {
162676,
},
["No'losh Spawn Cosmetics"] = {
162677,
},
["Arcano Selvaggio"] = {
162679,
162686,
162687,
162688,
},
["Cancel Vision"] = {
162681,
162755,
162756,
},
["Blackrock: Dam Staff Scene"] = {
162685,
},
["Collisione del Pestatore"] = {
162691,
162731,
},
["Faglia"] = {
162694,
374335,
374790,
374792,
},
["Fune di Graffiasangue"] = {
162695,
162718,
},
["Stat Negation Aura - Agility DPS"] = {
162697,
},
["Stat Negation Aura - Strength DPS"] = {
162698,
},
["Stat Negation Aura - Intellect DPS"] = {
162699,
},
["Stat Negation Aura - Agility Tank"] = {
162700,
},
["Stat Negation Aura - Intellect Healer"] = {
162701,
},
["Stat Negation Aura - Strength Tank"] = {
162702,
},
["Debug - Garrison - Push Need - Put Peon to Work"] = {
162707,
},
["Garrison - Farm - Fear Peons"] = {
162708,
},
["Shields Up!: Telaari Crystal Glow Flavor"] = {
162709,
},
["Debug - Garrison - Push Need - Put Peon to Work, Self"] = {
162712,
},
["Rope Channel (current target)"] = {
162713,
},
["Debug - Garrison - Impose Need, Put Peon to Work (Skaggit)"] = {
162714,
},
["Sleet Cosmetic"] = {
162715,
},
["Evocazione: Raindash"] = {
162716,
},
["Corvo del Terrore Arpionato"] = {
162717,
},
["Cosmetic Cave Fog"] = {
162719,
},
["Rilascio Olin"] = {
162720,
},
["Challenge of the Masters: Blade Pulled Alliance Kill Credit"] = {
162725,
},
["No'losh Stalker Death Cosmetic"] = {
162727,
},
["Cosmetic - Orc Male Carrying Leather Bags"] = {
162728,
},
["Saberon Slay Dread Raven"] = {
162732,
},
["Test Spell"] = {
162734,
164003,
182100,
198406,
199342,
263441,
291861,
292994,
317743,
342465,
1219080,
},
["Chiamata del Signore degli Stregoni"] = {
162735,
162736,
162737,
},
["Finalizzazione"] = {
162743,
163215,
164610,
166877,
172040,
172043,
172056,
172083,
172104,
172105,
172414,
192963,
},
["Cannoni di Fuoco"] = {
162745,
162774,
},
["Not Without My Honor: Alliance - Open Fake Chest Kill Credit"] = {
162766,
},
["Azzoppamento a Salto Mortale"] = {
162769,
},
["Arakkoa con Pergamena"] = {
162770,
},
["Play Client-Side Scene: Head Toward Shattrath"] = {
162771,
},
["Ruggito Colossale"] = {
162772,
164582,
332682,
332687,
332692,
332695,
332696,
332698,
346663,
},
["Pietra Evolutiva d'Addestramento"] = {
162784,
},
["Evocazione: Belmara"] = {
162791,
},
["test!!!"] = {
162795,
281461,
},
["Evocazione: Dialog Bunny"] = {
162799,
169872,
178332,
},
["Nemico da Incubo"] = {
162801,
},
["Nightmare Aggro Visual"] = {
162804,
},
["Mazzo del Ferro"] = {
162887,
},
["Nightmare Orb Spawn Flavor"] = {
162888,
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
["Paracadute d'Emergenza"] = {
162898,
276838,
339156,
},
["Scene: The Only Way to Travel"] = {
162900,
163628,
},
["Morale Battagliero"] = {
162902,
},
["Polvere Incantata"] = {
162906,
162948,
},
["Cosmetic - Sleep Zzz Breakable, Low"] = {
162907,
},
["Sangue Vile"] = {
162908,
167129,
202314,
202315,
},
["Visioni del Futuro"] = {
162913,
},
["Clessidra Alata"] = {
162914,
},
["Spirito dei Signori della Guerra"] = {
162915,
},
["Teschio della Guerra"] = {
162916,
},
["Forza d'Acciaio"] = {
162917,
},
["Distintivo del Cavaliere"] = {
162918,
},
["Fuoco da Incubo"] = {
162919,
193395,
193400,
221067,
},
["Sacca dell'Uomo del Sonno"] = {
162920,
},
["Ka-cra"] = {
162922,
162924,
162970,
},
["Confusione da Incubo"] = {
162923,
},
["Possesso Mazzo"] = {
162935,
},
["Scene: Miall Runs Off"] = {
162937,
},
["NLC Encounter Grid Test"] = {
162938,
},
["Evocazione: Soldato dell'Alleanza"] = {
162943,
},
["Evocazione: Miall"] = {
162944,
162945,
163646,
163655,
},
["Tifone di Piume"] = {
162946,
162947,
331063,
331064,
},
["Spine Laceranti"] = {
162949,
162951,
165115,
169585,
},
["Coda per Guardiani di Mogu'shan"] = {
162952,
},
["Coda per Volta dei Misteri"] = {
162953,
},
["Coda per Approccio del Terrore"] = {
162954,
},
["Coda per Incubo di Shek'zeer"] = {
162955,
},
["Coda per Terrazza dell'Eterna Primavera"] = {
162956,
},
["Coda per Ultima Difesa degli Zandalari"] = {
162957,
},
["Coda per Profondità Dimenticate"] = {
162958,
},
["Coda per Sale dei Plasmatori di Carne"] = {
162959,
},
["Coda per Pinnacolo delle Tempeste"] = {
162960,
},
["Coda per Valle dell'Eterna Sofferenza"] = {
162961,
},
["Coda per Cancelli del Castigo"] = {
162962,
},
["Coda per Fortezza Sotterranea"] = {
162963,
},
["Coda per Caduta"] = {
162964,
},
["Cancel Scene Test"] = {
162965,
},
["Garrison - Goblin Explosives - Dustcloud"] = {
162966,
},
["Garrison - Goblin Explosive Charge - Detonate - Damage"] = {
162967,
},
["Dardo Terrestre"] = {
162968,
},
["Spora Soporifera"] = {
162969,
},
["Spezzassedio Ardente"] = {
162971,
},
["Assalto Rotante"] = {
162974,
},
["Palo del Destriero dell'Incubo"] = {
162979,
163022,
},
["Sibilo"] = {
162981,
275745,
331043,
},
["Area Trigger - Botani Bloom"] = {
162983,
},
["Pietra Evolutiva Bestiale"] = {
162984,
370240,
},
["Trappola del Bocciolo"] = {
162987,
},
["Blackrock: Backup Building Explosion"] = {
162988,
},
["Spezzassedio Rinforzato"] = {
162989,
},
["Sleepy Splash"] = {
162991,
},
["Evocazione: Iktis"] = {
162993,
},
["Redini del Destriero dell'Incubo"] = {
162997,
},
["Spezzassedio Supercaricato"] = {
163002,
},
["Spezzassedio Esplosivo"] = {
163003,
163004,
},
["Cosmetic - SitChairHigh and Eat Meat Breakable"] = {
163005,
},
["Cosmetic - SitChairMed and Eat Meat Breakable"] = {
163006,
1225595,
},
["Violenta Esplosione"] = {
163008,
},
["Cosmetic - Combat Attack Offhand (Thrust) (No Target)"] = {
163012,
},
["Destriero dell'Incubo Guerraforgiato"] = {
163016,
163024,
},
["Sintonia con la Terra"] = {
163018,
},
["Sintonia con il Vento"] = {
163019,
},
["Sintonia con il Fuoco"] = {
163020,
},
["Sintonia con l'Acqua"] = {
163021,
},
["Shattered Hand: Bridge Explosion"] = {
163023,
},
["Razziatore Ghignante"] = {
163025,
},
["Essenza Vitale in Fuga"] = {
163026,
163027,
},
["Canalizzazione Spezzavile"] = {
163028,
},
["Escaping Life Essence Area Trigger"] = {
163029,
},
["Coda per Assedio al Tempio"] = {
163031,
},
["Coda per Caduta di Alamorte"] = {
163032,
},
["Shattered Hand: Felbreaker FX"] = {
163034,
},
["Assalto Sferragliante"] = {
163035,
},
["Bubble Effect (Until Canceled)"] = {
163038,
},
["Flame Vent Cosmetics"] = {
163039,
163045,
},
["Vetriolo dei Pallidi"] = {
163042,
163046,
},
["Seguace: Magistro Krelas"] = {
163043,
},
["Seguace: Magistra Serena"] = {
163044,
},
["Paleobomba"] = {
163047,
163051,
},
["Flagellazione"] = {
163048,
323654,
337052,
345316,
345569,
349939,
384631,
394757,
394758,
440334,
1242604,
},
["Evocazione: Figlio di Sethe"] = {
163049,
},
["Apparizione Armamenti Incantati"] = {
163050,
},
["Garrison - Attack - Complete Kill Credit"] = {
163052,
},
["Ruggito Adrenalinico"] = {
163054,
169775,
},
["Falò Viola"] = {
163055,
163056,
},
["Bringing Down the Canyon (Fire)"] = {
163066,
},
["Garrison - Goblin Explosive Charge - Detonate Precast Advert"] = {
163067,
},
["Cultista Pietrificato"] = {
163068,
163072,
170444,
},
["Bringing Down the Canyon (Air)"] = {
163069,
},
["Statua Finemente Dettagliata"] = {
163070,
},
["Bringing Down the Canyon (Earth)"] = {
163071,
},
["Anima del Demone"] = {
163073,
208195,
347765,
1238675,
1238676,
},
["Infezione Debilitante"] = {
163074,
278110,
278190,
},
["Anzianità"] = {
163076,
},
["Pezzo di Roccia"] = {
163077,
191509,
191530,
},
["Lancio delle Rocce"] = {
163085,
185980,
},
["Infusione Arma"] = {
163089,
163093,
327332,
327403,
327404,
327655,
327660,
327662,
},
["Permanent Feign Death ( Untrackable) (no Stun)"] = {
163090,
167084,
},
["Permanent Stun (No Visual)"] = {
163091,
},
["Cosmetic - Amber Gas State"] = {
163094,
},
["Infusa"] = {
163095,
},
["Armamento Incantato - Periodico"] = {
163096,
},
["Evocazione: Armamento"] = {
163097,
174215,
},
["Prestito Armi"] = {
163104,
163117,
163118,
},
["Ping Trash Shaman"] = {
163105,
},
["Don't Imbue Aura"] = {
163106,
},
["Cura di Fiona"] = {
163107,
},
["Sulfurion"] = {
163108,
},
["Force Cast - Wake up the Gnome"] = {
163114,
},
["Trigger Multi Spells - Paralyzed Herbalist"] = {
163115,
},
["Nova del Frammento di Terra"] = {
163116,
},
["Lavata di Testa"] = {
163121,
163125,
},
["Chitarra d'Ossa"] = {
163123,
},
["Tiger Trigger"] = {
163128,
163129,
},
["Infiammato"] = {
163130,
},
["Prestito Arma"] = {
163131,
},
["Evocazione: Erbalista Paralizzato"] = {
163132,
},
["Summon Iron Horde Battlebeast Vehicle"] = {
163139,
163158,
},
["Evocazione: Fungo della Mente"] = {
163141,
},
["Evocazione: Mangiatore di Carne Fungino"] = {
163142,
},
["Runa dell'Oscurità"] = {
163145,
},
["Annebbiamento delle Spore"] = {
163147,
},
["Gran Oratore dei Corvi"] = {
163148,
},
["Ritrovamento Zampa"] = {
163150,
},
["Incanta Armamento"] = {
163152,
163153,
178168,
},
["Tiger Target Selector"] = {
163154,
163156,
},
["Despawn Active Weapons"] = {
163159,
},
["Scaglie di Drago Annerite"] = {
163164,
163216,
},
["Tritatura d'Anima"] = {
163165,
163238,
163239,
163363,
163364,
},
["Incanta Arma"] = {
163167,
},
["Scaglie del Mare Profondo"] = {
163168,
163218,
},
["Scaglie Prismatiche"] = {
163171,
},
["Ominous Portents: Generic Quest Zone-Specific 23 Invisibility"] = {
163172,
},
["Statua dello Yak Nero"] = {
163177,
},
["Scaglie di Drago del Gelo"] = {
163179,
163222,
},
["Individuazione Morte"] = {
163184,
},
["Impostazione Bottino"] = {
163185,
},
["Chitina di Nerubiano"] = {
163186,
163223,
214492,
214493,
214494,
},
["Pause (1 second)"] = {
163187,
},
["Scaglie di Jormungar"] = {
163188,
163224,
},
["Cuoio di Mammuceronte"] = {
163190,
163225,
},
["Cuoio Infuso di Cristalli"] = {
163191,
},
["Vilscaglie"] = {
163193,
163228,
},
["Fiamma Finale"] = {
163194,
1258738,
1258739,
1260083,
1260092,
1260520,
1264704,
1264705,
},
["Vilpelle"] = {
163195,
163229,
194167,
194168,
194169,
218566,
},
["Martellone di Bult"] = {
163197,
},
["Scaglie di Drago Fatuo"] = {
163202,
163230,
},
["Scaglie di Cobra"] = {
163203,
163231,
},
["Scaglie del Vento"] = {
163204,
163232,
},
["Scrittura Note"] = {
163207,
164999,
256935,
298877,
314224,
315292,
343476,
422585,
422586,
422587,
422591,
422593,
422670,
422671,
422672,
422787,
422788,
422789,
422790,
422791,
422792,
473322,
473325,
474260,
474672,
},
["Garrison Ambient, Axe Sticks, bullseye"] = {
163217,
},
["Prisma Riflettente"] = {
163219,
163260,
170731,
},
["Scaglie Prismatica"] = {
163220,
},
["Garrison Ambient, Axe Sticks, Choose loc"] = {
163221,
},
["Cuoio Incrostato di Cristalli"] = {
163226,
},
["Punti Valore +100"] = {
163227,
},
["Urto Colossale"] = {
163233,
175788,
175789,
175791,
175793,
225132,
232044,
268348,
342898,
450406,
450407,
468832,
},
["Evocazione: Mola delle Anime"] = {
163234,
},
["Tritatura d'Anime"] = {
163235,
},
["On Arrival Despawn"] = {
163237,
},
["Frantumazione di Okk"] = {
163243,
163244,
},
["Blackrock: Arming Prisoners (H)"] = {
163246,
},
["Raccolta Teschi"] = {
163251,
},
["Fuori dalla Caverna"] = {
163255,
},
["Coldtusk Knockback Aura"] = {
163258,
},
["Guarnigione - Ascia d'Allenamento"] = {
163259,
},
["Garrison Ambient, Axe Sticks, Choose loc, For Players"] = {
163261,
},
["Garrison Ambient, Axe Sticks, Near Bull, 10 oclock"] = {
163262,
},
["Blackrock: Khadgar to Dam"] = {
163263,
},
["Garrison Ambient, Axe Sticks, Near Bull, 2 oclock"] = {
163265,
},
["Void Wraith Aura"] = {
163266,
},
["Riflesso Prismatico"] = {
163267,
},
["Ravenspeaker Camp"] = {
163268,
},
["Sfera del Chi"] = {
163271,
163272,
179124,
179126,
327561,
},
["Trappole per Ogre"] = {
163275,
163278,
163279,
163303,
163304,
163305,
163306,
163307,
163390,
163642,
166568,
177395,
},
["Tendini Squarciati"] = {
163276,
163498,
},
["Trappola per Ogre"] = {
163277,
177391,
177392,
177396,
},
["Garrison Ambient, Axe Sticks, Near Bull, 7 oclock"] = {
163280,
},
["Garrison Ambient, Axe Sticks, Near Bull, 6 oclock"] = {
163281,
},
["Garrison Ambient, Axe Sticks, Near Bull, 5 oclock"] = {
163282,
},
["Garrison - Target Axe - Lootable"] = {
163285,
},
["Carta di Lunacupa di Draenor"] = {
163294,
},
["Attach Spell Template"] = {
163298,
},
["Trasporto Armi"] = {
163300,
164137,
216352,
259749,
441008,
1258238,
},
["Ruggito della Folla"] = {
163302,
213697,
213698,
214996,
214998,
336651,
},
["Assalto Delirante"] = {
163312,
163318,
163323,
},
["Blackrock: Dam Explosion"] = {
163319,
},
["Ceneri"] = {
163324,
186985,
187113,
187115,
},
["Lavoro all'Incudine"] = {
163328,
},
["Frostfire - Garrison - Horde - Bind"] = {
163331,
},
["Soffio sulla Pira"] = {
163332,
163333,
170457,
170458,
},
["Sparo in Pancia"] = {
163334,
167115,
256076,
273470,
384343,
384353,
},
["Garrison - Summon Lightning Strike"] = {
163335,
},
["Portale Oscuro: Addestramento d'Anima"] = {
163341,
},
["Deaggro > 100yds"] = {
163343,
163344,
},
["Apparizione Vorka"] = {
163348,
},
["Accensione Pira"] = {
163349,
},
["Rangari Station Intro"] = {
163350,
163351,
163354,
163355,
},
["Visione della Demolizione"] = {
163352,
163353,
165526,
165537,
176619,
176620,
176731,
176736,
},
["Frammento Arcano"] = {
163359,
163360,
163365,
163382,
163915,
166192,
166193,
166194,
166195,
166196,
},
["Bomba Vagante"] = {
163362,
},
["Favorito dalla Folla"] = {
163366,
163368,
163369,
163370,
},
["Ga'nar Full Shovel Visual"] = {
163367,
},
["Raccolta Spore"] = {
163371,
341164,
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
["Defibrillatore 9000-XL Malfunzionante"] = {
163376,
},
["Grossa Esplosione"] = {
163379,
1262513,
1262515,
},
["Iktis transition out to hub"] = {
163383,
},
["Imboscata Balzante"] = {
163384,
171917,
},
["Garrison - Nagletest - Create Unit"] = {
163385,
},
["Evocazione: Thaelin"] = {
163387,
163436,
172899,
279688,
279689,
},
["A Taste of Iron: Summon Aura"] = {
163388,
},
["Crowd Minion Killed"] = {
163392,
},
["Corridore Resistente"] = {
163393,
},
["Evocazione: Truppa Paralizzata 001"] = {
163394,
},
["Zaino del Lavoratore della Terra"] = {
163398,
},
["Evocazione: Truppa Paralizzata 002"] = {
163401,
},
["Evocazione: Truppa Paralizzata 003"] = {
163403,
},
["Spazzare"] = {
163405,
},
["Derisione"] = {
163408,
},
["Rintanamento Viticcio di Gorgrond"] = {
163412,
},
["CK Test Transform"] = {
163418,
},
["Meet Us at Starfall Outpost: Quest Abandon"] = {
163419,
},
["Lithic Event"] = {
163425,
173420,
},
["Riddled With Arrows"] = {
163426,
},
["Garrison Ambient, Axe Sticks, For Players, Check Target"] = {
163427,
},
["Evocazione: Grulkor"] = {
163428,
163552,
163873,
171565,
173158,
},
["Operazioni d'Estrazione dei Draenei"] = {
163429,
},
["Garrison Ambient, Axe Sticks, dmg, For Players"] = {
163430,
},
["Vento Ancestrale"] = {
163437,
163438,
163462,
},
["Achievement Credit"] = {
163440,
173444,
173445,
173446,
173447,
173451,
176251,
176331,
186386,
208120,
219241,
220169,
220171,
261953,
261968,
296413,
298285,
328803,
392319,
392729,
1313428,
1313432,
},
["Lenti Prismatiche"] = {
163441,
170732,
},
["Evocazione: Guardaselve D'kaan"] = {
163442,
},
["Evocazione: Guardaselve Kaalya"] = {
163443,
},
["Apparizione Krikka"] = {
163444,
},
["Ga'nar Escapes Scene"] = {
163452,
},
["Raccolta Minerale di Roccianera Instabile"] = {
163453,
},
["Trasporto Minerale di Roccianera Instabile"] = {
163454,
},
["Lancio Minerale Instabile"] = {
163455,
},
["Periodically Check Demon Creator for Stealth"] = {
163460,
},
["Generica Invisibilità Missione 1"] = {
163465,
},
["Attivazione Miall"] = {
163467,
},
["Miall Stand"] = {
163470,
},
["Potere Dominante"] = {
163472,
173151,
},
["Cho'gall Teleport"] = {
163474,
},
["Miall Spawn"] = {
163475,
},
["Kill Credit: Miall"] = {
163476,
},
["Show Pale Spawn Points"] = {
163478,
163479,
166122,
},
["Depot Leash Aura"] = {
163480,
1216829,
},
["Credit - Dead Fungal Heart"] = {
163481,
},
["Standing Anim"] = {
163482,
},
["Impatto Operazioni d'Estrazione dei Draenei"] = {
163484,
},
["Calderone Alchemico - Orchidea"] = {
163486,
167619,
},
["Calderone Alchemico - Loto"] = {
163487,
167618,
},
["Calderone Alchemico - Erba del Gelo"] = {
163488,
},
["Calderone Alchemico - Erba del Fuoco"] = {
163489,
167623,
},
["Calderone Alchemico - Acchiappamosche"] = {
163490,
167617,
},
["Calderone Alchemico - Stellaria"] = {
163491,
167621,
},
["Calderone Alchemico - Fogliaspina"] = {
163493,
167620,
},
["Esplosivi di Ferro"] = {
163494,
},
["Bomba Esplosiva"] = {
163500,
189277,
},
["Lancio Bomba Esplosiva"] = {
163501,
189278,
},
["Runa del Tormento"] = {
163502,
163503,
},
["Firestorm - v2 Aura"] = {
163504,
},
["Apertura: Tormento"] = {
163513,
},
["Apertura: Ombre"] = {
163514,
},
["Apertura: Oscurità"] = {
163515,
},
["Potere della Resa"] = {
163517,
},
["Scene: Miall Scale Wall"] = {
163519,
},
["Cancel"] = {
163520,
},
["Bomba della Tenebra Puzzolente"] = {
163522,
163523,
},
["Iron Bastion Progress A"] = {
163524,
},
["Iron Bastion Progress B"] = {
163525,
},
["Iron Bastion Progress C"] = {
163526,
},
["Iron Bastion Progress D"] = {
163527,
},
["Iron Bastion Progress E"] = {
163528,
},
["Iron Bastion Progress F"] = {
163529,
},
["Iron Bastion Progress G"] = {
163530,
},
["Interact Spell (Cure)"] = {
163531,
},
["Guanti Lunghi dei Roccianera"] = {
163536,
163537,
},
["Evocazione: Ragari"] = {
163542,
163718,
},
["Impresa del Minerale Compiuta"] = {
163543,
163556,
},
["Aura Arcana"] = {
163546,
298615,
1250712,
1264016,
},
["Ritual Circle Credit A"] = {
163551,
},
["Draenei Carrying a Plank"] = {
163553,
},
["Set Player To Check for Combat"] = {
163555,
},
["Esecuzione Mano Secondaria"] = {
163558,
},
["Evocazione: Ragari 002"] = {
163561,
},
["Evocazione: Ragari 004"] = {
163566,
},
["Evocazione: Ragari 003"] = {
163567,
},
["Complete the Achievement"] = {
163569,
},
["Immunità Astrale"] = {
163572,
},
["Seguace: Morketh Urlalame"] = {
163574,
},
["Assassino dello Schiavista"] = {
163577,
},
["Evocazione: Mostri"] = {
163578,
163595,
163596,
},
["Inizio Combattimento Genesauro"] = {
163579,
},
["Scambio Barra d'Energia"] = {
163584,
163585,
},
["Force Player to Summon Monsters"] = {
163588,
},
["Colpo Selvaggio"] = {
163589,
},
["Scene: Sethekk Ritual Circle A"] = {
163591,
},
["The Pride of Lok-rath: Summon Uruk Foecleaver"] = {
163593,
},
["Lancio Accetta"] = {
163597,
163598,
173112,
173113,
193265,
212357,
},
["Check Out of Combat"] = {
163600,
},
["Combat Ping Aura"] = {
163601,
306839,
311553,
311554,
},
["Antico a Riposo"] = {
163605,
},
["Urto del Circolo del Rituale"] = {
163609,
},
["Scorticato"] = {
163614,
},
["Turbinio Insanguinato"] = {
163616,
259328,
},
["Iron Bastion Scene"] = {
163618,
},
["Evocazione: Maghi"] = {
163619,
163620,
163621,
163622,
163650,
163651,
163653,
163654,
202381,
202382,
202383,
},
["Teletrasporto dell'Alleanza"] = {
163627,
226284,
},
["Seguace: Miall"] = {
163629,
},
["Ping Firestorm Stalker"] = {
163631,
},
["Firestorm V2 - Targeting"] = {
163632,
},
["Monsone di Magma"] = {
163633,
},
["Firestorm V2 - Pick Stalker to Fire"] = {
163634,
},
["Missile Tempesta di Fuoco"] = {
163636,
},
["Attivazione Richiamo Artiglieria"] = {
163638,
},
["Lavorazione dei Cristalli dei Draenei"] = {
163643,
},
["Seduto e Lavora"] = {
163645,
258872,
},
["Evocazione: Croman"] = {
163647,
163652,
},
["Ritual Circle Credit B"] = {
163648,
},
["Ritual Circle Credit C"] = {
163649,
},
["Scene: Sethekk Ritual Circle B"] = {
163656,
},
["Scene: Sethekk Ritual Circle C"] = {
163658,
},
["Update Interactions (Area 150 yds)"] = {
163659,
166555,
},
["Cancel Combat Check Aura"] = {
163660,
},
["Notte di Cho'gall"] = {
163661,
},
["Calore Pulsante"] = {
163666,
429740,
429742,
},
["Flamethrower \"Regen\""] = {
163667,
},
["Cancel Ore Carry"] = {
163673,
},
["Cosmetic Grow"] = {
163679,
},
["Cosmetic - Orange Acid Spew"] = {
163680,
},
["Taglio Legna"] = {
163681,
283079,
1239682,
},
["Spalata"] = {
163682,
},
["Come With Me If You Want to Live"] = {
163684,
},
["Prisma"] = {
163686,
218418,
235460,
235461,
235462,
235473,
235474,
235475,
},
["Fiamma Vincolamagie"] = {
163687,
163692,
163694,
},
["Sfera Sanguigna"] = {
163689,
166591,
},
["Vignette XP reward"] = {
163693,
},
["Debug - Garrison - Push Need - Ground Target"] = {
163695,
},
["Tanaan Prisoner: Chain to Neck"] = {
163701,
},
["Rigenerazione Repentina"] = {
163705,
},
["Polvere Brillante"] = {
163706,
163707,
},
["Falò Vincolamagie"] = {
163708,
},
["Trasporto Fieno"] = {
163709,
218099,
},
["Tiro Brillante"] = {
163710,
},
["Garrison - Attack - Goren Eating Building, Target Impact"] = {
163717,
},
["Suono Arpa"] = {
163720,
311139,
346012,
386734,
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
["Evocazione: Aggressore Goren"] = {
163729,
163730,
164893,
},
["Lumber Mill/ Sparring Arena Choice"] = {
163731,
164025,
},
["Ping Crystal - Deactivate [INTERNAL ONLY]"] = {
163732,
},
["Avamposto Palestra"] = {
163734,
163735,
164027,
164029,
171462,
171463,
171865,
171866,
180988,
180990,
},
["Avamposto Segheria"] = {
163736,
163737,
164026,
164028,
171440,
171460,
171868,
171869,
180989,
180991,
},
["Apprendi Specializzazione Guarnigione: Pesca di Esche"] = {
163738,
},
["Apprendi Specializzazione Guarnigione: Cavernicolo"] = {
163739,
},
["Vortice Terrestre"] = {
163743,
},
["Manciata di Cenere"] = {
163745,
},
["Outcast Fire Missile State"] = {
163746,
},
["Malfunctioning Crystal Aura [INTERNAL ONLY]"] = {
163748,
},
["Destroy That Dummy"] = {
163749,
},
["Grido di Ferro"] = {
163753,
163754,
},
["Vedova Madre"] = {
163758,
},
["Morso Gelido"] = {
163759,
163760,
275037,
},
["Evocazione: Esploratore Valdez"] = {
163761,
},
["Guardiano di Brina Gelata"] = {
163764,
163766,
},
["Collana con Dente di Ogre"] = {
163767,
},
["Lancio Pesce"] = {
163769,
217402,
240780,
240781,
240793,
260533,
269927,
373945,
399941,
399943,
430332,
},
["Blackrock: Cave to Ridge"] = {
163770,
},
["Shadowmoon: Ner'zhul Reveal"] = {
163772,
},
["Zampata Sanguinaria"] = {
163773,
277014,
},
["Cosmetic - Attack Unarmed w/Large Metal Sound (seen only by caster)"] = {
163774,
},
["Cosmetic - Arakkoa Outcast Read Scroll"] = {
163775,
},
["Reverse Cast Launch NPC Pet Battle"] = {
163778,
},
["Goren Emerge from Vertical Wall"] = {
163779,
},
["Blackrock Dam: Force Phase"] = {
163783,
},
["Funghi Esplosivi"] = {
163784,
163793,
163794,
},
["Injured Crewman Healing Tracker Dummy"] = {
163787,
},
["Injured Crewman Healing Tracker"] = {
163788,
},
["Goren Climb a Wall"] = {
163789,
},
["Bendaggio"] = {
163792,
192960,
245971,
249236,
255316,
256181,
256440,
258650,
258651,
267467,
269034,
274450,
275684,
280642,
282349,
283345,
284984,
285202,
292072,
297415,
303713,
305584,
308000,
312580,
318032,
333552,
343928,
344309,
354656,
361386,
372009,
373544,
383884,
385014,
387050,
387632,
388224,
389988,
390292,
390798,
401534,
406310,
411120,
429896,
429975,
436889,
440056,
441147,
448091,
463444,
472753,
1220960,
1224464,
1225978,
1228234,
1233967,
1237363,
1238233,
1241221,
1265337,
1277859,
1288446,
1294297,
1294574,
1303957,
},
["Elusione Speciale"] = {
163797,
},
["Dark Portal: Looming Army"] = {
163799,
},
["Dispersione d'Anima"] = {
163800,
163801,
169694,
188495,
188500,
},
["Cometa della Stella Oscura"] = {
163805,
},
["Dark Portal: Khadgar Sets Off Bombs"] = {
163806,
},
["Dark Portal: Gul'dan Reveal"] = {
163807,
},
["Deviazione Potere"] = {
163812,
163814,
},
["Distruzione Totem"] = {
163819,
184060,
191525,
192481,
192952,
200413,
211828,
262225,
},
["I am a Draenei Wheelbarrow"] = {
163821,
},
["Evocazione: Armamento Incantato"] = {
163822,
174217,
},
["Rintanamento Centopiedi"] = {
163824,
},
["Presenza Sacra"] = {
163825,
163826,
},
["Jump to Jump Point"] = {
163828,
},
["Teleport to Jump Point"] = {
163829,
},
["Evocazione: Introduzione Corvo del Terrore"] = {
163831,
243303,
},
["Onore del Campione"] = {
163869,
164012,
164107,
164123,
164139,
164151,
164213,
164221,
164407,
164415,
164420,
},
["Rimpinzato"] = {
163871,
245068,
247783,
329032,
335367,
450047,
450048,
1240377,
1285031,
},
["Pack Talbuk Aura [INTERNAL ONLY]"] = {
163872,
165141,
},
["Uber Mana Regen"] = {
163874,
},
["Talbuk Bridle [INTERNAL ONLY]"] = {
163875,
},
["Morte del Tentacolo"] = {
163877,
},
["C5"] = {
163879,
},
["Sete di Sangue di Picchiateste"] = {
163880,
163883,
164015,
164017,
164018,
164019,
},
["Evocazione: Gladiatore"] = {
163881,
163899,
},
["Cosmetic - Mushroom Infection"] = {
163889,
163892,
163894,
},
["Launch A Deal With Darkness"] = {
163890,
},
["Crollo Soffitto"] = {
163891,
},
["Labor Beam"] = {
163893,
},
["Tank Interstitial"] = {
163895,
},
["Labor Beam (Wood)"] = {
163896,
},
["We Need An Outpost - Abandon"] = {
163901,
163904,
163905,
},
["Rocce Schiaccianti"] = {
163902,
163903,
},
["Cosmetic - Orange Gas State (12.00)"] = {
163907,
},
["Holding Spear [INTERNAL ONLY]"] = {
163908,
},
["Raggio Scintillante"] = {
163909,
163910,
163911,
163914,
168484,
168486,
},
["Cattura Piccolo Goren"] = {
163917,
},
["AE Ping"] = {
163919,
},
["Intro Narrator"] = {
163922,
198289,
},
["Piazzamento Bomba di Mana"] = {
163928,
245010,
},
["Don't Target Me!"] = {
163932,
},
["Knockback Inclusion Aura"] = {
163934,
},
["Wish Me Luck"] = {
163935,
},
["Knockback Targetting"] = {
163937,
},
["Roccia Schiacciante Respinta"] = {
163938,
},
["Terreno in Fiamme"] = {
163940,
213278,
226082,
228910,
228988,
267874,
},
["Carrier Has Arrived: Summon Thaelin Darkanvil"] = {
163942,
},
["Defunginazione: Funghi in Fiamme"] = {
163944,
},
["Carrier Has Arrived: NPCs Laughing - QZ-S 1 Aura Vision Rq'd"] = {
163945,
},
["Cosmetic - Orange Gas State - Base (8.00)"] = {
163946,
},
["In Recupero"] = {
163947,
248636,
255082,
271237,
278105,
278106,
280834,
330831,
375339,
375864,
},
["Lanciafiamme QR58"] = {
163949,
},
["Trasporto Cestino dell'Esiliato"] = {
163951,
},
["Fiamme Cicatrizzanti"] = {
163955,
163959,
163960,
},
["Roccia Schiacciante Teletrasporto"] = {
163956,
},
["Dardo di Spore"] = {
163957,
440181,
1258893,
},
["Can Use Slam"] = {
163961,
},
["Cancel 163961 on Brute"] = {
163962,
},
["Carrier Has Arrived: Mod Aura Vision - Quest-Specific 1"] = {
163963,
},
["Fire Pillar Steam Timer"] = {
163967,
},
["Pirostella v3"] = {
163969,
163971,
163972,
163979,
},
["Fire Pillar Steam Cosmetic"] = {
163970,
},
["Impatto Vile"] = {
163975,
163977,
163978,
},
["Palla Vile"] = {
163981,
163982,
163983,
163985,
163986,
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
["Bile Concentrata"] = {
163991,
163993,
163994,
163995,
1303484,
},
["Bile Esplosiva"] = {
163996,
163998,
163999,
164000,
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
["A Portata: Dislocazione"] = {
164007,
},
["A Portata: Replicazione"] = {
164008,
},
["Trascensione"] = {
164009,
},
["Evocazione: Prevenzione Aggressore Goren"] = {
164011,
},
["Evocazione: Gronn/Rexxar"] = {
164016,
164056,
164085,
},
["Stendardo dei Cantaguerra"] = {
164024,
},
["Roccianera: Portale dell'Acqua di Khadgar"] = {
164031,
},
["Your Base, Your Choice - Abandon"] = {
164032,
164033,
164034,
},
["Shooting Gallery Teleport"] = {
164041,
},
["Taste of Iron Game Aura"] = {
164042,
},
["Cancel Game Aura"] = {
164043,
},
["Nagrand Warriders Encounter: Earth Dust Cloud, Small Trail"] = {
164045,
},
["Shadows of Sketts: Complete"] = {
164046,
},
["Incubo di Chapman"] = {
164048,
},
["Evocazione: Segatronchi Meccanico 5000"] = {
164050,
},
["Kill Credit - Kickboxer Vaandaam"] = {
164055,
},
["Annebbiamento delle Spore Rosse"] = {
164057,
},
["Attivazione Pirostella"] = {
164062,
168500,
},
["A Portata: Fortificazione"] = {
164069,
},
["Kill Credit - Y'kish"] = {
164070,
},
["Contusione Elettrica"] = {
164072,
164073,
},
["Risonanza Distruttiva: Dislocazione"] = {
164075,
164086,
},
["Risonanza Distruttiva: Fortificazione"] = {
164076,
164088,
},
["Risonanza Distruttiva: Replicazione"] = {
164077,
164096,
},
["Calcio Idraulico"] = {
164078,
},
["Kill Credit - Bruto"] = {
164079,
},
["Garrison - Attack - Goren Spawn in"] = {
164082,
},
["Trasporto Crogiolo"] = {
164083,
},
["Riempimento Misura d'Olio"] = {
164089,
},
["Test - Get Adverts"] = {
164097,
},
["Cancel Summons"] = {
164098,
},
["Defending the Mine [INTERNAL ONLY]"] = {
164099,
},
["Veicolo Cavalcabile Segatronchi"] = {
164101,
},
["Possesso Lancia"] = {
164104,
164121,
187792,
205449,
286590,
1278002,
},
["Stordito"] = {
164106,
167327,
178556,
204833,
206361,
211328,
220876,
238574,
262964,
265396,
280372,
285248,
311225,
311722,
315207,
316482,
322663,
333930,
338719,
347999,
365127,
365472,
372162,
375320,
377605,
378144,
382437,
385486,
406276,
421159,
442293,
444416,
448977,
451984,
461005,
463855,
469959,
473338,
1214201,
1215194,
1220897,
1222735,
1222894,
1234701,
1235707,
1236587,
1240079,
1245280,
1254899,
1256130,
1283974,
1287544,
1287582,
1288328,
1289584,
1291560,
1291583,
1293856,
1297796,
1298568,
1304390,
1306221,
},
["Stile di Faucicruente"] = {
164110,
164116,
164117,
164118,
164119,
164120,
},
["Fumo dell'Arma"] = {
164122,
},
["Anims: Hover -> Stand"] = {
164126,
},
["Goren Eat Crystal"] = {
164129,
},
["Evocazione: Spirito di Auchindoun"] = {
164130,
164146,
164147,
164148,
164149,
164150,
164152,
164153,
},
["Vendetta di Vaandaam"] = {
164133,
164134,
164135,
164136,
},
["Kill Credit Anima"] = {
164138,
},
["Quest Object Interact"] = {
164141,
},
["Rottami di Segatronchi"] = {
164142,
},
["Rapidità di Sasha"] = {
164143,
164144,
164145,
},
["Uccisione di Kash'drakor"] = {
164154,
164156,
164158,
164159,
},
["Kill Credit Weaponizer Brak"] = {
164155,
},
["Apparizione Rottami di Segatronchi"] = {
164157,
},
["Garrison - Attack - Stage 2 - Assign Invasion Kill Credit"] = {
164160,
},
["Kill Credit - Heart of Zangar"] = {
164162,
},
["Spazzata Rimovente"] = {
164163,
},
["Accept Quest"] = {
164164,
164165,
164289,
164292,
177308,
178185,
198604,
},
["Riduzione in Schiavitù"] = {
164166,
},
["Garrison - Attack - Assign Invasion Kill Credit, Generic Attack Stage"] = {
164169,
},
["Missile dei Rottami del Segatronchi"] = {
164172,
164184,
164185,
},
["Fasamento Schiavista Broon"] = {
164174,
},
["CMN9000"] = {
164175,
},
["Marchio del Caos: Dislocazione"] = {
164176,
},
["Marchio del Caos: Fortificazione"] = {
164178,
},
["Bomba dei Roccianera"] = {
164183,
164187,
164188,
164236,
164237,
164238,
168102,
168112,
168118,
168370,
168373,
168386,
169013,
169014,
169015,
169016,
},
["Elementale Schiavizzato"] = {
164190,
},
["Marchio del Caos: Replicazione"] = {
164191,
},
["50.000 Volt"] = {
164192,
164224,
},
["Garrison - Attack - Assign Invasion Kill Credit, Stage 2"] = {
164195,
},
["G-14 Buster Rocket Tag"] = {
164196,
},
["Razzo Demolitore G-14"] = {
164197,
},
["Play Client-Side Scene: Weaponizer Brak Leaves"] = {
164199,
},
["Kill Credit Mangled Gronn"] = {
164200,
},
["Volo dalla Guarnigione a Talador"] = {
164201,
164244,
},
["And Justice for Thrall: Play Cinematic in Scenario w/Teleport"] = {
164204,
177101,
},
["And Justice for Thrall: Play Cinematic on Gorehowl w/o Teleport"] = {
164205,
177082,
},
["And Justice for Thrall: End of Cinematic 02 - Teleport to the Stones of Prophecy"] = {
164208,
},
["Al Riparo"] = {
164209,
164210,
164211,
280014,
280169,
280170,
},
["Cucciolo di Grinfiafurente"] = {
164212,
},
["Annullamento di Akaani"] = {
164214,
164215,
164216,
164217,
},
["Garrison - Attack - Assign Invasion Kill Credit, Generic Attack Stage, Sub-boss"] = {
164219,
},
["Lupo da Guerra dei Lupi Bianchi"] = {
164222,
},
["Yllusione di Y'kish"] = {
164223,
164229,
164230,
},
["Manto Illusorio"] = {
164226,
},
["Nova Arcana: Dislocazione"] = {
164232,
164252,
},
["Frecce Brucianti"] = {
164234,
164628,
164632,
164635,
166186,
166805,
166903,
172810,
},
["Nova Arcana: Fortificazione"] = {
164235,
164253,
},
["Credito Impresa"] = {
164239,
366295,
},
["Ferite Emorragiche"] = {
164241,
},
["Living Mushroom L1 VISUAL"] = {
164245,
},
["Rejuvenating Mushroom L1 VISUAL"] = {
164246,
},
["Give Item - Shelly's Report"] = {
164249,
},
["Evocazione: Veicolo Sotterraneo dei Goren"] = {
164250,
164333,
164359,
164360,
164361,
170549,
},
["Calcione"] = {
164251,
211931,
276992,
453906,
},
["Demone Abbattuto"] = {
164256,
164267,
},
["Quest Complete"] = {
164260,
204099,
204101,
206864,
221245,
221253,
221255,
221262,
221265,
},
["Assunzione Ka'la dei Lupi Bianchi"] = {
164268,
},
["Taking the Fight to Nagrand: Flight from Alliance Garrison to Nagrand"] = {
164269,
},
["Urto nel Tunnel"] = {
164270,
},
["Vilsfasamento"] = {
164274,
},
["Corteccia Fragile"] = {
164275,
177091,
},
["Evocazione: Cristallo Malfunzionante"] = {
164277,
},
["Raffica di Frecce Taglienti"] = {
164278,
164370,
164371,
164373,
164374,
164648,
166896,
166914,
166923,
},
["Esplosione di Calore"] = {
164280,
395541,
395542,
395543,
395544,
411449,
},
["Mission: Killing the Corrupted"] = {
164281,
},
["Gul'dan's Prison: Summon Aura A"] = {
164282,
},
["Gul'dan's Prison: Summon Aura B"] = {
164283,
},
["Gul'dan's Prison: Summon Aura C"] = {
164284,
},
["Rivett Transition"] = {
164285,
},
["Evocazione: Spezzavile A"] = {
164286,
},
["Evocazione: Spezzavile B"] = {
164287,
},
["Evocazione: Spezzavile C"] = {
164288,
},
["Crescita Incontrollata"] = {
164290,
164294,
164295,
164296,
164302,
164306,
164375,
164554,
164556,
175002,
175031,
175038,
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
["Felbreaker Soul FX"] = {
164308,
},
["Ashran Lane Mob Scaling Aura"] = {
164310,
178838,
},
["Assunzione Daleera Zannastrale"] = {
164316,
},
["Taking the Fight to Nagrand: Flight from Horde Garrison to Nagrand"] = {
164317,
},
["Assalto Preciso"] = {
164323,
},
["Comunione con Drek'thar"] = {
164326,
},
["Maledizione di Sethe"] = {
164329,
164335,
},
["Travestimento da Goren"] = {
164332,
172033,
175832,
183110,
},
["Teletrasporto: Dislocazione"] = {
164336,
},
["Ira di Teron'gor"] = {
164338,
},
["Tunnel Sotterraneo"] = {
164339,
},
["Immunità di Spezzavile"] = {
164344,
},
["Give Item - Perfect Pelts"] = {
164345,
},
["Hatred Undying: Completion Spell"] = {
164346,
},
["Evocazione: Burrian Torionero"] = {
164347,
166725,
},
["Travestimento da Sargerei"] = {
164352,
164353,
164354,
176567,
176568,
176569,
},
["Presa Inaridita"] = {
164357,
},
["Ordini Imperiali"] = {
164358,
},
["Raccolta Pelle di Lupo"] = {
164365,
},
["Call of the Void Complete"] = {
164372,
},
["Raggio di Spezzavile"] = {
164376,
164510,
164511,
},
["Fragore 1"] = {
164377,
},
["Canalizzazione Cristallo"] = {
164381,
},
["_JKL Performance Test"] = {
164383,
},
["Piazzamento Fuocobomba"] = {
164385,
},
["Globulo"] = {
164391,
209927,
},
["Cancel Channeling"] = {
164393,
},
["Garrison Cart Luggage"] = {
164395,
},
["Garrison Cart Rope Left"] = {
164400,
},
["Evocazione: Spirito Difensore"] = {
164401,
164402,
164404,
164405,
},
["Raffica di Frecce di Urlaguerra"] = {
164403,
},
["Accensione Urlaguerra"] = {
164406,
},
["Follia di Squartabraccia"] = {
164409,
164412,
164413,
164414,
},
["Giustizia di Jonaa"] = {
164416,
164417,
164418,
164419,
},
["Garrison Cart Rope Right"] = {
164422,
},
["Pera Volante"] = {
164423,
},
["Falò di Squartabraccia"] = {
164424,
164425,
164430,
164431,
164432,
},
["Provocazione Incauta"] = {
164426,
},
["Evocazione: Vexin"] = {
164433,
},
["Cosmetic Jump Charge From Water"] = {
164434,
},
["Esplosione Pera"] = {
164435,
},
["Evocazione: Globulo Acqueo"] = {
164437,
},
["Canalizzazione Scudo"] = {
164442,
},
["Esplosione della Poltiglia"] = {
164447,
},
["Garrison - Update Conditional Spawns"] = {
164451,
},
["Parola d'Ombra: Follia"] = {
164452,
335467,
471800,
},
["Rimozione Travestimento da Goren"] = {
164453,
165121,
},
["Wor'gol Area Credit"] = {
164454,
},
["Impugnatura Spada"] = {
164455,
214969,
},
["Veleno Vile"] = {
164462,
173965,
173968,
},
["Summon - Qiana Moonshadow - Pale Fight"] = {
164473,
},
["Artigli Affilati"] = {
164474,
164600,
173230,
202110,
203303,
203304,
204056,
204061,
204155,
210637,
222790,
234761,
268517,
268525,
279943,
303080,
394465,
441315,
472524,
},
["Forma Felina Rapida"] = {
164476,
},
["Evocazione: Volo su Anima verso Avamposto"] = {
164477,
166580,
},
["Fauci Putrescenti"] = {
164478,
171526,
},
["Evocazione: Stregone"] = {
164483,
185463,
},
["Urto dei Maglioinfame"] = {
164489,
},
["Evocazione: Globuli"] = {
164490,
},
["Ora del Sonnellino"] = {
164495,
},
["Instantly Despawn Personal Phase"] = {
164496,
165853,
165854,
165910,
172128,
173046,
177800,
251273,
262676,
269345,
270989,
272384,
274629,
275693,
280048,
280138,
284761,
290777,
},
["Freccia Fiammeggiante"] = {
164499,
},
["Guarnigione: Miniera"] = {
164500,
},
["Garrison - Attack - Stage 3 - Exit - Clean Up Units"] = {
164503,
},
["Kneel and Heal"] = {
164505,
174609,
},
["Evocazione: Melma di Pece"] = {
164509,
164528,
164529,
164534,
},
["Summon NPCs - Lieutenant A"] = {
164514,
164516,
},
["Summon NPCs - Lieutenant B"] = {
164515,
164517,
179716,
},
["Summon NPCs - Durotan"] = {
164518,
164519,
},
["Summon NPCs - Orgrim"] = {
164520,
164521,
},
["Summon NPCs - Everyone + Credit"] = {
164522,
},
["Summon NPCs - Boat"] = {
164523,
164524,
},
["Test Shot"] = {
164525,
},
["Garrison - Goren scoot back"] = {
164526,
},
["Dark Portal: Power Spires N"] = {
164530,
},
["Lama Risonante"] = {
164532,
164533,
},
["Inizio Conversazione"] = {
164536,
164537,
170763,
170787,
171090,
171122,
177682,
177683,
177685,
177700,
195073,
195085,
201962,
201964,
201966,
201968,
201969,
201970,
201974,
201975,
201978,
201985,
212441,
212442,
212443,
212444,
212445,
234102,
234307,
253292,
253293,
258729,
258769,
262222,
262258,
323934,
325198,
325199,
325200,
386447,
386455,
386456,
386457,
386459,
386461,
386463,
386464,
386465,
386466,
386467,
386468,
386469,
386470,
386471,
400876,
401035,
401149,
404237,
404345,
404346,
404347,
404348,
404349,
404350,
404351,
404352,
404353,
404354,
404985,
404986,
404987,
404988,
410697,
410986,
413603,
413604,
413673,
413674,
415931,
415937,
415959,
416027,
418302,
418304,
418307,
418310,
428686,
429511,
429795,
429813,
448901,
448902,
448905,
448907,
448908,
448911,
448913,
448916,
448982,
448985,
448989,
449780,
449781,
449782,
449783,
449784,
449785,
452907,
452937,
452939,
452998,
453025,
453832,
453833,
453834,
453835,
458261,
1219014,
1244028,
},
["Esplosione Acquea"] = {
164538,
164990,
177713,
181357,
231729,
231754,
240725,
},
["Viltocco"] = {
164540,
181321,
},
["Evocazione: Prototipo di Segatronchi di Ferro"] = {
164544,
},
["Kill Credit - Foreman Zipfizzle"] = {
164548,
},
["More Lazy Peons: Summon Motivated Peon"] = {
164552,
},
["Collapse Portal Force Cast"] = {
164555,
},
["Mounted Aura"] = {
164557,
},
["Dismounted Aura"] = {
164558,
},
["[DNT] Cosmetic - Heart & Shy State"] = {
164559,
},
["Kill Credit - Baros Runs to Barracks"] = {
164560,
},
["Force Cast - Kill Credit - Baros Runs to Barracks"] = {
164562,
},
["Disintegrazione Elettromagnetica"] = {
164563,
164594,
164596,
},
["Legion POI Currency Gain Spell"] = {
164565,
},
["Hattock Backup Kill Credit"] = {
164566,
},
["_JKL Swap Locations Test"] = {
164580,
},
["Send Personal Phase Begin Event On Periodic"] = {
164584,
},
["Evocazione: Frantumatore Ango'rosh"] = {
164591,
},
["Evocazione: Hansel Maniforti"] = {
164599,
164654,
},
["Pony Perplesso"] = {
164601,
},
["Consegna Oggetto"] = {
164602,
262339,
264008,
304676,
304714,
346365,
},
["Maestro Alchimista di Draenor"] = {
164606,
},
["Pistola del Pony"] = {
164607,
},
["Seguace: Sollazzo-Bot 8000"] = {
164608,
},
["Bleeding Hollow: Holdout"] = {
164609,
},
["Bleeding Hollow: Trail of Flame"] = {
164611,
},
["Seguace: Vivianne"] = {
164614,
},
["Canalizzazione Fiamme"] = {
164615,
164616,
},
["Fiamme Esplosive"] = {
164617,
164618,
166400,
167701,
180777,
},
["Vite Spinosa"] = {
164621,
1292274,
1297708,
1297710,
1297711,
1297720,
},
["Adam's - Test Explosion Spell"] = {
164622,
},
["Gul'dan"] = {
164623,
206500,
207728,
208903,
210277,
210969,
211101,
211162,
212029,
227260,
227290,
227398,
227399,
227400,
227401,
227639,
227682,
231228,
232852,
},
["Spazzate Furiose"] = {
164624,
164627,
164629,
197047,
225593,
225682,
225810,
329121,
329136,
},
["Beneficio a Distanza"] = {
164626,
},
["Evocazione: Qiana Lunascura"] = {
164640,
},
["Acque Infestate"] = {
164642,
164644,
291545,
295852,
296028,
296029,
296030,
297174,
305401,
},
["Trigger Kimzee"] = {
164647,
},
["Evocazione: Luuka"] = {
164649,
},
["Presenza di Iyu"] = {
164651,
},
["Channel Into Siege Munition"] = {
164652,
},
["Iyu - Abandon"] = {
164653,
},
["Schianto Infernale"] = {
164655,
190433,
190470,
194641,
194642,
194643,
194644,
194646,
194648,
194649,
194650,
195142,
195143,
200956,
236795,
239649,
},
["Vilassalto"] = {
164656,
186271,
188105,
190223,
191132,
204092,
205818,
211744,
211745,
219065,
220854,
222617,
222620,
236491,
236737,
239276,
240151,
240276,
240279,
432597,
},
["The Honor of a Blademaster: Summon Lantresor of the Blade - Alliance"] = {
164664,
},
["The Honor of a Blademaster: Summon Lantresor of the Blade - Horde"] = {
164666,
},
["Bounty of Bladespire Credit"] = {
164668,
},
["Campo d'Occultamento"] = {
164675,
},
["Thaelin Event"] = {
164677,
},
["Dark Portal: Dwarves Event"] = {
164678,
},
["Rituale delle Ombre"] = {
164683,
},
["Eclisse Oscura"] = {
164685,
164686,
164704,
164705,
164706,
164710,
164974,
361548,
362276,
362806,
370814,
},
["Colpo della Rovina"] = {
164687,
164688,
173846,
},
["Thaelin Event Flag"] = {
164691,
},
["Trigger Thaelin"] = {
164692,
},
["Runa Lunare 1"] = {
164693,
},
["Runa Lunare 2"] = {
164695,
},
["Runa Lunare 3"] = {
164696,
},
["Furia di Auchindoun"] = {
164703,
},
["Ira di Liadrin"] = {
164707,
164708,
},
["Achivement Credit"] = {
164711,
164737,
176322,
176326,
176328,
178379,
187045,
188429,
207766,
215376,
233346,
253603,
316724,
335976,
335978,
336172,
358178,
391315,
391363,
415430,
418804,
455604,
1216776,
1271933,
},
["Viticci Nocivi"] = {
164712,
},
["Cosmetic Roots"] = {
164715,
},
["Rimozione Corteccia Fragile"] = {
164718,
},
["Rimozione Corteccia Pietrificata"] = {
164719,
},
["Membro dell'Equipaggio Ferito"] = {
164720,
},
["+3 Competenza in Estrazione e Scuoiatura"] = {
164722,
},
["Spazzate Squarcianti"] = {
164730,
164731,
164732,
164733,
164734,
164735,
},
["Preziosi Pezzi Polverizzati"] = {
164738,
},
["Bile Rotolante"] = {
164740,
164741,
164742,
164743,
170824,
},
["Bile Residua"] = {
164744,
164745,
},
["Divoramento Carogna"] = {
164746,
},
["Rimozione Distorsione Fatua"] = {
164747,
},
["Debug - Garrison - NPC Takes Break - Remove Break Aura"] = {
164748,
},
["Sputo Interiora"] = {
164750,
},
["Teletrasporto: Fortificazione"] = {
164751,
},
["unused"] = {
164752,
},
["Dardo Vile"] = {
164755,
164756,
164757,
205313,
205315,
206966,
233810,
233821,
1213778,
1289330,
1289334,
},
["Impatto Ardente"] = {
164760,
164762,
164763,
168379,
270200,
296392,
296442,
1214133,
1217351,
},
["Raffica Piroclastica"] = {
164777,
164779,
164780,
},
["Dardo Ardente"] = {
164793,
164794,
164795,
253666,
253667,
275789,
},
["Evocazione: Nano"] = {
164799,
},
["Evocazione: Umano"] = {
164800,
},
["Evocazione: Pandaren"] = {
164801,
},
["Evocazione: Cavallo da Soma"] = {
164802,
281192,
281193,
},
["Sferzatore di Gorgrond"] = {
164806,
},
["Teletrasporto: Replicazione"] = {
164810,
},
["Torretta Roccianera"] = {
164813,
167682,
},
["Fire Crossbow at Target"] = {
164816,
164825,
168476,
168480,
168542,
168543,
172648,
},
["Evocazione: Chimera"] = {
164824,
},
["Fire Bow at Target"] = {
164826,
},
["Fire Crossbow at Ground"] = {
164827,
},
["Summon Flavor Orc"] = {
164829,
},
["Taxi: Frostfire Garrison to Anchorite's Rise, Shadowmoon Valley"] = {
164831,
},
["Seguace: Guardaselve Kaalya"] = {
164832,
},
["Raffica di Foglie"] = {
164834,
164836,
165113,
172714,
172715,
275767,
275768,
338490,
338508,
441513,
441515,
},
["Ululato dell'Emosuzione"] = {
164835,
},
["Strazio Selvaggio"] = {
164837,
447429,
447439,
447443,
},
["Luce Accecante Potenziata"] = {
164838,
},
["Bolas Uncinate"] = {
164839,
171134,
},
["Falce del Virtuoso"] = {
164840,
},
["Scudo di Ereduun"] = {
164853,
},
["Balzo dell'Ogre"] = {
164854,
},
["Survivalista"] = {
164856,
164857,
194347,
194348,
391011,
},
["Zamaya Completion Phase"] = {
164859,
164861,
},
["25X Alliance Currency Turn-in"] = {
164864,
166484,
167122,
167125,
},
["Scene: The Mother Lode"] = {
164865,
},
["Atterraggio dell'Ogre"] = {
164868,
165096,
},
["Bleeding Hollow Altar FX"] = {
164869,
},
["Bleeding Hollow Hulk Channel FX"] = {
164871,
},
["Evocazione: Guardia dell'Artiglio di Terokkar"] = {
164873,
164874,
164875,
164876,
},
["Bleeding Hollow: Eye of Kilrogg"] = {
164877,
},
["Tempesta di Foglie"] = {
164878,
173751,
173757,
175194,
175195,
367379,
367380,
},
["Vortice Rotante"] = {
164880,
},
["Vortice di Sangue"] = {
164881,
164883,
165151,
},
["Lancio Uovo di Goren"] = {
164884,
},
["Polline di Petalotruce"] = {
164885,
164886,
},
["Holy Channeling Test"] = {
164890,
},
["Evocazione: Attaccante in Mischia"] = {
164891,
},
["Evocazione: Attaccante Magico"] = {
164892,
},
["Evocazione: Totem del Vento Fiammeggiante"] = {
164896,
},
["Evocazione: Cacciatore dell'Ombra Ukambe"] = {
164898,
165056,
},
["Vento Fiammeggiante"] = {
164899,
164903,
},
["Evocazione: Jasper Fel"] = {
164900,
165060,
},
["Spazzata di Lava"] = {
164901,
164956,
165152,
},
["Possesso Arma ad Asta"] = {
164902,
},
["Trasformazione: Esiliato Schiavizzato"] = {
164905,
165033,
},
["Carica della Pira"] = {
164906,
164908,
164909,
},
["Possesso Spada"] = {
164911,
164912,
426899,
},
["Impatto Cinetico"] = {
164915,
164917,
164918,
},
["Depressione"] = {
164924,
164926,
164927,
164928,
273123,
},
["Fossa di Fango"] = {
164939,
164940,
164941,
164942,
},
["Spezzavita"] = {
164943,
164964,
},
["Tempesta Sporca"] = {
164944,
164945,
164946,
164947,
164948,
165269,
},
["Rumble 3 (Impact)"] = {
164954,
},
["Ride Vehicle/Maintain Summon"] = {
164968,
},
["Soffio Rubato"] = {
164969,
169291,
181366,
},
["Spine Danzanti"] = {
164973,
169571,
173762,
},
["Scelta Personaggio"] = {
164977,
165001,
176719,
176720,
191811,
191814,
197124,
197135,
197143,
197999,
198000,
201092,
201343,
201344,
213702,
305226,
311061,
1226829,
1238790,
1242858,
1244230,
1244231,
1244232,
1244233,
1244234,
1285599,
1310084,
1310085,
1310107,
1310109,
1310111,
1310112,
1310113,
1310114,
1310115,
1310632,
},
["Locanda"] = {
164980,
164981,
165002,
165003,
176708,
176709,
176712,
176713,
180997,
181000,
},
["Emporio"] = {
164982,
164983,
165004,
165006,
176710,
176711,
176715,
176716,
180996,
180998,
},
["Circolo del Potere Naturale"] = {
164984,
164985,
},
["Darkscryer's Dome FX Beam"] = {
164986,
},
["Anello di Spine"] = {
164987,
},
["Cosmetic Swirl State"] = {
164988,
},
["A Quick Fly Over"] = {
164995,
},
["Inno di Fuoco"] = {
164998,
165204,
},
["Garrison - Force Banter - Guard - Danger"] = {
165005,
},
["Infusione Effige"] = {
165007,
},
["Rivelazione Rugiada"] = {
165011,
},
["Seguace: Ang'kra, l'Alchimista"] = {
165012,
165229,
},
["Evocazione: Liquido Vivente"] = {
165014,
165015,
},
["Possesso Cadavere di Ragno"] = {
165016,
},
["Ride Vehicle Cancel"] = {
165018,
},
["Glifo - Tempesta"] = {
165020,
},
["Evocazione: Cannone Mozzo"] = {
165022,
},
["Evocazione: Effige dell'Illusione"] = {
165025,
165107,
},
["Piazzamento Effige dell'Illusione"] = {
165026,
165110,
},
["Dummy Aura - See Qiana Moonshadow (Follower Mission Turn In)"] = {
165027,
},
["Cancel Dummy Aura - See Qiana Moonshadow (Follower Mission Turn In)"] = {
165028,
},
["Scorta con Maraad"] = {
165032,
},
["Starnuto Gelido"] = {
165034,
},
["Mente Fredda"] = {
165035,
190446,
190447,
205423,
231584,
278813,
280605,
},
["Kilrogg Reveal Phase Aura"] = {
165052,
},
["Cancel Phase Aura"] = {
165053,
},
["Aspirazione Oscura"] = {
165059,
},
["Bleeding Hollow: Sneaky Army"] = {
165061,
},
["Tastes Like Chicken: Quest Complete"] = {
165066,
},
["Kure's Chamber - Summon Bunny Controller"] = {
165067,
},
["Arricchimento Pozza"] = {
165068,
},
["Bunny Controller Spell"] = {
165069,
},
["Reverse Cast Summon Camo Outcast"] = {
165070,
},
["Summon Camo Outcast"] = {
165071,
},
["Spinta Esercito"] = {
165072,
},
["Persuasione del Calcaradure Giovane"] = {
165073,
},
["New Babies: Quest Completion - Summon Young Meadowstomper 01"] = {
165074,
},
["New Babies: Quest Completion - Summon Oli"] = {
165075,
},
["Guarnigione: Giardino d'Erbalismo"] = {
165077,
},
["New Babies: Quest Completion - Summon Vera"] = {
165079,
},
["Fruitful Ventures: Mod Aura Vision - Quest-Specific 1"] = {
165080,
},
["Elekk Triste"] = {
165081,
},
["Close Personal Phase"] = {
165084,
},
["Schegge di Ghiaccio"] = {
165085,
165086,
},
["Iyu Has Come"] = {
165087,
},
["Santuario Congelato"] = {
165090,
},
["Mod Scale -20%"] = {
165091,
},
["Benedetto"] = {
165092,
223220,
278680,
},
["Respiro Virulento"] = {
165093,
},
["Trasformazione Decimatus"] = {
165095,
},
["Oscurità Infinita"] = {
165102,
313039,
313040,
313041,
},
["Debug - Garrison - Remove Need, Ground Target"] = {
165104,
},
["Chain to Gronn Right Foot"] = {
165105,
},
["Chain to Gronn Left Foot"] = {
165106,
},
["Chain to Gronn Left Arm"] = {
165108,
176002,
},
["Chain to Gronn Right Arm"] = {
165109,
176003,
},
["SMV - Garrison - Alliance - Bind"] = {
165111,
},
["Wandering Spirit Dummy"] = {
165112,
},
["Shadowy Ghost Visual"] = {
165114,
173216,
209381,
211179,
213677,
226366,
231201,
250638,
251383,
259678,
295709,
312531,
312534,
},
["Ping Hataaru - First Crystal"] = {
165118,
},
["Ping Hataaru - Finished"] = {
165119,
},
["Abito di Goren"] = {
165120,
},
["Scarica di Veleno"] = {
165123,
426350,
428450,
1289275,
1290774,
1291594,
1292476,
1303366,
1306230,
},
["Tentacoli Strappanti"] = {
165124,
165125,
165130,
165147,
},
["Stop Carrying a Crystal"] = {
165126,
},
["Alleviamento"] = {
165131,
165511,
},
["Maledizione di Krong"] = {
165134,
},
["New Babies: Quest Completion - Summon Young Meadowstomper 02"] = {
165136,
},
["New Babies: Quest Completion - Summon Young Meadowstomper 03"] = {
165137,
},
["New Babies: Quest Completion - Summon Young Meadowstomper 04"] = {
165139,
},
["New Babies: Quest Completion - Summon Young Meadowstomper 05"] = {
165140,
},
["Play Client-Side Scene: Rexxar's Arrival"] = {
165149,
},
["Lancio Pesce al Drago"] = {
165153,
},
["[DNT] Cosmetic - Heart State"] = {
165155,
},
["New Babies: Quest Completion Dummy Event to Digrem"] = {
165156,
},
["Teletrasporto: Trono degli Elementi"] = {
165158,
},
["Garrison - Has Mug"] = {
165159,
},
["New Babies: Quest Completion Digrem Knocked Down"] = {
165160,
},
["Possesso Pesce"] = {
165163,
217400,
267970,
375027,
396228,
},
["Evocazione: Portale e Evocazione Drek'thar"] = {
165165,
},
["Overgrown Outpost - Ignore Movement Force"] = {
165167,
},
["Sintonia Spettrale"] = {
165170,
},
["Annebbiamento Spettrale"] = {
165171,
165235,
165801,
165869,
},
["Musichetta Vittoria Alleanza"] = {
165174,
165176,
},
["In The Bulbs"] = {
165177,
},
["Orlo del Vuoto"] = {
165178,
165181,
165675,
166123,
166128,
},
["Squarciato"] = {
165180,
411116,
413064,
413065,
413066,
},
["Raccolta Minerale"] = {
165184,
437017,
451027,
},
["Talismano dei Mantorosso"] = {
165185,
},
["Minerale Intatto"] = {
165186,
},
["Potenziamento del Cristallo di Hataaru"] = {
165187,
},
["Debug - Garrison - Push Advert - Attack Enemy (short)"] = {
165188,
},
["Debug - Garrison - Suppress Advert - Attack Enemy"] = {
165189,
},
["Maledizione di Kor'lok"] = {
165192,
},
["Tentacolo Strappante"] = {
165198,
165200,
},
["Crescita Acchiappamosche Vignaspina"] = {
165199,
},
["Strillo Disorientante"] = {
165203,
220060,
1238294,
1252805,
},
["Missile del Cristallo di Hataaru"] = {
165205,
},
["Masticazione Pesce"] = {
165207,
},
["Artigli Malati"] = {
165208,
316226,
1256584,
1256586,
},
["Impatto del Cristallo di Hataaru"] = {
165212,
},
["Evocazione: Architetto"] = {
165214,
},
["Force Current Target to Ride Me"] = {
165217,
306535,
328327,
},
["Visione del Vincolo"] = {
165218,
},
["Spacca Rocce"] = {
165220,
165224,
165250,
},
["Infusione Ardente"] = {
165223,
1272260,
},
["Vapori di Acchiappamosche"] = {
165226,
165227,
166453,
166563,
},
["Lancia del Cacciagronn"] = {
165228,
},
["Evocazione: Locandiere"] = {
165240,
300542,
},
["Evocazione: Khadgar (Apertura Portale)"] = {
165242,
},
["Un fungo tra noi"] = {
165244,
165245,
},
["Precast / Cast Test Missile"] = {
165251,
},
["Carry Bucket"] = {
165253,
},
["Carry Bucket (Full)"] = {
165254,
},
["Evocazione: Idra Malata"] = {
165256,
},
["Escape Arena Credit"] = {
165265,
},
["Enter Arena"] = {
165271,
},
["Evocazione: Pipper (Portale)"] = {
165273,
},
["Evocazione: Lavoratore della Guarnigione 001 (Portale)"] = {
165274,
},
["Summon - Assistant Brightstone 002 (Portal)"] = {
165275,
},
["Evocazione: Lavoratore della Guarnigione 003 (Portale)"] = {
165276,
},
["Evocazione: Lavoratore della Guarnigione 004 (Portale)"] = {
165277,
},
["Evocazione: Sentinella di Pioggia di Stelle (Portale)"] = {
165278,
},
["Evocazione: Torretta Apexis"] = {
165279,
},
["Evocazione: Delas Zannastrale (Portale)"] = {
165280,
},
["Evocazione: Pila di Legna"] = {
165281,
165285,
},
["Garrison - Dwarf Male - Carrying Lumber"] = {
165284,
},
["Kill Credit - Portal Opens (Back Up)"] = {
165289,
},
["Cosmetic - Emote Eat"] = {
165290,
},
["Transform - Archmage Khadgar - Raven Form"] = {
165291,
},
["Hemet's Happy Hunting Grounds: Hemet Fires Rifle"] = {
165292,
},
["Hemet's Happy Hunting Grounds: Hemet Throws Dynamite"] = {
165293,
},
["Dummy Aura - See Khadgar (Opening Portal)"] = {
165294,
},
["Cancel Dummy Aura - Dummy Aura - See Khadgar (Opening Portal)"] = {
165295,
},
["Griglie Ardenti"] = {
165296,
165297,
},
["Evocazione: Grifone"] = {
165301,
199492,
199691,
252838,
256566,
256729,
262018,
262048,
277166,
322432,
332912,
},
["Ricerca: Inchiostro di Mezzanotte"] = {
165304,
},
["Comunione con Nobundo"] = {
165306,
},
["Hemet's Happy Hunting Grounds: Hemet Throws Bottle"] = {
165311,
},
["Cosmetic Void Missile"] = {
165316,
165317,
165877,
171058,
},
["Attacco con la Terra"] = {
165318,
165322,
},
["Piccola Falena Splendente"] = {
165319,
},
["Bufera della Tempesta"] = {
165329,
165330,
},
["Item - Warrior T17 Arms 4P Bonus"] = {
165336,
},
["Item - Warrior T17 Fury 2P Bonus"] = {
165337,
},
["Item - Warrior T17 Protection 2P Bonus"] = {
165338,
},
["Maestro dello Scudo"] = {
165340,
},
["Item - Warrior T17 Arms 2P Bonus"] = {
165345,
},
["Sonno del Drago"] = {
165347,
385656,
},
["Barile di Birra di Hemet"] = {
165348,
},
["Item - Warrior T17 Fury 4P Bonus"] = {
165349,
},
["Controllore Scatto d'Ira"] = {
165350,
},
["Item - Warrior T17 Protection 4P Bonus"] = {
165351,
},
["Item - Monk T17 Brewmaster 4P Bonus"] = {
165352,
},
["Item - Monk T17 Brewmaster 2P Bonus"] = {
165353,
},
["Riflessi Fulminei"] = {
165356,
231065,
},
["Turbine Perforante"] = {
165371,
165373,
165384,
165385,
},
["Defense System Trigger Aura"] = {
165382,
},
["Pazzia Fatua"] = {
165388,
},
["Item - Monk T17 Windwalker4P Bonus"] = {
165402,
},
["Item - Monk T17 Windwalker2P Bonus"] = {
165403,
},
["Item - Monk T17 Mistweaver 2P Bonus"] = {
165404,
},
["Lancio Lame Rotanti"] = {
165405,
},
["Item - Druid T17 Guardian 2P Bonus"] = {
165410,
},
["Anomalia Arcana"] = {
165412,
165413,
165414,
441959,
452865,
1225330,
1225332,
1225561,
1225563,
1225586,
1227776,
},
["Folata Ghiacciata"] = {
165416,
},
["Riporto Animale"] = {
165417,
},
["SpecialUnarmed With Earth"] = {
165420,
},
["Item - Druid T17 Guardian 4P Bonus"] = {
165423,
},
["Evocazione: Talbuk di Occhibelli"] = {
165429,
},
["Item - Druid T17 Feral 2P Bonus"] = {
165431,
},
["Item - Druid T17 Feral 4P Bonus"] = {
165432,
},
["Item - Druid T17 Balance 2P Bonus"] = {
165433,
},
["Ritorno da K'ara"] = {
165434,
},
["Unione d'Ombra"] = {
165435,
165436,
},
["Item - Druid T17 Restoration 2P Bonus"] = {
165437,
},
["Item - Paladin T17 Holy 2P Bonus"] = {
165438,
},
["Item - Paladin T17 Retribution 4P Bonus"] = {
165439,
},
["Item - Paladin T17 Retribution 2P Bonus"] = {
165440,
},
["Larry Test Polymorph Turret"] = {
165444,
},
["Item - Paladin T17 Protection 2P Bonus"] = {
165446,
},
["Barricata della Fede"] = {
165447,
385724,
385726,
},
["Item - Warlock T17 Affliction 2P Bonus"] = {
165448,
},
["Item - Warlock T17 Affliction 4P Bonus"] = {
165449,
},
["Item - Warlock T17 Demonology 2P Bonus"] = {
165450,
},
["Item - Warlock T17 Demonology 4P Bonus"] = {
165451,
},
["Item - Warlock T17 Destruction 4P Bonus"] = {
165452,
},
["Item - Warlock T17 Destruction 2P Bonus"] = {
165455,
},
["Ricerca: Inchiostro del Leone"] = {
165456,
},
["Item - Mage T17 Fire 2P Bonus"] = {
165458,
},
["Item - Mage T17 Fire 4P Bonus"] = {
165459,
},
["Ricerca: Inchiostro di Giadafulgida"] = {
165460,
},
["Ricerca: Inchiostro Celestiale"] = {
165461,
},
["Ricerca: Inchiostro Rilucente"] = {
165463,
},
["Ricerca: Inchiostro Etereo"] = {
165464,
},
["Ricerca: Inchiostro del Mare"] = {
165465,
},
["Ricerca: Inchiostro di Nerocupo"] = {
165466,
},
["Ricerca: Inchiostro dei Sogni"] = {
165467,
},
["Item - Mage T17 Frost 4P Bonus"] = {
165469,
},
["Item - Mage T17 Frost 2P Bonus"] = {
165470,
},
["Item - Mage T17 Arcane 2P Bonus"] = {
165475,
},
["Item - Mage T17 Arcane 4P Bonus"] = {
165476,
},
["Item - Rogue T17 Combat 4P Bonus"] = {
165478,
},
["Item - Rogue T17 Combat 2P Bonus"] = {
165480,
},
["Item - Rogue T17 Subtlety 2P Bonus"] = {
165482,
},
["Dramma Massimo"] = {
165483,
},
["Sleep Powder Visual"] = {
165489,
},
["Warm Up Defense of Karabor Scenario"] = {
165490,
},
["Su di Giri"] = {
165491,
177292,
280115,
405726,
469272,
469274,
},
["Evocazione: Rexxar"] = {
165492,
165493,
166696,
166703,
167374,
167375,
168957,
220816,
284457,
285773,
285775,
460247,
460306,
},
["Evocazione: Taglierino"] = {
165496,
165709,
165725,
},
["The Might of the Alliance: Launch Nagrand 6.0 Finale Scenario"] = {
165499,
},
["The Might of the Alliance: Spin Up Scenario"] = {
165500,
},
["Soffio Fulminante"] = {
165502,
165503,
},
["Mycena Rinvigorente"] = {
165504,
},
["Furia dell'Artiglio"] = {
165506,
165507,
178703,
268739,
268741,
268744,
456255,
},
["Lame Rapide"] = {
165509,
},
["Teschio Ridente"] = {
165512,
},
["Item - Rogue T17 Subtlety 4P Bonus"] = {
165514,
},
["Item - Rogue T17 Assassination 2P Bonus"] = {
165516,
},
["Item - Hunter T17 Beast Mastery 2P Bonus"] = {
165517,
},
["Item - Hunter T17 Beast Mastery 4P Bonus"] = {
165518,
},
["Item - Hunter T17 Marksmanship 2P Bonus"] = {
165519,
},
["The Might of the Horde: Spin Up Scenario"] = {
165522,
},
["Item - Hunter T17 Marksmanship 4P Bonus"] = {
165525,
},
["The Might of the Horde: Launch Nagrand 6.0 Finale Scenario"] = {
165529,
},
["Difensore Ferito"] = {
165538,
},
["Item - Hunter T17 Survival 2P Bonus"] = {
165544,
},
["Item - Hunter T17 Survival 4P Bonus"] = {
165545,
},
["Item - Death Knight T17 Frost 2P Bonus"] = {
165547,
},
["Calcio a Gancio"] = {
165548,
},
["Escape Arena"] = {
165549,
},
["The Might of the Alliance: Speak with Vindicator Yrel Kill Credit"] = {
165550,
},
["The Might of the Horde: Speak with Durotan Kill Credit"] = {
165552,
},
["Sanitizzante"] = {
165555,
165560,
},
["Gas Sanitizzante"] = {
165562,
},
["Remount Timer"] = {
165563,
},
["Ricerca: Inchiostro di Lunafulgida"] = {
165564,
},
["Cosmetic Lobstrok Undeath"] = {
165565,
},
["Passo Indietro"] = {
165566,
},
["Jump Kick"] = {
165567,
},
["Item - Death Knight T17 Frost 4P Bonus"] = {
165568,
},
["Lama Runica Congelata"] = {
165569,
170202,
170575,
178808,
},
["Item - Death Knight T17 Blood 4P Bonus"] = {
165571,
},
["Remount Porkchop"] = {
165572,
},
["Item - Death Knight T17 Unholy 4P Bonus"] = {
165574,
},
["Item - Death Knight T17 Unholy 2P Bonus"] = {
165575,
},
["Item - Shaman T17 Restoration 2P Bonus"] = {
165576,
},
["Item - Shaman T17 Elemental 2P Bonus"] = {
165577,
},
["Respiro del Cadavere"] = {
165578,
165579,
},
["Item - Shaman T17 Elemental 4P Bonus"] = {
165580,
},
["Quest Complete - Ping the Zealot"] = {
165582,
},
["Veleno d'Incubo"] = {
165586,
168889,
},
["Evocazione: Caserma"] = {
165588,
},
["Evocazione: Armeria"] = {
165590,
},
["Trigger Biting Flurry"] = {
165592,
},
["Evocazione: Incubo"] = {
165593,
168891,
200687,
322283,
322284,
322285,
344437,
344441,
},
["Esplosione d'Incubo"] = {
165594,
168890,
332930,
332931,
},
["Sguardo dell'Abisso"] = {
165595,
178543,
},
["Illusion Effigy Mirror Image"] = {
165596,
},
["Illusion Effigy Area Trigger"] = {
165597,
},
["Trigger Iron Charge"] = {
165598,
},
["Beneficio della Velocità d'Inseguimento"] = {
165599,
},
["Talenti Livello 1 Sbloccati"] = {
165600,
},
["Cosmetic - Mayor Nurg's Shredder Fungus"] = {
165602,
},
["Item - Shaman T17 Enhancement 2P Bonus"] = {
165605,
},
["Infusione di Sole"] = {
165606,
171503,
222010,
242544,
303234,
305930,
1252877,
1258205,
},
["Vincoli del Vuoto"] = {
165607,
},
["Kill Credit - Iron Demolisher"] = {
165608,
},
["Item - Shaman T17 Enhancement 4P Bonus"] = {
165610,
},
["Evocazione: Naielle"] = {
165612,
},
["Item - Priest T17 Discipline 2P Bonus"] = {
165614,
},
["Evocazione: Guardia 3"] = {
165617,
},
["Evocazione: Scherzo Fungino"] = {
165619,
},
["Item - Priest T17 Holy 2P Bonus"] = {
165621,
},
["Garrison - Attack - Victory - Horde - High"] = {
165624,
},
["Test Skybox"] = {
165626,
},
["Garrison - Attack - Victory Sound (Music) - Horde"] = {
165627,
},
["Item - Priest T17 Shadow 2P Bonus"] = {
165628,
},
["Item - Priest T17 Shadow 4P Bonus"] = {
165629,
},
["Ingresso Maladaar e Qiana"] = {
165632,
},
["Ingresso Liadrin e Olin"] = {
165633,
},
["Item - Warrior WoD PvP Arms 2P Bonus"] = {
165636,
},
["Attacco Cristallo"] = {
165637,
},
["Item - Warrior WoD PvP Fury 2P Bonus"] = {
165639,
},
["Item - Warrior WoD PvP Protection 2P Bonus"] = {
165641,
},
["Uccisione Costina"] = {
165643,
},
["Piazzamento Campo Minato"] = {
165645,
165646,
165649,
165651,
165652,
165654,
165659,
165661,
},
["Vignette - Summon Nizzix Missfire"] = {
165653,
},
["Evocazione: Esplosione"] = {
165656,
},
["Isola delle Ombre"] = {
165660,
},
["Patto Sacrificale"] = {
165662,
175555,
175556,
175900,
320004,
320005,
327574,
327611,
327965,
},
["Guida Costina"] = {
165665,
},
["Egida Arcana"] = {
165667,
214089,
1232707,
1232711,
1232720,
1234422,
1234423,
1234424,
1234425,
1234426,
},
["Anime Coalescenti"] = {
165668,
},
["Item - Warrior WoD Warrior 4P Bonus"] = {
165670,
},
["Esplosione della Vilfiamma"] = {
165671,
},
["Acido della Vilfiamma"] = {
165673,
},
["Item - 1H Weapon Proc Instant Damage"] = {
165678,
},
["Bacio Infuocato"] = {
165679,
},
["Vuoto Sferzante"] = {
165685,
244916,
248733,
255284,
},
["Terreno Instabile"] = {
165686,
211750,
256801,
298650,
344503,
403207,
403212,
403214,
},
["Totem della Mostruosità del Vuoto"] = {
165689,
},
["Evocazione: Membro dell'Equipaggio Ferito"] = {
165690,
},
["Item - Monk WoD PvP Brewmaster 2P Bonus"] = {
165691,
},
["Force Cast Summon Injured Crewman"] = {
165693,
},
["Mostruosità del Vuoto"] = {
165694,
},
["Void Totem Maintain Summon"] = {
165695,
},
["Item - Monk WoD PvP Mistweaver 4P Bonus"] = {
165697,
},
["Item - Druid WoD PvP Feral 4P Bonus"] = {
165698,
},
["Item - Druid WoD PvP Balance 2P Bonus"] = {
165701,
},
["Debug - Garrison - Remove Need, Hotspot (Run)"] = {
165706,
},
["Item - Druid WoD PvP Restoration 4P Bonus"] = {
165707,
},
["Antico Carbonizzato"] = {
165710,
},
["Garrison - Attack - Goren Spawn in, Pre-"] = {
165716,
},
["Garrison - Attack - Goren Spawn in, Pre-, Attack Guard"] = {
165727,
},
["Apprendi Specializzazione Guarnigione: Guardie Minerarie"] = {
165728,
},
["Seguace: Kaz l'Urlatrice"] = {
165729,
},
["Forgiatura Tempesta"] = {
165756,
165759,
166649,
166768,
},
["Rete Velenosa"] = {
165776,
165777,
217382,
},
["Esplosione di Ragnetti"] = {
165780,
},
["Runa della Voracità Interminabile"] = {
165787,
165794,
},
["Garrison - Attack - Boss Intro Sound - Breakers"] = {
165789,
},
["Garrison - Attack - Boss Intro Sound - minions -  Breakers"] = {
165790,
},
["Comunione con il Vuoto"] = {
165791,
1248050,
1248055,
1248060,
1262475,
1263376,
1263378,
},
["Missile del Vuoto"] = {
165792,
165793,
275584,
307268,
1242161,
1242387,
},
["Rituale Incendiario"] = {
165795,
},
["Nel Vivo della Lotta"] = {
165796,
202602,
202603,
232342,
235105,
240256,
288281,
288524,
},
["Give Ritual Participant Quest Credit"] = {
165799,
},
["Talbuk di Telaar"] = {
165803,
},
["Sputafuoco del Maestro di Guerra"] = {
165804,
},
["Evocazione: Picchiateste"] = {
165805,
172365,
172380,
},
["Tempesta del Vuoto"] = {
165806,
165812,
165815,
165818,
167039,
167040,
170821,
170826,
171689,
171714,
244922,
244925,
244928,
260226,
260229,
260509,
260524,
260525,
286294,
286301,
316011,
316013,
316014,
316016,
426806,
426819,
427353,
427354,
1225336,
1226380,
1227729,
1259263,
1259408,
1263532,
1263767,
1265030,
},
["Potenziamento Arma"] = {
165808,
171652,
171653,
177361,
177362,
178250,
181407,
181411,
181413,
187500,
187504,
187506,
187523,
187527,
187529,
187535,
187550,
187552,
189236,
189237,
189238,
189239,
},
["Inceneritore"] = {
165813,
165823,
165829,
203284,
203285,
246976,
464149,
464163,
464164,
464165,
467821,
1221385,
},
["Velo Empio"] = {
165814,
},
["Scene: Flame On"] = {
165816,
},
["Ping Maraad - Starting Exarch Quests"] = {
165827,
},
["Jump Charge Demon Creator + Ride Me"] = {
165834,
},
["Viticci Penetranti"] = {
165839,
},
["Item - Attacks Proc Versatility"] = {
165840,
},
["Onorificenza del Gladiatore"] = {
165844,
181201,
344883,
365043,
396081,
1307761,
1317188,
},
["Notte Avvolgente"] = {
165846,
165876,
},
["Alito dell'Antico"] = {
165851,
169714,
217745,
},
["Vincolavento"] = {
165859,
},
["Pronto per le Incursioni"] = {
165860,
},
["Turog Area Trigger"] = {
165861,
},
["Anteprima Arena"] = {
165862,
},
["Evocazione: Dionor"] = {
165863,
},
["Spazzato Via"] = {
165865,
165868,
},
["Rottura Ponte"] = {
165867,
},
["Attrazione del Vuoto"] = {
165871,
},
["Scelta Mascotte da Evocare"] = {
165872,
},
["Carico"] = {
165873,
1214013,
1214027,
1256924,
1256925,
},
["Raffica di Dardi del Vuoto"] = {
165874,
165875,
269282,
288892,
288909,
303627,
309812,
311046,
311576,
314149,
314763,
314771,
315916,
317507,
463104,
1239448,
1239451,
1240722,
1240735,
},
["Abandon \"Flame On\""] = {
165882,
},
["Evocazione: Marine dell'Alleanza 001"] = {
165883,
},
["Nova Infernale"] = {
165884,
},
["Item - Paladin WoD PvP Retribution 2P Bonus"] = {
165886,
},
["Determinazione Virtuosa"] = {
165889,
},
["Evocazione: Marine dell'Alleanza 002"] = {
165890,
},
["Evocazione: Marine dell'Alleanza 003"] = {
165891,
},
["Aura Fungolucente"] = {
165892,
},
["Evocazione: Marine dell'Alleanza 004"] = {
165893,
},
["Evocazione: Marine dell'Alleanza 005"] = {
165894,
},
["Item - Paladin WoD PvP Retribution 4P Bonus"] = {
165895,
},
["Audacia degli Altomaglio"] = {
165898,
},
["Vita Primordiale"] = {
165899,
},
["Copertura di Elune"] = {
165900,
},
["Brutalità"] = {
165901,
188010,
198114,
261960,
424557,
1251319,
1251790,
1273057,
1292193,
},
["Item - Paladin WoD PvP Protection 2P Bonus"] = {
165905,
},
["Urto Tagliaterra"] = {
165907,
},
["Urto Frantumaterra"] = {
165908,
},
["Trasporto Contenitore"] = {
165913,
},
["Aura di Shinri"] = {
165916,
},
["Magnify... Enhance"] = {
165918,
},
["I Saw Solis"] = {
165919,
},
["Remove Powerup Bunny (forward cone)"] = {
165928,
},
["Esplosione di Spore"] = {
165929,
173737,
427710,
441502,
441504,
445910,
1217589,
1280006,
},
["Apprendi Specializzazione Guarnigione: Carri Minerari"] = {
165930,
},
["Test Camera Shake Spell 1"] = {
165931,
},
["Razzo dei Goblin"] = {
165932,
},
["Urto Sfondaterra"] = {
165934,
165935,
166174,
166175,
},
["Atterraggio dei Razzi dei Goblin"] = {
165936,
},
["Test Camera Shake Spell"] = {
165937,
165938,
},
["Powerup Visual - Fork - Beams (garrison)"] = {
165940,
},
["Powerup Visual - Fork - Find Valid Fork Targets (garrison), parent"] = {
165941,
},
["Powerup Visual - Fork (garrison)"] = {
165948,
178732,
178733,
},
["Radici Profonde"] = {
165950,
206852,
233755,
238122,
287610,
},
["Cancel Deep Roots"] = {
165953,
},
["Attivazione Razzo dei Goblin"] = {
165955,
},
["Jump to Powerup (Get Target) - Fork, Long, (garrison)"] = {
165958,
},
["Item - Warlock WoD PvP Demonology 4P Bonus"] = {
165967,
},
["Furia Demoniaca"] = {
165968,
176777,
176780,
176782,
234397,
234398,
},
["Event - AO - PRIMITIVE - Jump to Powerup  (garrison) cooldown"] = {
165969,
},
["Item - Warlock WoD PvP Destruction 4P Bonus"] = {
165970,
189209,
},
["Lancio Telecinetico"] = {
165971,
323142,
323143,
323148,
323150,
323209,
323221,
329262,
1237634,
},
["Raggio Acchiappafantasmi dei Goblin"] = {
165972,
},
["Gatto Volante Magico"] = {
165974,
},
["Morgak's Overwatch Portal to Start"] = {
165975,
},
["Item - Mage WoD PvP Fire 2P Bonus"] = {
165977,
},
["Scontro Telecinetico"] = {
165978,
},
["Macchina Volante di Kimzee"] = {
165982,
166065,
},
["Guida Macchina Volante"] = {
165984,
183067,
},
["Powerup - Area Trigger - Generic - OnSpawn (garrison)"] = {
165987,
},
["Perla di Lucifrium"] = {
165988,
171614,
175486,
},
["Distruzione Spore"] = {
165989,
165990,
},
["Trail of Flame Visual (Large)"] = {
165991,
},
["Cancel Trail of Flame Visual"] = {
165993,
},
["Item - Rogue WoD PvP 2P Bonus"] = {
165995,
},
["Circolo delle Rune degli Ogre"] = {
165998,
},
["Velocità Spettrale"] = {
165999,
},
["Globo Telecinetico"] = {
166000,
166069,
},
["Item - Hunter WoD PvP 2P Bonus"] = {
166005,
},
["Visione lontana"] = {
166007,
},
["Morgak's Overwatch Portal to End"] = {
166011,
},
["Item - Hunter WoD PvP Survival 4P Bonus"] = {
166012,
},
["Guanti Brucianti"] = {
166013,
},
["Pacciamato"] = {
166019,
},
["Item - Death Knight WoD PvP 2P Bonus"] = {
166020,
},
["Assalto Macabro"] = {
166021,
},
["Flaming Boomspark (Cosmetic)"] = {
166023,
},
["10X Horde Currency Turn-in"] = {
166025,
},
["Burninator Explodes (Cosmetic)"] = {
166026,
},
["Bagliore del Vuoto"] = {
166027,
187879,
310390,
310393,
310396,
310404,
310406,
431240,
431241,
431249,
431259,
434210,
434211,
1223666,
1223667,
1223671,
1223715,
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
["Spacca!"] = {
166031,
},
["Shatter Ground Visuals"] = {
166042,
},
["Garrison - Construct - Power Up Control Visual"] = {
166043,
},
["Mappa del Tesoro: Valle di Torvaluna"] = {
166046,
170681,
},
["Mappa del Tesoro: Gorgrond"] = {
166047,
170682,
},
["Mappa del Tesoro: Talador"] = {
166048,
170683,
},
["Mappa del Tesoro: Guglie di Arakk"] = {
166049,
170684,
},
["Mappa del Tesoro: Nagrand"] = {
166050,
170685,
},
["Mappa del Tesoro: Giungla di Tanaan"] = {
166051,
},
["Ride Vehicle (garrison toy)"] = {
166052,
},
["Salto dall'Aereo"] = {
166053,
},
["Seguace: Mantodoro lo Scuoiatore"] = {
166054,
},
["Moss Filler"] = {
166055,
},
["Item - Death Knight WoD PvP Frost 4P Bonus"] = {
166056,
},
["Lancio Assistito del Razzo"] = {
166058,
},
["Item - Death Knight WoD PvP Unholy 4P Bonus"] = {
166061,
},
["Venditore di Morte"] = {
166062,
387223,
387235,
408376,
},
["Item - Shaman WoD PvP Restoration 4P Bonus"] = {
166063,
},
["Rivett Ride Vehicle"] = {
166064,
},
["Pennello"] = {
166067,
294174,
464561,
},
["Kimzee's Flying Machine - Rivett"] = {
166068,
},
["Elekk di Peluche"] = {
166071,
168849,
},
["Evocazione: Squadra Assente"] = {
166072,
166073,
},
["Posizionamento Segnalatore"] = {
166074,
1259434,
},
["Attivazione Aliante"] = {
166083,
166091,
},
["Vendetta della Tempesta"] = {
166087,
166093,
166114,
423839,
424371,
442345,
442355,
442456,
460190,
460194,
463423,
464271,
},
["Teleport Off Throne"] = {
166090,
},
["Garrison - Construct - Powerup - Vehicle - OnSpawn"] = {
166094,
},
["Cosmetic - Electric Explosion"] = {
166095,
166446,
282582,
},
["Item - Shaman WoD PvP Elemental 4P Bonus"] = {
166096,
},
["Powerup Visual - Fork - Find Valid Fork Targets (garrison)"] = {
166097,
},
["General Trigger 3"] = {
166098,
258229,
262886,
275069,
319987,
320792,
1300357,
1300359,
},
["Powerup Visual - Fork - Beams (garrison), Cosmetic, While NOT Moving"] = {
166099,
},
["Concentrazione Ancestrale"] = {
166100,
},
["Cromaug Dead - General Trigger 10"] = {
166101,
},
["A- Check if Viziers Dead (Cromaug)"] = {
166102,
166119,
},
["Item - Shaman WoD PvP Enhancement 2P Bonus"] = {
166103,
},
["Zulmork Dead - General Trigger 9"] = {
166104,
},
["A- Check if Viziers Dead (Zulmork)"] = {
166105,
166120,
},
["Vorgorsh Dead - General Trigger 9"] = {
166106,
},
["A- Check if Viziers Dead (Vorgorsh)"] = {
166107,
166121,
},
["Utilizzo Cannocchiale"] = {
166109,
263113,
287602,
287612,
},
["Seguace: Mastro Ingegnere Romuul"] = {
166111,
},
["Powerup Visual - Fork - Beams (garrison), While Moving"] = {
166112,
},
["Seguace: Fiona"] = {
166113,
},
["Powerup Visual - Fork - (garrison), Track State, NOT moving"] = {
166115,
},
["Seguace: Gidwin Treccedoro"] = {
166116,
},
["Seguace: Tarenar Sferzasole"] = {
166117,
},
["Cosmetic - Fiery Explosion + Nova"] = {
166124,
},
["Potenziamento Fossa di Riproduzione"] = {
166125,
},
["Seguace: Roona"] = {
166126,
},
["Seguace: Shelly Hamby"] = {
166127,
},
["Possesso Palla"] = {
166129,
376312,
377111,
385275,
396319,
},
["Seguace: Apprendista Ingegnere Andren"] = {
166130,
},
["Cosmetic - Knockdown"] = {
166134,
166447,
},
["Seguace: Guardaselve Chel"] = {
166135,
},
["Seguace: Vendicatore Onaala"] = {
166136,
},
["Antico Zannaperlacea"] = {
166137,
},
["Irradiazione Accecante"] = {
166138,
166139,
166140,
309398,
316996,
316997,
},
["Seguace: Rulkan"] = {
166141,
},
["Lancio Reliquia"] = {
166145,
354616,
354620,
354637,
354694,
354695,
354701,
},
["Char the Burning"] = {
166146,
},
["Mercante di Carne"] = {
166147,
},
["Macellaio"] = {
166148,
200554,
474002,
474003,
},
["Evocazione: Khaano"] = {
166151,
},
["Trasformazione Potenziamento: Salto"] = {
166152,
},
["Trasformazione Potenziamento: Slancio"] = {
166154,
},
["Trasformazione Potenziamento: Cure"] = {
166155,
},
["1 Second Aura"] = {
166158,
},
["Summon Relic Bunny"] = {
166160,
166251,
},
["Stun + KB Immune"] = {
166164,
},
["Seguace: Abatha l'Alchimista"] = {
166167,
},
["Resti del Condotto del Potere"] = {
166169,
},
["Equilibrio"] = {
166176,
169482,
200576,
223256,
226745,
226773,
296665,
364489,
1294856,
1294860,
1294862,
1294864,
1294889,
},
["Blocco di Scudo"] = {
166177,
},
["Ritual of Binding: Play Scene - Into the Underpale"] = {
166190,
},
["Illusione di Reshad"] = {
166203,
},
["Macigni degli Ogron"] = {
166206,
166208,
166209,
},
["Frantumazione dell'Illusione"] = {
166211,
166212,
1254707,
},
["Bloodmaul Kill Credit"] = {
166215,
166217,
166258,
167102,
177659,
},
["Happy Early Arena Phase Time"] = {
166216,
},
["Distruzione dei Magliorosso"] = {
166220,
166222,
},
["Armi Potenziate"] = {
166221,
195777,
227616,
},
["Scatto del Cinghiale"] = {
166224,
166225,
166226,
166288,
239772,
239773,
239774,
239776,
465186,
465188,
},
["Canalizzazione dei Botani"] = {
166228,
},
["Sole dei Botani"] = {
166229,
166231,
},
["Summoned Actor Controller"] = {
166235,
166236,
166237,
},
["Zipline Stalker Visuals"] = {
166239,
},
["Shadowlands Area State"] = {
166240,
},
["Fase Personale"] = {
166243,
166254,
166256,
348194,
},
["Trasporto Reliquia"] = {
166244,
},
["Rimozione Fase Personale"] = {
166245,
286419,
286456,
},
["5X Alliance 01 Currency Turn-in"] = {
166246,
},
["100X Alliance Currency Turn-in"] = {
166247,
166485,
167123,
167126,
177613,
},
["Abandon Roona"] = {
166248,
},
["Carry Relic Bunny"] = {
166249,
},
["Portale Mola delle Anime"] = {
166250,
},
["Spiritbinding"] = {
166253,
},
["Wave Event Killed"] = {
166257,
},
["Send Event - Inn Greeting"] = {
166287,
194624,
},
["Pietra Ghiacciata"] = {
166295,
166301,
},
["Evocazione: Proselite Grinfianera"] = {
166297,
},
["Cancel All Targeting Auras"] = {
166299,
},
["Ala Lucente"] = {
166300,
},
["Filo Sfavillante"] = {
166303,
166311,
166312,
166327,
166332,
166344,
166345,
},
["Evocazione: Ectosoffio"] = {
166307,
},
["Sputo di Ectoplasma"] = {
166308,
166309,
},
["Guardingo del Vuoto"] = {
166310,
408063,
},
["Talenti Sbloccati"] = {
166315,
},
["Trasformazione Potenziamento: Forca"] = {
166316,
},
["Powerup Visual - Fork - (garrison), Track Stage, moving"] = {
166318,
},
["Under Portal Credit"] = {
166319,
},
["Missile Mola delle Anime"] = {
166320,
166321,
},
["Apprendi Specializzazione Guarnigione: Frantumatore di Roccia"] = {
166323,
},
["Soulgrinder State"] = {
166325,
},
["[INTERNAL] - Destroy Toxin Barrel"] = {
166326,
},
["Spawn Waves"] = {
166333,
},
["Free Gul'dan Credit"] = {
166334,
},
["Trigger Cho'gall"] = {
166337,
},
["Area Tonante"] = {
166340,
166341,
166346,
},
["Set Off Mana Bombs Credit"] = {
166343,
},
["Morso dell'Emosuzione"] = {
166347,
166348,
330443,
330445,
},
["Garrison - Attack - Make Sergeant Ignore Combat"] = {
166349,
},
["Ricognizione Avanzata"] = {
166350,
},
["Garrison - Attack - Force Cast Make Sergeant Ignore Combat"] = {
166351,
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
["Quest Credit - Start Ritual [INTERNAL ONLY]"] = {
166358,
},
["Bastone da Guerra Inciso"] = {
166359,
},
["Quest Credit - Finish Ritual [INTERNAL ONLY]"] = {
166360,
},
["Goren Burrow Visual"] = {
166362,
},
["Tomo dell'Ombra"] = {
166363,
},
["Summon Khaano At Dead Heart"] = {
166365,
173161,
175849,
},
["Cristallo dell'Arma"] = {
166366,
},
["Cristallo dell'Arma Superiore"] = {
166367,
},
["Rifornimenti del Frecciacupa"] = {
166368,
166370,
},
["Summon Khaano to Finale"] = {
166383,
171553,
},
["Transizione di Fase"] = {
166384,
},
["Loot Bee Hive"] = {
166386,
},
["Replica Impresa"] = {
166391,
},
["Free Cho'gall Credit"] = {
166392,
},
["Free Teron'gor Credit"] = {
166393,
},
["Sepoltura Morti"] = {
166394,
},
["Wave Event: Summon Reshad"] = {
166395,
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
291230,
332892,
352556,
384581,
424951,
424953,
458423,
458433,
458438,
458439,
458444,
472723,
472734,
1219700,
},
["Dark Portal: Power Spires S"] = {
166402,
},
["Radiosità Bruciante"] = {
166403,
166405,
1277557,
},
["Force Item: The Saga of Terokk"] = {
166406,
},
["Dark Portal: Cho'gall's Freedom"] = {
166407,
},
["Dark Portal: Teron'gor's Freedom"] = {
166408,
},
["Cho'gall Intro Conversation"] = {
166415,
},
["Conversazione di Khadgar"] = {
166416,
},
["Conversazione di Grommash"] = {
166417,
},
["Potenziamento Rinforzo"] = {
166418,
},
["Runa"] = {
166419,
174039,
224349,
261392,
292418,
350401,
350402,
350403,
350404,
},
["Assalto Tossico"] = {
166421,
166428,
175465,
282069,
284737,
},
["BIC Dummy Effect 1"] = {
166423,
},
["Sound -  Loose File Test zZ-TEST ONLY-Zz"] = {
166424,
},
["Fortification Rune Active"] = {
166429,
},
["Cristallo Inciso"] = {
166430,
},
["Advert (Horde)"] = {
166431,
},
["Cristallo Instabile"] = {
166432,
390654,
},
["Debug - Garrison - Push Need , Fras' Need"] = {
166433,
},
["Lancia Vorticosa"] = {
166436,
166440,
},
["Cancel No NPC Damage Below 45-90%"] = {
166438,
166439,
},
["Crociato Caduto"] = {
166441,
333117,
},
["Occultamento Reliquia"] = {
166444,
},
["Freccia Paralizzante"] = {
166449,
},
["Summon Taxi Raven Mother - Master"] = {
166450,
},
["Evocazione: Drago Fatato sull'Avamposto"] = {
166454,
},
["Syth's Secret: Summon Reshad"] = {
166455,
},
["Tempesta di Dubbi"] = {
166456,
166458,
},
["Weapontrail - Warrior - Fury"] = {
166457,
},
["Configurazione"] = {
166459,
166470,
},
["Fioritura della Malevolenza"] = {
166461,
166462,
},
["Spruzzo Corrotto"] = {
166463,
},
["Evoluzione Parassita: Fuoco"] = {
166467,
},
["Evoluzione Parassita: Gelo"] = {
166468,
},
["Evoluzione Parassita: Arcano"] = {
166469,
},
["Ritorno all'Accampamento dell'Oratore dei Corvi"] = {
166471,
},
["Evocazione: Animazione Perfida"] = {
166472,
},
["Crisalide del Pensiero"] = {
166474,
},
["Affinità Infuocata"] = {
166475,
},
["Affinità Gelida"] = {
166476,
},
["Affinità Arcana"] = {
166477,
166871,
173213,
173214,
173215,
429540,
},
["Tormento Scatenato"] = {
166478,
183788,
183804,
183806,
185008,
344913,
344914,
356951,
},
["Tomba di Ghiaccio di Ug'lok"] = {
166480,
178346,
},
["Runa della Nullificazione Potenziata"] = {
166482,
},
["5X Alliance 02 Currency Turn-in"] = {
166483,
},
["Echo Hunters: Summon Reshad"] = {
166486,
},
["Presenza Terrificante"] = {
166495,
166496,
307282,
307284,
307588,
307613,
307615,
313273,
391107,
399061,
445268,
445275,
1258804,
1288624,
1288635,
},
["Aura Vile"] = {
166497,
231284,
},
["Flag Tracking Quest - Enavra Varandi"] = {
166501,
},
["Cosmetic Ogre Sword"] = {
166506,
},
["Alla Cava!"] = {
166511,
169259,
},
["Allo Stadio!"] = {
166512,
169258,
},
["Consegna Offerta di Pace"] = {
166515,
},
["A Gathering of Shadows: Summon Reshad"] = {
166521,
},
["A Gathering of Shadows: Summon Percy"] = {
166527,
},
["Scarafaggi Tostati"] = {
166532,
166684,
},
["Spiedini di Ratti"] = {
166536,
},
["Carro (Alleanza)"] = {
166537,
},
["Carro (Orda)"] = {
166538,
},
["Vilprigione"] = {
166539,
180415,
180418,
181288,
182994,
183017,
184955,
185153,
185185,
185223,
204605,
204607,
204608,
204631,
226405,
241398,
},
["Braciole di Cinghiale Carbonizzate"] = {
166540,
166687,
},
["Garrison - Push Advert - Narrative - Guard Gather"] = {
166541,
},
["Cannone Lanciaschegge"] = {
166543,
166545,
166595,
},
["Vistacuta"] = {
166546,
166846,
166847,
166848,
},
["A Gathering of Shadows: Summon Iskar"] = {
166548,
},
["Abandon Battle of the Spires"] = {
166549,
},
["Mostra Carta"] = {
166550,
},
["A Gathering of Shadows: Summon Raastok"] = {
166552,
},
["A Gathering of Shadows: Summon Kura"] = {
166553,
},
["Anello del Cannibalismo"] = {
166556,
},
["Aggancio!"] = {
166559,
166561,
184307,
293480,
293599,
351401,
351402,
352474,
352475,
352496,
352531,
354211,
},
["Esplosione di Scorie"] = {
166565,
166570,
166571,
167370,
203607,
203608,
},
["Evocazione: Enavra Boss"] = {
166575,
},
["Enavra Summon Cosmetics"] = {
166576,
},
["Evocazione: Accolito Oratore dei Corvi"] = {
166577,
168216,
168249,
},
["Trasporto Minerale di Roccianera Potenziato"] = {
166579,
},
["Utilizzo Veicolo dell'Invocatore"] = {
166581,
168344,
},
["Calma Mortale"] = {
166587,
262228,
314522,
},
["Lucidante d'Armatura del Vendicatore"] = {
166592,
},
["Foglie Seghettate"] = {
166594,
},
["Advert (Alliance)"] = {
166596,
},
["Cosmetic - Ogre Earth Channel (Omni w/World effects)"] = {
166597,
},
["Force Player to summon Ka'alu"] = {
166602,
},
["Venti Vigorosi"] = {
166603,
262647,
262652,
427200,
427202,
427203,
},
["Turbinio di Spine"] = {
166605,
},
["Famiglio Attivo"] = {
166615,
},
["Getto Vile"] = {
166620,
},
["Canalizzazione del Magma"] = {
166622,
166816,
},
["Soldato Matricola"] = {
166626,
},
["Bile Velenosa"] = {
166629,
},
["Echo Hunters: Summon Percy"] = {
166630,
},
["Scudo Anti-Impatto Ablativo"] = {
166634,
},
["Item - Druid T17 Feral 4P Bonus Proc Driver"] = {
166639,
},
["Destino di Torvaluna"] = {
166644,
},
["Garrison - Attack - Terrified Townie1 - Current Target"] = {
166645,
},
["Wave Event: Summon Percy"] = {
166647,
},
["Cassa dei Magliorosso"] = {
166648,
},
["Scudo Barricata Demoniaco"] = {
166650,
},
["Garrison - Terrified NPC"] = {
166651,
},
["Distruzione Cristallo"] = {
166653,
167628,
182678,
259135,
315146,
352836,
},
["Garrison - Terrified NPC, Post"] = {
166654,
},
["Rocce Volanti"] = {
166656,
166667,
},
["Syth's Secret: Summon Percy"] = {
166657,
},
["Viticci Filamentosi"] = {
166658,
166659,
166662,
},
["Debug - Garrison - Push Need - Terrified Farmer, Following"] = {
166663,
},
["Cosmetic - Daze (Permanent - Head Swirl Only)"] = {
166665,
},
["Give Item -Strumner's Sword"] = {
166666,
},
["Carta dei Presagi"] = {
166669,
},
["The Others: Arbiter Khan Gossip Kill Credit"] = {
166671,
},
["Trasformazione Socrethar"] = {
166672,
},
["1H Melee Swing"] = {
166674,
},
["Item - Druid T17 Balance 4P Bonus"] = {
166677,
},
["Error If Not Leader"] = {
166678,
},
["Garrison - Push Advert - Terrified Townie, Follow"] = {
166681,
},
["Ponte in Fiamme"] = {
166683,
166685,
166721,
166730,
},
["Spiedini di Ratto in Salamoia"] = {
166686,
},
["Razzi Disponibili"] = {
166688,
},
["Proiettili Disponibili"] = {
166689,
},
["Granate Disponibili"] = {
166690,
},
["Fenditura Demoniaca"] = {
166692,
214254,
214255,
214257,
214631,
242647,
242648,
242649,
},
["Assalto Decisivo"] = {
166693,
166695,
166845,
166993,
166994,
},
["Elevator Sound Trigger"] = {
166694,
},
["Pagina di Diario Strappata"] = {
166697,
},
["Debug - Garrison - Terrified Townie2"] = {
166699,
},
["\"Build your Barracks\" - Backup"] = {
166700,
},
["Fase di Othaar"] = {
166705,
},
["Finale Kill Credit 1 [INTERNAL ONLY]"] = {
166709,
},
["Finale Kill Credit 2 [INTERNAL ONLY]"] = {
166710,
},
["Lancio Minerale"] = {
166711,
174877,
433285,
453857,
},
["Debug - Garrison - Terrified Townie1 Random Townie"] = {
166713,
},
["Evocazione: Rana Panzuta"] = {
166717,
166718,
},
["Organismo Vivente"] = {
166719,
},
["Magma Bruciante"] = {
166720,
398804,
},
["Pioggia Gelata"] = {
166723,
166726,
166913,
},
["Garrison - Add Vignette Icon - Terrified Townie"] = {
166724,
},
["Ping Burrian Coalpart"] = {
166741,
166747,
166763,
},
["Cosmetic Ogre Hammer"] = {
166742,
},
["Occultamento Galline"] = {
166745,
},
["Evocazione: Marine dell'Orda 001"] = {
166746,
},
["Morph Powerup: Shield (garrison)"] = {
166750,
},
["Bocciolo Arcano"] = {
166751,
166752,
166753,
166754,
166755,
166756,
166757,
166758,
166759,
166760,
166761,
166802,
},
["Fendente Sanguinario"] = {
166767,
273316,
348385,
},
["Debug - Garrison - Terrified Townie3 (Following Player)"] = {
166775,
},
["Parole Legittime"] = {
166780,
},
["Assalto Selvaggio"] = {
166783,
200992,
200994,
256607,
276707,
277593,
344980,
375929,
444687,
444694,
444696,
},
["Corridore dell'Alleanza"] = {
166784,
236928,
},
["Graffiartigli"] = {
166786,
},
["Vento di Zefiro"] = {
166789,
166811,
176265,
176266,
177139,
177142,
},
["Evocazione: Graffiartigli"] = {
166790,
},
["Fase Sorella dei Segreti"] = {
166791,
},
["Raketalon Call Babies"] = {
166792,
166793,
166807,
},
["Torrente Fatuo"] = {
166797,
166799,
},
["Raccolta Vento Vivente"] = {
166798,
},
["Spettrogrificatore 12000"] = {
166806,
},
["Baby Love"] = {
166808,
},
["Evocazione: Antico Maestro di Spade"] = {
166809,
},
["Bombardamento Sosia"] = {
166810,
},
["Fiamme d'Ombra"] = {
166813,
195401,
376473,
},
["Vestigia Vili"] = {
166814,
},
["Corridore dell'Orda"] = {
166819,
236920,
},
["Incatenato"] = {
166822,
191057,
229157,
229367,
230347,
235205,
235207,
235208,
235210,
247913,
264049,
267943,
270388,
271027,
288063,
288064,
291602,
291855,
296631,
296633,
296947,
299155,
299328,
300162,
300163,
300165,
301788,
319753,
321309,
324708,
324709,
327674,
329895,
333788,
333904,
335360,
335612,
335633,
336590,
340337,
343528,
343546,
343654,
344210,
344216,
344945,
346165,
349956,
350701,
351319,
351954,
352180,
354005,
354008,
354009,
354010,
354012,
357940,
359100,
359894,
430643,
432223,
432231,
432232,
470152,
470153,
1224585,
},
["Arena Teleport: Back"] = {
166823,
},
["Arena Teleport: Forward"] = {
166824,
},
["Finish Line (Alliance)"] = {
166825,
},
["Risolutezza Fiammeggiante"] = {
166831,
},
["Tracciamento Vile"] = {
166832,
},
["Cancel Fel Tracking"] = {
166834,
},
["Finish Line (Horde)"] = {
166851,
},
["Carrying Crate (Dwarf Male)"] = {
166852,
},
["Desquamazione"] = {
166853,
166857,
166858,
},
["Arena Teleport: In"] = {
166854,
},
["Grabbing the Fishing Rod"] = {
166856,
167103,
},
["Vul'gor Dies Crowd Sound"] = {
166860,
},
["Kargath Dies Crowd Sound"] = {
166861,
},
["Demone Interiore"] = {
166862,
181606,
181608,
225198,
242951,
253765,
272176,
272178,
272182,
337313,
389693,
390137,
390139,
390145,
},
["Evocazione: Nobundo sul Trono"] = {
166863,
},
["Problemi d'Abbandono"] = {
166867,
},
["Piromania"] = {
166868,
205020,
451466,
},
["Seguito dal Vendicatore Nobundo"] = {
166870,
},
["Instabilità Arcana"] = {
166872,
390661,
},
["Psicoraggio"] = {
166873,
166874,
166887,
166889,
167284,
167285,
167286,
},
["Cancel Follower Auras"] = {
166876,
},
["Rinnovamento del Pozzo di Luce"] = {
166879,
302500,
},
["Permanent Feign Death (Lasered)"] = {
166880,
166883,
166884,
},
["Item - Rogue T17 Assassination 4P Bonus"] = {
166886,
},
["Terokk Ch. I Phase"] = {
166888,
},
["Evocazione: Drek'thar sul Trono"] = {
166890,
},
["Rabbia Fenditeschi"] = {
166898,
},
["Assalto Fiammeggiante"] = {
166902,
166926,
166927,
403443,
403450,
435148,
435165,
456275,
},
["Chakram Tagliente"] = {
166904,
166907,
166908,
176625,
176626,
176627,
176630,
},
["Tiro inchiodante"] = {
166906,
260749,
},
["Trigger Multi Spells- Summoned Rylak - Quest Accept - Q34354"] = {
166912,
},
["Selvaggio"] = {
166917,
166918,
207872,
},
["Immersione Vulcano"] = {
166919,
},
["Evocazione: Ka'alu la Madre dei Corvi - Oratore dei Corvi 1"] = {
166921,
168571,
},
["Evocazione: Ka'alu la Madre dei Corvi - Oratore dei Corvi 2"] = {
166922,
168573,
},
["Evocazione: Ka'alu la Madre dei Corvi"] = {
166924,
168014,
168470,
168530,
168567,
177344,
},
["Cosmetic Feign Death"] = {
166925,
246019,
325988,
468172,
},
["Monete di Ferro"] = {
166929,
166935,
166937,
166946,
166948,
166949,
166951,
166952,
166955,
166956,
166957,
166959,
166961,
166962,
166963,
178704,
},
["Evocazione: Ka'alu la Madre dei Corvi - Oratore dei Corvi 3"] = {
166931,
168575,
},
["Canto di Battaglia"] = {
166932,
},
["Riunione della Luce"] = {
166933,
166939,
168035,
},
["Venti Rinvigorenti"] = {
166938,
},
["Dummy Aura - See Rexxar Quest Giver 002(Darktide Roost)"] = {
166964,
},
["Rovistamento"] = {
166966,
270119,
302471,
304621,
307070,
312425,
327844,
331337,
384145,
391032,
391034,
396582,
397613,
428111,
430471,
432272,
440549,
444380,
460176,
464741,
468263,
469257,
473996,
473997,
1220866,
1234109,
1235128,
1239352,
1239394,
1243143,
1243147,
1243150,
1243817,
1286603,
},
["Near Terrace of Dawn"] = {
166967,
},
["Cancel Dummy Aura - Dummy Aura - See Rexxar Quest Giver 002"] = {
166970,
},
["Trigger Multi Spells - Darktide Roost - Accept Quest - Q34450 (Rylak Rescue)"] = {
166974,
},
["Burrasca Furiosa"] = {
166976,
1299561,
1299626,
1299628,
1299646,
1303627,
},
["Lama dell'Esarca"] = {
166978,
},
["Zefiro Tagliente"] = {
166981,
266029,
},
["Summon Anima (Ride to the top of Darktide Roost)"] = {
166983,
},
["Tornado Ululante"] = {
166984,
166986,
},
["Evocazione: Il Colossale"] = {
166987,
},
["Nuke Picker"] = {
166989,
},
["Separazione"] = {
166997,
167006,
167007,
167544,
198496,
268091,
350732,
392369,
392372,
400417,
417447,
1234201,
1235552,
1235554,
1235555,
},
["Presenza Infestante"] = {
167009,
167010,
},
["Controllo del Fulmine"] = {
167014,
},
["Chiave delle Catene"] = {
167020,
},
["Stendardo Raccapricciante"] = {
167024,
167025,
167026,
},
["Tempesta Esplosiva"] = {
167028,
167029,
167031,
167032,
},
["Cosmetic Void Storm Missile"] = {
167033,
},
["Fuoriuscita di Scorie"] = {
167034,
167035,
167036,
167038,
167041,
},
["Sorcerer King Spawn"] = {
167047,
},
["King's Teleport to Arena"] = {
167048,
},
["Arena Intro Conversation"] = {
167052,
},
["Vul'gor Defeated Conversation"] = {
167059,
},
["Salto Basso"] = {
167063,
167064,
167066,
167067,
},
["Carica Doppia"] = {
167065,
},
["Frantumazione Antica"] = {
167068,
},
["Soffio Distorto"] = {
167071,
167072,
},
["Cho'gall Escapes Explosion"] = {
167073,
},
["Cho'gall Escaped Conversation"] = {
167074,
},
["Void Cosmetics"] = {
167081,
},
["Cancel Void Stone Aura"] = {
167083,
},
["Venti Corrotti"] = {
167085,
167086,
167087,
},
["Shadow Hunter Kajassa: 1H Melee Instakill"] = {
167099,
},
["Shadow Hunter Kajassa: 2H Melee Instakill"] = {
167101,
},
["Cremazione Cadavere Antico"] = {
167108,
169216,
170769,
},
["Puntura Terminale"] = {
167109,
175675,
},
["Schianto Colossale"] = {
167110,
167111,
435328,
435341,
435342,
437824,
437841,
445123,
445290,
445291,
445292,
},
["Taxi: Shadowmoon Garrison to Darktide Roost, Shadowmoon Valley"] = {
167114,
},
["Evocazione: Trixxy Scoppiosaldo"] = {
167116,
167154,
167160,
},
["Evocazione: Dilbert Scagliaviti"] = {
167117,
167173,
167174,
167175,
},
["5X Alliance 03 Currency Turn-in"] = {
167121,
},
["5X Alliance 04 Currency Turn-in"] = {
167124,
},
["Bagliore del Vuoto Piccolo"] = {
167127,
},
["The Talon King: Begin"] = {
167128,
},
["Frenesia Fastidiosa"] = {
167130,
},
["Carne Incisa"] = {
167133,
},
["Proteggere la Regina!"] = {
167136,
167137,
},
["Re Artiglio"] = {
167138,
},
["The Talon King: Summon Vehicle"] = {
167140,
},
["Pugnalato alla Schiena!"] = {
167142,
},
["Apparato Laser"] = {
167144,
},
["Taxi: Frostfire Garrison to Darktide Roost, Shadowmoon Valley"] = {
167149,
},
["Evocazione: Azuka"] = {
167157,
},
["The Talon King: Exit Teleport"] = {
167162,
},
["Summon Client-Side Scene: Crows"] = {
167163,
},
["Contrasto Sismico"] = {
167164,
},
["Scaltrezza del Rylak"] = {
167165,
},
["Summon Conversation Bunny"] = {
167166,
},
["Control Point Credit"] = {
167168,
168792,
},
["Teletrasporto: Solenuovo"] = {
167169,
},
["Evocazione: Brutalizzatore di Solenuovo"] = {
167176,
167177,
},
["Arcane Cosmetic Spawn Spell Blue"] = {
167181,
},
["Ping Bunny - Despawn Early"] = {
167182,
},
["Trigger Khadgar 01"] = {
167183,
},
["Trigger Khadgar 02"] = {
167184,
},
["Esplosione Bomba a Grappolo"] = {
167185,
},
["Schianto Arcano"] = {
167186,
387067,
422813,
},
["Wor'var: Motivate Peon"] = {
167189,
},
["Item - Death Knight T17 Blood 2P Bonus"] = {
167192,
},
["Canalizzazione Tempesta"] = {
167196,
289437,
301493,
470205,
},
["Crescita Viticci"] = {
167197,
},
["Idroesplosione"] = {
167199,
170874,
275937,
289472,
289478,
289479,
289482,
},
["Ferita Arcana"] = {
167200,
225857,
},
["Focus degli Elementi"] = {
167205,
},
["Med Yellow Arrow"] = {
167209,
},
["Finale: Nave dell'Orda"] = {
167212,
},
["Finale: Nave dell'Alleanza"] = {
167213,
},
["Seguace: Bruto"] = {
167218,
},
["Kill Credit - Ogre Jar"] = {
167219,
},
["Teletrasporto Fuori: Orda"] = {
167220,
},
["Teletrasporto Fuori: Alleanza"] = {
167221,
},
["Seguace: Combattente delle Fosse Vaandaam"] = {
167225,
},
["Evocazione: Bruto"] = {
167226,
330918,
},
["Zaela - General Trigger 4 to Passengers"] = {
167228,
},
["Gran Furia"] = {
167231,
},
["Chain - Base to Neck"] = {
167235,
},
["Tunnel Trigger"] = {
167236,
},
["Dummy Aura - See Shelly Hamby (Complete Quest - Game of Thorns)"] = {
167238,
},
["Tiro al Ginocchio"] = {
167240,
176284,
},
["Cancel Dummy Aura - See Shelly Hamby"] = {
167243,
},
["Evocazione: Combattente delle Fosse Vaandaam"] = {
167245,
},
["Anime Maledette"] = {
167247,
351752,
},
["Trafitto da una Lancia"] = {
167248,
},
["Uncini d'Acciaio"] = {
167252,
167255,
},
["Ceneri di A'kumbo"] = {
167253,
},
["Test Axis State"] = {
167256,
},
["Garrison - Attack - Terrified Townie in Tow"] = {
167258,
},
["Petroglifo d'Ossidiana dei Lupi Bianchi"] = {
167262,
},
["Evocazione: Flint Ombraviva"] = {
167263,
},
["Kill Credit: Saw Warlord's Meeting"] = {
167265,
},
["Bocciolo dell'Abbondanza di Ba'ruun"] = {
167268,
},
["Assalitore"] = {
167269,
168988,
},
["Assalti Pesanti"] = {
167272,
168989,
366823,
},
["Sussurri di Rai'vosh"] = {
167273,
},
["Evocazione: Fiorletale"] = {
167274,
},
["Spirito di Shinri"] = {
167275,
174004,
},
["Talbuk Guardiano"] = {
167276,
},
["Debug Facing"] = {
167278,
},
["Assalto Sprezzante"] = {
167287,
195031,
195033,
195035,
195036,
195038,
224473,
260040,
},
["Teletrasporto Indietro"] = {
167288,
},
["Evocazione: Gabbia di Y'kish"] = {
167289,
},
["Abandon Teleport"] = {
167292,
208630,
290257,
},
["Debug - Garrison - Bunny - Safe Location"] = {
167297,
},
["Lancio in Avanti"] = {
167299,
},
["Rimozione Cristalli"] = {
167301,
},
["General Trigger 70 to Self and Summons"] = {
167303,
},
["Ride Ravager Broodmother"] = {
167307,
},
["Kill Credit: Colossal Magnaron"] = {
167310,
},
["Soul Well Cosmetics"] = {
167312,
},
["Kill Credit: Blackrock Foundry"] = {
167313,
},
["Kill Your Hundred: Summon Combatant"] = {
167314,
},
["Base dell'Orda Difesa"] = {
167315,
167425,
},
["Terokk's Fall: Begin"] = {
167316,
},
["The Avatar of Terokk: Begin"] = {
167317,
},
["Frantumato"] = {
167318,
254875,
285671,
289858,
294645,
294928,
300895,
342396,
361941,
364000,
364015,
428887,
442242,
442296,
1241844,
},
["Bombing Run - Capture Point Target 1"] = {
167320,
},
["Bombing Run - Capture Point Target 2"] = {
167321,
},
["Bombing Run - Capture Point Target 3"] = {
167322,
},
["Bombing Run - Capture Point Target 4"] = {
167323,
},
["Bombing Run - Capture Point Target 5"] = {
167324,
},
["Bombing Run - Capture Point Target 6"] = {
167325,
},
["Aragomanzia"] = {
167326,
},
["Flight from Outpost to Shadow's Defiance"] = {
167328,
167360,
},
["Morso di Zannariosa"] = {
167329,
167334,
},
["Carica dell'Attaccabrighe"] = {
167331,
},
["Chain Lightning test"] = {
167332,
},
["Caduta di Terokk"] = {
167333,
},
["Terokk's Fall: Summon Vehicle"] = {
167335,
},
["Zomstrok"] = {
167336,
},
["Kill Credit: Tanaan Gates"] = {
167337,
},
["Evocazione: Mar Bianco"] = {
167338,
},
["Evocazione: Sciacallo"] = {
167339,
167340,
},
["Gas Debilitante"] = {
167344,
},
["Passive Uber DoT"] = {
167347,
},
["Aura di Bontà di Juan"] = {
167349,
},
["Gorgrond - Mill Treasure Barrier - B1 - Force Cast on Vehicle"] = {
167359,
},
["Pirostella in Miniatura"] = {
167362,
},
["Evocazione: Melma Fusa"] = {
167372,
167376,
167377,
167378,
},
["Incenso Disorientante"] = {
167379,
},
["Dummy Strike"] = {
167381,
},
["Evocazione: Guardaboschi Oscura Velonara"] = {
167382,
176056,
176074,
},
["Evocazione: Hulda Lamaombra"] = {
167383,
176095,
176100,
},
["HOTDP - Iron Horde Banner"] = {
167384,
167640,
167711,
167712,
},
["Superassalto"] = {
167385,
335642,
1255962,
},
["Evocazione: Prole di Magmelm"] = {
167386,
167387,
167388,
167391,
167393,
167396,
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
["Calcio Frontale"] = {
167404,
},
["Terokk's Fall: Transform to Cursed"] = {
167408,
},
["Beneficio della Versatilità"] = {
167409,
},
["Protezione di Khadgar"] = {
167410,
167421,
167459,
167461,
},
["Sigillo del Tempo"] = {
167413,
419132,
},
["Calderone del Potere"] = {
167414,
},
["Gorgrond - Mill Treasure Barrier - Open Method and Validate"] = {
167416,
},
["Urto Tettonico"] = {
167417,
372735,
385916,
388211,
397219,
418121,
455251,
1228308,
1264503,
},
["Evocazione: Kajassa"] = {
167418,
},
["Aggiunta Incenso"] = {
167443,
},
["Incenso Aggiunto"] = {
167444,
},
["Incenso"] = {
167448,
198730,
290725,
397747,
},
["Fail - Krika Says Random Failure Text"] = {
167450,
},
["Incense Credit"] = {
167452,
},
["Terokk's Fall: Blackout"] = {
167454,
},
["Cosmetic - Void Explosion Self"] = {
167460,
183185,
},
["Interazione Cristallo del Vuoto"] = {
167462,
},
["Trigger Rokhan"] = {
167464,
},
["Cannone Distruttore"] = {
167466,
167467,
167468,
167471,
},
["Controllo della Terra"] = {
167470,
199207,
},
["Stuck with Spear"] = {
167473,
},
["Lettura Pergamena Sacra"] = {
167475,
167476,
167745,
},
["Pergamena Sacra Scelta"] = {
167481,
},
["Scroll Credit"] = {
167482,
},
["Lancio Piume Sacre"] = {
167488,
167489,
},
["Piume Sacre"] = {
167490,
},
["Feathers Credit"] = {
167491,
},
["Aggiunta Acqua Benedetta"] = {
167493,
},
["Blessed Waters Added"] = {
167494,
},
["Blessed Waters Credit"] = {
167495,
},
["Acqua Benedetta"] = {
167496,
},
["Speak with Grimjaw Credit"] = {
167500,
176304,
},
["Play Client-Side Scene: Mangled Gronn"] = {
167506,
},
["Evocazione: Krikka"] = {
167507,
},
["Play Client-Side Scene: Mangled Gronn Quest Credit"] = {
167509,
},
["Force Cast Summon Krikka"] = {
167511,
},
["Play Client-Side Scene: Mangled Gronn Cancel"] = {
167512,
},
["Ferrato"] = {
167513,
167515,
167524,
},
["Abilità Completamente Sbloccate"] = {
167517,
167518,
168021,
},
["Trappola di Rylak"] = {
167520,
},
["Evocazione: Manomozza"] = {
167521,
},
["Richiesta del Re Artiglio"] = {
167522,
},
["Impatto Globo di Sangue"] = {
167540,
},
["Sganciamento"] = {
167545,
},
["Force Cast - Summon Greblin Fastfizzle (Quest Giver)"] = {
167546,
},
["Terokk's Fall: Summon Lithic Actor"] = {
167548,
},
["Teletrasporto: Altare"] = {
167550,
},
["Canalizzazione Globo dei Guerci Insanguinati"] = {
167551,
},
["Bleeding Hollow Altar FX (Vert)"] = {
167552,
},
["Ritrovamento Osso"] = {
167557,
223305,
},
["Lacerazione d'Ombra"] = {
167558,
167559,
170466,
174433,
211473,
212028,
212030,
212071,
220304,
224607,
224611,
224612,
270601,
272012,
387607,
457502,
1256547,
1311941,
1311942,
},
["Veleno Devastante"] = {
167565,
167566,
167569,
167728,
168589,
168606,
},
["Rex il Magnifico"] = {
167568,
},
["Elekk Ferito"] = {
167570,
},
["Focus del Vortice Gelato"] = {
167572,
},
["Apertura Cauta"] = {
167573,
},
["Terokk's Fall: Summon Talon Guard"] = {
167574,
},
["General Trigger 1 to Rexxar"] = {
167575,
},
["Evocazione: Drek'thar nella Selva Spiritica"] = {
167578,
},
["Evocazione: Nobundo nella Selva Spiritica"] = {
167579,
},
["Evocazione: Ka'alu"] = {
167580,
168579,
174120,
},
["Force Cast Summon Ka'alu"] = {
167581,
},
["Ululato Primordiale"] = {
167583,
},
["Esplosione Surriscaldata"] = {
167589,
},
["Amputazione di Manotagliente"] = {
167593,
167613,
177400,
},
["Unghie Squarcianti"] = {
167597,
},
["Garrison - Attack - Stage 3 - End Scenario Stage"] = {
167601,
},
["Corsa Libera sul Segatronchi"] = {
167608,
},
["Scena Lucciola"] = {
167611,
},
["Garrison - Push Need - Lumberjack Exit"] = {
167612,
},
["Assalto Risonante"] = {
167616,
204159,
204170,
359749,
359750,
360064,
1271553,
},
["Lotta Fino alla Morte"] = {
167624,
167751,
167776,
},
["Piume Rosse"] = {
167625,
167626,
167627,
},
["Dummy Aura - See Greblin Fastfizzle (Broken Precipice)"] = {
167635,
},
["Cancel Dummy Aura - See Greblin Fastfizzle (Broken Precipice)"] = {
167636,
},
["Uscita dal Frecciacupa"] = {
167638,
167639,
167644,
167645,
},
["Esplosione di Aculei"] = {
167642,
},
["Seguace: Blook"] = {
167643,
},
["Piume Libere"] = {
167647,
167648,
167649,
167650,
},
["Attivazione Pile di Cenere"] = {
167651,
},
["Rovina Elementale"] = {
167652,
167653,
167654,
},
["Item - Death Knight T17 Frost 4P Driver"] = {
167655,
170205,
},
["Sonno da Seduto"] = {
167659,
279653,
1231996,
1303845,
},
["Missile Arcano"] = {
167669,
},
["Sconfitta dei Foscamarea"] = {
167673,
},
["Soffio Solare"] = {
167679,
167687,
1242138,
},
["Esplosione Macigno"] = {
167681,
472370,
},
["Item - Priest T17 Holy 4P Bonus"] = {
167684,
},
["Garrison - Construct - Not Moving"] = {
167685,
},
["Hansel Event"] = {
167689,
},
["Darktide Kill Credit"] = {
167692,
167750,
167964,
170521,
170614,
170870,
171115,
},
["Item - Priest T17 Discipline 4P Bonus"] = {
167694,
},
["Pensieri Limpidi"] = {
167695,
},
["Item - Paladin T17 Holy 4P Bonus"] = {
167697,
},
["Hansel Event Flag"] = {
167698,
},
["Item - Shaman T17 Restoration 4P Bonus"] = {
167702,
},
["Armonia degli Elementi"] = {
167703,
},
["Trigger Hansel"] = {
167704,
},
["Garrison - Walla Generator - Tavern"] = {
167705,
178678,
},
["Garrison - Walla Generator - Get NPC Density"] = {
167713,
},
["Item - Druid T17 Restoration 4P Bonus"] = {
167714,
},
["Saggezza della Natura"] = {
167715,
177794,
},
["Guida di Chi-Ji"] = {
167717,
},
["Item - Monk T17 Mistweaver 4P Bonus"] = {
167718,
},
["Macigni"] = {
167720,
226230,
},
["Trappola di Ferro"] = {
167724,
180609,
},
["Capra dell'Oltretomba"] = {
167731,
},
["Trappola Armata"] = {
167733,
},
["Ferito!"] = {
167734,
172200,
1297031,
},
["5X Horde 04 Currency Turn-in"] = {
167735,
},
["25X Horde 04 Currency Turn-in"] = {
167736,
},
["100X Horde 04 Currency Turn-in"] = {
167737,
},
["Aura Bruciante"] = {
167738,
167739,
431256,
},
["Item - Paladin T17 Protection 4P Bonus"] = {
167740,
},
["Difensore della Luce"] = {
167742,
},
["Blessed Waters Vapor"] = {
167744,
},
["A Potential Ally: Scene Flusher"] = {
167747,
},
["Vittoria dell'Alleanza"] = {
167748,
177783,
},
["Vittoria dell'Orda"] = {
167749,
177782,
},
["Colpo Decapitante"] = {
167753,
},
["Trascinamento Grande Roccia"] = {
167754,
},
["Cercasangue"] = {
167755,
167759,
167762,
167765,
167767,
},
["Garrison - Standard Bearer - Horde"] = {
167758,
},
["Ping Boss For Throw"] = {
167760,
},
["Cosmetic Gore Howl"] = {
167761,
},
["Risucchio del Vento"] = {
167763,
},
["Ping Gore Seeker Stalker"] = {
167766,
},
["Play Khadgar's Intro"] = {
167768,
173155,
},
["Teletrasporto: Tanaan"] = {
167771,
190343,
},
["Garrison - Standard Bearer - Set New Spot"] = {
167773,
},
["Esplosione Accecante"] = {
167774,
396520,
},
["Garrison - Standard Bearer - Set New Spot (interact spell)"] = {
167778,
},
["Garrison - Standard Bearer - Horde (self)"] = {
167779,
},
["Occhiali da Sole degli Ogre"] = {
167780,
},
["Sferzata di Burrasca"] = {
167781,
268403,
268419,
},
["Painting Visual"] = {
167790,
},
["Lama dell'Uragano"] = {
167791,
},
["5X Horde 03 Currency Turn-in"] = {
167793,
},
["25X Horde 03 Currency Turn-in"] = {
167794,
},
["100X Horde 03 Currency Turn-in"] = {
167795,
},
["5X Horde 02 Currency Turn-in"] = {
167796,
},
["25X Horde 02 Currency Turn-in"] = {
167797,
},
["100X Horde 02 Currency Turn-in"] = {
167798,
},
["5X Horde 01 Currency Turn-in"] = {
167799,
},
["25X Horde 01 Currency Turn-in"] = {
167800,
},
["100X Horde 01 Currency Turn-in"] = {
167801,
},
["Evocazione: Maiale Mantospino"] = {
167802,
},
["Jennica Visual"] = {
167804,
},
["Evocazione: Velonara"] = {
167805,
},
["Uccisione Pietosa"] = {
167806,
171961,
},
["Ping Boss for Jump Charge"] = {
167813,
},
["Urla"] = {
167814,
167823,
167824,
167826,
167827,
427586,
427587,
427599,
1322315,
},
["Azuka Lamafuriosa"] = {
167816,
},
["Evocazione: Hulda"] = {
167818,
},
["Guaina di Armi degli Ogre"] = {
167820,
},
["Teletrasporto: Ashran"] = {
167821,
167840,
173268,
176807,
176809,
},
["Consumo Carne"] = {
167829,
167836,
189868,
215088,
294998,
},
["Distruzione Cristallo d'Anima"] = {
167832,
},
["Visori Ipnotici"] = {
167833,
},
["Teletrasporto: Gorgrond"] = {
167835,
},
["Allow Tormmok Follower Quest"] = {
167837,
},
["Ipnotizzazione Animale"] = {
167839,
},
["Seguace: Alto Centurione Tormmok"] = {
167843,
},
["Taxi: Shadowmoon Garrison to Broken Precipice, Nagrand"] = {
167848,
},
["Riquadro Unità"] = {
167854,
177684,
244310,
252157,
262260,
},
["Garrison - Standard Bearer Loc Aura"] = {
167858,
},
["Teletrasporto: Talador"] = {
167859,
},
["Teletrasporto: Nagrand"] = {
167861,
},
["Tog il Fenditerra"] = {
167863,
},
["Garrison - Set Ignmore Combat"] = {
167864,
},
["Pianto di Murmur"] = {
167865,
},
["Razzia e Saccheggio"] = {
167874,
167875,
167876,
},
["Trascinamento alla Catena"] = {
167879,
167880,
167881,
167882,
172860,
176287,
},
["Assalto di Artigliocupo"] = {
167883,
176227,
177134,
},
["Garrison - Attack - Stage 3 - Begin Scenario Timer"] = {
167886,
},
["Blackrock: Arming Prisoners (A)"] = {
167887,
},
["Khadgar Animation Small"] = {
167890,
},
["Khadgar Animation Big"] = {
167891,
},
["Ritrovamento Legna della Guarnigione"] = {
167898,
167924,
},
["Despawn Adds"] = {
167900,
},
["Terokk's Fall: Longer Blackout"] = {
167901,
},
["Ritardante Vilfiamma"] = {
167909,
},
["Barcaccia dei Kvaldir"] = {
167910,
230464,
230491,
},
["Falegname Apprendista"] = {
167911,
},
["Codice Demoniaco"] = {
167916,
176538,
176543,
176545,
176546,
},
["Evocazione: Grunt Combattente"] = {
167918,
167939,
},
["Ping Combatant Summoner"] = {
167919,
},
["Kill Summoned Combatant"] = {
167921,
254705,
254709,
273037,
},
["Potenza"] = {
167922,
204277,
268415,
268417,
268515,
268523,
282002,
282003,
283845,
283846,
284079,
289668,
289669,
289670,
289671,
289676,
289677,
289678,
289679,
289680,
289681,
289682,
289683,
289684,
289685,
289686,
289687,
289749,
289750,
289751,
289752,
289753,
289754,
289755,
289756,
289757,
289758,
289759,
289760,
289761,
289762,
289763,
289764,
289920,
309006,
309010,
341429,
341430,
342788,
343483,
343518,
345366,
348400,
348401,
358653,
358654,
358655,
358656,
358657,
358732,
369889,
369890,
403743,
473214,
1249354,
1249355,
1249356,
1249357,
1249358,
1249572,
},
["Chiusura a Scatto"] = {
167929,
167933,
169163,
169164,
169441,
169443,
169444,
},
["Evocazione: Combattente a Cavallo"] = {
167930,
167938,
},
["A Worthy Vessel: Phase Aura"] = {
167934,
},
["Evocazione: Homer"] = {
167936,
169166,
169168,
},
["Evocazione: Tommy Joe"] = {
167937,
169167,
169169,
},
["Invio Spedizione"] = {
167940,
},
["A Worthy Vessel: Teleport"] = {
167941,
},
["Cosmetic - Ogre LavaPillar Impact Base (scale x3.00)"] = {
167943,
},
["Falegname Praticante"] = {
167946,
},
["Falegname Esperto"] = {
167947,
},
["Ricerca: Inchiostro del Vincolaguerra"] = {
167948,
167950,
},
["Equitazione"] = {
167949,
168144,
168147,
261141,
},
["Morte Anima Tormentata"] = {
167951,
199383,
},
["Peon Axe Visual"] = {
167957,
},
["Kill Your Hundred: Teleport to Center"] = {
167960,
},
["Evocazione: Boscaiolo Peone dell'Orda"] = {
167961,
168043,
168200,
170206,
170501,
},
["Evocazione: Boscaiolo Raccoglitore di Fazione"] = {
167962,
167970,
168202,
170162,
170499,
},
["Early Cave-In Phase Time"] = {
167963,
},
["Groviglio di Rovi"] = {
167966,
167967,
167977,
177497,
},
["Stella Dorata"] = {
167971,
289409,
},
["Calata del Boscaiolo"] = {
167972,
167974,
},
["Area d'Imboscata"] = {
167973,
},
["Tippy Top of Tank"] = {
167976,
},
["Bordo Scheggiato"] = {
167978,
},
["Birra Deliziosa"] = {
167982,
},
["Ostacolare gli Arakkoa"] = {
167990,
},
["Post Wave Event Conversation"] = {
167991,
},
["Richiamo Vendicatore Mo'mor"] = {
167995,
},
["The Avatar of Terokk: Summon Vehicle"] = {
167996,
},
["Richiamo Cacciatrice dell'Ombra Kajassa"] = {
167997,
},
["Lanciafiamme degli Stabilimenti"] = {
168000,
},
["Atterrato"] = {
168007,
168106,
},
["Vigore dei Cantaguerra"] = {
168008,
168620,
},
["Pozza di Freccia"] = {
168012,
},
["Evocazione: Madre dei Corvi Impetuosa"] = {
168022,
},
["Pinchwhistle Gearworks Flamethrower - Master (ELP)"] = {
168024,
},
["Zaino del Supertaglialegna"] = {
168026,
170069,
},
["Sega del Supertaglialegna"] = {
168028,
},
["Sfida Ardente"] = {
168029,
168030,
},
["Blazing Arrow Cosmetic"] = {
168031,
168033,
168034,
169188,
169189,
169190,
169191,
169196,
169197,
},
["Corteccia di Rovi"] = {
168041,
168491,
},
["Battle of the Spires - Spawn Boss"] = {
168047,
306859,
},
["Cosmetic - HoldRifle and Shoot B"] = {
168049,
},
["Garrison - Event - Attack -  Building Burning - Cosmetic Low"] = {
168052,
},
["Garrison - Event - Attack -  Building Burning - Cosmetic Med"] = {
168054,
},
["Garrison - Event - Attack -  Building Burning - Cosmetic High (Burning)"] = {
168056,
},
["Benedizione Oscura di Shango"] = {
168063,
},
["Cosmetic - Shoot B"] = {
168064,
},
["Richiamo Eroi"] = {
168065,
},
["Cosmetic - HoldRifle and Shoot A"] = {
168068,
},
["Cosmetic - Shoot A"] = {
168069,
},
["Richiamo Elementi"] = {
168070,
},
["Heal Cosmetic"] = {
168074,
168075,
168076,
},
["Battle of the Spires - Summon Champion"] = {
168077,
},
["Barricata dell'Annientamento"] = {
168086,
168203,
169202,
},
["Torre dell'Annientamento B"] = {
168087,
168090,
168091,
},
["Appesantito"] = {
168088,
239661,
353464,
1243947,
},
["Muro Arcano"] = {
168089,
168098,
168099,
192933,
373290,
},
["Torre dell'Annientamento A"] = {
168093,
168094,
168096,
},
["Bomba del Segatronchi"] = {
168097,
},
["Spore Burner Area Trigger"] = {
168100,
},
["Ululato Snervante"] = {
168104,
178522,
196543,
255899,
357943,
},
["Maree Rapide"] = {
168105,
},
["Talenti Livello 2 Sbloccati"] = {
168109,
},
["Talenti Livello 3 Sbloccati"] = {
168110,
},
["Talenti Livello 4 Sbloccati"] = {
168111,
},
["Talenti Livello 5 Sbloccati"] = {
168113,
},
["Talenti Livello 6 Sbloccati"] = {
168114,
},
["Costruire la Guarnigione"] = {
168116,
},
["Cosmetic - Emote Eat (Bread)"] = {
168117,
},
["OLD - Restore Dionor"] = {
168119,
},
["Montaggio Delicato di Didi"] = {
168121,
169078,
},
["Raccolta Chiavi"] = {
168122,
233981,
},
["Carica!"] = {
168125,
169784,
183682,
257316,
289572,
323965,
325271,
325273,
357760,
357763,
357764,
382431,
1259633,
},
["Bastone del Forgiacristalli"] = {
168130,
},
["Avatar di Terokk"] = {
168131,
174708,
},
["Impostazione Fase"] = {
168136,
271820,
},
["The Avatar of Terokk: Despawn Phase AICast"] = {
168140,
178794,
},
["Impostazione Livello"] = {
168143,
168150,
168151,
168242,
168243,
168244,
168245,
168389,
},
["Scena dello Scarafaggio"] = {
168145,
},
["Aumento Livello"] = {
168154,
168155,
168156,
168157,
168158,
168159,
168160,
168161,
168162,
168235,
168236,
168237,
168238,
168239,
168240,
168241,
168246,
168395,
189387,
},
["Trasporto Zucchino"] = {
168166,
168195,
172879,
246680,
},
["Frantumazione del Gronn"] = {
168167,
168227,
},
["Cosmetic - Dionor Spawning FX"] = {
168170,
},
["Pipistrello"] = {
168171,
168173,
189823,
},
["Riciclaggio"] = {
168178,
168179,
168180,
174798,
176598,
182229,
220971,
220972,
220973,
265742,
269855,
269856,
291207,
474222,
},
["Arena Credit"] = {
168182,
},
["Trigger Charge"] = {
168185,
},
["Trasporto Sacco"] = {
168189,
172964,
175121,
175394,
255711,
370753,
},
["Resurrezione Dionor"] = {
168190,
},
["Grave Visual"] = {
168193,
},
["Canalizzazione Negromante"] = {
168194,
},
["Missile Canalizzazione Negromante"] = {
168196,
},
["Razzo Guidato XD-57 \"Occhio di Falco\""] = {
168207,
378089,
},
["Taxi: Frostfire Garrison to Broken Precipice, Nagrand"] = {
168209,
},
["Evocazione: Salto sul Bersaglio"] = {
168211,
},
["Collisione Pirostella"] = {
168217,
168218,
179530,
179531,
},
["Raggio Ricombinante Conservato"] = {
168224,
},
["Carburante Razzo"] = {
168225,
194021,
},
["Ala Rotta"] = {
168230,
},
["Assegnazione Bottino"] = {
168231,
},
["Evocazione: Macchina Volante Tascabile Usa e Getta"] = {
168232,
170407,
},
["Ormeggio di Ferro"] = {
168251,
168252,
},
["Ogre Raise Visual"] = {
168260,
},
["Ping Thunderblade"] = {
168262,
},
["Periodic Thunderblade Ping"] = {
168263,
},
["Garrison - Attack - Victory - Horde - Medium"] = {
168265,
},
["Garrison - Attack - Victory - Horde - Low"] = {
168266,
},
["Attivazione Custode Dimenticato"] = {
168267,
},
["Cosmetic Channeling"] = {
168271,
},
["Costrutto Dimenticato"] = {
168272,
168276,
},
["Summoned Dionor Perma FX"] = {
168277,
},
["Suono del Canto di Kargath"] = {
168278,
},
["Attivazione Energizzatore Dimenticato"] = {
168281,
},
["Ping Acolyte"] = {
168282,
},
["Hover Charge Unit"] = {
168283,
},
["Trinket Visual"] = {
168285,
},
["The Avatar of Terokk: Kargath's Kill"] = {
168287,
170424,
170439,
},
["Incantesimo di Prova di Archeologia"] = {
168289,
},
["Ascia Sfregiata dei Lupi Bianchi"] = {
168290,
},
["Zanna Intagliata dei Lupi Bianchi"] = {
168291,
},
["Racchette da Neve in Pelle di Lupo"] = {
168292,
},
["Tamburi dell'Oratore della Guerra"] = {
168293,
},
["Rombo Urlante"] = {
168294,
},
["Picca Cerimoniale dei Cantaguerra"] = {
168295,
},
["Martello da Metallurgico"] = {
168296,
},
["Mantice Elementale"] = {
168297,
184919,
},
["Rasoio dei Roccianera"] = {
168298,
},
["Ascia da Taglio Piombata"] = {
168299,
},
["Pugnale Uncinato"] = {
168300,
},
["Amo da Pesca Uncinato"] = {
168301,
},
["Occhio Calcificato in un Vaso"] = {
168302,
},
["Aghi da Tatuaggio Cerimoniali"] = {
168303,
},
["Idolo d'Avorio Incrinato"] = {
168304,
},
["Talismano Ancestrale"] = {
168305,
},
["Fiasca di Grasso Incendiario"] = {
168306,
},
["Collana con Dente di Gronn"] = {
168307,
},
["Profezia dell'Apocalisse"] = {
168308,
},
["Masso di Successione dei Mazzapietra"] = {
168309,
},
["Manette in Pietra"] = {
168310,
},
["Statuetta di Ogre"] = {
168311,
},
["Pittogramma Inciso"] = {
168312,
},
["Scudo del Gladiatore"] = {
168313,
},
["Mortaio e Pestello"] = {
168314,
},
["Occhio di Har'gunn il Guercio"] = {
168315,
},
["Dentiera in Pietra"] = {
168316,
},
["Sella per Rylak"] = {
168317,
},
["Stele con Decreto Imperiale"] = {
168318,
},
["Anello da Alluce del Re Stregone"] = {
168319,
},
["Fortemaglio del Capoclan dei Fortemaglio"] = {
168320,
},
["Acchiappasogni"] = {
168321,
},
["Urna Funeraria"] = {
168322,
},
["Pergamene con Decreti"] = {
168323,
},
["Globo Solare"] = {
168324,
313017,
1254323,
1254326,
1254353,
1254355,
},
["Meridiana"] = {
168325,
},
["Maschera da Sacerdote dell'Artiglio"] = {
168326,
},
["Acchiappasogni degli Esiliati"] = {
168327,
},
["Cristallo Apexis"] = {
168328,
},
["Geroglifico Apexis"] = {
168329,
},
["Pergamena Apexis"] = {
168330,
},
["Spezzabecchi di Terokk"] = {
168331,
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
1270703,
},
["Lupo Spettrale di Aggra"] = {
168340,
},
["Sistema di Consegne Personale \"Terrore dei Cieli\""] = {
168342,
168343,
},
["Arrostimento Toffolette"] = {
168346,
260079,
1294726,
},
["Scorda Taglio"] = {
168353,
},
["Lancio Capsula"] = {
168354,
},
["Avvolto in Ragnatela"] = {
168355,
168357,
168358,
178695,
178699,
178700,
178701,
212483,
212489,
212491,
212511,
212512,
212514,
212579,
212599,
212606,
212608,
212609,
212667,
215188,
226073,
461388,
461392,
},
["Caduta Pesce"] = {
168359,
202097,
202099,
202103,
214112,
},
["Impatto Capsula"] = {
168360,
180855,
181326,
181363,
187996,
},
["Micro-Zaino a Reazione GG-117"] = {
168362,
378090,
},
["Salto Jet"] = {
168363,
296383,
},
["Pesce Catturato"] = {
168364,
373490,
1239108,
},
["Evocazione: Birchus"] = {
168365,
177446,
},
["Frenesia della Bomba"] = {
168367,
},
["Arrivo a Roccabestia"] = {
168368,
},
["Artigli Notturni"] = {
168369,
168371,
168372,
},
["Viticcio Ghermitore"] = {
168375,
168376,
168377,
168378,
},
["Zanne del Predatore"] = {
168392,
},
["Tempesta di Pioggia Localizzata"] = {
168393,
},
["The Avatar of Terokk: Transform to Effigy"] = {
168397,
},
["Puntamento Rapidità di Tiro"] = {
168398,
},
["Balzo del Berserker"] = {
168399,
168400,
168964,
168965,
168970,
},
["Passive Zone Aura"] = {
168405,
312313,
},
["Robo-Gallo"] = {
168407,
168496,
168508,
},
["Horde Stables: Switch to Workshop 03"] = {
168411,
},
["Soldato"] = {
168413,
243229,
},
["Sergente"] = {
168415,
168432,
},
["Sergente Capo"] = {
168416,
},
["Sergente Maggiore"] = {
168417,
},
["Cavaliere"] = {
168418,
},
["Cavalier Tenente"] = {
168419,
},
["Cavalier Capitano"] = {
168420,
},
["Cavalier Campione"] = {
168421,
},
["Tenente Comandante"] = {
168422,
},
["Comandante"] = {
168423,
243231,
},
["Maresciallo"] = {
168424,
},
["Primo Maresciallo"] = {
168425,
},
["Gran Maresciallo"] = {
168426,
},
["Protettore della Città"] = {
168427,
168428,
168444,
},
["Grunt"] = {
168431,
},
["Sergente Istruttore"] = {
168433,
},
["Primo Sergente"] = {
168434,
},
["Guardia di Pietra"] = {
168435,
326771,
1235808,
1235809,
1237660,
1237670,
},
["Guardia di Sangue"] = {
168436,
},
["Legionario"] = {
168437,
},
["Centurione"] = {
168438,
},
["Campione"] = {
168439,
277789,
278584,
283792,
},
["Tenente Generale"] = {
168440,
},
["Generale"] = {
168441,
},
["Signore della Guerra"] = {
168442,
278752,
279202,
279203,
},
["Gran Signore della Guerra"] = {
168443,
},
["Horde Workshop: Switch to Stables 03"] = {
168445,
},
["Esca di Pungiglioni di Spinagelida"] = {
168448,
},
["Alliance Stables: Switch to Workshop 03"] = {
168449,
},
["Alliance Workshop: Switch to Stables 03"] = {
168452,
},
["Armatura Rotta"] = {
168460,
},
["Evocazione: Collisione Capsula dell'Orda di Ferro"] = {
168461,
168462,
},
["Evocazione: Schermagliatore dell'Orda di Ferro"] = {
168463,
168464,
},
["Cattura Pesce"] = {
168465,
},
["Frenesia Antica"] = {
168468,
},
["Garrison - Force Banter - Guard - Danger - Cone - Get Guard"] = {
168483,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 4 Enter]"] = {
168485,
},
["Casa Lontano da Casa"] = {
168487,
168499,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 2 Wave 1 Killed] Breakers"] = {
168488,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 3 Intro] Breakers"] = {
168490,
},
["Prendi la Luce!"] = {
168492,
},
["Risucchio d'Anime"] = {
168493,
168526,
252017,
252018,
418493,
418497,
418498,
},
["Attivazione Esplosione"] = {
168494,
194040,
},
["Torso"] = {
168498,
419778,
419781,
419783,
419784,
420068,
420069,
420070,
420071,
},
["Garrison Building Skip Construction Test"] = {
168505,
},
["Antico Manufatto"] = {
168506,
176722,
},
["Produzione di Legname"] = {
168507,
169082,
},
["Sostituzione Esca"] = {
168510,
169212,
},
["Finish Taxi"] = {
168512,
},
["Impatto Arcano"] = {
168513,
168516,
168518,
300359,
},
["Fuoco della Torretta"] = {
168517,
185186,
194408,
},
["Test Sentry Turret"] = {
168519,
},
["Resistenza del Plasmatore"] = {
168520,
},
["Creazione Tronco +05"] = {
168523,
},
["Creazione Tronco +10"] = {
168524,
},
["Creazione Tronco +20"] = {
168525,
},
["Force Explosion"] = {
168528,
},
["Quest - Mage Portal Explosion Part 2"] = {
168529,
},
["Espulsione d'Anime"] = {
168532,
168533,
},
["Maestria: Sovraccarico Elementale"] = {
168534,
},
["Guanto per Megapugni"] = {
168538,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 2 Wave 2 Killed] Primals"] = {
168546,
},
["Torretta di Sentinella"] = {
168549,
168550,
173498,
},
["Torrette di Sentinella"] = {
168551,
},
["Guantone Pneumatico"] = {
168555,
168653,
},
["Send Event - On Ebon Wings Complete"] = {
168558,
},
["Vendetta di Gor'vosh"] = {
168559,
},
["We Will Protect You! Horde"] = {
168560,
},
["Vulnerabilità a Vendetta di Gor'vosh"] = {
168561,
},
["Vendetta dei Mazzacinerea"] = {
168564,
},
["Vulnerabilità a Vendetta dei Mazzacinerea"] = {
168565,
},
["Manto delle Fiamme"] = {
168566,
},
["Vilvincolo"] = {
168569,
},
["Consumo Ogre"] = {
168570,
},
["Flagquest 36294"] = {
168572,
},
["Flagquest 36295"] = {
168574,
},
["Evocazione: Squartabraccia"] = {
168576,
},
["Vilcompagnia"] = {
168577,
},
["Evocazione: Cavaliere di Corvi 1"] = {
168580,
},
["Summon Ravenspeaker Ka'alu - Master"] = {
168581,
},
["Evocazione: Cavaliere di Corvi 2"] = {
168582,
},
["Evocazione: Cavaliere di Corvi 3"] = {
168583,
},
["Evocazione: Reshad"] = {
168584,
168918,
181338,
},
["Start Converstion: Thorn vs Burning Blade Assassin 001"] = {
168585,
},
["Forza dei Cantaguerra"] = {
168586,
168587,
},
["Lama Lamentosa"] = {
168590,
168591,
168592,
},
["Taglia e Brucia"] = {
168593,
168594,
168599,
168603,
},
["Vendetta del Distruttore"] = {
168595,
},
["Vendetta del Plasmatore"] = {
168596,
},
["Play Client-Side Scene: Spirit Sight"] = {
168597,
},
["+10 Tronchi"] = {
168600,
},
["Vulnerabilità a Vendetta del Plasmatore"] = {
168601,
},
["Vulnerabilità a Vendetta del Distruttore"] = {
168602,
},
["Despawn All Summons"] = {
168608,
},
["Somministrazione"] = {
168609,
168610,
311013,
388502,
388504,
},
["Garrison - Attack -  Building Burning - High (Burning) Force Cast on Ground Target"] = {
168611,
},
["Evocazione: Kolrigg Birrafredda"] = {
168612,
},
["Evocazione: Lunzul"] = {
168613,
},
["Collisione del Cannone"] = {
168618,
168619,
279578,
279580,
},
["Incursori Cantaguerra"] = {
168626,
170185,
},
["Fendianima"] = {
168629,
241280,
},
["Zolfo"] = {
168630,
168633,
168637,
168638,
},
["Ring of Trials: Varamhu - Cosmetic Aura"] = {
168631,
},
["Totem dell'Aria Attivato"] = {
168632,
},
["Disattivazione Totem"] = {
168635,
},
["Raggio Celeste, Fulmine"] = {
168640,
},
["Vertex Color Bright Red (Less Awful)"] = {
168642,
},
["Reclutamento Ulna Spezzaflagello"] = {
168643,
},
["Alpha Ghost Cosmetic Spawn Spell Blue"] = {
168644,
},
["Reclutamento Bruma Pietrarapida"] = {
168645,
176946,
},
["Striscior"] = {
168646,
},
["Creazione Tronco"] = {
168647,
168942,
168954,
258427,
},
["Raggruppamento Orda"] = {
168651,
},
["Logging Work Order Credit"] = {
168652,
},
["Lancio di Fiamme"] = {
168654,
168656,
254847,
254848,
254850,
254854,
254860,
254864,
},
["Bacchetta Crea Bolle"] = {
168657,
},
["Cosmetic - Ghost"] = {
168665,
},
["Cucciolo di Calcaradure"] = {
168668,
},
["Kirin Tor Control Aura"] = {
168673,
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
1261787,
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
1270707,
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
454411,
469457,
},
["Sputo di Ragnatela"] = {
168689,
168690,
434578,
},
["Barricata dell'Annientamento di Garrosh"] = {
168692,
168693,
},
["Biscotto per Rooby"] = {
168697,
168815,
},
["Evocazione: Rooby"] = {
168698,
168767,
},
["Iron Docks Banter 01"] = {
168765,
},
["Iron Docks Banter 02"] = {
168768,
},
["Iron Docks Banter 03"] = {
168769,
},
["Forza Distruttiva"] = {
168770,
175061,
},
["Vilinfuso"] = {
168772,
186204,
190145,
206980,
217905,
217908,
217912,
230269,
230294,
233482,
233994,
233995,
234402,
237733,
240368,
240909,
241181,
242973,
1214966,
1290882,
},
["Totem della Terra Attivato"] = {
168773,
},
["Raggio Celeste, Natura"] = {
168775,
},
["Raggio Celeste, Acqua"] = {
168777,
},
["Iron Docks Banter 04"] = {
168778,
},
["Raggio Celeste, Fuoco"] = {
168779,
},
["Totem dell'Acqua Attivato"] = {
168780,
},
["Totem del Fuoco Attivato"] = {
168781,
},
["Ping Players"] = {
168782,
},
["Iron Docks Banter 05"] = {
168784,
},
["Iron Docks Banter 06"] = {
168785,
},
["Boss Finale"] = {
168786,
168788,
},
["Iron Docks Banter 07"] = {
168787,
},
["Trigger Conversation"] = {
168789,
285903,
294854,
296217,
296299,
307424,
307425,
307962,
307967,
307969,
316658,
316660,
326681,
326691,
383957,
441654,
450810,
450812,
463695,
},
["Vilricostruzione"] = {
168791,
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
["Vines Cosmetic Channel"] = {
168807,
},
["Rooby a Casa"] = {
168813,
},
["Seguace: Kimzee Brillabotti"] = {
168816,
171588,
},
["Evocazione: Assassino delle Lame Ardenti 003"] = {
168817,
},
["Tossine di Acchiappamosche"] = {
168827,
168829,
},
["Force Cast - Summon Burning Blade Assassin 003"] = {
168830,
},
["Coraggio Ebbro"] = {
168832,
},
["[DND]Stacked The Deck"] = {
168834,
177839,
178541,
178542,
183895,
},
["Tessuto di Malastoffa"] = {
168835,
169669,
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
["Essenza di Malastoffa Superiore"] = {
168856,
},
["Chi Trova un Amico, Trova un Tesoro"] = {
168857,
168899,
},
["Terrazza dell'Alba"] = {
168858,
},
["Terrazza Impetuosa"] = {
168859,
},
["Sottrazione 5 Valuta"] = {
168860,
},
["Dummy Aura - Garrison Attack 001"] = {
168862,
},
["Cancel Dummy Aura - Dummy Aura - Garrison Attack 001"] = {
168863,
},
["Esca di Chele di Scorzalunare"] = {
168868,
},
["Rimozione Clone"] = {
168869,
},
["Cleanup"] = {
168871,
258715,
279923,
280638,
},
["Cosmetic Attack Loop"] = {
168872,
},
["Cosmetic - Shoot C"] = {
168875,
},
["Cosmetic - HoldRifle and Shoot C"] = {
168876,
},
["Dummy Aura - Garrison attack fires on"] = {
168882,
},
["Cancel Dummy Aura - Dummy Aura - ON Garrison attack fires"] = {
168884,
},
["Scudo Elementale Attivato"] = {
168886,
},
["Seta Acida"] = {
168892,
168893,
},
["Cosmetic - Love is in the Air Heart State"] = {
168896,
233822,
},
["Sommovimento Terra"] = {
168897,
},
["Canalizzazione Rituale di Krikka"] = {
168898,
},
["Portale: Scudo del Vento"] = {
168900,
176246,
176247,
},
["Effetto del Portale: Scudo del Vento"] = {
168901,
176245,
},
["Effetto del Portale: Lancia da Guerra"] = {
168904,
176241,
},
["Spore di Fuoco"] = {
168905,
},
["Spore di Gelo"] = {
168906,
},
["Force Cast Summon Reshad"] = {
168919,
},
["Evocazione: Percy"] = {
168920,
},
["Force Cast Summon Percy"] = {
168921,
},
["Evocazione: Guardie dell'Artiglio"] = {
168924,
},
["Force Cast Summon Talon Guards"] = {
168925,
},
["Calcio Tattico"] = {
168930,
169413,
401065,
401067,
401069,
},
["Bolas Esplosive"] = {
168931,
168932,
168946,
168953,
},
["Nebbia Velenosa"] = {
168933,
463833,
463837,
},
["And Justice for Thrall: End of Cinematic 01 - Heal Full"] = {
168934,
},
["Cosmetic Flame Thrower"] = {
168937,
177621,
},
["Lama Frantumante"] = {
168939,
168955,
169073,
172538,
172891,
},
["Copia Tiro Mirato"] = {
168941,
},
["Dono del Capo"] = {
168947,
},
["Larry Test Polymorph Saberon"] = {
168949,
},
["Into the Portal Cinematic"] = {
168956,
176927,
177075,
177076,
177077,
},
["Cristallo Difensivo dell'Aria"] = {
168958,
169398,
169399,
169458,
169459,
169496,
170921,
},
["Totem della Terra Sacra"] = {
168960,
168962,
168972,
},
["Cosmetic - Cauldron"] = {
168966,
178564,
},
["Evocazione: Cittadino"] = {
168973,
},
["Caduta Zeppelin"] = {
168974,
},
["Foca"] = {
168977,
},
["Reshad"] = {
168978,
},
["Esplosione Demoniaca"] = {
168985,
214355,
},
["Ottenimento Bottino"] = {
168990,
288513,
291208,
297222,
297226,
297263,
319986,
319988,
319989,
327197,
357674,
357675,
357681,
368570,
368575,
368589,
374076,
377468,
377515,
377571,
377721,
377757,
377905,
456076,
1232106,
},
["Ping Aggra"] = {
168991,
},
["Nessuna Ritirata"] = {
168992,
},
["Morte da Guerriero"] = {
168993,
},
["Campo Demoniaco"] = {
168995,
173604,
173714,
173795,
173885,
175168,
177959,
},
["Firestorm V2 Periodic"] = {
168996,
},
["Torrente di Lame"] = {
169000,
169001,
169002,
169004,
169007,
},
["Ping Horde Heroes"] = {
169003,
169337,
},
["Pirostella"] = {
169005,
169006,
},
["Vildetonazione di Fuoco"] = {
169017,
169019,
222570,
222571,
239759,
239760,
240456,
240457,
242356,
242357,
},
["Evocazione: Famiglio del Vilfuoco"] = {
169021,
178577,
},
["Evocazione: Famiglio di Ombrofuoco"] = {
169026,
178578,
},
["Evocazione: Famiglio Ardente"] = {
169027,
178576,
},
["Prototipo di Dueruote del Mekgeniere"] = {
169029,
},
["Esplosione Sedile Eiettabile"] = {
169032,
},
["Paracadute del Sedile Eiettabile"] = {
169034,
},
["Prototipo di Meccanomoto"] = {
169037,
},
["Pedata dei Roccianera"] = {
169041,
},
["Eruzione della Pirostella"] = {
169045,
169066,
169067,
},
["Bomba Nociva"] = {
169048,
169058,
169059,
175647,
175650,
175657,
},
["Trasporto Bomba Nociva"] = {
169049,
},
["Trasporto Bomba Fumogena"] = {
169050,
},
["Trasporto Bomba Psichica"] = {
169051,
},
["Tracking Quest - Garrison Attack - Hide old Baros / Thorn / Brightstone"] = {
169052,
},
["Trasporto Bomba Sfollabestie"] = {
169053,
},
["Clear Tracking Quest- Garrison Attack - Hide old Baros / Thorn / Brightstone"] = {
169054,
},
["Trigger Multi Spells - Cancel Dummy Auras - Abandon Q36160 (Every Rose has its Thorn)"] = {
169055,
},
["Complete Quest - Tracking Quest - Garrison Attack - See NEW Brightstone, Wolf Thorn"] = {
169057,
},
["Cancel Marked for Death"] = {
169065,
},
["Cosmetic - Archaeology"] = {
169068,
},
["Run to Group Credit"] = {
169070,
},
["Cancel Barrage"] = {
169072,
},
["Dummy Test"] = {
169074,
},
["Ingranaggio Oliosaldo"] = {
169076,
},
["Trabiccolo Magnifico di Morden"] = {
169077,
},
["Parti di Ingranaggio a Molla"] = {
169080,
178242,
},
["Colori di Guerra"] = {
169081,
178240,
},
["Scheggia Luminosa"] = {
169091,
},
["Cristallo Temporale Spaccato"] = {
169092,
},
["Furia del Fuoco"] = {
169096,
},
["Furia dell'Acqua"] = {
169098,
},
["Impatto del Veleno sulla Cassa"] = {
169099,
},
["Sangue Vivificante"] = {
169101,
169102,
169214,
176138,
},
["Impresa di Bowling"] = {
169103,
169104,
169105,
},
["Seta di Ragno"] = {
169107,
169109,
169111,
169114,
169115,
169116,
},
["Danni Collaterali"] = {
169108,
169110,
334779,
334783,
},
["Sorgente di Vita"] = {
169120,
169121,
169123,
279875,
337209,
},
["Genesi"] = {
169124,
169126,
169390,
169613,
173537,
173539,
175974,
175975,
175976,
175977,
175978,
175979,
175980,
177548,
1302255,
},
["Genesi di Pianta Sferzante"] = {
169125,
337558,
337561,
},
["Gambe Salterine"] = {
169133,
169137,
169138,
},
["Residuo del Balzo Divoratore"] = {
169134,
},
["Divoratore Balzante"] = {
169135,
},
["Balzo dell'Anacoreta"] = {
169139,
},
["Creazione Scala di Corda"] = {
169141,
},
["Rope Ladder Visual"] = {
169142,
},
["Aura Zona di Ashran"] = {
169143,
},
["Benvenuti ad Ashran"] = {
169144,
169146,
},
["Picchiata Putrida"] = {
169148,
169149,
169150,
},
["Pungiglione Elettrificato"] = {
169152,
},
["Evocazione: Canaglia di Ombrofuoco"] = {
169153,
},
["Evocazione: Ingannatore del Vilfuoco"] = {
169154,
},
["Evocazione: Ingannatore Ardente"] = {
169155,
},
["Soffio Demoniaco"] = {
169159,
169184,
169185,
173208,
173209,
176337,
176339,
},
["Jeremy's Test Everywhere Spell"] = {
169160,
},
["Ferito e Svenuto"] = {
169161,
},
["Player Damages Blackhand"] = {
169162,
},
["Magaron Smash Scene"] = {
169173,
},
["Force Player to Deal Final Damage to Blackhand"] = {
169176,
},
["Colpo Colossale"] = {
169179,
169755,
169756,
175964,
175973,
},
["Ogron Exit Scene"] = {
169181,
},
["Gas Velenoso"] = {
169182,
169186,
171871,
175187,
},
["Leather Item 1"] = {
169193,
},
["Leather Item 2"] = {
169194,
},
["Ricerca Corpo"] = {
169195,
263761,
},
["Annihilation Tower D"] = {
169198,
},
["Torre dell'Annientamento D"] = {
169199,
},
["Thorn Wolfs Out"] = {
169200,
},
["Dummy Aura - Garrison Attack 002"] = {
169210,
},
["Cancel Dummy Aura - Dummy Aura - Garrison Attack 002"] = {
169211,
},
["Seed Tender Tomen - Sale"] = {
169213,
},
["Cucciolo di Guardamorte"] = {
169220,
},
["Richiamo Picchiateste"] = {
169222,
},
["Achievement - Check Militaristic, Expansionist"] = {
169226,
169227,
},
["Ping Durotan Finale"] = {
169228,
},
["Forza dell'Orda"] = {
169230,
},
["Prigione del Tempo"] = {
169235,
},
["Headbutt (Cosmetic)"] = {
169236,
169238,
169239,
},
["Shaman Kill Summoned Combatant"] = {
169242,
169243,
169245,
},
["Evocazione: Azuka Lamafuriosa"] = {
169244,
},
["Cosmetic: Dummy Aura - See Azuka Bladefury"] = {
169252,
},
["Cancel Dummy Aura - Cosmetic: Dummy Aura - See Azuka Bladefury"] = {
169253,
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
["Germinazione Lamarborea"] = {
169265,
169266,
169306,
169320,
},
["Defibrillatore 9000-XL Sovraccarico"] = {
169268,
},
["Scivolamento sulla Ragnatela"] = {
169271,
169293,
},
["Evocazione: Guardiani dell'Orda"] = {
169273,
169349,
169351,
169358,
169359,
169360,
169361,
},
["Geode del Potere"] = {
169281,
172062,
},
["Demolisher Volley Cosmetic"] = {
169282,
169285,
169286,
},
["Bestia Bruciata"] = {
169283,
},
["Rivitalizzazione Crescita"] = {
169287,
},
["Generic Tracking Aura [INTERNAL ONLY]"] = {
169289,
169290,
},
["Esoscheletro Pneumatico"] = {
169292,
},
["Portale: Lancia da Guerra"] = {
169294,
176243,
176244,
},
["Garrison - Attack - Primals - Spawn Plant Aura"] = {
169299,
},
["Garrison - Attack - Primals - Spawn Plant Visual Aura GetHit"] = {
169301,
},
["Indurito"] = {
169302,
169570,
179785,
192188,
353998,
354001,
354003,
363213,
363214,
1299650,
},
["Stordimento Durotan"] = {
169305,
169450,
},
["Garrison - Attack - Primals - Spawn Plant Visual Spawn"] = {
169313,
},
["Forcecast Summon Orc Ancestor"] = {
169315,
},
["Play Khadgar's First Scrying Spell"] = {
169316,
},
["Spina della Terra"] = {
169317,
381358,
381360,
381361,
381362,
},
["Evocazione: Antenato Orco"] = {
169321,
},
["Discesa - Raggio"] = {
169326,
},
["Evocazione: Antico Ogre"] = {
169327,
},
["Evocazione: Fantasma Arakkoa"] = {
169328,
},
["Forcecast Ghostly Arakkoa Ancestor"] = {
169329,
},
["Forcecast Summon Ancient Ogre"] = {
169330,
},
["Schianto della Terra"] = {
169331,
169332,
},
["And Justice for Thrall: Garrosh's Feign Death"] = {
169333,
},
["Recupero Armatura"] = {
169335,
},
["Vilfaro"] = {
169338,
},
["Tocco della Fatalità"] = {
169340,
},
["Colpo della Vittoria"] = {
169344,
},
["Vilpilastro"] = {
169350,
},
["Vilaculeo"] = {
169352,
169354,
169362,
169364,
169377,
171239,
171240,
171241,
171243,
248696,
248697,
248701,
248702,
1242909,
1242916,
1242973,
1242997,
1250630,
},
["Adventuring Desi and Pug"] = {
169353,
},
["Fiorcanto"] = {
169355,
},
["Pura Serenata di Fiorcanto"] = {
169356,
},
["Garrison - Attack - Primals - Vines attacking Structure"] = {
169357,
},
["Kill Credit and Summon Conversation Bunny"] = {
169363,
},
["Benedizione dei Naaru"] = {
169365,
186555,
},
["Garrison - Attack - Primals - Vines on Structure"] = {
169366,
},
["Scudo Macigno"] = {
169372,
169373,
172038,
226236,
226237,
452546,
},
["Di Classe"] = {
169374,
},
["Puntura Venefica"] = {
169376,
256468,
366418,
},
["Morsi di Sporoidi"] = {
169378,
},
["Boulder Shield Visual"] = {
169379,
169380,
169381,
226238,
226239,
226240,
},
["Raffica Gassosa"] = {
169382,
169383,
},
["Creazione Conversazione"] = {
169385,
170533,
200808,
200810,
200836,
200838,
200839,
200840,
200841,
201108,
201214,
201224,
201328,
201582,
201586,
202389,
202417,
202683,
203664,
203665,
203680,
204302,
210492,
210494,
210498,
210639,
210646,
210720,
210789,
210790,
210791,
210825,
210831,
210848,
211016,
211017,
211018,
211019,
211028,
211029,
211032,
211034,
211046,
211097,
211113,
212118,
212119,
212250,
212251,
212252,
212253,
212254,
215780,
215781,
216445,
216446,
216499,
216500,
221221,
223397,
223463,
224342,
224343,
225117,
226278,
228759,
231653,
231656,
231692,
231694,
231744,
231929,
232541,
232542,
232543,
232544,
232545,
232547,
232548,
232551,
232552,
232553,
232554,
232555,
232556,
232601,
232609,
233110,
233135,
386093,
},
["Liberazione Formapietre"] = {
169386,
},
["Cappello da Addestramento Magico"] = {
169394,
},
["Evocazione: Kairoz"] = {
169396,
},
["Teletrasporto Formapietre"] = {
169397,
},
["Frantumazione del Protogronn"] = {
169401,
169402,
},
["Pietra del Sangue"] = {
169403,
169404,
169405,
169406,
169407,
169408,
169409,
169410,
169411,
169412,
169596,
169604,
},
["Attacco Triplo"] = {
169418,
169424,
169577,
169579,
176292,
176293,
},
["Esplosione Spezzassedio"] = {
169419,
169420,
169423,
288372,
288374,
288377,
288379,
288380,
},
["Reclamazione"] = {
169421,
169422,
169455,
169457,
179988,
179989,
182310,
187380,
187381,
188391,
269033,
269035,
274140,
276746,
276747,
},
["Missile Spezzassedio"] = {
169427,
},
["Meat Item 1"] = {
169434,
},
["Meat Item 2"] = {
169435,
},
["REUSE"] = {
169436,
169439,
169440,
169442,
169446,
179295,
200239,
233282,
236418,
256010,
284473,
288127,
292109,
301486,
360723,
360731,
360732,
360735,
360736,
360739,
360741,
367495,
367529,
438009,
443939,
445743,
445749,
470395,
1244523,
1261247,
1271435,
1293121,
1293317,
1293324,
1293860,
1293861,
1293862,
1293865,
1295906,
1311814,
1312151,
},
["Fur Item 1"] = {
169437,
},
["Fur Item 2"] = {
169438,
},
["Eruzione Nociva"] = {
169445,
174921,
175997,
177145,
},
["Ali d'Ombra"] = {
169451,
200472,
218451,
},
["Trappola di Ferro Migliorata"] = {
169454,
180610,
},
["Trappola di Ferro Letale"] = {
169456,
180606,
},
["Free Our Brothers and Sisters: Summon Frost Wolf - scale x1.00"] = {
169460,
},
["Free Our Brothers and Sisters: Summon Frost Wolf - scale x1.25"] = {
169461,
},
["Free Our Brothers and Sisters: Summon Wor'gol Villager - Male"] = {
169462,
},
["Free Our Brothers and Sisters: Summon Wor'gol Villager - Female"] = {
169463,
},
["Lettera della Legione Infuocata"] = {
169464,
172969,
172970,
172971,
172972,
172973,
172974,
172975,
172976,
172977,
172978,
172980,
},
["Garrison - Attack - Primals - Spawn Plant Aura, Vine"] = {
169467,
},
["Summon Khadgar - Upgrade Ring"] = {
169473,
},
["Distruzione Cannone"] = {
169474,
},
["Fiamme di Azuka"] = {
169485,
169578,
169625,
},
["Incontro con Hataaru"] = {
169487,
},
["Fauci d'Acciaio"] = {
169488,
},
["Zaino Razzo dei Goblin"] = {
169489,
169490,
},
["Divora Essenza"] = {
169491,
184773,
184777,
187042,
198251,
239833,
239843,
251340,
253102,
253103,
299499,
299504,
},
["Bagnato di Sangue"] = {
169492,
},
["Foglie Viventi"] = {
169494,
169495,
169497,
},
["Urlo Assordante"] = {
169498,
191527,
330711,
330712,
330713,
336005,
345936,
},
["Crowd Scene"] = {
169501,
},
["Parlato con Gurgthock"] = {
169505,
179941,
},
["Kill Credit: Damek Bloombeard"] = {
169506,
},
["Potere del Sangue"] = {
169507,
},
["Infusione Stoffa"] = {
169508,
170566,
},
["Inizio Prova della Fede"] = {
169509,
},
["Spawn Check"] = {
169510,
},
["Incontro con Tuulani"] = {
169511,
},
["Garrison - Primals - Spawn Plant - Summon Podling, melee"] = {
169513,
},
["Garrison - Primals - Spawn Plant - Summon Podling, missile"] = {
169514,
},
["Interruzione Incanto del Gelo"] = {
169515,
},
["Evocazione: Torag Rocciafurente"] = {
169517,
},
["Raffica di Veleno"] = {
169519,
169522,
235993,
235995,
235996,
270507,
270508,
401161,
401162,
401163,
432227,
433841,
449031,
449888,
449889,
450125,
450126,
450127,
450764,
458104,
458369,
460008,
460031,
1291480,
1291482,
1291483,
1298253,
1305396,
1317258,
},
["Garrison - Attack - Victory - Alliance - High"] = {
169564,
},
["Garrison - Attack - Victory - Alliance - Medium"] = {
169565,
},
["Garrison - Attack - Victory - Alliance - Low"] = {
169566,
},
["Lancio Seme"] = {
169567,
},
["Ondata d'Assalto"] = {
169569,
},
["Garrison - Attack - Primals - Leaf Blow"] = {
169573,
},
["Annientamento Armatura"] = {
169581,
},
["Frantumazione Incanti"] = {
169582,
},
["Freccia Rossa"] = {
169583,
},
["Spine Seghettate"] = {
169584,
},
["Barile di Veleno"] = {
169586,
173793,
},
["Veil Terokk to Talon Watch"] = {
169588,
},
["Melt Success"] = {
169589,
},
["Grido Chiassoso"] = {
169590,
},
["Arrivo di Maraad"] = {
169591,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 2 Wave 2 Killed] Breakers"] = {
169592,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 2 Wave 1 Killed] Primals"] = {
169594,
},
["Melma Viscida"] = {
169595,
169597,
412226,
412227,
},
["Incontro con Maraad"] = {
169600,
169646,
},
["Cavallerizzo"] = {
169605,
},
["Club del Dollaro d'Argento"] = {
169606,
},
["Maestro Esploratore"] = {
169607,
},
["Recupero Rapido"] = {
169608,
169647,
176253,
391368,
},
["Sopravvissuto"] = {
169612,
1246366,
1306651,
},
["Contendente"] = {
169616,
177374,
178854,
178856,
178857,
178858,
},
["Cancello Finale dell'Orda"] = {
169620,
},
["Garrison - Attack - Primal - Spawn Plant - Trigger Thornbloom"] = {
169624,
},
["Play DP Scene"] = {
169627,
},
["Danza dell'Ombra"] = {
169629,
169630,
185313,
185422,
394029,
394929,
},
["Re della Collina"] = {
169633,
},
["Garrison - Attack - Victory - No Buildings Damaged"] = {
169636,
},
["Garrison - Attack - Victory - No Buildings Damaged - Primals"] = {
169637,
},
["Garrison - Attack - Victory - No Buildings Damaged - Breakers"] = {
169638,
},
["Garrison - Attack - Victory - No Buildings Damaged - Thunderlords"] = {
169639,
},
["Garrison - Attack - Victory - No Buildings Damaged - Shadowmoon"] = {
169640,
},
["Garrison - Attack - Victory - No Buildings Damaged - Iron Horde"] = {
169641,
},
["Garrison - Attack - Victory - No Buildings Damaged - Ogre"] = {
169642,
},
["Garrison - Attack - Victory - No Buildings Damaged - Shadow Council"] = {
169644,
},
["Garrison - Attack - Primal - Spawn Plant - Trigger Thornbloom (Self)"] = {
169645,
},
["Garrison - Attack - Victory - Ecology Primals"] = {
169648,
},
["Garrison - Attack - Victory - Ecology Breakers"] = {
169649,
},
["Garrison - Attack - Victory - Ecology Thunderlords"] = {
169651,
},
["Garrison - Attack - Victory - Ecology Shadowmoon"] = {
169652,
},
["Garrison - Attack - Victory - Ecology Iron Horde"] = {
169653,
},
["Betsi Scoppiacesti"] = {
169654,
},
["Garrison - Attack - Victory - Ecology Ogre"] = {
169655,
},
["Garrison - Attack - Victory - Ecology Shadow Council"] = {
169656,
},
["Artigli Velenosi"] = {
169657,
169658,
172734,
177141,
219523,
255754,
},
["Seguace: Filark il Sempreverde"] = {
169659,
169661,
169663,
169664,
},
["Introduzione Garrosh Orda"] = {
169660,
},
["Reverse Cast Ride Yrel"] = {
169662,
},
["Micro Difensore Draenei"] = {
169666,
},
["Fel Lava Pillar Cosmetic"] = {
169682,
181298,
195751,
208435,
},
["Lancio Chakram"] = {
169687,
169689,
169690,
},
["Potere Ardente"] = {
169691,
169698,
169700,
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
["Southshore Mob Scaling Aura"] = {
169704,
},
["Inquieto"] = {
169710,
},
["Mimetizzazione di Filark"] = {
169713,
},
["Sbocciarovo Invasivo"] = {
169715,
},
["Cosmetic: Dummy Aura - See Thrall Static 002"] = {
169717,
},
["TESTATE!"] = {
169720,
169721,
},
["Esplosione Vulcanica"] = {
169722,
},
["Terreno Vulcanico"] = {
169723,
169724,
397505,
},
["Raffica di Getto di Lava"] = {
169725,
},
["Summon - Thrall (Running deeper into Blasted Lands)"] = {
169726,
},
["Trigger Multi Spell - Breadcrumb (Deeper into the Blasted Lands)"] = {
169727,
},
["Essere Primordiale"] = {
169728,
},
["Frammento Vuoto della Montagna"] = {
169729,
},
["Cosmetic: Dummy Aura - See Maraad Static 002"] = {
169735,
},
["Summon - Maraad (Running deeper into Blasted Lands)"] = {
169738,
},
["Trigger Multi Spell - Breadcrumb (Deeper into the Blasted Lands) (Maraad)"] = {
169739,
},
["Fiamme Scoppiettanti"] = {
169741,
169742,
442186,
},
["Spora Controllata"] = {
169743,
},
["Summon Khadgar - Scrying Game"] = {
169745,
},
["Contagio di Spore"] = {
169747,
169828,
169829,
},
["Evocazione: Deema"] = {
169748,
},
["Canalizzazione Solare"] = {
169751,
170594,
},
["Presa Virtuosa"] = {
169754,
},
["Marchiato per l'Eliminazione"] = {
169759,
},
["Apertura Cassa di Provviste dell'Alleanza"] = {
169760,
},
["Apertura Cassa di Provviste dell'Orda"] = {
169761,
178292,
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
["Svuotamento Teletrasporto"] = {
169772,
169773,
169977,
169978,
288948,
369233,
369234,
369235,
},
["Mimetizzazione da D'kaan"] = {
169774,
},
["Cosmetic - HoldBow and Shoot B"] = {
169777,
},
["Cosmetic - Shoot Arrow"] = {
169778,
169782,
169913,
},
["Frustata alle Gambe"] = {
169779,
},
["Cosmetic - HoldBow and Shoot C"] = {
169780,
},
["Cosmetic - HoldBow and Shoot A"] = {
169781,
},
["Gruppo"] = {
169785,
247167,
},
["Spaventata"] = {
169790,
},
["Attacco Minaccia Maggiore"] = {
169791,
},
["The Trial of Champions: Abandon"] = {
169794,
},
["Recupero Teletrasporto"] = {
169795,
},
["Vilfessura"] = {
169797,
169798,
197542,
197573,
197574,
197589,
197765,
197776,
200586,
200587,
212269,
215092,
218885,
218960,
223637,
},
["Teletrasporto: Sotto l'Ascensore"] = {
169799,
169800,
},
["Controllo Crescente"] = {
169801,
},
["Scale 300%"] = {
169802,
},
["Copy Image Onto Target"] = {
169817,
},
["Apparizione Spora Speculare"] = {
169818,
169819,
169820,
169821,
169822,
169884,
},
["Mago del Fuoco"] = {
169830,
},
["Mago del Gelo"] = {
169831,
},
["Mago Arcano"] = {
169832,
462083,
1256909,
},
["Getto di Lava Vile"] = {
169846,
},
["Schiocco Gelido"] = {
169847,
169848,
169850,
},
["Ritrovamento Oggetti"] = {
169853,
},
["Infezione di Spore"] = {
169854,
1280873,
1280874,
1280877,
},
["Oggetti degli Sha'tar"] = {
169855,
175616,
},
["Spore Fluttuanti"] = {
169856,
169877,
},
["Evocazione: Dottor Hadley Ricard"] = {
169857,
},
["Evocazione: Sporoidi"] = {
169864,
},
["Indebolimento da Trasformazione"] = {
169869,
},
["Dark Void Aura"] = {
169870,
},
["Evocazione: Cetriolino"] = {
169875,
},
["Cosmetic Void Omni"] = {
169882,
},
["Evoluzione Spore"] = {
169885,
169886,
169887,
169888,
169889,
169890,
169891,
},
["Occhio Onnisciente"] = {
169902,
185295,
},
["Annihilation Barricade Alliance"] = {
169904,
},
["Annihilation Barricade Garrosh Alliance"] = {
169907,
},
["Annihilation Tower A Alliance"] = {
169908,
},
["Annihilation Tower B Alliance"] = {
169909,
},
["Annihilation Tower D Alliance"] = {
169910,
},
["Demolisher Volley Alliance Cosmetic"] = {
169911,
169912,
},
["We Will Protect You! Alliance"] = {
169914,
},
["Vilcontusione"] = {
169917,
169918,
169919,
171236,
171237,
171238,
184334,
187994,
187995,
194979,
205090,
218620,
241189,
1216947,
},
["Cancello Finale dell'Alleanza"] = {
169921,
},
["Introduzione Garrosh Alleanza"] = {
169922,
},
["Possesso Carne"] = {
169927,
253985,
},
["Override Interact Radius - 10 Yards"] = {
169928,
},
["Spazzata Sgraziata"] = {
169929,
169930,
277482,
},
["Spawn Tectus Shards"] = {
169931,
},
["Raggruppamento Alleanza"] = {
169934,
},
["Difensore Mutato"] = {
169935,
},
["Bastone di Oru'kai"] = {
169936,
169944,
},
["Stordimento Yrel"] = {
169937,
},
["Ping Alliance Heroes"] = {
169938,
},
["Ping Yrel Finale"] = {
169939,
},
["Rimozione Fasi"] = {
169940,
},
["Ping Yrel"] = {
169941,
},
["Flusso Vile"] = {
169943,
},
["Espansione Fungina"] = {
169945,
},
["Garrison - Attack - Ambient Light - Primals"] = {
169948,
},
["Highmaul Raid - Earth Fury - Spawn Dust Cloud"] = {
169949,
},
["Scene: Exterminator Lemmy Runs Off"] = {
169950,
},
["Evocazione: Penny"] = {
169953,
172890,
},
["Possesso Piuma"] = {
169954,
1263599,
},
["Evocazione: Cervello Fungino"] = {
169955,
},
["Anchorite's Rise Kill Credit"] = {
169956,
169957,
169959,
169960,
169961,
},
["Munizioni dell'Orda di Ferro"] = {
169964,
},
["Distruzione Baccello di Polline"] = {
169965,
},
["Estrazione Temporale"] = {
169970,
},
["Interruzione Bersaglio Incanto del Tempo"] = {
169973,
},
["Entrata Trivella"] = {
169974,
169975,
169983,
170105,
170110,
176639,
176641,
279750,
280906,
280907,
280908,
280909,
280910,
280911,
280912,
280913,
280914,
280915,
280916,
280917,
280918,
280919,
280920,
280921,
280922,
280923,
280924,
281049,
281586,
281698,
288150,
398460,
438396,
438397,
438398,
438399,
438400,
438401,
438402,
438403,
438404,
438405,
438406,
470848,
470850,
1281026,
},
["Forza dell'Alleanza"] = {
169976,
},
["Evocazione: Guardiani dell'Alleanza"] = {
169979,
169980,
169982,
169984,
169985,
169986,
169988,
},
["Seguace: Ammiraglio Taylor"] = {
169987,
169991,
},
["Interruzione Lancio Incanto del Tempo"] = {
169990,
},
["Anomalia del Tempo di Oru'kai"] = {
169996,
},
["Garrison - Attack - Primals - Mutated Defender Start"] = {
169999,
},
["Cosmetic Ice Thrower"] = {
170002,
},
["Evocazione: Lok'lub"] = {
170004,
170005,
170006,
},
["Cosmetic Frozen Wolves"] = {
170008,
},
["Prigioniero"] = {
170010,
252803,
253048,
259703,
272512,
316908,
325639,
325699,
325704,
413100,
1225297,
},
["Cristallo d'Anima"] = {
170011,
171966,
},
["Consumo Frutta"] = {
170013,
1285000,
},
["Polline di Brillabulbi"] = {
170016,
170017,
170018,
170348,
170349,
},
["Gorgrond - Vine Obstacle - A - Force Cast on Vehicle"] = {
170026,
},
["Evocazione: Duna"] = {
170031,
},
["Bocciolo del Leone d'Oro"] = {
170033,
170043,
170075,
},
["Fuga di Filark"] = {
170034,
},
["Raggio del Globo del Rituale del Sangue"] = {
170044,
187398,
},
["Garrison - Attack - Primals - Mutated Defender Dies"] = {
170045,
},
["TEST Logging (NEW VISUAL)"] = {
170048,
},
["Azuka"] = {
170050,
170056,
},
["Evocazione: Glirin"] = {
170051,
172892,
},
["Dinamite Interstiziale"] = {
170055,
},
["Horde 01 Currency Turn-in Everything"] = {
170057,
},
["Override Interact Radius - 7 Yards"] = {
170060,
},
["Carica Infuocata"] = {
170061,
170063,
170067,
170068,
171037,
171038,
171040,
174873,
174874,
174875,
174876,
},
["Override Interact Radius - 6 Yards"] = {
170064,
227273,
},
["Override Interact Radius - 8 Yards"] = {
170065,
},
["Override Interact Radius - 9 Yards"] = {
170066,
},
["Canalizzazione Runa"] = {
170070,
170071,
170072,
170073,
184862,
209164,
216329,
216473,
216475,
216849,
216850,
216851,
216852,
216856,
217911,
217913,
217914,
},
["Runa d'Incarcerazione nella Fortezza Violacea"] = {
170076,
},
["Evocazione: Ceppo"] = {
170079,
258413,
},
["Polline dell'Orchidea Infuocata"] = {
170083,
170084,
170085,
},
["Conoscenza a Prova di Tempo"] = {
170086,
},
["Effetto Statua"] = {
170087,
186895,
187967,
1280251,
},
["Durn Chain Right"] = {
170088,
171392,
},
["General Trigger 5"] = {
170089,
258642,
321879,
},
["Force Summoner to Trigger Event"] = {
170090,
},
["Durn Chain Released"] = {
170093,
},
["Evocazione: Kimzee"] = {
170096,
},
["Corsa di Contrabbando!"] = {
170097,
170108,
},
["Evocazione: Hotrod"] = {
170100,
},
["Kimzee Transition"] = {
170101,
},
["Scettro di Oru'kai"] = {
170103,
170106,
},
["Anomalia del Gelo di Oru'kai"] = {
170104,
},
["Durn Chain Left"] = {
170112,
},
["Screen Effect Test - For Tina"] = {
170113,
},
["Invisible Targetting Aura"] = {
170115,
},
["Durn Crushes Orcs"] = {
170130,
},
["Pera dei Draenei"] = {
170131,
},
["Enforce LOD 1"] = {
170133,
},
["Enforce LOD 2"] = {
170134,
},
["Polvere di Gemma"] = {
170140,
},
["Duna Tracking Aura"] = {
170142,
},
["Olio di Lamaoscura"] = {
170145,
},
["Generic - Scale NPC by -50%"] = {
170147,
},
["Interruzione Lancio Incanto del Gelo"] = {
170149,
},
["Boulder Breaking Anim"] = {
170151,
172371,
},
["Esplosione di Lamaoscura"] = {
170152,
},
["Melma Antilava"] = {
170153,
},
["Durn Root"] = {
170154,
},
["Canalizzazione di Ghiaccio"] = {
170157,
348147,
348148,
351837,
351838,
352843,
354476,
354573,
354574,
355060,
},
["Nutrimento Lupi del Vuoto"] = {
170158,
170168,
},
["Leccata"] = {
170159,
256350,
259235,
367322,
367339,
411409,
444946,
},
["Duna Returns to Father"] = {
170160,
},
["Colonia di Spore"] = {
170165,
170166,
170172,
},
["Despawn Duna"] = {
170167,
},
["Antico Pietrificato"] = {
170169,
},
["Pronto a Segare"] = {
170174,
},
["Canalizzazione Frantumazione"] = {
170175,
},
["Ombre Avvolgenti"] = {
170178,
238104,
266216,
298097,
414003,
457902,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 3 Intro] Primals"] = {
170179,
},
["Conoscenza in Ambienti Gelidi"] = {
170184,
},
["Controllore Mira Mortale"] = {
170186,
},
["Turbine Squarciante"] = {
170196,
217235,
251936,
256476,
260025,
273622,
275011,
1223077,
},
["Summon Khadgar - Ring Upgrade"] = {
170197,
170589,
},
["Vicinanza al Santuario"] = {
170198,
},
["Patto Commerciale"] = {
170200,
},
["Affondo Tetro"] = {
170201,
},
["Aura del Gelo di Oru'kai"] = {
170203,
},
["Dardo di Gelo di Oru'kai"] = {
170209,
},
["Cancel Shadow Sight"] = {
170210,
},
["Dardo Arcano di Oru'kai"] = {
170212,
},
["Aura del Tempo di Oru'kai"] = {
170213,
},
["Imposizione d'Ombra"] = {
170215,
},
["Disintegrazione Taglialegna"] = {
170217,
},
["Oscurità Dilagante"] = {
170218,
170220,
170415,
170420,
},
["Khadgar is Recovering"] = {
170219,
},
["Frammento Elementale"] = {
170221,
},
["Traccia: Leggende di Azeroth"] = {
170229,
},
["Garrison - Attack - Gronnling Intro Sound"] = {
170231,
},
["Traccia: La Legione Infuocata"] = {
170232,
},
["Traccia: L'ira del Re dei Lich"] = {
170233,
},
["Traccia: La Devastazione"] = {
170234,
},
["Traccia: Cuore di Pandaria"] = {
170257,
},
["Traccia: Mondi assediati"] = {
170264,
},
["Traccia: Roccavento"] = {
170265,
},
["Traccia: Mare aperto"] = {
170266,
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
177399,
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
234155,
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
["Mucca Pigmea (G4BC)"] = {
170284,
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
["Mucca Pigmea (BSG)"] = {
170290,
},
["Alardente"] = {
170291,
},
["Segacieli"] = {
170292,
},
["Garrison - Attack - Gronnling Intro Sound 0"] = {
170294,
},
["Sfasato"] = {
170295,
170298,
1264638,
1266108,
1278250,
},
["Creazione Stereo"] = {
170296,
},
["Doppio Urto"] = {
170299,
},
["Urto Ceppo"] = {
170300,
170302,
},
["Void Phase Screen Effect"] = {
170304,
},
["Fossilegno il Pietrificato"] = {
170309,
},
["Munizioni"] = {
170310,
},
["Conversazione con Yrel"] = {
170315,
176838,
178710,
},
["Saw Grommash"] = {
170316,
},
["Impatto Infernale"] = {
170317,
170318,
170350,
170351,
180954,
185293,
223394,
},
["Decadimento Accelerato"] = {
170319,
},
["Infection Cure Dummy"] = {
170321,
},
["+5 Munizioni!"] = {
170323,
172874,
},
["+15 Munizioni!"] = {
170324,
},
["Horde 02 Currency Turn-in Everything"] = {
170326,
265113,
},
["Horde 03 Currency Turn-in Everything"] = {
170327,
},
["Horde 04 Currency Turn-in Everything"] = {
170328,
},
["Gorgrond - Mill Treasure Barrier - A - Riding Shredder Check"] = {
170329,
},
["Alliance 01 Currency Turn-in Everything"] = {
170330,
},
["Alliance 02 Currency Turn-in Everything"] = {
170331,
},
["Alliance 03 Currency Turn-in Everything"] = {
170332,
},
["Alliance 04 Currency Turn-in Everything"] = {
170333,
},
["Gorgrond - Mill Treasure Barrier - B2 - Summon Quickie Shredder"] = {
170334,
},
["Collare di Pipistrello"] = {
170335,
},
["Evocazione: Loruk (Gorgrond)"] = {
170338,
},
["Evocazione: Autuk (Nagrand)"] = {
170339,
},
["Evocazione: Hanuk (Guglie)"] = {
170340,
},
["Evocazione: Kuruk (Torvaluna)"] = {
170341,
},
["Alliance 00 Currency Turn-in Everything"] = {
170342,
},
["Horde 00 Currency Turn-in Everything"] = {
170343,
},
["Maschera dei Teschio Ridente"] = {
170345,
},
["Martellaccio Bottino"] = {
170346,
},
["Segugio del Nucleo"] = {
170347,
},
["Nulla Consumante"] = {
170353,
},
["Evocazione: Protettore Minerale"] = {
170356,
185498,
185776,
},
["Lancio Crudele"] = {
170367,
},
["Femore dell'Improbabilità"] = {
170368,
},
["Turbine di Rovi"] = {
170369,
},
["Rabbia Terrestre"] = {
170374,
170377,
170379,
391632,
451837,
},
["Combattimento con Chakram"] = {
170378,
},
["[DND]Raise Alchemy Skill"] = {
170380,
},
["Evocazione: Rakthoth"] = {
170382,
},
["Ascesa della Flora"] = {
170383,
},
["Forcecast Summon Ore Protector"] = {
170384,
},
["Ricarica Teletrasporto"] = {
170385,
},
["Engineering TP Aura - Quest Completed - TP Activated"] = {
170386,
},
["Baby Bird: Completion Event"] = {
170387,
},
["Evocazione: Sporoide Scagliaspine di Vallombra"] = {
170388,
},
["Evocazione: Sporoide Sputatore di Vallombra"] = {
170391,
},
["Trasfusione d'Anima"] = {
170394,
170396,
175688,
175690,
175691,
},
["Preda di Solka"] = {
170395,
},
["Adattamento Rapido"] = {
170397,
182073,
},
["Carillon di Kowalski"] = {
170398,
170410,
},
["Diamonds Are Forever Quest Credit"] = {
170399,
},
["Trascinamento Viticcio"] = {
170400,
170404,
371037,
},
["Catene d'Anima"] = {
170402,
321005,
321006,
321010,
321952,
},
["Pozione della Salute di Ashran"] = {
170403,
},
["Invocasangue di Marak"] = {
170405,
},
["Corriere Razzo Personale"] = {
170406,
},
["Item - Mage T17 Frost 4P Proc Driver"] = {
170408,
},
["Soffio di Spore"] = {
170411,
},
["Esplosione Capsula"] = {
170412,
},
["Totem Infetto"] = {
170414,
170416,
170417,
170426,
174845,
},
["Taglio Malvagio"] = {
170418,
225222,
344226,
},
["Durotan Conversation"] = {
170419,
},
["Coperto di Spore"] = {
170421,
187488,
248517,
},
["Completo da Albero Assassino"] = {
170425,
},
["Stivale di Ogre"] = {
170433,
170450,
},
["Gelo di Oru'kai"] = {
170434,
},
["Cutting Loose"] = {
170436,
},
["Creazione Scheggia Luminosa"] = {
170440,
},
["Pilone d'Argonite"] = {
170441,
},
["Creazione Cristallo Temporale"] = {
170443,
},
["Anello di Fumo"] = {
170445,
172847,
419731,
419829,
},
["Rotolo di Vapore"] = {
170448,
170449,
170464,
170475,
170483,
172351,
},
["Reclutamento Linfy"] = {
170451,
},
["Flauto di LeBlanc"] = {
170453,
178408,
},
["Frantumazione Argonite"] = {
170454,
},
["Illusione Albero di Talador"] = {
170455,
},
["Spazzata Goffa"] = {
170456,
},
["Cristallo d'Argonite"] = {
170461,
170462,
},
["Taglio Cremisi"] = {
170465,
190133,
},
["And Justice for Thrall: Summon Warsong Hit Arrow"] = {
170467,
},
["Taglio Spettrale"] = {
170468,
189288,
1255570,
1255577,
1262577,
},
["Combinazione Rune Elementali"] = {
170470,
},
["And Justice for Thrall: Warsong Hit Arrow 01"] = {
170471,
},
["Effetto Schermo Elisir delle Ombre"] = {
170472,
},
["And Justice for Thrall: Warsong Hit Arrow 02"] = {
170473,
},
["Garrison - Attack - Damage Building"] = {
170476,
},
["Turbine Entropico"] = {
170480,
312831,
312832,
312836,
},
["And Justice for Thrall: Warsong Miss Arrow"] = {
170492,
},
["Vincolo Onorifico"] = {
170493,
},
["Fiala della Conquista"] = {
170494,
},
["Frustino Rapido"] = {
170495,
},
["Granata a Grappolo"] = {
170496,
170497,
170498,
},
["Evocazione: Alexi Barov"] = {
170502,
},
["Evocazione: Weldon Barov"] = {
170503,
},
["Spora Rimbalzante"] = {
170504,
170507,
170508,
170510,
342069,
},
["Guarnigione: Serraglio"] = {
170506,
},
["And Justice for Thrall: Summon Warsong Miss Arrow"] = {
170513,
},
["Foschia Nociva"] = {
170515,
170519,
342109,
342110,
},
["Barov Dummy Visual"] = {
170516,
},
["Visori a Raggi X Fragili"] = {
170522,
},
["Spirito Ferino della Furia del Vento"] = {
170523,
},
["Visione a Raggi X"] = {
170524,
170525,
177609,
},
["Lancio N.U.C.U.L.A.R.E."] = {
170526,
466882,
},
["Kill Credit - Grom'kar Dispatch"] = {
170527,
},
["Esplosione N.U.C.U.L.A.R.E."] = {
170529,
466892,
466957,
},
["Pozione Turbinante di Ashran"] = {
170530,
},
["Evocazione: Protettore Erba del Gelo"] = {
170531,
},
["Abilità di Ashran"] = {
170532,
170535,
170536,
170537,
170538,
},
["Creature - Fail 95"] = {
170534,
},
["Evocazione: Protettore Erba del Fuoco"] = {
170539,
},
["Forcecast Summon Fireweed Herb Protector"] = {
170540,
},
["Evocazione: Protettore Stellaria"] = {
170541,
},
["Forcecast Summon Starflower Herb Protector"] = {
170542,
},
["Evocazione: Protettore Orchidea di Talador"] = {
170543,
},
["Forcecast Summon Talador Orchid Herb Protector"] = {
170544,
},
["Evocazione: Protettore Acchiappamosche di Gorgrond"] = {
170545,
},
["Forcecast Summon Gorgond Flytrap Herb Protector"] = {
170546,
},
["Evocazione: Protettore Fogliaspina di Nagrand"] = {
170547,
},
["Forcecast Summon Nagrand Arrowbloom Herb Protector"] = {
170548,
},
["Seguace: Alexi Barov"] = {
170550,
},
["Seguace: Weldon Barov"] = {
170551,
},
["Creazione Rame"] = {
170552,
},
["Siero Raffinato di Krixel"] = {
170553,
170554,
},
["Bengala di Penny"] = {
170555,
},
["Ombre Fluenti"] = {
170558,
},
["Batteria d'Anima"] = {
170559,
170561,
170576,
},
["Trigger Creature Special 5 Sec"] = {
170560,
},
["Play Scene - Cosmetic Rylak"] = {
170562,
},
["Demi"] = {
170563,
170564,
},
["Spazzata ad Arco"] = {
170565,
},
["Calcio all'Uovo"] = {
170568,
170570,
},
["Colpo d'Uovo"] = {
170569,
203253,
},
["Richiamo Roccioso"] = {
170577,
170603,
170606,
},
["Ombre Furiose"] = {
170578,
},
["Barriera Oscura"] = {
170580,
365890,
445013,
472504,
472505,
},
["Feign Death (No Fall)"] = {
170581,
},
["Ventaglio di Lame Potenziato"] = {
170582,
},
["Play Penny Scene"] = {
170583,
},
["Splendore Rapido"] = {
170584,
},
["Maelstrom"] = {
170585,
170586,
170587,
170588,
187828,
255832,
255834,
255837,
299785,
343725,
},
["Bengala S.O.S."] = {
170591,
170593,
170613,
170649,
226748,
285052,
},
["Postura da Maestro"] = {
170595,
},
["Evocazione: Altauur"] = {
170600,
},
["Richiamo Taglialegna"] = {
170601,
},
["Contusione Pesante"] = {
170607,
357096,
429108,
429180,
},
["Summon Khadgar - Garona Scene"] = {
170609,
},
["Evocazione: Alexi Barov e Popolani"] = {
170611,
},
["Summon Peons/Lumberjacks Master"] = {
170612,
},
["Disertore di Mascotte"] = {
170616,
},
["Consumo del Vuoto"] = {
170617,
177307,
209315,
209874,
243212,
250790,
276767,
283799,
284890,
306645,
1227351,
1231327,
1245068,
1255168,
},
["Stretta Malefica"] = {
170619,
235155,
1261149,
1261153,
1279659,
},
["Reduction in Force Area Trigger"] = {
170623,
},
["Ruggito Ululante"] = {
170625,
},
["Garrison - Attack - Shadowmoon - Summoning Circle 1"] = {
170626,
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
["Anime Strillanti"] = {
170633,
},
["0Garrison - Attack - Shadowmoon - Building Void Vortex"] = {
170634,
},
["Trascinamento Corpo"] = {
170638,
},
["Penny Quests Complete"] = {
170641,
},
["Glirin Quests Complete"] = {
170642,
},
["Cacciatore di Teste"] = {
170644,
170645,
212359,
411929,
411930,
},
["Sgretolamento"] = {
170648,
},
["Globo del Vuoto"] = {
170657,
170660,
216455,
216479,
250955,
264902,
264904,
264908,
273467,
273502,
275685,
305524,
314202,
314296,
434950,
448138,
1220602,
1236783,
1236786,
1236787,
1252428,
},
["Generic - Small Cammera Shake on Cast (Players only - 150 yard radius)"] = {
170662,
},
["Apparizione Goren"] = {
170670,
170671,
172678,
},
["Lancio Asce"] = {
170673,
},
["Danni Famiglio"] = {
170676,
1284992,
},
["Raffica Incatenata"] = {
170679,
170680,
171041,
173043,
},
["Gorgrond - Vine Obstacle - A - Riding Shredder Check"] = {
170688,
},
["Cosmetic - Earth Dustcloud State"] = {
170690,
},
["Play Anim Kit Mill Treasure Obstacle"] = {
170692,
},
["Creazione Produzione di Erbalismo"] = {
170693,
178655,
},
["Creazione Produzione di Estrazione"] = {
170696,
178656,
},
["Cristallo di Taladite"] = {
170700,
170832,
},
["Ricristallizzatore di Taladite"] = {
170701,
173016,
178351,
178381,
178382,
178383,
},
["Taladite dell'Amplificazione"] = {
170702,
},
["Taladite dell'Amplificazione Superiore"] = {
170703,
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
170722,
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
170728,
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
170733,
219866,
246711,
281376,
},
["Attivazione Robobombe"] = {
170736,
170737,
170739,
},
["Attivazione Robobomba"] = {
170745,
},
["Entropia Oscura"] = {
170746,
170747,
170748,
170749,
},
["Vuoto Avvolgente"] = {
170752,
339971,
405933,
405934,
1246230,
},
["Ombre Endemiche"] = {
170753,
170754,
170765,
170766,
},
["Camuffamento da Strisciatore del Magma"] = {
170755,
},
["Soffio delle Ombre"] = {
170757,
219960,
219961,
221249,
221251,
},
["Istruttore dei Famigli"] = {
170758,
},
["Attivatore Uovo di Goren"] = {
170760,
},
["Necrosi"] = {
170761,
207346,
216974,
337982,
338085,
360618,
},
["Morso Necrotico"] = {
170762,
172720,
172723,
},
["Abandon Quest - Dirty Rats (Darktide Roost)"] = {
170768,
},
["Consumo Tonico"] = {
170770,
},
["Swarmleaf Visual"] = {
170771,
},
["Syd il Calamaro"] = {
170774,
},
["Essenza Distillata"] = {
170776,
},
["Simbolo del Vuoto"] = {
170781,
170782,
170783,
170813,
170854,
},
["Sganciamento Raffica"] = {
170786,
},
["Anello delle Promesse Infrante"] = {
170788,
},
["Shadowbark Visual"] = {
170789,
},
["Teletrasporto: Valle di Torvaluna"] = {
170790,
171595,
},
["Guarigione Bersaglio Ferito"] = {
170791,
},
["Copia Essenza"] = {
170793,
170795,
},
["Essenza Copiata"] = {
170797,
},
["Item - Monk WoD PvP Mistweaver 2P Bonus"] = {
170799,
},
["Abandon Quest Rylak Rescue (Darktide Roost)"] = {
170805,
},
["Protezione di Chi-Ji"] = {
170808,
},
["Liberazione Esiliato Arakkoa"] = {
170810,
},
["Pozza di Pestilenza"] = {
170811,
170812,
170867,
170868,
},
["Portatore dello Stendardo dell'Orda di Ferro"] = {
170814,
},
["Evocazione: Anelli"] = {
170815,
170817,
203742,
420498,
},
["Vicinanza di Taglierino"] = {
170816,
},
["Vento"] = {
170818,
219113,
220515,
250683,
316460,
385446,
1300930,
},
["Dummy Aura - Hide Rylak - Quest \"A Good Death\""] = {
170822,
},
["Anello Fiammeggiante"] = {
170823,
},
["Cancel Dummy Aura - Dummy Aura - Hide Rylak - Quest \"A Good Death\""] = {
170829,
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
["Estrazione Acqua"] = {
170840,
170849,
},
["Push Action Set to Self"] = {
170841,
},
["Disidratato"] = {
170842,
},
["Essiccato"] = {
170843,
228105,
},
["Item - Druid WoD PvP Feral 2P Bonus"] = {
170848,
},
["Bacio Geloso"] = {
170852,
},
["Item - Druid WoD PvP Restoration 2P Bonus"] = {
170853,
},
["Item - Paladin WoD PvP Holy 2P Bonus"] = {
170860,
},
["Morte di Dessicus"] = {
170861,
},
["10 Ring Win Spell"] = {
170862,
},
["25 Ring Win Spell"] = {
170863,
},
["50 Ring Win Spell"] = {
170864,
},
["Adrian Throw Boulder Test Copy"] = {
170865,
},
["Ali Fiammeggianti"] = {
170869,
409352,
409358,
409363,
},
["Eruzione d'Acqua"] = {
170872,
270814,
},
["Dardo Marcio"] = {
170873,
269897,
273514,
339934,
414945,
1221970,
},
["Grasso Incendiario"] = {
170875,
170876,
},
["Item - Rogue WoD PvP Subtlety 4P Bonus"] = {
170877,
},
["Soffio del Vuoto"] = {
170878,
215797,
215798,
312591,
401448,
401449,
407823,
1231468,
1231470,
1241864,
1241880,
1242353,
1242376,
1242814,
1242816,
1242819,
1242820,
1242821,
1243775,
1243850,
1243853,
1256762,
1256855,
1257607,
1257629,
1259921,
1259923,
1283430,
1286266,
},
["Scambio d'Ombra"] = {
170879,
308575,
334973,
334975,
335269,
},
["Sangue Freddo"] = {
170882,
182304,
213981,
213983,
316449,
456330,
1264297,
},
["Item - Rogue WoD PvP Assassination 4P Bonus"] = {
170883,
},
["Item - Hunter WoD PvP Marksmanship 4P Bonus"] = {
170884,
},
["+4 Competenza in Pesca"] = {
170885,
},
["Lenza Fortunata di Rook"] = {
170886,
},
["Offerta Anima"] = {
170887,
},
["Fauci Selvagge"] = {
170889,
170890,
170891,
},
["Pietra dell'Occultista Ango'rosh"] = {
170895,
},
["Potenziamento di Pietra"] = {
170896,
170897,
},
["2H Melee Swing"] = {
170899,
},
["Cibo e Bevande"] = {
170906,
192002,
225743,
251232,
257427,
257428,
262862,
272819,
279739,
297098,
308429,
308433,
318086,
327786,
340109,
360640,
369166,
396921,
452389,
455961,
458739,
460938,
462177,
462179,
470284,
470480,
471335,
1232065,
1269916,
1269917,
1284472,
1284501,
1286537,
1290927,
1290928,
1291849,
1291850,
1291851,
1291852,
1291853,
1291854,
1291855,
1291856,
1291857,
1291858,
1291859,
1291860,
1291940,
1291941,
1291942,
1291943,
1291944,
1291945,
1291946,
},
["Pasto Delizioso di Talador"] = {
170908,
},
["Flight from Outpost to Pinchwhistle Gearworks"] = {
170911,
170912,
},
["Death Cosmetic"] = {
170929,
276274,
},
["Death Cosmetic Buff"] = {
170930,
},
["Completamente Avvolto"] = {
170932,
246387,
},
["Radiosità Rigenerante"] = {
170934,
171052,
171053,
171055,
},
["Veleno di Talador"] = {
170935,
170936,
},
["Latte di Saberon"] = {
170937,
},
["Evocazione: Khadgar (Difensore)"] = {
170938,
},
["Evocazione: Cromie (Guaritore)"] = {
170939,
},
["Fight Master Aura - DPS"] = {
170940,
},
["Rimozione Creature"] = {
170941,
},
["Ruzzolamento"] = {
170942,
170947,
256852,
},
["Distruzione Pietra Rituale"] = {
170943,
171449,
},
["Trasformazione in Effige dell'Illusione"] = {
170944,
},
["Evocazione: Raastok"] = {
170945,
},
["Richiamo dei Viaggiatori nel Tempo"] = {
170946,
},
["Kairoz is Summoned Animation"] = {
170951,
},
["Ping Cutter"] = {
170959,
},
["Tempo Alleato"] = {
170962,
},
["Ira"] = {
170963,
275045,
277920,
281506,
281692,
282116,
288497,
290785,
291450,
291451,
291452,
291484,
413803,
420347,
420348,
423257,
454795,
454796,
},
["Mandria"] = {
170970,
170976,
},
["Barbaro"] = {
170972,
199148,
280745,
280746,
},
["Rugiada Deformante"] = {
170973,
},
["Pulizia Vittoria"] = {
170977,
},
["Assalti Sonici"] = {
170983,
170984,
},
["Sethe"] = {
170985,
170986,
},
["Evocazione: Cromie (Assaltatore)"] = {
170987,
},
["Evocazione: Khadgar (Assalitore)"] = {
170988,
},
["Fight Master Aura - HEALS"] = {
170989,
},
["Fight Master Aura - TANK"] = {
170990,
},
["Tempo Guaritore"] = {
170994,
171004,
},
["Cucitura Temporale"] = {
171001,
171003,
},
["General Trigger 6"] = {
171007,
179206,
179396,
259270,
},
["Force Summoner to Trigger Event 6"] = {
171008,
},
["Crescita Maligna"] = {
171009,
171010,
274576,
274577,
274582,
274664,
322304,
1322739,
1322745,
1322788,
1323021,
1323041,
},
["Presenza Ardente"] = {
171011,
171012,
417806,
418974,
418978,
418985,
423463,
1297064,
1297065,
1305901,
1305902,
},
["Crescita Invigorente"] = {
171013,
171016,
},
["Stato Razzomobile Rotta"] = {
171015,
},
["Armatura dell'Arcimago"] = {
171019,
},
["Frantumazione Fungina"] = {
171020,
},
["Brucia Magia"] = {
171021,
},
["Ruggito Vigoroso"] = {
171022,
235748,
270628,
273074,
340816,
377347,
392435,
416868,
416870,
1255385,
},
["Splendore Magico"] = {
171023,
},
["Fiammata Fatua Ardente"] = {
171030,
},
["Pulizia Fuga"] = {
171035,
},
["Urlo di Guerra di Ferro"] = {
171036,
173042,
},
["Raffica Ripulitrice"] = {
171039,
},
["Affondo Impalante"] = {
171047,
},
["Update Phase Shift and Interactions"] = {
171048,
240879,
240882,
264261,
},
["Pet Battles - Blessed Hammer"] = {
171050,
},
["Divoramento Vuoto"] = {
171057,
450801,
1236689,
1236690,
1236991,
},
["Implosione del Vuoto"] = {
171059,
},
["Colpo di Calore"] = {
171063,
311362,
311364,
357194,
371955,
},
["Richiamo Abissale"] = {
171064,
},
["Aura di Immolazione Vile"] = {
171067,
171328,
},
["Scudo Entropico"] = {
171070,
},
["Fuoco d'Artificio a Spirale"] = {
171074,
171083,
171100,
171101,
},
["Cancel Entropic Shield"] = {
171075,
},
["Svaporamento"] = {
171078,
},
["Resuscita Mascotte Migliorato"] = {
171081,
},
["Fusione del Vuoto"] = {
171088,
171089,
171091,
242538,
},
["Clear"] = {
171097,
174178,
180956,
180971,
180972,
180973,
180974,
},
["Fuoco Nero"] = {
171103,
},
["Reverse Cast Copy Threat List to Target"] = {
171108,
233140,
},
["Item - Shaman WoD PvP Elemental 2P Bonus"] = {
171109,
},
["Calore Ardente"] = {
171112,
228225,
},
["Garrison - Attack - Shadowmoon - Summon Circle Beam"] = {
171113,
174808,
},
["Cucciolo di Struzzo Rosa"] = {
171118,
},
["Suono Trappole per Ogre"] = {
171119,
},
["Add Attack Aura"] = {
171120,
},
["Item - Shaman WoD PvP Enhancement 4P Bonus"] = {
171121,
},
["Item - Priest WoD PvP Discipline 2P Bonus"] = {
171124,
},
["Percorso Trasporto per Gorgrond"] = {
171127,
},
["Duna & Haephest Conversation"] = {
171128,
},
["Garrison - Attack - Shadowmoon - Summoning Circle Despawn (cosmetic)"] = {
171129,
},
["Lancia Scheggiata"] = {
171132,
},
["Saldatore Elementale"] = {
171133,
},
["Garrison - Attack - Shadowmoon - Summoning Circle Spawn In"] = {
171137,
},
["Blocco d'Ombra"] = {
171138,
171139,
171140,
},
["Item - Priest WoD PvP Discipline 4P Bonus"] = {
171141,
},
["Item - Priest WoD PvP Holy4P Bonus"] = {
171142,
},
["Cieli Vuoti"] = {
171143,
171144,
171145,
},
["Item - Priest WoD PvP Shadow 2P Bonus"] = {
171146,
},
["Garrison - Attack - Shadowmoon - Void attacking Structure"] = {
171147,
},
["Vilveleno di Garona"] = {
171149,
176091,
},
["Item - Priest WoD PvP Shadow 4P Bonus"] = {
171151,
},
["Item - Priest WoD PvP Holy 2P Bonus"] = {
171158,
},
["Viticci Devastanti"] = {
171159,
},
["Evocazione: Weldon Barov e Popolani"] = {
171160,
},
["Focus Sacro"] = {
171162,
},
["Slitta di Legno Rosso"] = {
171164,
192060,
},
["Incandescenza Indebolente"] = {
171166,
171168,
},
["Item - Mage WoD PvP Fire 4P Bonus"] = {
171169,
},
["Inferno di Fuoco"] = {
171170,
205026,
378963,
425153,
},
["Braci Immolanti"] = {
171171,
171174,
171177,
171179,
171181,
},
["Antidoto al Veleno"] = {
171173,
},
["Fulminatore Giocattolo"] = {
171182,
171184,
},
["Garrison - Attack - Shadowmoon - Summoning Circle Controller"] = {
171188,
},
["Garrison - Attack - Shadowmoon - Summon Circle - Despawn Nearby Nodes"] = {
171190,
},
["Fanghiglia Tossica Distrutta"] = {
171191,
},
["Seguace: Vincolatrice d'Anime Tuulani"] = {
171192,
},
["Inferno Assoluto"] = {
171194,
171196,
},
["Engineering TP Aura - Flavor - Player Left Elodor"] = {
171195,
},
["Maledizione Malvagia"] = {
171197,
171486,
171488,
},
["Braci Intensificate"] = {
171200,
},
["Seguace: Aeda Albaluce"] = {
171202,
},
["Garrison - Attack - Shadowmoon - Summoning Circle Spawn Aura"] = {
171203,
},
["Rimozione Pelle"] = {
171204,
},
["Caricamento Cassa"] = {
171209,
},
["Seguace: Difensore Illona"] = {
171221,
},
["Bouquet Primaverile Mistico"] = {
171222,
},
["Portal Effect: Shattered Landing, Horde"] = {
171229,
},
["Evocazione: Kenos"] = {
171230,
},
["Pergamena dei Racconti"] = {
171234,
},
["Garrison - Shadowmoon - Spawn Skeleton 1"] = {
171235,
},
["[DND] Embedded Gold Icon"] = {
171242,
},
["Seguace: Ahm"] = {
171244,
},
["Pergamena dell'Invisibilità"] = {
171245,
255878,
},
["Pergamena del Portale Cittadino"] = {
171247,
259731,
270819,
278212,
299697,
299699,
302809,
302810,
1263901,
},
["Portal Effect: Shattered Beachhead, Alliance"] = {
171248,
},
["Pergamena della Difesa"] = {
171249,
},
["Pergamena della Velocità"] = {
171250,
},
["Garrison - Attack - Shadowmoon - Summon Building Damaged Tracker"] = {
171251,
},
["Launch Daily Max-Level Choice"] = {
171252,
172141,
},
["Tracking Quest - Frostfire Bloodmaul Compound"] = {
171254,
171312,
},
["Tracking Quest - Shadowmoon Darktide Roost"] = {
171255,
171318,
},
["Launch Choice: Frostfire Bloodmaul vs. Shadowmoon Rylak"] = {
171257,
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
["Essenza Bruciata Superiore"] = {
171287,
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
["Tracking Quest - Frostfire Iron Siegeworks"] = {
171294,
171313,
},
["Tracking Quest - Frostfire Magnarok"] = {
171295,
171314,
},
["Tracking Quest - Shadowmoon Sanctum of Othaar"] = {
171296,
171319,
},
["Tracking Quest - Gorgrond Primal Forest"] = {
171297,
171315,
},
["Tracking Quest - Nagrand Broken Precipice"] = {
171298,
171316,
},
["Tracking Quest - Nagrand Sunspring Watchpost"] = {
171299,
171317,
},
["Tracking Quest - Spires Mushroom Swamp"] = {
171300,
171320,
},
["Tracking Quest - Spires Shadowmoon Cliffs"] = {
171301,
171321,
},
["Tracking Quest - Spires Upper Skettis"] = {
171302,
171322,
},
["Tracking Quest - (GROUP) Gorgrond Blackrock Foundry"] = {
171303,
171308,
},
["Tracking Quest - (GROUP) Nagrand Ring of Blood"] = {
171304,
171309,
},
["Tracking Quest - (GROUP) Talador Shattrath City, West"] = {
171305,
171310,
},
["Tracking Quest - (PVP) Ashran"] = {
171306,
171311,
},
["Tracking Quest - Talador Shattrath City, East"] = {
171307,
171323,
},
["Sputo d'Ombra"] = {
171329,
304454,
304456,
304457,
330435,
1231931,
1261180,
},
["Kenos Summon - Cosmetic Vortex"] = {
171330,
},
["Cosmetic - Kenos Summon - MRN"] = {
171337,
},
["Richiamo Peoni"] = {
171338,
},
["Uovo d'Idra"] = {
171339,
265554,
},
["Distruzione Trappola"] = {
171340,
},
["Realtà Distorta"] = {
171342,
174430,
302669,
302670,
403900,
409044,
},
["Negazione"] = {
171343,
195431,
195437,
1318467,
1318468,
1320010,
},
["Instance Bootstrapper"] = {
171344,
},
["Item - Mage WoD PvP Arcane 2P Bonus"] = {
171349,
},
["Item - Mage WoD PvP Arcane 4P Bonus"] = {
171351,
},
["Sentiero Fuso"] = {
171352,
},
["Martellaccio"] = {
171353,
299438,
314611,
},
["Infiammata"] = {
171354,
171430,
215478,
351109,
351110,
417467,
},
["Cured Ride Vehicle"] = {
171356,
},
["Kimzee's Flying Machine - Cured Infected"] = {
171357,
},
["Generic - Anim Replacement Set (Run/Sprint --> Roll)"] = {
171358,
},
["Morso Squarciante"] = {
171359,
171371,
173378,
196064,
263900,
265536,
277075,
285874,
285875,
322965,
365336,
366275,
375475,
387049,
},
["Kimzee's Flying Machine - Cured Infected 2"] = {
171360,
},
["Uovo Dipinto"] = {
171361,
171363,
171376,
},
["Nuvola Sulfurea"] = {
171362,
171364,
},
["Garrison - Attack - Shadowmoon - Summon Circle Controller Beam"] = {
171365,
},
["Prigione Arcana"] = {
171366,
171368,
171369,
171370,
174850,
179809,
229150,
238318,
238320,
238321,
238322,
238323,
398947,
1237728,
},
["Sostituzione Pietra del Ritorno alla Guarnigione"] = {
171367,
},
["Feticcio di Spargisangue"] = {
171374,
},
["Item - Warlock WoD PvP Affliction 2P Bonus"] = {
171377,
},
["Item - Warlock WoD PvP Affliction 4P Bonus"] = {
171379,
},
["Potenziamento Demoniaco"] = {
171380,
172681,
172682,
193396,
253430,
},
["Item - Shaman WoD PvP Restoration 2P Bonus"] = {
171381,
},
["Vigore Spirituale"] = {
171382,
},
["Item - Warlock WoD PvP Destruction 2P Bonus"] = {
171383,
},
["Distruzione Fune"] = {
171387,
171419,
},
["Punt Podling"] = {
171389,
174732,
},
["Cuoio Brunito"] = {
171391,
171713,
},
["Item - Warlock WoD PvP Demonology 2P Bonus"] = {
171393,
174610,
},
["Punta della Fune"] = {
171395,
},
["Fermezza Demoniaca"] = {
171397,
386617,
},
["Chain Myself"] = {
171399,
181963,
182255,
},
["Evocazione: Punta della Fune"] = {
171403,
},
["Item - Warlock WoD PvP Demonology 2P Bonus (Low HP Buff)"] = {
171404,
},
["Pietra Schiacciante"] = {
171405,
171407,
171410,
184062,
184063,
413387,
},
["Item - Druid WoD PvP Guardian 2P Bonus"] = {
171408,
},
["Bomba del Bottino"] = {
171415,
171416,
171417,
171423,
171424,
171426,
171428,
171437,
171439,
},
["Filetto Rifritto in Doppia Panatura"] = {
171421,
},
["Detonazione Ardente"] = {
171425,
244709,
249210,
},
["Item - Paladin WoD PvP Protection 4P Bonus"] = {
171427,
},
["Item - WoD PvP Set Bonus Tank PBAOE Target Finder"] = {
171431,
},
["Garona Teleports Away"] = {
171435,
},
["Protogronn Calcamorte"] = {
171436,
},
["Ali di Kalandrios"] = {
171441,
},
["Morso Fuso"] = {
171444,
},
["Item - Monk WoD PvP Brewmaster 4P Bonus"] = {
171445,
},
["Sea Mine Visual"] = {
171447,
},
["Granata Altamente Esplosiva"] = {
171448,
171451,
172620,
172666,
177123,
177124,
177125,
178296,
178297,
178298,
178299,
},
["Flying Machine Dismount - Rivett"] = {
171450,
},
["Lumber Mill/ Sparring Arena Choice - Choice Change"] = {
171453,
171870,
},
["Cosmetic - Throw Spear"] = {
171455,
183940,
},
["Item - Death Knight WoD PvP Blood 4P Bonus"] = {
171456,
},
["Occhio di Aman'thul"] = {
171458,
206508,
206509,
206516,
206978,
209107,
227081,
227302,
227304,
227310,
227320,
227323,
227378,
227425,
227426,
227427,
227428,
227429,
227430,
227433,
227489,
227494,
227495,
227634,
227694,
227695,
227696,
227698,
227699,
227700,
227701,
227702,
227703,
227704,
227743,
227745,
227749,
227750,
227751,
227752,
227753,
227754,
227755,
227756,
227758,
227759,
227760,
232278,
232751,
232818,
232820,
232821,
232822,
232833,
232848,
232850,
232851,
232853,
},
["Vilcarica"] = {
171459,
171461,
171466,
219294,
232215,
235919,
235920,
},
["Evocazione: Goblin"] = {
171464,
269584,
},
["Raffica di Scaglie"] = {
171467,
171468,
171469,
},
["Costume da \"Alchimista Pazzo\""] = {
171470,
},
["Flying Machine Dismount - Kimzee"] = {
171472,
},
["Svuotamento Cristallo del Vuoto"] = {
171473,
},
["Logging Relearn Master"] = {
171474,
},
["Essenza del Vuoto"] = {
171477,
293454,
293461,
293514,
423686,
423689,
463767,
1233445,
1233475,
1266008,
},
["Item - Hunter WoD PvP Beast Mastery 4P Bonus"] = {
171478,
171481,
171482,
171483,
171484,
174519,
174520,
},
["Costume da \"Piccola Star\""] = {
171479,
},
["Esplosione Mina Marina"] = {
171485,
177814,
},
["Arco Consumante"] = {
171487,
},
["Item - Druid WoD PvP Guardian 4P Bonus"] = {
171489,
},
["Solar Infusion Beam Only"] = {
171490,
},
["Guarigione Selvaggia"] = {
171491,
},
["[UNUSED] Logging Relearn Trigger"] = {
171492,
},
["Flying Machine Dismount - Rescue 1"] = {
171493,
},
["Item - Druid WoD PvP Guardian 4P Bonus Heal Driver"] = {
171494,
},
["Flying Machine Dismount - Rescue 2"] = {
171495,
},
["Solar Infusion Beam w/ Target State"] = {
171497,
},
["Richiamo Spiriti dell'Acqua"] = {
171498,
171499,
},
["Pollo Ruspante"] = {
171500,
},
["Play Client-Side Scene: Bony Xuk vs. Magnaron"] = {
171501,
},
["Salita Scala"] = {
171502,
1263385,
1263386,
},
["Detonazione d'Acqua"] = {
171504,
201293,
},
["Pirate Hat Visual"] = {
171506,
},
["Cosmetic Solar Explosion"] = {
171507,
},
["Tracking Quest - Garrison Attack - See the Closed Chest (Complete Quest)"] = {
171508,
},
["Tracking Quest - Garrison Attack - See the Closed Chest (Clear Quest)"] = {
171510,
},
["Complete Quest - Where There Is Smoke..."] = {
171511,
},
["Evocazione: Luma"] = {
171512,
},
["6.0 Pet Battles - Pet Supplies"] = {
171513,
178508,
},
["Quest Invisibility 1"] = {
171514,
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
["Pozza Acida"] = {
171530,
171533,
239208,
239209,
239210,
313672,
316047,
316049,
438956,
},
["Evocazione: Antenato dei Torvaluna"] = {
171531,
171532,
},
["Gate Teleport 01"] = {
171534,
},
["Gate Teleport 02"] = {
171535,
},
["Cascata Lunare"] = {
171536,
171540,
171542,
171576,
171577,
171578,
171584,
171585,
171586,
172403,
},
["Cancel Summon Dummy Aura"] = {
171538,
},
["Solidarietà tra Lavoratori"] = {
171543,
171545,
},
["Frutta di Coda di Cardo"] = {
171548,
},
["Falò Accogliente"] = {
171549,
},
["Uovo di Rylak Spiaccicato"] = {
171550,
},
["Calcabraci Ardente"] = {
171552,
},
["Difensore Ardente"] = {
171554,
},
["Raid Marker 6"] = {
171555,
},
["Raid Marker 7"] = {
171556,
},
["Raid Marker 8"] = {
171557,
},
["Spirito della Vendetta"] = {
171567,
185296,
185304,
185312,
185318,
185320,
197442,
197803,
197804,
},
["Trappola a Spuntoni a Molla"] = {
171571,
171572,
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
["Lancio Cassa Enorme di Munizioni"] = {
171580,
171583,
},
["Soffio di Fuocotuono"] = {
171581,
171582,
171590,
},
["Kimzee Spawn"] = {
171587,
},
["Summon Faerie Dragon Flight Taxi to Scenario"] = {
171589,
},
["Soffio di Amaukwa"] = {
171591,
171592,
},
["Summon Laughing Ravager Flight Taxi to Scenario"] = {
171593,
},
["Rimozione Macchina Volante"] = {
171594,
},
["Teletrasporto: Guglie di Arakk"] = {
171597,
},
["Warm Up Gorgrond Scenario"] = {
171598,
},
["Rituale del Prosciugamento"] = {
171601,
171611,
171679,
171680,
171681,
171682,
171683,
171684,
171685,
},
["Rapid Disassembly Tag"] = {
171603,
},
["Smontaggio Rapido"] = {
171604,
},
["Raggio dell'Amore"] = {
171607,
},
["Effetti"] = {
171608,
193726,
237731,
},
["Finale Gorgrond"] = {
171610,
172526,
172535,
176740,
176741,
176743,
},
["Anima Strisciante"] = {
171612,
171666,
171669,
171672,
171673,
171674,
171675,
171676,
171677,
171678,
},
["Totem dell'Inferno"] = {
171613,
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
["Cosmetic - Dead Bird"] = {
171639,
},
["50 Aura Win Spell"] = {
171643,
},
["25 Aura Win Spell"] = {
171644,
},
["10 Aura Win Spell"] = {
171645,
},
["Fonte del Potere"] = {
171646,
171651,
227054,
227055,
},
["Detriti del Cannone di Ferro"] = {
171650,
},
["Razzi a Ripetizione"] = {
171654,
171659,
},
["Scelta Seguace: Guardaselve Chel"] = {
171655,
},
["Scelta Seguace: Apprendista Ingegnere Andren"] = {
171656,
},
["Scelta Seguace: Vendicatore Onaala"] = {
171657,
},
["Masticazione Tossica"] = {
171658,
1217336,
},
["Pieno di Potere"] = {
171660,
},
["Scelta Seguace: Abbandono Missione"] = {
171661,
178302,
},
["Scelta Seguace: Finalizzazione Scelta"] = {
171662,
178301,
},
["Generate Cannon Debris"] = {
171663,
171667,
171670,
},
["Detriti Missile del Cannone di Ferro"] = {
171665,
171668,
171671,
},
["PRINT ALL INCOMING SPELLS"] = {
171687,
},
["Lingotto di Veracciaio"] = {
171690,
171718,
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
["Essenza di Veracciaio Superiore"] = {
171709,
},
["Essenza di Forgiacciaio"] = {
171710,
},
["Essenza di Forgiacciaio Superiore"] = {
171711,
},
["Esplosione Granata"] = {
171719,
},
["Ascesa Demoniaca"] = {
171721,
},
["Bacchetta della Neutralizzazione"] = {
171722,
},
["Bacchetta del Furto di Mana"] = {
171723,
173001,
},
["Zone Aura - Test Aura"] = {
171724,
},
["Bacchetta dello Scudo di Fulmini"] = {
171725,
},
["Apexis Turret Exit Spell"] = {
171726,
},
["Ping Primary Pylon"] = {
171729,
},
["Ping Secondary Pylon"] = {
171730,
},
["Ping Tertiary Pylon"] = {
171731,
},
["Evocazione: Ahm"] = {
171734,
},
["Lancio Poodad"] = {
171739,
},
["Esca Arpione di Nat"] = {
171740,
},
["Cancel Hookshot Bait Aura"] = {
171741,
},
["Seguace: Nat Pagle"] = {
171742,
},
["Tossina Virulenta"] = {
171747,
},
["Lost Spirit Visual"] = {
171748,
},
["Frantumazione della Pietra Nera"] = {
171749,
},
["Ritorno di Pietra Nera"] = {
171750,
},
["Scheggia di Odio"] = {
171751,
171762,
171763,
},
["Rituale del Vuoto"] = {
171754,
171755,
171757,
274215,
287788,
305578,
309697,
312336,
313258,
316814,
318286,
318479,
318480,
422265,
458180,
1214717,
1214720,
1227312,
1227313,
1227314,
1227315,
1258682,
1258683,
1258684,
1261650,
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
["[DND] Seal"] = {
171765,
},
["Flying State Check Aura"] = {
171766,
},
["Lettura"] = {
171767,
172524,
172694,
180437,
188192,
188872,
208841,
210401,
211366,
215272,
215278,
215298,
228937,
240226,
243876,
243878,
243880,
243930,
243936,
243947,
243954,
245653,
278436,
290602,
290603,
303993,
310659,
312393,
317901,
343890,
352486,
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
356716,
359657,
359658,
359706,
366983,
371883,
376362,
377712,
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
389743,
395613,
396727,
426210,
427693,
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
464912,
470494,
1228282,
1254495,
1255692,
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
1303861,
},
["Incanto della Protezione"] = {
171768,
171781,
},
["Partecipazione al Rituale"] = {
171770,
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
["Roardan Tier Checker"] = {
171778,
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
["Incanto della Supremazia"] = {
171783,
},
["Proiezione Contenuta"] = {
171785,
},
["Rutto di Veleno"] = {
171786,
171790,
171904,
174990,
174992,
},
["Incanto della Rapidità"] = {
171787,
},
["Stordimento Proiezione Contenuta"] = {
171789,
},
["Trail Visibility 01"] = {
171797,
},
["Trail Visibility 02"] = {
171798,
},
["Trail Visibility 03"] = {
171800,
},
["Trail Visibility 04"] = {
171801,
},
["Trail Visibility 05"] = {
171802,
},
["Glifo - Sole"] = {
171803,
182158,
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
["Adunata!"] = {
171853,
171855,
177847,
177848,
439366,
439367,
},
["Vista Oratore dei Demoni"] = {
171854,
},
["Dardo Pungente"] = {
171859,
},
["Meddle"] = {
171864,
},
["Spine Ghermenti"] = {
171873,
263891,
},
["Salto Assistito"] = {
171874,
171875,
},
["Create Shipment - Blacksmithing - Intro Quest"] = {
171885,
173056,
},
["Cura Corrotta"] = {
171886,
},
["Force LOD low"] = {
171887,
},
["Urto Solare"] = {
171889,
},
["Rete Squarciante"] = {
171892,
},
["Big Frostfire Gun Kill Credit"] = {
171895,
},
["Summon Nisha Flight to Fissure of Fury"] = {
171896,
171898,
},
["Creazione Guarnigione"] = {
171903,
171910,
171976,
171977,
309391,
316229,
322277,
},
["Potenziamento Guarnigione"] = {
171905,
171913,
},
["Difese d'Ombra"] = {
171908,
},
["Gatto Esotico Maledetto"] = {
171912,
},
["Widget il Defunto"] = {
171915,
},
["Temporal Anomaly FX"] = {
171925,
},
["Trappola dei Manomozza"] = {
171927,
171931,
171932,
171994,
},
["Mannaia d'Osso"] = {
171928,
},
["Costume da \"Yogurt-Saron\""] = {
171930,
},
["Apprendimento Progetti"] = {
171936,
171939,
171940,
171954,
171955,
},
["Finalizzazione Edifici"] = {
171942,
171944,
172384,
172385,
174881,
174882,
},
["Taglio della Carne"] = {
171946,
177066,
1233453,
},
["Garrison - Attack - Terrified Townie1 - Self"] = {
171947,
},
["Creazione Produzione di Forgiatura"] = {
171949,
},
["Cavalca Demolitore di Ferro"] = {
171956,
},
["Costume Formidabile da Re dei Lich"] = {
171958,
},
["Creazione Produzione di Forgiatura - Produzione"] = {
171959,
173066,
},
["Evocazione: Soldato Tristan"] = {
171960,
},
["Piuma Magica"] = {
171962,
171980,
171981,
313898,
},
["Fornitura di Risorse"] = {
171964,
171965,
219962,
},
["Morte di Cristallo"] = {
171969,
},
["Fornitura di Seguaci"] = {
171971,
171972,
171978,
171979,
},
["Lama di Cristallo di Torvath"] = {
171973,
},
["Taxi: Shadowmoon Garrison to Ashran Staging Area"] = {
171974,
},
["Rito della Sinergia"] = {
171975,
},
["Sinergia Demoniaca"] = {
171982,
},
["Slegamento"] = {
171983,
182313,
},
["Consumo Rylak"] = {
171985,
171986,
171988,
},
["Possesso Pozione"] = {
171987,
175959,
250770,
333186,
1232222,
},
["Utilizzo Chiave Meccanica"] = {
171989,
},
["Indottrinamento"] = {
171991,
172013,
},
["Rylak Egg Bloody Explosion (Green, target Object)"] = {
171995,
},
["Large Rylak Egg Bloody Explosion (Green, target Object)"] = {
171996,
},
["Costume da Melma"] = {
172003,
172004,
},
["Costume da Ghoul"] = {
172006,
172008,
},
["Costume da Abominio"] = {
172009,
172010,
},
["Consumo Vuoto"] = {
172011,
},
["Fumi Soffocanti"] = {
172014,
172024,
443850,
443851,
443852,
},
["Costume da Geist"] = {
172015,
172017,
},
["Enslaver Spawn Cosmetics"] = {
172016,
},
["Veleno di Ardipaludi"] = {
172019,
172023,
},
["Costume da Ragno"] = {
172020,
172022,
},
["Bocciolo di Rosa"] = {
172027,
172045,
},
["Possesso Cestino di Pane"] = {
172032,
},
["Have Not completed Quest 34355 Invisiblity 25"] = {
172036,
},
["Scalata Fune"] = {
172037,
191253,
234602,
291202,
},
["Costume da Lotta Libera"] = {
172039,
},
["Distruzione Portale"] = {
172041,
182698,
183102,
184693,
200598,
203358,
218184,
220176,
245882,
247315,
},
["Spiedo d'Osso"] = {
172042,
},
["Assalto Finale"] = {
172046,
320245,
328927,
347594,
1259096,
},
["Fantasma Viola"] = {
172047,
172048,
},
["Sole Santo"] = {
172049,
172050,
},
["Demone della Notte"] = {
172051,
172052,
},
["Have Not completed Quest 34355 See Invisible 25"] = {
172055,
},
["Cazzotto Rapido"] = {
172057,
172614,
},
["Raffica di Dardi di Pietra"] = {
172058,
308877,
},
["Evocazione: Ossa Rianimate"] = {
172059,
},
["Trasporto Spada Rotta"] = {
172063,
},
["Evocazione: Aggressore di Ferro"] = {
172064,
172065,
},
["Veleno Radiante"] = {
172066,
172069,
},
["Trasporto Spada Riscaldata"] = {
172067,
},
["Cognitore Amorfo"] = {
172068,
172709,
172945,
173250,
178901,
},
["Trasporto Spada Nuova"] = {
172072,
},
["Stalattite Meteoritica"] = {
172073,
172110,
},
["Sparo di Cannalunga"] = {
172074,
172075,
},
["Have completed Quest 34355 Invisiblity 26"] = {
172076,
},
["Evocazione: Presenza Ombranera"] = {
172079,
},
["Have completed Quest 34355 See Invisible 26"] = {
172080,
},
["Pensieri in Prestito"] = {
172084,
},
["Pensieri Conservati"] = {
172089,
},
["Bolla della Realtà"] = {
172090,
},
["Cancel Aura 172076"] = {
172091,
},
["Play Quest Intro"] = {
172095,
},
["Piccone da Minatore del Peone"] = {
172100,
},
["Attivazione Ziri'ak"] = {
172102,
},
["Advance Scenario"] = {
172103,
},
["Presa Gentile di Fiorletale"] = {
172107,
},
["Raffica di Mana"] = {
172111,
172112,
},
["Liberazione Prigionieri"] = {
172113,
301534,
301538,
301539,
301540,
301541,
1249239,
},
["Affondo Terrestre"] = {
172115,
},
["Incenso Nauseante"] = {
172117,
},
["Appoggio al Badile"] = {
172121,
},
["Laughing Skull Mask Visual"] = {
172123,
295918,
},
["Evocazione: Postazione"] = {
172124,
},
["Nodi della Fune"] = {
172125,
},
["Sotto Attacco!"] = {
172134,
},
["Patto dei Torcinotte"] = {
172138,
},
["Shivarra"] = {
172143,
172144,
242811,
},
["Evocazione: Frammento del Vuoto"] = {
172151,
},
["Portale del Vuoto Instabile"] = {
172152,
},
["Play First Clue"] = {
172154,
},
["Play Second Clue"] = {
172155,
},
["Friends w/in 10yd Salute"] = {
172156,
},
["Time-Lost Ghost Visual"] = {
172157,
},
["Energia Atrofizzante"] = {
172159,
},
["Schegge di Vuoto"] = {
172161,
172162,
175175,
175176,
176875,
371834,
},
["Estrazione Carica"] = {
172175,
172177,
174399,
174408,
},
["Temporal Juxtaposition - OnAbandon"] = {
172180,
},
["Palla d'Acqua"] = {
172182,
195595,
240478,
247041,
257968,
258050,
1297596,
},
["Nakada Speciale"] = {
172183,
},
["Cavia"] = {
172184,
},
["Bolla Destabilizzante"] = {
172192,
172195,
},
["Assistenza"] = {
172258,
413570,
426758,
1263600,
},
["Occhio di Anzu"] = {
172318,
172665,
172668,
179202,
181492,
181496,
185128,
},
["Serafino"] = {
172320,
172321,
},
["Teletrasporto: Giù"] = {
172323,
},
["Missili Anti-Rylak"] = {
172324,
179948,
},
["Botani Nature Cosmetic Channel"] = {
172325,
},
["Utilizzo Rylakinatore Foscamarea-3000"] = {
172326,
},
["Set Self to Normal Phase"] = {
172329,
},
["Esplosione Cassa"] = {
172331,
},
["Seguace: Polpetta"] = {
172335,
232004,
330698,
},
["Venti Furiosi"] = {
172336,
172337,
184920,
221202,
221204,
228887,
},
["Piega della Realtà"] = {
172338,
172339,
},
["Utilizzo Controlli del Cannone"] = {
172340,
},
["Chiamata dei Venti Furiosi"] = {
172341,
},
["Utilizzo Torretta di Ferro"] = {
172342,
},
["Play Third Clue"] = {
172344,
},
["Sterilizzazione"] = {
172345,
172346,
208499,
208500,
208501,
208506,
211615,
211617,
214582,
214583,
218247,
408900,
},
["Utilizzo Pirostella"] = {
172348,
283274,
},
["A Choice to Make: Workshop Tracking Event Quest Complete - Horde 02"] = {
172353,
},
["A Choice to Make: Workshop Tracking Event Quest Complete - Alliance 02"] = {
172354,
},
["Vecchie Ossa Animate"] = {
172355,
176929,
},
["A Choice to Make: Stables Tracking Event Quest Complete - Alliance 02"] = {
172356,
},
["A Choice to Make: Stables Tracking Event Quest Complete - Horde 02"] = {
172358,
},
["Urto Polveroso"] = {
172362,
},
["Play Fourth Clue"] = {
172363,
},
["Gorgrond - Arena Treasure Barrier - Open Method and Validate"] = {
172364,
},
["Taglio Scheggiato"] = {
172366,
218506,
270463,
450176,
451246,
},
["Call of the Raven Mother - Complete Event"] = {
172367,
},
["Antiveleno di Acquanera"] = {
172368,
172541,
},
["Abandon \"Call of the Raven Mother"] = {
172369,
},
["Dritto in Prigione!"] = {
172370,
172372,
},
["Schianto dei Tendini"] = {
172374,
},
["Call of the Raven Mother - Summon"] = {
172375,
},
["Olio di Ammonite del Fuoco"] = {
172376,
172542,
},
["Vapori Soffocanti"] = {
172379,
172382,
387582,
387584,
387589,
},
["Evocazione: SH-33p"] = {
172381,
},
["Test Poison"] = {
172389,
},
["Seguace: Abu'gar"] = {
172392,
},
["Manuale: Sparizione"] = {
172399,
},
["Rilascio Munizioni"] = {
172407,
305154,
1241257,
},
["Stato d'Ombra del Vuoto"] = {
172408,
413720,
},
["Ping Rider"] = {
172409,
},
["Test Disease"] = {
172410,
},
["Frantumazione Cristallo"] = {
172411,
},
["Infusione di Vuoto"] = {
172412,
220335,
420876,
472531,
472533,
1227471,
1233734,
1255429,
1261356,
1297591,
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
315331,
},
["Sferzata di Tornado"] = {
172415,
},
["Toccato dal Vuoto: Sferzata di Tornado"] = {
172416,
},
["Test Effect - Poison"] = {
172418,
},
["Vuoto Collassante"] = {
172421,
188267,
189210,
244789,
244906,
303926,
360405,
360411,
366078,
},
["Intro Effect 1"] = {
172422,
},
["Force Send Event 1.0"] = {
172423,
},
["Well-Rested Tracking Aura"] = {
172424,
222119,
},
["Ben Riposato"] = {
172425,
222116,
230389,
230390,
1308719,
},
["Detonazione Disorientante"] = {
172426,
},
["Taxi: Frostfire Garrison to Ashran Staging Area, Ashran"] = {
172428,
},
["Toccato dal Vuoto: Detonazione Disorientante"] = {
172429,
},
["Intro Effect 2"] = {
172430,
},
["Force Send Event 2.0"] = {
172431,
},
["Taxi: Shadowmoon Garrison to Bloodmaul Slag Mines, Frostfire Ridge"] = {
172432,
},
["Force Send Event 3"] = {
172433,
},
["Intro Effect 3"] = {
172434,
},
["Test Magic Debuff"] = {
172435,
},
["Intro Effect 4"] = {
172439,
},
["Force Send Event 4"] = {
172440,
},
["Intro Effect 5"] = {
172441,
},
["Force Send Event 5"] = {
172442,
},
["Intro Effect 6"] = {
172443,
},
["Force Send Event 6"] = {
172444,
},
["Uovo di Dragone del Gelo"] = {
172445,
},
["Tent Visual"] = {
172446,
172462,
172463,
172464,
172465,
172467,
172468,
172470,
172471,
172472,
172473,
172476,
172478,
172480,
172484,
172487,
172488,
172489,
172490,
172491,
172492,
172493,
172494,
},
["Test Magic Debuff - Enemy"] = {
172447,
},
["Canalizzazione Gelo di Spezzavile"] = {
172448,
},
["Ululato Spettrale"] = {
172449,
172451,
172453,
174555,
},
["Canalizzazione Fuoco di Spezzavile"] = {
172455,
},
["Cosmetic Void Whirl"] = {
172456,
},
["Guardiano del Nido Antico"] = {
172460,
172632,
},
["Reshad Tracking"] = {
172461,
},
["Zanna Antica di Lupo Bianco"] = {
172466,
},
["Teletrasporto: Biblioteca"] = {
172475,
},
["Reshad Start Ebon"] = {
172481,
},
["Seguace: Croman"] = {
172483,
345915,
345962,
},
["Bruciatura Manuale d'Addestramento"] = {
172496,
},
["Can see Kairoz's True Form"] = {
172506,
},
["Pecoresplosione"] = {
172525,
},
["General Trigger 55"] = {
172530,
253734,
},
["Rilascio Manuale"] = {
172531,
172532,
},
["Force general trigger 55"] = {
172533,
},
["Benda Antisettica"] = {
172539,
},
["Pergamena del Ripristino"] = {
172548,
},
["Nat Pagle Spawn Controller Aura"] = {
172552,
},
["Furia del Re Artiglio"] = {
172553,
},
["Possesso Micio"] = {
172554,
},
["Agrifoglioso"] = {
172566,
},
["Cancel Nat Pagle Spawn Controller Aura"] = {
172569,
},
["Tartufo Fantasma"] = {
172571,
},
["Balzo Turbinante"] = {
172576,
172577,
172578,
172579,
},
["Goren Flavor Burrow"] = {
172580,
},
["Tempo di Cottura del Pollo"] = {
172584,
},
["Possesso Elekk di Peluche"] = {
172587,
},
["Evocazione: Soldato Zoccolo Pesante"] = {
172590,
},
["Spazzata Potente"] = {
172602,
172615,
185559,
326997,
},
["Tocco Fondente"] = {
172607,
},
["Infestazione Sovversiva"] = {
172609,
},
["Gocce Rampicanti"] = {
172612,
},
["Interruzione Burrasca"] = {
172613,
182219,
},
["Spawn Good Guys"] = {
172617,
},
["Fiamme Indomabili"] = {
172618,
175854,
},
["Dardo Sanguinario"] = {
172619,
179362,
},
["Luchador Achievement Tracker"] = {
172621,
185307,
},
["Acque Torrenziali"] = {
172622,
},
["Venti Strillanti"] = {
172624,
},
["Bottiglia di Grasso"] = {
172625,
},
["Grazie alla Luce"] = {
172626,
173487,
},
["Barriera Divina"] = {
172627,
},
["Fiala di Grasso"] = {
172628,
172629,
172649,
},
["Sethekk Hollow: Summon Kurekk Guardian"] = {
172633,
},
["Sethekk Hollow: Kurekk Guardian"] = {
172634,
},
["Spina Scheggiata"] = {
172635,
},
["Grasso Scivoloso"] = {
172636,
},
["Attachment Point Axis Check State"] = {
172637,
},
["Soffio Tossico"] = {
172640,
177909,
276315,
298502,
315980,
1306668,
1306669,
},
["Bacchetta della Morte"] = {
172641,
},
["Test Duration Reduction"] = {
172642,
},
["Magnetite da Archeologo Draenoriana"] = {
172644,
},
["Mappa da Archeologo Draenoriana"] = {
172645,
},
["Chela Perforante"] = {
172650,
},
["Spore Peculiari"] = {
172652,
},
["Sporesplosione"] = {
172655,
},
["Bordo Seghettato"] = {
172657,
192315,
298739,
298756,
313673,
344311,
344312,
},
["Start Intro Conversation"] = {
172658,
},
["Garrison - Attack - Ogre Spawn in, Pre-"] = {
172663,
},
["Canalizzazione Vile di Spezzavile"] = {
172664,
},
["Tocco Folgorante"] = {
172667,
386722,
},
["Garrison - Attack - Ogre Spawn in"] = {
172671,
},
["Rune della Terra"] = {
172684,
172687,
172812,
172815,
172821,
},
["Start Post-Trash Convo"] = {
172686,
},
["Jump Override"] = {
172689,
},
["Carica Incontenibile"] = {
172690,
172692,
403170,
403171,
},
["Riflettore di Fuocogelo"] = {
172693,
},
["Pesce \"Cane\""] = {
172695,
},
["Guardia Kurekk: Controllo Linee Nidi"] = {
172699,
},
["Esca Pesca-tutto di Nat"] = {
172700,
},
["Conservazione Potere"] = {
172707,
},
["Pietra Rotolante"] = {
172721,
331514,
},
["Contusione Petrosa"] = {
172722,
},
["Grido della Madre della Stirpe"] = {
172729,
172730,
172731,
459347,
459348,
459355,
},
["Seguace: Penny Mordichiappe"] = {
172735,
},
["Vendetta Primordiale"] = {
172738,
172739,
172740,
},
["Squartarti"] = {
172744,
172754,
},
["\"Let the Hunt Begin\" - Personal Phase Pre-Load"] = {
172745,
},
["Dardo di Scudo Divino"] = {
172755,
},
["Pepe"] = {
172762,
179795,
181943,
188244,
188245,
188246,
188247,
192473,
221341,
241731,
242014,
275094,
275443,
303586,
316936,
433945,
433973,
433977,
438544,
},
["Proiettile Incendiario"] = {
172771,
176281,
176902,
},
["Frantumazione del Terreno"] = {
172774,
258199,
314524,
314530,
314540,
314546,
336127,
343125,
343131,
343132,
343134,
343137,
374427,
374428,
374429,
397338,
399065,
465828,
1270860,
},
["Ragni del Gong"] = {
172776,
},
["Schegge di Sangue"] = {
172788,
},
["Canalizzazione Primordiale"] = {
172789,
},
["Indicatore Riempimento del Potere del Rituale"] = {
172790,
},
["Indicatore del Potere del Rituale"] = {
172791,
},
["Aftermath Aura - Applause Trigger"] = {
172792,
},
["Canalizzazione sul Boss"] = {
172793,
},
["Garrison - Attack - Ambient Light - Iron Horde"] = {
172794,
},
["Garrison - Attack - Ambient Light - Shadow Council"] = {
172796,
},
["Garrison - Attack - Ambient Light - Shadowmoon"] = {
172797,
},
["Kurekk Guardian: Quest Accept Trigger"] = {
172798,
},
["Cosmetic Green Fire - JSB"] = {
172804,
},
["Trasformazione in Statua"] = {
172805,
179469,
180514,
},
["Garrison Attack - Max Level Quest"] = {
172806,
},
["Seguace: Glirin"] = {
172808,
},
["Accensione Falò"] = {
172809,
174723,
198513,
372795,
},
["Aura Raffreddamento"] = {
172811,
},
["Arco da Corsa"] = {
172820,
},
["Velocità da Corsa"] = {
172822,
},
["Esplosione di Ragnatele"] = {
172827,
172828,
172832,
172850,
372124,
372129,
385083,
450597,
453110,
453114,
458087,
},
["Utilizzo Lanciatruppe"] = {
172831,
},
["Creazione Produzione di Alchimia - Missione Iniziale"] = {
172833,
173063,
},
["Creazione Produzione di Incantamento - Missione Iniziale"] = {
172834,
173064,
},
["Creazione Produzione di Ingegneria - Missione Iniziale"] = {
172835,
173062,
},
["Creazione Produzione di Runografia - Missione Iniziale"] = {
172836,
173060,
},
["Creazione Produzione di Oreficeria - Missione Iniziale"] = {
172837,
173059,
},
["Creazione Produzione di Conciatura - Missione Iniziale"] = {
172838,
173058,
},
["Creazione Produzione di Sartoria - Missione Iniziale"] = {
172839,
173057,
},
["Creazione Produzione di Alchimia - Produzione"] = {
172840,
173067,
},
["Creazione Produzione di Incantamento - Produzione"] = {
172841,
173065,
},
["Creazione Produzione di Ingegneria - Produzione"] = {
172842,
173072,
},
["Creazione Produzione di Runografia - Produzione"] = {
172843,
173071,
},
["Creazione Produzione di Oreficeria - Produzione"] = {
172844,
173070,
},
["Creazione Produzione di Conciatura - Produzione"] = {
172845,
173069,
},
["Creazione Produzione di Sartoria - Produzione"] = {
172846,
173068,
},
["Energia Blu"] = {
172848,
},
["\"The Eldest\" - Personal Phase Pre-Load"] = {
172849,
},
["Creazione Produzione di Alchimia"] = {
172853,
},
["Creazione Produzione di Incantamento"] = {
172854,
},
["Creazione Produzione di Ingegneria"] = {
172855,
},
["Creazione Produzione di Runografia"] = {
172856,
},
["Creazione Produzione di Oreficeria"] = {
172857,
},
["Creazione Produzione di Conciatura"] = {
172858,
},
["Produzione di Sartoria"] = {
172859,
},
["Effetto Evocazione Cassa"] = {
172861,
172934,
},
["Manufatto Primordiale"] = {
172862,
172875,
173905,
},
["Slitta di Munizioni"] = {
172863,
172867,
},
["Pausa del Falò"] = {
172868,
},
["Taglio della Carica"] = {
172885,
172889,
},
["Seguace: Spirito di Xazz l'Ossuto"] = {
172894,
},
["Espulsione Magia: Vile"] = {
172895,
172915,
172917,
},
["Periodically Cast Flare"] = {
172896,
},
["Summon NPCs"] = {
172900,
172927,
},
["Invasione di Ragnetti"] = {
172902,
172905,
},
["Grappling Hook Visual"] = {
172909,
181178,
182959,
183002,
215221,
218237,
221043,
324311,
347372,
352420,
404211,
413686,
414439,
441190,
441735,
470171,
1241670,
},
["Infestazione d'Aracnidi"] = {
172913,
},
["Esplosione Infestata"] = {
172914,
309403,
},
["Seguace: Guardaselve Erdanii"] = {
172916,
},
["Folgore della Barriera Elementale"] = {
172918,
},
["Reliquia di Rukhmar"] = {
172929,
},
["Add Incense - First"] = {
172930,
},
["Disattivazione Portale"] = {
172931,
172937,
173802,
173810,
173814,
173818,
190371,
},
["Evocazione: Guardaselve Erdanii"] = {
172933,
},
["Canalizzazione Filark"] = {
172936,
},
["LeCraft Enchant Visual Test"] = {
172938,
},
["Ruggito del Mondo Infranto"] = {
172942,
},
["Ispirazione Brutale"] = {
172943,
},
["Detonazione Granate di Ferro"] = {
172944,
},
["Would You Like a Pamphlet?"] = {
172946,
},
["Lancio Sfondaporte"] = {
172952,
172953,
172961,
},
["Add Blessed Water - First"] = {
172954,
},
["Tracciatore Tonico"] = {
172956,
},
["Take From Them Everything"] = {
172957,
},
["Tracciatore Frutta"] = {
172958,
},
["Gem Tracker"] = {
172959,
},
["Tracciatore Cassa"] = {
172960,
},
["Sfondaporte"] = {
172963,
},
["Assalto Frantumante"] = {
172982,
172983,
174930,
176296,
176526,
176527,
176528,
177182,
207057,
248375,
278751,
278824,
278826,
},
["Add Feathers - First"] = {
172985,
},
["Visual Test Spell [Internal Only]"] = {
172988,
},
["Add Scroll - First"] = {
172991,
},
["Tiro di Fucile Manomesso"] = {
172992,
},
["Colpo di Pistola"] = {
172995,
185763,
207820,
214779,
223933,
240073,
255966,
267241,
267452,
268229,
274253,
275000,
285167,
294934,
450550,
472566,
473199,
1257324,
},
["Consumo Birra"] = {
172996,
174780,
174781,
175197,
271692,
271693,
403452,
436802,
1232892,
},
["Tomo Proibito"] = {
172997,
},
["Cucciolo di Lanticora"] = {
172998,
},
["Filo per Sgambetto"] = {
172999,
173007,
},
["General Trigger 50"] = {
173004,
217356,
},
["Evocazione: Awbee"] = {
173012,
173013,
},
["Canalizzazione Rituale dello Zelota"] = {
173019,
},
["Evocazione: Zelota 1"] = {
173030,
},
["Evocazione: Zelota 2"] = {
173031,
},
["Scarica Elettrostatica"] = {
173033,
173034,
283808,
306875,
308864,
},
["Evocazione: Zelota 3"] = {
173036,
},
["Spaccato"] = {
173037,
},
["Evocazione: Zelota 4"] = {
173038,
},
["Roben - Field Cook - Conversation"] = {
173041,
},
["Indicatore Terreno"] = {
173048,
173073,
},
["Viticci Avvinghianti"] = {
173050,
},
["Inalazione Incenso"] = {
173053,
},
["Bastone Fulminante e Vortice"] = {
173074,
},
["Catene Turbinanti"] = {
173075,
173105,
173108,
},
["Presenza del Campione"] = {
173091,
177188,
},
["Essenza Persistente di Aegwynn"] = {
173101,
},
["Api! API! APIIII!"] = {
173102,
},
["Cibo Evocato"] = {
173110,
},
["Evocazione: Vuoto Alfa"] = {
173119,
},
["Tempesta del Gelo"] = {
173120,
233579,
233584,
233585,
233586,
363535,
363544,
364544,
},
["AUGH"] = {
173125,
},
["Tremori Rombanti"] = {
173128,
173130,
278709,
279522,
279523,
279553,
279556,
},
["Teletrasporto: Gufo"] = {
173136,
},
["Teletrasporto: Ashran - Alleanza"] = {
173140,
},
["Sethe: Quest Accept"] = {
173141,
},
["Teletrasporto: Ashran - Orda"] = {
173143,
176802,
},
["Arco delle Frecce Fiammeggianti"] = {
173148,
173149,
173150,
},
["Viticci Rinvigorenti"] = {
173159,
},
["Effetto del Portale: Talador"] = {
173162,
},
["Portale: Talador"] = {
173163,
},
["Elodor Elder Dinner - Conversation"] = {
173171,
},
["Detonazione di Vapore"] = {
173172,
395122,
395123,
395159,
419823,
},
["Artigli Squarcianti"] = {
173173,
173876,
174820,
184025,
185425,
194639,
258143,
304538,
1257780,
1257781,
1257782,
1265819,
1270822,
1284583,
},
["Morso del Fuoco Gemello"] = {
173174,
222049,
},
["Detonazione Elementale: Celerità"] = {
173183,
},
["Detonazione Elementale: Maestria"] = {
173184,
},
["Seguace: Benjamin Gibb"] = {
173193,
},
["Stato Zangar Rosso"] = {
173194,
},
["Evocazione: Benjamin Gibb"] = {
173199,
},
["Salvataggio Cittadino"] = {
173200,
},
["Immagini Ardenti"] = {
173217,
173218,
173219,
},
["Balzo Ardente"] = {
173220,
173221,
},
["Arma Prototipo"] = {
173223,
173224,
287246,
},
["Prototype Weapon Visual"] = {
173225,
},
["Cristallo delle Lame Ardenti"] = {
173226,
},
["Taxi: Shadowmoon Garrison to Pinchwhistle Gearworks, Spires"] = {
173227,
},
["Fendente Brutale"] = {
173237,
174491,
},
["Furia Battagliera di Ferro"] = {
173238,
},
["Assalto Temibile"] = {
173240,
221139,
339975,
},
["Evocazione: Cognitore Amorfo"] = {
173242,
},
["Spacca Spacca!"] = {
173243,
},
["Pustole Scoppiettanti"] = {
173247,
173249,
173252,
},
["Kill Credit to Player Only"] = {
173248,
291630,
298975,
324926,
326565,
328769,
335529,
335983,
337373,
340504,
342715,
342723,
343077,
344507,
344510,
344992,
345047,
345220,
345526,
346810,
346814,
346915,
346916,
346919,
346920,
346921,
346922,
346923,
346924,
346925,
346926,
346927,
346928,
346929,
346930,
346931,
348955,
394358,
},
["Taxi: Frostfire Garrison to Pinchwhistle Gearworks, Spires"] = {
173251,
},
["Assalto dell'Oltretomba"] = {
173253,
1261758,
},
["Corporeità Sfuggente"] = {
173256,
},
["Comando Empio"] = {
173257,
316941,
},
["Ashran Taxi Path"] = {
173259,
},
["Scudo Scudotronico"] = {
173260,
173309,
},
["In Disarmo"] = {
173261,
},
["Destino del Bosco"] = {
173262,
173263,
173298,
},
["Zap!"] = {
173265,
247424,
},
["Meccanorazzo Esplosivo"] = {
173266,
173308,
},
["Ululato Scuotiossa"] = {
173267,
175358,
207865,
228204,
},
["Taglio Devastante"] = {
173269,
173270,
173271,
214430,
313980,
},
["Schegge Spinali"] = {
173275,
173276,
173277,
173278,
},
["Scarica Instabile"] = {
173280,
267156,
277511,
385290,
385291,
385294,
450731,
458040,
1285388,
1285446,
},
["Evocazione: Poltiglia Instabile"] = {
173282,
},
["Energia Olografica"] = {
173283,
},
["Polvere Carica di Spore"] = {
173284,
},
["Centracuori di Hemet"] = {
173286,
173287,
173288,
173289,
},
["Senziente Mutato"] = {
173305,
},
["Lancia Seghettata"] = {
173307,
},
["Marchio dei Guerci Insanguinati"] = {
173321,
173322,
173323,
},
["Triboli Scheggiati"] = {
173324,
173325,
173336,
1272285,
1272289,
1272299,
1272346,
1289621,
},
["Artiglieria"] = {
173327,
173332,
173334,
182093,
182094,
182095,
182108,
182280,
182328,
186539,
191455,
},
["Piazzamento Cibo Evocato"] = {
173333,
},
["Terreno Carico"] = {
173341,
173344,
258231,
258234,
368476,
368715,
},
["Mola di Forgiacciaio"] = {
173347,
},
["Creazione Tributo del Conquistatore"] = {
173348,
},
["Impeto Calpestante"] = {
173350,
173351,
173352,
173384,
},
["Bicornia di Veracciaio"] = {
173353,
173355,
},
["Bomba di Ghiaccio"] = {
173357,
201960,
201961,
201986,
201989,
201993,
201994,
214584,
},
["Ogre Spaventoso"] = {
173359,
},
["Overhead Smash Ping"] = {
173361,
},
["Garrison - Add Vignette Icon - Enemy Invader"] = {
173364,
},
["Freddo come la Pietra"] = {
173365,
175397,
},
["Ready Unarmed"] = {
173366,
},
["Pet Toy - Fetch Ball - Has Ball (Rubber Duck)"] = {
173369,
},
["Pet Toy - Fetch Ball (Rubber Duck) - Change Action Trigger"] = {
173371,
},
["Falciata Selvaggia"] = {
173374,
173375,
173376,
238250,
240547,
240635,
256882,
256884,
259165,
357508,
357509,
409128,
1264355,
1264359,
},
["Birra Rinvigorente"] = {
173377,
422031,
},
["Splendore Sacro"] = {
173379,
215433,
349923,
349929,
424431,
424432,
},
["Botani Water Cosmetic Channel"] = {
173380,
},
["Sethe: Quest Complete"] = {
173381,
},
["End Flavor Conversation Bunny"] = {
173382,
},
["Pet Toy - Fetch Ball - Has Ball (Football)"] = {
173385,
},
["Pet Toy - Fetch Ball (Football) - Change Action Trigger"] = {
173387,
},
["Start P2"] = {
173389,
},
["Fame Dolorosa"] = {
173391,
},
["Potere di Kairoz"] = {
173392,
},
["Sethe: Quest Complete 02"] = {
173393,
},
["General Trigger 3 (Target Self and Summons)"] = {
173394,
},
["Pet Toy - Fetch Ball (Muloc Plush) - Change Action Trigger"] = {
173396,
},
["Pet Toy - Fetch Ball - Throw Ball (Murloc Plush)"] = {
173397,
},
["Pet Toy - Fetch Ball - Has Ball (Murloc Plush)"] = {
173399,
},
["Scorciatoie di Zangarra"] = {
173402,
},
["Summon - Khadgar - Alliance - (After Telescope Interact)"] = {
173403,
},
["Test Spell For Bug"] = {
173405,
},
["Pet Toy - Fetch Ball - Has Ball (Bone)"] = {
173407,
},
["Pet Toy - Fetch Ball (Bone) - Change Action Trigger"] = {
173408,
},
["Estasi Arcana"] = {
173410,
},
["Scroll Flip [Internal Only]"] = {
173413,
},
["Piccola Palla"] = {
173416,
},
["Creazione Osso Rotto"] = {
173417,
173492,
},
["Rinvigorimento Arcano"] = {
173422,
},
["Possesso Manufatto"] = {
173423,
},
["Pus Spruzzato"] = {
173427,
},
["Morte Ardente"] = {
173428,
283333,
290044,
333231,
333292,
},
["Wall Knockback FX"] = {
173433,
},
["Maniacale"] = {
173434,
173435,
220974,
220975,
},
["VaiVaiVai"] = {
173436,
195355,
213818,
},
["Missile Inarrestabile"] = {
173442,
},
["Summon - Khadgar - Horde - (After Telescope Interact)"] = {
173443,
},
["Creazione Produzione - Emporio"] = {
173448,
174292,
174293,
174294,
174295,
174296,
174297,
174298,
174299,
174300,
174301,
175225,
175226,
175227,
175228,
175229,
175230,
175231,
175232,
175233,
175234,
175235,
180787,
180788,
},
["Evocazione: Tormmok"] = {
173449,
},
["Mantieni Tormmok"] = {
173450,
},
["Tracciamento Missione Tormmok"] = {
173452,
},
["Infusione di Sangue"] = {
173453,
263021,
},
["Garrison - Attack - Shadow Council - Summon Circle Controller Beam"] = {
173456,
},
["Garrison - Attack - Shadow Council - Summoning Circle Controller"] = {
173457,
},
["Garrison - Attack - Shadow Council - Summoning Circle"] = {
173460,
},
["Standing in the Light [INTERNAL ONLY]"] = {
173462,
},
["Give Item - Wayfarer's Bonfire"] = {
173463,
},
["Cancel Light [INTERNAL ONLY]"] = {
173464,
},
["Indicatore Prosciugamento del Potere del Rituale"] = {
173465,
},
["Give Captain Brak Quest Credit"] = {
173466,
},
["Armamento Incantato"] = {
173467,
173472,
},
["Aura Completamento Rituale"] = {
173469,
},
["Colonna della Luce di Khadgar"] = {
173473,
174131,
174575,
},
["Garrison - Shadow Council - Spawn Demon"] = {
173475,
},
["Garrison - Attack - Shadow Council - Summoning Circle Spawn Aura"] = {
173476,
},
["Cancel Column of Light"] = {
173478,
174587,
},
["Fail - Krika Says Timeout Failure Text"] = {
173483,
},
["Indicatore Potere del Rituale Basso"] = {
173486,
},
["Aumento di Livello!"] = {
173490,
},
["Attivazione Portale degli Ogre"] = {
173493,
173504,
173550,
173554,
173806,
173809,
173811,
173815,
173817,
173819,
173821,
190372,
190375,
},
["Permanent Feign Death (Slump Anim Kit)"] = {
173495,
},
["Chirurgo Osseo"] = {
173496,
},
["Caduta Anello"] = {
173500,
174144,
},
["Attivazione Portale"] = {
173503,
173553,
173797,
173808,
173816,
173820,
182252,
182253,
182256,
182260,
182261,
190374,
253909,
315118,
315119,
344617,
344996,
344997,
344998,
358845,
},
["Garrison - Attack - Shadow Council - Summon Circle Beam"] = {
173508,
},
["Facing Spell (1) - Unit Face A Unit"] = {
173509,
},
["Facing Spell (2) - Unit Face A Unit"] = {
173510,
},
["Incantesimo con Tempo di Lancio"] = {
173511,
},
["Spirito Persistente"] = {
173519,
337811,
},
["Spilla del Comandante della Guardia Branson"] = {
173520,
},
["Appello Divino"] = {
173521,
415244,
415246,
},
["Aura Tracciamento Bersaglio"] = {
173523,
},
["Evocazione: Pirostella"] = {
173524,
173525,
283266,
},
["Osservazione d'Ombra"] = {
173528,
},
["Copy Threat List To Vehicle"] = {
173531,
},
["Spora di Zangar"] = {
173532,
},
["Mantenimento Posizione"] = {
173534,
332754,
333083,
333085,
333087,
333089,
},
["Difensore delle Torri"] = {
173541,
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
["Fatica Tetra"] = {
173548,
},
["In Piedi!"] = {
173549,
},
["Pioggia di Vilfuoco"] = {
173561,
204736,
241985,
242026,
338409,
338410,
344546,
1215200,
1215201,
1216555,
1287454,
1294882,
1294884,
1294894,
1294895,
1294896,
},
["Allineamento Celeste"] = {
173562,
194223,
383410,
390381,
395022,
},
["Veleno di Pianta Sferzante"] = {
173563,
176000,
337566,
441510,
},
["Forza Arrestabile"] = {
173567,
},
["Utilizzo Elmetto"] = {
173568,
},
["Feromoni di Falena"] = {
173569,
173570,
173573,
},
["Travel to Pinchwhistle Gearworks, Spires"] = {
173589,
},
["Polvere della Decadenza"] = {
173592,
173593,
},
["Rituali dei Sacerdoti dell'Artiglio"] = {
173594,
173610,
},
["Essenza Vitale"] = {
173595,
330523,
330524,
330525,
330682,
},
["Vilruna"] = {
173596,
173597,
173677,
173680,
173689,
173690,
173691,
173692,
173693,
173695,
173758,
173807,
177978,
180378,
227418,
},
["Selezione Nemesi degli Umani"] = {
173598,
},
["Selezione Nemesi dei Nani"] = {
173599,
},
["Selezione Nemesi degli Gnomi"] = {
173600,
},
["Selezione Nemesi degli Elfi della Notte"] = {
173601,
},
["Selezione Nemesi dei Draenei"] = {
173602,
},
["Selezione Nemesi dei Worgen"] = {
173603,
},
["Selezione Nemesi dei Pandaren"] = {
173605,
174263,
},
["Evocazione: Script Principale"] = {
173606,
},
["Tiro Scintillante"] = {
173607,
173608,
173609,
},
["Fiamme Selvagge"] = {
173616,
173618,
173763,
173796,
173799,
173823,
173824,
173827,
400999,
401001,
401254,
401264,
406265,
406272,
1278896,
1278898,
1278901,
1278953,
1278955,
1278956,
1278958,
1278959,
},
["Pulizia Nemesi"] = {
173617,
173747,
174213,
},
["Pilastro di Pietra"] = {
173619,
173621,
173622,
173744,
173787,
173792,
173840,
173926,
173929,
173931,
173933,
173946,
173972,
175052,
375968,
375990,
375991,
376014,
376015,
},
["Fuoco di Nemesi"] = {
173620,
},
["Contenitore di Fumo"] = {
173623,
173645,
},
["Vivianne Tracking Quest"] = {
173624,
},
["Aeda Brightdawn Tracking Quest"] = {
173625,
},
["Talonpriest Ishaal Tracking Quest"] = {
173626,
},
["Delvar Ironfist Tracking Quest"] = {
173627,
},
["Defender Illona Tracking Quest"] = {
173628,
},
["Evocazione: Vivianne"] = {
173630,
175951,
},
["Evocazione: Aeda Albaluce"] = {
173631,
175949,
},
["Evocazione: Sacerdote dell'Artiglio Ishaal"] = {
173632,
},
["Evocazione: Delvar Pugnoferreo"] = {
173633,
175947,
},
["Evocazione: Difensore Illona"] = {
173634,
175943,
},
["Mantieni Vivianne"] = {
173635,
175952,
},
["Mantieni Aeda Albaluce"] = {
173636,
175950,
},
["Mantieni Sacerdote dell'Artiglio Ishaal"] = {
173637,
},
["Mantieni Delvar Pugnoferreo"] = {
173638,
175948,
},
["Mantieni Difensore Illona"] = {
173639,
175945,
},
["Marchio della Sentinella"] = {
173641,
219064,
1253601,
1266960,
},
["Pugno a Trivella"] = {
173643,
},
["Evocazione: Mascotte Gufo"] = {
173644,
},
["Portale degli Ogre - Attivazione"] = {
173646,
},
["Tormmok Sconfitto"] = {
173649,
173656,
},
["Illona Sconfitta"] = {
173657,
173662,
},
["Delvar Pugnoferreo Sconfitto"] = {
173658,
173664,
},
["Sacerdote dell'Artiglio Ishaal Sconfitto"] = {
173659,
173665,
},
["Aeda Albaluce Sconfitta"] = {
173660,
173663,
},
["Vivianne Sconfitta"] = {
173661,
173666,
},
["Kill Credit:Senior Peon II"] = {
173673,
},
["Toccato dall'Arcano"] = {
173679,
},
["Defense of Karabor - End Scene"] = {
173681,
},
["Crisalide"] = {
173684,
173696,
173715,
173733,
202424,
},
["Sekara Start Ralshiara's Demise"] = {
173687,
},
["Defense of Karabor - Celebration Scene"] = {
173694,
},
["I Was Framed! Achievement Trigger"] = {
173698,
},
["Confirmation Credit Horde"] = {
173699,
},
["Maturità"] = {
173700,
},
["Lazo Troppo Lontano"] = {
173701,
224787,
},
["Rottura Lazo"] = {
173702,
224788,
},
["Stendardo da Battaglia Temibile"] = {
173703,
175077,
175087,
176302,
176314,
176316,
},
["Assalto di Spore"] = {
173711,
273489,
},
["Summon Scene - Chapter 09 Aftermath"] = {
173712,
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
["Evocazione: Keegan"] = {
173734,
},
["Cleanup Client Scene"] = {
173736,
},
["Mount Response"] = {
173738,
178824,
178825,
178826,
178827,
178829,
178830,
178831,
178832,
178833,
178834,
178835,
},
["Defense of Karabor - Celebration Conversation"] = {
173739,
},
["Luce di Rukhmar"] = {
173742,
},
["Trasformazione Predatore"] = {
173743,
},
["Talbuk Kill Credit"] = {
173745,
},
["Superarma"] = {
173748,
},
["Tiro di Seta"] = {
173749,
173750,
453309,
},
["K'ara's Triumph Visual - Fires"] = {
173752,
},
["Evocazione: Aluneth"] = {
173755,
},
["Fenditura Oscura"] = {
173756,
243999,
244003,
244005,
249267,
249269,
249270,
254099,
254100,
254101,
},
["Kill Aluneth Credit"] = {
173765,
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
["Summon Summoning Circle - N"] = {
173780,
174801,
},
["Summon Summoning Circle - E"] = {
173781,
174802,
},
["Summon Summoning Circle - S"] = {
173782,
174803,
},
["Summon Summoning Circle - W"] = {
173783,
174804,
},
["Garrison - Attack - Shadow Council - Summon Summoning Circle Parent"] = {
173784,
},
["Vilrespiro"] = {
173788,
},
["Furia di Sanketsu"] = {
173794,
173822,
174722,
174727,
},
["Ontogenesi Selvaggia"] = {
173798,
173801,
173804,
},
["Nemesis Total Quest Reset"] = {
173800,
},
["Soffio Pietrificato"] = {
173826,
},
["ROLKOR SPACCA"] = {
173834,
173835,
},
["Compendio dei Progetti per le Guarnigioni"] = {
173838,
},
["Lame Ardenti"] = {
173839,
173842,
176755,
},
["Pozza di Nebbie"] = {
173841,
},
["Mela"] = {
173844,
},
["Apprendimento Progetto per la Caserma Livello 1"] = {
173845,
},
["Consumo di Pozione Rigenerativa"] = {
173848,
},
["Test Agility"] = {
173850,
},
["Bruciato per Sempre"] = {
173855,
173860,
173863,
},
["Garrison - Event - Attack -  Building Burning - Cosmetic Low, Demonic"] = {
173858,
},
["Garrison - Event - Attack -  Building Burning - Cosmetic Med, Demonic"] = {
173859,
},
["Furia Dissotterrata"] = {
173864,
173888,
174066,
174084,
174089,
174105,
},
["Test Haste"] = {
173865,
},
["Katsou Spawn Cosmetics"] = {
173867,
174269,
},
["Intro Conversation (Ally)"] = {
173868,
},
["Artigli gemelli"] = {
173869,
},
["Fuoco a Raffica"] = {
173870,
173871,
173873,
173874,
},
["Cristallo Runico: Vilfuoco"] = {
173875,
173904,
173908,
},
["Slancio Fiammeggiante"] = {
173884,
173889,
173890,
174259,
174261,
174264,
},
["Intro Conversation (Horde)"] = {
173887,
},
["Pietrificazione Animale"] = {
173893,
},
["Spirito di Bashiok"] = {
173895,
},
["Bashiok"] = {
173899,
},
["Globo di Sangue Instabile"] = {
173900,
},
["Bagno di Sangue Instabile"] = {
173901,
},
["Dardo di Sangue Instabile"] = {
173902,
173911,
174045,
},
["Potenziato"] = {
173907,
190678,
190765,
205607,
214338,
249095,
250049,
263591,
263720,
272617,
276968,
306287,
314165,
316882,
319809,
322337,
325091,
339345,
346709,
354757,
377024,
404530,
404983,
407429,
407543,
411520,
463210,
1228303,
1242177,
1247181,
1301201,
},
["Summon Correct Conversation"] = {
173909,
},
["Kit da Birra degli Ogre"] = {
173910,
},
["Nessun Potere"] = {
173912,
},
["Garrison - Attack - Shadow Council - Spawn In"] = {
173913,
},
["Mazzalupagus"] = {
173914,
},
["Ingrandito"] = {
173916,
},
["Runa della Terra Tremante"] = {
173917,
},
["Grossa Frantumazione"] = {
173918,
1213641,
},
["Cristallo Runico: Fuoco"] = {
173921,
173923,
173925,
},
["Campo del Repulsore"] = {
173922,
},
["Esplosione Repulsore"] = {
173927,
},
["Gabbia di Garona"] = {
173928,
},
["Waygate Credit"] = {
173932,
},
["Garrison - Attack - ALL - Carrion Worm Skirt"] = {
173934,
},
["Khaano Mushroom Visuals"] = {
173936,
},
["Annullamento Portale degli Ogre"] = {
173938,
},
["Terra Tremante"] = {
173939,
204647,
259598,
263845,
424368,
1218248,
},
["Raggio della Prigione di Garona"] = {
173945,
},
["Cristallo Runico: Arcano"] = {
173948,
173955,
173957,
173960,
},
["Costume da Pirata dell'Orda di Ferro"] = {
173956,
},
["Creazione Cuore di Umano"] = {
173961,
},
["Trasferimento di Materia"] = {
173962,
173963,
},
["Fiala di Veleno Vile"] = {
173964,
},
["Evocazione: Fosky"] = {
173966,
194088,
194089,
299286,
299382,
},
["Nascita di Fangraal"] = {
173967,
},
["Luce Rigenerante"] = {
173969,
362990,
362991,
},
["Leorajh Defeated"] = {
173976,
173977,
},
["Dono di Anzu"] = {
173981,
},
["Richiamo della Madre dei Lupi"] = {
173982,
},
["Lupo Guardiano di Nagrand"] = {
173983,
},
["Merci Rubate Ritrovate"] = {
173986,
},
["Leorajh Tracking Quest"] = {
173988,
},
["Cristallo Runico: Anima"] = {
173989,
174005,
174006,
},
["Zona di Neutralizzazione"] = {
173990,
},
["Evocazione: Leorajh"] = {
173993,
176682,
},
["Neutralizzazione"] = {
173994,
174003,
174011,
239544,
339113,
403398,
403399,
403439,
403442,
},
["Mantenimento Leorajh"] = {
173995,
},
["Creazione Cuore di Elfo della Notte"] = {
173996,
},
["Creazione Cuore di Nano"] = {
173997,
},
["Creazione Cuore di Gnomo"] = {
173998,
},
["Creazione Cuore di Draenei"] = {
173999,
},
["Creazione Cuore di Pandaren"] = {
174000,
174290,
},
["Creazione Cuore di Worgen"] = {
174002,
},
["Grido dei Cantaguerra"] = {
174007,
},
["Pugnale Penetrante"] = {
174013,
},
["Scheggia del Vuoto"] = {
174014,
174015,
250639,
250641,
254748,
254750,
467575,
1248973,
},
["Pozione della Visione dei Pallidi"] = {
174018,
},
["Cristallo Runico: Esplosione Arcana"] = {
174019,
},
["Trasformazione Dislocazione"] = {
174020,
174023,
},
["Tradimento Echeggiante"] = {
174021,
174038,
174076,
},
["Trasformazione Fortificazione"] = {
174022,
},
["Cristallo Runico: Esplosione di Vilfuoco"] = {
174025,
},
["Rune of Displacement Base Visual"] = {
174026,
},
["Cristallo Runico: Esplosione di Fuoco"] = {
174027,
},
["Cristallo Runico: Esplosione d'Anima"] = {
174028,
174029,
},
["Offerte della Madre dei Corvi"] = {
174031,
},
["Rune of Displacement Rune Visual"] = {
174033,
},
["Evocazione: Vincolatrice d'Anime Aedraa"] = {
174036,
},
["Clear Tormmok Tracking Quest"] = {
174042,
},
["Rune of Fortification Base Visual"] = {
174043,
},
["Rune of Replication Base Visual"] = {
174044,
},
["Clear Aeda Brightdawn Tracking Quest"] = {
174051,
},
["Clear Defender Illona Tracking Quest"] = {
174052,
},
["Clear Delvar Ironfist Tracking Quest"] = {
174053,
},
["Clear Leorajh Tracking Quest"] = {
174054,
},
["Clear Talonpriest Ishaal Tracking Quest"] = {
174055,
},
["Clear Vivianne Tracking Quest"] = {
174056,
},
["8.0 Islands - Questgiver - Royston - Generic Aid"] = {
174065,
},
["Incendio Tana dei Lupi"] = {
174068,
},
["Replica Attivazione Runa"] = {
174085,
},
["General Trigger 60"] = {
174086,
},
["Debug - Garrison - Attack - Traitorous Turncoat"] = {
174088,
},
["General Trigger 60 Vehicle"] = {
174090,
},
["General Trigger 70 Vehicle"] = {
174091,
},
["Evocazione: Tormak"] = {
174093,
},
["Spawn Everything"] = {
174095,
178642,
},
["Wolf Kill Credit"] = {
174096,
174380,
174381,
174382,
174383,
174384,
174386,
},
["Riverbeast Kill Credit"] = {
174097,
},
["Elekk Kill Credit"] = {
174098,
},
["Boar Kill Credit"] = {
174099,
},
["Clefthoof Kill Credit"] = {
174100,
},
["Tocco Bruciante"] = {
174108,
373869,
},
["Incendio Caserma"] = {
174109,
},
["Arti Allungati"] = {
174110,
174111,
},
["Cosmetic Small Fireball"] = {
174115,
},
["Raggio di Sangue"] = {
174119,
304591,
},
["Summon Windswept Ka'alu - Master"] = {
174121,
},
["Incendio Locanda"] = {
174122,
177671,
},
["Emofagia"] = {
174123,
},
["Pioggia di Sangue"] = {
174124,
294576,
294577,
294579,
294584,
294590,
311544,
311545,
311546,
311547,
454024,
454030,
454032,
},
["Aura di Dominazione"] = {
174126,
174128,
},
["UseKneeling"] = {
174127,
},
["Wave 1 Dialogue"] = {
174129,
},
["Successo di Ka'alu"] = {
174132,
},
["Sibilo Snervante"] = {
174135,
},
["Garrison - Attack - Horde Infiltrator"] = {
174136,
178668,
},
["Wave 2 Dialogue"] = {
174138,
},
["Wave 3 Dialogue"] = {
174142,
},
["Grosso Fuoco"] = {
174150,
},
["Urlo dei Cantaguerra"] = {
174151,
},
["Spruzzo di Icore"] = {
174152,
},
["Urlo della Sottomissione"] = {
174162,
},
["Garrison - Attack - Mineral Thief"] = {
174175,
},
["Controllo Reputazione"] = {
174179,
174180,
174181,
174182,
174187,
174199,
174200,
174201,
174202,
174203,
174224,
174225,
174227,
174228,
174229,
174230,
174231,
174232,
174233,
174234,
174235,
174236,
174237,
174238,
174636,
174638,
174639,
174640,
174641,
174642,
174644,
174645,
174646,
174647,
174648,
174649,
174651,
174652,
174653,
174654,
174655,
174656,
174657,
174658,
174659,
174660,
174661,
174663,
174666,
174667,
174668,
174669,
174670,
174671,
174672,
174673,
174674,
174675,
174676,
174677,
174678,
174679,
174680,
174681,
174682,
174683,
174684,
174685,
174686,
174687,
174688,
174689,
174692,
174693,
174694,
174695,
174696,
174697,
174698,
174699,
174700,
174701,
174702,
174703,
},
["Abilità di Tormmok - Avatar"] = {
174189,
},
["Human Credit"] = {
174190,
},
["Dwarf Credit"] = {
174191,
},
["Night Elf Credit"] = {
174192,
},
["Gnome Credit"] = {
174193,
},
["Draenei Credit"] = {
174194,
},
["Worgen Credit"] = {
174195,
},
["Pandaren Credit"] = {
174196,
174284,
},
["Presa Radiante"] = {
174205,
174206,
174207,
},
["Breccia Sacra"] = {
174214,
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
["Remove String_ID"] = {
174226,
},
["Riaddestramento Seguace"] = {
174254,
},
["Selezione Nemesi degli Orchi"] = {
174255,
},
["Selezione Nemesi dei Non Morti"] = {
174256,
},
["Selezione Nemesi dei Tauren"] = {
174257,
},
["Selezione Nemesi dei Troll"] = {
174258,
},
["Selezione Nemesi degli Elfi del Sangue"] = {
174260,
},
["Selezione Nemesi dei Goblin"] = {
174262,
},
["Ciclone Fiammeggiante"] = {
174265,
174543,
174715,
},
["Charge N 25yd"] = {
174270,
},
["Charge NE 25yd"] = {
174271,
},
["Charge NW 25yd"] = {
174272,
},
["Carica Rabbiosa"] = {
174273,
174274,
174275,
174276,
174277,
465328,
471442,
},
["Orc Credit"] = {
174278,
},
["Forsaken Credit"] = {
174279,
},
["Troll Credit"] = {
174280,
},
["Tauren Credit"] = {
174281,
},
["Blood Elf Credit"] = {
174282,
},
["Goblin Credit"] = {
174283,
},
["Creazione Cuore di Orco"] = {
174285,
},
["Creazione Cuore di Troll"] = {
174286,
},
["Creazione Cuore di Non Morto"] = {
174287,
},
["Creazione Cuore di Tauren"] = {
174288,
},
["Creazione Cuore di Elfo del Sangue"] = {
174289,
},
["Creazione Cuore di Goblin"] = {
174291,
},
["Ricetta Creativa: Anguilla alla Griglia"] = {
174308,
},
["Ricetta Creativa: Zuppa di Pescecauto"] = {
174309,
},
["Ricetta Creativa: Banchetto Salmastro"] = {
174310,
},
["Ricetta Creativa: Banchetto al Sangue"] = {
174311,
},
["Ricetta Creativa: Prosciutto dei Roccianera"] = {
174312,
},
["Ricetta Creativa: Barbecue dei Roccianera"] = {
174313,
},
["Ricetta Creativa: Zuppa di Storione"] = {
174314,
},
["Ricetta Creativa: Talbuk Scottato in Padella"] = {
174315,
},
["Ricetta Creativa: Zuppa Gelata"] = {
174316,
},
["Ricetta Creativa: Crocchette di Eleotride Grasso"] = {
174317,
},
["Ricetta Creativa: Brasato di Bestia dei Fiumi"] = {
174318,
},
["Ricetta Creativa: Eleotride Ripieno"] = {
174319,
},
["Ricetta Creativa: Calamari Flambé"] = {
174320,
},
["Ricetta Creativa: Frittelle di Rylak"] = {
174321,
},
["Ricetta Creativa: Frittelle di Calamari"] = {
174322,
},
["Ricetta Creativa: Salsicce di Mammuceronte"] = {
174323,
},
["Ricetta Creativa: Guazzetto di Gorgrond"] = {
174324,
},
["Ricetta Creativa: Scorpione al Vapore"] = {
174325,
},
["Ricetta Creativa: Bistecca di Elekk"] = {
174326,
},
["Ricetta Creativa: Spadellata di Talador"] = {
174327,
},
["Great-Tusk Kill Credit"] = {
174335,
174336,
},
["Rakkiri Kill Credit"] = {
174337,
174338,
},
["Riplash Kill Credit"] = {
174339,
174340,
174341,
},
["Gezz'ran Kill Credit"] = {
174342,
174343,
174344,
174345,
},
["Bulbapore Kill Credit"] = {
174346,
174347,
174348,
174349,
},
["Ogre Kill Credit"] = {
174350,
174351,
174352,
174353,
174354,
174355,
},
["Roc Kill Credit"] = {
174356,
174357,
174358,
174359,
174360,
174361,
},
["Orc Kill Credit"] = {
174362,
174363,
174364,
174365,
174366,
174367,
},
["Moth Kill Credit"] = {
174368,
174369,
174370,
174371,
174372,
174373,
},
["Elemental Kill Credit"] = {
174374,
174375,
174376,
174377,
174378,
174379,
},
["Arma a Due Mani Equipaggiata"] = {
174385,
},
["Worm Kill Credit"] = {
174387,
174388,
174389,
174390,
174391,
174392,
},
["Consumo Muschio"] = {
174393,
},
["Raccolta Armi"] = {
174397,
1242253,
1251424,
1295930,
},
["Scudo Equipaggiato"] = {
174398,
},
["Attivazione Sentinella"] = {
174400,
},
["Vilnova"] = {
174403,
192547,
206517,
220627,
223395,
237308,
238643,
474240,
1223906,
},
["Nucleo Congelato"] = {
174404,
174405,
189179,
190509,
195446,
195448,
196913,
288980,
338325,
1292228,
1293880,
1293883,
},
["Taglio Massiccio"] = {
174409,
},
["Tiro Letale"] = {
174411,
272935,
272936,
272940,
348726,
},
["Grandinata di Proiettili"] = {
174413,
174414,
184800,
184802,
184804,
},
["Creazione Modulo del Cristallo Arcano"] = {
174418,
},
["Aculei Inchiodanti"] = {
174423,
},
["Catene di Ferro"] = {
174424,
174425,
179753,
292942,
312080,
346255,
346444,
346811,
346812,
347163,
},
["Missile FX [INTERNAL ONLY]"] = {
174426,
},
["Rabbia del Piccolo Verme"] = {
174427,
},
["Fonte Fatua"] = {
174434,
174435,
174437,
},
["Fiala Debilitante"] = {
174436,
},
["Mazzata Feroce"] = {
174439,
},
["Sigillo della Mano Nera"] = {
174441,
174443,
174444,
},
["Polverizzato"] = {
174452,
1257094,
},
["Carica Inarrestabile"] = {
174461,
174462,
174465,
174466,
330962,
330963,
334948,
1243993,
},
["Pugno in Faccia"] = {
174467,
},
["Verme Supremo"] = {
174471,
},
["Scudo di Sangue Corrotto"] = {
174474,
},
["Sfera di Sangue Corrotta"] = {
174480,
},
["Impulso Solare"] = {
174487,
174488,
174489,
174490,
},
["Spezzettatore X-5023"] = {
174501,
},
["Protocollo P.E.D.A.T.A."] = {
174502,
174504,
},
["Protocollo Sublimega-Z"] = {
174506,
},
["Rally To Party"] = {
174507,
178158,
178159,
},
["Tap Unit"] = {
174508,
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
["Radice Fungina"] = {
174523,
174526,
174527,
},
["Bel Pescetto!"] = {
174524,
},
["Debug - Garrison - Attack - Cat Mark Red"] = {
174525,
},
["Pescepena"] = {
174528,
},
["Abilità di Illona - Guardiano dei Re Antichi"] = {
174537,
},
["Transcendence Teleport Visual Only"] = {
174542,
},
["Ombra delle Ceneri"] = {
174547,
},
["Abilità di Aeda - Evocazione: Infernale"] = {
174550,
},
["Uova di Pesce"] = {
174551,
},
["Abilità di Delvar - Soffio di Sindragosa"] = {
174553,
},
["Distruzione Totem dei Cantaguerra"] = {
174554,
},
["Abilità di Vivianne - Meteora"] = {
174557,
},
["Abilità di Ishaal - Ultimi Riti"] = {
174560,
},
["Abilità di Leorajh - Brama di Sangue Primordiale"] = {
174562,
},
["Fioritura Fungo"] = {
174563,
174565,
178952,
},
["Aggiustatura Armatura"] = {
174566,
},
["Non Così in Fretta"] = {
174567,
174568,
174571,
},
["Stimolazione Commerciante"] = {
174569,
},
["Danni da Arcano"] = {
174576,
},
["Morto"] = {
174577,
262458,
265629,
405307,
408284,
415697,
440307,
456679,
},
["Attizzamento Fiamme"] = {
174579,
174580,
329425,
329426,
393827,
402887,
402909,
402966,
},
["World Broadcast Text Test"] = {
174582,
},
["Evocazione: Facchino"] = {
174583,
174603,
},
["Evocazione: Totem Sciamanico"] = {
174584,
174585,
},
["Falce Mietitrice"] = {
174586,
275355,
275359,
324079,
324424,
},
["Summon Beam Bunny"] = {
174588,
},
["Lama del Carnefice"] = {
174589,
},
["Laser di Coda"] = {
174590,
174591,
},
["Consumo Costolette"] = {
174594,
},
["Consumo Pollo"] = {
174598,
174778,
197742,
243870,
370740,
403448,
},
["Lama Mietitrice"] = {
174599,
},
["Evocazione: Cassa"] = {
174602,
256909,
369529,
369805,
},
["Anima di Fuoco"] = {
174604,
174612,
174623,
},
["Phantasmal Weapons Spawn"] = {
174605,
},
["Evocazione Arma Ectoplasmica"] = {
174608,
},
["Pescepallido Cieco"] = {
174613,
},
["Frattura Ventosa"] = {
174614,
},
["A Worthy Vessel: Terokk Transforms"] = {
174616,
},
["Seguace: Thisalee Alacorvina"] = {
174618,
},
["Seguace: Choluna"] = {
174619,
},
["Branco Spettrale"] = {
174620,
174621,
174622,
},
["Pietrificato!"] = {
174624,
200434,
461897,
},
["Ritorno Spettrale"] = {
174625,
174626,
},
["Carovana degli Altomaglio"] = {
174630,
176184,
},
["Cristalli Risonanti"] = {
174634,
},
["Corno Perduto di Nesingwary"] = {
174650,
},
["Pergamena di Invocazione: Yu'lon, la Serpe di Giada"] = {
174662,
},
["Invoke Yu'lon Visual"] = {
174691,
},
["Debug - Garrison - Spellbar - Test Walla"] = {
174705,
},
["Chili della Legione"] = {
174707,
},
["Palingenesi di Yu'lon"] = {
174710,
174711,
},
["Asce Rotanti"] = {
174717,
174720,
264114,
264141,
266206,
1297311,
1300768,
1301203,
1301560,
},
["Vilbomba"] = {
174721,
174724,
174725,
181753,
229618,
229619,
229620,
229677,
229678,
233620,
},
["Sacco di Bombe Innescate"] = {
174726,
},
["Grab Gun"] = {
174728,
},
["Raffica di Palle di Fuoco Vile"] = {
174730,
174733,
},
["Ammasso di Bombe Accese"] = {
174731,
},
["Ascia in Faccia!"] = {
174734,
},
["Tumore Fungino"] = {
174735,
174739,
174741,
174742,
174743,
},
["Ascia Ballerina"] = {
174744,
174757,
},
["Vincolo di Morte"] = {
174745,
174746,
174747,
174748,
274611,
},
["Evocazione: Demonio Ardente"] = {
174749,
},
["Sussurro ad Azuka"] = {
174751,
},
["Evocazione: Demonio d'Ombrofuoco"] = {
174753,
},
["Sfere Arcane"] = {
174755,
174756,
},
["Calcio Gigantesco"] = {
174758,
198549,
},
["Asce di Pokhar"] = {
174759,
},
["Corno da Segnalazione"] = {
174760,
329686,
350199,
},
["Aura del Rylak"] = {
174762,
174763,
},
["Nuvola di Polvere Terrestre"] = {
174764,
246785,
454926,
464653,
},
["Incenerimento Missiva"] = {
174765,
},
["Missiva dei Sargerei"] = {
174766,
},
["Coliseum Launcher"] = {
174767,
},
["Evocazione: Pergamena"] = {
174771,
174772,
},
["Fumi di Scarico"] = {
174773,
174774,
468147,
468149,
468713,
1216987,
},
["Rutto Putrido"] = {
174775,
318949,
326175,
326177,
334927,
338679,
338706,
339347,
},
["Urto Fetido"] = {
174777,
},
["Send Local Event 42929 to Headhunter"] = {
174783,
},
["Crescita Rigenerativa"] = {
174787,
},
["Coliseum Debug"] = {
174789,
},
["Esplosione Cavitazionale"] = {
174793,
276785,
},
["Stampede Tremor"] = {
174797,
},
["Raider Sack Cosmetic"] = {
174799,
},
["Garrison - Attack - Shadowmoon - Summon Summoning Circle Parent"] = {
174800,
},
["Esplosione Bottino"] = {
174805,
175039,
175040,
175041,
},
["Garrison - Attack - Shadowmoon- Summoning Circle Spawn Aura"] = {
174813,
},
["Garrison - Attack - Shadowmoon- Summoning Circle"] = {
174814,
},
["Viperlash Vignette Conversation"] = {
174815,
},
["Garrison - Attack - Shadow Council - Summon Circle - Despawn Nearby Nodes"] = {
174818,
},
["Elmo di Khaano"] = {
174819,
},
["Artiglio Nero di Sethe"] = {
174822,
},
["Collana di Denti di Garn"] = {
174823,
},
["Magus della Guarnigione"] = {
174827,
},
["Manuale: Ballerino"] = {
174828,
},
["Manuale: Esperto di Hearthstone"] = {
174829,
},
["Avvolgimento"] = {
174830,
174831,
321392,
321396,
321397,
322174,
},
["Attacco a Nuoto"] = {
174836,
},
["Cannone a Semi"] = {
174839,
},
["Grazie!"] = {
174841,
469405,
},
["Polline Reattivo"] = {
174842,
},
["Raffica di Dardi di Lava Vile"] = {
174843,
},
["Taglio Debilitante"] = {
174844,
},
["Death Checker"] = {
174846,
},
["Abandon \"Salvaging the Situation\""] = {
174851,
},
["Assalto Infernale"] = {
174858,
189110,
189111,
189112,
207965,
208461,
217392,
226778,
248664,
248715,
248716,
248720,
269778,
320791,
343016,
1220888,
1223602,
1223606,
1223608,
1223619,
1225483,
1227113,
1227115,
1227340,
1227380,
1230539,
1233670,
1233672,
1233674,
1246551,
},
["Detonazione Nucleo"] = {
174859,
},
["Piranha Selvaggio Crudo"] = {
174862,
},
["Schiacciamento Uova"] = {
174866,
174870,
175060,
},
["Trasporto Minerale"] = {
174871,
450692,
},
["Canalizzazione di Fuoco"] = {
174883,
},
["Bonus di Tormmok: Signore delle Armi"] = {
174886,
},
["Bonus di Illona - Luce Guida"] = {
174887,
},
["Bonus di Aeda: Rituale d'Evocazione"] = {
174889,
},
["You're being moved"] = {
174890,
},
["Assalto di Wibson!"] = {
174891,
},
["Nascosto Dietro Wibson"] = {
174895,
},
["Acido Vomitato"] = {
174898,
1262616,
1262645,
1262649,
1262653,
1262655,
},
["Ira di Wibson"] = {
174899,
},
["Mine di Scorie Instabili"] = {
174900,
174901,
174902,
174903,
174911,
175199,
},
["Bonus di Delvar - Portale della Morte"] = {
174904,
},
["Coliseum Faction Override"] = {
174906,
},
["Catene di Garrosh"] = {
174907,
},
["Bonus di Vivianne: Portale della Guarnigione"] = {
174909,
},
["Mina di Scorie Instabile"] = {
174910,
},
["Richiamo Morditore Spinacida"] = {
174912,
174929,
},
["Reliquie dei Cantaguerra"] = {
174913,
},
["Accensione!"] = {
174914,
192561,
238485,
239221,
239223,
239224,
239227,
377060,
377061,
377062,
455443,
455480,
},
["Kill Command: Wibson"] = {
174915,
},
["Resti di Cantaguerra"] = {
174918,
},
["Garrison - Attack - Intro Sound - Terrified Townie, Alliance Male"] = {
174919,
},
["Tomo Rubato dei Draenei"] = {
174920,
},
["Resti di Cucciolo di Lupo"] = {
174922,
},
["Osso Mangiucchiato"] = {
174924,
},
["Bonus di Ishaal - Corvo del Corriere"] = {
174927,
},
["Esplosione di Foglie"] = {
174931,
176291,
},
["Tiro Aggiuntivo di Lancio Impalante"] = {
174933,
},
["Acqua Rinvigorente"] = {
174934,
},
["Pieno di Scorie Acide!"] = {
174935,
},
["Monsone di Spine"] = {
174936,
174937,
},
["Mucchio di Terra"] = {
174942,
},
["Evocazione: Resti di Cantaguerra"] = {
174946,
},
["Vilpotenziamento"] = {
174947,
180785,
181831,
183207,
183783,
183784,
183900,
183903,
183906,
185300,
186675,
193744,
219336,
220095,
234069,
245642,
251467,
362994,
},
["Evocazione: Resti di Cucciolo di Lupo"] = {
174948,
},
["Evocazione: Osso Mangiucchiato"] = {
174949,
},
["Rituale Runico"] = {
174950,
},
["Maledizione della Legione"] = {
174952,
181275,
181276,
183325,
},
["Invocazione Diabolica"] = {
174953,
},
["Ruggito degli Scuotiterra"] = {
174954,
},
["Garrison - Attack - Intro Sound - Shadowmoon Summoner"] = {
174960,
},
["Garrison - Attack - Intro Sound - Horde Opportunist"] = {
174963,
},
["Bonus di Leorajh: Oratore del vento"] = {
174965,
},
["Unused"] = {
174966,
194092,
247820,
302140,
429884,
429886,
},
["Winner Broadcast"] = {
174969,
},
["Nagrand: Taxi Node Alliance"] = {
174970,
},
["Nagrand: Taxi Node Horde"] = {
174972,
},
["Seguace: Aknor Grandacciaio"] = {
174973,
},
["Seguace: Sacerdote dell'Artiglio Ishaal"] = {
174975,
},
["Tempesta Instabile"] = {
174976,
174981,
217491,
217556,
217562,
217575,
394860,
394862,
394866,
394867,
396821,
},
["Garrison - Reset Guard Race"] = {
174977,
},
["Illusione: Succhiasangue"] = {
174979,
217262,
},
["Rivestimento di Acido Scivoloso"] = {
174980,
174982,
},
["Mena e Depreda"] = {
174983,
},
["Seguace: Leeroy Jenkins"] = {
174984,
},
["Spada di Tormmok"] = {
174985,
175019,
},
["Pensieri Frammentati"] = {
174988,
},
["Contusione Sciamante"] = {
174989,
},
["Seguace: Guardia dell'Artiglio Kurekk"] = {
174991,
},
["Evocazione: Pungitori Sciamafoglia"] = {
174993,
},
["Aria Caustica"] = {
174994,
},
["Flusso Purificatore"] = {
174996,
},
["Soffio Ronzante"] = {
174997,
},
["Tank Healing"] = {
175000,
},
["Arma Incantata"] = {
175007,
201828,
201829,
},
["Slurrrp"] = {
175008,
},
["Slurp"] = {
175009,
282087,
290290,
372502,
392007,
1270771,
},
["Seguace: Delvar Pugnoferreo"] = {
175015,
176224,
},
["Seguace: Leorajh"] = {
175017,
},
["Test Flask"] = {
175021,
},
["Seguace: Ziri'ak"] = {
175025,
},
["Spruzzo Disgustoso"] = {
175027,
},
["Evocazione Arcana"] = {
175028,
175029,
},
["Legendary Test Spell [INTERNAL ONLY]"] = {
175030,
},
["Warspear Outpost to Stormshield Hold"] = {
175042,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 3 Intro] Shadowmoon"] = {
175053,
},
["Campione del Colosseo"] = {
175059,
176747,
},
["Affettamento Accurato"] = {
175064,
175066,
175067,
175068,
},
["Tic"] = {
175069,
274430,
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
["Goren Mordicchiante"] = {
175075,
},
["Illusione: Terra Benefica"] = {
175076,
217446,
},
["Illusione: Roccia Dura"] = {
175078,
217449,
},
["Nibbler Submerge"] = {
175082,
},
["Illusione: Guarigione"] = {
175085,
217264,
},
["Illusione: Canto del Fiume"] = {
175086,
},
["Scoria Animata"] = {
175088,
175089,
175091,
175941,
175954,
175963,
},
["Update Resources on Apply"] = {
175090,
},
["Stendardo da Battaglia del Comandante"] = {
175092,
175095,
},
["Ricompensa"] = {
175093,
175094,
178365,
178366,
384914,
384965,
385093,
395081,
397191,
461316,
},
["Pelle di Ferro"] = {
175097,
},
["Sangue Profanato"] = {
175098,
175101,
},
["Dardo di Rugiada"] = {
175099,
},
["Razzo Massiccio"] = {
175100,
175106,
182437,
},
["Esplosivi Personali"] = {
175109,
175114,
175137,
182438,
182443,
182453,
182699,
},
["Boccata d'Acqua"] = {
175112,
},
["Soffio di Fuocospirito"] = {
175124,
},
["Utilizzo Protogronn"] = {
175125,
},
["Coliseum Off-Limits"] = {
175126,
},
["Start P2 (Damaged Floor)"] = {
175127,
},
["Missili Sciamanti"] = {
175128,
175130,
175131,
175133,
175134,
175138,
182439,
182440,
182454,
182455,
182456,
182457,
},
["Melma Esplosiva"] = {
175129,
175140,
175141,
},
["Rabbia Infetta"] = {
175142,
},
["When All Is Aligned - See Quest Invis 5"] = {
175143,
},
["Frantumatore Tagliente"] = {
175147,
175148,
175149,
175150,
},
["Millezanne"] = {
175151,
},
["Frenesia di Zannaron"] = {
175153,
},
["Vincolo del Branco"] = {
175154,
},
["Ready 2HL"] = {
175155,
},
["Pinzata Dolorosa"] = {
175156,
},
["Stormshield Hold to Warspear Outpost"] = {
175157,
177799,
},
["Outcasts Exalted Quest Launch"] = {
175159,
},
["Outcasts Exalted Quest Pusher"] = {
175160,
},
["Spruzzo di Bolle"] = {
175161,
419086,
419130,
},
["Illusione: Fiamme di Ragnaros"] = {
175165,
217451,
},
["Campo di Vuoto"] = {
175174,
175177,
175181,
175183,
1235726,
},
["Distruzione delle Terrazze"] = {
175178,
178300,
},
["Terreno Acido"] = {
175179,
},
["Scomparsa di Maraad"] = {
175180,
},
["Forcecast Summon Ore Protector - Ashran"] = {
175185,
},
["Discesa dell'Oscurità"] = {
175191,
175193,
},
["Destruction of the Terraces - cancel scene"] = {
175198,
178295,
},
["Garrison - Standard Bearer - Horde - Summon Shieldman"] = {
175200,
},
["Garrison - Standard Bearer - Horde - Summon Shieldmaiden"] = {
175202,
},
["Banchetto Selvaggio"] = {
175215,
},
["Pugnali Avvelenati"] = {
175236,
175240,
277989,
277990,
},
["Garrison - Standard Bearer - Alliance (self)"] = {
175237,
},
["Garrison - Standard Bearer - Alliance"] = {
175238,
},
["Saliva Paralizzante"] = {
175241,
},
["Set Health (Random 65%-85%)"] = {
175248,
244972,
},
["Krasarang non basta"] = {
175256,
},
["Grown Goren Submerge"] = {
175258,
},
["Lacerazione Arcana"] = {
175270,
},
["Forcecast Summon Fireweed Herb Protector - Ashran"] = {
175277,
},
["Forcecast Summon Frostweed Herb Protector - Ashran"] = {
175278,
},
["Soppressione Arcuata"] = {
175279,
},
["Forcecast Summon Talador Orchid Herb Protector - Ashran"] = {
175280,
},
["Forcecast Summon Gorgond Flytrap Herb Protector - Ashran"] = {
175281,
},
["Forcecast Summon Starflower Herb Protector - Ashran"] = {
175282,
},
["Forcecast Summon Nagrand Arrowbloom Herb Protector - Ashran"] = {
175284,
},
["Trasporto Cassa di Contenimento delle Scorie"] = {
175285,
},
["Armatura del Vuoto"] = {
175286,
},
["Conversazione Sean Marbianco"] = {
175288,
},
["Lancio Cassa di Contenimento delle Scorie"] = {
175290,
},
["Esplosione Scoria"] = {
175295,
},
["Darkness Falls: Instantly Despawn Personal Phase"] = {
175298,
},
["Soffio di Cenere"] = {
175302,
},
["Dark Side of the Moon: Instantly Despawn Personal Phase"] = {
175304,
},
["Segnalamento Missione"] = {
175306,
175313,
175344,
175346,
175350,
268254,
275710,
},
["Tempesta Azzurra"] = {
175317,
175318,
175334,
},
["Start Conversation"] = {
175319,
175320,
175322,
175323,
175324,
175325,
175326,
175327,
175775,
175776,
196954,
198417,
222500,
222525,
243326,
243571,
257353,
257360,
257361,
257362,
257365,
270135,
270138,
277127,
279106,
279107,
279113,
281483,
289130,
289136,
289455,
290018,
290126,
301801,
301932,
301967,
302785,
304195,
320643,
332715,
340775,
341211,
342336,
343471,
344256,
344409,
352437,
352770,
352989,
352990,
410921,
410922,
410923,
410924,
410925,
410926,
410927,
410928,
410929,
},
["Furia di Kromog"] = {
175329,
175330,
175331,
},
["Suono dei Razzi"] = {
175333,
},
["Urto di Sangue"] = {
175335,
178820,
472216,
1214897,
},
["\"Seeking the Truth\" - spawn check"] = {
175357,
},
["Ossa Incantate"] = {
175359,
},
["Rantolo del Terrore"] = {
175360,
},
["The Talon King: Bonus Objective Blocker Aura"] = {
175361,
},
["Sanketsu"] = {
175364,
},
["Lusinga di Nat"] = {
175369,
},
["Pestaggio dei Cadaveri"] = {
175373,
},
["Bodyguard Visual"] = {
175374,
175375,
175376,
175380,
175382,
175383,
175384,
175385,
},
["Ready 1H"] = {
175387,
},
["Tarocco dell'Oceano"] = {
175389,
},
["Tarocco Ridente"] = {
175390,
},
["Tracking Quest - See Rexxar Quest Giver 002 (Complete Quest)"] = {
175391,
},
["Tarocco Selvaggio"] = {
175392,
},
["Tracking Quest - See Rexxar Quest Giver 002 (Clear Quest)"] = {
175393,
},
["In Balcony B"] = {
175398,
},
["In Balcony A"] = {
175399,
},
["Mazzuolatore di Ferro"] = {
175400,
175401,
},
["Soffio di Lava Turbinante"] = {
175407,
175408,
},
["Benedizione di K'ure"] = {
175409,
},
["Potenza Incandescente"] = {
175410,
175411,
175412,
},
["Akatha Cosmetics"] = {
175413,
},
["SCAVA!!!"] = {
175415,
},
["Travestimento Scaltro"] = {
175416,
175819,
},
["No Resurrect Aura"] = {
175422,
},
["Vibrazione Tellurica"] = {
175428,
257747,
259721,
304196,
304199,
304201,
},
["Benedizione di K'ara"] = {
175431,
175432,
},
["Potenziamento Solido"] = {
175439,
},
["Clear No Resurrect Aura"] = {
175440,
},
["Presa Frantumante"] = {
175443,
175444,
175452,
204611,
204613,
204643,
204644,
204645,
204646,
204649,
204650,
204651,
204658,
258149,
258151,
258152,
},
["Benedizione di D'ore"] = {
175446,
175448,
175449,
},
["Tritaossa"] = {
175453,
175454,
204892,
204903,
},
["Potenziamento Iperattivo"] = {
175456,
},
["Potenziamento Concentrato"] = {
175457,
},
["Aiutante Schiavo"] = {
175460,
},
["Taglio Sadico"] = {
175461,
},
["Spazzata Contundente"] = {
175462,
},
["Frenesia Sadica"] = {
175463,
},
["Carezza"] = {
175466,
175469,
224326,
255537,
261363,
277560,
293081,
312368,
321337,
327075,
333610,
333902,
337459,
339596,
340628,
346145,
356297,
358343,
358349,
358354,
358355,
358646,
359138,
366286,
366763,
366812,
366979,
367319,
373227,
375502,
381914,
382575,
382727,
383177,
383712,
384569,
384984,
386060,
389154,
389957,
390584,
391472,
391971,
392904,
394200,
405390,
406024,
410732,
427686,
428973,
431876,
438995,
456849,
457673,
457698,
467800,
470334,
473259,
473314,
1213580,
1223682,
1242794,
1259154,
1260584,
1263138,
1270728,
1276762,
1291365,
1292019,
1313809,
},
["Tossina Potente"] = {
175467,
},
["Scoperta Manufatto"] = {
175470,
},
["Dardo di Vilfuoco"] = {
175479,
180327,
228930,
234497,
237865,
242355,
251044,
340760,
342534,
423464,
},
["Vilpioggia"] = {
175480,
175484,
218760,
218761,
218762,
238306,
238307,
238312,
238313,
240231,
240232,
240637,
240642,
240652,
248326,
248329,
248332,
250554,
},
["Scarica di Magma"] = {
175481,
407354,
407357,
464362,
},
["Ordini di Battaglia"] = {
175482,
175485,
},
["Frantumazione di Magma"] = {
175483,
},
["Vilvampa"] = {
175487,
175488,
175489,
},
["Attacco Pallido"] = {
175491,
175505,
},
["Pallido Vicino"] = {
175492,
175504,
},
["Magnarok Kill Credit"] = {
175493,
175580,
177658,
},
["Teletrasporto: Inizio del Colosseo"] = {
175494,
},
["Fiamma Distorta"] = {
175495,
175497,
175501,
175506,
},
["Cancel Invalid Auras"] = {
175496,
},
["A Worthy Vessel: Abandon"] = {
175508,
},
["Luce Guida"] = {
175509,
175511,
175516,
181197,
181198,
293726,
293727,
294216,
294219,
294371,
1248423,
},
["Carta di Hearthstone Autografata"] = {
175513,
},
["Pick Consume Target"] = {
175514,
},
["Player On Balcony A"] = {
175515,
},
["Player On Balcony B"] = {
175518,
},
["Essenza del Fuoco"] = {
175519,
175600,
},
["Scatto del Murloc"] = {
175520,
175521,
175523,
175524,
179088,
},
["Portale: Guarnigione"] = {
175522,
175525,
},
["Dummy Interact (Looting)"] = {
175534,
},
["Guarigione Arcana"] = {
175535,
},
["Prima Volta nella Guarnigione"] = {
175536,
},
["Giù!"] = {
175537,
175538,
175889,
175890,
463675,
},
["Comunione col Vuoto"] = {
175539,
},
["Firaga Kill Credit"] = {
175541,
},
["Intervento Divino"] = {
175552,
175553,
175893,
348505,
},
["Abbraccio di Terokk"] = {
175560,
175561,
175921,
},
["Riaccensione..."] = {
175568,
},
["Spenta!"] = {
175569,
175602,
},
["Pioggia di Lance"] = {
175570,
175571,
175572,
175574,
184453,
184455,
184459,
1235596,
1235597,
1235611,
},
["Fame Jets Visual"] = {
175575,
},
["Essenza del Fuoco Gocciolata"] = {
175582,
},
["Fiammata Vivente"] = {
175583,
175585,
},
["Goccia di Essenza del Fuoco"] = {
175584,
},
["Chiamata del Vuoto"] = {
175589,
201864,
201867,
251468,
251469,
261413,
271700,
276959,
293947,
293948,
293959,
293980,
293982,
403973,
403977,
1228192,
1228325,
1234230,
1234236,
1234237,
1234238,
1237837,
1237868,
1237869,
1237875,
1246134,
1246135,
1251405,
1251409,
1252408,
1252412,
1255462,
1255465,
1255470,
1256787,
1263866,
1263867,
1263868,
1270923,
},
["Quest Invis 18"] = {
175591,
},
["Potenziamento d'Argonite"] = {
175592,
},
["Rifornimenti del Concilio: Fermezza"] = {
175595,
175669,
},
["Rifornimenti del Concilio: Velocità"] = {
175596,
175667,
},
["Rifornimenti del Concilio: Rinnovamento"] = {
175597,
175662,
},
["Balzo Divorante"] = {
175598,
},
["Artigli Corrotti"] = {
175601,
},
["Scoria Avvinghiante"] = {
175603,
175605,
},
["Salita a Lamacurva"] = {
175604,
},
["Frenesia Oscura"] = {
175607,
178586,
1303260,
1303261,
},
["Salita a Karabor"] = {
175608,
},
["Fiamma Svincolata"] = {
175609,
},
["Incendio Beni"] = {
175615,
},
["Unghiagelata"] = {
175617,
},
["Valore del Concilio"] = {
175623,
},
["Ferite Mortali Temibili"] = {
175624,
},
["Testata Ardente"] = {
175626,
},
["Artiglio degli Esiliati"] = {
175630,
},
["Teschio Beffardo"] = {
175632,
175639,
},
["Stendardo da Battaglia Motivante"] = {
175637,
176252,
176300,
176303,
176313,
176315,
},
["Freccia Arcana"] = {
175641,
399033,
417699,
},
["Runa della Disintegrazione"] = {
175648,
175654,
1236583,
1236711,
},
["Che il Fuoco vi... Riscaldi?"] = {
175655,
},
["Acirock"] = {
175659,
},
["Trasporto Pergamena"] = {
175660,
213399,
341380,
},
["That Was Entirely Unnecessary"] = {
175661,
},
["Rifornimenti del Concilio"] = {
175663,
},
["Imballo Minerale Esplosivo"] = {
175670,
},
["Sacco Vuoto"] = {
175671,
},
["Lancio Minerale Esplosivo"] = {
175672,
},
["Minerale Esplosivo"] = {
175674,
},
["Sciame di Pungicoda"] = {
175676,
175677,
},
["Controllo della Natura"] = {
175682,
},
["Respinta Ferina"] = {
175684,
},
["Potere Frenante"] = {
175686,
},
["Vuoto d'Anima"] = {
175694,
175695,
175696,
175698,
},
["Tecniche d'Inabilitazione"] = {
175697,
},
["Draco di Smeraldo"] = {
175700,
},
["Esplosione d'Assedio"] = {
175703,
175704,
175705,
175706,
175709,
},
["Evocazione: Canaglia Ardente"] = {
175711,
},
["Evocazione: Canaglia del Vilfuoco"] = {
175712,
},
["Evocazione: Ingannatore di Ombrofuoco"] = {
175713,
},
["Ruberia"] = {
175715,
182747,
},
["Derubato"] = {
175716,
175717,
175718,
},
["Maree di Sangue"] = {
175721,
175723,
175728,
},
["Item - 6.0 Reputation - Frostwolf Orcs - Honored - Trinket Proc Summon Guardian"] = {
175724,
},
["Lupo Bianco"] = {
175725,
},
["Detonazione di Vilfuoco"] = {
175729,
175730,
175744,
175769,
183853,
183856,
183860,
},
["Item - 6.0 Reputation - Council of Exarchs - Honored - Trinket Proc Summon Guardian"] = {
175732,
},
["Paladino della Protezione"] = {
175733,
},
["Item - 6.0 Reputation - Outcast Arakkoa - Honored - Trinket Proc Summon Guardian"] = {
175734,
},
["Guardia del Corpo Saberon"] = {
175735,
},
["Item - 6.0 Reputation - Steamwheedle Preservation Society - Honored - Trinket Proc Summon Guardian"] = {
175736,
},
["Item - 6.0 Reputation - Laughing Skull Orcs - Honored - Trinket Proc Summon Guardian"] = {
175738,
},
["Berserker dei Teschio Ridente"] = {
175739,
},
["Item - 6.0 Reputation - Sha'tari Defense - Honored - Trinket Proc Summon Guardian"] = {
175740,
},
["Golem degli Sha'tar"] = {
175741,
},
["Garrison - Standard Bearer - Set New Spot (Set Guards to Ignore Combat)"] = {
175746,
},
["Artigli Grossi e Cattivi"] = {
175747,
},
["Soffio di Scorie"] = {
175748,
175752,
196694,
207284,
226424,
},
["Prigione del Vento"] = {
175749,
},
["Cristallo Ardente"] = {
175750,
},
["Richiamo di Ser Chelotto"] = {
175753,
},
["Corsa di Ser Chelotto"] = {
175754,
},
["Distribuzione Cibo"] = {
175758,
175794,
},
["Suono Ticchettante"] = {
175759,
},
["Garrison - Guard (Battle Standard)"] = {
175760,
},
["Idolo degli Arakkoa"] = {
175761,
},
["Note Cartografiche di Draenor"] = {
175764,
},
["Vigore degli Ogron"] = {
175766,
176029,
},
["6.0 Pet Battles - Pet Supplies (Bulging)"] = {
175767,
},
["Ali degli Esiliati"] = {
175771,
},
["Mucchio di Macigni"] = {
175772,
176610,
},
["Ultra-refined Nutrient Sphere Cosmetic"] = {
175773,
},
["Gemme Rivelate"] = {
175777,
175778,
},
["Cassa Rivelata"] = {
175782,
175783,
},
["Minaccia Melme"] = {
175786,
},
["Pozione della Velocità Draenoriana"] = {
175790,
175853,
},
["Liberazione Lavoratore Arakkoa"] = {
175795,
},
["Decisamente Ben Nutrito"] = {
175797,
},
["Morale"] = {
175802,
178197,
},
["Fallimento"] = {
175803,
219420,
259471,
419581,
419590,
1323780,
},
["Idolo"] = {
175805,
},
["Collana"] = {
175807,
},
["Urto Affamato"] = {
175810,
},
["Sea Giant Temp FX"] = {
175813,
},
["Pozione dell'Azione Continua Draenoriana"] = {
175817,
175867,
299260,
},
["Feast (AI Cast)"] = {
175818,
},
["Rabbia Pura"] = {
175821,
},
["Evocazione: Martello"] = {
175822,
},
["Evocazione: Fallimento"] = {
175823,
},
["Evocazione: Idolo"] = {
175824,
},
["Evocazione: Collana"] = {
175825,
},
["Carica Affamata"] = {
175826,
175846,
354255,
354259,
465785,
465791,
},
["Energia Apexis"] = {
175838,
175843,
},
["Cammino Acquatico Draenoriano"] = {
175841,
},
["Incubi Illusori"] = {
175847,
},
["Summon Grulkor At Dead Heart"] = {
175852,
},
["Teletrasporto di Mar'gok"] = {
175855,
},
["Lava Dirompente"] = {
175857,
175878,
175882,
175883,
175886,
},
["Retake Faronaar: Libram of Fel Knowledge Impact"] = {
175864,
},
["Pozione dell'Invisibilità Draenoriana"] = {
175865,
},
["Elisir del Respiro Acquatico Draenoriano"] = {
175866,
},
["Pozione della Rabbia Pura"] = {
175868,
},
["Elisir del Cammino Acquatico Draenoriano"] = {
175869,
},
["Ladro di Sangue"] = {
175875,
175877,
},
["Segreto dell'Alchimia di Draenor"] = {
175880,
},
["Nova Demoniaca"] = {
175881,
},
["Distruzione Trofeo"] = {
175884,
},
["Floating Garmets"] = {
175885,
175908,
},
["Acquisizione Mappa del Tesoro: Landa di Fuocogelo"] = {
175887,
},
["Salto nella Fossa"] = {
175888,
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
["Runa della Decadenza"] = {
175899,
},
["Cosmetic - Sit and Cry Breakable"] = {
175902,
},
["Sterminio Ardente"] = {
175905,
},
["Misuratore della Noia di Mar'gok"] = {
175907,
},
["Bomba Psichica"] = {
175909,
175927,
302429,
302431,
},
["Fischietto del Capitano"] = {
175914,
},
["Secret Meeting Conversation"] = {
175916,
},
["Soffio dell'Annientamento"] = {
175922,
223204,
},
["Vilcometa"] = {
175928,
175929,
175930,
175933,
176044,
176045,
176046,
},
["Tendini Stirati"] = {
175934,
175935,
},
["Muscoli Tesi"] = {
175936,
175937,
},
["Super Frantumazione"] = {
175953,
},
["Summon Nat Pagle - Draenor Fishing - Garrison Perk"] = {
175955,
},
["Urto Tremante"] = {
175956,
197816,
208730,
211186,
211190,
211193,
217733,
278595,
},
["Ping Summoner"] = {
175958,
240669,
249282,
273033,
316352,
},
["Zanne Velenose"] = {
175960,
254281,
274590,
316915,
316917,
369417,
369419,
},
["Cosmetic Axe Throw"] = {
175961,
175962,
},
["Clear Quest"] = {
175965,
175966,
175967,
175968,
175970,
175971,
175972,
225108,
225113,
233096,
},
["Pioggia di Scorie"] = {
175981,
175982,
},
["Rain of Slag Visual"] = {
175983,
175985,
},
["Conversione Demoniaca"] = {
175984,
},
["Evocazione: Demone Convertito"] = {
175989,
},
["Grossa Birra del Grosso Grob"] = {
175990,
},
["Ululato della Morte"] = {
175992,
},
["Forza Goffa"] = {
175993,
},
["Frostfire Finale Cinematic"] = {
175994,
175995,
175996,
},
["Viticci Selvatici"] = {
176001,
176004,
},
["Cosmetic Axe Throw Kill"] = {
176007,
},
["Innalzamento Pilastri di Fuoco"] = {
176008,
329419,
},
["Ira Demoniaca"] = {
176009,
176932,
177888,
193439,
193440,
386601,
386702,
},
["Crescita Mandragora Selvatica"] = {
176013,
176014,
},
["Libro della Rinascita"] = {
176021,
},
["Sempre Più Arrabbiato"] = {
176023,
176024,
241594,
},
["Corona di Lava"] = {
176025,
176027,
192571,
192631,
193353,
193354,
213212,
213216,
},
["Zefiro del Vuoto"] = {
176030,
176036,
},
["Lingua di Fuoco"] = {
176031,
176032,
176033,
176034,
176038,
176039,
194084,
216267,
228226,
228227,
228228,
295541,
295543,
},
["Assalto Triplo"] = {
176043,
413487,
413489,
466446,
466449,
466452,
466456,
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
["Give Ketya Shrediron Quest Credit"] = {
176063,
},
["Spore Funeste"] = {
176064,
},
["Assalto della Fenice"] = {
176066,
176086,
282039,
282043,
284388,
284389,
284390,
284392,
284561,
287163,
},
["Indietro nel Tempo: Terre Devastate"] = {
176068,
},
["Player Health Watcher"] = {
176073,
},
["Seguace: Guardaboschi Oscura Velonara"] = {
176075,
},
["Bersaglio della Torre della Magia"] = {
176076,
},
["Cast Flash of Light"] = {
176077,
},
["Cast Lay on Hands"] = {
176078,
},
["Spezzavolontà"] = {
176079,
188763,
227670,
227672,
237585,
253624,
322823,
323024,
323026,
1264367,
1296733,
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
["Fiamme della Fenice"] = {
176098,
194466,
224637,
257541,
257542,
420182,
420183,
450463,
450506,
1251907,
1251908,
},
["Seguace: Hulda Lamaombra"] = {
176101,
},
["Ossessione su Maladaar"] = {
176102,
176103,
},
["Istruzioni"] = {
176104,
},
["Missili Evita-Rylak"] = {
176105,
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
["Trasformazione: Genio della Lampada"] = {
176110,
},
["Tonico Curativo del Combattente"] = {
176114,
230038,
},
["Zoccolo Infausto"] = {
176118,
326400,
},
["Sabbie Pungenti"] = {
176119,
176461,
177462,
},
["Vortice di Coltelli"] = {
176120,
176122,
176135,
},
["Fuoco Instabile"] = {
176121,
176123,
230031,
394299,
394300,
394301,
394302,
425241,
},
["Tiro Velenoso"] = {
176124,
},
["Attività vulcanica"] = {
176130,
176132,
176149,
},
["Cucciolo di Pavone di Verdeterno"] = {
176137,
},
["Compagno della Sentinella"] = {
176140,
},
["Scoria Indurita"] = {
176141,
},
["Uccisione Elementale"] = {
176143,
},
["Esposto"] = {
176145,
331989,
430199,
430240,
},
["Ricaduta Vulcanica"] = {
176146,
176150,
},
["Lancio del Colosseo"] = {
176148,
},
["Sussurri della Pazzia"] = {
176151,
385481,
},
["La Fortuna Aiuta gli Audaci"] = {
176153,
176154,
},
["Flag Players for Freebie Queue"] = {
176155,
},
["Tanaan Intro Finale Cinematic"] = {
176159,
177078,
177079,
},
["Trasformazione: Mrs Doubtfire"] = {
176161,
},
["Tower Mage Targeting Aura"] = {
176162,
},
["Campo Congelante"] = {
176163,
176165,
176169,
},
["Runa Antica"] = {
176164,
176216,
176229,
},
["Evocazione: Invocatore del Vuoto"] = {
176166,
1262523,
},
["Voidcaller Despawn"] = {
176167,
},
["Voidcaller Despawn Aura"] = {
176168,
},
["Tempesta di Fuoco Fuso"] = {
176171,
176172,
176178,
176181,
176182,
176183,
},
["Mrs Doubtfire"] = {
176175,
},
["Coliseum Kill Credit"] = {
176176,
176299,
},
["Spirito Eroico di Gamon"] = {
176179,
176197,
},
["Duplicazione Millhouse"] = {
176180,
176196,
},
["Spaccamento Tellurico"] = {
176186,
176187,
221126,
221127,
},
["Barile Misterioso"] = {
176199,
176202,
176203,
176205,
176206,
176209,
176212,
},
["Quest Complete Fight/Kill/Salute"] = {
176200,
},
["Evocazione: Mok'e"] = {
176201,
},
["Capriola Caricante"] = {
176210,
},
["Carica Caricante"] = {
176211,
},
["Ice Shard Cosmetic Frozen Wind"] = {
176213,
},
["Vigoroso!"] = {
176214,
},
["Lancio al Secchio"] = {
176222,
},
["Send Loser Booby Prize"] = {
176223,
},
["Flag for Booby Prize"] = {
176226,
},
["Rallegrato"] = {
176234,
},
["Scosse d'Assestamento"] = {
176237,
176240,
178441,
194431,
194432,
375494,
},
["Set Gladiator Triggers"] = {
176239,
},
["Teletrasporto: Lancia da Guerra"] = {
176242,
225747,
},
["Teletrasporto: Scudo del Vento"] = {
176248,
225748,
},
["Pugni di Legno"] = {
176249,
},
["Venti di Nordania"] = {
176267,
193977,
204088,
},
["Assalto Venefico"] = {
176271,
443397,
443401,
1287102,
1287116,
1287118,
1287121,
1287122,
},
["Shadow Wraith Visual"] = {
176272,
},
["Vuoto Opprimente"] = {
176277,
178801,
441693,
441699,
441706,
442192,
1226952,
},
["Acque Rivitalizzanti"] = {
176280,
444127,
1246664,
},
["Piuma di Aviana"] = {
176282,
176286,
},
["Controller Bunny Area Trigger"] = {
176294,
},
["Open Bombay Doors!"] = {
176298,
},
["Geyser Eruttanti"] = {
176305,
176307,
176308,
176311,
176317,
},
["Sferzata Crudele"] = {
176309,
},
["Segnale di Pericolo di Lilian"] = {
176310,
},
["Spionaggio tra i Sargerei"] = {
176319,
},
["Battle for Shattrath Cinematic"] = {
176320,
176321,
176323,
176880,
},
["Chiave della Gabbia degli Ogre"] = {
176324,
},
["Patto Eterno"] = {
176325,
},
["Objective Beam"] = {
176329,
},
["Creazione Birra della Testa Annebbiata"] = {
176348,
},
["Elisir della Testa Annebbiata"] = {
176372,
},
["Birra della Testa Annebbiata"] = {
176375,
176376,
},
["Consumo Birra della Testa Annebbiata"] = {
176378,
},
["Cosciotto di Montone Unto"] = {
176382,
176383,
176384,
},
["Bonus Objective Credit"] = {
176385,
176423,
176448,
176450,
},
["Secondo Boccale"] = {
176390,
},
["Tenda Elegante Blu e Oro"] = {
176392,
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
["Asce d'Ombrofuoco"] = {
176395,
176396,
176400,
},
["Tenda Elegante Blu e Viola"] = {
176397,
},
["Collare Chiodato"] = {
176398,
176428,
},
["Tenda Elegante Blu e Verde"] = {
176399,
},
["Tenda di Cuoioferro"] = {
176401,
},
["Tenda degli Esiliati"] = {
176402,
},
["Portachiavi"] = {
176403,
176406,
258254,
},
["Tenda dell'Incantatore"] = {
176404,
},
["Tenda di Cuoio Selvaggio"] = {
176405,
},
["Tenda dell'Arcimago"] = {
176408,
},
["Tenda del Bruto"] = {
176409,
},
["Viticci Avvolgenti"] = {
176410,
178118,
207908,
278180,
278181,
284458,
284476,
358170,
358171,
362183,
387038,
},
["Tenda Robusta"] = {
176411,
},
["Tenda del Crociato"] = {
176412,
},
["Tenda degli Elfi del Sangue"] = {
176413,
},
["Tenda degli Alti Elfi"] = {
176414,
},
["Rifugio del Plasmamorte"] = {
176415,
},
["Capanna con Pezze"] = {
176416,
},
["Rifugio di Elune"] = {
176417,
},
["Avamposto di Orgrimmar"] = {
176418,
},
["Tenda Semplice"] = {
176420,
},
["Tenda Dolorosamente Pelosa"] = {
176421,
},
["Tenda Adornata dell'Alleanza"] = {
176422,
},
["Tenda Adornata dell'Orda"] = {
176424,
},
["Rifugio del Dottore Vudù"] = {
176425,
},
["Tenda Spinosa del Nomade"] = {
176426,
},
["Cera Famosa di Moroes"] = {
176438,
},
["Fine del Tempo"] = {
176439,
},
["Pira di Ombrofuoco"] = {
176440,
176441,
176442,
176445,
176446,
176449,
},
["World - No Pants, no Belt, no shirt"] = {
176443,
},
["Artigli Rancidi"] = {
176451,
176454,
},
["Clear Mage Bonus Objective Auras"] = {
176452,
},
["Clear Bonus Priest Objective Credit"] = {
176453,
},
["Lancio Mela"] = {
176457,
277339,
277938,
368422,
1284615,
},
["Inezia Temporale"] = {
176459,
},
["Perseveranza Folle di Kyb"] = {
176460,
},
["Fremito del Tempo"] = {
176464,
},
["Supernova Arcana"] = {
176465,
176642,
177569,
},
["Manipolazione Arcana"] = {
176466,
},
["Last Steps - Abandon"] = {
176477,
176478,
},
["Prigione Solare"] = {
176479,
},
["Drafting Table Interact"] = {
176480,
176723,
},
["Facing Demons: Abandon"] = {
176481,
},
["Rete Chiodata"] = {
176502,
},
["Ordine del Mercante di Draenor"] = {
176513,
},
["Veleno Eruttante"] = {
176515,
},
["Spawn Spell Flames"] = {
176520,
},
["Dalle Ombre"] = {
176523,
176524,
184918,
192428,
192431,
192432,
192434,
192439,
193642,
320003,
},
["Ombre Crescenti"] = {
176525,
176533,
182049,
182052,
185314,
197551,
197578,
212267,
213395,
213397,
213411,
213576,
213583,
216870,
216871,
216872,
216873,
216875,
226312,
299471,
299485,
1271702,
},
["Forme d'Ombra"] = {
176529,
176530,
},
["Raccolta Piani"] = {
176531,
},
["Piani di Battaglia dei Sargerei"] = {
176532,
},
["Apertura Codice"] = {
176535,
},
["Occhi dell'Abisso"] = {
176537,
},
["Indicatore Portata Sguardo"] = {
176539,
},
["Artigli d'Ombra"] = {
176542,
183946,
183948,
183952,
260019,
307545,
310129,
314903,
314904,
315880,
315881,
321249,
337246,
373509,
374273,
},
["Evocazione: Aggressore dell'Orda di Ferro"] = {
176547,
176557,
176558,
176561,
},
["Garrison - Invasion - Assign Score Credit - Bronze"] = {
176550,
},
["Garrison - Invasion - Assign Score Credit - Silver"] = {
176551,
},
["Garrison - Invasion - Assign Score Credit - Gold"] = {
176553,
},
["Orc Male Spawn (Emerge)"] = {
176554,
176555,
},
["Taglia sulla Testa"] = {
176556,
176562,
176564,
272295,
272296,
},
["Venti Veloci"] = {
176559,
},
["Spawn Smoke (Spirit Lion)"] = {
176563,
},
["Seguace: Millhouse"] = {
176571,
},
["Cosmetic - Sit Chair Low (Lower/Upper Body - High/Low Priority) (Anim Kit)"] = {
176572,
},
["Transition Visuals"] = {
176576,
176578,
176579,
176580,
176581,
176582,
176583,
176584,
},
["Guardiano della Forgia"] = {
176588,
},
["Tocco dei Naaru"] = {
176594,
180670,
},
["Totem di Fuocofuria"] = {
176595,
},
["Nova a Combustione"] = {
176605,
176608,
},
["Acido Solforico"] = {
176606,
},
["Scheggia di Ferro"] = {
176607,
},
["Scheggia Corrosa"] = {
176609,
},
["Fumarola"] = {
176611,
176612,
176613,
176614,
},
["Nova Consacrata"] = {
176617,
176636,
176667,
1295033,
},
["Pozza di Acido Solforico"] = {
176622,
176623,
},
["Assalto Sventrante"] = {
176628,
176631,
},
["Lanciafiamme Roccianera"] = {
176632,
176653,
176686,
177381,
177627,
177908,
},
["Brutalità Ineguagliata"] = {
176633,
},
["Laceracarne"] = {
176634,
176635,
},
["Carica Consacrata"] = {
176637,
176638,
},
["Appostamento"] = {
176643,
176645,
176661,
358696,
},
["Conforto della Forgia"] = {
176644,
},
["Attrazione Fatua"] = {
176646,
176647,
176684,
},
["Push Corpse to Aftermath Phase"] = {
176650,
176651,
},
["Debug"] = {
176654,
176656,
176657,
176658,
176771,
176772,
176774,
176775,
318134,
344092,
451009,
},
["Evocazione: Furia di Lava"] = {
176663,
176664,
369129,
},
["Teschio Divertente"] = {
176665,
},
["Totem del Solletico"] = {
176668,
176669,
},
["Palla del Titano"] = {
176674,
},
["Gocce di Cielo"] = {
176675,
176677,
176680,
},
["Occhio Demoniaco"] = {
176678,
},
["Scudo dei Naaru"] = {
176679,
},
["Inalazione Anima"] = {
176681,
176699,
176700,
178485,
178489,
178602,
},
["Urto Potente"] = {
176683,
336666,
336667,
336668,
336669,
},
["Urto Divino"] = {
176689,
176694,
1316820,
1316821,
},
["Divino"] = {
176690,
},
["Cristallo Difensivo di Shattrath"] = {
176692,
},
["Sistema di Difesa di Shattrath"] = {
176693,
176697,
},
["Frammento d'Osso"] = {
176695,
},
["Dardo Fantasma"] = {
176696,
},
["Tier 1 Kill Credit"] = {
176698,
},
["Catena Destra"] = {
176703,
},
["Catena Sinistra"] = {
176705,
},
["Evocazione: Cristallo Difensivo di Shattrath"] = {
176706,
},
["Pirostelle Esplosive"] = {
176714,
},
["Pirostella Esplosiva"] = {
176717,
176746,
177472,
},
["Aura dello Stridio"] = {
176744,
},
["Turbine Nero"] = {
176750,
},
["Cristallo"] = {
176751,
176752,
176754,
176757,
176769,
176770,
176861,
176862,
176863,
195987,
423967,
1243781,
1246077,
},
["Goren Rotolante"] = {
176759,
},
["Pirostella Rotolante"] = {
176762,
},
["Impatto!"] = {
176763,
},
["Pietra del Campione"] = {
176764,
},
["Scarica Instabile!"] = {
176765,
},
["Richiamo Rischioso"] = {
176766,
},
["Campo Energetico"] = {
176778,
230292,
230338,
245082,
},
["ATTENZIONE!"] = {
176781,
},
["Energia della Vita"] = {
176783,
177479,
178073,
},
["Campo di Pena"] = {
176784,
},
["Salvezza dell'Anima"] = {
176785,
176787,
},
["Portale: Ashran"] = {
176792,
},
["Energia del Rinvigorimento"] = {
176793,
177480,
},
["Benedizione degli Spiriti"] = {
176798,
},
["Schianto Ardente"] = {
176800,
176803,
176804,
213780,
},
["Quest Complete: 37318"] = {
176801,
},
["Quest Accept: 37318"] = {
176808,
},
["Pacca"] = {
176821,
310063,
310072,
395021,
422595,
422668,
422669,
},
["In memoria degli antenati"] = {
176832,
},
["Generic Play Temp Mono"] = {
176834,
},
["Fate of Karabor Music Timer"] = {
176835,
178705,
},
["No Hammer"] = {
176839,
},
["Jewelcrafting Quest Reward Amounts"] = {
176844,
},
["Spore"] = {
176847,
405648,
405649,
1294524,
},
["Spruzzaspore"] = {
176848,
333832,
},
["Urto Malefico"] = {
176851,
176852,
176854,
176855,
},
["Iperattivo"] = {
176853,
201063,
201064,
},
["Viticci Mostruosi"] = {
176856,
176857,
176858,
176860,
},
["Ira del Cielo"] = {
176866,
176867,
176868,
176870,
176871,
421558,
},
["Sfida Impeccabile"] = {
176869,
},
["Play Fifth Clue"] = {
176872,
},
["Terrore del Tenditoio"] = {
176873,
},
["Visione dei Ciclopi"] = {
176876,
},
["Garrison - Attack - Ambient Light - Ogres"] = {
176877,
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
["Ossessione su Yrel"] = {
176886,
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
235342,
282200,
},
["Diario di Farondis"] = {
176894,
177080,
},
["Bandiera della Vittoria dell'Alleanza"] = {
176895,
},
["Bandiera della Vittoria dell'Orda"] = {
176896,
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
["Stendardo del Signore della Guerra"] = {
176901,
},
["Follia di Frizzabum"] = {
176903,
},
["Item - Attacks Proc Mastery [Fizzlebang's Folly]"] = {
176904,
},
["Bomba di Brillantini Superappiccicosi"] = {
176905,
},
["Decontamination Credit"] = {
176908,
},
["Ciondolo Bajheric"] = {
176912,
},
["Item - Attacks Proc Strength [Bajheric Bangle]"] = {
176913,
},
["Ibisco Spinoso Semprefiorente"] = {
176914,
},
["Item - Attacks Proc Haste [Everblooming Thorny Hibiscus]"] = {
176915,
},
["Pugnale Seghettato"] = {
176916,
},
["Rompicapo Perpetuo di Pajeet-Nov"] = {
176917,
},
["Item - Attacks Proc Agility [Pajeet-Nov's Perpetual Puzzle]"] = {
176918,
},
["Signore delle Bestie Darmac di Grande Inverno"] = {
176919,
},
["Domafiamme Ka'graz di Grande Inverno"] = {
176920,
},
["Il Macellaio Natalizio"] = {
176921,
},
["Comandante Tharbek di Grande Inverno"] = {
176922,
},
["Ner'zhul di Grande Inverno"] = {
176923,
},
["Oshir di Grande Inverno"] = {
176924,
},
["Gug'rokk di Grande Inverno"] = {
176925,
},
["Vincolatrice d'Anime Nyami di Grande Inverno"] = {
176926,
},
["Statua di Elekk di Bronzo"] = {
176928,
},
["Item - Attacks Proc Versatility [Bronzed Elekk Statue]"] = {
176930,
},
["Zanna Formidabile"] = {
176935,
},
["Item - Attacks Proc Mastery [Formidable Fang]"] = {
176936,
},
["Reliquia di Sangue Formidabile"] = {
176937,
},
["Item - Attacks Proc Haste [Formidable Relic of Blood]"] = {
176938,
},
["Giara del Destino Formidabile"] = {
176939,
},
["Item - Attacks Proc Mastery [Formidable Jar of Doom]"] = {
176940,
},
["Globo della Putrescenza Formidabile"] = {
176941,
},
["Item - Attacks Proc Mastery [Formidable Orb of Putrescence]"] = {
176942,
},
["Incensiere della Fede Formidabile"] = {
176943,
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
231702,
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
220213,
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
["Fungo Vivente Immacolato"] = {
176978,
},
["Item - Attacks Proc Critical Strike [Immaculate Living Mushroom]"] = {
176979,
},
["Cuore della Furia"] = {
176980,
},
["Item - Attacks Proc Haste [Heart of the Fury]"] = {
176981,
},
["Idolo di Cuordipietra"] = {
176982,
},
["Item - Attacks Proc Critical Strike [Stoneheart Idol]"] = {
176983,
},
["Medaglione dello Scagnozzo Roccianera"] = {
176984,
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
235500,
235501,
235502,
235503,
239109,
239110,
292100,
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
["Trofeo Spina di Drago Carnosa"] = {
177035,
},
["Item - Attacks Proc Haste [Meaty Dragonspine Trophy]"] = {
177036,
},
["Velen's Memorial [INTERNAL ONLY]"] = {
177037,
},
["Fato Equilibrato"] = {
177038,
},
["Item - Attacks Proc Mastery [Balanced Fate]"] = {
177039,
},
["Battito del Cuore di Tectus"] = {
177040,
},
["Item - Attacks Proc Critical Strike [Tectus' Beating Heart]"] = {
177041,
},
["Spiriti Urlanti"] = {
177042,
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
["Anima Ululante"] = {
177046,
},
["Item - Attacks Proc Critical Strike [Howling Soul]"] = {
177047,
},
["Item - Attacks Proc Haste [Instability]"] = {
177052,
},
["Occhio Vivo"] = {
177053,
297314,
297316,
297811,
297843,
359625,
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
["Wives and Family [INTERNAL ONLY]"] = {
177058,
},
["Eeep Eeep"] = {
177060,
},
["Item - Attacks Proc Spirit [Squeak Squeak]"] = {
177062,
},
["Item - Attacks Proc Critical Strike [Elemental Shield]"] = {
177064,
},
["Tier 3 Kill Credit"] = {
177069,
},
["Scoria Gocciolante"] = {
177083,
},
["Sanitizzazione"] = {
177086,
1284159,
},
["Flusso Purificante"] = {
177087,
428668,
428672,
428674,
428694,
429332,
431368,
},
["Lancio del Pugnale Rapido"] = {
177094,
},
["Vigore del Mastro Forgiatore"] = {
177096,
},
["Colpi di Martello"] = {
177099,
},
["Percussione"] = {
177102,
},
["Frattura!"] = {
177103,
},
["Special - Expansion Post-Launch Patch Quest Launch [DND] - JSB"] = {
177111,
},
["Pureshot Aura"] = {
177112,
},
["Richiamo Bestia"] = {
177129,
177136,
178409,
261913,
261919,
},
["Purezza Divina"] = {
177146,
},
["Balzo del Gladiatore"] = {
177148,
177149,
177151,
},
["Urlo Esplosivo"] = {
177150,
},
["Rapidità del Devastatore"] = {
177153,
177156,
177162,
},
["Rimedio Selvaggio"] = {
177154,
},
["Calcio MASSICCIO!"] = {
177157,
},
["Incandescenza dell'Arcimago"] = {
177159,
177160,
177161,
},
["Item - Attacks Proc Archmage's Incandescence"] = {
177163,
},
["Dono di Kor'lok"] = {
177164,
},
["Torcispade"] = {
177165,
177167,
177465,
177473,
177547,
178795,
178796,
178797,
178798,
},
["Item - Attacks Proc Archmage's Greater Incandescence"] = {
177171,
},
["Incandescenza Superiore dell'Arcimago"] = {
177172,
177175,
177176,
},
["Urto del Tempo"] = {
177179,
},
["Lancio Spezzamondi"] = {
177183,
177184,
177186,
},
["Sputo Sulfureo"] = {
177185,
},
["Devastamondi"] = {
177187,
370512,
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
["Difensore Sha'tari"] = {
177193,
177194,
177195,
},
["Magma Elemental Spawn Cosmetic"] = {
177196,
178451,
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
["Bandiera della Provocazione dell'Alleanza"] = {
177200,
},
["Bandiera della Provocazione dell'Orda"] = {
177201,
},
["Bandiera della Provocazione del Signore della Guerra"] = {
177202,
},
["Marchio del Cacciatore di Teste"] = {
177203,
},
["Evocazione: Mascotte Pipistrello"] = {
177204,
},
["Creazione Demolitore Sovraccarico"] = {
177205,
},
["Sentiero del Vuoto"] = {
177206,
},
["Travestimento da Botani"] = {
177207,
},
["Creazione Macchina d'Assedio Sovraccarica"] = {
177208,
},
["Fiamme del Sentiero del Vuoto"] = {
177211,
},
["Chimera Giovane Albina"] = {
177212,
},
["Sentiero del Fuoco"] = {
177214,
201909,
210621,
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
["Luce di Nethaera"] = {
177220,
184977,
184978,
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
["Fiamme del Sentiero delle Fiamme"] = {
177245,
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
["Abandon Scenario Quest"] = {
177249,
},
["Scarpe da Allenamento"] = {
177250,
},
["Creazione Fischietto"] = {
177251,
177252,
177253,
177254,
177255,
177256,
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
1219037,
1219040,
1219052,
1219053,
1239988,
},
["Agilità degli Arakkoa"] = {
177265,
},
["Pugnalata alle Spalle Migliorata"] = {
177266,
319949,
},
["Proclamazione Eroica"] = {
177267,
},
["Fiore Eterno"] = {
177270,
},
["Spezzarti"] = {
177271,
177577,
},
["Difesa Titanica"] = {
177272,
},
["Idrofrantumatrice 10000"] = {
177275,
177276,
177277,
},
["Spell 1"] = {
177294,
},
["Spell 2"] = {
177295,
},
["Spell 3"] = {
177296,
},
["Reame del Vuoto"] = {
177297,
244061,
244620,
},
["Spell 5"] = {
177298,
},
["Spell 6"] = {
177299,
},
["Spell 7"] = {
177300,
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
["Ancestral Dialog Aura"] = {
177313,
},
["AoE - Dummy - 60"] = {
177316,
},
["Camera Shake - Large"] = {
177317,
201795,
201797,
209055,
},
["Esplosione Roccia"] = {
177318,
1303963,
},
["Nebbia della Cascata"] = {
177321,
},
["TEST - DND"] = {
177322,
177323,
177324,
177325,
177326,
177327,
},
["Quest Complete - Ping Questgiver"] = {
177329,
},
["Occhio di Shirrak"] = {
177342,
},
["On Abandon \"On Ebon Wings\""] = {
177343,
},
["Award Loot - PvP - Skirmish - Winner"] = {
177346,
},
["Award Loot - PvP - Skirmish - Loser"] = {
177347,
},
["Evocazione: Fungo Selvaggio"] = {
177348,
177349,
},
["Rimozione Illusione"] = {
177355,
},
["Grilletto di Puroferro"] = {
177363,
},
["Rigatura dei Roccianera"] = {
177364,
},
["Dessicus Spawn Visual"] = {
177372,
},
["Repair [DNT]"] = {
177373,
},
["Activate [DNT]"] = {
177382,
177383,
177384,
177385,
227105,
},
["Lower Crucible Ready [DNT]"] = {
177386,
177387,
},
["Blast Wave [DNT]"] = {
177388,
},
["Torment [DNT]"] = {
177389,
},
["Manufatti Recuperati"] = {
177393,
},
["DISABLED"] = {
177394,
},
["Loading [DNT]"] = {
177397,
},
["[DO NOT LOCALIZE] Irrefutable Challenge Test"] = {
177398,
},
["[DO NOT LOCALIZE] Irrefutable Challenge Effect"] = {
177401,
},
["No Activation [DNT]"] = {
177408,
},
["Fire Pillar Yell 01"] = {
177411,
},
["Fire Pillar Yell 02"] = {
177412,
},
["Fire Pillar Yell 03"] = {
177413,
},
["Impale Yell"] = {
177414,
},
["Berserker Rush Yell"] = {
177415,
},
["_JKL Invisible test aura23"] = {
177418,
},
["Freezing Trap Targeting Spell"] = {
177419,
},
["Forma del Corvo"] = {
177425,
187983,
229645,
},
["Garrison - Summon Lightning Strike, MANY"] = {
177426,
},
["Forma del Drago"] = {
177428,
306556,
419117,
1240864,
},
["Caduta Attutita"] = {
177430,
230477,
245071,
335675,
378153,
1235339,
1246024,
},
["Contained [DNT]"] = {
177434,
178719,
178720,
178721,
178722,
178723,
178724,
178725,
178726,
178727,
178728,
378388,
},
["Garrison - Remove Follower on Patrol"] = {
177435,
},
["Is Sitting"] = {
177436,
},
["Cupola del Veggente dell'Ombra"] = {
177437,
},
["Fischietto da Addestramento: Talbuk"] = {
177440,
},
["Fischietto da Addestramento: Mammuceronte"] = {
177441,
},
["Fischietto da Addestramento: Cinghiale"] = {
177442,
},
["Fischietto da Addestramento: Bestia dei Fiumi"] = {
177443,
},
["Fischietto da Addestramento: Elekk"] = {
177444,
},
["Fischietto da Addestramento: Lupo"] = {
177445,
},
["Evocazione: Sabbie del Tempo"] = {
177447,
177448,
177463,
177620,
},
["Learn Blueprints - Max Level Cheat Only"] = {
177449,
},
["Cancel Birchus"] = {
177450,
},
["Max Level Cheater Realm Aura - ONLY MAX LEVEL BETA (JP3)"] = {
177451,
},
["Award Loot - PvP - Battleground - Loser - Silver"] = {
177453,
},
["Friendly With Drowned Gardens Elves"] = {
177456,
},
["Kill Credit 1"] = {
177457,
},
["Rito Finale"] = {
177459,
266207,
},
["Garrison - Attack - Summon Wounded Defender Kill Credit"] = {
177464,
},
["Kill Credit 2"] = {
177468,
},
["Kill Credit 3"] = {
177469,
},
["Let Sleeping Giants Lie: Sleepy Dhow's Guardian Aura - Success"] = {
177471,
},
["Guaritore"] = {
177474,
},
["Loading End [DNT]"] = {
177482,
},
["Garrison - Attack - Summon Hungry Goren Kill Credit"] = {
177486,
},
["Pavimento Frantumato"] = {
177487,
},
["Tintura di Mercurio di Gak"] = {
177488,
177821,
},
["Avatar of Terokk Visual"] = {
177490,
},
["Birra allo Zenzero di Jaluk"] = {
177491,
177841,
},
["Tracking Quest - See Qiana Moonshadow - Follower Quest (Complete Quest)"] = {
177492,
},
["Tracking Quest - See Qiana Moonshadow - Follower Quest (Clear Quest)"] = {
177493,
},
["Acquavite di Frisky"] = {
177495,
},
["Succo di Mela dei Grom'kar"] = {
177496,
177836,
},
["Kill Credit: Use Banner"] = {
177498,
},
["Summon Qiana Moonshadow - Garrison Intro - Complete Delegating Draenor"] = {
177499,
},
["Trigger Multispells - Complete quest - 34692 (Delegating on Draenor)"] = {
177500,
},
["Kargath Bladefist Bonus Loot"] = {
177503,
},
["Butcher Bonus Loot"] = {
177504,
},
["Tectus Bonus Loot"] = {
177505,
},
["Brackenspore Bonus Loot"] = {
177506,
},
["Twin Ogron Bonus Loot"] = {
177507,
},
["Ko'ragh Bonus Loot"] = {
177508,
},
["Imperator Mar'gok Bonus Loot"] = {
177509,
},
["Gruul Bonus Loot"] = {
177510,
},
["Oregorger Bonus Loot"] = {
177511,
},
["Blast Furnace Bonus Loot"] = {
177512,
},
["Hans'gar & Franzok Bonus Loot"] = {
177513,
},
["Flamebender Ka'graz Bonus Loot"] = {
177515,
},
["Kromog Bonus Loot"] = {
177516,
},
["Beastlord Darmac Bonus Loot"] = {
177517,
},
["Operator Thogar Bonus Loot"] = {
177518,
},
["The Iron Maidens Bonus Loot"] = {
177519,
},
["Blackhand Bonus Loot"] = {
177520,
},
["Kargath Bladefist Bonus"] = {
177521,
},
["Butcher Bonus"] = {
177522,
},
["Tectus Bonus"] = {
177523,
},
["Brackenspore Bonus"] = {
177524,
},
["Twin Ogron Bonus"] = {
177525,
},
["Ko'ragh Bonus"] = {
177526,
},
["Imperator Mar'gok Bonus"] = {
177528,
},
["Gruul Bonus"] = {
177529,
},
["Oregorger Bonus"] = {
177530,
},
["Blast Furnace Bonus"] = {
177531,
},
["Hans'gar & Franzok Bonus"] = {
177533,
},
["Flamebender Ka'graz Bonus"] = {
177534,
},
["Kromog Bonus"] = {
177535,
},
["Beastlord Darmac Bonus"] = {
177536,
},
["Operator Thogar Bonus"] = {
177537,
},
["The Iron Maidens Bonus"] = {
177538,
},
["Blackhand Bonus"] = {
177539,
},
["Let Sleeping Giants Lie: Summon Sleepy Dhow - Success"] = {
177540,
},
["Crescita Bestia Rampicante"] = {
177541,
177542,
},
["Pustole di Iyun"] = {
177543,
177544,
177545,
},
["Balsamo Curativo"] = {
177563,
177564,
257397,
342277,
},
["Puntura Tossica"] = {
177575,
313744,
},
["Tossina del Sangue"] = {
177576,
1251111,
1251113,
1251120,
1251997,
},
["Pasto dell'Elekk"] = {
177580,
},
["Cattura Spiriti Risorti"] = {
177583,
177585,
},
["Cattura Spirito Risorto"] = {
177584,
},
["Garrison - Attack - Flame Tank Spawn Sound"] = {
177588,
},
["Magma Channeling [INTERNAL ONLY]"] = {
177589,
},
["Lucidità Improvvisa"] = {
177594,
},
["Colpo di Fortuna"] = {
177597,
367464,
1216879,
},
["Evocazione: Frammento di Ghiaccio"] = {
177598,
177599,
},
["Soffio di Vento"] = {
177600,
177602,
192082,
260633,
260634,
376115,
463135,
465539,
1216765,
1217137,
},
["Evocazione: Macchina Volante Tascabile"] = {
177610,
177611,
},
["100X Horde 99 Currency Turn-in"] = {
177612,
},
["Sabbie del Tempo Minori"] = {
177619,
},
["Sparizione Bombe a Tempo"] = {
177624,
},
["Evocazione: Lanciafiamme"] = {
177628,
},
["Lanciafiamme Surriscaldato"] = {
177635,
177636,
},
["Alpha"] = {
177646,
},
["Spell 8"] = {
177648,
},
["Spell 9"] = {
177649,
},
["Muschio Ribollente"] = {
177653,
},
["Travestimento da Guerriero Kor'kron"] = {
177655,
},
["Travestimento da Soldato dei Kor'kron"] = {
177656,
177657,
},
["Jump Down [DNT]"] = {
177662,
177663,
1241960,
},
["Vigore del Gladiatore"] = {
177666,
},
["Fumigazione"] = {
177669,
177670,
},
["Immersione Verme Roccioso"] = {
177694,
},
["Ga'nar Holds Skulls [INTERNAL ONLY]"] = {
177697,
},
["Carica dell'Alleanza"] = {
177701,
},
["Carica dell'Orda"] = {
177702,
},
["Cura Albero"] = {
177703,
},
["Garrison - Cosmetic - Human - Accessory"] = {
177706,
},
["Lord Blastington's Scope of Doom (DND)"] = {
177707,
},
["Mirror Scope (DND)"] = {
177708,
},
["Mina di Scorie Esplosiva"] = {
177710,
177711,
177712,
177727,
177729,
177730,
177817,
},
["Memoria A"] = {
177715,
},
["Explosive Slag Mine Kill Credit"] = {
177716,
},
["Canalizzazione di Farondis"] = {
177720,
},
["Assenza di Ossa Rotte"] = {
177721,
},
["Acque Incantate"] = {
177722,
298347,
},
["Memory A: Triggered Scene"] = {
177723,
},
["Durotan's Discarded Axe [INTERNAL ONLY]"] = {
177724,
},
["Debug - Garrison - Push Advert - Tour Guide"] = {
177726,
},
["Memoria B"] = {
177728,
},
["Acqua Agitata"] = {
177731,
177732,
177733,
177734,
},
["Bandiera della Vittoria"] = {
177739,
177759,
},
["Doug Test - Script"] = {
177747,
},
["Durability Loss Reduction (Road of Glory)"] = {
177748,
},
["Awbee's Player Ping"] = {
177753,
},
["Evocazione: Farondis"] = {
177755,
177816,
178100,
},
["Give Iyu Quest Credit"] = {
177758,
},
["Evocazione: Murloc"] = {
177765,
179587,
202718,
235774,
278462,
296391,
428088,
1292066,
1292068,
},
["Ga'nar's Discarded Axe [INTERNAL ONLY]"] = {
177770,
},
["Farondis/Idri Guardian Aura"] = {
177771,
},
["Defense [DNT]"] = {
177773,
177774,
},
["Arena Sweeper"] = {
177776,
},
["Fregio della Lancia di Vol'jin"] = {
177780,
},
["Fregio dell'Avanguardia di Wrynn"] = {
177781,
},
["Sfiato della Fiamma"] = {
177785,
260340,
269847,
269849,
305710,
},
["Cancel Ga'nar Invisibility [INTERNAL ONLY]"] = {
177786,
},
["Open Fur Shipment NPC L1"] = {
177787,
},
["Evocazione: Seme di Mandragora"] = {
177788,
},
["Memoria C"] = {
177789,
},
["Memoria D"] = {
177798,
},
["Warspear Outpost to Stromshield Stronghold"] = {
177801,
},
["Arena Sweeper Impact"] = {
177802,
},
["Fiamma della Fornace"] = {
177806,
},
["Open Fur Shipment NPC L2"] = {
177808,
},
["Open Leather Shipment NPC L2"] = {
177809,
},
["Open Meat Shipment NPC L2"] = {
177810,
},
["Open Leather Shipment NPC L1"] = {
177811,
},
["Open Meat Shipment NPC L1"] = {
177812,
},
["Evocazione: Hulk"] = {
177818,
},
["Meat Shipment 1"] = {
177827,
},
["Meat Shipment 2"] = {
177828,
},
["Fur Shipment 1"] = {
177829,
},
["Frisky's Firewater Still"] = {
177830,
},
["Fur Shipment 2"] = {
177831,
},
["Leather Shipment 1"] = {
177832,
},
["Leather Shipment 2"] = {
177833,
},
["Activate Esence Font (CustomSpell01: Start)"] = {
177834,
},
["Activate Esence Font (CustomSpell01: Stop)"] = {
177835,
},
["Garrison - Attack - Alliance Infiltrator"] = {
177842,
},
["Rottura Uovo"] = {
177853,
227306,
},
["Brace nel Vento"] = {
177854,
177855,
177856,
177858,
177859,
177860,
},
["Consumo Frutta di Coda di Cardo"] = {
177857,
},
["Sangue Sulfureo"] = {
177866,
177873,
},
["Boss Whalebelly's in Charge: Summon Boss Whalebelly"] = {
177867,
},
["Boss Whalebelly's in Charge: Summon Bildgerudder"] = {
177868,
},
["Ritual of Siphoning [DNT]"] = {
177870,
177871,
177872,
},
["The Iron Wolf: Despawn Phase AICast"] = {
177875,
},
["Sputo Fulminante"] = {
177885,
213201,
213202,
},
["Soffio Folgorante"] = {
177887,
177898,
},
["Controllo Visuale"] = {
177889,
},
["Calcio della Fiamma Nascente"] = {
177891,
},
["Ritual of Destruction [DNT]"] = {
177893,
177894,
177895,
177899,
},
["Apertura Gabbia degli Ogre"] = {
177897,
},
["Eruzione Fulminante"] = {
177901,
177902,
},
["Spawn [DNT]"] = {
177903,
1227896,
1255222,
},
["Terreno Tremante"] = {
177904,
178601,
230488,
317808,
406026,
},
["Infusione Tossica"] = {
177905,
177906,
},
["Power Growth [DNT]"] = {
177907,
},
["Garrison - Attack - Victory Sound (Music) - Alliance"] = {
177910,
},
["Toxic Gore"] = {
177911,
},
["Power Down [DNT]"] = {
177913,
},
["Evocazione: Petey"] = {
177914,
},
["Evocazione: Pete Jr."] = {
177915,
},
["Evocazione: Piccolo Peter"] = {
177916,
},
["Pilastro del Potere"] = {
177921,
177923,
177924,
},
["Chain Binds"] = {
177925,
},
["Evocazione: Posto degli Schiavi"] = {
177926,
},
["Priest Chakra Yellow Spawn Spell Cosmetic"] = {
177927,
},
["Residuo d'Ombra"] = {
177929,
181205,
181208,
191453,
},
["Che il Fuoco vi Purifichi"] = {
177930,
177933,
298991,
},
["Trasmettitore della Missiva"] = {
177936,
},
["Cancel Slag Mine Aura"] = {
177937,
},
["VO Controller"] = {
177947,
},
["Empower [DNT]"] = {
177948,
177953,
177954,
177955,
},
["Apertura Porta Arrugginita"] = {
177956,
},
["Empowered [DNT]"] = {
177957,
},
["Cower"] = {
177958,
},
["Garrison - Attack - Ogron Intro Sound (Ogre Boss)"] = {
177961,
},
["Annientamento Azzoppante"] = {
177962,
177964,
177965,
},
["Superimage [DNT]"] = {
177963,
177966,
177967,
177971,
},
["Garrison - Attack - Void Intro Sound (Shadowmoon Boss)"] = {
177968,
},
["Guarigione Primordiale"] = {
177969,
364266,
364277,
},
["Garrison - Attack - Infernal Intro Sound (Shadow Council Boss)"] = {
177970,
},
["Learn Taxi: Everbloom Overlook"] = {
177973,
},
["Garrison - Attack - Gronn Intro Sound (Breakers Boss)"] = {
177974,
},
["Relic Spell Visual"] = {
177977,
},
["Garrison - Attack - Carrion Worm Intro Sound"] = {
177979,
},
["Ashran Taxi Stop 04"] = {
177980,
},
["Nagrand 6.0:JP3 - Launch Quest - News for Nixxie (Alliance)"] = {
177981,
},
["Prototipo di Turbine"] = {
177982,
178962,
178979,
178980,
179086,
188933,
},
["Vault Door Knockback E"] = {
177984,
},
["Garrison - Attack - Genesaur Intro Sound (Primals Boss)"] = {
177985,
},
["Elettricità della Porta della Prigione"] = {
177987,
},
["Garrison - Attack - Wolf Intro Sound (Iron Horde Boss)"] = {
177988,
},
["Kill Credit - Nagrand 6.0:JP3 - Broken Precipice - Brokyo's Prized Possession"] = {
177989,
},
["Force Group To Start Conversation"] = {
177995,
},
["Ashran Taxi Stop 03"] = {
177997,
},
["Ashran Taxi Stop 02"] = {
177998,
},
["Ashran Taxi Stop 01"] = {
177999,
},
["Ashran Taxi Stop 00"] = {
178000,
},
["Ashran Taxi Stop 05"] = {
178001,
},
["Ashran Taxi Stop 06"] = {
178002,
},
["Depot Boss 1 Conversation 01"] = {
178004,
},
["Depot Boss 1 Conversation 02"] = {
178005,
},
["Prototipo di Getto di Lava"] = {
178009,
},
["Prototipo di Dardo Fulminante"] = {
178010,
},
["Garrison - Attack - Intro Sound - Terrified Townie, Horde Male"] = {
178014,
},
["Forcecast Summon Razorfang"] = {
178016,
},
["Evocazione: Zannalesta"] = {
178017,
},
["Evento: Raccolta Minerale Potenziato"] = {
178019,
},
["Evento: Spiriti Risorti"] = {
178020,
},
["Evento: Fuochi degli Ogre"] = {
178021,
},
["Evento: Corsa allo Stadio"] = {
178022,
},
["Senza Occhi"] = {
178027,
},
["Memory D: See Azshara"] = {
178029,
},
["Kill Credit [INTERNAL ONLY]"] = {
178041,
},
["Play Conversation"] = {
178049,
332225,
341653,
341654,
341655,
342178,
342450,
342451,
342452,
342515,
343631,
343735,
343736,
343921,
344681,
345166,
345173,
345751,
352734,
353141,
353285,
353939,
353940,
356905,
356907,
356961,
358851,
},
["Lancio Ancora"] = {
178065,
178067,
178068,
269646,
271979,
},
["Random Infection [DNT]"] = {
178066,
},
["Teletrasporto: Caverna degli Schiavi"] = {
178078,
},
["Evocazione: Athissa"] = {
178079,
},
["Ashran Zone Location 02"] = {
178084,
},
["Ashran Zone Location 00"] = {
178085,
},
["Ashran Zone Location 03"] = {
178086,
},
["Ashran Zone Location 04"] = {
178087,
},
["Ashran Zone Location 05"] = {
178088,
},
["Ashran Zone Location 06"] = {
178089,
},
["Inizio Modalità Sfida"] = {
178092,
1259952,
},
["Pacificazione Catena"] = {
178096,
},
["Evocazione: Naga A"] = {
178097,
},
["Evocazione: Naga B"] = {
178098,
},
["Evocazione: Naga C"] = {
178099,
},
["Uccisione Naga"] = {
178105,
},
["Let Sleeping Giants Lie: Summon Sleepy Dhow - Failure"] = {
178106,
},
["Let Sleeping Giants Lie: Sleepy Dhow's Guardian Aura - Failure"] = {
178108,
},
["Stat Negation Aura - Sub 10 - Strength/Intellect"] = {
178112,
},
["Stat Negation Aura - Sub 10 - Agility/Intellect"] = {
178113,
},
["Sternfathom's Pet: Summon Okuna Longtusk"] = {
178117,
},
["Apprendimento Rapido"] = {
178119,
},
["Potere Accumulato"] = {
178122,
},
["Boss Whalebelly's in Charge: Summon Brashtide Pirate"] = {
178127,
},
["Boss Whalebelly's in Charge: Summon Kul Tiras Marine Male"] = {
178133,
},
["Quest Complete - Tracking Quest - See Closed Chest - Horde - Garrison Attack"] = {
178136,
},
["Boss Whalebelly's in Charge: Summon Kul Tiras Marine Female"] = {
178137,
},
["Wolf Aggro"] = {
178138,
},
["Boss Whalebelly's in Charge: Summon Vrykul Harpooner"] = {
178141,
},
["Dummy Aura - See Closed Heart of Gorgorek (Garrison Attack)"] = {
178142,
},
["Cancel Dummy Aura - See Closed Heart of Gorgorek"] = {
178143,
},
["Boss Whalebelly's in Charge: Summon Zandalaari Striker"] = {
178145,
},
["Trigger Multi Spells - Accept Quest - The Stolen Heart"] = {
178146,
},
["Boss Whalebelly's in Charge: Summon Steamwheedle Rocketeer"] = {
178148,
},
["Abandon Quest Cleanup"] = {
178151,
178483,
178572,
179826,
},
["Botani Mutagen Cosmetic Channel"] = {
178171,
178172,
},
["Illusione: Farfalle"] = {
178174,
},
["Consumo Granchio"] = {
178181,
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
227195,
227196,
227197,
227198,
227199,
227200,
233567,
241413,
286218,
287057,
1217705,
1303631,
},
["Cuore Vuoto della Montagna"] = {
178191,
},
["Bulbo Esplosivo"] = {
178192,
},
["Midsize Tectus Damage Reduction"] = {
178193,
},
["Mote of Tectus Damage Reduction"] = {
178194,
},
["Creazione Produzione dell'Armeria"] = {
178195,
178196,
},
["Reset Morale [DNT]"] = {
178199,
},
["Ghost-Talon Owl Cosmetics"] = {
178200,
},
["Check Skettis Ruins Still Active [DNT]"] = {
178203,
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
["Smart Alpha Fade Out (3 sec)"] = {
178233,
},
["Smart Alpha Fade Out"] = {
178234,
178235,
},
["Cristallo Temporale"] = {
178241,
},
["Ascia di Forgiacciaio"] = {
178243,
},
["Ingresso nelle Terretetre"] = {
178244,
},
["Scudo Difesa di Forgiacciaio"] = {
178245,
},
["Tectus Mote Death [DO NOT LOCALIZE]"] = {
178246,
},
["Tarocco Stregato"] = {
178248,
},
["Tarocco Stregato Superiore"] = {
178249,
},
["Rimescolamento dello Spirito"] = {
178251,
178252,
178253,
178254,
},
["Corsa nel Panico"] = {
178256,
},
["Collisione Pietra Rituale"] = {
178257,
178258,
},
["Round 1, Fight!: Fight Started Kill Credit"] = {
178259,
},
["Ball and Chain [DNT]"] = {
178263,
},
["Round 1, Fight!: Sternfathom Ride Vehicle Spell"] = {
178267,
},
["Round 1, Fight!: Summon Sternfathom"] = {
178268,
},
["Vincolato al Gran Meccanista Meccatork"] = {
178270,
},
["Round 1, Fight!: Sternfathom's Exit Seat Spell"] = {
178272,
},
["Mrgrgrgrgrll!"] = {
178273,
},
["Gul'dan SFX"] = {
178274,
},
["Cosmetic - Cloying Incense"] = {
178275,
},
["Evocazione: Parjesh"] = {
178278,
},
["Vincolato al Vendicatore Aldar"] = {
178280,
},
["Save Yourself: Summon Farondis Vehicle"] = {
178283,
},
["Racconto di Farondis"] = {
178284,
},
["Save Yourself: Teleport In, Start Loc"] = {
178285,
},
["Vincolato al Sacerdote dell'Ombra Sarvis"] = {
178287,
},
["Save Yourself: Summon Doppelganger"] = {
178288,
},
["Vincolato a Forgiamara"] = {
178289,
},
["Martello di Yrel"] = {
178290,
},
["Seguace: Madre Anziana Geyah"] = {
178303,
},
["Seguace: Kal'gor l'Onorevole"] = {
178304,
},
["Costume da Orco Cantaguerra"] = {
178305,
178306,
178307,
},
["Illusione: Tirannia Gloriosa"] = {
178308,
217454,
},
["Illusione: Vittoria Primordiale"] = {
178309,
217455,
},
["Energize Glowy Orbs [DNT]"] = {
178321,
178330,
},
["Energize Glowy Orbs - Trigger [DNT]"] = {
178322,
178331,
},
["Energize Glowy Orbs - Cover [DNT]"] = {
178324,
},
["Cosmetic: Cancel Dummy Aura - See Thrall Static 002"] = {
178325,
},
["Escort Complete"] = {
178327,
},
["Cosmetic: Cancel Dummy Aura - See Maraad Static 002"] = {
178328,
},
["Play Cho'Gall Scene"] = {
178333,
},
["Salvataggio Marinaio"] = {
178335,
},
["Cancel Maraad Escort Phase"] = {
178336,
},
["Frantumazione Macigni"] = {
178337,
222378,
222397,
222417,
},
["Evocazione: Trasporto"] = {
178339,
296011,
296024,
312882,
349039,
349804,
349884,
349885,
351071,
351072,
363915,
},
["Despawn Haratha"] = {
178340,
},
["Garrison Combat Throttle"] = {
178343,
},
["Maraad Escort Range Check"] = {
178344,
},
["Save Yourself: Summon Athissa A"] = {
178347,
},
["Save Yourself: Summon Parjesh A"] = {
178348,
},
["Save Yourself: Summon Athissa B"] = {
178349,
},
["Save Yourself: Summon Parjesh B"] = {
178350,
},
["Save Yourself: Summon Parjesh C"] = {
178356,
},
["Fangraal"] = {
178358,
},
["Kronus"] = {
178359,
},
["Capitano dell'Alleanza"] = {
178360,
},
["Capitano dell'Orda"] = {
178361,
},
["Gladiatori di Lancia da Guerra"] = {
178362,
},
["Gladiatori di Scudo del Vento"] = {
178363,
},
["Intro Event Backup"] = {
178370,
},
["Copertura Colpo di Cannone"] = {
178374,
178375,
178376,
},
["Kor'lok, il Re degli Ogre"] = {
178380,
},
["Teletrasporto: Torre di Khadgar"] = {
178386,
},
["Occhio dell'Arcimago"] = {
178387,
205305,
},
["Grab Cage [DNT]"] = {
178388,
},
["Put Cage Down [DNT]"] = {
178391,
},
["A Rather Long Walk: Summon Aldryth"] = {
178392,
},
["Stoke Fire [DNT]"] = {
178396,
},
["What Must Be Done: Collect Remains Item Pickup Kill Credit"] = {
178397,
},
["Brodo di Arrosto di Yak"] = {
178398,
},
["Stoke Fire B [DNT]"] = {
178399,
},
["The Avatar of Terokk: Trigger Despawn Phase"] = {
178401,
},
["The Avatar of Terokk: Bonus Objective Blocker Aura"] = {
178403,
},
["Caduta Attutita del Viaggio nel Tempo"] = {
178404,
},
["Tempo di Recupero Invasione"] = {
178438,
},
["Tana dei Goren"] = {
178443,
},
["Creazione Incantamento per Armatura"] = {
178444,
212000,
240860,
},
["Creazione Incantamento per Arma"] = {
178445,
},
["Collasso Tana dei Goren"] = {
178446,
},
["Evocazione: Rotolatore Mantoacido"] = {
178449,
},
["Announcer Commentary 01"] = {
178455,
},
["Announcer Commentary 02"] = {
178457,
},
["Announcer Commentary Roar 01"] = {
178460,
},
["Raggio Psionico"] = {
178461,
},
["Announcer Commentary Roar 02"] = {
178462,
},
["Announcer Commentary Roar 03"] = {
178463,
},
["Announcer Commentary Roar 04"] = {
178464,
},
["Announcer Commentary Death 01"] = {
178465,
},
["Announcer Commentary Death 02"] = {
178466,
},
["Announcer Commentary Death 03"] = {
178467,
},
["Energia Fatua"] = {
178468,
224153,
224154,
224155,
344349,
},
["Pale Ritual [DNT]"] = {
178469,
},
["Activate Pale Ritual [DNT]"] = {
178470,
},
["Potenziamento Seguace"] = {
178473,
},
["Solo Pale Ritual [DNT]"] = {
178474,
},
["Cibo del Combattente"] = {
178475,
193399,
201514,
201541,
201561,
},
["Pacco della Pirostella"] = {
178477,
},
["Consumo Boccale"] = {
178478,
},
["Decreto della Superiorità"] = {
178487,
178488,
},
["Bronze Award"] = {
178490,
},
["Premio d'Argento"] = {
178491,
},
["Premio d'Oro"] = {
178492,
182787,
},
["Inchiostro del Vincolaguerra"] = {
178497,
},
["The Future of the Rockpool: Quest Launch Reverse Cast"] = {
178498,
},
["Evocazione Scheletro"] = {
178499,
288215,
},
["Socrethar Transform Cosmetic"] = {
178500,
},
["Fight Failed"] = {
178501,
},
["Ping Self on Player Damage"] = {
178502,
},
["Abandon Outside: Instantly Despawn Personal Phase"] = {
178511,
},
["Presenza Spaventosa"] = {
178524,
178525,
278972,
278974,
},
["Ululato dell'Ombra"] = {
178526,
},
["Runa del Vuoto"] = {
178527,
178528,
434640,
},
["Runa della Nullificazione"] = {
178529,
},
["Teletrasporto alla Runa"] = {
178530,
},
["Alliance Reward"] = {
178531,
},
["Horde Reward"] = {
178533,
},
["Varco degli Stregoni"] = {
178534,
178535,
},
["Cavalcalupi"] = {
178536,
},
["Cavalieri"] = {
178537,
},
["Portale dei Maghi"] = {
178538,
178539,
356697,
},
["Prigione del Re"] = {
178540,
178546,
178547,
178548,
},
["Participation Award"] = {
178544,
},
["Guida: Tiratore Scelto"] = {
178545,
178549,
},
["Mortaio Draenoriano in Prestito"] = {
178550,
},
["Bomba Viva"] = {
178551,
},
["Miccia Lunga"] = {
178554,
},
["Bomba Instabile"] = {
178557,
271045,
271047,
271048,
271049,
271050,
},
["Rune of Nullification Base Visual"] = {
178559,
},
["Finale"] = {
178560,
203996,
232894,
1237180,
1247566,
1250477,
1269656,
1278213,
1281974,
1281975,
1286099,
},
["Dummy Aura - Garrison Intro - On quest \"For the Alliance\""] = {
178563,
},
["Eject Passenger 5 & Dispell"] = {
178566,
},
["Spezzacatene"] = {
178567,
365224,
},
["Force Beam [DNT]"] = {
178570,
},
["Shadows Awaken Music"] = {
178571,
},
["Individuazione Personaggio Vicino"] = {
178573,
},
["Corpse [DNT]"] = {
178574,
},
["Chiave delle Offerte di Spiraostile"] = {
178575,
},
["Bombardamento Gelido"] = {
178579,
178580,
178581,
178585,
},
["Evocazione: Armi Arcane"] = {
178582,
},
["Furia Primordiale: Abbandona"] = {
178587,
},
["Kill Credit \"For the Alliance\""] = {
178588,
},
["Ignore Combat 15s"] = {
178589,
},
["Ritirata Arcana"] = {
178590,
178591,
},
["Ping Self on Player Damage (Not Periodic Damage)"] = {
178592,
},
["Bersaglio dell'Assassino"] = {
178593,
},
["Aura Debilitante"] = {
178594,
178596,
},
["Downsizing the Darktide - Apply Aura \"Summon Haratha\""] = {
178595,
},
["Bombardamento Tonante"] = {
178597,
178598,
178599,
178600,
},
["Achievement Check"] = {
178604,
},
["Grant Achievement"] = {
178605,
},
["Garrison Follower Invis"] = {
178606,
},
["Throw Chakram [DNT]"] = {
178612,
},
["Twister [DNT]"] = {
178617,
},
["Conjure Sun Orb [DNT]"] = {
178618,
},
["Charged [DNT]"] = {
178619,
},
["Charge [DNT]"] = {
178620,
},
["Beat Low-Born [DNT]"] = {
178635,
},
["Wounded 35%"] = {
178638,
},
["Wounded 20%"] = {
178639,
},
["Garrison - Attack - Shadowmoon Spawn in, Pre-"] = {
178645,
},
["Ritorno alla Realtà"] = {
178648,
296300,
},
["Raggruppamento"] = {
178649,
},
["Cristallo Incantato del Congelamento"] = {
178651,
178652,
},
["Cristallo Incantato del Ripristino"] = {
178653,
},
["Apexis Pylon [DNT]"] = {
178657,
},
["Quest Abandon Cleanup [INTERNAL ONLY]"] = {
178659,
},
["Fiala Duratura della Rapidità"] = {
178660,
},
["V.O. Aura Controller"] = {
178662,
186812,
},
["Lava Slashes Reverse Cast"] = {
178674,
},
["Garrison - Walla Generator - Town Hall"] = {
178675,
},
["Speed [DNT]"] = {
178681,
},
["Carrying Crate (Orc Male)"] = {
178683,
},
["Seguace Ferito"] = {
178684,
},
["Override Interact Radius - 20 Yards"] = {
178706,
},
["The Scythe of Souls: Quest Accept - Summon Allari the Souleater"] = {
178711,
},
["Reignite the Wards: Bunny Area Trigger"] = {
178712,
},
["Error If Too Many Players"] = {
178715,
},
["Cosmetic - Ball & Chain (Chain Breaking Sound on State Done)"] = {
178744,
},
["Teron'gor Intro"] = {
178749,
178880,
},
["The Scythe of Souls: Summon Maintained Allari the Souleater"] = {
178750,
},
["Demon Souls: Soul Gem Transform"] = {
178752,
},
["Demon Souls: Soul Missile"] = {
178753,
},
["Tossina di Brina Marina"] = {
178755,
181390,
196059,
303439,
},
["Creature - Suicide (Head Explosion)"] = {
178756,
},
["Save Yourself: Dragging Aura"] = {
178757,
},
["Save Yourself: Rope A"] = {
178758,
},
["Save Yourself: Summon Player A"] = {
178759,
},
["Save Yourself: Rope B"] = {
178760,
},
["Save Yourself: Summon Player B"] = {
178761,
},
["Anima Intrappolata"] = {
178763,
312353,
312357,
1251112,
1251140,
1251291,
1251335,
},
["Cosmetic - Goblin Carrying O_Egg_05"] = {
178767,
},
["Cambio Teletrasporto"] = {
178769,
},
["Queen's Reprisal Sailor: Forsaken Food Rides Mak'rana Elder Vehicle"] = {
178774,
},
["Rune del Potere"] = {
178777,
},
["Cancel Spell - Trigger Multi Spell - Garrison Intro (Portal Summons)"] = {
178778,
},
["Velo della Morte"] = {
178780,
178781,
},
["Quest Failed - Finding a foothold"] = {
178783,
},
["Queen's Reprisal Sailor: Forsaken Food Meat Chunks"] = {
178785,
},
["Gemma dell'Anima"] = {
178787,
},
["Dummy Aura - See Second Velen - backup for quest \"Finding a Foothold\""] = {
178788,
},
["Forcecast - Back up velen - Forces spell 160856 on player"] = {
178790,
},
["PvP Rules Enabled for Dummy"] = {
178806,
228695,
},
["Spawn - Cosmetic"] = {
178809,
},
["All Due Respect: Abandon Cleanup 1"] = {
178817,
},
["Whirlwind Prototype - Visual Test - 50% - AWK"] = {
178836,
},
["Energize [DNT]"] = {
178844,
202143,
205272,
247143,
347779,
},
["Tracking Quest Cleared - See Greblin Fastfizzle (Broken Precipice)"] = {
178846,
},
["Drov Bonus"] = {
178847,
},
["Drov Bonus Loot"] = {
178848,
},
["Tarlna Bonus"] = {
178849,
},
["Tarlna Bonus Loot"] = {
178850,
},
["Rukhmar Bonus"] = {
178851,
},
["Rukhmar Bonus Loot"] = {
178852,
},
["Tracking Quest Cleared - See Shelly Hamby (Gloomshade Grove)"] = {
178855,
},
["Tracking Quest Cleared - See Thrall"] = {
178859,
},
["Faronaar: Summon Kor'vas Bloodthorn"] = {
178860,
},
["Maiden Abandon Cannon"] = {
178861,
},
["RBG Win Loot Roll"] = {
178867,
},
["Evocazione: Naga D"] = {
178884,
},
["Reignite the Wards: Ward Reignited"] = {
178889,
},
["Cleanse Acog"] = {
178900,
178905,
},
["Guardia del Carceriere"] = {
178902,
},
["Bandana Stilosa"] = {
178906,
},
["Okuna Longtusk: Cosmetic Stealth"] = {
178907,
},
["Morale Booster: Ooka Dooker Throw Bottle"] = {
178908,
},
["Spore Deteriorate"] = {
178918,
},
["Sciame di Cognitori Amorfi"] = {
178921,
},
["Dark Revelations: Summon Stellagosa Ride"] = {
178923,
188358,
},
["Scatto a Spazzata"] = {
178928,
},
["Fel Machinations: Summon Demon Hunter - Blood Elf Female"] = {
178934,
},
["Rimpicciolimento Veicolo"] = {
178935,
},
["Ten Thousand Years Ago: Play Scene - The Council at Val'Sharah"] = {
178938,
},
["The Scythe of Souls: Scythe Beam"] = {
178939,
},
["Anime Infrante"] = {
178940,
204254,
209651,
209687,
209693,
209788,
219760,
219767,
221461,
226258,
226259,
226263,
226264,
226370,
228533,
228534,
228535,
228536,
228537,
237867,
237868,
237869,
328950,
328951,
328954,
328956,
1223445,
1223448,
1223450,
1227619,
1238732,
1238733,
1238734,
1270641,
1285387,
},
["Trascinamento Fungino"] = {
178953,
178954,
178955,
178996,
179067,
},
["Pieno di Funghi"] = {
178958,
},
["Saving Stellagosa: Summon Stellagosa"] = {
178960,
},
["Evocazione: Idri"] = {
178969,
},
["The Scythe of Souls: Demon Soul 1 Released Dummy"] = {
178973,
},
["Demon Souls: Soul Gem Ping"] = {
178974,
},
["Tracciatore Bandana Stilosa"] = {
178975,
},
["Chiacchiere Ascoltate"] = {
178984,
},
["Ride Vehicle [DNT]"] = {
178987,
334956,
354239,
355216,
1256079,
1281986,
},
["Assalto del Diluvio"] = {
178988,
273394,
},
["Larry Test Summon"] = {
178989,
},
["Larry Test Maintain"] = {
178990,
},
["Larry Test Abandon"] = {
178991,
},
["Portale di Fuga"] = {
178997,
406141,
1244962,
},
["Gigante Insaziabile"] = {
178998,
},
["Colosso dell'Ombra"] = {
178999,
},
["Evocazione: Barile di Bandane"] = {
179001,
},
["Guardia Radiante"] = {
179005,
179015,
},
["Lancia delle Maree"] = {
179016,
179017,
179020,
179042,
},
["The Fate of Nar'thalas: Play Scene - Memory"] = {
179022,
},
["Pesce Palla"] = {
179023,
179040,
179041,
218504,
218529,
220153,
299329,
299330,
299342,
301809,
},
["Bolla di Salvataggio"] = {
179038,
197875,
299344,
},
["Combinazione Mentale"] = {
179052,
231114,
232200,
277582,
},
["Marcia dei Murloc"] = {
179062,
179063,
179064,
179066,
232451,
232453,
232455,
299362,
299363,
299365,
299366,
},
["Hatecoil Gonna Hate: Cosmetic Knockdown"] = {
179070,
},
["Pila di Armi"] = {
179071,
281937,
},
["Sottomesso da Oublion"] = {
179073,
},
["Clear Four Winds [DNT]"] = {
179081,
},
["Benvenuto ai Giardini Sommersi"] = {
179083,
},
["Greeter Area Trigger"] = {
179084,
},
["Carica del Serpente"] = {
179089,
},
["Chiamata delle Tempeste"] = {
179090,
},
["Runa dell'Alacrità"] = {
179092,
179093,
388334,
388335,
},
["Garrison - Construct - Summon"] = {
179106,
},
["Item - LFR T17 Cloth DPS 4P Bonus"] = {
179107,
},
["Item - LFR T17 Cloth DPS 2P Bonus"] = {
179108,
},
["Item - LFR T17 Cloth Healer 2P Bonus"] = {
179110,
},
["Item - LFR T17 Cloth Healer 4P Bonus"] = {
179111,
},
["Ondata di Luce"] = {
179112,
179113,
283587,
283590,
283598,
283617,
283619,
284530,
},
["Item - LFR T17 Leather Melee DPS 2P Bonus"] = {
179114,
},
["Item - LFR T17 Leather Melee DPS 4P Bonus"] = {
179115,
},
["Impeto d'Energia"] = {
179116,
},
["Item - LFR T17 Leather Caster DPS 2P Bonus"] = {
179117,
},
["_JKL Test Mount Suppress Transform"] = {
179363,
},
["Item - LFR T17 Leather Caster DPS 4P Bonus"] = {
179118,
},
["Item - LFR T17 Leather Healer 2P Bonus"] = {
179121,
},
["Item - LFR T17 Leather Healer 4P Bonus"] = {
179122,
},
["Item - LFR T17 Leather Tank 2P Bonus"] = {
179127,
},
["Item - LFR T17 Leather Tank 4P Bonus"] = {
179128,
},
["Riflessi Sicuri"] = {
179129,
},
["Item - LFR T17 Mail Agility 2P Bonus"] = {
179130,
},
["Item - LFR T17 Mail Agility 4P Bonus"] = {
179131,
},
["Aculei Convergenti"] = {
179132,
},
["Item - LFR T17 Mail Caster 2P Bonus"] = {
179133,
},
["Item - LFR T17 Mail Caster 4P Bonus"] = {
179134,
},
["Globo Elettrico"] = {
179135,
179136,
1289165,
1289169,
1289177,
},
["Item - LFR T17 Mail Healer 2P Bonus"] = {
179137,
},
["Item - LFR T17 Mail Healer 4P Bonus"] = {
179138,
},
["Item - LFR T17 Plate Melee 2P Bonus"] = {
179139,
},
["Item - LFR T17 Plate Melee 4P Bonus"] = {
179140,
},
["Item - LFR T17 Plate Tank 2P Bonus"] = {
179142,
},
["Item - LFR T17 Plate Tank 4P Bonus"] = {
179143,
},
["Muro d'Acciaio"] = {
179144,
203261,
},
["Item - LFR T17 Plate Healer 2P Bonus"] = {
179145,
},
["Item - LFR T17 Plate Healer 4P Bonus"] = {
179146,
},
["Rune Drawing 101: Rune A"] = {
179151,
},
["Rune Drawing 101: Rune B"] = {
179152,
},
["Rune Drawing 101: Rune C"] = {
179153,
},
["Presentation is Everything: Quest Complete - Summon Magister Garuhod"] = {
179162,
},
["Globo della Fiamma Condensata"] = {
179168,
179175,
},
["Jump-Capable: Quest Complete"] = {
179173,
},
["Colpo di Bacchetta"] = {
179174,
179178,
},
["Award Honor - PvP - Battleground - Winner"] = {
179176,
},
["Award Honor - PvP - Battleground - Loser"] = {
179177,
},
["Perdita Cappello"] = {
179179,
},
["Nessun Cappello"] = {
179180,
},
["The Scythe of Souls: Cancel \"In the Soul Gem\" Aura"] = {
179182,
},
["Interno della Gemma dell'Anima"] = {
179183,
},
["The Scythe of Souls: Demon Soul 2 Released Dummy"] = {
179184,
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
["Camuffamento dell'Accademia di Nar'thalas"] = {
179190,
},
["Scambio Posto di Farondis"] = {
179195,
},
["\"Nitroglicerina\" di Brillabotti"] = {
179198,
179201,
},
["Dressing With Class: Quest Complete"] = {
179203,
},
["Pilot 1 Detected"] = {
179208,
},
["Pilot 2 Detected"] = {
179209,
},
["Propulsore Sinistro"] = {
179210,
},
["Propulsore Destro"] = {
179211,
},
["Boss Emote 1"] = {
179212,
},
["Meccanomoto con Conducente"] = {
179214,
},
["Boss Emote 2"] = {
179216,
},
["Annientamento Illusorio"] = {
179218,
},
["Vilbomba Illusoria"] = {
179219,
181822,
},
["Ominous Portents: All-Seeing Eye's Moonbeam"] = {
179221,
},
["Efflovenn"] = {
179222,
},
["Roteamento Lama"] = {
179225,
},
["Spellbar - Powermonger, Pedestrian, Basic"] = {
179231,
},
["Boss Emote 3"] = {
179232,
},
["Boss Emote 4"] = {
179233,
},
["Boss Emote 5"] = {
179234,
},
["Boss Emote 6"] = {
179235,
},
["Boss Emote 7"] = {
179236,
},
["Boss Emote 8"] = {
179237,
},
["Boss Emote 9"] = {
179238,
},
["Boss Emote 10"] = {
179239,
},
["Boss Emote 11"] = {
179240,
},
["Casco da Immersione Acquatico"] = {
179241,
},
["Spellbar - Rocketeer, Pedestrian, Basic"] = {
179242,
},
["Spellbar - Wanderluster, Pedestrian, Basic"] = {
179243,
},
["Evocazione: Meccanomoto con Conducente"] = {
179244,
},
["Evocazione: Dueruote con Conducente"] = {
179245,
},
["Spellbar - Powermonger, Tallstrider, Basic"] = {
179246,
},
["Evocazione: Cavalcatura con Conducente"] = {
179247,
},
["Spellbar - Rocketeer, Mount, Basic"] = {
179248,
},
["Cammino nel Fuoco"] = {
179249,
179261,
},
["Spellbar - Wanderluster, Tallstrider, Basic"] = {
179250,
},
["Superibrido"] = {
179251,
},
["Spellbar - Powermonger, Pedestrian, Advanced"] = {
179253,
},
["Spellbar - Rocketeer, Pedestrian, Advanced"] = {
179254,
},
["Spellbar - Wanderluster, Pedestrian, Advanced"] = {
179255,
},
["Velocicottero"] = {
179256,
},
["Powerup Visual - Pitstop - Wanderluster Basic"] = {
179270,
},
["Powerup Visual - Pitstop - Wanderluster Advanced"] = {
179271,
},
["Powerup Visual - Pitstop - Wanderluster, Tallstrider Standard"] = {
179272,
},
["Powerup Visual - Pitstop - Wanderluster, Mount Advanced"] = {
179273,
},
["Powerup Visual - Pitstop - Powermonger Standard"] = {
179274,
},
["Powerup Visual - Pitstop - Powermonger Advanced"] = {
179275,
},
["Powerup Visual - Pitstop - Powermonger, Mount Standard"] = {
179276,
},
["Powerup Visual - Pitstop - Powermonger, Mount Advanced"] = {
179277,
},
["Powerup Visual - Pitstop - Rocketeer Standard"] = {
179278,
},
["Powerup Visual - Pitstop - Rocketeer Advanced"] = {
179279,
},
["Powerup Visual - Pitstop - Rocketeer, Mount Standard"] = {
179280,
},
["Powerup Visual - Pitstop - Rocketeer, Mount Advanced"] = {
179281,
},
["Powerup Visual - Pitstop - Tallstrider Standard"] = {
179284,
},
["Event - AO - Score Timer"] = {
179291,
},
["Stato"] = {
179293,
},
["Foundry Raid - Iron Maidens - LFR Bonus Objective Push Quest Test"] = {
179301,
},
["Foundry Raid - Iron Maidens - LFR Bonus Objective Clear Quest Test"] = {
179302,
},
["Event - AO - Invis to Non-Racers"] = {
179303,
},
["Generic - Scale by spell points"] = {
179306,
},
["Event - AO - Player - Personal Aggro Radius"] = {
179307,
},
["On a Trial - Timer Running (i.e. mobs and powerups enabled)"] = {
179308,
},
["Emettitore Campo Olografico dei Draenei"] = {
179311,
},
["Reindirizzamento Energia Ausiliaria"] = {
179325,
},
["Attivazione Sottosistema di Riparazione"] = {
179326,
},
["Autoriparazione d'Emergenza"] = {
179327,
},
["Mira Laser"] = {
179328,
},
["Carica Laser"] = {
179329,
},
["Fuoco Laser"] = {
179330,
473957,
473958,
473979,
},
["Emergency Auto-Repair Ping"] = {
179332,
},
["Tridente Equipaggiato"] = {
179336,
202204,
267797,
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
187508,
198889,
227818,
228324,
228336,
272147,
273379,
273749,
274833,
274854,
276246,
276247,
276661,
276662,
280775,
444453,
452266,
452290,
452920,
1225568,
1225815,
1233576,
1252419,
1252421,
1252423,
1252424,
},
["Gonna d'Acqua"] = {
179344,
},
["Taxi: H - Garrison to Iron Docks"] = {
179346,
},
["Check Point Invis, Blue-to-End"] = {
179349,
},
["Evocazione: Inseguitori del Cristallo"] = {
179351,
179352,
179353,
},
["Cristalli Eplosivi"] = {
179355,
},
["Fiamme dello Spirito"] = {
179356,
251131,
},
["Fumo dello Spirito"] = {
179357,
},
["Vapore dello Spirito"] = {
179358,
},
["Crystal Stalker Aura"] = {
179360,
},
["Effetto Forgia"] = {
179361,
},
["Gabbia Cristallina"] = {
179369,
179372,
179373,
},
["Consumo Mammuceronte"] = {
179374,
},
["Aggiornamento Interazione"] = {
179376,
426250,
},
["Risacca"] = {
179381,
179476,
179480,
179481,
182667,
195284,
195288,
195396,
264144,
264166,
265366,
268689,
289487,
289490,
299777,
299805,
299900,
355451,
388529,
389872,
389875,
389876,
396869,
427727,
427728,
1298212,
},
["Feeding Time Summon"] = {
179383,
},
["Evocazione: Uovo di Scoppiagelo"] = {
179404,
},
["Saberon Spettrale"] = {
179405,
},
["Incorporeo"] = {
179407,
189163,
398205,
464370,
464749,
1219457,
1240080,
1259073,
1260502,
1302132,
},
["Carne Fresca"] = {
179408,
179410,
179412,
179532,
215568,
220713,
259568,
316044,
340395,
340403,
465380,
465384,
465389,
1307703,
1307921,
1307924,
},
["Draenic Field Holographic Emitter - Ground Effect"] = {
179414,
},
["Marea Dirompente"] = {
179415,
179416,
257861,
257862,
257866,
257868,
261563,
261564,
261565,
},
["See Post Arrows"] = {
179418,
},
["Boss Emote - Return to the Start Banner"] = {
179419,
},
["Event - AO - Achievement - DMF Starter"] = {
179420,
},
["Event - AO - Achievement - DMF 1 = Under 25"] = {
179421,
},
["Event - AO - Achievement - DMF 1 = Under 20"] = {
179422,
},
["Event - AO - Achievement - DMF 1 = Under 18"] = {
179423,
},
["Event - AO - Achievement - DMF 1 = Under 15"] = {
179424,
},
["Event - AO - Achievement - DMF 1 = Under 14"] = {
179425,
},
["Event - AO - Achievement - DMF 1 = Under 11"] = {
179426,
},
["_JKL Test Visual"] = {
179430,
},
["Launch The Legend of the Ashbringer Scenario"] = {
179431,
},
["Completamento Pulizia"] = {
179444,
},
["Event - AO - Achievement - DMF 1 = Under 20 Rocketeer"] = {
179451,
},
["Event - AO - Achievement - DMF 1 = Under 18 Rocketeer"] = {
179452,
},
["Event - AO - Achievement - DMF 1 = Under 16 Rocketeer"] = {
179453,
},
["Event - AO - Achievement - DMF 1 = Under 14 Rocketeer"] = {
179454,
},
["Event - AO - Achievement - DMF 1 = Under 12 Rocketeer"] = {
179455,
},
["Event - AO - Achievement - DMF 1 = Under 11 Rocketeer"] = {
179456,
},
["Event - AO - Achievement - DMF 1 = Under 20 Powermonger"] = {
179457,
},
["Event - AO - Achievement - DMF 1 = Under 18 Powermonger"] = {
179458,
},
["Event - AO - Achievement - DMF 1 = Under 16 Powermonger"] = {
179459,
},
["Event - AO - Achievement - DMF 1 = Under 14 Powermonger"] = {
179460,
},
["Event - AO - Achievement - DMF 1 = Under 12 Powermonger"] = {
179461,
},
["Event - AO - Achievement - DMF 1 = Under 11 Powermonger"] = {
179462,
},
["Event - AO - Achievement - DMF 1 = Under 20 Wanderluster"] = {
179463,
},
["Event - AO - Achievement - DMF 1 = Under 18 Wanderluster"] = {
179464,
},
["Event - AO - Achievement - DMF 1 = Under 16 Wanderluster"] = {
179465,
},
["Event - AO - Achievement - DMF 1 = Under 14 Wanderluster"] = {
179466,
},
["Event - AO - Achievement - DMF 1 = Under 12 Wanderluster"] = {
179467,
},
["Event - AO - Achievement - DMF 1 = Under 11 Wanderluster"] = {
179468,
},
["Throw Trident, Cosmetic"] = {
179470,
},
["Portale Solare"] = {
179471,
179486,
},
["Corda della Tartaruga"] = {
179472,
},
["Portal Summon"] = {
179475,
},
["Graffiavuoto della Stella Oscura"] = {
179478,
},
["Portal Summon Impact"] = {
179479,
},
["Dito di Dolore"] = {
179488,
192497,
192521,
194552,
194554,
},
["Frostburst Egg Area Trigger Setup"] = {
179489,
},
["Fenditura di Mana"] = {
179500,
235903,
235904,
235905,
},
["Sigillare la Fenditura"] = {
179501,
179502,
},
["Copy Damage from Yaeger 357 to 368"] = {
179506,
180566,
},
["Icore del Gelo"] = {
179507,
},
["Raggio del Potere"] = {
179508,
1213871,
1259985,
1259986,
1259987,
},
["Ripetitore Omega"] = {
179509,
},
["Energizzazione Meccanismi"] = {
179510,
},
["Contusione Omega"] = {
179511,
},
["Evocazione: Lavoratore della Darsena di Ferro"] = {
179513,
179781,
},
["Fuoco dello Spirito"] = {
179515,
197928,
251129,
},
["Rift Port: Floating Rock"] = {
179516,
},
["Rift Port: Ley-Ruins"] = {
179517,
},
["Lancio di Brandicenere"] = {
179518,
179519,
179521,
179522,
},
["Campo d'Assedio"] = {
179520,
180069,
180153,
180154,
},
["Launch Voidtalon Scenario"] = {
179523,
},
["Voidtalon Backup"] = {
179526,
},
["Evocazione: Fuco Spinagelida"] = {
179528,
},
["Balzo Gigante"] = {
179533,
283008,
283009,
283014,
298400,
300378,
300379,
},
["Attivatore di Prossimità"] = {
179536,
},
["Ripulitura"] = {
179540,
179544,
179702,
179788,
179973,
180099,
262271,
333830,
343513,
345354,
347752,
363177,
372531,
},
["Diario Ricompensa"] = {
179541,
179543,
},
["PRINT ALL OUTGOING SPELLS"] = {
179542,
},
["Sigillo di Brandicenere"] = {
179545,
179564,
},
["Cenere alla Cenere"] = {
179546,
363677,
364370,
364371,
383276,
387153,
387154,
},
["onDash - Surface Me"] = {
179548,
},
["Ira di Brandicenere"] = {
179560,
180765,
183649,
183862,
184323,
186945,
},
["Bomba di Puroferro"] = {
179561,
179562,
},
["ResueMe 179563"] = {
179563,
},
["Gonna di Sabbia"] = {
179565,
},
["Aggrovigliato!"] = {
179569,
179578,
179630,
},
["Taxi: H - Iron Docks to Garrison"] = {
179570,
},
["Dagger - Talk About Iron Siegeworks"] = {
179572,
179765,
},
["Dagger - Talk About Tanaan Gates"] = {
179573,
179764,
},
["Dagger - Talk About Ironfist Harbor"] = {
179574,
179766,
},
["Dagger - Talk About Iron Docks"] = {
179575,
179767,
},
["Rete Insabbiata"] = {
179576,
},
["Rituale dell'Oratrice della Perfidia Spiraostile"] = {
179580,
},
["Fenditure Sussultanti"] = {
179583,
179741,
},
["Infusione dei Templari"] = {
179584,
179586,
179588,
179589,
},
["Start Trial, Marker 1 (purple), Long"] = {
179585,
},
["Soffio di Polvere"] = {
179590,
179591,
},
["Wait for Demon Creator's Condition"] = {
179592,
},
["Event - AO - Achievement - DMF 2 = Under 35"] = {
179593,
},
["Event - AO - Achievement - DMF 2 = Under 32"] = {
179594,
},
["Event - AO - Achievement - DMF 2 = Under 30"] = {
179595,
},
["Event - AO - Achievement - DMF 2 = Under 40"] = {
179596,
},
["Event - AO - Achievement - DMF 2 = Under 28"] = {
179597,
},
["Event - AO - Achievement - DMF 2 = Under 24"] = {
179598,
},
["Event - AO - Achievement - DMF 2 = Under 26"] = {
179599,
},
["Event - AO - Achievement - DMF 2 = Under 35 Wanderluster"] = {
179600,
},
["Event - AO - Achievement - DMF 2 = Under 32 Wanderluster"] = {
179601,
},
["Event - AO - Achievement - DMF 2 = Under 30 Wanderluster"] = {
179602,
},
["Event - AO - Achievement - DMF 2 = Under 40 Wanderluster"] = {
179603,
},
["Event - AO - Achievement - DMF 2 = Under 28 Wanderluster"] = {
179604,
},
["Event - AO - Achievement - DMF 2 = Under 26 Wanderluster"] = {
179605,
},
["Event - AO - Achievement - DMF 2 = Under 35 Rocketeer"] = {
179606,
},
["Event - AO - Achievement - DMF 2 = Under 32 Rocketeer"] = {
179607,
},
["Event - AO - Achievement - DMF 2 = Under 30 Rocketeer"] = {
179608,
},
["Event - AO - Achievement - DMF 2 = Under 40 Rocketeer"] = {
179609,
},
["Event - AO - Achievement - DMF 2 = Under 28 Rocketeer"] = {
179610,
},
["Event - AO - Achievement - DMF 2 = Under 26 Rocketeer"] = {
179611,
},
["Event - AO - Achievement - DMF 2 = Under 35 Powermonger"] = {
179612,
},
["Event - AO - Achievement - DMF 2 = Under 32 Powermonger"] = {
179613,
},
["Event - AO - Achievement - DMF 2 = Under 30 Powermonger"] = {
179614,
},
["Event - AO - Achievement - DMF 2 = Under 40 Powermonger"] = {
179615,
},
["Tocco della Rovina"] = {
179977,
179978,
182170,
185062,
186872,
189434,
397911,
397936,
},
["Event - AO - Achievement - DMF 2 = Under 28 Powermonger"] = {
179616,
},
["Event - AO - Achievement - DMF 2 = Under 26 Powermonger"] = {
179617,
},
["Vilcristalli"] = {
179619,
181653,
188900,
},
["Vilcristallo"] = {
179620,
180619,
180621,
180622,
180623,
184036,
186467,
186537,
229165,
229166,
229171,
229428,
230194,
234853,
},
["Pietra del Potenziamento dei Cimeli"] = {
179621,
},
["Vilesplosioni"] = {
179622,
179664,
179743,
},
["Vilesplosione Potenziata"] = {
179627,
179663,
},
["Salute Nave da Guerra"] = {
179628,
},
["Salute del Capitano"] = {
179647,
},
["Trappola del Raggio"] = {
179650,
},
["Carica Cieca"] = {
179651,
179653,
389412,
389439,
389441,
391066,
1288933,
1288934,
1288941,
1288944,
},
["Ricerca Magia"] = {
179654,
179751,
},
["Colpo Infernale"] = {
179656,
179657,
180041,
},
["Disable ALL Mounts"] = {
179665,
},
["Controllo Cannone del Porto"] = {
179666,
},
["Vilascia"] = {
179669,
184929,
196894,
196984,
204723,
223538,
223557,
223575,
223613,
223618,
223619,
},
["Armato Pesantemente"] = {
179671,
179672,
259188,
},
["Richiamo Ascia"] = {
179673,
179674,
179675,
184970,
},
["Effetto Barriera"] = {
179676,
},
["Energia della Linea di Faglia"] = {
179677,
231950,
},
["Influsso Arcano"] = {
179678,
179680,
179685,
},
["Tracking Quest - Ironhold Harbor"] = {
179679,
179904,
},
["Egg Hatch Targeting Cover"] = {
179682,
},
["Effetto Bomba"] = {
179683,
},
["6.2 Tanaan - Launch Daily Max-Level Choice"] = {
179687,
179903,
},
["Event - AO - Test Explode"] = {
179689,
},
["Sostituzione Attacco Disarmato"] = {
179690,
189023,
},
["Inizio Invasione di Tanaan"] = {
179693,
},
["Occhio di Darkoor"] = {
179694,
},
["Piroclasma Infetto"] = {
179714,
179715,
179718,
179719,
},
["Trasporto Bombe"] = {
179724,
179727,
180197,
},
["Rilascio Bombe"] = {
179725,
179732,
},
["Infiltrato con Garona"] = {
179738,
},
["Inizio Conversazione Concilio"] = {
179739,
179784,
},
["Rimozione Aliante/Paracadute"] = {
179740,
},
["Placcatura di Puroferro"] = {
179742,
},
["Forza Massima"] = {
179747,
},
["Salto verso lo Striscione"] = {
179748,
},
["Powerup Visual - Pitstop - Tallstrider Advanced"] = {
179749,
},
["Vilimmunità: Magia"] = {
179752,
},
["Come il Vento"] = {
179768,
355119,
},
["Invasion Prototype Visual"] = {
179769,
179770,
180449,
},
["Jump to Powerup (Get Target) - Fork, Long Wider"] = {
179771,
},
["Craig's Test Area Aura"] = {
179772,
},
["Ricezione Benedizione"] = {
179773,
179774,
179775,
179776,
243757,
243765,
243770,
247534,
247535,
247536,
252857,
252862,
252864,
252867,
252870,
252874,
370173,
399314,
1280258,
},
["Taxi: A - Garrison to Iron Docks"] = {
179777,
179790,
192029,
192030,
},
["Insanguinamento"] = {
179778,
179779,
179780,
338353,
442530,
442603,
442604,
452766,
459066,
461919,
461921,
},
["Slitta di Bombe"] = {
179786,
},
["Trasferimento Miall"] = {
179791,
},
["Morketh Bladehowl Transfer"] = {
179797,
},
["Salto verso il Corridore"] = {
179804,
},
["Filo Esplosivo Elettrificato"] = {
179807,
},
["Saluti Iniziali di Tirion"] = {
179808,
},
["Evocazione: Draghetto"] = {
179810,
179816,
180722,
180728,
211475,
},
["Grotesque"] = {
179811,
179812,
},
["Reverse Cast Dest"] = {
179814,
},
["Seguace: Zeros"] = {
179815,
},
["Trasformazione: Zeros"] = {
179817,
},
["Raggio del Mana Concentrato"] = {
179818,
},
["Portale: Cappella della Luce"] = {
179819,
},
["Aura della Vampa di Mana"] = {
179820,
},
["Ricerca Assassinio"] = {
179821,
},
["Ricarica Traslazione"] = {
179823,
},
["Controllo Statua"] = {
179824,
180517,
},
["Liberazione Draghetti"] = {
179825,
180466,
212748,
387051,
},
["Aiuto di Draka"] = {
179828,
179829,
179855,
},
["Abissius"] = {
179831,
180549,
},
["Frammento della Rabbia"] = {
179832,
180639,
},
["Frammento della Sofferenza"] = {
179833,
180640,
},
["Frammento del Desiderio"] = {
179834,
180641,
},
["Sorella della Tentazione"] = {
179835,
180552,
},
["Puzzomarcio"] = {
179836,
180554,
},
["Fuoco Fatuo di Hyjal"] = {
179837,
180556,
},
["Microdifensore Lamasolare"] = {
179838,
180559,
},
["Cucciolo del Caos"] = {
179839,
180624,
},
["Servitore Miserabile"] = {
179840,
180519,
},
["K'rino"] = {
179841,
180666,
180667,
180668,
},
["Evocazione: Cadavere di Normantis"] = {
179842,
},
["Evocazione: Sopravvissuto di Normantis"] = {
179843,
},
["Evocazione: Guardia"] = {
179845,
212830,
215651,
230903,
},
["Pietra Sacrificale"] = {
179849,
},
["Khadgar's Got You"] = {
179851,
182266,
182694,
},
["Apertura Catena"] = {
179852,
},
["Launch Wander Cloud Variable Dest (Water Surface)"] = {
179854,
},
["Cancel Backup Aura"] = {
179856,
},
["Skull Visual"] = {
179857,
},
["Raccolta Dama Liadrin"] = {
179859,
},
["Visioni Imprevedibili"] = {
179860,
},
["Costrutto Arrugginito"] = {
179861,
},
["Traccia Scintillante"] = {
179863,
179912,
},
["Corruzione di Malacarne"] = {
179867,
},
["Khadgar's Got Garona"] = {
179868,
},
["Sguardo di Lunacupa"] = {
179869,
},
["Morte di Malacarne"] = {
179871,
},
["Piuma di Arakkoa Doppiamente Maledetta"] = {
179872,
},
["Scrutatore di Lunacupa"] = {
179873,
},
["Darkmoon Gazer Passive"] = {
179874,
},
["Rilascio Cristallo"] = {
179876,
},
["Ride Ravager"] = {
179877,
},
["Event - AO - Error Message - No tokens"] = {
179878,
},
["Powerup - Area Trigger - Start Arch, No Game Tokens"] = {
179879,
},
["Lancio Anelli"] = {
179880,
179884,
},
["Disturbo"] = {
179882,
189435,
267257,
291253,
305219,
305220,
305221,
305222,
421241,
471274,
471276,
1245372,
1295390,
1295600,
},
["Ritrasformazione Draghetto"] = {
179887,
},
["Telecomando del Giocattolo Radiocomandato"] = {
179892,
},
["Event - AO - Spectators - Cheer"] = {
179893,
},
["Base d'Ombra"] = {
179906,
262863,
},
["Granata Esplosiva"] = {
179911,
179921,
182629,
465371,
465372,
465375,
465378,
1213327,
},
["Lancio Cristallo"] = {
179913,
203041,
335398,
},
["Lancio Cristalli"] = {
179915,
179916,
},
["Cosmetic - 2H Melee Attack - With Impact"] = {
179918,
},
["Raffica Solare"] = {
179919,
179920,
179926,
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
["Cosmetic - 1H Melee Attack Unarmed (With Blocked Impact)"] = {
179927,
},
["Esplosione del Collettore di Mana"] = {
179935,
180254,
},
["Assalti Deliranti"] = {
179937,
179939,
},
["Carica Delirante"] = {
179938,
},
["Insegna dell'Attrazione"] = {
179942,
179944,
},
["Injured Soldier - Credit Aura"] = {
179943,
},
["Cura delle Ferite"] = {
179945,
189084,
230266,
231904,
239950,
240165,
325222,
326969,
330012,
342600,
},
["Injured Soldier - Kill Credit"] = {
179946,
},
["Aura dell'Oppressione"] = {
179947,
179949,
179951,
181683,
181718,
184990,
},
["Fiala del Mangiafuoco"] = {
179950,
},
["Minizeppelin da Corsa"] = {
179954,
},
["_JKL Area Trigger Charge Test <Effect>"] = {
179955,
},
["_JKL Area Trigger Charge Test"] = {
179956,
},
["Braciere di Vilfuoco"] = {
179957,
180848,
180851,
181860,
181869,
181876,
},
["Estrazione Potere"] = {
179960,
},
["Cannon Exit Jump"] = {
179965,
},
["Raccolta Gryan Mantoforte"] = {
179966,
},
["Armatura Ben Oliata"] = {
179967,
},
["Presa Bottiglia"] = {
179968,
},
["Bandiera a Scacchi"] = {
179969,
},
["Blacksmith Hammer Visual"] = {
179970,
},
["Cannone di Lunacupa"] = {
179971,
},
["Darkmoon Cannon Fire Cosmetic"] = {
179972,
},
["Aura del Disprezzo"] = {
179986,
179987,
180789,
180790,
180798,
180946,
180952,
355826,
355827,
1276929,
1276934,
},
["Ombre Ingorde"] = {
179990,
206922,
222326,
},
["Aura del Rancore"] = {
179991,
179993,
180804,
180806,
180810,
},
["Pozzo della Rovina"] = {
179992,
179995,
},
["Segnalatori"] = {
179994,
180103,
370271,
},
["Aspirazione del Mana"] = {
179996,
194050,
194617,
1255199,
1255209,
},
["Conversation - Draka Near Bleeding Hollow"] = {
179998,
},
["Sigillo della Decadenza"] = {
179999,
180000,
184985,
184986,
},
["Meet Liadrin for Fly Out"] = {
180001,
},
["Tristezza di Garona"] = {
180002,
},
["Abbellimento"] = {
180003,
294459,
294467,
296429,
360574,
360575,
361587,
437127,
},
["Massacro dell'Esecutore"] = {
180004,
},
["Conversation - Draka Near Cultists"] = {
180005,
},
["Cosmetic Add Death"] = {
180006,
},
["Colpo Riverberante"] = {
180008,
182635,
},
["Parole di Garona"] = {
180009,
},
["Conversation - Tharguk Shouts Near Cannon"] = {
180010,
},
["Khadgar Brings You Home"] = {
180011,
},
["Anelli d'Ombra"] = {
180012,
},
["Summon Victory Movie"] = {
180013,
},
["Oscurità Devastante"] = {
180016,
180017,
181534,
182788,
182797,
185513,
185520,
185522,
185523,
186358,
222043,
229162,
229163,
229164,
245800,
245801,
245802,
245803,
245806,
250821,
254008,
277548,
430282,
430288,
432633,
1233074,
1247719,
1247720,
1247721,
},
["Evocazione: Runas"] = {
180019,
180081,
},
["Aura Guardiana della Runa"] = {
180020,
},
["Guarigione dell'Araldo"] = {
180025,
180826,
181989,
181990,
183523,
},
["Launch Broken Shore Scenario"] = {
180028,
},
["Teletrasporto: Segrete"] = {
180029,
191484,
263386,
269934,
},
["Sacchetto di Bombe a Grappolo"] = {
180030,
},
["Distruzione Stendardo"] = {
180031,
1277318,
},
["Soffio di Ceneri"] = {
180033,
228785,
236561,
1283598,
1283600,
},
["Trasporto Colpi Infernali"] = {
180036,
},
["Guardia del Monarca"] = {
180040,
187355,
},
["Maschera dell'Oltretomba"] = {
180042,
182533,
189608,
},
["Meet Archmage Khadgar at Dalaran"] = {
180043,
},
["Conversation - Mutumba Attracts Player"] = {
180044,
},
["Caricamento Cannone del Porto"] = {
180045,
},
["Conversation - Mutumba At Hub"] = {
180049,
},
["Summon Mutumba To Run To Hub"] = {
180051,
},
["Filmato di Dalaran"] = {
180053,
},
["Obiettivo Bonus Sbloccato"] = {
180056,
},
["Seguace: Garona Mezzorco"] = {
180057,
},
["Fusione Cristallo"] = {
180058,
},
["Turn Ring"] = {
180059,
180060,
180061,
},
["Ring Check"] = {
180062,
},
["Sparizione Droni"] = {
180064,
},
["Apparizione Infernale"] = {
180065,
180067,
188002,
188003,
190195,
190196,
190704,
190705,
199393,
199396,
219418,
219419,
219443,
219452,
239528,
239530,
239538,
},
["Evocazione: Guardiano di Runas"] = {
180066,
},
["Runas the Shamed: Senegos Conversation"] = {
180074,
},
["Aspirazione della Corruzione"] = {
180076,
187448,
187655,
190735,
},
["Tracking Quest - Temple of Sha'naar"] = {
180078,
182393,
},
["Munizioni di Vilfuoco"] = {
180079,
180145,
180147,
180226,
180230,
180236,
180264,
181431,
186016,
},
["Trasporto Colpi di Cannone"] = {
180084,
},
["Rilascio Colpo"] = {
180085,
},
["Meccanognomo"] = {
180091,
},
["Drake Ride Conversation"] = {
180101,
},
["Assorbimento Mana"] = {
180104,
230218,
},
["Error Message Test"] = {
180105,
},
["Evocazione: Cassa di Mogor"] = {
180107,
180108,
},
["Evocazione: Micro Musitron"] = {
180109,
},
["Conversation - Draka Off Bridge"] = {
180110,
},
["Conversation - Draka - Death of Rulkrik"] = {
180111,
},
["Conversation - Draka - Death of Magril"] = {
180112,
},
["Distruzione Pilone"] = {
180113,
1240693,
},
["Evocazione: Vilpilone"] = {
180114,
},
["Energia Esplosiva"] = {
180116,
186880,
189198,
},
["Energia Infetta"] = {
180117,
186881,
189199,
},
["Conversation - Draka at the Gates"] = {
180118,
},
["Folgore Esplosiva"] = {
180119,
},
["Attivazione Globulo"] = {
180121,
},
["Impeto di Sangue"] = {
180127,
438620,
438658,
438824,
443275,
443641,
461510,
461512,
461519,
461596,
461880,
461881,
461920,
},
["Editto di Condanna"] = {
180128,
180156,
180160,
180161,
180167,
180686,
182425,
182429,
182459,
185241,
188670,
},
["Fame di Vita"] = {
180133,
180146,
180148,
185034,
185038,
},
["Imp Spawn"] = {
180134,
},
["Potenziamento Spiriti"] = {
180142,
180192,
180202,
180203,
180204,
180205,
180422,
180886,
180887,
180890,
},
["Fonte di Vilsangue"] = {
180143,
},
["Launch Kill Quest"] = {
180144,
},
["Questlog Cleanup"] = {
180151,
180152,
180196,
},
["Giustizia Distribuita"] = {
180157,
},
["Bouncy Hammer of Justice Target Spell"] = {
180158,
},
["Micro Musitron Stinger 1"] = {
180162,
},
["Tocco del Ferimento"] = {
180164,
180166,
180168,
180684,
185237,
185238,
188176,
},
["Micro Musitron Stinger 2"] = {
180165,
},
["Micro Musitron Stinger 3"] = {
180169,
},
["Runico"] = {
180172,
},
["Ondeggiamento"] = {
180173,
200071,
216251,
463865,
1249735,
},
["Fel Machinations: Summon Demon Hunter - Night Elf Female"] = {
180174,
},
["Fel Machinations: Summon Demon Hunter - Blood Elf Male"] = {
180175,
},
["Fel Machinations: Summon Demon Hunter - Night Elf Male"] = {
180176,
},
["Svuotamento"] = {
180177,
383412,
},
["Patto di Sangue"] = {
180178,
180180,
182230,
182231,
182232,
182233,
182237,
183861,
262213,
445257,
445272,
1288480,
},
["Invasione della Legione"] = {
180179,
184190,
187092,
216776,
217514,
218273,
218285,
218336,
218337,
227520,
227521,
232186,
233539,
240622,
384604,
384664,
384666,
1240253,
},
["Cuore di Fiamma"] = {
180182,
},
["Draw Power Trigger"] = {
180186,
},
["Haunted Effects"] = {
180188,
},
["Taxi: H - From Vol'mar to Iron Front - JMC"] = {
180195,
},
["Armatura Squarciata"] = {
180200,
410167,
},
["Evocazione: Senegos A"] = {
180208,
},
["Evocazione: Senegos B"] = {
180209,
},
["Manette di Malofuoco"] = {
180214,
},
["Vilsfera Instabile"] = {
180221,
182992,
189627,
},
["Cannoni dei Gronn Montati"] = {
180222,
184171,
},
["Vilesplosione Instabile"] = {
180223,
237173,
237174,
237654,
},
["Spasmi di Morte"] = {
180224,
180225,
180820,
182381,
182382,
207655,
207656,
229026,
229028,
229029,
229030,
229031,
249148,
249149,
272796,
278659,
278941,
1232221,
},
["Vilsintonia"] = {
180227,
},
["Traccia: Rabberciopoli"] = {
180228,
},
["Traccia: Lamento degli Alti Nobili"] = {
180229,
},
["Traccia: Canto notturno"] = {
180233,
},
["Traccia: Gnomeregan"] = {
180235,
},
["Traccia: Exodar"] = {
180237,
},
["Traccia: Maledizione dei Worgen"] = {
180239,
},
["Traccia: Sentiero del Monaco"] = {
180240,
},
["Traccia: Canzone di Liu Lang"] = {
180241,
},
["Traccia: Angelico"] = {
180242,
},
["Vilperforazione"] = {
180243,
184556,
184560,
184564,
186382,
190694,
217459,
217463,
217464,
217466,
217494,
217497,
217499,
241664,
241665,
241666,
241667,
241668,
241669,
241676,
243382,
},
["Traccia: Fantasma"] = {
180245,
},
["Raccolta Munizioni"] = {
180247,
},
["Traccia: Giungla"] = {
180249,
},
["Traccia: Magia"] = {
180250,
},
["Fiamme Fragorose"] = {
180252,
345457,
358749,
393781,
393782,
},
["Traccia: Il Tempio Nero"] = {
180253,
},
["Traccia: Invincibile"] = {
180255,
},
["Costrutto Malvagio"] = {
180257,
},
["Costrutto Buono"] = {
180258,
},
["Traccia: Improvvisazione di bronzo"] = {
180259,
},
["Libro Arcano della Celerità"] = {
180265,
},
["Globulo d'Ombra"] = {
180270,
},
["Ondata Viola"] = {
180271,
180273,
180274,
180275,
180648,
180649,
180650,
180651,
},
["Pietra della Salute Potenziata"] = {
180272,
262031,
262080,
1271699,
},
["Impatto Fusione Cristallo"] = {
180276,
},
["Raccolta Cristallo"] = {
180277,
237240,
237241,
},
["Evocazione: Lupo Vile"] = {
180279,
},
["Evocazione Continua: Vilguardia"] = {
180286,
},
["Evocazione Continua: Imp"] = {
180287,
},
["Evocazione Continua: Succube"] = {
180288,
},
["Evocazione Continua: Lupo"] = {
180289,
},
["Assalto Cinereo"] = {
180290,
193984,
193985,
193986,
193987,
420306,
},
["Saving Stellagosa: Fel Chain"] = {
180291,
},
["Agapanthus: Conversazione"] = {
180292,
},
["Lacerazione a Pezzi"] = {
180293,
180294,
},
["Seme di Camu di Tanaan"] = {
180297,
},
["Evocazione: Perla Gaiju"] = {
180299,
},
["Tempesta Infernale"] = {
180300,
180309,
180312,
187592,
187593,
187594,
187595,
227047,
249854,
249855,
249856,
249857,
},
["Ondata Arancione"] = {
180301,
180302,
180303,
180304,
180652,
180653,
180654,
180655,
},
["Ondata Verde"] = {
180305,
180306,
180307,
180308,
180656,
180657,
180658,
180659,
},
["Lancio Occhio di Anzu"] = {
180310,
},
["Possessione Demoniaca"] = {
180313,
180314,
190687,
190688,
238540,
238647,
284011,
291799,
},
["Teletrasporto: Stomaco"] = {
180315,
},
["Teletrasporto: Uscita Stomaco"] = {
180318,
},
["Ruggito dell'Adunata"] = {
180319,
189535,
},
["Hyldsmeet Proto-Drake No Rider Peridoic"] = {
180320,
},
["Tractor Beam"] = {
180326,
},
["Vilesplosione di Fuoco"] = {
180328,
180329,
},
["Seguace: Harrison Jones"] = {
180332,
},
["Evocazione: Imp del Vilfuoco"] = {
180333,
180334,
180339,
183286,
183287,
184292,
184294,
},
["Summon Khadgar - Free Garona Scene"] = {
180335,
},
["Evocazione: Bestia Viscosa"] = {
180337,
180338,
180341,
},
["Evocazione: Vilingannatore"] = {
180340,
},
["Perla Gigante"] = {
180342,
},
["Possesso del Globo"] = {
180344,
},
["Fighting Shadow Garona [INTERNAL ONLY]"] = {
180346,
},
["Evocazione: Ombra di Garona"] = {
180347,
},
["Shadow Garona Timing Aura"] = {
180348,
},
["Victory Aura [INTERNAL ONLY]"] = {
180349,
},
["Player Detection"] = {
180350,
243546,
247354,
},
["Immolazione Vile"] = {
180355,
180356,
193256,
193257,
193259,
201832,
203611,
218765,
222588,
},
["Traccia: Forgiardente"] = {
180357,
},
["Traccia: Musica Predefinita Guarnigione"] = {
180360,
},
["Cercatore di Cuori"] = {
180361,
180372,
180387,
180389,
180410,
180413,
188929,
190555,
},
["Remove Fel Corruption Aura on Pull"] = {
180362,
},
["Traccia: Montagne"] = {
180363,
},
["Assalto Fluente"] = {
180368,
180369,
180371,
201024,
204573,
},
["Creazione Insegna di Theramore"] = {
180373,
},
["Lame del Terrore"] = {
180374,
180376,
201027,
204086,
204087,
219653,
219654,
233404,
415355,
415360,
415365,
415367,
},
["Rete Tagliente!"] = {
180380,
},
["Lancio Pesante"] = {
180384,
180386,
182183,
182194,
182209,
182389,
182390,
424235,
},
["Riduzione Passiva dei Danni della Vilguardia"] = {
180390,
},
["Globo di Vilfiamma"] = {
180391,
190604,
190620,
239320,
239323,
239326,
},
["Traccia: L'opera di Karazhan"] = {
180393,
},
["Maledizione del Tormento"] = {
180395,
1258434,
1287484,
},
["Traccia: Il Torneo d'Argento"] = {
180397,
},
["Traccia: Drago Fatato"] = {
180398,
},
["Traccia: Totem di Faucebigia"] = {
180400,
},
["Traccia: Montagne del tuono"] = {
180401,
},
["Evocazione: Guardia del Terrore"] = {
180402,
},
["Traccia: Giostra di Lunacupa"] = {
180403,
},
["Evocazione: Araldo dell'Ira"] = {
180404,
},
["Traccia: Isola di Shalandis"] = {
180405,
},
["Raffica di Vilfuoco"] = {
180417,
183449,
183452,
340793,
342532,
},
["Piuma Solare di Rukhmar"] = {
180420,
},
["Larry Test Polymorph Dreadlord"] = {
180427,
},
["Invasion Pre-Event Large"] = {
180428,
},
["Invasion Pre-Event Medium"] = {
180430,
},
["Invasion Pre-Event Small"] = {
180431,
},
["Apparizione Invasione della Legione"] = {
180433,
216240,
216241,
220433,
},
["Dissoluzione Runa"] = {
180434,
},
["Recisione dell'Anima"] = {
180435,
},
["Pozzo dell'Anima Potenziato"] = {
180438,
},
["Ricordo Sacro di Rukhmar"] = {
180441,
},
["Trappola a Rete Tagliente Inutilizzata"] = {
180454,
},
["Trappola a Rete Tagliente"] = {
180455,
180485,
182875,
},
["Resurrezione Empia"] = {
180457,
226096,
},
["Campione dell'Alleanza"] = {
180458,
},
["Apparizione Globulo di Sangue"] = {
180459,
},
["Bruciatura Pergamena"] = {
180462,
},
["Dimensional Anchor Cosmetic"] = {
180465,
},
["Dancing Flames HD"] = {
180468,
},
["Evocazione: Rappresentante"] = {
180471,
180475,
180476,
181560,
181561,
181562,
181613,
},
["Macigno Rotolante"] = {
180472,
180474,
},
["live update test"] = {
180479,
},
["Nexus delle Anime"] = {
180491,
},
["Esagono"] = {
180492,
181127,
181214,
182025,
183983,
197569,
197861,
260979,
261235,
261236,
261287,
261288,
286206,
286207,
},
["Inferno della Legione"] = {
180493,
},
["Summon BH Channeler"] = {
180494,
180495,
},
["Evocazione: Mago del Kirin Tor"] = {
180496,
},
["Tracking Quest - Zeth'Gol"] = {
180499,
180501,
},
["Evocazione: Stellagosa"] = {
180503,
180542,
180770,
},
["Accetta Missione"] = {
180505,
181058,
181059,
181060,
181061,
185746,
186701,
191185,
204814,
232915,
232921,
232923,
232924,
232925,
232932,
232933,
232934,
232935,
232936,
232937,
232938,
232939,
232940,
232941,
232942,
232943,
232944,
232945,
232946,
232947,
232948,
232949,
232950,
232952,
232954,
232955,
232956,
232957,
232959,
232960,
232961,
232962,
232963,
232964,
232965,
232966,
233057,
},
["Sollevamento Delicato"] = {
180515,
},
["Summon Hawk (Holder of Giant Eyes)"] = {
180518,
},
["Cosmetic - Emote Eat Crystal - Pet"] = {
180520,
},
["Fonte della Corruzione"] = {
180526,
299463,
},
["Creazione Draghetto"] = {
180527,
},
["Lancio Draghetti"] = {
180529,
180530,
},
["Lancio Draghetto"] = {
180531,
},
["Ombre Corrotte"] = {
180533,
180568,
180569,
189748,
},
["Esplosione Corrotta"] = {
180534,
},
["Evocazione: Agapanthus"] = {
180535,
},
["Evocazione: Agapanthus Seguace A"] = {
180536,
},
["Evocazione: Agapanthus Seguace B"] = {
180537,
},
["Sonno del Cercatore"] = {
180538,
},
["Trasformazione: Drago"] = {
180541,
},
["Nascondino"] = {
180543,
180544,
440436,
440542,
448524,
448753,
448796,
1303800,
1303814,
1305377,
},
["Fiera delle Rune Mistica"] = {
180545,
},
["Vilmissile"] = {
180546,
194541,
194557,
},
["Vilforza"] = {
180547,
},
["Cucciolo di Leviatano"] = {
180548,
},
["Stimolatore da Combattimento"] = {
180550,
},
["Cosmetic - Infernal - Fall apart/Rebuild - Pet"] = {
180551,
},
["Cosmetic - Entice & Force Love Reaction - Pet"] = {
180553,
},
["Bomba Puzzolente"] = {
180555,
258979,
258986,
401214,
432156,
},
["Cosmetic - Grow a Tiny Tree - Pet"] = {
180557,
},
["Benedizione di Aggramar"] = {
180558,
197102,
197103,
},
["Vilfulmine del Microdifensore Lamasolare"] = {
180560,
},
["Copy Damage from Yaeger 357 to 369"] = {
180562,
180567,
},
["Copy Damage"] = {
180563,
},
["Terrie's Awesome Bloodlust Test Spell"] = {
180574,
},
["Cosmetic - Bloody Ghost Aura"] = {
180576,
},
["Clima"] = {
180577,
238513,
238514,
238516,
262869,
346701,
},
["Cosmetic - Blood Spirit"] = {
180579,
},
["Miniaturizzatore per Guardia del Corpo"] = {
180580,
181639,
181640,
181641,
181642,
181644,
181645,
181646,
},
["Traccia: Montagna fredda"] = {
180581,
},
["Rilascio Libro"] = {
180582,
180583,
180584,
180585,
180586,
180587,
180588,
291543,
},
["Trasporto Manuale d'Istruzioni"] = {
180589,
},
["Freeze (no visual) - AWK"] = {
180591,
},
["Terrie's Awesome Time Warp Test Spell"] = {
180597,
},
["Terrie's Awesome Heroism Test Spell"] = {
180598,
},
["Push Week 2 Quests"] = {
180599,
232603,
},
["Baluardo della Despota"] = {
180600,
180602,
181692,
},
["Spirit Count <NNF>"] = {
180601,
},
["Terreno Profanato"] = {
180604,
},
["Martellaccio della Despota"] = {
180608,
189489,
189493,
229037,
229038,
229039,
},
["Assalto della Morte Recente"] = {
180612,
},
["_JKL Hat on a cat test"] = {
180615,
},
["Traccia: Orgrimmar"] = {
180616,
},
["Vilcristallo Inattivo"] = {
180625,
180626,
180627,
},
["Pelle di Vilcristallo"] = {
180630,
180631,
180632,
},
["Linee Nemiche Rotte"] = {
180634,
},
["Pugno Stretto"] = {
180644,
},
["Zaino Segnalatore"] = {
180645,
224454,
},
["Sussurri di Sofferenza"] = {
180646,
},
["Addensamento Oscurità"] = {
180660,
180661,
180678,
182273,
1255749,
1255750,
1261253,
},
["Evocazione: Spirito di Renault"] = {
180673,
},
["Sguardo Guardiano"] = {
180675,
183198,
294537,
},
["Push Week 3 Quests"] = {
180679,
232604,
},
["Scaglie Caricate"] = {
180681,
},
["Traccia: Marcia di guerra"] = {
180682,
},
["Play Thunder Bluff"] = {
180683,
},
["Traccia: Pianure di Mulgore"] = {
180685,
},
["Traccia: Sepulcra"] = {
180687,
},
["Play Zul'gurub Voodoo"] = {
180689,
},
["Traccia: Gli Zandalari"] = {
180691,
},
["Traccia: Lunargenta"] = {
180692,
},
["Traccia: Salviamo il Capoguerra"] = {
180693,
},
["Play Default Garrison Music"] = {
180694,
},
["Caccia del Tormento"] = {
180695,
},
["Salute del Boss"] = {
180696,
},
["Jeremy's Nova"] = {
180697,
},
["Sblocco \"Leggende di Azeroth\""] = {
180698,
},
["Interazione Draghetto"] = {
180700,
},
["Broken Shore Screen Effects"] = {
180701,
},
["Riaddestramento Abilità Seguace"] = {
180702,
},
["Riaddestramento Caratteristiche Seguace"] = {
180703,
},
["Rush Order Visual"] = {
180704,
},
["Portale della Legione Distrutto"] = {
180705,
},
["Sblocco \"La Legione Infuocata\""] = {
180706,
},
["Flagello della Legione"] = {
180707,
180782,
},
["Intro Conversation 1"] = {
180708,
225430,
},
["Dalaran Invisibile"] = {
180710,
},
["Jukebox Visual"] = {
180711,
},
["Jukebox Player Visual"] = {
180714,
},
["Cometa Arcana Intrappolata"] = {
180716,
},
["Item - Druid WoD PvP Balance 4P Bonus"] = {
180717,
},
["Furia Celestiale"] = {
180719,
},
["Tappo che Salta Via"] = {
180720,
},
["Item - Mage WoD PvP Frost 2P Bonus"] = {
180721,
180723,
},
["Controllo Barra dei Progressi"] = {
180730,
},
["Energizzazione Barra dei Progressi"] = {
180732,
181044,
181050,
},
["Rilascio Campo Statico"] = {
180737,
},
["Item - Mage WoD PvP Frost 4P Bonus"] = {
180741,
},
["Item - Monk WoD PvP Windwalker 2P Bonus"] = {
180743,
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
["Tradimento"] = {
180763,
457030,
},
["Item - Paladin WoD PvP Holy 4P Bonus"] = {
180766,
},
["Fortilizio della Fede"] = {
180767,
},
["Stellagosa"] = {
180768,
},
["Larry Test Polymorph High Arakkoa Warrior"] = {
180772,
},
["Evocazione: Voodani"] = {
180773,
},
["Fiamme Travolgenti"] = {
180776,
},
["Richiamo del Fuoco"] = {
180779,
180793,
180794,
180799,
299391,
338303,
378255,
385191,
1259712,
},
["Giardino di Elune"] = {
180786,
},
["Teletrasporto: Guarnigione"] = {
180791,
188792,
},
["Canalizzazione Chiaro di Luna"] = {
180792,
},
["Chiamata di Alatorva dei Reietti"] = {
180797,
185582,
},
["Canalizzazione Oracolo"] = {
180800,
},
["Distruzione Sentinella"] = {
180801,
},
["Luce della Salvezza"] = {
180803,
180807,
180811,
},
["Evocazione: Alexandros Mograine"] = {
180812,
337245,
},
["Push Week 1 Quests"] = {
180823,
},
["Spora del Sonno"] = {
180824,
180825,
},
["Aculeo Runico"] = {
180830,
180831,
180832,
},
["Rapporto dell'Esploratore della Guarnigione"] = {
180833,
},
["You Scratch My Back: Conversation"] = {
180835,
},
["Ascesa del Fuoco"] = {
180841,
},
["Ascesa dell'Aria"] = {
180842,
},
["Ascesa dell'Acqua"] = {
180843,
},
["Evocazione: Goren Sputa-acido"] = {
180845,
180879,
},
["Death of the Eldest: Accept Conversation"] = {
180847,
},
["Sciame di Sporoidi"] = {
180849,
180856,
180858,
180902,
},
["Recupero Brandicenere"] = {
180850,
180903,
181257,
182354,
199827,
225110,
},
["Lettera dell'Esploratore: Magnarok"] = {
180852,
},
["Assalto alla Cittadella"] = {
180854,
180934,
181096,
182004,
182044,
183843,
185026,
185592,
185593,
185634,
185643,
185644,
185645,
185646,
185664,
185665,
185671,
185672,
185678,
185679,
185680,
185681,
185682,
185683,
185700,
185701,
185758,
185832,
185885,
185888,
185894,
185895,
185896,
185991,
186002,
},
["Zaino Segnalatore Carico"] = {
180860,
},
["Visione di Morte"] = {
180861,
180866,
181488,
181517,
182030,
182428,
182433,
184320,
184329,
185458,
189242,
},
["Vilpozzanghera"] = {
180863,
184067,
184991,
185011,
189106,
244415,
},
["See Runas on Mana"] = {
180865,
},
["Rituale d'Evocazione Migliorato"] = {
180873,
},
["Trasporto in Prima Linea"] = {
180874,
},
["Balzo di Ferro"] = {
180885,
180888,
180889,
},
["Vilcontaminazione"] = {
180893,
},
["Vilraffica"] = {
180894,
182705,
192991,
199833,
200728,
200740,
200742,
200744,
200746,
211052,
211053,
222703,
222707,
235458,
240205,
240206,
240208,
241981,
241982,
242747,
251408,
258925,
258926,
388070,
400185,
},
["Tide Pool Splash State"] = {
180895,
},
["Tracking Quest Complete- Aggramar's Vault"] = {
180896,
},
["Apparizione Testa d'Idra"] = {
180897,
180898,
},
["Tracking Quest Cleared- Aggramar's Vault"] = {
180900,
},
["Remove Shadow of Death Aura"] = {
180901,
},
["Commissione: Stalla"] = {
180905,
},
["Commissione: Segheria"] = {
180906,
},
["Summon Demon - Quest Razing Your Rivals"] = {
180907,
},
["Energia Scatenata"] = {
180908,
180909,
181825,
189276,
218217,
252283,
307818,
439488,
439491,
439492,
439493,
439494,
},
["Rinascita Fuoco Fatuo"] = {
180910,
},
["Summon Demon - Quest Captured Imp"] = {
180911,
},
["Tanaan Wave Event: Summon Reshad"] = {
180912,
},
["Cielo Ardente"] = {
180914,
189062,
193243,
},
["Volontà del Nathrezim"] = {
180915,
},
["Volo: Isole Disperse"] = {
180919,
197545,
197552,
197878,
197881,
},
["Alexandros Mograine Vendicato"] = {
180920,
},
["Cavalieri dell'Apocalisse Sconfitti"] = {
180921,
},
["Alexandros Mograine Sconfitto"] = {
180922,
180978,
},
["Evocazione: Paladino"] = {
180925,
181905,
181908,
},
["Scarica Corrosiva"] = {
180926,
420791,
420795,
420796,
421014,
},
["Propulsori dei Roccianera"] = {
180927,
},
["Force Item: Iskar's Tome of Shadows"] = {
180929,
},
["Vuoto Turbinante"] = {
180932,
180937,
},
["Druido Risvegliato"] = {
180935,
},
["Libram della Conoscenza Vile"] = {
180938,
180941,
241545,
},
["Bomba del Vuoto"] = {
180939,
180940,
245903,
246026,
247175,
247176,
247180,
247197,
404027,
404033,
404035,
404040,
404042,
404046,
404048,
404059,
404060,
404062,
404167,
1220962,
1248138,
1248219,
},
["Dark Ascension - Abandon Cleanup"] = {
180942,
},
["Dark Ascension: Abandon Cleanup 1"] = {
180943,
},
["Nova d'Assedio"] = {
180944,
180945,
180955,
181094,
187760,
188575,
188576,
188577,
188579,
188580,
189563,
189600,
},
["Mente Confusa"] = {
180950,
1293307,
1314082,
},
["Sangue di Malinoth"] = {
180953,
},
["Tanaan Wave Event: Summon Scene 2"] = {
180957,
},
["Tanaan Wave Event: Scene"] = {
180958,
},
["Cure Ricevute Migliorate"] = {
180959,
},
["Salute Migliorata"] = {
180960,
223762,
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
["Demone da Spalla"] = {
180975,
180985,
181013,
239343,
239353,
},
["Volo: Cappella della Luce"] = {
180977,
},
["Tavolo del Comandante"] = {
180983,
185718,
187275,
192250,
192254,
192377,
193406,
194904,
203050,
280629,
280630,
},
["Benedetto dalla Luce"] = {
180984,
245272,
},
["Evocazione: Cavalieri del Sangue"] = {
181006,
185876,
186057,
186080,
186252,
},
["Dissoluzione Pietrificazione"] = {
181007,
},
["Seguace: Maxwell Tyrosus"] = {
181009,
},
["Evocazione: Eslasea"] = {
181010,
},
["Introduzione al Pilastro della Creazione"] = {
181011,
},
["Shoulder Demon - Clean-Up"] = {
181015,
239354,
},
["Evocazione: Pietre della Creazione"] = {
181019,
181021,
181022,
181023,
181024,
181025,
181026,
181027,
},
["Evocazione: Sharazaan"] = {
181029,
},
["Evocazione: Tirion Fordring"] = {
181032,
},
["Ping Daglop 1"] = {
181035,
},
["Ping Daglop 2"] = {
181036,
},
["Ping Daglop 3"] = {
181037,
},
["Ping Daglop 4"] = {
181038,
},
["Carica Prototipo"] = {
181051,
},
["Fune della Fenditura"] = {
181054,
},
["Trasferimento della Linea di Faglia"] = {
181055,
},
["Magia della Linea di Faglia"] = {
181056,
},
["Fenditura della Linea di Faglia"] = {
181057,
224760,
224761,
224762,
233023,
233091,
233092,
},
["Pietra Evolutiva Definitiva"] = {
181062,
370183,
},
["Richiamo Servitori"] = {
181063,
199817,
},
["Cloaked Shadowraider Visual"] = {
181064,
},
["Visione Cavalcaombre"] = {
181065,
181066,
},
["Antro dei Dormitori"] = {
181069,
},
["Mistura Instabile di Reshad"] = {
181070,
181071,
},
["Cuore di Quercia"] = {
181072,
},
["Difesa dei Re Antichi"] = {
181074,
},
["Evocazione: Koda"] = {
181076,
},
["Risucchio della Luna di Sangue"] = {
181077,
},
["Pozza d'Ombra"] = {
181079,
181082,
204345,
355137,
},
["Pozza Infetta"] = {
181081,
186560,
254463,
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
["Salute Luna di Sangue"] = {
181087,
},
["Faro della Legione"] = {
181088,
254757,
},
["Evento Scontro"] = {
181089,
},
["Reliquia Arcana di Altomaglio"] = {
181095,
},
["Salute Boss Luna di Sangue"] = {
181097,
},
["Marchio della Rovina"] = {
181099,
184073,
},
["Tracking Quest - Ruins of Kra'nak"] = {
181101,
181117,
},
["Marchio Eruzione"] = {
181102,
190477,
},
["Encounter Spawn"] = {
181113,
},
["Impulso Sismico Condotto"] = {
181114,
185806,
186762,
187052,
},
["Spina della Rovina"] = {
181116,
181119,
181122,
189717,
},
["Cosmetic Fel Storm Missile"] = {
181123,
},
["6.1 - Garrison - Jukebox - Jukebox Build Completion World State Set"] = {
181124,
183082,
},
["Teluur Spawn In Visual"] = {
181130,
},
["Traslazione di Fase"] = {
181138,
1218142,
1218148,
1220674,
1220679,
1228169,
1235054,
1235101,
1235102,
},
["Gaur Spawn In Visual"] = {
181139,
},
["Potere dell'Arcobaleno"] = {
181140,
},
["Evocazione: Fairbanks"] = {
181142,
},
["Trappola Infetta"] = {
181152,
181153,
239663,
239665,
},
["Eruzione di Sabbia"] = {
181157,
},
["Trailing the Tidestone: Citizen A Conversation"] = {
181164,
},
["Sabbie Rotolanti"] = {
181167,
},
["Gogg'nathog Spawn In Visual"] = {
181169,
},
["Sabbie Instabili"] = {
181177,
393043,
},
["Fleshsear Spawn In Visual"] = {
181181,
},
["Fleshsear Spawn in Finished"] = {
181182,
},
["Fel Streak Targeting Periodic Trigger"] = {
181184,
},
["Bersaglio Vilsequenza"] = {
181185,
183420,
},
["Annihilon Spawn In Visual"] = {
181186,
},
["Bear Test"] = {
181187,
},
["Bear Test 2"] = {
181189,
},
["Vilfuoco Infernale"] = {
181191,
181192,
},
["Retake Faronaar: Legion Portal Explosion"] = {
181199,
},
["Veggente Oscuro"] = {
181207,
},
["Rimozione Residuo"] = {
181209,
},
["Corda del Rampino"] = {
181211,
},
["Commissione: Fortilizio dei Nani"] = {
181215,
},
["Taxi: Lion's Watch to Aktar's Post"] = {
181216,
},
["Commissione: Fucina di Guerra"] = {
181217,
},
["Portale: Azsuna"] = {
181218,
241132,
},
["Commissione: Giardino d'Erbalismo"] = {
181219,
181220,
},
["Commissione: Miniera"] = {
181221,
181222,
},
["Varco della Legione"] = {
181223,
},
["Taxi: Vol'mar to Aktar's Post"] = {
181225,
},
["Impatto Tonante"] = {
181227,
187030,
211083,
420966,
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
["Trailing the Tidestone: Farondis Arrives Conversation"] = {
181247,
},
["Nar'thalas Has Fallen: Farondis' Torment Conversation"] = {
181248,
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
["Vilimp-losione"] = {
181255,
229051,
229054,
237716,
},
["Tumulo del Fuoco Fatuo"] = {
181258,
181259,
},
["Aura Spirituale"] = {
181260,
203950,
267881,
},
["TARGETING - Has Soul Link Aura"] = {
181262,
},
["Spruzzo Mareale"] = {
181265,
181267,
181450,
181452,
300309,
300373,
},
["Creazione Magnetite"] = {
181271,
},
["Apparizione di Reshad"] = {
181272,
181279,
},
["Apparizione Percy"] = {
181273,
181278,
},
["Sblocco \"L'ira del Re dei Lich\""] = {
181277,
},
["Sblocco \"La Devastazione\""] = {
181280,
},
["Vilfuria"] = {
181282,
182601,
1235034,
1235048,
1235049,
},
["Assalto Treno"] = {
181287,
183148,
},
["Evocazione: Ariok 1"] = {
181289,
},
["Crogiolo Fatuo"] = {
181290,
},
["The Master's Promontory: Falling Catcher Area Trigger"] = {
181291,
},
["Vilsfogo"] = {
181292,
},
["Vilsfogo Potenziato"] = {
181293,
},
["Rune Esplosive Potenziate"] = {
181297,
},
["Mani Stritolanti"] = {
181299,
319558,
319567,
319585,
319589,
319639,
333710,
333712,
333713,
333714,
342691,
},
["Mani Trascinanti"] = {
181300,
},
["Descrizione Carta di Hearthstone"] = {
181304,
},
["Schiacciamento Infetto"] = {
181307,
181345,
},
["Spirit Form - Targeting Aura"] = {
181309,
},
["Push Week 1 Quests Cover"] = {
181310,
},
["Twisting in the Nether: Kayn Shadowfury Backup Teleport for PC"] = {
181318,
},
["Weather Test"] = {
181319,
1219653,
1257561,
},
["Weather Test - Effect"] = {
181320,
},
["Forza Virtuosa"] = {
181328,
181337,
181352,
181911,
},
["Yesterday's Worlds: Illidan Stormrage's Guardian Aura"] = {
181329,
},
["Yesterday's Worlds: Summon Illidan Stormrage"] = {
181330,
},
["Evocazione: Vecchio e Oleoso"] = {
181332,
181333,
181334,
},
["Evocazione: Ariok 2"] = {
181336,
},
["Evocazione: Corruzione Melmosa"] = {
181342,
},
["Proiezione Astrale"] = {
181343,
226448,
},
["Test - Clear Spirit Targeting Aura"] = {
181344,
},
["Spazzata Lacerante"] = {
181346,
288516,
308938,
311748,
},
["Morso della Fame"] = {
181348,
},
["Imboscata!"] = {
181350,
263608,
322055,
322056,
322058,
322059,
332414,
332416,
332417,
1272296,
},
["Combo di Guisarma"] = {
181354,
},
["Pugni Energizzati"] = {
181355,
},
["Affondo di Guisarma"] = {
181358,
183377,
},
["Impatto Massiccio"] = {
181359,
183376,
246994,
263345,
365680,
365681,
365682,
369184,
369268,
},
["Evocazione: Aggressore"] = {
181360,
291396,
},
["Nota Trovata"] = {
181373,
},
["Rovina Trovata"] = {
181376,
},
["Santuario Trovato"] = {
181377,
},
["Pugno Instabile"] = {
181378,
181379,
181380,
},
["Manto di Kil'jaeden"] = {
181381,
181754,
},
["Rivelazione della Luce"] = {
181382,
181387,
181707,
430509,
430551,
},
["Zanna di Mana"] = {
181383,
209515,
209516,
},
["Tomo Trovato"] = {
181384,
},
["Pizzicata alle Gambe"] = {
181386,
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
433919,
},
["Infusione della Linea di Faglia"] = {
181392,
},
["Spruzzo di Sale"] = {
181393,
228890,
},
["Richiamo del Gran Signore"] = {
181395,
182514,
},
["Furia della Pietra delle Maree"] = {
181402,
197936,
},
["Head of the Snake: Farondis Finale Conversation"] = {
181404,
},
["6.1 Pet Battles - Pet Supplies (Traveler's)"] = {
181405,
},
["Essenza Bruciata Potente"] = {
181415,
},
["Essenza di Forgiacciaio Potente"] = {
181416,
},
["Essenza di Veracciaio Potente"] = {
181417,
},
["Essenza di Malastoffa Potente"] = {
181418,
},
["Taladite dell'Amplificazione Potente"] = {
181419,
},
["Cristallo dell'Arma Potente"] = {
181420,
},
["Tarocco Stregato Potente"] = {
181421,
},
["Kit di Messa a Punto per Mirino di Precisione"] = {
181422,
},
["Lenti Ottagonali di Oglethorpe"] = {
181423,
},
["Maledizione della Banshee"] = {
181424,
},
["Lamento Snervante"] = {
181426,
},
["Has Taken Damage"] = {
181432,
},
["Espulsione Anima"] = {
181433,
183022,
183023,
213625,
213638,
213648,
272233,
272234,
272238,
288857,
288858,
288859,
290085,
307327,
307329,
308003,
319390,
319414,
319420,
319633,
},
["Viltempesta Infernale"] = {
181434,
181557,
181563,
181566,
181567,
181571,
181572,
181961,
},
["Taglio Sferzante"] = {
181437,
181548,
181549,
181550,
181554,
181890,
197002,
208582,
334329,
334614,
334615,
334618,
},
["Mana in Eccesso"] = {
181438,
181439,
},
["Presenza di Ariok"] = {
181440,
181441,
},
["Tocco Risonante"] = {
181442,
},
["Tempesta Lunare"] = {
181445,
181446,
181448,
181449,
298992,
298993,
1253732,
1253733,
1253734,
},
["Darkmoon Tonk Achievement Spell"] = {
181451,
},
["Tridente delle Anime"] = {
181454,
},
["Rimozione Tridente"] = {
181456,
210231,
},
["Visione di Azshara"] = {
181460,
},
["Fendente di Distruzione"] = {
181461,
189009,
189964,
247415,
247416,
247417,
},
["Vilspazzata"] = {
181462,
181463,
238618,
250701,
250703,
},
["Lamento Spettrale"] = {
181466,
215693,
221117,
221120,
329430,
329862,
455012,
},
["Lacrime Congelate"] = {
181468,
181469,
},
["Kill Credit: Spoke with BH Ghost Chief"] = {
181472,
},
["Maledizione d'Anima"] = {
181473,
256874,
},
["Nucleo Esposto"] = {
181477,
181479,
219102,
219104,
269898,
269899,
360409,
360412,
366514,
366556,
366608,
366609,
367224,
1224760,
1246761,
},
["Evocazione: Malfurion"] = {
181481,
181853,
185825,
189996,
191653,
202555,
},
["Conversation - Reshad Ruin"] = {
181482,
},
["10 Ring Toss Win Spell"] = {
181484,
},
["Cenarius' Plight: Conversation"] = {
181485,
},
["Afflizione Maledetta"] = {
181486,
},
["Conversation - Reshad Note"] = {
181487,
187297,
},
["Trigger Convo - Reshad Shrine"] = {
181489,
},
["Rolling With the Tidestone: Conversation"] = {
181490,
},
["Eye Spawn Spell"] = {
181493,
},
["Pulsante della Pistola a Rampino"] = {
181497,
},
["Scia di Distruzione"] = {
181498,
181499,
183876,
184578,
184617,
184687,
210913,
210916,
234807,
234808,
247419,
247432,
247440,
254201,
},
["Seme della Distruzione"] = {
181501,
181508,
181515,
210879,
210896,
247437,
247438,
},
["Oscurità Crescente"] = {
181504,
181509,
231817,
247915,
263127,
265451,
265452,
265454,
265530,
265558,
265559,
265560,
267350,
268916,
271030,
271032,
271035,
274730,
275084,
275925,
297822,
297872,
297875,
297880,
306765,
306766,
306767,
341370,
443760,
446743,
446753,
446836,
},
["Test - Inflict Shadow Damage"] = {
181514,
},
["Manuale: Amico Ogre"] = {
181523,
},
["Seguace: Fen Tao"] = {
181526,
},
["Morte Scampata"] = {
181528,
187034,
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
["Lama Scheggiata"] = {
181533,
277073,
365877,
},
["Schiacciamento delle Maree"] = {
181535,
},
["Rocketeer, Basic Aura"] = {
181537,
},
["Wanderluster, Basic Aura"] = {
181538,
},
["Powermonger, Basic Aura"] = {
181539,
},
["Khadgar Intro Convo"] = {
181544,
187989,
},
["Scudo del Caos"] = {
181545,
},
["Stage 3 Port"] = {
181546,
224997,
},
["Incantamento Fantastico"] = {
181551,
},
["Evocazione: Imperatrice"] = {
181556,
},
["Evocazione: Goblin Stordito dalle Spore"] = {
181558,
},
["Sguardo di Sargeras"] = {
181559,
233457,
258068,
},
["Creazione Produzione - Torre della Magia"] = {
181564,
181565,
181677,
},
["Sblocco \"Cuore di Pandaria\""] = {
181570,
},
["Trascinamento Ancora"] = {
181573,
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
["Urlo Roboante"] = {
181582,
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
["Cannone del Fuoco"] = {
181593,
181594,
},
["Remove Players from Death Phase"] = {
181595,
},
["Sblocco \"Lunargenta\""] = {
181596,
},
["Sguardo di Mannoroth"] = {
181597,
181617,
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
["Vigore della Luce"] = {
181618,
181619,
181620,
},
["Guaritore Legittimo"] = {
181621,
181622,
181623,
},
["Trasmutazione: Iperfuoco in Iperterra"] = {
181625,
},
["Evocazione: Spirito del Sangue"] = {
181626,
},
["Trasmutazione: Iperfuoco in Iperaria"] = {
181627,
},
["Trasmutazione: Iperfuoco in Iperacqua"] = {
181628,
},
["Trasmutazione: Iperacqua in Iperterra"] = {
181629,
},
["Trasmutazione: Iperacqua in Iperaria"] = {
181630,
},
["Trasmutazione: Iperterra in Iperaria"] = {
181631,
},
["Trasmutazione: Iperterra in Iperfuoco"] = {
181632,
},
["Trasmutazione: Iperaria in Iperfuoco"] = {
181633,
},
["Trasmutazione: Iperacqua in Iperfuoco"] = {
181634,
},
["Trasmutazione: Iperterra in Iperacqua"] = {
181635,
},
["Trasmutazione: Iperaria in Iperacqua"] = {
181636,
},
["Trasmutazione: Iperaria in Iperterra"] = {
181637,
},
["Tomo degli Iperelementi"] = {
181638,
},
["Trasmutazione: Sangue Selvaggio"] = {
181643,
},
["Pietra del Vento"] = {
181647,
},
["Pietra della Terra"] = {
181648,
},
["Pietra dell'Acqua"] = {
181649,
},
["Pietra del Fuoco"] = {
181650,
212284,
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
["Apparizione Esiliato Illusorio"] = {
181660,
},
["Pydarter - Costume Scale"] = {
181661,
},
["Conversation - BH Chief Ghost On Enter"] = {
181664,
},
["Vilbalzo"] = {
181670,
181674,
181675,
182207,
182208,
182210,
183308,
},
["Visioni di Kilrogg"] = {
181672,
181673,
181680,
181681,
181682,
184282,
188440,
189037,
},
["Conversation - Visions of Kilrogg"] = {
181676,
},
["Stage 3 Scene Done"] = {
181678,
224996,
},
["Cancel Kilrogg Scene"] = {
181685,
},
["Evocazione: Esploratore"] = {
181686,
183448,
205485,
205487,
248474,
},
["Ladder Teleport"] = {
181687,
},
["Kill Credit and Cleanup - Ally"] = {
181691,
},
["Residuo Ardente"] = {
181694,
185686,
191452,
419342,
},
["Residuo Infetto"] = {
181695,
185687,
191451,
},
["Spezza Volontà"] = {
181697,
224507,
255671,
337107,
351907,
352492,
352891,
357157,
},
["Rituale del Risveglio"] = {
181703,
181850,
1227477,
1227479,
1227668,
1289683,
1289734,
1295124,
},
["Liberazione Cucciolo"] = {
181704,
},
["Camuffamento da Kvaldir"] = {
181705,
193226,
},
["Fermezza Selvaggia"] = {
181706,
},
["Sguardo di Helira"] = {
181709,
},
["Event - Ariok To Guard Eye Cave"] = {
181713,
},
["Musicofono della Guarnigione"] = {
181715,
},
["Cancel Ariok Bodyguard"] = {
181716,
},
["Evocazione: Ariok 4"] = {
181727,
},
["Vilricerca"] = {
181735,
181736,
181738,
181792,
181793,
427688,
434404,
438973,
},
["Item - Monk WoD PvP Windwalker 4P Bonus"] = {
181742,
},
["Fermezza di Xuen"] = {
181744,
},
["Coppa di Gul'dan"] = {
181745,
181761,
181763,
},
["Vildetonazione"] = {
181748,
183353,
184537,
193610,
200619,
202473,
211464,
212551,
250169,
1216538,
1290812,
},
["Event - Ariok Sees Ritual Site"] = {
181755,
},
["Salvataggio Cucciolo di Fiera della Notte"] = {
181756,
},
["Globulo di Vilsangue"] = {
181757,
},
["Impronta Demoniaca"] = {
181760,
},
["Larry Test Polymorph - Iskar - Outcast"] = {
181762,
},
["Fotocamera S.E.L.F.I.E."] = {
181765,
286166,
},
["Filtro per Effetto Disegnato"] = {
181767,
},
["Iskar Transform FX"] = {
181768,
},
["Senegos Breath FX"] = {
181769,
},
["Conversation - Ariok and Angry Spirits"] = {
181771,
},
["Filtro per Bianco e Nero"] = {
181773,
},
["Bottino: Audioscheda \"Fantasma\""] = {
181774,
},
["Rimozione Fotocamera S.E.L.F.I.E."] = {
181775,
257752,
262340,
355384,
385092,
1226562,
1231661,
},
["Visuale Spirito Infuriato"] = {
181776,
},
["Filtro della Morte"] = {
181779,
},
["Tanaan Wave Event: Summon Scene 3"] = {
181780,
},
["Tidestone Pool FX"] = {
181782,
},
["Cosmetic - Reshad's Vision"] = {
181784,
},
["Chains of Despair Self Aura A"] = {
181786,
},
["Chains of Despair Self Aura B"] = {
181787,
},
["Lanterna di Helira"] = {
181790,
},
["Trasformazione: Guerriero Valente"] = {
181794,
},
["Retake Faronaar: Lord Perdition's Cosmetic Aura"] = {
181795,
},
["Azsuna Finale Cinematic"] = {
181797,
181798,
},
["Forza d'Ombra"] = {
181799,
181838,
181839,
181841,
181847,
181849,
182112,
213503,
213506,
261659,
308914,
},
["Risposta"] = {
181800,
307446,
307447,
307448,
307498,
307499,
307500,
307503,
307504,
307505,
},
["Radiosità Illusoria"] = {
181823,
},
["Corruzione Illusoria"] = {
181824,
187990,
},
["Vilconduzione"] = {
181827,
181864,
184452,
185297,
185298,
187998,
188438,
},
["Adam's Hunter's Mark Aura - Double Debug"] = {
181830,
},
["Vilcatena di Fulmini"] = {
181832,
241198,
},
["Scatto Selfie"] = {
181842,
257754,
262332,
385090,
1226560,
1231358,
},
["Evocazione: Draco Alazzurra"] = {
181843,
},
["Generic - Aura Blue Tall  (Large)"] = {
181846,
},
["Evocazione: Elothir"] = {
181855,
},
["Evocazione: Koda Zampaferrea"] = {
181856,
},
["Summon Ysera Event Bunny"] = {
181857,
},
["Distruzione Armamenti"] = {
181858,
181859,
},
["Bottino: Audioscheda \"Totem di Faucebigia\""] = {
181866,
},
["Divoramento Energia"] = {
181868,
186575,
186577,
},
["Illusione: Infusione Sacra"] = {
181870,
},
["_JKL Transform Suppression Test"] = {
181872,
},
["Fuga d'Ombra"] = {
181873,
},
["Dialogo con Elalrea"] = {
181877,
},
["Evocazione: Nyandra"] = {
181879,
},
["Allontanamento di Reshad"] = {
181882,
},
["Kit di Lenti per Fotocamera S.E.L.F.I.E."] = {
181883,
},
["Fotocamera S.E.L.F.I.E. v2"] = {
181884,
},
["Cannoni dei Gronn Montati - Disabilitati"] = {
181891,
},
["Raffica di Vilbombe"] = {
181892,
181893,
181894,
},
["Never Use This Aura"] = {
181895,
},
["Inquisizione Oscura"] = {
181899,
181900,
181901,
181902,
181903,
181904,
},
["General Trigger 1 to DPS Add"] = {
181916,
},
["General Trigger 1 to Healer Add"] = {
181919,
},
["General Trigger 1 to Tank Add"] = {
181920,
},
["Esplosione Infetta"] = {
181921,
191955,
191974,
194242,
201714,
214720,
214721,
215589,
215590,
215591,
215592,
215593,
},
["Fase Terrestre"] = {
181923,
},
["Stage 3 Scene"] = {
181926,
224998,
},
["Scia di Carburante"] = {
181931,
181932,
182003,
182668,
185283,
},
["Santuario Benedetto"] = {
181933,
181944,
273313,
},
["Esplosione di Vilscorie"] = {
181945,
181947,
202590,
},
["Canalizzazione Risucchio d'Anima"] = {
181946,
},
["Viltempesta Infernale Potenziata"] = {
181948,
181951,
181954,
189279,
189280,
189281,
},
["Osservazione del Guardiano"] = {
181949,
181950,
},
["Venti Illusori"] = {
181953,
181956,
181957,
182017,
182082,
182691,
185752,
185757,
187037,
187038,
187041,
},
["Abbraccio di Sargeras"] = {
181958,
181960,
},
["Taglio Corrompente"] = {
181962,
},
["Bersaglio Raggio dell'Anima"] = {
181967,
},
["Palingenesi Oscura"] = {
181969,
331605,
331607,
},
["Unità di Contenimento"] = {
181970,
182151,
},
["Distruzione Icore"] = {
181971,
181972,
},
["Banchetto di Anime"] = {
181973,
182189,
185274,
188663,
188920,
207693,
207697,
218280,
440861,
444072,
444842,
449706,
450752,
1232310,
1237270,
},
["Remove Soul Energy"] = {
181976,
},
["Tower Destroyed 1"] = {
181978,
218618,
224901,
224902,
},
["Finale Ship VFX"] = {
181979,
},
["Idropompa"] = {
181981,
182144,
},
["Resti Oscuri"] = {
181982,
},
["In Arena"] = {
181983,
},
["Castigo Duraturo"] = {
181984,
182034,
182035,
},
["Guardiano Duraturo"] = {
181986,
},
["GJC"] = {
181995,
},
["Start Quest: New Goods"] = {
181996,
182175,
},
["Globo Instabile"] = {
182001,
185248,
185250,
187172,
303118,
303132,
341764,
341768,
},
["Sguardo di Mannoroth Potenziato"] = {
182006,
182011,
},
["Fuocobomba Instabile"] = {
182010,
182523,
182534,
},
["Aumento Salute Massima"] = {
182012,
},
["Salto sulla Pozza"] = {
182013,
},
["Dummy Interact (Kick)"] = {
182014,
},
["Audiofono Portatile"] = {
182015,
},
["Eye of Anzu Hidden Movement force canceling aura"] = {
182016,
},
["Rimozione Venti Illusori"] = {
182019,
},
["Pugni a Terra"] = {
182020,
182022,
185323,
185327,
206420,
206424,
},
["Pompaggio"] = {
182021,
182139,
287799,
287800,
287860,
310107,
310110,
},
["Evocazione: Jarl"] = {
182023,
},
["Despawn Scout"] = {
182029,
},
["Ombre Osservanti"] = {
182031,
185072,
185092,
189425,
},
["Force Clear Advert"] = {
182036,
},
["Evocazione: Senegos"] = {
182037,
},
["Difese Infrante"] = {
182038,
209574,
209706,
248580,
248625,
266238,
321312,
427360,
},
["Scioccato"] = {
182039,
193772,
194902,
244748,
250224,
291534,
350454,
355683,
358168,
1235615,
1240378,
1261905,
},
["Vilricerca Potenziata"] = {
182040,
182076,
182077,
182336,
},
["Distruzione Vincoli"] = {
182046,
193480,
193637,
399658,
},
["Tempesta di Vilfuoco"] = {
182050,
182053,
},
["Carica di Vilfiamma"] = {
182051,
182997,
184247,
190161,
},
["Massima Potenza"] = {
182055,
232880,
409539,
418683,
430839,
430849,
430861,
430929,
430932,
431133,
431134,
431138,
431139,
431144,
473227,
},
["Proiettili di Vilfuoco"] = {
182056,
},
["Ashbringer - Jailer - Floating Flavor Scene"] = {
182061,
},
["Warm Up Azsuna Finale"] = {
182064,
},
["Balzo Contundente"] = {
182066,
182348,
182362,
182370,
186445,
186449,
187377,
},
["Esplosione Fulminatore a Scambio"] = {
182081,
},
["Forza d'Ombra Potenziata"] = {
182084,
182085,
182086,
182088,
185080,
},
["Mano di Gul'dan Pronta!"] = {
182087,
},
["Protezione della Forza d'Ombra"] = {
182090,
},
["Canalizzazione Vilcorruzione"] = {
182091,
},
["Nova della Corruzione"] = {
182092,
187638,
207830,
225896,
},
["Artigli Incrostati"] = {
182096,
},
["Utilizzo Drago"] = {
182097,
182990,
182998,
226786,
},
["Ride Dragon Cast"] = {
182101,
},
["Test 422094"] = {
182102,
182103,
},
["Distruzione Lanterna di Helira"] = {
182107,
},
["Sneak by Guarm: Remove Kvaldir Disguise"] = {
182109,
},
["Taglio della Legione"] = {
182110,
182136,
182146,
},
["Benedizione di Elothir"] = {
182111,
},
["Forze Persistenti"] = {
182113,
},
["Accumulo Energia"] = {
182114,
185538,
193245,
200086,
201444,
223304,
338724,
},
["Forgiatura Primordiale"] = {
182116,
},
["Vilfrenesia"] = {
182118,
217975,
227913,
237307,
254293,
417641,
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
["Esplosione Cristallo"] = {
182124,
},
["Runografia Primordiale"] = {
182125,
},
["Cristallo Focalizzante Infettivo"] = {
182126,
},
["Oreficeria Primordiale"] = {
182127,
},
["Vincolo Temporale"] = {
182129,
},
["Rutto di Bile"] = {
182132,
182134,
},
["Miserabile"] = {
182142,
356032,
356033,
},
["Assalto Nauseabondo"] = {
182145,
},
["Nuvola Disgustosa"] = {
182147,
},
["Dardo di Piaga"] = {
182148,
221285,
235255,
277812,
320120,
416747,
1262941,
},
["Dardi di Piaga"] = {
182150,
},
["Vilartigli"] = {
182153,
183678,
184419,
190679,
190680,
213575,
239931,
239932,
245509,
420668,
420669,
432789,
1262015,
},
["Conversation - Eredar and Teron on Enter"] = {
182163,
},
["Scene: Teron Defeated"] = {
182164,
},
["Scene: Teron Defeated - Gorefiend Summon"] = {
182165,
},
["Scene: Teron Defeated - Liadrin Summon"] = {
182166,
},
["Scene: Teron Defeated - Yrel Summon"] = {
182167,
},
["Sangue di Mannoroth"] = {
182168,
182171,
420083,
},
["Vilchakram"] = {
182173,
182178,
182198,
182200,
182202,
182216,
182244,
184874,
184941,
},
["World - No Shoes"] = {
182176,
},
["Furto di Stivali"] = {
182177,
},
["Scudo di Malacarne"] = {
182181,
},
["Passo Distorto"] = {
182184,
224186,
224187,
},
["Fendente Distorto"] = {
182185,
},
["Conversation - Gorefiend Defeated"] = {
182186,
},
["Vilcucciolo"] = {
182188,
184480,
},
["Cancel Gorefiend Scene"] = {
182190,
},
["Fiammata Infernale"] = {
182191,
182192,
},
["Riciclaggio!"] = {
182201,
},
["Demon Portal Visual"] = {
182206,
},
["Colpito dai Laser"] = {
182211,
},
["Rally Prevention Aura"] = {
182213,
},
["Teron Fuori!"] = {
182214,
},
["Test Grid"] = {
182215,
},
["Residuo di Vilfiamma"] = {
182218,
},
["Portale: Vol'mar"] = {
182220,
},
["Spawn Gul'dan Visual"] = {
182221,
},
["Scene: Fel Cannon Explodes - Fel Cannon"] = {
182222,
},
["Scene: Fel Cannon Explodes"] = {
182223,
},
["Gul'dan Spire Cosmetic Channel Visual"] = {
182224,
},
["Amo Tagliente"] = {
182226,
},
["Portale: Presidio del Leone"] = {
182228,
},
["Mani Infuse"] = {
182238,
182239,
182240,
},
["Consegna della Luce"] = {
182241,
182242,
182243,
182479,
200294,
},
["Respinta d'Ombra"] = {
182245,
182246,
182247,
},
["Estensione dell'Alta Lama"] = {
182248,
183306,
},
["Spezzamaledizioni"] = {
182249,
},
["Araldo dell'Ira"] = {
182250,
},
["Richiesta di Giustizia"] = {
182251,
183321,
183403,
},
["Tracking Quest - W1 - Start Demon Attack"] = {
182254,
},
["Zap Mannoroth Visual"] = {
182258,
182259,
186648,
},
["P3 Transform"] = {
182263,
182264,
},
["Rocket Cheat Detection"] = {
182265,
},
["Congedo Garona"] = {
182267,
},
["Pulitura Pesce"] = {
182268,
},
["Quest Abandon Cleanup"] = {
182269,
},
["Scene Cancelled"] = {
182270,
},
["Colore Potenza"] = {
182274,
325856,
},
["Sleeping Sleep - Leviathan Hatchling"] = {
182277,
},
["Cosmetic - Drum Stick Hand Visual"] = {
182278,
},
["Power Released On Contact"] = {
182282,
},
["Kill Credit: Destroyed Mortar"] = {
182283,
},
["Murloc del Profondo"] = {
182284,
},
["Vilseparazione"] = {
182285,
188909,
387399,
387402,
387417,
},
["Trasporto Asse"] = {
182286,
182301,
262418,
459928,
},
["Morgan Test 5"] = {
182288,
},
["Grande Vilesplosione"] = {
182291,
189069,
},
["Furia della Lama"] = {
182294,
182296,
182505,
182507,
},
["Grapple Ready"] = {
182299,
182300,
182602,
182637,
182638,
182655,
215262,
},
["Item - Rogue WoD PvP Combat 4P Bonus"] = {
182303,
},
["Trasporto Barile di Piaga"] = {
182305,
327657,
},
["Rated PvP Transform Suppression"] = {
182306,
},
["Controvento"] = {
182308,
},
["Proiettili del Fuoco Infernale"] = {
182309,
183813,
183919,
183920,
183947,
183955,
183957,
229997,
230005,
233881,
233882,
233952,
},
["Pestilenza"] = {
182312,
191729,
205122,
233614,
233631,
277234,
316278,
316279,
327093,
333413,
344716,
},
["Affondo Vorace"] = {
182314,
182315,
},
["Rituale Oscuro"] = {
182316,
253240,
306456,
306457,
306458,
308579,
309511,
309537,
309582,
309656,
309657,
322171,
322411,
322414,
455619,
455803,
455808,
1269285,
},
["6.2 - Tanaan Invasion - Boat Scene - Teleport Units"] = {
182317,
},
["Aiuto di Yrel"] = {
182318,
182319,
182320,
},
["Conversation - Yrel Off Bridge"] = {
182321,
},
["Conversation - Yrel Near Bleeding Hollow"] = {
182322,
},
["Ferite Illusorie"] = {
182323,
182324,
182325,
},
["Chains of Despair Self Aura C"] = {
182326,
},
["Mrgggrrrll!"] = {
182327,
},
["Tempesta Localizzata"] = {
182333,
182334,
392400,
392917,
392918,
392919,
392920,
392921,
392922,
427404,
427439,
427455,
},
["Presenza Demoniaca"] = {
182335,
200382,
},
["Morso Infettivo"] = {
182338,
195303,
337945,
373581,
},
["Tracking Quest - The Fel Forge"] = {
182339,
182340,
},
["Guscio con Punte"] = {
182341,
182342,
},
["Ottavino del Fuoco Focoso"] = {
182346,
259875,
259892,
},
["Impalamento Corallo"] = {
182347,
},
["Conversation - Yrel - Death of Rulkrik"] = {
182349,
},
["Conversation - Yrel - Death of Magril"] = {
182350,
},
["Conversation - Yrel Near Cultists"] = {
182351,
},
["Conversation - Yrel at the Gates"] = {
182353,
},
["_JKL Test Anim State Kit"] = {
182361,
},
["Area Trigger Dialog"] = {
182363,
182474,
182481,
182501,
},
["Aura: Anima Intrappolata"] = {
182364,
},
["Vilfiamma"] = {
182365,
183737,
202861,
211208,
211480,
215311,
216719,
236517,
403273,
},
["Potere Incauto"] = {
182367,
},
["Summon Naielle To Run To Hub"] = {
182368,
},
["Conversation - Naielle Attracts Player"] = {
182371,
},
["Vulnerabilità alle Fiamme"] = {
182373,
376784,
},
["Conversation - Naielle At Hub"] = {
182374,
},
["Cancel Aura: Trapped Soul"] = {
182376,
},
["Summon Nightmane - 1"] = {
182377,
},
["Evocazione: Oldrin"] = {
182378,
182482,
},
["Evocazione: Elalrea"] = {
182379,
},
["Parole d'Angoscia"] = {
182384,
},
["Force Cast: Summon"] = {
182385,
},
["Taxi: A - From Lion's Watch to Iron Front - JMC"] = {
182388,
},
["Aura di Scheletro dell'Ombra"] = {
182400,
},
["Partenza di Nathanos dall'Isola"] = {
182411,
},
["Cosmetic - Shadowy Construct Death"] = {
182414,
},
["Equipaggiamento da Addestramento"] = {
182422,
},
["Click Me Cosmetic"] = {
182424,
210599,
},
["Arrivo di Nathanos sulla Spiaggia"] = {
182426,
},
["Training Gear Area Trigger"] = {
182432,
},
["Beam to Portal"] = {
182435,
206576,
},
["Arganoth Combat Conversation"] = {
182441,
},
["Trasportato da Valk"] = {
182460,
},
["Freccia della Piaga"] = {
182463,
182465,
182466,
},
["Portale per la Guarnigione"] = {
182464,
},
["Contaminazione"] = {
182472,
203401,
267759,
273677,
1242073,
1269352,
1269355,
1284257,
1284258,
1294930,
1294931,
1294932,
},
["Dardo d'Anima"] = {
182473,
182498,
260698,
260699,
264024,
329322,
357086,
426596,
1239732,
1247403,
1247404,
1294971,
1294972,
1311494,
1314108,
},
["Grapple Point"] = {
182476,
182484,
222312,
347379,
},
["Globulo di Sangue Lento"] = {
182500,
},
["PH Elevator Ride Down"] = {
182502,
},
["PH Elevator Ride Up"] = {
182503,
},
["Chiamata della Legione"] = {
182510,
182511,
196977,
1237707,
1237710,
1242433,
1249771,
},
["Foto B.O.M.B."] = {
182512,
182563,
290843,
},
["Tormento Distorcente"] = {
182513,
},
["Camuffamento da Orsocorvo"] = {
182517,
192999,
},
["Fiammata Improvvisa"] = {
182522,
421326,
421456,
421461,
421462,
421467,
427299,
427319,
},
["Ulcera Perforante"] = {
182524,
182525,
182528,
183532,
183533,
186847,
186853,
},
["Evocazione: Dama Liadrin"] = {
182527,
182538,
185877,
186059,
186076,
186141,
186249,
186280,
187343,
222622,
},
["Catena Chiodata"] = {
182529,
},
["Digest Warning Aura"] = {
182530,
},
["Fissazioni Oscure"] = {
182535,
},
["Acqua di Pozzo Lunare"] = {
182536,
},
["Corruzione di Gul'dan"] = {
182537,
},
["Evocazione: Sangueprode"] = {
182539,
185878,
186060,
186077,
186250,
},
["Evocazione: Furiasangue"] = {
182540,
185879,
186062,
186079,
186251,
},
["Evocazione: Kelerun"] = {
182541,
},
["Raggio della Corruzione di Gul'dan"] = {
182542,
},
["Evocazione: Mehlar"] = {
182543,
},
["Ferite Contaminate"] = {
182544,
182545,
},
["Jump to current Target"] = {
182558,
},
["Richiamo dell'Afflizione"] = {
182561,
},
["Intro Convo"] = {
182564,
223950,
},
["Morso Arcano"] = {
182566,
232971,
},
["Richiamo di Odyn"] = {
182568,
},
["Nuvola Fluttuante"] = {
182571,
182579,
},
["Vilbarriera Elementale"] = {
182573,
},
["Prigione Lucida"] = {
182578,
182581,
},
["Captain Tattersail Leaves"] = {
182584,
},
["Soul Searching: Force Cast - Clone Target"] = {
182586,
},
["Maintain Summon: Drifting Jarl"] = {
182587,
},
["Incenerimento Ossessivo"] = {
182589,
},
["Riding Dust Trail"] = {
182590,
270973,
},
["Firma Contratto"] = {
182592,
182593,
},
["Evocazione: Inseguitore Oscuro"] = {
182596,
184417,
},
["Evocazione: Campioni del Sole"] = {
182598,
182613,
182614,
182615,
182616,
182617,
182624,
182683,
182684,
182685,
182686,
182687,
182688,
186159,
186161,
186162,
186163,
186177,
186178,
186179,
186180,
},
["Inginocchiamento da Helira"] = {
182599,
},
["Grapple Point Marker"] = {
182605,
182634,
182636,
},
["Area Dummy"] = {
182607,
182610,
},
["Grapple Marker"] = {
182612,
},
["Grave Golem Periodic"] = {
182625,
182626,
},
["Ira della Natura"] = {
182627,
182654,
332350,
332351,
},
["Aiuto di Cenarion"] = {
182628,
},
["Kill Credit: Oronok at Hub"] = {
182630,
191457,
},
["Grapple Marker Area Trigger"] = {
182633,
182645,
182646,
182656,
},
["Game Object Despawn Periodic"] = {
182641,
},
["Destino Oscuro"] = {
182644,
182659,
182664,
353122,
353123,
},
["Arganoth Death Conversation"] = {
182647,
},
["Consumo Magia"] = {
182657,
186562,
189215,
229714,
245000,
278326,
338834,
1277738,
1295135,
},
["Summon Ships Visual"] = {
182662,
},
["Aspetto di Ursol"] = {
182665,
},
["Game Object Despawn Effect"] = {
182669,
},
["Evocazione: Paladini"] = {
182673,
182674,
184627,
184705,
186152,
186172,
},
["Conversation - Flightmaster Shouts At Player"] = {
182676,
},
["Strana Birra"] = {
182681,
},
["Nucleo Infernale"] = {
182692,
188989,
363744,
363812,
363814,
},
["Feather Cheat Detection"] = {
182695,
},
["Portal Closer Exists"] = {
182696,
},
["Setup Portal Closer Area Trigger"] = {
182697,
},
["Assalto Ittico"] = {
182701,
},
["Infusione di Morte"] = {
182710,
189736,
189738,
},
["Cavalcatura"] = {
182711,
244993,
348125,
1232173,
1245622,
1285449,
1285460,
1285717,
1285718,
},
["Scene: Gul'dan Steals Cipher"] = {
182715,
},
["Scene: Gul'dan Steals Cipher - Gul'dan"] = {
182716,
},
["Fantasma Omnibus"] = {
182718,
},
["Grapple Land"] = {
182719,
218238,
},
["Aspetto di Shakama"] = {
182723,
},
["Aspetti di Elune"] = {
182724,
},
["Lancio Gancio"] = {
182725,
184306,
187766,
},
["I am a Hook"] = {
182727,
},
["Colpo di Pancia"] = {
182728,
212878,
222239,
245852,
245855,
385531,
385691,
},
["Canalizzazione del Fuoco di Gul'dan"] = {
182729,
},
["Corda Curva"] = {
182730,
226390,
},
["Evocazione: Pipistrelli Carogna"] = {
182731,
},
["Carica Primordiale"] = {
182732,
},
["Stordimento Primordiale"] = {
182733,
},
["Attivazione Periodica"] = {
182736,
262011,
},
["Corda Stretta"] = {
182737,
226396,
},
["Scene: Gul'dan After Cyrukh Killed"] = {
182738,
},
["Rancore"] = {
182739,
224005,
226787,
335872,
335873,
384979,
384980,
384981,
},
["Spazzata Primordiale"] = {
182741,
},
["Summoning Visual"] = {
182742,
},
["Aggancio sul Fortilizio"] = {
182745,
},
["I am a Coiled Rope"] = {
182746,
},
["Corda a Terra"] = {
182748,
184301,
},
["Gorebeak Area Trigger"] = {
182750,
},
["Gorebeak Arrival Conversation"] = {
182751,
},
["Scene: Oronok Destroys Wall - H"] = {
182752,
},
["Scene: Oronok Destroys Wall - Oronok"] = {
182753,
190936,
190937,
190938,
},
["Scorta Roark"] = {
182755,
189973,
},
["Tell Roark to Despawn"] = {
182757,
},
["Rampant Mandragora Area Trigger"] = {
182761,
},
["Scene: Gul'dan At Finale"] = {
182766,
},
["Scene: Gul'dan At Finale - Gul'dan"] = {
182767,
},
["Ossessione dell'Oltretomba"] = {
182769,
},
["Ping Roark: Docks Flavor"] = {
182771,
},
["Ping Roark: Grapple Flavor"] = {
182772,
},
["Armi Pesanti"] = {
182773,
},
["Avanguardia di Wrynn"] = {
182775,
},
["Giudizio Prototipo"] = {
182776,
},
["Perdita Vapore"] = {
182777,
182779,
},
["Fissazioni"] = {
182778,
182780,
},
["Elune's Kiss Area Trigger"] = {
182781,
},
["Luce"] = {
182782,
205056,
218349,
218358,
234294,
234783,
234929,
237246,
243893,
279610,
299685,
419658,
426766,
444346,
444419,
445876,
446053,
446065,
1265531,
1270211,
1284936,
1313973,
},
["Infernale Risucchiato"] = {
182784,
},
["Corda di Roark"] = {
182785,
},
["Ping Roark: Use the Grapple"] = {
182786,
},
["Ruggito Primordiale"] = {
182789,
305894,
355417,
355418,
397096,
1260046,
1260052,
},
["Evocazione: Vittima di Roark"] = {
182790,
},
["Judgement Credit"] = {
182792,
182793,
182796,
},
["Spruzzo di Spiriti"] = {
182794,
},
["Dilaniamento Primordiale"] = {
182795,
},
["Teletrasporto: Montagna"] = {
182799,
182800,
},
["Interrupt Credit"] = {
182803,
182804,
182805,
},
["_JKL Test Item In Spell Cast"] = {
182810,
},
["Assaggio degli Spiriti"] = {
182811,
},
["Spiriti delle Ere"] = {
182812,
},
["Veleno Sangueduro"] = {
182815,
},
["RESUE_182816"] = {
182816,
},
["Oakleaf Area Trigger"] = {
182818,
},
["Oakleaf Cleansing Beam"] = {
182821,
},
["Trasmutazione Nucleo Infernale"] = {
182825,
},
["Tayla's Rescue Trigger"] = {
182827,
},
["Snap Shut"] = {
182829,
},
["Rilascio Uovo"] = {
182834,
303962,
305329,
1298273,
1298282,
1306390,
1306391,
1306392,
1312181,
1312195,
1316952,
},
["Risucchio d'Energia"] = {
182835,
},
["Avvoltoio Sangueduro"] = {
182836,
},
["Geyser Sangueduro"] = {
182844,
182847,
},
["Summon Brimbil: Maintain Summon"] = {
182850,
},
["Evocazione: Corruttore Satiro"] = {
182851,
},
["Servo Infernale Instabile"] = {
182852,
},
["Evocazione: Castoro"] = {
182858,
374884,
},
["Kill Credit: Brimbil's Journey"] = {
182859,
},
["Rabbia del Sangue"] = {
182860,
329038,
465211,
},
["Vilessenza Cristallizzata"] = {
182863,
182865,
},
["Seguace: Oronok Cuorespino"] = {
182864,
},
["Benedizione del Boschetto"] = {
182870,
},
["Carica delle Sangueduro"] = {
182871,
},
["Launch Bonus Objective"] = {
182873,
192414,
220051,
220065,
},
["Ossessione del Fuoco della Rovina"] = {
182879,
},
["Portal Kill Credit"] = {
182881,
},
["Evocazione: Vermi Infetti"] = {
182884,
182897,
183086,
183087,
},
["Colpetto"] = {
182885,
470965,
},
["Infusione Reliquia"] = {
182886,
},
["Verme Appestato"] = {
182893,
},
["Sguardo Arcano"] = {
182894,
},
["Tormento Virulento"] = {
182900,
182901,
182925,
},
["Launch Docks Bonus Objective - Alliance"] = {
182902,
},
["Sputo d'Incubo"] = {
182906,
},
["Libram della Conoscenza"] = {
182910,
},
["Esplosione Nefasta"] = {
182911,
},
["Annientatore di Vilacciaio"] = {
182912,
},
["Gran Signore della Mano d'Argento"] = {
182913,
},
["Illusory Cosmetic Effect"] = {
182919,
},
["Cavalcatura di Vethir"] = {
182921,
209076,
215846,
232855,
},
["Apparizione Imp"] = {
182922,
197246,
212787,
219258,
296558,
},
["Apparizione Illusoria"] = {
182923,
182927,
184413,
},
["Incendio Mappa dell'Alleanza"] = {
182924,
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
["Test Glowing Eye"] = {
182936,
},
["Ping Attacker"] = {
182937,
},
["7.0 Vignette PH Fake Rares"] = {
182939,
},
["Ping Attacker Bunny"] = {
182940,
},
["Evocazione: Ariok 3"] = {
182942,
},
["Bracciali Foderati di Demonacciaio"] = {
182944,
182974,
182982,
235159,
},
["Cintura Foderata di Demonacciaio"] = {
182945,
182975,
182983,
235160,
},
["Paraspalle di Demonacciaio"] = {
182946,
182976,
182984,
235161,
},
["Gambiere Rinforzate di Demonacciaio"] = {
182947,
182977,
182985,
235162,
},
["Elmo di Demonacciaio"] = {
182948,
182978,
182986,
235163,
},
["Guanti Lunghi di Demonacciaio"] = {
182949,
182979,
182987,
235164,
},
["Stivali di Demonacciaio"] = {
182950,
182980,
182988,
235165,
},
["Pettorale Corazzato di Demonacciaio"] = {
182951,
182981,
182989,
235166,
},
["Lezioni Difficili"] = {
182952,
},
["Evocazione: Illusione d'Ombra"] = {
182953,
183011,
183028,
183029,
183030,
183031,
183032,
183033,
183034,
183035,
183036,
183037,
183038,
183039,
183040,
183041,
183043,
183044,
183045,
183046,
183047,
183048,
183049,
183972,
},
["_JKL Shadowy Red"] = {
182955,
},
["_JKL Shadowy Blue"] = {
182956,
},
["Tesori di Stromheim"] = {
182957,
},
["Tesori di Azsuna"] = {
182958,
},
["Disciplina Severa"] = {
182960,
373180,
373183,
},
["Ride Dragon Precast"] = {
182961,
},
["Parazoccoli di Fagliaroccia"] = {
182993,
182999,
233044,
},
["Attacker Grapple Area Trigger"] = {
182995,
},
["Imprigionamento Vile"] = {
183020,
226382,
},
["Sferzata Lacerante"] = {
183025,
},
["Furia della Tempesta Scatenata"] = {
183042,
},
["Vilrepulsione"] = {
183050,
184241,
},
["Scene: Oronok and Allies Inside Refuge"] = {
183053,
},
["Scene: Oronok and Allies Inside Refuge - Oronok"] = {
183055,
},
["Event - Cipher Collected"] = {
183056,
},
["Macchina Volante Gnomesca"] = {
183057,
},
["Morso del Tuono"] = {
183058,
193338,
198485,
},
["Artiglio Fuso"] = {
183059,
},
["Cancel Stuff At Finale"] = {
183063,
},
["Richiamo della Tempesta"] = {
183065,
191761,
193682,
193683,
224839,
224842,
224846,
224847,
224848,
224856,
224857,
224858,
224859,
246243,
262113,
262116,
262184,
276118,
277630,
282162,
284569,
284597,
285884,
286748,
286749,
286750,
287233,
291370,
291376,
291441,
291453,
371986,
376046,
376097,
376332,
381305,
381558,
381560,
382622,
382627,
},
["James Shadowy Test"] = {
183071,
},
["Danni della Tempesta"] = {
183072,
},
["Tempest's Call Bunny Area Trigger"] = {
183073,
},
["Corrupted Priest Spawn Cosmetic"] = {
183085,
},
["Arcanum della Forza"] = {
183098,
183099,
},
["Estinzione"] = {
183104,
264334,
1238764,
1238765,
1238766,
1238773,
1238774,
1238775,
1245734,
1252455,
},
["Calcio agli Imp"] = {
183105,
183106,
},
["The Properties of Leystone: Play Scene - Explosion"] = {
183107,
},
["Tamburi di Guerra"] = {
183113,
183114,
183115,
183138,
183139,
183144,
183159,
183163,
183526,
183527,
183528,
258156,
258159,
263593,
263594,
267023,
267031,
1306022,
1306048,
1306064,
},
["Alatorva Corrotto"] = {
183117,
},
["Ping Vehicle"] = {
183118,
267295,
339176,
},
["Corruzione dell'Incubo"] = {
183119,
208931,
212886,
217427,
224942,
226451,
},
["Vigore di Augur"] = {
183120,
},
["Launch Docks Bonus Objective - Horde"] = {
183121,
},
["Richiamo Demoniaco"] = {
183122,
205145,
205146,
1276947,
},
["Iscrizione Nome"] = {
183124,
183125,
183133,
183134,
191440,
191539,
191544,
},
["Rovesciamento"] = {
183136,
183137,
1296195,
},
["Requie dei Titani"] = {
183143,
},
["Sputo Appestato"] = {
183145,
183146,
183151,
183155,
184842,
},
["Utilizzo Forgia"] = {
183149,
},
["Chiamata dell'Arpia"] = {
183150,
},
["Kill Credit and Cleanup - Horde"] = {
183152,
},
["Evocazione: Resti di Cindral"] = {
183154,
},
["Apparizione Vilguardia"] = {
183157,
},
["Dardo Sangueduro"] = {
183160,
188660,
},
["Consumo di Bevande"] = {
183167,
210004,
246578,
247703,
268466,
271709,
277715,
},
["Risucchio di Lamafatua"] = {
183168,
183169,
},
["Olio di Lamafatua"] = {
183170,
},
["_JKL Test Possess"] = {
183171,
},
["Apertura Bottiglia"] = {
183172,
},
["Bevanda di Sangue di Drago"] = {
183180,
},
["Drinking Precast"] = {
183181,
210005,
215285,
},
["JKL - ABA - Swift Dodge <Passive>"] = {
183182,
},
["JKL - ABA - Swift Dodge <Effect>"] = {
183183,
},
["Barile a Sinistra"] = {
183187,
},
["Barile in Mezzo"] = {
183188,
},
["Barile a Destra"] = {
183189,
},
["Incendio Mappa dell'Orda"] = {
183190,
},
["Teleport - Quest - Titan Vehicle - Teleport to Start"] = {
183193,
},
["Vincolamento Oscuro"] = {
183194,
289165,
289168,
1223253,
},
["Tracking Quest - Throne of Kil'jaeden"] = {
183200,
183203,
},
["Affondo Superiore"] = {
183202,
},
["Patto dell'Agonia"] = {
183205,
},
["Corsa nel Barile"] = {
183213,
},
["Urto di Vilfuoco"] = {
183214,
},
["Set Invasion Type World State"] = {
183215,
},
["Evocazione: Portale della Legione"] = {
183217,
183340,
},
["Imposizione dell'Impedimento"] = {
183218,
},
["Apparizione Legione"] = {
183219,
230280,
},
["Esplosione Vrykul"] = {
183228,
},
["Distruzione Condotto Vile"] = {
183229,
183230,
183231,
},
["Spazzata d'ombra"] = {
183233,
239558,
330437,
},
["Sputo di Ambra"] = {
183234,
183235,
183238,
},
["Tutorial Camera"] = {
183236,
183237,
183450,
183451,
},
["Grapple Impact"] = {
183240,
},
["Luce d'Ispirazione"] = {
183242,
183244,
183338,
184769,
},
["Cuccioli Rilasciati"] = {
183245,
},
["Scarica di Piaga"] = {
183246,
183252,
236150,
327439,
},
["Whitewater Typhoon Cosmetic"] = {
183247,
},
["Tormento Furente"] = {
183249,
},
["Festa Selvaggia"] = {
183250,
183253,
},
["Fascino delle Fiamme"] = {
183254,
183591,
190048,
190119,
},
["Effetto Consacrazione Prototipo"] = {
183255,
},
["Scene: Aerial Diagnostic System"] = {
183258,
183259,
},
["Lap Sits"] = {
183260,
183261,
183310,
183311,
183312,
183313,
},
["Ispirazione Divina"] = {
183262,
432964,
},
["Arma Vigorosa"] = {
183264,
},
["Scorie di Fagliaroccia"] = {
183278,
184181,
184308,
},
["Lingotto di Fagliaroccia"] = {
183279,
},
["Lingotto di Fagliaroccia Riscaldato"] = {
183280,
},
["Parapolsi di Fagliaroccia"] = {
183281,
},
["Ululato Feroce"] = {
183282,
286810,
290605,
471287,
473533,
},
["Paradita di Fagliaroccia"] = {
183283,
},
["Sferzata d'Ombra"] = {
183288,
238044,
243509,
312908,
430717,
},
["Speciale di Micciacorta"] = {
183289,
183293,
183299,
282359,
282360,
},
["Evocazione: Tiza Battiforgia"] = {
183294,
183295,
},
["Scena del Dio-Sovrano"] = {
183296,
183300,
183301,
},
["Evocazione: Fratello Sammuel"] = {
183297,
183298,
},
["Esplosione di Micciacorta"] = {
183302,
252166,
282684,
},
["Calzolaio"] = {
183315,
},
["Piazzamento Sensore"] = {
183320,
190825,
},
["Lancio Supervile"] = {
183322,
},
["Imposizione del Dominio"] = {
183331,
},
["Aura Fuoco dell'Anima"] = {
183334,
},
["Cannonballs Scene"] = {
183341,
225502,
},
["Nature Cosmetic Channel"] = {
183343,
},
["Pugnalata all'Anima"] = {
183347,
},
["Visuale Artiglionero"] = {
183351,
},
["Salto Rapido"] = {
183355,
1281788,
},
["Trasformazione Dinamica Corpo"] = {
183358,
183360,
},
["Set d'Armatura di Fagliaroccia"] = {
183359,
},
["Vilofferta"] = {
183361,
183362,
183371,
183372,
},
["Reverse Cast Ride Dreadwing Dropoff"] = {
183364,
},
["Impatto Frantumante"] = {
183379,
383070,
383073,
406431,
406806,
},
["Viaggio dei Titani"] = {
183381,
},
["Quest Cleared - Titan Vehicle Bonus Objective"] = {
183384,
},
["Lame Squarcianti"] = {
183390,
},
["Tribal Knowledge: Conversation"] = {
183392,
},
["Forza Forgiatura"] = {
183400,
},
["Teletrasporto: Cappella della Luce"] = {
183405,
},
["Evocazione: Magus del Kirin Tor"] = {
183406,
},
["Protezione Arcana"] = {
183409,
197868,
204868,
204870,
204887,
216836,
240706,
383092,
1234367,
1234368,
1234369,
1234370,
1234371,
1242202,
1242204,
1242205,
1242207,
1242209,
1296546,
1296948,
},
["Viltremori"] = {
183410,
183412,
183413,
183414,
183419,
},
["Aure Clementi"] = {
183415,
210291,
},
["Benedizione dell'Alba"] = {
183416,
210372,
210380,
210383,
333122,
337747,
385127,
462807,
463422,
1241948,
1266116,
},
["Hey Muirn!"] = {
183421,
},
["Relocatore Personale B-2"] = {
183422,
},
["Maelstrom Statico"] = {
183423,
183424,
183427,
183434,
183453,
183469,
183478,
259997,
260006,
260007,
260013,
260014,
260020,
},
["Incubo Scatenato"] = {
183428,
211433,
211437,
306654,
312909,
313114,
},
["Big Boss Land"] = {
183429,
200460,
},
["Bile Viscida"] = {
183430,
183443,
183465,
},
["Cavalca Razzo"] = {
183431,
},
["Aura del Castigo"] = {
183435,
284468,
317906,
342227,
342228,
342229,
344217,
392503,
404996,
1246172,
1246173,
1246174,
1264582,
1264765,
},
["Emerge Test"] = {
183437,
},
["Obliterum"] = {
183440,
183441,
183442,
183484,
193027,
193028,
193029,
193030,
193031,
193032,
193033,
193034,
193035,
193036,
193037,
193038,
193039,
193040,
193041,
193042,
193043,
207520,
},
["Evocazione: Vilpredatore"] = {
183444,
202869,
202870,
202871,
202963,
202964,
202966,
205820,
205821,
205822,
223648,
224499,
224500,
224501,
233317,
233318,
233319,
234247,
309469,
},
["Esaurimento"] = {
183445,
183446,
473756,
473757,
},
["Velo dell'Illusione"] = {
183447,
},
["Gambe Molli"] = {
183456,
},
["Frantumazione Vigorosa"] = {
183457,
184424,
188147,
202328,
202339,
202340,
202343,
452545,
1215741,
},
["Mod Damage Done -25%"] = {
183467,
},
["Termina Volo"] = {
183471,
191803,
191804,
},
["Spada"] = {
183472,
246038,
},
["Preghiera Divina"] = {
183474,
},
["Elmetto del Controllo Mentale"] = {
183481,
},
["In Ritardo"] = {
183485,
},
["Ciglio della Morte"] = {
183486,
191056,
},
["Momento Critico"] = {
183494,
},
["Potere Vessatorio"] = {
183497,
},
["Globo della Distruzione"] = {
183498,
183499,
188057,
188061,
188069,
205343,
205344,
205347,
205348,
205361,
221107,
225133,
229700,
},
["Incoraggiamento Abitanti"] = {
183500,
},
["Tonico Frizzante del Mistero"] = {
183501,
183503,
183505,
},
["Clear Hate Attack Closest"] = {
183504,
},
["Infusione Elementale"] = {
183508,
218295,
288315,
304727,
},
["Vilinfusione: Separazione"] = {
183509,
},
["Prosciugamento Essenza"] = {
183510,
186048,
199837,
205111,
205112,
255289,
256878,
266036,
288411,
310206,
314992,
314993,
314994,
314995,
320861,
325815,
325821,
325823,
325835,
327052,
327771,
327773,
339782,
339788,
339888,
346651,
346653,
346654,
351675,
351676,
382087,
444401,
444461,
448096,
448097,
448098,
1224458,
1228085,
1229485,
1229488,
1294356,
1294357,
1294358,
},
["Evocazione: Comandante della Vilguardia"] = {
183511,
},
["Dissolvimento"] = {
183513,
239806,
256361,
265007,
372187,
398121,
417524,
429890,
439848,
462808,
1245869,
1292531,
1297637,
},
["Vilmanipolazione"] = {
183515,
},
["Vilinfusione: Nova"] = {
183516,
},
["Scudo della Morte di Cristallo"] = {
183518,
},
["Colpo del Fuoco della Rovina"] = {
183529,
},
["Larry Test Polymorph Fel Siege Cannon"] = {
183530,
},
["Mazza"] = {
183534,
},
["Lingua Uncinata"] = {
183538,
183539,
183540,
194846,
194851,
194852,
204136,
},
["Teletrasporto: Destinazione"] = {
183544,
},
["Adescamento Alfa degli Alafuriosa"] = {
183546,
},
["Richiamo del Verme"] = {
183548,
183554,
183573,
},
["Drain Removed Test"] = {
183552,
},
["Overspark's Controller"] = {
183557,
},
["Pozza Rancida"] = {
183560,
183566,
193605,
320335,
},
["Guanti Lunghi di Fagliaroccia Artigianali"] = {
183562,
},
["Tanaan 6.2 - Fel Forge - Engineer Carrying Crate"] = {
183563,
},
["Tanaan 6.2 - Fel Forge - Engineer Drop Crate"] = {
183564,
},
["Tormento Devastante"] = {
183568,
335685,
338665,
},
["Summon Storm Dragon - Taxi to Gatekeeper"] = {
183570,
},
["Fuoco del Terrore"] = {
183571,
},
["Distruzione Cassa Rinforzata"] = {
183572,
184470,
},
["Rivestimento Infernale"] = {
183574,
184322,
},
["Offerta d'Ombra"] = {
183575,
183577,
},
["Intento Oscuro"] = {
183582,
},
["Raggio del Viticcio"] = {
183587,
183588,
317760,
},
["Schianto Frantumante"] = {
183605,
183606,
183618,
183619,
183620,
183628,
186369,
203777,
203778,
203780,
},
["Condannato alla Rovina"] = {
183610,
259793,
357543,
},
["Marchiato dall'Infestatore della Notte"] = {
183612,
192618,
},
["Visione Infestatore della Notte"] = {
183613,
},
["Pergamena Runica"] = {
183614,
},
["Rabbia degli Eredar"] = {
183617,
183636,
},
["Folgoratic 9000"] = {
183621,
},
["Inferno di Vilanima"] = {
183623,
183673,
},
["Fiamme Corrompenti"] = {
183625,
419903,
},
["Summon Storm Dragon - Taxi to Portal"] = {
183627,
},
["Disco Scheggiato"] = {
183633,
},
["Trasporto Pila"] = {
183635,
},
["Riarmo"] = {
183639,
184058,
184074,
256489,
256490,
256494,
256588,
256706,
348124,
348372,
1243129,
},
["Haunting Soul Notification"] = {
183644,
},
["Guardia di Sargeras"] = {
183650,
},
["Infusione di Vileffetti"] = {
183659,
},
["Evocazione: Infestatore della Notte"] = {
183664,
},
["Martello di Vilfiamma"] = {
183665,
183671,
},
["Nell'Ombra"] = {
183666,
183789,
197414,
245856,
245864,
245871,
422965,
1267009,
1267012,
1267021,
},
["Hellfire Cannons Periodic 1"] = {
183675,
224956,
},
["Volo: Riva Dispersa"] = {
183677,
183681,
184177,
193478,
195236,
195237,
197554,
197879,
197883,
199021,
201568,
202229,
202261,
209441,
209758,
216520,
227213,
227226,
227230,
231695,
232728,
233134,
233518,
233953,
},
["Kill Credit - Quest:Knocking on Valhalla's Door"] = {
183687,
},
["Summon Dragon 001 - Quest Defeat the GateKeeper"] = {
183688,
},
["Summon -  Ashildir - Quest Defeat Bloodbeard"] = {
183689,
},
["Summon Dragon 002 - Quest Defeat the GateKeeper"] = {
183690,
},
["Forza della Palude"] = {
183693,
},
["Frutto Misterioso di Palude"] = {
183694,
},
["Demon Threat Ping"] = {
183696,
184649,
185446,
187816,
196225,
},
["1000 Threat to Current Target"] = {
183697,
},
["Ruggito Motivante"] = {
183698,
217470,
},
["Contusione Esplosiva"] = {
183707,
218684,
218686,
218687,
316517,
316518,
316520,
1306017,
1306049,
1306056,
},
["Evocazione: Tirion"] = {
183717,
183738,
},
["Wyrmtongue Bone Kit - Tier 1"] = {
183718,
},
["Mossa Definitiva 1"] = {
183724,
},
["Mossa Definitiva 2"] = {
183725,
},
["Mossa Definitiva 3"] = {
183726,
},
["Evocazione: Cavaliere di Grifoni"] = {
183727,
},
["Contaminazione Demoniaca"] = {
183728,
183729,
184431,
189235,
189986,
},
["Luce del Prescelto"] = {
183730,
250384,
},
["Portale del Cacciatore del Branco"] = {
183733,
183735,
183739,
},
["Tiro allo Scheletro"] = {
183736,
},
["The Lost Legion: Complete"] = {
183741,
},
["Nube di Polline"] = {
183744,
183747,
326703,
367180,
},
["Stelle Cadenti"] = {
183745,
202342,
202497,
211285,
211286,
1272339,
1282909,
1283436,
},
["Laser Spaziale"] = {
183746,
},
["See Rhodes Trapped"] = {
183750,
},
["Distruzione Vilscheggia"] = {
183753,
},
["_JKL No Items Test"] = {
183754,
},
["Summon Cosmetic Ysera at Nightmare"] = {
183755,
},
["Protezione dal Polline"] = {
183756,
},
["Vilbocciolo"] = {
183759,
},
["Buff Cover A"] = {
183761,
},
["Spinatetra"] = {
183764,
},
["Erbaluna"] = {
183765,
},
["Trifoglio del Caos"] = {
183766,
},
["Fungo della Rovina"] = {
183767,
270152,
270153,
270156,
327552,
327995,
328000,
330513,
415560,
415561,
1221975,
1221980,
},
["Evocazione: Demone Casuale dell'Invasione"] = {
183770,
},
["Evocazione: Imp della Vilscintilla"] = {
183771,
},
["Summon Family 1 - Master"] = {
183772,
},
["Summon Family 1 - Kid"] = {
183773,
},
["Fregio di Torvaluna Dissacrato"] = {
183775,
},
["Family 1: Force Credit"] = {
183777,
},
["Furia Perturbante"] = {
183782,
},
["Antimateria"] = {
183786,
183799,
364885,
364904,
1243700,
1243701,
1243702,
1243703,
1243704,
1250051,
},
["Rilascio Proiettili del Fuoco Infernale"] = {
183792,
},
["Trasporto Proiettili del Fuoco Infernale"] = {
183793,
},
["Evocazione: Capitano della Vilguardia"] = {
183796,
},
["Patto d'Ombra"] = {
183797,
202623,
207421,
249700,
314867,
322105,
},
["Evocazione: Eredar"] = {
183798,
184418,
210085,
},
["Summon Family 2 - Wife"] = {
183807,
},
["Spirito del Castigo"] = {
183809,
},
["Ruggito Accelerante"] = {
183814,
185221,
},
["Vilformazione"] = {
183815,
},
["Distruzione Portale Demoniaco"] = {
183816,
226984,
},
["Evocazione: Penelope"] = {
183818,
186926,
},
["Family 3: Force Credit"] = {
183819,
},
["Fauci Ardenti"] = {
183820,
210173,
251448,
254747,
1217817,
1217819,
1217821,
},
["Vortice Sacro"] = {
183823,
183824,
183825,
184959,
184960,
185016,
},
["1 Damage"] = {
183826,
},
["Mano del Gran Signore"] = {
183827,
185269,
},
["Hellfire Siege Tank Death"] = {
183829,
},
["Teletrasporto: Inseguitore Maligno"] = {
183830,
186661,
},
["Colpi Santificati"] = {
183831,
183832,
183833,
},
["Fiamme della Legione"] = {
183834,
213382,
225268,
225269,
225270,
},
["Sentiero dei Templari"] = {
183835,
},
["Rovistare"] = {
183838,
},
["Sparizione Portale"] = {
183842,
},
["Voce del Naaru"] = {
183844,
184756,
184757,
},
["Vendetta di Alexandros"] = {
183845,
},
["Scudo di Vilfiamma"] = {
183847,
183849,
205826,
205827,
214716,
214717,
217805,
217806,
240376,
240377,
1270411,
1270412,
},
["Transizione Lama Assetata di Sangue"] = {
183850,
},
["Evocazione: da Ysera all'Incubo"] = {
183851,
},
["Tossina Instabile"] = {
183852,
1298812,
},
["Cambio Nome"] = {
183855,
466245,
466247,
466249,
},
["Fiala del Sangue Demoniaco"] = {
183863,
},
["Scempio Demoniaco"] = {
183865,
183908,
},
["Laughing Skull Mask On Top of Head"] = {
183867,
},
["Bersaglio di Jubei"] = {
183869,
183877,
},
["Poison Debuff Spam Test"] = {
183871,
},
["Curse  Debuff Spam Test"] = {
183873,
},
["Disease Debuff Spam Test"] = {
183874,
},
["Nightmare 01 Kill Credit"] = {
183875,
},
["Cosmetic - Big Fire Explosion and Nova"] = {
183880,
},
["Taglio Bruciante"] = {
183881,
},
["Cosmetic - Blacksmith Water Steam Impact - In Front of You"] = {
183882,
},
["Ululato di Rabbia"] = {
183883,
},
["Corruzione Vitalità"] = {
183886,
},
["Tecnostruzzo da Guerra Malvagio"] = {
183889,
},
["Affare Insanguinato"] = {
183893,
},
["Forza Rubata"] = {
183901,
},
["Maledizione della Letargia"] = {
183902,
351451,
351939,
351941,
420486,
},
["Velocità Rubata"] = {
183904,
},
["Maledizione dell'Apatia"] = {
183905,
},
["Zelo Rubato"] = {
183907,
},
["Catene del Tormento"] = {
183909,
352658,
465724,
},
["Evocazione: Re Senza Nome"] = {
183911,
},
["Grido Squarciante"] = {
183917,
186919,
189612,
216843,
},
["Sfida agli Artiglionero!"] = {
183918,
183973,
183975,
},
["Simbolo della Stella Oscura"] = {
183924,
},
["Crevice Advance"] = {
183925,
},
["Impassibilità della Tirannia"] = {
183926,
},
["Incensiere Maligno"] = {
183927,
},
["Intuizione Improvvisa"] = {
183929,
},
["Volo di Anzu"] = {
183931,
},
["Piuma Maledetta di Anzu"] = {
183932,
},
["Loro sono Legione: Re Voras Muore 02 - Conversazione"] = {
183937,
},
["Frantumazione Infernale"] = {
183938,
192142,
192709,
245866,
251470,
419356,
419509,
},
["Backpack Cosmetic"] = {
183939,
},
["Colpi Famelici"] = {
183941,
},
["Fame Interminabile"] = {
183942,
242536,
1222310,
},
["Carburante Limitato"] = {
183945,
250001,
},
["Raggio della Luce Oscura"] = {
183950,
},
["Sguardo Aspro di Sethe"] = {
183951,
},
["Mod Scale -17 to -23%"] = {
183953,
},
["7.0 Artifact Treasure - Interact Effect - Good - Beam"] = {
183954,
},
["Evocazione: Infernale di Vilfiamma"] = {
183956,
184044,
},
["Injured Druid - Credit Aura"] = {
183958,
},
["Fiala di Acqualuna"] = {
183959,
},
["Frantumazione Borbottante"] = {
183960,
},
["7.0 Artifact Treasure - Summon Stalker - Good"] = {
183966,
184026,
},
["Notifica Salmodiante dell'Ombra"] = {
183971,
},
["Vilimmunità"] = {
183974,
},
["TEMP - DEBUG - Creature Area Trigger Test"] = {
183976,
},
["Demon Invasion Vignette Marker Test"] = {
183980,
},
["Demon Invasion Vignette Marker Test (100 Yds)"] = {
183981,
},
["Spawn Whelpling"] = {
183986,
},
["Rabbia Cieca della Matriarca"] = {
183987,
},
["Stage 1 Crystal Hint"] = {
183988,
224822,
},
["Maestria: Araldo della Luce"] = {
183997,
},
["Luce del Martire"] = {
183998,
196917,
219562,
447985,
447988,
447998,
448005,
},
["Portare Rispetto"] = {
183999,
184000,
223415,
223475,
251372,
251373,
285525,
305185,
472782,
},
["Place Flowers: AI Cast"] = {
184002,
},
["Summon Skeleton: AI Cast"] = {
184004,
},
["Sparizione Immagini"] = {
184008,
420053,
},
["Enter Nightmare Combat Phase"] = {
184011,
},
["Vilpatto"] = {
184017,
387432,
387437,
},
["Leave Combat Check"] = {
184019,
184020,
},
["Perforazione dell'Anima"] = {
184021,
338609,
344849,
348024,
350475,
437161,
439143,
440772,
},
["Detonazione a Tempo"] = {
184022,
256137,
},
["Stomach Spirit Cosmetics"] = {
184024,
},
["Esplosione dell'Incubo"] = {
184029,
187565,
194080,
203147,
203151,
203153,
209471,
210048,
213162,
214706,
214711,
277588,
},
["Disarmo Bomba"] = {
184033,
},
["Furia Protettiva"] = {
184039,
},
["Attivazione Stomaco"] = {
184040,
184041,
184042,
},
["Rigurgito della Corruzione"] = {
184049,
184928,
208928,
208929,
212850,
218755,
218756,
218757,
218758,
},
["_JKL GetVehiclePassengersTargetingTest"] = {
184051,
},
["Evocazione: Maxwell Tyrosus"] = {
184052,
204822,
},
["Ascia"] = {
184055,
281075,
351314,
356904,
410526,
},
["Terra Roboante"] = {
184064,
270494,
270498,
275339,
308971,
309031,
309318,
318122,
375384,
408388,
411593,
412644,
448948,
448953,
459120,
459152,
},
["Dardo della Corruzione"] = {
184065,
184072,
189598,
189599,
219807,
},
["Profezia della Paura"] = {
184066,
},
["Limitazione Bersaglio"] = {
184068,
271242,
313020,
},
["Nova della Rovina"] = {
184075,
},
["Frantumazione Ardente"] = {
184077,
198597,
204982,
},
["Lancio Tentacolo"] = {
184078,
184079,
356439,
},
["Interactive Object Callout"] = {
184080,
},
["Volo: Dalaran"] = {
184082,
184083,
184084,
184213,
191715,
191718,
191720,
191723,
195171,
195270,
197572,
199693,
201016,
202105,
208341,
212060,
212065,
212073,
212077,
217082,
217083,
217088,
217089,
224109,
},
["Evocazione: Tirion e Tyrosus"] = {
184085,
184086,
184087,
},
["Raccolta di Anime"] = {
184088,
},
["Arco Insanguinato"] = {
184090,
},
["Recupero Talismano"] = {
184093,
189904,
199813,
199815,
204414,
204421,
206639,
233128,
245475,
245478,
},
["Crescita Libera"] = {
184095,
184372,
184373,
},
["Energia Residua"] = {
184096,
184101,
186534,
298220,
393605,
393606,
},
["Movimento Furtivo Primordiale"] = {
184097,
},
["Tracking Quest - The Iron Front"] = {
184099,
184106,
},
["Rescue Ally Area Trigger"] = {
184104,
},
["Pugno Primordiale"] = {
184105,
184109,
},
["Elettrorete"] = {
184110,
184111,
},
["Razioni da Campo"] = {
184112,
184115,
},
["Nitroiniettori"] = {
184114,
},
["Dono dei Man'ari"] = {
184124,
184125,
},
["Teletrasporto: Boschetto of Cenarius"] = {
184131,
},
["Seguace: Ariok"] = {
184133,
},
["Legion Forces Kill Credit via Player"] = {
184151,
},
["Vilcorrente"] = {
184162,
184165,
},
["Detonazione del Gronn da Guerra"] = {
184163,
184192,
},
["Evocazione: Glaciela"] = {
184169,
},
["Anima Frammentata"] = {
184170,
184186,
325661,
1266330,
},
["Immagine dell'Anima"] = {
184173,
303616,
303786,
307373,
307390,
313240,
329309,
},
["Squarciatura Anima"] = {
184174,
189547,
334797,
},
["Graffio Primordiale"] = {
184175,
},
["Morso Primordiale"] = {
184180,
},
["Lingotto di Fagliaroccia Dura"] = {
184182,
184309,
},
["Lingotto di Fagliaroccia Dura Riscaldato"] = {
184183,
},
["Parabraccia di Fagliaroccia Dura Leggeri"] = {
184184,
},
["Antibracci di Fagliaroccia Dura"] = {
184185,
},
["Rinfresco Appiccicoso"] = {
184187,
},
["THE IRON FRONT TEST"] = {
184191,
},
["Fuoco Lunare Primordiale"] = {
184196,
},
["Barriera Tormentata"] = {
184198,
186786,
189683,
},
["Missili a Corto Raggio"] = {
184202,
},
["Summon Cosmetic Spirit"] = {
184203,
184685,
},
["Fuoco Stellare Primordiale"] = {
184204,
},
["Sferzata di Vilfiamma"] = {
184206,
184209,
},
["Pioggia di Stelle Primordiale"] = {
184207,
},
["Shadow Hand Cosmetic"] = {
184210,
},
["Pezzi Piccoli di Metallo Riscaldati"] = {
184214,
},
["Pezzi Medi di Metallo Riscaldati"] = {
184215,
},
["Pezzi Grossi di Metallo Riscaldati"] = {
184216,
},
["Paradita di Scarti di Metallo"] = {
184217,
},
["Parapalmo di Scarti di Metallo"] = {
184218,
},
["Paradorso di Scarti di Metallo"] = {
184219,
},
["Parapolsi di Scarti di Metallo"] = {
184220,
},
["Bandiera Neutrale"] = {
184221,
},
["Frammento di Spirito"] = {
184222,
221873,
221878,
},
["Liberazione Prigionieri del Tormentatore"] = {
184224,
},
["Notifica Dominatore Sargerei"] = {
184230,
},
["Fiala Fradicia di Sangue"] = {
184231,
},
["Lama del Caos"] = {
184236,
},
["Parola d'Ombra: Agonia"] = {
184239,
},
["Paletta Semplice da Erbalista"] = {
184240,
},
["Queue for Maw of Nashal"] = {
184245,
228712,
},
["Follia Ululante"] = {
184249,
},
["Ira di Ysera"] = {
184253,
184254,
184255,
185887,
185893,
187586,
187587,
187588,
187589,
187599,
187600,
187601,
187602,
193185,
193186,
193189,
193205,
193206,
193207,
193208,
193487,
193488,
},
["Spruzzo di Sangue del Signore delle Fosse"] = {
184257,
},
["Spremuto"] = {
184258,
294949,
428656,
},
["Runa della Protezione"] = {
184260,
},
["Evocazione: Ser Cavaliere Sangueprode"] = {
184261,
},
["Evocazione: Mehlar Lamalborea"] = {
184262,
},
["Caos Compiuto"] = {
184265,
186123,
186124,
},
["Furia Vittoriosa"] = {
184267,
},
["Toggle Finale"] = {
184269,
},
["Specchio Ardente"] = {
184270,
184271,
184272,
184273,
184274,
},
["Scatto di Vilfiamma"] = {
184277,
184283,
184295,
185049,
193658,
193659,
193660,
222035,
222036,
},
["Rottura Vincolo"] = {
184285,
},
["Condensatore d'Anima"] = {
184291,
},
["Distruzione Progetti"] = {
184296,
},
["I am a Goblin Map"] = {
184299,
},
["Respiro Torturato"] = {
184302,
},
["Implosione del Caos"] = {
184303,
184305,
184318,
184321,
},
["Aiuto di Ysera"] = {
184304,
},
["Schegge di Fagliaroccia"] = {
184310,
},
["Liberazione Maiev"] = {
184311,
},
["Grumi di Scorie di Fagliaroccia"] = {
184312,
},
["Barre di Fagliaroccia Dura"] = {
184313,
},
["Barra di Fagliaroccia Dura Riscaldata"] = {
184314,
},
["Ago di Fagliaroccia Dura"] = {
184315,
},
["Occhio Morto"] = {
184324,
},
["Evocazione: Visione di Morte"] = {
184326,
184594,
},
["Discesa nel Delirio"] = {
184327,
296262,
302468,
304726,
304728,
304731,
304733,
304735,
304792,
304794,
304797,
304812,
304814,
},
["Semina del Seme del Mondo"] = {
184332,
},
["Capture Point Kill Credit"] = {
184333,
},
["Lingotto di Fagliaroccia Incandescente"] = {
184336,
},
["Parastinchi di Fagliaroccia"] = {
184337,
},
["Paratalloni di Fagliaroccia"] = {
184338,
},
["Parapiedi di Fagliaroccia"] = {
184339,
},
["Parapiante di Fagliaroccia"] = {
184340,
},
["Paraviso di Fagliaroccia"] = {
184341,
},
["Paratesta di Fagliaroccia"] = {
184342,
},
["Paracollo di Fagliaroccia"] = {
184343,
},
["Stivali di Fagliaroccia Artigianali"] = {
184344,
},
["Elmo di Fagliaroccia Artigianale"] = {
184345,
},
["Nightmare 02 Tracking Flag Complete"] = {
184349,
},
["Ascia Ululante"] = {
184350,
184369,
184370,
184379,
184392,
},
["Rigenerazione Furente"] = {
184364,
316474,
397410,
397411,
397412,
},
["Balzo Demolitore"] = {
184365,
184366,
185379,
185384,
185584,
188562,
},
["Risucchio Sangue"] = {
184371,
},
["Spirit Cosmetics"] = {
184375,
184451,
},
["Piccone Semplice"] = {
184376,
},
["Consumo Spirito"] = {
184378,
422527,
1226303,
1226306,
1226355,
1226436,
1248698,
1248699,
1248701,
},
["Contusione Interrompente"] = {
184381,
},
["Black Rook Hold Ghost Visual"] = {
184387,
},
["Permanent Feign Death (25 yds AoE, Stun, Untrackable, ImmunePC, ImmuneNPC)"] = {
184390,
},
["Pugnalata Sanguinaria"] = {
184399,
184411,
184415,
},
["Bonus Objective:Bone"] = {
184400,
},
["Antibracci di Fagliaroccia Incisi"] = {
184403,
},
["Scorie di Zolfo"] = {
184404,
},
["Antibracci di Fagliaroccia Coperti di Scorie"] = {
184405,
},
["Antibracci di Fagliaroccia Incrostati di Zolfo"] = {
184407,
},
["Antibracci di Fagliaroccia Impeccabili"] = {
184408,
},
["Coercizione"] = {
184409,
348095,
348096,
},
["Seme della Piaga"] = {
184416,
1233900,
},
["Esplosione Contraerea"] = {
184420,
184427,
186304,
},
["Brittle Warrior:Ribcage"] = {
184423,
},
["Trasporto Lance"] = {
184426,
1303818,
},
["Makrura Water Cosmetic Channel"] = {
184432,
},
["Clean Up Cover"] = {
184434,
},
["Evocazione: Missile"] = {
184435,
},
["Lingotto di Demonacciaio"] = {
184442,
},
["Titano di Pietra"] = {
184443,
},
["Demon Hunter: Learn New Ability Spell Visual Test"] = {
184444,
},
["Shadow Beam Cosmetic"] = {
184445,
},
["Calcio alla Carta"] = {
184446,
},
["Marchio della Negromante"] = {
184449,
184450,
184676,
185065,
185066,
185074,
187183,
},
["Deposito di Fagliaroccia"] = {
184454,
184456,
184457,
},
["Esplosione Trappola del Tesoro"] = {
184462,
},
["Summon - Soul Orb"] = {
184466,
},
["Trappola per Elementali dell'Acqua"] = {
184467,
},
["Raggio dei Titani"] = {
184468,
184523,
},
["Spirito Incoraggiato"] = {
184469,
210544,
210549,
},
["Annebbiamento del Vuoto"] = {
184471,
184472,
184473,
184475,
},
["Teletrasporto: Eredar"] = {
184474,
},
["Prototipo Danni Retribuzione Divina"] = {
184477,
},
["Cucciolo Fatuo Perduto"] = {
184481,
},
["Cucciolo delle Ceneri"] = {
184482,
},
["Jump to Ground Cosmetic"] = {
184483,
184768,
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
191970,
},
["Pet Sit/Sleep/Dance/Use/Special"] = {
184506,
},
["Globo dell'Anima"] = {
184509,
244977,
1291520,
},
["I am an Iron Horde Transport"] = {
184512,
},
["Pet Dance"] = {
184513,
},
["Pet Use"] = {
184514,
},
["Pet Special"] = {
184515,
},
["Create - Area Trigger (Soul Orb)"] = {
184516,
},
["Cooldown: Creature Special 1 (3s)"] = {
184517,
},
["Esplosione Trasporto"] = {
184522,
},
["Magic Burst Impact (Base / Offset up)"] = {
184536,
},
["Vilscudo"] = {
184538,
184949,
191170,
199103,
202311,
206638,
231831,
244909,
244910,
245218,
248623,
249131,
253277,
253278,
254364,
256055,
1217415,
1217989,
},
["Evocazione: Spirito della Megera"] = {
184539,
184541,
},
["Affondamento"] = {
184544,
234214,
306149,
},
["The Veil"] = {
184546,
},
["The Veil cleanup"] = {
184547,
},
["Canalizzazione Driade Acquascura"] = {
184548,
},
["Panico!"] = {
184549,
243881,
247279,
269278,
411635,
442436,
},
["Resti Dissacrati"] = {
184550,
},
["Difesa Empia"] = {
184552,
184554,
},
["Portale dell'Incubo"] = {
184555,
204617,
208738,
312722,
},
["Eruzione Spirituale"] = {
184559,
},
["Reverse Cast Ride Skeletal Gryphon Dropoff"] = {
184569,
},
["Launch Docks Intro Quest"] = {
184570,
184577,
197203,
197204,
},
["Nova d'Assedio Massiccia"] = {
184571,
},
["Illusione di Aktar"] = {
184572,
184581,
},
["Ombre Infuse"] = {
184573,
},
["Mantello della Luce Curva"] = {
184574,
},
["Lama della Giustizia"] = {
184575,
283580,
294072,
327981,
357784,
357786,
363971,
404358,
},
["Consegna Pietra Runica"] = {
184579,
1255859,
1303821,
},
["Cancel Cosmetic Aura"] = {
184580,
},
["Evocazione: Pietra Runica"] = {
184582,
184792,
184794,
192155,
192156,
192157,
},
["Eye On the Prize: Summon Infernal Ball Bunny"] = {
184583,
},
["Pietra Runica Attivata"] = {
184585,
},
["Tocco della Mortalità"] = {
184586,
184587,
},
["Inizio Attivazione Pilastri"] = {
184588,
},
["Sparizione Pietra Runica"] = {
184589,
184796,
184797,
},
["Light Bomb Placement Hints"] = {
184598,
},
["Esplosione del Fuoco Infernale"] = {
184607,
184608,
184621,
},
["Clear All Auras"] = {
184609,
189878,
},
["Asservimento Mentale"] = {
184614,
184615,
},
["Darkmoon Gnoll Achievement Spell"] = {
184616,
},
["Fusione degli Spiriti"] = {
184618,
},
["Detonazione del Fuoco Infernale"] = {
184623,
},
["Benedizione dei Re caduti"] = {
184624,
},
["Evocazione: Mano di Argus"] = {
184625,
184661,
184663,
184664,
184667,
184668,
184706,
184708,
184711,
184712,
184713,
184715,
186153,
186154,
186156,
186157,
186173,
186174,
186175,
186176,
},
["Pacificazione Famiglio"] = {
184634,
},
["Morte di Ariok"] = {
184642,
},
["Val'sharah - Fall of the Awakened Scene - JSB"] = {
184643,
},
["Artefice Demoniaco"] = {
184648,
},
["Ysera (Circling) - OnSpellHit Ping - twh"] = {
184650,
},
["Vilfioritura"] = {
184653,
184654,
184655,
},
["Visione d'Incubo"] = {
184657,
184673,
184677,
184678,
203025,
203909,
204084,
},
["Barriera Demoniaca"] = {
184658,
184660,
229900,
235139,
},
["Cosmetic Water Explosion Toss (Large)"] = {
184659,
},
["Despawn Area Trigger"] = {
184666,
},
["Forma Illusoria"] = {
184669,
},
["Emissione di Vilombra"] = {
184670,
},
["Infusione di Vilombra"] = {
184671,
},
["Orrori Lamentosi"] = {
184679,
184680,
184681,
184683,
184684,
},
["Anello di Distruzione"] = {
184690,
184697,
185426,
},
["Glaciela Scoppiabrina"] = {
184691,
},
["Copy Name and Look"] = {
184694,
},
["Player Death Ping"] = {
184695,
184702,
},
["Clonazione Aspetto Giocatore"] = {
184701,
474022,
1286563,
},
["Mani Ardenti"] = {
184703,
221502,
221504,
260573,
260575,
},
["Allari Demon Interrogation: Scythe Beam"] = {
184710,
},
["Canalizzazione Custode Acquascura"] = {
184716,
},
["Speciale"] = {
184717,
184718,
184719,
184786,
},
["Mythic Add Death"] = {
184722,
},
["Fiala della Vilpurificazione"] = {
184727,
},
["Barile"] = {
184728,
184741,
184751,
184752,
186818,
186821,
210265,
211063,
271182,
271183,
1258500,
},
["Fel Beam Cosmetic"] = {
184731,
187195,
218551,
},
["Caricamento Barile"] = {
184732,
184733,
},
["Taglio del Fuoco Infernale"] = {
184734,
},
["Pietra del Firmamento"] = {
184735,
184737,
184738,
184758,
},
["Fel Hand Cosmetic"] = {
184736,
186150,
186151,
250923,
},
["Evocazione: Guardiano del Portale"] = {
184739,
190402,
190403,
190404,
190405,
},
["Evocazione: Imp del Portale"] = {
184742,
},
["Evocazione: Segugio del Portale"] = {
184743,
},
["Pinned Wrathguard Invader: Permanent Feign Death w/ Salute in Freeze Frame"] = {
184744,
},
["The Art of Demonsteel: Play Scene - Triple Hit"] = {
184749,
},
["Occhio Morto di Kilrogg"] = {
184762,
},
["Orso Spirituale"] = {
184765,
},
["Clone Me! (Self)"] = {
184766,
},
["Decreto della Despota"] = {
184767,
},
["Immortalità della Despota"] = {
184770,
},
["Vitalità del Vendicatore"] = {
184771,
},
["ForceCast - Clone Demon Creator"] = {
184772,
},
["Into the Fray: Summon Archmage Khadgar"] = {
184775,
},
["Ysera (Circling) - OnSpawn Periodic Aura - twh"] = {
184776,
},
["Rinvigorimento di Ysera"] = {
184781,
},
["Temp - Cutscene"] = {
184782,
184790,
194132,
},
["Overrun and Overgrown Kill Credit"] = {
184789,
},
["Fuga di Ariok"] = {
184791,
184795,
},
["Rimozione Attivazione Pilastri"] = {
184798,
},
["Evocazione: Difensore Elementale"] = {
184803,
},
["Seguace: Dama Liadrin"] = {
184818,
},
["Seguace: Aponi Manto Chiaro"] = {
184819,
},
["Vulnerabilità Temeraria"] = {
184824,
},
["Seguace: Vendicatore Boros"] = {
184825,
},
["Well of Souls Cosmetic"] = {
184829,
},
["Torch Flame Visual"] = {
184830,
},
["Visuale Incenso"] = {
184831,
},
["Mani Luminose"] = {
184834,
335359,
},
["Irradiato"] = {
184838,
304798,
},
["Hover Anim Replacement"] = {
184840,
},
["_JKL Hotfix Test - New Spell + Visual"] = {
184841,
},
["Lama Virtuosa"] = {
184843,
251628,
},
["Lama Santificata"] = {
184848,
184849,
184850,
},
["Tempesta della Vendetta"] = {
184851,
184855,
},
["Radioattivo"] = {
184852,
184853,
184854,
},
["VFX Bunny -  Spirit Chain"] = {
184856,
},
["Esposizione all'Ombra"] = {
184858,
},
["Infermità da Radiazioni"] = {
184861,
184888,
184889,
304802,
304803,
469076,
},
["Mod Damage % Done +100% (All Magic Schools)"] = {
184868,
},
["Anime Tormentate"] = {
184870,
184871,
214744,
216695,
},
["Teschio Urlante"] = {
184872,
184873,
338851,
339121,
},
["Celerità Felina"] = {
184877,
},
["Guardiano Animoso"] = {
184878,
185321,
334993,
1225672,
},
["Conversazione di Aktar"] = {
184882,
192524,
192525,
192527,
},
["7.0 Artifact Treasure - Altar - Prayer"] = {
184883,
},
["Esposizione al Fuoco"] = {
184884,
},
["Esposizione alla Natura"] = {
184885,
},
["Legion Structure Spawn Cosmetic"] = {
184892,
},
["Spira Empia"] = {
184897,
184968,
},
["Annientamento Congelato"] = {
184898,
184982,
},
["Signore delle Bestie"] = {
184900,
197248,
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
185058,
288665,
288666,
288671,
288799,
298270,
323056,
337120,
337124,
337126,
339724,
},
["Elusione Movimenti"] = {
184906,
},
["Sole Furioso"] = {
184908,
},
["Luce Amplificata"] = {
184909,
185100,
},
["Dono del Salvatore"] = {
184910,
185101,
},
["Focus della Vendetta"] = {
184911,
185102,
},
["Disciplina del Naaru"] = {
184912,
185103,
},
["Guarigione Completa"] = {
184914,
},
["Fatica Mentale"] = {
184915,
185104,
},
["Mutilatore Tossico"] = {
184916,
},
["Lama Sbudellante"] = {
184917,
},
["Bassa Marea"] = {
184921,
185201,
429045,
1242662,
},
["Epidemia"] = {
184922,
207317,
212739,
215969,
1237172,
},
["Sciame di Gul'dan"] = {
184923,
},
["Lambito dalle Fiamme"] = {
184924,
185229,
},
["Impeto Tattico"] = {
184925,
186604,
},
["Tormento Incatenato"] = {
184931,
184942,
184943,
184964,
185005,
},
["Protezione Runica"] = {
184932,
454788,
},
["Percezione di Morte"] = {
184934,
200863,
200979,
469642,
},
["Controllo Servo della Terra"] = {
184935,
},
["Esplosione Oculare"] = {
184936,
184939,
184940,
359359,
1243769,
1243772,
1243774,
1243777,
1246923,
1269800,
},
["Evocazione: Cavalieri di Roccavento"] = {
184951,
},
["7.0 Artifact Treasure - Altar - Prayer Puddle"] = {
184953,
},
["7.0 Artifact Treasure - Altar - Prayer Master"] = {
184961,
},
["7.0 Artifact Treasure - Altar - Prayer Lightning"] = {
184962,
},
["Marchio del Braccatore"] = {
184969,
},
["Apparizione Vilpredatore"] = {
184973,
},
["Apparizione Guardia dell'Ira"] = {
184981,
},
["Catena in Alto a Destra"] = {
184988,
264563,
},
["Catena in Alto a Sinistra"] = {
184992,
264564,
},
["Catena in Basso a Destra"] = {
184993,
264565,
},
["Rottura Spirito"] = {
184994,
185006,
305366,
305368,
305369,
1270278,
},
["Catena in Basso a Sinistra"] = {
184995,
264566,
},
["Identificazione Cura"] = {
184998,
},
["Cannone del Fuoco Infernale"] = {
185007,
},
["Scene: Velhari/Gorefiend Talk - Summon Velhari"] = {
185009,
},
["Posa Sacrificale"] = {
185010,
},
["Catapult A"] = {
185012,
},
["Caos Concentrato"] = {
185014,
328438,
},
["Warning"] = {
185015,
296969,
},
["7.0 Artifact Treasure - Detected DK/Paladin"] = {
185018,
},
["Chiamata alle Armi!"] = {
185020,
185021,
185023,
185025,
},
["Catapult B"] = {
185022,
},
["Tyr's Hand Visual"] = {
185029,
185031,
},
["Veggente delle Rune Affrontato"] = {
185032,
},
["Teletrasporto: Helheim"] = {
185033,
185037,
},
["Colpi di Fuoco Infernale"] = {
185042,
185044,
185067,
},
["A Favor for Mr. Shackle: Summon Seska Seafang"] = {
185045,
},
["Kodo da Guerra Malvagio"] = {
185052,
},
["A Favor for Mr. Shackle: Summon Cleave Thunderhill"] = {
185054,
},
["Campana dell'Incubo"] = {
185055,
},
["A Favor for Mr. Shackle: Summon Gentle Rosh"] = {
185056,
},
["Evocazione: Spirito Guerriero"] = {
185060,
},
["Rottura Lancia"] = {
185061,
398998,
},
["Evocazione: Spirito Mistico"] = {
185063,
},
["Evocazione: Spirito Cavalcadraghi"] = {
185064,
},
["Brandicenere Purificata"] = {
185068,
198754,
199685,
},
["Viticci Sferzafoglie"] = {
185069,
},
["Evocazione: Brandicenere"] = {
185070,
185078,
},
["Liberazione Alalunare"] = {
185071,
225082,
234146,
},
["A Favor for Mr. Shackle: Summon Grace the Green"] = {
185073,
},
["Evocazione: Alalunare Liberato"] = {
185076,
},
["Evocazione: Illusione dei Sabbiafurente"] = {
185079,
185081,
185082,
185084,
185085,
},
["Risolutezza Interminabile"] = {
185086,
},
["Benedizione del Guardiano Antico"] = {
185088,
},
["Presenza Motivante"] = {
185089,
185090,
192944,
320973,
320980,
327808,
327812,
335034,
343502,
382310,
1264923,
},
["Pugno a Tradimento"] = {
185096,
277375,
},
["Torcia Accesa"] = {
185109,
244846,
277541,
289578,
1281488,
1281490,
1281518,
1299520,
1299521,
},
["Ping Legion Invaders"] = {
185111,
},
["Cavalcatura Mantocupo"] = {
185112,
},
["Lancio Rami"] = {
185113,
186638,
},
["Vilscatto"] = {
185117,
185118,
188669,
192611,
195072,
197514,
197515,
197518,
197520,
197922,
197923,
199737,
200879,
202817,
202829,
205066,
208101,
223107,
223109,
239812,
239813,
290322,
290323,
290332,
344865,
346123,
389659,
394564,
418000,
418625,
427747,
427785,
427857,
427867,
427873,
427891,
427909,
429365,
429370,
429469,
429475,
429505,
1222992,
1222993,
1223034,
1223042,
1223068,
1223069,
1223076,
1223080,
1223097,
1223109,
1224987,
1225005,
1233860,
1233861,
1233863,
1233923,
1233959,
},
["Fendente di Vilspada"] = {
185119,
212950,
212951,
},
["Summon - Colborn the Unworthy 001"] = {
185120,
},
["Evocazione: Guardie Reali di Gilneas"] = {
185122,
},
["Ripugnante"] = {
185124,
},
["Evocazione: Meccanisti di Gnomeregan"] = {
185125,
},
["Item - Monk T18 Mistweaver 2P Bonus"] = {
185126,
},
["Trasporto Straccio"] = {
185132,
},
["Holy Beam Cosmetic"] = {
185133,
},
["Arco Energetico"] = {
185144,
386135,
386141,
386240,
386242,
},
["Frenesia Runica"] = {
185151,
},
["Vincolo di Fiamma"] = {
185152,
209722,
209723,
},
["Estensione Vitale"] = {
185158,
185208,
1241035,
},
["Evocazione: Fiera dell'Incubo"] = {
185161,
},
["Maestria: Presenza Demoniaca"] = {
185164,
},
["Sea Dog Visual"] = {
185166,
},
["7.0 Val'sharah - BO: Faerie Pond - Monster - Sprite - twh"] = {
185174,
},
["Curato Completamente"] = {
185176,
},
["Fendente d'Ascia"] = {
185177,
},
["Force Cast - Drain Soul"] = {
185179,
},
["Torretta di Ferro"] = {
185184,
},
["Trasformazione del Signore della Rovina"] = {
185192,
185193,
185194,
185196,
185198,
},
["Gossip Interact"] = {
185195,
209897,
245551,
},
["Affinità Bestiale"] = {
185202,
},
["Leyfall: Play Scene - Dragon Lifts Big Crystal"] = {
185203,
},
["Attivazione Bestia Feroce"] = {
185204,
},
["Cura Compassionevole"] = {
185207,
},
["Force Cast - Kneel Before Helira"] = {
185211,
},
["Timed Phase Update - 7 Seconds"] = {
185225,
},
["Radiosità di Anzu"] = {
185239,
},
["Apparizione Risonanza Illusoria"] = {
185243,
},
["General Trigger 1 to Target"] = {
185246,
},
["Drunk Sea Dog Visual"] = {
185247,
},
["Evocazione: Risonanza Illusoria"] = {
185251,
},
["Scene: Oronok Destroys Wall - Yrel"] = {
185253,
},
["Scene: Oronok Destroys Wall - Drek'thar"] = {
185254,
},
["Empower Spire Visual"] = {
185256,
185257,
186633,
},
["Item - Monk T18 Mistweaver 4P Bonus"] = {
185258,
},
["Grommash"] = {
185263,
185578,
190734,
},
["Summon Nightmane - 2"] = {
185264,
},
["Per l'Alleanza!"] = {
185265,
279533,
289062,
425720,
460680,
},
["Summon Nightmane - 3"] = {
185266,
},
["Aura del Veicolo"] = {
185270,
},
["Arganoth 25% Conversation"] = {
185271,
},
["Canalizzazione Terra Livello 2"] = {
185272,
},
["Fel Wall Prop Breaking - Earth"] = {
185273,
},
["Tempesta del Caos"] = {
185277,
185278,
185279,
196290,
196292,
196293,
196294,
196295,
},
["Rianimazione Elindya"] = {
185285,
},
["Scene: Oronok Destroys Wall - A"] = {
185286,
},
["Estrazione Spirito"] = {
185287,
185722,
},
["7.0 - Soul Explosion"] = {
185289,
},
["Guide Path Marker Vertical"] = {
185290,
},
["Guide Path Marker Horizontal"] = {
185292,
},
["Item - Druid T18 Restoration 2P Bonus"] = {
185294,
},
["Apparizione Infernale v2"] = {
185302,
185303,
185309,
185310,
205266,
205267,
227657,
},
["Evocazione: Satiro Cuortruce"] = {
185305,
},
["Summon Ashildir's Guard  001 - Quest Beat up Bloodbeard"] = {
185308,
},
["Fiala Cremisi"] = {
185311,
212198,
224557,
248774,
283672,
354494,
1293149,
},
["Conversation - Finale Gul'dan Shouts at Player"] = {
185316,
},
["Scene: Gul'dan After Cyrukh Killed - Gul'dan"] = {
185317,
},
["Vilcatena"] = {
185322,
202825,
202826,
214625,
216819,
216821,
230875,
},
["Assalto Ingannevole"] = {
185325,
199232,
199235,
199250,
},
["Scene: Oronok and Allies Inside Refuge - Yrel"] = {
185332,
},
["Set Health 1 and State Dead"] = {
185333,
},
["Scene: Oronok and Allies Inside Refuge - Drek'thar"] = {
185336,
},
["Set Health 50% and State Dead"] = {
185341,
},
["Evocazione: Sceriffo dei Cieli Trecciadura"] = {
185342,
},
["Replica d'Ombra"] = {
185343,
185345,
185348,
185349,
},
["Potenziato di Recente"] = {
185344,
},
["Doug Test - Phase Shift Spell"] = {
185346,
},
["Scene: Oronok and Allies Inside Refuge - Shamans"] = {
185351,
},
["Aura - Shards Gathered"] = {
185352,
},
["Stregato"] = {
185354,
254001,
257881,
259634,
259635,
259712,
259716,
273813,
281391,
292111,
292115,
292116,
414396,
1255268,
},
["Sulla Fuoco Celeste"] = {
185359,
},
["Shivering Ashmaw Cub Area Trigger"] = {
185363,
},
["Vigore dei Templari"] = {
185368,
},
["Maree d'Ombra"] = {
185376,
185377,
185382,
185383,
185386,
},
["Avventuriero di Lunacupa"] = {
185381,
185387,
185391,
},
["Urto del Segatronchi"] = {
185389,
185395,
257767,
257768,
},
["Oscurità Inchiostrata"] = {
185394,
},
["Contatore di Immagini"] = {
185396,
186956,
},
["Item - Druid T18 Restoration 4P Bonus"] = {
185397,
},
["Item - Monk T18 Brewmaster 2P Bonus"] = {
185398,
},
["Item - Monk T18 Brewmaster 4P Bonus"] = {
185399,
},
["Artifact Weapon Visual Copy"] = {
185402,
},
["Veleno Nascosto Sangueduro"] = {
185403,
},
["Sferzata di Viltempesta"] = {
185405,
185406,
185407,
185408,
185410,
},
["Vignette Reward - Shivering Ashmaw Cub"] = {
185412,
},
["Holy Channeling Level 2"] = {
185414,
190933,
},
["Fel Wall Prop Breaking - Holy"] = {
185418,
190929,
},
["TEST LOL"] = {
185423,
},
["Eruzione Instabile"] = {
185429,
286907,
307582,
307583,
307587,
307593,
308178,
308862,
314386,
314583,
314584,
331026,
359689,
360730,
360734,
360737,
365631,
367108,
367109,
367151,
453044,
453046,
453057,
453066,
455156,
460036,
462251,
462252,
462253,
462254,
462255,
464989,
465941,
474007,
1261067,
1261069,
1261070,
1277946,
1316812,
},
["Allow Shivering Bear Cub Quest"] = {
185439,
},
["Minaccia agli Invasori della Legione"] = {
185441,
},
["Scossa Nitroelettronica"] = {
185443,
185572,
185573,
},
["Lacerazione in Pezzi"] = {
185450,
185451,
},
["Teletrasporto: Basso"] = {
185453,
187745,
},
["Catene della Disperazione"] = {
185456,
},
["Fiasca della Supremazia"] = {
185464,
},
["MRN Reuse"] = {
185466,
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
["Custom 01 Loop"] = {
185486,
},
["Custom 02 Loop"] = {
185487,
},
["Custom 03 Loop"] = {
185488,
},
["Tonico Curativo di Lunacupa"] = {
185490,
},
["Pozione di Cura del Gladiatore"] = {
185491,
},
["Trappola di Estrazione - Deposito di Fagliaroccia"] = {
185496,
},
["Massacro Ardente"] = {
185500,
185501,
},
["Incubo Avvolgente"] = {
185504,
},
["Evocazione: Rethu A"] = {
185505,
},
["Create Garrison: Artifact"] = {
185506,
192190,
192191,
},
["NPC  Aggro Area Trigger Large"] = {
185507,
},
["Vincoli Oscuri"] = {
185510,
307914,
409576,
409578,
409581,
409585,
413785,
413787,
},
["Piccolo Vilfuoco"] = {
185511,
},
["Med Fel Fire"] = {
185514,
},
["Chains of Despair Vehicle Detector"] = {
185516,
},
["Chains of Despair Targetting Aura A"] = {
185517,
185526,
185527,
185537,
},
["Vilfiamma Caotica"] = {
185518,
186082,
},
["Globulo Ardente"] = {
185519,
},
["Globulo Infetto"] = {
185521,
},
["Trappola di Estrazione - Vena di Fagliaroccia"] = {
185528,
},
["Trappola di Estrazione - Fagliaroccia Vivente"] = {
185529,
},
["Evocazione: Rethu B"] = {
185530,
},
["Evocazione: Rethu C"] = {
185531,
},
["Cancel Quest - Machines of War"] = {
185532,
},
["Perforazione Rapida"] = {
185539,
197952,
},
["Stand-in And Bar"] = {
185540,
},
["Presenza Congelante"] = {
185541,
185544,
185610,
},
["Item - Monk T18 Windwalker 2P Bonus"] = {
185542,
},
["Item - Monk T18 Windwalker 4P Bonus"] = {
185543,
},
["Item - Paladin T18 Holy 2P Bonus"] = {
185545,
},
["Chains of Despair Targetting Aura B"] = {
185546,
185547,
185548,
185549,
},
["Chains of Despair Targetting Aura C"] = {
185550,
185551,
185552,
185553,
},
["Becco Lacerante"] = {
185557,
},
["Antydas Nightcaller Interaction Tracking"] = {
185560,
},
["Salvezza Imperitura"] = {
185563,
185577,
},
["Give Nitro-Electric Jumpstarter"] = {
185564,
},
["Coltello Avvelenato"] = {
185565,
291355,
},
["Conversation A"] = {
185566,
},
["Conversation B"] = {
185567,
},
["Conversation C"] = {
185568,
},
["Conversation D"] = {
185569,
},
["Conversation E"] = {
185570,
},
["Item - Paladin T18 Holy 4P Bonus"] = {
185571,
},
["Tributo del Faro"] = {
185576,
},
["Item - Paladin T18 Retribution 2P Bonus"] = {
185581,
},
["UnPause"] = {
185583,
},
["Ridotto in Poltiglia"] = {
185586,
},
["Ciambella di Lunacupa di Ieri"] = {
185587,
},
["Granchio Fantaguscio"] = {
185591,
},
["Gateway Destruction Visual"] = {
185595,
},
["Cannoni del Fuoco Infernale"] = {
185596,
185597,
200461,
200463,
224955,
224957,
224959,
},
["Eruzione Violenta"] = {
185598,
185599,
185600,
185602,
185608,
185612,
185617,
219913,
405375,
405383,
407507,
407775,
408992,
409004,
},
["Blorp"] = {
185601,
},
["Costruzione Fregata"] = {
185603,
189658,
},
["Tiro Paralizzante"] = {
185605,
},
["Pompa di Sentina"] = {
185606,
},
["Teletrasporto: Naufragio della Fuoco Celeste"] = {
185613,
},
["Maw of Nashal Alliance Outro"] = {
185614,
},
["Teletrasporto: Flotta Naufragata dei Reietti"] = {
185615,
},
["Maw of Nashal Horde Outro"] = {
185616,
},
["Morte nel Valhalla"] = {
185620,
185622,
},
["Buff Horde"] = {
185621,
},
["Buff Alliance"] = {
185623,
},
["Chains of Despair Dispel"] = {
185624,
185629,
},
["Morte Fasulla del Guerriero"] = {
185627,
},
["Bombe di Malwick"] = {
185628,
186126,
},
["Speranza Perduta"] = {
185630,
},
["Vuoto Strisciante"] = {
185635,
207384,
314598,
314600,
314601,
1281635,
1281636,
},
["Stretta"] = {
185638,
185650,
188079,
188080,
367465,
1280590,
},
["Lancia alla Testa"] = {
185641,
},
["Trascinamento"] = {
185642,
185651,
193997,
193998,
252924,
351060,
351320,
351328,
351330,
395744,
395745,
430193,
430197,
434006,
434010,
441481,
474682,
},
["Ali della Libertà"] = {
185647,
185655,
239737,
239738,
},
["Item - Paladin T18 Retribution 4P Bonus"] = {
185648,
},
["Attack Override"] = {
185654,
},
["Annientamento di Vilombra"] = {
185656,
},
["Scene: Val'kyr Rescue Player"] = {
185673,
185674,
},
["Item - Paladin T18 Protection 2P Bonus"] = {
185675,
},
["Tregua del Vendicatore"] = {
185676,
},
["Item - Paladin T18 Protection 4P Bonus"] = {
185677,
},
["Assalto Spazzante"] = {
185684,
221354,
221356,
},
["Beccata Furiosa"] = {
185685,
188894,
},
["Malfunzionamento Hardware"] = {
185688,
},
["P4 Transform"] = {
185690,
190401,
},
["Infusione Bracciale"] = {
185691,
},
["Grosso Razzo Rosso"] = {
185696,
185697,
270276,
270277,
270278,
270279,
270281,
270282,
},
["Colpo Sanguinario"] = {
185698,
438599,
1242153,
},
["Filetto alle Foglie di Limone"] = {
185703,
185704,
},
["Banchetto Fantasia di Lunacupa"] = {
185705,
185706,
185707,
347524,
},
["Banchetto di Pesce in Crosta"] = {
185708,
185709,
185710,
347184,
},
["Fischietto da Marinaio"] = {
185712,
},
["Artigli Laceranti"] = {
185715,
186319,
196313,
203578,
259836,
282444,
286313,
289560,
311811,
1244632,
},
["Più Potere!"] = {
185717,
},
["Tesori di Val'sharah"] = {
185719,
},
["Charge v2"] = {
185720,
},
["Davvero Grande Vilesplosione"] = {
185725,
},
["Momentum"] = {
185729,
185741,
201362,
},
["Dispositivo di Trasporto Improvvisato"] = {
185730,
185731,
},
["Segnalazione Bombardieri"] = {
185740,
185745,
185756,
},
["Event - Close to Gul'Dan"] = {
185744,
},
["Bersaglio del Vilraggio"] = {
185747,
},
["Evocazione: Skald"] = {
185749,
},
["Tank Add Exploit Protection"] = {
185753,
185754,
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
["Trappola di Estrazione - Deposito di Vilardesia"] = {
185768,
},
["Trappola di Estrazione - Vena di Vilardesia"] = {
185769,
},
["Trappola di Estrazione - Vilardesia Vivente"] = {
185770,
},
["Evocazione: Rin'thissa"] = {
185772,
},
["Evocazione: Lyrelle"] = {
185774,
},
["Evocazione: Ondri"] = {
185775,
},
["Create Shipment - Shipyard - Destroyer"] = {
185781,
189246,
},
["Pugno Infuocato"] = {
185782,
},
["Barriera Vilrunica"] = {
185783,
185784,
241082,
241083,
245939,
245940,
},
["Use Standing Aura"] = {
185787,
},
["Richiamo Selvaggio"] = {
185789,
185791,
206332,
336742,
359844,
361582,
361641,
361709,
361712,
362753,
362754,
},
["Item - Warrior T18 Protection 2P Bonus"] = {
185796,
},
["Item - Warrior T18 Protection 4P Bonus"] = {
185797,
},
["Item - Warrior T18 Fury 2P Bonus"] = {
185798,
},
["Item - Warrior T18 Fury 4P Bonus"] = {
185799,
},
["Item - Warrior T18 Arms 2P Bonus"] = {
185800,
},
["Nova Illusoria"] = {
185803,
187991,
},
["Item - Warrior T18 Arms 4P Bonus"] = {
185804,
},
["Item - Druid T18 Feral 2P Bonus"] = {
185805,
},
["Fase dello Stomaco"] = {
185807,
},
["Item - Druid T18 Feral 4P Bonus"] = {
185811,
},
["Item - Druid T18 Guardian 2P Bonus"] = {
185813,
},
["Item - Druid T18 Guardian 4P Bonus"] = {
185814,
},
["Banchetto Stravagante"] = {
185815,
185833,
185834,
185837,
},
["Contusione Ardente"] = {
185819,
185823,
227097,
},
["Impatto Massiccio Potenziato"] = {
185821,
185826,
185830,
191581,
},
["Arco Fiammeggiante"] = {
185827,
},
["Affondo di Guisarma Potenziato"] = {
185831,
185847,
},
["Costruzione Sottomarino"] = {
185842,
189660,
},
["Armatura delle Maree"] = {
185843,
},
["Create Shipment - Shipyard - Submarine"] = {
185844,
189226,
},
["Trasformazione: Malfurion Cervo"] = {
185846,
},
["Infrangersi d'Onda"] = {
185850,
185851,
185853,
212113,
212195,
212197,
212199,
212200,
},
["Bomba dell'Incubo"] = {
185854,
194433,
194450,
194456,
},
["Respinta Esplosiva"] = {
185859,
381991,
387654,
},
["Esplosione Cittadella dei Demoni"] = {
185860,
188746,
},
["Enter Icecrown Credit"] = {
185861,
},
["Fame di Mana"] = {
185862,
185863,
185864,
},
["Sete di Mana"] = {
185868,
210615,
},
["Teletrasporto: Trono"] = {
185869,
},
["Ruggito Lacero"] = {
185870,
},
["Item - Shaman T18 Enhancement 2P Bonus"] = {
185871,
},
["Item - Shaman T18 Enhancement 4P Bonus"] = {
185872,
},
["Item - Shaman T18 Restoration 2P Bonus"] = {
185873,
},
["Item - Shaman T18 Restoration 4P Bonus"] = {
185874,
},
["Item - Shaman T18 Elemental 2P Bonus"] = {
185880,
},
["Item - Shaman T18 Elemental 4P Bonus"] = {
185881,
},
["Item - Warlock T18 Affliction 2P Bonus"] = {
185882,
},
["Item - Warlock T18 Affliction 4P Bonus"] = {
185883,
},
["Item - Warlock T18 Demonology 2P Bonus"] = {
185884,
},
["Ordine di Malacarne"] = {
185898,
185899,
},
["Maledizione della Riduzione"] = {
185900,
246325,
},
["Manomissione"] = {
185904,
201919,
203297,
206722,
235820,
240933,
251684,
285353,
286105,
298538,
298555,
298557,
314180,
322744,
332183,
362310,
459007,
459008,
459010,
459011,
1263624,
},
["Burnt World State"] = {
185906,
},
["Pazzia 1"] = {
185908,
},
["Pazzia 2"] = {
185909,
},
["Pazzia 3"] = {
185910,
},
["Pazzia 4"] = {
185911,
},
["Cantiere Navale della Guarnigione"] = {
185915,
186007,
},
["Bracciali di Fildiseta"] = {
185918,
185934,
185942,
},
["Cintura di Fildiseta"] = {
185919,
185935,
185943,
},
["Spalline di Fildiseta"] = {
185920,
185936,
185944,
},
["Pantaloni di Fildiseta"] = {
185921,
185937,
186020,
208353,
},
["Cappuccio di Fildiseta"] = {
185922,
185938,
186023,
208351,
},
["Guanti di Fildiseta"] = {
185923,
185939,
186022,
208350,
},
["Calzari di Fildiseta"] = {
185924,
185940,
186021,
208352,
},
["Tonaca di Fildiseta"] = {
185925,
185941,
185945,
},
["Bracciali di Fildiseta Infusa"] = {
185926,
185946,
185954,
186029,
},
["Cintura di Fildiseta Infusa"] = {
185927,
185947,
185955,
186031,
},
["Spalline di Fildiseta Infusa"] = {
185928,
185948,
185956,
186032,
},
["Pantaloni di Fildiseta Infusa"] = {
185929,
185949,
185957,
186033,
186611,
},
["Cappuccio di Fildiseta Infusa"] = {
185930,
185950,
185958,
186034,
},
["Guanti di Fildiseta Infusa"] = {
185931,
185951,
185959,
186035,
186603,
},
["Calzari di Fildiseta Infusa"] = {
185932,
185952,
185960,
186036,
},
["Tonaca di Fildiseta Infusa"] = {
185933,
185953,
185961,
186037,
186623,
},
["Fildiseta Infusa"] = {
185962,
},
["Item - Warlock T18 Demonology 4P Bonus"] = {
185964,
},
["Item - Warlock T18 Destruction 2P Bonus"] = {
185965,
},
["Item - Warlock T18 Destruction 4P Bonus"] = {
185967,
},
["Freccia di Luce"] = {
185968,
185975,
186345,
232605,
},
["Item - Mage T18 Frost 2P Bonus"] = {
185969,
},
["Item - Mage T18 Frost 4P Bonus"] = {
185971,
},
["Globo del Fulmine di Difesa dei Titani"] = {
185974,
},
["Vulnerabilità alla Fuocobomba"] = {
185978,
},
["Egida dell'Incubo"] = {
185981,
},
["Fermezza di Malacarne"] = {
185982,
449701,
},
["Cosmetic - Citadel Vortex"] = {
185983,
},
["Tremori Cavernosi"] = {
185985,
185986,
},
["Contusione di Rottura"] = {
185990,
185992,
235927,
235956,
238627,
},
["Desideri Illusori"] = {
185993,
},
["Docks Conversation (Horde)"] = {
185994,
},
["Arco Benedetto"] = {
185998,
},
["Black Rook Micro Boss Fight Conversation 01"] = {
186003,
},
["Digest Screen Effect"] = {
186004,
},
["Frecce di Fuoco"] = {
186006,
186008,
186012,
},
["Espulsione Debolezze"] = {
186009,
},
["Scarto Bengala Instabile"] = {
186010,
},
["Docks Conversation (Ally)"] = {
186011,
},
["Caos Improvviso"] = {
186013,
},
["Introduzione alla Sartoria di Fildiseta"] = {
186017,
},
["Sartoria di Fildiseta Amatoriale"] = {
186018,
},
["Sartoria di Fildiseta Intermedia"] = {
186019,
186351,
},
["Create Conversation"] = {
186024,
187071,
188428,
195372,
195397,
195428,
195430,
195432,
195433,
195434,
195435,
195444,
195445,
198831,
199582,
199662,
199689,
199690,
201673,
201677,
202023,
204864,
204865,
204956,
205335,
206510,
206519,
206637,
206771,
206857,
206873,
206874,
206991,
207037,
207045,
207085,
207091,
207110,
207113,
207122,
207207,
207268,
207423,
207676,
207762,
207870,
207941,
208376,
208383,
208388,
208459,
208460,
208468,
208469,
208471,
208472,
208473,
208475,
208972,
209468,
209473,
209800,
209801,
209802,
209803,
209804,
209805,
209806,
209807,
209808,
210388,
211220,
211256,
211354,
211566,
214412,
214469,
214522,
214524,
214525,
214526,
214527,
214614,
214632,
214636,
214731,
214732,
214734,
214750,
214832,
214874,
214875,
214895,
214896,
214897,
214898,
214899,
214900,
214901,
215098,
215100,
215101,
215102,
215103,
215104,
215105,
215109,
215110,
215268,
215271,
215380,
215399,
215402,
215425,
216694,
216710,
216711,
216712,
216991,
217008,
217032,
217033,
217036,
217478,
217509,
217674,
228178,
228522,
228529,
228573,
251251,
256380,
258698,
258855,
262648,
262655,
262713,
262735,
262865,
262880,
262889,
268084,
275604,
275740,
281319,
281320,
281324,
281326,
290663,
290664,
290674,
290675,
290676,
290677,
290678,
290679,
334179,
},
["Sartoria di Fildiseta Avanzata"] = {
186025,
},
["Introduzione alla Fildiseta Infusa"] = {
186028,
186587,
},
["Arganoth Intro Yell"] = {
186030,
},
["Fildiseta Infusa Avanzata"] = {
186038,
},
["Portale della Corona di Ghiaccio"] = {
186039,
191275,
},
["Encounter Botanist TRACKING AURA"] = {
186043,
},
["Chakram Solare"] = {
186044,
186045,
186046,
309059,
309060,
401140,
},
["Attenzione Freccia della Piaga"] = {
186047,
},
["Sorcery and Suction Area Trigger"] = {
186050,
},
["Vuoto Atrofizzante"] = {
186051,
186063,
186896,
},
["Marchio sul Bersaglio"] = {
186052,
300618,
416112,
},
["[UNUSED]Summon Representatives"] = {
186056,
},
["Gargoyle - Kill Me"] = {
186058,
},
["Random Circumference Point Meat"] = {
186066,
},
["Random Circumference Point TJ Large Rock C03"] = {
186067,
},
["Soffio di Senegos"] = {
186071,
186074,
186078,
186120,
},
["Vilstrinato"] = {
186073,
},
["Evocazione: Rappresentanti"] = {
186075,
},
["Burn Life"] = {
186081,
},
["Campione di Senegos"] = {
186083,
},
["Ramo di Nordrassil"] = {
186087,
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
["Visuale Bomba di Piaga"] = {
186119,
186121,
},
["Ordine: Uccidi!"] = {
186122,
186125,
274121,
},
["Damage Tracker Aura"] = {
186133,
},
["Toccato dal Vile"] = {
186134,
217009,
236622,
},
["Ordine: Carica!"] = {
186136,
186137,
186140,
216158,
216245,
216253,
216254,
216276,
},
["Cosmetic Explosion 01"] = {
186145,
186147,
},
["Cosmetic Explosion 02"] = {
186146,
},
["Epurazione d'Anima"] = {
186158,
},
["Evocazione: Pipistrello Carogna"] = {
186164,
},
["Item - Mage T18 Arcane 4P Bonus"] = {
186165,
},
["Item - Mage T18 Arcane 2P Bonus"] = {
186166,
},
["Item - Mage T18 Fire 2P Bonus"] = {
186167,
},
["Item - Mage T18 Fire 4P Bonus"] = {
186168,
},
["Volo di Icaro"] = {
186170,
396765,
396772,
},
["Evocazione: Fenice"] = {
186181,
328739,
361535,
361536,
370787,
1249779,
},
["Item - Rogue T18 Assassination 2P Bonus"] = {
186182,
},
["AI Brain - AI Need - Add Need (Override Points)"] = {
186184,
},
["Sacrificio Demoniaco"] = {
186185,
186187,
186188,
186197,
},
["Warm Up Temple of Elune Scenario"] = {
186186,
},
["Morso Croccante"] = {
186189,
195105,
312542,
},
["Stridio Interrompente"] = {
186190,
471643,
},
["Taglio dell'Emosuzione"] = {
186191,
210013,
},
["Aura di Visione"] = {
186196,
186425,
188521,
188709,
191575,
191576,
},
["Glifo - Ascesa"] = {
186199,
186200,
186201,
},
["Lame del Principe Caduto"] = {
186202,
186389,
190435,
190789,
192436,
192437,
197962,
201217,
},
["Ritrovamento delle Lame Gemelle di Gelidanima"] = {
186203,
186209,
},
["What Could It Be This Time: Conversation"] = {
186210,
},
["DEBUG - 25 Demon Points"] = {
186212,
},
["Imp Holding Gem"] = {
186213,
},
["Vilimpatto"] = {
186214,
186216,
190697,
190700,
190702,
197613,
197624,
200538,
200541,
200552,
200559,
206433,
208426,
251999,
252000,
423087,
423093,
423097,
},
["Create Shipment - Shipyard - Carrier"] = {
186219,
},
["Create Shipment - Shipyard - Transport"] = {
186220,
},
["Creazione Produzione del Cantiere - Galeone"] = {
186221,
189228,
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
["Fuoco Furente"] = {
186227,
186237,
258785,
260873,
},
["Ipercarica"] = {
186229,
286051,
},
["Mod Scale 50-150%"] = {
186243,
},
["Evento: Contrassegni Apexis"] = {
186255,
},
["Legame Oscuro"] = {
186262,
186273,
},
["Aspetto della Tartaruga"] = {
186265,
210761,
437461,
},
["Raggio della Viltrivella"] = {
186266,
},
["Dummy AoE"] = {
186275,
192420,
209465,
245606,
258472,
273517,
306007,
306072,
},
["A Ripetizione"] = {
186276,
},
["Item - Rogue T18 Assassination 4P Bonus"] = {
186277,
},
["Item - Rogue T18 Subtlety 2P Bonus"] = {
186278,
},
["Item - Rogue T18 Subtlety 4P Bonus"] = {
186279,
},
["Item - Rogue T18 Combat 2P Bonus"] = {
186285,
},
["Summon Cosmetic Botanist Darkgrove"] = {
186287,
},
["Item - Rogue T18 Combat 4P Bonus"] = {
186288,
},
["Aspetto dell'Aquila"] = {
186289,
},
["The Wayward Tailor: Conversation"] = {
186291,
},
["The Wayward Tailor: Completion Conversation"] = {
186297,
},
["Item - Priest T18 Holy 2P Bonus"] = {
186298,
},
["Rude"] = {
186299,
},
["Turbinio di Piume"] = {
186301,
186303,
186306,
186307,
186308,
286315,
286316,
286317,
286319,
286320,
311812,
311813,
311814,
311815,
311816,
},
["Morso Putrefatto"] = {
186302,
228571,
260138,
277037,
},
["Metalupo Infernale"] = {
186305,
},
["See Tiffany Cartier Working"] = {
186311,
},
["Contrassegno della Redenzione Apexis"] = {
186312,
189899,
},
["Testcast Felfire"] = {
186315,
186317,
},
["Gran Maestro delle Arene"] = {
186318,
},
["Calcabosco"] = {
186320,
},
["Fermezza del Campione"] = {
186323,
},
["Tocco della Natura"] = {
186324,
186329,
186330,
186331,
},
["Diligenza del Campione"] = {
186325,
},
["Dardo Salmastro"] = {
186327,
228373,
228868,
257063,
272016,
278433,
299781,
356843,
},
["Botanist Darkgrove Despawn FX"] = {
186328,
},
["Stridio Furioso"] = {
186332,
311810,
},
["Eruzione del Vuoto"] = {
186333,
207145,
207148,
207381,
228360,
228361,
250801,
250802,
250803,
250804,
284506,
284511,
284512,
285431,
296492,
303870,
304709,
309819,
310003,
310004,
310005,
310011,
310012,
310015,
404152,
404154,
404231,
410644,
410710,
426315,
438625,
438629,
438633,
438634,
438636,
438637,
438638,
438639,
438641,
438643,
438644,
438645,
438646,
438688,
438689,
438690,
438691,
438692,
438693,
438694,
438695,
438697,
438698,
438700,
438701,
450077,
450078,
450079,
450080,
450081,
458153,
458158,
458160,
465438,
465439,
465440,
467007,
467998,
468008,
1221889,
1228248,
1228250,
1228263,
1243637,
1243641,
1243854,
1250212,
1250214,
1250215,
1250427,
1252102,
1252104,
1252105,
1252107,
1264806,
1264931,
1264941,
1264943,
1264951,
1281524,
1282415,
1290937,
1310208,
1310209,
},
["Campione Onorato"] = {
186334,
},
["Evocazione: Lyndras"] = {
186335,
186359,
186392,
186405,
},
["Generic - Instakill Self"] = {
186336,
},
["Spirito Empio"] = {
186337,
},
["Ashran Mine Event Turnin Spell"] = {
186340,
},
["Event - Enter Combat with Gorefiend"] = {
186341,
189903,
},
["Scimitarra Arrugginita"] = {
186343,
},
["Frantumazione delle Maree"] = {
186344,
286992,
286994,
388540,
455277,
464761,
471181,
},
["Ira di Gul'dan"] = {
186348,
186362,
186374,
},
["Tomo del Caos"] = {
186349,
},
["Create Turnin Area Trigger"] = {
186353,
},
["Ashran Mine Event Turnin NPC Cast"] = {
186354,
},
["Esplosione Fuoco Celeste"] = {
186355,
},
["Vilpresa"] = {
186357,
235784,
},
["Cosmetic Explosion 03"] = {
186361,
},
["Lama a Spazzata"] = {
186365,
},
["Rappresaglia della Preghiera"] = {
186367,
},
["Marchio del Mutamento"] = {
186370,
186372,
224392,
},
["AI Brain - AI Advert - Add Advertisement (Override Points)"] = {
186373,
},
["AI Brain - AI Advert - Remove Advertisement (Override Points)"] = {
186375,
},
["Item - Priest T18 Holy 4P Bonus"] = {
186378,
},
["Summoner Encounter Grid Fill"] = {
186379,
},
["Tossina Letargica"] = {
186380,
196058,
},
["Tossina Stordente"] = {
186381,
196060,
275081,
314593,
},
["Ripristinare l'Equilibrio"] = {
186385,
},
["Tiro a Scoppio"] = {
186387,
205439,
224729,
238559,
250205,
250206,
250207,
256707,
},
["Borsa di Fildiseta"] = {
186388,
186390,
186391,
},
["Boccioli di G'hanir"] = {
186393,
},
["Raggio del Vilpentagramma"] = {
186394,
},
["Persistenza"] = {
186396,
252749,
395134,
1251406,
1251407,
},
["Cosmetic - SitGround (Breakable)"] = {
186399,
},
["Sigillo degli Apexis"] = {
186400,
},
["Sigillo delle Schermaglie"] = {
186401,
},
["Semi della Vita"] = {
186402,
},
["Sigillo dei Campi di Battaglia"] = {
186403,
},
["Sigillo delle Reputazioni"] = {
186404,
225788,
415451,
},
["Sigillo delle Mascotte"] = {
186406,
},
["Wrath of Gul'dan Visual"] = {
186408,
},
["Colpo Tagliente"] = {
186409,
},
["Morso Immobilizzante"] = {
186410,
186647,
},
["Maintain Portal"] = {
186411,
},
["Warrior Fake Death Kill Credit"] = {
186412,
},
["Cosmetic - EmoteEat (Breakable)"] = {
186413,
},
["Vampa Turbinante"] = {
186414,
186415,
186416,
},
["Chiamata del Re Senza Nome"] = {
186417,
186418,
186419,
186420,
186421,
},
["[UNUSED]Fake Warrior Death"] = {
186422,
},
["Ordine di Morte della Legion"] = {
186423,
},
["Evocazione: Scudiero d'Argento"] = {
186424,
},
["Invulnerabilità Caotica"] = {
186427,
},
["Rimozione Accumulo di Scudo"] = {
186428,
},
["Jump Indicator"] = {
186430,
186431,
186432,
186434,
186435,
186436,
},
["Maledizione Senza Nome"] = {
186437,
},
["Cosmetic - EmoteWork (Breakable)"] = {
186438,
},
["Command Ship Cosmetic"] = {
186442,
},
["Fase Aerea"] = {
186443,
},
["Vomito Malato"] = {
186446,
},
["Jaina Crystal Hint Conversation"] = {
186447,
},
["Vortice di Vilfiamma"] = {
186448,
186453,
},
["Cordana's Glaive Visual"] = {
186451,
},
["Esplosione di Fase"] = {
186458,
200256,
219534,
235836,
},
["Energize Visual"] = {
186465,
},
["Inchiostro Nero"] = {
186468,
},
["Skyfire Cannon Barrage Right"] = {
186473,
},
["Summoned Creature - God-King Intro"] = {
186475,
},
["Turbinio d'Acciaio"] = {
186476,
277039,
455896,
},
["Item - Priest T18 Discipline 2P Bonus"] = {
186477,
},
["Vilaccecamento"] = {
186481,
},
["Permanent Feign Death (50 yds AoE, Stun, Untrackable, ImmunePC, ImmuneNPC)"] = {
186482,
},
["Skyfire Cannon Barrage Miss Left"] = {
186483,
},
["Cosmetic - Fel Fire"] = {
186484,
209797,
},
["Check Quest Progress"] = {
186487,
},
["Taglio Superiore"] = {
186488,
247181,
277481,
277922,
320866,
320959,
320960,
320966,
},
["Vilcatene"] = {
186490,
186491,
186500,
186504,
186589,
232717,
},
["Item - Priest T18 Discipline 4P Bonus"] = {
186492,
},
["Tracking Quest - Complete Quest \"God King Intro\""] = {
186498,
},
["Skyfire Cannon Barrage Left"] = {
186502,
},
["Skyfire Cannon Barrage Miss Right"] = {
186503,
},
["Detonazione Carico"] = {
186513,
203706,
241984,
},
["Set d'Armatura di Fildiseta"] = {
186514,
},
["cassetta da Spalla"] = {
186516,
},
["Colpo di Balista"] = {
186519,
186520,
197012,
197025,
205754,
205767,
225910,
225913,
225955,
1266332,
1266387,
},
["Totem Pietrificante"] = {
186522,
202108,
226371,
},
["Render the Draenei Crowd"] = {
186525,
},
["Spina della Rovina Esplosiva"] = {
186526,
},
["Maw of Nashal Alliance Intro"] = {
186528,
},
["Onda Salmastra"] = {
186529,
186531,
186536,
},
["Aliante Sgangherato"] = {
186530,
},
["Vilsfera"] = {
186532,
189951,
208275,
226219,
226220,
245266,
},
["Nube Pietrificante"] = {
186533,
186576,
470556,
},
["Area Trigger Scale Test - MRN"] = {
186535,
},
["Lama Vilavvelenata"] = {
186541,
},
["Vilveleno"] = {
186542,
188189,
205096,
},
["Eruzione di Fiamma"] = {
186545,
186883,
186887,
188101,
188103,
188888,
},
["Thisteleaf Sprite Ride Dragon"] = {
186548,
},
["Summon Yotnar - Aggramar's Vault - Yotnar Enters Vault"] = {
186550,
},
["Maintain Summon Sylvanas"] = {
186552,
},
["Anima di Nebbia"] = {
186553,
188271,
217140,
277040,
},
["Dissotterra Reliquia"] = {
186556,
},
["Cancel Sylvanas Summon"] = {
186557,
},
["Infusione del Terrore"] = {
186558,
},
["Loom Credit"] = {
186564,
},
["Anima Vrykul"] = {
186565,
186567,
186568,
},
["Permanent Feign Death (Burned, Fel)"] = {
186571,
236130,
239512,
241337,
},
["Stun (Kneeling)"] = {
186573,
},
["Liberazione Sopravvissuto"] = {
186585,
},
["The Queen's Grace Loom: Completion Conversation"] = {
186586,
},
["Lancio Sabbie Incantate"] = {
186592,
},
["Cosmetic - Fel Chain to demon"] = {
186595,
},
["Salto nel Centro"] = {
186597,
},
["Bottom of Cliff Conversation"] = {
186598,
224945,
},
["Combustione in Decomposizione"] = {
186599,
186600,
186601,
186602,
332431,
},
["Pietra della Separazione"] = {
186608,
215350,
},
["Carogna in Decomposizione"] = {
186609,
186610,
186612,
},
["Tenebra Paralizzante"] = {
186620,
186622,
},
["Predominio ad Ashran - Settimanale"] = {
186626,
186829,
190538,
190539,
},
["Apertura Pietra del Custode"] = {
186628,
},
["Drain Summoners Visual"] = {
186632,
},
["Mrrgrl!"] = {
186636,
},
["Grrlmmggr..."] = {
186637,
},
["Denti Grossi e Cattivi"] = {
186639,
277077,
},
["Fuocobomba a Innesco Rapido"] = {
186652,
186660,
},
["Mythic Add Timer"] = {
186659,
},
["Cuore di Argus"] = {
186662,
},
["Fiamme di Argus"] = {
186663,
216465,
216685,
218507,
248652,
253097,
},
["Infezione del Morbo"] = {
186665,
},
["Fuocobomba Infuocata"] = {
186666,
186667,
},
["Chiamata d'Aiuto"] = {
186668,
218535,
292217,
325716,
342378,
364986,
},
["Trasporto"] = {
186669,
186677,
186678,
203675,
235063,
235102,
236301,
241271,
245565,
245573,
295038,
317297,
337456,
339364,
350813,
360356,
365923,
365939,
365946,
368497,
369324,
384289,
384300,
384307,
384308,
384309,
388628,
392568,
397463,
397464,
397465,
397470,
397471,
397491,
415805,
431393,
431396,
437303,
438477,
1243086,
1303023,
1303507,
},
["Lighting Storm - Aggramar's Vault \"Quest Accepted\""] = {
186670,
},
["Volo: Forte Vilanima"] = {
186671,
186709,
227214,
227218,
},
["Test Teleport"] = {
186673,
},
["Fuocobomba Reattiva"] = {
186676,
186684,
},
["Balzo Reattivo"] = {
186680,
},
["Distruzione Reattiva"] = {
186681,
},
["Lame da Guerra"] = {
186685,
195304,
},
["Indebolimento Superiore"] = {
186687,
},
["Bugbear Eating Bird"] = {
186690,
},
["Pareggio"] = {
186693,
186694,
},
["Tanaan Wave Event: Summon Scene 1"] = {
186698,
},
["Rimozione Cristallo"] = {
186703,
},
["Benedetto da K'ara"] = {
186708,
},
["Pacchetto Piaga"] = {
186725,
204400,
},
["Ferite Esposte"] = {
186730,
197381,
},
["Forza Sartoria"] = {
186732,
},
["Tonaca di Fildiseta Artigianale"] = {
186738,
},
["Giudizio di Brandicenere"] = {
186742,
186743,
186744,
186753,
186759,
},
["Barile di Piaga Ardente"] = {
186745,
186746,
186747,
186748,
},
["Potenziamento Elementale"] = {
186756,
263487,
303320,
303322,
372665,
408678,
409188,
425867,
},
["Play Client-Side Scene: DH Camp Explosion"] = {
186760,
},
["Tonaca di Fildiseta Runica"] = {
186763,
},
["Bracciali di Fildiseta Runici"] = {
186764,
},
["Predominio ad Ashran - Ripetibile"] = {
186765,
186830,
190540,
190541,
},
["Holloway Event Tracking Aura"] = {
186769,
},
["Pozza delle Anime"] = {
186770,
},
["DH Camp Explosion (Event)"] = {
186771,
},
["Influenza Demoniaca"] = {
186772,
186774,
186891,
187696,
187783,
192174,
},
["Tornado Divino"] = {
186773,
186775,
1272324,
},
["Gorebound Spirit Cosmetics"] = {
186776,
},
["Render the Orc Crowd"] = {
186782,
},
["Sguardo Indebolente"] = {
186783,
186785,
},
["Forcecast - Summon Hawk (Holder of Giant Eyes)"] = {
186784,
},
["Eco del Gran Signore"] = {
186788,
186800,
186802,
186811,
186825,
186878,
186902,
},
["Missione di Uccisione ad Ashran"] = {
186789,
186806,
190536,
190537,
},
["Tonaca di Fildiseta Base"] = {
186799,
},
["Tonaca di Fildiseta Ricamata"] = {
186801,
},
["Borsa di Fildiseta Artigianale"] = {
186803,
},
["Benedizione di Draenor"] = {
186809,
},
["Cazzotto Doppio"] = {
186814,
324779,
324781,
351972,
351975,
},
["Target Filter Aura"] = {
186817,
},
["Raccolta d'Anime"] = {
186819,
186910,
186913,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
