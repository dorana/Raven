local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "itIT" then return end

local spells = {
["Conversazione"] = {
186822,
186823,
186824,
186832,
186834,
195173,
195174,
195180,
195190,
195192,
195193,
195194,
195195,
195196,
195198,
195199,
195200,
195201,
195202,
195203,
195204,
195205,
195206,
195207,
195210,
195211,
195229,
195261,
195262,
195274,
195275,
195276,
195277,
195278,
195280,
195281,
195414,
195466,
195469,
195496,
195522,
195524,
195563,
195565,
195569,
195629,
195788,
195887,
195889,
195890,
195891,
195892,
195946,
195951,
195952,
195953,
195954,
195955,
195956,
195957,
195958,
195960,
195961,
195963,
195964,
195965,
195966,
195967,
195968,
195969,
195971,
195972,
195973,
195976,
195977,
195979,
195980,
195981,
195982,
196109,
196110,
196112,
196113,
196119,
196124,
196139,
196140,
196141,
196165,
196377,
196378,
197402,
197580,
197583,
197592,
197658,
197659,
197660,
197661,
197662,
197663,
197664,
197668,
197675,
197837,
197838,
197840,
197841,
197842,
199066,
199068,
199069,
199070,
199071,
199072,
199073,
199074,
199076,
199077,
199078,
199079,
199080,
199211,
199218,
199222,
199225,
199244,
199320,
199321,
199322,
199323,
199493,
199628,
199634,
199636,
199647,
199648,
199669,
199729,
199730,
199731,
199732,
199733,
199924,
199925,
199926,
199927,
199928,
199929,
199930,
199931,
199933,
199934,
199936,
199937,
199938,
199939,
199940,
199941,
199943,
199945,
199946,
199947,
199949,
199950,
200118,
200119,
200120,
200121,
200123,
200124,
200125,
200130,
200131,
200132,
200133,
200140,
200142,
200233,
200234,
200235,
201650,
204941,
205328,
227746,
228496,
229494,
229671,
230012,
233529,
233992,
234447,
234448,
234692,
235835,
236620,
236625,
236785,
236787,
236789,
237193,
237212,
237213,
237697,
237698,
237699,
237700,
237958,
237959,
237960,
237961,
237962,
237963,
237964,
237965,
237966,
237967,
237968,
237969,
237970,
237971,
237972,
237973,
237975,
237977,
237978,
237979,
237980,
237981,
237982,
237983,
237984,
237985,
237986,
237987,
237988,
237989,
237990,
237991,
238010,
238011,
238487,
238488,
239064,
239065,
239074,
239075,
240021,
240024,
240044,
240049,
240053,
240056,
240057,
240058,
240060,
241439,
242336,
242337,
242338,
242339,
242340,
242342,
242349,
242354,
244889,
245043,
245116,
245117,
246987,
246988,
246990,
247822,
247823,
247824,
248282,
248283,
248284,
248285,
248286,
248287,
248431,
248432,
248433,
248434,
250129,
252491,
252492,
253637,
253638,
253811,
253812,
253835,
253836,
254520,
254522,
254524,
254525,
254526,
254527,
254528,
254529,
254530,
254531,
260423,
260429,
260435,
260436,
260437,
260438,
261408,
267698,
267708,
267709,
267710,
267711,
267712,
267713,
267714,
267715,
267716,
267717,
267718,
267719,
267720,
267721,
267722,
267723,
267724,
267726,
267727,
267728,
267729,
267730,
267731,
267732,
267733,
267734,
267735,
267736,
267737,
267738,
267739,
267740,
267741,
267742,
267743,
267744,
267745,
267746,
267747,
267748,
267749,
267750,
267751,
267752,
267753,
267754,
267755,
267756,
267757,
267767,
278238,
281693,
281697,
304050,
304052,
304053,
304054,
304057,
304058,
304059,
304060,
304061,
304069,
304071,
304072,
304073,
304078,
304080,
304082,
304084,
304085,
304090,
304091,
304092,
304920,
305624,
306156,
306188,
306205,
306231,
306438,
306550,
306555,
306780,
307035,
307820,
308254,
308255,
308256,
308440,
308465,
308564,
310680,
315251,
315354,
316819,
316876,
319488,
319489,
323082,
323083,
323084,
323085,
323086,
325071,
325287,
325998,
339592,
363492,
391860,
391861,
396546,
407832,
407835,
407929,
407931,
407940,
407944,
407948,
407950,
407952,
407953,
407954,
407956,
407959,
407960,
407962,
407963,
407966,
407967,
407968,
407969,
433220,
435027,
435036,
435037,
435038,
435039,
435040,
435042,
435043,
435045,
435046,
435047,
435048,
435049,
435050,
435051,
435052,
435053,
435054,
435056,
435057,
435058,
435059,
435060,
435061,
435062,
435063,
435064,
435065,
435066,
435067,
435068,
435069,
435070,
435071,
435072,
435073,
435074,
435075,
435076,
435077,
435078,
435079,
449846,
449870,
449872,
449972,
454221,
455677,
461362,
470432,
1216447,
1216448,
1250558,
1251302,
1251431,
1251460,
1251463,
1251468,
1251469,
1251471,
1251473,
1251483,
1251484,
1251485,
1251486,
1251487,
1251488,
1251489,
1251490,
1251491,
1251492,
1264967,
1266131,
1266132,
1266135,
1266137,
1266162,
1266166,
1266167,
1266171,
1266176,
1277753,
1286383,
1299936,
1307000,
},
["Protogronn Vilsangue del Gladiatore Primordiale"] = {
186828,
},
["Cosmetic - Fel Barrier"] = {
186831,
},
["Raffinatura Cristallo"] = {
186840,
},
["Globi di Fiamma"] = {
186841,
186843,
186845,
186848,
187159,
187160,
187162,
187164,
187883,
187884,
187885,
187886,
},
["Camuffamento da Sporoide"] = {
186842,
},
["Linea di Veleno"] = {
186844,
},
["Marchia Bersaglio"] = {
186849,
186851,
186852,
186858,
186860,
186867,
186868,
252103,
333543,
432171,
},
["Shellshocked"] = {
186850,
186862,
186869,
},
["Maledizione della Rovina Persistente"] = {
186861,
},
["Sottomissione Demone"] = {
186870,
},
["Evocazione: Assalto Folgorante"] = {
186871,
},
["Evocazione: Gelidanima"] = {
186886,
},
["Transizione Gelidanima"] = {
186888,
},
["Aura di Gelidanima"] = {
186892,
},
["Bradensbrook Arrival Conversation"] = {
186894,
},
["Spruzzo Vigoroso"] = {
186897,
},
["Voce del Re dei Lich"] = {
186904,
},
["Celerità Irrequieta"] = {
186907,
},
["Energia Periodica dell'Anima Corrotta"] = {
186908,
},
["Teletrasporto: Nexus"] = {
186909,
398516,
},
["Teletrasporto: Mannoroth"] = {
186911,
},
["Teletrasporto: Portale Oscuro"] = {
186912,
},
["Scarica di Vuoto"] = {
186914,
206965,
214425,
214426,
214486,
},
["Fune"] = {
186915,
191711,
363650,
363673,
363926,
377862,
378064,
},
["1% Credit"] = {
186916,
},
["Frammento di Gelidanima"] = {
186921,
},
["Teletrasporto: Costrutto"] = {
186922,
},
["Cosmetic - Void Beam"] = {
186924,
468961,
},
["Amministrare la Giustizia"] = {
186927,
},
["Grazia della Luce"] = {
186930,
216327,
216328,
249891,
250290,
295706,
},
["Invis"] = {
186932,
},
["Test Invisibility"] = {
186933,
},
["Udienza col Re"] = {
186935,
200023,
241199,
273061,
},
["Libertà di Brandicenere"] = {
186938,
186939,
186940,
},
["Giudizio del Gran Signore"] = {
186941,
231738,
231790,
383271,
383921,
449198,
},
["Protettore della Lama di Cenere"] = {
186944,
},
["Frost Death Knight - Dalaran Aura"] = {
186946,
},
["Docks Built Kill Credit"] = {
186948,
191501,
},
["Check if Docks are Already Built"] = {
186949,
191500,
},
["Assalto Malvagio"] = {
186950,
186979,
186993,
187969,
188180,
190605,
1223027,
1223029,
1223169,
},
["Esilio Fatuo"] = {
186952,
186961,
186978,
},
["Segmenti Mortali Fatui"] = {
186954,
190798,
190799,
190802,
},
["Grazia di Ashildir"] = {
186962,
187785,
},
["Forma di Sogno"] = {
186963,
189483,
},
["Vigore dell'Aspirante"] = {
186964,
},
["Saggezza dell'Aspirante"] = {
186965,
},
["P2 Transform"] = {
186966,
},
["Potenza dell'Aspirante"] = {
186972,
},
["Giudizio di Eyir"] = {
186973,
},
["Item - Priest T18 Shadow 2P Bonus"] = {
186980,
},
["Item - Priest T18 Shadow 4P Bonus"] = {
186981,
},
["Vilpugnali"] = {
186984,
},
["Vigore Sacro"] = {
186986,
186987,
215970,
},
["Ventaglio di Vilpugnali"] = {
186988,
186990,
186991,
186992,
},
["Morte per Freccia Avvelenata"] = {
186989,
},
["Esclusione"] = {
186995,
},
["Thisteleaf Sprite Capture Dragon"] = {
186996,
},
["Evocazione: Cattura di Sferzafoglie"] = {
186997,
},
["Queue for Maw of Nashal Horde"] = {
186998,
228560,
},
["Antinebbia Abbaglianti"] = {
187001,
},
["Squali Addestrati"] = {
187002,
},
["Attivazione Vilportale"] = {
187003,
187012,
190306,
},
["Attivazione Portale del Vuoto"] = {
187006,
187013,
190307,
},
["Face Target"] = {
187007,
},
["Maintain Summon Crowley"] = {
187009,
},
["Cancel Crowley Summon"] = {
187010,
},
["Esplosione d'Ossa"] = {
187021,
1287854,
},
["Sparizione Immagine"] = {
187024,
},
["Big Fel Add Summon Projectile"] = {
187033,
},
["Big Fel Add Summon"] = {
187036,
},
["Big Void Add Summon"] = {
187039,
},
["Big Void Add Summon Projectile"] = {
187040,
},
["Divora Vita"] = {
187047,
},
["Peso del Vuoto"] = {
187048,
187049,
},
["Marchio della Legione"] = {
187050,
187051,
188514,
190399,
211632,
250551,
1231981,
1234402,
1234403,
1234404,
1234405,
1234406,
},
["Tintura per Tessuto"] = {
187055,
187061,
},
["Tintura d'Ambra"] = {
187056,
},
["Dye Bunny Visual"] = {
187057,
187063,
},
["Imbottitura per Cappuccio di Fildiseta"] = {
187058,
},
["Copertura per Cappuccio di Fildiseta"] = {
187059,
},
["Cappuccio di Fildiseta Artigianale"] = {
187060,
},
["Tintura Verde Infusa di Zolfo"] = {
187062,
},
["Imbottitura per Bracciali di Fildiseta"] = {
187064,
},
["Copertura per Bracciali di Fildiseta"] = {
187065,
},
["Bracciali di Fildiseta Impeccabili"] = {
187066,
},
["Rasature"] = {
187067,
},
["Mythic Add Mana Periodic"] = {
187070,
},
["Item - LFR T18 Cloth DPS 2P Bonus"] = {
187075,
},
["Item - LFR T18 Cloth DPS 4P Bonus"] = {
187079,
},
["Teletrasporto: Azsuna"] = {
187087,
},
["TEST Undying Salvation TEST"] = {
187088,
},
["Aura di Purificazione"] = {
187089,
239814,
},
["Bladesquall Cosmetics"] = {
187097,
},
["Ombre Residue"] = {
187099,
187100,
187103,
},
["Focus Fatuo Distrutto"] = {
187102,
},
["Citadel Kill Credit via Player"] = {
187104,
},
["Clear Assault Base Tracking Quests"] = {
187109,
},
["Apparizione Araldo della Rovina Infernale"] = {
187111,
},
["Evocazione: Elementale dell'Acqua dell'Incubo"] = {
187116,
},
["Calderone Purificatore"] = {
187118,
},
["Teletrasporto: Totem del Fulmine"] = {
187119,
207954,
207955,
},
["Teletrasporto: Base di Totem del Fulmine"] = {
187120,
},
["Energie Primordiali"] = {
187122,
187123,
187130,
1223479,
1223491,
},
["Purificazione della Palude Morte"] = {
187125,
},
["Erezione Barriera"] = {
187128,
},
["Item - LFR T18 Cloth Healer 2P Bonus"] = {
187132,
},
["Item - LFR T18 Leather Caster DPS 2P Bonus"] = {
187133,
},
["Item - LFR T18 Leather Healer 2P Bonus"] = {
187134,
},
["Item - LFR T18 Leather Melee DPS 2P Bonus"] = {
187135,
},
["Item - LFR T18 Leather Tank 2P Bonus"] = {
187136,
},
["Item - LFR T18 Mail Agility 2P Bonus"] = {
187137,
},
["Item - LFR T18 Mail Caster 2P Bonus"] = {
187138,
},
["Item - LFR T18 Mail Healer 2P Bonus"] = {
187139,
},
["Item - LFR T18 Plate Healer 2P Bonus"] = {
187140,
},
["Item - LFR T18 Plate Melee 2P Bonus"] = {
187141,
},
["Item - LFR T18 Plate Tank 2P Bonus"] = {
187142,
},
["Item - LFR T18 Plate Tank 4P Bonus"] = {
187143,
},
["Vilbarricata"] = {
187145,
254342,
254356,
456193,
456204,
},
["Tomo dei Segreti"] = {
187146,
},
["Vilventi"] = {
187147,
193906,
193907,
193908,
193909,
193910,
216681,
},
["Artifact Class Shrine Teleport Storage Aura I"] = {
187149,
},
["Gioiello del Fuoco Infernale"] = {
187150,
187174,
},
["Item - LFR T18 Plate Melee 4P Bonus"] = {
187151,
},
["Mayor & Penelope Conversation"] = {
187152,
},
["Item - LFR T18 Plate Healer 4P Bonus"] = {
187155,
},
["Little Fel Add Summon"] = {
187156,
},
["Little Fel Add Summon Projectile"] = {
187157,
},
["Item - LFR T18 Mail Healer 4P Bonus"] = {
187158,
},
["Little Void Add Summon"] = {
187161,
},
["Little Void Add Summon Projectile"] = {
187163,
},
["Onore del Sangue"] = {
187175,
187177,
},
["Blood Honor: Heartbeat Ping"] = {
187176,
},
["Onore del Sangue: Riempito"] = {
187178,
},
["Demone Sanguinario"] = {
187179,
},
["Ritorno Demoniaco"] = {
187180,
187182,
189203,
},
["Luce di Argus / Alba Sorgente"] = {
187184,
},
["Luce di Argus"] = {
187185,
187186,
},
["Luce di Argus: Spenta"] = {
187187,
},
["Nebbia della Palude Morta"] = {
187189,
},
["Imposizione del Sacrificio"] = {
187190,
},
["Taglio Brutale"] = {
187191,
202028,
218613,
236973,
274252,
283720,
292625,
},
["Kill Credit - Cleansing the Fountain"] = {
187192,
},
["Force Cast - \"Cleansing the Fountains\" [WIP]"] = {
187193,
},
["Fendente Paralizzante"] = {
187194,
194584,
212755,
277479,
381519,
455865,
},
["Influenza Vile"] = {
187196,
},
["Alba Sorgente"] = {
187198,
187199,
},
["Alba Sorgente: Sorta"] = {
187200,
},
["Summon VFX - Cleansing the Fountain"] = {
187201,
},
["Protezione del Devoto"] = {
187202,
187215,
},
["Caos Soverchiante"] = {
187204,
187209,
},
["Dardo di Thorim"] = {
187207,
},
["Devout Protection: Heartbeat Ping"] = {
187211,
},
["Mente Impaziente"] = {
187213,
},
["Protezione del Devoto : Giurata"] = {
187214,
},
["Impazienza"] = {
187216,
},
["Summon Nathanos Taxi 1"] = {
187217,
},
["Aura di Gelidanima Finale"] = {
187222,
},
["Morso di Squalo Balena"] = {
187224,
297429,
},
["Modalità Viola"] = {
187225,
},
["Summon Invisible Player Vehicle"] = {
187227,
187280,
},
["Ucciso da una Lancia"] = {
187234,
300998,
301170,
304956,
},
["Magnetite"] = {
187235,
187273,
},
["Lodestone Cosmetics"] = {
187236,
187992,
},
["Test - Larry's Credit"] = {
187245,
},
["TEST Vision of Death"] = {
187246,
},
["Fermezza dell'Arcimago"] = {
187247,
},
["Risveglio d'Ametista"] = {
187251,
},
["Verga Esplosiva"] = {
187258,
},
["Obbligo di Aegwynn"] = {
187264,
},
["Luce dall'Alto"] = {
187267,
187268,
},
["Felblood Fountain - Impact"] = {
187270,
},
["Wicked Strike Test"] = {
187271,
},
["Sensibilità Eterea"] = {
187276,
},
["Evocazione: Theryssia"] = {
187279,
},
["Furia di Aegwynn"] = {
187287,
},
["Regola del Tre"] = {
187292,
215463,
264354,
264774,
},
["Evocazione: Oakin"] = {
187296,
},
["Jale Chioma Ricca è Vicina"] = {
187298,
},
["Baleno"] = {
187301,
},
["Raffica Torrenziale"] = {
187304,
330324,
},
["Esame"] = {
187307,
188183,
203396,
210122,
211629,
214263,
215521,
215523,
215525,
215527,
215528,
220937,
228020,
228933,
228936,
250855,
250856,
250857,
287354,
301174,
301187,
301196,
310825,
315877,
316350,
318049,
323998,
326164,
327321,
331103,
347872,
350708,
350710,
350711,
355104,
355105,
357027,
359092,
359453,
359463,
359623,
360397,
360398,
360399,
360400,
362434,
363545,
366136,
368022,
372812,
381332,
386618,
386644,
386796,
408850,
1214928,
1214936,
1229750,
1229753,
1233145,
1233358,
1233359,
1233486,
1233653,
1233864,
1235083,
1235089,
1235092,
1235094,
1260750,
1276908,
1276931,
1285657,
1287656,
1287765,
1287863,
1288527,
1289381,
1309816,
1309849,
},
["Energia Crepitante"] = {
187310,
224549,
246224,
321752,
391281,
391282,
1221071,
},
["Vigore dei Guardiani"] = {
187318,
},
["Ira di Aegwynn"] = {
187321,
},
["Get to High Ground - Resolve"] = {
187324,
211009,
},
["Nastro di Luce"] = {
187326,
187407,
187428,
},
["Teletrasporto: Cittadella del Fuoco Infernale"] = {
187328,
},
["Teletrasporto: Giungla di Tanaan (Alleanza)"] = {
187329,
},
["Teletrasporto: Giungla di Tanaan (Orda)"] = {
187330,
},
["Kaboom"] = {
187331,
187333,
424907,
},
["Flusso Protonico"] = {
187334,
187422,
},
["Cremazione Illusoria"] = {
187344,
},
["Summon -  Ashildir - Quest Defeat Gatekeeper"] = {
187345,
},
["Combo di Guisarma Potenziata"] = {
187347,
},
["Potere di Brandicenere"] = {
187348,
187350,
192716,
192717,
192718,
192719,
192720,
192721,
},
["Manto dello Spirito"] = {
187349,
},
["Calcio al Fungo Sferzafoglie"] = {
187351,
},
["Segnalazione Cannoni"] = {
187352,
187353,
187354,
},
["Immagine Mistica"] = {
187356,
187358,
},
["Summon Cannon Bunnies"] = {
187357,
187419,
187476,
},
["Summon - Storm Dragon - \"Defeat the Gatekeeper:Awaken the Gatekeeper\""] = {
187360,
},
["Cannon Bunny Fire"] = {
187361,
187415,
187472,
},
["Cosmetic - Fel Barrier Explosion"] = {
187362,
},
["Visual - Storm Dragon Breath"] = {
187363,
},
["Summon Left Cannon Bunny"] = {
187366,
187416,
187473,
},
["Summon Right Cannon Bunny"] = {
187367,
187417,
187474,
},
["Summon Center Cannon Bunny"] = {
187368,
187418,
187475,
},
["Door Opener Test"] = {
187369,
},
["Squarcio Instabile"] = {
187370,
219290,
387979,
387983,
},
["Kill Credit: Chief Lasa Skyhorn"] = {
187371,
},
["Kill Credit: Chief Ragebull Bloodtotem"] = {
187373,
},
["Kill Credit: Chief Molan Rivermane"] = {
187374,
},
["Sporofago Luminoso"] = {
187376,
},
["Odyn's Horn - \"Defeat the Gatekeeper:Awaken the Gatekeeper\""] = {
187378,
},
["The Invasion Begins: Quest Accept"] = {
187379,
},
["The Invasion Begins: Summon Wrath Warrior"] = {
187382,
},
["Alaspora Polveroso"] = {
187383,
},
["Cucciolo di Spinarossa"] = {
187384,
},
["Raffica del Caos"] = {
187385,
187394,
187412,
387984,
387985,
387986,
1230298,
},
["Evocazione: Squartavento"] = {
187387,
},
["Lancio Rampino"] = {
187388,
187390,
187391,
194137,
},
["Attack Structure"] = {
187389,
},
["Portale del Vilrazziatore"] = {
187392,
},
["Fire Bunny Effect"] = {
187397,
},
["Osso Indistruttibile"] = {
187399,
},
["Energie dell'Anima"] = {
187400,
187402,
188452,
},
["Bradensbrook - Dead Falcon Conversation"] = {
187401,
},
["6.2 - Tanaan Invasion - Boat Scene - A - Play Scene Leaving"] = {
187403,
},
["Visual"] = {
187404,
200882,
331034,
341569,
341939,
341942,
341964,
345131,
345264,
345678,
347559,
349330,
350437,
353076,
354329,
354640,
354679,
354683,
354728,
354729,
354730,
359929,
361486,
361575,
361623,
369907,
369917,
369962,
369963,
369978,
370269,
370331,
370446,
370569,
370869,
371101,
371291,
371734,
371933,
372000,
373591,
376874,
377054,
377055,
377059,
382611,
384198,
384378,
384403,
384674,
384675,
384678,
384680,
385038,
385044,
385045,
385133,
385138,
385140,
385144,
385146,
385148,
385155,
385160,
385163,
385164,
385198,
385199,
385200,
385202,
385203,
385204,
385205,
385206,
385208,
385209,
385246,
385247,
385248,
385249,
385250,
385251,
385252,
385254,
385255,
385257,
393888,
393890,
393906,
393918,
393929,
393932,
393934,
393936,
397366,
403244,
403245,
403246,
403247,
403248,
403249,
403250,
403251,
404995,
405008,
405009,
405010,
405011,
405012,
405013,
405014,
405909,
420620,
425969,
425971,
425972,
425975,
425977,
425978,
425982,
425983,
436657,
443004,
448990,
453931,
453935,
454220,
454282,
454288,
1219737,
1238039,
1238041,
1238043,
1238044,
1238083,
1238172,
1238854,
1239096,
1240234,
1286823,
1291361,
1300798,
1302773,
1302827,
1302832,
1302837,
1302864,
1302877,
1302883,
1302886,
1302896,
1302973,
1303045,
1304388,
1305911,
1306016,
1306019,
1306020,
1306021,
1306023,
1306026,
1306047,
1306051,
1306053,
1306054,
1306057,
1306971,
1307028,
1307031,
1307033,
1307200,
1307201,
1307203,
1307206,
1307214,
1307215,
1307216,
1307218,
1307270,
1307512,
1307513,
1307584,
1308354,
1308617,
1308618,
1308619,
1308622,
1308623,
1308626,
1308628,
1308629,
1308942,
1308943,
1308994,
1308996,
1308997,
1308999,
1309004,
1309019,
1309731,
1309732,
1309733,
1309735,
1309751,
1309778,
1309779,
1309780,
1309781,
1309783,
1310207,
1312207,
1312218,
1316858,
1316860,
1316861,
1316862,
1316863,
1316924,
1316925,
1316929,
1316930,
1317182,
},
["Evocazione: Dargrul"] = {
187405,
},
["Richiamo di Corona di Ghiaccio"] = {
187409,
},
["Balzo Gigantesco"] = {
187411,
187414,
},
["Begin Tanaan Invasion 2"] = {
187413,
},
["Impatto del Razziatore"] = {
187420,
187421,
},
["Dissoluzione Grifone"] = {
187423,
187424,
},
["Combattimento tra Cani"] = {
187425,
},
["Potere Corrotto"] = {
187427,
},
["Corno di Hrydshal"] = {
187429,
},
["Item - LFR T18 Cloth Healer 4P Bonus"] = {
187430,
},
["Impeto degli Sferzafoglie"] = {
187432,
},
["Item - LFR T18 Leather Caster DPS 4P Bonus"] = {
187435,
},
["Vilcaos"] = {
187436,
},
["Throw Nightmare Bomb Aura"] = {
187437,
},
["Reverse Cast Summon Nyandra"] = {
187438,
},
["Immagine di Aegwynn"] = {
187443,
},
["Potere dell'Artefatto con Slot"] = {
187446,
187447,
191787,
191790,
},
["Teschio del Capo Pazzo"] = {
187451,
},
["Eco di Aegwynn"] = {
187452,
},
["Rovina Suprema"] = {
187466,
187471,
},
["Evocazione: Drago Rocciascura"] = {
187467,
},
["Portale del Carnefice"] = {
187478,
},
["6.2 - Tanaan Invasion - Boat Scene - H - Play Scene"] = {
187479,
},
["Portale dell'Anima"] = {
187480,
241646,
},
["Smarrimento Anima"] = {
187481,
},
["Sfondamento Cranio"] = {
187486,
},
["Calcio al Fungo"] = {
187487,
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
["Arco Carico"] = {
187510,
},
["XP"] = {
187511,
187512,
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
187531,
205071,
205079,
205083,
205085,
205086,
205087,
205176,
205253,
205257,
205457,
216767,
256799,
256800,
317965,
317966,
317967,
317968,
317969,
317970,
317973,
317974,
317975,
318013,
318014,
318039,
318040,
319244,
319246,
319247,
},
["Guardiano del Nido Corrotto"] = {
187532,
},
["Salute Condivisa tra Veicolo e Guidatore"] = {
187533,
},
["6.2 Pet Battles - Pet Supplies (Fel-Touched)"] = {
187534,
},
["Forma di Scoiattolo Meccanico"] = {
187542,
},
["Prossima Vittima"] = {
187549,
187739,
188013,
188014,
},
["Cucciolo di Pervinca"] = {
187555,
},
["Sprezzante"] = {
187556,
1232506,
},
["Black Hole Beam Visual"] = {
187557,
},
["Ripristino Stabilità"] = {
187566,
187568,
187569,
187570,
187571,
187572,
187573,
187574,
187575,
187576,
187577,
187578,
187579,
187580,
187581,
187582,
187583,
187584,
188595,
188596,
188597,
188598,
188599,
188601,
188602,
188603,
188604,
},
["Pietra Evolutiva Viltoccata"] = {
187567,
},
["Raccolta Campione di Aura"] = {
187597,
187662,
},
["Item - LFR T18 Leather Healer 4P Bonus"] = {
187604,
},
["Maalus"] = {
187605,
187615,
187620,
187623,
187626,
187806,
},
["Nithramus"] = {
187607,
187611,
187616,
187625,
},
["Thorasus"] = {
187608,
187614,
187619,
187624,
},
["Sanctus"] = {
187609,
187613,
187617,
187720,
187808,
},
["Etheralus"] = {
187610,
187612,
187618,
187805,
187807,
},
["Gioco dei Totem"] = {
187627,
},
["Influenza Totemica"] = {
187628,
},
["Viltiro"] = {
187630,
},
["Fauci di Vilfuoco"] = {
187631,
},
["Rovina Esplosiva"] = {
187632,
},
["Taladite del Colpo Critico Immacolata"] = {
187634,
187750,
},
["Taladite della Celerità Immacolata"] = {
187635,
187637,
187754,
187756,
},
["Taladite della Maestria Immacolata"] = {
187636,
187755,
},
["Taladite della Versatilità Immacolata"] = {
187639,
},
["Taladite della Tempra Immacolata"] = {
187640,
187757,
},
["Creazione Illusione"] = {
187643,
187644,
187669,
187670,
187672,
187674,
},
["Balzo Sanguinario"] = {
187645,
187647,
211845,
211846,
},
["Vilguarigione"] = {
187649,
},
["Fendente di Vilfiamma"] = {
187653,
},
["Bomb Collected Credit"] = {
187657,
},
["Runa Esplosiva Potenziata"] = {
187658,
},
["Apexis Crystal Credit"] = {
187666,
},
["Concentrazione del Fuoco"] = {
187673,
},
["Bocciolo Perfetto"] = {
187676,
},
["Ascesa di Aegwynn"] = {
187677,
187680,
210847,
},
["Evocazione: Costrutto Tagliagemme"] = {
187679,
},
["Vilpetalo"] = {
187681,
},
["Cassa di Vilfuoco"] = {
187682,
187683,
187692,
187721,
187722,
},
["Sylvanas Talk 01"] = {
187684,
},
["Item - LFR T18 Mail Agility 4P Bonus"] = {
187688,
},
["Runa Rimossa"] = {
187693,
},
["Radiosità Incontrollata"] = {
187694,
},
["Museruola"] = {
187707,
282220,
},
["Scorticatura"] = {
187708,
197924,
205435,
220913,
231006,
270544,
285681,
},
["NLC Fight Pacing Tester"] = {
187712,
},
["Maledizione delle Arpie"] = {
187713,
},
["Sete Febbricitante"] = {
187715,
},
["DH_Template_WeaponAndGlobal"] = {
187723,
},
["Adescamento"] = {
187725,
},
["Fascino"] = {
187726,
},
["Evocazione: Valkyra"] = {
187735,
},
["Sylvanas Talk 02"] = {
187736,
},
["Vincolo di Eyir"] = {
187740,
},
["Fiamma Caotica"] = {
187741,
187773,
},
["Evocazione: Val'kyr Oscura"] = {
187746,
187747,
},
["Braciere del Risveglio"] = {
187748,
187759,
187761,
},
["Trash Event Visual"] = {
187752,
},
["Trash Event Stalker Grow"] = {
187758,
},
["Respinto"] = {
187762,
},
["Rilascio Candela"] = {
187765,
},
["Visioni d'Incubo"] = {
187767,
218533,
218534,
218543,
218546,
},
["Evocazione: Fantasma Vrykul"] = {
187771,
},
["I am a Thunderlord Spear"] = {
187772,
},
["A Hunter at Heart: Quest Complete"] = {
187774,
},
["Missile del Tormento"] = {
187775,
352632,
353045,
},
["Item - LFR T18 Mail Caster 4P Bonus"] = {
187778,
},
["_JKL Guardian Death Bug"] = {
187779,
},
["Convinzione dell'Aspirante"] = {
187780,
},
["Evocazione: Veicolo di Scorta"] = {
187781,
},
["Cancel Aura - Area Trigger Cosmetics"] = {
187784,
},
["Neutral to Kurenai"] = {
187786,
},
["Guarnigione: Cantiere Navale, Livello 2"] = {
187787,
},
["Guarnigione: Cantiere Navale, Livello 3"] = {
187788,
},
["Nova di Fuocogelo"] = {
187789,
},
["Raggio della Prigione"] = {
187790,
187796,
},
["Scongelamento Catapulte"] = {
187794,
},
["Event - Start Amulet Fight"] = {
187795,
},
["Event - End Amulet Fight"] = {
187799,
},
["Jump to Prot Scenario"] = {
187803,
191216,
},
["Visuale Scelta"] = {
187804,
225330,
},
["Carica Furente"] = {
187814,
187815,
},
["Corda di Catena Arrotolata"] = {
187817,
},
["Catena Stretta"] = {
187818,
},
["Rottura Vaso del Pozzo Lunare"] = {
187820,
},
["Scene: Demon Scout at Tomb"] = {
187822,
187823,
},
["Tregua"] = {
187825,
234193,
355459,
},
["Benedizione di Ashildir"] = {
187826,
},
["Evocazione: Ashildir"] = {
187829,
187830,
187831,
187832,
187858,
192298,
192470,
},
["Xhul'horac Spawn Visual"] = {
187836,
},
["Summon Nathanos Taxi 2"] = {
187838,
},
["Summon Levitate Bunny"] = {
187860,
192666,
192667,
228702,
},
["Shared Fate - Clear Auras"] = {
187861,
},
["Item - LFR T18 Leather Tank 4P Bonus"] = {
187862,
},
["Item - LFR T18 Leather Melee DPS 4P Bonus"] = {
187863,
},
["Item - Death Knight T18 Unholy 2P Bonus"] = {
187865,
},
["Item - Death Knight T18 Unholy 4P Bonus"] = {
187866,
},
["Summon Nathanos Taxi 3"] = {
187867,
},
["Item - Death Knight T18 Frost 2P Bonus"] = {
187868,
},
["Taxi Path Cosmetics"] = {
187869,
},
["Item - Death Knight T18 Frost 4P Bonus"] = {
187870,
},
["Item - Death Knight T18 Blood 2P Bonus"] = {
187872,
},
["Item - Death Knight T18 Blood 4P Bonus"] = {
187873,
},
["Item - Druid T18 Balance 2P Bonus"] = {
187875,
},
["Item - Druid T18 Balance 4P Bonus"] = {
187877,
},
["Shadow Beam Cosmetic 2"] = {
187882,
},
["Dardo Abbagliante"] = {
187892,
432989,
},
["Risveglio Gelido"] = {
187894,
201142,
},
["Collasso Catastrofico"] = {
187896,
187897,
337336,
337337,
},
["Verga Abbagliante"] = {
187935,
188095,
},
["Vault Phase Prereq"] = {
187962,
},
["Cosmetic Shoot"] = {
187966,
},
["Despawn Visual"] = {
187968,
201956,
},
["Mostruosità Folle"] = {
187970,
187981,
},
["Kill Credit: Spiritwalker Ebonhorn"] = {
187971,
},
["Abbagliato"] = {
187973,
187982,
321192,
364863,
401905,
403202,
1271299,
},
["Punteggio Verga Abbagliante"] = {
187974,
},
["Ready to Forge Credit"] = {
187977,
},
["Seek the Fragments - Abandon Cleanup"] = {
187978,
},
["Dimensione Verga Abbagliante"] = {
187980,
},
["Magnetite Carica"] = {
187985,
187987,
187988,
280633,
280634,
404669,
},
["Portale del Distruttore"] = {
187993,
},
["Distruzione Candela"] = {
188001,
},
["Urlo Brutale"] = {
188004,
188012,
240632,
395685,
},
["Aura della Candela dell'Incubo"] = {
188005,
},
["Rimbalzo Arcano"] = {
188006,
196028,
210817,
371666,
1223800,
1223801,
},
["Summon Nathanos Taxi 4"] = {
188007,
},
["Esplosione del Guardiano delle Pietre Runiche"] = {
188009,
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
188151,
188152,
188153,
188155,
188178,
188227,
188307,
188308,
188309,
188854,
188856,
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
188414,
188416,
},
["Icecrown - Mograine Ping"] = {
188022,
},
["Pozione del Passo Celeste"] = {
188024,
188319,
188320,
188321,
},
["Cosmetic - Demon Cart"] = {
188025,
},
["Pietra Alchemica Infernale"] = {
188026,
188322,
188323,
188324,
237235,
},
["Pozione della Grazia Letale"] = {
188027,
188325,
188326,
188327,
208646,
208653,
},
["Pozione della Vecchia Guerra"] = {
188028,
188328,
188329,
188330,
233150,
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
["Cosmetic Dressing - Havi"] = {
188032,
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
188115,
188349,
188350,
188351,
},
["Evocazione: Taldath"] = {
188037,
189977,
},
["Luce di Stelle"] = {
188038,
},
["Vaso Putrido"] = {
188039,
188040,
223799,
},
["Benedizione di Sottoluce"] = {
188042,
188051,
201948,
},
["Inzuppato nell'Acqualuna"] = {
188044,
},
["Missile Fatato"] = {
188046,
},
["Atterramento Drago"] = {
188047,
},
["Demon Interrogation: Master Aura"] = {
188049,
},
["Evocazione: Scena degli Spuntoni"] = {
188050,
},
["Send Trial Start Event"] = {
188052,
},
["Generic Quest Zone-Specific 23 Invisibility"] = {
188055,
},
["Sferzata Ustionante"] = {
188059,
188060,
188076,
188100,
189981,
190006,
190007,
190013,
190301,
},
["Tempesta del Caos Consentita"] = {
188062,
},
["Bagnato nell'Acqualuna"] = {
188066,
},
["Conquista degli Armamenti"] = {
188067,
188068,
188074,
},
["Vildistruzione"] = {
188072,
204452,
204453,
204876,
204878,
220501,
},
["Sfogo Dimensionale"] = {
188073,
},
["Raccolta Midollo"] = {
188077,
},
["Mano Ghermitrice"] = {
188078,
188082,
188088,
229022,
229023,
236751,
},
["Alaluna Fatato"] = {
188083,
},
["Squalo Abbandonato"] = {
188084,
188094,
188096,
},
["Tessinferno"] = {
188085,
188087,
},
["Benedizione Fatata"] = {
188086,
313053,
},
["Grazia Letale"] = {
188091,
},
["Vilassalto Potenziato"] = {
188092,
418464,
},
["Impatto Balzo dello Scudo"] = {
188093,
},
["Balzo dello Scudo"] = {
188097,
188098,
},
["Ferite Fatali"] = {
188099,
287672,
},
["Esplosione Naturale"] = {
188102,
},
["Esplosione Localizzata"] = {
188104,
188106,
},
["Cosmetic - Wyrmtongue Pack Visual"] = {
188107,
},
["Forgia Empia"] = {
188108,
},
["Mistero Dimensionale"] = {
188109,
},
["Cimitero di Crinocorvo"] = {
188110,
},
["Send Demon Boss Spawn Shout Event"] = {
188111,
},
["Tonico dello Spirito"] = {
188116,
},
["Tyrande Soffiabrezza"] = {
188117,
},
["Demon Interrogation: Result 1"] = {
188118,
},
["Demon Interrogation: Result 2"] = {
188119,
},
["Demon Interrogation: Result 3"] = {
188120,
},
["Termine Scena"] = {
188121,
239499,
},
["Demon Interrogation: Result 4"] = {
188122,
},
["Fiamme dei Caduti"] = {
188154,
188161,
188167,
188170,
188171,
},
["Sferzata Ustionante Bloccata"] = {
188157,
},
["Calcio del Mulo"] = {
188165,
188166,
},
["Brace Improvvisa"] = {
188168,
},
["Schegge Taglienti"] = {
188169,
188207,
197920,
209718,
},
["Luce Personale"] = {
188172,
188175,
},
["Interazione Signore del Terrore Sanguinante"] = {
188174,
},
["Dominio della Volontà"] = {
188177,
365153,
},
["Barra della Tempesta"] = {
188179,
},
["Sylvanas Talk 03"] = {
188184,
},
["Controllo in Riduzione della Tempesta"] = {
188186,
},
["Potenza della Tempesta Ridotta"] = {
188187,
},
["Potenza della Tempesta Aumentata"] = {
188188,
},
["Item - Hunter T18 Marksmanship 2P Bonus"] = {
188190,
},
["Item - Hunter T18 Marksmanship 4P Bonus"] = {
188191,
},
["Clue 3"] = {
188193,
228939,
},
["Sedia a Fungo Luminoso"] = {
188194,
},
["Clue 3: Kill Credit"] = {
188195,
},
["Collision Area Trigger"] = {
188197,
200116,
200126,
},
["Item - Hunter T18 Survival 2P Bonus"] = {
188198,
},
["Item - Hunter T18 Survival 4P Bonus"] = {
188199,
},
["Item - Hunter T18 Beast Mastery 2P Bonus"] = {
188200,
},
["Item - Hunter T18 Beast Mastery 4P Bonus"] = {
188201,
},
["Security Panel Credit"] = {
188203,
},
["Midollo Raccolto"] = {
188209,
},
["Vilcauterizzazione"] = {
188213,
},
["Folgore della Tempesta"] = {
188214,
260008,
381530,
396206,
1246210,
1262602,
1278253,
},
["Jaina Marefiero"] = {
188217,
283992,
},
["Lancio Midollo"] = {
188218,
188219,
},
["Lancio Cassa Esplosiva"] = {
188221,
},
["_JKL Mushroom Test"] = {
188222,
},
["Impatto Cassa Esplosiva"] = {
188223,
},
["Raggio di Lava Vile"] = {
188225,
205118,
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
["Vilresiduo"] = {
188231,
221676,
221680,
1214079,
},
["Spada della Verità"] = {
188232,
188233,
188377,
},
["Mild Spotlight"] = {
188234,
},
["Spaccottino"] = {
188235,
},
["Mod Scale 125%"] = {
188236,
},
["Canalizzazione Vilraggio"] = {
188237,
},
["Piccolo Elmo da Cavaliere"] = {
188239,
},
["Piccolo Cappello da Pirata"] = {
188241,
},
["Launch The Warglaives of Kil'Jaeden Scenario"] = {
188242,
},
["Diablo Cheer"] = {
188243,
},
["Distruzione del Fuoco Infernale"] = {
188248,
},
["Seguace: Altruis il Sofferente"] = {
188249,
203875,
},
["Munizioni di Riserva"] = {
188250,
},
["Radar Aereo Automatico"] = {
188251,
},
["Caldaia Potenziata"] = {
188252,
192039,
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
377105,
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
["Assalto in Carica"] = {
188269,
},
["Stridio Amaro"] = {
188270,
},
["USed for Fel Rangari Anaara so She Doesn't Re-sTealth"] = {
188274,
},
["Tiro Spettrale"] = {
188279,
},
["Sylvanas Ventolesto"] = {
188280,
},
["Cura della Sacerdotessa"] = {
188285,
1307233,
},
["Principe Arthas Menethil"] = {
188289,
},
["Affondo Etereo"] = {
188291,
},
["Fuocobomba Rinforzata"] = {
188293,
188294,
},
["Germoglio delle Paludi Morto"] = {
188295,
},
["Richiamo di Squartaventi"] = {
188296,
},
["Skaggl Potabile"] = {
188316,
188317,
188318,
},
["Rotwood Beam"] = {
188354,
},
["[UNUSED]Dark Revelations: Summon Stellagosa Ride"] = {
188357,
},
["Bersaglio di Vilcauterizzazione"] = {
188359,
},
["Aura d'Ombra"] = {
188360,
247836,
351470,
},
["Create Shipment - Shipyard - Transport - Both - Tutorial"] = {
188361,
},
["Congedo"] = {
188362,
207723,
215641,
223766,
223815,
223868,
226801,
235317,
344016,
1244485,
1244486,
1244491,
1244492,
},
["Shhhhhh..."] = {
188363,
},
["Trappola di Scorie"] = {
188364,
188367,
188373,
188376,
},
["Fuoco d'Ombra"] = {
188366,
},
["Energizzazione della Tempesta"] = {
188372,
374780,
},
["Discorso di Durotan"] = {
188374,
},
["Controllo in Aumento della Tempesta"] = {
188379,
},
["Aura della Verità"] = {
188381,
},
["Discorso di Maladaar"] = {
188382,
},
["Pozza della Verità"] = {
188383,
},
["Evocazione: Altruis il Sofferente"] = {
188388,
188415,
222927,
},
["Palla"] = {
188390,
393253,
},
["Evocazione: Nethrandamus"] = {
188392,
188420,
188459,
188525,
188707,
188717,
188824,
},
["Furia Stravolta"] = {
188394,
188396,
188399,
},
["Vilfiamma del Fuoco da Campo"] = {
188401,
188409,
},
["Launch The Blades of the Fallen Prince Scenario"] = {
188406,
},
["Provocazione Signora dello Scudo"] = {
188407,
},
["Evocazione: Ologramma di Crinocorvo"] = {
188412,
},
["Cavalcatura Grifone d'Assalto"] = {
188417,
},
["Evocazione: Altruis"] = {
188418,
188419,
188458,
188460,
188472,
188522,
188710,
188825,
222350,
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
["Liberazione Aquila"] = {
188432,
},
["Buco del Vortice d'Ombra"] = {
188433,
},
["Aquila Intrappolata"] = {
188434,
},
["Allari the Souleater: Scythe of Souls Beam"] = {
188437,
},
["Squarcio della Realtà"] = {
188441,
217458,
217719,
217723,
244016,
245628,
261417,
261421,
261431,
274849,
274904,
274916,
274918,
308995,
311830,
315765,
315766,
426131,
426133,
426136,
1291303,
1291423,
},
["Bevuta col Fucile"] = {
188442,
},
["Pinza Massiccia"] = {
188446,
},
["Calcio alla Carpa"] = {
188447,
196798,
296563,
},
["Viltocco Fiammeggiante"] = {
188448,
188450,
},
["Detonazione Infernale"] = {
188449,
202661,
215354,
233900,
239330,
394426,
438447,
},
["Nether Controller"] = {
188451,
},
["Distrazione Svolazzante"] = {
188453,
275769,
340674,
},
["11° Anniversario di WoW"] = {
188454,
},
["Carapace con Punte"] = {
188456,
},
["Fragment Death"] = {
188457,
},
["Liberazione Prigioniero 3"] = {
188463,
},
["Creature: Epic Flight Form (NE)"] = {
188464,
235571,
},
["Spruzzatore per Insetti"] = {
188465,
188466,
190419,
190420,
204484,
},
["Potere della Luna di Sangue"] = {
188467,
},
["Nether Control Ping"] = {
188468,
},
["Tempesta di Spine"] = {
188470,
188471,
},
["Play Client-Side Scene: 7.0 Camera Test"] = {
188473,
189230,
},
["Vilinfezione"] = {
188479,
188482,
188483,
},
["Evocazione: Vermi Nemici"] = {
188481,
188487,
190421,
},
["Vilinfermità"] = {
188484,
},
["Vilcanalizzazione"] = {
188485,
195898,
196368,
213626,
214820,
215282,
228243,
229992,
230001,
230860,
232325,
232501,
233324,
233436,
233446,
234145,
234149,
234798,
234859,
236484,
237587,
237692,
237706,
237888,
240638,
241024,
242061,
242679,
243513,
244481,
245270,
245915,
247596,
248541,
249157,
249172,
249179,
251154,
253390,
255246,
418037,
468600,
},
["Vilesplosione Pesante"] = {
188488,
},
["Cantilena della Furia"] = {
188489,
188491,
389275,
389276,
},
["Rigurgito Rancido"] = {
188492,
188493,
188494,
205549,
205609,
},
["Summon Invasion Bat Taxi"] = {
188497,
188540,
},
["Vista Spettrale"] = {
188501,
199461,
199490,
202688,
215725,
220239,
220243,
233028,
284884,
320379,
1251417,
1251707,
1268900,
},
["Evocazione: Allari"] = {
188502,
188518,
188688,
188689,
188708,
188814,
189978,
189979,
189980,
},
["Vilcinghiale"] = {
188507,
},
["Dispel Jarod Summon Aura"] = {
188509,
232600,
},
["Frantumazione di Graggra"] = {
188510,
188511,
188516,
},
["Morbo Esplosivo"] = {
188515,
188574,
},
["Vilpoltiglia"] = {
188517,
188520,
234619,
},
["Bagliore Raggelante"] = {
188519,
},
["Totem del Terremoto Passivo"] = {
188524,
},
["Evocazione: Illidari"] = {
188527,
188528,
188529,
188690,
188691,
224838,
},
["Kick Carp Kill Credit"] = {
188532,
296564,
},
["Hexing Harpies: Hexbag Explosion"] = {
188535,
},
["Meeting With the Queen: Ritual Complete"] = {
188539,
},
["NPC Smasher"] = {
188549,
},
["Cosmetic - Fel Fire Channel Omni [Allow While Invisible]"] = {
188553,
},
["Eredar Summoner: Fel Channel Omni"] = {
188560,
},
["Prigione dell'Anima"] = {
188567,
188568,
188573,
188609,
188873,
193125,
193166,
241207,
241208,
},
["Black Rook Micro Boss Health Dummy 01"] = {
188569,
},
["Capovolgimento!"] = {
188570,
},
["Follia Scatenata"] = {
188571,
188578,
188605,
188612,
188619,
},
["Black Rook Micro Boss Fight Dummy"] = {
188572,
},
["NPC Threat Passive Effect"] = {
188581,
},
["NPC Threat Passive"] = {
188582,
},
["Evocazione: Jale Chioma Ricca"] = {
188583,
},
["Bruciapelle"] = {
188587,
},
["Elementale del Fuoco"] = {
188592,
198067,
263819,
},
["Zan Mannoroth Spire"] = {
188611,
},
["Protezione Bersaglio"] = {
188617,
},
["Nascita Visione dell'Incubo"] = {
188620,
},
["Corruzione della Selva"] = {
188622,
},
["Velhari"] = {
188623,
},
["Taglio Pesante"] = {
188625,
189869,
257287,
257288,
257289,
257292,
279760,
279761,
279762,
279763,
1213140,
1213141,
},
["Black Rook Micro Boss Fight Conversation 02"] = {
188628,
},
["Black Rook Micro Boss Fight Conversation 03"] = {
188631,
},
["Robustezza"] = {
188632,
194286,
201259,
},
["Addestramento allo Scudo Vrykul"] = {
188635,
},
["Spaccare le Ossa"] = {
188639,
},
["Forza dell'Aspetto della Terra"] = {
188647,
},
["Impeto di Fuoco del Totem della Tempesta"] = {
188650,
188653,
},
["Voce Tonante"] = {
188651,
},
["Ossessione Periodica"] = {
188654,
},
["Ritrovamento Maiev"] = {
188657,
188684,
},
["Before We're Overrun: Brood Queen Tyranna's Teleport"] = {
188658,
},
["Seguace: Allari la Mangiatrice d'Anime"] = {
188659,
},
["6.2 - Tanaan Invasion - Boat Scene - Taxi"] = {
188661,
},
["Fame Eterna"] = {
188666,
208985,
216758,
270212,
270361,
287662,
287664,
287665,
287668,
287669,
287674,
297255,
297294,
297302,
337381,
362576,
362581,
362582,
1268903,
1303124,
},
["Spazzata del Tormento"] = {
188671,
205595,
224649,
},
["Piastre Riflettenti"] = {
188672,
203234,
},
["Tormento dell'Incubo"] = {
188673,
189958,
189960,
189966,
189967,
189975,
226227,
},
["Acqua Selvaggia"] = {
188674,
},
["Distillato Elementale"] = {
188676,
},
["Generic - 1s Fade In"] = {
188678,
},
["Tenacia Inarrestabile"] = {
188692,
},
["Vilscarica Apocalittica"] = {
188693,
188703,
190651,
},
["Eye On the Prize: Doomguard Eradicator's Soul"] = {
188695,
},
["Muschio di Pipistrello"] = {
188696,
},
["Ombre Letali"] = {
188700,
340092,
341202,
350964,
},
["Piccolo Tauren Galleggiante"] = {
188702,
},
["Evocazione: Protettore Erbe di Tanaan"] = {
188705,
},
["Forcecast Summon Tanaan Herb Protector"] = {
188706,
},
["6.2 - Tanaan Invasion - Boat Scene - A - Play Scene Arriving"] = {
188712,
},
["Guardia del Corpo di Miccianera"] = {
188713,
188716,
},
["Evocazione: Addie"] = {
188720,
194936,
194964,
194977,
},
["Addie è Vicina"] = {
188723,
194937,
194963,
194978,
},
["Carpa"] = {
188729,
188740,
281597,
304618,
},
["Razzi Spericolati"] = {
188732,
188733,
460587,
},
["Meccanotuta"] = {
188739,
},
["Tesori di Alto Monte"] = {
188741,
},
["Carp Dummy Aura"] = {
188742,
},
["Test Black Out Screen"] = {
188743,
},
["Cosmetic - Structure Explosion"] = {
188744,
216994,
},
["Bombe Pazze"] = {
188747,
188765,
},
["Carp Area Check"] = {
188748,
262756,
},
["Cosmetic - Citadel Explosion Missiles"] = {
188751,
},
["Essenza di Zanzil Distillata"] = {
188755,
188756,
},
["Cosmetic - Structure Explosion Nova"] = {
188760,
},
["Tracciamento Insanguinato"] = {
188767,
},
["Dardo della Tempesta di Fulmini"] = {
188768,
},
["Presa Candela"] = {
188769,
},
["Bonus di Tanaan"] = {
188772,
},
["Sub-Bomba Sommersa"] = {
188773,
188777,
},
["Vigore dei Vrykul"] = {
188778,
188783,
189041,
189046,
},
["Premonizione"] = {
188779,
428924,
443056,
450796,
},
["Effetto Visuale Eyir"] = {
188780,
},
["P4 Skybox"] = {
188781,
},
["Evocazione: Inseguitori Gargoyle"] = {
188785,
188786,
},
["Rimozione Marchio dall'Infestatore della Notte"] = {
188797,
188798,
},
["Forza Alchimia"] = {
188799,
},
["Trasmutazione Selvaggia"] = {
188800,
188801,
188802,
224505,
224506,
},
["Visione di Syndrelle"] = {
188817,
},
["Manette d'Ombra"] = {
188818,
237584,
253625,
},
["Evocazione: Famiglio del Cacciatore"] = {
188819,
189436,
193916,
},
["[TEMP]Inferno Peak: Fel Lava Pillar Cosmetic"] = {
188827,
},
["Ricerca di Tesori"] = {
188830,
188843,
188844,
},
["Sadism [PH Effects]"] = {
188831,
},
["Ruggito Predatorio"] = {
188833,
},
["Megalomania [PH Effects]"] = {
188835,
},
["Effetti Collaterali del Succo di Funghi"] = {
188840,
192489,
},
["Potenziamento Oggetto"] = {
188845,
189832,
189833,
296758,
297032,
301701,
301708,
301772,
306008,
306011,
306012,
},
["Masochism [PH Effects]"] = {
188846,
188848,
},
["Apparizione Pozza di Sangue"] = {
188847,
},
["Panic [PH Effects, PH Icon]"] = {
188849,
},
["Lamento Straziante"] = {
188851,
},
["Ombre Divoratrici"] = {
188858,
},
["Antro di Neltharion"] = {
188860,
219727,
},
["Portale: Mondo della Legione"] = {
188861,
},
["6.2 - Tanaan Invasion - Boat Scene - H - Play Scene Leaving"] = {
188862,
},
["Ghostly Aura"] = {
188874,
227526,
230196,
},
["Summon Theryssia: AI Cast"] = {
188877,
},
["Evocazione: Inseguitore d'Anime Vorace"] = {
188890,
188891,
},
["Dardo Meccanico"] = {
188892,
},
["Evocazione: Mechano-Peep"] = {
188897,
},
["Legion Ship Cosmetic"] = {
188899,
201057,
207004,
213496,
217825,
235782,
},
["Vilartiglieria"] = {
188901,
188902,
192942,
192946,
192964,
207540,
207541,
212437,
223951,
225717,
225718,
228701,
232425,
232435,
233944,
233945,
241973,
},
["Esca per Vildenti Frenetici"] = {
188904,
},
["Critter Kill Credit"] = {
188906,
},
["Assalto del Terrore"] = {
188907,
252027,
},
["Evocazione: Guardiani Mietitori"] = {
188910,
},
["Fuoco dei Corno Celeste"] = {
188911,
188914,
},
["Rimozione Visione di Syndrelle"] = {
188915,
},
["Evocazione: Guardiano Mietitore"] = {
188916,
188917,
},
["Possesso Pistola"] = {
188921,
188943,
275018,
},
["Teletrasporto: Forte Vilanima"] = {
188922,
210920,
222550,
},
["Morso d'Immolazione"] = {
188924,
},
["Dardo del Tormento"] = {
188927,
},
["Catalizzatore del Calderone"] = {
188932,
188956,
188990,
188991,
188994,
189007,
},
["CastSpellAnimTest - ShaSpellPrecastBoth - ShaSpellCastBothFront"] = {
188935,
},
["Passo del Vuoto Instabile"] = {
188939,
224179,
},
["Cosmetic - Falling Green Motes"] = {
188940,
},
["Bomba del Caos"] = {
188944,
188945,
189054,
189119,
189120,
189122,
189642,
189643,
189644,
189702,
189703,
189704,
189712,
189716,
189719,
190205,
190234,
190263,
200819,
200820,
205726,
216812,
},
["CastSpellAnimTest - ShaSpellCastBothFront"] = {
188952,
},
["Quest Shadowsong Reunion Summon Maiev"] = {
188954,
},
["Quest Shadowsong Reunion Summon Jarod"] = {
188955,
},
["6.2 Raid Bonus Roll Loot - Boss 01"] = {
188958,
},
["6.2 Raid Bonus Roll Loot - Boss 02"] = {
188959,
},
["6.2 Raid Bonus Roll Loot - Boss 03"] = {
188960,
},
["6.2 Raid Bonus Roll Loot - Boss 04"] = {
188961,
},
["6.2 Raid Bonus Roll Loot - Boss 05"] = {
188962,
},
["6.2 Raid Bonus Roll Loot - Boss 06"] = {
188963,
},
["6.2 Raid Bonus Roll Loot - Boss 07"] = {
188964,
},
["6.2 Raid Bonus Roll Loot - Boss 08"] = {
188965,
},
["6.2 Raid Bonus Roll Loot - Boss 09"] = {
188966,
},
["6.2 Raid Bonus Roll Loot - Boss 10"] = {
188967,
},
["6.2 Raid Bonus Roll Loot - Boss 11"] = {
188968,
},
["6.2 Raid Bonus Roll Loot - Boss 12"] = {
188969,
},
["6.2 Raid Bonus Roll Loot - Boss 13"] = {
188970,
},
["6.2 Raid Bonus Roll Loot - World Boss 01"] = {
188971,
},
["6.2 Raid Bonus Roll Prompt - Boss 01"] = {
188972,
},
["6.2 Raid Bonus Roll Prompt - Boss 02"] = {
188973,
},
["6.2 Raid Bonus Roll Prompt - Boss 03"] = {
188974,
},
["6.2 Raid Bonus Roll Prompt - Boss 04"] = {
188975,
},
["6.2 Raid Bonus Roll Prompt - Boss 05"] = {
188976,
},
["6.2 Raid Bonus Roll Prompt - Boss 06"] = {
188977,
},
["6.2 Raid Bonus Roll Prompt - Boss 07"] = {
188978,
},
["6.2 Raid Bonus Roll Prompt - Boss 08"] = {
188979,
},
["6.2 Raid Bonus Roll Prompt - Boss 09"] = {
188980,
},
["6.2 Raid Bonus Roll Prompt - Boss 10"] = {
188981,
},
["6.2 Raid Bonus Roll Prompt - Boss 11"] = {
188982,
},
["6.2 Raid Bonus Roll Prompt - Boss 12"] = {
188983,
},
["6.2 Raid Bonus Roll Prompt - Boss 13"] = {
188984,
},
["6.2 Raid Bonus Roll Prompt - World Boss 01"] = {
188985,
},
["Eye Fail Safe Aura"] = {
188988,
},
["Update Bomb Hints"] = {
188992,
},
["Anima Esausta"] = {
188998,
},
["DH Camp Explosion"] = {
189002,
},
["Teletrasporto: Eyir"] = {
189005,
},
["Attivatore Teletrasporto: Eyir"] = {
189006,
},
["Colpo di Schioppo"] = {
189011,
189021,
},
["Greymane Check"] = {
189014,
},
["Sylvanas Check"] = {
189015,
},
["Segreto della Melma"] = {
189016,
},
["Cosmetic Main Hand"] = {
189028,
},
["Greymane Combat"] = {
189033,
},
["Ner'zhul Potenza Gelidanima"] = {
189034,
},
["Sciabolata Tagliente"] = {
189035,
},
["Testa di Luna Puliti"] = {
189036,
},
["Trappola per Furtivi"] = {
189039,
189050,
},
["Maledizione del Dissacrato"] = {
189040,
},
["Protogronn Vilsangue del Gladiatore Indomito"] = {
189043,
},
["Protogronn Vilsangue del Gladiatore Guerrafondaio"] = {
189044,
},
["Scene Trigger"] = {
189045,
},
["Alternanza della Vilombra"] = {
189047,
},
["Greymane Death"] = {
189051,
},
["Assalto Sbiadito"] = {
189052,
},
["Colpo a Mantogrigio"] = {
189058,
190054,
},
["Scaglie della Terra"] = {
189059,
189064,
203559,
},
["Vilbramosia"] = {
189061,
248479,
},
["Urlo del Dimenticato"] = {
189068,
219108,
},
["Oscurità Accecate"] = {
189071,
189072,
189073,
},
["Creazione Vortice"] = {
189078,
},
["Freddo come il Ghiaccio"] = {
189080,
241554,
242100,
242151,
245025,
245026,
},
["Cosmetic - Fel Cloud"] = {
189081,
},
["Raggio d'Esplosione"] = {
189086,
1248016,
},
["Zeficiodio"] = {
189089,
},
["Ambidestria"] = {
189092,
284135,
287803,
287805,
287808,
287809,
287810,
287811,
341542,
381822,
},
["Ultrapotenziato"] = {
189097,
},
["Grant Invasion Points by Max Health"] = {
189103,
},
["Taglio Amaro"] = {
189108,
},
["Anime"] = {
189113,
189115,
},
["Assalto Acrobatico"] = {
189116,
189121,
},
["Anima Guizzante"] = {
189117,
},
["Teleport Warrior to Nightmare"] = {
189125,
},
["Incubo dell'Amuleto"] = {
189126,
},
["Cosmetic - Fel Crystal Explosion"] = {
189127,
229003,
},
["Cosmetic - Fel Crystal Explosion Nova"] = {
189128,
},
["Teleport Warrior Back to Amulet"] = {
189130,
},
["Legion Power Source Active Aura"] = {
189136,
},
["Distruzione Struttura della Legione"] = {
189140,
193782,
},
["Solo gli Stivali"] = {
189144,
},
["Cattivo Dentro"] = {
189147,
},
["Creazione Detonatore"] = {
189152,
},
["AI Cast: Reading"] = {
189153,
},
["Ghiaccio nelle Vene"] = {
189154,
},
["Lamento di Morte"] = {
189157,
194684,
},
["Mura"] = {
189161,
},
["Ship Proximity Aura"] = {
189162,
},
["Inverno Mortale"] = {
189164,
287250,
287254,
289959,
},
["Sparizione Struttura"] = {
189167,
},
["Vento Sopprimente"] = {
189168,
},
["Suono dell'Ineluttabilità"] = {
189173,
},
["Barile di Piaga in Fiamme"] = {
189176,
},
["Legion Kill Bar"] = {
189177,
},
["Possesso Barile di Piaga"] = {
189178,
217948,
},
["Specchio Riflesso"] = {
189180,
204917,
306677,
306699,
},
["Sorgere e Servire"] = {
189181,
},
["Totem dei Venti"] = {
189182,
},
["Anima Congelata"] = {
189184,
204957,
204959,
},
["Spade Cristalline"] = {
189186,
205159,
205160,
205164,
205165,
214838,
243122,
},
["Lamanima"] = {
189188,
},
["Logistica Migliorata"] = {
189189,
},
["See Professor Pallin Working"] = {
189191,
},
["Launch Test Faction Scenario"] = {
189195,
},
["COMING SOON!!!!"] = {
189196,
189220,
},
["Lame Rimbalzanti"] = {
189200,
189216,
320386,
},
["Ward Beam"] = {
189204,
189206,
189299,
189645,
200975,
},
["Accordo Commerciale: Esiliati Arakkoa"] = {
189205,
},
["Errore del Portale"] = {
189207,
},
["BOT - Stats - Armor"] = {
189208,
},
["Visuale Portale per Draenor"] = {
189211,
},
["Evocazione: Portale per Draenor"] = {
189212,
},
["Encounter Botanist TRACKING"] = {
189214,
},
["Teleport Out Cover"] = {
189221,
},
["Fase della Valle Piumanera"] = {
189224,
},
["Uccello di Fuoco"] = {
189227,
},
["Soul Visual"] = {
189229,
},
["Armatura Fantasmatica"] = {
189231,
},
["World - Cancel All Camera Effects Scene"] = {
189232,
},
["Play Client-Side Scene: 7.0 Camera Test - Zoomed-Out"] = {
189240,
},
["Tiro di Balestra"] = {
189241,
194155,
},
["Corno di Havi"] = {
189244,
},
["Annullamento Trappola"] = {
189249,
189253,
},
["Predatore di Montagna"] = {
189252,
235519,
239577,
},
["Sputo Necrotico"] = {
189255,
332902,
332952,
332953,
332954,
332956,
343050,
},
["Epilogo"] = {
189256,
210742,
},
["Tortured Essence Cosmetics"] = {
189257,
},
["Agitazione Sferzante"] = {
189259,
189262,
},
["Anima Lacerata"] = {
189260,
247444,
258836,
258837,
258839,
258939,
260899,
434424,
},
["Enter the Illidari: Ashtongue - Play Scene"] = {
189261,
},
["Inalazione Massiccia"] = {
189264,
},
["Obelisco Primordiale Corrotto"] = {
189269,
189428,
},
["Frenesia di Mantogrigio"] = {
189270,
189271,
189630,
},
["Summon Bat Taxi"] = {
189272,
189273,
190387,
190388,
190440,
190441,
190444,
190445,
190451,
190452,
190460,
190461,
190474,
190475,
194694,
194782,
194800,
194801,
194930,
194931,
194932,
194933,
197187,
197188,
197189,
197190,
197192,
197193,
197194,
197195,
197271,
197272,
197274,
197275,
197511,
197512,
197528,
197529,
197530,
},
["Launch The Legacy of the Icebreaker Scenario"] = {
189274,
},
["Affondamento Fuoco Celeste"] = {
189275,
},
["NPC Control Aura"] = {
189283,
},
["Detriti Infernali"] = {
189285,
189286,
},
["Macinatura"] = {
189287,
},
["Furia della Legione"] = {
189291,
},
["Principe Malchezaar"] = {
189296,
},
["Satiro Illidari"] = {
189297,
},
["Segugio Infernale Malvagio"] = {
189298,
},
["Re della Giungla"] = {
189325,
189326,
203052,
203059,
203080,
429075,
},
["Frammento di Cyrukh"] = {
189357,
},
["Lama Ardente"] = {
189363,
241095,
313085,
},
["Protogronn Spezzabracieri"] = {
189364,
},
["Mente Rapida"] = {
189375,
},
["Medaglione della Legione"] = {
189389,
},
["Conversione in Petrolio"] = {
189419,
},
["Conversione in Punti Conquista"] = {
189420,
190471,
},
["Evocazione: Tentacolo del Vuoto"] = {
189422,
312729,
312730,
},
["[DND] Launch"] = {
189423,
},
["Ondata d'Impatto Massiccio Potenziato"] = {
189424,
},
["Indicatore Miniera della Guarnigione"] = {
189437,
},
["Alzare le Vele"] = {
189438,
},
["Evocazione: Scialuppa del Capitano"] = {
189439,
},
["Schiaffo alla Guardia"] = {
189441,
},
["Saber Visual Aura"] = {
189442,
},
["Current"] = {
189443,
189458,
},
["Ghiaccio Affilato"] = {
189445,
189487,
189510,
211067,
232659,
232660,
232661,
328211,
328212,
},
["Fonte dei Sogni"] = {
189446,
210743,
210832,
},
["Legion - Spawn from Portal"] = {
189447,
},
["Riverberi dell'Incubo"] = {
189448,
},
["Dreaming Clone Aborb"] = {
189449,
},
["Dardo Avvelenato"] = {
189453,
246146,
},
["Piccolo Tesoro"] = {
189461,
},
["Evocazione: Piccolo Tesoro"] = {
189462,
189485,
},
["Within Gorefiend Playspace"] = {
189465,
},
["Rivelazione di Varedis Vilanima"] = {
189475,
189501,
},
["Sogni Distorti"] = {
189479,
189625,
},
["Orso Mantirsuto"] = {
189481,
201285,
},
["Evocazione: Infernale Torreggiante"] = {
189491,
189494,
189495,
},
["Ondata Enorme"] = {
189492,
},
["Will Not be Targeted by Explosive Spear"] = {
189496,
189765,
},
["Addie Speaks: Cave"] = {
189499,
},
["Colpo dell'Ogron"] = {
189500,
},
["Fuoco Ardente"] = {
189518,
260294,
260305,
280932,
417252,
457552,
1304362,
},
["Lame Gemelle dell'Ingannatore"] = {
189523,
189524,
189525,
189916,
201010,
201012,
218932,
218933,
218936,
},
["Ira dell'Ingannatore"] = {
189527,
},
["Esilio d'Anima"] = {
189531,
},
["Brucianima"] = {
189532,
189946,
},
["Fiamma d'Anima"] = {
189536,
189944,
189945,
},
["Sow Field"] = {
189542,
},
["Banner Visual"] = {
189543,
},
["Eruzione d'Anima"] = {
189545,
189546,
205101,
205102,
266187,
340683,
},
["Spirito Divorante"] = {
189551,
},
["Guscio Instabile"] = {
189552,
426351,
},
["Pena Logorante"] = {
189554,
189555,
},
["Fendente Vampirico"] = {
189557,
198894,
204947,
217134,
222165,
224008,
249226,
},
["Borsa di Skoller con Noccioline per Scoiattoli"] = {
189561,
189656,
189837,
},
["Torpore"] = {
189564,
189565,
249238,
355561,
415854,
},
["Potenziamento Costrutto"] = {
189566,
341096,
},
["Tortura"] = {
189572,
353682,
356955,
},
["Evocazione: Piattaforma del Kirin Tor"] = {
189574,
},
["Costruzione Cantiere Navale dell'Alleanza"] = {
189575,
189576,
},
["Costruzione Cantiere Navale dell'Orda"] = {
189577,
189579,
},
["Evocazione: Pilastro del Kirin Tor"] = {
189578,
},
["Horde Tanaan Hub Construction"] = {
189580,
189581,
},
["Alliance Tanaan Hub Construction"] = {
189582,
189583,
},
["Invasione di Tanaan dell'Alleanza"] = {
189584,
189585,
},
["Invasione di Tanaan dell'Orda"] = {
189586,
189587,
},
["Raid: Archimonde Intro"] = {
189588,
189589,
189672,
},
["Raid: Archimonde Outro"] = {
189590,
189591,
189790,
},
["Protocollo: Rappacificatore"] = {
189592,
189593,
},
["Protocollo: Distruzione"] = {
189594,
},
["Protocollo: Controllo delle Creature"] = {
189595,
189596,
},
["Entrance -> Antechamber"] = {
189610,
},
["Frantumazione dal Cielo"] = {
189613,
},
["BOT - Stat Test 2"] = {
189615,
},
["BUG - effect redorder bug"] = {
189619,
},
["Entrance -> Halls of Blood"] = {
189620,
},
["Leyflame Burner Scene A"] = {
189621,
},
["Leyflame Burner Scene B"] = {
189622,
},
["Leyflame Burner Scene C"] = {
189623,
},
["Bruciatore di Fuocofaglia"] = {
189624,
},
["Gorefiend -> Nexus"] = {
189638,
},
["Abbraccio dell'Ingannatore"] = {
189640,
},
["Entrance -> Nexus"] = {
189647,
},
["Calciato nell'Arena"] = {
189648,
},
["Nexus -> Mannoroth"] = {
189652,
},
["Force Cast - Kick to Arena"] = {
189653,
},
["Canalizzazione di Khadgar"] = {
189654,
},
["Teletrasporto: Baluardo degli Illidari"] = {
189662,
},
["Ghianda Magica"] = {
189664,
},
["Entrance -> Mannoroth"] = {
189665,
},
["Entrance -> Black Gate"] = {
189666,
},
["Fiamme Vrykul"] = {
189667,
},
["Mannoroth -> Black Gate"] = {
189669,
},
["Possesso Cella"] = {
189670,
},
["Corroborante dei Pelleardente"] = {
189671,
},
["Zone In Teleport"] = {
189676,
},
["A Murder of Crows (Visuals)"] = {
189681,
},
["A Murder of Crows (Visual 002)"] = {
189682,
},
["Xavius Event TRACKING"] = {
189685,
},
["Bolas dell'Arpia"] = {
189689,
189700,
},
["Tribù Corno Celeste"] = {
189692,
},
["Smolderhide Thicket: Force Reaction"] = {
189693,
},
["Warrior Skyjump - Start"] = {
189695,
247860,
},
["Muro di Rovi"] = {
189696,
},
["Carica Fiammeggiante del Demone"] = {
189698,
},
["Rutto Vomitato"] = {
189707,
197735,
323501,
323503,
},
["Sorriso Spettrale"] = {
189708,
189709,
},
["Cancel/Complete Scene - Magnar Intro"] = {
189718,
},
["Dardo della Terra"] = {
189720,
257181,
270453,
275820,
288729,
302275,
321188,
378155,
382249,
385166,
385171,
385652,
395594,
451261,
452888,
1226991,
1241214,
1278990,
1297935,
},
["Magnar Intro Scene"] = {
189721,
},
["Tempesta Spettrale"] = {
189725,
189726,
},
["Demon Hunter Tank"] = {
189728,
},
["Imp Companion Test"] = {
189731,
},
["The Call of Icecrown - Abandon"] = {
189732,
189733,
192442,
},
["Inclinazione"] = {
189734,
204510,
431815,
1286439,
},
["Vigfus Reveal Scene"] = {
189740,
},
["Cancel/Complete Scene - Vigfus"] = {
189741,
},
["Benedizione dell'Albero del Mondo"] = {
189744,
},
["Guarigione Naturale"] = {
189749,
260386,
260387,
270581,
461703,
},
["Assorbimento Totem"] = {
189751,
},
["Armatura degli Antichi"] = {
189754,
},
["Infusione di Natura"] = {
189757,
222020,
242199,
397356,
},
["Essenza di Nordrassil"] = {
189760,
},
["Ruggito di Ysera"] = {
189763,
},
["Meeting With the Queen: Play Scene"] = {
189767,
},
["Semi dell'Albero del Mondo"] = {
189768,
},
["Conoscenza degli Antichi"] = {
189772,
},
["Vilcatene Potenziate"] = {
189775,
189776,
189777,
189778,
},
["Buco Nero Potenziato"] = {
189779,
189780,
},
["Singolarità Potenziata"] = {
189781,
},
["Vilscheggia"] = {
189783,
},
["Akkelion Defeated Tracker [DO NOT TRANSLATE]"] = {
189784,
},
["Summon Drake to Fight"] = {
189785,
},
["Essenza della Natura"] = {
189787,
189800,
},
["Omnus Defeated Tracker [DO NOT TRANSLATE]"] = {
189789,
},
["Impeto della Terra"] = {
189797,
217027,
217029,
217031,
320746,
320747,
320756,
344478,
355508,
},
["Balzo Celeste"] = {
189802,
247825,
247832,
247865,
247953,
319738,
319741,
319746,
355017,
},
["Benedizione di Malorne"] = {
189803,
213178,
},
["Influenza del Vuoto"] = {
189806,
},
["Hai Preso la Candela"] = {
189807,
},
["Hidden Mythic Copydamage [DO NOT TRANSLATE]"] = {
189808,
},
["Marchio di Mal'Ganis"] = {
189812,
},
["Invasione"] = {
189818,
277614,
279483,
280771,
280774,
291261,
291262,
291629,
295055,
295057,
},
["Mal'Ganis Credit"] = {
189819,
},
["Vista della Legione"] = {
189822,
},
["Grant 1 Invasion Point"] = {
189824,
},
["Fardello della Negromante"] = {
189829,
},
["Vigile del fuoco"] = {
189830,
},
["Evocazione: Vilpipistrello Urlante"] = {
189831,
201296,
},
["Richiamo Stridente"] = {
189835,
},
["Screeching Felbat Despawn Ping"] = {
189836,
},
["Teletrasporto: Cantiere Navale"] = {
189838,
189842,
189843,
},
["Dialogo di Elothir"] = {
189839,
189840,
189841,
},
["Rituale di Morte"] = {
189844,
288217,
288290,
328362,
328363,
},
["Drogbar Weights - Bicep Curl"] = {
189845,
225363,
235911,
},
["Targeting Exclusion Aura"] = {
189846,
},
["Kill Credit: Demon Detainment"] = {
189847,
191833,
191987,
},
["Selezione Alleato"] = {
189848,
},
["Drogbar Weights - Walking Bicep Curls"] = {
189850,
},
["Demon Detainment: Finished"] = {
189851,
},
["Colpito da una Freccia"] = {
189852,
190076,
},
["Mente Tranquilla"] = {
189857,
194850,
403521,
},
["Chain Beam"] = {
189860,
},
["Start Socrethar Ejection Convo [DO NOT TRANSLATE]"] = {
189861,
},
["Zaino dei Vigili del Fuoco della S.P.R. & Co."] = {
189863,
},
["EFF Area Trigger Dummy Timer Aura A"] = {
189864,
},
["Acquabomba"] = {
189865,
257880,
374332,
374342,
378943,
378949,
429176,
},
["Vignette (Rally the Wilds) Buff Received"] = {
189866,
},
["Piazzamento Carne"] = {
189867,
},
["Potere dell'Arcidruido"] = {
189870,
213121,
392302,
},
["Construct Detonation [DO NOT TRANSLATE]"] = {
189871,
},
["Ricordo dell'Albero Madre"] = {
189877,
339064,
},
["Yrel VO Delay"] = {
189879,
},
["Stella del Vuoto"] = {
189894,
1231909,
1231921,
1231925,
1232397,
1253759,
1253761,
1253763,
1254000,
},
["Void Star Fixate"] = {
189895,
190806,
190807,
190808,
},
["Evocazione: Deucus"] = {
189900,
},
["Evocazione: Svena e Scena"] = {
189901,
},
["Reverse Cast Charm"] = {
189905,
190239,
197215,
},
["Drogbar Weights"] = {
189910,
},
["Avvelenato e Vulnerabile"] = {
189911,
},
["Trasporto Pesi"] = {
189912,
189915,
191382,
},
["Taglio dei Mantocupo"] = {
189913,
},
["Prigione dell'Incubo"] = {
189914,
},
["Rituale del Vincolo dell'Anima"] = {
189919,
189927,
},
["Segarocce"] = {
189920,
189929,
189983,
189988,
189989,
},
["Jeremy's Test Client Scene"] = {
189922,
},
["Tocco Druidico"] = {
189923,
189924,
195823,
195893,
195896,
195899,
203206,
},
["Minaccia Aumentata"] = {
189926,
},
["Evocazione: Ritualista"] = {
189930,
},
["Sguardo del Sofferente: Deviato"] = {
189932,
},
["Sguardo del Sofferente"] = {
189933,
189934,
},
["Sguardo del Sofferente: Battito del Cuore"] = {
189935,
},
["Vincolo del Mangiatore di Anime: Reciso"] = {
189936,
},
["Vincolo del Mangiatore di Anime"] = {
189937,
189938,
338334,
338337,
342176,
342210,
},
["Abbraccio del Mistico Oscuro"] = {
189939,
189942,
},
["Darkweaver's Embrace: Heartbeat Ping"] = {
189940,
},
["Darkweaver's Embrace: Released"] = {
189941,
},
["Kill Credit: Coven Bloodscreamer"] = {
189948,
},
["Standing Beside Train [INTERNAL ONLY]"] = {
189954,
},
["Evocazione: Arpia Vendicativa"] = {
189955,
},
["Impatto Vilfiamma"] = {
189956,
},
["Esplosione Vilmeteora"] = {
189959,
189961,
},
["Commissione: Cantiere Navale"] = {
189962,
191353,
191358,
191359,
191360,
191361,
191362,
191363,
191364,
191365,
191366,
191367,
191368,
191373,
},
["Ritualist FX Bunny Ping"] = {
189965,
},
["Nightmare Torment Dungeon LEVEL 1 PH"] = {
189968,
},
["Remove Nightmare Torment Dungeon LEVEL 1 PH"] = {
189969,
},
["Nightmare Torment Dungeon LEVEL 2 PH"] = {
189970,
},
["Remove Nightmare Torment Dungeon LEVEL 2 PH"] = {
189971,
},
["Nightmare Torment Dungeon LEVEL 3 PH"] = {
189972,
},
["Remove Nightmare Torment Dungeon LEVEL 3 PH"] = {
189974,
},
["Ritualist Target Ping"] = {
189976,
},
["7.0 Val'sharah - TEST - twh SELF"] = {
189985,
},
["Evocazione: Xavius"] = {
189993,
190934,
193120,
},
["Vilpredatore Illidari"] = {
189998,
},
["Custode del Bosco"] = {
189999,
},
["Create Shipment - Shipyard - Destroyer - Tutorial"] = {
190000,
190001,
},
["AOE Dummy"] = {
190005,
},
["Scarica di Rocce"] = {
190008,
},
["Turbine Prosciugante"] = {
190017,
},
["Inseguimento Oscuro"] = {
190018,
1267121,
1267122,
1267124,
},
["Vilmordino"] = {
190020,
},
["Set Health 1 with Death Anim"] = {
190023,
},
["Nightmare Torment Dungeon LEVEL 4 PH"] = {
190031,
},
["Remove Nightmare Torment Dungeon LEVEL 4 PH"] = {
190032,
},
["Zampa Radiosa"] = {
190035,
190303,
},
["Foskidan"] = {
190036,
},
["Assalto del Vilsangue"] = {
190043,
},
["Corruzione del Vilsangue"] = {
190044,
190045,
},
["Cosmetic Trash Fel Beam [DO NOT TRANSLATE]"] = {
190046,
},
["Legion Scaling Aura"] = {
190188,
},
["Cosmetic Trash Void Beam [DO NOT TRANSLATE]"] = {
190047,
},
["Corruzione Fatua"] = {
190049,
190341,
},
["Tocco delle Ombre"] = {
190050,
323727,
},
["Vale POI Event TRACKING"] = {
190055,
},
["EFF Area Trigger Dummy Timer Aura B"] = {
190056,
},
["Armi Infuse di Lava"] = {
190057,
190058,
},
["Colpito da Sylvanas"] = {
190059,
190061,
},
["Rabbia Illusa"] = {
190060,
},
["Eruzione dell'Incubo"] = {
190063,
190066,
200686,
},
["Fel Fire Elemental Boss Spawn"] = {
190065,
},
["Energia Vile Traboccante"] = {
190068,
190070,
190071,
190077,
},
["Richiamo Ciclone dei Corno Celeste"] = {
190069,
},
["Stregoneria"] = {
190074,
197905,
211470,
},
["Zephyrus Clean-Up"] = {
190075,
},
["Zephyrus Closing Scene"] = {
190079,
},
["Vincolo Incompleto"] = {
190087,
190466,
326503,
326534,
326557,
326561,
326564,
},
["Evocazione: Portale della Morte"] = {
190089,
357779,
357781,
358113,
},
["Special - Frost Death Knight Quest Launch"] = {
190092,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll - Boss 01"] = {
190093,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll - Boss 02"] = {
190095,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll - Boss 03"] = {
190096,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll - Boss 04"] = {
190097,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll - Boss 01"] = {
190098,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll - Boss 02"] = {
190099,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll - Boss 03"] = {
190100,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll - Boss 04"] = {
190101,
},
["6.2 Mythic Dungeon - Grimrail - Bonus Roll - Boss 01"] = {
190102,
},
["6.2 Mythic Dungeon - Grimrail - Bonus Roll - Boss 02"] = {
190103,
},
["6.2 Mythic Dungeon - Grimrail - Bonus Roll - Boss 03"] = {
190104,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll - Boss 01"] = {
190105,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll - Boss 02"] = {
190106,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll - Boss 03"] = {
190107,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll - Boss 04"] = {
190108,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll - Boss 01"] = {
190109,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll - Boss 02"] = {
190111,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll - Boss 03"] = {
190112,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll - Boss 04"] = {
190113,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll - Boss 01"] = {
190114,
},
["Bradensbrook - Thorntons Conversation"] = {
190116,
},
["Allow Phase 2 Spells"] = {
190117,
},
["Allow Phase 3 Spells"] = {
190118,
},
["Attacco della Guardia del Terrore"] = {
190121,
},
["Freccia Avvelenata"] = {
190122,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll - Boss 02"] = {
190123,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll - Boss 03"] = {
190124,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll - Boss 04"] = {
190125,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll - Boss 05"] = {
190126,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll - Boss 01"] = {
190127,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll - Boss 02"] = {
190128,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll - Boss 03"] = {
190129,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll - Boss 04"] = {
190130,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll - Boss 01"] = {
190131,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll - Boss 02"] = {
190134,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll - Boss 03"] = {
190135,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll - Boss 04"] = {
190136,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll - Boss 05"] = {
190137,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll Prompt - Boss 01"] = {
190138,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll Prompt - Boss 02"] = {
190139,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll Prompt - Boss 03"] = {
190140,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll Prompt - Boss 04"] = {
190141,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll Prompt - Boss 01"] = {
190142,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll Prompt - Boss 02"] = {
190143,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll Prompt - Boss 03"] = {
190144,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll Prompt - Boss 04"] = {
190146,
},
["6.2 Mythic Dungeon - Grimrail - Bonus Roll Prompt - Boss 01"] = {
190147,
},
["6.2 Mythic Dungeon - Grimrail - Bonus Roll Prompt - Boss 02"] = {
190148,
},
["6.2 Mythic Dungeon - Grimrail - Bonus Roll Prompt - Boss 03"] = {
190149,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll Prompt - Boss 01"] = {
190150,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll Prompt - Boss 02"] = {
190151,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll Prompt - Boss 03"] = {
190152,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll Prompt - Boss 04"] = {
190153,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll Prompt - Boss 01"] = {
190154,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll Prompt - Boss 02"] = {
190155,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll Prompt - Boss 03"] = {
190156,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll Prompt - Boss 04"] = {
190157,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll Prompt - Boss 01"] = {
190158,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll Prompt - Boss 02"] = {
190159,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll Prompt - Boss 03"] = {
190160,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll Prompt - Boss 04"] = {
190162,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll Prompt - Boss 05"] = {
190163,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll Prompt - Boss 01"] = {
190164,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll Prompt - Boss 02"] = {
190165,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll Prompt - Boss 03"] = {
190166,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll Prompt - Boss 04"] = {
190167,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll Prompt - Boss 01"] = {
190168,
},
["Carica di Nitronite Instabile"] = {
190169,
190174,
190175,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll Prompt - Boss 02"] = {
190170,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll Prompt - Boss 03"] = {
190171,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll Prompt - Boss 04"] = {
190172,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll Prompt - Boss 05"] = {
190173,
},
["Trasformazione di Havi in Odyn"] = {
190176,
},
["Attivatore Trasformazione"] = {
190178,
},
["Kill Credit: Burn the Candle at Both Ends"] = {
190179,
},
["Acquisizione Mappa del Tesoro: Giungla di Tanaan"] = {
190180,
},
["Ritualist Fel Orb Bunny Ping"] = {
190183,
},
["Death Gate Teleport Prep"] = {
190184,
},
["Evocazione: Cassa di Ricompense"] = {
190189,
195706,
204146,
},
["Chiave Meccanica Pesante"] = {
190190,
},
["Cosmetic - Fel Missiles"] = {
190191,
},
["Scudo Repulsivo Gnomesco"] = {
190192,
},
["Soffio dell'Incubo"] = {
190193,
190197,
190206,
192754,
197049,
197056,
197503,
204667,
208291,
208292,
215821,
218824,
315440,
412888,
},
["Vilschiocco"] = {
190194,
},
["Canalizzazione Totem"] = {
190199,
},
["Trappola per Fiere"] = {
190200,
},
["Trasformazione: Furia Cristallina"] = {
190208,
},
["Aura del Totem dell'Incubo"] = {
190209,
},
["Amicizia con la Tartaruga"] = {
190210,
},
["Aura degli Zannaluna Corrotti"] = {
190211,
},
["Generic - Unarmed Attack Melee Instakill"] = {
190213,
},
["Gryphon Rider Dummy Aura"] = {
190215,
190219,
},
["Ping Gryphon Rider"] = {
190216,
190217,
190221,
190222,
},
["Protezione dal Fuoco della Rovina"] = {
190227,
},
["Bombardamento!"] = {
190228,
},
["Ritiro Vendicativo"] = {
190229,
195327,
198793,
198795,
198813,
200899,
218205,
232709,
290291,
290292,
344866,
1227875,
1227882,
1227892,
},
["Proiettili Esplosivi"] = {
190240,
190242,
190243,
190249,
256207,
256227,
},
["6.2 Shipyard - Replace Destroyer Blueprint"] = {
190241,
},
["[UNUSED]"] = {
190245,
192343,
192382,
192554,
192555,
196678,
282847,
283036,
},
["6.2 Shipyard - Replace Blast Furnace Blueprint"] = {
190247,
},
["Attacco in Picchiata"] = {
190250,
190254,
196618,
196655,
324407,
324408,
},
["Rescue Townie Dummy Ping Self"] = {
190260,
},
["Stordisci"] = {
190268,
},
["Cuore di Drago della Tempesta"] = {
190276,
},
["Trespolo"] = {
190279,
279916,
},
["Storm Dragon Heart Lightning FX"] = {
190285,
},
["Salvataggio Cucciolo"] = {
190286,
},
["Evocazione: Cucciolo Salvato"] = {
190288,
192608,
},
["Rescued Hatchling Leave Periodic"] = {
190290,
},
["Test Charge"] = {
190293,
},
["Evocazione: Predatore"] = {
190294,
223867,
360041,
360042,
},
["Spazzata Balzante"] = {
190297,
190298,
194881,
207876,
1251569,
},
["Saluto del Custode"] = {
190299,
190318,
},
["Zip"] = {
190302,
190304,
},
["Mythic Phase Combat Channel"] = {
190310,
},
["Shalis Cacciacupa"] = {
190311,
},
["Ascensione Fatua"] = {
190313,
190314,
190327,
},
["Tiro d'Ombra"] = {
190315,
278027,
284051,
330062,
330063,
331254,
331416,
1253650,
},
["Knockback [Do Not Translate]"] = {
190322,
},
["Tell Player to Gouge Out my Heart"] = {
190328,
},
["Rarità di Helbrim"] = {
190337,
},
["Stendardo d'Argento"] = {
190349,
},
["Frecce Intinte di Piaga"] = {
190351,
190353,
190354,
190364,
208027,
208050,
208054,
208055,
289718,
289720,
289721,
289722,
304523,
},
["Dummy to Elothir Bunny"] = {
190352,
},
["Corno da Guerra d'Argento"] = {
190359,
190360,
},
["Nightmare Corruption Spreading Melee ability [PH]"] = {
190361,
},
["Nightmare Corruption Spreading Ranged ability [PH]"] = {
190363,
},
["Subbed in Melee ability [PH]"] = {
190365,
},
["Subbed in Ranged ability [PH]"] = {
190366,
},
["Evocazione: Jale"] = {
190369,
190370,
},
["11th Anniversary Test Spell"] = {
190378,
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
["Summoner -> Mannoroth"] = {
190393,
},
["Condotto Oscuro"] = {
190394,
190395,
190396,
190397,
},
["Ombra Concentrata"] = {
190398,
},
["Tocco della Legione"] = {
190400,
},
["Grida di Pazzia"] = {
190406,
190407,
},
["Chakram in Flight - Right"] = {
190409,
},
["Rotazione Lama"] = {
190410,
203482,
203639,
290066,
290067,
314491,
},
["Chakram in Flight - Left"] = {
190412,
},
["Rigenerazione d'Anima"] = {
190413,
},
["Condotto delle Anime"] = {
190418,
190423,
190424,
215941,
215942,
362298,
362428,
362436,
362437,
},
["Spawn Set Health 1 and State Dead"] = {
190425,
},
["Condotto Vile"] = {
190426,
190429,
190430,
},
["Chakram Arrived - Main Hand"] = {
190431,
},
["Chakram Arrived - Off Hand"] = {
190432,
},
["Annebbiamento d'Ambrosia"] = {
190434,
},
["Lancio Animale"] = {
190436,
},
["Area Trigger"] = {
190437,
190438,
197825,
212757,
233540,
250444,
256048,
287902,
287903,
287904,
287905,
287906,
287907,
287908,
287909,
287910,
287911,
287912,
287913,
287953,
287954,
287955,
287956,
287957,
287958,
287959,
287960,
287961,
287962,
287963,
287964,
287965,
287966,
306441,
306442,
306937,
306938,
312089,
326959,
327954,
344233,
414860,
422349,
},
["Prosciugamento Reliquia"] = {
190442,
},
["Chakram della Protezione"] = {
190443,
},
["Scatena Mana"] = {
190450,
},
["Insensibilità"] = {
190456,
316778,
1277297,
},
["Guida dei Ventolesto"] = {
190457,
378905,
424571,
},
["Porta di Servizio"] = {
190465,
},
["Moltiplicatore"] = {
190467,
324984,
352501,
352865,
},
["Occulus"] = {
190476,
},
["Frammento Galleggiante"] = {
190483,
},
["Soul 01"] = {
190484,
},
["Muuzy"] = {
190491,
191226,
},
["Lavoro"] = {
190496,
421496,
421499,
425779,
1260503,
1286545,
1303769,
},
["Soul 02"] = {
190500,
},
["Soul 03"] = {
190501,
},
["Guscio Curativo"] = {
190503,
203924,
},
["Corruzione Ribollente"] = {
190506,
190508,
190510,
190511,
190512,
190513,
190518,
190519,
190521,
190524,
190525,
190530,
190589,
190590,
223490,
224114,
224115,
224116,
316036,
316056,
316062,
},
["Potenziamento di Lava del Totem della Tempesta"] = {
190507,
},
["Legge del Più Forte"] = {
190514,
190515,
203965,
264735,
281195,
400926,
},
["Evocazione: Portale Fatuo"] = {
190517,
},
["Custode delle Anime"] = {
190531,
317361,
317984,
318346,
318424,
321415,
324466,
324467,
324470,
327192,
330521,
335791,
335792,
339505,
339506,
343511,
343640,
343977,
343978,
344832,
346784,
350136,
},
["Pozione delle Pustole Ribollenti"] = {
190532,
},
["Evocazione: Piccolo"] = {
190545,
},
["Dragon Hologram Visual"] = {
190546,
},
["Raccolta Uova"] = {
190547,
},
["Raccolta Parti di Murloc"] = {
190548,
},
["Rulers Hologram Visual"] = {
190549,
},
["Bile"] = {
190551,
190552,
316258,
316259,
},
["Raccolta Bozzoli di Ragno"] = {
190554,
},
["Ologramma Personaggio"] = {
190556,
},
["Evocazione: Controllo Re"] = {
190557,
},
["Cosmetic - Fel Beam"] = {
190558,
236739,
},
["Barattolo di Ragni"] = {
190559,
239943,
},
["Evocazione: Re Guerriero"] = {
190560,
},
["Evocazione: Re Mistico"] = {
190561,
},
["Evocazione: Re Cavalcadraghi"] = {
190562,
},
["Evocazione: Regina dello Scudo"] = {
190563,
},
["Kings Move Trigger"] = {
190564,
},
["Kings Point Trigger"] = {
190565,
},
["Kings Despawn Trigger"] = {
190566,
},
["Demoralizzato"] = {
190570,
228466,
1217530,
1264094,
1264795,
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
["Apertura Varco"] = {
190586,
190587,
350470,
},
["Magnar Set All"] = {
190588,
},
["Varco"] = {
190592,
190593,
190594,
190846,
190847,
190848,
190849,
191220,
191221,
191223,
191224,
195835,
227391,
229063,
232909,
233475,
253771,
253772,
253773,
253774,
254464,
257872,
323343,
1229522,
1230344,
1230597,
1230598,
},
["Redenzione di Ysera"] = {
190595,
},
["Evocazione: Bestia dell'Incubo"] = {
190597,
},
["Engulfed Felstalker Cosmetics"] = {
190600,
},
["Vilestrazione Sperimentale"] = {
190603,
},
["Costruzione Torre Petrolifera"] = {
190606,
},
["Fel Orb Cosmetics"] = {
190609,
},
["Assault on Mardum: Legion Portal Explosion"] = {
190610,
},
["Ragnatela Vilinfusa"] = {
190611,
190612,
190613,
192573,
},
["Vilveleno Corrosivo"] = {
190616,
},
["Rampicante Corrotto"] = {
190617,
190624,
192562,
192702,
},
["Veleno dell'Incubo"] = {
190622,
},
["Potere Temporale"] = {
190623,
},
["Cura del Legame delle Anime"] = {
190625,
},
["Creazione Fascio"] = {
190626,
},
["Rabdomante Granscossa"] = {
190631,
},
["Apripista"] = {
190632,
199921,
231390,
261678,
441347,
441348,
441352,
441355,
441357,
444849,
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
["Armi Potenziate dal Vento"] = {
190648,
},
["Armi Potenziate dal Fuoco"] = {
190649,
},
["Marchio del Re dei Lich"] = {
190652,
191295,
},
["Travestimento Cerimoniale di Karabor"] = {
190653,
190657,
},
["Tenuta Feroce del Grunt dei Lupi Bianchi"] = {
190655,
190660,
},
["Drogbar \"Fishing\" Throw"] = {
190671,
196121,
},
["Drogbar \"Fishing\" Smash"] = {
190672,
},
["Abbuffata d'Anime"] = {
190674,
254341,
254347,
},
["Drogbar \"Fishing\" Mouth Fling"] = {
190675,
196123,
},
["Tomo Kaldorei"] = {
190677,
},
["Falco di Fuoco Fiammeggiante"] = {
190681,
},
["Cucciolo Selvaggio"] = {
190682,
},
["Canalizzazione Re Mistico"] = {
190685,
},
["Evocazione: Sorgente del Caos"] = {
190686,
190726,
},
["Cinghiale Infernale Setoloso"] = {
190690,
},
["Vortice di Anime"] = {
190693,
204462,
204465,
204493,
204499,
206757,
206765,
206883,
206884,
206885,
208581,
295857,
},
["BOT - Stats - Enchants"] = {
190695,
},
["Sorgente del Caos"] = {
190698,
190703,
190706,
190721,
},
["Evocazione: Controllo Draghi"] = {
190707,
},
["Evocazione: Drago"] = {
190708,
369717,
395564,
395572,
396409,
396479,
398102,
398103,
398104,
398105,
398109,
400540,
},
["Gallina Incantata"] = {
190710,
},
["Furia Potenziata"] = {
190712,
440277,
},
["Dragons Powered Visual"] = {
190715,
},
["Evocazione: Tauren Totem Sanguinario"] = {
190716,
},
["Slitta Instabile"] = {
190720,
},
["Evocazione: Baine Zoccolo Sanguinario"] = {
190729,
326294,
326295,
},
["Evocazione: Spiritista Corna Nere"] = {
190730,
191562,
},
["Mayla è Vicina"] = {
190731,
191564,
},
["Maestria: Erudito"] = {
190740,
},
["Eye On the Prize: Inquisitor Baleful Dies 01"] = {
190742,
},
["Kings Powered Visual"] = {
190745,
},
["Dragon Roar Trigger"] = {
190749,
},
["Dragon Breath Trigger"] = {
190750,
},
["Volontà Indomabile"] = {
190751,
208380,
323775,
324650,
324928,
},
["Olio per Armi Antivile"] = {
190755,
},
["Check for Players Aura - 30 Yards"] = {
190756,
},
["BOT - Universal Potion - 6.x"] = {
190757,
},
["Storm Visual"] = {
190758,
},
["Energizzazione Runa della Morte"] = {
190759,
192559,
},
["Zeradar Spawn Visual"] = {
190760,
},
["Zeradar Focus"] = {
190761,
},
["Watchers Powered Visual"] = {
190763,
},
["Onda d'Urto Psionica"] = {
190764,
},
["Murkidan Passive"] = {
190766,
190767,
},
["Attivazione Ologramma"] = {
190773,
},
["Estrazione Unguento"] = {
190775,
},
["Congiuntura di Socrethar"] = {
190776,
},
["Ashbringer Credit"] = {
190777,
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
["Viluova e Vilprosciutto"] = {
190788,
190829,
190834,
},
["6.1 Legendary Cinematic"] = {
190791,
190792,
},
["Enter the Illidari: Coilskar - Play Scene"] = {
190793,
},
["The Blades of the Fallen Prince Scene End"] = {
190794,
},
["Recupero Cadavere"] = {
190805,
1264787,
1275454,
},
["Rune Visual"] = {
190814,
223037,
320438,
320440,
320441,
320442,
376897,
376902,
376903,
376904,
},
["Esplosione Necrofaga"] = {
190816,
},
["Trappola Fatua"] = {
190820,
},
["Oscurità Distorta"] = {
190821,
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
["3% Credit"] = {
190839,
},
["2% Credit"] = {
190840,
193190,
},
["Enter the Illidari: Shivarra - Play Scene"] = {
190851,
},
["Eredità dei Ventolesto"] = {
190852,
190854,
406425,
406449,
},
["Meet Wrathion"] = {
190864,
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
["Chain Dummy Beam"] = {
190880,
},
["Kill Credit: Ebyssian"] = {
190885,
},
["Evocazione: Ser Maxwell Tyrosus"] = {
190886,
216037,
216261,
},
["Marchio degli Arcieri di Supporto"] = {
190889,
190893,
191007,
191024,
191380,
},
["Marchio del Satiro Nascosto"] = {
190890,
190894,
191008,
191025,
191080,
191259,
},
["Corno di Helheim"] = {
190895,
190896,
190906,
190911,
190916,
190920,
},
["Tiro dell'Incubo"] = {
190897,
},
["Evocazione: Oakin Toro Ferreo"] = {
190902,
190903,
},
["Benedizione di Yotnar"] = {
190904,
190905,
},
["Trial of Might Credit"] = {
190908,
},
["See Lalla Brightweave Teleporting"] = {
190912,
},
["Forma di Fantasma"] = {
190917,
199738,
199745,
207886,
267978,
},
["Vrykul Spirit Spawn Cosmetics"] = {
190918,
},
["Globi Guardiani"] = {
190919,
190921,
190940,
190942,
},
["Potere Sconfinato"] = {
190922,
190923,
},
["Red Shadowy Aura"] = {
190924,
},
["Evocazione: Ragno Famiglio"] = {
190926,
},
["Morte del Difensore dei Titani"] = {
190930,
},
["Possesso Testa di Yotnar"] = {
190939,
},
["Lancio Testa di Yotnar"] = {
190941,
},
["Scene Tracker"] = {
190944,
190964,
},
["Create Area Trigger - XP"] = {
190946,
},
["Evocazione: Dio-Sovrano"] = {
190947,
},
["Portale del Dio-Sovrano"] = {
190948,
},
["Dono del Depredatore"] = {
190949,
190954,
},
["Dono del Trovagemme"] = {
190950,
190955,
},
["Dono del Raccoglitore"] = {
190951,
190956,
},
["Dono del Macellaio"] = {
190952,
190957,
},
["Create Area Trigger - Rep"] = {
190961,
},
["Create Area Trigger - Artifact XP"] = {
190962,
},
["Create Area Trigger - Trade Mats"] = {
190963,
},
["Teletrasporto: da Caverna della Prova a Piccola Caverna"] = {
190967,
190983,
196790,
},
["Infuso Misterioso"] = {
190968,
},
["Infuso Misterioso Rimosso"] = {
190969,
},
["Erbalismo Rapido"] = {
190970,
255034,
},
["Estrazione Rapida"] = {
190971,
196938,
255037,
459794,
473168,
473176,
473177,
1279347,
},
["Falce delle Anime"] = {
190972,
190975,
194956,
205350,
256542,
258399,
287848,
288011,
288012,
288388,
},
["Scuoiatura Rapida"] = {
190973,
255038,
},
["Rilevamento Rapido"] = {
190974,
255039,
},
["Vilcinghiale Zannaletale"] = {
190977,
},
["Pugno dei Drogbar"] = {
190980,
},
["Erbalismo di Legion"] = {
190988,
265832,
},
["Estrazione di Legion"] = {
190989,
201706,
265850,
},
["Scuoiatura di Legion"] = {
190990,
265868,
},
["Rilevamento di Legion"] = {
190991,
},
["Attivazione Veglia delle Ombre"] = {
191036,
},
["Attivazione Grande Inverno"] = {
191040,
},
["Disattivazione Festività"] = {
191041,
},
["Freccia del Vento"] = {
191043,
},
["Controllo Potere Lunare"] = {
191046,
},
["test spell for patt"] = {
191047,
},
["Richiamo del Cacciatore"] = {
191048,
191070,
191323,
210642,
301722,
},
["Corsa in Acqua"] = {
191049,
301865,
},
["Statua Addormentata"] = {
191054,
191821,
},
["Call of the Hunter Periodic"] = {
191060,
},
["Raffica di Frecce del Vento"] = {
191061,
},
["Shadowy Ghost Cosmetic Spell Blue"] = {
191065,
},
["Suonatori di Tamburi Tauren"] = {
191069,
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
["Fulminatore di Faglia"] = {
191077,
222924,
},
["Braciere di Faglialuce"] = {
191078,
223297,
},
["Present Arms"] = {
191084,
191090,
},
["BOT - 10 Minute Drain"] = {
191085,
},
["Esilio a Rocciafonda"] = {
191088,
},
["Give Me Sight Beyond Sight: Clear Spectral Sight Cooldown"] = {
191092,
},
["Give Me Sight Beyond Sight: Cancel Periodic Trigger Aura"] = {
191096,
},
["Vortice da Lancio"] = {
191102,
},
["Eco dei Titani"] = {
191103,
},
["Velhari la Despota di Grande Inverno"] = {
191105,
},
["Eco di Helheim"] = {
191106,
},
["The Merry Reaver"] = {
191107,
},
["Evocazione: Navarrogg"] = {
191109,
191110,
192536,
192537,
206897,
206898,
233558,
233559,
},
["Give Me Sight Beyond Sight: Jace Darkweaver Option 1 Gossip"] = {
191126,
},
["Tempeste Turbinose"] = {
191127,
191149,
191160,
191162,
210845,
},
["Esecutore Antico di Grande Inverno"] = {
191128,
},
["Araldo Antico di Grande Inverno"] = {
191129,
},
["Monarca Antico di Grande Inverno"] = {
191130,
},
["Wolf Pack Attack: Critter Taunt 01"] = {
191133,
},
["Palla di Neve Selvaggia"] = {
191135,
},
["Conversazione al Rifugio degli Spiriti"] = {
191142,
195622,
},
["Generic Magic Invisibility"] = {
191143,
},
["Salvataggio Bambini"] = {
191145,
},
["Wolf Pack Attack: Critter Taunt 02"] = {
191147,
},
["Evocazione: Mayla Alto Monte"] = {
191148,
207991,
},
["Offerta Sacrificale"] = {
191151,
},
["Spirito di Morashu"] = {
191152,
},
["OLD - Teleport Warrior to Suicide Mission"] = {
191154,
},
["Ebonhorn Escort Control"] = {
191155,
191156,
},
["Risucchio Globo di Luce"] = {
191159,
191166,
191169,
191171,
},
["Evocazione: Vilsfera"] = {
191161,
},
["Dispersione Animale"] = {
191163,
196973,
},
["Globo di Neve"] = {
191165,
219624,
219626,
219643,
219644,
219645,
246235,
246236,
252267,
252268,
253969,
253973,
1216698,
},
["Ebonhorn Escort Clean Up"] = {
191172,
},
["Drogbar Weights - Overhead Press"] = {
191173,
235912,
},
["Vilinvisibilità"] = {
191174,
191175,
},
["Fulminatore Endotermico"] = {
191176,
},
["Kill Credit: Spoke with Odyn"] = {
191178,
},
["Regole del Torneo Attive"] = {
191180,
},
["Sparaneve"] = {
191181,
},
["Fel Creeper: Descend from Ceiling Web Channel"] = {
191183,
},
["Nova della Tempesta"] = {
191186,
191187,
382434,
382449,
385120,
390463,
390464,
390465,
},
["Nucleo Fiammeggiante"] = {
191192,
191193,
},
["Costume Formidabile da \"Alamorte\""] = {
191194,
},
["Costume da Gargoyle"] = {
191204,
191210,
},
["Costume da Nerubiano"] = {
191205,
191211,
},
["Costume da Wight"] = {
191206,
191208,
},
["Spazzata Fiammeggiante"] = {
191207,
233048,
252005,
255755,
288368,
},
["Sidro di Mele Gasato"] = {
191212,
},
["Palla di Neve Gialla"] = {
191214,
},
["Illusione: Stretta dell'Inverno"] = {
191215,
217452,
},
["Getting Heart Ripped Out"] = {
191217,
},
["Chieftain Escort Clean Up"] = {
191218,
},
["\"Piccino Festivo\""] = {
191219,
},
["Owl Statue Visual"] = {
191235,
191287,
191297,
},
["Introduzione alla Forgiatura di Fagliaroccia"] = {
191237,
},
["Cosmetic - Emote - Eat Cookie"] = {
191242,
},
["Forgiatura di Fagliaroccia Amatoriale"] = {
191243,
},
["Velocità delle Val'kyr"] = {
191245,
},
["Esilio di Alamorte"] = {
191254,
194994,
},
["Create Shipment - Shipyard - Destroyer - Tutorial 2"] = {
191256,
191372,
},
["Clear Valgrin Action Buttons"] = {
191257,
},
["Nightmare Imp Spawn"] = {
191262,
},
["Cosmetic - Bomb in Disguise"] = {
191277,
},
["Cosmetic - Dynamite Robot"] = {
191280,
},
["Nitropropulsore di Ferro"] = {
191282,
},
["Corno del Valore"] = {
191284,
228012,
228871,
228874,
},
["Dono Inusuale"] = {
191285,
191291,
191298,
191299,
},
["Mortaio Fiammeggiante"] = {
191289,
191290,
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
["Orders for Your Captains: Play Scene - Ashtongue"] = {
191315,
},
["Corno del Valhalla"] = {
191318,
191322,
191327,
},
["Progetto: Pettorale Corazzato di Fagliaroccia"] = {
191324,
},
["Soffio della Corruzione"] = {
191325,
191326,
199329,
199332,
337741,
339393,
339397,
339398,
1305395,
},
["Progetto: Guanti Lunghi di Fagliaroccia"] = {
191330,
},
["Progetto: Parazoccoli di Fagliaroccia"] = {
191331,
},
["Bomba Festiva"] = {
191332,
},
["Kill Credit: Naval Equipment Gossip"] = {
191333,
},
["Maestria: Compagno di Caccia"] = {
191334,
},
["Compagno di Caccia"] = {
191335,
191336,
201096,
376280,
},
["Elenco di Progetti: Forgiatura di Fagliaroccia Avanzata"] = {
191338,
},
["Uccisione Rapida"] = {
191339,
191342,
},
["Bomba Festiva Effetto"] = {
191340,
},
["Esplosione di Energia Arcana"] = {
191343,
},
["Vault Credit"] = {
191346,
},
["Kill Credit: Forged Weapon"] = {
191347,
},
["Progetto: Antibracci di Fagliaroccia"] = {
191348,
},
["Ira Cristallina"] = {
191350,
},
["Dreadlord Flight State"] = {
191351,
},
["Progetto: Gambiere di Fagliaroccia"] = {
191354,
},
["Leccarsi le Ferite"] = {
191379,
200561,
235060,
},
["Schegge Penetranti"] = {
191395,
191396,
191417,
191418,
191422,
226291,
226296,
226303,
226304,
226305,
259959,
259960,
370764,
370765,
},
["Scaltrezza Bestiale"] = {
191397,
},
["Play Scene: Gryan Tirion Funeral Speech"] = {
191398,
191399,
},
["Orders for Your Captains: Play Scene - Coilskar"] = {
191400,
},
["Tiro di Schianto"] = {
191401,
},
["Orders for Your Captains: Play Scene - Shivarra"] = {
191402,
},
["Vilrimbombi"] = {
191403,
},
["Controllo Lancio Palla"] = {
191404,
},
["Convocazione Reale"] = {
191405,
191467,
},
["Ferocia Bestiale"] = {
191413,
},
["Tenacia Bestiale"] = {
191414,
},
["Alba dei Morti Viventi"] = {
191415,
},
["Raggio del Tormento"] = {
191416,
},
["Vilsfrigolio"] = {
191423,
},
["Send Order Formation Celebration Event"] = {
191424,
},
["Cucciolo di Fauciacri"] = {
191425,
},
["Play Scene: Death Knight - Order Pronouncement Speech"] = {
191426,
},
["Evocazione: Svena"] = {
191431,
},
["Cleanup Clones"] = {
191445,
},
["Bang Bang Bang!"] = {
191447,
191448,
191468,
},
["Stop the Bombardment: Legion Devastator Fire"] = {
191454,
},
["Quest Credit - Leyweaver Erenyi"] = {
191458,
},
["Forgiatura di Faglia dei Corno Ferreo"] = {
191462,
},
["Blade Dancer Spawn"] = {
191463,
},
["Runa Vantus - Ursoc"] = {
191464,
192808,
192860,
192891,
208843,
},
["Rinforzi degli Illidari"] = {
191466,
236780,
237196,
238015,
},
["Balzo Celeste: Dalaran"] = {
191473,
191474,
},
["Warrior Skyjump - Impact Visual"] = {
191477,
},
["Liberazione Signore della Battaglia Gaardoun"] = {
191481,
},
["BOT - 5 Minute Drain"] = {
191482,
},
["Portatore della Piaga"] = {
191485,
},
["Crociata Oscura"] = {
191488,
},
["Flagello Miscredente"] = {
191492,
191494,
},
["Tremori Terrestri"] = {
191499,
},
["Lava Infusa"] = {
191504,
},
["Elementalista"] = {
191512,
1260667,
},
["Cosmetic - Emote - Eat Snowball"] = {
191518,
},
["Seguace: Gran Signore Darion Mograine"] = {
191521,
},
["Maestria: Compagni Inseparabili"] = {
191528,
191529,
},
["Respinta del Buco Nero"] = {
191536,
},
["Disabilitazione Mischia"] = {
191541,
191585,
230045,
296344,
301621,
},
["Helheim"] = {
191542,
191543,
191558,
191559,
191560,
191806,
191835,
191849,
194496,
196024,
196025,
201147,
203081,
203154,
},
["Asso di Dominio"] = {
191545,
},
["Fertilizzante del Terrore"] = {
191546,
},
["Due di Dominio"] = {
191548,
},
["Tre di Dominio"] = {
191549,
},
["Quattro di Dominio"] = {
191550,
},
["Cinque di Dominio"] = {
191551,
},
["Sei di Dominio"] = {
191552,
},
["Sette di Dominio"] = {
191553,
},
["Otto di Dominio"] = {
191554,
},
["Mazzo del Dominio di Lunacupa"] = {
191563,
191654,
},
["Durata Letale"] = {
191565,
},
["Stop the Bombardment: Devastator Frost State"] = {
191568,
},
["Protezione degli Elementi"] = {
191569,
},
["Guarigione Sciamanica"] = {
191580,
191582,
191591,
},
["Spawn Evil Saris"] = {
191583,
},
["Resistenza Empia"] = {
191584,
389682,
},
["Piaga Virulenta"] = {
191587,
263691,
441277,
},
["Tatuaggi Runici"] = {
191592,
191593,
191594,
193872,
224466,
224467,
224468,
239106,
239107,
},
["Incubo Intrappolato"] = {
191596,
},
["Sintonia Terrestre"] = {
191598,
},
["Distruzione Radici"] = {
191601,
},
["Asso di Fuoco Infernale"] = {
191603,
},
["Due di Fuoco Infernale"] = {
191604,
},
["Tre di Fuoco Infernale"] = {
191605,
},
["Quattro di Fuoco Infernale"] = {
191606,
},
["Cinque di Fuoco Infernale"] = {
191607,
},
["Sei di Fuoco Infernale"] = {
191608,
},
["Sette di Fuoco Infernale"] = {
191609,
},
["Otto di Fuoco Infernale"] = {
191610,
},
["Mazzo del Fuoco Infernale di Lunacupa"] = {
191611,
191655,
},
["Brindisi con Boccale"] = {
191614,
},
["Asso di Promesse"] = {
191615,
},
["Due di Promesse"] = {
191616,
},
["Tre di Promesse"] = {
191617,
},
["Quattro di Promesse"] = {
191618,
},
["Cinque di Promesse"] = {
191619,
},
["Sei di Promesse"] = {
191620,
},
["Sette di Promesse"] = {
191621,
},
["Otto di Promesse"] = {
191622,
},
["Mazzo delle Promesse di Lunacupa"] = {
191623,
191656,
},
["Asso di Immortalità"] = {
191624,
},
["Due di Immortalità"] = {
191625,
},
["Tre di Immortalità"] = {
191626,
},
["Quattro di Immortalità"] = {
191627,
},
["Cinque di Immortalità"] = {
191628,
},
["Sei di Immortalità"] = {
191629,
},
["Sette di Immortalità"] = {
191630,
},
["Otto di Immortalità"] = {
191631,
},
["Mazzo dell'Immortalità"] = {
191632,
191657,
},
["Terrore dei Cieli Volteggiante"] = {
191633,
},
["Custode della Tempesta"] = {
191634,
205495,
214864,
320137,
350247,
383009,
392714,
392763,
},
["Portale Ctonio"] = {
191636,
191637,
},
["Ricognizione di Draenor"] = {
191645,
191646,
329284,
},
["Demon Hunter Start"] = {
191649,
193284,
223536,
},
["Evocazione: Adaira"] = {
191658,
},
["Carta di Lunacupa della Legione"] = {
191659,
192859,
192890,
},
["Aura del Mazziere"] = {
191661,
},
["Enter the Illidari: Summon Ashtongue Stalker"] = {
191662,
},
["Enter the Illidari: Shivarra - Soul Missiles 02"] = {
191664,
},
["The Gauntlet Event: Devastator Bombardment to Random StringID 01"] = {
191666,
},
["Bombardamento del Devastatore"] = {
191667,
243699,
243700,
245035,
245036,
246223,
246231,
250915,
250916,
251186,
251205,
1238442,
},
["Enter the Illidari: Summon Coilskar Sea-Caller"] = {
191668,
},
["The Gauntlet Event: Devastator Bombardment to Player"] = {
191669,
},
["Enter the Illidari: Summon Shivarra Destroyer"] = {
191671,
},
["Puzzo"] = {
191672,
191673,
},
["Progetto: Cintura Foderata di Fagliaroccia"] = {
191674,
},
["The Invasion Begins: Banner Planted Client-Side Scene"] = {
191677,
},
["Hatching Harpy Egg Aura"] = {
191679,
},
["Urto Uovo Covato di Arpia"] = {
191681,
},
["Eruzione Virulenta"] = {
191685,
},
["Lancio Anello di Roccia"] = {
191689,
},
["Progetto: Stivali di Fagliaroccia"] = {
191690,
},
["Fiamma Viola della Candela"] = {
191695,
197784,
},
["Lumenstone: Abandon"] = {
191699,
205642,
},
["Elenco di Progetti: Forgiatura di Faglia da Gran Maestro"] = {
191704,
},
["Utilizzo Canoa"] = {
191714,
},
["Furia delle Tempeste"] = {
191717,
},
["Presa Gravitazionale"] = {
191719,
191721,
465942,
465950,
465951,
465955,
465958,
466048,
466051,
1263403,
1263449,
1278245,
},
["Decorativo"] = {
191722,
309677,
312849,
313369,
313487,
313515,
313516,
313517,
313519,
313521,
313522,
313523,
398236,
398251,
},
["Carestia"] = {
191727,
327092,
},
["Guerra"] = {
191728,
327096,
},
["Esercito dei Dannati"] = {
191731,
276837,
317776,
1242294,
},
["Luccichio"] = {
191738,
212653,
227423,
228521,
228524,
236645,
1294067,
},
["Doppia Condanna"] = {
191741,
},
["Ripetizione Intelletto Arcano"] = {
191744,
},
["Flagello dei Mondi"] = {
191747,
191748,
},
["Giant Growth - 200%"] = {
191749,
},
["Balestra"] = {
191757,
334920,
},
["Necrobomba"] = {
191758,
},
["Richiamo Errante"] = {
191760,
},
["Ping Scout"] = {
191763,
324529,
},
["Sottovento"] = {
191769,
191770,
390865,
},
["Sopravento"] = {
191771,
191772,
},
["6.2 Shipyard - Tutorial Part 4 - Summon - Alliance"] = {
191776,
191796,
},
["Depredazione"] = {
191778,
228929,
243707,
243711,
1296412,
},
["Mod Scale 200%"] = {
191779,
},
["Vethir Convo"] = {
191780,
},
["Evocazione: Arator"] = {
191782,
1232071,
1232073,
1232341,
},
["Guardiano Ferito"] = {
191788,
},
["7.0 Dalaran - Apply Adverts to Player"] = {
191791,
},
["Duello 2"] = {
191793,
},
["Idoli della Piaga"] = {
191795,
191810,
},
["Vilspiriti"] = {
191800,
191892,
201173,
207971,
234152,
240327,
240329,
240340,
},
["Vethir Talk Trigger"] = {
191801,
191802,
193485,
193493,
},
["Scelta di Azsuna"] = {
191808,
},
["Scelta di Val'sharah"] = {
191809,
},
["Stormheim Chosen"] = {
191812,
},
["Scelta di Alto Monte"] = {
191813,
},
["Enable Rain Skybox"] = {
191815,
},
["Enable Lightning Skybox"] = {
191816,
},
["Silgryn Hunger State"] = {
191817,
},
["Esplosione Ponte"] = {
191819,
},
["Fantasma Addormentato"] = {
191820,
},
["Esplosione Furiosa"] = {
191823,
202765,
216833,
},
["Teschio del Capo"] = {
191824,
201095,
},
["Fame di Thalyssra"] = {
191825,
},
["Incursione di Pietra"] = {
191826,
191834,
191836,
191852,
191854,
},
["Distruzione Vilspargitore"] = {
191827,
207501,
},
["7.0 Dalaran - Angry Dog"] = {
191828,
},
["Spirito Festivo"] = {
191830,
},
["Grapple Credit"] = {
191831,
},
["7.0 Dalaran - Rince Winded - Summon Angry Dog"] = {
191832,
},
["Sparizione Guardie Non Festive"] = {
191838,
},
["Check For Tank"] = {
191842,
},
["Fiore Commemorativo"] = {
191846,
},
["Shieldmaiden Spawn Cosmetics"] = {
191851,
},
["Fiamme Furiose"] = {
191853,
202919,
394044,
394045,
394073,
},
["Ferita Tossica"] = {
191855,
},
["7.0 Dalaran - Angry Dog Interact"] = {
191860,
},
["Potere del Maelstrom"] = {
191861,
191877,
},
["Molten Regeneration [NEEDS VISUAL]"] = {
191862,
},
["Stendardo della Spada d'Ebano"] = {
191864,
},
["Nessun Teschio"] = {
191872,
},
["Evocazione: Rosalyn"] = {
191874,
},
["Rosalyn è Vicina"] = {
191875,
},
["Demon Detainment: Weaken Demon 02"] = {
191879,
},
["Demon Detainment: Weaken Demon 01"] = {
191880,
},
["Pentassalto"] = {
191883,
191884,
191885,
},
["Folata di Venti"] = {
191894,
328748,
343819,
347647,
},
["Animation Test - ArtMainLoop"] = {
191895,
192574,
},
["Olmyr The Enlightned - Spawn Cosmetics"] = {
191899,
},
["Guscio Scheggiato"] = {
191904,
},
["Detenzione"] = {
191905,
191925,
205596,
348003,
},
["Piccone di Ronos"] = {
191910,
},
["Animation Test - ArtFistsLoop"] = {
191912,
192575,
},
["Animation Test - ArtDualLoop - Glaives"] = {
191913,
},
["Animation Test - ArtBowLoop"] = {
191914,
192577,
},
["Zucchero Kandinsky"] = {
191920,
},
["Death Knight - Order Formation"] = {
191921,
218548,
},
["Trasformazione: Spezzatore della Terra"] = {
191923,
},
["Potenziamento Mistico: Sacro"] = {
191924,
192133,
192152,
},
["Effetto Runa"] = {
191926,
},
["Solsten - Spawn Cosmetics"] = {
191932,
192147,
},
["Saluti da Amal'thazad"] = {
191936,
191984,
},
["Addomesticamento Arru"] = {
191937,
},
["Saluti di Dama Alistra"] = {
191939,
191986,
},
["Saluti di Ser Thorval"] = {
191940,
191985,
},
["Assalti Oscuri"] = {
191941,
204151,
215658,
215659,
363073,
457166,
457168,
},
["Metodo d'Estrazione: Deposito di Fagliaroccia"] = {
191943,
191947,
191950,
},
["Metodo d'Estrazione: Vena di Fagliaroccia"] = {
191944,
191951,
191952,
},
["Metodo d'Estrazione: Fagliaroccia Vivente"] = {
191945,
191953,
191954,
},
["Metodo d'Estrazione: Deposito di Vilardesia"] = {
191956,
191957,
191958,
},
["Metodo d'Estrazione: Vena di Vilardesia"] = {
191959,
191961,
191963,
},
["Lancia Uncinata"] = {
191960,
191972,
191980,
192024,
194673,
194674,
198927,
201238,
215400,
265376,
},
["Scheggia d'Assedio"] = {
191962,
},
["Metodo d'Estrazione: Vilardesia Vivente"] = {
191964,
191965,
191966,
},
["Brontolino"] = {
191967,
},
["Metodo d'Estrazione: Zolfo Infernale"] = {
191968,
191969,
191971,
},
["Dardo Arcuato"] = {
191976,
191978,
218531,
},
["Warrior Fake Death and Summon"] = {
191979,
205720,
},
["Scoppio Gelido"] = {
191982,
191988,
191990,
285173,
285177,
285179,
285181,
285184,
334418,
334419,
336046,
336047,
336148,
336149,
336282,
336313,
352378,
352379,
352380,
352381,
356249,
},
["Picchiata Teletrasporto Guerriero"] = {
191983,
193446,
},
["Cancel Scene"] = {
191991,
200644,
},
["Ritorno Spirito"] = {
191993,
191996,
},
["Energie Oscure"] = {
191999,
204153,
204154,
},
["Potenziamento Mistico: Tuono"] = {
192008,
192132,
192150,
},
["Amateur Hour: Hunter Invis"] = {
192009,
},
["Evocazione: Prole d'Idra"] = {
192010,
},
["Seguace di Stanza: Ser Maxwell Tyrosus"] = {
192011,
},
["Seguace di Stanza: Vendicatore Boros"] = {
192012,
},
["Seguace di Stanza: Aponi Manto Chiaro"] = {
192013,
},
["Lanterna dell'Oscurità"] = {
192015,
192019,
195460,
199825,
228619,
228621,
},
["Manto della Concentrazione"] = {
192016,
},
["Lancia di Luce"] = {
192017,
198058,
198059,
198060,
198072,
198284,
198285,
198396,
200988,
202054,
202055,
202058,
214203,
221872,
227697,
227712,
227785,
228870,
233270,
406977,
406978,
406979,
406980,
423111,
423113,
423115,
423116,
441717,
},
["Ysera Combat Check"] = {
192025,
192026,
},
["Anime Vorticanti"] = {
192032,
241118,
241645,
242898,
},
["Seguace di Stanza: Dama Liadrin"] = {
192036,
},
["Espulsione Luce"] = {
192044,
192048,
192067,
192070,
192095,
192102,
214198,
214200,
228028,
228029,
228030,
},
["Apparizione Beccoscuro"] = {
192045,
},
["Aura Rituale"] = {
192051,
231328,
231333,
},
["Grida di Disperazione"] = {
192061,
},
["Effetto Ossa"] = {
192062,
},
["Mograine's Oath Quest Complete"] = {
192064,
},
["Magnar Conversation Finale"] = {
192065,
},
["Ali ai Piedi"] = {
192066,
197166,
362510,
},
["Evocazione: Effetto Ossa"] = {
192069,
},
["Totem del Soffio di Vento"] = {
192077,
192078,
243002,
243003,
},
["Salto sulla Rocca Celeste"] = {
192084,
192085,
216016,
},
["Soffocamento della Bestia dell'Incubo"] = {
192086,
},
["Spirito Leggiadro"] = {
192088,
314280,
},
["Segatronchi Inattivo"] = {
192093,
},
["Elementale Destabilizzato"] = {
192101,
},
["Recupero Lama"] = {
192105,
192107,
},
["Frantumazione Rituale"] = {
192110,
197731,
},
["Grido Frantumante"] = {
192115,
192116,
235969,
236515,
236772,
238418,
255776,
257732,
},
["Calcio all'Esca"] = {
192117,
},
["Rialzarsi!"] = {
192118,
},
["Consumo Razioni"] = {
192119,
},
["Benedizione della Fiera della Notte"] = {
192122,
},
["Duel Aura Check"] = {
192124,
},
["Potenziamento Mistico: Braccatore"] = {
192130,
},
["Ferimento"] = {
192131,
389956,
},
["On Felbat Wings: Unlearned Taxi Illidari Foothold --> The Fel Hammer"] = {
192136,
},
["Return to the Black Temple: Quest Completion"] = {
192140,
},
["Return to the Black Temple: Teleport"] = {
192141,
},
["Seguace: Nazgrel"] = {
192144,
},
["Rivelazione di Balnazzar"] = {
192145,
192146,
},
["Rottura Pietra"] = {
192148,
286008,
286009,
},
["Seguace: Lynore Sferzabrezza"] = {
192151,
},
["OPEN PLEASE"] = {
192154,
},
["Cancel Runestone Summon"] = {
192159,
192160,
192161,
},
["Filatore Spettrale"] = {
192162,
},
["Sacca di Ragni"] = {
192164,
192165,
},
["Sacca di Ragni Spettrali"] = {
192166,
192167,
},
["Banish (Blue) Chest"] = {
192168,
},
["Havi Conversation"] = {
192170,
},
["Macellazione"] = {
192171,
212436,
1234313,
1234317,
1252539,
},
["Mescolatura"] = {
192172,
192175,
251713,
256523,
257808,
259900,
259929,
279940,
311655,
391187,
391188,
391190,
412711,
425836,
427179,
464885,
464887,
464889,
},
["Tempesta Malvagia"] = {
192173,
},
["Mescolatura Stufato"] = {
192176,
},
["Ciclone Squarciante"] = {
192177,
192179,
192180,
192181,
192182,
192183,
192184,
},
["Teletrasporto: Navarrogg"] = {
192186,
246961,
},
["AI Brain - AI Need - Remove Need (Override Points)"] = {
192187,
},
["Free Altruis: Master"] = {
192192,
},
["Frammento della Volontà"] = {
192197,
192207,
},
["Verifica Contenuto"] = {
192199,
},
["Teletrasporto: Alto Monte"] = {
192201,
},
["Anima Miserabile"] = {
192209,
192212,
},
["Personal Clone Prevention Aura"] = {
192210,
192213,
239981,
239982,
},
["Maintain Summon Fragment"] = {
192216,
192488,
192491,
},
["Nessuna Guardia"] = {
192221,
223202,
},
["Totem del Magma Liquido"] = {
192222,
192223,
192226,
},
["Moneta dalle Mille Facce"] = {
192225,
},
["Their Numbers Are Legion: Bridge TH Conversation + Kill Credit"] = {
192228,
},
["Guardie delle Fogne"] = {
192229,
223203,
},
["Magma Liquido"] = {
192231,
},
["7.0 Dalaran - Apply Shopkeeper Greet Advert"] = {
192232,
},
["Pozione della Vilprotezione"] = {
192233,
},
["Fusione Elementale"] = {
192235,
},
["Progetto: Lingotto di Demonacciaio"] = {
192236,
},
["Progetto: Bracciali Foderati di Demonacciaio"] = {
192239,
},
["Attivazione PvP"] = {
192243,
},
["Disattivazione PvP"] = {
192244,
},
["Cosmetic Holding Barrier"] = {
192245,
},
["Tempesta Infuriante"] = {
192246,
210797,
372524,
372526,
},
["Catena di Furia"] = {
192247,
},
["Personal Clone Event A 1"] = {
192248,
},
["BOT - Player Health Regen"] = {
192251,
},
["Distruzione Mietitore d'Anime"] = {
192252,
195091,
201623,
231491,
},
["Their Numbers Are Legion: Soul Harvester Destroyed 02 - Missile"] = {
192256,
},
["Their Numbers Are Legion: Soul Fragment, Demon Variant"] = {
192258,
},
["Dummy Burrow"] = {
192259,
192301,
},
["Marchio del Predatore"] = {
192260,
193548,
193564,
195696,
335111,
335112,
335113,
},
["Generic - Timer Aura - Duration from Points (Override in Milliseconds)"] = {
192261,
},
["Illidari Morenti"] = {
192264,
},
["Incoraggiamento del Maestro"] = {
192265,
},
["Riverbend Approach"] = {
192268,
},
["Raccolta Pezzi di Tartaruga"] = {
192273,
},
["Enter the Illidari: Ashtongue - Quest Complete"] = {
192275,
},
["Raccolta Campioni di Sangue"] = {
192276,
},
["Dummy Burrow End"] = {
192277,
},
["Structure Stabilizer Presence Test"] = {
192279,
},
["Evocazione: Koltira"] = {
192285,
192286,
192290,
},
["Banchetto di Occhi"] = {
192287,
192333,
},
["Evocazione: Seguace Cavaliere della Morte"] = {
192292,
},
["Teletrasporto: Sala dei Pilastri"] = {
192293,
},
["Structure Explosion on Random Bunny"] = {
192294,
},
["Structure Explosion on All Bunnies"] = {
192296,
},
["Maintain Summon Ashildir"] = {
192299,
192471,
},
["Dummy Burrow (2nd Effect)"] = {
192302,
},
["Despawn Ashildir"] = {
192308,
},
["7.0 Dalaran - Apply Reaction Advert to Player"] = {
192309,
},
["Lame Tossiche"] = {
192310,
269298,
269302,
1307348,
},
["Consegna Campioni"] = {
192313,
192314,
},
["Sparizione nelle Ombre"] = {
192323,
},
["Lame Bilanciate"] = {
192326,
201470,
},
["Seguace: Nazgrim"] = {
192332,
},
["Estrazione Tossine"] = {
192334,
},
["Generic - Timer Aura - Duration from Points (Override in Seconds)"] = {
192338,
},
["Ping Test"] = {
192339,
},
["Seguace: Thassarian"] = {
192341,
},
["Camminatore d'Ombra"] = {
192345,
},
["Maestro Assassino"] = {
192349,
255989,
256735,
470676,
},
["Their Numbers Are Legion: Soul Harvester - Soul Siphon"] = {
192352,
},
["Summon Lorna Taxi 1"] = {
192354,
},
["Evocazione: Evan O'shivers"] = {
192356,
},
["Larry Test 1"] = {
192360,
},
["Seme Corrotto"] = {
192361,
192371,
192383,
430046,
430047,
430048,
430050,
430426,
430430,
430431,
432845,
},
["Avvicinamento alla Mesa"] = {
192363,
213725,
},
["Summon Lorna Taxi 2"] = {
192364,
},
["Larry Test 2"] = {
192365,
},
["Summon Lorna Taxi 3"] = {
192368,
},
["Navarrogg Arrival Teleport"] = {
192369,
},
["Trascinamento Oggetto"] = {
192374,
247965,
},
["Explosion Ping"] = {
192375,
222056,
},
["Coltelli Avvelenati"] = {
192376,
192380,
},
["Addie XP Bar"] = {
192381,
195742,
197877,
},
["Fretta di Uccidere"] = {
192384,
242164,
},
["Seguace Ottenuto"] = {
192385,
192386,
},
["Maledizione delle Profondità"] = {
192388,
217146,
220565,
220570,
440622,
470588,
},
["Dominio di Helya"] = {
192395,
},
["Kill Credit: Level Up Journeyman"] = {
192396,
},
["Trasformazione Addie Praticante"] = {
192397,
},
["Raccolta Campioni di Morbo"] = {
192408,
},
["You Lost"] = {
192413,
},
["Cosmetic - EmoteEat Rat - EJL"] = {
192416,
},
["Cosmetic - SitGround"] = {
192417,
},
["Rapidità d'Ombra"] = {
192422,
},
["Impeto di Tossine"] = {
192424,
192425,
},
["Summon -  Charon's Key - Free Souls: Cursed Kvaldir"] = {
192426,
},
["Summon -  Charon's Key - Free Souls: Cursed Kvaldir - Follower"] = {
192429,
},
["Marchio del Personaggio"] = {
192430,
},
["Despawn Charon's Key"] = {
192435,
},
["Evocazione: Sfidante Guerrafondaio"] = {
192443,
192466,
},
["Pugnale Contaminato"] = {
192445,
192469,
},
["Teletrasporto: Val'sharah"] = {
192446,
},
["Perseveranza Tetra"] = {
192447,
},
["Scudo di Carne"] = {
192453,
207319,
212753,
319289,
319290,
319357,
323190,
323249,
338435,
338438,
341977,
341983,
356240,
},
["Rimozione Lama Contaminata"] = {
192456,
},
["Tagliavene"] = {
192457,
343451,
343770,
},
["Coagulopatia"] = {
192460,
391477,
391481,
},
["Putrefazione Totale"] = {
192464,
},
["Warbrave Oro Escort"] = {
192467,
192727,
205051,
},
["Fuga di Dargrul"] = {
192468,
},
["Piccolo Costume da Spaventapasseri"] = {
192472,
},
["Costato Putrefatto"] = {
192475,
},
["Teletrasporto: Flotta della Dama Oscura"] = {
192477,
},
["Test Subject"] = {
192478,
},
["Preparativi del Rituale"] = {
192482,
},
["Alga Marina"] = {
192483,
217128,
},
["Viltransizione"] = {
192484,
},
["Raccolta Estratto Distillato"] = {
192494,
},
["Trasporto Estratto Distillato"] = {
192496,
},
["Possesso Globo di Odyn"] = {
192498,
},
["Lancio Estratto"] = {
192499,
},
["Ping Chain Bunnies"] = {
192500,
},
["Cancel Fragment of Will"] = {
192509,
},
["Cancel Fragment of Might"] = {
192510,
},
["Cancel Fragment of Valor"] = {
192512,
},
["Appestato"] = {
192513,
203315,
250674,
250678,
341792,
341793,
343652,
400163,
},
["Danza dell'Oscurità"] = {
192514,
},
["Fragile"] = {
192517,
201523,
},
["Cancel Maintain Summon Ashildir"] = {
192518,
192684,
},
["Riproposta Spazzatura dei Sotterranei"] = {
192528,
},
["Cosmetic - Bear Swipe"] = {
192531,
},
["Nascita Verme"] = {
192532,
192534,
},
["Utilizzo Val'kyr"] = {
192541,
},
["Zanne Vampiriche"] = {
192542,
192543,
192544,
208793,
208794,
208795,
238686,
238687,
},
["Banchetto di Sangue"] = {
192548,
219711,
255239,
263235,
263236,
263295,
263801,
263803,
264747,
264753,
264757,
280426,
391386,
391389,
433537,
433825,
433827,
433828,
465275,
1308607,
1308610,
1308698,
},
["Visuale della Veglia delle Ombre"] = {
192556,
},
["Frantumazione Scheletrica"] = {
192558,
225062,
},
["Free Altruis: Check"] = {
192560,
},
["Ping Rotting Jailer"] = {
192564,
},
["Sete Implacabile"] = {
192567,
210081,
210083,
216019,
326982,
333119,
},
["Bocca dell'Inferno"] = {
192570,
},
["Animation Test - ArtDualLoop"] = {
192576,
},
["Potere di Aegwynn"] = {
192581,
193779,
211002,
},
["Raggio dell'Inquisitore"] = {
192596,
192597,
},
["Bombabolla"] = {
192598,
},
["Riapplicazione Estratto"] = {
192599,
},
["Spira del Dolore"] = {
192603,
},
["Before We're Overrun: Spire of Woe - Area Trigger"] = {
192604,
},
["Conversation: Illidan's Chamber Arrival"] = {
192605,
},
["Ashildir Talk Trigger"] = {
192606,
},
["Val'kyr Periodic"] = {
192616,
},
["Diluvio Massiccio"] = {
192617,
192619,
192620,
},
["Piroclastico"] = {
192621,
248604,
},
["Furia di Ra-Den"] = {
192623,
192624,
192625,
210167,
},
["Conversation: Combat A"] = {
192626,
},
["Conversation: Combat B"] = {
192627,
},
["Conversation: Combat C"] = {
192628,
},
["Inferno Vulcanico"] = {
192630,
205532,
205533,
},
["Acque Crescenti"] = {
192632,
192633,
216197,
288068,
289885,
314150,
314152,
314154,
314162,
},
["Kill Credit - Cursed Vrykul"] = {
192634,
},
["Bifrost"] = {
192635,
215634,
},
["Frantumazione della Tempesta"] = {
192636,
291558,
},
["Cattura Camola"] = {
192638,
},
["Camola Catturata"] = {
192639,
},
["Lanciapiaga"] = {
192641,
},
["Obliterum Test Conversation"] = {
192650,
},
["Esplosione Braciere"] = {
192655,
},
["Borsa di Trucchi"] = {
192657,
192661,
312411,
318128,
},
["Taglio Potenziato"] = {
192658,
194528,
},
["Council Credit"] = {
192659,
},
["Conversazione del Concilio"] = {
192662,
},
["Conversation: Argument"] = {
192663,
},
["Before We're Overrun: Fel Beam"] = {
192664,
196652,
196653,
196654,
},
["Egida della Legione"] = {
192665,
221754,
},
["Leaving Helheim Effect"] = {
192668,
},
["Teletrasporto: Uscita di Helheim"] = {
192669,
192670,
192671,
192672,
},
["Tornado Mistico"] = {
192673,
192675,
192679,
192680,
192681,
193014,
304170,
304171,
304172,
304175,
304176,
},
["Fel Somethingorother"] = {
192674,
},
["Levitate Bunny Eject"] = {
192676,
},
["Portale del Signore delle Fosse"] = {
192682,
},
["Ashildir Run Trigger"] = {
192683,
},
["Cancel Aura - Holding Charon's Key"] = {
192685,
},
["Bomba Demolitrice della Legione"] = {
192686,
192687,
},
["Interact: Uriah"] = {
192690,
},
["Tempeste Impetuose"] = {
192696,
198361,
},
["Valkyra Fly Visual"] = {
192699,
},
["Torrente di Anime"] = {
192714,
199514,
199515,
199516,
199519,
},
["Their Numbers Are Legion: Torrent of Souls Beam"] = {
192715,
},
["RIFIUTO!"] = {
192724,
192725,
},
["Assalti Folgoranti"] = {
192728,
192732,
192736,
192737,
192741,
192796,
192989,
192990,
376126,
384450,
384451,
388629,
391402,
397577,
434969,
473333,
1223916,
},
["Pergamena della Conoscenza Perduta"] = {
192729,
192730,
192731,
192748,
192749,
192802,
},
["Catapult AttackThrown"] = {
192733,
},
["Catapult Close"] = {
192734,
},
["Val'kyr Spawn Cosmetics"] = {
192735,
},
["Conversation: Gnome Pilot Banter"] = {
192738,
},
["Pool of Judgement: Play \"Harbingers\" Movie"] = {
192739,
},
["Pool of Judgement: Trigger Event"] = {
192740,
},
["Travestimento da Animale Convincente"] = {
192744,
194690,
194691,
194692,
194693,
195427,
},
["Presa di Helya"] = {
192747,
},
["Nascosto nelle Ombre"] = {
192750,
204461,
},
["Bengala di Segnalazione (Orda)"] = {
192755,
},
["Conversation: Khadgar"] = {
192756,
},
["Rovina dei Re"] = {
192759,
192760,
192853,
214320,
214905,
222062,
385627,
394095,
},
["Runa Vantus - Nythendra"] = {
192761,
192809,
192861,
192892,
208844,
},
["Runa Vantus - Il'gynoth, Cuore della Corruzione"] = {
192762,
192810,
192862,
192893,
208845,
},
["Runa Vantus - Draghi dell'Incubo"] = {
192763,
192811,
192863,
192894,
208846,
},
["Runa Vantus - Xavius"] = {
192764,
192812,
192864,
192895,
208847,
},
["Runa Vantus - Elerethe Renferina"] = {
192765,
192813,
192865,
192896,
208848,
},
["Runa Vantus - Cenarius"] = {
192766,
192814,
192866,
192897,
208849,
},
["Runa Vantus - Skorpiron"] = {
192767,
192815,
192867,
192898,
208850,
},
["Runa Vantus - Anomalia Cronomatica"] = {
192768,
192816,
192868,
192899,
208851,
},
["Runa Vantus - Trilliax"] = {
192769,
192817,
192869,
192900,
208852,
},
["Runa Vantus - Aluriel la Lama Incantata"] = {
192770,
192818,
192870,
192901,
208853,
},
["Runa Vantus - Tichondrius"] = {
192771,
192819,
192871,
192902,
208854,
},
["Runa Vantus - Mastro Botanico Tel'arn"] = {
192772,
192820,
192872,
192903,
208855,
},
["Runa Vantus - Krosus"] = {
192773,
192821,
192873,
192904,
208856,
},
["Runa Vantus - Astromante Etraeus"] = {
192774,
192822,
192874,
192905,
208857,
},
["Runa Vantus - Gran Magistra Elisande"] = {
192775,
192823,
192875,
192906,
208858,
},
["Runa Vantus - Gul'dan"] = {
192776,
192824,
192876,
192907,
208859,
235167,
},
["Kit per Romanzo Rosa"] = {
192804,
211981,
},
["Glifo - Trasparenza Spettrale"] = {
192838,
219669,
},
["Rito del Vilimp"] = {
192839,
219425,
},
["Glifo - Scintille"] = {
192840,
219573,
},
["Glifo - Oscuramento"] = {
192841,
219693,
},
["Glifo - Sentinella"] = {
192842,
},
["Glifo - Fulmine della Gru Crepitante"] = {
192843,
219513,
},
["Glifo - Raptor Spettrale"] = {
192844,
212631,
},
["Glifo - Bengala Sospeso"] = {
192845,
212462,
},
["Glifo - Antica Regina"] = {
192846,
212642,
},
["Glifo - Anime Viltoccate"] = {
192849,
219713,
},
["Glifo - Fiamme Crepitanti"] = {
192850,
219831,
},
["Glifo - Ali Paglierine"] = {
192851,
220083,
220179,
},
["Glifo - Ali Lacere"] = {
192852,
220221,
220226,
},
["Tarocco della Profezia"] = {
192854,
192855,
192856,
},
["Porzione di Mana Piccola"] = {
192857,
},
["Reputazione di Thalyssra"] = {
192858,
},
["10 Mana Antico"] = {
192922,
},
["Sangue dell'Assassinato"] = {
192923,
192925,
},
["Firma del Contratto"] = {
192924,
},
["Porzione di Mana Grande"] = {
192926,
},
["Porzione di Mana Gigante"] = {
192927,
},
["Teletrasporto: Ritorno a Huln"] = {
192934,
193751,
},
["Presa di Dargrul"] = {
192936,
195593,
195596,
195602,
},
["Vilmaestria"] = {
192939,
234244,
},
["Scatto Necrofago"] = {
192949,
192950,
192951,
},
["7.0 Dalaran - Push Advert - Mammoth Parade - BJI"] = {
192957,
},
["7.0 Dalaran - Impose Need - Mammoth Parade - BJI"] = {
192958,
},
["Tecnica: Glifi di Classe"] = {
192962,
},
["Council Conversation - Quest Accept"] = {
192965,
},
["Assalti Folgoranti Selezionati"] = {
192966,
},
["Lancio Frisbee"] = {
192968,
311889,
311922,
},
["Ritorno del Frisbee"] = {
192982,
},
["Aggiungi Valuta"] = {
192983,
},
["Urlo dell'Ira"] = {
192985,
},
["Sottrai Valuta"] = {
192994,
},
["Huln Flashback: Summon Vehicle"] = {
192995,
193750,
194244,
},
["Incisione Selvaggia"] = {
192997,
193237,
321818,
321819,
},
["Red Aura - Self"] = {
193000,
},
["Assetato di Sangue"] = {
193001,
214458,
},
["7.0 Dalaran - Mammoth Parade Initialize - BJI"] = {
193003,
},
["Tecnica: Tarocco della Profezia"] = {
193005,
193386,
193527,
},
["Prigione del Carceriere"] = {
193006,
193009,
193010,
193057,
193059,
203923,
},
["Profanatore del Bosco"] = {
193007,
},
["Colpo d'Arpione"] = {
193008,
193718,
193719,
193722,
225478,
},
["Carica di Sbudellamento"] = {
193016,
193091,
194564,
452828,
452830,
454726,
},
["Bolle Gassose"] = {
193018,
},
["Sintonia dell'Obliterum"] = {
193020,
},
["Obliterum Helper (DO NOT DISPLAY)"] = {
193021,
},
["Canalizzazione Potere Artefatto"] = {
193025,
},
["Nutrimento Thalyssra"] = {
193044,
193123,
223434,
},
["Potenziamento Thalyssra"] = {
193045,
193126,
},
["Esplosione Gassosa"] = {
193047,
214972,
},
["Tecnica: Glifo - Ali Paglierine"] = {
193049,
},
["Tecnica: Glifo - Anime Viltoccate"] = {
193050,
},
["Maremoto"] = {
193051,
193054,
193055,
},
["Evocazione: Drachi della Tempesta"] = {
193052,
},
["[DNT] Camera Shake"] = {
193053,
199586,
322075,
},
["Tempesta Curativa"] = {
193058,
215257,
},
["Duna di Sabbia"] = {
193060,
193061,
193064,
193066,
},
["Ping Thrall"] = {
193062,
193321,
},
["Luce Protettiva"] = {
193063,
193065,
198745,
1258877,
1258878,
},
["Generic Dismount Flyer Area Aura"] = {
193068,
369240,
},
["Canalizzazione Stanza del Vuoto"] = {
193071,
193084,
193087,
},
["Reuse"] = {
193072,
220042,
296052,
349124,
394533,
395149,
396240,
408169,
414369,
473970,
474567,
},
["Tempesta Imminente"] = {
193073,
1258587,
1258589,
1258591,
1258592,
1258593,
1258767,
1258768,
1258769,
1258770,
1258771,
1258892,
1284022,
1284023,
1284024,
1284025,
1284026,
1284027,
1284029,
1284030,
1284098,
1288778,
1289077,
1289204,
1289299,
1289333,
},
["Generic Teleport Safe Loc"] = {
193074,
},
["Generic Teleport Flying/Falling Player To Safe Loc Area Aura"] = {
193076,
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
["Spazzata dell'Emosuzione"] = {
193083,
193092,
},
["Baric's Ritual - See Runes"] = {
193086,
},
["Evocazione: Veicolo Finale"] = {
193094,
},
["TBC Timewalking Marker"] = {
193101,
196969,
},
["WLK Timewalking Marker"] = {
193102,
196970,
},
["Max-Level Quest Event Marker"] = {
193103,
},
["Skirmish Event Quest Marker"] = {
193104,
},
["Dungeon Event Quest Marker"] = {
193105,
},
["Battleground Event Quest Marker"] = {
193106,
},
["Pet Battle Event Quest Marker"] = {
193107,
196645,
},
["Potenziamento Pilastro del Maelstrom"] = {
193114,
},
["Lama della Luce"] = {
193115,
214081,
288791,
},
["Evocazione: Darahir"] = {
193122,
},
["Distruzione Guardia"] = {
193124,
},
["Nutrimento Silgryn"] = {
193129,
193130,
},
["Spawn Overseer Felorax"] = {
193131,
},
["Potenziamento Silgryn"] = {
193132,
193133,
},
["Evocazione: Mograine"] = {
193136,
193137,
312788,
312789,
325912,
444248,
454393,
},
["Tauren Pietrificato"] = {
193139,
},
["Seguace di Stanza: Gran Signore Darion Mograine"] = {
193140,
},
["Seguace di Stanza: Thassarian"] = {
193141,
},
["Seguace di Stanza: Koltira Plasmamorte"] = {
193142,
},
["Idolo della Rabbia"] = {
193143,
193144,
200933,
273809,
},
["Animation Test - ArtDualLoop - Sword + Shield"] = {
193156,
},
["Ritorno della Luce"] = {
193157,
1234861,
},
["Animation Test - ArtDualLoop - Swords"] = {
193158,
},
["Animation Test - ArtDualLoop - Daggers"] = {
193160,
},
["Animation Test - ArtDualLoop - Mace + Offhand"] = {
193161,
},
["Animation Test - ArtDualLoop - Maces"] = {
193162,
},
["Guardiano del Branco di Lupi"] = {
193170,
},
["Detonazione Elementale Potenziata dal Maelstrom"] = {
193172,
193197,
},
["Kill Credit: Illidari Prisoner"] = {
193174,
},
["7.0 Item - Vignette - Stormheim - Wolf Pack Proc"] = {
193179,
},
["What spell number are we on?"] = {
193181,
},
["Turbocarica"] = {
193187,
193188,
465456,
465462,
465463,
465497,
465503,
465506,
465507,
466124,
},
["5% Credit"] = {
193191,
197885,
},
["Calcio alla Coppa"] = {
193194,
193203,
},
["Fortezza Mentale"] = {
193195,
},
["Condotto della Tempesta"] = {
193196,
261746,
261747,
329530,
1217092,
1223529,
},
["Teletrasporto: Fuori dal Vuoto del Sacerdote"] = {
193198,
},
["Teletrasporto: Vuoto del Sacerdote"] = {
193199,
},
["Tell Player to Cast Elemental Blast"] = {
193200,
},
["Barracks Destroyed Text"] = {
193201,
193204,
},
["Malfurion Holdout Kill Credit"] = {
193202,
},
["Tichondrius Kill Credit"] = {
193212,
232584,
232585,
},
["Umbilicus Eternus"] = {
193213,
193249,
193320,
},
["Lama Danzante"] = {
193214,
193233,
193234,
193235,
228003,
228004,
228006,
228007,
229115,
241859,
241860,
241861,
241862,
247261,
247262,
247264,
247269,
247270,
423082,
423086,
423089,
423092,
423100,
423103,
423106,
423107,
},
["Gabbia Kvaldir"] = {
193215,
204001,
204002,
204003,
204005,
204057,
204058,
204059,
204060,
},
["Coppa di Vilsangue"] = {
193217,
},
["Eche'ro"] = {
193220,
},
["Equipaggiamento Lame da Guerra"] = {
193228,
193780,
},
["Our Last Hope: On Abandon"] = {
193230,
},
["Deviazione Venti della Gru"] = {
193231,
193232,
},
["Condivisione Salute"] = {
193241,
193242,
216895,
216896,
216897,
216898,
244098,
244103,
244711,
257743,
},
["Conversazione del Rifugiato"] = {
193246,
},
["Test State Spell"] = {
193247,
},
["Pergamene della Gru"] = {
193248,
193250,
},
["Get to High Ground - Abandon"] = {
193251,
},
["Preda Individuata"] = {
193252,
251987,
},
["Credit - Shard Collected"] = {
193253,
},
["Despawn"] = {
193254,
208488,
272919,
284807,
286159,
},
["Sanguinamento Abbondante"] = {
193261,
},
["Credit - Vethir Freed"] = {
193262,
},
["Ricordo della Natura"] = {
193264,
},
["Trasformazione: Ramponiere Maledetto dal Mare"] = {
193266,
},
["Afferra e Sferra"] = {
193268,
193276,
209824,
},
["Attivazione Fonte"] = {
193269,
193277,
193278,
},
["APRIRE, PER FAVORE"] = {
193272,
},
["Frantumazione Muro"] = {
193275,
209827,
},
["Figlio di Spaccacorna"] = {
193279,
},
["Vigore Vrykul"] = {
193283,
},
["Cancel Huln Charge"] = {
193286,
},
["Visione dei Vrykul"] = {
193287,
},
["Cosmetic - Alpha State 10%"] = {
193288,
272647,
},
["Repulsione della Nebbia"] = {
193289,
},
["Diario dell'Erbalista"] = {
193290,
},
["7.0 Stormheim - Vignette Reward - Head Squid - BJI"] = {
193291,
},
["Aethril"] = {
193292,
193293,
193294,
211262,
211268,
},
["Erbonirica"] = {
193295,
193296,
193297,
211263,
211269,
},
["Fiorvolpe"] = {
193298,
193299,
193300,
211085,
211264,
},
["Fjarnskaggl"] = {
193301,
193302,
193303,
211098,
211266,
},
["Rosa Lucestellare"] = {
193304,
193305,
193306,
211100,
211267,
},
["Vilpianta"] = {
193307,
193308,
193309,
211090,
211265,
},
["Lancio Barca Giocattolo Vrykul"] = {
193310,
},
["Dono di Aviana"] = {
193313,
296240,
},
["Roulette Assassina"] = {
193316,
208244,
285171,
315508,
473248,
1214909,
},
["Richiamo di Vethir"] = {
193327,
193328,
193329,
193330,
193336,
193341,
193342,
},
["Ricordo dello Spirito di Helheim"] = {
193333,
},
["Jump to Fury Scenario"] = {
193334,
193335,
232639,
232731,
232825,
},
["Morso di Fenri"] = {
193339,
193340,
},
["Template - Cone AoE Weapon % Damage"] = {
193343,
},
["Caosplosione"] = {
193344,
},
["Gemma Incrostata di Conchiglie"] = {
193345,
},
["Precisione Crudele"] = {
193357,
},
["Granmischia"] = {
193358,
315997,
1259469,
},
["Puntata Alta"] = {
193359,
},
["ABuczacki Test Spell (AJB)"] = {
193360,
},
["Ping Vethir"] = {
193362,
},
["Tecnica: Pergamena della Conoscenza Perduta"] = {
193363,
},
["Mana Vincolato"] = {
193366,
},
["Carboncin"] = {
193368,
},
["Negoziazioni coi Girini"] = {
193370,
194133,
},
["Richiamo del Vuoto"] = {
193371,
247795,
278218,
281032,
281033,
306169,
306365,
307376,
316826,
429553,
1221391,
1221395,
1221396,
1227304,
1239412,
1239413,
1239415,
1244497,
1244498,
1244500,
},
["Grido delle Profondità"] = {
193375,
193376,
},
["Portale Astrale"] = {
193377,
204688,
206486,
210252,
},
["Trappola di Erbalismo - Aethril"] = {
193378,
},
["Trappola di Erbalismo - Erbonirica (Salutare)"] = {
193379,
},
["Trappola di Erbalismo - Erbonirica (Incubo)"] = {
193380,
},
["Trappola di Erbalismo - Fiorvolpe"] = {
193381,
},
["Trappola di Erbalismo - Fjarnskaggl"] = {
193382,
},
["Trappola di Erbalismo - Rosa Lucestellare"] = {
193383,
},
["Trappola di Erbalismo - Vilpianta"] = {
193384,
},
["Bersagliato"] = {
193385,
464273,
},
["The Keystone: Quest Completion -  Play Metamorphosis Scene"] = {
193387,
},
["Emmigosa"] = {
193388,
},
["Clear Mirrors"] = {
193389,
},
["Started Turned Left"] = {
193390,
},
["Started Turned Right"] = {
193391,
},
["Svolta a Destra"] = {
193393,
259944,
271601,
1233906,
1239713,
},
["Activate Object - Custom"] = {
193405,
},
["Fune del Giocatore"] = {
193407,
},
["Evocazione: Antenato Irrequieto"] = {
193410,
},
["Player Teather Visual"] = {
193413,
},
["Ghost State V2 (Blue)"] = {
193414,
246418,
},
["Tecnica d'Erbalismo: Aethril (Grado 1)"] = {
193415,
},
["Tecnica d'Erbalismo: Aethril (Grado 2)"] = {
193416,
},
["Tecnica d'Erbalismo: Aethril (Grado 3)"] = {
193417,
},
["Tecnica d'Erbalismo: Erbonirica (Grado 1)"] = {
193418,
},
["Tecnica d'Erbalismo: Erbonirica (Grado 2)"] = {
193419,
},
["Tecnica d'Erbalismo: Erbonirica (Grado 3)"] = {
193420,
},
["Tecnica d'Erbalismo: Fiorvolpe (Grado 1)"] = {
193421,
},
["Tecnica d'Erbalismo: Fiorvolpe (Grado 2)"] = {
193422,
},
["Tecnica d'Erbalismo: Fiorvolpe (Grado 3)"] = {
193423,
},
["Tecnica d'Erbalismo: Fjarnskaggl (Grado 1)"] = {
193424,
},
["Tecnica d'Erbalismo: Fjarnskaggl (Grado 2)"] = {
193425,
},
["Tecnica d'Erbalismo: Fjarnskaggl (Grado 3)"] = {
193426,
},
["Tecnica d'Erbalismo: Rosa Lucestellare (Grado 1)"] = {
193427,
},
["Tecnica d'Erbalismo: Rosa Lucestellare (Grado 2)"] = {
193428,
},
["Tecnica d'Erbalismo: Rosa Lucestellare (Grado 3)"] = {
193429,
},
["Tecnica d'Erbalismo: Vilpianta (Grado 1)"] = {
193430,
},
["Tecnica d'Erbalismo: Vilpianta (Grado 2)"] = {
193431,
},
["Tecnica d'Erbalismo: Vilpianta (Grado 3)"] = {
193432,
},
["Gelatina Acquatetra"] = {
193434,
},
["Evocazione: Eche'ro"] = {
193436,
193437,
},
["Fall of Ysera Kill Credit"] = {
193441,
193519,
},
["ABuczacki Test Spell 2 (AJB)"] = {
193442,
},
["Air Bubble Area Trigger"] = {
193447,
},
["Shaman Events Debug"] = {
193450,
},
["Groviglio di Eche'ro"] = {
193464,
},
["Inchino"] = {
193466,
197431,
197434,
312977,
312981,
433684,
},
["Maestria: Tiratore Scelto"] = {
193468,
},
["Richiamo Eterno del Vuoto"] = {
193470,
336214,
336216,
344751,
344753,
},
["Contratto da Mercenario"] = {
193472,
193475,
1246360,
1246361,
1248320,
},
["I am THE DOOMHAMMER"] = {
193474,
},
["Asta di Luce"] = {
193476,
},
["Tecnica: Carta di Lunacupa della Legione"] = {
193479,
},
["Sfida a Re Tor"] = {
193481,
},
["Sfida a Re Ranulf"] = {
193482,
},
["Sfida a Re Bjorn"] = {
193483,
},
["Sfida a Re Haldor"] = {
193484,
},
["Sintonia con la Tempesta"] = {
193491,
197150,
197153,
211882,
},
["OLD -  Fly to Broken Shore"] = {
193492,
},
["Rivincita di Fathnyr"] = {
193495,
},
["Marea Incalzante"] = {
193497,
201977,
201981,
264820,
264825,
268690,
268691,
270892,
287519,
371425,
},
["Proc Rivincita di Fathnyr"] = {
193498,
},
["Coda per Ashran nella Fazione Avversaria"] = {
193499,
},
["Damage Self 20%"] = {
193500,
},
["Ritorno nel Valhalla"] = {
193501,
},
["Doomhammer Rocks Visual"] = {
193503,
},
["Vethir Land Trigger"] = {
193504,
},
["Vilbombardamento"] = {
193506,
193507,
194689,
221129,
221130,
221133,
221134,
221135,
234067,
234068,
235083,
235084,
235085,
235982,
235998,
242723,
242728,
242729,
244150,
244532,
244533,
244536,
245219,
246220,
251092,
251093,
337775,
337849,
345604,
360850,
360852,
360854,
360855,
371764,
389969,
389972,
389973,
},
["Schegge Pungenti"] = {
193508,
193509,
193511,
193512,
193999,
},
["Draghetto Tempestoso"] = {
193514,
},
["Valarjar Ghost Visual"] = {
193515,
},
["Evocazione: Torgus"] = {
193516,
193699,
},
["Nightmare Flight Test"] = {
193517,
},
["Havi Transform"] = {
193518,
},
["Start: Demon Hunters - Play Scene"] = {
193525,
},
["Evocazione: Tharillon"] = {
193528,
},
["Legno Morto"] = {
193529,
},
["Aspetto della Selva"] = {
193530,
},
["Stratagemma Segreto"] = {
193531,
394320,
},
["Focus Stabilizzato"] = {
193533,
193534,
},
["Tecnica: Romanzo Rosa"] = {
193542,
},
["Doomhammer Approach Aura"] = {
193544,
},
["Infusione Vilcristallo"] = {
193547,
},
["Bloodtotem War Harness Visual"] = {
193551,
},
["Evocazione: Esule Oscuro"] = {
193560,
193561,
},
["Evocazione: Camminatore dell'Incubo"] = {
193562,
},
["Pesce Pesante"] = {
193563,
},
["Sorgete, Caduti"] = {
193566,
193594,
203775,
},
["Pezzetto di Fiorvolpe"] = {
193567,
193568,
193569,
193570,
},
["Provocato!"] = {
193571,
463742,
},
["Demone del Mana Energizzato"] = {
193572,
},
["Evocazione: Volpe Frenetica"] = {
193573,
},
["Richiamo Lama"] = {
193575,
211068,
},
["Vincolo d'Anima"] = {
193582,
212107,
212108,
212110,
212112,
212129,
212130,
215259,
},
["Maree Dirompenti"] = {
193584,
},
["Istruzioni di Francis Serbacon"] = {
193586,
},
["Demone del Mana Potenziato"] = {
193588,
},
["Demone del Mana Empireo"] = {
193589,
},
["Teletrasporto: Introduzione a Suramar"] = {
193590,
},
["Ping Havi"] = {
193593,
},
["Nova Statica"] = {
193597,
220079,
},
["Turbine di Tentacolo"] = {
193598,
193599,
},
["Evocazione: Arcimago 2"] = {
193602,
},
["Tamponamento Inchiostro"] = {
193603,
},
["Assalto Doppio"] = {
193607,
257464,
257465,
270697,
271310,
277291,
277907,
317904,
317905,
329744,
329745,
389247,
413473,
413474,
470296,
470316,
1294571,
1294572,
1302194,
},
["Vilseme"] = {
193612,
193613,
193615,
},
["Catalizzazione Sequenza Arcana"] = {
193618,
},
["Istruzioni di Bill Scuotilance"] = {
193621,
},
["Martello di Khaz'goroth"] = {
193622,
194984,
194985,
},
["Gioco d'Ombre"] = {
193623,
},
["Fulmine in Eccesso"] = {
193624,
193625,
},
["Teletrasporto: Roccaforte di Scudo del Vento (Zona PvP)"] = {
193626,
},
["Teletrasporto: Avamposto di Lancia da Guerra (Zona PvP)"] = {
193627,
},
["Scatto Tenebroso"] = {
193628,
193630,
193634,
},
["Ira del Drago"] = {
193638,
193692,
193693,
193791,
193792,
193793,
193794,
193819,
250251,
},
["Morso sull'Osso"] = {
193639,
},
["Pianificazione Elaborata"] = {
193640,
193641,
},
["Pensieri di Pazzia"] = {
193647,
},
["Cosmetic - Knocked Out"] = {
193649,
193650,
},
["Backwards dash prototype"] = {
193653,
},
["Fiamma della Sofferenza"] = {
193661,
193662,
193706,
193708,
201149,
207509,
207510,
},
["Maledizione Aquila"] = {
193666,
},
["Lama Feroce"] = {
193668,
},
["Varchi Dimensionali di Base"] = {
193669,
193671,
193672,
193673,
193674,
193675,
193676,
193677,
},
["Grifalco Maledetto"] = {
193670,
},
["Backwards dash prototype B"] = {
193678,
},
["Tsunami di Acquebianche"] = {
193679,
},
["Cucciolo di Cornoceleste"] = {
193680,
},
["Spettro"] = {
193681,
195138,
216764,
243828,
243904,
244132,
468317,
},
["Nebbia dei Guardiani"] = {
193684,
},
["Fall of Ysera phase 2 to 3 play scene"] = {
193685,
},
["Squarcio Lacero"] = {
193686,
400941,
},
["Evocazione: Scolopacide"] = {
193687,
},
["Generic Teleport Flying/Falling Player To Safe Loc Area Aura (Draenor)"] = {
193690,
},
["Generic Teleport Safe Loc (Draenor)"] = {
193691,
},
["Destriero da Guerra Prestigioso"] = {
193695,
},
["Thud!"] = {
193697,
},
["Maledizione della Strega"] = {
193698,
193700,
193712,
193716,
193717,
193720,
194197,
263352,
},
["Preghiera Sacra"] = {
193703,
193715,
193725,
193734,
193741,
193823,
193835,
193836,
193855,
193858,
193881,
193882,
193961,
193962,
193994,
193995,
196600,
},
["Pronto a Correre"] = {
193707,
293893,
},
["Warrior Order Formation Scene"] = {
193709,
},
["Cancel/Complete Scene - Order Formation"] = {
193711,
},
["Nucleo Infernale Infuocato"] = {
193713,
193714,
241200,
241201,
},
["Riposizionamento Zen"] = {
193721,
},
["Permanent Feign Death (Dead, untrackable, Immune, Burned Visual - Fel)"] = {
193723,
},
["Viaggio Zen"] = {
193724,
193733,
},
["Ira di Aggramar"] = {
193735,
193736,
},
["Permanent Feign Death (Dead, untrackable, Immune, Burned Visual - Fel Flames)"] = {
193742,
},
["Egida di Aggramar"] = {
193743,
193765,
193769,
193781,
193783,
193940,
193983,
193988,
193991,
194001,
194043,
194126,
194214,
202709,
202711,
234083,
234104,
234114,
234125,
235062,
235065,
235072,
235469,
235485,
235486,
235550,
235552,
238406,
238410,
239349,
239350,
241387,
},
["Recupero Martelfato"] = {
193745,
193746,
193747,
193749,
},
["Tecnica: Glifo - Ali Lacere"] = {
193748,
},
["Varco per la Vilmartello"] = {
193752,
203582,
},
["Portale dei Sogni"] = {
193753,
204874,
208746,
293887,
},
["Richiamo dello Spirito dell'Aquila"] = {
193756,
194058,
194059,
194060,
205362,
},
["Dislocazione dei Naaru"] = {
193757,
205041,
},
["Rituale del Ritorno"] = {
193758,
205573,
},
["Teletrasporto: Sale dei Guardiani"] = {
193759,
204287,
214991,
216920,
},
["Lama Contaminata"] = {
193760,
},
["Punto d'Estrazione"] = {
193761,
202535,
},
["Ira Consumata"] = {
193763,
},
["Sguardo di Aegwynn"] = {
193764,
},
["Esplosione Scintilla"] = {
193766,
193770,
},
["Cosmetic - Spell Visuals Test"] = {
193771,
},
["Raccolta Campioni di Radice"] = {
193775,
},
["Estrazione Campioni"] = {
193776,
201044,
},
["Crescita Aethril"] = {
193784,
193809,
},
["Crescita di Erbonirica"] = {
193785,
193810,
},
["Crescita di Fiorvolpe"] = {
193787,
193811,
},
["Crescita di Fjarnskaggl"] = {
193788,
193812,
},
["Crescita di Rosa Lucestellare"] = {
193789,
193813,
},
["Crescita di Vilpianta"] = {
193790,
193814,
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
["Teletrasporto: Mercanti PvP di Scudo del Vento"] = {
193807,
},
["Teletrasporto: Mercanti PvP di Lancia da Guerra"] = {
193808,
},
["Ashran Abbandonata di Recente"] = {
193816,
},
["Ragnarok"] = {
193826,
193827,
193828,
193845,
202494,
},
["Stivale Rotante Appuntito"] = {
193832,
},
["Arma del Murloc"] = {
193834,
},
["Benedizione del Sommo Padre"] = {
193837,
},
["Fuoritempo"] = {
193838,
},
["Tatuaggio"] = {
193839,
},
["Frenesia del Cuore Infranto"] = {
193843,
},
["Divisione"] = {
193852,
347249,
347414,
1245634,
},
["Inchiostro dei Parlaossa"] = {
193854,
},
["Calcio alla Scodella"] = {
193856,
209991,
},
["Grazia di Eonar"] = {
193857,
193859,
193871,
193873,
},
["Grazia Divina di Elune"] = {
193860,
},
["Grazia Svanita"] = {
193867,
},
["Teletrasporto Interno"] = {
193869,
},
["Abolisci Magia"] = {
193874,
196297,
196352,
196360,
},
["Elasticità Mentale"] = {
193877,
195305,
213540,
213546,
213549,
213552,
213555,
},
["Iniziativa"] = {
193878,
213539,
213541,
213547,
213550,
213553,
213556,
225596,
269343,
388108,
391215,
1261044,
1261108,
},
["Filo del Discorso"] = {
193879,
195637,
195640,
213542,
213545,
213548,
213551,
213554,
228775,
},
["Disco di Norgannon"] = {
193880,
},
["Fuga Zen"] = {
193889,
194151,
},
["Distruzione Vilpietra"] = {
193890,
},
["DH_Template_Passive"] = {
193891,
},
["Clone d'Ombra"] = {
193892,
193893,
193894,
193895,
197701,
209233,
209234,
209235,
219083,
219085,
227652,
227653,
227654,
249072,
249073,
324979,
325169,
325444,
325928,
326199,
326698,
331820,
332281,
347280,
},
["Evocazione: Famiglio del Cacciatore - Zampalunga"] = {
193917,
},
["A Final Offer: Kil'jaeden Base FX"] = {
193920,
},
["Impalamento Scheggia"] = {
193941,
},
["Pozzanghera Melmosa"] = {
193942,
194006,
},
["Broot"] = {
193943,
},
["Creazione Trappola con Campo Statico"] = {
193945,
},
["Huln Flashback: Eche'ro Found"] = {
193946,
},
["Vichingo Murloc"] = {
193947,
193948,
193949,
193950,
},
["Sputo Uncinato"] = {
193951,
275113,
},
["Ragnatela Uncinata"] = {
193953,
193956,
215023,
260044,
},
["Orso"] = {
193954,
1266182,
},
["Dust Bunny Visual"] = {
193955,
},
["Impatto Lancio Barca Giocattolo Vrykul"] = {
193957,
},
["Trappola per Orsi Kvaldir"] = {
193958,
},
["Storia Dimenticata"] = {
193959,
},
["Furia di Golganneth"] = {
193960,
245933,
246488,
246489,
246739,
246763,
246769,
246770,
246772,
258065,
260806,
},
["Armamenti Vrykul"] = {
193965,
193971,
193974,
},
["Rasoi"] = {
193967,
193968,
193969,
193973,
207174,
},
["Camuffamento da Mercenario"] = {
193970,
},
["Sfinimento Titanico"] = {
193972,
},
["Skovald in Conversazione"] = {
193975,
201938,
},
["Evocazione: Da-Nel"] = {
193978,
224344,
},
["Effetto Fuoco"] = {
193981,
},
["Tempesta Imminente 1"] = {
193982,
},
["Cosmetic - Channel - Shackled Spirit Beam"] = {
193990,
},
["Baluardo di Khaz'goroth"] = {
193993,
194012,
},
["Vigore Revocato"] = {
193996,
},
["Ombre Striscianti"] = {
194002,
232664,
232672,
234369,
234370,
234382,
},
["Brividi di Paura"] = {
194005,
},
["Test for the Aegis"] = {
194008,
},
["Test for Aegis"] = {
194009,
},
["Manuale del Predatore"] = {
194013,
},
["Ghost State V2 (Blue w/ Alpha)"] = {
194014,
310785,
},
["I had the Aegis"] = {
194015,
},
["Corruzione del Vuoto"] = {
194016,
307019,
313283,
316821,
316822,
427329,
427433,
427461,
430511,
449292,
464919,
471002,
471024,
1237906,
1239052,
1256268,
1262937,
},
["Fermezza Mentale"] = {
194018,
194022,
377065,
377066,
},
["Before the Storm Credit"] = {
194020,
},
["Vivere nell'Ombra"] = {
194024,
194025,
},
["Pensieri Sinistri"] = {
194026,
},
["7.0 Stalker's Mark Special Loot - JPCH"] = {
194028,
},
["Free Kayn: Master"] = {
194029,
},
["Summon Dust Bunny"] = {
194044,
},
["Attachment Test"] = {
194045,
},
["Rylak Spettrale Rapido"] = {
194046,
},
["Dardo di Thalyssra"] = {
194047,
},
["Quiescente Arcano"] = {
194049,
237253,
},
["Frenesia di Morte"] = {
194053,
},
["Visione del Predatore"] = {
194054,
},
["Raffica di Dardi di Thalyssra"] = {
194055,
195220,
195235,
},
["Scarica di Pietra"] = {
194056,
},
["Impacchettamento Beni"] = {
194057,
},
["Ping Nearby Stag"] = {
194061,
},
["Richiamo del Cervo"] = {
194062,
},
["Amore di Mamma"] = {
194064,
194070,
194071,
216319,
216320,
239859,
239860,
239863,
},
["Vilerba"] = {
194073,
194091,
203527,
211833,
216689,
218157,
232128,
232129,
232130,
247267,
},
["Gravità"] = {
194074,
194081,
213038,
213039,
213040,
1227548,
1228525,
1261173,
1261174,
1273103,
1273105,
},
["Sogni del Tormento"] = {
194085,
},
["Cosmetic - Kvaldir Fog Shield"] = {
194087,
},
["Huln Kill Stack"] = {
194094,
},
["Scarica Infernale"] = {
194098,
194100,
},
["Soffio di Bile"] = {
194099,
},
["Poltiglia Velenosa"] = {
194101,
194102,
1276341,
1276343,
1276344,
1276345,
1276346,
1277039,
1277097,
1281911,
1281912,
},
["Contusione Velenosa"] = {
194106,
},
["Skyhorn War Harness Visual"] = {
194109,
},
["Dono della Tempesta"] = {
194110,
},
["Recupero Egida"] = {
194112,
},
["Huln Flashback: Huln Eche'ro Credit"] = {
194115,
},
["Cinderwitch Phase"] = {
194117,
},
["Squartamento Frenetico"] = {
194118,
},
["Autorallentamento"] = {
194125,
},
["7.0 Dalaran - Shoe Shiner Disappear"] = {
194127,
},
["Invocatrice delle Tempeste Mylra"] = {
194134,
194212,
218153,
},
["Mylra Mount and Earth Shield Check Aura"] = {
194135,
},
["Urto Disorientante"] = {
194136,
194138,
194139,
},
["Fel Stone Destruction Event"] = {
194141,
},
["Mod Scale -80%"] = {
194145,
},
["Ologramma della Legione"] = {
194150,
},
["Dissolvenza Fuga Zen"] = {
194152,
},
["Emersione Antica"] = {
194159,
},
["Cuoio Pellesalda"] = {
194161,
194162,
194163,
},
["Elettroscaglia"] = {
194164,
194165,
194166,
},
["Dente Intatto"] = {
194170,
},
["Artiglio Intatto"] = {
194171,
},
["Orrore dell'Incubo"] = {
194172,
},
["Massacro di Legion"] = {
194173,
},
["Diario di Scuoiatura"] = {
194174,
},
["Evocazione: Ologramma"] = {
194177,
231698,
},
["Chiamata del Protettore Antico"] = {
194178,
},
["Sfera della Pazzia"] = {
194179,
194182,
194200,
194225,
194230,
194238,
},
["Before the Storm - Abandon"] = {
194181,
197174,
197175,
},
["Totem del Magma di Mylra"] = {
194183,
194188,
},
["Morso Orrorifico"] = {
194184,
},
["Totem del Magma di Mylra Passivo"] = {
194187,
},
["Ragno Sorpresa"] = {
194189,
},
["It's You Surprise"] = {
194195,
},
["Conquista delle Spade da Guerra"] = {
194198,
194199,
194201,
},
["Squartamento di Legion"] = {
194203,
},
["6TD_Web_B03 State"] = {
194204,
},
["Gelo della Corona di Ghiaccio"] = {
194206,
},
["Vilspuntoni"] = {
194208,
194211,
194217,
194219,
194297,
199094,
199096,
199099,
199104,
199188,
199447,
240222,
240224,
240225,
},
["Caduta di Ysera"] = {
194213,
232602,
298921,
},
["Falce Cosmica"] = {
194216,
194218,
194666,
194667,
198580,
205330,
227038,
},
["Scheggia Penetrante"] = {
194220,
194221,
1216204,
},
["Canzone di Morte"] = {
194228,
194241,
215588,
},
["Evocazione: Servitore Incatenato"] = {
194231,
},
["Strappo Fatuo"] = {
194232,
194235,
194668,
198724,
198726,
198727,
199457,
200304,
219057,
},
["Specchio Fuoritempo"] = {
194233,
194812,
},
["Sovraccarico della Riaccensione"] = {
194234,
},
["Specchio Interdimensionale"] = {
194236,
194292,
194334,
194335,
194342,
194343,
194351,
194368,
194371,
194372,
194373,
194374,
194388,
194389,
194395,
194396,
194399,
194400,
194404,
194405,
194409,
194410,
194411,
194412,
194416,
194420,
194491,
194492,
194518,
194520,
195307,
195308,
195818,
195819,
},
["Paranoia Piroclasmica"] = {
194239,
},
["Aura Infetta"] = {
194243,
},
["Canto di Morte"] = {
194245,
},
["Evocazione: Aviash"] = {
194255,
194256,
194359,
198214,
198216,
283259,
283264,
},
["Evocazione: Lasan Corno Celeste"] = {
194258,
},
["Servitore Incatenato"] = {
194259,
194260,
},
["The Witchqueen - Clean Up"] = {
194263,
},
["Cattura del Kodo"] = {
194264,
194271,
},
["Bastone Esplosivo di Nitronite"] = {
194267,
194268,
194270,
194299,
194302,
194303,
194304,
194307,
194336,
194337,
},
["Dolore Contorto"] = {
194273,
194274,
},
["Lancio Accetta della Viverna"] = {
194275,
},
["Triboli"] = {
194278,
352936,
353071,
357306,
453458,
453459,
453460,
453461,
453462,
453464,
453465,
453466,
453467,
453468,
453469,
459998,
460004,
460005,
460006,
1294900,
1294910,
1294916,
1294917,
1294925,
1309846,
1309850,
1309856,
1315057,
},
["Evocazione: Sacerdotessa Driana"] = {
194285,
},
["Riattivazione Costrutto Arcano"] = {
194290,
},
["Vilmaialino"] = {
194294,
},
["Condannato alla Punizione"] = {
194296,
},
["Impatto Ascia"] = {
194300,
},
["Vampate di Fuoco"] = {
194313,
},
["Consunzione Inestinguibile"] = {
194314,
},
["Traslazione Cauterizzante"] = {
194316,
194318,
280015,
280173,
280177,
},
["Soffio Orrido"] = {
194317,
231340,
231351,
231353,
231354,
231356,
231359,
},
["Test Periodc"] = {
194322,
},
["Hidden No More: Eye Beam 01 [Male]"] = {
194326,
},
["Incantamento Piretico"] = {
194329,
194331,
},
["Gelatina Paffuta"] = {
194330,
},
["Beamed"] = {
194333,
},
["Reward 1 Invasion Credit"] = {
194338,
},
["Tempesta Imminente 2"] = {
194339,
},
["Tempesta Imminente 3"] = {
194340,
},
["Tempesta Imminente 4"] = {
194341,
},
["Smantellamento"] = {
194349,
237243,
248566,
248593,
248594,
248595,
251834,
314081,
314155,
314170,
359282,
386488,
386490,
390515,
1245653,
1254825,
},
["Rimozione Focus"] = {
194350,
},
["Geth'xun Attempts to Grab Doomhammer - Scene"] = {
194353,
},
["Aura Incupita"] = {
194354,
},
["Fortuna Nera"] = {
194356,
},
["Ragno della Culla"] = {
194357,
},
["Tensione"] = {
194361,
194370,
342614,
},
["Scene Cleanup"] = {
194362,
228584,
},
["Hidden No More: Eye Beam 02"] = {
194366,
},
["Hidden No More: Quest Abandon"] = {
194376,
},
["Nebbia Onirica"] = {
194377,
},
["Eco Senza Tempo"] = {
194380,
194391,
194671,
},
["Affinità di Faglia"] = {
194383,
},
["Gufo Guardanotte"] = {
194393,
},
["Inizio Melma di Fosky"] = {
194394,
},
["Via del Cobra"] = {
194397,
},
["Radici in Decomposizione"] = {
194401,
373897,
373899,
},
["Cobra Sputante"] = {
194407,
237838,
257891,
},
["Deathwing Fiery Ghost Visual"] = {
194413,
},
["Gabbia dell'Anima"] = {
194414,
194426,
200063,
304276,
304279,
307845,
307846,
324457,
324458,
327651,
},
["Suramar Cinematic"] = {
194415,
},
["Infusione di Saylanna"] = {
194417,
194418,
194419,
},
["Rimozione Infusione di Saylanna"] = {
194422,
},
["Skull Artifact Visual"] = {
194428,
},
["Tramortimento della Piaga"] = {
194436,
},
["Barile Pieno"] = {
194442,
194443,
214428,
},
["Lancia di Eyir"] = {
194444,
194454,
},
["Visione di Scaglie"] = {
194448,
},
["Vilspruzzo"] = {
194452,
418034,
1253811,
1253813,
},
["Bomba Disorientante"] = {
194457,
194458,
},
["Volontà dell'Alta Lama"] = {
194462,
},
["Dragofalco dell'Eclisse"] = {
194464,
},
["Convalescenza"] = {
194465,
194507,
},
["Trasferimento Varco"] = {
194471,
194474,
194477,
194479,
},
["Teletrasporto: Ritorno da Huln"] = {
194472,
194587,
},
["Runa Sacra"] = {
194475,
194476,
1327807,
1327832,
1327833,
1327834,
1328016,
},
["Lancio Bendaggio"] = {
194478,
},
["Marchio dei Linguamorta"] = {
194481,
},
["Evocazione: Belamy Brigands"] = {
194483,
},
["Force Players to Summon Mylra"] = {
194485,
},
["Detonazione Potenziata"] = {
194487,
194522,
308500,
362487,
},
["Balzo con Lancia"] = {
194489,
194490,
277495,
277496,
},
["Force Cast - Encircling Winds"] = {
194494,
},
["Incatena Anima"] = {
194497,
194531,
327080,
327499,
},
["Signora dello Scudo Catturata"] = {
194499,
},
["Soffio del Tormento"] = {
194501,
},
["Assalto del Manto"] = {
194506,
202174,
202434,
226245,
226493,
277046,
},
["Parola del Potere: Radiosità"] = {
194509,
218589,
},
["Luce Concentrata"] = {
194513,
339984,
1238436,
1238705,
1238712,
1241688,
1280061,
1281669,
},
["Balzo dell'Aspirante"] = {
194515,
194516,
},
["Volontà dei Vrykul"] = {
194524,
},
["Volontà dei Nani del Ferro"] = {
194525,
},
["Volontà dei Taunka"] = {
194526,
},
["Incitazione alla Follia"] = {
194529,
194533,
},
["Testing Lock"] = {
194530,
},
["Incisore di Rune Catturato"] = {
194532,
},
["Parola Sacra: Santuario"] = {
194536,
194537,
},
["Evocazione: Diluvio Salmastro"] = {
194540,
},
["Rimozione Affinità di Faglia"] = {
194542,
},
["Volontà di Nordania"] = {
194544,
},
["Vilvincolato"] = {
194546,
226203,
233757,
233795,
235009,
236632,
1266762,
},
["Sporgenza Sinistra"] = {
194549,
},
["Sporgenza Destra"] = {
194550,
},
["Set Self to Pit Lord Death Phase"] = {
194551,
},
["Encomio del Kirin Tor"] = {
194553,
},
["Uovo Esplosivo"] = {
194555,
},
["Evocazione: Uovo di Fenice"] = {
194556,
194567,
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
["Evocazione: Testata del Guerrafondaio"] = {
194563,
},
["Sedile Doppio"] = {
194565,
194582,
194623,
},
["Conversation: Khadgar & Saurfang"] = {
194566,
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
["Fiamme di Vita"] = {
194573,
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
["Item - Hourglass of Eternity Mirror Image"] = {
194577,
},
["Encomio della Città Bassa"] = {
194578,
},
["Item - Hourglass of Eternity Summon"] = {
194579,
},
["Replace Unarmed with 1H"] = {
194580,
},
["Item - Hourglass of Eternity Force Player Cast"] = {
194581,
},
["Martello d'Ossa"] = {
194583,
},
["Pronto al Tiro"] = {
194594,
194595,
371952,
474190,
},
["Follia di Morphael"] = {
194596,
},
["Tormento Primordiale"] = {
194598,
},
["Amateur Hour: Confront Hunter"] = {
194600,
},
["Contaminazione del Mare"] = {
194602,
197262,
197264,
197517,
198110,
215670,
215672,
215695,
227937,
228054,
228088,
228102,
228515,
230268,
231329,
231459,
232375,
},
["Grido Senz'Anima"] = {
194603,
194841,
},
["Lancia dell'Angoscia"] = {
194604,
235923,
235924,
235932,
235933,
238442,
242605,
242606,
242607,
242608,
242796,
243644,
246708,
332251,
},
["Encomio della Spedizione dell'Orda"] = {
194609,
},
["Dardo Coperto"] = {
194610,
},
["Spazzata Agonizzante"] = {
194612,
},
["Encomio dell'Avanguardia dell'Alleanza"] = {
194613,
},
["Tiro Selvaggio"] = {
194614,
},
["Grido dell'Arpia"] = {
194616,
},
["Occhio Funesto"] = {
194620,
},
["Occhi Funesti"] = {
194621,
},
["Bug Testing - Tier Transition"] = {
194622,
},
["Momento Giusto!"] = {
194627,
},
["Beam TEST"] = {
194628,
},
["Espulsione Veleno"] = {
194629,
194630,
194631,
220606,
220608,
220613,
244994,
245525,
},
["Riduzione Aspirazione del Mana"] = {
194634,
},
["Item - Hourglass of Eternity - Spawn Whisper"] = {
194635,
},
["Squartamento Maledetto"] = {
194636,
},
["Maledizione della Speranza"] = {
194640,
},
["Play drum 3, summon NPCs, kill credit"] = {
194647,
},
["Item - Hourglass of Eternity - Despawn Whisper"] = {
194652,
},
["Longevità Runica"] = {
194653,
},
["Accumulo Riduzione Aspirazione del Mana"] = {
194654,
},
["Decomposizione Rapida"] = {
194662,
255203,
},
["Rabbia Spettrale"] = {
194663,
228611,
},
["Viaggio Spirituale"] = {
194669,
208158,
214147,
214170,
214530,
256697,
368054,
368071,
368793,
368812,
378106,
378107,
},
["Attraverso Fuoco e Fiamme"] = {
194676,
194677,
},
["Bile Infetta"] = {
194686,
194687,
194688,
208044,
},
["Manette di Pellefiera"] = {
194695,
194703,
194711,
},
["Cintura di Pellefiera"] = {
194696,
194704,
194716,
},
["Spallacci di Pellefiera"] = {
194697,
194705,
194717,
},
["Pantaloni di Pellefiera"] = {
194698,
194706,
194712,
},
["Maschera di Pellefiera"] = {
194699,
194707,
194713,
196428,
},
["Guanti di Pellefiera"] = {
194700,
194708,
194714,
},
["Calzature di Pellefiera"] = {
194701,
194709,
194715,
},
["Giaco di Pellefiera"] = {
194702,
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
194735,
194743,
194751,
},
["Cinturone del Battagliero"] = {
194736,
194744,
194756,
},
["Guardaspalle del Battagliero"] = {
194737,
194745,
194757,
},
["Gambiere del Battagliero"] = {
194738,
194746,
194752,
},
["Elmo del Battagliero"] = {
194739,
194747,
194753,
},
["Paramani del Battagliero"] = {
194740,
194748,
194754,
},
["Stivaletti del Battagliero"] = {
194741,
194749,
194755,
},
["Usbergo del Battagliero"] = {
194742,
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
445569,
},
["Sedile Doppio di Cuoio"] = {
194779,
},
["Sella per Grancorno"] = {
194780,
},
["General Trigger 10 to Chained Stuff"] = {
194802,
},
["Play drum 2, summon NPC, kill credit"] = {
194804,
},
["Play drum 1, summon NPCs, kill credit"] = {
194805,
},
["Madre degli Imp"] = {
194806,
},
["Zanna di Musofrigno"] = {
194807,
},
["Elenco di Modelli: Stivali delle Isole Disperse"] = {
194813,
},
["Drelanim Soffiabrezza"] = {
194814,
194816,
205733,
205737,
205738,
},
["Tecnica di Scuoiatura: Cuoio Pellesalda (Grado 1)"] = {
194817,
},
["Tecnica di Scuoiatura: Cuoio Pellesalda (Grado 2)"] = {
194818,
},
["Tecnica di Scuoiatura: Cuoio Pellesalda (Grado 3)"] = {
194819,
},
["Tecnica di Scuoiatura: Elettroscaglia (Grado 1)"] = {
194820,
},
["Tecnica di Scuoiatura: Elettroscaglia (Grado 2)"] = {
194821,
},
["Tecnica di Scuoiatura: Elettroscaglia (Grado 3)"] = {
194822,
},
["Tecnica di Scuoiatura: Vilpelle (Grado 1)"] = {
194823,
},
["Tecnica di Scuoiatura: Vilpelle (Grado 2)"] = {
194824,
},
["Tecnica di Scuoiatura: Vilpelle (Grado 3)"] = {
194825,
},
["Tecnica di Scuoiatura: Dente Intatto"] = {
194826,
},
["Tecnica di Scuoiatura: Artiglio Intatto"] = {
194827,
},
["Tecnica di Scuoiatura: Massacro di Legion"] = {
194828,
},
["Tecnica di Scuoiatura: Squartamento di Legion"] = {
194829,
},
["Modello: Giaco di Pellefiera"] = {
194830,
},
["Esumazione"] = {
194837,
},
["Test Legion Creep"] = {
194838,
},
["Trappola d'Energia"] = {
194845,
194848,
194863,
194867,
},
["Inizio Scenario"] = {
194854,
195504,
199359,
199362,
200171,
200172,
200213,
200224,
201617,
201618,
202500,
202501,
203241,
203243,
215653,
218015,
232169,
233202,
292027,
389597,
389621,
397735,
401289,
405490,
412898,
1293798,
},
["Granata di Dragonfuoco"] = {
194855,
194858,
},
["Ping Nearby Bear"] = {
194857,
},
["Conflagrazione di Dragonfuoco"] = {
194859,
},
["Elenco di Modelli: Armatura di Pellefiera"] = {
194862,
},
["Freccia Tossica"] = {
194868,
},
["Controllo Aspirazione del Mana"] = {
194869,
194870,
},
["Convoglio di Risstyn"] = {
194876,
},
["Test Legion Spike"] = {
194877,
},
["Summon drogbar for drum quest"] = {
194889,
},
["Modello: Armatura del Battagliero"] = {
194891,
},
["Modello: Usbergo del Battagliero"] = {
194892,
},
["Gestate Dummy"] = {
194894,
},
["Ululato Paralizzante"] = {
194896,
},
["Drum 3, summon NPC 2"] = {
194897,
},
["Modello: Elmi delle Isole Disperse"] = {
194898,
},
["Freccia Oscura"] = {
194900,
194943,
443605,
443617,
448569,
448571,
},
["Nuovo Livello: Apprendista"] = {
194901,
},
["Possesso Vilbestia"] = {
194903,
},
["Play drum 3 summon drogbar"] = {
194905,
},
["Drum 3 aura"] = {
194906,
},
["Sottozero"] = {
194907,
195752,
380154,
},
["Senza Rimorsi"] = {
194910,
},
["Tempesta Incombente"] = {
194912,
211805,
260084,
260086,
260090,
273409,
273412,
273414,
273415,
288131,
376098,
376117,
376118,
376144,
376151,
376154,
377705,
383600,
383601,
385312,
394864,
454907,
},
["Avanzata Glaciale"] = {
194913,
195975,
232752,
281491,
391892,
394500,
},
["Tutti Serviranno"] = {
194916,
},
["Pustole Pestilenziali"] = {
194917,
220211,
},
["Arma Runica Ammorbata"] = {
194918,
195758,
},
["Fermezza Glaciale Migliorata"] = {
194920,
},
["Provocazione Guardie"] = {
194923,
194967,
194968,
},
["Oltre i Portali"] = {
194926,
},
["Fel Secrets: Choice - Havoc/Vengeance"] = {
194938,
},
["Fel Secrets: Havoc Spec Chosen"] = {
194939,
},
["Fel Secrets: Vengeance Spec Chosen"] = {
194940,
},
["Dominio Svincolato"] = {
194947,
245058,
245061,
},
["Modello: Spallacci di Pellefiera"] = {
194948,
},
["Elenco di Modelli: Conciatura degli Alto Monte"] = {
194952,
},
["Genn Taunt Dreadguard 04"] = {
194954,
},
["Genn Taunt Dreadguard 01"] = {
194955,
},
["Nuovo Livello: Praticante"] = {
194957,
},
["Elenco di Modelli: Conciatura di Azsuna"] = {
194959,
},
["Eco d'Anima"] = {
194960,
194966,
194969,
194981,
297024,
297025,
297026,
297028,
297031,
330462,
},
["Ashran - Chiamata al Dovere"] = {
194961,
},
["Nuovo Livello: Esperto"] = {
194962,
},
["Modello: Guardaspalle del Battagliero"] = {
194965,
},
["Play drum 2, summon NPC 2, cast"] = {
194974,
},
["Play drum 2, summon NPC 3"] = {
194975,
},
["Modello: Giaco di Pellefiera (Grado 2)"] = {
194976,
},
["Vrykul Caduto"] = {
194988,
203038,
203058,
},
["Play drum 1, summon NPC 2"] = {
194989,
},
["Viltrappola"] = {
194990,
194991,
214735,
214806,
254943,
},
["Cry Havoc and Let Slip the Illidari!: Allari Taught"] = {
194996,
},
["Elenco di Modelli: Conciatura degli Alto Monte Avanzata"] = {
194997,
},
["Quest Complete: Exorcism"] = {
195002,
},
["Elenco di Modelli: Conciatura di Azsuna Avanzata"] = {
195003,
},
["Teletrasporto: Secondo"] = {
195009,
},
["Chi - Teleport to First"] = {
195010,
},
["Teletrasporto: Terzo"] = {
195012,
},
["Cry Havoc and Let Slip the Illidari!: Cyana Taught"] = {
195019,
},
["Cry Havoc and Let Slip the Illidari!: Kayn Taught"] = {
195020,
},
["Cry Havoc and Let Slip the Illidari!: Kor'vas Taught"] = {
195021,
},
["Cry Havoc and Let Slip the Illidari!: Mannethrel Taught"] = {
195022,
},
["Sigillo Temporale"] = {
195023,
},
["Ascensione di Mayla"] = {
195026,
},
["Nuvola di Fumo Fluttuante"] = {
195027,
},
["Pilota di Segatronchi"] = {
195029,
},
["Livello di Radiazioni"] = {
195034,
},
["Acque Rinvigorenti"] = {
195043,
195046,
195060,
267602,
267606,
300557,
},
["Evocazione: Zinnin"] = {
195044,
195045,
},
["Graffio Terrificante"] = {
195047,
},
["Navarrogg Exit Teleport"] = {
195048,
},
["Vermi Rintananti"] = {
195049,
},
["Sguardo Raggiante"] = {
195051,
195054,
195058,
195061,
210156,
210157,
210160,
210161,
235826,
235828,
235829,
235831,
253990,
253991,
253993,
253994,
},
["Slimeweed Trigger"] = {
195053,
206943,
},
["Ping Slimeweed"] = {
195055,
},
["Richiamo delle Lame da Guerra"] = {
195057,
195151,
195154,
208338,
208464,
},
["Cosmetic - Channel - Helya Empowers Warswords"] = {
195062,
},
["Evocazione: Jubeka"] = {
195065,
195066,
},
["Evocazione: Shinfel"] = {
195067,
195068,
},
["Controllo del Circolo della Terra"] = {
195070,
},
["Liberazione Kayn e Altruis"] = {
195075,
},
["Ordine del Circolo della Terra"] = {
195078,
},
["Trasformazione Gnomesca"] = {
195086,
},
["Raffica di Marciume"] = {
195087,
195088,
425040,
448276,
},
["Saluti dell'Infermiera Yang"] = {
195089,
195090,
},
["Creazione Modello di Conciatura"] = {
195093,
},
["Fendente Corallino"] = {
195094,
},
["Elenco di Modelli: Conciatura degli Alto Monte Artigianale"] = {
195098,
},
["Scout It Out: Back to Camp"] = {
195100,
},
["Elenco di Modelli: Conciatura di Azsuna Artigianale"] = {
195101,
},
["Piazzamento Cassa del Difensore"] = {
195102,
},
["Carapace Puntuto"] = {
195103,
195104,
219171,
219174,
298909,
298938,
369823,
369826,
457872,
457873,
},
["Ombra di Xavius"] = {
195106,
208728,
209014,
},
["Dungeon Temp Nightmare Shader"] = {
195110,
},
["Visione del Martello"] = {
195111,
},
["Visione di Speranza"] = {
195117,
},
["Force General Trigger to Kayn"] = {
195124,
},
["Riparazione Nucleo"] = {
195130,
},
["Marchio degli Aldrachi"] = {
195131,
},
["Chiamata degli Spiriti della Terra"] = {
195132,
195134,
},
["The Invasion of Niskara: Quest Abandon"] = {
195133,
},
["Ebyssian Conversation"] = {
195135,
},
["Evocazione: Nuvola Rossa"] = {
195136,
},
["Chiamata di Pietrascura"] = {
195144,
195145,
},
["Chiamata dei Corno Celeste"] = {
195146,
195148,
},
["Chiamata dei Chioma Ricca"] = {
195149,
195150,
},
["Stop the Bombardment: Illidari Foothold Demon Ward Area Trigger"] = {
195152,
},
["Stop the Bombardment: Demon Ward Defense Missile 01"] = {
195153,
},
["Cosmetic - Skin Hippogryph"] = {
195156,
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
["Pozza Turbinante"] = {
195167,
},
["Postumi Traumatici"] = {
195170,
202145,
},
["Contusione Vigorosa"] = {
195172,
257336,
277648,
296748,
360244,
366288,
366289,
1297797,
1297861,
1310033,
1318176,
},
["Cappello da Pirata"] = {
195175,
195184,
195208,
195209,
240354,
252046,
257086,
258160,
272859,
283236,
344769,
},
["Tridente dei Sashj'tar"] = {
195179,
195186,
},
["Strappo Midollare"] = {
195182,
290541,
290558,
316746,
},
["Dialogo con un Prigioniero Naufragato"] = {
195183,
},
["Contromisura"] = {
195189,
1298988,
},
["Getto Acquatico"] = {
195212,
195217,
196027,
254172,
254173,
254175,
},
["Attivazione Contromisure"] = {
195213,
196169,
200364,
204588,
},
["Benda per Occhio"] = {
195219,
284907,
},
["Startquest Choice 1"] = {
195221,
},
["Fulmine Sferzante"] = {
195222,
207835,
213430,
},
["Startquest Choice 2"] = {
195223,
},
["Startquest Choice 3"] = {
195224,
},
["Stop the Bombardment: Legion Devastator Missile Visual"] = {
195226,
},
["Congelamento Stanza"] = {
195227,
198229,
},
["Evocazione: Arcimago 3"] = {
195228,
},
["Permanent Feign Death (Burned, Stun, Untrackable, Uninteractible, Immune)"] = {
195230,
},
["Emersione di Helya"] = {
195231,
},
["Anime Consumate"] = {
195233,
},
["Chiamata delle Acque"] = {
195234,
},
["Mod Scale -90%"] = {
195239,
},
["Branchie Taglienti"] = {
195240,
},
["Modello: Cerchio Fiammeggiante"] = {
195241,
},
["Anime Raccolte"] = {
195242,
254974,
},
["Piedi Leggeri"] = {
195244,
199401,
199407,
},
["Interact demon vellum, summon NPCs, kill credit"] = {
195246,
},
["Doppio"] = {
195250,
219051,
},
["Bolla Imprigionante"] = {
195253,
},
["Falce Turbinante"] = {
195254,
196517,
},
["Larry Test Polymorph Blue Jewel"] = {
195257,
},
["Coltello da Scuoiatore della Madre"] = {
195258,
195260,
},
["Venti Nascenti"] = {
195263,
},
["Evocazione: Arcimaga Modera"] = {
195264,
},
["Cieli Scuri"] = {
195265,
},
["Arte della Morte"] = {
195266,
},
["Potere delle Mille Gru"] = {
195269,
},
["Enter Whirlpool"] = {
195271,
196756,
},
["Armatura Rinforzata"] = {
195282,
212277,
232046,
232244,
253084,
267279,
},
["Evocazione: Kor'vas Spinarossa"] = {
195286,
},
["Evocazione: Kayn Furiasolare"] = {
195287,
222951,
},
["Pugni del Vento Nascente"] = {
195291,
214922,
},
["Urlo Debilitante"] = {
195293,
219053,
258128,
},
["Karma Positivo"] = {
195295,
195312,
195318,
280195,
285594,
},
["Ingresso Gorgo Superiore"] = {
195296,
},
["Focus Spirituale"] = {
195298,
280197,
},
["Trasferimento Potere"] = {
195300,
195321,
395342,
},
["Proiezione Arcana"] = {
195301,
225212,
303674,
1303983,
},
["Acqua Turbinante"] = {
195309,
453407,
465843,
1245333,
1245382,
},
["Balzo di Erasmus"] = {
195310,
},
["Interact Dormant Quill, kill credit"] = {
195313,
},
["Modello: Sella di Cuoio"] = {
195314,
},
["Carezza Gelida"] = {
195315,
},
["Era Glaciale"] = {
195317,
},
["Interact Dormant Broom, kill credit"] = {
195319,
},
["D'Ora in Poi"] = {
195322,
212378,
212416,
},
["Purificazione Avvizzito"] = {
195325,
197242,
},
["Elenco di Modelli: Conciatura di Vilpelle"] = {
195326,
},
["Difensore dei Deboli"] = {
195329,
195330,
},
["Forgiato dai Demoni"] = {
195333,
},
["Interact Dormant Lantern, kill credit"] = {
195337,
},
["Finish druid quest, kill credit"] = {
195339,
},
["Richiamo dell'Artefatto"] = {
195343,
},
["Richiamo del Cristallo"] = {
195344,
},
["Vene Congelate"] = {
195345,
},
["Lucidità di Pensiero"] = {
195351,
},
["Infuriare della Tempesta"] = {
195352,
},
["Scudo di Alodi"] = {
195354,
},
["Formazione dell'Ordine dei Maghi"] = {
195356,
},
["GoGoGo Cancel"] = {
195358,
},
["Giuramento del Veggente"] = {
195359,
381785,
381786,
},
["Volo Orizzontale"] = {
195361,
},
["Energia del Pozzo Oscuro"] = {
195362,
214571,
214572,
214577,
},
["Furia Furente"] = {
195363,
197156,
222266,
375403,
391078,
451327,
463457,
},
["Cancel Fly Plane"] = {
195364,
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
["Leave satyr at Felblaze, kill credit"] = {
195371,
},
["Leave satyr at temple, kill credit"] = {
195373,
},
["Demon Flyover Scene"] = {
195374,
},
["Bolla Periodica"] = {
195375,
},
["Dialogo con gli Spiriti dell'Acqua"] = {
195376,
},
["Incastonatore di Faglialuce"] = {
195379,
},
["Fosky Amico dei Murloc"] = {
195382,
},
["Leylight Binder - Red"] = {
195384,
},
["Leylight Binder - Orange"] = {
195385,
},
["Favorito del Torneo"] = {
195386,
},
["Colpi Attenuati"] = {
195389,
},
["Apparizione Demoni"] = {
195390,
},
["Giostriere"] = {
195391,
214626,
},
["Create TH Conversation"] = {
195398,
195404,
195406,
195408,
195411,
195413,
195415,
195426,
195436,
195443,
197276,
197389,
197404,
197405,
198671,
198701,
198705,
198707,
198710,
198711,
199122,
199123,
199124,
199125,
199583,
199608,
200668,
200670,
200673,
200690,
200792,
200801,
200893,
200894,
200895,
200971,
201029,
201034,
201103,
201104,
201105,
201106,
201107,
201254,
201282,
201338,
201339,
201341,
201851,
201878,
201912,
201914,
201916,
201955,
202050,
202185,
202738,
203799,
204096,
204097,
204098,
204103,
204104,
204105,
204106,
204107,
204108,
204111,
204112,
204113,
204115,
204116,
204117,
204187,
204188,
204189,
204296,
204297,
204298,
206571,
206713,
206772,
206773,
206990,
207008,
207153,
207464,
207468,
207470,
207474,
207475,
207476,
207478,
207521,
207522,
207530,
207539,
207585,
207660,
207661,
208241,
208356,
208358,
208360,
208374,
208389,
208390,
208391,
208393,
208395,
208404,
208455,
208456,
208476,
208477,
209147,
209295,
209299,
209319,
209320,
209345,
209362,
209372,
209382,
209383,
209384,
209392,
209445,
209451,
209535,
210459,
210473,
210497,
210640,
210668,
210717,
211216,
211420,
211456,
211463,
211560,
211564,
211688,
211690,
211694,
211728,
211730,
211731,
211738,
211753,
211820,
211823,
211824,
211826,
211827,
211960,
212050,
214080,
215162,
215163,
215379,
215408,
215609,
216237,
218937,
218939,
228475,
228498,
228680,
228681,
231307,
232540,
232570,
232571,
246077,
246079,
246226,
246227,
247047,
247052,
247053,
247055,
250200,
250202,
251632,
251633,
251848,
251850,
251886,
251887,
258667,
262068,
262866,
268661,
275716,
309810,
},
["Scarica di Burrasca"] = {
195399,
195403,
356335,
},
["Ritiro d'Ombra"] = {
195402,
196625,
},
["Monile PvP da Mercenario"] = {
195405,
},
["Tournament Show Off"] = {
195407,
},
["Canalizzazione Magia"] = {
195417,
195421,
196658,
196660,
196676,
196706,
196711,
196715,
200274,
200447,
},
["Prigione Runica"] = {
195442,
195464,
},
["Lamascura"] = {
195452,
203867,
222018,
224991,
},
["Effetti della Verga di Syxsehnz"] = {
195461,
},
["Thieving Thistleleaf Start Credit"] = {
195468,
},
["Dispiegamento Cassa Intrappolata"] = {
195470,
},
["Cibi e Bevande"] = {
195472,
},
["Melma Abrasiva"] = {
195473,
},
["Runa Infranta"] = {
195474,
195493,
198962,
228391,
277486,
},
["I am a Harpoon"] = {
195476,
},
["Leave Murky Vehicle"] = {
195477,
231127,
},
["Leave Murky Vehicle Condition"] = {
195478,
231161,
},
["Vivacità e Vigoria"] = {
195483,
195488,
195497,
},
["Cassa Non Così Innocente"] = {
195484,
},
["Trappola della Cassa del Tesoro Disattivata"] = {
195492,
},
["Evocazione: Ragni"] = {
195494,
197408,
},
["Spilla d'Argento Gilneana"] = {
195498,
},
["Specialità degli Acqualorda"] = {
195499,
195500,
195502,
},
["Bar Vault"] = {
195501,
},
["Sguardo Maledetto"] = {
195503,
1223615,
1223620,
1223634,
1223661,
1258656,
1258657,
1258658,
},
["Miccia Corta"] = {
195505,
196326,
473115,
473117,
473119,
},
["Ascia Affilata"] = {
195506,
195508,
},
["Ferite Corrotte"] = {
195507,
205631,
},
["Camuffamento da Sferzafoglie"] = {
195509,
},
["ESPULSIONE!"] = {
195510,
},
["Infilzatura"] = {
195512,
195513,
242092,
242093,
272420,
295766,
299889,
314130,
378757,
384473,
417751,
},
["The Invasion Begins: Throw Glaives"] = {
195514,
},
["Squartamento Oscuro"] = {
195520,
},
["Utilizzo Cavalluccio Marino dei Sashj'tar"] = {
195527,
},
["Folata Tempestosa"] = {
195531,
195538,
},
["Sole Congelato"] = {
195532,
195533,
195536,
},
["Evocazione: Vilpipistrello Vampirico"] = {
195537,
},
["Taglio Selvaggio"] = {
195540,
216273,
390864,
},
["Mini Totem dell'Incubo"] = {
195545,
},
["Remove Passive Health Regen (70%)"] = {
195548,
},
["Teletrasporto: Ghiaccio"] = {
195549,
},
["Despawn Council"] = {
195550,
196044,
},
["Riapparizione Concilio"] = {
195551,
196045,
},
["Nobundo si Muove"] = {
195552,
},
["Ping Council"] = {
195553,
196042,
199318,
},
["Evocazione: Portale del Mago"] = {
195555,
},
["Paura per i Deboli"] = {
195556,
},
["Prerequisito di Fase"] = {
195557,
196043,
219076,
228629,
255080,
259785,
263954,
},
["Martello della Giustizia Suprema"] = {
195558,
195583,
},
["Rinnovo Interiore"] = {
195559,
195606,
},
["Nube di Fuoco"] = {
195560,
195566,
},
["Beccata Accecante"] = {
195561,
233400,
258822,
291399,
394746,
},
["PB & J"] = {
195562,
},
["Esiliato"] = {
195564,
364829,
},
["Collassamento Portale"] = {
195570,
195572,
},
["Frantumazione Infetta"] = {
195571,
253987,
},
["Colpo d'Annegamento"] = {
195575,
},
["Nebbia Turbinante"] = {
195576,
195577,
},
["Lancia Fantasma"] = {
195579,
},
["Lancia del Dannato"] = {
195580,
},
["Morso Infernale"] = {
195581,
198603,
},
["Balzo Fantasma"] = {
195582,
},
["Barile Infuocato"] = {
195586,
195598,
195603,
},
["Traslazione Infuocata"] = {
195590,
195631,
195632,
195669,
},
["Ghiaccioscuro"] = {
195600,
195609,
195611,
},
["Apertura Portale della Legione"] = {
195604,
},
["Medaglione da Mercenario"] = {
195607,
},
["Kill Credit: \"Bad Intentions\" Feathersong Quest Gossip"] = {
195612,
},
["Item - Pocket Portal Imp Summon"] = {
195613,
},
["Creazione Cassa di Armature di Maglia"] = {
195614,
},
["Ghiaccio Nero"] = {
195615,
},
["Cavalcatura da Mercenario"] = {
195616,
195714,
195715,
195716,
195717,
195718,
195719,
195721,
195722,
195723,
195725,
195729,
195730,
261409,
261410,
261411,
261412,
281140,
281141,
},
["Path of Huln - Start Ping"] = {
195623,
},
["Spirit Journey Cancel"] = {
195624,
},
["Pocket Nightmare Portal Periodic"] = {
195626,
},
["Opportunità"] = {
195627,
279876,
473192,
1254567,
},
["Attaccabrighe Inafferrabile"] = {
195630,
},
["Tesoro Ingannevole"] = {
195633,
},
["Fuoco d'Artificio della Trappola del Tesoro"] = {
195634,
},
["Andata e ritorno"] = {
195639,
},
["Cassa del Tesoro Disattivata"] = {
195641,
},
["Emersione Polvere"] = {
195642,
242050,
246559,
262758,
262845,
319737,
322346,
322910,
370664,
377493,
},
["The Gauntlet Event: The Gauntlet Event TH Warning Conversation"] = {
195644,
},
["Cancel Nobundo Aura"] = {
195648,
},
["Tesoro Interminabile"] = {
195649,
},
["Pugni dei Venti"] = {
195650,
195651,
195653,
196061,
196062,
},
["Prossima Cassa del Tesoro"] = {
195654,
195664,
195665,
195666,
195667,
195668,
195671,
195674,
195675,
},
["Memoria di Convergenza"] = {
195655,
},
["Fine del Tesoro"] = {
195663,
},
["Gateway Trigger"] = {
195670,
},
["Drum High"] = {
195672,
},
["Corna Affilate"] = {
195673,
},
["Blazesight Occulus Summon Cosmetics"] = {
195678,
},
["Ultima Cassa del Tesoro"] = {
195680,
},
["Drum Medium"] = {
195681,
},
["Drum Low"] = {
195685,
},
["Drum Lower"] = {
195686,
},
["Lower Drum Aura"] = {
195687,
},
["Low Drum Aura"] = {
195689,
},
["Medium Drum Aura"] = {
195690,
},
["High Drum Aura"] = {
195691,
},
["Dispiegamento Tesoro Interminabile"] = {
195692,
},
["Drum Jump Aura"] = {
195695,
},
["Vilascesa"] = {
195697,
195705,
},
["Drump Jump Aura"] = {
195698,
},
["Risveglio!"] = {
195699,
240897,
259594,
},
["Evocazione: Manifestazione della Furia"] = {
195700,
},
["Localizzazione Animale"] = {
195702,
},
["Ritrovamento Animale"] = {
195704,
},
["Visione dell'Aspetto Verde"] = {
195708,
},
["Medaglione Onorevole"] = {
195710,
},
["Evocazione: Lohfal Celarivi"] = {
195711,
},
["Kill Credit: Level Up Expert"] = {
195713,
},
["Artigli Selvaggi"] = {
195720,
253984,
369157,
369160,
},
["Maglio Selvaggio"] = {
195724,
270121,
275086,
1303481,
1303488,
1303490,
},
["Item - Pocket Portal Imp Instakill"] = {
195733,
},
["Scelta di Sargeras"] = {
195734,
195735,
197436,
},
["Red Cloud Cosmetic"] = {
195736,
},
["Pink Beam"] = {
195743,
},
["Raffica Contraerea"] = {
195744,
},
["Imbracatura da Guerra dei Chioma Ricca"] = {
195746,
223498,
},
["Evocazione: Halewa Ventolieve"] = {
195749,
},
["Evocazione: Bambola Consumata"] = {
195753,
},
["Evocazione: Garuu Codarocciosa"] = {
195754,
},
["Legame Eterno"] = {
195755,
1297317,
1297320,
1297326,
1303519,
1303523,
},
["Dischi dei Titani"] = {
195762,
195763,
},
["Detonazione Purificatrice"] = {
195764,
195770,
218842,
},
["Attivazione Globo Guardiano"] = {
195765,
},
["Conversazione con Irathion"] = {
195766,
},
["Titan Orb Cosmetics"] = {
195768,
},
["Potenza del Maelstrom Ridotta"] = {
195769,
},
["Legami Vili"] = {
195772,
195773,
226351,
},
["Presenza dei Lunapiuma"] = {
195775,
},
["Febbre dei Lunapiuma"] = {
195776,
},
["Evocazione: Statua dei Lunapiuma"] = {
195782,
},
["Lacrime Disperate"] = {
195784,
195786,
195787,
},
["Ping Jubeka"] = {
195785,
199213,
},
["Quarantena"] = {
195791,
195804,
195808,
195820,
195846,
},
["Drum 1 Visual Aura"] = {
195792,
},
["Drum 2 Visual Aura"] = {
195796,
},
["Drum 3 Visual Aura"] = {
195797,
},
["Whispering Winds Are Talking to the Player"] = {
195798,
},
["Matrice di Difesa Forgiata dalla Luce"] = {
195799,
195807,
195811,
195824,
},
["Piuma di Lunagufo"] = {
195802,
},
["Evocazione: Torgrul"] = {
195803,
},
["Muta di Lunagufo"] = {
195805,
},
["Dono del Vigilante"] = {
195806,
},
["Grimaldello Ingioiellato"] = {
195809,
195881,
},
["Sensazioni da Lunagufo"] = {
195810,
},
["Cristallo Corpus"] = {
195814,
},
["Sopraffatto dalla Febbre"] = {
195816,
},
["Ping Zinnin"] = {
195817,
196041,
199209,
},
["Seat of Command: Jace's Demon Ward Area Trigger"] = {
195821,
},
["Sentinella Forgiata dalla Luce"] = {
195822,
},
["Kill Credit: \"End of the Line\" Feathersong Quest Gossip"] = {
195825,
},
["Interrompi Quarantena"] = {
195826,
},
["Illidari Area Trigger"] = {
195834,
},
["Diffusione Febbre dei Lunapiuma"] = {
195837,
},
["Unused - Moonfeather Fever Spread"] = {
195839,
},
["Unused - Moonfeather Presence"] = {
195841,
},
["Red Beam"] = {
195842,
},
["Hub Intro Ping"] = {
195844,
},
["Portal Reins"] = {
195847,
},
["Ambra Profonda Letale"] = {
195848,
},
["Azsunite Rapida"] = {
195849,
},
["Pietraceleste Versatile"] = {
195850,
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
["Zaffiro del Maelstrom Versatile"] = {
195854,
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
195882,
196067,
},
["Pietra Mormorante"] = {
195883,
},
["Nebbia Mistica"] = {
195886,
196026,
},
["Thalyssra Transition Guardian Aura"] = {
195888,
},
["Mappa della Missione"] = {
195894,
},
["Adattato"] = {
195901,
336139,
},
["Richiamo del Sangue"] = {
195947,
195959,
203381,
203405,
203452,
273889,
273893,
274098,
274099,
274119,
274122,
276659,
},
["Lasciare il Sentiero di Elothir"] = {
195948,
},
["Sentiero di Elothir"] = {
195949,
},
["Blocco Gelido"] = {
195962,
},
["Volpe delle Nebbie Passivo"] = {
195974,
},
["Martello da Fabbro"] = {
195978,
389594,
},
["Ghiaccio Fragile"] = {
195983,
201155,
},
["Scatto dello Spettro"] = {
195986,
195996,
197852,
197853,
},
["7.0 Stalker's Mark Special Loot Bomb- JPCH"] = {
195990,
},
["Amico Tascabile"] = {
195991,
},
["Amicizia Tascabile"] = {
195994,
},
["Vero Ladro"] = {
196000,
196001,
},
["Demon Hunter: Initial Spell"] = {
196002,
228520,
},
["The Invasion of Niskara: See phaseableMO Fel Hammer"] = {
196003,
},
["Schianto del Macigno in Fiamme"] = {
196011,
},
["Fire Boulder 00"] = {
196012,
196014,
196016,
196018,
},
["Fire Boulder 01"] = {
196013,
196015,
196017,
196019,
},
["Presa di Felo'melorn"] = {
196020,
196021,
196022,
},
["Felo'melorn"] = {
196023,
},
["_JKL Hover Test"] = {
196032,
},
["_JKL Speed Cap low"] = {
196036,
},
["_JKL Speed Cap high"] = {
196037,
},
["_JKL High Speed"] = {
196038,
},
["Ping Shinfel"] = {
196040,
},
["Elisir dei Cantapiuma"] = {
196046,
},
["Protocollo di Soppressione"] = {
196047,
196068,
196070,
196072,
196074,
196213,
245276,
},
["Interact: Fjolrik"] = {
196048,
203190,
},
["Interact: Stokalfr"] = {
196049,
203198,
},
["FOF Mirror Image"] = {
196050,
},
["FOF Visual Dummy"] = {
196051,
},
["Creazione Scaglia di Drago Blu"] = {
196054,
},
["Salto Doppio"] = {
196055,
205354,
371587,
396850,
396853,
404605,
404606,
},
["Huln Flashback: Longer Blackout"] = {
196056,
},
["Modello: Usbergo del Battagliero (Grado 2)"] = {
196065,
},
["Raccolta Rupespina"] = {
196069,
},
["Vilpredatore"] = {
196075,
196077,
},
["Chiamata delle Anime"] = {
196078,
196925,
},
["Discesa a Rocciafonda"] = {
196083,
207282,
},
["Forza Purificatrice"] = {
196088,
196115,
},
["Consumo dell'Amico Tascabile"] = {
196089,
},
["Kel'danath Note 01-02"] = {
196091,
},
["Kel'danath Note 03"] = {
196092,
},
["Teletrasporto: Grotta di Pietrascura"] = {
196094,
196095,
},
["Possesso Calderone dei Drogbar"] = {
196096,
},
["Contorcimenti d'Agonia"] = {
196102,
},
["Corruzione Totale"] = {
196103,
260997,
},
["Mrrglrr!"] = {
196107,
196108,
},
["Artigli Scheggiati"] = {
196111,
273624,
334971,
},
["Kill Credit for Scenario Completion"] = {
196116,
},
["Analisi Diario"] = {
196117,
},
["Spazzata Tagliente"] = {
196122,
275090,
},
["Attacco ad Altomaglio"] = {
196130,
},
["Accumulo di Tamburi del Tuono"] = {
196131,
},
["Thunder Drum Circle Credit"] = {
196132,
},
["Vortice delle Maree"] = {
196133,
196135,
},
["Assalto alla Fonderia"] = {
196134,
},
["Plasmarune di Altomaglio"] = {
196136,
},
["Fenomeno della Fonderia"] = {
196138,
},
["Sabbie Accecanti"] = {
196154,
},
["Riconoscimento di Brandicenere"] = {
196163,
196168,
196193,
196212,
196323,
196324,
},
["Mansuetudine Canalizzata"] = {
196167,
},
["Kel'danath Note 04"] = {
196172,
},
["Kel'danath Note 07"] = {
196173,
},
["Nota di Kel'danath 08"] = {
196174,
},
["Guscioscudo"] = {
196175,
},
["Evocazione: Guardiano - Taldranis"] = {
196176,
},
["Maintained Summon Guardian - Taldranis"] = {
196177,
},
["Testing the Metal - Kill Credit"] = {
196182,
},
["Scheggia di Guscioscudo"] = {
196183,
},
["Controllo"] = {
196184,
203269,
203438,
203442,
203459,
207949,
211759,
251385,
251387,
251566,
255574,
263791,
264048,
272689,
294354,
321675,
323586,
384104,
388416,
416077,
437024,
442390,
1220421,
1231305,
1232586,
1257999,
1258006,
1258007,
1258008,
1262934,
1262938,
},
["Kel'danath Note Cover Spell"] = {
196185,
},
["Artigli Sanguinari"] = {
196189,
239543,
239545,
},
["Salto dal Ponte"] = {
196191,
},
["Falso Esilio"] = {
196192,
},
["Fiammata d'Ombra"] = {
196195,
200608,
205181,
215709,
336144,
384069,
},
["Artigli Devastanti"] = {
196201,
196203,
314618,
316598,
455543,
},
["Squarcio Spaziotemporale"] = {
196204,
},
["Rievocazione Concilio"] = {
196205,
},
["Maestro dei Disastri"] = {
196211,
},
["Instabilità Caotica"] = {
196217,
},
["Conversation: Rivermane Refugees 001"] = {
196219,
},
["Lama Crescente"] = {
196220,
196221,
},
["Fiamme Residue"] = {
196227,
411894,
411895,
411896,
},
["Anime Frammentate"] = {
196234,
196236,
},
["Trono del Comando"] = {
196235,
196288,
196404,
},
["Cura della Natura Migliorata"] = {
196240,
392378,
},
["Conversation: Bloodtotem Civilians 001"] = {
196241,
},
["Purificazione Migliorata"] = {
196248,
393024,
},
["Purificazione Spirituale Migliorata"] = {
196250,
383016,
},
["Evocazione: Signora della Miseria"] = {
196251,
202726,
},
["Evocazione: Guardiacupa"] = {
196252,
202728,
},
["Doppia Depurazione"] = {
196256,
196439,
196440,
},
["Fuoco dal cielo"] = {
196258,
},
["Rimedio Naturale"] = {
196259,
263681,
},
["Doppia Disintossicazione"] = {
196260,
},
["Disintossicazione Rapida"] = {
196261,
},
["Send Event - Objective Complete"] = {
196264,
199498,
200135,
200263,
218870,
},
["Accettazione di G'hanir"] = {
196265,
196266,
},
["Lancio della Mela"] = {
196267,
196268,
},
["Inspirazione d'Ombra"] = {
196269,
196606,
},
["Inseguitori Maligni Migliorati"] = {
196272,
196275,
},
["Mano della Rovina"] = {
196283,
},
["Mod Scale 85-100%"] = {
196285,
},
["Colpo Goffo"] = {
196289,
},
["Tempesta Torbida"] = {
196296,
196298,
196299,
278719,
279513,
279515,
},
["Dardo Demoniaco"] = {
196300,
242955,
264178,
280127,
280381,
403090,
418539,
464915,
},
["Divoratore di Vita"] = {
196301,
215165,
},
["Vigore della Terra"] = {
196302,
},
["Sforzo Eterno"] = {
196304,
196305,
},
["Evocazione: Collezionista"] = {
196315,
196405,
},
["Mietitura Raccolti"] = {
196317,
},
["Impatto a Caduta"] = {
196319,
},
["Esplosione Fenice"] = {
196325,
},
["Rinascita della Fenice"] = {
196327,
205393,
205409,
215773,
215775,
328736,
453123,
1219304,
1219305,
1252136,
1252143,
1252144,
},
["Specialità della Burrasca Azzurra"] = {
196328,
},
["Evocazione: Basilisco Morto dell'Assassino"] = {
196330,
},
["Visite di Magni"] = {
196333,
},
["[PH] Mana Missile"] = {
196334,
196336,
},
["Ruggito del Draco"] = {
196335,
},
["Evocazione: Tizio della Candela"] = {
196337,
},
["Tonico del Passo Marino"] = {
196338,
196344,
202578,
206905,
},
["Teletrasporto: Uscita"] = {
196340,
290763,
292712,
362201,
364414,
},
["Abbraccio di Zanzil"] = {
196342,
},
["Abbraccio Doloroso di Zanzil"] = {
196343,
},
["Balzo Atroce"] = {
196346,
196348,
196354,
197709,
198095,
198269,
},
["Incanto"] = {
196347,
221628,
264390,
},
["Visita Speciale"] = {
196350,
},
["Visita di Eitrigg"] = {
196351,
},
["Fiducia nella Luce"] = {
196355,
196356,
},
["Preghiera"] = {
196358,
391186,
1302243,
},
["[PH] Arcane Nova"] = {
196359,
},
["Disintossicazione Purificante"] = {
196365,
196369,
},
["Evocazione: Minatore"] = {
196367,
260872,
280496,
},
["Artifact Shrine XP Boost"] = {
196374,
},
["Pelle di Pellesalda Rasata"] = {
196375,
},
["Squarcio Atroce"] = {
196376,
1242135,
},
["Cuoio Pellesalda Conciato"] = {
196379,
},
["Fune per Basilisco"] = {
196380,
},
["Contraccolpo Arcano"] = {
196381,
211773,
},
["Imbottitura di Cuoio Pellesalda"] = {
196382,
},
["Tomaia di Cuoio Pellesalda"] = {
196383,
},
["Copertura per Stivali di Pellesalda"] = {
196384,
},
["Striscia di Cuoio Pellesalda"] = {
196385,
208615,
},
["Ping Player"] = {
196386,
196389,
220707,
223936,
234666,
235024,
235203,
235577,
241599,
244648,
247496,
250017,
317232,
},
["Vilpelle Rasata"] = {
196387,
},
["Vilcuoio Conciato"] = {
196388,
},
["Polvere di Basilisco"] = {
196390,
},
["Sovraccarico Mana"] = {
196392,
296072,
296074,
296075,
299522,
299624,
299875,
299876,
},
["Cinghia di Vilcuoio"] = {
196395,
},
["Bardatura di Cuoio Pellesalda"] = {
196397,
196648,
208705,
},
["Saggezza delle Onde"] = {
196398,
196915,
},
["Evocazione: Calydus"] = {
196400,
196401,
215979,
},
["Disco di Pietra"] = {
196402,
197483,
},
["Miracolo Divino"] = {
196409,
226277,
},
["Estirpazione"] = {
196412,
196414,
224943,
244969,
246408,
249114,
269456,
269484,
1281727,
},
["Luce nell'Oscurità"] = {
196415,
471668,
},
["Quiete"] = {
196416,
300419,
},
["Rimozione Tracciamento"] = {
196417,
396773,
397589,
397591,
397614,
},
["Venerazione"] = {
196418,
219874,
392938,
392939,
414407,
414408,
414411,
},
["Luce Focalizzata"] = {
196419,
210979,
210980,
},
["Cammino nel Sole"] = {
196420,
},
["Sacrificio Eterno"] = {
196423,
},
["Battaglia della Mesa Mangianeve"] = {
196424,
},
["Suola per Stivali di Pellesalda"] = {
196425,
},
["Candle Dude After Credit"] = {
196426,
},
["Stivali di Pellesalda Resistenti"] = {
196427,
},
["Parole di Cura"] = {
196430,
},
["Rimozione Tomi"] = {
196431,
196433,
196435,
196436,
},
["Guida Sacra"] = {
196434,
},
["Guardiani della Luce"] = {
196437,
196463,
},
["Letto di Cuoio Pellesalda"] = {
196442,
},
["Modello: Materassino per Mascotte"] = {
196443,
},
["Modello: Guinzaglio per Mascotte"] = {
196445,
},
["Manotagliente"] = {
196446,
},
["Canalizzazione Fuoco Demoniaco"] = {
196447,
196448,
196449,
224322,
281362,
409889,
409890,
1217771,
1217786,
1217787,
},
["Helya"] = {
196450,
196522,
197022,
197067,
197088,
197710,
197717,
197734,
198180,
201126,
228546,
228772,
228778,
228847,
231269,
232229,
232230,
234204,
234205,
243200,
},
["Corno d'Argento dello Scudiero"] = {
196454,
},
["Fire - Intro Boss"] = {
196455,
},
["Bracciali di Vilpelle"] = {
196456,
},
["Polsino di Vilcuoio"] = {
196457,
},
["Velocità del Vento"] = {
196458,
},
["Lancio Assedio"] = {
196459,
196465,
428574,
},
["Potere Latente"] = {
196461,
196541,
196573,
197284,
197285,
197286,
197287,
197288,
197289,
197290,
197291,
197292,
197293,
197294,
197295,
197296,
197297,
197298,
197299,
197300,
197301,
197302,
197303,
197304,
197305,
197306,
197307,
197308,
197309,
197310,
197311,
197312,
197313,
197314,
197315,
197316,
197317,
197318,
197319,
},
["Conversation: Torok Frag Taunt"] = {
196464,
},
["Conversation: Torok Kill Quest Taunt"] = {
196466,
},
["Testiera di Cuoio Pellesalda"] = {
196467,
},
["Guardacollo di Cuoio Pellesalda"] = {
196468,
},
["Groppiera di Cuoio Pellesalda"] = {
196469,
},
["Vaso di Vetro Viola"] = {
196470,
},
["Talismano di Fagliaroccia Inerte"] = {
196471,
},
["Fiala di Vinsilente"] = {
196472,
},
["Arazzo degli Alti Nobili Anteguerra"] = {
196473,
},
["Tagliacarte del Nobiluomo"] = {
196474,
},
["Tamburo dell'Iniziazione"] = {
196475,
},
["Amo di Osso d'Alce"] = {
196476,
},
["Pietrapira Lisciata a Mano"] = {
196477,
},
["Buratto dei Drogbar"] = {
196478,
},
["Arco di Pietralegno"] = {
196479,
},
["Coppa dell'Imp"] = {
196480,
},
["Cronache dalla Copertina Rovinata"] = {
196481,
},
["Abissale Deforme"] = {
196482,
},
["Globo del Caos Interiore"] = {
196483,
},
["Usbergo di Dentemastino"] = {
196484,
},
["Forza Conciatura"] = {
196485,
},
["Rinnovo Purificato"] = {
196487,
196488,
},
["Preghiere Consacrate"] = {
196489,
196490,
},
["Bolla dei Sashj'tar"] = {
196491,
},
["Fede Ritrovata"] = {
196492,
196529,
196532,
210994,
},
["Channel Magic - Small Artifact XP"] = {
196493,
},
["Perforazione Bolla dei Sashj'tar"] = {
196494,
},
["Balzo Vorace"] = {
196495,
196496,
196497,
197549,
197556,
197558,
197560,
200115,
215662,
221324,
221325,
253605,
459751,
459753,
462027,
},
["Terra Irrequieta"] = {
196498,
366102,
366104,
366111,
366114,
366115,
395559,
395560,
395561,
395562,
395563,
395565,
},
["Channel Magic - Medium Artifact XP"] = {
196499,
},
["Channel Magic - Large Artifact XP"] = {
196500,
},
["Comunione con la Terra"] = {
196505,
},
["Force Player to Commune with the Earth"] = {
196507,
},
["Frenesia Tagliente"] = {
196512,
213735,
213736,
283067,
283072,
467021,
},
["Fire - Boss Defeated"] = {
196520,
},
["Evocazione: Focus di Lucestellare"] = {
196521,
},
["Demon Detainment: Quest Complete"] = {
196523,
},
["Faro di Lucestellare"] = {
196525,
196531,
196535,
196554,
196572,
},
["Starlight Focus Visual"] = {
196527,
},
["Trappola della Custode"] = {
196533,
196544,
196579,
196580,
196584,
196585,
226093,
226098,
226099,
227215,
227216,
228624,
},
["Salvataggio del Caduto"] = {
196537,
196539,
196547,
196548,
196551,
},
["Ossequi dei Sargerei"] = {
196540,
},
["Unica Fede"] = {
196542,
},
["Conflagrazione del Caos"] = {
196546,
219195,
387108,
},
["Consunzione Indebolente"] = {
196549,
215884,
},
["Prendersi Cura..."] = {
196556,
},
["Evocazione: Terra Furente"] = {
196557,
},
["Suono del Verme"] = {
196560,
196564,
},
["Fire - Boss Fight"] = {
196561,
},
["Generazione Abissale"] = {
196565,
196568,
},
["Fire - Boss Shout"] = {
196571,
},
["Modello: Bardatura di Pellesalda"] = {
196574,
},
["Raggio Lenitivo"] = {
196577,
},
["Benedizione di T'uure"] = {
196578,
196644,
},
["Occhio Cristallino di Undravius"] = {
196583,
},
["Fenditura Dimensionale"] = {
196586,
214869,
387976,
1280868,
},
["Scarica d'Anima"] = {
196587,
239409,
257395,
270160,
270161,
307023,
},
["Summon Miniboss A"] = {
196588,
196619,
},
["Summon Miniboss B"] = {
196589,
196620,
},
["Summon Miniboss C"] = {
196590,
196646,
},
["Sguardo di Morte"] = {
196591,
237236,
},
["Cure Munifiche"] = {
196596,
},
["Fede Rinnovata"] = {
196601,
341997,
},
["Assistente Divino"] = {
196602,
},
["Innesco del Potere"] = {
196605,
216125,
},
["Monsone"] = {
196609,
196610,
196613,
196614,
196622,
196624,
196629,
196630,
196632,
196634,
196635,
},
["Libertà dal Male"] = {
196611,
},
["Conversation: Kor'vas Quest Accept"] = {
196626,
},
["Adventuring Anxieties - Kill Credit"] = {
196628,
},
["Kel'danath Note 06"] = {
196631,
},
["Kel'danath Note 05"] = {
196636,
},
["Carica di Testa"] = {
196637,
196638,
},
["Squarcio d'Ombra"] = {
196639,
219107,
304946,
394235,
440208,
},
["Evocazione: Terra Pacificata"] = {
196640,
},
["Montone da Battaglia"] = {
196641,
},
["Kodo da Battaglia"] = {
196642,
},
["Contusio-ahia-ne"] = {
196647,
},
["Sotto una Buona Stella"] = {
196649,
196663,
},
["A New Direction: Choice - Kayn/Altruis"] = {
196650,
},
["Attraversamento"] = {
196656,
226783,
413771,
413772,
1260699,
},
["A New Direction: Chose Kayn"] = {
196661,
},
["A New Direction: Chose Altruis"] = {
196662,
},
["Risonanza Magica"] = {
196665,
},
["Risonanza Gelida"] = {
196666,
},
["Universalità"] = {
196667,
},
["Stuff of the Universe Trigger"] = {
196668,
},
["Epurazione della Corruzione"] = {
196669,
},
["Calcavarchi"] = {
196674,
196675,
},
["Kill Credit: Hunting Skill"] = {
196679,
196680,
212840,
},
["Spirito di Eche'ro"] = {
196681,
},
["Invocazione del Naaru"] = {
196684,
196685,
196687,
},
["Send Victory Ping"] = {
196689,
},
["Send Defeat Ping"] = {
196690,
},
["Level Up Eligible Shaman - Earth"] = {
196692,
},
["Voce Psichica"] = {
196704,
},
["Immagine Divina"] = {
196705,
336400,
336401,
392988,
392990,
405216,
405963,
409387,
409395,
},
["Aethas"] = {
196708,
},
["Signore delle Fiamme"] = {
196710,
215320,
224103,
224105,
226802,
226804,
},
["Lancio 50 Punti"] = {
196712,
},
["50 Point Torch (Catch)"] = {
196713,
},
["Lancio del Barile!"] = {
196720,
},
["Birre Leggere"] = {
196721,
325093,
},
["Sacrificio dell'Anima del Mistico"] = {
196724,
},
["Consegna Speciale"] = {
196730,
196732,
196733,
196734,
287049,
287054,
1217874,
},
["Sacrificio di Sevis Fiammachiara"] = {
196731,
},
["Sevis Sacrifica Me"] = {
196735,
},
["Combo dell'Oscuramento"] = {
196736,
228563,
},
["Sopportazione"] = {
196737,
},
["Mossa Combinata"] = {
196740,
196741,
},
["Orbita del Chi"] = {
196743,
196744,
196745,
196746,
196747,
196748,
},
["Imp Infuriato"] = {
196753,
},
["Evocazione: Bradley"] = {
196754,
},
["Creazione Aquilone dei Corno Celeste"] = {
196757,
},
["Aquilone dei Corno Celeste Abbandonato"] = {
196759,
},
["Portale degli Imp"] = {
196760,
},
["Kill Credit: Level Up Apprentice"] = {
196761,
},
["Concentrazione Interiore"] = {
196762,
196773,
390693,
},
["Imp Generator Portal Aura"] = {
196763,
},
["Imp Infuriati"] = {
196765,
},
["Evocazione: Brandolf"] = {
196766,
},
["Mantenimento Evocazione: Brandolf"] = {
196767,
},
["Aquilone dei Corno Celeste di Piume di Grifalco"] = {
196768,
},
["Generatore di Imp"] = {
196777,
},
["Anello d'Osso d'Aquila Scolpito"] = {
196784,
},
["Mani Fulminanti"] = {
196786,
220062,
},
["Vincolo Fatuo"] = {
196789,
196804,
196805,
196806,
196824,
196835,
203583,
203584,
203585,
203586,
203587,
203588,
203589,
203590,
207810,
207811,
207812,
},
["Scambio di Pietra"] = {
196791,
246935,
},
["Piazzamento Carpa"] = {
196792,
},
["Vilsguardo"] = {
196796,
196797,
200594,
213198,
},
["Trasporta Barricata dei Drogbar"] = {
196803,
},
["Desolazione Arcana"] = {
196807,
217986,
217995,
218000,
},
["Colpo dei Mo'arg"] = {
196808,
},
["Luce Benedetta"] = {
196813,
},
["Soffio della Morte"] = {
196814,
331084,
331085,
331098,
332839,
346244,
346247,
374982,
375309,
375435,
375468,
375756,
386928,
414540,
414543,
469060,
469063,
},
["Dispiegamento Barricata dei Drogbar"] = {
196815,
},
["Luce Tranquilla"] = {
196816,
},
["Carp Toy Water Validate"] = {
196820,
},
["Apertura Prigioni"] = {
196821,
196992,
196993,
197009,
197010,
},
["A Hunter at Heart: Conceal Trap"] = {
196823,
},
["Sled Vehicle Visual"] = {
196831,
},
["Veicolo Barile"] = {
196832,
},
["Stanza dell'Anima"] = {
196833,
},
["Carp Toy Timeout Despawn"] = {
196837,
},
["Lancio Stanza dell'Anima"] = {
196841,
},
["Lancio Barricata dei Drogbar"] = {
196842,
196843,
},
["Maestria dei Grancorno"] = {
196847,
},
["Barile Galleggiante"] = {
196848,
},
["Avvizzito Impalato"] = {
196849,
},
["Play Summon Ysera Scene"] = {
196850,
},
["Cavo di Ferro"] = {
196861,
256148,
},
["Battle Bonds - Kill Credit"] = {
196863,
},
["Maestro Avvelenatore"] = {
196864,
378436,
},
["Ping Oakin Ironbull"] = {
196865,
},
["Pilfered Provisions Start Credit"] = {
196872,
},
["Cosmetic - Druid Morph Impact (5x)"] = {
196873,
},
["Concentrazione Sacra"] = {
196874,
221660,
221661,
},
["Conversation: Torok Stonedark Crystal Taunt"] = {
196878,
},
["Preghiere Solenni"] = {
196879,
},
["Evocazione: Combattente"] = {
196880,
301796,
},
["Affondo Ferino"] = {
196881,
196884,
202498,
202505,
215802,
1262328,
1263592,
1263594,
},
["Esplosione Spirituale"] = {
196883,
274817,
},
["Nessuna Tregua"] = {
196885,
198324,
198330,
228631,
228632,
228633,
},
["Annebbiamento del Signore del Terrore"] = {
196890,
196891,
196934,
},
["Mare Irrequieto"] = {
196900,
},
["Aura della Pietra Demoniaca"] = {
196904,
},
["Raggio d'Individuazione Squalo"] = {
196906,
},
["Evocazione: Piumanevosa"] = {
196908,
219906,
224263,
},
["Hunter Artifacts - Dalaran Aura"] = {
196909,
},
["Rianima Furtivo"] = {
196910,
198832,
198837,
},
["Tecniche d'Ombra"] = {
196911,
196912,
426595,
},
["Pazzia o Genio"] = {
196920,
},
["Acchiappa e Scappa"] = {
196922,
},
["Martire Fervente"] = {
196923,
223316,
225833,
},
["Vigore del Crociato"] = {
196926,
},
["Squadra d'Assalto"] = {
196927,
209752,
209754,
},
["Sbudellanima"] = {
196930,
},
["O di Raffa"] = {
196931,
},
["Totem del Vudù"] = {
196932,
196935,
268984,
268990,
269050,
297423,
},
["Esplosivi ad Alto Potenziale"] = {
196933,
246111,
},
["Fato Tetro"] = {
196943,
327393,
327396,
327397,
367932,
},
["Signore dell'Ombra"] = {
196945,
238500,
},
["Subacqueo"] = {
196947,
197226,
220519,
},
["Volo d'Ombra"] = {
196948,
196949,
},
["Bacchetta di Khadgar"] = {
196952,
197024,
215910,
},
["Raffica Ardente"] = {
196956,
196967,
},
["Frost DK - Entrance"] = {
196966,
},
["[DNT] Feeding Time"] = {
196968,
},
["Suramar Intro - Preload Personal Phase"] = {
196972,
},
["Tiro d'Animale"] = {
196974,
},
["Conversation - Disgraced Runecarver"] = {
196975,
},
["Maestro delle Ombre"] = {
196976,
196980,
252091,
},
["Lancio Arcano Diretto"] = {
196978,
},
["Apparizione Imp dell'Ombra"] = {
196981,
},
["Energia Vile Violenta"] = {
196987,
196988,
196989,
197184,
204762,
204763,
},
["Acqua Vivente"] = {
196994,
},
["Frost DK - Throne 1"] = {
196999,
},
["Manovrabilità"] = {
197000,
197003,
201188,
433871,
442254,
442255,
},
["Frost DK - Complete 1"] = {
197001,
197079,
},
["Green Shadowy Aura"] = {
197005,
},
["Enter Sashj'tar Ballista"] = {
197006,
},
["Intento Assassino"] = {
197007,
207018,
252191,
252202,
381630,
},
["Azionamento Laser!"] = {
197008,
197043,
},
["Living Water Aura Visual and Area Trigger"] = {
197011,
},
["Morso Prosciugante"] = {
197013,
256475,
262589,
265725,
265735,
314451,
361313,
1264222,
},
["Aura Evocazione: Squalo"] = {
197015,
},
["Radici di Jeremy"] = {
197018,
},
["Ghoul Ammorbante"] = {
197019,
197028,
},
["Tecnostruzzo"] = {
197021,
},
["Eco Arcana Tenue"] = {
197027,
},
["Echo Ping"] = {
197029,
197094,
197095,
},
["Tentacolo di Sangue"] = {
197035,
},
["Attivazione Oggetti della Prigione"] = {
197037,
},
["Esperto di Terre Selvagge"] = {
197038,
},
["Bagno nel Sangue"] = {
197039,
474001,
},
["Azionamento Laser"] = {
197041,
},
["Carica Cancello"] = {
197048,
},
["Hide Tyrosus"] = {
197057,
197058,
},
["Scorzapietra"] = {
197061,
},
["Frost DK - Complete 2"] = {
197063,
},
["Frost DK - Complete 3"] = {
197065,
},
["Carica del Gran Guerriero"] = {
197066,
197508,
},
["Raccolta Spiriti"] = {
197068,
},
["Distruzione Incubatore"] = {
197069,
},
["Raffica di Macigni"] = {
197070,
197074,
197077,
},
["Decodifica Eco"] = {
197071,
},
["Tentacolo di Sangue Periodico"] = {
197072,
},
["Start Split Conversation"] = {
197075,
},
["Braccia di Pietra"] = {
197081,
197082,
},
["Banchetto dell'Anima"] = {
197083,
205310,
205311,
},
["Stahp"] = {
197087,
},
["Eco Arcana Lampeggiante"] = {
197089,
},
["Eco Arcana Pulsante"] = {
197090,
},
["Neurotossina"] = {
197091,
206328,
273563,
280032,
},
["Blade Credit"] = {
197092,
},
["Restless Sea Victory Reward (Shrine 01)"] = {
197093,
},
["Sussurro dei Morti"] = {
197096,
197097,
228417,
228570,
228587,
228589,
228591,
},
["Cosmetic - Magic Channel Omni (State)"] = {
197100,
},
["Metamorfosi: Pesce"] = {
197105,
197106,
197109,
197110,
197113,
254177,
},
["Danni da Battaglia"] = {
197108,
286932,
},
["Tentacolo Perforante"] = {
197112,
197117,
197186,
197596,
197597,
},
["Afflizione"] = {
197114,
199405,
214825,
214827,
217349,
223296,
226494,
278860,
352426,
393984,
408800,
409406,
410498,
},
["Tormented Earth Visual"] = {
197116,
},
["Launch Mardum Scenario"] = {
197118,
},
["General Trigger 10 to Hunter NPCs"] = {
197122,
},
["Birichinata Persistente"] = {
197126,
},
["Sacro"] = {
197128,
199701,
222872,
223840,
226350,
226633,
},
["Knife Throwing - Points +1"] = {
197132,
},
["Knife Throwing - Points +5"] = {
197133,
},
["Rifugio"] = {
197134,
291226,
310841,
},
["Send Rune Game Event and Destroy"] = {
197136,
},
["Riflessi Naturali"] = {
197138,
},
["Concentrazione dei Titani"] = {
197139,
},
["Cobra Sputanti"] = {
197140,
},
["Schianto Tettonico"] = {
197145,
275905,
275907,
1307110,
},
["Evocazione: Tormentatore 01 (Servitore)"] = {
197146,
},
["Assalto Mano Primaria"] = {
197148,
315414,
},
["General Trigger 20 to Hunter NPCs"] = {
197149,
},
["Mirror Spawn"] = {
197151,
225816,
},
["Evocazione: Tormentatore 02 (Servitore)"] = {
197158,
},
["Evocazione: Tormentatore 03 (Boss)"] = {
197159,
},
["Guscio di Mimiron"] = {
197160,
197161,
},
["Fauci del Tuono"] = {
197162,
197163,
},
["Sabbie Ondeggianti"] = {
197164,
197165,
},
["Sottomissione Terra"] = {
197169,
197223,
},
["Send Disgraved Runecarver Event"] = {
197170,
},
["Rivelazione Tormentatori"] = {
197176,
},
["Kill Credit: \"A Way Back In\" Astoril Quest Gossip"] = {
197177,
},
["Vantaggio del Cacciatore"] = {
197178,
211138,
},
["Visione Fantasma"] = {
197182,
197183,
},
["Viltrivella"] = {
197185,
199105,
224081,
},
["Banchetto del Verme"] = {
197196,
197212,
},
["Dakaar Shadow Visual"] = {
197200,
},
["Aura di Gelidanima 2"] = {
197202,
},
["Furia dell'Aria"] = {
197211,
400972,
},
["Portale di Ysera"] = {
197216,
},
["Vilgeyser"] = {
197217,
197221,
197374,
197375,
197376,
200680,
200683,
205091,
205092,
218823,
218872,
221178,
221179,
250266,
250267,
252482,
252483,
},
["Aiuto Sto Cadendo"] = {
197225,
},
["Play Scene: Monk - Order Pronouncement Speech"] = {
197229,
},
["Monk - Order Formation"] = {
197230,
},
["Coltello Silenzioso"] = {
197231,
},
["Vapore Soffocante"] = {
197232,
},
["Bacio del Demone"] = {
197233,
},
["Sbudellatrice"] = {
197234,
222491,
257790,
},
["Assalto di Precisione"] = {
197235,
355693,
355730,
355744,
},
["Accoltellamento Energetico"] = {
197237,
197239,
},
["Soffio Gassoso"] = {
197240,
197247,
197360,
219254,
219255,
},
["Riflessi Felini"] = {
197241,
202624,
202627,
210144,
210145,
210146,
210147,
210148,
239290,
239291,
263892,
1258404,
},
["Nuvola Gassosa"] = {
197243,
197245,
219257,
220044,
},
["Armatura Fantasma"] = {
197244,
},
["Hati HP Tracker"] = {
197249,
},
["Lingua a Uncino"] = {
197252,
197253,
},
["The Frozen Flame - Abandon"] = {
197254,
197255,
},
["Ombre Guizzanti"] = {
197256,
220136,
},
["Piede di Porco"] = {
197257,
},
["Lama Vile"] = {
197258,
197263,
197327,
197328,
197333,
197334,
260059,
260063,
260092,
},
["Raggio di Speranza"] = {
197268,
197336,
197341,
232707,
232708,
},
["Raggio di Malfurion"] = {
197269,
},
["Faster Than Light Trigger"] = {
197270,
},
["Nebbie Prosciugaspirito"] = {
197273,
},
["Tiro Fulminante"] = {
197278,
197370,
197371,
254978,
256007,
260740,
283377,
},
["Test - Tic Tac Toe interact"] = {
197280,
},
["CSA Test Spell"] = {
197320,
},
["Arena Fulminante"] = {
197325,
},
["Cancel Client-Side Scene: Pre-Huln Flashback"] = {
197331,
},
["Barile Errante"] = {
197332,
197362,
212045,
212046,
212083,
},
["Benedizione di Eche'ro"] = {
197342,
},
["Ricognitore"] = {
197343,
228350,
},
["Vincolo di Hati"] = {
197344,
197401,
282143,
},
["Scaling By Item Level"] = {
197345,
197352,
197378,
202569,
202571,
202592,
},
["Chen Holding Keg and Staff"] = {
197347,
},
["Trappola Crudele"] = {
197348,
197349,
197379,
197757,
204348,
204384,
204435,
204436,
204440,
395834,
395835,
395836,
395837,
},
["Chela"] = {
197350,
},
["Evocazione: Serpe delle Nubi"] = {
197353,
211870,
},
["Impeto del Fulmine"] = {
197354,
197465,
197466,
},
["Cat Boss Reveal Scene"] = {
197355,
},
["Cancel/Complete Scene - Hunter Boss"] = {
197356,
},
["AoE Dummy"] = {
197357,
212111,
},
["Vincolato a Roccavento"] = {
197364,
},
["Profondità Schiaccianti"] = {
197365,
292227,
303825,
303828,
428542,
1280155,
1280858,
1280860,
1280861,
1280863,
},
["Vincolato a Orgrimmar"] = {
197366,
},
["Fury Power Override"] = {
197367,
},
["Morso del Destino"] = {
197369,
},
["Speciale del Tuono"] = {
197373,
},
["Bug Sprayer Cosmetic"] = {
197377,
},
["Armi Levigate"] = {
197382,
},
["Grido dell'Incubo"] = {
197384,
},
["Dettagli Sacca"] = {
197387,
},
["Vincolo della Tempesta"] = {
197388,
211145,
211146,
211147,
211148,
215771,
255028,
255127,
258300,
1251059,
1251069,
},
["Atto Finale: Sventramento"] = {
197393,
197496,
340600,
385949,
},
["Ottenimento Energia"] = {
197394,
},
["Atto Finale: Lamascura"] = {
197395,
197498,
},
["Dardo di Mana"] = {
197397,
211169,
389583,
},
["Pinta Curativa"] = {
197403,
198339,
202519,
204341,
305959,
},
["Atto Finale"] = {
197406,
340089,
382525,
395717,
395718,
395721,
395722,
},
["Filmato del Funerale"] = {
197410,
},
["Scalar Sight"] = {
197412,
},
["Sifone di Faglia"] = {
197413,
197417,
1285923,
1285925,
},
["Riverbend Phase Nixxer"] = {
197416,
},
["Recisione Vendicativa"] = {
197418,
197429,
},
["Tempo Burrascoso"] = {
197420,
200699,
398498,
398512,
398515,
398520,
398521,
398522,
398589,
398590,
404503,
404506,
404566,
404568,
404570,
404572,
404581,
404582,
},
["Riverbend Approach - Clean-Up"] = {
197424,
},
["Viltaglio"] = {
197427,
203637,
203641,
205046,
217939,
219047,
226730,
240202,
241212,
248509,
1293415,
1293418,
1294763,
},
["Mesa Approach - Clean-Up"] = {
197435,
},
["Avatar della Vendetta"] = {
197438,
197796,
197802,
204984,
},
["Attivazione Emergenza"] = {
197440,
197441,
},
["Leggiadria"] = {
197443,
},
["Koda Beam"] = {
197445,
},
["Faro dell'Araldo della Luce"] = {
197446,
},
["Fendente Demoniaco"] = {
197450,
},
["Raggio di Elothir"] = {
197452,
},
["Vento Accecante"] = {
197455,
},
["Protezione del Guardiano"] = {
197456,
},
["Al Fronte"] = {
197457,
},
["Kill Credit: Understone Breacher"] = {
197458,
},
["Approccio di Rivocurvo"] = {
197459,
202106,
},
["Volo: Cascate Silvane"] = {
197460,
},
["Mesa Approach - Teleport 05"] = {
197461,
},
["Fiume Sotterraneo"] = {
197462,
},
["Profondità Senza Fine"] = {
197467,
},
["Speranza Rinnovata"] = {
197469,
},
["Ael'yith - Intro"] = {
197472,
197522,
},
["Evocazione: Fantasma delle Nebbie"] = {
197473,
},
["Ael'yith - Tyndrissen"] = {
197474,
},
["Ael'yith - Ishkaneth"] = {
197475,
},
["Ael'yith - Getting Madder"] = {
197476,
},
["Ael'yith - Siphon Destroyed"] = {
197477,
},
["Object Placement Visual"] = {
197485,
},
["Morso della Regina"] = {
197486,
197493,
},
["Kill Credit/Teleport - Summon Ysera Scene"] = {
197487,
},
["Affinità dell'Equilibrio"] = {
197488,
197632,
},
["Affinità dell'Aggressore Ferino"] = {
197490,
202155,
202157,
},
["Affinità del Guardiano Ferino"] = {
197491,
217615,
},
["Affinità della Rigenerazione"] = {
197492,
},
["Sangue Furente"] = {
197500,
1331260,
},
["Ashran - Active Enable Flying Mounts"] = {
197510,
},
["Detonazione Lama Lunare"] = {
197513,
},
["Credit - Revil Convinced"] = {
197516,
},
["Influenza Astrale"] = {
197524,
},
["Morso Indebolente"] = {
197525,
197534,
},
["General Trigger 40 to Hunter NPCs"] = {
197533,
},
["General Trigger 30 to Hunter NPCs"] = {
197536,
},
["Siphon Destroyed"] = {
197544,
},
["Lama Brutale"] = {
197546,
},
["General Trigger 45 to Hunter NPCs"] = {
197553,
},
["General Trigger 99 to Hunter NPCs"] = {
197555,
},
["Uccisione Demoniaca 500"] = {
197557,
},
["Oro's Overlook: Event Start"] = {
197559,
},
["Valore del Vendicatore"] = {
197561,
290495,
},
["Torrente Oscuro"] = {
197562,
197564,
197565,
250318,
250319,
250324,
254046,
254047,
254049,
260216,
1289595,
1289597,
1289598,
1289600,
},
["Teletrasporto: Terreni di Caccia"] = {
197575,
},
["Teletrasporto: Sala dell'Idromele"] = {
197577,
},
["Vileruzione"] = {
197579,
211881,
218621,
223800,
223801,
225084,
225238,
225256,
225258,
225266,
225267,
228896,
228903,
228904,
228905,
230120,
230123,
234346,
238492,
240361,
240494,
241555,
250903,
250906,
251748,
251749,
251750,
1218093,
1294766,
},
["Colpo di Bile"] = {
197582,
197594,
},
["Hess 3 Tribes Complete"] = {
197585,
197588,
},
["Verme Marchiato"] = {
197591,
},
["Arrivo di Malgalor"] = {
197593,
197685,
},
["Kill Credit: \"Quality of Life\" Iadreth Found"] = {
197600,
},
["Abbraccio dell'Oscurità"] = {
197603,
197604,
323149,
325697,
418033,
},
["Folla"] = {
197607,
225288,
},
["Sangue Demoniaco"] = {
197608,
197609,
},
["Secondo Shuriken"] = {
197610,
197611,
},
["General Trigger 50 to Hunter NPCs"] = {
197612,
},
["Cat Boss Runs To Cave Scene"] = {
197615,
},
["Cancel/Complete Scene - Boss To Cave"] = {
197616,
},
["Sciame della Stirpe"] = {
197627,
},
["Apprendi Punto Volo"] = {
197631,
197633,
197634,
244467,
244468,
244469,
244470,
},
["Corrupted Wounds - AI Cast"] = {
197635,
},
["The Dawning Light - Abandon"] = {
197636,
},
["Raggio di Conservazione"] = {
197642,
},
["Esercito Personale"] = {
197643,
333672,
442714,
},
["Ombre Esplosive"] = {
197645,
201025,
201028,
229160,
229161,
315011,
315012,
315013,
},
["Acquisizione Lancia"] = {
197649,
197650,
197651,
},
["Amateur Hunter Conversation"] = {
197652,
},
["Val'sharah Playtest"] = {
197654,
},
["Conversation: Amateur Hunters"] = {
197655,
},
["Force Reaction 1 = Enemy"] = {
197656,
},
["Ebonhorn Air Event"] = {
197657,
},
["Koda Green Shout FX"] = {
197665,
},
["Koda Portal Impact"] = {
197667,
},
["Portal Precast Visual"] = {
197669,
},
["Mani della Natura di Elothir"] = {
197671,
},
["I will"] = {
197672,
},
["Forza Oreficeria"] = {
197676,
},
["Genn Greymane Follow-Up Conversation"] = {
197678,
},
["Rimozione Ferite Corrotte"] = {
197679,
},
["Play Summon Ysera Scene REVISED"] = {
197680,
},
["Terrore Implacabile"] = {
197681,
},
["Scenario - Advance Step Dummy Spell"] = {
197682,
},
["Fase"] = {
197683,
277711,
279699,
279700,
280644,
327483,
330724,
331910,
1230315,
1230941,
1231865,
1285715,
1290577,
1292887,
1293658,
},
["Reactivate Ward Credit"] = {
197684,
},
["Evocazione: Cristallo Scheggianera"] = {
197686,
},
["Ferino Passivo"] = {
197692,
},
["Conversation: Kindle Spawns"] = {
197693,
},
["Candle of Command: Complete"] = {
197698,
},
["Vilavvelenato"] = {
197702,
237887,
238565,
},
["Test di Jared"] = {
197705,
},
["Abiti della Disciplina"] = {
197711,
216135,
},
["Soppressione Rapida"] = {
197713,
},
["Carica Anziana"] = {
197714,
197718,
197719,
197720,
},
["Limite tra Ombra e Luce"] = {
197715,
},
["Generic - Small Camera Shake on Impact (Players only - 150 yard radius)"] = {
197722,
},
["Aura di Prevenzione"] = {
197723,
197725,
214658,
227084,
231603,
236783,
246117,
258370,
258732,
258733,
258734,
305265,
},
["Force EyeBeam"] = {
197726,
197732,
},
["Vate della Rovina"] = {
197727,
205755,
1247499,
1253676,
1264087,
1265768,
},
["Anduin Intro Conversation"] = {
197728,
197865,
},
["Scudo della Fede"] = {
197729,
368424,
368861,
},
["Ping Anduin for Reaction on Enter"] = {
197730,
},
["Montante Brutale"] = {
197733,
},
["Sguardo del Predatore"] = {
197736,
197737,
197738,
289418,
298073,
298075,
},
["Dissoluzione Cristallo"] = {
197741,
},
["Vilpezza"] = {
197748,
},
["Acque Turbolente"] = {
197752,
197753,
197858,
358298,
394493,
394495,
394497,
394507,
},
["Summon Taxi to Val'sharah"] = {
197754,
},
["Conversation - Player Intro"] = {
197755,
},
["Kill Credit: Portal to Val'sharah"] = {
197756,
},
["Fire - Boss Talk"] = {
197760,
},
["Incantesimo di Prova"] = {
197761,
237625,
242495,
392261,
},
["Rapidità Pia"] = {
197766,
197767,
},
["Trappola di Cristallo"] = {
197769,
197771,
197773,
},
["Test Client Scene"] = {
197777,
},
["Tentacolo"] = {
197778,
201178,
201300,
269430,
277141,
285205,
306259,
405697,
405701,
405767,
405831,
407737,
407742,
407743,
1290883,
1290885,
1290888,
1290889,
},
["Domare le Ombre"] = {
197779,
},
["Condivisione nella Luce"] = {
197781,
210027,
},
["Pelle Notturna"] = {
197782,
},
["Save Yourself: Teleport In, Intermediate Loc"] = {
197790,
},
["Save Yourself: Summon Farondis Vehicle, Intermediate Loc"] = {
197791,
},
["Leaders Conversation + Kill Credit"] = {
197794,
},
["Colpo Annichilente"] = {
197807,
197829,
},
["Malfurion Precast Nature Hands"] = {
197808,
},
["Mani della Natura di Malfurion"] = {
197809,
},
["Contusione Malvagia"] = {
197810,
},
["Barriera del Devoto"] = {
197815,
},
["Spegnimento Fiamma"] = {
197819,
},
["Enveloping Darkness: Periodic Aura"] = {
197820,
},
["Terreno Vilinfiammato"] = {
197821,
},
["Enveloping Darkness: Periodic Trigger"] = {
197822,
},
["Give Varian's Letter to Player"] = {
197826,
},
["Sigurd Kill Credit"] = {
197830,
},
["Fede Distorta"] = {
197831,
197832,
},
["The Fel Hammer Beam Event: Fel Beam from Top to Bottom Bunny"] = {
197833,
},
["Tempesta di Shuriken"] = {
197835,
203869,
212743,
224990,
235847,
1269340,
1269678,
1279401,
},
["The Fel Hammer Beam Event: Bottom Bunny Fel Orb & Grow Aura"] = {
197836,
},
["Rabbia dei Venti"] = {
197839,
198213,
},
["The Fel Hammer Beam Event: Shrink Aura"] = {
197843,
},
["The Fel Hammer Beam Event: Top Bunny Grow Aura"] = {
197844,
},
["The Fel Hammer Beam Event: Top Bunny Orb Aura"] = {
197845,
},
["Luci Luminose, Ombre Oscure"] = {
197846,
},
["The Fel Hammer Beam Event: Lady-in-Waiting Beam"] = {
197847,
},
["Colpo d'Annegamento Potenziato"] = {
197854,
},
["Falciata Infernale"] = {
197856,
197857,
},
["Viaggio a Pandaria"] = {
197869,
201202,
206575,
220623,
220907,
},
["Melma Pustolosa"] = {
197870,
200422,
202483,
202485,
202487,
},
["Genn Outdoor Approach Conversation"] = {
197872,
197876,
},
["Ascia con Rune Intagliate"] = {
197880,
197882,
},
["7.0 Artifacts - All Weapons - General Weapon Equipped Passive (CSA)"] = {
197886,
},
["Esplosione di Algamolle"] = {
197887,
},
["Send General Trigger 89"] = {
197888,
197893,
},
["Tuono Concentrato"] = {
197895,
},
["Missione completata"] = {
197896,
295484,
},
["Set Self to Clawdayshus Phase"] = {
197898,
},
["Sagoma"] = {
197899,
},
["Velo Avvolgente"] = {
197900,
},
["Warrior Order Formation - Dalaran Aura"] = {
197902,
},
["Pace dei Sensi"] = {
197903,
},
["Stivali Impolverati"] = {
197906,
},
["Kobold Quests: Leave Throne"] = {
197907,
},
["Potere Astrale"] = {
197911,
},
["Controincantesimo Concentrato"] = {
197913,
},
["Ombre Oscure"] = {
197914,
197917,
216212,
324745,
},
["Cicli della Vita"] = {
197915,
197916,
197919,
},
["Luci Luminose"] = {
197918,
},
["Meet with Saurfang Credit"] = {
197921,
},
["Teschio Maledetto"] = {
197926,
201841,
201861,
1299730,
1299732,
1299733,
1299736,
1303876,
1303886,
1305344,
1305352,
1305353,
},
["\"Meet with Vol'jin\" Credit"] = {
197927,
},
["Rabbia della Tempesta"] = {
197929,
197930,
214713,
217365,
},
["Modello: Pietraceleste Versatile"] = {
197931,
},
["Venti Turbolenti"] = {
197932,
197933,
251884,
251889,
404855,
},
["Cosmetic - Healing Wave"] = {
197935,
},
["Sfida ai Re Vrykul"] = {
197940,
},
["Conversation - Horde Leaders"] = {
197944,
},
["Prosciugamento Volontà"] = {
197950,
},
["Compassione"] = {
197951,
336674,
363566,
},
["Aggressività"] = {
197954,
243192,
243193,
243557,
243559,
},
["Interact: Fjolrik Firm"] = {
197955,
},
["Interact: Fjolrik Poke"] = {
197958,
},
["Immagine dell'Incubo"] = {
197960,
204969,
204971,
207637,
209647,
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
198381,
198391,
227483,
227484,
227485,
227487,
227488,
227602,
227610,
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
256885,
256887,
264104,
264105,
354926,
354927,
354928,
357046,
1224801,
1224842,
1224845,
1225787,
1225792,
1225796,
1268925,
},
["Cacofonia Ruggente"] = {
197969,
197982,
197984,
197986,
197988,
197989,
208642,
},
["Block Scene"] = {
197970,
},
["Rosalyn Speaks: Bridge"] = {
197973,
},
["Assalto Spaccaossa"] = {
197974,
},
["Start Escort"] = {
197978,
205692,
},
["Evocazione: Revil"] = {
197979,
197981,
198266,
198267,
198481,
198482,
199625,
199626,
199657,
},
["Cacofonia dell'Incubo"] = {
197980,
},
["Fuori Portata"] = {
197983,
205697,
212822,
235173,
243749,
1290061,
},
["A Portata"] = {
197985,
205698,
235174,
243750,
426828,
426829,
426830,
},
["Command Tornado"] = {
197987,
},
["Range Check Trigger"] = {
197990,
205693,
235175,
},
["Diretto Pungente"] = {
197991,
},
["Cappello di Jackie"] = {
197993,
},
["Accept Saurfang's Offer Credit"] = {
197994,
},
["Fonte"] = {
197995,
197997,
198117,
},
["Evocazione: Guardiano dei Titani"] = {
197998,
},
["Resume Escort"] = {
198001,
205700,
235176,
},
["Impeto dell'Irruzione"] = {
198002,
198003,
198004,
198007,
198009,
198093,
198102,
204881,
},
["Amici per la Vita (o Neutrali)"] = {
198005,
},
["Armi"] = {
198008,
223045,
223048,
223049,
226692,
226693,
247917,
247922,
247928,
290588,
290611,
290612,
290638,
},
["Resume Escort Low"] = {
198012,
205699,
235172,
},
["Teletrasporto Esterno"] = {
198022,
},
["Terreno Cristallino"] = {
198024,
198028,
215898,
216470,
216488,
470381,
},
["Crea conversazione"] = {
198029,
217860,
217861,
218941,
219078,
219079,
219101,
},
["Martello Divino"] = {
198034,
198137,
432929,
1236942,
1249047,
},
["Assalto del Templare"] = {
198036,
407480,
444722,
1260091,
},
["Stage 1 RP"] = {
198043,
},
["Stage 2 RP"] = {
198044,
},
["Stage 3 RP"] = {
198045,
},
["Stage 4 RP"] = {
198046,
},
["Stage 5 RP"] = {
198047,
},
["Stage 6 RP"] = {
198048,
},
["Aura della Celerità"] = {
198055,
},
["Cue Mylra Spawn Actions"] = {
198061,
},
["Armatura di Ariafatua"] = {
198062,
},
["Determinazione Bruciante"] = {
198063,
221404,
233973,
},
["Mantello Prismatico"] = {
198064,
198065,
},
["Aura - Mylra has Fallen"] = {
198066,
},
["Potenza del Lato Oscuro"] = {
198068,
198069,
225795,
277905,
},
["Peccati Multipli"] = {
198074,
198076,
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
205807,
227781,
227782,
315671,
315674,
315685,
315690,
315691,
315848,
315894,
},
["Sguardo d'Odio"] = {
198079,
331209,
339057,
},
["Carica d'Odio"] = {
198080,
198250,
224188,
},
["7.0 Jewelcrafting - Startquest Choice 1"] = {
198082,
198218,
199429,
},
["7.0 Jewelcrafting - Startquest Choice 2"] = {
198083,
198219,
199430,
},
["7.0 Jewelcrafting - Startquest Choice 3"] = {
198084,
198220,
199431,
},
["Modello: Ambra Profonda Letale"] = {
198085,
},
["1st Ambush Ping"] = {
198087,
},
["Evocazione: Cavaliere Oscuro"] = {
198089,
198090,
198091,
198191,
198192,
198193,
198195,
198205,
198206,
198210,
},
["Veleno Strisciante"] = {
198092,
198097,
354895,
354896,
1295676,
1295679,
1295690,
1299185,
},
["Ghiaccio Denso"] = {
198096,
},
["Seguace Non di Stanza"] = {
198098,
},
["Raccolta Lame di Guerra"] = {
198101,
},
["Impatto dell'Irruzione"] = {
198109,
266940,
},
["Scudo Temporale"] = {
198111,
401280,
1244673,
},
["Leyfall: Seen Scene - Dragon Lifts Big Crystal"] = {
198113,
},
["Increspature Temporali"] = {
198116,
},
["Rokmora Ability Callout 01"] = {
198122,
},
["Frantumazione Profonda"] = {
198123,
198124,
1247025,
},
["Rokmora Ability Callout 02"] = {
198125,
},
["Pugnali Volanti"] = {
198128,
265679,
329916,
381631,
389245,
},
["Modello: Azsunite Rapida"] = {
198129,
},
["Modello: Opale Magistrale della Regina"] = {
198130,
},
["Venti Furenti"] = {
198133,
384637,
386849,
401178,
401217,
401227,
},
["Rokmora Callout 01"] = {
198135,
},
["Rokmora Callout 02"] = {
198136,
},
["Forma di Ghiaccio"] = {
198144,
},
["Collasso Nervoso"] = {
198145,
198222,
300877,
301484,
},
["Getto Devastante"] = {
198146,
},
["PvP Stats - Set Stats - Script Effect"] = {
198147,
},
["Freddezza Concentrata"] = {
198148,
},
["Tormento dei Deboli"] = {
198151,
252906,
252907,
},
["Invisibilità di Massa"] = {
198158,
327659,
327872,
327876,
328503,
333103,
414664,
},
["Return to the Black Temple: Keystone Activated Beam"] = {
198159,
},
["Percorso Aereo: Totem del Fulmine"] = {
198160,
},
["Evocazione: Ragni Sanguisuga"] = {
198164,
},
["Chiusura Piastrella"] = {
198165,
},
["Apertura Piastrella"] = {
198167,
},
["Teletrasporto: Mastio di Grommash"] = {
198174,
198175,
},
["Teletrasporto: Impeto"] = {
198176,
},
["Reverse Cast Ride Vehicle"] = {
198177,
255427,
255428,
258344,
289028,
},
["Ritardo Scorta"] = {
198181,
205701,
235170,
},
["Seguace: Eitrigg"] = {
198182,
},
["Volo: Celaria"] = {
198183,
199305,
199309,
199310,
199506,
},
["2nd Ambush Trigger"] = {
198184,
},
["Risveglio del Fulmine"] = {
198186,
},
["Vincolo d'Onore"] = {
198187,
198188,
468809,
},
["2nd Ambush Ping"] = {
198196,
},
["Genn Greymane Main Conversation"] = {
198197,
},
["Ripristino Dignità"] = {
198198,
},
["Ping Outdoor Genn and Retinue for Departure"] = {
198199,
},
["Escort Flavor Trigger"] = {
198200,
},
["3rd Ambush Trigger"] = {
198203,
},
["Ragno Sanguisuga"] = {
198204,
},
["Conversation - Alfhild Saves Player"] = {
198208,
},
["Cavalcatura Grifone Gilneano"] = {
198209,
200791,
},
["Area Trigger 3"] = {
198212,
},
["Unummon Revil"] = {
198215,
198268,
199627,
},
["Has Recently Talked"] = {
198223,
},
["Inizio Combattimento di Squadra"] = {
198224,
},
["Svenuto di Recente"] = {
198225,
},
["Intro Conversation"] = {
198226,
198227,
204004,
204161,
204168,
204173,
204177,
204670,
204673,
204675,
204997,
205010,
205529,
205859,
206322,
206324,
206325,
206437,
206501,
206511,
206518,
206521,
206522,
206582,
206691,
206692,
206693,
206703,
206736,
207015,
207019,
207021,
207024,
207026,
207031,
207211,
207482,
208251,
208254,
208259,
208261,
208263,
208265,
208267,
208303,
208305,
208310,
208441,
208449,
208457,
208484,
208502,
208603,
208632,
208711,
208745,
208750,
208754,
208787,
208810,
208933,
208976,
209051,
209053,
209074,
209077,
209143,
209265,
209305,
209327,
209361,
209397,
209550,
209588,
209710,
209736,
209750,
209759,
209761,
209763,
209770,
209772,
209774,
209776,
209899,
209922,
209995,
210192,
210407,
210440,
210561,
210627,
210709,
210869,
211323,
211351,
211355,
211358,
211360,
211363,
211373,
211518,
211595,
211604,
211608,
211620,
211651,
211889,
212249,
212344,
212345,
212346,
212347,
212417,
212446,
213067,
213069,
213071,
213073,
213346,
213926,
213928,
214387,
214981,
214983,
215340,
215360,
215371,
215473,
215610,
215612,
215614,
215616,
215676,
215823,
215894,
215958,
215989,
216049,
216052,
216061,
216081,
216083,
216102,
216148,
216737,
217405,
217406,
217407,
217408,
217409,
217775,
217797,
218030,
218031,
218032,
218033,
218034,
218037,
218044,
218045,
218046,
218047,
218048,
218049,
218050,
218066,
218067,
218068,
218069,
218070,
218071,
218074,
218364,
218978,
218980,
218981,
218982,
218984,
218985,
219850,
220798,
220800,
220804,
220806,
220809,
220811,
220813,
220818,
220820,
220822,
220824,
220826,
220828,
220830,
220833,
220837,
220858,
220863,
220866,
221066,
221072,
221073,
221074,
221077,
221125,
221644,
221712,
221716,
221717,
221850,
221852,
221854,
221870,
221879,
221888,
221892,
221894,
222107,
222263,
222496,
222698,
222700,
222708,
222718,
222721,
222723,
222729,
222732,
222736,
222739,
222742,
222745,
222750,
222753,
222757,
222765,
222817,
222940,
223072,
223073,
223139,
223293,
223319,
223349,
223367,
223680,
223859,
223877,
223879,
223881,
223883,
223888,
223890,
223906,
223909,
224493,
224644,
224645,
226485,
226488,
226490,
226981,
226985,
226986,
227831,
227835,
227863,
228892,
229047,
229068,
229078,
229364,
229446,
229472,
229482,
229552,
229668,
229672,
229801,
229814,
229891,
229896,
229901,
230019,
230127,
230128,
230129,
230130,
230131,
230151,
230278,
230279,
230393,
230402,
230426,
230427,
230485,
230494,
230856,
230876,
230895,
230938,
231011,
231128,
231274,
231365,
231366,
231471,
231472,
231473,
231474,
231475,
231476,
231477,
231478,
231703,
231712,
231883,
232064,
232288,
232333,
232410,
232420,
232614,
232625,
232970,
233042,
233825,
233889,
234116,
234118,
234465,
234467,
234470,
234471,
234484,
234486,
234601,
234695,
234708,
234961,
234963,
234981,
234982,
234988,
235000,
235066,
235093,
235145,
235147,
235149,
235233,
235244,
235290,
235428,
235481,
235546,
235548,
235549,
235593,
235632,
235634,
235636,
235643,
235668,
235671,
235717,
235771,
235865,
236080,
236083,
236084,
236085,
236090,
236091,
236092,
236096,
236097,
236098,
236099,
236100,
236250,
236266,
236270,
236331,
236342,
236533,
236580,
236759,
237224,
237334,
237556,
237694,
237717,
237877,
238248,
239025,
239028,
239030,
239032,
239034,
239036,
239062,
239332,
239347,
239801,
239839,
239841,
239844,
239848,
239850,
239853,
239857,
239861,
239864,
239866,
239868,
239869,
239872,
239889,
239894,
240282,
240320,
240407,
240489,
240587,
240597,
240615,
240617,
240619,
240714,
240722,
240756,
241029,
241037,
241051,
241054,
241073,
241075,
241080,
241086,
241126,
242095,
245641,
245896,
247657,
247658,
247659,
247662,
247664,
247665,
248569,
251424,
251426,
251428,
251430,
251432,
251434,
251436,
251438,
251440,
253017,
254319,
257080,
257082,
257083,
258268,
258894,
258934,
259118,
262386,
262565,
263000,
263491,
263530,
263804,
263879,
263888,
264043,
264182,
264842,
266302,
267130,
267284,
267392,
267438,
267505,
268289,
269190,
269209,
269211,
270245,
270253,
270255,
270937,
270940,
270943,
270944,
270947,
270948,
271060,
271065,
271067,
271118,
271119,
271122,
271123,
271124,
271125,
271126,
271127,
271128,
271129,
271130,
271131,
271150,
271151,
271153,
271155,
271159,
271161,
272158,
272159,
272160,
272963,
272964,
272965,
272966,
272967,
273158,
273163,
273187,
273205,
273207,
273210,
273212,
273399,
273407,
273425,
273575,
273579,
273638,
273789,
273801,
273877,
273883,
273965,
274028,
274035,
274422,
274950,
274966,
275048,
275114,
275285,
275289,
275501,
275503,
275505,
275519,
275520,
275521,
275533,
275534,
275536,
275626,
275643,
276043,
276044,
276052,
276062,
276063,
276064,
276073,
276075,
276077,
276269,
276271,
276284,
276288,
276843,
276875,
276877,
277368,
277370,
277640,
281337,
281339,
281856,
281857,
305610,
305614,
306966,
306993,
306997,
318284,
324674,
324675,
324711,
324799,
326850,
327537,
327969,
327971,
328810,
329055,
329179,
329356,
329897,
330949,
331358,
331373,
331466,
331625,
332138,
332219,
332348,
332587,
333324,
333822,
335666,
336018,
},
["Martello delle Tempeste"] = {
198228,
},
["See Treasure"] = {
198230,
},
["Avvolgimento Uovo"] = {
198231,
},
["Evocazione: Intrappolatore di Demoni"] = {
198232,
},
["Uova di Ragno"] = {
198235,
198237,
214799,
},
["Forgiato nella Lava"] = {
198236,
},
["Spirito del Maelstrom"] = {
198238,
198240,
204880,
},
["Gancio Brutale"] = {
198245,
214168,
214169,
228780,
228784,
},
["Windwalker - Intro"] = {
198246,
},
["Impeto di Vento"] = {
198247,
},
["Guarigione Elementale"] = {
198248,
198249,
},
["Player Choice"] = {
198257,
198430,
198431,
198902,
198922,
199411,
199654,
199699,
199700,
199985,
199992,
203654,
205790,
219907,
222871,
222877,
223033,
223050,
223051,
223196,
223244,
223261,
223300,
223393,
223569,
223720,
223833,
226031,
226320,
226346,
226384,
226401,
226500,
226503,
226513,
226596,
226601,
226684,
226688,
226729,
226752,
226771,
229720,
},
["Tempesta Radiante"] = {
198263,
201006,
201008,
},
["Spartire il Malloppo"] = {
198265,
198368,
},
["Carica del Pirata"] = {
198270,
198272,
198336,
228638,
},
["Follow Messenger Grozrug Credit"] = {
198274,
},
["Modello: Anello di Pietraceleste"] = {
198280,
},
["Modello: Anello di Ambra Profonda"] = {
198281,
},
["Modello: Anello di Azsunite"] = {
198282,
},
["Credit - Camp Investigated"] = {
198287,
},
["Scarabeo Ingioiellato di Li Li"] = {
198291,
},
["Assalti del Vento"] = {
198292,
198293,
262112,
262114,
},
["Valid Target"] = {
198294,
},
["Kill Credit: \"Mglrgrs Of Our Grmlgrlr\""] = {
198295,
208920,
215134,
},
["Guarigione Spirituale"] = {
198296,
},
["Tempeste Convergenti"] = {
198300,
384363,
420305,
},
["Costruzione Pira di Throndyr"] = {
198301,
},
["Introduzione Cordana"] = {
198309,
198312,
},
["Ascia a Filo di Rasoio"] = {
198313,
},
["See Treasure: Tracking Quest"] = {
198316,
198319,
198344,
},
["Jace's Escort Conversation"] = {
198325,
},
["Cue Li Li to do Blinding Wind"] = {
198326,
},
["Sintonizzazione Bussola"] = {
198333,
198335,
198424,
198425,
198444,
198445,
},
["Flamescale Spawn"] = {
198338,
},
["Vigore di Brandolf"] = {
198346,
},
["Raccolta del Maelstrom"] = {
198349,
},
["[UNUSED]Equip Fel-Infused Warglaives"] = {
198352,
},
["Strappo Spirituale"] = {
198354,
},
["Conversation: Immolanth Accept"] = {
198359,
},
["Summon Quest Flavor NPC"] = {
198362,
},
["Utilizzo Vorgos"] = {
198373,
},
["Alzabrul di Pietrascura"] = {
198380,
},
["Lancio Cristallo di Pietrascura"] = {
198382,
198383,
213924,
},
["Disaccordo Echeggiante"] = {
198392,
},
["Placeholder Completion Button"] = {
198403,
},
["Grido Agghiacciante"] = {
198405,
228609,
453577,
},
["Dardo Necrotico"] = {
198407,
259602,
259771,
288210,
304244,
304258,
312674,
318243,
318822,
320170,
320171,
320462,
323724,
325386,
327188,
327532,
329041,
330784,
332650,
333544,
337647,
340365,
348017,
433053,
434673,
1216475,
1216476,
1217138,
1250666,
1250668,
1250672,
1250676,
1260738,
1261326,
1297055,
1297086,
},
["Infusione Necrotica"] = {
198410,
},
["Raffica Necrotica"] = {
198414,
288300,
317367,
328445,
328446,
339129,
350583,
350588,
361571,
361613,
451268,
},
["TBD <NYI>"] = {
198423,
},
["Morte dell'Anima"] = {
198426,
},
["Banchetto dei Viventi"] = {
198427,
},
["Assalto della Montagna"] = {
198428,
198475,
216290,
216292,
},
["Affinità Animale"] = {
198433,
217307,
226324,
},
["Lupo Alfa"] = {
198434,
198453,
198455,
198486,
234994,
},
["Sopravvivenza"] = {
198435,
208031,
223729,
226331,
},
["Precisione di Tiro"] = {
198436,
223728,
226328,
},
["Naufragio"] = {
198437,
198438,
198926,
209755,
209757,
209764,
209768,
272245,
},
["PvP Stats - Spec Stat Template - All Specs"] = {
198439,
},
["Point Trigger"] = {
198447,
},
["Point Area Trigger"] = {
198450,
},
["Ascia Runica"] = {
198451,
212342,
212368,
},
["Varco della Legione - Teletrasporto"] = {
198452,
},
["Holy Weapon Equipped Passive"] = {
198456,
},
["Fel Weapon Equipped Passive"] = {
198457,
},
["Shadow Weapon Equipped Passive"] = {
198458,
},
["Blood Weapon Equipped Passive"] = {
198459,
},
["Fire Weapon Equipped Passive"] = {
198460,
},
["Soul Weapon Equipped Passive"] = {
198461,
},
["Lightning Weapon Equipped Passive"] = {
198463,
},
["Water Weapon Equipped Passive"] = {
198465,
},
["Wind Weapon Equipped Passive"] = {
198466,
},
["Arcane Weapon Equipped Passive"] = {
198467,
},
["Ice Weapon Equipped Passive"] = {
198468,
},
["Brew Weapon Equipped Passive"] = {
198469,
},
["Mist Weapon Equipped Passive"] = {
198471,
},
["Nature Weapon Equipped Passive"] = {
198472,
},
["Potere Infernale"] = {
198479,
198488,
228792,
228793,
},
["Bevuta in Compagnia"] = {
198489,
198491,
212210,
354425,
},
["Braccio della Morte"] = {
198490,
217959,
},
["Caccia al Sangue"] = {
198492,
198498,
198708,
},
["Vilfiele"] = {
198501,
},
["A Portata di Mano"] = {
198504,
},
["Lupi del Fato"] = {
198505,
226015,
},
["Postura della Montagna"] = {
198509,
198510,
198564,
198565,
198569,
198616,
198617,
198619,
198630,
198631,
198713,
214423,
216249,
216250,
225928,
},
["Urto Frantumaossa"] = {
198511,
},
["Impatto Brutale"] = {
198512,
199553,
221144,
},
["Segnale del Vilpipistrello"] = {
198515,
},
["AOE Credit"] = {
198516,
198531,
},
["Morti Silenti"] = {
198517,
},
["Trigger Val'kyr"] = {
198522,
198523,
198536,
198539,
198540,
198542,
},
["Saccheggio Armatura"] = {
198529,
208535,
},
["Conversation - Necromancer Mystics"] = {
198532,
},
["Accept Quest (Ping Questgiver)"] = {
198534,
},
["Marchio delle Valkyra"] = {
198535,
},
["Conversation - Helarjar Sentry"] = {
198537,
},
["Conversation - Helarjar Commander"] = {
198538,
},
["Rituale dell'Ascesa"] = {
198546,
},
["Dissezione Squartante"] = {
198553,
},
["Revil Talk Trigger"] = {
198554,
},
["Spezzavertebre"] = {
198559,
198563,
},
["Conversation - Boss Spawn"] = {
198562,
},
["Attack Ping"] = {
198566,
234050,
},
["Phantasm Area Trigger"] = {
198567,
},
["Teletrasporto Fantasma"] = {
198570,
},
["Equipaggia Spada"] = {
198573,
},
["Ysera To Nightmare - Talking Head"] = {
198574,
},
["Conversation - Helya and the Blades"] = {
198575,
},
["Colpo Concussivo"] = {
198576,
},
["Pugno Selvaggio"] = {
198577,
214575,
468750,
},
["Ysera Circling Nightmare - Talking Head 01"] = {
198578,
},
["Ysera Circling Nightmare - Talking Head 02"] = {
198581,
},
["Ysera Circling Nightmare - Talking Head 03"] = {
198582,
},
["Flight Conversation 2"] = {
198585,
},
["Flight Conversation 1"] = {
198586,
},
["Flight Conversation 3"] = {
198587,
},
["Flight Conversation 4"] = {
198588,
},
["Catacombs Spirit Visual"] = {
198591,
198721,
},
["Base Trappola Spiritica"] = {
198592,
},
["Ysera At Cave - Talking Head"] = {
198593,
},
["Dardo Tonante"] = {
198595,
452445,
},
["Uccisione di Vorgos"] = {
198596,
},
["Tuonassalto"] = {
198599,
198605,
215429,
215430,
215553,
387125,
397740,
399507,
399605,
430013,
430038,
437717,
437719,
437730,
437743,
455094,
462763,
},
["Canalizzazione Trappola Spiritica"] = {
198601,
},
["Sparizione Azoran"] = {
198602,
},
["Esame Cadavere Alto Elfo"] = {
198606,
},
["Timer Corsa Radente"] = {
198609,
},
["Conversation - Helya Post Fight 1"] = {
198611,
198612,
},
["Macchina Rabbiosa"] = {
198613,
198614,
},
["Bruls Before Jewels - Kill Credit"] = {
198620,
},
["Pronto per la Battaglia"] = {
198621,
253900,
},
["Valhallas - To Hunting Ground"] = {
198624,
},
["Recisione Decisa"] = {
198635,
},
["Victory Line Conversation 1"] = {
198639,
},
["Victory Line Conversation 2"] = {
198640,
},
["Granbanchetto del Valhalla"] = {
198643,
},
["Victory Line Conversation 3"] = {
198644,
},
["Evocazione: Guardiano - Jabrul"] = {
198645,
},
["Maintained Summon Guardian - Jabrul"] = {
198646,
},
["Aggro Line Conversation 1"] = {
198648,
},
["Aggro Line Conversation 2"] = {
198649,
},
["Aggro Line Conversation 3"] = {
198650,
},
["Trucchetti Sporchi"] = {
198652,
198653,
},
["Spiriti Avidi"] = {
198654,
199568,
199576,
224680,
224733,
},
["Spiriti d'Ossa"] = {
198661,
},
["Carezza dell'Ombra"] = {
198665,
209427,
209708,
},
["Lame nel Buio"] = {
198675,
198688,
337149,
},
["Evocazione: Arpie"] = {
198692,
},
["Spirito Torturato"] = {
198702,
267226,
267227,
},
["Potenziamento Spettrale"] = {
198704,
},
["Evocazione: Arpie 02"] = {
198706,
},
["Assalto della Val'kyr"] = {
198715,
},
["Fuga a Salti"] = {
198722,
198792,
278079,
},
["Ira Sfrenata"] = {
198731,
198732,
262226,
262227,
},
["Infusione degli Elementi"] = {
198735,
},
["Fato Scatenato"] = {
198736,
199055,
},
["Distruzione Globo delle Tempeste"] = {
198742,
},
["Luce dei Valorosi"] = {
198743,
},
["Ping Vorgos For Liftoff"] = {
198746,
},
["Benedizione di Odyn"] = {
198747,
202160,
231410,
},
["Zaurac"] = {
198749,
198840,
},
["Completa"] = {
198751,
213132,
},
["Spiriti"] = {
198753,
263222,
},
["Prancing Escape Target"] = {
198759,
},
["Prancing Escape Validation Aura"] = {
198763,
},
["Modello: Zaffiro del Maelstrom Versatile"] = {
198797,
},
["Fungo Vile"] = {
198799,
198910,
198915,
198937,
198953,
220369,
},
["Collera Distruttiva"] = {
198802,
212991,
},
["Brutal Charge Cancel Aura"] = {
198805,
221142,
},
["Ombra del Colosso"] = {
198807,
429635,
},
["Catacombs Skull Visual"] = {
198809,
},
["Ularogg Ability Callout 03"] = {
198815,
},
["Canalizzazione Difesa delle Rune"] = {
198816,
},
["Eco dell'Urto"] = {
198821,
198827,
},
["Ularogg Callout 01"] = {
198822,
},
["Ularogg Callout 03"] = {
198823,
},
["Ularogg Ability Callout 02"] = {
198824,
},
["Ularogg Ability Callout 01"] = {
198825,
},
["Ularogg Ability Callout 04"] = {
198826,
},
["Piazzamento Aspetto"] = {
198829,
199694,
},
["Totem del Muro Terrigeno"] = {
198838,
},
["Muro Terrigeno"] = {
198839,
201633,
201657,
},
["Summon Vereesa, trigger next spell"] = {
198848,
},
["Rabbia Resistente"] = {
198877,
411764,
412591,
412595,
412598,
},
["Remove Passive Health Regen (50%)"] = {
198879,
},
["Ferite Pesantemente Corrotte"] = {
198880,
198881,
},
["Rimozione Ferite Pesantemente Corrotte"] = {
198882,
},
["Nebbie Pericolose"] = {
198883,
},
["Superspazzata"] = {
198884,
},
["Zaurac Dismount"] = {
198887,
},
["Interact: Stokalfr Quest Accept"] = {
198890,
},
["Tempesta Crepitante"] = {
198892,
198895,
198899,
198900,
198901,
198903,
220129,
220130,
220132,
220133,
},
["Learn of the Fate of the Horde Credit"] = {
198893,
},
["Teletrasporto: Funerale a Durotar"] = {
198896,
198897,
200282,
},
["Canzone di Chi-Ji"] = {
198898,
198909,
},
["Attivatore Fungo Vile"] = {
198907,
},
["Stop the Bombardment: Knockback from Devastator"] = {
198908,
},
["Scarica Vile"] = {
198916,
441612,
450394,
450395,
450522,
465175,
},
["Mastro Birraio"] = {
198921,
223240,
226726,
},
["Tempesta Cinerea"] = {
198928,
198929,
318418,
318420,
318605,
1254024,
1254054,
1254865,
},
["Off To Adventure!"] = {
198932,
},
["Neutrale con Jandvik"] = {
198938,
},
["Occhiali Sputapiombo dal Grilletto Facile"] = {
198939,
198991,
199005,
},
["Cattura di Shinfel"] = {
198940,
198942,
198949,
198951,
199175,
},
["Volo: Guardiaspiriti"] = {
198941,
218564,
},
["Infusione Oscura"] = {
198943,
265397,
265401,
269006,
269007,
271059,
274456,
274908,
276167,
277074,
277135,
278312,
280596,
1229523,
1229524,
1229526,
},
["Teletrasporto: Cacciatore per Scenario"] = {
198946,
},
["Tempesta Necrofaga"] = {
198947,
198957,
199032,
199035,
213890,
213891,
213893,
213894,
213902,
213903,
213904,
},
["Volo: Stromheim"] = {
198950,
199020,
207807,
209884,
209907,
209908,
210411,
210433,
210450,
224107,
},
["Velo della Mezzanotte"] = {
198952,
199027,
},
["Intaglio"] = {
198959,
263943,
272502,
277483,
315910,
315913,
321334,
431762,
453120,
458980,
1231428,
1266789,
},
["Tramortimento Anima"] = {
198961,
200905,
206303,
215936,
215938,
215940,
304164,
312582,
},
["Cieli Putridi"] = {
198963,
},
["Gru"] = {
198964,
},
["Occhiali Sputapiombo Tattici"] = {
198965,
198992,
199006,
},
["Occhiali Sputapiombo ad Azione Rapida"] = {
198966,
198993,
199007,
},
["Occhiali Sputapiombo Rinforzati"] = {
198967,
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
198972,
198999,
199013,
200271,
200297,
200341,
},
["Carica di Polvere da Sparo"] = {
198973,
199000,
199014,
200285,
200299,
202039,
},
["Pistola Curativa a Pompa"] = {
198974,
199001,
199015,
200287,
200300,
},
["Sprintazaino"] = {
198975,
199002,
199016,
199056,
199059,
199084,
200301,
},
["Automartello"] = {
198976,
199003,
199017,
199109,
},
["Pilone d'Individuazione Fallimenti"] = {
198977,
199004,
199018,
199115,
199117,
199923,
},
["Scarpe Esplosive"] = {
198978,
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
198981,
210696,
},
["Batteria di Razzy"] = {
198982,
},
["Modulo di Razzy - Tunnel Spaziotemporali"] = {
198983,
200149,
200161,
},
["Modulo di Razzy - Riparazioni"] = {
198984,
200087,
200158,
},
["Modulo di Razzy - Individuazione Fallimenti"] = {
198985,
200106,
200159,
},
["Modulo di Razzy - Fuochi d'Artificio"] = {
198987,
200144,
200160,
},
["Modulo di Razzy - Distributore di Cibo"] = {
198988,
200145,
200157,
},
["Modulo di Razzy - Orotron"] = {
198989,
200146,
200155,
},
["Modulo di Razzy - Combattimento Pilotato"] = {
198990,
200148,
200162,
},
["Forza Terrestre"] = {
199019,
199022,
409689,
452472,
},
["Assassino del Morale"] = {
199023,
},
["7.0 Artifacts - Dalaran Aura"] = {
199028,
},
["Avanzamento delle Valkyra"] = {
199033,
199034,
241840,
358411,
358412,
358423,
358574,
358575,
364967,
},
["Speak to the Warchief Credit"] = {
199039,
},
["Speak with Jace Credit"] = {
199046,
},
["Conversation - Funeral"] = {
199047,
},
["Intaglio Mortale"] = {
199050,
},
["General Trigger 99 (Override Points) (AE)"] = {
199052,
},
["Scatena Lava"] = {
199053,
},
["Scatena Fulmini"] = {
199054,
},
["Attend the Ceremony Credit"] = {
199057,
},
["Dissezione d'Anima"] = {
199061,
228363,
},
["Evocazione: Apata Volante"] = {
199065,
},
["Vilvisione"] = {
199075,
199081,
199082,
224079,
224080,
},
["Hidden Intentions - Kill Credit"] = {
199083,
},
["Calcaguerra"] = {
199085,
199086,
199088,
},
["Urto Sussultante"] = {
199090,
260275,
289511,
289515,
289519,
358475,
358477,
},
["Nube Ipnotizzante"] = {
199092,
199097,
199101,
199141,
199143,
204954,
},
["Ascia Devastante"] = {
199102,
199169,
301496,
301498,
301533,
456655,
456656,
456658,
},
["Vortice del Fato"] = {
199107,
199116,
199121,
},
["Sbudellamento Convulso"] = {
199108,
},
["Agonia Inimitabile"] = {
199111,
},
["Corruzione Malvagia"] = {
199112,
},
["Aura d'Individuazione Fallimenti"] = {
199118,
199119,
},
["Risucchio Totale"] = {
199120,
},
["Scudo e Spada"] = {
199127,
273444,
273445,
392533,
397843,
397844,
},
["Ombra Pura"] = {
199131,
},
["Creeping Doom / Pinning Spears Conversation 1"] = {
199133,
},
["Creeping Doom / Pinning Spears Conversation 2"] = {
199134,
},
["Creeping Doom / Pinning Spears Conversation 3"] = {
199135,
},
["Creeping Doom / Pinning Spears Conversation 4"] = {
199136,
},
["Petrifying Curse / Penetrating Spears Conversation 1"] = {
199137,
},
["Petrifying Curse / Penetrating Spears Conversation 2"] = {
199138,
},
["Petrifying Curse / Penetrating Spears Conversation 3"] = {
199139,
},
["Petrifying Curse / Penetrating Spears Conversation 4"] = {
199140,
},
["Carica Disarcionante"] = {
199146,
},
["Adam's Hunter's Mark Invisible Camera"] = {
199149,
},
["Colpo di Jagganoth"] = {
199150,
199154,
199156,
199162,
199166,
199170,
199189,
199190,
199191,
199192,
},
["Corna Penetranti"] = {
199151,
},
["Intrinsecamente Instabile"] = {
199152,
},
["Semi della Rovina"] = {
199153,
},
["Sciame Pungente"] = {
199155,
199157,
199160,
201733,
291421,
313988,
313989,
438677,
438687,
438708,
441641,
448663,
448672,
448673,
450728,
452230,
452231,
452233,
456252,
460041,
},
["Lancia Acida"] = {
199159,
199161,
199164,
},
["Incanti d'Ombra"] = {
199163,
},
["Lingua Biforcuta"] = {
199176,
199178,
199187,
199335,
205417,
205418,
216910,
276314,
},
["Balzo alla Gola"] = {
199179,
199182,
},
["Elerion Intro Conversation"] = {
199181,
},
["Energizzazione del Legame delle Anime"] = {
199183,
},
["Ingegno del Signore del Terrore"] = {
199193,
},
["Infranta"] = {
199194,
},
["Phase Prereq"] = {
199195,
199876,
200488,
261016,
261927,
},
["Evocazione: Concilio/Calydus"] = {
199196,
},
["Toccato dalla Fiamma"] = {
199197,
244054,
453699,
},
["Scettro di Toryl"] = {
199200,
},
["Controllo Temperatura"] = {
199201,
1234938,
1240468,
},
["Sete di Battaglia"] = {
199202,
199203,
200847,
268464,
410311,
419602,
419603,
419604,
},
["Mattatoio"] = {
199204,
280747,
352998,
354788,
},
["Ombre sulla Carne"] = {
199212,
},
["Lunga Oscura Notte dell'Anima"] = {
199214,
},
["Evocazione Infernale"] = {
199215,
199216,
234206,
234210,
235029,
},
["Vrykul Annegato"] = {
199217,
},
["Anime Dolci"] = {
199220,
199221,
386620,
386621,
},
["Unsummon Zinnin"] = {
199223,
},
["Unsummon Jubeka"] = {
199224,
},
["General Trigger 10 (Target Self and Summons)"] = {
199228,
},
["Muro di Vilfuoco"] = {
199229,
199231,
199234,
},
["Teleport: Hub 1"] = {
199236,
},
["Urto Calpestante"] = {
199237,
},
["Conversazione Signore del Terrore"] = {
199239,
},
["Ravencrest Ghost Visual"] = {
199243,
},
["Lancio Rocce"] = {
199245,
217010,
217011,
372908,
383057,
},
["Famelico"] = {
199246,
276000,
290705,
294187,
428750,
428751,
447412,
1306308,
},
["Balzo di Sicurezza"] = {
199247,
199248,
},
["Echi Fatali"] = {
199257,
1260229,
},
["Condotto alla Pazzia"] = {
199259,
199260,
},
["Desiderio di Morte"] = {
199261,
274271,
274272,
274274,
274315,
275433,
275991,
331510,
},
["Tracking Quest - Stage 1 Demon Attack Complete"] = {
199262,
},
["Evocazione: Profeta Velen"] = {
199263,
},
["Attune: Start to Hub 1"] = {
199264,
},
["Attune: Hub 1 to 1-1a"] = {
199265,
},
["Attune: Hub 1 to 1-2"] = {
199266,
},
["Attune: Hub 1 to Hub 2"] = {
199267,
},
["Attune: Hub 2 to Hub 1"] = {
199268,
},
["Attune: Hub 2 to 2-2"] = {
199269,
},
["Attune: Hub 2 to 2-3"] = {
199270,
},
["Attune: 1-1a to 1-1b"] = {
199271,
},
["Attune: 1-1b to Hub 1"] = {
199272,
},
["Attune: 1-2 to Start"] = {
199273,
},
["Attune: 2-1 to Hub 2"] = {
199274,
},
["Attune: 2-2 to Hub 2"] = {
199275,
},
["Attune: 2-3 to Hub 1"] = {
199276,
},
["Evocazione: Arcidruido Hamuul Totem Runico"] = {
199277,
224335,
},
["Teleport: 1-1a"] = {
199278,
},
["Birra del Rinnovamento"] = {
199279,
},
["Vilsputo"] = {
199280,
201269,
201299,
211310,
211311,
213594,
213595,
213596,
213597,
213598,
213599,
230063,
230065,
250776,
250777,
253387,
1214545,
},
["Orrore Combinato"] = {
199281,
199282,
231489,
},
["Teleport: 1-1b"] = {
199283,
},
["Teleport: 1-2"] = {
199285,
},
["Teleport: Hub 2"] = {
199286,
},
["Teleport: 2-1"] = {
199288,
},
["Attune Beam: Yellow"] = {
199291,
},
["Attune Beam: Green"] = {
199293,
},
["Attune Beam: Purple"] = {
199294,
},
["Teleport: Start"] = {
199295,
},
["Pietraluna Superiore"] = {
199296,
},
["Ysera Portal State"] = {
199299,
},
["Creazione Pietra del Portale della Legione Superiore"] = {
199300,
},
["Attivazione Portale Superiore"] = {
199301,
222032,
},
["Planata del Cacciatore di Demoni"] = {
199303,
},
["Nascita Draghetto"] = {
199304,
},
["Squalo!"] = {
199306,
199308,
199314,
199315,
262541,
262542,
262543,
262544,
386036,
},
["Ordine: Attacca!"] = {
199311,
},
["Schiusura Draghetto"] = {
199313,
},
["Archive Boss Death"] = {
199317,
},
["Unsummon Council"] = {
199319,
},
["Visione Divina"] = {
199324,
},
["Libertà Smodata"] = {
199325,
305394,
},
["Assalto Assai Funesto"] = {
199327,
},
["Purificazione dei Deboli"] = {
199330,
199360,
199427,
228473,
236184,
},
["Schiavitù Demoniaca"] = {
199336,
},
["Intro Conversation 2"] = {
199353,
225432,
},
["Intro Conversation 3"] = {
199354,
225433,
},
["Stage 1 Port"] = {
199358,
225152,
},
["Taglio Rapido"] = {
199361,
},
["Cattura del Coniglio"] = {
199363,
},
["Nebbie Unite"] = {
199364,
},
["Manto della Nebbia"] = {
199365,
214478,
},
["Via del Misticismo"] = {
199366,
},
["Protezione di Shaohao"] = {
199367,
},
["Eredità dei Crinocorvo"] = {
199368,
},
["Anime dei Dannati"] = {
199369,
199378,
216463,
216721,
216722,
216724,
231100,
244840,
},
["Cure Estese"] = {
199372,
},
["Rimedi Lenitivi"] = {
199377,
},
["Evocazione: Guardiano - Guardaboschi Oreste"] = {
199381,
},
["Ruggito Rabbioso"] = {
199382,
},
["Legame dello Spirito"] = {
199384,
199387,
199391,
},
["Ruggito Sismico"] = {
199385,
199389,
218587,
405332,
405336,
405349,
},
["Trasformazione Lutto"] = {
199386,
},
["Abbraccio Sfuggente"] = {
199388,
},
["Tracce sulla Neve"] = {
199390,
},
["Barrel Callout Convo"] = {
199392,
},
["Devastazione Frantumante"] = {
199394,
199410,
199414,
199462,
199467,
199504,
199505,
},
["Mylra"] = {
199395,
},
["Marcia del Progresso"] = {
199398,
},
["Portal Arrive Conversation"] = {
199399,
224948,
},
["Leaders Funeral Intro Mourning Conversation"] = {
199400,
},
["Vilfornace"] = {
199402,
254402,
},
["Spiked Tongue Check Auras"] = {
199403,
},
["Assorbimento Carica"] = {
199404,
},
["Demonologia"] = {
199406,
223301,
226497,
},
["Tesori di Suramar"] = {
199416,
},
["Modello: Occhio della Profezia Letale"] = {
199417,
},
["Modello: Albaluce Rapida"] = {
199418,
},
["Modello: Rubino d'Ombra Magistrale"] = {
199419,
},
["Rituale Sacro"] = {
199422,
199423,
},
["Puro di Cuore"] = {
199424,
210540,
},
["Vilrituale"] = {
199426,
199438,
252496,
},
["Luminescenza"] = {
199428,
199435,
355575,
556606,
},
["High Elf Corpse RP Finished"] = {
199434,
},
["Teleport: 2-2"] = {
199436,
},
["Teleport: 2-3"] = {
199437,
},
["Conversation: Arrival at Moonglade"] = {
199439,
},
["Mietitrice di Ventomorto"] = {
199440,
216708,
},
["Luce Vendicatrice"] = {
199441,
199443,
},
["Dissonanza Temporale"] = {
199442,
},
["Jace Exit Conversation"] = {
199444,
},
["Trauma Mentale"] = {
199445,
247776,
247777,
},
["Passo Anomalo"] = {
199451,
},
["Balzo Anomalo"] = {
199453,
},
["Imposizioni Benedette"] = {
199454,
},
["Benedizione della Gloria"] = {
199455,
},
["Spargere la Voce"] = {
199456,
},
["Caduta Rocce"] = {
199458,
199460,
},
["Aiuto Falò di Throndyr"] = {
199459,
},
["Aquilone di Li Li"] = {
199463,
199464,
202474,
202475,
311877,
},
["Volo: Casa"] = {
199465,
199466,
},
["Windwalker Fly Home"] = {
199468,
},
["Balzo di Ritiro"] = {
199470,
199474,
199551,
373946,
},
["Ira della Consunzione"] = {
199472,
199646,
337128,
337130,
387065,
387066,
},
["Fiamma della Pira di Throndyr"] = {
199473,
},
["Shoulderl Charge Cancel Aura"] = {
199478,
},
["Legame Psichico"] = {
199484,
199486,
},
["Essenza delle Nebbie"] = {
199485,
},
["Trama Onirica"] = {
199488,
},
["Jace Intro Conversation"] = {
199489,
},
["Launch The Demons Among Us"] = {
199491,
},
["Ping Jaina for Exit"] = {
199496,
200110,
},
["Recupero Pugni del Cielo"] = {
199499,
199500,
199501,
200107,
},
["Al'burq"] = {
199502,
224657,
},
["Carica Anomala"] = {
199503,
},
["Spargere la Voce: Protezione"] = {
199507,
},
["Spargere la Voce: Libertà"] = {
199508,
},
["Trappole Migliorate"] = {
199518,
343247,
},
["Ira del Cavaliere"] = {
199521,
},
["Lungopasso"] = {
199523,
199564,
},
["Valore del Cavaliere"] = {
199524,
213613,
},
["Modello: Pietra Mormorante"] = {
199526,
},
["Mira Assoluta"] = {
199527,
199803,
338652,
},
["Tutt'uno col Branco"] = {
199528,
},
["Cobra Assassino"] = {
199532,
201422,
},
["Begin Examining High Elf Corpse, Send Event and Fire Spell"] = {
199534,
},
["Misha, Carica!"] = {
199535,
},
["Rapace"] = {
199538,
224764,
224765,
},
["Carica del Crociato"] = {
199540,
},
["Destriero Glorioso"] = {
199542,
199544,
199545,
},
["Teletrasporto: Bosco dei Sogni"] = {
199549,
204983,
},
["Can See Outdoor Genn"] = {
199550,
},
["Nova Caricata"] = {
199554,
},
["Demon Attack Client Scene"] = {
199555,
225500,
225644,
226700,
226847,
},
["Attacchi Brutali"] = {
199556,
199557,
},
["Termine Disimpegno"] = {
199558,
},
["Evocazione: Aquilone"] = {
199559,
266200,
267038,
},
["Senso d'Ingiustizia"] = {
199561,
199566,
},
["Inizio Scenario Karazhan"] = {
199562,
},
["Nebbie della Vita"] = {
199563,
199565,
388548,
},
["Annientamento Oscuro"] = {
199567,
241672,
},
["Protocollo di Devastazione"] = {
199571,
199580,
},
["Nebbie Danzanti"] = {
199573,
388701,
},
["Allucinazioni"] = {
199579,
203152,
203382,
203515,
203516,
280752,
},
["Caccia al Demone"] = {
199585,
},
["Conversation"] = {
199588,
199611,
199633,
199670,
199774,
200012,
200455,
200519,
203291,
203989,
209578,
209822,
209823,
213487,
213493,
213514,
214091,
214094,
214100,
214296,
214300,
214703,
214710,
216382,
216383,
216386,
216388,
216390,
216392,
216393,
216394,
216395,
216396,
216398,
216399,
216400,
216401,
216402,
220325,
220327,
220328,
220329,
220330,
220331,
220337,
220338,
220339,
220341,
220342,
220343,
220344,
220346,
220347,
220348,
220349,
220350,
223706,
223788,
223789,
223790,
223791,
223792,
223793,
223794,
223795,
223796,
223797,
223798,
223987,
224010,
224193,
224217,
224287,
224294,
224296,
226428,
226429,
226430,
226431,
226432,
226433,
226434,
226435,
226436,
226437,
226438,
226439,
226462,
226463,
226464,
226466,
226468,
226470,
226472,
226473,
226474,
226475,
226476,
226477,
226517,
226518,
226519,
226520,
226521,
226522,
226532,
226534,
226537,
226539,
226541,
226542,
226543,
226544,
226546,
226547,
226548,
226549,
226551,
226554,
226556,
226559,
226561,
226563,
226597,
226598,
226602,
226604,
226606,
226609,
226612,
226614,
226616,
226617,
226620,
226623,
226628,
226630,
226631,
226632,
226664,
226665,
226671,
226672,
226673,
226674,
226675,
226676,
231195,
231253,
231496,
232264,
236552,
236554,
236557,
237860,
243494,
244109,
244116,
246802,
248994,
250094,
250180,
250181,
250518,
250561,
250562,
250563,
250564,
250565,
250566,
250667,
250668,
250920,
250972,
251066,
251099,
251194,
251214,
251250,
251252,
251255,
251256,
251343,
251348,
251950,
251951,
252058,
252059,
252069,
252079,
252081,
252160,
252161,
252218,
252223,
252224,
252225,
252226,
252227,
252228,
252229,
252332,
252333,
252466,
252467,
252604,
252805,
252806,
252807,
252808,
252809,
252810,
252811,
252812,
252813,
252814,
252815,
252816,
252817,
252818,
252819,
252820,
252821,
252822,
252823,
252824,
252825,
252826,
252898,
252899,
252900,
252901,
252999,
253225,
253315,
253316,
253388,
253389,
253392,
253393,
253792,
253800,
255003,
255766,
255823,
255962,
256541,
256839,
256840,
256844,
256904,
256905,
256906,
256907,
256908,
258350,
258542,
259238,
259636,
259637,
259638,
259639,
259640,
259641,
259642,
259643,
259644,
259645,
259646,
259647,
259648,
259649,
259650,
259651,
259652,
259653,
259987,
260637,
260862,
260863,
261449,
261450,
261451,
261452,
261453,
261454,
261455,
261456,
261493,
261494,
261495,
262179,
262180,
262181,
263044,
263045,
263047,
263048,
263061,
263062,
263131,
263132,
263161,
263162,
263230,
263233,
263298,
263300,
263387,
263388,
263456,
263457,
263507,
263508,
263602,
263605,
263650,
263651,
263689,
263693,
263694,
263695,
263711,
263712,
263727,
263728,
263731,
263732,
263735,
263736,
263737,
263738,
263756,
263757,
263787,
263788,
263836,
263837,
264041,
264042,
264196,
264197,
264269,
264272,
264291,
264292,
264293,
264371,
264372,
264424,
264425,
264553,
264601,
264602,
264695,
264696,
264707,
264716,
264717,
264718,
264719,
264721,
264722,
264723,
264724,
264726,
264727,
264728,
264729,
264781,
264782,
264808,
264809,
264822,
264824,
264850,
264851,
264932,
264933,
264934,
265058,
265059,
265406,
265603,
265619,
265696,
265697,
265795,
265796,
267123,
267124,
267125,
267126,
267151,
267352,
267353,
267363,
267365,
267829,
267946,
268090,
268092,
268093,
268097,
268098,
268100,
268102,
268104,
268105,
268106,
268107,
268108,
268109,
268110,
268111,
268112,
268113,
268114,
268115,
268116,
268117,
268118,
268119,
268120,
268121,
268123,
268124,
268132,
268133,
268134,
268135,
268136,
268137,
268138,
268139,
268141,
268142,
268143,
268145,
268146,
268147,
268149,
268150,
268151,
268152,
268154,
268155,
268156,
268157,
268159,
268160,
268161,
268162,
268163,
268164,
268181,
268182,
268189,
268190,
268318,
268319,
268320,
268321,
268323,
268324,
268325,
268326,
268327,
268328,
268367,
268368,
268379,
268380,
268404,
268406,
268445,
268449,
268453,
268454,
268455,
268456,
268487,
268488,
268588,
268601,
268606,
268614,
268628,
268630,
268633,
268635,
268687,
268688,
268821,
268822,
269012,
269014,
269158,
269159,
269488,
269489,
270712,
270715,
270716,
270725,
270726,
270728,
270729,
270730,
270731,
270732,
270733,
270735,
270736,
270737,
270738,
270739,
270740,
270741,
270743,
270744,
270745,
270746,
270747,
270748,
270749,
270750,
270751,
270752,
270753,
270754,
270755,
270761,
270762,
270763,
270764,
270765,
270766,
270768,
270769,
270770,
270771,
270772,
270773,
270774,
270775,
270776,
270777,
270778,
270779,
270780,
270781,
270782,
270783,
270784,
270786,
270787,
270788,
270789,
270790,
270791,
270792,
270793,
270794,
270795,
270796,
270797,
270798,
270799,
270800,
270801,
270802,
270803,
270805,
270806,
270807,
270821,
270822,
270840,
270847,
270848,
270849,
270850,
270851,
270852,
270853,
270854,
270855,
270856,
270857,
270858,
270859,
270860,
270861,
270862,
270863,
270864,
270880,
270883,
270884,
270906,
270907,
270909,
270911,
270912,
270913,
270914,
270915,
270916,
270917,
270918,
270919,
271081,
271082,
271085,
271086,
271088,
271089,
271090,
271091,
271235,
271236,
271469,
271470,
271471,
271472,
271473,
271474,
271475,
271476,
271477,
271478,
271506,
271507,
271512,
271513,
271514,
271515,
271516,
271517,
271521,
271522,
271523,
271524,
271525,
272198,
272199,
273442,
273582,
273584,
273585,
273586,
273588,
273589,
273590,
273591,
273592,
273593,
273594,
273595,
273596,
273648,
273649,
273722,
273723,
273879,
273880,
273881,
273882,
273894,
273925,
273926,
273928,
273929,
274622,
274640,
274641,
274666,
274667,
274668,
274669,
274670,
274672,
274673,
274674,
274675,
274677,
274678,
274679,
274681,
274863,
274864,
274865,
274866,
274867,
274868,
274869,
274870,
274871,
274872,
274873,
274874,
274875,
274876,
274877,
274878,
274879,
274880,
274881,
274882,
274883,
274884,
275075,
275938,
275939,
275941,
275942,
275943,
275944,
275945,
275946,
275947,
275948,
275949,
275950,
275951,
275952,
278451,
278453,
278586,
278590,
279188,
279192,
279279,
279280,
279625,
279627,
281500,
281645,
281646,
281647,
281649,
281967,
281972,
282639,
282640,
282641,
282643,
282644,
282645,
282646,
282647,
282648,
282649,
282650,
282651,
282652,
282653,
282654,
282655,
282656,
282657,
282658,
282659,
282660,
282661,
283115,
283116,
283119,
283120,
283154,
283155,
283355,
283356,
283568,
283569,
283702,
283703,
283820,
283821,
283822,
283872,
283873,
283874,
283875,
284303,
284304,
284531,
284533,
284535,
284536,
284537,
284538,
284539,
284541,
284574,
284575,
285102,
285103,
285104,
285105,
285106,
285107,
285108,
285109,
285110,
285111,
285112,
285113,
285114,
285115,
285116,
285117,
285119,
285121,
285122,
285123,
285129,
285130,
285131,
285132,
285133,
286013,
286014,
286303,
286507,
286513,
286678,
286679,
287008,
287010,
287012,
287013,
287014,
287018,
287019,
287022,
287023,
287029,
287031,
287032,
287077,
287078,
287148,
287248,
287422,
287426,
287489,
287555,
287577,
287584,
287618,
287628,
287842,
287856,
287857,
287858,
287985,
288003,
288367,
288762,
288805,
288886,
289008,
289010,
289020,
289029,
289046,
289049,
289056,
289227,
289231,
289309,
292546,
292548,
292549,
292554,
295103,
295104,
295105,
295106,
297884,
297885,
297886,
297887,
298506,
298773,
298775,
298778,
298780,
299633,
299634,
299635,
299636,
299637,
299638,
299639,
299640,
299641,
299642,
299643,
299644,
300089,
300094,
300592,
300725,
303066,
316681,
316682,
327033,
327034,
327035,
327036,
327333,
331184,
331720,
331724,
333025,
333026,
333169,
338440,
344514,
1229004,
},
["Turbine di Anime"] = {
199589,
199594,
199595,
199596,
},
["Vigore dell'Assedio Brutale"] = {
199590,
},
["Vigore delle Scogliere Rocciose"] = {
199591,
},
["Vigore della Tempesta Nera"] = {
199592,
},
["Vigore dell'Abisso Urlante"] = {
199593,
},
["Modello: Occhio della Fiera"] = {
199597,
},
["Conversation: Meet Arch Druid"] = {
199599,
},
["Tesoro Sepolto"] = {
199600,
},
["Teschio e Ossa Incrociate"] = {
199603,
},
["The Invasion Begins: Silent Assist - 02 Ping"] = {
199610,
},
["Visioni Spettrali"] = {
199612,
199616,
200885,
},
["Dissolvenza in Entrata"] = {
199613,
241195,
453970,
},
["Vincolo dei Re"] = {
199614,
199620,
199621,
199622,
},
["Assault on Mardum: Fel Spreader Fel Explosion"] = {
199617,
},
["Trasformazione Guardia Demoniaca"] = {
199623,
199635,
199637,
199639,
222311,
},
["Mod Scale 15%"] = {
199624,
},
["Divoramento"] = {
199629,
199705,
330854,
457445,
},
["Damage Self 10%"] = {
199630,
},
["Ping Revil"] = {
199631,
199734,
},
["Aggressore Ferino"] = {
199649,
201403,
223258,
226747,
226774,
287224,
},
["Guardiano Ferino"] = {
199650,
223259,
226749,
226775,
},
["Squarto"] = {
199652,
235964,
247687,
},
["Weapons of Legend: Player Choice"] = {
199653,
},
["Dummy AOE Rat Alert"] = {
199655,
},
["Creazione Frammenti di Pietra Superiore"] = {
199659,
},
["Kill Credit: \"One Small step for Magic\" Ritual Complete"] = {
199660,
},
["Forge FX"] = {
199664,
},
["Benedizione di Yu'lon"] = {
199665,
199668,
199671,
210110,
389422,
},
["Pugnale Malvagio"] = {
199674,
},
["Tower Destroyed 2"] = {
199675,
218619,
224903,
224904,
},
["Tower Destroyed 3"] = {
199676,
224905,
},
["Arganoth Lands Conversation"] = {
199677,
},
["Furia del Tuono"] = {
199681,
},
["Brandicenere Infranta"] = {
199684,
},
["Force Add Advert"] = {
199688,
199692,
199716,
219968,
219971,
219972,
219973,
219974,
224898,
224961,
224962,
224963,
224964,
224965,
224966,
},
["The Adventure Continues - Quest Complete"] = {
199696,
},
["Seguace: Li Li Triplo Malto"] = {
199697,
},
["Trapper Stuns Player"] = {
199698,
},
["Trapper Triggers Stun"] = {
199702,
},
["Their Numbers Are Legion: Fel Beam"] = {
199707,
},
["Their Numbers Are Legion: Fel Beam 001"] = {
199708,
},
["Teletrasporto: Tempio della Lega dei Draghi"] = {
199711,
},
["Artifact XP Missile Test Spell"] = {
199712,
},
["Artifact Destroy Object Test Spell"] = {
199713,
},
["Artifact Channel Test Spell"] = {
199714,
},
["Lava Weapon Equipped Passive"] = {
199715,
},
["Force Add Brain"] = {
199717,
224949,
250785,
},
["Move to Varian Conversation"] = {
199718,
},
["Manto dell'Inverno"] = {
199719,
214975,
228579,
359011,
372114,
372115,
1235829,
},
["Aura di Decomposizione"] = {
199720,
199721,
228581,
232352,
},
["Febbre della Cripta"] = {
199722,
},
["Vita e Morte"] = {
199723,
288855,
},
["Pandemia"] = {
199724,
199799,
},
["Urlo Ribelle"] = {
199726,
},
["Recupero..."] = {
199728,
203480,
213015,
409487,
409516,
409517,
414438,
414510,
414519,
415332,
415333,
415334,
417278,
419129,
427545,
428174,
428228,
428235,
428237,
},
["Soffocamento Revil"] = {
199735,
},
["Pietra Custode Runica"] = {
199739,
199769,
},
["Richiamo Antenato"] = {
199741,
200969,
},
["Diatriba"] = {
199743,
},
["Vigore dell'Antenato"] = {
199747,
},
["Viticci dell'Incubo"] = {
199752,
222687,
},
["Recupero Ulthalesh"] = {
199756,
199771,
},
["Vilardente"] = {
199758,
199760,
199761,
199773,
222902,
1297667,
},
["Esame Tomo"] = {
199759,
},
["[DNT] Literally Jurassic Ping"] = {
199763,
},
["Trappola dell'Anima"] = {
199764,
199766,
351145,
351206,
351209,
351210,
},
["Attacco Potente"] = {
199772,
},
["Base Risucchio d'Anima"] = {
199781,
},
["Volo: Radure di Tirisfal"] = {
199782,
199793,
199794,
},
["Modello: Vera di Albaluce"] = {
199783,
},
["Modello: Vera Profetica"] = {
199784,
},
["Modello: Vera del Maelstrom"] = {
199785,
},
["Condotto"] = {
199787,
272450,
272451,
1214153,
1214154,
1214219,
1253625,
1253637,
1253654,
1253656,
1266599,
1270600,
1292463,
1302550,
},
["Dissolvenza nel Sogno di Smeraldo"] = {
199790,
199791,
200640,
206552,
206553,
},
["Runa Arcana"] = {
199792,
200480,
200483,
200629,
221769,
228518,
254082,
386493,
},
["I am the Weapons of Storm"] = {
199795,
},
["Ursoc's Lair: Spawn Scenario"] = {
199796,
},
["Globo Protettivo"] = {
199797,
},
["Barra dell'Energia"] = {
199800,
338726,
429974,
442274,
470364,
1310147,
},
["Nebbie della Saggezza di Shaohao"] = {
199806,
199875,
199877,
199878,
199879,
199880,
199881,
199882,
},
["Traslassalti"] = {
199809,
199810,
199811,
199812,
199864,
},
["Ursoc's Lair: Stage 1 Conversation"] = {
199821,
},
["Psicodemonio"] = {
199824,
211522,
},
["Vilspirito"] = {
199829,
199831,
199836,
},
["Ursoc's Lair: Scenario Credit"] = {
199830,
},
["Always Unsheathed"] = {
199832,
},
["Dummy Interact"] = {
199841,
275333,
},
["Reverse Cast"] = {
199843,
200467,
},
["Psicoflagello"] = {
199845,
400572,
},
["Cancel Da-Nel"] = {
199846,
},
["Botto Massiccio"] = {
199848,
},
["Pazzia Persistente"] = {
199849,
},
["Mietitore d'Anime"] = {
199853,
201424,
218615,
288307,
},
["San'layn"] = {
199855,
},
["Phase Change Conversation 1"] = {
199857,
},
["Phase Change Conversation 2"] = {
199858,
},
["Recupero Armi della Tempesta"] = {
199859,
199860,
199862,
199863,
},
["Fortificazione Arcana"] = {
199861,
199865,
},
["Elmetto"] = {
199867,
246839,
266932,
},
["Credit - Scenario Complete"] = {
199868,
200229,
},
["Assorbimento Runico"] = {
199871,
},
["Warm Up For Shadow Priest Acquisition Scenario"] = {
199874,
},
["Fulmine Indomito"] = {
199884,
199886,
},
["Nebbie di Sheilun"] = {
199887,
199888,
199894,
},
["Meet with Khadgar Credit"] = {
199889,
},
["Boost 2.0 - UI Call - Unhighlight Spells"] = {
199891,
},
["Ursoc's Lair: Wave 1 Conversation"] = {
199897,
},
["Ursoc's Lair: Wave 2 Conversation"] = {
199898,
},
["Ursoc's Lair: Wave 3 Conversation"] = {
199899,
},
["Ursoc's Lair: Wave 4 Conversation"] = {
199900,
},
["Ursoc's Lair: Wave 5 Conversation"] = {
199901,
},
["Ursoc's Lair: Wave 6 Conversation"] = {
199902,
},
["Ursoc's Lair: Wave 7 Conversation"] = {
199903,
},
["Ursoc's Lair: Stage 4.1 Conversation"] = {
199904,
},
["Ursoc's Lair: Stage 4.3 Conversation"] = {
199906,
},
["Ursoc's Lair: Stage 4.5 Conversation"] = {
199909,
},
["Malfurion Escapes Conversation 1"] = {
199912,
},
["Generic Camera Scene With Text"] = {
199913,
397379,
463887,
},
["Dominio della Natura"] = {
199922,
},
["Effetto Sacro"] = {
199932,
},
["7.0 Zone Intro - Highmountain"] = {
199942,
},
["Occhio di Azshara"] = {
199944,
},
["Potenziato dall'Ombra"] = {
199951,
},
["Recupero Artigli di Ursoc"] = {
199953,
199960,
199963,
},
["Flagello della Fragilità"] = {
199954,
},
["Conversation - Khadgar Walks Up Stairs"] = {
199955,
},
["Veleno Fatuo"] = {
199956,
200024,
200036,
200040,
},
["Manifesto"] = {
199958,
199959,
},
["Conversation - Summoned Khadgar Part 2 - Alliance"] = {
199961,
},
["Conversation - Summoned Khadgar Part 2 - Horde"] = {
199962,
},
["Modello di Grant: Pendente con Rubino d'Ombra Incantato"] = {
199968,
},
["Modello di Grant: Medaglione Benedetto di Albaluce"] = {
199970,
},
["Trasfusione Vitale Migliorata"] = {
199973,
199998,
},
["Modello di Grant: Girocollo di Pandemonite Contorto"] = {
199974,
},
["Modello di Grant: Pendente con Rubino d'Ombra Scaltro"] = {
199975,
},
["Modello di Grant: Collana della Profezia Tranquilla"] = {
199976,
},
["Modello di Grant: Girocollo di Pandemonite Vendicativo"] = {
199977,
},
["Tunnel Spaziotemporale di Dalaran"] = {
199978,
199981,
209230,
},
["Modello di Grant: Amuleto del Maelstrom Silvestre"] = {
199979,
},
["Controllo del Cannone"] = {
199980,
},
["Modello di Grant: Collana della Profezia Intrepida"] = {
199982,
},
["Modello di Grant: Amuleto Antico del Maelstrom"] = {
199983,
},
["Modello di Grant: Medaglione Virtuoso di Albaluce"] = {
199984,
},
["Modello di Grant: Gorgiera di Pietrafuria Assetata di Sangue"] = {
199987,
},
["Modello di Grant: Gorgiera di Pietrafuria Tetra"] = {
199988,
},
["Modello: Collana di Classe"] = {
199991,
},
["Vilpalla di Cannone"] = {
199993,
200009,
203701,
203702,
234463,
234523,
234527,
234546,
234549,
241320,
241325,
242051,
},
["Malfunzionamento Portale"] = {
199994,
234815,
},
["Larry Temp"] = {
199995,
},
["Walk with Khadgar Credit"] = {
199996,
},
["Ticks Cosmetic"] = {
199997,
199999,
200000,
},
["Annebbiamento d'Ombre"] = {
200002,
200003,
},
["Impeto del Portale"] = {
200005,
200104,
200353,
},
["Vilannientamento"] = {
200006,
200007,
200008,
236277,
241589,
},
["Summoned Khadgar Part 2 Conversation Selector"] = {
200013,
},
["Cattura di Zelifrax"] = {
200016,
200017,
200018,
},
["Conversation - Violet Citadel Leaders"] = {
200019,
},
["Spoglie"] = {
200020,
331994,
},
["Camera Shake - Very Large"] = {
200021,
208454,
234539,
},
["Evocazione: Panzamarcia"] = {
200022,
},
["Faro di Virtù"] = {
200025,
},
["Scia Corrosiva"] = {
200031,
200034,
200037,
200042,
200043,
},
["Evocazione: Carceriere"] = {
200032,
200038,
200039,
202115,
209260,
},
["Imprigionato"] = {
200033,
353446,
361880,
1224572,
1237836,
1237838,
1237843,
},
["Campo d'Indebolimento Sacro"] = {
200035,
},
["Cancel Wormgut"] = {
200044,
},
["Mobilizing for War- Abandon"] = {
200045,
},
["Attivazione Pietra Custode"] = {
200047,
},
["Incubo Apocalittico"] = {
200050,
200067,
204502,
221062,
221063,
221068,
221267,
221268,
431587,
431588,
},
["Occhio di Azzorok"] = {
200060,
},
["Evocazione: Razzy"] = {
200061,
200246,
},
["Effetto Arcano"] = {
200065,
},
["Sangue"] = {
200079,
223175,
226514,
412067,
412073,
1245001,
1245012,
1245053,
1245965,
1245969,
1245971,
1253221,
},
["Empietà"] = {
200080,
223193,
226516,
},
["Teletrasporto: Metasogno di Smeraldo"] = {
200083,
200085,
204960,
205045,
206989,
224879,
294044,
433913,
},
["Conversation - Ritual Announce"] = {
200089,
},
["Morti e Dannati"] = {
200094,
202243,
},
["Estrazione Cuore"] = {
200095,
},
["Ascolto del Concilio dei Sei"] = {
200097,
},
["Sacrificio Anima"] = {
200099,
200105,
},
["Morso Massiccio"] = {
200100,
},
["Anime in Prestito"] = {
200101,
},
["Player Listening to Leaders"] = {
200102,
202552,
228893,
},
["Rete del Guardaboschi"] = {
200108,
206755,
},
["Libro Misterioso"] = {
200109,
231937,
},
["Fuoco Apocalittico"] = {
200111,
},
["Teletrasporto: Riva"] = {
200112,
234325,
234328,
},
["Recupero Morso del Dannato"] = {
200114,
200134,
200136,
200143,
201206,
},
["Teletrasporto: Tana di Ursoc"] = {
200117,
},
["Cosmetic - Dalaran Portal"] = {
200127,
},
["Scia di Luce"] = {
200128,
234946,
},
["Evocazione: Protettore Infernale"] = {
200129,
},
["Sound Test Object Spell"] = {
200137,
},
["Meet the Envoy Credit"] = {
200138,
},
["Conversation - Kirin Tor Envoy"] = {
200141,
},
["Grizzly Hills: Lea Arrival Conversation"] = {
200147,
},
["Modello: Grimaldello Ingioiellato"] = {
200151,
},
["Morso del Dannato"] = {
200152,
205138,
},
["Teletrasporto: Santuario di Ursoc"] = {
200164,
},
["Conversation - Player Enters First Area"] = {
200165,
},
["Kill Credit: Relic of Ursoc"] = {
200168,
},
["Caduta Detriti 01"] = {
200169,
203006,
},
["Emblema del Primo Arcanista"] = {
200170,
},
["Caduta Detriti 02"] = {
200173,
},
["Vilfiera"] = {
200175,
200176,
},
["Squarcio Putrescente"] = {
200182,
207601,
440084,
1302856,
1302865,
1302867,
},
["Apoteosi"] = {
200183,
},
["Assign Credit, Despawn Target"] = {
200184,
},
["Durotar Zone Aura"] = {
200187,
},
["Icore dell'Incubo"] = {
200188,
200190,
200191,
212854,
222015,
222023,
222025,
222027,
},
["Riciclo"] = {
200193,
200355,
205775,
209157,
1229930,
1302710,
1303355,
},
["Nova dell'Esilio"] = {
200194,
},
["Evocazione: Messaggero"] = {
200197,
},
["Censura"] = {
200199,
273473,
273476,
273481,
339371,
344067,
383344,
383346,
},
["Modalità Automartello"] = {
200204,
200205,
},
["Piazzamento Bouquet"] = {
200207,
},
["Esplosione Salmastra"] = {
200208,
201397,
},
["Angelo Guardiano"] = {
200209,
345108,
345201,
440151,
},
["Modalità Individuazione Fallimenti"] = {
200210,
200211,
414476,
},
["Modalità Fuochi d'Artificio"] = {
200212,
200214,
367411,
},
["Modalità Distributore di Cibo"] = {
200215,
200216,
367415,
},
["Modalità Orotron"] = {
200217,
200218,
367412,
},
["Modalità Combattimento Pilotato"] = {
200219,
200220,
203465,
203466,
},
["Modulo Generatore di Tunnel Spaziotemporali"] = {
200221,
200222,
414477,
},
["Modalità Incudine Termica"] = {
200223,
200225,
},
["Chiamata in Guerra"] = {
200226,
},
["Ragnatela Intricata"] = {
200227,
200230,
200237,
200251,
200284,
200288,
248588,
248590,
248591,
248592,
},
["Evocazione: Occulus"] = {
200228,
},
["Monkey Test Visual - Primal Rage"] = {
200236,
},
["Consumo dei Deboli"] = {
200238,
214224,
214229,
},
["Monkey Test Visual - Bubble Shield"] = {
200240,
},
["Monkey Test Visual - Electrocute"] = {
200241,
},
["Furtività Superiore"] = {
200244,
200544,
217930,
},
["Barone Sliver Evocazione: Vilguardia"] = {
200245,
},
["Fuoco Incontrollato"] = {
200249,
200250,
},
["\"Learn the Fate of the Horde\" Credit"] = {
200252,
200253,
},
["Accettazione Dono della Vilfiera"] = {
200255,
},
["Prossimamente"] = {
200259,
205599,
205623,
205624,
265949,
268044,
270559,
271464,
275459,
279622,
319674,
322117,
432645,
},
["Evocazione: Servitore Arcano"] = {
200260,
230931,
231261,
235834,
},
["Assalto Spezzaossa"] = {
200261,
},
["Recupero Thas'dorah"] = {
200262,
200264,
200267,
200269,
},
["Turret Channel Aura"] = {
200266,
203193,
},
["Tiro della Torretta"] = {
200268,
203192,
},
["Creazione Jabrul"] = {
200270,
},
["Districamento"] = {
200272,
217165,
233673,
253505,
275240,
303515,
316066,
318222,
368994,
413529,
413532,
413536,
428913,
428974,
428977,
428979,
461278,
463125,
466282,
1266024,
1287805,
1287806,
1287807,
1287811,
1290001,
1290003,
1292315,
1306133,
1307890,
},
["Accept Hitting the Books Quest Credit"] = {
200275,
},
["Conversation - Citadel Khadgar"] = {
200276,
},
["Effetto Districamento"] = {
200277,
233674,
},
["Ping Khadgar for Exit"] = {
200278,
},
["Thas'dorah"] = {
200279,
},
["Posta di Jabrul"] = {
200280,
},
["Attune: Start to Finale"] = {
200281,
},
["Teleport: Start to Finale"] = {
200283,
},
["Paranoia Crescente"] = {
200289,
200359,
},
["Amplificazione Afflizioni"] = {
200290,
},
["Danza del Coltello"] = {
200291,
200325,
235823,
235824,
241064,
241065,
},
["Tocco Abile"] = {
200293,
},
["Afflizione Durevole"] = {
200295,
},
["Espulsione dell'Oscurità"] = {
200296,
},
["Benedizione della Mano d'Argento"] = {
200298,
221653,
221654,
},
["Cavaliere della Mano d'Argento"] = {
200302,
211422,
218735,
218736,
218737,
},
["Mutaforma Rigenerante"] = {
200308,
236245,
236248,
236303,
236310,
236311,
236312,
},
["Effetto Mutaforma Rigenerante"] = {
200310,
},
["Templare della Luce"] = {
200311,
},
["Portal-Spawned Demon Visual"] = {
200312,
},
["Trattamento Folgorante"] = {
200315,
},
["Giustizia con Sacrificio"] = {
200316,
},
["Bruciapelle Fuso"] = {
200318,
},
["Guarigione Concentrata"] = {
200326,
337914,
337939,
372354,
372355,
},
["Terrore Travolgente"] = {
200329,
241021,
241030,
262255,
262256,
},
["Trappola del Telemante"] = {
200330,
296202,
296204,
301204,
301209,
},
["Sparizione Felina"] = {
200334,
},
["Always Unsheathed, Just Right Hand"] = {
200336,
},
["_Boost 2.0 - Despawn All"] = {
200337,
},
["Potenziamento Demoniaco Migliorato"] = {
200339,
},
["Resilienza Demoniaca"] = {
200340,
389590,
1266307,
},
["Die Over 10 Seconds"] = {
200342,
},
["Jabrul in Shop"] = {
200346,
},
["Fiamma Roboante"] = {
200350,
},
["Carica Demoniaca"] = {
200352,
253036,
253037,
253040,
},
["Rotazione in Alto"] = {
200360,
},
["Rotazione in Basso"] = {
200361,
},
["Ruota a Sinistra"] = {
200362,
},
["Ruota a Destra"] = {
200363,
},
["Uscita Dispositivo Taglio Gemme"] = {
200365,
},
["Blocco di Cristallo"] = {
200367,
},
["Earthquake Camera Shake 10s"] = {
200368,
208447,
227997,
242604,
},
["Sferzata Infernale"] = {
200371,
},
["Vendicatore"] = {
200373,
200376,
352771,
352783,
363183,
},
["Fight Banter Conversation 01"] = {
200375,
},
["Tracking Quest - W1 - Intro to Illidari Complete"] = {
200377,
228347,
},
["Fight Banter Conversation 02"] = {
200380,
},
["Prosperità"] = {
200383,
},
["Sostentamento"] = {
200389,
200390,
},
["Pioggia di Imp"] = {
200393,
200394,
200398,
},
["Pelliccia Rinforzata"] = {
200395,
393618,
},
["Resistenza di Ursoc"] = {
200399,
280013,
280161,
280165,
393611,
},
["Carne Selvaggia"] = {
200400,
},
["Testa di Toro"] = {
200401,
314344,
},
["Primavera Perpetua"] = {
200402,
},
["Clear Vendor Record"] = {
200403,
},
["Protezione della Luce"] = {
200407,
216855,
216857,
220073,
220103,
220108,
250893,
250895,
414382,
414397,
414399,
416799,
416806,
461243,
},
["Artigli Falcianti"] = {
200409,
238048,
286673,
286674,
405300,
},
["Modello: JewelCraft"] = {
200410,
},
["Fermezza Bestiale"] = {
200414,
},
["Istinti Affinati"] = {
200415,
210557,
340553,
340555,
340556,
377847,
382912,
396425,
},
["Impeto Totemico"] = {
200416,
338042,
381867,
1260644,
},
["Vile Infetto"] = {
200417,
200420,
250302,
250303,
},
["Luce Salvifica"] = {
200421,
200423,
211426,
},
["Evocazione: Veicolo Fuoco Fatuo"] = {
200427,
},
["Protezione di Tyr"] = {
200430,
211210,
},
["Oculeth Talking Head 01"] = {
200432,
},
["Dono del Lunagufo"] = {
200433,
},
["Urto Feroce"] = {
200436,
200437,
203916,
203917,
204562,
204563,
220959,
220961,
247106,
1238091,
1258288,
},
["Morsi Malvagi"] = {
200440,
},
["Tormento della Corruzione"] = {
200448,
},
["Diritto alle Armi"] = {
200450,
},
["Pietra della Magia"] = {
200451,
212225,
},
["Pietra della Salute della Legione"] = {
200452,
},
["Eviscerazione"] = {
200454,
279511,
279512,
1251228,
},
["Valendrel Quest Credit"] = {
200456,
},
["Cattura Lepre"] = {
200457,
},
["Test Force Cast (JAK)"] = {
200458,
},
["Hellfire Cannons Periodic 2"] = {
200462,
224958,
},
["Hellfire Cannons Periodic 3"] = {
200464,
224960,
},
["Vilspaccatura"] = {
200465,
224907,
},
["Miglioratore Sonoro Ambientale"] = {
200466,
210413,
210437,
210563,
210624,
225005,
225006,
},
["Ricalibrazione"] = {
200468,
200469,
291839,
291845,
291856,
291865,
296243,
299065,
300759,
302377,
302378,
303521,
363152,
},
["Potere della Mano d'Argento"] = {
200474,
200656,
200657,
},
["Mod Scale 25%"] = {
200477,
220520,
},
["Mod Scale 50%"] = {
200478,
},
["Seconda Alba"] = {
200482,
278074,
431474,
456766,
},
["Attendere Qui"] = {
200484,
200593,
},
["Creazione Imitazione di Ambra Profonda Letale"] = {
200485,
},
["Creazione Imitazione di Azsunite Rapida"] = {
200486,
},
["Creazione Imitazione di Opale Magistrale della Regina"] = {
200487,
},
["Frenesia dell'Inseguitore Maligno"] = {
200489,
},
["Taglio Gemma"] = {
200495,
200496,
200497,
200935,
212126,
212135,
212138,
},
["Ululato dell'Abisso"] = {
200498,
},
["Dardo del Caos Migliorato"] = {
200501,
456951,
},
["Anima Angosciata"] = {
200502,
200510,
204455,
204456,
208102,
253628,
},
["Oculeth Talking Head 02"] = {
200505,
},
["Soffio della Palude"] = {
200507,
},
["Conversation: Kipp's Story"] = {
200508,
},
["Anime Angosciate"] = {
200511,
202606,
202607,
202608,
202609,
203697,
203698,
203699,
203700,
203789,
203792,
203918,
204457,
242034,
242035,
242036,
253627,
253629,
1259235,
},
["Zampe Insanguinate"] = {
200515,
214995,
},
["Raggio di Ioni"] = {
200520,
},
["Ascia Infernale"] = {
200525,
},
["Conversation: Kobold Guards"] = {
200534,
},
["Offerta Falce"] = {
200537,
},
["Pugnalata a Valorn"] = {
200543,
},
["Esilio della Calamità"] = {
200546,
200548,
461917,
},
["Morte di Valorn"] = {
200558,
},
["Collect Credit: Animal Bits"] = {
200563,
},
["Vampata Crescente"] = {
200567,
},
["Evocazione: Creature Volanti"] = {
200569,
},
["Start Scenario"] = {
200574,
},
["Weapon Trail Test"] = {
200577,
},
["Kill Credit: Mom'zula"] = {
200578,
},
["Ruggito Esasperante"] = {
200580,
304101,
357503,
},
["Parla con Ardonu"] = {
200581,
},
["Oculeth Talking Head 03"] = {
200583,
},
["Teleport: Start (From Drift)"] = {
200584,
},
["Boost 2.0 [Mage] - Reduce Cooldowns - Blink, Frost Nova"] = {
200585,
},
["Spazzata Putrescente"] = {
200589,
357505,
},
["Title Intro: Ursoc's Lair"] = {
200590,
},
["Apertura Vilportale"] = {
200597,
},
["Oculeth Talking Head 04"] = {
200601,
},
["Oculeth Talking Head 05"] = {
200602,
},
["Oculeth Talking Head 06"] = {
200606,
},
["Oculeth Talking Head 07"] = {
200607,
},
["Cloud Cosmetics"] = {
200610,
},
["Portal Cosmetics"] = {
200611,
},
["Camera Cosmetics"] = {
200613,
215855,
},
["Vilrisonanze"] = {
200615,
},
["Squarcio Irrequieto"] = {
200620,
357827,
},
["Start Credit: Relief for Parim"] = {
200622,
},
["Zone Fly In - Master"] = {
200624,
},
["Morso Enorme"] = {
200626,
},
["Potenziamento Vile"] = {
200627,
200634,
},
["Attrazione Lucciole"] = {
200628,
},
["Strillo Snervante"] = {
200630,
200631,
},
["Rabbia Oscura"] = {
200632,
},
["Valhallas - From Hunting Ground"] = {
200633,
},
["Scultore di Magma"] = {
200637,
200641,
},
["Profumo di Papavero"] = {
200645,
},
["Mutazione Empia"] = {
200646,
201934,
222372,
222393,
},
["Assault on Mardum: Destroying Fel Spreader 02"] = {
200649,
},
["Adam's Hunter's Mark Aura Random"] = {
200650,
},
["Salvezza di Tyr"] = {
200652,
200653,
200654,
214855,
1241275,
},
["Doccia di Stelle"] = {
200658,
204383,
204402,
204407,
213629,
213631,
213632,
213635,
278117,
278118,
278120,
278121,
417790,
417793,
417795,
424617,
424679,
424680,
440440,
440445,
1299372,
1299375,
1299376,
},
["Sputo Viscido"] = {
200661,
1272527,
1273159,
},
["Forma di Ragno"] = {
200666,
},
["Cristallo Spaccato"] = {
200672,
227168,
},
["Turn Cancels Bug"] = {
200676,
},
["Cosmetic - Random 7XP Fel Ground Crack A01 or A02 [scale x0.50]"] = {
200681,
},
["Tossina dell'Incubo"] = {
200684,
},
["Visione Infranta"] = {
200689,
200691,
200692,
200696,
200701,
200702,
},
["Smottamento"] = {
200700,
200721,
200722,
200724,
355689,
358385,
363800,
386329,
386333,
386335,
398339,
398344,
398345,
398346,
398349,
398350,
398351,
398352,
398353,
398354,
398355,
398356,
398357,
398358,
398359,
398360,
398361,
398362,
398363,
400839,
401193,
414253,
414255,
414257,
},
["Encomio dei Vendicatori di Hyjal"] = {
200706,
},
["Encomio dei Custodi di Baradin"] = {
200707,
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
["Passo del Vuoto"] = {
200718,
200719,
236993,
236994,
252771,
287275,
450480,
450483,
450497,
450958,
461040,
473215,
473293,
473294,
473295,
1223157,
1227299,
1227355,
1227359,
1227361,
1237205,
1239520,
1239526,
1246916,
1307163,
1307217,
},
["Nubifragio Celestiale"] = {
200726,
},
["Boost 2.0 [Mage|Frost] - Advanced Combat A - Watcher"] = {
200727,
},
["Marchio di Mom'zula"] = {
200730,
},
["Evocazione: Cacciatore d Mom'zula"] = {
200731,
},
["Irritante Volatile"] = {
200733,
},
["Glide (TEST)"] = {
200734,
},
["Scena del Ragno"] = {
200735,
},
["Scelta Speciale"] = {
200736,
},
["Glide (TEST, FOTF)"] = {
200737,
},
["Vilfili"] = {
200748,
200750,
},
["Attivazione Specializzazione"] = {
200749,
218386,
300166,
},
["Hidden No More: Eye Beam 01 [Female]"] = {
200754,
},
["Servitore Instabile"] = {
200756,
},
["Servitore Esplosivo"] = {
200757,
},
["Lama Tenebrosa"] = {
200758,
246332,
1269214,
1269669,
},
["Oscurità Lenitiva"] = {
200759,
393970,
393971,
},
["Radici Terrene"] = {
200760,
},
["Vilimpollinazione"] = {
200764,
200766,
},
["Sfida a Odyn"] = {
200765,
227299,
},
["Carica Propulsiva"] = {
200768,
200769,
200770,
200771,
},
["Scudo di Mana Rubato"] = {
200773,
},
["Lama Incantata dei Nobili Oscuri"] = {
200777,
200779,
},
["Ombra Aggrovigliata"] = {
200778,
},
["Tecnica Espansa"] = {
200780,
},
["Sputo Demoniaco"] = {
200782,
200783,
},
["Consumo di Pozione Antica"] = {
200784,
},
["Zombificazione"] = {
200787,
202888,
210128,
},
["Attivazione Arcana"] = {
200790,
},
["Bastone dei Nobili Oscuri"] = {
200794,
200795,
},
["Scudo dei Nobili Oscuri"] = {
200796,
200797,
200823,
},
["Doug Test - Eye Beam"] = {
200798,
},
["Volo: Isola Errante"] = {
200799,
217818,
217819,
217820,
},
["Legnoso"] = {
200807,
},
["Indicatore Viaggio nel Tempo di Cataclysm"] = {
200811,
200812,
201001,
},
["Artigli Insanguinati"] = {
200814,
200815,
296261,
296263,
385737,
},
["Terra in Putrefazione"] = {
200817,
200822,
},
["Fuoco Lunare Gemello"] = {
200818,
372567,
},
["Presa Rampicante"] = {
200826,
},
["Anime Torturate"] = {
200827,
200828,
200830,
},
["Supplica"] = {
200829,
231748,
338294,
},
["Convo - Marksman - Orestes Dies"] = {
200832,
},
["Immagini dell'Incubo"] = {
200833,
200834,
},
["Weeping Angel Area Trigger"] = {
200835,
254191,
},
["Weeping Angel Effect"] = {
200837,
},
["Nutrimento Basilisco"] = {
200842,
},
["Boost 2.0 [Mage|Fire] - Advanced Combat B - Use Hot Streak Timer"] = {
200843,
},
["Boost 2.0 [Mage|Frost] - Advanced Combat B - Watcher"] = {
200844,
},
["Rabbia dei Valarjar"] = {
200845,
},
["Orestes Torvis"] = {
200848,
},
["Ira e Furia"] = {
200849,
386045,
392936,
392937,
},
["Pelliccia Adattiva"] = {
200850,
200940,
200941,
200942,
200943,
200944,
200945,
},
["Rabbia del Dormiente"] = {
200851,
214844,
219432,
},
["Vello Insanguinato"] = {
200854,
201671,
1307881,
},
["Abbraccio dell'Incubo"] = {
200855,
},
["Cicatrici di Battaglia"] = {
200857,
200954,
},
["Sovraccarico Scudo"] = {
200858,
},
["Forza Incomparabile"] = {
200860,
200977,
},
["Berserker Furibondo"] = {
200861,
},
["Sovraccarico Console"] = {
200862,
},
["Evocazione: Guardiano di Oculeth"] = {
200864,
},
["Maintain Summon: Oculeth Guardian"] = {
200865,
},
["Lancio Anello"] = {
200866,
200889,
200892,
226340,
},
["Visuale Pietra della Morte"] = {
200867,
},
["Maestro della Triade"] = {
200868,
},
["Ira di Helya"] = {
200870,
200980,
},
["Concentrazione del Caos"] = {
200871,
200876,
383485,
383486,
},
["Campione di Odyn"] = {
200872,
200986,
},
["Fuochi di Odyn"] = {
200874,
200996,
},
["Inesorabile"] = {
200875,
201009,
280731,
383290,
383292,
393967,
393968,
},
["Vincolo dell'Immagine"] = {
200887,
},
["Ali del Cacciatore di Demoni"] = {
200888,
},
["Dummy Interact Initiate- Nightfallen Valendrel"] = {
200890,
},
["Evocazione: Jace Tessiombra"] = {
200891,
},
["Telemancer's Trap Cosmetic"] = {
200903,
},
["Anima Tramortita"] = {
200904,
},
["Night Elf Statue Area Trigger"] = {
200915,
},
["Night Elf Statue Effect"] = {
200917,
},
["Colpo di Vilscudo"] = {
200918,
200919,
205080,
205081,
},
["Affievolimento Luce"] = {
200923,
},
["Valendrel Quest Credit 3"] = {
200925,
},
["Send Event - Orestes Begin Death RP"] = {
200927,
},
["Solstizio d'Estate"] = {
200928,
},
["Taglio del Caos"] = {
200930,
222623,
},
["Pietra della Morte"] = {
200932,
200957,
201248,
324346,
324365,
},
["Creazione Gemma"] = {
200934,
212125,
212134,
212137,
398430,
},
["Baluardo Chiodato"] = {
200936,
200938,
200939,
200950,
},
["Selezione Pietra della Morte"] = {
200952,
201036,
},
["Seguace di Stanza: Li Li"] = {
200955,
},
["Fonte della Tempesta"] = {
200960,
200961,
200966,
212020,
212021,
212024,
212025,
},
["Idolo della Guarigione"] = {
200962,
200964,
200965,
},
["Kill Credit: Speak to Dorion"] = {
200967,
},
["Evocazione: Dorion"] = {
200973,
},
["Valendrel death touch trigger"] = {
200982,
},
["Oculeth Fight Thwen"] = {
200983,
},
["Campo di Difesa dell'Ombra"] = {
200984,
},
["Occhi Esplosivi di Kethrazor"] = {
200987,
200998,
200999,
},
["Treasure Goblin Visual"] = {
200989,
},
["Potenziamento Periodico"] = {
200991,
},
["Occhi Verdi"] = {
200995,
},
["Toccare le Stelle"] = {
200997,
201000,
},
["In Compagnia di Scoriamazza"] = {
201002,
201004,
201005,
},
["Deformazione Armatura"] = {
201011,
},
["Cancel Aura: Oculeth Maintain Summon"] = {
201017,
},
["Lama del Terrore"] = {
201026,
233403,
},
["Occhi Colanti di Kethrazor"] = {
201033,
},
["Occhio Colante di Kethrazor"] = {
201035,
},
["Pozzo di Follia"] = {
201040,
},
["Follia"] = {
201041,
255612,
305131,
305132,
305133,
305135,
305137,
305139,
311034,
312380,
324660,
391338,
1266768,
1269544,
},
["Thwen Fight Oculeth"] = {
201054,
},
["Oculeth's Bolt (Dest)"] = {
201056,
},
["Thwen Encounter Transition"] = {
201058,
},
["Pozione della Frenesia"] = {
201061,
},
["Al Tappeto!"] = {
201062,
},
["Urto Dissacrante"] = {
201065,
},
["Flag Tracking Quest: Dorion Fed"] = {
201068,
},
["Lightforged Battery Cleanup"] = {
201069,
},
["Intontito"] = {
201070,
211023,
212131,
290900,
320975,
},
["Bolla Riflettente di Branchiabigia"] = {
201072,
201323,
},
["Radici Stritolanti"] = {
201073,
},
["Boost 2.0 [Mage] - Area Trigger - Short Cooldowns"] = {
201074,
230771,
},
["Snake Hunter (Replace)"] = {
201078,
},
["Tattiche dei Mok'Nathal"] = {
201081,
},
["Via dei Mok'Nathal"] = {
201082,
},
["Boost 2.0 - SendEvent - Enable Area trigger"] = {
201083,
},
["Unione al Gruppo"] = {
201087,
201317,
207411,
207770,
210283,
212162,
212218,
235937,
235938,
235939,
},
["Urto del Drago"] = {
201088,
470967,
},
["Assoggettato"] = {
201089,
204831,
211680,
222424,
268192,
299156,
303622,
323961,
},
["Razziatempo dell'Infinito"] = {
201098,
},
["Reignite the Wards: Demon Hunter Ward Missile"] = {
201109,
},
["Their Numbers Are Legion: Destroying Stabilizer 02 - Dummy"] = {
201111,
},
["Distruzione Stabilizzatore"] = {
201112,
},
["Meeting With the Queen: Quest Accept"] = {
201114,
},
["Orders For Your Captains: Quest Accept"] = {
201115,
},
["Ping Lili"] = {
201116,
},
["Tempesta Furente"] = {
201119,
215293,
215296,
215314,
224865,
224866,
224867,
224868,
227804,
227811,
228674,
367797,
367798,
367801,
371331,
371332,
375066,
375082,
375424,
376323,
376637,
377322,
378449,
383106,
385490,
385569,
386916,
388094,
392797,
395962,
405290,
409745,
409747,
1240856,
1240857,
},
["Scarica di Radici"] = {
201123,
201129,
201145,
},
["Explosion Ping 02"] = {
201130,
},
["Thwen Death"] = {
201131,
},
["Thwen Kill Credit"] = {
201132,
},
["Ping Legion Portal"] = {
201137,
201144,
206348,
206349,
},
["Kill Credit: FTW-001 located"] = {
201154,
},
["Thwen Encounter Teleport Out"] = {
201156,
},
["Pece Appiccicosissima"] = {
201158,
236699,
},
["Laser Estremo Delta"] = {
201159,
},
["Trigger at Health 11"] = {
201160,
},
["React - Health Over 11"] = {
201161,
},
["Trigger at Health 99"] = {
201162,
},
["Seguace: Ritssyn Cigliardenti"] = {
201163,
},
["React - Health Over 99"] = {
201164,
},
["Seguace: Lulubelle Frizzabotti"] = {
201166,
207253,
},
["Maestro Evocatore"] = {
201169,
204551,
212628,
1240189,
},
["Mission Complete"] = {
201170,
204553,
},
["Simulatore di Alamorte"] = {
201179,
201184,
},
["Vita Dilagante"] = {
201180,
201181,
201182,
201183,
},
["Bocciolo Putrido"] = {
201185,
201186,
},
["Evocazione: Morsicatore"] = {
201187,
},
["Spiriti Gemelli"] = {
201190,
},
["Scarica del Terrore"] = {
201191,
},
["Trasporto Oculeth"] = {
201194,
201195,
225473,
},
["Trappola d'Acciaio da Esperto"] = {
201199,
},
["Raccolta Oculeth"] = {
201200,
},
["Doppio Affondo"] = {
201203,
201225,
},
["Kill Credit: \"A Desperate Journey\" Wave 1"] = {
201204,
},
["Transizione: Enclave di Classe"] = {
201205,
205574,
},
["Corriere di Corvolesto"] = {
201208,
},
["Evocazione: Forgiatuono"] = {
201209,
201221,
},
["Ambasciator Non Porta Pena"] = {
201212,
},
["Evocazione: Disintegratore Forgiatuono"] = {
201215,
},
["Crescita Ibernante"] = {
201216,
},
["Kill Credit: \"A Desperate Journey\" Wave 2"] = {
201218,
},
["Artiglio Devastante"] = {
201219,
427670,
472544,
},
["Assalto del Sangue"] = {
201226,
201227,
201229,
201231,
436209,
},
["Apertura..."] = {
201228,
210480,
247277,
257819,
259152,
311691,
311692,
311716,
370789,
370881,
382212,
},
["Tempistica Crescita Ibernante"] = {
201230,
},
["Calci Turbinanti"] = {
201233,
},
["Consegna Messaggio"] = {
201234,
323382,
},
["Dono della Natura"] = {
201236,
424997,
425397,
426983,
426984,
426985,
},
["Bomba Scoiattolo d'Elementio"] = {
201240,
201241,
201243,
},
["Elmo Antico di Elfo della Notte"] = {
201244,
},
["Dardo d'Acqua Ferito"] = {
201245,
},
["Getto Infetto"] = {
201246,
201247,
},
["Urtobrul"] = {
201249,
201873,
},
["Esplosione Gabbia"] = {
201252,
210482,
},
["Lettera Sigillata"] = {
201253,
201264,
214082,
},
["Ombre Collassanti"] = {
201255,
201256,
201287,
303517,
303519,
},
["Guardia dell'Ira Incatenata"] = {
201258,
},
["Vilguardia Incatenata"] = {
201260,
},
["7.0 Artifacts - Death Knight"] = {
201261,
223398,
226528,
},
["Vilsignore Incatenato"] = {
201262,
},
["Disarmo..."] = {
201265,
320140,
1257119,
1264640,
1264642,
},
["Bomba del Sangue"] = {
201272,
201273,
254153,
254154,
1275964,
1302085,
1308982,
},
["Lettera Distrutta"] = {
201275,
201292,
},
["Mai Lasciare Indietro un Cavaliere"] = {
201277,
},
["Kill Credit: \"A Desperate Journey\" Wave 3"] = {
201280,
},
["Cervo Corno Saldo"] = {
201284,
},
["Ruggito Cavernoso"] = {
201289,
},
["Esplosione!"] = {
201291,
247068,
265131,
423629,
462877,
464682,
1273102,
1273141,
1273305,
1273306,
},
["Proiettile Spezzanebbie"] = {
201294,
},
["Bomba Scoiattolo"] = {
201302,
201303,
201305,
201311,
201313,
201443,
},
["Evocazione: Frammento di Rogg"] = {
201307,
},
["Ululato delle Profondità"] = {
201309,
},
["Dignitoso"] = {
201314,
},
["Trasformazione: Predatore di Montagna"] = {
201316,
},
["Boss Reveal Scene: Shadow Priest"] = {
201321,
},
["Cancel/Complete Scene - Shadow Priest Boss Reveal"] = {
201322,
},
["Attivazione Porta Segreta"] = {
201324,
209893,
},
["Beneficio Tormento"] = {
201327,
},
["Impegno di Sangue"] = {
201340,
201342,
201374,
202351,
202352,
},
["Combattimento"] = {
201346,
212700,
212702,
223586,
226393,
227005,
227006,
319729,
335780,
336014,
336015,
336016,
361280,
1228173,
1228195,
1228233,
},
["Punta della Spada di Brutarg"] = {
201348,
},
["Banchetto Abbondante"] = {
201351,
201515,
201542,
201562,
462857,
1232247,
},
["Banchetto Sontuoso di Suramar"] = {
201352,
201516,
201543,
201563,
},
["Posizionamento Seme"] = {
201353,
205446,
205447,
206787,
208537,
},
["Sciame di Galline a Reazione"] = {
201356,
201384,
201385,
201386,
201387,
},
["Doppia Serpe"] = {
201357,
},
["Portale dei Nobili Oscuri"] = {
201358,
210559,
},
["Morso dell'Animanera"] = {
201361,
},
["Risucchio d'Animanera"] = {
201365,
},
["Trasformazione: Cervo Corno Saldo"] = {
201366,
},
["Trasformazione: Orso Mantirsuto"] = {
201367,
},
["Razzo della Gallina a Reazione"] = {
201369,
201377,
},
["Giudizio Divino"] = {
201371,
201378,
207799,
271581,
448515,
},
["Portale d'Evocazione: Magus Mirasole"] = {
201373,
},
["Nutrimento Basilischi"] = {
201383,
},
["Gallina a Reazione di Torio"] = {
201392,
201393,
},
["Evocazione: Niskara"] = {
201398,
},
["Inferno del Terrore"] = {
201399,
201400,
315252,
315258,
316913,
},
["Flagellademoni"] = {
201404,
201405,
201407,
226842,
255653,
473355,
},
["Visione del Vuoto"] = {
201409,
201410,
299218,
299225,
299227,
299234,
299278,
},
["Rilascio Oculeth"] = {
201412,
},
["Stinco Sale e Pepe"] = {
201413,
201524,
201544,
},
["Baluardo della Purezza"] = {
201414,
202052,
},
["Prototipo X"] = {
201415,
},
["Energia Eccessiva"] = {
201416,
1254596,
},
["Abbandono Angelo in Lacrime"] = {
201417,
},
["Fel Hand Cosmetic With Sound"] = {
201418,
},
["Sferzata Piangente"] = {
201419,
},
["Squartamento Demoniaco"] = {
201429,
},
["Bomba Scoiattolo d'Elementio Sovraccarica"] = {
201432,
201433,
},
["Separazione Recinto"] = {
201437,
},
["Gallina a Reazione di Torio Rinforzata"] = {
201438,
201439,
},
["Tossina Vacua"] = {
201440,
201445,
1227799,
1227800,
},
["Placcatura di Torio"] = {
201441,
},
["Fame di Oculeth"] = {
201446,
},
["Nutrimento Oculeth"] = {
201448,
201449,
1270658,
},
["Potenziamento Oculeth"] = {
201450,
201451,
},
["Furia Contenuta"] = {
201454,
},
["Caos Critico"] = {
201455,
320413,
},
["Visione del Caos"] = {
201456,
},
["Conoscenza degli Illidari"] = {
201459,
389696,
},
["Demoni Scatenati"] = {
201460,
},
["Saluti Pirateschi"] = {
201461,
201462,
},
["Furia dell'Ingannatore"] = {
201463,
202120,
},
["Furia degli Illidari"] = {
201467,
201627,
201628,
201789,
202796,
202799,
202809,
},
["Banchetto delle Anime"] = {
201468,
},
["Velocità Demoniaca"] = {
201469,
207704,
242292,
},
["Demoni Interiori"] = {
201471,
202387,
202388,
267216,
279917,
337548,
337549,
337550,
},
["Rabbia degli Illidari"] = {
201472,
217060,
217070,
226948,
},
["Angoscia dell'Ingannatore"] = {
201473,
},
["Pronti a Salpare"] = {
201474,
201475,
206911,
206917,
},
["Puzza Fetida"] = {
201476,
201477,
},
["Tossina Parassitica"] = {
201485,
201487,
},
["Acquisizione Parassitica"] = {
201486,
},
["Fendente Piangente"] = {
201490,
316621,
},
["Ira di Millefica"] = {
201491,
208114,
},
["Ricoagulamento"] = {
201495,
202265,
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
["Wisp Area Trigger"] = {
201509,
},
["Wisp Effect"] = {
201510,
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
["Madre dell'Antro"] = {
201522,
236180,
236181,
},
["Fango Turbinante"] = {
201566,
201567,
},
["Vomito Coagulante"] = {
201569,
201571,
201592,
201598,
201624,
},
["Set Health 25% with Death Anim (Spawn)"] = {
201570,
},
["Permalosa"] = {
201572,
},
["Alito al Pepe"] = {
201573,
201580,
225621,
225622,
225623,
225624,
},
["Taglio Caustico"] = {
201574,
},
["Conversation - Revil Escort"] = {
201575,
201576,
201577,
202016,
},
["Cosmetic Aura - Warglaive Visual"] = {
201578,
},
["Corruzione Arcana"] = {
201579,
},
["Turboraggio Megaminiaturizzante"] = {
201581,
},
["Applicazione Balsamo di Fogliavento"] = {
201583,
},
["Schema: Automartello"] = {
201584,
},
["Schema: Occhiali Sputapiombo"] = {
201585,
},
["Schema: Dispensatore di Proiettili Semovente"] = {
201587,
},
["Schema: Carica di Polvere da Sparo"] = {
201588,
},
["Schema: Batteria di Razzy"] = {
201590,
},
["Schema: Modulo di Razzy - Riparazioni"] = {
201593,
},
["Schema: Miglioratore Sonoro Ambientale"] = {
201596,
},
["Kill Credit: Pathfinder Linny"] = {
201601,
},
["Schema: Generatore di Tunnel Spaziotemporali di Dalaran"] = {
201602,
},
["Schema: Pistola Curativa a Pompa"] = {
201603,
},
["Den Mother Targeting Effect"] = {
201604,
},
["Schema: Modulo di Razzy - Fuochi d'Artificio"] = {
201605,
},
["Schema: Scarpe Esplosive"] = {
201606,
},
["Schema: Sprintazaino"] = {
201607,
},
["Schema: Pilone d'Individuazione Fallimenti"] = {
201608,
},
["Soffio Fantasma"] = {
201609,
201620,
204825,
},
["Schema: Occhiali Sputapiombo Migliorati"] = {
201611,
},
["Schema: Grilletto"] = {
201612,
},
["Schema: Modulo di Razzy - Individuazione Fallimenti"] = {
201613,
},
["Schema: Modulo di Razzy - Combattimento Pilotato"] = {
201614,
},
["Schema: Progetto Tutorial dei Circuiti di Orotron"] = {
201615,
},
["Schema: Modulo di Razzy - Orotron"] = {
201616,
},
["Ricerca Cadavere"] = {
201621,
312269,
},
["Contusione Gelida"] = {
201625,
1249695,
},
["Distruzione Sigilli delle Guardie della Luna"] = {
201630,
},
["Mazza Ferrata della Luce"] = {
201645,
},
["Sfogo Contaminato"] = {
201646,
201654,
201655,
201656,
201662,
},
["Assalto Maledetto"] = {
201651,
293458,
},
["Dargrul Ability Callout 01"] = {
201659,
},
["Dargrul Ability Callout 02"] = {
201661,
},
["Dargrul Ability Callout 03"] = {
201663,
},
["Dargrul Ability Callout 04"] = {
201665,
},
["Dargrul Ability Callout 05"] = {
201666,
},
["Manafiend Periodic Trigger"] = {
201667,
},
["Teletrasporto: Niskara"] = {
201674,
201678,
210180,
220767,
},
["Ysera To Nightmare - Talking Head Periodic Trigger"] = {
201675,
},
["Pancetta"] = {
201676,
},
["Lumache in Vendita"] = {
201682,
},
["Pancetta Croccante"] = {
201683,
201684,
201685,
},
["Lumache Carnivore"] = {
201687,
201688,
201689,
},
["Lancio Guscio di Lumaca"] = {
201691,
},
["Riapprendimento Estrazione"] = {
201696,
280519,
},
["Alchimia di Legion"] = {
201697,
264250,
264251,
},
["Incantamento di Legion"] = {
201698,
264471,
264472,
},
["Forgiatura di Legion"] = {
201699,
263010,
264446,
264447,
},
["Ingegneria di Legion"] = {
201700,
264490,
264491,
},
["Primo Soccorso di Legion"] = {
201701,
},
["Erbalista di Legion"] = {
201702,
},
["Runografia di Legion"] = {
201703,
264506,
264507,
},
["Oreficeria di Legion"] = {
201704,
264546,
264547,
},
["Conciatura di Legion"] = {
201705,
201707,
264590,
264591,
},
["Sartoria di Legion"] = {
201708,
264628,
264629,
},
["Archeologia di Legion"] = {
201709,
},
["Cucina di Legion"] = {
201710,
264644,
264645,
},
["Chiavi dell'Accademia"] = {
201711,
201712,
},
["Funghi in Vendita"] = {
201713,
},
["Gnam!"] = {
201715,
1216823,
1253148,
},
["Evocazione: Demone del Mana Ombroluna"] = {
201717,
227375,
},
["Guarigione Guardiana Verdeggiante"] = {
201718,
},
["Evocazione: Pula Maledetta"] = {
201719,
},
["Equipaggiamento da Esplorazioni Subacquee"] = {
201720,
201721,
},
["Immunità ai Veleni"] = {
201723,
},
["Cure d'Incursione"] = {
201725,
},
["Sollievo Intenso"] = {
201726,
},
["Martello di Khaz'goroth Attivato"] = {
201727,
},
["Lacrime di Elune Attivate"] = {
201728,
},
["Uh Oh..."] = {
201729,
201751,
},
["Egida di Aggramar Attivata"] = {
201730,
},
["Pietra delle Maree di Golganneth Attivata"] = {
201731,
},
["Urlo dell'Uragano"] = {
201736,
201954,
},
["Trappola per l'Anima"] = {
201737,
201739,
1293100,
},
["Galleggiante Rimorchiatore"] = {
201741,
231338,
},
["Rituale dell'Emissione d'Ossa"] = {
201743,
201744,
},
["Mirino per Arma"] = {
201746,
},
["Paura Cieca"] = {
201747,
},
["Teschio Rituale"] = {
201748,
},
["Canalizzazione con Lama"] = {
201750,
},
["Ipnofungo"] = {
201755,
},
["Vermogambo"] = {
201757,
},
["Marchio dei Cavalieri Oscuri"] = {
201763,
},
["Mentalfungo"] = {
201766,
},
["Testaverde"] = {
201767,
},
["Collezionista d'Ossa"] = {
201768,
458572,
},
["Inabilitazione Estesa"] = {
201769,
},
["Take the Blade"] = {
201775,
201776,
201777,
201778,
},
["Lama dell'Impero Nero"] = {
201780,
205774,
285297,
291288,
},
["Fungo!"] = {
201781,
201782,
},
["Allarme Intrusi!"] = {
201785,
201786,
282974,
},
["Assalti con Mano Pesante"] = {
201787,
205003,
232054,
},
["Conversation - Death of the Deacon"] = {
201791,
},
["Dread Admiral Eliza Reveal"] = {
201794,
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
201802,
},
["Fungo Galleggiante"] = {
201803,
},
["Unghia di Skrog"] = {
201804,
202047,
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
202082,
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
202078,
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
1265967,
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
["Ascia Incantata"] = {
201827,
},
["Lamanera Maledetta"] = {
201830,
},
["Falce Fantasma"] = {
201831,
201833,
201947,
201984,
224724,
},
["Maledizione dell'Isolamento"] = {
201839,
201842,
225568,
},
["Scheletro in Scatola"] = {
201840,
201843,
},
["Gestazione Rapida"] = {
201844,
},
["Sfogatempeste"] = {
201845,
201846,
276726,
386694,
387261,
387269,
387333,
388691,
388762,
396158,
399054,
466486,
},
["Apparizione Finto Artefatto"] = {
201849,
},
["Insetticida"] = {
201854,
201857,
204482,
},
["Demon Lord Despawn"] = {
201855,
},
["Bombardamento dei Velerosse"] = {
201856,
201860,
201871,
201906,
201907,
201908,
},
["Richiamo dello Sciame"] = {
201863,
201866,
201868,
438249,
438801,
439381,
1310082,
1310083,
},
["Mente Maledetta"] = {
201870,
215840,
},
["Impeto delle Maree"] = {
201874,
201876,
},
["Pesca di Scienidi Maledetti"] = {
201880,
201921,
201927,
},
["Pesca di Persici Branchiaverde"] = {
201881,
201922,
201928,
},
["Pesca di Salmoni di Alto Monte"] = {
201882,
201923,
201929,
},
["Pesca di Razze"] = {
201883,
201924,
201930,
},
["Pesca di Carpe Koi Runiche"] = {
201884,
201925,
201931,
},
["Pesca di Barracuda Neri"] = {
201887,
201926,
201932,
},
["Stato dell'Esca d'Ombra"] = {
201888,
},
["Spore di Alghe"] = {
201890,
201895,
},
["Sotto la Superficie"] = {
201891,
216426,
216438,
382194,
383235,
},
["Canalizzazione Salmastra"] = {
201893,
},
["Parente Ferino"] = {
201894,
},
["Richiamo delle Profondità"] = {
201896,
266494,
270183,
270184,
270185,
270186,
270187,
270483,
270484,
271028,
278313,
290183,
310766,
369605,
},
["Cosmetic - Artifact Soul Attack"] = {
201899,
},
["Mano Ardente"] = {
201900,
215785,
},
["Tiro Incandescente"] = {
201902,
203948,
220080,
220086,
220088,
383670,
383671,
393974,
},
["Schiacciamento!"] = {
201903,
299182,
432474,
432480,
444349,
1251018,
},
["Risucchio Oscuro"] = {
201904,
201905,
202747,
245442,
},
["Guerriero Totemico"] = {
201911,
},
["Conversation - Death to Zakajz"] = {
201917,
},
["Guaritore di Basilischi"] = {
201936,
},
["Carne di Basilisco"] = {
201937,
},
["Ruggito del Protettore"] = {
201939,
201940,
},
["Spawn Saboteur Visual"] = {
201942,
},
["Andrà Meglio la Prossima Volta"] = {
201943,
},
["Tensione di Superficie"] = {
201944,
216441,
1303626,
},
["Pesca di Sangue"] = {
201945,
},
["Maestro delle Esche"] = {
201946,
},
["Via della Platessa"] = {
201952,
216425,
},
["Mucchio di Carne Fresca"] = {
201958,
},
["Prototipo di Occhiali Sputapiombo di Spezzaselce"] = {
201963,
},
["Riattivazione"] = {
201976,
210836,
210841,
237220,
241313,
311031,
311032,
384045,
397702,
1235818,
1240165,
},
["Occhiali Sputapiombo"] = {
201979,
},
["Giara di Melma"] = {
201980,
201999,
},
["Cancel Aura - Headgun Goggles"] = {
201982,
},
["Pallore Cadaverico"] = {
201995,
213726,
},
["Richiamo Osservatore"] = {
201996,
},
["Dono del Maledetto"] = {
201997,
201998,
},
["Festerface Aggro VO"] = {
202000,
},
["Mani Contaminate"] = {
202001,
},
["Kit del Ragno"] = {
202008,
202009,
202010,
},
["Cosmetic - Holy Wards"] = {
202014,
202015,
},
["Predatore"] = {
202021,
260257,
421693,
422137,
430664,
449864,
},
["Grosso Barattolo di Ragni"] = {
202027,
},
["Send Event & Cancel Aura"] = {
202029,
},
["Competenza in Pesca"] = {
202030,
456078,
1258847,
1258989,
1269417,
1290196,
},
["Denti a Sciabola"] = {
202031,
391722,
},
["Ferite Frastagliate"] = {
202032,
1265044,
},
["Set Health 10%"] = {
202035,
},
["Halls of Valor Scenario Start Conversation"] = {
202036,
},
["Distruzione Tomo"] = {
202038,
295970,
},
["Lame dell'Oscurità"] = {
202040,
202049,
202182,
202183,
224571,
224582,
232684,
343142,
343143,
343145,
},
["Protettore del Branco"] = {
202043,
378986,
378987,
395336,
400202,
400204,
},
["Evocazione: Sacerdote Messaggero"] = {
202051,
226409,
226412,
},
["Cosmetic - Holy Precast and Holy Flash Cast"] = {
202053,
},
["Benedizione dei Murloc"] = {
202056,
},
["Guida di Elune"] = {
202060,
273609,
393991,
},
["Arma d'Ossa"] = {
202061,
255265,
},
["Distruzione Portale della Legione"] = {
202064,
221472,
224094,
224095,
224096,
233170,
243550,
},
["Benedizione degli Sferzafoglie"] = {
202067,
},
["Gestate Eggs"] = {
202069,
},
["Lacerazioni Profonde"] = {
202070,
},
["Assalto Ossuto"] = {
202071,
208139,
},
["Tibia"] = {
202072,
208140,
},
["Dilaniamento Furioso"] = {
202076,
202085,
},
["Raffica Salmastra"] = {
202088,
202098,
277042,
404738,
404739,
},
["Druido di Lorlathil"] = {
202091,
},
["Microbirrificio"] = {
202107,
},
["Evocazione: Faol a Tirisfal"] = {
202109,
202112,
},
["Vilsquarcio"] = {
202111,
202114,
202610,
216950,
243292,
243293,
243294,
243295,
243296,
243297,
},
["Mephistos 1"] = {
202116,
},
["Mephistos 2"] = {
202117,
},
["Mephistos 3"] = {
202118,
},
["Bastillax 4"] = {
202119,
},
["Carica della Nube Ipnotizzante"] = {
202121,
},
["Deposito di Malto"] = {
202126,
202127,
202274,
410346,
410364,
},
["Camuffamento da Drogbar"] = {
202129,
},
["Mosca Famelica"] = {
202130,
202132,
},
["Pesca con Mosca Famelica"] = {
202131,
},
["Metamorfosi Spaventosa"] = {
202135,
220841,
},
["Sigillo del Silenzio"] = {
202137,
204490,
207682,
208709,
320417,
389809,
},
["Sigillo delle Catene"] = {
202138,
204834,
204843,
207665,
208673,
208674,
389807,
1214200,
1223592,
1223599,
1223621,
1223624,
1223637,
1223639,
1240890,
1240891,
1240897,
1240900,
1241210,
1245529,
},
["Sigillo della Miseria"] = {
202140,
207684,
207685,
208714,
389813,
1223443,
1223451,
1223452,
1225303,
},
["Scioglimento Ghiacci"] = {
202141,
},
["Trigger: Mal'kess Killed"] = {
202144,
},
["Empty Energy [DNT]"] = {
202146,
205270,
205283,
247142,
347774,
},
["Grazie dei Nobili Oscuri"] = {
202148,
},
["Doug Test - Frontal Cone AOE Blizzard"] = {
202150,
},
["Evocazione: Brandolf a Jarl"] = {
202151,
},
["Hymdall Defeated Conversation"] = {
202152,
},
["Odyn VO - Hunting Ground Intro"] = {
202153,
},
["Vilpieno"] = {
202154,
},
["Corroso"] = {
202156,
},
["Corrosivo"] = {
202158,
1289611,
},
["Odyn VO - Fenryr & Hymdall Defeated"] = {
202159,
},
["Allontanamento dal Male"] = {
202162,
},
["Passo Deciso"] = {
202163,
202164,
},
["Vittoria Imminente"] = {
202166,
202168,
283429,
296920,
458055,
1217880,
1235382,
},
["Legion Invasion (Small) Criteria Spell"] = {
202170,
},
["Cancel Legion Invasion (Small) Criteria Spell"] = {
202172,
},
["Rovina dei Colossi"] = {
202173,
202323,
},
["Reset Invasion Quests (Small)"] = {
202176,
},
["Fendente d'Apocalisse"] = {
202179,
},
["Set Sail"] = {
202180,
},
["Kill Credit: Toryl Found"] = {
202186,
},
["Lancia Spezzagiganti"] = {
202187,
202189,
202190,
202191,
202194,
202201,
202259,
203117,
},
["Totem della Risonanza"] = {
202188,
202192,
262417,
262419,
},
["Meditazione Guidata"] = {
202200,
202248,
},
["Evocazione del Cacciatore: Basilisco"] = {
202203,
},
["Bombardamento del Terrore"] = {
202210,
202211,
202215,
},
["Cosmetic - Purple Cat Mark State (5.00)"] = {
202212,
},
["Players Cast VO Spell"] = {
202213,
},
["Colpo di Mandibola"] = {
202217,
221380,
258222,
450718,
},
["Kill Credit: Toryl Found (Threat List)"] = {
202219,
},
["Trasformazione di Toryl"] = {
202221,
202865,
},
["Artigli Avvolgenti"] = {
202226,
},
["Kill Credit: Toryl Found (Aura Threat List)"] = {
202234,
},
["Lumaca da Corsa di Valore"] = {
202241,
},
["Morso di Veleno"] = {
202245,
432125,
458311,
459565,
1265527,
},
["Conversation - Returned With Artifact"] = {
202250,
},
["Vivificato"] = {
202251,
},
["Ira dell'Ammazzagiganti"] = {
202258,
},
["Pugnale Distorcente"] = {
202260,
},
["Scia di Polvere Stellare"] = {
202263,
},
["Poltiglia Rivoltante"] = {
202266,
},
["Soffio Incendiario"] = {
202272,
},
["Remove Calder's Aura"] = {
202276,
},
["Scia di Fuoco Fatuo"] = {
202279,
},
["Evocazione: Eynar"] = {
202281,
202549,
},
["Remove Eynar's Aura"] = {
202282,
},
["Conversation - Revil Intro"] = {
202283,
},
["Boccale di Idromele"] = {
202284,
202285,
202287,
202298,
},
["Brewmaster Staff Sheathing Passive"] = {
202286,
},
["Furia Rinnovata"] = {
202288,
202289,
},
["Animo Impavido"] = {
202297,
},
["Piume Taglienti"] = {
202302,
},
["Massacro Strisciante"] = {
202306,
202309,
227585,
},
["Prigioniero della Legione"] = {
202308,
},
["Super-Folgoramatico Modello Definitivo III"] = {
202310,
},
["Piuma Ghiacciata"] = {
202313,
},
["Fervore della Battaglia"] = {
202316,
316045,
},
["Sfinimaledimento"] = {
202318,
},
["Teletrasporto: Enclave dei Sacerdoti"] = {
202324,
215790,
},
["Diletto di Millhouse"] = {
202329,
},
["Larry Test"] = {
202334,
202336,
235545,
},
["Doppio Barile"] = {
202335,
202346,
},
["Aculei Rintanati"] = {
202337,
},
["Signore delle Stelle"] = {
202345,
279709,
},
["Bengala Stellare"] = {
202347,
366653,
1223418,
1223420,
},
["Ricerca di Cucina - Stinco Magro"] = {
202349,
},
["Equilibrio della Natura"] = {
202356,
202430,
279649,
279652,
304124,
},
["Tormento Cristallino"] = {
202358,
},
["Comunione Astrale"] = {
202359,
400636,
450598,
450599,
},
["Benedizione degli Antichi"] = {
202360,
206492,
206498,
352105,
352106,
352107,
},
["Loculo Dissacrato"] = {
202363,
},
["Cancel Odyn's Blessing"] = {
202366,
225585,
},
["Calcio Potente dello Yak"] = {
202370,
202372,
227996,
361618,
397248,
397249,
397250,
},
["Evocazione: Ladri"] = {
202373,
202374,
202375,
202376,
202377,
202378,
202379,
202380,
},
["Lato Oscuro della Luna"] = {
202384,
213062,
213063,
227688,
227689,
227690,
227691,
227692,
234668,
239306,
239307,
},
["I am Sheilun Staff of the Mists"] = {
202385,
},
["Luminosità Crepuscolare"] = {
202386,
310741,
},
["Fuoco del Crociato"] = {
202390,
},
["Distruzione Catene"] = {
202391,
},
["Boost 2.0 - Teleport Into Dungeon"] = {
202392,
},
["Ispirazione di Brandolf"] = {
202393,
},
["Ricerca di Cucina - Uovo di Uccello Selvatico"] = {
202395,
},
["Ricerca di Cucina - Grosse Costine di Selvaggina"] = {
202396,
},
["Ricerca di Cucina - Bistecca d'Orso Grassa"] = {
202397,
},
["Ricerca di Cucina - Fagliasangue"] = {
202398,
},
["Ricerca di Cucina - Scienide Maledetto"] = {
202399,
},
["Ricerca di Cucina - Persico Branchiaverde"] = {
202400,
},
["Ricerca di Cucina - Salmone di Alto Monte"] = {
202401,
},
["Ricerca di Cucina - Razza della Tempesta"] = {
202402,
},
["Ricerca di Cucina - Carpa Koi Runica"] = {
202403,
},
["Ricerca di Cucina - Barracuda Nero"] = {
202404,
},
["Ricerca di Cucina - Trancio di Pancetta"] = {
202405,
},
["Viaggio alla Scogliera del Tramonto"] = {
202407,
},
["Tè Medicinale"] = {
202415,
},
["Ordine"] = {
202418,
311360,
},
["Guerriero di Elune"] = {
202425,
},
["Affondo Solare"] = {
202426,
},
["Mod Scale 150%"] = {
202427,
},
["Neutralizzazione Magia"] = {
202428,
353502,
353503,
},
["Katarine to Brandolf"] = {
202429,
},
["Popcorn"] = {
202432,
243617,
},
["Falce delle Stelle"] = {
202433,
},
["Recupero Sheilun, Bastone delle Nebbie"] = {
202435,
202436,
202437,
202438,
},
["Vincolo dei Sashj'tar"] = {
202450,
},
["Distruzione Vincolo dei Sashj'tar"] = {
202452,
},
["Splash FX"] = {
202456,
},
["Priest Order Formation"] = {
202457,
},
["Fjolrik a Brandolf"] = {
202459,
},
["Cambio di Sorte"] = {
202460,
202468,
216913,
216915,
},
["Sciabola Maledetta"] = {
202463,
},
["Scariche di Fuoco Solare"] = {
202466,
},
["Laith Spawn Effect"] = {
202467,
},
["Criteria - Complete Criteria Dummy"] = {
202469,
},
["Essenza Contaminata"] = {
202470,
202472,
228051,
228052,
232679,
232681,
240728,
242081,
},
["Teletrasporto: Solsten"] = {
202471,
202479,
},
["Travestimento da Nobile Oscuro"] = {
202477,
211086,
211135,
213213,
232767,
232951,
232967,
232968,
},
["Volo: Uldum"] = {
202478,
},
["Volo nel Deserto"] = {
202481,
},
["Segnalatore Telemantico"] = {
202488,
202489,
202581,
222981,
223069,
223077,
230914,
230915,
230916,
298713,
},
["Divoramento Cadavere"] = {
202490,
265474,
},
["Teletrasporto: Dopo la Formazione dell'Ordine"] = {
202491,
},
["Cura Ancestrale"] = {
202495,
},
["Revil Convinced"] = {
202502,
204809,
},
["Revil Defeated"] = {
202503,
202504,
204810,
204811,
},
["Danzalame"] = {
202507,
},
["Evocazione: Nomi"] = {
202510,
},
["Evocazione: Scarabeo Ronzante"] = {
202513,
202526,
},
["Sete del Fato"] = {
202514,
},
["Attacco Fortunato"] = {
202521,
},
["Pistolero"] = {
202522,
},
["Brezza Rinfrescante"] = {
202523,
353508,
353509,
353557,
},
["Brandifato"] = {
202524,
},
["Assalti del Destino"] = {
202530,
},
["Manto Spettrale"] = {
202533,
202534,
202536,
},
["Ordine Formato"] = {
202537,
},
["Campione: Vanessa VanCleef"] = {
202538,
},
["Toryl Random Lines Trigger"] = {
202546,
},
["Toryl Random Lines Event"] = {
202547,
},
["Applicazione Bendaggio"] = {
202550,
261622,
},
["Risucchio dei Sashj'tar"] = {
202551,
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
["Comunione con la Natura"] = {
202556,
},
["Dark Waters Credit"] = {
202558,
},
["Legge del Taglione"] = {
202560,
1234772,
},
["Mai Arrendersi"] = {
202561,
279996,
},
["Spawn Corpse"] = {
202564,
202565,
},
["Vista Penetrante"] = {
202568,
},
["Vendetta: Rivincita"] = {
202573,
},
["Vendetta: Insensibilità"] = {
202574,
},
["Cupola di Nebbia"] = {
202577,
205655,
},
["Ricerca di Cucina - Fette di Sgombro Essiccate"] = {
202580,
},
["Trascinamento Prua di Forgalash"] = {
202582,
},
["Vilurto"] = {
202583,
},
["Evocazione: Prua di Forgalash"] = {
202584,
},
["Armatura di Scaglie di Drago"] = {
202589,
},
["Combo Mortale"] = {
202593,
262029,
262144,
339386,
401308,
401309,
},
["Carica Cristallo"] = {
202594,
},
["Soffio di Vilfiamma"] = {
202598,
},
["Teletrasporto: Hub"] = {
202605,
224236,
232241,
263029,
353278,
},
["Vacuità Vigorosa"] = {
202611,
},
["Vigore Titanico"] = {
202612,
},
["Schema: Modulo di Razzy - Distributore di Cibo"] = {
202616,
},
["[DND]Boost 2.0 - Target Dummy NPC Pointer"] = {
202617,
},
["Second Sight: Conversation"] = {
202620,
},
["Gabbia del Carceriere"] = {
202621,
357358,
357363,
},
["Into The Heavens - Abandon"] = {
202629,
202632,
},
["Into the Heavens  - Abandon"] = {
202630,
},
["Spavento!"] = {
202637,
286363,
},
["Evocazione: Ohn'ahra"] = {
202640,
},
["Credit - Karazhan Portal"] = {
202641,
},
["Oculeth Talking Head 08"] = {
202643,
},
["Prototipo di Pistola Curativa a Pompa"] = {
202647,
202649,
202651,
202657,
202686,
},
["Spazzata d'Ombra"] = {
202650,
202677,
202682,
202694,
234440,
234441,
234920,
234922,
238315,
257317,
443837,
1235497,
1235584,
1235585,
1235586,
1265352,
},
["Bacio del Vampiro"] = {
202652,
202676,
202766,
215206,
},
["Calibrazione Pistola"] = {
202653,
202655,
},
["Sciame del Sangue"] = {
202659,
202785,
202944,
202947,
203364,
},
["Teletrasporto: Rovine di Elune'eth"] = {
202664,
},
["Maledizione delle Lame dell'Oscurità"] = {
202665,
202668,
202669,
208245,
214862,
},
["Conversione della Divinità del Vuoto"] = {
202678,
},
["Testa d'Idra"] = {
202680,
202681,
},
["Risolutezza dell'Eroe"] = {
202685,
419265,
},
["Rinvigorimento Oscuro"] = {
202691,
},
["Bandage Gun Aura"] = {
202692,
},
["Summon Tak-Tak's Kite (TO Scenario)"] = {
202693,
},
["Annulla"] = {
202695,
215606,
232606,
464987,
464988,
},
["Evocazione: Bramamagie"] = {
202696,
},
["Spell Seeker Dummy Aura"] = {
202699,
},
["Consacrazione Profanata"] = {
202703,
202704,
239008,
239010,
},
["Fato delle Lame dell'Oscurità"] = {
202710,
202732,
},
["Destino delle Lame dell'Oscurità"] = {
202712,
202730,
},
["Kill Credit: \"A Desperate Journey\" Final Escort"] = {
202720,
},
["Stato Luminoso"] = {
202722,
204258,
},
["Katarine's Trigger"] = {
202723,
},
["Attivatore di Fjolrik"] = {
202724,
},
["Attivatore di Stokalfr"] = {
202725,
},
["Marcio e Avvizzito"] = {
202727,
343713,
},
["Morti Viventi"] = {
202731,
212610,
},
["An Offer They Can't Refuse"] = {
202734,
202735,
},
["Sacca d'Aria Melmosa"] = {
202736,
},
["Benedizione di An'she"] = {
202739,
445200,
445206,
},
["Spell Seeker Dummy Aura 2"] = {
202741,
},
["Viaggio a Pandaria sull'Aquilone"] = {
202742,
224985,
},
["Fermezza Maledetta"] = {
202744,
202745,
},
["Tattiche di Sopravvivenza"] = {
202746,
202748,
},
["Dark Drain Void God Spell Bar"] = {
202749,
204919,
},
["Piumapietra"] = {
202750,
},
["Teach Taxi Path to Hunter Lodge"] = {
202752,
},
["Lama Nascosta"] = {
202753,
202754,
},
["Assign Priest Spell Bar"] = {
202756,
},
["Spell Seeker Dummy Aura 3"] = {
202759,
},
["Spell Seeker Dummy Aura 4"] = {
202760,
},
["Morbo della Banshee"] = {
202761,
202762,
357595,
358090,
358126,
358135,
359180,
},
["Grido di Stokalfr"] = {
202764,
},
["Mezza Luna"] = {
202768,
274282,
373255,
},
["Tempo Sfumato"] = {
202769,
202776,
},
["Furia di Elune"] = {
202770,
211545,
211547,
281871,
365640,
373269,
394111,
},
["Assalti d'Ombra"] = {
202778,
202784,
202801,
228186,
228188,
228189,
},
["Essenza della Principessa del Sangue"] = {
202779,
202781,
202810,
232617,
},
["Evocazione: Bersaglio Raggio Laser"] = {
202780,
},
["Bardatura del Basilisco"] = {
202786,
},
["Quarto di Luna"] = {
202788,
274297,
},
["Balzi Graffianti"] = {
202790,
390772,
},
["Effetto Carica Balzi Graffianti"] = {
202794,
},
["Blood Princess - Mind Control Me"] = {
202798,
},
["Brulzerking"] = {
202806,
},
["Parole di Gorelix"] = {
202807,
202884,
203301,
203302,
},
["Vitalità Primordiale"] = {
202808,
202812,
},
["Uggo Dugga"] = {
202811,
202813,
},
["Rinvigorimento Profondo"] = {
202814,
},
["Agente: Lilian Voss"] = {
202815,
},
["Liberazione Girini"] = {
202816,
},
["Bramosia"] = {
202820,
202822,
202823,
202824,
206356,
220050,
284940,
284943,
},
["Portal Periodic Elite"] = {
202827,
},
["Summon Tak-Tak's Kite (FROM Scenario)"] = {
202828,
},
["Warm Up Apocalypse Scenario"] = {
202830,
},
["Viaggio alla Tartaruga sull'Aquilone"] = {
202831,
},
["Ombre Profonde"] = {
202832,
228668,
},
["Can Cast Ritual Spell"] = {
202835,
204544,
},
["Cadavernet Vellutato"] = {
202836,
202838,
},
["Respiro di Stellagosa"] = {
202840,
202841,
202845,
},
["Innervazione Rapida"] = {
202842,
202890,
},
["Sangue Chiama Sangue"] = {
202846,
233411,
356450,
356456,
},
["Impulso di Draco Fatuo"] = {
202847,
},
["Schioppo"] = {
202848,
202895,
202897,
},
["Prototipo di Scarpe Esplosive"] = {
202851,
},
["Benda di Fildiseta"] = {
202853,
202855,
202857,
},
["Stecca di Fildiseta"] = {
202854,
202856,
202858,
},
["Evocazione: Demone Inferiore"] = {
202860,
224475,
233304,
},
["Inverno Improvviso"] = {
202864,
},
["Xavius Intro Conversation"] = {
202867,
},
["Evocazione: Scheggia della Rabbia"] = {
202868,
204769,
},
["Impeto della Faglia"] = {
202874,
202879,
},
["Priest Ritual Event"] = {
202881,
},
["Boss 1 Death Conversation"] = {
202882,
},
["Boss 2 Death Conversation"] = {
202883,
},
["Demoniaco"] = {
202885,
426115,
},
["Baluardo del Solcatempeste"] = {
202889,
202891,
},
["Yang's Test Spell 01"] = {
202892,
},
["Benedizione di Uriah"] = {
202898,
202899,
},
["Guida di Navarrogg"] = {
202904,
202905,
},
["Dono del Destino"] = {
202907,
},
["Purificazione dei Chioma Ricca"] = {
202908,
202909,
},
["Vilmortaio"] = {
202913,
202920,
229595,
229597,
254400,
},
["Puntura di Ragno"] = {
202914,
202933,
233022,
},
["Luce del Sole"] = {
202918,
},
["Rasatura di Nolag"] = {
202921,
},
["Conversation Starter"] = {
202923,
202938,
374298,
374415,
},
["Xavius Precast"] = {
202924,
},
["Affievolito"] = {
202925,
202981,
},
["AI Cast - Player Cast - Shaving Lowping"] = {
202926,
},
["Vildardo Casuale"] = {
202927,
},
["Copia Schema"] = {
202929,
},
["AI Cast - Player Cast - Copy Head"] = {
202930,
},
["Conversation: Poachers 01"] = {
202931,
},
["Trasporto Arpione dei Sashj'tar"] = {
202932,
},
["World Generic NPC Area Trigger - Player-Triggered - General Trigger 1 to Self - 120s Personal C/D"] = {
202935,
},
["Evocazione: Demoni Inferiori"] = {
202936,
224480,
233305,
},
["Frenesia Lunare"] = {
202937,
255046,
},
["Conversation: Poachers 02"] = {
202939,
},
["Luna e Stelle"] = {
202940,
202941,
233750,
233756,
234084,
},
["Consegna Scheggia della Rabbia"] = {
202943,
},
["Kill Credit: Priest Promoted"] = {
202945,
},
["Their Numbers Are Legion: Stabilizer Fel Explosion"] = {
202948,
},
["Their Numbers Are Legion: Soul Harvester Fel Explosion"] = {
202951,
},
["Fell Emerge FX"] = {
202952,
},
["Evocazione: Schiavo Murloc"] = {
202954,
219344,
221398,
},
["Soffio Infestato"] = {
202968,
202977,
202978,
204163,
},
["Bomba della Forza"] = {
202974,
202975,
},
["Evocazione: Drachilingua"] = {
202979,
202983,
202984,
205772,
205819,
205823,
205824,
205825,
},
["Gemma Grezza"] = {
202980,
203005,
242152,
},
["Presa Vitale di Faol"] = {
202982,
},
["Conversation: Poachers 03"] = {
202985,
},
["Conversation: Poachers 04"] = {
202986,
},
["Conversation: Poachers 05"] = {
202987,
},
["Conversation: Poachers 06"] = {
202988,
},
["Evocazione: Mo'arg"] = {
202989,
202994,
},
["Conversation: Poachers 07"] = {
202990,
},
["Conversation: Poachers 08"] = {
202991,
},
["Hippogryph Drop Dummy"] = {
202992,
},
["Cosmetic - Chains v2 (Left Hand --> Right Foot)"] = {
202993,
},
["Potere di Goldrinn"] = {
202996,
394046,
},
["Eradicazione Arcana"] = {
202998,
210025,
},
["BlizzCon 15: Eye Beam for Gary"] = {
202999,
},
["Zanna di Goldrinn"] = {
203001,
394047,
},
["Spirito di Goldrinn"] = {
203002,
204628,
},
["Mondo d'Oscurità"] = {
203007,
},
["Salvataggio Girino"] = {
203008,
203009,
},
["Boost 2.0 - SendEvent - Spawn Wave 2"] = {
203010,
},
["Separazione Arcana"] = {
203011,
210026,
},
["Boost 2.0 - SendEvent - Spawn Wave 3"] = {
203012,
},
["Boost 2.0 - SendEvent - Spawn Wave 4"] = {
203013,
},
["Boost 2.0 [Mage] - Final Challenge - Wave 2 - Start Conversation"] = {
203015,
},
["Boost 2.0 [Mage] - Final Challenge - Wave 3 - Start Conversation"] = {
203016,
},
["Boost 2.0 [Mage] - Final Challenge - Wave 4 - Start Conversation"] = {
203017,
},
["Tocco della Luna"] = {
203018,
213672,
},
["Seguace del Cielo Notturno"] = {
203019,
},
["Creazione Imp"] = {
203020,
},
["Colpo di Balista dei Sashj'tar"] = {
203021,
},
["Blade Dancer Spawn (B)"] = {
203022,
},
["Gemme Grezze"] = {
203023,
},
["Soffio Corrotto"] = {
203028,
204767,
228564,
228565,
228566,
232418,
},
["Liberazione di Margrave"] = {
203030,
},
["Reverse Cast Ride Seat 1 Custom"] = {
203031,
},
["Utilizzo Veicolo Personalizzato"] = {
203032,
},
["Teletrasporto: Terra"] = {
203039,
219089,
},
["Boost 2.0 - Imp Spawn Point Effect"] = {
203042,
},
["Stokalfr a Brandolf"] = {
203043,
},
["Terreno Infestato"] = {
203044,
203045,
203078,
203537,
204377,
204476,
221803,
221804,
},
["Ping Slaves for Escape"] = {
203047,
},
["Dardi d'Ombra"] = {
203049,
},
["Distruzione Frammenti"] = {
203051,
},
["Cianfrusaglie"] = {
203053,
1223513,
},
["Trappola d'Archeologia - Tauren Alto Monte"] = {
203082,
238528,
},
["Marchio di Ysondre"] = {
203083,
203102,
},
["Marchio di Emeriss"] = {
203084,
203125,
224625,
},
["Marchio di Taerar"] = {
203085,
203121,
224627,
},
["Marchio di Lethon"] = {
203086,
203124,
224626,
},
["Detonazione della Forza"] = {
203087,
},
["Boost 2.0 - General Aura"] = {
203089,
},
["Tiro a Espansione"] = {
203092,
},
["Despawn Personal Turrets"] = {
203093,
},
["Evocazione: Spirito Tauren Infuriato"] = {
203094,
238299,
},
["Trappola d'Archeologia - Alti Nobili"] = {
203098,
238530,
},
["Evocazione: Spirito Alto Nobile Infuriato"] = {
203099,
},
["Trappola d'Archeologia - Demoni"] = {
203100,
238531,
},
["Evocazione: Collezionista Drachilingua"] = {
203101,
},
["Beam to Summoning Stone"] = {
203103,
},
["Lancio Fiala"] = {
203104,
211994,
292446,
306959,
473642,
473644,
473647,
1224411,
1224412,
1224548,
1226530,
},
["Raggio Basso della Stazione di Faglia"] = {
203106,
},
["Fendente Cristallino"] = {
203107,
},
["Squartamento d'Ombra"] = {
203108,
203109,
228252,
270244,
430177,
},
["Incubo Dormiente"] = {
203110,
210034,
},
["Chieftain Spawn"] = {
203111,
},
["Larry Test Polymorph Morag Brute"] = {
203113,
281383,
},
["Turbinio Crepuscolare"] = {
203114,
203115,
},
["Trauma Sanguinario"] = {
203116,
},
["Limitare del Crepuscolo"] = {
203118,
203119,
},
["Bersaglio di Alto Profilo"] = {
203120,
260912,
},
["Chieftain Despawn"] = {
203122,
},
["Convo Aggro Line"] = {
203127,
},
["Precisione Magistrale"] = {
203129,
203132,
},
["Spara e Spera"] = {
203133,
203135,
466544,
466545,
466546,
469369,
1221299,
1225930,
},
["Convo Ability Callout 01"] = {
203134,
},
["Convo MC 01"] = {
203136,
},
["Convo MC 02"] = {
203137,
},
["Convo Death"] = {
203138,
},
["Aspirazione Fenditura"] = {
203146,
},
["Mana Instabile"] = {
203148,
203439,
214039,
214040,
214041,
214042,
214044,
220871,
220872,
220875,
227502,
474512,
1215904,
1223001,
1223002,
},
["Istinti Animali"] = {
203149,
204315,
232646,
},
["Raggio di Cristallo"] = {
203158,
},
["Frantumazione Condotto"] = {
203159,
1239141,
},
["Condotto di Cristallo"] = {
203162,
},
["Pipistrelli!"] = {
203163,
},
["Preso di mira!"] = {
203164,
445215,
},
["Evocazione: Cacciatori di Demoni"] = {
203165,
203167,
203169,
203170,
},
["Catena di Morte"] = {
203173,
203174,
203203,
},
["Soccombere"] = {
203175,
},
["Esplosione Accelerante"] = {
203176,
},
["Contraccolpi Potenti"] = {
203177,
},
["Cancel/Complete Scene - Margrave's Release"] = {
203181,
},
["Lacrima Vile"] = {
203186,
203189,
203202,
203217,
203661,
205131,
219061,
219269,
251203,
},
["Dardo d'Acquafredda"] = {
203200,
},
["Signore delle Selve"] = {
203205,
},
["Visione del Varco"] = {
203211,
203220,
203221,
203222,
203223,
},
["L'esca perfetta"] = {
203213,
203214,
},
["Aspirazione del Vuoto"] = {
203215,
203246,
206815,
215322,
1227310,
1247046,
1261763,
1265999,
1266000,
},
["Cosmetic - Earth Channel (ReadyUnarmed w/World effects)"] = {
203216,
},
["Imprigionato nel Ghiaccio"] = {
203218,
},
["Ferita Fresca"] = {
203224,
},
["Pelle di Drago"] = {
203225,
},
["Intolleranza"] = {
203227,
},
["Luce della Vedetta"] = {
203229,
},
["Giganti Saltellanti"] = {
203230,
},
["Reflect Generates Rage Proc Trigger"] = {
203231,
},
["Branco da Caccia"] = {
203235,
},
["Raccolta Carne"] = {
203236,
},
["Enraged Darkshard Spawn Visual"] = {
203237,
},
["Artigli Malvagi"] = {
203242,
},
["Imbollato al Limite"] = {
203251,
},
["Cronoframmenti"] = {
203254,
},
["Possesso Uovo"] = {
203255,
},
["Scudo Gigante"] = {
203257,
},
["Conversation - Dreadlord Fight"] = {
203262,
203265,
203417,
203420,
203421,
203422,
203424,
203444,
203446,
203488,
204489,
205514,
},
["Accelerante Infiammabile"] = {
203275,
203277,
203278,
453282,
453283,
},
["Pirocinesi"] = {
203283,
},
["On Accept: Testing the Waters"] = {
203287,
},
["Liberazione Babylischi"] = {
203293,
},
["Taglio Ampio"] = {
203294,
204052,
263583,
},
["Impatto Lancio Arpione"] = {
203299,
},
["Summon Jandvik Longboat"] = {
203305,
},
["Infested Breath - Grid Test Trigger"] = {
203307,
},
["Fosky Prende un Pesce"] = {
203308,
203309,
},
["Evocazione: Leproratto Vorace"] = {
203310,
},
["Guardiano della Luna"] = {
203314,
429520,
430581,
},
["Fuochi della Giustizia"] = {
203316,
209785,
},
["Crop Appears Poof"] = {
203322,
},
["Botta di Clava"] = {
203323,
275882,
},
["Vilspina"] = {
203330,
203331,
203335,
203338,
204075,
218146,
218311,
218322,
218335,
240107,
240109,
},
["Sfogo"] = {
203333,
249063,
256204,
334079,
339346,
342826,
343415,
344391,
364002,
364010,
364639,
364641,
365646,
422964,
422970,
},
["Grow And Taunt 1"] = {
203334,
},
["Congelamento Adamantino"] = {
203340,
},
["Afferra Raccolto Saltellante"] = {
203344,
},
["Jandvik Boat: End of Enter Spline"] = {
203345,
},
["Dummy Manafiend Interact"] = {
203347,
},
["Ruggito Irritante"] = {
203348,
1214656,
},
["Attack and Assail Combat Aura"] = {
203349,
},
["Remove Aura: Attack and Assail"] = {
203350,
},
["Control Panel FX"] = {
203351,
},
["Richiamo Fiamme d'Ombra"] = {
203352,
203353,
},
["Marchio del Guardiano"] = {
203363,
203390,
},
["Fango Infetto"] = {
203366,
},
["Evocazione: Matrona Suprema Malevola"] = {
203369,
},
["Individuazione Aura"] = {
203370,
},
["Afferra Albero"] = {
203371,
},
["Espulsione Ombre"] = {
203373,
205412,
215466,
215471,
215475,
223641,
223643,
243618,
317359,
},
["Seguace: Emmarel Guardiaombra"] = {
203376,
},
["Chen Holding Keg"] = {
203383,
},
["Immagine dell'Ombra"] = {
203384,
203385,
203514,
217208,
217209,
217468,
226085,
226089,
310662,
310762,
},
["Chen Holding a Staff"] = {
203386,
},
["Ingaggia Sigillo"] = {
203389,
},
["Resina Reattiva"] = {
203399,
203406,
203407,
409785,
410063,
410065,
468146,
468152,
},
["Furia dell'Aquila"] = {
203413,
203415,
214848,
},
["Cosmetic - Fel Meteor (KMS)"] = {
203425,
},
["Mamma Triplo Malto"] = {
203427,
},
["Alchimista Jung"] = {
203428,
},
["Ponshu"] = {
203430,
},
["Labirinti"] = {
203433,
203599,
},
["Choke Meryl"] = {
203440,
},
["Drog Pesante"] = {
203441,
203575,
},
["Latte di Mammut"] = {
203443,
},
["Manutenzione Portale"] = {
203448,
},
["Dardo Energizzato"] = {
203450,
},
["Drog Blu"] = {
203451,
},
["Corteccia Rinforzata"] = {
203453,
203454,
},
["Congealed Blood Trigger"] = {
203456,
},
["Mark Dispel"] = {
203458,
203461,
},
["Sete Eterna"] = {
203462,
},
["Volontà Infernale"] = {
203463,
},
["Spell Seeker Portal Area Trigger Summon"] = {
203464,
},
["Inseguimento Interminabile"] = {
203467,
},
["Barlume"] = {
203468,
354489,
354610,
},
["Congealed Blood Destruct Trigger"] = {
203469,
},
["Congealed Blood Destruct Effect"] = {
203471,
},
["Evocazione: Compagno di Bevute"] = {
203472,
},
["Meldir"] = {
203474,
},
["Chiave Raccolta"] = {
203475,
},
["Ash'alah Kill Credit"] = {
203476,
},
["Evocazione: Tyrande"] = {
203477,
},
["Evocazione: Chiave di Pietra"] = {
203481,
},
["Mission Control FX"] = {
203483,
},
["Drogzero"] = {
203491,
},
["Potenziamento Gigante del Mare"] = {
203492,
},
["Kill Credit: Primal Payback"] = {
203496,
},
["Fiasca di Drog"] = {
203501,
},
["Ping Communication Orb"] = {
203502,
203503,
},
["Evocazione: Aegira"] = {
203504,
},
["Impatto del Cambio"] = {
203506,
},
["Idromele della Tempesta Inacidito"] = {
203507,
},
["Idromele della Tempesta Delicato"] = {
203508,
},
["Idromele della Tempesta Piccante"] = {
203510,
},
["Frutta di Passaggio"] = {
203511,
},
["Protezioni Demoniache"] = {
203513,
278386,
320381,
320382,
1227146,
1227161,
1277736,
},
["Assaggio Idromele della Tempesta Piccante"] = {
203517,
},
["Assaggio Idromele della Tempesta Delicato"] = {
203521,
},
["Assaggio Idromele della Tempesta Inacidito"] = {
203522,
},
["Furia di Neltharion"] = {
203524,
203526,
214872,
1223268,
1223269,
},
["Riutilizzo Conversione del Giocattolo"] = {
203531,
203532,
},
["Brillantezza di Ghiaccio Nero"] = {
203533,
},
["Sfera dell'Incubo"] = {
203540,
},
["Esplosione Arcana Furiosa"] = {
203542,
},
["Disattiva"] = {
203543,
},
["Champions: Summon Vehicle (Survival Hunter)"] = {
203544,
},
["Champions: Summon Vehicle (Shaman)"] = {
203547,
},
["Schianto del Fiume"] = {
203548,
203549,
},
["Furia Cieca"] = {
203550,
},
["Preparato"] = {
203551,
203650,
},
["Cuore dello Sciame"] = {
203552,
203561,
203635,
203636,
203647,
204545,
364152,
364155,
},
["Crescita Concentrata"] = {
203553,
203554,
347621,
351236,
},
["Lame del Demone"] = {
203555,
203796,
290272,
},
["Maestro della Lama"] = {
203556,
213405,
389763,
},
["Denti Appuntiti"] = {
203566,
1236566,
1264774,
1264775,
},
["Scaglie del Custode della Terra"] = {
203567,
203568,
},
["Cosmetic - Frosty Circle (Small)"] = {
203570,
},
["Despawn Mana Focuser"] = {
203572,
},
["Mele Avvelenate"] = {
203573,
},
["Scaglie di Drago"] = {
203576,
203581,
},
["Mio Amato Compagno"] = {
203577,
},
["Champions: Summon Vehicle (Skyhorn Air)"] = {
203598,
},
["Balzo Grave"] = {
203600,
},
["Esplosione Immolante"] = {
203603,
203609,
},
["Credit - Speak to Meryl"] = {
203604,
},
["Recinzione"] = {
203605,
},
["Conversation - Formation Intro"] = {
203606,
204503,
},
["Cosmetic - Fel Explosion"] = {
203612,
240894,
},
["Bolle di Razzy"] = {
203614,
},
["Ombrofuoco Bruciante"] = {
203615,
},
["Evocazione: Dama S'theno"] = {
203616,
},
["Immolazione d'Ombrofuoco"] = {
203617,
},
["Energia Caotica"] = {
203618,
203619,
203622,
205048,
205049,
205050,
214829,
214831,
234107,
236482,
236551,
239339,
239340,
324989,
324990,
324991,
324998,
},
["Fendente Abile"] = {
203621,
},
["Primavera"] = {
203624,
428937,
},
["Esplosione di Scorie d'Ombra"] = {
203625,
203626,
},
["Shaman Puzzle Level 01 Complete"] = {
203627,
},
["Shaman Puzzle Level 02 Complete"] = {
203628,
},
["Shaman Puzzle Level 03 Complete"] = {
203629,
},
["Shaman Puzzle Level 04 Complete"] = {
203630,
},
["Shaman Puzzle Level 05 Complete"] = {
203631,
},
["Seguace: Dama S'theno"] = {
203633,
203663,
232628,
},
["Grido del Raptor"] = {
203638,
203640,
},
["Arcano"] = {
203642,
219834,
226028,
226029,
226030,
1239154,
},
["Anello con Sigillo d'Elementio da Nobile"] = {
203657,
},
["Champions: Summon Vehicle (Warrior)"] = {
203658,
},
["Start Interrogation Scene"] = {
203660,
},
["Esca per i Nobili Oscuri"] = {
203662,
},
["Brandelli"] = {
203666,
215920,
},
["Germoglio dell'Incubo"] = {
203667,
203672,
203686,
203687,
203690,
205278,
205945,
207681,
211497,
220938,
225699,
},
["Fido, Corri"] = {
203669,
218955,
},
["Forza Esplosiva"] = {
203670,
333791,
333792,
},
["Colpo di Clava"] = {
203671,
},
["Scorticatura Infernale"] = {
203673,
},
["Scena di Senegos"] = {
203674,
214276,
},
["Evocazione: Signore della Battaglia Gaardoun"] = {
203676,
203721,
},
["Potenziamento di Vilfuoco"] = {
203682,
},
["Toccato dal Vilfuoco"] = {
203683,
},
["Cosmetic - Shine Bright"] = {
203692,
},
["Lancio Lastra"] = {
203694,
203695,
},
["Bear Paws State"] = {
203696,
},
["Stringere Amicizie"] = {
203703,
203705,
336657,
},
["Horn State"] = {
203708,
},
["Dono della Selva"] = {
203709,
1262034,
},
["Uomo Razzo"] = {
203711,
},
["Level 01 Victory"] = {
203714,
},
["Level 02 Victory"] = {
203715,
},
["Level 03 Victory"] = {
203716,
},
["Level 04 Victory"] = {
203717,
},
["Level 05 Victory"] = {
203718,
},
["Aculei Demoniaci"] = {
203720,
203819,
321028,
391159,
},
["Enclave di Classe dei Cacciatori"] = {
203722,
},
["Evocazione: Guerriero Linguamorta"] = {
203725,
203726,
},
["Evocazione: Signore delle Scimmie"] = {
203730,
217302,
217304,
},
["Discesa del Maestro"] = {
203732,
203734,
},
["Ascesa del Maestro"] = {
203733,
203735,
},
["Sputo nel Bicchiere"] = {
203739,
},
["Benedizione di Aviana"] = {
203740,
203741,
},
["Anello con Smeraldo"] = {
203743,
203744,
},
["Spinta Delicata"] = {
203745,
},
["Maestria: Vilsangue"] = {
203747,
321299,
},
["Laccio Stretto"] = {
203748,
215094,
},
["Bottino del Cacciatore"] = {
203749,
},
["Dissoluzione Illusioni"] = {
203750,
203887,
217756,
230392,
},
["Bracconiere Superiore"] = {
203751,
},
["Furbizia del Cacciatore"] = {
203752,
},
["Condizioni di Ingaggio"] = {
203754,
265895,
265896,
265898,
},
["Aspetto del Signore del Cielo"] = {
203755,
203927,
},
["Alle Spalle"] = {
203756,
},
["Morso dell'Aquila"] = {
203757,
},
["Fiuto"] = {
203759,
266938,
391521,
391565,
},
["Rilevatore"] = {
203761,
230368,
248705,
276675,
298085,
307007,
309748,
333670,
339781,
351410,
442041,
},
["Reverse Cast Ride Jandvik Boat"] = {
203763,
},
["Utilizzo Barca di Jandvik"] = {
203764,
},
["Richiamo Spirito Profanato"] = {
203766,
207573,
},
["Spirito Profanato"] = {
203768,
203772,
},
["Viticci Profanati"] = {
203770,
},
["Eruzione Profanata"] = {
203771,
},
["Kill Credit: Attack and Assail"] = {
203773,
},
["Primo Vendicatore"] = {
203776,
327225,
},
["Eject Jandvik Cannon Passenger"] = {
203781,
},
["Ultimo Difensore"] = {
203791,
},
["Nell'Arena"] = {
203793,
301501,
340413,
},
["Frammento dell'Anima"] = {
203795,
204062,
204255,
204256,
216195,
219712,
219724,
219739,
219741,
356042,
421879,
421977,
422427,
1222385,
1223412,
1225208,
1231086,
1286765,
1286772,
1286774,
1286839,
1297886,
1309400,
},
["Indicatore di Grinfiartiglio"] = {
203807,
},
["Bandiera dell'Onore"] = {
203808,
203812,
203814,
},
["Corruzione del Sogno"] = {
203809,
204008,
204009,
204010,
204245,
205528,
},
["Sonnolenza"] = {
203810,
206006,
388053,
427044,
460879,
460881,
},
["Coniglio nel Cappello"] = {
203811,
203818,
239529,
239540,
239560,
239561,
},
["Scarica Corrotta"] = {
203817,
203827,
203828,
208355,
208362,
208363,
208385,
208386,
208387,
212124,
1310105,
},
["Anello con Diamante Nero Eterno"] = {
203820,
},
["Arrivo di Yalia"] = {
203821,
},
["Espulsione Boschetto"] = {
203822,
},
["Chrono Shard Spawn Visual"] = {
203823,
},
["Cappello di Akazamzarak"] = {
203826,
239526,
},
["Nessun Asso nella Manica"] = {
203830,
},
["Divisione Temporale"] = {
203833,
},
["Chrono Shard Pulse Visual"] = {
203835,
203878,
},
["Aspirazione Spirito"] = {
203837,
203839,
203840,
203888,
205474,
224438,
},
["Despawn Dummy"] = {
203841,
},
["Bandiera del Prestigio"] = {
203843,
203846,
203849,
},
["Bandiera d'Élite"] = {
203844,
203847,
203850,
},
["Bandiera della Stima"] = {
203845,
203848,
203852,
},
["Drago Fatato dell'Avventuriero"] = {
203853,
},
["Mai Fidarsi di un Mago"] = {
203857,
203863,
},
["Sforzi Congiunti"] = {
203860,
},
["Statuificazione"] = {
203862,
},
["Mongolfiera dei Pandaren"] = {
203866,
},
["Benedizione di Shaohao"] = {
203870,
},
["Valtrois Talking Head 01"] = {
203873,
},
["Seguace: Kayn Furiasolare"] = {
203874,
},
["Teletrasporto: Enclave dei Monaci"] = {
203876,
215788,
},
["Evocazione: Mongolfiera"] = {
203877,
},
["Scarica Scintilla"] = {
203879,
203880,
},
["Evocazione: Cronoframmento"] = {
203881,
},
["Esilio Temporale"] = {
203882,
203883,
203914,
203922,
203941,
215627,
},
["Cancel Cat Form"] = {
203885,
},
["Sensi Arcani"] = {
203886,
},
["Summon Jandvik Citizen 01"] = {
203889,
},
["Evocazione: Guardia dei Sotterranei"] = {
203892,
},
["Artigliata Laterale"] = {
203898,
294335,
},
["Summon Jandvik Citizen 02"] = {
203899,
},
["Summon Jandvik Citizen 03"] = {
203900,
},
["Summon Jandvik Citizen 04"] = {
203901,
},
["Summon Jandvik Citizen 05"] = {
203902,
},
["Summon Jandvik Citizen 06"] = {
203903,
},
["Summon Jandvik Citizen 07"] = {
203904,
},
["Summon Jandvik Citizen 08"] = {
203905,
},
["Summon Jandvik Citizen 09"] = {
203906,
},
["Summon Jandvik Citizen 10"] = {
203907,
},
["Summon Jandvik Citizen Master"] = {
203908,
},
["Scudo ed Elmo"] = {
203910,
},
["Teletrasporto: Arena"] = {
203911,
325949,
325950,
334133,
334134,
351893,
357627,
},
["Prototipo F"] = {
203912,
383668,
},
["Prototipo D"] = {
203913,
},
["Arpione Facile"] = {
203915,
},
["Penalità di Grinfiartiglio"] = {
203919,
},
["Jump to Arms Scenario"] = {
203920,
203921,
},
["Ottenimento Abilità"] = {
203925,
210093,
210105,
210453,
210467,
210485,
210489,
210499,
210502,
},
["Lens Spawn Spell"] = {
203926,
},
["Svolta"] = {
203928,
215012,
452007,
},
["Summon Jandvik Warrior 01"] = {
203929,
},
["Summon Jandvik Warrior 02"] = {
203930,
},
["Summon Jandvik Warrior 03"] = {
203931,
},
["Summon Jandvik Warrior 04"] = {
203932,
},
["Summon Jandvik Warrior 05"] = {
203933,
},
["Summon Jandvik Warrior Master"] = {
203934,
},
["Perduto nel Tempo"] = {
203935,
1246797,
},
["Summon Jandvik Warrior 06"] = {
203936,
},
["Summon Jandvik Warrior 07"] = {
203937,
},
["Summon Jandvik Warrior 08"] = {
203938,
},
["Summon Jandvik Warrior 09"] = {
203939,
},
["Summon Jandvik Warrior 10"] = {
203940,
},
["Ripristino Totale della Salute"] = {
203942,
203943,
},
["Rimozione Camuffamento"] = {
203944,
339125,
392120,
},
["Rami"] = {
203953,
203958,
213709,
},
["Affondo Frantumaterra"] = {
203956,
278720,
},
["Nascosto in Bella Vista"] = {
203959,
},
["Valtrois Talking Head 02"] = {
203960,
},
["Guardiano Galattico"] = {
203964,
213708,
},
["Vincolo dell'Incubo"] = {
203966,
203969,
},
["Accensione Pira di Throndyr"] = {
203967,
},
["Schiacciamento Selvaggio"] = {
203968,
203971,
},
["Custom AI"] = {
203970,
208726,
208740,
211407,
211492,
},
["Valtrois Talking Head 03"] = {
203973,
},
["Revert Travel Form"] = {
203979,
},
["Frammenti dell'Anima"] = {
203981,
210788,
1245577,
1245584,
},
["See Thisalee"] = {
203984,
},
["Teletrasporto: dalla Nave della Legione"] = {
203985,
},
["Teletrasporto: alla Nave della Legione"] = {
203986,
},
["Abandon Call of the Wilds"] = {
203987,
},
["Polvere Magica"] = {
203988,
},
["Despawn Library Portal"] = {
203990,
},
["Cosmetic Phase Aura"] = {
203991,
204519,
204535,
},
["Lancio Cristalli di Scheggianera"] = {
203993,
},
["Lancio Luppoli"] = {
203994,
204392,
},
["Lancio Sinfito"] = {
203995,
},
["Idromele della Tempesta Perfetto"] = {
203997,
},
["Seguace: Chen Triplo Malto"] = {
203998,
},
["Lancio Sacca"] = {
203999,
},
["HMC TEST - KURT"] = {
204000,
},
["Outro Conversation"] = {
204007,
204164,
204169,
204174,
204183,
204672,
204674,
204676,
204998,
205008,
205068,
205530,
205861,
206321,
206326,
206327,
206438,
206502,
206512,
206520,
206523,
206524,
206584,
206694,
206695,
206696,
206708,
206752,
207016,
207020,
207022,
207023,
207027,
207032,
207213,
207486,
208252,
208256,
208260,
208262,
208264,
208266,
208268,
208304,
208306,
208318,
208442,
208450,
208458,
208485,
208503,
208604,
208633,
208712,
208747,
208751,
208756,
208788,
208812,
208975,
208977,
209052,
209054,
209075,
209078,
209144,
209266,
209306,
209328,
209398,
209551,
209589,
209711,
209738,
209751,
209760,
209762,
209766,
209771,
209773,
209775,
209777,
209900,
209924,
210193,
210408,
210442,
210564,
210629,
210710,
210870,
211324,
211352,
211356,
211359,
211361,
211365,
211374,
211597,
211606,
211609,
211622,
211652,
211909,
212239,
212348,
212349,
212350,
212351,
212419,
212447,
213068,
213070,
213072,
213074,
213347,
213927,
213929,
214389,
214982,
214984,
215341,
215361,
215372,
215474,
215611,
215613,
215615,
215617,
215677,
215831,
215897,
215959,
215990,
216051,
216053,
216063,
216084,
216104,
216147,
216742,
217418,
217419,
217420,
217422,
217423,
218038,
218039,
218040,
218041,
218042,
218043,
218051,
218053,
218054,
218055,
218056,
218057,
218058,
218059,
218060,
218061,
218062,
218063,
218064,
218065,
218970,
218971,
218972,
218973,
218974,
218975,
219851,
220797,
220801,
220805,
220808,
220810,
220812,
220815,
220819,
220821,
220823,
220825,
220827,
220829,
220832,
220834,
220838,
220859,
220864,
220867,
221108,
221109,
221110,
221111,
221112,
221650,
221851,
221853,
221855,
221871,
221880,
221889,
221893,
221895,
222264,
222498,
222699,
222704,
222710,
222720,
222722,
222724,
222731,
222734,
222737,
222740,
222743,
222747,
222751,
222756,
222758,
222768,
222821,
222941,
223074,
223075,
223140,
223294,
223320,
223351,
223368,
223502,
223681,
223860,
223878,
223880,
223882,
223885,
223889,
223891,
223907,
223910,
224494,
226487,
226983,
229049,
229070,
229089,
229365,
229474,
229483,
229669,
229673,
229883,
229892,
229897,
229910,
230020,
230132,
230133,
230134,
230135,
230136,
230157,
230281,
230282,
230321,
230409,
230429,
230430,
230486,
230495,
230857,
230879,
230897,
230939,
231223,
231369,
231370,
231479,
231480,
231481,
231482,
231483,
231484,
231485,
231486,
231714,
231743,
231887,
231888,
232035,
232065,
232289,
232334,
232411,
232422,
232622,
232969,
233142,
233145,
233826,
233890,
234117,
234120,
234466,
234468,
234469,
234474,
234485,
234487,
234605,
234699,
234709,
234962,
234964,
234983,
234984,
234992,
235001,
235067,
235094,
235146,
235148,
235184,
235238,
235282,
235291,
235441,
235482,
235547,
235594,
235633,
235635,
235637,
235644,
235670,
235672,
235718,
235772,
235867,
236081,
236087,
236088,
236089,
236093,
236094,
236095,
236101,
236102,
236103,
236104,
236105,
236260,
236268,
236271,
236332,
236534,
236579,
236581,
236760,
237225,
237335,
237557,
237695,
237701,
237718,
237878,
238249,
239027,
239029,
239035,
239067,
239333,
239348,
239802,
239840,
239845,
239849,
239851,
239854,
239858,
239862,
239865,
239867,
239870,
239873,
239890,
239895,
240283,
240321,
240408,
240491,
240589,
240613,
240616,
240618,
240620,
240715,
240723,
240757,
241031,
241038,
241052,
241053,
241071,
241074,
241079,
241085,
241127,
242096,
245643,
245897,
249021,
251017,
251425,
251427,
251429,
251431,
251433,
251435,
251437,
251439,
251441,
253016,
257081,
258895,
258937,
259119,
263493,
263531,
263805,
263880,
263890,
264044,
264183,
264843,
267131,
267285,
267393,
267439,
267506,
269189,
269210,
269212,
270247,
270254,
270256,
270941,
270942,
270945,
270946,
270950,
270951,
271061,
271064,
271066,
271152,
271154,
271156,
271158,
271160,
271162,
272161,
272162,
272163,
273160,
273165,
273188,
273206,
273208,
273211,
273213,
273400,
273410,
273426,
273576,
273580,
273639,
273793,
273802,
273966,
274029,
274037,
274423,
274953,
274967,
275088,
275115,
275286,
275290,
275627,
275645,
276270,
276273,
276285,
276287,
277642,
281347,
306967,
306994,
306999,
324712,
326852,
326861,
327538,
327970,
327972,
328811,
329057,
329180,
329357,
329899,
330950,
331361,
331374,
331467,
331626,
332139,
332220,
332349,
332589,
333823,
334426,
335667,
336019,
},
["Ruggiti Gutturali"] = {
204012,
},
["Benedizione della Salvezza"] = {
204013,
204015,
},
["King Mrgl Mrgl Intro Convo"] = {
204014,
204671,
},
["Osserva Pesce"] = {
204016,
},
["King Mrgl Mrgl Outro Convo"] = {
204017,
204678,
},
["Benedizione della Protezione Magica"] = {
204018,
},
["Martello Benedetto"] = {
204019,
204301,
229976,
250711,
250712,
250713,
250714,
264086,
264089,
290490,
332894,
332895,
343031,
343032,
343035,
343036,
343039,
343044,
362914,
362915,
397660,
397661,
397662,
397663,
397664,
397665,
420091,
420092,
},
["Marchiatura Ardente"] = {
204021,
204022,
207744,
207771,
209245,
209247,
320962,
343010,
},
["Giudizio del Crociato"] = {
204023,
343113,
419876,
},
["Summon Test Vehicle"] = {
204026,
},
["Evocazione: Alce"] = {
204027,
},
["In Astinenza"] = {
204029,
},
["Bomba Oculare"] = {
204032,
204039,
204118,
204121,
204123,
},
["Farmer Vehicle: Maintain"] = {
204033,
204047,
204049,
},
["Farmer Vehicle: Summon"] = {
204034,
204037,
},
["_JKL - push action set to player"] = {
204038,
},
["Fiamma Persistente"] = {
204050,
},
["Terreno Consacrato"] = {
204054,
268918,
268923,
343095,
343096,
343097,
400643,
402254,
403724,
414554,
414555,
419277,
419280,
419281,
436980,
},
["Trigger Brandolf Comment"] = {
204055,
},
["Tremolio Spettrale"] = {
204063,
204064,
1270630,
},
["Potenziamento Spuntone dell'Anima"] = {
204072,
},
["Protettore Virtuoso"] = {
204074,
},
["Reward Chest FX"] = {
204076,
},
["Difesa Finale"] = {
204077,
204079,
271411,
278804,
326329,
406984,
},
["Mortegelida"] = {
204080,
204085,
233395,
},
["Sulle Tracce"] = {
204081,
327514,
},
["Potenziamento Pietra dell'Anima"] = {
204091,
},
["Vincolato nell'Ombra"] = {
204093,
},
["Ombre di Taerar"] = {
204100,
204109,
204110,
},
["Galarthus and NB Ping"] = {
204102,
},
["Spazzata Infiammata"] = {
204114,
},
["Esplosivi Attaccati"] = {
204120,
},
["Tortura d'Ombra"] = {
204125,
},
["Evocazione: Esca"] = {
204126,
373811,
},
["Dungeon Tank Healing"] = {
204127,
},
["aedm2"] = {
204128,
},
["Predatore della Tundra"] = {
204132,
279941,
279942,
},
["Conversation - Thoradin Torture"] = {
204134,
},
["Centro Ghiacciato"] = {
204135,
232520,
},
["Apparizione Verme"] = {
204137,
222450,
262474,
262475,
},
["Scudo di Mana Potenziato"] = {
204138,
},
["Cavaliere dei Templari"] = {
204139,
},
["Scudo degli Occhi"] = {
204140,
},
["Fiamme del Vincolo"] = {
204142,
204144,
},
["Macchina Assassina"] = {
204143,
},
["Custom AI Disable"] = {
204145,
},
["Piccolo Winston"] = {
204148,
},
["Egida di Luce"] = {
204150,
204335,
215995,
216109,
227558,
237379,
237384,
241186,
243393,
243598,
244085,
248691,
248850,
252725,
353367,
358934,
},
["Evocazione: Slifna"] = {
204152,
},
["Spotlight (Blue - World)"] = {
204158,
},
["Serie Gelida"] = {
204160,
204165,
204167,
204199,
305392,
426666,
427272,
},
["Piazzamento Esca"] = {
204162,
},
["Lupo da Guerra Prestigioso"] = {
204166,
},
["Preso"] = {
204171,
},
["Potenziamento Valtrois"] = {
204176,
204178,
},
["Nutrimento Valtrois"] = {
204182,
204184,
},
["Valtrois Hunger State"] = {
204185,
},
["Provocazione Esca"] = {
204186,
},
["Protettore Selvatico"] = {
204190,
204205,
204358,
},
["Evocazione: Trappola Runica"] = {
204192,
227722,
229048,
},
["Epurazione dal Male"] = {
204197,
204213,
451738,
451740,
1250218,
1307439,
1307452,
1307453,
1307454,
1320475,
},
["Distruzione Balista"] = {
204214,
},
["Ombre Opprimenti"] = {
204215,
251031,
307312,
307314,
307316,
307317,
307318,
307319,
391235,
449332,
449335,
449685,
453869,
453870,
472568,
},
["Alle Spalle!"] = {
204216,
},
["Marchio dei Ventolesto"] = {
204219,
},
["Frenesia Idrofoba"] = {
204222,
204223,
322930,
322931,
323640,
323641,
},
["Rabbia di Sargeras"] = {
204225,
207417,
257869,
},
["Lama Insanguinata"] = {
204227,
214967,
241093,
260401,
458753,
460499,
460500,
},
["Odore di Naralex"] = {
204228,
},
["Attivazione Porta"] = {
204229,
},
["Accampamento di Naralex"] = {
204230,
},
["Inseguimento del Profumo"] = {
204231,
204233,
204234,
},
["Evocazione: Anguilla Rok'nash"] = {
204232,
204244,
},
["Occhio del Tormento"] = {
204243,
234428,
240548,
},
["Paura Tormentatrice"] = {
204246,
},
["Event - Spawn Portals"] = {
204249,
},
["Cancel Following the Scent"] = {
204250,
},
["Sonno Galleggiante"] = {
204253,
},
["Rimozione Cloni"] = {
204259,
345758,
},
["Forza Lucente"] = {
204263,
},
["Eye On the Prize: Taking Power 02"] = {
204265,
},
["Maestria Vudù"] = {
204268,
},
["Acque Increspate"] = {
204269,
204281,
},
["World - Send General Trigger 1 To Self - 120s - 50% fail - Spawn"] = {
204272,
233476,
233477,
233478,
233479,
},
["Saluto ai Cloni"] = {
204274,
},
["Proiettore Difensivo"] = {
204278,
},
["Evocazione: Portali"] = {
204279,
},
["Cannone Tesla"] = {
204280,
230372,
},
["Trappola Oscura"] = {
204282,
},
["Frammento Rotto"] = {
204284,
},
["LOS Blocker"] = {
204289,
204291,
209972,
209974,
},
["Frammenti Cristallini"] = {
204292,
204306,
204509,
209696,
209958,
},
["Serpent Queen Spawn Conversation"] = {
204299,
},
["Conversation - Tomb Intro"] = {
204318,
},
["Totem del Controassalto"] = {
204331,
208990,
208997,
},
["Borsata"] = {
204334,
},
["Morso Furibondo"] = {
204339,
},
["Merenda di Har'kess"] = {
204340,
},
["Frostbolt (Sarah test missile)"] = {
204342,
},
["Conversation: Valtrois and Leylines (\"Feeding Shal'Aran\")"] = {
204346,
},
["Conversation: Quest Accept (\"Feeding Shal'Aran\")"] = {
204347,
},
["Lupo Tonante"] = {
204352,
204354,
},
["Cancel Auras"] = {
204353,
285043,
298313,
298315,
305604,
330759,
347989,
},
["Completamento Obiettivo"] = {
204355,
},
["Cosmetic - Big Shadow Explosion"] = {
204356,
},
["Cosmetic - Soulgorged"] = {
204360,
},
["Conversation - Tomb Corruption"] = {
204363,
},
["Conversation - Miniboss Emerges"] = {
204364,
},
["Capoclan"] = {
204365,
},
["Prigionieri di Pietragrigia"] = {
204367,
204368,
207243,
207245,
},
["Furto dei Mordiroccia"] = {
204369,
204370,
},
["Richiamo dello Scorpide"] = {
204371,
204372,
210080,
210172,
},
["Legame Arcano"] = {
204373,
204378,
204529,
204531,
211659,
214966,
214977,
470216,
},
["Bottino dei Vincolapietra"] = {
204374,
204375,
},
["Coda di Scorpide"] = {
204376,
209787,
209791,
441604,
441607,
},
["Frammenti Acidi"] = {
204381,
214651,
214652,
214654,
214657,
214718,
},
["Sintonia Elementale"] = {
204385,
1263288,
},
["Affinità Acquatica"] = {
204388,
},
["Fuoco e Gelo"] = {
204389,
204391,
247526,
382886,
},
["Cosmetic - Miniboss Reveal"] = {
204394,
},
["Controllo di Lava"] = {
204395,
236746,
},
["Evocazione: Barca di Chen"] = {
204396,
},
["Furia Terrestre"] = {
204398,
204399,
427508,
427509,
},
["Teletrasporto: Distilleria di Aegira"] = {
204401,
},
["Tempeste Mobili"] = {
204403,
},
["Chen Holding Sack"] = {
204404,
},
["Vilmacchinazioni: Vortice di Anime"] = {
204405,
227056,
},
["Lazo Fulminante"] = {
204437,
305483,
305484,
305485,
371792,
},
["Aegira Talking Head 1"] = {
204438,
},
["Chen Talking Head 2"] = {
204439,
},
["Movimento di Fase"] = {
204441,
204442,
},
["Squarcio Fulminante"] = {
204443,
204444,
},
["Pozza Sacra"] = {
204445,
},
["Esoscheletro di Chitina"] = {
204448,
204975,
206947,
},
["Portale di Akazamzarak"] = {
204454,
},
["Launch Champion's Return"] = {
204458,
},
["Vulnerabilità dell'Esoscheletro"] = {
204459,
},
["Putrefazione Instabile"] = {
204463,
204470,
204777,
239790,
},
["Tiro della Piaga Melmosa"] = {
204464,
},
["Prova Cappello da Safari"] = {
204467,
},
["Spruzzo della Piaga"] = {
204469,
204478,
},
["Oscurità Congelante"] = {
204472,
204479,
},
["Interruzione Evocatore"] = {
204474,
},
["Risucchio Globo"] = {
204487,
},
["Furia del Vento Nebbiosa"] = {
204495,
204496,
204505,
},
["Scudo dell'Incubo"] = {
204511,
},
["Sigillo della Fiamma"] = {
204513,
204596,
204598,
208710,
228973,
320794,
389787,
389810,
425672,
427950,
427951,
427952,
430644,
430645,
430646,
430647,
430648,
1230657,
1230658,
},
["Volontà di Azshara"] = {
204515,
},
["Esaurimento d'Anima"] = {
204517,
242037,
348434,
348978,
348983,
355376,
358164,
1300235,
1300516,
},
["Formazione dell'Ordine dei Druidi"] = {
204538,
},
["Sguardo Epurativo"] = {
204539,
220640,
},
["Confluenza della Natura"] = {
204541,
204542,
},
["Assign Druid Spell Bar"] = {
204543,
},
["Seguace: Mog'dorg il Corrugato"] = {
204547,
},
["Seguace: Akazamzarak il Grande"] = {
204570,
},
["Creazione Trappola Runica"] = {
204575,
},
["Arpione dei Naga"] = {
204579,
204580,
204586,
204587,
},
["Tridente dei Naga Impalato"] = {
204589,
},
["Schegge Crepitanti"] = {
204592,
204602,
204603,
204609,
204692,
217611,
},
["Ascia dei Vrykul Impalata"] = {
204594,
},
["Conversation - Madness Conversation"] = {
204595,
},
["Ping Apothecary Curseheart"] = {
204600,
},
["Scudo di Khadgar"] = {
204601,
},
["Fel Prison Summon Trigger"] = {
204606,
},
["Fonte di Presa Mortale"] = {
204610,
},
["Presa della Morte Fittizia"] = {
204612,
204615,
204620,
},
["Fel Prison Instakill"] = {
204618,
},
["Acrobata"] = {
204624,
204626,
221171,
},
["Ping Captured Vrykul Aura"] = {
204634,
},
["Ping Captured Vrykul"] = {
204639,
},
["Baluardo Superiore"] = {
204640,
},
["Embedded Artifact Visual on Corpse"] = {
204641,
},
["Baluardo Minore"] = {
204648,
375995,
375996,
1239002,
},
["Avventato"] = {
204653,
306375,
309895,
309896,
309897,
309898,
458580,
458592,
},
["Equilibrato"] = {
204654,
},
["Addio Totem Runico"] = {
204662,
},
["Volo dei Totem Runico"] = {
204663,
},
["Rimozione Volo dei Totem Runico"] = {
204664,
},
["Naga Intro Convo"] = {
204679,
},
["Recupero della Natura"] = {
204680,
267277,
},
["Naga Outro Convo"] = {
204681,
},
["Sussurro Oscuro"] = {
204683,
},
["Launch Mission Complete"] = {
204687,
204826,
},
["Infuso di Fuoco"] = {
204690,
409175,
409185,
410671,
},
["Richiamo della Pietra"] = {
204693,
319733,
319734,
},
["Sciame di Scorpidi"] = {
204697,
204698,
},
["Evocazione: Galar'thus per Micro"] = {
204699,
},
["Evocazione: PNG"] = {
204701,
209283,
210441,
210620,
212664,
217285,
316409,
339110,
340044,
},
["Gancio Arrugginito"] = {
204702,
},
["Blocco di Ghiaccio 1,5"] = {
204704,
},
["Warrior Vehicle: Maintain"] = {
204705,
},
["Champion Vehicle: Teleport"] = {
204706,
211273,
},
["Vortice Ciclonico"] = {
204713,
204851,
204854,
247049,
247051,
},
["Dwarf Female Carrying Sack"] = {
204716,
},
["Aerial"] = {
204720,
},
["Dummy Ping"] = {
204721,
258849,
263451,
},
["Terrore Debilitante"] = {
204729,
204731,
},
["Chitina Instabile"] = {
204733,
210165,
},
["Freccia della Fenice"] = {
204734,
204850,
247048,
},
["Chitina Tossica"] = {
204742,
204744,
204748,
204751,
},
["Boss Reveal Scene: Arms Warrior"] = {
204743,
},
["Cancel/Complete Scene - Arms Warrior Boss Reveal"] = {
204746,
},
["Posizionamento Stendardo di Jandvik"] = {
204753,
204803,
204804,
204805,
204806,
204807,
205732,
},
["Allow Rot Cast"] = {
204755,
},
["Permanent Feign Death (NO Stun, Untrackable, Immune) var2"] = {
204758,
},
["Maledizione di Elune"] = {
204764,
},
["Acquisizione Lama"] = {
204771,
206357,
206360,
},
["Maelstrom Fly In Intro Scene"] = {
204772,
},
["Affogamento"] = {
204773,
204774,
303200,
1295664,
1295665,
1295666,
1295667,
1295668,
},
["Remove Self"] = {
204776,
},
["Alla Deriva"] = {
204779,
1217321,
1217616,
1217623,
1313487,
},
["Portale: Maelstrom con Mylra"] = {
204780,
210079,
},
["Abandon Quest - Warrior Order Formation"] = {
204781,
205548,
},
["Abandon Quest - Prot Warrior"] = {
204782,
204783,
},
["Abandon Quest - Fury Warrior"] = {
204784,
204785,
},
["Abandon Quest - Shadow Priest"] = {
204786,
204787,
},
["Abandon Quest - Survival Hunter"] = {
204788,
204789,
},
["Maledizione delle Nebbie"] = {
204795,
204802,
},
["Summon Test Burd DNT"] = {
204812,
},
["Warm Up Ulthalesh Scenario"] = {
204816,
},
["Cancel Fade to Black"] = {
204818,
},
["Ulthalesh"] = {
204819,
},
["Ride Sea Giant Vehicle"] = {
204821,
},
["Reverse Cast Ride Sea Giant Vehicle"] = {
204823,
},
["Evocazione: Veicolo dei Giganti del Mare"] = {
204824,
},
["Vilmelma"] = {
204828,
204829,
204840,
209020,
209021,
209139,
236359,
},
["Evocazione: Remulos"] = {
204836,
205654,
205709,
},
["AI Cast"] = {
204838,
216206,
216219,
216222,
216405,
221256,
223321,
223450,
224157,
224358,
234122,
236735,
236736,
236738,
245758,
245892,
248161,
249811,
251360,
259573,
277683,
281464,
286075,
291551,
292582,
292957,
298071,
310053,
311257,
311258,
311259,
315621,
315632,
317527,
319372,
329358,
334306,
339418,
341334,
343959,
344099,
344628,
},
["Maelstrom Turbinante"] = {
204839,
205318,
},
["Vilfusione"] = {
204845,
204846,
204847,
228665,
228666,
228667,
239172,
239178,
240249,
240363,
240364,
241556,
241557,
250907,
},
["Radici del Risveglio"] = {
204852,
},
["Teletrasporto: Rivocurvo"] = {
204855,
},
["Melma Potenziata"] = {
204856,
},
["Portale di Risstyn"] = {
204857,
231030,
},
["Evocazione: Portale di Risstyn"] = {
204858,
},
["Evocazione: Risstyn"] = {
204860,
},
["Ping Risstyn - Exit Portal"] = {
204861,
},
["Ruggito della Madre"] = {
204866,
204869,
204907,
204908,
},
["Attivazione Protezione Arcana"] = {
204867,
},
["Perimetro del Miciogufo"] = {
204871,
211795,
},
["Paura del Miciogufo"] = {
204872,
},
["Pelle Congelata"] = {
204875,
},
["Evocazione: Scagliabile"] = {
204882,
},
["Unione Pagine"] = {
204888,
},
["Arcane Ward Visual"] = {
204889,
},
["Unione Capitoli"] = {
204890,
},
["Cosmetic - Shadow Wall Flame"] = {
204891,
},
["Filone Principale"] = {
204893,
204924,
204931,
},
["Trasformazione Insetti"] = {
204894,
220976,
},
["Taglio d'Anima"] = {
204895,
},
["Lama della Morte Apocalittica"] = {
204897,
},
["Champions: Summon Vehicle (Miner)"] = {
204900,
227017,
},
["Lacerazione d'Anima"] = {
204909,
217996,
},
["Lancio Bile"] = {
204913,
},
["Punitore Divino"] = {
204914,
216762,
},
["Evocazione: Inseguitore della Morte Fetido"] = {
204915,
},
["Sashj'tar Brainsucker Ping"] = {
204916,
},
["Mining Trap - Enormous Leystone Seam"] = {
204918,
},
["Portata del Vendicatore"] = {
204920,
},
["Benedizione del Serafino"] = {
204927,
205069,
210532,
213646,
225057,
225120,
248878,
290788,
290789,
},
["Veleno del Cobra"] = {
204928,
204937,
},
["Legge e Ordine"] = {
204934,
},
["Furia Arcana"] = {
204935,
212004,
304180,
389686,
},
["Marchio del Terrore"] = {
204936,
257024,
257026,
265879,
265880,
},
["Evocazione: Naralex"] = {
204938,
205869,
219470,
},
["Marchio del Maledetto"] = {
204943,
204944,
},
["Venti del Fato"] = {
204945,
214284,
335902,
335903,
335904,
384352,
466772,
469270,
},
["Aura del Bosco dei Sogni"] = {
204949,
},
["Evocazione: Bestia dell'Ombra"] = {
204965,
204966,
},
["Morso Uncinato"] = {
204967,
},
["Barbigli Emorragici"] = {
204968,
},
["Sea Giant Cannon Shot"] = {
204977,
},
["Sea Giant Cannon Shot Impact"] = {
204978,
},
["Giurisdizione"] = {
204979,
204980,
402971,
},
["Mining Trap - Massive Leystone Deposit"] = {
204981,
},
["Cosmetic - Oozeling"] = {
204985,
},
["Frantumazione di Ghiaccio"] = {
204989,
},
["Apertura Cassa dei Sashj'tar"] = {
204992,
},
["Bonanza"] = {
204993,
204994,
},
["Tempesta di Tuoni"] = {
205002,
266009,
266012,
266019,
266021,
266053,
266054,
266055,
},
["Urto Devastamondi"] = {
205006,
205303,
},
["Trappola di Estrazione - Affioramento di Fagliaroccia"] = {
205009,
},
["Die Over 3 Seconds"] = {
205012,
},
["Teletrasporto: Boscovespro"] = {
205013,
296251,
},
["Pugno sul Muro"] = {
205017,
},
["Corruttore Infestato"] = {
205018,
},
["_JKL - Multiple Resource Type"] = {
205019,
},
["Elmion Arcano"] = {
205022,
210126,
},
["Inverno Solitario"] = {
205024,
},
["Ghiacciaossa"] = {
205027,
205766,
1308659,
},
["Bruciatura Controllata"] = {
205033,
280450,
421971,
421972,
421973,
422091,
424719,
},
["Protezione di Ghiaccio"] = {
205036,
},
["Bufera Artica"] = {
205038,
},
["Erosione"] = {
205039,
210134,
210154,
215702,
381570,
},
["Pietra del Portale per Dalaran"] = {
205040,
},
["Mente Infestata"] = {
205043,
225943,
},
["Cosmetic Empowering Aura"] = {
205052,
},
["Nucleo del Distruttore Sulfureo"] = {
205053,
206528,
206529,
206530,
206531,
206532,
206533,
206534,
206535,
206536,
206537,
206538,
206539,
206540,
206541,
},
["Potere Nascosto"] = {
205057,
216864,
},
["Trappola di Estrazione - Nucleo del Distruttore Sulfureo"] = {
205060,
},
["Collare della Dominazione"] = {
205061,
},
["Cambio Fazione Alleanza"] = {
205062,
},
["Cambio Fazione Orda"] = {
205063,
},
["Torrente del Vuoto"] = {
205065,
214860,
263165,
289577,
304969,
305036,
307863,
307866,
317581,
317582,
317583,
1214665,
1214714,
1215010,
1215786,
1270344,
},
["Diffusione Infestazione"] = {
205070,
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
["Terrore del Vuoto"] = {
205084,
},
["Fuoco Infernale Fiammeggiante"] = {
205088,
205089,
205258,
205259,
206881,
206882,
218624,
218625,
233160,
233161,
1246804,
1246805,
1297071,
1297074,
},
["Vilcecità"] = {
205097,
},
["Down to Azsuna: Unlearned Taxi Dalaran --> Azsuna - Alliance"] = {
205098,
},
["Down to Azsuna: Zone Title Client-Side Scene"] = {
205104,
},
["Plasmalame"] = {
205106,
},
["Assalto Famelico"] = {
205107,
205108,
},
["Essenza Risucchiata"] = {
205110,
1228086,
},
["Turbine Distruttivo"] = {
205115,
205116,
226386,
226389,
232208,
232211,
},
["Evocazione: Guida del Cacciatore"] = {
205137,
},
["Trappola di Erbalismo - Fiorvolpe Rigoglioso"] = {
205139,
},
["Mano Pesante di Archavon"] = {
205144,
},
["Fermentazione Misteriosa"] = {
205147,
243943,
},
["Entropia Inversa"] = {
205148,
266030,
},
["Force Equip"] = {
205152,
208779,
211764,
214715,
},
["Squartaelfi Contro Edificio"] = {
205153,
},
["Meccamatrice di Stampa"] = {
205154,
209646,
},
["Fanghiglia Verde"] = {
205156,
},
["Urlo d'Ispirazione"] = {
205163,
},
["Raggio di Vilpianta"] = {
205166,
},
["TEST Sea Giant Cannon Scatter Shot"] = {
205167,
},
["TEST Sea Giant Cannon Scatter Shot Controller"] = {
205168,
},
["Camminata Personalizzata Ettin"] = {
205174,
},
["Cespuglio di Fiorvolpe"] = {
205177,
},
["Effige dell'Anima"] = {
205178,
205247,
205260,
205277,
},
["Singolarità Fantasma"] = {
205179,
205246,
205276,
},
["Evocazione: Lumenero"] = {
205180,
334183,
387278,
},
["Down to Azsuna: Teleport at End of Client-Side Scene"] = {
205182,
},
["Fiammata Ruggente"] = {
205184,
372476,
372487,
372490,
429360,
1244310,
},
["Rivolta"] = {
205186,
205197,
},
["Morso del Terrore"] = {
205196,
271971,
1213251,
1213884,
},
["Penalità della Morte"] = {
205201,
348619,
403607,
403608,
},
["Down to Azsuna: Unlearned Taxi Dalaran --> Azsuna - Horde"] = {
205203,
},
["Down to Azsuna: Summon Khadgar in Raven Form"] = {
205204,
},
["Down to Azsuna: Naga Invasion Client-Side Scene"] = {
205206,
},
["Gelo della Tomba"] = {
205209,
},
["Secret Door Channel - Staellis Left"] = {
205210,
},
["Secret Door Channel - Lady V Mid"] = {
205211,
},
["Secret Door Channel - Lord E Right"] = {
205212,
},
["Globulo Potenziato"] = {
205213,
},
["Empowered Globule Missile"] = {
205214,
},
["Empowered Globule Missile 02"] = {
205215,
},
["Empowered Globule Summon"] = {
205216,
},
["Cristallo di Stasi"] = {
205225,
205226,
205230,
205346,
},
["Rottura Cristallo"] = {
205227,
},
["Water Spout Spawn Aura"] = {
205229,
},
["Morte del Gigante di Vilpelle"] = {
205241,
206588,
206590,
206591,
206592,
206593,
206594,
206595,
206596,
206597,
206598,
206599,
206600,
206601,
206602,
},
["Carica di Profondità di Nitronite"] = {
205244,
},
["TEST Sea Giant Charge"] = {
205249,
205262,
},
["Cancel Ritual Spell Bar"] = {
205263,
},
["Reverse Cast: Powder Keg"] = {
205269,
},
["Boss 3 Defeated Convo"] = {
205271,
},
["Scia di Ceneri"] = {
205273,
205290,
209122,
214083,
218001,
255937,
255941,
316993,
322723,
357856,
405345,
405350,
430476,
453868,
},
["Boss 4 Intro Convo"] = {
205275,
},
["Energize (Long, DNT)"] = {
205281,
},
["Energize (Short, DNT)"] = {
205282,
},
["Energize (+Energy, DNT)"] = {
205284,
},
["Trappola di Scuoiatura - Gigante di Vilpelle"] = {
205285,
},
["Detonazione Barile di Polvere da Sparo"] = {
205286,
},
["Caduta Sicura del Verme"] = {
205288,
},
["Dono dello Scorpide"] = {
205289,
},
["Haardgrim"] = {
205295,
},
["Alrik"] = {
205296,
},
["Fiamme di Azzinoth"] = {
205312,
},
["Black Rook Hold Sun Test"] = {
205314,
},
["Assalto del Signore del Vento"] = {
205320,
205414,
214854,
222029,
392983,
395519,
395521,
},
["Set Health (Random 15%-55%)"] = {
205322,
244971,
},
["Incantesimo Fallito"] = {
205323,
},
["7.0 Artifacts - Druid"] = {
205324,
223830,
226769,
226780,
},
["Sylvanas Guardian Aura"] = {
205325,
},
["Urlo Rinvigorente"] = {
205326,
205327,
},
["Tenebre"] = {
205329,
205866,
205868,
205870,
206758,
222873,
222876,
223197,
223200,
223201,
223205,
364031,
443399,
443403,
443724,
444523,
448078,
449374,
449795,
1245391,
1245417,
1245500,
1265877,
},
["Ping Jale"] = {
205333,
},
["Volo: Baia dei Relitti"] = {
205336,
},
["Melma Resinosa"] = {
205338,
},
["Puntura di Medusa Infernale"] = {
205339,
},
["Scaglia del Custode della Terra"] = {
205340,
208562,
208571,
},
["Attivazione Conflagrazione"] = {
205345,
},
["Phase Nixxer Tracking Flag"] = {
205349,
},
["Colpo di Bolas"] = {
205365,
},
["Volteggio al Rifugio Tirosaldo"] = {
205366,
},
["Teletrasporto: Forte Corvonero"] = {
205373,
426400,
},
["Teletrasporto: Boschetto Cuortetro"] = {
205374,
},
["Pilotaggio"] = {
205375,
288065,
385340,
},
["Teletrasporto: Occhio di Azshara"] = {
205376,
},
["Teletrasporto: Sale del Valore"] = {
205377,
213529,
228931,
232624,
},
["Teletrasporto: Antro di Neltharion"] = {
205379,
},
["Evocazione: Guardiano - Luron"] = {
205381,
},
["Despawn Luron"] = {
205382,
},
["Falce di Elune"] = {
205387,
222661,
},
["Vaso dei Sashj'tar Galleggiante"] = {
205388,
},
["Luron - Assign Kill Credit"] = {
205389,
},
["Teletrasporto: Catacombe di Suramar"] = {
205390,
},
["Teletrasporto: Fauci delle Anime"] = {
205392,
},
["Teletrasporto: Segrete delle Custodi"] = {
205395,
},
["Clonazione Micio"] = {
205396,
},
["Teletrasporto: Palazzo di Suramar"] = {
205397,
},
["Teletrasporto: Incubo di Smeraldo"] = {
205399,
},
["Spearfishing Credit"] = {
205401,
},
["Luron - Summoned Aura"] = {
205402,
},
["Pesca con la Lancia"] = {
205405,
},
["Dono di Sheilun"] = {
205406,
214483,
214501,
214502,
399491,
399494,
399496,
399497,
399510,
},
["Grande Congiunzione"] = {
205408,
},
["Istinto della Disperazione"] = {
205411,
205478,
358528,
},
["Cacciatore in Mischia"] = {
205413,
},
["Aura di Frantumazione"] = {
205416,
},
["Lavori In Corso"] = {
205419,
315336,
},
["Freccia Funesta"] = {
205421,
205425,
278019,
347609,
348055,
348056,
348064,
354831,
355589,
355596,
355839,
357616,
357617,
357618,
392058,
392060,
392061,
398388,
459805,
459806,
459808,
},
["Globo di Azeroth"] = {
205422,
},
["Comunione con Helya"] = {
205424,
209587,
},
["Warm Up Scythe Scenario"] = {
205426,
},
["Flag Treasure Quests"] = {
205427,
},
["Bitestone Enclave Crystal - Assign Kill Credit"] = {
205428,
},
["Segno Stellare: Granchio"] = {
205429,
},
["Stonedark Grotto Crystal - Assign Kill Credit"] = {
205430,
},
["Rockcrawler Chasm Crystal - Assign Kill Credit"] = {
205431,
},
["Greystone Enclave Crystal - Assign Kill Credit"] = {
205432,
},
["Mucksnout Den Crystal - Assign Kill Credit"] = {
205433,
},
["Colpo Mirato"] = {
205441,
250121,
250133,
},
["Cacciatore a Distanza"] = {
205442,
},
["Spadoni dei Valarjar"] = {
205443,
208578,
},
["Segno Stellare: Lupo"] = {
205445,
},
["Conversation - Kathra Fight"] = {
205450,
205451,
205452,
205453,
205454,
205455,
205456,
},
["Despawn Kitten Ping"] = {
205463,
},
["Pesca sui Pattini a Razzo"] = {
205466,
222262,
},
["Id"] = {
205477,
205535,
},
["Nathanos Talking Head: Step 2"] = {
205479,
},
["Nathanos Talking Head: Step 3"] = {
205480,
},
["Nathanos Talking Head: Step 4 Part 1"] = {
205481,
},
["Nathanos Talking Head: Step 5 Part 1"] = {
205482,
},
["Nathanos Talking Head: Step 5 Part 2"] = {
205483,
},
["Scarica Stellare"] = {
205486,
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
["See Wrath of Dargrul Corpse"] = {
205489,
},
["Play Hub Intro Finale Scene"] = {
205490,
},
["Owlcat King Escort Dummy 1"] = {
205494,
},
["Owlcat King Escort Dummy 2"] = {
205496,
},
["Owlcat King Escort Dummy 3"] = {
205498,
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
["Owlcat King Escort Dummy 4"] = {
205506,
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
["Owlcat King Escort Dummy 5"] = {
205511,
},
["Cauterizzazione Mistura"] = {
205516,
},
["Nathanos Talking Head: Step 4 Part 2"] = {
205519,
},
["Bendaggio da Campo"] = {
205522,
236262,
1271926,
},
["1H Weapon Equipped Passive - Dagger"] = {
205524,
},
["Fulmine nella Nebbia"] = {
205534,
},
["Maelstrom Pillar Empowerment"] = {
205538,
},
["Abandon Quest - Marks"] = {
205540,
},
["High Chieftains - Clean Up"] = {
205542,
},
["Aura Fantasma"] = {
205543,
205544,
236752,
329441,
},
["Furia di Odyn"] = {
205545,
205546,
205547,
214871,
227625,
228902,
385059,
385060,
385062,
1223155,
1223156,
},
["Evocazione: Dragony Tunkins"] = {
205550,
},
["Espulsione Coronale"] = {
205554,
205556,
205563,
206464,
208276,
1237287,
1237345,
1237352,
1238176,
},
["Lorna Talking Head 01"] = {
205555,
},
["Lorna Talking Head 02"] = {
205557,
},
["Lorna Talking Head 03"] = {
205558,
},
["Lorna Talking Head 04"] = {
205559,
},
["Lorna Talking Head 05"] = {
205560,
},
["Lorna Talking Head 07"] = {
205561,
},
["Lorna Talking Head 06"] = {
205564,
},
["Rogers Talking Head 01"] = {
205565,
},
["Rogers Talking Head 02"] = {
205566,
},
["Rogers Talking Head 03"] = {
205568,
},
["Rogers Talking Head 04"] = {
205569,
},
["Lorna Talking Head 08"] = {
205570,
},
["Lorna Talking Head 09"] = {
205571,
},
["Kill Credit: Return to Dalaran"] = {
205575,
},
["The Dead and the Damned - Abandon"] = {
205576,
205577,
},
["Look at me"] = {
205578,
},
["Mostra"] = {
205579,
307798,
1286089,
1286092,
},
["Stop looking at me"] = {
205583,
},
["Remove Aspirant Buffs"] = {
205586,
},
["Richiamo degli Incubi"] = {
205588,
223117,
223120,
},
["Grinfiartiglio"] = {
205589,
208601,
208602,
},
["Caster Revamp - Precast Animation Test - Shaman"] = {
205590,
},
["Maelstrom Pillar Empowerment FX"] = {
205591,
},
["Eco delle Valkyra"] = {
205592,
205593,
},
["PH - No Charge CD During Battle Cry/Berserker Rage"] = {
205597,
205620,
},
["Risveglio del Demone Interiore"] = {
205598,
207128,
},
["Lancio Carica di Profondità"] = {
205600,
},
["Vilscatto Impetuoso"] = {
205601,
},
["Caos Impetuoso"] = {
205602,
207532,
211495,
},
["Magia Inversa"] = {
205604,
},
["Spawn Aura - Wyrmy Tunkins"] = {
205608,
},
["Miasma"] = {
205611,
212238,
272540,
341357,
341457,
358624,
358633,
358634,
377582,
1276325,
1276326,
1276327,
1276329,
1276330,
1276676,
1290231,
1290232,
},
["Annerito"] = {
205612,
},
["Evocazione: Veicolo Tartaruga di Mare"] = {
205615,
},
["Utilizzo Veicolo Tartaruga di Mare"] = {
205617,
},
["Reverse Cast Ride Sea Turtle Vehicle"] = {
205618,
},
["TEST Throw Depth Charge"] = {
205622,
},
["Purificato dalle Fiamme"] = {
205625,
208770,
},
["Caccia Interminabile"] = {
205626,
208769,
1273319,
},
["Aculei Scheggiati"] = {
205627,
208790,
208796,
212881,
},
["Calpestamento Demoniaco"] = {
205629,
208645,
213491,
280744,
},
["Presa di Illidan"] = {
205630,
208175,
208618,
208813,
1233409,
1233417,
1233418,
1233579,
1233589,
},
["TEST Impact Depth Charge"] = {
205634,
},
["Spararazzi Assassina"] = {
205635,
},
["Force of Nature"] = {
205644,
},
["Fendente di Vilanima"] = {
205646,
205811,
236543,
239352,
},
["Vilespulsione"] = {
205649,
234003,
234005,
251326,
},
["Passaggio del Tempo"] = {
205653,
206819,
206828,
208640,
},
["Vincoli Bianchi di Toravon"] = {
205658,
205659,
},
["Scheggia di Ombrogelo"] = {
205660,
208414,
341852,
},
["Impeto Selvaggio"] = {
205673,
361301,
361302,
361303,
361304,
361305,
361604,
362381,
366914,
366915,
367337,
367340,
367341,
367357,
367397,
367398,
367399,
367400,
454718,
454719,
},
["Anomalia Cronomatica"] = {
205674,
},
["Pirogenia di Alythess"] = {
205675,
205678,
},
["Cespuglio di Aethril"] = {
205685,
},
["Cespuglio di Erbonirica"] = {
205686,
},
["Cespuglio di Fjarnskaggl"] = {
205687,
},
["Cespuglio di Rosa Lucestellare"] = {
205688,
},
["Bestia Feroce: Basilisco"] = {
205691,
209967,
1218223,
},
["Bestia Feroce: Gorilla"] = {
205694,
208548,
},
["Trappola di Erbalismo - Aethril Rigoglioso"] = {
205695,
},
["Cue Pillar Charge Up and Path of Destruction"] = {
205696,
},
["Feritoia delle Anime"] = {
205702,
},
["Posizionamento Lanterna"] = {
205703,
288155,
288157,
288512,
},
["Ombre Possedute"] = {
205706,
},
["Globo Temporale"] = {
205707,
212874,
213000,
213001,
216030,
216032,
216033,
227217,
376329,
},
["Trappola di Erbalismo - Erbonirica Rigogliosa"] = {
205712,
},
["Trappola di Erbalismo - Fjarnskaggl Rigogliosa"] = {
205713,
},
["Trappola di Erbalismo - Rosa Lucestellare Rigogliosa"] = {
205714,
},
["Abandon: To The Dreamgrove"] = {
205717,
205722,
},
["Angus Birratonante"] = {
205719,
},
["Rituale Ricorrente"] = {
205721,
214811,
},
["Sete Rossa"] = {
205723,
},
["Evocazione: Manufatto Finto"] = {
205724,
},
["PH - Can Attack During Aspect of the Turtle"] = {
205730,
},
["Spawn Inconceivable"] = {
205739,
},
["Eruzione Latente"] = {
205741,
208237,
208322,
341544,
341547,
341548,
342497,
342498,
342499,
},
["Egida di Morgalash"] = {
205742,
205776,
},
["Warrior Skyjump - Finish Jump"] = {
205744,
},
["Costume da \"Ser Carletto\""] = {
205751,
},
["Vincolo del Potere di Lethtendris"] = {
205753,
205756,
},
["Arcane Barrier Post Visual"] = {
205764,
},
["Aspect of the Turtle - Pacify Aura"] = {
205769,
},
["Ossessione del Tormento"] = {
205770,
205771,
},
["Raffreddamento Stampo"] = {
205778,
},
["Fusione Lingotto di Metallo"] = {
205779,
},
["Detonazione del Tormento"] = {
205780,
205782,
205794,
},
["Creazione Lingotto di Metallo"] = {
205781,
},
["Elementale"] = {
205787,
223054,
},
["Nota di Kel'danath 09-10"] = {
205789,
},
["Player Choice - Clear"] = {
205793,
227834,
},
["Cappuccio del Disprezzo Eterno"] = {
205797,
},
["Barretta Energetica Ultradensa"] = {
205798,
},
["Esplosivi"] = {
205799,
240444,
243110,
243175,
243180,
341671,
},
["Oppressore"] = {
205800,
},
["Trappola di Estrazione - Affioramento di Vilardesia"] = {
205802,
},
["Trappola di Estrazione - Vena Enorme di Vilardesia"] = {
205804,
},
["Trappola di Estrazione - Deposito Massiccio di Vilardesia"] = {
205805,
},
["Larry Test Polymorph Keeper"] = {
205808,
},
["Trasporto Carico di Elementio"] = {
205810,
},
["Balzo Celeste: Alto Monte"] = {
205813,
205814,
},
["Tracking Quest - Highmountain Teleport"] = {
205815,
},
["Gambali Corazzati d'Ossa di Scuotiossa"] = {
205816,
216140,
},
["Sylvanas Attack Conversation - Intro 01"] = {
205831,
},
["Sylvanas Attack Conversation - Outro 01"] = {
205832,
},
["Greymane Attack Conversation - Intro 01"] = {
205833,
},
["Greymane Attack Conversation - Outro 01"] = {
205834,
},
["Tame Beast (Mechanical) Visual"] = {
205835,
},
["Riparazione Balista"] = {
205836,
},
["Balista Riparata"] = {
205837,
},
["Balista Danneggiata"] = {
205839,
},
["Dammi il Cinque"] = {
205840,
},
["Ballista Spawn Effect"] = {
205841,
205845,
},
["Cast - Plant Explosives"] = {
205846,
},
["Lancio Nave da Guerra"] = {
205847,
205966,
},
["Galeone dell'Alleanza"] = {
205860,
},
["TEST Ride Ballista"] = {
205864,
},
["TEST Ballista Vehicle Missile"] = {
205867,
},
["Evocazione: Chiavi del Forte Corvonero"] = {
205873,
},
["Slam - Right Hand Aura"] = {
205879,
},
["Slam - Left Hand Aura"] = {
205882,
},
["TEST Flight Aura"] = {
205883,
},
["Scarico"] = {
205886,
300102,
300177,
1235313,
1277548,
},
["TEST Missile"] = {
205887,
},
["TEST Missile IMPACT"] = {
205889,
},
["Ammantato"] = {
205900,
209714,
212229,
212230,
305628,
309353,
312017,
356352,
411254,
411542,
},
["Crescita Pestilenziale"] = {
205902,
205903,
205931,
},
["Vele Spiegate"] = {
205909,
},
["Tonfa Basso"] = {
205911,
},
["Tonfa Medio"] = {
205914,
},
["Tonfa Alto"] = {
205915,
},
["Cast Artifact Summons"] = {
205920,
},
["Cannoni di Tribordo"] = {
205921,
},
["Abbigliamento di Durogg"] = {
205925,
},
["Ben Lucidato"] = {
205929,
},
["Immunità della Legione"] = {
205940,
},
["Marchio dell'Arcidruido"] = {
205944,
},
["Esoscheletro Infuso"] = {
205947,
},
["Bop Alto"] = {
205949,
},
["Bop Medio"] = {
205950,
},
["Bop Basso"] = {
205951,
},
["Cannone dello Zeppelin Rapido"] = {
205959,
206163,
},
["Aria Calda"] = {
205960,
},
["Cannoni di Babordo"] = {
205961,
},
["Rilascio Gas"] = {
205962,
},
["Tresca Basso"] = {
205973,
},
["Tresca Medio"] = {
205974,
},
["Tresca Alto"] = {
205975,
},
["Galeone dell'Orda"] = {
205977,
},
["Attrazione Gravitazionale"] = {
205984,
214167,
214335,
},
["Vendita"] = {
205997,
},
["The Dreaming Player Appearance"] = {
206002,
},
["Simulacro del Sogno"] = {
206005,
1241669,
1242507,
},
["Abbigliamento di Tonfarul"] = {
206007,
},
["Nessun Risveglio"] = {
206008,
},
["Abbigliamento di Boprul"] = {
206009,
},
["Abbigliamento di Trescarul"] = {
206010,
},
["Cancel/Complete Scene - Druid Cheers"] = {
206018,
},
["Sulla Nave"] = {
206024,
},
["Hackathon Racing Prototype (Sarah)"] = {
206025,
},
["Evocazione: Moustique"] = {
206026,
},
["Onore alla Memoria di Scintilla"] = {
206028,
},
["Pugno"] = {
206029,
264918,
270009,
358257,
360918,
434512,
441388,
1218426,
},
["Nave Distrutta"] = {
206048,
209429,
250851,
},
["Nightmare Set"] = {
206068,
},
["Navigazione"] = {
206077,
206084,
234449,
1261691,
1261791,
1261792,
},
["Larry Test Polymorph Nymph"] = {
206098,
},
["Risveglio nell'Incubo"] = {
206101,
206103,
206109,
},
["Possesso di Jeremy"] = {
206124,
},
["Abandon Quest"] = {
206142,
240390,
241284,
243577,
251331,
251534,
251535,
358285,
},
["Vigore dello Sfidante"] = {
206150,
},
["Peso dello Sfidante"] = {
206151,
},
["Tamburo Alto"] = {
206155,
},
["Tamburo Medio"] = {
206156,
},
["Consegna Pietra Solida"] = {
206157,
206158,
},
["Tamburo Basso"] = {
206159,
},
["Marchio del Tradimento"] = {
206181,
206188,
206191,
206196,
206270,
},
["Massa"] = {
206182,
},
["Sollevamento"] = {
206183,
211421,
235628,
258992,
280646,
287718,
386543,
409298,
419911,
424527,
445460,
1225014,
1232705,
1233793,
1311785,
},
["Teletrasporto: Ufficio del Postino"] = {
206185,
260816,
260819,
},
["Disarmamento"] = {
206190,
253607,
271434,
272937,
278927,
285763,
},
["TURTLE 02 Bomb Create Bomb Creature"] = {
206199,
},
["Esplosione Barilotto di Polvere"] = {
206202,
},
["TURTLE 06 Bomb Time Cast at Bunny"] = {
206203,
},
["Fuoco Infernale Liquido"] = {
206204,
206219,
206554,
206555,
206561,
206611,
206616,
206621,
206622,
206624,
243503,
243527,
280263,
280264,
280265,
},
["Powder Keg Self Explode"] = {
206205,
},
["Powder Keg Visual Aura"] = {
206208,
},
["Remove Powder Keg Aura"] = {
206217,
},
["Fuoco Infernale Liquido Potenziato"] = {
206220,
206581,
206586,
209191,
},
["Vilvincoli Potenziati"] = {
206221,
206366,
206367,
206370,
206384,
209029,
209086,
},
["Vilvincoli"] = {
206222,
206223,
206330,
206339,
206340,
206354,
206373,
206383,
206392,
206401,
206850,
209011,
211961,
211962,
212054,
214410,
214414,
226459,
236724,
353753,
353788,
353807,
353813,
354088,
},
["Entità del Pozzo Oscuro"] = {
206225,
206255,
},
["Occhio di Gul'dan"] = {
206226,
207718,
209270,
209277,
209324,
209454,
209463,
209518,
211133,
272131,
272142,
340761,
340762,
340764,
342535,
342536,
342537,
1250197,
1250208,
1250265,
1276700,
},
["Ritorno sulla Tartaruga di Mare"] = {
206240,
},
["Ipnofobia"] = {
206242,
},
["Cast Chest Summons"] = {
206244,
},
["Plague Skybox"] = {
206253,
},
["Encounter Bounds Aura (Intact Room)"] = {
206261,
},
["Arcidruido"] = {
206300,
},
["Toogus Spawn Aura"] = {
206301,
},
["Toogus Vehicle Spawn Aura"] = {
206302,
},
["Manifestazione Azzinoth"] = {
206305,
221148,
221149,
221151,
226932,
227264,
227277,
227281,
},
["Evocazione: Elementale Vincolato"] = {
206306,
},
["Meteora della Corruzione"] = {
206308,
206341,
206369,
207849,
224508,
},
["Notte Illusoria"] = {
206311,
206365,
206385,
206391,
465212,
466073,
467378,
},
["Evocazione: Creatura"] = {
206314,
206489,
206550,
206551,
206643,
206644,
206646,
208695,
208784,
212832,
212876,
},
["Vantaggio Sleale"] = {
206317,
209417,
},
["Desolazione Corrompente"] = {
206323,
206362,
207834,
207983,
207984,
},
["Catena di Thrayn"] = {
206338,
281573,
},
["Marchio di Malfurion"] = {
206353,
},
["Nova d'Energia"] = {
206358,
},
["Evocazione: Frammenti di Manufatto"] = {
206359,
},
["Apparizione Portale"] = {
206368,
},
["Fiasca di Piaga Effervescente"] = {
206372,
},
["Cosmetic - Spawn Legion Structure"] = {
206375,
},
["Missile del Frammento di Manufatto"] = {
206379,
},
["Mano della Fede di Tyr"] = {
206380,
},
["Trigger Artifact Explosion"] = {
206381,
},
["Furto Luce"] = {
206387,
216944,
},
["PH - Healing Touch/Regrowth Reduce Swiftmend CD"] = {
206389,
},
["Zakajz Rebirth State"] = {
206390,
},
["Conversation - Boss Fight Start Conversation"] = {
206394,
},
["Creazione Globo"] = {
206395,
},
["Viaggio degli Zann'esu"] = {
206397,
226852,
},
["Evocazione: Guardiano - Brann Barbabronzea"] = {
206404,
},
["Maintained Summon Guardian - Brann Bronzebeard"] = {
206405,
},
["Kill Credit: The Skyhorn"] = {
206410,
},
["Marksman - Orestes Captured"] = {
206411,
},
["Grido della Signora delle Maree"] = {
206413,
},
["Location Kill Criteria"] = {
206414,
},
["Death Aura: Test Location"] = {
206415,
},
["Primo Sangue"] = {
206416,
462151,
},
["Bomba da Pesca"] = {
206417,
206419,
206421,
206422,
206423,
206425,
242043,
242046,
242048,
242052,
242054,
},
["Cancel Criteria Spell"] = {
206418,
},
["Conversation - Boss Fight Final Phase Conversation"] = {
206426,
},
["Jandvik's Last Hope Update Aura"] = {
206428,
},
["Spezzaguerra"] = {
206429,
206436,
206439,
209577,
214870,
262161,
404529,
405698,
1223103,
1223108,
1223110,
},
["Scarica di Freddo"] = {
206431,
206432,
228365,
228366,
},
["Shadowy Ghost Cosmetic Spawn Spell Green"] = {
206435,
},
["Abandon Quest - Arms Warrior"] = {
206441,
206445,
},
["Greetings Aura"] = {
206443,
206449,
206450,
},
["Lacrime"] = {
206447,
},
["Execute Old God Spell Bar"] = {
206448,
},
["Dark Secrets - Brann Instruction 01"] = {
206451,
},
["Dark Secrets - Brann Instruction 02"] = {
206452,
},
["Dark Secrets - Brann Instruction 03"] = {
206453,
},
["Boost 2.0 - Wait For Player - Cover"] = {
206454,
},
["Esecuzione!"] = {
206455,
206456,
},
["Boost 2.0 - Wait For Player"] = {
206457,
},
["Anima Recisa"] = {
206458,
206822,
227042,
337687,
367769,
},
["Evocazione: Hess Alto Monte"] = {
206461,
},
["Essenza della Notte"] = {
206462,
206466,
465251,
465278,
},
["Assalti Terrestri"] = {
206463,
207727,
},
["Dark Secrets - Kill Credit A"] = {
206465,
},
["Zakajz Prosciugato"] = {
206467,
},
["Kill Credit: Test Location"] = {
206468,
},
["Rimozione Spezzavolontà Inquieto"] = {
206469,
},
["TalentName"] = {
206471,
},
["Sciame Cercatore"] = {
206474,
213238,
465204,
465205,
466147,
},
["Fendente del Caos"] = {
206475,
236237,
},
["Exergia"] = {
206476,
208628,
},
["Appetito Demoniaco"] = {
206478,
210041,
},
["Piaga Necrofaga"] = {
206480,
212997,
223021,
465201,
465202,
},
["Sanguinamento Arcano"] = {
206482,
206484,
206487,
206488,
208875,
214182,
},
["Despawn Legion Objects"] = {
206493,
206619,
},
["Fiala di Gas Anestetico"] = {
206494,
},
["Death Aura: Crossroads Portal #1"] = {
206495,
},
["Kill Credit: Crossroads Portal #1"] = {
206496,
},
["Barriera Risonante"] = {
206497,
210296,
210336,
},
["Fiamme di Sargeras"] = {
206499,
206503,
212686,
221603,
221605,
221606,
221783,
221784,
221785,
228190,
238074,
},
["Vilflusso"] = {
206513,
206514,
206515,
206525,
216952,
216953,
243505,
243506,
280248,
418122,
},
["Sparizione Creatura"] = {
206542,
212833,
},
["Bevuta"] = {
206548,
206807,
207588,
210305,
210307,
223031,
223998,
226457,
263698,
274451,
274469,
},
["Sogno di Smeraldo"] = {
206556,
206812,
370368,
371268,
371269,
373032,
375232,
},
["Pazzo"] = {
206557,
},
["Curatore"] = {
206559,
208095,
208098,
},
["Ripulitore"] = {
206560,
206570,
1218466,
},
["Sguardo Gelido"] = {
206565,
206569,
223411,
},
["Luce Rubata"] = {
206567,
},
["Quest Credit: Derelict Powder Keg"] = {
206568,
},
["Carica del Drago"] = {
206572,
206579,
1217487,
},
["Squarcio Riverberante"] = {
206574,
206580,
207261,
219617,
257703,
},
["Impatto Cometa"] = {
206577,
206628,
},
["Velocizzazione Passaggio del Tempo"] = {
206578,
},
["Rallentamento Passaggio del Tempo"] = {
206587,
},
["Raddrizzamento Carro"] = {
206605,
209013,
},
["Clear Tracking Quest: Where's Our Wine?"] = {
206606,
},
["Particelle Cronometriche"] = {
206607,
},
["Rilascio Temporale"] = {
206608,
206609,
206610,
219964,
219965,
219966,
},
["Scarica di Tempo"] = {
206612,
206613,
206614,
214049,
214050,
219982,
219984,
},
["Radici dell'Incubo"] = {
206625,
218397,
},
["Kill Credit- Wagon Bunny"] = {
206626,
},
["Kill Credit- Barrel Bunny"] = {
206630,
},
["Purificazione Cassa"] = {
206632,
209040,
},
["Kill Credit- Crate Bunny"] = {
206633,
},
["Correzione Panca"] = {
206634,
209038,
},
["Kill Credit- Bench Bunny"] = {
206635,
},
["Perforazione di Mana"] = {
206645,
206711,
206748,
206749,
},
["Occhio di Leotheras"] = {
206649,
206650,
},
["Oscuramento Anima"] = {
206651,
222207,
222209,
222222,
440042,
441572,
},
["Corruzione Nera"] = {
206652,
442498,
},
["Lame dell'Incubo"] = {
206653,
206654,
206655,
206656,
209000,
209001,
209118,
211579,
211802,
341552,
341553,
341554,
341560,
341562,
342312,
342486,
342488,
},
["Bazar dei Mordiroccia"] = {
206659,
206660,
},
["Esperienza Eliminata"] = {
206662,
306600,
306715,
348443,
},
["Rinforzi al Confine"] = {
206666,
206667,
},
["Despawn Kitten Ping 2"] = {
206669,
},
["Flag Tracking Quest: Where's Our Wine?"] = {
206670,
},
["Divoramento Rocce"] = {
206671,
},
["Frantumazione Essenza"] = {
206675,
212519,
279013,
332239,
332250,
332255,
445466,
1235731,
},
["Purificazione della Natura"] = {
206681,
},
["Risonanza del Pozzo Oscuro"] = {
206682,
211452,
},
["Aumento Temporale"] = {
206683,
},
["Riduzione Temporale"] = {
206684,
},
["Sputo del Cobra"] = {
206685,
264059,
},
["Boost 2.0 [Rogue|Sub] - Event - On Eviscerate With 5 Combo Points"] = {
206686,
},
["Evocazione: Velocità"] = {
206697,
206699,
},
["Evocazione: Rallentamento"] = {
206698,
206700,
},
["Boss Flames"] = {
206705,
},
["Raggi di Fuoco"] = {
206710,
},
["Skyhorn Vehicle: Maintain"] = {
206714,
},
["Survival Hunter Vehicle: Maintain"] = {
206715,
},
["Shaman Vehicle: Maintain"] = {
206716,
},
["Evocazione: Veicolo Casuale"] = {
206718,
211271,
},
["Teletrasporto: da Guerra degli Antichi (Alto Monte)"] = {
206720,
234251,
234252,
234253,
},
["Miner Vehicle: Maintain"] = {
206721,
},
["Assedio di Stridiac"] = {
206724,
206726,
},
["Player Cast Scene Summon"] = {
206734,
208443,
},
["Fiamme Sacre"] = {
206735,
207036,
406545,
},
["Vilobelisco"] = {
206737,
206841,
206875,
210273,
229945,
229946,
229947,
229948,
229951,
229952,
229953,
229990,
353601,
353602,
353646,
},
["Mietitura Oscura"] = {
206744,
208806,
221807,
227757,
1251374,
1252099,
1252427,
1292601,
1292605,
1292606,
1292610,
1292612,
1332627,
},
["Fiamme Sfondanti"] = {
206750,
206753,
224249,
},
["Zap2"] = {
206754,
},
["Random Vehicle Pre (Zone Aura)"] = {
206759,
211272,
},
["Rimozione Rinnovo"] = {
206761,
},
["Distruzione Feticcio"] = {
206766,
},
["Incubo Coagulato"] = {
206767,
},
["Corruzione Melmosa"] = {
206774,
206846,
},
["Squarto d'Essenza"] = {
206775,
278501,
279449,
279450,
},
["Vuoto dell'Incubo"] = {
206776,
206777,
206778,
},
["Cancel Ride Azuregale Paddlefoot"] = {
206781,
},
["Presenza Corrompente"] = {
206782,
207581,
207607,
267508,
271198,
273295,
},
["Fetta Tossica"] = {
206788,
206789,
206792,
206796,
206798,
215062,
},
["Brytag Quests Complete"] = {
206790,
},
["Confini dell'Arena"] = {
206797,
},
["Brytag Release"] = {
206800,
},
["Pioggia dall'Alto"] = {
206803,
206804,
206959,
1233185,
1233187,
1233188,
1247163,
1247171,
1247188,
1247195,
1247199,
1247201,
},
["Ingresso nel Sogno"] = {
206813,
},
["Fulmine Etereo"] = {
206814,
},
["Rabbia Purificante"] = {
206820,
206821,
206824,
206834,
215072,
},
["Bomba Alchemica"] = {
206831,
206832,
206833,
},
["Banchetto Succulento"] = {
206835,
206838,
207502,
207503,
207505,
},
["Sguardo di Vethriz"] = {
206840,
207627,
208533,
213910,
217770,
217771,
228286,
},
["Send Event - Orestes Death RP"] = {
206842,
},
["Lama Corrotta del Vuoto"] = {
206845,
},
["Ferita Parassitica"] = {
206847,
212294,
227035,
227036,
227037,
},
["Loot Corrupted G'Hanir"] = {
206858,
206859,
},
["Ursol appears"] = {
206862,
},
["Risveglio del Guardiano"] = {
206863,
},
["Tossina Mentale"] = {
206869,
206870,
206871,
},
["Dissolvenza nella Realtà"] = {
206872,
},
["Corruzione: Realtà Imperscrutabile"] = {
206876,
206878,
206879,
207160,
225900,
},
["Racchette da Neve Pesopiuma di Ullr"] = {
206889,
},
["Acqua Profanata"] = {
206890,
},
["Effimero"] = {
206895,
326823,
368682,
368683,
369502,
},
["Anima Lacera"] = {
206896,
319416,
351281,
1252857,
1259708,
1259713,
},
["Rigenerazione Entropica"] = {
206899,
},
["Profumo di Pioggia Omaggio"] = {
206902,
},
["Raffica Capricciosa"] = {
206912,
208839,
209279,
},
["Evocazione: Immagine di Kalec"] = {
206916,
},
["PH - Serendipity Has Chance To Fully Reset CD"] = {
206924,
},
["TEST - Color Grading Aura"] = {
206926,
},
["Armatura Arcana"] = {
206932,
206952,
221510,
},
["Rappresaglia Sanguinaria"] = {
206935,
},
["Espulsione Ghiaccio"] = {
206936,
},
["Fessure del Vuoto"] = {
206941,
206944,
206946,
206948,
},
["Nova Frigida"] = {
206949,
206953,
206954,
231205,
},
["Al'maiesh, Corda della Speranza"] = {
206950,
},
["Nemone Vulcanico"] = {
206955,
206956,
},
["Melma Superiore"] = {
206957,
},
["Trema Dinanzi a Me"] = {
206961,
206962,
212390,
},
["Volontà della Necropoli"] = {
206967,
},
["Breccia nello Scafo"] = {
206972,
287814,
288268,
},
["Baluardo Infetto"] = {
206974,
},
["Evocazione: Guardiano di G'hanir"] = {
206979,
206981,
206982,
},
["Sguardo d'Ombra"] = {
206983,
456938,
},
["Vilprole Ribelle"] = {
206984,
208869,
208882,
},
["Campo di Dispersione"] = {
206985,
210332,
217830,
},
["Teletrasporto: Monte Hyjal"] = {
206987,
206988,
228274,
},
["Assalto a Totem del Fulmine"] = {
206992,
206993,
224824,
224827,
},
["Eruzione delle Maree"] = {
206995,
206996,
206997,
206998,
206999,
207000,
208986,
208987,
208988,
208989,
208991,
208992,
208993,
208994,
},
["Incursione Fulminea"] = {
207001,
},
["Ursul"] = {
207007,
},
["Velocità: Lenta"] = {
207011,
},
["Velocità: Normale"] = {
207012,
},
["Velocità: Veloce"] = {
207013,
},
["Sfida Alfa"] = {
207017,
},
["Ammonimento"] = {
207025,
},
["Tormentatore"] = {
207029,
240798,
},
["Sferzata di Tentacolo"] = {
207041,
},
["Sashj'tar Cannon Aura"] = {
207050,
},
["Sashj'tar Cannon Aura Dead"] = {
207054,
},
["Venti Sibilanti"] = {
207055,
207056,
},
["Arpione dei Sashj'tar"] = {
207059,
},
["Nebbia Ghiacciata"] = {
207060,
239891,
},
["Efficienza Assassina"] = {
207061,
207062,
},
["Scarica di Tachioni"] = {
207063,
},
["Esplosione dei Sashj'tar"] = {
207064,
},
["Energia Sacra Instabile"] = {
207066,
},
["Tuono del Titano"] = {
207068,
207081,
207094,
207097,
218635,
218638,
},
["Holy Wrath Small Fill"] = {
207070,
223673,
223675,
},
["Trigger at Health 34%"] = {
207075,
},
["Trigger at Health 99%"] = {
207077,
207107,
207534,
209379,
209380,
},
["Health At 99%"] = {
207078,
207109,
207535,
},
["Health At 34%"] = {
207080,
},
["Evocazione: Theryn Guardiano"] = {
207082,
},
["Evocazione Continua: Theryn"] = {
207083,
},
["Holy Wrath Burn"] = {
207086,
},
["Catene delle Maree"] = {
207088,
},
["_JKL - No Agro"] = {
207089,
},
["Ondate Turbolente"] = {
207092,
},
["Mano di Vilfiamma"] = {
207098,
},
["Canalizzazione Ira Sacra"] = {
207099,
},
["Vita Breve"] = {
207100,
},
["Vilmani"] = {
207101,
218209,
},
["Corsa Inversa di Razzy"] = {
207102,
224977,
},
["Corsa di Razzy"] = {
207103,
},
["Attenuazione Runica"] = {
207104,
221322,
},
["Health At 16%"] = {
207105,
},
["Trigger at Health 16%"] = {
207106,
},
["Bende a Tre Veli"] = {
207112,
},
["Catasta di Bende"] = {
207115,
},
["Disperazione della Fossa"] = {
207117,
208483,
},
["Riflusso del Mare"] = {
207118,
210029,
210030,
210031,
210032,
210033,
},
["Evocazione: Apparizione di Carne"] = {
207121,
},
["Evocazione: Mylra a Dalaran"] = {
207124,
},
["Evocazione: Beccotonante a Dalaran"] = {
207125,
},
["Pilastro Invernale"] = {
207126,
},
["Arma Runica Famelica"] = {
207127,
},
["Variante Potenziamento Potere Casuale"] = {
207138,
},
["Distruzione Purificante"] = {
207141,
207327,
207328,
},
["Espulsione nel Vuoto"] = {
207143,
1231477,
1231482,
1231483,
},
["Preda Intrappolata"] = {
207144,
207149,
},
["Conversation: Valtrois Arrival"] = {
207152,
},
["Mists Take You"] = {
207154,
207155,
},
["Infestazione di Grugnoviscido"] = {
207156,
207157,
},
["Dono"] = {
207158,
227027,
227029,
312963,
},
["Attacco a Sorpresa dei Coboldi"] = {
207159,
},
["Vigore dell'Abominio"] = {
207161,
207165,
211831,
},
["Grandine Accecante"] = {
207167,
317898,
},
["L'Inverno Sta Arrivando"] = {
207170,
207171,
211794,
391805,
},
["Destroy Artifact: Outlaw Rogue"] = {
207176,
},
["Destroy Artifact: Ret Paladin"] = {
207177,
},
["Destroy Artifact: Resto Druid"] = {
207178,
},
["Destroy Artifact: Vengeance Demon Hunter"] = {
207179,
},
["Mirror Image Spawn Cosmetic"] = {
207180,
},
["Destroy Artifact: Havoc Demon Hunter"] = {
207181,
},
["Mirror Image Death Cosmetic"] = {
207182,
},
["Retake the Skyhorn"] = {
207183,
207184,
},
["Ping Tyrande 1"] = {
207189,
},
["Seguace: Taran Zhu"] = {
207190,
207217,
},
["Ping Tyrande 2"] = {
207191,
},
["Ping Tyrande 3"] = {
207192,
},
["Ping Tyrande 4"] = {
207193,
},
["Kell Quests Accepted"] = {
207198,
},
["Armi di Alamorte"] = {
207201,
207202,
207204,
207205,
},
["Scudo di Gelo"] = {
207203,
},
["Frangiflutti"] = {
207206,
},
["Ping Tyrande 0"] = {
207208,
225112,
},
["Rituale della Purificazione"] = {
207215,
},
["Destroy Artifact: Thas'dorah"] = {
207216,
},
["Destroy Artifact: Titanstrike"] = {
207218,
},
["Seguace: Signore delle Scimmie"] = {
207219,
},
["Seguace: Angus Pugnoferreo"] = {
207220,
},
["Seguace: Hiro"] = {
207222,
},
["Seguace: Sylara Odeferrea"] = {
207223,
},
["Seguace: Aegira"] = {
207225,
},
["Presa della Decadenza"] = {
207226,
207229,
215705,
},
["Costruzione Balista"] = {
207227,
},
["Distorsione Pozzo Oscuro"] = {
207228,
207234,
220925,
228335,
},
["Viaggio Spirituale a Rivocurvo"] = {
207457,
},
["Seguace: Invocatrice delle Tempeste Mylra"] = {
207232,
211710,
211711,
},
["Seguace: Sire Idraxis"] = {
207233,
},
["Seguace: Celestos"] = {
207235,
},
["Seguace: Nobundo"] = {
207236,
},
["Seguace: Rehgar Terrafuriosa"] = {
207237,
},
["Seguace: Scaldius"] = {
207238,
},
["Seguace: Valanghion"] = {
207239,
},
["Seguace: Muln Terra Furiosa"] = {
207240,
},
["Scissione d'Ombra"] = {
207244,
207249,
207297,
207299,
304379,
304382,
304384,
304391,
342133,
342134,
},
["Seguace: Calydus"] = {
207247,
},
["Seguace: Jubeka Spezzaombre"] = {
207248,
},
["Seguace: Kira Iranima"] = {
207250,
},
["Seguace: Shinfel Giurapiaga"] = {
207251,
},
["Seguace: Zinnin Smythe"] = {
207252,
},
["Seguace: Gemelle Eredar"] = {
207254,
},
["Gocce Potenziate"] = {
207255,
},
["Bat Spawner"] = {
207257,
},
["Decadenza Incombente"] = {
207258,
207274,
207275,
},
["Player Summons Vanessa"] = {
207259,
207270,
},
["Trigger at Health 5%"] = {
207262,
},
["Health At 5%"] = {
207263,
},
["Piaghe Purulente"] = {
207264,
207267,
295878,
},
["Spirito di Smeraldo"] = {
207266,
},
["Febbre d'Ebano"] = {
207269,
},
["Consiglio del Titano Oscuro"] = {
207271,
},
["Guardamorte"] = {
207273,
},
["Destromath Reveal"] = {
207276,
},
["Difesa Finale di Belo'vir"] = {
207277,
207283,
},
["Blocco Arcano"] = {
207278,
},
["Boost 2.0 - Drop Combat"] = {
207279,
},
["Ruggito dei Sette Leoni"] = {
207280,
207318,
},
["Influenza della Regina"] = {
207285,
207288,
},
["Suramar"] = {
207286,
455253,
},
["Set Self to Deathwarder Phase"] = {
207287,
},
["Bagliore Inchiodante"] = {
207293,
207488,
},
["Destroy Artifact: Blood Death Knight"] = {
207303,
},
["Castigatore"] = {
207305,
},
["Destroy Artifact: Frost Death Knight"] = {
207306,
},
["Destroy Artifact: Unholy Death Knight"] = {
207307,
},
["Destroy Artifact: Balance Druid"] = {
207308,
},
["Destroy Artifact: Feral Druid"] = {
207309,
},
["Destroy Artifact: Guardian Druid"] = {
207310,
},
["Ombre Attanaglianti"] = {
207311,
1241567,
1241569,
},
["Conversation: Saurfang"] = {
207312,
207463,
207466,
207747,
207848,
214279,
214958,
216190,
216191,
216199,
216201,
216202,
216203,
216207,
216208,
216238,
216239,
216280,
216281,
216283,
216284,
216285,
216286,
216287,
},
["Sputafango"] = {
207313,
212027,
},
["Destroy Artifact: Talonclaw"] = {
207314,
},
["Tormento delle Mille Anime"] = {
207320,
207324,
207325,
},
["Mangiatore d'Incantesimi"] = {
207321,
},
["Tyrande and Elothir 1"] = {
207322,
},
["Destroy Artifact: Arcane Mage"] = {
207329,
},
["Destroy Artifact: Fire Mage"] = {
207330,
},
["Destroy Artifact: Frost Mage"] = {
207331,
},
["Destroy Artifact: Brewmaster Monk"] = {
207332,
},
["Destroy Artifact: Mistweaver Monk"] = {
207334,
},
["Destroy Artifact: Windwalker Monk"] = {
207335,
},
["Destroy Artifact: Holy Paladin"] = {
207336,
},
["Destroy Artifact: Protection Paladin"] = {
207337,
},
["Destroy Artifact: Discipline Priest"] = {
207338,
},
["Destroy Artifact: Holy Priest"] = {
207339,
210423,
},
["Destroy Artifact: Shadow Priest"] = {
207340,
},
["Spirito di Zefirus"] = {
207341,
},
["Miglioria degli Aldrachi"] = {
207343,
391409,
},
["Ladro d'Essenza"] = {
207344,
},
["Essenza Rubata"] = {
207345,
347046,
1244626,
1248061,
},
["Aura del Dolore"] = {
207347,
1227151,
1227154,
},
["Giudizio Oscuro"] = {
207349,
212412,
},
["Fantasma nella Nebbia"] = {
207351,
207524,
207527,
},
["Lame da Guerra Levigate"] = {
207352,
},
["Carezza della Madre delle Maree"] = {
207354,
209950,
},
["Correnti Rinfrescanti"] = {
207356,
},
["Pozze Mareali"] = {
207358,
},
["PH - Denounce Increases Damage"] = {
207359,
207367,
},
["Decreto della Regina"] = {
207360,
208899,
299250,
302161,
302266,
302267,
},
["Distruzione Artefatto: Lame del Principe Caduto"] = {
207361,
},
["Cure Cumulative"] = {
207362,
208205,
228948,
},
["Distruzione Artefatto: Morso del Dannato"] = {
207363,
},
["Potere delle Onde"] = {
207364,
209842,
209843,
},
["Distruzione Artefatto: Felo'melorn"] = {
207365,
},
["Teleport Violet Citadel Spire Up - Broken Isles"] = {
207368,
},
["Distruzione Artefatto: Pugni del Cielo"] = {
207369,
},
["Teleport Violet Citadel Spire Down - Broken Isles"] = {
207370,
},
["Teleport Violet Citadel Spire Down - Deadwind"] = {
207371,
},
["Boost 2.0 [Rogue|Assn] - Advanced Combat A - Watcher"] = {
207372,
},
["Vilcielo"] = {
207373,
225515,
},
["Teleport Violet Citadel Spire Up - Deadwind"] = {
207374,
},
["Forza Infernale"] = {
207375,
},
["Destroy Artifact: Apocalypse"] = {
207377,
},
["Destroy Artifact: Deadwind Harvester"] = {
207378,
},
["Destroy Artifact: Scythe of Elune"] = {
207379,
},
["Abbondanza"] = {
207383,
207640,
396720,
396721,
1220518,
1248190,
1251294,
},
["Boccioli Primaverili"] = {
207385,
207386,
},
["Fendente del Dolore"] = {
207387,
212988,
225413,
},
["Destroy Artifact: Assassination Rogue"] = {
207388,
},
["Destroy Artifact: Subtlety Rogue"] = {
207389,
},
["Destroy Artifact: Elemental Shaman"] = {
207390,
},
["Destroy Artifact: Enhancement Shaman"] = {
207391,
},
["Destroy Artifact: Restoration Shaman"] = {
207392,
},
["Destroy Artifact: Affliction Warlock"] = {
207393,
},
["Destroy Artifact: Demonology Warlock"] = {
207394,
},
["Destroy Artifact: Destruction Warlock"] = {
207395,
},
["Destroy Artifact: Arms Warrior"] = {
207396,
},
["Destroy Artifact: Fury Warrior"] = {
207397,
},
["Destroy Artifact: Protection Warrior"] = {
207398,
},
["Totem del Risveglio Ancestrale"] = {
207399,
},
["Vigore Ancestrale"] = {
207400,
207401,
},
["Pietra della Magia di Kel'danath"] = {
207402,
207404,
207862,
223622,
223768,
224552,
224553,
},
["Withered Guardian Aura Timer"] = {
207403,
},
["Destroy All Artifacts"] = {
207405,
},
["Intagliatore d'Anime"] = {
207407,
214740,
214743,
216188,
216192,
216196,
216218,
},
["Corruzione: Follia"] = {
207409,
},
["Nova del Vuoto"] = {
207410,
207439,
224055,
271724,
274842,
302319,
329740,
446858,
446859,
1233962,
1234195,
},
["Zakajz Phase 2 Handler"] = {
207414,
},
["Area Trigger Cylinder Increment Scale Test"] = {
207415,
},
["Marchio dell'Incubo"] = {
207419,
},
["Ping Tyrande 5"] = {
207425,
},
["Ping Tyrande 6"] = {
207426,
},
["Tyrande Ride AshAlah"] = {
207427,
},
["Magnum Opus di Xavaric"] = {
207428,
207472,
},
["Avvizzito Ammaliato"] = {
207429,
},
["Energia 100%"] = {
207430,
285891,
},
["Equipaggiamento G'hanir Corrotto"] = {
207431,
},
["Create Corrupted G'Hanir Backup"] = {
207432,
208482,
},
["Energia 50%"] = {
207434,
},
["Temp Cleansing Orb Visual"] = {
207435,
},
["Charm Removed Stun"] = {
207436,
},
["Energia 75%"] = {
207437,
},
["Calzari di Aggramar"] = {
207438,
226974,
1221407,
1221408,
},
["Assorbimento Energia"] = {
207448,
207459,
211692,
},
["Credit - Breach Absorbed"] = {
207449,
211693,
},
["Faglia Sacra"] = {
207452,
},
["Cosmetic Dissolve"] = {
207454,
},
["Apparizione Seme dell'Incubo"] = {
207455,
},
["Spore dell'Incubo"] = {
207458,
223423,
223427,
228509,
},
["Semina dell'Incubo"] = {
207460,
207471,
},
["Hunting Wager"] = {
207461,
207473,
},
["Riempimento Ira Sacra"] = {
207477,
},
["Health At 35%"] = {
207479,
},
["Trigger at Health 35%"] = {
207480,
},
["Teletrasporto dal Viaggio dello Spirito"] = {
207483,
},
["Cancel Bear Form"] = {
207484,
},
["Abandon Aura Cancels"] = {
207485,
225350,
},
["Hunting Challenge Complete"] = {
207489,
},
["Sovraccarico Cronometrico"] = {
207491,
},
["Vuoto Concentrato"] = {
207492,
244817,
244823,
244828,
244832,
244859,
244861,
244862,
},
["Espulsione Energia"] = {
207493,
393599,
393602,
},
["Credit - Energy Expelled"] = {
207494,
},
["Risveglio Ancestrale"] = {
207495,
207498,
382309,
382311,
465022,
465023,
465024,
},
["Vuoto Concentrato Sovraccaricato"] = {
207496,
},
["Entrata Cannone"] = {
207497,
},
["Esplosione Arpione"] = {
207499,
207500,
207504,
},
["Esplosione Vilspargitore"] = {
207508,
},
["Riordino"] = {
207513,
207531,
},
["Trigger at Health 65%"] = {
207515,
},
["Health At 65%"] = {
207517,
},
["Trigger at Health 90%"] = {
207518,
},
["Health At 90%"] = {
207519,
},
["Anello con Sigillo a Occhio di Gatto"] = {
207523,
},
["Odio Interminabile"] = {
207528,
213479,
213480,
},
["Credit - Any Needle Destroyed"] = {
207529,
},
["PH - Penance Mana Cost Reduction"] = {
207538,
},
["Raggi"] = {
207544,
337710,
},
["Diadema di Dragonfuoco di Darckli"] = {
207547,
},
["Tolleranza al Dolore"] = {
207549,
},
["Teletrasporto: Volta del Nexus"] = {
207551,
207901,
208013,
211719,
},
["Trance di An'juna"] = {
207555,
},
["Guardia di Uther"] = {
207558,
207559,
},
["G'hanir, l'Albero Madre"] = {
207560,
},
["G'hanir"] = {
207561,
207562,
207563,
},
["Rupe Stridente"] = {
207571,
207572,
},
["Depredazione Cadavere"] = {
207577,
207590,
224063,
},
["Richiamo dell'Albero Madre"] = {
207582,
207583,
},
["Aumento Conoscenza Artefatto"] = {
207586,
219978,
227852,
236302,
236477,
236488,
236489,
236490,
240745,
243176,
243177,
243178,
243182,
243183,
243187,
245133,
},
["Ilterendi, Corona Ingioiellata di Lunargenta"] = {
207587,
207589,
},
["Creazione Feticcio Malefico"] = {
207596,
},
["Update Player Zone Auras"] = {
207597,
},
["Immortalità di Heathcliff"] = {
207599,
},
["Oggetto Immortale"] = {
207603,
},
["Luce di Brandicenere"] = {
207604,
},
["Kill Credit: \"Apex Predator\""] = {
207605,
},
["Forza di Ferren Marcus"] = {
207614,
},
["Dono della Val'kyr Dorata"] = {
207628,
378279,
393879,
},
["Passo Ingannatore"] = {
207629,
207706,
},
["Todd Borden Tribute - Spell Visual"] = {
207632,
},
["Sussurro del Nathrezim"] = {
207633,
207635,
},
["Risveglio dal Sogno"] = {
207634,
207636,
207814,
},
["Evocazione: Cucciolo Feroce"] = {
207638,
},
["Summon Tak-Tak's Kite (TO Jade Forest 1)"] = {
207641,
},
["Summon Tak-Tak's Kite (TO Jade Forest 2)"] = {
207651,
},
["Summon Courier after Scenario"] = {
207653,
},
["Ferite dell'Incubo"] = {
207662,
},
["Bagliore dell'Incubo"] = {
207663,
},
["PH - Mind Blast Refreshes Shadow Word: Pain"] = {
207664,
},
["Sigilli Concentrati"] = {
207666,
},
["Summon Clone"] = {
207668,
},
["Cacciadrachi"] = {
207670,
207671,
},
["Presenza del Guardiano"] = {
207672,
},
["Individuatore d'Energia"] = {
207677,
229929,
234632,
236630,
236633,
236634,
239338,
268745,
287213,
287243,
296465,
348739,
},
["Discesa nel Trono delle Maree"] = {
207683,
},
["Viticci Magici"] = {
207686,
},
["Evocazione: Totem dei Viticci Magici"] = {
207687,
},
["Caserma"] = {
207688,
218416,
227295,
282317,
285158,
},
["Evocazione: Ursol"] = {
207691,
},
["Cinidaria, il Simbionte"] = {
207692,
},
["Assalto del Simbionte"] = {
207694,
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
["Disoscuramento"] = {
207703,
},
["Apparizione Lupi"] = {
207708,
},
["ChannelCastDirected"] = {
207710,
},
["Sanguinite"] = {
207711,
207757,
209984,
211664,
211682,
1218128,
1224133,
},
["Incremento Livello Oggetti"] = {
207713,
208142,
211996,
211997,
240855,
240857,
240858,
428324,
436448,
436449,
436450,
436451,
436452,
436453,
436454,
440514,
440538,
1219105,
},
["Testimonianza del Vuoto"] = {
207720,
},
["Tocco Doloroso delle Gemelle"] = {
207721,
207724,
237373,
},
["Zaino del Viaggiatore"] = {
207725,
},
["Kill Credit: Kira Iresoul"] = {
207726,
209987,
},
["Dardo Nauseabondo"] = {
207729,
},
["I Got What You Mead!"] = {
207733,
},
["Infusione di Fango"] = {
207734,
},
["Cosmetic - Combat Attack 2HL - With Impact"] = {
207735,
},
["Duello d'Ombra"] = {
207736,
207756,
210558,
},
["Rovina e Tenebre"] = {
207737,
},
["Bruciato Vivo"] = {
207739,
207760,
},
["Chiave di Kalyndras"] = {
207745,
},
["Event - Azuregos Freed"] = {
207746,
},
["Ping Storm Drake"] = {
207749,
207751,
},
["Event - Azuregos Healed"] = {
207750,
},
["Trasformazione di Azuregos"] = {
207752,
207763,
207897,
},
["Evocazione: Azuregos"] = {
207754,
207755,
207838,
211724,
211725,
},
["Conversation - Azuregos Greeting"] = {
207758,
},
["Controllo Sanguinite"] = {
207761,
209985,
},
["Siero dell'Incubo"] = {
207764,
},
["Cuore di Pietra di Ayala"] = {
207767,
},
["Impatto del Vuoto"] = {
207768,
207813,
448065,
448066,
448071,
1220608,
1220611,
1220614,
1223166,
1223167,
1233881,
1233882,
1233903,
1233905,
1233943,
1234077,
1234078,
1234090,
1247615,
1247616,
1248084,
1262086,
1262087,
1277775,
1279518,
1279805,
1288181,
},
["Liberazione del Grigio"] = {
207774,
207828,
},
["Furia di Fujieda"] = {
207775,
207776,
},
["Rabbia di Ceann-Ar"] = {
207779,
207780,
},
["Rituale dei Venti"] = {
207781,
},
["Conversation - Azuregos Trapped"] = {
207782,
207783,
207784,
207785,
207786,
},
["Conversation - Azuregos Freed"] = {
207787,
207788,
207789,
207790,
211721,
211726,
},
["Ping Azuregos - Run to Librarium"] = {
207793,
208029,
},
["Evocazione: Allari la Mangiatrice d'Anime"] = {
207795,
},
["Evocazione: Avversario"] = {
207796,
207823,
207829,
253669,
255336,
262608,
},
["Event - Energy Boss Pre-Spawn"] = {
207797,
},
["Event - Energy Boss Spawn"] = {
207798,
},
["Catturato dall'Oscurità"] = {
207801,
},
["Segnale"] = {
207806,
430917,
430940,
432261,
433512,
445793,
449914,
463116,
463117,
463118,
463119,
463120,
463121,
463122,
463123,
463124,
463126,
463127,
463128,
466589,
470688,
1225396,
1225439,
1230307,
1233774,
1238784,
1246133,
1256927,
1321643,
},
["Trigger at Health 40"] = {
207808,
},
["React - Health Over 40"] = {
207809,
},
["Tonico della Notte Solenne"] = {
207815,
208182,
210385,
215224,
},
["Pistol Aura"] = {
207817,
},
["Vincolo di Forza"] = {
207819,
207850,
},
["Boost 2.0 - Temp - Damage Compensation"] = {
207822,
},
["Grande Trigono"] = {
207831,
},
["Congiunzione"] = {
207832,
},
["Ping Azuregos - Run to Rift"] = {
207836,
},
["Conversation - Rift"] = {
207837,
211763,
},
["Event - Rift Reached"] = {
207839,
},
["Ping Azuregos - Post-Librarium RP"] = {
207840,
},
["Guanti Lunghi di Elettroscaglie di Kakushan"] = {
207841,
207844,
},
["Mani Sacrificate di Kargath"] = {
207845,
207846,
},
["Vilpicchiata"] = {
207847,
},
["Corruzione Oscura"] = {
207853,
295155,
300709,
307516,
},
["Seconda Prova"] = {
207858,
},
["Scarica Oscura"] = {
207859,
},
["Sisma"] = {
207863,
369611,
1250766,
1250767,
1250959,
},
["Aura della Tempesta"] = {
207864,
207869,
207875,
376052,
},
["Sbruffoneria"] = {
207867,
},
["Adam's Hunter's Mark Aura Player Name"] = {
207874,
},
["PH - Blocks Generate Rage"] = {
207877,
},
["PH - Blocks Generate Rage - Energize"] = {
207878,
},
["Recupero Ampolla"] = {
207882,
208364,
},
["Trasformazione Spettro"] = {
207884,
},
["Cristallino"] = {
207885,
309463,
},
["Erunak and Murky Meet"] = {
207894,
},
["Ping Azuregos - Nexus Portal RP"] = {
207896,
},
["PH - Radiance Heals More and Applies Full Duration Atonement"] = {
207898,
},
["Create Shipment - Troop - Monk - Niuzao - Ox Initiate"] = {
207899,
},
["Richiamo Truppe - Studente di Niuzao - Iniziato dello Yak"] = {
207900,
},
["Evocazione: Bersaglio Difesa"] = {
207902,
},
["Getto di Lava Spezzaghiaccio"] = {
207904,
},
["Lea Party Member"] = {
207905,
208528,
},
["Aft Rope Beam Beam"] = {
207910,
},
["Discorso di Mezza Nube"] = {
207911,
},
["Apparizione Bilaal"] = {
207916,
},
["Bordata di Piaga"] = {
207920,
207978,
},
["Ping Tyrande 7"] = {
207921,
},
["Fore Rope Beam Beam"] = {
207922,
},
["Summon Tak-Tak's Kite (TO Wandering Isle 1)"] = {
207924,
},
["Summon Tak-Tak's Kite (TO Wandering Isle 2)"] = {
207928,
},
["Imp Hands State"] = {
207929,
},
["Spellbar Aura: Metal Bar"] = {
207931,
},
["Pietralacrima di Elune"] = {
207932,
},
["Boost 2.0 [Rogue|Assn] - Advanced Combat B - Watcher"] = {
207933,
},
["Versamento Scoria"] = {
207934,
},
["Spellbar Aura: Molten Slag"] = {
207935,
},
["Spellbar Aura: Mold"] = {
207936,
},
["Ursol"] = {
207937,
},
["Edraith, Vincoli di Aglaya"] = {
207943,
},
["Light's Wrath Default"] = {
207945,
},
["Assalto Oscuro di Sacrolash"] = {
207952,
207953,
337111,
386986,
},
["Fiamme dell'Ammonimento"] = {
207960,
},
["Kill Credit: The Grey One"] = {
207962,
},
["Scintilla d'Ira"] = {
207966,
},
["Scheggia di Exodar"] = {
207970,
},
["Rabbia Concentrata"] = {
207982,
},
["Nube dell'Ombra"] = {
207986,
207987,
},
["Criteria: Barracks #1"] = {
207989,
},
["Cancel Aura: Barracks #1"] = {
207990,
},
["Presenza di Mayla Alto Monte"] = {
207992,
},
["Light's Wrath Controlled"] = {
207993,
207996,
},
["Occhio della Distorsione Fatua"] = {
207994,
},
["Fuoco della Distorsione Fatua"] = {
207995,
},
["Catene Ghiacciate"] = {
207997,
208003,
232730,
414191,
414192,
},
["Brivido della Distorsione Fatua"] = {
207998,
},
["Folgore della Distorsione Fatua"] = {
207999,
},
["Inizio della Prova"] = {
208000,
228814,
},
["Potere in un'Ampolla"] = {
208002,
246978,
},
["Create Shipment - Troop - Monk - Xuen - Tiger Initiate"] = {
208016,
},
["Richiamo Truppe - Studente di Xuen - Iniziato della Tigre"] = {
208017,
},
["Create Shipment - Troop - Monk - Chi-Ji - Crane Initiate"] = {
208018,
},
["Richiamo Truppe - Studente di Chi-Ji - Iniziato della Gru"] = {
208019,
},
["Ping Tyrande 6.5"] = {
208020,
},
["Kill Credit: Ritssyn Flamescowl"] = {
208021,
211645,
},
["Evocazione: Mayla"] = {
208022,
208023,
},
["Evocazione: Cielo Grigio"] = {
208024,
208025,
},
["Vincolo del Vuoto"] = {
208026,
316635,
1243863,
1243881,
1246349,
1246350,
1255390,
1269545,
},
["Eclissi di Katsuo"] = {
208045,
},
["Vilbile"] = {
208049,
251018,
},
["Segreto di Sephuz"] = {
208051,
208052,
226262,
228005,
234867,
236763,
},
["Evocazione: Kal"] = {
208053,
},
["Rilascio Cronometrico"] = {
208061,
},
["Evocazione: Animali"] = {
208062,
},
["Evocazione: Angus Pugnoferreo"] = {
208063,
208417,
},
["Luce di T'uure"] = {
208065,
210807,
},
["Evocazione: Orso"] = {
208066,
210585,
423783,
471990,
471993,
1225858,
},
["Distruzione Artefatto: Ira della Luce"] = {
208067,
},
["Cancel Summon Bear"] = {
208070,
208074,
208077,
},
["Evocazione: Grifalco"] = {
208073,
},
["Evocazione: Felino"] = {
208076,
329850,
329851,
329885,
329888,
423802,
},
["Demone dell'Ombra Parassitico"] = {
208079,
208641,
210425,
221087,
221089,
},
["Fasciature d'Assalto di Rhonin"] = {
208080,
208081,
},
["Evocazione: Sylara Cuortetro"] = {
208084,
},
["Credit - Portal Taken"] = {
208087,
},
["Fendente di Ombrogelo"] = {
208088,
},
["Stratagemma Senza Tempo"] = {
208091,
},
["Kill Credit: Shinfel Blightsworn"] = {
208092,
},
["Adelee Speaks with Erunak"] = {
208096,
},
["Immagine di Kalec"] = {
208097,
},
["Tocco Bruciante di Koralon"] = {
208099,
},
["Enter Combat Conversation"] = {
208104,
243034,
},
["Near Start Conversation"] = {
208105,
},
["Middle Conversation"] = {
208106,
},
["Near End Conversation"] = {
208107,
},
["Ysera Death Conversation"] = {
208108,
},
["Conversation - Nexus-Prince"] = {
208110,
208111,
208112,
208113,
},
["Arrabbiata"] = {
208115,
},
["Molto Arrabbiata"] = {
208117,
},
["You're Just Making It WORSE!"] = {
208122,
},
["Cancel Tracking Aura"] = {
208124,
228351,
232891,
241335,
},
["Shared Legion Invasion Complete/Abandon Spell"] = {
208129,
},
["Evocazione: Cristallo d'Attenuazione"] = {
208132,
208136,
},
["Shared Legion Invasion Complete/Abandon Spell 2"] = {
208138,
},
["Inizio"] = {
208144,
211066,
271648,
271941,
272068,
292066,
342976,
368837,
368839,
370441,
410534,
421539,
423655,
423733,
423812,
424179,
424511,
425367,
425797,
425877,
426103,
431564,
432906,
432960,
449599,
449600,
449601,
449602,
449603,
449649,
452135,
452140,
452141,
452159,
1217943,
1230122,
1246458,
1248314,
1248315,
1248316,
1279986,
1317905,
1327605,
1327635,
1327636,
1327637,
},
["Send Start"] = {
208145,
228476,
},
["Presa di Dama Vashj"] = {
208146,
208147,
},
["Spirit Journey Fade In"] = {
208150,
},
["Cancel T1 Tracking Aura"] = {
208152,
},
["Kill Credit: Ernest Carlisle"] = {
208153,
},
["Pittura di Guerra"] = {
208154,
},
["Cancel Summon Attenuating Crystal"] = {
208155,
},
["Teletrasporto: Mesa"] = {
208156,
},
["Spirit Journey Fog"] = {
208160,
},
["Draugr, Cinturone del Re Imperituro"] = {
208161,
224166,
},
["Teletrasporto: Mausolea"] = {
208162,
},
["Idromele della Tempesta"] = {
208163,
208169,
208187,
218569,
218574,
233192,
},
["Rilascio Ampolla"] = {
208164,
},
["Rottura Legami"] = {
208171,
},
["Presa di Illidan: Lancio"] = {
208173,
},
["Peso della Terra"] = {
208177,
},
["Barrens - Rescue Site #1"] = {
208178,
208180,
},
["Shared Completion/Abandon Spell 2"] = {
208183,
},
["Shared Completion/Abandon Spell 1"] = {
208184,
208311,
},
["Capra Cornogrigio"] = {
208185,
},
["Presenza Oscura"] = {
208186,
208196,
216264,
216265,
368986,
1227624,
},
["TEMPLATE - Hearth Return Tech"] = {
208188,
},
["Acchiappasogni di Smeraldo"] = {
208190,
224706,
},
["Essenza dell'Infusione"] = {
208191,
},
["Moschetto di Scarto"] = {
208193,
},
["Rabbia Isolata"] = {
208194,
208201,
208203,
208211,
},
["Capra Legata"] = {
208198,
},
["Energia Vile Manipolata"] = {
208199,
},
["Rimozione Corda"] = {
208204,
262576,
453125,
},
["Muta Intatta di Nazjatar"] = {
208207,
},
["Stivali di Ailuro"] = {
208209,
226014,
},
["Save Hiro Event"] = {
208212,
208233,
208234,
208235,
208236,
},
["Previdenza di Norgannon"] = {
208213,
208215,
234797,
236373,
236374,
236375,
236380,
236430,
236431,
1221409,
1221410,
1221413,
1221414,
1221415,
},
["Presa di Arisec"] = {
208218,
208219,
},
["Saggezza di Aman'thul"] = {
208220,
208221,
214062,
},
["Fendente di Sciabola"] = {
208222,
208223,
224807,
257616,
294741,
1233918,
},
["Raffica di Moschetto"] = {
208226,
208227,
},
["Doppia Determinazione"] = {
208228,
},
["Conversation: Give Elixir"] = {
208231,
},
["Summon Hiro: Summon"] = {
208238,
},
["Evocazione: Hiro"] = {
208239,
208421,
},
["Kanthor Talking Head"] = {
208249,
},
["Essenza di G'hanir"] = {
208253,
214845,
218889,
},
["Condotto del Potere Arcano"] = {
208274,
210466,
},
["Infestazione Debilitante"] = {
208278,
},
["Promessa di Elune, Dea della Luna"] = {
208283,
},
["Potere di Elune, Dea della Luna"] = {
208284,
},
["Forma dell'Incubo"] = {
208288,
208289,
},
["Polvere dell'Incubo"] = {
208290,
},
["Mirror Negative Clone"] = {
208293,
},
["Mirror Negative Clone Ride"] = {
208296,
208297,
},
["Death Aura: Rescue Site #1"] = {
208298,
},
["Lame da Guerra degli Aldrachi"] = {
208299,
208300,
208301,
208302,
208325,
225107,
},
["Possessed Murloc Conversation"] = {
208309,
},
["Barrens - Portal #1"] = {
208313,
208314,
},
["Bracciali del Selvatico"] = {
208319,
},
["Sfida di Toranaar"] = {
208323,
},
["Recupero Anello"] = {
208327,
},
["Combat Logger"] = {
208328,
},
["Controllato Mentalmente"] = {
208330,
},
["Aggiunta Veleno"] = {
208331,
208333,
},
["Risucchio..."] = {
208334,
208335,
234072,
234073,
},
["Incastonamento Eterno di Elize"] = {
208342,
},
["Perforazione del Vuoto"] = {
208345,
301395,
1249708,
1252156,
1261246,
1261249,
1262036,
1263730,
1263964,
1263965,
1270184,
1279889,
1279890,
1279931,
1283465,
},
["Richiamo dell'Aquila Scheletrica"] = {
208357,
},
["Eroe dell'Alleanza"] = {
208359,
},
["Impostazione Esplosivi"] = {
208365,
208366,
1264533,
1264627,
},
["Echi del Vuoto"] = {
208369,
208413,
213531,
213534,
213650,
215668,
215669,
215875,
215879,
215906,
215918,
216295,
279157,
317092,
},
["Stage 3 Intro Conversation"] = {
208377,
224967,
},
["Scarto"] = {
208378,
211151,
211154,
328931,
1218638,
1280594,
1280599,
1280623,
1280653,
1280654,
},
["End of Stage Conversation"] = {
208379,
224951,
},
["Trigger at Health 49%"] = {
208381,
},
["Oscurità dei Necronotte"] = {
208392,
250243,
},
["Dying"] = {
208394,
208396,
},
["Evocazione: Li Li Triplo Malto"] = {
208397,
},
["Volontà di Valeera"] = {
208402,
208403,
},
["Ombrogelo Instabile"] = {
208405,
208406,
208409,
},
["Freccia"] = {
208407,
372516,
373099,
373100,
373102,
373103,
373104,
373105,
373115,
373117,
373118,
373119,
},
["Furia Scatenata di Liadrin"] = {
208408,
208410,
},
["Evocazione: Sylara"] = {
208419,
},
["Disc Mount Effect"] = {
208423,
},
["Manto dell'Incubo"] = {
208424,
209951,
209957,
},
["Stage 3 Outro Conversation"] = {
208425,
},
["Aspirazione Magica"] = {
208427,
210241,
436106,
459462,
1257936,
},
["Conversation: Mayla & Ulan 01"] = {
208429,
},
["Conversation: Mayla & Ulan 02"] = {
208430,
},
["Corruzione: Discesa nella Follia"] = {
208431,
},
["Passo del Satiro d'Ombra"] = {
208436,
208440,
224914,
},
["Val'sharah - Tyrande's Choice Scene - JSB"] = {
208444,
},
["Malfurion Kill Credit"] = {
208446,
},
["Graffiasangue"] = {
208451,
208465,
},
["Idolo delle Ombre"] = {
208462,
208463,
},
["Falciata Necrotica"] = {
208470,
},
["Nightmare Aura"] = {
208474,
},
["Sospetto"] = {
208478,
245308,
248709,
254335,
276677,
307006,
309746,
333669,
338580,
351415,
442045,
},
["Evocazione: Concilio"] = {
208479,
},
["Felflame Bug Test"] = {
208481,
},
["The Necrodark - Wrap Up"] = {
208487,
},
["Eroe dell'Orda"] = {
208489,
253081,
},
["Stage 4 Intro Conversation"] = {
208490,
},
["Power in a Vessel 01"] = {
208492,
},
["Power in a Vessel 02"] = {
208493,
},
["Power in a Vessel 03"] = {
208494,
},
["Emersione di Krosus"] = {
208495,
},
["Power in a Vessel - Convesration Trigger"] = {
208497,
},
["Earthquake Camera Shake 3s"] = {
208509,
223751,
},
["Anima Cristallizzata"] = {
208510,
},
["Addio della Legione"] = {
208511,
},
["Stage 4 Krosus Conversation"] = {
208512,
},
["Broken Shore Complete"] = {
208513,
208516,
},
["Generic - Register with Target as Health Listener"] = {
208518,
},
["Generic - Unregister with Target as Health Listener"] = {
208519,
},
["Evocazione: Lea"] = {
208521,
},
["Cancel Lea Aura"] = {
208526,
},
["Sylvanas Attack Conversation - Intro 02"] = {
208530,
},
["Greymane Attack Conversation - Intro 02"] = {
208531,
},
["Greymane Attack Conversation - Outro 02"] = {
208532,
},
["Protettore dell'Impeto"] = {
208534,
},
["Cammino di Smeraldo"] = {
208538,
},
["Baluardo Runico"] = {
208542,
208544,
208547,
209177,
209307,
},
["Hemet Nesingwary - No Pants"] = {
208543,
},
["Spiriti Angosciati"] = {
208545,
208546,
213897,
213898,
216961,
},
["Bubble FX"] = {
208553,
},
["Ping Tyrande 1 (Horde)"] = {
208555,
},
["Ping Tyrande 2 (Horde)"] = {
208556,
},
["Ping Tyrande 3 (Horde)"] = {
208557,
},
["Ping Tyrande 4 (Horde)"] = {
208558,
},
["Summon Elevator Vehicle"] = {
208560,
},
["Ping Tyrande 5 (horde)"] = {
208563,
},
["Ping Tyrande 6.5 (Horde)"] = {
208564,
},
["Uscita dall'Ascensore"] = {
208565,
},
["Essenza Corrompente"] = {
208568,
208569,
317358,
1233526,
1241520,
1242262,
1242264,
1261531,
},
["Varco dell'Incubo"] = {
208573,
208725,
},
["Kanthor Talking Head 1"] = {
208575,
},
["Kanthor Talking Head 2"] = {
208576,
},
["Kanthor Talking Head 3"] = {
208577,
},
["Nemesi"] = {
208579,
208605,
208607,
208608,
208609,
208610,
208611,
208612,
208613,
208614,
270471,
},
["Elevator Camera"] = {
208580,
},
["Mangiando..."] = {
208584,
208585,
},
["Passo dell'Incubo"] = {
208586,
208688,
},
["Teletrasporto: Mutaforma"] = {
208587,
},
["Teletrasporto: Albero Malvagio"] = {
208588,
},
["Teletrasporto: Drago della Pestilenza"] = {
208591,
},
["Teletrasporto: Draghi dell'Incubo"] = {
208592,
},
["Teletrasporto: Xavius"] = {
208593,
},
["Teletrasporto: Cenarius"] = {
208594,
},
["Teletrasporto: Ursoc"] = {
208595,
},
["Cuoio di Pellesalda Conciato"] = {
208596,
},
["Visione Annebbiata"] = {
208597,
},
["Esplosione Corrompente"] = {
208599,
},
["Respiro dell'Incubo"] = {
208620,
},
["Ursoc's Lair: Reached Ursoc Conversation"] = {
208623,
},
["Attivatore Generale"] = {
208624,
263335,
},
["Soffio Dormiente"] = {
208627,
},
["Fumo Dormiente"] = {
208629,
},
["Rare Spawn Affix Selector"] = {
208636,
},
["Sostituzione Cristallo di Kalec"] = {
208638,
},
["Aquila Sentinella"] = {
208643,
},
["_JKL - Absorb Proc Test"] = {
208644,
},
["Esilio dell'Aquila"] = {
208649,
},
["Mal d'Aria"] = {
208651,
},
["Bestia Feroce: Falco"] = {
208652,
208679,
208684,
208819,
240698,
},
["Ondata Putrescente"] = {
208658,
208671,
208672,
},
["Anello Arcanetico"] = {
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
["Teletrasporto: Scorpide di Cristallo"] = {
208660,
},
["Teletrasporto: Anomalia Cronomatica"] = {
208661,
},
["Teletrasporto: Avvistatore Arcano"] = {
208662,
},
["Teletrasporto: Lama Incantata"] = {
208663,
},
["Teletrasporto: Signore del Terrore"] = {
208664,
222909,
222910,
},
["Teletrasporto: Astromante"] = {
208665,
},
["Teletrasporto: Botanico"] = {
208667,
},
["Teletrasporto: Signore della Rovina"] = {
208668,
},
["Teletrasporto: Magistra"] = {
208669,
},
["Teletrasporto: Gul'dan"] = {
208670,
232291,
232292,
},
["Evocazione: Narratore"] = {
208676,
215170,
},
["Push Item - Hide of Dresaron"] = {
208677,
},
["Test Grip"] = {
208680,
},
["Fasce di Luffa"] = {
208681,
},
["Apprendi Medaglione del Gladiatore"] = {
208682,
},
["Medaglione del Gladiatore"] = {
208683,
277179,
336126,
},
["Ruggito Penetrante"] = {
208685,
},
["Elenco di Formule: Incantamenti per Mantelli"] = {
208686,
},
["Dungeon Intro Convo"] = {
208687,
240707,
},
["Boss 03 Defeated Convo"] = {
208691,
},
["Inganno del Signore del Terrore"] = {
208692,
208693,
228224,
},
["Nightmare Spawn Cosmetics"] = {
208694,
},
["Formula: Fulminatore di Faglia"] = {
208698,
},
["Acrimonia di Al'Akir"] = {
208699,
},
["Evocazione: Driade e Treant"] = {
208700,
},
["Uscita dalla Barca"] = {
208702,
208703,
258828,
259019,
},
["Moonbeam State World (3x)"] = {
208704,
},
["Servitù di Malacarne"] = {
208706,
},
["Volontà della Natura"] = {
208707,
},
["Mylune Party Member"] = {
208708,
},
["Lezione di Razuvious"] = {
208713,
},
["Doomhammer Off-hand Appearance Aura"] = {
208715,
},
["Membro del Gruppo Custode"] = {
208716,
},
["Doomhammer Off-hand Active"] = {
208717,
},
["Elenco di Formule: Incantamenti per Anelli"] = {
208718,
},
["Echi della Grande Separazione"] = {
208722,
208723,
336215,
336217,
384087,
384088,
},
["Falciata Devastante"] = {
208724,
},
["Tentacoli dell'Agonia"] = {
208727,
},
["Doomhammer Off-hand Dissolving"] = {
208729,
},
["Vilpredatori"] = {
208736,
},
["Nell'Oscurità"] = {
208737,
360319,
363275,
363276,
},
["Nucleo Caricato di Emalon"] = {
208741,
208742,
},
["Corruzione: Ombre Devastanti"] = {
208748,
208860,
},
["Ping Player Health"] = {
208752,
208753,
},
["Evocazione: Vilpredatori"] = {
208757,
208758,
208759,
208761,
},
["Zampata Selvaggia"] = {
208762,
285893,
285894,
289489,
},
["Redenzione di Nobundo"] = {
208763,
208764,
},
["Update Phase Shift and Despawn Summons (Demon Creator)"] = {
208768,
},
["Fiore"] = {
208773,
211112,
226738,
226744,
226751,
226753,
228292,
},
["Ribilanciatori Elementali"] = {
208776,
208777,
},
["Aura Guardiana dell'Alce"] = {
208781,
},
["Volontà Rinnovata di Koltira"] = {
208782,
208783,
},
["PH - Essence Font Channeled While Moving"] = {
208785,
},
["Uvanimor, l'Anello Non Bello"] = {
208786,
208800,
},
["Maschera della Festa Incantata"] = {
208791,
208824,
1219468,
},
["Distruzione Artefatto: Artigli di Ursoc"] = {
208792,
},
["When Dreams Become Nightmares - Abandon"] = {
208797,
208798,
208799,
},
["Aura della Distorsione"] = {
208801,
208835,
},
["Corrosione d'Anima"] = {
208802,
212140,
228265,
470218,
},
["PH - Soothing Mist Channeling Causes Instant Cast Enveloping Mist"] = {
208804,
208805,
},
["Pietra Runica"] = {
208811,
268500,
277867,
},
["Attivazione Pietra Runica"] = {
208815,
208816,
216204,
},
["Bardatura Improvvisata"] = {
208817,
208820,
},
["Quest Credit for Speaking to Tyrande at Shala'nir"] = {
208818,
},
["Pazzia di Streten"] = {
208821,
208822,
},
["Stabilizzatori Bionici dei Mo'arg"] = {
208826,
},
["Rabbia dei Mezzo-Giganti"] = {
208827,
},
["Rabbia da Giganti"] = {
208828,
},
["Carceriere"] = {
208831,
209593,
212275,
},
["Kill Credit: Crossroads Portal #2"] = {
208832,
},
["Find the Book Credit"] = {
208833,
},
["Speak to Khadgar Credit"] = {
208834,
},
["Formula: Scuoiatura di Legion"] = {
208836,
},
["Birra Imperiale di Gai Plin"] = {
208837,
208840,
383700,
383701,
},
["Contusione Cascante"] = {
208838,
219026,
219027,
219028,
219046,
333939,
},
["Cenedril, Specchio dell'Odio"] = {
208842,
},
["Scolpito nel Tempo"] = {
208861,
210745,
},
["Globo della Notte"] = {
208862,
},
["Allontanamento dal Pozzo Oscuro"] = {
208863,
208865,
208866,
208867,
225485,
},
["Apply Phase"] = {
208864,
283273,
283533,
284299,
284461,
290887,
293978,
293979,
293981,
356700,
},
["Perfidia dei Sin'dorei"] = {
208868,
208871,
242690,
},
["Sensi Incantati"] = {
208874,
},
["Vincolo Runico"] = {
208876,
350212,
350213,
},
["Osservazione Fondamentale"] = {
208878,
387035,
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
["Summon Time Elemental - Slow"] = {
208885,
209005,
},
["Summon Time Elemental - Fast"] = {
208886,
},
["Evocazione: Elementali del Tempo"] = {
208887,
},
["Rigenerazione della Cacciatrice dell'Ombra"] = {
208888,
},
["Creazione Polvere del Tradimento"] = {
208889,
},
["Ripudio dei Mezzo-Giganti"] = {
208892,
},
["Kill Credit: Crossroads Portal #3"] = {
208894,
},
["Passi Vespertini"] = {
208895,
},
["Incantamenti di Albavento"] = {
208896,
},
["Incantamenti di Alynfiam"] = {
208897,
},
["Incantamenti di Driana"] = {
208898,
},
["Arpa"] = {
208900,
371097,
},
["Time Elemental Dies - Slow"] = {
208906,
209881,
},
["Manette dell'Emosuzione di Mannoroth"] = {
208908,
},
["Rabbia Rivitalizzante"] = {
208909,
},
["Vincoli Arcuati"] = {
208910,
208915,
208918,
208924,
208930,
209023,
},
["Time Elemental Dies - Fast"] = {
208911,
209882,
},
["Vista della Sentinella"] = {
208912,
208913,
},
["Change Mode - Time Elemental - Slow"] = {
208914,
},
["Change Mode - Time Elemental - Fast"] = {
208916,
},
["Joel Proxmap Debug"] = {
208919,
},
["Kill Credit: \"Delivering the Goods\" Objective 2"] = {
208921,
},
["Kill Credit: \"Delivering the Goods\" Objective 3"] = {
208922,
},
["Rovina Sicura"] = {
208927,
213394,
},
["Totem della Marea"] = {
208932,
209069,
233487,
},
["Riti degli Sfidanti"] = {
208934,
},
["Ferite Roventi"] = {
208935,
222079,
372860,
},
["Pozzo Oscuro"] = {
208936,
},
["Flame Birth"] = {
208938,
},
["Astromancer Skybox 1"] = {
208952,
},
["Astromancer Skybox 2"] = {
208955,
},
["Boost 2.0 [All] - Begin Scenario"] = {
208956,
},
["Astromancer Skybox 3"] = {
208957,
},
["Fiamme Rivelatrici"] = {
208958,
208959,
208960,
208961,
208962,
},
["Tormenta Rivelatrice"] = {
208965,
208966,
208967,
208968,
208969,
},
["Potenziamento Brace"] = {
208978,
208979,
211111,
},
["Radici di Shaladrassil"] = {
208980,
233665,
},
["Nutrimento di Shaladrassil"] = {
208981,
},
["Sacrificio di Loramus Thalipedes"] = {
209002,
},
["Evocazione: Valeera"] = {
209003,
},
["Conversation 1: Mayruna"] = {
209004,
},
["Evocazione: Elementale del Tempo Veloce"] = {
209007,
211616,
},
["Elenco di Formule: Incantamenti Avanzati per Mantelli"] = {
209009,
},
["Kill Credit: Crossroads Portal #4"] = {
209010,
},
["Elenco di Formule: Mascotte Incantate"] = {
209012,
},
["Elenco di Formule: Incantamenti Avanzati per Anelli"] = {
209015,
},
["Vilscarica Instabile"] = {
209019,
209024,
},
["Assalto Calmante"] = {
209027,
355637,
355638,
},
["Cambio del Tempo"] = {
209030,
},
["Vincoli del Terrore"] = {
209032,
209034,
210449,
210451,
326827,
326831,
346537,
346538,
},
["Insegna di Corvolesto"] = {
209041,
209043,
},
["Conversation 4: Solendra"] = {
209042,
},
["Conversation 3: Mythandros"] = {
209044,
},
["Conversation 2: Mardranel"] = {
209045,
},
["Consunzione di Thal'kiel"] = {
209046,
211714,
211715,
211717,
},
["Owlkitten Perimeter (Spawn)"] = {
209048,
},
["Kill Credit: Crossroads Portal #5"] = {
209049,
},
["[DND] Start"] = {
209050,
},
["Varco Distorto"] = {
209056,
209065,
},
["Musica di Aviana"] = {
209057,
},
["Presenza Profetica"] = {
209058,
281718,
},
["Risveglio Brusco"] = {
209059,
281719,
},
["Evocazione: Val'zuun"] = {
209060,
209830,
},
["PH - Marked Shot Always Hits Current Target"] = {
209061,
},
["Venti di Hyjal"] = {
209062,
209430,
},
["Scherzo di Aviana"] = {
209064,
227139,
},
["Portale: Cittadella degli Squartaombre"] = {
209066,
},
["Nightmare Shroud Allow Interupt"] = {
209079,
},
["Kill Credit: Crossroads Portal #6"] = {
209081,
},
["Assalto Violento"] = {
209082,
},
["Detonazione Visionaria"] = {
209083,
209084,
209120,
},
["Disturbo Arcano"] = {
209085,
},
["Ping Echeyakee"] = {
209096,
},
["Kill Credit: Rescue Echeyakee"] = {
209100,
},
["Trigger Test"] = {
209108,
},
["Schegge dell'Incubo"] = {
209115,
},
["Kill Credit: Rescue Regthar Deathgate"] = {
209119,
},
["Go Up a Time Layer"] = {
209123,
},
["Signore del Terrore"] = {
209127,
209142,
209148,
},
["Innervosito"] = {
209128,
287297,
289186,
456865,
457018,
},
["Varco Infernale"] = {
209129,
211325,
211326,
},
["Comet Test"] = {
209131,
},
["Wave FX"] = {
209132,
},
["Summon Wave (Center)"] = {
209133,
},
["Cosmetic - Layline A"] = {
209137,
},
["Comete"] = {
209141,
},
["Assalto dell'Oscuramento"] = {
209149,
456319,
},
["Illidari Stand: Jace Beam to Demon Ward"] = {
209151,
},
["Summon Wave (Left)"] = {
209155,
},
["Summon Wave (Right)"] = {
209156,
},
["Annerimento Anima"] = {
209158,
},
["Scene: Enter Smolderon Throne"] = {
209159,
},
["Soffio del Serpente"] = {
209162,
272868,
272869,
285176,
285178,
},
["Tempo Lento"] = {
209165,
240479,
306431,
361426,
361427,
},
["Tempo Rapido"] = {
209166,
306427,
361428,
361429,
},
["Travolto dall'Onda"] = {
209167,
},
["Singolarità Diffusa"] = {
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
["Rappresaglia della Verità"] = {
209173,
211984,
},
["Party Costume Vertex"] = {
209175,
},
["Kill Credit: Crossroads Portal #7"] = {
209176,
},
["Runa Proibita"] = {
209182,
209183,
209189,
},
["Spruzzo del Pilastro"] = {
209184,
},
["Kill Credit: Rescue Tinkerer Sniggles"] = {
209185,
},
["Ferite Vilcorrotte"] = {
209190,
},
["Flag Daily Cooldown Tracking Quest"] = {
209197,
},
["Occhio di Tyr"] = {
209202,
214856,
387174,
},
["Party Costume Moth"] = {
209213,
},
["Party Costume Zhevra"] = {
209214,
},
["Trattamento Febbre"] = {
209215,
211353,
221988,
},
["Bastione della Verità"] = {
209216,
},
["Giudizio Severo"] = {
209217,
},
["Consacrazione nelle Fiamme"] = {
209218,
379022,
},
["Vilvortice"] = {
209219,
},
["Risoluto Difensore"] = {
209220,
},
["PH - Dodging An Attack Generates Energy"] = {
209221,
209222,
},
["Dispersione delle Ombre"] = {
209223,
},
["Sincerità Disarmante"] = {
209224,
278076,
},
["Crociato Virtuoso"] = {
209226,
213570,
213571,
213572,
213573,
213574,
239293,
239294,
},
["End Cosmetic Combat Trigger"] = {
209227,
},
["Manette di Bryndaor"] = {
209228,
209232,
},
["Fuori dalle ombre"] = {
209240,
},
["Esilio a Helheim"] = {
209241,
},
["Raggio Delfurico"] = {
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
423746,
423771,
},
["Kill Credit: Defend Gold Road Tower"] = {
209243,
},
["Kill Credit: Rescue Erk"] = {
209253,
},
["Copertura del Corno per Libagioni"] = {
209256,
391370,
},
["Vile Incontenibile"] = {
209261,
},
["Caster Revamp - Precast Animation Test - Mage"] = {
209272,
},
["Caster Revamp - Precast Animation Test - Druid"] = {
209273,
},
["Caster Revamp - Precast Animation Test - Priest"] = {
209274,
},
["Caster Revamp - Precast Animation Test - Warlock"] = {
209275,
},
["Kilt Mistico del Maestro delle Rune"] = {
209280,
209302,
},
["Sigilli Ravvivati"] = {
209281,
},
["Sacrificio del Giusto"] = {
209285,
384820,
},
["Dungeon Workers Intro Rope"] = {
209286,
},
["Rovina Oscura"] = {
209288,
209294,
225898,
},
["Chiaroveggente Nobundo"] = {
209289,
},
["Duplicazione"] = {
209291,
209296,
209297,
1259171,
1259173,
1259174,
1259175,
},
["Eco del Tempo"] = {
209292,
280057,
281224,
281225,
281328,
281629,
},
["Dispersione della Luce"] = {
209293,
},
["Costume da Fenice"] = {
209303,
},
["Foglio di Ghiaccio"] = {
209304,
},
["Lamafatua"] = {
209308,
},
["End Conversation"] = {
209310,
279115,
279117,
},
["Fascione dell'Infinito"] = {
209311,
209316,
281263,
},
["Wave Event Intro Conversation"] = {
209312,
},
["Dungeon Workers Break Rope"] = {
209313,
209314,
},
["Vilbraci"] = {
209317,
209318,
226495,
226506,
226683,
449756,
},
["Purchase the Book Credit"] = {
209321,
},
["Raggio Necrofago"] = {
209325,
209326,
},
["Verità Dolorose"] = {
209331,
209332,
209341,
},
["Nebbia Maledetta"] = {
209333,
209339,
458646,
458648,
},
["Boost 2.0 [Paladin|Ret] - Advanced Combat B - Watcher"] = {
209335,
},
["Boost 2.0 [Paladin|Ret] - Advanced Combat A - Watcher"] = {
209337,
},
["Assorbimento d'Anima"] = {
209342,
209343,
255517,
338676,
},
["Fel Orb Cosmetic"] = {
209344,
},
["Fel Orb Channel"] = {
209346,
},
["Worker Intro Convo"] = {
209347,
},
["Kill Credit: Defend Ratchet"] = {
209348,
},
["Boost 2.0 [Paladin+Priest] - Watch for Shield"] = {
209352,
},
["Boost 2.0 [Paladin+Priest] - On Shield"] = {
209353,
},
["Manie di Grandezza"] = {
209354,
},
["Large Blue Aura with Windfury Base"] = {
209355,
226903,
},
["Pura Magia"] = {
209359,
},
["Intro Sequence Trigger"] = {
209363,
},
["Richiamo delle Val'kyr"] = {
209364,
209375,
350467,
350744,
351288,
351301,
351304,
355597,
355713,
417303,
417329,
417333,
},
["Spawn Cosmetics"] = {
209367,
214746,
217166,
217191,
217250,
240130,
241351,
241353,
245088,
249105,
263443,
295107,
297562,
301016,
302083,
345265,
346791,
},
["Assalto Barcollante"] = {
209370,
356234,
},
["Kill Credit: Rescue Wenikee Boltbucket"] = {
209373,
},
["Boss 01 Intro Convo"] = {
209374,
},
["Rigorosità Paziente"] = {
209376,
},
["Totem della Furia del Vento Passivo"] = {
209386,
},
["Corruzione Colante"] = {
209387,
212855,
226471,
430179,
430183,
430186,
433067,
458017,
},
["Baluardo dell'Ordine"] = {
209388,
209389,
387740,
453043,
},
["Boss 01 Intro Ularogg Cast"] = {
209390,
},
["Kill Credit: Crossroads Portal #8"] = {
209391,
},
["Sigillo del Vincolo"] = {
209393,
319743,
},
["Boss 01 Intro Emerge"] = {
209394,
},
["Anima"] = {
209399,
283999,
291794,
308858,
323674,
413043,
},
["Ping Yowlon - Pushing the Boundaries"] = {
209401,
},
["Kill Credit: Defend Oil Rig"] = {
209403,
},
["Sigillo Magico"] = {
209404,
},
["Intuizione di Oneth"] = {
209405,
209406,
},
["Tracotanza di Oneth"] = {
209407,
},
["Event Trigger w/Validator"] = {
209408,
},
["Globo della Notte Fonda"] = {
209410,
},
["Kill Credit - Arch-Desecrator Malithar"] = {
209411,
},
["PH - Ferocious Bite Refreshes Rake/Thrash Duration Below 25%"] = {
209414,
},
["Startalon Summon w/Validator"] = {
209415,
},
["Mayruna Ping w/Validator"] = {
209416,
},
["Rimedio dei Chioma Ricca"] = {
209418,
},
["Canalizzazione Shivan"] = {
209419,
},
["Polsiere Fradice di Pelleverde"] = {
209420,
209423,
},
["Canalizzazione Missile Shivan"] = {
209421,
},
["Evocazione: Zannargentea"] = {
209422,
},
["Dummy Ping Solendra and Mythandros"] = {
209424,
},
["Creazione Mortaio e Pestello"] = {
209425,
},
["Lancio Nave Fantasma"] = {
209428,
},
["Caster Revamp - Precast Animation Test - Right"] = {
209431,
},
["Caster Revamp - Precast Animation Test - Left"] = {
209432,
},
["Ciclone di Sangue"] = {
209436,
},
["Firework Launcher Anim Switcher"] = {
209437,
},
["Mani Arcane"] = {
209438,
},
["Goccia di Sangue"] = {
209439,
209440,
209446,
277982,
278059,
},
["Text Cooldown"] = {
209442,
},
["Infuso d'Incubo"] = {
209443,
209444,
},
["Canalizzazione di Vilfuoco"] = {
209448,
},
["Pugno in Testa"] = {
209449,
260065,
},
["Manette del Re del Sole"] = {
209450,
},
["Abilità Suprema di Kael'thas"] = {
209455,
},
["Cura del Globo"] = {
209456,
},
["Get Picked Up by Grash"] = {
209457,
},
["dummy string ID"] = {
209458,
},
["Worker Regrets Dropping Rope"] = {
209461,
},
["Uno Contro Tutti"] = {
209462,
429637,
450988,
},
["Spawn Tentacles"] = {
209464,
},
["Sangue Turbolento"] = {
209466,
209467,
},
["Tocco della Corruzione"] = {
209469,
},
["Oculus Instabile"] = {
209470,
209475,
209486,
209491,
209503,
209505,
209506,
},
["Colpi Devastanti"] = {
209472,
},
["Giustiziere di Tyr"] = {
209474,
209478,
378285,
378286,
420426,
},
["Detonazione Selvaggia"] = {
209477,
330409,
},
["Circolo Acquatico"] = {
209479,
},
["Possanza di Thoradin"] = {
209480,
},
["Arpione dei Valarjar"] = {
209482,
209488,
},
["Avanzata Tattica"] = {
209483,
209484,
327832,
328334,
330961,
346528,
},
["Risucchio Magico"] = {
209485,
209490,
},
["Get Stepped On"] = {
209487,
},
["Occhio di Gul'dan Potenziato"] = {
209489,
211107,
211132,
211152,
221728,
221731,
},
["Sfruttamento Debolezza"] = {
209494,
383162,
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
["Distruzione dell'Energia"] = {
209512,
224572,
},
["Worm Eating Corpse"] = {
209513,
},
["Navarogg Blocks Passage"] = {
209517,
},
["Lanterna"] = {
209519,
322726,
},
["Antiche Arti del Misticismo"] = {
209520,
233502,
},
["Evocazione: Mayruna"] = {
209521,
},
["Evocazione: Mardranel"] = {
209522,
},
["Segnalazione..."] = {
209523,
209524,
258830,
258831,
},
["Sentenza di Vita"] = {
209526,
209530,
209547,
},
["Anarchia"] = {
209527,
},
["Luce dei Titani"] = {
209528,
209539,
209540,
378405,
378412,
},
["Evocazione: Sangue Vilcorrotto"] = {
209529,
},
["Lookout Callout Convo"] = {
209531,
},
["Market Intro Convo"] = {
209536,
},
["Segnale della Nave"] = {
209537,
245437,
},
["Pazienza"] = {
209538,
},
["Tocco di Zakajz"] = {
209541,
209933,
},
["Boost 2.0 [Hunter|Beast] - Advanced Combat A - Watcher"] = {
209542,
},
["Boost 2.0 [Hunter|Beast] - Advanced Combat B - Watcher"] = {
209543,
},
["Rogo Potenziato"] = {
209546,
},
["Volontà del Primo Re"] = {
209548,
209553,
},
["Bruciore Persistente"] = {
209549,
425574,
425575,
},
["Boss Death Conversation"] = {
209552,
},
["Concentrazione in Battaglia"] = {
209554,
},
["Trigger Boros"] = {
209555,
},
["Evocazione Periodica: Scheletro 1"] = {
209556,
},
["Evocazione Periodica: Scheletro 2"] = {
209557,
},
["Conversation: Gryan Stoutmantle"] = {
209558,
209875,
209961,
209970,
210021,
210201,
214092,
214102,
217624,
217625,
217630,
217631,
217633,
217635,
217638,
217639,
217653,
217654,
217657,
217658,
217660,
217661,
217662,
217663,
},
["Misure Difensive"] = {
209559,
},
["Infusione Benedizioni"] = {
209562,
209883,
},
["Staffe di Demonacciaio"] = {
209563,
209564,
233043,
},
["Sangue Corrotto di Zakajz"] = {
209566,
209567,
209569,
},
["Rilascio Esotermico"] = {
209568,
209571,
},
["Creazione Pietra di Tahu"] = {
209570,
},
["Fendente del Vuoto"] = {
209573,
209700,
1262335,
1280928,
},
["Emote To Player Failure"] = {
209575,
227053,
},
["Use - Correct Grave"] = {
209576,
},
["Fendente di Strom'kar"] = {
209579,
209732,
209733,
},
["Debug Speed Boost"] = {
209581,
},
["Worm Approach Convo"] = {
209582,
},
["Tè della Concentrazione Zen"] = {
209584,
468430,
},
["Kill Credit: \"Estate Jewelry: Fascinating Fascinators\""] = {
209585,
},
["Evocazione: Segugio Infernale"] = {
209586,
},
["Tempo Compresso"] = {
209590,
209591,
209594,
},
["Tempoparalisi"] = {
209595,
209596,
209623,
},
["Scarica Convergente"] = {
209597,
209598,
209599,
},
["Zakuun"] = {
209600,
209601,
212292,
},
["Impeto di Lama"] = {
209602,
209613,
209667,
211335,
211337,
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
["Immagine del Vento"] = {
209614,
},
["Asportazione"] = {
209615,
},
["Armatura Schiacciata"] = {
209619,
},
["Ripetizione"] = {
209620,
209621,
},
["Psicosi dell'Incubo"] = {
209622,
},
["Boss 03 Intro Mystic Cast"] = {
209625,
},
["Rivelazione di Akaari"] = {
209626,
},
["Summon Creep Area Trigger"] = {
209627,
209631,
209734,
209735,
209880,
209889,
209916,
209917,
210178,
210179,
210404,
210405,
211806,
216126,
216127,
219165,
232868,
234690,
234691,
250816,
255603,
255604,
264691,
272750,
272751,
281849,
300118,
300119,
312475,
312476,
326000,
326001,
351051,
351052,
},
["Burrasca Penetrante"] = {
209628,
209630,
209671,
209675,
210534,
},
["Boss 03 Intro Convo"] = {
209629,
},
["Viaggio per Dalaran"] = {
209633,
209634,
},
["Inquisitore"] = {
209637,
212293,
},
["Conversation - Tomb Corruption - Precast"] = {
209638,
},
["Conversation - Pummeling Tendrils"] = {
209639,
},
["Conversation - Pummeling Tendrils - Precast"] = {
209640,
},
["Boss 03 Intro Emerge"] = {
209641,
},
["Boss 03 Intro Eats Mystic"] = {
209642,
},
["Boa di Fagliaroccia"] = {
209645,
},
["Evocazione: Orik 1"] = {
209652,
},
["Evocazione: Orik 2"] = {
209653,
},
["Evocazione: Orik 3"] = {
209654,
},
["Evocazione: Tahu 1"] = {
209655,
},
["Evocazione: Tahu 2"] = {
209656,
},
["Evocazione: Tahu 3"] = {
209657,
},
["Granpestatura di Aethril"] = {
209658,
},
["Granpestatura di Erbonirica"] = {
209659,
},
["Granpestatura di Fiorvolpe"] = {
209660,
},
["Granpestatura di Fjarnskaggl"] = {
209661,
},
["Granpestatura di Rosa Lucestellare"] = {
209662,
},
["Evocazione: Gorvold 1"] = {
209663,
},
["Granpestatura di Vilpianta"] = {
209664,
},
["Evocazione: Gorvold 2"] = {
209665,
},
["Evocazione: Gorvold 3"] = {
209666,
},
["I am Sharas'dal, Scepter of the Tides"] = {
209668,
},
["Mending the Filter - Take Draughts and Cloth"] = {
209669,
},
["Kill Credit: \"Estate Jewelery: A Braggart's Brooch\""] = {
209673,
},
["Maelstrom Tagliente"] = {
209676,
209678,
209741,
209742,
214980,
214985,
},
["Conversation - Ghost Vrykul Ritual"] = {
209680,
},
["Navarogg Jumps Down Hole"] = {
209682,
},
["Sharas'dal, Scettro delle Maree"] = {
209684,
209685,
},
["Kill Credit: Galius Miremoore"] = {
209686,
},
["DH_Template_Basic"] = {
209688,
},
["Druido dell'Unghia"] = {
209690,
215200,
215202,
215203,
439460,
},
["Esoscheletro Cromatico"] = {
209691,
},
["Scatto d'Ira!"] = {
209694,
209697,
210972,
263571,
1251429,
},
["Confessione Estorta"] = {
209695,
328330,
328331,
},
["Boss 04 Intro Convo"] = {
209698,
},
["Boss 04 Defeated Convo"] = {
209702,
},
["Vrykul Ghost Scene"] = {
209705,
},
["Vincolo di Scaltrezza"] = {
209712,
209713,
},
["Vincolo di Crudeltà"] = {
209717,
209719,
},
["Evocazione: Scoiattolo dell'Incubo"] = {
209724,
},
["Complete Scene - Vrykul Ghost Scene"] = {
209726,
},
["Protettore del Boschetto"] = {
209730,
209731,
},
["Evocazione: Boros"] = {
209737,
209845,
217789,
},
["Akaari Empowerment FX"] = {
209739,
},
["Aura del Lunagufo"] = {
209740,
209746,
},
["Portal Home Conversation"] = {
209743,
},
["Fiamme Rigeneranti"] = {
209744,
209745,
},
["Viltomo"] = {
209756,
211082,
},
["Morso di Faucinere"] = {
209782,
209783,
209784,
209786,
220901,
426591,
426592,
426593,
1269217,
1269674,
1309274,
1309309,
},
["Freccia Congelante"] = {
209789,
209790,
},
["T.N.T."] = {
209793,
},
["Ping NPCs for Defeat"] = {
209796,
},
["Zanne del Divoratore"] = {
209809,
209810,
209816,
209817,
209818,
209819,
},
["Arcane Shield State (Pink)"] = {
209811,
},
["Ping Azuregos"] = {
209821,
},
["Urto Ragnetto"] = {
209829,
246449,
311575,
},
["Arcane Web Beam (Boss)"] = {
209833,
},
["Arcane Web Beam (Trash)"] = {
209834,
},
["Anima di Akaari"] = {
209835,
209836,
209837,
212204,
},
["Dispersione Ardente"] = {
209839,
},
["Boros Arrives"] = {
209844,
},
["Raffica di Ghiaccio"] = {
209846,
209847,
209848,
210996,
211001,
211003,
},
["Cancel Boros"] = {
209850,
},
["Ferita Necrotica"] = {
209858,
223929,
233409,
356528,
357610,
458212,
},
["Supporto"] = {
209859,
},
["Piuma Vulcanica"] = {
209860,
209861,
209862,
357707,
357708,
371789,
},
["Forza di Gravità"] = {
209863,
209864,
209865,
209866,
},
["Vento Trasversale"] = {
209867,
209868,
216748,
216749,
},
["Cristalli del Carrello Minerario"] = {
209876,
},
["Doug Test - Teleport"] = {
209877,
},
["Custom AI - Player Aura"] = {
209878,
},
["Creazione Capello di Khadgar"] = {
209886,
},
["Serving Platter Male"] = {
209887,
216452,
},
["Corsa all'Ingresso"] = {
209888,
},
["Abandon Quest - Prot Paladin"] = {
209890,
209891,
},
["Evocazione: Ampolla Attiva"] = {
209894,
},
["Force Cast Summon Vessel"] = {
209896,
},
["Maschera da Servo"] = {
209898,
},
["Serving Platter Female"] = {
209901,
216450,
},
["Sacrificio del Fanatico"] = {
209902,
209906,
},
["Ossessione di Grash"] = {
209903,
},
["Tonfo"] = {
209904,
224666,
444477,
444478,
444484,
},
["Sparizione Incubi"] = {
209909,
},
["Materia degli Incubi"] = {
209915,
},
["Passo di Magma"] = {
209920,
209921,
209926,
209930,
216368,
},
["Canalizzazione dell'Incubo"] = {
209925,
225565,
},
["Incubo Strisciante"] = {
209928,
},
["Globuli d'Acqua"] = {
209929,
209931,
209935,
209937,
209938,
209939,
209998,
},
["Evocazione: Globuli d'Acqua"] = {
209934,
},
["Presa dell'Incubo"] = {
209941,
212240,
},
["Move Allies out of Watery Globules"] = {
209942,
},
["Scenario - Summon Orik 1"] = {
209943,
},
["Evocazione: Lespin"] = {
209944,
},
["Scenario - Summon Orik 2"] = {
209945,
},
["Scenario - Summon Orik 3"] = {
209946,
},
["Sfida di Rana"] = {
209949,
},
["Scenario - Summon Cato 1"] = {
209952,
},
["Scenario - Summon Cato 2"] = {
209953,
},
["Scenario - Summon Cato 3"] = {
209954,
},
["Evocazione: Lespin Servo 1"] = {
209955,
},
["Evocazione: Lespin Servo 2"] = {
209956,
},
["Forma Celere: Cervo"] = {
209959,
},
["Liberazione Sylendra"] = {
209962,
},
["Collisione Muro di Cristallo"] = {
209963,
209964,
},
["Apparizione Sangue"] = {
209965,
209966,
255471,
},
["Impulso Asportativo"] = {
209971,
},
["Esplosione Asportativa"] = {
209973,
211799,
},
["Possesso Bicchiere di Vino"] = {
209976,
},
["Controllo Altare di Malorne"] = {
209977,
},
["Evocazione: Broll Orsomanto"] = {
209978,
210183,
212687,
},
["Controllo dei Pensieri"] = {
209983,
},
["Polvere di Mana Preparata"] = {
209988,
},
["Parola del Potere: Espiazione"] = {
209990,
},
["Exit Elevator (Cancel Scene)"] = {
209992,
},
["Cancel Execute Bar"] = {
209996,
},
["Seduto sulla Sedia"] = {
210001,
210518,
271243,
279054,
},
["Aculei Taglienti"] = {
210003,
},
["General Trigger 46 to Hunter NPCs"] = {
210006,
},
["Elisir di Faglia Rinforzato"] = {
210007,
},
["General Trigger 98 to Boss"] = {
210009,
},
["Maintain Boros"] = {
210010,
},
["Attivazione Boros"] = {
210011,
},
["Salvezza dall'Alto"] = {
210016,
},
["Globo Epocale"] = {
210022,
210023,
210024,
210275,
210546,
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
["Scenario - Summon Orik 1a"] = {
210036,
},
["Scenario - Summon Cato 1a"] = {
210043,
},
["Azshara's Power - Abandon Teleport"] = {
210044,
},
["Azshara's Power - Abandon"] = {
210045,
},
["Boost 2.0 [Warlock|Aff] - Advanced Combat A - Watcher"] = {
210051,
},
["Boost 2.0 [Warlock|Aff] - Advanced Combat B - Watcher"] = {
210052,
},
["Benedizione Superiore della Protezione"] = {
210054,
210059,
},
["Set Self to Slumbering Nightmare Phase"] = {
210058,
},
["NPCs Jumps Down Hole of Dungeon Intro"] = {
210061,
},
["Sostituzione Insegna"] = {
210062,
},
["Player Cleared"] = {
210063,
212420,
},
["Entrata nella Dimora delle Ombre"] = {
210064,
212422,
},
["Individua Bestie"] = {
210065,
},
["Teletrasporto: Entroterre"] = {
210066,
},
["Manawraith Cosmetic Channel"] = {
210069,
},
["Boost 2.0 [Warlock] - Pause Regen & Burn Mana"] = {
210070,
},
["_JKL - Live update crash test"] = {
210071,
},
["_JKL - live update crash test 2"] = {
210072,
},
["Teletrasporto: Feralas"] = {
210073,
},
["Energia Antica"] = {
210075,
},
["Skip Fly-In Teleport"] = {
210076,
},
["Rimozione Sigillo di Ysondre"] = {
210078,
},
["Jorach Summoned"] = {
210082,
},
["Bengala della Nonna"] = {
210084,
},
["Before We're Overrun: Doom Commander Beliash Dies 01"] = {
210087,
},
["Before We're Overrun: Taking Power 02"] = {
210091,
},
["Ping Illidari"] = {
210096,
},
["Chiave della Porta della Cella"] = {
210097,
},
["Jace Darkwaver Credit"] = {
210098,
},
["General Trigger 10 to Allies"] = {
210100,
},
["Hidden No More: Fel Lord Caza Dies 01"] = {
210101,
},
["Mercanzie"] = {
210106,
211129,
},
["Hidden No More: Taking Power 02"] = {
210107,
},
["General Trigger 16 to Allies"] = {
210111,
},
["Raduno"] = {
210113,
1219180,
1219181,
},
["Emperor's Gift - Abandon"] = {
210114,
},
["Emperor's Gift - Abandon Teleport"] = {
210115,
},
["Granpestatura di Semi di Yseralide"] = {
210116,
},
["Shadowy Ghost Visual V2"] = {
210118,
},
["Dummy Cone of Cold"] = {
210120,
},
["Esame Secondo Indizio"] = {
210123,
},
["Dummy Frostbolt"] = {
210127,
},
["Lanterna Luminosa"] = {
210129,
211095,
267028,
267044,
},
["Carica Calpestante"] = {
210131,
272272,
277530,
288518,
1255712,
1256086,
1257330,
1299674,
1299675,
1299676,
1299677,
1299679,
},
["Scudo della Verità"] = {
210132,
210133,
399295,
406385,
406395,
1268904,
},
["Mani Ventose"] = {
210140,
},
["Lacrime di Xavius"] = {
210142,
},
["Footprints: Invisible"] = {
210149,
},
["Vomito Tossico"] = {
210150,
210159,
210164,
210166,
217828,
217851,
224719,
},
["Spazzata della Morte"] = {
210152,
210153,
210155,
334107,
393054,
393055,
},
["Footprints: See Aura"] = {
210163,
},
["Creazione Bevanda di Lunastra"] = {
210169,
},
["Kill Credit: Choose a Sixth"] = {
210174,
210175,
},
["Exit the Hall of Shadows"] = {
210176,
},
["Scudo Chiodato"] = {
210177,
213512,
277505,
},
["Riforma del Concilio"] = {
210181,
},
["Colonna di Fuoco e Fiamme"] = {
210182,
},
["Evocazione: Rana Granzoccolo"] = {
210185,
210186,
},
["Abandon Choice"] = {
210188,
},
["Ali della Legione"] = {
210189,
},
["Forma del Vuoto 4"] = {
210196,
},
["Forma del Vuoto 3"] = {
210197,
},
["Forma del Vuoto 2"] = {
210198,
},
["Forma del Vuoto 1"] = {
210199,
},
["Lezzo Infetto"] = {
210202,
},
["Livello di Pazzia 1"] = {
210203,
},
["Livello di Pazzia 2"] = {
210204,
},
["Infested Mind - Immunity Aura"] = {
210207,
},
["Evocazione: Guardiano della Notte"] = {
210208,
210209,
210210,
210211,
},
["Glifo - Sparizione"] = {
210212,
},
["Cosmetic - Tahu Spirit Channeling"] = {
210218,
},
["Conversation: Ritssyn's Speech"] = {
210221,
},
["Acclamazione"] = {
210224,
216474,
241842,
387703,
418836,
419063,
436796,
451432,
451433,
453793,
453801,
453807,
466499,
1266756,
},
["General Trigger 15 to Allies"] = {
210225,
},
["Scarica dell'Incubo"] = {
210227,
210234,
210236,
},
["Zanne Gocciolanti"] = {
210228,
210229,
269788,
1280934,
1280935,
},
["Persistente"] = {
210238,
},
["Teletrasporto: Ulduar"] = {
210240,
292589,
},
["Ragnatela di Dolore"] = {
210242,
210245,
210254,
215288,
215300,
215303,
215307,
218656,
233485,
},
["Conversation: Golarb's Speech"] = {
210244,
},
["Possesso Kaya"] = {
210246,
},
["Despawn All Followers"] = {
210247,
},
["Disattivazione Segnalatore"] = {
210253,
},
["Benedizione del Santuario"] = {
210256,
},
["Paralisi del Vuoto"] = {
210258,
},
["General Trigger 20 to Allies"] = {
210259,
},
["Crescita Arcana"] = {
210260,
},
["Morte dell'Incubo"] = {
210262,
},
["Creazione Pigmento"] = {
210267,
},
["Boss Reveal Scene: Prot Paladin"] = {
210269,
},
["Pergamena Fradicia"] = {
210270,
211087,
},
["Cancel/Complete Scene - Prot Paladin Boss Reveal"] = {
210271,
},
["Antiche Protezioni"] = {
210272,
226021,
227115,
227116,
302664,
},
["Polvere Paralizzante"] = {
210274,
210276,
210381,
},
["Cielo dell'Incubo"] = {
210278,
},
["Incubi Striscianti"] = {
210279,
210280,
226075,
},
["Inizio Ragno"] = {
210284,
},
["Evocazione: Orrore dell'Incubo"] = {
210289,
},
["Rami dell'Incubo"] = {
210290,
210311,
210312,
210315,
210316,
210331,
210337,
214308,
225808,
},
["Trasformazione Ragno"] = {
210292,
225376,
226055,
228523,
},
["Bird Transform"] = {
210293,
226039,
228513,
},
["Favore Divino"] = {
210294,
210303,
460422,
1270916,
},
["Ciclo della Pazzia"] = {
210297,
},
["Boost 2.0 [Hunter|Beast] - Set CD for BW for practice"] = {
210298,
},
["Base di Forma del Vuoto"] = {
210299,
},
["A Ring Unbroken - Abandon Teleport"] = {
210300,
},
["A Ring Unbroken - Abandon"] = {
210301,
},
["Sciame di Rovi"] = {
210302,
},
["Trasporto Ferito"] = {
210304,
355176,
375817,
},
["Canalizzazione Megaghiaccio"] = {
210306,
},
["Forma di Alacupa"] = {
210308,
},
["Dissolvimento Trasformazione"] = {
210309,
},
["Golden Ghost Visual V2"] = {
210310,
},
["Trance del Crepuscolo"] = {
210313,
},
["Vendetta Originaria"] = {
210318,
},
["Aura di Vendetta"] = {
210323,
210324,
288624,
288638,
},
["Tide Behemoth Killed"] = {
210325,
},
["Forma di Aracnide"] = {
210326,
226020,
},
["Scivolatori di Ragnatele"] = {
210327,
210644,
224833,
},
["Glifo - Camaleonte Ferino"] = {
210333,
225532,
},
["Camaleonte Ferino"] = {
210334,
},
["Spine del Terrore"] = {
210340,
210342,
210601,
},
["Guerriero di Luce"] = {
210341,
1273089,
},
["Bocciolo Autunnale"] = {
210343,
},
["Tecnica: Glifo - Fiamme Crepitanti"] = {
210344,
},
["Aura delle Spine del Terrore"] = {
210346,
},
["Evocazione: Micio di Mana"] = {
210348,
},
["Seguace: Zen'tabra"] = {
210349,
},
["Seguace: Naralex"] = {
210350,
},
["Seguace: Broll Orsomanto"] = {
210351,
},
["Seguace: Sylendra Cantorado"] = {
210352,
},
["Join the Party - Jace"] = {
210353,
212211,
},
["Seguace: Alachiara"] = {
210354,
},
["Seguace: Mylune"] = {
210355,
},
["Seguace: Hamuul Totem Runico"] = {
210356,
},
["Seguace: Remulos"] = {
210357,
},
["Ritorno a Dalaran"] = {
210358,
210359,
210360,
211980,
213022,
},
["General Trigger 99 to Allies"] = {
210364,
211697,
},
["Invisibilità?"] = {
210365,
},
["Bird Transform Cast Initial"] = {
210366,
},
["Raccolta Ragnetti"] = {
210367,
},
["Oscurità Prima dell'Alba"] = {
210378,
210391,
},
["Massacro della Luce"] = {
210379,
212629,
},
["Tormento Eterno"] = {
210382,
210384,
210386,
210387,
210406,
210409,
210445,
210456,
210458,
211258,
211259,
211260,
211261,
225653,
292926,
295777,
318449,
318450,
318451,
318464,
350075,
355790,
358962,
},
["Follow Me, Sweet Wee Creature"] = {
210389,
210390,
},
["Evocazione: Avvizzito Prigioniero"] = {
210392,
},
["Evocazione: Drago Fatato"] = {
210393,
},
["Fiasca Avvelenata"] = {
210397,
},
["Rimozione Freccia..."] = {
210402,
},
["Trasformazione Zeryxia"] = {
210403,
},
["Return of the Light - Abandon Teleport"] = {
210419,
},
["Summon Anarys Actor Female"] = {
210420,
},
["Impreparato"] = {
210421,
},
["Return of the Light - Abandon"] = {
210424,
},
["Fiasca del Sogno di Ysera"] = {
210427,
},
["Teletrasporto: Trono del Crepuscolo"] = {
210431,
},
["Summon Anarys Actor Male"] = {
210432,
},
["Teletrasporto: Profondità del Crepuscolo"] = {
210434,
},
["Richiamo Guardiano della Notte Vigile"] = {
210435,
},
["Richiamo Guardiano della Notte dai Piedi Piatti"] = {
210436,
},
["Stop Gul'dan!: Crusher Dies 01"] = {
210439,
},
["Muln Terra Furiosa"] = {
210443,
},
["End of Phase 2"] = {
210457,
},
["Stop Gul'dan!: Taking Power 02"] = {
210461,
},
["Aiuto a Jace"] = {
210468,
},
["Attivazione Cristallo"] = {
210469,
},
["heal10"] = {
210470,
},
["Objective 2 Complete"] = {
210474,
},
["Start Phase 3"] = {
210475,
},
["Maestro della Fuga"] = {
210476,
},
["Unione al Gruppo - Boja"] = {
210481,
212214,
},
["Forged in Fire: Immolanth Dies 01"] = {
210483,
},
["Forged in Fire: Taking Power 02"] = {
210486,
},
["Between Us and Freedom: Bastillax Dies 01"] = {
210493,
},
["Between Us and Freedom: Bastillax Dies 02"] = {
210496,
},
["Between Us and Freedom: Taking Power 02"] = {
210500,
},
["Potere Demoniaco"] = {
210508,
265273,
281870,
1276788,
},
["Marksman Temp Quiver Passive"] = {
210509,
},
["Holy Paladin Temp Libram Passive"] = {
210510,
},
["Objective 3 Boss Slain Convo"] = {
210511,
},
["Phase 3 - Boss Defeated"] = {
210512,
},
["Intrappolamento Spinoso"] = {
211493,
241750,
},
["Evocazione: Prigioniero delle Guardie della Luna"] = {
210513,
},
["Attivazione Viloggetto"] = {
210514,
},
["Cattura del Mana"] = {
210516,
},
["Summon Anarys Quest Boss Male"] = {
210521,
},
["Summon Anarys Quest Boss Female"] = {
210522,
},
["Energizzazione Guardiano"] = {
210523,
},
["Avvelenato!"] = {
210524,
},
["Effetto su Schermo"] = {
210528,
213294,
325311,
346007,
367709,
369625,
},
["Raduno dei Guardiani della Notte"] = {
210543,
210554,
},
["Ping for Anarys Male"] = {
210545,
},
["Ala Tagliente"] = {
210547,
210553,
212842,
212853,
222140,
222142,
222143,
228743,
232747,
317908,
319275,
},
["Aura della Condizione"] = {
210548,
212732,
304219,
305537,
309551,
309559,
315471,
315994,
315998,
317637,
317638,
341899,
},
["Rituale delle Selve"] = {
210552,
},
["Create Shipment - Troop - Warlock - Acolyte - Black Harvest Initiate"] = {
210560,
},
["Richiamo Truppe - Stregone A - Accoliti della Mietitura Oscura"] = {
210562,
},
["Create Shipment - Troop - Warlock - Imp - Imp"] = {
210565,
},
["Richiamo Truppe - Imp - Imp"] = {
210566,
},
["Richiamo Truppe - Vilguardie Demoniache"] = {
210567,
},
["Creazione Spedizione - Truppe - Stregone - Vilguardie Demoniache"] = {
210568,
239376,
},
["Squarcio Netto"] = {
210570,
},
["Potere Ferino"] = {
210571,
},
["Energia di Grigiomanto"] = {
210579,
210583,
},
["Ping for Anarys Female"] = {
210587,
},
["Graffio Profondo"] = {
210593,
},
["Aura Guardiana di Anarys"] = {
210596,
},
["Pulizie di Primavera"] = {
210598,
},
["In Sicurezza"] = {
210600,
},
["Invocatori delle Maree del Pretoriano"] = {
210604,
},
["Spazzata in Cortile"] = {
210605,
},
["Focalizzatore di Jonat, l'Anziano"] = {
210606,
},
["Focus di Jonat"] = {
210607,
},
["Canti della Battaglia"] = {
210608,
210653,
},
["Incubi Distruttivi"] = {
210617,
210619,
216757,
},
["Varco di Smeraldo"] = {
210625,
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
["Radici Indurite"] = {
210638,
},
["Maestria nei Totem"] = {
210643,
226772,
262395,
333925,
},
["Esilio Arcano"] = {
210645,
216414,
},
["Discorso di Malorne"] = {
210647,
},
["Protezione di Grigiomanto"] = {
210650,
210655,
213557,
214274,
},
["Totem della Brace"] = {
210657,
210658,
262398,
262399,
},
["Totem del Vento a Favore"] = {
210659,
210660,
262400,
262401,
},
["Flusso Instabile"] = {
210662,
232072,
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
["Falciata d'Ombra"] = {
210676,
210686,
210687,
1264485,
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
["Fixate Random Target"] = {
210685,
210744,
210746,
},
["Progenie Rossa"] = {
210690,
},
["Progenie delle Linee di Faglia"] = {
210691,
},
["Progenie Viola"] = {
210692,
},
["Progenie Gialla"] = {
210693,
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
["Morso di Grigiomanto"] = {
210702,
},
["Soffocamento d'Ombra"] = {
210703,
},
["Squarcio di Grigiomanto"] = {
210705,
224435,
},
["Ping Shae"] = {
210708,
},
["Furiagelida"] = {
210714,
462816,
462818,
},
["Giudizio Sacro"] = {
210715,
210718,
246973,
253806,
},
["Barriera della Forza"] = {
210716,
1213815,
},
["Frenesia di Grigiomanto"] = {
210722,
210723,
214843,
217363,
217364,
},
["Rituale di Liberazione"] = {
210724,
210763,
210768,
324804,
},
["Tocco del Magus"] = {
210725,
210824,
210833,
321507,
343215,
},
["Marchio di Aluneth"] = {
210726,
211056,
211076,
211088,
214849,
224968,
},
["Rallentamento Diffuso"] = {
210730,
210732,
},
["T'uure"] = {
210733,
210734,
},
["Phase 2 - Crystal Destroyed"] = {
210735,
},
["Boost 2.0 [Shaman|Ele] - Advanced Combat A - Watcher"] = {
210736,
},
["Boost 2.0 [Shaman|Ele] - Advanced Combat B - Watcher"] = {
210737,
},
["Spezzacuori"] = {
210738,
221536,
247517,
290537,
290555,
449447,
},
["Introduzione"] = {
210739,
236382,
236383,
239847,
403714,
1226841,
1281808,
1281978,
},
["Tempesta Statica"] = {
210747,
210748,
210749,
},
["Aspetto della Volpe"] = {
210751,
1219162,
1223907,
},
["Aspetto del Dragofalco"] = {
210752,
},
["Aspetto della Scimmia"] = {
210753,
435533,
},
["Aspetto della Vipera"] = {
210754,
},
["Aspetto del Falco di Ferro"] = {
210759,
},
["Teleport (DND)"] = {
210765,
210767,
210771,
210775,
210776,
210778,
210782,
210785,
210793,
},
["Baccello dell'Incubo"] = {
210766,
},
["Warm Up For Holy Paladin Acquisition Scenario"] = {
210769,
},
["Rituale delle Maree"] = {
210773,
210876,
},
["Abandon Quest - Holy Paladin"] = {
210779,
210784,
},
["Incubo Oscuro"] = {
210780,
210786,
},
["Ricostruzione Oscura"] = {
210781,
249113,
265089,
307569,
},
["Ombre Contorcenti"] = {
210792,
210850,
210863,
210864,
210877,
214434,
221869,
316632,
316642,
316644,
316645,
316647,
316648,
316652,
341629,
342015,
},
["Tuono Nascente"] = {
210804,
},
["Water Aura"] = {
210809,
},
["Tecnica: Granpestatura di Semi di Yseralide"] = {
210810,
},
["Tecnica: Granpestatura di Aethril"] = {
210811,
},
["Tecnica: Granpestatura di Erbonirica"] = {
210812,
},
["Tecnica: Granpestatura di Fiorvolpe"] = {
210813,
},
["Tecnica: Granpestatura di Fjarnskaggl"] = {
210814,
},
["Tecnica: Granpestatura di Rosa Lucestellare"] = {
210815,
},
["Tecnica: Granpestatura di Vilpianta"] = {
210816,
},
["Evocazione: Scala"] = {
210821,
},
["Terremoto del Rituale delle Maree"] = {
210823,
},
["Final Boss Defeated Convo"] = {
210828,
},
["Pesca di Legion"] = {
210829,
271672,
271673,
},
["Final Boss Convo Complete"] = {
210834,
214499,
},
["Sulla Posizione"] = {
210837,
},
["Generic Solo Experience Confirmation Dialogue"] = {
210839,
},
["Profanazione di Razelikh"] = {
210840,
337544,
},
["Ping Ly'leth 03"] = {
210843,
},
["Trattamento Ossa Rotte"] = {
210849,
211926,
221991,
},
["Creazione Carico Truppe - Mago - Apprendisti"] = {
210851,
},
["Paramenti di Acherus"] = {
210852,
210862,
},
["Assalto Elementale"] = {
210853,
},
["Focus Protezione del Serpente"] = {
210855,
247571,
},
["Protezione del Serpente di Vol'jin"] = {
210858,
},
["Vilferita"] = {
210860,
},
["Paraspalle del Maestro Runico"] = {
210867,
},
["Testo dell'Invocazione"] = {
210871,
210872,
},
["Impulso Carico"] = {
210875,
355584,
},
["Richiamo Truppe - Mago - Elementali dell'Acqua"] = {
210878,
},
["Richiamo Truppe - Mago - Apprendisti"] = {
210881,
},
["Richiamo Truppe - Mago C"] = {
210882,
},
["Richiamo Truppe - Cavaliere della Morte - Ghoul"] = {
210883,
},
["Richiamo Truppe - Cavaliere della Morte - Cavalieri d'Ebano"] = {
210884,
},
["Richiamo Truppe - Cavaliere della Morte C"] = {
210885,
},
["Richiamo Truppe - Cacciatore di Demoni - Guerrieri Linguamorta"] = {
210886,
},
["Richiamo Truppe - Cacciatore di Demoni - Adepti Illidari"] = {
210887,
},
["Richiamo Truppe - Cacciatore di Demoni C"] = {
210888,
},
["Richiamo Truppe - Driadi"] = {
210889,
},
["Richiamo Truppe - Druidi dell'Unghia"] = {
210890,
},
["Corno di Jale"] = {
210891,
210983,
},
["Richiamo Truppe - Custodi del Boschetto"] = {
210892,
},
["Richiamo Truppe - Cacciatore - Arcieri"] = {
210893,
},
["Richiamo Truppe - Cacciatore - Braccatori"] = {
210894,
},
["Richiamo Truppe - Cacciatore C"] = {
210895,
},
["Richiamo Truppe - Paladino - Scudieri della Mano d'Argento"] = {
210898,
},
["Richiamo Truppe - Paladino - Cavalieri della Mano d'Argento"] = {
210899,
},
["Richiamo Truppe - Paladino C"] = {
210900,
},
["Richiamo Truppe - Sacerdote - Accoliti"] = {
210901,
},
["Richiamo Truppe - Sacerdote - Zeloti"] = {
210902,
},
["Richiamo Truppe - Sacerdote C"] = {
210903,
},
["Richiamo Truppe - Ladro - Banditi"] = {
210904,
},
["Richiamo Truppe - Ladro - Pirati"] = {
210905,
},
["Richiamo Truppe - Ladro C"] = {
210906,
},
["Richiamo Truppe - Sciamano A - Invocatori della Terra"] = {
210907,
},
["Create Garrison and Confirm Solo Experience Package"] = {
210908,
},
["Richiamo Truppe - Sciamano - Elementali Minori"] = {
210909,
},
["Richiamo Truppe - Sciamano - Ascesi"] = {
210910,
},
["Richiamo Truppe - Guerriero - Aspiranti Valarjar"] = {
210911,
},
["Richiamo Truppe - Guerriero - Signore dello Scudo"] = {
210912,
},
["Richiamo Truppe - Guerriero C"] = {
210914,
},
["Creazione Carico Truppe - Mago - Elementali dell'Acqua"] = {
210915,
},
["Radici Vincolate"] = {
210921,
210946,
},
["Via degli Shandaren"] = {
210924,
},
["Trattamento"] = {
210925,
210926,
381536,
},
["Attacco Furtivo"] = {
210929,
212428,
},
["Fortuna del Birraio"] = {
210930,
},
["Sguardo dell'Incubo"] = {
210931,
219030,
219031,
},
["Cuore d'Ombra"] = {
210932,
212352,
212458,
356235,
},
["Ira di Odyn"] = {
210935,
210937,
211316,
211393,
353012,
354128,
},
["Creazione Spedizione - Truppe - Mago - C"] = {
210936,
},
["Creazione Carico Truppe - Cavaliere della Morte - Ghoul"] = {
210938,
},
["Creazione Carico Truppe - Cavaliere della Morte - Cavalieri d'Ebano"] = {
210939,
},
["Creazione Spedizione - Truppe - Cavaliere della Morte - C"] = {
210940,
},
["Creazione Carico Truppe - Cacciatore di Demoni - Guerrieri Linguamorta"] = {
210941,
},
["Creazione Carico Truppe - Cacciatore di Demoni - Adepti Illidari"] = {
210943,
},
["Creazione Spedizione - Truppe - Cacciatore di Demoni - C"] = {
210944,
},
["Creazione Spedizione - Truppe - Druido - Driadi"] = {
210945,
},
["Sapling Visual"] = {
210947,
},
["Creazione Spedizione - Truppe - Druido - Druidi dell'Unghia"] = {
210949,
},
["Creazione Spedizione - Truppe - Druido - Custodi del Boschetto"] = {
210950,
},
["Creazione Carico Truppe - Cacciatore - Arcieri"] = {
210951,
},
["Creazione Carico Truppe - Cacciatore - Braccatori"] = {
210952,
},
["Creazione Spedizione - Truppe - Cacciatore - C"] = {
210953,
},
["Creazione Carico Truppe - Paladino - Scudieri della Mano d'Argento"] = {
210954,
},
["Creazione Carico Truppe - Paladino - Cavalieri della Mano d'Argento"] = {
210955,
},
["Creazione Spedizione - Truppe - Paladino - C"] = {
210956,
},
["Creazione Carico Truppe - Sacerdote - Accoliti"] = {
210957,
},
["Creazione Carico Truppe - Sacerdote - Zeloti"] = {
210958,
},
["Creazione Spedizione - Truppe - Sacerdote - C"] = {
210959,
},
["Creazione Spedizione - Truppe - Ladro - Banditi"] = {
210960,
},
["Creazione Spedizione - Truppe - Ladro - Pirati"] = {
210961,
},
["Creazione Spedizione - Truppe - Ladro - C"] = {
210962,
},
["Creazione Spedizione - Truppe - Sciamano - A - Invocatori della Terra"] = {
210963,
},
["Creazione Spedizione - Truppe - Sciamano - Elementali Minori"] = {
210964,
},
["Creazione Carico Truppe - Sciamano - Ascesi"] = {
210965,
},
["Creazione Carico Truppe - Guerriero - Aspiranti Valarjar"] = {
210966,
},
["Creazione Carico Truppe - Guerriero - Signore dello Scudo"] = {
210967,
},
["Creazione Spedizione - Truppe - Guerriero - C"] = {
210968,
},
["Kirel Narak"] = {
210970,
},
["Dark Whispers - Abandon - Teleport"] = {
210981,
},
["Dark Whispers - Abandon"] = {
210982,
},
["Occhio del Destino"] = {
210984,
},
["Furia delle Fauci"] = {
210990,
228027,
228032,
228055,
228291,
228300,
228313,
230356,
},
["Guardaspalle di Pietra d'Ossidiana"] = {
210992,
210999,
},
["Barriera della Scintilla Tonante"] = {
210993,
},
["Ping Elder 2"] = {
210997,
},
["Ping Elder 3"] = {
210998,
},
["Ferita Fatua"] = {
211000,
},
["Maschera dell'Immagine Speculare"] = {
211006,
},
["Occhio del Vortice"] = {
211007,
},
["Faction Override"] = {
211021,
223228,
},
["Update Interactions on Heartbeat"] = {
211024,
},
["Anima d'Ombra"] = {
211026,
},
["Ping Elder Reverse Cast 2"] = {
211030,
},
["Ping Elder Reverse Cast 3"] = {
211031,
},
["Zona di Celerità"] = {
211037,
211064,
215131,
215132,
},
["Item - Death Knight T19 Blood 2P Bonus"] = {
211039,
},
["Runa della morte"] = {
211040,
},
["Item - Death Knight T19 Blood 4P Bonus"] = {
211041,
},
["Item - Death Knight T19 Frost 2P Bonus"] = {
211042,
},
["Cancel Ride Vehicle"] = {
211044,
211072,
234101,
},
["Item - Death Knight T19 Frost 4P Bonus"] = {
211045,
},
["Item - Death Knight T19 Unholy 2P Bonus"] = {
211047,
},
["Item - Death Knight T19 Unholy 4P Bonus"] = {
211050,
},
["Item - Demon Hunter T19 Havoc 2P Bonus"] = {
211054,
},
["State Visual Bug"] = {
211055,
},
["Adam's Hunter's Mark Everything"] = {
211059,
},
["Arrivo di Malorne"] = {
211069,
},
["Start Channel"] = {
211070,
},
["Birra di Rosa Lucestellare"] = {
211071,
},
["Urto Essiccante"] = {
211073,
226816,
226821,
},
["Item - Demon Hunter T19 Havoc 4P Bonus"] = {
211074,
},
["Item - Demon Hunter T19 Vengeance 2P Bonus"] = {
211075,
},
["Item - Demon Hunter T19 Vengeance 4P Bonus"] = {
211077,
},
["Luce Confortante"] = {
211080,
},
["Acque Fluenti"] = {
211084,
},
["Potenziamento Lunare"] = {
211091,
292664,
},
["Item - Druid T19 Balance 2P Bonus"] = {
211092,
},
["Fauci delle Ombre"] = {
211099,
},
["Cucina Succulenta"] = {
211102,
},
["Item - Druid T19 Balance 4P Bonus"] = {
211104,
},
["Mani Sporche"] = {
211105,
458422,
},
["Destino di Azeroth"] = {
211106,
},
["Abilità Demoniaca"] = {
211108,
},
["Spore Ombrose"] = {
211110,
},
["Creazione Spedizione - Truppe - Monaco - Celestiali"] = {
211114,
},
["Breccia di Fase"] = {
211115,
},
["Richiamo Truppe - Celestiale"] = {
211116,
},
["Vincolo Spezzato"] = {
211117,
294366,
294369,
294373,
345902,
1219550,
1219551,
1219554,
},
["Fornace Infernale"] = {
211119,
},
["Artigli Maligni"] = {
211123,
215111,
},
["Dimensione Parallela"] = {
211125,
},
["Ira della Legione"] = {
211126,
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
["Occhio della Tempesta"] = {
211127,
263795,
372963,
387620,
404584,
1235836,
1235840,
1239315,
},
["Torneo di Corvonero"] = {
211128,
211197,
211570,
220098,
},
["Determinazione Ferma"] = {
211131,
},
["Polvere Fatata"] = {
211134,
211364,
284260,
319214,
319970,
320067,
323695,
332913,
},
["Venti Malvagi"] = {
211137,
240229,
240238,
264572,
264576,
264604,
355127,
355128,
},
["Item - Druid T19 Feral 2P Bonus"] = {
211140,
},
["Item - Druid T19 Feral 4P Bonus"] = {
211142,
},
["Evocazione: Mago Ubriaco"] = {
211143,
},
["Legame Aperto"] = {
211144,
},
["Item - Druid T19 Guardian 2P Bonus"] = {
211149,
},
["Item - Druid T19 Guardian 4P Bonus"] = {
211150,
},
["Impalato!"] = {
211153,
},
["Trattamento Stabilizzatore"] = {
211155,
211696,
221990,
},
["Richiamo Guardiascaglie"] = {
211157,
211159,
211163,
211164,
211166,
211167,
211175,
211281,
},
["Imp-eratore"] = {
211158,
416230,
},
["Difese Naturali"] = {
211160,
1233585,
},
["50 Mana Antico"] = {
211161,
222929,
},
["Item - Druid T19 Restoration 2P Bonus"] = {
211165,
},
["Creazione Bottiglia di Arcavino Mezza Piena"] = {
211168,
},
["Item - Druid T19 Restoration 4P Bonus"] = {
211170,
232469,
},
["Bicchiere di Arcavino"] = {
211171,
},
["Item - Hunter T19 Beast Mastery 2P Bonus"] = {
211172,
},
["Folata dell'Incubo"] = {
211178,
211180,
211182,
},
["Item - Hunter T19 Beast Mastery 4P Bonus"] = {
211181,
},
["Trova Demoni"] = {
211184,
},
["Congelato nel Tempo"] = {
211187,
229899,
417587,
424924,
},
["Alito Marcio"] = {
211188,
211189,
211192,
211196,
241879,
241881,
273475,
273599,
},
["Scia Distruttiva"] = {
211191,
211198,
1277955,
1277956,
},
["Fenditura Arcana"] = {
211200,
388901,
388902,
1279418,
},
["Arcane Energy Big Fill"] = {
211201,
},
["Evocazione: Scintilla Astrale"] = {
211202,
},
["Fendicarne Arcano"] = {
211204,
211205,
211209,
211217,
211221,
211424,
1277975,
1277978,
1277979,
1277980,
1277981,
1277982,
},
["Arcane Energy Small Fill"] = {
211206,
},
["5P-2x3D Ingaggiato"] = {
211207,
},
["Force Specialization"] = {
211211,
211214,
211215,
211223,
211225,
211226,
211227,
211228,
211229,
211230,
211231,
211232,
211233,
211234,
211235,
211236,
211237,
211238,
211239,
211240,
211241,
211242,
211243,
211244,
211245,
211246,
211247,
211248,
211249,
211250,
211251,
211252,
211253,
211254,
211255,
},
["Re Stromheim"] = {
211212,
211213,
},
["Sacrificabili"] = {
211218,
211219,
228906,
387600,
387601,
},
["Forza Specializzazione"] = {
211222,
292644,
},
["Scaricamento"] = {
211257,
},
["Furbolg Vehicle: Maintain"] = {
211270,
},
["Champions: Summon Vehicle (Furbolg)"] = {
211276,
},
["Boost 2.0 [Warrior|Arms] - Advanced Combat A - Watcher"] = {
211277,
},
["Teletrasporto: da Guerra degli Antici (Val'sharah)"] = {
211278,
234248,
234249,
234250,
},
["Boost 2.0 [Warrior|Arms] - Advanced Combat B - Watcher"] = {
211279,
},
["Raccolta Sangue di Cervo"] = {
211284,
211467,
},
["Kill Credit: Speak to Empyrean Society"] = {
211287,
},
["Nalthanis - Cosmetic Enchanting"] = {
211288,
},
["Artigliata d'Orso"] = {
211290,
211292,
},
["Sangue Risucchiato"] = {
211291,
},
["Bagliore Rovente"] = {
211293,
211296,
211297,
211298,
211299,
211300,
211303,
211304,
211305,
343912,
343913,
410126,
410201,
},
["Arkethrax Pose"] = {
211294,
},
["Night Elf Vehicle: Maintain"] = {
211301,
},
["Champions: Summon Vehicle (Night Elf)"] = {
211302,
},
["Raggio di Forza"] = {
211307,
},
["Tempra Artificiale"] = {
211309,
},
["Q:42128 Abandon"] = {
211312,
},
["Risarcimento dell'Arcivescovo Benedictus"] = {
211317,
211336,
},
["Sarah Test"] = {
211318,
237549,
},
["Restituzione"] = {
211319,
391124,
},
["Debug - Clear Hati Debuff"] = {
211320,
},
["Item - Hunter T19 Marksmanship 4P Bonus"] = {
211322,
},
["Item - Hunter T19 Marksmanship 2P Bonus"] = {
211331,
},
["Sarah Test 2"] = {
211334,
},
["Assalto Frenetico"] = {
211338,
211339,
},
["Item - Hunter T19 Survival 2P Bonus"] = {
211340,
},
["Troubled Air Visual"] = {
211341,
},
["Pressa di Fusione"] = {
211342,
211343,
211901,
212203,
},
["Empyrean Arcane Beam (Cosmetic)"] = {
211350,
},
["Hammer Ghostly Visual"] = {
211367,
},
["Tocco della Vita Corrotto"] = {
211368,
211462,
},
["Evil Butler Ability Callout 01"] = {
211371,
},
["Evil Butler Ability Callout 02"] = {
211372,
},
["Good Butler Ability Callout 01"] = {
211376,
},
["Whirlwind Area Trigger Aura"] = {
211377,
},
["Good Butler Ability Callout 05"] = {
211378,
},
["Item - Mage T19 Arcane 2P Bonus"] = {
211379,
},
["Immagine di Calindris"] = {
211380,
},
["Maniac Ability Callout 01"] = {
211381,
},
["Balzo della Vilfiamma"] = {
211384,
},
["Item - Mage T19 Arcane 4P Bonus"] = {
211386,
},
["Pozza di Vilfiamma"] = {
211387,
211391,
},
["Turbolenza"] = {
211388,
411002,
411003,
1216044,
},
["Alleato Combattente"] = {
211390,
},
["Pietra Pesante"] = {
211392,
211413,
211465,
},
["Item - Mage T19 Fire 2P Bonus"] = {
211394,
},
["Item - Mage T19 Fire 4P Bonus"] = {
211395,
},
["Evocazione: Esilio di Suramar"] = {
211396,
},
["Champions: Summon Vehicle (Dryad)"] = {
211397,
},
["Dryad Vehicle: Maintain"] = {
211398,
},
["In Serie"] = {
211399,
},
["Braci alla Deriva"] = {
211401,
211408,
211412,
224375,
224376,
224377,
402736,
402738,
402742,
402745,
402746,
},
["Item - Mage T19 Frost 4P Bonus"] = {
211404,
},
["Canzone Velenosa"] = {
211405,
},
["Item - Mage T19 Frost 2P Bonus"] = {
211411,
},
["Ritirata Ingannevole"] = {
211414,
211416,
},
["Item - Monk T19 Brewmaster 2P Bonus"] = {
211415,
},
["Item - Monk T19 Brewmaster 4P Bonus"] = {
211417,
},
["Item - Monk T19 Mistweaver 2P Bonus"] = {
211418,
},
["Item - Monk T19 Mistweaver 4P Bonus"] = {
211423,
},
["Item - Monk T19 Windwalker 2P Bonus"] = {
211427,
},
["Item - Monk T19 Windwalker 4P Bonus"] = {
211430,
},
["Richiamo Piumanevosa"] = {
211431,
},
["Maestro delle Combo"] = {
211432,
401299,
401301,
},
["Arcane Barrage (cosmetic)"] = {
211434,
},
["Al'maiesh, Fascia della Speranza"] = {
211435,
211440,
211442,
211443,
},
["Item - Paladin T19 Holy 2P Bonus"] = {
211436,
},
["Item - Paladin T19 Holy 4P Bonus"] = {
211438,
},
["Volontà del Demone Interiore"] = {
211439,
227069,
228240,
},
["Rilascio Pietra"] = {
211441,
},
["Item - Paladin T19 Retribution 2P Bonus"] = {
211444,
},
["Evocazione: Malorne"] = {
211445,
},
["Unione con la Radura"] = {
211446,
211447,
211580,
},
["Item - Paladin T19 Retribution 4P Bonus"] = {
211448,
},
["Roccia Rilasciata"] = {
211458,
211460,
},
["Ping Whirlwind to Move"] = {
211468,
},
["Tocco Sdegnato"] = {
211471,
211472,
211487,
},
["Val'sharah War of the Ancients Aura"] = {
211474,
},
["Tree Vehicle: Maintain"] = {
211479,
},
["Highmountain War of the Ancients Aura"] = {
211481,
},
["Thwen Encounter Transition Self"] = {
211482,
},
["Champions: Summon Vehicle (Tree)"] = {
211483,
},
["Tiro del Tuono"] = {
211484,
211486,
211488,
},
["Malfunzionamento Critico"] = {
211485,
},
["Maestria nei Sigilli"] = {
211489,
},
["Victory Condition Area Aura"] = {
211490,
},
["Recisione Impetuosa"] = {
211494,
},
["Giavellotto dell'Incubo"] = {
211498,
211507,
},
["White Fluffy Cloud Transform"] = {
211500,
},
["Luminosità Globo Sacro"] = {
211502,
},
["Dorothee"] = {
211506,
},
["Solitudine"] = {
211508,
211509,
211510,
221837,
},
["Teletrasporto: Torneo di Corvonero"] = {
211514,
211576,
218880,
},
["Elettromerenda"] = {
211515,
211516,
},
["Troubled Air Victory Reward (Shrine 01)"] = {
211517,
},
["Testa di Latta"] = {
211519,
},
["Test Mastery"] = {
211521,
},
["Strega"] = {
211523,
},
["Romulo"] = {
211524,
},
["Julianne"] = {
211525,
},
["Costume dell'Opera"] = {
211527,
},
["Formula: Malia della Versatilità"] = {
211528,
},
["Sogno di Elune"] = {
211531,
},
["Vessillo dell'Arcanista"] = {
211534,
},
["Divisa Vilcuore"] = {
211536,
},
["Armatura del Predatore di Giganti"] = {
211537,
},
["Armatura dell'Araldo della Legge"] = {
211538,
},
["Divisa Cenariana"] = {
211539,
},
["Armatura dell'Assassino Notturno"] = {
211540,
},
["Paramenti della Profezia"] = {
211542,
},
["Costume Tier 1"] = {
211544,
},
["Cittadini di Dalaran"] = {
211548,
},
["Rivendicazione Morheim"] = {
211549,
211550,
},
["Ammortizzatore"] = {
211551,
211552,
},
["Item - Paladin T19 Protection 2P Bonus"] = {
211553,
},
["Item - Paladin T19 Protection 4P Bonus"] = {
211554,
},
["Raggio di Stabilizzazione"] = {
211555,
292595,
452989,
},
["Item - Priest T19 Discipline 2P Bonus"] = {
211556,
},
["Sguardo della Giustizia"] = {
211557,
243573,
},
["Vilcongelamento"] = {
211559,
},
["Item - Priest T19 Discipline 4P Bonus"] = {
211563,
},
["Raccolta di Rifiuti"] = {
211568,
211569,
},
["Evocazione: Esara Verrix"] = {
211572,
},
["Esara Verrinde è Vicina"] = {
211573,
},
["Divoramento Cristallo"] = {
211574,
},
["Empower Weapon Visual"] = {
211577,
},
["Artefatto in Prestito"] = {
211587,
},
["Generic - Criteria - Complete"] = {
211590,
},
["Borrow Artifact Effect"] = {
211594,
},
["Borrow Artifact Cancel"] = {
211600,
},
["Completion: Survey Says..."] = {
211602,
},
["Objective Complete: Survey Says..."] = {
211603,
},
["Luminosità Sacra Consumata"] = {
211605,
},
["Imbarco"] = {
211607,
250455,
250458,
397762,
399780,
1263246,
},
["Tunnel dei Vermi di Faglia"] = {
211611,
},
["Radici Rigeneranti"] = {
211612,
211619,
},
["Petardi Incantati"] = {
211613,
211814,
211817,
},
["Evocazione: Elementale del Tempo Lento"] = {
211614,
},
["Sequence Conversation"] = {
211621,
},
["Volo: Tempio delle Tempeste"] = {
211623,
211624,
211653,
211655,
},
["Nightmare Ignore Movement Force"] = {
211627,
},
["Conversation Force Cast"] = {
211630,
},
["Abluzione Caotica"] = {
211631,
},
["Buio Infinito"] = {
211634,
},
["Item - Priest T19 Holy 2P Bonus"] = {
211638,
},
["Cast Helpful Spell"] = {
211639,
},
["Item - Priest T19 Holy 4P Bonus"] = {
211640,
},
["Evocazione: Demonio Sfregiato dal Tempo"] = {
211641,
},
["Evocazione: Divoratore Quantistico"] = {
211642,
},
["Complete Event"] = {
211644,
211679,
211892,
213604,
213671,
213684,
213827,
214149,
214150,
214151,
214152,
214153,
214154,
214155,
214156,
214157,
214159,
214160,
214161,
215436,
215437,
215438,
215439,
223916,
223927,
},
["Item - Priest T19 Shadow 2P Bonus"] = {
211646,
},
["Owlkitten Perimeter (Spawn) Tutorial"] = {
211648,
},
["Tocco del Purificatore"] = {
211649,
},
["Launch Order Hall Tech Tree"] = {
211650,
},
["Item - Priest T19 Shadow 4P Bonus"] = {
211654,
},
["Scarica Putrescente"] = {
211656,
242470,
242480,
242489,
242540,
395947,
395949,
395950,
1307700,
},
["Conversation: Eredar Twins"] = {
211660,
},
["Item - Rogue T19 Subtlety 2P Bonus"] = {
211661,
},
["Impresso nel Sangue"] = {
211662,
},
["Item - Rogue T19 Subtlety 4P Bonus"] = {
211663,
},
["Item - Rogue T19 Outlaw 2P Bonus"] = {
211667,
},
["Item - Rogue T19 Outlaw 4P Bonus"] = {
211668,
},
["Arte della Scherma"] = {
211669,
},
["Vincolo del Destino"] = {
211670,
211683,
},
["Item - Rogue T19 Assassination 2P Bonus"] = {
211671,
},
["Carne Mutilata"] = {
211672,
340431,
381672,
394021,
},
["Item - Rogue T19 Assassination 4P Bonus"] = {
211673,
},
["Aculei delle Profondità del Vuoto"] = {
211674,
211675,
211676,
211677,
},
["Catene della Legione"] = {
211684,
211686,
211689,
236727,
},
["Trance Concentrata"] = {
211685,
},
["Rivendicazione Armi..."] = {
211687,
},
["Energia Arcana Instabile"] = {
211691,
211748,
211755,
},
["Vincolato nel Vuoto"] = {
211698,
},
["Boss 1 Trigger"] = {
211700,
},
["Evocazione: Signore dei Demoni"] = {
211701,
434587,
457578,
},
["Seguace: Duca Idraxis"] = {
211707,
211708,
},
["Balzo d'Amore"] = {
211709,
},
["Soffio di Vilfuoco"] = {
211713,
},
["Assign Warlock Spell Bar"] = {
211718,
},
["Discordia di Thal'kiel"] = {
211720,
211727,
211729,
},
["Scintilla Arcana"] = {
211737,
304808,
304809,
304810,
304811,
1270170,
},
["Ascensione Titanica"] = {
211739,
},
["Large Camera Shake"] = {
211741,
},
["Tonante"] = {
211742,
211839,
253694,
},
["Skull of the Eredar - Summon"] = {
211743,
},
["Cosmetic Arcane Energy 1"] = {
211746,
236252,
},
["Cosmetic Arcane Energy 2"] = {
211747,
},
["Sguardo nell'Oscurità"] = {
211749,
},
["Vilpasso"] = {
211752,
211754,
},
["Portale: Argus"] = {
211757,
211758,
},
["Aluneth Default"] = {
211760,
},
["Vildissoluzione"] = {
211762,
232302,
235664,
237765,
256583,
1242137,
1245632,
},
["Recupero Teschio dei Man'ari"] = {
211766,
},
["Echo of Aluneth Spawn"] = {
211768,
},
["Aluneth Controllato"] = {
211770,
211772,
},
["Profezie della Rovina"] = {
211771,
},
["Occhio della Bestia"] = {
211774,
211775,
},
["Rituale dell'Acqua"] = {
211779,
274341,
274343,
287795,
287813,
430686,
},
["Tomo Esotico"] = {
211791,
},
["Lame del Caos"] = {
211796,
211797,
214796,
247938,
},
["Crescita Miracolosa"] = {
211798,
},
["Frammenti Instabili"] = {
211801,
214660,
214661,
214662,
214663,
226279,
423557,
443405,
},
["Cassa dei Naga"] = {
211803,
},
["Eruzione e Manifestazione"] = {
211804,
},
["Summon Creep Area Trigger Periodic, Spawn"] = {
211807,
},
["Creazione Inchiostro"] = {
211808,
},
["Lancio Cassa dei Naga"] = {
211809,
},
["Bruciatura Croccante"] = {
211812,
227108,
406319,
406821,
},
["Conversation: Sisters Controlled"] = {
211815,
},
["Launch Tutorial Breadcrumb"] = {
211818,
211819,
212806,
213938,
214327,
214356,
214361,
215140,
216957,
218673,
218675,
218697,
218698,
},
["Cosmetic - Cataclysm Cast State"] = {
211821,
},
["Esame Libro Esotico"] = {
211822,
},
["General Trigger 10 to Target"] = {
211825,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
