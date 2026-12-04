local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Word of Recall Other"] = {
4,
},
["Suicidio"] = {
116325,
117455,
},
["Risucchio di Mana"] = {
14,
},
["Major Heal Self (TEST)"] = {
24,
},
["Stordimento"] = {
131030,
},
["Bind Self (TEST)"] = {
26,
},
["Invisibilità"] = {
391028,
},
["Carica"] = {
287039,
},
["Metamorfosi"] = {
166060,
173613,
181752,
185255,
189172,
246597,
255349,
255350,
259150,
334111,
360313,
1247629,
1264209,
},
["Difesa"] = {
415971,
415975,
},
["Esilio"] = {
116272,
177306,
},
["Intrappolamento"] = {
1265545,
},
["Forma Felina"] = {
1276743,
1276807,
},
[""] = {
243198,
244409,
245732,
247385,
248536,
248726,
249199,
255507,
255704,
258704,
258705,
258706,
258707,
259564,
259685,
261501,
261502,
261504,
262437,
262533,
265156,
265380,
267596,
267599,
267600,
268760,
268964,
269039,
273989,
274114,
274401,
275151,
275152,
275153,
276818,
278686,
278794,
279295,
279296,
279297,
279298,
279613,
280836,
281316,
281673,
281677,
281680,
281683,
281687,
283001,
283081,
283546,
283589,
236570,
238426,
238525,
238632,
240011,
240424,
240504,
240505,
241707,
229462,
230010,
230508,
283856,
283859,
284612,
284617,
284619,
284677,
285138,
285192,
285245,
285456,
285458,
285463,
285464,
287189,
289795,
290706,
290767,
290782,
290914,
291199,
291206,
291575,
292276,
292535,
292834,
292959,
294586,
295468,
295880,
296618,
298408,
298410,
298638,
298977,
299040,
299122,
301202,
302257,
303030,
303150,
303512,
305279,
414785,
},
["Turbine"] = {
223153,
1285976,
1285977,
},
["Lancio Razzo"] = {
294011,
294012,
294013,
294014,
},
["Fuoco Infernale"] = {
1316454,
1316455,
1316456,
},
["Traslazione"] = {
150429,
},
["Cura"] = {
120962,
},
["Eliminazione"] = {
467059,
},
["Scatto"] = {
88539,
},
["Frenesia"] = {
117752,
169504,
1292035,
1310722,
},
["Pietra dell'Anima"] = {
201060,
},
["Apertura"] = {
242078,
287582,
287667,
287670,
287671,
287675,
287676,
287677,
287678,
287679,
287680,
},
["Teletrasporto: Dalaran"] = {
206277,
},
["Detonazione"] = {
117241,
},
["Ricostruzione"] = {
339329,
},
["Teletrasporto"] = {
47754,
115237,
143313,
150542,
211120,
211450,
211454,
211584,
211593,
217272,
226889,
226890,
237355,
279101,
280879,
280892,
280893,
284843,
288745,
292670,
303465,
321979,
322069,
322070,
332379,
333864,
345292,
356475,
356835,
358376,
368885,
369214,
422197,
422198,
422199,
422200,
422201,
422202,
422203,
422204,
422205,
422206,
422207,
422208,
422209,
422210,
422211,
422212,
422258,
430310,
430313,
430314,
430316,
461381,
1294898,
1297332,
},
["Fuga"] = {
279332,
},
["Esplosione"] = {
100626,
100627,
187545,
},
["Congelamento"] = {
1214015,
},
["Affondo"] = {
214666,
},
["Calpestamento"] = {
163174,
},
["Picchiata"] = {
188556,
188694,
},
["Paura"] = {
246277,
},
["Cannonata"] = {
111530,
},
["Lancio Torcia"] = {
142251,
},
["Caduta"] = {
307313,
351341,
351345,
358299,
},
["Folata di Vento"] = {
76147,
},
["Circospezione"] = {
289748,
},
["Fuori Controllo"] = {
237357,
},
["Duello"] = {
62863,
},
["Fuoco"] = {
454734,
},
["Trasformazione"] = {
181483,
181698,
181699,
206406,
261830,
},
["Volontà dei Reietti"] = {
412757,
},
["Fiamme"] = {
424110,
},
["Sangue Maledetto"] = {
314206,
},
["Aggancio Bersaglio"] = {
303152,
},
["Apertura Forziere"] = {
134337,
},
["Imboscata"] = {
271093,
271116,
},
["Effetto Evocazione"] = {
199249,
},
["Fuoco Lunare"] = {
428545,
},
["Energizzazione"] = {
142645,
337889,
369100,
},
["Lettura Pergamena"] = {
1264575,
},
["Detonazione Arcana"] = {
231899,
231902,
},
["Teletrasporto: Gnomeregan"] = {
288098,
},
["Portale: Orgrimmar"] = {
345469,
},
["Potere Arcano"] = {
225055,
},
["Torcia"] = {
281204,
},
["Vortice di Lame"] = {
331851,
},
["Fuoco Sacro"] = {
1309090,
},
["Raffica di Colpi"] = {
420955,
},
["Consumo di Pozione di Cura"] = {
415444,
},
["Cristallizzazione"] = {
433666,
433667,
433668,
433670,
433673,
},
["Sfasamento"] = {
279125,
279126,
279127,
279128,
1284352,
},
["Bile Putrida"] = {
338681,
},
["Forma d'Ombra"] = {
284439,
},
["Assalto Folgorante"] = {
356745,
},
["Creazione Teschio Echeggiante"] = {
17269,
},
["Creazione Polvere d'Osso"] = {
17270,
},
["Spezzanima"] = {
116275,
116276,
131673,
131675,
131677,
},
["Proiezione Illusoria"] = {
307725,
},
["Portale dell'Ombra"] = {
282718,
297663,
},
["Conflagrazione"] = {
120161,
},
["Dummy Spell"] = {
1287396,
},
["Fulmine"] = {
147804,
386031,
},
["Tiro Mirato"] = {
131024,
},
["Respinta"] = {
239315,
261481,
},
["Scintilla"] = {
274744,
296259,
354839,
},
["Campo di Polvere"] = {
48329,
},
["Indebolimento"] = {
376834,
},
["Tempo Fermo"] = {
246058,
},
["Aspirazione del Sangue"] = {
259195,
259222,
},
["Meteora"] = {
120194,
120195,
},
["Scaltrezza Luminosa"] = {
138811,
},
["Creazione Frammento d'Anima"] = {
24827,
},
["Lanciafiamme"] = {
133377,
133618,
417851,
},
["Spara Razzo"] = {
135536,
135537,
},
["Torrente Arcano"] = {
297592,
},
["Traslocazione"] = {
1252811,
1253250,
1278019,
1278020,
1278141,
1278142,
1280559,
1280561,
1280603,
1280604,
1280613,
1280614,
1280637,
1280638,
1280643,
1280644,
1280656,
1280657,
1282749,
1282752,
1282754,
1282756,
1284148,
1284156,
1284164,
1284165,
1284166,
1284167,
},
["Consumo"] = {
354890,
},
["Canzone della Sirena"] = {
186969,
},
["Giusta Furia"] = {
150626,
169368,
},
["Creatura dell'Incubo"] = {
418110,
},
["Annullamento"] = {
473419,
},
["Detonazione del Vuoto"] = {
433974,
},
["Picco Energetico"] = {
137550,
},
["Attrazione Magnetica"] = {
120111,
},
["Distruzione"] = {
189427,
},
["Potenziamento"] = {
385392,
385394,
385395,
385396,
},
["Balzo"] = {
226923,
},
["Inalazione"] = {
122852,
},
["Suolo Sacro"] = {
320737,
345059,
345062,
},
["Ciclone"] = {
1327112,
},
["Distorsione Spaziale"] = {
1281444,
},
["Muovi"] = {
256713,
},
["Inseguimento"] = {
106476,
106865,
118961,
},
["Lame Danzanti"] = {
104995,
194257,
1241260,
},
["Autopaura"] = {
68326,
},
["Riparazione"] = {
1241817,
},
["Comunione"] = {
327943,
327944,
327945,
},
["Trivella"] = {
390156,
},
["Abbattimento"] = {
1227756,
},
["Furia del Vento"] = {
163084,
},
["Teletrasporto: Lunargenta"] = {
255827,
},
["Rabbia della Natura"] = {
1245149,
},
["Anomalia Gravitazionale"] = {
241902,
},
["Visione d'Ombra"] = {
34709,
225649,
422392,
},
["Tocco Ghiacciato"] = {
70589,
70591,
},
["Infusione"] = {
315696,
332921,
},
["Getto d'Acqua"] = {
131548,
},
["Dummy"] = {
279428,
279429,
279431,
279432,
289831,
289832,
289833,
289835,
289837,
289838,
289839,
289840,
289841,
},
["Metamorfosi Demoniaca"] = {
138033,
},
["Passo nell'Ombra"] = {
296264,
},
["Immagine Speculare"] = {
391033,
},
["Marchio Mortale"] = {
433421,
},
["Campo Magnetico"] = {
120099,
120100,
120102,
120118,
120119,
},
["Turbinio"] = {
37363,
42563,
},
["Ferita Putrescente"] = {
1227025,
},
["Voracità"] = {
38979,
},
["Piazzamento Totem"] = {
158194,
},
["Scudo Spirituale"] = {
130679,
},
["Cattura"] = {
334950,
336121,
},
["Fiamma Purificatrice"] = {
286467,
},
["Ossessione"] = {
330967,
},
["Scoperto"] = {
1226632,
},
["Colpo di Cannone"] = {
283218,
},
["Fascio della Fune"] = {
308574,
},
["Utilizzo Veicolo"] = {
120059,
137253,
164314,
193555,
250616,
250637,
250673,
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
264320,
264321,
264323,
266204,
270231,
270272,
270273,
272858,
272962,
305367,
305386,
305389,
307416,
308606,
308607,
308608,
333644,
334764,
365029,
374909,
396462,
396464,
407857,
432281,
443717,
452803,
464176,
1215210,
1223660,
},
["Raggio del Flagello"] = {
47850,
},
["Raccolta"] = {
314724,
361757,
383927,
386974,
},
["Vilfulmine"] = {
183272,
193739,
},
["Consumo Cibo"] = {
267631,
},
["Impeto"] = {
151358,
},
["Scivolata"] = {
360868,
},
["Potere della Tempesta"] = {
385793,
},
["Ferito"] = {
168215,
},
["Rianimazione Cadavere"] = {
257846,
},
["Vaccinato di Recente"] = {
47675,
},
["Mole Machine Player Land"] = {
47676,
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
["Telestra Spawns Back In"] = {
47714,
},
["Effetto Gong"] = {
47730,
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
["Aura di Luce Ferroscuro, Blu"] = {
47759,
},
["Aura di Luce Ferroscuro, Rossa"] = {
47760,
},
["Headless Horseman Matron Quest Accepted"] = {
47768,
},
["Matron Event"] = {
47771,
},
["Eminenza del Supremo"] = {
47786,
47787,
},
["Carica Golem da Guerra"] = {
47799,
},
["Mina dei Cantaguerra"] = {
47839,
},
["Cosmetic - Purple Ghost Aura"] = {
47840,
},
["EMP"] = {
47911,
},
["Sei un...! (Genitore)"] = {
47912,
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
47963,
},
["[DND] Force Response - Salute (0. Aura)"] = {
47934,
},
["Punta di Cristallo"] = {
47936,
47941,
47942,
47943,
47947,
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
},
["Soldato Salvato"] = {
47967,
47968,
},
["Scudo Barricata del Signore della Guerra"] = {
47975,
},
["Raggio di Conversione del Flagello"] = {
47976,
},
["Trasporto Ippogrifo a Guardia Invernale"] = {
48013,
},
["Distruzione Struttura di Guardia Invernale"] = {
48034,
48035,
},
["Visuale Globo"] = {
48044,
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
["Spirito della Competizione: Partecipante (Effetto)"] = {
48056,
},
["Spirito della Competizione: Vincitore (Effetto)"] = {
48057,
},
["Piazzamento Offerta"] = {
48059,
},
["Aura Dimenticata"] = {
48143,
},
["Cambio di Suono della Pirocombustione del Cavaliere"] = {
48148,
},
["Suono della Pirocombustione del Cavaliere"] = {
48149,
},
["Spirito della Competizione: Partecipante"] = {
48163,
},
["Spirito della Competizione: Vincitore"] = {
48164,
},
["Canale di Arugal"] = {
48185,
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
},
["Aura Guaritrice"] = {
48200,
},
["Canale di Uscita di Arugal"] = {
48202,
},
["Consegna Kodo"] = {
48203,
48204,
},
["Schiacciamento"] = {
48222,
48223,
},
["Presa Scheletro"] = {
48285,
},
["Lancio Scheletro"] = {
48284,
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
["Channel Spirit -> Ymiron"] = {
48316,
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
["Creazione Frutto d'Ibisco"] = {
48330,
},
["Scimmiamento"] = {
48333,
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
},
["Helpless Wintergarde Villager Aggro Aura"] = {
48361,
48362,
},
["Lamenti Latrina"] = {
48382,
},
["Ferite Infette"] = {
354571,
},
["Disintegrazione"] = {
358640,
},
["Attacco del Robot a Razzo"] = {
49058,
},
["Instabilità Violenta"] = {
49171,
},
["Trasporto Grifone al Rifugio delle Stelle"] = {
49511,
},
["Spinta a Razzo"] = {
142005,
142018,
},
["Trasporto Grifone per il Forte di Guardia dell'Ovest"] = {
50028,
},
["Mutazione del Liquore Etereo"] = {
50368,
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
["Crystal Spike Pre-visual"] = {
50442,
},
["Cavalca Wilhelm"] = {
50556,
},
["Carica Fulminante"] = {
434466,
},
["Squartamento Selvaggio"] = {
50871,
},
["Rocket (Hits Target)"] = {
50892,
},
["Kyle's Test Spell 2(Internal Only)"] = {
51220,
},
["Lancio in Aria"] = {
52063,
341470,
},
["Richiamo dell'Etimidiano"] = {
52081,
},
["Elementi Dominati"] = {
52290,
},
["Raffreddamento"] = {
398845,
},
["Ruggito Selvaggio"] = {
52610,
62071,
},
["Bambola Vudù"] = {
122151,
},
["Terrorizzato"] = {
290022,
},
["Interrogatorio"] = {
295816,
295826,
295827,
},
["Barriera Antimagia"] = {
205727,
},
["Esplosione Fulminante"] = {
57322,
140574,
},
["Indisposta"] = {
53017,
},
["Teletrasporto: Sale della Pietra"] = {
288106,
},
["Rimozione Ricordo Infestato"] = {
54041,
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
141553,
230352,
},
["Danza di Tyrael"] = {
54398,
},
["Venti Turbinanti"] = {
160948,
},
["Abbandono Veicolo"] = {
116559,
},
["Fuoco d'Artificio di Dalaran"] = {
243501,
},
["Rigurgito"] = {
237600,
},
["Ruggito"] = {
1264632,
},
["Per Aeronave Corona di Ghiaccio - Teletrasporto per l'Aeronave (A)"] = {
56917,
},
["Scarica di Vita"] = {
286276,
},
["Per Aeronave Corona di Ghiaccio - Teletrasporto per l'Aeronave (O)"] = {
57417,
},
["Tempesta Arcana"] = {
1227785,
},
["Per Corona di Ghiaccio Aeronave - Personaggio - Aura - Attivatore Teletrasporto per Dalaran"] = {
57461,
},
["Icecrown Airship - A - Attack - 03 Cannon Fire"] = {
57945,
},
["Icecrown Airship - A - Attack - 01 Target Check"] = {
57962,
},
["Icecrown Airship - A - Attack - 02 Cannon Shield Fire"] = {
58021,
},
["Icecrown Airship - H - Attack - 01 Target Check"] = {
58112,
},
["Spaventato"] = {
218958,
},
["Balzo Devastante"] = {
420961,
},
["Fortuna"] = {
1233389,
1233573,
},
["Presa dell'Oscurità"] = {
151313,
},
["Collasso Portale"] = {
1226741,
},
["Assalto Necrotico"] = {
115803,
},
["Sazio di Tacchino"] = {
61813,
},
["Cucciolo d'Orso della Blizzard"] = {
61853,
},
["Soffio Pietrificante"] = {
216065,
},
["Alberello di Teldrassil"] = {
62499,
62504,
},
["Lancio in Posizione!"] = {
387155,
},
["Vincola Visione a Carica di Profondità"] = {
62695,
},
["Lancio Giavellotto"] = {
351185,
},
["Duello su Cavalcatura"] = {
62875,
},
["Protezione dell'Anima"] = {
310588,
},
["Fragore"] = {
128053,
},
["Invito al Torneo d'Argento"] = {
63823,
},
["Argent Tournament Invitation (Effect)"] = {
63824,
},
["Prova Bersaglio in Mischia"] = {
64204,
},
["Prova Bersaglio a Distanza"] = {
64211,
},
["Prova Bersaglio Carica"] = {
64212,
},
["Forza del Branco"] = {
359768,
},
["Spezzare le Catene"] = {
266160,
266300,
272393,
272396,
272398,
272399,
},
["Esplosione DND"] = {
65725,
},
["Autorespinta"] = {
348481,
},
["Bomba Curativa"] = {
65886,
},
["Clacson"] = {
1219600,
1219601,
1219602,
1219603,
1219604,
},
["Venomhide Raptor Spawn Check"] = {
66926,
},
["Rimozione Aura"] = {
298547,
1231769,
},
["Archibugio Gauss C-14"] = {
67366,
},
["Attacco dello Zergling"] = {
67400,
1224656,
1224665,
},
["Ricordi dei Morti"] = {
67704,
},
["Esplosione d'Aria Instabile"] = {
68922,
},
["Draghetto di Onyxia"] = {
69006,
},
["Camera Shake - Tremor"] = {
69235,
155371,
},
["Redento"] = {
70012,
},
["Polvere DND"] = {
70179,
},
["Atterraggio di Fortuna"] = {
70910,
},
["Sabotaggio"] = {
107268,
},
["Globo Congelato"] = {
327137,
},
["Gas Soffocante"] = {
279197,
},
["Copia Danni"] = {
125458,
},
["Guida Carrello Minerario"] = {
261487,
},
["Caccia"] = {
202579,
},
["Miasma del Terrore"] = {
74061,
},
["Camera Shake"] = {
151232,
151239,
151240,
},
["Trasformazione del Cristallo"] = {
74485,
},
["Salvataggio"] = {
370237,
386239,
},
["Detonazione della Tempesta"] = {
220379,
},
["Vincola Visione a Pollard"] = {
74886,
},
["Evocazione: Granchio"] = {
361043,
373504,
},
["Ping"] = {
120510,
120602,
120603,
133482,
166339,
},
["Ruggito Disorientante"] = {
377707,
},
["Adunata"] = {
336166,
},
["Corrotto"] = {
463598,
},
["Brian's 4.0 Taxi Start Spell"] = {
75812,
},
["Rigenerazione della Terra"] = {
76144,
},
["Schizzo Rinfrescante"] = {
76149,
},
["Osserva Gnaws"] = {
76745,
},
["Abbandono Scatola"] = {
459063,
},
["Colpo Possente"] = {
347210,
1311871,
},
["Evocazione: Totem"] = {
118293,
118294,
118295,
118296,
},
["Focus"] = {
77442,
},
["Rockpool Rope Beam R"] = {
77455,
},
["Taxi per Presidio di Thal'darah"] = {
77600,
},
["Nemesis Crystal Red Glow Effect"] = {
77742,
},
["Analisi del Cristallo di Nemesis"] = {
77753,
},
["Attivazione"] = {
291222,
411401,
422263,
1247306,
1247319,
1247321,
1263994,
1264474,
1266459,
1288951,
},
["Rockpool Rope Beam L"] = {
79380,
},
["Rethiel's Bloom"] = {
79382,
},
["Lancio Paracadute"] = {
370219,
},
["Impatto Corporeo"] = {
127342,
},
["Barriera"] = {
1226439,
},
["Ongolongo - Chain Visual"] = {
79806,
79807,
},
["Nebbia Rossa"] = {
302455,
},
["Scarica di Sangue"] = {
269907,
},
["Fuoco!"] = {
125611,
1214601,
1216521,
},
["Cosmetic Rope"] = {
81759,
87926,
},
["Disattivato"] = {
241358,
247196,
},
["Congelato"] = {
154817,
},
["Addestramento"] = {
323071,
},
["[DND] Branching Death"] = {
84592,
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
["Raggio della Fune di Harrison"] = {
85051,
},
["Esplosione di Polvere"] = {
133874,
138970,
298776,
327169,
393856,
440704,
},
["Raggio della Fune di Harrison 01"] = {
85316,
94020,
},
["Raggio della Fune di Harrison 02"] = {
85323,
94021,
},
["Fune Mano Sinistra di Fiona"] = {
85610,
},
["Fune Mano Destra di Fiona"] = {
85611,
},
["Teletrasporto: Superficie"] = {
350876,
},
["Osserva Gnaws 02"] = {
86437,
},
["Accensione"] = {
285455,
},
["Forma Eterea"] = {
296497,
},
["Stella Collassante"] = {
1244886,
},
["[DNT] Cancel"] = {
1239921,
1240087,
1241607,
},
["Impatto Mitragliatrice"] = {
93479,
},
["Pronto alla Battaglia"] = {
210418,
427241,
},
["Rovina d'Ombra"] = {
133341,
},
["Martello!"] = {
89442,
},
["Gabbiano di Porto Ruggine"] = {
90268,
},
["Cucciolo di Armadillo"] = {
96452,
},
["Tunnel del Vento"] = {
373173,
},
["Volpina"] = {
93698,
},
["Flusso Lanciafiamme"] = {
91101,
},
["Conversione"] = {
122740,
123119,
},
["Adorazione"] = {
91317,
},
["Fine"] = {
1285472,
},
["Kill Credit"] = {
287454,
1219013,
},
["Cosmetic - Multicolor Ghost Aura"] = {
93853,
},
["Camera Shake - Demon Creator"] = {
94157,
},
["Evocazione: Draenei"] = {
94400,
},
["Consumo di Pozione di Mana"] = {
94527,
},
["Evocazione: Danza delle Spade"] = {
94691,
},
["Moonkin Hatchling Sit [DND]"] = {
95800,
},
["Moonkin Hatchling Dance [DND]"] = {
95801,
},
["Wintersaber Cub Spawn Check"] = {
96108,
},
["Aiuto di Bwemba"] = {
96613,
},
["Ricerca"] = {
265602,
265608,
265609,
265611,
265612,
1226635,
},
["Astinenza Venefica"] = {
1302078,
},
["Rete delle Lame Ardenti"] = {
96661,
},
["[ph] Bwemba Cleanse Serpent Poison Credit"] = {
97295,
},
["Bozzolo di Cinertela"] = {
97503,
97535,
97539,
},
["Evocazione: Druido di Hyjal Catturato"] = {
97518,
97986,
},
["Evocazione: Custode dell'Ombra"] = {
97561,
},
["Catene del Custode"] = {
97586,
97994,
97996,
},
["Evocazione: Pianta Sferzante del Fuoco"] = {
98144,
98212,
98220,
98298,
},
["Evocazione: Vite Asfissiante"] = {
98217,
},
["Frenesia del Sangue"] = {
265069,
378063,
},
["Rogo di Tarecgosa"] = {
98271,
98425,
},
["Evocazione: Avrilla"] = {
98299,
},
["Evocazione: Albero Rinato"] = {
98372,
},
["Essenza di Tarecgosa"] = {
100169,
},
["Roccia Pericolante"] = {
127256,
},
["Evocazione: Gestore Albero Bruciato"] = {
99227,
},
["Affamato"] = {
333726,
},
["Grom'gol Defender - Failed"] = {
99420,
},
["Permesso"] = {
306614,
306671,
306674,
},
["Seme di Malfurion"] = {
100490,
},
["Splendore della Natura"] = {
100494,
},
["Dono di Malfurion"] = {
100507,
},
["Evocazione: Seme dell'Albero Sentinella"] = {
100510,
},
["Posizionamento Seme della Sentinella"] = {
100603,
},
["Razzo di Ricket"] = {
100607,
},
["Grizzly Trofeo"] = {
100776,
},
["Cosmetic Rope Beam"] = {
103109,
119901,
119959,
},
["Assalto Magistrale"] = {
192967,
},
["An Windfur (Boss Fight summon)"] = {
103715,
},
["Torrente del Gelo"] = {
103962,
104050,
},
["[DND] Ritual Magic Beam"] = {
104158,
},
["[DND] Ritual of Spiritbinding Bolt PZ"] = {
104173,
},
["[DND] Ritual of Spiritbinding Bolt Golem"] = {
104175,
},
["Forza Elementale"] = {
154458,
},
["Acciaio Danzante"] = {
272026,
},
["Accedo Torcia dello Sfidante"] = {
105151,
},
["[DND] Spooky Ghost Aura"] = {
105202,
},
["Explosion"] = {
105380,
},
["Aura Venti Spaventati Fuori Tempo"] = {
105678,
},
["Stendardo di Theramore"] = {
105690,
},
["Razzoradio"] = {
105724,
},
["Turbinio di Lame"] = {
105856,
},
["Salto degli Shandaren"] = {
115414,
115415,
115416,
},
["Arco degli Shandaren"] = {
106046,
106211,
119054,
119060,
},
["Evocazione: Anduin"] = {
106077,
113825,
133981,
133992,
},
["Spruzzo Idrolancia"] = {
106216,
},
["Proiettile del Chi"] = {
106825,
115324,
115325,
},
["Postura da Parata"] = {
106844,
},
["Uccisione Shan Jitong"] = {
106557,
},
["Acciaio Turbinante"] = {
106699,
},
["Imbottigliamento Uova"] = {
106845,
},
["AICast: Bottle Toad"] = {
106846,
},
["Corruzione dello Sha"] = {
127887,
},
["Indica un Personaggio"] = {
107097,
},
["Aspirazione d'Energia"] = {
228342,
},
["Odio Crescente"] = {
364648,
},
["The Golden Dream: Teleport"] = {
107972,
},
["Tira la Corda"] = {
108689,
},
["Alterazione Temporale"] = {
348432,
},
["Immagini Speculari"] = {
109126,
118220,
},
["Placeholder"] = {
461147,
461148,
},
["Sparizione degli Shandaren"] = {
115410,
},
["Schianto"] = {
142996,
463316,
},
["Visuale Sentinella"] = {
110623,
},
["Posizionamento"] = {
411849,
},
["Lame della Luce"] = {
112955,
},
["Reset Cane"] = {
111674,
},
["Ombroso"] = {
120767,
},
["Varco Demoniaco"] = {
130935,
207944,
210230,
},
["Senza Armatura"] = {
113969,
113970,
},
["Force Cast"] = {
112962,
},
["Scansione Nemici"] = {
113384,
},
["Gemito di Disperazione"] = {
113998,
},
["Raffica di Lame"] = {
325082,
},
["Al Lavoro"] = {
255134,
},
["Richiamo della Disperazione"] = {
114849,
},
["Ammaliamento Daggin"] = {
114894,
},
["Pila di Cadaveri"] = {
334182,
},
["Venti Impetuosi"] = {
385154,
},
["Ossessione Rabbiosa"] = {
127340,
},
["Piazzamento Esplosivo"] = {
156329,
156360,
156361,
156362,
156364,
},
["Player Farm - Plot 1 Harvest Cooldown"] = {
115641,
},
["Player Farm - Plot 2 Harvest Cooldown"] = {
115645,
},
["Pogare"] = {
115674,
},
["Stretta Spirituale"] = {
116158,
},
["Bambole Vudù"] = {
115999,
116000,
},
["Attivatore Sparizione Guida Esperta"] = {
116024,
},
["Sparizione Guida Esperta"] = {
116025,
},
["Trapasso"] = {
116161,
116166,
116195,
},
["Evocazione: Totem dello Spirito"] = {
116964,
},
["Filo Sottile della Vita"] = {
116227,
121475,
},
["Player Farm - Plot 3 Harvest Cooldown"] = {
116337,
},
["Player Farm - Plot 4 Harvest Cooldown"] = {
116338,
},
["Player Farm - Plot 5 Harvest Cooldown"] = {
116339,
},
["Player Farm - Plot 6 Harvest Cooldown"] = {
116340,
},
["Player Farm - Plot 7 Harvest Cooldown"] = {
116341,
},
["Morente"] = {
436198,
},
["Esplosivi dei Troll"] = {
116545,
},
["Corsa del Troll"] = {
116606,
116607,
},
["Canale al Mondo degli Spiriti"] = {
116827,
122180,
122181,
},
["Conversione nel Mondo degli Spiriti"] = {
117002,
},
["Innervazione Spirituale"] = {
117543,
117544,
117545,
117546,
117547,
117548,
117549,
117687,
117688,
121068,
121070,
121071,
121072,
121089,
121091,
121111,
121112,
},
["Anima Fragile"] = {
117723,
},
["Attraversamento Mortale"] = {
117730,
},
["Evocazione: Calcio dell'Ombra"] = {
117883,
117884,
},
["Troll Door Smasher Recoil"] = {
117985,
},
["Danni Vudù"] = {
118058,
118059,
},
["Pozza dell'Armonia"] = {
118369,
},
["Quest - Kiun-Lai Summit - Give Explosives"] = {
118245,
},
["Cosmetic - Red Ghost Aura"] = {
118265,
},
["Abbandono"] = {
460640,
472431,
1217012,
},
["Destinazione Finale"] = {
118469,
},
["Cannoneer Spawn"] = {
118511,
},
["Crescita Gigante - 500%"] = {
118652,
141920,
},
["Passaggio sulla Carovana"] = {
268492,
},
["Bombe"] = {
119342,
},
["Assedio"] = {
302450,
},
["Attivazione Capo Clan"] = {
119475,
},
["Barricata"] = {
1243715,
},
["Ira Scatenata"] = {
354049,
},
["Inizializzazione Incontro Capi Clan"] = {
119501,
},
["Attacco Clan Rivale"] = {
119533,
},
["Creazione Caos"] = {
119679,
},
["Scudo Protettivo"] = {
225399,
},
["Interazione Torre"] = {
119854,
},
["Bolla"] = {
258478,
429437,
},
["Quilen Pounce Targeting"] = {
119957,
},
["Derviscio Turbinante"] = {
119981,
119982,
120063,
},
["Bambola Vudù in 5"] = {
120299,
},
["Rilancio Bambola Vudù"] = {
120323,
},
["Gestore Bambola Vudù"] = {
120357,
},
["Mod Scale 105-110%"] = {
120374,
123169,
},
["Mod Scale 115-120%"] = {
120375,
123168,
},
["Mod Scale 95-100%"] = {
120379,
123167,
},
["Challenge Mode Start - Send Event"] = {
120382,
},
["Transizione Interazione"] = {
120419,
},
["Svuotamento Barile"] = {
120448,
},
["Prosciugamento"] = {
120450,
},
["Selezione Bersaglio Onda d'Urto"] = {
120499,
},
["Ritorno dell'Anima"] = {
120715,
},
["Archibugio del Drago degli Shandaren"] = {
120964,
},
["Ping Aura"] = {
120915,
121256,
133481,
144354,
},
["Grunt Aura - Melee"] = {
121658,
},
["Grunt Reaction - Melee"] = {
121660,
},
["Grunt Reaction - Ranged"] = {
121661,
},
["Grunt Aura - Ranged"] = {
121662,
},
["Grunt Aura - Periodically Check for Players"] = {
121746,
},
["Grunt Aura - Periodic Check for Players"] = {
121748,
},
["Grunt Aura - Player Jump Charge"] = {
121752,
},
["Copia Salute"] = {
122074,
},
["Proc on Any Harmful Hit"] = {
122077,
},
["Scansione Cannonieri"] = {
122247,
},
["Sonic Ring Visual [DNT]"] = {
122334,
},
["Summon Sonic Rings - Tri Shot"] = {
122362,
},
["Summon Sonic Rings - 4 Diagonals"] = {
122365,
122366,
122367,
122368,
},
["Summon Sonic Rings - Sprial Clockwise"] = {
122375,
},
["Summon Sonic Rings - Ripple"] = {
122377,
},
["Summon Sonic Rings - Zig Zag - Leg B"] = {
122426,
},
["Summon Sonic Rings - Zag Zig - Leg B"] = {
122427,
},
["Summon Sonic Rings - Zig Zag - Leg C"] = {
122428,
},
["Summon Sonic Rings - Zag Zig - Leg C"] = {
122429,
},
["Summon Sonic Rings - Zig Zag - Leg D"] = {
122430,
},
["Summon Sonic Rings - Zag Zig - Leg D"] = {
122431,
},
["Summon Sonic Rings - 72 Left"] = {
122432,
},
["Summon Sonic Rings - 72 Right"] = {
122433,
},
["Summon Sonic Rings - 90 Left"] = {
122434,
},
["Summon Sonic Rings - 90 Right"] = {
122435,
},
["Summon Sonic Rings - Quad Shot"] = {
122437,
},
["Attenuazione"] = {
122440,
122444,
122448,
122454,
122474,
122479,
122496,
122497,
122513,
122514,
122970,
123721,
123722,
127834,
},
["Summon Sonic Rings - Five Spokes"] = {
122491,
},
["Summon Sonic Rings - 144 Left"] = {
122494,
},
["Summon Sonic Rings - 144 Right"] = {
122495,
},
["Summon Sonic Rings - Backwards"] = {
122511,
},
["Summon Sonic Rings - Forward and Back"] = {
122512,
},
["Rimozione Rumore"] = {
122706,
},
["Noise Cancelling"] = {
122707,
},
["Fervore e Brio"] = {
122713,
},
["Create Noise Cancelling Area Trigger"] = {
122731,
},
["Esalazione"] = {
122761,
},
["Clear Throat"] = {
122933,
},
["Mogu'shan Palace - Loot Jade Quilen"] = {
123206,
},
["Mogu'shan Palace - Achievement - Jade Quilen Looted"] = {
123207,
},
["Mogu'shan Palace - Achievement - Jade Quilen Summon"] = {
123208,
},
["Referee Aura"] = {
123209,
},
["Worldstate Update"] = {
123210,
},
["Evocazione: Quilen di Giada"] = {
123224,
},
["Litigio"] = {
123251,
123253,
},
["Ambush Quest Credit"] = {
123337,
},
["Assalti Vitali"] = {
123421,
},
["Prova"] = {
303089,
303094,
306308,
395073,
395384,
430146,
453805,
},
["Armatura del Ciclone"] = {
123491,
},
["Devozione Imperitura"] = {
123502,
},
["Ultimi Momenti"] = {
123619,
},
["Scatto Zelante"] = {
123638,
},
["Summon Sonic Rings - Three Spokes"] = {
123719,
},
["Feromoni dello Zelo"] = {
123811,
123833,
124018,
},
["Summon Shomi (Force Cast)"] = {
123897,
},
["Scala 95-120%"] = {
123978,
191450,
},
["Mogu'shan Palace - Achievement - Jade Quilen - Success"] = {
124352,
},
["Visuale Impulso Sonico"] = {
124668,
},
["Evocazione: Impulso Sonico"] = {
124669,
},
["Eco"] = {
127545,
},
["Reunited Quest Abandon Clean-Up"] = {
125065,
},
["Trasporto Cernia"] = {
333952,
},
["Rons's Test Misc"] = {
125255,
},
["Quilen Reaction - Melee"] = {
125332,
},
["Quilen Aura - Melee"] = {
125333,
},
["Quilen Aura - Periodic Check for Players"] = {
125334,
},
["Quilen Aura - Periodically Check for Players"] = {
125335,
},
["Veicolo Cavalcabile di Raggis"] = {
125386,
},
["Burrow Charge - Pick a Target"] = {
125400,
},
["Esplosione Portale"] = {
196084,
},
["Bersaglio Acquisito!"] = {
125609,
},
["Razzo di Rug-Rug"] = {
125613,
},
["test"] = {
244059,
},
["Heart of Fear - Zor'lok - Achievement - Loot Bug"] = {
125784,
},
["Parassita Zelante"] = {
125785,
},
["Per Brindare a un Incontro"] = {
125836,
},
["Affronta la Scimmia!"] = {
125929,
},
["Attivazione Manufatto"] = {
126022,
},
["Rovina Fumante"] = {
126287,
126296,
},
["Ali dei Mantid"] = {
127498,
},
["Spinta in Avanti"] = {
405723,
},
["Teleport (DNT)"] = {
1259832,
1259834,
},
["Squarcio Laterale"] = {
126887,
},
["Rombo di Tuono"] = {
127254,
},
["Schianto di Giada"] = {
127258,
},
["Urto di Giada"] = {
127259,
},
["Pick Shock Therapy Target"] = {
127279,
},
["Vortice dello Sha"] = {
127336,
},
["Sha della Lancia"] = {
127339,
},
["Pozza di Bile"] = {
127343,
},
["Pick Someone to Heal"] = {
127383,
},
["Rottura Gabbia dei Mantid"] = {
127400,
},
["Richiamo Primordiale"] = {
127414,
},
["Breccia"] = {
127419,
127420,
127421,
},
["Eco di Zor'lok"] = {
127496,
},
["Mod Scale 95-120%"] = {
127595,
127596,
},
["Only Hover Idle [DNT]"] = {
127603,
},
["Activate Mogu Runes [DNT]"] = {
127605,
},
["Horde Hub Swap Cancel"] = {
127613,
},
["Horde Hub Swap Complete"] = {
127614,
},
["Frenesia Sanguinaria"] = {
209037,
},
["[DNT] Explosion"] = {
428774,
},
["Mod Scale 95-120% + Sha Birth"] = {
128342,
},
["Geyser d'Ombra"] = {
128420,
},
["Cosmetic - Green Ghost Aura"] = {
128665,
},
["[DNT]Change Seat - 3"] = {
128723,
},
["[DNT]Paoquin Hollow - Zijin Hollowfly spawn spell"] = {
129011,
},
["Drink Health Potion"] = {
129130,
},
["[DNT] Kick Players into Play"] = {
129354,
},
["[DNT] Jump into Play"] = {
129355,
},
["[DNT] Mantid Jump Into Fly"] = {
129414,
},
["Zouchin Invasion Clean-UP"] = {
129509,
},
["Player Farm - Plot 8 Harvest Cooldown"] = {
129524,
},
["Player Farm - Plot 9 Harvest Cooldown"] = {
129525,
},
["Player Farm - Plot 10 Harvest Cooldown"] = {
129526,
},
["Player Farm - Plot 11 Harvest Cooldown"] = {
129527,
},
["Player Farm - Plot 12 Harvest Cooldown"] = {
129528,
},
["Player Farm - Plot 13 Harvest Cooldown"] = {
129529,
},
["Player Farm - Plot 14 Harvest Cooldown"] = {
129530,
},
["Player Farm - Plot 15 Harvest Cooldown"] = {
129532,
},
["Player Farm - Plot 16 Harvest Cooldown"] = {
129533,
},
["Create Bonus Noise Cancelling Area Trigger [DNT]"] = {
130303,
},
["Fuoco d'Artiglieria"] = {
130495,
130496,
},
["Salto nella Mischia"] = {
130528,
},
["forcecast"] = {
130921,
},
["make the crane do something"] = {
130922,
},
["Teletrasporto al Varco Demoniaco"] = {
130936,
130943,
130944,
130945,
130946,
130947,
},
["[DNT] Make Player Vehicle"] = {
131035,
},
["Morso di Squalo"] = {
131109,
223968,
},
["[DNT] Shark Attack"] = {
131111,
},
["Sradicamento"] = {
184592,
1244325,
},
["Congealed Terror Visual"] = {
131348,
},
["Scossa d'Assestamento"] = {
210712,
},
["Rossa"] = {
131687,
},
["Dust Nova"] = {
131721,
},
["Congealed Despair Visual"] = {
132094,
},
["[DNT] Summon Sonic Rings - 45 Left"] = {
132238,
},
["[DNT] Summon Sonic Rings - 45 Right"] = {
132239,
},
["[DNT] Summon Sonic Rings - 30 Left"] = {
132241,
},
["[DNT] Summon Sonic Rings - 30 Right"] = {
132242,
},
["[DNT] Summon Sonic Rings - 23 Right"] = {
132248,
},
["[DNT] Summon Sonic Rings - 23 Left"] = {
132249,
},
["In Trappola"] = {
305926,
},
["Trap Crane Event (H)"] = {
133173,
},
["Trap Tiger Event (H)"] = {
133174,
},
["Trap Crane Event (A)"] = {
133178,
},
["Trap Tiger Event (A)"] = {
133179,
},
["Raffica di Razzi dei Goblin"] = {
133223,
},
["Caduto"] = {
297911,
},
["Placeholder Spell"] = {
133665,
133666,
133667,
133668,
133669,
},
["Metallo Pesante"] = {
448416,
},
["Tiro a Grappolo"] = {
246158,
},
["Stridio"] = {
1251461,
},
["Evocazione: Sentinella"] = {
213210,
},
["Update Phase Shift"] = {
384178,
},
["Test"] = {
321184,
1213284,
1260213,
},
["Evocazione: Sarannha"] = {
135119,
135126,
135198,
135208,
},
["Evocazione: Avartu"] = {
135135,
},
["Evocazione: Mago di Darnassus"] = {
135168,
},
["Evocazione: Ishi"] = {
135212,
135214,
},
["Evocazione: Viticcio Selvatico"] = {
135410,
},
["Carica Brutale"] = {
135429,
},
["Scampanata"] = {
307434,
317238,
351673,
351724,
351726,
351727,
351729,
351730,
351731,
351732,
},
["Aggiornamento Fasi"] = {
294488,
},
["Alito Cattivo"] = {
142994,
},
["Ammaliamento Amber"] = {
135641,
},
["Ammaliamento Mishka"] = {
135642,
},
["Ammaliamento Sully"] = {
135653,
},
["Grand'Encomio dei Klaxxi"] = {
275036,
},
["Raffica di Mortaio di Bertha"] = {
135833,
},
["Evocazione: Portale per Darnassus"] = {
135888,
},
["Parola Sacra: Punizione"] = {
135925,
},
["Potenza Scatenata"] = {
135931,
136038,
},
["DLA Hotfix 000"] = {
135948,
},
["DLA Hotfix 001"] = {
135949,
},
["DLA Hotfix 002"] = {
135950,
},
["DLA Hotfix 003"] = {
135951,
},
["DLA Hotfix 004"] = {
135952,
},
["JLR Hotfix 001"] = {
135957,
},
["JLR Hotfix 002"] = {
135958,
},
["JLR Hotfix 003"] = {
135959,
},
["JLR Hotfix 004"] = {
135960,
},
["JLR Hotfix 005"] = {
135961,
},
["JLR Hotfix 006"] = {
135962,
},
["Ammaliamento Kromthar"] = {
135968,
},
["Ammaliamento Rivett"] = {
136078,
},
["Ammaliamento Kiryn"] = {
136079,
},
["Ammaliamento Shokia"] = {
136080,
},
["QA Test - Push Loot - Force Mailer"] = {
136651,
},
["Evocazione: Basilisco"] = {
361074,
},
["Test Spell 2"] = {
256466,
},
["Cosmetic - Ghost Aura"] = {
137135,
137321,
137549,
137649,
151033,
},
["Cosmetic - Buried Aura"] = {
137322,
},
["Scale Passengers"] = {
137324,
137325,
},
["Cosmetic - Turn Invisible"] = {
137358,
},
["Cosmetic - Soul Harvest"] = {
137383,
},
["Voglia di Vivere"] = {
137551,
},
["Disattivazione"] = {
292785,
},
["Cosmetic - Health Equalize"] = {
137970,
},
["Cosmetic - Lightning Pillar Beam"] = {
138090,
},
["Cosmetic - Lightning Pillar Spark"] = {
138091,
138152,
138153,
},
["Potenziamento Runico"] = {
138214,
195191,
},
["Fuoco della Forgia"] = {
210347,
},
["Point of Light Visual"] = {
138725,
},
["Brilliant Light Visual"] = {
138807,
},
["Individuato!"] = {
168455,
},
["Fluttuazione"] = {
429473,
},
["Cosmetic - Red Pool"] = {
139088,
180573,
},
["Chiazza di Sangue"] = {
151080,
153018,
},
["Stendardo dell'Impero dei Mantid"] = {
139775,
},
["Scaglia di Idra"] = {
140029,
},
["Defender Self Stun DND"] = {
140120,
},
["Anvil Active Cosmetic DND"] = {
140134,
},
["Find Anvil Stalker Dest Dummy"] = {
140140,
},
["Defender High HP Cosmetic (DND)"] = {
140337,
},
["Flagello della Pietra"] = {
140486,
},
["Evocazione: Portale per l'Isola del Tuono"] = {
140491,
140492,
},
["Totem dello Sguardo Lontano"] = {
155101,
},
["Vagabondaggio"] = {
433030,
},
["Reverse Cast Give Credit 1"] = {
141272,
},
["Reverse Cast Give Credit 2"] = {
141275,
},
["Reverse Cast Give Credit 3"] = {
141297,
},
["Frantumazione Tellurica"] = {
150292,
150294,
150295,
},
["Tiro di Dadi Maledetti"] = {
142061,
},
["Clear Dice Debuff"] = {
142467,
},
["Soffio del Dragofalco Fenice"] = {
142643,
},
["Ghost Pirate Cosmetic"] = {
142873,
},
["Pronto a Esplodere"] = {
468549,
},
["Deactivated Spawn Handler"] = {
143486,
},
["Activated Spawn Handler"] = {
143488,
},
["Pronto a Combattere"] = {
287000,
},
["Spawn Dragon Turtle Boss"] = {
144055,
},
["Stalker Clean-up Effect"] = {
144219,
},
["Gabbia d'Ossidiana"] = {
144603,
144621,
},
["[DND] Moon Moon Dance"] = {
144764,
},
["Ogre Inspiration"] = {
145021,
},
["Launch Quest - Frostfire Ridge - Kill Guttra Wolfchew (JP3)"] = {
146579,
},
["Evocazione: Presenza del Vuoto"] = {
212870,
},
["Tesoro di Canh"] = {
147020,
},
["Centrifuge NYI"] = {
147099,
},
["Complete Quest - Frostfire Ridge - Kill [Named Leader] (JP3)"] = {
147109,
},
["test - hw"] = {
147303,
},
["Trofeo dell'Ammazzagiganti"] = {
147753,
},
["Giuramento del Custode del Fuoco"] = {
148387,
},
["Aiuto"] = {
410174,
},
["Tempesta di Neve"] = {
373198,
},
["Attacco a Razzo"] = {
283905,
298427,
298754,
298763,
302234,
302235,
456725,
},
["Scintille"] = {
1237894,
},
["Esplosione Porta"] = {
148964,
},
["Pet Roar (Zao)"] = {
149281,
},
["Shadowmoon Valley - Foreling Forest - Free Drainei event - (Jp3)"] = {
149604,
},
["Lancio Macigno Elementale"] = {
150076,
},
["Lancio Fiamma Elementale"] = {
150078,
},
["Cancel Aura"] = {
243156,
285941,
},
["Guerriero Verrospino"] = {
150591,
150592,
150593,
},
["Rete del Viticcio"] = {
150712,
},
["Sopraffatto"] = {
1266468,
},
["Portale del Vuoto"] = {
261615,
},
["Lancio Riduzione"] = {
150814,
},
["Shadowmoon Valley 6.0 - Iron Horde - Trigger Summon Scouts finale in the Iron Horde area (JP3)"] = {
150835,
},
["Mod Scale 70-130%"] = {
151051,
},
["Carcassa Fresca"] = {
151064,
151121,
},
["Ossa Trofeo"] = {
151073,
151078,
},
["Jagahari joins the group"] = {
151736,
},
["Jagahari Responds: Quest accepted Bully Beatdown (JP3)"] = {
151793,
},
["Jagahari Responds: Objective Completed- Spikey Shield (JP3)"] = {
151798,
},
["Tiro Catena"] = {
151806,
},
["Jagahari Responds: Objective Completed- Spikey Club (JP3)"] = {
151851,
},
["Jagahari Responds: Objective Completed- Jagahari's Charm (JP3)"] = {
151853,
},
["Big Plant Death Response"] = {
151877,
},
["Rooter joins the group"] = {
152206,
},
["Cosmetic - Smoke Transform"] = {
152491,
},
["Bird Attack on Pride Leader Response"] = {
152501,
},
["Cannot Move Aura"] = {
152503,
},
["Cannot Mine Aura"] = {
152505,
},
["Trofeo del Cacciagronn"] = {
152512,
},
["Y'kish Responds: Greatscar Intro- (JP3)"] = {
152554,
},
["Tracking Quest Complete - Greatscar Intro"] = {
152565,
},
["Esplosione Scudo"] = {
152677,
},
["X Tracker"] = {
152681,
},
["Y Tracker"] = {
152682,
},
["Dummy Spell - Y'kish responds to Greatscar Final Fight"] = {
152734,
},
["Scala 135-150%"] = {
152765,
},
["Scala 65-80%"] = {
152790,
},
["Send Event"] = {
204322,
204323,
204325,
204326,
229505,
258129,
284746,
398596,
},
["Forcecast"] = {
154408,
},
["Scala 20-30%"] = {
152827,
},
["Send Sah'rhee Spawn Event"] = {
152900,
},
["Vortice Pungente"] = {
152972,
},
["Potenza Vapore"] = {
153066,
},
["Quest Start - Potion Preparation - Y'kish talks (Jp3)"] = {
153129,
},
["Quest Complete - Potion Preparation - Y'kish talks (Jp3)"] = {
153134,
},
["Objective Complete - Punishing the Pride - Find Skreek Dead - Y'kish talks (Jp3)"] = {
153135,
},
["Objective Complete - Punishing the Pride - Swiftshadow Escapes - Y'kish talks (Jp3)"] = {
153143,
},
["Quest Complete - Punishing the Pride -  Y'kish Paths to Final postion (Jp3)"] = {
153148,
},
["Tracking Quest Complete - Saberon Servent Snip Scene."] = {
153155,
},
["Y'kish joins the group"] = {
153171,
},
["Cosmetic - Mini Dark Portal Shader"] = {
153219,
},
["Dark Portal Toy Summon Logic"] = {
153223,
},
["Molliccio"] = {
153270,
},
["Dummy Spell - Swiftshadow Lands"] = {
153507,
},
["Quest Complete - Punishing the Pride -  Y'kish Ending Text (Jp3)"] = {
153519,
},
["Carica a Salto"] = {
190741,
},
["Frantumazione Terrestre"] = {
407590,
},
["Event Controller Spawn Wave 1"] = {
153835,
165335,
},
["Event Controller Spawn Wave 2"] = {
153837,
165342,
},
["Dummy Spell - Thaelin Responds (Quest Start)"] = {
154077,
},
["Intreraction Spell - Greblin Sparkshift"] = {
154434,
},
["Armato"] = {
291557,
396653,
441767,
},
["Applicatore Stato"] = {
154818,
},
["Test Interact Spell"] = {
154819,
},
["Tracking Quest Complete - Aklana Rescue"] = {
154937,
},
["Debug - Garrison - Event - Danger - Destroy Hiding Spots"] = {
154978,
},
["Mietitura"] = {
1301139,
1301140,
},
["Rimozione Collare degli Schiavi"] = {
155083,
},
["Distruzione Forniture d'Estrazione"] = {
155218,
},
["Abbandono Missione"] = {
185793,
186014,
186149,
186171,
188430,
205469,
206719,
206806,
207214,
208657,
208996,
214310,
216321,
223323,
223489,
398160,
398163,
398164,
398165,
398166,
},
["Consumo Minerale di Roccianera"] = {
155862,
},
["Borisari Quest Accept"] = {
155863,
},
["UNUSED"] = {
284248,
316431,
},
["Mod Scale 10-30%"] = {
156328,
},
["Cosmetic"] = {
1249175,
},
["Esplosione Necrotica"] = {
315907,
},
["Apparizione"] = {
265296,
330539,
},
["Rituale Completato"] = {
158202,
},
["Metamorfosi Vincolafiamme"] = {
158214,
},
["Send Event to Drek'Thar"] = {
158222,
},
["Cosmetic - Scary Ghost Form Aura"] = {
158254,
},
["Play Scene: End"] = {
158257,
},
["Allow Interact with Great Rylak"] = {
158359,
},
["Luce Radiosa"] = {
449686,
449720,
},
["Rexxar Lancia Goblin"] = {
159351,
},
["Cosmetic - 6.0 Invasion Ghost Form Aura"] = {
159471,
},
["Congeda Spirito"] = {
159553,
},
["Corno di Rexxar"] = {
159559,
},
["Dismiss Haratha"] = {
159578,
},
["Dirty Rats Accepted"] = {
159789,
},
["Accept Quest \"Downsizing the Darktide\""] = {
159941,
},
["Force Cast - Garrison Trees Summon Loggers - Clearing 001"] = {
160221,
},
["Force Cast - Khadgar Opens the Portal"] = {
160395,
},
["Test - Give Sword"] = {
160441,
},
["Follower 001"] = {
160471,
},
["Rilascio"] = {
361520,
363134,
363158,
391985,
393390,
},
["Dummy Spell - Accept Plant the Flag"] = {
160611,
},
["Mod Scale 140%"] = {
160758,
},
["Apertura di Torvaluna"] = {
160811,
},
["Garrison Attack - Debug Event - Progress - Stage 1"] = {
160873,
},
["Garrison Attack - Debug Event - Progress - Stage 2"] = {
160874,
},
["Trigger Multispells (Establish Garrison)"] = {
161031,
},
["Trigger Multi Spells - Qiana Moonshadow accepts (Follower 001 Mission)"] = {
161050,
},
["Raggio a Catena"] = {
226422,
},
["Trigger Multi Spell - Miners enter the cave"] = {
161216,
},
["Trigger Multi Spells - Clip King Deathbloom Complete"] = {
161658,
},
["Portale"] = {
1270127,
},
["Garrison - Attack - Lightning Strike - Cosmetic"] = {
283299,
},
["Riposizionamento"] = {
309322,
317259,
},
["Congedo Rospo Fangoso"] = {
162262,
},
["Segnalazione Lanciamacigni"] = {
162376,
},
["Mod Scale -50%"] = {
162428,
},
["Mod Scale -70%"] = {
162457,
},
["Trigger Multi Spells - Loola's Love Complete"] = {
162471,
},
["Guarnigione: Capanno da Pesca"] = {
162524,
},
["Test Spell"] = {
182100,
199342,
},
["Trappola del Bocciolo"] = {
162987,
},
["Trigger Multi Spells - Paralyzed Herbalist"] = {
163115,
},
["Ritual Circle Credit A"] = {
163551,
},
["Inizio Combattimento Genesauro"] = {
163579,
},
["Ritual Circle Credit B"] = {
163648,
},
["Ritual Circle Credit C"] = {
163649,
},
["Reverse Cast Launch NPC Pet Battle"] = {
163778,
},
["Crollo Soffitto"] = {
163891,
},
["Shadows of Sketts: Complete"] = {
164046,
},
["Cancel Summons"] = {
164098,
},
["Quest Complete"] = {
206864,
},
["Piazzamento Fuocobomba"] = {
164385,
},
["Guarnigione: Miniera"] = {
164500,
},
["Inizio Conversazione"] = {
1219014,
},
["Force Cast - Kill Credit - Baros Runs to Barracks"] = {
164562,
},
["Pistola del Pony"] = {
164607,
},
["Debug - Garrison - NPC Takes Break - Remove Break Aura"] = {
164748,
},
["Evocazione: Guardia dell'Artiglio di Terokkar"] = {
164875,
},
["Scelta Personaggio"] = {
305226,
},
["Guarnigione: Giardino d'Erbalismo"] = {
165077,
},
["Mod Scale -20%"] = {
165091,
},
["Comunione con il Vuoto"] = {
1248060,
},
["Distruzione Spore"] = {
165990,
},
["Rivett Ride Vehicle"] = {
166064,
},
["Trigger Multi Spells- Summoned Rylak - Quest Accept - Q34354"] = {
166912,
},
["Monete di Ferro"] = {
166929,
166935,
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
["Scaltrezza del Rylak"] = {
167165,
},
["Uncini d'Acciaio"] = {
167252,
},
["Scena Lucciola"] = {
167611,
},
["Potenza"] = {
289670,
289671,
289752,
289758,
289763,
289764,
},
["Appesantito"] = {
353464,
},
["Scena dello Scarafaggio"] = {
168145,
},
["Guanto per Megapugni"] = {
168538,
},
["Start Converstion: Thorn vs Burning Blade Assassin 001"] = {
168585,
},
["Vilinfuso"] = {
233482,
233994,
233995,
234402,
237733,
240368,
},
["Force Cast - Summon Burning Blade Assassin 003"] = {
168830,
},
["Ottenimento Bottino"] = {
456076,
},
["Trigger Multi Spells - Cancel Dummy Auras - Abandon Q36160 (Every Rose has its Thorn)"] = {
169055,
},
["Seed Tender Tomen - Sale"] = {
169213,
},
["Spina della Terra"] = {
381361,
},
["Adventuring Desi and Pug"] = {
169353,
},
["Spawn Check"] = {
169510,
},
["Garrison - Attack - Victory - No Buildings Damaged"] = {
169636,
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
["Garrison - Attack - Victory - Ecology Ogre"] = {
169655,
},
["Garrison - Attack - Victory - Ecology Shadow Council"] = {
169656,
},
["Trigger Multi Spell - Breadcrumb (Deeper into the Blasted Lands)"] = {
169727,
},
["Trigger Multi Spell - Breadcrumb (Deeper into the Blasted Lands) (Maraad)"] = {
169739,
},
["Entrata Trivella"] = {
169974,
176641,
398460,
},
["Abandon Quest - Dirty Rats (Darktide Roost)"] = {
170768,
},
["Soffio del Vuoto"] = {
1283430,
},
["[DND] Embedded Gold Icon"] = {
171242,
},
["Cured Ride Vehicle"] = {
171356,
},
["Occhio di Aman'thul"] = {
171458,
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
["Rituale del Vuoto"] = {
1214717,
},
["Garrison Attack - Max Level Quest"] = {
172806,
},
["Roben - Field Cook - Conversation"] = {
173041,
},
["Elodor Elder Dinner - Conversation"] = {
173171,
},
["Consumo di Pozione Rigenerativa"] = {
173848,
},
["Potenziato"] = {
1301201,
},
["Waygate Credit"] = {
173932,
},
["Stampede Tremor"] = {
174797,
},
["Unused"] = {
194092,
247820,
},
["Garrison - Reset Guard Race"] = {
174977,
},
["Tic"] = {
274430,
},
["Spezzavolontà"] = {
227670,
},
["Jewelcrafting Quest Reward Amounts"] = {
176844,
},
["Creazione Fischietto"] = {
177251,
177252,
177253,
177254,
177255,
177256,
},
["Camera Shake - Large"] = {
209055,
},
["TEST - DND"] = {
177324,
177325,
177326,
177327,
},
["Garrison - Summon Lightning Strike, MANY"] = {
177426,
},
["Trigger Multispells - Complete quest - 34692 (Delegating on Draenor)"] = {
177500,
},
["Nagrand 6.0:JP3 - Launch Quest - News for Nixxie (Alliance)"] = {
177981,
},
["Kill Credit - Nagrand 6.0:JP3 - Broken Precipice - Brokyo's Prized Possession"] = {
177989,
},
["Quest Complete - Tracking Quest - See Closed Chest - Horde - Garrison Attack"] = {
178136,
},
["Trigger Multi Spells - Accept Quest - The Stolen Heart"] = {
178146,
},
["Consumo Granchio"] = {
178181,
},
["Quest Failed - Finding a foothold"] = {
178783,
},
["Forcecast - Back up velen - Forces spell 160856 on player"] = {
178790,
},
["Tracking Quest Cleared - See Greblin Fastfizzle (Broken Precipice)"] = {
178846,
},
["Tracking Quest Cleared - See Shelly Hamby (Gloomshade Grove)"] = {
178855,
},
["Tracking Quest Cleared - See Thrall"] = {
178859,
},
["Ride Vehicle [DNT]"] = {
334956,
1281986,
},
["Fiamme dello Spirito"] = {
251131,
},
["Ira di Brandicenere"] = {
184323,
},
["Ricarica Traslazione"] = {
179823,
},
["Abbellimento"] = {
437127,
},
["Impeto di Sangue"] = {
438824,
},
["Invasione della Legione"] = {
384666,
},
["Spasmi di Morte"] = {
272796,
},
["Cosmetic - Bloody Ghost Aura"] = {
180576,
},
["Tracking Quest Complete- Aggramar's Vault"] = {
180896,
},
["Tracking Quest Cleared- Aggramar's Vault"] = {
180900,
},
["Evocazione: Malfurion"] = {
181853,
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
["Evocazione: Nyandra"] = {
181879,
},
["Massima Potenza"] = {
418683,
430849,
},
["Distruzione Lanterna di Helira"] = {
182107,
},
["Sneak by Guarm: Remove Kvaldir Disguise"] = {
182109,
},
["Vilfrenesia"] = {
237307,
},
["Cosmetic - Drum Stick Hand Visual"] = {
182278,
},
["Soul Searching: Force Cast - Clone Target"] = {
182586,
},
["Inginocchiamento da Helira"] = {
182599,
},
["Consumo Magia"] = {
182657,
},
["Luce"] = {
426766,
},
["Rilascio Uovo"] = {
303962,
},
["Carica delle Sangueduro"] = {
182871,
},
["Evocazione: Vermi Infetti"] = {
183087,
},
["Richiamo della Tempesta"] = {
183065,
191761,
},
["Set Invasion Type World State"] = {
183215,
},
["Evocazione: Portale della Legione"] = {
183217,
183340,
},
["Apparizione Legione"] = {
183219,
},
["Piazzamento Sensore"] = {
183320,
190825,
},
["Visione Infestatore della Notte"] = {
183613,
},
["Fiamme Corrompenti"] = {
419903,
},
["Volo: Riva Dispersa"] = {
233134,
233518,
233953,
},
["Kill Credit - Quest:Knocking on Valhalla's Door"] = {
183687,
},
["Evocazione: Demone Casuale dell'Invasione"] = {
183770,
},
["Mod Scale -17 to -23%"] = {
183953,
},
["Volo: Dalaran"] = {
212077,
},
["Globo dell'Anima"] = {
184509,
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
["Despawn Area Trigger"] = {
184666,
},
["Barile"] = {
271182,
},
["ForceCast - Clone Demon Creator"] = {
184772,
},
["Mod Damage % Done +100% (All Magic Schools)"] = {
184868,
},
["7.0 Artifact Treasure - Altar - Prayer Master"] = {
184961,
},
["Force Cast - Kneel Before Helira"] = {
185211,
},
["Fel Wall Prop Breaking - Earth"] = {
185273,
},
["Fel Wall Prop Breaking - Holy"] = {
185418,
190929,
},
["Evocazione: Fenice"] = {
361535,
361536,
},
["DEBUG - 25 Demon Points"] = {
186212,
},
["Mod Scale 50-150%"] = {
186243,
},
["Tracking Quest - Complete Quest \"God King Intro\""] = {
186498,
},
["Trasporto"] = {
337456,
397463,
},
["Lighting Storm - Aggramar's Vault \"Quest Accepted\""] = {
186670,
},
["Forcecast - Summon Hawk (Holder of Giant Eyes)"] = {
186784,
},
["Conversazione"] = {
278238,
281693,
281697,
},
["Fune"] = {
363673,
363926,
},
["Kill Credit - Cleansing the Fountain"] = {
187192,
},
["Esame"] = {
187307,
228933,
},
["Visual"] = {
371101,
371291,
436657,
},
["Guarnigione: Cantiere Navale, Livello 2"] = {
187787,
},
["Guarnigione: Cantiere Navale, Livello 3"] = {
187788,
},
["Xhul'horac Spawn Visual"] = {
187836,
},
["Termine Scena"] = {
239499,
},
["Schegge Taglienti"] = {
209718,
},
["Mod Scale 125%"] = {
188236,
},
["Energizzazione della Tempesta"] = {
188372,
},
["Evocazione: Ologramma di Crinocorvo"] = {
188412,
},
["Dispel Jarod Summon Aura"] = {
188509,
232600,
},
["Impeto di Fuoco del Totem della Tempesta"] = {
188653,
},
["Potenziamento Oggetto"] = {
296758,
297032,
306008,
306011,
306012,
},
["Quest Shadowsong Reunion Summon Maiev"] = {
188954,
},
["Quest Shadowsong Reunion Summon Jarod"] = {
188955,
},
["Logistica Migliorata"] = {
189189,
},
["Will Not be Targeted by Explosive Spear"] = {
189496,
189765,
},
["Impeto della Terra"] = {
189797,
},
["Teletrasporto: Cantiere Navale"] = {
189842,
189843,
},
["Vignette (Rally the Wilds) Buff Received"] = {
189866,
},
["Standing Beside Train [INTERNAL ONLY]"] = {
189954,
},
["Amicizia con la Tartaruga"] = {
190210,
},
["Onda d'Urto Psionica"] = {
190764,
},
["The Blades of the Fallen Prince Scene End"] = {
190794,
},
["Pugno dei Drogbar"] = {
190980,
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
["Giant Growth - 200%"] = {
191749,
},
["Mod Scale 200%"] = {
191779,
},
["7.0 Dalaran - Angry Dog"] = {
191828,
},
["Apparizione Beccoscuro"] = {
192045,
},
["Mescolatura Stufato"] = {
192176,
},
["Dominio di Helya"] = {
192395,
},
["Cancel Aura - Holding Charon's Key"] = {
192685,
},
["Potenziamento Thalyssra"] = {
193045,
},
["Nutrimento Silgryn"] = {
193130,
},
["Potenziamento Silgryn"] = {
193133,
},
["What spell number are we on?"] = {
193181,
},
["Template - Cone AoE Weapon % Damage"] = {
193343,
},
["Nightmare Flight Test"] = {
193517,
},
["Thud!"] = {
193697,
},
["Mod Scale -80%"] = {
194145,
},
["Specchio Interdimensionale"] = {
194292,
},
["Triboli"] = {
1315057,
},
["Riattivazione Costrutto Arcano"] = {
194290,
},
["Inizio Melma di Fosky"] = {
194394,
},
["Rimozione Infusione di Saylanna"] = {
194422,
},
["Rimozione Affinità di Faglia"] = {
194542,
},
["Controllo Aspirazione del Mana"] = {
194870,
},
["Tempesta Incombente"] = {
376117,
},
["Leylight Binder - Red"] = {
195384,
},
["Leylight Binder - Orange"] = {
195385,
},
["Trappola della Cassa del Tesoro Disattivata"] = {
195492,
},
["Cassa del Tesoro Disattivata"] = {
195641,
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
["Ultima Cassa del Tesoro"] = {
195680,
},
["Salto Doppio"] = {
205354,
},
["Consumo dell'Amico Tascabile"] = {
196089,
},
["Controllo"] = {
203438,
},
["Mod Scale 85-100%"] = {
196285,
},
["Starlight Focus Visual"] = {
196527,
},
["Bacchetta di Khadgar"] = {
196952,
},
["CSA Test Spell"] = {
197320,
},
["Tempo Burrascoso"] = {
197420,
200699,
},
["Esercito Personale"] = {
333672,
},
["Acque Turbolente"] = {
358298,
},
["Incantesimo di Prova"] = {
242495,
},
["Tentacolo"] = {
269430,
285205,
},
["Controincantesimo Concentrato"] = {
197913,
},
["Armi"] = {
290612,
},
["Intro Conversation"] = {
198227,
216102,
},
["Tuonassalto"] = {
399605,
},
["Ping Vorgos For Liftoff"] = {
198746,
},
["Volo: Stromheim"] = {
207807,
},
["Modulo di Razzy - Tunnel Spaziotemporali"] = {
200161,
},
["Modulo di Razzy - Riparazioni"] = {
200158,
},
["Modulo di Razzy - Fuochi d'Artificio"] = {
200160,
},
["Modulo di Razzy - Distributore di Cibo"] = {
200157,
},
["Modulo di Razzy - Orotron"] = {
200155,
},
["Modulo di Razzy - Combattimento Pilotato"] = {
200162,
},
["Lancio Rocce"] = {
372908,
383057,
},
["Conversation"] = {
1229004,
},
["Runa Arcana"] = {
254082,
},
["Larry Temp"] = {
199995,
},
["Modalità Fuochi d'Artificio"] = {
367411,
},
["Modalità Distributore di Cibo"] = {
367415,
},
["Modalità Orotron"] = {
367412,
},
["Collect Credit: Animal Bits"] = {
200563,
},
["Weapon Trail Test"] = {
200577,
},
["Parla con Ardonu"] = {
200581,
},
["Scena del Ragno"] = {
200735,
},
["Dummy Interact Initiate- Nightfallen Valendrel"] = {
200890,
},
["Flag Tracking Quest: Dorion Fed"] = {
201068,
},
["Boost 2.0 [Mage] - Area Trigger - Short Cooldowns"] = {
230771,
},
["Boost 2.0 - SendEvent - Enable Area trigger"] = {
201083,
},
["Visione del Vuoto"] = {
299218,
299227,
299278,
},
["Potenziamento Oculeth"] = {
201451,
},
["Saluti Pirateschi"] = {
201461,
},
["Lama dell'Impero Nero"] = {
285297,
291288,
},
["Cancel Aura - Headgun Goggles"] = {
201982,
},
["Kill Credit: Toryl Found"] = {
202186,
},
["Comunione Astrale"] = {
450599,
},
["Boost 2.0 - Teleport Into Dungeon"] = {
202392,
},
["Mod Scale 150%"] = {
202427,
},
["Toryl Random Lines Event"] = {
202547,
},
["Boost 2.0 - SendEvent - Spawn Wave 2"] = {
203010,
},
["Boost 2.0 - SendEvent - Spawn Wave 3"] = {
203012,
},
["Boost 2.0 - SendEvent - Spawn Wave 4"] = {
203013,
},
["Artigli Malvagi"] = {
203242,
},
["Dummy Manafiend Interact"] = {
203347,
},
["Despawn Mana Focuser"] = {
203572,
},
["Mele Avvelenate"] = {
203573,
},
["Primavera"] = {
428937,
},
["Dissoluzione Illusioni"] = {
203887,
217756,
},
["Fiuto"] = {
203759,
},
["Eject Jandvik Cannon Passenger"] = {
203781,
},
["Despawn Dummy"] = {
203841,
},
["Summon Jandvik Citizen Master"] = {
203908,
},
["Teletrasporto: Arena"] = {
203911,
},
["Summon Jandvik Warrior Master"] = {
203934,
},
["Outro Conversation"] = {
212419,
216104,
216742,
},
["_JKL - push action set to player"] = {
204038,
},
["Trigger Brandolf Comment"] = {
204055,
},
["Potenziamento Valtrois"] = {
204178,
},
["Distruzione Balista"] = {
204214,
},
["Event - Spawn Portals"] = {
204249,
},
["Cancel Auras"] = {
285043,
298313,
298315,
330759,
},
["Affinità Acquatica"] = {
204388,
},
["Confluenza della Natura"] = {
204542,
},
["Creazione Trappola Runica"] = {
204575,
},
["Dummy Ping"] = {
204721,
},
["AI Cast"] = {
277683,
281464,
298071,
310053,
311257,
311258,
311259,
317527,
319372,
329358,
343959,
344099,
},
["_JKL - Multiple Resource Type"] = {
205019,
},
["Collare della Dominazione"] = {
205061,
},
["Volteggio al Rifugio Tirosaldo"] = {
205366,
},
["Pilotaggio"] = {
385340,
},
["Remove Aspirant Buffs"] = {
205586,
},
["Balista Riparata"] = {
205837,
},
["Ballista Spawn Effect"] = {
205845,
},
["TEST Missile IMPACT"] = {
205889,
},
["Navigazione"] = {
1261691,
},
["Powder Keg Self Explode"] = {
206205,
},
["Remove Powder Keg Aura"] = {
206217,
},
["Desolazione Corrompente"] = {
206362,
},
["Quest Credit: Derelict Powder Keg"] = {
206568,
},
["Clear Tracking Quest: Where's Our Wine?"] = {
206606,
},
["Flag Tracking Quest: Where's Our Wine?"] = {
206670,
},
["Canalizzazione Ira Sacra"] = {
207099,
},
["Scissione d'Ombra"] = {
342134,
},
["Teleport Violet Citadel Spire Down - Deadwind"] = {
207371,
},
["Teleport Violet Citadel Spire Up - Deadwind"] = {
207374,
},
["Esplosione Arpione"] = {
207500,
},
["Malfurion Kill Credit"] = {
208446,
},
["Volontà della Natura"] = {
208707,
},
["Evocazione: Vilpredatori"] = {
208759,
},
["Evocazione Periodica: Scheletro 2"] = {
209557,
},
["Teletrasporto: Ulduar"] = {
292589,
},
["Impreparato"] = {
210421,
},
["Ala Tagliente"] = {
210553,
},
["Volo: Tempio delle Tempeste"] = {
211653,
},
["Kit da Birraio"] = {
211973,
},
["Lettiera"] = {
299578,
},
["Rimozione Travestimento"] = {
213462,
226740,
},
["Evocazione: Abominio Arcano"] = {
213885,
},
["In Sella a un Alce"] = {
214322,
},
["Mod Scale 90-110%"] = {
214567,
},
["Vilpresa e Teletrasporto"] = {
214719,
},
["Ingresso Roccavento"] = {
214723,
},
["Quest Accept: Valewalker's Burden"] = {
215021,
},
["Boost 2.0 - Creatre - Pyroblast Caster - Spawn Actions"] = {
215305,
},
["Ingresso Fortezza Violacea"] = {
215687,
},
["_JKL - Aciton Set Focus Bug"] = {
215998,
},
["Proposito Fiammeggiante"] = {
216227,
},
["Fino alla Fine"] = {
216293,
},
["Dissacrazione Infetta"] = {
216408,
},
["Thistleleaf Cluster Guard - Conversation"] = {
217293,
},
["Stomp Fruit Success Dialog Trigger"] = {
217506,
223158,
},
["Evocazione: Scorta Carovana del Vino"] = {
218159,
},
["Further Training: Kill Credit"] = {
218179,
218180,
218181,
},
["Rottura Gancio"] = {
219203,
},
["Cosmetic - Water Splash on Landing Interrupt 02 - Splash"] = {
220362,
},
["Streetpig Shoot"] = {
221027,
},
["Streetpig Ult"] = {
221032,
},
["Tiro di Grimm"] = {
221076,
},
["Quest Accept: A Change of Seasons"] = {
221339,
},
["Vigore della Legione"] = {
221808,
},
["Ascia della Tempesta di Lame di Hargal"] = {
222331,
},
["Gjallarhorn"] = {
222701,
},
["Ingresso: Tempio di Lucefatua"] = {
222727,
},
["Mod Scale 175%"] = {
222912,
242845,
},
["Scelta Elekk"] = {
224398,
},
["Scelta Raptor"] = {
224402,
},
["Scelta Murloc"] = {
225687,
},
["Joel's Transport Port"] = {
226065,
},
["Copertura Infusione delle Pietre di Faglia"] = {
226147,
},
["Raggio di Mana"] = {
226868,
},
["TEMP"] = {
226891,
226892,
226893,
226894,
226895,
226896,
226897,
226898,
226899,
},
["IGC dissolve test"] = {
227352,
},
["Dissoluzione Arcana"] = {
1278930,
},
["7.0 - Class Hall - Mage - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228500,
},
["7.0 - Class Hall - Death Knight - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228501,
},
["7.0 - Class Hall - Demon Hunter - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228502,
},
["7.0 - Class Hall - Paladin - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228503,
},
["7.0 - Class Hall - Warlock - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228504,
},
["7.0 - Class Hall - Warrior - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228505,
},
["Mod Scale Increase"] = {
228831,
228832,
},
["_JKL - History Test"] = {
228901,
},
["A Bordo"] = {
229061,
},
["Evocazione: Avvizzito Furioso"] = {
229158,
229203,
},
["Suono Campana"] = {
346845,
346874,
346883,
346884,
346885,
346886,
346887,
346888,
346889,
346890,
},
["Volo: Forte Corvonero"] = {
229879,
},
["Camera Shake Test"] = {
229873,
229874,
},
["Controllo Scudo Attivo"] = {
230004,
230053,
},
["Vildivoramento"] = {
230008,
},
["Vilplaccatura"] = {
230289,
},
["Gorgrond - Maddening Whorl Visual - PRK"] = {
230677,
},
["Shadowmoon Dungeon - Ner'zhul - Ritual of Bones Area Trigger - CRT"] = {
230678,
},
["6.0 - Shadowmoon Dungeon - Shadow Rune 4 - CRT"] = {
230679,
},
["Demon Vanguard - Boss - Malevolent Crash 2. Create Fel Pool"] = {
230680,
},
["Mage - Arcane Orb"] = {
230681,
},
["Foundry Raid - Beastmaster - Flame Infusion - KLH"] = {
230682,
},
["Foundry Raid - Beastmaster - Superheated Shrapnel - KLH"] = {
230683,
},
["Foundry Raid - Beastmaster - Inferno Breath - KLH"] = {
230684,
},
["Foundry Raid - Iron Maidens - Rogue - Withering Shadows 3. Area Trigger"] = {
230685,
},
["Gorgrond 6.0: zto - Goren Acid Pool"] = {
230686,
},
["Talador - Zorkra's Fall - Shadow Rift"] = {
230687,
},
["6.0 - Shadowmoon Dungeon - Shadow Rune 1 (Cosmetic) - CRT"] = {
230688,
},
["6.0 - Shadowmoon Dungeon - Shadow Rune 2 (Cosmetic) - CRT"] = {
230689,
},
["6.0 - Shadowmoon Dungeon - Shadow Rune 3 (cosmetic) - CRT"] = {
230690,
},
["6.0 - Shadowmoon Dungeon - Shadow Rune 3 (cosmetic SIDEWAYS) - CRT"] = {
230691,
},
["6.0 - Shadowmoon Dungeon - Shadow Rune 1 (Cosmetic SIDEWAYS) - CRT"] = {
230692,
},
["Talador 6.0 - Mage Tower - Nature Resist Mushroom - GJC"] = {
230693,
},
["Talador 6.0 - Mage Tower - Launch Up Mushroom - GJC"] = {
230694,
},
["Frostfire Ridge - Gronn Grotto - Slowfall - KLH"] = {
230695,
},
["Talador 6.x - Hami - Dash - 03 Area Trigger - Left - MRN"] = {
230696,
},
["TEST GJC"] = {
230697,
},
["Shadowmoon Valley 6.x:LWB - The Shimmering Mor - Vignette - The Crystal Blade of Torvath - Area Tri"] = {
230698,
},
["Foundry Raid - Shaman - Zerk - Cosmetic Fire Wave Right - MRN"] = {
230699,
},
["Foundry Raid - Shaman - Zerk - Cosmetic Fire Wave Left - MRN"] = {
230700,
},
["Talador 6.x - Hami - Dash - 03 Area Trigger - Right - MRN"] = {
230701,
},
["Ostrich - Tier 3 - Flap - 01 Area Trigger - MRN"] = {
230702,
},
["Highmaul Raid - DEBUG - Arena Teleport"] = {
230703,
},
["Auchindoun 6.0 - Azzakel - Demon Pool"] = {
230704,
},
["Blackrock Train Depot - Environment - Teleport To Train Trigger - KJD"] = {
230705,
},
["Spires of Arak:(LWB) - Vignette - The Egg of Varasha - Active VFX"] = {
230706,
},
["Shadowmoon Rune Trap - MRN"] = {
230707,
},
["Spires of Arak:(LWB) - Incense VFX"] = {
230708,
},
["6.0 Ashran - Toy - Proxy Bot"] = {
230709,
},
["Overgrown Outpost - Boss 1 - Trash Cosmetics - 0Xb Area Trigger - MRN"] = {
230710,
},
["Highmaul Raid - House Fire"] = {
230711,
},
["Shadowmoon POI - Safe Area - 5-man Zone - MRN"] = {
230712,
},
["Shadowmoon POI - Safe Area - Entry Point - MRN"] = {
230713,
},
["Shadowmoon POI - Safe Area - 3-man Area - MRN"] = {
230714,
},
["Ashran - Graveyard Immunity - Hallowed Ground (Alliance)"] = {
230715,
},
["Legendary 6.0 - Trail of Garona"] = {
230716,
},
["Sparring Arena - Thundering Heartbeats"] = {
230717,
},
["Ashran - Graveyard Immunity - Hallowed Ground (Horde)"] = {
230718,
},
["Everbloom - Big Fire"] = {
230719,
},
["Everbloom - Small Fire"] = {
230720,
},
["The Coliseum - Teleport to Coliseum Floor Battle Not Started"] = {
230721,
},
["Stormheim: (DLA) - Intro - Static Field Trap"] = {
230722,
},
["Isle of Conquest- Graveyard Immunity - Hallowed Ground (Horde)"] = {
230723,
},
["Isle of Conquest - Graveyard Immunity - Hallowed Ground (Alliance)"] = {
230724,
},
["6.2 Hellfire Raid - Gorefiend - Stomach Exit Trigger - MRN"] = {
230725,
},
["Spires of Arak - Lost Veil Anzu - Entrance Area Trigger"] = {
230726,
},
["6.2 Tanaan - Treasure 000 - Shadow Effect - LWB"] = {
230727,
},
["Broken Shore 7.0 - Ashbringer - Dest Avoidance - Fel Fire Area Trigger - GJC"] = {
230728,
},
["Legion Dungeon - Fel Stream Visual"] = {
230729,
},
["Legion Dungeon - Fel Stream Visual 2"] = {
230730,
},
["Legion Dungeon - Portal Visual"] = {
230731,
},
["6.2 Hellfire Raid - Kilrogg Deadeye - Fel Pool"] = {
230732,
},
["7.0 Legion - Fel - Fel Slagblast"] = {
230733,
},
["Foundry Raid - Hanz & Franz - Smoke Visual"] = {
230734,
},
["7.0 Kirin Tor Shore - Protective Dome - CRT"] = {
230735,
},
["Legion Dungeon - Fel Fire Visual"] = {
230736,
},
["7.0 Azsuna - Rift 01 - East Chasm -> West Chasm"] = {
230737,
},
["7.0 Azsuna - Rift 01 - West Chasm -> East Chasm"] = {
230738,
},
["7.0 Legion Invasion - Impassible Shield"] = {
230739,
},
["7.0 Highmountain - Thunder Totem - Teleport top to base"] = {
230740,
},
["7.0 Artifacts - DH - Havoc - Acquisition - Interrogation - Violet Hold Entrance - GJC"] = {
230741,
},
["7.0 Artifacts - DH - Havoc - Acquisition - Interrogation - Violet Hold Exit - GJC"] = {
230742,
},
["7.0 Legion Invasion - Fel Fire Area Trigger - Small (2yd) - EJL"] = {
230743,
},
["7.0 - Azsuna - Demon Invasion - Fel Beam - CRT"] = {
230744,
},
["7.0 Artifacts - Icecrown - Mal'Ganis Movement Aura - LWB"] = {
230745,
},
["7.0 Naga Dungeon - Wrath of Azshara - Tidal Wave - KLH"] = {
230746,
},
["Warden Dungeon - Trash - Boss 4 - Elune's Light - Ambient"] = {
230748,
},
["7.0 Artifacts - Monk - Start Order Formation - Dust Fall VFX"] = {
230749,
},
["7.0 Artifact - Demon Hunter - Varedis - Throw Glaive (2) Area Trigger 2 - CRT"] = {
230750,
},
["7.0 Artifacts - Druid Shrine - Toy - Aviana's Feather - GJC"] = {
230751,
},
["7.0 Artifacts - Hunter - Surv - Mist Damage - JMC"] = {
230752,
},
["Item - Stormheim - Static Field Trap"] = {
230753,
},
["7.0 Professions - Herbalism - Foxflower Scraps"] = {
230754,
},
["7.0 Artifacts - Frost Mage - Ebonchill Power - Frozen Orb Area Trigger"] = {
230755,
},
["Warden Dungeon - Trash - Spiderling - Barbed Web"] = {
230756,
},
["Creature - Holy Word: Sanctuary"] = {
230757,
},
["Legion Invasion - Legion Creep Test"] = {
230758,
},
["7.0 Artifact - Fury Warr - Thick Fog Area Trigger - CRT"] = {
230759,
},
["Valhallas - Teleporter - From Hunting Grounds - MRN"] = {
230760,
},
["Avenger's Shield (Creature, Scalable, Area Trigger Out and Return)"] = {
230761,
},
["7.0 Helheim Dungeon - Cosmetic - Soul Cage Visuals A - KJD"] = {
230762,
},
["7.0 Helheim Dungeon - Cosmetic - Soul Cage Visuals B - KJD"] = {
230763,
},
["Broken Shore Scenario 7.0 - Area Effects X"] = {
230764,
},
["Warden Dungeon - Boss 4 - Walkway"] = {
230765,
},
["Warden Dungeon - Boss 4 - Door Balcony"] = {
230766,
},
["7.0 Artifacts - Hunter - Surv - Boss Damage Mists - JMC"] = {
230767,
},
["7.0 Suramar: (DLA) - Teleporter Puzzle - Drift Charge"] = {
230768,
},
["7.0 Artifacts - Deadwind Harvester (Warlock) - Ariden Knockback Trigger - TSH"] = {
230769,
},
["PvP Talent - Monk - Ride the Wind"] = {
230772,
},
["Darkbrul Arena - Deep Shadows"] = {
230774,
},
["7.0 Adventure - PvP Towers - Arcane Orb - DWAB"] = {
230775,
},
["Darkbrul Arena Exit"] = {
230776,
},
["Darkbrul Arena Exit (Visual Only)"] = {
230777,
},
["7.0 Highmountain - Adventure (\"Mists Take You\", Mistladen Windfury 00, Area Trigger ) - ZtO"] = {
230778,
},
["Azsuna Finale - Khadgar's Shield - PRK"] = {
230779,
},
["7.0 Artifact - Druid - Rest - Acquisition - Emerald Dream - Choking Fog Area Trigger - GJC"] = {
230780,
},
["7.0 Artifacts - Nexus Vault - Heated Ground Trigger - TSH"] = {
230781,
},
["Suramar Raid - Dooomlord - Treasure Trest Visuals - MRN"] = {
230782,
},
["7.0 Artifacts - Druid - Guardian - Claws of Ursoc Barrier - Active VFX - LWB"] = {
230783,
},
["7.0 Artifacts - Nexus Vault - Arcane Ground Trigger (Narrow) (CSA)"] = {
230784,
},
["7.0 Artifacts - Nexus Vault - Unstable Ground Trigger (CSA)"] = {
230785,
},
["7.0 Artifacts - Rogue - Subtlety - Stage 1 - Center Damage Trigger - GJC"] = {
230786,
},
["7.0 Artifacts - Rogue - Subtlety - Stage 4 - Center Damage Trigger - GJC"] = {
230787,
},
["7.0 Val'Sharah - Temple of Elune - Moonbeam Visual (JAK)"] = {
230788,
},
["7.0 Order Hall - Mage - Ch 3 - Nightborn Vault - Arcane Gate Trap Large - SBV"] = {
230789,
},
["7.0 Artifacts - Monk - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230790,
},
["7.0 Artifact - Holy Paladin - Light Sphere - CRT"] = {
230791,
},
["7.0 - Destiny Unfulfilled - Raid Marker Red  - CRT"] = {
230792,
},
["7.0 - Destiny Unfulfilled - Raid Marker Blue  - CRT"] = {
230793,
},
["7.0 - Destiny Unfulfilled - Raid Marker Purple - CRT"] = {
230794,
},
["Stormheim - Southern Coast - Drake Food - RZN"] = {
230795,
},
["7.0 Highmountain: zto - Skyhorn Strafing Run"] = {
230796,
},
["7.0 Artifacts - Rogue - Assass - Acquisition - Stage All - Crowd Concealment - GJC"] = {
230797,
},
["Stormheim - Gates of Valhallas - Holy Fog (Small)"] = {
230798,
},
["Stormheim - Gates of Valhallas - Holy Fog (Large)"] = {
230799,
},
["7.0 - Destiny Unfulfilled - Raid Marker Orange - CRT"] = {
230800,
},
["7.0 Suramar - Moon Guard - Bubble Visual (JAK)"] = {
230801,
},
["7.0 Azsuna Adventure - Rare Elite Forever Rise - Hippogryph - 03 Area Trigger - Right - KLH"] = {
230802,
},
["7.0 Azsuna Adventure - Rare Elite Forever Rise - Hippogryph - Left - KLH"] = {
230803,
},
["Mage - Frozen Orb <PvP Talent Version>"] = {
230804,
},
["7.0 Artifacts - Priest - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230805,
},
["7.0 Val'sharah: zto - \"Lost Wisp\" - Grouper Trigger"] = {
230806,
},
["7.0 Artifacts - Warrior - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230807,
},
["7.0 Artifacts - Shaman - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230808,
},
["7.0 Artifacts - Warlock - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230809,
},
["7.0 Val'sharah - Fog Beast Spawn Area Trigger (RKS)"] = {
230810,
},
["Mage - Frozen Orb"] = {
230811,
},
["7.0 Artifacts - Deadwind Executioner - Weapon Visual - TSH"] = {
230812,
},
["7.0 Artifacts - Paladin - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230813,
},
["7.0 Artifacts - DH - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230814,
},
["7.0 Nightmare Raid - UnGoro Trash - Nightmare Pool - SAN"] = {
230815,
},
["7.0 Nightmare Raid - Trash - Tainted Bloodpetal Lasher - Spores 1. Area Trigger - SAN"] = {
230816,
},
["7.0 Artifacts - Nexus Vault - Arcane Mage - Aluneth Scroll Area 1 (CSA)"] = {
230817,
},
["7.0 Artifacts - Nexus Vault - Arcane Mage - Aluneth Scroll Area 2 (CSA)"] = {
230818,
},
["7.0 Artifacts - Nexus Vault - Arcane Mage - Aluneth Scroll Area 3 (CSA)"] = {
230819,
},
["7.0 Order Hall - Mage - Ch 3 - Nightborn Vault - Arcane Gate Trap Rune - SBV"] = {
230820,
},
["7.0 Artifacts - DK - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230821,
},
["7.0 Artifacts - Rogue - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230822,
},
["7.0 Artifacts - Mage - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230823,
},
["7.0 Professions - Fishing - Margoss' Retreat - Glow - PRK"] = {
230824,
},
["7.0 Order Hall - Warrior - Ch 3 - Ulduar - Fel Barrier - SBV"] = {
230825,
},
["7.0 Order Hall - Warrior - Ch 3 - Ulduar - Fel Barrier Large - SBV"] = {
230826,
},
["7.0 Suramar - City - Chapter Four - Lightning Cloud Spell Visual (JAK)"] = {
230827,
},
["Suramar Raid - Doomlord - Fel Goop - MRN"] = {
230828,
},
["7.0 Artifacts - Order Hall Portal - Warrior (CSA)"] = {
230829,
},
["7.0 Val'Sharah - Black Rook Rumble - Damage Powerup "] = {
230830,
},
["7.0 Val'Sharah - Black Rook Rumble - Speed Powerup "] = {
230831,
},
["7.0 Val'Sharah - Black Rook Rumble - Defense Powerup "] = {
230832,
},
["7.0 Val'Sharah - Black Rook Rumble - Healing Powerup "] = {
230833,
},
["7.0 Val'Sharah - Black Rook Rumble - Stealth Powerup "] = {
230834,
},
["7.0 Suramar: (DLA) - Arcway Scenario - Thalyssra's Barrier"] = {
230835,
},
["7.0 Artifacts - Druid - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230836,
},
["7.0 Artifacts - Hunter - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230837,
},
["7.0 Order Hall - Mage - Ch 3 - Nightborn Vault - Arcane Gate Trap - SBV"] = {
230838,
},
["Evocazione: Avvizzito Famelico"] = {
230840,
230841,
},
["Salto in Cielo"] = {
231166,
},
["Area Trigger Visual - Twilight's Hammer Vertical Portal Persistent"] = {
231276,
},
["Teletrasporto Elisande"] = {
231470,
},
["Raffica di Neve"] = {
231487,
},
["Evocazione: Elementali del Tempo Piccoli"] = {
232193,
232194,
},
["D'bynn"] = {
233541,
236560,
},
["Scelta: Enclave di Classe"] = {
234552,
},
["Trappola Trafiggiossa"] = {
244908,
},
["Cupola d'Ombra"] = {
235294,
},
["Fuga in Volo"] = {
235540,
},
["Carica Salto sul Terreno"] = {
235741,
},
["Vilcorrotto"] = {
236137,
239088,
239444,
},
["Razziatore del Sole"] = {
236182,
},
["Creep Camp - On All Killed"] = {
236267,
},
["Fuoriuscita"] = {
462327,
462332,
468485,
},
["Eruzione Acida"] = {
462555,
},
["Oro"] = {
384520,
},
["Drake Barrier Visual"] = {
237248,
},
["Squarcio Planare"] = {
237370,
},
["Viltoccato"] = {
1293510,
1293546,
},
["Cosmetic - Red Ghost Aura State"] = {
237904,
},
["Pulizie"] = {
1240460,
},
["Potenziamento Vilessenza"] = {
239139,
239140,
239141,
},
["Tempo di Recupero della Campagna"] = {
239972,
},
["Ingresso Scenario Riva Dispersa"] = {
240156,
},
["Rabbia Accecante - Nebbia Leggera"] = {
240241,
},
["Rabbia Accecante - Nebbia Media"] = {
240242,
},
["Rabbia Accecante - Nebbia Pesante"] = {
240243,
},
["Cosmetic - Vision Orb State"] = {
240392,
},
["Magni Cosmetic"] = {
240441,
240442,
},
["Vilnebbia"] = {
240907,
},
["Granfendente"] = {
241179,
},
["Evocazione: Demoni"] = {
308310,
},
["Schieramento Ricostruzione Matrice"] = {
241512,
},
["Scala da -40% a -60%"] = {
241643,
},
["Cosmetic - Nightmare State"] = {
241782,
245004,
},
["Coscienza Sporca"] = {
424856,
},
["Dissoluzione Ombre"] = {
242695,
},
["Scelta Zona di Kul Tiras"] = {
242771,
},
["Mogu Rune Visual"] = {
243633,
250621,
},
["Spawn Bunny"] = {
243850,
},
["Pterrordattilo"] = {
243919,
246244,
264306,
264307,
264731,
270258,
305241,
305242,
305243,
},
["Cornofurente"] = {
243944,
},
["Apprendimento Incantesimo"] = {
435312,
},
["Evocazione: Tentacoli Potenziati"] = {
245037,
},
["Incantesimo di Copertura"] = {
296427,
},
["Consumo Essenza"] = {
284891,
},
["Trasmogrificazione di Marcionero"] = {
245755,
},
["Cambiamento Oscuro"] = {
245789,
},
["Carico Munizioni"] = {
246201,
246311,
},
["Terrore di Urok"] = {
246275,
},
["Flame State"] = {
246496,
},
["Barca di Randall"] = {
247435,
},
["Posizionamento Incenso"] = {
247502,
},
["Ferro"] = {
261664,
},
["Boost 2.0 - Immune Damage - Cast Visual"] = {
248570,
},
["Stato d'Ombra"] = {
249500,
},
["Uscita Nave"] = {
249568,
},
["Vilstato"] = {
249595,
},
["Visuale Flusso del Vuoto"] = {
250522,
},
["Animazione Sfera"] = {
250716,
255731,
},
["Shadow Pounce Achievement Effect"] = {
250747,
},
["Visuale Globo del Vuoto"] = {
250809,
},
["Fiasca di Flynn"] = {
251027,
},
["Urok's Area Trigger"] = {
251629,
},
["Azzeramento Incantesimo"] = {
251720,
},
["Infusione Alchemica"] = {
252927,
},
["Bombardamento della Legione"] = {
255713,
257364,
},
["Risvegliato"] = {
392453,
},
["Benedizione del Virtuoso"] = {
254210,
},
["Ju'ngo Area Trigger"] = {
254357,
},
["Sfogo d'Oscurità"] = {
474519,
},
["Liberazione T'paartos"] = {
254817,
},
["Torrente Fulminante"] = {
444057,
},
["Esplosione Destriero delle Sabbie"] = {
255698,
},
["_JKL - Favorites Auto Add Test"] = {
256602,
},
["Infusione d'Azerite"] = {
275806,
275812,
275819,
},
["Sollevazione Terrestre"] = {
273615,
},
["Teletrasporto: Atal'dazar"] = {
257700,
},
["Teletrasporto: Covo della Libertà"] = {
257701,
},
["Scioglimento"] = {
419326,
},
["Canalizzazione Strega"] = {
266050,
},
["Teletrasporto: Portale del Pozzo Solare"] = {
257999,
},
["Sbarramento di Luce"] = {
312633,
},
["Furia di Talanji"] = {
258066,
},
["Generic - Demon Creator Full Heal"] = {
258193,
},
["Kill Credit (DNT)"] = {
289210,
289938,
320090,
361456,
386217,
399737,
406114,
},
["Teletrasporto: Scena Finale"] = {
258348,
},
["Pezzi di Armature"] = {
261713,
},
["Ricordo"] = {
434318,
442980,
443034,
443060,
1304189,
},
["Trappola delle Fogne"] = {
258639,
},
["Jeremy's Test Spell"] = {
258688,
},
["Pallottola Assassina"] = {
259162,
},
["REUSEME"] = {
372867,
372889,
},
["Marciume Sconfinato"] = {
273056,
},
["Completamente Sazio"] = {
259953,
},
["Potenziamento d'Azerite"] = {
275765,
295050,
296706,
302866,
},
["Distruzione Larva"] = {
260418,
},
["Scala 130%"] = {
260742,
},
["Squadra Gob, Attacco!"] = {
261223,
},
["Legna"] = {
261665,
},
["Carica del Silitide"] = {
261959,
},
["Esca in Acqua"] = {
262003,
},
["Rumore Sgancio Forniture Aeree"] = {
262457,
},
["Pergamena Sospesa"] = {
263241,
},
["Impatto Sputafuoco"] = {
263403,
},
["Avatar del Deserto"] = {
263633,
263851,
},
["Apparizione Spazzatura"] = {
263753,
},
["Spezzaselce"] = {
263897,
},
["Evocazione: Boscaiolo Immobilizzato"] = {
263955,
},
["Piazzamento Distrazione"] = {
264310,
},
["Riconoscimento Fuoco Fatuo"] = {
264366,
},
["Colpo di Guscio"] = {
363729,
},
["Incantesimo d'Attacco"] = {
264429,
},
["Cleanup Enraging Vapors"] = {
264873,
},
["Creazione Pozione"] = {
265060,
265064,
},
["Successo"] = {
383655,
},
["Summon Shredder Reset Cooldown"] = {
265188,
},
["Mod Scale 115%"] = {
265731,
},
["Evocazione: Pezzo di Metallo"] = {
266078,
},
["Assorbimento Azerite"] = {
278126,
284976,
284978,
},
["Statua Rovesciata"] = {
266987,
},
["Raccolta Pergamena"] = {
403407,
},
["Ira di Vorrik"] = {
267349,
},
["Morte del Fungomante"] = {
267654,
},
["Epurazione Purificante"] = {
269057,
},
["Cleanup Water Bucket"] = {
268390,
},
["Torrente Turbinante"] = {
268768,
},
["Volo: Altare del Marciume"] = {
269323,
},
["Percentuale Salute di Dazar"] = {
269563,
},
["Detonazione d'Azerite"] = {
283405,
},
["Ondata di Sangue"] = {
462268,
},
["Gambo di Stelo Marino"] = {
270011,
},
["Evocazione: Abominio"] = {
344954,
344958,
344976,
344977,
344978,
344979,
344981,
344982,
344983,
344985,
344989,
346840,
347165,
347211,
347212,
},
["Utilizzo Carro"] = {
270229,
},
["Missile Spiritico"] = {
270476,
},
["Apparizione Spirito Troll Amichevole"] = {
270691,
},
["Morso di Akunda Caricato"] = {
270885,
},
["Mythic Summon Adds"] = {
271099,
},
["Breaking Sea Mine Chains"] = {
271535,
},
["Cassa"] = {
417624,
418005,
418006,
418007,
418259,
418309,
418312,
418320,
418321,
418323,
418324,
418325,
418326,
418327,
418367,
418381,
418383,
418384,
418385,
418386,
418387,
418388,
418389,
418390,
420623,
420626,
420760,
420761,
421191,
421192,
423150,
423152,
423213,
423214,
423217,
423220,
423985,
423986,
424078,
424079,
424270,
424271,
424278,
424280,
428383,
428384,
},
["Azione 4"] = {
271825,
},
["Azione 5"] = {
271826,
},
["Mod Scale -23%"] = {
272359,
},
["Assalto dall'Alto"] = {
403787,
},
["Picked Up Sharkbait's Dish"] = {
272722,
},
["Picked Up Sharkbait's Food"] = {
272725,
},
["Sfida di Jani Fallita"] = {
273156,
},
["Distorsione del Coltello"] = {
285436,
},
["Nom to Nom Bump"] = {
274078,
},
["Sabbie Mutevoli"] = {
274234,
},
["Frenesia Selvaggia"] = {
274240,
},
["Utilizzo Razzo"] = {
286860,
},
["Toc"] = {
274431,
},
["Protocollo di Disattivazione a Distanza"] = {
274616,
},
["Raccolta Argento della Tempesta Non Benedetto"] = {
274691,
},
["Offerta del Vuoto"] = {
275213,
},
["Creazione Teschio"] = {
276065,
334787,
},
["Mucchio di Neve"] = {
401541,
},
["Env"] = {
276245,
},
["Ride Vehicle"] = {
276783,
276788,
276789,
276796,
276799,
276801,
286660,
},
["Sforzo"] = {
277034,
},
["Rimozione Sforzo"] = {
277268,
},
["Manto dell'Arcanista"] = {
277748,
},
["On the Eve - Kill Credit"] = {
278870,
281118,
},
["Primo Frammento Trovato"] = {
279021,
},
["Secondo Frammento Trovato"] = {
279022,
},
["Terzo Frammento Trovato"] = {
279023,
},
["Quarto Frammento Trovato"] = {
279024,
},
["Flagello di Zem'lan"] = {
279237,
},
["Campione dei Vulpera"] = {
279238,
},
["Cavalcadune"] = {
279239,
279240,
279241,
279242,
},
["Storie dei Loa"] = {
279257,
},
["Giro di Bar dei Bassifondi"] = {
279258,
},
["[DNT] Kill Credit"] = {
324477,
324478,
324481,
328646,
328648,
328653,
328962,
359505,
444513,
447011,
1213844,
1217264,
1246101,
1247299,
1254087,
1258079,
1258897,
1286023,
1286647,
1291096,
1314386,
},
["[DNT] Cancel Aura"] = {
308093,
453891,
453907,
1290663,
1291829,
1325498,
1325752,
},
["Backup Spell [DNT]"] = {
396942,
397028,
397029,
},
["Potenziamento Cuore di Azeroth"] = {
279991,
280026,
280029,
284183,
},
["Firelands Lava Visual DNT"] = {
280090,
},
["Aumento Livello Oggetto del Cuore di Azeroth"] = {
295717,
},
["Tracciamento Bandiera"] = {
1260255,
},
["Lil' Siege Tower Attack (DNT)"] = {
281220,
},
["Lil' War Machine Attack (DNT)"] = {
281232,
},
["[DNT] Send Event"] = {
432360,
432456,
432553,
1242888,
},
["Fail Quest \"Cities in Dust\" [DNT]"] = {
281701,
},
["Minnow Vac - Spawn Fish"] = {
281948,
},
["Esca delle Cento Profondità"] = {
281953,
},
["Erics Test"] = {
282000,
},
["Pietra del Vuoto"] = {
283669,
},
["Tridente dell'Oceano Profondo"] = {
283088,
},
["Rimozione Bombe Fumogene"] = {
282335,
},
["Idea!"] = {
282591,
},
["REUSE ME (DNT)"] = {
282541,
},
["Reliquia dell'Oceano"] = {
282698,
282712,
282714,
},
["Animazione Detriti"] = {
282767,
},
["Our War Continues Kill Credit"] = {
282948,
},
["Consegna Lettera"] = {
282950,
},
["Testa di Tridente"] = {
284416,
},
["Impugnatura di Tridente"] = {
284417,
},
["Detonazione d'Azerite Direzionale"] = {
283224,
},
["Rimozione Mantenimento Evocazioni"] = {
283605,
},
["Xal'atath, Lama dell'Impero Nero"] = {
284289,
},
["Parole di Akunda"] = {
289052,
289054,
289104,
289106,
289107,
289108,
289109,
289110,
289111,
289112,
289113,
289114,
289115,
289116,
289117,
289118,
289119,
289120,
289121,
289122,
289123,
289124,
289126,
},
["Sputadardi"] = {
292692,
297952,
},
["Barricata Solare"] = {
284547,
},
["Fiamme di Al'ar"] = {
284638,
284640,
},
["Update Phases"] = {
368681,
},
["Evocazione: Al'ar"] = {
284648,
},
["Getti degli Sfiati"] = {
1216286,
1216397,
},
["Initial talk at Rastakhan's body (DNT)"] = {
285563,
},
["Piazzamento Xal'atath"] = {
285862,
},
["Apparizione Squadra d'Assalto a Tribordo"] = {
286470,
},
["Spiriti Armoniosi"] = {
286488,
},
["Lancio Bombardiere"] = {
286863,
},
["Utilizzo Bombardiere di Pozzik"] = {
286926,
},
["Teletrasporto: Velivolo"] = {
286952,
},
["Pilota Automatico"] = {
286964,
313079,
},
["Out of Bounds! (Teleport)"] = {
286966,
},
["Out of Bounds (Warning)"] = {
286968,
},
["Out of Bounds! (Periodic - Warning)"] = {
286969,
344602,
344631,
344649,
},
["Cancel: On Autopilot"] = {
286972,
},
["Pozzik's Bomber Visuals"] = {
287002,
},
["Cancel: Ready To Fight"] = {
287011,
},
["Gyrocopter Pilot - Male 01"] = {
287035,
305608,
},
["Utilizzo Grong"] = {
287061,
287393,
287394,
287395,
287396,
287397,
},
["Esplosione Gas del Morbo"] = {
287236,
},
["Tiki Army - Ride Aura (Ritual)"] = {
287326,
},
["Doomsoul - Ride Aura"] = {
288446,
},
["Doomsoul Visuals"] = {
288480,
},
["Doomsoul Visuals (Ritual)"] = {
288489,
},
["Trucco del Teletrasporto di Rastakhan"] = {
288820,
},
["Trucco del Teletrasporto del Prelato"] = {
288833,
},
["Trucco del Teletrasporto del Cacciatore di Teste"] = {
288834,
},
["Trucco del Teletrasporto dello Spezzassedio"] = {
288837,
},
["Trucco del Teletrasporto di Bwonsamdi"] = {
288838,
},
["Xal'atath Risvegliata"] = {
289161,
},
["Blocco della Luce"] = {
289747,
},
["Protocollo di Protezione"] = {
289817,
},
["Rapidità di Tiro!"] = {
289845,
},
["Turbato"] = {
460927,
},
["Riserva di Gnomeregan"] = {
290039,
},
["Abandon Quest (No Teleport)"] = {
290153,
},
["Disturbatore Guerrabot"] = {
290465,
},
["Evocazioni del Santuario Antico"] = {
290503,
},
["Granulo Antico del Potere"] = {
290518,
},
["Fulminatore 5000"] = {
290592,
290628,
296296,
},
["Fulminatore Instabile"] = {
290651,
293083,
},
["Ricaricabot"] = {
290600,
291809,
},
["Tutorial - Camera (DNT)"] = {
290800,
},
["Tutorial - Turn In Quest  (DNT)"] = {
290804,
},
["Tutorial - Minimap (DNT)"] = {
290805,
},
["Tutorial - Select an Enemy (DNT)"] = {
290806,
},
["Tutorial - Attack an Enemy (DNT)"] = {
290807,
},
["Applica 1 Parti < 10"] = {
290877,
},
["Applica 10 Parti (Apparizione)"] = {
290893,
},
["Applica 10 Parti (Rifornitura)"] = {
290894,
},
["[DNT] Cancel Vehicle"] = {
422607,
},
["Armata"] = {
291154,
453441,
1294843,
},
["Creazione 3 Pezzi di Ricambio"] = {
291195,
},
["Fornitura Incudine"] = {
291312,
},
["Mucchio d'Oro"] = {
1227528,
},
["Class Bombastic Move (DNT)"] = {
292157,
292160,
292161,
292163,
292165,
292168,
},
["Reazione all'Attivazione della Console"] = {
292265,
},
["Supercollisore"] = {
292366,
297944,
},
["Destroy Items (DNT)"] = {
292656,
},
["Formazione"] = {
436997,
},
["Consegna Speciale di Ricket"] = {
293066,
293069,
466453,
},
["Sanità Mentale Perduta"] = {
292681,
},
["Ripulitura Migrazione"] = {
292812,
},
["Strizzatura"] = {
317175,
},
["[DNT] Flag Tracking Quest"] = {
367037,
406027,
},
["Consegna Pelli al Giocatore"] = {
293049,
},
["Racetrack: Console 1 - Ride Aura"] = {
293122,
},
["Racetrack: Vehicle - Ride Aura"] = {
293163,
},
["Racetrack: Console 2 - Ride Aura"] = {
293337,
},
["Racetrack: Console 3 - Ride Aura"] = {
293338,
},
["Racetrack: Console 4 - Ride Aura"] = {
293340,
},
["Racetrack: Console 5 - Ride Aura"] = {
293341,
},
["Racetrack: Console 6 - Ride Aura"] = {
293342,
},
["Racetrack: Console 7 - Ride Aura"] = {
293343,
},
["Racetrack: Console 8 - Ride Aura"] = {
293344,
},
["Mina della Rovina"] = {
293867,
},
["Lamazooka"] = {
294108,
},
["Fuoriuscita di Pittura"] = {
294205,
295370,
},
["Controllo Scarico Batteria"] = {
294233,
},
["Attivazione Torre di Sicurezza"] = {
294235,
},
["Alleati Richiamati"] = {
294851,
},
["In Fuga"] = {
294974,
},
["Blocco della Fuga"] = {
294975,
},
["Fine del Crogiolo"] = {
294997,
},
["Ripetitore di Trasporto dell'Abolitore"] = {
295207,
},
["Lancio Spazzatura"] = {
324150,
},
["Dolore Immaginario"] = {
295527,
},
["Scala -20%"] = {
295566,
},
["Debug Chests"] = {
295631,
},
["Impulso Oscuro"] = {
437476,
},
["Totem della Purificazione"] = {
296265,
},
["Utilizzo Intrufolacieli degli Svalvolatori"] = {
296463,
},
["Crescita Corallina"] = {
299689,
},
["Dislocazione Temporale"] = {
296644,
},
["Sistema di Difesa Bobina Elettromagnetica"] = {
296731,
},
["Invocazione: Niuzao"] = {
296818,
},
["Altrove"] = {
297011,
},
["Creazione Schemi del Nucleo Energetico"] = {
297068,
},
["Detonazione del Tuono"] = {
297457,
},
["Fiamme Intense"] = {
297539,
},
["Cast Ice [DNT]"] = {
297583,
},
["Annullamento Mantenimento Evocazioni"] = {
298091,
},
["Incursione Senza Talenti"] = {
298243,
},
["Guida di Simmetria"] = {
298248,
},
["Pittura a Spruzzo - Arancione"] = {
298469,
},
["Pittura a Spruzzo - Blu"] = {
298471,
},
["Impatto Lancio Spazzatura"] = {
298483,
},
["Distruzione Catapulta"] = {
298501,
},
["Giocattoli Rissaioli"] = {
299209,
},
["Cosmetic - Void Conduit Influence"] = {
299244,
},
["Coccodrillo"] = {
299618,
},
["Nefarian"] = {
299660,
},
["Danza Ondeggiante"] = {
299826,
},
["Grosso Spruzzo"] = {
458166,
},
["[DNT] Credit - Objective Complete"] = {
315449,
},
["Origliare"] = {
299908,
},
["Vescica Piena d'Aria"] = {
299997,
},
["Candelabro"] = {
300093,
},
["Flusso d'Animum"] = {
300112,
},
["Segui Percorso Trasporto"] = {
300246,
301203,
},
["[DNT] Remove Item"] = {
381600,
381895,
381941,
382462,
},
["Potenziamento Mantello"] = {
301500,
301579,
301589,
301600,
301601,
301602,
301603,
301604,
301605,
301606,
301608,
301609,
301610,
301613,
319707,
},
["Porte del Clone"] = {
301595,
},
["Immagine di Azshara"] = {
301597,
},
["Jake Test Interactible Conditions"] = {
301631,
},
["Scala 120%"] = {
301651,
},
["Seen Horde (DNT)"] = {
301707,
},
["Cosmetic Fire (Structure)"] = {
301908,
},
["Sputo di Moneta"] = {
302038,
302039,
},
["[DNT] Teleport"] = {
311095,
433558,
1225740,
1225811,
1227094,
1227433,
1246474,
1247373,
1250422,
1258119,
1259271,
1260727,
1262039,
1265365,
1265368,
1270578,
1278024,
1278031,
1278032,
1294893,
1294907,
},
["Utilizzo OOX-Bombardiere/Corsa MG"] = {
302217,
},
["Sguardo del Vuoto"] = {
302419,
},
["Animazione"] = {
317355,
},
["Anti-Gravity Backpack Ride [DNT]"] = {
302764,
},
["jkwon speel t1a"] = {
303099,
},
["jktes2a jkwon"] = {
303100,
},
["jkwon test3aa"] = {
303101,
},
["jkwontest4aa"] = {
303102,
},
["jkwon test 5a"] = {
303106,
},
["Soppressione Aerea"] = {
303151,
},
["Scoppio!"] = {
303327,
},
["Equipaggiamento Armi d'Azerite Instabili"] = {
303464,
},
["Griglia di Junkmatt"] = {
303785,
},
["Kate's Dummy Spell [DNT]"] = {
303514,
},
["[DNT] Stealth Gauntlet Clean Up"] = {
303528,
},
["Flag Tracking Quest [DNT]"] = {
396944,
397059,
},
["Incubazione Zoatroide"] = {
303965,
},
["Incubazione da Incubo"] = {
303966,
},
["Ping [DNT]"] = {
1238022,
},
["Scambio Bottino"] = {
304596,
304597,
304598,
},
["Evocazione: Drago Carnivoro"] = {
361078,
},
["Teleport [DNT]"] = {
332558,
389613,
397556,
397557,
397558,
397562,
397563,
397564,
439845,
440318,
440321,
451540,
1226778,
},
["Copia"] = {
337615,
},
["Teletrasporto Sicuro alla Barca"] = {
305310,
},
["Predica dell'Accusatore"] = {
305987,
},
["Ritorno alla Porta"] = {
306170,
306182,
},
["[DNT] Start Conversation"] = {
422647,
},
["Doug Test - Enter Jailers Tower At Level X"] = {
306543,
},
["Creazione Martello"] = {
306762,
},
["Collettore d'Animum"] = {
306882,
},
["Torre del Carceriere: Teletrasporto al Livello 5"] = {
307184,
},
["Torre del Carceriere: Teletrasporto al Livello 10"] = {
307188,
},
["Torre del Carceriere: Teletrasporto al Livello 15"] = {
307190,
},
["Torre del Carceriere: Teletrasporto al Livello 20"] = {
307191,
},
["Stonehead Pickup + Throw Outside"] = {
307296,
},
["Stonehead Pickup + Throw Inside"] = {
307323,
307346,
},
["Stonehead Pickup + Hold"] = {
307325,
},
["Dragaggio"] = {
324216,
},
["Corno dell'Allarme"] = {
307912,
},
["Frammento dell'Arconte - Apparizione Nemici"] = {
307929,
},
["Kill Credit: Fronds"] = {
307935,
},
["Kill Credit: Gravel"] = {
307938,
},
["Kill Credit: Shroom"] = {
307939,
},
["Kill Credit: Root"] = {
307940,
},
["Kill Credit: Thorn"] = {
307941,
},
["Riformazione Ossa"] = {
308057,
},
["Trasporto Teiera"] = {
308049,
},
["Distruzione Funghi"] = {
308126,
},
["Teletrasporto: Necropoli"] = {
315789,
},
["Brandello della Pazzia"] = {
308675,
},
["Attivazione Ancora dell'Anima"] = {
308714,
308740,
},
["Sforzo Mostruoso"] = {
327000,
},
["Assalti Decerebrati"] = {
326999,
},
["[DNT]"] = {
462788,
463520,
463522,
1227720,
1227722,
1271334,
},
["Rimozione Furtività"] = {
309972,
},
["A Caccia dell'Inquisitore Sorin"] = {
310240,
},
["Maintain Summon Temel: Inquisitor 1 [DNT]"] = {
310244,
},
["A Caccia dell'Inquisitore Petre"] = {
310256,
},
["Maintain Summon Temel: Inquisitor 2 [DNT]"] = {
310257,
},
["A Caccia dell'Inquisitrice Otilia"] = {
310261,
},
["Maintain Summon Temel: Inquisitor 3 [DNT]"] = {
310262,
},
["A Caccia dell'Inquisitore Traian"] = {
310266,
},
["Maintain Summon Temel: Inquisitor 4 [DNT]"] = {
310267,
},
["A Caccia del Gran Inquisitore Gabi"] = {
310272,
},
["Maintain Summon Temel: Inquisitor 5 [DNT]"] = {
310273,
},
["A Caccia della Gran Inquisitrice Radu"] = {
310278,
},
["Maintain Summon Temel: Inquisitor 6 [DNT]"] = {
310279,
},
["A Caccia della Gran Inquisitrice Magda"] = {
310283,
},
["Maintain Summon Temel: Inquisitor 7 [DNT]"] = {
310284,
},
["A Caccia del Gran Inquisitore Dacian"] = {
310290,
},
["Maintain Summon Temel: Inquisitor 8 [DNT]"] = {
310291,
},
["A Caccia del Supremo Inquisitore Nicu"] = {
310295,
},
["Maintain Summon Temel: Inquisitor 9 [DNT]"] = {
310297,
},
["A Caccia della Suprema Inquisitrice Aurica"] = {
310303,
},
["Maintain Summon Temel: Inquisitor 10 [DNT]"] = {
310304,
},
["Abomination - Choose"] = {
310429,
},
["Trappola 4N1M4"] = {
343987,
},
["Cosmetic - Ardenweald Druid State [DNT]"] = {
310590,
},
["Pavimento Tossico"] = {
310619,
},
["Cancel: Soul Ward [DNT]"] = {
310625,
},
["Summon Abomination - Visual"] = {
310707,
},
["Carry Me Away [DNT]"] = {
310716,
},
["Visualizzazione Ricordo"] = {
315330,
},
["Vomitus"] = {
310979,
},
["[DNT] Unused"] = {
321983,
375702,
},
["Spolverata d'Animum"] = {
313090,
},
["Evocazione: Fantasmi"] = {
311515,
},
["Twigin's Ride Aura"] = {
311795,
},
["Cancel Take City"] = {
312115,
},
["Cosmetic - Possessed Fae State"] = {
312156,
320814,
},
["Cancel Aura [DNT]"] = {
454858,
467126,
467871,
468404,
1228191,
1240307,
},
["Paura Casuale"] = {
312207,
},
["Control Location - Reset 1"] = {
312314,
},
["Cosmetic - Wear Blindfold"] = {
312719,
},
["Lancio Poltiglia"] = {
325946,
},
["[DNT] Eject"] = {
312823,
},
["Trasporto Tomi Proibiti"] = {
312993,
},
["Rilascio Tomi Proibiti"] = {
312997,
},
["Ping Self - At Library [DNT]"] = {
313005,
},
["Crisalide Schiusa Posizionata"] = {
313013,
},
["Testimone"] = {
313043,
},
["Trasporto Recipiente d'Animum"] = {
340656,
},
["Fiamme della Fauce"] = {
313296,
},
["Drone con Mina dei Goblin"] = {
313467,
},
["Scopo della Pietrafauce Scoperto"] = {
314146,
314362,
321824,
},
["Trasformazione dell'Ogre"] = {
313583,
},
["Ogre Transformation (DNT)"] = {
313598,
},
["Abomination - Visual"] = {
313735,
},
["[DNT] Dummy"] = {
398407,
464205,
464522,
464574,
464576,
464577,
464910,
},
["[DNT] Credit - Rare Kill"] = {
313776,
313785,
},
["[DNT] Credit - Elite Kill"] = {
313777,
},
["Posizionamento Pietrafauce"] = {
314004,
},
["Mascherato"] = {
314025,
},
["Trasferimento dell'Animum"] = {
324418,
},
["Rituale Necrotico"] = {
314144,
316979,
325406,
325408,
326249,
},
["\"Try Not to Explode\" Abandoned"] = {
314178,
},
["[DNT] Hold Mawstone"] = {
314210,
},
["Cancel all \"Try Not to Explode\" Mechanics"] = {
314354,
},
["Guida di Draka"] = {
314465,
314641,
},
["Enter Dungeon (DNT)"] = {
314521,
},
["Condanna di Kael'thas"] = {
314613,
314637,
},
["[DNT] Credit - 10% Defended"] = {
314674,
},
["Cosmetic - Drust Spectral Form"] = {
314761,
},
["Crisalide del Sognatore Vincolata"] = {
315016,
},
["Forma della Visione"] = {
315052,
315053,
315110,
456478,
},
["Ingresso Fine del Sogno"] = {
315155,
},
["Difese della Biblioteca"] = {
315166,
},
["Abbandono Fine del Sogno"] = {
315160,
},
["Crescita Ossea"] = {
323055,
},
["Attacco al Tempio"] = {
315345,
},
["Ping Ysera"] = {
315348,
},
["Fine della Fine del Sogno"] = {
315422,
},
["Incantesimo del Trasporto"] = {
320466,
},
["Ride Gargoyle [DNT]"] = {
315771,
315798,
315799,
315800,
315812,
315813,
362602,
366774,
},
["Cancel Shift Phase and Despawn [DNT]"] = {
315856,
343914,
},
["Cancel Shift Phase [DNT]"] = {
315896,
331352,
},
["Mossa di Emeni"] = {
316033,
},
["Maledetto!"] = {
1308503,
},
["Rimozione Ombratetra"] = {
316251,
},
["Test [DNT]"] = {
332441,
341806,
},
["ReviveCredit [DNT]"] = {
316673,
},
["Cosmetic - Ritual Component"] = {
316912,
},
["Assorbimento Necrotico"] = {
317017,
},
["Ingresso Battaglia per Tirna Glayn"] = {
317071,
},
["[DNT] Corruiption Effect Debug"] = {
317267,
317441,
317446,
317447,
317448,
317449,
317451,
317452,
317454,
317455,
317456,
317457,
317461,
317462,
317463,
317469,
317471,
317472,
317476,
317477,
317479,
317482,
},
["Trascinamento Mefil"] = {
320178,
},
["Doug Test - Cackle"] = {
317438,
},
["Cosmetic - Slime Lab"] = {
317574,
},
["Cosmetic - Ardenweald Kate tests Stuff Spell [DNT]"] = {
317632,
},
["Cosmetic - Bastion Hostile Memory State"] = {
317804,
},
["[DNT] Credit - Elite Objective Complete"] = {
317832,
},
["Cosmetic - Bastion Friendly Memory State"] = {
317987,
},
["Ingresso nella fascia di totalità"] = {
318008,
},
["Trasporto Cuore"] = {
318066,
},
["Lancio Cuore"] = {
318084,
},
["Maintain Summon Temel [DNT]"] = {
318089,
},
["[DNT] Summon Parts"] = {
318106,
},
["Cosmetic - Moonbeam State"] = {
318144,
},
["Cosmetic - Frozen Memory State"] = {
318150,
},
["Cosmetic - Night Warrior State"] = {
318183,
},
["Evocazione: Elementale della Cenere"] = {
319419,
},
["Potere Purificante"] = {
318465,
},
["[DNT] Corruption Effect Debug"] = {
318500,
318501,
318502,
318503,
318504,
318505,
318506,
318507,
318508,
318509,
318510,
318511,
318512,
318513,
318514,
318515,
318516,
318517,
318518,
318519,
318520,
318521,
318522,
318523,
318524,
318526,
318527,
318528,
318529,
318530,
318531,
},
["Catch Renny: Ardenweald Credit"] = {
318805,
},
["Catch Renny: Bastion Credit"] = {
318806,
},
["Catch Renny: Maldraxxus Credit"] = {
318874,
},
["Fist of Krengaath Unlurk FX"] = {
319148,
},
["Summon Ash Elemental Add Unlurk FX"] = {
319272,
},
["Summon Ash Elemental Broadcast Local Push Data"] = {
319307,
},
["Impollinazione Scintillante"] = {
319308,
},
["Kill Credit: End of the Road"] = {
319312,
},
["Cosmetic - Slime Cauldron"] = {
319502,
},
["Scuoiatura Attenta"] = {
322727,
},
["[DNT] Reuse Me [MTMM]"] = {
319515,
},
["Teleport to Ledge [DNT]"] = {
356135,
},
["[DNT] Cancel Conversation"] = {
319759,
319768,
426100,
435099,
435346,
435530,
435562,
436301,
1308969,
},
["Grashaal Ride [DNT]"] = {
319948,
},
["Teleport to Balcony [DNT]"] = {
319950,
},
["Raccolta Chiave"] = {
355288,
355290,
355293,
},
["Rimozione Macerie"] = {
320426,
},
["Traccia Luminosa"] = {
320427,
},
["Slime Siphon - Spawn Nodules"] = {
320633,
},
["Portal Down Visual"] = {
320684,
},
["Xav"] = {
320695,
},
["[DNT] Relocation"] = {
320977,
},
["Bolas a Bomba"] = {
330555,
},
["Rimpinzamento"] = {
321402,
},
["Apprendimento Volo"] = {
321839,
},
["Fumo Accecante"] = {
321986,
},
["Teiera di Tubbins"] = {
322057,
},
["Giustizia di Mograine"] = {
322704,
322705,
},
["Varco di Zolramus"] = {
334907,
},
["Inseguimento della Serenità"] = {
322989,
},
["Perso nei Pensieri"] = {
323004,
},
["Discussione sui Gusti del Tè"] = {
323005,
},
["Piacere dell'Aroma"] = {
323007,
},
["Luce della Benedizione"] = {
323070,
},
["Giudizio: Orgoglio"] = {
323170,
},
["Right Answer [DNT]"] = {
323172,
},
["Giudizio: Offesa"] = {
323179,
},
["Giudizio: Codardia"] = {
323181,
},
["Giudizio: Avidità"] = {
323183,
},
["Giudizio: Ipocrisia"] = {
323185,
},
["Cancel: Accused Aura [DNT]"] = {
323196,
},
["Jake Test Spell [DNT]"] = {
323460,
},
["Battaglia di Cibo!"] = {
323562,
323574,
},
["Scelta Personaggio 1"] = {
323754,
},
["Recupero Arma"] = {
323956,
},
["Cosmetic - Cursed Ardenweald Druid State"] = {
324042,
},
["Tinta"] = {
324084,
353614,
},
["Alla Tua Salute"] = {
324126,
},
["Kill Credit [DNT]"] = {
324320,
372928,
372984,
373066,
378265,
382202,
382208,
382209,
382653,
382655,
383053,
383054,
383056,
386261,
399068,
399083,
},
["Storia di Sibilla Perduta"] = {
324554,
},
["Teleport to Mad Duke's Parlor [DNT]"] = {
324558,
},
["Storia di Teotar"] = {
324573,
},
["Storia di Vulca"] = {
324576,
},
["Storia di Gubbins e Tubbins"] = {
324582,
347809,
},
["Carica Impetuosa"] = {
324913,
},
["Crogiolo delle Anime"] = {
325487,
},
["Send Gossip Event"] = {
325864,
326300,
336505,
},
["Velenizie"] = {
325977,
},
["[DNT] Create Conversation"] = {
1296482,
},
["Cancel Curse [DNT]"] = {
326116,
},
["Inizio Missione 4"] = {
326250,
},
["[DNT] Quest Complete"] = {
1239296,
1239298,
1239299,
1239301,
1248018,
},
["[DNT] Credit: Mawforged Lock Opened"] = {
326604,
},
["Runecarver Backstory Converstation (DNT)"] = {
327074,
},
["Fronte Gelido"] = {
413292,
1316445,
1316446,
1316447,
},
["[DNT] Cauldron Escort"] = {
328597,
},
["Baccaluna Seguita"] = {
327560,
},
["[DNT] Conversation"] = {
472942,
473835,
473879,
473888,
473894,
473905,
1239381,
1240096,
1241605,
1286152,
1287007,
},
["[DNT] Teleport to Safe Loc"] = {
328052,
337273,
337279,
465544,
465691,
465797,
},
["Lama Runica Finita"] = {
328115,
},
["Trigger Portal Cosmetics A"] = {
328237,
},
["Torrente d'Anima"] = {
328323,
328377,
328378,
},
["Forgiatura Lama Runica"] = {
328427,
},
["Discussione Brillante"] = {
328522,
},
["[DNT] Kill Credit: Teleport to Second Floor"] = {
328638,
},
["AI Cast: Drink Tea [JDA]"] = {
328746,
},
["[DNT] Nightmare Mist"] = {
328855,
},
["Trigger Portal Cosmetics B"] = {
328989,
},
["Cancel Gather Shadows"] = {
328999,
},
["Cancel Distance Check Aura"] = {
329070,
},
["[DNT] Play Conversation"] = {
429209,
429210,
429212,
429213,
429218,
1239341,
1247300,
1247369,
1262046,
},
["Set da Tè di Teotar"] = {
329473,
},
["Possesso Vassoio da Tè di Teotar"] = {
329474,
},
["Tazza da Brindisi di Teotar"] = {
329568,
},
["Trigger Portal Cosmetics C"] = {
329828,
},
["[DNT] Test"] = {
449362,
},
["Teletrasporto: Selvarden"] = {
370341,
},
["Drain Nightseed (DNT)"] = {
330450,
},
["Drust Magic Leak (DNT)"] = {
330460,
},
["Holding Animacone, 1 (DNT)"] = {
330583,
},
["Holding Animacone, 2 (DNT)"] = {
330594,
},
["Holding Animacone, 3 (DNT)"] = {
330617,
},
["Regal Mistdancer Cosmetic Hands + Growth"] = {
330754,
},
["Portatore di Semebrado"] = {
330984,
},
["Piccolo Eddie"] = {
331438,
},
["Rimozione Culla Spiritica"] = {
331509,
},
["Blocker Aura: Spell 1 [DNT]"] = {
331693,
},
["Blocker Aura: Spell 2 [DNT]"] = {
331694,
},
["Blocker Aura: Spell 3 [DNT]"] = {
331696,
},
["Primo Giocattolo Trovato"] = {
331857,
},
["Secondo Giocattolo Trovato"] = {
331858,
},
["Terzo Giocattolo Trovato"] = {
331859,
},
["Quarto Giocattolo Trovato"] = {
331860,
},
["Quinto Giocattolo Trovato"] = {
331861,
},
["Sesto Giocattolo Trovato"] = {
331862,
},
["Lunarlight Bud - Flag Quest"] = {
331875,
331876,
331877,
331878,
331879,
331880,
331881,
331882,
331883,
331884,
331885,
331886,
331887,
331888,
331889,
331890,
331891,
331892,
331893,
331894,
331896,
331897,
331898,
331899,
331900,
338283,
338284,
338285,
338286,
338287,
},
["DNT WIP"] = {
331973,
},
["Cancel: Everything"] = {
332221,
},
["Possession (DNT)"] = {
332285,
},
["[DNT] Speed Boost"] = {
421752,
425145,
},
["[DNT] Teleport Maw"] = {
332405,
},
["Ali di Baccaluna"] = {
332434,
},
["Patrol: Proc [DNT]"] = {
332565,
},
["Furia del Mietitore"] = {
332891,
},
["Cosmetic - Slime Party Hat and Cake"] = {
333140,
},
["Cosmetic - Necromancer Party Hat"] = {
333151,
},
["Ride Random Dancer Vehicle [DNT]"] = {
333245,
},
["Activate Stage Element [DNT]"] = {
333310,
},
["Teleport: Iven Vehicle [DNT]"] = {
333409,
},
["Esercizio di Danza"] = {
333410,
},
["Bump Random Dancer [DNT]"] = {
333539,
},
["Tentacoli dell'Incubo"] = {
333608,
},
["Water Sphere (Large) [DNT]"] = {
333655,
},
["TEST - Optional Reagent Messaging (DNT)"] = {
333656,
},
["Teleport: Gorm Vehicle [DNT]"] = {
333705,
},
["Burrowing [DNT]"] = {
333752,
},
["Ping Self - In Water [DNT]"] = {
333954,
},
["Teleport: Cleaner Vehicle [DNT]"] = {
333971,
},
["Trasporto Gormino"] = {
333992,
},
["Ping Self - In Crate [DNT]"] = {
333995,
},
["Ondata d'Oscurità"] = {
334187,
},
["Conversation [DNT]"] = {
470150,
470151,
470180,
470191,
1266186,
},
["_JKL - Favorite Auto Test"] = {
334543,
},
["Trappola di Ta'saran"] = {
334588,
},
["Scrigno Elusivo dei Silfidi"] = {
334627,
},
["Cosmetic - Drust Soul Shade"] = {
334958,
},
["Start Covenant Choice Convo"] = {
335029,
},
["Creazione Zaino"] = {
335131,
},
["Valuta"] = {
336113,
1251296,
1251591,
1254073,
},
["Teiera Fortunata di Tubbins"] = {
336325,
},
["[DNT] Dummy Ping"] = {
450814,
},
["Teiera Formale"] = {
336676,
336689,
},
["Choose Teapot [DNT]"] = {
336686,
},
["Generic Ping to Self"] = {
336798,
},
["Esposto al Pericolo"] = {
344742,
},
["On Spawn, Ardenweald Soul Shader [DNT]"] = {
338310,
},
["Materiali di Lavoro Depredati"] = {
338675,
},
["Pozza di Fango"] = {
338870,
},
["Recitazione"] = {
338915,
},
["Test - Set Kyrian"] = {
339431,
},
["Test - Set None"] = {
339432,
},
["Test - Set Necrolord"] = {
339433,
},
["Test - Set Night Fae"] = {
339434,
},
["On Spawn, Revendreth Soul Shader [DNT]"] = {
339915,
},
["Esuberanza Fungina"] = {
340178,
},
["Cancel anchoring rune barrier [dnt]"] = {
340298,
},
["Transizione di Fase di Xy'mox"] = {
340558,
},
["Kael'thas Dummy Data"] = {
341241,
},
["[DNT] Otherside Broker Boss Achievement Visuals"] = {
341281,
},
["Pronto al Lancio"] = {
341464,
},
["Lancio in Alto!"] = {
341465,
},
["Lancio in Basso!"] = {
341466,
},
["Lancio a Sinistra!"] = {
341467,
},
["Lancio a Destra!"] = {
341468,
},
["Parasole Incantato"] = {
341469,
},
["Lancio IA"] = {
342225,
342567,
},
["Gratitudine dei Liberati"] = {
342276,
},
["Random Thing Happens (DNT)"] = {
342548,
},
["Cancel Shift Phase only [DNT]"] = {
342551,
},
["Eliminazione di Kaal Parte 0 v2"] = {
342627,
},
["[DNT] Maw Gauntlet Clean Up"] = {
342692,
},
["[DNT] Drop Shard"] = {
342696,
},
["Maldraxxus"] = {
343261,
343262,
343263,
343264,
343265,
343266,
343267,
343268,
343269,
},
["[DNT] - Flavor 10"] = {
343337,
},
["[DNT] Pelagos Ascendant Spell VFX"] = {
343699,
},
["Fuori dai Confini (Avvertimento)"] = {
344601,
344652,
428935,
449230,
},
["Trasporto: Bastione"] = {
344960,
},
["Trasporto: Maldraxxus"] = {
344961,
},
["Trasporto: Selvarden"] = {
344962,
},
["Trasporto: Revendreth"] = {
344963,
},
["Noblesse Oblige"] = {
345199,
},
["Visual Effect [DNT]"] = {
345731,
},
["Effetto Speciale Cavalcatura Mascotte"] = {
346408,
},
["Riparazione Campana"] = {
346730,
346872,
346893,
346895,
346897,
346899,
346901,
346903,
346905,
346907,
},
["Debug (DNT)"] = {
397078,
},
["Repaired: Bell 01 [DNT]"] = {
346749,
},
["Carne di Poltiglia Reattiva"] = {
346989,
},
["Repaired: Bell 02 [DNT]"] = {
347032,
},
["Repaired: Bell 03 [DNT]"] = {
347033,
},
["Repaired: Bell 04 [DNT]"] = {
347034,
},
["Repaired: Bell 05 [DNT]"] = {
347035,
},
["Visuals [DNT]"] = {
347194,
353850,
353893,
353913,
354418,
},
["Evocazione: Stanikos"] = {
347196,
},
["Pugno Ricucito"] = {
347209,
},
["Sylvanas"] = {
353660,
355148,
},
["Rilascio Animali"] = {
347739,
},
["Ping Random Unique Customer"] = {
348001,
},
["[DNT] Send Wave 01"] = {
348297,
},
["[DNT] Send Wave 02"] = {
348298,
},
["[DNT] Note Stacks"] = {
348563,
},
["Construction Finished [DNT]"] = {
348906,
},
["Cancel Entourage [ DNT]"] = {
349253,
},
["Gancio del Fischio del Vento"] = {
349300,
},
["Construction Started [DNT]"] = {
349743,
},
["Foundation Spawned  [DNT]"] = {
349745,
},
["_JKL - test"] = {
349810,
},
["Test Sound - Broker Music Short Activate [DNT]"] = {
349915,
},
["Fine della Battaglia di Selvarden"] = {
349960,
359263,
},
["Abbandono della Battaglia di Selvarden"] = {
349961,
},
["Ingresso nella Battaglia di Selvarden"] = {
349973,
351736,
},
["Cosmetic - Slime Helmet"] = {
350125,
},
["Lealtà di Celestja"] = {
350472,
356066,
356067,
356068,
},
["[DNT] Ceremony Trigger"] = {
350619,
},
["Volo: Rocca Celeste"] = {
350751,
},
["Teletrasporto: Exoramas"] = {
350874,
},
["[DNT] Kill Credit: Incense"] = {
351048,
351784,
},
["[DNT] Kill Credit: Anima"] = {
351049,
},
["[DNT] Kah-Than Delay"] = {
351259,
},
["[DNT] Kill Credit: Offering"] = {
351312,
},
["[DNT] Kill Credit: Journal"] = {
351783,
},
["[DNT] Kill Credit: Search Complete"] = {
351785,
},
["Teleport to Tremaculum Wall [DNT]"] = {
351934,
352298,
352544,
},
["Tubbins al Salvataggio!"] = {
351935,
},
["Telaio dei Destini"] = {
352991,
},
["Carriola del Tè"] = {
352228,
},
["Soulbind Trait [DNT]"] = {
352247,
},
["Missione di Temel"] = {
352299,
},
["Carica a Salto di Aldalil"] = {
352416,
},
["Cresciuto"] = {
352543,
352712,
352713,
352714,
352715,
352716,
352717,
},
["Completo della Melmina"] = {
352870,
},
["[DNT] Kill Credit: Infected"] = {
353222,
},
["Descrizione"] = {
353335,
353337,
353338,
353339,
353341,
353344,
353345,
353346,
353347,
353356,
353357,
353358,
362231,
362233,
362234,
362235,
440513,
},
["Giretto con Chufa"] = {
353796,
},
["Teleport to Crucible of the Damned [DNT]"] = {
353801,
},
["[DNT] Cancel Everything"] = {
354078,
354079,
354089,
375101,
417266,
417283,
419424,
419425,
432312,
434235,
434751,
435543,
437210,
444238,
456920,
1231796,
1248477,
1249267,
1250234,
1250243,
1282854,
},
["AI Cast Horn (DNT)"] = {
354134,
},
["Copertura Incantesimo del Portale"] = {
354220,
},
["[DNT] Spawn"] = {
468477,
},
["Prigione dell'Anima Rilasciata"] = {
354601,
354651,
354652,
354814,
354817,
354819,
},
["[DNT] Uther Death"] = {
354605,
354609,
358886,
},
["Attraversamento Fenditura"] = {
1216723,
},
["Esplosione Porta dell'Ufficio Postale"] = {
354939,
},
["Contusione in Corsa"] = {
355186,
},
["Forza in Sovraccarico"] = {
355364,
},
["Catene dei Giurafauce"] = {
357843,
},
["Respingente di Reindirizzamento"] = {
355607,
},
["Cancel Everything [DNT]"] = {
368807,
368808,
},
["Addomesticamento del Selvante"] = {
356137,
},
["Catene della Maledizione"] = {
356568,
},
["Scorta dei Rifornimenti d'Assalto"] = {
356670,
},
["[DNT] Area Trigger Visual"] = {
409390,
410347,
},
["Aggrappato"] = {
357003,
371801,
400210,
406852,
},
["[DNT] Automa Sound Test - Talk Emote"] = {
357111,
},
["[DNT] Automa Sound Test - Talk Question Emote"] = {
357117,
},
["[DNT] Automa Sound Test - Talk Exclaim Emote"] = {
357118,
},
["[DNT] Test Spell"] = {
400151,
},
["Rinforzo dell'Assalto"] = {
357487,
357488,
357490,
},
["So'leah Health Threshold [DNT]"] = {
357693,
},
["Gromit Sniffone"] = {
357939,
359012,
},
["Surf"] = {
358147,
358246,
},
["[DNT] Flame Vent Trigger Visuals"] = {
358202,
},
["Arvillo Onda Lunga"] = {
358251,
},
["Mi Obet"] = {
364813,
},
["Emblemi della Guida alle Avventure"] = {
358629,
},
["[DNT] Placeholder"] = {
358660,
358661,
358662,
},
["[DNT] Necklace Swap"] = {
358680,
},
["Zanna Lampo"] = {
358726,
},
["[DNT] Hexagon Movement 10 - Summon"] = {
359017,
},
["Fase dello Scenario di Potenziamento"] = {
359163,
},
["Nube di Progenio"] = {
359212,
},
["[DND] Ride Vehicle"] = {
359810,
363302,
},
["Controllo del Robot Progenitore"] = {
359826,
},
["Generazione Mano"] = {
361239,
},
["Portale di Firim"] = {
362367,
362368,
362370,
362371,
362372,
362373,
362374,
362375,
362376,
362377,
362378,
362379,
362380,
},
["Luogo da Ricognizione"] = {
360962,
366319,
366320,
366321,
366322,
},
["Evocazione: Salamandra"] = {
361068,
389552,
},
["Evocazione: Bestia dei Fiumi"] = {
361075,
},
["Evocazione: Idra"] = {
361076,
},
["Evocazione: Lumacone"] = {
361077,
},
["Evocazione: Strillaspine"] = {
361079,
361125,
},
["Il Vuoto"] = {
400659,
},
["Evocazione: Corvo del Fuoco"] = {
361538,
361540,
390337,
},
["Evocazione: Lumaca"] = {
361541,
361543,
},
["Evocazione: Magmammut"] = {
361545,
361547,
390330,
},
["Pocopoc Percettivo"] = {
361928,
},
["Blocker Aura: Ability 1 (Dirt) [DNT]"] = {
362140,
},
["Blocker Aura: Ability 2 (Dirt) [DNT]"] = {
362142,
},
["Blocker Aura: Ability 3 (Dirt) [DNT]"] = {
362143,
},
["Blocker Aura: Ability 4 (Dirt) [DNT]"] = {
362144,
},
["Blocker Aura: Ability 5 (Dirt) [DNT]"] = {
362145,
},
["Blocker Aura: Ability 6 (Dirt) [DNT]"] = {
362146,
},
["Auto-Arpionatore"] = {
367105,
},
["Risolutezza del Gladiatore"] = {
366220,
366221,
366236,
},
["Conoscenza Potente"] = {
369008,
},
["Difesa di Pocopoc"] = {
362784,
362865,
},
["Lightning Pools Visual"] = {
362971,
},
["Coroutine di Supporto Attivate"] = {
362993,
},
["Aeronave"] = {
453847,
},
["[DND] Cancel Auras"] = {
363380,
},
["Disattivazione Salto"] = {
363456,
},
["[DNT] Override Trigger"] = {
363820,
},
["Bracciante Maturo"] = {
363836,
363838,
},
["Annullamento Evocazioni"] = {
365589,
},
["Caccia al Tesoro"] = {
363925,
},
["[DNT] Geyser Trigger"] = {
364104,
},
["10.0 The Forbidden Reach - Raszageth the Storm-Eater Trigger 002 (Visual)"] = {
365059,
},
["Fire Rifle Periodically [DNT]"] = {
365435,
},
["Ordine di Neltharion Osservato"] = {
365506,
},
["Manufatto Singolare"] = {
1222222,
},
["Sperimentazione del Prototipo"] = {
365977,
},
["[DNT] Teleport Trigger"] = {
365983,
},
["[DNT] Visual"] = {
437364,
},
["Nodo Terrestre Appreso 02"] = {
366577,
},
["Erratico"] = {
366682,
},
["[DNT] Search"] = {
366717,
},
["Raggio Potenziante"] = {
366798,
},
["Salto in Avanti"] = {
367328,
},
["[DNT] Complete Tracking Quest"] = {
384555,
},
["Blocker Aura: Ability 1 (Camera) [DNT]"] = {
367750,
},
["Blocker Aura: Ability 2 (Camera) [DNT]"] = {
367751,
},
["Blocker Aura: Ability 3 (Camera) [DNT]"] = {
367752,
},
["Blocker Aura: Ability 4 (Camera) [DNT]"] = {
367753,
},
["Blocker Aura: Ability 5 (Camera) [DNT]"] = {
367754,
},
["Blocker Aura: Ability 6 (Camera) [DNT]"] = {
367755,
},
["[DNT] Create Item"] = {
1259400,
},
["[DNT] Cancel Summons"] = {
367816,
367849,
367860,
},
["Teleport to Docks [DNT]"] = {
367852,
385028,
385648,
386084,
386502,
387207,
387418,
407760,
420681,
420904,
447158,
448420,
449657,
449658,
465551,
465552,
},
["[DNT] Cancel Aethas Summons"] = {
367863,
367866,
367868,
},
["[DNT] Cancel Rommath Summons"] = {
367864,
367867,
367869,
},
["[DNT] On Abandon"] = {
367865,
368264,
1279018,
1279059,
1279737,
1281330,
1287160,
1287335,
},
["Lancio Scavatori Magici"] = {
368253,
},
["Scavo Magico"] = {
368256,
382012,
},
["Congedo: Monarca Gnoll"] = {
368285,
},
["Ricordo Infestato"] = {
432892,
},
["Frantumazione della Ricrescita Geomentale"] = {
368343,
},
["Congedo: Monarca Gnoll in Sella"] = {
368505,
},
["Visita Turistica Aerea!"] = {
368606,
},
["Teletrasporto: Krev'rel"] = {
368658,
},
["Cancel Tourguide [DNT]"] = {
368806,
},
["Boss Despawn Aura [DNT]"] = {
368928,
},
["[DNT] Destroy Yugosa's Bloody Journal Page"] = {
369104,
},
["Kill Count Advancement [DNT]"] = {
369131,
},
["Convo Starter [DNT]"] = {
369137,
},
["Venti di Ohn'ahra"] = {
369393,
},
["Temporal Mote Destroy"] = {
369614,
},
["Question>Exclamation [DNT]"] = {
369704,
},
["Talk>Exclamation [DNT]"] = {
369705,
},
["Create Temporal Mote Pt 2 - Create"] = {
369715,
},
["Create Temporal Mote Pt 1 - AICast"] = {
369716,
},
["Frammento di Pietra del Giuramento"] = {
369773,
},
["Forgia d'Ossidiana"] = {
369783,
},
["Pietra del Giuramento d'Ossidiana"] = {
369785,
},
["[DNT] Gleamfish Aura"] = {
369944,
},
["[DNT] Red Mist"] = {
370038,
},
["Hanging on Rope [DNT]"] = {
370057,
},
["[DNT] FF3300 Part - Gears"] = {
370058,
},
["[DNT] FF3300 Part - Gasket"] = {
370059,
},
["[DNT] FF3300 Part - Exhaust Pipe"] = {
370060,
},
["Richiamo Salamandra"] = {
370139,
388975,
},
["[DNT] Collect Screechflight Pendant"] = {
370195,
},
["[DNT] Cancel - Screechflight Disguises"] = {
370199,
},
["[DNT] Gorloc Historian - Create Items"] = {
370213,
},
["Utilizzo Mirino di Rilevamento"] = {
370275,
},
["[DND] Zoom 30"] = {
370277,
},
["[DND] Zoom 20"] = {
370278,
},
["[DND] Zoom 10"] = {
370281,
},
["[DNT] Curious Chest Found!"] = {
370282,
},
["Teletrasporto: Giardini di Smeraldo"] = {
370352,
},
["Pozione Calmante"] = {
370376,
371502,
},
["Incenso Sagace"] = {
371234,
371250,
},
["Volo Sospeso!"] = {
370906,
},
["Create Gnawbone Armaments [DNT]"] = {
371088,
},
["Immersione dell'Uovo nello Stufato"] = {
371285,
},
["[DNT] Cancel Screechflight Disguise"] = {
396082,
},
["End Climb [DNT]"] = {
371431,
},
["Balzo del Pesce"] = {
371542,
371544,
},
["[DNT] Spell"] = {
411852,
},
["rleask Test Empowered Spell"] = {
371749,
},
["Kill Credit: Ipko Found [DNT]"] = {
371781,
},
["[DND] Zoom Dummy"] = {
371795,
},
["Despawn summoned units [DNT]"] = {
371882,
},
["[DNT] Play Scene"] = {
426153,
},
["Esplosione Uovo"] = {
372333,
},
["[DNT] Barrier Argument + Kill Credit"] = {
372351,
},
["Geoscanner Test [DNS]"] = {
372758,
},
["Lancio Corda"] = {
373068,
383055,
},
["Sferzata di Corda"] = {
373072,
373092,
},
["[DNT] Kill Credit - Pulling Door Bubble"] = {
373187,
},
["[DNT] Chromie Change to Dragon Form - Spell Ping"] = {
373193,
},
["[DNT] Cancel Snowstorm"] = {
373199,
},
["[DNT] Kill Credit - Drain Time Crystals"] = {
373260,
},
["[DNT] RIVER RAPIDS RIDE: Fish Target Visual"] = {
373551,
},
["Mail Aura Cancel"] = {
373587,
},
["Cancel Tracks Periodic Aura"] = {
373650,
},
["[DNT] Ward Periodic"] = {
373889,
},
["Apparizione Raccolta Boss"] = {
374069,
},
["[DNT] Ice Wyrm Avoidance Vis"] = {
374079,
},
["[DNT] Bound Shader"] = {
374589,
},
["Nebbia Congelata"] = {
374628,
},
["[DNT] Net Visual"] = {
374749,
},
["Rescue Marmoset [DNT]"] = {
374818,
},
["[DNT]Titan Ward Ball Kill Credit 1"] = {
374978,
},
["[DNT]Corrupted Springwater Death"] = {
375224,
},
["Portale di Bronzo"] = {
375488,
},
["Blade of the Storm-Eater Visual"] = {
375564,
},
["[DNT]Water Pylon Interact Spell"] = {
375566,
},
["[DNT] Rescuing Lukh"] = {
375589,
},
["[DNT]Cancel Carrying Aura"] = {
375595,
},
["Tornado Furente"] = {
375770,
},
["Teleport to Conservatory Outpost [DNT]"] = {
376451,
},
["Windfiend Summoning Trigger Visual"] = {
376462,
},
["Stendardo di Erbologia dell'Esploratore"] = {
387229,
387249,
387251,
},
["Stendardo di Geologia dell'Esploratore"] = {
387909,
387933,
387934,
},
["Immunità alla Neve Accecante"] = {
376830,
},
["[DNT]Lasher Emerge and Submerge Cosmetic"] = {
377049,
},
["Cower From Lightning [DNT]"] = {
377110,
},
["Decollo dei Draghi"] = {
377123,
},
["[DND] Cancel Stasis"] = {
377132,
},
["Khadgar Air Defense (DNT)"] = {
377161,
377220,
377252,
377254,
377255,
377256,
377257,
377258,
377259,
377260,
377261,
377262,
377263,
377264,
377265,
377266,
377316,
377352,
377425,
},
["Toddy Sa Cosa Fare alla Console di Stasi Centrale"] = {
377196,
},
["Bubble Stasis Failure [DNT]"] = {
377211,
},
["Decorazione di Fiamma"] = {
394405,
394409,
397346,
},
["Fiocaluce Frenetica"] = {
395703,
},
["[DNT] Flag Tracking Quest: Garden Party - 1 - Tuesday"] = {
377492,
},
["[DNT] Flag Tracking Quest: Garden Party - 2 - Wednesday"] = {
377494,
},
["[DNT] Flag Tracking Quest: Garden Party - 3 - Thursday"] = {
377495,
},
["[DNT] Flag Tracking Quest: Garden Party - 4 - Friday"] = {
377496,
},
["[DNT] Flag Tracking Quest: Garden Party - 5 - Saturday"] = {
377497,
},
["[DNT] Flag Tracking Quest: Garden Party - 6 - Sunday"] = {
377498,
},
["[DNT] Flag Tracking Quest: Garden Party - 7 - Monday"] = {
377499,
},
["Proiezione del Sogno"] = {
377913,
},
["Rifornimenti del Consorzio degli Artigiani"] = {
377621,
},
["Assalti Toccati dalla Terra"] = {
377661,
},
["Apriti Sesamo"] = {
377698,
},
["Stasi di Bolle Ricominciata"] = {
377817,
},
["Corsa all'Oro"] = {
378206,
},
["Has Orb [DNT]"] = {
378252,
},
["Esca per Proto-Draghi"] = {
378253,
},
["Rimozione Ossessione"] = {
378263,
},
["Kill Credit: Captured ANY Proto-dragon [DNT]"] = {
378300,
},
["Kirin Tor Air Defense (DNT)"] = {
378308,
},
["Cosmetic - Lunar Aura"] = {
381242,
},
["Generic Target Visual [DNT]"] = {
381422,
},
["Ipko Target Visual [DNT]"] = {
381426,
},
["[DNT]Whelpling Despawn"] = {
381453,
},
["Playtest Teleport to Waking Shores"] = {
381499,
381510,
},
["Playtest Teleport to Ohn'ahran Plains"] = {
381505,
},
["Playtest Teleport to Azure Span"] = {
381508,
},
["Playtest Teleport to Thaldraszus"] = {
381509,
},
["[DNT] Summon Rift - Exit"] = {
381735,
},
["10.0 Explorers - Ch1 - Naleidea Offers Next Steps and then Leaves"] = {
381984,
},
["Lancio Piccone di Efesta"] = {
382013,
},
["[DNT] Spectral Camera"] = {
382047,
},
["Idolo del Decadimento Puro"] = {
382116,
388611,
},
["Teleport to Embassy [DNT]"] = {
382181,
},
["Blocker Aura: Primalists [DNT]"] = {
382184,
},
["Blocker Aura: Dragonriders [DNT]"] = {
382185,
},
["Blocker Aura: Djaradin [DNT]"] = {
382186,
},
["Return to Ground [DNT]"] = {
382187,
},
["[DNT] Fire Prof Gear Conversation"] = {
382439,
},
["Vehicle Defense (DNT)"] = {
382534,
382635,
382637,
},
["Yes to Picking Up Kit [DNT]"] = {
382543,
},
["[DNT] Thomas New Bottle Cleanup"] = {
382568,
},
["Photo Spot Visual 1 [DNT]"] = {
382594,
},
["Photo Spot Visual 2 [DNT]"] = {
382599,
},
["Photo Spot Visual 3 [DNT]"] = {
382600,
},
["Summon Spheres (DNT)"] = {
382651,
},
["Event Test [DNT]"] = {
382807,
},
["Kill Credit: Flare [DNT]"] = {
382809,
},
["Kill Credit: Arrival [DNT]"] = {
382810,
},
["Q70041 Abandoned (DNT)"] = {
382915,
},
["[DNT] Kill Credit Jimothy"] = {
383144,
},
["[DNT] Kill Credit Jimothy Main"] = {
383145,
},
["Remove ALL Gear Auras [DNT]"] = {
383380,
},
["[DNT] Get Pulled"] = {
383434,
392328,
},
["Reaction Minigame (DNT)"] = {
383498,
383557,
},
["Partita Completata!"] = {
383662,
},
["[DNT]Titan Ward Ball Kill Credit 2"] = {
383713,
},
["[DNT]Titan Ward Ball Kill Credit 3"] = {
383715,
},
["Contemplazione Paesaggio"] = {
384091,
400902,
404337,
410989,
417802,
441114,
},
["Barriera Ablativa"] = {
389726,
},
["Ritmo Arcano"] = {
383997,
},
["Smoky poof - area vfx [DNT]"] = {
384334,
},
["Fiamma Primordiale"] = {
397114,
},
["[DNT]Cancel Sack Carrying Aura"] = {
384556,
},
["[DNT] Alchemy Spec Point Mentor"] = {
384722,
},
["[DNT] Blacksmith Spec Point Mentor"] = {
384746,
},
["[DNT] Enchanting Spec Point Mentor"] = {
384747,
},
["[DNT] Engineering Spec Point Mentor"] = {
384748,
},
["[DNT] Herbalism Spec Point Mentor"] = {
384749,
},
["[DNT] Inscription Spec Point Mentor"] = {
384750,
},
["[DNT] Jewelcrafting Spec Point Mentor"] = {
384751,
},
["[DNT] Leatherworking Spec Point Mentor"] = {
384753,
},
["[DNT] Mining Spec Point Mentor"] = {
384754,
},
["[DNT] Skinning Spec Point Mentor"] = {
384755,
},
["[DNT] Tailoring Spec Point Mentor"] = {
384756,
},
["Spinta Tesoro d'Alchimia"] = {
384806,
},
["Annullamento Soffocamento I"] = {
384934,
},
["Ribaltamento Tavolo"] = {
386206,
},
["Teletrasporto: Valdrakken"] = {
388916,
},
["[DNT] Personality Quiz Drop Aura"] = {
385858,
},
["Aura Kill [DNT]"] = {
386065,
},
["Carrying Slyvern Kits [DNT]"] = {
386238,
},
["[DNT] Honey Plum Visual (LQM)"] = {
386280,
},
["Revealed [DNT]"] = {
386345,
},
["[DNT] Collect Honey Plum"] = {
386351,
},
["Discard Totem [DND]"] = {
386643,
},
["Passaggio al Cucciolo"] = {
386805,
},
["Refolo di Bolle"] = {
387188,
},
["Ping commento"] = {
387226,
},
["[DNT] Cancel Aura - Time Traveling"] = {
387378,
},
["[DNT] Cancel Aura - Cooling Off"] = {
387380,
},
["Administer Medicine Gossip Cast [DNT]"] = {
388189,
},
["Throw Ball Back [DND]"] = {
388803,
},
["Catch [DND]"] = {
388806,
},
["Duck Standing on Turtle [DNT]"] = {
388833,
},
["Richiamo Salamantera"] = {
388977,
},
["Kill Credit: Power Core Fully Attuned"] = {
389012,
},
["Nucleo Energetico Completamente Sintonizzato"] = {
389023,
},
["Ottuk Ping [DNT]"] = {
389145,
},
["Copricapo dello Sputafuoco"] = {
389173,
},
["[DNT] Spirit Form"] = {
389485,
},
["Ramoscello Illusorio: Fusione"] = {
389777,
},
["Frammento di Irideus"] = {
389785,
},
["[DNT] Risen Heroes Weapon Kill Credit"] = {
389901,
},
["A Riposo con il Falco"] = {
390285,
},
["Pietra Rituale del Monarca"] = {
390638,
390652,
390829,
390830,
390863,
390866,
390884,
390887,
},
["Fuochi d'Artificio Azzurri"] = {
390641,
},
["Tarasek Scagliafiamma"] = {
390716,
},
["Tormenta Localizzata"] = {
391038,
},
["Ultrapalooza dei Tuskarr"] = {
391067,
391069,
391070,
391071,
391072,
391073,
391074,
},
["Ultrapalooza di Pesce dei Tuskarr"] = {
391053,
},
["Invocazione Suprema"] = {
391132,
},
["Draghetto d'Ossidiana"] = {
391334,
},
["[DNT] Kill Credit - Rebellious Cliffs WQ"] = {
391173,
},
["Costume da Centauro Economico"] = {
391605,
},
["[DNT] Flag Tracking Quest: Garden Party - 0X - Start"] = {
391778,
},
["[DNT] Flag Tracking Quest: Garden Party - XX - End"] = {
391779,
},
["Gorloc Shore Field Experiment Cancel [DNT]"] = {
391824,
},
["Raszageth Phase Transition Info Dummy"] = {
392000,
},
["Carica di Gruffy"] = {
392011,
},
["Cella Arcana Instabile"] = {
392148,
},
["[DNT] Despawn Aura"] = {
392154,
433387,
},
["[DNT] Pushed Snowball"] = {
392155,
},
["Ultrafioritura"] = {
1237200,
},
["[DNT] Controller 2 hour timer"] = {
392604,
},
["Perform Actionset [DNT]"] = {
392676,
},
["Effetto Cura"] = {
392746,
},
["[DND] Cancel Not Valid for Storms"] = {
393423,
},
["Vedetta della Scaglia di Drago Frastagliata"] = {
393468,
},
["Ritorno sul Ponte"] = {
393469,
393477,
},
["Vedetta della Scaglia di Drago Ribelle"] = {
393475,
},
["[DNT] Force Mount into Ready Anim"] = {
393837,
},
["[DNT] Yeti Wear Hard Construction Hat"] = {
394210,
},
["[DNT] Yeti Hold hobo Sack"] = {
394211,
},
["Review Box Positive response [DNT]"] = {
394353,
},
["Espulsione Melme"] = {
394666,
394668,
394691,
},
["Infinito"] = {
395074,
413624,
413659,
},
["Turn in Convo [DNT]"] = {
395276,
},
["[DNT] Cancel Player Stormbuff"] = {
395356,
},
["[DNT] Show Menu"] = {
395822,
},
["Surf Exit [DNT]"] = {
395890,
},
["Capitano Scagliafiamma"] = {
396039,
},
["Cattura dei Raggi"] = {
396170,
},
["Stendardo dell'Esploratore"] = {
396255,
396256,
396257,
},
["Slippery Salmon Despawn Timer (DNT)"] = {
396421,
},
["Clear Highlights (DNT)"] = {
396510,
},
["[DNT] Reward Baby Turtle"] = {
396747,
},
["Sorgente Congelata"] = {
396804,
},
["[DNT] Fire Cloud Area Trigger Spell Visual"] = {
396852,
},
["[DNT] Cutting Winds Trigger Visual"] = {
397018,
},
["Lancio Cibo per Iene"] = {
397042,
},
["Lancia d'Osso di Balena"] = {
397065,
397066,
},
["Tè Ancestrale"] = {
397069,
},
["Fischietto del Cacciatore"] = {
397071,
},
["[DNT] Boulder Vehicle Area Trigger Visual"] = {
397126,
},
["[DNT]Boulder Spawn"] = {
397158,
},
["[DNT] Dirt Cloud Spell Visual"] = {
397162,
},
["[DNT] Storm Buff Air Visual"] = {
397422,
},
["[DNT] Storm Buff Earth Visual"] = {
397423,
},
["[DNT] Storm Buff Fire Visual"] = {
397424,
},
["[DNT] Storm Buff Water Visual"] = {
397425,
},
["Entrata Rocca dei Lupi Bianchi"] = {
397489,
},
["Rimozione Guardiana Bracithal"] = {
397731,
398706,
},
["[DNT] Kill Credit to Party"] = {
397760,
},
["Entrata Cassa"] = {
397822,
},
["Uscita Cripta"] = {
397823,
400692,
},
["[PH] Enter Vehicle Tyr - Empty"] = {
398058,
},
["[PH] Exit Vehicle Tyr - Empty"] = {
398060,
},
["[PH] Forced Exit Vehicle Tyr - Empty"] = {
398062,
},
["Trading Post Customer 2 [DNT]"] = {
398125,
},
["Trading Post Customer 3 [DNT]"] = {
398126,
},
["Trading Post Customer 5 [DNT]"] = {
398128,
},
["Trading Post Customer 1 [DNT]"] = {
398129,
},
["Camminata"] = {
398149,
},
["Sent Event [DNT]"] = {
398551,
398664,
},
["Kill Credit for Zone Chosen (DNT)"] = {
398606,
398610,
399077,
400338,
403046,
},
["Arcane Erupt Delay (DNT)"] = {
398979,
},
["[DNT] Gathered Propoganda Kill Credit"] = {
399023,
},
["[DNT] Alex Maldra Conversation Kill Credit"] = {
399030,
},
["[DNT] Bronze Dragon Magic Burst"] = {
399318,
},
["[DNT] Cancel Deep Sniff"] = {
399660,
},
["Scavo in Profondità"] = {
411041,
},
["Teleport - return to quest start [DNT]"] = {
400152,
},
["[DNT] Elemental Full of Snakes"] = {
400231,
},
["[DNT] Release Snake Missile"] = {
400281,
},
["[DNT] Summon Relocated Watersnakes"] = {
400282,
},
["[DNT] Alexstrasza and Belaphon Conversation Credit"] = {
400299,
},
["[DNT] Elemental Release Snakes"] = {
400390,
},
["[DNT] Out of Bounds"] = {
1280120,
},
["Lava Visual"] = {
400476,
},
["Ingresso Rottura del Terreno"] = {
400637,
},
["Abbandono Rottura del Terreno"] = {
400638,
},
["Termine Rottura del Terreno"] = {
400639,
},
["Entrata Cripta"] = {
400675,
400689,
},
["Modifica di Sicurezza"] = {
400743,
},
["Unione alla Squadra delle Scaglie di Drago"] = {
401369,
},
["Start Dig: Puzzle 23 [DNT]"] = {
401413,
410209,
},
["Colpi Frenetici"] = {
1311850,
},
["[DND] Teleport to Caldera Instantly"] = {
403116,
},
["(DNT) Kill Credit - Djaradin Forces Defeated"] = {
403126,
},
["(DNT) Kill Credit - Dragon Nests Zone Inspected"] = {
403128,
},
["[DNT] Remove Aura Stack"] = {
403276,
},
["Inizio Rituale"] = {
403555,
},
["Costume"] = {
403597,
},
["10.1 - Ch01 - B1 - Abandon Spell"] = {
404179,
},
["[DNT] Move Wrathion to Endpoint"] = {
404489,
},
["Revoca Odore di Niffen"] = {
404511,
},
["Pietre Primordiali"] = {
404861,
},
["[DNT] Move Sabellian to Endpoint"] = {
404633,
},
["Tutta a Babordo"] = {
404653,
},
["[DND] Forbidden Racing: Reach 01 Complete Credit"] = {
404731,
},
["10.1 - Ch01 - D3 - Abandon Spell"] = {
404768,
},
["[DNT] Ping Wrathion - Antechamber - First Hallway Conversation"] = {
404811,
},
["[DNT] Ping Wrathion - Antechamber - Second Hallway Conversation"] = {
404817,
},
["[DNT] Ping Sabellian - Drained Djaradin Found Conversation"] = {
404822,
},
["[DNT] Ping Wrathion -  Upper Platform Entrance Staircase Conversation"] = {
404850,
},
["[DNT] Ping Wrathion - Lower Platform Staircase Conversation"] = {
404857,
},
["[DNT] Wind Resistance"] = {
404858,
},
["[DNT] Ping Wrathion - Talonstalker Kavia Conversation"] = {
404953,
},
["[DNT] Ping Kavia - Talonstalker Kavia Conversation"] = {
404963,
},
["Tempo di Recupero Ultraccelerato"] = {
404984,
},
["[DNT] Raid Finale Rewatch Complete"] = {
405119,
},
["[DNT] Ping Sabellian - Djaradin Killed"] = {
405164,
},
["[DNT] Ping Wrathion - Before Final Room Conversation"] = {
405177,
},
["Orb Visibility [DNT]"] = {
405258,
},
["Voraxian and Veritistrasz [DNT]"] = {
405259,
},
["Giuntatore Arcano"] = {
405306,
},
["Lancio!"] = {
413702,
},
["Taming the Elderwing [DNT]"] = {
405858,
},
["Allenamento con Amythora"] = {
405972,
},
["Rune Lock Aura Ping [DNT]"] = {
406029,
},
["[DND] Forbidden Racing: Reach 02 Complete Credit"] = {
406166,
},
["[DND] Forbidden Racing: Reach 03 Complete Credit"] = {
406167,
},
["[DND] Forbidden Racing: Reach 04 Complete Credit"] = {
406168,
},
["[DND] Forbidden Racing: Reach 05 Complete Credit"] = {
406169,
},
["[DND] Forbidden Racing: Reach 06 Complete Credit"] = {
406170,
},
["[DND] Kill Credit: Above Easy"] = {
406171,
},
["Scarica del Sogno"] = {
433850,
1246652,
},
["[DNT] Ping Sabellian - First Djaradin Freed"] = {
406402,
},
["Canalizzazione Primalista del Fuoco"] = {
412185,
412191,
412198,
},
["[DND] Grab Nearest Handhold"] = {
406866,
},
["Flussi Temporali"] = {
415803,
},
["[DNT] Bolster"] = {
407134,
},
["Teleport to Safety [DNT]"] = {
407186,
},
["Impennata Fiammeggiante"] = {
407577,
},
["[DNT]Center Conduit Activate Visual"] = {
407824,
},
["Fotocamera di Eric"] = {
407901,
},
["Mantello di Spore Ondeggiante"] = {
408391,
},
["[DNT] Hellsteel Bunker Buster"] = {
408389,
},
["[DNT] Ping Wrathion - Mount Up"] = {
408663,
},
["[DNT] Ping Sabellian - Mount Up"] = {
408664,
},
["[DNT] Ping Wrathion's Mount - Start Flight Path"] = {
408910,
},
["Dummy Spell Event"] = {
409006,
},
["Q02 - Abandon/Complete"] = {
409187,
},
["Test Kill Credit Spell [DNT]"] = {
409318,
},
["Push Conversation [DNT]"] = {
409392,
},
["[DNT]Incense Slime Kill Credit and Aura Cancel"] = {
409529,
},
["Difensore Bracithal"] = {
409735,
},
["Push Loot [DNT]"] = {
1256594,
1257862,
1257971,
1257972,
1257973,
1257974,
1257975,
1257976,
1257977,
1257978,
1257979,
1258413,
},
["[DNT] Cancel Control Aura"] = {
410151,
},
["Start Dig [DNT]"] = {
410211,
},
["Start Dig: Puzzle 24 [DNT]"] = {
410408,
410410,
},
["Start Dig: Puzzle 25 [DNT]"] = {
410421,
410423,
},
["Start Dig: Puzzle 26 [DNT]"] = {
410424,
410426,
},
["Start Dig: Puzzle 27 [DNT]"] = {
410427,
410429,
},
["Start Dig: Puzzle 28 [DNT]"] = {
410430,
410432,
},
["Start Dig: Puzzle 01 [DNT]"] = {
410433,
410435,
},
["Start Dig: Puzzle 02 [DNT]"] = {
410436,
410438,
},
["Start Dig: Puzzle 03 [DNT]"] = {
410439,
410444,
},
["Start Dig: Puzzle 04 [DNT]"] = {
410440,
410442,
},
["Start Dig: Puzzle 05 [DNT]"] = {
410445,
410447,
},
["Start Dig: Puzzle 06 [DNT]"] = {
410448,
410450,
},
["Start Dig: Puzzle 08 [DNT]"] = {
410451,
410453,
},
["Start Dig: Puzzle 09 [DNT]"] = {
410454,
410456,
},
["Start Dig: Puzzle 10 [DNT]"] = {
410457,
410459,
},
["Start Dig: Puzzle 11 [DNT]"] = {
410460,
410462,
},
["Start Dig: Puzzle 12 [DNT]"] = {
410463,
410465,
},
["Start Dig: Puzzle 13 [DNT]"] = {
410466,
410468,
},
["Start Dig: Puzzle 14 [DNT]"] = {
410469,
410471,
},
["Start Dig: Puzzle 15 [DNT]"] = {
410472,
410474,
},
["Start Dig: Puzzle 16 [DNT]"] = {
410475,
410477,
},
["Start Dig: Puzzle 17 [DNT]"] = {
410478,
410480,
},
["Start Dig: Puzzle 18 [DNT]"] = {
410481,
410483,
},
["Start Dig: Puzzle 19 [DNT]"] = {
410484,
410486,
},
["Start Dig: Puzzle 20 [DNT]"] = {
410487,
410489,
},
["Start Dig: Puzzle 21 [DNT]"] = {
410490,
410492,
},
["Start Dig: Puzzle 22 [DNT]"] = {
410493,
410495,
},
["Start Dig: Puzzle 07 [DNT]"] = {
410523,
410525,
410974,
410976,
},
["Slancio in Avanti sulla Barra delle Azioni"] = {
410627,
},
["Salita in Alto sulla Barra delle Azioni"] = {
410630,
},
["Impeto Turbinante sulla Barra delle Azioni"] = {
410632,
},
["Serratura Temporale Bronzea sulla Barra delle Azioni"] = {
410633,
},
["Blocco Aereo sulla Barra delle Azioni"] = {
410634,
},
["Cancelli della Guarnigione"] = {
410801,
},
["Madam Shadow's Grimoire Cancel [DNT]"] = {
410957,
},
["[DNT] Eject Self"] = {
411037,
},
["Cancel Auras [DNT]"] = {
1234704,
1240477,
},
["Evocazione: Matrice di Conoscenza dei Titani"] = {
411293,
},
["Polvere di Ciottolo"] = {
411484,
},
["Eye of Kilrogg Cancel [DNT]"] = {
411567,
},
["Lancio del Vilcristallo"] = {
411571,
},
["Buono della Caverna con Bandiera Acquistato"] = {
411572,
},
["[DNT] Stink Cloud"] = {
411598,
411963,
},
["Odore Terribile"] = {
411600,
},
["Anello dell'Appariscenza Fiammeggiante"] = {
411827,
411831,
411833,
411846,
},
["[DNT]Self Damage"] = {
412006,
},
["Cosmetic Visual [DNT]"] = {
412010,
412648,
},
["Soulstone Cancel [DNT]"] = {
412098,
413956,
},
["Raggio del Purificatore d'Impurità"] = {
412301,
},
["Purificatore d'Impurità"] = {
412315,
},
["Capitano dei Cieli Kragg"] = {
412329,
},
["Terra Dirompente"] = {
412370,
},
["[DNT] Cancel Convo"] = {
412384,
412392,
412439,
},
["Subjugate Cancel [DNT]"] = {
412458,
},
["Contributo Residuo Radioso"] = {
415778,
431257,
431945,
442523,
},
["[DNT] Legion You Active Aura"] = {
412641,
},
["Clone Testing [DNT]"] = {
412741,
},
["Sacco di Residuo d'Ombrofuoco"] = {
412880,
},
["Grosso Sacco di Residuo d'Ombrofuoco"] = {
412881,
},
["Carne e Ossa"] = {
412916,
},
["Perso tra le Nuvole"] = {
413167,
},
["Conversione delle Fiamme"] = {
413840,
420056,
427135,
},
["[DNT] Oil Puddle Visual"] = {
413849,
},
["Party Imp Burning Rush [DNT]"] = {
413911,
},
["[DNT] To the Black Empire Timeway"] = {
413930,
},
["(DNT) Kill Credit: Leave the City (MA)"] = {
414052,
},
["(DNT) Darkmoon Faire Teleport - Periodic Trigger"] = {
414058,
},
["Summon Clue Morsels [DNT]"] = {
414126,
415774,
415973,
416308,
416347,
416626,
418366,
418693,
421560,
},
["Confluenza dei Flussi Temporali"] = {
414216,
},
["(DNT) Darkmoon Faire Teleport - Periodic Trigger - Org"] = {
414232,
},
["[DNT] Thorny Vine Visual"] = {
414596,
},
["Difesa dell'Albero"] = {
415512,
},
["Event Push [DNT]"] = {
1265401,
},
["Creatura del Sogno"] = {
416811,
420351,
424811,
429610,
434250,
},
["[DNT] Test Force Equip"] = {
416997,
},
["Ripulitura Secchio d'Acqua"] = {
417331,
},
["[DNT] Cancel Scene"] = {
417398,
},
["NAK Test Spell 6 [DNT]"] = {
417804,
},
["Spirito della Cooperazione"] = {
417805,
},
["Cambiamento del Sogno"] = {
417809,
},
["Amicizia Prevedibile"] = {
417815,
},
["Amplificazione Vitale"] = {
418012,
},
["Evocazione: Albero"] = {
418040,
418044,
418048,
424045,
},
["Falla Temporale"] = {
418102,
},
["[DNT] Final conversation complete"] = {
418409,
},
["[DNT] Gnolls Defeated"] = {
418594,
},
["Contributo A"] = {
418634,
418646,
418648,
},
["Contributo B"] = {
418660,
418661,
418662,
},
["Contributo C"] = {
418663,
418664,
418665,
},
["Contributo D"] = {
418666,
418669,
418672,
},
["Contributo E"] = {
418667,
418670,
418673,
},
["Contributo F"] = {
418668,
418671,
418674,
418675,
},
["Contributo G"] = {
418728,
418734,
418737,
},
["Contributo H"] = {
418788,
418800,
418801,
},
["Manufatto Perduto nel Tempo"] = {
419187,
},
["Schianto Planetario"] = {
419507,
},
["Bolla Coraggiosa"] = {
420589,
},
["Breccia Caotica"] = {
419292,
419370,
},
["[DNT] Remove 1 stack"] = {
419311,
},
["Sostituzione Occhiali"] = {
419376,
},
["[DNT] Done"] = {
444992,
457884,
},
["Piazzamento Tomo"] = {
419967,
},
["Impacchettamento Pranzi"] = {
420132,
},
["[DNT] Despawn"] = {
454196,
},
["Sigillo Distorto"] = {
420492,
},
["Incarnazione: Lunagufo"] = {
420540,
},
["[DNT] Druid Totem Energy Release - COSMETIC"] = {
420607,
},
["[DNT] 10.2.0 Mount Unlock - Q2 - Fertilizer Complete Credit"] = {
420704,
},
["Richiamo Sporofago"] = {
420777,
420778,
},
["Arrivo nelle Scorribande"] = {
420786,
},
["[DNT] 10.2.0 Mount Unlock - Q3 - Scene Watch Phasing 1. Cover/Delay Spell"] = {
421103,
},
["[DNT] Depart Tyrhold"] = {
421123,
},
["Contributo I"] = {
421124,
421125,
421126,
},
["Contributo J"] = {
421129,
421130,
421132,
},
["Contributo K"] = {
421139,
421144,
421157,
},
["Contributo L"] = {
421150,
421151,
421154,
},
["Contributo M"] = {
421194,
421195,
421198,
},
["[DNT] Carpe Diem Complete Cancel Aura"] = {
421232,
},
["[DNT] Sylvan Slalom Abandon Cancel Aura"] = {
421237,
},
["Carica della Guardia di Tyr"] = {
421314,
},
["[DNT] Edge Area Trigger Visual"] = {
421504,
},
["Transition Info Dummy"] = {
421528,
},
["Fiala di Acqua del Pozzo Lunare"] = {
421612,
422282,
422298,
422314,
426003,
426004,
},
["[DNT]Yeet Area Trigger Visual"] = {
421657,
},
["Discussione sul Secondo Piano"] = {
421678,
},
["Fuga del Tempo di Elisande"] = {
421680,
},
["Lilian guardian trigger"] = {
421885,
},
["Albero Fiammeggiante"] = {
424089,
},
["[DNT] AdvFlyDown"] = {
421943,
},
["Ondate delle Fiamme"] = {
424918,
},
["Capture Point Timer [DNT]"] = {
421980,
},
["Deposito Ingrediente"] = {
422418,
422433,
422435,
},
["Rain Bubble Interact [DNT]"] = {
422194,
},
["[DNT] Repairing The Bellows Cover"] = {
422281,
},
["Possesso Radiciarancia"] = {
422391,
},
["Possesso Verdure Selvagge"] = {
422425,
},
["Antico Ardente"] = {
424313,
},
["Piuma Potenziata"] = {
422509,
422510,
425095,
},
["Contributo N"] = {
423229,
423232,
423233,
},
["Contributo P"] = {
423307,
423308,
423309,
424004,
},
["Contributo O"] = {
423310,
423311,
423312,
430030,
430032,
},
["[DNT] Heal Flower Visual"] = {
423565,
},
["Mira Infallibile"] = {
423703,
424254,
},
["Pozza di Cera"] = {
423931,
},
["Vincolo d'Ombra Teso"] = {
424812,
424830,
424832,
},
["Contributo Q"] = {
423998,
424001,
},
["[DNT]Area Trigger Visuals - Green Column of Light"] = {
424059,
},
["Richiamo Sognartiglio"] = {
424705,
424707,
},
["[DNT] 10.2.0 Mount Unlock - Druidic Totem - Remove Corrupting Flames"] = {
424722,
},
["Richiamo Morsicatore"] = {
424789,
424790,
},
["Sogni Sfrenati"] = {
424848,
},
["Terrore Demoniaco"] = {
424849,
},
["Sogni Devastanti"] = {
424850,
427407,
},
["Auspicio Elementale"] = {
424851,
},
["Tenacia di Kalimdor"] = {
424853,
},
["Recupero Onirico"] = {
424854,
425127,
},
["Sogni del Mondo Sotterraneo"] = {
424855,
},
["[DNT] Dream Surge Diminishing Returns Reset"] = {
425342,
},
["Piuma Caduta"] = {
425657,
},
["Spinta Aria di Sfida alla Barra delle Azioni"] = {
425783,
},
["Collision Warning Trigger"] = {
425786,
},
["Test Target Cover Spell"] = {
426170,
},
["Maree di Kul Tiras"] = {
426274,
},
["Benedizione Selvaggia di Zandalar"] = {
426276,
},
["Sussurri di Nordania"] = {
426279,
},
["Luce dei Regni Orientali"] = {
426280,
},
["Tracce del Pozzo Oscuro"] = {
426281,
},
["Maestro delle Spezie Pandaren"] = {
426282,
},
["[DNT] Send Local Event"] = {
426499,
430757,
},
["10.2 Raid - Dream - Critter - Firelands Moth - JZM"] = {
426807,
},
["Frenesia dello Sciame"] = {
427035,
},
["[DNT] Fungarian Mind Rot"] = {
427094,
},
["[DNT] Platform Portal Visual"] = {
427246,
},
["[DNT] Lightning Aura"] = {
427264,
},
["Appoggio Naturale"] = {
427324,
},
["Fusione dell'Ombra"] = {
427411,
427442,
},
["Moruud"] = {
427798,
},
["[DNT] Test Conversation"] = {
428154,
},
["10.2.5 AA Technoscrying - Scenario - Step 6578 - Conversation - Hidden Runes Instructions"] = {
428536,
},
["10.2.5 AA Technoscrying - Scenario - Step 6195 - Conversation - Relic Analysis Instructions"] = {
428537,
},
["Treant Lunari"] = {
428544,
},
["Potenza della Natura"] = {
428859,
428866,
449001,
},
["Uscita dalla Superfioritura"] = {
428931,
},
["[DNT] Special Attack Enable Aura"] = {
429094,
},
["Bocciolo Generoso"] = {
429215,
},
["Robustezza della Natura"] = {
429227,
},
["[DNT] Replay Conversation"] = {
429236,
463898,
},
["Espansività"] = {
429399,
},
["Benedizione della Driade"] = {
429415,
},
["Sito Grande - Scavo - Testa Parlante"] = {
429439,
429441,
429448,
429452,
429453,
429458,
},
["Sito Grande - Tecnoveggenza - Testa Parlante"] = {
429440,
429447,
429449,
},
["Large Site - Generic - Talking Head"] = {
429442,
429444,
429454,
429455,
429456,
429457,
430353,
430354,
430356,
},
["Sito Grande - Ricerca - Testa Parlante"] = {
429443,
429445,
429446,
429450,
429451,
},
["Sito Grande - Preparazione per il Boss - Testa Parlante"] = {
429465,
},
["Conversazione / Uccisione"] = {
429817,
},
["Urla Roventi"] = {
430444,
},
["[DNT] Rubble Spawn Trigger"] = {
430145,
},
["[DNT] Bone Pile Spawn Trigger"] = {
430233,
},
["[DNT] Knockback on Spawn"] = {
430997,
},
["[DNT] Credit"] = {
1286312,
},
["Istruzioni per il Percorso Acquatico"] = {
431824,
},
["Benedizione del Lampionaio"] = {
431963,
},
["Camuffamento da Anatra"] = {
437723,
437729,
437731,
437735,
437736,
437738,
1292630,
},
["Training Spell - Kill Credit"] = {
432808,
},
["Prova Categoria Alchimia"] = {
432817,
},
["Impeto del Sogno"] = {
433831,
},
["Crystal Cover Just for Spell FX [DNT]"] = {
433876,
},
["Potere del Sogno"] = {
434220,
},
["[DNT] Ping Guardian"] = {
441389,
445939,
448320,
448945,
1238268,
1261479,
1268968,
},
["[DNT] Teleport Out Of Scenario"] = {
434515,
},
["Favore dei Corvi della Tempesta"] = {
465354,
},
["[DNT] Kill Credit Clay"] = {
435098,
435529,
436300,
},
["[DNT] Kill Credit Combine Honey + Clay"] = {
435345,
},
["Siero del Piacere Illimitato"] = {
435487,
},
["Cintura di Fiale"] = {
435496,
},
["[DNT] Kill Credit Throw Honey"] = {
435561,
},
["Spruzzo del Gigante di Montagna"] = {
436273,
},
["Sparpagliamento Lucciole"] = {
436591,
},
["Indagini di Zeta-Zeta nella Stazione Energetica"] = {
436716,
},
["<DNT> Spawn Portal"] = {
436755,
},
["[DNT] Brew Pick Ups"] = {
436846,
},
["Blasfemite Dormiente"] = {
437034,
},
["Teletrasporto: Finale"] = {
437038,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Quest Accept Conversation"] = {
437536,
},
["Segnala una creatura con uno StringID vicino."] = {
437548,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Inside Station Conversation 1"] = {
437588,
},
["Indagini di Zeta-Zeta sulla Stanza dei Condotti"] = {
437667,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Inside Pipe Room Conversation"] = {
437672,
},
["Annullamento Guardiano"] = {
437706,
},
["[DNT] Fire Explosion"] = {
438448,
},
["NPC Teleport [DNT]"] = {
438664,
},
["[DNT] Endless Possbility Fixup Flag Account Quest"] = {
439032,
},
["Classe - Cavaliere della Morte - Evocazione: Bestia di Sangue"] = {
439193,
},
["Abandon ZZ Vehicle and Return [DNT]"] = {
439402,
},
["Richiamo Cavalcatempesta"] = {
439433,
},
["Residuo Divoratore"] = {
439569,
},
["Discorso con Vanathia"] = {
439805,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe Ingress 1 Taxi"] = {
440512,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe Ingress - FPath Version"] = {
440535,
},
["[DNT] Drop Loot In Place"] = {
440587,
},
["Pink Elekk Aura Cancel"] = {
440686,
},
["Feromoni Fortificanti"] = {
441015,
},
["Feromoni Rancidi"] = {
441019,
441021,
},
["[DNT]Send Event - Ping Kalecgos and Cindrethresh to Walk"] = {
441102,
},
["<DNT> Start Private Conversation"] = {
441509,
},
["Ricordo di Zampaumida"] = {
449777,
},
["[DNT] Summon Monster"] = {
441650,
441712,
441755,
441998,
441999,
447531,
448083,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - Defunct Golem Interact"] = {
441768,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G1 - Final Wave Ready"] = {
441797,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G2 - Final Wave Ready"] = {
441828,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G1 Ping to ZZ Interact"] = {
441831,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G2 Ping to ZZ Interact"] = {
441832,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G4 Ping to ZZ Interact"] = {
441834,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G3 - Final Wave Ready"] = {
441836,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G4 - Final Wave Ready"] = {
441837,
},
["<DNT> Placeholder Text"] = {
442137,
},
["<DNT> Placeholder text"] = {
442160,
},
["Uscita Casuale Vicina"] = {
442361,
},
["Gabbia di Tessitetro"] = {
442457,
},
["11.0 Z2 - Massimo Livello - Climax - PERSONALE - Risvegli Golem da Battaglia"] = {
442937,
},
["Prova Segnale Missione"] = {
443474,
},
["[DNT] Kill Credit Sheep"] = {
443822,
},
["Teleport to Hillside [DNT]"] = {
444006,
},
["Stay a While [DNT]"] = {
1235106,
1240473,
1252763,
},
["<DNT> Start Conversation"] = {
1226931,
},
["[DND]Kill Credit"] = {
445022,
},
["[DNT] Blood Shader"] = {
445499,
},
["[DNT] Despawn Summons"] = {
1263413,
},
["[DNT] Clear Auras"] = {
1251808,
1284517,
},
["<DNT> Area Trigger"] = {
463669,
},
["[DNT] Shine On"] = {
445859,
},
["Abbandono Palla d'Ombra"] = {
446626,
},
["[DNT] Cracker Open Visual"] = {
446795,
},
["<DNT> Test"] = {
447052,
},
["[DNT] Kill Credit Scanner 1"] = {
447449,
},
["[DNT] Kill Credit Scanner 2"] = {
447450,
},
["[DNT] Kill Credit Scanner 3 Containment Break"] = {
447451,
},
["[DNT] Activate Scanner"] = {
447518,
},
["[DNT] Deactivate Scanner"] = {
447536,
},
["Pinzalesta Carnoso"] = {
447969,
},
["Portale: Cavafonda"] = {
474404,
},
["Mostro Spaventoso"] = {
448382,
},
["Teleport to Starting Loc [DNT]"] = {
448423,
1248296,
},
["11.0 Z2 - Max Level - Q8 - PING - Zee-Zee Stationary - Quest Accept Conversation"] = {
448486,
},
["GUR Port (DNT)"] = {
448802,
448806,
},
["[DNT] Ping Haranir"] = {
448951,
},
["Raccolta Effetti Personali Terrigeni"] = {
449150,
},
["Dagran - Verso Venadombra - Accettazione Missione"] = {
449241,
},
["[DNT] Spy Trail"] = {
449408,
},
["Pronto a Scattare"] = {
449538,
},
["[DNT] 11.0 Z1 - Guarding Against Quest Cheaters (RPS)"] = {
449688,
},
["Corveria"] = {
473232,
},
["Roccia Ignea"] = {
450741,
450742,
450744,
},
["[DNT] Grant Kill Credit"] = {
457355,
},
["Pandemonio di Regali"] = {
452188,
},
["Behemoth Oscuro"] = {
451417,
},
["Condotti Abissali"] = {
451802,
},
["Chiave delle Scorribande Rara dell'Adunanza delle Profondità Acquistata"] = {
451846,
},
["Riavvio di Zeta-Zeta della Stazione Energetica"] = {
452088,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Inside Station Conversation 2"] = {
452089,
},
["[DNT] Activate Console"] = {
452426,
},
["[DNT] Deactivate Console"] = {
452427,
},
["[DNT]Dead Red Dragon"] = {
452549,
},
["Water Pulse Trap (DNT)"] = {
452672,
},
["[DNT]Dead Red Dragon Center"] = {
452751,
},
["Call Down Beam Visual"] = {
453033,
},
["Awful [DNT]"] = {
453378,
},
["Poor [DNT]"] = {
453380,
},
["Ok [DNT]"] = {
453382,
},
["Good [DNT]"] = {
453383,
},
["Marchio dell'Eradicatore"] = {
454673,
454677,
},
["Siediti e Ascolta"] = {
453613,
},
["Accordi Radiosi"] = {
454043,
},
["[DNT] Lava Pit Visual"] = {
454284,
},
["Sciame di Skardyn - Impatto al Suolo Carica a Salto"] = {
454678,
},
["Can See Lynx Treasure [DNT]"] = {
454713,
},
["Cat on a Walk [DNT]"] = {
454717,
},
["[DNT] Kill Credit Scanner 3"] = {
454800,
},
["Filo della Corsa"] = {
455092,
},
["[DNT] Collect Page"] = {
455151,
},
["[DNT] Kill Credit Golf Ball"] = {
455208,
},
["[DNT] Bunny Ping"] = {
455235,
},
["[DNT] Deepsflayer Patrol Ping Spell"] = {
455592,
},
["[DNT] Clear Quest - Go Take Candle!"] = {
455880,
},
["[DNT] Collect Fragment"] = {
457197,
},
["[DNT] Unseeming Enemy Active Aura"] = {
457261,
},
["[DNT] Nizrek Trail"] = {
457523,
},
["Sputo di Globi d'Acqua"] = {
457565,
},
["11.0 Z1 - Max Level - Spell - TEST (RPS)"] = {
458495,
},
["Egg Swell (DNT)"] = {
458906,
},
["[DNT] Dome Visuals"] = {
459226,
},
["[DNT] Ritual Summoning VFX"] = {
459298,
},
["[DNT] Lich Spawn Visuals"] = {
459301,
},
["Interruzione Arrampicata"] = {
459357,
},
["Cosmetic - Slime Trash"] = {
459645,
},
["(DNT) Credit for Map Choice"] = {
459967,
},
["Crafting Order - Kill Credit"] = {
460118,
},
["[DNT] Activate Dummy Scanner"] = {
460318,
},
["[DNT] Deactivate Dummy Scanner"] = {
460319,
},
["Teleport to Station [DNT]"] = {
460650,
},
["Splendore"] = {
460972,
},
["Teleport to Undermine [DNT]"] = {
461277,
},
["Create Pamphlet [DNT]"] = {
461445,
},
["Lettura Opuscolo"] = {
461448,
},
["Scintilla dei Retaggi"] = {
462005,
},
["Dardo di Scheggia Gelida"] = {
462006,
},
["[DNT][DNT] Remove Mail Aura"] = {
462013,
},
["Dardo Uncinato"] = {
462017,
},
["[DNT] Thoughtful Pursuits - Give Crystal Ocular Lenses"] = {
462420,
},
["[DNT] Thoughtful Pursuits - Give Thought Calculating Apparatus"] = {
462446,
},
["[DNT] Thoughtful Pursuits - Give Downy Helmet Liner"] = {
462448,
},
["Miccetta"] = {
462733,
},
["Inside Bay - Teleport to Pipe 1 [DNT]"] = {
463239,
},
["[DNT] Collect Projection"] = {
463292,
},
["[DNT] Grant Talent"] = {
463326,
},
["Rianimatore Roccioso"] = {
463623,
463947,
1216896,
},
["Soglia della Visuale"] = {
463508,
},
["Tempo Frammentato"] = {
464041,
},
["Completamento Incantesimo Gli Oggetti più Belli"] = {
464045,
},
["[DNT][DNT] Rep with Meerah"] = {
464069,
},
["[DNT][DNT] Reset Rep with Meerah"] = {
464077,
},
["[DNT] Floating Projections Jumpad Visuals"] = {
464167,
},
["[DNT] Stay Awhile"] = {
1286646,
},
["Differenziazione Elettromagnetica"] = {
464589,
465453,
},
["[DNT] Burning Oil"] = {
464977,
},
["Tributo di Sangue"] = {
1306727,
},
["Impostazione Dati"] = {
465259,
465260,
469068,
472943,
474254,
1219674,
1220451,
1220452,
1220453,
1225241,
1226447,
},
["Aspiratore d'Animum"] = {
465336,
1221227,
1249897,
1249905,
},
["[DNT]Ping Alveria to Fight"] = {
466645,
},
["Contributo alla Cavità Vibrante"] = {
465565,
},
["Contributo alle Fognature"] = {
465572,
},
["Contributo all'Antro Inondato"] = {
465574,
},
["[DNT][DNT] Rep with Flynn"] = {
465673,
},
["Evocazione: Iena Miserabile"] = {
465711,
},
["Evocazione: Uccello Cadaverico"] = {
465712,
},
["Dummy plant attack"] = {
465852,
},
["name :D"] = {
466082,
},
["[DNT] Lightning Floor Visuals"] = {
466120,
1225007,
},
["Prendere il Comando"] = {
466433,
},
["[ph] Detonate Bomb"] = {
466497,
},
["[DNT]Cancel Faerin Summon After Fight"] = {
466705,
},
["Dio Antico"] = {
466712,
467277,
467284,
472348,
1237902,
},
["Dispositivo N.U.C.U.L.A.R.E."] = {
467516,
471518,
},
["[DNT] Push Loot: Decoded Notes"] = {
467039,
},
["Aliante Sperimentale"] = {
467295,
},
["[DNT] Tracking Quest: Learn where to go"] = {
468126,
},
["[DNT] Tracking Quest: Learn Cooktholomew's Real Name"] = {
468127,
},
["[DNT] Push Loot: Case Notes for Pirate Gastronomy"] = {
468130,
},
["Balloon Burst (DNT)"] = {
468718,
1213237,
1213262,
1213264,
1213265,
1213266,
1213267,
1213293,
1213294,
1213295,
1213296,
},
["[DNT] Push Loot: Lost & Found Chest"] = {
468742,
},
["[DNT] Abandoned Quest: Lost & Found"] = {
468937,
},
["[DNT] Remove Item: Well-Worn Journal"] = {
468992,
},
["[DNT] Remove Item: Jade Amulet"] = {
469007,
},
["[DNT] Remove Item: Potion Bottle"] = {
469013,
},
["[DNT] Remove Item: Mechanical Mouse"] = {
469018,
},
["[DNT] Remove Item: Ivory Locket"] = {
469019,
},
["[DNT] Tracking Quest: Learn Where Cooktholomew Bunked from Kelsey"] = {
469419,
},
["[DNT] Tracking Quest: Learn Where Cooktholomew Bunked from Mrs.G"] = {
469423,
},
["Troppo Entusiasmo..."] = {
469662,
},
["[DNT] Blood Stain Visual"] = {
469826,
},
["Give Lime [DNT]"] = {
469973,
},
["Ammazzapulci"] = {
470238,
},
["A tutta velocità!"] = {
470253,
},
["Gallywix"] = {
1223277,
1223363,
1223393,
1223406,
1223408,
1225712,
1225720,
1225721,
1225722,
1229312,
},
["Nucleo Meccanico di Goblin"] = {
470674,
},
["<DNT> Knockback"] = {
470751,
},
["Missioni completate"] = {
471360,
},
["Sparizione Drone"] = {
471410,
},
["Dissoluzione del Marchio"] = {
471499,
},
["[DNT] Ambush Jump"] = {
471540,
},
["Esplorazione Fasica"] = {
1232207,
},
["Sguardo di Xal'atath"] = {
471606,
471635,
471641,
472453,
472463,
472471,
472472,
472492,
472493,
},
["Raffica Celestiale"] = {
472881,
1214831,
},
["[DNT] Biker Weapons Destroyed Kill Credit"] = {
471639,
},
["Scala 95-105%"] = {
471891,
},
["[DNT] Ping Bargus"] = {
472690,
},
["[DNT][DNT] Desolace Credit Check"] = {
472205,
},
["[DNT] Geological Report"] = {
473301,
},
["[DNT] Technician Report"] = {
473305,
},
["[DNT] Botanical Report"] = {
473306,
},
["Dispersore di Feromoni"] = {
473352,
474033,
},
["Portale: Marche Occidentali"] = {
473366,
},
["Campo Minato"] = {
473415,
},
["Accensione Console - LancioIA"] = {
473749,
},
["Usa Forza - LancioIA"] = {
473783,
},
["Posizionamento Matrice di Difesa del Vuoto"] = {
473917,
},
["[DNT]Void Wall"] = {
474358,
},
["[DNT] Knockup Hole Cosmetics"] = {
474409,
},
["[DNT] zzVO - Test"] = {
474445,
},
["Famiglio Solitario"] = {
474747,
474751,
},
["[DNT] Ping Nearby"] = {
1214074,
1223228,
1237126,
},
["[DNT] Conveyor Area Trigger Visual"] = {
1213468,
1213472,
1213475,
},
["Presenza Spirituale"] = {
1213779,
1213780,
1250990,
1265128,
},
["Learn Warband Scene Test"] = {
1214228,
},
["Arthas Transform [DNT]"] = {
1214456,
},
["Amplificatore del Nucleo Meccanico"] = {
1216035,
1216036,
},
["Push Test (DNT)"] = {
1215069,
},
["RTC - Cancel All Player Actions (DNT)"] = {
1215070,
},
["Lanamuschio Spento"] = {
1215759,
},
["Megamagnetizzazione"] = {
1216504,
},
["[DNT] Party Zone Visual - White"] = {
1216715,
},
["[DNT] Oil Canister Soak Visual"] = {
1216736,
},
["[DNT] Party Zone Visual - Rainbow"] = {
1216766,
},
["Pulsar del Vuoto"] = {
1216821,
},
["Ricordi di Eitrigg"] = {
1217534,
},
["Zona d'Espulsione"] = {
1224082,
},
["[DNT] Ballista Missiles"] = {
1218602,
},
["Inserzionista dell'Oasi"] = {
1219196,
},
["Q4 Complete [DNT]"] = {
1219259,
},
["Pompous Mage Add Name Override Refresh [DNT]"] = {
1219335,
},
["VFX"] = {
1219495,
},
["Enter Phase Diving"] = {
1219692,
},
["Exit Phase Diving"] = {
1219701,
1233909,
},
["11.2.7 - Horde Housing District - Test Endeavor - Reset Gather Quest - (JKM)"] = {
1220374,
},
["Protocollo: Epurazione"] = {
1224420,
},
["[DNT] Eject Landro"] = {
1221737,
},
["Ping Aggro (DNT)"] = {
1221229,
1238237,
1244207,
1246620,
1249283,
1249320,
1270884,
1286466,
},
["Ping Fans (DNT)"] = {
1221346,
},
["Ping Fans Start (DNT)"] = {
1221349,
},
["Onboarding Training Spell Grants Kill Credit (DAS)"] = {
1221682,
},
["Onboarding Training Spell Starts Convo (DAS)"] = {
1221723,
},
["Onboarding Training Spell Starts Convo and Kill Credit (DAS)"] = {
1222790,
},
["RTC Complete [DNT]"] = {
1223142,
1224207,
1235137,
},
["Teleport to Eagle Temple [DNT]"] = {
1223836,
},
["Inside Cave [DNT]"] = {
1223864,
},
["[DNT] Lightning Torrent Precast Area Trigger Visual"] = {
1224439,
},
["Assalto degli Zergling"] = {
1224657,
},
["Riserva di Fiato"] = {
1224700,
1271613,
1271614,
1271615,
1289396,
},
["Scelta Zona"] = {
1225400,
},
["Distorsione di Fase"] = {
1232328,
1247601,
},
["Cancel Scene 01 (DNT)"] = {
1225422,
},
["Cancel Guardian (DNT)"] = {
1225432,
1225609,
1294104,
},
["Abandon Q08 (DNT)"] = {
1225433,
},
["Cammino della Visione"] = {
1280882,
},
["Pescatore dell'Abisso"] = {
1225598,
},
["[DNT] Kid Reading Map"] = {
1225959,
},
["Viscidume Vorace"] = {
1225974,
1303526,
},
["Visione Titanica"] = {
1226323,
1226328,
1226338,
},
["[DNT] Q02ab Turn In Event"] = {
1227027,
},
["Ping Leona - Ramon'ta Sconfitto"] = {
1227575,
},
["Scala 200-300%"] = {
1227630,
},
["Cancel combat target (DNT)"] = {
1227646,
},
["Inseguitore Bersaglio Rovescio"] = {
1227698,
},
["Prey Hunt Meter - Periodic Aura [DNT]"] = {
1227769,
1230202,
1231637,
},
["Invasioni dall'Aldilà"] = {
1227786,
},
["Nessuna Sfida"] = {
1227787,
},
["Scoria del Rituale"] = {
1227951,
1227952,
1227953,
},
["Slegato"] = {
1227956,
},
["Vuoto Vorace"] = {
1228182,
},
["Prey Hunt Meter - Proc Trigger [DNT]"] = {
1228514,
1230259,
1231643,
},
["Iride Focalizzante Prismatica"] = {
1252411,
},
["Event send if Condition Met and Cancel Timepiece Aura [DNT]"] = {
1230591,
},
["Bombavuota - Annullamento"] = {
1230622,
},
["Scala 105-130%"] = {
1231038,
},
["Energia Slegata"] = {
1231043,
},
["Enemy Aura Test"] = {
1231089,
},
["Ping the Void Elf for Credit and Clone Scene"] = {
1232319,
},
["Kal'shin"] = {
1232635,
},
["Segnale ad Arator: Supporto Elfi del Vuoto"] = {
1232531,
},
["Recupero Tecnologia Rubata"] = {
1232984,
},
["Deposito Informazioni Sicure a Controllo Ottimale"] = {
1233261,
},
["Test Spell (BJS)"] = {
1233420,
},
["Lavorazione Legname"] = {
1233580,
},
["Scambio Bacche"] = {
1233612,
},
["Wind Visual"] = {
1233875,
},
["Persuasione alla Copertura per Mascotte"] = {
1234072,
},
["[DNT] Cosmetic Plant"] = {
1234218,
},
["11.2 Delves - Kobolds01 - V04 - Void Bubble: Spell Visual (Hufton)"] = {
1234296,
},
["Cancel Scene 02 (DNT)"] = {
1234829,
},
["Cancel Scene 03 (DNT)"] = {
1234838,
},
["[DNT] End Run"] = {
1315703,
},
["Misure Ingegnose"] = {
1235067,
},
["Complete Q08 (DNT)"] = {
1235051,
},
["Navale"] = {
1235081,
},
["Cancel All Scenario Auras [DNT]"] = {
1235285,
},
["[DNT] Ccsmetic Fire"] = {
1235695,
},
["Pilone Eterico"] = {
1235778,
1235835,
},
["Schieramento Difese"] = {
1236096,
1236113,
1236114,
1236117,
},
["Tracking Quest (DNT)"] = {
1236533,
},
["[DNT] Phased Souls"] = {
1237927,
},
["Captured Cultist (DNT)"] = {
1239163,
},
["Apprendi Giocattolo: Eco di Xal'atath, Lama dell'Impero Nero"] = {
1239110,
},
["Eruzione Cromatica"] = {
1239387,
},
["[DNT] In Plot"] = {
1239847,
},
["Ping Paladin (DNT)"] = {
1240039,
},
["[DNT] Is in OC Delve"] = {
1240093,
},
["Piastra Eterea"] = {
1241382,
},
["Teletrasporto: Portale Tremolante"] = {
1241112,
},
["[DNT] Modify Gravity"] = {
1241422,
},
["11.2 - Renown - Renown UI Unlock"] = {
1241660,
},
["12.0 Delves - DevouringHost01 - V01 - Ballista: Interact (Hufton)"] = {
1242183,
},
["12.0 Delves - DevouringHost01 - V01 - Ballista: Part 3 Interact (Hufton)"] = {
1242369,
},
["12.0 Delves - DevouringHost01 - V01 - Barricade: Part 3 Interact (Hufton)"] = {
1242370,
},
["Ping Abandon (DNT)"] = {
1242417,
},
["Segnale ad Arator: Ritorno dalle Missioni"] = {
1242544,
},
["[DNT] Reuse Me"] = {
1242624,
},
["Benedizione: Mercante del Branco della Vittoria"] = {
1273359,
},
["Benedizione: Mercante del Branco della Caccia"] = {
1273360,
},
["Benedizione: Mercante del Branco del Fuoco"] = {
1273361,
},
["Benedizione: Mercante del Branco della Guerra"] = {
1273362,
},
["Teletrasporto Fasico"] = {
1243437,
1243438,
1243439,
1243441,
1243442,
1243444,
1243445,
1250106,
},
["[DNT] AICast - Phase-Port"] = {
1243878,
1243884,
1243886,
1243888,
1243889,
1243891,
1243895,
1243896,
},
["Kristy Test"] = {
1244185,
},
["Pipe Test Repro"] = {
1244375,
},
["[DNT] Luke Test AT Create"] = {
1244968,
},
["[DNT] Ping Blooming Corpse"] = {
1245133,
},
["Dispositivo Arcano Improvvisato"] = {
1245134,
1283899,
1284488,
},
["Pipe Test Repro Copy 1"] = {
1245401,
},
["Pipe Test Repro Copy 2"] = {
1245403,
},
["[DNT] K'aresh Fox Noise"] = {
1245435,
},
["[DNT] Culling Malganis Convo Trigger - Conversation"] = {
1245533,
},
["[DNT] Culling Malganis Convo Trigger"] = {
1245534,
},
["Estratto Straziante"] = {
1252451,
},
["Trasferimento Set d'Azioni su Visitatore Meccagnomo"] = {
1246311,
},
["Dream Burst - Periodic [DNT]"] = {
1246650,
},
["Tè di Fioranima"] = {
1246776,
},
["Freccia Straziante"] = {
1247197,
},
["Protetto dalla Natura"] = {
1247255,
},
["Tamburo dei Legami Rinnovati"] = {
1247625,
1247626,
1247627,
1247628,
},
["11.2 Delves - Ethereals01 - V03 - Energy Pipe: Uninteractable Script (Hufton)"] = {
1247906,
},
["[DNT] Cancel Trail 01"] = {
1248110,
},
["[DNT] Cancel Trail 02"] = {
1248202,
},
["[DNT] Cancel Trail 03"] = {
1248203,
},
["[DNT] Cancel Trail 04"] = {
1248204,
},
["Moneta Fortunata"] = {
1248971,
},
["[DNT] Waves On"] = {
1301745,
},
["[DNT] Cosmetic AreaTrigger"] = {
1249598,
},
["Valeera Test Add Rep"] = {
1249855,
},
["Teleport to Docks Start[DNT]"] = {
1249976,
1290057,
},
["Pieno di Anguille Elettriche"] = {
1250406,
},
["[DNT] Release Eel Missile"] = {
1250496,
},
["[DNT] Summon Cosmetic Eel"] = {
1250497,
},
["Ping Repeat Path (DNT)"] = {
1250649,
},
["Spuntino"] = {
1250723,
},
["Cancel {DNT}"] = {
1251117,
},
["Teletrasporto del Vuoto"] = {
1255858,
},
["Esemplari di Difesa"] = {
1251344,
},
["Mal di Testa"] = {
1251622,
},
["Visione di Russula"] = {
1251679,
},
["Matrice Protettiva della Pietra del Vuoto"] = {
1252022,
},
["Chiusura Tomo"] = {
1252088,
},
["Ping RP (DNT)"] = {
1252113,
1269293,
1269295,
1269299,
1271670,
},
["Aspiratore Biologico"] = {
1252799,
},
["Rosato Ridente di Sheri"] = {
1253300,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Circle Visual"] = {
1254047,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Hide - Circle Visual"] = {
1254049,
},
["Collasso della Singolarità"] = {
1254159,
},
["Raccolta Bacca"] = {
1254962,
},
["Proiezione di Fiamma"] = {
1255547,
},
["[DNT] Player Count Threshold 01 - Cancel"] = {
1256072,
},
["[DNT] Player Count Threshold 02 - Cancel"] = {
1256073,
},
["[DNT] Player Count Threshold 03 - Cancel"] = {
1256074,
},
["[DNT] Player Count Threshold 04 - Cancel"] = {
1256075,
},
["[DNT] Player Count Threshold 05 - Cancel"] = {
1256076,
},
["[DNT] Harbinger Conversation"] = {
1256250,
},
["[DNT] Harbinger Cover"] = {
1256251,
},
["[DNT]  About the Radiant Song Conversation"] = {
1256264,
},
["Nullonda"] = {
1256629,
},
["[DNT] Arrival in Dornegal/Coreway Conversation"] = {
1256332,
},
["[DNT]  Post echoes of compassion/Pre-Rookery Conversation"] = {
1256343,
},
["[DNT] Post Rookery Nerubian attack conversation"] = {
1256347,
},
["[DNT] To Taelloch"] = {
1256361,
},
["[DNT] Next Move/Find the Foreman"] = {
1256362,
},
["[DNT] Highspeakers Secret/Into the Machine"] = {
1256363,
},
["[DNT] Ringing Deeps Ending"] = {
1256516,
},
["[DNT] To Mereldar"] = {
1256529,
},
["[DNT] Pre Rise of the Reckoning"] = {
1256532,
},
["[DNT] to the Weaver's lair conversation"] = {
1256536,
},
["[DNT] back to Dornegal conversation"] = {
1256541,
},
["[DNT] Ansurek 2.5d"] = {
1256659,
},
["[DNT] Ansurek Story mode conversation"] = {
1256675,
},
["[DNT] Pre Boardroom Cinematic"] = {
1256719,
},
["[DNT] Post Boardroom Cinematic"] = {
1256720,
},
["[DNT] To K'aresh Conversation"] = {
1256724,
},
["[DNT] To Reshii Ribbons Conversation"] = {
1256728,
},
["DNT - Kill Credit"] = {
1256731,
},
["[DNT] More Reshii Ribbons Conversation"] = {
1256733,
},
["[DNT] Manipulated Wastelander Conversation"] = {
1256745,
},
["[DNT] Like a Knife Through Aether Conversation"] = {
1256756,
},
["Template - Trinket - Use"] = {
1256791,
},
["Dono di Aln'sharan"] = {
1256801,
},
["Raccolta Portabene"] = {
1257162,
},
["[DNT] Summon Drust Native Female"] = {
1257205,
},
["[DNT] Summon Drust Realm Monster"] = {
1257174,
1257201,
},
["[DNT] Pre Dawntower Conversation"] = {
1257594,
},
["[DNT] Post Rise of the Reckoning"] = {
1257645,
},
["[DNT] Post Into a Skittering City conversation"] = {
1257659,
},
["Housing Teleport (DNT)"] = {
1263365,
},
["Ricompensa Portabene"] = {
1258346,
},
["[DNT] Teleport to Seeker Waiting Room"] = {
1260595,
},
["[DNT] Teleport to Tower Entrance"] = {
1260600,
},
["[DNT] Teleport to Hider Start"] = {
1260621,
},
["Bolla del Factotum"] = {
1260809,
1260815,
},
["Segnale a Leona - Voracius Sconfitto"] = {
1261722,
},
["[DNT] Death of Hakkar Convo Trigger - Conversation"] = {
1261819,
},
["[DNT] Death of Hakkar Convo Trigger"] = {
1261820,
},
["[DNT] End Convo Trigger - Conversation"] = {
1261855,
},
["[DNT] Q05 End Convo Trigger"] = {
1261856,
},
["Kaiju Egg Visual"] = {
1261924,
},
["[DNT] WQ 12 - Completion"] = {
1261977,
},
["[DNT] Ping End Leona"] = {
1262027,
},
["Aggiunta Petali di Sangue alla Mistura"] = {
1262104,
},
["Decorating Mode (DNT)"] = {
1263381,
},
["Seme Leggermente Brillante"] = {
1263648,
},
["Misterioso"] = {
1263918,
},
["Cosmetic - Unicorn Bunny"] = {
1264081,
},
["Aiuto di Nalorakk"] = {
1264172,
1266573,
1266574,
},
["Scala 50-150%"] = {
1264218,
},
["Vehicle Touchdown [DNT]"] = {
1264313,
},
["Guadagno di Reputazione"] = {
1264371,
},
["[DNT] Chest Looted Event"] = {
1264814,
},
["Distruzione del Buco"] = {
1265978,
},
["12.0 Devourer - LLS - Q06 - Leona Returns Conversation + Scene"] = {
1266259,
},
["Skybridge Air Defense (DNT)"] = {
1266276,
1266277,
},
["Teletrasporto: dalla Torre d'Addestramento Ammantamento e Cattura"] = {
1266422,
},
["Teletrasporto: alla Torre d'Addestramento Ammantamento e Cattura"] = {
1266429,
},
["[DNT] Summon Sparring Partner"] = {
1266588,
},
["[DNT] Clear Hole 1"] = {
1266567,
},
["[DNT] Ping Past Amani"] = {
1266569,
},
["[DNT] Clear Hole 2"] = {
1266575,
},
["[DNT] Clear Hole 3"] = {
1266576,
},
["Aiuto di Akil'zon"] = {
1266613,
},
["Aiuto di Jan'alai"] = {
1266615,
},
["[DNT] Ping Child"] = {
1266639,
},
["Uovo del Pozzo Solare"] = {
1266795,
},
["Respiro di Jan'alai"] = {
1269342,
1273039,
1275803,
1306269,
},
["[DNT] Teleporting"] = {
1267156,
},
["Aura Visuale della Crepa"] = {
1268951,
},
["[DNT] Ping Big Mon"] = {
1268991,
},
["[DNT] Vulpera Squad Spawner Spell"] = {
1269075,
},
["[DNT] Double Charge Generic"] = {
1269114,
},
["[DNT] Aelric Puppetshow conversation"] = {
1269941,
},
["[DNT] Ping Combat Leona"] = {
1271238,
},
["Vortice Stellare"] = {
1272603,
},
["Viveri della Tempesta del Vuoto"] = {
1272997,
},
["Oggetti Essenziali di Livello Massimo"] = {
1272998,
},
["Mod Scale 90-110% + Illusion Cosmetic"] = {
1273079,
},
["Cimeli di Atal'aman: Faretra"] = {
1273365,
},
["Raccolta Incenso"] = {
1276079,
},
["Esplosione del Vittorioso"] = {
1276175,
},
["Esplosione dell'Assalitore"] = {
1276176,
},
["Esplosione del Berserker"] = {
1276180,
},
["12.0 [DNT] OLD (JKP)"] = {
1276290,
},
["[DNT] Anu'shalla, Shadow's Guidance Unlocked"] = {
1276806,
},
["Ricaduta Velenosa"] = {
1277665,
1277666,
},
["Guida di Lindormi"] = {
1284818,
},
["(DNT) Post Arcantina TLS Event"] = {
1278760,
},
["12.1 Delves - Fungarians03 - V04 - Intro NPC: Interact Spell"] = {
1279112,
},
["[DNT] Voidling Shader"] = {
1279439,
},
["[DNT] 12.0 Prey First Four Hunts Bonus Anguish"] = {
1279779,
},
["Scintille Floreali"] = {
1280273,
},
["[DNT] Build Hex Brazier"] = {
1280303,
},
["Dilagazione Tossica"] = {
1291497,
},
["[DNT] On Complete"] = {
1280920,
},
["[DNT] Ping Ambush"] = {
1281122,
},
["Teletrasporta al Trespolo dei Maestri."] = {
1281818,
1281819,
},
["Housing - Area Trigger Visuals - Medium Plot"] = {
1282351,
},
["Fontana del Serpente d'Ombra"] = {
1283829,
},
["Fontana del Serpente di Fuoco"] = {
1283830,
},
["Fontana del Serpenti di Sangue"] = {
1283831,
},
["[DNT] Collected one lost animal"] = {
1285004,
},
["[DNT] Remove collected one lost animal aura"] = {
1285009,
},
["Continua"] = {
1285473,
},
["Esaminato"] = {
1285677,
},
["Evocazione: Spettri"] = {
1285973,
},
["Play movie [DNT]"] = {
1286104,
1286122,
1286160,
1298000,
},
["Generator - Aqir Larva - Mature Action Set"] = {
1286245,
},
["[DNT] Ping Memory Amani"] = {
1286666,
},
["Annulla Teletrasporto in Salvo"] = {
1287093,
},
["[DNT] Ping Amani at Battle Start"] = {
1287169,
},
["Teleport Normal (DNT)"] = {
1287348,
1287349,
},
["Teleport Far Away (DNT)"] = {
1287352,
},
["Nome Casuale"] = {
1287698,
},
["Mercante del Vicinato"] = {
1287729,
1287783,
},
["Gemelle"] = {
1288046,
},
["[DNT] Diver - Fresh Start"] = {
1288215,
1288216,
1288220,
},
["[DNT] Cast spells"] = {
1288516,
1289567,
1289571,
1289578,
},
["[DNT]Fire Pyre"] = {
1289219,
},
["Barriera Velenosa"] = {
1289294,
},
["Locate Prey Cancel [DNT]"] = {
1289418,
1329160,
},
["[DNT] Aol'ggin to Tekkan - After Wave"] = {
1289525,
},
["Ghermitore di Anime"] = {
1290327,
1290627,
1290630,
},
["[DNT] Area Visuals"] = {
1290391,
1290461,
1290465,
},
["[DNT] Void Creature Portal Pointer"] = {
1290781,
},
["Gelo Perforante"] = {
1297952,
},
["Zolla di Primarfungo"] = {
1297800,
},
["[DNT] PushLoot + Cancel Participation Aura"] = {
1292676,
1299108,
},
["[DNT] Summon Canoe"] = {
1294113,
},
["[DNT] Item Create"] = {
1294042,
},
["DNT 12.0.5 Event - Prop Hunt - Seeking - Ability - 2 - Dispel Magic - NEW TEST Impact"] = {
1294521,
},
["[DNT] Ping Target"] = {
1294956,
},
["occhio"] = {
1296968,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Missile Impact"] = {
1297113,
},
["Cate Test Damage"] = {
1297214,
},
["[DNT] Cancel Override - Infuse With Void (JTL)"] = {
1297593,
},
["Strana Forma di Dundun"] = {
1297821,
},
["Play Conversation then launch scenario [DNT]"] = {
1298002,
},
["Seamless Test (DNT)"] = {
1299126,
1299131,
},
["[DNT] Ritual Barrier Visual"] = {
1299263,
},
["[DNT] Lost Arvillo Event"] = {
1300133,
},
["Sputo Energizzato"] = {
1300400,
},
["Promotore della Taverna"] = {
1301172,
},
["Codice Corrosivo"] = {
1301269,
},
["[DNT] Corruption Aura"] = {
1301553,
},
["12.1 Curse Surge - Ritual Pole 3 Active - 1. Area Trigger Create"] = {
1301819,
},
["12.1 Curse Surge - Ritual Pole 2 Active - 1. Area Trigger Create"] = {
1301822,
},
["12.1 Curse Surge - Ritual Pole 1 Active - 1. Area Trigger Create"] = {
1301826,
},
["[DNT] Generic - Cosmic - Void Cosmic Shield"] = {
1303073,
1303074,
},
["[DNT] Test Transfer 02"] = {
1303464,
},
["[DNT] Test Transfer 03"] = {
1303465,
},
["[DNT] Void Cosmic Shield"] = {
1303888,
},
["Leave Vehicle - Teleport - Cancel Aura [DNT]"] = {
1304728,
1318543,
},
["Set: Stoffa del Guerrafondaio Velenoso"] = {
1305268,
},
["Set: Cuoio del Guerrafondaio Velenoso"] = {
1305269,
},
["Set: Maglia del Guerrafondaio Velenoso"] = {
1305270,
},
["Set: Piastre del Guerrafondaio Velenoso"] = {
1305271,
},
["Portata Scala"] = {
1306263,
},
["Amuleto di Naj'kula"] = {
1306656,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 01 Complete"] = {
1308417,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 02 Complete"] = {
1308421,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 03 Complete"] = {
1308422,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 04 Complete"] = {
1308423,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 05 Complete"] = {
1308424,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 06 Complete"] = {
1308425,
},
["Gelo Rinvigorente"] = {
1308624,
},
["Crescita Gigante - 300%"] = {
1308642,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Character - Final Boss Kill"] = {
1309365,
},
["Rimozione Scene"] = {
1310351,
},
["[DNT] Cancel Jeytha Aura"] = {
1310537,
1310538,
1310539,
1310540,
1310541,
1310542,
},
["Colpo Laterale"] = {
1311848,
1311849,
},
["Rilascio Anima"] = {
1314358,
},
["[DNT] Shared Entrance Tooltip - Normal"] = {
1315274,
},
["[DNT] Kindo Fanfare"] = {
1315424,
},
["[DNT] Periodic Eye Spawn"] = {
1315762,
},
["[DNT] Abandon Vehicle and Teleport (AOC)"] = {
1316300,
},
["[DNT] Clear Interact Blocker"] = {
1316320,
},
["[DNT] 12.1.5 Labyrinth - (1) Door - Final Boss Room - Chamber Counter - Visual - 1)"] = {
1316867,
},
["[DNT] 12.1.5 Labyrinth - (2) Door - Final Boss Room - Chamber Counter - Visual - 2)"] = {
1316882,
},
["[DNT] 12.1.5 Labyrinth - (3) Door - Final Boss Room - Chamber Counter - Visual - 3)"] = {
1316883,
},
["[DNT] 12.1.5 Labyrinth - (4) Door - Final Boss Room - Chamber Counter - Visual - 4)"] = {
1316884,
},
["[DNT] 12.1.5 Labyrinth - (5) Door - Final Boss Room - Chamber Counter - Visual - 5)"] = {
1316885,
},
["[DNT] 12.1.5 Labyrinth - (6) Door - Final Boss Room - Chamber Counter - Visual - 6)"] = {
1316886,
},
["[DNT] 12.1.5 Labyrinth - (7) Door - Final Boss Room - Chamber Counter - Visual - 7)"] = {
1316887,
},
["[DNT] 12.1.5 Labyrinth - (8) Door - Final Boss Room - Chamber Counter - Visual - 8)"] = {
1316888,
},
["[DNT] 12.1.5 Labyrinth - (9) Door - Final Boss Room - Chamber Counter - Visual - 9)"] = {
1316889,
},
["[DNT] Shared Entrance Tooltip - Veteran"] = {
1320663,
1320664,
1320665,
},
["[DNT] 12.1.5 Labyrinth - Door - Area Trigger - Dummy - ZGS"] = {
1322161,
},
["12.1.5 Kithix - Campaign - Epilogue - Lor'themar Zul'jarra Convo (AS)"] = {
1301309,
},
["12.1.5 Kithix - Campaign - Epilogue - What the World Sees - Turn In (AS)"] = {
1302513,
},
["[DNT] Golly Chest Ride Vehicle"] = {
1315365,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
