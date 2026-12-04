local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "itIT" then return end

local spells = {
["Glifo - Salvatore Sfolgorante"] = {
211829,
225560,
},
["Salvatore Sfolgorante"] = {
211830,
},
["Mano d'Argento"] = {
211838,
211842,
216318,
},
["Bomba di Vilfuoco"] = {
211840,
211841,
211843,
211844,
211847,
211849,
211891,
211894,
211895,
211896,
217785,
217786,
217787,
217788,
219638,
},
["The Wrath of Azshara: Tidestone of Golganneth Scale & State Visual"] = {
211850,
},
["Guardia Tetra"] = {
211861,
211864,
},
["Tomba del Distruttore di Tyr"] = {
211862,
211867,
},
["Cosmetic - Falling Rocks"] = {
211871,
},
["Detonazione Purificazione"] = {
211878,
213403,
},
["Soffio della Serpe"] = {
211879,
211886,
},
["Chiusura Fenditura Distorcente"] = {
211883,
},
["Grosso Gancio"] = {
211885,
},
["Asportato"] = {
211887,
},
["Demonology Skull Visual"] = {
211888,
},
["Strofinio"] = {
211897,
211907,
211948,
271691,
272097,
288850,
305476,
},
["Glifo - Occhio dell'Inquisitore"] = {
211899,
225554,
},
["Occhio dell'Inquisitore"] = {
211900,
386389,
},
["Conversation: Use the Bloodstone"] = {
211902,
},
["Evocazione: Thurox"] = {
211908,
},
["Glifo - Occhio del Demone"] = {
211910,
},
["Occhio del Demone"] = {
211911,
},
["Evocazione: Trappola della Runa Magica"] = {
211922,
263087,
},
["Evocazione: Scintilla Distorcente"] = {
211923,
},
["Reverse Cast Summon Warp Spark"] = {
211924,
},
["Bonus Kill Credit Credit: Survey Says..."] = {
211925,
},
["Trappola della Runa Magica"] = {
211928,
263089,
},
["Divoratore Quantistico"] = {
211929,
211930,
},
["Sogno Antico"] = {
211935,
211939,
216512,
216516,
},
["Lancio Roba"] = {
211950,
},
["Item - Shaman T19 Elemental 2P Bonus"] = {
211951,
},
["Aluneth"] = {
211954,
},
["Lancio Libro"] = {
211958,
233489,
316716,
473512,
1239289,
},
["Item - Shaman T19 Elemental 4P Bonus"] = {
211963,
},
["Conversation - Sisters"] = {
211966,
},
["Carry Loot"] = {
211968,
},
["PH - Rampage Fury Generation On Hit"] = {
211969,
211971,
},
["Kit da Birraio"] = {
211972,
211973,
},
["Tocco Svincolato"] = {
211976,
211989,
},
["Consegna Semi"] = {
211977,
},
["Azuregos Elf Form Prevention Aura"] = {
211978,
},
["Cancel Azuregos Elf Form Prevention Aura"] = {
211979,
},
["Vincolo Tonante"] = {
211985,
},
["Item - Shaman T19 Enhancement 2P Bonus"] = {
211987,
},
["Item - Shaman T19 Enhancement 4P Bonus"] = {
211988,
},
["Essenza Svincolata"] = {
211990,
},
["Item - Shaman T19 Restoration 2P Bonus"] = {
211992,
},
["Item - Shaman T19 Restoration 4P Bonus"] = {
211993,
},
["Lancio Coperta"] = {
211995,
},
["Conversation - TH - Stage 4"] = {
211998,
},
["Lancio Torta"] = {
211999,
370616,
370937,
},
["Lancio Furiatonante, Lama Benedetta del Vento Eterno"] = {
212001,
},
["Item - Warlock T19 Affliction 2P Bonus"] = {
212002,
},
["Item - Warlock T19 Affliction 4P Bonus"] = {
212003,
},
["Item - Warlock T19 Demonology 2P Bonus"] = {
212005,
},
["Lancio Lame da Guerra di Azzinoth"] = {
212006,
},
["Item - Warlock T19 Demonology 4P Bonus"] = {
212007,
},
["Lancio Stivale"] = {
212008,
261017,
},
["Titanassalto"] = {
212009,
212010,
212011,
212012,
212013,
},
["Item - Warlock T19 Destruction 4P Bonus"] = {
212017,
},
["Item - Warlock T19 Destruction 2P Bonus"] = {
212018,
},
["Abbraccio del Caos"] = {
212019,
},
["Esplosione Caricata"] = {
212031,
342204,
370454,
370455,
},
["Assalto Ardimentoso"] = {
212033,
},
["Trucchetti"] = {
212035,
212150,
213995,
},
["Decal Test"] = {
212038,
247241,
247244,
},
["Cura Compagno dell'Alleanza"] = {
212041,
},
["Trasformazione Barile"] = {
212042,
218902,
},
["Cura Compagno dell'Orda"] = {
212043,
},
["Divoramento di Aluneth"] = {
212044,
212220,
228421,
},
["Vapori Curativi"] = {
212047,
212049,
212053,
},
["Visione Ancestrale"] = {
212048,
1309117,
},
["Empyrean Door Conversation"] = {
212052,
},
["Empyrean Rotunda Conversation"] = {
212055,
},
["Lame Avvelenate"] = {
212061,
212064,
389243,
409483,
409587,
},
["Nuovo Sangue"] = {
212062,
},
["Effetto Rituale"] = {
212066,
},
["Trattamento Scottature"] = {
212067,
212068,
221989,
},
["Potenziamento Temporale"] = {
212074,
392659,
},
["Bomba del Bombarolo"] = {
212075,
212122,
},
["Spirito Rapito"] = {
212078,
212120,
},
["Storm Channel w/ Lightning - Cosmetic"] = {
212079,
},
["Enter Building Conversation"] = {
212080,
},
["Affari Disonesti"] = {
212081,
213985,
354825,
354827,
},
["Vildevastazione"] = {
212084,
212105,
212106,
320639,
333105,
333110,
333120,
346502,
346503,
393831,
393834,
1227117,
1227119,
},
["Urlo Ispiratore"] = {
212089,
},
["Maree Catturate"] = {
212091,
212095,
212096,
212097,
212098,
212101,
212201,
},
["Farondis Credit"] = {
212092,
},
["Irisse Credit"] = {
212093,
},
["Garuhod Credit"] = {
212094,
},
["Carica Temporale"] = {
212099,
226845,
},
["Arcane Font Area Aura"] = {
212102,
212221,
212248,
228419,
},
["Frantumazione Temporale"] = {
212109,
212115,
222283,
},
["Formula: Dono del Depredatore"] = {
212114,
},
["Sparizione Fuori dal Combattimento"] = {
212121,
},
["Unisono"] = {
212123,
213804,
213872,
213884,
388477,
388478,
388479,
388480,
},
["World Quest - Achievement Cast"] = {
212128,
},
["Marcia della Legione"] = {
212132,
228445,
228446,
},
["Formula: Dono del Favorito"] = {
212139,
},
["Item - Warrior T19 Arms 2P Bonus"] = {
212149,
},
["Item - Warrior T19 Arms 4P Bonus"] = {
212156,
},
["Item - Warrior T19 Fury 2P Bonus"] = {
212157,
},
["Item - Warrior T19 Fury 4P Bonus"] = {
212158,
},
["Sarah's Test Ashbringer Impact"] = {
212164,
},
["Terreno Purificato"] = {
212170,
212639,
212681,
},
["Odr, Scialle degli Ymirjar"] = {
212172,
212173,
337163,
337164,
},
["Update Interactions, Phase Shift, and Zone Auras"] = {
212176,
},
["Neuxs Vault Final Completion"] = {
212180,
},
["Mage Order Return Launch"] = {
212181,
},
["Evocazione: Fuochi Fatui"] = {
212187,
212188,
212191,
212192,
212194,
212466,
212467,
},
["Nighteyes Credit Trigger"] = {
212189,
},
["Lancia di Egyl"] = {
212196,
212969,
},
["Empyrean Door Conversation - Guard"] = {
212202,
},
["Creazione Fiala Cremisi"] = {
212205,
},
["Cosmetic - Greater Holy Channeling"] = {
212206,
},
["Sfregio Travolgente"] = {
212207,
256619,
256620,
270120,
275085,
288517,
},
["Attivazione Globo Sacro"] = {
212208,
},
["Arcane Font FX - Small"] = {
212209,
},
["Unione al Gruppo - Boros"] = {
212212,
},
["Cosmetic - Big Holy Explosion"] = {
212213,
258781,
},
["Sigillo della Necrofantasia"] = {
212216,
},
["Controllo è Potere"] = {
212217,
354406,
354420,
},
["Arcane Font FX - Large"] = {
212222,
},
["Formula: Dono del Collezionista"] = {
212226,
},
["Raggio di Vilfuoco"] = {
212228,
},
["Item - Warrior T19 Protection 2P Bonus"] = {
212237,
},
["Evocazione: Driade"] = {
212242,
212243,
},
["Item - Warrior T19 Protection 4P Bonus"] = {
212244,
},
["Blocco Critico"] = {
212245,
},
["Statua Fragile"] = {
212246,
},
["Sguardo Dorato"] = {
212247,
},
["Evil Butler Transform Callout 03"] = {
212259,
},
["Evil Butler Transform Callout 04"] = {
212260,
},
["Evil Butler Transform Callout 05"] = {
212261,
},
["Maniac Transform Callout 02"] = {
212263,
},
["Maniac Transform Callout 03"] = {
212264,
},
["Maniac Transform Callout 04"] = {
212265,
},
["Maniac Transform Callout 05"] = {
212266,
},
["Impeto dell'Elementale Tellurico"] = {
212270,
},
["Forma del Vuoto di Mordoth"] = {
212271,
},
["Equipaggiamento Luccicante"] = {
212272,
},
["Guardia Persistente"] = {
212273,
},
["Qa'pla, Ordine di Guerra in Eredun"] = {
212278,
336830,
},
["Creazione Spedizione - Truppe - Monaco - Niuzao - Adepto dello Yak"] = {
212279,
},
["Cosmetic - Void Lightning 2"] = {
212280,
},
["Richiamo Truppe - Studente di Niuzao - Adepto dello Yak"] = {
212281,
},
["Simboli di Morte"] = {
212283,
227151,
247895,
319063,
328077,
},
["Force Therazane Reaction"] = {
212285,
262703,
},
["Egoista"] = {
212287,
},
["Legione Infuocata"] = {
212291,
},
["Guardia Fatua"] = {
212295,
},
["Volatilità Temporale"] = {
212297,
212302,
212320,
},
["Golem di Carne"] = {
212298,
},
["Cosmetic - Void Lightning 1"] = {
212300,
},
["POI Intro Conversation"] = {
212301,
},
["Good Butler Transform Callout 02"] = {
212308,
},
["Good Butler Transform Callout 03"] = {
212309,
},
["Good Butler Transform Callout 04"] = {
212310,
},
["Incantamento Grimorio Dormiente"] = {
212315,
212360,
},
["Nukitsuke"] = {
212326,
},
["Varco Arcano"] = {
212328,
},
["Artiglio del Grande Predatore"] = {
212329,
},
["Rotunda Mini Boss Completion Phase"] = {
212330,
},
["Glifo - Arpione a Tridente"] = {
212339,
225543,
},
["Aura Oggetto Incantato"] = {
212340,
},
["Arpione a Tridente"] = {
212343,
},
["Glifo - Arpione a Rampino"] = {
212354,
225541,
},
["Glifo - Cacciatore di Teste"] = {
212358,
},
["Canalizzazione Vilfuoco"] = {
212361,
},
["Controllo Strato"] = {
212362,
},
["Incantamento Cassa Dormiente"] = {
212363,
212372,
212374,
},
["Cancel Creep Stack"] = {
212369,
},
["Interrogato"] = {
212370,
},
["Putridume e Decadimento"] = {
212371,
},
["Artifact Respec Visual Effect"] = {
212377,
},
["Bile Protettiva"] = {
212384,
212385,
},
["Aspiranima"] = {
212387,
212776,
},
["Risucchio dei Man'ari"] = {
212391,
},
["Incantamento Penna Dormiente"] = {
212392,
},
["Creazione Spedizione - Truppe - Monaco - Xuen - Adepto della Tigre"] = {
212394,
},
["Richiamo Truppe - Studente di Xuen - Adepto della Tigre"] = {
212395,
},
["Formula: Penna Incantata"] = {
212398,
},
["Hiro il Guaritore"] = {
212399,
213473,
},
["Birra di Hiro"] = {
212400,
212401,
},
["Summon Dryad Visual Missile"] = {
212402,
212409,
212432,
212433,
},
["Glifo - Aracnofobia"] = {
212407,
225535,
},
["Aracnofobia"] = {
212408,
1301593,
1301594,
},
["Glifo - Nemesi di Nesingwary"] = {
212410,
225536,
},
["Nemesi di Nesingwary"] = {
212411,
},
["Adam's Clearall Everything"] = {
212413,
},
["Campione degli Asciarunica"] = {
212415,
},
["Cavalcatura Cavalcarupe della Presa della Tempesta"] = {
212421,
},
["Tiro Furtivo"] = {
212423,
248856,
},
["Uscita dalla Dimora delle Ombre"] = {
212425,
},
["Asce Runiche"] = {
212427,
},
["Assalto degli Shandaren"] = {
212435,
},
["Glifo - Bengala Goblin Anti-Gravitazionale"] = {
212451,
225539,
},
["Bengala Goblin Anti-Gravitazionale"] = {
212452,
},
["Richiamo Vilsignore"] = {
212459,
212460,
1217445,
},
["Nightmare Dissolve In"] = {
212461,
},
["Bengala Sospeso"] = {
212463,
},
["Gancio da Macellaio"] = {
212470,
212528,
212540,
},
["Richiamo Vermi di Sangue"] = {
212473,
212475,
212476,
},
["Immagine Proiettata"] = {
212474,
1293950,
},
["Vicinanza al Posto di Guardia"] = {
212479,
212480,
},
["Ravandwyr - Esara - Intro Conversation"] = {
212484,
},
["Formula: Erbalismo di Legion"] = {
212485,
},
["PH Barrier Applies Atonement"] = {
212486,
},
["Formula: Rilevamento di Legion"] = {
212487,
},
["Formula: Estrazione di Legion"] = {
212488,
},
["Lancio in Sella"] = {
212493,
},
["Creazione Vilruna Empirea"] = {
212510,
},
["Shipwrecked Sailors: Launch Alliance Version of Quest"] = {
212516,
},
["Shipwrecked Sailors: Launch Horde Version of Quest"] = {
212517,
},
["Glifo - Ghiaccio Spezzato"] = {
212524,
225522,
},
["Glifo - Ghiaccio Secco"] = {
212526,
},
["Ghiaccio Secco"] = {
212527,
},
["Replicazione: Marchio del Gelo"] = {
212530,
},
["Teletrasporto di Astoril"] = {
212534,
},
["Corruzione degli Spettrartiglio"] = {
212536,
},
["Create Smuggler Area Trigger"] = {
212538,
},
["Stivaletti Astuti di Thraxi"] = {
212539,
},
["Sfera dell'Annientamento"] = {
212542,
1292829,
},
["Boost 2.0 - Unkillable Target Dummy"] = {
212543,
},
["Rituale del Berserker"] = {
212544,
277480,
},
["BUG - Hide Damage Absorb UI"] = {
212545,
},
["Vilemissione"] = {
212547,
251972,
},
["Missile Sacro"] = {
212548,
},
["Conversation - TH - Stage 5"] = {
212550,
},
["Passo Spettrale"] = {
212552,
212654,
218999,
219006,
219014,
223804,
1221474,
1221475,
},
["Marchio del Berserker"] = {
212553,
277499,
},
["Carica di Sfondamento"] = {
212554,
212555,
212556,
212557,
},
["Evocazione: Vilfuria"] = {
212558,
},
["Boost 2.0 - Unkillable Target Dummy - Death Effect"] = {
212560,
},
["Dissolvenza Purificazione"] = {
212562,
},
["Nightmare Dissolve Out"] = {
212563,
},
["Sguardo Inquisitorio"] = {
212564,
212565,
214957,
234425,
234426,
234427,
},
["Evocazione: Globo del Tormento"] = {
212567,
212569,
214970,
216934,
216935,
216936,
},
["Abbraccio di Sangueduro"] = {
212572,
},
["Stivaletti da Bracconaggio di Nesingwary"] = {
212574,
212575,
},
["Barile Pesante"] = {
212578,
},
["Occhio dell'Osservatore"] = {
212580,
},
["Teletrasporto: Incubo di Malorne"] = {
212581,
},
["Rilascio Barile"] = {
212582,
212596,
289034,
},
["Incisione Rituale"] = {
212583,
},
["Esara Summon Conversation"] = {
212584,
},
["Arena Bounds Level A"] = {
212585,
},
["Assalto di Alatempestosa"] = {
212586,
212906,
},
["Arena Bounds Level B"] = {
212588,
},
["Arena Bounds Level C"] = {
212589,
},
["Arena Bounds Level D"] = {
212590,
},
["Arena Bounds Level E"] = {
212591,
},
["Mythic Insanity Level A"] = {
212592,
},
["Mythic Insanity Level B"] = {
212593,
},
["Mythic Insanity Level C"] = {
212594,
},
["Mythic Insanity Level D"] = {
212595,
},
["Mythic Insanity Level E"] = {
212597,
},
["Trasporto Vino di Mana"] = {
212598,
},
["Scena del Dragone Luminoso"] = {
212602,
},
["Evocazione: Drachi"] = {
212603,
212604,
},
["Cacciatore di Demoni (Rovina)"] = {
212612,
},
["Cacciatore di Demoni (Vendetta)"] = {
212613,
},
["Enable Wind Skybox"] = {
212614,
},
["Enable Hurricane Skybox"] = {
212615,
},
["Empyrean Fel Frost Beam (Cosmetic)"] = {
212616,
},
["Ben Servito"] = {
212617,
257000,
257001,
257002,
257003,
257039,
257041,
257087,
257089,
257098,
},
["Masochismo"] = {
212618,
},
["Richiamo Vilsegugio"] = {
212619,
},
["Dude Tracker"] = {
212622,
212624,
226953,
226954,
},
["Purificazione Terreno"] = {
212630,
214249,
},
["Raptor Spettrale"] = {
212633,
},
["Sassolini"] = {
212634,
228353,
},
["Glifo - Sassolini"] = {
212635,
225552,
},
["Glifo - Lampeggio"] = {
212636,
225551,
},
["Lampeggio"] = {
212637,
228355,
237183,
320872,
321153,
},
["Rete del Braccatore"] = {
212638,
361127,
},
["Bendaggio Curativo"] = {
212640,
},
["Antica Regina"] = {
212643,
},
["Morsa del Gelo"] = {
212647,
},
["Detonazione: Marchio del Gelo"] = {
212648,
212734,
212735,
},
["Snail Race Participant Achievement Credit"] = {
212657,
},
["Gruppo di Caccia"] = {
212658,
},
["Cosmetic - Wyrmtongue Carrying Whelps"] = {
212659,
},
["Acume di Dalaran"] = {
212660,
292848,
292849,
},
["Assalto Ardito"] = {
212661,
212671,
212672,
},
["Empyrean Fel Aura (Cosmetic)"] = {
212662,
},
["Barone Scaldius"] = {
212665,
},
["Aura: Guardian Removal"] = {
212666,
213965,
234658,
236227,
},
["Nutrimento Theryn"] = {
212674,
},
["Evocazione: Ampolla Disattiva"] = {
212675,
},
["Zoom!"] = {
212677,
334251,
334253,
},
["Tiro Esplosivo: Detonazione!"] = {
212679,
},
["Cosmetic - SitChairMed and Read Scroll Breakable"] = {
212682,
},
["Abbandono Antichi Alleati"] = {
212684,
},
["Filo di Cinertela"] = {
212685,
},
["Evocazione: Sylendra Cantorado"] = {
212689,
},
["Evocazione: Mylune"] = {
212693,
219164,
},
["Preparazione Scoppiabrul"] = {
212695,
},
["Create Arcwine"] = {
212703,
},
["Create Cask Arcwine"] = {
212705,
},
["Remove Cask"] = {
212706,
},
["Ira di Yvelyn"] = {
212713,
212714,
215416,
215418,
215419,
215420,
},
["Stendardo del Potere"] = {
212719,
},
["Purificazione Terrestre"] = {
212724,
295959,
},
["Missili di Fuoco dell'Anima"] = {
212725,
},
["Forze dell'Incubo"] = {
212726,
212976,
212978,
},
["Pozza Gelata"] = {
212736,
222138,
},
["Falco dell'Inferno"] = {
212737,
},
["Carica Oscura"] = {
212740,
212741,
212742,
},
["Vault Door Knockback W"] = {
212745,
},
["Banchetto del Morbo"] = {
212746,
213003,
},
["Zoom"] = {
212749,
320543,
},
["Uccidi Corriere"] = {
212750,
},
["Onda Curativa"] = {
212751,
277036,
},
["Sacrificio Ignobile"] = {
212756,
},
["World Quest - Achievement Cast - Force Cast Wrapper"] = {
212759,
212761,
},
["Conversation: Torok Taunt"] = {
212760,
212762,
},
["Ombra Bianca"] = {
212764,
212765,
},
["Tomo della Morte"] = {
212766,
},
["Storm Drake Eating"] = {
212768,
},
["Teletrasporto: Torre di Comando"] = {
212769,
},
["Canalizzazione Demoniaca"] = {
212774,
236660,
249060,
},
["Ordine dello Jarl"] = {
212775,
},
["Riempimento Otre di Arcavino"] = {
212779,
},
["Offerta di Vino"] = {
212781,
},
["Pratica con la Bacchetta"] = {
212782,
},
["Create Full Arcwine Skin"] = {
212783,
},
["Tempesta Oculare"] = {
212784,
212790,
212791,
},
["Boost 2.0 [Warrior|Arms] - Set CD for CS for practice"] = {
212789,
},
["Marchio di Argus"] = {
212794,
212795,
213740,
215413,
220109,
},
["Detonazione Sputafiele"] = {
212797,
},
["Trappola Marina"] = {
212798,
212844,
212851,
},
["Faro della Dislocazione"] = {
212799,
},
["Fra le Pagine"] = {
212804,
212949,
212956,
212957,
229726,
229731,
229735,
371003,
},
["Boost 2.0 - On Step Start Delay"] = {
212805,
},
["Launch Tutorial Breadcrumb Master"] = {
212807,
},
["PIZZICATO!"] = {
212808,
},
["Driftwood Kill Credit"] = {
212809,
},
["Pearl Reward"] = {
212810,
},
["Fetore di Alghe"] = {
212811,
},
["???"] = {
212812,
459549,
},
["Stato Esplosione Gelida"] = {
212815,
},
["Abbracciare il Dolore"] = {
212816,
},
["Disfatta Ardente"] = {
212817,
212818,
389220,
414585,
465094,
465095,
465096,
465268,
465276,
471541,
1307369,
1307371,
1307372,
},
["Volontà degli Illidari"] = {
212819,
389695,
},
["Quest Invisibility"] = {
212820,
},
["Nutrimento d'Anima"] = {
212821,
253504,
345068,
},
["Back in Range"] = {
212823,
},
["Range Checker - Far"] = {
212824,
228414,
},
["Too Close"] = {
212825,
},
["Allerta"] = {
212826,
351337,
351818,
377718,
463536,
473359,
},
["Frantumazione Anime"] = {
212827,
},
["Valtrois Transition Guardian Aura"] = {
212828,
},
["Aculei Difensivi"] = {
212829,
212871,
},
["Impulso di Tachioni"] = {
212831,
},
["Scossa Crepitante"] = {
212837,
212838,
212841,
},
["Sabotaggio Portale"] = {
212839,
},
["Diminuzione Portata Individuazione"] = {
212843,
},
["Saggezza del Consiglio"] = {
212846,
},
["Casting Ice Magic"] = {
212848,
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
["Fase del Portale di Vilfiamma"] = {
212865,
},
["Pietra Evolutiva Immacolata Umanoide"] = {
212866,
},
["Strombazzata Esplosiva"] = {
212868,
},
["Dispensare Saggezza"] = {
212869,
212923,
},
["Artigliatori Rossi Ardenti"] = {
212875,
236757,
},
["7.0 Pet Battles - Pet Supplies"] = {
212883,
},
["Conversazione Mistica"] = {
212890,
212891,
212892,
},
["Sguardo di Zoth"] = {
212893,
},
["Fiamme Demoniache"] = {
212894,
},
["Campo Scintillante"] = {
212896,
212908,
212922,
},
["Helya Conversation"] = {
212898,
212900,
212902,
212903,
212904,
212907,
212916,
212917,
212918,
212919,
},
["Detonazione Vilesplosione"] = {
212901,
},
["Book Credit 01"] = {
212912,
},
["Book Credit 02"] = {
212913,
},
["Book Credit 03"] = {
212914,
},
["Static Orb Spawn Cosmetics"] = {
212915,
},
["Sfogo Odioso"] = {
212920,
212928,
212930,
212933,
319506,
},
["Sigillo dell'Angoscia"] = {
212926,
212927,
212931,
212932,
212934,
212937,
},
["Dono della Protezione"] = {
212929,
},
["Forza di Sal'salabim"] = {
212935,
383697,
},
["Stendardo della Protezione"] = {
212936,
},
["Evocazione: Lorin"] = {
212938,
},
["Evocazione: Sylessa"] = {
212939,
},
["Evocazione: Cyrille"] = {
212941,
},
["Riassorbimento"] = {
212942,
382820,
382998,
},
["Braciere dell'Armonia Acquatica"] = {
212945,
212946,
},
["Beam - Test - Crash"] = {
212947,
},
["Marchio dell'Assassinio"] = {
212952,
},
["Dono del Rinvigorimento"] = {
212953,
212954,
},
["Evocazione: Trio di Assassini"] = {
212955,
},
["Ritardo Interazione"] = {
212958,
},
["Evocazione: Trio di Guaritori"] = {
212959,
},
["Evocazione: Trio di Assaltatori"] = {
212960,
},
["Meryl Very Sick Conversation"] = {
212961,
},
["Corruzione Acquatica"] = {
212963,
},
["Stendardo del Rinvigorimento"] = {
212964,
},
["Putrescenza Vile"] = {
212967,
212973,
456057,
},
["Rete dello Schiavista"] = {
212968,
},
["Trappola Esca"] = {
212970,
213002,
213004,
},
["Lamento di Lana'thel"] = {
212974,
212975,
},
["Traslazione Traslata"] = {
212979,
212982,
212983,
},
["Respinta d'Ariete"] = {
212980,
327099,
},
["Nascosto nel Cestino"] = {
212984,
213204,
},
["Fine Invisibilità"] = {
212985,
213206,
},
["Piuma Scintillante"] = {
212986,
212992,
212993,
213064,
221913,
221993,
221994,
222004,
},
["Evocazione: Cestino"] = {
212990,
},
["Recupero Zanne di Grigiomanto"] = {
212994,
214714,
},
["Ping Basket"] = {
212995,
},
["Conversation - Lanigosa Arrives at Chasm"] = {
212996,
},
["Detonazione Trappola"] = {
213005,
},
["Eject All Passengers and Despawn"] = {
213007,
},
["Saggezza Riluttante di Eldragosa"] = {
213008,
},
["Conversation - Jotun Defeated"] = {
213009,
},
["Lame da Guerra Bruciate"] = {
213010,
213011,
},
["Richiamo Oscuro"] = {
213012,
1252072,
1252074,
1252076,
1252134,
1280168,
},
["Costrizione di Varo'then"] = {
213014,
213019,
},
["Seed Shield Visual"] = {
213016,
},
["Alimentato dal Dolore"] = {
213017,
},
["Conversation - Lanigosa Begins Fight"] = {
213018,
},
["Kill Credit: Jotun Defeated"] = {
213020,
},
["Conversation - Lanigosa After Fight"] = {
213021,
},
["Stop the Bombardment: Demon Ward Defense Missile 02"] = {
213024,
},
["Evocazione: Visuale Driade"] = {
213025,
},
["Spider Anim Replacement"] = {
213027,
},
["Segreto"] = {
213028,
213030,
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
["Lupo Cattivo"] = {
213034,
},
["Calata"] = {
213041,
228841,
233523,
263705,
},
["Knockback / Knock Up"] = {
213042,
},
["Propulsori Potenti"] = {
213043,
},
["Rimozione Vapore"] = {
213045,
248782,
},
["Calcio Potente"] = {
213047,
355477,
},
["Corda Elastica"] = {
213048,
},
["Ebbro"] = {
213050,
},
["Pugni d'Ossidiana"] = {
213051,
},
["Ombre Incombenti"] = {
213052,
213056,
246940,
246941,
248523,
},
["Carica Runica di Fiora"] = {
213053,
},
["Esplosione Trappola Esca"] = {
213054,
},
["Noncuranza Fortificante"] = {
213055,
},
["Ritorno di Fiamma della Trappola"] = {
213060,
},
["Rimozione Corda Elastica"] = {
213065,
},
["Portale: Studio dell'Arcimago Vargoth"] = {
213075,
213076,
},
["Teletrasporto: Studio dell'Arcimago Vargoth"] = {
213077,
},
["Costume 01"] = {
213080,
},
["Costume Assigner"] = {
213081,
213091,
225472,
},
["Test Flamestrike (Sarah)"] = {
213084,
},
["Costume 09"] = {
213089,
},
["Carne!"] = {
213090,
},
["Annullamento Resurrezione"] = {
213094,
317433,
},
["Costume 02"] = {
213095,
},
["Costume 03"] = {
213096,
},
["Costume 04"] = {
213097,
},
["Costume 05"] = {
213098,
},
["Costume 06"] = {
213099,
},
["Costume 07"] = {
213100,
},
["Costume 08"] = {
213101,
},
["Costume 10"] = {
213102,
},
["Costume 11"] = {
213103,
},
["Costume 12"] = {
213104,
},
["Costume 13"] = {
213105,
},
["Costume 14"] = {
213106,
},
["Costume 15"] = {
213107,
},
["Costume 16"] = {
213108,
},
["Impatto Roccia"] = {
213110,
252131,
372067,
387312,
387739,
440400,
},
["Tocco Proibito del Maestro Nascosto"] = {
213112,
213114,
},
["Vedova Zannacremisi"] = {
213115,
},
["Palmo ad Alta Fermentazione"] = {
213116,
227679,
337569,
389942,
389943,
},
["Hatecoil Cannon Aura"] = {
213117,
},
["Teletrasporto: Dentro lo Studio dell'Arcimago Vargoth"] = {
213119,
},
["Teletrasporto: Fuori dallo Studio dell'Arcimago Vargoth"] = {
213120,
},
["Evocazione: Occhio"] = {
213122,
},
["Pozza Velenosa"] = {
213123,
213124,
213781,
213789,
213790,
215489,
215492,
222925,
223065,
224860,
225046,
225519,
},
["Sguardo Raggelante"] = {
213126,
},
["Proiettili Neri"] = {
213127,
419843,
419845,
},
["Bastone di Fillmaff"] = {
213128,
},
["Bungee Conversation"] = {
213129,
},
["Sano Appetito"] = {
213133,
},
["Infernale di Vilfiamma"] = {
213134,
},
["Pezzo di Carne Puzzolente"] = {
213135,
},
["Studente Dotato"] = {
213136,
227678,
},
["Coperto di Carne"] = {
213138,
},
["Taming Dummy Aura 1"] = {
213139,
},
["Taming Dummy Aura 2"] = {
213140,
},
["Taming Dummy Aura 3"] = {
213141,
},
["Taming Dummy Aura 4"] = {
213142,
},
["Sguardo Oscuro"] = {
213146,
308669,
308670,
308673,
},
["Cavalcatura Worg di Presa della Tempesta"] = {
213147,
},
["Helbrine, Corda del Predone delle Nebbie"] = {
213154,
},
["Marchio di Helbrine"] = {
213156,
},
["Scrutasangue Predatoria"] = {
213158,
},
["Equanimità"] = {
213160,
},
["Fiume in Piena"] = {
213161,
213177,
1263345,
1263346,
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
["Liberazione Cora"] = {
213169,
},
["Barra dei Comandi"] = {
213170,
260534,
344857,
},
["Conversation: Arcane Communion Quest Accept"] = {
213171,
},
["Collegamento Empatico"] = {
213172,
},
["Teletrasporto: Santuario di Malorne"] = {
213176,
},
["Sovrabbondanza"] = {
213180,
},
["Birra di Dragonfuoco"] = {
213183,
227681,
383994,
387621,
},
["Tramortimento dell'Incubo"] = {
213187,
},
["Maledizione dell'Infestato"] = {
213188,
},
["Taming Dummy Aura 5"] = {
213199,
},
["Liberazione Branco"] = {
213200,
},
["Evocazione: Cestino Spia Personale"] = {
213203,
},
["Spazzata dell'Incubo"] = {
213207,
},
["Vilsegugio del Nucleo"] = {
213209,
},
["Evocazione: Nocciolino"] = {
213211,
},
["Evocazione: Iadreth"] = {
213215,
},
["Sguardo del Giudizio"] = {
213221,
213222,
213223,
221742,
221743,
221745,
221747,
226912,
314647,
314650,
314656,
317595,
},
["Nova dell'Incubo"] = {
213224,
},
["Marchio del Giglio del Vespro"] = {
213225,
},
["Reclutamento della Società Empirea"] = {
213226,
},
["Camuffamento da Nobile Oscuro"] = {
213228,
},
["Evocazione: Horux"] = {
213230,
},
["Evocazione: Zorux"] = {
213231,
},
["Uova Marce"] = {
213232,
},
["Ospite Inatteso"] = {
213233,
213235,
},
["Scudo Reliquia"] = {
213234,
},
["Zona della Verità"] = {
213236,
213237,
},
["Ricerca Reliquia"] = {
213246,
},
["Ishpip with Master Conversation"] = {
213247,
},
["Trasmutazione: Minerali in Stoffe"] = {
213248,
213259,
251310,
},
["Trasmutazione: Stoffe in Cuoio"] = {
213249,
213260,
251314,
},
["Trasmutazione: Cuoio in Minerali"] = {
213250,
213261,
},
["Trasmutazione: Minerali in Erbe"] = {
213251,
213262,
251309,
},
["Trasmutazione: Stoffe in Erbe"] = {
213252,
213263,
},
["Trasmutazione: Cuoio in Erbe"] = {
213253,
213264,
},
["Trasmutazione: Pesce in Gemme"] = {
213254,
213266,
251822,
},
["Trasmutazione: Carne in Pantaloni"] = {
213255,
213267,
},
["Trasmutazione: Carne in Mascotte"] = {
213256,
213268,
251808,
},
["Sangue di Sargeras"] = {
213257,
213271,
},
["Roccia della Spaccatura Instabile"] = {
213258,
},
["Iadreth Ping - Intro"] = {
213265,
},
["Iadreth Ping - Wave 1 Complete"] = {
213269,
},
["Iadreth Ping - Wave 2 Complete"] = {
213270,
},
["Iadreth Ping - Banter Self"] = {
213272,
},
["Diritti di Sangue"] = {
213273,
},
["Detonazione: Marchio Ardente"] = {
213275,
213276,
},
["Assegnatore Indizi"] = {
213280,
225474,
},
["Vilradiazione"] = {
213282,
213284,
213287,
213292,
},
["Clue Assigner"] = {
213285,
},
["Combattere per la Gloria!"] = {
213289,
},
["Creazione Scintilla"] = {
213293,
219297,
},
["Commander Area Trigger"] = {
213295,
},
["Cancel Commander Ping Aura"] = {
213296,
},
["Cottura Carne"] = {
213297,
262246,
},
["Irritazione"] = {
213299,
},
["Indignazione Virtuosa"] = {
213304,
},
["Occhi Loschi"] = {
213305,
},
["Bistecca Abbondante"] = {
213308,
},
["Teletrasporto: Metasogno"] = {
213309,
},
["Volo: Caduta di Grigiomanto"] = {
213310,
213317,
213321,
213322,
},
["Iadreth Ping - Escort Complete"] = {
213311,
},
["Ruggito della Madre dell'Antro"] = {
213312,
},
["Ping Ravenbear"] = {
213315,
},
["Ippogrifo del Bosco dei Sogni"] = {
213318,
213319,
213330,
213332,
},
["Sopravvivenza Fallita"] = {
213323,
},
["Detonazione: Globo Arcano"] = {
213328,
213390,
},
["Volo: Bosco dei Sogni"] = {
213335,
213336,
225016,
},
["Lettiera"] = {
213337,
299578,
},
["Grancorno Nordico Maestoso"] = {
213339,
},
["Nascita dell'Orrore della Corruzione"] = {
213345,
},
["Suramar Demon Reaction Ping - Citizen"] = {
213348,
},
["Infernale del Nucleo di Fiamme"] = {
213349,
},
["Infernale Geloatroce"] = {
213350,
},
["Rituale degli Orsocorvo"] = {
213351,
},
["Memory Actor Visual"] = {
213352,
},
["Contusione Sismica"] = {
213354,
213355,
213356,
},
["Giustizia Assoluta di Akainu"] = {
213359,
},
["Esperto di Sopravvivenza"] = {
213362,
},
["The Dreaming Mythic Timer"] = {
213364,
},
["Cambio Danza"] = {
213365,
},
["Roadhog Visual"] = {
213366,
},
["Interruzione Danza"] = {
213367,
},
["Feral Druid Conversation"] = {
213368,
},
["Cura della Gru"] = {
213370,
213373,
},
["Cancel Dance"] = {
213371,
},
["Congedo Memoria"] = {
213372,
},
["Memory Interact Aura Wave 1"] = {
213374,
},
["Birra Vivificante"] = {
213376,
},
["Tiro Tonante"] = {
213379,
},
["Fallimento Rituale"] = {
213383,
},
["Evocazione: Birra di Fosky"] = {
213387,
213388,
},
["Trappole Disorientanti"] = {
213396,
213401,
213402,
213406,
213412,
404533,
},
["Consumo d'Anima"] = {
213398,
223949,
253599,
253600,
253601,
254959,
357259,
357262,
357270,
385899,
387626,
},
["Anima Errante"] = {
213404,
259485,
259616,
269834,
269840,
273825,
280204,
326404,
340516,
},
["Birra di Fosky"] = {
213408,
},
["Aura Tracciamento"] = {
213409,
299179,
300096,
311285,
414784,
},
["Demone"] = {
213410,
321453,
},
["Povera Anima Sfortunata"] = {
213413,
},
["Avvelenamento Cibo"] = {
213416,
217846,
},
["Completamento Rituale"] = {
213417,
235035,
298723,
332827,
},
["Risultati di Naralex"] = {
213419,
},
["Colpo di Tentacolo"] = {
213420,
},
["Essenza d'Anima"] = {
213422,
},
["Reazione del Campo di Nesingwary"] = {
213425,
},
["Esplosione Sferzante"] = {
213426,
360076,
360161,
360165,
360172,
360206,
360209,
367747,
},
["Danni Artificiali"] = {
213428,
219655,
226829,
},
["Rimozione Oggetti"] = {
213429,
1258349,
},
["Aquila Mordente"] = {
213431,
},
["[DND] Summon"] = {
213432,
},
["Battle Worm 2 (Skyhorn)"] = {
213433,
},
["Speciale del Nomade"] = {
213435,
213436,
213437,
213438,
},
["Battle Worm 1 (Rivermane)"] = {
213439,
},
["Battle Worm 3 (Stonedark)"] = {
213440,
},
["Anima Dannata"] = {
213441,
},
["Totem dei Chioma Ricca"] = {
213442,
213444,
},
["Salto di Zotstik"] = {
213446,
},
["Rilascio Imp"] = {
213451,
},
["Imp Despawn Timer"] = {
213452,
},
["Incantamento della Vilforgia"] = {
213453,
},
["Memory Aura"] = {
213454,
},
["Ping Thalyssra (Scenes from a Memory)"] = {
213455,
},
["Memory Interact Aura Wave 2"] = {
213459,
},
["Memory Interact Aura Wave 3"] = {
213461,
},
["Rimozione Travestimento"] = {
213462,
226740,
232769,
},
["Dominazione Demone"] = {
213463,
225561,
},
["Corsa Radente dei Corno Celeste"] = {
213467,
213474,
241897,
},
["Memory Interact Aura Wave 4"] = {
213468,
},
["Difesa di Chen"] = {
213471,
},
["Magia della Scimmia"] = {
213472,
},
["Lancio Ghiandola di Filatela"] = {
213481,
},
["Creazione Diamante"] = {
213482,
},
["Frammento di Ragnatela"] = {
213483,
213484,
},
["Creazione Grimaldelli"] = {
213485,
},
["Distruzione Demone"] = {
213488,
},
["Morte degli Orsocorvo"] = {
213489,
},
["Passo dell'Ubriaco"] = {
213494,
213495,
214372,
214373,
},
["Bomba Manomessa"] = {
213500,
},
["Nebbia Arcana"] = {
213504,
},
["Utilizzo Barca"] = {
213507,
258957,
262440,
287703,
287749,
287750,
},
["Fonte Profanata"] = {
213515,
},
["Nova di Lava"] = {
213518,
},
["Pietra Evolutiva Immacolata"] = {
213521,
},
["Ciurma Maledetta"] = {
213522,
213523,
213530,
249930,
249931,
249951,
},
["Gran Guerriero Curato"] = {
213524,
},
["Frantumazione Equipaggio"] = {
213532,
213533,
},
["Drake Dead Aura"] = {
213536,
},
["Spillatura Sanguinaria"] = {
213537,
},
["Tiri Veloci"] = {
213538,
},
["Abbandono Postazione"] = {
213544,
219926,
219951,
219952,
252132,
394722,
1283279,
1304679,
},
["Ritrovamento Chiave di Mornath"] = {
213558,
},
["Turbine Tossico"] = {
213559,
1316351,
1316352,
1316353,
1316354,
1316811,
1318637,
},
["Drake Dead Aura Effect (2)"] = {
213561,
},
["Kill Credit: \"Estate Jewelery: Haute Claw-ture\""] = {
213562,
},
["Kill Credit: Murloc Finale"] = {
213563,
},
["Animazione: Globo Arcano"] = {
213564,
},
["Animazione: Marchio Ardente"] = {
213567,
},
["Fuga del Lupo di Mare"] = {
213580,
213581,
213584,
213588,
213590,
},
["Detonazione Urlante"] = {
213582,
238590,
336584,
},
["Raffica della Corruzione"] = {
213585,
213586,
213587,
213591,
213592,
},
["Evocazione: Pilastro della Creazione"] = {
213589,
},
["Maschera"] = {
213601,
437004,
1231362,
},
["Kill Credit: Arrexis Note Found"] = {
213603,
},
["Protezione Sacra"] = {
213610,
233473,
234682,
240521,
},
["Convocazione dell'Ombra"] = {
213612,
213637,
213639,
213641,
213643,
213647,
213649,
},
["Rianimazione Cavaliere"] = {
213614,
213633,
213679,
213919,
213920,
213930,
213932,
215173,
215174,
215175,
215181,
215201,
217690,
217691,
217692,
217693,
220560,
220561,
220562,
220847,
224211,
224227,
},
["Esplosione Arboscello"] = {
213615,
213619,
},
["Santuario in Pericolo"] = {
213616,
213675,
228497,
},
["Sparizione Porta"] = {
213618,
214818,
},
["Taglio Crudele"] = {
213620,
326835,
},
["Sepolto nel Ghiaccio"] = {
213621,
213622,
},
["Furia Crepuscolare"] = {
213627,
301973,
301977,
302006,
302009,
1270250,
},
["Purificazione Malattia"] = {
213634,
440006,
},
["Recluta dello Yak"] = {
213636,
213727,
213729,
218101,
218102,
218103,
218113,
218114,
218115,
},
["Purificazione dalle Tossine"] = {
213644,
426184,
440013,
},
["Lama di Fiamme"] = {
213653,
},
["Barriera di Energia Arcana"] = {
213655,
},
["Occhio del Terrore"] = {
213656,
220242,
446261,
},
["Ruggito di Terrore"] = {
213657,
},
["Creazione Birra Evasiva"] = {
213658,
289922,
},
["Last Bunny Ping"] = {
213659,
},
["Third Bunny Ping"] = {
213660,
},
["Second Bunny Ping"] = {
213661,
},
["First Bunny Ping"] = {
213662,
},
["Ragnatele Soffocanti"] = {
213663,
373027,
373048,
373085,
395306,
},
["Birra Evasiva"] = {
213664,
224551,
354540,
},
["Nebbie Assalitrici"] = {
213665,
},
["Palla di Ragnatele"] = {
213669,
227228,
},
["Energizzazione!"] = {
213674,
216967,
},
["Teletrasporto: Segrete di Alodi"] = {
213681,
},
["Esposizione Solare"] = {
213682,
},
["Richiamo della Stirpe"] = {
213687,
224659,
224661,
225227,
241494,
438877,
438879,
438883,
455158,
455164,
},
["Millhouse Intro Conversation"] = {
213695,
},
["Cosmetic Arcane Lightning"] = {
213696,
},
["Wave 4 Timeout Aura"] = {
213700,
},
["Offerta Rinfresco"] = {
213704,
225715,
225722,
},
["Fine della Comunione Arcana"] = {
213705,
},
["Kill Credit:Ly'leth Lunastre"] = {
213706,
},
["Sparizione Ricordi"] = {
213707,
},
["Affondo Preciso"] = {
213712,
},
["Acque Vitali"] = {
213713,
213714,
213722,
},
["Equipaggiamento Spada Giocattolo Verde"] = {
213715,
},
["Fourth Bunny Ping"] = {
213717,
},
["Fifth Bunny Ping"] = {
213718,
},
["Sixth Bunny Ping"] = {
213719,
},
["Seventh Bunny Ping"] = {
213720,
},
["Fate and Fortune Blood Drinking Aura"] = {
213721,
},
["Consumo d'Anime"] = {
213723,
213732,
},
["Canzone delle Profondità"] = {
213728,
264241,
},
["Perdita di Scorie"] = {
213730,
213731,
213733,
213734,
},
["Veleno dei Ragnetti"] = {
213741,
213758,
},
["Scaglia di Ferro"] = {
213742,
},
["Sabbie Tremanti"] = {
213743,
213748,
},
["Mana Wine Kill Credit"] = {
213751,
},
["Recluta della Tigre"] = {
213752,
213755,
213756,
218093,
218094,
218095,
218149,
218150,
218151,
},
["Update Player Phase/Auras After 1 Sec"] = {
213759,
},
["Torcia Umana"] = {
213763,
213765,
213768,
},
["Amalgama Strisciante"] = {
213766,
},
["Recluta della Gru"] = {
213767,
213774,
213775,
},
["Apparizione Orrore Strisciante"] = {
213773,
213776,
},
["Pasto Abbondante"] = {
213787,
273803,
},
["Creazione Mastodonte Blu"] = {
213792,
},
["Acqua Effervescente"] = {
213794,
240480,
},
["Scarica Ghiacciata di Kalecgos"] = {
213798,
213817,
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
["Elementi Instabili"] = {
213806,
},
["Scarica di Magia"] = {
213808,
213809,
},
["Evocazione: Mastodonte Blu"] = {
213810,
},
["Possesso Archibugio"] = {
213811,
253724,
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
["Arma Aggiuntiva"] = {
213819,
384391,
384404,
},
["Anello Stranamente Carico"] = {
213821,
},
["Stridio Massiccio"] = {
213822,
241876,
},
["Mandibole Divoranti"] = {
213823,
},
["Agguato Lacerante"] = {
213824,
289372,
289373,
},
["Evocazione: Folletti della Fiamma"] = {
213825,
213832,
213841,
},
["Trasporto Borsa"] = {
213834,
},
["Maledizione della Seta"] = {
213836,
},
["Circolo del Rituale Debole"] = {
213837,
237784,
},
["Grazia del Fuoco Fatuo"] = {
213838,
226314,
},
["Fiamme Radiose"] = {
213839,
213840,
},
["Possesso Arma Aggiuntiva"] = {
213845,
},
["Tiro con Arma Aggiuntiva"] = {
213848,
},
["Fuoco Fatuo Protettore"] = {
213849,
},
["Morso Frantumante"] = {
213851,
213856,
396613,
},
["Replicazione: Globo Arcano"] = {
213852,
},
["Animazione: Marchio del Gelo"] = {
213853,
},
["Esplosione di Energia"] = {
213855,
213863,
},
["Elementale Incantato Gelido"] = {
213864,
216389,
},
["Lava Vile"] = {
213865,
235263,
243091,
251701,
251702,
},
["Elementale Incantato Ardente"] = {
213867,
},
["Raffica Cristallina"] = {
213868,
},
["Incantamento Magico"] = {
213869,
},
["Vilincantamento"] = {
213870,
},
["Kill Credit: Focus Taken"] = {
213880,
},
["Kyrtos Finale Cosmetic Phase"] = {
213881,
},
["Evocazione: Abominio Arcano"] = {
213885,
},
["Aumento Potenziale"] = {
213889,
},
["Test Fireball"] = {
213892,
},
["Dardo Cristallino"] = {
213895,
},
["Espulsione Potenza"] = {
213900,
},
["Benvenuto alla Caduta di Grigiomanto"] = {
213906,
},
["Determinazione Ostinata"] = {
213907,
213908,
214374,
214376,
216424,
},
["Essenza del Caduto"] = {
213911,
},
["Evocazione: Presenza/Banshee"] = {
213912,
},
["Bardatura del Vilsegugio del Nucleo"] = {
213916,
},
["Memories Apply Interact Shader"] = {
213917,
},
["Offerta di Sangue"] = {
213918,
},
["The Shrine in Peril - Abandon"] = {
213922,
},
["Immortal Soul: Illidan Client-Side Scene - Altruis"] = {
213923,
},
["Fangs of the Devourer Demon React Aura"] = {
213925,
},
["Spazzata di Arpione"] = {
213933,
},
["Evocazione: Rose Acqua Saggia"] = {
213937,
214307,
},
["Viaggio con Zanna d'Ebano"] = {
213939,
213940,
213968,
214609,
},
["Talking Head Intro (What Lies in Moonfall)"] = {
213941,
},
["Rose Waterwise Summon Stopper Aura"] = {
213943,
226404,
},
["Viaggio a Falanaar"] = {
213944,
213945,
},
["Ragnatela di Fiamme"] = {
213946,
},
["Evocazione: Korine"] = {
213948,
},
["General Trigger 20"] = {
213949,
},
["Corine Tracker"] = {
213950,
},
["General Trigger 21"] = {
213952,
},
["Remove Corine Tracker"] = {
213953,
},
["Vassoio"] = {
213954,
},
["Q:42430 Start"] = {
213957,
},
["Worg Eating"] = {
213961,
},
["Assalto Disperato"] = {
213962,
265754,
271768,
353139,
},
["Morbo Indebolente"] = {
213963,
},
["Millhouse Summon Conversation"] = {
213964,
},
["Evocazione: Millhouse Manalampo"] = {
213966,
},
["Millhouse Manalampo è Vicino"] = {
213967,
},
["Dono del Martire"] = {
213969,
},
["Scarica Ammaliante"] = {
213975,
},
["Assassino Fantasma"] = {
213986,
216883,
},
["Infusione Essenza"] = {
213987,
213991,
213992,
213993,
213994,
},
["Impeto Caotico"] = {
213988,
},
["Pulsante Rovinato"] = {
213989,
213996,
},
["Scheggia Straziante"] = {
213990,
},
["Pugno alla Porta"] = {
213997,
},
["Picchiata del Corvo"] = {
214001,
214002,
},
["Giocare col Fuoco"] = {
214004,
214005,
214006,
214007,
},
["Sblocco Portale"] = {
214008,
214009,
214010,
214011,
214012,
214013,
},
["Notte Inquietante"] = {
214023,
214024,
},
["Traccia d'Odore"] = {
214025,
214026,
},
["Magia Debole"] = {
214030,
},
["Let it Go v2"] = {
214031,
},
["Carico di Energia Arcana"] = {
214034,
214035,
},
["Fatuo Crepitante"] = {
214058,
214061,
214072,
214173,
},
["Kill Credit: Daio Challenge Won"] = {
214059,
},
["Nascita dell'Incubo"] = {
214065,
},
["Bomba Pestapeste"] = {
214066,
214067,
214073,
214078,
},
["Evocazione: Mago Guerriero"] = {
214068,
214069,
214070,
214071,
214087,
},
["Aluneth Charge Whispers Half-Hour Timer"] = {
214074,
},
["Aura Barriera di Energia Arcana"] = {
214075,
},
["Aluneth Charge Whispers"] = {
214077,
},
["Messaggio in Codice"] = {
214079,
218892,
},
["Kill Credit: Seal A"] = {
214084,
},
["Kill Credit: Seal B"] = {
214085,
},
["Kill Credit: Seal C"] = {
214086,
},
["Rect Blizzard Fill"] = {
214088,
},
["Scene: Moonfall Intro"] = {
214097,
},
["Summon Aluneth Charge Bunny"] = {
214098,
},
["Volo: Faronaar"] = {
214099,
},
["Marchio del Pozzo Oscuro"] = {
214104,
},
["Warm Up For Frost Mage Acquisition Scenario"] = {
214106,
},
["Abandon Quest - Frost Mage"] = {
214107,
214108,
},
["Millhouse Artifact Vault Conversation"] = {
214113,
},
["Fiammata di Grog"] = {
214116,
},
["Lancio Grog"] = {
214117,
278699,
278702,
278706,
283125,
283138,
294902,
294903,
},
["Cosparsi di Grog"] = {
214118,
},
["Evocazione: Draco Giovane"] = {
214119,
},
["Campo di Traslocazione"] = {
214122,
214123,
},
["Patto di Sangue dell'Ingannatore"] = {
214131,
214134,
},
["Millhouse Artifact Vault Conversation 2"] = {
214132,
},
["PH - Beacons Get Full Mastery Lightbringer Benefit"] = {
214135,
},
["Antitossina Fatua"] = {
214140,
214142,
},
["Bomba del Vortice"] = {
214145,
214178,
224158,
224161,
224162,
},
["Branco di Musken"] = {
214146,
},
["Boost 2.0 [Warrior] - Full Rage"] = {
214148,
},
["Push Quest: Moonfall Holdout"] = {
214172,
214174,
},
["Visione Spettrale"] = {
214175,
215491,
279977,
},
["Guida di un Musken"] = {
214176,
},
["Assalti Demoniaci"] = {
214177,
214179,
214180,
},
["Scarica di Melma"] = {
214181,
223865,
},
["Scene: Moonfall Outro OLD"] = {
214188,
},
["Moonfall Holdout Outro Complete"] = {
214189,
},
["Luce della Torcia"] = {
214190,
1214180,
},
["Dummy Test Spell"] = {
214192,
},
["Valewalker Transition Guardian Aura"] = {
214193,
},
["Corona d'Ombra"] = {
214197,
214199,
214201,
314536,
314569,
314579,
354892,
456295,
456297,
456309,
},
["Regola della Legge"] = {
214202,
1249271,
1327766,
1327776,
1327779,
},
["Trinità"] = {
214205,
290793,
},
["Ethel Waterwise Idle Loop"] = {
214207,
},
["Initialize - Mythic"] = {
214209,
},
["Initialize - LFR"] = {
214210,
},
["Ethel Waterwise Moving Loop"] = {
214211,
225676,
},
["Evocazione: Tormentatore 01 (Servitore Imp)"] = {
214214,
},
["Evocazione: Tormentatore 02 (Servitore Imp)"] = {
214215,
},
["Evocazione: Tormentatore 03 (Servitore Imp)"] = {
214217,
},
["Evocazione: Tormentatore 04 (Servitore Imp)"] = {
214218,
},
["Evocazione: Tormentatore"] = {
214219,
},
["Protezione del Pozzo Oscuro"] = {
214221,
},
["Maledizione Finale di Kazzak"] = {
214225,
214292,
387483,
},
["Lama Arcana"] = {
214226,
224511,
262907,
262926,
1252909,
1252910,
1265561,
1293508,
},
["VO Trigger"] = {
214234,
},
["Illusione Secchio"] = {
214242,
},
["Immortal Soul: Illidan Client-Side Scene - Kayn"] = {
214243,
},
["Guarda Rituale Gigante"] = {
214246,
},
["Protezione Smorzavile Attivata"] = {
214247,
},
["Alha'ara Summoning Conversation"] = {
214250,
},
["Cosmetic Holy Cast"] = {
214252,
},
["Alha'ara Triggers Spirits"] = {
214258,
},
["Richiamo Demone"] = {
214259,
214267,
242645,
242646,
},
["Bracciali delle Tempeste"] = {
214260,
214265,
214273,
214452,
},
["Scossa della Tempesta"] = {
214262,
},
["Esecuzione Demoniaca"] = {
214270,
},
["Seduzione Demoniaca"] = {
214271,
},
["Moozy Jig"] = {
214272,
},
["Piccola Pozzanghera d'Olio"] = {
214280,
214281,
},
["Leader of the Illidari: Illidari Salute"] = {
214282,
},
["Ethel Waterwise Standing Loop"] = {
214285,
},
["Soppressione Fatua"] = {
214286,
218287,
225243,
},
["Conversation: Signal Flare"] = {
214287,
},
["Equipaggiamento Arma Recuperata"] = {
214290,
},
["Alha'ara Raises Brinebeard"] = {
214291,
},
["Nonna è Qui"] = {
214293,
},
["Vincoli Demoniaci"] = {
214298,
},
["Stoccata Crepitante"] = {
214301,
224510,
},
["Ombra Eruttiva"] = {
214302,
214312,
214313,
214315,
214477,
},
["Millhouse Random Conversation Trigger"] = {
214306,
},
["Cancel Ethel Summon"] = {
214309,
},
["Conversation - TH - Entrance"] = {
214314,
},
["Kill Credit: Emmarel Shadewarden"] = {
214317,
},
["Conversation - TH - Withered Stage 2"] = {
214318,
},
["Ricompensa Vittoria del Mare Irrequieto (Scrigno 02)"] = {
214319,
},
["Conversation - TH - One Switch Stage 2"] = {
214321,
},
["In Sella a un Alce"] = {
214322,
},
["Scivolamento nel Tempo"] = {
214324,
},
["Barile d'Esplosivo"] = {
214326,
325153,
388867,
},
["Imboscata Vile"] = {
214328,
214339,
214346,
214348,
215215,
215219,
215253,
},
["Ping Snaggle"] = {
214329,
},
["Scepter of Tides AFK Aura"] = {
214330,
},
["Hunter - Mech Pet Chat"] = {
214331,
},
["Lancio Portale Demoniaco"] = {
214332,
},
["Moose Round-Up Area Trigger Entered"] = {
214333,
214347,
231608,
231609,
},
["Cura delle Maree"] = {
214334,
},
["Infuso"] = {
214336,
323463,
332535,
373805,
376128,
384264,
463944,
},
["Amplificato"] = {
214337,
},
["Hunter - Treble Arrives"] = {
214343,
},
["Ping Guardians"] = {
214344,
307843,
312028,
312075,
314887,
},
["Sigillo di Wilfred dell'Evocazione Superiore"] = {
214345,
337020,
},
["Essenza dell'Incubo"] = {
214349,
214350,
},
["Seguace: Ragnvald Dragenìa"] = {
214353,
},
["Seguace: Finna Bjornsdottir"] = {
214354,
},
["Lancio Bolas"] = {
214357,
214473,
214542,
214544,
220419,
220420,
251902,
251909,
},
["Montante Demoniaco"] = {
214358,
},
["Anello di Vilgelo"] = {
214359,
214364,
},
["Prova Lanciabolas"] = {
214360,
},
["Orathis Holding Seed Visual"] = {
214362,
},
["Warm Up Assassination Rogue Acquisition Scenario"] = {
214363,
228927,
},
["Corpo Cristallino"] = {
214366,
},
["Lame dell'Assassino"] = {
214368,
},
["Grimorio delle Strade Arcane"] = {
214370,
},
["Move Like No Other: Fel Portal"] = {
214378,
},
["Osservazione Cassa"] = {
214379,
},
["Seguace: Svergan Manto d'Ombra"] = {
214381,
},
["Seguace: Hymdall"] = {
214382,
},
["Seguace: Nano del Ferro"] = {
214383,
},
["Seguace: Re Ymiron"] = {
214384,
},
["Seguace: Thorim"] = {
214385,
},
["Seguace: Hodir"] = {
214386,
},
["Teletrasporto: Fuori Eredar"] = {
214390,
},
["Passare Inosservati"] = {
214391,
345716,
},
["Bagliore Letargico"] = {
214392,
214401,
},
["Valewalker Guardian Aura"] = {
214393,
},
["Scarica di Mana"] = {
214394,
},
["Barbabrina Resuscitato"] = {
214395,
},
["Conversation - TH - Ruin Entrance"] = {
214398,
},
["Vargoth Teleport Out"] = {
214400,
},
["Stellagosa Guardian + Scene Aura"] = {
214402,
},
["Vigore di Magtheridon"] = {
214403,
214404,
},
["Conversation - TH - Jump End"] = {
214405,
},
["Evocazione: Guardiano Calcavalli"] = {
214406,
},
["Maintain Summon: Valewalker Guardian"] = {
214407,
},
["Balzo Tonante"] = {
214408,
214409,
},
["Conversation - Arrived at Meryl"] = {
214432,
},
["Fist of Ra-Den AFK Aura"] = {
214438,
},
["Custode delle Tempeste"] = {
214440,
},
["Evocazione: Portale Demoniaco"] = {
214442,
},
["Conversation - TH - Door Instructions Stage 2"] = {
214446,
},
["Corna Travolgenti"] = {
214448,
214453,
},
["Fiamme Soffocanti"] = {
214449,
214459,
},
["Incubi Avvolgenti"] = {
214454,
214460,
214462,
214463,
214505,
},
["Gemito Spezzacuore"] = {
214461,
},
["Conversation - Alodi Talk - Dogs - JMC"] = {
214465,
},
["Conversation - Alodi Talk - Upper Area - JMC"] = {
214466,
},
["Conversation - Alodi Talk - Cliff - JMC"] = {
214467,
},
["Sul Sentiero Tempestoso"] = {
214468,
},
["Ping Raging Tempests"] = {
214470,
},
["Urto Poderoso"] = {
214472,
},
["Conversation - TH - Enter Arachnid Section Stage 5"] = {
214474,
},
["Bolas Infuocate"] = {
214476,
214479,
220467,
220468,
},
["Cristallo di Faglia Radioso"] = {
214482,
},
["Fascione di Maiev, Sacerdotessa della Luna"] = {
214484,
},
["Energize (Longer, DNT)"] = {
214487,
},
["Divoramento Incubo"] = {
214488,
214490,
},
["Anomalia Intralciante"] = {
214489,
214491,
},
["Anime dell'Incubo"] = {
214497,
},
["Conversation - Boss Defeated"] = {
214498,
},
["Fuoco Demoniaco e Zolfo"] = {
214500,
214503,
214539,
},
["Kill Credit: Unseen Protection"] = {
214504,
},
["Stelle Echeggianti"] = {
214508,
214519,
226104,
},
["Ping Ebonhorn"] = {
214509,
},
["Invisibilità Demoniaca"] = {
214510,
},
["Rimozione Barriera"] = {
214512,
220011,
334801,
1218640,
1235643,
1235644,
1288959,
},
["Luna Cremisi"] = {
214513,
214515,
214518,
214520,
214521,
214523,
},
["Ira Celeste"] = {
214514,
},
["Nebbie della Saggezza"] = {
214516,
},
["Vesti di Finley"] = {
214517,
},
["Lancia degli Incubi"] = {
214529,
},
["Move Like No Other: Crate Explodes"] = {
214531,
},
["Confrontation at the Black Temple: Teleport to the Black Temple Scenario - Altruis Version"] = {
214536,
},
["Evocazione: Lanciatore Bolas"] = {
214537,
214538,
219123,
},
["Incubo Collassante"] = {
214540,
214543,
},
["Conversation - Alodi Talk - Flying To Scenario - JMC"] = {
214546,
},
["Sollevazione"] = {
214552,
},
["Abandon Bolas Quest"] = {
214554,
},
["Evocazione: Barone"] = {
214555,
},
["Barone è Vicino"] = {
214556,
},
["Corine Escort Combat Ping"] = {
214558,
},
["Cancel Summon Aura"] = {
214562,
},
["Hunter - Rush Arrives"] = {
214563,
},
["Mod Scale 90-110%"] = {
214567,
},
["Sparizione Corine"] = {
214568,
},
["Catene da Allenamento della Famiglia Zodyck"] = {
214569,
},
["Skjoldr, Santuario di Ivagont"] = {
214576,
},
["Crotali"] = {
214579,
214581,
214641,
240711,
},
["Fastidio di Cornorunico"] = {
214580,
214590,
},
["Cattura di Verstok"] = {
214585,
},
["Cancel/Complete Scene - Verstok's Capture"] = {
214586,
},
["Essenza del Sogno: Valtetra"] = {
214587,
214588,
},
["Rituale Livello 1"] = {
214595,
},
["Carica Territoriale"] = {
214596,
214597,
},
["Lancio Barile di Pesce"] = {
214598,
},
["Essenza del Sogno: Boscovespro"] = {
214599,
214601,
},
["Rituale Livello 2"] = {
214600,
},
["Rituale Livello 3"] = {
214602,
},
["Forcone"] = {
214603,
},
["Essenza del Sogno: Feralas"] = {
214604,
214605,
},
["Potenziamento del Vuoto"] = {
214606,
251328,
383900,
403284,
403287,
403303,
403304,
403305,
403306,
403308,
404557,
404564,
406915,
406916,
406917,
406920,
406922,
408577,
410631,
410654,
411718,
450138,
450150,
1237083,
1238919,
1238921,
1238922,
},
["Giant Ritual Spell Bar"] = {
214607,
},
["Pre-Broken Shore Skybox"] = {
214608,
226036,
},
["Essenza del Sogno: Entroterre"] = {
214610,
214612,
},
["Infastidito!"] = {
214613,
275370,
455062,
},
["Trappola di Energia Arcana"] = {
214615,
254084,
},
["Essenza del Sogno"] = {
214616,
214623,
423997,
424000,
424258,
424666,
},
["Tracker Asleep"] = {
214617,
},
["Decadimento Putrescente"] = {
214618,
},
["Runa Trappola di Energia Arcana"] = {
214619,
},
["Presa di Xalan il Temuto"] = {
214620,
},
["Fermezza del Signore della Guerra"] = {
214622,
214624,
},
["Scarica di Ombrofuoco"] = {
214627,
214628,
242554,
242555,
242565,
242643,
242644,
406783,
1257799,
1257802,
},
["Dardi Frantumanti"] = {
214629,
},
["Aura Trappola di Energia Arcana"] = {
214630,
},
["Ispirazione di Dejahna"] = {
214633,
214637,
281456,
},
["Dardo d'Ebano"] = {
214634,
214851,
228599,
257537,
257538,
284752,
284815,
},
["Decal Bug"] = {
214635,
},
["Sedile Lanciabolas"] = {
214639,
},
["Sparizione Iadreth"] = {
214640,
},
["Evocazione: Varco per il Tempio Nero"] = {
214642,
},
["Scaglie d'Acciaio"] = {
214643,
},
["Svenimento"] = {
214644,
214646,
214647,
251597,
251598,
251600,
370638,
370641,
400224,
400225,
410812,
410813,
462617,
},
["Esaurimento del Signore della Guerra"] = {
214648,
},
["Barone Guardiano"] = {
214650,
},
["Ghiaccio-Nove"] = {
214664,
},
["Staking"] = {
214669,
},
["Piccolo Tamburo"] = {
214674,
},
["Denti Acuminati"] = {
214675,
214676,
258798,
},
["Maniac Transform Red Minion Callout 02"] = {
214678,
},
["Maniac Transform Red Minion Callout 03"] = {
214679,
},
["Maniac Transform Red Minion Callout 04"] = {
214680,
},
["Maniac Transform Red Minion Callout 05"] = {
214681,
},
["Copertura Fumogena"] = {
214682,
},
["Khadgar Guardiano"] = {
214684,
},
["Evocazione: Guardiani"] = {
214687,
},
["Benda Benedetta"] = {
214689,
227820,
228760,
259483,
259484,
},
["Placcatura Fragile"] = {
214691,
},
["Piastra Risonante"] = {
214693,
214698,
214700,
214704,
},
["Abbraccio di Phyrix"] = {
214694,
214705,
234689,
234693,
},
["Vilportale dell'Imboscata"] = {
214695,
},
["Chiavi Arcane"] = {
214696,
},
["Fel Portal Arrival Explosion"] = {
214699,
},
["Esplosione Vilportale"] = {
214701,
},
["Caduta Chiavi"] = {
214702,
},
["Seme Antico"] = {
214708,
1257875,
},
["Vandros Cosmetic Channel"] = {
214709,
},
["Vilpresa e Teletrasporto"] = {
214719,
214730,
214751,
},
["The Fangs of Ashamane - Abandon"] = {
214722,
214724,
214727,
},
["Ingresso Roccavento"] = {
214723,
},
["Distruzione Artefatto: Zanne di Grigiomanto"] = {
214725,
},
["Abbordo"] = {
214728,
268925,
271618,
},
["Conversation - Fel Ambush"] = {
214729,
},
["Visione delle Ali d'Ebano"] = {
214733,
},
["Zanne Artiglianti"] = {
214736,
},
["Maghi Trovati"] = {
214741,
},
["Marchio di Helbrine Infinito"] = {
214742,
},
["Stella Nascente"] = {
214747,
214748,
214749,
214757,
388849,
},
["Boss Reveal Scene: Frost Mage"] = {
214758,
},
["Evocazione: Tamburo"] = {
214759,
},
["Set Self to Drum Phase"] = {
214760,
},
["Cancel/Complete Scene - Frost Mage Boss Reveal"] = {
214762,
},
["Creazione Mucchio di Tomi"] = {
214763,
},
["Creazione Servizio da Tavola Elegante"] = {
214764,
},
["Creazione Tunica di Thalyssra"] = {
214765,
},
["Raccolta Pergamene"] = {
214767,
},
["Phase: \"An Ancient Secret\" Criteria Complete"] = {
214768,
},
["Rimozione Millhouse Guardiano"] = {
214770,
},
["Drum Summon to Threat List"] = {
214772,
},
["Conversation - Lose the Staff"] = {
214773,
},
["Apparizione Hakkar"] = {
214774,
},
["Gelonero"] = {
214775,
},
["Freddo Fuori"] = {
214776,
},
["Frammento Scheggiato"] = {
214777,
},
["Teletrasporto: Uscita dal Reame degli Eredar"] = {
214778,
},
["Conversation - Get Out of Eredar Realm"] = {
214780,
},
["Apertura Uovo di Ragno"] = {
214781,
266139,
},
["Cancel Temp Aura"] = {
214783,
},
["Accept Conversation"] = {
214784,
219986,
243537,
},
["Dress Conversation"] = {
214785,
},
["Tomes Conversation"] = {
214786,
},
["Apparizione Cuccioli"] = {
214787,
214792,
470366,
470368,
470374,
},
["Scrolls Conversation"] = {
214788,
},
["Pesce di Fondale Brinafonda"] = {
214791,
},
["Vigile"] = {
214793,
225489,
254338,
},
["Sciabolata Squarciante"] = {
214794,
269996,
274957,
277300,
},
["Lame da Guerra del Caos"] = {
214795,
},
["Lame Insanguinate"] = {
214797,
214801,
},
["Ululato di Ingvar"] = {
214802,
},
["Gemito di Svala"] = {
214803,
},
["Faro di Fal'adora Attivato"] = {
214805,
},
["Canto Funebre di Angrboda"] = {
214807,
},
["Pony d'Artificio"] = {
214813,
214814,
},
["Kneeling Use Channel"] = {
214819,
},
["Complete Conversation"] = {
214822,
217774,
227830,
227836,
242827,
245541,
250343,
},
["Ping Summons"] = {
214823,
231010,
286676,
311221,
312444,
314499,
322241,
},
["Sfasamento Orfico"] = {
214824,
},
["Frecce del Vento"] = {
214826,
214915,
},
["Jeremy's Test Area Trigger"] = {
214833,
},
["Prosciugamento del Futuro"] = {
214834,
},
["Confrontation at the Black Temple: Step 01 Completed Conversation - Part 1"] = {
214835,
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
["Vincolo Ardente"] = {
214873,
},
["Bestie dell'Incubo"] = {
214876,
},
["Nebbia Avvinghiante"] = {
214877,
214878,
225797,
},
["Trasferimento di Personalità"] = {
214880,
215065,
},
["Costrutto Disattivato"] = {
214881,
},
["Personalità Doppie"] = {
214882,
215066,
},
["Corruzione Alleati della Natura"] = {
214884,
},
["Confrontation at the Black Temple: Malevolence's Door Beam"] = {
214885,
},
["Confrontation at the Black Temple: Eye Beam [Male]"] = {
214886,
},
["Confrontation at the Black Temple: Akama Captures the Illidari"] = {
214888,
},
["Intrappolamento Fulminante"] = {
214889,
},
["Evocazione: Varco per la Vilmartello"] = {
214890,
},
["Confrontation at the Black Temple: Teleport to the Fel Hammer"] = {
214891,
},
["Thal'kiel's Chatter - Dreadstalker"] = {
214902,
228747,
},
["Fauci Fameliche"] = {
214903,
232183,
232184,
273254,
273255,
},
["Mordianime"] = {
214904,
},
["Thal'kiel's Chatter - Dreadstalker BLOCKER"] = {
214908,
228746,
},
["Divoranime"] = {
214909,
},
["Furia di Goldrinn"] = {
214910,
},
["Zanne Primeve"] = {
214911,
},
["Vincolo di Ursoc"] = {
214912,
},
["Bocciolo di G'hanir"] = {
214913,
223670,
},
["Voce degli Dei Selvatici"] = {
214916,
},
["Lama Incantata Potenziata"] = {
214918,
},
["Magia Innata"] = {
214919,
375520,
},
["Audacia del Nomade"] = {
214920,
},
["Tocco d'Argento"] = {
214923,
},
["Luce Implacabile"] = {
214924,
},
["Fiamma Proibita"] = {
214925,
},
["Sussurri Oscuranti"] = {
214927,
},
["Precisione del Sicario"] = {
214928,
},
["Acciaio Maledetto"] = {
214929,
},
["Lama della Legione"] = {
214930,
},
["Potere del Custode della Tempesta"] = {
214931,
},
["Colpi Frantumaterra"] = {
214932,
},
["Flusso delle Maree"] = {
214933,
382039,
},
["Potere Persistente di Thal'kiel"] = {
214935,
},
["Acciaio Indistruttibile"] = {
214937,
},
["Baluardo Indistruttibile"] = {
214939,
},
["Presa Infernale"] = {
214940,
},
["Thal'kiel's Chatter - Dreadstalker Summon"] = {
214941,
228745,
},
["Rivelazione di Melris"] = {
214942,
},
["Thal'kiel's Chatter - Enslave Demon"] = {
214944,
},
["Thal'kiel's Chatter - Enslave Demon BLOCKER"] = {
214945,
},
["Thal'kiel's Chatter - Enslave Demon Summon"] = {
214946,
},
["Thal'kiel's Chatter - Eye of Kilrogg"] = {
214947,
},
["Thal'kiel's Chatter - Eye of Kilrogg BLOCKER"] = {
214948,
},
["Thal'kiel's Chatter - Eye of Kilrogg Summon"] = {
214949,
},
["Thal'kiel's Chatter - Demonic Gateway BLOCKER"] = {
214950,
},
["Thal'kiel's Chatter - Demonic Gateway"] = {
214951,
},
["Thal'kiel's Chatter - Demonic Gateway Summon"] = {
214952,
},
["Rito di Liberazione"] = {
214953,
},
["Rabbia di Svergan"] = {
214954,
},
["Combat Tracker"] = {
214955,
},
["Guardie Ostili"] = {
214959,
},
["Kill Credit: Ebyssian Flashback"] = {
214960,
},
["Infoderata nel Gelo"] = {
214962,
},
["Riduzione Danni Invisibile"] = {
214963,
},
["Bolla Gassosa"] = {
214971,
},
["DK Shadow Channel"] = {
214973,
},
["Raggio del Cavaliere della Morte"] = {
214978,
227814,
231506,
},
["Seguace: Arcimago Kalec"] = {
214986,
},
["Cancel Disguise"] = {
214987,
},
["Logoramento dei Vivi"] = {
214993,
214999,
215000,
215018,
},
["Gufo Guardiano"] = {
214994,
},
["Campione: Akama"] = {
215001,
},
["Thal'kiel's Chatter - Ritual of Summoning  BLOCKER"] = {
215002,
},
["Thal'kiel's Chatter - Ritual of Summoning Summon"] = {
215003,
},
["Thal'kiel's Chatter - Ritual of Summoning"] = {
215004,
},
["Conversation - Vrykul Missing"] = {
215006,
},
["Trappola per Vilsegugi"] = {
215007,
215010,
},
["Seguace: Arcimaga Modera"] = {
215009,
},
["Frost Mage Questing Complete"] = {
215019,
215095,
215520,
},
["Quest Accept: Valewalker's Burden"] = {
215021,
},
["Affettamento"] = {
215025,
},
["Demon Illusion Spawn Cosmetic"] = {
215026,
},
["Deactivated Construct Cosmetic Freeze"] = {
215039,
},
["Fame Persistente"] = {
215041,
215059,
215063,
},
["Resti Magici"] = {
215043,
},
["Dummy Meat Cast"] = {
215044,
},
["Circuiti Resilienti"] = {
215045,
},
["Arcane Cast Omni"] = {
215046,
},
["Energy Aura state 01"] = {
215048,
},
["Graffio Lacerante"] = {
215056,
},
["Crollo del Muro"] = {
215057,
},
["Possesso Roccia"] = {
215060,
322718,
},
["Artigli di Ferro"] = {
215061,
221773,
},
["Evocazione: Pezzo di Carne"] = {
215067,
},
["Ordine di Tak'theritrix"] = {
215068,
215069,
215074,
},
["Entrance - Scent Trail"] = {
215071,
},
["Second Half - Scent Trail"] = {
215080,
},
["Dummy Charge"] = {
215082,
},
["Balzo d'Evasione"] = {
215084,
},
["Conversation: Noggenfogger"] = {
215085,
215086,
215118,
215619,
215621,
215622,
215623,
215624,
217577,
217578,
217579,
217580,
217585,
217586,
217591,
217596,
217598,
217599,
217601,
217602,
217604,
217605,
217609,
217610,
},
["Trasporto Cerbiatta"] = {
215087,
},
["Manipolatore del Destino"] = {
215090,
215157,
},
["Esperimento"] = {
215093,
327596,
},
["Vertebra di Naj'entus"] = {
215096,
227201,
227203,
},
["Teletrasporto: Uscita dalle Segrete di Alodi"] = {
215097,
},
["Quest Complete: Valewalker's Burden"] = {
215108,
},
["Lame Sterminatrici di Re"] = {
215112,
215113,
215114,
215115,
},
["Campione: Ombra di Akama"] = {
215116,
},
["Campione: Matrona Suprema Malevola"] = {
215117,
},
["Poltiglia Coagulante"] = {
215120,
215126,
},
["Sound Super Regen"] = {
215121,
},
["Sound Super Block"] = {
215122,
},
["Sound Super Crit"] = {
215123,
},
["Sound Super Parry"] = {
215124,
},
["Vilvento"] = {
215125,
215142,
},
["Rigurgito Fetido"] = {
215127,
224437,
473776,
473782,
473784,
473786,
},
["Campione: Altruis il Sofferente"] = {
215129,
},
["Campione: Kayn Furiasolare"] = {
215133,
},
["[DNT]Holding Pearl"] = {
215135,
},
["Consegna Sabbia Fine"] = {
215136,
},
["Campione: Asha Cantacorvi"] = {
215138,
},
["Canalizzazione Lunga"] = {
215141,
},
["Viaggio: Nuova Dalaran"] = {
215144,
},
["Cosmetic - Kneel and Read"] = {
215145,
},
["Stabilizzazione"] = {
215146,
215147,
233342,
247414,
284298,
284739,
284742,
284975,
360173,
408960,
435393,
1217320,
1219667,
1234024,
1264339,
1264425,
1264462,
1264463,
1264464,
},
["Campione: Kor'vas Spinarossa"] = {
215148,
},
["Kaskata Oculare di Raddon"] = {
215149,
},
["Bevuta da Seduti"] = {
215150,
},
["Seguace: Millhouse Manalampo"] = {
215152,
},
["Arrive in Hub With Seed"] = {
215153,
},
["Esca di Verme di Faglia"] = {
215154,
},
["Lancio Murloc"] = {
215156,
215161,
295723,
388563,
388572,
},
["Ippogrifo del Passato"] = {
215159,
},
["Seguace: Elementale Arcano"] = {
215164,
},
["Colpito"] = {
215166,
321859,
1236781,
},
["Meat Chunk Sloppy Blood Pool"] = {
215167,
},
["Seguace: Ravandwyr"] = {
215168,
},
["Seguace: Esara Verrix"] = {
215171,
},
["Vigore della Divinità del Tuono"] = {
215176,
},
["Jeremy's Test Decal"] = {
215180,
},
["Fiamme della Fossa"] = {
215183,
},
["Lancio Lancia"] = {
215185,
215187,
227158,
1300409,
},
["Gurglrgmrgl!"] = {
215186,
223412,
},
["Gut Fish - Visual"] = {
215190,
},
["Gemma Strana"] = {
215193,
227164,
},
["Ragnatela di Fase"] = {
215196,
215197,
215198,
},
["Pergamena della Runa del Gelo"] = {
215199,
215208,
},
["Impedimento"] = {
215204,
266319,
334533,
370656,
1259245,
},
["Raccolta Acqua Arcana"] = {
215207,
},
["Ultimo Respiro di Anund"] = {
215209,
215210,
},
["Integrità Demoniaca"] = {
215223,
},
["Cassa di Armi Azzurre"] = {
215229,
},
["Furia dell'Incubo"] = {
215233,
215234,
},
["Capovolgimento Esplosivo"] = {
215236,
},
["Capovolgimento"] = {
215237,
215283,
231200,
},
["Compito di Pulizia"] = {
215238,
},
["Pergamena della Runa del Fuoco"] = {
215239,
215240,
},
["Kill Credit: Blacksmith Kyriel"] = {
215242,
},
["Speak to NPC"] = {
215243,
},
["Pergamena della Runa di Faglia"] = {
215244,
215246,
215249,
},
["Ripulitore Automatico"] = {
215245,
215252,
},
["Manto della Naglfar"] = {
215247,
215248,
},
["Seduzione di Madre Shahraz"] = {
215250,
236523,
},
["Mod Scale -40%"] = {
215251,
},
["Spectral Sight Override"] = {
215254,
},
["Confrontation at the Black Temple: Step 01 Completed Conversation - Part 2"] = {
215255,
},
["Possesso della Luce..."] = {
215258,
},
["Confrontation at the Black Temple: Teleport Visual"] = {
215261,
},
["Echi Delicati"] = {
215266,
225281,
225292,
225294,
225297,
225298,
225366,
429020,
},
["Eco Delicata"] = {
215267,
215270,
},
["Zone Breadcrumb Already Obtained"] = {
215269,
},
["Imp-cenerimento"] = {
215273,
},
["Mirino"] = {
215274,
},
["Strappo del Caos"] = {
215276,
219117,
394243,
},
["Indizio Fornito"] = {
215281,
},
["AI Cast - Forbidden Tome"] = {
215295,
},
["Ritorno Gabbia"] = {
215299,
215321,
},
["Sfera della Chiaroveggenza"] = {
215301,
},
["Cancel Forbidden Tome Aura"] = {
215304,
},
["Boost 2.0 - Creatre - Pyroblast Caster - Spawn Actions"] = {
215305,
},
["AI Cast - Felblaze Oil"] = {
215308,
},
["Applicazione"] = {
215309,
298668,
319666,
319697,
319698,
319699,
445523,
1255295,
1261058,
1266227,
},
["Olio di Vilfiamma"] = {
215310,
},
["Sensi Induriti"] = {
215313,
},
["Scatto d'Aria"] = {
215315,
313425,
313430,
},
["Crystal Dummy Aura 1"] = {
215316,
},
["Crystal Dummy Aura 2"] = {
215325,
},
["Crystal Dummy Aura 3"] = {
215326,
},
["Crystal Dummy Aura 4"] = {
215327,
},
["Crystal Dummy Aura 5"] = {
215328,
},
["Cassa Incospicua"] = {
215329,
},
["Coordinamento"] = {
215333,
},
["Tocco Fatuo"] = {
215334,
254066,
},
["Lancia dall'Aspetto Malvagio"] = {
215337,
215342,
215346,
},
["AI Cast - Vrykul Spear"] = {
215339,
},
["Confrontation at the Black Temple: Eye Beam [Female]"] = {
215343,
},
["Confrontation at the Black Temple: Caught Visual"] = {
215344,
},
["Evocazione: Ippogrifo del Passato"] = {
215345,
},
["Colpi Fulminanti"] = {
215348,
215349,
},
["AI Cast - Plate of Leftovers"] = {
215356,
},
["Dissolvimento Barriera"] = {
215359,
230934,
385955,
426061,
426063,
426064,
426066,
428943,
429491,
},
["Evocazione: Ossa"] = {
215363,
},
["Artigliata Carpale"] = {
215364,
},
["Vigore di Taurson"] = {
215366,
215367,
},
["Demonic Improvements: Loramus' Story Conversation"] = {
215368,
},
["Sofferenza Avvizzita"] = {
215369,
},
["Sconfitta!"] = {
215373,
433816,
436270,
457582,
457583,
},
["Morso Affamato"] = {
215377,
},
["Armi degli Elementi"] = {
215381,
},
["Ping Captive"] = {
215384,
287473,
312519,
320264,
343966,
345401,
},
["Evocazione: Than"] = {
215389,
},
["Evocazione: Estynna"] = {
215392,
},
["Frammento Inferiore dell'Anima"] = {
215393,
},
["Colpo Duro"] = {
215394,
},
["Contusione Sbilanciante"] = {
215395,
357862,
},
["A Casa"] = {
215398,
216482,
216879,
224332,
224336,
255384,
256632,
256656,
258357,
260804,
262098,
262105,
270734,
286158,
307532,
309539,
329953,
330315,
355875,
},
["Maestro Braccatore"] = {
215403,
},
["Fauci Rancide"] = {
215404,
215405,
},
["Grido degli Spiriti"] = {
215410,
215415,
215427,
215432,
215445,
215446,
215447,
215487,
226530,
},
["Confrontation at the Black Temple: Teleport to the Black Temple Scenario - Kayn Version"] = {
215411,
},
["Inizio Incantamento"] = {
215417,
},
["Confrontation at the Black Temple: Summon Shade of Akama"] = {
215422,
},
["Boost 2.0 [Priest|Disc] - Advanced Combat B - Watcher"] = {
215423,
},
["Boost 2.0 [Priest|Disc] - Advanced Combat A - Watcher"] = {
215424,
},
["Evocazione: Garona"] = {
215426,
},
["Ciclogenesi"] = {
215431,
215434,
},
["Presidio della Sentinella"] = {
215435,
215448,
451546,
451564,
},
["Convezione"] = {
215440,
215441,
372083,
372085,
372086,
416715,
},
["Seguace: Yvelyn"] = {
215453,
},
["Evocazione: Bicchiere di Vino di Mana"] = {
215462,
},
["Suramar - Ly'leth City Intro Scene - JSB"] = {
215465,
},
["Ombra Collassante"] = {
215467,
215476,
},
["Arrive in Suramar Intro"] = {
215470,
},
["Set Quest Credit for Ebonchill"] = {
215477,
},
["Passo Barcollante"] = {
215479,
322120,
},
["Evocazione: Verene"] = {
215481,
},
["AI Cast - Empyrean Society Brazier"] = {
215483,
},
["Pozzo dello Spirito"] = {
215484,
1247178,
},
["Nave della Legione"] = {
215486,
225710,
226225,
235074,
241214,
},
["Assalto Cornuto"] = {
215488,
},
["Set: Piastre del Gladiatore Brutale"] = {
215490,
238953,
},
["Perforazione Violenta"] = {
215503,
},
["Attesa"] = {
215504,
286129,
288079,
288146,
288158,
288202,
289603,
299579,
299582,
299675,
302331,
302680,
302686,
308559,
310814,
310843,
310844,
312032,
312033,
312035,
333028,
410543,
418803,
431816,
442811,
446913,
446915,
449822,
449832,
449913,
451458,
1220847,
1252862,
1290160,
},
["Evocazione: Ragnetto Brulicante"] = {
215505,
215507,
215508,
},
["Penne Frastagliate"] = {
215506,
},
["AI Cast - Vargoth's Retreat Doughnut"] = {
215522,
},
["AI Cast - Vargoth's Retreat Crystal Ball"] = {
215524,
},
["AI Cast - Vargoth's Retreat Scroll"] = {
215526,
},
["AI Cast - Vargoth's Retreat Journal"] = {
215529,
},
["Sparizione Phin"] = {
215531,
},
["Evocazione: Phin"] = {
215532,
},
["Armamenti dello Sfidante di Draenor"] = {
215536,
},
["Trauma"] = {
215537,
215538,
},
["Set Quest Credit for non Frost Mages"] = {
215539,
},
["Aura: Kalec Removal"] = {
215540,
},
["Phin Ping - Right Pile"] = {
215541,
},
["Phin Ping - Wrong Cocoon"] = {
215542,
},
["Phin Ping - Right Cocoon"] = {
215543,
},
["Kill Credit: Mrgls of Endearment"] = {
215544,
},
["Alagreve Capolavoro"] = {
215545,
},
["Protect Lyana: Participation Aura"] = {
215548,
},
["Kill Credit: Protect Lyana"] = {
215549,
},
["Fascino Spettrale"] = {
215552,
},
["End Event"] = {
215554,
},
["Rattostallone"] = {
215558,
},
["Gufo Pigmeo"] = {
215560,
},
["Cassa di Armi Azzurre Incantate"] = {
215561,
},
["Ping Arthas"] = {
215563,
283766,
},
["Animali di Prima Piuma"] = {
215564,
},
["Fake Nether Skybox"] = {
215565,
},
["Rabbia Interiore"] = {
215573,
422033,
},
["Send Event: Wave 1"] = {
215575,
},
["Calcanebbia"] = {
215576,
353110,
353111,
},
["Send Event: Wave 2"] = {
215578,
},
["Send Event: Wave 3"] = {
215580,
},
["Pulsing Egg Cosmetic"] = {
215581,
},
["Artigli Graffianti"] = {
215582,
222037,
222996,
222997,
269256,
},
["Malace in Vrykul Land: Alliance - Unlearned Taxi Dalaran --> Valdisdall"] = {
215595,
},
["Malace in Vrykul Land: Horde - Unlearned Taxi Dalaran --> Valdisdall"] = {
215597,
},
["Incantamento Sacro"] = {
215598,
215601,
},
["Illusione: Nessuna"] = {
215600,
},
["Bat Ghost Visual"] = {
215605,
},
["Legion Expansion Started Tracking Quest"] = {
215608,
},
["Braciere Spettrale"] = {
215620,
},
["Ebollizione delle Ossa"] = {
215633,
215708,
220288,
},
["Impaled Visual"] = {
215635,
},
["Kill Credit: Close Legion Portal"] = {
215642,
},
["Scudo della Virtù"] = {
215652,
217824,
},
["Vendetta del Giustiziere"] = {
215661,
408394,
},
["Evocazione: Elementale Instabile"] = {
215665,
215691,
},
["Preload Suramar Intro Personal Phase"] = {
215671,
},
["Creazione Spedizione - Truppe - Stregone - Imp - Branco di Imp Selvaggi"] = {
215673,
},
["Richiamo Truppe: Imp - Branco di Imp Selvaggi"] = {
215674,
},
["Abandon Quest: Trail of Echoes"] = {
215675,
},
["Secrezione Fangosa"] = {
215678,
215683,
215717,
},
["Phin Ping - Open Cocoon"] = {
215682,
},
["Conversation - God-King Scene"] = {
215685,
216972,
},
["Ingresso Fortezza Violacea"] = {
215687,
},
["Affondo Marino"] = {
215697,
},
["Kill Credit: Archmage Khadgar"] = {
215704,
},
["Anime Ululanti"] = {
215710,
215712,
329978,
342207,
},
["Cosmetic Lava Eruption"] = {
215716,
},
["Creazione Spedizione - Truppe - Stregone - Vilguardie dell'Ira Demoniache"] = {
215718,
},
["Richiamo Truppe: Vilguardie dell'Ira Demoniache"] = {
215719,
},
["Squarcio alle Budella"] = {
215721,
},
["Elinna Walking Conversation"] = {
215722,
},
["Tributo dei Worgen a Uther"] = {
215726,
},
["Tributo dei Pandaren a Uther"] = {
215728,
},
["Kneel and HoldBow"] = {
215731,
},
["Scene: Moonfall Outro"] = {
215733,
},
["Tributo dei Goblin a Grommash"] = {
215734,
},
["Tributo dei Pandaren a Grommash"] = {
215735,
},
["Vilocchi"] = {
215737,
231985,
233560,
233677,
236261,
},
["Creazione Potenziatore Arcano"] = {
215740,
},
["Lamento Angoscioso"] = {
215742,
},
["Rivelazione Demone"] = {
215743,
},
["Spada Affilata"] = {
215744,
},
["Prole di Serpentrix"] = {
215745,
215750,
358859,
},
["Grido Confondente"] = {
215746,
},
["Organizzatore Particellare"] = {
215751,
},
["Tiro Inabilitante"] = {
215755,
215756,
},
["Petey"] = {
215757,
},
["Vilimplosione"] = {
215762,
},
["Fel Implosion Sub Spell 02"] = {
215764,
},
["Scagliafiamma"] = {
215766,
215767,
},
["Fiammata di Luce"] = {
215768,
355851,
356084,
},
["Strange Bedfellows: Spawn Lochaber Spacer Aura & Malace Met Kill Credit"] = {
215770,
},
["Aura: Vargoth Rescued"] = {
215772,
},
["Affinità Feroce"] = {
215779,
378007,
},
["Teletrasporto: Enclave dei Cacciatori di Demoni"] = {
215782,
232170,
},
["Teletrasporto: Enclave dei Cavalieri della Morte"] = {
215783,
},
["Teletrasporto: Enclave dei Druidi"] = {
215784,
},
["Teletrasporto: Enclave dei Cacciatori"] = {
215786,
},
["Teletrasporto: Enclave dei Maghi"] = {
215787,
},
["Teletrasporto: Enclave dei Paladini"] = {
215789,
235568,
},
["Teletrasporto: Enclave dei Ladri"] = {
215791,
},
["Teletrasporto: Enclave degli Stregoni"] = {
215793,
},
["Teletrasporto: Enclave dei Guerrieri"] = {
215794,
},
["Soffio Ampio"] = {
215796,
},
["Abbraccio dell'Orso"] = {
215799,
},
["Imp"] = {
215809,
215812,
215814,
},
["Vilguardia Demoniaca"] = {
215822,
215824,
215826,
},
["Vilguardia dell'Ira Demoniaca"] = {
215827,
215828,
215829,
},
["Accolito della Mietitura Oscura"] = {
215832,
215833,
215834,
},
["Set Quest Credit for End of Saga"] = {
215838,
},
["Evocazione: Vilfamigli"] = {
215842,
},
["Zone Support - All Zones / Building Activation Manager"] = {
215843,
},
["Vilfamiglio"] = {
215844,
215847,
},
["Spore Disperse"] = {
215845,
},
["Sacca delle Sei Anime"] = {
215850,
215853,
215858,
215865,
215866,
215867,
215868,
215869,
218837,
},
["Cancel Ride Vethir"] = {
215851,
},
["Giustiziera"] = {
215854,
215903,
215907,
215951,
227259,
},
["Terra in Fiamme"] = {
215856,
215860,
215872,
215876,
},
["Ombre all'Inseguimento"] = {
215861,
215873,
215883,
436950,
436996,
},
["Event: Player to Vargoth"] = {
215862,
},
["Aura: Vargoth Ping Player"] = {
215863,
},
["Maree Crescenti"] = {
215874,
218554,
242458,
268027,
376954,
376959,
376991,
376994,
440293,
1283141,
1283142,
1283144,
1283343,
1283349,
1283350,
1312843,
},
["Boost 2.0 [Mage|Frost] - Watch for Ice Lance With Fingers of Frost"] = {
215878,
},
["Boost 2.0 [Mage|Frost] - On Ice Lance With Fingers of Frost"] = {
215880,
},
["Boost 2.0 [Mage|Frost] - Watch for Fingers of Frost"] = {
215881,
},
["Cosmetic Fel Eruption"] = {
215882,
},
["Matrona degli Imp - Richiamo Imp Casuale"] = {
215892,
},
["Esplosione Vilsfera"] = {
215905,
},
["Pietra della Salute di Iranima"] = {
215909,
},
["Longevità Feroce"] = {
215911,
},
["Eco Rivelatori"] = {
215912,
},
["Conversation - Vethir Flavor"] = {
215914,
},
["Stivali dell'Efficienza"] = {
215915,
},
["Travestimento da Pirata d'Emergenza"] = {
215916,
},
["Truthguard Area Trigger"] = {
215919,
227258,
254055,
},
["Nova Guardiana"] = {
215921,
},
["Visione di Orik Cuorsincero"] = {
215922,
215924,
},
["Visione di Travard"] = {
215926,
215927,
},
["Carica Famelica"] = {
215928,
215931,
266935,
304204,
304206,
318370,
318371,
467105,
467106,
},
["Ragno Dirompente"] = {
215929,
},
["Visione di Efrina"] = {
215930,
215932,
},
["Visione di Tahu"] = {
215933,
215934,
},
["Libro di Insulti Mangiucchiato"] = {
215935,
},
["Scintilla della Bacchetta"] = {
215937,
},
["Cosmetic - Holy Glow"] = {
215939,
},
["Pustola Malata"] = {
215943,
215945,
215946,
215950,
},
["Wand Spark Guardian Aura"] = {
215947,
},
["Evocazione: Scintilla della Bacchetta 1"] = {
215948,
},
["Evocazione: Scintilla della Bacchetta 2"] = {
215953,
},
["Evocazione: Scintilla della Bacchetta 3"] = {
215954,
},
["Sentiero dei Valarjar"] = {
215956,
215964,
215965,
216010,
216011,
216012,
216013,
216014,
216015,
},
["Curiosità di Xavier"] = {
215957,
},
["Doppio Raggio"] = {
215961,
},
["Affascinato"] = {
215966,
228576,
234268,
356129,
},
["Boost 2.0 [Mage|Frost] - Frost Nova Refunder"] = {
215968,
},
["Esplosione di Sangue Violenta"] = {
215971,
215975,
},
["Incubo Putrescente"] = {
215973,
215988,
465266,
466079,
},
["Selia Area Trigger"] = {
215981,
},
["Spirito del Redentore"] = {
215982,
217941,
},
["Quin'el Area Trigger"] = {
215983,
},
["Coura Area Trigger"] = {
215984,
},
["No Ember Spawns"] = {
215991,
},
["Puntura di Mana"] = {
215993,
235984,
235992,
},
["Trasformazione Avvizzito"] = {
215994,
},
["Sguardo di Odyn"] = {
215997,
},
["_JKL - Aciton Set Focus Bug"] = {
215998,
},
["Caos Corrompente"] = {
216009,
},
["Evocazione: Scintilla della Bacchetta 4"] = {
216017,
},
["Murloc Dad Attire"] = {
216018,
},
["Murloc Mom Attire"] = {
216021,
},
["Raggio di Orbyth"] = {
216022,
},
["Barriera Sacra"] = {
216023,
249365,
260585,
262248,
279035,
281780,
369031,
400608,
427468,
427474,
428691,
441897,
},
["Ferita Instabile"] = {
216024,
},
["Zona Fatua"] = {
216026,
216027,
465283,
465284,
},
["Inseguimento Rapido"] = {
216028,
418986,
},
["Portale: Picco della Serenità"] = {
216029,
312010,
},
["Campione: Belath Lamachiara"] = {
216031,
},
["Item Aura"] = {
216042,
230207,
230211,
},
["Fiamma del Terrore"] = {
216043,
},
["Urlo del Tormentato"] = {
216044,
},
["Set: Maglia della Crociata Scarlatta"] = {
216045,
},
["Set: Piastre della Crociata Scarlatta"] = {
216046,
},
["Evocazione: Guviena"] = {
216056,
216057,
},
["Perseveranza del Martire d'Ebano"] = {
216059,
237844,
},
["Evocazione: Arcimago Vargoth"] = {
216060,
},
["Ombra del Cercatore"] = {
216066,
216068,
216069,
216070,
216091,
216103,
},
["Rabbia Travolgente"] = {
216072,
216073,
},
["Impeto di Nebbia"] = {
216074,
},
["Set Quest Credit for Brother's Trail"] = {
216077,
},
["Starting Area Marker (A)"] = {
216078,
},
["Starting Area Marker (H)"] = {
216079,
},
["Arcimago Vargoth è Vicino"] = {
216080,
},
["Bomba Scoiattolo Meccanica"] = {
216085,
216092,
216093,
320793,
320825,
320830,
},
["Contusione Sfrenata"] = {
216088,
},
["Ritssyn Cigliardenti"] = {
216089,
},
["Oh, Accidenti!"] = {
216099,
},
["Esplosione Incontrollata"] = {
216110,
216111,
},
["Clear Area"] = {
216112,
},
["Phin Ping - Bad Pile"] = {
216119,
},
["Invocazione della Luce"] = {
216122,
},
["Brivido Mortale"] = {
216123,
216155,
216177,
269973,
},
["Corruzione del Sangue"] = {
216128,
252595,
252600,
253579,
255045,
255446,
255705,
256892,
257320,
262987,
277048,
454007,
1248785,
},
["Zanna Corrotta"] = {
216129,
},
["Evocazione: Occhio Risolutore Raggrinzito"] = {
216131,
216132,
},
["Cacciamanti"] = {
216133,
},
["Cipiglio Infuocato"] = {
216139,
},
["Danza delle Piume"] = {
216142,
216198,
216205,
},
["Distorsione Infinita"] = {
216146,
},
["Natura Ardente"] = {
216152,
216159,
},
["Gemelle Eredar"] = {
216153,
216156,
216162,
},
["Evocazione: Gemelle Eredar"] = {
216154,
},
["Dama Sacrolash"] = {
216157,
},
["Gran Strega Alythess"] = {
216160,
},
["Teletrasporto Terreste dell'Oculus"] = {
216163,
},
["Contusione di Vilanima"] = {
216164,
},
["Aura: Nightborne Soulstone Useable"] = {
216166,
},
["Invis Check"] = {
216171,
},
["Assalti Magistrali"] = {
216172,
},
["Evocazione: Veicolo di Salvataggio Vilpipistrello"] = {
216174,
225306,
},
["Rivelazione di Su Hee"] = {
216179,
},
["Perforazione d'Energia"] = {
216184,
216185,
216186,
},
["Evocazione: Cristalli Pulsanti"] = {
216193,
},
["Dardo d'Ombranima"] = {
216210,
},
["Conversation - Vydhar Flavor"] = {
216211,
},
["Volo: Rifugio Tirosaldo"] = {
216213,
216216,
},
["Focus Rituale"] = {
216215,
216223,
216226,
216529,
216530,
216534,
346447,
},
["Proposito Fiammeggiante"] = {
216227,
},
["Suggello del Potere"] = {
216228,
216229,
},
["Modello: Maschera di Pellefiera (Grado 2)"] = {
216231,
},
["Modello: Guanti di Pellefiera (Grado 2)"] = {
216232,
},
["Modello: Pantaloni di Pellefiera (Grado 2)"] = {
216233,
},
["Modello: Paramani del Battagliero (Grado 2)"] = {
216234,
},
["Modello: Elmo del Battagliero (Grado 2)"] = {
216235,
},
["Modello: Gambiere del Battagliero (Grado 2)"] = {
216236,
},
["Dardo di Cristallo"] = {
216243,
},
["Vigore Cristallino"] = {
216248,
216252,
},
["Vincolato nelle Fiamme"] = {
216256,
216257,
221429,
221430,
},
["Client-Side Trail"] = {
216258,
221806,
},
["Contemplazione Profonda"] = {
216268,
},
["Allowance Aura"] = {
216269,
},
["Turbine Globale"] = {
216274,
},
["Conversation: Champion Kira"] = {
216275,
},
["Visione Ristretta"] = {
216277,
216289,
},
["Gelo nelle Ossa"] = {
216291,
216294,
},
["Fino alla Fine"] = {
216293,
276822,
},
["Evocazione: Ghiaia"] = {
216297,
},
["Evocazione: Scheggia"] = {
216298,
},
["Scatto dell'Essenza"] = {
216303,
},
["Pietra dell'Anima dei Nobili Oscuri"] = {
216307,
233595,
233621,
235223,
},
["Mangiata da Seduti"] = {
216322,
262289,
},
["Crociato Vendicatore"] = {
216331,
216371,
281465,
394088,
},
["Stufato con Patate"] = {
216333,
216334,
},
["Legion Invasion Spawn Cosmetic"] = {
216335,
222514,
},
["Azzeramento Missione"] = {
216336,
241751,
},
["Rappresaglia della Natura"] = {
216340,
},
["Incisione Runica"] = {
216341,
268207,
268210,
288097,
469379,
},
["Segno Stellare: Drago"] = {
216344,
},
["Segno Stellare: Cacciatore"] = {
216345,
},
["Carré di Costine"] = {
216347,
216354,
},
["Nata dall'Acqua"] = {
216355,
},
["Leave for Broken Shore Client Scene"] = {
216356,
225147,
},
["Intaglio Runa"] = {
216357,
216358,
},
["Inferno Crescente"] = {
216359,
216369,
339231,
390158,
},
["Mythic HP Overflow Adjustor"] = {
216362,
},
["Maintain Summon: Phin"] = {
216364,
},
["Balista Esplosiva"] = {
216365,
},
["Rifioritura della Terra"] = {
216366,
},
["Eternal Tether Periodic"] = {
216370,
},
["Battaglia per l'Exodar"] = {
216378,
220513,
},
["Kathra'natir Cosmetic Beam"] = {
216381,
},
["Trasporto Due Barili"] = {
216397,
217943,
},
["Runa Purificata"] = {
216403,
216404,
251665,
251666,
},
["Dissacrazione Infetta"] = {
216408,
},
["Purificazione dell'Ombra"] = {
216409,
},
["Conversation: Yalia Yells"] = {
216415,
},
["Disc Priest Spell Bar"] = {
216416,
},
["Holy Priest Spell Bar"] = {
216419,
},
["Terzo Vento"] = {
216431,
356689,
},
["Trasporto Barile - Braccio Destro"] = {
216439,
},
["Trasporto Barile - Braccio Sinistro"] = {
216440,
},
["Evocazione: Eitrigg"] = {
216443,
233790,
269222,
277385,
277386,
305920,
},
["Mano del Giudizio"] = {
216444,
},
["Cancel Eitrigg Aura"] = {
216447,
},
["Move Like No Other: Sneaky Imp's Trail"] = {
216454,
},
["Bolla Salmastra"] = {
216456,
216460,
216462,
297324,
297333,
297335,
297338,
297396,
297397,
297398,
297402,
302989,
302992,
303272,
303276,
},
["Frammento dell'Instabilità"] = {
216457,
1260264,
1260269,
},
["Apparizione Anima Tormentata"] = {
216459,
},
["Canna da Pesca di Sottoluce"] = {
216461,
216487,
216489,
216490,
216491,
216492,
},
["Frantumazione Frammento"] = {
216466,
},
["Fai Nevicare"] = {
216467,
},
["Pozione d'Acqua Salata"] = {
216468,
},
["Emote - HandsClosed"] = {
216469,
},
["Conversation: Emmarel End Speech"] = {
216477,
218560,
},
["Colpo d'Energia"] = {
216478,
216485,
216495,
216498,
},
["Evocazione: Dalton"] = {
216497,
},
["Vuoto Interminabile"] = {
216501,
278442,
278473,
278477,
},
["Cancel Dalton Aura"] = {
216503,
},
["Ondata Devastante"] = {
216504,
216507,
216517,
276984,
276985,
276986,
276988,
375385,
},
["Cosmetic - Kathra Beam State"] = {
216505,
},
["Scommessa della Fiamma Nera"] = {
216506,
216509,
216992,
216995,
217000,
217006,
},
["Sorte Celestiale"] = {
216519,
216521,
},
["Demonology Skull Visual Test"] = {
216524,
},
["A Final Offer: Summon Kil'jaeden"] = {
216525,
},
["Occhiali Fantabirra XL"] = {
216526,
},
["A Final Offer: Summon Portal"] = {
216532,
},
["A Final Offer: Portal Runes"] = {
216533,
},
["Generic - Earthquake Camera Shake - 4 sec - Only Seen By Caster"] = {
216537,
},
["Cosmetic - Demonic Circle - Teleport Visual [Spawn]"] = {
216540,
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
["Cosmetic - Demonic Circle - Teleport Visual"] = {
216563,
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
["Unexpected Visitors: Caria & Varedis Leave"] = {
216609,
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
["The Invasion of Niskara: Teleport to the Niskara Scenario - Altruis Version"] = {
216677,
},
["The Invasion of Niskara: Scenario Start Client-Side Scene"] = {
216678,
},
["Attivazione Console di Comando"] = {
216679,
232566,
232591,
},
["The Invasion of Niskara: Teleport to the Niskara Scenario - Kayn Version"] = {
216680,
},
["Fine della Notte"] = {
216688,
339341,
},
["Cristallo di Ghiaccio"] = {
216696,
},
["Impulso Gelido"] = {
216697,
460623,
},
["Mietitura d'Anime"] = {
216698,
440002,
469172,
},
["Feign and Come Back to Life"] = {
216709,
},
["Consumo Anima Tormentata"] = {
216714,
},
["Scarica Fatua"] = {
216718,
1235362,
1271479,
1295237,
1295243,
},
["Anello delle Ombre"] = {
216723,
216725,
216726,
216727,
216728,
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
["Potere in Eccesso"] = {
216745,
216746,
459275,
459276,
459282,
459320,
},
["Evocazione: Avvizzito Esule"] = {
216747,
219220,
223091,
223745,
},
["Evocazione: Avvizzito Berserker"] = {
216750,
},
["Evocazione: Avvizzito Furioso di Mana"] = {
216752,
},
["Evocazione: Avvizzito Veggente della Magia"] = {
216753,
},
["Ondata Oscura"] = {
216756,
216866,
234685,
234686,
235047,
235048,
235049,
235050,
261669,
261670,
261672,
261674,
261675,
345067,
},
["Espulsione d'Energia"] = {
216763,
216765,
216766,
216770,
216771,
216772,
216779,
386077,
386338,
},
["Vilbrace"] = {
216768,
216781,
216794,
227446,
},
["Legertha Cosmetics"] = {
216778,
},
["Ping Guard"] = {
216784,
370202,
370210,
370214,
},
["Seguace: Loren Zoccolo Tempestoso"] = {
216785,
},
["Seguace: Rexxar"] = {
216787,
273025,
},
["Seguace: Maestra delle Bestie Hilaire"] = {
216788,
},
["Seguace: Addie Frizzabrago"] = {
216789,
},
["Seguace: Hemet Nesingwary"] = {
216790,
},
["Seguace: Predatore Blake"] = {
216791,
},
["Ping Citizen"] = {
216792,
334278,
},
["Seguace: Halduron Alachiara"] = {
216793,
},
["Phin Ping - Check House"] = {
216795,
},
["Danza delle Spine"] = {
216796,
},
["Divoramento Fanatico"] = {
216797,
216826,
},
["Richiamo Lame"] = {
216799,
},
["Furto Uovo"] = {
216800,
216809,
216811,
},
["Completamento Indovinello della Terra"] = {
216801,
216840,
},
["Pozione della Sfida"] = {
216802,
},
["Pozione dell'Invisibilità Irrilevante"] = {
216805,
},
["Balzo Malvagio"] = {
216808,
216834,
},
["Pozione dei Sensi Affinati"] = {
216810,
},
["Proiezione Spirituale"] = {
216816,
},
["Tu Fa Bum!"] = {
216817,
216822,
},
["Ashildir Intrappolato"] = {
216818,
},
["Carico di Mele"] = {
216827,
},
["Notteosi"] = {
216830,
216832,
216877,
216878,
219334,
},
["Evocazione: Costrutto"] = {
216835,
252240,
290709,
313731,
365779,
},
["Resti della Luce"] = {
216837,
},
["Conversation - H - Saurfang Flight"] = {
216838,
},
["Completamento Indovinelli"] = {
216839,
217606,
},
["Completamento Indovinello del Fiore"] = {
216841,
216842,
},
["Calcio alla Porta"] = {
216844,
217035,
},
["Completamento Indovinello della Purezza"] = {
216845,
216846,
},
["Mazzata Sismica"] = {
216847,
},
["Vilpietra dell'Anima dei Nobili Oscuri"] = {
216848,
},
["Dovere Sacro"] = {
216853,
1266403,
},
["Divoramento Locusta"] = {
216854,
},
["Aura: Vargoth Guardian Removal"] = {
216858,
},
["Disorientamento Fungino"] = {
216859,
},
["Giudizi del Puro"] = {
216860,
216869,
217848,
355858,
355867,
356047,
},
["Credit - Ritual Stone Destroyed"] = {
216863,
},
["Assorbimento Aethril"] = {
216865,
},
["Sedativo Temporale"] = {
216867,
},
["Presa Mangiamosche"] = {
216874,
},
["Avatar dell'Ombra"] = {
216885,
216887,
216888,
},
["Conversation - A - Danath Flight"] = {
216892,
},
["Potere della Luce"] = {
216894,
},
["Dissoluzione nel Vuoto"] = {
216900,
252489,
297330,
404172,
1221942,
1227907,
1236915,
1237943,
},
["Danno a Tempo"] = {
216902,
},
["Amore Mrlglr"] = {
216905,
},
["Forza Divoramondi"] = {
216909,
217039,
},
["Ondata di Terrore"] = {
216911,
216917,
216919,
249246,
249248,
358971,
358972,
358973,
358994,
358995,
},
["Ondate di Terrore"] = {
216916,
249250,
},
["Fiasca di Mana di Kel'danath"] = {
216918,
},
["7.0 Artifacts - Monk - Wyrmtounge - Carrying Grain"] = {
216921,
},
["Rilascio Grano"] = {
216922,
},
["Seguace: Julia Celeste"] = {
216923,
},
["Seguace: Delas Zannastrale"] = {
216924,
},
["Seguace: Arator il Redentore"] = {
216925,
},
["Seguace: Lothraxion"] = {
216926,
},
["The Invasion of Niskara: Fly"] = {
216927,
},
["Possesso Nucleo Energetico"] = {
216932,
},
["Withered Commander - Mayhem Mode"] = {
216937,
},
["Withered Commander - Follow Mode"] = {
216938,
},
["Seguimi!"] = {
216942,
},
["Baraonda!"] = {
216943,
216958,
317773,
317789,
319564,
},
["Nightborne Civilian Trust [DNT]"] = {
216949,
},
["Travestimento da Palanchino"] = {
216951,
228113,
},
["Kill Credit: Requesting Reinforcements"] = {
216954,
},
["Kill Credit: Farstriders"] = {
216955,
},
["Kill Credit: Rexxar"] = {
216956,
},
["Bearer Front Right"] = {
216959,
},
["Vilsegugio Immaturo"] = {
216962,
224201,
},
["Risonanza Elementale"] = {
216964,
216970,
1258895,
},
["Barra dell'Energia Viola"] = {
216966,
},
["Silgryn Transition Guardian Aura"] = {
216971,
},
["Credit - God-King Scene"] = {
216973,
},
["Conversation: Vereesa Help"] = {
216975,
},
["Conversation - Havi's Task"] = {
216979,
},
["Evocazione: Palanchino"] = {
216980,
},
["Aura Volpe Danzante"] = {
216982,
},
["Dissolvenza Occhio del Vuoto"] = {
216984,
},
["The Invasion of Niskara: Fade to Black"] = {
216986,
},
["Internal Only - Create Warlock Troops"] = {
216989,
},
["Assorbimento Energia Instabile"] = {
216998,
381574,
},
["Soffocamento Bestiale"] = {
217002,
217007,
},
["Nebbia Soporifera"] = {
217003,
217018,
249235,
249239,
356984,
},
["Res Timer"] = {
217004,
},
["Vittima"] = {
217005,
},
["Nube Soporifera"] = {
217012,
249240,
356985,
360229,
360235,
360239,
360260,
},
["Teletrasporto: Nave della Legione"] = {
217014,
},
["Teletrasporto: Tana di Kyrtos"] = {
217015,
},
["Sensi Amplificati"] = {
217016,
},
["Sensi Ottusi"] = {
217021,
},
["Incornamento Squarciante"] = {
217023,
},
["Richiamo Folla Inferocita"] = {
217028,
},
["Cassetta da Spalla"] = {
217030,
294337,
294339,
},
["Sparizione Spettro"] = {
217038,
},
["Illusione d'Ombra"] = {
217040,
217043,
217044,
249242,
249244,
249245,
},
["Divoramento Resti"] = {
217046,
217048,
217054,
1292442,
1292479,
1292483,
},
["Cosmetic - Kathra Explosion"] = {
217047,
},
["Rianimazione Ghoul"] = {
217050,
217069,
218968,
219005,
},
["Schiacciamento Manafrutta"] = {
217056,
217057,
217062,
},
["Assalto del Giudizio"] = {
217058,
},
["Intro Skybox"] = {
217061,
},
["Attivazione Pietra dell'Anima dei Nobili Oscuri"] = {
217063,
},
["Schianto Penoso"] = {
217066,
},
["Rilascio Birra"] = {
217067,
1236302,
},
["AI Cast - Empowered Runestone"] = {
217072,
},
["Raccolta Locuste"] = {
217074,
},
["Pietra Runica Potenziata"] = {
217077,
},
["Uccisioni Gloriose"] = {
217078,
},
["Canalizzazione Invisibile"] = {
217084,
235739,
382195,
},
["Getto di Mana"] = {
217085,
225404,
405870,
1226383,
1226431,
},
["Protezione Soporifera"] = {
217086,
},
["Assalto Doppialama"] = {
217087,
},
["Pugnalata Perforante"] = {
217091,
},
["Follia d'Ombra"] = {
217093,
249228,
},
["Conosci la tua Preda"] = {
217094,
},
["Rabbia Famelica"] = {
217095,
394413,
1221133,
1294002,
},
["The Invasion of Niskara: Step 01 - Summon Artillery Vehicle"] = {
217100,
},
["Vilvigore"] = {
217101,
219153,
387338,
},
["Artiglieria della Vilmartello"] = {
217102,
},
["Trasporto Conchiglia"] = {
217103,
},
["The Invasion of Niskara: Step 01 - Channel at Artillery Vehicle Facing Target"] = {
217105,
},
["Cupola Tonante"] = {
217114,
217115,
217116,
217117,
217118,
},
["Cosmetic - Daze (Head Swirl, Looping)"] = {
217120,
},
["Vento Vivente"] = {
217123,
217127,
217129,
217131,
217139,
217141,
},
["Viticcio dell'Incubo"] = {
217124,
217132,
},
["Trasformazione Crociato"] = {
217133,
},
["Warm Up For Fury Warrior Acquisition Scenario"] = {
217143,
},
["Inizio Gioco"] = {
217144,
},
["The Invasion of Niskara: Step 01 - Legion Devastator - Fel Cannon Cast"] = {
217147,
},
["Tomo delle Illusioni - Azeroth"] = {
217151,
217637,
},
["Planata Lunare"] = {
217153,
217155,
281521,
},
["The Invasion of Niskara: Step 01 - Legion Devastator - Fel Cannon Effect"] = {
217154,
},
["Rituale"] = {
217156,
235089,
235095,
235099,
235100,
258386,
258388,
278135,
280004,
280067,
280068,
293036,
293041,
308920,
312166,
319449,
320133,
329890,
338139,
1242450,
1257630,
1257652,
1264014,
1264044,
},
["Ferita Frastagliata"] = {
217157,
311122,
313674,
},
["Armi Scheggiate"] = {
217158,
},
["Rimprovero Arcano"] = {
217161,
},
["Azzeramento Gioco"] = {
217162,
},
["Corruzione Erbonirica"] = {
217164,
},
["Conosci la tua Preda: Unità Meccaniche"] = {
217168,
},
["Torrente d'Ombre"] = {
217169,
217176,
277060,
277061,
},
["Cacciatore di Unità Meccaniche"] = {
217170,
},
["Tomo delle Illusioni - Terre Esterne"] = {
217171,
217641,
},
["Tomo delle Illusioni - Nordania"] = {
217172,
217644,
},
["Tomo delle Illusioni - Cataclysm"] = {
217173,
217645,
},
["Tomo delle Illusioni - Signori Elementali"] = {
217174,
217649,
},
["Tomo delle Illusioni - Pandaria"] = {
217175,
217650,
},
["Tomo delle Illusioni - Segreti degli Shandaren"] = {
217177,
217651,
},
["Ferite Rimarginate"] = {
217178,
},
["Presa Avvizzito"] = {
217179,
220642,
220646,
220648,
},
["Tomo delle Illusioni - Draenor"] = {
217180,
217655,
},
["Ularogg Cosmetic"] = {
217181,
},
["Torrente del Vento"] = {
217182,
217190,
217197,
},
["Making Unfortified Arcwine"] = {
217189,
223149,
},
["Vintner Iltheux Fruit Stomp Start Conversation"] = {
217192,
},
["Colpo sul Muro"] = {
217193,
217195,
},
["Campionatura..."] = {
217194,
},
["Infusion Credit"] = {
217196,
},
["Nectar Credit"] = {
217199,
},
["Draught Credit"] = {
217201,
},
["Schiacciamento Grappoli"] = {
217202,
},
["Aggiunta Fruttombrosa"] = {
217203,
},
["Aggiunta Acqua Purificata"] = {
217204,
},
["Aggiunta Giglio Notturno"] = {
217205,
},
["Aggiunta Acqua Pura"] = {
217213,
},
["Aggiunta Acqua Pura - Primo"] = {
217214,
},
["Intensamente Dolce"] = {
217215,
},
["Aggiunta Grano"] = {
217216,
},
["Aggiunta Grano - Primo"] = {
217217,
},
["Pastinaca Giovane"] = {
217218,
},
["Aggiunta Birra Puzzolente"] = {
217219,
},
["Aggiunta Birra Puzzolente - Primo"] = {
217220,
},
["Potenziamento Lanterna"] = {
217223,
217231,
217275,
},
["Aggiunta Banane"] = {
217224,
},
["Aggiunta Banane - Primo"] = {
217225,
},
["Torrente Sfrenato"] = {
217229,
},
["Assaggio!"] = {
217232,
},
["Intro Jump"] = {
217233,
217234,
},
["Smaltimento Sbornia"] = {
217236,
},
["Ciclone Scatenato"] = {
217239,
217276,
217279,
},
["Conversation - Helya"] = {
217241,
},
["Monkey King - General Trigger 49"] = {
217244,
},
["Getto Massiccio"] = {
217249,
217277,
},
["Acqua Pura Aggiunta"] = {
217251,
},
["Fail - Timeout Failure Text"] = {
217252,
},
["Vapore di Acqua Pura"] = {
217256,
},
["Illusione: Fuoco Solare"] = {
217257,
},
["Illusione: Freddanima"] = {
217258,
},
["Teleport - Blackstone Span"] = {
217259,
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
["Thistleleaf - Hold Up Dreamleaf"] = {
217268,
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
["Enter Broken Shore Alliance"] = {
217273,
},
["Fail - Monkey King Says Random Failure Text"] = {
217274,
},
["Grano"] = {
217278,
217280,
},
["Making Arcwine Failed"] = {
217281,
},
["Grano Aggiunto"] = {
217282,
},
["Ettin Attack Building"] = {
217284,
},
["Birra Puzzolente"] = {
217286,
217287,
},
["Vapore di Birra Puzzolente"] = {
217288,
},
["Thassarian"] = {
217289,
},
["Birra Puzzolente Aggiunta"] = {
217290,
},
["Reputazione di Margoss"] = {
217291,
219392,
},
["Rimozione Mucchio di Grappoli Schiacciati"] = {
217292,
223159,
},
["Thistleleaf Cluster Guard - Conversation"] = {
217293,
},
["Banana Credit"] = {
217295,
},
["Banana Aggiunta"] = {
217296,
},
["The Monkey Kings Challenge - Main"] = {
217297,
},
["Event - Guarm Chomp"] = {
217298,
},
["Guarm Chomp"] = {
217303,
},
["Seguace: Meryl Viltempesta"] = {
217305,
},
["Conosci la tua Preda: Bestie"] = {
217306,
},
["Conosci la tua Preda: Demoni"] = {
217308,
},
["Evocazione: Margaux"] = {
217309,
},
["Seguace: Arcimago Vargoth"] = {
217310,
},
["Conosci la tua Preda: Draghi"] = {
217312,
},
["Cacciatore di Draghi"] = {
217313,
},
["Conosci la tua Preda: Elementali"] = {
217314,
},
["Conosci la tua Preda: Giganti"] = {
217316,
},
["Cacciatore di Giganti"] = {
217317,
},
["Conosci la tua Preda: Non Morti"] = {
217318,
},
["Cacciatore di Non Morti"] = {
217319,
},
["Conosci la tua Preda: Umanoidi"] = {
217320,
},
["Indicatore del Potere della Birra"] = {
217321,
},
["Cacciatore di Umanoidi"] = {
217322,
},
["Trigger Remove Stack of Stomp Grapes"] = {
217323,
},
["Trigger Remove Shadefruit"] = {
217327,
},
["Trigger Remove Purified Water"] = {
217328,
},
["Trigger Remove Night Lily"] = {
217329,
},
["Offerta Rifornimenti"] = {
217330,
218166,
},
["Completamento Birra"] = {
217331,
},
["Aura Completamento Birra"] = {
217332,
},
["Abandon Q:42868"] = {
217333,
},
["Riempimento Indicatore del Potere della Birra"] = {
217334,
},
["Indicatore del Potere della Birra Inferiore"] = {
217336,
217346,
},
["Rimozione Indicatore del Potere della Birra"] = {
217337,
},
["Folata Concentrata"] = {
217338,
217340,
217341,
217345,
241773,
241775,
},
["Force Cast Failure"] = {
217339,
},
["Ragnatela Vile"] = {
217342,
256401,
261911,
434828,
434830,
435466,
439205,
},
["Summon Apata Companion to Fly to Highmountain"] = {
217343,
},
["Forza del Vento"] = {
217347,
217348,
270203,
},
["Teleport - Attacker Starting Location"] = {
217350,
},
["Teleport - Defender Starting Location"] = {
217351,
},
["Malfunzionamento Arcano"] = {
217354,
},
["Ashildir Range Trigger"] = {
217358,
},
["Aging Chamber Kill Credit"] = {
217359,
},
["Vortice Turbolento"] = {
217360,
217361,
217362,
},
["Teleporter Switch Open Visual"] = {
217366,
},
["Ping Margaux 1"] = {
217367,
},
["Incubo Travolgente"] = {
217368,
217375,
},
["Ping Margaux 2"] = {
217370,
},
["Orchard Kill Credit"] = {
217371,
},
["Ping Margaux 3"] = {
217372,
},
["Distribution Kill Credit"] = {
217374,
},
["Messaggio Finale"] = {
217378,
217379,
217528,
217566,
217567,
217569,
217570,
},
["Affondo Uncinato"] = {
217385,
},
["Missili dell'Anima"] = {
217386,
233447,
},
["Condannato a Morte"] = {
217389,
},
["The Invasion of Niskara: Step 01 - Legion Devastator - Fel Cannon PC Effect"] = {
217393,
},
["Conversation: Muradin"] = {
217395,
217396,
217397,
217399,
217403,
217404,
217415,
217531,
217533,
217536,
217539,
217544,
217550,
217557,
217558,
217560,
217561,
217568,
217571,
217573,
217574,
},
["Assalti Ululanti"] = {
217398,
217401,
},
["Conversation: Falstad"] = {
217411,
217564,
217565,
},
["Turbine Arcano"] = {
217414,
225091,
225094,
225095,
329874,
424359,
},
["Illusione: Incubo"] = {
217435,
},
["Accelerazione Stanza d'Invecchiamento"] = {
217437,
217438,
},
["Illusione: Cronos"] = {
217440,
},
["Evocazione: Aquilone di Tug Tug"] = {
217441,
218623,
},
["Volo: Pandaria"] = {
217442,
217444,
},
["Apply Resting - Player is Indoors"] = {
217443,
},
["Test - Current Object Target"] = {
217445,
},
["Illusione: Mortefredda"] = {
217453,
},
["Spiriti dello Spirito"] = {
217461,
},
["Fase Elya"] = {
217472,
},
["Sguardo di Collidus il Guardiano Distorcente"] = {
217473,
217474,
226902,
},
["Ululato di Hati"] = {
217475,
217477,
217503,
},
["Throw Shadefruit Visual"] = {
217476,
},
["Vilsoggiogamento"] = {
217480,
},
["Birra Stagionale Tempestosa"] = {
217481,
},
["Throw Purified Water Visual"] = {
217482,
},
["Throw Silver Jasmine Visual"] = {
217485,
},
["Evocazione: Mistico Vilroccia"] = {
217486,
217487,
},
["Evocazione: Domatore di Bestie Vilroccia"] = {
217488,
},
["Birra Scura di Gordok"] = {
217489,
},
["Attune Beam: Blue"] = {
217492,
},
["Fine dei Giochi"] = {
217493,
217972,
272069,
},
["Armatura Ardente"] = {
217495,
231363,
334417,
},
["Frammento della Prigione del Traditore"] = {
217496,
217500,
},
["Birra Rosso Sangue di Mannoroth"] = {
217504,
},
["Stomp Fruit Success Dialog Trigger"] = {
217506,
223158,
},
["Tich Light"] = {
217507,
},
["The Invasion of Niskara: Step 01 - Summon Fel Bat Rescue Vehicle"] = {
217513,
},
["Spezzaossa"] = {
217515,
217516,
217542,
},
["Contaminazione Traboccante"] = {
217517,
217518,
217527,
217529,
},
["Pilastri del Portale Oscuro"] = {
217519,
217551,
337065,
337096,
346499,
346500,
},
["The Invasion of Niskara: Step 01 - Felbat Rescue Exit Seat Spell"] = {
217520,
},
["Suramar Demon Reaction Ping - Demon"] = {
217538,
},
["Nutrimento Draco di Pietra"] = {
217547,
},
["Positioner Child Test"] = {
217552,
},
["Fonte Instabile"] = {
217553,
},
["Vilscarica Caotica"] = {
217554,
217555,
217590,
217715,
223421,
223422,
223424,
223425,
223428,
},
["Rabbia Antica: Fuoco"] = {
217563,
},
["Bloodtotem Ancestor Cosmetic"] = {
217572,
},
["The Final Message: Abandon Quest"] = {
217576,
},
["Assalto Torturato"] = {
217581,
217620,
217629,
},
["Lama Salmastra"] = {
217582,
217584,
217587,
217588,
},
["Tormento Arcano"] = {
217583,
395650,
395651,
1278280,
1278777,
1278781,
1278787,
1278904,
1278905,
1278931,
1278972,
1279016,
},
["Creazione Spedizione - Truppe - Stregone - Accolito- Invocatori della Mietitura Oscura"] = {
217592,
},
["Vifiamma Vivente"] = {
217593,
217595,
217600,
},
["Richiamo Truppe - Stregone A - Invocatori della Mietitura Oscura"] = {
217594,
},
["Cappello Mistico da Matricola"] = {
217597,
},
["Brewmaster - General Trigger 50"] = {
217608,
},
["Molatura Cristallo"] = {
217613,
},
["Teletrasporto: Inseguitore dell'Alleanza"] = {
217614,
228799,
290398,
},
["Nightwell Font - Missile"] = {
217616,
},
["Fonte del Pozzo Oscuro"] = {
217617,
},
["Viaggio: Tempio della Serpe di Giada"] = {
217618,
},
["Elya Phase"] = {
217619,
},
["Credit - Shield Examined"] = {
217623,
},
["Elya Transform"] = {
217632,
},
["Cinta Invernale di Ovyd"] = {
217634,
217642,
217647,
},
["Nightwell Font - Kill Credit"] = {
217636,
},
["Raccolta Energia"] = {
217640,
218813,
232379,
253407,
311274,
1228108,
1228140,
},
["Resurrezione Terra"] = {
217648,
},
["Cristalli di Faglia Piccoli"] = {
217652,
},
["Nightwell Bunny Spawn"] = {
217656,
},
["Scenario - Summon Summerpetal 1a"] = {
217659,
},
["Elya Books A"] = {
217664,
},
["Elya Books B"] = {
217665,
},
["Scenario - Summon Summerpetal 2"] = {
217666,
},
["Scenario - Summon Monkey King 1a"] = {
217667,
},
["Chiamata del Maestro"] = {
217668,
},
["Scenario - Summon Monkey King 2"] = {
217669,
},
["Infuse Arcwine Kill Credit"] = {
217672,
},
["Ping Daglop - Questgiver"] = {
217678,
},
["The Invasion of Niskara: Step 02 - Demon Hunters Jump"] = {
217680,
},
["Invocatori della Mietitura Oscura"] = {
217682,
217683,
217684,
224291,
224292,
224293,
},
["Lancio Salsiccia"] = {
217685,
},
["Throw Sausage Impact"] = {
217686,
},
["Rinfresco di Meryl"] = {
217687,
},
["Credit - Shield Examined (Delay)"] = {
217696,
},
["Evocazione: Spia Nobile Oscura"] = {
217698,
},
["Guardiano Opalescente"] = {
217700,
},
["Compiti a Casa Aggiuntivi"] = {
217704,
217821,
},
["Rendezvous Effect"] = {
217706,
},
["Detenzione!"] = {
217707,
},
["Famoso Cappello a Salsiccia di Gravil Trecciadoro"] = {
217708,
},
["Start Bullet Hell"] = {
217709,
217711,
217712,
217713,
217714,
},
["Espulso!"] = {
217710,
},
["Tomba di Sargeras"] = {
217717,
},
["Evocazione: Inseguitore Scudo"] = {
217718,
},
["End Bullet Hell"] = {
217720,
},
["_JKL - Transform Test 2"] = {
217722,
},
["Incineratus"] = {
217724,
217726,
217732,
217737,
},
["Bombardamento Orbitale"] = {
217734,
217736,
222182,
},
["Mantello delle Vilfiamme"] = {
217735,
217741,
},
["Squarcio Arcano"] = {
217739,
217823,
290014,
1223222,
},
["Trasporto Uova"] = {
217743,
},
["Partenza"] = {
217751,
221360,
308001,
333678,
346532,
364788,
386403,
},
["Evocazione: Sergente Nobile Oscuro"] = {
217753,
},
["Vilmotore"] = {
217754,
225713,
226226,
235783,
240062,
241764,
241769,
},
["Evocazione: Tenente Piet"] = {
217755,
},
["Testa Parlante di Elvire"] = {
217757,
},
["Testa Parlante di Oculeth"] = {
217758,
},
["Vineyard Teleport and Kill Credit"] = {
217759,
},
["Play Hub Scene: Chapter 1"] = {
217760,
},
["Condivisione Arcavino"] = {
217761,
},
["Formula: Tomo delle Illusioni - Signori Elementali"] = {
217762,
},
["Folgore Insettoide"] = {
217763,
},
["Torcibudella Selvaggio di Lorcan"] = {
217764,
},
["The Invasion of Niskara: Step 02 - Altruis/Kayn Give the Order Private Conversation"] = {
217767,
},
["Bribe Arluin Credit/Mana Spend"] = {
217772,
},
["Legion Command Center: Engine Plume"] = {
217773,
},
["Illusione: Runa della Lama di Ghiaccio"] = {
217776,
},
["Divoramento Mentale"] = {
217777,
217778,
},
["Aggiornamento Fase"] = {
217781,
259239,
260807,
332832,
},
["Balzo sul Vilpipistrello"] = {
217798,
},
["Evocazione: Julia Celeste"] = {
217799,
224350,
},
["Pozzo Vilgravitazionale"] = {
217809,
},
["Niskaran Felbat No Rider Peridoic"] = {
217811,
},
["Destino di Hodir"] = {
217812,
},
["Fu Zan"] = {
217813,
},
["Ritrovamento Fu Zan"] = {
217814,
},
["Balzo Potenziato"] = {
217815,
218028,
1285695,
},
["Wave Event Start Ready"] = {
217816,
},
["Wave Event Conversation"] = {
217817,
},
["Apparizione Effetti"] = {
217822,
},
["Impulso Instabile"] = {
217826,
217940,
},
["Pickup Trigger Convo"] = {
217829,
},
["Rabbia Antica: Gelo"] = {
217831,
},
["The Trial at the Temple - Abandon"] = {
217833,
217862,
217863,
217864,
},
["Rabbia Antica: Arcano"] = {
217834,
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
225104,
299101,
},
["Stella Marina con Filo"] = {
217842,
},
["Creazione Fiala di Energia del Pozzo Oscuro"] = {
217843,
},
["Piccolo Apparato Afferrante"] = {
217844,
},
["Pickup Arcwine Credit"] = {
217845,
},
["Kill Credit: Survival Failed"] = {
217847,
},
["Branco Spirituale"] = {
217850,
226888,
},
["Disvelamento Rune"] = {
217857,
},
["Rune della Protezione"] = {
217858,
217859,
},
["Activate CellBlock 3-5x1"] = {
217865,
},
["Marchio di Sigvid"] = {
217866,
217867,
217873,
},
["Bevanda"] = {
217880,
260151,
262568,
274913,
274914,
335690,
343552,
348436,
396560,
396919,
396920,
452382,
452384,
454702,
454703,
454704,
461072,
1216439,
1232924,
1269918,
1269919,
1277461,
1286536,
1290929,
1291791,
1291831,
1291949,
1291950,
1291951,
1291952,
1291953,
1291954,
1291955,
1300125,
1303338,
},
["Apertura Porta della Cella"] = {
217881,
},
["Possesso Remi"] = {
217882,
217910,
},
["Disattivazione Abilità Passive Leggendari"] = {
217883,
},
["Dardo di Brina"] = {
217884,
},
["Aeosera Nascosta"] = {
217885,
},
["Clear Aeosera Aura"] = {
217886,
},
["Quintessenza Sconfinata"] = {
217887,
218277,
222542,
},
["Energie Grezze"] = {
217892,
217899,
305361,
},
["Fiamme Iraconde"] = {
217893,
217897,
217900,
217903,
217907,
},
["Rituale di Nobundo"] = {
217896,
},
["Costruzione..."] = {
217898,
},
["Inizio Litigio"] = {
217904,
},
["Fine Litigio"] = {
217906,
},
["Exit Taxi"] = {
217915,
},
["Costume Formidabile da \"Grommash\""] = {
217917,
},
["Ping Rowboat"] = {
217918,
},
["Scarica di Febbre"] = {
217923,
},
["Corrente Squarciante"] = {
217926,
302153,
302170,
1254251,
},
["Urtinfernale"] = {
217931,
217934,
248505,
248506,
},
["Indicatore Fuori Portata"] = {
217932,
228413,
},
["Update Quest Extra data"] = {
217935,
},
["Scarto Barili"] = {
217944,
},
["Scarto Barile Sinistro"] = {
217945,
},
["Distruzione Bottiglia"] = {
217960,
},
["Richiamo della Vilmartello"] = {
217961,
219975,
},
["Kill Credit: New Blood"] = {
217962,
},
["The Invasion of Niskara: Fel Hammer Beam - Channel"] = {
217963,
},
["Uovo Fossilizzato"] = {
217964,
},
["The Invasion of Niskara: Step 05 - Call in the Fel Hammer - Part 2"] = {
217965,
},
["Sentry Spawn Spell"] = {
217971,
},
["Bozzolo di Schiuma Marina"] = {
217976,
},
["Copertura in Ginocchio"] = {
217977,
},
["Spire Visual Bunny State"] = {
217980,
235533,
},
["Raduno dei Difensori"] = {
217984,
},
["Infezione del Tormento"] = {
217987,
217989,
217990,
},
["The Invasion of Niskara: Step 06 - Kil'jaeden Base FX & Damaging Area Trigger"] = {
217988,
},
["Dardo Brinoso"] = {
217991,
298820,
},
["Wardens: Intro Conversation"] = {
217999,
},
["Retrieve Chest 01"] = {
218002,
},
["Perdizione di Kil'jaeden"] = {
218004,
},
["Ascia Runica Brillante"] = {
218006,
},
["Velen Interact Dummy"] = {
218007,
},
["Scarto Barile Destro"] = {
218008,
},
["Wardens: Outro Conversation"] = {
218010,
},
["Turbine Runico"] = {
218017,
},
["Risonanza Cristallina"] = {
218020,
218021,
},
["Lame Rinomate"] = {
218022,
},
["Onore dell'Eroe"] = {
218023,
218029,
218036,
218084,
218086,
328583,
328584,
},
["The Invasion of Niskara: Fel Hammer Beam - Effect"] = {
218052,
},
["Venomous Spiderling Summoned Spider Spawn"] = {
218073,
},
["Contusione Gigantesca"] = {
218077,
1216812,
},
["Portale Tascabile delle Mascotte"] = {
218078,
},
["Cosmetic ettin throw"] = {
218080,
},
["Lamaluna"] = {
218081,
218085,
},
["Raccolta Cassa"] = {
218088,
},
["Ruggito di Acquafonda"] = {
218090,
218112,
},
["Kramer Test MC"] = {
218106,
219447,
},
["Incubo Puro"] = {
218108,
},
["Fiammata della Torcia"] = {
218110,
},
["Tagliuzzamento Carne"] = {
218111,
218167,
},
["Riconoscimento Invisibilità Sovrintendente"] = {
218116,
},
["Quest Invis"] = {
218119,
245408,
},
["Caravan Escort Death Aura"] = {
218120,
},
["Deepholm Fly In Intro Scene"] = {
218125,
},
["Evocazione Runa Arcana"] = {
218128,
},
["Retrieve Chest 02"] = {
218129,
},
["Costume da Banshee"] = {
218131,
218132,
},
["Vendetta di Uldgar"] = {
218133,
218134,
218135,
},
["Invigorimento Arcano"] = {
218136,
},
["Retrieve Chest 03"] = {
218139,
},
["Conversation - Gryphon Argument"] = {
218147,
},
["Collasso Solare"] = {
218148,
218152,
218155,
223734,
225134,
225746,
229737,
},
["Pellegrinaggio"] = {
218156,
},
["Posa Soprannaturale"] = {
218158,
},
["Evocazione: Scorta Carovana del Vino"] = {
218159,
},
["Roccia Dura"] = {
218165,
226885,
295546,
309688,
309711,
},
["Sacco di Farina"] = {
218171,
},
["Calcio dello Yak"] = {
218174,
},
["Spawn - Replace 2H with 2HL"] = {
218176,
},
["Giudizio Superiore"] = {
218178,
231644,
231663,
414019,
},
["Further Training: Kill Credit"] = {
218179,
218180,
218181,
},
["Addestramento Ulteriore"] = {
218182,
218185,
218186,
},
["Vecchia Trappola per Orsi"] = {
218188,
},
["The Collapse: Teleport Back to Entrance"] = {
218193,
},
["Aumento Salute"] = {
218194,
},
["Sblocco Avvizzito Berserker"] = {
218195,
},
["Elmo Feroce di Ondry'el"] = {
218196,
},
["Ragno Demoniaco"] = {
218202,
},
["Raffica di Gelo"] = {
218206,
218207,
264969,
264972,
264973,
264986,
264987,
264988,
264989,
264990,
264991,
264992,
264998,
264999,
387652,
387655,
449871,
449873,
1257605,
1257608,
1257614,
1257644,
1259277,
1260307,
1273023,
1273024,
1280104,
1280115,
1280117,
1280118,
1310270,
1310307,
},
["Evocazione: Finna Bjornsdottir"] = {
218210,
},
["Finna Torbjornsdottir è Vicina"] = {
218211,
},
["Evocazione: Guardia Sinistra"] = {
218212,
},
["Evocazione: Guardia Destra"] = {
218213,
},
["Evocazione: Ragnvald Dragenìa"] = {
218214,
},
["Evocazione: Guardie"] = {
218215,
},
["Ragnvald Dragenìa è Vicino"] = {
218216,
},
["Aura: Azioni Guardiano Finna"] = {
218221,
},
["Aura: Azioni Guardiano Ragnvald"] = {
218223,
},
["Risucchio Energia"] = {
218224,
293024,
},
["Evocazione: Beccotonante"] = {
218227,
223171,
},
["Effetto Rampino"] = {
218242,
219382,
219388,
414440,
},
["The Invasion of Niskara: Step 07 - Scenario End Client-Side Scene"] = {
218243,
},
["The Invasion of Niskara: Step 05 - Everyone Step Back"] = {
218244,
},
["Torrente Artico"] = {
218245,
218246,
258747,
258748,
},
["Flrgl Drgl Drgl Grgl"] = {
218250,
218251,
},
["Scheggia Lenitiva di Fagliaroccia"] = {
218252,
},
["Vera dei Sussurri Calmanti"] = {
218254,
},
["Maschera della Furia dell'Arcanista"] = {
218257,
},
["Colpo della Meteora"] = {
218258,
},
["Sblocco Furioso di Mana"] = {
218259,
},
["Lenti del Veggente Magico Dellian"] = {
218260,
},
["The Invasion of Niskara: Felsoul Jailer Soul Prison - Channel"] = {
218264,
},
["Conversation - Portal Destroyed"] = {
218265,
},
["The Invasion of Niskara: Felsoul Jailer Soul Prison - Missile"] = {
218266,
},
["Conversation - Last Portal Destroyed"] = {
218267,
},
["Disco Invocatore delle Stelle"] = {
218269,
},
["Sblocco Veggente della Magia"] = {
218270,
},
["Sblocco Invocatore delle Stelle"] = {
218271,
},
["Conversation - Skovald Defeated"] = {
218272,
},
["Risucchio Vitale"] = {
218274,
229706,
},
["Evocazione: Avvizzito Invocatore delle Stelle"] = {
218276,
},
["Integratore Inquietante"] = {
218279,
},
["Scudo di Sangue"] = {
218281,
},
["Boost 2.0 [Druid|Feral] - Advanced Combat A - Watcher"] = {
218282,
},
["Boost 2.0 [Druid|Feral] - Advanced Combat B - Watcher"] = {
218283,
},
["Conversation - Havi Transform"] = {
218288,
},
["Salvataggio Cittadino Terrorizzato"] = {
218296,
},
["Percorso Aereo"] = {
218299,
218950,
224156,
351457,
},
["Creazione Carico Truppe - Sciamano - B - Elementali Superiori"] = {
218300,
},
["Richiamo Truppe - Sciamano - Elementali Superiori"] = {
218301,
},
["Creazione Carico Truppe - Sciamano - Geomanti"] = {
218302,
},
["Richiamo Truppe - Sciamano - Geomanti"] = {
218303,
},
["Catene Parassitiche"] = {
218304,
218357,
218424,
219259,
219278,
219340,
223414,
},
["Elementale Minore"] = {
218306,
218307,
218308,
},
["Lame Abbaglianti"] = {
218309,
},
["Aspetto dell'Orso"] = {
218310,
},
["Elementale Superiore"] = {
218313,
218314,
218315,
},
["Conversation Complete"] = {
218316,
218318,
228511,
},
["Canalizzazione Vilruna"] = {
218319,
},
["Ping Celestos"] = {
218320,
},
["Trascinato a Helheim"] = {
218321,
},
["The Invasion of Niskara: Step 07 - Teleport to the Fel Hammer"] = {
218323,
},
["Esplosione in Fiamme"] = {
218325,
},
["Riferimento a Grell"] = {
218328,
},
["Egida Ardita"] = {
218329,
},
["Kill Credit: Shadow Council Information"] = {
218330,
},
["Invocatore della Terra"] = {
218331,
218332,
218334,
},
["Asceso"] = {
218339,
218340,
218341,
275598,
287998,
296484,
},
["Ossessione Parassitica"] = {
218342,
},
["Messaggio del Vilpipistrello"] = {
218347,
},
["Vincolato dal Vile"] = {
218350,
218352,
218353,
218354,
248656,
248657,
248658,
248659,
252621,
252622,
252623,
252624,
},
["Velo della Notte"] = {
218351,
},
["Green Braid Channel 2"] = {
218355,
},
["Assalto di Vilfuria"] = {
218356,
},
["Frantumazione della Legione"] = {
218359,
},
["Frammento di Argus"] = {
218361,
218362,
218363,
218509,
248651,
248653,
248654,
248655,
},
["The Invasion of Niskara: Step 07 - Malevolence Reply for Teleport TH Private Conversation"] = {
218365,
},
["The Invasion of Niskara: Step 07 - Altruis/Kayn Call for Teleport Private Conversation"] = {
218366,
},
["Maledizione dell'Albero Corrotto"] = {
218367,
},
["Rafting Visual, Fishing Barrel, Shadowy"] = {
218370,
},
["Zattera da Pesca di Alynrus"] = {
218371,
},
["The Invasion of Niskara: Step 07 - Illidari Teleport Out Visual"] = {
218372,
},
["Artifact Upgrade Transition Test - 1 - Windwalker"] = {
218373,
},
["Artifact Upgrade Transition Test - 2 - Brewmaster"] = {
218374,
},
["Artifact Upgrade Transition Test - 3 - Frost DK"] = {
218376,
},
["Val'sharah - Fall of the Awakened Scene - Wrap Up Event"] = {
218378,
},
["Dono di Luraura"] = {
218379,
},
["Dall'Enclave di Classe degli Sciamani a Silitus"] = {
218380,
},
["Da Silitus all'Enclave di Classe degli Sciamani"] = {
218381,
},
["Rauren Cosmetic Singing"] = {
218383,
},
["Morso Frenetico"] = {
218385,
218401,
359668,
},
["Richiamo della Luce"] = {
218391,
218392,
248851,
248997,
},
["Porta della Caserma"] = {
218393,
},
["Viaggio: Rocciafonda con Mylra"] = {
218394,
},
["Force Player to Cast Deepholm Fly In Intro Scene"] = {
218395,
},
["Tiro Dissecante"] = {
218399,
218417,
},
["Force Player to Cancel Fade to Black"] = {
218400,
},
["Boost 2.0 [Monk|Wind] - Advanced Combat A - Watcher"] = {
218402,
},
["Boost 2.0 [Monk|Wind] - Advanced Combat B - Watcher"] = {
218403,
},
["Arco di Vilfiamma"] = {
218404,
},
["Panico nelle Strade"] = {
218405,
},
["Ampolla Vuota"] = {
218411,
},
["Canalizzazione Essenza"] = {
218414,
},
["In Carica"] = {
218420,
218430,
253865,
266002,
},
["Conversation: Khadgar Speech"] = {
218421,
},
["Cadavere Vildeturpato"] = {
218423,
229744,
229745,
},
["Prosciugamento Magico"] = {
218427,
218429,
218432,
},
["Scarica Violenta"] = {
218435,
},
["Caos Controllato"] = {
218438,
218447,
218463,
218466,
218470,
219950,
1276816,
},
["Assalto di Beccotonante"] = {
218439,
227431,
227468,
},
["Ysera Corrotta"] = {
218440,
},
["Vortice Protettivo"] = {
218441,
},
["Flight Intro Complete - Cue Thrall"] = {
218443,
},
["Blocco Palanchino"] = {
218445,
},
["Carica Salto dal Palanchino"] = {
218446,
},
["Contenuto"] = {
218452,
378278,
406069,
},
["Retrieve Chest 04"] = {
218455,
},
["Retrieve Chest 05"] = {
218458,
},
["Retrieve Chest 06"] = {
218460,
},
["Retrieve Chest 07"] = {
218462,
},
["Retrieve Chest 08"] = {
218465,
},
["Retrieve Chest 09"] = {
218468,
},
["Retrieve Chest 10"] = {
218471,
},
["Retrieve Chest 11"] = {
218473,
},
["Retrieve Chest 12"] = {
218475,
},
["Retrieve Chest 13"] = {
218478,
},
["Retrieve Chest 14"] = {
218480,
},
["Retrieve Chest 15"] = {
218482,
},
["Retrieve Chest 16"] = {
218485,
},
["Retrieve Chest 17"] = {
218487,
},
["Retrieve Chest 18"] = {
218489,
},
["Portale: Alto Monte"] = {
218490,
241129,
},
["Pronto per l'Interazione"] = {
218491,
361205,
},
["Sparizione Caserme"] = {
218493,
},
["Jeremy's LFG Dungeon Teleport"] = {
218495,
},
["Distruzione Caserme"] = {
218496,
227775,
},
["Intrappolamento Scolopacide"] = {
218497,
},
["Soffio Azzurro"] = {
218498,
218500,
411657,
},
["Jump-Capable: Teleport to Command Center @ Felsoul Hold"] = {
218499,
},
["Assalti Ricorrenti"] = {
218502,
218503,
218508,
225135,
225736,
225739,
},
["Azzeramento Partita"] = {
218511,
},
["Spirito dell'Aquila"] = {
218513,
},
["Balzo Predatorio"] = {
218514,
218515,
1303039,
1303155,
1310473,
1314883,
1314884,
1314885,
},
["Immagine della Legione"] = {
218517,
},
["Uccisione Balista Improvvisata"] = {
218518,
},
["Bruciatura del Vento"] = {
218519,
},
["Colpo sull'Incudine"] = {
218524,
288452,
288455,
401306,
408533,
408578,
410264,
},
["Geomante"] = {
218525,
218526,
218527,
},
["Out of Bounds Trigger"] = {
218530,
},
["Dark Storm Cosmetic"] = {
218536,
221588,
221600,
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
["Out of Bounds Teleport Cosmetic"] = {
218544,
},
["Maschera di Jergosh"] = {
218545,
},
["Cavaliere della Morte - Mograine"] = {
218547,
218550,
},
["Spruzzo Curativo"] = {
218549,
},
["Acque Travolgenti"] = {
218555,
218556,
248270,
268028,
268029,
278817,
287521,
287522,
287524,
440296,
440297,
},
["Spirale Runica"] = {
218562,
},
["Pelle d'Anima"] = {
218565,
218567,
},
["Rovina Doppia"] = {
218571,
218572,
},
["Difesa Finale di Kanthor"] = {
218578,
},
["Stordimento della Bolla"] = {
218579,
218582,
},
["Aeosera Rescue Conversation"] = {
218590,
},
["Bat - General Trigger 5 to Passengers"] = {
218591,
},
["Scarica di Demoni del Terrore"] = {
218592,
218594,
},
["Rimozione Maledizione dell'Albero Corrotto"] = {
218593,
},
["Visione del Pipistrello"] = {
218598,
},
["Cappio dell'Ingiustamente Accusato"] = {
218599,
},
["Bat - General Trigger 10 to Boss"] = {
218600,
},
["Raggio del Collettore di Mana"] = {
218601,
},
["Furia degli Orsomanto"] = {
218602,
218803,
311736,
},
["Nebbia della Fenditura di Aln"] = {
218606,
},
["Artigli della Tigre"] = {
218607,
},
["Swimmer Teleport"] = {
218611,
225595,
},
["Nutrimento Demone"] = {
218612,
},
["Vilturbine"] = {
218622,
241096,
241098,
},
["Stage 2 Scene"] = {
218626,
224947,
},
["[DND]"] = {
218628,
},
["Rakeesh Commands Minions"] = {
218634,
},
["Stage 2 Far Sight"] = {
218636,
224983,
},
["Fiamme Distruttive"] = {
218639,
218651,
248767,
248768,
},
["Tiratori"] = {
218646,
218647,
218648,
},
["Fiamma Distruttiva"] = {
218652,
248764,
422685,
},
["Creazione Carico Truppe - Cacciatore - Tiratori"] = {
218653,
},
["Richiamo Truppe - Cacciatore - Tiratori"] = {
218655,
},
["Carne Carbonizzata"] = {
218657,
218659,
264002,
336639,
336640,
},
["Last, But Not Least: Quest Accept Private Conversation"] = {
218658,
},
["Scudo di Aria"] = {
218660,
},
["Creazione Carico Truppe - Cacciatore - Guardaboschi"] = {
218661,
},
["Richiamo Truppe - Cacciatore - Guardaboschi"] = {
218662,
},
["Braccatori"] = {
218663,
218664,
218665,
},
["Guardaboschi"] = {
218666,
218667,
218668,
385695,
},
["Carbonizzato"] = {
218669,
227177,
413904,
467454,
},
["Campione: Garona Mezzorco"] = {
218670,
},
["Ondate di Lava"] = {
218672,
218674,
218680,
218688,
248758,
248759,
248760,
248761,
},
["Bomba Spirituale"] = {
218677,
218678,
218685,
226376,
226377,
226379,
226380,
247454,
247455,
1222459,
1222499,
1222507,
1242259,
},
["Campione: Allari la Mangiatrice d'Anime"] = {
218681,
},
["Campione: Jace Tessiombra"] = {
218682,
},
["Eruzione Vilaculei"] = {
218683,
},
["Elementale dell'Acqua"] = {
218689,
218690,
218691,
375049,
},
["Golem Arcano"] = {
218692,
218693,
218694,
},
["Creazione Carico Truppe - Mago - Golem Arcani"] = {
218695,
},
["Richiamo Truppe - Mago - Golem Arcani"] = {
218696,
},
["Apprendista"] = {
218699,
218700,
218701,
},
["Evocatore"] = {
218702,
218703,
218704,
353167,
462075,
},
["Creazione Carico Truppe - Mago - Evocatori"] = {
218705,
},
["Richiamo Truppe - Mago - Evocatori"] = {
218706,
},
["Evocazione: Cavalcatura di Aeosera"] = {
218707,
},
["Tavolo del Rinfresco"] = {
218708,
},
["Creazione Carico Truppe - Druido - Treant"] = {
218709,
},
["Richiamo Truppe - Druido - Treant"] = {
218710,
},
["Vita Naturale"] = {
218711,
},
["Cancel Aeosera Aura"] = {
218712,
},
["Treant"] = {
218716,
218717,
218718,
},
["Driade"] = {
218719,
218720,
218721,
1236556,
},
["Custode del Boschetto"] = {
218722,
218723,
218724,
},
["Creazione Carico Truppe - Paladino - Falange della Mano d'Argento"] = {
218725,
},
["Richiamo Truppe - Paladino - Falange della Mano d'Argento"] = {
218726,
},
["Creazione Spedizione - Truppe - Paladino - Templari della Mano d'Argento"] = {
218727,
},
["Richiamo Truppe - Paladino - Templari della Mano d'Argento"] = {
218728,
},
["Scudiero della Mano d'Argento"] = {
218729,
218730,
218731,
},
["Falange della Mano d'Argento"] = {
218732,
218733,
218734,
},
["Campione della Mano d'Argento"] = {
218738,
218739,
218740,
},
["Creazione Carico Truppe - Guerriero - Forgiatuono Valarjar"] = {
218742,
},
["Richiamo Truppe - Guerriero - Forgiatuono Valarjar"] = {
218743,
},
["Creazione Carico Truppe - Guerriero - Signore dello Scudo Valkyra"] = {
218744,
},
["I Am the Slayer!: Kill Credit & Send Event to Salute"] = {
218745,
},
["Richiamo Truppe - Guerriero - Signore dello Scudo Valkyra"] = {
218746,
},
["I Am the Slayer!: Private Conversation"] = {
218754,
},
["Pozza di Corruzione"] = {
218759,
},
["Incenerimento di Massa"] = {
218763,
},
["Uscita dalla Volta del Nexus"] = {
218764,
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
218770,
218771,
218772,
218775,
218776,
218777,
221900,
221901,
221902,
},
["Pergamene di Meitre"] = {
218773,
},
["Evocazione: Sfere di Plasma"] = {
218774,
},
["Pronto per la Raccolta"] = {
218779,
},
["Esplosione di Plasma"] = {
218780,
},
["Aspiranti Valarjar"] = {
218781,
218782,
218783,
},
["Forgiatuono Valarjar"] = {
218784,
218785,
218786,
},
["Signora dello Scudo"] = {
218787,
218788,
218789,
},
["Signora dello Scudo Valkyra"] = {
218790,
218791,
218792,
},
["Sudore di Sangue"] = {
218799,
},
["Fiery Visual"] = {
218802,
223748,
},
["Redenzione di Elune"] = {
218805,
},
["Richiamo della Notte"] = {
218807,
218809,
218820,
218821,
220249,
220250,
220251,
},
["_JKL - Pause Idle Animation"] = {
218808,
},
["Evocazione: Chirorrore Demoniaco"] = {
218810,
218811,
},
["Balzo della Tempesta"] = {
218814,
218851,
},
["Cavalcatura Cervo Maestoso della Presa della Tempesta"] = {
218815,
},
["Nodo della Linea di Faglia"] = {
218817,
},
["Dragon Attack Conversation"] = {
218818,
},
["Raccolta Energia di Faglia"] = {
218819,
218830,
},
["Sguardo delle Val'kyr"] = {
218822,
218834,
218835,
218836,
218850,
218877,
},
["Prova di Combattimento"] = {
218826,
},
["Energia di Faglia Raccolta"] = {
218827,
},
["Activate all Ley Line Nodes"] = {
218828,
},
["Force Player to Play Dragon Attack Conversation"] = {
218833,
},
["Eclissi Arcana"] = {
218838,
},
["Disattivazione Nodi della Linea di Faglia"] = {
218839,
},
["Boost 2.0 [DeathKnight|Unholy] - Advanced Combat A - Watcher"] = {
218840,
},
["Boost 2.0 [DeathKnight|Unholy] - Advanced Combat B - Watcher"] = {
218841,
},
["Attivazione Illusioni"] = {
218843,
218848,
},
["Presidio dei Lanciastellare"] = {
218844,
218845,
},
["Pieno d'Energia"] = {
218847,
},
["Needlerock Wrapup Conversation"] = {
218849,
},
["Cosmetic Arrival"] = {
218852,
},
["Boost 2.0 - Player Death Fake"] = {
218854,
},
["Scatto Tempestoso"] = {
218855,
218856,
218857,
218859,
},
["Chiaroveggenza"] = {
218858,
218869,
428940,
},
["Ritrovamento Timirgos"] = {
218860,
},
["Esca Arcana"] = {
218861,
},
["Detonazione Illusoria"] = {
218862,
},
["Terreno Infettato"] = {
218866,
218878,
},
["Lamento Perduto"] = {
218871,
},
["Fine Chiaroveggenza"] = {
218873,
},
["Chen Triplo Malto"] = {
218874,
218876,
},
["Maledizione Sussurrante"] = {
218875,
},
["Predizione"] = {
218879,
218942,
321374,
1223477,
1230351,
},
["Trigger - Monkey King Summon"] = {
218882,
},
["Trigger - Summerpetal Summon"] = {
218883,
},
["Fiamme dell'Imp"] = {
218888,
},
["Cavalcatura Orso da Guerra di Presa della Tempesta"] = {
218891,
},
["Lettura Messaggio in Codice"] = {
218893,
},
["PvP Adventure Ground Mount"] = {
218901,
},
["Sforzo Bellico Concentrato"] = {
218904,
},
["Creazione Carico Truppe - Cacciatore di Demoni - Mirmidoni Naga"] = {
218905,
},
["Richiamo Truppe - Cacciatore di Demoni - Mirmidoni Naga"] = {
218906,
},
["Emanazione"] = {
218907,
218912,
218913,
},
["Creazione Carico Truppe - Cacciatore di Demoni - Furie Illidari"] = {
218908,
},
["Richiamo Truppe - Cacciatore di Demoni - Furie Illidari"] = {
218909,
},
["Avvitamento"] = {
218911,
218920,
401677,
},
["Guerriero Linguamorta"] = {
218914,
218915,
218916,
},
["Mirmidone Naga"] = {
218917,
218918,
218919,
298291,
},
["Adepto Illidari"] = {
218921,
218922,
218923,
},
["Furia Illidari"] = {
218924,
218925,
218926,
},
["Ending Conversation"] = {
218929,
},
["Nova del Caos Potenziata"] = {
218930,
219824,
219846,
},
["Lame del Gelo"] = {
218931,
},
["Raggio Finale della Stazione di Faglia"] = {
218935,
},
["Trappola Illusoria"] = {
218944,
218948,
223311,
},
["Inizializzazione Timirgos"] = {
218945,
},
["Rimozione Timirgos"] = {
218946,
},
["Warm Up Deepholm Scenario"] = {
218949,
},
["A Time to Reflect Kill Credit"] = {
218952,
},
["Raggio Alto della Stazione di Faglia"] = {
218957,
},
["Artigliotonante"] = {
218964,
},
["Melodia di Mylune"] = {
218965,
219192,
},
["Mylune's Melody - Critter Summon"] = {
218976,
},
["Glifo - Scudo Cremisi"] = {
218979,
225525,
},
["Scudo Cremisi"] = {
218983,
},
["Quadro Fragile"] = {
218986,
},
["Oakheart Auto Attack Sounds"] = {
218987,
218993,
},
["Glifo - Scudo Congelato"] = {
218989,
225524,
},
["Guscio Congelato"] = {
218991,
},
["PvP Adventure Flying Mount"] = {
218994,
},
["Conversation - D-Block Intro"] = {
218995,
},
["Assalto della Candela!"] = {
219002,
},
["Fenditura delle Fiamme"] = {
219013,
219048,
219056,
219059,
248770,
248771,
248772,
},
["Bastone Ovino della Trasformazione"] = {
219021,
},
["Armatura Risoluta"] = {
219024,
},
["Armatura Vulnerabile"] = {
219025,
},
["Scatto Sanguinario"] = {
219033,
219034,
219035,
219037,
465237,
465240,
1236822,
},
["Portale del Risucchio del Vuoto"] = {
219036,
},
["Campo d'Innervazione"] = {
219038,
219042,
219043,
219044,
},
["Abbraccio Materno"] = {
219045,
219068,
227351,
},
["Tracking the Tideskorn: Abandon"] = {
219050,
228622,
},
["Wall Hook Visual"] = {
219063,
},
["Utilizzo Veicolo Artiglieria"] = {
219066,
},
["Evocazione: Inseguitore Raggio Oculare"] = {
219067,
219074,
},
["FUOCO!"] = {
219072,
219080,
},
["Luce Abbagliante"] = {
219075,
219077,
219100,
},
["Salva Roteante"] = {
219081,
},
["Mylune's Melody - AoE Critter Check"] = {
219082,
},
["Teletrasporto: Cava"] = {
219086,
},
["Glifo - Sentiero della Foresta"] = {
219093,
225533,
},
["Sentiero della Foresta"] = {
219094,
},
["Aumento Potere"] = {
219096,
},
["Diminuzione Potere"] = {
219097,
},
["Mylune's Melody - AoE Critter Despawn"] = {
219099,
},
["Occhio dell'Oscurità"] = {
219112,
219118,
249067,
249068,
},
["Scudo Tagliente"] = {
219115,
219122,
},
["Ruggito Infuriato"] = {
219121,
394423,
},
["Cosmetic Portal Visual"] = {
219124,
},
["Vomito di Pesce"] = {
219126,
},
["Bersaglio d'Artiglieria"] = {
219127,
},
["Spazzata Sovraccarica"] = {
219128,
222469,
},
["Rimozione Bersaglio d'Artiglieria"] = {
219130,
},
["Pozza di Grazia"] = {
219135,
219136,
},
["Divoramento Gru"] = {
219137,
},
["Attivazione Vilcristallo"] = {
219144,
},
["Lancio Cianfrusaglie"] = {
219146,
219569,
223179,
241914,
294035,
294298,
337354,
440551,
1245381,
1291933,
1291934,
1291935,
1306014,
1306127,
1306137,
1306145,
},
["Grazia di Malorne"] = {
219147,
},
["Attrazione Mal'dreth"] = {
219148,
},
["Kobold Scavenger Cosmetic"] = {
219149,
},
["Maschera di Grimm"] = {
219150,
221071,
},
["Ghoul"] = {
219154,
219155,
219156,
},
["12° anniversario di WoW"] = {
219159,
},
["Achievement Tracker"] = {
219163,
261954,
261955,
261956,
},
["Creazione Carico Truppe - Cavaliere della Morte - Geist"] = {
219168,
},
["Richiamo Truppe - Cavaliere della Morte - Geist"] = {
219169,
},
["Creazione Spedizione - Truppe - Cavaliere della Morte - Devastatori d'Ebano"] = {
219170,
},
["Richiamo Truppe - Cavaliere della Morte - Devastatori d'Ebano"] = {
219172,
},
["Ombre Segrete"] = {
219176,
219178,
219180,
249069,
249070,
249071,
},
["Glifo - Stalla Feroce"] = {
219183,
225538,
},
["Stalla Feroce"] = {
219184,
},
["Cavalieri d'Ebano"] = {
219185,
219186,
219187,
},
["Campioni d'Ebano"] = {
219188,
219189,
219191,
},
["Contusione d'Artiglio"] = {
219190,
278371,
},
["Detonazione Scintillante"] = {
219200,
219204,
219205,
219206,
219207,
277464,
},
["Evocazione: Draghi Fatati"] = {
219201,
},
["Rottura Gancio"] = {
219203,
},
["Possesso Fucili"] = {
219208,
},
["Carica di Smeraldo"] = {
219209,
219210,
219261,
219372,
219373,
219408,
},
["Evocazione: Custode Remulos"] = {
219211,
},
["Glifo - Maleficio Animale"] = {
219213,
225550,
},
["Maleficio Animale"] = {
219214,
},
["Corsa Selvaggia"] = {
219222,
219223,
224176,
},
["Velen Commands Light's Chosen"] = {
219224,
},
["The Raven's Eye: Chat Emote from Quest Accept Conversation"] = {
219225,
},
["Moneta d'Oro"] = {
219232,
1214649,
},
["Arco di Moneta d'Oro"] = {
219236,
},
["Rimbalzo Insanguinato"] = {
219237,
219239,
219240,
219242,
},
["Lama Annerita"] = {
219238,
},
["Ombra Doppia"] = {
219243,
219244,
219245,
219251,
},
["Piastrella"] = {
219246,
219250,
219262,
251308,
251313,
272971,
},
["Distrazione Costosa"] = {
219256,
},
["Sovraccarico Furiagelida"] = {
219271,
},
["Aura Elmo"] = {
219273,
},
["Ossessione del Disastro"] = {
219274,
},
["Spalla Sinistra"] = {
219276,
},
["Spalla Destra"] = {
219277,
},
["Pronto!"] = {
219279,
},
["Scenario Start Conversation"] = {
219280,
},
["Promessa di Calamità"] = {
219292,
},
["Obiettivo Raggiunto"] = {
219295,
225461,
230336,
251307,
},
["Armored Up Handler"] = {
219298,
},
["Esplosione Respingente"] = {
219299,
},
["Theives"] = {
219300,
219301,
219302,
},
["Banditi Defias"] = {
219303,
219304,
219305,
},
["Occhi al Cielo"] = {
219306,
219315,
},
["Carica della Volontà di Ferro"] = {
219307,
},
["Velen Objective Update"] = {
219309,
},
["Taran Zhu Evocato di Recente"] = {
219311,
},
["Missile Aura Elmo"] = {
219312,
},
["Creazione Spedizione - Truppe - Ladro - Ladri Defias"] = {
219313,
},
["Richiamo Truppe - Ladro - Ladri Defias"] = {
219314,
},
["Left Shoulder Aura Missile"] = {
219317,
},
["Missile Aura Spalla Destra"] = {
219318,
},
["Duellanti"] = {
219319,
219320,
219321,
},
["Pirati"] = {
219322,
219324,
219326,
},
["Creazione Spedizione - Truppe - Ladro - Duellanti"] = {
219330,
},
["Richiamo Truppe - Ladro - Duellanti"] = {
219332,
},
["Sotto il Tavolo"] = {
219337,
257735,
},
["Dardo di Vilgelo"] = {
219341,
},
["Campo Infernale di Proiettili"] = {
219342,
},
["7.0 - Class Hall - All - Armaments"] = {
219343,
},
["Masticatore d'Ossa"] = {
219346,
219347,
},
["Ragnatele Corrosive"] = {
219364,
219366,
},
["Istinto Materno"] = {
219370,
},
["Palla di Ragni"] = {
219374,
219375,
},
["Richiamo delle Aquile"] = {
219376,
219377,
219380,
},
["Eye of Dalaran Visual"] = {
219391,
},
["Picchiata d'Aquila"] = {
219397,
390241,
390253,
390278,
},
["Valore del Comandante"] = {
219410,
219565,
219567,
219568,
219634,
219650,
},
["Squarciatore Dimensionale"] = {
219415,
457025,
},
["Marchio del Punitore"] = {
219427,
219428,
219429,
219430,
219433,
},
["Hati Scale Aura"] = {
219435,
},
["Rito della Shivarra"] = {
219437,
225556,
},
["The Raven's Eye: Private Conversation"] = {
219438,
},
["Kramer Test MC Summon"] = {
219439,
},
["Rito del Signore del Vuoto"] = {
219446,
225558,
},
["Rito dell'Abissale"] = {
219460,
225553,
},
["Canalizzazione Dama dei Frammenti"] = {
219465,
},
["Rito della Guardia dell'Ira"] = {
219468,
225559,
},
["Evocazione: Globi Esplosivi"] = {
219469,
249440,
},
["Eternal Unrest: Ghost Spawn Visual"] = {
219473,
},
["Sferzastrade"] = {
219475,
219477,
219482,
219483,
219488,
219496,
219498,
},
["Infernale Vilvincolato"] = {
219479,
},
["Completo di Grande Inverno Usa e Getta"] = {
219485,
222368,
},
["Illusions Explode Area Trigger"] = {
219489,
},
["Illusion Blow Self Up"] = {
219491,
},
["Cosmetic Exit"] = {
219499,
},
["Cosmetic Arrival No Portal"] = {
219500,
},
["Deepholm Fly-In - Cancel Scene"] = {
219501,
},
["Tormenta di Vilgelo"] = {
219505,
219506,
},
["Nova Oscurata"] = {
219507,
},
["Gathering the Dreamweavers: Abandon"] = {
219508,
},
["Fulmine dello Yak Crepitante"] = {
219509,
219511,
},
["Glifo - Fulmine dello Yak Crepitante"] = {
219510,
232274,
},
["Fulmine della Gru Crepitante"] = {
219512,
219514,
},
["Artifact Upgrade Transition Test - 4 - Arms Warrior"] = {
219516,
},
["Rakeesh Reacts to Portals"] = {
219517,
219667,
},
["Essere Imp Non è Facile"] = {
219519,
},
["Evocazione: Signore dell'Ira Vilvincolato"] = {
219522,
219541,
219576,
},
["Piaga Marcescente"] = {
219524,
412990,
},
["Phased Arluin Greeting"] = {
219526,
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
["Pilastro di Luce"] = {
219538,
1232616,
1232617,
1273074,
},
["Lancio Melma dell'Incubo"] = {
219539,
219545,
219566,
},
["Arluin Completion Dialog"] = {
219543,
},
["Arluin Start Dialog"] = {
219547,
},
["Niskara - Odyn - Talking Head 01"] = {
219550,
},
["Conversation - Aegis Turn-In"] = {
219552,
},
["Fogliame del Tormento"] = {
219554,
219579,
},
["Glifo - Grazia di Yu'lon"] = {
219557,
225547,
},
["Grazia di Yu'lon"] = {
219558,
414131,
414143,
},
["Ricerca di Timirgos"] = {
219564,
},
["Image of Mimiron Dummy Aura"] = {
219570,
},
["Apocalisse di Vilgelo"] = {
219571,
},
["Lancio Imp Vilfiamma"] = {
219575,
241917,
241918,
},
["Bava d'Ombra"] = {
219577,
},
["Quello è Mio!"] = {
219578,
219590,
219637,
219640,
219652,
},
["Polline del Tormento"] = {
219580,
},
["Eternal Unrest: Soul Missile 02"] = {
219581,
},
["Eternal Unrest: Soul Missile 01"] = {
219582,
},
["Legion Invader Spawn Visual (Crash to Ground)"] = {
219584,
},
["Implosione di Vilfiamma"] = {
219586,
241919,
},
["Blasted Trogg Effect"] = {
219587,
},
["Collasso Fondamenta"] = {
219591,
219600,
},
["Glifo - Infuocato"] = {
219592,
225546,
},
["Lancio Imp Ingannatore"] = {
219593,
241921,
},
["Unlock Mimiron Quests"] = {
219599,
},
["Spazzaneve"] = {
219601,
219602,
219610,
219612,
219625,
},
["Valarjar Dungeon Boss Reputation"] = {
219605,
},
["Esplosione Trogg"] = {
219606,
},
["Highmountain Tribe Dungeon Boss Reputation"] = {
219607,
},
["Wardens Dungeon Boss Reputation"] = {
219609,
},
["Infusione delle Pietre di Faglia"] = {
219611,
219836,
225976,
226002,
},
["Aura Vicinanze Rax"] = {
219613,
},
["Fuori Controllo!"] = {
219614,
219618,
219623,
219628,
219629,
243926,
},
["Boost 2.0 [All] - On Talk to Paragon"] = {
219615,
},
["Creazione Carico Truppe - Stregone - Imp - Tutorial Imp"] = {
219621,
},
["Pozione Sperimentale"] = {
219622,
219723,
219725,
219726,
219730,
219731,
219841,
219842,
219845,
219862,
219863,
219864,
219988,
},
["Eruzione Lancia della Corruzione"] = {
219627,
},
["Glifo - Proporzioni Metamorfiche"] = {
219630,
225545,
},
["Proporzioni Metamorfiche"] = {
219632,
219641,
},
["Razzi R0-V1-N4"] = {
219635,
219639,
219833,
219838,
},
["Eruzione Corruzione"] = {
219636,
},
["Rovina!"] = {
219642,
},
["Roviiiiiiina!"] = {
219649,
},
["Ulduar Final Boss Conversation"] = {
219658,
},
["Offerta Componenti"] = {
219662,
},
["Armi Eroiche"] = {
219663,
222351,
},
["Offerta Scambiatore d'Essenza"] = {
219664,
},
["Corruzione Imbrigliata"] = {
219665,
219675,
},
["Trasparenza Spettrale"] = {
219670,
},
["Addie Frizzabrago"] = {
219671,
},
["Stato Cristallo"] = {
219672,
},
["Glifo - Scoppio Lampo"] = {
219678,
225549,
},
["Cancel Eye Aura"] = {
219684,
},
["Cosmetic Nightborne Small Arcane Bomb"] = {
219685,
},
["Evocazione: Cristallo dell'Incubo"] = {
219695,
},
["Eredar Sorcerer Vehicle Visual"] = {
219696,
},
["Assalto di Emmarel"] = {
219698,
219699,
},
["Evocazione: Emmarel Guardiaombra"] = {
219700,
},
["Deciphering the Letter: Client-Side Scene"] = {
219701,
},
["Evocazione: Sorelle"] = {
219702,
219703,
219704,
},
["Portale Demoniaco: Dalaran"] = {
219705,
221318,
},
["Conversation - End Scenario"] = {
219706,
219927,
},
["Test Enslave"] = {
219707,
},
["Teschio del Demone"] = {
219708,
},
["Legion Invader Spawn Visual (Sisters)"] = {
219709,
},
["Consegna Manufatto Logoro"] = {
219710,
},
["Anime Viltoccate"] = {
219714,
},
["Terra Oscurata"] = {
219717,
219718,
},
["Presa dell'Orrore"] = {
219719,
219720,
},
["Dropping Some Eaves"] = {
219722,
},
["Campaign: Tutorial - Troops Built"] = {
219728,
},
["Richiamo Truppe - Imp"] = {
219732,
},
["Carica della Natura"] = {
219733,
219734,
219735,
219736,
219737,
219738,
},
["Creazione Carico Truppe - Sciamano - B - Tutorial Elementali Minori"] = {
219743,
},
["Glifo - Anime Toccate dal Mana"] = {
219744,
225529,
},
["Richiamo Truppe - Sciamano - Tutorial Elementali Minori"] = {
219745,
},
["Anime Toccate dal Mana"] = {
219746,
},
["Conversation: Helcular"] = {
219747,
219749,
219750,
219751,
219752,
219753,
219754,
219755,
220299,
220300,
220301,
220302,
220303,
220305,
220307,
220309,
220310,
220311,
220312,
220313,
220314,
220315,
220316,
220317,
},
["Seguace: Calia Menethil"] = {
219756,
},
["Seguace: Gran Sacerdotessa Ishanah"] = {
219757,
},
["Seguace: Zabra Hexx"] = {
219758,
},
["Seguace: Yalia Soffio Saggio"] = {
219759,
},
["Seguace: Prole della Luce"] = {
219761,
},
["Seguace: Mariel Ward"] = {
219762,
},
["Seguace: Natalie Seline"] = {
219763,
},
["Seguace: Alonsus Faol"] = {
219764,
},
["Creazione Carico Truppe - Monaco - Niuzao - Tutorial Iniziati dello Yak"] = {
219765,
},
["Richiamo Truppe - Studente di Niuzao - Tutorial Iniziati dello Yak"] = {
219766,
},
["Valewalker Conversation 2"] = {
219768,
},
["Valewalker Conversation 3"] = {
219769,
},
["Valewalker Conversation 4"] = {
219770,
},
["Valewalker Conversation 1"] = {
219771,
},
["Sanità Prolungata"] = {
219772,
},
["Crystallized Bough Cover Spell"] = {
219773,
},
["Creazione Carico Truppe - Guerriero - Tutorial Aspiranti Valarjar"] = {
219776,
},
["Richiamo Truppe - Guerriero - Tutorial Aspiranti Valarjar"] = {
219777,
},
["Evocazione: Calcavalli"] = {
219778,
},
["Marchio dei Dannati"] = {
219779,
},
["Immunità Marcia dei Dannati"] = {
219780,
},
["Creazione Spedizione - Truppe - Ladro - Tutorial Banditi"] = {
219781,
},
["Richiamo Truppe - Ladro - Tutorial Banditi"] = {
219782,
},
["Creazione Carico Truppe - Paladino - Tutorial Scudieri della Mano d'Argento"] = {
219783,
},
["Richiamo Truppe - Paladino - Tutorial Scudieri della Mano d'Argento"] = {
219784,
},
["Rilascio Angoscia"] = {
219785,
},
["Ossario"] = {
219786,
219788,
},
["Creazione Carico Truppe - Mago - Tutorial Elementali dell'Acqua"] = {
219787,
},
["Richiamo Truppe - Mago - Tutorial Elementali dell'Acqua"] = {
219789,
},
["Creazione Carico Truppe - Cacciatore - Tutorial Arcieri"] = {
219790,
},
["Banane Dorate"] = {
220181,
},
["Richiamo Truppe - Cacciatore - Tutorial Arcieri"] = {
219791,
},
["Creazione Carico Truppe - Druido - Tutorial Treant"] = {
219792,
},
["Richiamo Truppe - Druido - Tutorial Treant"] = {
219793,
},
["Volo Sotterraneo"] = {
219794,
219795,
219798,
},
["Creazione Carico Truppe - Cacciatore di Demoni - Tutorial Guerrieri Linguamorta"] = {
219796,
},
["Richiamo Truppe - Cacciatore di Demoni - Tutorial Guerrieri Linguamorta"] = {
219797,
},
["Eruzione Contaminata"] = {
219799,
219800,
219804,
219805,
},
["Creazione Carico Truppe - Cavaliere della Morte - Tutorial Ghoul"] = {
219801,
},
["Richiamo Truppe - Cavaliere della Morte - Tutorial Ghoul"] = {
219802,
},
["Inizializzazione Eroica"] = {
219806,
},
["Cronomata"] = {
219808,
},
["Lapide"] = {
219809,
},
["Assorbimento Pietre di Faglia"] = {
219813,
},
["Globi Temporali"] = {
219815,
},
["Bomba a Miccia Corta"] = {
219817,
219997,
219999,
220000,
220001,
},
["Boat Area Trigger"] = {
219822,
},
["Cosmetic Nightborne Large Arcane Bomb"] = {
219825,
},
["Imbarcato!"] = {
219828,
},
["Warlock Scepter Scene"] = {
219829,
},
["Scettro di Sargeras"] = {
219839,
},
["Luce di A'dal"] = {
219840,
},
["Vigore della Mano d'Argento"] = {
219853,
},
["Vincolo del Fuoco Fatuo"] = {
219856,
},
["Risalita Fantasma Purificato"] = {
219857,
},
["Ritrovamento Vittima"] = {
219867,
219868,
},
["Kill Credit: Listened to Gul'dan"] = {
219870,
},
["Cristallo del Vilfocus"] = {
219871,
},
["Salto sulla Vittima"] = {
219872,
},
["Aura della Venerazione"] = {
219873,
},
["Volo: Finale"] = {
219877,
219917,
},
["Accolito"] = {
219878,
219879,
219880,
},
["Semina Seme del Sogno"] = {
219881,
224471,
},
["Creazione Carico Truppe - Sacerdote - Eletti"] = {
219886,
},
["Richiamo Truppe - Sacerdote - Eletti"] = {
219887,
},
["Creazione Carico Truppe - Sacerdote - Tutorial Accoliti"] = {
219888,
},
["Richiamo Truppe - Sacerdote - Tutorial Accoliti"] = {
219889,
},
["Zelota"] = {
219896,
219897,
219898,
},
["Zelota Oscuro"] = {
219899,
219900,
219901,
},
["Creazione Carico Truppe - Sacerdote - Zeloti Oscuri"] = {
219903,
},
["Richiamo Truppe - Sacerdote - Zeloti Oscuri"] = {
219905,
},
["Aura della Profanazione"] = {
219909,
},
["[DND] Leave"] = {
219912,
223913,
272703,
272781,
},
["Abandon Quest - Dest Warlock - Ritual Ruination"] = {
219918,
219919,
},
["Sovraccarico del Portale"] = {
219920,
219923,
},
["Lancio Verdura"] = {
219921,
},
["Veicolo Lancio Verdura"] = {
219922,
},
["Impatto Verdura"] = {
219924,
},
["Spruzzo di Stufato"] = {
219925,
},
["Possesso Verdura"] = {
219928,
},
["Cancel Hold Veggie"] = {
219931,
},
["Veicolo Lancio Granchi"] = {
219933,
},
["Meteora d'Ombra"] = {
219934,
219939,
219940,
219944,
223066,
223119,
},
["Lancio Granchio"] = {
219935,
},
["Impatto Granchio"] = {
219936,
},
["Possesso Granchio"] = {
219937,
},
["Cancel Hold Crab"] = {
219938,
},
["Valewalker Conversation 5"] = {
219942,
},
["Veicolo Lancio Grano"] = {
219945,
},
["Lancio Chicchi Grossi"] = {
219946,
},
["Impatto Grano"] = {
219947,
},
["Possesso Chicchi"] = {
219948,
},
["Cancel Hold Grains"] = {
219949,
},
["Maintain Valewalker Summon"] = {
219953,
},
["Ping Valewalker 1"] = {
219954,
},
["Ysera Malfurion Conversation"] = {
219955,
},
["Ping Valewalker 2"] = {
219956,
},
["Marchio di Baldrazar"] = {
219957,
219958,
},
["Marchio Esplosivo"] = {
219959,
374567,
374570,
374582,
},
["Mente Spezzata"] = {
219963,
405631,
},
["Launch Quest: Mother Ozram"] = {
219969,
},
["Ricerca di Conoscenza degli Artefatti"] = {
219976,
222454,
222455,
222456,
222457,
222458,
222459,
222460,
222461,
222462,
222463,
222464,
235765,
237255,
237256,
237257,
237258,
237259,
237262,
237263,
237264,
237265,
237266,
237267,
237268,
},
["Consumo Medaglione Carbonizzato"] = {
219977,
},
["Vilpirosfera"] = {
219980,
},
["Forcecast Fel Pyroblast"] = {
219981,
},
["Graffio Vile"] = {
219987,
},
["Evocazione: Cannoniere Dargal"] = {
219989,
220009,
228199,
},
["Ferita Vile"] = {
219991,
},
["Evocazione: Comandante Jarod Cantombroso"] = {
219993,
219994,
220055,
220056,
226685,
226686,
},
["Cosmetic Cannibalize"] = {
219996,
225476,
},
["Storiografo"] = {
219998,
},
["Drop Static Traps"] = {
220002,
220003,
},
["Sintonia Arcana"] = {
220004,
},
["Sintonia Gelida"] = {
220007,
411649,
},
["Pescnado"] = {
220008,
},
["Bolla Magica"] = {
220014,
},
["Barriera Annullamagia"] = {
220015,
},
["Galleggiamento Bolla Volante"] = {
220019,
228185,
},
["Iadreth Ping - In Combat"] = {
220020,
},
["Banchetto dei Sotterranei"] = {
220021,
220025,
},
["Magia del Volo"] = {
220023,
},
["End Quest"] = {
220026,
228899,
230407,
230900,
},
["Scarica dell'Energia di Faglia"] = {
220027,
},
["Cancel Summoned Jace"] = {
220028,
},
["Detonazione Esplosiva (Lungo)"] = {
220029,
},
["Detonazione Esplosiva (Medio)"] = {
220030,
},
["Detonazione Esplosiva (Breve)"] = {
220031,
},
["Iadreth Ping - Banter"] = {
220033,
},
["Ritrovamento Manufatto Arcano"] = {
220034,
},
["Manufatto Arcano"] = {
220035,
},
["Consumo Capra"] = {
220036,
},
["Conversation: Communication Orbs"] = {
220038,
},
["Ripristino Barriera"] = {
220039,
},
["Deviazione Barriera"] = {
220041,
},
["Carica Conduttiva"] = {
220043,
220048,
220049,
220053,
220059,
223920,
223921,
396983,
396993,
397051,
397052,
},
["Teletrasporto: Corte delle Stelle"] = {
220052,
},
["Rimozione Aure Barriera"] = {
220054,
},
["Evocazione: Jarod e Cavalcatura"] = {
220057,
},
["Immagine di Khadgar"] = {
220061,
},
["Illusione Potenziata"] = {
220063,
},
["Timeworn Strand Artifact Heartbeat"] = {
220068,
},
["Manufatto Logoro"] = {
220069,
},
["Risveglio Statua"] = {
220072,
},
["Melma del Vuoto"] = {
220074,
1246983,
1246985,
},
["Ping Boros"] = {
220077,
},
["Spezzincantesimo"] = {
220081,
},
["Maledizione di Ursaaj"] = {
220084,
},
["Spruzzo Stagnante"] = {
220089,
},
["Conversation - Rogers Walk"] = {
220090,
220091,
},
["Potenziamento del Gelo"] = {
220092,
},
["Potenziamento del Fuoco"] = {
220093,
372979,
},
["Copertura Tiro Multiplo"] = {
220096,
},
["Nebbie Marcescenti"] = {
220097,
220100,
220102,
220105,
},
["Emmarel Shadewarden AoE Dummy"] = {
220099,
},
["Esposizione Arcana"] = {
220114,
1292204,
1298978,
},
["Bardatura per Rattostallone"] = {
220123,
220124,
220218,
},
["Aiuto dell'Arcimaga Modera"] = {
220126,
},
["Event - Salute Dragoons"] = {
220142,
},
["Taglio a Spirale"] = {
220148,
220192,
},
["A Burning Distraction: Explosive Timer"] = {
220149,
},
["Ali Paglierine"] = {
220158,
},
["Scarica Massiccia"] = {
220162,
},
["Balzo Stridente"] = {
220163,
220167,
},
["Contusione Violenta"] = {
220168,
},
["Campione: Valeera Sanguinar"] = {
220172,
},
["Passaggio Fasico"] = {
220175,
},
["Coperta d'Ombre"] = {
220180,
},
["Evocazione: Manafiera"] = {
220182,
235183,
},
["Nobundo Call for Help"] = {
220183,
},
["VaiVaiVai!"] = {
220185,
322447,
},
["Nythendra Targeting Aura"] = {
220189,
},
["Fiamme Semoventi di Floki"] = {
220190,
},
["Squarcio Incrociato"] = {
220191,
220204,
220220,
},
["Evocazione: Prole della Luce"] = {
220193,
},
["Piano Generale"] = {
220195,
},
["Fiamma Semovente di Floki"] = {
220196,
},
["Contusione Artica"] = {
220197,
220199,
220200,
392709,
},
["Parachute Pack Visual"] = {
220202,
},
["Sfilettamento"] = {
220205,
449567,
1247064,
},
["Nobundo Interact"] = {
220206,
},
["Riavvolgimento"] = {
220207,
220214,
296101,
363534,
363558,
384089,
395012,
395013,
421554,
436146,
436147,
436149,
442583,
},
["Bardature per Rattostalloni"] = {
220208,
220229,
},
["Beneficio Minaccia"] = {
220209,
1283720,
},
["Schianto Lacerante"] = {
220222,
},
["Heir Kill Credit W/Validator"] = {
220223,
},
["Heir Kill Credit - Force Cast"] = {
220224,
},
["Glifo - Vilali"] = {
220225,
220228,
225527,
},
["Vilali"] = {
220230,
231981,
},
["Ali Lacere"] = {
220231,
},
["Evocazione: Astrix"] = {
220235,
},
["Tartarughe da Guerra Mutanti Giovani"] = {
220236,
},
["Vilinteriora"] = {
220237,
},
["Glifo - Vilnemici"] = {
220240,
225528,
},
["Vilnemici"] = {
220241,
},
["Glifo - Nemici d'Ombra"] = {
220244,
225530,
},
["Nemici d'Ombra"] = {
220245,
},
["Sciacquone per Crocolischi"] = {
220253,
},
["Play Scene: Cenarius Lost"] = {
220254,
},
["Arcobaleno Cadente"] = {
220255,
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
["Nightmare Dissolve - Cenarius Scene"] = {
220270,
},
["Conversation - Sylvanas Walk"] = {
220271,
220290,
},
["A Burning Distraction: Client-Side Scene"] = {
220272,
227076,
},
["Bacchetta del Mana Selvaggio"] = {
220273,
},
["Sylvanas Talking"] = {
220274,
},
["Sylvanas Talking Stop"] = {
220275,
},
["Evocazione: Inseguitore Rifiuti Galleggianti"] = {
220277,
},
["Protettore della Luce"] = {
220278,
},
["Glifo - Surriscaldamento"] = {
220279,
225548,
},
["Free For All PvP"] = {
220282,
},
["Frustata di Luce"] = {
220283,
},
["Rogue Sprint Drop Smoke Periodic"] = {
220284,
},
["Manovratore Fazione"] = {
220286,
},
["Evocazione: Senzavolto"] = {
220287,
},
["Controllo Mentale Murloc"] = {
220292,
},
["Salvataggio Yalia"] = {
220294,
},
["Rifiuti Galleggianti"] = {
220295,
220354,
},
["Event - Tattersail Talk"] = {
220296,
},
["Munizione Arcana"] = {
220297,
220298,
},
["Attrazione Oscura"] = {
220306,
},
["Xuen Ruins Intro Conversation 01"] = {
220319,
},
["Xuen Ruins Intro Conversation 02"] = {
220320,
},
["Xuen Ruins Intro Conversation 03"] = {
220321,
},
["Xuen Ruins Intro Conversation 04"] = {
220322,
},
["Xuen Ruins Intro Conversation 05"] = {
220323,
},
["Barriera di Vilenergia"] = {
220324,
},
["Masticamento Gabbia"] = {
220326,
},
["Artigli a Immersione"] = {
220332,
220333,
220336,
},
["Aura Barriera di Vilenergia"] = {
220334,
220353,
},
["Rifiuti Spiaggiati"] = {
220340,
220367,
1247653,
},
["Reset Bonus Objectives"] = {
220345,
220466,
},
["Detriti Scheggiati"] = {
220352,
},
["Morte di Skarn"] = {
220355,
},
["Essenza della Luce"] = {
220356,
},
["Marchio della Gru"] = {
220357,
228287,
},
["Assalti Ciclonici"] = {
220358,
},
["The Captive Spymaster: Summon Taoshi"] = {
220359,
},
["Taoshi"] = {
220360,
},
["Cosmetic - Water Splash on Landing Interrupt 02 - Splash"] = {
220362,
},
["AI Cast - Cursed Coins"] = {
220363,
},
["Maledizione degli Helmunn"] = {
220366,
},
["Doppio Artiglio"] = {
220372,
220376,
},
["Getsam Cosmetic"] = {
220373,
},
["Portale Demoniaco: Terrazza di Krasus"] = {
220374,
},
["Reset Bonus Objectives to Zero"] = {
220375,
},
["Espansione della Stirpe"] = {
220377,
220386,
220416,
},
["7.0 - Class Hall - All - Seal of Fate"] = {
220380,
},
["Getsam Cosmetic Radius"] = {
220382,
},
["Richiamo Melma d'Ossa Ondulante"] = {
220385,
},
["Arrivo di Kalec"] = {
220389,
220392,
220393,
220398,
222148,
222150,
222151,
222152,
225398,
225400,
},
["Chiamata del Capitano"] = {
220399,
220400,
220401,
220402,
220406,
},
["Flusso di Corruzione"] = {
220403,
},
["Postumi"] = {
220404,
},
["Scatola Rompicapo"] = {
220407,
},
["The Captive Spymaster: Clear Vanish Cooldown"] = {
220408,
},
["Dono di Helya"] = {
220409,
220411,
220414,
277062,
277063,
277064,
356892,
356897,
},
["Utilizzo Lanciabolas"] = {
220413,
},
["Artigli Fendenti"] = {
220418,
},
["Quest Starter"] = {
220423,
},
["Boost 2.0 - Healer - Cleanse Infantry Special"] = {
220424,
},
["Boost 2.0 - Cleanse Me"] = {
220425,
},
["Schianto d'Artiglio"] = {
220426,
},
["Ispirazione Equipaggio"] = {
220428,
220431,
},
["Attivazione Chiave dell'Evocazione"] = {
220430,
},
["Evocazione: Demone Raro"] = {
220432,
},
["Scossa Visuale"] = {
220434,
253224,
268949,
},
["Rete di Anelli Magici"] = {
220435,
220449,
220450,
220451,
220452,
220453,
220463,
220464,
220465,
223429,
223430,
},
["Batosta Spaccacranio"] = {
220436,
},
["Sciabordio"] = {
220437,
220440,
267973,
289550,
289551,
289553,
289690,
397783,
397785,
},
["Scia d'Ombra"] = {
220441,
220443,
245069,
245083,
245087,
329841,
329845,
},
["Scheggia Cristallina"] = {
220445,
220523,
},
["Kill Credit: Velen's Vision"] = {
220446,
},
["Interrogation Ping Aura"] = {
220448,
},
["Corrispondenza"] = {
220454,
},
["Visione di Velen"] = {
220461,
235966,
235967,
},
["Risveglio Luce"] = {
220473,
220898,
220905,
},
["Schiena Ribollente"] = {
220475,
220476,
220477,
220478,
},
["Warm Up Tiger Temple Scenario"] = {
220479,
},
["Nerodestriero della Spada d'Ebano"] = {
220480,
},
["Globo Destabilizzato"] = {
220481,
220482,
220498,
220500,
220502,
},
["Nerodestriero di Nazgrim"] = {
220484,
},
["Drago Nervoso"] = {
220486,
},
["Nerodestriero di Cacciatroll"] = {
220488,
},
["Nerodestriero di Biancachioma"] = {
220489,
},
["Nerodestriero di Mograine"] = {
220491,
},
["Tocco dell'Occulto"] = {
220492,
},
["Vilnube"] = {
220494,
220495,
231828,
231829,
},
["Drago Felice"] = {
220496,
},
["Esca di Jorhuttam"] = {
220497,
},
["7.0 DK Order Hall Mount Dummy"] = {
220499,
},
["Nobundo's Last Stand Failed"] = {
220503,
},
["Gran Destriero della Mano d'Argento"] = {
220504,
220507,
281296,
},
["Kodo della Mano d'Argento"] = {
220505,
},
["Elekk della Mano d'Argento"] = {
220506,
},
["7.0 Paladin Order Hall Mount Dummy"] = {
220508,
},
["Coperta da Sella dei Totem Sanguinario"] = {
220510,
220511,
233046,
},
["Krosus di Grande Inverno"] = {
220518,
290339,
290341,
290342,
290343,
290345,
290349,
290443,
},
["Evocazione: Mistura"] = {
220522,
},
["Rogers Talking"] = {
220527,
},
["Picking a Fight: Fel Beam"] = {
220528,
},
["Colpo al Bersaglio"] = {
220529,
220531,
},
["Assalto degli Artigli Gemelli"] = {
220530,
},
["Morso Insaziabile"] = {
220534,
},
["Animazione Misture"] = {
220535,
},
["Rogers Talking Stop"] = {
220536,
},
["Creazione Pozza di Mistura"] = {
220537,
},
["Evocazione: Mistura Elementale"] = {
220544,
},
["Insatiable Bristlefur Cosmetic"] = {
220546,
},
["Druid Root - Ground"] = {
220554,
},
["Utilizzo Manafiera"] = {
220556,
225401,
},
["Druid Root - Flying Target"] = {
220557,
},
["Evocazione: Ghiaccio"] = {
220571,
251562,
},
["Nebbia Corrotta"] = {
220572,
},
["Visuale Salute Bassa"] = {
220574,
},
["Ombrafonda"] = {
220575,
220576,
220578,
261988,
261993,
261996,
262002,
371023,
1231378,
1231379,
1231521,
},
["Cosmetic Use Standing"] = {
220577,
},
["Cosmetic Kneel Down to Stand Up"] = {
220579,
},
["Dimostrazione di Dominio"] = {
220580,
},
["Dardo Scheggiato"] = {
220583,
},
["Emanazioni dei Venti"] = {
220584,
},
["Detonazione Stagnante"] = {
220585,
277041,
},
["Picking a Fight: Sewer Exit Teleport"] = {
220588,
},
["Per Ben"] = {
220589,
},
["Speak Timer 01"] = {
220590,
},
["Speak Timer 02"] = {
220591,
},
["Apertura Scatola Rompicapo"] = {
220592,
},
["Hidden Appearance Unlock - Rogue, Combat"] = {
220593,
},
["Evocazione: Su'esh"] = {
220595,
220614,
},
["Pre-Launch - Funeral - Stormwind - Fly 3"] = {
220598,
},
["Rimozione"] = {
220599,
259059,
262217,
262218,
273179,
273197,
275686,
276923,
278882,
281604,
306360,
315240,
369041,
369042,
417934,
432925,
434634,
449262,
453348,
464275,
1237887,
1246506,
1253508,
1288868,
1301696,
1310740,
},
["Lettura delle Stelle"] = {
220618,
},
["Caricamento Fase di Guardiaspiriti"] = {
220619,
},
["Martello del Paladino"] = {
220620,
},
["Instantly Despawn Personal Phase - Hunter"] = {
220621,
},
["Assalto Decadente"] = {
220622,
277043,
313213,
330697,
},
["Divoramento Demone"] = {
220624,
221254,
},
["Astromante Etraeus"] = {
220629,
220630,
},
["Aluriel la Lama Incantata"] = {
220633,
220634,
},
["Urto Guardiano"] = {
220635,
},
["Raggio Eradicante"] = {
220639,
220641,
},
["Copertura Carica Piumanevosa"] = {
220643,
},
["Crogiolo Vorticoso di Anime"] = {
220645,
},
["Self Stun Forever - Stun Emote"] = {
220649,
},
["Rune dell'Oscuramento"] = {
220651,
},
["Evocazione: Inseguitore Raggio"] = {
220654,
},
["Gancio dello Spezzaossa"] = {
220655,
},
["Maschera del Calcamorte"] = {
220658,
},
["Ping Guardian"] = {
220659,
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
257793,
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
["Furia di Kalecgos"] = {
220680,
220906,
220912,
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
["Nobile Stravagante"] = {
220697,
},
["Pozione dell'Astuzia di Valeera"] = {
220698,
},
["Scintilla dell'Esarca Caduto"] = {
220699,
},
["Elisir della Velocità di Taoshi"] = {
220700,
},
["Cuore della Corruzione"] = {
220701,
},
["Corsa Rivoltosa"] = {
220702,
220725,
287510,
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
["Tonico dell'Agilità di Tess"] = {
220711,
},
["Mazza da Guerra di Shirvallah"] = {
220712,
},
["Mistura da Battaglia di Jorach"] = {
220714,
},
["Spira della Regina Annegata"] = {
220715,
},
["Rito dell'Esecutore"] = {
220718,
},
["Mistura Evasiva di Garona"] = {
220722,
},
["Volto del Primo Risvegliatore"] = {
220724,
},
["(Replace Name)"] = {
220726,
},
["Sputo Ardente"] = {
220728,
220736,
252526,
252528,
252531,
252533,
403593,
},
["Gioielli Ardenti di Sargeras"] = {
220729,
},
["Pozione dell'Energia Infinita di Tethys"] = {
220730,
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
["Hidden Appearance Unlock - Death Knight, Blood"] = {
220737,
},
["Hidden Appearance Unlock - Death Knight, Frost"] = {
220740,
},
["Hidden Appearance Unlock - Death Knight, Unholy"] = {
220742,
},
["Hidden Appearance Unlock - Demon Hunter, Havoc"] = {
220744,
},
["Hidden Appearance Unlock - Demon Hunter, Vengeance"] = {
220745,
},
["Pergamena del Teletrasporto: Corvolesto"] = {
220746,
},
["Hidden Appearance Unlock - Druid, Balance"] = {
220747,
},
["Hidden Appearance Unlock - Druid, Feral"] = {
220748,
},
["Hidden Appearance Unlock - Druid, Guardian"] = {
220749,
},
["Hidden Appearance Unlock - Druid, Restoration"] = {
220750,
},
["Hidden Appearance Unlock - Hunter, Beastmaster"] = {
220751,
},
["Hidden Appearance Unlock - Hunter, Marksman"] = {
220752,
},
["Hidden Appearance Unlock - Hunter, Survival"] = {
220753,
},
["Hidden Appearance Unlock - Mage, Arcane"] = {
220754,
},
["Hidden Appearance Unlock - Mage, Fire"] = {
220755,
},
["Hidden Appearance Unlock - Mage, Frost"] = {
220756,
},
["Hidden Appearance Unlock - Monk, Brewmaster"] = {
220757,
},
["Hidden Appearance Unlock - Monk, Mistweaver"] = {
220758,
},
["Hidden Appearance Unlock - Monk, Windwalker"] = {
220759,
},
["Hidden Appearance Unlock - Paladin, Holy"] = {
220760,
},
["Hidden Appearance Unlock - Paladin, Protection"] = {
220761,
},
["Hidden Appearance Unlock - Paladin, Retribution"] = {
220762,
},
["Heroic Add Spawner"] = {
220763,
220788,
},
["Slancio d'Ombra"] = {
220765,
220894,
},
["Hidden Appearance Unlock - Priest, Discipline"] = {
220766,
},
["Hidden Appearance Unlock - Priest, Holy"] = {
220768,
},
["Hidden Appearance Unlock - Priest, Shadow"] = {
220770,
},
["Hidden Appearance Unlock - Rogue, Assassination"] = {
220771,
},
["Hidden Appearance Unlock - Rogue, Subtlety"] = {
220773,
},
["Hidden Appearance Unlock - Shaman, Elemental"] = {
220774,
},
["Hidden Appearance Unlock - Shaman, Enhancement"] = {
220776,
},
["Hidden Appearance Unlock - Shaman, Restoration"] = {
220777,
},
["Hidden Appearance Unlock - Warlock, Affliction"] = {
220778,
},
["Hidden Appearance Unlock - Warlock, Demonology"] = {
220779,
},
["Hidden Appearance Unlock - Warlock, Destruction"] = {
220780,
},
["Hidden Appearance Unlock - Warrior, Arms"] = {
220781,
},
["Hidden Appearance Unlock - Warrior, Fury"] = {
220782,
},
["Hidden Appearance Unlock - Warrior, Protection"] = {
220783,
},
["Libro Rubato della Storia dell'Artefatto"] = {
220784,
},
["Benedizione del Gran Vendicatore"] = {
220785,
},
["Doppia Frantumazione"] = {
220786,
1267082,
},
["Teletrasporto: Soglia della Vilfiamma"] = {
220787,
},
["Benedizione dello Spirito dell'Aquila Attivo"] = {
220789,
},
["7.0 World Quests - Launch Faction Quest Unlock"] = {
220790,
},
["Kill Credit: Eagle Blessing"] = {
220791,
},
["Guardia della Luce"] = {
220792,
220887,
},
["Evocazione: Terreno Benedetto"] = {
220793,
},
["Evocazione: Aponi"] = {
220794,
},
["Emmarel Shadewarden Snowfeather AoE Dummy"] = {
220796,
},
["Krosus - Pet Keeper"] = {
220799,
220802,
220848,
222702,
},
["Mano Gelida"] = {
220817,
},
["Glifo - Metamorfosi Spaventosa"] = {
220831,
},
["Presidio"] = {
220842,
220843,
},
["NPC Joins Your Party"] = {
220846,
},
["Cassa Sospetta"] = {
220856,
},
["Talixae Aurardente di Grande Inverno"] = {
220861,
},
["Re Barbafonda di Grande Inverno"] = {
220862,
},
["Scatola Sospetta"] = {
220865,
},
["Rimozione Forma Spirituale"] = {
220869,
},
["Evocazione: Forma Volante Spiritica"] = {
220870,
220900,
226290,
},
["Illysanna Crinocorvo di Grande Inverno"] = {
220873,
},
["Fuoco Fatuo della Luce"] = {
220880,
},
["Rilascio Luce"] = {
220881,
},
["Sylvanas Attack Conversation - Intro 03"] = {
220884,
},
["Sylvanas Attack Conversation - Outro 02"] = {
220885,
},
["Sylvanas Attack Conversation - Outro 03"] = {
220886,
},
["Greymane Attack Conversation - Intro 03"] = {
220888,
},
["Greymane Attack Conversation - Outro 03"] = {
220889,
},
["Teleport + Apply Illusion"] = {
220891,
},
["Teletrasporto: Taverna"] = {
220892,
},
["Warm Up For Surv Hunter Acquisition Scenario"] = {
220899,
},
["Guardian Stomp Cosmetic Sound"] = {
220902,
},
["Thunderaan Spawn"] = {
220904,
},
["Thunderaan Despawn"] = {
220909,
},
["Terreno Corrotto"] = {
220911,
220916,
221967,
221980,
363965,
363970,
363982,
429546,
1282643,
1282656,
},
["Rilascio Travolgente"] = {
220918,
220919,
220922,
},
["Schiusura Abominio"] = {
220921,
},
["Famiglio Animale"] = {
220923,
267116,
},
["Famiglio Animale - Misha"] = {
220927,
},
["Famiglio Animale - Leokk"] = {
220929,
},
["Spionaggio della Legione"] = {
220935,
},
["Rivestimento Pugnali"] = {
220940,
},
["Conversation: Save Arator"] = {
220960,
222154,
},
["Conversation: Save Delas"] = {
220962,
},
["Flag Rogue Vault Looted Quest"] = {
220965,
221763,
221765,
},
["Giunti Pietrificati"] = {
220969,
},
["Colpo Turbinante"] = {
220970,
360875,
},
["Evocazione: Insetto"] = {
220978,
},
["Vilmuco"] = {
220979,
220983,
220984,
221122,
},
["Soffio di Mana"] = {
220980,
},
["Round 1, Fight!: Sternfathom Guardian Aura"] = {
220988,
},
["Thal'kiel's Consumption SKULL TEST"] = {
220990,
},
["Voto Decisivo"] = {
220991,
220992,
},
["Arcanist Shal'iman - Level 3"] = {
220993,
},
["Arcavellus - Level 3"] = {
220994,
},
["Brogozog - Level 3"] = {
220995,
},
["Captain Volo'ren - Level 3"] = {
220996,
},
["Doomlord Kazrok - Level 3"] = {
220997,
},
["Infernal Lord - Level 3"] = {
220998,
},
["Inquisitor Tivos - Level 3"] = {
220999,
},
["Normantis the Deposed - Level 3"] = {
221000,
},
["Syphonus - Level 3"] = {
221001,
},
["Vorthax - Level 3"] = {
221002,
},
["Warbringer Mox'na - Level 3"] = {
221003,
},
["Bodash the Hoarder - Level 3"] = {
221004,
},
["Devouring Darkness - Level 3"] = {
221005,
},
["Gurbog da Basher - Level 3"] = {
221006,
},
["Shara Felbreath - Level 3"] = {
221007,
},
["Egyl the Enduring - Level 3"] = {
221008,
},
["Fathnyr - Level 3"] = {
221009,
},
["Glimar Ironfist - Level 3"] = {
221010,
},
["Hannval the Butcher - Level 3"] = {
221011,
},
["Isel the Hammer - Level 3"] = {
221012,
},
["Nameless King - Level 3"] = {
221013,
},
["Thane Irglov - Level 3"] = {
221014,
},
["Tiptog the Lost - Level 3"] = {
221015,
},
["Urgev the Flayer - Level 3"] = {
221016,
},
["Broodmother Shu'malis - Level 3"] = {
221017,
},
["Cyrilline - Level 3"] = {
221018,
},
["Sanaar - Level 3"] = {
221019,
},
["Vis'ileth - Level 3"] = {
221020,
},
["Kiranys Duskwhisper - Level 3"] = {
221021,
},
["Perrexx - Level 3"] = {
221022,
},
["Skul'vrax - Level 3"] = {
221023,
},
["Theryssia - Level 3"] = {
221024,
},
["Thondrax - Level 3"] = {
221025,
},
["Offhand Hook"] = {
221026,
},
["Streetpig Shoot"] = {
221027,
},
["Decadimento Instabile"] = {
221028,
221029,
221030,
},
["Streetpig Ult"] = {
221031,
221032,
},
["Sciame Putrido"] = {
221033,
221034,
221035,
221036,
},
["7.0 Raid Nightmare Bonus Roll Loot - Boss 01"] = {
221037,
},
["Streetpig Hook Mark"] = {
221038,
},
["7.0 Raid Nightmare Bonus Roll Loot - Boss 02"] = {
221039,
},
["7.0 Raid Nightmare Bonus Roll Loot - Boss 03"] = {
221040,
},
["7.0 Raid Nightmare Bonus Roll Loot - Boss 04"] = {
221041,
},
["7.0 Raid Nightmare Bonus Roll Loot - Boss 05"] = {
221042,
},
["7.0 Raid Nightmare Bonus Roll Loot - Boss 06"] = {
221044,
},
["7.0 Raid Nightmare Bonus Roll Loot - Boss 07"] = {
221045,
},
["7.0 Raid Nightmare - Bonus Roll Prompt - Boss 01"] = {
221046,
},
["7.0 Raid Nightmare - Bonus Roll Prompt - Boss 02"] = {
221047,
},
["7.0 Raid Nightmare - Bonus Roll Prompt - Boss 03"] = {
221048,
},
["7.0 Raid Nightmare - Bonus Roll Prompt - Boss 04"] = {
221049,
},
["7.0 Raid Nightmare - Bonus Roll Prompt - Boss 05"] = {
221050,
},
["Salto con Gancio"] = {
221051,
},
["7.0 Raid Nightmare - Bonus Roll Prompt - Boss 06"] = {
221052,
},
["7.0 Raid Nightmare - Bonus Roll Prompt - Boss 07"] = {
221053,
},
["Streetpig Hook Summon"] = {
221054,
},
["Streetpig Hook Pull"] = {
221055,
},
["Streetpig Hook Chain"] = {
221056,
221060,
},
["Streetpig Hook Force"] = {
221058,
},
["Ondata di Decadimento"] = {
221059,
265668,
278789,
},
["Streetpig Hook Reverse"] = {
221061,
},
["Colpo di Martello"] = {
221069,
266933,
266962,
272188,
432463,
1224051,
},
["Protezione Scudo"] = {
221070,
},
["Tiro di Grimm"] = {
221075,
221076,
},
["Rilascio Pistole"] = {
221082,
221083,
221084,
},
["Cosmetic - Human Male Kneeling + Spyglass"] = {
221085,
},
["Cosmetic Eat Cake"] = {
221086,
},
["Under Cover of Darkness: Teleport to Stormwind City"] = {
221088,
},
["Cosmetic Drink Wine"] = {
221091,
},
["Menagerie Finale Cosmetic Phase"] = {
221099,
},
["Cosmetic Arcane Rune Base"] = {
221101,
},
["Tiny Illusory Nightborne Male Dancer"] = {
221103,
},
["Tiny Illusory Nightborne Female Dancer"] = {
221104,
},
["Evocazione: Randril"] = {
221118,
},
["Apparizione Melma"] = {
221123,
},
["Launch The Legion Returns"] = {
221136,
225763,
},
["Legion Pre-Launch Patch Quest Launch"] = {
221137,
},
["Evocazione: Saepher"] = {
221138,
},
["Velen to O'ros"] = {
221150,
},
["Velen Holds Light's Heart"] = {
221152,
},
["Rilascio Vuoto"] = {
221156,
221158,
274710,
274711,
},
["Compressione del Vuoto"] = {
221160,
221162,
},
["Questing Enabled for Arms Appearance"] = {
221161,
},
["Urto a Balzi"] = {
221163,
221165,
},
["Esplosione di Mana"] = {
221166,
221174,
227364,
},
["Rect Area Fill Bug"] = {
221167,
},
["Missione di Helgar Disponibile"] = {
221168,
},
["Tempesta Temporale"] = {
221185,
221192,
221194,
435366,
435367,
438549,
},
["Battiti d'Ali"] = {
221186,
221188,
},
["Putricide's Journal Area Trigger"] = {
221190,
221195,
},
["Pecora Esplodente"] = {
221198,
222362,
222529,
224365,
},
["Ymiron Gossip Credit"] = {
221201,
},
["Attivazione Guinzaglio"] = {
221203,
221248,
},
["Ondata d'Ombre"] = {
221205,
221206,
},
["I am Adelee's Staff"] = {
221207,
},
["I am Adelee's Journal"] = {
221214,
},
["Spruzzo di Bile"] = {
221215,
221218,
452651,
},
["Riformazione Libro"] = {
221224,
221229,
},
["Arcanist Rescue Kill Credit"] = {
221233,
},
["Give Portal Safety Glider"] = {
221234,
},
["Mannaia Frantumante"] = {
221243,
221244,
301818,
},
["Maledizione della Guardia della Rovina"] = {
221246,
},
["Clue 02 Conversation"] = {
221252,
},
["Urrà!"] = {
221257,
},
["Applausi!"] = {
221258,
311927,
},
["Evocazione: Timolain"] = {
221259,
},
["Teletrasporto: Shal'aran"] = {
221260,
222816,
},
["Flusso Temporale"] = {
221261,
234302,
299146,
299147,
299458,
305818,
305820,
310068,
310069,
395024,
395025,
395062,
395064,
395065,
395066,
395068,
395069,
395311,
408950,
413580,
414086,
414090,
414096,
415851,
417477,
417478,
417479,
},
["Esame Cassa"] = {
221263,
},
["Trasformazione Cassa"] = {
221264,
},
["Spegnimento Nobundo"] = {
221266,
},
["Selezione Capitano"] = {
221272,
},
["Su'esh Greeting Trigger"] = {
221273,
},
["Salvataggio Apostata"] = {
221274,
},
["Su'esh Adventure Exit Port"] = {
221275,
},
["Start Nobundo"] = {
221276,
},
["Richiamo Scudo"] = {
221277,
},
["Famiglio Animale - Huffer"] = {
221278,
},
["Cosmetic - Arcane Lightning"] = {
221279,
},
["Famiglio Animale - Spirito"] = {
221280,
},
["Kill Credit: Onslaught Apostate"] = {
221281,
},
["Segreti del Kirin Tor"] = {
221282,
221321,
},
["Instantly Despawn Personal Phase - Warlock - Tomb of Sargeras"] = {
221286,
},
["Assalto Mareale"] = {
221287,
},
["Richiamo Assalto"] = {
221288,
},
["Clear Brew Power Meter - Self"] = {
221291,
},
["Scudoscuro"] = {
221292,
},
["Tree FX Torrent"] = {
221294,
},
["Respiro di Ghiaccio"] = {
221297,
},
["Baluardo di Azzinoth"] = {
221299,
221408,
221414,
},
["Esplosione di O'ros"] = {
221301,
},
["Condizionamento Mentale"] = {
221302,
398077,
},
["Crepitio della Tempesta di Mana"] = {
221305,
},
["Consapevolezza di Leokk"] = {
221310,
221332,
},
["The Imposter: Grapple Point Interact 01"] = {
221311,
},
["Potenziamento Apocalittico"] = {
221315,
221334,
},
["The Imposter: 1st Grapple Point Interact 02"] = {
221316,
},
["Prosciugamento Incubo"] = {
221319,
221340,
},
["Tree FX Manastorm Crackle"] = {
221320,
},
["Evocazione: Infernale Fiammaspettrale"] = {
221323,
},
["Ruggito Brutale"] = {
221328,
},
["Globo Annientante"] = {
221329,
221333,
221344,
221345,
},
["Evocazione: Mariel"] = {
221330,
},
["Mariel è Vicina"] = {
221331,
},
["Intelletto Arcano dell'Arcimago Vargoth"] = {
221335,
},
["Frantumazione sul Pilastro"] = {
221338,
},
["Quest Accept: A Change of Seasons"] = {
221339,
},
["The Imposter: Quest Accept"] = {
221342,
},
["Paio di Occhialetti"] = {
221346,
},
["Rilascio Energia del Pozzo Oscuro"] = {
221347,
},
["Caaaaarica!"] = {
221348,
221350,
228826,
228827,
1264243,
},
["Taglio sul Fianco"] = {
221352,
},
["Ruggito Tormentante"] = {
221355,
},
["Conversation: War Council"] = {
221359,
},
["Parlare con Delas"] = {
221361,
},
["Veleno di Rottura"] = {
221363,
221371,
},
["Orso Affamato"] = {
221365,
221367,
},
["Cancel Conversation: War Council"] = {
221366,
},
["Su'esh Ping - Done"] = {
221369,
},
["The Imposter: SI:7 - Unshareable Personal Phase"] = {
221370,
},
["Malfurion Ping - Poof"] = {
221373,
},
["Malfurion Ping - Satyr 2"] = {
221374,
},
["Malfurion Ping - Dead Druid"] = {
221375,
},
["Evocazione: Ratti Appestati"] = {
221377,
},
["Evocazione: Satiro"] = {
221379,
},
["Vortice Tagliente"] = {
221383,
221384,
},
["Ricercato: Morto!"] = {
221385,
},
["Ascesa di Skovald"] = {
221387,
221390,
221576,
},
["Scarica di Vilfiamma"] = {
221388,
221389,
},
["Aspetto del Cavalcarupe"] = {
221392,
},
["Conversation - End of Nightmare Raid Shadow Priest"] = {
221393,
},
["Raffica Vilpiroclastica"] = {
221394,
230114,
},
["Muta Velenosa"] = {
221395,
},
["Capitano Selezionato"] = {
221396,
222957,
},
["Esplosione Ratti"] = {
221401,
},
["Esplosione Ratto"] = {
221406,
},
["Infernal Spawn Cosmetics"] = {
221410,
224174,
240367,
},
["Evocazione: Mortaio Spettrale"] = {
221411,
},
["Esercito di Rane"] = {
221412,
},
["Aspetto del Worg della Tempesta"] = {
221413,
},
["Aspetto del Cervo della Tempesta"] = {
221415,
},
["Aspetto dell'Orso da Guerra"] = {
221416,
},
["Conversation - Monk Upgrade"] = {
221417,
},
["Implacabile"] = {
221419,
370086,
386332,
1248169,
1249646,
1265385,
1265386,
1265387,
1298870,
},
["UNUSED - Summon Shadow Dagger History Bunny"] = {
221426,
},
["Visione di Odyn"] = {
221427,
},
["Bat Ping - Return"] = {
221428,
},
["Replicazione: Dono di Mannoroth"] = {
221439,
221444,
221459,
221610,
},
["Tiro di Mortaio Spettrale"] = {
221442,
},
["Gelo Ululante"] = {
221443,
},
["Richiamo del Ghiaccio"] = {
221446,
373818,
},
["Under Cover of Darkness/The Imposter: Summon SI:7 Sniper"] = {
221448,
},
["Tyrande Approaches Shala'nir"] = {
221449,
},
["First Objective Approach (Malf only)"] = {
221450,
},
["UNUSED - Shadow Dagger History - Bunny Talks"] = {
221451,
},
["First Objective Complete"] = {
221452,
},
["First Objective Exit"] = {
221453,
},
["Fourth Objective Complete - A"] = {
221454,
},
["Fourth Objective Complete - H"] = {
221455,
},
["Completamento Secondo Obiettivo"] = {
221456,
},
["Uscita Secondo Obiettivo"] = {
221457,
},
["Completamento Terzo Obiettivo"] = {
221458,
},
["Energie Caotiche"] = {
221460,
221464,
221465,
},
["Malfurion Ping - Satyr 1"] = {
221466,
},
["Conversation - Death Knight Upgrade"] = {
221469,
},
["Conversation - DH - Altruis Upgrade"] = {
221470,
},
["Conversation - DH - Kayn Upgrade"] = {
221471,
},
["Conversation - Druid Upgrade"] = {
221473,
},
["Punti Esperienza Artefatto"] = {
221475,
},
["Sottoluce"] = {
221477,
},
["The Imposter: SI:7 Sniper Shot 01"] = {
221479,
},
["The Imposter: SI:7 Sniper Shot 02"] = {
221480,
},
["The Imposter: Hay Bale - 01. Interact Charge"] = {
221481,
},
["The Imposter: Hay Bale - 02. Area Trigger"] = {
221482,
},
["Nascosto e Protetto"] = {
221483,
},
["Lancio Incantesimo"] = {
221485,
},
["Essenza Purificata"] = {
221486,
227013,
},
["Richiamo delle Stelle"] = {
221487,
},
["Essenza di Distruzione"] = {
221489,
},
["Ninfea Ipnotica"] = {
221492,
},
["Conversation - Hunter Upgrade"] = {
221494,
},
["Conversation - Mage Upgrade"] = {
221495,
},
["Vanessa VanCleef"] = {
221497,
},
["Conversation - Paladin Upgrade"] = {
221498,
},
["Conversation - Priest Upgrade"] = {
221499,
},
["Conversation - Rogue Upgrade"] = {
221500,
},
["Conversation - Shaman Upgrade"] = {
221501,
},
["Conversation - Warlock Upgrade"] = {
221503,
},
["Conversation - Warrior Upgrade"] = {
221505,
},
["The Imposter: 2nd Grapple Point Interact 02"] = {
221506,
},
["The Imposter: Stormwind City Guard Stealth Detection Circle"] = {
221508,
},
["Ritorno a Rocca Celeste"] = {
221509,
231348,
},
["Richiamo della Magia"] = {
221511,
277056,
},
["Teletrasporto: Tempio di Lucefatua"] = {
221513,
},
["Niskara - Hymdall - Talking Head 01"] = {
221517,
},
["Urlo dei Morti - Creazione Truppa Casuale"] = {
221518,
},
["Cuore di Zin-Azshari"] = {
221520,
},
["Canalizzazione Menestrello"] = {
221522,
},
["Intrappolato da Nagaz"] = {
221523,
},
["Birra del Palmo Rapido"] = {
221526,
},
["Comunione con le Stelle"] = {
221529,
},
["Spirito dell'Incantamento"] = {
221530,
221531,
221532,
221537,
221538,
221539,
221555,
},
["Item - 7.0 Order Hall - Strength - Class Set - 6P Bonus"] = {
221533,
},
["Item - 7.0 Order Hall - Intellect - Class Set - 6P Bonus"] = {
221534,
},
["Item - 7.0 Order Hall - Agility - Class Set - 6P Bonus"] = {
221535,
},
["Reindirizzamento"] = {
221541,
221542,
393999,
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
["Dardo ad Arco"] = {
221552,
221554,
241290,
283097,
},
["Dono di Mannoroth"] = {
221556,
},
["Birra del Talismano"] = {
221558,
},
["Barrel Roll Cover Spell"] = {
221559,
},
["Attivazione Costrutti"] = {
221560,
221612,
},
["Tocco Snervante"] = {
221563,
225201,
},
["Maestria Magica"] = {
221564,
},
["Summon Shadow Dagger General  Bunny"] = {
221565,
228236,
},
["Detonazione: Dono di Mannoroth"] = {
221566,
221568,
221609,
221611,
},
["General Trigger 1 to Shadow Dagger Bunny"] = {
221569,
},
["Distorsione Scudo Energetico"] = {
221572,
},
["Distorsione Scudo"] = {
221573,
},
["Kill Credit: Queen Bretta"] = {
221574,
},
["Flag Quest - Tree Stage 02"] = {
221575,
},
["Flag Quest - Tree Stage 03"] = {
221578,
},
["Vilspade Turbinanti"] = {
221579,
},
["Emerald Ring Achievement Complete"] = {
221583,
},
["Cielo in Caduta"] = {
221584,
223567,
223568,
223597,
},
["Venti di Smeraldo"] = {
221585,
221631,
421024,
421027,
421097,
},
["General Trigger 2 to Shadow Dagger Bunny"] = {
221590,
},
["Colpo d'Arma"] = {
221591,
221604,
221614,
},
["Flag Quest - Tree Stage 04"] = {
221593,
},
["UNUSED - Shadow Dagger Kill - Attempt Buff"] = {
221594,
},
["Cavalcarupe della Presa della Tempesta"] = {
221595,
},
["Marchio dell'Erede"] = {
221598,
},
["Flag Paladin Charger Mount"] = {
221601,
},
["General Trigger 3 to Shadow Dagger Bunny"] = {
221607,
},
["Invigorimento Eroico"] = {
221615,
221616,
},
["Achievement Failed Aura"] = {
221619,
},
["Vigore del Signore della Morte"] = {
221620,
221621,
},
["Denso come i Ladri"] = {
221622,
},
["Flag DK Dreadsteed Mount"] = {
221623,
},
["Vendicatore Boros"] = {
221626,
},
["Geyser Torrenziale"] = {
221627,
221629,
221685,
},
["Vilzelo"] = {
221632,
221633,
},
["Turbine di Fiamma"] = {
221634,
221659,
},
["Invigorimento di Smeraldo"] = {
221636,
221637,
},
["Alacrità di Smeraldo"] = {
221638,
221639,
},
["Beneficio della Velocità di Movimento"] = {
221640,
},
["Ferocia del Mastro Cacciatore"] = {
221642,
221643,
},
["Saggezza del Gran Maestro"] = {
221651,
221652,
},
["Ira del Vendicatore"] = {
221657,
},
["Azzeramento Mana"] = {
221658,
},
["Avidità dell'Inseguitore dell'Ombra"] = {
221662,
221663,
},
["Vigore del Maelstrom"] = {
221664,
221665,
},
["Sfiato di Mana"] = {
221666,
226019,
226057,
226077,
226080,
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
["Furia del Signore del Fatuo"] = {
221667,
221668,
},
["Mano di Odyn"] = {
221669,
221670,
},
["Orso da Guerra di Presa della Tempesta"] = {
221671,
},
["Cervo Maestoso della Presa della Tempesta"] = {
221672,
},
["Worg di Presa della Tempesta"] = {
221673,
},
["Danni del Cielo"] = {
221674,
},
["Raccolta Essenza"] = {
221675,
229681,
322938,
322939,
338002,
},
["Acque Calmanti"] = {
221677,
221678,
293865,
293911,
298265,
},
["Beneficio di Salute"] = {
221679,
},
["Fanatico dell'Orda"] = {
221683,
},
["Entusiasta dell'Alleanza"] = {
221684,
},
["Ribollipancia"] = {
221686,
},
["Doccia Arcana"] = {
221687,
221693,
221697,
},
["Detonazione Travolgente"] = {
221688,
},
["Unguento Argentato"] = {
221690,
221691,
221692,
},
["Furia del Dio Selvatico"] = {
221695,
},
["Tiro d'Acqua"] = {
221698,
},
["Passenger Teleport to Vashj'ir"] = {
221700,
},
["Detonazione Costrutto"] = {
221702,
},
["Cerchio di Lancio"] = {
221703,
221705,
236800,
236801,
},
["Forza del Vendicatore"] = {
221707,
},
["Terrore del Vendicatore"] = {
221708,
},
["Gyrocopter Sound Effects"] = {
221709,
},
["Risucchio d'Essenza"] = {
221711,
221715,
265658,
265660,
265664,
265666,
275553,
275554,
330407,
},
["Arator il Redentore"] = {
221714,
},
["7.0 Stormheim - Nashal's Watch - Achievement Trigger - TSH"] = {
221718,
},
["Redentore"] = {
221722,
},
["Apparizione Sacca di Uova"] = {
221726,
223438,
},
["Shadow Dagger Dungeons - Try Talking"] = {
221735,
},
["Aura della Letargia"] = {
221736,
221738,
},
["Abominio"] = {
221737,
224831,
},
["Traslazione di Mana"] = {
221739,
},
["Flag 1"] = {
221740,
},
["Animazione: Dono di Mannoroth"] = {
221746,
},
["Scatto Turbinante"] = {
221749,
},
["Vault Rare Item Show Scroll"] = {
221750,
},
["Vault Rare Item Show Crate"] = {
221751,
},
["Evocazione: Biancachioma"] = {
221756,
444251,
454389,
},
["Impeto Oscuro"] = {
221757,
221761,
},
["Pugnalata Piumata"] = {
221759,
},
["The Imposter: Demonic Teleport 02"] = {
221760,
},
["Evocazione: Cacciatroll"] = {
221762,
444254,
454390,
},
["Tagliacarne"] = {
221767,
},
["Tempesta, Terra e Fuoco: Ossessione"] = {
221771,
},
["Affinità di Sangue"] = {
221775,
},
["The Imposter: Return Teleport to Dalaran"] = {
221776,
},
["Scrivere una Leggenda"] = {
221777,
},
["Campione: Taoshi"] = {
221778,
},
["Campione: Maestro Mathias Shaw"] = {
221779,
},
["Terreno Desolato"] = {
221781,
},
["Soppressione Alleato combattente"] = {
221782,
},
["Istinto Assetato di Sangue"] = {
221786,
},
["Creazione Leggenda"] = {
221788,
},
["AI Cast - Incanting"] = {
221789,
},
["Ossa Sacre"] = {
221790,
221793,
},
["The Helarjar Have Surfaced"] = {
221794,
221795,
},
["Fiala Avvelenata"] = {
221797,
},
["Evocazione: Garona Mezzorco"] = {
221798,
},
["Raffiche Violente"] = {
221800,
221802,
},
["Impatto Esplosione Arcana"] = {
221801,
},
["Pestilenza Sanguisuga"] = {
221805,
},
["Vigore della Legione"] = {
221808,
221809,
252455,
252932,
},
["Flag 2"] = {
221810,
},
["Sciame di Piaga"] = {
221811,
221812,
326135,
326136,
},
["Flag 3"] = {
221813,
},
["Flag 4"] = {
221814,
},
["Flag 5"] = {
221817,
},
["Conversation: D"] = {
221818,
},
["Conversation: E"] = {
221819,
},
["Ali Guardiane"] = {
221820,
},
["Flag A"] = {
221821,
},
["Flag B"] = {
221822,
},
["Flag C"] = {
221823,
},
["Flag D"] = {
221824,
},
["Flag E"] = {
221825,
},
["Flag F"] = {
221826,
},
["Flag G"] = {
221827,
},
["Flag H"] = {
221828,
},
["Shadowy Ghost Visual, Bright"] = {
221829,
},
["Gas Disorientante"] = {
221830,
221832,
221838,
},
["Tiro Sovraccarico"] = {
221831,
221833,
},
["Consegna"] = {
221834,
235588,
311516,
311517,
322138,
412811,
},
["Micologia dell'Incubo"] = {
221835,
},
["Ombre del Vuoto"] = {
221836,
},
["Bolla di Erunak"] = {
221840,
},
["Luce dello Scudo della Verità"] = {
221841,
},
["Ciclone del Tormento"] = {
221845,
221857,
221865,
},
["Zanne d'Ombra"] = {
221856,
236740,
},
["Quest Return Conversation"] = {
221858,
},
["Ombre Cristalline"] = {
221862,
},
["Traversata Fatua"] = {
221875,
},
["Ossessione delle Ombre Contorcenti"] = {
221877,
},
["Conversation: B"] = {
221881,
},
["Soffio di Thal'kiel"] = {
221882,
},
["Braccia Conserte"] = {
221884,
},
["Clear Rogue Vault Quest"] = {
221896,
},
["Arrivo Imperiale"] = {
221898,
},
["Cancel Ride Aura"] = {
221899,
221905,
},
["Fuoco Fatuo Purificatore"] = {
221903,
221992,
},
["Timeworn Strand Population Tally"] = {
221904,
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
["Conversation: Paladin Appears"] = {
221910,
},
["Holy Precast Uber"] = {
221911,
},
["Vilstrinatura"] = {
221912,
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
["Agh... Gli Occhi!"] = {
222289,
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
["Rakeesh Taunts Velen"] = {
221995,
},
["Cosmetic - Moonwell Visual State"] = {
221996,
},
["Epurazione della Tempesta"] = {
221999,
222000,
},
["Grugno"] = {
222002,
222003,
222007,
222009,
222011,
280333,
},
["Meditabondo"] = {
222005,
222006,
},
["Frantumazione Fulminante"] = {
222008,
},
["Dono del Profeta"] = {
222014,
222137,
233796,
},
["Raccolta Spedizione"] = {
222033,
},
["Dark Shielding Prevention Aura"] = {
222034,
},
["Frenesia della Regina"] = {
222038,
},
["Intrepido"] = {
222040,
},
["Furtività dell'Allievo"] = {
222044,
},
["Richiesta Potenziamento"] = {
222048,
},
["Vilustionato"] = {
222051,
},
["Terreno Santificato"] = {
222053,
233797,
234687,
},
["Gambe in spalla!"] = {
222054,
},
["Vincolo Divino"] = {
222057,
222058,
},
["Camminatore delle Tele"] = {
222063,
},
["Flag I"] = {
222064,
},
["Assalto Arcuato"] = {
222065,
387135,
},
["Apnea"] = {
222066,
},
["Flag J"] = {
222067,
},
["Zabra Hexx"] = {
222071,
},
["Vilmistico"] = {
222073,
},
["In Attesa"] = {
222077,
222093,
250549,
255159,
255160,
263404,
326416,
359817,
359842,
359857,
359872,
440305,
1235091,
1290353,
1290376,
},
["Lama Infernale"] = {
222078,
},
["Sol"] = {
222081,
},
["Predica d'Odio"] = {
222082,
222085,
222086,
222103,
222104,
},
["Alonsus Faol"] = {
222094,
222095,
},
["In Combattimento"] = {
222097,
1227387,
1227391,
1250104,
1250206,
1251217,
1251218,
1293105,
},
["Seme della Fiamma"] = {
222101,
222102,
422333,
422426,
423261,
423302,
424665,
424978,
425403,
430582,
430584,
},
["Fiamma Torbida"] = {
222108,
222111,
},
["Lampo di Paradiso"] = {
222109,
225992,
},
["Polline Rinvigorente"] = {
222114,
252056,
},
["Nebbia dell'Incubo"] = {
222115,
},
["Nebbia Orrorifica"] = {
222121,
223016,
},
["Abandon Quest - Dest Warlock - Scenario"] = {
222123,
},
["Fauce Corrosiva"] = {
222125,
222126,
222136,
222374,
241109,
241111,
241113,
241117,
241278,
250548,
},
["Floor Aura - Holy"] = {
222127,
},
["Informazioni dell'IR:7"] = {
222129,
222132,
222147,
223309,
223310,
223360,
},
["Phase 2 Conversation"] = {
222130,
},
["Phase 3 Conversation"] = {
222133,
},
["Phase 4 Conversation"] = {
222134,
},
["Timeworn Strand Population Tally Verdit"] = {
222135,
},
["Evocazione: Elementale Naga Svincolato"] = {
222139,
},
["State Rune - Holy"] = {
222144,
},
["Detonazione Mentale di Massa"] = {
222145,
249260,
},
["Richiesta Evocazione"] = {
222146,
},
["Sparkledome - Holy"] = {
222158,
},
["Fel Dissolve In & Random Scale (90-120)"] = {
222159,
},
["Ke'lorin Sbloccato"] = {
222160,
225691,
},
["Spawn Arcanist Ke'lorin Buff Trigger"] = {
222163,
},
["Appendici Orrorifiche"] = {
222166,
222167,
},
["Contusione Orrorifica"] = {
222168,
},
["Conversation: G"] = {
222170,
222767,
},
["Il'gynoth Kill Whisper"] = {
222173,
},
["Baluardo di Faglia"] = {
222174,
222176,
},
["Morte dalle Ombre"] = {
222177,
},
["Imposta Rimpiazzo Animazione Mano d'Argento"] = {
222181,
},
["Bomba Draco"] = {
222185,
222404,
},
["Richiamo Imp della Legione"] = {
222186,
222188,
222195,
},
["Icore Instabile"] = {
222187,
222191,
222194,
222197,
},
["Spina"] = {
222198,
222199,
222213,
222217,
1296120,
1296145,
1296146,
1296152,
1296153,
1296154,
1296156,
1296157,
1296159,
1296176,
1296177,
1296178,
1296179,
},
["Indulto dello Spirito Guaritore"] = {
222201,
},
["Corsiero Prestigioso Bronzeo"] = {
222202,
},
["Effetto Evocazione Portale"] = {
222203,
},
["Marchio di Thassarian"] = {
222204,
222205,
222226,
222245,
222308,
222313,
222317,
},
["Giocare coi Fiammiferi"] = {
222206,
},
["In Boss Room"] = {
222210,
},
["Bladestormer Periodic Check"] = {
222214,
},
["Frastornamento della Trappola Runica"] = {
222218,
},
["Enter the Vrykul"] = {
222220,
},
["Impatto di Hargol"] = {
222221,
},
["Soffio Fiammeggiante"] = {
222224,
222229,
226690,
226691,
241180,
252673,
402344,
405626,
409093,
409094,
409238,
410684,
},
["Oh, Ship!"] = {
222228,
222232,
},
["Scorza Velenosa"] = {
222231,
},
["Fel Annihilator Spawn"] = {
222234,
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
["Pugni di Scheggiafredda"] = {
222243,
222244,
},
["Ping Hurt Murlocs"] = {
222248,
},
["Festa di Orotron"] = {
222249,
},
["Ruggito Interrompente"] = {
222250,
342135,
},
["Araldo della Tempesta"] = {
222251,
},
["The Invasion of Niskara: Step 07 - Kil'jaeden Despawn"] = {
222254,
},
["Rocket Fishing Credit"] = {
222261,
},
["Risolutezza Tetra"] = {
222267,
222278,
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
227747,
},
["Presenza Tranquilla"] = {
222272,
222294,
},
["Vantaggio Sottile"] = {
222273,
},
["Contorcimento Totale"] = {
222274,
222302,
},
["Stregoneria Irriguardosa"] = {
222276,
},
["Albaluce"] = {
222277,
431377,
431380,
431381,
431382,
431399,
431460,
431522,
431581,
},
["Sputo Corrotto"] = {
222279,
222280,
},
["Puntamento Nido"] = {
222281,
},
["Mira agli Occhi"] = {
222288,
},
["Evocazione: Granchio Famiglio"] = {
222290,
},
["7.0 - Class Hall - Tech Tree - Death Knight - WQ Nuke"] = {
222296,
},
["Anim Override - FlyAttackUnarmed -> AttackUnarmed"] = {
222297,
},
["Polymorph Proc - Azsuna"] = {
222298,
},
["Aluneth Dungeon Whispers Two-Hour Timer"] = {
222299,
},
["Runa Frenetica"] = {
222300,
},
["Uscita dei Vrykul"] = {
222303,
},
["Parlare con Liadrin"] = {
222307,
},
["Aura Short - Purple"] = {
222309,
},
["Vilannientamento di O'ros"] = {
222310,
},
["Conversation - DH - Chooser"] = {
222314,
},
["Rilascio Ascia di Helgar"] = {
222316,
},
["Resistenza al Vuoto"] = {
222319,
282913,
},
["Teletrasporto: Meredil"] = {
222327,
},
["Velen Heals O'ros"] = {
222328,
},
["Ascia della Tempesta di Lame di Hargal"] = {
222331,
},
["Sparizione Ascia"] = {
222332,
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
["Polymorph Proc - Highmountain"] = {
222337,
},
["Polymorph Proc - Val'sharah"] = {
222339,
242115,
},
["Cura del Maelstrom"] = {
222342,
},
["Assalto dei Murloc"] = {
222343,
},
["Polymorph Proc - Stormheim"] = {
222344,
},
["Polymorph Proc - Suramar"] = {
222347,
},
["Evocazione: Pecora Instabile"] = {
222349,
222352,
},
["Evocazione: Kayn"] = {
222353,
},
["Sigillo di Corvolesto"] = {
222357,
222717,
},
["Completi della Festa"] = {
222360,
},
["Balzo Finale di Hargal"] = {
222363,
},
["Evocazione: Koltira Plasmamorte"] = {
222366,
},
["Cassa di Vestiti: Completi della Festa Usa e Getta"] = {
222367,
},
["Set della Furia della Terra"] = {
222369,
},
["Raccolta Veleno"] = {
222371,
222375,
222413,
222415,
222470,
296246,
408046,
408066,
},
["Sparizione Cavalieri"] = {
222373,
},
["Lothraxion: Vilcatena"] = {
222376,
222377,
},
["Aumento Valuta - Alimentare Shal'aran"] = {
222380,
},
["Aumento Valuta - Il fardello del Calcavalli"] = {
222381,
},
["Camola"] = {
222382,
222406,
},
["Aumento Valuta - La tenuta di Thalyssra"] = {
222383,
},
["Aumento Valuta - Ottenere l'Arcavino"] = {
222384,
},
["Aumento Valuta: Lascia il Segno"] = {
222385,
264454,
},
["Lenti delle Maree"] = {
222386,
},
["Esplosione Macigni"] = {
222388,
},
["7.0 - Class Hall - Tech Tree - Warlock - WQ Nuke"] = {
222391,
},
["Morso Acido"] = {
222394,
263863,
},
["Aluneth Dalaran Whispers (Voice)"] = {
222395,
},
["Summon Aluneth Dalaran Bunny"] = {
222398,
},
["Puntamento Murloc"] = {
222400,
},
["Aluneth Dalaran Whispers Control"] = {
222401,
},
["Parola del Potere: Egida"] = {
222403,
},
["Leggenda Non Scritta"] = {
222408,
},
["Aluneth Dalaran Whispers Four-Hour Timer"] = {
222412,
},
["Lampo Solare"] = {
222419,
},
["AI Cast - Gazing"] = {
222420,
},
["Terrorizzato!"] = {
222421,
325426,
371842,
406326,
1234800,
1236609,
1251885,
1265020,
1286549,
},
["Circondato da Troll!"] = {
222422,
},
["Aluneth General  Whispers One-Hour Timer"] = {
222423,
},
["Aluneth OOM Whispers (Voice)"] = {
222426,
},
["Summon Aluneth OOM  Bunny"] = {
222427,
},
["Lancio Paura sui Troll"] = {
222428,
},
["Aluneth Invis Whispers (Voice)"] = {
222430,
},
["Summon Aluneth Invis  Bunny"] = {
222431,
},
["Sentiero Invisibile"] = {
222432,
},
["Boost 2.0 [DeathKnight|Unholy] - On Scourge Strike with Festering Wounds"] = {
222434,
},
["7.0 - Class Hall - Tech Tree - Mage  - WQ Nuke"] = {
222436,
},
["Boost 2.0 [DeathKnight|Unholy] - Basic Combat - Festering Wounds / Scourge Strike - Watcher"] = {
222437,
},
["Evocazione: Progenie"] = {
222445,
222449,
224445,
},
["Sguardo di Cinerala"] = {
222446,
222447,
222448,
},
["Urto Batticarne"] = {
222467,
},
["ImmunePC"] = {
222468,
398697,
},
["Lamento Vendicativo"] = {
222477,
344776,
345559,
},
["Riflesso Ombroso"] = {
222478,
222479,
222481,
222485,
},
["Scossa Marina"] = {
222482,
222483,
},
["Warn Players of Sea Quake"] = {
222486,
},
["Mentalità da Branco"] = {
222489,
222490,
222492,
392248,
452157,
472358,
},
["Assalto Squarciante"] = {
222494,
222499,
264556,
},
["Conversation: Freeing the Stranger"] = {
222497,
},
["Rantolo di Sciabola"] = {
222501,
412346,
},
["Lampi d'Acciaio"] = {
222502,
222503,
},
["Richiamo dei Mari"] = {
222504,
},
["Rakeesh Enters Annihilator"] = {
222505,
222506,
},
["Sfogo Instabile"] = {
222507,
222508,
222510,
222511,
1232606,
1232607,
1232611,
1232623,
1232634,
1243151,
1243351,
},
["Frenesia Ferina"] = {
222509,
274837,
274838,
412269,
412271,
412279,
},
["Alleati della Natura"] = {
222512,
},
["Occhi Torreggianti"] = {
222513,
222515,
},
["Send Sheep Spawn Event"] = {
222516,
225670,
},
["Benedizione dell'Antico Purificata"] = {
222517,
},
["Benedizione del Fuoco Fatuo Purificato"] = {
222518,
},
["Benedizione della Sorella Purificata"] = {
222519,
},
["Soffio del Draco Purificato"] = {
222520,
},
["Preload TRex World Quest Phase"] = {
222521,
},
["Rakeesh Intro"] = {
222522,
},
["Evocazione: Occhio Debilitante"] = {
222523,
},
["Geyser Esplosivo"] = {
222524,
222528,
222530,
},
["Detonazione Debilitante"] = {
222526,
222527,
},
["Il'gynoth Recovery Teleport"] = {
222531,
},
["Nebbia Congelante"] = {
222532,
222537,
},
["Controllo Classe"] = {
222534,
222613,
},
["Interrogatorio Corrotto"] = {
222535,
},
["7.0 - Class Hall - Monk - Troop Unlock - Ox Initiate - Destroy Item Creator"] = {
222539,
},
["Vilspargitore"] = {
222540,
222544,
222554,
223006,
},
["Vilcorruttore"] = {
222541,
223005,
},
["Teletrasporto: Tenuta dei Lunastra"] = {
222545,
},
["Teletrasporto: Terreni della Parata"] = {
222546,
},
["Teletrasporto: Tel'anor"] = {
222547,
},
["Teletrasporto: Guardie della Luna"] = {
222548,
},
["Teletrasporto: Santuario dell'Ordine"] = {
222549,
229237,
},
["7.0 - Class Hall - Rogue - Troop Unlock - Lonika Stillblade - Destroy Item Creator"] = {
222551,
},
["Dono del Vilcorruttore"] = {
222552,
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
["7.0 - Class Hall - Tech Tree - Paladin - WQ Nuke"] = {
222574,
},
["7.0 - Class Hall - Priest - Tech Tree - Prayer of Fortitude"] = {
222577,
},
["Benedizione dell'Ordine"] = {
222578,
},
["7.0 - Class Hall - Tech Tree - Warrior  - WQ Nuke"] = {
222579,
},
["7.0 - Class Hall - Tech Tree - Demon Hunter  - WQ Nuke"] = {
222580,
},
["Vilimpalato"] = {
222581,
},
["Dono delle Custodi"] = {
222583,
},
["Threat 5000%"] = {
222584,
},
["Threat 10000%"] = {
222585,
},
["Copertura Cura"] = {
222586,
},
["Glaive Anim Replacement"] = {
222589,
},
["Set delle Dieci Tempeste"] = {
222590,
},
["Globo dell'Essenza"] = {
222591,
222592,
222593,
222595,
222597,
332191,
},
["Set dell'Invocatore delle Tempeste"] = {
222598,
},
["Apparizione Revil"] = {
222599,
},
["Aluneth Food Whispers (Voice)"] = {
222601,
},
["Summon Aluneth Food  Bunny"] = {
222602,
},
["Lo Spezzaterra"] = {
222603,
},
["Creazione Spedizione - Truppe - Druido - Antichi della Guerra"] = {
222606,
},
["Antico della Guerra"] = {
222607,
},
["Richiamo Truppe - Antichi della Guerra"] = {
222608,
},
["Aluneth Spellsteal Whispers (Voice)"] = {
222609,
},
["Summon Aluneth Spellsteal Bunny"] = {
222610,
},
["Aluneth Portal Whispers (Voice)"] = {
222611,
},
["Summon Aluneth Portal Bunny"] = {
222612,
},
["Set del Ciclone"] = {
222614,
},
["Pulsante On"] = {
222616,
},
["Apparizione Campioni di Classe"] = {
222618,
},
["Avanguardia del Sangue"] = {
222619,
222621,
},
["Evocazione: Cavaliere del Sangue (Sinistra 1)"] = {
222624,
},
["Capriola Infinita"] = {
222625,
},
["Evocazione: Cavaliere del Sangue (Sinistra 2)"] = {
222626,
},
["Evocazione: Cavaliere del Sangue (Destra 1)"] = {
222627,
},
["Evocazione: Cavaliere del Sangue (Destra 2)"] = {
222628,
},
["Pira del Caos"] = {
222629,
222631,
},
["Corno dei Vrykul Forgiatuono"] = {
222630,
},
["Doomhammer Pings Guards"] = {
222632,
},
["Credit Check"] = {
222633,
},
["Set del Cataclisma"] = {
222635,
},
["Aura delle Capitali di Martelfato"] = {
222638,
},
["Set dello Spezzacielo"] = {
222639,
},
["Puntatore del Pifferaio Magico"] = {
222640,
},
["Ammaliamento del Pifferaio Magico"] = {
222641,
228512,
},
["[DND]Threat"] = {
222642,
},
["Set dello Spezzaterra degli Eroi"] = {
222643,
},
["Vigore della Natura"] = {
222644,
388042,
},
["Set del Devastamondi del Valore"] = {
222645,
},
["Seguace della Luce"] = {
222646,
},
["Set della Conquista di Nobundo"] = {
222647,
},
["Virtù della Luce"] = {
222648,
},
["Thal'kiel Main Area Talk Buff"] = {
222649,
},
["Summon Thal'kiel General Bunny"] = {
222651,
},
["General Trigger 2 to Thal'kiel Bunny"] = {
222653,
},
["Set della Conquista di Thrall"] = {
222654,
},
["Set della Megera del Gelo"] = {
222655,
},
["Controllo Tempo di Combattimento"] = {
222657,
222666,
223012,
},
["Thal'kiel Dungeons - Try Talking"] = {
222659,
243585,
243586,
},
["Summon Thal'kiel History Bunny"] = {
222660,
228387,
},
["Pifferaio Magico"] = {
222664,
},
["Consumo Follia"] = {
222665,
},
["Fine del Tempo di Combattimento"] = {
222668,
222669,
},
["Corruzione Ottica"] = {
222671,
222672,
222673,
222674,
222675,
},
["Uscita Fuoco Fatuo"] = {
222680,
},
["Attivazione Cernia"] = {
222684,
},
["Pietra del Ritorno di Dalaran"] = {
222695,
450410,
1245828,
},
["Tur Zamparabbia"] = {
222696,
222697,
222752,
222762,
222763,
},
["Gjallarhorn"] = {
222701,
},
["Sogni Avvelenati"] = {
222705,
222706,
222711,
222715,
},
["Evocazione: Thalyssra"] = {
222712,
228697,
229263,
300640,
301778,
301781,
},
["Dream Conversation 1"] = {
222713,
},
["Dream Conversation 2"] = {
222714,
},
["Raffica di Terrore"] = {
222716,
},
["Insudiciamento"] = {
222719,
222725,
222760,
365300,
},
["Introduzione Xavius"] = {
222726,
},
["Ingresso: Tempio di Lucefatua"] = {
222727,
},
["Crescita Albero"] = {
222728,
418094,
},
["Guadagno Onore"] = {
222730,
275379,
275473,
299649,
1262703,
1270835,
},
["Conversation - Azsuna Imp"] = {
222733,
},
["Conversation - Azsuna Voidwalker"] = {
222735,
},
["Conversation - Azsuna Succubus"] = {
222741,
},
["Fel Annihilator OnEnterCombat"] = {
222744,
},
["Conversation - Azsuna"] = {
222746,
},
["Rakeesh Death"] = {
222748,
},
["Thal'kiel's Conversation"] = {
222749,
222825,
222844,
222869,
222899,
222921,
239576,
252928,
},
["Portale: Tempio di Lucefatua"] = {
222754,
},
["Set della Divisa Cenariana"] = {
222759,
},
["Vapori Brucianti"] = {
222764,
222769,
222770,
},
["Set della Divisa di Grantempesta"] = {
222766,
},
["Ferite Mortali Orrorifiche"] = {
222771,
},
["Nella tana dell'orso"] = {
222772,
},
["Melma Caricata"] = {
222774,
222778,
222788,
},
["Ruggito dell'Incubo"] = {
222776,
},
["Set della Divisa della Genesi"] = {
222777,
},
["Ritorno: Tempio di Lucefatua"] = {
222779,
},
["Divisa del Vagasogni"] = {
222780,
},
["Tintura Nociva"] = {
222781,
222784,
},
["Taglio Fino all'Osso"] = {
222789,
1270709,
1270840,
},
["Set di Malorne"] = {
222792,
},
["Sguardo Torturatore"] = {
222793,
222824,
329376,
329377,
},
["Replica del Terrore"] = {
222794,
},
["Conversation - Azsuna Felguard"] = {
222800,
},
["All'Inseguimento"] = {
222801,
222898,
},
["Rakeesh Flees"] = {
222803,
},
["Conversation - Azsuna Shivarra"] = {
222804,
},
["Rakeesh Dies"] = {
222805,
},
["Conversation - Azsuna Terrorguard"] = {
222806,
},
["Conversation - Azsuna Voidlord"] = {
222808,
},
["Conversation - Azsuna Observer"] = {
222811,
},
["Set di Nordrassil"] = {
222812,
},
["Set del Cuore Tonante"] = {
222815,
},
["Cosmetic Felstalker Eat"] = {
222818,
},
["Consumato dal Vile"] = {
222819,
},
["Fulminella Catturata"] = {
222823,
},
["Dvalen Runaferrea"] = {
222828,
},
["Cosmetic Brimstone"] = {
222830,
},
["Set del Vagasogni degli Eroi"] = {
222831,
},
["Turbax Catturata"] = {
222832,
},
["Conversation - Highmountain Imp"] = {
222833,
},
["Conversation - Highmountain Voidwalker"] = {
222834,
},
["Conversation - Highmountain Succubus"] = {
222835,
},
["Conversation - Highmountain Felguard"] = {
222836,
},
["Conversation - Highmountain Shivarra"] = {
222837,
},
["Conversation - Highmountain Terrorguard"] = {
222838,
},
["Conversation - Highmountain Voidlord"] = {
222839,
},
["Conversation - Highmountain Observer"] = {
222840,
},
["Evocazione: Ombra di Akama"] = {
222841,
},
["Conversation - Highmountain"] = {
222843,
},
["Schioccafrusta Catturata"] = {
222845,
},
["Fiamma Catturata"] = {
222846,
},
["Bavosella Catturata"] = {
222847,
},
["Viscidella Catturata"] = {
222848,
},
["Conversation: Finale"] = {
222849,
},
["Conversation - Stormheim Imp"] = {
222850,
},
["Dono del Recuperatore"] = {
222851,
222854,
},
["Dono del Cercamana"] = {
222852,
222855,
},
["Dono del Cacciatore del Sangue"] = {
222853,
222856,
},
["Stravagante"] = {
222857,
},
["Death Knights Stunned"] = {
222858,
},
["Conversation - Stormheim Voidwalker"] = {
222860,
},
["Conversation - Stormheim Succubus"] = {
222861,
},
["Conversation - Stormheim Felguard"] = {
222862,
},
["Conversation - Stormheim Shivarra"] = {
222864,
},
["Conversation - Stormheim Terrorguard"] = {
222865,
},
["Conversation - Stormheim Voidlord"] = {
222866,
},
["Conversation - Stormheim Observer"] = {
222867,
},
["Conversation - Stormheim"] = {
222868,
},
["_JKL - Healer Damage Me"] = {
222870,
},
["Disco"] = {
222874,
226635,
},
["Set del Canto Notturno del Valore"] = {
222878,
},
["Gigantosauro dell'Incubo"] = {
222879,
},
["Dardo Infernale"] = {
222880,
222895,
227615,
227621,
228249,
228958,
433891,
434506,
},
["Conversation - Val'sharah Imp"] = {
222882,
},
["Conversation - Val'sharah Voidwalker"] = {
222884,
},
["Conversation - Val'sharah Succubus"] = {
222885,
},
["Conversation - Val'sharah Felguard"] = {
222886,
},
["Conversation - Val'sharah Shivarra"] = {
222887,
},
["Conversation - Val'sharah Terrorguard"] = {
222888,
},
["Conversation - Val'sharah Voidlord"] = {
222890,
},
["Conversation - Val'sharah Observer"] = {
222893,
},
["Conversation - Val'sharah"] = {
222894,
},
["Set della Conquista di Malfurion"] = {
222896,
},
["Conversation - Suramar Imp"] = {
222901,
},
["Minstrel Passive"] = {
222904,
},
["Minstrel Periodic"] = {
222905,
},
["Lama di Zolfo"] = {
222906,
},
["Specchio di Narcissa"] = {
222907,
},
["Rakeesh Enters Combat"] = {
222908,
},
["Conversation - Suramar Voidwalker"] = {
222911,
},
["Mod Scale 175%"] = {
222912,
242845,
},
["Arcobaleno"] = {
222913,
291224,
1280007,
1280077,
1280149,
},
["Conversation - Suramar Succubus"] = {
222914,
},
["Conversation - Suramar Felguard"] = {
222915,
},
["Conversation - Suramar Shivarra"] = {
222916,
},
["Conversation - Suramar Terrorguard"] = {
222917,
},
["Conversation - Suramar Voidlord"] = {
222918,
},
["Conversation - Suramar Observer"] = {
222919,
},
["Conversation - Suramar"] = {
222920,
},
["Set della Conquista di Totem Runico"] = {
222922,
},
["Set di Telasferza"] = {
222923,
},
["Assalto Titanico"] = {
222926,
},
["Danza della Morte"] = {
222928,
222952,
274441,
274442,
274443,
390713,
459567,
459572,
},
["Venti del Nord"] = {
222931,
222935,
222936,
1230284,
},
["Incubo Radiante"] = {
222932,
222934,
},
["Prigione di Ghiaccio di Hodir"] = {
222933,
},
["Cambio di Scenario"] = {
222937,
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
["Capitano Revis"] = {
222949,
},
["200 Mana Antico"] = {
222950,
},
["Velen and Rakeesh"] = {
222953,
},
["Segnalatore Telemantico Avanzato 1"] = {
222959,
},
["Set d'Armatura del Predatore dei Giganti"] = {
222960,
},
["Kill Credit: \"Leying Lines: 02\""] = {
222961,
},
["Kill Credit: \"Leying Lines: Moonwhisper Gulch\""] = {
222962,
},
["Kill Credit: \"Leying Lines: 05\""] = {
222963,
},
["Evocazione: Belath Lamachiara"] = {
222965,
},
["Segnalatore Telemantico Avanzato 2"] = {
222966,
},
["Teletrasporto: Volta di Eyir"] = {
222967,
},
["Segnalatore Telemantico Avanzato 3"] = {
222968,
},
["Set d'Armatura del Predatore dei Draghi"] = {
222969,
},
["Set degli Abiti dell'Assalitore"] = {
222970,
},
["Armatura del Predatore di Cripte"] = {
222972,
},
["Set d'Armatura del Predatore di Demoni"] = {
222974,
},
["General Trigger 1 to Thal'kiel Bunny"] = {
222975,
228385,
},
["Set d'Armatura del Predatore della Fenditura"] = {
222976,
},
["Segnalatore Telemantico Avanzato"] = {
222978,
222982,
223070,
223078,
},
["Set d'Armatura del Cacciagronn"] = {
222979,
},
["Set della Tenuta Feroce del Predatore di Cripte degli Eroi"] = {
222980,
},
["Set della Tenuta Feroce del Predatore del Flagello del Valore"] = {
222989,
},
["Set della Conquista della Tenuta Feroce di Ventolesto"] = {
222990,
},
["Set della Conquista della Caccia di Ventolesto"] = {
222991,
},
["Trionfo della Luce"] = {
222992,
},
["Set della Tenuta Feroce del Cacciatore di Ahn'kahar"] = {
222993,
},
["dummy aoe"] = {
222994,
},
["Venti a Raccolta"] = {
222998,
222999,
223000,
},
["Conversation: Gallywix"] = {
223001,
223003,
223004,
223080,
223081,
223083,
223085,
223086,
223087,
223088,
223090,
223092,
223096,
223097,
223099,
223103,
223105,
223106,
223123,
223124,
223125,
223127,
223128,
223129,
},
["Crescita Lenta del Loto Nero"] = {
223002,
},
["Imboscata Miserabile"] = {
223009,
223013,
223014,
223015,
223020,
223022,
223023,
223024,
223026,
223028,
223029,
},
["Pugnale di Veleno"] = {
223010,
},
["Eruzione Vile"] = {
223011,
223017,
226976,
248157,
248158,
276316,
276317,
314340,
330592,
330608,
330614,
},
["Abitante delle Profondità"] = {
223018,
250364,
},
["Richiamo Crescita Strana"] = {
223019,
},
["Under Cover of Darkness: Quest Accept"] = {
223025,
},
["Tentacolo Famelico"] = {
223027,
},
["Attivazione Pestilenza"] = {
223032,
},
["Evocazione: Sfere del Caos"] = {
223034,
},
["The Imposter: The Old Barracks - Unshareable Personal Phase"] = {
223035,
},
["Sfera del Caos"] = {
223036,
},
["Terrore Erompente"] = {
223038,
},
["Ingresso Radaluna"] = {
223040,
},
["Resti Arcani di Falanaar"] = {
223041,
241232,
},
["Evocazione: Meryl"] = {
223042,
224331,
},
["Controllo Doppio Vargoths"] = {
223043,
},
["Attivazione Bastone di Vargoth"] = {
223044,
},
["Ping Meryl"] = {
223046,
224337,
},
["Assalto a Rifrazione"] = {
223047,
},
["Conversazione Vargoth e Vargoth"] = {
223053,
},
["Clonazione Meryl"] = {
223059,
},
["Plunder the Cove: Treasure Chest Looted"] = {
223095,
},
["Apparizione Meryl"] = {
223102,
},
["Cucciolo dei Fiumi"] = {
223110,
},
["Void Bunny"] = {
223113,
},
["Liberare i Segugi"] = {
223115,
223116,
223118,
},
["Torpore Finale"] = {
223121,
},
["Sovraccarico Luce"] = {
223126,
},
["Vigore Colossale di Thorim"] = {
223135,
},
["Carezza della Madre"] = {
223136,
223137,
},
["Morte del Signore del Terrore"] = {
223141,
},
["Hide 2nd Choice NPCs"] = {
223142,
},
["Ninnolo Prismatico"] = {
223143,
},
["Evocazione: Graddoc"] = {
223144,
225442,
225444,
},
["Sinuosità del Vuoto"] = {
223145,
},
["Cosmetic Boss Intro Stance"] = {
223146,
},
["Margaux Fruit Stomp Start Conversation"] = {
223150,
},
["Question Stelleris Libertine"] = {
223151,
},
["Onda d'Urto Frantumaterra"] = {
223155,
},
["Set del Vessillo dell'Arcanista"] = {
223156,
},
["Cosmetic Fel Bolt"] = {
223157,
},
["Boss Ride Vehicle"] = {
223162,
},
["Dono di Argus"] = {
223163,
223164,
223165,
223173,
},
["Sovraccaricato di Luce"] = {
223166,
},
["Set del Vessillo di Ariafatua"] = {
223168,
},
["Banchetto dello Jarl"] = {
223172,
223174,
},
["Gioco Leale"] = {
223176,
},
["Dono di Emeriss"] = {
223178,
},
["Dono di Lethon"] = {
223180,
},
["Dono di Taerar"] = {
223181,
},
["Fendente di Lame"] = {
223182,
},
["Set del Vessillo di Fuocogelo"] = {
223183,
},
["Corvo della Tempesta"] = {
223184,
223185,
},
["Set del Vessillo degli Aldor"] = {
223186,
},
["Set del Vessillo di Tirisfal"] = {
223187,
},
["Set del Vessillo della Tempesta"] = {
223188,
},
["Set degli Abiti di Fuocogelo degli Eroi"] = {
223189,
},
["Rinascita di O'ros"] = {
223190,
},
["Set degli Abiti del Kirin Tor del Valore"] = {
223191,
},
["Set della Conquista del Vessillo di Khadgar"] = {
223192,
},
["Set della Conquista del Vessillo di Solealto"] = {
223194,
},
["Set del Vessillo del Mago del Sangue"] = {
223195,
},
["Effetto Morte di O'ros"] = {
223208,
},
["Suramar Portal 01"] = {
223209,
223229,
},
["Planted Dirt Mound 1 Tracking Aura"] = {
223211,
},
["Planted Dirt Mound 2 Tracking Aura"] = {
223212,
},
["Teletrasporto: Faglia"] = {
223216,
223217,
223237,
225811,
},
["Birrificio"] = {
223218,
},
["Evocazione: Sfere della Natura Caotiche"] = {
223219,
},
["7.0 - Class Hall - Warrior - Loyalty of the Valarjar Troop Grant"] = {
223224,
},
["Set d'Armatura dell'Araldo della Legge"] = {
223231,
},
["Set d'Armatura del Giudizio"] = {
223238,
},
["Suramar Portal 02"] = {
223245,
223257,
},
["Armatura della Redenzione"] = {
223247,
},
["Set del Giustiziere"] = {
223252,
},
["Set della Forgia di Cristallo"] = {
223255,
},
["Set dell'Araldo della Luce"] = {
223262,
},
["Set della Redenzione degli Eroi"] = {
223263,
},
["Suramar Portal Column Effect"] = {
223264,
225997,
},
["Set della Difesa del Valore"] = {
223265,
},
["Set della Conquista di Turalyon"] = {
223266,
},
["Set della Conquista di Liadrin"] = {
223267,
},
["Set dell'Illuminato"] = {
223268,
},
["Rune Drawing: Arcane 01"] = {
223278,
},
["Rune Drawing: Arcane 02"] = {
223279,
},
["Rune Drawing: Arcane 03"] = {
223280,
},
["Rune Drawing: Arcane 04"] = {
223281,
},
["Rune Drawing: Fire 01"] = {
223282,
},
["Rune Drawing: Fire 02"] = {
223283,
},
["Rune Drawing: Fire 03"] = {
223284,
},
["Rune Drawing: Fire 04"] = {
223285,
},
["Rune Drawing: Frost 01"] = {
223286,
},
["Rune Drawing: Frost 02"] = {
223287,
},
["Rune Drawing: Frost 03"] = {
223288,
},
["Rune Drawing: Frost 04"] = {
223289,
},
["Lama di Serrapinze"] = {
223290,
},
["Al Fuoco!"] = {
223299,
293593,
312466,
},
["Daga da Granchio"] = {
223303,
},
["Dono di Fede"] = {
223306,
343618,
},
["Ustione sulla Carne"] = {
223307,
223308,
},
["Fendente di Meteora"] = {
223312,
359812,
360378,
},
["Suramar Portal 03"] = {
223313,
223314,
},
["Enter the Illidari: Shivarra - Sacrificing Sevis Brightflame 03"] = {
223315,
},
["Rottamazione"] = {
223317,
295445,
302279,
},
["Corda del Maestro dei Segugi"] = {
223318,
},
["Attivazione Pilastro di Rilevamento Settentrionale"] = {
223324,
},
["Attivazione Pilastro di Rilevamento Occidentale"] = {
223325,
},
["Attivazione Pilastro di Rilevamento Orientale"] = {
223326,
},
["Attivazione Pilastro di Rilevamento Meridionale"] = {
223327,
},
["Detonazione di Lame"] = {
223333,
226670,
240958,
241714,
242780,
244623,
250913,
},
["Fame degli Esuli Oscuri"] = {
223334,
263159,
},
["Ospite di Odyn"] = {
223335,
},
["Cucciolo di Pipistrello Ardente"] = {
223339,
},
["Dummy Consume Fruit"] = {
223340,
},
["Cavallo da Guerra di Gilneas Malvagio"] = {
223341,
},
["Launch Return Quest"] = {
223342,
},
["Frutta in Mano"] = {
223343,
},
["Enchanted Pen Periodic"] = {
223345,
},
["Enchanted Pen Passive"] = {
223346,
},
["Evocazione: Bolla per Vashj'ir"] = {
223348,
},
["Determinazione Destinazione Bolla"] = {
223353,
},
["Treruote da Guerra Malvagia"] = {
223354,
},
["Bile Melmosa"] = {
223355,
223357,
223361,
223364,
},
["Evocazione: Segnalatore di Khadgar"] = {
223356,
},
["Corgnelius"] = {
223359,
},
["Calcaguerra Malvagio"] = {
223363,
},
["Evocazione: Bolla di Erunak per Vashj'ir"] = {
223369,
},
["Trasformazione Lenti del Teletrasporto"] = {
223370,
},
["Affinità Fatua"] = {
223371,
223372,
},
["Rifiuti Mangiati"] = {
223373,
223374,
223391,
223401,
223403,
223404,
},
["Planted Dirt Random Plant 1 Aura"] = {
223375,
223453,
},
["Planted Dirt Random Plant 2 Aura"] = {
223376,
223454,
},
["Planted Dirt Random Plant 3 Aura"] = {
223377,
223456,
},
["Planted Dirt Random Plant 4 Aura"] = {
223378,
223457,
},
["Planted Dirt Random Plant 5 Aura"] = {
223379,
223458,
},
["Planted Dirt Random Plant 6 Aura"] = {
223380,
223459,
},
["Ira Terrificante"] = {
223381,
},
["Planted Dirt Random Plant 7 Aura"] = {
223382,
223460,
},
["Planted Dirt Rare  Plant 8 Aura"] = {
223383,
223461,
},
["Planted Dirt Rare  Plant 9 Aura"] = {
223384,
223462,
},
["Planted Dirt Rare  Plant 10 Aura"] = {
223385,
},
["Natura Caotica"] = {
223386,
223387,
223389,
},
["Raffica d'Ira del Terrore"] = {
223392,
},
["Petalorosso Corrotto"] = {
223400,
},
["Flag All"] = {
223405,
},
["7.0 Artifacts - 2nd and 3rd Artifact Failsafe"] = {
223406,
},
["Energia dell'Incubo"] = {
223408,
223410,
223482,
224200,
},
["Lagan"] = {
223409,
},
["Nexus di Teletrasporto"] = {
223413,
},
["Cosmetic Nightmare Shadowy Appearance"] = {
223416,
},
["Evocazione: Spirito del Terrore"] = {
223417,
},
["Piatto del Banchetto"] = {
223418,
},
["Carica del Terrore"] = {
223419,
223504,
},
["Contusione Rimbombante"] = {
223420,
420128,
428130,
},
["Scia di Sangue"] = {
223426,
223520,
224067,
224069,
224070,
249259,
249263,
249264,
457068,
1284567,
},
["Set dei Paramenti della Profezia"] = {
223436,
},
["Collasso Notturno"] = {
223437,
},
["Festeggiato"] = {
223439,
},
["Inquinamento"] = {
223441,
},
["Ritorno al Segnalatore Telemantico Mobile"] = {
223444,
},
["Maschere Festive Fatte in Casa"] = {
223446,
},
["Nucleo di Depravazione"] = {
223447,
223513,
223514,
223515,
223516,
223517,
},
["Set dei Paramenti della Trascendenza"] = {
223448,
},
["Paramenti della Fede"] = {
223449,
},
["Helya Conversation - Post Helheim for Fury Warriors"] = {
223464,
},
["Set dell'Incarnato"] = {
223465,
},
["Set dell'Avatar"] = {
223466,
},
["Set dell'Assoluzione"] = {
223467,
},
["Set della Fede"] = {
223468,
},
["Set della Santificazione"] = {
223469,
},
["Set della Conquista di Velen"] = {
223470,
},
["Set della Conquista di Zabra"] = {
223471,
},
["Set dell'Accolito Cremisi"] = {
223472,
},
["Atiesh Visual"] = {
223476,
224007,
},
["Set d'Armatura dell'Assassino Notturno"] = {
223477,
},
["Insulto"] = {
223479,
225659,
309654,
1217479,
},
["Set d'Armatura degli Zannacremisi"] = {
223480,
},
["Set d'Armatura della Falce Ossuta"] = {
223481,
},
["Set della Lama Fatua"] = {
223483,
},
["Set del Manto della Morte"] = {
223484,
},
["Set d'Armatura dell'Omicida"] = {
223485,
},
["Set della Tenuta Feroce della Falce Ossuta degli Eroi"] = {
223486,
},
["Set della Tenuta Feroce dell'Angoscia del Valore"] = {
223487,
},
["Bonaccia"] = {
223488,
},
["Totem della Bonaccia"] = {
223491,
223493,
},
["Set della Conquista della Tenuta Feroce di VanCleef"] = {
223492,
},
["Atiesh a Khadgar"] = {
223494,
},
["Set della Conquista della Tenuta Feroce di Garona"] = {
223495,
},
["Set della Tenuta Feroce della Lamascura"] = {
223496,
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
["Evocazione: Grifone di Khadgar"] = {
223501,
},
["Opuscolo"] = {
223505,
241997,
},
["Impatto del Terrore"] = {
223506,
},
["Idolo di Alzabrul"] = {
223507,
223594,
},
["IAAD"] = {
223508,
224003,
},
["Scivolamento di Poltiglia"] = {
223511,
},
["Diffusione della Corruzione"] = {
223519,
},
["Ondata di Depravazione"] = {
223521,
},
["Druid Order Hall Plant Plot 1 Looted"] = {
223523,
},
["Oreth the Vile - Level 3"] = {
223524,
},
["Siegemaster Aedrin - Level 3"] = {
223525,
},
["Guardian Thor'el - Level 3"] = {
223526,
},
["Mal'Dreth the Corruptor - Level 3"] = {
223527,
},
["Cadraeus - Level 3"] = {
223529,
},
["Apothecary Faldren - Level 3"] = {
223530,
},
["Magister Phaedris - Level 3"] = {
223531,
},
["Tenente Strathmar"] = {
223532,
},
["Hertha Grimdottir - Level 3"] = {
223533,
},
["Shal'an - Level 3"] = {
223534,
},
["Diffusione dell'Incubo"] = {
223541,
},
["Druid Order Hall Plant Plot 2 Looted"] = {
223542,
},
["Furia dei Vrykul"] = {
223543,
},
["Set della Divisa Vilcuore"] = {
223544,
},
["Black Rook Hold Time of Day"] = {
223545,
},
["Set della Divisa della Nemesi"] = {
223546,
},
["Set delle Vesti della Sventura"] = {
223547,
},
["Divisa del Cuore Infetto"] = {
223548,
},
["Lancio Arcafiamma"] = {
223549,
223556,
},
["Set della Divisa del Cuore Vuoto"] = {
223550,
},
["Set della Divisa del Corruttore"] = {
223551,
},
["Set della Divisa del Malefico"] = {
223552,
},
["Set degli Abiti del Cuore Infetto degli Eroi"] = {
223553,
},
["Set degli Abiti dell'Araldo della Morte del Valore"] = {
223554,
},
["Set della Conquista del Vessillo di Kel'Thuzad"] = {
223555,
},
["Set della Conquista del Vessillo di Gul'dan"] = {
223558,
},
["Set del Vessillo della Congrega Oscura"] = {
223560,
},
["Free Kayn & Altruis: New"] = {
223563,
},
["Spaccatura Noce"] = {
223564,
},
["Torch TEST"] = {
223566,
},
["Evocazione: Fiasca di Arcafiamma"] = {
223570,
},
["Bacche dello Spirito"] = {
223573,
},
["Elekk da Guerra Malvagio"] = {
223578,
279150,
279155,
},
["Finna, Falange Personale"] = {
223580,
},
["Fungo in Crescita"] = {
223581,
},
["Finna Evocata di Recente"] = {
223583,
},
["Esplosione Mistica"] = {
223585,
223588,
},
["Caduta Oscura"] = {
223589,
223590,
223596,
},
["Solarancia"] = {
223595,
},
["Cordoni di Mana"] = {
223598,
},
["Presenza Avvizzita"] = {
223599,
223632,
},
["Bacche Oniriche"] = {
223602,
},
["Enter Book: Kobold A"] = {
223604,
},
["Enter Book: Kobold B"] = {
223605,
},
["Enter Book: Kobold C"] = {
223606,
},
["Enter Book: Skrog A"] = {
223607,
},
["Enter Book: Skrog B"] = {
223608,
},
["Enter Book: Skrog C"] = {
223609,
},
["Enter Book: Dragon A"] = {
223610,
},
["Enter Book: Dragon B"] = {
223611,
},
["Enter Book: Dragon C"] = {
223612,
},
["Dardi Notturni"] = {
223623,
223624,
223627,
223628,
223634,
223646,
223708,
},
["Scudo della Legione"] = {
223626,
227142,
},
["Arcane Construct Spawn Effect"] = {
223629,
},
["Lancio Ninfea Ipnotica"] = {
223631,
},
["Assalto Melmoso"] = {
223633,
},
["Lightbound Object Crash Visual"] = {
223638,
},
["Vilspargitore Tascabile"] = {
223639,
},
["Globo di Vile"] = {
223640,
223642,
223644,
223645,
},
["Scarica Infestante"] = {
223647,
223650,
},
["Scatto Melmoso"] = {
223655,
223668,
223671,
223674,
234585,
},
["Corsa in Tondo"] = {
223656,
223663,
},
["Stop Gul'dan: Quest Accept"] = {
223661,
},
["No Leaving"] = {
223664,
},
["Occhiali da Spia Stilosi"] = {
223665,
},
["Gambo Ritorto"] = {
223667,
},
["Lancio Inverso: Rivelazione"] = {
223672,
},
["Bocciolo Perfetto del Bosco dei Sogni"] = {
223676,
},
["75 Mana Antico"] = {
223677,
},
["Cancel Holy Wrath"] = {
223683,
},
["Cancel Arcane Bar"] = {
223684,
},
["Energia Notturna Stabile"] = {
223685,
223686,
223688,
223689,
},
["Pazzia Improvvisa"] = {
223687,
},
["Stella Cadente per Dan"] = {
223690,
},
["Caos Puro"] = {
223693,
},
["Ping Harbor Citizens"] = {
223696,
},
["Esistenza Avvizzita"] = {
223698,
223702,
},
["Set della Tenuta Feroce del Vigore"] = {
223700,
},
["Fendente Terribile"] = {
223704,
324323,
},
["Set della Tenuta Feroce dell'Ira"] = {
223705,
},
["Frammento di Mana Instabile"] = {
223707,
},
["Set della Tenuta Feroce del Conquistatore"] = {
223709,
},
["Tenuta Feroce dell'Ardore"] = {
223711,
},
["Ancora... Ancora ANCORA!"] = {
223715,
223723,
223725,
223737,
},
["Set d'Armatura dell'Araldo della Guerra"] = {
223717,
},
["Death Cosmetic State"] = {
223721,
},
["Polline di Bocciolo di Sole"] = {
223722,
},
["Maestro delle Bestie"] = {
223727,
},
["Ruggito Rimbombante"] = {
223730,
1283721,
},
["Frantumazione Arti"] = {
223731,
},
["Ramo di Antico"] = {
223733,
},
["Cosmetic - Carrying Basket 1"] = {
223738,
},
["Set d'Armatura del Distruttore"] = {
223739,
},
["Aumento Danni"] = {
223740,
},
["Cosmetic - Carrying Basket 2"] = {
223741,
},
["Set del Massacro"] = {
223743,
},
["Evocazione: Avvizzito Errante"] = {
223744,
},
["Set dell'Ardore degli Eroi"] = {
223746,
},
["Set dello Spezzassedio del Valore"] = {
223749,
},
["Set della Conquista di Wrynn"] = {
223752,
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
["Set della Conquista di Malogrido"] = {
223759,
},
["Set del Signore degli Ymirjar"] = {
223760,
},
["Danni Aumentati"] = {
223761,
},
["Boost 2.0 [All] - Check For Pet"] = {
223763,
},
["Set dei Paramenti dell'Enigma"] = {
223765,
},
["Boost 2.0 [All] - Check For Poison"] = {
223767,
},
["Lancio Feci"] = {
223769,
},
["Set della Tenuta Feroce del Boia"] = {
223770,
},
["Set del Vestiario dell'Oracolo"] = {
223771,
},
["Abbraccio del Venditore di Morte"] = {
223772,
},
["In A Book"] = {
223773,
223774,
},
["Esplosione Trappola Arcana"] = {
223786,
232990,
235918,
},
["Pensieri Oscuri"] = {
223802,
223994,
1240388,
},
["Attacchi della Legione"] = {
223803,
224043,
},
["Varchi Dimensionali Avanzati"] = {
223805,
223806,
223807,
223808,
223809,
223810,
223811,
223812,
},
["Quest Credit: Legion Attacks"] = {
223813,
},
["Estrattore di Legna Meccanizzato"] = {
223814,
},
["Intento Divino"] = {
223817,
223819,
408458,
408459,
},
["Volpe Calma"] = {
223825,
},
["Ramo dell'Arcan'dor"] = {
223826,
223827,
223845,
223871,
},
["Tracking Quest - Stormheim Teleport"] = {
223834,
},
["Tracking Quest - Azsuna Teleport"] = {
223835,
},
["Tracking Quest - Val'sharah  Teleport"] = {
223836,
},
["Tracking Quest - Suramar Teleport"] = {
223837,
},
["Teletrasporto: Karazhan"] = {
223838,
230118,
373515,
},
["Sassolino"] = {
223839,
},
["Tossina Invitante"] = {
223843,
223873,
},
["Progetto di Archeologia"] = {
223844,
223846,
223848,
223849,
223850,
223851,
223852,
223853,
223854,
223855,
223856,
223857,
223858,
},
["Avvizzito Ammaliato Avanzato"] = {
223847,
},
["Withered Guardian Aura Timer Advanced"] = {
223862,
},
["Azuregos Summoned"] = {
223863,
},
["Azuregos Summoned Cancel"] = {
223864,
},
["Missili di Fuocoincanto"] = {
223866,
223869,
},
["Summon Stalker Cosmetic Aura"] = {
223870,
},
["Richiamo degli Assassini"] = {
223874,
223924,
223925,
223926,
},
["Cambio Alleanza"] = {
223892,
223943,
},
["Ingresso nell'Oscurità"] = {
223898,
},
["Travestimento Illusorio"] = {
223901,
223931,
},
["Azuregos Channel"] = {
223908,
},
["Mente Fragile"] = {
223915,
},
["Skull of the Manari Wander Aura"] = {
223917,
},
["Totem Corrotto"] = {
223918,
},
["Rituale della Rovina"] = {
223922,
224235,
224677,
227892,
342601,
342607,
342609,
364349,
364433,
387156,
387157,
1223521,
1224070,
1273004,
},
["Nova Corrotta"] = {
223923,
},
["Luce della Caverna"] = {
223928,
228548,
228557,
1301271,
1301279,
1303724,
1315029,
1315030,
1315031,
},
["Dissoluzione d'Anima"] = {
223932,
},
["Alleanze Vacillanti"] = {
223934,
},
["Alleato dell'Oscurità"] = {
223935,
},
["Canti dell'Orda"] = {
223937,
223940,
},
["Canti dell'Alleanza"] = {
223938,
223941,
},
["Murkmouth Holds Light's Heart"] = {
223942,
},
["Trilliax Dead Cosmetic"] = {
223945,
},
["Assalto alla Giugulare"] = {
223948,
},
["Eruzione di Poltiglia"] = {
223955,
223958,
},
["Vetriolo Scatenato"] = {
223957,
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
["Volo: Acherus"] = {
223962,
},
["Oscurità Corrompente"] = {
223965,
223966,
},
["Kill Credit: \"The Fox and the Hound, Part 2, Defend Fox\""] = {
223969,
},
["Kill Credit: \"The Fox and the Hound, Part 2, Confront Fox Starter\""] = {
223970,
},
["Scatto del Cacciatore"] = {
223971,
247145,
},
["[DND] Resume Step Pointer"] = {
223973,
},
["Sguardo del Dannato"] = {
223974,
},
["Piazzamento"] = {
223976,
},
["Cosmetic - Reading Book"] = {
223977,
417397,
425593,
435565,
441838,
448184,
450339,
1214683,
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
["Set della Genia del Flagello degli Eroi"] = {
223981,
},
["Set della Runa Oscura del Valore"] = {
223982,
},
["Set della Conquista di Thassarian"] = {
223983,
},
["Set della Conquista di Koltira"] = {
223984,
},
["Set del Signore della Piaga"] = {
223986,
},
["Set a Piastre Magmatiche"] = {
223988,
},
["Set Mortale d'Elementio"] = {
223989,
},
["Set Necrotico a Piastre Ossee"] = {
223990,
},
["Threat 1 - 15 Yards"] = {
223991,
},
["Set della Catacomba Perduta"] = {
223992,
},
["Set delle Fauci Divoranti"] = {
223993,
},
["Set del Terrore Ciclopico"] = {
223995,
},
["Potenziamento Profanato"] = {
224001,
284307,
},
["Conversation: Quest Complete"] = {
224002,
231268,
},
["Threat 1 - 40 Yards"] = {
224006,
},
["Set della Gru Rossa"] = {
224011,
},
["Set della Malia Infuocata"] = {
224012,
},
["Evocazione: Cercasole"] = {
224013,
},
["Set dei Sette Sigilli Sacri"] = {
224014,
},
["Animkit - Kneel and Pet"] = {
224016,
},
["Set dello Sguardo Truce"] = {
224017,
},
["Occhio dell'Uragano"] = {
224019,
},
["Demon Hunter Tier 19"] = {
224022,
},
["Virinya Sbloccata"] = {
224027,
225693,
},
["Spawn Tempomancer Virinya Buff Trigger"] = {
224029,
},
["Grazia del Tempomante"] = {
224030,
},
["100% Riduzione Danni"] = {
224031,
},
["Tempo Trasformazione"] = {
224032,
},
["7.0 - Class Hall - Hunter - Tech Tree Unlock - Destroy Item Creator"] = {
224034,
},
["7.0 - Class Hall - Warlock - Tech Tree Unlock - Destroy Item Creator"] = {
224038,
},
["Raggio Ultraoscuro"] = {
224039,
224040,
},
["Vilpugni"] = {
224041,
224042,
},
["Ovin Sbloccato"] = {
224045,
},
["Spawn Flameweaver Ovin Buff Trigger"] = {
224046,
},
["Furia del Mistico delle Fiamme"] = {
224047,
},
["Arboscello"] = {
224050,
},
["Immersione di Krosus"] = {
224051,
},
["Cosmetic - Warden Cave Light (Scale x0.15)"] = {
224052,
},
["Cosmetic - Warden Orange Cave Light (Scale x0.50)"] = {
224054,
},
["Impeto del Gigantosauro"] = {
224059,
224060,
224061,
},
["Devastamondi del Valore"] = {
224068,
},
["Luce di Candela"] = {
224071,
420250,
420256,
420296,
420307,
420316,
422807,
424714,
424721,
426125,
426866,
431200,
435270,
441994,
449487,
464059,
1217779,
1266684,
},
["Morso del Gigantosauro"] = {
224073,
224074,
},
["Guinzaglio Folgorante per Gigantosauro"] = {
224076,
224078,
},
["Eliminazione Insetti"] = {
224083,
},
["Sterminio Insetti"] = {
224084,
},
["Rovina Mentale"] = {
224087,
224088,
238584,
316711,
316713,
},
["Narcolessia"] = {
224091,
249257,
},
["Lightbound Object Spotted"] = {
224097,
},
["Potenza del Cavaliere"] = {
224099,
224100,
224101,
224104,
},
["Velen Lays Rakeesh Down"] = {
224102,
},
["Lucidità di Visione"] = {
224106,
},
["Instantly Despawn Personal Phase - Warlock - Caer Darrow"] = {
224110,
},
["Salsiccia su un Bastoncino"] = {
224113,
369912,
},
["Lightning Burst Arming Aura"] = {
224117,
},
["Lightning Burst Control"] = {
224118,
},
["Soffio di Faglia"] = {
224120,
},
["Lightning Burst Aura"] = {
224121,
},
["Marchio della Cerbiatta"] = {
224123,
},
["Tending Cosmetic"] = {
224124,
},
["Lama Gelida"] = {
224126,
247240,
},
["Impeto Crepitante"] = {
224127,
},
["Scarica Rossa"] = {
224129,
},
["Pergamene, Sigilli e Modi dei Nobili Oscuri"] = {
224130,
},
["Cosmetic Watering"] = {
224131,
},
["Bracciali Runici Contorti"] = {
224132,
},
["Aura Ferina"] = {
224134,
224581,
224587,
224597,
224628,
224636,
},
["Nebbie Fluenti"] = {
224141,
224142,
},
["Caccia Rapida"] = {
224143,
},
["Arcanum del Pozzo Oscuro"] = {
224146,
224147,
},
["Stratagemma di Jacin"] = {
224148,
224149,
},
["Giuramento del Traditore"] = {
224150,
224151,
},
["Instantly Despawn Personal Phase - Frost Mage"] = {
224152,
},
["Sblocco Manafiera Curiosa"] = {
224163,
225698,
},
["Muscoli di Ettin"] = {
224164,
224165,
224167,
},
["Ping Palanquin"] = {
224168,
},
["Infusione del Mastro Cacciatore"] = {
224169,
224170,
224172,
224173,
},
["Instantly Despawn Personal Phase - Holy Paladin"] = {
224180,
},
["Frantumazione Stellare"] = {
224181,
224194,
},
["Launch Quest - A Forgotten Enemy"] = {
224183,
224220,
},
["Launch Quest - Eyes of the Dragon"] = {
224184,
224221,
},
["Coldarra Questgiver Backup"] = {
224185,
},
["Maestria della Linea di Faglia"] = {
224189,
224565,
},
["Soppressione Comparsa Spedizione Truppa"] = {
224190,
},
["Eredità di Crinocorvo"] = {
224191,
},
["Falena"] = {
224192,
},
["Serpe delle Nubi"] = {
224195,
},
["Medusa"] = {
224198,
299587,
299613,
1272858,
1302962,
},
["Frantumazione di Faglia"] = {
224199,
},
["Micio di Mana"] = {
224202,
261366,
261367,
261368,
261369,
},
["Spirito del Metasogno"] = {
224203,
224207,
},
["Pesce"] = {
224208,
},
["Benedizione dell'Incenerimento"] = {
224210,
},
["Launch Quest - Harnessing the Holy Fire"] = {
224212,
},
["Launch Quest - Unleashing Judgement"] = {
224213,
},
["Launch Quest - The Nexus Vault"] = {
224215,
224224,
},
["Launch Quest - Harnessing the Arcane"] = {
224222,
},
["Launch Quest - Arcane Unleashed"] = {
224223,
},
["Benedizione della Montagna"] = {
224226,
},
["Benedizione della Rapidità"] = {
224228,
},
["Scelta del Destino"] = {
224229,
},
["Talfurion Cast"] = {
224231,
},
["Destino Ingrato"] = {
224234,
},
["Vineyard Minigame Tracking Aura"] = {
224237,
},
["Remove Stack of Vineyard Minigame Tracking Aura"] = {
224238,
},
["7.0 Order Campaign - Dalaran Aura"] = {
224240,
},
["Fratture d'Ombra"] = {
224241,
},
["Return to the Fel Hammer: Asha Ravensong 02 - Summon"] = {
224244,
},
["Individuazione Nemico A"] = {
224245,
},
["Pozzo Arcano"] = {
224246,
},
["Evocazione: Danica la Rivendicatrice"] = {
224250,
},
["Individuazione Nemico B"] = {
224251,
},
["Individuazione Nemico C"] = {
224252,
},
["Return to the Fel Hammer: Quest Accept 01"] = {
224255,
},
["Attivazione Golem"] = {
224256,
439064,
},
["Puckshot"] = {
224265,
},
["Cura Lenta"] = {
224267,
},
["Seme del Vuoto"] = {
224268,
224269,
276297,
},
["Celestiale"] = {
224270,
224271,
224272,
},
["Teletrasporto: Crogiolo Lunare"] = {
224273,
231740,
},
["Kill Credit: Meet Khadgar in Karazhan"] = {
224275,
},
["Demoni dell'Ombra"] = {
224277,
},
["Cosmetic Dissolve - Farthing"] = {
224283,
},
["Return to the Chamber of Shadows: Valeera Sanguinar 02 - Summon"] = {
224286,
},
["Return to the Chamber of Shadows: Quest Accept 01"] = {
224288,
},
["Abandon Quest - Priest - Light and Void"] = {
224295,
},
["Energia della Notte"] = {
224299,
224303,
},
["Owen Test"] = {
224300,
},
["Push Item - Pestilential Hide of Nythendra"] = {
224308,
233902,
},
["Totem Incompiuto"] = {
224309,
228494,
},
["Percorso Trasporto"] = {
224318,
308187,
323773,
},
["Colpo di Scudo!"] = {
224324,
},
["Cosmetic Arc Well Look"] = {
224325,
},
["Evocazione: Accolito"] = {
224338,
},
["Evocazione: Sacerdote Incappucciato"] = {
224339,
},
["Solennità"] = {
224346,
224347,
},
["Potenziamento Guardia del Vespro"] = {
224348,
},
["Quest Abandon"] = {
224352,
},
["Minion Butler Ability Callout 02"] = {
224355,
},
["Cancel Nights"] = {
224357,
},
["Raggio di Cronos"] = {
224359,
224366,
224383,
},
["Metamorfosi Incredibilmente Instabile"] = {
224362,
},
["Preload PvE Appearance Personal Phase"] = {
224367,
},
["Instantly Despawn PvE Appearance Personal Phase"] = {
224368,
},
["Scheggia d'Anima"] = {
224369,
224370,
224372,
334432,
},
["Dardo Luminoso"] = {
224378,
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
["Maniac Minion Ability Callout 01"] = {
224386,
},
["Assalto Stellare"] = {
224387,
225374,
},
["Aura del Calore Scintillante"] = {
224388,
224389,
},
["Bomba ad Arco"] = {
224390,
224394,
},
["Aspetto di Ulthalesh"] = {
224395,
224396,
224405,
224651,
224652,
224653,
228646,
},
["Elekk di Pezza Souvenir"] = {
224397,
},
["Scelta Elekk"] = {
224398,
},
["Conversation: TEST"] = {
224400,
},
["Raptor di Pezza Souvenir"] = {
224401,
},
["Scelta Raptor"] = {
224402,
},
["Scriba di Corte"] = {
224403,
},
["Buff Me - Warpwalking"] = {
224404,
},
["Zuppa di Spaghetti di Riso di Zampapiatta"] = {
224406,
},
["Formaggio Grigliato e Zuppa dell'Arcavia"] = {
224407,
},
["Bastoncini di Pesce"] = {
224408,
},
["Muschio di Prato al Mais"] = {
224409,
},
["Toast con Lievito di Vino e Pasta Speziata"] = {
224410,
},
["Frittella di Formaggio"] = {
224411,
},
["Pasto del Gigantosauro"] = {
224412,
},
["Buff Me -  Leyline Mastery 01"] = {
224414,
},
["Buff Me -  Leyline Mastery 02"] = {
224415,
},
["Buff Me -  Leyline Mastery 03"] = {
224416,
},
["Buff Me -  Leyline Mastery 04"] = {
224417,
},
["Buff Me -  Leyline Mastery 05"] = {
224418,
},
["Buff Me -  Leyline Mastery 06"] = {
224419,
},
["Buff Me -  Leyline Mastery 07"] = {
224420,
},
["Buff Me -  Leyline Mastery 08"] = {
224421,
},
["Soppressione Rune Vantus"] = {
224422,
},
["Antica Ascia"] = {
224426,
224427,
},
["Antica Lama"] = {
224428,
},
["Arcascarica"] = {
224436,
},
["Cosmetic Use Standing Loop"] = {
224439,
},
["Cambio Fazione"] = {
224443,
},
["Sanguisuga"] = {
224447,
},
["Energy Aura"] = {
224470,
},
["Energy Aura state 02"] = {
224472,
},
["Ferite Inverse"] = {
224488,
},
["Birra d'Annata della Pietrafuoco"] = {
224489,
},
["Detonazione Contorta"] = {
224515,
},
["Teletrasporto: da Lago Lungoinverno"] = {
224517,
},
["Attacco di Lame"] = {
224518,
},
["Teleport - AFK"] = {
224520,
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
365908,
365911,
365916,
},
["Ping Iron Defenders"] = {
224545,
},
["Conversazione Worgen"] = {
224546,
},
["Fame di Zevrim"] = {
224550,
},
["Pozza Gelida"] = {
224558,
224559,
1259488,
},
["Marchio Celestiale"] = {
224560,
224561,
},
["Potenziamento Dragone di Mana"] = {
224562,
},
["Soppressione di Massa"] = {
224568,
},
["Avviso Riscaldamento"] = {
224592,
},
["Vilslancio"] = {
224596,
224600,
1293021,
1293022,
1293023,
},
["Temporizzatore"] = {
224614,
319124,
319862,
332919,
333212,
355879,
356896,
356900,
358558,
},
["Warglaive L"] = {
224622,
224623,
},
["Schianto Divino"] = {
224632,
224638,
},
["Urto Sconvolgente"] = {
224646,
},
["Aggiornamento Titoli"] = {
224648,
},
["Nightborne Astrologer Views Planets"] = {
224655,
},
["Missile di Vilfuoco"] = {
224656,
384657,
},
["Veleno di Ragnetto Maligno"] = {
224662,
224663,
},
["Teletrasporto: Falanaar"] = {
224669,
},
["Teletrasporto: Mezzaluna Crescente"] = {
224670,
228971,
},
["Assalto di Martello"] = {
224673,
},
["Teletrasporto: Vigne del Crepuscolo"] = {
224674,
},
["Ping Ranzana"] = {
224676,
},
["Energia Vile Condensata"] = {
224679,
},
["Cosmetic - Stun (Permanent - Head Swirl Only, Attached to Top of Head)"] = {
224686,
},
["Scarica Blu"] = {
224690,
},
["Scarica Verde"] = {
224691,
},
["Squarcio Guizzante"] = {
224698,
},
["Fontana di Lava"] = {
224702,
},
["Giudizio Sommario"] = {
224704,
},
["Lancio Rifiuti"] = {
224707,
224708,
224709,
},
["Scarica della Fontana di Lava"] = {
224710,
},
["Dummy Ailen Ping"] = {
224714,
},
["Rogo di Libri"] = {
224716,
},
["Falce Roteante"] = {
224718,
},
["Carnefice Fantasma"] = {
224725,
224727,
224728,
},
["Risucchio del Tempo"] = {
224731,
},
["Carica di Cavalleria"] = {
224732,
},
["Lame di Vilfiamma"] = {
224734,
},
["Assalto Riverberante"] = {
224738,
244321,
248475,
254926,
257997,
343209,
},
["Incantamento: Vento"] = {
224739,
},
["Incantamento: Fiamme"] = {
224741,
},
["Bribe Arluin Credit/Mana Spend 2"] = {
224742,
},
["Analisi"] = {
224743,
261376,
261377,
273257,
329904,
370874,
398015,
438802,
},
["Libri Mastri Viventi"] = {
224745,
224746,
},
["Taglio Ossa"] = {
224751,
224752,
},
["Mare"] = {
224753,
},
["Guardia del Primo Arcanista"] = {
224772,
},
["Richiamo dell'Esecutore"] = {
224776,
224778,
224779,
},
["Ping Skeleton"] = {
224780,
},
["+15 Competenza in Pesca"] = {
224781,
},
["Tiro Oscuro"] = {
224782,
},
["Kalecgos Leaving"] = {
224784,
},
["Daglop Riding Visual"] = {
224785,
},
["Treant dell'Incubo"] = {
224786,
},
["Aura: Interrogated Cooldown"] = {
224789,
},
["Libram della Verità"] = {
224791,
},
["Luminosità Arcana"] = {
224792,
},
["Stasi del Cuore della Luce"] = {
224793,
224802,
},
["Scia di Poltiglia"] = {
224794,
224798,
224799,
320305,
344001,
363080,
363084,
363194,
364004,
399692,
412424,
412425,
441855,
441856,
446252,
446253,
474153,
474154,
474155,
1217746,
},
["Assalto Astrale"] = {
224795,
},
["Celestial Calf Passive"] = {
224796,
},
["Celestial Calf Periodic"] = {
224797,
},
["Soffio Astrale"] = {
224801,
374361,
387401,
454361,
},
["Celestial Calf Visual"] = {
224808,
},
["Per l'Orda!"] = {
224811,
251500,
261586,
264299,
289061,
425747,
472305,
},
["Cosmetic Nightborne Reading Book"] = {
224814,
},
["Urto Infuriato"] = {
224817,
},
["Catena del Pozzo"] = {
224820,
},
["Scarica di Morbo"] = {
224823,
1254552,
},
["Campo di Contenimento"] = {
224825,
224829,
332452,
347254,
366171,
366173,
366179,
373780,
373781,
373783,
373968,
},
["Evocazione: Terra"] = {
224826,
},
["Buff Me - Ward of the First Arcanist"] = {
224828,
},
["Rituale dell'Esecutore"] = {
224834,
224835,
224844,
},
["Portale: Sale dei Guardiani"] = {
224836,
},
["Cinturone di Protoscaglie Originale"] = {
224837,
224852,
},
["Globo di Mana"] = {
224840,
},
["Grazia del Mare"] = {
224841,
},
["Illidari Stand Summoned Demon Hunters: Teleport Visual"] = {
224843,
},
["Prigione Fatua"] = {
224851,
224853,
224855,
224872,
224884,
224887,
224892,
},
["Trasformazione Raptor Elementale"] = {
224854,
428470,
},
["Shadowy Ghost Visual State, Blue"] = {
224864,
264067,
283907,
294848,
},
["Teletrasporto: Dalaran - Isole Disperse"] = {
224869,
},
["Esame Corpo"] = {
224870,
224876,
224883,
333473,
333474,
333475,
},
["Portale: Dalaran - Isole Disperse"] = {
224871,
224873,
},
["Radiosità della Luce"] = {
224874,
251640,
251643,
251644,
252712,
252717,
},
["Credit - Essence of the Executioner"] = {
224875,
},
["Teletrasporto: Un'Goro"] = {
224877,
},
["Teletrasporto: Colli Bradi"] = {
224880,
},
["Acume Travolgente"] = {
224882,
},
["Canalizzazione Missile Arcano"] = {
224885,
},
["Vigore di Trol'kalar"] = {
224886,
},
["Fendente di Trol'kalar"] = {
224888,
},
["Teletrasporto: da Un'Goro"] = {
224889,
225589,
},
["Frantumazione Vilprigione"] = {
224890,
},
["Teletrasporto: da Picco del Tuono"] = {
224891,
},
["Teletrasporto: da Metasogno di Smeraldo"] = {
224893,
},
["Teletrasporto: da Colli Bradi"] = {
224894,
},
["Azgalor Intro Yell"] = {
224899,
},
["Azgalor Lands Conversation"] = {
224906,
},
["Sciame di Vilmeteore"] = {
224908,
224912,
224913,
},
["Azgalor Combat Conversation"] = {
224909,
},
["Azgalor 25% Conversation"] = {
224910,
},
["Azgalor Death Conversation"] = {
224911,
},
["Coda per Città Fortificata"] = {
224915,
},
["Coda per Santuario Arcano"] = {
224916,
},
["Coda per Mastio dell'Imperatore"] = {
224917,
},
["Coda per Officina delle Scorie"] = {
224918,
},
["Coda per Forgia Nera"] = {
224919,
},
["Coda per Dominio di Ferro"] = {
224920,
},
["Coda per Crogiolo di Manonera"] = {
224921,
},
["Coda per Breccia Infernale"] = {
224922,
},
["Coda per Sale del Sangue"] = {
224923,
},
["Coda per Bastione delle Ombre"] = {
224924,
},
["Coda per Torrione del Distruttore"] = {
224925,
},
["Coda per Portale Nero"] = {
224926,
},
["Evocazione: Sciamano del Circolo della Terra"] = {
224927,
},
["Evocazione: Cacciatori di Teste Lanciascura"] = {
224928,
},
["Il'gynoth Knockback Trigger"] = {
224929,
},
["Il'gynoth Knockback"] = {
224930,
},
["Evocazione: Illidan"] = {
224931,
224932,
226792,
},
["Utilizzo Mantocorallino"] = {
224935,
},
["Cristallo Energetico Corrotto"] = {
224936,
},
["Incubo del Terrore"] = {
224937,
},
["Incubo Peggiore"] = {
224938,
},
["Incubo Incarnato"] = {
224939,
},
["CHANGE FINAL WORLD TAB LOC TO 1220 Teleport from Ravencrest's Legacy"] = {
224940,
},
["Alle Porte della Morte"] = {
224941,
},
["Volontà della Legione"] = {
224944,
},
["Move to Sylvanas Conversation"] = {
224946,
},
["Thrall Crystal Hint Conversation"] = {
224950,
},
["Evocazione: Guerrieri di Picco del Tuono"] = {
224952,
},
["Evocazione: Guardaboschi Oscure"] = {
224954,
},
["Abisso Infinito"] = {
224974,
224975,
224976,
224978,
},
["Lame"] = {
224980,
225197,
289465,
},
["Vilbagliore"] = {
224982,
224984,
239201,
248486,
248542,
},
["Eco di Falanaar"] = {
224986,
224987,
224989,
},
["Proiezione Fal'dorei Futuro"] = {
224992,
},
["Coda per Scenario dell'Arcavia"] = {
224994,
},
["Soppressione Oscura"] = {
224995,
},
["Potenziamento di Iridi"] = {
224999,
},
["Lancio Ragno"] = {
225000,
},
["Ragno"] = {
225002,
225007,
225008,
225009,
225010,
225011,
225012,
225013,
225014,
225251,
265780,
},
["Sottocoperta"] = {
225004,
},
["Aluneth is Hostile Aura"] = {
225015,
},
["Ragni!"] = {
225017,
329177,
},
["Energia Ardente"] = {
225019,
},
["Cristalli Vincolanti di Aegwynn"] = {
225020,
225027,
225028,
225030,
},
["Vedere Ciò che si Vuole"] = {
225021,
},
["Folgorazione Insetti"] = {
225022,
225024,
},
["Piazzamento Pergamena Antica di Meitre"] = {
225023,
225025,
225026,
},
["Evocazione: Verstok"] = {
225029,
},
["Carapace Vivente"] = {
225033,
},
["Evocazione Continua: Iadreth"] = {
225034,
},
["Aegisjalmur, Antibracci dell'Ammirazione"] = {
225036,
225056,
},
["Contaminazione dell'Incubo"] = {
225048,
},
["Sensi Concentrati"] = {
225049,
225051,
},
["Illidan Test Spell 01"] = {
225053,
225054,
},
["Treesploshun"] = {
225058,
},
["Armatura Accresciuta"] = {
225059,
225060,
},
["Campione: Marin Granstrippo"] = {
225061,
},
["Treestorm 1"] = {
225063,
},
["Treestorm 2"] = {
225064,
},
["Treestorm 3"] = {
225065,
},
["Apply Treestorm Auras"] = {
225066,
},
["Veleno Corrompente"] = {
225067,
},
["Infusione d'Essenza Vitale"] = {
225068,
},
["Krosus 75% Conversation"] = {
225069,
},
["Krosus 50% Conversation"] = {
225070,
},
["Krosus 25% Conversation"] = {
225071,
},
["Warm Up For Prot Warrior Acquisition Scenario"] = {
225072,
},
["Radici Predatorie"] = {
225073,
},
["Blocco Interfaccia"] = {
225074,
},
["Vuoto Mentale"] = {
225076,
307873,
319507,
337707,
373445,
},
["Campione: Ammiraglio di Flotta Tethys"] = {
225077,
},
["Pioggia Sudicia"] = {
225079,
225081,
},
["Warm Up For Arms Warrior Acquisition Scenario"] = {
225086,
},
["Campione: Ser Corvolesto"] = {
225088,
},
["Aura: Hodir Move Up 1"] = {
225090,
},
["Abbraccio degli Aspetti"] = {
225092,
},
["Portale: Uscita da Ulduar"] = {
225097,
},
["Horde Aggro Area Trigger Large"] = {
225098,
},
["Alliance  Aggro Area Trigger Large"] = {
225099,
},
["Stazione di Ricarica"] = {
225100,
},
["Vilteletrasporto"] = {
225103,
},
["Rilascio Arcano"] = {
225105,
225583,
},
["Krosus Death Conversation"] = {
225106,
},
["Stage 5 Chasm Conversation"] = {
225109,
},
["Tyrande Conversation"] = {
225111,
},
["Balzo Celeste: Val'sharah"] = {
225114,
225115,
},
["_JKL - SQL Reference"] = {
225121,
},
["Onda d'Urto Cristallina"] = {
225123,
225716,
1224414,
1226823,
1233411,
1233416,
1243721,
1279371,
},
["Torta Deliziosa!"] = {
225126,
225723,
231290,
},
["Spazzata Arcana"] = {
225127,
225721,
385343,
1239766,
1292515,
},
["Tranquillità del Pozzo Oscuro"] = {
225128,
225724,
225725,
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
409311,
410089,
},
["Costrutto Infernale"] = {
225140,
},
["Rabbia Vilfrenetica"] = {
225141,
225777,
},
["Patto Nefasto"] = {
225142,
225774,
},
["Enter Broken Shore Horde"] = {
225143,
},
["Ingresso Riva Dispersa"] = {
225144,
},
["Vedere Ciò che Non si Vuole"] = {
225151,
},
["All In: Oculeth Teleport"] = {
225154,
},
["Trappola di Frizzo"] = {
225155,
281262,
},
["Quest Accept: All In"] = {
225159,
},
["Balzo Celeste: Azsuna"] = {
225162,
225163,
},
["Evocazione: Cani di Fuoco"] = {
225164,
225165,
225174,
225175,
},
["Eruzione di Vilfiamma"] = {
225166,
225169,
225171,
},
["Imp-patto"] = {
225167,
},
["Evocazione: Signore del Fuoco"] = {
225172,
225178,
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
["Growing Egg Sac Cosmetic"] = {
225204,
225259,
},
["Teletrasporto: Acherus"] = {
225206,
},
["Assalto Incrollabile"] = {
225207,
225208,
},
["Abandon Quest - Grommash Pre-Launch"] = {
225209,
},
["Immunity - Arcane"] = {
225210,
},
["Vehicle Boot Spell - Cancel Immunity"] = {
225211,
},
["Trigger Shadefruit Visual"] = {
225213,
},
["Trigger Purified Water Visual"] = {
225216,
},
["Trigger Night Lily Visual"] = {
225217,
},
["Tiro Multiplo Oscuro"] = {
225218,
},
["Balzo Celeste: Stromheim"] = {
225219,
225220,
},
["Razzi!"] = {
225228,
225229,
277458,
457432,
460864,
},
["Balzo Celeste: Suramar"] = {
225232,
225233,
},
["Finale Conversation"] = {
225234,
225236,
225242,
},
["Fiamme!"] = {
225235,
225237,
},
["Wave 1 Dead Conversation"] = {
225239,
},
["Fendente Turbo"] = {
225240,
225241,
},
["Controllo Lusinga di Arluin"] = {
225244,
225245,
},
["Attivazione Nodi della Linea di Faglia Vicini"] = {
225246,
},
["Controllo Nutrimento Theryn"] = {
225248,
},
["Esplosione Libera di Aluneth"] = {
225253,
},
["AI Cast Mana Spend"] = {
225257,
},
["Evocazione: Ragnetto Velenoso"] = {
225260,
225261,
225262,
},
["Terrore Persistente"] = {
225263,
257030,
265882,
1251813,
},
["AI Cast Mana Spend 2"] = {
225264,
},
["AI Cast Feed Theryn"] = {
225265,
},
["Laboratorio Segreto di Putricidio"] = {
225276,
225295,
},
["Morso Fiammeggiante"] = {
225286,
294929,
294961,
},
["Canto della Fiamma"] = {
225290,
1228226,
},
["Voluntary Vehicle Exit Spell - Cancel Immunity"] = {
225293,
},
["Respiro Marcio"] = {
225296,
},
["Cancel Aura: Collecting Energy"] = {
225299,
},
["Warlock Tomb Scene"] = {
225301,
},
["Tomb of Sargeras: Fell Off Teleport Back"] = {
225303,
},
["Scrittura"] = {
225305,
},
["Squarcio Profondo"] = {
225309,
225310,
225312,
},
["Cosmetic - Chaos Portal"] = {
225314,
},
["Teach Eagle Taxi Nodes"] = {
225315,
},
["Dardi del Caos Casuali"] = {
225318,
},
["Ira del Draco"] = {
225324,
225325,
225329,
},
["Scaly Caught"] = {
225326,
},
["Scaly Hit By Fish"] = {
225327,
},
["Conforto nella Luce"] = {
225328,
},
["Maintain Summon: Thalyssra Guardian 01"] = {
225331,
},
["Summon Thalyssra Guardian 01"] = {
225332,
},
["Summon Arluin Guardian 01"] = {
225333,
},
["Maintain Summon: Arluin Guardian 01"] = {
225334,
},
["Portale: Distorsione Fatua"] = {
225335,
228648,
},
["Illidan Grantempesta"] = {
225336,
},
["Arluin 01 Area Trigger"] = {
225337,
},
["Thalyssra 01 Area Trigger"] = {
225338,
},
["Safety in the Shadows"] = {
225339,
},
["Occhi Ciechi"] = {
225342,
},
["Cadavere Prosciugato"] = {
225345,
},
["Book Aura 1"] = {
225351,
},
["Book Aura 2"] = {
225352,
225353,
},
["Max Moon Guard Rep"] = {
225354,
},
["Ruggito Minaccioso"] = {
225358,
263789,
},
["Aura dell'Eco"] = {
225359,
225360,
225361,
},
["Energy Tracker Initial Bird Transform"] = {
225364,
},
["Cannot Daze"] = {
225367,
},
["Barrier Aura 1"] = {
225369,
},
["Barrier Aura 2"] = {
225370,
225371,
},
["Energy Tracker Bird Transform"] = {
225375,
},
["Stage 02: Guardians Run to Door"] = {
225377,
225378,
},
["Sputo di Sangue"] = {
225379,
225380,
225381,
225382,
225383,
225384,
225385,
473071,
473076,
1254023,
},
["Bird Transform Cast"] = {
225386,
},
["Energy Tracker Spider Transform"] = {
225387,
},
["Luce Vilverde"] = {
225392,
},
["Skyjumping - Vehicle State Done - JMC"] = {
225394,
},
["Piazzamento..."] = {
225402,
449461,
1283828,
},
["Ping Blink Victim"] = {
225403,
},
["Fusione Cibo"] = {
225405,
225406,
},
["Ululato Luttuoso"] = {
225407,
},
["Raffica Indebolente"] = {
225410,
},
["Aspirazione di Massa"] = {
225412,
},
["Maledizione dei Crepuscolari"] = {
225414,
225415,
},
["Prosciugamento dei Vivi"] = {
225420,
},
["Voto di Delas"] = {
225421,
},
["Peluche Magico"] = {
225422,
},
["Alzati, Paladino"] = {
225423,
225426,
},
["Ritrovamento Bersaglio Frenetico"] = {
225424,
},
["Frenesia Famelica"] = {
225425,
225509,
225511,
},
["Portale Cittadino: Shala'nir"] = {
225428,
},
["Self-Stun + Visual"] = {
225431,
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
["Violent Winds Cosmetic"] = {
225437,
225438,
225439,
225441,
},
["Portale Cittadino: Lian'tril"] = {
225440,
},
["Estrazione Sangue di Sargeras"] = {
225443,
},
["Marcia del Gran Signore"] = {
225455,
},
["Squarcio Selvaggio"] = {
225466,
255931,
388301,
},
["Time Echo Wait State - Arcanetic Ring"] = {
225471,
},
["Tutto a Fuoco!"] = {
225479,
},
["Pergamena Magica"] = {
225480,
},
["Squarcio Grave"] = {
225484,
427635,
446779,
},
["Target Exclusion Aura"] = {
225486,
},
["Libro Magico"] = {
225491,
},
["Launch Temple of Elune Scenario"] = {
225492,
},
["Llorian Sbloccato"] = {
225493,
227086,
},
["Time Echo Wait State - Delphuric Beams"] = {
225494,
},
["Artifact Lootable"] = {
225496,
},
["Infusione Corrotta"] = {
225497,
225503,
},
["Can Cast Bad Ritual"] = {
225498,
},
["Conversation - Warrior Havi Intro"] = {
225499,
},
["Cancel Wounds All Around"] = {
225504,
},
["Dono degli Elementi"] = {
225506,
},
["Time Echo Wait State - Permeliative Torment"] = {
225507,
},
["Time Echo Wait State - Epocheric Orb"] = {
225508,
},
["Tiro del Vigilante"] = {
225510,
},
["Carica Bomba Magica"] = {
225513,
},
["Glifo - Cerbiatto"] = {
225531,
},
["Glifo - Bocciolo Autunnale"] = {
225534,
233059,
},
["Metamorfosi di Sangue"] = {
225562,
},
["Evocazione: Inseguitore Furioso"] = {
225566,
},
["Distintivo d'Onore"] = {
225567,
},
["Teleportal Lens Transform SMALL"] = {
225569,
},
["Stalker Ping Hungerer"] = {
225570,
},
["Portale: Suramar 04"] = {
225571,
225582,
},
["Fallimento Evocazione Pecora"] = {
225572,
},
["Campione: Thassarian"] = {
225575,
},
["Cresta dei Venti Ridenti"] = {
225576,
},
["Campione: Nazgrim"] = {
225577,
},
["Abbeveramento al Pozzo Oscuro"] = {
225579,
},
["Campione: Koltira"] = {
225580,
},
["Storm Brew: Abandon"] = {
225581,
},
["Suramar Portal Prevention 04"] = {
225584,
},
["Evocazione: Acqua Ghiacciata"] = {
225586,
},
["Campione: Thoras Cacciatroll"] = {
225587,
},
["Priorità Bersaglio"] = {
225591,
1242343,
},
["Teletrasporto: Inseguitore dell'Orda"] = {
225594,
228798,
290400,
},
["Sedia Magica"] = {
225612,
},
["Writhing Egg Sac Ping"] = {
225618,
},
["Flag Credit: Aerodel"] = {
225625,
},
["Sostegno del Cavaliere della Morte"] = {
225626,
},
["Evocazione: Aerodel"] = {
225628,
},
["Piazzamento Generatore di Tempeste di Mana Effimere"] = {
225629,
},
["EMP Visual State"] = {
225630,
225631,
225632,
226022,
},
["Thal'kiel's Chatter - Skull Summon"] = {
225633,
225634,
225636,
225639,
225640,
225641,
},
["Parla con Allari"] = {
225648,
},
["Black Rook Rumble - Teleport Out Gate"] = {
225651,
},
["Recupero Bottino"] = {
225652,
},
["Minaccia-Tutti"] = {
225657,
},
["Minaccia-Gnomo"] = {
225658,
},
["Potere Eroe"] = {
225660,
},
["Cancel Finale Cutscene"] = {
225661,
},
["Stramby"] = {
225663,
1294165,
},
["Pelliccia Brillantinata"] = {
225664,
},
["Portale: Suramar 05"] = {
225665,
225667,
},
["Suramar Portal Prevention 05"] = {
225666,
},
["Zooooom!"] = {
225668,
},
["Qualità Migliorata"] = {
225669,
},
["Reverse Cast Roc Trigger (DEMON CREATOR)"] = {
225671,
},
["Portale: Suramar 06"] = {
225673,
225675,
},
["Suramar Portal Prevention 06"] = {
225674,
},
["Nutrimento Miserabile Nobile Oscuro"] = {
225677,
225690,
},
["Indicatore"] = {
225681,
278475,
345080,
423422,
423444,
423450,
423454,
},
["Promesse di N'ero"] = {
225683,
},
["Behold, A Weapon of the Ancients"] = {
225684,
},
["Nothing to See Here"] = {
225685,
},
["Druid Weapon Reaction"] = {
225686,
},
["Scelta Murloc"] = {
225687,
},
["Murloc di Pezza Souvenir"] = {
225688,
},
["Scythe Chat"] = {
225689,
},
["Campione: Gran Inquisitrice Biancachioma"] = {
225692,
},
["Claws of Ursoc Chat"] = {
225694,
225707,
},
["Fangs of Ashamane Chat"] = {
225695,
225709,
},
["Ovin Unlocked"] = {
225696,
},
["G'hanir Chat"] = {
225697,
225714,
},
["Campione: Ventremarcio"] = {
225701,
},
["Contenimento Demone"] = {
225702,
},
["Campione: Amal'thazad"] = {
225703,
},
["Respinta di Dargrul"] = {
225704,
},
["Campione: Darion Mograine"] = {
225705,
},
["Cosmetic - Imp Summon"] = {
225706,
},
["Evocazione: Asher"] = {
225708,
},
["Time Echo Wait State - Conflexive Burst"] = {
225711,
},
["Time Echo Wait State - Spanning Singularity"] = {
225712,
},
["Incanto del Fuoco"] = {
225726,
},
["Attivazione Gufo Guardiano"] = {
225728,
463466,
},
["Incanto del Gelo"] = {
225729,
},
["Elementale Incantato Arcano"] = {
225730,
},
["Bolla di Stramby"] = {
225740,
},
["Rimozione Bolla di Stramby"] = {
225741,
},
["Exit Portal Convo"] = {
225742,
},
["Portale della Legione di Niskara"] = {
225745,
},
["Sigillo dell'Ippopotamo"] = {
225749,
},
["Ansioso per la Battaglia"] = {
225750,
225751,
},
["Sigillo della Lepre"] = {
225752,
},
["Segno del Drago"] = {
225753,
},
["Portale della Morte di Dalaran"] = {
225754,
},
["Squirky Passive"] = {
225755,
},
["Squirky Find Target"] = {
225756,
},
["Squirky Targeted"] = {
225757,
},
["Ysera Visuals"] = {
225758,
},
["Safety Exit Teleport"] = {
225759,
226060,
},
["Ebonhorn Barrel Exit"] = {
225760,
},
["Birba"] = {
225761,
1304551,
1304552,
1304553,
1304554,
1304830,
},
["Meteora Fatua"] = {
225764,
},
["Ippogrifo Fagliapiuma"] = {
225765,
},
["Matrice di Difesa Sbloccata"] = {
225773,
225775,
},
["Dovere del Diavolo"] = {
225776,
},
["Worker Intro Ebonhorn Convo"] = {
225779,
},
["Scheggia Incantata"] = {
225780,
225781,
225784,
},
["Cosmetic Channel Visual"] = {
225783,
},
["Ally Attack 01"] = {
225785,
},
["Ally Attack 02"] = {
225786,
225789,
225791,
225793,
},
["Segno del Guerriero"] = {
225787,
},
["Ally Attack 03"] = {
225792,
},
["Foglie di Corna Nere"] = {
225794,
},
["Mojo Super Denso"] = {
225798,
},
["Distorsione Temporale Superiore"] = {
225800,
},
["Magia Sigillata"] = {
225801,
225802,
225803,
},
["Pilastri della Notte"] = {
225804,
225805,
225806,
225807,
},
["Rovesciamento Temporale"] = {
225809,
},
["Catalizzatore di Mana"] = {
225818,
},
["Creazione Ricettacolo di Mana"] = {
225819,
},
["Lavaggio Arcano"] = {
225820,
},
["Creazione Doccia Arcana"] = {
225821,
},
["Scintillante"] = {
225822,
227149,
227422,
240402,
245987,
},
["Piazzamento Globo di Luce"] = {
225824,
},
["Evocazione: Anomalia Astrale"] = {
225825,
},
["Disorientamento Cerbiatto"] = {
225827,
253715,
},
["Apertura Scatola di Polvere"] = {
225828,
},
["Evocazione: Infernale Colossale"] = {
225830,
},
["Colossal Infernal Dummy"] = {
225831,
},
["Fuoco Fatuo di Miranotte"] = {
225832,
225836,
},
["Sogno a Occhi Aperti"] = {
225835,
225838,
225839,
278513,
278958,
392221,
392223,
},
["Riflesso Scintillante"] = {
225840,
},
["Where Arthas killed his father"] = {
225841,
},
["Manastorm FX Tornado"] = {
225842,
},
["Manastorm FX Crackle"] = {
225844,
},
["Destino Prescelto"] = {
225845,
225846,
},
["Send Reset Event"] = {
225849,
},
["Illidan Crash to Ground"] = {
225850,
},
["Repulsione della Forza"] = {
225851,
},
["Rami Avvelenati"] = {
225856,
225858,
},
["Torrente d'Acqua"] = {
225859,
442095,
442098,
442100,
1272335,
1272336,
1280112,
1282742,
1291261,
},
["Push Active Ability to Bar"] = {
225860,
225862,
225863,
225864,
225865,
225866,
225867,
225868,
225869,
225870,
225872,
225873,
225874,
225875,
225876,
225877,
225878,
225879,
225880,
225881,
225882,
225883,
225884,
225885,
225886,
225887,
225888,
225889,
225890,
225891,
225892,
225893,
225894,
},
["Prospezione di Massa della Fagliaroccia"] = {
225902,
},
["Prospezione di Massa della Vilardesia"] = {
225904,
},
["Veleno d'Anima"] = {
225908,
225909,
},
["Perforazione Interna"] = {
225917,
},
["Arrival Event"] = {
225918,
},
["Teletrasporto: Altare di Kron"] = {
225920,
},
["Cosmetic - Chef's Hat visual for Hozen"] = {
225922,
},
["_JKL - Global Player Test"] = {
225924,
},
["Arru - Level 3"] = {
225930,
},
["Bristlemaul - Level 3"] = {
225931,
},
["Crawshuk the Hungry - Level 3"] = {
225932,
},
["Infusione Spirituale"] = {
225934,
},
["Sekhan - Level 3"] = {
225935,
},
["Slumber - Level 3"] = {
225936,
},
["Iris Cosmetic"] = {
225937,
},
["Majestic Elderhorn - Level 3"] = {
225941,
},
["Teletrasporto: Sogno di Smeraldo"] = {
225949,
},
["Cosmetic - Secret Weapon Channeling"] = {
225950,
},
["Cosmetic Spirit Font Look"] = {
225952,
},
["Essenza Assorbita"] = {
225953,
},
["Xavius Teleport to the Emerald Dream"] = {
225954,
},
["Tracking Quest - W2 - Dalaran - Talked to Khadgar"] = {
225957,
},
["Incantatore"] = {
225958,
1254931,
},
["Abandon - Clear Quest"] = {
225959,
226345,
232282,
},
["AI Cast - Vargoth's Retreat Magic Book"] = {
225961,
},
["Balzo Assetato di Sangue"] = {
225962,
225963,
},
["Arrived at Odyn's Forge"] = {
225964,
},
["Squirky Summon Bunny"] = {
225965,
},
["7.0 - Class Hall - All - Armaments - Hunter"] = {
225966,
},
["7.0 - Class Hall - All - Armaments - Death Knight"] = {
225967,
},
["7.0 - Class Hall - All - Armaments - Demon Hunter"] = {
225968,
},
["7.0 - Class Hall - All - Armaments - Druid"] = {
225969,
},
["7.0 - Class Hall - All - Armaments - Mage"] = {
225970,
},
["7.0 - Class Hall - All - Armaments - Monk"] = {
225971,
},
["7.0 - Class Hall - All - Armaments - Paladin"] = {
225972,
},
["7.0 - Class Hall - All - Armaments - Priest"] = {
225974,
},
["7.0 - Class Hall - All - Armaments - Rogue"] = {
225975,
},
["7.0 - Class Hall - All - Armaments - Shaman"] = {
225977,
},
["7.0 - Class Hall - All - Armaments - Warlock"] = {
225978,
},
["7.0 - Class Hall - All - Armaments - Warrior"] = {
225979,
},
["7.0 - Class Hall - All - Seal of Fate - Death Knight"] = {
225980,
},
["7.0 - Class Hall - All - Seal of Fate - Demon Hunter"] = {
225981,
},
["7.0 - Class Hall - All - Seal of Fate - Druid"] = {
225982,
},
["7.0 - Class Hall - All - Seal of Fate - Hunter"] = {
225983,
},
["7.0 - Class Hall - All - Seal of Fate - Mage"] = {
225984,
},
["7.0 - Class Hall - All - Seal of Fate - Monk"] = {
225985,
},
["7.0 - Class Hall - All - Seal of Fate - Paladin"] = {
225986,
},
["7.0 - Class Hall - All - Seal of Fate - Priest"] = {
225987,
},
["7.0 - Class Hall - All - Seal of Fate - Rogue"] = {
225988,
},
["7.0 - Class Hall - All - Seal of Fate - Shaman"] = {
225989,
},
["7.0 - Class Hall - All - Seal of Fate - Warlock"] = {
225990,
},
["7.0 - Class Hall - All - Seal of Fate - Warrior"] = {
225991,
},
["Exiting the Ingress"] = {
225993,
},
["Rimosso dal Circolo"] = {
225994,
},
["Celestial Calf Passive 2"] = {
225996,
},
["Evacuazione"] = {
226000,
250404,
278684,
278753,
279114,
279116,
290514,
290515,
319079,
319295,
319760,
433413,
434244,
434245,
1239742,
},
["Celestial Calf Passive 2 Removal"] = {
226001,
},
["Prova Energizzazione"] = {
226004,
},
["Cosmetic Ley Ward Visual"] = {
226007,
},
["Temple of the Jade Serpent Exit"] = {
226008,
},
["Elerethe Intro Convo"] = {
226009,
},
["Dreadbog - Level 3"] = {
226010,
},
["Darkshade - Level 3"] = {
226011,
},
["Seersei - Level 3"] = {
226012,
},
["Bahagar - Level 3"] = {
226013,
},
["Richiamo Arcano"] = {
226016,
},
["Trasformazione Iniziale Druido"] = {
226017,
},
["Scudo del Magus"] = {
226023,
226024,
},
["Forma di Druido"] = {
226025,
},
["Difesa Arcana"] = {
226033,
},
["Holy Fire Aura - Cosmetic"] = {
226035,
},
["Messaggio Infuriato"] = {
226040,
},
["Voice of Thunder - Abandon Teleport"] = {
226042,
},
["Voice of Thunder - Abandon"] = {
226043,
},
["Simmetria delle Shivarra"] = {
226045,
226318,
},
["Messaggio Felice"] = {
226047,
},
["Messaggio Pensieroso"] = {
226048,
},
["Hammer in the Deep - Abandon"] = {
226049,
},
["Hammer in the Deep - Abandon Teleport"] = {
226050,
},
["Burning Plate of the Worldbreaker check"] = {
226053,
},
["Teschio del Condannato"] = {
226054,
},
["Override Interact Radius - 15 Yards"] = {
226058,
},
["Wardens: Outro Conversation (Humanoid)"] = {
226059,
},
["Schianto Arcuato"] = {
226061,
226066,
},
["Aiuto agli Elementi"] = {
226064,
},
["Joel's Transport Port"] = {
226065,
},
["Chiamata Stridente"] = {
226070,
226079,
},
["Espulsione dal Boschetto"] = {
226074,
},
["Terreno in Ombra"] = {
226081,
},
["Allow Ground Slam Aura"] = {
226086,
},
["Elettroscossa XLC"] = {
226087,
},
["Piazzamento Carica di Nitronite - Orda"] = {
226090,
},
["Arluin Interact"] = {
226092,
},
["Piazzamento Carica di Nitronite - Alleanza"] = {
226094,
},
["Forgiatura Fiera"] = {
226095,
},
["Forgiatura Ippogrifo"] = {
226097,
},
["Armi Eroiche: Paladino"] = {
226101,
},
["Dardo della Notte"] = {
226102,
431303,
463455,
},
["Guanti di Scaglie Leggere"] = {
226105,
},
["Bracciali di Scaglie Leggere"] = {
226106,
},
["Cintura di Scaglie Leggere"] = {
226107,
},
["Giaco di Scaglie Leggere"] = {
226108,
},
["Stivali di Scaglie Leggere"] = {
226109,
},
["Stivaletti Sciamanici"] = {
226110,
},
["Pantaloni di Scaglie Leggere"] = {
226111,
},
["Usbergo Inanellato"] = {
226112,
},
["Stivali Inanellati"] = {
226113,
},
["Pettorale Corazzato di Scaglie Scricchiolanti"] = {
226114,
},
["Gambiere Inanellate Blu"] = {
226115,
},
["Bracciali Inanellati"] = {
226116,
},
["Gambiere Inanellate"] = {
226117,
},
["Guanti Lunghi Inanellati"] = {
226118,
},
["Cintura Inanellata"] = {
226119,
},
["Spalline di Scaglie di Folletto"] = {
226120,
},
["Paraspalle Inanellati"] = {
226121,
},
["Paramani dell'Elemento"] = {
226122,
},
["Guanti Lunghi di Scaglie Pesanti"] = {
226123,
},
["Bracciali di Scaglie Pesanti"] = {
226124,
},
["Calzoni di Scaglie di Folletto"] = {
226125,
},
["Pantaloni di Scaglie Pesanti"] = {
226126,
},
["Cinta di Scaglie di Folletto"] = {
226127,
},
["Maglia di Scaglie Pesanti"] = {
226128,
},
["Paraspalle di Scaglie Pesanti"] = {
226129,
},
["Giaco di Scaglie di Folletto"] = {
226130,
},
["Guanti di Scaglie di Folletto"] = {
226131,
},
["Cintura di Scaglie Pesanti"] = {
226132,
},
["Nastri di Scaglie di Folletto"] = {
226133,
},
["Stivali di Scaglie Pesanti"] = {
226134,
},
["Cappuccio di Scaglie Pesanti"] = {
226135,
},
["Cerchietto di Scaglie di Folletto"] = {
226136,
},
["Stivali di Scaglie di Folletto"] = {
226137,
},
["Give Demon Stone to Player"] = {
226138,
},
["Riforgiatura Famiglio"] = {
226140,
},
["Conversation: Train Troop A"] = {
226143,
},
["Copertura Infusione delle Pietre di Faglia"] = {
226147,
},
["Elettroscossa XLH"] = {
226148,
},
["Elettroscossa XLR"] = {
226149,
},
["Elettroscossa XLA"] = {
226151,
},
["Ley Infusion Ping"] = {
226152,
},
["Boost 2.0 [Hunter|Beast] - Pacify Pet"] = {
226154,
},
["Boost 2.0 [InfantrySpecial] - Force Exit Combat"] = {
226155,
},
["Marchio dello Spirito Lunare"] = {
226156,
226157,
226158,
},
["Riparazione Massima"] = {
226159,
229877,
},
["Arrive in Meredil"] = {
226160,
226161,
},
["The Missing Vessel: Abandon"] = {
226162,
},
["Copertura Infusione Spirituale"] = {
226163,
},
["Spiritual Infusion Ping"] = {
226164,
},
["Missili Totali"] = {
226166,
226167,
226168,
},
["Omegaplugg Spawn"] = {
226171,
},
["Kill Credit: Lord Maxwell Tyrosus"] = {
226173,
},
["Fiala di Viscidume Verde"] = {
226175,
},
["Forceitem Owlcat Feather"] = {
226176,
},
["Torrente Scatenato"] = {
226177,
226181,
226195,
226196,
},
["Roll Trigger"] = {
226179,
226418,
},
["Xavius Energize Phase 1"] = {
226184,
},
["Xavius Energize Phase 3"] = {
226185,
},
["Cosmetic Naga Weapon Rack Form"] = {
226188,
},
["Arcway Scenario Finale: Enter Shal'Aran"] = {
226189,
},
["7.0 Paladin Order Hall Cosmetic - See World Quest Nuke Templar"] = {
226190,
},
["Xavius Energize Start"] = {
226192,
},
["Xavius Energize Phase 2"] = {
226193,
},
["Fossa Fremente"] = {
226194,
},
["Evocazione: Testa di Khadgar"] = {
226201,
226202,
},
["Cosmetic - Large Arcane Explosion"] = {
226204,
},
["Miasma Oscuro"] = {
226207,
335699,
335711,
337180,
1246231,
},
["Combat Ally - Cancel"] = {
226208,
},
["Overrun Cancel Aura"] = {
226213,
},
["Manifestazione"] = {
226218,
243010,
261783,
284986,
285246,
286529,
288688,
323871,
355701,
355845,
355906,
429043,
450875,
1257647,
1259816,
1264221,
1286140,
1286141,
1286219,
1286642,
},
["Forceitem First Book"] = {
226223,
},
["Forceitem Reward Book"] = {
226224,
},
["Risonanza Instabile"] = {
226229,
293653,
293665,
1228446,
1228453,
},
["Speranza Sbiadita"] = {
226231,
},
["Codice della Mente Tranquilla"] = {
226234,
226241,
226248,
227239,
227240,
},
["Respinta di Stefan Barbagelo"] = {
226235,
},
["Rovina!!!"] = {
226243,
},
["Vuoto Indebolente"] = {
226246,
},
["Knock Stefan Frostbeard Back"] = {
226247,
},
["Corno Celeste"] = {
226252,
226255,
226260,
226268,
},
["Cancel Snowfeather Aura"] = {
226253,
},
["Tracking Quest - W2 - Dalaran - Talked to Brann"] = {
226254,
},
["Suramar Portal Column Effect (Boathouse)"] = {
226261,
},
["Xe'ra Skybox"] = {
226265,
},
["Messaggio Finale: Raggio Sacro"] = {
226266,
},
["Rimuovicaos Massiccio"] = {
226267,
226270,
},
["Codice del Comando: Catene"] = {
226272,
},
["Rilascio Manafiera Vilvincolata"] = {
226280,
226289,
},
["AI Cast - Fel Portal"] = {
226282,
},
["1,000,000 Siege Damage"] = {
226283,
},
["Ascensione Demoniaca"] = {
226285,
226362,
226383,
},
["Teletrasporto dell'Orda"] = {
226286,
},
["7.0 Demon Hunter Order Hall Cosmetic - See World Quest Nuke Core"] = {
226288,
},
["Appunti sulla Ricerca Perduta"] = {
226297,
},
["Puntoluce della Banshee"] = {
226299,
},
["Amica Manafiera"] = {
226306,
},
["Corruzione della Fagliaroccia"] = {
226307,
},
["Pet Stag"] = {
226308,
},
["Modulo Potenziato"] = {
226310,
226461,
},
["Forma dello Spirito dell'Aquila"] = {
226319,
},
["Fiamma dell'Anima della Fortificazione"] = {
226322,
226323,
},
["Fiamma dell'Anima dell'Alacrità"] = {
226325,
226333,
},
["Fiamma dell'Anima della Consapevolezza"] = {
226326,
226334,
},
["Fiamma dell'Anima del Rinvigorimento"] = {
226327,
226335,
},
["Fiamma dell'Anima del Castigo"] = {
226329,
226336,
},
["Demon Hunter Buff 6"] = {
226330,
},
["Demon Hunter Implementation 6"] = {
226337,
},
["Demon Hunter Implementation 7"] = {
226338,
},
["Demon Hunter Buff 7"] = {
226341,
},
["Ricognizione delle Isole Disperse"] = {
226342,
228311,
233367,
233368,
329288,
},
["Cosmetic Nightborne Goober Visual"] = {
226343,
},
["Frantumazione Pietra"] = {
226347,
394795,
},
["Dusty Boot Credit"] = {
226348,
},
["Morte del Cervo"] = {
226356,
},
["Escape the Menagerie Credit"] = {
226358,
},
["7.0 Paladin Order Hall Cosmetic - See World Quest Nuke - Shipment State"] = {
226360,
},
["Tracking Quest - W2 - Dalaran - Jaina Leaves"] = {
226363,
},
["Glaiving"] = {
226365,
},
["Lame Vilintagliate"] = {
226367,
226454,
},
["Possesso delle Lacrime di Elune"] = {
226373,
},
["Nella Grande Oscurità"] = {
226374,
226375,
},
["Pet Mechanical"] = {
226391,
},
["Pet Hydra"] = {
226395,
},
["Pet Rylak"] = {
226397,
},
["Pet Riverbeast"] = {
226398,
},
["Pet Direhorn"] = {
226399,
},
["Pet Clefthoof"] = {
226400,
},
["Dalaran Scene Skybox - Legion"] = {
226402,
},
["Dalaran Scene Skybox - Clear"] = {
226403,
},
["Spazzata di Braci"] = {
226406,
315740,
},
["Maledizione della Notte"] = {
226407,
},
["Fuoco della Notte"] = {
226408,
231436,
357451,
357454,
422535,
422536,
},
["Cancel Priest Breadcrumb"] = {
226410,
226413,
},
["Evocazione: Vittima"] = {
226411,
},
["Ebonhorn Vault Door Convo"] = {
226416,
},
["Portale di Fuocogelo Innescato"] = {
226417,
},
["Treasure Chest Loc Detection"] = {
226419,
},
["Suolo Fuso"] = {
226425,
226426,
226427,
289513,
289514,
358464,
358465,
369117,
369118,
},
["Malevolenza del Fuoco Fatuo Corrotta"] = {
226446,
},
["AI Cast - Nightmare Crystal"] = {
226449,
},
["Imbrigliamento"] = {
226450,
373493,
},
["Cosmetic Nightborne Goober Visual (Closed)"] = {
226453,
},
["Iscrizione di Faglia"] = {
226455,
},
["AI Cast - Inferno Water"] = {
226456,
},
["Folgoratore Arcano"] = {
226458,
226460,
},
["Acqua Infernale"] = {
226469,
226478,
},
["Icore Sanguigno"] = {
226489,
226510,
226512,
340299,
340324,
342073,
},
["Lama Vilintagliata"] = {
226501,
},
["Play Client-Side Scene: Broxigar Wrecks Face"] = {
226502,
},
["Unseen Protection: Abandon"] = {
226507,
},
["Teletrasporto: Pasto"] = {
226508,
},
["Enemies of Air: Abandon"] = {
226509,
},
["Dardo del Vespro"] = {
226511,
267169,
},
["7.0 Dungeon - Darkheart Thicket - Bonus Roll Loot - Boss 01"] = {
226523,
},
["7.0 Dungeon - Darkheart Thicket - Bonus Roll Loot - Boss 02"] = {
226524,
},
["7.0 Dungeon - Darkheart Thicket - Bonus Roll Loot - Boss 03"] = {
226525,
},
["7.0 Dungeon - Darkheart Thicket - Bonus Roll Loot - Boss 04"] = {
226526,
},
["LADRO!"] = {
226527,
},
["7.0 Dungeon - Black Rook Hold - Bonus Roll Loot - Boss 01"] = {
226533,
},
["7.0 Dungeon - Black Rook Hold - Bonus Roll Loot - Boss 02"] = {
226535,
},
["7.0 Dungeon - Black Rook Hold - Bonus Roll Loot - Boss 03"] = {
226536,
},
["7.0 Dungeon - Black Rook Hold - Bonus Roll Loot - Boss 04"] = {
226538,
},
["Meal Visual"] = {
226540,
},
["7.0 Dungeon - Court of Stars - Bonus Roll Loot - Boss 01"] = {
226550,
},
["7.0 Dungeon - Court of Stars - Bonus Roll Loot - Boss 02"] = {
226552,
},
["7.0 Dungeon - Court of Stars - Bonus Roll Loot - Boss 03"] = {
226553,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Loot - Boss 05"] = {
226555,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Loot - Boss 02"] = {
226557,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Loot - Boss 03"] = {
226558,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Loot - Boss 04"] = {
226560,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Loot - Boss 01"] = {
226564,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Loot - Boss 01"] = {
226565,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Loot - Boss 02"] = {
226566,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Loot - Boss 03"] = {
226567,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Loot - Boss 04"] = {
226568,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Loot - Boss 05"] = {
226569,
},
["7.0 Dungeon - Maw of Souls - Bonus Roll Loot - Boss 01"] = {
226570,
},
["7.0 Dungeon - Maw of Souls - Bonus Roll Loot - Boss 02"] = {
226571,
},
["7.0 Dungeon - Maw of Souls - Bonus Roll Loot - Boss 03"] = {
226572,
},
["7.0 Dungeon - Neltharion's Lair - Bonus Roll Loot - Boss 01"] = {
226573,
},
["7.0 Dungeon - Neltharion's Lair - Bonus Roll Loot - Boss 02"] = {
226574,
},
["7.0 Dungeon - Neltharion's Lair - Bonus Roll Loot - Boss 03"] = {
226575,
},
["7.0 Dungeon - Neltharion's Lair - Bonus Roll Loot - Boss 04"] = {
226576,
},
["7.0 Dungeon - The Arcway - Bonus Roll Loot - Boss 01"] = {
226577,
},
["7.0 Dungeon - The Arcway - Bonus Roll Loot - Boss 02"] = {
226578,
},
["7.0 Dungeon - The Arcway - Bonus Roll Loot - Boss 03"] = {
226579,
},
["7.0 Dungeon - The Arcway - Bonus Roll Loot - Boss 04"] = {
226580,
},
["7.0 Dungeon - The Arcway - Bonus Roll Loot - Boss 05"] = {
226581,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Loot - Boss 01"] = {
226582,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Loot - Boss 02"] = {
226583,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Loot - Boss 03"] = {
226584,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Loot - Boss 04"] = {
226585,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Loot - Boss 05"] = {
226586,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Loot - Boss 01"] = {
226587,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Loot - Boss 02"] = {
226588,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Loot - Boss 03"] = {
226589,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Loot - Boss 04"] = {
226590,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Loot - Boss 05"] = {
226591,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Loot - Boss 06"] = {
226592,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Loot - Boss 07"] = {
226593,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Loot - Boss 08"] = {
226594,
},
["7.0 Dungeon - Black Rook Hold - Bonus Roll Prompt - Boss 01"] = {
226595,
},
["7.0 Dungeon - Black Rook Hold - Bonus Roll Prompt - Boss 02"] = {
226599,
},
["7.0 Dungeon - Black Rook Hold - Bonus Roll Prompt - Boss 03"] = {
226600,
},
["7.0 Dungeon - Black Rook Hold - Bonus Roll Prompt - Boss 04"] = {
226603,
},
["7.0 Dungeon - Court of Stars - Bonus Roll Prompt - Boss 01"] = {
226605,
},
["7.0 Dungeon - Court of Stars - Bonus Roll Prompt - Boss 02"] = {
226607,
},
["7.0 Dungeon - Court of Stars - Bonus Roll Prompt - Boss 03"] = {
226608,
},
["7.0 Dungeon - Darkheart Thicket - Bonus Roll Prompt - Boss 01"] = {
226610,
},
["7.0 Dungeon - Darkheart Thicket - Bonus Roll Prompt - Boss 02"] = {
226611,
},
["7.0 Dungeon - Darkheart Thicket - Bonus Roll Prompt - Boss 03"] = {
226613,
},
["7.0 Dungeon - Darkheart Thicket - Bonus Roll Prompt - Boss 04"] = {
226615,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Prompt - Boss 01"] = {
226618,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Prompt - Boss 02"] = {
226619,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Prompt - Boss 03"] = {
226621,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Prompt - Boss 04"] = {
226622,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Prompt - Boss 05"] = {
226624,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Prompt - Boss 05"] = {
226625,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Prompt - Boss 02"] = {
226626,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Prompt - Boss 03"] = {
226627,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Prompt - Boss 04"] = {
226629,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Prompt - Boss 01"] = {
226636,
},
["7.0 Dungeon - Maw of Souls - Bonus Roll Prompt - Boss 01"] = {
226637,
},
["7.0 Dungeon - Maw of Souls - Bonus Roll Prompt - Boss 02"] = {
226638,
},
["7.0 Dungeon - Maw of Souls - Bonus Roll Prompt - Boss 03"] = {
226639,
},
["7.0 Dungeon - Neltharion's Lair - Bonus Roll Prompt - Boss 01"] = {
226640,
},
["7.0 Dungeon - Neltharion's Lair - Bonus Roll Prompt - Boss 02"] = {
226641,
},
["7.0 Dungeon - Neltharion's Lair - Bonus Roll Prompt - Boss 03"] = {
226642,
},
["7.0 Dungeon - Neltharion's Lair - Bonus Roll Prompt - Boss 04"] = {
226643,
},
["7.0 Dungeon - The Arcway - Bonus Roll Prompt - Boss 01"] = {
226644,
},
["7.0 Dungeon - The Arcway - Bonus Roll Prompt - Boss 02"] = {
226645,
},
["7.0 Dungeon - The Arcway - Bonus Roll Prompt - Boss 03"] = {
226646,
},
["7.0 Dungeon - The Arcway - Bonus Roll Prompt - Boss 04"] = {
226647,
},
["7.0 Dungeon - The Arcway - Bonus Roll Prompt - Boss 05"] = {
226648,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Prompt - Boss 01"] = {
226649,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Prompt - Boss 02"] = {
226652,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Prompt - Boss 03"] = {
226653,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Prompt - Boss 04"] = {
226654,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Prompt - Boss 05"] = {
226655,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Prompt - Boss 01"] = {
226656,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Prompt - Boss 02"] = {
226657,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Prompt - Boss 03"] = {
226658,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Prompt - Boss 04"] = {
226659,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Prompt - Boss 05"] = {
226660,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Prompt - Boss 06"] = {
226661,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Prompt - Boss 07"] = {
226662,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Prompt - Boss 08"] = {
226663,
},
["Vile Concentrato"] = {
226668,
},
["Kill Credit: Prophet Velen"] = {
226669,
},
["Trasformazione Servitore"] = {
226677,
},
["Teleport Self - Visual Only"] = {
226678,
},
["Colpo Indebolente"] = {
226679,
311019,
},
["Vildita"] = {
226680,
},
["Globo della Saggezza Incredibile"] = {
226682,
},
["Notte Logorante"] = {
226687,
262809,
},
["Demon High Alert Ping"] = {
226697,
},
["In Missione"] = {
226701,
230893,
231640,
},
["See Short Target A"] = {
226702,
},
["See Short Target B"] = {
226703,
},
["See Short Target C"] = {
226704,
},
["See Short Switch"] = {
226705,
},
["See Tall Target A"] = {
226706,
},
["See Tall Target B"] = {
226707,
},
["See Tall Target C"] = {
226708,
},
["See Tall Switch"] = {
226709,
},
["Parla con Sylvanas"] = {
226711,
},
["Evocazione: Broxigar il Rosso"] = {
226712,
226714,
},
["Detonazione Corrotta"] = {
226713,
},
["Bumper Ping"] = {
226715,
},
["General Trigger 1 to Self"] = {
226721,
237874,
},
["Khadglobe Answer"] = {
226723,
},
["Rabbia degli Ettin"] = {
226737,
},
["Kill Credit: Plan Made"] = {
226758,
},
["New Blood: Abandon"] = {
226762,
},
["Stabilizzazione Portale"] = {
226764,
234818,
235023,
352411,
},
["Colpo di Elsa"] = {
226770,
},
["Generic - 2s Fade In"] = {
226777,
},
["Cosmetic Knockback"] = {
226781,
1228475,
},
["Ladder Ride"] = {
226789,
},
["Spezza Ali"] = {
226794,
226796,
233229,
},
["Sparizione Granzoccolo"] = {
226800,
},
["Ritornato dalla Grande Oscurità"] = {
226811,
},
["Cerbiatto Salvato"] = {
226813,
},
["Scudo di Reinhardt"] = {
226825,
},
["Bile di Dragone"] = {
226837,
},
["Lanciatore del Detonatore Magnetizzato"] = {
226841,
},
["Conversation - Mograine Intro"] = {
226844,
},
["Blood of Our Enemy: Abandon"] = {
226849,
},
["When There's a Will, There's a Way: Abandon"] = {
226850,
},
["Following In His Footsteps: Abandon"] = {
226851,
},
["Completamento Rivelazione Signore delle Fosse"] = {
226853,
},
["Rivelazione Signore delle Fosse"] = {
226854,
228117,
},
["Fonte di Faglia di Shal'aran"] = {
226856,
},
["Esperto di Arcavino"] = {
226857,
},
["Kill Credit: Dreadlord"] = {
226858,
},
["Kill Credit: Pit Lord"] = {
226859,
},
["Thrall and Demon Trash Talk"] = {
226861,
},
["Amplificazione Arcana"] = {
226862,
},
["Force Player to Start Trash Talk"] = {
226864,
},
["Tocco dell'Arcan'dor"] = {
226865,
},
["Raggio di Mana"] = {
226868,
},
["Fiasca di Mana di Durant"] = {
226869,
},
["Dragon Transform Cancel"] = {
226871,
},
["Esplosione Bruciacchiante"] = {
226874,
},
["Richiamo di Xe'ra"] = {
226875,
226878,
},
["Brugola"] = {
226876,
},
["Harpoon Kill Credit"] = {
226883,
},
["Thrall Waxes"] = {
226886,
},
["Force Player to Start Thrall Waxing"] = {
226887,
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
["Bugfix"] = {
226904,
},
["Kill Credit: Campfire"] = {
226913,
},
["Forceitem Dalaran Hearhstone"] = {
226914,
},
["Kill Credit: Sword"] = {
226915,
},
["Kill Credit: Statue"] = {
226916,
},
["Erunak and Adelee Talk About Scepter"] = {
226917,
},
["Paralisi di Meryl"] = {
226918,
},
["Combat Ally - Cancel Passive Bonus Buffs"] = {
226919,
},
["Folgore d'Energia"] = {
226931,
},
["Conversation: Khadgar - Delay"] = {
226933,
},
["Sputo di Icore"] = {
226936,
271498,
304799,
304800,
304804,
304806,
317500,
},
["Esplosione d'Energia"] = {
226937,
229496,
376772,
1232843,
},
["Trench Run"] = {
226938,
},
["Depredazione di Mana Antico"] = {
226941,
226945,
226946,
},
["Detonazione 2.0"] = {
226949,
},
["Cosmetic - Drink Mug"] = {
226952,
},
["Espulsione Parassitica"] = {
226955,
},
["Chiamata di Xe'ra"] = {
226956,
226962,
226964,
226968,
226973,
228309,
},
["Memoria Antica"] = {
226957,
226961,
226965,
226969,
226972,
},
["Visioni del Titano Oscuro"] = {
226975,
226979,
226980,
226982,
226988,
227002,
227004,
227007,
227008,
227014,
227015,
227016,
227018,
227019,
227020,
227021,
227024,
227025,
227031,
227032,
},
["Ferocia Demoniaca"] = {
226991,
},
["Tomo del Vuoto Mentale"] = {
227561,
227563,
},
["Boost 2.0 [Druid|Balance] - Wait for Moonfire"] = {
227003,
},
["Boost 2.0 [Druid|Balance] - Wait for Solar Wrath Astral Power"] = {
227012,
},
["Scintilla di Faglia"] = {
227023,
231941,
},
["Calcio Furioso"] = {
227033,
},
["Neutralizzazione Energie Anomale"] = {
227039,
},
["Spezzato"] = {
227040,
300133,
357990,
},
["Tomo della Mente Tranquilla"] = {
227041,
227043,
},
["Illidan Auto Attack"] = {
227044,
},
["Riparazione Portale"] = {
227048,
227050,
},
["Portale: Suramar"] = {
227049,
241142,
259125,
1234254,
},
["Fosky Legionario"] = {
227051,
},
["Fosky Cavalier Capitano"] = {
227052,
},
["Leave for Broken Shore Queue"] = {
227058,
},
["Evocazione: Accolito delle Guardie della Luna"] = {
227059,
227060,
227062,
227063,
227064,
227066,
227604,
227605,
227606,
227607,
},
["IGC Sarg spell test"] = {
227065,
},
["Vildominio"] = {
227072,
333889,
474380,
},
["Essenza dell'Arcano"] = {
227077,
227387,
227608,
227609,
227705,
},
["Caduta Luna"] = {
227082,
227083,
},
["Bomba Magica Caricata"] = {
227088,
227092,
},
["Controllo Mana"] = {
227090,
},
["Zannagelida"] = {
227093,
},
["Ossessione dello Spirito d'Ombra"] = {
227101,
},
["Grantempesta"] = {
227102,
227104,
},
["Faint Arcane Echo Visual"] = {
227109,
},
["Blinking Arcane Echo Visual"] = {
227110,
},
["Pulsing Arcane Echo Visual"] = {
227111,
},
["Noblegarden Bunny Egg Drop"] = {
227112,
},
["7.0 Raid World Boss Bonus Roll"] = {
227117,
227118,
227119,
227120,
227121,
227122,
227123,
227124,
227125,
227126,
227127,
},
["7.0 Raid World Boss - Bonus Roll Prompt"] = {
227128,
227129,
227130,
227131,
227132,
227133,
227134,
227135,
227136,
227137,
227138,
},
["Potenziamento Arcano +4"] = {
227144,
},
["Potenziamento Arcano +12"] = {
227145,
},
["Potenziamento Arcano +30"] = {
227146,
228207,
},
["Area in Sicurezza"] = {
227147,
},
["Periodic Trigger Dummy"] = {
227152,
227163,
227552,
},
["Deviazione Concentrata"] = {
227153,
},
["Furia del Cosmo"] = {
227154,
227232,
},
["Potenziamento Arcano +16"] = {
227159,
},
["Falco da Guerra"] = {
227160,
227231,
},
["Fatuo di Fase"] = {
227162,
},
["Potenziamento Arcano +8"] = {
227165,
},
["[DNT] Cosmetic - Heart State - Love Canoe"] = {
227166,
},
["Evocazione: Alodi"] = {
227167,
},
["Ricaduta"] = {
227174,
},
["Boost 2.0 [Shaman|Enh] - Advanced Combat B - Watcher"] = {
227175,
},
["Boost 2.0 [Druid|Balance] - Advanced Combat B - Watcher"] = {
227176,
},
["Oscurità Amplificata"] = {
227178,
},
["Ryan's Test Aura"] = {
227182,
},
["[UNUSED]The Right Weapon for the Job: In Oceanus Cove Cave Micro"] = {
227204,
},
["Stage 04 Complete"] = {
227205,
},
["2nd Portal Opened"] = {
227210,
},
["Use Fury of the Cosmos"] = {
227211,
},
["Children's Week - Magni Conv"] = {
227222,
},
["Grommash Hold Invisibility"] = {
227223,
},
["Children's Week - Sylvanas Conv"] = {
227224,
},
["Urlo Corrotto"] = {
227233,
227234,
227235,
},
["Spezzassedio"] = {
227237,
227328,
280772,
280773,
},
["Teletrasporto: Scale Verso l'Alto"] = {
227244,
227245,
},
["Teletrasporto: Scale Verso il Basso"] = {
227246,
227247,
},
["Segacedi Obscuration Aura"] = {
227248,
},
["Creazione Campo d'Oscuramento di Segacedi"] = {
227249,
},
["Cavalcatura Rapida"] = {
227252,
},
["Comandante Avvizzito"] = {
227261,
},
["Evocazione: Energia Instabile"] = {
227267,
234416,
},
["Energia Instabile Passiva"] = {
227268,
},
["Abandon Quest - Karazhan Pre-Launch"] = {
227271,
},
["Concentrated Alluring Perfume Spill - Visual Test"] = {
227275,
},
["Cosmetic Gwindle Wand"] = {
227276,
},
["Scarica di Potere"] = {
227278,
227279,
227285,
227289,
227465,
437118,
437121,
},
["Evocazione: Globo della Notte"] = {
227282,
227283,
},
["Guscio Scivoloso"] = {
227292,
},
["Concentrazione Potere"] = {
227297,
230210,
230212,
230225,
},
["Eruzione Arcanetica"] = {
227300,
},
["Missioni Mondiali"] = {
227303,
273743,
273746,
304905,
304906,
338946,
344241,
},
["Energia di Faglia"] = {
227305,
},
["DNT - Rudaux's Dance Floor"] = {
227309,
},
["Avanzata dei Crinocorvo"] = {
227311,
},
["Energia Annullata"] = {
227312,
},
["Accoltellamento Velenoso"] = {
227319,
227325,
228065,
},
["Evocazione: Mackay Barbafiamma"] = {
227324,
},
["Ingordigia"] = {
227327,
227330,
264004,
349627,
},
["Fischietto del Maestro di Volo"] = {
227334,
227343,
248906,
253937,
272863,
299200,
299319,
},
["Cosmetic Quest Highlight [INTERNAL ONLY]"] = {
227335,
},
["Senza Cavaliere"] = {
227338,
},
["Impennata"] = {
227339,
227693,
247291,
254644,
298054,
298055,
298056,
298057,
},
["Dardo Lampeggiante"] = {
227341,
},
["Evocazione: Thalanor"] = {
227342,
},
["Nebbia Crescente"] = {
227344,
274909,
274912,
},
["Magia Magnifica"] = {
227346,
227347,
227538,
227776,
232235,
},
["IGC dissolve test"] = {
227352,
},
["[DNT] Perma Stunned Till Death"] = {
227355,
},
["Capturing the Gateway: Abandon"] = {
227357,
},
["Carica Spettrale"] = {
227365,
227367,
227587,
227645,
288959,
288960,
306818,
306822,
306823,
329753,
329757,
339706,
339751,
},
["Mod Scale +10% [DNT]"] = {
227369,
},
["Encounter Bounds Aura (Broken Room)"] = {
227371,
},
["Sofferenza Materna"] = {
227372,
},
["Quest Launch: Suramar Breadcrumb"] = {
227373,
},
["Mano d'Apertura"] = {
227388,
233428,
},
["Morte a Bordo"] = {
227389,
227390,
},
["Moneta"] = {
227392,
227395,
472830,
},
["Pescata Vincente"] = {
227393,
227396,
},
["Mano Piena"] = {
227394,
227397,
},
["Sfida alla Gravità"] = {
227405,
227406,
227444,
227447,
302771,
1239219,
},
["Odyn Energy Controller - Holy"] = {
227407,
},
["Nuova Crescita"] = {
227408,
227409,
},
["Radiosità Meravigliosa"] = {
227410,
227416,
},
["Odyn Energy Controller - Thunder"] = {
227411,
},
["Pozione d'Amore N° 13"] = {
227412,
},
["Sferzata di Fuoco Brillante"] = {
227449,
227452,
227453,
227467,
227471,
},
["Ali dell'Assistente Alato"] = {
227450,
},
["Energizzazione Divoratore di Mana"] = {
227451,
232066,
},
["Lancio \"Roba\""] = {
227461,
},
["[DNT] Fire"] = {
227464,
413811,
466398,
1224510,
1224513,
1253629,
1253651,
1253653,
1253655,
1253659,
1253671,
1253681,
},
["Assorbimento Mana Libero"] = {
227466,
},
["[DNT] Kill Credit - Prot Ritual Complete"] = {
227470,
},
["Disarcionato"] = {
227474,
269318,
401278,
1295040,
},
["Vandros Intro Conversation"] = {
227476,
},
["Sferzata di Fuoco"] = {
227480,
230213,
230215,
230226,
231952,
231963,
231978,
},
["Vuoto Ribollente"] = {
227492,
},
["Cappello con Candela"] = {
227497,
},
["Veste della Governante"] = {
227505,
},
["Decimazione Essenza"] = {
227507,
},
["Penitenza di Massa"] = {
227508,
},
["Multitesta"] = {
227512,
227642,
},
["Zanne Sfolgoranti"] = {
227514,
256390,
256391,
269624,
269625,
269787,
270651,
},
["Boost 2.0 - Abandon broken shore 3b quest"] = {
227516,
},
["Boost 2.0 - Flag intro quests 1 and 2 complete"] = {
227517,
},
["Vuoto d'Energia"] = {
227523,
227524,
227528,
},
["Teleport from Lost Wisp [DNT]"] = {
227533,
},
["Acquisition Spec Confirmation Dialogue"] = {
227534,
228033,
228034,
228035,
228036,
228037,
228038,
228039,
228040,
228041,
228042,
228043,
228044,
228045,
228046,
228047,
228081,
228082,
228083,
228084,
228085,
228087,
228089,
228090,
228091,
228092,
228093,
228094,
228095,
228096,
228097,
228098,
228099,
228100,
228101,
228103,
292645,
},
["[DNT] Kill Credit - Allaris Killed"] = {
227537,
},
["Muco Ardente"] = {
227539,
228758,
232777,
357619,
357634,
357640,
},
["Buff Cover H"] = {
227540,
},
["Dardo Tetro"] = {
227543,
},
["Scudo Ablativo"] = {
227548,
},
["Vilfalce"] = {
227550,
227551,
227554,
227557,
227571,
227574,
228163,
243518,
243521,
},
["Scudo della Lamamagica"] = {
227553,
},
["Furia del Vile"] = {
227556,
},
["Codice del Vuoto Mentale"] = {
227562,
227564,
227565,
227569,
},
["Catarro Salato"] = {
227566,
228768,
232798,
357620,
357636,
357644,
},
["Calcio a Spazzata Infuocato"] = {
227568,
},
["Scarica Nera"] = {
227570,
228769,
232800,
357626,
357635,
357643,
},
["Respiro del Guardiano"] = {
227573,
227658,
227660,
227666,
227667,
227669,
227673,
228187,
232773,
232774,
232775,
232776,
232801,
232802,
232803,
232804,
232805,
232806,
232807,
232808,
232809,
232810,
232811,
357628,
357630,
358834,
358835,
},
["Warn Players of Magic Magnificent"] = {
227589,
},
["Innesco Base"] = {
227599,
},
["Intermezzo"] = {
227601,
1273410,
},
["Intermission end"] = {
227603,
},
["Illimitato"] = {
227613,
},
["Karazhan Naughty Opera Enters Combat"] = {
227619,
},
["Prova di Odyn"] = {
227626,
228911,
},
["Missili Perforanti"] = {
227628,
227641,
227644,
},
["Detonazione Infallibile"] = {
227629,
229644,
230989,
230990,
231277,
231278,
303878,
},
["Favore delle Tenebre"] = {
227635,
357419,
},
["Assalto in Sella"] = {
227636,
272523,
},
["Turbine di Ferro"] = {
227637,
227643,
227646,
227651,
},
["Scalpitio"] = {
227638,
227640,
},
["Luce Vincolata"] = {
227656,
227822,
227829,
228900,
},
["_JKL - SQL Helper"] = {
227668,
},
["Volo Arcano"] = {
227671,
},
["Anima di Illidan"] = {
227674,
227677,
231213,
231226,
231256,
231262,
231263,
231264,
},
["Jarod Dummy [DNT]"] = {
227708,
},
["Broxigar Dummy [DNT]"] = {
227710,
},
["Elementi Mischiati"] = {
227720,
227721,
227735,
},
["Pietra Divinatoria di Mana"] = {
227723,
},
["Antica Formazione di Mana Scintillante"] = {
227729,
},
["Chiamata del Concilio"] = {
227740,
},
["Spy Followed Credit"] = {
227748,
},
["Mod Scale 0%"] = {
227770,
},
["Global - Replace Stand With Ready1h (Spawn)"] = {
227771,
},
["Global - Replace Stand With Ready2h (Spawn)"] = {
227772,
},
["Global - Replace Stand With Ready Rifle (Spawn)"] = {
227773,
},
["Global - Replace Stand With Ready Bow (Spawn)"] = {
227774,
},
["Rituale del Tuono"] = {
227777,
227780,
230222,
230224,
230228,
},
["Inverno Incessante"] = {
227779,
227806,
228222,
228232,
228588,
},
["Distruzione Varco"] = {
227788,
},
["Terreno Sacro"] = {
227789,
227793,
227848,
},
["Stage 2 Teleport"] = {
227791,
227792,
},
["Execution Scene"] = {
227801,
227803,
},
["Tempesta di Giustizia"] = {
227802,
227808,
227959,
232250,
238021,
},
["Tempesta di Giustizia Potenziata"] = {
227807,
},
["Immunità a Lancia di Luce"] = {
227815,
},
["Carica a Capofitto"] = {
227816,
227833,
228344,
229480,
},
["Baluardo Sacro"] = {
227817,
253072,
432459,
432496,
432607,
432800,
},
["Ping Crone"] = {
227819,
},
["Sulla Scopa"] = {
227821,
},
["Cambio d'Abito"] = {
227832,
227844,
227845,
227846,
227851,
},
["Already Has Artifact"] = {
227842,
227849,
},
["Conoscenza Artefatto"] = {
227850,
238562,
},
["Vulnerabilità Epocale"] = {
227856,
},
["Teleport Dalaran Scene Viewed"] = {
227857,
},
["Legion Launch Day - Auto Teleport"] = {
227858,
227859,
228934,
228968,
228969,
},
["Play Teleport Dalaran Scene"] = {
227861,
},
["7.1 Opera Naughty Intro Conversation"] = {
227864,
},
["Odyn Intro Completed"] = {
227865,
},
["Stato Pre-lancio Khadgar"] = {
227866,
},
["Ricerca di Cucina - Sgombro d'Argento"] = {
227867,
},
["Ventaglio a Sei Piume"] = {
227868,
227869,
},
["Dardo del Vento"] = {
227870,
410760,
},
["Battito di Ciglia"] = {
227871,
319651,
},
["Epurazione Spettrale"] = {
227872,
},
["Fallen Steeds: Abandon"] = {
227873,
},
["Unholy Attainment: Abandon"] = {
227874,
},
["Legion Launch Patch Quest Launch"] = {
227875,
258792,
265316,
281351,
},
["Venti"] = {
227878,
},
["Working with the Wardens: Abandon"] = {
227879,
},
["Preparations for Invasion: Abandon"] = {
227880,
},
["Balzo in Battaglia"] = {
227882,
228688,
},
["Balzo Ruggente"] = {
227883,
227894,
227902,
229350,
},
["Reverser"] = {
227884,
},
["Awakening the Light: Abandon"] = {
227885,
},
["Power Tap Whisper"] = {
227888,
},
["Throwing SI:7 Off the Trail: Abandon"] = {
227890,
},
["Where in the World is Mathias?: Abandon"] = {
227893,
},
["Return to the Firelands: Abandon"] = {
227895,
},
["Empowering the Soul: Abandon"] = {
227897,
},
["Condimento per Calderone"] = {
227898,
},
["Leone Caduto"] = {
227899,
},
["Trappola Fantasma"] = {
227900,
227908,
227909,
227960,
228685,
228691,
228692,
228693,
232685,
},
["Preparing for War: Abandon"] = {
227901,
},
["Destino dell'Orda"] = {
227911,
},
["Freya's Spring: Abandon"] = {
227916,
},
["Competizione Poetica"] = {
227917,
},
["Vincolo Statico"] = {
227919,
227928,
227932,
227935,
},
["Sipario"] = {
227925,
},
["In Piena Luce"] = {
227931,
312926,
},
["Clear Temporary Effects"] = {
227936,
},
["Skip Broken Shore Introduction"] = {
227951,
227952,
},
["Corno di Gjallar"] = {
227953,
228136,
},
["Tartaruga da Guerra Arcadica"] = {
227956,
},
["Fiammella Ignea"] = {
227964,
},
["Obliterazione"] = {
227965,
},
["Soffio Biliare"] = {
227967,
228851,
230216,
230229,
},
["Sparizione Energia Instabile"] = {
227968,
},
["Summon Khadgar's Upgraded Servant 1"] = {
227969,
},
["Poltiglia Biliare"] = {
227970,
227972,
},
["Summon Khadgar's Upgraded Servant 2"] = {
227971,
},
["Tempesta di Libri"] = {
227978,
334686,
334716,
334720,
},
["General Trigger 1 (AE)"] = {
227979,
301348,
},
["Ossidoriduzione Biliare"] = {
227982,
},
["Spettatore Rabbioso"] = {
227983,
},
["Armatura Ammaccata"] = {
227985,
},
["Drago della Tempesta del Gladiatore Astioso"] = {
227986,
},
["Campanella della Cena!"] = {
227987,
},
["Drago della Tempesta del Gladiatore Temerario"] = {
227988,
},
["Drago della Tempesta del Gladiatore Maligno"] = {
227989,
},
["Liquefazione Biliare"] = {
227990,
227992,
227993,
228984,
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
["Corrosione Biliare"] = {
227998,
},
["Monetine dal Cielo"] = {
227999,
228000,
228001,
228008,
228009,
},
["Summon Khadgar's Upgraded Servant 3"] = {
228002,
},
["Donazione Caritatevole"] = {
228010,
228017,
},
["Cena a Spruzzo"] = {
228011,
},
["In Bancarotta"] = {
228014,
},
["Avanzi"] = {
228015,
228019,
},
["Vincolo dei Valarjar"] = {
228016,
228018,
229469,
229529,
229530,
},
["Infusione di Nebbia"] = {
228021,
228627,
228854,
},
["Vigore delle Val'kyr"] = {
228022,
},
["Vigore dei Valarjar"] = {
228024,
},
["Already Has Key"] = {
228031,
},
["Guardiano della Regina Dimenticata"] = {
228048,
228049,
},
["Esplosione Contaminata"] = {
228053,
},
["Globo della Corrosione"] = {
228056,
228057,
228058,
228059,
228060,
228061,
228062,
228063,
230267,
232496,
235206,
},
["Aura: Hodir Thorim Room Entry"] = {
228071,
},
["Aura: Hodir Thorim Room Exit"] = {
228072,
},
["Attenzione: Anarchia"] = {
228116,
1306585,
},
["[DNT] Suramar Nightborn At Attention"] = {
228118,
228119,
231655,
},
["Warm Up Seamless Scenario"] = {
228122,
228123,
228124,
228126,
228129,
},
["Lancianebbie"] = {
228125,
231736,
231852,
232327,
},
["Preparazione alla Spedizione"] = {
228128,
},
["Start Boss 2 Intro Conversation"] = {
228134,
},
["Dono del Vagafatuo"] = {
228138,
228139,
},
["Osservazione del Cosmo"] = {
228140,
},
["Incensiere Gigante di Marfisi"] = {
228141,
},
["Furibondo"] = {
228142,
},
["Terra di Nessuno"] = {
228157,
},
["In Deposito"] = {
228158,
},
["Sul Frecciacupa"] = {
228159,
},
["(DNT) Tyrande Talks to Elothir 1"] = {
228169,
},
["Teleport from Destiny Unfulfilled"] = {
228170,
},
["Wait 3 Seconds then Phase Shift"] = {
228172,
},
["Cosmetic - Alpha State 75%"] = {
228176,
},
["[DNT] Check for Shadow Artifact"] = {
228179,
},
["Warden Tower PvP Flag"] = {
228181,
},
["Kill Credit: Ancient Mana Node"] = {
228183,
},
["Growing Egg Sac Cosmetic [DO NOT TRANSLATE]"] = {
228192,
},
["Chiamata alla Battaglia"] = {
228194,
},
["Senza Guinzaglio"] = {
228201,
},
["Creazione Pietra Divinatoria di Mana"] = {
228203,
},
["Tavoletta Arcana di Falanaar"] = {
228211,
241228,
},
["Arena Starting Area Marker"] = {
228212,
},
["Risoluzione Enigma"] = {
228214,
},
["Energia Protetta"] = {
228217,
},
["Spell Blocker"] = {
228219,
},
["Luce della Preservazione"] = {
228223,
},
["7FX Nightborne Arcane Portal State"] = {
228230,
},
["Innesco Traccia"] = {
228237,
},
["Lamento Terrificante"] = {
228239,
},
["Tocco Maledetto"] = {
228241,
},
["Runic Brand - Clean Up"] = {
228242,
},
["Lingua di Gelo"] = {
228246,
228247,
228248,
},
["Lingua d'Ombra"] = {
228250,
228251,
228253,
},
["Rehgar Intro [DNT]"] = {
228263,
},
["Espulsione d'Anima"] = {
228267,
1253909,
1279514,
1279517,
},
["Mae Stance Cosmetic"] = {
228268,
},
["Catene della Servitù"] = {
228277,
298691,
298701,
298704,
298770,
},
["Uovo Personale"] = {
228290,
},
["Fendente Fatuo"] = {
228293,
},
["Phase 1 - Stormforged Periodic"] = {
228296,
},
["Phase 1 - Draw Power Periodic"] = {
228297,
},
["Vuoto Purificatore"] = {
228299,
},
["Fatuo Curativo"] = {
228304,
},
["Squartamento Implacabile"] = {
228305,
},
["Pioggia del Vuoto"] = {
228314,
228315,
253069,
253074,
272755,
272757,
308838,
310784,
},
["Dardo Fatuo"] = {
228316,
},
["Vicinanza al Braciere"] = {
228317,
},
["Carica Instabile"] = {
228320,
228328,
228331,
228333,
283507,
283557,
283570,
283574,
287640,
287642,
287645,
287648,
291184,
291185,
368959,
368960,
368969,
420739,
464978,
},
["Scudo di Krota"] = {
228323,
},
["Immagine del Guardiano"] = {
228334,
228338,
228339,
},
["Scarica d'Essenza"] = {
228337,
230239,
},
["Raccolta Fuoco"] = {
228341,
228359,
},
["Dissoluzione Arcana"] = {
228343,
1278930,
1295988,
1295990,
1295994,
},
["Gelo Invernale"] = {
228358,
361156,
371776,
385305,
},
["Cuore della Luce"] = {
228367,
231242,
231243,
231244,
231245,
250383,
},
["Soffio di Terrore"] = {
228368,
228370,
228371,
1244221,
1244225,
1255595,
1255612,
1255979,
1257842,
1280242,
},
["Nebbie di Helheim"] = {
228372,
},
["Orrore degli Annegati"] = {
228374,
},
["Corpo del Tesoro"] = {
228375,
228392,
},
["Ancora"] = {
228376,
258873,
259397,
273694,
280993,
283380,
436334,
446202,
446207,
446210,
1217871,
},
["Glifo - Tuono Improvviso"] = {
228378,
228381,
},
["Tuono Improvviso"] = {
228379,
},
["Resurrezione Spirito Vincolato"] = {
228393,
},
["Marchio della Pelle Pesante"] = {
228398,
228399,
228402,
228403,
228404,
},
["Marchio dell'Antica Sacerdotessa"] = {
228400,
228401,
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
["Ping Felguard Marauders"] = {
228412,
},
["Arcane Font FX - Medium"] = {
228420,
},
["Spell Override: First Arcanist's Token"] = {
228427,
},
["Colpo in Carica"] = {
228431,
},
["Cosmetic: Nightborne Omni Cast"] = {
228432,
},
["The Imposter: Hay Bale - 03. Hay Bale Explosion"] = {
228433,
},
["Chain used aura"] = {
228434,
},
["Altar Area Dummy"] = {
228435,
},
["Fermezza dei Nobili Oscuri"] = {
228448,
228449,
},
["Energia Stabilizzata"] = {
228450,
228451,
228452,
228453,
228454,
228455,
228456,
228457,
228458,
228459,
228460,
},
["Assaggio di Mana"] = {
228461,
},
["Anello con Sigillo di Melandrus"] = {
228462,
233001,
233005,
},
["Brysngamen, Torcia di Helheim"] = {
228463,
228464,
},
["Istinti di Bjorn"] = {
228465,
},
["Schegge di Potere"] = {
228467,
228468,
},
["Good Tile Passed (DNT)"] = {
228480,
},
["Log Visual"] = {
228482,
},
["Cuore Demoniaco Infuocato"] = {
228483,
228489,
},
["Cuore Demoniaco Oscuro"] = {
228484,
228490,
},
["Cuore Demoniaco Coercitivo"] = {
228485,
228491,
},
["Cuore Demoniaco Sussurrante"] = {
228486,
228492,
},
["Cuore Demoniaco Immenso"] = {
228487,
228493,
},
["Ira dei Nobili Oscuri"] = {
228495,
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
["Conversazione: Apparizione Hakkar"] = {
228506,
},
["Conversation: Hakkar Attacks"] = {
228510,
},
["Bacchetta di Sicurezza"] = {
228517,
},
["Colpo d'Ancora"] = {
228519,
230997,
283190,
},
["Flirt"] = {
228526,
},
["Ysera Corruption Movie"] = {
228531,
},
["Marchio di Aquaos"] = {
228538,
},
["Reform Visual"] = {
228558,
272405,
},
["Profumo Inebriante"] = {
228559,
},
["Reform Visual State 1"] = {
228568,
},
["Reform Visual State 2"] = {
228569,
},
["Potere Avvolgente"] = {
228577,
},
["Adescato"] = {
228578,
228607,
334772,
},
["Sylendra Talking Head"] = {
228586,
},
["Saving Foreman Oslow: Despawn Subdued Ettin on Kill Credit [DNT]"] = {
228623,
},
["Urna Infestata"] = {
228626,
348723,
},
["Summon Karazhan Upside Down Trash Vehicle"] = {
228677,
},
["IGC_Movie_test"] = {
228679,
},
["Demon Questioned"] = {
228682,
},
["Schiuma Instabile"] = {
228684,
228809,
228817,
228824,
},
["Gnome Male Mask"] = {
228689,
},
["Principi della Guerra"] = {
228696,
},
["Globo di Luce dei Kaldorei"] = {
228704,
228705,
},
["Cosemtic Phase Aura"] = {
228706,
},
["Channel Bug"] = {
228711,
},
["Return to the Black Temple: Play Movie"] = {
228721,
},
["Assalto del Tentacolo"] = {
228728,
228730,
228767,
1262008,
},
["AICast Dye Fabric [DNT]"] = {
228732,
},
["Spear Transition - Holy"] = {
228734,
},
["Spear Transition - Thunder"] = {
228740,
},
["Beneficio Alleanza"] = {
228741,
228836,
},
["Beneficio Orda"] = {
228742,
},
["Schiuma Instabile Ardente"] = {
228744,
228794,
},
["Set dei Razzi Goblin"] = {
228764,
},
["Razzi Goblin"] = {
228765,
286109,
},
["Intercettazione Cittadini"] = {
228771,
},
["Folgorazione Civile"] = {
228774,
},
["Create Conversation: Valewalker's Burden Outro"] = {
228777,
},
["Potere Fluente"] = {
228789,
270638,
270640,
270641,
400835,
400836,
},
["Incendio dell'Anima"] = {
228796,
228800,
237188,
237189,
403403,
404385,
},
["Tentacolo Stritolante"] = {
228797,
228828,
229334,
},
["Warp In FX"] = {
228802,
},
["Marea Crescente"] = {
228803,
467665,
},
["Schiuma Instabile Salata"] = {
228810,
228811,
},
["Fuoco Fuso"] = {
228816,
228822,
228823,
395054,
395243,
},
["Schiuma Instabile Nera"] = {
228818,
228819,
},
["Volontà del Re della Montagna"] = {
228825,
},
["Mod Scale Increase"] = {
228831,
228832,
},
["Frammenti Scheggiati"] = {
228834,
},
["Cosmetic Mana Drain"] = {
228840,
},
["Scudo Spaccaossa"] = {
228845,
343470,
344423,
},
["Detonazione Scudo Spaccaossa"] = {
228848,
},
["Frenesia del Worgen"] = {
228850,
},
["Corsa dell'Alce"] = {
228855,
228856,
228857,
228860,
228866,
},
["Attivazione Generatore di Mana"] = {
228861,
},
["Scudo Principale Attivo"] = {
228865,
},
["Nova Corrosiva"] = {
228872,
},
["Colpo Sconsacrato"] = {
228875,
},
["Incatenati Insieme"] = {
228876,
312383,
324194,
},
["Prima Linea"] = {
228878,
},
["Regolamento Empio"] = {
228883,
228884,
},
["Visualizzazione Sigillo"] = {
228886,
},
["_JKL - DEBUG - Print Success"] = {
228888,
},
["Risacca Oscura"] = {
228889,
},
["Spruzzo Gelido"] = {
228891,
275923,
},
["_JKL - History Test"] = {
228901,
},
["Area Trigger Controller"] = {
228907,
},
["Esame Faro"] = {
228908,
228989,
228990,
},
["Permanent Feign Death (Burned, Partial HP, Fel)"] = {
228909,
},
["Lancia dei Forgiatuono"] = {
228914,
228915,
228918,
228932,
239142,
},
["Razza Acquascura"] = {
228919,
},
["Raccolta Vaso"] = {
228922,
229000,
},
["Cage Release Ping"] = {
228926,
240791,
},
["Profanazione Cadavere"] = {
228941,
},
["Disponibile"] = {
228943,
236209,
1247553,
},
["Test Periodic Proc Visual"] = {
228945,
},
["Evocazione: Frammento d'Anima"] = {
228950,
},
["Evocazione: Gondola dei Nobili Oscuri"] = {
228951,
},
["Soppressione alleato combattente"] = {
228953,
},
["Aura Guardiana Transizione Thalyssra"] = {
228954,
},
["Grido di Morte del Calcasogni"] = {
228965,
},
["Messaggio di Oculeth"] = {
228966,
},
["Evan O'Shivers - Burnt Aura"] = {
228970,
},
["Gate Siege - Cutscene"] = {
228972,
},
["Inseguitore Gelobruma"] = {
228976,
},
["Ragnatela Inseguitore Gelobruma"] = {
228980,
},
["Pozza Caustica"] = {
228993,
228994,
},
["Veleno Caustico"] = {
228995,
297538,
1286000,
1290036,
},
["Boss (emote)"] = {
228996,
},
["Consumo Carne dei Drachilingua"] = {
228997,
228999,
},
["Cancel Maintain Summon: Thalyssra"] = {
229001,
},
["Cancel Maintain Summon: Arluin"] = {
229002,
},
["Raccolta Essenza d'Anima"] = {
229007,
},
["Trasformazione: Maestra d'Assedio Mar'tak"] = {
229008,
},
["Targeting - Being Fixated"] = {
229011,
},
["Trasformazione: Kormrok"] = {
229014,
},
["Sulla Barca dei Nobili Oscuri"] = {
229015,
},
["Aargoss Talking Head"] = {
229016,
242596,
250810,
},
["An Elven Problem Completion Conversation"] = {
229017,
229073,
},
["2H Ready Paddle"] = {
229019,
},
["Scudo di Braci"] = {
229025,
},
["Trasformazione: Kilrogg Occhiotetro"] = {
229033,
},
["Warm Up Suramar Siege Scenario"] = {
229034,
},
["Trasformazione: Gurtogg Bollisangue"] = {
229036,
},
["Trasformazione: Velhari la Despota"] = {
229040,
},
["Borsa di Fildiseta Infusa"] = {
229041,
229043,
229045,
229062,
},
["Trasformazione: Xhul'horac"] = {
229046,
},
["Trasformazione: Mannoroth"] = {
229057,
},
["Trasformazione: Archimonde"] = {
229058,
},
["A Bordo"] = {
229059,
229061,
229549,
},
["Evocazione: Incanto"] = {
229065,
},
["Cancel Aura: Carry Oculeth"] = {
229067,
},
["A Familiar Face Accept Conversation"] = {
229069,
},
["Eco di Medivh"] = {
229074,
234508,
234820,
},
["Presenza di Medivh"] = {
229077,
},
["Macellazione dei Drachilingua"] = {
229080,
229081,
},
["Lancio Arcavino"] = {
229082,
},
["Structure Credit"] = {
229088,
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
1286653,
},
["Cosmoniglio"] = {
229110,
},
["Rianimazione Incanto"] = {
229111,
229143,
229146,
},
["BUG - Immune: Knockback causing grey cast bars"] = {
229118,
},
["Tiro Meraviglioso"] = {
229120,
229123,
229124,
229125,
229127,
},
["Gate Siege - Aftermath Scene"] = {
229128,
},
["Uccisione Scivolosa"] = {
229130,
},
["Evocazione: Sgusciolo"] = {
229131,
},
["Interazione con Medivh"] = {
229132,
},
["Bersaglio Recente"] = {
229135,
},
["Rovesciamento Arcano"] = {
229145,
},
["Seduta"] = {
229152,
432644,
457550,
457551,
1214251,
1215874,
1286438,
},
["Mezzogiorno di Fuoco"] = {
229154,
278505,
279070,
},
["Send Jailer Event"] = {
229155,
},
["Campo Barriera"] = {
229156,
229893,
},
["Evocazione: Avvizzito Furioso"] = {
229158,
229203,
},
["Ombre Caotiche"] = {
229159,
},
["Trasformazione: Malacarne"] = {
229167,
},
["Test for Players"] = {
229168,
229169,
},
["Posizionamento Difesa"] = {
229170,
},
["Trasformazione: Vilsignore Zakuun"] = {
229172,
},
["Volley Clean Up"] = {
229173,
},
["Runa Vantus - Odyn"] = {
229174,
229177,
229180,
229183,
229186,
},
["Runa Vantus - Guarm"] = {
229175,
229178,
229181,
229184,
229187,
},
["Runa Vantus - Helya"] = {
229176,
229179,
229182,
229185,
229188,
},
["Arcanomo Invertito"] = {
229190,
},
["Legion Portal Credit"] = {
229191,
},
["Impeto Gravitonico"] = {
229192,
},
["Nagrand Crowd Reaction Trigger"] = {
229193,
229194,
},
["Teletrasporto: Spedizione (RI) Occhio dell'Eternità"] = {
229196,
},
["Illuminazione Piastrella"] = {
229202,
229289,
229295,
229296,
229297,
},
["Illuminazione Piastrelle Nere"] = {
229204,
},
["Nagrand Low Health Cooldown Aura"] = {
229205,
},
["Pozione del Potere Prolungato"] = {
229206,
229217,
229218,
229220,
},
["Withered Dissolve In"] = {
229208,
},
["Illuminazione Piastrelle Bianche"] = {
229210,
},
["Arena di Nagrand - Cantaguerra"] = {
229211,
},
["Arena di Nagrand - Lupi Bianchi"] = {
229212,
},
["Lancio Globo Telemantico"] = {
229213,
230839,
231094,
},
["Inizializzazione Piastrelle"] = {
229214,
},
["Pista da Ballo Rovente"] = {
229215,
229223,
229227,
229232,
229316,
229317,
229318,
229319,
229320,
229321,
229322,
229324,
229625,
229626,
229628,
229629,
229630,
229631,
229632,
229633,
229634,
229635,
229636,
229637,
229638,
229640,
229641,
229642,
229686,
236033,
236034,
236035,
236036,
236037,
236038,
236039,
236040,
236041,
236042,
},
["FLAME CRASH NEXT"] = {
229216,
},
["SOULSEVER NEXT"] = {
229219,
},
["Ondata Sonora"] = {
229221,
231710,
},
["Abandon Quest - Suramar Finale Scenario"] = {
229222,
},
["Assedio Completo"] = {
229224,
},
["Dissolvenza del Vuoto"] = {
229225,
259767,
270699,
276692,
277050,
328572,
},
["Trasformazione Noctumor"] = {
229226,
},
["Ologramma"] = {
229229,
231696,
237741,
250664,
275498,
290650,
313537,
326453,
340514,
342524,
356964,
466883,
467255,
474042,
1221340,
},
["Cosmetic - Stunned State"] = {
229230,
},
["Identificazione Ricordo"] = {
229233,
229234,
229235,
},
["Grant Order Resources (200)"] = {
229238,
},
["Pergamena Runica Misteriosa"] = {
229239,
229240,
229268,
229274,
229440,
230391,
230394,
},
["Ordine: Vilraggio"] = {
229242,
},
["Fel Beam Visual"] = {
229245,
229246,
},
["Tempesta Arcuata"] = {
229254,
229255,
229256,
},
["Dreadmaw Cosmetic"] = {
229257,
229259,
},
["Moroes"] = {
229260,
},
["Presenza della Prima Arcanista"] = {
229266,
},
["Mente Infusa"] = {
229267,
},
["Snobold Cosmetic"] = {
229271,
229272,
},
["Magma Rageling Cosmetic"] = {
229275,
229276,
},
["Winter Rageling Cosmetic"] = {
229277,
229278,
},
["Runeforged Servitor Cosmetic"] = {
229280,
229281,
229282,
},
["Ordine: Bombardamento"] = {
229284,
},
["Mossa del Cavallo"] = {
229292,
229298,
229562,
229563,
229564,
229565,
},
["Accesso"] = {
229299,
229348,
308990,
378744,
409522,
1280667,
},
["Invisibilità dell'Arcanista"] = {
229301,
229881,
},
["Risveglio Non Morti"] = {
229302,
},
["Boneshard Cosmetic"] = {
229303,
229304,
},
["Esplosione Generatore di Mana"] = {
229306,
},
["Ombre Riverberanti"] = {
229307,
},
["Indietreggiamento"] = {
229308,
381959,
442431,
453858,
},
["Blightbreath Cosmetic"] = {
229309,
229310,
},
["Drudge Ghoul Cosmetic"] = {
229311,
229312,
},
["Stardust Cosmetic"] = {
229314,
229315,
},
["Balla a Ritmo"] = {
229323,
229405,
229513,
},
["Manichino Orizzontale"] = {
229325,
},
["Manichino Verticale"] = {
229326,
},
["Mossa della Torre"] = {
229329,
229331,
229335,
229567,
229568,
229569,
229570,
},
["Camuffamento da Drachilingua"] = {
229332,
231046,
},
["7.1 - Class Hall - Build Troop - Moroes - Random Dinner Guest"] = {
229338,
},
["Upper Promenade Thalyssra Ping"] = {
229340,
},
["City Entrance Thalyssra Ping"] = {
229341,
},
["Terrace of Order Thalyssra Ping"] = {
229342,
},
["Artisan's Gallery Thalyssra Ping"] = {
229343,
},
["Bazaar Thalyssra Ping"] = {
229344,
},
["Waning Crescent Thalyssra Ping"] = {
229345,
},
["Make Dazzle Visible"] = {
229351,
},
["Nutrimento Uccelli"] = {
229353,
},
["Dazzle Fixate"] = {
229357,
},
["Teletrasporto: Faro"] = {
229361,
229548,
229550,
},
["Siege Scenario Wrap Up Scene"] = {
229362,
},
["Khadgar and Oculeth Banter"] = {
229368,
},
["Teletrasporto di Andaris"] = {
229369,
},
["Mossa dell'Alfiere"] = {
229371,
229372,
229544,
229545,
229546,
229557,
229558,
229559,
229560,
229561,
},
["Disco Prismatico dell'Arcimago"] = {
229376,
241854,
287982,
},
["Cercatore Illuminato del Gran Sacerdote"] = {
229377,
240981,
},
["Mossa della Regina"] = {
229380,
229382,
229384,
229392,
229411,
},
["Ban-Lu, Famiglio del Gran Maestro"] = {
229385,
240963,
},
["Falcolupo Leale del Mastro Cacciatore"] = {
229386,
239829,
},
["Dominatore Stirpevile del Signore della Morte"] = {
229387,
241411,
},
["Draco da Guerra Sanguinario del Signore della Battaglia"] = {
229388,
241491,
},
["TEMP Vashj'ir Intro Workaround"] = {
229390,
},
["Rando Conversation 01"] = {
229391,
},
["Cosmetic - Teleport"] = {
229397,
231577,
238689,
460889,
1214985,
1286511,
},
["7.X - Fix boosted characters who abandon Broken Shore"] = {
229399,
},
["Scudo di Forza di Andaris"] = {
229401,
229885,
},
["Lancio Seme della Rovina"] = {
229403,
229406,
229412,
},
["[DNT] Withered Drain Andaris"] = {
229409,
},
["Esplosione Tempestosa"] = {
229413,
},
["Acquisizione Aspetto"] = {
229414,
234765,
},
["Trionfo dello Sfidante"] = {
229415,
229416,
229418,
229932,
229970,
234764,
},
["Alavile del Flagello dei Demoni"] = {
229417,
241856,
},
["Fame Fame"] = {
229419,
},
["Kill Credit - Secured Breach"] = {
229421,
},
["Mosse del Re"] = {
229423,
},
["Mossa del Re"] = {
229424,
},
["Taglio Regale"] = {
229425,
229426,
229427,
229429,
229574,
},
["Volo: Picco di Thorim"] = {
229431,
},
["Teletrasporto: Porto di Astravar"] = {
229432,
},
["Nube Incantata"] = {
229433,
463615,
463617,
463618,
},
["Armamento Cittadino"] = {
229434,
233234,
},
["Teletrasporto: Indietro a Shal'aran"] = {
229436,
},
["Kill Credit - Spoke with Valtrois"] = {
229437,
},
["Falcolupo Feroce del Mastro Cacciatore"] = {
229438,
},
["Falcolupo Atroce del Mastro Cacciatore"] = {
229439,
},
["Pezzo degli Scacchi"] = {
229442,
229467,
229470,
},
["Uccisione Pandaren"] = {
229447,
},
["Huln Flashback: Summon Vehicle TEST"] = {
229448,
},
["Teleport from Huln Flashback TEST"] = {
229449,
},
["Vittoria del Carretto Nemico"] = {
229452,
},
["Cavalcatura Nube"] = {
229453,
},
["Pull Coldbrew Rickshaw"] = {
229460,
229464,
229497,
},
["Dance Off"] = {
229465,
},
["Mossa del Pezzo"] = {
229468,
},
["Teletrasporto di Andaris v2"] = {
229473,
},
["Blocco Risciò Birrafredda"] = {
229475,
229476,
},
["Mitica: Richiamo Rinforzi"] = {
229478,
},
["Orso da Guerra Malvagio"] = {
229486,
229487,
},
["Armi dei Guardiani della Notte - Bastone"] = {
229488,
},
["Corte del Re"] = {
229490,
229493,
},
["Calcio del Mastro Birraio"] = {
229491,
229492,
},
["Mezzanotte"] = {
229499,
248959,
259350,
361175,
1242486,
1250088,
1250094,
1263514,
1266382,
1266622,
1266623,
},
["Teletrasporto: Parlatorio Violaceo"] = {
229500,
},
["Leone da Guerra Malvagio"] = {
229512,
},
["[DNT] Shield Link"] = {
229514,
},
["Suono Campana"] = {
229516,
335055,
335200,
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
351674,
},
["Lancia della Montagna"] = {
229517,
393601,
393610,
393615,
393616,
393619,
},
["Orgoglio Nanico"] = {
229518,
229519,
230363,
},
["Despawn Bird Clone"] = {
229523,
},
["Apprendi Individua Unità Meccaniche"] = {
229536,
},
["Piazzamento Vino"] = {
229537,
},
["Possesso Grog"] = {
229539,
},
["Boss Aura"] = {
229540,
},
["Versamento Grog"] = {
229542,
229547,
257648,
257699,
},
["Armi dei Guardiani della Notte - Spezzamagie"] = {
229543,
},
["Archaeology Trap - Highborne - Quest"] = {
229553,
},
["Consegna Grog"] = {
229554,
},
["Evocazione: Spirito della Roccia Arrabbiato"] = {
229555,
},
["Azzeramento Scacchiera"] = {
229566,
},
["Mossa dei Pezzi"] = {
229572,
},
["Mosse Armoniose"] = {
229573,
229578,
229586,
},
["Risata Beffarda"] = {
229585,
},
["Ogromatica"] = {
229587,
},
["Esplosione Attivata"] = {
229588,
},
["Indecisione"] = {
229589,
},
["Vileffetto"] = {
229590,
},
["Trasformazione Portale"] = {
229598,
},
["Inanimato"] = {
229606,
},
["Affondo Possente"] = {
229608,
251897,
330417,
346346,
},
["Irascibilità"] = {
229621,
1292203,
1298974,
},
["Evocazione: Ribelle Nobile Oscuro"] = {
229624,
},
["Evocazione: Esule Oscuro Ribelle"] = {
229627,
},
["Addestramento Ribelli"] = {
229643,
},
["Portale d'Energia"] = {
229650,
229651,
},
["Fuocogelo"] = {
229652,
},
["Kill Credit - Big Talk Done"] = {
229653,
},
["Cappello da Apprendista"] = {
229654,
},
["Odyn Achievement - Purple Tell"] = {
229656,
},
["Ippopotere"] = {
229657,
},
["Odyn Achievement - Red Tell"] = {
229658,
},
["Odyn Achievement - Yellow Tell"] = {
229659,
},
["Odyn Achievement - Blue Tell"] = {
229660,
},
["Odyn Achievement - Green Tell"] = {
229661,
},
["Coprispalle da Apprendista"] = {
229663,
},
["Tonaca da Apprendista"] = {
229664,
},
["Bruciatura Vesti"] = {
229666,
230961,
230963,
},
["Protezione Telemantica"] = {
229667,
},
["Remove Dummy Aura"] = {
229675,
},
["Immolazione Gioiosa"] = {
229679,
229680,
229682,
229683,
229943,
229949,
},
["Cucciolo di Piumaribelle"] = {
229687,
237356,
237359,
},
["Ping Medivh"] = {
229688,
},
["Unghiata"] = {
229692,
256337,
257258,
277623,
316511,
328291,
330399,
340627,
392466,
428669,
429932,
434526,
437289,
437829,
448818,
450188,
458361,
1219383,
},
["Zanna Velenosa"] = {
229693,
265722,
308949,
389515,
432030,
1254032,
1299187,
},
["Nightborne Arcane Beam (Cosmetic)"] = {
229695,
},
["Covatura Piumaribelle"] = {
229699,
},
["Spawn Hologram"] = {
229702,
},
["Salvataggio Wienhaus"] = {
229707,
229708,
},
["Extend Hatchling Duration"] = {
229709,
},
["Tonfo di Scuoiatura"] = {
229710,
},
["Seguace: Moroes"] = {
229712,
},
["Individua Essenza"] = {
229713,
},
["Teletrasporto Beni"] = {
229718,
},
["Assaltatore in Mischia"] = {
229721,
},
["AdE"] = {
229722,
},
["End Ritual Ping"] = {
229724,
},
["Dummy Ping - Vignette 1"] = {
229727,
},
["Ritual 1 Complete Ping"] = {
229728,
},
["Ritual 2 Complete Ping"] = {
229729,
},
["Piazzamento Formaggio"] = {
229732,
},
["Pugno Demoniaco Esplosivo"] = {
229733,
},
["Piazzamento Arrosto"] = {
229734,
},
["Sonny/Wes Slain"] = {
229736,
},
["Cascata di Stelle"] = {
229738,
229739,
229740,
229741,
423617,
1271206,
},
["Cancello di Vilfuoco"] = {
229742,
245590,
},
["Canalizzazione Energia della Terra"] = {
229748,
},
["Scudo della Porta dell'Incursione"] = {
229749,
},
["Scudo ad Arco Fortificato"] = {
229750,
},
["Nullificazione Arcana"] = {
229751,
},
["General Zeonar Spawn"] = {
229752,
},
["Portale della Carica"] = {
229753,
},
["Teletrasporto: Cittadella Violacea"] = {
229754,
},
["Avviso Incantesimo"] = {
229757,
229758,
229759,
229760,
229761,
229762,
229763,
229764,
268942,
327415,
},
["Trolling Them - Kill Credit"] = {
229765,
},
["Programmazione Difettosa"] = {
229768,
229769,
229770,
229821,
},
["Gemma Infusa d'Ombra"] = {
229771,
},
["Gemma Infusa di Fuoco"] = {
229772,
},
["Gemma Infusa d'Arcano"] = {
229773,
},
["Guardia Cittadina Volontaria"] = {
229774,
231163,
231193,
},
["Gemma Infusa di Gelo"] = {
229777,
},
["Poltiglia del Servitore"] = {
229797,
},
["Espulsione del Servitore"] = {
229802,
},
["Balzo Celeste: Helheim"] = {
229808,
236618,
},
["Dardo del Servitore"] = {
229809,
271143,
},
["Aura: 7.2 Helheim"] = {
229810,
},
["Raffica di Dardi del Servitore"] = {
229812,
},
["Ombra Attivata"] = {
229815,
},
["Esplosione del Servitore"] = {
229816,
},
["Fuoco Attivato"] = {
229817,
},
["Arcano Attivato"] = {
229818,
},
["Gelo Attivato"] = {
229819,
},
["Cassa Scheggiante"] = {
229820,
229966,
},
["Forza di Volontà Selvaggia"] = {
229822,
},
["Boost 2.0 [Mage|Frost] - Watch for Flurry and  Brainfreeze"] = {
229823,
},
["Boost 2.0 [Mage|Frost] - On Flurry with Brainfreeze"] = {
229824,
},
["Salvataggio Rifugiato"] = {
229827,
229909,
229916,
229919,
},
["Creazione Missili"] = {
229828,
},
["Volo: Forte Corvonero"] = {
229829,
229844,
229879,
233668,
},
["Vino Piazzato"] = {
229830,
},
["Carne Piazzata"] = {
229831,
234066,
},
["Formaggio Piazzato"] = {
229832,
},
["Attivazione Aracnodrone"] = {
229833,
},
["Sporco d'Olio"] = {
229835,
229867,
229868,
},
["Fluido del Servitore"] = {
229836,
229869,
229870,
},
["Grossi Raggi Rossi"] = {
229837,
229871,
229872,
},
["Raggio della Morte Arcano"] = {
229838,
},
["Refugee Tracker Aura"] = {
229839,
},
["Cancel One Refugee Tracker Aura"] = {
229840,
},
["Rompicapo Fallito"] = {
229841,
},
["Moroes Intro"] = {
229842,
},
["Calcio Turbinante"] = {
229843,
229851,
},
["Cannoni Antiaerei"] = {
229845,
229846,
},
["Moroes Ability Callout Coat Check"] = {
229847,
229848,
},
["Moroes Ability Callout Ghastly Purge"] = {
229849,
229850,
},
["Set: Armatura dei Defias Annerita"] = {
229863,
},
["Momento Zen"] = {
229865,
229866,
},
["Camera Shake Test"] = {
229873,
229874,
},
["Globo Zen"] = {
229878,
229884,
},
["Balzo Sfregiante"] = {
229888,
229890,
},
["Frammento Distrutto"] = {
229894,
},
["Gracchio d'Avvertimento"] = {
229895,
},
["Abandon"] = {
229898,
229921,
},
["Evocazione: Arma"] = {
229903,
},
["Challenger's Triumph"] = {
229907,
},
["Rissa: Zuffa dei Cantaguerra"] = {
229908,
},
["Soul Harvest Visual"] = {
229911,
},
["Khadgar è Qui!"] = {
229913,
229914,
},
["Tormento Infernale"] = {
229917,
},
["Sentiero della Disperazione"] = {
229918,
229926,
},
["Difese Temporali"] = {
229920,
},
["Lunelli Earth/Wind Channel"] = {
229922,
},
["Squartamento d'Artiglio"] = {
229923,
263852,
},
["Trasfusione d'Energia"] = {
229928,
},
["Force Reaction 1"] = {
229930,
},
["Teletrasporto: Indietro a Dopo l'Assedio di Khadgar"] = {
229931,
},
["Punte Bruciate"] = {
229934,
},
["Progression Conversation"] = {
229935,
},
["Carta Rissa: Guardiano del Dolore"] = {
229936,
},
["Marker"] = {
229939,
},
["Piazzamento Sigillo"] = {
229941,
},
["Speciale di Oculeth"] = {
229942,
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
["Intervallo"] = {
229958,
415347,
415348,
415350,
415351,
415353,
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
["Protetto da Khadgar"] = {
229964,
},
["Evocazione: Scudo"] = {
229965,
},
["Passa il Globo!"] = {
229977,
229978,
},
["\"Mother's Orders\" Complete"] = {
229979,
},
["General Trigger 10 to Khadgar"] = {
229981,
},
["Console della Legione"] = {
229982,
229986,
},
["Fiamme Incandescenti"] = {
229983,
229984,
229985,
},
["Globo Passato"] = {
229987,
},
["Piastrella Infuocata"] = {
229988,
229989,
},
["Corno di Helya"] = {
229991,
233883,
233975,
233980,
233984,
240186,
},
["Controllo Vilmortaio"] = {
229995,
},
["Risata Isterica"] = {
229998,
302181,
},
["Nebbie del Richiamo"] = {
229999,
279731,
},
["Richiamo Prigionieri"] = {
230000,
230106,
},
["Azzoppamento Fiammeggiante"] = {
230002,
},
["Controllo Scudo Attivo"] = {
230004,
230006,
230053,
},
["Vildivoramento"] = {
230008,
230009,
230845,
230848,
230971,
230973,
},
["Garrota Crudele"] = {
230011,
},
["Inerme"] = {
230013,
},
["Espulsione Prigionieri"] = {
230014,
},
["Zeppelin Gratis!"] = {
230018,
},
["Imp Mother Spawn Spell"] = {
230021,
},
["Bevande Gratis!"] = {
230023,
},
["Pozioni Gratuite!"] = {
230025,
},
["Spirito Guaritore del Combattente"] = {
230027,
},
["Incentivo alla Partecipazione Finanziaria"] = {
230029,
},
["Suono Campanella dei Servitori"] = {
230030,
},
["Combattimenti Casuali"] = {
230033,
},
["Piaga Instabile"] = {
230034,
230096,
230097,
},
["Ombra Instabile"] = {
230035,
},
["Arrival Conversation"] = {
230037,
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
["Lama della Forza"] = {
230050,
},
["Dummy Ping Silgryn and Kal"] = {
230051,
},
["Lancia d'Energia"] = {
230057,
},
["Frenesia del Falcosauro"] = {
230059,
230400,
},
["Remo di Barca"] = {
230062,
},
["Muco d'Ombra"] = {
230066,
230067,
},
["Evocazione: Prigioniero Nobile Oscuro"] = {
230071,
230099,
},
["Cucciolo di Piumanevosa"] = {
230073,
230433,
},
["Cucciolo di Beccotruce"] = {
230074,
230434,
},
["Cucciolo di Grinfiafina"] = {
230075,
230435,
},
["Cucciolo di Scrutasangue"] = {
230076,
230437,
},
["Completamento Obiettivo Invasione"] = {
230077,
},
["Nullificazione"] = {
230083,
230094,
230098,
230115,
313460,
1279657,
},
["Stabilizzazione Fenditura"] = {
230084,
230086,
230089,
230258,
},
["Rinvigorito"] = {
230087,
1249105,
1292191,
},
["All'Interno del Santuario"] = {
230092,
},
["Evocazione: Vilcristallo"] = {
230093,
230111,
230112,
230192,
},
["[DNT] Cosmetic - Heart State - Love Canoe - Periodic"] = {
230095,
},
["Apprendi Cucciolo di Piumanevosa"] = {
230100,
},
["Campanella della Cena"] = {
230101,
239990,
265407,
345553,
},
["Evocazione: Recupero Gondola"] = {
230107,
},
["Apprendi Cucciolo di Grinfiafina"] = {
230108,
},
["Apprendi Cucciolo di Beccotruce"] = {
230109,
},
["Apprendi Cucciolo di Scrutasangue"] = {
230110,
},
["Apprentice Aggro"] = {
230113,
},
["Uccisione Eroe di Ogrewatch"] = {
230116,
},
["Ping Crystal"] = {
230117,
},
["Portale Attivato"] = {
230119,
1242877,
},
["Famiglio del Guardiano"] = {
230121,
230166,
},
["Wardens: Intro Conversation (Falcosaurs)"] = {
230126,
},
["Wardens: Outro Conversation (Falcosaurs)"] = {
230137,
},
["Sorpresa"] = {
230138,
1222228,
},
["Tiro dell'Idra"] = {
230139,
230143,
232753,
240427,
242997,
},
["Precaricamento Fase Personale"] = {
230145,
473639,
},
["Chiusura Fase Personale"] = {
230147,
},
["Custode Leale"] = {
230155,
},
["Imp Mother Trigger"] = {
230158,
},
["Affondo di Potere"] = {
230160,
},
["Evocazione: Imp dell'Orda"] = {
230163,
230164,
230165,
230351,
230359,
236681,
242995,
242998,
242999,
243000,
243001,
},
["Aura oggetto"] = {
230167,
},
["Inizializzazione Prova"] = {
230193,
230492,
},
["Acque Oscure"] = {
230197,
},
["Sonno del Falcosauro"] = {
230200,
},
["Peso del Dolore"] = {
230201,
230214,
234747,
},
["Hexagon Spell FX"] = {
230204,
},
["Kill Credit: Portal Activated"] = {
230205,
},
["Vilpotenziato"] = {
230217,
235186,
239495,
},
["Mago Minato"] = {
230220,
},
["Mana Assorbito"] = {
230221,
},
["No Falcosaur Quest Aura"] = {
230230,
},
["Oro dei Combattenti"] = {
230231,
},
["General Trigger 1 On Falcosaur"] = {
230233,
},
["General Trigger 2 On Falcosaur"] = {
230234,
},
["General Trigger 3 On Falcosaur"] = {
230235,
},
["Morsonero"] = {
230237,
230238,
},
["Kill Credit: Nightborne Prisoner"] = {
230243,
},
["Mietitura Arcana"] = {
230244,
232665,
232667,
},
["Coalescenza Anime"] = {
230247,
},
["Corruzione d'Ombra"] = {
230248,
456718,
},
["Borsellino dello Sfidante"] = {
230250,
},
["Anima Coalescente"] = {
230251,
230254,
},
["Wounded Druid - Credit Aura"] = {
230253,
},
["Wounded Druid - Kill Credit"] = {
230256,
},
["Slancio Aereo"] = {
230263,
230346,
232039,
245072,
245074,
320535,
471074,
},
["Creazione Rubino di Roccianera"] = {
230264,
},
["Corsa di Rovotorto"] = {
230272,
},
["Profondità Oscure"] = {
230273,
230274,
240273,
240274,
292127,
},
["Manipolazione delle Linee di Faglia"] = {
230275,
},
["Fauci degli Abissi"] = {
230276,
240275,
},
["Intro Conversation Cover"] = {
230283,
230428,
231364,
},
["Outro Conversation Cover"] = {
230284,
230432,
231368,
},
["Pelle di Lava"] = {
230286,
},
["Difensori"] = {
230287,
},
["Vilplaccatura"] = {
230289,
},
["Trasporto Stellagosa"] = {
230291,
},
["Accensione Campi Energetici"] = {
230293,
230453,
230454,
230455,
230456,
},
["Sfarzo di Braci Fiammeggianti"] = {
230295,
},
["[DND] Ring"] = {
230296,
230299,
230300,
230301,
230302,
230303,
230304,
230305,
230306,
230307,
230308,
230309,
230310,
230311,
230312,
230313,
230314,
230315,
230316,
230317,
230318,
230319,
230320,
281099,
290802,
290809,
296124,
296125,
296130,
296131,
319477,
319478,
319479,
319480,
319482,
319483,
319484,
319485,
},
["Assaltatore a Distanza"] = {
230322,
},
["Guaritori"] = {
230325,
},
["Boss Doppio"] = {
230326,
},
["Campo Energetico Negativo"] = {
230328,
},
["Cavalleria"] = {
230332,
},
["Ritorno alla Posizione di Partenza"] = {
230334,
},
["CC"] = {
230335,
},
["Ping Ship"] = {
230337,
},
["Cometa Dirompente"] = {
230339,
230345,
232249,
232254,
233024,
244548,
244580,
244581,
244582,
},
["Ibrido"] = {
230340,
},
["Vilpozza"] = {
230348,
233294,
233596,
233597,
234330,
236969,
236971,
252170,
},
["Talon's Vengeance Intro Complete"] = {
230349,
},
["Furia di Agatha"] = {
230350,
242878,
242879,
242880,
242885,
},
["Boss RP Convo Cover"] = {
230353,
},
["Set Self to Battleship Phase"] = {
230354,
},
["Fire RP Conversation"] = {
230355,
},
["Artiglio d'Avorio"] = {
230357,
},
["Folgore Tonante"] = {
230358,
230360,
230362,
},
["Vehicle Seat Cosmetic"] = {
230361,
},
["Proiettore Barriera"] = {
230366,
230369,
},
["Recinzione Arcana"] = {
230371,
231948,
231968,
231969,
},
["Ipersalto"] = {
230373,
230374,
},
["Dardo Lamentoso"] = {
230377,
},
["Tabellone di Mago Minato"] = {
230378,
},
["Grido"] = {
230379,
251719,
256526,
262668,
270722,
274299,
316853,
370225,
397216,
466716,
1214144,
1214213,
},
["Marchio della Preda"] = {
230381,
282208,
282209,
322561,
322565,
322570,
468370,
468371,
1231992,
},
["Caccia Fruttuosa"] = {
230382,
},
["Fame Logorante"] = {
230384,
230855,
230920,
234459,
234661,
467237,
467239,
},
["Costruzione Nido"] = {
230387,
},
["Coprispalle di Phloem"] = {
230388,
},
["Create Mantle"] = {
230395,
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
["Vincitore"] = {
230406,
230448,
230449,
230450,
230451,
249868,
255320,
255335,
320672,
369809,
369810,
412514,
},
["Missioni Mondiali degli Helarjar"] = {
230408,
},
["Trasformazione Havi"] = {
230410,
},
["Apparizione Portatore di Rune"] = {
230415,
},
["Legion Invasion Spawn (Imp)"] = {
230417,
},
["Balzo di Vallebruma"] = {
230424,
230425,
},
["Amante Geloso"] = {
230436,
},
["Punta Infernale"] = {
230439,
233019,
233021,
233050,
233055,
233514,
241872,
},
["Punto di Controllo"] = {
230440,
272975,
1285728,
},
["Scudiero Disciplinato"] = {
230443,
},
["Peone Disciplinato"] = {
230444,
},
["Ping Withered"] = {
230445,
231699,
},
["Piccolo Fallimento"] = {
230446,
},
["Creazione Coprispalle"] = {
230447,
},
["Ping Apprentice"] = {
230457,
},
["Avvio Partita a Mago Minato"] = {
230459,
230460,
230461,
230462,
230463,
293516,
},
["Scomposizione Puntascura"] = {
230467,
},
["Forgiatura Puntascura"] = {
230470,
},
["Kill Credit: Fel Energy expended"] = {
230473,
},
["Tracking Quest"] = {
230474,
230874,
230909,
230933,
231868,
231933,
231934,
232823,
247027,
247077,
247115,
247140,
247169,
247204,
247337,
277319,
277320,
277321,
277322,
277323,
277324,
277325,
277326,
277327,
277328,
277329,
277393,
277830,
277831,
277832,
277833,
277834,
277835,
277836,
277837,
277838,
277839,
277840,
277841,
277842,
277843,
277844,
277845,
277846,
277847,
277848,
277849,
277850,
277851,
277852,
277853,
277854,
277855,
277856,
277857,
277858,
277859,
277860,
277861,
278276,
332198,
332588,
343829,
343926,
343943,
350866,
350867,
350868,
350869,
350870,
357754,
359465,
403674,
403675,
430702,
438423,
438424,
438425,
438426,
438427,
438428,
438429,
438430,
438431,
438432,
438433,
470833,
},
["Tonaca di Raethas"] = {
230478,
},
["Barcaccia"] = {
230479,
230480,
230481,
230483,
},
["Colpo Roboante"] = {
230482,
},
["Distruzione Vilcristallo"] = {
230489,
},
["Creazione Tonaca"] = {
230490,
},
["Cappello di Lobos"] = {
230498,
},
["Benedizione della Purificazione"] = {
230499,
},
["Boost 2.0 - Default Talent Driver"] = {
230503,
},
["Draco Catturato"] = {
230506,
},
["Canalizzazione Arrogante"] = {
230507,
},
["Distruzione Vilcannone"] = {
230670,
242721,
},
["Esperimenti di Vilanima"] = {
230671,
},
["Evocazione: Avvizzito"] = {
230673,
230674,
230850,
230851,
230853,
230854,
231026,
231027,
231028,
231865,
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
["7.0 Professions - Fishing - Drop Fish"] = {
230773,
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
["Inizio Turno"] = {
230842,
230884,
230891,
},
["Inizio Esperimento"] = {
230843,
230969,
},
["Basilisco Massiccio dei Combattenti"] = {
230844,
},
["Monile da Scudiero Arrogante"] = {
230846,
},
["Monile da Peone Arrogante"] = {
230847,
},
["Creazione Cappello"] = {
230849,
},
["Fine Partita"] = {
230858,
369768,
},
["Experiment 1 Aura"] = {
230868,
},
["Vincoli Infernali"] = {
230869,
},
["Experiment 2 Aura"] = {
230870,
},
["Experiment 3 Aura"] = {
230871,
},
["Tempo Restante"] = {
230872,
230885,
230886,
230887,
231668,
232557,
293510,
452815,
},
["Torm Attack Door 2h"] = {
230873,
},
["Selezione Corretta"] = {
230877,
},
["Selezione Sbagliata"] = {
230878,
},
["Torm Attack Door 1h"] = {
230880,
},
["Esperimento Avanzato"] = {
230883,
},
["Pony Arrogante"] = {
230894,
},
["Vilanima"] = {
230901,
},
["Turno Vinto"] = {
230902,
},
["Lupo Arrogante"] = {
230904,
},
["Partita Completata"] = {
230907,
231959,
231960,
231961,
231962,
},
["Sparizione Tabellone"] = {
230908,
},
["Turno Fallito"] = {
230910,
},
["Conversation: Enter Survey Area"] = {
230918,
},
["Conversation: Survey Complete"] = {
230919,
},
["Credit - Apprentice Questioned"] = {
230921,
},
["Conversation: Experiments Complete"] = {
230922,
},
["Tempo bonus"] = {
230923,
},
["Credit - Kyla Questioned"] = {
230924,
},
["Credit - Elaine Questioned"] = {
230925,
},
["Credit - Girrum Questioned"] = {
230926,
},
["Credit - Ku'ash Questioned"] = {
230927,
},
["Credit - Wix Questioned"] = {
230928,
},
["Credit - Kimzi Questioned"] = {
230929,
},
["Credit - Neal Questioned"] = {
230930,
},
["Orb"] = {
230932,
},
["Tamburi della Montagna"] = {
230935,
230936,
230954,
230955,
},
["Disattivazione Cristalli"] = {
230937,
},
["Book"] = {
230940,
},
["Muuu"] = {
230942,
},
["Evocazione: Imp Servitore"] = {
230943,
230944,
},
["Richiamo del Servitore"] = {
230945,
274255,
274256,
},
["Sonda di Mana"] = {
230946,
230948,
},
["Buio Coprente"] = {
230950,
230959,
},
["Prereq - Xylem's Tower"] = {
230952,
},
["Fulmine di Faglia"] = {
230953,
},
["Corno di Toro"] = {
230957,
},
["Catene dell'Esilio"] = {
230958,
231147,
231155,
231157,
231158,
},
["Livello Bovino Segreto"] = {
230964,
230965,
},
["Permanent Feign Death (Burned, Fel, Drowned AnimKit)"] = {
230967,
},
["Esilio d'Ombra"] = {
230968,
232750,
},
["Resistenza al Vile"] = {
230970,
},
["Alacrità Temporale"] = {
230975,
252472,
},
["Canalizzazione Xylem"] = {
230977,
},
["Evocazione: Portale per il Livello Bovino"] = {
230979,
},
["Imp Dummy Aura"] = {
230983,
},
["Conteggio Imp"] = {
230984,
},
["Dummy Aura: ON A BOAT"] = {
230985,
},
["Entrata"] = {
230986,
353963,
354793,
370557,
1276102,
},
["Manafiera dell'Arcanista"] = {
230987,
},
["Scorpione da Guerra Malvagio"] = {
230988,
},
["Credit - Xylem Escapes"] = {
230991,
},
["Velo d'Ombra"] = {
230993,
230994,
230995,
230996,
231632,
239697,
},
["Occhiali da Vista di Faglia"] = {
230998,
},
["Vaso del Padrone"] = {
231000,
},
["Cosmetic Shadow Wrap Spawn Spell"] = {
231001,
},
["Artigli Uncinati"] = {
231003,
},
["Emanazioni Arcane"] = {
231005,
},
["Drop Coin"] = {
231012,
},
["Addestratore di Avvizziti"] = {
231014,
},
["Sacca Strappata di Provviste delle Mascotte"] = {
231015,
},
["Condor Albino"] = {
231017,
},
["Assalto Congelante"] = {
231029,
},
["Ricrescita Migliorata"] = {
231032,
},
["Cure Persistenti"] = {
231040,
},
["Scelta Incantesimo"] = {
231045,
},
["Fuoco Solare Migliorato"] = {
231050,
},
["Movimento Furtivo Migliorato"] = {
231052,
405834,
},
["Analisi Energia di Faglia"] = {
231062,
},
["Artigli Spietati"] = {
231063,
},
["Assalto di Macigni"] = {
231086,
231124,
},
["Distruzione Artefatto: Grinfiartiglio"] = {
231089,
},
["Evocazione: Avvizzito Resistente"] = {
231090,
231093,
},
["Demon Hunter Setup"] = {
231104,
},
["Tesori della Riva Dispersa"] = {
231115,
},
["Fiore Viola"] = {
231129,
},
["Borsettina"] = {
231142,
300933,
},
["Cucchiaio Sporco"] = {
231143,
},
["Denti Finti"] = {
231144,
},
["Vilaura dello Scudo"] = {
231145,
},
["Vilscudo della Creatura"] = {
231153,
},
["Salto in Cielo"] = {
231166,
231167,
231168,
231173,
231179,
},
["Languore Arcano"] = {
231174,
},
["Vilradiazione Inferiore"] = {
231186,
},
["Cannone di Vilfuoco"] = {
231187,
231189,
231216,
231217,
231218,
231219,
231220,
231221,
},
["Bendaggio Matriarca"] = {
231191,
231197,
231198,
231199,
},
["Evocazione: Invasore"] = {
231192,
},
["Soul Steal Cosmetic"] = {
231206,
},
["Comando Avvizziti"] = {
231207,
},
["Scatto Arcano"] = {
231208,
231209,
297909,
297910,
},
["Stato Runa Lunare"] = {
231210,
231236,
231239,
},
["Stato Runa dell'Ombra"] = {
231211,
231235,
231238,
},
["Vilrisucchio"] = {
231212,
231232,
231234,
231240,
234437,
},
["Cucciolo di Drago Fatato Solare"] = {
231215,
},
["Assalti a Cascata"] = {
231222,
231225,
231233,
231514,
231518,
},
["Ping Rune"] = {
231224,
243860,
},
["Scambio Runico"] = {
231227,
231237,
231246,
243858,
243864,
243867,
},
["TEMP - CHANGE ME"] = {
231241,
},
["Incantamento Rinforzante"] = {
231248,
},
["Rinforzo Arcano"] = {
231250,
},
["Runa dello Squarcio"] = {
231251,
},
["Meteora Arcana"] = {
231254,
231258,
231406,
231407,
231408,
},
["Has Minion"] = {
231259,
},
["Latte di Capra Inacidito"] = {
231260,
},
["Nebbia di Guerra"] = {
231275,
239469,
284312,
286851,
301197,
354076,
},
["Area Trigger Visual - Twilight's Hammer Vertical Portal Persistent"] = {
231276,
},
["Accept Cover"] = {
231289,
},
["Ping Arluelle"] = {
231292,
},
["Thalyssra and Arluelle Conversation"] = {
231294,
},
["Conchiglie"] = {
231301,
},
["Cassetta"] = {
231302,
},
["Anima della Seconda Vista"] = {
231306,
},
["Evocazione: Servitore d'Ossa"] = {
231312,
},
["Despawn Pet"] = {
231313,
},
["Sferza Arcanetica"] = {
231314,
231316,
},
["Compulsione Adulatoria"] = {
231315,
231331,
},
["Instakill Self"] = {
231320,
},
["Girocottero"] = {
231322,
238596,
},
["Tomo"] = {
231323,
433920,
433921,
433922,
434007,
434008,
434009,
434011,
434012,
434013,
434461,
},
["Pirosfera Definitiva"] = {
231324,
},
["Bile Caustica"] = {
231325,
231327,
275156,
275159,
275170,
},
["Ritrovamento Scheda Perforata"] = {
231326,
},
["Esplosione Terminale"] = {
231330,
231332,
231528,
},
["Rocca Celeste"] = {
231335,
},
["Vilimmersione"] = {
231336,
},
["Cavalcatura Fiera della Notte"] = {
231347,
},
["Punizione Radiante"] = {
231350,
231355,
},
["Scarica del Pozzo Oscuro"] = {
231352,
231737,
231741,
231742,
233545,
},
["Eco della Radiosità"] = {
231357,
},
["Trasformazione Valarjar"] = {
231360,
231451,
},
["Breaking Out: Hidden Kill Credits to Player on Login Area-Assigned Aura"] = {
231371,
},
["Potere del Gran Signore"] = {
231372,
},
["Evocazione: Cubo della Memoria"] = {
231375,
},
["Play Movie"] = {
231376,
231377,
231378,
231379,
231380,
293695,
342162,
382634,
382711,
382714,
382715,
},
["Assalto della Sentinella"] = {
231381,
273610,
278214,
278215,
424217,
424241,
},
["Castigo Divino"] = {
231383,
406155,
},
["Dardo Divino"] = {
231385,
251614,
},
["Attivazione Schiaffo del Tentacolo"] = {
231386,
},
["Soul Shield Prevention Aura"] = {
231387,
232760,
},
["_JKL - test merge"] = {
231389,
},
["Recisione del Vincolo"] = {
231391,
},
["Eruzione Ardente"] = {
231395,
233025,
381774,
},
["Aura Teletrasporto"] = {
231399,
231402,
},
["Teletrasporto: Terrazza di Lunavespro"] = {
231400,
231401,
},
["Anima Schiavizzata"] = {
231409,
},
["Piccolo Talismano della Vita"] = {
231415,
1239922,
1239923,
},
["Fendicarne Corrosivo"] = {
231416,
231417,
231418,
231420,
},
["Piccolo Talismano dell'Inerzia"] = {
231422,
1239917,
1239918,
},
["Talismano della Forza"] = {
231423,
1239915,
1239916,
},
["Talismano della Destrezza"] = {
231424,
1239913,
1239914,
},
["Anima di Larry"] = {
231425,
},
["Dragone delle Braci Infuocato"] = {
231428,
},
["Schianto di Fiamma"] = {
231431,
231441,
231446,
},
["Presagio Assassino di Lamaombra"] = {
231434,
240982,
},
["Gran Destriero Dorato del Gran Signore"] = {
231435,
241853,
},
["Forma di Gufo Alalunare dell'Arcidruido"] = {
231437,
241857,
243612,
243616,
243619,
243719,
},
["Tempesta Furente del Chiaroveggente"] = {
231442,
241852,
},
["Colpo Sprezzante"] = {
231448,
262684,
},
["Oro Anteprima Armatura"] = {
231449,
},
["Raffica Radiante"] = {
231452,
231455,
},
["Distruzione Spira del Dolore"] = {
231457,
},
["Grandinata"] = {
231464,
231467,
231469,
231552,
},
["Teletrasporto Elisande"] = {
231470,
},
["Raffica di Neve"] = {
231487,
},
["Harvester Spawn"] = {
231490,
},
["Spire of Woe - Damage Effect"] = {
231492,
231517,
},
["Class Hall - Brawlers - Fight 01 - Overmax Reward Credit"] = {
231494,
},
["Schiavizza Anima"] = {
231497,
233874,
240235,
},
["Raggio della Spira del Dolore"] = {
231498,
231516,
},
["Gran Talismano del Serpente"] = {
231502,
1239909,
1239911,
},
["Gran Talismano dell'Animoso"] = {
231503,
1239903,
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
["Boost Experience - Gryphon Safety Timer"] = {
231511,
},
["Boost Experience - Gryphon Safety Timer - Teleport"] = {
231515,
},
["Conversation: Nerus Appears"] = {
231520,
},
["Armor Cosmetic Spawn-In"] = {
231521,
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
["Palla Viola"] = {
231529,
},
["Runa della Tortura"] = {
231531,
},
["Dardo Folgorante"] = {
231532,
463800,
463803,
470056,
470064,
470129,
474712,
},
["Legion Invasion Spawn"] = {
231533,
1241366,
},
["Distruzione Runa"] = {
231534,
},
["Assalto del Castigo"] = {
231535,
},
["Temp Cutscene"] = {
231536,
234237,
326547,
326550,
},
["Force Reaction Demons"] = {
231537,
},
["Filo Esplosivo"] = {
231539,
231540,
231553,
247955,
247962,
248237,
1242834,
},
["Fuga Curativa Migliorata"] = {
231546,
},
["Lama Divina"] = {
231547,
251605,
},
["Arpione Migliorato"] = {
231550,
},
["Long Range Trigger"] = {
231557,
},
["Rottura Concentrazione"] = {
231559,
231563,
231920,
243820,
243821,
243822,
},
["Helyatosi"] = {
231561,
235130,
},
["Progress Update"] = {
231566,
},
["Kro'nak Appears"] = {
231569,
},
["Soffio del Draco"] = {
231570,
231571,
231572,
231573,
231574,
231575,
},
["Scultoreo"] = {
231576,
231591,
231597,
231599,
285948,
},
["Teletrasporto: Spedizione (RI)"] = {
231585,
232526,
232536,
233379,
233380,
234517,
306975,
324186,
337212,
361511,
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
["Victoire Intro Conversation"] = {
231593,
},
["Posizionamento Offerta"] = {
231600,
1239490,
},
["AI Cast - Placing Offering"] = {
231601,
},
["Vivificazione Migliorata"] = {
231602,
},
["Ch 5 Intro Event Complete"] = {
231607,
231693,
},
["Cosmetic - lift off"] = {
231613,
},
["Evocazione: Karam"] = {
231614,
231615,
},
["Congedo: Karam"] = {
231616,
},
["Attivazione Caduta Lenta"] = {
231617,
},
["Minacce Nascoste"] = {
231621,
},
["Shot Taken Marker"] = {
231624,
},
["Sound Wave Trigger"] = {
231625,
},
["Bonus Armatura da Torso"] = {
231626,
},
["Corno dei Dragoni del Gelo"] = {
231628,
231629,
363344,
},
["Vai coi Bassi!"] = {
231631,
231662,
},
["Fonte dell'Essenza"] = {
231633,
353937,
},
["A Segno"] = {
231636,
},
["Set: Paramenti del Defunto Prescelto"] = {
231638,
231671,
231672,
231673,
},
["Creazione Manifesto"] = {
231641,
},
["Torre Splendente"] = {
231642,
},
["Drop the Bass! Trigger"] = {
231643,
},
["Simulazione Vita"] = {
231649,
231734,
233144,
},
["Dunk Range Trigger"] = {
231650,
},
["Schiacciata"] = {
231651,
},
["[DNT] Harbor Nightborne At Attention"] = {
231654,
},
["Long Range Override"] = {
231658,
},
["Dunk Range Override"] = {
231660,
},
["Progetto di Vita"] = {
231664,
231936,
231983,
232008,
232009,
},
["Rozzeleth è Vicino"] = {
231666,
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
["Scatto Migliorato"] = {
231691,
},
["RP Seen"] = {
231697,
},
["Anime Crescenti"] = {
231700,
},
["Elementi del Fuoco"] = {
231704,
},
["Ari Event"] = {
231706,
},
["Arcane Beam (Cosmetic)"] = {
231707,
},
["Taglio Rovente"] = {
231708,
},
["Sound Wave Passive"] = {
231711,
},
["Drop the Bass! Passive"] = {
231713,
},
["Dispersione Energia del Fuoco"] = {
231717,
237279,
},
["Nervi Sopiti"] = {
231719,
},
["Ispezione Sfera della Chiaroveggenza"] = {
231720,
},
["Vita Simulata"] = {
231724,
231767,
232355,
232362,
232363,
232365,
232366,
232367,
232369,
232370,
234172,
},
["Teleport from Huln Flashback"] = {
231726,
},
["Evocazione: Boss Assassino"] = {
231728,
},
["Fumo Disorientante"] = {
231730,
},
["Ping Karam - Assassin Boss"] = {
231733,
},
["Divoramento Anima"] = {
231735,
240013,
240014,
240019,
304254,
334884,
},
["Ping Karam - Run to Broken Shore"] = {
231739,
},
["Nightborne Soulstone Fel - Imprisoned"] = {
231745,
},
["Venti Arcani"] = {
231747,
231759,
},
["In Attesa di Giudizio"] = {
231751,
},
["Portale: Riva Dispersa"] = {
231757,
1264183,
},
["Remind Player"] = {
231758,
},
["Pronto per la Riva Dispersa"] = {
231760,
},
["Dissolvimento Rune"] = {
231761,
},
["Portal: The Broken Shore (Teleport)"] = {
231762,
},
["Portal Effect: The Broken Shore"] = {
231763,
},
["Sensori di Precisione"] = {
231764,
},
["Acque Fradice"] = {
231768,
},
["Scudo Infernale"] = {
231769,
},
["Blackfeather Messenger Kill Credit"] = {
231776,
},
["Polpetta Affamato"] = {
231779,
231782,
},
["Sciame di Alavile"] = {
231781,
},
["Kill Phase"] = {
231783,
244525,
},
["Tonico \"Kuratutto\" dei F.lli Corona"] = {
231784,
},
["Tiro in Schiacciata"] = {
231789,
},
["Conflagrazione Migliorata"] = {
231793,
},
["Ondata di Fuoco 01"] = {
231797,
},
["kill credit"] = {
231798,
},
["Messaggio di Ly'leth 1"] = {
231801,
},
["Messaggio di Ly'leth 2"] = {
231802,
},
["Messaggio di Ly'leth 3"] = {
231803,
},
["Messaggio di Ly'leth 4"] = {
231804,
},
["Ondata di Fuoco 02"] = {
231805,
},
["Ondata di Fuoco 03"] = {
231806,
},
["Ondata di Fuoco 04"] = {
231807,
},
["Ondata di Fuoco 05"] = {
231808,
},
["Risucchio della Memoria"] = {
231810,
},
["Summon Fire Elemental - Wave 01"] = {
231812,
},
["Palla Verde"] = {
231813,
},
["Palla Arancione"] = {
231814,
},
["Affogamento Cultista"] = {
231815,
},
["Trascinamento Cultista"] = {
231816,
},
["Summon Effect"] = {
231818,
},
["Judgment Awaits: Creature Invis"] = {
231819,
},
["Levia Location Credit"] = {
231820,
},
["Levia Information  Credit"] = {
231821,
},
["Ping Karam - Run to 3rd Loc"] = {
231826,
},
["Lama dell'Ira"] = {
231832,
281178,
},
["Piazzamento Bomba Arcana"] = {
231839,
231840,
},
["Arte della Guerra"] = {
231843,
267344,
317912,
406064,
406086,
1299636,
},
["Giocattolo di Guarm"] = {
231846,
235900,
},
["Utilizzo Gemma"] = {
231849,
},
["Caduta Dimensionale"] = {
231851,
},
["Teleport - Violet Citadel"] = {
231855,
},
["Teleport - Twisting Nether"] = {
231857,
237663,
},
["Eruzione Tetra"] = {
231862,
231863,
},
["Gemma Attivata"] = {
231864,
232268,
232269,
232270,
},
["Protezione Avvizziti"] = {
231866,
},
["Fuoriuscita Spiacevole"] = {
231867,
231875,
231879,
231884,
},
["Vincolo dello Sgugga"] = {
231869,
},
["Rilascio Osso"] = {
231874,
231913,
232036,
235737,
},
["Dispersing Fire Energy - Fire Beam"] = {
231877,
},
["Teleport - New Dalaran"] = {
231880,
},
["Teleport - Broken Shore"] = {
231882,
},
["Trasformazione Vilfrenetica"] = {
231897,
},
["Fire Disc - Uninteractible Effect"] = {
231898,
},
["Bocca Secca"] = {
231901,
242395,
},
["Cambi d'Umore"] = {
231903,
231905,
},
["Spazzata di Polpetta"] = {
231908,
},
["Rimozione Elementi dell'Applicazione di Fuoco"] = {
231909,
},
["Folgore Prismatica"] = {
231914,
},
["Permanent Feign Death (Arcane Burned v2)"] = {
231918,
},
["Scudo della Mina"] = {
231919,
},
["Impianti Oculari"] = {
231921,
},
["Summon Fire Elemental - Wave 02"] = {
231922,
},
["Teletrasporto Demone"] = {
231927,
465783,
},
["Scintilla di Mana"] = {
231939,
},
["Scintillio"] = {
231940,
231965,
355641,
370821,
1231309,
},
["Potenziamento Portale"] = {
231942,
334994,
353540,
358684,
},
["Condensatore ad Arco Fluttuante"] = {
231943,
},
["Piazzamento Disintegratore"] = {
231944,
},
["Arco Inferiore"] = {
231945,
},
["Arco Piatto"] = {
231946,
},
["Arco Superiore"] = {
231947,
},
["Azsuna 03 - Update"] = {
231949,
},
["Arinor Appears"] = {
231951,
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
["7.1.5 Class Hall - Brawlers - Fight One Success - Kill Credit"] = {
231964,
},
["Scatola Celeste"] = {
231970,
281846,
},
["Evocazione: Disco del Fuoco"] = {
231972,
},
["Evocazione: Disco del Gelo"] = {
231973,
},
["Evocazione: Disco Arcano"] = {
231974,
},
["Class Hall - Brawlers - Fight 02 - Overmax Reward Credit"] = {
231979,
},
["Accelerazione Temporale"] = {
231980,
279067,
363379,
376908,
383418,
396195,
396204,
403912,
405671,
417581,
467768,
1230571,
},
["Barriera Arcana del Ripristino"] = {
231982,
},
["Pendente di Vilpietra"] = {
231984,
},
["Elementi Arcani"] = {
231986,
},
["Arcane Disc - Uninteractible Effect"] = {
231987,
},
["Rimozione Elementi dell'Applicazione Arcana"] = {
231988,
},
["Distruzione Sacra"] = {
231989,
232001,
},
["Class Hall - Brawlers - Fight 03 - Overmax Reward Credit"] = {
231991,
},
["Elementi del Gelo"] = {
231992,
},
["Frost Disc - Uninteractible Effect"] = {
231993,
},
["Rimozione Elementi dell'Applicazione di Gelo"] = {
231994,
},
["Glifo - Destriero Fidato"] = {
231996,
232275,
},
["Acciaio Fidato"] = {
231997,
},
["Abrasione Scheggiata"] = {
231998,
},
["Class Hall - Brawlers - Fight 04 - Overmax Reward Credit"] = {
232002,
},
["Cancel Design Life"] = {
232005,
},
["Class Hall - Brawlers - Intro - Reward Credit"] = {
232010,
},
["Summon Fire Elemental - Wave 03"] = {
232011,
},
["Summon Fire Elemental - Wave 04"] = {
232012,
},
["Volo: Mardum"] = {
232013,
},
["Summon Fire Elemental - Wave 05"] = {
232022,
},
["Mantello delle Rune Scintillanti"] = {
232025,
241048,
241062,
},
["Ondata di Gelo 01"] = {
232029,
},
["Ondata di Gelo 02"] = {
232030,
},
["Ondata di Gelo 03"] = {
232031,
},
["Ondata di Gelo 04"] = {
232032,
},
["Ondata di Gelo 05"] = {
232033,
},
["Dispersione Energia del Gelo"] = {
232034,
237283,
},
["Campo di Lancio"] = {
232041,
245081,
},
["Risolutezza Eroica"] = {
232043,
},
["Osso Scheggiante"] = {
232048,
232050,
},
["Presa Appestata"] = {
232051,
232052,
232053,
},
["Muro d'Energia"] = {
232058,
},
["Pavimento Energetico"] = {
232059,
},
["Potenziamento Sacro"] = {
232067,
},
["Spirito Liberato"] = {
232069,
263291,
},
["Libro su Scaffale"] = {
232070,
},
["Libro Troppo Grande"] = {
232071,
},
["Terrie - Decal Test"] = {
232081,
},
["Attivazione Segnalatore a Impulsi di Faglia"] = {
232082,
},
["Scaffali"] = {
232083,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 01"] = {
232088,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 02"] = {
232089,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 03"] = {
232090,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 04"] = {
232091,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 05"] = {
232092,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 06"] = {
232093,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 07"] = {
232094,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 08"] = {
232095,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 09"] = {
232096,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 10"] = {
232097,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 11"] = {
232098,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 01"] = {
232099,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 02"] = {
232100,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 03"] = {
232101,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 04"] = {
232102,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 05"] = {
232103,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 06"] = {
232104,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 07"] = {
232105,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 08"] = {
232106,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 09"] = {
232107,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 10"] = {
232108,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 11"] = {
232109,
},
["Find Dash Target"] = {
232110,
},
["Consegna Frutto"] = {
232112,
},
["Assalti Incandescenti"] = {
232114,
335487,
},
["Portale delle Terre del Fuoco"] = {
232115,
232116,
232119,
232120,
},
["Current Complete Thalyssra Ping"] = {
232117,
},
["Crown Visual"] = {
232122,
},
["Hydmall Aggro VO"] = {
232131,
},
["Hyrja Aggro VO"] = {
232132,
},
["Trasformazione: Vile"] = {
232133,
232140,
},
["Diretto Sanguinario"] = {
232135,
},
["Forchette Sfolgoranti"] = {
232137,
232142,
232144,
},
["Spawn Rockcrawler Spider"] = {
232138,
},
["Summon Frost Elemental - Wave 01"] = {
232139,
},
["Sensi Demoniaci"] = {
232143,
},
["Abra Cadabra!"] = {
232153,
232154,
},
["Library Phase Area Trigger"] = {
232155,
},
["Servizio Spettrale"] = {
232156,
},
["Start Conversation: Fel Hammer in Trouble"] = {
232164,
},
["AI Cast - Illidari Gateway"] = {
232171,
},
["Carica del Berserk"] = {
232173,
},
["Scarica Gelata"] = {
232174,
},
["Waning Refuge Complete Conversation"] = {
232179,
},
["Investigate Ritual Credit"] = {
232181,
},
["Investigate Levia Notes Credit"] = {
232187,
},
["Investigate Succubi Book Credit"] = {
232188,
},
["Crystal Wave Event Credit"] = {
232189,
},
["_JKL - Targeting Test"] = {
232190,
},
["Ruggito del Comando"] = {
232192,
239425,
239426,
239427,
448847,
1300220,
1300229,
1300245,
},
["Evocazione: Elementali del Tempo Piccoli"] = {
232193,
232194,
},
["Proiettile d'Energia Strano"] = {
232195,
},
["Vilpolvere"] = {
232196,
},
["Calpestamento Berserk"] = {
232197,
232224,
},
["Blink Visual"] = {
232198,
},
["Teletrasporto: Sala delle Prove di Oculeth"] = {
232201,
},
["Evocazione: Curatore delle Maree"] = {
232204,
},
["Despawn Frost Elementals - Wave 01"] = {
232205,
},
["Taglio Demoniaco"] = {
232212,
},
["Soul Beam"] = {
232216,
232239,
},
["Soul Beam Trap"] = {
232218,
},
["Vilassalti"] = {
232220,
232221,
232223,
},
["Bollitura"] = {
232225,
411607,
},
["Refrigerazione"] = {
232226,
},
["Chiusura Fenditura Instabile"] = {
232228,
},
["Squartamento dello Spirito"] = {
232231,
232236,
232237,
1259255,
1273097,
1297110,
},
["Seppellimento"] = {
232238,
275166,
463196,
},
["Dominio Anima"] = {
232246,
},
["Chitarra a Dodici Corde"] = {
232247,
232592,
232596,
232597,
232598,
232599,
},
["Fuga: Esplosione Prigione Illidari"] = {
232248,
},
["Evocazione: Avvizzito Cattivo"] = {
232251,
},
["Scatto Preistorico"] = {
232252,
232261,
232267,
1259083,
1259085,
},
["Force Summoner To Summon Bad Withered"] = {
232253,
},
["Essenza Titanica"] = {
232255,
232258,
258040,
},
["Attacco di Vilmagia"] = {
232259,
},
["7.1 Suramar Chapter Quests"] = {
232262,
},
["Find Target Behind Player"] = {
232263,
},
["Dash Buff"] = {
232266,
},
["Sangue Vilcorrotto"] = {
232272,
},
["Ingranaggio in Senso Orario Motorizzato"] = {
232276,
},
["Ingranaggio in Senso Antiorario"] = {
232280,
},
["Teletrasporto: Elisande"] = {
232281,
232284,
},
["Ingranaggio in Senso Orario"] = {
232283,
},
["Frastornamento Preistorico"] = {
232285,
},
["Teletrasporto: Sale"] = {
232286,
232287,
},
["Determinazione Preistorica"] = {
232293,
},
["Trasporto: Occhio dell'Eternità"] = {
232296,
},
["Speak with Kalec Credit"] = {
232298,
},
["Distanza Visuale"] = {
232299,
},
["View Distance Cancel"] = {
232300,
},
["Prova del Prescelto"] = {
232301,
},
["Azsuna 04 - Update"] = {
232303,
},
["All'Interno"] = {
232304,
},
["Schiacciamento Abissale"] = {
232305,
232306,
1293959,
1293981,
},
["Conversation - Felsoul Experiments Intro"] = {
232311,
},
["Conversation: Nerus Champion"] = {
232312,
},
["Conversation - Felsoul Experiments Final"] = {
232313,
},
["V.O Controller"] = {
232314,
},
["Detonazione di Vilfiamma"] = {
232315,
233593,
},
["Sputo di Vilfiamma"] = {
232316,
232317,
232318,
232319,
232320,
},
["Tomo Diabolico Vincolante"] = {
232323,
},
["Vilcontagio"] = {
232326,
233070,
233074,
233376,
235860,
},
["Gate Siege - Intro"] = {
232328,
},
["Gate Siege - Intro, Clean Up"] = {
232329,
},
["Antica Fiamma"] = {
232332,
},
["Summon Frost Elemental - Wave 02"] = {
232335,
},
["Nato dalla Tempesta"] = {
232341,
},
["Totem del Flusso Curativo"] = {
232343,
232383,
232396,
},
["Totem della Protezione"] = {
232344,
232377,
},
["Totem dell'Invigorimento"] = {
232345,
232387,
},
["Raduno dei Kvaldir"] = {
232346,
},
["Evocazione: Kor'vas"] = {
232347,
},
["Kor'vas Spinarossa è Vicino"] = {
232348,
},
["Totem della Ferocia"] = {
232349,
232380,
},
["Evocazione: Vandel"] = {
232351,
},
["Dama S'theno"] = {
232353,
235506,
235507,
235508,
235509,
},
["Palla di Fuoco di Scott"] = {
232356,
},
["Pugno di Magma"] = {
232360,
298969,
298971,
338331,
372311,
372372,
393520,
393528,
},
["Esplosione di Fuoco di Scott"] = {
232372,
},
["Venti Pungenti"] = {
232373,
},
["Riflesso Oscuro"] = {
232374,
232386,
232388,
232389,
232390,
324094,
},
["Ondata Glaciale"] = {
232376,
},
["Armonia Astrale"] = {
232378,
},
["Osso Preferito di Guarm"] = {
232391,
232393,
},
["Summon Wave Event Controller"] = {
232395,
},
["Fiera delle Fiamme Primordiale"] = {
232405,
},
["Visuale di Legion"] = {
232407,
},
["Destriero dell'Ira Caotico del Signore del Fatuo"] = {
232412,
241851,
},
["Distruzione Linee di Faglia"] = {
232413,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 01"] = {
232424,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 02"] = {
232426,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 03"] = {
232427,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 04"] = {
232428,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 05"] = {
232429,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 06"] = {
232430,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 07"] = {
232431,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 08"] = {
232432,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 09"] = {
232433,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 10"] = {
232434,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 01"] = {
232436,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 02"] = {
232437,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 03"] = {
232438,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 04"] = {
232439,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 05"] = {
232440,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 06"] = {
232441,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 07"] = {
232442,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 08"] = {
232443,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 09"] = {
232444,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 10"] = {
232445,
},
["Assione Corrotto"] = {
232449,
232450,
232452,
},
["Suonare il Mrgrglhjorn"] = {
232454,
},
["Leave Seamless Instance"] = {
232456,
},
["Teletrasporto: Rocca della Notte"] = {
232457,
232539,
262338,
265577,
},
["Evocazione: Minerva"] = {
232458,
236456,
},
["Ping Mother"] = {
232459,
},
["Minerva è Vicina"] = {
232460,
},
["Disco Sospeso dell'Apprendista"] = {
232461,
},
["7.1 Raid Trial of Valor - Bonus Roll Loot - Boss 01"] = {
232462,
},
["7.1 Raid Trial of Valor - Bonus Roll Loot - Boss 02"] = {
232463,
},
["7.1 Raid Trial of Valor - Bonus Roll Loot - Boss 03"] = {
232464,
},
["7.1 Raid Trial of Valor - Bonus Roll Prompt - Boss 01"] = {
232466,
},
["7.1 Raid Trial of Valor - Bonus Roll Prompt - Boss 02"] = {
232467,
},
["7.1 Raid Trial of Valor - Bonus Roll Prompt - Boss 03"] = {
232468,
},
["Teletrasporto: Entrata Incursione"] = {
232470,
},
["Nighthold Conversation"] = {
232475,
},
["Play Scene 1"] = {
232480,
232486,
},
["Cancel Auras and Clean Up"] = {
232481,
},
["Camera 01 Aura - Graveyard"] = {
232487,
},
["Odio Oscuro"] = {
232488,
},
["Camera 02 Aura - North Road"] = {
232489,
},
["Increspatura Temporale"] = {
232491,
},
["Brian's LFG Dungeon Teleport"] = {
232492,
},
["Missile Area Trigger"] = {
232503,
},
["Evocazione: Torcia dell'Ombra"] = {
232505,
},
["Shadow Torch Area Trigger"] = {
232506,
},
["Ritrovamento Torce"] = {
232507,
},
["Missile Charge to Torch"] = {
232509,
},
["Play Scene 2"] = {
232515,
232516,
},
["Rianimazione di Daumyr"] = {
232517,
236415,
},
["Cancel Timer Bar"] = {
232518,
},
["Inseguitore dell'Abisso"] = {
232519,
},
["Get Player Unit"] = {
232522,
233508,
234363,
},
["Tartaruga da Guerra Malvagia"] = {
232523,
232525,
},
["Stelle Morenti"] = {
232546,
410544,
410559,
},
["Astromancer Stars Pre-Combat Visual [DO NOT TRANSLATE]"] = {
232550,
},
["Teleport from Ship [DNT]"] = {
232558,
234203,
},
["Backup if Quest Complete"] = {
232560,
},
["Minerva a Cavallo della Madre della Stirpe"] = {
232561,
},
["Play Scene 3"] = {
232562,
232563,
},
["Controllo Cannone della Fuoco Celeste"] = {
232564,
},
["Force Cast: Skyfire Deck Gun Check"] = {
232565,
},
["Raggio Incandescente"] = {
232569,
233295,
236880,
236885,
236955,
355495,
355496,
1253538,
1253539,
1253540,
1253541,
1253542,
1253543,
1253544,
1253908,
},
["Chiusura Porta"] = {
232575,
},
["Healing Flume Totem Channel Visual"] = {
232576,
},
["Invigorating Totem Channel Visual"] = {
232577,
},
["Totem of Ferocity Channel Visual"] = {
232578,
},
["Warding Totem Channel Visual"] = {
232579,
},
["Teletrasporto Odyn"] = {
232580,
232581,
},
["Teletrasporto Prescelto"] = {
232582,
232583,
},
["Play Scene 4"] = {
232589,
232590,
},
["Pronto per la Partenza"] = {
232595,
},
["Prisma dell'Anima degli Illidari"] = {
232607,
},
["Illidan Spawn Visual Helheim"] = {
232611,
},
["Galleggiante Pepe di Legno"] = {
232613,
},
["Visuale Prisma delle Anime"] = {
232616,
},
["Kor'vas sulla Balconata"] = {
232619,
},
["Kor'vas on Balcony Visibility - Cancel Aura"] = {
232620,
},
["Manomissione Frammento d'Anima"] = {
232626,
232627,
},
["Pet Battle Dungeon: Wailing Caverns"] = {
232629,
},
["Caduta Dimensionale Media"] = {
232630,
},
["Scenario: Wailing Critters"] = {
232631,
},
["Rain of Embers - Area Creator"] = {
232638,
},
["Travestimento: Manafiera"] = {
232641,
},
["Camuffamento Manafiera dell'Arcanista"] = {
232644,
},
["Roditore di Dimensioni Normali"] = {
232648,
},
["Stordimento del Frammento d'Anima"] = {
232651,
232655,
},
["Potere Fenomenale"] = {
232656,
267179,
280351,
361364,
},
["Teletrasporto: Vilmartello"] = {
232657,
},
["Una Notte a Karazhan"] = {
232663,
},
["Titolo di Direttore"] = {
232676,
},
["Ghost Equipment Cosmetic"] = {
232686,
},
["Ping Soul Well 0"] = {
232688,
},
["Ping Soul Well 1"] = {
232689,
},
["Ping Soul Well 2"] = {
232690,
},
["Ping Soul Well 3"] = {
232691,
},
["Ping Soul Well 4"] = {
232693,
},
["Ping Soul Well 5"] = {
232694,
},
["Ghost Beam Cosmetic"] = {
232695,
232715,
232716,
250528,
250625,
},
["Teletrasporto: Cortile"] = {
232702,
232703,
},
["Teletrasporto: Catacombe"] = {
232704,
232705,
},
["Trasformazione: Capoguerra"] = {
232710,
},
["Trasformazione: Necrolita"] = {
232711,
},
["Trasformazione: Stregone"] = {
232712,
},
["Trasformazione: Lupo"] = {
232713,
299823,
},
["Boss Vrykul Cavalca Draco"] = {
232714,
},
["Reverse Cast Ride"] = {
232720,
},
["Tornado Tagliente"] = {
232722,
232723,
232732,
234547,
234548,
234809,
234821,
},
["Bile Gassosa"] = {
232726,
},
["Cancello della Morte della Fossa di Saron"] = {
232727,
},
["Fauci Divoranti"] = {
232745,
232819,
232884,
232886,
233389,
234621,
244561,
247116,
247117,
247120,
287509,
},
["Richiamo di Sarukel"] = {
232746,
},
["Idracido"] = {
232754,
234332,
},
["Richiamo di Ossunet"] = {
232756,
},
["Richiamo di Vellius"] = {
232757,
},
["Mente Dominata"] = {
232759,
},
["Ping Dreadlord"] = {
232762,
},
["Riduzione Scudo dell'Anima"] = {
232763,
},
["Kill Credit - Entered Breach Portal"] = {
232766,
},
["Masquerade Completed - Criteria Check"] = {
232768,
},
["Vilpietra Rivendicata"] = {
232778,
232815,
232817,
},
["First Aid - Singed Note Credit"] = {
232783,
},
["First Aid - Singed Letter Credit"] = {
232784,
},
["First Aid - Singed Plea Credit"] = {
232785,
},
["First Aid - Fevered Note Credit"] = {
232786,
},
["First Aid - Fevered Letter Credit"] = {
232787,
},
["First Aid - Fevered Plea Credit"] = {
232788,
},
["First Aid - Fevered Prayer Credit"] = {
232789,
},
["First Aid - Fevered Request Credit"] = {
232790,
},
["First Aid - Crumpled Letter Credit"] = {
232791,
},
["First Aid - Crumpled Note Credit"] = {
232792,
},
["First Aid - Crumpled Request Credit"] = {
232793,
},
["First Aid - Bloody Letter Credit"] = {
232794,
},
["First Aid - Bloody Note Credit"] = {
232795,
},
["First Aid - Bloody Plea Credit"] = {
232796,
},
["First Aid - Bloody Prayer Credit"] = {
232797,
},
["First Aid - Bloody Request Credit"] = {
232799,
},
["Vilmalato"] = {
232812,
},
["Aura di Vilpietra"] = {
232813,
},
["7.0 Raid Nighthold - Determination Line Push Loot - Boss 06"] = {
232816,
},
["Scelgo Te!"] = {
232828,
232831,
},
["Reset Hati Appearance"] = {
232830,
},
["Strano Luccichio"] = {
232847,
},
["Saluto di Pugno"] = {
232854,
},
["Atterraggio Sicuro"] = {
232856,
338335,
},
["Assalto d'Ira"] = {
232858,
},
["Complete Flight - Speak Trigger"] = {
232862,
},
["Completamento Volo"] = {
232863,
232864,
},
["Clear Power Meter - Self"] = {
232865,
},
["Cracker"] = {
232867,
232871,
},
["Summon Fel Creep Area Triggers"] = {
232869,
},
["Teletrasporto: Riva Dispersa"] = {
232870,
234123,
},
["7.1 Raid Trial of Valor - Artifact Power - Boss 01"] = {
232873,
},
["Flare Gun - Aura"] = {
232874,
232875,
},
["Essenza di Niuzao"] = {
232876,
232877,
},
["Rimozione Cracker"] = {
232878,
},
["Divoramento Totale"] = {
232885,
240430,
240438,
243005,
},
["Wall Area Trigger"] = {
232887,
},
["Teletrasporto: Prova del Valore"] = {
232892,
},
["[DND] Cleanup"] = {
232895,
252318,
},
["Bombardamento di Vilfuoco"] = {
232898,
233743,
233751,
1297693,
1297694,
1297695,
},
["Screen Effect - Saturated"] = {
232900,
},
["Screen Effect - Night Vision"] = {
232901,
},
["Inchiostro Sudicio"] = {
232902,
232903,
232905,
232913,
232916,
232918,
233302,
234178,
},
["Occultamento Kor'vas"] = {
232904,
},
["Start Conversation: Stormstout Brewery in Trouble"] = {
232906,
},
["Nube di Nevealta"] = {
232907,
232908,
},
["Volo: Birrificio Triplo Malto"] = {
232910,
},
["[DNT] Arluelle Interact"] = {
232911,
},
["Inchiostro Disgustoso"] = {
232919,
},
["Cappello Rosso Generico di Grande Inverno"] = {
232920,
},
["Aliante: Birrificio Triplo Malto"] = {
232926,
},
["Boost 2.0 [Hunter|Survival] - Watcher"] = {
232927,
},
["Summon Tak-Tak's Kite (TO Stormstout Brewery Scenario)"] = {
232928,
},
["Set Spell Template"] = {
232953,
},
["Something's Not Quite Right Cleanup"] = {
232976,
},
["D'bynn"] = {
232980,
233541,
236560,
},
["Urto Verme Adacico"] = {
232981,
},
["Cappello della Festa della Birra"] = {
232983,
},
["Cosmetic - Magic Channel Omni"] = {
232992,
},
["Draw Power - Mythic - Clean Up"] = {
233002,
},
["Evocazione: Bottaio Pandaren"] = {
233014,
},
["Temp Fel Shader"] = {
233026,
},
["Mignolo Alzato"] = {
233027,
},
["Contenimento Cadavere"] = {
233029,
233033,
},
["7.1 PTR Only Suramar Catchup"] = {
233032,
},
["Fel-loc"] = {
233034,
233040,
233041,
233114,
237547,
},
["Fel-loc Hunter"] = {
233039,
},
["Evocazione: Murgulis"] = {
233047,
233049,
},
["Esplosione Porta del Birrificio"] = {
233051,
},
["[DNT] Quest Fix for Broken Warlock Dest Artifacts"] = {
233056,
},
["Incendio Infernale"] = {
233062,
233078,
233090,
},
["Fel-loc Hunter Flying"] = {
233063,
},
["Saluto del Campione"] = {
233069,
},
["Armatura Abrasiva"] = {
233071,
},
["Merluzzo Corrotto"] = {
233072,
},
["Tainted Cod Area Check"] = {
233073,
},
["Hide Ward A"] = {
233076,
},
["Ward Visual"] = {
233077,
},
["Ping Almai"] = {
233079,
},
["Distruzione!"] = {
233080,
},
["Goroth Spawn Aura"] = {
233081,
},
["Eye of Aman'thul Ward Tracing"] = {
233087,
},
["Legion Explode Spawn"] = {
233089,
},
["Parola d'Ombra"] = {
233095,
},
["Cura Sperimentale"] = {
233099,
233100,
233105,
233106,
},
["Pesce Individuato"] = {
233109,
},
["Rilascio Cibo di Murloc"] = {
233115,
233116,
},
["Promemoria Incerto"] = {
233117,
234814,
},
["Malfurion a Cavallo di Malorne"] = {
233118,
},
["Incendio Merluzzo Corrotto"] = {
233120,
},
["Apparizione Zemorath"] = {
233125,
},
["Trasformazione Mascotte"] = {
233130,
},
["Stoneclaw Totem Passive TEST"] = {
233131,
},
["Occhi del Triumvirato"] = {
233136,
},
["Tempestato di Idromele"] = {
233137,
233139,
},
["Missioni di Archeologia"] = {
233138,
233149,
},
["Light Beams"] = {
233143,
},
["Teletrasporto: Uscita Segreta"] = {
233151,
233152,
},
["Ping Naga Brute"] = {
233157,
},
["Seme dell'Oscurità"] = {
233164,
233248,
},
["Spawn Timer"] = {
233166,
},
["Mage - Follower Visibility Aura"] = {
233169,
},
["Spezzatura Mentale"] = {
233171,
233174,
233186,
233187,
233212,
},
["Evocazione: Birraia Almai"] = {
233172,
},
["Birraia Almai"] = {
233173,
},
["Ping Almai - Upstairs 1"] = {
233178,
},
["Strigliata"] = {
233179,
},
["Ping Almai - Upstairs 2"] = {
233180,
},
["Ping Almai - Downstairs 1"] = {
233181,
},
["Ping Almai - Downstairs 2"] = {
233182,
},
["Ping Almai - Stage 3 Door"] = {
233183,
},
["Ping Almai - Stage 3 Ready to Exit"] = {
233184,
},
["Prole di Gzzaj"] = {
233185,
233197,
233198,
233199,
},
["Consumo Idromele della Tempesta"] = {
233188,
233241,
},
["Ping Almai - Stage 3 Start"] = {
233189,
},
["Sommossa Demoniaca"] = {
233196,
233201,
233205,
233963,
236370,
243152,
243161,
243164,
243165,
243168,
},
["Dissolvenza d'Ombra"] = {
233206,
234705,
239428,
239429,
239454,
},
["Evocazione: Sigryn"] = {
233207,
233208,
240397,
240503,
},
["Meteore di Vilscheggia"] = {
233213,
235855,
247925,
},
["Meteora di Vilscheggia"] = {
233214,
233216,
235853,
235854,
247924,
247926,
1247011,
1270409,
},
["Ping Almai - Stage 4 Start"] = {
233215,
},
["Vilspuntone"] = {
233219,
243163,
},
["Retaggio di Skovald"] = {
233222,
},
["Gossip Option 1 Aura"] = {
233223,
},
["Inseguimento Orrorifico"] = {
233224,
233225,
233226,
233227,
236110,
236111,
},
["Spazzata Incandescente"] = {
233228,
},
["Rete dell'Assassino"] = {
233230,
},
["Carpa Koi di Falia"] = {
233232,
},
["Salto sulla Balconata"] = {
233233,
233238,
},
["Armato!"] = {
233239,
},
["Demon Spawn"] = {
233240,
},
["Tregua Temporanea"] = {
233251,
236683,
308828,
},
["Summon Fire Elemental Add - Wave 05"] = {
233252,
},
["Credit - Talk to Priestess"] = {
233262,
},
["Abbraccio dell'Eclissi"] = {
233263,
233264,
},
["Grazia di Aviana"] = {
233265,
},
["Pioggia di Zolfo"] = {
233266,
233285,
238587,
238588,
238659,
},
["Uninteractable Aura - Fire Boss"] = {
233267,
},
["Stella Frantumante"] = {
233269,
233272,
233274,
233279,
233281,
233289,
233290,
235943,
1265804,
},
["Screen Effect - Red"] = {
233271,
},
["Glifo - Bocciolo Crepuscolare"] = {
233275,
233278,
},
["Screen Effect - B&W"] = {
233276,
},
["Bocciolo Crepuscolare"] = {
233277,
},
["Nova Frantumante"] = {
233283,
304228,
304229,
304230,
},
["Detonazione Ombrosa"] = {
233284,
405016,
405036,
405082,
},
["Aliante"] = {
233286,
233287,
384739,
387566,
401643,
},
["Fire Disc - Dissolve In"] = {
233300,
},
["Squarcio Fenditura"] = {
233303,
235446,
235447,
235456,
235457,
235525,
237563,
239130,
239214,
240020,
243982,
336868,
337001,
337008,
337010,
337012,
352472,
352493,
367528,
1262240,
1262244,
1262246,
1262248,
1263546,
1264465,
1264496,
1264499,
1264512,
},
["Ritmo Lento"] = {
233307,
233308,
233309,
},
["Screen Effect Cover"] = {
233311,
},
["Strano Behemoth"] = {
233313,
},
["Screen Effect - Pen & Ink"] = {
233320,
},
["Screen Effect - Nether"] = {
233321,
},
["Screen Effect - Death"] = {
233322,
},
["Screen Effect - Yellow"] = {
233323,
},
["Provviste delle Mascotte Roride"] = {
233325,
},
["Screen Effect - Purple"] = {
233326,
},
["Screen Effect - Icy"] = {
233327,
},
["Distrazione a Pompa"] = {
233329,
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
["Conversation - Enter Vault"] = {
233336,
},
["Controllo Vis"] = {
233338,
},
["Rimozione Controllo Vis"] = {
233339,
},
["Ping Almai - Stage 5 Trigger 1"] = {
233341,
},
["Despawn Clones"] = {
233347,
269293,
278263,
283981,
342037,
},
["Dispel Aura - Fire"] = {
233349,
},
["Quest Check"] = {
233350,
233352,
},
["Dispel Aura - Arcane"] = {
233351,
},
["Dispel Aura - Frost"] = {
233353,
},
["Conversation - Eyir RP"] = {
233354,
233846,
233847,
},
["Sigryn - Run and Kneel"] = {
233355,
},
["Sigryn - Clear RP"] = {
233356,
},
["Sigryn - Exit Vault"] = {
233357,
},
["Tappeto Volante di Faglia"] = {
233364,
},
["Riavvio Computer"] = {
233369,
},
["Barile di Polvere da Sparo Bucato"] = {
233370,
},
["Sguardo di Aman'thul"] = {
233373,
233375,
233377,
233378,
},
["Phase Prereq - Runeseer"] = {
233381,
},
["Vilbirra"] = {
233384,
233385,
243641,
},
["Strano Esercito"] = {
233386,
233387,
},
["Strano Cavallo"] = {
233392,
},
["Protezione Mitica"] = {
233393,
},
["Attivazione Runica Rapida"] = {
233394,
},
["Furia di Gul'dan"] = {
233398,
},
["Rimozione Vilerba"] = {
233399,
239147,
},
["Vilraffica di Colpi"] = {
233405,
233407,
251322,
251323,
465606,
465607,
},
["Ultimo Ballo"] = {
233412,
},
["Falce d'Ossa"] = {
233420,
233423,
},
["Dispersione Energia Arcana"] = {
233424,
237271,
},
["Kill Phase - Runeseer"] = {
233427,
},
["Colpi Gelidi"] = {
233429,
233520,
233548,
233553,
},
["Tormento Insostenibile"] = {
233430,
243324,
},
["Spunzoni Calcificati"] = {
233431,
233432,
233435,
},
["Phase Prereq - Drekirjar"] = {
233437,
},
["Applicazione Antidoto"] = {
233438,
},
["[DNT] Feltotem Cosmetics"] = {
233439,
},
["Fumo Fulminante"] = {
233440,
233442,
},
["Kalec Talking Head - First Wave Complete"] = {
233445,
},
["Correzione Oscura"] = {
233449,
},
["Attivazione Minerva"] = {
233450,
237673,
},
["Evocazione: Barile di Idromele della Tempesta"] = {
233452,
},
["Barile di Idromele della Tempesta"] = {
233453,
235818,
237331,
},
["Kill Phase - Drekirjar"] = {
233454,
},
["Battle Pet Companion Resummon"] = {
233470,
233471,
},
["Ira di Kruul"] = {
233472,
237381,
237382,
},
["Esilio del Vilcorruttore"] = {
233474,
},
["Kill Scenario"] = {
233480,
233501,
233793,
234400,
},
["Kill Credit: Talk to Maximillian"] = {
233491,
},
["Ripristino Potere"] = {
233492,
328602,
},
["Unstable Affliction - Contagion"] = {
233494,
},
["Mists Timewalking Marker"] = {
233495,
233840,
},
["Tracciatore Morte"] = {
233500,
},
["Sovraccarico Generatori del Motore"] = {
233505,
},
["Teleport - Xylem's Tower"] = {
233510,
},
["Conversation: Become Champion"] = {
233513,
},
["Braci Dirompenti"] = {
233515,
233516,
233519,
},
["Soffio di Idromele della Tempesta"] = {
233521,
},
["Teleport In Visual"] = {
233522,
255534,
},
["Pantano Fradicio"] = {
233526,
233530,
},
["Bizzarria"] = {
233527,
233536,
},
["Conversation - Part II"] = {
233528,
},
["Potere Ripristinato"] = {
233531,
233533,
233552,
},
["Cancel Aura Stack (Override Points)"] = {
233532,
},
["Canto della Sirena"] = {
233535,
245526,
255607,
255689,
},
["Possesso Libro"] = {
233538,
338341,
385229,
},
["BOOM!"] = {
233546,
260419,
407701,
407715,
407838,
407839,
419629,
419630,
419631,
419632,
448529,
448608,
448625,
473747,
},
["Attivazione Matrice"] = {
233555,
},
["Matrice Corrotta"] = {
233556,
},
["Apparizione Noromonde"] = {
233557,
},
["Evocazione: Clone Addormentato"] = {
233561,
},
["Clonazione Giocatore"] = {
233562,
},
["Applicazione Radice di Mana"] = {
233571,
},
["Visuale Fatua Finta"] = {
233573,
},
["Set: Maglia Inanellata del Gladiatore Truce"] = {
233578,
},
["Set: Pelle di Drago del Gladiatore Truce"] = {
233580,
},
["Trincerato nelle Fiamme"] = {
233581,
233582,
},
["Aggiornamento Missione"] = {
233587,
239329,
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
["Immunità al Panico"] = {
233600,
},
["Infusione di Vilpotere"] = {
233601,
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
["Maschera di Katoom"] = {
233616,
},
["Set: Cuoioferro del Gladiatore Temibile"] = {
233617,
233655,
},
["Set: Cuoio del Gladiatore Temibile"] = {
233618,
233656,
},
["Souls For The Soulstone: Soulstone Ping"] = {
233619,
},
["Souls For The Soulstone: Soul Missile"] = {
233622,
},
["Set: Piastre del Gladiatore Temibile"] = {
233624,
233657,
},
["Set: Maglia Rinforzata del Gladiatore Temibile"] = {
233625,
233658,
},
["Tess è Vicina"] = {
233627,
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
["Evocazione: Tess"] = {
233637,
291975,
291976,
292216,
292457,
292467,
292468,
428720,
428722,
},
["Evocazione: Lilian"] = {
233638,
273875,
},
["Lilian è Vicina"] = {
233639,
},
["Vittoria Schiacciante"] = {
233640,
},
["Comandante degli Spezzalegione"] = {
233641,
},
["Broken Shore Assistance Proc"] = {
233642,
},
["Rinnovo degli Stirpevile"] = {
233645,
},
["Credit - Torvald Found"] = {
233646,
},
["M0R-D1K-K10"] = {
233647,
},
["Rabbia degli Stirpevile"] = {
233648,
},
["Naxxy"] = {
233649,
},
["Pietrolino"] = {
233650,
},
["Cosmetic - Fel Ball Channeling"] = {
233661,
},
["Barriera Gelida"] = {
233667,
},
["Cena"] = {
233669,
233671,
233676,
},
["Guardian to Top of Ramp"] = {
233678,
},
["Dissolvimento Teletrasporto"] = {
233684,
},
["Override Energy Bar Color"] = {
233685,
241486,
245029,
245753,
272625,
272626,
272627,
272830,
},
["Summon Small Frost Elemental - Wave 03"] = {
233686,
},
["Summon Big Frost Elemental - Wave 03"] = {
233688,
},
["Summon Big Frost Elemental - Wave 04"] = {
233711,
},
["Summon Small Frost Elemental - Wave 04"] = {
233712,
},
["Bomba Vivente Potenziata"] = {
233727,
233728,
233742,
233787,
233788,
},
["Salto: Sale del Valore"] = {
233729,
233730,
},
["Guida di Eyir"] = {
233731,
233869,
},
["Trasformazione: Regina"] = {
233735,
233745,
},
["Auto-Distruzione Codice A"] = {
233736,
},
["Auto-Distruzione Codice B"] = {
233738,
},
["Attivazione Malfunzionamento"] = {
233749,
},
["Armatura di Piume di Ferro"] = {
233752,
},
["Guardiano Celestiale"] = {
233754,
234081,
},
["Arma con Rampino"] = {
233759,
},
["Dardo Glaciale"] = {
233760,
259324,
},
["Summon Big Frost Elemental - Wave 05"] = {
233761,
},
["Evocazione: Furia del Gelo"] = {
233763,
},
["Summon Small Frost Elemental - Wave 05"] = {
233764,
},
["Controllo delle Nebbie"] = {
233765,
233766,
233954,
},
["Evocazione: Scintille di Gelo"] = {
233771,
},
["Summon Final Boss - Wave 05"] = {
233772,
},
["De-Dispersione"] = {
233774,
},
["Rimozione Barile di Polvere da Sparo Bucato"] = {
233775,
},
["Assalto di Vilfuoco"] = {
233777,
233778,
240517,
240819,
240823,
243117,
245376,
245377,
252502,
252503,
},
["Conversation - Bloodtotem Shout"] = {
233779,
},
["Canalizzazione Piromantica"] = {
233780,
},
["Champions: Summon Vehicle TEST"] = {
233781,
},
["Kill Credit -  Encountered Final Boss Outside [DNT]"] = {
233789,
},
["Evocazione: Ser Darius"] = {
233791,
},
["Fire Add - Wave 05 - Return Missile"] = {
233803,
},
["Teleport to Dual Boss Scenario [DNT]"] = {
233804,
},
["Procy"] = {
233805,
},
["Attacco Barriera"] = {
233807,
233809,
264330,
264331,
},
["Teleport to Dual Boss Scenario Free [DNT]"] = {
233808,
361510,
},
["Vilsalto"] = {
233812,
},
["Trashy Cosmetic"] = {
233813,
233815,
233819,
},
["Horde War Effort Credit"] = {
233814,
},
["Linea di Faglia"] = {
233817,
1307428,
},
["_JKL - Transform suppression test"] = {
233818,
},
["Vilmelma Corrosiva"] = {
233820,
},
["Controlli Musicali"] = {
233824,
},
["Radice di Mana"] = {
233829,
},
["Incendio Nido"] = {
233833,
},
["Maximillian della Contea del Nord"] = {
233834,
233972,
234868,
234870,
234871,
234872,
},
["General Trigger 99 to Navarroggs"] = {
233836,
},
["[DNT]Teleport: To Navarrogg"] = {
233837,
},
["Frattura della Linea di Faglia"] = {
233841,
},
["Spazzatura"] = {
233842,
324354,
1253980,
},
["Clones Into Cave"] = {
233843,
},
["Transform - Sigryn Normal"] = {
233848,
},
["Infezione Virulenta"] = {
233850,
},
["Eitrigg"] = {
233853,
234904,
234905,
234906,
234908,
},
["Ser Darius Crowley"] = {
233854,
},
["Protocollo di Purificazione"] = {
233856,
234755,
241008,
248048,
248061,
258020,
258021,
259493,
295293,
295305,
295310,
295317,
295333,
295351,
295363,
299316,
299317,
299318,
299320,
299343,
299346,
316970,
316971,
316972,
319349,
319350,
319351,
349954,
350534,
352538,
354742,
456948,
456952,
456956,
456986,
},
["Eitrigg Salvato"] = {
233857,
},
["Esplosione Nido di Falcosauro"] = {
233858,
},
["Dissoluzione Occultamento"] = {
233859,
},
["Credit - Sigryn"] = {
233860,
},
["Cappello alla Cannella"] = {
233861,
},
["Soffio del Drago Potenziato"] = {
233862,
233863,
233871,
233880,
237677,
},
["Salto: Volta di Eyir"] = {
233866,
233867,
},
["[DNT] Kill Credit - Dual Boss Scenario Complete"] = {
233870,
},
["Conversation - End RP"] = {
233876,
},
["Raggio Vincolante"] = {
233877,
233878,
240628,
},
["[DNT]Teleport: Out of Dual Boss Scenario"] = {
233879,
},
["Indizio sul Disco del Fuoco"] = {
233884,
},
["Priest Mount Scenario"] = {
233888,
},
["Evocazione: Kvaldir"] = {
233891,
240175,
},
["Berserker Kvaldir"] = {
233892,
},
["Zampa di Lepre Portafortuna"] = {
233893,
},
["Oscurità Soffocante"] = {
233894,
233895,
233901,
416236,
416238,
416857,
422393,
449217,
1286944,
1286947,
1286954,
1286955,
1286958,
1300247,
1302949,
1302951,
1303165,
1303392,
1310730,
},
["Ser Darius Salvato"] = {
233896,
},
["Terreno Protetto"] = {
233897,
},
["Squish Roach Aura"] = {
233898,
},
["Urto Blatta"] = {
233899,
},
["Kalec Talking Head - Second Fire Wave Complete"] = {
233904,
},
["Kalec Talking Head - Fourth Fire Wave Complete"] = {
233905,
},
["Kalec Talking Head - Second Frost Wave Complete"] = {
233906,
},
["Kalec Talking Head - Fourth Frost Wave Complete"] = {
233907,
},
["Kalec Talking Head - Second Arcane Wave Complete"] = {
233908,
},
["Kalec Talking Head - Fourth Arcane Wave Complete"] = {
233909,
},
["Summon Arcane Elemental - Wave 01"] = {
233910,
},
["Ondata Arcana 01"] = {
233912,
},
["Ondata Arcana 02"] = {
233913,
},
["Ondata Arcana 03"] = {
233914,
},
["Ondata Arcana 04"] = {
233915,
},
["Ondata Arcana 05"] = {
233916,
},
["Summon Arcane Elemental - Wave 02"] = {
233927,
},
["Summon Arcane Elemental - Wave 03 - Small"] = {
233929,
},
["Summon Arcane Elemental - Wave 03 - Big"] = {
233930,
},
["Summon Arcane Elemental - Wave 04"] = {
233936,
},
["Summon Arcane Elemental - Wave 05"] = {
233939,
},
["Dominio dell'Arcano"] = {
233941,
},
["Dominio del Fuoco"] = {
233942,
},
["Dominio del Gelo"] = {
233943,
374916,
396072,
396074,
396108,
396109,
},
["Teletrasporto: Millepicchi"] = {
233947,
},
["Dissolvimento Prigione di Luce"] = {
233948,
},
["Richiamo Kvaldir"] = {
233949,
233967,
233969,
234652,
240177,
},
["Reprimenda"] = {
233951,
},
["Potenziamento della Matrice"] = {
233961,
},
["Sfiato"] = {
233962,
234633,
234698,
310648,
310649,
},
["Evocazione: Guardia d'Onore"] = {
233968,
},
["Kam Xi'raff"] = {
233978,
233997,
281457,
},
["Salto: Acquitrini Selvaggi"] = {
233982,
233985,
233988,
},
["Angoscia Echeggiante"] = {
233983,
},
["Scene: Mephistroth Arrives"] = {
233986,
},
["Ping Kvaldir"] = {
233987,
233990,
233991,
},
["Evocazione: Chiavi"] = {
233989,
},
["Destabilizzazione Portali"] = {
233993,
},
["Kalec Talking Head - First Disc Complete"] = {
233998,
},
["Kalec Talking Head - Two Discs Complete"] = {
233999,
},
["Kalec Talking Head - All Discs Complete"] = {
234000,
},
["Concentrazione Residua"] = {
234002,
},
["Resonating Energy - Cosmetic Aura 01"] = {
234004,
},
["Tocco di Sargeras"] = {
234008,
234009,
234012,
234013,
239057,
239058,
239204,
239205,
239206,
239207,
239287,
240827,
240834,
240840,
243280,
243281,
},
["Resonating Energy - Cosmetic Aura 02"] = {
234010,
},
["Detonazione Tormentante"] = {
234015,
},
["Assalto Motivato"] = {
234016,
234039,
234128,
240789,
},
["Resonating Energy - Cosmetic - Send Event"] = {
234017,
},
["Nether Beam"] = {
234019,
234323,
},
["Apparizione Cavalcatura dell'Arcano"] = {
234020,
},
["Lancio Amuleto Abissale"] = {
234024,
},
["Favore di Odyn"] = {
234030,
396908,
396909,
},
["Arena Low Health Cooldown Aura"] = {
234031,
},
["Shadow of Mephistroth Cosmetic"] = {
234034,
},
["Apparizione Cavalcatura del Fuoco"] = {
234035,
},
["Apparizione Cavalcatura del Gelo"] = {
234036,
},
["Trasporto: Enclave dei Maghi"] = {
234037,
},
["Occhio di Odyn"] = {
234040,
},
["Residuo della Corruzione"] = {
234041,
},
["Avatar di Odyn"] = {
234043,
234044,
},
["Kill Credit -  Found Marshlands [DNT]"] = {
234056,
},
["Caos Indomabile"] = {
234057,
234059,
234062,
239482,
275144,
275147,
275148,
347461,
347462,
},
["Alleato di Odyn"] = {
234070,
},
["Frantumazione delle Realtà"] = {
234074,
234085,
234090,
235413,
235471,
235572,
236419,
239132,
239152,
},
["Balzo Forgiatuono"] = {
234086,
234091,
234092,
234093,
234096,
234097,
234098,
234099,
234100,
},
["Confrontato"] = {
234095,
},
["Predica Uncinata"] = {
234106,
234108,
},
["Vergogna"] = {
234109,
282115,
},
["Caldo Torrido"] = {
234110,
234111,
},
["Arroganza"] = {
234113,
234115,
234317,
},
["Fardello del Potere"] = {
234119,
234121,
234327,
451035,
451049,
},
["Fendente a Spruzzo"] = {
234129,
},
["Trasporto: Stratholme"] = {
234130,
},
["Corsa a Casa"] = {
234132,
},
["Vilintaglio"] = {
234133,
234135,
238310,
},
["Carta Sfida: Nonno Flauto Dolce"] = {
234134,
},
["Vilstordimento"] = {
234136,
},
["AI Cast AoE"] = {
234139,
280221,
280224,
280226,
280231,
280233,
280234,
280235,
280237,
280242,
280247,
280266,
280272,
280281,
280347,
280356,
280363,
280648,
280649,
280650,
280651,
280652,
280803,
280994,
280997,
280999,
281002,
281004,
281005,
281006,
281010,
281016,
281017,
281018,
281019,
281020,
413834,
413896,
413900,
428461,
428785,
428793,
430475,
445785,
1233799,
1233818,
1233820,
1233878,
1253645,
1258596,
1258854,
1258863,
1266559,
1266988,
1286838,
1308373,
1308374,
1308397,
1321603,
1326068,
},
["Raid: Gul'dan Outro"] = {
234147,
240316,
},
["Interazione Impossibile"] = {
234151,
},
["Pop Slime Aura"] = {
234156,
},
["Shwayder Test"] = {
234159,
234164,
},
["Fase Normale"] = {
234160,
},
["Urto Melma"] = {
234163,
},
["Bersaglio in Fase Normale"] = {
234166,
},
["Evocazione: Nave dei Sabbianera"] = {
234173,
234174,
234201,
},
["Teletrasporto: dalla Nave dei Sabbianera"] = {
234176,
},
["Inizio Introduzione"] = {
234181,
},
["Tonaca del Cultista del Crepuscolo"] = {
234182,
},
["Azsuna 01 - Update"] = {
234183,
},
["Copricapo del Cultista del Crepuscolo"] = {
234184,
},
["Coprispalle del Cultista del Crepuscolo"] = {
234185,
},
["Adunata dei Valarjar"] = {
234187,
},
["Fuori dalla Pozza"] = {
234190,
},
["Sputo Gelato"] = {
234194,
271858,
275973,
277826,
392724,
},
["7.2 Broken Shore - Hub - Mage - Flavor - Hammer NPC (JAK)"] = {
234197,
},
["Cavalcatura Ippogrifo"] = {
234200,
234209,
332635,
},
["_JKL - Test Visual Placer"] = {
234202,
},
["7.2 Class Hall - Maximillian of Northshire - Acquisition - Kickoff Mail"] = {
234211,
234212,
},
["Dispersione Ombre"] = {
234217,
234283,
234529,
234875,
},
["Dummy String ID"] = {
234223,
},
["Sovraccarico Energia"] = {
234224,
239157,
},
["Scudiero, Peone"] = {
234227,
},
["Ping Beholder"] = {
234232,
},
["Gatgar"] = {
234234,
},
["Piccone del Lavoratore della Vilforgia"] = {
234238,
},
["Scatto di Zucchero"] = {
234243,
306449,
306453,
306795,
306797,
},
["Brann Response"] = {
234255,
},
["Pietra del Destino Sovraccaricata"] = {
234258,
234260,
},
["Seguace: Maximillian della Contea del Nord"] = {
234259,
},
["Piattaforma d'Uscita"] = {
234261,
234262,
},
["Armatura Sciolta"] = {
234264,
242217,
242219,
401399,
403782,
},
["Seguace: Almai"] = {
234265,
},
["Tempesta di Cicloni"] = {
234266,
234271,
234272,
},
["Fiamma Famelica"] = {
234269,
234284,
234285,
},
["Aliante: Riva Dispersa"] = {
234273,
},
["Summon Tak-Tak's Kite (TO Broken Shore)"] = {
234274,
},
["Stato Chiamata"] = {
234276,
},
["Visione Oscura"] = {
234288,
},
["Carne in Polvere"] = {
234290,
},
["Rasoio dell'Anima"] = {
234292,
234293,
236010,
338088,
},
["Pioggia d'Armageddon"] = {
234295,
234309,
234310,
240832,
},
["Ping Warlock"] = {
234296,
},
["Pugno della Giustizia"] = {
234299,
},
["Scossa d'Energia"] = {
234303,
},
["Conversation: Revealed"] = {
234304,
},
["Balzo del Grizzly"] = {
234305,
234361,
234365,
234371,
},
["Possessione Oscura"] = {
234312,
333360,
},
["Richiamo di \"Tesoruccio\""] = {
234314,
234315,
},
["Summon Guardian - Vindicator Dran'aan"] = {
234321,
},
["Vendicatore Dran'aan"] = {
234322,
},
["Scenario Completato"] = {
234324,
263950,
286662,
1286378,
},
["Fel Centrum Cosmetic"] = {
234331,
},
["Summon Guardian - Fiona Stormwell"] = {
234333,
},
["Summon Guardian - Vindicator Edhri"] = {
234334,
},
["Summon Guardian - Kralgon Lightbeard"] = {
234335,
},
["Summon Guardian - Phillip Stormwell"] = {
234336,
},
["Summon Guardian - Thelsia Oakthorn"] = {
234337,
},
["Summon Guardian - Rasean Lightfall"] = {
234338,
},
["Summon Guardian - Alawa Wisebrace"] = {
234339,
},
["Summon Guardian - Guldek Stoneshield"] = {
234340,
},
["Summon Guardian - Nalenn Heartreaver"] = {
234341,
},
["Summon Guardian - Melhen Lightfury"] = {
234342,
},
["Summon Guardian - Tayen Steelhide"] = {
234343,
},
["Alawa Saggia Via"] = {
234344,
},
["Fiona Tuonburrasca"] = {
234345,
},
["VPP Phasing"] = {
234347,
},
["Missile di Vileruzione"] = {
234348,
234381,
},
["Guldek Scudo Saldo"] = {
234349,
},
["Kralgon Barbaluce"] = {
234350,
},
["Melhen Furialuce"] = {
234352,
},
["Nalenn Razziacuori"] = {
234353,
},
["Phillip Tuonburrasca"] = {
234354,
},
["Rasean Mestaluce"] = {
234355,
},
["Tayen Manto Duro"] = {
234356,
},
["Thelsia Spinasalice"] = {
234357,
},
["Vendicatore Edhri"] = {
234358,
},
["Sguardo di Illidan"] = {
234359,
234393,
},
["Telegrafo della Vileruzione"] = {
234366,
234367,
234368,
},
["Congedo: Fiona Tuonburrasca"] = {
234372,
},
["Congedo: Kralgon Barbaluce"] = {
234373,
},
["Congedo: Phillip Tuonburrasca"] = {
234374,
},
["Congedo: Thelsia Spinasalice"] = {
234375,
},
["Congedo: Vendicatore Dran'aan"] = {
234376,
},
["Congedo: Vendicatore Edhri"] = {
234377,
},
["Ossessione Vorace"] = {
234378,
234379,
},
["Fel Periodic Trigger"] = {
234380,
234383,
234386,
},
["Lava Periodic Missile"] = {
234384,
234387,
},
["Morso Tisico"] = {
234385,
},
["Cosmetic - Earth Beam"] = {
234403,
},
["Pietra in Polvere"] = {
234404,
},
["Fessura Sacra"] = {
234408,
},
["Bomba Oscura"] = {
234409,
234411,
},
["Apertura Gabbia della Legione"] = {
234410,
},
["Cosmetic - Water Elemental Channel"] = {
234414,
},
["Cambio Talenti"] = {
234415,
384255,
},
["Pioggia del Distruttore"] = {
234417,
234418,
236674,
240396,
241036,
241039,
241040,
},
["Scudierato"] = {
234419,
},
["Liberazione Cittadino di Suramar"] = {
234420,
},
["Aura della Decadenza"] = {
234421,
234422,
241743,
363569,
},
["Cosmetic - Healing"] = {
234429,
437712,
},
["[DNT] Kill Credit - Fel Worm Egg"] = {
234435,
},
["Scudiero, Apprendista"] = {
234455,
},
["Scudiero, Praticante"] = {
234456,
},
["Addestramento Scudiero"] = {
234457,
},
["Giornata in Barca"] = {
234458,
},
["Boating Visual"] = {
234460,
},
["Psicoartigli"] = {
234461,
},
["Vilrisonanza"] = {
234464,
234476,
241654,
},
["Assalto Sismico"] = {
234472,
234473,
381576,
381595,
388883,
},
["Infernal Spike Protection Aura"] = {
234475,
},
["Congedo: Alawa Saggia Via"] = {
234477,
},
["Congedo: Guldek Scudo Saldo"] = {
234478,
},
["Congedo: Melhen Furialuce"] = {
234479,
},
["Congedo: Nalenn Razziacuori"] = {
234480,
},
["Congedo: Rasean Mestaluce"] = {
234481,
},
["Congedo: Tayen Manto Duro"] = {
234482,
},
["Ruggito a Canne Mozze"] = {
234489,
234492,
},
["Vilinterrogatorio"] = {
234498,
},
["Launch Val'sharah DS Scenario"] = {
234499,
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
["Fel Spawn"] = {
234516,
},
["Evocazione: Vilpipistrello per la Tomba di Sargeras"] = {
234519,
},
["Scudiero, Prima Classe"] = {
234522,
},
["Evocazione: Vilpipistrello"] = {
234525,
},
["Activate Spawngroup"] = {
234530,
},
["Adunata delle Truppe"] = {
234538,
241055,
241056,
},
["Scelta: Ladro"] = {
234551,
},
["Scelta: Enclave di Classe"] = {
234552,
},
["Scelta: Mago"] = {
234553,
},
["Annulla Evocazione: Vilpipistrello per la Tomba di Sargeras"] = {
234554,
},
["Cucciolo dell'Infinito"] = {
234555,
},
["Spirito del Paradosso"] = {
234556,
},
["Scelta: Guerriero"] = {
234557,
},
["Scelta: Sacerdote"] = {
234558,
},
["Pozione di Cura dell'Isola"] = {
234564,
},
["Disco Fluttuante Rakeeshi"] = {
234567,
234569,
},
["Cosmetic - Path of Cenarius"] = {
234568,
421896,
},
["Scelta: Paladino"] = {
234570,
},
["Cosmetic Arcane Channel"] = {
234572,
},
["Raccolta Calore"] = {
234573,
},
["Cosmetic Portal Look"] = {
234574,
},
["Unbeleyvable Cleanup"] = {
234575,
},
["Scelta: Sciamano"] = {
234576,
},
["Cosmetic Arcane Wall Visual"] = {
234577,
303979,
},
["Scelta: Cacciatore di Demoni"] = {
234578,
},
["Rune Visual (Rux)"] = {
234579,
},
["Permanent Feign Death (Desaturate, Fel Dissolve)"] = {
234586,
},
["Cecchino Paziente"] = {
234588,
234610,
},
["Rune Visual (Zrul)"] = {
234589,
},
["Rune Visual (Talar)"] = {
234591,
},
["Riding Transport"] = {
234592,
245787,
268991,
280781,
},
["Rune Visual (Dregla)"] = {
234594,
},
["Scelta: Druido"] = {
234596,
},
["CooldownAll"] = {
234597,
},
["Talismano Iscritto"] = {
234598,
},
["Scelta: Cacciatore"] = {
234599,
},
["Scelta: Monaco"] = {
234600,
},
["Scelta: Stregone"] = {
234603,
},
["Scelta: Cavaliere della Morte"] = {
234604,
},
["7.1 Tavern District Peaceful Phase"] = {
234608,
},
["7.1 Tavern District Attack Phase"] = {
234609,
},
["Rune Visual (Taam)"] = {
234613,
},
["Rune Visual (Cyiq)"] = {
234615,
},
["Incatenamento Vilrazziatore"] = {
234616,
234624,
234625,
234627,
234640,
},
["Rune Visual (Xiur)"] = {
234617,
},
["Rune Visual (Igannok)"] = {
234618,
},
["Gioco!"] = {
234638,
},
["Liberazione Cuccioli"] = {
234639,
},
["Adopted Puppies Despawn"] = {
234641,
},
["Riva Dispersa (Teletrasporto)"] = {
234642,
235553,
},
["Ottenimento Azerite"] = {
234643,
271605,
277098,
277099,
277100,
277101,
277102,
277103,
277104,
281037,
},
["Vicinanza alla Barca"] = {
234645,
},
["Trappola Trafiggiossa"] = {
234646,
244908,
},
["Carpenteria Navale"] = {
234647,
},
["Teletrasporto: Cripta dei Mogu"] = {
234649,
250613,
},
["Risolutezza di Saruan"] = {
234653,
},
["Play Scene - Val'sharah Legion Ship"] = {
234656,
243430,
243545,
},
["Raggio del Terrore"] = {
234660,
},
["Lato Visibile della Luna"] = {
234664,
},
["Sblocco Abilità Artefatto"] = {
234667,
234681,
},
["Acquisizione Dono"] = {
234670,
234679,
},
["Door Effect - Cosmetic"] = {
234671,
},
["Urto Fatuo"] = {
234672,
234673,
234674,
234675,
},
["Cancel/Complete Scene - Artifact Trait Unlock"] = {
234684,
},
["Seguace: Eitrigg/Darius"] = {
234688,
},
["Perforazione d'Ombra"] = {
234694,
273775,
322564,
322566,
322571,
424493,
431299,
},
["Val'sharah Assault - Conversation"] = {
234697,
},
["Play Scene - Maximillian Artifact Unlock"] = {
234706,
},
["Secondo Fine di Rammal"] = {
234710,
234711,
},
["Vilcaduta"] = {
234718,
},
["Regata"] = {
234720,
234721,
},
["Festa in Barca!"] = {
234722,
},
["Trucchetto Navale"] = {
234726,
},
["Set: Maglia Inanellata del Gladiatore Orgoglioso"] = {
234729,
234753,
},
["Chiasso"] = {
234730,
},
["Carica di Profondità Celebrativa"] = {
234731,
},
["Set: Pelle di Drago del Gladiatore Orgoglioso"] = {
234732,
234754,
},
["Set: Piastre Oscure del Gladiatore Orgoglioso"] = {
234733,
234757,
},
["Polvere Rimovente Prestata"] = {
234734,
234778,
234779,
},
["Set: Viltela del Gladiatore Orgoglioso"] = {
234735,
234759,
},
["Simil-furtività"] = {
234736,
},
["Ritual Effects Aura"] = {
234737,
},
["Set: Cuoioferro del Gladiatore Orgoglioso"] = {
234738,
234760,
},
["Set: Cuoio del Gladiatore Orgoglioso"] = {
234739,
234766,
},
["Disco Volante"] = {
234740,
238602,
},
["Portal: Crimson Thicket (Teleport)"] = {
234742,
},
["Portal Effect: Crimson Thicket"] = {
234743,
},
["Portale: Bosco Cremisi"] = {
234744,
},
["Disco Volante Rakeeshi"] = {
234745,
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
["Massiccio"] = {
234758,
456648,
459050,
459054,
459059,
472185,
1232624,
},
["Carapace d'Ossa"] = {
234763,
},
["Holy Ritual - Cosmetic"] = {
234772,
},
["Credit - Wand Shop"] = {
234773,
},
["Mojo Preistorico"] = {
234781,
},
["Holy Ritual - Cosmetic (Short Cast)"] = {
234782,
},
["Piccolo Soffio delle Fiamme"] = {
234785,
},
["Gestore Seguaci"] = {
234787,
},
["Evocazione: Ripulitori"] = {
234788,
234789,
},
["Ripiegamento"] = {
234791,
234792,
},
["Al Mio Fianco"] = {
234795,
234796,
},
["Visuale Bifrost"] = {
234799,
},
["Skyjump Cosmetic"] = {
234800,
},
["Portal Spawn"] = {
234803,
},
["Occhi Tormentanti"] = {
234810,
234811,
},
["Solitudine Oscura"] = {
234817,
234819,
234824,
234830,
},
["Braci Furenti"] = {
234825,
234826,
},
["Wave Event Tracker"] = {
234828,
},
["Wave Event Start"] = {
234829,
},
["Teletrasporto: Mongolfiera"] = {
234831,
},
["Wave Event Complete"] = {
234840,
243066,
243067,
243068,
},
["Ultimo Respiro di Maraad"] = {
234848,
234862,
340458,
340459,
388018,
388019,
},
["Scheletro in Piedi"] = {
234860,
},
["Jarod Climb Tower Conversation"] = {
234861,
},
["Jarod Eliminate Lieutenant Conversation"] = {
234863,
},
["Jarod Ship Transport Conversation"] = {
234865,
},
["Cosmetic - Lightning Paw"] = {
234866,
},
["Scintilla del Titano Oscuro"] = {
234873,
239309,
242883,
},
["Aspirazione Necrotica"] = {
234874,
324797,
347062,
},
["Flagello delle Ombre"] = {
234877,
236615,
},
["Set: Maglia Inanellata del Gladiatore Tirannico"] = {
234883,
234924,
},
["Set: Pelle di Drago del Gladiatore Tirannico"] = {
234887,
234925,
},
["Evocazione: Inquisitore"] = {
234888,
},
["Ira dei Creatori"] = {
234891,
234896,
234917,
235014,
236432,
236433,
237339,
},
["Attivazione: Zrul"] = {
234900,
},
["Disattivazione: Zrul"] = {
234902,
},
["Cosmetic Fel Centrum Channel"] = {
234903,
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
["Darius Crowley"] = {
234913,
234914,
234915,
234916,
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
["Evocazione Mongolfiera: Uldum"] = {
234937,
},
["Attrazione Gru"] = {
234938,
},
["Set: Seta del Gladiatore Malevolo"] = {
234940,
},
["Attesa Mongolfiera"] = {
234941,
},
["Set: Scaglie del Gladiatore Malevolo"] = {
234942,
},
["Set: Piastre del Gladiatore Malevolo"] = {
234943,
},
["Balloon: Find Players"] = {
234944,
},
["Set: Cuoioferro del Gladiatore Malevolo"] = {
234945,
},
["Passaggio su Mongolfiera"] = {
234947,
},
["Set: Cuoio del Gladiatore Malevolo"] = {
234948,
},
["Tormento Interminabile"] = {
235296,
235298,
275476,
275485,
326039,
328673,
420726,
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
["Scenario Scudo Torre"] = {
234958,
},
["Vildisintegrazione"] = {
234959,
},
["Comportamento Cafone"] = {
234965,
},
["Bacchetta della Dissoluzione"] = {
234966,
243043,
},
["Attivazione: Talar"] = {
234967,
},
["Disattivazione: Telaar"] = {
234968,
},
["Attivazione: Rux"] = {
234969,
},
["Disattivazione: Rux"] = {
234970,
},
["Attivazione: Dregla"] = {
234971,
},
["Disattivazione: Dregla"] = {
234972,
},
["Attivazione: Taam"] = {
234973,
},
["Disattivazione: Taam"] = {
234974,
},
["Attivazione: Cyiq"] = {
234975,
},
["Disattivazione: Cyiq"] = {
234976,
},
["Attivazione: Xiur"] = {
234977,
},
["Disattivazione: Xiur"] = {
234978,
},
["Attivazione: Igannok"] = {
234979,
},
["Disattivazione: Igannok"] = {
234980,
},
["Leave Scenario - Exit Portal"] = {
234986,
},
["Evocazione Mongolfiera: Suramar"] = {
234993,
},
["Effusione Luminosa"] = {
234995,
},
["Effusione Oscura"] = {
234996,
},
["Launch Broken Shore Intro"] = {
234997,
240476,
243588,
},
["Epurazione Astrale"] = {
234998,
},
["Fantasma Corporeo"] = {
234999,
236324,
},
["Assoggetta Demone Potenziato"] = {
235004,
235010,
},
["Prezzo del Progresso"] = {
235011,
235012,
1233429,
},
["Skeleton Boss Summon - 02"] = {
235013,
},
["Melonconia"] = {
235015,
235016,
},
["Foruncolo in Fermentazione"] = {
235017,
235018,
},
["Iniziativa del Maestro Assassino"] = {
235022,
235027,
},
["Baluardo Titanico"] = {
235028,
236069,
413024,
413026,
413027,
},
["Evocazione: Syaith"] = {
235030,
},
["Demone di Cortesia"] = {
235031,
},
["Volo Introduttivo"] = {
235032,
},
["Ping Controller"] = {
235034,
316956,
},
["Rituale Fallito"] = {
235036,
311898,
},
["Guardiano Fragile"] = {
235037,
254702,
},
["Spinta Cassa"] = {
235038,
},
["Carezza di X'oni"] = {
235039,
235040,
},
["Tattiche del Branco"] = {
235043,
260224,
321014,
367510,
367511,
469766,
469771,
},
["AI Cast - Placing"] = {
235044,
},
["Azzeramento Rituale"] = {
235045,
},
["Vilinfluenza"] = {
235051,
},
["Condensatore dell'Imperatore"] = {
235053,
235054,
337291,
393039,
},
["Singolarità Penetrante"] = {
235058,
235059,
312724,
1226649,
1226710,
},
["Vilsegugio che Mangia"] = {
235068,
235069,
},
["Laser della Nave"] = {
235073,
235075,
},
["Bombardamento Nave"] = {
235076,
},
["Evocazione: Segugio"] = {
235079,
256912,
},
["Warn Players of Fel Bombardment"] = {
235086,
},
["Fel Bomber Cosmetic Visual"] = {
235087,
},
["Energie d'Ombra"] = {
235091,
},
["Play Scene - Stormheim Legion Ship"] = {
235096,
},
["Skorn"] = {
235097,
},
["Evocazione Mongolfiera: Stromheim"] = {
235098,
},
["Cosmetic Spawn - Shadow Portal In"] = {
235104,
281474,
},
["Evocazione: Aberrazione"] = {
235108,
},
["Orrori Fatui"] = {
235110,
},
["Infernale Infuocato"] = {
235112,
},
["Barriera Spirituale"] = {
235113,
235620,
235732,
235734,
},
["Portal: The Dalaran Spire (Teleport)"] = {
235116,
},
["Portal Effect: The Dalaran Spire"] = {
235118,
},
["Malafiamma Esplosiva"] = {
235120,
},
["Scudo Potenziato"] = {
235121,
},
["Portale: Guglia di Dalaran"] = {
235124,
236231,
},
["Spawn Fhambar"] = {
235126,
},
["Evocazione Mongolfiera: Alto Monte"] = {
235127,
},
["Vehicle Talk 1"] = {
235128,
},
["Arsenale: Armi del Gladiatore Malevolo"] = {
235129,
},
["Evocazione Mongolfiera: Azsuna"] = {
235131,
},
["Teletrasporto: Faronaar"] = {
235132,
},
["Arsenale: Armi del Gladiatore Tirannico"] = {
235134,
235135,
},
["Evocazione Mongolfiera: Foresta di Cristallo"] = {
235136,
},
["Arsenale: Armi del Gladiatore Orgoglioso"] = {
235137,
235141,
},
["Vendetta di Agatha"] = {
235140,
},
["Arsenale: Armi del Gladiatore Temibile"] = {
235142,
235144,
},
["Geist - Hang on Wall"] = {
235143,
},
["Cordana"] = {
235150,
},
["Dantalionax"] = {
235151,
},
["Bertrug"] = {
235152,
},
["Sael'orn"] = {
235153,
},
["Fuga dalla Nave alla Torre"] = {
235154,
},
["Conversione Vitale Potenziata"] = {
235156,
235157,
},
["Evocazione Mongolfiera: Nagrand"] = {
235158,
},
["Frammento di Vilcristallo"] = {
235168,
},
["Odio Rinato di Archimonde"] = {
235169,
235188,
},
["Inizio Scorta"] = {
235171,
285370,
},
["1st Stop Trigger"] = {
235177,
},
["2nd Stop Trigger"] = {
235178,
},
["3rd Stop Trigger"] = {
235179,
},
["Evocazione: Fhambar"] = {
235180,
235181,
},
["Congedo: Fhambar"] = {
235182,
},
["Vilcristalli Esauriti"] = {
235187,
},
["Investigate the Broken Shore: Abandon"] = {
235190,
},
["Teleport to Healer Scenario Free [DNT]"] = {
235194,
361508,
},
["Nightborne Soulstone Fel - Shielded - Large"] = {
235195,
},
["Evocazione: Geist"] = {
235197,
235217,
235280,
},
["Aura Test"] = {
235200,
284904,
346687,
370268,
},
["Crescita di Fongu"] = {
235202,
},
["Levia Incatenata"] = {
235211,
},
["Rabbia di Agatha"] = {
235212,
},
["Prontezza Gelida"] = {
235219,
269771,
321699,
358894,
358897,
358898,
358899,
},
["Event - Spawn Imp Mother"] = {
235225,
},
["Arming Dalaran Trigger"] = {
235226,
},
["Tempo di Ghiaccio"] = {
235227,
},
["Distruzione Illusione"] = {
235229,
},
["Vilburrasca"] = {
235230,
235236,
235237,
},
["Danni Diretti"] = {
235231,
},
["Scomparsa di Raemien"] = {
235234,
},
["Infusione di Vile"] = {
235240,
235253,
240219,
241316,
},
["Pugnalata d'Ombra"] = {
235241,
235242,
},
["Seguace: Aelthalyste"] = {
235243,
},
["Sporeggium"] = {
235258,
},
["Detonazione di Lava Vile"] = {
235259,
235261,
},
["Tartufo Pungente"] = {
235260,
235264,
1232260,
},
["Rubavita Fungino"] = {
235265,
},
["Instabilità di Massa"] = {
235267,
243243,
243266,
},
["Fantasma Lunare"] = {
235268,
235270,
},
["Cappelbrino"] = {
235269,
},
["Residui di Speranza"] = {
235272,
235293,
235295,
235301,
241604,
243560,
248739,
},
["Spirale Gravitazionale"] = {
235273,
},
["Seguace: Aethas il Predatore del Sole"] = {
235274,
},
["Vinocupo Triplo"] = {
235275,
},
["Stato Oscuro"] = {
235277,
},
["Stato della Zona d'Ombra"] = {
235278,
},
["Seguace: Thisalee"] = {
235279,
},
["Geist Boss Summon - 02"] = {
235281,
},
["Seguace: Nerus Zannastrale"] = {
235283,
},
["Shadowfiend Spawn"] = {
235284,
},
["Zombie Boss Summon - 02"] = {
235287,
},
["Nel Regno delle Ombre"] = {
235289,
},
["Sacca di Spore Curative"] = {
235292,
},
["Cupola d'Ombra"] = {
235294,
},
["Isolamento Glaciale"] = {
235297,
},
["Incudine e Martello"] = {
235299,
235300,
236605,
1271674,
},
["Seguace: Kanrethad Serranero"] = {
235302,
},
["Raccolta d'Ossa"] = {
235303,
257152,
257153,
257154,
332320,
332337,
332346,
},
["Seguace: Cacciatrice della Notte Syrenne"] = {
235304,
},
["Prigioniera della Legione"] = {
235305,
247174,
},
["Ali d'Ossa Scheggiate"] = {
235306,
235307,
},
["Grido d'Aiuto"] = {
235310,
},
["Shadowspawn Spawn Aura"] = {
235312,
},
["Barriera Fiammeggiante"] = {
235313,
235314,
255714,
255715,
295238,
295239,
414662,
1265927,
},
["Evocazione: Murgolo"] = {
235315,
},
["Seguace: Minerva"] = {
235318,
},
["Cupola Sacra"] = {
235319,
},
["Summon Guardian - Grayson Shadowbreaker"] = {
235320,
},
["Ser Grayson Spezzaombra"] = {
235321,
},
["Evocazione: Birbit"] = {
235322,
},
["Evocazione: Vermol"] = {
235323,
},
["Evocazione: Gribbl"] = {
235324,
},
["Evocazione: Bubbolo"] = {
235325,
235769,
235770,
278459,
278460,
},
["Evocazione: Blup"] = {
235326,
},
["Evocazione: Flops"] = {
235327,
},
["Evocazione: Sapido"] = {
235328,
},
["Evocazione: Lrmrgrmr"] = {
235329,
},
["Evocazione: Squamy"] = {
235330,
},
["Evocazione: Brinino"] = {
235331,
},
["Evocazione: Fessy"] = {
235332,
},
["Evocazione: Pizziky"] = {
235333,
},
["Evocazione: Splosh"] = {
235334,
},
["Evocazione: Loogie"] = {
235335,
},
["Evocazione: Brancly"] = {
235336,
},
["Evocazione: Loco"] = {
235337,
},
["Evocazione: Glr-Glr"] = {
235338,
},
["Evocazione: Schizz"] = {
235339,
},
["Evocazione: Tim"] = {
235340,
},
["Evocazione: Steve"] = {
235341,
},
["Evocazione: Fosky Jr."] = {
235343,
},
["Evocazione: Berberto"] = {
235344,
},
["Evocazione: Bjorrgl"] = {
235345,
},
["Evocazione: Ariel"] = {
235346,
},
["Evocazione: Lalla"] = {
235347,
},
["Evocazione: Coral"] = {
235348,
},
["Evocazione: Glrglia"] = {
235349,
},
["Evocazione: Scorzy"] = {
235350,
},
["Evocazione: Dorgly"] = {
235351,
},
["Evocazione: Grrlgmr"] = {
235352,
},
["Portale della Locanda"] = {
235372,
},
["Kanrethad Serranero"] = {
235386,
235387,
235388,
235389,
},
["Magatha Totem Truce"] = {
235392,
235393,
235394,
235395,
},
["Lilian Voss"] = {
235397,
235398,
235399,
235400,
},
["PreCombat Moon Trigger"] = {
235401,
},
["Tess Mantogrigio"] = {
235402,
235403,
235404,
235405,
},
["Aelthalyste"] = {
235407,
235408,
235409,
235410,
},
["Teleport to Being Strangled [DNT]"] = {
235412,
},
["Seguace: Magatha"] = {
235414,
},
["Congedo: Ser Grayson Spezzaombra"] = {
235415,
},
["Dismiss Summon Grayson - Spawn Grayson 02"] = {
235416,
},
["Frammento d'Anima del Curatore"] = {
235417,
},
["Frammento d'Anima delle Camere degli Ospiti recuperato"] = {
235418,
},
["Frammento d'Anima della Sala del Banchetto recuperato"] = {
235419,
},
["Vilmunizioni"] = {
235420,
235423,
},
["Frammento d'Anima degli Alloggi della Servitù recuperato"] = {
235421,
},
["Frammento d'Anima del Teatro recuperato"] = {
235422,
},
["Sguardo di Vilrabbia"] = {
235425,
235561,
235562,
235566,
},
["Drago Nascente"] = {
235426,
},
["Anim Replacement - Idle -> Stun"] = {
235427,
},
["Cappello da Vichingo"] = {
235430,
},
["Cinghiale Mantotergo"] = {
235431,
},
["Cappello da Calamaro"] = {
235432,
},
["Shadow Effect - Skeleton Pile - Cosmetic"] = {
235433,
},
["Baffi"] = {
235434,
},
["Unguento di Radice di Mana"] = {
235436,
},
["Vilinfetto"] = {
235438,
235504,
235517,
},
["Barriera Prismatica"] = {
235450,
414663,
1239672,
1240881,
},
["Nerus Zannastrale"] = {
235451,
235452,
235454,
235455,
},
["Legionfall Mender Spawn"] = {
235459,
},
["Almai"] = {
235464,
235465,
235466,
235467,
},
["Seguace: Lilian o Tess"] = {
235468,
},
["Steal Aegis RP Finale"] = {
235472,
241382,
241384,
},
["Fragment of Creation Cosmetic"] = {
235477,
},
["Earth Dust Cloud, Small"] = {
235478,
},
["Fragment of Obliteration Cosmetic"] = {
235479,
},
["Belva Grinfiadura"] = {
235483,
},
["In Mezzo agli Occhi Migliorato"] = {
235484,
},
["Akazamzarak il Grande"] = {
235488,
235489,
235490,
235491,
},
["Aethas il Predatore del Sole"] = {
235492,
235493,
235494,
235495,
236219,
},
["Cacciatrice della Notte Syrenne"] = {
235496,
235497,
235498,
235499,
},
["Falco Beccosanguigno"] = {
235505,
},
["Minerva Corvotriste"] = {
235513,
235514,
235515,
235516,
},
["Fragment Pop Cover"] = {
235521,
},
["Sciamano nell'Hub"] = {
235522,
},
["Spirito delle Fiamme Oscure"] = {
235524,
235543,
235551,
337541,
337542,
337543,
},
["[DNT] Kill Credit - Healer Scenario Complete"] = {
235526,
},
["Teleport - Imp Mother's Den"] = {
235527,
237660,
},
["Potenziamento Titanico"] = {
235528,
315793,
315808,
315858,
316451,
372719,
384999,
408183,
},
["Scintilla Potenziata"] = {
235529,
},
["Druido nell'Hub"] = {
235530,
},
["Predatore Vilvincolato"] = {
235531,
},
["Cinghiale Vilvincolato"] = {
235532,
},
["Grazia del Creatore"] = {
235534,
},
["Cacciatore nell'Hub"] = {
235535,
},
["Ladro nell'Hub"] = {
235537,
},
["Vigore del Demone"] = {
235538,
1250230,
},
["Flight Escape Fade"] = {
235539,
},
["Fuga in Volo"] = {
235540,
235541,
},
["Undead Respawn Cosmetic"] = {
235544,
},
["Fragment of Creation Explosion (Cosmetic)"] = {
235554,
},
["Fragment of Obliteration Explosion (Cosmetic)"] = {
235555,
},
["Marcia della Morte"] = {
235556,
},
["Teleport to Healer Scenario [DNT]"] = {
235557,
},
["Emostasi di Fiorteschio"] = {
235558,
},
["Emostasi"] = {
235559,
273946,
273947,
},
["Evocazione: Mantombroso"] = {
235563,
},
["Posizionamento Bardatura"] = {
235564,
},
["Contenimento Mantombroso"] = {
235565,
},
["Acqua Sacra di Grayson"] = {
235567,
},
["Martello della Creazione"] = {
235569,
241624,
241635,
},
["Cavalcatura Bruto"] = {
235570,
},
["Martello dell'Annientamento"] = {
235573,
241634,
241636,
250793,
},
["7.1.5 Test Bonus Roll Prompt"] = {
235574,
235575,
},
["7.1.5 Test Bonus Roll Loot"] = {
235576,
},
["Presa Fatua"] = {
235578,
},
["Evocazione: Trasporto Ippogrifo"] = {
235579,
},
["Mano dall'Aldilà"] = {
235580,
235602,
235607,
235609,
235619,
237562,
},
["Aura della Spada"] = {
235582,
},
["[DNT]Teleport: To Shadowsong"] = {
235584,
},
["Miracolatore"] = {
235587,
},
["Presenza di Spirito"] = {
235589,
235629,
},
["Reame Corporeo"] = {
235590,
},
["Completamento Dissolvenza"] = {
235591,
},
["Cuore Ghiacciato"] = {
235592,
299819,
299848,
342905,
},
["Cavaliere della Morte nell'Hub"] = {
235598,
},
["Giudizio di Delas"] = {
235600,
},
["Monaco nell'Hub"] = {
235601,
},
["Paladino nell'Hub"] = {
235604,
},
["Nucleo Freddo della Consorte"] = {
235605,
},
["Mago nell'Hub"] = {
235606,
},
["Guerriero nell'Hub"] = {
235608,
},
["Cacciatore di Demoni nell'Hub"] = {
235610,
},
["Stregone nell'Hub"] = {
235611,
},
["Carica Salto sulla Piattaforma"] = {
235613,
},
["Nessuna Armatura"] = {
235615,
235961,
},
["TEMP TELEPORT"] = {
235616,
},
["Jarod Ship Evac Conversation"] = {
235618,
},
["Chiave"] = {
235627,
265256,
277864,
334269,
339458,
341337,
344640,
},
["Velo dell'Aldilà"] = {
235631,
},
["AI Brain - AI Advert - Add Advertisement - Allow Dupes (Override Points)"] = {
235640,
},
["Balzo Furente"] = {
235641,
235642,
},
["Kill Credit: Relics collected"] = {
235648,
},
["Transizione Dissolvenza in Nero"] = {
235649,
263421,
},
["Adattamento: Pelle Velenosa"] = {
235654,
},
["Adattamento: Adrenalina"] = {
235655,
},
["Adattamento: Passo Pesante"] = {
235656,
},
["Adattamento: Spore"] = {
235658,
},
["Adattamento: Sangue Corrosivo"] = {
235659,
},
["Adattamento: Instabilità Cronometrica"] = {
235660,
},
["Fiamma di Vilrabbia"] = {
235663,
},
["Alcaloide Liposolubile"] = {
235666,
},
["Coniglio Esplosivo!"] = {
235669,
235792,
},
["Ondata Sismica"] = {
235673,
},
["Spawn-in Stalker Visual"] = {
235674,
},
["Spore Esplosive"] = {
235675,
235676,
235677,
269872,
269880,
269893,
1291881,
1291883,
1291884,
1291895,
1291900,
},
["Dono di Cenarius"] = {
235680,
235682,
235685,
235686,
},
["Exploding Rabbit!"] = {
235683,
},
["Intangibile"] = {
235684,
235707,
235708,
419844,
},
["Stormheim Assault - Conversation"] = {
235687,
235690,
238607,
},
["Scegli una Carta!"] = {
235688,
235689,
235790,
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
["Carta Caricata"] = {
235709,
},
["Assalto dell'Artefatto"] = {
235710,
},
["Cronofase"] = {
235711,
236298,
236299,
},
["Stabilizzazione Giroscopica"] = {
235712,
},
["Riparo di Rin"] = {
235719,
235750,
281301,
},
["Archeologo delle Rovine"] = {
235720,
},
["Manto del Comando"] = {
235721,
247993,
},
["Assistente Fabbro"] = {
235723,
},
["Launch Stormheim DS Scenario"] = {
235724,
},
["Ping Stheno"] = {
235729,
},
["Dono del Costruttore"] = {
235731,
237293,
},
["Send Event: Fel Hammer in Trouble"] = {
235733,
},
["Liberazione Draco"] = {
235735,
},
["Advert: I'm a Player"] = {
235738,
},
["Carica Salto sul Terreno"] = {
235740,
235741,
},
["Riavvio"] = {
235742,
236132,
236134,
411360,
423795,
},
["Complete Bombing Scene 2"] = {
235743,
},
["Complete Bombing Scene"] = {
235744,
},
["Fulmine della Folgore"] = {
235745,
},
["Colpo di Tronco"] = {
235751,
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
["Tracciatore Azzeramento Runa"] = {
235760,
},
["Evocazione: Centro di Comando"] = {
235763,
},
["Manta del Mana Sporascura"] = {
235764,
},
["Accessori da Locanda"] = {
235773,
235776,
235925,
236394,
236395,
236396,
236397,
236398,
236399,
236400,
236401,
236402,
236403,
236404,
236405,
236406,
236407,
236408,
236409,
236410,
236411,
236412,
236413,
236414,
},
["Batteria di Razzy Ricaricabile"] = {
235775,
},
["Premeditazione"] = {
235777,
343160,
343170,
343173,
},
["Schema: Batteria di Razzy Ricaricabile"] = {
235779,
},
["Vilgas"] = {
235791,
},
["Ondata Iniziata"] = {
235793,
},
["Dono dell'Animalista"] = {
235794,
235795,
},
["Totem del Crepuscolo"] = {
235814,
},
["Sul Vilfuoco"] = {
235819,
},
["Cosmetic Legion Console Screen"] = {
235821,
},
["Start Wave 01"] = {
235822,
},
["Portal Trigger 01"] = {
235827,
243458,
},
["Tiro Accurato"] = {
235837,
241066,
270506,
},
["Alexius Sconfitto"] = {
235848,
},
["Vilafflizione"] = {
235851,
},
["Impeto del Crepuscolo"] = {
235856,
},
["Frammenti d'Essenza"] = {
235859,
236061,
250500,
},
["Start Wave 02"] = {
235862,
},
["Start Wave 03"] = {
235863,
},
["Open Portal 04"] = {
235864,
},
["Furia di Alexstrasza"] = {
235870,
334277,
},
["Evocazione d'Ombra"] = {
235871,
245020,
337820,
337821,
},
["Lilian Response"] = {
235872,
236005,
},
["Individuatore della Nave Demoniaca"] = {
235880,
},
["Portal Trigger 02"] = {
235881,
},
["Portal Trigger 03"] = {
235882,
243140,
},
["Portal Trigger 04"] = {
235883,
},
["Fessura Collassante"] = {
235885,
235889,
235890,
235907,
},
["Primo degli Illidari"] = {
235893,
},
["Area Fluttuante Arcana"] = {
235895,
},
["Pozione Scioglicarne"] = {
235896,
},
["Fede nella Fratellanza"] = {
235897,
235898,
},
["Vilincisione"] = {
235901,
},
["Guard Points Driver"] = {
235902,
},
["Ispirazione Demoniaca"] = {
235908,
235909,
386858,
386861,
},
["Trasporto: Sale del Valore"] = {
235929,
1277827,
},
["Sussurri"] = {
235930,
235931,
300259,
306128,
306132,
306138,
},
["Stoffa a Iniezione Pirotecnica"] = {
235940,
},
["Supremazia di Comando"] = {
235941,
},
["Consumo Marciume"] = {
235942,
},
["Evocazione: Leoni Infernali"] = {
235948,
235949,
},
["Gabbia d'Ossa"] = {
235952,
},
["Furia del Sole"] = {
235953,
235954,
235955,
236423,
341316,
},
["Vilintrappolamento"] = {
235957,
235958,
235959,
235960,
235962,
235970,
},
["Oscurità Ghermitrice"] = {
235968,
458099,
},
["Alle Sale del Valore"] = {
235971,
235972,
},
["Furia di Vilsangue"] = {
235977,
},
["Cosmetic Portal Channel"] = {
235981,
235987,
},
["Fel Bombardment - Projectile"] = {
235986,
},
["Grida Tormentate"] = {
235988,
235989,
236011,
236065,
238018,
238570,
},
["Tossina Fertile"] = {
235990,
},
["Desiderio Ardente di Kil'jaeden"] = {
235991,
235999,
236062,
237665,
},
["Cosmetic Fel Orb"] = {
235994,
},
["Sono una Tartaruga"] = {
235997,
},
["Volto del Terrore"] = {
236003,
242668,
242677,
},
["Damrul Fight - Scene"] = {
236004,
},
["Sale del Valore"] = {
236006,
},
["Client Scene - Fade In/Out"] = {
236007,
259864,
343478,
},
["Damrul Fight - Setup"] = {
236009,
},
["Rapidità di Malorne"] = {
236012,
236147,
},
["Privé Gratuito"] = {
236013,
},
["Teletrasporto: Damrul"] = {
236017,
},
["Forza della Selva"] = {
236019,
236440,
236716,
289045,
},
["Damrul Fight - Begin Fighting"] = {
236022,
},
["Abolizione della Corruzione"] = {
236024,
236643,
},
["Menomazione Infuriata"] = {
236025,
236026,
},
["Damrul Sconfitto"] = {
236028,
},
["Omanawkwa Fight - Scene"] = {
236030,
},
["Omanawkwa Fight - Setup"] = {
236031,
},
["Omanawkwa Fight - Begin Fighting"] = {
236032,
},
["Omanawkwa Sconfitto"] = {
236043,
},
["Asrea Sconfitta"] = {
236044,
},
["Asrea Fight - Scene"] = {
236045,
},
["Asrea Fight - Setup"] = {
236046,
},
["Asrea Fight - Begin Fighting"] = {
236047,
},
["Damrul Sfidato"] = {
236048,
},
["Omanawkwa Sfidato"] = {
236049,
},
["Larva"] = {
236054,
236055,
236057,
},
["Conversation Intro"] = {
236056,
243645,
243989,
246498,
249020,
249940,
250196,
},
["Velocità Frenetica"] = {
236058,
236060,
},
["Imbrigliamento del Vile"] = {
236059,
},
["Cosmetic Drake Channel"] = {
236063,
236064,
},
["Attimo di Lucidità"] = {
236068,
307530,
360428,
},
["Polline Vile"] = {
236070,
236071,
236073,
236074,
},
["Anima Avvizzita"] = {
236076,
346913,
1293781,
},
["Aiuto di Cantombroso"] = {
236078,
236079,
},
["Ship Spawned"] = {
236082,
},
["Cenere in Polvere"] = {
236106,
383283,
383300,
},
["Broken Shore Intro Conversation"] = {
236107,
},
["Viticcio di Cristallo"] = {
236108,
},
["Play Scene - Stormheim Legion Ship Spawn"] = {
236109,
},
["Semina e Raccogli"] = {
236114,
281494,
},
["Teletrasporto Incorporeo"] = {
236115,
236224,
},
["Cosmetic Rune Channel"] = {
236116,
236117,
},
["Cosmetic Fel Sparks"] = {
236118,
237390,
},
["Energizzazione Viticcio"] = {
236119,
},
["Consumo Viticcio"] = {
236120,
236124,
},
["Cosmetic Altar Channel"] = {
236121,
236122,
},
["Cosmetic Fel Lightning Orb"] = {
236123,
},
["Conversation - Ready for Assault"] = {
236125,
},
["Evocazione: Viticcio"] = {
236126,
236127,
},
["Spore Energizzate"] = {
236128,
},
["Aura Energia degli Imp"] = {
236136,
},
["Vilcorrotto"] = {
236137,
239088,
239444,
248978,
248979,
250631,
},
["Jeremy's Flight Aura"] = {
236139,
},
["Sovraccarico di Fuoco dell'Imp"] = {
236140,
236143,
},
["Esplosione Razziatore"] = {
236141,
},
["Maestro Mutaforma"] = {
236144,
236185,
236187,
236188,
289237,
290640,
295966,
411143,
411144,
411146,
411231,
411266,
411267,
411269,
411270,
},
["Gancio di Tritacarne"] = {
236146,
236159,
},
["Velocità Ruggente"] = {
236148,
},
["Cosmetic Periodic Fel Scorch"] = {
236151,
},
["Frenesia Furente"] = {
236153,
236665,
},
["Zona della Piaga"] = {
236161,
236163,
243095,
},
["[DNT] Kill Credit - Entered Heroes' Rest"] = {
236166,
},
["Cosmetic Fel Cannon Channel"] = {
236168,
236169,
},
["Lezioni sullo Spazio-Tempo"] = {
236174,
236176,
281496,
},
["Razziatore del Fuoco"] = {
236175,
236223,
},
["Razziatore del Sole"] = {
236182,
236225,
},
["Infusione Demoniaca"] = {
236189,
},
["Evocazione: Pterodattilo"] = {
236192,
},
["Sputo di Bile"] = {
236197,
236210,
236211,
241343,
241344,
242468,
242472,
242566,
260641,
267997,
316254,
316257,
320593,
320651,
320673,
320676,
326746,
326747,
326748,
326749,
426574,
426576,
1213376,
},
["Lealtà del Risvegliatore"] = {
236199,
236200,
281495,
},
["Borsellino Mordicchiato del Combattente"] = {
236201,
},
["Borsellino Stiloso del Combattente"] = {
236202,
},
["Borsellino Piumato del Combattente"] = {
236203,
},
["Borsellino Iniziale del Combattente"] = {
236205,
},
["Borsellino Macchiato del Combattente"] = {
236206,
},
["Borsellino Sanguinario del Combattente"] = {
236207,
},
["Borsellino Agile del Combattente"] = {
236208,
},
["Asrea Sfidata"] = {
236212,
},
["Guardiano della Morte"] = {
236213,
},
["Evocazione: Triceratopo"] = {
236214,
},
["Raccolta Impulsi Unità"] = {
236216,
},
["Evocazione: Aethas il Predatore del Sole"] = {
236218,
},
["Conversione Anime"] = {
236228,
252689,
},
["Urlo Primordiale"] = {
236230,
},
["Launch Scenario"] = {
236232,
236350,
},
["Rivelazione Brutale"] = {
236234,
},
["Putrefazione d'Anima"] = {
236235,
236241,
237588,
323693,
323718,
323733,
323734,
325640,
331623,
337444,
340655,
358272,
386997,
386998,
440348,
},
["Scudo del Protettore"] = {
236240,
},
["Bug 485783 - Positioner difference depending on caster"] = {
236246,
},
["Adeguamento Livello"] = {
236254,
},
["Fuga di Cantombroso"] = {
236265,
},
["Creep Camp - On All Killed"] = {
236267,
},
["Sovraccarico d'Ombra dell'Imp"] = {
236269,
236274,
236275,
},
["Infusione di Caos"] = {
236272,
},
["Prigioniero di Belac"] = {
236283,
},
["Yaklavaggio Portatile"] = {
236284,
},
["Tylarr Covagronn"] = {
236285,
},
["Odyn Talking Head - Damrul Defeated"] = {
236286,
},
["Odyn Talking Head - Omanawkwa Defeated"] = {
236287,
},
["Odyn Talking Head - Asrea Defeated"] = {
236288,
},
["Odyn Talking Head - Final Fight 01"] = {
236289,
},
["Odyn Talking Head - Final Fight 02"] = {
236290,
},
["Odyn Talking Head - Final Fight 03"] = {
236291,
},
["Hrefna Fight - Scene"] = {
236292,
},
["Hrefna Fight - Setup"] = {
236293,
},
["Hrefna Fight - Begin Fighting"] = {
236294,
},
["Hrefna Sconfitta"] = {
236295,
},
["Fossa di Pece"] = {
236297,
259035,
},
["Tiro Incorporeo"] = {
236304,
236305,
236306,
237570,
248911,
},
["Tempesta della Distruzione"] = {
236308,
424597,
},
["Fuoriuscita"] = {
236314,
236315,
236316,
388923,
462327,
462332,
468485,
1306372,
},
["Kit d'Emergenza per Viaggiatori in Mongolfiera"] = {
236318,
236323,
},
["Trasporto: Enclave dei Guerrieri"] = {
236319,
},
["Bruciatura Stellare"] = {
236329,
},
["Vulnerabilità Astrale"] = {
236330,
},
["Assorbimento Pece"] = {
236335,
236339,
243931,
},
["Pece Solidificata"] = {
236336,
},
["Pece Ribollente"] = {
236338,
},
["Balzo Fiero"] = {
236344,
236345,
},
["Schnottz Deve Andare"] = {
236346,
236349,
236371,
},
["Essenza Vincolata"] = {
236351,
238580,
238585,
},
["Non Intimidito"] = {
236352,
},
["Fiamme di Xoroth"] = {
236354,
236355,
236356,
244607,
429657,
},
["Fonte di Elune"] = {
236357,
},
["Assalto di Pece"] = {
236358,
},
["Incastonato nella Pece"] = {
236360,
},
["Evocazione: Vilmorbo"] = {
236362,
},
["Veleno di Vilfauce"] = {
236372,
},
["Riflesso dell'Ombra: Lamentoso"] = {
236378,
},
["Lamento Penoso"] = {
236381,
241564,
241597,
},
["Avatar di Eyir"] = {
236390,
238434,
},
["Ultima Chiamata"] = {
236391,
236392,
242684,
443446,
468942,
468945,
468949,
468952,
470974,
1250126,
},
["Raise Daumyr Spawn"] = {
236416,
},
["Oggetti Smarriti: Cappelli"] = {
236417,
},
["Difesa di Aegwynn"] = {
236420,
241565,
241569,
241593,
},
["Barra d'Energia dell'Egida"] = {
236421,
},
["Egida Risucchiata"] = {
236424,
},
["Odyn Free Drakes Conversation"] = {
236425,
},
["Odyn Bombing Run Conversation"] = {
236426,
},
["Odyn Sabotage Ship Conversation"] = {
236427,
},
["Odyn Weaken Ship Conversation"] = {
236428,
},
["Odyn Final Congrats Conversation"] = {
236429,
},
["Terreno Bruciato"] = {
236434,
},
["Grembiule d'Ossa del Macellaio"] = {
236446,
236447,
},
["Protocollo di Fortificazione"] = {
236450,
},
["Vendetta dell'Inserviente"] = {
236452,
236453,
},
["Cosmetic - Starfall State Channel"] = {
236462,
},
["Scenario di Stromheim"] = {
236463,
},
["Disgregazione"] = {
236466,
},
["Mollusco Perlescente"] = {
236467,
265135,
},
["Cosa dell'Incubo"] = {
236470,
},
["Evocazione: Mongolfiera, Valle dei Quattro Venti"] = {
236472,
},
["Inizio Ammasso Letale"] = {
236473,
},
["Riflesso Lamentoso"] = {
236475,
252715,
},
["Balzo di Vilfuoco"] = {
236476,
},
["Protezioni Inconsistenti di Cuorquercia"] = {
236478,
236479,
},
["Ride Freed Drake & Set Phase"] = {
236485,
},
["Anima del Demone Potenziata"] = {
236492,
},
["Scoperta della Storia di Odyn"] = {
236495,
},
["Riflesso dell'Ombra: Maligno"] = {
236498,
},
["Radiosità Definitiva"] = {
236499,
},
["Riflesso Maligno"] = {
236500,
},
["Brandimarea"] = {
236501,
236502,
},
["Assorbimento Essenza Demoniaca"] = {
236503,
},
["Quietus"] = {
236507,
236595,
236673,
236678,
242620,
449634,
},
["Scoperta della Storia dei Valarjar"] = {
236508,
},
["Bruciore Lunare"] = {
236518,
236519,
},
["Spore Velenose"] = {
236524,
244338,
308279,
373761,
},
["Depietrificazione"] = {
236525,
},
["Piante Sferzanti Fulminanti"] = {
236527,
236592,
239756,
},
["Onda d'Oscurità"] = {
236528,
},
["Lama del Crepuscolo"] = {
236529,
236541,
237561,
},
["Mod Scale +25%"] = {
236530,
},
["Sacco di Beni Riciclati"] = {
236535,
},
["Kill Credit: Power Source"] = {
236536,
},
["Rilascio Sacco di Beni Recuperati"] = {
236538,
},
["Cosmetic Stormheim Portal Look"] = {
236539,
},
["Condanna Scissa"] = {
236542,
236563,
236564,
},
["Scissione Condannata"] = {
236544,
236567,
236568,
},
["Sterminio di Zek"] = {
236545,
236546,
},
["Lama Lunare"] = {
236547,
282269,
282271,
286274,
},
["Scorporamento"] = {
236550,
},
["Velo dell'Ingannatore"] = {
236555,
241983,
242696,
},
["Tempesta Elementale"] = {
236558,
392768,
},
["Catene degli Illidari"] = {
236559,
236576,
},
["Cosmetic - Army of the Dead Channel"] = {
236565,
240012,
},
["Carica della Custode"] = {
236569,
236609,
},
["Lame Oscure"] = {
236571,
236573,
236577,
236591,
236593,
236604,
237666,
238460,
239419,
239422,
240970,
241588,
242004,
},
["Individuazione Anima del Demone"] = {
236578,
},
["Eruzione Acida"] = {
236582,
236583,
236587,
449734,
452806,
462555,
},
["Angoscia Maligna"] = {
236597,
236631,
244392,
},
["Angoscia d'Anima"] = {
236602,
},
["Balzo Celeste: Riva Dispersa"] = {
236624,
241928,
241931,
},
["Elettrocuzione Floreale"] = {
236627,
238673,
240839,
},
["Traslocazione Tesoro"] = {
236629,
},
["Teletrasporto: Maelstrom"] = {
236635,
296681,
},
["Demonificato"] = {
236636,
},
["Neutrale"] = {
236637,
244531,
},
["Trasformazione dei Drachilingua"] = {
236638,
},
["Piante Sferzanti Succulente"] = {
236639,
},
["Tramortimento Tossico"] = {
236640,
239037,
},
["Vilfrantumazione"] = {
236642,
},
["Oro"] = {
236648,
246829,
308005,
384520,
415567,
466240,
1216292,
1216293,
},
["Viola"] = {
236649,
291525,
1220849,
},
["Demonificazione"] = {
236661,
},
["Invocatore del Ghiaccio"] = {
236662,
},
["Metamorfosi Personale"] = {
236664,
},
["Magia dei Mogu"] = {
236667,
},
["Tiro al Pipistrello"] = {
236676,
},
["Salto del Baneling"] = {
236680,
},
["Infusione Vile"] = {
236682,
236684,
236685,
394863,
},
["Ossa Nude"] = {
236686,
},
["Catene Demoniache"] = {
236687,
},
["Fragment of Creation Cosmetic Missile"] = {
236690,
},
["Dummy - Interrogate"] = {
236691,
},
["Open Portal 05"] = {
236692,
},
["Cosmetic - Warlock Summon Channeling"] = {
236693,
},
["Richiamo di Lunartiglio"] = {
236694,
},
["Portal Trigger 05"] = {
236695,
},
["Strillo Mortale"] = {
236697,
},
["Disgregata"] = {
236707,
},
["Fragment of Obliteration Cosmetic Missile"] = {
236708,
},
["Riflesso dell'Ombra: Esplosivo"] = {
236710,
},
["Riflesso Esplosivo"] = {
236711,
},
["Faro Lunare"] = {
236712,
},
["Raffica Lunare"] = {
236717,
236726,
237351,
},
["Kill Credit: \"The Fox and the Hound, Part 3, Calm the Fox\""] = {
236718,
},
["Attivazione Potenziamento"] = {
236721,
357857,
357861,
357868,
357874,
358804,
},
["Dono dell'Imperatore"] = {
236722,
},
["Verifica"] = {
236729,
326953,
327044,
327861,
355690,
383378,
444765,
444766,
},
["Scoperto!"] = {
236733,
},
["Minaccia Rituale"] = {
236734,
},
["Blade's Edge Arena King VO Cooldown Aura"] = {
236744,
},
["Piaga con Pustole"] = {
236761,
},
["Credit - Huntsman Questioned"] = {
236764,
},
["Credit - Priestess Questioned"] = {
236765,
},
["Credit - Watcher Questioned"] = {
236767,
},
["Forza Mentale"] = {
236771,
},
["Silver Hand Knight Blessing of Kings Trigger"] = {
236774,
},
["Trappola ad Alto Potenziale"] = {
236775,
236776,
236777,
},
["Transition to Battlefield"] = {
236778,
},
["7.2 Class Hall - Maximillian - Aqcuisition - Kickoff - Pickup Item"] = {
236779,
},
["Esplosione Torta 01"] = {
236781,
},
["Esplosione Torta 02"] = {
236782,
},
["Esplosione Carne 01"] = {
236784,
},
["Esplosione Carne 02"] = {
236786,
},
["Schianto Tossico"] = {
236793,
236794,
236796,
236808,
236809,
},
["7.2 Class Hall - Maximillian of Northshire - Aqcuisition - 03 - Force Completion"] = {
236797,
},
["Schianto Furioso"] = {
236798,
236799,
},
["Evocazione: Zombi della Piaga"] = {
236803,
236805,
},
["Tu No Prendere Candela!"] = {
236804,
236844,
},
["Cappio Marcio"] = {
236811,
},
["Sangrieras"] = {
236821,
396592,
},
["Scudo di Zoccolo Ferreo"] = {
236828,
238039,
},
["Contusione di Zoccolo Ferreo"] = {
236829,
236830,
236831,
},
["Sentiero di Eyir"] = {
236834,
236835,
236836,
237094,
238465,
},
["Carica Solare"] = {
236837,
236838,
236843,
236895,
236901,
1265151,
1265155,
1265163,
1265172,
1265192,
1265262,
1265292,
},
["Luce Lenitiva"] = {
236846,
},
["Cosmetic Fel Bomb"] = {
236852,
236853,
236865,
},
["Sedia 1"] = {
236858,
},
["Salto Celeste 01"] = {
236866,
},
["Sky Jump 01"] = {
236867,
},
["Salto Celeste 02"] = {
236868,
},
["Sky Jump 02"] = {
236869,
},
["Salto Celeste 03"] = {
236870,
},
["Sky Jump 03"] = {
236871,
},
["Sky Jump 04"] = {
236872,
},
["Salto Celeste 04"] = {
236873,
},
["Klunk"] = {
236875,
236886,
236894,
236913,
236914,
236932,
},
["Evocazione: Fiammette"] = {
236888,
236889,
236890,
236891,
236892,
384139,
384140,
},
["Cosmetic Fel Lightning Channel (Self)"] = {
236902,
},
["Vigore Crepitante"] = {
236907,
236909,
},
["Scarto in Basso"] = {
236923,
},
["Scarto in Alto"] = {
236924,
},
["Palla in Gioco"] = {
236926,
},
["Punto di Cattura 1"] = {
236931,
},
["Contusione!"] = {
236945,
419840,
419841,
},
["Lancio del Caos"] = {
236947,
},
["Lancia Spazzante"] = {
236948,
236972,
238448,
238449,
238450,
238451,
238453,
378950,
},
["Zanne Sinistre"] = {
236952,
236954,
},
["Morte Fiammeggiante"] = {
236966,
},
["Territorio Controllato dall'Alleanza"] = {
236968,
},
["Punto di Cattura 2"] = {
236976,
},
["Guarigione Antica"] = {
236982,
},
["Spedizione Scontri tra Mascotte: Miniere della Morte"] = {
237003,
},
["Lancia Glaciale"] = {
237004,
237005,
237012,
237026,
},
["Mod Scale 90-100%"] = {
237007,
},
["Scheggia Pungente"] = {
237033,
},
["7.2 Broken Shore - Buildings - Mage Tower - Set Tracking Currency to 0"] = {
237065,
},
["Folgore del Tuono"] = {
237068,
237069,
},
["Nave della Legione Infuocata"] = {
237072,
},
["Vitalità Mistica"] = {
237076,
},
["Smistamento Posta"] = {
237081,
261854,
},
["Uscita"] = {
237082,
266495,
284794,
284795,
287486,
291531,
351305,
351406,
351477,
351844,
351945,
352350,
354806,
363652,
363653,
370684,
370685,
392327,
404786,
404798,
423793,
424700,
428108,
457935,
459439,
460683,
461052,
469212,
470340,
470341,
1221147,
1221205,
1221206,
1226554,
1239286,
1249798,
1252129,
1252447,
1253288,
1262407,
1262617,
1282067,
1285790,
1285792,
},
["Launch Azsuna DS Scenario"] = {
237126,
},
["Ricerca Disponibile"] = {
237128,
237133,
237387,
237389,
},
["7.2 Broken Shore - Buildings - Enable Mage Tower Buff for Player"] = {
237135,
},
["General Trigger 19 (Target Self and Summons)"] = {
237136,
},
["Esperto"] = {
237137,
},
["NONE"] = {
237140,
240978,
240983,
240984,
240990,
},
["Frenesia del Pipistrello"] = {
237172,
},
["Esploratore Rianimato"] = {
237177,
237185,
},
["Nel Panico"] = {
237179,
237182,
333215,
},
["Sguardo Timido"] = {
237180,
237181,
},
["Mago Risorto"] = {
237184,
},
["Arciera Rianimata"] = {
237186,
},
["Blade Dance: Cosmetic Attacks"] = {
237195,
},
["Rinforzi degli Illidari: Battito del Cuore"] = {
237214,
237999,
},
["Spawn with Stun (Until Cancelled) w/ Stun Anim"] = {
237219,
},
["Cristallo Raccolto"] = {
237242,
},
["Venti Contaminati"] = {
237247,
},
["Drake Barrier Visual"] = {
237248,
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
["Evocazione: Boss Arcano"] = {
237272,
},
["Mazza Ferrata Polverizzante"] = {
237276,
},
["Evocazione: Boss del Fuoco"] = {
237277,
},
["Portale del Maldestriero"] = {
237280,
},
["Evocazione: Boss del Gelo"] = {
237281,
},
["Melee Override [DNT]"] = {
237284,
},
["Saprofago delle Dune"] = {
237286,
},
["Iena d'Alabastro"] = {
237287,
},
["Redini della Iena da Guerra d'Onice"] = {
237288,
288378,
},
["Ritorno a Xoroth"] = {
237289,
},
["Trasporto Bottino"] = {
237290,
271613,
},
["Tremolio"] = {
237294,
273193,
307743,
428780,
428783,
428784,
},
["Complete Artifact Research (Do not Localize)"] = {
237310,
237311,
237313,
237314,
237315,
237316,
237317,
237318,
237319,
237321,
237322,
237323,
},
["Create Artifact Knowledge Shipment - Hunter (Do Not Localize)"] = {
237329,
},
["Energizzazione di Goroth"] = {
237333,
},
["Salto sul Bersaglio"] = {
237347,
},
["Barrel Ride Achievement Credit"] = {
237348,
},
["Detonazione Celeste"] = {
237352,
},
["Create Artifact Knowledge Shipment - Death Knight (Do Not Localize)"] = {
237358,
},
["Create Artifact Knowledge Shipment - Demon Hunter (Do Not Localize)"] = {
237360,
},
["Create Artifact Knowledge Shipment - Druid (Do Not Localize)"] = {
237361,
},
["Create Artifact Knowledge Shipment - Mage (Do Not Localize)"] = {
237362,
},
["Create Artifact Knowledge Shipment - Monk  (Do Not Localize)"] = {
237363,
},
["Create Artifact Knowledge Shipment - Paladin (Do Not Localize)"] = {
237364,
},
["Create Artifact Knowledge Shipment - Priest (Do Not Localize)"] = {
237365,
},
["Create Artifact Knowledge Shipment - Rogue (Do Not Localize)"] = {
237366,
},
["Create Artifact Knowledge Shipment - Shaman (Do Not Localize)"] = {
237367,
},
["Create Artifact Knowledge Shipment - Warlock (Do Not Localize)"] = {
237368,
},
["Create Artifact Knowledge Shipment - Warrior (Do Not Localize)"] = {
237369,
},
["Squarcio Planare"] = {
237370,
},
["Complete Artifact Knowledge Shipments - Master (Do Not Localize)"] = {
237374,
},
["Cosmetic Construct Channel"] = {
237378,
},
["Cosmetic Crystal Channel"] = {
237380,
},
["AI Cast - Destroying"] = {
237385,
},
["Spazzata di Spine"] = {
237386,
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
["Discesa nel Vuoto"] = {
237551,
},
["Aura Guardia dei Cieli del Kirin Tor"] = {
237553,
},
["Mod Scale -25%"] = {
237554,
},
["FX Test - Terrie - EdgeFade Hack"] = {
237555,
},
["Vilrinvigorimento"] = {
237558,
},
["Hunter Mount Scenario"] = {
237559,
},
["Pioggia Bruciante"] = {
237565,
237566,
237567,
237568,
},
["Celerità Bruciante"] = {
237573,
237577,
237583,
},
["Fel Burn (Cosmetic)"] = {
237579,
},
["Credit - Bloodbringer Gossip"] = {
237580,
},
["Viltoccato"] = {
237582,
239407,
1231982,
1293510,
1293546,
},
["Fel Blood - Cosmetic"] = {
237586,
},
["Riflesso dell'Ombra: Disperato"] = {
237590,
},
["Earth Cyclone Visual"] = {
237592,
},
["Canalizzazione dell'Elementale dell'Aria"] = {
237595,
},
["Squartamento Rovente"] = {
237596,
240293,
240294,
240295,
245857,
245858,
245859,
245861,
1253950,
1253953,
1255208,
1255335,
1255348,
1257701,
1257721,
1257722,
1257736,
1257745,
1278803,
1278866,
1278878,
},
["Scared Cosmetic"] = {
237597,
},
["Evocazione: Aquila da Guerra"] = {
237603,
238554,
},
["Light Ray Sound Bunny"] = {
237604,
},
["Protezione di Corno Celeste"] = {
237606,
},
["Trasporto Birra"] = {
237608,
},
["Richiamo dell'Aquila da Guerra"] = {
237609,
},
["Evocazione: Birraio Triplo Malto"] = {
237610,
237612,
237614,
},
["Birraio Triplo Malto"] = {
237611,
237613,
237615,
},
["Ping Passenger"] = {
237617,
303754,
307171,
350753,
},
["Ping Brewer 1"] = {
237619,
},
["Ping Brewer 2"] = {
237620,
},
["Ping Brewer 3"] = {
237621,
},
["Teleport to God Queen Scenario [DNT]"] = {
237622,
237664,
241107,
},
["Dummy Ping Defender"] = {
237626,
},
["Lama Spettrale"] = {
237633,
},
["Cosmetic Fireball"] = {
237639,
},
["Cosmetic Pyroblast"] = {
237640,
},
["Cosmetic Fire Blast"] = {
237641,
},
["Cosmetic Meteor"] = {
237642,
},
["Cosmetic Arcane Blast"] = {
237643,
},
["Cosmetic Arcane Barrage"] = {
237644,
},
["Cosmetic Arcane Missile (Missile)"] = {
237645,
},
["Cosmetic Arcane Missile (Channel)"] = {
237646,
},
["Cosmetic Arcane Orb"] = {
237647,
},
["7.2 Scenario - Azsuna - Fel Fireball Stalker Cosmetic - RZN"] = {
237648,
},
["Cosmetic Frostbolt"] = {
237649,
},
["Cosmetic Ice Lance"] = {
237650,
},
["Cosmetic Flurry"] = {
237651,
},
["Generazione Sfida Vilimp"] = {
237653,
},
["Vilradiazione Superiore"] = {
237655,
},
["Vilradiazione Letale"] = {
237656,
},
["resuse"] = {
237659,
},
["Amalgama Magico"] = {
237668,
},
["Collegamento Osseo"] = {
237669,
},
["Espulsione di Vilfuoco"] = {
237671,
237672,
},
["Controllo Missione"] = {
237678,
237679,
286785,
},
["Ping Almai - WI"] = {
237682,
},
["Profanatore"] = {
237683,
},
["Fel-Fire Ejector Controller"] = {
237684,
},
["Fiamma di Thorim"] = {
237685,
},
["Hold Vertical"] = {
237686,
},
["Stato del Cibo di Fenryr"] = {
237687,
},
["Gobbo"] = {
237693,
},
["BS World Quest Mode"] = {
237707,
},
["Stato della Birra di Odyn"] = {
237709,
},
["Granata a Stordimento Arcana"] = {
237711,
237714,
237721,
},
["Ping Almai - Balcony 1"] = {
237719,
},
["Riflesso Disperato"] = {
237724,
},
["Sguardo Sprezzante"] = {
237726,
},
["Ali Oscure"] = {
237730,
237759,
237761,
237769,
237772,
237833,
239089,
469184,
469188,
469189,
469193,
469198,
469202,
469204,
},
["Difesa di Alto Monte"] = {
237734,
},
["Lancio Scenario"] = {
237735,
},
["Evocazione: Veicolo di Daumyr"] = {
237749,
237885,
},
["Farondis Assist Blue Drakes Conversation"] = {
237750,
237753,
},
["Farondis Orders Extraction Conversation"] = {
237754,
},
["Xeritas Stage 4 Orders Felweaver Conversation"] = {
237756,
},
["Xeritas Stage 5 Taunts Party Conversation"] = {
237757,
},
["Dissoluzione d'Ombra"] = {
237758,
245490,
1236693,
1237677,
},
["Assalto in Picchiata"] = {
237762,
237763,
},
["Teletrasporto: Piattaforma d'Evocazione"] = {
237767,
},
["Detonazione Lunare"] = {
237782,
241043,
},
["Ping Construct"] = {
237783,
},
["Runa Vantus - Avatar Caduto"] = {
237795,
237820,
},
["Runa Vantus - Goroth"] = {
237796,
237821,
},
["Runa Vantus - Sorelle della Luna"] = {
237797,
237822,
},
["Runa Vantus - Ancella della Vigilanza"] = {
237798,
237823,
},
["Runa Vantus - Harjatan"] = {
237799,
237824,
},
["Runa Vantus - Kil'jaeden"] = {
237800,
237825,
},
["Runa Vantus - Signora Sassz'ine"] = {
237801,
237826,
},
["Runa Vantus - Ospite della Disperazione"] = {
237802,
237827,
},
["Runa Vantus - Inquisizione Demoniaca"] = {
237803,
237828,
},
["Ping Almai - Boss Dead"] = {
237835,
},
["Almai Guardian Removal"] = {
237836,
},
["Stato della Birra dei Vrykul"] = {
237837,
},
["Ossessione su Goldrinn"] = {
237839,
},
["Scenario: Miniere della Morte"] = {
237840,
},
["Fantasma Blu"] = {
237848,
},
["Avanzamento"] = {
237849,
238432,
382295,
382296,
426302,
},
["Pattugliamento"] = {
237851,
},
["Torre del Mago Ogre"] = {
237852,
},
["Cannoni del Ponte"] = {
237853,
243589,
},
["Ritardo Dialogo"] = {
237856,
},
["Client Scene: All NPCs Cheer"] = {
237858,
},
["Clear All Shapeshifts, Transforms and Mirror Images, Then Mount"] = {
237859,
},
["Summon Imps"] = {
237861,
237863,
237864,
},
["Vilebbrezza"] = {
237872,
},
["Pozione di Cura Valorosa"] = {
237875,
},
["Pozione dell'Armatura Valorosa"] = {
237876,
},
["Spirito Calmato"] = {
237897,
},
["Ira di Daumyr"] = {
237898,
237899,
237905,
237906,
238001,
},
["Totem della Vilscarica"] = {
237903,
243224,
},
["Cosmetic - Red Ghost Aura State"] = {
237904,
},
["Scudo della Corruzione"] = {
237907,
},
["Detonazione Runica"] = {
237908,
237910,
237911,
237912,
237914,
239021,
275980,
},
["Inizio Canalizzazione"] = {
237909,
},
["Diluvio di Daumyr"] = {
237915,
},
["Inamovibile"] = {
237939,
250061,
},
["Viltotem del Vincolo Terrestre"] = {
237942,
},
["Client Scene: All NPCs Cheer IGC"] = {
237944,
},
["Sangue del Padre"] = {
237945,
237946,
},
["Rabbia del Berserker"] = {
237947,
1236727,
1236728,
1241723,
},
["Conoscenza Ancestrale"] = {
237949,
237952,
},
["Idolo dei Drogbar"] = {
237951,
237953,
237954,
237955,
},
["Riduzione Danni da Caduta"] = {
237956,
274236,
},
["Vilegida"] = {
237957,
},
["Antenato Zoccolo Ferreo"] = {
237974,
237976,
237992,
238022,
238023,
238025,
},
["Rinforzi Rari"] = {
237993,
},
["Rimanenza di Luce"] = {
237994,
238028,
},
["Geniere Inesperto"] = {
237995,
},
["Vilfuoco Ribollente"] = {
237996,
238000,
238003,
},
["Tramortimento Debole"] = {
237997,
},
["Spirit Visual State"] = {
238002,
},
["Nova Arcana Cataclismica"] = {
238005,
},
["Vehicle Dummy 1"] = {
238007,
},
["Vehicle Dummy 2"] = {
238008,
},
["Minerva a Cavallo della Bomba di Daumyr"] = {
238009,
},
["Evocazione: Sciamano Chioma Ricca"] = {
238013,
},
["Globo del Valore"] = {
238014,
238017,
238019,
238020,
243584,
},
["Warn Players of Force Nova"] = {
238016,
},
["Vicinanza Aquile di Corno Celeste"] = {
238034,
},
["Echi di Luce"] = {
238035,
238037,
238041,
238311,
},
["Canalizzazione di Mor'zul"] = {
238036,
},
["Banchetto di Carogne"] = {
238042,
},
["Gelo Runico"] = {
238043,
},
["Occhi Spalancati"] = {
238045,
},
["Calvario Persistente"] = {
238046,
},
["Luce della Stella della Sera"] = {
238047,
},
["Luce Lunare Scintillante"] = {
238049,
},
["Rigenerazione Eterna"] = {
238050,
},
["Serpenti Sinuosi"] = {
238051,
},
["Frecce Infallibili"] = {
238052,
},
["Fauci della Mangusta"] = {
238053,
},
["Intensità di Aegwynn"] = {
238054,
},
["Preriscaldamento"] = {
238055,
},
["Lancia d'Ossidiana"] = {
238056,
},
["Sorso dell'Oscuramento"] = {
238057,
},
["Tentacoli della Palingenesi"] = {
238058,
},
["Sdoppiamento della Personalità"] = {
238059,
316473,
316481,
316484,
316510,
316528,
316529,
316536,
316600,
},
["Munificenza di Tyr"] = {
238060,
},
["Egida Sacra"] = {
238061,
385515,
},
["Verdetto Virtuoso"] = {
238062,
238996,
267610,
267611,
},
["Clemenza"] = {
238063,
},
["Carezza dei Naaru"] = {
238064,
},
["Oscurità Demoniaca"] = {
238065,
},
["Strangolatore"] = {
238066,
},
["Sciabolametria"] = {
238067,
},
["Destabilizzazione Elementale"] = {
238069,
},
["Martello Dirompente"] = {
238070,
},
["Calcamaree"] = {
238071,
},
["Vaglio"] = {
238072,
},
["Mano Sinistra dell'Oscurità"] = {
238073,
238998,
},
["Tempesta di Spade"] = {
238075,
261581,
261583,
385512,
388903,
439601,
},
["Impulso della Battaglia"] = {
238076,
},
["Bastione degli Aspetti"] = {
238077,
},
["Brividi Runici"] = {
238079,
},
["Anime Eruttanti"] = {
238082,
243160,
},
["Crescita e Declino"] = {
238083,
239952,
},
["Furia di Grigiomanto"] = {
238084,
240670,
},
["Rigenerazione Implementata"] = {
238085,
},
["Gioia della Primavera"] = {
238086,
240484,
},
["Selva Tonante"] = {
238087,
243234,
},
["Piedi del Vento"] = {
238088,
240777,
},
["Assalto Vincolato"] = {
238089,
},
["Avarizia di Aluneth"] = {
238090,
},
["Calore della Fenice"] = {
238091,
240671,
},
["Pioggia Congelante"] = {
238092,
240555,
270232,
270233,
},
["Nebbie Espansive"] = {
238094,
},
["Maestro delle Combinazioni"] = {
238095,
240672,
},
["Difensore della Verità"] = {
238097,
240059,
},
["Benedizione di Brandicenere"] = {
238098,
242981,
},
["Tirannia del Dolore"] = {
238099,
242094,
},
["Pietà dell'Angelo"] = {
238100,
},
["Mistura Densa"] = {
238102,
240523,
240525,
},
["Vigore della Lamanera"] = {
238103,
},
["Maelstrom Rigonfio"] = {
238105,
381707,
},
["Venti del Cambiamento"] = {
238106,
381517,
381518,
383059,
},
["Semi Sinistri"] = {
238108,
},
["Fauci d'Ombra"] = {
238109,
242922,
1227814,
},
["Calamità Senza Pietà"] = {
238110,
243011,
387522,
387547,
},
["Anima del Massacro"] = {
238111,
240432,
},
["Giuramento di Sangue"] = {
238112,
},
["Scaglie Luccicanti"] = {
238113,
},
["Bevitore d'Anime"] = {
238114,
240558,
261021,
294332,
294333,
295005,
469638,
},
["Disintegratore Cristallino"] = {
238115,
},
["Artigli Neri"] = {
238116,
},
["Massacro Caotico"] = {
238117,
},
["Invocazione Circadiana"] = {
238119,
240606,
240607,
},
["Fragilità dello Spargisangue"] = {
238120,
},
["Falciata Propositiva"] = {
238121,
},
["Comandante Cobra"] = {
238123,
243042,
},
["Scarica Ciclonica"] = {
238124,
242712,
},
["Echi di Ohn'ahra"] = {
238125,
},
["Spaziotempo"] = {
238126,
240689,
240692,
},
["Volo Radente"] = {
238127,
375613,
1266151,
1266165,
},
["Eruzione Glaciale"] = {
238128,
242851,
},
["Bevuta Veloce"] = {
238129,
383764,
388505,
},
["Sussurri di Shaohao"] = {
238130,
242400,
},
["Alba Sacra"] = {
238132,
243174,
},
["Sostenitore Benedetto"] = {
238133,
242869,
},
["Giudizio dell'Indegno"] = {
238134,
},
["Barriera Eterna"] = {
238135,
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
["Increspatura Cosmica"] = {
238136,
243241,
},
["Sferzata di Pazzia"] = {
238137,
240843,
344838,
},
["Circolazione Sinistra"] = {
238138,
},
["Giochi Truccati"] = {
238139,
240837,
256170,
256171,
},
["Tempesta Sismica"] = {
238141,
},
["Fiamme Sferzanti"] = {
238142,
240842,
334046,
334168,
},
["Acque Profonde"] = {
238143,
276816,
295530,
295531,
295570,
313173,
313186,
313187,
313190,
1284945,
1284952,
},
["Ascesa di Thal'kiel"] = {
238145,
242832,
},
["Fenditura Infuocata"] = {
238146,
242983,
243045,
249252,
249253,
249254,
423874,
423884,
1280875,
},
["Precisione dell'Esecutore"] = {
238147,
242188,
262128,
272866,
272867,
272870,
386633,
386634,
},
["Morte e Gloria"] = {
238148,
},
["Tuono di Neltharion"] = {
238149,
243016,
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
238215,
238216,
238217,
238218,
238219,
238220,
238221,
238222,
238223,
238224,
238225,
238226,
238227,
238228,
238229,
238230,
238231,
238232,
238233,
238235,
238236,
238237,
238238,
238239,
238240,
238241,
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
238278,
238279,
238280,
238281,
238282,
238283,
238284,
238285,
238286,
238287,
238288,
238289,
238290,
238291,
238292,
238293,
238294,
238295,
238296,
238297,
238298,
238436,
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
239910,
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
305183,
306454,
449788,
},
["Pylon Beam"] = {
238244,
},
["Catena Avvinghiante"] = {
238253,
},
["Terreno Impervio"] = {
238300,
369336,
369337,
},
["Evocazione: Spirito Alto Nobile Docile"] = {
238301,
},
["Mod Scale 100%"] = {
238309,
},
["Evocazione: Nodo Remunerativo"] = {
238314,
238404,
},
["Rimanenza di Vile"] = {
238316,
238408,
},
["Trasformazione: Alto Nobile"] = {
238317,
},
["Tempesta Turbinante"] = {
238319,
238326,
238327,
238334,
1250024,
},
["Spedizione Scontri tra Mascotte: Gnomeregan"] = {
238324,
285637,
286154,
},
["White Banish State - No Sound"] = {
238325,
},
["Raggio della Matrice"] = {
238335,
240630,
},
["Pulizie"] = {
238407,
291565,
334976,
344584,
344585,
363040,
418032,
1240460,
1250159,
},
["Evocazione: Spirito Alto Nobile Disturbato"] = {
238409,
238411,
238412,
238414,
},
["Player Cover Aura"] = {
238413,
},
["Evocazione: Fossa Comune"] = {
238415,
},
["Echi di Vile"] = {
238416,
238417,
238419,
238420,
},
["Evocazione: Diario"] = {
238421,
},
["Tribù di Alto Monte"] = {
238423,
},
["Player Cover Aura - Heal Ping"] = {
238425,
281997,
},
["Chiamata"] = {
238427,
374289,
392206,
},
["Malafiamma Ribollente"] = {
238429,
238430,
238455,
250918,
250919,
340796,
342560,
},
["Megacalcio"] = {
238437,
},
["Player Cover Aura - Resurrect Ping"] = {
238438,
},
["Evocazione: Signore delle Fosse Rianimato"] = {
238447,
},
["Destriero dell'Ira Sulfureo del Signore del Fatuo"] = {
238452,
},
["Destriero dell'Ira Maledetto del Signore del Fatuo"] = {
238454,
},
["Evocazione: Teschio del Signore delle Fosse"] = {
238456,
},
["Evocazione: Corno"] = {
238457,
},
["Residuo d'Anima"] = {
238459,
358495,
},
["Runa del Valore"] = {
238466,
},
["Luce del Plasmasogni"] = {
238467,
},
["Vilscaglie Indurite"] = {
238471,
243184,
},
["Estinzione della Vita"] = {
238472,
238475,
},
["Indurimento Vilscaglie"] = {
238473,
},
["AK"] = {
238474,
},
["Scaglie Indebolite"] = {
238476,
},
["Biblioteca Meravigliosa"] = {
238477,
238479,
243488,
243489,
243490,
243491,
243492,
243493,
243600,
243601,
243602,
243603,
243606,
243607,
243608,
243823,
},
["Nelle Terretetre"] = {
238478,
},
["Trama Avvincente"] = {
238480,
},
["Evoca Vildestriero"] = {
238481,
},
["Biografia Ingannevole"] = {
238483,
238484,
},
["Scena Introduzione"] = {
238486,
},
["Completamento Introduzione"] = {
238491,
},
["Evocazione: Nodi Demoniaci"] = {
238494,
238495,
238496,
},
["Sigillo del Giglio del Vespro"] = {
238497,
238507,
238508,
},
["Pietracupa"] = {
238498,
},
["Malafiamma Concentrata"] = {
238502,
238505,
},
["Scarica del Terrore Concentrata"] = {
238503,
},
["Arcane Dissolve Out"] = {
238504,
255976,
},
["Dissoluzione Resistenza"] = {
238506,
},
["Marcia degli Avvizziti"] = {
238509,
238510,
238511,
238512,
},
["Lancio Cassa dei Drachilingua"] = {
238520,
238522,
},
["Marchio della Resistenza"] = {
238521,
},
["Vilbarbigli"] = {
238523,
238524,
},
["Trasporto: Cengia degli Alavile"] = {
238529,
},
["Assorbimento Potere di Elune"] = {
238533,
},
["Oliare gli Ingranaggi"] = {
238534,
},
["Launch Highmountain DS Scenario"] = {
238536,
},
["Riscaldamento Scenario Sacrario di Aviana"] = {
238539,
},
["Frammenti di Mana Antichi"] = {
238541,
238542,
238546,
},
["Guarigione Demoniaca"] = {
238543,
},
["Ossessione del Verme Rintanato"] = {
238544,
},
["Sparizione Spirito di Blanche"] = {
238545,
},
["Furto Vildestriero"] = {
238547,
},
["Appunti sulla Ricerca dell'Artefatto"] = {
238548,
},
["Inizio Fase 2"] = {
238549,
},
["Birra Selvaggia"] = {
238550,
},
["Banchetto del Cacciatore"] = {
238551,
},
["Runa Vantus - Tomba di Sargeras"] = {
238555,
238577,
238578,
238579,
},
["[DNT] Activate Hidden Artifact Forge"] = {
238556,
},
["Conversation - Part I"] = {
238557,
},
["Collana ad Anelli"] = {
238561,
},
["Bile Nera"] = {
238563,
},
["Guardian RP Aura"] = {
238564,
},
["Addestratore di Pipistrelli - Alavile Selvatico in Catene"] = {
238567,
},
["Lancio Scenario \"Azeroth in pericolo\""] = {
238571,
},
["Teletrasporto: Acquitrini Selvaggi"] = {
238581,
},
["Frantumazione Perfida"] = {
238586,
251626,
253613,
},
["Aggiornamento Interazioni"] = {
238589,
239063,
241945,
287223,
319040,
336671,
350386,
448372,
1223915,
1301503,
},
["Lama Lacerante"] = {
238594,
253610,
},
["Balzo 01"] = {
238597,
238638,
},
["Balzo 02"] = {
238599,
},
["Battito del Cuore Lento"] = {
238600,
},
["Afferrato con un Rampino"] = {
238603,
},
["Saluti di Vethir"] = {
238604,
},
["Final Kill Credit"] = {
238608,
},
["Cavalcatura Alavile Selvatico"] = {
238609,
},
["Scenario Complete Credit"] = {
238610,
},
["Trasporto: Vilmartello"] = {
238611,
},
["First Kill Credit"] = {
238612,
},
["Second Kill Credit"] = {
238613,
},
["Sanguinamento Periodico"] = {
238614,
238615,
},
["Falcolupo"] = {
238625,
},
["Maledizione dei Vermi"] = {
238626,
238628,
238629,
},
["Bisboccia Notturna"] = {
238633,
238635,
},
["Cosmetic Drogbar Fist Blocker"] = {
238634,
},
["IAQ Looting"] = {
238640,
},
["Ping Ryanna"] = {
238644,
},
["Grido Selvaggio"] = {
238657,
241758,
334452,
},
["Spirito Selvatico"] = {
238658,
328520,
},
["Stato Visuale Spirito"] = {
238663,
},
["Apparizione Selvatica"] = {
238664,
238665,
238670,
238671,
},
["Fuga da Tugar"] = {
238667,
},
["Fel Arcane Beam (Cosmetic)"] = {
238672,
},
["Venti Selvaggi"] = {
238676,
238680,
241755,
357896,
357903,
357907,
357908,
385748,
428816,
428907,
428915,
428918,
},
["Satira Soffocante"] = {
238678,
},
["Lancia della Vendetta"] = {
238690,
238691,
},
["Thisalee è Vicina"] = {
238702,
239119,
239202,
},
["Trasformazione: Verme Rintanato"] = {
238703,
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
["Tasche Polverose"] = {
238986,
},
["Players In Instance Check"] = {
238987,
},
["Spine Pungenti"] = {
238990,
238991,
},
["Rabbia Vrykul"] = {
238992,
},
["Effetto Morte"] = {
238993,
},
["Vilfuoco Avvizzente"] = {
238994,
},
["Biologia Arcana"] = {
239000,
243307,
},
["Corporeo"] = {
239002,
464371,
},
["Dissonanza"] = {
239006,
239007,
239014,
239015,
288572,
312855,
343090,
364447,
409126,
1249584,
1249585,
1267201,
1268666,
1295191,
},
["Evocazione: Aquila da Guerra Prigioniera"] = {
239009,
},
["RShwayder Test 01"] = {
239012,
},
["Corazza da Guerra Forgialuce"] = {
239013,
250830,
251486,
251487,
254808,
},
["Pallore dell'Anima"] = {
239016,
239978,
},
["Distruzione Nave della Legione"] = {
239017,
241543,
241682,
},
["Guardian Cosmetics"] = {
239018,
},
["Ping Thisalee - Questgiver"] = {
239019,
239127,
},
["Lancia nella Schiena"] = {
239020,
},
["Illidan Cosmetic Combat"] = {
239024,
243271,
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
["Armonia degli Spezzalegione"] = {
239042,
242583,
242584,
242586,
243096,
},
["Arsenale: Armi del Gladiatore Selvaggio"] = {
239043,
},
["Offerta per Aviana Piazzata"] = {
239044,
},
["Lasan Stage 0 Intro Conversation"] = {
239045,
},
["Mayla Stage 2 Assistant Request Conversation"] = {
239046,
},
["Krolusk di Ossidiana"] = {
239049,
},
["Aura: Pronti per il Portale"] = {
239051,
},
["Richiamo Ragni"] = {
239052,
239053,
294454,
294460,
},
["Stomp - Credit"] = {
239055,
},
["Vilgrumo"] = {
239056,
363299,
363301,
},
["Doom Guard LT Ambush Convo"] = {
239059,
},
["Vilebbrezza Invisibile"] = {
239060,
},
["\"Lone Wolf\" Accepted"] = {
239061,
},
["Lasan & Mayla Stage 5 Escort Conversation"] = {
239066,
},
["Detonazione Frammentaria"] = {
239068,
239069,
239071,
248801,
},
["Lasan, Mayla & Commander Stage 9 Eliminate Conversation"] = {
239073,
},
["Condotto d'Ombra"] = {
239084,
239085,
},
["Kill Credit: Spotter Location"] = {
239087,
},
["Cappello Gigante"] = {
239090,
},
["Lasan & Mayla Stage 6 Review Orders Conversation"] = {
239091,
},
["Lancio Tomo degli Orrori Arcani"] = {
239101,
239113,
240429,
242836,
242837,
},
["Apparizione Creazione Spontanea"] = {
239105,
},
["Uccisione Boss Demoniaco"] = {
239108,
},
["Apparizione Disintegrazione Spontanea"] = {
239111,
},
["Highmountain Assault - Conversation"] = {
239115,
},
["Lasan Stage 10 Escape Conversation"] = {
239116,
},
["Tracciamento Missione Caccia al Tesoro"] = {
239121,
},
["Conversation - Arax'ath TH"] = {
239124,
},
["Attivazione Ritorno"] = {
239125,
},
["Richiamo Goldrinn"] = {
239126,
},
["Viaggio: Celaria"] = {
239128,
},
["Lasan Stage 6 Leaves Conversation"] = {
239134,
},
["Eruzione Tormentata"] = {
239135,
239136,
239144,
},
["Vilessenza"] = {
239137,
},
["Potenziamento Vilessenza"] = {
239138,
239139,
239140,
239141,
},
["Tomo dell'Inverno Eterno"] = {
239145,
239146,
239156,
242838,
},
["Ritorno di Thisalee al Santuario"] = {
239148,
239241,
},
["Frammentazione Spontanea"] = {
239153,
239158,
239159,
241697,
241728,
},
["Stritolamento Gravitazionale"] = {
239154,
239155,
},
["Vildissolvenza"] = {
239160,
254220,
1242968,
},
["Tomo del Silenzio Eterno"] = {
239161,
239162,
240556,
242840,
},
["Lancio Tomo del Silenzio Eterno"] = {
239163,
240554,
242841,
},
["Scelta Libro"] = {
239165,
},
["\"Nature's Advance\" Accepted"] = {
239170,
},
["Apply Moonglade Combat Phase"] = {
239174,
},
["Cosmetic Fire Patch Visual"] = {
239182,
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
331379,
468258,
},
["End Scene"] = {
239198,
239200,
239497,
239498,
240181,
},
["Oscurità Persistente"] = {
239212,
420588,
442577,
442580,
442581,
457056,
457273,
1280075,
},
["Vilcombustione"] = {
239213,
},
["Bagliore Accecante"] = {
239215,
239217,
239232,
},
["Teletrasporto: Caverna Super Segreta"] = {
239218,
239219,
},
["Protezione di Tuonelaar"] = {
239222,
},
["Volare in Salvo"] = {
239231,
},
["Distruzione Concentrata"] = {
239235,
239236,
239237,
239238,
},
["Cosmetic Whirlwind"] = {
239239,
},
["Platform Jump - East > North"] = {
239240,
},
["Platform Jump - North > East"] = {
239252,
},
["Platform Jump - East > South"] = {
239257,
},
["Platform Jump - North > West"] = {
239258,
},
["Platform Jump - West > North"] = {
239259,
},
["Platform Jump - West > South"] = {
239260,
},
["Platform Jump - South > West"] = {
239261,
},
["Platform Jump - South > East"] = {
239262,
},
["Platform Jump - Land Cosmetic"] = {
239263,
},
["Tempesta di Veleno"] = {
239265,
239266,
239268,
239269,
452881,
1309418,
},
["Acquapura"] = {
239270,
298290,
310557,
1328463,
},
["Vilfuoco del Terrore"] = {
239275,
},
["Torrente Ruggente"] = {
239277,
239279,
},
["Ragnatele Vischiose"] = {
239278,
239281,
},
["Lancio Globulo"] = {
239284,
239286,
},
["Fili Ardenti"] = {
239288,
},
["Kill Credit: Fire"] = {
239289,
},
["Trasformazione: Karla"] = {
239299,
},
["Ritorno da Acquapura"] = {
239300,
298308,
},
["Teletrasporto: Cappello di Akazamzarak"] = {
239303,
},
["Pugno Fradicio"] = {
239310,
},
["\"Grovebound\" Accepted"] = {
239311,
},
["Corno dell'Anima di Helya"] = {
239328,
},
["Vilfiltro"] = {
239331,
},
["Esilio Incubi"] = {
239334,
},
["Presenza Purificante"] = {
239336,
},
["Evocazione: Campione"] = {
239341,
239346,
},
["Evocazione: Daglop"] = {
239342,
},
["Infazzar Fuggito"] = {
239345,
},
["Vilenergia Bizzarra"] = {
239351,
},
["Gambler Intro Conversation"] = {
239355,
},
["Pasto del Campione"] = {
239356,
},
["Sfogo Angoscioso"] = {
239358,
},
["Aberrant Light Cosmetic"] = {
239359,
},
["Aberrance Pop Cover"] = {
239360,
},
["Aberrant Fel Cosmetic"] = {
239361,
},
["Pesce Balla Delizioso"] = {
239362,
239369,
239375,
239388,
239393,
239403,
},
["Ippogrifo Spettrale Rapido"] = {
239363,
},
["Cast Shadow Elune Spell"] = {
239372,
},
["Vincolato dall'Antica Scheggia"] = {
239380,
239437,
},
["Rilascio Secchio"] = {
239389,
239410,
},
["Antica Scheggia del Vincolo"] = {
239390,
},
["20% Buff"] = {
239395,
},
["10% Mitigation Buff"] = {
239396,
},
["Warm Up You Can't Take the Sky from Me Scenario"] = {
239400,
},
["Spasmi di Colpa"] = {
239401,
},
["Onda Guaritrice"] = {
239404,
239455,
239456,
239909,
},
["Toccato dalla Luce"] = {
239408,
},
["Celumbra, Dicotomia della Notte"] = {
239412,
},
["Rifugio Eterno della Sentinella"] = {
239413,
241331,
241846,
},
["Trespolo della Vigilanza"] = {
239414,
241332,
242066,
},
["Coraggio Incessante di Rethu"] = {
239415,
241330,
242597,
242599,
242601,
},
["Thunderaan Kill Credit"] = {
239416,
},
["Presa Scivolosa"] = {
239420,
},
["Eventi Finali"] = {
239421,
},
["Squalo del Terrore"] = {
239423,
239424,
239430,
239434,
239435,
239436,
},
["Cosmetic - Giant Demonic Circle"] = {
239440,
},
["Portale di Acherus"] = {
239443,
239445,
},
["Suono del Portale"] = {
239449,
},
["Tempesta di Gelo"] = {
239450,
239595,
239640,
239641,
239896,
},
["Sferzata Ghiacciata"] = {
239451,
239452,
239527,
},
["Venti Curativi"] = {
239457,
261525,
382214,
387966,
},
["Distruzione Secchio"] = {
239463,
},
["Hide Player Scene"] = {
239464,
278009,
285779,
291516,
},
["Sensazione Inspiegabile"] = {
239465,
},
["Evocazione: Visione Guida"] = {
239466,
},
["Sandstorm Cyclone - Random"] = {
239467,
},
["Aura del Linguaggio"] = {
239470,
},
["Rohash Kill Credit"] = {
239472,
},
["Rilascio Spirito"] = {
239475,
},
["Nezir Kill Credit"] = {
239478,
},
["Anshal Kill Credit"] = {
239479,
},
["Iceburg Scene"] = {
239480,
},
["Spettrale di Ghiaccio"] = {
239481,
},
["Camera Grab"] = {
239483,
},
["Comparsa di Illidan"] = {
239484,
},
["Allontanamento di Illidan"] = {
239485,
},
["Esplosione Caotica"] = {
239486,
241004,
241005,
245017,
426171,
},
["Wolf  Eating"] = {
239490,
},
["Scenario Quest Available"] = {
239493,
},
["Zanna della Piaga"] = {
239504,
},
["Lethecus Kill Credit"] = {
239516,
},
["Reaction Aura"] = {
239517,
},
["Bronze Dragon Conversation"] = {
239518,
},
["Send Event - Distressed NPC"] = {
239521,
},
["General Trigger 1 to Jarod"] = {
239542,
},
["Richiamo Infernale"] = {
239546,
414748,
},
["Richiamo Ombra del Vuoto"] = {
239547,
},
["Ingredienti Preparati"] = {
239550,
},
["Controlled Chaos Visual"] = {
239551,
239552,
239553,
},
["Red Dragon Conversation 2"] = {
239555,
},
["Death Knight Mount Scenario 1"] = {
239557,
},
["Pozza di Vilgeyser"] = {
239562,
},
["Consapevolezza Demoniaca"] = {
239564,
},
["Death Knight Mount Scenario 1 Exit"] = {
239571,
},
["Incontro con Thisalee"] = {
239572,
},
["Globo di Energia Vile"] = {
239574,
},
["Conversation - Broken Shore 1"] = {
239585,
},
["Conversation - Broken Shore 2"] = {
239588,
},
["Conversation - Broken Shore 3"] = {
239593,
},
["Conversation - Broken Shore 4"] = {
239594,
},
["Evocazione: Occhio che Tutto Vede"] = {
239623,
},
["Legion 7.2 Patch Quest Launch"] = {
239624,
},
["Conversation - Broken Shore 5"] = {
239626,
},
["Conversation - Broken Shore 6"] = {
239627,
},
["Conversation - Broken Shore 7"] = {
239628,
},
["Conversation - Broken Shore 8"] = {
239629,
},
["Conversation - Broken Shore 9"] = {
239630,
},
["Essenza Redenta"] = {
239638,
239757,
},
["Bosses - Energy Regen"] = {
239643,
},
["Viltesori"] = {
239645,
},
["Cacciatore Epico"] = {
239647,
},
["Forze dell'Ordine"] = {
239648,
},
["Assalto di Faglia"] = {
239654,
239655,
239657,
},
["Mefistroth Sconfitto"] = {
239658,
},
["Send Demonology Warlock Mephistroth Defeated Event"] = {
239659,
},
["Evocazione: Totem Truce"] = {
239662,
239664,
239678,
239679,
239680,
},
["Detonazione d'Anima"] = {
239666,
256899,
},
["Maledizione Infiammatrice"] = {
239667,
239670,
},
["Esplosione del Fuoco Fatuo"] = {
239672,
},
["Pesciofilo"] = {
239673,
240223,
},
["Gambler Flavor Conversation"] = {
239682,
239683,
239684,
239685,
239686,
},
["Lancio Borsa"] = {
239690,
},
["Infiltrato nell'Accampamento della Legione"] = {
239691,
239692,
},
["Trasfusione di Vita"] = {
239694,
239768,
239771,
},
["Detonazione Nullificante"] = {
239746,
299925,
},
["Kil'jaeden Sconfitto"] = {
239747,
239763,
},
["Send Demonology - Kil'jaeden Defeated Event"] = {
239748,
},
["Vile Crescente"] = {
239754,
239755,
239761,
239762,
239788,
239789,
239791,
239792,
239793,
239794,
246655,
246663,
246676,
249968,
249969,
249970,
250910,
},
["Reazione d'Ascia"] = {
239758,
},
["Send Blood DK - Kil'jaeden Defeated Event"] = {
239764,
},
["Insetto da Battaglia Qiraji Blu"] = {
239766,
},
["Insetto da Battaglia Qiraji Rosso"] = {
239767,
},
["Insetto da Battaglia Qiraji Viola"] = {
239769,
},
["Insetto da Battaglia Qiraji Nero"] = {
239770,
},
["Curamaree Kvaldir"] = {
239777,
},
["Don't Cast Life Funnel"] = {
239779,
},
["Vilagguato"] = {
239780,
239783,
},
["Detonazione Essenza"] = {
239781,
},
["Granspazzata"] = {
239782,
389567,
},
["Trash Add - Summon Cosmetic"] = {
239784,
},
["Vilobelisco Demoniaco"] = {
239785,
239852,
},
["Animazione Empia"] = {
239786,
},
["Zefiri del Rinvigorimento"] = {
239787,
},
["Cosmetic - Bird in Mouth"] = {
239799,
},
["Canalizzazione della Lanciatrice di Globi"] = {
239800,
},
["Carry Bag"] = {
239803,
},
["Altar Ping"] = {
239805,
},
["Armatura della Gabbia d'Anime"] = {
239808,
},
["Dissolto"] = {
239809,
},
["Vilpioggia di Therazane"] = {
239815,
239831,
239832,
},
["Becco Putrescente"] = {
239817,
},
["Death Knight Mount Scenario 2"] = {
239820,
},
["Detonazione Runica Sconsacrata"] = {
239821,
239836,
},
["Ali Lacere di Vilpipistrello"] = {
239826,
245779,
246465,
},
["Colpo su Colpo"] = {
239827,
239830,
330117,
},
["Outro  Conversation"] = {
239842,
},
["Sfera Fulminante"] = {
239871,
},
["Cancel Healing Swell"] = {
239881,
},
["Benedizione di Tuonelaar"] = {
239882,
},
["Raggio di Vile e Gelo"] = {
239883,
},
["Arcane Channeling"] = {
239886,
239888,
},
["Raggio di Vile e Aria"] = {
239892,
},
["Raggio di Vile e Fuoco"] = {
239893,
},
["Salto degli Hozen"] = {
239897,
242670,
},
["Aura Infernale"] = {
239898,
},
["Balzo Birrario"] = {
239899,
},
["Evocazione: Non Morto Ferino"] = {
239900,
239901,
},
["Raggio d'Introduzione"] = {
239903,
239904,
},
["Bastone del Salto degli Hozen"] = {
239905,
242065,
},
["Granate all'Idromele della Tempesta"] = {
239906,
},
["Lama Gocciolante"] = {
239907,
239915,
},
["Glacier Skybox"] = {
239911,
},
["Cutscene"] = {
239912,
260706,
260707,
261031,
265351,
315716,
316231,
},
["Central Stalker Aura"] = {
239913,
239914,
},
["Hidden Wyrmtongue Cache Looted"] = {
239916,
},
["Protocollo di Vilcontenimento"] = {
239917,
239925,
239985,
239986,
},
["7.2 Broken Shore - Buildings - Mage Tower - Unlock Kill Credit"] = {
239922,
},
["Cancel Drenched Aura"] = {
239926,
},
["Cancel Intro Aura (Right)"] = {
239929,
},
["Santuario Antico"] = {
239933,
},
["Fermezza Antica"] = {
239934,
},
["Antica Saggezza"] = {
239936,
},
["Venti Antichi"] = {
239937,
},
["Cancel Intro Aura (Left)"] = {
239938,
},
["Ustione Corruttiva"] = {
239940,
},
["Burrowed Worm Chase Timer"] = {
239942,
},
["PvP Rune Random Visual"] = {
239945,
242756,
},
["Play Scene - Mage Tower Unlocked"] = {
239949,
},
["7.2 Broken Shore - Buildings - Mage Tower - Unlock Kill Credit and Cinematic"] = {
239955,
},
["Play Scene - Command Center Unlocked"] = {
239956,
},
["Ciclone di Tuonelaar"] = {
239957,
242401,
242402,
242403,
242404,
242405,
242406,
242407,
},
["Cosmetic Cyclone"] = {
239958,
},
["Potenziamento di Vilbirra"] = {
239959,
},
["Moontalon Dissolve In"] = {
239960,
},
["7.2 Broken Shore - Buildings - Nether Disruptor - Unlock Kill Credit and Play Scene"] = {
239961,
},
["Play Scene - Nether Disruptor Unlocked"] = {
239962,
},
["Sigillatura del Destino"] = {
239967,
},
["Sorriso del Destino"] = {
239968,
},
["Landa Fatua"] = {
239969,
258515,
258583,
},
["Tempo di Recupero della Campagna"] = {
239972,
},
["Teletrasporto: Presidio della Liberazione"] = {
239973,
244591,
},
["Draconic Secrets Accept Conversation"] = {
239979,
},
["All Dragons Done Conversation"] = {
239980,
},
["DEBUG - Output PvP Template"] = {
239984,
},
["Codex Read  Kill Credit"] = {
239987,
},
["Richiamo Dragone del Gelo"] = {
239989,
},
["Evocazione: Aleifir"] = {
239994,
},
["Evocazione: Hrafsir"] = {
239996,
},
["Evocazione: Erilar"] = {
239997,
},
["Runa Mistica"] = {
239998,
240000,
},
["Codex Read Conversation"] = {
239999,
},
["Teletrasporto: Enclave degli Sciamani"] = {
240001,
},
["Cosmetic Fire Orb State"] = {
240002,
},
["Ride Stage 2 Bombing Drake"] = {
240003,
},
["Paura del Cucciolo di Vilpipistrello"] = {
240008,
},
["Ululato dall'Aldilà"] = {
240009,
},
["Scudo di Xeritas"] = {
240016,
},
["7.2 Broken Shore - Buildings - Activation Buff - Manager"] = {
240022,
},
["Evocazione: Magatha"] = {
240023,
},
["Throw Boulder- Damage"] = {
240027,
},
["Magatha è Vicina"] = {
240030,
},
["Play Scene - Azsuna  Legion Ship"] = {
240031,
},
["Fregio degli Spezzalegione"] = {
240039,
1249740,
},
["7.2 PVP Weekly Quest - Bonus Roll Loot - Arena (2v2)"] = {
240041,
},
["7.2 PVP Weekly Quest - Bonus Roll Prompt - Arena (2v2)"] = {
240042,
},
["Corrente di Faglia"] = {
240043,
},
["Cosmetic Bone Shield"] = {
240046,
},
["7.2 PVP Weekly Quest - Bonus Roll Loot - Arena (3v3)"] = {
240047,
},
["7.2 PVP Weekly Quest - Bonus Roll Prompt - Arena (3v3)"] = {
240048,
},
["Dardo di Faglia"] = {
240050,
},
["7.2 PVP Weekly Quest - Bonus Roll Loot - Arena (10v10)"] = {
240051,
},
["7.2 PVP Weekly Quest - Bonus Roll Prompt - Arena (10v10)"] = {
240052,
},
["Pianta Sferzante Fulminante"] = {
240054,
},
["Accensione Luce Dorata"] = {
240055,
},
["Secrezione Succulenta"] = {
240061,
240063,
240065,
},
["Salvataggio Schianto d'Ombra"] = {
240067,
},
["Trigger Self and Summons 1"] = {
240068,
365884,
},
["Trigger Self and Summons 2"] = {
240069,
},
["Trigger Self and Summons 3"] = {
240070,
},
["Rispettabile"] = {
240072,
240979,
},
["Tiro Preciso"] = {
240075,
},
["Trigger Self and Summons 4"] = {
240076,
},
["Trigger Self and Summons 5"] = {
240077,
397504,
},
["Trigger Self and Summons 6"] = {
240078,
391578,
},
["Trigger Self and Summons 7"] = {
240079,
},
["Trigger Self and Summons 8"] = {
240082,
},
["Utilizzo Telaio della Regina"] = {
240092,
},
["Pietra del Destino"] = {
240093,
240142,
320929,
},
["Creazione Fildistelle e Teladombra"] = {
240094,
241430,
},
["Maledizione Rovente"] = {
240100,
},
["Stanchezza"] = {
240102,
},
["Visioni del Caos"] = {
240103,
240104,
},
["Raffica di Piaga"] = {
240110,
240115,
369135,
369158,
},
["Play Scene - Highmountain Legion Ship"] = {
240118,
},
["Lancio Vilbomba"] = {
240119,
},
["Congedo Campione"] = {
240122,
},
["Portale del Dominio"] = {
240123,
},
["Reazione degli Antaen"] = {
240124,
},
["Unione al Gruppo del Seguace"] = {
240128,
},
["Marchio Ombroso"] = {
240131,
297054,
297146,
297148,
310024,
310025,
319304,
319305,
},
["Polvere"] = {
240139,
240140,
240141,
246032,
249989,
},
["Magni Conversation"] = {
240143,
240289,
240291,
240292,
240557,
243522,
},
["Pepita"] = {
240144,
},
["Trigger Self and Summons 9"] = {
240145,
},
["Cristallo di Comunicazione di Magni"] = {
240146,
},
["Ingresso Scenario Riva Dispersa"] = {
240156,
},
["Seamless Transfer to Broken Shore Scenario"] = {
240161,
240189,
243582,
},
["Riscaldamento Trasferimento Scenario Riva Dispersa"] = {
240162,
},
["Trigger Self and Summons 10"] = {
240174,
},
["Sovraccarico Pietra del Destino"] = {
240185,
},
["Trigger Self and Summons 11"] = {
240187,
},
["Grazia di Elune"] = {
240192,
241002,
241204,
241206,
443046,
},
["Evocazione: Vilspargitore"] = {
240194,
240195,
},
["Evocazione: Spirito Vilvincolato"] = {
240201,
},
["Cavalcatura Daumyr"] = {
240211,
},
["Squelch Fel Reaver Warning Sound"] = {
240214,
},
["Loa Visual - Gold"] = {
240215,
},
["Creazione Pellemaggiore Fuocofatua"] = {
240220,
},
["Utilizzo Tenda di Hrul"] = {
240234,
},
["Rabbia Accecante"] = {
240236,
},
["Play Scene: Village Intro"] = {
240239,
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
["Trasformazione: Drago Rosso"] = {
240244,
},
["Aegwynn's Ward Visual"] = {
240255,
249136,
249161,
},
["Cattura Gufo"] = {
240257,
},
["Incenerimento Ferite"] = {
240259,
},
["Sanctum Infiltrated Conversation"] = {
240260,
},
["Evocazione: Vilsuccube"] = {
240263,
},
["Evocazione: Succube d'Ombra"] = {
240266,
},
["Iceburg Scene Kill Credit"] = {
240267,
},
["Globo della Viltentatrice"] = {
240268,
},
["Rito della Succube d'Ombra"] = {
240271,
240272,
},
["Programma Apocalisse"] = {
240277,
244152,
253300,
},
["Spirito Patriarca dei Gufi Catturato"] = {
240284,
},
["Trasporto Morto"] = {
240286,
},
["Kill Credit - Ancient Pylon"] = {
240287,
250216,
},
["Risposta Cattura Gufo"] = {
240290,
},
["Stormheim 03 - Update"] = {
240296,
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
["Riduzione d'Anima"] = {
240317,
240324,
240325,
240326,
240348,
240356,
240358,
240359,
240365,
},
["Massacro del Drago"] = {
240318,
},
["Vilpugnalata"] = {
240323,
},
["Set: Tenuta da Battaglia della Mano d'Argento"] = {
240328,
},
["Generazione Anomalia Titanica"] = {
240330,
240351,
},
["Kill all Naga Brute Adds"] = {
240336,
},
["Starter Area Trigger"] = {
240341,
},
["Lower Area Trigger"] = {
240342,
},
["Ping Mythic Eggs Controller"] = {
240343,
},
["Upper Area Trigger"] = {
240344,
},
["Schiusura Uova Mitiche Rosse"] = {
240345,
},
["Volare Via"] = {
240346,
242654,
347576,
420197,
},
["Warn Players of Hatching Eggs"] = {
240347,
},
["Creazione Martello degli Eroi Dimenticati"] = {
240353,
},
["Kill Credit - Shield Power Crystal"] = {
240355,
},
["Schiusura Murloc Girino Mitico Rosso"] = {
240360,
},
["Apparizione Granchio"] = {
240362,
},
["Proteggere i Piccoli"] = {
240369,
240370,
},
["Kill Legionfall Cosmetic"] = {
240371,
240373,
},
["Consegna Acqua Santa"] = {
240372,
},
["Apparizione Visione Angosciante"] = {
240374,
},
["Incubi Coalescenti"] = {
240375,
},
["Lancio Tomo dell'Inverno Eterno"] = {
240380,
240384,
242839,
},
["Utilizzo Pietra del Firmamento"] = {
240383,
},
["Creazione Scagliaguardia Originale"] = {
240386,
},
["Uso Aura di Celea"] = {
240387,
},
["Learn Arne's Test Pet"] = {
240388,
},
["Corno dei Vrykul"] = {
240391,
},
["Cosmetic - Vision Orb State"] = {
240392,
},
["Escort Trigger 01"] = {
240399,
},
["Nucleo Marcio"] = {
240400,
240401,
240403,
240404,
},
["Escort Trigger 02"] = {
240409,
},
["Impatto del Dislocatore"] = {
240425,
},
["Pietra dell'Anima di Tehd"] = {
240426,
},
["Arrivo dell'Armata della Luce"] = {
240434,
},
["Folata di Pesce"] = {
240435,
},
["Evocazione: Orrore Arcano"] = {
240439,
243107,
},
["Warn Players of Incoming Murloc Adds"] = {
240440,
},
["Magni Cosmetic"] = {
240441,
240442,
},
["Dardo d'Acqua Profanato"] = {
240451,
},
["Pronto a Volare sulla Nave della Legione"] = {
240452,
240610,
},
["Barile Salmastro"] = {
240453,
240454,
},
["Lamento Ossessionante"] = {
240460,
},
["Berserk Buff Visual"] = {
240461,
},
["Speed Buff Visual"] = {
240462,
},
["Food Buff Visual"] = {
240463,
},
["Vomito di Imp"] = {
240468,
},
["Teach Taxi Node: Vindicaar"] = {
240469,
},
["Espluovsivo"] = {
240472,
240473,
240490,
240519,
243660,
},
["Flight Path: Exodar -> Broken Village"] = {
240474,
},
["Cavalcatura Acquascivolo"] = {
240482,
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
["Cosmetic - Archimonde Fel Orb State"] = {
240486,
},
["Acquascivolo"] = {
240488,
},
["Ping Passing Villagers"] = {
240492,
},
["Ping Passing Villagers - 2"] = {
240493,
},
["Consumo Vile"] = {
240495,
},
["Restituzione al Mittente"] = {
240496,
240499,
1270067,
1270068,
},
["Melma di Caverna Appiccicosa"] = {
240498,
},
["Ping Passing Villagers - 3"] = {
240500,
},
["Flight Path: Broken Village -> Exodar"] = {
240506,
},
["Chi Visse Sperando"] = {
240507,
240520,
},
["Tombola!"] = {
240527,
240530,
240531,
240535,
240536,
240537,
240538,
},
["Calante"] = {
240528,
1315300,
},
["Megaraggio"] = {
240533,
},
["Generic - Spawn Alpha (70%)"] = {
240534,
},
["Mrrgrlrgr Aggressivo"] = {
240540,
},
["Bombe di Mana Acquisite"] = {
240541,
},
["Disinfestatori: Marchio del Cacciatore"] = {
240542,
},
["Esplosione Megaraggio"] = {
240544,
},
["Bolla di Velen"] = {
240545,
},
["Kill Credit: \"Whispers of a Frightened World\""] = {
240546,
},
["Whispers of a Frightened World Push"] = {
240549,
},
["Magni Sholazar Conversation"] = {
240552,
},
["Feet Aura for Ely"] = {
240553,
},
["North Barrens 4.x - DGK - Quest Caravan \"Crossroads Caravan Pickup\" - Hold Rifle (ELM)"] = {
240565,
},
["Salita"] = {
240575,
259945,
263717,
},
["Scatto del Serpente"] = {
240580,
240592,
},
["Consegna Emblemi"] = {
240590,
240730,
240731,
240732,
240733,
240734,
320244,
},
["Ilyssia delle Acque"] = {
240593,
},
["Ban-Lu Intro"] = {
240596,
},
["Abbraccio delle Maree"] = {
240599,
240604,
},
["Stato del Portale Instabile"] = {
240600,
},
["Teletrasporto: Monastero degli Shandaren"] = {
240602,
473452,
473564,
},
["Teletrasporto: Ammiraglia"] = {
240603,
},
["Distruzione Portale Fatuo"] = {
240605,
},
["Conversation: Player Arrives in Stormwind Throne Room"] = {
240612,
},
["Attivazione Matrici"] = {
240614,
},
["Piè Furioso"] = {
240621,
},
["Matrice Contaminata"] = {
240623,
240631,
240675,
240746,
240748,
240758,
240760,
},
["Espulsione della Rabbia"] = {
240624,
},
["Benedizione di Rezan"] = {
240625,
271726,
},
["Globo"] = {
240626,
265315,
265348,
269487,
269756,
326713,
326769,
326770,
329249,
334774,
423277,
423278,
423279,
423280,
423281,
423282,
423283,
423284,
423285,
459829,
1232134,
1303580,
1303583,
},
["7.2 Raid - Tomb of Sargeras - Push Loot - Boss 09"] = {
240639,
},
["Ombra della Sentinax"] = {
240640,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Loot - Boss 01"] = {
240641,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Loot - Boss 02"] = {
240643,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Loot - Boss 03"] = {
240644,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Loot - Boss 04"] = {
240645,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Loot - Boss 05"] = {
240646,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Loot - Boss 06"] = {
240647,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Loot - Boss 07"] = {
240648,
},
["Ping (20y Radius)"] = {
240649,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Loot - Boss 08"] = {
240650,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Loot - Boss 09"] = {
240651,
},
["Expulsion of Anger - Small Missiles"] = {
240654,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Prompt - Boss 01"] = {
240655,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Prompt - Boss 02"] = {
240656,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Prompt - Boss 03"] = {
240657,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Prompt - Boss 04"] = {
240658,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Prompt - Boss 05"] = {
240659,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Prompt - Boss 06"] = {
240660,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Prompt - Boss 07"] = {
240661,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Prompt - Boss 08"] = {
240662,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Prompt - Boss 09"] = {
240663,
},
["Raccolta Bombe"] = {
240664,
412247,
},
["Expulsion of Anger - Big Missile"] = {
240665,
},
["Expulsion of Anger - Summon Sha"] = {
240666,
},
["Cancel Angry Feet Stacks"] = {
240667,
},
["Evocazione: Combattente Spezzalegione"] = {
240668,
},
["Akule Corno Sinuoso"] = {
240677,
},
["Impus"] = {
240678,
},
["Custode Raynae"] = {
240679,
},
["Sha'leth"] = {
240680,
},
["Corbyn"] = {
240681,
},
["Ping Brute"] = {
240682,
},
["Brute Visuals"] = {
240683,
},
["Impronta 1"] = {
240684,
240691,
240693,
240694,
},
["7.2 Broken Shore - Buildings - Enable Command Center Buff for Player"] = {
240685,
},
["7.2 Broken Shore - Buildings - Enable Nether Disruptor Buff for Player"] = {
240686,
},
["Trappola di Aegwynn"] = {
240690,
240700,
240704,
240705,
240822,
240825,
},
["Comunione con le Acque"] = {
240695,
},
["Fuochi della Rovina"] = {
240696,
240702,
240703,
240799,
},
["Bird Summoned Khadgar Conversation"] = {
240699,
},
["Teleporter Activation Sequence"] = {
240708,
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
["Avviso Murloc in Arrivo"] = {
240724,
},
["Immunità all'Esplosione Acquea"] = {
240726,
},
["Totem di Norgabbon della Furia Tettonica"] = {
240729,
},
["Bomba della Metamorfosi"] = {
240735,
240737,
274930,
418585,
418589,
418591,
418614,
418717,
418720,
418740,
418757,
421541,
425410,
427258,
427259,
427262,
429121,
429123,
},
["Mano di Arax'ath"] = {
240736,
240750,
240751,
240752,
240753,
},
["Dissoluzione Mefistroth"] = {
240738,
},
["Furia Tettonica"] = {
240739,
240740,
240755,
},
["Esplosione del Congegno delle Anime"] = {
240741,
},
["Vilscossa"] = {
240742,
240744,
},
["Bestia da Soma"] = {
240743,
297181,
},
["Dungeon Steps 3 Intro Convo"] = {
240747,
},
["Dungeon Maiev Steps Outro Convo"] = {
240749,
},
["Kill Eredar"] = {
240762,
},
["Seme di Xoroth"] = {
240764,
240767,
240769,
240829,
240830,
240831,
},
["Warn Players of Incoming Naga"] = {
240765,
},
["Magia Dissonante"] = {
240766,
},
["Pugno Sacro"] = {
240768,
},
["Warn Fixated Player"] = {
240771,
246440,
},
["Disinfestatori: Energizzazione"] = {
240772,
},
["Plant FeederBotanist RP"] = {
240773,
240779,
240787,
},
["Disinfestatori: De-energizzazione"] = {
240775,
241791,
},
["xxOLD -Beast of Burden"] = {
240778,
},
["Master Bu Finale"] = {
240783,
240785,
},
["Immunità all'Assalto Motivato"] = {
240792,
255483,
},
["Ban-Fu, Cucciolo di Ban-Lu"] = {
240794,
},
["Assault Quest Started"] = {
240795,
},
["Citadel -> Nexus Teleport"] = {
240796,
},
["Nexus -> Citadel Teleport"] = {
240797,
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
["Stage 5 - Illidan's Arrival"] = {
240805,
},
["Volto della Foresta"] = {
240806,
},
["Stage 2 - Secure the Beach"] = {
240807,
},
["Stage 3 - Take Deliverance Point"] = {
240808,
},
["Stage 3 - Boss Start"] = {
240809,
},
["Stage 4 - Start"] = {
240810,
},
["Stage 4 - Maiev/Velen Arrive"] = {
240811,
},
["Stage 4 - Arganoth 1"] = {
240812,
},
["Stage 4 - Arganoth 2"] = {
240813,
},
["Stage 4 - Arganoth 50%"] = {
240814,
},
["Stage 4 - Arganoth Death"] = {
240815,
},
["Stage 4 - Arganoth Combat Start"] = {
240816,
},
["Stage 6 - Gate"] = {
240817,
},
["Disinfestatori: Evocazione"] = {
240818,
241820,
241825,
249047,
},
["Stage 7 - Arcane Bomb Intro"] = {
240820,
},
["Stage 7 - Raven Arrival"] = {
240826,
},
["Martello di Odyn"] = {
240828,
240861,
},
["Stage 8 - Mephistroth Start"] = {
240833,
},
["Stage 8 - Get Ready"] = {
240835,
},
["Stage 3 - Boss Dead"] = {
240838,
},
["Stage 3 - End"] = {
240841,
},
["Troll Trader Ping"] = {
240844,
},
["See Troll Trader"] = {
240845,
},
["Muro della Rovina"] = {
240846,
240847,
240848,
240849,
241298,
241299,
241300,
241301,
},
["Spruzzi"] = {
240850,
},
["Zona di Distruzione della Sentinax"] = {
240852,
240865,
},
["Maestro Bu"] = {
240853,
},
["Flail Applicator"] = {
240856,
240863,
},
["Wyrmtongue  RP"] = {
240859,
},
["Imp Book RP"] = {
240864,
240892,
240905,
},
["Mistura Infetta"] = {
240868,
240869,
252925,
401281,
},
["Stormwind Harbor to Boralus Transition"] = {
240872,
240873,
240876,
240881,
269767,
293939,
293941,
},
["Catalizzatore Instabile"] = {
240880,
240883,
281514,
281515,
281516,
281517,
},
["Schianto di Luce"] = {
240890,
240893,
240925,
241000,
},
["Master Bu Snow"] = {
240896,
},
["Disinfestatori: Accumuli"] = {
240898,
},
["Velen Conversation 01"] = {
240899,
},
["Velen Conversation 02"] = {
240900,
},
["Velen Conversation 03"] = {
240901,
},
["Jakra'zet Conversation"] = {
240902,
},
["Disinfestatori: Aumento Accumuli"] = {
240904,
},
["Apertura Fenditura"] = {
240906,
329461,
329462,
329463,
329464,
333020,
345031,
348402,
416882,
1291333,
1291424,
},
["Vilnebbia"] = {
240907,
},
["Detonazione d'Armageddon"] = {
240908,
},
["Grandine d'Armageddon"] = {
240911,
240912,
240915,
240916,
},
["Lunar Ghost Trash Mount"] = {
240917,
},
["Umbra Ghost Trash Mount"] = {
240918,
},
["Vilcrescita"] = {
240924,
240926,
240927,
},
["Trail of Ban-Lu Quest Accept"] = {
240929,
240930,
240931,
},
["Kill Phase - Xylem's Tower"] = {
240932,
},
["Taglio Ardente"] = {
240935,
1296921,
},
["Assalto Sanguinoso"] = {
240936,
240937,
240939,
},
["Cosmetic - Velen Phase Transition"] = {
240938,
},
["Master Bu Intro Kill Credit"] = {
240940,
},
["Rivelazione Spiriti"] = {
240941,
},
["Monk Finale Cinematic"] = {
240942,
},
["Dungeon Steps 3 Outro Convo"] = {
240949,
},
["Rimozione Guscio Rinforzato"] = {
240957,
},
["Andrew Test"] = {
240959,
},
["Conversation Test"] = {
240960,
370266,
370671,
},
["Post Boat Ride Teleport"] = {
240964,
},
["Vile Schiumante"] = {
240965,
240966,
},
["Elettrotrasporto"] = {
240967,
240969,
},
["Aura dello Scudo"] = {
240968,
},
["Kill Self and Ping Shield"] = {
240975,
},
["Leggero Come una Piuma"] = {
240980,
241538,
},
["Redini Rinforzate"] = {
240985,
241540,
},
["Campioni Degni"] = {
240986,
},
["Tutto Pronto"] = {
240987,
},
["Teletrasporto: Cattedrale della Notte Eterna"] = {
240988,
},
["Estremamente Accresciuto"] = {
240989,
},
["Teletrasporto: Tomba di Sargeras"] = {
240991,
},
["Teletrasporto: Harjatan lo Spiaccicatore"] = {
240992,
},
["Teletrasporto: Signora Sassz'ine"] = {
240993,
},
["Teletrasporto: Sorelle della Luna"] = {
240994,
},
["Teletrasporto: Ospite della Disperazione"] = {
240995,
},
["Teletrasporto: Inquisizione Demoniaca"] = {
240996,
},
["Teletrasporto: Ancella della Vigilanza"] = {
240997,
},
["Teletrasporto: Avatar Caduto"] = {
240998,
},
["Teletrasporto: Kil'jaeden"] = {
240999,
246189,
},
["Dissoluzione Domatrax"] = {
241001,
},
["Liberazione Sha"] = {
241003,
241061,
},
["In Bounds Checker"] = {
241012,
},
["Legion 7.3 Patch Quest Launch"] = {
241013,
246048,
},
["Evocazione: Tauren Chioma Ricca"] = {
241016,
241017,
},
["Fermezza della Spada d'Ebano"] = {
241018,
},
["Azzeramento"] = {
241020,
265137,
265180,
265184,
345768,
361740,
373906,
397457,
403560,
406541,
407101,
407105,
407106,
407130,
409349,
412817,
417578,
1225565,
1234437,
},
["Trasformazione: Naga"] = {
241022,
},
["Holy Precast Base"] = {
241026,
},
["Desolazione Lunare"] = {
241027,
241028,
241032,
},
["Carousel Ride Cheer - Stop"] = {
241035,
},
["Detonazione Toroidale"] = {
241044,
},
["Raccolta Tamburi"] = {
241046,
},
["Ferocia della Spada d'Ebano"] = {
241047,
},
["Scaltrezza della Spada d'Ebano"] = {
241050,
},
["Raffica Stellare"] = {
241057,
241058,
241059,
241060,
},
["Liberazione Sha - Evocazione: Sha"] = {
241063,
},
["Golden Retriever"] = {
241072,
},
["Globo Volante di Velen"] = {
241078,
},
["Apparizione Fossa"] = {
241081,
},
["Disco Volante di Khadgar"] = {
241084,
},
["Viltormento"] = {
241087,
},
["Volo di Illidan"] = {
241089,
},
["Ferocia degli Illidari"] = {
241090,
},
["Integrità degli Illidari"] = {
241091,
},
["Assalto Lunare"] = {
241097,
241104,
241105,
241155,
},
["Radiosità del Circolo Cenariano"] = {
241099,
},
["Ferocia dal Circolo Cenariano"] = {
241100,
},
["Fermezza del Circolo Cenariano"] = {
241101,
},
["Grazia del Circolo Cenariano"] = {
241102,
},
["Avatar Transition VO"] = {
241103,
},
["Vilzanna"] = {
241106,
},
["Arpione Impalante"] = {
241108,
241116,
271893,
},
["Vincolo del Sentiero Invisibile"] = {
241110,
},
["Cosmetic Facing Channel"] = {
241112,
},
["Acutezza del Sentiero Invisibile"] = {
241114,
},
["Ferocia del Sentiero Invisibile"] = {
241115,
},
["Evocazione: Eco"] = {
241119,
},
["Intensità del Tirisgarde"] = {
241121,
},
["Instabilità del Tirisgarde"] = {
241124,
},
["Freddezza del Tirisgarde"] = {
241125,
},
["Resistenza del Tempio in Rovina"] = {
241131,
},
["Nebbie del Tempio in Rovina"] = {
241134,
},
["Ferocia del Tempio in Rovina"] = {
241136,
},
["Portale: Val'sharah"] = {
241139,
429286,
433025,
},
["Portale: Stromheim"] = {
241140,
417836,
},
["Echo Trash"] = {
241141,
},
["Luce della Mano d'Argento"] = {
241145,
},
["Baluardo della Mano d'Argento"] = {
241146,
},
["Ferocia della Mano d'Argento"] = {
241147,
},
["Volontà del Conclave"] = {
241148,
},
["Luce del Conclave"] = {
241149,
},
["Oscurità del Conclave"] = {
241150,
},
["Silenzio dei Senza Corona"] = {
241152,
},
["Spavalderia dei Senza Corona"] = {
241153,
},
["Ombre dei Senza Corona"] = {
241154,
},
["Distruzione Ombrosa"] = {
241168,
241169,
416040,
416048,
416056,
424065,
424076,
426763,
426936,
429260,
},
["Bomba Lunare"] = {
241170,
241171,
241172,
},
["Fendente Ombroso"] = {
241173,
},
["Balzo Astrale"] = {
241174,
},
["Ferita Astrale"] = {
241175,
},
["Granfendente"] = {
241179,
303453,
},
["Presa del Signore delle Fosse"] = {
241185,
241194,
},
["Prescelto della Luce Nascosto"] = {
241188,
},
["Vilzona"] = {
241190,
241191,
},
["Potere del Circolo della Terra"] = {
241202,
},
["Vigore del Circolo della Terra"] = {
241203,
},
["Eco del Circolo della Terra"] = {
241205,
},
["Trasformazione: Daumyr"] = {
241209,
},
["Pre-Finale Intro Conversation"] = {
241210,
},
["Tiro Astrale"] = {
241213,
},
["Globo Statico"] = {
241215,
265482,
265493,
265495,
286833,
286838,
303375,
},
["Play Scene: Exodar Arrives"] = {
241217,
},
["Zona Statica"] = {
241220,
},
["Vilraggio Potenziato"] = {
241233,
241242,
241244,
241250,
241255,
241256,
},
["Tiro Oscurante"] = {
241234,
},
["Chiamata a Casa"] = {
241236,
},
["Flag Garrison Dog Quest"] = {
241239,
},
["Mgarglgargl"] = {
241240,
},
["Sciami della Mietitura Oscura"] = {
241252,
},
["Fiamme della Mietitura Oscura"] = {
241253,
},
["Tocco Gelido della Paura"] = {
241254,
241258,
},
["Degrado della Mietitura Oscura"] = {
241257,
},
["Nebbia Persistente"] = {
241259,
241261,
},
["Bonus di Arruolamento"] = {
241260,
},
["Burrasca Folgorante"] = {
241263,
241265,
241285,
},
["Armi dei Valarjar"] = {
241264,
},
["Furia dei Valarjar"] = {
241269,
},
["Protezione dei Valarjar"] = {
241270,
},
["Urlo dei Dannati"] = {
241275,
363179,
},
["Campione: Akazamzarak il Grande"] = {
241277,
},
["Pozza di Nebbia"] = {
241281,
241286,
},
["Silenzio di Akazamzarak"] = {
241282,
241493,
},
["Dissilenzia Akazamzarak"] = {
241283,
},
["Pozze di Nebbia"] = {
241289,
},
["Grido Perforante"] = {
241293,
241790,
},
["Vilgetto"] = {
241294,
},
["Sfida di Naxxramas"] = {
241296,
},
["Congiuntura"] = {
241302,
241303,
247966,
},
["Lancio del Fulmine"] = {
241306,
241312,
},
["Schianto d'Anima"] = {
241310,
348578,
348579,
},
["Raffica Incatenata Spirituale"] = {
241311,
},
["Simbolo del Primo"] = {
241318,
},
["Set Daumyr to Phase"] = {
241319,
},
["Fendente Finto"] = {
241323,
},
["Cosmetic Mini Lightning Storm"] = {
241327,
},
["Dicotomia della Notte"] = {
241334,
242600,
},
["Disinfestatori: Avviso"] = {
241338,
},
["Lamento Assordante"] = {
241347,
241348,
},
["Tracciatore Missione"] = {
241349,
},
["Clear Quest Tracker"] = {
241350,
},
["Cover Spell - Kill Credit"] = {
241352,
},
["Maledizione di Massa dello Sfinimento"] = {
241354,
},
["Teletrasporto: Asrea"] = {
241356,
},
["Encounter End Bug"] = {
241357,
},
["Grand Fin-ale Achievement Aura"] = {
241361,
},
["Evocazione: Demoni"] = {
241364,
308310,
332732,
},
["Hammer Placed VO"] = {
241365,
241366,
},
["Assalto Angoscioso"] = {
241367,
241385,
360284,
360287,
360288,
362711,
366629,
366631,
366632,
},
["Tears Placed VO"] = {
241368,
241370,
},
["Tidestone Placed VO"] = {
241372,
241373,
},
["Barriera Luminescente"] = {
241374,
241379,
},
["All Pillars Placed VO"] = {
241376,
241378,
},
["Return To Aegwynn VO"] = {
241380,
},
["Naga Wing Intro VO"] = {
241386,
},
["Night Elf Wing VO"] = {
241388,
},
["Dalla Vita alla Morte"] = {
241389,
241391,
1258906,
},
["Massiccio di Scorie"] = {
241390,
},
["Stalactite swirly visual"] = {
241395,
},
["Sentinax Portal Visual"] = {
241397,
},
["Laser della Sentinax"] = {
241399,
241400,
241403,
241404,
241405,
241406,
241407,
},
["Teleport to"] = {
241402,
241410,
},
["Odyn Talking Head - Final Fight 04"] = {
241408,
},
["Apparizione Demoniaca"] = {
241409,
251298,
},
["Rabbia dell'Anziano"] = {
241415,
241416,
},
["Sentinax Portal Dissolve In"] = {
241418,
},
["Sentinax Portal Dissolve In: Boss"] = {
241419,
},
["Lidofondo"] = {
241420,
},
["7.2 Broken Shore - Buildings - Command Center - Buff - Follower Token - Tracking Quest"] = {
241421,
},
["Pietra delle Maree di Golganneth"] = {
241423,
},
["Kill all Active Murlocs"] = {
241425,
},
["Nether Disruptor Dissolve In"] = {
241426,
},
["Benedizione della Madre Terra"] = {
241427,
241428,
},
["Fase 2: Orde Ardenti"] = {
241435,
},
["Assalto dell'Onda Sonica"] = {
241436,
},
["Fase 1: La marcia della Vilguardia"] = {
241437,
},
["Velen Escort 1"] = {
241443,
},
["Permanent Feign Death (Frozen)"] = {
241444,
},
["Dono di Eyir"] = {
241450,
241451,
},
["Su Argus!"] = {
241454,
243785,
},
["Attenti!"] = {
241457,
474053,
},
["Portale Fatuo Instabile Attivato"] = {
241467,
},
["Ricostruzione Matrice"] = {
241468,
241469,
},
["Macigno del Vilfuoco"] = {
241473,
241475,
241477,
241502,
241523,
243570,
},
["Spaccatura Profonda"] = {
241474,
},
["Elementale del Vapore"] = {
241478,
},
["Evocazione: Elementale del Vapore"] = {
241480,
361083,
361123,
},
["Scarica di Vapore"] = {
241481,
241485,
},
["7.2 Broken Shore - Buildings - Activation Buff - Nether Disruptor - Seal Your Fate - Day 2 - Trackin"] = {
241482,
},
["Lancio: Prova dello Stile"] = {
241487,
},
["Brimstone Infernal Spawn Aura"] = {
241488,
},
["7.2 Broken Shore - Buildings - Activation Buff - Nether Disruptor - Seal Your Fate - Day 3 - Trackin"] = {
241489,
},
["7.2 Broken Shore - Buildings - Activation Buff - Nether Disruptor - Seal Your Fate - Day 1 - Trackin"] = {
241490,
},
["Risucchio Fatuo"] = {
241495,
},
["Missili di Vilfuoco"] = {
241497,
241498,
241503,
241506,
241507,
241508,
253912,
253914,
},
["Breccia di Viltempesta"] = {
241499,
241500,
},
["Frammento del Proselito"] = {
241505,
241510,
},
["Schieramento Ricostruzione Matrice"] = {
241512,
},
["L'Anello"] = {
241519,
},
["Controllo Frenesia"] = {
241520,
},
["Ricostruzione Straziante"] = {
241521,
},
["Controllo Punta di Cristallo"] = {
241522,
},
["Angoscia Esplosiva"] = {
241524,
},
["Objective Complete: Lady Katherine's Court"] = {
241525,
},
["Teleport to Tol Dagor"] = {
241526,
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
["Non Puoi Rubarmi il Cielo"] = {
241539,
241541,
},
["Totem di Norgabbon"] = {
241542,
241553,
},
["Freccia del Vuoto"] = {
241544,
243388,
253232,
306756,
306758,
306861,
},
["Flight Path: Exodar -> Darkfall Ridge"] = {
241548,
},
["Flight Path: Darkfall Ridge -> Exodar"] = {
241550,
},
["Schiusura Uova Mitiche Blu"] = {
241558,
},
["Schiusura Uova Mitiche Verdi"] = {
241559,
},
["Schiusura Murloc Girino Mitico Blu"] = {
241562,
},
["Schiusura Murloc Girino Mitico Verde"] = {
241563,
},
["Recupero Informazioni"] = {
241567,
241575,
245143,
245144,
245145,
245146,
},
["Player Detected"] = {
241571,
},
["Individuazione Riflettore"] = {
241572,
},
["Gocce d'Umidità"] = {
241573,
241574,
},
["Summon Wave 1"] = {
241578,
},
["Azzeramento Sfida"] = {
241579,
},
["Start Wave 2"] = {
241580,
},
["Summon Krokul 1"] = {
241581,
},
["Start Wave 3"] = {
241582,
},
["Start Wave 4"] = {
241583,
},
["Summon Void Broken 1"] = {
241584,
},
["Summon Wave 4"] = {
241585,
},
["Completamento Sfida"] = {
241586,
},
["Piè Veloce"] = {
241595,
},
["Controllo Ininterattivo"] = {
241596,
},
["Ossessione Malata"] = {
241600,
},
["Ping Cultist"] = {
241601,
241602,
},
["Emanazione Marcia"] = {
241603,
},
["Crescendo"] = {
241606,
328214,
328217,
330723,
336161,
336162,
336396,
336444,
341662,
341663,
351734,
},
["Presenza Rovente"] = {
241607,
241609,
251800,
251801,
251802,
1258480,
1258481,
1258482,
},
["Summon Wave 2"] = {
241614,
},
["Summon Krokul 2"] = {
241615,
},
["Summon Krokul 3"] = {
241616,
},
["Summon Void Broken 2"] = {
241617,
},
["Summon Wave 3"] = {
241618,
},
["Velen Channel 1"] = {
241621,
},
["Energia Bruciante"] = {
241625,
241626,
},
["Velen Channel 2"] = {
241628,
},
["Velen Channel 3"] = {
241630,
},
["Velen Channel 4"] = {
241631,
},
["Acque Dense"] = {
241637,
},
["Scarica della Capacitanza"] = {
241638,
241639,
241641,
241642,
242699,
242700,
},
["Scala da -40% a -60%"] = {
241643,
},
["Evocazione: Dislocatore"] = {
241647,
248612,
},
["Apparizione Portale dell'Anima"] = {
241648,
},
["Vortice del Sogno"] = {
241649,
241663,
},
["Azsuna Scenario Commander Defeated Credit"] = {
241650,
},
["Val'sharah Scenario Commander Defeated Credit"] = {
241651,
},
["Highmountain Scenario Commander Defeated Credit"] = {
241652,
},
["Stormheim Scenario Commander Defeated Credit"] = {
241653,
},
["Glifo - Succube d'Ombra"] = {
241658,
},
["Portale: Santuario di Alturus"] = {
241659,
},
["Stirpe di Senegos"] = {
241670,
241684,
},
["Acque Schizzanti"] = {
241680,
},
["Alturus Credit"] = {
241692,
},
["Protezione della Corte"] = {
241695,
241699,
},
["Event Start"] = {
241696,
},
["Ombranima"] = {
241701,
241718,
},
["Ombranima Destabilizzata"] = {
241702,
242074,
},
["Campo di Rabbia"] = {
241709,
},
["Pietra d'Acqua"] = {
241710,
},
["Ritorno Arcano"] = {
241711,
},
["Spontaneous Fragmentation Fixate"] = {
241713,
241727,
},
["Tri-Disc of Frost - Cosmetic"] = {
241715,
},
["Furia di Jormog"] = {
241719,
},
["Sguardo Cieco di Illidan"] = {
241721,
},
["Anima Devastata"] = {
241729,
},
["Lasan & Mayla Stage 5 Escort Conversation pt 2"] = {
241730,
},
["Heroic Trigger Mistress Speaking to Naga"] = {
241736,
},
["Maledizione di Gul'dan"] = {
241742,
},
["Harjatan Introduction Conversation"] = {
241744,
},
["Trigger Mistress Speaking on Harjatan Death"] = {
241745,
},
["Occultamento di Dresanoth"] = {
241747,
241777,
},
["Gufo Alalunare"] = {
241754,
},
["Holy Fade In (Spawn)"] = {
241756,
},
["Exterminator Brute Spawn"] = {
241757,
},
["Percorso Aereo - Riva Dispersa"] = {
241761,
},
["Globo di Giada"] = {
241762,
241765,
241770,
241771,
},
["Vista Maledetta"] = {
241768,
},
["Ululato Ultraterreno"] = {
241772,
},
["Zanne Viltoccate"] = {
241778,
},
["Lancia della Valkyra"] = {
241779,
241783,
241800,
241802,
},
["Disinfestatori"] = {
241781,
241821,
241826,
},
["Cosmetic - Nightmare State"] = {
241782,
245004,
},
["Evocazione: Alleria"] = {
241786,
242718,
251382,
251384,
258930,
258931,
439073,
468564,
1233163,
1233164,
},
["Post Gauntlet RP"] = {
241789,
},
["Scatto Tenace"] = {
241792,
241793,
},
["Ping Clones"] = {
241805,
312135,
},
["[DNT] Nazmir Trail Beacon Visual"] = {
241806,
},
["Evocazione: Fenditura del Vuoto"] = {
241812,
},
["Spirito del Falcolupo"] = {
241813,
},
["Wolfhawk Finale Visual"] = {
241814,
241816,
},
["Dresanoth Appearance"] = {
241815,
},
["Mephistroth Dissolve In"] = {
241817,
},
["Step 3 Conversation"] = {
241818,
},
["Step 5 Conversation"] = {
241819,
},
["Ombra Soffocante"] = {
241822,
1271341,
},
["Console Scene Active"] = {
241823,
},
["Guida di Talanji"] = {
241824,
241827,
242590,
},
["Calpestio Urtante"] = {
241828,
},
["Scorta Talanji"] = {
241830,
241832,
257091,
},
["Vesti da Pre-gara"] = {
241834,
},
["Luminosità di Celumbra"] = {
241835,
},
["Oscurità di Celumbra"] = {
241836,
},
["Effluvio Sudicio"] = {
241837,
241838,
243777,
},
["Valkyra Aspirant Spawn"] = {
241839,
},
["Sul Palco"] = {
241844,
243100,
243530,
},
["Protocollo di Sedazione del Sogno"] = {
241845,
},
["Valkyra"] = {
241847,
},
["Teletrasporto a Sinistra sul Palco"] = {
241848,
},
["Valkyra Aspirant Leave"] = {
241850,
},
["Teletrasporto a Destra sul Palco"] = {
241865,
},
["Voto"] = {
241866,
},
["Urto Osseo"] = {
241867,
},
["Voto: Concorrente A"] = {
241868,
},
["Voto: Concorrente B"] = {
241870,
},
["Zoccolo di Ferro"] = {
241882,
241883,
258801,
},
["Vuoto Sussurrante"] = {
241884,
},
["Voto!"] = {
241886,
},
["Corno Caotico"] = {
241890,
},
["Cavallo del Caos"] = {
241891,
},
["Summon Burrowed Worm"] = {
241893,
},
["Sciamano Chioma Ricca"] = {
241895,
},
["Dimostrazione di Forza"] = {
241898,
241899,
241906,
241908,
339818,
339825,
385842,
385843,
1216167,
},
["Evocazione: Ombranima"] = {
241901,
},
["Shadowsoul Warning Visual"] = {
241905,
},
["Mephistroth Dissolve Out"] = {
241909,
243384,
},
["Occhio del Kirin Tor"] = {
241910,
241911,
},
["Cerchio di Selezione: Sinistra"] = {
241912,
},
["Cerchio di Selezione: Destra"] = {
241913,
},
["Dummy - Hanging Broken"] = {
241916,
},
["Nexus -> Eonar"] = {
241922,
},
["Eonar -> Nexus"] = {
241923,
},
["Abbraccio Amaro"] = {
241924,
},
["Jormog Self Stun"] = {
241925,
},
["Custode"] = {
241927,
241929,
241930,
},
["Battle for Azsuna Complete"] = {
241938,
},
["Iniezione Uova"] = {
241939,
241940,
},
["Scarica della Progenie"] = {
241941,
241944,
},
["Battito del Cuore Veloce"] = {
241942,
},
["Gelaossa"] = {
241943,
1233542,
},
["Engineer -> Shivan"] = {
241948,
},
["Shivan -> Engineer"] = {
241949,
},
["Gigante Risvegliato!"] = {
241957,
},
["Utilizzo Simulatore d'Invasione della Legione"] = {
241968,
},
["Antigravità"] = {
241971,
1226703,
},
["Vilcannone"] = {
241974,
241975,
241977,
},
["Challenger - Clean Up"] = {
241976,
},
["Motori al Massimo"] = {
241978,
},
["Cavalcatura a Disco"] = {
241993,
},
["7.2 Broken Shore - Buildings - Activation Buff - Mage Tower - Knowledgeable - On Loot Effect"] = {
241995,
},
["7.2 Broken Shore - Buildings - Activation Buff - Mage Tower - Knowledgeable - On Loot Create Item"] = {
241996,
},
["Teleport Players to TK Arcatraz"] = {
241998,
},
["Teleport Players to Argus Vindicaar"] = {
241999,
},
["Item - Death Knight T20 Blood 2P Bonus"] = {
242001,
},
["Scarica del Chi Imperitura"] = {
242007,
242011,
},
["Item - Death Knight T20 Blood 4P Bonus"] = {
242009,
},
["Custode delle Tombe"] = {
242010,
},
["Kill Phase - Outcast"] = {
242020,
243155,
},
["Nova d'Ombrogelo"] = {
242021,
242023,
},
["Trasformazione in Uovo di Girino Dolorante"] = {
242027,
},
["Trasformazione in Uovo di Girino Gocciolante"] = {
242030,
},
["Trasformazione in Uovo di Girino Malaticcio"] = {
242031,
},
["Evocazione: Riflesso dell'Ombra: Esplosivo"] = {
242032,
},
["Sputo Caustico"] = {
242033,
256362,
276945,
276946,
294552,
294553,
308932,
465870,
},
["Bagliore di Pietra"] = {
242038,
242042,
},
["Aura dell'Uovo di Girino Dolorante"] = {
242039,
},
["Aura dell'Uovo di Girino Gocciolante"] = {
242040,
},
["Aura dell'Uovo di Girino Malaticcio"] = {
242041,
},
["Credit - Jarl Velbrand"] = {
242045,
},
["Figlio di Skum"] = {
242047,
},
["Player Taxi"] = {
242053,
},
["Item - Death Knight T20 Frost 2P Bonus"] = {
242058,
},
["Fel Blood - Steam Effect"] = {
242060,
},
["Item - Death Knight T20 Frost 4P Bonus"] = {
242063,
},
["Item - Death Knight T20 Unholy 2P Bonus"] = {
242064,
},
["Cosmetic - Shadow Portal"] = {
242067,
},
["Bagliore del Caos"] = {
242069,
242077,
309817,
309821,
309826,
},
["Forma di Spirito del Gufo"] = {
242070,
242072,
242105,
242110,
},
["Imp!"] = {
242071,
242073,
242075,
253692,
253693,
253696,
},
["Oro's Overlook 7.2: Event Start"] = {
242082,
},
["NPC Taxi Effect"] = {
242083,
},
["Concorrente di Sinistra"] = {
242086,
},
["Concorrente di Destra"] = {
242087,
},
["Teletrasporto: Centro del Palco"] = {
242091,
},
["Rimozione Sicura dell'Egida"] = {
242097,
},
["Scenario End"] = {
242101,
},
["Esplosione di Fuoco della Rovina"] = {
242102,
242145,
},
["Intertitolo"] = {
242127,
},
["Possesso Pietra del Vendicatore"] = {
242143,
},
["Legion Ship Visual"] = {
242144,
242333,
},
["Premio di Consolazione"] = {
242149,
},
["Scarica Caustica"] = {
242153,
242156,
242157,
242161,
242162,
1318849,
1318850,
1318851,
},
["Affinità Ibrida"] = {
242155,
},
["Daglop Ride Vehicle"] = {
242163,
},
["Missioni Mondiali della Riva Dispersa"] = {
242180,
},
["Luce Sferzante"] = {
242185,
250340,
},
["Colpo di Stalattite"] = {
242187,
243674,
243692,
},
["Pelle Infernale"] = {
242207,
242209,
},
["Braci Infernali"] = {
242215,
242218,
},
["Item - Death Knight T20 Unholy 4P Bonus"] = {
242225,
},
["Item - Demon Hunter T20 Havoc 2P Bonus"] = {
242226,
},
["Item - Demon Hunter T20 Havoc 4P Bonus"] = {
242227,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
