local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "itIT" then return end

local spells = {
["Raggio Trappola del Crepuscolo"] = {
82576,
},
["Reverse Cast Ride Camera Bunny (Seat 4)"] = {
82581,
84318,
},
["Ride Camera - Seat 4"] = {
82582,
94066,
},
["Kraken Camera Bunny Beam"] = {
82583,
},
["Ride Vehicle (Kraken vs Neptulon)"] = {
82584,
},
["Evocazione: Draco di Pietra"] = {
82586,
90287,
},
["Bombe Fumogene Soffocanti"] = {
82589,
},
["Forcecast Summon Drakes"] = {
82590,
},
["Rimuovi Attrezzatura da Campo della Compagnia Bravo"] = {
82591,
82592,
},
["Pessimo Atteggiamento"] = {
82604,
},
["High Priest Venoxis: Summon Balloon (H)"] = {
82605,
},
["High Priest Venoxis: Summon Plane (A)"] = {
82606,
},
["High Priest Venoxis: Teleport Out A"] = {
82607,
},
["Biplano della Lega degli Esploratori"] = {
82609,
},
["Scatto del Verrospino"] = {
82610,
},
["Assalto Vendicativo"] = {
82611,
},
["Orco che Trasporta una Balla di Fieno"] = {
82612,
},
["Balla di Fieno"] = {
82614,
},
["Affondi Focalizzati"] = {
82616,
124982,
124983,
},
["Visuale Portale per le Fauci di Drago"] = {
82620,
},
["Portale di Orgrimmar per le Fauci di Drago"] = {
82621,
},
["Piaga delle Ere"] = {
82622,
82637,
82640,
},
["Rescue the Stonefather... and Flint: Left Hand Chains"] = {
82623,
},
["Rescue the Stonefather... and Flint: Right Hand Chains"] = {
82624,
},
["Generatore di Scudo al Plasma"] = {
82626,
84427,
},
["Forcecast Despawn Trigger"] = {
82628,
},
["Bonus di Attacco alla Torre"] = {
82629,
},
["Consuma Sangue del Dio Antico"] = {
82630,
82634,
82659,
},
["Difesa delle Fiamme"] = {
82631,
},
["Balzo Fiammeggiante"] = {
82635,
223433,
223435,
1298300,
1298301,
1298302,
},
["Fiamme Nascenti"] = {
82636,
82639,
82643,
163284,
282037,
},
["Sauranok Visibile"] = {
82638,
},
["Melma Fiammeggiante"] = {
82644,
94730,
},
["Minidrago d'Elementio"] = {
82645,
84418,
},
["Be Raptor: Freeze Hatchling"] = {
82646,
},
["Weather - Heavy Rain"] = {
82651,
},
["Ride Vehicle (Force Owner to Ride, No Restrictions)"] = {
82653,
88197,
213174,
},
["Sangue Bruciante"] = {
82660,
82662,
96326,
96330,
98957,
105401,
105408,
131040,
143781,
143782,
143783,
143784,
213686,
238988,
353236,
390213,
},
["Infusione Fiammeggiante"] = {
82663,
413977,
},
["Cuore Glaciale"] = {
82665,
82667,
299818,
1247799,
},
["Scudo di Lame"] = {
82671,
},
["Teletrasporto con Errore"] = {
82674,
1220498,
},
["Teletrasporto DND"] = {
82677,
82678,
82679,
82680,
82681,
94962,
95063,
95064,
95065,
95066,
95067,
95068,
95069,
95070,
95071,
95072,
95073,
95074,
95075,
95076,
95077,
95078,
95079,
95080,
95081,
95082,
95083,
95084,
95085,
95086,
95087,
95088,
95089,
95090,
95091,
95092,
95093,
95094,
95095,
95096,
95097,
95098,
95099,
95100,
95101,
95102,
95103,
95104,
95105,
95106,
95107,
95108,
95109,
95110,
95111,
95112,
95113,
95114,
95115,
95116,
95117,
95118,
95119,
95120,
95121,
95122,
95123,
95124,
95125,
95126,
95127,
95128,
95129,
95130,
95131,
95132,
95133,
95134,
95135,
95136,
95137,
95138,
95139,
95140,
95141,
95142,
95143,
95144,
95145,
95146,
95147,
95148,
95149,
95150,
95151,
95152,
95153,
95154,
95155,
95156,
95157,
95158,
95159,
95160,
95161,
95162,
147465,
147467,
147468,
147469,
147470,
147471,
147472,
147473,
147475,
},
["Anello di Ghiaccio"] = {
82691,
91264,
96197,
96369,
113724,
136511,
140376,
140384,
221701,
258406,
285459,
287198,
287199,
288213,
290036,
305501,
321329,
},
["Risucchio delle Maree"] = {
82703,
},
["Morso e Lancio"] = {
82704,
},
["Mistura di Pip"] = {
82705,
91106,
},
["Inizio Teletrasporto di Senzanome"] = {
82709,
128799,
301011,
301062,
},
["Copricapo di Melma"] = {
82710,
},
["Fuggi nell'Ombra"] = {
82715,
},
["Genera Prole d'Acqua"] = {
82718,
82719,
},
["Reverse Cast Ride Vehicle (HC) on Demon Creator"] = {
82721,
203470,
},
["Occhio del Ciclone"] = {
82724,
89107,
136824,
192304,
192305,
200682,
200715,
200901,
200902,
200906,
200911,
203955,
203963,
295919,
296393,
300498,
300499,
376129,
381708,
394938,
420610,
1323050,
},
["Punizione Crepuscolare"] = {
82725,
82743,
},
["Padrone della Punizione Crepuscolare"] = {
82727,
},
["Alito di Fuoco Crepuscolare"] = {
82730,
85349,
},
["Aura del Alito di Fuoco Crepuscolare"] = {
82740,
85350,
},
["Timer del Alito di Fuoco Crepuscolare"] = {
82741,
},
["Lingua Marchiata"] = {
82744,
},
["Glaciazione"] = {
82746,
92548,
388316,
388379,
388381,
388459,
391804,
1247798,
},
["Ascia della Separazione della Terra"] = {
82747,
},
["Siero del Tormento"] = {
82750,
93585,
277111,
},
["Idrolancia"] = {
82752,
106097,
106098,
106241,
106250,
125988,
396904,
396906,
397801,
397888,
},
["Rituale di Emosuzione"] = {
82753,
93587,
},
["Sanguisughe Malvagie"] = {
82754,
},
["Evocazione: Sanguisughe Malvagie"] = {
82757,
},
["Timer del Alito di Fuoco Crepuscolare, Corto"] = {
82758,
},
["Mistura della Rabbia Imbrigliata"] = {
82759,
},
["Salto del Leviatano"] = {
82761,
},
["Flight Start Trigger"] = {
82770,
},
["Deepholm - Stormstone Visual"] = {
82771,
82780,
},
["Congelato"] = {
82772,
125234,
129091,
129092,
129148,
149939,
150464,
150465,
150466,
151107,
154817,
165266,
174050,
174955,
184641,
184799,
187776,
196314,
200354,
202037,
219812,
222538,
236666,
241392,
245530,
251709,
283375,
295807,
298018,
305781,
335952,
353116,
374005,
374118,
374886,
374986,
375659,
384390,
390532,
400554,
440579,
466571,
1244439,
1259638,
1271762,
1271763,
},
["Flight Start Yell Trigger"] = {
82773,
},
["Illustre Gran Maestro Ingegnere"] = {
82775,
},
["Salto Drachesco!"] = {
82776,
82779,
93807,
93808,
},
["Torrente delle Fiamme"] = {
82777,
88558,
100794,
100795,
},
["Reverse Cast Ride Vehicle, Seat 2"] = {
82778,
106617,
319954,
},
["Recover the Fallen: Loot FX"] = {
82781,
},
["Bizzarria in Corso"] = {
82783,
},
["Gran Bevitore"] = {
82784,
},
["Elasticità"] = {
82785,
},
["Raggio di Naz'jar 01"] = {
82787,
},
["Scaltro Travestimento da Pianta"] = {
82788,
},
["Tunnel Bocca"] = {
82790,
},
["Chiama Crocolisco"] = {
82791,
},
["Chiama Falcone"] = {
82792,
},
["Tiro Infuocato Biforcuto"] = {
82794,
277113,
},
["Brutta Ustione"] = {
82795,
},
["Mietisfregio"] = {
82796,
},
["Morso Guizzante"] = {
82797,
98701,
248471,
},
["Occhio Esperto"] = {
82798,
},
["Potente Feromone di Murloc"] = {
82799,
},
["Piccolama del Caposquadra"] = {
82801,
},
["Raffica Sferzante"] = {
82802,
82803,
207658,
207659,
415568,
415570,
},
["Anduin Wrynn Quest Invis"] = {
82804,
},
["Murloc Pheromone Mass Trigger"] = {
82805,
},
["Scorta Principe"] = {
82806,
},
["Fulgore"] = {
82807,
82808,
},
["Anduin nella Sala del Trono"] = {
82809,
},
["Spora Selvaggia"] = {
82810,
},
["Sogni Corrotti"] = {
82811,
},
["Perfidia Bruciante"] = {
82813,
},
["Wind-devil Escort Credit"] = {
82814,
},
["Rappresaglia Glaciale"] = {
82817,
},
["Face Away From Current Target"] = {
82818,
},
["Face Away From Me"] = {
82819,
},
["Campo d'Invisibilità"] = {
82820,
84348,
84424,
},
["Evocazione: Anduin [Sala del Trono]"] = {
82823,
},
["Recover the Fallen: Summon Laughing Sister's Corpse"] = {
82824,
},
["Force Player to Update Auras"] = {
82826,
103068,
},
["Impatto Evocazione: Fulmine"] = {
82827,
},
["Polvere Soffocante"] = {
82829,
176354,
176355,
176361,
176368,
176370,
192799,
192800,
},
["Schianto Devastante"] = {
82830,
297990,
297992,
},
["Dust Explosion State"] = {
82831,
},
["Tossicologia"] = {
82832,
82833,
},
["Sand Vortex (Double w/ Offset)"] = {
82835,
},
["Vulnerabilità"] = {
82840,
118676,
124802,
179512,
229495,
238247,
250137,
286004,
286186,
307197,
383891,
389976,
1257011,
},
["Sfondamento Roccioso"] = {
82841,
257549,
},
["Cavalca Pallone Salvataggio a Razzo"] = {
82842,
},
["Uldum Lightning Storm Cloud (Large)"] = {
82843,
},
["Tiro Tossico"] = {
82844,
},
["The Axe of Earthly Sundering: Axe Return"] = {
82845,
},
["Visioni di Agamaggan"] = {
82846,
},
["Cosmetic - Target Impact Emote - Point (Animation Only)"] = {
82849,
},
["Mira Fiammeggiante"] = {
82850,
},
["One With the Ground: Summon Ground Vehicle"] = {
82852,
},
["Tutt'uno con la Terra"] = {
82853,
},
["Disfacimento di Campo"] = {
82854,
},
["Accecante"] = {
82855,
},
["Balzo Infernale"] = {
82856,
82857,
87645,
87647,
87650,
87653,
},
["Scatto dell'Inferno"] = {
82859,
82860,
88579,
},
["Evocazione: Berserker d'Ossa"] = {
82861,
},
["One With the Ground: Ground Vehicle Burrow Aura"] = {
82863,
},
["Protezione Impalamento Atroce"] = {
82864,
},
["Trasformazione dell'Elementale dell'Aria"] = {
82865,
},
["Nascita dello Spettro"] = {
82866,
85981,
},
["Trappola del Crepuscolo"] = {
82869,
83852,
},
["Evocazione: Grifone di Anduin"] = {
82870,
},
["Puntamento Melma Caustica"] = {
82871,
},
["Evocazione: Berserker d'Ossa: Missile"] = {
82875,
},
["Fenditura di Sbarramento"] = {
82878,
},
["Attacchi in Mischia di Chimaeron"] = {
82879,
},
["Shadowflame State"] = {
82880,
},
["Violazione"] = {
82881,
296260,
298693,
304630,
},
["Occhiali di Godfrey"] = {
82888,
},
["Mortalità"] = {
82890,
82934,
},
["Evocazione: Vashj'ir Whirlpool Vehicle"] = {
82891,
},
["Update Bind to Greymane Manor"] = {
82892,
},
["Update Zone Auras - AoE"] = {
82896,
},
["Teletrasporto: Gorgo"] = {
82903,
},
["Abilità di Chimaeron"] = {
82904,
},
["Evocazione: Vashj'ir Whirlpool Vehicle Trigger"] = {
82905,
},
["Missile di Melma Caustica"] = {
82913,
},
["Sangue Putrescente"] = {
82914,
},
["Teletrasporto 2"] = {
82916,
},
["Respect for the Fallen: Loot FX - Delgren the Purifier"] = {
82917,
},
["Corruzione Diffusa"] = {
82919,
},
["Ever So Lonely: Rope Channel"] = {
82922,
},
["Esplosione Bomba Vivente"] = {
82923,
},
["Uccisione Istantanea Picchi Gemelli"] = {
82927,
135352,
135354,
},
["A Little Oomph: Cauldron Explosion"] = {
82933,
},
["Melma Caustica"] = {
82935,
244838,
244849,
301352,
301393,
301406,
301869,
358048,
358050,
358052,
},
["A Little Oomph: Cauldron Projectile"] = {
82936,
},
["Pirateria"] = {
82942,
},
["Cosmetic Ice Block"] = {
82950,
},
["AoBB: Drunken Singing Worgen Pirate"] = {
82951,
},
["Molle"] = {
82952,
},
["Inchiostro di Ozumat"] = {
82953,
},
["Evocazione: Inseguitore del Profondo Azjentus"] = {
82956,
},
["Sira'kess Ping 000"] = {
82957,
},
["Sira'kess Ping 000 (Master)"] = {
82958,
},
["The Wolf - Player Switches Seats"] = {
82959,
},
["Ulthok Intro Jump"] = {
82960,
},
["Hai una Caramella"] = {
82961,
82962,
82966,
},
["Durak Trigger"] = {
82963,
},
["Lady Naz'jar Ping 000"] = {
82964,
},
["Lady Naz'jar Ping 000 (Master)"] = {
82965,
},
["Lady Naz'jar Ping 001"] = {
82967,
},
["Lady Naz'jar Ping 001 (Master)"] = {
82968,
},
["Trasformazione di Durak"] = {
82969,
},
["Has Candy - Can I Has Some?"] = {
82970,
},
["Spirito di Agamaggan"] = {
82971,
},
["Detonazione Elettrica"] = {
82973,
289153,
460847,
460863,
460873,
},
["Finestra Rotta"] = {
82974,
},
["Evocazione: Inseguitore del Profondo Zin'jatar"] = {
82975,
},
["Evocazione: Schiavista Idra'kess"] = {
82976,
},
["Evocazione: Sacerdotessa delle Maree Sira'kess"] = {
82977,
},
["Cosmetic - Alpha State 25%"] = {
82978,
110277,
110533,
},
["Generic Quest Invisibility, Magic"] = {
82979,
},
["Ambiente Sottomarino"] = {
82983,
},
["Aura Tunnel Nord"] = {
82990,
},
["Aura Terrazza Nord-Ovest"] = {
82991,
},
["Visuale Liam"] = {
82993,
},
["Forcecast Liam Camera"] = {
82994,
},
["Evocazione: Pallone di Salvataggio, Orda"] = {
82995,
},
["Cavalca Tentacolo"] = {
82996,
83040,
184070,
},
["Forcecast Summon Rescue Balloon, Horde"] = {
82997,
},
["Fune della Scorta d'Aria di Sambino"] = {
82998,
},
["Individua Invisibilità Missione 14"] = {
82999,
83365,
84035,
84501,
86876,
89153,
91947,
98352,
98549,
},
["Defending the Rift Kill Credit"] = {
83000,
},
["Arma Malata"] = {
83011,
},
["Anticipazioni di Guerra"] = {
83020,
83022,
},
["Controllo Mutaforma"] = {
83023,
},
["Naz'jar contro Sub 01"] = {
83024,
},
["Ispettore Muore"] = {
83025,
},
["Camera Transform - Vashj'ir - Naz'jar vs HORDE Sub"] = {
83026,
},
["Teleport HORDE Camera Vehicle"] = {
83028,
},
["Horde Sub Camera Bunny Beam"] = {
83029,
},
["Horde Sub Camera Bunny Beam 01"] = {
83030,
},
["Post-Sub Drown Effect (HORDE)"] = {
83031,
},
["Trasferimento all'Evento di Neptulon - ORDA"] = {
83032,
},
["Phase 20 - Neptulon Event - Alliance"] = {
83033,
},
["AOE Summon Player Camera HORDE"] = {
83034,
},
["Summon Camera Bunny - HORDE"] = {
83035,
},
["Naz'jar Camera Bunny Beam H"] = {
83036,
},
["Kraken Camera Bunny Beam HORDE"] = {
83037,
},
["Raggio di Naz'jar 01 ORDA 00"] = {
83038,
},
["Ride Vehicle (Kraken vs Neptulon) HORDE"] = {
83039,
},
["Raggio di Naz'jar 01 ORDA"] = {
83041,
},
["Missione Individua Invisibilità 6"] = {
83042,
},
["Individua Invisibilità 8"] = {
83043,
},
["AOE See Quest Invis 8"] = {
83044,
},
["AOE See Quest Invis 6"] = {
83045,
},
["Getto di Nubi"] = {
83048,
83051,
83790,
124065,
420115,
420119,
420120,
420129,
420131,
420133,
},
["Dun Morogh - Coldridge Valley - Judgment Credit Force Cast"] = {
83052,
},
["Dun Morogh - Coldridge Valley - Judgment Credit Periodic"] = {
83053,
},
["Cosmetic Frost Effect"] = {
83056,
},
["Cosmetic Frost Cloud Effect"] = {
83065,
},
["Baby Back"] = {
83072,
109810,
},
["Player Bails Cue"] = {
83075,
96614,
96746,
115558,
},
["I Ain't Sayin'...: Corn Aura"] = {
83076,
},
["I Ain't Sayin'...: Apple Aura"] = {
83079,
},
["Generic Quest Invisibility 15"] = {
83080,
},
["Individua Invisibilità Missione 15"] = {
83081,
83671,
84712,
86879,
89184,
91948,
98361,
98550,
},
["Pelle Viscida"] = {
83088,
},
["Spam Fuoco Lunare"] = {
83091,
},
["Scavare la Terra"] = {
83095,
118646,
164276,
194175,
202142,
281397,
361396,
460183,
},
["Parafulmine"] = {
83099,
156498,
156501,
156505,
156507,
156509,
156733,
168391,
197209,
197568,
210689,
211466,
211499,
212943,
260073,
260074,
260075,
278205,
278206,
278207,
301502,
301503,
311249,
311250,
356703,
359032,
372142,
372839,
374873,
374875,
385313,
385314,
385316,
386178,
386179,
386180,
396282,
396284,
396289,
396290,
443471,
443472,
443473,
443498,
443503,
1249381,
1316412,
1316413,
1316415,
},
["Cancel Mod Aura Vision"] = {
83102,
85559,
131366,
},
["Latent Disease: Summon Plague Tangle"] = {
83105,
},
["Granata"] = {
83108,
135592,
152358,
152359,
273918,
273919,
},
["The Endless Flow: Kill Credit"] = {
83109,
},
["Tol'vir Land Mine Visual"] = {
83110,
},
["Land Mine Player Search Trigger"] = {
83111,
},
["Land Mine Player Search Effect"] = {
83112,
},
["Cattive Intenzioni"] = {
83113,
},
["Irresistible Pool Pony: Summon Naga Hatchling 03"] = {
83115,
},
["Irresistible Pool Pony: Summon Naga Hatchling 04"] = {
83116,
},
["Io sono un Portale del Crepuscolo"] = {
83117,
},
["Ozumat Ride Aura"] = {
83119,
},
["Impatto Globo Ozumat"] = {
83120,
},
["Evocazione: Guardiamorte di Andorhal"] = {
83121,
},
["Lancio Mine di Terra"] = {
83122,
},
["Impatto Periodico Globo Ozumat"] = {
83126,
},
["Shockwave Stalker Visual"] = {
83127,
},
["Shockwave Visual Periodic Summon Effect"] = {
83128,
},
["Shockwave Visual Periodic Summon Trigger"] = {
83129,
},
["Evocazione: Bersaglio Onda d'Urto N"] = {
83131,
},
["Evocazione: Bersaglio Onda d'Urto S"] = {
83132,
},
["Evocazione: Bersaglio Onda d'Urto E"] = {
83133,
},
["Evocazione: Bersaglio Onda d'Urto W"] = {
83134,
},
["Evocazione: Difensore di Andorhal"] = {
83135,
},
["Fendente Sventrante"] = {
83136,
83939,
},
["Mod Speed 100%"] = {
83141,
},
["Irresistible Pool Pony: Loot FX"] = {
83142,
},
["Script Principale del Fante Reietto"] = {
83149,
83997,
84139,
84140,
},
["Forsaken Trooper (Male, Human 01)"] = {
83150,
},
["Assorbimento Tempeste"] = {
83151,
},
["Forsaken Trooper (Female, Human 01)"] = {
83152,
},
["Velocità di Nuoto 65"] = {
83159,
},
["Forsaken Trooper (Male, Human 02)"] = {
83163,
},
["Forsaken Trooper (Male, Human 03)"] = {
83164,
},
["Forsaken Trooper (Male, Human 04)"] = {
83165,
},
["Forsaken Trooper (Female, Human 02)"] = {
83166,
},
["Forsaken Trooper (Female, Human 03)"] = {
83167,
},
["Forsaken Trooper (Female, Human 04)"] = {
83168,
},
["Tempesta di Bufere"] = {
83170,
83406,
83414,
83446,
84512,
84616,
188212,
},
["Trappola Mistica"] = {
83171,
83644,
},
["Trova Volpe Codachiara"] = {
83172,
},
["Creazione Reietto"] = {
83173,
83993,
84143,
84197,
85197,
85411,
85950,
274625,
},
["Trova Volpe Codachiara Aura"] = {
83174,
},
["Mansuetudine"] = {
83175,
177586,
265543,
},
["Posizionamento Bidone"] = {
83176,
},
["Who Needs Cauldrons: Drum Placed"] = {
83230,
},
["Felstone Field - Green Radiation (Very Large)"] = {
83234,
},
["Cosmetic - Purple Vertex State"] = {
83237,
},
["Buco Nero Bianco"] = {
83238,
},
["Charge to window"] = {
83240,
83653,
},
["Salta a Terra"] = {
83241,
83652,
162742,
},
["Richiamo: Famiglio 2"] = {
83242,
321186,
},
["Richiamo: Famiglio 3"] = {
83243,
},
["Richiamo: Famiglio 4"] = {
83244,
},
["Richiamo: Famiglio 5"] = {
83245,
},
["Individua Invisibilità Missione 11"] = {
83304,
83937,
84890,
84907,
85356,
85753,
85806,
85967,
86836,
87007,
87425,
87692,
89700,
90845,
91868,
97466,
97467,
98510,
102369,
117501,
},
["Generica Invisibilità Missione 11"] = {
83305,
},
["Individua Invisibilità Missione 12"] = {
83322,
83938,
85797,
86837,
87428,
97523,
98512,
},
["Generica Invisibilità Missione 12"] = {
83323,
},
["Evocazione: Murloc Add Periodic"] = {
83357,
83416,
},
["Evocazione: Murloc Add Effect"] = {
83358,
},
["Evocazione: Murloc Add Trigger"] = {
83360,
},
["Totem del Fuoco"] = {
83361,
120217,
},
["Deepholm - Intro Camera"] = {
83362,
},
["Generic Dummy Channel"] = {
83363,
},
["Individua Invisibilità Missione 13"] = {
83364,
84019,
85818,
86875,
91898,
98344,
98513,
},
["Ululato del Diemetradonte"] = {
83367,
224933,
},
["Visuale Lancio"] = {
83371,
},
["Totem della Terra"] = {
83373,
120218,
},
["Totem dell'Acqua"] = {
83374,
97499,
120214,
},
["Totem dell'Aria"] = {
83375,
120219,
443880,
},
["Sedia 3"] = {
83376,
236860,
},
["Force Cast Seat 3"] = {
83377,
},
["Sedia 4"] = {
83379,
236861,
},
["Force Cast Seat 4"] = {
83380,
},
["Soffio di Vapore"] = {
83382,
83383,
92399,
92401,
147865,
147866,
153160,
222091,
222092,
270400,
293602,
393751,
393752,
393997,
437107,
452882,
1286890,
1286892,
1286893,
1286894,
1294228,
1294231,
1294232,
},
["Welcome to Silverpine Credit"] = {
83384,
},
["Forcecast Intro Camera"] = {
83390,
},
["Maruut Conversation Credit"] = {
83407,
},
["I Ain't Sayin': Summon Thrashing Pumpkin"] = {
83409,
},
["I Ain't Sayin': Summon Pome Wraith"] = {
83410,
},
["I Ain't Sayin': Summon Corn Stalker"] = {
83411,
},
["Force Flying"] = {
83412,
},
["Dark Ranger Velonara Shadow Channel Cathedral gjc"] = {
83413,
},
["Vincola Volontà"] = {
83432,
84246,
},
["Evocazione: Lt Add Effect"] = {
83435,
},
["Evocazione: Lt Add Periodic"] = {
83436,
},
["Evocazione: Lt Add Trigger"] = {
83437,
},
["Evocazione: Caster Add Periodic"] = {
83440,
},
["Evocazione: Caster Add Trigger"] = {
83441,
},
["Evocazione: Caster Add Effect"] = {
83442,
},
["Liberazione Drago"] = {
83447,
83589,
83590,
83591,
},
["Aquatic Form (Visual)"] = {
83448,
},
["Force Player to Summon Anduin"] = {
83451,
},
["Scorta Zen'kiki"] = {
83456,
83819,
},
["Nessun Costo in Mana, No Rigenerazione del Mana"] = {
83458,
},
["Presa Avvolgente"] = {
83463,
159068,
169632,
169635,
},
["Catene Magiche"] = {
83464,
83467,
84238,
86802,
86803,
86805,
},
["Shockwave Summon Search"] = {
83466,
},
["Elemental Spawn Effecct"] = {
83469,
},
["Istruttore di Missili Arcani"] = {
83470,
},
["Venti Frustanti"] = {
83472,
83498,
375569,
},
["Cyclone Aggro"] = {
83475,
},
["Espelli Passeggeri 3-8"] = {
83477,
},
["Water Explosion (Down)"] = {
83479,
},
["Invocatore delle Tempeste Ping"] = {
83483,
},
["The Worst Druid: Wildlife Kill"] = {
83484,
},
["Aura Guardiana di Zen'kiki"] = {
83485,
},
["Sharpbeak Taxi - Camp to Jintha'Alor - Force Cast"] = {
83486,
},
["Catena"] = {
83487,
90106,
122071,
144171,
152686,
154200,
154201,
155751,
155753,
159528,
159531,
169946,
175770,
175774,
178670,
179847,
182257,
182383,
191992,
192104,
202024,
202025,
211409,
234022,
234023,
237616,
255821,
255822,
321096,
335293,
335294,
335300,
335468,
335779,
337588,
340551,
342430,
347160,
347637,
1311852,
1311853,
1311854,
},
["Chiamata dei Venti"] = {
83491,
},
["Benedizione di Al'Akir"] = {
83493,
},
["Taxi: Aerie Peak to Stormfeather Outpost"] = {
83496,
},
["Pelle di Vetro"] = {
83497,
},
["Fiamma Eterna"] = {
83503,
156322,
187053,
187054,
315209,
351371,
351381,
461432,
},
["Morbo di Ozumat"] = {
83506,
83518,
83525,
83561,
83585,
83607,
83608,
83672,
},
["Potenza Innaturale"] = {
83507,
299150,
299151,
},
["Nessun Costo in Mana"] = {
83511,
},
["Curami!"] = {
83514,
83517,
84281,
129534,
},
["Liberazione Schiavo"] = {
83522,
155666,
},
["Nebbia della Rovinerba"] = {
83523,
},
["Evocazione: Ammorbato di Ozumat"] = {
83524,
83606,
},
["Sabbie Sfavillanti"] = {
83567,
},
["[DND] Falling"] = {
83569,
},
["Mistura del Morbo"] = {
83573,
83575,
},
["Adesivo Acre"] = {
83574,
},
["Interroga"] = {
83577,
},
["Evocazione: Pipistrello dei Reietti"] = {
83584,
},
["Pazzia Disorientante"] = {
83586,
},
["Question Slave"] = {
83588,
},
["Ascensione Terrigena"] = {
83593,
},
["Passombroso"] = {
83599,
87543,
},
["Aura del Pipistrello dei Reietti"] = {
83600,
},
["Dilatazione Temporale"] = {
83601,
210339,
210345,
233296,
233297,
233298,
357170,
361029,
393828,
},
["Throw Land Mines Summon"] = {
83602,
},
["Tocco Roccioso"] = {
83603,
},
["Evocazione: Mustang di Valsalda"] = {
83604,
},
["Nitrito"] = {
83605,
},
["Veleno Atrofizzante"] = {
83609,
381637,
392388,
},
["Umano che Trasporta un Barile"] = {
83610,
},
["Cecità Fatua"] = {
83611,
},
["Venti Ciclonici"] = {
83612,
84092,
},
["Umano che Trasporta un'Asse"] = {
83615,
},
["Uccisione Ragno"] = {
83621,
},
["Assalto Elettrico"] = {
83624,
83625,
},
["Bagno di Sangue"] = {
83639,
83640,
90394,
90395,
90923,
90925,
113344,
186727,
186728,
206473,
207690,
335096,
461288,
473995,
1213797,
1213832,
},
["Spider Slay Kill Credit"] = {
83642,
},
["Schiuma Scivolosa"] = {
83643,
83645,
274507,
274516,
},
["Throw Land Mines Target Trigger"] = {
83646,
},
["Evocazione: Kite Add Effect"] = {
83647,
},
["Evocazione: Kite Add Trigger"] = {
83648,
},
["Evocazione: Kite Add Periodic"] = {
83649,
},
["Scontro Furente"] = {
83650,
},
["Kite Add Spawn Speed"] = {
83651,
},
["Evocazione: Spiriti Ardenti"] = {
83656,
},
["Sguardo Infernale"] = {
83657,
},
["Summon Temple Finale Camera"] = {
83659,
},
["Evocazione: Draconica"] = {
83660,
},
["Test Missile"] = {
83663,
},
["Soffio di Koristrasza"] = {
83664,
},
["Kte Add Visual"] = {
83665,
},
["Controllo Araldo del Freddo"] = {
83674,
},
["Cue Anduin Interrogation"] = {
83679,
},
["Set Health (Random 75-100%)"] = {
83680,
},
["Sferzardente"] = {
83690,
170080,
171084,
470207,
},
["Assalto Furioso"] = {
83693,
107120,
107121,
125900,
125902,
134983,
146527,
146531,
146535,
146536,
181516,
236720,
236725,
279051,
279052,
279056,
279061,
328318,
340056,
391140,
456278,
1251952,
},
["Preludio di Sferzardente"] = {
83694,
},
["Temple Finale Camera Timer"] = {
83696,
},
["Cassa dei Trogg"] = {
83699,
},
["Phase Shift: Temple Completion"] = {
83700,
},
["Cosmetic - Uldum Statue Anim Kit"] = {
83702,
87617,
87640,
},
["Sopra l'Acqua"] = {
83704,
},
["Soffio Incandescente"] = {
83707,
83855,
143767,
294480,
294482,
372201,
372202,
372203,
395184,
405708,
},
["Interrogazione di Anduin"] = {
83708,
},
["Bomba Pestilenziale"] = {
83716,
266459,
266926,
266948,
266953,
267648,
277542,
277553,
328489,
328498,
328501,
332310,
332330,
341408,
357608,
},
["Ali Infuocate"] = {
83729,
},
["Cosmetic - Fire Beam State Base"] = {
83740,
},
["Cosmetic - Frost Beam State Base"] = {
83741,
},
["Cosmetic - Lightning Beam State Base"] = {
83742,
},
["Cosmetic - Twilight Fire Beam State Base"] = {
83743,
},
["Guardia d'Acqua"] = {
83745,
},
["Guardia d'Aria"] = {
83746,
},
["Nanofungo"] = {
83747,
},
["Evocazione: Inseguitore della Morte Yorick"] = {
83751,
},
["Evocazione: Crowley"] = {
83752,
84055,
85877,
187008,
187011,
187020,
},
["Evocazione: Zannacremisi"] = {
83753,
84054,
85878,
90209,
},
["Sparizione Evocazioni"] = {
83754,
83770,
83840,
83935,
84011,
84065,
84066,
84173,
84174,
84940,
85080,
85165,
85166,
85520,
85865,
88763,
88794,
89294,
89982,
90127,
90131,
90204,
90414,
90749,
91357,
91392,
91606,
94430,
97583,
110766,
116237,
129857,
239634,
256020,
259334,
267582,
304458,
305417,
321961,
328555,
362926,
1282646,
1288456,
},
["Cancel Summon"] = {
83755,
},
["Evocazione: Nascondiglio"] = {
83756,
},
["Fight Fire and Water and Air with...: Haethen Kaul - Dummy Waterbolt"] = {
83757,
},
["Fight Fire and Water and Air with...: Haethen Kaul - Dummy Firebolt"] = {
83758,
},
["Fight Fire and Water and Air with...: Haethen Kaul - Dummy Airbolt"] = {
83759,
},
["Aura Uccisione Ragno"] = {
83761,
},
["Summon Crowley/Bloodfang Master"] = {
83762,
},
["Armoire Camera"] = {
83763,
83764,
84103,
84111,
},
["Fight Fire and Water and Air with...: Haethen Kaul - Dummy Earthbolt"] = {
83765,
},
["Bear Form (Visual)"] = {
83766,
},
["Armore Camera"] = {
83768,
83769,
84104,
84112,
},
["Mustang di Valsalda"] = {
83771,
},
["Attivatore Conversazione 01"] = {
83773,
83774,
83782,
84076,
},
["Attivatore Conversazione 02"] = {
83775,
83777,
83955,
84077,
85602,
},
["Attivatore Conversazione 03"] = {
83779,
83787,
85604,
},
["Dardo del Colpo Tossico"] = {
83780,
},
["Lancio Inverso Veicolo Cavalcabile"] = {
83781,
83904,
84109,
84470,
84898,
91945,
119963,
183933,
192549,
211703,
292278,
296886,
304226,
305113,
465246,
},
["Attivatore Conversazione 04"] = {
83784,
85202,
85606,
},
["Kill Credit Yorick"] = {
83786,
},
["Nasconditi nell'Armeria"] = {
83788,
},
["Calpesta Fungo"] = {
83789,
},
["Dardo d'Aria"] = {
83791,
83822,
},
["Riempi una Borsa di Crescita Miracolosa dei Verlok"] = {
83792,
},
["Armoire Invis"] = {
83793,
},
["Smania Fungina"] = {
83796,
},
["Sputo di Kirtonos"] = {
83797,
},
["Dardo di Terra"] = {
83799,
164951,
164952,
164953,
250586,
301888,
392530,
409016,
},
["Aura dello Sputo di Gargoyle"] = {
83800,
},
["Strippaschioppo"] = {
83803,
},
["Trapporussola"] = {
83804,
},
["Tartufolo"] = {
83805,
},
["Cosmetic - Air Channel"] = {
83809,
},
["Cosmetic - Water Channel"] = {
83810,
237594,
279908,
},
["Cosmetic - Fire Channel"] = {
83811,
},
["Liberazione Orso Infetto Prigioniero"] = {
83813,
},
["Terra Devastante"] = {
83824,
165314,
165346,
240634,
240636,
240653,
240688,
374238,
409258,
},
["Tela di Filatela"] = {
83826,
83827,
},
["Interiora di Mucca Visibili"] = {
83828,
},
["Lupo di Mare Ubriaco"] = {
83829,
83831,
83832,
},
["Cosmetic Wildhammer Fog"] = {
83830,
},
["Evocazione: Cassa degli Orchi"] = {
83835,
},
["Evocazione: Assaltatore del Crepuscolo"] = {
83836,
},
["Raccolta Cassa degli orchi"] = {
83837,
83838,
},
["Mozzo Orco"] = {
83839,
},
["Kill Credit Sea Dog Crate"] = {
83843,
},
["Fine Imboscata"] = {
83846,
},
["Piazzamento Carne di Basilisco"] = {
83851,
},
["Fuoco della Marea del Nord"] = {
83859,
},
["Spuntone di Pietra"] = {
83861,
170925,
170926,
170927,
170928,
343060,
343063,
343067,
369674,
},
["Sea Pup Trigger"] = {
83865,
},
["Idle 1.25 sec - Explode"] = {
83880,
83881,
},
["Distruzione Porta"] = {
83883,
251391,
258059,
},
["Porta del Crepuscolo Completata"] = {
83886,
},
["Porta Elementale Completata"] = {
83887,
},
["Mulgore - Coldridge Valley - Judgment Credit Periodic"] = {
83888,
},
["Idle 1.50 sec - Explode"] = {
83890,
83891,
},
["Idle 1.75 sec - Explode"] = {
83892,
83893,
},
["Idle 2 sec - Explode"] = {
83894,
83895,
},
["Effetto Consunzione"] = {
83900,
},
["Schianto del Barile"] = {
83901,
},
["Rilascia Pollo Ruspante Mutante"] = {
83902,
},
["Esplosione del Pollo Ruspante!"] = {
83903,
},
["Bocca dell'Ettin"] = {
83907,
},
["Rimuovi Inoculazione Mareale"] = {
83909,
},
["Cancel Consumption Ride"] = {
83911,
},
["Aura Ingresso"] = {
83912,
},
["Aura Uscita"] = {
83913,
},
["Aculeo Cerebrale"] = {
83915,
},
["Eavesdropping Credit"] = {
83916,
},
["Lancio dello Shuriken"] = {
83918,
114014,
193411,
193412,
1269343,
1269680,
},
["Liberazione Vittima Immobilizzata"] = {
83919,
83921,
83927,
},
["Lancio Banane"] = {
83920,
118061,
},
["Lama Bagnata di Grog"] = {
83930,
},
["Evocazione: Gracchiolo Jr."] = {
83932,
},
["Equipaggiamento Rinforzato"] = {
83942,
83943,
},
["Andata e Ritorno"] = {
83944,
},
["Pronti a Morire"] = {
83950,
84559,
},
["Messaggi di Gilda"] = {
83951,
},
["Fasce dell'Ombra"] = {
83952,
},
["Giustizia Divina"] = {
83953,
118483,
},
["Soffio Surriscaldato"] = {
83956,
},
["Fiamme Danzanti"] = {
83957,
83962,
84106,
120348,
149975,
149980,
150529,
217603,
217607,
246654,
},
["Banca Mobile"] = {
83958,
},
["Menzione d'Onore"] = {
83959,
83960,
},
["Messaggio di Agatha"] = {
83978,
},
["Legame delle Val'kyr"] = {
83979,
84204,
},
["Evocazione: Struzzo dei Cieli"] = {
83980,
},
["Evocazione: Agatha"] = {
83982,
85152,
85870,
91768,
},
["Succo di Limone"] = {
83983,
},
["Fiamme di Scappamento dello Struzzo dei Cieli"] = {
83984,
},
["Fascio della Sventura"] = {
83985,
83986,
88945,
88946,
89440,
89441,
96365,
96366,
192613,
192614,
},
["Annulla Potenza Spirito"] = {
83987,
},
["Notifica Agatha"] = {
83990,
},
["Spostamento Diagonale"] = {
83991,
},
["Evocazione: Gargoyle d'Ebano"] = {
83994,
},
["Effetto di Spostamento Diagonale"] = {
83995,
},
["Summon FTM 01"] = {
83998,
},
["Summon FTM 02"] = {
83999,
},
["Summon FTM 03"] = {
84000,
},
["Summon FTM 04"] = {
84001,
},
["Summon FTF 01"] = {
84002,
},
["Summon FTF 02"] = {
84003,
},
["Summon FTF 03"] = {
84004,
},
["Summon FTF 04"] = {
84005,
},
["Cavalcatura Gargoyle"] = {
84006,
},
["Forcecast Ride Gargoyle"] = {
84007,
},
["Rottura del Rampino d'Elementio"] = {
84008,
},
["Rilascio Gargoyle d'Ebano"] = {
84009,
},
["Urlonero"] = {
84012,
84992,
},
["Oscurità Empia"] = {
84013,
},
["Punizione Empia"] = {
84014,
},
["Evocazione: Val'kyr Ammaliata"] = {
84016,
84149,
84198,
},
["Volo delle Val'kyr"] = {
84017,
84691,
84692,
84693,
84695,
85073,
85074,
1252190,
1252191,
1252192,
1252516,
1252517,
1252527,
},
["Scudo dell'Aria"] = {
84018,
},
["Generica Invisibilità Missione 13"] = {
84020,
},
["Sorgete!"] = {
84022,
113143,
113144,
},
["Close Escort: Earthen Catapult Arm"] = {
84023,
},
["Close Escort: Earthen Catapult Trunk 01"] = {
84024,
},
["Close Escort: Earthen Catapult Trunk 02"] = {
84025,
},
["Close Escort: Earthen Catapult Wheel"] = {
84026,
},
["Close Escort: Earthen Catapult Beam 01"] = {
84027,
},
["Close Escort: Earthen Catapult Beam 02"] = {
84028,
},
["Rise! Summon Effect"] = {
84029,
},
["Perforazione Spinale"] = {
84031,
96099,
},
["Samuelson smascherato"] = {
84033,
},
["Update Zone Auras and Phase Shift (Demon Creator)"] = {
84034,
},
["Fondi Obsidio"] = {
84038,
},
["Diamant Ping 000"] = {
84040,
},
["Diamant Ping 000, Master"] = {
84041,
},
["Diamant Ping 001"] = {
84042,
},
["Diamant Ping 001, Master"] = {
84043,
},
["Diamant Ping 002"] = {
84044,
},
["Diamant Ping 002, Master"] = {
84045,
},
["Diamant Ping 003"] = {
84046,
},
["Diamant Ping 003, Master"] = {
84047,
},
["Diamant Ping 004"] = {
84048,
},
["Diamant Ping 004, Master"] = {
84049,
},
["Diamant Ping 005"] = {
84050,
},
["Diamant Ping 005, Master"] = {
84051,
},
["Scudo del Crepuscolo"] = {
84052,
},
["Evocazione: Attori di Fenris"] = {
84053,
},
["Evocazione: Phin Odelic"] = {
84056,
},
["Evocazione: Bartolo Ginsetti"] = {
84057,
},
["Evocazione: Storico Dibbs"] = {
84058,
},
["Evocazione: Magistrato Henry Maleb"] = {
84059,
},
["Evocazione: Curato Smithers"] = {
84060,
},
["Evocazione: Sophia"] = {
84061,
},
["Emote State - Applause / Cheer"] = {
84062,
},
["Cosmetic - State Dead (Animation Kit)"] = {
84063,
359824,
},
["Esplosione dello Spuntone di Pietra"] = {
84064,
},
["Summon Fenris Camera"] = {
84068,
},
["Evocazione: Therazane"] = {
84069,
},
["Emote State - Shout / Cheer"] = {
84070,
},
["Emote State - Exclaim / No"] = {
84072,
},
["Deepholm Intro Teleport"] = {
84073,
},
["Evocazione: Visuale Cassa"] = {
84074,
},
["Attivatore Generale 08"] = {
84078,
},
["Attivatore Generale 09"] = {
84079,
},
["Lancio Coltello"] = {
84088,
103597,
197131,
278092,
278093,
278096,
328969,
419460,
440105,
440107,
448030,
464635,
1222072,
1222086,
},
["Sedia 02"] = {
84090,
84091,
90791,
90792,
91658,
91659,
},
["Forcecast Teleport"] = {
84093,
},
["Sangue del Worgen"] = {
84094,
84095,
84096,
84097,
84098,
84099,
},
["Lance del Cacciatore di Teste"] = {
84100,
},
["Deepholm Intro Taxi"] = {
84101,
},
["Attivatore Generale 10"] = {
84102,
84107,
},
["Bolla dell'Esplosione della Melma"] = {
84105,
},
["Canalizzazione Indietro Ozumat"] = {
84110,
},
["Force Cast Fenris Camera"] = {
84113,
},
["Attivatore Generale 11"] = {
84114,
},
["Canalizzazione Assorbimento Cristallo"] = {
84115,
},
["Imposta Fazione Therazane Neutrale"] = {
84116,
},
["Individua Invisibilità Missione 16"] = {
84117,
87015,
89340,
91970,
98415,
98539,
},
["Sit Ground / Sit Loop / Ground Up on fade"] = {
84119,
},
["Cosmetic - Strike Impact (Visual Only - Base - no sound)"] = {
84121,
},
["Veleno della Paralisi"] = {
84125,
88876,
},
["Chiama Scorpide"] = {
84126,
89424,
},
["Evocazione: Attori di Lordaeron"] = {
84127,
},
["Evocazione: Sylvanas + Cavallo"] = {
84128,
},
["Summon FT Felstone 01"] = {
84129,
},
["Summon FT Felstone 02"] = {
84130,
},
["Summon FT Felstone 03"] = {
84131,
},
["Summon FT Andorhal 01"] = {
84132,
},
["Summon FT Andorhal 02"] = {
84133,
},
["Summon FT Andorhal 03"] = {
84134,
},
["Summon FT Andorhal 04"] = {
84135,
},
["Merci da Lancio"] = {
84136,
84138,
84141,
84142,
84144,
},
["Notifica Val'kyr"] = {
84145,
84195,
},
["Filo Tagliente"] = {
84146,
184046,
184050,
184759,
316422,
1249802,
1253053,
1272138,
},
["Pistola Irradiante"] = {
84148,
},
["Residuo Tossico"] = {
84150,
305245,
305720,
371002,
},
["Sirena Lamentosa"] = {
84152,
},
["Petrified Delicacies Complete Trigger"] = {
84153,
},
["Chiamata alle Armi"] = {
84155,
160051,
161332,
161334,
161337,
161340,
161341,
161363,
161364,
161368,
161369,
161370,
161371,
161676,
161677,
161678,
161679,
161904,
161929,
161930,
161931,
164978,
166291,
166331,
173678,
174884,
174888,
176427,
176429,
176455,
176456,
188735,
258372,
283662,
284524,
338387,
339625,
339626,
339637,
339646,
345917,
348123,
356684,
364858,
395266,
395268,
397251,
},
["Cancel Pebble Summon Aura"] = {
84156,
},
["Draco Caduto"] = {
84160,
},
["Cattura Energia"] = {
84163,
},
["Evocazione: Cavallo da Guerra dei Reietti"] = {
84164,
},
["Cavalca Cavallo di Sylvanas"] = {
84166,
},
["Evocazione: Totem Esaurito"] = {
84169,
},
["Depleted Totem Credit"] = {
84170,
},
["Fante Reietto"] = {
84177,
},
["Petrified Gloom Bat Cover"] = {
84178,
},
["General Trigger 01"] = {
84179,
270887,
287761,
},
["Uccidimi"] = {
84180,
84181,
},
["Lordaeron Completo"] = {
84185,
},
["Stand Anim w/ No Variants"] = {
84188,
110851,
},
["Aura dell'Area di Lordaeron"] = {
84189,
},
["Sparizione Guardiano Val'kyr Ammaliata"] = {
84191,
},
["Mazzo della Sorte"] = {
84193,
},
["Attivatore Generale 01"] = {
84194,
},
["Saluto della Guardia del Terrore"] = {
84199,
84200,
},
["The Reckoning: Summon Sylvanas"] = {
84208,
},
["The Reckoning: Summon Koltira"] = {
84209,
},
["Glifo - Deviazione"] = {
84210,
84212,
},
["The Reckoning: Summon Camera"] = {
84211,
},
["Ingegno Gnomesco"] = {
84213,
194543,
},
["The Reckoning: Channel Target Sylvanas"] = {
84214,
},
["Adorazione Naga"] = {
84216,
},
["Twilight Sermon Completion Credit"] = {
84217,
},
["The Reckoning: Summon Portal"] = {
84218,
},
["The Reckoning: Channel Target Koltira"] = {
84219,
},
["The Reckoning: Channel Target Portal"] = {
84221,
},
["Vehicle - Switch to Seat 1"] = {
84223,
281427,
},
["Vehicle - Switch to Seat 2"] = {
84224,
},
["Vehicle - Switch to Seat 3"] = {
84225,
},
["Vehicle - Switch to Seat 4"] = {
84226,
},
["Collegamento Spirituale Ferino"] = {
84230,
84231,
84236,
84237,
},
["The Reckoning: Chain 01"] = {
84239,
},
["Evocazione: Crocolisco"] = {
84242,
105309,
},
["Nascosto"] = {
84244,
141606,
141610,
180592,
215703,
260526,
265661,
270504,
274147,
311989,
316903,
326945,
335793,
342366,
343019,
343082,
343084,
355461,
362717,
362781,
372191,
431015,
463324,
463325,
470781,
471118,
471138,
1234057,
1283334,
},
["Vil Spore"] = {
84245,
},
["The Reckoning: Force Phase"] = {
84252,
},
["The Reckoning: Master Script"] = {
84255,
},
["Frantumacranio"] = {
84256,
277112,
407284,
407285,
},
["The Reckoning: Cancel Phase and Teleport"] = {
84257,
},
["The Reckoning: Summon Your Doppelganger"] = {
84258,
},
["Artiglio Strisciante"] = {
84263,
92137,
},
["Barile di Polvere da Sparo"] = {
84265,
196318,
196321,
196322,
205236,
205237,
205238,
205239,
205291,
396301,
1298916,
},
["Evocazione: Cavallo"] = {
84267,
},
["Evocazione: Gobbella"] = {
84268,
86753,
},
["Reverse Cast Ride - CUSTOM"] = {
84273,
},
["Ride Bunny - Seat 2"] = {
84275,
},
["Dust Explosion State Small"] = {
84277,
},
["Evocazione: Harrison"] = {
84278,
87673,
89360,
90384,
90727,
91527,
92855,
94010,
94051,
94249,
94276,
94576,
},
["Evocazione: Cassa 00"] = {
84279,
},
["Evocazione: Cassa 01"] = {
84280,
},
["Taglio del Flagello"] = {
84282,
},
["Summon Brazier Bunny"] = {
84284,
},
["Evocazione: Immagine Clonata"] = {
84285,
85911,
86266,
86782,
87668,
90717,
94055,
94141,
},
["Lancio Inverso Immagine Speculare"] = {
84287,
85913,
86271,
86783,
87669,
90745,
91429,
93995,
97281,
97650,
98066,
98580,
111233,
153034,
287844,
},
["Release Ebon Gargoyle Credit"] = {
84289,
},
["A Different Approach: Bunny to Zen'Kiki"] = {
84290,
},
["Evocazione: Pigmeo"] = {
84291,
},
["Timer Fase"] = {
84292,
},
["Phase Quest 1 and Transform"] = {
84293,
},
["Ping Tutte le Evocazioni 01"] = {
84295,
},
["Autofrastornamento"] = {
84296,
87691,
},
["Accensione Miccia"] = {
84299,
137472,
137481,
142072,
219631,
223215,
268412,
280513,
288201,
441545,
},
["Mod Visione Aura Miccia"] = {
84300,
},
["Ping Tutte le Evocazioni 02"] = {
84302,
},
["Ping Harrison 00"] = {
84303,
},
["Reverse Cast - Ping Harrison"] = {
84304,
},
["Bagnato Fradicio"] = {
84305,
},
["Ammollo"] = {
84306,
375249,
458290,
458292,
},
["Resurrezione Oscura"] = {
84307,
332697,
332830,
333031,
1252852,
},
["The Good People of Hearthglen: Vant Credit"] = {
84312,
},
["The Good People of Hearthglen: Mendelev Credit"] = {
84313,
},
["Evocazione: Casse"] = {
84314,
},
["The Good People of Hearthglen: Bree Credit"] = {
84315,
},
["The Good People of Hearthglen: Alphus Credit"] = {
84316,
},
["Utilizzo Veicolo - Sedile 4"] = {
84319,
},
["Player Spawn Nuke"] = {
84320,
},
["Summon Nuke Bunny"] = {
84322,
},
["Riproduci Suono Allarme"] = {
84326,
},
["Sacrificio Ardente"] = {
84327,
147422,
},
["Player Spawn Chests Vehicle"] = {
84328,
},
["Chests Invisible Beam"] = {
84329,
},
["Evocazione: Veicolo delle Casse"] = {
84330,
},
["Vilforma"] = {
84331,
},
["Visuale Metamorfosi"] = {
84332,
},
["Evocazione: Maglioinfame"] = {
84333,
},
["Teletrasporto Visuale"] = {
84334,
84830,
86952,
89322,
89351,
90802,
91427,
93475,
93944,
93948,
94018,
94056,
94190,
94250,
95489,
97399,
98080,
246109,
},
["Reverse Cast Ride Camera Bunny (Seat 5)"] = {
84335,
},
["Utilizzo Veicolo - Sedile 5"] = {
84336,
},
["Espelli Creatore di Demoni"] = {
84337,
},
["Teleport Player"] = {
84338,
89349,
236016,
290972,
},
["Camera Bunny Eject"] = {
84339,
},
["Carica Esplosiva di Nitronite Volatile"] = {
84340,
84409,
},
["Autoespulsione"] = {
84341,
},
["Depredatore di Bottino Automatico"] = {
84342,
84421,
140736,
225762,
},
["Raggio Relazionale"] = {
84343,
},
["Proiettore Olografico"] = {
84349,
},
["Brusio Fastidioso"] = {
84350,
},
["Barbecue dei Goblin"] = {
84351,
84352,
84429,
},
["Molto soddisfatto"] = {
84354,
},
["Visuale Pietra"] = {
84355,
},
["Create Portal (Blue Portal)"] = {
84358,
},
["Portale Blu"] = {
84359,
},
["Cavalca Beccotonante"] = {
84362,
},
["Completamento Senza Capitano ed Equipaggio"] = {
84363,
},
["Camera 1"] = {
84364,
},
["Camera 2"] = {
84365,
},
["Teleport - Baradin Hold"] = {
84367,
},
["Evocazione: Mucchio d'Oro"] = {
84369,
},
["Zeppy Cosmetic"] = {
84371,
},
["Fiamme Crepitanti"] = {
84372,
128880,
219832,
},
["Summon Drum & Flames"] = {
84373,
},
["Summon Water Elementals"] = {
84374,
},
["Turibolo Sacro"] = {
84375,
},
["Uther's Blessing: Area Aura"] = {
84377,
},
["Benedizione di Uther"] = {
84378,
85752,
187359,
},
["Colleziona Fregio dei Reietti"] = {
84379,
},
["Teleport - Slagworks"] = {
84380,
},
["Teleport - Warden's Vigil"] = {
84381,
},
["Teleport - Ironclad Garrison"] = {
84382,
},
["Teleport - East Spire"] = {
84383,
},
["Teleport - South Spire"] = {
84384,
},
["Teleport - West Spire"] = {
84385,
},
["Aureola di Ophelia"] = {
84388,
},
["Tawn Winterbluff Credit"] = {
84397,
},
["Stormcaller Mylra Credit"] = {
84398,
},
["Hargoth Dimblaze Credit"] = {
84399,
},
["Trasformazione di Ophelia"] = {
84400,
},
["Skull Shoulders"] = {
84401,
},
["Manciata di Viti d'Obsidio"] = {
84403,
},
["Occhiali da Giovane Ingegnere Rampante"] = {
84406,
},
["Arma da Fuoco ad Alto Potenziale"] = {
84411,
},
["Cassetta del Gran Pescatore"] = {
84415,
},
["Cassetta degli Attrezzi d'Elementio"] = {
84416,
},
["Rintuono Esplosivo"] = {
84417,
},
["Balestra a Pungiglione Accurata"] = {
84420,
},
["Assassino Cartonizzato"] = {
84425,
94548,
},
["Lenza Rinforzata al Calorbianco"] = {
84430,
95244,
},
["Spennagalline Ultrapotente"] = {
84431,
},
["Contraccolpo 5000"] = {
84432,
},
["Launch Quest"] = {
84437,
85968,
86592,
87965,
93079,
93217,
96356,
97334,
97335,
97336,
101618,
111622,
128267,
129199,
129202,
129207,
129209,
129214,
130044,
130057,
130058,
130059,
130064,
130072,
130565,
130566,
130567,
130568,
130570,
130572,
130578,
130582,
131745,
131749,
175328,
175354,
175363,
180189,
180190,
180191,
180194,
180201,
180206,
227326,
279850,
279851,
285147,
285251,
285782,
},
["Sventra Facce"] = {
84440,
89217,
},
["Effetto di Vilsoffio"] = {
84443,
},
["Bloody Explosion (Green) (World)"] = {
84444,
},
["Barriera Cristallina"] = {
84445,
},
["Creazione Lancia delle Stelle"] = {
84446,
},
["Ridotto a Brandelli"] = {
84447,
},
["Soffio Rovente"] = {
84448,
99384,
196621,
305978,
313973,
316704,
316875,
369799,
371017,
402048,
402049,
402050,
402051,
407393,
412556,
417312,
418680,
},
["Summon Provincial Minuteman 1 (Pet)"] = {
84452,
},
["General Trigger 1 on Rocks"] = {
84453,
},
["Fiotto di Sangue"] = {
84454,
90946,
},
["Evocazione: Miliziano Rozzo 2"] = {
84456,
},
["Evocazione: Miliziano Rozzo 3"] = {
84457,
},
["Evocazione: Miliziano Rozzo 4"] = {
84458,
},
["Individua Aura Scintillante"] = {
84459,
},
["Addestramento"] = {
84460,
89361,
136941,
140667,
140700,
140702,
258859,
323071,
},
["Aura Scintillante"] = {
84461,
89097,
93096,
244081,
},
["Unione della Terra"] = {
84462,
},
["Portale per il Maelstrom"] = {
84463,
84464,
},
["General Trigger 2 to Current Target"] = {
84471,
},
["Inizializza Scorta di Harrison"] = {
84473,
},
["Summon Harrison 00"] = {
84475,
},
["Harrison Escort Periodic"] = {
84476,
},
["Aura di Harrison"] = {
84477,
},
["Harrison Ping Applicato"] = {
84478,
},
["Harrison Ping Rimosso"] = {
84479,
},
["Armata dei contadini"] = {
84480,
},
["Missione Generica Individua Invisibilità 10"] = {
84481,
96718,
},
["Summon Provincial Minuteman 1 (Guardian)"] = {
84482,
},
["The Depravity of the Forsaken: Summon Camera"] = {
84483,
},
["The Depravity of the Forsaken: Summon Aradne"] = {
84484,
},
["Ciottolo"] = {
84492,
243631,
},
["Eruzione Cristallina"] = {
84493,
340165,
443494,
},
["General Trigger 4 to Current Target"] = {
84494,
},
["Vilcorruzione"] = {
84497,
84498,
180715,
180771,
182042,
182159,
184383,
184396,
184398,
184430,
184817,
184820,
184821,
184823,
184826,
184827,
185856,
188796,
189508,
193979,
227287,
227318,
228658,
230142,
232068,
232872,
236436,
237175,
237176,
237187,
237393,
237846,
237847,
239026,
239461,
240087,
241424,
241429,
416206,
422562,
1214370,
1272258,
},
["The Depravity of the Forsaken: Summon Val'kyr 2"] = {
84503,
},
["Forcecast Trapcap"] = {
84508,
},
["Ferito Mortalmente"] = {
84511,
93469,
130855,
183989,
223008,
247540,
},
["Barile di Birra Esplosiva"] = {
84514,
84516,
84517,
},
["Scarica del Tuono"] = {
84521,
84522,
188644,
198618,
198625,
198626,
198627,
198629,
198632,
198633,
198634,
198636,
198637,
198655,
198656,
198657,
198659,
198660,
198662,
198663,
198667,
198668,
198669,
198672,
198673,
198676,
198677,
198678,
198679,
198680,
198681,
198682,
198683,
198684,
198685,
198686,
198687,
198689,
198690,
198691,
198693,
198694,
198695,
198696,
198697,
198698,
198699,
198700,
},
["[DND] Immune"] = {
84523,
},
["The Depravity of the Forsaken: Force Phase"] = {
84525,
},
["Instabilità Elettrica"] = {
84526,
84527,
84529,
},
["Frenesia Alcolica"] = {
84528,
},
["Generic Camera Channeling Beam"] = {
84530,
88168,
},
["Cosmetic Net"] = {
84531,
84536,
112838,
160214,
},
["The Depravity of the Forsaken: Aradne Lightning"] = {
84532,
},
["Fanatismo"] = {
84535,
111376,
269262,
269267,
270596,
278615,
278982,
278989,
284459,
314179,
1237886,
},
["Aderenza Statica"] = {
84545,
87618,
87619,
171094,
171098,
210927,
211062,
211400,
351960,
390286,
390335,
390338,
390437,
390438,
390450,
394391,
394406,
396004,
412610,
412611,
412612,
415214,
},
["Guida Demolitore degli Orchi"] = {
84549,
84569,
},
["Deplezione"] = {
84550,
146360,
},
["Lying Wounded 1"] = {
84557,
},
["Lying Wounded 2"] = {
84558,
},
["Fiume di Sangue"] = {
84563,
128014,
142212,
153237,
153248,
175378,
175379,
216263,
297927,
297942,
},
["Barriera di Lame"] = {
84567,
103419,
149661,
149664,
149696,
},
["Distorsione Fasica"] = {
84568,
},
["Abbandono Demolitore"] = {
84573,
},
["Corrente a Getto"] = {
84576,
84577,
84578,
84610,
89771,
90675,
90676,
390949,
390956,
390995,
391000,
391001,
405103,
405113,
405125,
462817,
462820,
465947,
465948,
465949,
},
["Venti Devianti"] = {
84589,
},
["[DND] Branching Death"] = {
84592,
},
["Eruzione della Tempesta"] = {
84596,
84603,
88055,
88056,
136498,
275336,
404238,
427518,
447996,
456045,
456046,
456047,
456048,
456049,
},
["Murato"] = {
84597,
397705,
},
["Tromba d'Aria"] = {
84598,
131682,
131683,
131684,
131693,
131694,
154663,
},
["Summon Harrison 01"] = {
84600,
},
["Harrison Lancia Bastone"] = {
84602,
},
["Bonus di Controllo Difensore"] = {
84606,
},
["Bastione Difensivo"] = {
84608,
199128,
},
["Summon Staff Bunny"] = {
84624,
},
["On To Something Quest Complete"] = {
84625,
},
["Impatto del Bastone"] = {
84639,
},
["Brividi Ventosi"] = {
84645,
239549,
449731,
},
["Aura Timer del Veicolo"] = {
84648,
},
["Norsala Interact Credit"] = {
84649,
},
["Bastone di Trasformazione"] = {
84656,
},
["Sentinella di Feralas"] = {
84657,
},
["Guerriero di Ventolibero"] = {
84658,
},
["Visuale Raggio Lunare"] = {
84660,
96433,
98717,
128281,
193218,
240200,
240977,
},
["Generic Quest Invisibility 16"] = {
84667,
},
["Phase Shift 1"] = {
84676,
},
["Staff Camera Beam"] = {
84681,
},
["Utilizzo Veicolo - Sedile 1 - Lancio Invertito da Generico"] = {
84683,
},
["Lancio Inverso Cavalcabile S2"] = {
84686,
},
["Player Cast Beam"] = {
84688,
},
["Short Circuit Visual"] = {
84689,
93530,
94659,
},
["Short Circuit Visual 01"] = {
84690,
},
["[DND] Create Item - Sapta (H)"] = {
84694,
},
["[DND] Create Item - Sapta (A)"] = {
84696,
},
["[DND] Create Item - Totem (H)"] = {
84697,
},
["[DND] Create Item - Totem (A)"] = {
84698,
},
["Teletrasporto: Trono di Therazane"] = {
84699,
100335,
},
["Teletrasporto: Tempio della Terra"] = {
84700,
},
["Impatto Fulminante"] = {
84701,
111544,
},
["Bagliore Blu"] = {
84702,
},
["Raggio del Bastone al Guardiano"] = {
84703,
},
["Individua Invisibilità Missione 17"] = {
84704,
90941,
91971,
94680,
98218,
},
["Individua Invisibilità Missione 18"] = {
84707,
87236,
89216,
94477,
98071,
},
["Presenza di Cenarius"] = {
84708,
86464,
},
["Pozione Tossica"] = {
84713,
114873,
},
["Controllo della Testa di Ponte"] = {
84719,
84720,
},
["Fase Distorta"] = {
84737,
84838,
},
["Base Bagliore Blu"] = {
84744,
},
["Backup Raggio del Bastone al Guardiano"] = {
84750,
},
["Raptor Fossilizzato"] = {
84751,
90619,
},
["Cucciolo di Raptor Fossilizzato"] = {
84752,
89693,
},
["Invisibilità Missione 10"] = {
84753,
102371,
102389,
348617,
},
["Utilizza Veicolo di Tol Barad"] = {
84754,
},
["Invisibilità Missione 15"] = {
84755,
},
["Invisibilità Missione 5"] = {
84756,
88195,
95478,
332513,
},
["Invisibilità Missione 20"] = {
84757,
},
["Missione Individua Invisibilità 5"] = {
84758,
89521,
89531,
89559,
91416,
},
["Missione Individua Invisibilità 10"] = {
84759,
91639,
},
["Missione Individua Invisibilità 20"] = {
84760,
},
["Beam Test"] = {
84764,
},
["Invisibility Detection Quest 10 PLAYER"] = {
84771,
},
["Invisibility Detection Quest 5 PLAYER"] = {
84772,
},
["Timer Aura - Invis Detect 10"] = {
84773,
},
["Invisibility Detection Quest 15 PLAYER"] = {
84774,
},
["Timer Aura - Invis Detect 20"] = {
84775,
},
["Invisibility Detection Quest 20 PLAYER"] = {
84777,
},
["Timer Aura - Cancel See Invis 5 and 10"] = {
84778,
},
["Reverse Cast Ride S3 (DEMON CREATOR)"] = {
84779,
101334,
},
["Camera to Statue Beam"] = {
84781,
85333,
},
["Timer Aura - Add See Invis 15"] = {
84787,
},
["Fleshburner Cosmetic Fire Aura"] = {
84788,
},
["Fleshburner Cosmetic Fire Start"] = {
84789,
},
["Dispositivo di Comunicazione dei Reietti"] = {
84793,
},
["Boccale Nanico 2"] = {
84796,
},
["Dardo del Colpo Paralizzante"] = {
84799,
},
["Augh"] = {
84805,
84808,
84809,
},
["Lama degli Orchi"] = {
84818,
},
["Female Dwarf Carrying a Twilight Barrel"] = {
84823,
},
["Sound FX 00"] = {
84826,
},
["Maestria nello Scudo"] = {
84827,
169688,
184927,
},
["Furto d'Armi"] = {
84832,
207777,
229725,
},
["Assalto della Lama"] = {
84834,
},
["Arrivo Artiglieria"] = {
84841,
},
["Lama delle Anime"] = {
84849,
84850,
200084,
},
["Pozza Oscura"] = {
84853,
},
["Ombre Pungenti"] = {
84856,
84859,
103021,
103023,
339663,
},
["Scheggia Rocciosa"] = {
84857,
},
["Sbarramento dell'Artiglieria"] = {
84858,
84864,
108040,
108041,
175840,
175856,
175858,
175859,
175860,
175861,
175862,
175863,
175870,
175874,
177852,
177864,
177876,
177877,
177878,
177879,
177880,
177881,
177882,
177900,
},
["Tentacle Ground Burst Effects"] = {
84860,
},
["Trasformazione Tentacolo di Iso'rath"] = {
84861,
},
["Dardo Dorato"] = {
84869,
},
["Start Quest: Master Sergeant Zaren"] = {
84870,
},
["Sguazzo"] = {
84873,
},
["Generic Quest Invisibility 1 (Vehicle)"] = {
84877,
},
["Proto-Raggio"] = {
84878,
},
["Gilneas Camera 01"] = {
84882,
84884,
},
["Gilneas Camera 02"] = {
84885,
},
["Generic Quest Invisibility 9"] = {
84886,
},
["Maglioscuro"] = {
84887,
84888,
195767,
},
["Individua Invisibilità Missione 9"] = {
84889,
84894,
94050,
98115,
99040,
102367,
},
["Earthen Wing Flight Aura (ADD AREA RESTRICT)"] = {
84895,
},
["Evocazione: Carovana di Fiona"] = {
84897,
85066,
85393,
},
["Putrefazione"] = {
84900,
139315,
159228,
163240,
163241,
203095,
203096,
203097,
203535,
203536,
390220,
1244030,
1247378,
1255821,
1270443,
1270475,
1277016,
},
["Gruppo di Viaggio"] = {
84901,
},
["Evocazione: Tarenar Sferzasole"] = {
84902,
85217,
85402,
85405,
},
["The Rattle of Bones: Summon Arikara"] = {
84903,
},
["The Writ of History: Summon Arikara"] = {
84905,
},
["The Drums of War: Summon Arikara"] = {
84906,
},
["Generic Quest Invisibility 2 (Vehicle)"] = {
84908,
},
["Spada da Caccia di Joseph"] = {
84910,
},
["Seme di Lava"] = {
84911,
84913,
},
["Pennacchio di Lava"] = {
84912,
166516,
166518,
166519,
},
["Ghiaccio Liquido"] = {
84914,
84915,
84917,
},
["Aura Criogenica"] = {
84918,
},
["Sedia 03"] = {
84920,
84921,
90794,
90795,
91660,
91661,
},
["Manufatti degli Shu'halo"] = {
84925,
},
["Sedia 01"] = {
84926,
84927,
},
["Quest Credit: What Tomorrow Brings"] = {
84929,
},
["Teletrasporto: Telescopio"] = {
84930,
},
["Summon Gilneas Camera"] = {
84936,
},
["Evocazione: Arthura"] = {
84941,
85154,
85869,
},
["Arthura/Belmont Broadcast"] = {
84942,
},
["Evocazione: Aura Principale di Gilneas"] = {
84943,
},
["Evocazione: Belmont"] = {
84944,
85079,
},
["Morsa Gravitazionale"] = {
84948,
84952,
314054,
315576,
},
["Invoking the Serpent: The Rattle of Bones"] = {
84949,
},
["Invoking the Serpent: The Writ of History"] = {
84953,
},
["Invoking the Serpent: The Drums of War"] = {
84954,
},
["Individua Invisibilità Missione 19"] = {
84955,
94478,
94683,
98070,
},
["Chiamata del Cielo"] = {
84956,
90750,
90755,
},
["Generica Invisibilità Missione 19"] = {
84957,
},
["Tranquillizzato"] = {
84958,
286380,
465184,
},
["Amidst Death, Life: Flower Aura"] = {
84961,
},
["Inquisizione"] = {
84963,
111341,
200439,
202527,
204239,
207028,
219697,
313916,
},
["Seme di Rayne"] = {
84964,
},
["Corrente Ascensionale"] = {
84965,
84978,
84980,
84988,
84989,
85016,
85017,
85021,
85063,
85394,
85395,
85396,
85397,
87713,
87740,
87742,
89498,
89499,
89500,
89501,
95911,
95912,
104396,
109064,
207065,
207067,
207090,
207095,
207119,
207146,
212034,
212058,
214244,
236457,
255809,
298705,
301180,
301190,
301428,
302036,
305085,
309840,
309841,
309842,
315626,
315637,
322893,
388569,
415041,
441257,
1254359,
1285641,
1285646,
1285779,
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
["Overcharge Effect"] = {
84972,
},
["Modalità Assedio"] = {
84974,
175032,
},
["General Trigger 01 => Belmont"] = {
84975,
},
["Ricerca Portata Torre"] = {
84979,
},
["No Weapons for You!: Weapon Rack Fire"] = {
84981,
},
["Adunata Tempestosa"] = {
84982,
84983,
84986,
84987,
},
["Creator See Invis"] = {
84984,
},
["Cosmetic - Chains (Base -> Left Hand)"] = {
84990,
},
["Cosmetic - Chains (Base -> Right Hand)"] = {
84991,
},
["Trasformazione di Rayne"] = {
84995,
},
["Indicatore Incursione 1"] = {
84996,
},
["Indicatore Incursione 2"] = {
84997,
},
["Indicatore Incursione 3"] = {
84998,
},
["Indicatore Incursione 4"] = {
84999,
},
["Indicatore Incursione 5"] = {
85000,
},
["Olio di Strozzalupo"] = {
85003,
},
["Eruzione della Conquista"] = {
85011,
85022,
92216,
92220,
92221,
99717,
99718,
99748,
99749,
102439,
102440,
105135,
105136,
126707,
126708,
182059,
182060,
182068,
182072,
190026,
190028,
},
["Inizializza Evento"] = {
85012,
106268,
},
["Impeto della Dominazione"] = {
85013,
85024,
85027,
92218,
92219,
99719,
99720,
99742,
99743,
102435,
102436,
105137,
105138,
126705,
126706,
182057,
182058,
182067,
182070,
190027,
190030,
},
["Impeto della Vittoria"] = {
85014,
85032,
85034,
92217,
99721,
99722,
99746,
99747,
102432,
102433,
105139,
105140,
126700,
126702,
182062,
182063,
182069,
182071,
190025,
190029,
},
["Summon Harrison 02"] = {
85018,
},
["Evocazione: Guardiano 00"] = {
85019,
},
["Godfrey Quest Credit"] = {
85036,
},
["Update Godfrey Interactions"] = {
85037,
},
["Teletrasporto: Vashj'ir"] = {
85040,
221694,
},
["Gran Crociato"] = {
85043,
85416,
},
["Raggio della Fune di Harrison"] = {
85051,
},
["Crescita di Birra Forte dei Birratuono"] = {
85070,
},
["Ombre Intrecciate"] = {
85072,
},
["Generic Quest Invisibility 3 (Vehicle)"] = {
85076,
},
["Modalità Leva l'Assedio"] = {
85078,
},
["Attivatore Generale 02"] = {
85081,
},
["Burrasca Ululante"] = {
85084,
85085,
85086,
85136,
85137,
85158,
85159,
129963,
129964,
217966,
217967,
217968,
},
["Quest Credit: The Great Escape"] = {
85091,
},
["Update Player Auras"] = {
85092,
},
["Honor and Strength: Summon Rogues"] = {
85093,
},
["Honor and Strength: Summon Rogue SW"] = {
85094,
},
["Honor and Strength: Summon Rogue SE"] = {
85095,
},
["Generic Quest Invisibility 7"] = {
85096,
},
["Individua Invisibilità Missione 7"] = {
85097,
90431,
91950,
92033,
94704,
97747,
98542,
118028,
},
["Creatore Evocazione: Macerie"] = {
85116,
},
["Thrown Visual"] = {
85118,
},
["Cannone d'Assedio"] = {
85122,
85123,
85125,
85167,
183699,
224969,
235536,
235542,
260164,
263277,
},
["Travestimento da Cultista della Morte"] = {
85141,
},
["Summon Watcher Mount Bunny MAIN"] = {
85142,
},
["Preleva Campione di Liquido"] = {
85144,
},
["Evocazione: Gregario di Neferset 1"] = {
85148,
},
["Evocazione: Attori Frontali dei Reietti"] = {
85149,
},
["Evocazione: Cromush"] = {
85151,
85868,
90407,
90408,
},
["Evocazione: Daschla"] = {
85153,
85871,
},
["Evocazione: Walden"] = {
85155,
85518,
85926,
},
["Evocazione: Godfrey"] = {
85156,
85517,
85925,
},
["Evocazione: Cinereus"] = {
85157,
85519,
85927,
},
["Watcher Ride Bunny"] = {
85160,
},
["Evocazione: Gregario di Neferset 2"] = {
85162,
},
["Evocazione: Gregario di Neferset 3"] = {
85163,
},
["Summon Forsaken Front Camera"] = {
85164,
},
["Evocazione: Guardiano di Neferset 1"] = {
85168,
},
["Evocazione: Guardiano di Neferset 2"] = {
85169,
},
["Difesa Folgorante"] = {
85170,
86611,
86613,
86614,
86618,
86630,
86635,
94490,
96042,
},
["Maestro di Guerra Nahom"] = {
85171,
},
["Cosmetic - Cauldron Explosion (AOE)"] = {
85172,
},
["Cosmetic - BIG Cauldron Explosion (AOE)"] = {
85173,
},
["Fiamme Gelide"] = {
85174,
},
["Godfrey Kill Credit"] = {
85177,
},
["Evocazione: Gregario di Ramkahen 1"] = {
85180,
},
["Scintille della Forgia"] = {
85185,
},
["Ping Gregario di Ramkahen"] = {
85187,
},
["Muovi Gregari di Ramkahen"] = {
85188,
85212,
},
["Orco che Trasporta Uovo di Drago Rosso"] = {
85193,
},
["Falsa Partenza"] = {
85194,
363282,
},
["Orco che Trasporta sulla Spalla Uovo di Drago Rosso"] = {
85196,
},
["Trasformazione di Godfrey"] = {
85198,
},
["Trasformazione di Cinereus"] = {
85200,
},
["Trasformazione di Walden"] = {
85201,
},
["Seleziona Creatore dei Demoni"] = {
85203,
},
["Forcecast Nahom Battle Master"] = {
85204,
},
["Cancel 85149"] = {
85206,
},
["Summon Nahom Battle Camera"] = {
85208,
},
["Invisibilità Missione 12"] = {
85213,
},
["Evocazione: Grunt Mordiscure"] = {
85214,
},
["Despawn Same Creator"] = {
85215,
},
["Evocazione: Gidwin Treccedoro"] = {
85218,
85404,
96564,
},
["Evocazione: Arcieri di Ramkahen 1"] = {
85224,
},
["Ping Light Bunny"] = {
85225,
},
["Muovi Arcieri di Ramkahen"] = {
85226,
},
["Radiosità del Sole"] = {
85227,
90113,
92728,
131695,
},
["Umano che Trasporta Uovo di Drago Rosso"] = {
85229,
},
["Umano che Trasporta sulla Spalla Uovo di Drago Rosso"] = {
85230,
},
["Nano che Trasporta Uovo di Drago Rosso"] = {
85231,
},
["Alito Fetido"] = {
85234,
183051,
397401,
},
["Marciume del Cadavere"] = {
85236,
331651,
},
["Impatto della Traslazione"] = {
85237,
},
["Esplosione di Polvere"] = {
85238,
94026,
120296,
133874,
138970,
165427,
283759,
298776,
327169,
393856,
440704,
},
["Summon Dust Bunny 00"] = {
85239,
},
["Evocazione: Sciame Parlante"] = {
85243,
},
["Corruzione dei Worgen"] = {
85244,
98531,
98532,
},
["Pigmeo"] = {
85246,
},
["Impatto Getto Magico"] = {
85249,
134651,
},
["Conficca Lama"] = {
85252,
},
["Lezzo Marcio"] = {
85253,
85254,
},
["Verdetto dei Templari"] = {
85256,
138165,
138169,
192218,
213842,
224266,
267346,
283585,
339538,
383302,
404427,
},
["Incantamento di Lucan"] = {
85262,
},
["Evocazione: Custode d'Argento NO"] = {
85263,
},
["Evocazione: Custode d'Argento NE"] = {
85264,
},
["Evocazione: Custode d'Argento SE"] = {
85265,
},
["Evocazione: Custode d'Argento SO"] = {
85266,
},
["Afferra Caduta"] = {
85268,
85269,
85274,
85275,
85282,
89517,
89522,
89524,
89525,
89526,
214109,
214110,
},
["Evocazione: Lirastrasza"] = {
85270,
},
["Trasformazione in Alto Elfo di Lirastrasza"] = {
85271,
},
["Portal Cosmetic Beam"] = {
85273,
97703,
},
["Portal Beam Periodic Effect Summon"] = {
85276,
},
["Veleno di Shadra"] = {
85278,
},
["Craniata a Due Mani"] = {
85279,
85280,
},
["Resurrezione Agguato"] = {
85281,
},
["Guida Guardiano - Poggiapiedi"] = {
85286,
},
["Transport Phase Aura"] = {
85287,
},
["Colpo Furente"] = {
85288,
85384,
96103,
316452,
316453,
},
["Pooled Blood Puddle Visual"] = {
85290,
102254,
},
["Ricerca Agguato"] = {
85291,
85294,
86456,
86493,
413555,
413557,
413565,
},
["Vermillion Sentinel Grab State"] = {
85292,
},
["Spazzata del Draco"] = {
85293,
},
["Evocazione: Sentinella Vermiglia"] = {
85295,
},
["Summon Ride Bunny - Foot"] = {
85296,
},
["Load Screen Phase Aura"] = {
85297,
},
["Ping Foot Seat"] = {
85298,
},
["Reverse Cast Ride Seat 1"] = {
85299,
192114,
280937,
280938,
280963,
280964,
280965,
280966,
280967,
280968,
280969,
280970,
280971,
280972,
280973,
280974,
280975,
280976,
280977,
280978,
280979,
281699,
328162,
330655,
438460,
438461,
438462,
438463,
438464,
438465,
438466,
438467,
438468,
438469,
438470,
1303444,
},
["Summon Ride Bunny - Calf"] = {
85300,
},
["Ping Calf Seat"] = {
85301,
},
["Summon Ride Bunny - Hand"] = {
85302,
},
["Ping Hand Seat"] = {
85303,
},
["Summon Ride Bunny - Arm"] = {
85304,
},
["Ping Arm Seat"] = {
85305,
},
["Summon Ride Bunny - Neck"] = {
85306,
},
["Ping Neck Seat"] = {
85307,
},
["Prova della Cripta"] = {
85308,
},
["Watcher Ping Head Seat"] = {
85309,
},
["Ping Head Seat"] = {
85310,
},
["Summon Ride Bunny - Head"] = {
85312,
},
["Ping Jump Seat"] = {
85313,
},
["Generic Quest Invisibility 4 (Vehicle)"] = {
85314,
},
["Raggio della Fune di Harrison 01"] = {
85316,
94020,
},
["Portale per il Cratere di Dalaran"] = {
85317,
},
["Portale per Mausolea"] = {
85318,
},
["Evocazione: Sedile a Scomparsa"] = {
85321,
105042,
},
["Evocazione: Portale"] = {
85322,
111633,
114567,
162408,
189995,
199495,
199952,
203473,
203523,
217643,
298360,
323840,
323857,
389588,
400905,
421526,
421579,
1287924,
},
["Raggio della Fune di Harrison 02"] = {
85323,
94021,
},
["Forcecast Summon Lirastrasza"] = {
85324,
},
["Sorpresa del Pacco Dono di Landro"] = {
85325,
},
["Ping Watcher Mount"] = {
85326,
},
["Distruzione Cadavere di Thresh'jin"] = {
85327,
},
["Impatto Neutralizzante"] = {
85328,
},
["Camera to Harrison Beam"] = {
85329,
},
["Creator Summon Camera"] = {
85331,
},
["Lirastrasza Credit"] = {
85332,
},
["Evocazione: Vex'tul"] = {
85334,
},
["Morte di Vex'tul"] = {
85337,
},
["Evocazione: Bersaglio Torso"] = {
85338,
},
["Guarigione Draconica"] = {
85340,
85343,
85344,
85345,
294204,
294210,
300294,
363986,
376247,
},
["Ping Dust Bunnies"] = {
85341,
},
["Cosmetic - Alpha State 0% - Allow While Dead"] = {
85342,
},
["Summon Dust Bunny 01"] = {
85346,
},
["Ping Watcher Rider"] = {
85347,
},
["Summon Dust Bunny 02"] = {
85348,
},
["Ferito Gravemente"] = {
85352,
130854,
148491,
204237,
208093,
210985,
211699,
268618,
307887,
431918,
1251027,
},
["Vermillion Mender Credit"] = {
85353,
},
["Respiro del Pesce Palla"] = {
85354,
91722,
},
["Ping Finale Actors"] = {
85357,
},
["Transport Phase Bunny Spell"] = {
85358,
},
["Forma di Druido di Worgen"] = {
85359,
},
["Portale per Mulino d'Ambra"] = {
85360,
},
["Sfasamento Transdimensionale"] = {
85361,
},
["Furia di Al'Akir"] = {
85365,
85367,
},
["Blowdart Anim Replacement"] = {
85370,
},
["Salvataggio Sopravvissuto"] = {
85372,
},
["Raggio Dimensionale"] = {
85373,
},
["Skeleton Spawn Effect"] = {
85374,
},
["Kill Credit: TD Warfare Chapter III"] = {
85376,
},
["Scarica di Sabbia"] = {
85377,
85843,
},
["Evocazione: Thordun"] = {
85378,
},
["Kill Credit for Wildhammer Escort"] = {
85382,
},
["Posizionamento Seme di Rubino"] = {
85389,
},
["Update Player Phase/Auras"] = {
85398,
85954,
89457,
94634,
134209,
150096,
152542,
153431,
221842,
387852,
1218007,
1228505,
},
["Generic Quest Invisibility 5 (Vehicle)"] = {
85399,
},
["Collasso Dimensionale"] = {
85400,
},
["Fiamma Logorante"] = {
85401,
221093,
221269,
221270,
286541,
421315,
421316,
423610,
423614,
},
["Rivela: Zona Invisibilità Missione 20 (Scudo di Mulino d'Ambra)"] = {
85406,
},
["Ogres & Ettins: Cosmetic Throw Boulder - South"] = {
85407,
},
["Stato Ferito Gravemente Addormentato"] = {
85408,
},
["Trasformazione del Mago di Mulino d'Ambra"] = {
85409,
},
["Trasformazione dell'Arcimago Altaeric"] = {
85410,
},
["Pozza di Sangue"] = {
85412,
85470,
85471,
85476,
167641,
188852,
188863,
188864,
188870,
251781,
251782,
252019,
252024,
258003,
258004,
294667,
294669,
1301052,
},
["Pooled Blood Grow Visual"] = {
85413,
85414,
},
["Vedi Thordun sulla Riva"] = {
85426,
},
["Vedi Thordun ad Altariva"] = {
85427,
},
["Pooled Blood Transform"] = {
85430,
},
["Bengala di Alascura"] = {
85431,
},
["Duskwing's Flare Visual"] = {
85432,
},
["Maledizione del Guardiatombe"] = {
85434,
},
["Scatola del Bottino di Landro"] = {
85435,
},
["Lama Perversa"] = {
85436,
115024,
333376,
333387,
344230,
},
["Summon Flower, Red"] = {
85439,
},
["Summon Flower, Red Stemmed"] = {
85440,
},
["Summon Flower, Blurple"] = {
85441,
},
["Summon Flower, Blurple Stemmed"] = {
85442,
},
["Summon Flower, Green"] = {
85443,
},
["Summon Flower, Green Stemmed"] = {
85444,
},
["Incantamento di Narianna"] = {
85447,
},
["Maestro di Detonazione"] = {
85450,
},
["Camminata della Morte"] = {
85451,
},
["Stray Land Mine - Summon Explosion Bunny"] = {
85452,
},
["Informazioni dell'Ingegnere d'Assedio del Flagello"] = {
85453,
},
["Ogres & Ettins: Cosmetic Throw Boulder - North"] = {
85465,
},
["Hand Cast Visual"] = {
85469,
85475,
},
["Reimposta Forza del Raggio Laser"] = {
85472,
},
["[DND] Hide Text"] = {
85474,
},
["Sangue Coagulato"] = {
85477,
136051,
258525,
273198,
273451,
278548,
278550,
278553,
278557,
311145,
},
["Fumogeno d'Artiglieria"] = {
85478,
85481,
},
["Call in the Artillery: Cannonball - South"] = {
85485,
},
["Call in the Artillery: Cannonball - Southwest"] = {
85486,
},
["Call in the Artillery: Cannonball - Northeast"] = {
85489,
},
["Forza Uovo Vermiglio"] = {
85491,
},
["Call in the Artillery: Cannonball - North"] = {
85493,
},
["Velocità della Luce"] = {
85499,
252088,
306396,
1227878,
1253055,
},
["Uldum Mercenary Kit"] = {
85500,
},
["Timer dell'Alito di Fuoco Vermiglio"] = {
85501,
},
["Aura dell'Alito di Fuoco Vermiglio"] = {
85502,
},
["Alito di Fuoco Vermiglio"] = {
85503,
},
["Spostamento Vermiglio"] = {
85505,
85506,
},
["Maestro Spostamento Vermiglio"] = {
85507,
},
["Messaggio dal Fronte della Battaglia"] = {
85515,
},
["Evocazione: Aura Principale del Fronte della Battaglia"] = {
85516,
},
["Difesa Vile"] = {
85521,
},
["Piazzamento Mina Periodico"] = {
85523,
},
["Vigore del Reietto"] = {
85524,
280844,
},
["Chiamata di Lordaeron"] = {
85525,
},
["Forma Portale"] = {
85528,
85529,
},
["Portal to Stormwind Visual"] = {
85530,
},
["Prefight Visual: North"] = {
85532,
},
["Vedi Portale ad Altariva"] = {
85533,
},
["Colpo Feroce"] = {
85534,
186692,
248353,
},
["Crescita Asfissiante"] = {
85535,
},
["Prefight Visual: West"] = {
85537,
},
["Prefight Visual: East"] = {
85538,
},
["Portale di Roccavento per Altariva"] = {
85545,
},
["Portale di Altariva per Roccavento"] = {
85546,
},
["Mod Visione Aura - Diario dell'Esploratore"] = {
85548,
},
["Cosmetic - Loot Sparkles (Mod Aura Vision 1)"] = {
85549,
112882,
116228,
},
["Rianima Bestia Cadaverica"] = {
85550,
},
["Evocazione: Crescita Asfissiante"] = {
85551,
},
["SI:7 Drop: Summon Wildhammer Gryphon"] = {
85552,
},
["The Baron's Cannon - Parachute Periodic"] = {
85557,
},
["The Baron's Cannon - Force Cast Fall Aura"] = {
85558,
},
["Loot Sparkles (Mod Aura Vision 1)"] = {
85560,
},
["Portal to Highbank Visual"] = {
85561,
},
["Realtà Mutata"] = {
85564,
291411,
},
["Summon Baron's Cannon Bunny"] = {
85565,
},
["Venti Assordanti"] = {
85573,
89136,
93166,
},
["Guarigione d'Ombra"] = {
85575,
85577,
176516,
205099,
205100,
207166,
},
["Venti Indebolenti"] = {
85576,
89137,
93168,
},
["Venti Gelidi"] = {
85578,
89135,
93163,
118438,
118441,
136260,
176207,
176215,
192033,
192037,
192038,
192052,
198348,
198484,
202062,
235224,
326787,
326788,
326795,
327364,
327478,
375654,
382103,
382106,
1216953,
1247554,
},
["Quest Credit: Of No Consequence"] = {
85580,
},
["Of No Consequence Dummy"] = {
85581,
},
["Paracadute degli Spargifumo"] = {
85582,
},
["Evocazione: Pozzo di Luce d'Argento"] = {
85590,
},
["Bagliore del Pozzo di Luce"] = {
85591,
},
["Raffica di Luce"] = {
85593,
455905,
455906,
459194,
1254706,
},
["Sovraccarico Sacro"] = {
85594,
},
["Light Barrage Visual"] = {
85601,
},
["Force Trigger"] = {
85603,
85605,
85607,
85744,
},
["Pietra del Ritorno di Gidwin"] = {
85609,
},
["Fune Mano Sinistra di Fiona"] = {
85610,
},
["Fune Mano Destra di Fiona"] = {
85611,
},
["Amuleto Fortunato di Fiona"] = {
85612,
},
["Olio per armi di Gidwin"] = {
85613,
},
["Talismano di Tarenar"] = {
85614,
},
["Bambola di Pamela"] = {
85615,
},
["Polsiere di Vex'tul"] = {
85616,
},
["Diario di Argus"] = {
85617,
},
["Pietra di Rimblat"] = {
85618,
},
["Ingranaggio di Beezil"] = {
85619,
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
["Invisibilità Missione 7"] = {
85629,
},
["Postura Lenta del Tentacolo"] = {
85630,
85632,
85633,
},
["Kor'kron Drop: Summon Crushblow Wind Rider"] = {
85631,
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
["Cura Periodica Famiglio"] = {
85642,
},
["Lancia Adombrata"] = {
85644,
85645,
},
["GFR: Summon Gidwin Goldbraids"] = {
85649,
},
["GFR: Summon Baroness Anastari"] = {
85650,
},
["GFR: Summon Tarenar Sunstrike"] = {
85651,
},
["GFR: Summon Fiona"] = {
85652,
},
["GFR: Summon Rimblat Earthshatter"] = {
85653,
},
["Azil Visual"] = {
85654,
},
["GFR: Summon Argus Highbeacon"] = {
85655,
},
["GFR: Summon Vex'tul (Live)"] = {
85656,
},
["GFR: Summon Lord Raymond George"] = {
85657,
},
["GFR: Summon Vex'tul (Dead)"] = {
85658,
},
["GFR: Summon Pamela Redpath"] = {
85659,
},
["GFR: Summon Camera"] = {
85663,
},
["Fiamme Ombrali"] = {
85664,
85679,
},
["Move the Mountain: Hidden Explosives Detonated"] = {
85665,
},
["Provocazione Guardiano"] = {
85667,
},
["Calcio Rotante"] = {
85668,
108262,
115156,
121250,
128304,
128305,
131761,
138708,
165553,
182680,
255288,
1238360,
},
["Script Protettori Agro"] = {
85670,
},
["Ricerca Portata Torre Periodico"] = {
85671,
},
["Protettori Agro"] = {
85672,
},
["Parola di Gloria"] = {
85673,
150631,
280098,
315921,
},
["Evocazione: Dempsey"] = {
85678,
},
["GFR: Summon Doppelganger"] = {
85680,
},
["Stivale da Lancio"] = {
85681,
},
["GFR: Mirror Image Aura"] = {
85682,
},
["GFR: Script Effect Player Cast Mirror Image"] = {
85683,
},
["Stand Anim Variation 0 Only"] = {
85684,
},
["Summon Infernal Dummy"] = {
85686,
},
["Aura Protettori Agro"] = {
85688,
},
["Astuzia della Volpe"] = {
85690,
},
["Comunione con gli Spiriti"] = {
85695,
85707,
85708,
85781,
85782,
85783,
140251,
143324,
149733,
},
["Vista dello Zaffiro"] = {
85697,
},
["Move the Mountain: Summon Skullcrusher the Mountain"] = {
85698,
},
["Assalto delle Fauci di Drago"] = {
85700,
146704,
146747,
},
["Move the Mountain: Purple Cloud"] = {
85701,
},
["Cancel Sapphire Sight"] = {
85703,
},
["Visuale Sabbie Soffocanti"] = {
85704,
},
["Potere Sacro!"] = {
85705,
},
["Benedizione del Fuoco"] = {
85709,
90279,
90280,
},
["Benedizione dell'Aria"] = {
85711,
},
["Benedizione della Terra"] = {
85712,
404243,
},
["Sbocciafuoco"] = {
85717,
85718,
99017,
166489,
166490,
166491,
166492,
166560,
166562,
166567,
166572,
},
["Cielo"] = {
85719,
87850,
124084,
189634,
189635,
202216,
207069,
280528,
281433,
},
["Segnalatore d'Attacco"] = {
85720,
243345,
243350,
243351,
243352,
243353,
},
["Grano Scoppiettante"] = {
85723,
85724,
85729,
},
["Frantumazione Disarmata"] = {
85732,
},
["Succo Infetto"] = {
85733,
},
["Schianto Zucca"] = {
85735,
},
["Marcio fino al Midollo"] = {
85737,
},
["Attivatore Conversazione 06"] = {
85743,
},
["Crowley Soggiogato e Catturato"] = {
85750,
},
["Evocazione: Trogg Rabbioso"] = {
85754,
},
["Winds Distance Checker"] = {
85763,
},
["TAD Tractor Beam"] = {
85771,
},
["Ride TAD"] = {
85772,
},
["Raffica dei Goblin"] = {
85773,
85774,
},
["Force Cast Ride TAD"] = {
85775,
},
["Summon Mortar Bunny"] = {
85778,
},
["Cosmetic - Alpha State 50% (Allow While Dead)"] = {
85779,
},
["Gemito d'Agonia"] = {
85780,
},
["Evocazione: Heth'Jatar"] = {
85784,
},
["Pergamena Runica della Robustezza II"] = {
85785,
},
["Corruttore dell'Anima"] = {
85788,
},
["Anima Corrotta"] = {
85790,
139071,
155229,
167899,
167926,
184700,
340784,
340786,
344919,
},
["Rabbia della Nube Oscura"] = {
85791,
},
["Anima Infranta"] = {
85792,
196844,
196845,
218886,
321127,
1218617,
1218619,
1218620,
1226493,
1296107,
1317484,
1317487,
1317490,
1317491,
1317564,
},
["Creazione Diario dell'Esploratore"] = {
85796,
},
["Creazione Occhiali Rotti"] = {
85798,
},
["Combustione di Fase"] = {
85799,
},
["Bonus Danni Critici Incantatore DpS"] = {
85801,
},
["Guaritore Altruista"] = {
85804,
114250,
128863,
216777,
469434,
469435,
},
["Cancel Summon Tarenar Sunstrike"] = {
85807,
},
["Generic Quest Invisibility 6 (Vehicle)"] = {
85809,
},
["Individua Invisibilità Missione 20"] = {
85810,
87867,
89215,
89949,
91953,
98304,
99354,
},
["Chiamata del Capo Tribù"] = {
85812,
85814,
85815,
},
["Generica Invisibilità Missione 20"] = {
85813,
},
["GFR: Summon Beezil Linkspanner"] = {
85833,
},
["Fermezza Ancestrale"] = {
85838,
85856,
},
["RigorORSItà"] = {
85847,
},
["Incantesimo di Dialogo del Compagno"] = {
85848,
},
["Bambola di Pamela - Evocazione"] = {
85849,
},
["Anima del Vuoto"] = {
85850,
85852,
85853,
140521,
140522,
175816,
},
["Visuale Catena 2"] = {
85861,
},
["Mortar Being Fired"] = {
85862,
},
["Frantumazione del Troglodita"] = {
85867,
},
["Script Principale dell'Evocazione: Finale"] = {
85872,
85955,
},
["Flusso di Gratitudine"] = {
85873,
},
["Console Luminosa con Fumo"] = {
85875,
},
["Evocazione: Sventradraghi"] = {
85879,
},
["Silverpine Finale Master Summon Script (Bad Guys)"] = {
85880,
},
["Evocazione: AICast Cattivo"] = {
85881,
},
["Mod Visione Aura Barile di Polvere"] = {
85884,
},
["Evocazione: Guardiano 01"] = {
85885,
},
["Deathblade Shredder - Missile Launcher Visual"] = {
85886,
},
["Summon Watcher Mount Bunny 01"] = {
85887,
},
["Visuale Bengala d'Argento"] = {
85888,
},
["Bengala d'Argento"] = {
85889,
},
["Ping Watcher Mount 01"] = {
85890,
},
["Camera to Statue Beam 01"] = {
85893,
},
["Evocazione: Guardiano 02"] = {
85895,
},
["Summon Watcher Mount Bunny 02"] = {
85896,
},
["Evocazione: Esperto Recuperi"] = {
85897,
},
["Evocazione: Schermagliatore di Altariva"] = {
85899,
},
["Up to the Citadel: Summon SI:7 Squad Commander"] = {
85902,
},
["Up to the Citadel: Summon SI:7 Agent"] = {
85903,
},
["Ping Finale Actors 01"] = {
85905,
},
["Evocazione: Guardiano 03"] = {
85907,
},
["Summon Watcher Mount Bunny 03"] = {
85908,
},
["Riparazioni"] = {
85910,
},
["Evocazione: Segatronchi della Lama Mortale"] = {
85914,
},
["Raffica di Razzi della Lama Mortale"] = {
85915,
},
["Up to the Citadel: Summon Kor'kron Squad Commander"] = {
85916,
},
["Up to the Citadel: Summon Kor'kron Assassin"] = {
85917,
},
["Difesa del Segatronchi"] = {
85921,
},
["Pre-Tipping Aura"] = {
85923,
},
["Silverpine Finale Master Summon Script (Godfrey+)"] = {
85924,
},
["AICast Godfrey + Evocazione"] = {
85928,
},
["Trasformazione Creatore"] = {
85929,
},
["Summon Falling Rocks 00"] = {
85930,
},
["Attivatore Sylvanas 01"] = {
85931,
},
["Lancio Inverso Evocazione: Rocce"] = {
85932,
},
["Evocazione: Rocce Script"] = {
85933,
},
["Scudo delle Val'kyr"] = {
85934,
},
["Evocazione: Rocce Cadenti 01"] = {
85935,
},
["Evocazione: Rocce Cadenti 02"] = {
85936,
},
["Summon Dust Bunny 03"] = {
85937,
},
["Summon Dust Bunny 04"] = {
85938,
},
["Summon Dust Bunny 05"] = {
85939,
},
["Summon Dust Bunny 06"] = {
85940,
},
["Summon Dust Bunny 07"] = {
85941,
},
["Summon Dust Bunny 08"] = {
85942,
},
["Summon Dust Bunny 09"] = {
85943,
},
["Individua Invisibilità 10"] = {
85945,
152674,
},
["Creator Cast See Invis"] = {
85947,
},
["Assalto Putrescente"] = {
85948,
295871,
295893,
1240994,
},
["Camera Eject"] = {
85949,
},
["Ping Clone"] = {
85951,
86841,
87399,
87686,
97653,
},
["Città rase al suolo"] = {
85952,
},
["Evocazione: AICast Arthura & Co."] = {
85956,
},
["Cancel Daschla"] = {
85957,
},
["Cancel Arthura"] = {
85958,
},
["Cancel Agatha"] = {
85959,
},
["Cancel Cromush"] = {
85960,
},
["Aura BFF Finale"] = {
85961,
},
["Evocazione: Devastatori dell'Aria 01"] = {
85969,
},
["Evocazione: Devastatori dell'Aria 02"] = {
85970,
},
["Evocazione: Devastatori dell'Aria 03"] = {
85971,
},
["Evocazione: Gregario di Ramkahen 0"] = {
85972,
},
["Evocazione: Elementale della Tempesta di Sabbia 01"] = {
85973,
},
["Evocazione: Elementale della Tempesta di Sabbia 02"] = {
85974,
},
["Maestro di Guerra delle Distese Bruciate"] = {
85975,
},
["Forcecast Scorched Expanse Battle Master"] = {
85976,
},
["Summon Scorched Expanse Camera"] = {
85977,
},
["Camera Invisibility 19"] = {
85978,
},
["Up to the Citadel: Summon Cho'gall - Alliance"] = {
85998,
},
["Assorbimento Fetido"] = {
86002,
},
["Inerte"] = {
86003,
86022,
276725,
314838,
319522,
398267,
401329,
404657,
},
["Inchiostro di Nerocupo"] = {
86004,
},
["Inchiostro Infernale"] = {
86005,
},
["Illustre Gran Maestro Runografo"] = {
86009,
},
["Meteorite del Crepuscolo"] = {
86013,
86014,
88518,
},
["Up to the Citadel: Cho'gall's Backhand"] = {
86032,
},
["Mano di Gul'dan"] = {
86040,
105174,
176725,
194227,
196282,
206844,
209125,
209126,
210015,
212256,
212258,
212262,
212721,
212722,
215736,
215738,
215739,
270215,
464890,
464895,
1250188,
1250273,
},
["Scarica della Terra"] = {
86042,
99708,
},
["Mazzo del Vulcano"] = {
86043,
},
["Alito del Drago"] = {
86059,
125030,
353759,
357210,
362010,
362019,
367980,
386509,
405814,
406098,
406227,
406229,
406233,
406247,
408570,
408576,
409026,
409675,
413074,
433874,
449647,
459478,
459479,
1236943,
1247728,
},
["Rimuovi Individua Invisibilità 11"] = {
86060,
},
["Up to the Citadel: Summon Cho'gall - Horde"] = {
86062,
},
["Ombre Erranti"] = {
86064,
86065,
},
["Zaino Lanciafiamme"] = {
86066,
158495,
},
["Fase di Decontaminazione 1"] = {
86075,
},
["Fendente Vorace"] = {
86076,
},
["Tecnico Generico della Compagnia Bravo"] = {
86078,
},
["Taglio Terreno"] = {
86079,
},
["Cannone Pulito, Raffica Pulito"] = {
86080,
},
["Lightning Nova Periodic"] = {
86083,
},
["Fase di Decontaminazione 2"] = {
86084,
},
["Fase di Decontaminazione 3"] = {
86086,
},
["Tiro Super Potente"] = {
86090,
},
["Fatuomanzia"] = {
86091,
},
["Specializzazione: Armature di Cuoio"] = {
86092,
86093,
86096,
86097,
86104,
120224,
120225,
120227,
178976,
226359,
1277734,
},
["Fase di Decontaminazione 2 (Alterna)"] = {
86098,
},
["Specializzazione: Armature di Maglia"] = {
86099,
86100,
86108,
86538,
366524,
},
["Specializzazione: Armature a Piastre"] = {
86101,
86102,
86103,
86110,
86113,
86535,
86536,
86537,
86539,
},
["Decontaminazione"] = {
86106,
273562,
1216631,
},
["Pozza di Ghiaccio"] = {
86107,
86111,
86122,
},
["Evocazione: Pappagalli dei Mari del Sud"] = {
86109,
86114,
86196,
86197,
86198,
},
["Hillbreaker AoE"] = {
86112,
},
["Evocazione: Ingegnere dei Mari del Sud"] = {
86115,
86225,
},
["Evocazione: Granatiere dei Mari del Sud"] = {
86116,
86117,
86186,
86187,
86188,
},
["Evocazione: Piromane dei Mari del Sud"] = {
86118,
86119,
86120,
86178,
86179,
},
["Chiudi"] = {
86135,
86312,
},
["Animus della Piaga"] = {
86137,
},
["Effetto di Trasformazione in Combattimento di Mantogrigio"] = {
86141,
},
["Gira"] = {
86142,
},
["Scuoti"] = {
86145,
},
["Burrasca Tagliente"] = {
86182,
239432,
},
["Evocazione: Tornado"] = {
86192,
142717,
364497,
},
["A Fiery Reunion: Initiate Goldmine Channel at Magmatooth"] = {
86201,
},
["Brezza Leggera"] = {
86204,
86205,
86206,
86207,
86208,
95217,
95218,
184907,
185098,
290654,
374426,
},
["Zona del Crepuscolo"] = {
86210,
86214,
93553,
},
["Mazzo dell'Uragano"] = {
86217,
},
["Estinzione del Crepuscolo"] = {
86226,
86227,
87945,
},
["Mazzo del Terremoto"] = {
86229,
},
["Mazzo dello Tsunami"] = {
86241,
},
["Right Check, Master"] = {
86252,
},
["Left Check, Master"] = {
86253,
},
["Speed Check, Master"] = {
86254,
},
["Avviso Sgroppata a Sinistra"] = {
86255,
},
["Avviso Sgroppata a Destra"] = {
86256,
},
["Avvertimento Velocità"] = {
86257,
},
["Globi delle Stelle"] = {
86263,
},
["Attivazione Segnalatore"] = {
86264,
124718,
200547,
200556,
229400,
307953,
326598,
326600,
326612,
413901,
},
["Tiro Massimo"] = {
86265,
87021,
},
["Scudo Ciclonico"] = {
86267,
86292,
414573,
},
["Camera to Clone Beam"] = {
86269,
},
["Applica Aura Dummy"] = {
86272,
},
["Teletrasporto: Superficie"] = {
86278,
259843,
350876,
},
["Move the Mountain: Skullcrusher's Jump Anim Kit"] = {
86283,
},
["Orlo della Bufera"] = {
86284,
86295,
86299,
86309,
86310,
86311,
86329,
413156,
},
["Canale Visuale Liam"] = {
86285,
},
["Spacca Cassa"] = {
86286,
},
["Portale Collassante del Crepuscolo"] = {
86291,
86296,
},
["[DND] Vehicle Force Passenger 1 Send Event Points"] = {
86294,
},
["Refresh Gnomeregan Zone Aura"] = {
86297,
},
["Force Cast Refresh Gnomeregan Zone Aura"] = {
86298,
},
["Forged Documents Trigger Spell"] = {
86300,
},
["Crepuscolo Instabile"] = {
86301,
86302,
86305,
103766,
},
["Raduna Forza"] = {
86307,
},
["Portal Overload: Lightning Xplosion"] = {
86313,
},
["Portal Overload: Dust Xplosion"] = {
86322,
},
["Portal Overload: Frost Xplosion"] = {
86323,
},
["Click to Ride Trigger"] = {
86324,
},
["Smuggler's Hole Kill Credit"] = {
86325,
},
["Gimme Shelter Qualification Aura"] = {
86326,
},
["Segnale per Adarrah"] = {
86327,
},
["Colpo del Pesce Palla"] = {
86328,
},
["Unbinding: Enslaved Inferno On Death"] = {
86333,
},
["Invocazione dell'Inferno"] = {
86334,
},
["Unbinding: Enslaved Tempest On Death"] = {
86335,
},
["Benedizione della Tempesta"] = {
86336,
267830,
1289229,
1310311,
},
["Unbinding: Enslaved Waterspout On Death"] = {
86337,
},
["Favore della Manifestazione d'Acqua"] = {
86338,
},
["Evocazione: Tempesta"] = {
86340,
205074,
241329,
377414,
377426,
384727,
384729,
394936,
394937,
398707,
398710,
398711,
398712,
413150,
413151,
413152,
413153,
413154,
413155,
},
["Warden's Game: Summon Pawn"] = {
86342,
},
["Warden's Game: Summon Controller"] = {
86343,
},
["Console Luminosa con Meno Fumo"] = {
86348,
},
["Istruzioni per Cavalcare il Cavalluccio Marino"] = {
86358,
},
["Stendardo delle Fauci di Drago"] = {
86366,
86409,
},
["Warden's Game: Teleport Effect"] = {
86368,
},
["Ornamento di Conchiglie"] = {
86370,
},
["Erunak Success Ping"] = {
86372,
},
["Ult Checker"] = {
86373,
},
["Turbine Sferzante"] = {
86374,
},
["Iscrizione del Rapidacciaio"] = {
86375,
},
["Stendardo dei Granmartello"] = {
86376,
86393,
},
["Distruzione Fulgente"] = {
86379,
86380,
86386,
86406,
86408,
93063,
},
["Dazzling Destruction Stalker Visual"] = {
86383,
},
["Distract Them for Me: Alys Finnsson's Worgen Transform"] = {
86384,
},
["Evocazione: Distruzione Fulgente"] = {
86385,
},
["Presenza di Hakkar"] = {
86387,
86390,
},
["Warden's Game: Despawn All Summons"] = {
86394,
},
["SUMMON DRAGONSPAWN VEHICLE (RENAME)"] = {
86399,
},
["Colata di Melma dello Gnomo Contaminato"] = {
86400,
},
["Iscrizione del Mantoleone"] = {
86401,
},
["Iscrizione del Principe Terreno"] = {
86402,
},
["Iscrizione del Vilfuoco"] = {
86403,
},
["Prigione Opalescente"] = {
86407,
},
["Esplosione di Bolle"] = {
86411,
86412,
86413,
},
["Animazione Zombi dello Gnomo Contaminato"] = {
86414,
},
["Beneficio Protezione dal Crepuscolo"] = {
86415,
},
["Decostruzione"] = {
86416,
366297,
},
["Cayden Ambush Quest Credit"] = {
86417,
},
["Evocazione: Nucleo di Fusione"] = {
86418,
},
["Nucleo di Fusione"] = {
86419,
86427,
},
["Aura del Nucleo di Fusione"] = {
86420,
},
["Calpestamento Nucleo di Fusione"] = {
86422,
},
["Gnaws to Bait Beam Ping"] = {
86423,
},
["Botto del Caprone"] = {
86425,
},
["Sentinel's Game: Summon Start Pawn"] = {
86429,
},
["Sentinel's Game: Summon Complete Pawn"] = {
86430,
},
["Sentinel's Game: Summon Pawn 01"] = {
86431,
},
["Sentinel's Game: Beam"] = {
86432,
},
["Sussulto di Gnaws"] = {
86433,
},
["Sentinel's Game: Validated Beam"] = {
86435,
},
["Teletrasporto Grub"] = {
86436,
},
["Osserva Gnaws 02"] = {
86437,
},
["Bloody Explosion LARGE"] = {
86438,
105920,
},
["Tempesta di Vento"] = {
86453,
86454,
86455,
136577,
145286,
145817,
165820,
167561,
252934,
285151,
304361,
304363,
304365,
304367,
304368,
381911,
403706,
433252,
433253,
433256,
433263,
433264,
433265,
435257,
435258,
435259,
435260,
435261,
435262,
},
["Mod Velocità Cavalcatura: Cavalcatura Standard"] = {
86457,
307623,
},
["Mount Speed Mod: Epic Ground Mount"] = {
86458,
},
["Mod Velocità Cavalcatura: Cavalcatura Volante Standard"] = {
86459,
307621,
},
["Mod Velocità Cavalcatura: Cavalcatura Volante Epica"] = {
86460,
307620,
},
["Mod Velocità Cavalcatura: Cavalcatura Volante Leggendaria"] = {
86461,
307619,
},
["Aura Lancio Punto Debole dello Squalo"] = {
86462,
},
["Lancio Punto Debole dello Squalo"] = {
86463,
},
["Ascia d'Elementio"] = {
86466,
},
["Arcobaleno Singolo"] = {
86483,
},
["[DND] Gossip NPC Master Appearance"] = {
86484,
442190,
},
["Coup de Grace: Lirastrasza's Fireball - Trigger"] = {
86485,
},
["Coup de Grace: Lirastrasza's Fireball - Effect"] = {
86486,
},
["Fiamme Favolose"] = {
86495,
86497,
86503,
86505,
86506,
},
["Mod Velocità Cavalcatura: Cavalcatura al Passo"] = {
86496,
86518,
},
["Acqua della Vita"] = {
86499,
308296,
308303,
},
["Timer Gnaws II"] = {
86509,
},
["Mod Velocità Cavalcatura: Cavalcatura Nuotante Epica"] = {
86510,
},
["Gnaws II to Bait Beam Ping"] = {
86511,
},
["Ping Self"] = {
86515,
95842,
147307,
155739,
161564,
161565,
190267,
190910,
210243,
261944,
265932,
307906,
311099,
376877,
},
["Gnaws Stun Player"] = {
86517,
},
["Invisible Beam - track channel target"] = {
86520,
},
["Cavalca Gnaws II"] = {
86521,
},
["Sentenza di Morte di Gnaws"] = {
86523,
},
["Loot Coilshell Sifter Ping"] = {
86527,
},
["Palloncino Gonfio"] = {
86533,
},
["Coup de Grace: Loot FX + Stun"] = {
86540,
},
["Summon Harpoon Chain Bunny"] = {
86542,
},
["Ramkahen Prisoner Credit"] = {
86544,
},
["Enigma della Sentinella - Evocazione: Pedina 02"] = {
86546,
},
["Enigma della Sentinella - Evocazione: Pedina 03"] = {
86547,
},
["Enigma della Sentinella - Evocazione: Pedina 04"] = {
86548,
},
["Enigma della Sentinella - Evocazione: Pedina 05"] = {
86549,
},
["Enigma della Sentinella - Evocazione: Pedina 06"] = {
86550,
},
["Enigma della Sentinella - Evocazione: Pedina 07"] = {
86551,
},
["Enigma della Sentinella - Evocazione: Pedina 08"] = {
86552,
},
["Enigma della Sentinella - Evocazione: Pedina 09"] = {
86553,
},
["Enigma della Sentinella: Sparizione di Tutte le Evocazioni"] = {
86555,
},
["Summon Nar'shola Ward Bunny"] = {
86556,
},
["TDDC 1: Summon Theldurin"] = {
86557,
},
["Bloody Explosion (HUGE - Purple)"] = {
86558,
},
["Uccidimi!"] = {
86559,
},
["Individua Esclamazione!"] = {
86560,
89811,
},
["Pugno di Theldurin"] = {
86561,
},
["TDDC 1: Knockback Elemental"] = {
86563,
},
["TDDC 1: Destroy Rock Heap"] = {
86564,
},
["Elementale della Terra Modificato"] = {
86566,
},
["Cancel Spirit Vision"] = {
86567,
},
["Background Aura"] = {
86568,
86576,
},
["Che Dentini!"] = {
86569,
86593,
},
["Raffica Sassosa"] = {
86570,
86571,
},
["Bagliore Cremisi"] = {
86572,
},
["Allontana Crocolischi"] = {
86573,
},
["Urto Fungino"] = {
86574,
},
["Assalto Fungino"] = {
86575,
},
["Aura Cavalcatura"] = {
86577,
430214,
},
["Gruppo di Crocolischi"] = {
86578,
},
["Zattera di Legno"] = {
86579,
},
["Armatura di Fase"] = {
86583,
},
["Uccidi Grifone Catturato"] = {
86586,
},
["Ping Caimas"] = {
86588,
},
["Forcecast Ping Caimas"] = {
86590,
},
["Attivazione Uovo Caimas"] = {
86594,
},
["Caimas Periodic"] = {
86595,
},
["Cancel Phase Binding"] = {
86596,
},
["Vedi Imboscata di MacHurley"] = {
86597,
},
["Kill Credit Backup"] = {
86598,
},
["Ping Budd"] = {
86599,
},
["Nano che Trasporta un Boccale"] = {
86600,
},
["Taglio Feroce"] = {
86604,
87337,
1223111,
},
["Scatto Rotolante"] = {
86606,
},
["Magia Avvolgente"] = {
86607,
86622,
86631,
},
["Carta della Fortuna Misteriosa"] = {
86609,
},
["Calcio Cristallino"] = {
86610,
},
["TDDC 1: Skybox Effect"] = {
86612,
},
["Carta di Lunacupa Distruttiva"] = {
86615,
},
["Libro del Sangue"] = {
86616,
},
["Pioggia di Smeraldo"] = {
86617,
86639,
86651,
},
["Chiamata Esasperante"] = {
86620,
1223112,
},
["TDDC 1: Theldurin Transform"] = {
86621,
},
["Mr. Goldmine's Wild Ride: Summon Mine Cart"] = {
86625,
},
["TDDC 1: Summon Deathwing"] = {
86628,
},
["SOTS Targeting"] = {
86632,
},
["Libro Fatuo Pressato di Ser Marcilento"] = {
86640,
},
["Guida alle Spedizioni"] = {
86641,
},
["Compagnia Divina"] = {
86642,
},
["Tomo della Battaglia"] = {
86643,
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
89187,
89188,
},
["Chiave per i Piani"] = {
86648,
},
["Bastone Runico"] = {
86649,
},
["Bastone di Spine di Rose"] = {
86652,
},
["Bastone d'Argento Intarsiato"] = {
86653,
},
["Documenti Falsi"] = {
86654,
89244,
},
["Guardiano Antico"] = {
86657,
97978,
97980,
},
["SOTS Summon"] = {
86658,
},
["Guardiano dei Re Antichi"] = {
86659,
174535,
175548,
212641,
337851,
393108,
},
["Halthar Manda Via la sua Cavalcatura"] = {
86671,
},
["TDDC 3: Summon Martek's Hog"] = {
86675,
},
["Luce dei Re Antichi"] = {
86678,
},
["TDDC 3: Martek's Hog Transform"] = {
86680,
},
["TDDC 2: Summon Deathwing"] = {
86681,
},
["Vehicle - Switch to Seat 5"] = {
86683,
},
["Summon Baron's Cannon Bunny (South)"] = {
86685,
},
["The Baron's Cannon - Parachute Periodic (South to Baba's)"] = {
86686,
},
["The Baron's Cannon - Force Cast Fall Aura (South To Baba's)"] = {
86687,
},
["Crociato Antico"] = {
86701,
86703,
},
["Furia Antica"] = {
86704,
405316,
406172,
},
["Spazzata Poderosa"] = {
86709,
329698,
},
["Assalto Crepuscolare"] = {
86713,
203112,
},
["TDDC 2: Channel to Deathwing"] = {
86714,
},
["Supremazia della Tempesta"] = {
86715,
86930,
87328,
87518,
87521,
87553,
413191,
},
["Flagello del Draco"] = {
86717,
},
["TDDC 2: Weather"] = {
86723,
},
["Terra Smossa"] = {
86725,
340561,
442412,
},
["Pugnalata Selvaggia"] = {
86726,
86727,
},
["Strappo dell'Anima"] = {
86728,
136579,
152979,
190753,
},
["Mr. Goldmine's Wild Ride: Summon Initiate Goldmine QG"] = {
86730,
},
["Cosmetic - Thin Rope (Base -> Left Hand)"] = {
86731,
},
["Cosmetic - Thin Rope (Base -> Right Hand)"] = {
86732,
},
["Raffica dello Scorticatore"] = {
86733,
86734,
},
["Iniziato Minadoro"] = {
86735,
},
["Contusione Seria"] = {
86738,
},
["Mr. Goldmine's Wild Ride: Resummon Initiate Goldmine QG"] = {
86739,
},
["Colpo Scorretto"] = {
86740,
},
["Mr. Goldmine's Wild Ride: Mine Cart Sound 02"] = {
86742,
},
["Uncino a Catena"] = {
86744,
302173,
343369,
346608,
},
["Begin Croc Pit Event"] = {
86746,
},
["Tahet Freed Credit"] = {
86747,
},
["Inizializza Introduzione Uldum"] = {
86748,
},
["Player Prep"] = {
86750,
},
["Evocazione: Carovana"] = {
86752,
87170,
93641,
118780,
154666,
286221,
},
["Evocazione: Mulo da Soma"] = {
86754,
},
["Evocazione: Dromedario di Budd"] = {
86755,
},
["Evocazione: Dromedario di Samir"] = {
86756,
},
["Evocazione: Dromedario di Mack"] = {
86757,
},
["Evocazione: Dromedario di Adarrah"] = {
86758,
},
["Perquisizione Cittadino"] = {
86762,
87143,
},
["Evocazione: Guardia di Roccavento"] = {
86764,
},
["Assorbimento Mercuriale"] = {
86766,
},
["Leggi Proclamazione del Re"] = {
86767,
},
["Completamento Mostrami le carte"] = {
86775,
87190,
},
["Esplosione Birrafiammante"] = {
86776,
},
["Creazione Nota Sospetta"] = {
86779,
},
["Argentovivo Colante"] = {
86785,
},
["Corruzione d'Argentovivo"] = {
86790,
},
["Cosmetic - Nature Beam State Base"] = {
86794,
},
["Missili Cristallini"] = {
86798,
86799,
},
["Energia Selvaggia"] = {
86800,
136738,
232017,
232020,
232021,
232023,
389007,
1225834,
},
["Energia Selvaggia (Passivo)"] = {
86801,
},
["Campo Repulsivo"] = {
86806,
166892,
},
["Guida Trasportatore dell'Orda"] = {
86807,
},
["Effusione Rovente"] = {
86808,
},
["Accensione"] = {
86809,
92118,
92119,
92121,
92128,
92129,
92131,
92134,
99919,
123729,
155921,
165979,
168615,
168616,
168617,
168648,
175903,
175904,
185835,
199666,
221397,
221399,
225815,
228867,
229662,
237552,
243470,
246261,
252585,
254480,
254482,
255010,
255053,
255343,
256870,
256927,
256931,
256932,
256963,
256970,
256973,
256976,
256978,
257013,
257076,
284805,
284808,
284810,
285455,
319047,
320162,
365653,
365655,
376963,
382657,
391586,
396954,
414138,
416271,
416273,
418485,
418488,
418798,
421668,
427062,
427552,
428598,
428600,
428601,
432440,
432442,
432450,
433362,
444016,
444017,
445740,
1218313,
1254336,
1254338,
1254756,
1270918,
1315946,
},
["Pioggia di Mercurio"] = {
86810,
86811,
},
["Player Transform"] = {
86813,
},
["Urto Cranico"] = {
86814,
215535,
},
["Ping Camera 00"] = {
86815,
},
["Rovina dei Giganti"] = {
86816,
},
["Difesa Magica"] = {
86817,
138630,
},
["Slancio Folle"] = {
86820,
161088,
161089,
161090,
161102,
162160,
169225,
175726,
},
["Talk (With UseStanding impact)"] = {
86823,
},
["[DND] Cloned Cultist - 01 - Summon"] = {
86828,
},
["Sobrietà"] = {
86829,
},
["Rooooooovina Imminente!"] = {
86830,
86838,
86851,
},
["[DND] Cloned Cultist - 02 - Visual Appearance"] = {
86831,
},
["Fiamme Divoratrici"] = {
86832,
86833,
86840,
86844,
90944,
90945,
90949,
90950,
},
["Arresta Cultista"] = {
86839,
87355,
},
["Immersione Sperimentale"] = {
86842,
},
["Ping All Actors 00"] = {
86843,
},
["Eruzione dell'Ombra"] = {
86845,
86846,
86849,
170181,
179155,
317782,
317783,
373513,
413012,
413059,
457446,
457448,
1226917,
1226918,
1226919,
1244599,
1244600,
1315574,
1315575,
1315576,
},
["Iscrizione del Quarzo Infrangibile"] = {
86847,
},
["Master Ping All Actors"] = {
86848,
},
["Cosmetic Green Cloud"] = {
86853,
},
["Iscrizione Superiore del Quarzo Infrangibile"] = {
86854,
},
["Tazza in Peltro"] = {
86857,
},
["Urna Funeraria in Ceramica"] = {
86864,
},
["Coltello da Caccia Usurato"] = {
86865,
},
["Dadi da Gioco d'Osso"] = {
86866,
},
["Tormento della Fenditura Terrena"] = {
86867,
},
["Evocazione: Becco"] = {
86868,
},
["Aura Guardiana del Becco"] = {
86869,
},
["Controllo del Portale del Fuoco"] = {
86873,
},
["Hork"] = {
86878,
},
["Iscrizione Modello da Orefice"] = {
86887,
},
["Iscrizione Modello da Conciatore"] = {
86889,
},
["Iscrizione Formula di Incantamento"] = {
86891,
},
["[DND] Arrested Cultist Credit"] = {
86897,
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
86906,
86909,
},
["Iscrizione Superiore del Cristallo Infranto"] = {
86907,
},
["[DND] Arrest Cultist Credit Aura"] = {
86910,
},
["Campo Instabile dell'Adescamento"] = {
86911,
},
["Take Off Anim Kit"] = {
86915,
92569,
},
["Storm Rune Beam A"] = {
86921,
},
["Storm Rune Beam B"] = {
86923,
},
["[DND] Arrested Cultist Delivery Credit"] = {
86924,
},
["Storm Rune Beam C"] = {
86925,
},
["SOTS Trigger"] = {
86926,
},
["Arcanum del Circolo della Terra"] = {
86931,
},
["Arcanum del Monte Hyjal"] = {
86932,
},
["Arcanum delle Alture"] = {
86933,
},
["Arcanum dei Ramkahen"] = {
86934,
},
["Arrestato"] = {
86938,
87177,
99365,
136657,
},
["Diario"] = {
86939,
},
["Piazzamento Candela del Cultista"] = {
86940,
},
["Summon Beam Target Bunny"] = {
86942,
},
["Ping Camera 01"] = {
86943,
},
["Ping Beam Target"] = {
86944,
},
["Rune Ruination: Twilight Rune of Fire"] = {
86945,
},
["Rune Ruination: Twilight Rune of Air"] = {
86946,
},
["Ping Cultista Detenuto"] = {
86950,
},
["Detained Cultist Credit"] = {
86951,
},
["Ping All Actors 01"] = {
86953,
},
["Incantesimo d'Espulsione"] = {
86954,
},
["Rune Ruination: Twilight Rune of Water"] = {
86955,
},
["Rune Ruination: Twilight Rune of Earth"] = {
86957,
},
["Maestro Evocazione: Bersaglio del Raggio 02"] = {
86960,
},
["Osservazione e Apprendimento"] = {
86963,
},
["Summon Beam Target Bunny 02"] = {
86964,
},
["Spostati sul Sedile 3"] = {
86967,
},
["Forcecast Switch to Seat 3"] = {
86968,
},
["Ping Camera 02"] = {
86970,
97927,
},
["Pre-Forcecast Switch to Seat 3"] = {
86971,
},
["Geologia senza Segreti"] = {
86972,
},
["Area di Volo Libera"] = {
86973,
},
["Flagello dei Draghi"] = {
86975,
},
["Fuoco e Acqua"] = {
86976,
},
["Invisible Beam TEST"] = {
86979,
},
["Inclinazioni Pericolose"] = {
86980,
},
["Storm Rune Beam AA"] = {
86981,
},
["Attitudine Meccanica"] = {
86982,
},
["28 Capitoli più Tardi"] = {
86983,
},
["Forma di Pietra Tol'vir"] = {
86985,
},
["Rituale dei Portali"] = {
86986,
87149,
},
["Ping Donnelly"] = {
86987,
},
["Vivere per Sempre"] = {
86988,
},
["Teletrasporto Gobbella"] = {
86990,
},
["Caccia Grossa"] = {
86992,
127136,
166302,
204308,
},
["Teletrasporto Dromedario di Adarrah"] = {
86993,
},
["Cosmetic - Goblin Lightbulb"] = {
86994,
},
["Teletrasporto Mulo"] = {
86995,
},
["Donnelly Ping from Player"] = {
86996,
},
["Teletrasporto Carovana"] = {
86997,
},
["Donnelly Ping from Player, Master"] = {
86998,
},
["Teletrasporto Dromedario di Mack"] = {
86999,
},
["Teletrasporto Dromedario di Samir"] = {
87001,
},
["Teletrasporto Dromedario di Budd"] = {
87002,
},
["Dwarf Pushing a Wheelbarrow [Looks bad - don't use]"] = {
87005,
},
["Maestro Evocazione: Skarf"] = {
87010,
},
["Aura Timer del Becco"] = {
87011,
},
["Evocazione: Skarf"] = {
87012,
},
["Riduzione di Epicus"] = {
87016,
},
["Evocazione: Proiettore Olografico"] = {
87017,
87018,
87019,
87020,
},
["Cauterizzato"] = {
87024,
280583,
},
["Torretta Esplosiva"] = {
87027,
},
["Troggish Troubles: Summon Ruffian (Random)"] = {
87029,
},
["Troggish Troubles: Summon Goon (Random)"] = {
87031,
},
["Hacking the Gibson Visual"] = {
87032,
},
["Hacking the Gibson Animkit"] = {
87033,
},
["Maestro Evocazione: Pigmei"] = {
87035,
},
["Evocazione: Pigmeo 00"] = {
87036,
},
["Evocazione: Pigmeo 01"] = {
87037,
},
["Evocazione: Pigmeo 02"] = {
87039,
},
["Evocazione: Pigmeo 03"] = {
87040,
},
["Evocazione: Pigmeo 04"] = {
87041,
},
["Evocazione: Pigmeo 05"] = {
87042,
},
["Hacking the Gibson FX 01"] = {
87043,
},
["Evocazione: Iena 00"] = {
87044,
},
["Evocazione: Iena 01"] = {
87045,
},
["Evocazione: Iena 02"] = {
87046,
},
["Evocazione: Iena 03"] = {
87047,
},
["Hacking the Gibson FX 02"] = {
87048,
},
["Evocazione: Iena 04"] = {
87049,
},
["Evocazione: Iena 05"] = {
87050,
},
["Evocazione: Iena 06"] = {
87051,
},
["Hacking the Gibson FX 03"] = {
87052,
},
["Tempesta di Ghiaccio"] = {
87053,
87055,
87103,
87406,
87408,
87469,
87470,
87472,
88239,
91020,
159475,
190201,
190203,
190204,
391272,
391376,
391425,
1243575,
1243596,
1294028,
},
["Interruzione Rituale: Distretto dei Nani"] = {
87054,
},
["Interruzione Rituale: Piazza della Cattedrale"] = {
87056,
},
["Interruzione Rituale: Parco"] = {
87058,
},
["Cosmetic - Gift of the Water Spirit"] = {
87062,
},
["Periodic Water Visual"] = {
87063,
},
["Portal Backfire"] = {
87064,
},
["Cancel Hacking the Gibson Visual"] = {
87072,
},
["Troggish Troubles: KC1"] = {
87073,
},
["Troggish Troubles: KC2"] = {
87074,
},
["Troggish Troubles: KC3"] = {
87075,
},
["Troggish Troubles: KC4"] = {
87076,
},
["Evocazione: Pigmeo 06"] = {
87078,
},
["Evocazione: Pigmeo 07"] = {
87079,
},
["Evocazione: Ragnetto"] = {
87082,
98893,
98895,
99281,
203499,
217622,
221381,
239946,
260892,
260893,
266141,
},
["Evocazione: Ragnetti"] = {
87084,
155215,
227307,
257498,
339540,
394918,
394920,
},
["Treruote Goblin"] = {
87090,
},
["Treruote Turbo Goblin"] = {
87091,
},
["Velocità di Fusione"] = {
87094,
},
["Catturato"] = {
87097,
88200,
134111,
239823,
252012,
269824,
271918,
273341,
278820,
283602,
294329,
296135,
299731,
300960,
316323,
316734,
340104,
356130,
377613,
387561,
397022,
398902,
405602,
444432,
444436,
445773,
473831,
1251414,
1260230,
1260243,
},
["Vigore di Lordaeron"] = {
87104,
},
["Marshtide Knight - Kill Ogre Instantly"] = {
87105,
},
["Stonard Ogre - Kill Knight Instantly"] = {
87106,
},
["Dissolvenza in Nero"] = {
87107,
88267,
88629,
89147,
89315,
89321,
90060,
90092,
91102,
93371,
93481,
93488,
93949,
94044,
94053,
94198,
94642,
95942,
97526,
97710,
98819,
98894,
99989,
100025,
100039,
100046,
100047,
100139,
102687,
102846,
102852,
104363,
104948,
104982,
105129,
105278,
111015,
114426,
125471,
130411,
154008,
165407,
167161,
171505,
177484,
200621,
204817,
234405,
240188,
267543,
267544,
268065,
283894,
283895,
287160,
287221,
287934,
288141,
296001,
310198,
313007,
347845,
382682,
382683,
392153,
396550,
407836,
418973,
460120,
1227390,
1239421,
1241663,
1242630,
1256099,
1285146,
},
["Teleport Camera 01"] = {
87108,
94096,
},
["Maestro Evocazione: Scena"] = {
87109,
},
["Summon Beam Target Bunny 03"] = {
87110,
},
["Ping Camera 03"] = {
87111,
},
["Teletrasporta Clone"] = {
87112,
91569,
97652,
},
["Rituale d'Evocazione: Evocazione Portale"] = {
87116,
},
["Evocazione: Principe Nadun"] = {
87119,
89077,
},
["Evocazione: Pigmeo Finale 00"] = {
87120,
},
["Evocazione: Pigmeo Finale 01"] = {
87121,
},
["Effetto del Proiettore Olografico - Eredar"] = {
87122,
},
["Evocazione: Guardiano di Neferset 00"] = {
87123,
},
["Evocazione: Guardiano di Neferset 01"] = {
87124,
},
["Effetto del Proiettore Olografico - Camminatore"] = {
87125,
},
["Effetto del Proiettore Olografico - Squalo"] = {
87126,
},
["Evocazione: Custode"] = {
87127,
},
["Evocazione: Samir FINALE"] = {
87128,
},
["Evocazione: Adarrah FINALE"] = {
87129,
},
["Evocazione: Mack FINALE"] = {
87130,
},
["Evocazione: Budd FINALE"] = {
87131,
},
["Ping All Actors 02"] = {
87132,
},
["Master Ping All Actors 02"] = {
87133,
},
["Ancient Protectors: Guardian Freeze Aura"] = {
87134,
},
["Leggi Proclamazione del Capoguerra"] = {
87140,
},
["Interruzione Rituale: Varcolargo"] = {
87144,
},
["Interruzione Rituale: Valle dell'Onore"] = {
87145,
},
["Interruzione Rituale: Porta Occidentale"] = {
87146,
},
["Protettori Antichi: Risveglio"] = {
87147,
},
["Evocazione: Grunt di Orgrimmar"] = {
87148,
},
["Evocazione: Tanzar FINALE"] = {
87150,
},
["Evocazione: Harkor FINALE"] = {
87157,
},
["Ping All Actors 03"] = {
87165,
},
["Carovana Pronta"] = {
87167,
},
["Prigione di Nyxondra"] = {
87169,
},
["Lungo Braccio della Legge"] = {
87172,
87173,
205279,
205280,
},
["Enable Caravan Event"] = {
87181,
},
["Evocazione: Bandito"] = {
87183,
},
["Personaggio Evocazione: Bandit Aura"] = {
87184,
},
["Return to Blam: Summon Whelp Corpse + Aura"] = {
87186,
},
["Return to Blam: Summon Wild Egg"] = {
87196,
},
["Return to Blam: Summon Nyxondra's Egg"] = {
87197,
},
["Return to Blam: Eye Visual"] = {
87199,
},
["Return to Blam: Summon Eye"] = {
87203,
},
["Delitto e Castigo"] = {
87204,
131556,
292485,
},
["Return to Blam: Corruption Visual"] = {
87206,
},
["Return to Blam: Summon Corruption 1"] = {
87207,
},
["Return to Blam: Summon Corruption 2"] = {
87208,
},
["Return to Blam: Summon Corruption 3"] = {
87209,
},
["Io sono uno Scaricatore"] = {
87211,
},
["Piega a Sinistra!"] = {
87217,
},
["Return to Blam: Summon Viable Egg"] = {
87218,
},
["Piega a Destra!"] = {
87219,
},
["Potenza del Crepuscolo"] = {
87220,
},
["Determinazione Ardente"] = {
87221,
425653,
},
["Lancio Lama di Stregalok"] = {
87222,
},
["Evocazione: Lupoidi"] = {
87223,
87224,
},
["Evocazione: Teschio della Rovina"] = {
87225,
},
["Overseer Idra'kess: Nespirah Abscess"] = {
87227,
},
["Barriera Ardente"] = {
87229,
87231,
95791,
},
["Beam Clash"] = {
87234,
},
["Generic Quest Invisibility 18"] = {
87237,
},
["Potenza Nulla"] = {
87239,
123476,
},
["Espulsione Arcana"] = {
87249,
382829,
385958,
1214081,
1223859,
1227631,
1242071,
1242088,
1249133,
1283395,
},
["Doma Incendio"] = {
87250,
87269,
161761,
},
["Acqua della Vita: Nastro delle Anime"] = {
87254,
},
["Water of Life: Loot FX + Ghost State"] = {
87256,
},
["Annulla Evento"] = {
87258,
},
["Permanent Feign Death (Drowned Anim Kit)"] = {
87259,
153706,
167503,
195137,
231580,
256136,
},
["Aggro Bandit"] = {
87260,
87261,
},
["Vichinghi Sperduti: Evocazione Eric"] = {
87262,
},
["Vichinghi Sperduti: Evocazione Baelog"] = {
87263,
},
["Vichinghi Sperduti: Evocazione Olaf"] = {
87264,
},
["Vichinghi Sperduti: Aura Guardiana"] = {
87265,
},
["The Hammer of Twilight: Hammer Visual State + Invis"] = {
87266,
},
["Hai Secchio d'Acqua"] = {
87268,
87270,
},
["Player Water Bucket Check"] = {
87271,
},
["Give Player Water Bucket"] = {
87272,
},
["Urlo Potente di Olaf"] = {
87274,
87283,
},
["Muro Protettivo di Olaf"] = {
87275,
87282,
},
["Colpo del Valhalla di Baelog"] = {
87276,
87281,
},
["Urlo di Guerra di Baelog"] = {
87277,
87280,
87285,
},
["Carica di Eric"] = {
87278,
},
["Pozione nella Manica di Eric"] = {
87279,
87284,
},
["Visuale dell'Attacco a Pietrachiusa"] = {
87292,
},
["Marchiato per il Recupero"] = {
87293,
87296,
},
["All'Ultimo Respiro"] = {
87294,
87295,
},
["Play Sound: Rock Loop"] = {
87297,
},
["Corno di Ramkahen"] = {
87298,
},
["Only Swimming/Surface Swimming Mounts Underwater"] = {
87300,
},
["Harrison Cast Sound Foot Seat"] = {
87301,
},
["Harrison Foot Seat Sound"] = {
87302,
},
["Harrison Cast Sound Calf Seat"] = {
87303,
},
["Harrison Calf Seat Sound"] = {
87304,
},
["Harrison Cast Sound Hand Seat"] = {
87306,
},
["Harrison Hand Seat Sound"] = {
87307,
},
["Harrison Cast Sound Shoulder Seat"] = {
87308,
},
["Harrison Arm Seat Sound"] = {
87311,
},
["Harrison Shoulder Seat Sound"] = {
87312,
},
["Harrison Head Seat Sound"] = {
87313,
},
["Harrison Cast Sound Head Seat"] = {
87314,
},
["[PH] Enchanted Lantern Passive"] = {
87315,
},
["Proiettore Olografico Periodico - Squalo"] = {
87316,
},
["Proiettore Olografico Periodico - Eredar"] = {
87317,
},
["Proiettore Olografico Periodico - Camminatore"] = {
87318,
},
["Rock Fall Sound"] = {
87319,
},
["Timer Caduta Roccia"] = {
87320,
},
["Velo della Sabbia Brillante"] = {
87322,
},
["Concentrazione Pirrica"] = {
87323,
},
["Harrison Rope Sound"] = {
87331,
},
["Force Player to Ride Goldrinn"] = {
87332,
},
["Harrison Cast Sound Calf Seat EXIT"] = {
87333,
},
["Harrison Calf Seat Exit Sound"] = {
87334,
},
["Harrison Long Swing Sound"] = {
87340,
},
["Dardo Soffiato"] = {
87341,
193258,
248988,
},
["Harrison Cast Sound Calf Seat EXIT 02"] = {
87343,
},
["Piccolo Alamorte"] = {
87344,
},
["Harrison Calf Seat ROPE Sound"] = {
87345,
},
["Fungo Velenoso"] = {
87347,
426670,
426683,
426686,
426687,
426690,
426691,
},
["Statue Impact Sound 02"] = {
87348,
},
["Statue Impact Sound 03"] = {
87349,
},
["Statue Impact Sound 04"] = {
87350,
},
["[DND] Cloned Cultist - 02 - Summon"] = {
87353,
},
["Forma Eterea"] = {
87354,
208258,
236067,
296497,
},
["Skullcrusher the Mountain: Summon Skullcrusher the Mountain"] = {
87357,
},
["Skullcrusher the Mountain: Summon Cho'gall"] = {
87358,
},
["Assalto del Predatombe"] = {
87360,
},
["Skullcrusher the Mountain: Cast Mirror Image"] = {
87361,
},
["Skullcrusher the Mountain: Summon Mirror Image"] = {
87362,
},
["Skullcrusher the Mountain: Summon Camera Vehicle"] = {
87363,
},
["Disarma Robobomba"] = {
87365,
},
["Disturbatore dei Controlli Robotici"] = {
87368,
},
["Emote di Partenza"] = {
87371,
},
["Emote di Vittoria"] = {
87372,
},
["Invisibilità Missione 25"] = {
87375,
90510,
},
["Io sono una Gabbia del Crepuscolo"] = {
87380,
},
["Maledizione delle Tombe"] = {
87382,
},
["Elmo da Vichingo"] = {
87391,
},
["Sguardo di Zaffiro"] = {
87396,
},
["Potenza delle Stelle"] = {
87397,
202942,
},
["Master Cast See Invis"] = {
87400,
},
["Missione Individua Invisibilità 25"] = {
87401,
89323,
90511,
93947,
94259,
},
["Scatto dell'Avventuriero"] = {
87402,
},
["Stella Collassante"] = {
87405,
136800,
227161,
227236,
306989,
307772,
307795,
311957,
311960,
311985,
312733,
350799,
353632,
353635,
1221150,
1221162,
1221167,
1221171,
1223174,
1223183,
1223186,
1223194,
1224785,
1226096,
1226098,
1227308,
1227349,
1227352,
1227429,
1227431,
1227432,
1227434,
1227460,
1227476,
1227702,
1233093,
1233098,
1233103,
1233104,
1233165,
1233175,
1244886,
1271343,
1319061,
1319066,
},
["Aspirazione Stelle"] = {
87409,
},
["Evocazione: Vandalo Worgen 01"] = {
87411,
},
["Evocazione: Vandalo Worgen 02"] = {
87412,
},
["Evocazione: Vandalo Worgen 03"] = {
87413,
},
["Evocazione: Vandalo Worgen 04"] = {
87414,
},
["Evocazione: Vandalo Worgen 05"] = {
87415,
},
["Evocazione: Vandalo Worgen 06"] = {
87416,
},
["Missione Individua Invisibilità 24"] = {
87418,
},
["Detonazione d'Ombrofuoco"] = {
87420,
169020,
184724,
184725,
407290,
},
["Scatta e Uccidi"] = {
87421,
},
["Camera Dummmy Aura"] = {
87422,
},
["Camera to Big Beam"] = {
87423,
},
["RG: Summon Rhea"] = {
87433,
},
["RG: Summon Player Mirror Image"] = {
87434,
},
["RG: Summon Camera"] = {
87435,
},
["RG: Master Force Phase/Invis"] = {
87436,
},
["RG: Cancel Phase and Teleport"] = {
87437,
},
["RG: Mirror Image Aura"] = {
87439,
},
["RG: Script Effect Player Cast Mirror Image"] = {
87440,
},
["RG: Summon Deathwing"] = {
87442,
},
["Legno"] = {
87443,
},
["RG: Channel to Deathwing"] = {
87444,
},
["RG: Trigger to Deathwing"] = {
87445,
},
["RG: Channel to Player Mirror Image"] = {
87446,
},
["Skullcrusher the Mountain: Skullcrusher's Backhand"] = {
87448,
},
["RG: Summon Note"] = {
87456,
},
["RG: Hold Egg"] = {
87457,
},
["Deathwing FlySitGround"] = {
87458,
},
["RG: Summon Egg"] = {
87460,
},
["Cosmetic - Emote State: Fall"] = {
87462,
},
["Cosmetic - Stand Variation 2"] = {
87463,
},
["HOLY POWWAAAAA"] = {
87464,
},
["Stormwind Citizen: Update Interacitons"] = {
87473,
},
["Campo dell'Adescamento"] = {
87474,
87514,
87725,
87726,
411914,
},
["Released Gryphon Ping"] = {
87475,
},
["Orgrimmar Citizen: Update Interacitons"] = {
87476,
},
["Bocca Sanguinosa"] = {
87478,
},
["Attivatore Ricerca Periodica Personaggio"] = {
87482,
},
["Effetto Ricerca Periodica Personaggio"] = {
87483,
},
["Evento Ricerca Periodica Personaggio"] = {
87484,
},
["Evocazione: Goldrinn Hub Ysera"] = {
87486,
},
["Exodar Portal State"] = {
87488,
},
["Mullan Gryphon Credit"] = {
87513,
},
["Evocazione: Tortolla Hub Ysera"] = {
87516,
},
["Grounding Field Visual Beams"] = {
87517,
},
["Coccarda della Principessa"] = {
87519,
},
["Evocazione: Aviana Hub Ysera"] = {
87522,
},
["Estrema Unzione"] = {
87524,
210226,
210321,
210322,
218425,
218604,
245610,
245622,
304129,
1225869,
1259482,
1259483,
1264234,
},
["Alba della Luce"] = {
87525,
},
["Remember the Light - Master Summon Trigger"] = {
87530,
},
["Remember the Light - Summon Anchorite Avuun"] = {
87534,
},
["Remember the Light - Summon Prophet Velen"] = {
87536,
},
["Remember the Light - Summon Magtoor"] = {
87538,
},
["Rimpiazza Animazione Harrison"] = {
87541,
},
["Emote Boss Raffica d'Ombra"] = {
87542,
},
["Un Brivido ti Corre Lungo la Schiena"] = {
87569,
294293,
},
["Shadow's Orders Periodic Trigger"] = {
87576,
},
["Flame's Orders Periodic Trigger"] = {
87581,
},
["Creazione Strumento di Attivazione dei Titani"] = {
87585,
},
["Ex-KEF: Summon Amakkar"] = {
87589,
},
["Ex-KEF: Summon Gargal"] = {
87590,
},
["Ex-KEF: Summon Jurrix"] = {
87591,
},
["Ex-KEF: Active Aura"] = {
87592,
},
["Fiammata Ardente di Jurrix"] = {
87593,
87612,
},
["Distorsione Temporale di Jurrix"] = {
87596,
87598,
87611,
},
["Lancio Inverso Passombroso"] = {
87600,
},
["Summon Shadowstride Bunny"] = {
87605,
},
["Urlo Potente di Gargal"] = {
87606,
87614,
},
["Muro Protettivo di Gargal"] = {
87607,
87613,
},
["Colpo ai Reni di Amakkar"] = {
87608,
},
["Pozione nella Manica di Amakkar"] = {
87609,
87610,
},
["Palla di Fuoco del Guardiano dei Titani"] = {
87620,
},
["Fronte Freddo"] = {
87621,
87652,
87855,
87856,
87860,
88779,
88781,
91104,
91110,
91115,
91129,
95757,
},
["Attivazione Guardiano"] = {
87623,
},
["Ombre Intrappolanti"] = {
87624,
87629,
186350,
190482,
190736,
221208,
221217,
249465,
249466,
249467,
274245,
431309,
},
["Ricerca Periodica Ombre Intrappolanti"] = {
87625,
},
["[DNT] Cancel"] = {
87626,
367625,
368565,
372676,
375202,
398955,
399791,
406226,
406248,
407340,
416274,
416724,
417267,
417305,
417389,
417719,
417850,
419515,
419525,
421498,
421582,
421871,
422231,
423091,
423112,
423492,
429367,
429369,
430449,
434238,
434239,
434392,
434882,
434959,
434988,
435545,
437220,
444464,
445472,
455965,
455999,
456009,
456014,
456015,
456016,
456019,
456484,
456921,
463336,
1231193,
1231269,
1231791,
1239462,
1239465,
1239796,
1239921,
1240087,
1241607,
1241891,
1246646,
1266226,
1276886,
1279776,
1281346,
1282102,
1286030,
1286031,
1286032,
},
["Biscotti della Fortuna"] = {
87628,
88019,
},
["Stato di Brama di Sangue"] = {
87631,
},
["Detonazione Dirompente"] = {
87632,
87638,
212127,
273388,
336875,
367975,
400296,
1296247,
1297860,
1299947,
},
["Ricerca Periodica Detonazione Dirompente"] = {
87633,
},
["Remember the Light - Reapply Quest Invis"] = {
87639,
},
["Tripudio di Drago Arrosto"] = {
87643,
87763,
88011,
},
["Brodetto Imperiale di Pesce"] = {
87644,
87806,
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
230102,
230103,
230104,
230105,
243256,
1276012,
},
["Ex-KEF: Guardian Aura - Horde"] = {
87651,
},
["Guscio del Crepuscolo"] = {
87654,
},
["Infusione del Crepuscolo"] = {
87655,
95564,
},
["Rovina Decrepita"] = {
87656,
},
["Scarica d'Adrenalina Bruciante"] = {
87657,
},
["Caduta Quasi-Fatale"] = {
87658,
},
["Sguardo Ardente"] = {
87659,
87660,
87661,
87662,
87663,
87665,
89001,
89002,
89013,
89208,
194312,
209254,
209255,
209263,
209268,
209278,
209282,
},
["Inizializza Mitragliatrice di Coda"] = {
87664,
},
["Notifica Inseguitore della Presenza"] = {
87674,
},
["Evocazione: Fante di Mare Corpulento"] = {
87675,
},
["Attacco Sferzante"] = {
87680,
88102,
88105,
},
["Evocazione: Fante Incosciente"] = {
87681,
},
["Evocazione: Bombardiere"] = {
87682,
185760,
186131,
186139,
311398,
319344,
},
["Vendetta del Drago"] = {
87683,
},
["Skullcrusher the Mountain: Lightning Storm Cloud"] = {
87685,
},
["Reverse Cast Generic Invisible Beam"] = {
87687,
},
["Phase Player"] = {
87688,
88111,
130750,
},
["Aeroplano Ping Harrison"] = {
87695,
},
["Clone Ping Aeroplano"] = {
87696,
},
["Reverse Cast Ride S2 (Current Target)"] = {
87700,
},
["Casco da Motociclista"] = {
87703,
},
["Esplosione Attaccabrighe"] = {
87705,
},
["Parti Attaccabrighe 00"] = {
87706,
},
["Parti Attaccabrighe 01"] = {
87708,
},
["Parti Attaccabrighe 02"] = {
87711,
},
["Teletrasporto: Itharius"] = {
87712,
},
["[DND] Summon Mossflayer Abducter"] = {
87714,
87715,
95995,
},
["Totem della Tempesta"] = {
87720,
114569,
114675,
127010,
210651,
210652,
262396,
262397,
304673,
382765,
},
["Raggio A"] = {
87721,
},
["Raggio B"] = {
87722,
},
["Raggio C"] = {
87723,
},
["Raggi Prismatici"] = {
87724,
},
["Evocazione: Ufficiale"] = {
87730,
},
["Evocazione: Fante di Mare"] = {
87731,
},
["Trasformazione Personaggio"] = {
87734,
1292909,
},
["TDDC 2: Summon Lucien"] = {
87737,
},
["Evocazione: Fante 01"] = {
87738,
},
["Helgrum - Master Summon Trigger"] = {
87739,
},
["TDDC 2: Lucien Transform 1"] = {
87741,
},
["Mondo Ristretto"] = {
87743,
},
["Evocazione: Fante 02"] = {
87744,
},
["Walk (Anim Replacement)"] = {
87745,
361671,
},
["Put It On: Camera Channel"] = {
87746,
},
["Lancio Meteora"] = {
87747,
},
["TDDC 2: Lucien Transform 2"] = {
87748,
},
["Put It On: Summon Quartermaster Rallings"] = {
87752,
},
["Eruzione Fiammeggiante"] = {
87753,
87754,
87755,
89547,
244912,
300852,
300853,
300865,
300868,
300910,
375059,
375061,
},
["Scoperta del Trono delle Maree"] = {
87758,
},
["Put It On: Summon Darkbreak Guard"] = {
87760,
},
["Visuale Nube"] = {
87769,
},
["Soffio Ventoso"] = {
87770,
88858,
89638,
157352,
171189,
189766,
269914,
270155,
275877,
370138,
371812,
384761,
385170,
392424,
427045,
1243102,
1296700,
},
["Colpo Sicuro"] = {
87771,
103693,
},
["Diamant Ping 006"] = {
87773,
},
["Diamant Ping 006, Master"] = {
87774,
},
["Diamant Ping 007"] = {
87775,
},
["Diamant Ping 007, Master"] = {
87776,
},
["Cerca Nuvola"] = {
87777,
},
["Velocità Disperata"] = {
87780,
},
["Evocazione: Torretta"] = {
87781,
351290,
},
["Utilizzo Veicolo Sedile 3 - JSB"] = {
87782,
},
["TDDC 2: Ride Vehicle - Seat 8"] = {
87783,
},
["Individua Invisibilità Missione 1 - Veicolo"] = {
87785,
},
["TDDC 2: Lucien Boss Whisper 08"] = {
87786,
},
["Put It On: Summon Taley"] = {
87787,
},
["TDDC 2: Sunny Weather Effect"] = {
87788,
},
["Put It On: Summon Innkeeper Nerius"] = {
87789,
},
["TDDC 2: Summon the Sun"] = {
87790,
},
["Put It On: Summon Cavern Grunt"] = {
87792,
},
["Annulla Trasformazione"] = {
87797,
},
["Mitragliatrice Lancio Inverso Cavalcabile"] = {
87798,
},
["TDDC 2: Lucien Boss Whisper 09"] = {
87799,
},
["TDDC 2: Lucien Boss Whisper 10"] = {
87800,
},
["TDDC 2: Summon Cowardly Deathwing"] = {
87802,
},
["Aura dell'Uovo di Ragno"] = {
87803,
},
["TDDC 2: Helm Visual"] = {
87808,
},
["TDDC 2: Lucien Boss Whisper 11"] = {
87809,
},
["TDDC 2: Lucien Boss Whisper 12"] = {
87810,
},
["TDDC 2: Eject Passenger 8"] = {
87811,
},
["TDDC 2: Force Summon Cowardly Deathwing"] = {
87814,
},
["Free Wil'hai: Tentacle Horror - Base Effect"] = {
87815,
},
["Lens of the Sun - Completion Effect"] = {
87817,
},
["TDDC 2: Deathwing Falling Effect"] = {
87818,
},
["Incantesimo Accensione Completata"] = {
87819,
},
["Script See invis 10"] = {
87821,
},
["TDDC 3: Summon Attractive Night Elf"] = {
87823,
},
["TDDC 3: Summon Attractive Human"] = {
87824,
},
["TDDC 3: Summon Attractive Orc"] = {
87825,
},
["TDDC 3: Summon Attractive Blood Elf"] = {
87826,
},
["TDDC 3: Ride Vehicle - Seat 5 (BE)"] = {
87830,
},
["Velocità dell'Invisibilità"] = {
87833,
},
["Corsa Animalesca"] = {
87840,
94098,
223350,
262421,
},
["Balzo Selvaggio"] = {
87844,
87846,
140080,
140081,
140082,
278976,
278988,
396089,
396091,
396093,
1267650,
1267754,
1267894,
1269914,
1269915,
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
["TDDC 3: Fly"] = {
87853,
},
["TDDC 3: Summon Theldurin"] = {
87857,
},
["TDDC 3: Summon Lucien"] = {
87858,
},
["Pugni del Gelo"] = {
87861,
87899,
87900,
87901,
},
["Death State Visual"] = {
87862,
},
["Mangia Uovo"] = {
87863,
},
["Individua Invisibilità Missione 21"] = {
87868,
89950,
90742,
99355,
},
["Individua Invisibilità Missione 22"] = {
87869,
89951,
94525,
97995,
},
["Vento Impetuoso"] = {
87870,
127948,
127950,
235019,
235021,
278400,
278403,
288329,
288391,
410873,
410997,
422997,
422998,
422999,
423001,
1291181,
1292812,
1292813,
1292814,
1300099,
},
["Generica Invisibilità Missione 21"] = {
87871,
},
["Generica Invisibilità Missione 22"] = {
87872,
},
["Tempesta Impetuosa Violenta"] = {
87875,
87880,
},
["TDDC 3: Martek Boss Whisper 04a"] = {
87876,
},
["TDDC 3: Martek Boss Whisper 04b"] = {
87877,
},
["TDDC 3: Martek Boss Whisper 04c"] = {
87878,
},
["TDDC 3: Martek Boss Whisper 04d"] = {
87879,
},
["TDDC 3: Martek Boss Whisper 05"] = {
87881,
},
["TDDC 3: Martek Boss Whisper 06"] = {
87882,
},
["TDDC 3: Martek Boss Whisper 07"] = {
87883,
},
["TDDC 3: Martek Boss Whisper 08"] = {
87885,
},
["TDDC 3: Martek Boss Whisper 09a"] = {
87886,
},
["TDDC 3: Martek Boss Whisper 09b"] = {
87888,
},
["TDDC 3: Martek Boss Whisper 09c"] = {
87889,
},
["TDDC 3: Martek Boss Whisper 09d"] = {
87890,
},
["TDDC 3: Martek Boss Whisper 10"] = {
87892,
},
["TDDC 3: Martek Boss Whisper 11"] = {
87893,
},
["TDDC 3: Martek Boss Whisper 12"] = {
87894,
},
["TDDC 3: Martek Boss Whisper 13"] = {
87895,
},
["Getto Fuso"] = {
87898,
382565,
390908,
393454,
408478,
408483,
},
["Ira Vulcanica"] = {
87903,
87910,
},
["Prole Tempestosa"] = {
87905,
87906,
87907,
87908,
87913,
87914,
87919,
88272,
},
["TDDC 3: Martek Boss Whisper Empty"] = {
87911,
},
["TDDC 3: Punch Deathwing"] = {
87912,
},
["Festa Barbecue dei Goblin"] = {
87915,
87916,
},
["Pietrifica Pelle"] = {
87917,
},
["Tremori"] = {
87920,
87931,
87932,
125176,
265349,
315761,
376257,
376258,
376260,
390554,
},
["Uccisione Ambasciatore"] = {
87924,
},
["Esplosione d'Aria"] = {
87933,
},
["Uccisione Gentiluomo"] = {
87936,
},
["Uccisione Artista"] = {
87938,
},
["Uccisione Attrice"] = {
87939,
},
["Cancel Whirly-wind Guardian Aura"] = {
87940,
},
["Lorvarius' Whirly-wind, Summoned Red"] = {
87941,
},
["Informa Controllore del Salto"] = {
87942,
},
["Teleport: Temple Completion"] = {
87943,
},
["Temple Finale Phase Timer"] = {
87944,
},
["Spettacolo Luminoso"] = {
87949,
},
["Mr. Goldmine's Wild Ride: Mine Cart Visual"] = {
87955,
},
["Viaggio sul Razzo verso Maleterre"] = {
87956,
142902,
},
["Creazione Volpe del Deserto"] = {
87960,
},
["Creazione Copertura Volpe del Deserto"] = {
87961,
},
["Scintille Visibili Volpe del Deserto"] = {
87962,
},
["Creazione Volpe"] = {
87963,
},
["Interazione Volpe del Deserto"] = {
87964,
},
["Infestato dalle Uova"] = {
87966,
},
["Attivazione Raggio"] = {
87968,
},
["Rilascia Raggio"] = {
87970,
87979,
87980,
},
["Interagisci Moda"] = {
87974,
},
["Creazione Copertura Uniforme"] = {
87975,
},
["Uovo di Ragno"] = {
87978,
222045,
222047,
1216760,
1216762,
1216763,
},
["Vedi Scintille del Fante"] = {
87981,
},
["Succo di Camminatore"] = {
87982,
},
["Trasformazione Fante Morto 01"] = {
87983,
},
["Trasformazione Fante Morto 02"] = {
87984,
},
["Trasformazione Fante Morto 03"] = {
87986,
},
["Trasformazione Fante Morto 04"] = {
87987,
},
["Crate State"] = {
87992,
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
["Fagottino Affumicato"] = {
88006,
},
["Fuoco Arcano"] = {
88007,
},
["Tonico per Nuoto di Schioccargento"] = {
88008,
88026,
88416,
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
["Panaché dei Nani"] = {
88015,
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
["Manto d'Oro"] = {
88023,
},
["Filetto di Pescegatto Vulcanico"] = {
88024,
},
["Minestrone Vulcanico"] = {
88025,
},
["Scudo Tempestoso"] = {
88027,
93059,
93060,
136748,
166335,
166336,
372491,
372494,
411742,
411743,
411744,
438597,
438598,
1280292,
1280293,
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
["Schioccargento Ghiacciato Rubato"] = {
88038,
},
["Testa di Pescesalvia ai Ferri"] = {
88039,
},
["Residuo di Ametista"] = {
88041,
88049,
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
["Detonazione Statica"] = {
88048,
247378,
},
["Assorbimento Statico"] = {
88050,
},
["Ping Attaccami"] = {
88051,
},
["Aura Attaccami"] = {
88052,
116459,
},
["Illustre Gran Maestro Cuoco"] = {
88054,
},
["Venti Crescenti"] = {
88057,
88058,
},
["Mantauro"] = {
88059,
88062,
88069,
88070,
},
["Assalto Impetuoso"] = {
88060,
88061,
444957,
},
["Potenzia Elementale"] = {
88065,
},
["Creazione Uniforme"] = {
88068,
},
["Raggio di Fuoco Arcano"] = {
88072,
},
["Venti Sferzanti"] = {
88081,
97647,
97648,
97824,
97826,
172343,
194911,
289625,
309418,
314132,
314134,
},
["Evocazione: Grifone Impossessato di Mullan"] = {
88083,
},
["Raggio di Gelo Arcano"] = {
88093,
},
["Bombe Sganciate"] = {
88094,
102209,
102210,
102211,
153802,
153805,
155913,
155917,
},
["Trasporto Cucciolo Mordilegno"] = {
88095,
},
["Miss Me Aura"] = {
88103,
},
["Miss Me Ping"] = {
88104,
},
["Dardo Fulminante del Crepuscolo"] = {
88106,
88209,
88255,
},
["Inizializza Goglot"] = {
88107,
},
["Evocazione: Schnottz 00"] = {
88108,
},
["Evocazione: Ve'vah"] = {
88109,
},
["Firebeard's Attack Flight Aura"] = {
88110,
},
["See Invis Q1"] = {
88112,
},
["Creatore Evocazione: Goglot"] = {
88116,
},
["Evocazione: Goglot"] = {
88117,
},
["Spara LPAC a Goglot"] = {
88118,
},
["Goglot Ping"] = {
88119,
},
["Schnottz Ping"] = {
88121,
},
["Forgotten Hill - Force Cast"] = {
88122,
},
["Static Charge Boss Emote"] = {
88125,
},
["Clean-up Ping"] = {
88128,
96450,
96451,
},
["Lame Turbinanti"] = {
88133,
88136,
90396,
90397,
90960,
90962,
209378,
273910,
273911,
273916,
273922,
313160,
313631,
327270,
327296,
327336,
343692,
343698,
417430,
417511,
417512,
417513,
417514,
417516,
417517,
417540,
},
["Teletrasporto: Intermezzo"] = {
88139,
91616,
},
["Puntamento Bocciolo"] = {
88140,
},
["Pulizia"] = {
88143,
156286,
172096,
172136,
188754,
230199,
269743,
298819,
299311,
299462,
303509,
321829,
328014,
336662,
337923,
355046,
357147,
392342,
404056,
406949,
406951,
412220,
419747,
420363,
430976,
445071,
446761,
459442,
467219,
1248676,
1271602,
},
["Essenza del Crepuscolo"] = {
88146,
89284,
89288,
},
["Evocazioni Colline Dimenticate"] = {
88149,
},
["Morso di Ragno"] = {
88151,
97370,
154447,
},
["Evocazione: Lunk"] = {
88152,
88166,
88212,
88291,
88292,
88450,
96601,
},
["Veleno da Pancia"] = {
88154,
},
["Firebeard's Attack Objective Check"] = {
88156,
},
["Firebeard's Attack Boss Elibility Ping"] = {
88158,
},
["Visuale Bocciolo di Fuoco"] = {
88164,
},
["Visuale Bocciolo del Gelo"] = {
88165,
},
["Aura Guardiana della Gorgia Rovente"] = {
88167,
},
["Bocciolo del Gelo"] = {
88169,
88177,
},
["Nubifragio"] = {
88170,
100714,
100751,
100756,
100758,
100759,
138856,
207778,
252159,
363895,
363897,
385558,
462486,
462488,
462603,
1252978,
},
["Faction Override -> Horde"] = {
88172,
},
["Faction Override -> Alliance"] = {
88174,
},
["Assalto di Stasi"] = {
88178,
},
["Teletrasporto dall'Intermezzo"] = {
88179,
89484,
93065,
},
["Grifone di Pietra"] = {
88180,
},
["Girocollo in Argento"] = {
88181,
},
["Veleno Letargico"] = {
88182,
88184,
273124,
440162,
465813,
},
["Forma del Vapore"] = {
88186,
},
["Flusso Statico"] = {
88189,
88207,
88211,
},
["Detonazione del Flusso Statico"] = {
88190,
88208,
},
["Assalti Brutali"] = {
88192,
276710,
302209,
302211,
453788,
453790,
453792,
},
["Folata di Ghiaccio"] = {
88194,
},
["Pozzo Curativo"] = {
88201,
411910,
411911,
},
["Pugni Infusi d'Arcano"] = {
88204,
},
["Copertura Vegetale"] = {
88205,
},
["Copertura Vegetale Periodica"] = {
88206,
},
["Uniforme"] = {
88210,
},
["Lancio Inverso del Flusso Statico"] = {
88216,
},
["Crepuscolo Bruciante"] = {
88218,
88219,
},
["Evocazione: Immagine dell'Arciduca Calcinder"] = {
88220,
},
["Calcinder Fire Visual"] = {
88221,
},
["Static Flux Boss Emote"] = {
88222,
},
["Wild Mine Cart Ride: Mine Cart Visual"] = {
88223,
},
["Make Yourself Useful - Uniform 01"] = {
88225,
},
["Fiamme Cremisi"] = {
88226,
88231,
88232,
88233,
},
["Utilizzo Uniforme Restaurata"] = {
88236,
},
["Trasporto Occhio del Crepuscolo"] = {
88237,
},
["Ping Fannullone"] = {
88240,
},
["Richiamo del Vento"] = {
88244,
88276,
88772,
278385,
395148,
},
["Ping Atterraggio del Boss"] = {
88245,
},
["Ping Cavaliere Atterraggio del Boss"] = {
88246,
},
["Venuta di Ventogramo"] = {
88247,
},
["Ventogramo"] = {
88248,
},
["Force Cast Ping Slacker"] = {
88249,
},
["Bomba Portatile"] = {
88250,
88352,
},
["Cho'gall Guarda"] = {
88252,
},
["Prendi Miele"] = {
88254,
},
["Abilità del Dragoscuro"] = {
88257,
},
["Evocazione: Grifone Impossessato di Barbafiamma"] = {
88258,
},
["Creazione Tripetricina Crepuscolare"] = {
88259,
},
["Bambola Vudù degli Zandalari"] = {
88262,
},
["Evocazione: Bomba"] = {
88265,
302488,
},
["Puntamento Lancio Bomba"] = {
88268,
},
["Water Bucket Quest Aura"] = {
88269,
},
["Cavalca Zotico"] = {
88277,
},
["Forza Personaggio a Cavalcare Zotico"] = {
88278,
},
["Sopravento di Altairus"] = {
88282,
},
["Cosmetic - Chains (Base -> Right Hand, Thinner)"] = {
88283,
},
["Cosmetic - Chains (Base -> Left Hand, Thinner)"] = {
88284,
},
["Sottovento di Altairus"] = {
88286,
413319,
},
["Puntamento Presa dello Zotico"] = {
88289,
},
["Pioggia Acida"] = {
88290,
88301,
91216,
134378,
139845,
139847,
139848,
139850,
378443,
378463,
378597,
474168,
474175,
474180,
474184,
474187,
474188,
},
["Cancel Water Bucket Quest Aura"] = {
88293,
},
["Gauntlent Started Event 01"] = {
88294,
},
["Distruzione Rose di Meara"] = {
88297,
},
["Distruzione Bambola di Aprika"] = {
88298,
},
["Distruzione Martello di Parlan"] = {
88299,
},
["Schianto dello Zotico"] = {
88300,
},
["Gauntlent Started Event 02"] = {
88302,
},
["Evocazione: Guida Stregone"] = {
88303,
},
["Cassa di Gilda"] = {
88304,
88306,
},
["Cranky Little Dwarfs: Suffocating"] = {
88305,
},
["Aura della Tromba d'Aria"] = {
88313,
128463,
132669,
},
["Venti Vorticosi"] = {
88314,
128462,
132668,
414574,
},
["Visuale Armamento Gialla"] = {
88315,
},
["Visuale Armamento Arancione"] = {
88316,
},
["Visuale Armamento Rossa"] = {
88317,
},
["Copia Livello dell'Oggetto"] = {
88318,
},
["Bomba Appiccicosa Armata"] = {
88319,
},
["Possesso Bottino"] = {
88320,
117990,
},
["Back In The Game"] = {
88323,
},
["Evocazione: Guida Guerriero"] = {
88326,
},
["Evocazione: Guida Ladro"] = {
88328,
},
["Attivatore Periodico Bomba Appiccicosa"] = {
88329,
},
["Sacco Incantato per Imp"] = {
88330,
88354,
},
["Draco di Pietra Vulcanica"] = {
88331,
},
["Fatti Amici gli Ogre di Gar'gol"] = {
88334,
},
["Draco del Vento dell'Est"] = {
88335,
},
["Effetto del Portale: Tol Barad - Fallito - Livello Troppo Basso"] = {
88336,
},
["Helix Cavaliere"] = {
88337,
},
["Effetto del Portale: Tol Barad"] = {
88339,
88341,
},
["Evocazione: Guida Mago"] = {
88340,
},
["Teletrasporto: Tol Barad"] = {
88342,
88344,
89597,
89598,
218595,
},
["Bottino"] = {
88343,
151222,
159165,
159166,
173847,
178479,
190347,
205910,
213302,
255610,
256162,
256164,
271755,
316606,
316611,
344794,
362269,
362657,
363759,
366755,
366775,
390903,
390905,
390906,
390991,
425085,
434747,
443866,
449066,
459628,
467471,
467472,
467473,
467474,
467475,
467476,
467477,
467478,
467479,
1261772,
},
["Portale: Tol Barad"] = {
88345,
88346,
121860,
121861,
333312,
},
["Evocazione: Sacerdote Guida"] = {
88347,
},
["Puntamento Assalto al Volto"] = {
88349,
},
["Aura Tempo Assalto al Volto di Helix"] = {
88351,
},
["Forza Espulsione Passeggero 1"] = {
88353,
},
["Maestro Ping Ve'vah 01"] = {
88355,
},
["Evocazione: Guardia del Corpo"] = {
88356,
},
["Ping Ve'vah"] = {
88358,
},
["Trasporto Legna"] = {
88361,
167542,
186005,
244453,
258648,
262422,
268469,
317350,
329640,
349048,
},
["Maestro Ping Ve'vah 02"] = {
88364,
},
["Ping Ve'vah 02"] = {
88365,
},
["Vilbarriera"] = {
88366,
157297,
181966,
184053,
185249,
202955,
202971,
234222,
235424,
235639,
416251,
1250238,
1250240,
},
["Repulsione Demoniaca"] = {
88367,
},
["Aura di Controllo del Duello"] = {
88368,
},
["Hold Thrown"] = {
88373,
236750,
},
["Attack Thrown"] = {
88374,
},
["Analizzatore di Letalità"] = {
88375,
},
["Maestro Evocazione: Squadra Gob"] = {
88409,
},
["Vedi Garona nella Forra del Sangue"] = {
88413,
},
["Vedi Occhio nella Forra del Sangue"] = {
88414,
},
["Vedi Occhio nella Fenditura Nera"] = {
88415,
},
["Creazione Tonico per Nuoto di Schioccargento"] = {
88417,
},
["Riempi Bottiglia da Fornace"] = {
88418,
},
["Schianto del Tronco"] = {
88421,
220955,
},
["Cura della Natura"] = {
88423,
173406,
311698,
426186,
},
["Api! API!"] = {
88425,
},
["Bagna Api"] = {
88426,
},
["Evocazione: Fluido di Nespirah"] = {
88429,
},
["Risposta Immunitaria"] = {
88431,
},
["Raccoglitore Magnetico di Rottami"] = {
88434,
},
["Nel Vuoto"] = {
88438,
303852,
},
["Evocazione: Scuotiterra Domato"] = {
88439,
},
["Brandello"] = {
88440,
88441,
88442,
240064,
},
["Evocazione: Brandello"] = {
88443,
},
["Rinascita Demoniaca"] = {
88448,
88461,
193897,
},
["Posizionamento Esca"] = {
88449,
123799,
293637,
355131,
355181,
444903,
1221334,
1228291,
},
["Danza Contagiosa di Lunk"] = {
88451,
88586,
},
["Criocannone Gel Ato"] = {
88452,
},
["Freezing the Pipes: I-Scream Cryocannon Backpack"] = {
88454,
},
["Location Marker (Green)"] = {
88455,
95474,
},
["Evocazione: Calderone di Gilda - Orda"] = {
88456,
},
["Evocazione: Danzatore 1"] = {
88457,
},
["Location Marker (Yellow)"] = {
88458,
},
["Evocazione: Danzatore 2"] = {
88459,
},
["Evocazione: Danzatore 3"] = {
88460,
},
["Draco Nero Adescato"] = {
88463,
},
["Sferzata Fasica"] = {
88465,
},
["Esplosione Imp"] = {
88468,
},
["Evocazione: Imp Fasato"] = {
88471,
},
["Quest Giver"] = {
88476,
},
["Cancel Questgiver"] = {
88477,
88574,
},
["We All Scream for Ice Cream... and then Die!: Hook Dead Employee"] = {
88478,
},
["We All Scream for Ice Cream... and then Die!: Tow Hook"] = {
88479,
},
["Down in the Deeps: Speedbarge Diving Helm - Underwater Secondary"] = {
88480,
},
["Twilight's Hammer Wagon, 4 Wheel Covered"] = {
88483,
},
["Twilight's Hammer Wagon, 4 Wheel"] = {
88485,
},
["Twilight's Hammer Wagon, 2 Wheel"] = {
88486,
},
["Evocazione: Traditore di Ramkahen 01"] = {
88487,
},
["Evocazione: Traditore di Ramkahen 02"] = {
88488,
},
["Evocazione: Gran Profeta"] = {
88489,
},
["Assalto del Mietitore"] = {
88490,
91723,
},
["Dragonmaw Straggler Attack Ping"] = {
88494,
},
["Raccolto"] = {
88495,
88497,
88501,
352799,
},
["Evocazione: Macchina Volante della Fratellanza"] = {
88498,
},
["Dragonmaw Straggler Mercy Ping"] = {
88499,
},
["Holding Lance Test Aura"] = {
88500,
},
["Evocazione: Difensore del Calderone"] = {
88502,
},
["Knockback (hw)"] = {
88504,
},
["Introduzione Città Perduta"] = {
88505,
},
["Evocazione: Arma delle Fauci di Drago"] = {
88506,
},
["Pronto per il Raccolto"] = {
88508,
},
["Arcobaleno Terrificante"] = {
88509,
89620,
},
["Summon Lost City Intro Betrayal Camera"] = {
88510,
},
["Forcecast Uldum Intro Betrayal Master"] = {
88513,
},
["Hittin' Ya Proc Effect"] = {
88519,
},
["Hittin' Ya Proc Trigger"] = {
88520,
},
["Spazzata Mietitrice"] = {
88521,
},
["Misure di Sicurezza Disattivate"] = {
88522,
},
["Evocazione: Traditore di Ramkahen 03"] = {
88523,
},
["Fiamma Liquida"] = {
88524,
},
["Forcecast Evocazione: Lost City Intro Betrayal Camera"] = {
88525,
},
["Liberazione Leoncino Alato"] = {
88527,
},
["Twilight Sermon Screen Effect"] = {
88528,
},
["Free the Pridelings: Summon Highperch Prideling"] = {
88532,
},
["Salto di Yetimus"] = {
88533,
},
["Colpo di Yetimus"] = {
88535,
},
["Mani Pesanti"] = {
88537,
352766,
},
["Evocazione: Destriero Scheletrico"] = {
88542,
},
["Cavalca Destriero Scheletrico"] = {
88543,
},
["From Whence He Came: Banish Effect"] = {
88545,
},
["Tripetricina Consacrata"] = {
88547,
},
["Corda del Soggiogatore"] = {
88548,
},
["From Whence He Came: Summon Banish Visual"] = {
88549,
},
["Red Dragon Strafe Cosmetic Aura"] = {
88550,
},
["Generic Camera Channel - LAB"] = {
88552,
107340,
107341,
},
["Apertura Cassa della Carovana"] = {
88553,
},
["Free the Pridelings: Loot FX"] = {
88554,
},
["We All Scream for Ice Cream... and then Die!: Loot FX"] = {
88556,
},
["Evocazione: Dumass"] = {
88559,
88564,
},
["Evocazione: Orkus"] = {
88560,
88575,
89983,
90000,
90132,
90205,
358793,
358795,
},
["Lost City - Transform Channel"] = {
88561,
},
["Evocazione: Johnny Meraviglia"] = {
88562,
96611,
},
["Evocazione: Gran Esecutrice Darthalia"] = {
88563,
},
["Betrayal Dummy"] = {
88565,
},
["Free the Pridelings: Prideling Diving Helm Visual"] = {
88567,
},
["Trigger to Dumass"] = {
88571,
},
["Evocazione: Johnny"] = {
88576,
89296,
},
["Trigger to Orkus"] = {
88577,
},
["Trigger to Johnny"] = {
88581,
},
["The Twilight Skymaster: Summon Heartrazor 1b"] = {
88591,
},
["The Twilight Skymaster: Summon Heartrazor 2b"] = {
88592,
},
["The Twilight Skymaster: Cower Anim Kit"] = {
88598,
},
["The Twilight Skymaster: Summon Richtofen's Wind Rider"] = {
88601,
},
["The Twilight Skymaster: Richtofen's Hover"] = {
88602,
},
["Io sono un Uovo delle Terre del Fuoco"] = {
88604,
},
["Calcio Repulsivo"] = {
88605,
},
["Rutto"] = {
88607,
88609,
95001,
95002,
110296,
272239,
282071,
282104,
306803,
306805,
336230,
336240,
336244,
459015,
459016,
1266509,
},
["Morte Fluttuante"] = {
88613,
},
["Esplosione della Piaga"] = {
88614,
287732,
},
["Vehicle Camera Channel - Camera 3"] = {
88621,
},
["Vehicle Camera Channel - Camera 4"] = {
88623,
},
["The Twilight Skymaster: Summon Aerie Gunner Wind Rider"] = {
88624,
},
["Parola Sacra: Castigo"] = {
88625,
200196,
200200,
247587,
290110,
},
["Cannone del Barone - Caduta Sicura"] = {
88632,
},
["Summon Baron's Cannon Bunny (Ship to Shore)"] = {
88633,
},
["Statua"] = {
88636,
88637,
88638,
88639,
88640,
88641,
88642,
88643,
88644,
200924,
210319,
211130,
309993,
310594,
},
["Operation: Stir the Cauldron: Plane Boss Whisper"] = {
88645,
},
["Brucia Fieno"] = {
88646,
},
["Remember the Light - Drop Player from Invis"] = {
88647,
},
["Siedi sul Trono"] = {
88648,
},
["Grossa Esplosione del Cancello"] = {
88649,
},
["Missile a Ricerca Terra-Aria"] = {
88650,
},
["Dragonmaw Gate Invis Switch/Credit"] = {
88652,
},
["Evocazione: Torretta SCRIPT"] = {
88659,
88892,
},
["Preghiera di Zamael"] = {
88663,
},
["Balletto Sciocco di Ruumbo"] = {
88665,
},
["Raggio del Drago di Narkrall"] = {
88681,
},
["Phase Feedback"] = {
88692,
},
["Glorious Harvest Dummy"] = {
88694,
},
["Creazione Uovo di Ragno"] = {
88695,
},
["Dissoluzione Barriera"] = {
88697,
},
["Impatto Mitragliatrice"] = {
88698,
93479,
},
["Consumo di Bottiglia Rossa"] = {
88699,
},
["Consumo di Bottiglia Blu"] = {
88700,
},
["Vedi Narkrall nella Forra del Sangue"] = {
88701,
},
["Vedi Zaela nella Forra del Sangue"] = {
88702,
},
["Evocazione: Aerei da Caccia 00"] = {
88705,
},
["Evocazione: Aereo da Caccia Schnottz 00"] = {
88706,
},
["Evocazione: Cecchino di Altariva"] = {
88707,
},
["Evocazione: Demolitore di Altariva"] = {
88708,
},
["Evocazione: Tenente di Altariva"] = {
88709,
},
["Evocazione: Medico di Altariva"] = {
88710,
},
["Evocazione: Soldato di Altariva"] = {
88711,
},
["Maestro Evocazione: Squadra dell'Alleanza"] = {
88712,
},
["Sintonia della Viola Lacrimosa"] = {
88713,
},
["Mimetizzerba"] = {
88715,
88728,
},
["Mimetizzerba Extra"] = {
88717,
},
["Draco di Pietra Fosforescente"] = {
88718,
},
["Slime State"] = {
88729,
},
["Patch Action Record Switch"] = {
88730,
},
["Bramosia del Sangue"] = {
88736,
88737,
104753,
104754,
220533,
266107,
266108,
266109,
266124,
1295741,
1295743,
},
["Break Them Out: Summon Twilight Jailer"] = {
88738,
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
88747,
88751,
324846,
361724,
392996,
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
["Nebbia"] = {
88755,
88768,
88783,
106100,
126429,
126430,
126435,
165644,
179354,
180699,
261776,
284088,
312242,
316246,
336237,
1230358,
1240553,
},
["Cosmetic - Twilight Fire Channel"] = {
88757,
},
["Vedi Attacco di Torth nella Forra del Sangue"] = {
88758,
},
["Cancel Creeper Ride Aura"] = {
88759,
},
["Spara Tela"] = {
88760,
},
["Alito di Fuoco di Torth"] = {
88761,
},
["Ragno Affamato delle Miniere"] = {
88762,
},
["Campione Raccolto"] = {
88769,
},
["Winna Slime Room State"] = {
88770,
},
["Immolazione del Crepuscolo"] = {
88771,
95390,
},
["Gocciolamento della Melma di Winna"] = {
88774,
},
["Teletrasporto: Pinnacolo del Vortice"] = {
88775,
88776,
408371,
},
["Lieutenant: Rifle Ready"] = {
88777,
},
["Lieutenant: Rifle Unready"] = {
88778,
},
["Catena Demoniaca"] = {
88780,
182690,
182765,
201237,
201242,
201266,
226150,
226174,
226183,
226198,
226200,
},
["Trattamento Rapido"] = {
88788,
88789,
},
["In Catene"] = {
88791,
88795,
94956,
255898,
265458,
285764,
350491,
355138,
1250411,
},
["Umano di Colletorto Catturato"] = {
88793,
88799,
88800,
88801,
88803,
88804,
88807,
},
["Camuffamento del Baluardo"] = {
88796,
},
["Vedi Zaela a Grandirupo"] = {
88798,
},
["Umana di Colletorto Catturata"] = {
88802,
88805,
},
["Behind You!: Bulwark Disguise 02"] = {
88806,
},
["Grim Batol Completion Credit"] = {
88808,
},
["CSA Area Trigger Dummy Timer Aura"] = {
88811,
92571,
100340,
151266,
},
["Assassinio"] = {
88812,
179792,
179796,
201345,
223582,
226392,
318147,
318204,
325395,
327772,
327774,
333406,
341586,
341587,
341859,
341861,
355269,
411073,
411083,
415616,
415617,
415637,
426895,
429377,
429378,
429379,
436464,
436867,
436870,
436923,
436934,
436963,
436971,
440650,
442424,
442573,
1222005,
1222007,
1248339,
1249943,
1302558,
},
["Suolo Santificato"] = {
88814,
152951,
154171,
154526,
155646,
171496,
174184,
174212,
178266,
196429,
216861,
216868,
236198,
},
["Attivatore Azione"] = {
88815,
88816,
},
["Barra del Suono"] = {
88824,
89683,
},
["Aumento Barra del Suono"] = {
88827,
},
["Evocazione: Veicolo Urlacieli Vermiglio"] = {
88829,
},
["Aura di Volo Urlacieli Vermiglio"] = {
88830,
},
["Evocazione: Vapori"] = {
88831,
},
["Rimuovi Aura di Volo Urlacieli Vermiglio"] = {
88832,
},
["Puntamento Evocazione: Vapori"] = {
88833,
},
["Diminuzione Barra del Suono"] = {
88834,
},
["Boss dei Venti Tutti Sconfitti"] = {
88835,
},
["Mira alla Gola"] = {
88836,
104750,
212670,
459550,
},
["The Elder Crone: Invisibility & Anim Kit"] = {
88837,
},
["Acquisizione Bersaglio Mira alla Gola"] = {
88838,
104751,
},
["Assalto Cauterizzante"] = {
88844,
},
["Individua Invisibilità Missione 23"] = {
88847,
89952,
92835,
95525,
},
["Inizializza Incursione"] = {
88851,
},
["Leccata Fulminante"] = {
88856,
},
["The Elder Crone: Controller Disabled"] = {
88857,
},
["Perforazione del Pinzatore"] = {
88859,
336315,
},
["Reindirizzamento Energetico"] = {
88861,
},
["Chiamata della Vipera"] = {
88862,
88864,
},
["Tempesta Implacabile"] = {
88866,
89104,
201643,
201652,
201672,
201848,
201852,
201865,
398526,
398527,
398528,
398530,
398531,
398532,
398533,
398534,
398535,
398536,
398592,
398594,
398595,
398806,
398807,
398810,
398811,
398812,
398813,
398814,
399953,
},
["Illustre Gran Maestro Pescatore"] = {
88869,
},
["Evocazione: Carro d'Assedio"] = {
88870,
},
["Evocazione: Torretta del Carro d'Assedio"] = {
88871,
},
["Bisticcio"] = {
88872,
},
["Cappello di Dolcetto"] = {
88873,
},
["Evocazione: Macchinista del Carro d'Assedio"] = {
88874,
},
["Canalizzazione Tempesta Implacabile"] = {
88875,
},
["To the Withering: Invisibility, See Invisibility & Storm Cloud"] = {
88877,
},
["Chiama Falco"] = {
88879,
},
["The Elder Crone: Chain - Left"] = {
88880,
},
["The Elder Crone: Chain - Right"] = {
88881,
},
["Estrazione Veleno"] = {
88882,
},
["Patto dell'Oscurità"] = {
88883,
88884,
89560,
89561,
91804,
},
["Reverse Cast Ride Seat 1 (DEMON CREATOR)"] = {
88885,
256487,
335273,
335879,
396761,
416113,
},
["Send General Trigger to Tapper"] = {
88889,
},
["Coastal Delicacies Credit"] = {
88894,
},
["Unbound: Bound Fury Fire Beam"] = {
88895,
},
["Divora Murloc"] = {
88898,
},
["Controllo Distanza Tempesta"] = {
88899,
88903,
},
["Reverse Cast Ride Seat 1 (MASTER)"] = {
88905,
},
["Cosmetic - Stand Variation 0"] = {
88906,
},
["Feticcio di Hir'eek"] = {
88907,
},
["Zampa di Lucertola Portafortuna"] = {
88908,
},
["Fischietto in Legno"] = {
88909,
},
["Fibbia con Insegna di Forgiamara"] = {
88910,
},
["Rozzo Camuffamento del Crepuscolo"] = {
88911,
},
["Portale per il Presidio di Cuorselvaggio"] = {
88912,
},
["Evocazione: Portale per il Presidio di Cuorselvaggio"] = {
88913,
},
["Uncini del Cacciatore di Dragoni"] = {
88914,
},
["Passthrough for Kill Credit"] = {
88918,
},
["Cosmetic - Frosty Circle"] = {
88919,
},
["Cosmetic - Frosty Circle Fire"] = {
88920,
},
["Cosmetic - Frosty Circle Nature"] = {
88921,
},
["Cosmetic - Frosty Circle Sand"] = {
88922,
},
["Cosmetic - Twilight's Hammer Portal (Vertical)"] = {
88923,
},
["Cosmetic - Twilight's Hammer Portal (Horizontal)"] = {
88924,
},
["Unbound: Bound Vortex Air Beam"] = {
88925,
},
["Abolitore Elementale"] = {
88928,
},
["Trilobita Nero"] = {
88929,
},
["Felce Perfettamente Conservata"] = {
88930,
},
["Rozzo Camuffamento del Crepuscolo 2"] = {
88931,
},
["Catena Cavalcabile"] = {
88947,
},
["Meteor Slash Visual"] = {
88949,
217951,
},
["Meteor Slash Visual Effect"] = {
88950,
217950,
},
["The Doomstone: Animus Enlarge"] = {
88953,
},
["Oscurità Logorante"] = {
88954,
109196,
109198,
308061,
364448,
364449,
1280076,
},
["See Quest Invis 10 (Gnomer)"] = {
88957,
},
["See Quest Invis 11 (Gnomer)"] = {
88958,
},
["Obelisco di Neferset"] = {
88960,
88966,
},
["Visuale Disincantamento"] = {
88962,
},
["Illidan - Trasformazione"] = {
88967,
},
["Tempesta di Fuoco Vile"] = {
88972,
88973,
88977,
88987,
88996,
103888,
103889,
103894,
103895,
103896,
150643,
150644,
150645,
176573,
176574,
186752,
186754,
186755,
186757,
188210,
188211,
197817,
197818,
208731,
208732,
208998,
208999,
209008,
209179,
224548,
224726,
224821,
414628,
414629,
},
["The Doomstone: Doomstone Visual"] = {
88978,
},
["Aura del Trasporto della Luce delle Anime"] = {
88980,
},
["Reame degli Spiriti"] = {
88981,
188023,
235621,
239003,
},
["Incantesimo Bersaglio della Luce delle Anime"] = {
88982,
},
["Luce Purificante"] = {
88983,
103565,
103578,
183962,
236186,
269310,
274737,
304553,
305490,
318960,
},
["Evocazione: Buunu"] = {
88984,
},
["Evocazione: Guida Sala di Carico"] = {
88988,
},
["Set Quest Invis 11"] = {
88989,
},
["Fenice Oscura"] = {
88990,
},
["Cosmetic - Blacksmith Smoke (World - scale x0.10)"] = {
88997,
},
["Item Level: 359"] = {
88998,
},
["Marchio del Faraone"] = {
89005,
},
["Evocazione: Draghetto d'Ossidiana"] = {
89006,
},
["Fiamma della Madre"] = {
89008,
},
["Portagioie degli Alti Nobili"] = {
89009,
},
["Pettine d'Avorio Intarsiato"] = {
89012,
},
["Camicia da Notte Scandalosa di Seta"] = {
89014,
},
["Evocazione: Soldato di Ramkahen"] = {
89016,
89017,
},
["Evocazione: Re Phaoris"] = {
89018,
},
["AI Clear Target"] = {
89020,
161356,
202588,
202599,
208743,
208744,
228191,
294330,
},
["Mod Speed 5%"] = {
89025,
},
["Mod Speed 8%"] = {
89026,
},
["Mod Speed 10%"] = {
89027,
},
["Mod Speed 13%"] = {
89028,
},
["Mod Speed 15%"] = {
89029,
},
["Mod Speed 18%"] = {
89030,
},
["Mod Speed 20%"] = {
89031,
},
["Generazione Draghetto d'Ossidiana"] = {
89033,
},
["AE Mirror Item Level"] = {
89034,
},
["Tol Barad - Teletrasporto Segrete Oscure"] = {
89035,
},
["Forcecast Despawn Same Creator"] = {
89036,
},
["Tol Barad - Teletrasporto Blocco-D"] = {
89037,
},
["Tol Barad - Teletrasporto Abissi Maledetti"] = {
89038,
},
["Cucciolo di Fenice Oscura"] = {
89039,
},
["Lacrima di Alexstrasza"] = {
89040,
},
["Growing Flower, Redish 1"] = {
89041,
},
["Growing Flower, Redish 2"] = {
89042,
},
["Growing Flower, Green 1"] = {
89043,
},
["Growing Flower, Green 2"] = {
89044,
},
["Growing Flower, Blurple 1"] = {
89045,
},
["Growing Flower, Blurple 2"] = {
89046,
},
["Adeguamento del Fiore"] = {
89047,
},
["Benedizione del Selvaggio Ardente"] = {
89049,
89050,
},
["Evocazione: Calderone di Gilda - Alleanza"] = {
89051,
},
["Riflettore di Tol Barad"] = {
89054,
},
["Summon Lost City Intro MANTAUR Camera"] = {
89074,
},
["Evocazione: Mantauro 01"] = {
89075,
},
["Evocazione: Mantauro 02"] = {
89076,
},
["Pozione di Cura di Baradin"] = {
89078,
},
["Forcecast Uldum Intro MANTAUR Master"] = {
89080,
},
["Introduzione Città Perduta Maestro Mantauro"] = {
89081,
},
["MANTAUR Custom Ride"] = {
89082,
},
["Pozione di Mana di Baradin"] = {
89083,
},
["Vulcano"] = {
89088,
99207,
99571,
176144,
192520,
192622,
248598,
248601,
251935,
252140,
265580,
277003,
277004,
},
["Badile"] = {
89089,
244389,
266066,
277868,
316688,
316712,
},
["Distruzione Vulcanica"] = {
89091,
},
["Fade to Black - LAB"] = {
89092,
89120,
89404,
91966,
228590,
},
["Despawn Same Creator with Fade to Black"] = {
89093,
89414,
},
["Evocazione: Mantaur Camera Target 01"] = {
89094,
},
["Fa' la cosa giusta"] = {
89095,
89197,
},
["Rimpiazza Animazione Piantina"] = {
89098,
},
["Vehicle Exit Safe Fall"] = {
89099,
122154,
132011,
},
["Inizializza Evento Assassinio"] = {
89100,
},
["Evocazione: Adarrah - Evento Mantauro"] = {
89101,
},
["Evocazione: Fumo Mantauro"] = {
89106,
},
["Summon Explosion Bunny 01"] = {
89108,
94156,
},
["Summon Explosion Bunny 02"] = {
89109,
94172,
},
["Summon Explosion Bunny 03"] = {
89110,
94173,
},
["Summon Explosion Bunny 04"] = {
89111,
94175,
},
["Relentless Storm Guard"] = {
89112,
},
["Summon Explosion Bunny 05"] = {
89113,
94176,
},
["Summon Explosion Bunny 06"] = {
89114,
94177,
},
["Esplosione dell'Assassinio"] = {
89115,
},
["Teletrasporto: Ramkahen"] = {
89116,
},
["Forcecast Fade to Black Passenger 1"] = {
89117,
89405,
},
["Item Level Cheat"] = {
89118,
},
["Assassination Kill Credit and Knockback"] = {
89119,
},
["Attivato"] = {
89121,
89198,
425546,
1247313,
1250415,
1250843,
1263098,
1294732,
},
["Micro Mechachicken: Grow"] = {
89125,
},
["Ritorno alla Base"] = {
89128,
89134,
288238,
},
["Archeologo Praticante"] = {
89129,
},
["Fuoco del Sole"] = {
89131,
89133,
90919,
1258217,
1258218,
1258219,
1258220,
},
["Lightning Beam Bunny: Lightning Beam"] = {
89138,
},
["Lightning Impact Bunny: Lightning Impact"] = {
89139,
},
["Rinascita Demoniaca: Tempo di Recupero"] = {
89140,
},
["Player Eject Self"] = {
89141,
},
["Esplosione Testa"] = {
89142,
},
["Generic Camera Channel"] = {
89143,
},
["Summon Sludge Fields Camera"] = {
89144,
},
["Scheda 7 della Banca di Gilda"] = {
89145,
},
["Scheda 8 della Banca di Gilda"] = {
89146,
},
["Teletrasporto: Laboratorio dei Campi Fangosi"] = {
89148,
},
["Sludge Field Camera"] = {
89149,
},
["Benda di Granvizio"] = {
89151,
89152,
},
["No One Here Gets Out Alive Credit"] = {
89154,
},
["Scudo di Energia"] = {
89159,
},
["Nomarch Conversation Credit"] = {
89162,
},
["Sun Priest Conversation Credit"] = {
89163,
},
["The Slave Pits: Summon Footbomb Uniform"] = {
89164,
},
["Credito Conversazione Asaq"] = {
89165,
},
["Evocazione: Urlacieli Vermiglio 1"] = {
89166,
},
["Evocazione: Urlacieli Vermiglio 2"] = {
89167,
},
["Evocazione: Urlacieli Vermiglio 3"] = {
89168,
},
["Evocazione: Urlacieli Vermiglio 4"] = {
89169,
},
["Evocazione: Urlacieli Vermiglio 5"] = {
89170,
},
["Evocazione: Urlacieli Vermiglio 6"] = {
89171,
},
["Evocazione: Urlacieli Vermiglio 7"] = {
89172,
},
["Evocazione: Urlacieli Vermiglio 8"] = {
89173,
},
["Divisa da Calciobomba"] = {
89174,
},
["Maestro Evocazione: Stormo Rosso"] = {
89175,
},
["Cosmetic - Channel Cast Omni (Anim Kit)"] = {
89176,
122011,
},
["Inizializza Mancato"] = {
89177,
},
["Evocazione: Comandante Schnottz"] = {
89178,
},
["Update Zone Auras DEMON CREATOR"] = {
89180,
},
["Terremoto Vigoroso"] = {
89181,
},
["Ondata Gigante"] = {
89182,
},
["Furto"] = {
89185,
192272,
210216,
210217,
260536,
262501,
262504,
347785,
347787,
1216621,
1217117,
},
["Schnottz Fumante"] = {
89186,
},
["Mangia Faccia"] = {
89189,
89190,
89271,
89272,
},
["Evocazione: Cavalluccio Marino Nespirah"] = {
89192,
},
["Voice of Nespirah State"] = {
89194,
},
["Evocazione: Cavalluccio Marino Domato"] = {
89195,
91114,
91172,
91200,
},
["Animazione Morto"] = {
89196,
},
["Esplosione Sporca"] = {
89199,
276683,
},
["Oscuramento di Iso'rath"] = {
89203,
},
["Cadendo Dentro Iso'rath"] = {
89204,
},
["Isorath Nightmare Phase"] = {
89206,
},
["Isorath Nightmare Phase Timer"] = {
89207,
},
["Nella Melma"] = {
89209,
},
["Venti Incalzanti"] = {
89210,
},
["Isorath Awakened Phase"] = {
89213,
},
["Runestones of Binding: Compelled Elemental Transform 2"] = {
89214,
},
["Evocazione: Scrittore"] = {
89218,
},
["Evocazione: Artista"] = {
89219,
},
["Evocazione: Mondano"] = {
89220,
},
["Evocazione: Uomo d'Affari"] = {
89221,
},
["Evocazione: Gentiluomo"] = {
89222,
},
["Evocazione: Attrice"] = {
89223,
},
["Puf Metamorfosi"] = {
89224,
},
["Inizializza La grande fuga"] = {
89225,
},
["Epurazione Corporea"] = {
89226,
},
["All that Rises: Hallazeal's Anim Kit"] = {
89227,
},
["Sangue di Iso'rath"] = {
89228,
},
["Evocazione: Distruttore della Genia Infernale"] = {
89242,
89245,
},
["Aura Nebbia di Ringhio"] = {
89247,
},
["Acido di Iso'rath"] = {
89248,
},
["Calderone di Dolcetto"] = {
89250,
},
["Visuale Generazione Calderone di Dolcetto"] = {
89251,
},
["Fuoco del Calderone"] = {
89252,
89262,
},
["Travestimento da Orco Roccianera"] = {
89253,
89254,
},
["Travestimento da Ogre Rodifuoco"] = {
89255,
89256,
},
["Travestimento da Mercenario Goblin"] = {
89257,
89258,
},
["Travestimento da Troll Bruciaspina"] = {
89259,
89260,
},
["Travestimento da Roccianera"] = {
89261,
},
["Lancio del Cibo"] = {
89263,
89264,
89266,
89269,
89736,
89737,
89738,
89739,
90555,
90556,
90557,
90559,
90560,
90566,
90567,
90568,
90569,
90570,
90571,
90572,
90573,
90574,
90575,
90576,
90577,
90578,
90579,
90580,
90587,
90588,
90589,
90590,
90591,
90592,
90593,
90594,
90595,
90596,
90597,
90598,
90599,
90600,
90601,
90602,
90603,
90604,
90605,
90606,
90680,
90682,
90683,
90684,
121725,
121726,
121727,
121728,
121729,
},
["Sazio"] = {
89267,
99359,
111916,
139037,
176850,
214573,
214574,
263537,
263556,
326809,
390872,
424057,
427010,
427437,
428642,
1227319,
1227566,
1235079,
1239149,
},
["Puntamento Lancio del Cibo - Grano"] = {
89268,
},
["Mod Aura Vision - Quest Zone-Specific 01"] = {
89270,
91982,
91983,
94011,
157882,
163468,
172457,
245482,
290971,
},
["Winna's Slime State"] = {
89273,
},
["Reclutamento Bracciante"] = {
89278,
},
["Segui Preda"] = {
89281,
},
["Vomito di Melma"] = {
89282,
},
["Evocazione: Melma Purificata"] = {
89287,
},
["Controllo dell'Evocazione: Campi Fangosi"] = {
89292,
},
["Lydon/Johnny Broadcast"] = {
89293,
},
["Evocazione: Lydon"] = {
89295,
},
["Mostra Targhetta"] = {
89297,
},
["Salhet"] = {
89298,
},
["Sputo del Crepuscolo"] = {
89299,
},
["Hyena Ping Salhet"] = {
89300,
},
["Uccisione Iena"] = {
89301,
},
["Generica Invisibilità Missione 27"] = {
89302,
},
["Generica Invisibilità Missione 28"] = {
89303,
},
["Generica Invisibilità Missione 29"] = {
89304,
},
["Missione Individua Invisibilità 27"] = {
89305,
100616,
},
["Missione Individua Invisibilità 28"] = {
89306,
100615,
},
["Missione Individua Invisibilità 29"] = {
89307,
89981,
},
["See Invis Auras"] = {
89308,
},
["Rimuovi Individua Invisibilità 27"] = {
89309,
},
["Rimuovi Individua Invisibilità 28"] = {
89310,
},
["Rimuovi Individua Invisibilità 29"] = {
89311,
},
["Salhet Periodic Aura"] = {
89312,
},
["Strip See Invis Auras"] = {
89313,
},
["Globo delle Stelle"] = {
89314,
},
["Camera to Beam Beam"] = {
89316,
},
["Uldum - Aspira Stelle"] = {
89317,
},
["In Gabbia!"] = {
89318,
404192,
},
["Invisibilità Missione 22"] = {
89319,
},
["Invisibility Detection Quest 22 TEMP"] = {
89320,
},
["Evocazione: Carceriere di Neferset"] = {
89325,
},
["Evasione di Adarrah"] = {
89326,
},
["Evocazione: Adarrah - Breakout"] = {
89327,
},
["Maestro Evasione Adarrah"] = {
89328,
},
["Uldum Activate Adarrah Cage"] = {
89329,
},
["Uldum - Forcecast - Activate Adarrah Cage"] = {
89330,
},
["Presa della Vite"] = {
89332,
89333,
89334,
1221105,
1221154,
1221156,
1287797,
1287798,
1300328,
1306206,
1306214,
1311007,
1311017,
1311031,
1311035,
1311075,
1311080,
},
["Felwood 4.x - RVM Test Camera"] = {
89336,
},
["Tyrande Event Camera"] = {
89337,
},
["Evocazione: Protettore delle Sementi"] = {
89338,
},
["Chi è?"] = {
89339,
},
["Raggio Repulsivo Demoniaco"] = {
89348,
},
["Prosciugata"] = {
89350,
323878,
},
["Ben Preparato"] = {
89352,
},
["Pronto alla Battaglia"] = {
89353,
210418,
372612,
395793,
397476,
403063,
405552,
405707,
406511,
406720,
407700,
409251,
409984,
410006,
410677,
414169,
420989,
423326,
423328,
423386,
427238,
427241,
427242,
429853,
429854,
430872,
431589,
437151,
464099,
464110,
1216470,
1216472,
1216873,
1217335,
1217792,
1224727,
1234834,
1241649,
1241654,
1241655,
},
["Potenziatore Arcano"] = {
89354,
140024,
140034,
140036,
140055,
140057,
140058,
},
["Addestrato alla Perfezione"] = {
89355,
},
["Evocazione: Arboscello Protettore"] = {
89356,
89558,
},
["Evocazione: Protettore Rigoglioso"] = {
89357,
89780,
},
["Stringa Vedi Harrison"] = {
89359,
},
["Aura Guardiana del Bosco di Troncoferro"] = {
89362,
},
["Only Swimming/Surface Swimming/Ground Mounts"] = {
89363,
},
["Johnny e Scintilla"] = {
89364,
89365,
},
["Pergamena dell'Intelletto IX"] = {
89368,
},
["Pergamena della Forza IX"] = {
89369,
},
["Pergamena dell'Agilità IX"] = {
89370,
},
["Pergamena della Versatilità IX"] = {
89371,
},
["Pergamena della Tempra IX"] = {
89372,
},
["Pergamena della Difesa IX"] = {
89373,
},
["Ripara Vello"] = {
89375,
},
["Evocazione: Adarrah CAGE - Breakout"] = {
89382,
},
["Trigger Chiseled Golem"] = {
89383,
},
["Summon Wasp Glob Bunny"] = {
89387,
},
["Liberazione Fuoco Fatuo"] = {
89399,
280297,
},
["Lost City Intro Betrayal"] = {
89400,
},
["Versa Acqua del Pozzo Lunare"] = {
89406,
},
["Teletrasporto: Alture del Crepuscolo"] = {
89412,
294068,
300131,
302182,
},
["Creazione Pezzi del Razziatore da Guerra AB"] = {
89413,
},
["Creazione Pezzi del Razziatore da Guerra AC"] = {
89416,
},
["Creazione Pezzi del Razziatore da Guerra AD"] = {
89417,
},
["Creazione Pezzi del Razziatore da Guerra BC"] = {
89418,
},
["Uscita Mitragliatrice di Coda"] = {
89419,
},
["Rovina d'Ombra"] = {
89421,
89435,
133341,
},
["Send General Trigger 5 => Lydon"] = {
89422,
89423,
},
["Smascherato"] = {
89425,
},
["Send General Trigger 1 => Lydon/Johnny"] = {
89426,
89427,
},
["Relentless Storm Initial Vehicle Visual"] = {
89428,
},
["Martello!"] = {
89431,
89442,
89445,
},
["Respinta del Pigmeo"] = {
89432,
89433,
89434,
},
["SI:7 Drop: Target Visual"] = {
89436,
},
["Kor'kron Drop: Target Visual"] = {
89437,
},
["Aura di Prevenzione della Morte di Iso'rath"] = {
89444,
},
["Pungiglione di Scorpide Affilato"] = {
89447,
},
["SCHIACCIA!"] = {
89450,
175011,
},
["Aura della Morte Finta di Iso'rath"] = {
89458,
},
["Evocazione: Ragni delle Steppe - 50% Impatto"] = {
89465,
},
["Evocazione: Ragni delle Steppe"] = {
89466,
},
["Aura della Morte Finta di Iso'rath 2"] = {
89470,
},
["Teletrasporto dell'Incubo del Maelstrom"] = {
89471,
},
["Gabbiano di Porto Ruggine"] = {
89472,
90268,
90270,
},
["Thrall Post Death Ping"] = {
89473,
},
["Cosmetic - Freeze at Stand 0.0 sec Anim Kit"] = {
89476,
1284961,
},
["Corno degli Invocatori"] = {
89477,
},
["Stendardo da Battaglia di Gilda"] = {
89479,
89481,
90216,
90626,
90628,
90631,
90632,
90633,
90708,
},
["Evocazione: Stendardo da Battaglia di Gilda"] = {
89482,
},
["Vedi Occhio a Tuonocupo"] = {
89486,
},
["Aura della Morte Finta di Iso'rath 3"] = {
89487,
},
["Colpo Terrestre Devastante"] = {
89497,
},
["Surriscaldato"] = {
89502,
100445,
100566,
100593,
100594,
101304,
101377,
143856,
144040,
145347,
154950,
156103,
156106,
156859,
156888,
163776,
357222,
357223,
410683,
421455,
421515,
425372,
425382,
429280,
430677,
1219411,
1219412,
},
["Assalto Folgorante Devastante"] = {
89507,
},
["Trasformazione di Xaravan"] = {
89515,
},
["Carica di Salhet"] = {
89516,
},
["Divorato dalle Fiamme"] = {
89519,
},
["Mini Razzomobile"] = {
89520,
},
["Relentless Storm Initial Vehicle Ride"] = {
89527,
89661,
90654,
90655,
90656,
90657,
},
["Relentless Storm Initial Vehicle Ride Trigger"] = {
89528,
},
["Ciclone del Mare"] = {
89529,
89530,
},
["Evocazione: Leoni di Salhet"] = {
89532,
},
["Summon Salhet Lion Camera"] = {
89533,
},
["Maestro dei Leoni Salhet"] = {
89534,
},
["Forcecast Salhet Lion Master"] = {
89535,
},
["Evocazione: Bahrum Flavor"] = {
89537,
},
["Ella Ping 000, Master"] = {
89540,
},
["Ella Ping 000"] = {
89541,
},
["Barriera Fusa"] = {
89542,
372074,
382791,
382795,
383660,
397383,
409242,
409243,
},
["Terreno Fertile"] = {
89545,
135325,
135439,
},
["Vine Drink"] = {
89546,
},
["Maledizione del Lanciarune"] = {
89551,
},
["Crescita delle Pianticelle in Rubalinfa"] = {
89552,
},
["Fendente Runico"] = {
89554,
},
["Ombrolancia"] = {
89555,
89556,
},
["Impaladraghi a Spalla"] = {
89557,
},
["Mazza Ferrata Punitiva dei Roccianera"] = {
89562,
},
["Nuvole Temporalesche"] = {
89564,
89565,
89567,
89569,
89575,
89577,
89583,
89584,
89587,
89588,
89592,
89628,
89639,
95783,
},
["Sventra Facce Improvviso"] = {
89566,
},
["Tiro Caricato"] = {
89571,
89574,
262522,
262593,
269099,
269100,
269429,
289820,
289843,
289844,
302040,
},
["Battle Camera Custom Ride"] = {
89573,
},
["Evocazione: Hyenas Left"] = {
89578,
},
["Forcecast Evocazione: Hyenas Left"] = {
89579,
},
["Evocazione: Controller Leone di Salhet"] = {
89585,
},
["Bagno di Luce"] = {
89590,
122858,
},
["Unmask Effect"] = {
89594,
},
["Benda di Tol Barad"] = {
89595,
},
["Smaschera"] = {
89596,
},
["Creazione Tende"] = {
89602,
},
["Maelstrom Nightmare Credit"] = {
89606,
},
["Evocazione: Thrall"] = {
89607,
99891,
134061,
149464,
154565,
154566,
154646,
154647,
154655,
154656,
154667,
154668,
154674,
161664,
166843,
168774,
338587,
338588,
350610,
356862,
},
["Credito Saprofago Ringhiorosso"] = {
89608,
},
["Forcecast Bloodsnarl Scavenger Credit"] = {
89609,
},
["Evocazione: Aggra"] = {
89610,
99887,
},
["Evocazione: Muln"] = {
89611,
},
["Evocazione: Nobundo"] = {
89612,
172647,
},
["Evocazione: Alamorte"] = {
89613,
97724,
},
["Maestro Evocazione: Incubo del Maelstrom"] = {
89614,
},
["Sparizione dell'Incubo del Maelstrom"] = {
89615,
},
["Evocazione: Hyenas Right"] = {
89616,
},
["The Rattle of Bones: Rattle of Bones Visual Aura"] = {
89617,
},
["Forcecast Evocazione: Hyenas Right"] = {
89618,
},
["Evocazione: Arcobaleno"] = {
89622,
132610,
132615,
258635,
},
["Evocazione: Hyenas Left - SINGLE"] = {
89623,
},
["Forcecast Evocazione: Hyenas Left - SINGLE"] = {
89624,
},
["Evocazione: Hyenas Right - SINGLE"] = {
89625,
},
["Forcecast Evocazione: Hyenas Right - SINGLE"] = {
89626,
},
["Chiamata dell'Acqua"] = {
89629,
},
["Bomba Paparino"] = {
89637,
95707,
},
["Periodic Flame Aura"] = {
89643,
},
["Spostamento delle Fiamme"] = {
89645,
},
["Teletrasporto di Muln"] = {
89647,
},
["Teletrasporto di Aggra"] = {
89649,
},
["Teletrasporto di Nobundo"] = {
89650,
},
["Teletrasporto di Alamorte"] = {
89651,
},
["Motivazione Ogresca"] = {
89652,
92747,
},
["Aura di Prevenzione della Morte del Maelstrom"] = {
89655,
},
["Aura della Morte Finta del Maelstrom"] = {
89656,
},
["Aura della Morte Finta del Maelstrom 2"] = {
89657,
},
["Aura della Morte Finta del Maelstrom 3"] = {
89658,
},
["Teletrasporto del Risveglio di Iso'rath"] = {
89659,
},
["Yevaa Post Death Ping"] = {
89660,
},
["Detonazione della Candela"] = {
89663,
},
["Vilportale"] = {
89664,
200599,
},
["Forcecast Evocazione: Salhet Lion Camera"] = {
89665,
},
["Furia della Folgore"] = {
89666,
89667,
89668,
89690,
96698,
105342,
105343,
109180,
116569,
123489,
168466,
},
["Cucciolo di Armadillo"] = {
89670,
96452,
96453,
},
["Burning Steppes Guardian Aura (A)"] = {
89672,
},
["Generic Quest Invisibility Detection 1 to Demon Creator"] = {
89673,
},
["Summon Personal Guardian (Keeshan 01)"] = {
89674,
},
["Evocazione: Sangue di Iso'rath"] = {
89675,
89676,
89677,
89678,
},
["Evocazione: Aura Sangue di Iso'rath 1"] = {
89679,
},
["Evocazione: Aura Sangue di Iso'rath 2"] = {
89680,
},
["Evocazione: Aura Sangue di Iso'rath 3"] = {
89681,
},
["Evocazione: Aura Sangue di Iso'rath 4"] = {
89682,
},
["Evocazione: Timer Aura Sangue di Iso'rath 2"] = {
89686,
},
["Evocazione: Timer Aura Sangue di Iso'rath 3"] = {
89687,
},
["Evocazione: Timer Aura Sangue di Iso'rath 4"] = {
89688,
},
["Uldum Elite Mercenary Kit"] = {
89695,
},
["Fibbia per Mantello a Forma di Corna"] = {
89696,
},
["Tunnel del Vento"] = {
89698,
173915,
267878,
267885,
267945,
275919,
281715,
286394,
373023,
373074,
373124,
373173,
},
["Aspide di Giada con Occhi di Rubino"] = {
89701,
},
["Anti-Magic Zone (Cosmetic, Green, Giant)"] = {
89703,
},
["Candela Accesa"] = {
89706,
363426,
1280853,
1281709,
},
["Imboscata Worgen"] = {
89707,
89708,
201478,
201479,
201480,
201481,
201482,
201483,
201484,
},
["Salhet's Miss Aura"] = {
89709,
},
["Orecchini in Oro e Piume"] = {
89711,
},
["Sfregio Improvviso"] = {
89712,
312407,
312410,
},
["È L'UNICO MODO"] = {
89713,
},
["Impulso Fuoco"] = {
89715,
},
["Calice Ingioiellato di Pugnofuso"] = {
89717,
},
["Archeologo Esperto"] = {
89723,
},
["Archeologo Specialista"] = {
89724,
},
["Maestro Archeologo"] = {
89725,
},
["Gran Maestro Archeologo"] = {
89726,
},
["Illustre Gran Maestro Archeologo"] = {
89727,
},
["Aura Deliziosa"] = {
89730,
},
["Aura Marcia"] = {
89734,
89735,
},
["Puntamento Lancio del Cibo - Grano Marcio"] = {
89740,
},
["Erudizione Magica"] = {
89744,
},
["Misticismo"] = {
89745,
125118,
125125,
125128,
125272,
137319,
167732,
198920,
214921,
223241,
226727,
},
["Viltempesta"] = {
89751,
89753,
131447,
181862,
181863,
183701,
183703,
183704,
183879,
184006,
184279,
184280,
187086,
200949,
206363,
206558,
206564,
211917,
211919,
211921,
211933,
216038,
216039,
216720,
217417,
217421,
217424,
217425,
217728,
217729,
217730,
217731,
217810,
221078,
221079,
221080,
221081,
231915,
231917,
242873,
242985,
385111,
442949,
1262250,
1262252,
1264106,
1264110,
},
["Iso'roth Maw Credit"] = {
89754,
},
["Teletrasporto: Rovine di Constellas"] = {
89755,
},
["Esaurito"] = {
89756,
233626,
282207,
287863,
289019,
324378,
324448,
325953,
353259,
366855,
366856,
369571,
369576,
408324,
415311,
1288858,
},
["Forcecast Iso'rath Fall Aura"] = {
89761,
},
["Evocazione: Battle Camera Melee Move Bunny"] = {
89763,
},
["Veicolo Personaggio"] = {
89770,
},
["Sega per Worg"] = {
89776,
},
["Brucia Libro del Crepuscolo"] = {
89777,
},
["Evocazione: Piccolo Fuoco"] = {
89779,
},
["Liberazione Fuochi Fatui"] = {
89782,
},
["Rabbia della Melma"] = {
89783,
89784,
89785,
},
["Vittoria a Tol Barad"] = {
89789,
89791,
94665,
94763,
99337,
99338,
},
["Sono un Aerostato del Petrolio"] = {
89790,
},
["Sconfitta a Tol Barad"] = {
89793,
},
["Torre di Tol Barad Difesa"] = {
89794,
},
["Torre di Tol Barad Danneggiata"] = {
89795,
},
["Torre di Tol Barad Distrutta"] = {
89796,
},
["Onorificenza: Gran Maestro Avventuriero"] = {
89798,
},
["Evocazione: Battle Camera Ranged Move Bunny"] = {
89799,
},
["Thrall Quest Ready Ping"] = {
89800,
},
["Thrall Quest Ready Aura"] = {
89801,
},
["Evocazione: Battle Camera Ranged Target Bunny"] = {
89802,
},
["Frecce Infuocate"] = {
89803,
92715,
92721,
146763,
146764,
146765,
147438,
147552,
},
["Frammento di Meteora"] = {
89804,
245729,
265353,
},
["Frecce Esplosive"] = {
89805,
89816,
},
["Ping Ramkahen Archers - Shoot"] = {
89806,
},
["Sono un Pozzo di Petrolio"] = {
89807,
},
["Consuma Magie"] = {
89808,
119905,
132411,
137178,
212620,
212623,
1276623,
},
["Razzo Gigante"] = {
89809,
},
["Cancel Thrall Quest Ready Aura"] = {
89810,
},
["Furtività Estrema"] = {
89812,
},
["Effetto di Presa Mortale di Romo"] = {
89819,
},
["Carica di Presa Mortale di Romo"] = {
89820,
},
["Bacchetta di Helcular"] = {
89821,
},
["Afferra Aerostato di Petrolio"] = {
89822,
},
["Evocazione: Uscita del Grifone del Circolo della Terra"] = {
89823,
},
["Collera di Helcular"] = {
89824,
},
["Creazione Oleatore di Troncoferro"] = {
89825,
},
["Esplosione Vaporizzante di Romo"] = {
89826,
},
["Forcecast Iso'rath Exit"] = {
89827,
},
["Lubrificazione Segatronchi"] = {
89828,
},
["Lubrificato"] = {
89829,
},
["Schiaffeggia Lavoratore Terrorizzato"] = {
89830,
},
["Geyser di Fiamme"] = {
89833,
177320,
},
["Cosmetic - Flame Patch 1.0 (WhileDead)"] = {
89834,
},
["Distintivo d'Encomio dei Custodi di Baradin"] = {
89835,
},
["Encomio dell'Avanguardia di Malogrido"] = {
89836,
200710,
},
["Risucchio di Potere"] = {
89840,
241009,
309607,
317740,
362205,
1214022,
1215376,
1215382,
1215541,
},
["Guadagno di Potere"] = {
89841,
89898,
297121,
},
["Drink Tray"] = {
89842,
90909,
},
["Teletrasporto: Centro (Nord)"] = {
89843,
},
["Teletrasporto: Centro (Ovest)"] = {
89844,
},
["Summon Personal Guardian (Keeshan 02)"] = {
89868,
},
["Summon Personal Guardian (Keeshan 03)"] = {
89869,
},
["Summon Personal Guardian (Troteman)"] = {
89871,
},
["Idolo Inquietante dei Bruciaspina"] = {
89890,
},
["Bijou di Cinabro"] = {
89891,
},
["Moneta di Eldre'Thalas"] = {
89893,
},
["Falcione Infranto"] = {
89894,
},
["Conchiglia a Spirale di Ammonite"] = {
89895,
},
["Anello Drago Verde"] = {
89896,
},
["Guadagno di Potere Periodico"] = {
89897,
},
["Giudizi del Giusto"] = {
89899,
},
["Grolvitar Nascosto"] = {
89903,
},
["Assalto della Vipera"] = {
89904,
},
["Giudizio dell'Audace"] = {
89906,
198798,
},
["Stato Porta Elementale"] = {
89907,
},
["Cocktail Goblin"] = {
89908,
},
["Item - Priest T11 Healer 2P Bonus"] = {
89910,
},
["Item - Priest T11 Healer 4P Bonus"] = {
89911,
},
["Flusso di Chakra"] = {
89912,
},
["Indulgenza del Penitente"] = {
89913,
},
["Soffio di Cenarius"] = {
89914,
},
["Item - Priest T11 Shadow 2P Bonus"] = {
89915,
},
["AODR: Summon Xi'lun"] = {
89916,
},
["Nature Zone State"] = {
89917,
98676,
},
["Mazzata Destabilizzante"] = {
89918,
},
["AODR: Summon Neeralak"] = {
89919,
},
["AODR: Summon Thorg'izog"] = {
89921,
},
["Item - Priest T11 Shadow 4P Bonus"] = {
89922,
},
["Item - Hunter T11 2P Bonus"] = {
89923,
},
["Munch"] = {
89924,
},
["Item - Hunter T11 4P Bonus"] = {
89925,
96411,
},
["Roccetta Rotolante"] = {
89929,
},
["Prole Tempestosa Turbinosa"] = {
89930,
},
["Ondina Turbinante"] = {
89931,
},
["Linea di Rottura"] = {
89932,
89933,
89936,
90078,
96619,
96620,
96621,
141418,
141419,
141420,
},
["Item - Warlock T11 2P Bonus"] = {
89934,
},
["Item - Warlock T11 4P Bonus"] = {
89935,
},
["Guardia del Devastamondi"] = {
89942,
90055,
},
["Evocazione: Colin alla Sommità"] = {
89943,
},
["AODR: Summon Camera/Phase"] = {
89947,
},
["Generica Invisibilità Missione 23"] = {
89954,
},
["Whisperwind Lasher Trigger Spell"] = {
89960,
},
["Force Update Auras"] = {
89963,
},
["Rimozione Glifo"] = {
89964,
90647,
111621,
},
["Completamento Le due tende"] = {
89965,
},
["Neeralak Fumante"] = {
89966,
},
["Mani dietro la Schiena"] = {
89967,
},
["Invisibility Detection Quest 6"] = {
89969,
},
["Orkus Camera"] = {
89970,
},
["Summon Orkus Camera"] = {
89971,
},
["Evocazione: Sullah"] = {
89973,
},
["Evocazione: Fiammantica"] = {
89975,
},
["Forcecast Summon Baleflame"] = {
89976,
},
["AODR: Summon Hellmondath"] = {
89977,
},
["GRANT TRACKING QUEST CREDIT"] = {
89979,
},
["Vedi Due Tende"] = {
89980,
},
["Evocazione: Vanndar"] = {
89984,
90001,
90210,
},
["Evocazione: Kasha"] = {
89985,
90002,
90123,
90278,
},
["Evocazione: Balinda"] = {
89986,
90003,
90211,
},
["Annulla Filmato"] = {
89987,
90061,
90128,
90711,
91358,
91383,
91607,
91657,
94625,
94681,
},
["Scatena Essenza"] = {
90028,
},
["Ogre - Owie Tummy Cosmetic"] = {
90043,
},
["Indomabile"] = {
90044,
90045,
108007,
108008,
109785,
109786,
111772,
126533,
202095,
238989,
316643,
431863,
443938,
},
["Vortice della Tempesta"] = {
90046,
198367,
344357,
371423,
371459,
429038,
},
["Forza del Rinnegato"] = {
90047,
91009,
},
["Sbarramento Torpedine"] = {
90048,
90084,
},
["Caduta del Drago"] = {
90049,
},
["Fire Torpedo Trigger"] = {
90050,
},
["Questa è Riva del Sud!"] = {
90057,
},
["Il Niente"] = {
90065,
},
["Invisibilità Missione 29"] = {
90066,
},
["AODR: Summon Obsidian-Cloaked Dragon"] = {
90069,
},
["Sposta le Forze dell'Alleanza Blackout"] = {
90070,
},
["Volo del Drago Rosso Camuffato"] = {
90071,
},
["Attacco nella Caverna di Ozumat"] = {
90072,
},
["Richiamo dello Stormo Rosso"] = {
90079,
},
["Esclamazione Rossa"] = {
90080,
},
["AoDR: Player Teleport"] = {
90081,
},
["Evocazione: Harrison Jones"] = {
90082,
94201,
},
["Zaino dei Tol'vir"] = {
90085,
},
["Evocazione: Congegno delle Anime"] = {
90086,
},
["Congegno delle Anime"] = {
90087,
90168,
},
["Sposta le Forze dell'Orda Blackout"] = {
90088,
},
["Controllo Completo Produttività Ridotta"] = {
90089,
},
["Controllo Completamento Pezzi Mancanti"] = {
90090,
},
["Evento di Completamento Capitolo 1"] = {
90091,
},
["Teletrasporto Personaggio"] = {
90093,
90341,
90496,
90812,
91747,
91820,
92101,
94546,
94670,
94689,
95222,
95856,
97003,
97410,
97629,
97665,
97714,
97932,
97937,
98063,
98156,
98823,
102784,
102835,
104421,
104548,
105056,
106009,
110360,
110535,
110778,
110998,
113741,
114601,
116373,
116602,
117759,
125382,
129944,
129947,
137541,
139936,
140740,
141259,
141311,
170303,
170392,
217765,
246089,
272114,
305326,
305597,
316718,
319082,
347277,
347295,
},
["Puntamento Ascia in Testa"] = {
90097,
},
["Ascia in Testa"] = {
90098,
},
["Osservazione"] = {
90099,
203790,
203802,
203803,
203804,
205274,
220442,
255985,
255986,
312493,
320054,
322716,
359624,
362709,
398048,
1218374,
1220409,
1237368,
1245208,
1249168,
1267035,
1289420,
1293346,
1293450,
1296364,
1296365,
},
["Puntamento Guardiano"] = {
90100,
},
["Scorch Mark Animkit"] = {
90101,
},
["Squirrel Scrubber Vehicle Aura"] = {
90102,
},
["Pulizia dello Scoiattolo"] = {
90103,
},
["Squirrel Scrubber Forcecast to Squirrel"] = {
90104,
},
["Squirrel Scrubber Vehicle Aura (No Summon)"] = {
90105,
},
["Assorbimento Essenza"] = {
90107,
223322,
223451,
302326,
319687,
319688,
330468,
404157,
404219,
404221,
},
["Explosion (Fire) (3.00)"] = {
90109,
},
["Evocazione: Battle Camera Light Bunny"] = {
90110,
},
["Timer d'Avvertimento"] = {
90111,
},
["Cattura Fuoco Fatuo"] = {
90112,
90114,
90156,
240125,
},
["Effetto della Radiosità del Sole"] = {
90118,
},
["Cavalca verso la Purificazione"] = {
90122,
},
["Taxi: Whisperwind Grove to Irontree Clearing"] = {
90126,
},
["Messaggio di Orkus"] = {
90129,
},
["Drizle Fugge"] = {
90133,
},
["Individuazione della Furtività di Myzerian"] = {
90136,
},
["Attivazione Sudario"] = {
90139,
},
["Minaccia Periodica"] = {
90141,
296831,
},
["Evento di Completamento Capitolo 2"] = {
90142,
},
["Evocazione: Nahom Battle Controller"] = {
90143,
},
["Forcecast Evocazione: Neferset Infantry 1"] = {
90144,
},
["Evocazione: Granvizio"] = {
90147,
},
["Forcecast Evocazione: Neferset Infantry 2"] = {
90149,
},
["Forcecast Evocazione: Neferset Infantry 3"] = {
90150,
},
["Deputy Clunky Force Cast"] = {
90152,
},
["Forcecast Evocazione: Colossus 1"] = {
90153,
},
["Forcecast Evocazione: Colossus 2"] = {
90154,
},
["Taxi: Whisperwind Grove to Talonbranch Glade"] = {
90155,
},
["Item - Druid T11 Restoration 2P Bonus"] = {
90157,
},
["Item - Druid T11 Restoration 4P Bonus"] = {
90158,
},
["Rigoglio"] = {
90159,
176160,
236129,
236133,
},
["Item - Druid T11 Balance 2P Bonus"] = {
90160,
},
["Missione Generica Individua Invisibilità 4"] = {
90161,
},
["Item - Druid T11 Feral 2P Bonus"] = {
90162,
},
["Item - Druid T11 Balance 4P Bonus"] = {
90163,
},
["Item - Druid T11 Feral 4P Bonus"] = {
90165,
},
["Forza della Pantera"] = {
90166,
},
["Poltiglia del Mazzuolatore"] = {
90207,
90208,
},
["Evocazione: Attori della Purificazione"] = {
90213,
},
["<INTERNAL>Old Friends: On Exit Back Seat"] = {
90246,
},
["Generic - Stop Playing Current Music"] = {
90247,
},
["Hotfix Prep"] = {
90248,
},
["Send General Trigger 1"] = {
90252,
90253,
146292,
149695,
149922,
150120,
150169,
150172,
150178,
150180,
150374,
151722,
155697,
157593,
159041,
},
["Send General Trigger 2"] = {
90254,
149714,
149961,
150171,
150183,
155561,
285968,
},
["Evocazione: Montanaro"] = {
90258,
},
["Individua Invisibilità 20"] = {
90260,
},
["Glopgut Rescue Phase"] = {
90261,
},
["Fire State - Chest"] = {
90263,
},
["No Gloves/Bracers/Tabard/Shirt"] = {
90264,
},
["Maestro in Equitazione"] = {
90265,
90266,
},
["Licenza del Maestro di Volo"] = {
90267,
90269,
},
["Send General Trigger 3"] = {
90276,
90277,
150191,
},
["Flight, Quest Invis"] = {
90281,
},
["Send Event 27246"] = {
90283,
},
["Cancel Quest Invisibility 9"] = {
90284,
},
["Force Cast Blessing of Fire"] = {
90285,
},
["Evocazione: Pirofauci Anziano del Crepuscolo"] = {
90288,
},
["Item - Mage T11 2P Bonus"] = {
90290,
},
["Item - Mage T11 4P Bonus"] = {
90291,
},
["Liberazione Guardia del Fuoco"] = {
90292,
},
["Item - Warrior T11 DPS 2P Bonus"] = {
90293,
},
["Item - Warrior T11 DPS 4P Bonus"] = {
90295,
},
["Item - Warrior T11 Protection 2P Bonus"] = {
90296,
},
["Item - Warrior T11 Protection 4P Bonus"] = {
90297,
},
["Item - Paladin T11 Retribution 2P Bonus"] = {
90298,
},
["Item - Paladin T11 Retribution 4P Bonus"] = {
90299,
},
["Item - Paladin T11 Protection 2P Bonus"] = {
90301,
},
["Item - Paladin T11 Protection 4P Bonus"] = {
90306,
},
["Item - Paladin T11 Holy 2P Bonus"] = {
90310,
},
["Item - Paladin T11 Holy 4P Bonus"] = {
90313,
},
["Do it Yourself: Cat's Mark - Jack"] = {
90316,
},
["Do it Yourself: Cat's Mark - Bruno"] = {
90317,
},
["Do it Yourself: Cat's Mark - Frankie"] = {
90318,
},
["Summon Elder Twilight Pyremaw, Master"] = {
90324,
},
["Phase Push Aura"] = {
90330,
},
["Phase Qualifying Aura"] = {
90331,
},
["Distruzione Arma"] = {
90332,
},
["Faglia Magmatica"] = {
90333,
90334,
90335,
},
["Grinch Sled"] = {
90336,
},
["Carapace Indurito"] = {
90339,
275082,
275186,
296650,
296861,
297240,
297299,
300672,
438706,
445528,
448050,
450447,
},
["Put Them to Rest - Completion Event"] = {
90340,
},
["Cancella Piani"] = {
90343,
},
["Cristallo della Luna"] = {
90344,
},
["Condividi Salute"] = {
90345,
90346,
94676,
101502,
101503,
103057,
103058,
104821,
109547,
109548,
},
["Gioco"] = {
90347,
419974,
423134,
465639,
},
["Criteri Completi"] = {
90349,
125470,
},
["Evocazione: Prigioniero del Bastione di Farson"] = {
90350,
92141,
},
["Lute on Back"] = {
90353,
90699,
90716,
131771,
},
["Evocazione: Cavallo di Farson"] = {
90354,
92206,
},
["Force Cast - Farson Horse"] = {
90356,
92227,
},
["Guardian Phase Aura"] = {
90357,
},
["Ping - Farson Prisoner"] = {
90358,
},
["Permanent Feign Death (Orkus Special)"] = {
90359,
},
["Swim State"] = {
90360,
},
["Applica Zona Invisibilità Missione 20"] = {
90362,
},
["Rimuovi Travestimento da Roccianera"] = {
90365,
},
["Necessary Roughness: Spawned Bilgewater Buccaneer Invisibility"] = {
90366,
},
["Evocazione: Draghetto Rosso Liberato"] = {
90368,
},
["Evocazione: Draghetto Verde Liberato"] = {
90369,
},
["Evocazione: Draghetto Blu Liberato"] = {
90370,
},
["Evocazione: Draghetto Bronzeo Liberato"] = {
90371,
},
["Fiume di Lava"] = {
90373,
},
["Evocazione: Carne Marinata nel Vil Scioltarello"] = {
90374,
},
["Evocazione: Sfera di Vetro Trasparente"] = {
90375,
},
["Evocazione: Sacco di Imp delle Fiamme Dormienti"] = {
90376,
},
["Polvere Cadente A"] = {
90377,
},
["Roccia Cadente"] = {
90378,
415963,
416023,
416060,
416174,
},
["Completamento Missione 28400"] = {
90379,
},
["Polvere Cadente B"] = {
90380,
},
["Detonazione Sassosa"] = {
90381,
},
["Inizializza Dati Danneggiati"] = {
90383,
},
["Cupola di Furia"] = {
90385,
90932,
},
["Ping Harrison"] = {
90386,
},
["Abbandono Dati Danneggiati"] = {
90388,
},
["Canalizzazione del Sangue"] = {
90389,
180561,
243129,
255549,
256524,
259353,
274496,
430554,
},
["Cuore Lunare"] = {
90393,
},
["Mareggiata"] = {
90398,
101687,
},
["Maestro Evocazione: Tho'kesh"] = {
90400,
},
["Evocazione: Tho'kesh"] = {
90402,
},
["Spegnimento di Sistema"] = {
90405,
291076,
330428,
330429,
330433,
},
["Attivazione Pozze"] = {
90409,
},
["Spada Rovinata di Tunadil il Redentore"] = {
90410,
},
["Battente Eccentrico"] = {
90411,
},
["Tacco di Stivale Intarsiato"] = {
90412,
},
["Vaso da Notte Dorato"] = {
90413,
},
["Elmo Alato di Cormartello"] = {
90415,
},
["Espelli Tutti i Passeggeri"] = {
90416,
},
["Avvelena Scorte di Grano"] = {
90417,
},
["Visuale Vulcanica"] = {
90418,
},
["Scudo Pietrificato degli Stellaferrea"] = {
90419,
},
["Fioriera a Forma di Teschio"] = {
90420,
},
["Braccialetto in Giada e Monete"] = {
90421,
},
["Fendente Colossale"] = {
90422,
},
["Statuetta di Gahz'rilla"] = {
90423,
},
["Invisibilità Transizione Glubtok"] = {
90424,
},
["Trasportato da Cromush"] = {
90427,
},
["Scettro degli Atal'ai"] = {
90429,
},
["Dente di Gigantosauro"] = {
90432,
},
["Insetto nell'Ambra"] = {
90433,
},
["Ira Lunare"] = {
90434,
90435,
90437,
90439,
237632,
282486,
282487,
282488,
282489,
282491,
292673,
292700,
1253600,
1253609,
},
["Maestro Vedi Harrison"] = {
90438,
},
["Generica Invisibilità Missione 17"] = {
90442,
},
["Astral Shift Explosion Visual"] = {
90443,
},
["Quest Accept"] = {
90450,
195353,
262337,
356686,
},
["Anfora dei Kaldorei"] = {
90451,
},
["Fauci di Squalo Antico"] = {
90452,
},
["Forcina in Argento e Malachite"] = {
90453,
},
["Item - Death Knight T11 Blood 2P Bonus"] = {
90454,
},
["Item - Death Knight T11 Blood 4P Bonus"] = {
90456,
},
["Item - Death Knight T11 DPS 2P Bonus"] = {
90457,
},
["Carillon Delicato"] = {
90458,
},
["Item - Death Knight T11 DPS 4P Bonus"] = {
90459,
},
["Item - Rogue T11 2P Bonus"] = {
90460,
},
["Specchio dell'Anima degli Alti Nobili"] = {
90464,
},
["Piano Mortale"] = {
90472,
415821,
},
["Item - Rogue T11 4P Bonus"] = {
90473,
},
["Summon Personal Guardian (Ariok 01)"] = {
90481,
},
["Summon Personal Guardian (Ariok 02)"] = {
90482,
},
["Summon Personal Guardian (Ariok 03)"] = {
90483,
},
["Summon Personal Guardian (Eitrigg)"] = {
90485,
},
["Motrice dei Creatori - Evento di Completamento"] = {
90492,
},
["Coppia di Statue di Druida e Sacerdote"] = {
90493,
},
["Item - Shaman T11 Restoration 2P Bonus"] = {
90494,
},
["Maree Eruttanti"] = {
90498,
278713,
279181,
279187,
},
["Item - Shaman T11 Restoration 4P Bonus"] = {
90499,
},
["Item - Shaman T11 Enhancement 2P Bonus"] = {
90501,
},
["Item - Shaman T11 Enhancment 4P Bonus"] = {
90502,
},
["Item - Shaman T11 Elemental 2P Bonus"] = {
90503,
},
["Scudo Dentellato di Horuz Ammazzacorvo"] = {
90504,
},
["Item - Shaman T11 Elemental 4P Bonus"] = {
90505,
},
["Bastone Bruciacchiato del Sacerdote dell'Ombra Anund"] = {
90506,
},
["Divoratore di Morte"] = {
90507,
},
["Burning Steppes Guardian Aura (H)"] = {
90508,
},
["Scettro di Charlga Fiancospino"] = {
90509,
},
["Catena in Mithril dei Forgiarabbia"] = {
90518,
},
["Bastone con Teschio di Forgiascura"] = {
90519,
},
["Gnomo Meccanico"] = {
90521,
90523,
},
["Guardia Zotica"] = {
90546,
},
["Calice dei Re della Montagna"] = {
90553,
},
["Dente con Otturazioni in Oro"] = {
90558,
},
["Puntamento Lancio del Cibo - Melone"] = {
90561,
},
["Puntamento Lancio del Cibo - Bistecca"] = {
90562,
},
["Puntamento Lancio del Cibo - Carne Misteriosa"] = {
90563,
},
["Puntamento Lancio del Cibo - Pane"] = {
90564,
},
["Puntamento Lancio del Cibo - Panino"] = {
90565,
},
["Pugnale Sacrificale dei Drakkari"] = {
90581,
},
["Puntamento Lancio del Cibo - Melone Marcio"] = {
90582,
},
["Puntamento Lancio del Cibo - Bistecca Marcia"] = {
90583,
},
["Puntamento Lancio del Cibo - Carne Misteriosa Marcia"] = {
90584,
},
["Puntamento Lancio del Cibo - Pane Marcio"] = {
90585,
},
["Puntamento Lancio del Cibo - Panino Marcio"] = {
90586,
},
["Zin'rokh, Distruttrice di Mondi"] = {
90608,
},
["Collana di Piccole Perle Rosa"] = {
90609,
},
["Scrigno Pieno di Piccoli Animali in Vetro"] = {
90610,
},
["Ampolla di Cristallo Crepata"] = {
90611,
},
["Scettro di Xavius"] = {
90612,
},
["Campane del Vento dei Kaldorei"] = {
90614,
},
["Fourth and Goal: Character Earthquake"] = {
90615,
},
["Veste da Camera della Regina Azshara"] = {
90616,
},
["Zampa Piumata di Raptor"] = {
90617,
},
["Antico Pesce Predatore"] = {
90618,
},
["Enormous Gyreworm State"] = {
90620,
},
["Re Dorato"] = {
90621,
},
["Piccolo Scorpione in Bronzo"] = {
90622,
},
["Falling Rock, Anim 0"] = {
90624,
},
["Enormous Gyreworm Spawn/Death"] = {
90627,
},
["Trasformazione del Cicloverme Enorme"] = {
90629,
},
["Fourth and Goal: Panicked Citizen Invis"] = {
90636,
},
["Volpina"] = {
90637,
93698,
93699,
},
["Interazione con Fascio di Cristalli di Rubino"] = {
90644,
},
["Evocazione: Imp delle Fiamme Caduto"] = {
90645,
},
["Uccisione Area d'Effetto"] = {
90646,
},
["Summon Whirlpool Camera Bunny"] = {
90648,
},
["Whirlpool Camera Timer"] = {
90649,
},
["Generic Loot FX - Quest Zone-Specific 1 Vision Required"] = {
90650,
},
["Respinta Troppo Vicina"] = {
90658,
},
["Colpo Pesante"] = {
90662,
256867,
273681,
276268,
285255,
312884,
328003,
381885,
429576,
},
["Effetto Respinta Troppo Vicina"] = {
90663,
},
["Spruzzo d'Acqua Vortice"] = {
90670,
},
["Creazione Fiammola"] = {
90672,
},
["Scudo Acquatico"] = {
90677,
},
["Benedizione di Albavespro"] = {
90679,
90685,
},
["Puntamento Lancio del Cibo - Murloc"] = {
90681,
},
["Cerbiatto Esplosivo"] = {
90686,
},
["Stendardo da Battaglia dei Custodi di Baradin"] = {
90687,
90718,
},
["Stendardo da Battaglia dell'Avanguardia di Malogrido"] = {
90688,
90725,
},
["Cura di Janet"] = {
90694,
},
["Rinnovamento di Janet"] = {
90696,
},
["Lancio Sfera Arcana"] = {
90701,
},
["Punizione di Janet"] = {
90702,
},
["Repulsione Arcana"] = {
90709,
392075,
},
["Summon Tarren Mill Camera"] = {
90713,
},
["Tarren Mill Camera"] = {
90714,
},
["Maglio della Guardia di Pietra Mur'og"] = {
90720,
},
["Mozzicone di Candela Grigia"] = {
90728,
},
["Coltello da Cucina Arrugginito"] = {
90730,
},
["Scettro di Nekros Sfasciateste"] = {
90732,
},
["Oscuramento Vortice"] = {
90733,
},
["Statuetta di Lupo Feroce"] = {
90734,
},
["Campo della Rigenerazione"] = {
90736,
},
["Teletrasporto Vortice"] = {
90740,
},
["Pozza di Fuoco"] = {
90743,
90751,
90752,
100702,
100703,
100704,
101225,
141373,
141393,
144692,
144693,
144694,
155325,
254802,
269155,
269402,
301911,
396870,
396911,
415134,
422266,
422305,
422310,
1297649,
},
["Cancel Vortex Water Splash"] = {
90748,
},
["Purifica Corruzione"] = {
90757,
},
["Lame Brucianti"] = {
90759,
185839,
185840,
185841,
201077,
224603,
240280,
241970,
241972,
406163,
452408,
453177,
1245654,
},
["Cavalca Artiglieria Confiscata"] = {
90763,
},
["Succhi Gastrici"] = {
90765,
151215,
321208,
322156,
1302319,
},
["Hovering Anim State"] = {
90766,
},
["Corrosione Digestiva"] = {
90782,
},
["Uscita Vortice"] = {
90784,
},
["Volo del Famiglio"] = {
90786,
},
["Transform: Wisp"] = {
90793,
},
["Sedia 04"] = {
90796,
90797,
91662,
91663,
},
["Alto Nobile Rilasciato"] = {
90798,
},
["Lancio Inverso ARTIGLIERIA SPECIALE Cavalcabile"] = {
90799,
},
["Evocazione: Veicolo Artiglieria"] = {
90800,
},
["Digestive Screen Effect 1"] = {
90803,
},
["Digestive Screen Effect 2"] = {
90804,
},
["Digestive Screen Effect 3"] = {
90805,
},
["Summon Personal Guardian (Hargoth)"] = {
90813,
},
["The New You: Cat's Mark - Gappy Silvertooth"] = {
90814,
},
["Aura della Squadra Gob di Iso'rath"] = {
90815,
},
["The New You: Cat's Mark - Szabo"] = {
90816,
},
["Earth Ring Team Broadcast"] = {
90817,
},
["The New You: Cat's Mark - Missa Spekkies"] = {
90818,
},
["Scudo Fiammante"] = {
90819,
90830,
},
["Summon Personal Guardian (Jalara)"] = {
90820,
},
["Summon Personal Guardian (Duarn)"] = {
90822,
},
["Summon Personal Guardian (Mylra)"] = {
90823,
},
["Frusta Demoniaca"] = {
90831,
},
["Piastrella in Creta Lucida"] = {
90832,
},
["Teschio per Libagioni"] = {
90833,
},
["Mente Svelta"] = {
90842,
},
["Copricapo del Primo Sciamano"] = {
90843,
172459,
},
["Prismatismo"] = {
90847,
243775,
252905,
},
["Item - Proc Spell Power"] = {
90848,
90897,
90990,
90993,
91048,
},
["Cavigliera con Campane d'Oro"] = {
90853,
},
["Idealismo"] = {
90854,
},
["Item - Stacking Spell Power"] = {
90855,
},
["Arpa Intarsiata in Legno Esotico"] = {
90860,
},
["Strano Fermacarte in Argento"] = {
90861,
},
["Scettro del Nathrezim"] = {
90864,
},
["Richiamo della Banshee"] = {
90871,
90976,
},
["Trasportato da una Banshee"] = {
90873,
90874,
},
["Hooked Net Summon Effect"] = {
90882,
},
["Hooked Net Summon Trigger"] = {
90883,
},
["Ora Stregata"] = {
90885,
90887,
},
["Item - Proc Haste Rating"] = {
90886,
91142,
91822,
92044,
92125,
92343,
92350,
95763,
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
90895,
105582,
151384,
241798,
336133,
345267,
1303585,
},
["Tentacoli dell'Oscurità"] = {
90896,
90898,
90899,
},
["Sguardo della Banshee"] = {
90903,
},
["Fumante"] = {
90911,
406124,
436634,
},
["Quest Credit: Hargoth"] = {
90922,
},
["Quest Credit: Jalara"] = {
90926,
},
["Domamondi"] = {
90927,
},
["Quest Credit: Duarn"] = {
90934,
},
["Invisibilità Missione 17"] = {
90940,
},
["Quest Credit: Mylra"] = {
90942,
},
["Item - Proc Stacking Spell Power"] = {
90943,
91031,
92326,
},
["Casco da Immersione Mago Ogre"] = {
90948,
},
["Venti Contrari"] = {
90953,
90985,
90986,
388369,
388398,
388401,
388407,
388410,
388988,
393550,
393551,
},
["Fodero Elaborato per Spada"] = {
90968,
},
["Annulla Individuazione dell'Invisibile"] = {
90969,
},
["Assorbimento Spirito"] = {
90971,
},
["Candelabro in Cristallo Pregiato"] = {
90974,
},
["Ritratto Nobiliare"] = {
90975,
},
["Evocazione: Medium"] = {
90977,
},
["Arrivo dei Naaru"] = {
90983,
91752,
},
["Ultima Reliquia di Argus"] = {
90984,
},
["Pungolo Placcato per Elekk"] = {
90987,
},
["Chiave Elaborata per Scrigno"] = {
90988,
},
["Inno della Potenza"] = {
90989,
90992,
},
["Crescendo di Sofferenza"] = {
90996,
91002,
91003,
},
["Ascia Barbuta di Nifflevar"] = {
90997,
},
["Melodia della Sofferenza"] = {
90998,
},
["Magia Atroce"] = {
91007,
92318,
},
["Scramasax"] = {
91008,
},
["Item - Proc Spell Power On Dmg"] = {
91011,
92319,
},
["Acciarino da Tasca"] = {
91012,
},
["Radici Temporali"] = {
91013,
},
["Spilla per Mantello a Forma di Fauci"] = {
91014,
},
["Forza d'Animo"] = {
91019,
195147,
197470,
197535,
197548,
309525,
},
["Individuazione Debolezze"] = {
91021,
91023,
316219,
316220,
1264521,
},
["Aura Controllo Combattimento"] = {
91022,
},
["Item - Proc Mastery"] = {
91025,
92322,
177085,
177098,
},
["Rivelazione del Cuore"] = {
91027,
92325,
},
["Giudizio del Cuore"] = {
91041,
92328,
},
["Magia di Battaglia"] = {
91047,
},
["Designazione Bersaglio"] = {
91055,
166573,
166947,
},
["Evocazione: Prole del Crepuscolo"] = {
91058,
},
["Bloody Explosion - Hands"] = {
91061,
},
["Artigli Taglienti"] = {
91064,
136753,
196673,
196682,
256261,
259597,
265529,
278397,
454922,
465829,
},
["Evocazione: Mau'ari"] = {
91073,
},
["Fuoco Fatuo Vendicativo"] = {
91075,
91076,
},
["Balzo Frenetico"] = {
91077,
200618,
263142,
263143,
357828,
},
["Acido dello Stomaco"] = {
91078,
213242,
},
["Item - Proc Wandering DoT"] = {
91080,
},
["Frenesia Juju"] = {
91082,
},
["Collana di Spine"] = {
91084,
},
["Piazzamento Bomba Tascabile dei Goblin"] = {
91085,
},
["Scheletro di Proto-Draco"] = {
91089,
},
["Update Phase Shift (Current Target)"] = {
91098,
},
["Bile Marcescente"] = {
91099,
167533,
167534,
167535,
},
["Acido Brulicante dello Stomaco"] = {
91100,
},
["Flusso Lanciafiamme"] = {
91101,
},
["Rigurgito Digestivo"] = {
91105,
91109,
},
["Impatto dell'Artiglieria"] = {
91108,
},
["Cosmetic - Xplosion"] = {
91117,
148006,
},
["Cosmetic - Immolation (Whole Body) 20 Sec"] = {
91119,
},
["Detonazione Tettonica"] = {
91121,
212989,
},
["Disattivazione Cavalcature Volanti"] = {
91124,
},
["Infantryman KC Dummy"] = {
91126,
},
["Evocazione: Cervello del Dio Antico"] = {
91131,
},
["Orma di Tentacolo di Kraken"] = {
91132,
},
["Meridiana Aracnoidea"] = {
91133,
},
["Leviatano"] = {
91135,
179830,
},
["Saggezza del Leviatano"] = {
91136,
429221,
},
["Item - Proc Versatility On Crit"] = {
91137,
},
["Lacrime di Purificazione"] = {
91138,
91139,
91140,
},
["Inno"] = {
91141,
},
["Inno Fluente"] = {
91143,
},
["Canto della Pioggia"] = {
91144,
},
["Suicidio Attendente"] = {
91146,
},
["Benedizione di Isiset"] = {
91147,
91149,
},
["Item - Proc Versatility"] = {
91148,
91150,
91186,
92333,
146316,
},
["Abilita Restrizione Cavalcature Volanti"] = {
91151,
},
["Apertura d'Animo"] = {
91155,
},
["Self Stun Forever - Cower Emote"] = {
91166,
},
["Scettro di Nezar'azret"] = {
91170,
},
["Teletrasporto: Caverna degli Yeti"] = {
91178,
},
["Fiamma dei Cieli"] = {
91179,
91180,
91181,
91185,
91189,
91195,
91196,
95248,
95249,
},
["Imboscata dello Yeti"] = {
91183,
},
["Anello di Rubino Infestato"] = {
91188,
},
["Atterramento dello Yeti"] = {
91190,
},
["Scrigno del Cuore Truce"] = {
91191,
},
["Ricamo della Luce"] = {
91192,
},
["Item - Proc Intellect"] = {
91193,
126268,
138896,
146183,
},
["Cosmetic - Stealth Anims"] = {
91194,
},
["Cornice a Sei Artigli"] = {
91197,
},
["Saggezza del Veterano"] = {
91198,
},
["Yeti Cave - Teleport Timer Aura"] = {
91204,
},
["Brocca di Sangue di Jormungar"] = {
91209,
},
["Stendardo Grezzo del Visir"] = {
91211,
},
["Benedizione del Dio Antico"] = {
91214,
91754,
},
["Scatola Rompicapo di Yogg-Saron"] = {
91215,
},
["Kris Argenteo di Korl"] = {
91219,
},
["Maglio da Guerra di Occhioardente"] = {
91221,
},
["Scuotimento"] = {
91222,
128055,
276046,
276053,
276055,
444659,
444841,
454765,
1254354,
1254378,
},
["Guanti Chiodati di Forgiafuria"] = {
91223,
},
["Verbo dell'Imperatrice Zoe"] = {
91224,
},
["Scettro di Barbabronzea"] = {
91225,
},
["Figlia del Locandiere"] = {
91226,
94719,
94727,
255210,
},
["Bastone del Thane Occultista Thaurissan"] = {
91227,
},
["Brutto Contraccolpo"] = {
91233,
},
["Waltz Right In: Beam to Left Hand"] = {
91234,
},
["Waltz Right In: Beam to Breath"] = {
91235,
},
["Waltz Right In: Beam to Chest"] = {
91236,
},
["Waltz Right In: Beam to Base"] = {
91237,
},
["Wintergrasp - Inactive Enable Flying Mounts"] = {
91262,
},
["Detonazione delle Trappole"] = {
91263,
},
["Evocazione: Grifone del Circolo della Terra"] = {
91271,
},
["Transizione Abilitazione Restrizione Cavalcature Volanti"] = {
91276,
},
["Anima Ardente"] = {
91277,
144689,
144690,
204754,
205704,
216040,
216041,
274289,
280012,
337547,
352325,
352572,
391144,
},
["Chili Bruciabudella"] = {
91278,
91279,
},
["Scorta Corriere dei Granmartello"] = {
91281,
91282,
},
["Wintergrasp - Active Enable Flying Mounts"] = {
91285,
},
["Distintivo del Valore di Ramkahen"] = {
91290,
},
["Guscio d'Uovo"] = {
91296,
91308,
},
["Evocazione: Draghetti"] = {
91297,
93679,
179862,
296120,
},
["Cosmetic - Sit (Lower/Upper Body - High/Low Priority) (Anim Kit)"] = {
91298,
},
["Evocazione: Bocciolo di Fuoco"] = {
91301,
},
["Evocazione: Bocciolo del Gelo"] = {
91302,
},
["Conversione"] = {
91303,
122740,
123119,
294956,
295029,
308380,
},
["Uovo Mistico"] = {
91305,
91306,
91310,
91311,
},
["Ombre Beffarde"] = {
91307,
},
["Disagio"] = {
91315,
},
["Adorazione"] = {
91317,
251603,
307003,
337359,
},
["Ingresso nel campo di battaglia"] = {
91318,
},
["Occhio Interiore"] = {
91320,
92329,
},
["Item - Proc Stacking Versatility"] = {
91321,
92330,
},
["Punto Cieco"] = {
91322,
92331,
},
["Tocco Ombroso"] = {
91324,
},
["Vortice d'Ombra"] = {
91325,
119927,
119928,
150146,
218419,
218426,
299472,
},
["Devozione Distorta"] = {
91331,
},
["Summon Drek'thar/Crew"] = {
91332,
},
["Carico Pesante"] = {
91336,
410257,
},
["Potenziamento Dietetico"] = {
91338,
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
211585,
211586,
298583,
},
["Favore"] = {
91345,
304198,
},
["Polarizzazione"] = {
91351,
91352,
},
["Item - Proc Haste On Crit"] = {
91353,
92056,
},
["Aid of the Frostwolf Camera"] = {
91354,
},
["Fatalità"] = {
91355,
288017,
383703,
},
["Summon Aid of the Frostwolf Camera"] = {
91356,
},
["Vedi Decorazioni a Borgogaio"] = {
91359,
},
["Summon Drek'Thar/Crew"] = {
91360,
},
["Item - Proc Strength"] = {
91361,
91814,
91817,
92346,
126583,
138701,
138871,
146247,
146251,
148901,
},
["Fine"] = {
91362,
148441,
177634,
271942,
293630,
322712,
394078,
394857,
395063,
397824,
404746,
417182,
459315,
1266472,
1285472,
},
["Fierezza"] = {
91363,
91364,
91365,
},
["Item - Proc Strength On Crit"] = {
91366,
91369,
},
["Evocazione: Phaoris"] = {
91367,
91630,
},
["Occhio della Rovina"] = {
91368,
91370,
},
["Evocazione: Nadun"] = {
91372,
},
["Ruota"] = {
91373,
},
["Abilità di Battaglia"] = {
91374,
91376,
},
["Summon Post-Orsis Event Camera"] = {
91377,
},
["Cosmetic - Shaman Unleash Frost State"] = {
91378,
},
["Maestro Post-Orsis"] = {
91379,
},
["Forcecast Post-Orsis Master"] = {
91380,
},
["General Trigger Self"] = {
91382,
},
["Anello 1"] = {
91384,
},
["Anello 2"] = {
91385,
},
["Anello 3"] = {
91386,
},
["Reimposta Elenco Anelli"] = {
91389,
},
["Cosmetic - Custom 01 State (Self)"] = {
91390,
},
["Controllo dell'Evocazione: Lilith"] = {
91391,
},
["Evocazione: Lilith"] = {
91393,
},
["Trasformazione Agente Operativo dell'IR:7"] = {
91395,
91396,
},
["Acqua!"] = {
91399,
442366,
},
["Offri Acqua"] = {
91400,
},
["Copertura"] = {
91410,
165848,
165849,
214111,
262090,
272144,
272564,
283988,
291792,
292042,
310175,
},
["Ping Veicolo"] = {
91417,
104508,
105131,
115050,
},
["Completamento"] = {
91422,
129953,
141156,
247476,
287862,
290379,
290382,
290384,
290386,
290388,
290390,
1286799,
1286803,
1290785,
1290786,
1298544,
1299083,
},
["Aura Timer del Teletrasporto"] = {
91424,
},
["Smoke From Fire Fast"] = {
91462,
110942,
},
["Cosmetic - Immolation (Whole Body) Until Canceled"] = {
91512,
},
["Teletrasporta Harrison"] = {
91534,
91570,
},
["Inizializza Fuoco dal Cielo"] = {
91549,
},
["Chiavi della Razzomobile"] = {
91551,
},
["Ping Camera"] = {
91552,
93998,
94058,
94140,
97267,
97654,
97730,
102858,
},
["Nuvola Fetida"] = {
91554,
},
["Evocazione: Bersaglio del Raggio"] = {
91558,
97416,
97780,
98568,
105109,
105270,
105668,
105995,
202003,
},
["Player Summon Beam Target"] = {
91560,
},
["Proiettile Dilaniante"] = {
91571,
130162,
130629,
133704,
282537,
282538,
1253131,
1253132,
},
["Emote Bomba Portatile di Helix"] = {
91572,
},
["Proiettile Distruttore"] = {
91574,
},
["Evocazione: Darnell"] = {
91576,
91938,
92229,
},
["Loot Cannon Powder Ping"] = {
91586,
},
["Forza Polvere per Cannone"] = {
91587,
},
["Summon The Bloody Wave (NPC)"] = {
91588,
},
["General Trigger (Override Points) (AE)"] = {
91589,
195331,
295385,
413171,
},
["General Trigger (Override Points)"] = {
91590,
132677,
},
["Evocazione: Vecchio Puttery"] = {
91591,
},
["Force Cast Summon the Bloody Wave"] = {
91592,
},
["Wedding Phase Aura"] = {
91594,
},
["Switch Passenger 1 to Seat (Override Points)"] = {
91596,
},
["Conclusione"] = {
91597,
},
["Teleport Player - Final"] = {
91598,
},
["Missione Fallita"] = {
91599,
},
["Profanatore di Neferset"] = {
91600,
},
["Generazione Macigno Istantaneo"] = {
91601,
},
["Uccisione - Corsa 1"] = {
91602,
},
["Soggetto Nove: Elmo"] = {
91603,
},
["Mappa Percorso"] = {
91605,
},
["Evocazione: Apocalisse dei Piccatonante"] = {
91608,
},
["Stormpike Apocalypse Camera"] = {
91609,
},
["Serpenti di Zakahn"] = {
91614,
},
["Bestia Alterata"] = {
91615,
},
["Guerra Globale Termonucleare"] = {
91617,
},
["Sbarramento Arcano (Impatto)"] = {
91618,
1265053,
},
["Tuoni e Fulmini"] = {
91619,
},
["Force Cast Fail Quest"] = {
91621,
},
["Magia Migliorata"] = {
91624,
},
["Fade to Black - DGK"] = {
91627,
101901,
},
["Summon High Council Event Camera"] = {
91628,
},
["Apocalisse dei Piccatonante"] = {
91632,
91648,
},
["Scarica Terrestre"] = {
91633,
176259,
178679,
178682,
409456,
409584,
410712,
410715,
410719,
414452,
429428,
455590,
457566,
},
["Evocazione: Gran Sacerdote"] = {
91634,
},
["Evocazione: Gran Comandante"] = {
91635,
},
["Evocazione: Magruder"] = {
91636,
},
["Evocazione: Pixin"] = {
91637,
},
["Evocazione: Bomba Tascabile dei Goblin"] = {
91638,
91640,
91641,
91642,
},
["Evocazione: Visir"] = {
91643,
},
["Maestro del Gran Concilio"] = {
91645,
},
["Semina del Girasole"] = {
91646,
},
["Sovraccarico Totem"] = {
91647,
},
["Pianta Sputazia"] = {
91649,
257184,
},
["Soldato Provinciale Spaventato"] = {
91650,
92999,
},
["Barra dei Progressi"] = {
91651,
92259,
92321,
92597,
92598,
152433,
180725,
181308,
185663,
188629,
},
["Forcecast High Council Master"] = {
91653,
},
["Summon Skyshredder Landing Bunny"] = {
91654,
},
["Forcecast Fade to Black Current Target"] = {
91656,
},
["Ride Skyshredder Landing Bunny"] = {
91666,
},
["Dimostrazione di Lilith"] = {
91667,
},
["Forza Instabile"] = {
91668,
},
["Skyshredder Landing Eject, Passenger 1"] = {
91669,
},
["Skyshredder Eject Aura, Passenger 1"] = {
91670,
},
["Lilith's Demonstration (Final Blow)"] = {
91671,
},
["Landing Impact Visual"] = {
91672,
},
["Sputo Bruciante"] = {
91677,
237055,
237056,
252637,
},
["Teletrasporto di Preparazione del Cannone di Spezzaselce"] = {
91679,
},
["Creazione Tagliaerba"] = {
91680,
},
["Cannone di Spezzaselce"] = {
91681,
},
["Flintlocke Cannon Trigger"] = {
91682,
},
["Creazione Veicolo del Botanico"] = {
91683,
},
["Intrappolato a Testa in Giù"] = {
91684,
},
["Flintlocke Cannon Flying Effect"] = {
91685,
},
["Ottieni Potere Solare"] = {
91687,
94068,
},
["Creazione Potere Solare"] = {
91688,
},
["Personal Invisibility - Yeti Cave"] = {
91691,
},
["Camuffamento Scudo del Sarcofago"] = {
91694,
},
["Present Egg"] = {
91696,
},
["Guida Goblin Ghiacciato"] = {
91698,
},
["Pianta Roccianoce"] = {
91704,
},
["Sfera del Sole"] = {
91707,
165497,
165498,
},
["Evocazione: Inviato"] = {
91708,
},
["Forcecast Evocazione: Envoy"] = {
91709,
},
["Pianta Vite Strangolante"] = {
91710,
},
["Flintlocke Cannon Trigger 2"] = {
91725,
},
["Carica del Mietitore"] = {
91726,
},
["Assalto Pressurizzato"] = {
91727,
},
["Forcecast Cannon Prep"] = {
91729,
},
["Lega d'Ossidiana"] = {
91731,
},
["In Fiamme!"] = {
91737,
124521,
171065,
175458,
175459,
405677,
405720,
439616,
439698,
1295869,
1323054,
},
["Suicidio Esplosivo"] = {
91738,
234741,
243257,
258148,
1217195,
},
["Creazione Zombi"] = {
91739,
},
["Creazione Inseguitore del Bersaglio"] = {
91740,
},
["Fontana della Conoscenza"] = {
91743,
},
["Ombra dell'Anima"] = {
91744,
},
["Completamento Evento Arca della Promessa"] = {
91746,
91882,
},
["Campana del Vento"] = {
91749,
},
["Trucco Spremuta di Sole"] = {
91750,
},
["Vista del Primo Sciamano"] = {
91751,
},
["Ultima Reliquia"] = {
91753,
},
["Sussurro"] = {
91756,
170992,
170993,
180980,
180981,
216716,
216717,
223063,
},
["Bambola Preferita di Tyrande"] = {
91757,
},
["Camuffamento Bengala di Segnalazione"] = {
91758,
105945,
},
["Esplosione del Trinciacieli"] = {
91759,
},
["Trasformazione Naga"] = {
91760,
},
["Ossa della Trasformazione"] = {
91761,
},
["Pendente dei Cento Magi"] = {
91762,
},
["Accetta incantesimi"] = {
91763,
},
["Individua Invisibilità 11"] = {
91764,
123675,
},
["Individua Invisibilità 12"] = {
91765,
},
["Portapergamene in Argento"] = {
91766,
},
["Individua Invisibilità 13"] = {
91767,
},
["Ombra Crescente"] = {
91769,
},
["Bengala di Segnalazione 01"] = {
91770,
},
["Forma di Fuoco Fatuo"] = {
91771,
144297,
241849,
241980,
242111,
242112,
267275,
267448,
},
["Amuleto del Fuoco Fatuo"] = {
91773,
},
["Uccisione Bengala di Segnalazione 01"] = {
91774,
},
["Castello di Sabbia"] = {
91775,
},
["Aura Guardiano di Tirisfal"] = {
91777,
},
["Spazzata d'Artigli"] = {
91778,
1278150,
},
["Statua di Gatto con Occhi di Smeraldo"] = {
91779,
},
["Collana di Scarabeo in Steatite"] = {
91780,
},
["Bengala di Segnalazione 02"] = {
91781,
},
["Piccolo Mosaico di Oasi"] = {
91782,
},
["Bengala di Segnalazione 03"] = {
91783,
},
["Uccisione Bengala di Segnalazione 02"] = {
91784,
},
["Elsa Intarsiata di Scimitarra"] = {
91785,
},
["Strangola Bersaglio"] = {
91786,
},
["Vaso Canopo"] = {
91790,
},
["Schizzo di un Palazzo nel Deserto"] = {
91792,
},
["Pipa di Franclorn Forgiabruna"] = {
91793,
},
["Uccisione Bengala di Segnalazione 03"] = {
91794,
},
["Skyshredder Cosmetic Explosion"] = {
91795,
},
["Colpo Mostruoso"] = {
91797,
},
["Scatto Barcollante"] = {
91802,
91807,
264951,
264952,
264956,
319266,
1258473,
},
["Abbandono Incantesimo"] = {
91808,
254127,
279105,
292862,
},
["Uccisore"] = {
91810,
},
["Scudo Fuso"] = {
91815,
91819,
1217811,
1217813,
},
["Cuordirabbia"] = {
91816,
92345,
},
["Completamento Evento Aiuto dal Cielo"] = {
91818,
},
["Corsa contro la Morte"] = {
91821,
92342,
},
["Teletrasporto d'Ombra"] = {
91823,
91854,
},
["Credito Difesa di Nahom"] = {
91824,
},
["Forcecast Defense of Nahom Credit"] = {
91825,
},
["Controllo Completamento"] = {
91826,
104507,
},
["Taglio di Kilram"] = {
91827,
},
["Brivido della Vittoria"] = {
91828,
296757,
1240173,
},
["Puntamento Mira"] = {
91831,
97487,
165008,
},
["Furia Grezza"] = {
91832,
},
["Item - Proc Stacking Activator (5)"] = {
91833,
},
["Creazione Ghoul"] = {
91834,
},
["Furia Forgiata"] = {
91836,
384662,
384663,
},
["Baluardo Putrido"] = {
91837,
},
["Evocazione: Scoria Fusa"] = {
91839,
91841,
91842,
91843,
},
["Grundy si Infuria"] = {
91844,
},
["Life Savings: Quest Complete"] = {
91847,
},
["Trasformazione Senzavolto"] = {
91848,
},
["Presa della Morte"] = {
91849,
155100,
158732,
276079,
323831,
1263756,
1263763,
1263764,
1263766,
},
["Creazione Cubo di Ghiaccio"] = {
91850,
},
["Possesso Bouquet"] = {
91852,
246112,
},
["Indossi una Corona"] = {
91855,
},
["Falce del Disfacimento"] = {
91856,
},
["Generatore Energetico Sovraccarico"] = {
91857,
91858,
},
["Evocazione: Maresciallo Tracciarossa"] = {
91873,
},
["Wedding Fight Phase Aura"] = {
91875,
},
["Evocazione: Valdred Moray"] = {
91876,
},
["Evocazione: Capitano dei Guardaboschi"] = {
91877,
},
["Evocazione: Guardaboschi"] = {
91878,
407380,
407383,
},
["Rocking Out with Lute"] = {
91920,
},
["Neferset Ambush Threat"] = {
91934,
},
["Curvato"] = {
91935,
},
["Lanciafiamme di Frak"] = {
91940,
91943,
},
["Flusso Lanciafiamme 2.0"] = {
91941,
},
["Seleziona Cadavere Scarlatto"] = {
91942,
},
["Smoke From Fire Slow, Large"] = {
91946,
},
["Wedding Celebration Phase Aura"] = {
91949,
},
["Kill Credit and Phase Update"] = {
91955,
},
["Summon Fall of Neferset Camera"] = {
91956,
},
["Bengala di Segnalazione Ping"] = {
91957,
},
["Signal Flare 01 - Current Target"] = {
91958,
},
["Oscuramento dello Zeppelin di Krazzopoli"] = {
91959,
},
["Signal Flare 02 - Current Target"] = {
91960,
},
["Evocazione: Immortale Cadente"] = {
91961,
},
["Teletrasporto: Zeppelin d'Attacco di Krazzopoli"] = {
91962,
},
["Signal Flare 03 - Current Target"] = {
91963,
},
["Forcecast Summon Falling Immortal"] = {
91964,
},
["Ping Fall of Neferset City Camera"] = {
91967,
},
["Forcecast Ping Fall of Neferset City Camera"] = {
91968,
},
["Finché Morte Non Ci Separi"] = {
91969,
},
["Evocazione: Legionari di Ramkahen"] = {
91972,
},
["Forcecast Summon Ramkahen Legionnaires"] = {
91973,
},
["Evocazione: Gran Comandante Kamses"] = {
91974,
},
["Forcecast Summon Kamses"] = {
91975,
},
["Piazzamento Bomba"] = {
91976,
231508,
240502,
240697,
251112,
251174,
251175,
342679,
},
["Schianto Nuziale"] = {
91977,
},
["Agitazione Nuziale"] = {
91979,
},
["Esplosione di Schiaffo"] = {
91980,
},
["Ticker Bomb Invis Removal"] = {
91981,
},
["Teletrasporto: Altariva"] = {
91984,
},
["Creazione Bersaglio dello Scaracchio"] = {
91988,
},
["Istinto Juju"] = {
91991,
},
["Cura Juju"] = {
91992,
},
["Scudo dell'Invocatore"] = {
92001,
},
["Svampito"] = {
92002,
},
["Vapore Turbinoso"] = {
92007,
},
["Vapore Condensato"] = {
92008,
},
["Vapore Ghiacciato"] = {
92011,
},
["Condensazione"] = {
92013,
92017,
92021,
171060,
1300642,
},
["Condensa"] = {
92014,
92016,
92018,
92020,
92029,
92031,
},
["Rimuovi Aura di Condensa"] = {
92015,
92019,
92030,
},
["Ombre Incatenanti"] = {
92023,
},
["Polvere Rimovente"] = {
92026,
},
["Cancel Trap Aura"] = {
92028,
},
["Uccisione Istantanea Altrui"] = {
92032,
223636,
1287274,
},
["Generica Invisibilità Missione 7 (Veicolo)"] = {
92034,
},
["Animus di Vapore"] = {
92038,
},
["Fixate OnHit Passive"] = {
92039,
92040,
92041,
},
["Potenza del Focus"] = {
92045,
},
["Missione Individua Invisibilità 11"] = {
92046,
},
["Ombroconduttore"] = {
92051,
92053,
},
["Alfiere della Rovina"] = {
92052,
92087,
144201,
},
["Equipaggiamento Rilevato!"] = {
92055,
},
["Evocazione: Camera Evento Cenarius"] = {
92064,
},
["Chiave Finale"] = {
92069,
92091,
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
150233,
226990,
},
["Sveltezza"] = {
92071,
116710,
170965,
},
["Nucleo Gravitazionale"] = {
92075,
92076,
},
["Evento Completamento Plotone d'Esecuzione"] = {
92082,
},
["Gas della Piaga"] = {
92084,
262252,
279769,
279776,
},
["Grazia"] = {
92085,
92089,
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
["Lifebinder Foci - Off"] = {
92092,
},
["Occhio della Vendetta"] = {
92094,
92096,
},
["Item - Proc Agility On Crit"] = {
92095,
92097,
},
["Velocità di Pensiero"] = {
92098,
92099,
},
["Mistura Nociva"] = {
92100,
260684,
315807,
},
["Fiume della Morte"] = {
92104,
},
["Carneficina Sconsiderata"] = {
92108,
},
["Lifebinder Foci - Red"] = {
92109,
},
["Conduttore di Nefarius Collegato"] = {
92110,
},
["Random Aggro (Taunt)"] = {
92111,
92112,
},
["Elisir dell'Incubo"] = {
92113,
},
["Oggetto - Proc Potenza d'Attacco Aumentato"] = {
92114,
},
["Lifebinder Foci - Twilight"] = {
92115,
},
["Aura Oscuramento di Vanessa"] = {
92120,
},
["Enigma"] = {
92123,
219247,
219335,
1224854,
},
["Piano Nefasto"] = {
92124,
92349,
},
["Evocazione: Ysera"] = {
92130,
99881,
189243,
189792,
189795,
189994,
},
["Preparazione Cerchio della Vita"] = {
92132,
},
["Evocazione: Jarod"] = {
92133,
184520,
187210,
},
["Evocazione: Presenza di Cenarius"] = {
92136,
},
["Evocazione: Goldrinn"] = {
92138,
294691,
},
["Bastone di Ammunae"] = {
92139,
},
["Evocazione: Aviana"] = {
92140,
},
["Evocazione: Draghi del Crepuscolo"] = {
92142,
},
["Quality Construction: Oil Leak"] = {
92143,
},
["Fendente Bruciante"] = {
92144,
183268,
1249338,
},
["Pendente dello Sciame di Scarabei"] = {
92145,
},
["Sciame di Scarabei"] = {
92146,
94037,
94038,
138036,
138061,
313746,
366302,
366303,
454818,
460034,
460047,
460048,
460050,
},
["Trasformazione Umanoide Alexstrasza"] = {
92147,
},
["Scettro di Azj'aqir"] = {
92148,
},
["Mole Machine Anim"] = {
92149,
},
["Evento Cenarius Principale"] = {
92151,
},
["Previsione Evento Cenarius Principale"] = {
92152,
},
["Insetto da Guerra Qiraji Ultramarino"] = {
92155,
},
["Cancella Fase - Specifico per Zona 02"] = {
92156,
},
["Creazione Bomba Zucca"] = {
92157,
},
["Rigenera Tutto il Mana"] = {
92158,
},
["Esplosione della Zucca"] = {
92159,
},
["Cavalca Trivella di Pip"] = {
92160,
92161,
92247,
},
["Preparazione Mentale"] = {
92162,
},
["Scimitarra dello Scirocco"] = {
92163,
},
["Item - Proc Mastery Rating"] = {
92164,
95878,
144204,
},
["Guscio Rinforzato"] = {
92166,
128406,
129787,
144203,
210282,
240315,
256069,
265169,
330500,
366202,
389258,
389271,
423323,
1232738,
},
["Save Current HP"] = {
92167,
},
["Anello dell'Imperatore Bambino"] = {
92168,
},
["Fiamme dell'Incubo"] = {
92169,
92171,
},
["Set Saved HP"] = {
92170,
},
["Grande Fermezza"] = {
92172,
},
["Adattamento Carcinizzato"] = {
92174,
92175,
},
["Trasformazione Umanoide Calen"] = {
92178,
},
["Placcatura Vantaggiosa"] = {
92179,
92184,
92185,
},
["Item - Proc Armor"] = {
92180,
126237,
126534,
},
["Applica Zona Invisibilità Missione 25"] = {
92181,
},
["Rivela: Zona Invisibilità Missione 25"] = {
92183,
},
["Fantastica Fermezza"] = {
92186,
92187,
1256126,
},
["Maestro di Spade"] = {
92199,
92200,
133969,
202628,
202631,
202633,
},
["Forza Viaggio verso Roccianera"] = {
92204,
},
["Duellante"] = {
92205,
92207,
92208,
141153,
141751,
},
["Item - Proc Dodge"] = {
92209,
},
["Puntamento Stalattite Ghiacciata"] = {
92210,
},
["Ricordo d'Invincibilità"] = {
92213,
92357,
},
["Immagine d'Immortalità"] = {
92222,
},
["Creazione Aberrazione"] = {
92228,
224813,
},
["Cosmetic - Yellow Arrow (Mod Aura Vision 1)"] = {
92230,
},
["Destriero Spettrale"] = {
92231,
},
["Spostamento Tettonico"] = {
92233,
},
["Item - Proc Dodge Below 35%"] = {
92234,
},
["Torsione del Verme"] = {
92235,
92355,
},
["Item - Proc Mastery Below 35%"] = {
92236,
92356,
},
["Evocazione: Aura di Tarindrella"] = {
92237,
},
["Evocazione: Tarindrella"] = {
92238,
99021,
},
["Aura del Guardiano di Tarindrella"] = {
92239,
},
["Nastro Esplosivo"] = {
92245,
},
["Richiamo della Vita"] = {
92249,
253522,
383133,
383135,
},
["Tempesta di Cristallo"] = {
92251,
92265,
92300,
92301,
92305,
92306,
197798,
},
["Forza 90"] = {
92252,
},
["Forza 70"] = {
92253,
},
["Resilienza PvP Migliorata 400"] = {
92254,
},
["Intelletto 90"] = {
92255,
92260,
},
["Intelletto 70"] = {
92256,
92261,
},
["Agility 90"] = {
92257,
},
["Agiilty 70"] = {
92258,
},
["Casco da Immersione Milleusi di Pip"] = {
92263,
},
["Item - Collecting Mana"] = {
92272,
},
["Kill Credit"] = {
92273,
92274,
92312,
92327,
92344,
92611,
93062,
118567,
125462,
142678,
151734,
151840,
151843,
153416,
153806,
153983,
153984,
153988,
153989,
154332,
154371,
155384,
155820,
156146,
156223,
156285,
156517,
156534,
156544,
156630,
156672,
156684,
156701,
156702,
156762,
156836,
156851,
156903,
157468,
157469,
157470,
157471,
157934,
158610,
159732,
160075,
161430,
161431,
162528,
162885,
162886,
162990,
165211,
165238,
167803,
169852,
170979,
176096,
177209,
177210,
177274,
177717,
177718,
180316,
181016,
181256,
181385,
183970,
185154,
185427,
185711,
186259,
186261,
186485,
188445,
188662,
188731,
189528,
189529,
189530,
191680,
197329,
197423,
198244,
198514,
198548,
199643,
199679,
202320,
202322,
202412,
202525,
202529,
202684,
203758,
204252,
204327,
205512,
206723,
207800,
207893,
209825,
209918,
210017,
210019,
210020,
210520,
211567,
211635,
212771,
216244,
216406,
216535,
220483,
224658,
227454,
227853,
227855,
228175,
228357,
228873,
228885,
228897,
229085,
229113,
229484,
229551,
229648,
229825,
229972,
229973,
230365,
230380,
230675,
230863,
230864,
230865,
230972,
231247,
231373,
231800,
231906,
232615,
232779,
232888,
233082,
233083,
233084,
233085,
233086,
233088,
233121,
233123,
233156,
233330,
233456,
233483,
234088,
234198,
234215,
234218,
234306,
234520,
234614,
239394,
239488,
240221,
240233,
240240,
240601,
241218,
241230,
241279,
241336,
242120,
242158,
242986,
243063,
243334,
243344,
243370,
243371,
243381,
243636,
243684,
244023,
244077,
244175,
244178,
244179,
244308,
244391,
244500,
244516,
244999,
245007,
245431,
245720,
245823,
245838,
245945,
245989,
245999,
246000,
246113,
246221,
247001,
247276,
247516,
248137,
248153,
248159,
248620,
248629,
248644,
248954,
249809,
249914,
249975,
250748,
250749,
250750,
250835,
250836,
251072,
251138,
251157,
251158,
251198,
251277,
251299,
251442,
251443,
252371,
252579,
252593,
252931,
252933,
253043,
253075,
253195,
253311,
253641,
253758,
253848,
253957,
254005,
254006,
254007,
254102,
254546,
254547,
254548,
254549,
254550,
254836,
254983,
256110,
256114,
256115,
256117,
256118,
256147,
256307,
256559,
256603,
258664,
258809,
261205,
261822,
261979,
262597,
262680,
262871,
262881,
263145,
265185,
265186,
265715,
265959,
266028,
266076,
267079,
267370,
267371,
267372,
267839,
268676,
268677,
268678,
268679,
268680,
268681,
268682,
268683,
268684,
268890,
268891,
268892,
269122,
269647,
269952,
271252,
272132,
272170,
272628,
273314,
273572,
273791,
274617,
275608,
276937,
277202,
277380,
278651,
278835,
278836,
279299,
280533,
280534,
280777,
280794,
280808,
280960,
281134,
281873,
282666,
283515,
283817,
283913,
283948,
283950,
283951,
283969,
284153,
284154,
284191,
284220,
285741,
285770,
285844,
286189,
287040,
287041,
287454,
287781,
288352,
288358,
288811,
289476,
290189,
290684,
290773,
290831,
290847,
291319,
291493,
291567,
292584,
292816,
293971,
294041,
296371,
296622,
296664,
297246,
298059,
298706,
298994,
299236,
299282,
299444,
299620,
299695,
299701,
299930,
299931,
300097,
300099,
300114,
300202,
300622,
301194,
301195,
301936,
302374,
302446,
303869,
303889,
304684,
304864,
304903,
304973,
305021,
305686,
305706,
305744,
305762,
305765,
305823,
305855,
305856,
305890,
306298,
306400,
306935,
306976,
307203,
307304,
309037,
309557,
309782,
310114,
311039,
311970,
311973,
312015,
314808,
315046,
315211,
315853,
315854,
315868,
315903,
315969,
316015,
316017,
316699,
316962,
316963,
316965,
316966,
316967,
317148,
317193,
317194,
317682,
317835,
317836,
317942,
317981,
319099,
319185,
319194,
319599,
320023,
320157,
322060,
323046,
325459,
325634,
325636,
326277,
326279,
326280,
326560,
326582,
326665,
326666,
326742,
326743,
327151,
327695,
327841,
329735,
330088,
330090,
330091,
330851,
331593,
331595,
331596,
331597,
331797,
331853,
331854,
331855,
331856,
333017,
335490,
335678,
336520,
336596,
336597,
338445,
339823,
340009,
340065,
340066,
342089,
342090,
342091,
342092,
342095,
342096,
342097,
342098,
342115,
342164,
342295,
343767,
343930,
343951,
343989,
343990,
344040,
344054,
344056,
344082,
344083,
344084,
344086,
344102,
344103,
344104,
344106,
344152,
344173,
344175,
344176,
344184,
344185,
344186,
344188,
344189,
344190,
344191,
344192,
344193,
344194,
344195,
344196,
344197,
344198,
344199,
344200,
344534,
344539,
344540,
344541,
344542,
344547,
344554,
344573,
344891,
345205,
345206,
345216,
345435,
345437,
345584,
345585,
345586,
345588,
345590,
345591,
345592,
345593,
345677,
345679,
345712,
345728,
345738,
345761,
345868,
345878,
345879,
345880,
345881,
345882,
345884,
345900,
345973,
346124,
346362,
346372,
346373,
347365,
347558,
347567,
347568,
347570,
347571,
347584,
347627,
348280,
348491,
350545,
351984,
352189,
352738,
353542,
354415,
355177,
355188,
355803,
355808,
355817,
357679,
358737,
359007,
359440,
360564,
360773,
360974,
361507,
361534,
361537,
361578,
361617,
361619,
363005,
364457,
364597,
364598,
364600,
364601,
365906,
365917,
369381,
369383,
369825,
369867,
370334,
370809,
372346,
372507,
372673,
372678,
372709,
372732,
372744,
372804,
373653,
373654,
376307,
376309,
377134,
377769,
377975,
384166,
387271,
387345,
387351,
387353,
392816,
395611,
396618,
396725,
397369,
397533,
398262,
398920,
398921,
404143,
405456,
407093,
414290,
414294,
420802,
421525,
426338,
428380,
431604,
433217,
438574,
438575,
447067,
447081,
447110,
456372,
456373,
456374,
456375,
456376,
456377,
456378,
456380,
456381,
456383,
456384,
456385,
456386,
456387,
456388,
1214460,
1214462,
1214925,
1219013,
1219360,
1224907,
1225345,
1225767,
1227170,
1227609,
1228054,
1232985,
1233378,
1237706,
1240873,
1240880,
1241265,
1245684,
1245686,
1245703,
1249396,
1249485,
1249617,
1250310,
1259238,
1260043,
1267119,
1270270,
1280063,
1280922,
1285209,
1285212,
1287692,
1293378,
1295153,
},
["Evidenzia Sputazia"] = {
92276,
},
["Assalti di Seril"] = {
92280,
},
["Evocazione: Statua Inseguitrice"] = {
92281,
},
["Quest Bang"] = {
92282,
96766,
134265,
},
["Flag Night Elf Class Skill Tracker Quest"] = {
92298,
},
["Muro di Fuoco di Alamorte"] = {
92304,
},
["Provocazione di Gruppo"] = {
92308,
356469,
},
["Alamorte Appare"] = {
92313,
},
["Adorazione Collegata"] = {
92314,
},
["Pony Gonfiabile d'Emergenza"] = {
92317,
92335,
465122,
465123,
},
["Personaggio Evocazione: Camel Aura"] = {
92323,
},
["Evocazione: Dromedario"] = {
92324,
},
["Evocazione: Coscritto Caduto"] = {
92336,
},
["Evocazione: Grunt Caduto"] = {
92337,
},
["Evocazione: Capitano"] = {
92338,
},
["Ottieni Vite Strangolante"] = {
92339,
},
["Creazione Vite Strangolante Casuale"] = {
92340,
},
["Evocazione: Cenarius"] = {
92347,
194202,
},
["Forcecast Summon Cenarius"] = {
92352,
},
["Forcecast Summon Cyclone"] = {
92354,
},
["Trasformazione Carne"] = {
92365,
226562,
},
["Protezione Alexstrasza"] = {
92367,
},
["Evocazione: Brann"] = {
92368,
268376,
268377,
285073,
},
["Accettazione Il nocciolo della questione"] = {
92369,
},
["Orco Che Trasporta una Cassa dell'Orda"] = {
92372,
},
["Raggio della Vita"] = {
92374,
},
["Effetto Ciclone"] = {
92377,
},
["Usa Veicolo di Magma"] = {
92378,
92379,
},
["+5k Custodi di Baradin"] = {
92385,
},
["-5k Baradin's Wardens"] = {
92386,
},
["Cura Ivveron"] = {
92388,
},
["Paggio di Gilda"] = {
92395,
92396,
},
["Alfiere di Gilda"] = {
92397,
92398,
},
["Detonazione della Vita"] = {
92402,
394139,
394144,
},
["Cosmetic - Loot Sparkles (3.00)"] = {
92406,
},
["Teletrasporto per la Natura di Tarindrella"] = {
92420,
},
["Magma Fuso"] = {
92424,
92425,
},
["Ottieni Semi di Gelonia"] = {
92434,
},
["Creazione Sacco Casuale di Gelonia"] = {
92435,
},
["Lancio in Posizione Trappola di Magma"] = {
92438,
},
["Semina della Gelonia"] = {
92440,
},
["Esplosione di Gelonia"] = {
92441,
},
["Cenarius Entrance Dummy"] = {
92444,
},
["Previsione Lancio Trappola di Magma"] = {
92489,
},
["Attivatore Impulso Risonante"] = {
92519,
},
["Trasformazione di Ysera"] = {
92540,
374106,
374110,
374113,
374114,
},
["Bomba Risonante"] = {
92553,
92557,
},
["Lentezza dell'Incubo"] = {
92559,
},
["Aura dell'Incubo"] = {
92563,
92565,
92566,
92567,
92568,
212515,
212521,
},
["Avvelenato"] = {
92564,
157564,
167407,
215302,
244526,
246086,
252936,
254137,
255317,
264783,
336564,
403252,
408072,
410714,
429926,
433700,
439903,
440299,
440327,
440330,
446849,
446852,
455209,
465605,
1218002,
1243452,
1266711,
1310360,
},
["Cancel Iverron Mod Aura Vision"] = {
92570,
},
["Evocazione: Morso della Natura"] = {
92573,
},
["Cannon Dead Fire State"] = {
92574,
},
["Missione - Spezza Ghiacciolo"] = {
92577,
},
["Portale per Andorhal"] = {
92580,
92581,
},
["Evocazione: Tortolla"] = {
92582,
},
["Annulla Aura dell'Incubo"] = {
92583,
},
["Annulla Aura dell'Incubo (Glubtok)"] = {
92584,
},
["Annulla Aura dell'Incubo (Helix)"] = {
92585,
},
["Annulla Aura dell'Incubo (Meccanico)"] = {
92586,
},
["Annulla Aura dell'Incubo (Ghignotruce)"] = {
92587,
},
["Evocazione: Portale per Andorhal"] = {
92590,
92591,
},
["Forcecast Summon Tortolla"] = {
92592,
},
["Gigantic Splash"] = {
92593,
},
["Clear All Status Ailments"] = {
92594,
105560,
},
["Ricomincia"] = {
92595,
243865,
},
["Mana Riconquistato"] = {
92596,
},
["Minaccia Risonante"] = {
92599,
},
["Fine dell'Incubo"] = {
92603,
},
["Adrenalina"] = {
92604,
93822,
97238,
185997,
235667,
262200,
},
["Creazione Abominio"] = {
92606,
},
["Distruzione Scudo"] = {
92607,
138903,
202312,
},
["Annulla Elisir dell'Incubo"] = {
92609,
},
["Calderone da Battaglia"] = {
92612,
92635,
92643,
92645,
92649,
},
["Evocazione: Scagnozzo"] = {
92616,
},
["Evocazione: Mago del Sangue"] = {
92617,
},
["Evocazione: Guardia dell'Ombra"] = {
92618,
},
["Retrosfregio"] = {
92619,
159796,
206867,
},
["Puntamento Retrosfregio"] = {
92620,
},
["Dardo di Fuoco del Crepuscolo"] = {
92621,
},
["Lame Letali"] = {
92622,
},
["Life Savings: Last Chance Yacht Boarding Mortar - Cover"] = {
92629,
},
["Mortaio d'Imbarco del Panfilo dell'Ultima Speranza"] = {
92633,
},
["Gran Calderone da Battaglia"] = {
92652,
92654,
92688,
92712,
},
["Personaggio Evocazione: Gyrocopter Aura"] = {
92675,
93052,
},
["Ripugnanza"] = {
92677,
337357,
},
["Tonico da Battaglia"] = {
92679,
},
["Seccatura!"] = {
92685,
},
["Full Ride Credit"] = {
92686,
},
["Sfogo Arrabbiato"] = {
92700,
},
["Everything But the Kitchen Sink: Storm Hammer Toss"] = {
92705,
},
["Evocazione: Portale Imp"] = {
92707,
},
["Evocazione: Missile Imp"] = {
92708,
92709,
},
["Sky Mine Visual"] = {
92710,
},
["Accelerazione Dispersiva"] = {
92711,
},
["Ombra Infusa"] = {
92716,
92749,
},
["Tentacolo Uno"] = {
92718,
},
["Tentacolo Due"] = {
92719,
},
["Fango Vile"] = {
92720,
92724,
92732,
92737,
92741,
},
["Lancio Attrezzatura"] = {
92733,
92742,
92743,
92744,
92745,
},
["Attrezzatura Esplosiva"] = {
92734,
},
["Creazione Custode Acquaferma"] = {
92767,
},
["Piazzamento Bomba di Ricket"] = {
92786,
},
["Esplosione della Formazione di Cristalli"] = {
92789,
},
["Evocazione: Cristallo d'Alabastro"] = {
92791,
},
["Nebbia d'Ombra"] = {
92792,
102054,
126433,
126443,
137973,
195741,
288812,
336556,
},
["Cannone di Krazz"] = {
92793,
},
["Scambio d'Anima"] = {
92795,
312084,
312087,
312088,
347655,
386951,
399680,
},
["Maestria di Rilevamento"] = {
92806,
92807,
92808,
92809,
92810,
92811,
92812,
},
["Aura di Scossa"] = {
92813,
},
["Dardo della Scossa"] = {
92814,
},
["Creazione Batteria"] = {
92816,
},
["Evocazione: Cristallo di Celestite"] = {
92817,
},
["Evocazione: Cristallo di Ametista"] = {
92818,
},
["Evocazione: Cristallo Granato"] = {
92819,
},
["Suono Ticchettio Bomba"] = {
92825,
},
["Consumo di Bottiglia Nera"] = {
92828,
},
["Lancio Bottiglia Nera"] = {
92831,
92837,
},
["Invisibilità Missione 23"] = {
92836,
},
["Everything But the Kitchen Sink: NPC Fire Stuff - Food Container"] = {
92845,
},
["Everything But the Kitchen Sink: NPC Fire Stuff - Fuelcell"] = {
92846,
},
["Everything But the Kitchen Sink: NPC Fire Stuff - Kaja'Cola Can"] = {
92847,
},
["Everything But the Kitchen Sink: NPC Fire Stuff - Pool Pony"] = {
92848,
},
["Everything But the Kitchen Sink: NPC Fire Stuff - Tire"] = {
92849,
},
["Radiazioni del Crepuscolo"] = {
92851,
92852,
},
["Spia"] = {
92857,
1262722,
},
["Piazzamento Obelisco"] = {
92862,
93023,
93024,
93030,
},
["Obelisco"] = {
92871,
1252098,
1252633,
},
["Amore Cattivo"] = {
92895,
},
["Crazy Goggles"] = {
92906,
},
["Ping Brann"] = {
92911,
},
["Denso di Melma"] = {
92917,
},
["Colpo Finale"] = {
92918,
318102,
409931,
},
["Evocazione: Avanguardia Vermiglia"] = {
92932,
},
["Fendente Feroce"] = {
92933,
152043,
169783,
253079,
306694,
306695,
306697,
473640,
1217524,
1232216,
},
["Pugno Feroce"] = {
92935,
},
["Pebble Escort Credit"] = {
92936,
},
["Callosità"] = {
92937,
},
["Stoccata Perforante"] = {
92945,
},
["Mutageno"] = {
92964,
93049,
176469,
176504,
178095,
178109,
},
["Ping Brann 02"] = {
92992,
},
["Attivatore Salute"] = {
93006,
},
["Fenditura del Crepuscolo"] = {
93010,
93017,
1251033,
1251034,
1251082,
1253649,
1253652,
1253726,
1254427,
1254428,
1272387,
1272395,
1272406,
1272413,
1272421,
1272424,
},
["Scoppio Fendente"] = {
93019,
329256,
329458,
329459,
335013,
},
["Lightning Impact State"] = {
93021,
},
["Piazzamento Obelischi"] = {
93025,
},
["Evento di Completamento Sale della Creazione"] = {
93026,
},
["Teletrasporto Personaggi"] = {
93027,
187031,
239316,
239317,
248859,
248860,
306216,
306219,
320320,
320321,
},
["Evocazione: Avvistatore del Crepuscolo"] = {
93029,
93034,
93035,
},
["Dardo Fendente del Crepuscolo"] = {
93044,
},
["Miasma della Disperazione"] = {
93045,
},
["Fiato della Piaga"] = {
93050,
287537,
288482,
315077,
315081,
},
["Realtà Mutevole"] = {
93055,
},
["Turn into Invisible Camera"] = {
93066,
},
["Get Our Boys Back Dummy"] = {
93072,
},
["Acque di Elune"] = {
93073,
},
["Vigore del terrigeno"] = {
93074,
},
["Sussurro del Djinn"] = {
93075,
},
["Segreti dei Tol'vir"] = {
93076,
},
["La Mappa degli Architetti"] = {
93077,
},
["Vendetta dei Granmartello"] = {
93078,
},
["Piano d'emergenza dei Ferroscuro"] = {
93080,
},
["Launch Quest Aura"] = {
93081,
93216,
97328,
111623,
281530,
281531,
285139,
349791,
},
["Depotenziamento"] = {
93082,
443223,
443224,
443225,
443226,
445892,
},
["Cappello da Pirata di Burgy Cuornero"] = {
93083,
},
["Tunnel per Forgiascura"] = {
93084,
93087,
},
["Tunnel per le Residenze"] = {
93085,
93088,
},
["Tunnel all'Entrata"] = {
93086,
93089,
},
["Legato a una Sedia"] = {
93090,
},
["Copricapo Elegante di Burgy Cuornero"] = {
93095,
},
["Vita Rinnovata"] = {
93097,
345497,
},
["Ottieni Fertilizzante"] = {
93100,
},
["Fertilizzante"] = {
93101,
328965,
434586,
},
["Creazione Fertilizzante"] = {
93102,
},
["Muscoli Juju"] = {
93150,
},
["Furia Juju"] = {
93157,
},
["Congelamento Juju"] = {
93164,
},
["Documenti del Crepuscolo"] = {
93167,
},
["Cosmetic - Stun Permanent (Freeze Anim - other)"] = {
93199,
110550,
},
["Abbraccio della Luce"] = {
93215,
95216,
186934,
239646,
247237,
253111,
253216,
412791,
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
["Mulinamento"] = {
93224,
93225,
},
["Soffio Morente"] = {
93229,
270723,
277944,
},
["Testa con Secchio"] = {
93230,
},
["Impatto Calcio"] = {
93235,
},
["Dormus Hold Camels Anim"] = {
93237,
},
["Interiora Fuoriuscenti"] = {
93244,
},
["Corno del Traditore"] = {
93248,
},
["Frantumazione del Dromedario"] = {
93249,
93252,
},
["Creazione Obelisco"] = {
93253,
},
["Completion Event - Alliance"] = {
93268,
},
["Rabbia di Dormus"] = {
93269,
},
["Hunter Pet Exotic Marker (DND)"] = {
93273,
},
["Evocazione: Taylor"] = {
93274,
125942,
130522,
150556,
},
["Ping Corvo di Gilneas"] = {
93275,
},
["Protezione di Fuoco"] = {
93276,
},
["Folata Squarciante"] = {
93277,
231382,
},
["Evocazione: Nazgrim"] = {
93300,
102498,
102948,
102954,
105974,
106181,
106192,
106409,
119719,
125717,
130962,
131001,
131468,
131592,
221766,
444252,
454392,
},
["Completamento Evento - Orda"] = {
93302,
},
["Vaporizzazione"] = {
93306,
},
["Fargo Flintlocke Quest Invis A"] = {
93307,
},
["Fargo Flintlocke Quest Invis B"] = {
93308,
},
["Flintlocke in Harbor A (Prelude)"] = {
93309,
},
["Flintlocke in Harbor B (Seaplane)"] = {
93310,
},
["Kit di Rianimazione - Orco Ferito"] = {
93314,
},
["Summon Spiked Tentacle Trigger"] = {
93315,
},
["Evocazione: Tentacolo Aculeato"] = {
93316,
93317,
},
["Evocazione: Aereo Marino di Spezzaselce"] = {
93320,
},
["Evocazione: Trasporto di Uscita del Girocottero"] = {
93323,
},
["Cosmetic - Stand Variation 1"] = {
93324,
},
["Draco di Arenaria"] = {
93326,
},
["Sepoltura"] = {
93327,
218142,
311069,
},
["Fiala delle Sabbie"] = {
93328,
},
["Ruggito dell'Orso"] = {
93330,
},
["Turbinio di Gelo"] = {
93331,
93340,
},
["Eclissi"] = {
93333,
289862,
289865,
289868,
289871,
434645,
442395,
442495,
463606,
463607,
464258,
1237690,
1237691,
1239669,
1244606,
1244607,
1244861,
1245079,
1251008,
1251013,
1251015,
},
["Manto di Ghiaccio"] = {
93335,
388716,
388717,
388858,
},
["Protezione della Combustione"] = {
93336,
},
["Campione dei Ramkahen"] = {
93337,
},
["Passo Arrogante"] = {
93338,
},
["Campione del Circolo della Terra"] = {
93339,
},
["Campione dei Guardiani di Hyjal"] = {
93341,
},
["Zuni Lvl 1 Trigger Aura"] = {
93342,
},
["Bruciatori di Ricambio"] = {
93346,
},
["Campione di Therazane"] = {
93347,
},
["Rappresaglia Bruciante"] = {
93352,
},
["Open Tesseract Effect"] = {
93361,
},
["Campione del Clan Granmartello"] = {
93368,
},
["Arco del Tesseratto"] = {
93369,
},
["Aura Temporizzata Oscuramento"] = {
93374,
},
["Controllo del Servitore"] = {
93375,
93376,
},
["Perforazione Crepuscolare"] = {
93377,
93378,
93379,
},
["Toccato dal Freddo"] = {
93381,
},
["Teletrasporto: Nuovo Punto d'Inizio delle Alture del Crepuscolo"] = {
93390,
},
["Disattivazione Tesseratto"] = {
93392,
},
["Aereo Marino Schiantato FX"] = {
93393,
},
["Closed Tesseract Effect"] = {
93394,
},
["[DND] Love Heart - Generic"] = {
93397,
389296,
},
["Teletrasportati Via"] = {
93416,
},
["Modello di Virtù"] = {
93417,
93418,
},
["Aggiorna Aure Zona"] = {
93425,
344330,
407339,
},
["Arco di Umbranse"] = {
93427,
},
["Umbranse State"] = {
93429,
},
["Eclipse Visual (Solar)"] = {
93430,
},
["Eclipse Visual (Lunar)"] = {
93431,
},
["Attacco Sotterraneo"] = {
93433,
95711,
95714,
361873,
},
["Calzini Nanici da Infante"] = {
93440,
},
["Collana con Pendente di Elune"] = {
93441,
},
["Scheggia di Legno Pietrificato"] = {
93442,
},
["Strano Verme Vellutato"] = {
93443,
},
["Posate Raffinate degli Scalporosso"] = {
93444,
},
["Ritorno da Haleh"] = {
93445,
},
["Rianima Non Morto"] = {
93446,
},
["Evocazione: Cadavere Resuscitato"] = {
93447,
},
["Given Right Click Instruction"] = {
93450,
},
["Offhand Book Visual"] = {
93451,
},
["Carcass Collection: Create Carcass"] = {
93455,
},
["Risen Dead Transform"] = {
93460,
},
["Piccolo XT di Landro"] = {
93461,
93624,
},
["Cosmetic - Shoot Bow"] = {
93465,
166682,
205562,
433191,
433542,
1241421,
1241423,
1241935,
1250395,
1254963,
1277984,
1303838,
},
["Sospensione della Condanna"] = {
93468,
93706,
96988,
97145,
254222,
},
["Cosmetic - Shoot"] = {
93474,
168050,
},
["Cannone Anti-uomo"] = {
93478,
},
["Inghiottimento"] = {
93489,
},
["Alghe"] = {
93490,
93491,
},
["Cosmetic - Throw Axe"] = {
93496,
},
["Doccia di Bolle"] = {
93497,
93498,
},
["Fiamme Domate"] = {
93499,
93539,
99202,
},
["Fuga Marina"] = {
93502,
93504,
},
["Barile di Eoin"] = {
93503,
},
["Evocazione: Mistura del Gelo"] = {
93505,
},
["Raffica del Pistolero"] = {
93520,
93557,
93558,
93564,
93566,
96343,
96344,
96345,
219848,
219849,
219990,
},
["Visuale Cannone"] = {
93522,
},
["Evocazione: Grifone Impossessato di Moore"] = {
93523,
},
["Demolizione Cremisi"] = {
93524,
},
["Lancio del Cristallo"] = {
93525,
93526,
193128,
219162,
408541,
408542,
408550,
},
["Scossa Sismica Cremisi"] = {
93528,
93529,
},
["Carica di Rubino"] = {
93531,
},
["Tagliasassi"] = {
93540,
},
["Scudo Roccioso"] = {
93541,
},
["Perforazione di Ghiaccio"] = {
93548,
93549,
93552,
},
["Battito del Crepuscolo"] = {
93551,
95362,
456751,
},
["Furia dello Stormo del Crepuscolo"] = {
93554,
},
["Forcecast Cannon Camera"] = {
93555,
},
["Coprispalle di Pietra"] = {
93561,
94965,
},
["Evocazione: Tossina Misteriosa"] = {
93562,
93563,
93695,
},
["Esplosione del Meccanismo"] = {
93569,
},
["Coagulante Tossico"] = {
93572,
93599,
93617,
},
["Catalizzatore Tossico"] = {
93573,
93594,
93607,
93689,
},
["Furia delle Sabbie"] = {
93574,
93575,
93576,
94941,
94946,
},
["Summon Frost Instruction Bunny"] = {
93577,
},
["Sabbie del Tempo"] = {
93578,
93579,
105215,
177570,
225124,
225720,
229333,
229457,
246822,
246874,
373770,
373771,
373921,
374224,
374228,
374334,
374844,
374845,
374847,
395153,
413525,
413566,
414914,
414915,
1247642,
1247667,
1247668,
1247699,
1254697,
},
["Punting Season: Turtled Anim Kit"] = {
93588,
},
["Punting Season: Summon Punted Turtle"] = {
93591,
},
["Dillogeddon"] = {
93592,
93595,
93596,
},
["Posa Tartaruga"] = {
93593,
},
["Pistols Visual Passive"] = {
93597,
},
["Carica Puntuta"] = {
93598,
},
["Arrotolamento"] = {
93600,
},
["Summon Fire Instruction Bunny"] = {
93601,
},
["Summon Shadow Instruction Bunny"] = {
93602,
},
["Summon Arcane Instruction Bunny"] = {
93603,
},
["Calcia Tartaruga"] = {
93604,
},
["Onda d'Urto Massiccia"] = {
93610,
93760,
148810,
148815,
314191,
314193,
340134,
},
["Respiro Nero"] = {
93611,
93612,
94633,
94635,
},
["Sguardo Affascinante"] = {
93620,
94662,
94663,
94664,
94682,
96137,
},
["Draco Chiazzato"] = {
93623,
},
["Proiettili Maledetti"] = {
93629,
},
["Triste Fuoco da Campo"] = {
93636,
},
["Annientatore Kor'kron"] = {
93644,
},
["Passaggio sulla Carovana di Sullah"] = {
93649,
},
["Inno Nuziale"] = {
93653,
93715,
},
["Cura Carne Marcia"] = {
93654,
},
["Coagulazione completa!"] = {
93660,
},
["Completamento Evento Le due tende"] = {
93684,
},
["Assalto Malefico"] = {
93685,
},
["Scudo della Perfidia"] = {
93693,
93722,
196186,
196187,
},
["Generic Quest Invisibility 29 (Vehicle)"] = {
93696,
},
["Evocazione: Mistura Virulenta"] = {
93697,
},
["Evocazione: Ghoul Sanguinari"] = {
93707,
93709,
93714,
93727,
},
["Dolore Devastante"] = {
93720,
100865,
101221,
101257,
101258,
250096,
265148,
273045,
329181,
329183,
335372,
345010,
361689,
365126,
367670,
},
["Proiettile Dilaniante, PNG"] = {
93724,
},
["Proiettile Distruttore, PNG"] = {
93725,
},
["Teletrasporto: Terre Devastate"] = {
93726,
93733,
},
["Urto Pesante"] = {
93738,
214541,
264686,
356099,
375719,
387083,
395936,
412283,
412614,
1231049,
1285498,
},
["Ser Vermino"] = {
93739,
93748,
},
["Carne di Cervo Essiccata"] = {
93741,
},
["Pergamena Runica del Vigore"] = {
93743,
},
["Salto di Ser Vermino"] = {
93746,
},
["Complimenti di Lunk"] = {
93749,
},
["Explosive Sheep State"] = {
93751,
},
["Schianto del Macigno"] = {
93752,
93754,
96834,
107596,
107597,
107629,
148780,
149411,
149420,
176228,
275680,
357697,
},
["Recinto per Pigmei di Sullah"] = {
93753,
},
["Cielartiglio"] = {
93756,
},
["Forma dell'Arcangelo Oscuro"] = {
93757,
93766,
},
["Barda Dromedario"] = {
93759,
},
["Pugno di Cho'gall"] = {
93764,
},
["Esca per Iene"] = {
93770,
},
["Equalizzazione Punto di Vista"] = {
93773,
},
["Invocazione del Gelo"] = {
93780,
93781,
93782,
},
["Evocazione: Boccale Infuso"] = {
93785,
},
["Invocazione dell'Aria"] = {
93786,
93787,
93788,
},
["Invocazione della Terra"] = {
93789,
93790,
93792,
},
["Cuscino"] = {
93791,
},
["Boccale Infuso"] = {
93793,
},
["Idromele Benedetto"] = {
93794,
},
["Campione di Roccavento"] = {
93795,
},
["Invocazione dell'Ombra"] = {
93796,
93797,
93798,
1262236,
1262241,
},
["Suona Tamburi delle Fauci di Drago"] = {
93800,
},
["Suona Corno dei Granmartello"] = {
93801,
},
["Incursione Disarcionante"] = {
93802,
},
["Stone Dragon Dismount Me Ping"] = {
93803,
},
["Stone Drake Dismount Me Ping Aura"] = {
93804,
},
["Campione di Forgiardente"] = {
93805,
},
["Campione di Darnassus"] = {
93806,
},
["Generatore d'Arcobaleno"] = {
93809,
95224,
203534,
219585,
1280276,
},
["Catastrofe"] = {
93810,
93812,
124845,
143491,
143493,
143544,
241611,
356624,
356649,
387897,
419229,
419230,
419231,
419232,
1234556,
1234561,
1235770,
1235771,
1236163,
1236164,
1253769,
1255662,
1255663,
1256667,
1256676,
1258021,
1258039,
1273068,
},
["Campione di Exodar"] = {
93811,
},
["Piccola Fiammola"] = {
93813,
},
["Bollicino"] = {
93815,
168922,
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
["Benedizione di Cho'gall"] = {
93835,
94491,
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
["Spiaccica Funghi"] = {
93839,
},
["Calpesta Funghi"] = {
93840,
},
["Ridi dei Funghi"] = {
93842,
},
["Potenziamento Empio"] = {
93844,
},
["Schernisci Funghi"] = {
93845,
},
["Urla contro Funghi"] = {
93846,
},
["Fuggi dai Funghi"] = {
93847,
},
["Attacca Funghi"] = {
93848,
},
["Salta sui Funghi"] = {
93849,
},
["Esplosione Funghi"] = {
93850,
},
["Schiaccia Funghi"] = {
93851,
},
["Parola di Vergogna"] = {
93852,
},
["Cosmetic - Multicolor Ghost Aura"] = {
93853,
},
["Evocazione: Spirito Worgen"] = {
93857,
1217421,
},
["Evocazione: Spirito di Odo l'Osservatore Cieco"] = {
93858,
93859,
93860,
93864,
1217423,
1217426,
1217442,
1217444,
},
["Update Zone Auras and Phase Shift"] = {
93862,
105318,
108387,
120004,
129394,
193815,
225956,
},
["DGK String Placeholder"] = {
93865,
93866,
93867,
93868,
93869,
93870,
93871,
93872,
93873,
93874,
93875,
93876,
93877,
93878,
93879,
93880,
93881,
93882,
93883,
93884,
93885,
93886,
93887,
93888,
93889,
93890,
93891,
93892,
93893,
93894,
},
["Evocazione: Spirito di Nandos il Signore dei Lupi"] = {
93895,
93896,
93897,
93899,
},
["AODR: Teleport to Morgan's Vigil"] = {
93898,
},
["AODR: Teleport to Flame Crest"] = {
93900,
},
["AODR: Teleport Back Master"] = {
93901,
},
["AODR: Force Teleport Back"] = {
93902,
},
["Dummy Self"] = {
93903,
93904,
93905,
93906,
93907,
93908,
93909,
93910,
93911,
93912,
93913,
93915,
93916,
93917,
93918,
93919,
163887,
182735,
187439,
187686,
277226,
294870,
},
["Spettro Scattante"] = {
93914,
93928,
93930,
},
["Evocazione: Spirito di Unghiaguzza il Macellaio"] = {
93921,
93922,
93923,
93924,
},
["Evocazione: Spirito di Sanguenero"] = {
93925,
93926,
93927,
93929,
1217422,
1217425,
1217440,
1217443,
},
["Fiasca di Guerra"] = {
93935,
},
["Aura Accensione Completata"] = {
93939,
},
["Teleport Player to Harrison"] = {
93943,
},
["Reverse Cast Ride S2 (DEMON CREATOR)"] = {
93945,
101335,
},
["Quill State"] = {
93946,
},
["Ombre Accecanti"] = {
93952,
},
["Velo Maledetto"] = {
93956,
},
["Radice Personale"] = {
93960,
106649,
106741,
106822,
110521,
112080,
149633,
194215,
265650,
281509,
314828,
337501,
342974,
355868,
364535,
400566,
410982,
},
["Ringhio dello Zombi"] = {
93961,
},
["Ringhio del Ghoul"] = {
93962,
},
["Ringhio dell'Abominio"] = {
93963,
},
["Ringhio del Boss"] = {
93965,
},
["Super Ringhio dello Zombi"] = {
93966,
},
["Luce Solare"] = {
93968,
},
["Lawnmower Startup Sound (DND)"] = {
93969,
},
["Sunflower (DND)"] = {
93971,
},
["Singing Sunflower (DND)"] = {
93972,
},
["Evocazione: Schnottz"] = {
93979,
94395,
},
["Summon Menacing Emissary 00"] = {
93980,
},
["Summon Menacing Emissary 01"] = {
93981,
94333,
},
["Inizializza Plotone d'Esecuzione"] = {
93984,
},
["Craniata"] = {
93985,
106839,
142657,
221514,
259478,
292596,
292598,
292599,
314330,
},
["Update Phase DEMON CREATOR"] = {
93997,
},
["Ping Tutti gli Attori"] = {
93999,
97412,
97666,
98155,
102785,
},
["Fumo del Drago"] = {
94004,
},
["Trasformazione del Drago"] = {
94005,
307024,
405237,
},
["Aura di Trasformazione del Drago"] = {
94008,
94094,
},
["Giochino"] = {
94022,
126259,
},
["Evocazione: Veicolo Rotante di Harrison"] = {
94023,
},
["Reverse Cast Ride Seat 1 (CURRENT TARGET)"] = {
94024,
212965,
325860,
},
["Highlight (DND)"] = {
94025,
},
["Beehive State"] = {
94029,
},
["Rocknut Highlight (DND)"] = {
94030,
},
["Evocazione: Veicolo da Respinta di Schnottz"] = {
94031,
},
["Sunflower Highlight (DND)"] = {
94032,
},
["Quest Kill Credit (DND)"] = {
94033,
94035,
94036,
94040,
125192,
125253,
127427,
127428,
127429,
127430,
127431,
127432,
127453,
127472,
140169,
176806,
176814,
176815,
176816,
176817,
176818,
176819,
176820,
},
["Lancio Fucile di Schnottz"] = {
94039,
},
["Vesti di Dama Lala"] = {
94048,
},
["Inizializza Allerta di Sicurezza"] = {
94054,
},
["Player Summon Scene"] = {
94057,
94135,
94196,
94240,
94280,
94543,
94595,
98097,
102838,
},
["Summon Camera Target Bunny"] = {
94059,
94143,
94192,
},
["Evocazione: Sovrintendente"] = {
94060,
},
["Mod Aura Vision, Quest Zone-Specific 02"] = {
94062,
},
["Security Alert Phase Aura"] = {
94063,
},
["Api!"] = {
94064,
189909,
426710,
428753,
441135,
441137,
441185,
442054,
1255243,
},
["Reverse Cast Ride S4 (DEMON CREATOR)"] = {
94065,
98816,
},
["Morty"] = {
94070,
},
["Evocazione: Élite 01"] = {
94071,
},
["Player Summon Scene 02"] = {
94072,
102849,
},
["Ping Myzerian"] = {
94076,
},
["Evocazione: Myzerian"] = {
94080,
94153,
},
["Calma e sangue freddo (Impresa)"] = {
94119,
},
["Sharpbeak Taxi - Jintha'Alor to Camp"] = {
94120,
},
["Hittin Ya (15 Seconds)"] = {
94131,
94132,
243593,
},
["Inizializza Esplosione dell'Obelisco"] = {
94133,
},
["Shoot [TXT - Do not localize]"] = {
94142,
},
["Impresa Fallita"] = {
94148,
278726,
1306394,
},
["Summon Twilight Fiend Summon"] = {
94149,
},
["Summon Twilight Fiend Periodic Trigger"] = {
94150,
},
["Camera Shake - Demon Creator"] = {
94157,
},
["Campione del Clan Fauci di Drago"] = {
94158,
},
["Tonico dell'Acqua Fluente"] = {
94160,
94162,
},
["Annulla Messaggero del Giorno del Giudizio"] = {
94161,
},
["Creazione Fuoco Elementale per l'Anima"] = {
94163,
},
["Creazione Cosa significa Fine..."] = {
94164,
},
["Creazione Trovare Sicurezza e Conforto..."] = {
94166,
},
["Force Cast Create Elemental Fire for the Soul"] = {
94167,
},
["Force Cast Create What Does the End..."] = {
94168,
},
["Force Cast Create Finding Security and Comfort..."] = {
94169,
},
["Afferra Neptulon"] = {
94170,
94171,
},
["Explosion (Fire) (Enormous)"] = {
94174,
},
["Summon Explosion Bunny 07"] = {
94178,
},
["Summon Explosion Bunny 08"] = {
94179,
},
["Summon Explosion Bunny 09"] = {
94180,
},
["Summon Explosion Bunny 10"] = {
94181,
},
["Summon Explosion Bunny 11"] = {
94182,
},
["Quest Invisibility Detection 23 SPECIAL"] = {
94184,
},
["Cancel See Invis 23"] = {
94185,
},
["Teletrasporto: Arthas"] = {
94187,
},
["Inizializza Ancora Schnottz"] = {
94188,
},
["Oscuramento di Terra di Krazzopoli"] = {
94191,
},
["Summon Zeppelin Camera Bunny"] = {
94193,
},
["Evocazione: Zeppelin da Rappresaglia"] = {
94194,
},
["Aura Timer dello Zeppelin da Rappresaglia"] = {
94195,
},
["Zeppelin Visual Aura"] = {
94197,
},
["Evocazione: Lupo Spettrale"] = {
94199,
159533,
310855,
310868,
},
["Player Summon Scene 01"] = {
94202,
},
["Aerie Determination"] = {
94203,
},
["Lunge Animation [INTERNAL ONLY]"] = {
94204,
},
["Attack Animation [INTERNAL ONLY][Loud]"] = {
94205,
},
["Twilight Skies: Engine Startup Sound"] = {
94206,
},
["Emote State: Fall"] = {
94208,
},
["Twilight Skies: Engine Loop Sound"] = {
94209,
},
["Twilight Skies: Engine Loop Sound - Zep 2"] = {
94212,
},
["Twilight Skies: Engine Loop Sound - Zep 3"] = {
94213,
},
["Cancel Wedding Auras"] = {
94216,
},
["Twilight Skies: Main Squadron Loop Sound"] = {
94217,
},
["Zaino Lanciafiamme di P.E. Parancus"] = {
94218,
},
["Twilight Skies: Main Squadron Veer Away Sound"] = {
94219,
},
["Twilight Skies: Left Squadron Loop Sound"] = {
94220,
},
["Twilight Skies: Right Squadron Loop Sound"] = {
94221,
},
["Generica Invisibilità Missione 26"] = {
94222,
},
["Generica Invisibilità Missione 25"] = {
94223,
},
["Generica Invisibilità Missione 24"] = {
94224,
},
["Twilight Skies: Zep Ambient Loop Sound"] = {
94225,
},
["Individua Invisibilità Missione 26"] = {
94226,
},
["Individua Invisibilità Missione 27"] = {
94227,
123317,
},
["Individua Invisibilità Missione 28"] = {
94228,
},
["See Calen at Circle of Life [INTERNAL ONLY]"] = {
94231,
},
["Summon Calen [INTERNAL ONLY]"] = {
94232,
94327,
95196,
},
["Summon Possessed Firebeard Gryphon, Boss Exit"] = {
94234,
},
["Forcecast Servias Windterror Exit"] = {
94235,
},
["Sentinel's Game: Bunny Beam"] = {
94236,
},
["Inizializza Fallo a Mano"] = {
94237,
},
["Emote Martello della Tempesta Caricato"] = {
94241,
},
["Summon Camera Target"] = {
94242,
101900,
108992,
109917,
},
["Summon Funeral Event Camera [INTERNAL]"] = {
94244,
},
["Gilneas Funeral Custom Ride [INTERNAL]"] = {
94245,
},
["Summon Genn [INTERNAL]"] = {
94246,
},
["Forcecast Summon Genn [INTERNAL]"] = {
94247,
},
["Individua Invisibilità 25"] = {
94248,
97039,
97041,
109242,
109249,
},
["Gilneas Funeral Camera Channel - LAB [INTERNAL]"] = {
94251,
},
["Summon Crowley [INTERNAL]"] = {
94252,
},
["Forcecast Summon Crowley [INTERNAL]"] = {
94253,
},
["Summon Lorna [INTERNAL]"] = {
94254,
},
["Forcecast Summon Lorna [INTERNAL]"] = {
94255,
},
["Summon Clone [INTERNAL]"] = {
94256,
},
["Forcecast Summon Clone [INTERNAL]"] = {
94257,
},
["Piccola Minaccia per gli Aggressori"] = {
94258,
},
["Funeral Exit Spell [INTERNAL]"] = {
94260,
},
["Evocazione: Sun's Radiance [INTERNAL]"] = {
94261,
},
["Summon Cinematic Fight [INTERNAL ONLY]"] = {
94263,
},
["Stato dell'Altare delle Ombre"] = {
94265,
},
["Aura Guardiana Pinnainfame"] = {
94266,
},
["Inizializza Tempio di Uldum"] = {
94267,
},
["Twilight Skies: Engine Out-of-Control Start Sound"] = {
94268,
},
["Stato dell'Altare dell'Aria"] = {
94269,
},
["Stato dell'Altare delle Fiamme"] = {
94271,
},
["Stato dell'Altare del Gelo"] = {
94272,
},
["Twilight Skies: Explosion Sound"] = {
94274,
},
["Stato dell'Altare della Terra"] = {
94275,
},
["Twilight Skies: Engine Out-of-Control Loop Sound"] = {
94277,
},
["Twilight Skies: Klaxon Loop Sound"] = {
94278,
},
["Teletrasporto Visuale 01"] = {
94279,
},
["Teletrasporto Visuale 02"] = {
94287,
},
["Protettore degli Innocenti"] = {
94289,
},
["Twilight Skies: Dragon Attack Sound"] = {
94290,
},
["Attore Teletrasporto"] = {
94291,
},
["Twilight Skies: Deathwing Aggro Sound"] = {
94292,
},
["Forma Alterata"] = {
94293,
97709,
},
["Summon Camera Target Bunny [INTERNAL ONLY]"] = {
94295,
},
["Frost Port"] = {
94296,
},
["Air Port"] = {
94298,
},
["Fire Port"] = {
94299,
},
["Earth Port"] = {
94300,
},
["Teleport to Cutscene [INTERNAL ONLY]"] = {
94301,
},
["Vedi Sarcofago e Schnottz"] = {
94304,
},
["Absorb Essence <DND>"] = {
94306,
95792,
},
["Twilight Skies: Dragon Attacks Zeppelin Sound"] = {
94308,
},
["Twilight Skies: Dragon Attacks Zeppelin Breath Sound"] = {
94309,
},
["Golden Orb Visual"] = {
94316,
},
["Creazione Slitherblade Charm"] = {
94325,
},
["Creazione Slitherblade Trident"] = {
94326,
},
["Coffer Sparkle, Large"] = {
94329,
},
["Scintilla della Cassa"] = {
94330,
},
["Evocazione: Palloncino Schnottz"] = {
94332,
},
["Summon Menacing Emissary 02"] = {
94334,
},
["Deathwing Aflame [INTERNAL ONLY]"] = {
94341,
},
["Summon Alexstrasza [INTERNAL ONLY]"] = {
94344,
95195,
},
["Forcecast Phase Shift 2: Intro Cave, Self"] = {
94346,
},
["Cancel Spirit Vision, Self"] = {
94347,
},
["Mirror Image Aura [INTERNAL ONLY]"] = {
94348,
},
["Summon Drake Double [INTERNAL ONLY]"] = {
94350,
},
["Summon Player Stunt Double [INTERNAL ONLY]"] = {
94351,
95198,
},
["Summon Brann Bunny"] = {
94352,
},
["Utilizzo Veicolo- Missione Barca di Wellson"] = {
94354,
},
["Creature Sparkles (Bigger)"] = {
94357,
},
["Trogg Kill Credit"] = {
94359,
},
["Uccisione Servitore del Crepuscolo"] = {
94360,
},
["Forcecast Trogg Kill Credit"] = {
94361,
},
["Summon Alexstrasza Voice Bubble [INTERNAL ONLY]"] = {
94362,
},
["Summon Cofffer Bunny"] = {
94363,
},
["Forcecast Twilight Minion Kill Credit"] = {
94364,
},
["<INTERNAL>Unlimited Potential: Cage"] = {
94365,
},
["<INTERNAL>Unlimited Potential: Boss Whisper to Tap List"] = {
94367,
},
["Banish State Large Yellow"] = {
94368,
},
["Raggio dell'Arca della Speranza"] = {
94392,
},
["Fade to Black - DGK [INTERNAL ONLY]"] = {
94394,
},
["<INTERNAL>Put it On: Reverse Cast Ride"] = {
94397,
},
["Creatore Evocazione: Schnottz"] = {
94398,
},
["Evocazione: Draenei"] = {
94400,
},
["<INTERNAL>Skullcrusher the Mountain: Reverse Cast Ride"] = {
94422,
},
["Banish State Small Yellow"] = {
94424,
94602,
},
["<INTERNAL>Skullcrusher the Mountain: Fade to Black"] = {
94425,
},
["Fine Raggio della Cassa"] = {
94426,
},
["Incatena Dromedario"] = {
94428,
},
["Wild Camel Master Script"] = {
94429,
},
["Dromedario Selvaggio Catturato"] = {
94431,
94432,
94435,
94436,
94437,
94438,
},
["Trasformazione da Schnottz a Scheletro"] = {
94433,
},
["Trasformazione Brann"] = {
94434,
},
["Update Phase Shift (Current Target) and Zone Aura (Demon Creator)"] = {
94440,
},
["Twilight Speech Linked Aura [INTERNAL]"] = {
94441,
},
["Portale per la Cannoniera"] = {
94442,
},
["Arrival of the Naaru - summon naaru"] = {
94443,
},
["Arrival of the Naaru - summon visual"] = {
94444,
},
["Evocazione: Signore della Guerra Krogg"] = {
94446,
},
["Deathwing Massive Crash [INTERNAL ONLY]"] = {
94448,
},
["Creazione Tavolette della Terra"] = {
94449,
},
["Force Cast Create Tablets of Earth"] = {
94450,
},
["Creazione Tavolette del Fuoco"] = {
94451,
},
["Force Cast Create Tablets of Fire"] = {
94452,
},
["Evocazione: Mathias Shaw"] = {
94461,
},
["Campione di Sepulcra"] = {
94462,
},
["Campione di Picco del Tuono"] = {
94463,
},
["Forza Incantesimo Perquisisci Cittadino"] = {
94464,
},
["Brew Barrel Aura Canceller"] = {
94465,
},
["Stun-Kneel (Skullcrusher)"] = {
94469,
},
["Sostituisci Tonaca da Recluta"] = {
94470,
},
["Life Blast [INTERNAL ONLY]"] = {
94471,
},
["Tentacolo Morto"] = {
94479,
},
["See Alexstrasza at Grim Batol [INTERNAL ONLY]"] = {
94480,
},
["Ulthok VO"] = {
94481,
94483,
94484,
},
["I am a Worgen Minecart [INTERNAL ONLY]"] = {
94489,
},
["Ride Vehicle: Tentacle of Iso'rath"] = {
94496,
},
["Distruzione Tonaca da Recluta"] = {
94497,
},
["Forcecast Iso'rath Tentacle Grab"] = {
94498,
},
["Via di Uscita del Tentacolo di Iso'rath"] = {
94499,
},
["Forcecast Iso'rath Tentacle Exit"] = {
94500,
},
["Evocazione: Corno dei Granmartello"] = {
94502,
},
["Coffer Activation Visual"] = {
94503,
},
["Play Gilneas Finale C [INTERNAL]"] = {
94504,
},
["Play Gilneas Finale D [INTERNAL]"] = {
94505,
},
["Play Gilneas Finale E [INTERNAL]"] = {
94506,
},
["Vedi Volo d'Introduzione a Hyjal A [INTERNO]"] = {
94508,
},
["Vedi Volo d'Introduzione a Hyjal B [INTERNO]"] = {
94509,
},
["Vedi Volo d'Introduzione a Hyjal C [INTERNO]"] = {
94510,
},
["Vedi Volo d'Introduzione a Hyjal D [INTERNO]"] = {
94511,
},
["Green Fuelbot Transform"] = {
94513,
},
["Forcecast Iso'rath Fall Aura, Master"] = {
94515,
},
["Clean Up Toxic Pool (2)"] = {
94516,
},
["Smoke - Dragon Corpse"] = {
94523,
},
["Tentacle Stomach Ground Effects"] = {
94524,
},
["Sparizione Allieva Ispettrice Goblin"] = {
94526,
},
["Consumo di Pozione di Mana"] = {
94527,
},
["Rimuovi Rivela: Zona Invisibilità Missione 1"] = {
94529,
},
["Rimuovi Rivela: Zona Invisibilità Missione 2"] = {
94530,
},
["Rimuovi Rivela: Zona Invisibilità Missione 3"] = {
94531,
},
["Rimuovi Rivela: Zona Invisibilità Missione 4"] = {
94532,
},
["Uscita Volontaria"] = {
94533,
94545,
94668,
97405,
97661,
97928,
98154,
102783,
},
["Update Phase Shift (Self) and Zone Aura (Demon Creator)"] = {
94535,
},
["Evocazione: Dueruote di Jock"] = {
94538,
},
["Summon Flare Bunny 01"] = {
94539,
},
["Summon Flare Bunny 02"] = {
94540,
},
["Summon Flare Bunny 03"] = {
94541,
},
["Inizializza Aiuto dal cielo"] = {
94542,
},
["Bengala di Segnalazione di Jock"] = {
94544,
},
["Quest Abandon Aura"] = {
94547,
},
["Cilecca al Plasma!"] = {
94549,
},
["Puntamento Luce Sacra"] = {
94556,
},
["CLICCAMI"] = {
94557,
94558,
95514,
95527,
98702,
110468,
110469,
127931,
147479,
147481,
147483,
},
["Condensatore Elettrostatico"] = {
94559,
95703,
},
["Evocazione: Tamburi delle Fauci di Drago"] = {
94560,
},
["Puntamento Cura"] = {
94561,
},
["Dummy Aura"] = {
94562,
156603,
156897,
157433,
165023,
165024,
165029,
165030,
181028,
181041,
206717,
229674,
231051,
254798,
271315,
284239,
284240,
310971,
392404,
414940,
},
["Teleport to Uldum [INTERNAl]"] = {
94564,
},
["Teleport to Hyjal [INTERNAl]"] = {
94565,
},
["Missione Generica Individua Invisibilità 5"] = {
94566,
},
["Missione Generica Individua Invisibilità 6"] = {
94567,
},
["Missione Generica Individua Invisibilità 7"] = {
94568,
},
["Missione Generica Individua Invisibilità 8"] = {
94569,
},
["Missione Generica Individua Invisibilità 9"] = {
94570,
},
["Inizializza Arca della Promessa"] = {
94571,
},
["Summon Laser Emitter LEFT"] = {
94578,
},
["Summon Laser Emitter RIGHT"] = {
94579,
},
["Evocazione: Bersaglio Laser"] = {
94581,
},
["[DND] Rock"] = {
94590,
},
["[DND] Scissors"] = {
94591,
},
["[DND] Paper"] = {
94592,
},
["[DND] Win"] = {
94593,
},
["[DND] Evaluate"] = {
94594,
94615,
},
["[DND] Search"] = {
94596,
94597,
},
["[DND] Busy"] = {
94598,
},
["Set Tracking Quest"] = {
94599,
},
["Raggio Titano verso Cassa"] = {
94600,
},
["Holy Impact State"] = {
94603,
},
["Quest Abandon Aura - Coffer of Promise"] = {
94605,
},
["Death? 2"] = {
94606,
},
["[DND] Paired Up"] = {
94608,
},
["ReadyUnarmed"] = {
94610,
258753,
331507,
331508,
1224866,
},
["Evocazione: Draco Giovane di Pietra"] = {
94614,
},
["Become Tapped by Target (1 dmg effect)"] = {
94619,
},
["Aeonaxx - Push Loot To Passenger"] = {
94621,
},
["Cancel Bat Mod Aura Vision"] = {
94624,
},
["Pillartumbler Knockback"] = {
94627,
},
["Brushfire Pre-Start Periodic"] = {
94630,
},
["Quest Aggro Check - Forcecast [Internal]"] = {
94646,
},
["Quest Aggro Check [Internal]"] = {
94649,
},
["Evocazione: Draghetti di Aeonaxx"] = {
94652,
},
["Animazione della Caduta di Aeonaxx"] = {
94653,
},
["Evocazione: Fuoco"] = {
94655,
154731,
451245,
},
["Minaccia di Attacco di Alamorte"] = {
94656,
},
["Bagliore Rosso Silenzioso"] = {
94657,
},
["Aura di Riduzione dei Danni dei Draghetti di Aeonaxx"] = {
94658,
},
["Aura Timer"] = {
94669,
94688,
97406,
97662,
98158,
98285,
170322,
},
["Despawn Expedition Event [INTERNAL]"] = {
94684,
},
["Completamento Dromedari al Rimorchio"] = {
94685,
},
["Acque della Lungimiranza"] = {
94687,
},
["Danza delle Spade"] = {
94690,
},
["Evocazione: Danza delle Spade"] = {
94691,
},
["ATTACCAMI"] = {
94712,
94725,
},
["Filmato Maelstrom"] = {
94713,
},
["Activate Movie Object"] = {
94714,
},
["Through the Dream Abandoned (INTERNAL)"] = {
94715,
},
["Tagliagola d'Elementio"] = {
94718,
},
["Timer Filmato"] = {
94720,
},
["Maelstrom Dissolvenza in Nero"] = {
94721,
},
["Aura Teletrasporto Ritorno"] = {
94722,
},
["Frangicranio d'Elementio Forgiato"] = {
94732,
},
["Ozumat Speciale"] = {
94733,
},
["Abandon Script"] = {
94734,
95706,
},
["Sparizione Compagni"] = {
94735,
95704,
},
["Player Summon Sub - ALLIANCE"] = {
94736,
},
["Player Summon Sub - HORDE"] = {
94737,
},
["Esplosione di Fuoco DND"] = {
94738,
},
["Esplosione di Gelo DND"] = {
94739,
},
["Hydro Lance Cosmetic (DND)"] = {
94740,
},
["Summon Bloodfang Stalker [INTERNAL]"] = {
94741,
},
["Forcecast Summon Bloodfang Stalker [INTERNAL]"] = {
94742,
},
["Sogno della Distruzione"] = {
94743,
},
["Curaspirito"] = {
94744,
317796,
327571,
346172,
},
["Seta Mortale"] = {
94745,
},
["Torrente di Potere DND"] = {
94746,
},
["Uragano DND"] = {
94747,
},
["Etere Elettrificato"] = {
94748,
},
["Submarine Sonar Sound"] = {
94758,
95526,
},
["See Fanny in Thundermar [INTERNAL ONLY]"] = {
94765,
},
["Vedi Fanny a Borgogaio"] = {
94767,
},
["Camel Figurine Spell Effect"] = {
94793,
},
["Perdita di Carburante Razzo"] = {
94794,
},
["Transform: Camel Dust Pile"] = {
94799,
},
["Suicidio Polveroso"] = {
94824,
114827,
},
["Fiasca del Signore del Fuoco"] = {
94825,
94826,
},
["Forcecast Update Zone Auras (Passenger 1) [INTERNAL]"] = {
94828,
},
["Impatto Missile"] = {
94829,
95658,
},
["Impatto Missile 01"] = {
94830,
94887,
},
["Prarie Dog Soldier"] = {
94831,
},
["Rabbit Soldier"] = {
94833,
},
["Escape from the Lost City Exit Spell [INTERNAL]"] = {
94834,
347686,
},
["Mouse Soldier"] = {
94839,
},
["Missile Selvaggio 01"] = {
94873,
},
["Speak to Fallen Spirit [INTERNAL]"] = {
94878,
94879,
},
["Impatto Missile 02"] = {
94888,
},
["Missile Selvaggio 02"] = {
94889,
},
["Impatto Missile 03"] = {
94894,
},
["Missile Selvaggio 03"] = {
94895,
},
["Impatto Missile 04"] = {
94912,
},
["Missile Selvaggio 04"] = {
94913,
},
["Impatto Missile 05"] = {
94914,
},
["Missile Selvaggio 05"] = {
94915,
},
["Impatto Missile 06"] = {
94926,
},
["Missile Selvaggio 06"] = {
94927,
},
["Exit Cutscene Early [Ally][Internal Only]"] = {
94940,
},
["Exit Cutscene Early [Horde][Internal Only]"] = {
94942,
},
["Despawn Spawn of Smolderos [INTERNAL]"] = {
94947,
},
["Escape from Cutscene [INTERNAL ONLY]"] = {
94952,
95484,
},
["[DND] Cosmetic Heroic Leap (Dest)"] = {
94954,
},
["Teletrasporto: Forte di Baradin"] = {
94963,
219338,
},
["Attenzione: Chiusura del Forte di Baradin"] = {
94964,
},
["Forcecast See Dormus Aura"] = {
94966,
},
["Scoperta d'Ingegneria DND"] = {
94979,
},
["Dwarf Carrying Sack of Herbs [INTERNAL ONLY]"] = {
94980,
},
["Azshara Event Credit [INTERNAL]"] = {
94981,
},
["Canalizzazione del Fulmine con Impatto"] = {
94982,
},
["[DND] Vashj'ir Ghost"] = {
94993,
},
["See Tortolla's Camp [INTERNAL ONLY]"] = {
94997,
},
["Puntamento Presa"] = {
94999,
},
["AI Clear Targets"] = {
95000,
100246,
136517,
211625,
},
["Herbouflage (DND)"] = {
95003,
95004,
},
["Morbidus Kill Credit [DND]"] = {
95006,
},
["Cosmetic - Alpha State 50% (DND)"] = {
95008,
},
["Soul Mirror (DND)"] = {
95010,
95011,
},
["Smoke From Fire Slow, HUGE"] = {
95034,
},
["Travestimento da Uovo"] = {
95035,
},
["Evocazione: Guardiano del Nido dell'Alveare Ashi"] = {
95036,
},
["Romo's Generic Summon Trigger (Radius 0050)"] = {
95037,
},
["Oltresguardo"] = {
95061,
110896,
110897,
201626,
238468,
311928,
319629,
},
["Tiro Disarcionante DND"] = {
95163,
},
["Dragon to Humanoid Transform [INTERNAL ONLY]"] = {
95164,
},
["Aura Disarciona Bersaglio"] = {
95167,
},
["Cancel Grinding Consumption"] = {
95170,
},
["Alexstreasza to Humanoid Transform Step 1 [INTERNAL ONLY]"] = {
95171,
},
["Alexstreasza to Humanoid Transform Step 2 [INTERNAL ONLY]"] = {
95174,
},
["Nahom Battle Camera Death Tracker [INTERNAL]"] = {
95182,
},
["Evocazione: Draghetto di Rhea"] = {
95185,
},
["Disabled Throne of the Four Winds Teleport"] = {
95200,
},
["Disabled Bastion of Twilight Teleport"] = {
95201,
},
["Disabled Blackwing Descent Teleport"] = {
95202,
},
["Irradiato (PNG)"] = {
95205,
},
["Riduttore di Chiavetorta"] = {
95227,
},
["Uovo si Rompe"] = {
95228,
},
["Nahom Battlecamera Quest Failed [INTERNAL]"] = {
95231,
},
["Teletrasporto Ozumat"] = {
95234,
},
["Cancel Nahom Death Tracker [INTERNAL]"] = {
95236,
95749,
},
["Controllo Immediato DND"] = {
95237,
},
["Reverse Cast Ride S5 (DEMON CREATOR)"] = {
95238,
},
["Reverse Cast Ride S6 (DEMON CREATOR)"] = {
95239,
},
["Utilizzo Veicolo - Sedile 6"] = {
95240,
},
["Calen to Humanoid Transform Step 1 [INTERNAL ONLY]"] = {
95241,
},
["Calen to Humanoid Transform Step 2 [INTERNAL ONLY]"] = {
95242,
},
["Visuale Immersione Neptulon"] = {
95250,
},
["Hive'Ashi Clue Credit Spell"] = {
95266,
},
["Salto dalla Sporgenza di Peeble"] = {
95267,
95268,
95269,
},
["[DND] Instance Check M"] = {
95270,
},
["Summon Deathwing [INTERNAL ONLY]"] = {
95273,
},
["Trucco Famiglio 1"] = {
95278,
},
["Deathwing Explosion Effects [INTERNAL ONLY]"] = {
95279,
},
["Deathwing Explosion Aura [INTERNAL ONLY]"] = {
95281,
},
["Deathwing Transform to Dragon [INTERNAL ONLY]"] = {
95282,
},
["Deathwing Fire Effects [INTERNAL ONLY]"] = {
95292,
},
["Teleporter Base Visual"] = {
95293,
95299,
},
["Cenarion Hold Skybox <PH>"] = {
95294,
},
["Teleporter Active Visual"] = {
95296,
95298,
},
["See Deathwing's Fires [INTERNAL ONLY]"] = {
95297,
},
["Teletrasporto: Grande Sala"] = {
95300,
},
["Teletrasporto: Cappella"] = {
95303,
},
["Teletrasporto: Bastioni"] = {
95304,
},
["Teletrasporto: Laboratorio"] = {
95305,
},
["Ping Self [INTERNAL ONLY]"] = {
95306,
},
["Rinomina Ombra del Vuoto"] = {
95307,
},
["Rinomina Imp"] = {
95308,
},
["Rinomina Succube"] = {
95309,
},
["Rinomina Vilsegugio"] = {
95310,
},
["Rinomina Vilguardia"] = {
95312,
},
["Cooldown: Creature Special 1 (5s)"] = {
95323,
143813,
290733,
},
["Esplode la Testa"] = {
95328,
},
["Spesso Strato di Ruggine"] = {
95330,
},
["Twilight Buffet Forcecast"] = {
95357,
},
["Therazane Base"] = {
95366,
},
["Fortezza Cenariana - Blackout"] = {
95378,
},
["Twilight Buffet Targeting"] = {
95385,
},
["Evocazione: Baule"] = {
95386,
101095,
106999,
178237,
178238,
178239,
},
["Summon Quicksilver Submersion Camera [INTERNAL]"] = {
95391,
},
["Visuale Emersione Neptulon"] = {
95392,
},
["Purificazione Arcana"] = {
95393,
187313,
241700,
},
["Purificazione Arcana - Impulso di Minaccia"] = {
95394,
},
["Reverse Cast Ride S7 (DEMON CREATOR)"] = {
95395,
},
["Utilizzo Veicolo - Sedile 7"] = {
95396,
},
["Evocazione: Millhouse [INTERNAL]"] = {
95397,
},
["Forcecast Summon Millhouse [INTERNAL]"] = {
95398,
},
["Evocazione: Azil [INTERNAL]"] = {
95403,
},
["Forcecast Summon Azil [INTERNAL]"] = {
95404,
},
["Forcecast Evocazione: Quicksilver Submersion Camera [INTERNAL]"] = {
95405,
},
["Uccisione Cannone Ghignotruce"] = {
95408,
},
["Deathwing Fireburst Effects [INTERNAL ONLY]"] = {
95470,
},
["Slavina DND"] = {
95472,
},
["See Deathwing's Fires 2 [INTERNAL ONLY]"] = {
95473,
},
["Musica Mitragliatrice di Coda 01"] = {
95475,
},
["Musica Mitragliatrice di Coda 02"] = {
95476,
},
["[DND] Hold Guild Pennant, Alliance"] = {
95479,
295077,
},
["[DND] Hold Guild Pennant, Horde"] = {
95480,
},
["Humanoid to Dragon Transform [INTERNAL ONLY]"] = {
95481,
},
["Teleport from Cutscene [INTERNAL ONLY]"] = {
95482,
},
["See Lirastrasza at Circle of Life [INTERNAL ONLY]"] = {
95483,
},
["Ping Periscope"] = {
95485,
},
["Periscopio"] = {
95486,
},
["Summon Periscope Bunny"] = {
95487,
},
["Inizializza Periscopio"] = {
95488,
},
["Teleport (Horde Sub) - Demon Creator"] = {
95490,
},
["Attivatore Scarica Elettrica"] = {
95499,
},
["Aura di Vapore"] = {
95503,
},
["+3 Competenza in Estrazione"] = {
95521,
},
["Colpo d'Arma da Fuoco"] = {
95522,
188164,
},
["Ace: Play Goblin Movie"] = {
95523,
},
["Bounce Achievement Aura"] = {
95529,
},
["Bounce Achievement Apply Aura"] = {
95531,
},
["Transform: Scorch Mark"] = {
95533,
},
["Achievement Check - Fungalophobia"] = {
95540,
},
["Achievement Check Clear - Fungalophobia"] = {
95541,
},
["Vendetta di VanCleef"] = {
95542,
},
["Ripsnarl Achievement Aura"] = {
95647,
},
["Remove Ripsnarl Achievement Aura"] = {
95648,
},
["Cookie Achievement Aura"] = {
95650,
},
["Remove Cookie Achievement Aura"] = {
95651,
},
["Heartsong (DND)"] = {
95653,
},
["Incantesimo Impresa Vanessa"] = {
95654,
},
["Colonna della Luce"] = {
95660,
},
["Consumo di Tutte le Bottiglie"] = {
95662,
},
["Mount Speed Mod: Advanced Swimming Mount"] = {
95664,
},
["Annulla Rilevazione Invisibile"] = {
95670,
},
["Marchio Oscuro"] = {
95671,
239739,
239742,
239819,
239824,
239825,
239828,
240127,
240398,
256915,
341900,
341903,
},
["Grande Onda"] = {
95672,
1307045,
1307047,
1307048,
1307049,
1307062,
},
["Dono di Acquanera"] = {
95675,
},
["Vedi Invisibile"] = {
95676,
},
["Danni di Paura Aumentati"] = {
95677,
},
["Notte Insondabile"] = {
95678,
127890,
},
["Bind to Stagecoach Crash Site [INTERNAL]"] = {
95679,
},
["Flame Breath [INTERNAL ONLY]"] = {
95681,
},
["Attack Animation DW [INTERNAL ONLY][Loud]"] = {
95691,
},
["Flame Breath DW [INTERNAL ONLY]"] = {
95692,
},
["Lunge Animation DW [INTERNAL ONLY]"] = {
95693,
},
["Wound Animation DW [INTERNAL ONLY][Loud]"] = {
95694,
},
["Wound Animation [INTERNAL ONLY][Loud]"] = {
95695,
},
["Play Movie [INTERNAL]"] = {
95696,
},
["Pozzo Gravitazionale Gnomesco"] = {
95705,
},
["Coffer of Promise Initialize - from gossip"] = {
95708,
},
["Mending (DND)"] = {
95709,
},
["Selezione Bersaglio a Raggi X"] = {
95712,
},
["Gnomish X-Ray (DND)"] = {
95713,
},
["Visuale Portale del Crepuscolo"] = {
95716,
},
["Summon Baited Black Drake Vehicle [INTERNAL ONLY]"] = {
95722,
},
["Emergency Fire Ward [INTERNAL ONLY]"] = {
95730,
},
["Reingaggia"] = {
95732,
},
["Tempesta di Lame (Mano Secondaria)"] = {
95738,
225307,
},
["Uccisione Istantanea Valiona"] = {
95741,
},
["Uccisione Istantanea Theralion"] = {
95742,
},
["Rimuovi Impresa"] = {
95745,
98840,
},
["Energia dell'Eclissi"] = {
95746,
},
["Player Summon Camera"] = {
95747,
},
["Battlecamera Threat [INTERNAL]"] = {
95748,
},
["Resurrezione con la Pietra dell'Anima"] = {
95750,
152364,
},
["Despawn All Summons LAB [INTERNAL]"] = {
95752,
},
["Forcecast Despawn All Summons LAB [INTERNAL]"] = {
95753,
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
["Learn Enable Worgen Altered Form [INTERNAl]"] = {
95758,
},
["Learn Darkflight [INTERNAL]"] = {
95759,
},
["Podium Invisibility [INTERNAL]"] = {
95761,
},
["Agonia e Tormento"] = {
95762,
},
["Teletrasporto: Sala del Pennone"] = {
95770,
},
["Teletrasporto: Fonderia"] = {
95771,
},
["Teletrasporto: Nave"] = {
95772,
234580,
251381,
361030,
387780,
},
["Aura di Setup Artiglieria"] = {
95785,
},
["Cucciolo di Lunagufo"] = {
95786,
95909,
243333,
243348,
244869,
247428,
247429,
},
["Piccolo Ragnaros"] = {
95787,
},
["Twilight Xplosion (DND)"] = {
95789,
},
["Twilight Xplosion Birth (DND)"] = {
95790,
},
["Apprendimento DND"] = {
95794,
},
["Blitzkrieg Initialize PREVENT SPELL 01"] = {
95795,
},
["Moonkin Hatchling Sit [DND]"] = {
95800,
},
["Moonkin Hatchling Dance [DND]"] = {
95801,
},
["[DND] LR"] = {
95802,
},
["[DND] LR 1"] = {
95803,
},
["[DND] LR 2"] = {
95804,
},
["Isterico"] = {
95809,
},
["[DND] Summon Basic Campfire"] = {
95811,
},
["Moonkin Hatchling Passive [DND]"] = {
95812,
},
["[DND] Despawn Basic Campfire"] = {
95813,
},
["Moonkin Hatchling Flower [DND]"] = {
95815,
},
["Winds Distance Checker, Reset Check"] = {
95816,
},
["Nazgrim's Re-Breather"] = {
95819,
},
["Utilizzo Veicolo Vashj'ir ORDA"] = {
95820,
},
["Cho'gall Corrotto"] = {
95821,
},
["Fiamme DND"] = {
95823,
},
["Visuale Lava DND"] = {
95824,
},
["Reverse Cast Ride Seat 1 (DEMON CREATOR) - WITH WATER BREATHING"] = {
95829,
},
["Utilizzo Veicolo CON RESPIRO ACQUATICO"] = {
95830,
},
["Cancel Water Breathing"] = {
95831,
95835,
},
["Vashj'ir Vehicle Water Breathing Aura"] = {
95833,
},
["Worgen Enabler Cheat [INTERNAl]"] = {
95834,
},
["Summon Stunt Double [INTERNAL ONLY]"] = {
95837,
},
["Force Player to Cast Double [INTERNAL ONLY]"] = {
95838,
},
["Gilneas Quest Invisibility Detection - 10 min - 10 [INTERNAL]"] = {
95840,
},
["Smoke From Fire Slow (.3) [INTERNAL ONLY]"] = {
95843,
},
["Aura Tempo Spruzzo d'Acqua"] = {
95844,
},
["Dark Scout Tracker [INTERNAL]"] = {
95845,
},
["Enter Fight Phase Script"] = {
95848,
},
["Phase Aura - Briny Cutter and Honor's Tomb"] = {
95849,
},
["Phase Aura - Immortal Coil"] = {
95850,
},
["Killing Spree (DND)"] = {
95851,
},
["Elimina Caramella"] = {
95853,
},
["Teleport Player HORDE"] = {
95857,
},
["Update Auras"] = {
95863,
140428,
},
["Apertura Cassa Sommersa dell'Orda"] = {
95864,
},
["Mezzomorto Sospeso"] = {
95868,
},
["Fulmine in Bottiglia"] = {
95870,
261636,
261642,
261644,
272696,
272697,
272698,
277659,
277660,
277661,
},
["Magnete Meteorico"] = {
95871,
},
["Fiamme Imperiture"] = {
95872,
},
["Item - Proc Crit Rating - hw"] = {
95873,
},
["Parole di Fuoco"] = {
95874,
223956,
235007,
235008,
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
["Controllo Caduta di Neferset"] = {
95908,
},
["Cosmetic - Ring of Frost Sound"] = {
95910,
},
["The Biggest Egg Ever: Mechachicken's Idle Sound"] = {
95913,
},
["The Biggest Egg Ever: Egg's Idle Sound"] = {
95914,
},
["Ping Brann 03"] = {
95915,
},
["AI Cast Evocazione: Lunk"] = {
95916,
},
["HMC Test Spell - Powerful Mage Channel"] = {
95918,
},
["Cancel See Invis"] = {
95919,
99648,
103052,
},
["Creazione Sigillo di Scaglie Blu"] = {
95921,
},
["Summon Test Pet"] = {
95925,
},
["Impresa Quando i proiettili iniziano a fischiare"] = {
95929,
},
["Azzera Quando i proiettili iniziano a fischiare"] = {
95930,
},
["Oscuramento Istantaneo"] = {
95941,
},
["Cucciolo di Fiera Glaciale 1.25"] = {
95951,
},
["Cucciolo di Fiera Glaciale 1.50"] = {
95952,
},
["Cucciolo di Fiera Glaciale 1.75"] = {
95953,
},
["Raccolta Cucciolo di Fiera Glaciale"] = {
95954,
95955,
97178,
},
["Remove Negotiator Aura (Self)"] = {
95956,
},
["Hold Torch Visual"] = {
95957,
},
["Force Cast Throw Torch Visual"] = {
95960,
},
["Sostanza Ignifuga"] = {
95964,
96022,
},
["Cancel Flight Aura with Parachute"] = {
95965,
},
["Furia Recente"] = {
95966,
},
["Nutrimento Cucciolo di Fiera Glaciale"] = {
95968,
95994,
},
["Evocazione: Cucciolo di Fiera Glaciale"] = {
95971,
},
["Coscienza Pulita"] = {
95987,
},
["Riverenza per le Fiamme"] = {
95988,
},
["[DND] Force Cast - Reverence for the Flame"] = {
95989,
},
["Trasformazione Magica dell'Uomo di Paglia di Roccavento"] = {
95999,
},
["Trasformazione del Worgen di Gilneas - Maschio"] = {
96001,
},
["Trasformazione del Worgen di Gilneas - Femmina"] = {
96002,
},
["Prepararsi al Pranzo"] = {
96003,
},
["Trasformazione Worgen Genn Mantogrigio"] = {
96008,
},
["Wintersaber Cub Aura Periodic"] = {
96009,
},
["Evento della Veglia delle Ombre DND"] = {
96010,
100043,
},
["Wintersaber Cub Aura"] = {
96011,
},
["Burrow Credit to Master"] = {
96012,
},
["Ripulisci Tumulo"] = {
96013,
},
["Rimuovi Tumulo"] = {
96015,
},
["Ritorna a Casa"] = {
96017,
100030,
234229,
},
["Apply Burrow Aura to Cub"] = {
96018,
},
["Cancel Burrow Aura on Cub"] = {
96019,
},
["Evocazione: Veglia delle Ombre"] = {
96020,
100042,
},
["Snowball Impact Visual (Large)"] = {
96023,
},
["Force Cast Horde Embers Buff"] = {
96025,
},
["Rabbit Quest Query"] = {
96031,
},
["Bagno"] = {
96040,
311049,
314756,
1247051,
1284084,
},
["Bomba Puzzolente!"] = {
96041,
},
["+12 Competenza in Pesca"] = {
96043,
},
["Rinascita Ardente"] = {
96047,
101363,
101378,
},
["Assembla Giocattolo"] = {
96048,
},
["Gioca"] = {
96059,
},
["Wintersaber Toy - Signal to Cub"] = {
96060,
},
["Scendi dal Trasporto (Cosmetic)"] = {
96086,
},
["Pirosfera del Mago della Morte"] = {
96088,
},
["Incenerisci l'Uomo di Paglia"] = {
96090,
},
["Decreto della Dama Oscura"] = {
96092,
96165,
},
["Stato Giocattolo Fiera Glaciale"] = {
96093,
},
["Cerca i Bambini - Falli Correre"] = {
96094,
},
["Cerca i Bambini"] = {
96095,
},
["Trasporto Giocattolo Fiera Glaciale"] = {
96096,
},
["Aspirazione Petrolio"] = {
96106,
96107,
},
["Wintersaber Cub Spawn Check"] = {
96108,
},
["Wintersaber Cub Daily Counter"] = {
96110,
},
["Force Cast Clear Aura and Growth Credit"] = {
96111,
},
["Launch [INTERNAL]"] = {
96114,
96185,
},
["Cackle"] = {
96116,
},
["[DND] Toss Stink Bomb Credit"] = {
96117,
},
["Raccolta Noci di Cocco"] = {
96120,
1262423,
},
["Teletrasporto: Fungomante"] = {
96121,
},
["Aggra Ping [INTERNAL]"] = {
96122,
},
["Forcecast Aggra Ping [INTERNAL]"] = {
96123,
},
["Schiera Congegno Salvavita"] = {
96125,
96132,
},
["Samuelson Ucciso"] = {
96126,
},
["Carpaccio di Pesce Grugnitore"] = {
96133,
},
["Wrynn Tonic"] = {
96145,
},
["Garrosh con Ghiaccio"] = {
96146,
},
["Cameriere Clandestino"] = {
96147,
},
["Portata di Radici Avvolgenti"] = {
96148,
},
["Wyrmrest Guardian: Instant Kill Flame Breath"] = {
96150,
},
["Informazione della Spia del Crepuscolo"] = {
96151,
},
["Accusa Ospite"] = {
96153,
},
["Stordimento Arrabbiato"] = {
96154,
},
["Salvatore del Famiglio"] = {
96159,
},
["Risolutezza di Mantogrigio"] = {
96161,
96168,
},
["Force Cast Decree of the Dark Lady 80-85"] = {
96164,
},
["Force Cast Decree of the Dark Lady 1-79"] = {
96166,
},
["Aeosera Kill Credit"] = {
96167,
},
["Force Cast Greymane's Resolve 1-79"] = {
96169,
},
["Force Cast Greymane's Resolve 80-85"] = {
96170,
},
["Guscio d'Uovo Corrotto"] = {
96173,
},
["Imprisoned Trigger [INTERNAL]"] = {
96180,
},
["Base Circolo Fatato"] = {
96181,
},
["Dono del Cuore"] = {
96184,
},
["Campane a Vento del Circolo Fatato"] = {
96186,
},
["Canzone del Drago Fatato"] = {
96187,
101485,
},
["Fungalmancer Kill Credit"] = {
96188,
},
["Spruzzo della Slitta"] = {
96194,
},
["Impatto della Slitta"] = {
96195,
},
["Tela di Ventomorto"] = {
96198,
96199,
},
["Whisper to my Controller"] = {
96200,
},
["Swabbing Duty: Credit (Cheating)"] = {
96202,
},
["L'autografo di Garrosh"] = {
96205,
},
["Emote State - ReclinedMount"] = {
96214,
},
["Anima di Diamante"] = {
96219,
},
["Evocazione: Imp delle Fiamme Piromane"] = {
96221,
},
["Firestarter Trail"] = {
96222,
},
["Indicatore di Velocità"] = {
96223,
},
["Firestarter Trail Effect"] = {
96224,
},
["Force Reaction Gelkis (SELF)"] = {
96225,
},
["Smeraldo Onirico Vivido"] = {
96226,
},
["Inizia Missione: Una Notizia Buona... e Una Cattiva"] = {
96232,
},
["Famiglio - Scarabeo"] = {
96233,
},
["Famiglio - Cane"] = {
96234,
},
["Famiglio - Volpe"] = {
96235,
},
["Famiglio - Scimmia"] = {
96236,
},
["Famiglio - Ragno Roccioso"] = {
96237,
},
["Joust Lance Cleanup"] = {
96238,
},
["Sub Cavern Kill Credit 2"] = {
96240,
},
["Forcecast Move Horde Occupants to Land 2"] = {
96241,
},
["Arcanum dell'Intelletto Malvagio"] = {
96245,
},
["Arcanum dell'Agilità Malvagia"] = {
96246,
},
["Arcanum della Forza Malvagia"] = {
96247,
},
["Sparizione Totem del Crepuscolo"] = {
96248,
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
["Pietra Alchemica Volatile"] = {
96252,
},
["Pietra Alchemica Imprevedibile"] = {
96253,
},
["Pietra Alchemica Vibrante"] = {
96254,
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
["Evocazione: Nova del Cielo"] = {
96260,
},
["Carica Radicata"] = {
96273,
},
["Earthquake Camera Shake - Only Seen By Caster"] = {
96274,
96275,
},
["Pausa - Effetto Fune"] = {
96276,
},
["Pausa - Fuga"] = {
96277,
},
["Stato (Cosmetico) Bomba Vanessa"] = {
96280,
},
["+1 Pesca"] = {
96285,
},
["Lenza Rinforzata"] = {
96286,
},
["Rigenerazione Mana Nulla"] = {
96301,
},
["Vedi Scintille del Campanello"] = {
96302,
},
["Figlio di Tortolla"] = {
96303,
97984,
},
["Medaglione Infestato di Kalytha"] = {
96312,
},
["Evocazione: Barca Secchio Fortunato"] = {
96315,
},
["Elisir di Resurrezione di Zanzil"] = {
96316,
96317,
96319,
96470,
},
["Lucky Bucket Quest Credit"] = {
96318,
},
["Tol Barad - Farson Hold Escort - Grant Credit Horde2"] = {
96322,
},
["Tol Barad - Farson Hold Escort - Grant Credit Alliance2"] = {
96323,
},
["Formula del Gelo Intenso"] = {
96325,
96331,
96449,
96844,
},
["Lucky Bucket Trigger 01"] = {
96327,
},
["Tormento Tossico"] = {
96328,
},
["Pietra del Ritorno dell'Eroe"] = {
96333,
},
["Pietra del Ritorno del Veterano"] = {
96334,
},
["Gas Tombale di Zanzil"] = {
96335,
96338,
96339,
},
["Dardo Vudù"] = {
96346,
},
["Tonico Sgradevole"] = {
96348,
},
["Evocazione: Firebeak Enabler"] = {
96352,
},
["Aura del Portale di Hyjal"] = {
96353,
},
["Redini Ignifughe"] = {
96354,
},
["[DND] Quest Credit - Wickerman"] = {
96355,
},
["Prove di guerra"] = {
96357,
},
["Creazione Uovo di Hakkar"] = {
96358,
},
["Creazione Pergamena di Hakkar"] = {
96359,
},
["Evocazione: Firebeak Vehicle"] = {
96360,
},
["Cassa da Archeologo"] = {
96362,
},
["Vaporoso"] = {
96372,
},
["Sbocciafiamma"] = {
96375,
96376,
167351,
167353,
},
["Effetto del Portale: Gnomeregan"] = {
96380,
},
["Lacrime di Sangue"] = {
96422,
96435,
96438,
96439,
96440,
},
["Sferzata del Tormento"] = {
96423,
},
["Brain of Iso'rath Kill Credit"] = {
96428,
},
["Furia Omicida DND"] = {
96430,
101879,
101880,
101881,
101882,
109833,
110661,
110662,
140188,
140190,
140191,
140192,
143342,
148590,
},
["Fiery Barrier (DND)"] = {
96431,
},
["Zanna Rotta"] = {
96432,
},
["Salto Termale"] = {
96441,
96443,
98132,
98506,
98574,
98832,
101848,
101852,
},
["Sopore Oscuro"] = {
96446,
},
["Tonico Tossico"] = {
96454,
},
["Calderone Tossico"] = {
96456,
},
["Onda dell'Agonia"] = {
96457,
96459,
96460,
96461,
96465,
96532,
96542,
98269,
98270,
346829,
346831,
},
["Buca Termale"] = {
96463,
},
["Sussurri di Hethiss"] = {
96466,
96469,
},
["Evocazione: Bestia Poltigliosa"] = {
96474,
},
["Legame Tossico"] = {
96475,
96476,
96477,
96478,
},
["Tracce Fangose Identificate"] = {
96479,
},
["Aura del Signore del Sangue"] = {
96480,
},
["Prosciuga Calderone Rosso"] = {
96486,
},
["Prosciuga Calderone Verde"] = {
96487,
},
["Prosciuga Calderone Blu"] = {
96488,
},
["Raptor Razzashi Corazzato"] = {
96491,
},
["Fire Portal Visual"] = {
96495,
},
["Presenza di Malorne"] = {
96498,
101376,
},
["Pantera Zuliana"] = {
96499,
},
["Dragofalco Amani"] = {
96503,
},
["Punting Season: Child of Tortolla On Interact"] = {
96504,
},
["Guida Dueruote a Noleggio"] = {
96505,
},
["Winds Pre-effect Warning"] = {
96508,
},
["Alito di Hethiss"] = {
96509,
96744,
96752,
96753,
},
["Borsa di Rifornimenti"] = {
96510,
447392,
},
["Benedizione della Divinità Serpente"] = {
96512,
97019,
},
["Ghianda Infuriata"] = {
96514,
},
["Pozza di Lacrime Acide"] = {
96515,
96520,
96521,
96754,
96755,
96756,
},
["Teletrasporto di Scaldapignatta"] = {
96522,
},
["Hyjal Blossom Forcecast"] = {
96523,
},
["Hyjal Blossom Visual"] = {
96524,
},
["Hyjal Blossom Effect"] = {
96525,
},
["Evocazione: Proiettile d'Argento X-831"] = {
96526,
},
["Cosmetic - Entangling Roots Visual (Large, Instant)"] = {
96527,
},
["Santuario di Bethekk"] = {
96528,
},
["Thermal Pocket Visual State"] = {
96529,
},
["Risveglio Primordiale"] = {
96530,
96892,
1250701,
},
["Rabbia degli Antichi"] = {
96531,
96896,
129427,
254801,
},
["Occhi di Serpente"] = {
96533,
},
["Totem del Veleno"] = {
96534,
1287207,
1287362,
},
["4.1 - ZG Event Phase"] = {
96535,
98688,
},
["Totem del Veleno - Raggio Sinistro"] = {
96536,
96936,
},
["Totem del Veleno - Raggio Destro"] = {
96537,
96937,
},
["Pipe Flush Knockback Search Effect"] = {
96538,
},
["Pipe Flush Knockback Search Trigger"] = {
96539,
},
["Mount Caravan Kodo (Part 03)"] = {
96541,
},
["Aura di Squadra del Nido di Sethria"] = {
96543,
},
["Summon Hyjal Protector (Tank)"] = {
96544,
},
["Summon Hyjal Protector (Melee)"] = {
96545,
},
["Summon Hyjal Protector (Ranged)"] = {
96546,
},
["Summon Hyjal Protector (Healer)"] = {
96547,
},
["Call a Pack Kodo 3"] = {
96548,
},
["Parola di Hethiss"] = {
96560,
},
["Evocazione: Kodo Parte 3"] = {
96566,
},
["Ampia Ferita"] = {
96569,
96570,
97355,
97357,
},
["Cucciolo di Pantera"] = {
96571,
96573,
},
["Veleno del Serpente"] = {
96572,
},
["Sleepy Pet (No Zs)"] = {
96577,
429519,
},
["Evocazione: Contrammiraglio Corno Marino"] = {
96584,
},
["Evocazione: Maximillian della Contea del Nord"] = {
96585,
},
["Evocazione: Linken"] = {
96586,
},
["Evocazione: Tony Duezanne"] = {
96587,
},
["Evocazione: Gran Signore della Guerra Cromush"] = {
96588,
},
["Evocazione: Guardiamorte Darnell"] = {
96589,
},
["4.1 - ZG Event Phase - Bwemba"] = {
96591,
},
["Urto Vendicativo"] = {
96593,
},
["Evocazione: Zen'kiki"] = {
96595,
},
["Evocazione: Paletress"] = {
96596,
},
["Evocazione: Norsala"] = {
96597,
},
["Evocazione: Mrgl-Mrgl"] = {
96598,
},
["Evocazione: Mog'dorg"] = {
96599,
},
["Evocazione: Nat Pagle"] = {
96600,
202775,
},
["Rimuovi Schivata/Parata"] = {
96602,
},
["Evocazione: Vanira"] = {
96603,
},
["Evocazione: Tarenar"] = {
96604,
},
["Evocazione: Il Saltatore"] = {
96606,
},
["Evocazione: Theldurin"] = {
96607,
},
["Evocazione: Minadoro"] = {
96608,
},
["Evocazione: Gurgthock"] = {
96610,
},
["Evocazione: Slinky"] = {
96612,
},
["Aiuto di Bwemba"] = {
96613,
},
["Westfall Tour Credit"] = {
96615,
},
["[ph] Bwemba Cleanse Serpent Poison"] = {
96616,
99138,
},
["Transform Removal Primer"] = {
96617,
},
["Evocazione: Choluna"] = {
96622,
157942,
170413,
},
["Evocazione: Hemet"] = {
96623,
},
["Evocazione: Xylem"] = {
96624,
},
["Evocazione: Vargoth"] = {
96625,
},
["Evocazione: Lan'dalock"] = {
96626,
},
["Evocazione: Cromie"] = {
96627,
},
["Evocazione: Calder"] = {
96628,
202264,
202548,
},
["Evocazione: Hobart"] = {
96629,
},
["[ph] Bwemba Cleanse Serpent Poison 2"] = {
96630,
},
["Venoxis Ult Cosmetic Missile"] = {
96634,
},
["Sanguemarcio"] = {
96637,
96638,
96842,
97099,
97110,
},
["Ricerca"] = {
96643,
102222,
102223,
102225,
166330,
179341,
179343,
179787,
208755,
208765,
215011,
258665,
259487,
263249,
265602,
265608,
265609,
265611,
265612,
285910,
289700,
301946,
309513,
312265,
324243,
326881,
327700,
331218,
331220,
340626,
343348,
349924,
359845,
359881,
359882,
359883,
363325,
370300,
383419,
398208,
404647,
404658,
442126,
472833,
1213822,
1225738,
1226635,
1242632,
1268691,
1290260,
1290360,
},
["Astinenza Venefica"] = {
96653,
1302018,
1302078,
},
["Imboscata delle Lame Ardenti"] = {
96655,
96656,
96692,
},
["Risveglio Incubi"] = {
96658,
},
["Force Cast Summon Burning Blade"] = {
96659,
},
["Rete delle Lame Ardenti"] = {
96661,
},
["Evocazione: Turbine"] = {
96663,
199307,
211461,
},
["Furto del Carretto di Mor'shan"] = {
96664,
},
["Sand Vortex w/Whirlwind Anim"] = {
96665,
},
["Rapimento di Balgor Sferzastinchi"] = {
96677,
96701,
},
["Effusione Velenosa"] = {
96678,
96680,
96681,
96685,
136644,
},
["Mondo degli Spiriti"] = {
96689,
98861,
144145,
155161,
},
["4.1 - ZG Event - FL/Bam - Summon Venoxis"] = {
96695,
},
["Scatto Fulmineo"] = {
96697,
418592,
447982,
},
["Effetto Evocazione: Entrata"] = {
96705,
},
["Attacco della Melma!"] = {
96706,
},
["Air to Ground Lightning Visual"] = {
96708,
96709,
},
["Scudo Riflettente 2"] = {
96715,
245170,
},
["Evocazione: Ohgan"] = {
96717,
},
["Disfa Rete delle Lame Ardenti"] = {
96719,
},
["Slime Attack State"] = {
96720,
},
["Ordini di Ohgan"] = {
96721,
96722,
},
["Rianima Ohgan"] = {
96724,
},
["Fine Attacco della Melma"] = {
96726,
},
["Ohgan Heart Visual"] = {
96727,
},
["Fuocobrado"] = {
96728,
96731,
116793,
151506,
171026,
171027,
171031,
240431,
253562,
260564,
260566,
260569,
260570,
270835,
271227,
273294,
288755,
288795,
288800,
288803,
375871,
375872,
375873,
375874,
375875,
377896,
380182,
381352,
383489,
383490,
383492,
383493,
389605,
389692,
398872,
412875,
412876,
412879,
414678,
414679,
414686,
414693,
414695,
420422,
421883,
422376,
426836,
429940,
430958,
432443,
432444,
432445,
432495,
433356,
1254828,
},
["Permanent Feign Death (Stun)"] = {
96733,
},
["Ferma l'Attacco dei Guardiani"] = {
96734,
},
["Missione Generica Individua Invisibilità 11"] = {
96737,
},
["Contusione Devastante"] = {
96739,
96740,
96742,
96743,
96760,
96761,
97385,
126235,
127480,
131377,
152689,
152697,
152698,
152700,
152701,
152702,
152703,
152708,
156018,
156046,
156088,
156089,
163182,
178493,
217325,
224512,
224664,
245108,
260177,
262004,
272710,
272711,
272712,
272713,
278222,
279848,
286763,
288421,
288496,
310614,
317231,
329908,
355950,
447204,
447232,
447243,
1233583,
1312084,
},
["4.1 - ZG Event - Nessingwary - Summon Big Cat Vehicle"] = {
96747,
},
["Mount Caravan Kodo (Part 04)"] = {
96748,
},
["Evocazione: Kodo Parte 4"] = {
96749,
},
["Call a Pack Kodo 4"] = {
96750,
},
["4.1 - ZG Event Phase - Cat Hunter"] = {
96751,
},
["Maschera della Sacerdotessa Velenosa"] = {
96759,
},
["Segnala alla Guardia d'Onore"] = {
96763,
},
["Colloca Fiori"] = {
96765,
},
["Colpo Adombrato"] = {
96767,
},
["Furnace Fire Visual"] = {
96769,
97407,
97408,
99667,
99669,
},
["Segnala Consigliere Belgrum"] = {
96770,
},
["4.1 - ZG Event - Nessingwary - Big Cat Knockdown"] = {
96773,
},
["4.1 - ZG Event - Nessingwary - Big Cat Root"] = {
96775,
},
["Emosuzione"] = {
96776,
96777,
96778,
119561,
124341,
138693,
143280,
143282,
143283,
143284,
143287,
143288,
143289,
143318,
143319,
143320,
143321,
163586,
165699,
255299,
274977,
292348,
323020,
323043,
341440,
344941,
344944,
372474,
383154,
1301217,
1301224,
1301230,
1301231,
1301232,
1301662,
1301663,
1307526,
1307529,
1307530,
1307531,
1307532,
},
["Attaccante a Sinistra"] = {
96779,
115634,
},
["Segnale per Malfurion Grantempesta"] = {
96787,
},
["Mor'shan Delivery Credit"] = {
96788,
},
["Benedizione della Supplica"] = {
96790,
97559,
126297,
},
["Lancio Veleno"] = {
96797,
107113,
196039,
200751,
224453,
298209,
331842,
423819,
423826,
},
["Visuale Signore Tiki"] = {
96798,
96851,
96853,
97147,
97148,
97236,
97237,
},
["Runa del Fuoco di Xylem"] = {
96801,
96808,
},
["Benedizione di Bethekk"] = {
96802,
},
["Mistura Ribollente"] = {
96804,
},
["Segnale per Malfurion Grantempesta 2"] = {
96805,
},
["Colpisci Incursore in Faccia"] = {
96806,
},
["Malfurion ti Concede le Ali!"] = {
96807,
},
["Visuale Torcia Tiki"] = {
96811,
96994,
97377,
},
["Runa del Gelo di Xylem"] = {
96813,
96814,
},
["Runa dell'Ombra di Xylem"] = {
96815,
96816,
},
["Mini Lich di Landro"] = {
96817,
},
["Cucciolo di Fiera della Notte"] = {
96819,
},
["Annulla Vendetta dello Spirito"] = {
96821,
},
["Missione Generica Individua Invisibilità 12"] = {
96823,
},
["Fuoco della Fornace"] = {
96824,
97375,
100613,
100614,
283529,
},
["Crescita Misteriosa"] = {
96825,
1296484,
},
["Macigni Rotolanti"] = {
96826,
96833,
},
["Rolling Boulders Summon Left"] = {
96827,
},
["Rolling Boulders Summon Center"] = {
96828,
},
["Rolling Boulders Summon Right"] = {
96829,
},
["Rolling Boulders Visual"] = {
96831,
},
["Missione Generica Individua Invisibilità 13"] = {
96832,
},
["Macigno Esplosivo"] = {
96836,
},
["Rolling Boulders Search Effect"] = {
96839,
},
["Rocket Trail"] = {
96840,
},
["Vehicle Passenger 1 Dummy"] = {
96841,
},
["[DND] Interaction Spell"] = {
96843,
96921,
},
["Missione Generica Individua Invisibilità 15"] = {
96845,
98392,
},
["Blue Doll State"] = {
96847,
},
["Contenuti Carrello Giocattolo"] = {
96850,
},
["4.1 - ZG Event - Nessingwary - Summon Big Cat Vehicle - Force"] = {
96852,
},
["Vampata Tiki"] = {
96859,
96861,
},
["[DND] Launch Quest"] = {
96862,
},
["Utilizzo Aquilone"] = {
96864,
97584,
},
["Blue Cauldron Skybeam"] = {
96867,
},
["Green Cauldron Skybeam"] = {
96868,
},
["Red Cauldron Skybeam"] = {
96869,
},
["Kite String (ACW)"] = {
96870,
},
["Fuoco Concentrato"] = {
96872,
96873,
96882,
96883,
96884,
96886,
97212,
97213,
187110,
187112,
195638,
277469,
277470,
278531,
279636,
279637,
},
["Scudo Riflettente 3"] = {
96877,
},
["Peso della Piuma"] = {
96879,
96881,
97117,
},
["Equilibrio Vitale"] = {
96880,
},
["Occhi Tiki"] = {
96885,
},
["Condensatore Variabile a Luce Pulsata"] = {
96887,
97119,
},
["Cure di Squadra"] = {
96888,
96893,
96898,
96899,
96900,
96901,
96902,
96903,
96904,
96905,
},
["Pesce Delizioso"] = {
96894,
96895,
},
["Carne Deliziosa"] = {
96897,
},
["4.1 - ZG Event - Nessingwary - Summon Dirt Mound"] = {
96906,
},
["Gemito del Dolore"] = {
96909,
},
["Smania"] = {
96910,
97126,
193173,
195290,
},
["Punta Velenosa"] = {
96912,
},
["Ombre Roventi"] = {
96913,
150615,
150616,
},
["Fuoco Zanzili"] = {
96914,
96916,
},
["4.1 - ZG Event - Nessingwary - Create Direhammer's Boots"] = {
96915,
},
["Carapace di Tooga"] = {
96919,
},
["Occhi di Occu'thar"] = {
96920,
96931,
96932,
97004,
97005,
},
["Ira di Nemesis"] = {
96922,
},
["Potere Titanico"] = {
96923,
211740,
214938,
},
["Apparato di Khaz'goroth"] = {
96924,
},
["Evocazione: Volatile delle Lame Ardenti"] = {
96925,
},
["4.1 - ZG Event - Nessingwary - Summon Kilnara (Gossip)"] = {
96926,
},
["Benedizione del Modellatore"] = {
96927,
96928,
96929,
},
["4.1 - ZG Event - Nessingwary - Summon Kilnara"] = {
96933,
},
["Benedizione di Khaz'goroth"] = {
96934,
97127,
},
["Sguardo di Occu'thar"] = {
96942,
96946,
97028,
97029,
},
["Telaio del Fato"] = {
96945,
96947,
97129,
97130,
},
["Fenditura Frantumata"] = {
96959,
96964,
96970,
96971,
97320,
},
["Corna di Malorne"] = {
96960,
},
["Raffica a Spirale"] = {
96961,
},
["Focalizzatore Negromantico"] = {
96963,
97132,
},
["The Power of Malorne: Summon Stag"] = {
96965,
},
["Fiammata della Vita"] = {
96966,
97136,
},
["Occhio del Potere Splendente"] = {
96967,
97137,
},
["Distruzione di Occu'thar"] = {
96968,
},
["The Power of Malorne: Stag Light Visual"] = {
96969,
},
["Terreno Sconquassato Animkit"] = {
96974,
},
["Ristabilizzatore della Matrice"] = {
96976,
97138,
},
["Matrice Ristabilizzata"] = {
96977,
96978,
96979,
97139,
97140,
97141,
116591,
},
["Vaso dell'Accelerazione"] = {
96981,
97143,
},
["Scintilla di Tracce Fangose"] = {
96982,
},
["4.1 - ZG Event - RC/GG - Summon Bloodlord Mandokir"] = {
96983,
98003,
98477,
98478,
},
["Ipnotizzato"] = {
96985,
258951,
267825,
471086,
1214598,
1253318,
},
["Curtain of Frost State"] = {
96986,
},
["Esplosione Bestia Poltigliosa"] = {
96989,
},
["The Power of Malorne: Guardian's Staff Lightning"] = {
96990,
},
["The Power of Malorne: Guardian's Staff Launch"] = {
96991,
},
["Sospensione Ritirata"] = {
96993,
},
["Visuale Occhio di Occu'thar"] = {
96995,
},
["Difensore del Campo dei Ribelli"] = {
96998,
96999,
97011,
97828,
97904,
97917,
98023,
98466,
},
["Fiamma Yoga"] = {
97000,
97001,
},
["Chiamata di Anacronos"] = {
97006,
},
["Marchio del Signore del Fuoco"] = {
97007,
97146,
450325,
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
["Suicidio d'Ombra"] = {
97013,
243260,
346847,
},
["Pesca di Gub"] = {
97014,
},
["Cosmetic - Rope (Base -> Right Hand)"] = {
97015,
},
["Vudù Nefasto"] = {
97016,
133892,
133896,
133898,
255775,
258233,
},
["Mangia Cono di Freddo"] = {
97020,
97602,
},
["Ospite Idoneo"] = {
97021,
101039,
101040,
101041,
101042,
101043,
101044,
101045,
101046,
101047,
101513,
},
["Catene di Hakkar"] = {
97022,
97091,
},
["Maschera da Elfa del Sangue"] = {
97026,
},
["Maschera da Elfo del Sangue"] = {
97030,
},
["Visuale Fenditura Frantumata"] = {
97031,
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
["Sunder Rift Periodic Visual Effect"] = {
97036,
},
["Manufatto Maledetto"] = {
97040,
97060,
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
97064,
98958,
410530,
410531,
410532,
410964,
},
["Rompi Manufatto"] = {
97065,
},
["Portale Maledetto"] = {
97081,
},
["Inizializza Visione Anacronos"] = {
97090,
},
["Maschera Paurosa Tiki"] = {
97095,
100315,
},
["Maschera da Orchessa"] = {
97096,
},
["Maschera da Orco"] = {
97097,
228687,
292543,
},
["Totem del Veleno - Raggio Centrale"] = {
97098,
},
["Rubino Pilota Veicolo"] = {
97101,
},
["Dolcetto di Rubino"] = {
97102,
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
470377,
},
["Maschera da Worgen Maschio"] = {
97116,
},
["Sacca di Uova"] = {
97118,
98924,
98955,
99264,
452146,
452251,
452842,
452846,
452847,
452848,
452850,
},
["Portale del Fuoco Attaccante"] = {
97124,
},
["Piuma Fusa"] = {
97128,
98734,
98761,
},
["Grande Maschera Paurosa da Zucca"] = {
97133,
},
["Cappello Pauroso da Strega"] = {
97134,
},
["Aura del Costume da Bambino"] = {
97135,
},
["Maschera Paurosa da Zucca"] = {
97144,
},
["Maschera da Murloc Femmina"] = {
97150,
},
["Clean Up Stink Bomb Quest Credit"] = {
97157,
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
["Generazione Spettro del Fuoco"] = {
97168,
},
["Maschera da Vrykul Maschio"] = {
97169,
},
["Zona Morta"] = {
97170,
97171,
97600,
101360,
135147,
137226,
137227,
137228,
137229,
137230,
137231,
137232,
159952,
},
["Ombre di Hakkar"] = {
97172,
97173,
},
["Powder Keg TEST"] = {
97175,
},
["Gas Verde"] = {
97180,
},
["Filamento di Telaragno"] = {
97182,
97196,
98148,
98149,
98153,
98623,
100535,
},
["Completamento Brame di un Cucciolo"] = {
97188,
},
["hotfixmejjs5"] = {
97200,
},
["Tessitura Bruciante"] = {
97202,
99615,
99616,
99617,
99822,
208498,
212057,
},
["Silver Bullet X-831 Rocket Loop Sound"] = {
97203,
},
["Impatto Esplosivo"] = {
97206,
464382,
464918,
1215025,
1215026,
1215042,
},
["Hovering Animation"] = {
97207,
},
["Hakkar Libero"] = {
97209,
},
["Grimfeather Kill Credit"] = {
97214,
},
["Flusso di Magma"] = {
97225,
97230,
97234,
374485,
374492,
374500,
374505,
392438,
394337,
394338,
394339,
394343,
394349,
394359,
409270,
409271,
409273,
409275,
},
["Corsa nella Razzovia"] = {
97227,
},
["Penna della Regina Alata"] = {
97241,
97324,
100893,
},
["Call the Flock: Summon Goldwing Hawk"] = {
97242,
},
["Urto Lavico"] = {
97243,
337556,
338367,
},
["Call the Flock: Fly"] = {
97249,
},
["Scudo dell'Anima"] = {
97250,
157017,
231388,
232761,
352994,
},
["Evocazione: Anacronos"] = {
97251,
},
["Evocazione: Sorvegliante del Tempo"] = {
97257,
},
["New Class Passive Resource Transform"] = {
97263,
},
["Centrato"] = {
97265,
},
["[DND] Voodoo Zombie - 00"] = {
97266,
98042,
},
["[DND] Voodoo Zombie - 01"] = {
97268,
},
["Call the Flock: Summon Alpine Songbird"] = {
97269,
},
["Call the Flock: Summon Forest Owl"] = {
97270,
},
["[DND] Voodoo Zombie Survivor - 01"] = {
97273,
98044,
},
["[DND] Voodoo Zombie Survivor - 02"] = {
97274,
},
["Call the Flock: Spin"] = {
97280,
},
["Urto Scagliafuoco"] = {
97282,
102306,
223206,
},
["Visuale Ombra"] = {
97285,
},
["Presenza Ultraterrena"] = {
97291,
},
["Aura Timer Inizializzazione"] = {
97292,
},
["[ph] Bwemba Cleanse Serpent Poison Credit"] = {
97295,
},
["[DND] Voodoo Zombie - XX"] = {
97296,
},
["Evocazione: Spirito Distorto"] = {
97297,
97302,
136481,
},
["Sputo di Lava"] = {
97306,
100516,
119433,
119434,
142650,
152183,
152184,
229398,
280439,
392471,
},
["Boss Emote Anachronos 01"] = {
97310,
},
["Boss Emote Anachronos 02"] = {
97311,
},
["Boss Emote Anachronos 03"] = {
97312,
},
["Trasformazione Verme della Lava"] = {
97313,
97562,
},
["Boss Emote Anachronos 04"] = {
97314,
},
["Evocazione: Sequestratore Amani"] = {
97316,
},
["Sequestro"] = {
97318,
177132,
470694,
},
["Prosciuga Essenza dello Spirito"] = {
97321,
},
["Anello DND"] = {
97322,
98383,
98600,
98602,
98609,
98611,
98617,
98621,
98622,
98625,
98627,
98998,
99072,
99111,
99113,
99394,
99406,
99585,
99630,
99636,
99637,
99651,
99797,
},
["Eye of the Inferno Effect"] = {
97325,
},
["Scudo di Fiamme Instabile"] = {
97329,
97333,
},
["Visuale Scudo di Fiamme Instabile"] = {
97331,
},
["Maschera Sacerdote Minore"] = {
97332,
},
["Neutralizza Calderone"] = {
97337,
},
["Campione di Gilda"] = {
97340,
97341,
},
["HMC - Test Spell"] = {
97343,
},
["Venti Intensi"] = {
97344,
},
["Treant in Fiamme"] = {
97345,
},
["Venti Logoranti"] = {
97346,
},
["Orfano Orco in Controllo"] = {
97353,
},
["Ippogrifo Guardiafuoco"] = {
97359,
},
["4.1 - ZG Event - FL/Bam - Summon Venoxis - Force Cast"] = {
97365,
},
["Evocazione: Venti Logoranti"] = {
97366,
},
["4.1 - ZG Event - FL/Bam - Summon Venoxis - Gossip Trigger"] = {
97367,
},
["Attacco del Ragno"] = {
97369,
},
["Rocketway Quest Credit"] = {
97376,
},
["Segnale a Dama Sylvanas"] = {
97381,
},
["Segnale a Dama Sylvanas 2"] = {
97382,
},
["Segnale all'Ambasciatore Solearso"] = {
97384,
},
["Pesta Erbe"] = {
97386,
97603,
},
["Cavallo a Noleggio"] = {
97390,
},
["Steccato del Gruppo da Guerra"] = {
97394,
},
["Usa Palo del Cavallo"] = {
97401,
},
["Palo del Cavallo"] = {
97402,
},
["Segnale a Dama Sylvanas 3"] = {
97413,
},
["Ping Tutti gli Attori II"] = {
97414,
},
["Player Summon Time Watcher"] = {
97415,
},
["Barriera Energetica"] = {
97417,
},
["cavalca Coboldo Avido"] = {
97418,
},
["Boss Emote Anachronos 05"] = {
97419,
},
["Boss Emote Anachronos 06"] = {
97420,
},
["Rimuovi Aura di Scalata dell'Albero (Albero)"] = {
97422,
},
["Evocazione: Coboldo Avido"] = {
97423,
},
["Kilnara Hover"] = {
97428,
97459,
},
["Personaggio Evocazione: Azeroth"] = {
97458,
},
["Has Quest Invis 11"] = {
97468,
},
["Accept Kill Cat? Quest"] = {
97473,
},
["[DND] Complete Quest"] = {
97478,
},
["Falco di Fuoco Purosangue"] = {
97493,
},
["Falco del Vilfuoco"] = {
97501,
},
["Flusso Ristoratore"] = {
97502,
97505,
},
["Bozzolo di Cinertela"] = {
97503,
97535,
97539,
},
["Ritardo Espulsione Super Corta"] = {
97504,
},
["[DND] 4.1 - ZG Event - Flight"] = {
97506,
98026,
},
["Dardo di Veleno Bollente"] = {
97515,
},
["Benedizione di Aessina"] = {
97517,
210633,
},
["Evocazione: Druido di Hyjal Catturato"] = {
97518,
97986,
},
["Incantesimo Impresa Halazzi"] = {
97519,
},
["Has Quest Invis 12"] = {
97522,
},
["Rimuovi Individua Invisibilità Missione 12"] = {
97525,
},
["4.1 - ZG Event - Booty Bay - Ghaliri Aura"] = {
97528,
},
["4.1 - ZG Event - Booty Bay - Ghaliri Aura Pulse"] = {
97529,
},
["4.1 - ZG Event - Booty Bay - Ghaliri Aura Result"] = {
97530,
},
["Abilità di Nalorakk"] = {
97531,
},
["Danni del Bozzolo di Cinertela"] = {
97532,
},
["Boss Emote Anachronos 07"] = {
97533,
},
["Ping Azeroth"] = {
97534,
},
["Pioggia di Lava"] = {
97536,
97544,
97545,
97549,
97551,
97552,
280441,
280443,
280444,
393332,
393333,
395408,
},
["Summon Lava Parasite Timer, NW"] = {
97540,
},
["Summon Lava Parasite Timer, N"] = {
97541,
},
["Summon Azeroth Bunny"] = {
97542,
},
["Summon Lava Parasite Timer, NE"] = {
97543,
},
["Azeroth In Fiamme"] = {
97546,
},
["Evocazione: Azeroth In Fiamme"] = {
97548,
},
["Talk/Say"] = {
97553,
},
["Usa Pirite"] = {
97554,
},
["Pirite"] = {
97555,
},
["Falco di Fuoco Corrotto"] = {
97560,
},
["Evocazione: Custode dell'Ombra"] = {
97561,
100541,
100542,
100543,
100544,
},
["Boss Emote Anachronos 08"] = {
97563,
},
["Trappola di Catene del Custode"] = {
97564,
},
["Trappola di Catene"] = {
97565,
},
["Boss Emote Anachronos 09"] = {
97566,
},
["Boss Emote Anachronos 10"] = {
97567,
},
["Boss Emote Anachronos 11"] = {
97568,
},
["Boss Emote Anachronos 12"] = {
97569,
},
["Boss Emote Anachronos 13"] = {
97570,
},
["Kobold Candle Flame"] = {
97571,
},
["Base Verme della Lava"] = {
97572,
},
["Emote Boss Classe Specifica"] = {
97573,
},
["360 Abilità Difensive"] = {
97574,
},
["Player Summon Big Clone"] = {
97575,
},
["Evocazione: Grande Clone"] = {
97576,
},
["Handle State"] = {
97577,
},
["Lancio Inverso Immagine Speculare II"] = {
97578,
},
["Ping Camera Target"] = {
97580,
},
["Raptor Selvaggio"] = {
97581,
},
["4.1 - ZG Event - Bravo Company Tech"] = {
97582,
},
["Messaggio di Bwemba"] = {
97585,
},
["Catene del Custode"] = {
97586,
97607,
97991,
97994,
97996,
},
["Possesso Bastone di Nozdormu"] = {
97589,
},
["Boss Emote Anachronos 14"] = {
97594,
},
["Boss Emote Anachronos 15"] = {
97595,
},
["Ping Camera II"] = {
97596,
},
["Sguardo dello Spirito Guerriero"] = {
97597,
},
["Aureola"] = {
97598,
120517,
120644,
120692,
120696,
157762,
157795,
161172,
390964,
390971,
449840,
453094,
},
["Alpha Self"] = {
97606,
},
["[DND] 4.1 - ZG Event - FL/Bam - Sick Dwarf"] = {
97608,
},
["Segnala la Sparizione dell'Orfano"] = {
97611,
98288,
98291,
},
["Kite Credit"] = {
97612,
97613,
},
["Ice Cream Credit"] = {
97614,
97615,
},
["Evocazione: Pyrachnis"] = {
97617,
},
["Pyrachnis: Rimuovi Veleno"] = {
97623,
},
["Inizializza Scena di Tarecgosa"] = {
97624,
},
["[DND] 4.1 - ZG Event - Bwemba Ghost Aura"] = {
97625,
},
["[DND] 4.1 - ZG Event - Big Cat Glowing Eyes Aura"] = {
97626,
},
["Vermi del Sangue"] = {
97627,
97628,
97630,
195679,
197531,
198494,
282157,
},
["[DND] 4.1 - ZG Evet - Cat Hunter Spawn Check"] = {
97632,
},
["Evocazione: Tarecgosa"] = {
97633,
98201,
99808,
99871,
100013,
},
["Cucciolo di Fiera Glaciale"] = {
97638,
},
["Utilizzo Veicolo - Sedile 2"] = {
97641,
},
["Boss Emote Tarecgosa 00"] = {
97655,
},
["Utilizzo Veicolo - Sedile 3"] = {
97656,
133312,
},
["Boss Emote Tarecgosa 01"] = {
97657,
},
["Boss Emote Tarecgosa 02"] = {
97658,
},
["Boss Emote Tarecgosa 03"] = {
97659,
},
["Segnala la Sparizione dell'Orfano (H)"] = {
97660,
},
["Bruciato"] = {
97664,
156404,
318090,
323044,
417518,
1262026,
1262045,
1291384,
1301410,
},
["Aura di Completamento"] = {
97669,
},
["Balsamo Incantato"] = {
97670,
},
["Aura Timer Conclusione"] = {
97677,
},
["Forma Felina delle Fiamme"] = {
97678,
},
["Forma Scorpionide delle Fiamme"] = {
97679,
},
["Force Cast Summon Orphan (A)"] = {
97680,
},
["Force Cast Summon Orphan (H)"] = {
97683,
},
["Forza delle Fiamme"] = {
97684,
},
["Evocazione: Lince Amani"] = {
97686,
},
["Flash Freeze Targeting"] = {
97693,
},
["Periodic Ping Aura"] = {
97695,
},
["Ring Out Achievement"] = {
97696,
97697,
},
["Fumo del Vulcano"] = {
97699,
},
["Rabbia di Ragnaros"] = {
97701,
97903,
101107,
101108,
101109,
101110,
},
["4.1 - ZG Event - Bwemba Says [DND]"] = {
97705,
},
["Cosmetic - Swing (High/High Mount/Sit Chair Low)"] = {
97706,
},
["EoE Cutscene Initialize"] = {
97707,
},
["Occhio Eterno"] = {
97708,
},
["Scene Evocazione: Script AURA"] = {
97711,
},
["4.1 - ZG Event - EDL/HH - Summon Zanzil"] = {
97712,
},
["Timer Teletrasporto"] = {
97713,
132032,
132034,
190186,
},
["Flashback Screen Effect"] = {
97715,
},
["Evocazione: Arygos"] = {
97722,
98636,
},
["Teletrasporta Alamorte"] = {
97726,
},
["Teletrasporta Arygos"] = {
97727,
},
["[DND] Voodoo Zombie - 01a"] = {
97728,
98050,
},
["[DND] Voodoo Zombie - 02a"] = {
97731,
},
["Runa della Protezione delle Fiamme"] = {
97732,
97750,
97751,
97761,
97762,
97763,
97764,
97765,
97766,
97767,
97768,
97769,
97770,
97771,
97772,
100336,
100337,
},
["Evocazione: Razziafiamme Slegato"] = {
97733,
},
["Evocazione: Aura di Razziafiamme Slegato"] = {
97734,
},
["Nucleo Instabile"] = {
97735,
360334,
360452,
360453,
360458,
362214,
362216,
369404,
1230601,
1231244,
1231250,
1231251,
1231252,
},
["Ohgan'aka Rope (LH)"] = {
97736,
},
["Ohgan'aka Rope (RH)"] = {
97737,
},
["4.1 - ZG Event - EDL/HH - Summon Zanzil - Force Cast"] = {
97739,
},
["Guida Spirituale"] = {
97749,
136671,
1250818,
1289508,
1293772,
1293784,
},
["Potenziamento Solare"] = {
97752,
211089,
292663,
},
["Interagisci con Runa 1"] = {
97753,
},
["Interagisci con Runa 2"] = {
97754,
},
["Interagisci con Runa 3"] = {
97755,
},
["Interagisci con Runa 4"] = {
97756,
},
["Interagisci con Runa 5"] = {
97757,
},
["Interagisci con Runa 6"] = {
97758,
},
["Flame Protection Runes Extinguished Credit"] = {
97773,
},
["Spruzzo Lavico"] = {
97774,
97775,
},
["Cucciolo di Codafrusta"] = {
97779,
},
["Spararazzi"] = {
97795,
97796,
98311,
230007,
230270,
230342,
230344,
268951,
268959,
269514,
427994,
428000,
},
["Lashtail Hatchling: Bone in Mouth Visual"] = {
97801,
},
["Lashtail Hatchling: Throw Bone"] = {
97803,
},
["Ping Actors"] = {
97804,
285774,
292202,
},
["Lashtail Hatchling Passive"] = {
97809,
},
["Esplosione del Nucleo Solare"] = {
97820,
},
["Tocco del Vuoto"] = {
97821,
171907,
175581,
177303,
252475,
277754,
281184,
286296,
299171,
310956,
310959,
310967,
426298,
1266856,
},
["Wave 1 Aggro Proc"] = {
97848,
},
["Wave 2 Aggro Proc"] = {
97849,
},
["Wave 3 Aggro Proc"] = {
97850,
},
["Wave 4 Aggro Proc"] = {
97851,
},
["Completa Missione DND"] = {
97856,
},
["4.1 - ZG Event - Booty Bay - Warning Booty Bay Quest Complete [DND]"] = {
97859,
},
["4.1 - ZG Event - Cancel Bwemba Aura [DND]"] = {
97864,
},
["Supplicant Channeling (Channel Anim)"] = {
97865,
},
["[DND] Ring Master"] = {
97866,
},
["Wounded Defender Healed Credit"] = {
97867,
},
["Wounded Defender Healing Tracker Proc"] = {
97868,
113376,
120152,
},
["Wounded Defender Heal Tracker Dummy"] = {
97869,
113377,
},
["Boss Emote Arygos 01"] = {
97878,
98657,
},
["Ping Deathwing 01"] = {
97879,
},
["Boss Emote Deathwing 01"] = {
97880,
},
["Boss Emote Deathwing 02"] = {
97881,
},
["Boss Emote Arygos 02"] = {
97883,
98660,
},
["Artigli Ardenti"] = {
97884,
99002,
196126,
401325,
401327,
401330,
401339,
403120,
417928,
424646,
1253519,
1253520,
1253521,
},
["Scudo di Protezione Fiamma Centrale"] = {
97885,
},
["Protezione Ramoantico"] = {
97890,
},
["Melissa (Adarrah) Aura Impresa"] = {
97905,
},
["Mawago (Mannuth) Aura Impresa"] = {
97906,
},
["Tyllan (Brennan) Aura Impresa"] = {
97907,
},
["Micah (Christian) Aura Impresa"] = {
97908,
},
["Arinoth (Darwen) Aura Impresa"] = {
97909,
},
["Kaldrick (Deez) Aura Impresa"] = {
97910,
},
["Lenzo (Fudgerick) Aura Impresa"] = {
97911,
},
["Melasong (Galathryn) Aura Impresa"] = {
97912,
},
["Harald (Gunter) Aura Impresa"] = {
97913,
},
["Relissa (Hollee) Aura Impresa"] = {
97914,
},
["Eulinda (Kyren) Aura Impresa"] = {
97915,
},
["Rosa (Mitzi) Aura Impresa"] = {
97916,
},
["4.1 - ZG Event Phase - Remove"] = {
97918,
},
["Fuoco della Fornace A"] = {
97921,
},
["Ping Deathwing 02"] = {
97923,
},
["Boss Emote Deathwing 03"] = {
97924,
},
["Boss Emote Deathwing 04"] = {
97925,
},
["Boss Emote Deathwing 05"] = {
97926,
},
["Ping All Actors"] = {
97931,
},
["Evocazione: Distruzione di Fuoco"] = {
97935,
},
["[DND] Bwemba Root"] = {
97936,
},
["Trasformazione di Alamorte"] = {
97939,
401539,
},
["Trasformazione di Arygos"] = {
97940,
},
["Fuoco della Torre"] = {
97943,
97944,
},
["4.1 - ZG Event - Bwemba Says - Location [DND]"] = {
97946,
},
["4.1 - ZG Event - Bwemba Says - Location (Bunny)[DND]"] = {
97947,
},
["Riporta la Bandiera"] = {
97952,
},
["Tela Intrappolante"] = {
97955,
97959,
97961,
},
["A Ritual of Flame: Power Bar (Player)"] = {
97956,
},
["Cosmetic Magic Aura"] = {
97960,
},
["Pulsazione Sfiato Termale"] = {
97963,
97966,
97968,
98579,
98586,
98835,
101851,
},
["Sfiato Termale"] = {
97964,
97965,
97967,
98501,
98502,
98575,
98578,
98585,
98833,
98834,
101849,
101850,
462679,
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
432977,
433671,
},
["Il Santuario non Deve Cadere - Evocazione: Malorne"] = {
97976,
},
["Benedizione di Zandalar"] = {
97977,
},
["Attivazione Riquadro Unità Torre d'Assalto"] = {
97982,
},
["Placca Tettonica"] = {
97987,
},
["Scossa Sismica Minore"] = {
97988,
},
["Suicide (No Log, Very Bloody, No Red State)"] = {
97997,
},
["Periodic Bloody Explosion Self Fear Suicide"] = {
97998,
},
["Scintilla di Ragnatela Malvagia"] = {
97999,
},
["Richiamo Ancestrale"] = {
98000,
274738,
302904,
303075,
},
["Getto Fiammeggiante"] = {
98002,
98030,
98031,
98035,
100378,
114684,
114685,
114686,
120320,
120321,
120322,
120353,
127468,
330753,
},
["Difensore di Grom'gol"] = {
98004,
98005,
98009,
98011,
98012,
98013,
98022,
98470,
},
["Sigillo delle Fiamme"] = {
98006,
},
["Totem del Collegamento Spirituale"] = {
98007,
98008,
151175,
151203,
151211,
304273,
304278,
304281,
325174,
},
["Nascita del Vulcano"] = {
98010,
99570,
},
["Sigillo del Gelo"] = {
98015,
},
["Collegamento Spirituale"] = {
98017,
98020,
98021,
110548,
136763,
136765,
144226,
144227,
150771,
151191,
151231,
151293,
151294,
204314,
242479,
398337,
},
["Sigillo della Morte"] = {
98018,
},
["Spezzasigilli"] = {
98024,
98028,
98037,
98039,
},
["Vedi Kalecgos"] = {
98029,
},
["Sorso di Magma"] = {
98034,
},
["Pioggia di Fiamme"] = {
98036,
149386,
149387,
149389,
149396,
153617,
248358,
393569,
393588,
393593,
399690,
},
["Forlorn Spire Assault Credit"] = {
98041,
},
["Fiamma della Vita"] = {
98045,
},
["Fire Druid: Summon Hamuul"] = {
98046,
},
["Fire Druid: Summon Leyara"] = {
98047,
},
["Summon Forlorn Spire Assault Camera"] = {
98048,
},
["Fire Druid: Burn"] = {
98049,
},
["Tempo Atmosferico - Tormenta"] = {
98051,
98062,
},
["Forlorn Spire Assault Phase Timer"] = {
98052,
},
["Teleport: Forlorn Spire, Post Assault"] = {
98053,
},
["Iniezione di Fiamme"] = {
98054,
98059,
},
["Inizializzazione Estrazione d'Emergenza"] = {
98061,
},
["Radici Infuocate"] = {
98064,
98078,
100643,
100658,
},
["Ping 01"] = {
98074,
},
["Gambetta"] = {
98079,
},
["Fire Druid: Summon Hyjal Protector"] = {
98082,
},
["Detonazione Runa della Protezione delle Fiamme"] = {
98085,
},
["Boss Emote Kalecgos 01"] = {
98086,
98689,
},
["Portale Temporaneo verso Hyjal"] = {
98092,
},
["Distruzione Vegetale"] = {
98103,
},
["Summon Portal 00 (MAIN)"] = {
98105,
},
["Soffio di Lylagar"] = {
98106,
98107,
98110,
98111,
},
["Evocazione: Portale 01"] = {
98113,
},
["Evocazione: Ghianda"] = {
98114,
},
["Evocazione: Portale 02"] = {
98116,
},
["Evocazione: Portale 03"] = {
98117,
},
["Evocazione: Portale 04"] = {
98118,
},
["Evocazione: Portale 05"] = {
98119,
},
["Trasformazione del Dragonoide del Crepuscolo"] = {
98120,
},
["Summon Wyrmkin Bunny (MAIN)"] = {
98121,
},
["Arcane Explosion Visual (Large)"] = {
98122,
},
["Summon Wyrmkin Bunny 01"] = {
98127,
},
["Summon Wyrmkin Bunny 02"] = {
98128,
},
["Summon Wyrmkin Bunny 03"] = {
98129,
},
["Summon Wyrmkin Bunny 04"] = {
98130,
},
["Summon Wyrmkin Bunny 05"] = {
98131,
},
["Trasformazione del Mistico della Magia del Crepuscolo"] = {
98134,
},
["Evocazione: Frammento di Rhyolith"] = {
98135,
98136,
},
["Breccia del Giavellotto"] = {
98137,
98139,
99077,
99078,
99101,
99198,
},
["Raggio del Crepuscolo"] = {
98138,
105249,
105263,
107965,
110286,
434145,
},
["Boss Emote Kalecgos 02"] = {
98140,
98690,
},
["Canale del Supplicante"] = {
98141,
},
["Evocazione: Pianta Sferzante del Fuoco"] = {
98144,
98212,
98220,
98298,
},
["[DND] 4.1 - ZG Event - Bwemba Float Aura"] = {
98145,
},
["Evocazione: Elementali di Roccia"] = {
98146,
},
["Emergency Extraction Triggered Script"] = {
98152,
},
["Trappola di Magma"] = {
98159,
98164,
98170,
98171,
98172,
98179,
282038,
284373,
284374,
},
["Aura Fuoco Fatuo per Pulsazione Portale"] = {
98161,
},
["Risposta Portale per Fuoco Fatuo"] = {
98162,
},
["Wyrmkin Pre-Beam Effect"] = {
98163,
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
["Impatto Raggio di Kalecgos"] = {
98173,
},
["Arcane Barrage Visual"] = {
98174,
},
["Eruzione della Trappola di Magma"] = {
98175,
},
["Creazione Copertura Ratto"] = {
98177,
},
["Creazione Ratto"] = {
98178,
},
["Lancio Ratto"] = {
98181,
98216,
128806,
148092,
411630,
411814,
},
["Evocazione: Verme della Lava"] = {
98182,
},
["Evocazione: Imp del Fuoco"] = {
98183,
},
["Evocazione: Aura Imp del Fuoco"] = {
98184,
},
["Ondardente"] = {
98185,
98205,
98206,
98210,
100992,
},
["Portal Closed Credit"] = {
98186,
160712,
},
["Piccola Minaccia per Fuoco Fatuo di Hyjal"] = {
98187,
},
["Fiore del Verme della Lava"] = {
98189,
},
["Dead Anim"] = {
98190,
},
["Polline di Magmolia"] = {
98191,
},
["Aura Guardiana Portale Fatuo"] = {
98193,
},
["Aura Lancio Bomba del Crepuscolo"] = {
98194,
},
["Boss Emote Twilight 01"] = {
98195,
},
["Globo Arcano Fulminatore"] = {
98196,
98199,
},
["Boss Emote Kalecgos Struggle"] = {
98197,
},
["Boss Emote Twilight 03"] = {
98198,
},
["Teletrasporto Tarecgosa"] = {
98200,
},
["Reverse Cast Invis Beam"] = {
98202,
98828,
102532,
102816,
102841,
104558,
105273,
105286,
108021,
108073,
110342,
110991,
111037,
},
["Trasformazione di Tarecgosa"] = {
98203,
98610,
},
["Orso da Battaglia Amani"] = {
98204,
},
["Has Rat"] = {
98208,
},
["Summon Bomb Bunny"] = {
98209,
},
["Aspirazione Viola"] = {
98213,
},
["Purple Lightning Periodic"] = {
98215,
},
["Evocazione: Vite Asfissiante"] = {
98217,
},
["Summon Bomb LIGHTNING Bunny"] = {
98225,
},
["Barra dell'Equilibrio"] = {
98226,
},
["Lascia Arma Secondaria"] = {
98227,
},
["Visuale Impulso della Bomba"] = {
98230,
},
["Impulso della Bomba"] = {
98231,
},
["Esplosione della Testa"] = {
98233,
98235,
},
["Provocazione Attaccante più Vicino"] = {
98234,
},
["Attira Ratto"] = {
98238,
},
["Frenesia del Sangue"] = {
98239,
143440,
143442,
144067,
156093,
156094,
156100,
160227,
167057,
167058,
198388,
203961,
203962,
214789,
216282,
221796,
250556,
250557,
250558,
250559,
253194,
254901,
265069,
268604,
268605,
269093,
277592,
278901,
317672,
378063,
444055,
453919,
467769,
1248073,
1248074,
1255765,
1256272,
1260192,
1260193,
1264342,
1264343,
1270875,
1295071,
1331311,
1331312,
},
["Agguato del Ratto"] = {
98241,
},
["Divora Ratto"] = {
98242,
},
["Stretta Asfissiante: Utilizzo Veicolo"] = {
98243,
},
["Stretta Asfissiante"] = {
98244,
98246,
},
["Concentrazione Leggendaria"] = {
98245,
},
["Immersione Asfissiante"] = {
98248,
},
["Base del Vulcano"] = {
98250,
},
["Ride Vehicle (Bypass Immunities)"] = {
98251,
},
["Concentrazione Epica"] = {
98252,
},
["Concentrazione Rara"] = {
98253,
},
["Concentrazione Pregiata"] = {
98254,
},
["Boss Emote Kalecgos 03"] = {
98257,
98692,
},
["Pillola Amara"] = {
98261,
},
["Tubo di Lava"] = {
98265,
},
["Evocazione: Letto di Morte di Tarecgosa"] = {
98267,
},
["Fame Bruciante"] = {
98268,
98283,
98284,
99200,
196432,
364454,
},
["Rogo di Tarecgosa"] = {
98271,
98425,
},
["Attacco di Tarecgosa"] = {
98273,
},
["Forza Forma Alterata Worgen"] = {
98274,
},
["Impulso Esplosione Bomba"] = {
98278,
},
["Potenza degli Amani"] = {
98279,
98308,
},
["Squartamento Lieve"] = {
98282,
},
["Slancio Minimo"] = {
98292,
},
["Evocazione: Verme di Lava Sotterraneo"] = {
98294,
},
["Ribollente"] = {
98296,
261553,
289449,
300407,
420507,
},
["Evocazione: Avrilla"] = {
98299,
},
["Aura di Uscita Volontaria"] = {
98301,
100227,
},
["Camouflage Impact"] = {
98306,
98312,
},
["Linea di Fuoco"] = {
98315,
98316,
125391,
125392,
125399,
133606,
133607,
133609,
185886,
185897,
288288,
288291,
464431,
466658,
466663,
467419,
467423,
469940,
469943,
469944,
},
["Esplosione Cranica: Carne Sanguinosa"] = {
98328,
},
["Seme Fuso"] = {
98333,
98495,
98497,
98498,
98520,
100141,
},
["Has Quest Invis 13"] = {
98345,
},
["Pulse Quest Invis 13"] = {
98347,
},
["Rimuovi Individua Invisibilità Missione 13"] = {
98349,
},
["Visione Scintille del Cucciolo"] = {
98350,
},
["Summon Attachment Point 1"] = {
98351,
},
["Rimuovi Individua Invisibilità Missione 14"] = {
98353,
},
["Pulse Quest Invis 14"] = {
98354,
},
["[DND] Has Direhammer's Boots"] = {
98356,
},
["Pulse Quest Invis 15"] = {
98362,
},
["Has Quest Invis 15"] = {
98363,
},
["Rimuovi Individua Invisibilità Missione 15"] = {
98364,
},
["Summon Attachment Point 2"] = {
98368,
},
["Sbarramento Selvaggio"] = {
98369,
98370,
98371,
100995,
100996,
},
["Evocazione: Albero Rinato"] = {
98372,
},
["Summon Bunny Force Cast"] = {
98373,
},
["Forma dello Scorpione"] = {
98379,
},
["Gelato dell'Orfano"] = {
98381,
},
["Avvolto!"] = {
98384,
},
["Controllore Forma"] = {
98386,
},
["At One Phase Aura"] = {
98389,
},
["Controllo Blocco"] = {
98399,
143430,
147126,
147130,
},
["Eruzione del Vulcano"] = {
98400,
98402,
},
["Evocazione: Mastino Ardente"] = {
98401,
455476,
},
["Crescita della Ghianda"] = {
98403,
},
["Elemental Ice Cream 1"] = {
98404,
},
["Testa Mozzata di Pinnazzurra"] = {
98414,
},
["The Furnace: Summon Rappelling Bunny"] = {
98428,
},
["The Furnace: Rope Visual"] = {
98429,
},
["The Furnace: Force Rope Visual"] = {
98430,
},
["The Furnace: Cancel Rope Visual"] = {
98431,
},
["At One Initialize"] = {
98432,
},
["Missione Generica Individua Invisibilità 16"] = {
98433,
},
["Essenza di Drago"] = {
98437,
},
["Essenza di Tarecgosa"] = {
98439,
100169,
},
["[DND] Generate Threat"] = {
98442,
},
["Ciclone Ardente"] = {
98443,
},
["Corno per Libagioni dei Vrykul"] = {
98444,
98569,
},
["Intrappolato nell'Ambra"] = {
98445,
},
["Tamburo di Guerra Infestato"] = {
98447,
98556,
},
["Semi Roventi"] = {
98450,
},
["Globi Ardenti"] = {
98451,
98565,
},
["Fuoco Vulcanico"] = {
98462,
98463,
},
["Acido Ustionante"] = {
98471,
99647,
99934,
99974,
165669,
260021,
},
["Velocità Bruciante"] = {
98473,
99414,
},
["Falce delle Fiamme"] = {
98474,
},
["Fiamme Imprevedibili"] = {
98476,
98535,
101165,
101222,
369939,
370901,
370917,
394917,
403834,
403853,
404308,
404363,
404367,
404368,
404383,
},
["Al Guinzaglio"] = {
98479,
103169,
111353,
111354,
111641,
134728,
138549,
145572,
149249,
149250,
151543,
192195,
192196,
192198,
192200,
192214,
192485,
192486,
201792,
201793,
207879,
207892,
226146,
226172,
226182,
226197,
226199,
253251,
261806,
},
["Summon Effect Vehicle"] = {
98480,
},
["Scudo: Arcano Blu"] = {
98481,
},
["Esilio Iniziale"] = {
98482,
},
["Aura di Qualifica"] = {
98486,
},
["Tarecgosa intro Triggered Script"] = {
98487,
},
["Vulcano Acceso"] = {
98493,
},
["Esplosione della Meteora"] = {
98508,
98529,
98817,
},
["Termometro di Tholo"] = {
98511,
},
["How Hot: Northwestern Credit"] = {
98514,
},
["How Hot: Northeastern Credit"] = {
98515,
},
["How Hot: Central Credit"] = {
98516,
},
["Inferno Fuso"] = {
98518,
134664,
147878,
147879,
147880,
147881,
151675,
151680,
151701,
151742,
151744,
151774,
263440,
270021,
346506,
},
["Capture Point Flag Visual - Alliance Controlled"] = {
98519,
},
["How Hot: Northwestern Pool Trigger Aura"] = {
98521,
},
["How Hot: Northeastern Pool Trigger Aura"] = {
98522,
},
["How Hot: Central Pool Trigger Aura"] = {
98523,
},
["Roccia Pericolante"] = {
98524,
127256,
},
["Attenzione: Meteore"] = {
98525,
},
["Capture Point Flag Visual - Horde Controlled"] = {
98527,
},
["Guscio di Tartaruga Estinta"] = {
98533,
},
["Meteore Incendiarie"] = {
98534,
99071,
99073,
99076,
99083,
99133,
99146,
99566,
155158,
175396,
175811,
175814,
420219,
420220,
},
["Capture Point Flag Visual - Alliance Contested"] = {
98543,
},
["Invis Detection Swap"] = {
98544,
},
["Evocazione: Raggio Lunare Grande 24"] = {
98797,
},
["Capture Point Flag Visual - Horde Contested"] = {
98545,
},
["Missione Generica Individua Invisibilità 17"] = {
98546,
},
["Usa Tamburo di Guerra Infestato"] = {
98547,
},
["Evocazione: Scintilla di Rhyolith"] = {
98552,
98553,
},
["Capture Point Flag Visual - Neutral"] = {
98554,
},
["Capture Point Flag - Neutral State"] = {
98555,
},
["Evocazione: Frammento d'Armatura"] = {
98557,
98558,
},
["Ambra Antica"] = {
98560,
},
["Inizializzazione Allineamento"] = {
98563,
},
["Missione Generica Individua Invisibilità 18"] = {
98564,
},
["Cucciolo di Pterrordattilo"] = {
98571,
98576,
98577,
98582,
262800,
262819,
265945,
},
["Globo Ardente"] = {
98583,
98584,
100094,
101223,
},
["Statuetta Vudù"] = {
98587,
98588,
},
["Evocazione: Anren"] = {
98590,
},
["Morte Elementale all'Indietro"] = {
98591,
},
["Raccolta Essenza di Alafatua"] = {
98592,
},
["Rabbia Infernale"] = {
98596,
1231256,
},
["Alignment Skybox Effect"] = {
98599,
},
["Lancio di Kalecgos"] = {
98603,
},
["Prep Trasformazione Clone"] = {
98604,
},
["Protezione Thisalee"] = {
98613,
},
["Protezione Tholo e Anren"] = {
98614,
},
["Segna Posizione"] = {
98616,
},
["Lancio Telato"] = {
98618,
},
["Ali delle Fiamme"] = {
98619,
98624,
98630,
170819,
170820,
221844,
},
["Seme Rovente"] = {
98620,
},
["Ferrospiedo"] = {
98628,
},
["Feather Explosion"] = {
98629,
},
["Impatto del Ferrospiedo"] = {
98633,
},
["Evocazione: Disco di Tarecgosa"] = {
98634,
},
["Rimozione Trasporto Uovo di Falco di Fuoco"] = {
98637,
},
["Uovo di Falco di Fuoco"] = {
98638,
},
["Pozza Ardente"] = {
98639,
98658,
98659,
98714,
181080,
186559,
},
["Periodic Grow"] = {
98640,
},
["The Sanctuary Must Not Fall: Summon Controller"] = {
98644,
},
["The Sanctuary Must Not Fall: Summon Rhyolith"] = {
98645,
},
["Ping Creatore dei Demoni"] = {
98647,
},
["Periodic Ping"] = {
98648,
},
["Helen's Test Spell 2"] = {
98656,
},
["Boss Emote Arygos 03"] = {
98661,
},
["Cura Druido"] = {
98662,
},
["Boss Emote Arygos 04"] = {
98663,
},
["Boss Emote Arygos 05"] = {
98664,
},
["Boss Emote Arygos 06"] = {
98665,
},
["Injured Druid of the Talon Credit"] = {
98666,
},
["Boss Emote Arygos 07"] = {
98667,
},
["Boss Emote Arygos 08"] = {
98668,
},
["Boss Emote Arygos 09"] = {
98669,
},
["Boss Emote Arygos 10"] = {
98670,
},
["Boss Emote Arygos 11"] = {
98671,
},
["Boss Emote Arygos 12"] = {
98672,
},
["Zoccoli di Malorne"] = {
98673,
98674,
},
["The Sanctuary Must Not Fall: Summon Camera"] = {
98677,
},
["Recupero Uovo di Falco di Fuoco"] = {
98680,
},
["Scatola Cinguettante"] = {
98681,
},
["Evocazione: Veicolo di Salvataggio Corvo della Tempesta"] = {
98693,
},
["Boss Emote Kalecgos 04"] = {
98694,
},
["Boss Emote Kalecgos 05"] = {
98695,
},
["Boss Emote Kalecgos 06"] = {
98696,
},
["Boss Emote Kalecgos 07"] = {
98697,
},
["Boss Emote Kalecgos 08"] = {
98698,
},
["Forcecast Summon Storm Crow Rescue"] = {
98699,
},
["Reverse Cast Generic Invisible Beam (DEMON CREATOR)"] = {
98700,
},
["Schianto di Sulfuras"] = {
98703,
98706,
98708,
98710,
98713,
414864,
452156,
458248,
458249,
458743,
},
["Camera Beam Target"] = {
98704,
},
["Interrupt (PBTable)"] = {
98715,
},
["Cavalluccio Marino Sottomesso"] = {
98718,
},
["Player Summon Moonbeams"] = {
98720,
},
["Evocazione: Raggio Lunare Piccolo 01"] = {
98721,
},
["Moonbeam Visual (small)"] = {
98722,
},
["Animazione VolaNuotaCorri"] = {
98723,
},
["Evocazione: Raggio Lunare Piccolo 02"] = {
98724,
},
["Forza Cucciolo di Falco di Fuoco"] = {
98725,
},
["Ping Bottino Uovo di Cucciolo di Falco di Fuoco"] = {
98726,
},
["Guardiano Alato"] = {
98727,
},
["Evocazione: Raggio Lunare Piccolo 03"] = {
98729,
},
["Evocazione: Raggio Lunare Piccolo 04"] = {
98730,
},
["Evocazione: Raggio Lunare Piccolo 05"] = {
98731,
},
["Evocazione: Raggio Lunare Piccolo 06"] = {
98732,
},
["Evocazione: Raggio Lunare Piccolo 07"] = {
98735,
},
["Cucciolo Guardiano"] = {
98736,
},
["Summon Rise Locale"] = {
98738,
},
["Evocazione: Raggio Lunare Piccolo 08"] = {
98739,
},
["Locket A: Summon Valstann"] = {
98741,
},
["Locket A: Summon Rajaxx"] = {
98742,
},
["Individua Invisibilità Missione 29"] = {
98743,
100554,
},
["Locket B: Summon Leyara"] = {
98744,
},
["Locket B: Summon Fandral"] = {
98745,
},
["Locket B: Summon Istaria"] = {
98746,
},
["Locket C: Summon Leyara"] = {
98747,
},
["Locket C: Summon Fandral"] = {
98748,
},
["Reverse Cast Ride (First Available)"] = {
98749,
},
["Evocazione: Raggio Lunare Grande 02"] = {
98751,
},
["Locket A: Summon Controller"] = {
98752,
},
["Evocazione: Raggio Lunare Grande 03"] = {
98755,
},
["Aura Combattimento Falco di Fuoco Addestrato"] = {
98756,
101889,
},
["Evocazione: Falco di Fuoco Addestrato"] = {
98757,
},
["Evocazione: Raggio Lunare Grande 04"] = {
98758,
},
["Locket B: Summon Controller"] = {
98759,
},
["Locket C: Summon Controller"] = {
98760,
},
["Moonbeam Visual (Large)"] = {
98763,
},
["Evocazione: Raggio Lunare Grande 05"] = {
98772,
},
["Evocazione: Raggio Lunare Grande 06"] = {
98773,
},
["Evocazione: Raggio Lunare Grande 07"] = {
98774,
},
["Dilaniato a Morte"] = {
98775,
},
["Evocazione: Raggio Lunare Grande 08"] = {
98776,
},
["Evocazione: Raggio Lunare Grande 09"] = {
98777,
},
["Evocazione: Raggio Lunare Grande 10"] = {
98778,
},
["Evocazione: Raggio Lunare Grande 11"] = {
98779,
},
["Evocazione: Raggio Lunare Grande 12"] = {
98780,
},
["Evocazione: Raggio Lunare Grande 13"] = {
98781,
},
["Annulla Recupero Uovo di Falco di Fuoco"] = {
98782,
},
["Evocazione: Raggio Lunare Grande 14"] = {
98783,
},
["Evocazione: Raggio Lunare Grande 15"] = {
98784,
},
["Evocazione: Raggio Lunare Grande 16"] = {
98785,
},
["Evocazione: Raggio Lunare Grande 17"] = {
98786,
},
["Evocazione: Raggio Lunare Grande 18"] = {
98787,
},
["Evocazione: Raggio Lunare Grande 19"] = {
98788,
},
["Evocazione: Raggio Lunare Grande 20"] = {
98789,
},
["Evocazione: Raggio Lunare Grande 21"] = {
98790,
},
["Evocazione: Raggio Lunare Grande 22"] = {
98791,
},
["Evocazione: Raggio Lunare Grande 23"] = {
98792,
},
["Small Threat Towards Windcaller"] = {
98793,
},
["Evocazione: Assassino Destafiamme"] = {
98794,
},
["Evocazione: Flamewaker Assassin AICast"] = {
98795,
},
["Summon Flamewaker Assassin AICast Periodic"] = {
98796,
},
["Evocazione: Raggio Lunare Piccolo 09"] = {
98798,
},
["Evocazione: Raggio Lunare Piccolo 10"] = {
98799,
},
["Evocazione: Raggio Lunare Piccolo 11"] = {
98800,
},
["Evocazione: Raggio Lunare Piccolo 12"] = {
98801,
},
["Evocazione: Raggio Lunare Piccolo 13"] = {
98802,
},
["Evocazione: Raggio Lunare Piccolo 14"] = {
98803,
},
["Evocazione: Raggio Lunare Piccolo 15"] = {
98804,
},
["Evocazione: Raggio Lunare Piccolo 16"] = {
98805,
},
["Evocazione: Raggio Lunare Piccolo 17"] = {
98806,
},
["Evocazione: Raggio Lunare Piccolo 18"] = {
98807,
},
["Evocazione: Raggio Lunare Piccolo 19"] = {
98808,
},
["Evocazione: Raggio Lunare Piccolo 20"] = {
98809,
},
["Evocazione: Raggio Lunare Piccolo 21"] = {
98810,
},
["Evocazione: Raggio Lunare Piccolo 22"] = {
98811,
},
["Evocazione: Raggio Lunare Piccolo 23"] = {
98812,
},
["Evocazione: Raggio Lunare Piccolo 24"] = {
98813,
},
["Aspetto di Kalecgos"] = {
98814,
},
["Boss Emote Arygos 13"] = {
98815,
},
["Mira del Tiratore"] = {
98818,
},
["Completamento Allineamento"] = {
98820,
},
["Locket C: Fandral Transform"] = {
98821,
},
["Arco Letale"] = {
98822,
},
["Furnace Phase Update"] = {
98825,
},
["Furnace Assault Credit"] = {
98826,
},
["Forma di Corvo di Fuoco"] = {
98827,
},
["Forma di Druido delle Fiamme"] = {
98829,
},
["Cancel Skybox"] = {
98830,
},
["Post-Alignment Phase Aura"] = {
98831,
},
["Disciplines Excluded Aura"] = {
98836,
},
["Piedi Brucianti"] = {
98837,
},
["Vincola Elementale del Fuoco"] = {
98838,
98999,
99044,
},
["Spaventato DND"] = {
98841,
},
["Immunità: Controllo delle Creature, Stordimento, Movimento"] = {
98844,
},
["Drone Hover"] = {
98845,
},
["Fionda Telata"] = {
98847,
448362,
},
["Galleggiante di Vetro"] = {
98849,
},
["Summon Descend Locale"] = {
98850,
99095,
99437,
},
["Sosia"] = {
98852,
98854,
98865,
98866,
168866,
},
["Hate Master's Threat List"] = {
98855,
},
["Camminatore"] = {
98858,
},
["Base Visual"] = {
98860,
},
["Difensore del Campo dei Ribelli - Fallito"] = {
98862,
},
["Spazzafuoco"] = {
98868,
98879,
98884,
98885,
428746,
},
["Suolo Bruciato"] = {
98870,
98871,
131096,
212899,
371504,
371514,
},
["Evocazione: Filatore"] = {
98872,
},
["Ondata di Lava"] = {
98873,
98928,
229313,
229327,
229328,
229396,
375492,
375501,
375535,
402822,
403543,
403556,
407961,
410821,
},
["Ondata di Lava (N)"] = {
98874,
},
["Ondata di Lava (E)"] = {
98875,
},
["Ondata di Lava (O)"] = {
98876,
},
["Evocazione: Tenente"] = {
98878,
},
["Foothold Credit, See Invis, and Phase Switch"] = {
98890,
},
["Bacchetta Magnetica"] = {
98891,
},
["Training Dummy Marker"] = {
98892,
},
["Pioggia Meteorica"] = {
98897,
},
["HMC Dummy Effect Self 2"] = {
98901,
},
["HMC Dummy Effect Self 3"] = {
98902,
},
["HMC Dummy Effect Self 4"] = {
98904,
},
["HMC Dummy Effect Self 5"] = {
98905,
},
["Fumo di Fah Jarakk"] = {
98910,
},
["Figlia della Fiamma"] = {
98912,
},
["HMC Dummy Effect Current Target 2"] = {
98915,
},
["HMC Dummy Effect Current Target 3"] = {
98916,
},
["HMC Dummy Effect Periodic Aura"] = {
98917,
133347,
133365,
133366,
},
["Carica Magnetica"] = {
98919,
399709,
399710,
399711,
399712,
399713,
},
["Missione Generica Individua Invisibilità 19"] = {
98920,
},
["Vera del Punitore"] = {
98921,
},
["Flag Druid Tree, Stage 2 Tracking Quest"] = {
98922,
100553,
},
["Raccolta Valstann"] = {
98923,
},
["Cambia Mani"] = {
98925,
},
["Uccidi Valstann"] = {
98926,
},
["Aria Rovente"] = {
98934,
99859,
},
["Evocazione: Malfurion Grantempesta"] = {
98935,
},
["HMC Dummy Effect Passenger 1"] = {
98936,
},
["HMC Dummy Effect Passenger 2"] = {
98937,
},
["HMC Dummy Effect Vehicle Hierarchy 1"] = {
98938,
},
["Disco di Evocazione: Hallegosa"] = {
98939,
99094,
},
["Evocazione: Generale Taldris Ombroluna"] = {
98941,
},
["Cosmetic - Polymorph Impact (visual only - very large)"] = {
98942,
},
["Evocazione: Disco dei Draghi"] = {
98943,
99098,
},
["Player Cast Disc Summon"] = {
98944,
99096,
},
["HMC Dummy Effect Vehicle Hierarchy 2"] = {
98945,
},
["Disc Evocazione: Aura"] = {
98946,
},
["Eruzione dello Spuntone di Ossidiana"] = {
98947,
98974,
98984,
98986,
},
["Trasformazione di Halegosa"] = {
98948,
},
["Affondo della Scissione"] = {
98951,
98952,
98953,
99012,
},
["Aspirazione del Blu"] = {
98954,
},
["Item - Death Knight T12 Blood 2P Bonus"] = {
98956,
},
["Item - Death Knight T12 Blood 4P Bonus"] = {
98966,
},
["Item - Death Knight T12 DPS 2P Bonus"] = {
98970,
},
["Runa Infuocata"] = {
98971,
99055,
},
["Devastazione d'Ossidiana"] = {
98973,
98979,
},
["Piattaforma"] = {
98975,
230376,
232537,
},
["Visuale Pena di Leyara"] = {
98978,
},
["Invis Pre Visual"] = {
98983,
100153,
},
["Raggio di Potenziamento del Bastone"] = {
98985,
},
["Evocazione: Mostruosità d'Ossidiana"] = {
98987,
},
["Forcecast Summon Obsidian Monstrosity"] = {
98988,
},
["Phase Shift: Foothold Completion"] = {
98990,
},
["Foothold Completion Phase Timer"] = {
98991,
},
["Phase Shift: Foothold Completion + Extra"] = {
98992,
},
["Item - Death Knight T12 DPS 4P Bonus"] = {
98996,
},
["Rimuovi Filamento di Telaragno"] = {
98997,
},
["Tormento Fiammeggiante"] = {
99000,
389144,
389148,
},
["Item - Druid T12 Feral 2P Bonus"] = {
99001,
},
["Tarecgosa Embodiment Beam 00"] = {
99003,
},
["Ali"] = {
99004,
99005,
292875,
315502,
320816,
320818,
362973,
},
["Tarecgosa Embodiment Beam 01"] = {
99006,
},
["Cuorefuoco"] = {
99007,
},
["Tarecgosa Embodiment Beam 02"] = {
99008,
},
["Item - Druid T12 Feral 4P Bonus"] = {
99009,
},
["Tarecgosa Embodiment Beam 03"] = {
99010,
},
["Muro di Fumo"] = {
99011,
311743,
312715,
411614,
411623,
441640,
445872,
},
["Item - Druid T12 Restoration 2P Bonus"] = {
99013,
},
["Invoca Figli"] = {
99014,
99050,
99051,
99054,
99056,
},
["Item - Druid T12 Restoration 4P Bonus"] = {
99015,
},
["Remove Foot Hold Completion Phase on Demon Creator"] = {
99016,
},
["Vincola Inseguitore Elementale del Fuoco 1"] = {
99018,
},
["Item - Druid T12 Balance 2P Bonus"] = {
99019,
},
["Evocazione: Gwen"] = {
99022,
},
["Evocazione: Broll"] = {
99023,
},
["Evocazione: Thassarian"] = {
99024,
192281,
192282,
192283,
222219,
},
["Impulso di Tarecgosa"] = {
99025,
},
["Evocazione: Keeshan"] = {
99027,
274917,
},
["Evocazione: Giraruota"] = {
99028,
},
["Evocazione: Fargo"] = {
99030,
},
["Inizia Evento di Completamento dell'Avamposto"] = {
99031,
},
["Evocazione: Brower"] = {
99032,
},
["Impulso di Tarecgosa Aura 00"] = {
99033,
},
["Impulso di Tarecgosa Aura 01"] = {
99034,
},
["Treant Ardente"] = {
99035,
417666,
},
["Impulso di Tarecgosa 01"] = {
99036,
},
["Scintilla della Bacchetta Magnetica"] = {
99037,
},
["Fiamma"] = {
99039,
99042,
99043,
156605,
156617,
158206,
158237,
158238,
158239,
158241,
162482,
162490,
162901,
162975,
162976,
166396,
168374,
173843,
183757,
188215,
188216,
209855,
216266,
258869,
281978,
430939,
431041,
431089,
431091,
431093,
431100,
431101,
431102,
431109,
431220,
431222,
431224,
431226,
431228,
431230,
431232,
431320,
431340,
431341,
431441,
431477,
432779,
472824,
},
["Anima Magma"] = {
99045,
100406,
100407,
100588,
},
["Vincola Inseguitore Elementale del Fuoco 2"] = {
99046,
},
["Vincola Inseguitore Elementale del Fuoco 3"] = {
99047,
},
["Devastazione Infuocata"] = {
99048,
99052,
},
["Item - Druid T12 Balance 4P Bonus"] = {
99049,
},
["Item - Hunter T12 2P Bonus"] = {
99057,
},
["Item - Hunter T12 4P Bonus"] = {
99059,
},
["Item - Mage T12 2P Bonus"] = {
99061,
},
["Item - Mage T12 4P Bonus"] = {
99064,
},
["Aura Guardiana di Malfurion"] = {
99066,
},
["Item - Paladin T12 Holy 2P Bonus"] = {
99067,
},
["Aura della Runa"] = {
99068,
},
["Fuochi del Paradiso"] = {
99069,
},
["Item - Paladin T12 Holy 4P Bonus"] = {
99070,
},
["Item - Paladin T12 Protection 2P Bonus"] = {
99074,
},
["Fiamme Virtuose"] = {
99075,
258917,
273140,
},
["Fiamma Crepitante"] = {
99088,
99089,
},
["Difesa Fiammeggiante"] = {
99090,
},
["Item - Paladin T12 Protection 4P Bonus"] = {
99091,
},
["Fiamme della Fedeltà"] = {
99092,
},
["Item - Paladin T12 Retribution 2P Bonus"] = {
99093,
},
["Splitting Blow Disarm"] = {
99102,
},
["Evocazione: Palloncino Verde"] = {
99104,
},
["Cosmetic Javelin"] = {
99106,
},
["Melodia Oscura"] = {
99107,
334080,
334081,
335814,
335822,
},
["Melodia Gelida"] = {
99108,
},
["Melodia Pacifica"] = {
99109,
},
["Palloncino Verde degli Orfani"] = {
99110,
99120,
},
["Item - Paladin T12 Retribution 4P Bonus"] = {
99116,
},
["[DND] 4.1 - ZG Evet - Cat Hunter - Abandon Quest"] = {
99121,
},
["Incursione Infuocata"] = {
99122,
99124,
99141,
},
["Imboscata Bruciante"] = {
99127,
},
["Fuoco Divino"] = {
99131,
99132,
},
["Item - Priest T12 Healer 2P Bonus"] = {
99134,
},
["Item - Priest T12 Healer 4P Bonus"] = {
99135,
},
["Fiamma Cauterizzante"] = {
99136,
99152,
99153,
102129,
166727,
374251,
405068,
405098,
414575,
414576,
414577,
},
["Strafe Bunny"] = {
99140,
},
["Crepuscolo Distorto"] = {
99142,
99483,
99502,
},
["Corda del Palloncino"] = {
99143,
},
["Item - Priest T12 Shadow 2P Bonus"] = {
99154,
},
["Item - Priest T12 Shadow 4P Bonus"] = {
99157,
},
["Fiamme Oscure"] = {
99158,
},
["Evocazione: Palloncino Giallo"] = {
99159,
},
["Palloncino Giallo degli Orfani"] = {
99160,
99161,
},
["Evocazione: Palloncino dell'Orda"] = {
99162,
},
["Palloncino dell'Orda degli Orfani"] = {
99163,
99164,
},
["Evocazione: Palloncino dell'Alleanza"] = {
99165,
},
["Palloncino dell'Alleanza degli Orfani"] = {
99166,
99167,
},
["Ferite Brucianti"] = {
99173,
182115,
182180,
314802,
423376,
},
["Item - Rogue T12 2P Bonus"] = {
99174,
},
["Item - Rogue T12 4P Bonus"] = {
99175,
},
["Convalescenza dei Venti"] = {
99176,
99177,
99178,
99179,
101854,
},
["Evocazione: Convalescenza dei Venti"] = {
99183,
99184,
},
["Burnt Tree Visual"] = {
99185,
},
["Futuro in Fiamme"] = {
99186,
},
["Devastazione Bruciante"] = {
99187,
},
["Maestro delle Fiamme"] = {
99188,
},
["Marea di Fiamme"] = {
99189,
},
["Item - Shaman T12 Restoration 2P Bonus"] = {
99190,
},
["Item - Shaman T12 Restoration 4P Bonus"] = {
99195,
},
["Presenza di Tarecgosa"] = {
99197,
},
["Rituale della Fiamma"] = {
99199,
99208,
208873,
427974,
427984,
443727,
443734,
443775,
443824,
443825,
443901,
},
["Summon Enabler"] = {
99201,
},
["100% Threat Reduction"] = {
99203,
},
["Item - Shaman T12 Elemental 2P Bonus"] = {
99204,
},
["Item - Shaman T12 Elemental 4P Bonus"] = {
99206,
},
["Item - Shaman T12 Enhancement 2P Bonus"] = {
99209,
},
["Fuocotempesta"] = {
99212,
},
["Item - Shaman T12 Enhancement 4P Bonus"] = {
99213,
},
["Meteora Fusa"] = {
99215,
99274,
99553,
99554,
100055,
100059,
102109,
102110,
105020,
105021,
105022,
105338,
108832,
110278,
261587,
},
["Engulfing Flames Near Visual"] = {
99216,
422191,
},
["Engulfing Flames Middle Visual"] = {
99217,
},
["Engulfing Flames Far Visual"] = {
99218,
},
["Item - Warlock T12 2P Bonus"] = {
99220,
},
["Imp Bruciante"] = {
99221,
},
["Evocazione: Gestore Albero Bruciato"] = {
99227,
},
["Item - Warlock T12 4P Bonus"] = {
99229,
},
["Rabbiacciaio"] = {
99233,
99371,
},
["Item - Warrior T12 DPS 2P Bonus"] = {
99234,
},
["Attacco Ardente"] = {
99237,
},
["Item - Warrior T12 DPS 4P Bonus"] = {
99238,
},
["Item - Warrior T12 Protection 2P Bonus"] = {
99239,
},
["Item - Warrior T12 Protection 4P Bonus"] = {
99242,
},
["Druido delle Fiamme"] = {
99244,
99245,
99246,
427655,
},
["Stealing Credit"] = {
99249,
},
["Fiammata di Gloria"] = {
99252,
146038,
146039,
153926,
167629,
167630,
177354,
373972,
373973,
373974,
373975,
373976,
373977,
385528,
459453,
459469,
459472,
459475,
459586,
460633,
466040,
466042,
467230,
472030,
474193,
1219245,
1248723,
1253416,
1269224,
1269225,
1271943,
1283787,
1316486,
1316487,
1327684,
1327689,
1327693,
1327702,
1327742,
1327748,
1327749,
},
["Tormentato"] = {
99257,
99489,
130131,
212178,
246115,
312502,
339901,
350123,
350649,
353429,
356598,
1288369,
},
["Frammenti del Tormento"] = {
99259,
99260,
},
["Ondata del Tormento"] = {
99261,
1271743,
},
["Scintilla Vitale"] = {
99262,
},
["Fiamma Vitale"] = {
99263,
1262659,
1263408,
},
["Macigno Fuso"] = {
99265,
99275,
99602,
99603,
175566,
175567,
252731,
252733,
252734,
315978,
315983,
315984,
315985,
332879,
372107,
372108,
372110,
372810,
372811,
372819,
372832,
384472,
384829,
401748,
401753,
401766,
402380,
402429,
402432,
402433,
402434,
402435,
402436,
402438,
402439,
402440,
402441,
402442,
402445,
402446,
402447,
402448,
402449,
1306272,
},
["Rottura della Meteora"] = {
99266,
},
["Meteora Vivente"] = {
99267,
99268,
99269,
99279,
99317,
100277,
100278,
100911,
},
["Sparizione Squalo"] = {
99285,
},
["Offri Torte di Riso Benedette"] = {
99290,
},
["Fiamma Furente"] = {
99292,
388107,
390192,
390197,
428361,
428362,
428363,
428364,
},
["Meteor Impact Additional Missile"] = {
99293,
},
["Nutrimento Baco da Seta"] = {
99294,
},
["Vincolo Arcano"] = {
99295,
},
["Combustibile"] = {
99296,
},
["Teletrasporto Porta Alleanza"] = {
99299,
},
["Teletrasporto Porta Orda"] = {
99300,
},
["Trasformazione Meteora Vivente"] = {
99301,
},
["Frantuma Porta"] = {
99302,
},
["Offri Costolette"] = {
99307,
},
["Cuoci Costolette"] = {
99309,
},
["Macina Riso"] = {
99314,
},
["Esca di Cagnotto"] = {
99315,
},
["AOE Ping"] = {
99320,
99344,
},
["Aura d'Aria di Thrall"] = {
99324,
101161,
},
["Time for Slime: Create Slime Mold Cover"] = {
99325,
},
["Cariche di Fiamma Cauterizzante"] = {
99326,
},
["(Cosmetico) Verme del Fuoco"] = {
99327,
},
["Time for Slime: Create Slime Mold"] = {
99328,
},
["Pioggia Venefica"] = {
99333,
438343,
438353,
438656,
454350,
},
["Sfiletta Pescegatto Gigante"] = {
99334,
},
["Raccolta Piccolo Polpo"] = {
99339,
99340,
},
["Cancel Kessel's Elekk"] = {
99341,
},
["Lame di Baleroc"] = {
99342,
},
["Elemental Bonds (Uldum): Summon Controller"] = {
99345,
},
["Lama dell'Inferno"] = {
99350,
},
["Assalto dell'Inferno"] = {
99351,
143962,
174509,
174510,
174511,
269072,
},
["Lama della Decimazione"] = {
99352,
},
["Assalto della Decimazione"] = {
99353,
309858,
},
["Escargot A Go-Go: Create Snail Cover"] = {
99356,
},
["Escargot A Go-Go: Create Snail"] = {
99357,
},
["Elemental Bonds (Uldum): Power Bar"] = {
99358,
},
["Elemental Bonds (Uldum): Event Trigger Script/Skybox"] = {
99360,
},
["Affamato"] = {
99361,
134667,
142630,
144747,
146498,
152647,
181878,
252322,
280037,
280754,
280824,
310204,
312327,
312328,
313662,
332787,
333726,
334274,
338351,
427602,
439599,
1275705,
1287956,
1307054,
},
["Summon Rise Locale 2"] = {
99366,
},
["Attivatore Verme della Lava"] = {
99367,
},
["Anima Incendiaria"] = {
99369,
},
["Elemental Bonds (Uldum): Summon Whirling Vortex"] = {
99377,
},
["Slow Spin"] = {
99380,
},
["General Trigger 1 on Platform"] = {
99382,
},
["Double Cyclone Visual"] = {
99385,
},
["Rimuovi Esca di Cagnotto"] = {
99387,
},
["Puntamento Vincolo"] = {
99388,
100358,
},
["Vincolo di Nascita"] = {
99389,
99390,
100359,
100360,
},
["Essenza del Blu"] = {
99391,
214653,
},
["Rigenerazione Crepuscolare"] = {
99392,
329414,
339545,
339546,
339547,
1266580,
},
["Detonazione Bruciante"] = {
99400,
136925,
221308,
229083,
258714,
284831,
284846,
289915,
289916,
401525,
401628,
465028,
467571,
467572,
472178,
1309651,
},
["Eruzione di Ghiaccio"] = {
99407,
99408,
163404,
163407,
270023,
},
["Veleno Succhiasangue"] = {
99411,
},
["Elemental Bonds (Uldum): Summon Thrall"] = {
99415,
},
["Grom'gol Defender - Failed"] = {
99420,
},
["Cattura Gambero"] = {
99424,
},
["Aura Cavalcatura Gambero"] = {
99425,
},
["Nube Incendiaria"] = {
99426,
99427,
},
["Mostra Giovane Boccaferro"] = {
99429,
},
["Nutrimento Stramby"] = {
99431,
},
["Intensità Bruciante"] = {
99432,
100399,
100412,
207906,
207907,
215813,
215815,
215816,
282041,
},
["Essenza del Verde"] = {
99433,
},
["Fisherman's Hat State"] = {
99434,
},
["Esca di Grimnur"] = {
99435,
},
["Cancel Grimnur's Bait"] = {
99436,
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
["Cancel Crayfish Catch"] = {
99451,
99466,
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
["Potenza Fiammeggiante"] = {
99461,
99462,
100532,
100636,
},
["Sputo Bollente"] = {
99463,
},
["Muta"] = {
99464,
99465,
99504,
100836,
100839,
142651,
146889,
268301,
288527,
1307117,
},
["[DND] Poisoned Adventurer Sparkles"] = {
99467,
},
["Mod Aura Vision - Quest Zone Specific 1"] = {
99468,
},
["Remove Mod Aura Vision - Quest Zone Specific 1"] = {
99470,
},
["Craving Crayfish: Create Stonebull Crayfish Cover"] = {
99471,
},
["Craving Crayfish: Create Stonebull Crayfish"] = {
99473,
},
["Creazione Esca-matic Gnomesca"] = {
99474,
},
["4.1 - ZG Event - Abandon Quest 01 [DND]"] = {
99475,
},
["Bacio della Vedova"] = {
99476,
99506,
1283623,
},
["Offri Razione"] = {
99479,
},
["Sleep (Ultra-High Priority)"] = {
99480,
},
["Portale di Ritorno"] = {
99481,
99482,
},
["Looping Stand Anim Kit, Variant 3"] = {
99484,
102428,
},
["Looping Stand Anim Kit, Variant 4"] = {
99485,
102427,
},
["Raccolta Pollo"] = {
99486,
99487,
114668,
},
["Nexus Phase Shift"] = {
99488,
},
["Raggio di Gelo"] = {
99490,
134313,
134315,
134316,
134318,
134319,
134984,
170520,
191555,
205021,
208141,
232279,
269748,
377112,
377114,
377115,
377116,
},
["Consegna Birra"] = {
99491,
},
["Cancel Beer Delivery"] = {
99492,
},
["Cancel Beer Delivery (targeted)"] = {
99493,
},
["Fascio d'Ombra"] = {
99494,
173202,
173203,
173205,
173314,
186781,
246540,
320014,
331765,
},
["Summon Beam Stalker"] = {
99499,
99501,
},
["Apertura Pigna di Mulgore"] = {
99500,
},
["Alza Lava"] = {
99503,
},
["(Cosmetico) Piuma Fusa"] = {
99507,
},
["Lancio Rana"] = {
99508,
332533,
332537,
346389,
},
["Simula Presenza Alleanza"] = {
99511,
},
["[DND] Throw Frog - Credit"] = {
99513,
},
["Macina Grano"] = {
99514,
},
["Conto alla Rovescia"] = {
99515,
99516,
99517,
99518,
99519,
133933,
322436,
338309,
342689,
342891,
363644,
382003,
394884,
417579,
439894,
},
["Scegli Patate Perfette"] = {
99520,
},
["Seleziona Spezie Saporite"] = {
99521,
},
["Trova Pesce Fresco"] = {
99522,
},
["Trova Tacchino Fresco"] = {
99523,
},
["[DND] Give Frog"] = {
99524,
},
["[DND] Give Decoy Kit"] = {
99525,
},
["Evocazione: Potenza Fiammeggiante"] = {
99528,
},
["Evocazione: Nube Incendiaria"] = {
99529,
},
["Mantello di Pelle Malvagio"] = {
99535,
},
["Mantello di Pelliccia Malvagio"] = {
99536,
},
["Cappa di Telardente Malvagia"] = {
99537,
},
["Evocazione: Zampillo di Lava"] = {
99538,
},
["Anello con Zaffiro Malvagio"] = {
99539,
},
["Vera d'Ambra Malvagia"] = {
99540,
},
["Anello con Sigillo di Rubini Malvagio"] = {
99541,
},
["Collana di Zaffiri Malvagia"] = {
99542,
},
["Pendente d'Ambra Malvagia"] = {
99543,
},
["Girocollo di Rubini Malvagio"] = {
99544,
},
["Trasformazione in Iniziata dell'Artiglio di Fuoco"] = {
99550,
100350,
},
["Zampillo di Lava"] = {
99552,
},
["Evocazione: Zampilli di Lava"] = {
99555,
},
["Portale dei Druidi"] = {
99556,
99664,
},
["Teletrasporto per le Terre del Fuoco"] = {
99557,
100056,
},
["Prigione Crepuscolare"] = {
99561,
},
["(Cosmetico) Portale del Fuoco"] = {
99564,
},
["Aura Prevenzione Potenza Fiammeggiante"] = {
99565,
},
["Eruzione Fusa"] = {
99572,
99573,
99580,
99581,
99582,
148139,
148147,
200481,
200509,
200591,
207292,
207294,
270365,
274005,
274012,
306788,
306789,
306794,
306820,
306898,
306899,
306900,
307205,
346209,
346210,
346212,
359051,
374366,
374367,
375547,
375557,
378141,
378828,
403101,
403110,
403112,
406593,
406594,
428971,
428988,
428991,
432277,
},
["Timeless Orb Creation Effect"] = {
99577,
},
["Prole Cenariana"] = {
99578,
},
["Dardo Fuso"] = {
99579,
},
["Sputo Fuso"] = {
99583,
99584,
151300,
151301,
402989,
402992,
402994,
404721,
407023,
411119,
411417,
411692,
411693,
411695,
411697,
},
["Seme delle Fiamme"] = {
99587,
99588,
99589,
424504,
424505,
424507,
},
["Permesso"] = {
99594,
306614,
306671,
306674,
},
["Imposta Rimpiazzo Animazione Alysrazor"] = {
99595,
},
["Attrazione Bruciante"] = {
99598,
99599,
99614,
},
["Evocazione: Elementali del Fuoco"] = {
99600,
99601,
225168,
225170,
225176,
225177,
},
["Giro di Alysrazor"] = {
99604,
},
["Raffica Fusa"] = {
99611,
100069,
100070,
100071,
100072,
100073,
100074,
100075,
121181,
121182,
138651,
150474,
150475,
150682,
166817,
166818,
166820,
166821,
167053,
449444,
449446,
449448,
449449,
449470,
449471,
457503,
457525,
457526,
457562,
},
["Riflesso della Luna"] = {
99619,
},
["Phoenix Down"] = {
99620,
99738,
},
["Spararatti di Spezzaselce"] = {
99621,
99623,
100587,
},
["Flintlocke's Woodchucker (DND)"] = {
99622,
},
["Scoiattolo Volante"] = {
99624,
},
["Raggio del Globo Eterno"] = {
99627,
101026,
},
["Aura d'Acqua di Thrall"] = {
99628,
},
["Balzo Sprezzante"] = {
99629,
99633,
99646,
107526,
130188,
130189,
469646,
469773,
472052,
472053,
472054,
472081,
1253270,
1283244,
1283247,
1296448,
},
["Timeless Orb Impact Effect"] = {
99632,
},
["Holy Nova Visual (Base)"] = {
99634,
},
["Elemental Bonds (Vashj'ir): Summon Controller"] = {
99635,
},
["Elemental Bonds (Vashj'ir): Power Bar"] = {
99642,
},
["Timeless Eye Invisibility Detection 15"] = {
99645,
},
["Fiamme Reattive"] = {
99649,
99650,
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
["Elemental Bonds (Vashj'ir): Summon Thrall (Event A)"] = {
99661,
},
["Teletrasporto a Ricrescita da Terre del Fuoco"] = {
99662,
},
["Cucciolo d'Orso di Hyjal"] = {
99663,
101673,
},
["Elemental Bonds (Vashj'ir): Summon Varian (Event A)"] = {
99665,
},
["Elemental Bonds (Vashj'ir): Generic Swim Anim Overrides"] = {
99666,
},
["Pianta Sferzante Cremisi"] = {
99668,
},
["Teletrasporto di Tarecgosa"] = {
99670,
},
["Fire Hawk Exit Blackout"] = {
99672,
},
["Teletrasporto di Ritorno alla Fornace"] = {
99673,
},
["Torna alla Fornace"] = {
99674,
},
["Elemental Bonds (Vashj'ir): Summon Thrall (Event B)"] = {
99675,
},
["Elemental Bonds (Vashj'ir): Summon Aggra (Event B)"] = {
99676,
},
["Elemental Bonds (Vashj'ir): Summon Male Orc Kid (Event C)"] = {
99677,
},
["Elemental Bonds (Vashj'ir): Summon Female Orc Kid (Event C)"] = {
99678,
},
["Elemental Bonds (Vashj'ir): Summon Thrall (Event C)"] = {
99679,
},
["Elemental Bonds (Vashj'ir): Summon Aggra (Event C)"] = {
99680,
},
["Martelfato"] = {
99681,
1229317,
},
["Elemental Bonds (Vashj'ir): Summon Doomhammer (Event A)"] = {
99682,
},
["Elemental Bonds (Vashj'ir): Camera Channel"] = {
99683,
},
["Maree Irritanti"] = {
99688,
286680,
},
["Salva Aggra"] = {
99689,
},
["Ora di Cena"] = {
99693,
99694,
335105,
347399,
},
["See Kurdran in Kirthaven [Internal Only]"] = {
99696,
},
["Elemental Bonds (Vashj'ir): Summon Aggra (Event D)"] = {
99697,
},
["Elemental Bonds (Vashj'ir) - Dream State"] = {
99698,
},
["Elemental Bonds (Vashj'ir): Summon Thrall (Event D)"] = {
99701,
},
["Elemental Bonds (Vashj'ir): Summon Hydrius (Event D)"] = {
99703,
},
["Prostratevi dinanzi alla Fiamma!"] = {
99705,
},
["Energia Magica Fluttuante"] = {
99709,
99941,
},
["Portale per Ibernia"] = {
99710,
},
["Sessile"] = {
99716,
},
["Evocazione: Prole Vorace"] = {
99723,
100363,
},
["Salta"] = {
99724,
99726,
281052,
281550,
281553,
},
["Semi delle Fiamme"] = {
99727,
99728,
99729,
},
["Richiamo di Mylune"] = {
99732,
100155,
},
["(Cosmetico) Madre della Stirpe Fiammeggiante"] = {
99734,
},
["Canalizzazione Oggetto Terre del Fuoco"] = {
99750,
},
["Rituale delle Fiamme"] = {
99751,
99759,
316087,
316090,
316092,
},
["Fiamme del Falco di Fuoco"] = {
99752,
99762,
99802,
99804,
},
["Folata Fiammeggiante"] = {
99756,
99757,
},
["Piccolo Uomo di Paglia"] = {
99767,
},
["Boss Emote Tarecgosa 04"] = {
99774,
},
["Morte Imminente"] = {
99781,
},
["Vortice Bruciante"] = {
99793,
99794,
1296400,
1296401,
},
["Fiamma di Fandral"] = {
99795,
99796,
},
["Camera Switch"] = {
99799,
},
["Player Trophy Initialize"] = {
99805,
99869,
},
["Ping Tarecgosa"] = {
99806,
99874,
},
["Magicafiamma"] = {
99807,
99809,
134234,
134235,
},
["Chele delle Fiamme"] = {
99811,
99812,
100768,
100769,
},
["Distruzione Cloni"] = {
99815,
99873,
},
["Tornado Bruciante"] = {
99816,
99817,
},
["Riflusso Magico"] = {
99819,
},
["Richiamo di Mylune - Evocazione: Creatura"] = {
99820,
},
["Scotta Troppo!"] = {
99821,
409873,
},
["Braccia Spezzate"] = {
99832,
},
["Lancio Trappola della Prigione di Cristallo"] = {
99836,
},
["Effetto Trappola della Prigione di Cristallo"] = {
99837,
},
["Lancio Trappola Incendiaria"] = {
99839,
},
["Perforazione Magmatica"] = {
99840,
99841,
99842,
100003,
},
["Sfregio Fiammeggiante"] = {
99843,
99844,
},
["Cosmetic - Chains (Felbeast)"] = {
99858,
},
["Dagli Abissi Fangosi"] = {
99866,
},
["Anello di Fuoco Lavico"] = {
99870,
},
["Filamento di Cinertela"] = {
99879,
},
["Evocazione: Alexstrasza"] = {
99880,
399759,
},
["Evocazione: Nozdormu"] = {
99883,
},
["Fiamma Distante"] = {
99899,
},
["Summon Whole Cast And Phase Shift"] = {
99900,
108994,
109918,
},
["Zero Potenza + Zero Rigenerazione"] = {
99905,
118357,
},
["Levatemeli di Dosso!"] = {
99906,
99909,
},
["Bacio Cremisi"] = {
99910,
99911,
},
["Rivestimento Indistruttibile"] = {
99913,
},
["Lancio del Tronco"] = {
99915,
193346,
203689,
400788,
400796,
},
["Incendia Elementale"] = {
99916,
},
["Energia Completa Alysrazor"] = {
99920,
},
["Trasformazione in Falco dell'Artiglio di Fuoco"] = {
99923,
},
["Rimozione Trasformazione in Falco dell'Artiglio di Fuoco"] = {
99924,
},
["Potenza Massima"] = {
99925,
138729,
138734,
138738,
138749,
207972,
207973,
207974,
207975,
207976,
207977,
339315,
339317,
339318,
339319,
},
["Ondeggiamento delle Mele"] = {
99926,
},
["[DND] Dousing Agent - Quest Credit"] = {
99930,
},
["Annulla Aura Ali delle Fiamme"] = {
99932,
},
["Annullamento Multiplo Aura Piuma Fusa"] = {
99933,
},
["Squarcio Lacerante"] = {
99936,
99937,
280569,
},
["Impatto del Tronco"] = {
99938,
193347,
203688,
},
["Rottura del Suolo"] = {
99944,
},
["Duro Grugno"] = {
99945,
99947,
99948,
100129,
},
["Evocazione: Porta dell'Ombra"] = {
99949,
99950,
},
["Cancel Shadow Gate Debuffs"] = {
99954,
},
["Elemental Bonds (Deepholm): Summon Controller"] = {
99955,
},
["Elemental Bonds (Deepholm): Power Bar"] = {
99961,
},
["Cova Uova di Cinertela"] = {
99967,
},
["Costume da Zucca Malefica"] = {
99976,
},
["Baneling"] = {
99982,
131650,
},
["Elemental Bonds (Deepholm): Summon Thrall (Event D)"] = {
99983,
},
["Chele Tiepide"] = {
99984,
99987,
},
["Trampolino"] = {
99985,
},
["Bersaglio Lancia"] = {
99988,
},
["Getto Instabile"] = {
99990,
287564,
341198,
},
["Iniezione di Irrequieti"] = {
99991,
},
["Cinertela"] = {
99992,
99994,
100017,
},
["Sangue Ardente"] = {
99993,
137976,
},
["Prevenzione Cinertela"] = {
99995,
},
["Aura Infuocata"] = {
99997,
464532,
},
["Elemental Bonds (Deepholm): Thrall Explosion"] = {
100004,
},
["Spear Visual"] = {
100005,
},
["Elemental Bonds (Deepholm): Thrall Explosion 2"] = {
100006,
},
["Evocazione: Ragnetti Cinertela"] = {
100009,
},
["Adotta un Cucciolo"] = {
100018,
},
["Adotta 10 Cuccioli"] = {
100019,
},
["Morso Brioso"] = {
100020,
},
["Aura Berserk di Alysrazor"] = {
100021,
},
["Aura Berserk di Alysrazor 2"] = {
100022,
},
["Annullamento Vincolo"] = {
100023,
100362,
},
["Recupera Lancia"] = {
100026,
},
["Rasoio di Alysra"] = {
100029,
100038,
},
["Incantesimo Test"] = {
100037,
},
["Missione Generica Individua Invisibilità 22"] = {
100044,
},
["Boss Emote Tarecgosa Death"] = {
100045,
},
["Seta Bruciante"] = {
100048,
},
["Summon Baneling"] = {
100053,
100054,
},
["Porta di Ragnatela"] = {
100062,
},
["Devozione Furiosa"] = {
100064,
},
["Hyjal Bear Cub Bounce Effect"] = {
100067,
},
["Schiaffo a Sinistra"] = {
100076,
100090,
},
["Schiaffo a Destra"] = {
100078,
100091,
},
["Solletico"] = {
100082,
100092,
},
["Respinta Destra"] = {
100084,
139954,
},
["Respinta Sinistra"] = {
100085,
139953,
},
["Respinta Avanti"] = {
100086,
281171,
},
["Respinta Indietro"] = {
100087,
462804,
},
["Generic Dummy Cast"] = {
100088,
},
["Ardore!"] = {
100093,
},
["Sbarramento Infuocato"] = {
100095,
},
["Evocazione: Prole Ardente"] = {
100096,
},
["Molten Egg Trash Call"] = {
100097,
100098,
},
["Alysrazor Cosmetic Egg Xplosion"] = {
100099,
},
["Palla di Fuoco Magnetica di Ricket"] = {
100100,
},
["Tormentato dalle Fiamme"] = {
100102,
100247,
},
["Taglio Furioso"] = {
100130,
187342,
202539,
221170,
231824,
},
["Tormento Ardente"] = {
100136,
100797,
100799,
100802,
},
["Aggro Demon Creator"] = {
100142,
135995,
},
["Fiamma Intensa"] = {
100144,
100150,
},
["Radici Ardenti"] = {
100146,
100555,
100556,
100559,
},
["Mylune's Call - Summon Butterflies"] = {
100148,
},
["Mylune's Call - Summon Bunnies"] = {
100149,
},
["Mylune's Call - Summon Deer"] = {
100151,
},
["Benedizione della Madre Roccia"] = {
100152,
},
["Urto Fiammeggiante"] = {
100156,
205828,
205829,
},
["Potenza della Fusione"] = {
100157,
100158,
},
["Sussurro Tarecgosa 00"] = {
100159,
},
["Tormento Bruciante"] = {
100165,
100166,
136071,
136072,
136073,
136074,
326792,
326796,
426535,
},
["Sospettoso"] = {
100167,
172662,
172705,
193448,
354061,
},
["Elemental Bonds (Deepholm): Summon Therazane Controller"] = {
100168,
},
["Mondo in Fiamme"] = {
100171,
203280,
422061,
422172,
422185,
422187,
422188,
422189,
422190,
422192,
422193,
422232,
422234,
422242,
422243,
422495,
457441,
457586,
464411,
464412,
464413,
464414,
467394,
},
["Destafiamme"] = {
100191,
},
["Forma Tauren"] = {
100200,
},
["Evocazione: Inferno Strisciante"] = {
100220,
},
["Inferno Strisciante"] = {
100221,
100222,
100223,
100237,
},
["Aura Principale di Inferno Strisciante"] = {
100224,
},
["Sentiero della Terra"] = {
100225,
},
["Elemental Bonds (Deepholm): Summon Path of Earth Vehicle"] = {
100226,
},
["Salto dei Druidi delle Fiamme"] = {
100228,
},
["Portale Leggendario (Cosmetico)"] = {
100233,
},
["Trasformazione Felina del Salto dei Druidi delle Fiamme"] = {
100234,
},
["Rimozione Trasformazione Felina del Salto dei Druidi delle Fiamme"] = {
100235,
},
["Cancel Form"] = {
100236,
},
["Vulnerabilità della Trappola di Magma"] = {
100238,
},
["Stand Anim w/ No Variants - low priority"] = {
100241,
},
["Mutaforma"] = {
100242,
100937,
182519,
228545,
},
["Teleport Player to NEXUS LEGENDARY"] = {
100244,
},
["Ramo di Nordrassil Boss (Cosmetico)"] = {
100255,
},
["Torrente di Fuoco"] = {
100262,
100264,
100267,
151887,
151889,
151890,
151892,
1265992,
},
["Carapace Rotante"] = {
100263,
100273,
126820,
126821,
139178,
139182,
147427,
147429,
147570,
147571,
147590,
147591,
202291,
202292,
250212,
250213,
394701,
394707,
424744,
424746,
427189,
427190,
454375,
454377,
1291759,
1291777,
1291916,
1291917,
1291918,
1291919,
1296061,
1296062,
1296070,
},
["Legendary Dummy Cast"] = {
100266,
},
["Teletrasporto: Breccia Abissale"] = {
100268,
},
["Difensore Benedetto di Nordrassil"] = {
100274,
100275,
100276,
100298,
100325,
},
["Effetto Pompato"] = {
100309,
},
["Trasformazione (Malfurion)"] = {
100310,
},
["Trasformazione (Hamuul)"] = {
100311,
},
["Immersione Gambe"] = {
100312,
},
["Elemental Bonds (Vashj'ir): Summon Hydrius (Opening)"] = {
100313,
},
["Elemental Bonds (Vashj'ir): Summon Hydrius Controller"] = {
100314,
},
["Cappello Magico"] = {
100320,
},
["Cappello a Punta Sofisticato"] = {
100321,
},
["Fissazione Fusa"] = {
100324,
},
["Ramo di Nordrassil Vittoria (Cosmetico)"] = {
100326,
},
["Create Caster Legendary Phase 1"] = {
100327,
},
["Famiglio Felino"] = {
100330,
},
["Sparkle Hands"] = {
100331,
145496,
},
["Destriero da Guerra Malvagio"] = {
100332,
},
["Lupo da Guerra Malvagio"] = {
100333,
349823,
349824,
},
["Igneous Depths Area Credit"] = {
100334,
},
["Interagisci con Runa 7"] = {
100338,
},
["Interagisci con Runa 8"] = {
100339,
},
["Attivazione Generatore"] = {
100341,
},
["Attira Signore del Fuoco"] = {
100342,
100344,
100345,
},
["Canzone Festiva"] = {
100343,
100348,
},
["Cura alle Gambe"] = {
100346,
},
["Annullamento Difensore Benedetto di Nordrassil"] = {
100347,
},
["Soppressione Rigenerazione Immediata"] = {
100364,
},
["Cibo dell'Abbondanza"] = {
100365,
100374,
100376,
100379,
},
["Elemental Bonds (Deepholm): Thrall Stone Explosion A"] = {
100366,
},
["Bevanda dell'Abbondanza"] = {
100367,
},
["Elemental Bonds (Deepholm): Thrall Stone Explosion B"] = {
100369,
},
["Elemental Bonds (Deepholm): Thrall Stone Explosion C"] = {
100370,
},
["Elemental Bonds (Deepholm): Thrall Stone Explosion D"] = {
100371,
},
["Vincola Turbinio Elementale del Fuoco"] = {
100380,
},
["Evocazione: Pozzo Lunare"] = {
100393,
100612,
100622,
100623,
100638,
},
["[DND] Summon Gift"] = {
100396,
},
["[DND] Burning"] = {
100397,
100398,
432508,
434060,
},
["Aggiungi Personaggi a Elenco Minaccia"] = {
100400,
100401,
140744,
},
["Benedizione del Pozzo Lunare"] = {
100403,
},
["[DND] Fireball"] = {
100404,
100405,
},
["Stabilizzato"] = {
100410,
},
["Elemental Bonds (Firelands): Air Beam"] = {
100417,
},
["Elemental Bonds (Firelands): Water Beam"] = {
100419,
},
["Elemental Bonds (Firelands): Earth Beam"] = {
100421,
},
["Elemental Bonds (Firelands): Fire Beam 4"] = {
100422,
},
["Motivazione Bruciante"] = {
100423,
},
["Elemental Bonds (Firelands): Fire Beam 3"] = {
100428,
},
["Elemental Bonds (Firelands): Fire Beam 2"] = {
100429,
},
["Elemental Bonds (Firelands): Fire Beam 1"] = {
100430,
},
["Fendente Fiammeggiante"] = {
100431,
147702,
},
["Elemental Bonds (Firelands): Summon Controller"] = {
100432,
},
["Elemental Bonds (Firelands): Power Bar"] = {
100439,
},
["Aura Difensore Ferito Curato"] = {
100444,
},
["Elemental Bonds (Firelands): Air Totem Arrow"] = {
100448,
},
["Sulfuras"] = {
100455,
100456,
},
["Azione Disciplinare"] = {
100457,
1256562,
1256631,
},
["Minaccia più Vicino"] = {
100462,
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
["Elemental Bonds (Firelands): Water Totem Arrow"] = {
100469,
},
["Elemental Bonds (Firelands): Earth Totem Arrow"] = {
100470,
},
["Elemental Bonds (Firelands): Fire Totem Arrow"] = {
100471,
},
["Attivatore Estensione Gelida"] = {
100472,
},
["Piazzamento Focalizzatore di Rhyolite Cupo"] = {
100475,
},
["Evocazione: Estensione Gelida"] = {
100476,
},
["Trasformazione: Focalizzatore di Rhyolite Carico"] = {
100477,
},
["Estensione Gelida"] = {
100478,
100479,
100503,
100567,
},
["Aura di Fuoco di Thrall"] = {
100480,
},
["Focalizzatore di Rhyolite Carico"] = {
100481,
},
["Elemental Bonds (Firelands): Summon Thrall (Air)"] = {
100482,
},
["Whisper Timer Aura"] = {
100786,
},
["Elemental Bonds (Firelands): Summon Thrall (Water)"] = {
100485,
},
["Elemental Bonds (Firelands): Summon Thrall (Earth)"] = {
100486,
},
["Elemental Bonds (Firelands): Summon Thrall (Fire)"] = {
100487,
},
["Piazzamento Focalizzatore di Pietrardente Cupo"] = {
100488,
},
["Piazzamento Focalizzatore Chitinoso Cupo"] = {
100489,
},
["Seme di Malfurion"] = {
100490,
},
["Piazzamento Focalizzatore di Piroguscio Smussato"] = {
100491,
},
["Elemental Bonds (Firelands): Summon Thrall (Flesh)"] = {
100492,
},
["Splendore della Natura"] = {
100494,
320668,
392288,
},
["Bengala Magmatico"] = {
100495,
},
["Trasformazione: Focalizzatore di Pietrardente Carico"] = {
100496,
},
["Trasformazione: Focalizzatore di Piroguscio Carico"] = {
100497,
},
["Trasformazione: Focalizzatore Chitinoso Carico"] = {
100498,
},
["Focalizzatore di Pietrardente Carico"] = {
100499,
},
["Focalizzatore di Piroguscio Carico"] = {
100500,
},
["Focalizzatore Chitinoso Carico"] = {
100501,
},
["Evocazione: Ragno Innaturale"] = {
100504,
100624,
100760,
100788,
},
["Dono di Malfurion"] = {
100507,
},
["Teletrasporto: Terre del Fuoco"] = {
100508,
},
["Teletrasporto: Uldum"] = {
100509,
},
["Evocazione: Seme dell'Albero Sentinella"] = {
100510,
},
["Spider Invisibility 1"] = {
100512,
},
["Piroclasma"] = {
100515,
156937,
256109,
257234,
269650,
269651,
1231014,
},
["Creazione Frammento di Pietrardente"] = {
100518,
},
["Creazione Frammento di Piroguscio"] = {
100519,
},
["Creazione Frammento Chitinoso"] = {
100520,
},
["Teletrasporto: Hyjal"] = {
100523,
243908,
},
["Assalti Roventi"] = {
100525,
},
["Apertura Portale del Fuoco"] = {
100528,
101067,
101068,
101069,
},
["Fencing the Goods Credit"] = {
100529,
},
["Evocazione: Druido dell'Artiglio"] = {
100530,
},
["Evocazione: Signore del Cielo Omnuron"] = {
100533,
},
["Evocazione: Thisalee Alacorvina"] = {
100534,
158095,
158098,
158218,
},
["Elemental Bonds (Uldum): Summon Aggra's Whirling Vortex"] = {
100539,
},
["Evocazione: Saynna Calcatuono"] = {
100540,
},
["Evocazione: Custodi"] = {
100545,
},
["Forcecast Summon Wardens"] = {
100547,
},
["Sacrificio alle Fiamme"] = {
100557,
100558,
},
["Elemental Bonds (Firelands): Summon Aggra"] = {
100560,
},
["Rimozione Radici Ardenti"] = {
100561,
},
["Effetto (Cosmetico) Morte PNG"] = {
100564,
},
["Trasformazione Fandral"] = {
100565,
},
["Scopa del Famiglio Felino"] = {
100568,
368797,
},
["Alito Bilioso di Birra"] = {
100569,
193581,
},
["Incantesimo Inizio Alysrazor"] = {
100570,
},
["Evocazione: Ramoantico"] = {
100571,
},
["Evocazione: Protettore Antico di Hyjal"] = {
100572,
100573,
100574,
},
["Forlorn Spire Camera Blackout"] = {
100575,
},
["Piccola Tarecgosa"] = {
100576,
},
["Shop Around Credit"] = {
100578,
},
["(Cosmetico) Terremoto"] = {
100582,
},
["Cartella dello Scriba Reale"] = {
100583,
},
["Elemental Bonds (Firelands): Thrall Fire Explosion"] = {
100584,
},
["Sacca da Orafo di Seta di Lusso"] = {
100585,
},
["Sacco da Minatore con Triplo Rinforzo"] = {
100586,
},
["Elemental Bonds (Firelands): Thrall Fire Wisp Aura"] = {
100589,
},
["Elemental Bonds (Firelands): Thrall Air Wisp Aura"] = {
100590,
},
["Elemental Bonds (Firelands): Thrall Water Wisp Aura"] = {
100591,
},
["Elemental Bonds (Firelands): Thrall Earth Wisp Aura"] = {
100592,
},
["Consumo di Pozione Protettiva"] = {
100597,
},
["Cripple State"] = {
100600,
},
["Evocazione: Ricket"] = {
100601,
297553,
},
["Evocazione: Razzo di Ricket"] = {
100602,
},
["Posizionamento Seme della Sentinella"] = {
100603,
},
["Potenziamento di Sulfuras"] = {
100604,
100605,
},
["Empower Sulfuras Visual Missile"] = {
100606,
},
["Razzo di Ricket"] = {
100607,
},
["Fuoco della Fornace B"] = {
100608,
},
["Fuoco della Fornace C"] = {
100610,
},
["Spider Invisibility 2"] = {
100617,
},
["See Spider Invisibility 1"] = {
100618,
},
["See Spider Invisibility 2"] = {
100619,
},
["Evocazione: Ragazzo dei Palloncini"] = {
100625,
100670,
},
["Sulfuras Potenziato"] = {
100628,
},
["Evocazione: Tenaron Fermatuono"] = {
100629,
},
["Fiamme di Sulfuras"] = {
100630,
},
["Spider Trail State"] = {
100632,
},
["Evocazione: Pozzi Lunari"] = {
100637,
100639,
},
["Fiamma Schiacciante"] = {
100641,
100659,
},
["Evocazione: Radici Intrappolanti"] = {
100644,
},
["Radici Intrappolanti"] = {
100645,
100646,
100647,
100653,
282332,
},
["Linea di Lava"] = {
100650,
},
["Ferocia Famelica"] = {
100655,
100656,
117891,
117892,
140608,
151934,
151935,
162418,
162424,
166627,
196501,
196524,
220733,
220735,
238140,
240836,
242705,
243454,
243455,
253295,
253804,
253857,
254003,
254016,
254148,
255585,
255593,
255605,
260087,
278529,
279607,
297896,
297897,
298424,
298428,
305915,
384724,
384725,
384764,
388473,
388474,
388954,
455281,
458920,
467137,
1307765,
1307768,
},
["Detonazione del Seme"] = {
100660,
390918,
454312,
1263876,
},
["Phase Shift: Leyara Confrontation Completion"] = {
100661,
},
["Leyara Confrontation Completion See Invis 28"] = {
100662,
},
["Chiama Lancia"] = {
100663,
},
["Call the Flock: Call Visual"] = {
100665,
},
["Evocazione: Vuoto Sguinzagliato"] = {
100668,
100789,
101379,
},
["Esplosione del Vuoto"] = {
100669,
100790,
101380,
169871,
174811,
268686,
276301,
312617,
411352,
442605,
443143,
457031,
1218319,
1236697,
1236869,
1239776,
1245588,
1245935,
1247164,
1252375,
1258979,
1261223,
1280886,
1281340,
1306968,
},
["Rituale di Anson"] = {
100671,
},
["Malafiamma"] = {
100673,
100675,
100679,
100691,
100692,
100876,
100941,
1254643,
},
["Consegna Scatola Infestata"] = {
100674,
},
["Guarda QZS 8"] = {
100676,
},
["Forma del Gargoyle"] = {
100677,
},
["Cassa Inquietante"] = {
100684,
},
["Chiamata degli Alti Nobili"] = {
100686,
100862,
100867,
102581,
},
["Foratore ad Alto Impatto"] = {
100687,
},
["Forma di Draghetto"] = {
100694,
244979,
},
["Aura di Controllo Malafiamma"] = {
100695,
100696,
100823,
100905,
100906,
100965,
100966,
},
["Iniezione di Parassiti"] = {
100700,
166891,
},
["Evocazione: Progenie Cinertela"] = {
100701,
},
["Elemental Bonds (Uldum): Thrall Lightning Explosion"] = {
100705,
},
["Credito Raccolta Arma"] = {
100706,
},
["Main Hand Weapon Equipped Credit"] = {
100707,
},
["See Quest Invis 1"] = {
100709,
102868,
102869,
103398,
103974,
104018,
104334,
105001,
105025,
105525,
106035,
106101,
107496,
109268,
113193,
119404,
},
["See Quest Invis 2"] = {
100710,
102870,
103796,
103980,
104028,
104564,
105026,
106109,
106114,
106244,
106394,
107497,
108822,
108931,
110026,
113392,
127447,
165879,
},
["See Quest Invis 3"] = {
100711,
102871,
103797,
104161,
104565,
105095,
105110,
106110,
106278,
106622,
107833,
108823,
110052,
113700,
127450,
173258,
},
["Fire Hawk Smoke Cosmetic"] = {
100712,
},
["Diluvio"] = {
100713,
100757,
126371,
136881,
137087,
137088,
200075,
200076,
378411,
378413,
456262,
},
["Condotto di Magma"] = {
100728,
100732,
},
["Colata Difensiva"] = {
100742,
},
["Aura di Indomabilità"] = {
100743,
100779,
},
["Evocazione: Bersaglio"] = {
100747,
110568,
175957,
465286,
},
["Lancio Missione Iniziale"] = {
100750,
},
["Sparizione Bersaglio DND"] = {
100762,
},
["Frecce Ammorbate"] = {
100763,
101401,
101547,
101549,
101552,
101567,
101581,
103171,
},
["Encomio di Gilneas"] = {
100764,
},
["Encomio degli Acqualorda"] = {
100765,
},
["Deluge Aura Cancel"] = {
100771,
},
["Collezionista di Trofei"] = {
100775,
},
["Grizzly Trofeo"] = {
100776,
},
["Geyser di Magma"] = {
100777,
100820,
100858,
100861,
},
["Liberate i Segugi!"] = {
100778,
},
["Palmo della Tigre"] = {
100780,
110650,
120911,
130782,
165132,
203859,
209178,
212151,
242685,
282249,
283768,
285634,
331433,
346602,
458588,
1251114,
},
["Elemental Bonds (Firelands): Strip Aggra Vision"] = {
100783,
},
["Calcio dell'Oscuramento"] = {
100784,
109080,
110651,
118166,
119071,
127733,
128631,
129112,
129113,
130783,
164394,
165146,
178338,
205523,
212143,
228649,
242688,
261916,
282263,
283770,
317496,
322517,
326474,
458589,
},
["Master Whisper Aura"] = {
100785,
},
["Rituale di Edgar"] = {
100792,
},
["Elemental Bonds (Vow): Summon Controller"] = {
100807,
},
["Vento Purificatore"] = {
100816,
100818,
100819,
},
["Attacco Impetuoso"] = {
100821,
},
["Giuramento"] = {
100825,
216483,
216502,
313376,
313378,
335923,
},
["Stoicità"] = {
100844,
},
["Attacco d'Opportunità"] = {
100849,
},
["Evocazione: Stunt Double"] = {
100859,
},
["Elemental Bonds (Firelands): Summon Totem Effect"] = {
100860,
},
["Ruggito di Kalecgos"] = {
100863,
},
["Attacco Vincolante"] = {
100864,
},
["(Cosmetico) Assalto"] = {
100870,
100871,
},
["Master Whisper Aura II"] = {
100873,
},
["Whisper Timer Aura II"] = {
100874,
},
["Alignment Completion Aura"] = {
100886,
},
["Evocazione: Ghoul N"] = {
100894,
},
["Riduzione Danni Meteora Vivente"] = {
100904,
},
["Meteora Vivente Attivata"] = {
100910,
},
["Evocazione: Ghoul NE"] = {
100917,
},
["Evocazione: Ghoul NW"] = {
100918,
},
["Evocazione: Ghoul E"] = {
100919,
},
["Evocazione: Ghoul W"] = {
100920,
},
["Evocazione: Ghoul S"] = {
100921,
},
["Fulmine di Sanath"] = {
100922,
},
["Evocazione: Ghoul SE"] = {
100923,
},
["Evocazione: Ghoul SW"] = {
100924,
},
["Furia Scatenata"] = {
100931,
190642,
193817,
196799,
1286905,
1295004,
},
["Zul'aman 4 - Impresa Orso Cavalcabile"] = {
100938,
},
["Summon Malfurion (Crow Form)"] = {
100939,
},
["Attacco della Cassa Inquietante"] = {
100945,
},
["Ricerca Bersaglio della Cassa Inquietante"] = {
100946,
},
["Cassa Inquietante (Passivo)"] = {
100947,
},
["Presa della Cassa Inquietante"] = {
100948,
},
["Scatola da Presa"] = {
100949,
100950,
},
["Ottavo Anniversario di Wow"] = {
100951,
},
["Aura di Trasformazione di Malfurion"] = {
100953,
},
["Malfurion Transform Cosmetic"] = {
100954,
},
["Scudo di Fulmini Migliorato"] = {
100956,
},
["Crate Grip (Signal to Target)"] = {
100958,
},
["Pony Portabarili"] = {
100959,
100960,
},
["[DND] Landing Result! - Kill Credit"] = {
100962,
},
["Creature Chomp"] = {
100963,
},
["Ghianda"] = {
100964,
388485,
},
["Nocciolino"] = {
100970,
},
["Nocciolata"] = {
100972,
},
["Aura Nocciolata"] = {
100973,
},
["Fiamma Sguinzagliata"] = {
100974,
101312,
101313,
101314,
101324,
134611,
134621,
134628,
137991,
139111,
139112,
139138,
139140,
190785,
190786,
254329,
},
["Onde del Desiderio"] = {
100980,
},
["Evocazione: Fontana"] = {
100988,
},
["Mal di Cuore"] = {
100993,
},
["Rimuovi Sbarramento Selvaggio"] = {
101003,
},
["[DND] Target Indicator - Quick Shot"] = {
101010,
},
["Meteor Cosmetic"] = {
101011,
},
["Bonus di Tipo Rapido!"] = {
101012,
},
["Spirale di Fumo"] = {
101013,
116362,
},
["Trasformazione Ardente"] = {
101014,
101064,
101065,
423473,
423559,
424256,
429335,
},
["Evocazione: Vortice"] = {
101020,
208554,
},
["Nascita Schianto della Meteora"] = {
101028,
},
["Apertura Portale Leggendario"] = {
101029,
},
["Molten Visual"] = {
101032,
},
["Trigger Bridge Cinematic"] = {
101034,
},
["Trigger Bridge Visual 1"] = {
101035,
},
["Trigger Bridge Visual 2"] = {
101036,
},
["Impatto Raggio Boreale"] = {
101037,
},
["Fusione Bastone Globo"] = {
101053,
},
["Interazione"] = {
101054,
155046,
155071,
166144,
180999,
189245,
210295,
217187,
223975,
233554,
243909,
265713,
266291,
268294,
268714,
268728,
270234,
271444,
274094,
274158,
274486,
274512,
275855,
282066,
282076,
282185,
282402,
283114,
287191,
287484,
293048,
295016,
299901,
304602,
304855,
309682,
310211,
318063,
320306,
320472,
324738,
325308,
328047,
329861,
334096,
337586,
340534,
340560,
343797,
346995,
347634,
349843,
363428,
363433,
363435,
363438,
363439,
369455,
382790,
385007,
403481,
415507,
427128,
472730,
1237846,
1266542,
1283769,
1286677,
1286786,
1291362,
1299976,
1302807,
1303512,
1304695,
1306065,
1307221,
1308638,
1308727,
1309172,
1310149,
},
["Vedi Bastone"] = {
101055,
},
["Ira di Tarecgosa"] = {
101056,
101085,
},
["Generic Quest Invisibility 27 (Vehicle)"] = {
101058,
},
["Seated Reading"] = {
101059,
},
["Lancio del Bastone"] = {
101060,
101061,
},
["Fiammafuria"] = {
101070,
163273,
},
["Fiamme Meteoriche"] = {
101071,
101072,
},
["Evocazione: Losco Figuro"] = {
101074,
},
["Evocazione: Lacchè 1"] = {
101075,
},
["Evocazione: Lacchè 2"] = {
101076,
},
["Evocazione: Lacchè 3"] = {
101077,
},
["Fiamme d'Avvertimento"] = {
101078,
},
["Evocazione: Tutti i Cattivi"] = {
101079,
},
["Nascita Schianto della Meteora - Lackey"] = {
101080,
},
["Evocazione: Leyara"] = {
101081,
},
["Nascita Schianto della Meteora - Leyara"] = {
101084,
101481,
},
["Force Player to Summon All the Bad Guys"] = {
101086,
},
["Ombre Immobilizzanti"] = {
101087,
101116,
},
["Fradicio di Lava"] = {
101088,
},
["Emote State - Dance"] = {
101090,
1224581,
1224641,
1224662,
1224668,
1224670,
1224671,
1224881,
1224915,
1231908,
1233023,
1233951,
},
["Disabled Firelands Teleport"] = {
101094,
},
["Aura Leggendaria di Tarecgosa"] = {
101105,
},
["Determinazione Tenace"] = {
101111,
},
["Aura Strisciabraci"] = {
101112,
},
["Rutto Linguamorta"] = {
101117,
},
["Ragnaros KC"] = {
101118,
},
["Lampo del Dubbio"] = {
101119,
},
["Magmaspray Belch"] = {
101121,
},
["Fire Druid: Abandon"] = {
101122,
},
["Cuore di Ragnaros"] = {
101125,
101126,
101127,
101252,
101253,
101254,
},
["[PH]"] = {
101131,
1252873,
1252878,
1252881,
1253094,
1257684,
1257943,
1282629,
},
["Disarma Personaggio"] = {
101132,
},
["Elemental Bonds (Intro): Summon Thrall (Air)"] = {
101141,
},
["Elemental Bonds (Intro): Summon Thrall (Water)"] = {
101145,
},
["Elemental Bonds (Intro): Summon Thrall (Earth)"] = {
101147,
},
["Elemental Bonds (Intro): Summon Thrall (Fire)"] = {
101148,
},
["Master Whisper Aura FINAL"] = {
101151,
},
["Semi del Dubbio"] = {
101152,
},
["Flame Druid Teleport Away"] = {
101153,
},
["Whisper Timer Aura FINAL"] = {
101154,
},
["Velo d'Acqua"] = {
101156,
},
["Cosmetic - Closed State"] = {
101160,
},
["Arma della Runa Fiammante"] = {
101162,
},
["General Trigger 221 to Self"] = {
101163,
},
["Canalizzazione di Aggra"] = {
101180,
101652,
101654,
101656,
},
["Scudo Ardente"] = {
101183,
},
["Medaglione di Leyara"] = {
101184,
101185,
101186,
},
["Aura di Istaria"] = {
101187,
},
["Force Player to Cue Aggra's Line"] = {
101190,
},
["Evocazione: Elementale Ribollente"] = {
101194,
},
["Rabbia Ribollente"] = {
101195,
257649,
257650,
278757,
278840,
278841,
283206,
283207,
283208,
297126,
307128,
320702,
320703,
368734,
377384,
408835,
1270547,
},
["See Thrall - Elemental Bonds Kickoff"] = {
101196,
},
["See Aggra - Elemental Bonds Kickoff"] = {
101197,
},
["Fixate Demon Creator"] = {
101199,
130357,
},
["Reimposta Portale"] = {
101211,
},
["Stordimento + Odio"] = {
101224,
},
["Assalto Aracneo"] = {
101226,
},
["Velocità Aracnea"] = {
101227,
101261,
},
["Force Player to Drop Phase"] = {
101232,
108995,
},
["Volontà Fusa"] = {
101255,
},
["Force Player to Start Cutscene"] = {
101256,
108996,
},
["Diminuzione"] = {
101259,
},
["Alla Base Operativa!"] = {
101260,
103582,
},
["Benvenuto alla Fiera!"] = {
101263,
},
["The Sanctuary Must Not Fall: Fail Quest"] = {
101264,
},
["Draco del Crepuscolo del Gladiatore Malvagio"] = {
101282,
},
["The Sanctuary Must Not Fall: Malorne Beam"] = {
101284,
},
["[DND] Root for Toy"] = {
101297,
},
["[DND] Darkmoon Dismount Check Aura"] = {
101300,
},
["[DND] Darkmoon Dismount"] = {
101301,
101308,
102169,
102170,
},
["Magmatossina"] = {
101302,
},
["Ward of the Worldbreaker"] = {
101309,
},
["See Alysra - Before She's Killed"] = {
101311,
},
["Combattimento con Due Armi (Attivo)"] = {
101315,
},
["Carica Rimbalzante"] = {
101319,
},
["Dardo di Fuoco Vivente"] = {
101325,
},
["Crescita Caotica"] = {
101328,
101329,
170871,
170998,
170999,
171000,
171002,
171005,
171006,
296914,
304280,
},
["Nube di Zolfo"] = {
101331,
101575,
},
["Lame del Freddo"] = {
101337,
101338,
101339,
},
["Preda Soffocante"] = {
101340,
},
["Vendetta dello Spirito Salva Famiglio"] = {
101349,
},
["Flag Quest"] = {
101358,
175287,
175293,
175296,
175299,
184971,
187081,
189764,
250307,
251520,
266317,
267099,
273167,
305258,
},
["Controlli Mascotte da Combattimento"] = {
101373,
},
["Carica Piroclastica"] = {
101395,
},
["Fumo Rigenerante"] = {
101399,
},
["Segnale della Sparizione del Palloncino"] = {
101402,
},
["Frenesia Bruciante"] = {
101405,
422779,
},
["Rivincita di Faucisaure"] = {
101406,
101407,
},
["Barra Piuma Fusa"] = {
101410,
},
["Tiro Empio"] = {
101411,
},
["Ragnatele Roventi"] = {
101413,
},
["[dnd] Toss Stink Bomb"] = {
101418,
},
["Detect Quest Invis 4"] = {
101419,
},
["Tahet Imprigionato"] = {
101422,
},
["Kaliri Brillante"] = {
101424,
},
["[DND] Voodoo Zombie - XX - Death Proc"] = {
101428,
101429,
},
["Abbandono Bersaglio"] = {
101438,
427732,
},
["Meteor Smash Birth - Druid of the Flame"] = {
101480,
},
["Fiamme dell'Ascensione"] = {
101482,
},
["Fiery State"] = {
101486,
},
["Maestro della Ragnatela"] = {
101489,
},
["Sblocca Motore Mascotte da Combattimento"] = {
101490,
},
["Presenza Tossica"] = {
101491,
},
["Evocazione: Velo d'Acqua"] = {
101492,
},
["Pesce Palla Viola"] = {
101493,
},
["Evocazione: Alysrazor"] = {
101494,
},
["Evocazione: Velo d'Acqua Visual"] = {
101495,
},
["Aura di Disperazione Mortale"] = {
101497,
},
["Stella Marina da Lancio"] = {
101498,
},
["Cosmetic - Splashing Waters"] = {
101499,
},
["Creazione Stella Marina da Lancio"] = {
101500,
},
["[DND] Apple Bob - Create Apples"] = {
101507,
},
["Codice di Xerrath"] = {
101508,
},
["Colpi Caricati"] = {
101515,
},
["Palla di Fuoco Magnetica"] = {
101518,
},
["Chiusura del Portale"] = {
101526,
342311,
374408,
418521,
419128,
},
["Scudo del Fuoco Fatuo"] = {
101529,
},
["Disable Stalker Search"] = {
101540,
},
["Rapace Ardente di Alysrazor"] = {
101542,
},
["Calcio Volante della Serpe"] = {
101545,
115057,
118590,
119500,
120816,
123586,
127806,
127807,
131980,
131985,
206799,
229522,
344487,
373231,
397156,
397163,
397678,
397679,
397680,
397681,
397682,
397683,
397684,
397685,
397686,
},
["Calcio Rotante della Gru"] = {
101546,
107270,
114687,
116433,
117401,
117402,
118592,
118593,
119018,
119019,
125799,
125800,
127729,
127730,
128632,
129002,
129003,
129697,
130150,
130151,
130767,
130768,
131122,
131168,
131616,
131617,
138710,
138711,
148730,
148731,
162758,
162759,
178342,
207552,
207554,
211382,
212141,
212142,
241546,
282316,
282331,
283772,
283777,
291249,
291532,
322700,
322729,
330901,
330903,
343730,
458578,
458579,
1250997,
1250999,
},
["Energizzazione Oscura"] = {
101568,
178819,
222863,
},
["Respinta con Atterramento"] = {
101569,
106061,
},
["Meteor Smash Birth - Prophet of the Flame"] = {
101570,
},
["Tappeto Elastico"] = {
101571,
141140,
141141,
},
["Calcacoste Rapido"] = {
101573,
},
["Gustandone una Fredda"] = {
101582,
},
["Trasformazione del Profeta delle Fiamme 01"] = {
101583,
},
["Trasformazione Baleroc"] = {
101584,
},
["Trampolino MII"] = {
101586,
},
["Nucleo di Fiamme"] = {
101588,
101616,
101628,
101927,
101944,
},
["Infiamma"] = {
101589,
},
["Riavvolgimento Temporale"] = {
101590,
101591,
213220,
244632,
361147,
371159,
376197,
376205,
376208,
376209,
376211,
397315,
397316,
397317,
397318,
397319,
397320,
397321,
397322,
397323,
404070,
415562,
455346,
1219545,
1231066,
},
["Totem di Baine"] = {
101594,
},
["Protezioni di Pelle di Draco"] = {
101598,
101599,
},
["Lancio del Totem"] = {
101601,
101602,
101603,
101613,
101614,
101615,
107837,
160853,
},
["Pestato!"] = {
101604,
102022,
},
["Trasformazione del Profeta delle Fiamme 02"] = {
101605,
},
["Diably"] = {
101606,
},
["Invisibilità di Rodimagma"] = {
101608,
},
["Pesta-lo-Gnoll"] = {
101612,
110230,
},
["Legendary Quest Aura"] = {
101617,
},
["Baine Visuals"] = {
101624,
254729,
},
["Mannaia Metallica"] = {
101630,
},
["Artiglio dello Spirito"] = {
101631,
136675,
},
["Chiaro di Luna Avverso"] = {
101632,
},
["Esplosione Piccola"] = {
101640,
},
["Visione di Tarecgosa"] = {
101641,
407555,
},
["Trascendenza"] = {
101643,
108868,
282016,
282017,
282018,
282023,
282042,
282044,
287563,
292475,
434763,
434767,
434782,
},
["Update Bind Post-Sacrifices"] = {
101644,
},
["Esplosione Grande"] = {
101655,
},
["Arcane Vault Sphere"] = {
101667,
},
["Richiamo della Carovana"] = {
101668,
132286,
},
["Preoccupazione"] = {
101678,
},
["Colpo Sbagliato"] = {
101679,
},
["Assalto Incerto"] = {
101680,
122009,
},
["Evocazione: Tromba d'Aria"] = {
101681,
128464,
132670,
},
["Fluttuazione di Lancio"] = {
101682,
},
["Allucinazioni del Desiderio"] = {
101686,
},
["Lancio Roccia Enorme"] = {
101688,
101689,
},
["Attesa Paziente"] = {
101691,
},
["Nebbia del Tempo"] = {
101694,
},
["Lancio degli Anelli"] = {
101695,
101696,
101697,
101698,
101699,
101700,
101734,
101736,
101737,
101738,
101807,
102058,
102431,
109765,
181457,
181458,
181467,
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
["Ground Slam Cosmetic"] = {
101806,
},
["Gossip Lancio degli Anelli"] = {
101808,
},
["Gettone Speso"] = {
101814,
},
["LAVA!"] = {
101818,
},
["Draco del Crepuscolo del Gladiatore Crudele"] = {
101821,
},
["Rimozione di Tutte le Resistenze"] = {
101822,
},
["Pestato! Root"] = {
101829,
},
["Aspect Phase Spell"] = {
101830,
},
["Raccolta Rana Paffuta"] = {
101832,
101833,
},
["Ascia Fusa"] = {
101834,
101836,
},
["[DND] Whack-a-Gnoll Kill Credit"] = {
101835,
},
["Respiro del Drago"] = {
101837,
190752,
191773,
},
["Riparazione Carro Giocattolo"] = {
101838,
},
["In Ombra"] = {
101841,
},
["Luce della Luna"] = {
101842,
101946,
},
["Creazione Ferro di Cavallo"] = {
101845,
},
["Ferri di Baby"] = {
101847,
},
["Portal Kill"] = {
101856,
},
["Portal Kill Effect"] = {
101857,
},
["Remove Baby's Old Shoes"] = {
101858,
},
["Riduzione Cardiaca"] = {
101860,
101873,
426643,
},
["Pestatura Erbe Esotiche"] = {
101863,
},
["Biglietto della Fortuna"] = {
101868,
},
["Tiro al Bersaglio!"] = {
101871,
254048,
267022,
},
["Premio di Lunacupa"] = {
101874,
},
["Canzone Finale di Leyara"] = {
101875,
101876,
},
["Mancato"] = {
101877,
},
["Medicazione Giostraio"] = {
101883,
},
["Musica Visione Anacronos"] = {
101884,
},
["Schiacciamento Abominevole"] = {
101885,
101886,
},
["Tarecgosa Intro Music"] = {
101887,
},
["Calcio in Faccia"] = {
101888,
158563,
158665,
199645,
306399,
433539,
1270770,
},
["Canzone del Bombardamento del Falco di Fuoco"] = {
101890,
},
["Gemito del Morto"] = {
101891,
192651,
200663,
201686,
224171,
},
["EoE Scene Music"] = {
101892,
},
["Clear Dreadful Aura"] = {
101895,
},
["Canzone dell'Assalto all'Avamposto"] = {
101896,
101897,
},
["Schianto Nevoso"] = {
101907,
219493,
219497,
219520,
387683,
},
["Esplosione del Geist"] = {
101908,
},
["Evocazione: Strano Pupazzo di Neve"] = {
101909,
},
["Lancio Strano Pupazzo di Neve"] = {
101910,
},
["Evocazione: Albero di Grande Inverno"] = {
101911,
},
["Puntamento Lancio Albero di Grande Inverno"] = {
101912,
},
["Visuale Occhi Luminosi"] = {
101913,
},
["Musica Estrazione d'Emergenza"] = {
101914,
},
["Puntamento Lancio Strano Pupazzo di Neve"] = {
101915,
},
["Musica Allineamento 01"] = {
101917,
},
["Lancio Geist"] = {
101919,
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
["Aura Musica 02"] = {
101930,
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
["Lancio Albero di Grande Inverno"] = {
101938,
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
["Throw Strange Snowman Trigger"] = {
101942,
},
["Attivatore Lancio Albero di Grande Inverno"] = {
101945,
},
["Musica Allineamento 03"] = {
101947,
},
["Musica della Leggenda 01"] = {
101949,
},
["Generic Camera Channeling Beam - Same Summoner"] = {
101975,
},
["Fiamma Instabile"] = {
101980,
},
["Bomba Distorcente"] = {
101983,
101984,
102516,
102652,
},
["Palloncino dell'Alleanza"] = {
101986,
},
["Baccaluna Frizzante"] = {
101988,
},
["Palloncino dell'Orda"] = {
101989,
260462,
},
["Gossip Creazione Archibugio"] = {
101990,
101991,
},
["Innalzamento Stendardo"] = {
101992,
},
["Stendardo di Lunacupa"] = {
101993,
},
["Whack! Summon Aura"] = {
101994,
},
["Whack! Summon Gnoll Holder"] = {
101995,
},
["Gnoll Aura - Okay to Hit"] = {
101996,
},
["Evocazione: Stendardo di Lunacupa"] = {
102006,
},
["Puntamento Raffica Fusa 1"] = {
102023,
},
["Puntamento Raffica Fusa 2"] = {
102024,
},
["Whack! Summon"] = {
102036,
102043,
102044,
},
["Impanatura Rane"] = {
102050,
},
["Dummy 5.0 Talent"] = {
102052,
},
["Cucina Rana Croccante"] = {
102053,
},
["Frozen Servitor Spawn Missle"] = {
102059,
},
["Sputo Putrido"] = {
102063,
},
["Ground Slam Primer"] = {
102117,
},
["Rimuovi Ali Magiche"] = {
102120,
},
["Tomba Gelida"] = {
102122,
103248,
103251,
103252,
241276,
},
["Infrangi Terra"] = {
102124,
102127,
},
["Teletrasporto: Santuario dei Draghi Blu"] = {
102126,
},
["Terra Infranta"] = {
102128,
102130,
316837,
1240233,
1270862,
1306124,
1306125,
},
["Trapassa Armatura"] = {
102132,
},
["Whack-a-Gnoll - Gnoll Spawn"] = {
102136,
},
["Whack-a-Gnoll - Player - action bar removed"] = {
102137,
},
["Lancia Lunare"] = {
102149,
102150,
102151,
102152,
},
["Bruciacarne"] = {
102158,
126298,
126301,
},
["Fondi Ectoferro"] = {
102165,
},
["Fondi Trillio"] = {
102167,
},
["Maestro Zen Minatore"] = {
102168,
},
["Carro!"] = {
102178,
},
["Pioggia di Cuori"] = {
102179,
},
["Occhi della Divinità"] = {
102181,
102248,
102605,
102606,
102608,
},
["Sguardo Penetrante di Elune"] = {
102182,
102183,
},
["Frozen Servitor Spawn Aura"] = {
102185,
},
["Evocazione: Servitore Congelato"] = {
102187,
},
["Gossip Martello"] = {
102188,
102189,
},
["Evocazione: Carro Giocattolo di Lunacupa"] = {
102190,
},
["Gossip per il Controllo del Carro"] = {
102191,
102192,
},
["Dardo Lunare"] = {
102193,
171336,
1261700,
1263137,
},
["See Quest Invis 4"] = {
102194,
102872,
104566,
104618,
105096,
105397,
106111,
108835,
110053,
113702,
127456,
},
["Phase Shift: Training Master Completion"] = {
102195,
},
["Macigno Gelido"] = {
102198,
102199,
102480,
105432,
105433,
107848,
391203,
},
["Circolo Arcano"] = {
102206,
},
["Evocazione: Aria Vivente"] = {
102207,
106299,
},
["Profumo Soffocante"] = {
102208,
102233,
},
["Evocazione: Sangue"] = {
102213,
102214,
102215,
102217,
},
["Maestro Zen Scuoiatore"] = {
102220,
},
["Gemma Sfavillante"] = {
102221,
},
["Stordimento Mortale"] = {
102229,
},
["Aggro Periodic"] = {
102231,
},
["Minaccia Thrall"] = {
102232,
102235,
},
["Al'akir Knockback Fix"] = {
102234,
},
["Provocami"] = {
102236,
114915,
},
["Rovi Penetranti"] = {
102238,
102239,
415063,
},
["Dolce Ninna Nanna"] = {
102240,
102245,
102247,
},
["Lacrime di Elune"] = {
102241,
102242,
102243,
102244,
102249,
},
["Aumenta Visuale"] = {
102253,
102255,
},
["Assalto Scintillante"] = {
102257,
248494,
},
["Bagliore di Elune"] = {
102258,
102259,
},
["Lama della Regina"] = {
102260,
248496,
},
["CPR: Power Bar"] = {
102261,
},
["Compressione"] = {
102268,
167178,
313132,
},
["[DND] Player exits Tonk"] = {
102270,
},
["Visuale del Tentacolo"] = {
102279,
},
["Bestia Distorcente"] = {
102280,
137452,
},
["Riflesso Incantato"] = {
102284,
102288,
102291,
102293,
102294,
},
["Nebbia Oscura"] = {
102286,
102287,
362399,
362400,
439605,
},
["HMC Dummy Effect Vehicle 1"] = {
102290,
},
["Genera Tentacolo Lanciante"] = {
102296,
},
["Dummy Facing Spell"] = {
102298,
},
["In Crescita"] = {
102299,
128174,
132726,
153937,
182423,
182436,
182461,
295437,
295645,
307265,
341755,
352546,
},
["Frozen Servitor Spawn Disable Aura"] = {
102300,
},
["Script del Tentacolo"] = {
102302,
},
["CPR: Choking Trigger"] = {
102303,
},
["CPR: Choking Effect"] = {
102304,
},
["Croce delle Marionette"] = {
102310,
},
["Filo delle Marionette"] = {
102312,
102315,
102318,
102319,
102333,
102345,
},
["Aria"] = {
102313,
102314,
},
["Grell Socievole"] = {
102317,
},
["Veicolo cavalcabile del Circolo della Terra"] = {
102322,
},
["Utilizzo Veicolo di Thrall"] = {
102323,
},
["Compressione: Incantesimo Personaggio"] = {
102324,
},
["Folgore Elettrica: Incantesimo Personaggio"] = {
102330,
},
["Aria: Incantesimo Personaggio"] = {
102331,
},
["Servo della Regina"] = {
102334,
207357,
207654,
223039,
},
["Uscita del Circolo della Terra"] = {
102336,
},
["Marchiato!"] = {
102341,
264919,
267359,
275295,
303404,
360365,
385190,
},
["Pelle di Legnoduro"] = {
102342,
},
["Atterraggio"] = {
102343,
151103,
166716,
186766,
230385,
350452,
375670,
400894,
427817,
448534,
448541,
449261,
449270,
449272,
449291,
449882,
449883,
449884,
450023,
450031,
450034,
450040,
458275,
1217856,
1217859,
1217862,
1217863,
1217864,
1232801,
1232803,
1250169,
1250182,
1281979,
1287497,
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
["Protezione Cenariana"] = {
102351,
102352,
},
["Scarabeo delle Sabbie"] = {
102353,
},
["Intrappolamento di Massa"] = {
102359,
424495,
424496,
424497,
424498,
427566,
428695,
429683,
429685,
429686,
},
["Spawn Tentacle Trigger"] = {
102360,
},
["Costume da Mago Ogre"] = {
102362,
},
["Creazione Rana Croccante"] = {
102363,
},
["Benedizione dello Stormo di Bronzo"] = {
102364,
247100,
412830,
},
["Sarcofago Fittizio"] = {
102365,
},
["Cuoio Toccato dalla Nebbia"] = {
102366,
124627,
},
["Invisibilità Missione 9"] = {
102370,
},
["Frutteto in Fiamme"] = {
102372,
},
["Sputo di Sidro"] = {
102375,
},
["Detonazione Temporale"] = {
102381,
177092,
257645,
393031,
395023,
415773,
418202,
436345,
436696,
1240105,
},
["Scodella di Frutta"] = {
102386,
102426,
134299,
},
["Darkmoon Quest Abandon"] = {
102391,
},
["Mulgore Quest Abandon"] = {
102392,
},
["See Quest Invis 6"] = {
102395,
102874,
104134,
105005,
114455,
127436,
132667,
},
["See Quest Invis 7"] = {
102396,
102875,
105307,
105396,
127437,
},
["See Quest Invis 8"] = {
102397,
105308,
108701,
108834,
114441,
},
["See Quest Invis 9"] = {
102398,
108842,
108879,
114608,
131437,
},
["See Quest Invis 10"] = {
102399,
106471,
108844,
114735,
124237,
129212,
131436,
},
["See Quest Invis 11"] = {
102400,
106472,
109100,
124261,
127678,
129211,
131438,
151381,
},
["Trasporti un Boccale (Temp)"] = {
102402,
},
["Force Reaction Sparring Trainees"] = {
102403,
},
["Piazzamento Boccale"] = {
102404,
},
["Bottiglia di Profumo"] = {
102408,
},
["Chiaro di Luna Oscuro"] = {
102414,
474658,
},
["Tazza d'Oro"] = {
102415,
},
["Lettura Pergamena dell'Arsura Estiva"] = {
102419,
},
["Lettura Pergamena della Brezza Autunnale"] = {
102423,
},
["Lettura Pergamena del Temporale Primaverile"] = {
102424,
},
["Lettura Pergamena della Nebbia Invernale"] = {
102425,
},
["Force Reaction Jaomin Po"] = {
102429,
},
["Frozen Servitor Spawn Disable Effect"] = {
102443,
},
["Evocazione: Maestro Li Fei"] = {
102445,
},
["Forcecast Summon Master Li Fei"] = {
102446,
},
["Credito Caverna delle Pergamene"] = {
102447,
},
["Salva Contadino dei Dolce Brezza"] = {
102451,
},
["Martello della Sfida"] = {
102453,
102454,
204939,
204940,
},
["Portal Status: Active"] = {
102456,
},
["Portal Status: Shutting Down"] = {
102457,
},
["Evocazione: Capo Tribù Hozen"] = {
102459,
105290,
},
["Evocazione: Assistente Capo Tribù Hozen 1"] = {
102461,
},
["Evocazione: Assistente Capo Tribù Hozen 2"] = {
102462,
},
["Lame di Ghiaccio"] = {
102467,
102468,
102476,
178420,
178421,
178423,
178424,
},
["Lancio Missione"] = {
102470,
102796,
103090,
105423,
106467,
112086,
118019,
118577,
124050,
176352,
231367,
235106,
235665,
235715,
235716,
235722,
235858,
236050,
236051,
236052,
236053,
254294,
264733,
273245,
273250,
274509,
275199,
275292,
275431,
275648,
275697,
276227,
276927,
277228,
277455,
277684,
277998,
278113,
278264,
278481,
278945,
279019,
279026,
279179,
279248,
279267,
279477,
279521,
280217,
281532,
284076,
285241,
285242,
285244,
285249,
286356,
286414,
286670,
286757,
287033,
287115,
310656,
318308,
321200,
321201,
325496,
325642,
326143,
337925,
339093,
345483,
345488,
345734,
345735,
348733,
349792,
365454,
389706,
394401,
398560,
400524,
439987,
444445,
},
["Visuale Caverna del Fuoco"] = {
102471,
},
["Guida Lunare"] = {
102472,
},
["Inizializza l'Arte della Guerra"] = {
102477,
},
["Saetta di Ghiaccio"] = {
102478,
},
["Orchard Survivor Guardian"] = {
102481,
},
["Evocazione: Capo Tribù Hozen: Controllo"] = {
102487,
},
["Dromedario Cavalcabile Bianco"] = {
102488,
},
["Tyrande Achievement Tracker"] = {
102491,
},
["Orchard Survivor Turn-in"] = {
102492,
},
["Voluntary Exit Aura"] = {
102495,
102817,
104547,
108017,
108072,
110359,
110997,
111052,
113739,
},
["Evocazione: Spenny"] = {
102496,
},
["Evocazione: Garrosh"] = {
102497,
120753,
135783,
135857,
173940,
306773,
},
["Impatto del Fuoco"] = {
102499,
1292488,
},
["Boss Emote - Spenny 01"] = {
102500,
},
["Boss Emote - Spenny 02"] = {
102501,
},
["Boss Emote - Spenny 03"] = {
102503,
},
["Boss Emote - Garrosh 01"] = {
102504,
},
["Boss Emote - Garrosh 02"] = {
102506,
},
["Benedizione della Fiamma Rossa"] = {
102508,
},
["Benedizione della Fiamma Blu"] = {
102509,
},
["Benedizione della Fiamma Viola"] = {
102510,
},
["Creazione Insegna della Conquista"] = {
102512,
102513,
},
["Ippogrifo Corrotto"] = {
102514,
},
["Cambio Fase Impatto del Fuoco"] = {
102515,
},
["See Quest Invis 12"] = {
102521,
106473,
124262,
127679,
},
["Evocazione: Mishka"] = {
102523,
107575,
113091,
119566,
119568,
125949,
},
["Boss Emote - Garrosh 03"] = {
102528,
},
["Boss Emote - Nazgrim 01"] = {
102529,
102903,
},
["Soppressione Clessidra"] = {
102534,
},
["HMC Dummy Effect Vehicle 2"] = {
102536,
},
["CPR: Kill Credit"] = {
102537,
},
["Tyrande Achievement Fail"] = {
102539,
},
["Demon: Enemy Spotted"] = {
102540,
},
["Tracciamento Aure Benefiche"] = {
102541,
},
["Tyrande Achievement Spell"] = {
102542,
},
["Incarnazione: Avatar di Grigiomanto"] = {
102543,
252071,
},
["CPR Target: Choking Aura"] = {
102549,
},
["Intrappola Thrall"] = {
102550,
},
["Raccolta un'Arancia"] = {
102553,
},
["Possesso Arancia"] = {
102554,
102555,
},
["Boss Emote - Nazgrim 02"] = {
102556,
102904,
},
["Evocazione: Attaccante Ban"] = {
102557,
},
["Incarnazione: Guardiano di Ursoc"] = {
102558,
394786,
},
["Incarnazione: Prescelto di Elune"] = {
102560,
184747,
390414,
394013,
},
["Gancio Demoniaco"] = {
102561,
105720,
},
["Teletrasporto: Ingresso"] = {
102564,
213344,
225796,
232294,
232295,
246190,
412024,
},
["Nazgrim Grant Vision 01"] = {
102566,
},
["Cazzotto Diretto"] = {
102568,
113833,
},
["Soffio Infinito"] = {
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
["Boss Emote - Nazgrim 03"] = {
102570,
102907,
},
["Clona Salute del Maestro"] = {
102571,
},
["Nazgrim Shake Camera"] = {
102575,
},
["Nazgrim Remove See Invis 10"] = {
102577,
},
["Teletrasporto: Santuario dei Draghi di Rubino"] = {
102579,
247886,
},
["Catene del Gelo"] = {
102582,
},
["Aura Periodica Esplosione Ardente"] = {
102584,
},
["Ban Provoca un Mogu"] = {
102587,
},
["Mano del Gelo"] = {
102593,
288412,
288414,
288416,
288419,
288434,
288569,
288676,
1262769,
1262935,
1262981,
1263249,
1263263,
},
["Quest Invisibility Detection 5"] = {
102594,
},
["Quest Invisibility Detection 10"] = {
102595,
},
["Quest Invisibility Detection 15 - CUSTOM"] = {
102596,
},
["Boss Emote - Nazgrim 04"] = {
102597,
},
["Nazgrim Grant Vision 02"] = {
102611,
},
["Quest Invisibility Detection 6"] = {
102612,
},
["Quest Invisibility Detection 11"] = {
102613,
105098,
105674,
},
["Quest Invisibility Detection 12"] = {
102614,
},
["Quest Invisibility Detection 13"] = {
102615,
},
["Quest Invisibility Detection 16"] = {
102616,
},
["Testo Pergamena dell'Arsura Estiva"] = {
102617,
},
["Testo Pergamena della Brezza Autunnale"] = {
102618,
},
["Testo Pergamena del Temporale Primaverile"] = {
102619,
},
["Testo Pergamena della Nebbia Invernale"] = {
102620,
},
["Timer Aura - LOSE See 11"] = {
102621,
},
["Quest Invisibility Detection 17"] = {
102622,
},
["Timer Aura - LOSE See 12"] = {
102623,
},
["Timer Aura - LOSE See 13"] = {
102624,
},
["Quest Invisibility Detection 18"] = {
102625,
},
["Nazgrim Shake Camera SELF"] = {
102628,
},
["Muro Sacro"] = {
102629,
},
["Benedizione di Huo"] = {
102630,
},
["Evocazione: Nave dei Non Morti 01"] = {
102631,
},
["Evocazione: Spirito del Fuoco"] = {
102632,
108984,
128700,
},
["Evocazione: Nave dei Non Morti 02"] = {
102633,
},
["Boss Emote - Garrosh 04"] = {
102635,
},
["Boss Emote - Garrosh 05"] = {
102638,
},
["Mod Aura Vision, Holiday 1"] = {
102645,
},
["Perfezione: Barra Incantesimi"] = {
102646,
},
["Perfezione: Uccisione"] = {
102650,
},
["Rimozione Rivela Invisibilità Missione"] = {
102651,
},
["Boss Emote - Nazgrim 05"] = {
102654,
},
["Boss Emote - Nazgrim 06"] = {
102655,
},
["Evocazione: Fizztap"] = {
102656,
},
["Freccia del Tempo"] = {
102658,
102659,
},
["Rosario della Luce"] = {
102660,
102661,
110008,
203691,
},
["Dono Infetto"] = {
102662,
102663,
109908,
},
["Spilla di Varo'then"] = {
102664,
102665,
},
["Velo delle Menzogne"] = {
102666,
102667,
},
["Interrompi Addestramento"] = {
102669,
106795,
},
["Boss Emote - Fizztrap 01"] = {
102679,
},
["Boss Emote - Fizztrap 02"] = {
102680,
},
["RP 1"] = {
102681,
191255,
},
["Boss Emote - Fizztrap 03"] = {
102682,
},
["Boss Emote - Fizztrap 04"] = {
102683,
},
["RP 2"] = {
102684,
},
["RP 3"] = {
102685,
},
["Player Summon Zeppelin Scene"] = {
102686,
},
["Guardiani del Bosco"] = {
102693,
1226140,
},
["Benda di Telaria"] = {
102697,
},
["Benda Pesante di Telaria"] = {
102698,
102699,
},
["Aura Periodica Esplosione Ardente 02"] = {
102700,
},
["Boss Emote - Fizztrap 05"] = {
102704,
},
["Boss Emote - Fizztrap 06"] = {
102705,
},
["Boss Emote - Fizztrap 07"] = {
102707,
},
["Nazgrim Grant Vision 03"] = {
102709,
},
["Tomba Gelida Rimossa"] = {
102722,
},
["Vincolato!"] = {
102723,
1288065,
},
["Marchio del Silenzio"] = {
102726,
},
["Evocazione: Veicolo Nave"] = {
102727,
},
["Balance Pole Visual"] = {
102728,
},
["Player Summon Attack Planes"] = {
102729,
},
["Evocazione: Piani d'Attacco"] = {
102730,
},
["Rimozione Rivela Invisibilità Missione 20"] = {
102731,
},
["Evocazione: Piani d'Attacco 02"] = {
102733,
},
["Player Summon Attack Planes 02"] = {
102734,
},
["Ship Ping Zeppelins"] = {
102735,
},
["Aura Periodica Esplosione Ardente 03"] = {
102736,
},
["Maledizione della Carpa Koi"] = {
102737,
},
["Sparizione Zeppelin"] = {
102739,
},
["Forza del Coraggio"] = {
102740,
102775,
},
["Elusione della Serpe"] = {
102741,
102778,
},
["Maestria della Sveltezza"] = {
102742,
102776,
},
["Agilità della Tigre"] = {
102743,
102747,
},
["Celerità della Mangusta"] = {
102744,
102745,
102777,
},
["Spirito della Saggezza"] = {
102746,
102780,
},
["Intelletto del Saggio"] = {
102748,
102779,
},
["Boss Emote - Garrosh 06"] = {
102753,
},
["Credito per Salvataggio di Metzen"] = {
102760,
},
["Boss Emote - Garrosh 07"] = {
102763,
},
["Boss Emote - Fizztrap 08"] = {
102764,
},
["Boss Emote - Nazgrim 07"] = {
102769,
},
["Boss Emote - Garrosh 08"] = {
102770,
},
["Boss Emote - Garrosh 09"] = {
102771,
},
["Crack Shot! - Vehicle Test"] = {
102774,
},
["Ritrova il Dolce Rubato"] = {
102781,
},
["Tiro al Bersaglio! - Visuale di Stato"] = {
102789,
},
["Vortice di Ursol"] = {
102793,
102794,
118283,
127797,
},
["Corruzione di Alamorte"] = {
102797,
},
["Over the Deep Blue Initialize"] = {
102798,
},
["Evocazione: Zeppelin"] = {
102811,
271907,
271916,
271917,
},
["The Great Banquet: Kill Credit"] = {
102819,
},
["The Great Banquet: Summon High Elder Cloudfall"] = {
102828,
},
["Aura Guardiana Grande Anziano"] = {
102834,
},
["Dissolvenza in Nero ISTANTANEA"] = {
102839,
112885,
129809,
},
["Evocazione: Zeppelin della Foresta di Giada"] = {
102840,
},
["Evocazione: Camera 02"] = {
102842,
},
["Balance Pole Bell Credit"] = {
102843,
},
["The Great Banquet: Quest Complete"] = {
102844,
},
["Dragon Soul Cosmetic"] = {
102845,
108544,
109731,
},
["The Great Banquet: Knockdown Stone Fist"] = {
102847,
},
["Colpo del Tentacolo"] = {
102848,
},
["Evocazione: Nave dell'Alleanza"] = {
102850,
},
["Aura Verifica Introduzione"] = {
102851,
},
["Balance Pole Exit Jump"] = {
102854,
},
["Forcecast Balance Pole Exit Jump"] = {
102856,
},
["Stritolamento Senzavita"] = {
102860,
102861,
},
["Update Zone Auras + Boss Whisper"] = {
102863,
},
["Alla Fiera!"] = {
102864,
},
["Xiao: Faction Change Players"] = {
102876,
},
["Xiao: Faction Reset Players"] = {
102877,
},
["Aura Calderone Rovente"] = {
102878,
},
["Evocazione: Calderone Rovente"] = {
102879,
},
["Minaccia Calderone Rovente"] = {
102880,
},
["Corda del Calderone"] = {
102881,
},
["Raccolta Attenta"] = {
102883,
370778,
1244624,
},
["Boss Emote - Officer 01"] = {
102884,
},
["Raccolta Estratto di Fogliarossa"] = {
102885,
102887,
},
["Boss Emote - Officer 02"] = {
102900,
},
["NPC Juggle Torch Aura"] = {
102905,
},
["Boss Emote - Goblin 01"] = {
102906,
},
["Aura Guardiana Calderone"] = {
102908,
},
["Soffio di Fiamma"] = {
102910,
102911,
},
["Manto della Luminosità"] = {
102915,
},
["Teletrasporta Personaggio alla Foresta di Giada"] = {
102917,
},
["Demon Portal Cosmetic"] = {
102918,
},
["Dragon Soul Cosmetic Beam"] = {
102919,
},
["Portale per la Distorsione Fatua"] = {
102920,
},
["Velocità Vile"] = {
102922,
},
["Cofanetto Pesante"] = {
102923,
},
["Aura Grande Anziano"] = {
102928,
},
["Player to Crash [TEMP]"] = {
102929,
},
["Teletrasporta Personaggio al Punto d'Impatto"] = {
102930,
},
["Radice del Gancio Demoniaco"] = {
102937,
},
["Maledizione della Rana"] = {
102938,
109314,
},
["Maledizione della Puzzola"] = {
102939,
},
["Maledizione della Tartaruga"] = {
102940,
},
["Maledizione della Gru"] = {
102941,
},
["Maledizione del Coccodrillo"] = {
102942,
},
["Interazione con Anziano"] = {
102944,
},
["Shadowcloak Stalker Cosmetic"] = {
102951,
},
["The Rumpus: Summon Combatant"] = {
102952,
},
["Nella Rissa"] = {
102953,
},
["Forcecast Transform Crane"] = {
102955,
},
["Forcecast Transform Crocodile"] = {
102956,
},
["Forcecast Transform Fish"] = {
102957,
},
["Forcecast Transform Frog"] = {
102958,
},
["Forcecast Transform Skunk"] = {
102959,
},
["Forcecast Transform Turtle"] = {
102960,
},
["HMC Dummy Effect Demon Creator 1"] = {
102961,
},
["Rimuovi Trasformazioni"] = {
102962,
},
["The Rumpus: Aura Complete"] = {
102963,
},
["CPR: General Trigger to Mishka"] = {
102964,
},
["Evocazione: Mishka - Aura Testo"] = {
102968,
102969,
},
["Script Salvataggio di Kiryn"] = {
102970,
},
["Evocazione: Kiryn"] = {
102971,
105977,
125794,
131004,
},
["Flag Kiryn Tracking Quest"] = {
102972,
},
["Abbandono Punto Strategico"] = {
102973,
},
["Rimuovi Tracciamento Missione di Kiryn"] = {
102974,
},
["Ombre Cercanti"] = {
102983,
102984,
102985,
},
["Script Salvataggio di Rivett"] = {
102986,
},
["Flag Rivett Tracking Quest"] = {
102987,
},
["Evocazione: Rivett"] = {
102988,
105978,
106232,
113016,
125820,
131002,
},
["Salto di Rivett"] = {
102991,
},
["The Rumpus: Summon Brute"] = {
102993,
},
["Cammino d'Ombra"] = {
102994,
103020,
158783,
158785,
158786,
193595,
355675,
1237880,
},
["Foro dell'Ombra"] = {
102995,
102996,
102997,
},
["Lancio del Riso"] = {
102998,
},
["Rimuovi Tracciamento Missione di Rivett"] = {
102999,
},
["Colpo Sbilanciante"] = {
103000,
166779,
333845,
396019,
1259631,
},
["Script Salvataggio di Gorrok"] = {
103007,
},
["Ombre Aspiranti"] = {
103013,
103016,
},
["Flag Gorrok Tracking Quest"] = {
103014,
},
["Evocazione: Gorrok"] = {
103015,
105980,
131003,
},
["Agguato d'Ombra"] = {
103018,
131262,
},
["Rimuovi Tracciamento Missione di Gorrok"] = {
103022,
},
["Script Salvataggio di Shokia"] = {
103026,
},
["Flag Shokia Tracking Quest"] = {
103027,
},
["Evocazione: Shokia"] = {
103028,
105981,
125808,
131005,
},
["Rimuovi Tracciamento Missione di Shokia"] = {
103029,
},
["Forcecast Ride Vehicle"] = {
103031,
107050,
},
["Force Reaction Tushui Monks"] = {
103051,
},
["Generic Quest Invisibility Detection 25"] = {
103059,
},
["Salto Roccia A"] = {
103069,
},
["Salto Roccia B"] = {
103070,
},
["Forcecast Rock Jump A"] = {
103071,
},
["Forcecast Rock Jump B"] = {
103072,
},
["Generazione Gruppo Uccisione Istantanea"] = {
103073,
},
["Tartaruga di Lunacupa"] = {
103074,
},
["Palloncino di Lunacupa"] = {
103076,
140218,
},
["Salto Roccia C"] = {
103077,
},
["Forcecast Rock Jump C"] = {
103078,
},
["Aura Borsa Sinistra"] = {
103080,
},
["Orso Danzante di Lunacupa"] = {
103081,
},
["Aura Borsa Destra"] = {
103082,
},
["Aura d'Elettricità"] = {
103105,
},
["Boss Emote - Unstable Solinoid"] = {
103106,
},
["Evocazione: Gruppo di Solenoidi"] = {
103107,
},
["Cosmetic Rope Beam"] = {
103109,
119901,
119959,
},
["Liberazione Jinyu"] = {
103115,
},
["Costringi Spirito dell'Acqua"] = {
103116,
},
["The Great Banquet: Summon Wu's Mug"] = {
103120,
},
["The Great Banquet: Despawn Wu's Mug"] = {
103121,
},
["Cattura lo Spirito dell'Acqua"] = {
103124,
},
["Grumolo"] = {
103125,
},
["Riempimento Barile"] = {
103126,
134641,
184755,
396616,
396698,
396699,
},
["Flying Colors: Quest Complete"] = {
103138,
},
["Vedi Script Fuochi"] = {
103143,
},
["Jade Forest - Wreck of the Sky Shark - Invisibility Detection 15"] = {
103144,
},
["Jade Forest - Wreck of the Sky Shark - Invisibility Detection 16"] = {
103145,
},
["Jade Forest - Wreck of the Sky Shark - Invisibility Detection 17"] = {
103146,
},
["Jade Forest - Wreck of the Sky Shark - Invisibility Detection 18"] = {
103147,
},
["Raffica Virtuosa"] = {
103149,
103151,
103161,
},
["Teletrasporta uno Spirito Giocoso a Locazione 1"] = {
103152,
},
["Residuo di Fogliarossa"] = {
103153,
},
["Teletrasporta uno Spirito Giocoso a Locazione 2"] = {
103154,
},
["Teletrasporta uno Spirito Giocoso a Locazione 3"] = {
103155,
},
["Teletrasporta uno Spirito Giocoso a Locazione 4"] = {
103156,
},
["A Strong Back: Dragging Aura On"] = {
103157,
},
["A Strong Back: Dragging Aura Off"] = {
103158,
},
["Sbronzo"] = {
103164,
118101,
158559,
176156,
1300575,
1303890,
},
["Cancel See Eastern Fire"] = {
103165,
},
["Cancel See Western Fire"] = {
103166,
},
["Cancel See Southern Fire"] = {
103167,
},
["Cancel See Northern Fire"] = {
103168,
},
["Renna dell'Aiutante"] = {
103170,
},
["Vendetta della Terra"] = {
103173,
103174,
103176,
103177,
103178,
165843,
},
["Ombre Colanti"] = {
103175,
103182,
201037,
205014,
205015,
},
["Sangue Nero della Terra"] = {
103180,
103785,
103851,
},
["Salva Cucciolo"] = {
103181,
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
["An Windfur Companion (Summon)"] = {
103206,
},
["Rischio di Prossimità"] = {
103220,
},
["De-Giadificazione"] = {
103224,
},
["Attivazione Catapulta"] = {
103231,
122204,
},
["Evocazione: Soldato Caduto"] = {
103233,
},
["Sguardo Fisso"] = {
103236,
295022,
},
["The Debriefing 02: Summon Sully Vehicle"] = {
103237,
},
["The Debriefing 02: Teleport In"] = {
103239,
},
["Nave dell'Alleanza"] = {
103240,
},
["Obbedienza Totale"] = {
103241,
110096,
},
["Proximity Risk - TEST VERSION"] = {
103242,
},
["Aura Guardiana Spirito dell'Acqua"] = {
103244,
103245,
105890,
},
["Effetto Tomba di Ghiaccio"] = {
103249,
},
["Attivazione Tomba di Ghiaccio"] = {
103250,
},
["Gabbia del Procione Raccolto"] = {
103253,
},
["Giada Tonante"] = {
103254,
},
["Recupero del Cadavere"] = {
103259,
122177,
122187,
122188,
},
["Update Zone Auras, Phase Shift, and Interactions"] = {
103261,
177502,
232929,
334265,
},
["Rapporto di Sully"] = {
103274,
},
["The Debriefing 02: Assemble Raccoon Cage Effect"] = {
103290,
},
["Rimozione Minaccia Manto d'Ombra"] = {
103319,
},
["Contenuto del Carrello di Palloncini"] = {
103320,
},
["Giada Tonante (Effetto)"] = {
103323,
},
["Ora del Crepuscolo"] = {
103327,
106174,
106370,
106371,
106389,
},
["Generic Quest Invisibility Detection 20"] = {
103339,
},
["Raffica del Crepuscolo"] = {
103362,
103363,
103526,
108172,
236442,
236516,
},
["Attivazione Dispensatore di Droni"] = {
103366,
},
["Bungee Jump 01"] = {
103367,
},
["Summon Bungie Bunny 01"] = {
103368,
},
["Raggio Bungee"] = {
103397,
},
["Centra AOI"] = {
103399,
},
["Reverse Cast Bungie Beam"] = {
103401,
},
["Rimpiazzare Guida dell'Avventuriero di Lunacupa"] = {
103413,
},
["Beneficio Furtività Agguato d'Ombra"] = {
103420,
},
["Difensore Eroico"] = {
103421,
},
["Rapporto di Rell"] = {
103422,
},
["The Debriefing 01: Summon Rell Vehicle"] = {
103425,
},
["The Debriefing 01: Teleport In"] = {
103428,
},
["An Windfur Companion Aura"] = {
103429,
},
["The Debriefing 01: Summon Sully"] = {
103430,
},
["The Debriefing 01: Summon Little Yu"] = {
103431,
},
["The Debriefing 01: Despawn Summons"] = {
103432,
},
["Reverse Cast Beam"] = {
103433,
},
["Ombre d'Interruzione"] = {
103434,
103948,
},
["Raggio Bungee 02"] = {
103436,
},
["The Debriefing 01: Summon Master"] = {
103437,
},
["Summon Bungie BEAM Bunny 01"] = {
103439,
},
["Rimuovi Raggio"] = {
103442,
},
["Raggio Bungee 03"] = {
103443,
},
["The Debriefing 01: Amber's Anim Aura"] = {
103444,
},
["The Debriefing 01: Summon Foe"] = {
103445,
},
["Evocazione: Cassa di Rifornimenti Intatta"] = {
103446,
},
["Player Summon Supply Crate"] = {
103447,
},
["Generic Quest Invisibility Detection 21"] = {
103458,
},
["Giadificazione"] = {
103475,
104147,
104563,
134216,
},
["Esamina Statua di Giada"] = {
103487,
},
["Cristallo Echeggiante"] = {
103494,
103545,
103640,
},
["Ombra della Decadenza"] = {
103521,
103571,
103627,
103946,
104002,
105336,
109187,
110780,
},
["Dispersione d'Ombra"] = {
103527,
104031,
106836,
245584,
245585,
249078,
249079,
254615,
254616,
},
["Selezione Bersaglio"] = {
103528,
},
["Shadowcloak Aggro Check, Stealth"] = {
103530,
},
["The Debriefing 02: Southeastern Credit"] = {
103531,
},
["The Debriefing 02: Southwestern Credit"] = {
103532,
},
["The Debriefing 02: Northern Credit"] = {
103533,
},
["Pericolo"] = {
103534,
250391,
257332,
262032,
280756,
305439,
359761,
},
["Trigger Water Spirit Completion"] = {
103535,
},
["The Debriefing 02: Summon Amber"] = {
103537,
},
["The Debriefing 02: Summon Little Yu"] = {
103539,
},
["The Debriefing 02: Summon Rell"] = {
103540,
},
["The Debriefing 02: Summon Master"] = {
103542,
},
["The Debriefing 02: Despawn Summons"] = {
103543,
},
["Carro Giocattolo di Lunacupa"] = {
103544,
},
["Zeppelin di Lunacupa"] = {
103549,
},
["Cleanse Spirit Trigger"] = {
103551,
},
["Evocazione: Ammiraglio Taylor"] = {
103552,
},
["Cleanse Spirit Target"] = {
103553,
},
["Dardo di Giada"] = {
103554,
},
["Scorticatura di Giada"] = {
103555,
},
["Bomba Fumogena Soffocante"] = {
103558,
103790,
1266593,
1266595,
},
["Interruzione Scorticatura di Giada"] = {
103560,
},
["Barriera di Lame Inferiore"] = {
103562,
},
["The Debriefing 03: Teleport In"] = {
103563,
},
["The Debriefing 03: Summon Yu Vehicle"] = {
103564,
},
["The Debriefing 03: Summon Sully"] = {
103566,
},
["The Debriefing 03: Summon Amber"] = {
103567,
},
["The Debriefing 03: Summon Rell"] = {
103568,
},
["The Debriefing 03: Summon Master"] = {
103569,
},
["Rapporto di Yu"] = {
103570,
},
["Test - Fire Nova Aura"] = {
103574,
},
["The Debriefing 03: Sign Credit"] = {
103575,
},
["Uccisione Torso"] = {
103576,
},
["Pozzanghera in Fiamme"] = {
103577,
},
["Purifying Light Grow"] = {
103579,
},
["The Debriefing 03: Despawn Summons"] = {
103580,
},
["Uccisione Braccio"] = {
103581,
},
["Purifying Light Summon 1"] = {
103584,
},
["Purifying Light Summon 2"] = {
103585,
},
["Purifying Light Summon 3"] = {
103586,
},
["Pony Marino"] = {
103588,
},
["Frozen Servitor Spawn Missle 2"] = {
103589,
},
["Frozen Servitor Spawn Missle 3"] = {
103590,
},
["Evocazione: Karasshi l'Audace"] = {
103592,
105882,
105899,
113087,
},
["Uccisione Spalla"] = {
103593,
},
["Frozen Servitor Spawn Visual"] = {
103595,
},
["Uccisione Testa"] = {
103596,
},
["Purifying Light Targeting"] = {
103600,
},
["Chiuso!"] = {
103602,
},
["Ammaliamento Taylor"] = {
103605,
},
["The Debriefing 04: Teleport In"] = {
103608,
},
["The Debriefing 04: Summon Amber Vehicle"] = {
103609,
},
["Evocazione: Controllo Completamento Pergamena"] = {
103610,
},
["The Debriefing 04: Summon Master"] = {
103611,
},
["The Debriefing 04: Despawn Summons"] = {
103615,
},
["Rapporto di Amber"] = {
103616,
103823,
103824,
},
["Schizzi di Sangue Periodici"] = {
103617,
},
["Visuale Occhi con Schizzi di Sangue"] = {
103618,
},
["The Debriefing 04: Summon Sniper Rifle"] = {
103619,
},
["The Debriefing 04: Sniper Rifle Teleport"] = {
103620,
},
["The Debriefing 04: Summon Sully"] = {
103623,
},
["Corruzione Profonda"] = {
103628,
105171,
105173,
107975,
107976,
107977,
108220,
109389,
109390,
116319,
117739,
217942,
1256276,
1256278,
},
["The Debriefing 04: Summon Hozen Guard, Idle"] = {
103629,
},
["Evocazione: Rinoceronte Cavalcabile Addestrato"] = {
103633,
},
["Vapori Fusi"] = {
103635,
103968,
108233,
108235,
},
["Evocazione: Cristallo Echeggiante"] = {
103639,
},
["Bagno nella Gelatina"] = {
103644,
151052,
151079,
152423,
152693,
152694,
250684,
327459,
},
["Detonazione Purificante"] = {
103648,
103651,
241345,
295337,
295338,
295352,
295354,
295357,
295358,
295364,
295366,
299345,
299347,
303765,
323072,
323195,
334053,
353312,
389443,
454605,
1247922,
1253638,
},
["Fumo del Sogno"] = {
103652,
},
["Purificato"] = {
103653,
103654,
117235,
122840,
142654,
143523,
144452,
146022,
229279,
310362,
412101,
1216088,
1301963,
},
["Evocazione: Controllo Completamento Loto"] = {
103659,
},
["Magicassalto"] = {
103669,
109888,
143431,
145563,
},
["[DND] Release Spirit"] = {
103672,
},
["Autorespinta 50 Verticale"] = {
103673,
},
["Onda della Virtù"] = {
103676,
103677,
103678,
103680,
103681,
103684,
},
["Wave of Virtue Grow"] = {
103683,
},
["The Debriefing 01: Force Summon Foe"] = {
103685,
},
["Spirito Visione"] = {
103691,
},
["[DND] Wailing Ancestor Transform"] = {
103694,
},
["Assalto Magistrale"] = {
103695,
192967,
},
["Assalto Gemello"] = {
103696,
271455,
},
["Evocazione: Strega di Giada"] = {
103701,
},
["The Debriefing 01: Summon Leader"] = {
103702,
},
["The Debriefing 01: Force Summon Leader"] = {
103703,
},
["Sangue di Go'rath"] = {
103704,
103932,
109352,
109361,
109365,
},
["[DND] Soul Visual TEMP"] = {
103708,
},
["Shadowbat Cosmetic"] = {
103714,
103756,
},
["An Windfur (Boss Fight summon)"] = {
103715,
},
["Asira Drake Force Asira to Dismount"] = {
103719,
},
["Discesa di Asira"] = {
103720,
},
["Salita sull'Albero dei Cuccioli Pandaren"] = {
103721,
},
["The Debriefing 02: Rell Credit"] = {
103722,
},
["Cosmetic - Hydra Sleep"] = {
103723,
},
["Fuoco d'Artificio di Lunacupa"] = {
103740,
},
["Kick Vacant Destroyer"] = {
103745,
},
["Cosmetic - Freeze at Stand 0.0 sec Anim Kit (Death Cancels)"] = {
103749,
},
["The Debriefing 03: Little Statue Aura"] = {
103752,
},
["The Debriefing 03: Big Statue Aura"] = {
103753,
},
["Epifania del Crepuscolo"] = {
103754,
103755,
},
["Crepuscolo Avvolgente"] = {
103762,
},
["Rimozione Dislocazione"] = {
103764,
},
["Crepuscolo Corruttore"] = {
103767,
103769,
},
["Corrupting Twilight Targeting"] = {
103768,
},
["Corrupting Twilight Summon 1"] = {
103770,
},
["Corrupting Twilight Summon 2"] = {
103771,
},
["Corrupting Twilight Summon 3"] = {
103772,
},
["Corrupting Twilight Grow"] = {
103773,
},
["Crepuscolo"] = {
103774,
103775,
243499,
373188,
},
["Onda del Crepuscolo"] = {
103778,
103780,
103781,
103782,
103783,
103784,
},
["Generic Quest Invisibility Detection 29"] = {
103786,
},
["Control GUID Script Cast Dest (Use Override Points)"] = {
103789,
},
["Shadowcloak Aggro Check, Base"] = {
103793,
},
["The Debriefing 04: Hozen Guard Check"] = {
103794,
},
["The Debriefing 04: Spacer Aura 01"] = {
103811,
},
["The Debriefing 04: Spacer Aura 02"] = {
103812,
},
["Fuoco Nascente"] = {
103813,
103817,
},
["The Debriefing 04: Spacer Aura 03"] = {
103814,
},
["The Debriefing 04: Spacer Aura 04"] = {
103815,
},
["The Debriefing 04: Spacer Aura 05"] = {
103816,
},
["Totem del Fuoco Nascente"] = {
103819,
108374,
},
["The Debriefing 04: Force Switch to Seat 1"] = {
103820,
},
["Vortice Terrigeno"] = {
103821,
104512,
109615,
},
["The Debriefing 04: Force Switch to Seat 2"] = {
103825,
},
["Doppia Carica"] = {
103827,
},
["Araldo della Guerra"] = {
103828,
213427,
237744,
340718,
356353,
356356,
},
["The Debriefing 04: Summon Hozen Guard, Charge Stage 5"] = {
103839,
},
["Sully Tira"] = {
103841,
},
["The Debriefing 04: Sully's Unit Frame"] = {
103843,
},
["Aggiornamento la Strega di Giada"] = {
103845,
},
["Essenza Misteriosa Superiore"] = {
103847,
},
["Essenza Misteriosa Inferiore"] = {
103848,
},
["The Debriefing 04: Summon 30 Second Timer"] = {
103849,
},
["Creazione Frammento Etereo"] = {
103850,
},
["The Debriefing 04: Force Hozen Guard Check"] = {
103852,
},
["The Debriefing 04: Summon Hozen Guard, Wander"] = {
103854,
},
["Lancio di Giada"] = {
103855,
},
["The Debriefing 04: Summon Hozen Guard, Patrol"] = {
103856,
},
["The Debriefing 04: Hozen Guard Check Backup"] = {
103858,
},
["Nova di Giada"] = {
103859,
},
["The Debriefing 04: Spacer Aura 06"] = {
103865,
},
["The Debriefing 04: Summon Barrel"] = {
103867,
},
["Teletrasporto: Santuario dei Draghi Neri"] = {
103868,
},
["The Debriefing 04: Summon 35 Second Timer"] = {
103871,
},
["Evocazione: Zin'jun"] = {
103883,
},
["Potenzia Bastone di Pei-Zhi"] = {
103884,
},
["Bastone di Pei-Zhi"] = {
103885,
},
["The Debriefing 04: Copy Damage Aura"] = {
103898,
},
["The Debriefing 04: Body Aura"] = {
103899,
},
["Ping Zin'Jun 01"] = {
103900,
},
["Ping Zin'Jun 02"] = {
103901,
},
["Ping Zin'Jun 03"] = {
103902,
},
["Ping Zin'Jun 04"] = {
103903,
},
["Torrente del Gelo"] = {
103904,
103962,
104050,
104055,
104058,
},
["The Debriefing 04: Summon Hellscream's Vanguard"] = {
103906,
},
["The Debriefing 04: Summon Hozen Guard, Charge Stage 6"] = {
103907,
},
["Evocazione: Gatto di Giada Stregato"] = {
103910,
},
["Ping Zin'Jun 05"] = {
103912,
},
["Assalto di Paura"] = {
103913,
245231,
},
["Combatti!"] = {
103920,
400385,
426561,
},
["Kill Icy Tomb"] = {
103921,
},
["Durata Combattimento"] = {
103925,
},
["Durata Festa"] = {
103929,
},
["Bevi e Brinda!"] = {
103930,
},
["Festeggia!"] = {
103931,
},
["Acque dell'Eternità"] = {
103952,
103954,
},
["Acque Curative"] = {
103956,
164887,
178661,
252868,
260874,
303437,
389312,
},
["Vilspada"] = {
103966,
183016,
183019,
183210,
183226,
183370,
183641,
183643,
187015,
187656,
187661,
203557,
204497,
213241,
213243,
232893,
233563,
233710,
236167,
240945,
241197,
290286,
290287,
290288,
472802,
1225127,
1225130,
},
["Sangue Conferisce"] = {
103969,
},
["Vilbruciatura"] = {
103972,
180367,
184228,
184233,
184256,
197747,
216829,
217521,
217526,
217530,
217803,
217804,
218360,
222141,
224688,
231848,
239180,
239642,
240378,
240379,
241262,
243255,
248500,
248501,
248502,
251975,
251993,
252457,
},
["Interruzione Completamento Rituale"] = {
103975,
},
["Piano Cottura Cranico"] = {
103977,
103997,
},
["[DND] Spirit Catcher Visual"] = {
103979,
},
["Stile della Tigre"] = {
103985,
331672,
443575,
},
["Ox Cart Guardian Aura"] = {
103986,
},
["Fiamme Abissali"] = {
103992,
245208,
},
["The Debriefing 02: Summon Tiger"] = {
103994,
},
["The Debriefing 02: Force Summon Tiger"] = {
103995,
},
["Evocazione: Yak"] = {
103999,
114096,
306530,
306559,
},
["Evocazione: Carretto con Yak"] = {
104000,
},
["Ox Follow Trigger"] = {
104003,
},
["Ox Despawn Trigger"] = {
104004,
},
["Mirino Leggero"] = {
104005,
},
["Spingi"] = {
104008,
},
["Credito Gong della Pausa Pranzo"] = {
104012,
},
["Emote Stordimento"] = {
104015,
},
["Bersaglio Valido"] = {
104016,
},
["The Debriefing 02: Summon Raccoon"] = {
104021,
},
["Credito Spruzzo d'Acqua"] = {
104023,
},
["Interruzione Rituale - Evocazione: Pei-Zhi"] = {
104030,
},
["Interruzione Rituale - Evocazione: Shan Jitong"] = {
104032,
},
["Portal Beam: Green, Connector"] = {
104034,
},
["Portal Beam: Green, Self"] = {
104038,
},
["Lanterna Lunare"] = {
104047,
},
["Lanterna della Celebrazione"] = {
104049,
},
["Scelta Bersaglio"] = {
104052,
},
["The Debriefing 02: Summon Ambushing Hozen"] = {
104053,
},
["The Debriefing 02: Force Summon Hozen"] = {
104054,
},
["Generic Dummy"] = {
104080,
},
["See Quest Invis 6 (Targeted)"] = {
104087,
},
["Scatena Bastone di Pei-Zhi"] = {
104105,
},
["The Debriefing 03: Summon Socks"] = {
104114,
},
["Liberazione Spirito di Fuoco"] = {
104115,
},
["Forcecast - Unleashed Staff of Pei-Zhi"] = {
104116,
},
["The Debriefing 03: Summon Widow"] = {
104119,
},
["Testo Saggezza Scimmiesca"] = {
104126,
},
["Saggezza Scimmiesca"] = {
104127,
},
["See Quest Invis 2 (Targeted)"] = {
104132,
},
["[DND] Shan Jitong's Ritual Magic"] = {
104149,
},
["The Mission: Forcecast Summon Cannon Bunny"] = {
104157,
},
["[DND] Ritual Magic Beam"] = {
104158,
},
["Pinguino"] = {
104560,
},
["[DND] Ritual of Spiritbinding Bolt PZ"] = {
104173,
},
["[DND] Ritual of Spiritbinding Bolt Golem"] = {
104175,
},
["[DND] Trigger Ritual Bolt"] = {
104183,
},
["Morso Alcolico"] = {
104195,
},
["REMOVE Quest Invis 3 (Targeted)"] = {
104196,
},
["Scatto del Demone"] = {
104205,
188857,
},
["Unit Frame Test"] = {
104212,
},
["Tiro Lunare"] = {
104214,
104313,
104688,
423924,
},
["Fornitura Campione di Tossina"] = {
104215,
},
["Veleno degli Hozen di Kiryn"] = {
104236,
},
["Carpa Dorata in Brodo"] = {
104237,
},
["Lancio Veleno di Kiryn"] = {
104238,
},
["[DND] Shan Escape"] = {
104241,
},
["Effetto Erbe Risananti"] = {
104244,
},
["Pasticcio di Pesce"] = {
104297,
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
["Richiamo Inseguitore Maligno"] = {
104316,
193331,
193332,
196273,
196274,
196281,
334727,
364750,
364751,
464874,
464880,
464881,
474397,
474398,
474399,
},
["Imp Selvaggio"] = {
104317,
215817,
215818,
215819,
279910,
296553,
464894,
1250204,
},
["Risucchio Psichico"] = {
104322,
104323,
207175,
207412,
},
["Venti Spaventati"] = {
104332,
},
["Aura Venti Spaventati"] = {
104333,
},
["+9 Tutti gli Attributi"] = {
104335,
},
["Rapporto di Riggo"] = {
104342,
104344,
},
["Rapporto di Kiryn"] = {
104343,
},
["Rapporto di Shokia"] = {
104345,
104474,
104475,
},
["Sguardo dell'Ombra"] = {
104347,
109391,
1216093,
},
["Scouting Report 01: Summon Gorrok Vehicle"] = {
104348,
},
["Scouting Report 01: Summon Riko"] = {
104350,
},
["Scouting Report 01: Summon Shokia"] = {
104351,
},
["Scouting Report 01: Summon Kiryn"] = {
104353,
},
["Scouting Report 01: Teleport In"] = {
104354,
},
["Scouting Report 01: Summon Master"] = {
104355,
},
["Scouting Report 01: Despawn Summons"] = {
104357,
},
["Cosmetic - Loot Sparkles LARGE (Mod Aura Vision 1)"] = {
104361,
},
["Pioggia Acida Inizializza"] = {
104362,
},
["Evocazione: Veicolo"] = {
104364,
123306,
154609,
207456,
207506,
207574,
207575,
209635,
267258,
267453,
332712,
339160,
345064,
1250260,
1250261,
1253883,
1286171,
1286186,
1286421,
1286426,
1290930,
1290932,
},
["Scouting Report 02: Summon Kiryn Vehicle"] = {
104365,
},
["Evocazione: Gessino"] = {
104366,
},
["Scouting Report 02: Summon Riko"] = {
104367,
},
["Scouting Report 02: Summon Shokia"] = {
104368,
},
["Scouting Report 02: Teleport In"] = {
104369,
},
["Scouting Report 02: Summon Master"] = {
104370,
},
["Scouting Report 02: Despawn Summons"] = {
104371,
},
["Sangue Nero di Go'rath"] = {
104377,
104378,
},
["Maestro Zen Cuoco"] = {
104382,
125322,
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
["Lanciascura"] = {
104394,
158404,
},
["Attributi Gloriosi"] = {
104395,
},
["Scouting Report 03: Summon Riko Vehicle"] = {
104399,
},
["Muro d'Ombra"] = {
104400,
200181,
241598,
241937,
},
["Colpo Critico Pregevole"] = {
104404,
},
["Precisione Superiore"] = {
104408,
},
["Velocità Smodata"] = {
104409,
249998,
},
["Scouting Report 03: Summon Shokia"] = {
104410,
},
["Pioggia Acida Incantesimo Espulsione"] = {
104411,
},
["Scouting Report 03: Summon Kiryn"] = {
104412,
},
["Scouting Report 03: Teleport In"] = {
104413,
},
["Passo del Pandaren"] = {
104414,
},
["Scouting Report 03: Summon Master"] = {
104415,
},
["Scouting Report 03: Despawn Summons"] = {
104418,
},
["Forza Eccellente"] = {
104419,
},
["Maestria Pregevole"] = {
104420,
},
["Spruzzo Risanante"] = {
104422,
},
["Soffiavento"] = {
104423,
104425,
104509,
104510,
125373,
126014,
},
["Spirito di Giada"] = {
104427,
104993,
},
["Forza Elementale DND"] = {
104428,
},
["Forza Elementale"] = {
104430,
116616,
154457,
154458,
},
["Pioggia Acida Incantesimo Espulsione INVOLONTARIA"] = {
104431,
},
["Acciaio Danzante"] = {
104434,
118334,
118335,
120032,
272026,
408975,
408976,
},
["Colosso"] = {
104440,
116631,
},
["Acqua Fluente DND"] = {
104441,
},
["Canto del Fiume"] = {
104442,
116660,
},
["Scouting Report 03: Summon Jinyu"] = {
104443,
},
["Scouting Report 03: Summon Scout"] = {
104444,
},
["Scouting Report 03: Force Summon Jinyu"] = {
104446,
},
["Scouting Report 03: Force Summon Scout"] = {
104447,
},
["Evocazione: Ji Palmo Infuocato"] = {
104450,
105306,
117973,
},
["Scouting Report 04: Summon Shokia Vehicle"] = {
104462,
},
["Lancio Stella"] = {
104463,
137120,
137139,
372092,
},
["Impatto Lancio Stella"] = {
104464,
},
["Vil Entrata"] = {
104468,
},
["Scouting Report 04: Despawn Summons"] = {
104469,
},
["Pesce Esploso"] = {
104470,
},
["Scouting Report 04: Sniper Rifle Teleport"] = {
104471,
},
["Scouting Report 04: Summon Kiryn"] = {
104472,
},
["Interruzione Storia"] = {
104473,
},
["Scouting Report 04: Force Switch to Seat 1"] = {
104476,
},
["Scouting Report 04: Force Switch to Seat 2"] = {
104477,
},
["Charge Decoder Ring"] = {
104480,
},
["Scouting Report 04: Teleport In"] = {
104481,
},
["Scouting Report 04: Summon Jinyu Guard, Idle"] = {
104484,
},
["Scouting Report 04: Summon Jinyu Guard, Patrol"] = {
104485,
},
["Scouting Report 04: Summon Jinyu Guard, Wander"] = {
104486,
},
["Trigger Ji Air Plateau Departure"] = {
104489,
},
["Forcecast Trigger Ji Air Plateau Departure"] = {
104490,
},
["Jeremy's Dummy Aura"] = {
104494,
},
["Acque Alcoliche"] = {
104495,
},
["Scouting Report 04: Summon Riko"] = {
104505,
},
["Acqua Rinfrescante"] = {
104513,
367177,
},
["Pony di Lunacupa"] = {
104515,
},
["Luce Filtrante"] = {
104516,
104528,
},
["Montone di Khaz Modan"] = {
104517,
},
["Reverse Cast Rope Beam"] = {
104526,
},
["Sbocciatura Velenifera"] = {
104527,
},
["Bocciolo di Morte 01"] = {
104529,
},
["Bocciolo di Morte 02"] = {
104530,
},
["Bocciolo di Morte 03"] = {
104531,
},
["Bocciolo di Morte 04"] = {
104532,
},
["Bocciolo di Morte 05"] = {
104533,
},
["Bocciolo di Morte 06"] = {
104535,
},
["Bocciolo di Morte 07"] = {
104536,
},
["Bocciolo di Morte 08"] = {
104538,
},
["Bocciolo di Morte 09"] = {
104539,
},
["Sbarramento di Lava"] = {
104540,
104545,
173480,
173482,
173484,
173489,
176356,
176357,
176358,
176369,
469713,
469716,
},
["Bocciolo di Morte Impatto"] = {
104541,
},
["Consegna Cervo Ubriaco"] = {
104542,
},
["Inizializzazione"] = {
104555,
143694,
196755,
207821,
217137,
218127,
246504,
1216161,
},
["Soffiavento DND"] = {
104561,
104562,
},
["Give Player Singed Cipher"] = {
104569,
},
["Cosmetic - Skipping Aura"] = {
104570,
},
["Evocazione: Aysa"] = {
104571,
106636,
114728,
115332,
115334,
115493,
117497,
118499,
120344,
126059,
},
["Play Movie - Deathwing 3"] = {
104574,
},
["Boss Emote - Jes-Tereth 01"] = {
104575,
},
["Boss Emote - Jes-Tereth 02"] = {
104576,
},
["Boss Emote - Varian 01"] = {
104577,
},
["Boss Emote - Varian 02"] = {
104578,
},
["Boss Emote - Varian 03"] = {
104579,
},
["Boss Emote - Varian 04"] = {
104580,
},
["Decifrazione"] = {
104581,
123542,
123545,
123602,
283065,
364892,
366214,
366215,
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
385631,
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
417461,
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
424532,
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
439420,
451741,
},
["Boss Emote - Varian 05"] = {
104582,
},
["Boss Emote - Jes-Tereth 03"] = {
104583,
},
["Boss Emote - Taylor 01"] = {
104584,
},
["Boss Emote - Taylor 02"] = {
104585,
},
["Boss Emote - Taylor 03"] = {
104587,
},
["Boss Emote - Taylor 04"] = {
104588,
},
["Boss Emote - Taylor 05"] = {
104592,
},
["Forcecast Summon Aysa, Wind Chamber"] = {
104593,
},
["Richiamo del Saggio degli Spiriti"] = {
104596,
},
["Credito Sentinella Eloria"] = {
104609,
},
["Credito Lumian Soffiastelle"] = {
104610,
},
["Credito Nayeth Lunagelida"] = {
104611,
},
["Trigger Aysa Wind Chamber Middle"] = {
104612,
},
["Credito Finelar Calca Nebbia"] = {
104613,
},
["Forcecast Trigger Aysa Wind Chamber Middle"] = {
104614,
},
["Trigger Aysa Wind Chamber Rear"] = {
104615,
},
["Forcecast Trigger Aysa Wind Chamber Rear"] = {
104616,
},
["Animale Felice"] = {
104619,
354102,
},
["Controllo Capriola"] = {
104621,
105036,
105740,
105773,
105777,
},
["Creazione Petizione del Mercante"] = {
104629,
},
["Raccolta Petizione del Mercante"] = {
104644,
},
["Widow Greenpaw Death Sequence"] = {
104656,
},
["[DND] Absorb Wayward Ancestor Trigger"] = {
104659,
},
["Evocazione: Scurovento"] = {
104670,
},
["Dreadlord Debilitator Cosmetic"] = {
104672,
},
["Scouting Report 02: Summon Harmless Raccoon"] = {
104676,
},
["Flagello Debilitante"] = {
104678,
},
["Scouting Report 02: Force Summon Alliance Soldier"] = {
104679,
},
["Scouting Report 02: Force Summon Raccoon"] = {
104680,
},
["Rovesciamento di Giada"] = {
104681,
},
["Un Altro Giro"] = {
104685,
},
["[DND] Wayward Ancestor Transform/Visual"] = {
104689,
},
["Scouting Report 03: Kiryn Transform"] = {
104696,
},
["Frantumazione del Maelstrom"] = {
104698,
},
["Uccisione Shin"] = {
104701,
},
["[DND] Back to Nature"] = {
104702,
},
["Rete dei Jinyu"] = {
104716,
},
["Scouting Report 03: Summon Soldier"] = {
104719,
},
["Elmetto del Soldato"] = {
104720,
},
["Scouting Report 04: Summon Soldier"] = {
104721,
},
["Scouting Report 04: Summon Master"] = {
104722,
},
["An Windfur Companion (Initial Summon)"] = {
104723,
},
["Hawk Wing Fire Effect"] = {
104724,
107476,
107477,
117638,
},
["Equipaggiamento dell'Assassino"] = {
104726,
106283,
136033,
},
["Scouting Report 04: Summon Barrel"] = {
104728,
},
["Evocazione: Spirito Pacifico della Bestia"] = {
104732,
},
["Aura Guardiana Stanza del Vento di Aysa"] = {
104734,
},
["Infusione di Erbe"] = {
104735,
},
["Evocazione: Spirito Furente della Bestia"] = {
104736,
},
["Lancio Spirito Imbottigliato"] = {
104737,
},
["Evocazione: Spirito Imbottigliato"] = {
104740,
},
["Scouting Report 04: Summon Jinyu Guard, Charge Stage 3"] = {
104741,
},
["Scouting Report 04: Summon Jinyu Guard, Charge Stage 4"] = {
104744,
},
["Visione Demoniaca"] = {
104746,
186631,
213486,
},
["Immersione Trivella"] = {
104747,
},
["Forcecast to Master for Aysa See Invis"] = {
104748,
},
["Credito Capitano Rufus Mantoduro"] = {
104755,
},
["Teletrasporto: Santuario dei Draghi di Smeraldo"] = {
104761,
247889,
},
["Phase Shift: Dragon Fight + Normal"] = {
104762,
},
["Teletrasporto: Santuario dei Draghi di Bronzo"] = {
104764,
},
["The Debriefing 04: Arrow"] = {
104766,
},
["Visuale Generazione di Arcurion"] = {
104767,
},
["Scouting Report 04: Knock Out Soldier"] = {
104769,
},
["Evocazione: Compagno di Jian"] = {
104770,
},
["Stato Collare"] = {
104771,
},
["Determinazione Assoluta"] = {
104773,
173189,
},
["Creatura Autoinvisibilità"] = {
104775,
},
["Evocazione: Ombra Bunny"] = {
104782,
104866,
104867,
},
["Lama Magica di Varo'then"] = {
104815,
104816,
104817,
104818,
104819,
},
["Lama Conficcata"] = {
104820,
104823,
109542,
},
["Arco del Magicassalto"] = {
104822,
105523,
105524,
},
["Fuoco Risanante"] = {
104838,
},
["Fuoco d'Artificio Impacchettato"] = {
104855,
},
["[DND] Polymorph Impact Only Visual"] = {
104857,
},
["Effetto Area Dolore Devastante"] = {
104876,
},
["Boss Emote - Alison Devay 01"] = {
104881,
},
["Furia di Shango"] = {
104888,
},
["Sangue Nero di Shu'ma"] = {
104894,
110746,
},
["Intruglio Schifoso"] = {
104895,
},
["Sangue Adombrato di Shu'ma"] = {
104896,
110748,
},
["Sangue Cremisi di Shu'ma"] = {
104897,
110750,
},
["Sangue Acido di Shu'ma"] = {
104898,
110743,
},
["Credito Capitano Ardan Scoppiabarili"] = {
104899,
},
["Sangue di Cobalto di Shu'ma"] = {
104900,
105027,
110747,
},
["Sangue Luminoso di Shu'ma"] = {
104901,
108221,
110753,
},
["Birra Chiara Esplosiva"] = {
104909,
},
["Primer Marinaio di Scoppiabarili"] = {
104910,
},
["Hobgoblin Arrabbiato"] = {
104917,
104918,
},
["Tripudio alla Pandaren"] = {
104924,
104958,
105190,
},
["Tocco Corruttore"] = {
104939,
108101,
203150,
203180,
245746,
245748,
254602,
254604,
},
["Credito Primo Ufficiale Williams"] = {
104941,
},
["Medita - Stordimento e Invisibilità"] = {
104947,
104974,
114269,
},
["Dormi Zzz"] = {
104951,
104984,
},
["Dragon Soul Paratrooper Kit"] = {
104953,
105008,
},
["Evocazione: Bombardiere Invisibile 1"] = {
104960,
},
["Risucchio Vile"] = {
104961,
},
["Lazo per Panda Rossi"] = {
104962,
},
["Evocazione: Bombardiere Invisibile 2"] = {
104966,
},
["Evocazione: Bombardiere Invisibile 3"] = {
104969,
},
["Evocazione: Bombardiere Invisibile 4"] = {
104970,
},
["Panda Rosso al Lazo"] = {
104971,
105512,
},
["Usa Prestigio"] = {
104975,
114246,
123475,
},
["Credito Panda Rosso Ubriaco"] = {
104976,
},
["In Ginocchio"] = {
104978,
105591,
114247,
186566,
186804,
197227,
259299,
316094,
1264579,
1279770,
},
["Evocazione: Candela"] = {
104979,
114248,
291342,
},
["Siedi"] = {
104980,
},
["Evocazione: Ka Pao"] = {
104985,
105094,
105667,
105838,
114561,
},
["Summon Mogu Attacker"] = {
104986,
},
["Summon Mogu Attacker Force Cast"] = {
104987,
},
["Acqua in Faccia"] = {
104988,
105142,
105604,
105719,
},
["Sveglia"] = {
104992,
105608,
212546,
213689,
233141,
},
["Dono di Sargeras"] = {
104998,
105009,
180106,
233458,
233459,
233460,
233461,
233462,
233463,
233464,
233465,
233466,
233467,
233468,
233469,
},
["Evocazione: Melma"] = {
104999,
105537,
221124,
313024,
336359,
411183,
},
["Evocazione: Elementale"] = {
105000,
135279,
158365,
213783,
222149,
231053,
231670,
267496,
267535,
287517,
346132,
346134,
347796,
347797,
354554,
354555,
364507,
370332,
403268,
455814,
},
["Evocazione: Aerostato"] = {
105002,
},
["Controllo di Generazione"] = {
105003,
},
["Vilcristallo Frantumato"] = {
105004,
},
["Cometa Fiammeggiante"] = {
105007,
},
["Credito Parla con Shen-Zin Su"] = {
105010,
},
["[DND] Cancel Shapeshift and Mounts"] = {
105011,
},
["Dimensione Aumentata del 50%"] = {
105014,
},
["To Bridge Earth and Sky"] = {
105015,
},
["Summon Pei-Zhi Actor (To Bridge Earth and Sky)"] = {
105016,
},
["Evocazione: Apprendista di Ji Birra Furiosa"] = {
105017,
},
["Arco Vilcristallo"] = {
105018,
},
["Force Cast - To Bridge Earth and Sky Intro"] = {
105019,
},
["See Quest Invis 2 (demon creator)"] = {
105029,
},
["Phase Transition (Fist)"] = {
105032,
},
["Sangue Rovente"] = {
105033,
108218,
},
["[ph] Undead"] = {
105037,
},
["Squarcio Fatuo"] = {
105041,
140138,
140258,
186953,
189891,
},
["Fel Crystal Switch Glow"] = {
105046,
},
["Wisdom of the Ages ACCEPT"] = {
105049,
},
["Ping Ka Pao"] = {
105051,
},
["Evocazione: Polvere"] = {
105052,
105650,
},
["Fel Crystal Arc Periodic"] = {
105055,
},
["Nuvola di Fumo di Ka Pao"] = {
105060,
},
["The Mission: Triggered Script"] = {
105062,
124897,
},
["The Mission: Summon Stealth Bomber 1"] = {
105063,
},
["Detect Quest Invis 4 Target"] = {
105064,
},
["Odio Ribollente"] = {
105065,
105067,
105069,
444409,
444410,
444466,
},
["Sbarramento di Missili Arcani"] = {
105066,
105068,
},
["Stato Tan-Chao"] = {
105071,
},
["Mano di Elune"] = {
105072,
109546,
},
["Fel Crystal Arc Meltdown"] = {
105074,
},
["See Quest Invis 7 (Targeted)"] = {
105076,
},
["Fel Crystal Stalker Destruction"] = {
105079,
},
["Generic Ride Aura Seat 1"] = {
105080,
},
["Lickity Lich"] = {
105086,
},
["Wisdom of the Ages Event Script"] = {
105087,
105660,
},
["Campione d'Ombra"] = {
105088,
},
["Evocazione: Stordimento Fase"] = {
105089,
105262,
105664,
114258,
},
["Trigger Spirit of Fire at Temple"] = {
105090,
},
["Birrafuoco"] = {
105091,
},
["Summon Personal Tan-Chao Bunny"] = {
105092,
},
["Esplosione di Vilfuoco"] = {
105093,
189957,
192440,
},
["Player See Incense"] = {
105097,
},
["The Mission: Summon Stealth Seat"] = {
105099,
},
["The Mission: Summon Stealth Bomber 2"] = {
105100,
},
["The Mission: Summon Stealth Bomber 3"] = {
105101,
},
["The Mission: Summon Stealth Bomber 4"] = {
105102,
},
["Fuoco di Incenso"] = {
105104,
},
["Meditation Script SEAT 02"] = {
105111,
105271,
114264,
},
["Nebbia della Meditazione"] = {
105112,
105272,
105716,
114266,
},
["Meditazione: Barra"] = {
105113,
105274,
},
["Rilassamento"] = {
105114,
327347,
327453,
1298312,
},
["Credito Sovrintendente Moxx"] = {
105116,
},
["Apertura Tan-Chao"] = {
105117,
},
["Fel Crystal Stalker Destroyed"] = {
105119,
},
["Energizzazione Tan-Chao"] = {
105120,
},
["Tigrotto di Lunacupa"] = {
105122,
},
["Muoversi nel Tempo"] = {
105123,
105124,
105425,
105426,
},
["Movimento Barra della Meditazione"] = {
105125,
105276,
114424,
},
["Controllo Periodico Meditazione"] = {
105127,
105275,
105672,
114423,
},
["Meditazione FALLITA"] = {
105128,
105277,
114425,
},
["Inferno!"] = {
105141,
335528,
335532,
335538,
335544,
},
["Specchio del Verosguardo"] = {
105147,
},
["Nebbie di Smeraldo"] = {
105148,
209251,
},
["Accedo Torcia dello Sfidante"] = {
105151,
},
["Assalto di Ka Pao"] = {
105153,
},
["See Quest Invis 13"] = {
105156,
106474,
119305,
124263,
127680,
},
["See Quest Invis 14"] = {
105157,
106475,
119306,
124264,
},
["See Quest Invis 15"] = {
105158,
106493,
119307,
124265,
},
["Spia degli Elfi della Notte Scoperta"] = {
105159,
},
["See Quest Invis 16"] = {
105160,
106494,
124266,
},
["See Quest Invis 17"] = {
105161,
109067,
124267,
},
["See Quest Invis 18"] = {
105162,
124268,
175590,
},
["Player Summon Critters"] = {
105164,
},
["To Bridge Earth and Sky: General Trigger to Tan-Chao"] = {
105165,
},
["Vittoria Missione"] = {
105167,
105317,
105669,
},
["Lampo Tan-Chao"] = {
105168,
},
["Minaccia Spia Scoperta"] = {
105169,
},
["Force Cast Summon Spy"] = {
105170,
},
["[DND] Spooky Vehicle Root"] = {
105172,
},
["Evocazione: Farfalla 01"] = {
105175,
},
["Evocazione: Farfalla 02"] = {
105176,
},
["Evocazione: Farfalla 03"] = {
105178,
},
["Spacca Legna"] = {
105179,
},
["Specchio del Verosguardo - Innocente"] = {
105180,
},
["Specchio del Verosguardo - Colpevole"] = {
105181,
},
["Stato Finale Tan-Chao"] = {
105182,
},
["Evocazione: Scoiattolo 01"] = {
105183,
},
["Evocazione: Scoiattolo 02"] = {
105184,
},
["Evocazione: Coniglio 01"] = {
105186,
},
["Evocazione: Coniglio 02"] = {
105187,
},
["Lampo Finale Tan-Chao"] = {
105188,
},
["Fel Crystal Connector Cosmetic"] = {
105192,
},
["Gran Tripudio alla Pandaren"] = {
105193,
105194,
},
["Scuotimento Visuale - Piccola"] = {
105196,
210428,
},
["Connessione Morta"] = {
105201,
},
["[DND] Spooky Ghost Aura"] = {
105202,
},
["Evocazione: Farfalla 04"] = {
105203,
},
["Gocciolio"] = {
105204,
191087,
},
["Maestro Zen Alchimista"] = {
105208,
},
["Ultraxion Cosmetic"] = {
105211,
},
["Sfera Arcana Periodica (Passivo)"] = {
105217,
},
["Abyssal Flamethrower"] = {
105218,
},
["Evocazione: Spia degli Elfi della Notte"] = {
105220,
},
["Bere"] = {
105222,
341866,
},
["Residuo"] = {
105223,
120938,
122055,
145786,
145790,
248821,
295517,
323551,
323573,
328832,
},
["Fuoco della Nave da Attracco degli Elfi della Notte"] = {
105227,
},
["Palloncino Verde"] = {
105228,
},
["Palloncino Giallo"] = {
105229,
},
["Mal di Testa Martellante"] = {
105234,
},
["Mal di Testa Imminente"] = {
105235,
},
["To Bridge Earth and Sky: Clear My Mogu Summons"] = {
105236,
},
["To Bridge Earth and Sky: Force Cast Clear Summons"] = {
105237,
},
["Fiamma Imperitura"] = {
105238,
},
["Implosione del Portale Demoniaco"] = {
105239,
},
["Assorbimento Sangue"] = {
105241,
105244,
279036,
},
["One Hand Clapping Initialize"] = {
105242,
},
["Evocazione: Muro di Fuoco"] = {
105243,
},
["Primer Totem Marino"] = {
105245,
},
["Raccolta Totem Marino"] = {
105246,
},
["Summon Fel Firewall Cosmetic PH"] = {
105247,
},
["Sangue Assorbito"] = {
105248,
},
["Summon Fel Firewall Cosmetic Pulse PH"] = {
105250,
},
["To Bridge Earth and Sky: Summon Shan Jitong Actor Outro"] = {
105251,
},
["To Bridge Earth and Sky: Summon Pei-Zhi Actor Outro"] = {
105252,
},
["The Mission: Horde Cannon"] = {
105253,
105257,
105258,
},
["Tempesta Congelata"] = {
105256,
213083,
213085,
213130,
213131,
214191,
230330,
278487,
309400,
309451,
309572,
309573,
1235656,
1235658,
1235684,
1297738,
1297739,
1297740,
1297749,
1312759,
1312760,
},
["Argine d'Acqua"] = {
105259,
110317,
113836,
},
["Credito Cacciatore dell'Ombra Urko'jin"] = {
105264,
},
["Onda di Ghiaccio"] = {
105265,
105314,
111854,
120036,
120037,
},
["[DND] Shan Jitong Transform"] = {
105283,
},
["Ghiaccio Infranto"] = {
105289,
396667,
408763,
},
["Assalto del Capo Tribù"] = {
105291,
},
["Credito Capitano Cartheron"] = {
105292,
},
["Lancio Rapa"] = {
105296,
105511,
105513,
118667,
286682,
},
["Lancio Anguria"] = {
105301,
105519,
110769,
110973,
},
["Catene dello Spirito"] = {
105302,
105304,
316082,
323962,
324021,
},
["Aura Guardiana Ji Yuan"] = {
105305,
},
["Esplosione degli Hozen"] = {
105310,
},
["Collegamento Cristallino"] = {
105311,
105482,
},
["Sovraccarico Cristallino"] = {
105312,
1233917,
},
["The Mission: Summon Crash Seat"] = {
105319,
},
["Ira del Sogno"] = {
105325,
428023,
428055,
},
["[DND] Cancel Action Bars on Quest Complete"] = {
105326,
},
["Aura Guardiana Maestro Shang Xi"] = {
105329,
},
["Evocazione: Committente"] = {
105330,
},
["Dissotterramento"] = {
105332,
176047,
277606,
294479,
432262,
},
["Evocazione: Maestro Shang Xi"] = {
105333,
106623,
126040,
},
["Attrazione del Portale"] = {
105334,
105335,
105339,
105386,
105438,
105531,
},
["Ombre"] = {
105340,
151151,
151152,
173497,
305026,
},
["Canale della Caccia"] = {
105353,
},
["Lazo del Fattore"] = {
105355,
105402,
},
["Stag Count"] = {
105356,
},
["Emote State Stun (VH Priority, Force Ground Tier)"] = {
105358,
},
["Generic Quest Invisibility Detection 11"] = {
105362,
},
["Sfondamento Armatura"] = {
105363,
105385,
198944,
},
["To Bridge Earth and Sky: Summon Shan Jitong Gate Bunny Outro"] = {
105364,
},
["Stato Porta"] = {
105365,
},
["Plate Fly Off Left"] = {
105366,
},
["Elettroconduzione"] = {
105367,
105369,
105371,
105377,
275388,
275389,
275391,
275393,
275394,
318065,
},
["Raffica all'Orchidea"] = {
105368,
},
["Cazzotto all'Orchidea"] = {
105370,
},
["Espulsione dal Bombardiere 1 Passeggero"] = {
105372,
},
["Cappio"] = {
105374,
},
["Hunting Lock on Stalker"] = {
105375,
},
["Stato Orrore Oscuro"] = {
105378,
},
["Hunting Cosmetic Pulse"] = {
105379,
},
["Explosion"] = {
105380,
344170,
},
["Raccolta Trota"] = {
105382,
},
["Pulizia Orchidea"] = {
105383,
},
["Plate Fly Off Right"] = {
105384,
},
["Fendente del Drago"] = {
105387,
148025,
},
["Cosmetic - Polution Aura"] = {
105389,
},
["Stato Terrore Oscuro"] = {
105390,
},
["Evocazione: Sedile Rotto"] = {
105393,
},
["Missione - Teletrasporto: Caverne del Tempo (LFD Compatible)"] = {
105394,
},
["Looping Ground Suck Animkit"] = {
105395,
},
["Agguato del Drago"] = {
105398,
},
["Hunting Lock on Fixate"] = {
105399,
},
["Divora Drago"] = {
105400,
},
["Olio Elettrificato"] = {
105406,
},
["Scioccato Recentemente"] = {
105412,
},
["Rigurgito del Crocolisco"] = {
105414,
},
["The Mission: Summon Rell Nightwind"] = {
105415,
},
["Trasformazione Hozen Salvato"] = {
105417,
},
["Morte Apparente (Annegato)"] = {
105419,
},
["Combinazione di Colori"] = {
105420,
105435,
105436,
105437,
105439,
105440,
105441,
},
["Mannoroth Finale Animkit"] = {
105422,
},
["Giudizio del Saggio"] = {
105424,
105427,
},
["Strip Aura: Staff of Pei-Zhi (Target)"] = {
105428,
},
["Graffio del Drago"] = {
105429,
},
["Stordimento Demoniaco"] = {
105430,
},
["Cuccioli!"] = {
105434,
},
["Calore Rovente"] = {
105444,
105445,
417039,
420950,
420968,
427895,
428358,
428359,
452008,
},
["Piazzamento Trappola"] = {
105447,
189038,
197489,
257903,
302587,
319980,
},
["Riempimento Tana"] = {
105450,
},
["Fuoco Fatuo di Hyjal: Emote Boss 1"] = {
105452,
},
["Fuoco Fatuo di Hyjal: Emote Boss 2"] = {
105453,
},
["Fuoco Fatuo di Hyjal: Emote Boss 3"] = {
105454,
},
["Fuoco Fatuo di Hyjal: Emote Boss 4"] = {
105455,
},
["Cacia Marmotta"] = {
105456,
},
["Furia Marmotta"] = {
105457,
},
["Aura Marmotta"] = {
105459,
},
["Hunting Summon Circle Cosmetic"] = {
105460,
},
["Hunting Summon Circle Spawn"] = {
105462,
},
["Hunting Summon Circle Trigger"] = {
105463,
},
["Lightning Storm Cosmetic"] = {
105466,
},
["Minaccia Palla di Fuoco Vile"] = {
105469,
105491,
},
["Lancio Tofu Piccante"] = {
105471,
105503,
105504,
},
["Aura Tall - Blue"] = {
105473,
126271,
135610,
},
["Aura Tall - Red"] = {
105474,
126276,
135608,
},
["Aura Tall - Green"] = {
105475,
126267,
135611,
},
["Aura Tall - Yellow"] = {
105476,
132482,
135603,
135997,
},
["Aura Tall - Purple"] = {
105477,
126272,
135609,
151531,
},
["Aura Tall - Black"] = {
105478,
},
["Plasma Rovente"] = {
105479,
109379,
},
["Presa Ardente"] = {
105490,
},
["Cancel Fel Fireball Aggro"] = {
105492,
},
["Facile Preda"] = {
105493,
},
["Tracked Lock on Player"] = {
105496,
},
["Pugno dei Manto Arioso"] = {
105497,
},
["Evocazione: Venti Ciclonici"] = {
105498,
},
["Cuore Risanante"] = {
105499,
},
["Stato Zen"] = {
105501,
1241136,
},
["Evocazione: Fanny"] = {
105508,
115583,
},
["Attack Me Peroth'arn"] = {
105509,
},
["Tentacoli Ghermitori"] = {
105510,
105563,
161559,
161560,
315175,
315176,
330897,
337097,
1282887,
1282889,
},
["Apertura Scatola"] = {
105518,
},
["Salvataggio Marinaio Ferito"] = {
105520,
129340,
},
["Frenesia Infinita"] = {
105521,
},
["Lancio Nuovo Amico"] = {
105522,
},
["Lestezza Vile"] = {
105526,
},
["Colorazione Blu"] = {
105527,
108268,
},
["Cosmetic - Polution Aura 2"] = {
105529,
},
["Cosmetic Roar"] = {
105533,
},
["Esplosione Palla di Fuoco Vile"] = {
105538,
},
["Dispersione di Mana"] = {
105539,
108228,
110742,
},
["Fine Mimetizzazione"] = {
105541,
},
["Assorbimento Energia Vile"] = {
105543,
},
["Decadenza Vile"] = {
105544,
},
["Confusione Vile"] = {
105545,
},
["End Exhausted"] = {
105548,
},
["Genera Tentacolo Rovente"] = {
105549,
},
["Veicolo Cavalcabile del Tentacolo Rovente"] = {
105550,
},
["Genera Tentacoli Roventi"] = {
105551,
},
["Oggetto - Cavaliere della Morte T13 Sangue 2P Bonus"] = {
105552,
},
["Consegna Semi di Loto"] = {
105553,
},
["Volontà Eroica"] = {
105554,
106108,
106175,
},
["Back to the Pen: Create Jian"] = {
105557,
},
["Back to the Pen: Create Ling"] = {
105558,
},
["Back to the Pen: Create Smelly"] = {
105559,
},
["Pietra Alchemica Zen"] = {
105574,
136197,
},
["Mannoroth Achievement Spell"] = {
105576,
},
["Birra Ghiotta"] = {
105583,
127894,
},
["Evocazione: Nebbia Inconspicua"] = {
105584,
},
["Oggetto - Cavaliere della Morte T13 Sangue 4P Bonus"] = {
105587,
},
["Stirpe Vampirica"] = {
105588,
},
["Birra Ghiotta - Stordimento e Invisibilità"] = {
105589,
},
["Lightning Cosmetic"] = {
105592,
109405,
109406,
},
["Ubriaco"] = {
105594,
128800,
130838,
174714,
251260,
251712,
252300,
258256,
258871,
262613,
275612,
409892,
1216714,
1216719,
1216720,
1259494,
},
["Inizio Sequenza Onirica"] = {
105597,
},
["Evocazione: Ramingo della Sapienza Cho"] = {
105598,
120476,
124222,
124377,
},
["Meteora d'Elementio"] = {
105599,
106242,
},
["Fossa di Riproduzione"] = {
105600,
105601,
105603,
424522,
424523,
1258343,
1258384,
1258393,
1258396,
},
["Oggetto - Cavaliere della Morte T13 DpS 2P Bonus"] = {
105609,
},
["Holy Dissolve Out"] = {
105616,
241547,
245626,
},
["Tonico dell'Alchimista"] = {
105617,
114786,
},
["Sciamano Feticcio"] = {
105633,
105665,
105666,
},
["Reverse Death (Black Vertex)"] = {
105634,
},
["Ritorno alle Ombre"] = {
105635,
1244601,
1250857,
},
["Servitori Corrotti"] = {
105636,
105637,
},
["Oggetto - Cavaliere della Morte T13 DpS 4P Bonus"] = {
105646,
},
["Maestria Runica"] = {
105647,
229684,
},
["Dardo d'Elementio"] = {
105651,
},
["Evocazione: Meteora d'Elementio"] = {
105658,
},
["Taglio Psichico"] = {
105671,
108922,
},
["Aura Venti Spaventati Fuori Tempo"] = {
105678,
},
["Elisir dei Mantid"] = {
105681,
114755,
},
["Elisir dell'Hozen Folle"] = {
105682,
114754,
},
["Elisir delle Armi"] = {
105683,
114756,
},
["Elisir delle Rapide"] = {
105684,
114759,
},
["Elisir della Quiete"] = {
105685,
114764,
},
["Elisir della Perfezione"] = {
105686,
114762,
},
["Elisir degli Specchi"] = {
105687,
114763,
},
["Elisir del Monaco"] = {
105688,
114758,
},
["Tonico dei Boccioli Primaverili"] = {
105689,
114769,
116539,
},
["Stendardo di Theramore"] = {
105690,
129624,
},
["Tonico del Calore del Sole"] = {
105691,
114771,
},
["Tonico delle Foglie Cadenti"] = {
105693,
114772,
},
["Tonico della Terra"] = {
105694,
114770,
},
["Tonico della Morsa dell'Inverno"] = {
105696,
114773,
},
["Morso del Leproratto"] = {
105697,
114765,
},
["Pozione delle Montagne"] = {
105698,
114753,
},
["Pozione Superiore della Fortuna"] = {
105699,
},
["Pozione del Focus"] = {
105701,
114782,
1246673,
1246702,
1293868,
},
["Pozione della Serpe di Giada"] = {
105702,
114757,
},
["Rinvigorimento dell'Alchimista"] = {
105704,
114751,
},
["Pozione del Potere dei Mogu"] = {
105706,
114760,
},
["Pozione d'Acquascura"] = {
105707,
114774,
},
["Ispirato"] = {
105710,
133461,
133928,
134116,
134454,
134885,
135077,
135414,
135435,
192943,
224693,
235727,
256539,
301972,
343503,
},
["Guerriero Svelto"] = {
105711,
},
["Guaritore Svelto"] = {
105712,
},
["Item - Druid T13 Restoration 2P Bonus (Healing Touch and Rejuv)"] = {
105715,
},
["Oggetto - Druido T13 Equilibrio 4P Bonus (Cometa Arcana)"] = {
105717,
},
["Reazione Demone in Marcia"] = {
105721,
},
["Oggetto - Druido T13 Equilibrio 2P Bonus (Sciame d'Insetti)"] = {
105722,
},
["Detonazione d'Elementio"] = {
105723,
110628,
110632,
},
["Razzoradio"] = {
105724,
},
["Oggetto - Druido T13 Ferino 2P Bonus (Difesa Selvaggia e Fiume di Sangue)"] = {
105725,
},
["Mini Mana Bomb Visual"] = {
105729,
},
["Oggetto - Cacciatore T13 2P Bonus (Tiro Stabilizzato e Tiro del Cobra)"] = {
105732,
},
["Item - Druid T13 Feral 4P Bonus (Might of Ursoc and Stampede)"] = {
105735,
},
["Vigore di Ursoc"] = {
105737,
},
["Rigenerazione di Massa"] = {
105739,
},
["Vigore del Santo"] = {
105742,
},
["Item - Paladin T13 Holy 2P Bonus (Avenging Wrath)"] = {
105743,
},
["Oggetto - Paladino T13 Protezione 4P Bonus (Guardiano Divino)"] = {
105744,
},
["Ombra della Serpe d'Onice"] = {
105745,
},
["Evocazione: Draco"] = {
105748,
105749,
105750,
105916,
108584,
108650,
108651,
149175,
149176,
212233,
212235,
262402,
316728,
319269,
},
["Taglio delle Ali"] = {
105759,
},
["Easy Prey Cosmetic"] = {
105760,
},
["Easy Prey Summon"] = {
105761,
},
["Lancio Gugu"] = {
105762,
114249,
},
["Stimolo Spirituale"] = {
105763,
},
["Oggetto - Sciamano T13 Rigenerazione 2P Bonus (Marea di Mana)"] = {
105764,
},
["Item - Paladin T13 Retribution 2P Bonus (Judgment)"] = {
105765,
},
["Chiamata degli Alti Nobili Visual"] = {
105766,
},
["Potenziamento Virtuoso"] = {
105767,
},
["Oggetto - Druido T13 Rigenerazione 4P Bonus (Rinvigorimento)"] = {
105770,
},
["Evocazione: Predatore della Foresta Ammaliato"] = {
105772,
107012,
},
["Passo Falso del Tempo"] = {
105776,
105840,
109236,
},
["Despawn Wracking Pain Area"] = {
105778,
},
["Furia degli Antenati"] = {
105779,
},
["Oggetto - Sciamano T13 Elementale 2P Bonus (Maestria Elementale)"] = {
105780,
},
["Infittirsi della Nebbia"] = {
105781,
105782,
105783,
106234,
},
["Tempo Rubato"] = {
105785,
105791,
127873,
197762,
197763,
221723,
246834,
247004,
247006,
247007,
248050,
248051,
248466,
377510,
377511,
390691,
390692,
392663,
406543,
},
["Oggetto - Stregone T13 4P Bonus (Consumo d'Anima)"] = {
105787,
},
["Item - Mage T13 2P Bonus (Haste)"] = {
105788,
},
["Evocazione: Orrore delle Nebbie"] = {
105789,
},
["Oggetto - Mage T13 4P Bonus (Potere Arcano, Combustione e Vene Gelide)"] = {
105790,
},
["Zona Temporale"] = {
105793,
105799,
105802,
105830,
105831,
106761,
106919,
107055,
107057,
108646,
376333,
455344,
},
["Lancio Pergamena"] = {
105794,
},
["Inizializza Porta della Sfida Ultraxion"] = {
105795,
},
["Oggetto - Guerriero T13 Armi e Furia 2P Bonus (Rabbia Interiore)"] = {
105797,
},
["Oggetto - Paladino T13 Sacro 4P Bonus (Splendore Sacro)"] = {
105798,
},
["Item - Paladin T13 Protection 2P Bonus (Judgment)"] = {
105800,
},
["Giudizio Ritardato"] = {
105801,
},
["Afferra Pecora"] = {
105804,
},
["Vendicatore Sacro"] = {
105809,
},
["Evocazione: Shang 01"] = {
105810,
},
["Evocazione: Shang 02"] = {
105811,
},
["Cuore Nebbioso"] = {
105815,
},
["Oggetto - Sciamano T13 Elementale 4P Bonus (Sovraccarico Elementale)"] = {
105816,
},
["Oggetto - Paladino T13 Castigo 4P Bonus (Fanatismo)"] = {
105820,
},
["Rottura del Tempo"] = {
105821,
},
["See Quest Invisibility 10"] = {
105822,
},
["Presenza di Nozdormu"] = {
105823,
106027,
411076,
411079,
},
["Presenza di Alexstrasza"] = {
105825,
106028,
411069,
411071,
412351,
420291,
},
["Vantaggio Temporale"] = {
105826,
},
["Item - Priest T13 Healer 2P Bonus (Power Word: Barrier and Divine Hymn)"] = {
105827,
},
["Summon Mostrasz Vehicle"] = {
105829,
},
["Oggetto - Sacerdote T13 Guaritore 4P Bonus (Parola Sacra e Parola del Potere: Scudo)"] = {
105832,
},
["Nucleo Surriscaldato"] = {
105834,
106264,
},
["Chen and Li Li: Summon Chen"] = {
105835,
},
["Chen and Li Li: Summon Li Li"] = {
105836,
},
["Chen and Li Li: Abandon"] = {
105837,
},
["Morso Degenerativo"] = {
105841,
105842,
},
["Oggetto - Sacerdote T13 Ombra 2P Bonus (Parola d'Ombra: Morte)"] = {
105843,
},
["Item - Priest T13 Shadow 4P Bonus (Shadow Word: Pain)"] = {
105844,
},
["Detonazione Nucleare"] = {
105845,
105846,
},
["Breccia nell'Armatura Sigillata"] = {
105847,
105848,
},
["Oggetto - Ladro T13 2P Bonus (Trucchi del Mestiere)"] = {
105849,
},
["Colorazione Viola"] = {
105850,
},
["Evocazione: Birra Onirica"] = {
105852,
},
["Turbinio di Lame"] = {
105855,
105856,
105857,
168981,
168982,
168983,
168984,
461817,
461819,
1275176,
},
["Trucchi del Tempo"] = {
105864,
},
["Oggetto - Ladro T13 4P Bonus (Danza dell'Ombra, Scarica d'Adrenalina e Ritorsione)"] = {
105865,
},
["Oggetto - Sciamano T13 Potenziamento 2P Bonus (Arma del Maelstrom)"] = {
105866,
},
["See Mostrasz in the Vermillion Redoubt"] = {
105867,
},
["Lancio della Giada"] = {
105868,
115363,
},
["Maelstrom Temporale"] = {
105869,
},
["Possesso della Giada"] = {
105871,
},
["Oggetto - Sciamano T13 Potenziamento 4P Bonus (Spiriti Ferini)"] = {
105872,
},
["Oggetto - Sciamano T13 Potenziamento 4P Effect (Spiriti Ferini)"] = {
105873,
},
["Oggetto - Sciamano T13 Rigenerazione 4P Bonus (Grazia dello Spiritista)"] = {
105876,
},
["Camminatore nel Tempo"] = {
105877,
},
["Trigger Spirit of Water at Farm"] = {
105881,
},
["Evocazione: Piccolo Lu"] = {
105883,
},
["Evocazione: Sully"] = {
105884,
106179,
107543,
113094,
125965,
},
["Evocazione: Rell"] = {
105885,
119485,
130889,
},
["Sparizione Tutte le Evocazioni e Aggiornamento Aure"] = {
105886,
120115,
246352,
},
["Item - Warlock T13 2P Bonus (Haste)"] = {
105888,
},
["Aura Guardiana Spirito della Terra"] = {
105889,
},
["Evocazione: Spirito della Terra"] = {
105892,
108982,
118036,
},
["Trigger Spirit of Earth at Temple"] = {
105893,
},
["Credito Aerostato"] = {
105895,
},
["Essenza dei Sogni"] = {
105900,
105996,
106047,
106049,
109342,
109344,
412884,
412885,
412886,
},
["Summon Jinyu Captive Tiger match"] = {
105901,
},
["Evocazione: Conte Uggolino"] = {
105902,
},
["Sorgente della Magia"] = {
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
["Completamente Fuso"] = {
105904,
},
["Corda del Prigioniero Jinyu"] = {
105906,
},
["Oggetto - Guerriero T13 Armi e Furia 4P Bonus (Colpo del Colosso)"] = {
105907,
},
["Oggetto - Guerriero T13 Protezione 2P Bonus (Rivincita)"] = {
105908,
},
["Scudo della Furia"] = {
105909,
},
["Oggetto - Guerriero T13 Protezione 4P Bonus (Muro di Scudi)"] = {
105911,
},
["Lascia Cadere Giada"] = {
105912,
},
["Fortezza di Scudi"] = {
105914,
},
["Evocazione: Pezzo di Giada"] = {
105917,
},
["Caduta Copertura di Giada"] = {
105918,
},
["Cronocacciatore"] = {
105919,
108687,
},
["Oggetto - Cacciatore T13 4P Bonus (Tiro Arcano)"] = {
105921,
},
["Forcecast Shadowcloak Stalker Cosmetic"] = {
105922,
},
["Aiutante Manto d'Ombra di Illidan"] = {
105923,
},
["Shadowcloak Illidan Stalker Cosmetic"] = {
105924,
},
["Luce Calante"] = {
105925,
105926,
109075,
109200,
129378,
405768,
405790,
},
["Tramontato nel Crepuscolo"] = {
105927,
},
["Ultraxion Normal Realm Cosmetic Cancel"] = {
105928,
},
["Ultraxion Normal Realm Cosmetic"] = {
105929,
},
["Sangue Rigenerativo"] = {
105932,
105934,
105937,
105969,
263933,
277247,
277564,
},
["Evocazione: Anziano Lusshan-Om"] = {
105938,
},
["Evocazione: Guerriero Jinyu"] = {
105940,
},
["Perch"] = {
105944,
},
["Salto degli Shandaren"] = {
105946,
105947,
105948,
105949,
105950,
105951,
105952,
105953,
105954,
105955,
105956,
105957,
105958,
105959,
105965,
105966,
106165,
106166,
106167,
106168,
106169,
106170,
115414,
115415,
115416,
},
["Inizializza Bengala di Segnalazione"] = {
105960,
},
["Bastone dell'Oratore dell'Acqua"] = {
105961,
105970,
},
["Timer Iniziale"] = {
105964,
},
["See Mostrasz in Ravenholdt Cave"] = {
105968,
},
["Evocazione: Bastone"] = {
105975,
105976,
120109,
339772,
},
["Evocazione: Bengala"] = {
105982,
},
["Bastone Volante"] = {
105983,
},
["Ripetizione Temporale"] = {
105984,
105992,
},
["Parla con l'Acqua"] = {
105991,
106001,
},
["Fenditura Acquea"] = {
105994,
105997,
106000,
},
["Vedi Hozen"] = {
105998,
},
["Lancia \"Canna da Pesca\" dei Goblin"] = {
105999,
},
["Cosmetic - Splash"] = {
106003,
107021,
},
["Degradazione"] = {
106005,
},
["Forcecast Player to Summon Self"] = {
106006,
},
["Evocazione: Bandiera"] = {
106007,
129336,
129435,
},
["Visione di Mostrasz"] = {
106015,
},
["Mann's Man: Rescue Hao"] = {
106017,
},
["Impatto Lancio Pergamena"] = {
106018,
},
["Creazione Carne di Basilisco Crestagiada"] = {
106020,
},
["Presenza di Kalecgos"] = {
106026,
106029,
},
["Blackout into Ship Cinematic"] = {
106037,
},
["Plasmamagia"] = {
106039,
106040,
106043,
},
["Arco degli Shandaren"] = {
106045,
106046,
106171,
106211,
106274,
119054,
119060,
119320,
},
["Teleport All - To Gunship"] = {
106051,
},
["Aura Dinamite"] = {
106052,
},
["Teleport Single - To Deathwing's Back"] = {
106054,
},
["Acque Corrompenti"] = {
106055,
179538,
259320,
259751,
276166,
298760,
299271,
464607,
464633,
},
["Evocazione: Pesce"] = {
106057,
125640,
130498,
262817,
},
["Teleport All - To Maelstrom"] = {
106058,
110758,
},
["Ping Splash"] = {
106059,
},
["Player Summon Fish"] = {
106060,
},
["Infiltrarsi tra i Corvolesto"] = {
106067,
136227,
},
["Evocazione: Anduin"] = {
106077,
106176,
113714,
113825,
133981,
133992,
134222,
135298,
238700,
242028,
242160,
431921,
439072,
},
["Ultimo Difensore di Azeroth"] = {
106080,
106182,
106218,
106224,
106226,
106227,
110327,
129873,
},
["Pacificazione Spirito"] = {
106084,
},
["Play Movie - Deathwing 2"] = {
106085,
},
["Ping Splash 02"] = {
106086,
},
["Play Movie - Deathwing 1"] = {
106087,
},
["Evocazione: Antenato"] = {
106088,
292404,
},
["Play Movie - Deathwing 4"] = {
106090,
},
["Teleport All - To Wyrmrest Base"] = {
106092,
},
["Teleport All - To Wrymrest Summit"] = {
106093,
},
["Teleport Single - To Eye of Eternity"] = {
106094,
},
["Salvataggio Minatore"] = {
106095,
155270,
},
["Sparizione Pesce"] = {
106099,
},
["Purifica Ling"] = {
106102,
},
["Getto d'Acqua Corrompente"] = {
106104,
},
["Getto d'Acqua Corrotta"] = {
106105,
},
["Evocazione: Ling"] = {
106107,
},
["Beneficio del Dubbio"] = {
106112,
},
["Tocco del Nulla"] = {
106113,
},
["Ling Completion Phase"] = {
106152,
106154,
},
["Forcecast Rescue Injured Sailor"] = {
106155,
},
["Blackout into Ship Cinematic Timer Aura"] = {
106157,
},
["Jade Mine Shale Spider Ping Miners"] = {
106158,
},
["Jade Mine Shale Spider Periodic"] = {
106159,
},
["Rimuovi Aura della Fase"] = {
106164,
},
["Lancio Decisione del Principe"] = {
106172,
},
["Evocazione: Ren Palmo Bianco"] = {
106177,
},
["Evocazione: Lina Palmo Bianco"] = {
106178,
},
["Evocazione: Amber"] = {
106180,
},
["Nazgrim è Vicino"] = {
106188,
},
["Uccisione Shokia"] = {
106189,
},
["Uccisione Gorrok"] = {
106190,
},
["Uccisione Kiryn"] = {
106191,
},
["Missile Arciere Panda"] = {
106197,
106202,
},
["Massima Allerta"] = {
106198,
182672,
201875,
213980,
216786,
232234,
246233,
254769,
386603,
1224465,
},
["Corruzione del Sangue: Morte"] = {
106199,
},
["Corruzione del Sangue: Terra"] = {
106200,
},
["Sangue di Alamorte"] = {
106201,
},
["Fendente d'Ascia di Nazgrim"] = {
106203,
},
["Uccisione Guh Guh"] = {
106204,
},
["Evocazione: Conducente del Carretto"] = {
106205,
},
["Forcecast Summon Cart Driver"] = {
106206,
},
["Colpo d'Ascia di Nazgrim"] = {
106209,
},
["Cancel Cart Driver See Invis"] = {
106210,
},
["Chiamata Persa"] = {
106212,
109168,
109380,
},
["Sangue di Neltharion"] = {
106213,
},
["Pulizia Sfida degli Shandaren"] = {
106214,
},
["Spruzzo Idrolancia"] = {
106216,
},
["Creazione Ala di Vespa d'Ambra"] = {
106219,
},
["Teleport Back Timing Aura"] = {
106220,
109170,
109383,
},
["Skat Shooting Intro"] = {
106221,
},
["Abbandono Nazgrim"] = {
106223,
},
["Nulla"] = {
106228,
151181,
},
["Genera Aggressore"] = {
106229,
},
["Aura Genera Aggressore"] = {
106230,
},
["Evocazione: Goccia Corrotta"] = {
106233,
106762,
121517,
123983,
},
["Pioggia Erosiva"] = {
106236,
106544,
},
["Summon Ravenholdt Stalker"] = {
106237,
},
["Evocazione: Coda"] = {
106239,
106240,
},
["Grog di Nazgrim"] = {
106243,
},
["Credito Inendio al Campio dell'Alleanza"] = {
106245,
},
["Cosmetic - Burning Tent"] = {
106246,
},
["Consegna Grog di Nazgrim"] = {
106256,
},
["Visuale Carretto di Giada"] = {
106257,
},
["Lancio Rapa Dipinta d'Arancione"] = {
106263,
106266,
},
["Impulso Idrolancia"] = {
106267,
106319,
},
["Trasformazione Rapa"] = {
106271,
},
["Distanza di Visuale Massima"] = {
106272,
},
["Marchio dell'Artiglio"] = {
106273,
190888,
190892,
190909,
191006,
191023,
},
["Trigger Master Li Fei, Fight Completion"] = {
106275,
},
["I am a Grappling Hook"] = {
106567,
},
["Giorno Libero di Li Li - Evocazione: Li Li"] = {
106276,
132102,
},
["Rimozione Rivela Invisibilità Missione 3"] = {
106279,
},
["Summon Fire Central Temple Turn-in Controller"] = {
106282,
},
["Raccolta Acqua Fangosa"] = {
106284,
106294,
106309,
106318,
},
["Evocazione: Latrina degli Hozen"] = {
106285,
},
["RC Ride Outhouse 01"] = {
106288,
},
["Ping Hozen 01"] = {
106289,
},
["Seme del Dubbio"] = {
106290,
123916,
123944,
126149,
322892,
324001,
335907,
},
["Ping Hozen 02"] = {
106291,
},
["Versa Acqua Fangosa"] = {
106292,
},
["Ping Hozen 03"] = {
106295,
},
["Ping Hozen 04"] = {
106296,
},
["Provare a Volare"] = {
106297,
109169,
109381,
},
["Teleport Back Timing Aura - Fly"] = {
106298,
109171,
109384,
},
["Parole di Alamorte"] = {
106300,
},
["Cosmetic - Applaud"] = {
106301,
},
["Ruggito di Alamorte"] = {
106302,
},
["Ping Hozen UCCIDI"] = {
106303,
},
["Ping Hozen 05"] = {
106305,
},
["Lancio d'Escrementi"] = {
106306,
},
["Jade Mines Arrival Event: Summon Controller / Trigger Cooldown"] = {
106308,
},
["Jade Mines Arrival Event: Summon Fleeing Miner 1"] = {
106311,
},
["Summon Earth Central Temple Turn-in Controller"] = {
106313,
},
["Jade Mines Arrival Event: Summon Fleeing Miner 2"] = {
106316,
},
["Jade Mines Arrival Event: Summon Fleeing Miner 3"] = {
106317,
},
["Jade Mines Arrival Event: Summon Dust Bunny"] = {
106320,
},
["Evocazione: Veicolo Personaggio"] = {
106321,
188041,
},
["Personaggio Entra nel Veicolo"] = {
106322,
},
["Lancio Bomba al Metano"] = {
106323,
},
["Great Minds Drink Alike: Summon Chen"] = {
106324,
},
["Great Minds Drink Alike: Summon Li Li"] = {
106325,
},
["Lava Via"] = {
106329,
106331,
106334,
115575,
227783,
227790,
227799,
},
["Tornado Incombente"] = {
106330,
106332,
106345,
106352,
},
["Great Minds Drink Alike: Summon Mudmug"] = {
106336,
},
["Jade Mines Arrival Event: Cooldown"] = {
106341,
},
["Jade Mines Arrival Event: Camera Shake"] = {
106346,
},
["Force Cast - Jade Mines Arrival Event"] = {
106347,
},
["Clawblade Visual Aura"] = {
106353,
},
["Aiyu Visual Aura"] = {
106354,
},
["Armatura da Battaglia di Chufa"] = {
106356,
},
["Mostruosità Instabile"] = {
106372,
106376,
106377,
106378,
106379,
106380,
106381,
106390,
},
["Instabilità Crescente"] = {
106373,
},
["Instabilità Crepuscolare"] = {
106374,
106375,
109176,
},
["Evocazione: Hozen con Pesce 1"] = {
106386,
},
["Evento Pesca"] = {
106387,
344098,
},
["Eruzione Crepuscolare"] = {
106388,
},
["Evocazione: Hozen con Pesce (Forcecast)"] = {
106392,
},
["Instabilità Massima"] = {
106395,
},
["Furia del Crepuscolo"] = {
106401,
107586,
107588,
107589,
107927,
235815,
235846,
},
["Evocazione: Hozen con Pesce 2"] = {
106405,
},
["Evocazione: Hozen con Pesce 3"] = {
106406,
},
["Evocazione: Hozen con Pesce 2 (Forcecast)"] = {
106407,
},
["Evocazione: Hozen con Pesce 3 (Forcecast)"] = {
106408,
},
["Conversazione con Anduin"] = {
106410,
},
["Evocazione: Rivett EVENTO"] = {
106411,
},
["Trigger Conversing with Anduin"] = {
106412,
},
["Proiettile del Chi"] = {
106413,
106470,
106532,
106533,
106534,
106535,
106721,
106825,
113760,
115324,
115325,
164764,
164766,
164767,
164768,
164769,
251742,
},
["Fiore di Fuoco"] = {
106414,
106547,
106551,
},
["Effetto Attivato Bomba al Metano"] = {
106416,
},
["Legaspirito"] = {
106418,
214914,
},
["Colpo di Palmo"] = {
106421,
128435,
},
["Palmo Tremolante"] = {
106422,
},
["Scatena Vibrazioni"] = {
106423,
},
["Bomba al Metano Pronta 03"] = {
106424,
},
["Bomba al Metano Pronta 01"] = {
106426,
},
["Assalto delle Cento Mani"] = {
106427,
106428,
},
["Calcio del Tornado"] = {
106433,
106434,
182675,
182677,
196082,
196085,
196086,
196087,
261683,
},
["Calcio Volante"] = {
106439,
110279,
110283,
110646,
110647,
114487,
114488,
118411,
124002,
196052,
197372,
},
["Incantatore Svelto"] = {
106442,
},
["Ladro Svelto"] = {
106443,
},
["Bomba al Metano Pronta 02"] = {
106445,
},
["Postura da Parata"] = {
106447,
106454,
106844,
},
["Effetto Parata"] = {
106455,
},
["Presenza di Ysera"] = {
106456,
106457,
411091,
411103,
},
["Evocazione: Stretta dello Spirito"] = {
106458,
},
["Mimica Stretta dello Spirito"] = {
106459,
},
["Effetto Mimica Stretta dello Spirito"] = {
106460,
},
["Richiamo dell'Acqua"] = {
106462,
106526,
},
["Sognatore"] = {
106463,
253432,
},
["Entra nel Sogno"] = {
106464,
},
["Trigger Cental Statue Fire Change"] = {
106465,
},
["Sogno"] = {
106466,
205843,
206000,
206001,
206243,
221635,
373030,
421216,
427287,
429721,
1262428,
},
["An Windfur Cat prompt"] = {
106468,
},
["Evocazione: Stratega Jinyu"] = {
106478,
106529,
106541,
106542,
106543,
},
["Evocazione: Aura dei Jinyu 01"] = {
106479,
},
["Spirit Grasp Tractor Beam"] = {
106480,
},
["Skat Shoot FAIL"] = {
106481,
},
["Skat Shot"] = {
106483,
},
["Legacy: Summon Chen"] = {
106484,
},
["Legacy: Summon Li Li"] = {
106485,
},
["Legacy: Summon Mudmug"] = {
106486,
},
["Legacy: Summon Clone"] = {
106487,
},
["Afferramento"] = {
106488,
106489,
106499,
106500,
123439,
123440,
175054,
175063,
347338,
347340,
347343,
347344,
347345,
347385,
347386,
347387,
347388,
347389,
347390,
347391,
347393,
347394,
347395,
440991,
441017,
449908,
470146,
470156,
470157,
470161,
470162,
470947,
470949,
1294153,
1294183,
1294184,
1294186,
1294188,
1295674,
},
["Legacy: Summon Controller"] = {
106491,
},
["Cosmetic - Throw Knife"] = {
106492,
},
["Evocazione: Aura dei Jinyu 02"] = {
106495,
},
["Evocazione: Aura dei Jinyu 03"] = {
106496,
},
["Trigger Cental Brazier Fire Change"] = {
106497,
},
["Oscurità Minacciosa"] = {
106498,
109231,
262630,
262634,
262637,
277578,
277580,
277581,
1253325,
1253327,
},
["Cosmetic - Combat Attack 1H (Blocked)"] = {
106501,
},
["Cosmetic - Combat Attack Offhand (Blocked)"] = {
106502,
},
["Cosmetic - Combat Special (w Impact)"] = {
106504,
},
["Cosmetic - Combat Attack Offhand (w Impact)"] = {
106505,
},
["Canalizzazione Raggio Visuale"] = {
106506,
},
["Cosmetic - Sit Zzz Breakable"] = {
106507,
},
["Rivolto a Sinistra"] = {
106509,
},
["Rivolto a Metà Sinistra"] = {
106510,
},
["Rivolto a Metà Destra"] = {
106511,
},
["Rivolto a Destra"] = {
106512,
},
["Attivatore Direzione"] = {
106513,
},
["Stretta dello Spirito"] = {
106514,
106539,
},
["Evocazione: Aura dei Jinyu 00a"] = {
106515,
},
["Evocazione: Aura dei Jinyu 00b"] = {
106516,
},
["Evocazione: Aura dei Jinyu 00c"] = {
106517,
},
["Fontana Corrotta"] = {
106518,
},
["Corrompi Fontana"] = {
106519,
},
["Evocazione: Shokia EVENTO"] = {
106520,
},
["Player Summon Jinyu - SHOKIA TARGET"] = {
106528,
},
["Reclama Corpo"] = {
106530,
},
["Ping Current Target"] = {
106531,
209670,
221755,
243891,
},
["Ping Shokia"] = {
106536,
},
["Bersagli Iniziali di Shokia"] = {
106540,
},
["Gonfiore"] = {
106546,
117880,
117881,
},
["Broken Dreams: Teleport In"] = {
106552,
},
["Broken Dreams: Summon Master"] = {
106553,
},
["Broken Dreams: Summon Chen Vehicle"] = {
106554,
},
["Storia di Chen"] = {
106555,
},
["Uccisione Shan Jitong"] = {
106557,
},
["Aura Timer Fallimento"] = {
106558,
},
["Birra Zampillante"] = {
106560,
114379,
114380,
114381,
},
["Gancio"] = {
106561,
145329,
148031,
148033,
148038,
148090,
149262,
159188,
171062,
195155,
212468,
212469,
212472,
221525,
221599,
249274,
249721,
249812,
249813,
251627,
253677,
253678,
253686,
253687,
255323,
255324,
255325,
255326,
256591,
256592,
257452,
257459,
278401,
321037,
321103,
343584,
},
["Bigger Fish to Fry: Guardian Aura"] = {
106565,
},
["Summon Grapple Cord"] = {
106566,
},
["An Windfur Finale (Summon)"] = {
106570,
},
["Forcecast Summon An Windfur"] = {
106572,
},
["Bigger Fish to Fry: Summon Warrior"] = {
106573,
},
["Bigger Fish to Fry: Summon Healer"] = {
106574,
},
["Bigger Fish to Fry: Summon Caster"] = {
106575,
},
["Bigger Fish to Fry: Summon Melee"] = {
106576,
},
["Update Area Triggers"] = {
106584,
133355,
},
["Wall Off PH"] = {
106586,
},
["Stagione di Caccia"] = {
106590,
106592,
106601,
106626,
106933,
106934,
},
["Li Li's Day Off: Summon Chen"] = {
106599,
},
["Spirit Grasp Valid Target Aura"] = {
106602,
},
["Evocazione: Controllo Arrivo Palloncino"] = {
106603,
},
["Forcecast Summon Balloon Arrival Controller"] = {
106604,
},
["Broken Dreams: Summon Gao"] = {
106605,
},
["Scoppio Bolla"] = {
106612,
411163,
411643,
},
["Corsa del Barile di Birra"] = {
106614,
},
["Spirito Temprato"] = {
106615,
},
["Beer Color (Cosmetic, Test)"] = {
106616,
},
["Broken Dreams: Summon Beer Elemental"] = {
106618,
},
["Beer Beam (Cosmetic, Test)"] = {
106619,
},
["Bastone della Protezione di Giada"] = {
106620,
},
["Planting Stave Credit"] = {
106625,
},
["Broken Dreams: Force Summon Beer Elemental"] = {
106627,
},
["Broken Dreams: Summon Wuk-Wuk"] = {
106628,
},
["Broken Dreams: Force Summon Wuk-Wuk"] = {
106629,
},
["Broken Dreams: Summon Beer-Crazed Verming"] = {
106630,
},
["Broken Dreams: Force Summon Beer-Crazed Verming"] = {
106631,
},
["Schiacciamento Spirituale"] = {
106633,
191709,
191710,
},
["Spiriti Liberi"] = {
106637,
},
["Water Forging"] = {
106640,
},
["Acciaio Turbinante"] = {
106645,
106646,
106699,
106706,
162516,
174017,
174024,
174606,
174611,
450991,
451214,
},
["Rolling Barrel Cosmetic"] = {
106647,
233517,
},
["Esplosione Alcolica"] = {
106648,
106784,
107351,
233413,
233415,
233416,
239177,
239930,
},
["Stellina degli Hozen"] = {
106650,
},
["Inscimmiato"] = {
106651,
115978,
125361,
125362,
125363,
},
["Residuo di Sha"] = {
106653,
143459,
395828,
395829,
395838,
},
["Hozu Party Hat 1"] = {
106655,
},
["Venti del Trasporto"] = {
106663,
106664,
106666,
106668,
106669,
106670,
106671,
106672,
106673,
106674,
106675,
106676,
106677,
106678,
113025,
113167,
113168,
113169,
113170,
113171,
},
["Forcecast Fire Turn-in Statue/Brazier Change"] = {
106665,
},
["Trigger Cental Statue Earth Change"] = {
106667,
},
["Acqua Corrotta (Cosmetico)"] = {
106679,
},
["Lascia Bastone"] = {
106680,
},
["Richiamo Bastone"] = {
106681,
},
["Restituzione Bastone"] = {
106682,
239935,
},
["Trigger Spirit of Water BEFORE Temple"] = {
106683,
},
["Forcecast Water Spirit Turn-in Trigger"] = {
106684,
},
["Forcecast Earth Turn-in Statue Change"] = {
106686,
},
["Trigger Spirit of Water at Temple"] = {
106688,
},
["Percorso dei Pugni Inflessibili"] = {
106695,
},
["Pugno Inflessibile"] = {
106696,
},
["Effetto Assalto"] = {
106697,
106983,
},
["Masticazione"] = {
106698,
106793,
},
["Crepaccio"] = {
106708,
110062,
},
["Sfuggente"] = {
106709,
140759,
272471,
},
["Raggio Bolla"] = {
106717,
106718,
446222,
1261775,
},
["Raffica di Fuoco"] = {
106723,
137704,
137705,
147823,
147824,
147825,
147830,
429131,
429134,
455933,
455935,
455936,
1287790,
1287791,
1287792,
1287796,
},
["Sconosciuto"] = {
106727,
},
["Volontà Perduta"] = {
106736,
},
["Teletrasporto Shandaren"] = {
106738,
106743,
106749,
106750,
},
["Immagine Speculare Shandaren"] = {
106742,
106747,
106748,
},
["Evocazione: Barile di Spiriti Infuriati"] = {
106751,
},
["Evocazione: Spirito Arrabbiato"] = {
106752,
},
["Pandriarca Birra Furiosa Sconfitta"] = {
106753,
},
["Trasporto: da Alba Fiorita a Presagio dell'Imperatore"] = {
106758,
},
["General Trigger to Shen-zin Su"] = {
106759,
},
["Lancio Bastonpruno"] = {
106763,
},
["Cestino di Loto"] = {
106764,
130956,
},
["Evocazione: Terrore d'Elementio"] = {
106765,
},
["Terrore d'Elementio"] = {
106766,
},
["Attivatore Periodico Barile di Birra"] = {
106768,
115868,
115907,
233418,
},
["Esplosione Barile"] = {
106769,
107016,
114952,
114953,
115875,
122191,
123937,
130248,
141465,
207536,
233414,
233417,
342979,
},
["Liberato dallo Sha"] = {
106770,
},
["Acque Purificanti"] = {
106771,
117250,
117268,
117283,
117309,
204247,
204248,
333188,
},
["Barile di Birra (Cosmetico)"] = {
106772,
},
["Combattimento Onorevole"] = {
106773,
106774,
},
["Evocazione: Tentacolo Impalante"] = {
106775,
},
["Tentacolo Impalante"] = {
106776,
106777,
},
["Acqua Corrotta"] = {
106778,
115165,
115167,
117217,
117227,
147351,
239503,
},
["Carpe Diem: Summon Warrior"] = {
106779,
},
["Carpe Diem: Summon Healer"] = {
106780,
},
["Carpe Diem: Summon Caster"] = {
106781,
},
["Carpe Diem: Summon Melee"] = {
106782,
},
["Carpe Diem: Guardian Aura"] = {
106783,
},
["Limite di Distanza Visiva"] = {
106786,
},
["Infuso di Habanero"] = {
106787,
},
["Tesoro Scintillante"] = {
106788,
393065,
},
["Scheggia"] = {
106789,
106791,
106794,
106818,
135593,
165951,
176306,
247044,
248238,
342690,
375605,
383455,
394000,
407313,
408551,
472712,
472727,
472728,
472751,
472755,
},
["Hoptallus Intro Sound"] = {
106790,
},
["Incantesimo Guanto Destro"] = {
106792,
},
["Unyielding Fists 01: Summon Vehicle"] = {
106796,
},
["Essenza di Giada"] = {
106797,
},
["Quest Invis 2"] = {
106809,
},
["Apprendista Yufi"] = {
106810,
},
["[DND] Dragonfly Visual"] = {
106813,
},
["Visuale Base"] = {
106814,
},
["Incantesimo Guanto Sinistro"] = {
106815,
},
["Syra Birra Furiosa"] = {
106816,
},
["Mastro Scriba Wei"] = {
106817,
},
["Cancellazione Aura Scudo Bolla"] = {
106819,
128709,
},
["Lame di Fumo"] = {
106826,
106827,
},
["Assalto della Serpe di Giada"] = {
106841,
398282,
},
["Accensione Braciere"] = {
106842,
106849,
106850,
128968,
295833,
338707,
338709,
339327,
1302887,
},
["Accumulatore di Sangue Corrotto"] = {
106843,
},
["Imbottigliamento Uova"] = {
106845,
},
["AICast: Bottle Toad"] = {
106846,
},
["Birra dell'Annebbiamento"] = {
106851,
114930,
},
["Calcio della Serpe"] = {
106856,
},
["Sonno Ubriaco"] = {
106857,
173039,
},
["Fermentazione"] = {
106859,
114451,
122069,
126681,
154331,
208439,
384419,
384438,
384457,
439170,
1246767,
1249576,
},
["Calcio della Serpe di Giada"] = {
106864,
},
["Spina dello Sha"] = {
106871,
106877,
117010,
117011,
120438,
},
["Frantumazione Disorientante"] = {
106872,
},
["Serpent Dance Trigger"] = {
106878,
},
["Jade Serpent Wave Stalker Periodic"] = {
106879,
},
["Impostazione Drago, Riduzione"] = {
106881,
110969,
},
["Jade Serpent Dance Trigger"] = {
106882,
},
["Jade Serpent Wave Stalker Search"] = {
106883,
},
["Impostazione Drago, Stordimento"] = {
106884,
},
["Raccolta Uovo di Sterna"] = {
106890,
},
["Raccolta Uovo di Gru"] = {
106892,
},
["Percepisci Nemici"] = {
106894,
},
["Evocazione: Serpe di Giada"] = {
106895,
108107,
115974,
142685,
},
["Anima di Giada"] = {
106909,
},
["Unyielding Fists: Summon Bamboo Stack"] = {
106911,
},
["Unyielding Fists: Summon Wood Stack"] = {
106912,
},
["Unyielding Fists: Summon Stone Stack"] = {
106913,
},
["Salute della Serpe di Giada"] = {
106924,
},
["Morso Logorante"] = {
106925,
183232,
260373,
},
["Aura Scossa"] = {
106926,
},
["Evocazione: Onda della Serpe (S)"] = {
106928,
},
["Evocazione: Onda della Serpe (E)"] = {
106930,
},
["Evocazione: Onda della Serpe (O)"] = {
106931,
},
["Allucinazione del Dubbio"] = {
106935,
106936,
106937,
117731,
},
["Onda della Serpe"] = {
106938,
},
["Visuale Onda della Serpe"] = {
106939,
},
["Trigger Concentration"] = {
106940,
},
["Ombre della Distruzione"] = {
106942,
106944,
},
["Trigger Aspect Buffs"] = {
106943,
},
["Cuordifiume Rigido"] = {
106947,
},
["Cuordifiume Tempestoso"] = {
106948,
},
["Cuordifiume Sfavillante"] = {
106949,
},
["Cuordifiume Solido"] = {
106950,
},
["Giada Selvaggia Nebbiosa"] = {
106953,
},
["Giada Selvaggia Penetrante"] = {
106954,
},
["Giada Selvaggia Fulminea"] = {
106955,
},
["Giada Selvaggia del Sensei"] = {
106956,
},
["Giada Selvaggia Fulgida"] = {
106957,
},
["Giada Selvaggia Zen"] = {
106958,
},
["Onda della Serpe Periodica"] = {
106959,
},
["Giada Selvaggia Bilanciata"] = {
106960,
},
["Giada Selvaggia Vivida"] = {
106961,
},
["Giada Selvaggia Torbida"] = {
106962,
},
["Update Phase, Only in Central Chamber"] = {
106963,
},
["Trigger Denalan, Moss-Twined Heart Turn-in"] = {
106967,
},
["Trigger Denalan, Glowing Fruit Turn-in"] = {
106968,
},
["Trigger Denalan, Shimmering Frond Turn-in"] = {
106969,
},
["Trigger Denalan, Denalans Earth Turn-in"] = {
106970,
},
["Unyielding Fists: Break Bamboo Stack"] = {
106971,
},
["Scaglia Freccia"] = {
106972,
106973,
106979,
106992,
131241,
},
["Barra Carica Statica"] = {
106974,
},
["Unyielding Fists: Break Wood Stack"] = {
106977,
},
["Unyielding Fists: Break Stone Stack"] = {
106978,
},
["Unyielding Fists 02: Summon Vehicle"] = {
106980,
},
["Unyielding Fists 03: Summon Vehicle"] = {
106981,
},
["Controllo Evocazione: Onda della Serpe"] = {
106982,
},
["Invocazione del Fulmine"] = {
106984,
107202,
},
["Unyielding Fists 01: Summon Master"] = {
106985,
},
["Unyielding Fists 02: Summon Master"] = {
106986,
},
["Unyielding Fists 03: Summon Master"] = {
106987,
},
["Quest Launch: This is Zit"] = {
106990,
},
["Trasformazione Meteora d'Elementio"] = {
106991,
110663,
},
["Jade Serpent Wave Trail Summon"] = {
106993,
},
["Jade Serpent Wave Search"] = {
106994,
},
["Jade Serpent Wave Summon Controller"] = {
106995,
},
["Preparazione alla Guerra del Colle dei Gruggatori"] = {
106997,
},
["Jade Serpent Wave Visual"] = {
107002,
},
["See Red Bang: This is Zit"] = {
107005,
},
["Red Bang: This is Zit"] = {
107006,
},
["Uccisione: Dilemma del Veggente"] = {
107007,
},
["Cancel Aura - See Red Bang: This is Zit"] = {
107008,
},
["Assalto agli Aspetti"] = {
107018,
},
["Guardiano della Porta"] = {
107019,
114809,
114810,
},
["Cosmetic - Throw Goblin Fisher"] = {
107020,
},
["Cosmetic - Exploded Fish"] = {
107023,
},
["Cosmetic - Dynamite Aura"] = {
107025,
},
["Impala Aspetto"] = {
107026,
107029,
},
["See Quest Invis 20"] = {
107027,
108695,
152426,
},
["See Quest Invis 21"] = {
107028,
129240,
152492,
152494,
},
["Ashyo's Vision: Summon Ashyo Actor (Escort)"] = {
107031,
},
["See Quest Invis 22"] = {
107032,
129241,
},
["See Quest Invis 23"] = {
107033,
129242,
},
["Corruzione dello Sha"] = {
107034,
107052,
111237,
111785,
115086,
116318,
117052,
120000,
123947,
124055,
124337,
124429,
125270,
125283,
126348,
126618,
126625,
127731,
127887,
128099,
128220,
128240,
131045,
131530,
142872,
142885,
142889,
142891,
142892,
142893,
143579,
143580,
143708,
143869,
143870,
146042,
146049,
397887,
},
["Detonazione di Giada"] = {
107035,
107048,
},
["Combattimento Critico"] = {
107043,
},
["Illusione Acquatica"] = {
107044,
},
["Fuoco di Giada"] = {
107045,
107110,
127422,
127424,
},
["Assalto d'Acqua"] = {
107046,
},
["Assalto Impalante"] = {
107047,
121479,
},
["Onda della Serpe di Giada"] = {
107053,
118540,
119508,
},
["Jade Serpent Wave Periodic"] = {
107054,
},
["Teach Summon Lashtail Hatchling"] = {
107066,
},
["Muro Scalare"] = {
107068,
107069,
107070,
109910,
},
["Scintilla Fiammeggiante"] = {
107071,
107135,
},
["Metabolismo Efficiente"] = {
107072,
444970,
},
["Specializzazione: Cucina"] = {
107073,
},
["Pace Interiore"] = {
107074,
118526,
128814,
195243,
197073,
338577,
338579,
397768,
},
["Adiposità"] = {
107076,
},
["Fluido Malvagio"] = {
107077,
107078,
107088,
107091,
107092,
107122,
},
["Palmo Stordente"] = {
107079,
},
["Rimuovi Missione"] = {
107081,
},
["Abbraccio del Distruttore"] = {
107082,
},
["Odio"] = {
107084,
107085,
118328,
118524,
190830,
190833,
190836,
202862,
382419,
},
["Teach Summon Panther Cub"] = {
107086,
},
["Foschia dell'Odio"] = {
107087,
107217,
},
["Teach Summon Balloon - ALLIANCE"] = {
107089,
},
["Teach Summon Balloon - HORDE"] = {
107090,
},
["Indica un Personaggio"] = {
107097,
},
["Missile di Fuoco di Giada"] = {
107098,
},
["Evocazione: Fuoco di Giada"] = {
107103,
},
["Fuoco di Giada Periodico"] = {
107108,
},
["Fiori"] = {
107117,
160083,
},
["Carapace Impervio"] = {
107118,
},
["Uccidi TUTTI i Mantid Volanti!"] = {
107124,
},
["Annullamento Fazioni"] = {
107132,
115621,
128361,
160505,
337140,
387019,
},
["Amalgama di Sha Prima Trasformazione"] = {
107134,
},
["Manto Magnetico"] = {
107140,
},
["Muro di Luce Attivo"] = {
107141,
107145,
},
["Send Event to Lorna"] = {
107142,
},
["Lorna Ping for Players"] = {
107143,
},
["Esplosivi dei Mantid"] = {
107144,
},
["Carapace Rotto"] = {
107146,
111742,
442992,
},
["Lorna Assassina"] = {
107147,
},
["Esplosione Bombe Mantid"] = {
107153,
107197,
107215,
113654,
113655,
120552,
},
["Sovraccarico Manto Magnetico"] = {
107174,
},
["Illusione Ardente"] = {
107175,
},
["Visuale Fontana di Sha"] = {
107184,
},
["Bombe Mantid"] = {
107188,
},
["Movimento Cumulabile Invisibile Migliorato"] = {
107199,
},
["Aumenta Velocità di Movimento"] = {
107201,
},
["Gran Destriero di Tyrael"] = {
107203,
},
["Esplosione Piccante"] = {
107205,
},
["Fontana Rimpicciolimento Corruzione Sha"] = {
107206,
},
["Colpo Bombe dei Mantid"] = {
107216,
120551,
},
["Broken Rope Cosmetic (for bug)"] = {
107219,
},
["Rope Cosmetic"] = {
107221,
129157,
132777,
141148,
},
["Raggi di Fuoco Solare"] = {
107223,
},
["Evocazione: Sputafuoco Mantid"] = {
107266,
107267,
},
["Evocazione: Missile Add Fontana di Sha"] = {
107269,
},
["Fontana di Sha Purificata"] = {
107271,
},
["Attivatore Venti Avvolgenti Periodici"] = {
107278,
},
["Aspirazione d'Energia"] = {
107283,
111004,
111005,
111006,
155873,
155881,
228342,
228362,
274095,
406981,
1298227,
1303594,
1303596,
1303899,
},
["Corsa Radente"] = {
107284,
107290,
107342,
107343,
116297,
116298,
133676,
133703,
133713,
133714,
260287,
360391,
},
["Rimuovi Carica Statica"] = {
107292,
},
["Barra della Banana"] = {
107297,
},
["Mente dell'Alveare"] = {
107314,
107324,
},
["Giadificato"] = {
107339,
125410,
},
["Evocazione: Protettore dell'Alveare"] = {
107345,
107346,
},
["Rimuovi Barra della Banana"] = {
107347,
},
["Sole"] = {
107349,
137075,
171891,
},
["Pergamena del Pavimento"] = {
107350,
},
["Evocazione: Add Fontana di Sha"] = {
107353,
},
["Sciame Stridente"] = {
107354,
111600,
111611,
111643,
111644,
314331,
314335,
443982,
445052,
445053,
445054,
449610,
457281,
},
["Jinyu Net"] = {
107355,
},
["Odio Crescente"] = {
107356,
107357,
127471,
364646,
364647,
364648,
},
["Pratica Bomba dei Jinyu"] = {
107358,
},
["Energia di Giada"] = {
107384,
111452,
},
["Scarpa in Testa"] = {
107393,
},
["Paracadute degli Hozen"] = {
107394,
},
["Capriola"] = {
107427,
109131,
109132,
110652,
113512,
127725,
131656,
131956,
131957,
131961,
132015,
132815,
170686,
173400,
173485,
194427,
271823,
286427,
286428,
290029,
290035,
301122,
301142,
327007,
361138,
361458,
361459,
427026,
436457,
439082,
458584,
458585,
},
["Calcio del Sole Nascente"] = {
107428,
125150,
127734,
130784,
138713,
164390,
165145,
172783,
178341,
185099,
190823,
203858,
242006,
262840,
282285,
282286,
283771,
288152,
458593,
458594,
1296687,
},
["Custode della Terra"] = {
107455,
203974,
203975,
472929,
},
["Amalgama di Sha Seconda Trasformazione"] = {
107485,
},
["Amalgama di Sha Terza Trasformazione"] = {
107486,
},
["Teletrasporto Temporale"] = {
107493,
471454,
},
["Amalgama di Sha Missile del Nord"] = {
107494,
},
["Cancel See Quest Invis 1"] = {
107498,
},
["<DND> Monk Energy Driver"] = {
107500,
},
["Perdita Velocità"] = {
107513,
},
["Acquisto Velocità"] = {
107514,
},
["Evacuation Orders: Summon Wei Blacksoil"] = {
107515,
},
["Grifone Spettrale"] = {
107516,
},
["Viverna dei Venti Spettrale"] = {
107517,
},
["1Marcio's Test Spell [DNL]"] = {
107520,
},
["Evacuation Orders: Summon Yoon"] = {
107524,
132044,
},
["Evacuation Orders: Summon Ying"] = {
107525,
},
["Evacuation Orders: Summon Huizhong"] = {
107527,
},
["Fiamme Punitive"] = {
107532,
107536,
},
["Missile d'Assedio Morchok"] = {
107541,
110307,
},
["Evocazione: Nodd"] = {
107542,
},
["Evacuation Orders: Summon Zhang"] = {
107546,
},
["Credito Mishka"] = {
107548,
},
["Abbandono: Contro Ogni Probabilità"] = {
107549,
},
["Trasparenza Innata"] = {
107550,
},
["Difesa Lega dei Draghi"] = {
107576,
110763,
},
["Attacco Lega dei Draghi"] = {
107577,
110768,
},
["Scatto Tagliente"] = {
107594,
107595,
124277,
124278,
124283,
124288,
124290,
124291,
124307,
124312,
124317,
124327,
124330,
128239,
216035,
216036,
256644,
256645,
271877,
271878,
271881,
271896,
377013,
418793,
418794,
418796,
1254460,
1254475,
1254477,
1254478,
1254479,
1254497,
1254498,
},
["Alessandrite Bilanciata"] = {
107598,
},
["Alessandrite Fulgida"] = {
107599,
},
["Alessandrite Energizzata"] = {
107600,
},
["Alessandrite Vigorosa"] = {
107601,
},
["Alessandrite Scheggiata"] = {
107602,
},
["Alessandrite Fulminea"] = {
107604,
},
["Alessandrite Nebbiosa"] = {
107605,
},
["Alessandrite Svelta"] = {
107606,
},
["Alessandrite Penetrante"] = {
107607,
},
["Alessandrite Poderosa"] = {
107608,
},
["Alessandrite Radiosa"] = {
107609,
},
["Alessandrite Regale"] = {
107610,
},
["Alessandrite del Sensei"] = {
107611,
},
["Alessandrite Infranta"] = {
107612,
},
["Alessandrite Stabile"] = {
107613,
},
["Alessandrite Torbida"] = {
107614,
},
["Alessandrite Vivida"] = {
107615,
},
["Alessandrite Zen"] = {
107616,
},
["Lapislazzuli Rigido"] = {
107617,
},
["Alex Good Dragon Soul Beam"] = {
107618,
},
["Lapislazzuli Solido"] = {
107619,
},
["Lapislazzuli Sfavillante"] = {
107620,
},
["Lapislazzuli Tempestoso"] = {
107621,
},
["Granato Pandariano Ardito"] = {
107622,
},
["Granato Pandariano Brillante"] = {
107623,
},
["Granato Pandariano Delicato"] = {
107624,
},
["Granato Pandariano Sfolgorante"] = {
107625,
},
["Granato Pandariano Preciso"] = {
107626,
},
["Pietraladra Accurata"] = {
107627,
},
["Pietraladra del Difensore"] = {
107628,
},
["Pietraladra Intagliata"] = {
107630,
},
["Pietraladra Scintillante"] = {
107631,
},
["Pietraladra del Guardiano"] = {
107632,
},
["Pietraladra Misteriosa"] = {
107633,
},
["Pietraladra Purificata"] = {
107634,
},
["Pietraladra Astiosa"] = {
107635,
},
["Pietraladra Mutevole"] = {
107636,
},
["Pietraladra Assoluta"] = {
107637,
},
["Pietraladra Eterna"] = {
107638,
},
["Pietraladra Velata"] = {
107639,
},
["Pietrasole Fratturata"] = {
107640,
},
["Pietrasole Mistica"] = {
107641,
},
["Pietrasole Rapida"] = {
107642,
},
["Pietrasole Liscia"] = {
107643,
},
["Pietrasole Scaltra"] = {
107644,
},
["Opale Tigrato Capace"] = {
107645,
},
["Opale Tigrato Astuto"] = {
107646,
},
["Opale Tigrato del Campione"] = {
107647,
},
["Opale Tigrato Furbo"] = {
107648,
},
["Opale Tigrato Mortale"] = {
107649,
},
["Opale Tigrato Abile"] = {
107650,
},
["Opale Tigrato Feroce"] = {
107651,
},
["Opale Tigrato Eccellente"] = {
107652,
},
["Opale Tigrato Inciso"] = {
107653,
},
["Opale Tigrato Affilato"] = {
107654,
},
["Opale Tigrato Lucente"] = {
107655,
},
["Opale Tigrato Lucido"] = {
107656,
},
["Opale Tigrato Possente"] = {
107657,
},
["Opale Tigrato Sprezzante"] = {
107658,
},
["Opale Tigrato Risoluto"] = {
107659,
},
["Opale Tigrato Risplendente"] = {
107660,
},
["Opale Tigrato Esperto"] = {
107661,
},
["Opale Tigrato Splendido"] = {
107662,
},
["Opale Tigrato Animoso"] = {
107663,
},
["Hozen Hanging Bunny: Ride Vehicle"] = {
107664,
},
["Opale Tigrato Tenue"] = {
107665,
},
["Opale Tigrato Malvagio"] = {
107666,
},
["Opale Tigrato Caparbio"] = {
107667,
},
["Evil Dragon Soul Beam"] = {
107668,
},
["Ashyo's Vision: Summon Yue Actor"] = {
107669,
},
["Hunting Lock on Player"] = {
107670,
},
["Maestro Nascosto - Evocazione: Lin"] = {
107673,
},
["Sleep Emote"] = {
107674,
112925,
},
["Evil Dragon Soul Beam Explosion"] = {
107680,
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
["Ametista Imperiale Accurata"] = {
107693,
},
["Ametista Imperiale del Difensore"] = {
107694,
},
["Ametista Imperiale Intagliata"] = {
107695,
},
["Ametista Imperiale Scintillante"] = {
107696,
},
["Ametista Imperiale del Guardiano"] = {
107697,
},
["Ametista Imperiale Misteriosa"] = {
107698,
},
["Ametista Imperiale Purificata"] = {
107699,
},
["Ametista Imperiale Astiosa"] = {
107700,
},
["Ametista Imperiale Mutevole"] = {
107701,
},
["Ametista Imperiale Assoluta"] = {
107702,
},
["Ametista Imperiale Eterna"] = {
107703,
},
["Ametista Imperiale Velata"] = {
107704,
},
["Rubino Primordiale Ardito"] = {
107705,
},
["Rubino Primordiale Brillante"] = {
107706,
},
["Rubino Primordiale Delicato"] = {
107707,
},
["Rubino Primordiale Sfolgorante"] = {
107708,
},
["Rubino Primordiale Preciso"] = {
107709,
},
["Radiosità del Sole Fratturata"] = {
107710,
},
["Radiosità del Sole Mistica"] = {
107711,
},
["Radiosità del Sole Rapida"] = {
107712,
},
["Radiosità del Sole Liscia"] = {
107713,
},
["Radiosità del Sole Scaltra"] = {
107714,
},
["Onice Vermiglio Capace"] = {
107715,
},
["Onice Vermiglio Astuto"] = {
107716,
},
["Onice Vermiglio del Campione"] = {
107717,
},
["Onice Vermiglio Furbo"] = {
107718,
},
["Onice Vermiglio Mortale"] = {
107719,
},
["Onice Vermiglio Abile"] = {
107720,
},
["Onice Vermiglio Feroce"] = {
107721,
},
["Onice Vermiglio Eccellente"] = {
107722,
},
["Onice Vermiglio Inciso"] = {
107723,
},
["Onice Vermiglio Affilato"] = {
107724,
},
["Onice Vermiglio Lucente"] = {
107725,
},
["Onice Vermiglio Lucido"] = {
107726,
},
["Onice Vermiglio Possente"] = {
107727,
},
["Onice Vermiglio Sprezzante"] = {
107728,
},
["Onice Vermiglio Risoluto"] = {
107729,
},
["Onice Vermiglio Risplendente"] = {
107730,
},
["Onice Vermiglio Esperto"] = {
107731,
},
["Onice Vermiglio Splendido"] = {
107732,
},
["Onice Vermiglio Animoso"] = {
107733,
},
["Onice Vermiglio Tenue"] = {
107734,
},
["Onice Vermiglio Malvagio"] = {
107735,
},
["Onice Vermiglio Caparbio"] = {
107736,
},
["Giada Selvaggia Energizzata"] = {
107737,
},
["Giada Selvaggia Vigorosa"] = {
107738,
},
["Giada Selvaggia Scheggiata"] = {
107739,
},
["Giada Selvaggia Svelta"] = {
107740,
},
["Giada Selvaggia Poderosa"] = {
107742,
},
["Giada Selvaggia Radiosa"] = {
107743,
},
["Giada Selvaggia Regale"] = {
107744,
},
["Giada Selvaggia Infranta"] = {
107745,
},
["Giada Selvaggia Stabile"] = {
107746,
},
["Birra Rubata"] = {
107747,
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
["Ashyo's Vision: Summon Ashyo Actor (Vision)"] = {
107771,
},
["Earthen Ring Instakill"] = {
107772,
107773,
},
["Lancio Fuoco d'Artificio"] = {
107781,
107782,
107790,
111312,
130734,
280277,
280278,
336211,
},
["Evocazione: Yak, Pozze Maledette -> Fattorie"] = {
107783,
111798,
},
["Evocazione: Carretto con Yak, Pozze Maledette -> Fattorie"] = {
107784,
},
["Detonazione Infuocata"] = {
107785,
109871,
109872,
394558,
394619,
},
["Oggetto - Anima del Drago - Proc - Agi Mischia 1H Ascia"] = {
107786,
},
["Alluvione"] = {
107791,
107792,
107796,
107797,
393115,
},
["Engine Fire"] = {
107799,
},
["Rallentare le Sabbie"] = {
107804,
109842,
109844,
},
["Oggetto - Anima del Drago - Proc - Int Versatile Bastone"] = {
107805,
},
["Oggetto - Anima del Drago - Proc - For Mischia 2H Spada"] = {
107810,
},
["Evocazione: Serpe Azzurra Giocosa"] = {
107811,
},
["Evocazione: Tentacolo degli Antichi"] = {
107818,
109838,
109840,
},
["Dardi Rabbiosi"] = {
107821,
109856,
109858,
},
["Oggetto - Anima del Drago - Proc - Agi a Distanza Arma da Fuoco"] = {
107822,
},
["Oggetto - Anima del Drago - Proc - Agi Mischia Arma ad Asta"] = {
107824,
},
["Nessuno passerà!"] = {
107825,
},
["Ashyo's Vision: Force Cast - Summon Yue Actor"] = {
107826,
},
["Detonazione della Corruzione"] = {
107831,
109851,
109854,
},
["Oggetto - Anima del Drago - Proc - Int Hit Pugnale"] = {
107832,
},
["See Quest Invis 3 (Demon Creator)"] = {
107834,
},
["Oggetto - Anima del Drago - Proc - Int Spirito Mazza 1H"] = {
107836,
},
["Ashyo in Ginocchio"] = {
107838,
},
["Vedi Seduta di Ashyo"] = {
107839,
},
["Draco Fiammeggiante"] = {
107842,
},
["Aura Emote Chat"] = {
107843,
},
["Araldo del Crepuscolo"] = {
107844,
},
["Ancella della Protettrice della Vita"] = {
107845,
},
["Risucchio d'Energia del Soldato Terrigeno"] = {
107849,
},
["Bisbetico"] = {
107863,
},
["Annientamento Arcano"] = {
107865,
107867,
234728,
245263,
245265,
1228215,
1228216,
1228217,
1228218,
1232775,
},
["Rabbia del Crepuscolo"] = {
107872,
},
["Incantatore Disciplinato"] = {
107877,
},
["Mana Infinito"] = {
107880,
245264,
},
["Rinnovato"] = {
107882,
176097,
335693,
358430,
},
["Vivace"] = {
107883,
131658,
},
["Oggetto - Anima del Drago - Proc - For Tank Spada"] = {
107895,
},
["Face Highest Threat Target"] = {
107897,
},
["Protezione Demoniaca"] = {
107900,
245268,
},
["Glifo - Forma d'Ombra"] = {
107906,
107907,
},
["Evocazione: Tarli"] = {
107909,
},
["Spianata"] = {
107913,
165964,
165965,
166172,
},
["Lancio Missione Iniziale, Monaco"] = {
107915,
},
["Lancio Missione Iniziale, Mago"] = {
107916,
},
["Lancio Missione Iniziale, Cacciatore"] = {
107917,
},
["Crescita Miracolosa di Pan"] = {
107918,
},
["Lancio Missione Iniziale, Sacerdote"] = {
107919,
},
["Lancio Missione Iniziale, Ladro"] = {
107920,
},
["Lancio Missione Iniziale, Sciamano"] = {
107921,
},
["Lancio Missione Iniziale, Guerriero"] = {
107922,
},
["Tigre Spettrale di Lunacupa a Molla"] = {
107926,
},
["Lancio del Grano"] = {
107931,
107933,
},
["Teleport Players - Courtyard Entrance"] = {
107934,
},
["Calcio all'Indietro"] = {
107936,
331747,
331748,
331749,
},
["Respinta Calcio all'Indietro"] = {
107937,
},
["Spazzacoda"] = {
107938,
265908,
265909,
265910,
415062,
415066,
469090,
469093,
469167,
469168,
469173,
469174,
},
["Rigurgito di Carote"] = {
107943,
107944,
112944,
112945,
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
113309,
},
["Forza Titanica"] = {
107949,
107966,
109746,
109747,
109748,
109750,
124976,
},
["Conversazione di Li Li"] = {
107950,
},
["Inafferrabilità"] = {
107951,
109778,
109779,
115997,
183748,
373810,
373814,
},
["Chen's Resolution: Summon Chen"] = {
107954,
},
["Chen's Resolution: Summon Li Li A"] = {
107955,
},
["The Golden Dream: Initialize"] = {
107957,
},
["The Golden Dream: Play Scene"] = {
107958,
},
["Evocazione: Demolitore d'Assedio"] = {
107959,
},
["Trance del Combattimento"] = {
107960,
109717,
109719,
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
["The Golden Dream: Outro Transition"] = {
107964,
},
["Oggetto - Monile Forza Accumulante Anima del Drago"] = {
107967,
109749,
109751,
},
["Evasione Trascendentale"] = {
107968,
109780,
109782,
},
["Oggetto - Monile Schivata Accumulante Anima del Drago"] = {
107969,
109781,
109783,
},
["Mente Combattiva"] = {
107970,
109793,
109795,
},
["Oggetto - Monile Incantatore Accumulante Anima del Drago"] = {
107971,
109794,
109796,
},
["The Golden Dream: Teleport"] = {
107972,
},
["Esplosione Anima del Drago"] = {
107973,
},
["Buio Profondo"] = {
107974,
},
["Teleport Players - Azshara's Overlook"] = {
107979,
},
["Scova Debolezze"] = {
107988,
109742,
109744,
165515,
},
["Malto d'Orzo Cavernoso"] = {
107990,
},
["Limb Emerge Visual"] = {
107991,
},
["Summon Siege Breaker Visual"] = {
107996,
},
["Fauci Turbinanti"] = {
107997,
107998,
109752,
109753,
109754,
109755,
},
["Giusto in tempo"] = {
108000,
108002,
109822,
109823,
109825,
109826,
},
["Sventagliata di Dardi d'Ombra"] = {
108005,
108006,
109798,
109799,
109800,
109801,
175679,
175681,
207406,
236814,
236815,
239632,
240006,
244346,
353769,
404409,
412914,
413178,
419223,
453176,
455899,
464331,
1273031,
1277559,
1299938,
},
["Summon Siege Breaker Periodic"] = {
108009,
},
["Furia della Bestia"] = {
108011,
109861,
109864,
},
["Summon Cosmetic Siege Breaker Periodic"] = {
108012,
110160,
},
["Summon Cosmetic Siege Breaker"] = {
108013,
110161,
},
["Furia Bestiale"] = {
108016,
109860,
109863,
194306,
256971,
256986,
},
["East Temple Arrival: Teleport Player"] = {
108018,
},
["Cosmetic Detonate"] = {
108024,
108054,
108062,
},
["Scudo Barricata dei Draghi"] = {
108035,
},
["Arpione"] = {
108038,
125243,
125245,
147613,
147625,
186260,
190925,
190927,
209035,
212331,
212353,
212355,
232977,
232978,
232979,
235913,
271282,
271625,
288386,
288387,
324485,
324488,
324493,
348486,
361142,
374876,
377081,
386460,
468630,
468631,
468632,
468635,
474540,
474544,
474548,
474550,
474634,
1243587,
1243599,
1243603,
1243638,
1243644,
1243646,
1243711,
1263682,
1266476,
1266483,
1271760,
1271765,
1271775,
},
["Ruggito Perturbante"] = {
108044,
160838,
160845,
160847,
160848,
160850,
},
["Caduta Lenta B"] = {
108052,
},
["Rimozione Arma"] = {
108055,
108056,
108057,
108058,
108059,
108060,
108061,
},
["Chen's Resolution: Summon Li Li B"] = {
108070,
},
["Chen's Resolution: Summon Mudmug"] = {
108071,
},
["Trasformazione in Fei"] = {
108074,
},
["Boss Emote - Jade Serpent 01"] = {
108083,
},
["Boss Emote - Jade Serpent 02"] = {
108084,
},
["Boss Emote - Jade Serpent 03"] = {
108085,
},
["Boss Emote - Jade Serpent 04"] = {
108086,
},
["Boss Emote - Jade Serpent 05"] = {
108087,
},
["Boss Emote - Jade Serpent 06"] = {
108088,
},
["Raggio del Portale del Crepuscolo"] = {
108096,
},
["Evocazione: Scalatore con Corda"] = {
108097,
},
["Evocazione: Calatore con Corda"] = {
108098,
},
["Boss Emote - Jade Serpent 07"] = {
108100,
},
["Force Cast Rope Channel"] = {
108104,
},
["Innaffia Spinaci Verdi"] = {
108106,
},
["Innaffia Carote Giganti"] = {
108108,
},
["Innaffia Cavoli"] = {
108109,
},
["Innaffia Barbabietole da Zucchero"] = {
108110,
},
["Innaffia Meloni Enormi"] = {
108111,
},
["Innaffia Aglio Gigante"] = {
108112,
},
["Innaffia Lattuga Fogliarossa"] = {
108114,
},
["Incanta Arma - Ninja - Test"] = {
108115,
},
["Innaffiatoio"] = {
108123,
159431,
282241,
282420,
282423,
291403,
291405,
347910,
1303847,
},
["Aura di Cura Decadenza Vile"] = {
108124,
},
["Colpo del Colosso"] = {
108126,
164491,
167105,
169587,
191100,
208086,
240184,
316411,
331288,
},
["Lingua: Pandaren Neutrale"] = {
108127,
},
["Vilscarica"] = {
108128,
184740,
184835,
186407,
206351,
206352,
206388,
206620,
206627,
211081,
226717,
234628,
234629,
234630,
234634,
234635,
234636,
234655,
239573,
241339,
242496,
242733,
1216839,
1253497,
1311579,
},
["Innaffiatura Piante"] = {
108129,
},
["Lingua: Pandaren Alleanza"] = {
108130,
},
["Lingua: Pandaren Orda"] = {
108131,
},
["Esplosione Violenta"] = {
108132,
142438,
265920,
},
["Cover Impatto del Fuoco"] = {
108149,
},
["Invisibilità Impatto del Fuoco"] = {
108150,
},
["Calcio Impatto del Fuoco"] = {
108152,
},
["Cancel Fire Crash Phase Shift"] = {
108153,
},
["Cosmetic - Stand, 40%"] = {
108155,
},
["Schiaffaccio"] = {
108156,
},
["Sradicamento Erbaccia"] = {
108157,
},
["Weed War: Summon Nasty Weed 1"] = {
108158,
},
["Guardia del Tempo"] = {
108160,
},
["Guardia della Terra"] = {
108161,
},
["Guardia della Magia"] = {
108162,
},
["Guardia della Vita"] = {
108163,
},
["Guardia dei Sogni"] = {
108164,
},
["Guarigioni della Natura"] = {
108174,
},
["Cheer Up, Yi-Mo: Push"] = {
108175,
},
["Weed War: Summon Nasty Weed 2"] = {
108176,
},
["Weed War: Summon Nasty Weed 3"] = {
108177,
},
["Cheer Up, Yi-Mo: Roll Trigger"] = {
108178,
},
["Weed War: Summon Nasty Weed 4"] = {
108179,
},
["Sottomissione del Crepuscolo"] = {
108183,
},
["Weed War: Summon Ugly Weed 1"] = {
108184,
},
["Weed War: Summon Ugly Weed 2"] = {
108185,
},
["Weed War: Summon Ugly Weed 3"] = {
108186,
},
["Weed War: Summon Ugly Weed 4"] = {
108187,
},
["Weed War: Summon Tiny Weed 1"] = {
108188,
108205,
},
["Weed War: Summon Tiny Weed 2"] = {
108189,
},
["Weed War: Summon Tiny Weed 3"] = {
108191,
},
["Weed War: Summon Tiny Weed 4"] = {
108192,
},
["Aspirazione Mortale"] = {
108196,
116783,
},
["Passo sulle Erbacce"] = {
108197,
},
["Presa di Malacarne"] = {
108199,
114869,
146599,
374050,
397268,
397269,
397270,
},
["Terra Sconsacrata"] = {
108201,
115018,
118009,
201066,
201076,
223122,
345009,
365909,
},
["Teleport Single - To Wyrmrest Base"] = {
108202,
},
["Teleport Visual - Active"] = {
108203,
},
["Presa della Lingua"] = {
108206,
},
["Rimpiazza Animazione - Raggiungi Turbine"] = {
108207,
},
["Sotterfugio"] = {
108208,
115192,
309003,
},
["Concentrazione dell'Ombra"] = {
108209,
112942,
187665,
1252226,
},
["Assalto Nevralgico"] = {
108210,
112947,
},
["Colpi Sleali"] = {
108216,
},
["Guerra alle Erbacce"] = {
108219,
114494,
},
["Teleport Visual - Disabled"] = {
108227,
},
["Bomba a Gas Stroncaerbacce"] = {
108229,
108237,
},
["Evocazione: Verifica Facing"] = {
108231,
},
["Cielo di Sha"] = {
108232,
124350,
124355,
135689,
},
["Parla col Panda Triste"] = {
108234,
},
["Ride Demon Creator - Seat 2"] = {
108236,
},
["Carica Anima del Drago"] = {
108242,
108243,
108471,
108472,
108473,
108833,
108836,
108837,
108838,
},
["Weed War: Summon Gas Bomb"] = {
108244,
},
["Teleport Single - To Gunship"] = {
108263,
},
["Delizia del Recuperatore di Dati"] = {
108267,
},
["Totem del Baluardo di Pietra"] = {
108270,
},
["Totem del Vento Libero"] = {
108273,
114896,
},
["Evocazione: Tormento dello Sha"] = {
108277,
},
["Totem della Marea Curativa"] = {
108280,
127945,
143474,
145558,
146722,
146753,
254413,
270497,
343205,
},
["Guida Ancestrale"] = {
108281,
114911,
},
["Eco degli Elementi"] = {
108283,
333919,
},
["Persistenza Totemica"] = {
108284,
},
["Richiamo dei Totem"] = {
108285,
383256,
},
["Proiezione Totemica"] = {
108287,
},
["Cuore Selvaggio"] = {
108291,
108292,
108293,
108294,
1261867,
1261868,
1261870,
1261872,
},
["Istinto Omicida"] = {
108299,
272369,
273887,
372555,
372556,
454625,
1310253,
},
["Phase Normal + Dungeon Encounter 2"] = {
108338,
},
["Rigenerazione Oscura"] = {
108359,
},
["Salasso delle Anime"] = {
108366,
108370,
150679,
150709,
150710,
152331,
228254,
228255,
228974,
405908,
1311653,
},
["Aura Guardiana Mina Palmo Florido"] = {
108399,
},
["Seeing Orange: Summon Mina"] = {
108404,
},
["Patto Oscuro"] = {
108416,
151327,
200816,
238591,
267407,
267409,
273405,
273406,
441741,
441744,
441745,
442184,
1297684,
1297686,
},
["Esplosione di Lava"] = {
108436,
108442,
148205,
152832,
172575,
175621,
406161,
407636,
408855,
},
["Lavaburst Trigger"] = {
108437,
},
["Freccia di Ghiaccio"] = {
108443,
110695,
126111,
126113,
126114,
126115,
},
["Lancio Carota"] = {
108444,
118560,
286684,
409408,
429970,
460618,
},
["Seta Grezza"] = {
108448,
},
["Teleport Single - To Maelstrom"] = {
108449,
110658,
},
["Disperazione"] = {
108450,
114739,
124004,
128168,
128169,
132229,
132367,
142700,
144728,
145725,
197111,
200642,
202863,
202866,
216020,
223100,
237725,
237728,
270830,
291910,
297548,
297555,
297556,
297574,
297582,
297593,
297598,
304634,
307359,
307375,
357144,
361993,
365220,
365958,
365962,
365966,
365971,
368660,
390147,
390157,
1243765,
1243948,
1249034,
1249035,
1265323,
1271469,
1287366,
1297986,
1297992,
1307009,
1307032,
},
["Lancio Carota con Forza"] = {
108458,
},
["Crushing Leap Visual"] = {
108481,
},
["Wyrmrest Aggro"] = {
108488,
},
["Bronze Yell 1"] = {
108496,
},
["Teleport to PTR Encounter"] = {
108498,
108500,
},
["Rito del Servizio"] = {
108501,
216187,
},
["Rito del Sacrificio"] = {
108503,
159024,
196099,
196100,
},
["Rutto Setificante"] = {
108504,
},
["Bronze Yell 2"] = {
108513,
},
["Bronze Yell 3"] = {
108514,
},
["Bronze Yell 4"] = {
108515,
},
["Salta alla Destinazione"] = {
108516,
},
["Previsione del Salto alla Destinazione"] = {
108517,
},
["Anima del Drago Caricata"] = {
108530,
108531,
},
["Wyrmrest Defense Nuke"] = {
108536,
},
["Nutrimento Larva"] = {
108554,
449714,
449717,
449728,
},
["Testa di Pintapalta"] = {
108564,
},
["Cannone Fuochi d'Artificio Rubato"] = {
108565,
127932,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
